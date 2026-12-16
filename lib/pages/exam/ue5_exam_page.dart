import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/exam_kit.dart';
import '../../data/roleplay_scenarios.dart';
import '../../data/ue5_exam.dart';
import '../../data/ue5_lessons.dart';
import '../../data/ue5_notes.dart';
import '../../models/grammar_topic.dart';
import '../../models/lesson_topic.dart';
import '../../services/admin_auth.dart';
import '../../services/lessons_provider.dart';
import '../../services/ui_strings.dart';
import '../../theme/app_theme.dart';
import '../../widgets/motion.dart';
import '../../widgets/translated_text.dart';
import '../../widgets/ui_kit.dart';
import '../grammar/grammar_page.dart';
import '../lessons/dynamic_lesson_page.dart';
import '../roleplay/roleplay_page.dart';
import 'ue5_prep_pages.dart';
import 'writing_practice_page.dart';

/// Everything for the UE 5 exam in one place: the dates, what each chapter
/// asks (a checklist), writing subjects of about 140 words, Ahmad's corrected
/// essays, the oral (plan, grading, topics with an AI examiner) and a full
/// practice exam.
class Ue5ExamPage extends StatefulWidget {
  const Ue5ExamPage({super.key});

  @override
  State<Ue5ExamPage> createState() => _Ue5ExamPageState();
}

class _Ue5ExamPageState extends State<Ue5ExamPage> {
  static const _prefKey = 'ue5_checked';
  Set<String> _checked = {};
  final _tick = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _checked = (p.getStringList(_prefKey) ?? const []).toSet());
    });
  }

  Future<void> _toggle(String key) async {
    setState(() => _checked.contains(key) ? _checked.remove(key) : _checked.add(key));
    _tick.value++;
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_prefKey, _checked.toList());
  }

  @override
  void dispose() {
    _tick.dispose();
    super.dispose();
  }

  void _open(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  GrammarTopic? _grammar(String id) {
    final all = context.read<LessonsProvider>().allGrammar;
    for (final g in all) {
      if (g.id == id) return g;
    }
    for (final g in [...grammarTopics, ...ue5Grammar]) {
      if (g.id == id) return g;
    }
    return null;
  }

  LessonTopic? _lesson(String id) {
    for (final l in context.read<LessonsProvider>().allLessons) {
      if (l.id == id) return l;
    }
    for (final l in ue5Lessons) {
      if (l.id == id) return l;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (!AdminAuth.isLoggedIn) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('🔒 ${tr(context, 'Private page')}', style: TextStyle(color: AppTheme.textSecondary, fontSize: 18))),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('🎯 ${tr(context, 'UE 5 exam')}')),
      body: PageBody(
        children: [
          _countdown(),
          _group('⚡ قبل الامتحان'),
          _tile(0, '⚡', 'مراجعة سريعة قبل كل امتحان', 'قراءة، سماع، كتابة، شفهي: شو تركّز عليه بالضبط', () => _open(const Ue5QuickReviewPage())),
          _tile(-1, '📚', 'المفردات', 'كل الكلمات الصعبة بمحل واحد، مع المعنى والنطق', () => _open(const Ue5VocabPage())),
          _group('📖 ادرس'),
          _tile(1, '🗺️', 'خطة الدراسة', 'شو تدرس وبأي يوم، بالترتيب',
              () => _openSection('🗺️ خطة الدراسة', () => [const Ue5StudyPlan()])),
          _tile(2, '🎯', 'التركات', 'subjonctif ولا indicatif، الكلمات الصغيرة، indéfinis، الضمائر، de / à', () => _open(const Ue5TricksPage())),
          _tile(3, '🔤', 'الأفعال الأساسية', 'présent · subjonctif · passé composé', () => _open(const Ue5VerbsPage())),
          _tile(4, '📌', 'أهم شي (ملخّصات)', 'قواعد الأستاذ بسرعة، مع الأغلاط',
              () => _openSection('📌 أهم شي', () => [for (final n in ue5Notes) _note(n)])),
          _group('✍️ تدرّب'),
          _tile(5, '✍️', 'الكتابة: مواضيعي', 'نصوصي المصحّحة + مواضيع جديدة (كلهم بمحل واحد)', () => _openSection('✍️ الكتابة', () => [
                _writingTips(),
                SectionTitle('📝 ${tr(context, 'My essays, corrected')}'),
                for (final e in ue5Essays) _essayCard(e),
                const SizedBox(height: 6),
                SectionTitle(tr(context, 'Writing: about 140 words')),
                for (final s in ue5Subjects) _subjectCard(s),
              ])),
          _tile(6, '🎤', 'الشفهي', 'الخطة، العلامات، والمواضيع مع ممتحن ذكي', () => _openSection('🎤 الشفهي', () => [
                _oralPlan(),
                const SizedBox(height: 12),
                for (final t in ue5OralTopics) _oralTopic(t),
              ])),
          _tile(7, '🎧', 'قراءة وسماع', 'نصوص من دروس الصف مع المفردات، ونصوص للسماع', () => _open(const Ue5PracticeListPage())),
          _group('📝 اختبر نفسك'),
          _tile(8, '📝', 'الامتحان الأخير', '55 سؤال بأسلوب الأستاذ، مع علامة', () => _open(const Ue5MockExamPage())),
          _group('📚 رجوع للمراجعة'),
          _tile(9, '📚', 'الفصول والدروس المفصّلة', 'اللي لازم تعرفه بكل فصل، بالتفصيل', () => _openSection('📚 الفصول', () => [
                _howItWorks(),
                for (final (i, c) in ue5Chapters.indexed) Entrance(index: i, child: _chapter(c)),
              ])),
        ],
      ),
    );
  }

  /// A page of the exam hub, rebuilt when a checkbox changes.
  void _openSection(String title, List<Widget> Function() children) =>
      _open(_SectionPage(title: title, tick: _tick, children: children));

  Widget _group(String title) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: arText(title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: AppTheme.textTertiary)),
      );

  Widget _tile(int n, String emoji, String title, String sub, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GlassCard(
          radius: 20,
          padding: EdgeInsets.zero,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              leading: Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.primary),
                child: Text(n == 0 ? '⚡' : n < 0 ? '📚' : '$n', style: const TextStyle(color: AppTheme.onColor, fontWeight: FontWeight.w900)),
              ),
              title: arText('$emoji  $title', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: AppTheme.textPrimary)),
              subtitle: arText(sub, style: TextStyle(color: AppTheme.textSecondary, fontSize: 13.5, height: 1.4)),
              trailing: Icon(Icons.chevron_left_rounded, color: AppTheme.primary),
              onTap: onTap,
            ),
          ),
        ),
      );

  // ─── Dates ────────────────────────────────────────────────────────────────
  Widget _countdown() {
    final today = DateUtils.dateOnly(DateTime.now());
    final next = ue5Calendar.where((d) => !d.day.isBefore(today)).firstOrNull;
    final days = next?.day.difference(today).inDays;
    return GlassCard(
      glow: AppTheme.primary,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (next != null)
            Text(
              days == 0 ? tr(context, 'Today!') : tr(context, '{n} days left', {'n': days}),
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppTheme.textPrimary),
            ),
          const SizedBox(height: 10),
          for (final d in ue5Calendar)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 58,
                    child: Text('${d.day.day.toString().padLeft(2, '0')}/${d.day.month.toString().padLeft(2, '0')}',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: d.day.isBefore(today) ? AppTheme.textTertiary : AppTheme.primary)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TranslatedText(d.what,
                        style: TextStyle(
                            color: d.day.isBefore(today) ? AppTheme.textTertiary : AppTheme.textSecondary, height: 1.35)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ─── The essentials ───────────────────────────────────────────────────────
  Widget _note(Ue5Note n) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        radius: 20,
        padding: const EdgeInsets.fromLTRB(14, 2, 14, 10),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            childrenPadding: EdgeInsets.zero,
            leading: Text(n.emoji, style: const TextStyle(fontSize: 24)),
            title: Text(n.title,
                textDirection: TextDirection.ltr,
                style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary, fontSize: 15.5)),
            children: [
              for (final l in n.lines) _noteLine(l),
            ],
          ),
        ),
      ),
    );
  }

  Widget _noteLine(NoteLine l) {
    Widget fr(String text, {Color? color, bool strike = false}) => Text(text,
        textDirection: TextDirection.ltr,
        style: TextStyle(
            color: color ?? AppTheme.textPrimary,
            fontWeight: FontWeight.w700,
            height: 1.45,
            decoration: strike ? TextDecoration.lineThrough : null));
    Widget en(String text) => TranslatedText(text, style: TextStyle(color: AppTheme.textSecondary, height: 1.4));
    Widget box(Color color, String icon, List<Widget> children) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(icon, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children)),
            ],
          ),
        );
    final Widget child = switch (l.kind) {
      NoteKind.rule => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (l.en.isNotEmpty) en(l.en),
            if (l.fr.isNotEmpty)
              Container(
                margin: EdgeInsets.only(top: l.en.isEmpty ? 0 : 4),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: AppTheme.primary.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(10)),
                child: fr(l.fr),
              ),
          ],
        ),
      NoteKind.warn => box(AppTheme.warning, '⚠️', [en(l.en), if (l.fr.isNotEmpty) fr(l.fr)]),
      NoteKind.mistake => box(AppTheme.error, '❌', [
          fr(l.wrong, color: AppTheme.error, strike: true),
          const SizedBox(height: 2),
          fr('✅ ${l.fr}', color: AppTheme.success),
          const SizedBox(height: 4),
          en(l.en),
        ]),
      NoteKind.use => box(AppTheme.success, '✍️', [en(l.en), const SizedBox(height: 4), fr(l.fr)]),
    };
    return Padding(padding: const EdgeInsets.only(bottom: 10), child: child);
  }

  Widget _howItWorks() {
    const parts = [
      ('📖', 'Reading', 'Understand a written text on a theme seen in class and answer questions about it.'),
      ('🎧', 'Listening', 'Understand a video or an audio recording on a theme seen in class and answer questions.'),
      ('✍️', 'Writing', 'Write a text of about 140 words on a theme seen in class. One hour.'),
      ('🎤', 'Speaking, part 1', 'You get two subjects and choose one. You prepare for 10-15 minutes: a presentation (who? where? when? what? why?) and your opinion. Then you present it and the teacher asks you questions.'),
      ('💬', 'Speaking, part 2', 'A discussion about your subject or a theme seen in class: traditions, good manners, stereotypes, reading, TV habits, ecology.'),
    ];
    return Column(
      children: [
        for (final (emoji, title, text) in parts)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassCard(
              radius: 18,
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tr(context, title),
                            style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary, fontSize: 15)),
                        const SizedBox(height: 4),
                        TranslatedText(text, style: TextStyle(color: AppTheme.textSecondary, height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ─── Chapters ─────────────────────────────────────────────────────────────
  Widget _chapter(Ue5Chapter c) {
    final done = c.canDo.where((s) => _checked.contains('${c.title}|$s')).length;
    final lesson = c.lessonId == null ? null : _lesson(c.lessonId!);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        radius: 20,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(c.emoji, style: const TextStyle(fontSize: 26)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(c.title,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                ),
                Text('$done/${c.canDo.length}',
                    style: TextStyle(fontWeight: FontWeight.w900, color: done == c.canDo.length ? AppTheme.success : AppTheme.textTertiary)),
              ],
            ),
            const SizedBox(height: 8),
            for (final s in c.canDo)
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => _toggle('${c.title}|$s'),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        _checked.contains('${c.title}|$s') ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                        size: 20,
                        color: _checked.contains('${c.title}|$s') ? AppTheme.success : AppTheme.textTertiary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: TranslatedText(s, style: TextStyle(color: AppTheme.textSecondary, height: 1.35))),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (lesson != null)
                  ActionChip(
                    avatar: const Text('📖'),
                    label: Text(tr(context, 'Lesson')),
                    onPressed: () => _open(DynamicLessonPage(topic: lesson)),
                  ),
                for (final id in c.grammarIds)
                  if (_grammar(id) case final g?)
                    ActionChip(
                      avatar: Text(g.icon),
                      label: Text(g.title, textDirection: TextDirection.ltr),
                      onPressed: () => _open(grammarPageFor(g)),
                    ),
              ],
            ),
            if (c.lessonId == null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: TranslatedText('Send the class pages of this chapter and it will get its own lesson.',
                    style: TextStyle(color: AppTheme.textTertiary, fontSize: 12.5, height: 1.35)),
              ),
          ],
        ),
      ),
    );
  }

  // ─── Writing ──────────────────────────────────────────────────────────────
  Widget _writingTips() {
    return GlassCard(
      radius: 18,
      padding: const EdgeInsets.all(14),
      child: TranslatedText(
        'Plan: a greeting or an introduction, three short paragraphs with connectors (d\'abord, ensuite, de plus, enfin), then a conclusion with your opinion. '
        'Show the chapter grammar: at least one subjonctif, a negative opinion (je ne pense pas que + subjonctif), a pronoun (y, en, lui, leur), a time conjunction. '
        'Count your words: 120 to 160. Keep 5 minutes to check accents, agreements and verb endings.',
        style: TextStyle(color: AppTheme.textSecondary, height: 1.45),
      ),
    );
  }

  Widget _subjectCard(ExamSubject s) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _open(WritingEditorPage(subject: s)),
        child: GlassCard(
          radius: 20,
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.emoji, style: const TextStyle(fontSize: 26)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.title,
                        textDirection: TextDirection.ltr,
                        style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(s.instruction,
                        textDirection: TextDirection.ltr,
                        style: TextStyle(color: AppTheme.textSecondary, height: 1.4, fontSize: 13.5)),
                  ],
                ),
              ),
              Icon(Icons.edit_note_rounded, color: AppTheme.primary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _essayCard(Ue5Essay e) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _open(Ue5EssayPage(essay: e)),
        child: GlassCard(
          radius: 20,
          glow: AppTheme.warning,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Text(e.emoji, style: const TextStyle(fontSize: 26)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.title,
                        textDirection: TextDirection.ltr,
                        style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary, fontSize: 15)),
                    const SizedBox(height: 2),
                    Text(e.original.isEmpty ? tr(context, 'Model text to learn') : tr(context, '{n} corrections', {'n': e.fixes.length}),
                        style: TextStyle(color: AppTheme.textTertiary, fontSize: 13)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppTheme.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Oral ─────────────────────────────────────────────────────────────────
  Widget _oralPlan() {
    const steps = [
      ('1', 'Présentation générale', 'Qui ? Où ? Quand ? Quoi ? Pourquoi ? « Je voudrais vous présenter… »'),
      ('2', 'Le déroulement', 'D\'abord… Ensuite, après avoir… Dès que… Pendant que… Enfin…'),
      ('3', 'Si vous y participez…', '« …il faut que vous goûtiez / que vous respectiez… »'),
      ('4', 'Mon avis', 'À mon avis… Ce qui me plaît, c\'est… Je ne pense pas que… Bien que…'),
    ];
    return GlassCard(
      radius: 20,
      glow: AppTheme.accent,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TranslatedText('Part 1: your presentation. Prepare it in 10-15 minutes with this plan, then speak without reading (reading gets a failing mark).',
              style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700, height: 1.4)),
          const SizedBox(height: 10),
          for (final (n, title, text) in steps)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 12, backgroundColor: AppTheme.accent, child: Text(n, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900))),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text.rich(
                      TextSpan(children: [
                        TextSpan(text: '$title\n', style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                        TextSpan(text: text, style: TextStyle(color: AppTheme.textSecondary, height: 1.4)),
                      ]),
                      textDirection: TextDirection.ltr,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 4),
          TranslatedText('Graded out of 15: vocabulary /5, grammar /5, pronunciation and fluency /5.',
              style: TextStyle(color: AppTheme.textTertiary, fontSize: 13, height: 1.35)),
          const SizedBox(height: 10),
          Text(tr(context, 'Part 2: the discussion. Practise each theme with the AI examiner:'),
              style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w700, height: 1.4)),
        ],
      ),
    );
  }

  Widget _oralTopic(Ue5OralTopic t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        radius: 20,
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            leading: Text(t.emoji, style: const TextStyle(fontSize: 24)),
            title: Text(t.title,
                textDirection: TextDirection.ltr,
                style: TextStyle(fontWeight: FontWeight.w900, color: AppTheme.textPrimary, fontSize: 15)),
            children: [
              for (final q in t.questions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w900)),
                      Expanded(child: Text(q, textDirection: TextDirection.ltr, style: TextStyle(color: AppTheme.textSecondary, height: 1.35))),
                    ],
                  ),
                ),
              const SizedBox(height: 6),
              GlowButton(
                label: tr(context, 'Practise with the AI examiner'),
                icon: Icons.record_voice_over_rounded,
                colors: [AppTheme.accent, AppTheme.primary],
                onPressed: () => _open(RoleplayChatPage(scenario: _examiner(t))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Scenario _examiner(Ue5OralTopic t) => Scenario(
        'ue5_oral_${t.title.hashCode}',
        t.emoji,
        t.title,
        'Answer the examiner like in the oral exam: give your opinion, a reason and an example each time, and use the subjonctif.',
        'a friendly French teacher in Liège examining a B1 student at the oral exam (production orale en interaction) about « ${t.title} ». '
            'Ask these questions one at a time, react to the answers, ask "Pourquoi ?" or for an example, and keep each turn short: ${t.questions.join(' | ')}',
        'Bonjour ! On va parler un peu de ce thème : ${t.title.toLowerCase()}. ${t.questions.first}',
      );

  // ─── Comprehension ────────────────────────────────────────────────────────
}

/// One of Ahmad's essays: the corrected text, every correction explained, and the original.
class Ue5EssayPage extends StatefulWidget {
  final Ue5Essay essay;
  const Ue5EssayPage({super.key, required this.essay});

  @override
  State<Ue5EssayPage> createState() => _Ue5EssayPageState();
}

class _Ue5EssayPageState extends State<Ue5EssayPage> {
  bool _showOriginal = false;

  int _words(String text) => RegExp(r"[\p{L}'’-]+", unicode: true).allMatches(text).length;

  @override
  Widget build(BuildContext context) {
    final e = widget.essay;
    final subject = ue5Subjects.where((s) => s.id == e.subjectId).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(e.title, textDirection: TextDirection.ltr)),
      body: PageBody(
        children: [
          SectionTitle('✅ ${tr(context, 'Corrected version')} · ${tr(context, '{n} words', {'n': _words(e.corrected)})}'),
          GlassCard(
            radius: 20,
            glow: AppTheme.success,
            padding: const EdgeInsets.all(16),
            child: SelectableText(e.corrected,
                textDirection: TextDirection.ltr,
                style: TextStyle(fontSize: 16, height: 1.6, color: AppTheme.textPrimary)),
          ),
          const SizedBox(height: 10),
          GlassCard(
            radius: 18,
            glow: AppTheme.warning,
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('💡', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(child: TranslatedText(e.tip, style: TextStyle(color: AppTheme.textSecondary, height: 1.4))),
              ],
            ),
          ),
          if (e.fixes.isNotEmpty) SectionTitle('🔧 ${tr(context, 'What was corrected')}'),
          for (final f in e.fixes)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                radius: 16,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(children: [
                        TextSpan(
                            text: f.wrong,
                            style: TextStyle(color: AppTheme.error, decoration: TextDecoration.lineThrough, fontWeight: FontWeight.w700)),
                        TextSpan(text: '  →  ', style: TextStyle(color: AppTheme.textTertiary)),
                        TextSpan(text: f.right, style: TextStyle(color: AppTheme.success, fontWeight: FontWeight.w900)),
                      ]),
                      textDirection: TextDirection.ltr,
                    ),
                    const SizedBox(height: 4),
                    TranslatedText(f.why, style: TextStyle(color: AppTheme.textSecondary, fontSize: 13.5, height: 1.35)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 6),
          if (subject != null)
            GlowButton(
              label: tr(context, 'Write it again, timed, with a correction'),
              icon: Icons.edit_note_rounded,
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WritingEditorPage(subject: subject))),
            ),
          const SizedBox(height: 12),
          if (e.original.isNotEmpty) TextButton.icon(
            onPressed: () => setState(() => _showOriginal = !_showOriginal),
            icon: Icon(_showOriginal ? Icons.expand_less_rounded : Icons.expand_more_rounded),
            label: Text(tr(context, 'My original text')),
          ),
          if (_showOriginal && e.original.isNotEmpty)
            GlassCard(
              radius: 18,
              padding: const EdgeInsets.all(14),
              child: SelectableText(e.original,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(fontSize: 15, height: 1.55, color: AppTheme.textSecondary)),
            ),
        ],
      ),
    );
  }
}

/// One page of the exam hub: a title and a list that is rebuilt on [tick].
class _SectionPage extends StatelessWidget {
  final String title;
  final ValueNotifier<int> tick;
  final List<Widget> Function() children;
  const _SectionPage({required this.title, required this.tick, required this.children});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ValueListenableBuilder<int>(valueListenable: tick, builder: (_, __, ___) => PageBody(children: children())),
      );
}
