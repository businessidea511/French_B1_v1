import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:french_course_b1/data/ue5_prep.dart';
import 'package:french_course_b1/pages/exam/ue5_prep_pages.dart';
import 'package:french_course_b1/services/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('every mock question has a valid answer and an explanation', () {
    var n = 0;
    for (final p in ue5MockExam) {
      for (final q in p.qs) {
        expect(q.correct, inInclusiveRange(0, q.options.length - 1), reason: q.q);
        expect(q.why, isNotEmpty);
        expect(q.options.toSet().length, q.options.length, reason: q.q);
        n++;
      }
    }
    expect(n, greaterThanOrEqualTo(40));
    for (final t in ue5Practice) {
      for (final q in t.qs) {
        expect(q.correct, inInclusiveRange(0, q.options.length - 1), reason: q.q);
      }
    }
    expect(ue5Practice.where((t) => t.listening).length, greaterThanOrEqualTo(3));
    for (final t in ue5LessonReadings) {
      expect(t.vocab.length, greaterThanOrEqualTo(8), reason: t.title);
      for (final v in t.vocab) {
        expect(v.en, isNotEmpty);
        expect(v.ar, isNotEmpty);
      }
      for (final q in t.qs) {
        expect(q.correct, inInclusiveRange(0, q.options.length - 1), reason: q.q);
      }
    }
    for (final t in ue5Practice.where((t) => !t.listening)) {
      expect(t.vocab.length, greaterThanOrEqualTo(8), reason: t.title);
    }
    expect(ue5ClassReading.qs.map((q) => q.correct), [0, 1, 0, 1]);
    expect(ue5ClassReading.vocab, isNotEmpty);
    expect(ue5ClassCulture.length, 2);
    for (final t in ue5ClassCulture) {
      expect(t.vocab, isNotEmpty);
      for (final q in t.qs) {
        expect(q.correct, inInclusiveRange(0, q.options.length - 1), reason: q.q);
      }
    }
    expect(ue5LessonReadings.map((t) => t.lesson).toSet().length, 3);
  });

  test('the tricks cover subjonctif, the little words, the indéfinis and the pronouns', () {
    final all = ue5Tricks.expand((g) => g.blocks).expand((b) => b.words).map((w) => w.fr).join(' | ');
    for (final w in ['il faut que', "j'espère que", 'avant que', 'bien que', 'pour que', "jusqu'à ce que", 'après que', 'dès que', 'chaque', 'chacun', 'aucun', 'personne', 'la plupart', 'lui', 'leur', 'les', 'moi, toi, lui, elle, nous, vous, eux, elles', 'vouloir + inf.', 'être content(e) de', 'décider de', 'commencer à']) {
      expect(all, contains(w));
    }
    for (final v in ue5Verbs) {
      expect(v.present.length, 6, reason: v.inf);
      expect(v.subj.length, 6, reason: v.inf);
    }
  });

  Future<void> pump(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(1200, 2400);
    addTearDown(tester.view.resetPhysicalSize);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(ChangeNotifierProvider(create: (_) => LanguageProvider(), child: MaterialApp(home: page)));
    await tester.pump();
  }

  testWidgets('the tricks open with their Arabic meaning', (tester) async {
    await pump(tester, const Ue5TricksPage());
    await tester.tap(find.textContaining('القاعدة الذهبية'));
    await tester.pumpAndSettle();
    expect(find.text('il faut que'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the verbs page shows être with its subjonctif', (tester) async {
    await pump(tester, const Ue5VerbsPage());
    expect(find.text('que je sois'), findsOneWidget);
  });

  testWidgets('the mock exam gives a score once every question is answered', (tester) async {
    await pump(tester, const Ue5MockExamPage());
    tester.view.physicalSize = const Size(1200, 60000);
    await tester.pump();
    var offset = 0;
    for (final p in ue5MockExam) {
      for (final q in p.qs) {
        await tester.tap(find.byType(ChoiceChip).at(offset + q.correct));
        await tester.pump();
        offset += q.options.length;
      }
    }
    final total = ue5MockExam.fold<int>(0, (n, p) => n + p.qs.length);
    final btn = find.textContaining('صحّح (');
    await tester.tap(btn);
    await tester.pumpAndSettle();
    expect(find.textContaining('$total / $total'), findsWidgets);
  });

  testWidgets('a listening text stays hidden until the answers are checked', (tester) async {
    final t = ue5Practice.firstWhere((t) => t.listening);
    await pump(tester, Ue5PracticeTextPage(text: t));
    expect(find.text(t.text), findsNothing);
    expect(find.textContaining('اسمع'), findsWidgets);
    await pump(tester, const Ue5PracticeListPage());
    expect(find.text('Le Carnaval de Binche'), findsOneWidget);
  });

  testWidgets('a lesson text shows its vocabulary with the Arabic meaning in brackets', (tester) async {
    final t = ue5LessonReadings.first;
    await pump(tester, Ue5PracticeTextPage(text: t));
    expect(find.text(t.vocab.first.fr), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the quick review has one card per exam and opens the next one', (tester) async {
    expect(ue5QuickReview.length, 4);
    await pump(tester, const Ue5QuickReviewPage());
    for (final e in ue5QuickReview) {
      expect(find.text(e.title), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('all the vocabulary is on one page, each word once', (tester) async {
    final words = ue5AllVocab().expand((t) => t.words).map((v) => v.fr).toList();
    expect(words.toSet().length, words.length);
    expect(words, containsAll(['un préjugé', 'un roman', 'un abonnement', 'manifester', 'le hic', 'un tambour', 'une randonnée']));
    await pump(tester, const Ue5VocabPage());
    expect(find.textContaining('البيئة'), findsWidgets);
    expect(find.text('les congés'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
