// UE 5 exam (groupe soleil, 2026-27): dates, what each chapter asks, writing
// subjects of about 140 words, Ahmad's own essays corrected, and the oral.
// From the teacher's "Agenda des examens" sheet. French as it is; English is
// translated by the app.

import '../services/deepseek_service.dart';
import 'exam_kit.dart';

class Ue5Date {
  final DateTime day;
  final String what; // English
  const Ue5Date(this.day, this.what);
}

final ue5Calendar = [
  Ue5Date(DateTime(2026, 12, 16), 'Reading exam (compréhension écrite) + revision'),
  Ue5Date(DateTime(2026, 12, 18), 'Listening exam (compréhension orale) + revision'),
  Ue5Date(DateTime(2027, 1, 6), 'Writing exam 13:15-14:15 (about 140 words), then the oral: your turn is at 17:00'),
  Ue5Date(DateTime(2027, 1, 8), 'Oral exams (end), results and corrections'),
  Ue5Date(DateTime(2027, 1, 13), 'Second session'),
];

class Ue5Chapter {
  final String emoji;
  final String title; // French
  final List<String> canDo; // English
  final List<String> grammarIds;
  final String? lessonId;
  const Ue5Chapter(this.emoji, this.title, this.canDo, this.grammarIds, this.lessonId);
}

const ue5Chapters = [
  Ue5Chapter('🎉', 'Langues, fêtes et traditions', [
    'Give advice: to learn a language, to fit in, to take part in a fête, to make a fête a success',
    'Express necessity and will (il faut que, je veux que…)',
    'Tell a meeting with a Belgian person (past tenses + pronouns)',
    'Present how a fête goes, step by step',
    'Give your opinion on a tradition',
    'Use useful expressions at the table and talk about good manners',
    'Give your opinion on clichés about the French, the Belgians or your own country',
  ], ['conseils', 'subjonctif', 'cod_coi', 'pronoms_y_en', 'conjonctions_temps', 'accord_pp', 'opinion_mode'], 'ue5_fetes'),
  Ue5Chapter('📚', 'Vie culturelle', [
    'Give your opinion on a cultural object (book, film, show, exhibition)',
    'Express feelings (je suis étonné que, c\'est bizarre que, je trouve intéressant que…)',
    'Agree and disagree',
    'Say what kind of books you like and give your opinion on reading',
    'Debrief a film or a show',
    'Talk about your TV and streaming habits and the future of TV',
  ], ['opinion_mode', 'subjonctif', 'indefinis', 'mise_en_relief'], 'ue5_culture'),
  Ue5Chapter('🌍', 'Je sauvegarde la Terre, notre maison commune', [
    'Give your opinion on ecology',
    'Present green habits and give your opinion on them',
    'Tell how you became aware of ecology, or a change in your life',
    'Talk about projects for nature, an action plan for a greener city or neighbourhood',
    'Tell a demonstration or an action for the climate',
  ], ['gerondif', 'adverbes_ment', 'passe_compose', 'imparfait', 'plus_que_parfait'], null),
];

/// Writing subjects like the exam's (about 140 words, on a theme seen in class).
const ue5Subjects = [
  ExamSubject('ue5_fete', '🎉', 'Une fête de mon pays',
      "Présentez une fête ou une tradition de votre pays d'origine : quand, où, qui, pourquoi, le déroulement de la journée, ce qu'il faut faire pour bien la vivre et votre avis.",
      ExamFocus.both, minWords: 120, maxWords: 160),
  ExamSubject('ue5_langue', '🗣️', 'Conseils pour apprendre une langue',
      "Un(e) ami(e) de votre pays veut apprendre le français et va bientôt s'installer en Belgique. Écrivez-lui un message : donnez-lui des conseils pour apprendre la langue et pour s'intégrer.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
  ExamSubject('ue5_luc', '🎬', 'Répondre à Luc',
      "Votre ami Luc vous écrit : il veut vous voir bientôt et vous demande de lui conseiller un film, une série ou un livre. Répondez-lui : proposez une sortie et conseillez-lui une œuvre en expliquant pourquoi. Utilisez le subjonctif au moins une fois.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
  ExamSubject('ue5_rencontre', '🤝', 'Une rencontre en Belgique',
      "Racontez une rencontre avec une personne belge : où et quand, comment ça s'est passé, ce que vous avez fait et ressenti. Utilisez les temps du passé et des pronoms compléments.",
      ExamFocus.codCoi, minWords: 120, maxWords: 160),
  ExamSubject('ue5_table', '🍽️', 'Les bonnes manières',
      "Vous êtes invité(e) à manger chez des amis belges. Quelles bonnes manières faut-il respecter ? Comparez avec votre pays et donnez votre avis.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
  ExamSubject('ue5_cliches', '🧩', 'Les clichés',
      "Que pensez-vous des clichés sur les Belges, les Français ou les personnes de votre pays ? Donnez votre opinion avec des exemples.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
  ExamSubject('ue5_oeuvre', '📚', 'Mon avis sur une œuvre',
      "Présentez un livre, un film ou une série que vous avez aimé(e) ou pas : de quoi ça parle, ce qui vous a plu ou déplu, et dites si vous le conseillez.",
      ExamFocus.any, minWords: 120, maxWords: 160),
  ExamSubject('ue5_lecture', '📖', 'La lecture, à quoi ça sert ?',
      "Selon vous, la lecture est-elle encore importante aujourd'hui ? Donnez des avantages et des inconvénients, avec des exemples.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
  ExamSubject('ue5_ecrans', '📺', 'Mes habitudes audiovisuelles',
      "Décrivez vos habitudes : télévision, plateformes, séries, vidéos… Pensez-vous que la télévision va disparaître ? Utilisez des indéfinis (chaque, plusieurs, aucun…).",
      ExamFocus.any, minWords: 120, maxWords: 160),
  ExamSubject('ue5_gestes', '🌍', 'Mes gestes pour la planète',
      "Quels gestes écologiques faites-vous au quotidien ? Lesquels sont les plus utiles selon vous ? Racontez aussi comment vous avez pris conscience de l'écologie.",
      ExamFocus.any, minWords: 120, maxWords: 160),
  ExamSubject('ue5_ville', '🌳', 'Une ville plus verte',
      "Présentez un plan d'action pour rendre votre quartier ou votre ville plus vert(e) : ce qu'il faut faire, qui doit agir et pourquoi.",
      ExamFocus.subjonctif, minWords: 120, maxWords: 160),
];

class Ue5Fix {
  final String wrong;
  final String right;
  final String why; // English
  const Ue5Fix(this.wrong, this.right, this.why);
}

/// Ahmad's own essays from class, corrected, with each correction explained.
class Ue5Essay {
  final String emoji;
  final String title;
  final String subjectId; // the writing subject to practise it again
  final String original;
  final String corrected;
  final List<Ue5Fix> fixes;
  final String tip; // English
  const Ue5Essay(this.emoji, this.title, this.subjectId, this.original, this.corrected, this.fixes, this.tip);
}

const ue5Essays = [
  Ue5Essay('🗣️', "Conseils pour apprendre le français", 'ue5_langue',
      """Salut, j'espère que tu vas bien !
Je suis vraiment content que tu veuilles apprendre le français. Voilà, écoute bien mes conseils.
D'abord, il faut que tu écoutes la radio ou des podcasts en français, même si tu ne comprends pas tout au début. Ensuite, il faut que tu bratiques la langue chaque jour. Puis, il est nécessaire que tu parles avec des gens sans avoir peur. Aussi, il est important que tu lise des livres et des jounaux au moins trois fois par semaine.
Ensuite, il faut que tu n'aies pas peur de faire des erreurs, c'est normal. Enfin, il faut que tu sois patient et que tu apprennes le français petit à petit.
Prends soin de toi et écris-moi.
Ton ami
Ahmad""",
      """Salut,
J'espère que tu vas bien ! Je suis vraiment content que tu veuilles apprendre le français. Voilà mes conseils, écoute-les bien.
D'abord, il faut que tu écoutes la radio ou des podcasts en français, même si tu ne comprends pas tout au début. Ensuite, il faut que tu pratiques la langue chaque jour. Puis, il est nécessaire que tu parles avec des gens sans avoir peur. Il est aussi important que tu lises des livres et des journaux au moins trois fois par semaine. Je te conseille aussi de regarder des séries belges avec des sous-titres en français, et tu pourrais t'inscrire dans une ASBL pour rencontrer des Belges.
De plus, n'aie pas peur de faire des erreurs : c'est normal ! Enfin, il faut que tu sois patient et que tu apprennes le français petit à petit.
Prends soin de toi et écris-moi !
Ton ami,
Ahmad""",
      [
        Ue5Fix('bratiques', 'pratiques', 'Spelling: pratiquer.'),
        Ue5Fix('que tu lise', 'que tu lises', 'Subjonctif with tu always ends in -es.'),
        Ue5Fix('jounaux', 'journaux', 'Spelling: un journal, des journaux.'),
        Ue5Fix('Aussi, il est important…', 'Il est aussi important…', 'At the start of a sentence « aussi » means « so, therefore ». Put it after the verb.'),
        Ue5Fix('Ensuite (a second time)', 'De plus', 'Do not repeat the same connector: d\'abord, ensuite, puis, de plus, enfin.'),
        Ue5Fix('il faut que tu n\'aies pas peur', 'n\'aie pas peur / il ne faut pas que tu aies peur', 'The negation goes on « il faut », or use the imperative: n\'aie pas peur !'),
        Ue5Fix('(only « il faut que »)', 'Je te conseille de… / tu pourrais…', 'The teacher wants several ways to give advice: add je te conseille de, tu devrais, tu pourrais, the imperative.'),
      ],
      'Very good use of the subjonctif. For the exam, aim at 140 words: one more advice with « je te conseille de » or « tu devrais » is enough.'),
  Ue5Essay('🎬', 'Message à Luc (une sortie et un film)', 'ue5_luc',
      """Salut Luc,
Ça va bien ! Et toi ?
Oui, je veux qu'on se voie bientôt. Ce week-end est bien pour moi, il faut qu'on trouve une heure.
Pour sortir, je te propose d'aller au resto ici à Liège, la nourriture est très bonne là-bas après on va faire une rande dans la ville.
En attendant, je te conseille « The Transporter », c'est un bon film d'action avec Jason Statham. C'est une bonne idée de le regarder parce que l'histoire est passionnante et c'est manifique.
Et si tu préfère un livre, je te conseille « Nous serons heureux » de Luc Baba. J'espère qu'on passe un bon moment.
À bientôt.""",
      """Salut Luc,
Ça va bien, et toi ?
Oui, je veux qu'on se voie bientôt ! Ce week-end, c'est parfait pour moi, il faut juste qu'on trouve une heure. Pour sortir, je te propose d'aller au resto ici, à Liège : la nourriture y est très bonne. Après, on pourrait faire une balade dans la ville.
En attendant, je te conseille « Le Transporteur », un très bon film d'action avec Jason Statham. Ce serait une bonne idée de le regarder parce que l'histoire est passionnante et qu'il y a beaucoup de rebondissements. Je ne pense pas que tu sois déçu !
Et si tu préfères un livre, je te conseille « Nous serons heureux » de Luc Baba. C'est un roman touchant et je suis sûr qu'il va te plaire.
J'espère qu'on passera un bon moment ensemble.
À bientôt !
Ahmad""",
      [
        Ue5Fix('une rande', 'une balade (une rando = in nature)', 'In a city you « faites une balade ». Une rando (randonnée) is a hike.'),
        Ue5Fix('là-bas après on va', 'là-bas. Après, on pourrait…', 'One idea per sentence; « on pourrait » is a softer suggestion.'),
        Ue5Fix('manifique', 'magnifique', 'Spelling: ma-gn-ifique.'),
        Ue5Fix('si tu préfère', 'si tu préfères', 'Present tense with tu always ends in -s.'),
        Ue5Fix("J'espère qu'on passe", "J'espère qu'on passera", 'espérer que → indicative, here the future (never the subjonctif).'),
        Ue5Fix('la nourriture est très bonne là-bas', 'la nourriture y est très bonne', 'Use the pronoun y for the place: the chapter grammar.'),
        Ue5Fix('« The Transporter »', '« Le Transporteur »', 'Give the French title of the film when there is one.'),
      ],
      'Add chapter vocabulary (rebondissements, intrigue bien menée, touchant) and a negative opinion with the subjonctif: « Je ne pense pas que tu sois déçu ! »'),
  Ue5Essay('🌙', "Présentation d'une tradition : l'Aïd al-Fitr", 'ue5_fete',
      """Je voudrais vous raconter une tradition de mon pays. C'est l'Aïd Al-Fitr, c'est une fête très importante pour moi et pout tous les musulmans.
D'abord, on porte des vêtement propres et nouveaux. Ensuite, on va à la mosquée pour faire la prière, c'est important. Puis, on mange des plats traditionnels comme le kobbeh, le taboulé et les barbecues. Après, on mange des desserts comme la maamoul et le baklava. Aussi, on rend visite à ses parents.
À l'Aïd, il est important qu'on apporte des cadeaux et qu'on donne de l'argent pour les enfants, et bien que l'on soit patient et gentil avec tout le monde.
À mon avis, il est important de partager ce moment avec les autres. Bien que je sois loin de ma famille et de mon pays, je ne regrette rien.
Merci de m'avoir écouté parler de ma tradition.""",
      """Je voudrais vous présenter une tradition de mon pays : l'Aïd al-Fitr. C'est une fête très importante pour moi et pour tous les musulmans. Elle a lieu à la fin du Ramadan, après un mois de jeûne.
D'abord, on met des vêtements propres et neufs. Ensuite, on va à la mosquée pour faire la prière de l'Aïd. Après avoir prié, on mange des plats traditionnels comme le kebbé, le taboulé et des grillades. Puis, on mange des desserts comme le maamoul et le baklava. On rend aussi visite à sa famille.
Pendant l'Aïd, il est important qu'on offre des cadeaux, qu'on donne de l'argent aux enfants et qu'on soit gentil avec tout le monde. Si vous y participez un jour, il faut absolument que vous goûtiez le maamoul !
À mon avis, il est important de partager ce moment avec les autres. Bien que je sois loin de ma famille et de mon pays, je ne regrette rien.""",
      [
        Ue5Fix('pout', 'pour', 'Spelling.'),
        Ue5Fix('des vêtement … nouveaux', 'des vêtements … neufs', 'Plural -s; new clothes (just bought) = des vêtements neufs.'),
        Ue5Fix('la maamoul', 'le maamoul', 'Le maamoul is masculine.'),
        Ue5Fix("de l'argent pour les enfants", "de l'argent aux enfants", 'donner quelque chose À quelqu\'un.'),
        Ue5Fix("et bien que l'on soit patient", "et qu'on soit patient", '« Bien que » means « although »: here it is just a third « que » after « il est important ».'),
        Ue5Fix('Aussi, on rend visite à ses parents', 'On rend aussi visite à sa famille', '« Aussi » after the verb; « ses parents » are only the father and mother.'),
        Ue5Fix('(no date, no « il faut que vous »)', 'Elle a lieu à la fin du Ramadan… Si vous y participez, il faut que vous…', 'The teacher\'s plan: when / where / who / why, the steps with time words (après avoir prié), « il faut que vous… », then your opinion.'),
      ],
      'This is also your oral subject: learn the plan (présentation, déroulement, « si vous y participez, il faut que vous… », mon avis), say it without reading, and end with « Merci de m\'avoir écouté ! ».'),
];

class Ue5OralTopic {
  final String emoji;
  final String title; // French
  final List<String> questions; // French: what the teacher may ask
  const Ue5OralTopic(this.emoji, this.title, this.questions);
}

/// Themes of the oral interaction (from the exam sheet) with the questions seen in class.
const ue5OralTopics = [
  Ue5OralTopic('🎉', 'Les traditions de Belgique ou de votre pays', [
    'Quelle fête de votre pays préférez-vous ? Pourquoi ?',
    'Comment se déroule cette fête ?',
    'Que faut-il faire si on y participe pour la première fois ?',
    'Avez-vous déjà assisté à une fête belge, au carnaval par exemple ?',
    'À quelles occasions offre-t-on des cadeaux dans votre culture ?',
  ]),
  Ue5OralTopic('🍽️', 'Les bonnes manières', [
    'Quand on est invité, doit-on apporter quelque chose ?',
    "Faut-il arriver à l'heure, à l'avance ou un peu en retard ?",
    'Doit-on terminer son assiette ? Enlever ses chaussures ?',
    "Peut-on arriver à l'improviste chez quelqu'un ?",
    "Qu'est-ce qui est poli ou impoli dans votre pays et en Belgique ?",
  ]),
  Ue5OralTopic('🧩', 'Les stéréotypes sur les Français ou les Belges', [
    'Quels clichés connaissez-vous sur les Belges ? Et sur les Français ?',
    'Quels clichés y a-t-il sur les personnes de votre pays ?',
    'Est-ce que ces clichés sont vrais, selon vous ?',
    'Pourquoi est-ce qu\'il ne faut pas généraliser ?',
  ]),
  Ue5OralTopic('📖', 'Les avantages et les inconvénients de la lecture', [
    'La lecture, c\'est important dans la vie quotidienne ?',
    'Lire, c\'est plus utile que regarder des vidéos ?',
    'Vaut-il mieux lire sur papier ou sur écran ?',
    'Pensez-vous que les livres numériques vont remplacer les livres papier ?',
    'Lire en français, ça aide vraiment à progresser ?',
  ]),
  Ue5OralTopic('📺', 'Les habitudes audiovisuelles', [
    'Combien de temps passez-vous devant un écran ? Quel écran ?',
    'Regardez-vous des programmes seul(e) ou à plusieurs ?',
    'Êtes-vous abonné(e) à des plateformes ? Lesquelles ?',
    'Regardez-vous les séries en VO ou en version doublée ?',
    'Pensez-vous que la télévision va disparaître ?',
  ]),
  Ue5OralTopic('🌍', "L'écologie et les gestes bons pour la planète", [
    'Quels gestes écologiques faites-vous au quotidien ?',
    'Quel geste est le plus utile, selon vous ?',
    'Comment avez-vous pris conscience de l\'écologie ?',
    'Que faudrait-il faire pour rendre votre ville plus verte ?',
    'Vous engagez-vous pour la planète ou pour une cause sociale ?',
  ]),
];

/// The practice exam with the UE 5 exam sheet's themes, grammar and writing subjects.
const ue5ExamProfile = ExamProfile(
  grammarLabel: 'Subjonctif, indicatif ou subjonctif, pronoms (COD/COI, y, en), conjonctions de temps',
  listening: '''   - Choose randomly ONE theme seen in class: a Belgian or foreign fête or tradition (le carnaval de Binche, la Saint-Nicolas, Noël, l'Aïd, gifts around the world), OR people debriefing a film, a show or a book, OR a talk about TV, series and streaming habits.
''',
  reading: '''   - Generate a reading comprehension text (B1 level, ~120-180 words) in French on a theme seen in class: a fête or tradition, learning a language and fitting in in Belgium, a book or film review, or audiovisual habits.
''',
  grammar: '''   - Create exactly 10 multiple-choice questions testing ONLY the grammar of this course:
     - 2 questions on the subjonctif présent after necessity, will or feeling (il faut que, je veux que, je suis content que…), with irregular verbs (être, avoir, aller, faire, pouvoir, savoir, venir, prendre)
     - 2 questions on indicatif or subjonctif after an opinion (je pense que + indicative / je ne pense pas que + subjonctif, je suis sûr que, espérer que + indicative, croyez-vous que + subjonctif), or the infinitive when the subject is the same (je suis content de partir)
     - 2 questions on COD / COI pronouns (le, la, les, lui, leur), including the place before an infinitive and the past participle agreement with avoir
     - 2 questions on the pronouns y and en
     - 2 questions on time conjunctions (avant que + subjonctif, après que / dès que / quand + indicative, avant de + infinitive, après + infinitif passé)
   - Pronoun questions MUST give the noun in a first sentence so the gender, number and preposition are clear.
     ✅ GOOD: "Tu parles souvent à tes voisins ? Oui, je ___ parle souvent." (correct option: leur)
   - Do NOT test the comparatif, the superlatif, the conditionnel, the passive voice or the imperative on its own.
''',
  writing: '''   - Choose exactly ONE of these three prompts randomly (about 140 words):
     - Option A (fete): "Présentez une fête ou une tradition de votre pays : quand, où, qui, pourquoi, le déroulement de la journée, ce qu'il faut faire pour bien la vivre et votre avis."
     - Option B (conseils): "Un ami arrive bientôt à Liège et veut apprendre le français. Écrivez-lui un message avec vos conseils. Utilisez au moins deux fois le subjonctif."
     - Option C (film): "Votre ami Luc veut vous voir bientôt et vous demande de lui conseiller un film, une série ou un livre. Répondez-lui : proposez une sortie et conseillez-lui une œuvre en expliquant pourquoi."
   - Provide a "topic_id" (fete, conseils, or film), a "topic_title" (in French), and a detailed "prompt" instruction in French and the student's language.
''',
);
