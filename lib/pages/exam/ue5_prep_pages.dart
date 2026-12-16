import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/ue5_exam.dart';
import '../../data/ue5_prep.dart';
import '../../services/bidi.dart';
import '../../services/tts_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/motion.dart';
import '../../widgets/ui_kit.dart';
import '../examen/examen_one_page.dart';
import '../../services/language_provider.dart';
import '../../services/ui_strings.dart';
import '../../widgets/translated_text.dart';
import 'package:provider/provider.dart';
import '../../services/deepseek_service.dart';
import 'writing_practice_page.dart';

// Ahmad's UE 5 prep pages: the study plan, the tricks with their Arabic
// meaning, the key verbs and the final mock exam. Arabic and French are shown
// as written (no machine translation), each in its own direction.

/// Arabic text (with French inside kept in one piece), on the right.
Widget arText(String t, {TextStyle? style}) => Text(
      isolateLatin(t),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      style: style ?? TextStyle(color: AppTheme.textSecondary, height: 1.5, fontSize: 15),
    );

/// French text, left to right.
Widget frText(String t, {TextStyle? style}) =>
    Text(t, textDirection: TextDirection.ltr, style: style ?? TextStyle(color: AppTheme.textPrimary, height: 1.45, fontSize: 15));

Color _kindColor(PrepKind k) => switch (k) {
      PrepKind.subj => AppTheme.accent,
      PrepKind.ind => AppTheme.primary,
      PrepKind.inf => AppTheme.success,
      PrepKind.info => AppTheme.warning,
    };

Widget _mistake(PrepMistake m) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('❌  ${m.wrong}',
              textDirection: TextDirection.ltr,
              style: TextStyle(color: AppTheme.error, decoration: TextDecoration.lineThrough, height: 1.4)),
          Text('✅  ${m.right}',
              textDirection: TextDirection.ltr, style: TextStyle(color: AppTheme.success, fontWeight: FontWeight.bold, height: 1.4)),
          arText(m.why, style: TextStyle(color: AppTheme.textTertiary, fontSize: 13.5, height: 1.4)),
        ],
      ),
    );

// ─── The study plan, drawn as a road ─────────────────────────────────────────
class Ue5StudyPlan extends StatelessWidget {
  const Ue5StudyPlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          for (final (i, s) in ue5StudyPlan.indexed)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 44,
                    child: Column(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.primary.withValues(alpha: 0.18), border: Border.all(color: AppTheme.primary, width: 2)),
                          child: Text(s.emoji, style: const TextStyle(fontSize: 18)),
                        ),
                        if (i < ue5StudyPlan.length - 1)
                          Expanded(child: Container(width: 3, color: AppTheme.primary.withValues(alpha: 0.35))),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(children: [
                            Expanded(child: arText('${i + 1}. ${s.title}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppTheme.textPrimary))),
                            Text(s.when, textDirection: TextDirection.ltr, style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
                          ]),
                          const SizedBox(height: 4),
                          for (final t in s.todo) arText('• $t', style: TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.45)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─── The tricks ──────────────────────────────────────────────────────────────
class Ue5TricksPage extends StatelessWidget {
  const Ue5TricksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🎯 التركات')),
      body: PageBody(children: [
        arText('افتح مجموعة وحدة باليوم. الألوان: بنفسجي = subjonctif، أزرق = indicatif، أخضر = infinitif، أصفر = معلومة.',
            style: TextStyle(color: AppTheme.textTertiary, fontSize: 13.5, height: 1.5)),
        const SizedBox(height: 10),
        for (final (i, g) in ue5Tricks.indexed) _group(i, g),
      ]),
    );
  }

  Widget _group(int i, PrepGroup g) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: GlassCard(
          radius: 20,
          padding: EdgeInsets.zero,
          child: Theme(
            data: ThemeData(dividerColor: Colors.transparent),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                leading: Text(g.emoji, style: const TextStyle(fontSize: 26)),
                title: arText('${i + 1}. ${g.title}', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppTheme.textPrimary)),
                children: [
                  arText(g.intro, style: TextStyle(color: AppTheme.textPrimary, fontSize: 15, height: 1.55)),
                  const SizedBox(height: 10),
                  for (final t in g.tricks)
                    Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: AppTheme.warning.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(12)),
                      child: arText('💡 $t', style: TextStyle(color: AppTheme.textPrimary, fontSize: 14.5, height: 1.5)),
                    ),
                  for (final b in g.blocks) _block(b),
                  if (g.mistakes.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    arText('⚠️ الأغلاط', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.error, fontSize: 15)),
                    const SizedBox(height: 6),
                    for (final m in g.mistakes) _mistake(m),
                  ],
                ],
              ),
            ),
          ),
        ),
      );

  Widget _block(PrepBlock b) {
    final c = _kindColor(b.kind);
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          arText(b.title, style: TextStyle(fontWeight: FontWeight.w900, color: c, fontSize: 15)),
          const SizedBox(height: 6),
          for (final w in b.words)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: arText('= ${w.ar}', style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.5))),
                      const SizedBox(width: 8),
                      Flexible(
                          child: frText(w.fr, style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.textPrimary, fontSize: 15))),
                    ],
                  ),
                  if (w.ex.isNotEmpty)
                    Align(alignment: Alignment.centerLeft, child: frText('« ${w.ex} »', style: TextStyle(fontStyle: FontStyle.italic, color: AppTheme.textPrimary.withValues(alpha: 0.85), fontSize: 14))),
                  if (w.exAr.isNotEmpty) arText(w.exAr, style: TextStyle(color: AppTheme.textTertiary, fontSize: 13.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─── The key verbs ───────────────────────────────────────────────────────────
class Ue5VerbsPage extends StatelessWidget {
  const Ue5VerbsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🔤 الأفعال الأساسية')),
      body: PageBody(children: [
        GlassCard(
          radius: 18,
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final t in ue5VerbTricks) Padding(padding: const EdgeInsets.only(bottom: 6), child: arText('💡 $t', style: TextStyle(color: AppTheme.textPrimary, fontSize: 14.5, height: 1.5))),
          ]),
        ),
        const SizedBox(height: 12),
        for (final v in ue5Verbs) _verb(v),
      ]),
    );
  }

  Widget _col(String title, List<String> forms, Color c) => Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, textDirection: TextDirection.ltr, style: TextStyle(fontWeight: FontWeight.w900, color: c, fontSize: 13)),
            const SizedBox(height: 4),
            for (final f in forms) frText(f, style: TextStyle(fontSize: 14, color: AppTheme.textPrimary, height: 1.45)),
          ],
        ),
      );

  Widget _verb(KeyVerb v) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GlassCard(
          radius: 18,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(children: [
                Expanded(child: arText(v.ar, style: TextStyle(color: AppTheme.textSecondary, fontSize: 15))),
                const SizedBox(width: 8),
                frText(v.inf, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19, color: AppTheme.textPrimary)),
              ]),
              const SizedBox(height: 8),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _col('Présent', v.present, AppTheme.primary),
                  const SizedBox(width: 8),
                  _col('Subjonctif', v.subj, AppTheme.accent),
                ]),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: frText('Passé composé : ${v.pc}', style: TextStyle(color: AppTheme.success, fontWeight: FontWeight.w800, fontSize: 14)),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: frText('« ${v.ex} »', style: TextStyle(fontStyle: FontStyle.italic, color: AppTheme.textSecondary, fontSize: 14)),
              ),
            ],
          ),
        ),
      );
}

// ─── The final mock exam ─────────────────────────────────────────────────────
class Ue5MockExamPage extends StatefulWidget {
  const Ue5MockExamPage({super.key});

  static const prefKey = 'ue5_mock_last';

  @override
  State<Ue5MockExamPage> createState() => _Ue5MockExamPageState();
}

class _Ue5MockExamPageState extends State<Ue5MockExamPage> {
  final Map<String, int> _answers = {};
  bool _done = false;
  String? _last;

  int get _total => ue5MockExam.fold(0, (n, p) => n + p.qs.length);
  int _score([MockPart? only]) {
    var n = 0;
    for (final (pi, p) in ue5MockExam.indexed) {
      if (only != null && p != only) continue;
      for (final (qi, q) in p.qs.indexed) {
        if (_answers['$pi.$qi'] == q.correct) n++;
      }
    }
    return n;
  }

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _last = p.getString(Ue5MockExamPage.prefKey));
    });
  }

  Future<void> _finish() async {
    setState(() => _done = true);
    final s = _score();
    final d = DateTime.now();
    final line = '$s / $_total · ${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';
    final p = await SharedPreferences.getInstance();
    await p.setString(Ue5MockExamPage.prefKey, line);
  }

  String _level(double r) => r >= 0.9
      ? 'ممتاز! جاهز للامتحان 🎉'
      : r >= 0.75
          ? 'منيح كتير. راجع بس الأغلاط تحت.'
          : r >= 0.5
              ? 'ماشي. ارجع على التركات بالأقسام اللي غلطت فيها، وعيد الامتحان.'
              : 'لازم مراجعة: اقرا التركات من الأول، وبعدين عيد.';

  @override
  Widget build(BuildContext context) {
    final magazine = ue5Subjects.where((s) => s.id == 'ue5_magazine').firstOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('📝 الامتحان الأخير')),
      body: PageBody(children: [
        arText('متل امتحان الأستاذ: القواعد جوّا جمل، نص بلجيكي، وبالآخر الكتابة. جاوب على كل شي، وبعدين اكبس "صحّح".',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.5, height: 1.5)),
        if (_last != null) arText('آخر علامة: ${_last!}', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        if (_done) _result(),
        for (final (pi, p) in ue5MockExam.indexed) _part(pi, p),
        const SizedBox(height: 8),
        if (!_done)
          GlowButton(
            label: 'صحّح (${_answers.length} / $_total)',
            icon: Icons.fact_check_rounded,
            onPressed: _answers.length == _total ? _finish : null,
          )
        else
          GlowButton(
            label: 'عيد من الأول',
            icon: Icons.refresh_rounded,
            onPressed: () => setState(() {
              _answers.clear();
              _done = false;
            }),
          ),
        const SizedBox(height: 18),
        GlassCard(
          radius: 18,
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            frText('8) Production écrite (environ 130 mots)', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
            const SizedBox(height: 6),
            arText('الجزء الأخير متل الامتحان: نص للمجلة مع قائمة الأستاذ. بيتصحّح بالذكاء الاصطناعي.'),
            const SizedBox(height: 10),
            if (magazine != null)
              GlowButton(
                label: magazine.title,
                icon: Icons.edit_note_rounded,
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WritingEditorPage(subject: magazine))),
              ),
          ]),
        ),
      ]),
    );
  }

  Widget _result() {
    final s = _score();
    final on20 = (s * 20 / _total).toStringAsFixed(1);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        glow: AppTheme.primary,
        radius: 20,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('$s / $_total  ·  $on20 / 20',
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
          const SizedBox(height: 6),
          arText(_level(s / _total), style: TextStyle(color: AppTheme.textPrimary, fontSize: 15.5, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final p in ue5MockExam)
            Row(children: [
              Text('${_score(p)} / ${p.qs.length}', textDirection: TextDirection.ltr, style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
              const SizedBox(width: 10),
              Expanded(child: frText(p.title, style: TextStyle(fontSize: 13, color: AppTheme.textSecondary))),
            ]),
        ]),
      ),
    );
  }

  Widget _part(int pi, MockPart p) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: GlassCard(
          radius: 20,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              frText(p.title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppTheme.textPrimary)),
              arText('💡 ${p.arHint}', style: TextStyle(color: AppTheme.textTertiary, fontSize: 13.5)),
              if (p.text.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.fg.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12)),
                  child: frText(p.text, style: TextStyle(color: AppTheme.textPrimary, height: 1.55, fontSize: 14.5)),
                ),
              ],
              const SizedBox(height: 8),
              for (final (qi, q) in p.qs.indexed) _question('$pi.$qi', qi, q),
            ],
          ),
        ),
      );

  Widget _question(String key, int qi, MockQ q) {
    final chosen = _answers[key];
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          frText('${qi + 1}. ${q.q}', style: TextStyle(color: AppTheme.textPrimary, fontSize: 15, height: 1.45)),
          const SizedBox(height: 4),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final (o, opt) in q.options.indexed)
                  ChoiceChip(
                    label: Text(opt, textDirection: TextDirection.ltr),
                    selected: chosen == o,
                    showCheckmark: false,
                    selectedColor: !_done
                        ? AppTheme.primary.withValues(alpha: 0.30)
                        : (o == q.correct ? AppTheme.success : AppTheme.error).withValues(alpha: 0.35),
                    side: _done && o == q.correct ? BorderSide(color: AppTheme.success, width: 2) : null,
                    onSelected: _done ? null : (_) => setState(() => _answers[key] = o),
                  ),
              ],
            ),
          ),
          if (_done && chosen != q.correct) arText('✅ ${q.options[q.correct]} · ${q.why}', style: TextStyle(color: AppTheme.success, fontSize: 13.5)),
        ],
      ),
    );
  }
}

// ─── Reading and listening practice ─────────────────────────────────────────
class Ue5PracticeListPage extends StatelessWidget {
  const Ue5PracticeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget tile(PracticeText t) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: GlassCard(
            radius: 18,
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: Text(t.emoji, style: const TextStyle(fontSize: 28)),
              title: frText(t.title, style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              subtitle: arText('${t.listening ? '🎧 سماع' : '📖 قراءة'} · ${t.qs.length} أسئلة', style: TextStyle(color: AppTheme.textTertiary, fontSize: 13)),
              trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.primary),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Ue5PracticeTextPage(text: t))),
            ),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('🎧 قراءة وسماع')),
      body: PageBody(children: [
        arText('نصوص عن مواضيع الصف (السياحة بفالوني، الأعياد، البيئة، السينما)، بمستوى الامتحان: عادي، مش صعب.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.5, height: 1.5)),
        SectionTitle('📄 النصوص اللي أخذناها بالصف'),
        tile(ue5ClassReading),
        for (final t in ue5ClassCulture) tile(t),
        SectionTitle('📚 نصوص من دروس الصف'),
        arText('كل نص معه مفردات الدرس، وأسئلة عن النطق: tous [تو] أو [توس]؟ pronom ولا adjectif؟',
            style: TextStyle(color: AppTheme.textTertiary, fontSize: 13.5, height: 1.5)),
        const SizedBox(height: 8),
        for (final lesson in ['Langues, fêtes et traditions', 'Vie culturelle : livres, films, séries', 'Je sauvegarde la Terre']) ...[
          Padding(padding: const EdgeInsets.only(top: 6, bottom: 6), child: frText(lesson, style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.primary))),
          for (final t in ue5LessonReadings.where((t) => t.lesson == lesson)) tile(t),
        ],
        SectionTitle('📖 قراءة (مواضيع أخرى)'),
        for (final t in ue5Practice.where((t) => !t.listening)) tile(t),
        SectionTitle('🎧 السماع'),
        for (final t in ue5Practice.where((t) => t.listening)) tile(t),
        const SizedBox(height: 14),
        GlowButton(
          label: tr(context, 'Full practice exam'),
          icon: Icons.quiz_rounded,
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ExamenOnePage(exam: ue5ExamProfile))),
        ),
      ]),
    );
  }
}

class Ue5PracticeTextPage extends StatefulWidget {
  final PracticeText text;
  const Ue5PracticeTextPage({super.key, required this.text});

  @override
  State<Ue5PracticeTextPage> createState() => _Ue5PracticeTextPageState();
}

class _Ue5PracticeTextPageState extends State<Ue5PracticeTextPage> {
  final Map<int, int> _answers = {};
  bool _done = false;
  bool _showText = false;

  @override
  void dispose() {
    TtsService.instance.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.text;
    final score = [for (final (i, q) in t.qs.indexed) if (_answers[i] == q.correct) 1].length;
    return Scaffold(
      appBar: AppBar(title: Text('${t.emoji} ${t.title}', textDirection: TextDirection.ltr)),
      body: PageBody(children: [
        arText(
            t.listening
                ? 'اقرا الأسئلة أول، بعدين اسمع مرتين (متل الامتحان). أول مرة عادي، تاني مرة إذا بدك على مهل.'
                : 'اقرا الأسئلة أول، بعدين دوّر عالجواب بالنص.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.5, height: 1.5)),
        const SizedBox(height: 10),
        if (t.vocab.isNotEmpty) _vocab(context, t),
        Row(children: [
            Expanded(child: GlowButton(label: '▶️ اسمع', onPressed: () => TtsService.instance.speak(t.text, rate: 0.9))),
            const SizedBox(width: 8),
            Expanded(child: GlowButton(label: '🐢 على مهل', onPressed: () => TtsService.instance.speak(t.text, rate: 0.65))),
            const SizedBox(width: 8),
            Expanded(child: GlowButton(label: '⏹️ وقّف', onPressed: () => TtsService.instance.stop())),
          ]),
        if (!t.listening || _showText || _done) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.fg.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12)),
            child: frText(t.text, style: TextStyle(color: AppTheme.textPrimary, height: 1.55, fontSize: 15)),
          ),
          const SizedBox(height: 8),
          _translateBox(context, t),
        ] else
          TextButton(onPressed: () => setState(() => _showText = true), child: const Text('👀 فرجيني النص (بعد ما تجاوب)')),
        const SizedBox(height: 8),
        for (final (i, q) in t.qs.indexed) _question(i, q),
        const SizedBox(height: 14),
        if (_done)
          GlassCard(
            glow: AppTheme.primary,
            radius: 18,
            padding: const EdgeInsets.all(14),
            child: Text('$score / ${t.qs.length}',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
          ),
        const SizedBox(height: 10),
        GlowButton(
          label: _done ? 'عيد' : 'صحّح (${_answers.length} / ${t.qs.length})',
          icon: _done ? Icons.refresh_rounded : Icons.fact_check_rounded,
          onPressed: _done
              ? () => setState(() {
                    _answers.clear();
                    _done = false;
                    _showText = false;
                  })
              : (_answers.length == t.qs.length ? () => setState(() => _done = true) : null),
        ),
      ]),
    );
  }

  String? _translation;
  bool _translating = false;
  String? _translatedFor;

  /// A button under the text that translates it into the app language.
  Widget _translateBox(BuildContext context, PracticeText t) {
    final lang = context.watch<LanguageProvider>().currentLanguage;
    if (lang == AppLanguage.french) return const SizedBox.shrink();
    if (_translatedFor != lang.name) {
      _translation = null;
      _translatedFor = lang.name;
    }
    final rtl = lang == AppLanguage.arabic;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      GlowButton(
        label: _translation != null
            ? (rtl ? '🔄 ترجمة النص من جديد' : '🔄 ${tr(context, 'Translate')}')
            : (_translating ? '⏳ …' : (rtl ? '🌐 ترجم النص' : '🌐 ${tr(context, 'Translate')} (${lang.englishName})')),
        onPressed: _translating
            ? () {}
            : () async {
                setState(() => _translating = true);
                final result = await DeepSeekService.translateText(t.text, lang.name);
                if (!mounted) return;
                setState(() {
                  _translation = result;
                  _translating = false;
                });
              },
      ),
      if (_translation != null)
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppTheme.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
          child: Directionality(
            textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
            child: Text(isolateLatin(_translation!), style: TextStyle(color: AppTheme.textPrimary, height: 1.6, fontSize: 15)),
          ),
        ),
    ]);
  }

  /// The words of the lesson, each with its meaning in brackets in the
  /// language chosen in the app (Arabic, English, or translated).
  Widget _vocab(BuildContext context, PracticeText t) {
    final lang = context.watch<LanguageProvider>().currentLanguage;
    Widget meaning(VocabItem v) {
      final style = TextStyle(color: AppTheme.textSecondary, fontSize: 14);
      if (lang == AppLanguage.arabic) return arText('(${v.ar})', style: style);
      if (lang == AppLanguage.english) return Text('(${v.en})', style: style);
      if (lang == AppLanguage.french) return const SizedBox.shrink();
      return TranslatedText(v.en, style: style);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        radius: 16,
        padding: EdgeInsets.zero,
        child: Theme(
          data: ThemeData(dividerColor: Colors.transparent),
          child: ExpansionTile(
            initiallyExpanded: true,
            tilePadding: const EdgeInsets.symmetric(horizontal: 14),
            childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            title: arText('📚 المفردات', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
            children: [
              for (final v in t.vocab)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                      Text(v.fr, style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.textPrimary, fontSize: 15)),
                      meaning(v),
                    ]),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _question(int i, MockQ q) {
    final chosen = _answers[i];
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        frText('${i + 1}. ${q.q}', style: TextStyle(color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Directionality(
          textDirection: TextDirection.ltr,
          child: Wrap(spacing: 8, runSpacing: 6, children: [
            for (final (o, opt) in q.options.indexed)
              ChoiceChip(
                label: Text(opt),
                selected: chosen == o,
                showCheckmark: false,
                selectedColor: !_done ? AppTheme.primary.withValues(alpha: 0.30) : (o == q.correct ? AppTheme.success : AppTheme.error).withValues(alpha: 0.35),
                side: _done && o == q.correct ? BorderSide(color: AppTheme.success, width: 2) : null,
                onSelected: _done ? null : (_) => setState(() => _answers[i] = o),
              ),
          ]),
        ),
        if (_done && chosen != q.correct) frText('✅ ${q.options[q.correct]} — « ${q.why} »', style: TextStyle(color: AppTheme.success, fontSize: 13.5)),
      ]),
    );
  }
}

// ─── Quick review before each exam ──────────────────────────────────────────
class Ue5QuickReviewPage extends StatelessWidget {
  const Ue5QuickReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final next = ue5QuickReview.where((e) => !e.day.isBefore(today)).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('⚡ قبل الامتحان')),
      body: PageBody(children: [
        arText('مراجعة قصيرة لكل امتحان: شو تركّز عليه بالضبط، وبأي ترتيب. افتح اللي بعده بس.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 14.5, height: 1.5)),
        const SizedBox(height: 10),
        for (final e in ue5QuickReview)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              radius: 20,
              glow: identical(e, next) ? AppTheme.primary : null,
              padding: EdgeInsets.zero,
              child: Theme(
                data: ThemeData(dividerColor: Colors.transparent),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: ExpansionTile(
                    initiallyExpanded: identical(e, next),
                    tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                    expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                    leading: Text(e.emoji, style: const TextStyle(fontSize: 28)),
                    title: arText(e.title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: AppTheme.textPrimary)),
                    subtitle: arText(e.when, style: TextStyle(color: AppTheme.primary, fontSize: 13.5, fontWeight: FontWeight.w700)),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(color: AppTheme.success.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                        child: arText('🙂 ${e.calm}', style: TextStyle(color: AppTheme.textPrimary, fontSize: 14.5, height: 1.5)),
                      ),
                      for (final part in e.parts) ...[
                        const SizedBox(height: 8),
                        arText(part.head, style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.primary, fontSize: 15)),
                        const SizedBox(height: 4),
                        for (final l in part.lines)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: arText('• $l', style: TextStyle(color: AppTheme.textPrimary, fontSize: 14.5, height: 1.5)),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ]),
    );
  }
}

// ─── All the vocabulary in one place ────────────────────────────────────────
class Ue5VocabPage extends StatelessWidget {
  const Ue5VocabPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>().currentLanguage;
    Widget meaning(VocabItem v) {
      final style = TextStyle(color: AppTheme.textSecondary, fontSize: 14);
      if (lang == AppLanguage.arabic) return arText('(${v.ar})', style: style);
      if (lang == AppLanguage.english) return Text('(${v.en})', style: style);
      if (lang == AppLanguage.french) return const SizedBox.shrink();
      return TranslatedText(v.en, style: style);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('📚 المفردات')),
      body: PageBody(children: [
        for (final (i, th) in ue5AllVocab().indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassCard(
              radius: 18,
              padding: EdgeInsets.zero,
              child: Theme(
                data: ThemeData(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  initiallyExpanded: i == 0,
                  tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                  childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  title: arText('${th.title}  ·  ${th.words.length} كلمة', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                  children: [
                    for (final v in th.words)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: Row(children: [
                            IconButton(
                              icon: Icon(Icons.volume_up_rounded, size: 20, color: AppTheme.primary),
                              onPressed: () => TtsService.instance.speak(v.fr, rate: 0.85),
                            ),
                            Expanded(
                              child: Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                                Text(v.fr, style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.textPrimary, fontSize: 15)),
                                meaning(v),
                              ]),
                            ),
                          ]),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ]),
    );
  }
}
