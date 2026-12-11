import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/language_provider.dart';
import '../services/deepseek_service.dart';
import '../services/bidi.dart';

class TranslatedText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const TranslatedText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  State<TranslatedText> createState() => _TranslatedTextState();
}

class _TranslatedTextState extends State<TranslatedText> {
  String? _translatedText;
  bool _isLoading = false;
  AppLanguage? _lastLanguage;

  @override
  void initState() {
    super.initState();
    // Check memory cache immediately to avoid flicker
    final lp = Provider.of<LanguageProvider>(context, listen: false);
    _translatedText = DeepSeekService.getCachedTranslation(widget.text, lp.currentLanguage.name);
    _lastLanguage = lp.currentLanguage;
    if (_translatedText == null) {
      _translate();
    }
  }

  /// The same widget can be reused for another text (e.g. a list that is
  /// re-ordered): then the old translation must not stay on screen.
  @override
  void didUpdateWidget(TranslatedText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text == widget.text) return;
    final lp = Provider.of<LanguageProvider>(context, listen: false);
    _translatedText = DeepSeekService.getCachedTranslation(widget.text, lp.currentLanguage.name);
    if (_translatedText == null) _translate();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final lp = Provider.of<LanguageProvider>(context);
    if (_lastLanguage != lp.currentLanguage) {
      _lastLanguage = lp.currentLanguage;
      // Try to get from memory cache first before showing spinner
      final instant = DeepSeekService.getCachedTranslation(widget.text, lp.currentLanguage.name);
      if (instant != null) {
        setState(() {
          _translatedText = instant;
          _isLoading = false;
        });
      } else {
        _translate();
      }
    }
  }

  Future<void> _translate() async {
    final lp = Provider.of<LanguageProvider>(context, listen: false);

    // If it's English (source) or French (original), don't translate if not needed
    // Actually, usually the source is English in these lessons.
    if (lp.currentLanguage == AppLanguage.english) {
      setState(() {
        _translatedText = widget.text;
      });
      return;
    }

    // Double check memory cache before showing spinner
    final instant = DeepSeekService.getCachedTranslation(widget.text, lp.currentLanguage.name);
    if (instant != null) {
      setState(() {
        _translatedText = instant;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final translation = await DeepSeekService.translateText(
          widget.text, lp.currentLanguage.name);
      if (mounted) {
        setState(() {
          _translatedText = translation;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _translatedText = widget.text; // Fallback to original
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // While the translation arrives, the original text shows faded (no
    // spinner on every line, and the page does not jump).
    final shown = _isLoading ? widget.text : (_translatedText ?? widget.text);
    // Each text picks its own direction; Arabic gets its French runs isolated.
    return AnimatedOpacity(
      opacity: _isLoading ? 0.45 : 1,
      duration: const Duration(milliseconds: 250),
      child: Text(
        isolateLatin(shown),
        textDirection: textDirFor(shown),
        style: widget.style,
        textAlign: widget.textAlign ?? alignForPage(Directionality.of(context)),
        maxLines: widget.maxLines,
        overflow: widget.overflow,
      ),
    );
  }
}
