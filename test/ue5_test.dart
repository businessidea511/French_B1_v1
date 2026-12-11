import 'package:flutter_test/flutter_test.dart';
import 'package:french_course_b1/data/exam_kit.dart';
import 'package:french_course_b1/data/grammar_tricks.dart';
import 'package:french_course_b1/data/ue5_exam.dart';
import 'package:french_course_b1/data/ue5_notes.dart';
import 'package:french_course_b1/models/grammar_topic.dart';
import 'package:french_course_b1/models/lesson_topic.dart';

void main() {
  test('the two UE 5 chapters are lessons and the new grammar is in the grammar list', () {
    final lessons = lessonTopics.map((l) => l.id).toSet();
    expect(lessons, containsAll(['ue5_fetes', 'ue5_culture', 'ue5_terre']));
    final grammar = grammarTopics.map((g) => g.id).toSet();
    for (final id in ['conseils', 'opinion_mode', 'pronoms_y_en', 'accord_pp', 'conjonctions_temps', 'indefinis', 'mise_en_relief', 'gerondif']) {
      expect(grammar, contains(id));
      expect(curatedTricksFor(id, ''), isNotNull, reason: id);
    }
    // Every chapter links only to grammar that exists.
    for (final c in ue5Chapters) {
      for (final id in c.grammarIds) {
        expect(grammar, contains(id), reason: '${c.title}: $id');
      }
    }
  });

  test('UE 5 writing subjects are about 140 words and stay out of the public list', () {
    final public = examSubjects.map((s) => s.id).toSet();
    expect(ue5Subjects.any((s) => public.contains(s.id)), isFalse);
    for (final s in ue5Subjects) {
      expect(s.minWords <= 140 && s.maxWords >= 140, isTrue, reason: s.id);
    }
    expect(ue5Subjects.map((s) => s.id).toSet().length, ue5Subjects.length, reason: 'ids are unique');
  });

  test('each corrected essay has a subject to practise and explained corrections', () {
    for (final e in ue5Essays) {
      expect(ue5Subjects.any((s) => s.id == e.subjectId), isTrue, reason: e.title);
      // A model text (no original of Ahmad's) has no corrections.
      if (e.original.isNotEmpty) expect(e.fixes, isNotEmpty);
      expect(e.corrected, isNot(e.original));
      for (final f in e.fixes) {
        expect(f.why, isNotEmpty);
      }
    }
  });

  test('the exam dates are in order', () {
    for (var i = 1; i < ue5Calendar.length; i++) {
      expect(ue5Calendar[i].day.isAfter(ue5Calendar[i - 1].day), isTrue);
    }
  });

  test('the UE 5 practice exam asks only the grammar of the exam sheet', () {
    final g = ue5ExamProfile.grammar;
    for (final topic in ['subjonctif', 'COD / COI', 'y and en', 'depuis / depuis que']) {
      expect(g, contains(topic));
    }
    // Comparatif, superlatif, conditionnel and passive were the previous course: only named as things NOT to test.
    expect(g, contains('Do NOT test the comparatif, the superlatif'));
    expect(RegExp(r'questions on (Comparatif|Conditionnel|La voix passive)').hasMatch(g), isFalse);
    expect(ue5ExamProfile.grammarLabel.toLowerCase(), isNot(contains('comparatif')));
    expect(ue5ExamProfile.writing, contains('Liège'));
  });

  test('the essentials cover the exam grammar and the chapters, each line says something', () {
    final titles = ue5Notes.map((n) => n.title).join(' | ');
    for (final t in ['subjonctif : quand', 'petits mots + que', 'COD ou COI', 'Y et EN', 'conseils', 'fêtes', 'Vie culturelle']) {
      expect(titles.toLowerCase(), contains(t.toLowerCase()));
    }
    for (final n in ue5Notes) {
      expect(n.lines, isNotEmpty);
      for (final l in n.lines) {
        expect(l.en.isNotEmpty || l.fr.isNotEmpty, isTrue, reason: n.title);
      }
    }
  });

  test('the subjonctif card puts je pense que (indicatif) and je ne pense pas que (subjonctif) first', () {
    final first = ue5Notes.firstWhere((n) => n.title == 'Le subjonctif : quand ?');
    final pair = first.lines.firstWhere((l) => l.kind == NoteKind.warn);
    expect(pair.fr, "Je pense que c'est vrai. ↔ Je ne pense pas que ce soit vrai.");
    final conj = ue5Notes.firstWhere((n) => n.title.contains('petits mots'));
    final text = conj.lines.map((l) => l.fr).join(' ');
    for (final w in ["avant que", "jusqu'à ce que", "en attendant que", "bien que", "à moins que", "depuis que", "après que", "parce que"]) {
      expect(text, contains(w));
    }
  });

  test('the ecology chapter comes from the class pages, and the teacher card opens the notes', () {
    expect(ue5Chapters.every((c) => c.lessonId != null), isTrue);
    expect(ue5Notes.first.title, contains('prof attend'));
    expect(ue5Notes.any((n) => n.title.contains('sans les pages')), isFalse);
    expect(ue5Subjects.map((s) => s.id), containsAll(['ue5_mode_vie', 'ue5_capsule', 'ue5_lettre_terre', 'ue5_magazine']));
    final ger = grammarTopics.firstWhere((t) => t.id == 'gerondif');
    expect(ger.content.toString(), contains('ayant'));
    final indef = grammarTopics.firstWhere((t) => t.id == 'indefinis').content.toString();
    expect(indef, allOf(contains('Exercise 8.8'), contains('Exercise 8.11'), contains('tous les augmenter')));
    expect(ue5ExamProfile.grammar, contains('indéfinis'));
  });
}
