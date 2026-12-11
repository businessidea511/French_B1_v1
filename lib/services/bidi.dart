import 'dart:ui' show TextAlign, TextDirection;

// Mixed Arabic + French text: each French run is wrapped in Unicode direction
// isolates (U+2066 LRI … U+2069 PDI), so it stays one left-to-right piece in
// the right order inside a right-to-left sentence, even when the line wraps.

final _rtlLetter = RegExp(r'[֐-ࣿיִ-﷿ﹰ-﻿]');

// A Latin run: starts with a Latin letter (or an opening quote/bracket just
// before one), may contain spaces, digits and punctuation, and ends on a
// letter, a digit or closing punctuation. It stops at the first RTL letter.
const _l = r"A-Za-zÀ-ÖØ-öø-ÿŒœ";
final _latinRun = RegExp(
  "(?:[«“\"(]\\s?)?[$_l](?:[${_l}0-9'’\\-\\s.,;:!?…«»“”\"()/+=→↔·%‿]*[${_l}0-9.!?…»”\")%])?",
);

/// True when [text] has Arabic (or another right-to-left script).
bool hasRtl(String text) => _rtlLetter.hasMatch(text);

/// [text] with every Latin run isolated, when it has right-to-left letters;
/// unchanged otherwise. Safe to call twice.
String isolateLatin(String text) {
  if (!hasRtl(text) || text.contains('\u2066')) return text;
  // Each French sentence is its own piece (split after « . » or « ) »), so
  // several of them follow the Arabic reading order when the line wraps.
  return text.replaceAllMapped(_latinRun, (m) {
    final pieces = m[0]!.replaceAllMapped(_sentenceGap, (g) => '\u2069${g[0]}\u2066');
    return '\u2066$pieces\u2069';
  });
}

/// The direction a text should be drawn in, from its own letters: right to
/// left with Arabic, left to right with only Latin letters (so a French
/// sentence keeps its full stop at the end inside the Arabic app), null for
/// text with no letters (emoji, numbers), which follows the page.
TextDirection? textDirFor(String text) {
  if (hasRtl(text)) return TextDirection.rtl;
  if (_latinLetter.hasMatch(text)) return TextDirection.ltr;
  return null;
}

final _sentenceGap = RegExp(r'(?<=[.)])\s+(?=\S)');
final _latinLetter = RegExp('[$_l]');

/// Keeps a text on the page's side (right in Arabic) whatever its own
/// direction, so fixing the word order does not move it across the screen.
TextAlign alignForPage(TextDirection page) => page == TextDirection.rtl ? TextAlign.right : TextAlign.left;
