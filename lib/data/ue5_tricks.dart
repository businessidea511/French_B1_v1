// Memory cards for the grammar topics added from the UE 5 class sheets.
// Explanations are English (shown translated), examples are French.

import 'grammar_tricks.dart';

const Map<String, GrammarTricks> ue5Tricks = {
  'conseils': GrammarTricks(
    'Advice goes from soft (tu pourrais) to strong (il faut que + subjonctif, the imperative).',
    [
      MemoryTrick(
        'The ladder of advice',
        'tu pourrais (an idea) → tu devrais (a real advice) → il faut que tu (a must) → the imperative (an order).',
        ['Tu pourrais prendre le bus.', 'Tu devrais te reposer.', 'Il faut que tu dormes.', 'Dors !'],
      ),
      MemoryTrick(
        'Everybody or you?',
        'il faut + infinitif speaks to everybody; il faut que + subjonctif speaks to one person.',
        ['Il faut faire du sport.', 'Il faut que tu fasses du sport.'],
      ),
      MemoryTrick(
        'conseiller À quelqu\'un DE faire',
        'Two little words to remember: à for the person, de before the verb.',
        ['Je te conseille de lire.', 'Je lui conseille de partir tôt.'],
      ),
      MemoryTrick(
        'Show off in the exam',
        'Use at least three different structures in the same text: the teacher counts them.',
        ['Je te conseille de… Tu devrais… N\'aie pas peur !'],
      ),
    ],
    [
      GrammarTrap('Je te conseille que tu lis.', 'Je te conseille de lire.', 'conseiller de + infinitif.'),
      GrammarTrap('Il faut que tu as confiance.', 'Il faut que tu aies confiance.', 'il faut que → subjonctif.'),
      GrammarTrap("N'as pas peur !", "N'aie pas peur !", 'Imperative of avoir: aie.'),
    ],
  ),
  'opinion_mode': GrammarTricks(
    'Sure → indicative; not sure (negative, doubt, question with inversion, feelings) → subjonctif; same subject → infinitive.',
    [
      MemoryTrick(
        'Yes = indicative, no = subjonctif',
        'Je pense que c\'est vrai. → Je ne pense pas que ce soit vrai. The « ne… pas » brings the doubt.',
        ['Je crois qu\'il vient.', 'Je ne crois pas qu\'il vienne.'],
      ),
      MemoryTrick(
        'Inversion = doubt',
        'Pensez-vous que… ? Croyez-vous que… ? take the subjonctif; Est-ce que vous pensez que… ? keeps the indicative.',
        ['Croyez-vous qu\'elle soit là ?', 'Est-ce que vous croyez qu\'elle est là ?'],
      ),
      MemoryTrick(
        'Feelings and possibility → subjonctif',
        'content, surpris, triste, peur, c\'est bizarre que, il est possible que… all open the door to the subjonctif.',
        ['Je suis surpris qu\'il pleuve.', 'Il est possible qu\'il vienne.'],
      ),
      MemoryTrick(
        'One person → infinitive',
        'If it is the same person in both parts, no que: de + infinitif (or the infinitive alone after vouloir, aimer).',
        ['Je suis content de partir.', 'Je voudrais rentrer.'],
      ),
      MemoryTrick(
        'espérer is a rebel',
        'espérer que → indicative (often the future), never the subjonctif.',
        ["J'espère qu'il viendra."],
      ),
    ],
    [
      GrammarTrap('Je pense que ce soit vrai.', "Je pense que c'est vrai.", 'Positive opinion → indicative.'),
      GrammarTrap('Je ne pense pas que ce livre est bon.', 'Je ne pense pas que ce livre soit bon.', 'Negative opinion → subjonctif.'),
      GrammarTrap('Je suis content que je parte.', 'Je suis content de partir.', 'Same subject → de + infinitif.'),
    ],
  ),
  'pronoms_y_en': GrammarTricks(
    'Y replaces a place or « à + thing »; EN replaces « de + thing » or a quantity.',
    [
      MemoryTrick(
        'à… → Y',
        'A place where you are or go, or à + a thing: j\'y vais, j\'y pense, j\'y suis attaché.',
        ["Je vais à Liège. → J'y vais.", "Je pense à mon examen. → J'y pense."],
      ),
      MemoryTrick(
        'de… → EN',
        'A place you come from, de + a thing, or du / de la / des: j\'en viens, j\'en parle, j\'en ai.',
        ["Je viens de la gare. → J'en viens.", "Tu as du pain ? Oui, j'en ai."],
      ),
      MemoryTrick(
        'The number goes to the end',
        'With a number or beaucoup, en takes the noun and the quantity stays at the end.',
        ["J'en ai acheté deux.", "Il n'y en a pas beaucoup."],
      ),
      MemoryTrick(
        'EN = a part, LES = all',
        'Des romans ? J\'en ai lu deux. Ces romans ? Je les ai tous lus.',
        ["J'en connais plusieurs.", 'Je les connais toutes.'],
      ),
    ],
    [
      GrammarTrap("Je pense à ma mère. → J'y pense.", 'Je pense à elle.', 'For people, keep à + elle / lui (y is for things).'),
      GrammarTrap('Des gaufres, j\'en ai faites.', 'Des gaufres, j\'en ai fait.', 'With en, the participle never agrees.'),
      GrammarTrap("J'ai deux. ", "J'en ai deux.", 'A number alone needs en.'),
    ],
  ),
  'accord_pp': GrammarTricks(
    'Être: agree with the subject. Avoir: agree only with a COD placed before. Reflexive: like avoir.',
    [
      MemoryTrick(
        'Être = a mirror',
        'With être the participle copies the subject: -e for a woman, -s for many.',
        ['Elle est partie.', 'Ils sont arrivés.'],
      ),
      MemoryTrick(
        'Avoir looks back',
        'With avoir, look BEFORE the verb: a COD there (la, les, que…) → agree. Nothing before → no agreement.',
        ['Cette lettre, je l\'ai écrite.', "J'ai écrit une lettre."],
      ),
      MemoryTrick(
        'Ask « qui ? / quoi ? »',
        'Elle a lavé quoi ? To find the COD, ask the question after the verb. À qui ? = a COI, which never agrees.',
        ['Les fleurs que j\'ai achetées.', 'Je leur ai parlé.'],
      ),
      MemoryTrick(
        'Reflexive: who is « se » ?',
        'If se is the COD (elle a levé elle-même) → agree. If se is a COI (téléphoner à) → no agreement.',
        ["Elle s'est levée.", 'Ils se sont téléphoné.'],
      ),
    ],
    [
      GrammarTrap('Les clés, je les ai oublié.', 'Les clés, je les ai oubliées.', 'COD les before avoir → agreement.'),
      GrammarTrap('Elle leur a téléphonée.', 'Elle leur a téléphoné.', 'leur is a COI → no agreement.'),
      GrammarTrap("J'ai mangée la pomme.", "J'ai mangé la pomme.", 'The COD comes after → no agreement.'),
    ],
  ),
  'conjonctions_temps': GrammarTricks(
    'Real, finished or simultaneous actions → indicative; actions not yet real (avant que, jusqu\'à ce que, en attendant que) → subjonctif.',
    [
      MemoryTrick(
        'Not yet happened → subjonctif',
        'avant que, jusqu\'à ce que, en attendant que: the action has not happened yet, so subjonctif.',
        ['Pars avant qu\'il pleuve.', 'Attends jusqu\'à ce que je revienne.'],
      ),
      MemoryTrick(
        'Already real → indicative',
        'quand, lorsque, pendant que, dès que, depuis que, après que: real facts, so indicative.',
        ['Dès qu\'il est arrivé, on a mangé.', 'Après qu\'il est parti, j\'ai dormi.'],
      ),
      MemoryTrick(
        'Same subject → avant de / après avoir',
        'One person doing both actions: avant de + infinitif, après + infinitif passé.',
        ['Je lis avant de dormir.', 'Après avoir mangé, je sors.'],
      ),
      MemoryTrick(
        'pendant / depuis + noun or que + verb',
        'pendant trois ans, depuis six mois; with a verb add que: pendant qu\'il dort, depuis qu\'il est là.',
        ['Il a habité à Liège pendant trois ans.', 'Depuis qu\'il est arrivé, il pleut.'],
      ),
    ],
    [
      GrammarTrap('avant que tu pars', 'avant que tu partes', 'avant que + subjonctif.'),
      GrammarTrap('Après manger, je sors.', 'Après avoir mangé, je sors.', 'après + infinitif passé.'),
      GrammarTrap('Pendant il dormait…', "Pendant qu'il dormait…", 'pendant + noun, pendant que + verb.'),
    ],
  ),
  'indefinis': GrammarTricks(
    'Indefinites give a vague quantity (quelques, plusieurs, certains), all (chaque, tout) or none (aucun).',
    [
      MemoryTrick(
        'Chaque is always alone',
        'chaque + one singular noun; for the pronoun say chacun / chacune.',
        ['Chaque soir, je lis.', 'Chacun a son avis.'],
      ),
      MemoryTrick(
        'Aucun hates pas',
        'aucun replaces pas: ne… aucun. Never « ne… pas aucun ».',
        ["Je n'ai aucune idée.", 'Aucun étudiant n\'est venu.'],
      ),
      MemoryTrick(
        'tous: [tou] or [tous] ?',
        'Before a noun: [tou] (tous les jours). Alone as a pronoun: [tous] (Ils sont tous là).',
        ['Tous les jours.', 'Ils viennent tous.'],
      ),
      MemoryTrick(
        "N'importe + question word",
        "n'importe qui, quoi, où, quand, comment, quel: any, no matter which (never pourquoi).",
        ["N'importe où, n'importe quand.", "Tu dis n'importe quoi !"],
      ),
    ],
    [
      GrammarTrap('chaque deux jours', 'tous les deux jours', 'Use tous les with a number.'),
      GrammarTrap("Je n'ai pas aucun ami.", "Je n'ai aucun ami.", 'aucun already makes it negative.'),
      GrammarTrap('quelque livres', 'quelques livres', 'quelques + plural noun.'),
    ],
  ),
  'mise_en_relief': GrammarTricks(
    'Put the important word at the end: Ce qui / Ce que / Ce dont…, c\'est…',
    [
      MemoryTrick(
        'qui before a verb, que before a subject',
        'Ce qui + verbe (ce qui me plaît); ce que + sujet + verbe (ce que j\'aime).',
        ["Ce qui me plaît, c'est la musique.", "Ce que j'aime, c'est lire."],
      ),
      MemoryTrick(
        'avoir besoin de → ce dont',
        'Verbs built with de (avoir besoin de, parler de, avoir envie de) take ce dont.',
        ["Ce dont j'ai besoin, c'est d'un café."],
      ),
      MemoryTrick(
        "c'est or ce sont ?",
        "c'est + singular or a sentence; ce sont + plural noun.",
        ["Ce qui est beau, ce sont les dessins.", "Ce qui est fou, c'est qu'ils aient 15 ans."],
      ),
    ],
    [
      GrammarTrap("Ce que me plaît, c'est…", "Ce qui me plaît, c'est…", 'Before a verb: ce qui.'),
      GrammarTrap("Ce que j'ai besoin, c'est…", "Ce dont j'ai besoin, c'est…", 'avoir besoin DE → dont.'),
    ],
  ),
  'gerondif': GrammarTricks(
    'en + participe présent (nous form - ons + ant): two actions at the same time by the same person.',
    [
      MemoryTrick(
        'From nous to -ant',
        'nous marchons → en marchant; nous finissons → en finissant; nous prenons → en prenant.',
        ['Je chante en marchant.', 'Il a appris en lisant.'],
      ),
      MemoryTrick(
        'The three rebels',
        'être → étant, avoir → ayant, savoir → sachant.',
        ['En étant patient, tu réussiras.', 'En sachant cela, je suis parti.'],
      ),
      MemoryTrick(
        'How? → gérondif',
        'Comment protéger la planète ? En triant, en recyclant, en marchant.',
        ['On économise l\'eau en prenant une douche courte.'],
      ),
      MemoryTrick(
        'One person only',
        'The gérondif and the main verb always share the same subject.',
        ["En sortant, j'ai fermé la porte."],
      ),
    ],
    [
      GrammarTrap('en faisons', 'en faisant', 'Drop -ons, add -ant.'),
      GrammarTrap('en avant', 'en ayant', 'avoir → ayant.'),
      GrammarTrap('en sant', 'en sachant', 'savoir → sachant.'),
    ],
  ),
};
