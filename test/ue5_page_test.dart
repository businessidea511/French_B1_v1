import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:french_course_b1/data/ue5_exam.dart';
import 'package:french_course_b1/data/ue5_notes.dart';
import 'package:french_course_b1/pages/exam/ue5_exam_page.dart';
import 'package:french_course_b1/services/admin_auth.dart';
import 'package:french_course_b1/services/language_provider.dart';
import 'package:french_course_b1/services/lessons_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Widget page) => MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => LessonsProvider()),
      ],
      child: MaterialApp(home: page),
    );

void main() {
  testWidgets('the private page is locked without the admin login', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await AdminAuth.restore();
    await tester.pumpWidget(_app(const Ue5ExamPage()));
    await tester.pump();
    expect(find.text('🔒 Private page'), findsOneWidget);
    expect(find.text('📌 The essentials'), findsNothing);
  });

  testWidgets('logged in: the essentials open with rules, warnings, mistakes and essay tips', (tester) async {
    SharedPreferences.setMockInitialValues({
      'admin_token': 'test',
      'admin_token_expiry': DateTime.now().add(const Duration(hours: 1)).millisecondsSinceEpoch,
    });
    await AdminAuth.restore();
    tester.view.physicalSize = const Size(900, 14000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(const Ue5ExamPage()));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('خطة الدراسة'), findsOneWidget);
    expect(find.textContaining('الامتحان الأخير'), findsWidgets);
    expect(find.textContaining('الكتابة: مواضيعي'), findsOneWidget);
    await tester.tap(find.textContaining('أهم شي (ملخّصات)'));
    await tester.pumpAndSettle();
    for (final n in ue5Notes) {
      expect(find.text(n.title), findsWidgets); // « Donner des conseils » is also a grammar link below
    }

    // Open the first card: the subjonctif rules with a ⚠️, a mistake and a ✍️ essay tip.
    await tester.tap(find.text('Le subjonctif : quand ?').first);
    await tester.pumpAndSettle();
    expect(find.text('⚠️'), findsWidgets);
    expect(find.text('❌'), findsWidgets);
    expect(find.text('✍️'), findsWidgets);
    expect(find.text("✅ J'espère qu'on passera un bon moment."), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the Earth model text shows without corrections or an original', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final earth = ue5Essays.firstWhere((e) => e.subjectId == 'ue5_mode_vie');
    await tester.pumpWidget(_app(Ue5EssayPage(essay: earth)));
    await tester.pump();
    expect(find.textContaining('Petit à petit'), findsOneWidget);
    expect(find.textContaining('What was corrected'), findsNothing);
    expect(find.text('My original text'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
