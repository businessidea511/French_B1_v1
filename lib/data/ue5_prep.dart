// UE 5 exam prep, for Ahmad: the tricks (subjonctif or indicatif, the little
// words before que, the indéfinis) with their exact Arabic meaning, the key
// verbs with the forms he needs, a study plan in order, and a final mock
// exam in the teacher's style. Arabic and French as they are (no machine
// translation): this is his private page.

enum PrepKind { subj, ind, inf, info }

/// One word or phrase: French, its Arabic meaning, an example and its Arabic.
class PrepWord {
  final String fr;
  final String ar;
  final String ex;
  final String exAr;
  const PrepWord(this.fr, this.ar, [this.ex = '', this.exAr = '']);
}

class PrepBlock {
  final PrepKind kind;
  final String title; // Arabic
  final List<PrepWord> words;
  const PrepBlock(this.kind, this.title, this.words);
}

class PrepMistake {
  final String wrong;
  final String right;
  final String why; // Arabic
  const PrepMistake(this.wrong, this.right, this.why);
}

class PrepGroup {
  final String emoji;
  final String title; // Arabic
  final String intro; // Arabic
  final List<String> tricks; // Arabic, French inside
  final List<PrepBlock> blocks;
  final List<PrepMistake> mistakes;
  const PrepGroup(this.emoji, this.title, this.intro, this.tricks, this.blocks, [this.mistakes = const []]);
}

const ue5Tricks = <PrepGroup>[
  PrepGroup('⚖️', 'subjonctif ولا indicatif؟ القاعدة الذهبية',
      'كل شي بيبلّش بـ que: اسأل حالك، الشي اللي بعد que هو حقيقة أكيدة، ولا شعور أو رغبة أو لازم أو شك؟',
      [
        'حقيقة، شي أكيد، شي بتعرفو أو بتظنّو ← indicatif (الفعل العادي: est, a, va).',
        'شعور، رغبة، "لازم"، شك، شي لسا ما صار ← subjonctif (soit, ait, aille, fasse).',
        'نفس الشخص بالجملتين ← بلا que، بنحط infinitif: Je veux partir (أنا بدي فلّ) ≠ Je veux que tu partes (بدي إنت تفل).',
        'مع الشعور ونفس الشخص ← de + infinitif: Je suis content de te voir.',
        'السؤال اللي بيكشف: إذا بتقدر تقول بالعربي "بعرف/متأكد/بظن إنو" ← indicatif. إذا بتقول "بدي/لازم/خايف/مبسوط/ما بظن إنو" ← subjonctif.',
        'الفخ الأكبر: j\'espère que (بتمنى إنو) ← indicatif، مش subjonctif!',
      ],
      [
        PrepBlock(PrepKind.subj, 'لازم / ضروري ← subjonctif', [
          PrepWord('il faut que', 'لازم إنو', 'Il faut que tu sois patient.', 'لازم تكون صبور.'),
          PrepWord('il ne faut pas que', 'ما لازم إنو', 'Il ne faut pas que tu aies peur.', 'ما لازم تخاف.'),
          PrepWord('il est nécessaire que', 'ضروري إنو', 'Il est nécessaire que tu pratiques.', 'ضروري تتمرّن.'),
          PrepWord("c'est important que / il est important que", 'مهم إنو', "C'est important que chacun fasse un geste.", 'مهم إنو كل واحد يعمل حركة.'),
          PrepWord('il vaut mieux que', 'الأحسن إنو', 'Il vaut mieux que tu viennes tôt.', 'الأحسن تجي بكّير.'),
        ]),
        PrepBlock(PrepKind.subj, 'بدي / بتمنى (رغبة) ← subjonctif', [
          PrepWord('je veux que', 'بدي إنو', 'Je veux que tu viennes.', 'بدي تجي.'),
          PrepWord('je voudrais que', 'بحب لو / بدي إنو (بلطف)', 'Je voudrais que tu lises ce livre.', 'بحب لو تقرا هالكتاب.'),
          PrepWord('je souhaite que', 'بتمنى إنو', 'Je souhaite que tu réussisses.', 'بتمنالك تنجح.'),
          PrepWord('je préfère que', 'بفضّل إنو', 'Je préfère qu\'on aille au cinéma.', 'بفضّل نروح عالسينما.'),
          PrepWord('je propose que', 'بقترح إنو', 'Je propose qu\'on se voie samedi.', 'بقترح نشوف بعض السبت.'),
        ]),
        PrepBlock(PrepKind.subj, 'شعور ← subjonctif', [
          PrepWord('je suis content(e) / heureux(-se) que', 'مبسوط إنو', 'Je suis content que tu veuilles apprendre le français.', 'مبسوط إنك بدك تتعلّم فرنسي.'),
          PrepWord('je suis ravi(e) que', 'كتير مبسوط إنو', 'Je suis ravi que tu sois là.', 'كتير مبسوط إنك هون.'),
          PrepWord('je suis triste que', 'زعلان إنو', 'Je suis triste que la Terre ne soit pas en bonne santé.', 'زعلان إنو الأرض مش بخير.'),
          PrepWord("j'ai peur que", 'خايف إنو', "J'ai peur qu'il soit en retard.", 'خايف يتأخّر.'),
          PrepWord('je suis étonné(e) / surpris(e) que', 'متفاجئ إنو', 'Je suis étonné que tu ne connaisses pas ce film.', 'متفاجئ إنك ما بتعرف هالفيلم.'),
          PrepWord("c'est dommage que", 'حرام / مع الأسف إنو', "C'est dommage que tu partes.", 'حرام إنك رايح.'),
          PrepWord("c'est bien / c'est mal que", 'منيح / مش منيح إنو', "C'est bien que chacun fasse un effort.", 'منيح إنو كل واحد يعمل جهد.'),
        ]),
        PrepBlock(PrepKind.subj, 'شك / ممكن / ما بظن ← subjonctif', [
          PrepWord('je ne pense pas que', 'ما بظن إنو', 'Je ne pense pas que ce soit vrai.', 'ما بظن إنو هالشي صحيح.'),
          PrepWord('je ne crois pas que', 'ما بعتقد إنو', 'Je ne crois pas qu\'il vienne.', 'ما بعتقد إنو جاي.'),
          PrepWord('je ne trouve pas que', 'ما بشوف إنو', 'Je ne trouve pas que ce film soit ennuyeux.', 'ما بشوف إنو الفيلم مملّ.'),
          PrepWord('je doute que', 'بشك إنو', 'Je doute qu\'il ait raison.', 'بشك إنو معو حق.'),
          PrepWord('il est possible que / il se peut que', 'ممكن إنو', 'Il est possible qu\'il pleuve.', 'ممكن تشتي.'),
          PrepWord('il est impossible que', 'مستحيل إنو', 'Il est impossible qu\'on soit 100 % vert.', 'مستحيل نكون أخضر ١٠٠٪.'),
          PrepWord('penses-tu que… ? / crois-tu que… ?', 'بتظن إنو…؟ (سؤال بالقلب)', 'Penses-tu que la télé disparaisse ?', 'بتظن إنو التلفزيون رح يختفي؟'),
        ]),
        PrepBlock(PrepKind.ind, 'أكيد / بظن / بعرف ← indicatif', [
          PrepWord('je pense que', 'بظن إنو', "Je pense que c'est vrai.", 'بظن إنو صحيح.'),
          PrepWord('je crois que', 'بعتقد إنو', 'Je crois qu\'il viendra.', 'بعتقد إنو رح يجي.'),
          PrepWord('je trouve que', 'بشوف / بلاقي إنو (رأي)', 'Je trouve que ce livre est passionnant.', 'بشوف إنو هالكتاب بيشدّ.'),
          PrepWord('je suis sûr(e) que / je suis certain(e) que', 'متأكد إنو', 'Je suis sûr qu\'il va te plaire.', 'متأكد إنو رح يعجبك.'),
          PrepWord('je sais que', 'بعرف إنو', 'Je sais que tu es occupé.', 'بعرف إنك مشغول.'),
          PrepWord("j'espère que", 'بتمنى / بأمل إنو ⚠️', "J'espère qu'on passera un bon moment.", 'بتمنى نقضّي وقت حلو.'),
          PrepWord('il est évident / clair / certain que', 'واضح / أكيد إنو', 'Il est évident que la planète va mal.', 'واضح إنو الكوكب مش منيح.'),
          PrepWord('il me semble que / il paraît que', 'بيبيّنلي / بيقولوا إنو', 'Il paraît que ce film est génial.', 'بيقولوا إنو الفيلم رائع.'),
          PrepWord('je suis d\'accord que', 'موافق إنو', '', ''),
        ]),
        PrepBlock(PrepKind.info, 'الرأي بلا que ← جملة عادية (indicatif)', [
          PrepWord('à mon avis,', 'برأيي', "À mon avis, c'est une bonne idée.", 'برأيي هيدي فكرة منيحة.'),
          PrepWord('selon moi, / pour moi, / d\'après moi,', 'حسب رأيي / بالنسبة إلي', 'Selon moi, ce n\'est pas un problème de riches.', 'حسب رأيي، هيدا مش مشكلة الأغنياء.'),
          PrepWord('personnellement,', 'شخصياً', 'Personnellement, je préfère les livres.', 'شخصياً، بفضّل الكتب.'),
          PrepWord('je suis d\'accord / je ne suis pas d\'accord', 'موافق / مش موافق', '', ''),
          PrepWord("d'un côté…, de l'autre…", 'من جهة…، ومن جهة تانية…', '', ''),
        ]),
      ],
      [
        PrepMistake('Je pense que ce soit vrai.', "Je pense que c'est vrai.", 'je pense que = رأي عادي ← indicatif.'),
        PrepMistake('Je ne pense pas que c\'est vrai.', 'Je ne pense pas que ce soit vrai.', 'النفي بيعمل شك ← subjonctif.'),
        PrepMistake("J'espère que tu viennes.", "J'espère que tu viendras.", 'espérer دايماً indicatif (عادةً مستقبل).'),
        PrepMistake('À mon avis que c\'est bien.', "À mon avis, c'est bien.", 'بعد à mon avis ما في que، في فاصلة.'),
        PrepMistake('Selon moi, ce ne soit pas grave.', "Selon moi, ce n'est pas grave.", 'selon moi بيضل indicatif حتى بالنفي.'),
        PrepMistake('Je suis content que je vois ce film.', 'Je suis content de voir ce film.', 'نفس الشخص ← de + infinitif.'),
        PrepMistake('Je veux que je parte.', 'Je veux partir.', 'نفس الشخص ← infinitif.'),
      ]),
  PrepGroup('🔗', 'الكلمات الصغيرة قبل que (الزمن والهدف والسبب)',
      'نفس الفكرة: إذا الشي اللي بعد que لسا ما صار، أو هدف، أو شرط، أو "مع إنو" ← subjonctif. إذا صار فعلاً أو سبب حقيقي ← indicatif.',
      [
        'قبل / لحد / ريثما = الشي لسا ما صار ← subjonctif: avant que, jusqu\'à ce que, en attendant que.',
        'بعد / أول ما / لما / من وقت / وقت ما = الشي صار أو عم يصير ← indicatif: après que, dès que, quand, depuis que, pendant que.',
        'مشان / بشرط / إلا إذا / مع إنو / من دون ما ← subjonctif: pour que, à condition que, à moins que, bien que, sans que.',
        'لأنو / بما إنو / بينما ← indicatif: parce que, puisque, alors que, tandis que.',
        'نفس الشخص؟ بدّل que بـ de + infinitif: avant de partir, pour apprendre, sans parler. وبعد: après avoir + participe (après avoir mangé, après être arrivé).',
        'بعد الكلمة اسم ولا فعل؟ اسم أو مدّة ← بلا que: depuis deux ans, pendant trois mois, avant le dîner. فاعل وفعل ← مع que: depuis que je suis ici, pendant que je cuisine.',
      ],
      [
        PrepBlock(PrepKind.subj, '+ subjonctif', [
          PrepWord('avant que', 'قبل ما', 'Termine ça avant que tu partes.', 'خلّص هيدا قبل ما تفل.'),
          PrepWord("jusqu'à ce que", 'لحد ما', "J'attends jusqu'à ce qu'il revienne.", 'بستنى لحد ما يرجع.'),
          PrepWord('en attendant que', 'ريثما / لحتى (وأنا ناطر)', 'Je mange une pomme en attendant que le bus arrive.', 'باكل تفاحة ريثما يجي الباص.'),
          PrepWord('pour que / afin que', 'مشان / كرمال (هدف)', "Je t'explique pour que tu comprennes.", 'عم اشرحلك مشان تفهم.'),
          PrepWord('bien que', 'مع إنو', 'Bien que je sois loin, je ne regrette rien.', 'مع إني بعيد، ما ندمان على شي.'),
          PrepWord('à condition que', 'بشرط إنو', 'Je viens à condition que tu sois là.', 'بجي بشرط تكون هون.'),
          PrepWord('à moins que', 'إلا إذا', 'On sort, à moins qu\'il pleuve.', 'منطلع، إلا إذا شتّت.'),
          PrepWord('sans que', 'من دون ما', 'Il part sans que je le sache.', 'بيفل من دون ما اعرف.'),
          PrepWord('de peur que', 'خوفاً من إنو', '', ''),
        ]),
        PrepBlock(PrepKind.ind, '+ indicatif', [
          PrepWord('après que', 'بعد ما', 'On part après qu\'il a parlé.', 'منفل بعد ما حكى.'),
          PrepWord('dès que / aussitôt que', 'أول ما', 'Je me douche dès que je rentre.', 'بتحمّم أول ما ارجع.'),
          PrepWord('quand / lorsque', 'لمّا', 'Quand je suis fatigué, je lis.', 'لما كون تعبان بقرا.'),
          PrepWord('pendant que', 'وقت ما / بينما (بنفس الوقت)', 'Pendant qu\'il cherchait un emploi, il a rencontré Julie.', 'وقت ما كان عم يدوّر على شغل، تعرّف على جولي.'),
          PrepWord('depuis que', 'من وقت ما', 'Depuis que je suis en Belgique, je parle mieux.', 'من وقت ما صرت ببلجيكا عم احكي أحسن.'),
          PrepWord('au moment où', 'باللحظة اللي', '', ''),
          PrepWord('parce que', 'لأنو', 'Je reste parce que je suis fatigué.', 'بضل لأني تعبان.'),
          PrepWord('puisque / comme', 'بما إنو', 'Puisque tu es là, on commence.', 'بما إنك هون، منبلّش.'),
          PrepWord('alors que / tandis que', 'بينما (مقارنة)', 'Il aime lire alors que moi, je préfère les films.', 'هو بيحب القراية بينما أنا بفضّل الأفلام.'),
        ]),
        PrepBlock(PrepKind.inf, 'نفس الشخص ← de + infinitif / بلا que', [
          PrepWord('avant de + infinitif', 'قبل ما (نفس الشخص)', 'Je regarde la télé avant de dormir.', 'بتفرّج عالتلفزيون قبل ما نام.'),
          PrepWord('après avoir / être + participe', 'بعد ما (نفس الشخص)', "J'ai déménagé après avoir visité la ville.", 'نقلت بعد ما زرت المدينة.'),
          PrepWord('pour + infinitif', 'مشان', 'Je lis pour apprendre.', 'بقرا مشان اتعلّم.'),
          PrepWord('sans + infinitif', 'من دون ما', 'Parle sans avoir peur.', 'احكي من دون ما تخاف.'),
          PrepWord('en + participe présent (gérondif)', 'وأنا عم… / عن طريق', "J'éteins la lumière en sortant.", 'بطفي الضو وأنا طالع.'),
        ]),
        PrepBlock(PrepKind.info, 'مع اسم أو مدّة ← بلا que', [
          PrepWord('depuis + مدّة / تاريخ', 'صارلي… (وبعدو مستمر)', "J'habite à Liège depuis deux ans.", 'صرلي سنتين ساكن بلييج.'),
          PrepWord('pendant + مدّة', 'لمدّة (وخلص)', "J'ai habité à Namur pendant trois ans.", 'سكنت بنامور تلت سنين.'),
          PrepWord('il y a + مدّة', 'من… (بالماضي)', 'Je suis arrivé il y a deux ans.', 'وصلت من سنتين.'),
          PrepWord('avant / après + اسم', 'قبل / بعد', 'avant le dîner, après le cours', 'قبل العشا، بعد الدرس'),
          PrepWord('dans + مدّة', 'بعد… (بالمستقبل)', 'Je pars dans deux jours.', 'بفل بعد يومين.'),
        ]),
      ],
      [
        PrepMistake("Depuis qu'il cherchait un emploi, il a rencontré Julie.", "Pendant qu'il cherchait un emploi, il a rencontré Julie.", 'صار شي وقت ما كان التاني عم يصير ← pendant que. (غلطتك بالامتحان)'),
        PrepMistake("après avoir j'ai visité", 'après avoir visité', 'بعد après avoir بيجي الـ participe دغري. (غلطتك بالامتحان)'),
        PrepMistake('avant que tu pars', 'avant que tu partes', 'avant que ← subjonctif.'),
        PrepMistake('bien que je suis loin', 'bien que je sois loin', 'bien que ← subjonctif.'),
        PrepMistake('après qu\'il soit parti', "après qu'il est parti", 'après que ← indicatif (بالامتحان).'),
        PrepMistake('avant que je parte (أنا وأنا)', 'avant de partir', 'نفس الشخص ← avant de + infinitif.'),
      ]),
  PrepGroup('🔢', 'الـ indéfinis: كل، ولا واحد، كم، بعض…',
      'هالكلمات بتحكي عن كمية مش محددة، أو الكل، أو ولا شي. بالتمرين اللي بيعطيك فيه كلمات وبيقلك "حطها بمكانها"، اتبع الخطوات بالترتيب.',
      [
        '١. في اسم بعد الفراغ؟ ← كلمة مع اسم: chaque, tout le/toute la/tous les/toutes les, aucun(e), quelques, plusieurs, certain(e)s, différent(e)s.',
        '٢. ما في اسم، الكلمة لحالها؟ ← ضمير: chacun(e), tout, tous, toutes, aucun(e), quelques-un(e)s, plusieurs, certain(e)s, la plupart, personne, rien, quelqu\'un, quelque chose.',
        '٣. الاسم مفرد؟ ← chaque, tout/toute, aucun(e). جمع؟ ← tous/toutes les, quelques, plusieurs, certain(e)s.',
        '٤. مذكر ولا مؤنث؟ ← aucun/aucune، chacun/chacune، tout/toute، tous/toutes، certains/certaines. (chaque و plusieurs ما بيتغيروا)',
        '٥. الجملة نفي (ولا…)؟ ← aucun, personne, rien مع ne، وبلا pas أبداً.',
        'اللفظ: tous جنب اسم ← "تو" (tous les jours). tous لحالها = كلّهم ← "توس" (Ils sont tous là).',
      ],
      [
        PrepBlock(PrepKind.info, 'مع اسم (adjectif)', [
          PrepWord('chaque + اسم مفرد', 'كل (واحد واحد)', 'Chaque jour, je lis un peu.', 'كل يوم بقرا شوي.'),
          PrepWord('tout le / toute la + مفرد', 'كل الـ… (كامل)', 'toute la journée, tout le week-end', 'كل النهار، كل الويكند'),
          PrepWord('tous les / toutes les + جمع', 'كل الـ… (جمع)', 'tous les jours, toutes les semaines', 'كل يوم (كل الأيام)، كل جمعة'),
          PrepWord('aucun / aucune + مفرد (+ ne)', 'ولا… (ولا واحد)', "Je n'ai aucune idée.", 'ما عندي ولا فكرة.'),
          PrepWord('quelques + جمع', 'كم / شويّة', "J'ai lu quelques livres.", 'قريت كم كتاب.'),
          PrepWord('plusieurs + جمع', 'كذا / عدّة', 'Je suis abonné à plusieurs plateformes.', 'مشترك بكذا منصة.'),
          PrepWord('certains / certaines + جمع', 'بعض', 'Certaines personnes sont sympathiques.', 'بعض الناس لطاف.'),
          PrepWord('le / la / les même(s)', 'نفس الـ', "J'ai le même pull.", 'عندي نفس الكنزة.'),
          PrepWord('un(e) autre / d\'autres', 'واحد تاني / غيرهن', 'Je veux une autre part.', 'بدي قطعة تانية.'),
          PrepWord('différent(e)s / divers(es) + جمع', 'مختلفة / متنوّعة', 'différentes catégories de films', 'أنواع أفلام مختلفة'),
          PrepWord("n'importe quel(le)(s) + اسم", 'أي… (ما بتفرق)', "n'importe quel film", 'أي فيلم'),
        ]),
        PrepBlock(PrepKind.info, 'لحالها (pronom)', [
          PrepWord('chacun / chacune', 'كل واحد / كل وحدة', 'Chacun a son avis.', 'كل واحد إلو رأيه.'),
          PrepWord('tout', 'كل شي', 'Tout va bien.', 'كل شي منيح.'),
          PrepWord('tous [توس] / toutes', 'كلّهم / كلّهن', 'Ils sont tous venus.', 'كلّهم إجو.'),
          PrepWord('tout le monde (+ فعل مفرد)', 'كل الناس / الكل', 'Tout le monde est là.', 'الكل هون.'),
          PrepWord('aucun / aucune (ne… / n\'en… aucun)', 'ولا واحد', "Des œufs ? Il n'y en a aucun.", 'بيض؟ ما في ولا وحدة.'),
          PrepWord('personne (ne…)', 'ولا حدا', "Je ne connais personne. Personne n'est venu.", 'ما بعرف حدا. ما إجا حدا.'),
          PrepWord('rien (ne…)', 'ولا شي', "Je n'ai rien compris.", 'ما فهمت شي.'),
          PrepWord("quelqu'un", 'حدا / شخص', "Quelqu'un m'a appelé.", 'حدا دقّلي.'),
          PrepWord('quelque chose', 'شي', 'Tu as compris quelque chose ?', 'فهمت شي؟'),
          PrepWord('quelques-uns / quelques-unes', 'كم واحد / كم وحدة', 'Seuls quelques-uns sont absents.', 'بس كم واحد غايبين.'),
          PrepWord('plusieurs / certains', 'كذا واحد / بعضهم', 'Certains se sont ennuyés.', 'بعضهم ملّوا.'),
          PrepWord('la plupart (+ فعل جمع)', 'أغلبهم / معظمهم', 'La plupart vont au bureau en métro.', 'أغلبهم بيروحوا عالشغل بالمترو.'),
          PrepWord("n'importe qui / quoi / où / quand / comment", 'أي حدا / أي شي / وين ما كان / أي وقت / كيف ما كان', "Tu fais n'importe quoi !", 'عم تعمل أي شي! (بلا تفكير)'),
        ]),
      ],
      [
        PrepMistake('chaque jours', 'chaque jour', 'chaque + مفرد.'),
        PrepMistake('Chaque a son avis.', 'Chacun a son avis.', 'لحالها بلا اسم ← chacun.'),
        PrepMistake('Je ne connais pas personne.', 'Je ne connais personne.', 'personne بتاخد محل pas.'),
        PrepMistake("Je n'ai pas aucune idée.", "Je n'ai aucune idée.", 'aucun بتاخد محل pas.'),
        PrepMistake('Aucun émission', 'Aucune émission', 'émission مؤنث. (غلطة بتمرين الصف 8.8)'),
        PrepMistake('Tous le monde', 'Tout le monde', 'le monde مذكر مفرد ← tout.'),
        PrepMistake('tout la journée / tout les jours', 'toute la journée / tous les jours', 'tout بيمشي مع الاسم.'),
        PrepMistake('chaque deux jours', 'tous les deux jours', 'كل يومين = tous les deux jours.'),
        PrepMistake('Tout le monde sont là.', 'Tout le monde est là.', 'tout le monde ← فعل مفرد.'),
      ]),
  PrepGroup('🎯', 'الضمائر: COD / COI (le, la, les, lui, leur) و y / en',
      'الضمير بيمنع التكرار: بدل ما تقول "شفت أخي، حكيت أخي"، بتقول "شفته، حكيتله". السؤال الوحيد: الفعل بياخد à ولا لأ؟',
      [
        'COD = المفعول المباشر، بلا حرف (الهاء بالعربي: شفتُه، بحبّها). اسأل: qui ? أو quoi ? ← le / la / l\' / les.',
        'COI = مع à + شخص (اللام بالعربي: حكيتلّه، بعتلها). اسأل: à qui ? ← lui (له أو لها) / leur (إلهن).',
        'lui = له أو لها (مذكر ومؤنث نفس الشي!). leur = إلهن، وما بياخد s أبداً قبل الفعل.',
        'لا تخلط: les = هن (COD، شفتهن). leur = إلهن (COI، حكيتلهن). leur livre = كتابهن (هون مش ضمير).',
        'me / te / nous / vous نفسهن COD و COI: Il me voit (بيشوفني) — Il me parle (بيحكيلي).',
        'المكان: الضمير قبل الفعل: Je le vois. بالنفي: Je ne le vois pas. بالـ passé composé قبل avoir: Je l\'ai vu. مع فعلين قبل الـ infinitif: Je vais le voir.',
        'بالأمر الإيجابي الضمير بعد الفعل، و me ← moi: Regarde-le ! Donne-moi ça ! Parle-lui ! بس بالنفي بيرجع قبل: Ne le regarde pas !',
        'passé composé مع COD قبل avoir ← الـ participe بيمشي معه: La pizza ? Je l\'ai mangée. Les films ? Je les ai vus. (مع lui / leur ما في اتفاق: Je lui ai parlé.)',
        'y = لهونيك أو لهالشي (à + مكان أو شي): Je vais à Liège ← J\'y vais. Je pense à l\'examen ← J\'y pense.',
        'en = منّه أو منهن (de + شي، أو كمية): Je bois du café ← J\'en bois. J\'ai deux frères ← J\'en ai deux. Je parle de mon voyage ← J\'en parle.',
        'مع شخص بعد à أو de (penser à, parler de) ← moi / toi / lui / elle / eux: Je pense à ma mère ← Je pense à elle.',
        'ترتيب ضميرين: me/te/nous/vous ← le/la/les ← lui/leur ← y ← en. Il me le donne. Je le lui donne. Il y en a.',
      ],
      [
        PrepBlock(PrepKind.info, 'COD (بلا حرف): مين؟ شو؟', [
          PrepWord('me (m\')', 'ني (إلي)', 'Il me regarde.', 'عم يتطلّع فيّي.'),
          PrepWord('te (t\')', 'ك (إلك)', 'Je t\'aime.', 'بحبّك.'),
          PrepWord('le (l\')', 'ـه (هو، مذكر)', 'Ce film ? Je le regarde.', 'هالفيلم؟ عم اتفرّج عليه.'),
          PrepWord('la (l\')', 'ـها (هي، مؤنث)', 'Ma sœur ? Je la vois demain.', 'أختي؟ بشوفها بكرا.'),
          PrepWord('nous / vous', 'نا / كن', 'Il nous invite.', 'عازمنا.'),
          PrepWord('les', 'ـهن (جمع)', 'Mes amis ? Je les appelle.', 'رفقاتي؟ بدقّلهن.'),
        ]),
        PrepBlock(PrepKind.info, 'COI (مع à + شخص): لمين؟', [
          PrepWord('me / te', 'لي / لك', 'Tu me téléphones ?', 'بتدقّلي؟'),
          PrepWord('lui', 'له أو لها', 'Je parle à Luc / à Julie ← Je lui parle.', 'بحكيلّه / بحكيلها.'),
          PrepWord('nous / vous', 'لنا / لكن', 'Il nous écrit.', 'بيكتبلنا.'),
          PrepWord('leur', 'إلهن', 'Je donne un cadeau à mes parents ← Je leur donne un cadeau.', 'بعطيهن هدية.'),
        ]),
        PrepBlock(PrepKind.info, 'أفعال مع à + شخص ← lui / leur', [
          PrepWord('parler à, téléphoner à, répondre à', 'يحكي لـ، يدق لـ، يرد على', 'Je lui réponds.', 'برد عليه.'),
          PrepWord('donner à, offrir à, envoyer à, écrire à', 'يعطي، يهدي، يبعت، يكتب لـ', 'Je leur envoie un message.', 'ببعتلهن رسالة.'),
          PrepWord('dire à, demander à, conseiller à, expliquer à', 'يقول، يسأل، ينصح، يشرح لـ', 'Je te conseille de lire.', 'بنصحك تقرا.'),
          PrepWord('plaire à, ressembler à, sourire à', 'يعجب، يشبه، يبتسم لـ', 'Ce film lui plaît.', 'الفيلم عاجبه.'),
        ]),
        PrepBlock(PrepKind.info, 'أفعال بلا حرف ← le / la / les (فخاخ!)', [
          PrepWord('aider qqn', 'يساعد (بلا à!)', 'J\'aide ma mère ← Je l\'aide.', 'بساعدها.'),
          PrepWord('écouter / regarder qqn', 'يسمع / يتطلّع على', 'Je l\'écoute.', 'عم اسمعه.'),
          PrepWord('attendre / chercher qqn', 'يستنى / يدوّر على', 'Je les attends.', 'عم استناهن.'),
          PrepWord('appeler / inviter / remercier qqn', 'يدق لـ / يعزم / يشكر', 'Je l\'appelle ce soir.', 'بدقّله الليلة.'),
        ]),
        PrepBlock(PrepKind.info, 'moi, toi… (الضمائر المنفصلة): أنا، إنت، هو…', [
          PrepWord('moi, toi, lui, elle, nous, vous, eux, elles', 'أنا، إنت، هو، هي، نحنا، إنتو، هن (مذكر)، هن (مؤنث)', '', ''),
          PrepWord('للتأكيد', 'أنا (من جهتي)', 'Moi, je préfère les livres.', 'أنا، بفضّل الكتب.'),
          PrepWord('بعد حرف جر (avec, pour, chez, sans, à côté de)', 'معي، إلك، عندو…', 'Tu viens avec moi ? Je vais chez eux.', 'جاي معي؟ رايح لعندهن.'),
          PrepWord('بعد c\'est', 'هو أنا / هو هو', 'C\'est moi ! C\'est lui qui a gagné.', 'أنا! هو اللي ربح.'),
          PrepWord('بالجواب القصير', 'وأنا كمان / أنا لأ', 'Moi aussi. Moi non plus. Et toi ?', 'وأنا كمان. وأنا كمان لأ. وإنت؟'),
          PrepWord('بالمقارنة', 'أكتر مني', 'Il est plus grand que moi.', 'هو أطول مني.'),
          PrepWord('penser à / parler de + شخص', 'بفكّر فيه، بحكي عنه', 'Je pense à toi. On parle de lui.', 'عم فكّر فيك. عم نحكي عنه.'),
          PrepWord('بالأمر', 'ني / لي', 'Aide-moi ! Dis-moi la vérité !', 'ساعدني! قلّي الحقيقة!'),
        ]),
        PrepBlock(PrepKind.info, 'y و en', [
          PrepWord('y = à + مكان أو شي', 'لهونيك / فيه', 'Tu vas à Liège ? Oui, j\'y vais. Tu penses à l\'examen ? Oui, j\'y pense.', 'رايح عليها؟ إيه، رايح. بتفكّر فيه؟ إيه.'),
          PrepWord('en = de + شي / كمية', 'منّه / عنه', 'Tu veux du thé ? Oui, j\'en veux. Tu as des frères ? J\'en ai deux.', 'بدّك منّه؟ إيه. عندك إخوة؟ عندي تنين.'),
          PrepWord('il y en a / il n\'y en a pas', 'في منّه / ما في', 'Des œufs ? Il n\'y en a plus.', 'بيض؟ ما ضل.'),
        ]),
      ],
      [
        PrepMistake('Je lui aime.', 'Je l\'aime.', 'aimer qqn بلا à ← COD.'),
        PrepMistake('Je lui aide.', 'Je l\'aide.', 'aider qqn بلا à ← COD.'),
        PrepMistake('Je le téléphone.', 'Je lui téléphone.', 'téléphoner à ← COI.'),
        PrepMistake('Je leurs parle.', 'Je leur parle.', 'leur الضمير ما بياخد s.'),
        PrepMistake('Je les parle.', 'Je leur parle.', 'parler à ← leur، مش les.'),
        PrepMistake('Je vais le lui voir.', 'Je vais le voir.', 'voir بياخد COD بس.'),
        PrepMistake('J\'ai le vu.', 'Je l\'ai vu.', 'الضمير قبل avoir.'),
        PrepMistake('La lettre ? Je l\'ai écrit.', 'La lettre ? Je l\'ai écrite.', 'COD مؤنث قبل avoir ← الـ participe بيتغيّر.'),
        PrepMistake('Donne-me le livre !', 'Donne-moi le livre !', 'بالأمر me ← moi.'),
        PrepMistake('Je pense à lui (للمكان)', 'J\'y pense.', 'à + شي أو مكان ← y؛ à + شخص ← à lui / à elle.'),
        PrepMistake('Moi je suis d\'accord, et toi aussi ? — Moi aussi pas.', 'Moi non plus.', 'نفي + نفي ← moi non plus.'),
        PrepMistake('Il est plus grand que je.', 'Il est plus grand que moi.', 'بعد que بالمقارنة ← moi.'),
      ]),
  PrepGroup('🔀', 'de ولا à ولا بلا حرف؟ (قبل الـ infinitif)',
      'الحرف قبل الفعل التاني بيتحدد بالفعل أو الصفة اللي قبله، مش بالمعنى. الحل: احفظ الفعل مع حرفه.',
      [
        'فعل من الأفعال الشائعة (vouloir, pouvoir, devoir, aimer, préférer, savoir, falloir) ← infinitif مباشرة، بلا حرف: Je veux partir. ما بنقول "Je veux de partir".',
        'être + صفة (content, heureux, fier, triste, important, facile…) ← de + infinitif: Je suis content de voir ce film. ناقصها de = غلط.',
        'أفعال بتاخد de: décider de, essayer de, finir de, arrêter de, oublier de, refuser de, avoir envie de.',
        'أفعال بتاخد à: commencer à, apprendre à, réussir à, hésiter à, continuer à, aider qqn à.',
        'القاعدة العملية: فعل شائع ← مباشرة. être + صفة ← de. غير هيك ← احفظ الفعل مع حرفه.',
        'نفس الشخص ← infinitif. شخصين مختلفين ← que + subjonctif: Je veux partir ≠ Je veux que tu partes.',
      ],
      [
        PrepBlock(PrepKind.inf, 'بلا حرف (مباشرة)', [
          PrepWord('vouloir + inf.', 'بدي', 'Je veux partir.', 'بدي فلّ.'),
          PrepWord('pouvoir + inf.', 'بقدر', 'Je peux venir demain.', 'بقدر إجي بكرة.'),
          PrepWord('devoir + inf.', 'لازم (عليّ)', 'Je dois travailler.', 'لازم أشتغل.'),
          PrepWord('aimer / préférer + inf.', 'بحب / بفضّل', "J'aime lire. Je préfère rester.", 'بحب أقرا. بفضّل أضلّ.'),
          PrepWord('savoir + inf.', 'بعرف (أعمل)', 'Je sais nager.', 'بعرف أسبح.'),
          PrepWord('il faut + inf.', 'لازم (عام)', 'Il faut trier les déchets.', 'لازم نفرز النفايات.'),
        ]),
        PrepBlock(PrepKind.info, 'être + صفة + de', [
          PrepWord('être content(e) de', 'مبسوط إنو', 'Je suis content de voir ce film.', 'مبسوط إني بشوف هالفيلم.'),
          PrepWord('être heureux(-se) / fier(-ère) de', 'سعيد / فخور إنو', 'Je suis fier de parler français.', 'فخور إني بحكي فرنسي.'),
          PrepWord("c'est facile / difficile de", 'سهل / صعب إنو', "C'est difficile de se lever tôt.", 'صعب تقوم بكّير.'),
          PrepWord('il est important / utile de', 'مهم / مفيد إنو', 'Il est important de partager.', 'مهم نشارك.'),
        ]),
        PrepBlock(PrepKind.info, 'أفعال + de', [
          PrepWord('décider de', 'يقرر', "J'ai décidé de partir.", 'قررت فلّ.'),
          PrepWord('essayer de', 'يحاول', "J'essaie de comprendre.", 'عم حاول أفهم.'),
          PrepWord('finir / arrêter de', 'يخلّص / يوقّف', "J'ai fini de manger. Il arrête de fumer.", 'خلّصت أكل. عم يوقّف تدخين.'),
          PrepWord('oublier de', 'ينسى', "N'oublie pas de trier.", 'لا تنسى تفرز.'),
          PrepWord('refuser de', 'يرفض', 'Elle refuse de venir.', 'ترفض تجي.'),
          PrepWord('avoir envie de', 'بدّو (نفسو)', "J'ai envie de voyager.", 'نفسي أسافر.'),
        ]),
        PrepBlock(PrepKind.info, 'أفعال + à', [
          PrepWord('commencer à', 'يبدأ', 'Je commence à comprendre.', 'عم ابدأ أفهم.'),
          PrepWord('apprendre à', 'يتعلّم', "J'apprends à nager.", 'عم تعلّم أسبح.'),
          PrepWord('réussir à', 'ينجح (بـ)', "J'ai réussi à trouver la gare.", 'نجحت ألاقي المحطة.'),
          PrepWord('continuer à', 'يكمّل', 'Je continue à étudier.', 'عم كمّل دراسة.'),
          PrepWord('hésiter à', 'يتردّد', "J'hésite à partir.", 'عم تردّد أفلّ.'),
        ]),
      ],
      [
        PrepMistake('Je veux de partir.', 'Je veux partir.', 'vouloir بلا حرف.'),
        PrepMistake('Je suis content voir ce film.', 'Je suis content de voir ce film.', 'être + صفة ← de.'),
        PrepMistake("J'ai décidé partir.", "J'ai décidé de partir.", 'décider ← de.'),
        PrepMistake('Je commence de comprendre.', 'Je commence à comprendre.', 'commencer ← à.'),
      ]),
];

/// A key verb: présent, passé composé, subjonctif, with its Arabic meaning.
class KeyVerb {
  final String inf;
  final String ar;
  final List<String> present; // je, tu, il, nous, vous, ils
  final String pc; // passé composé, je form
  final List<String> subj; // que je, que tu, qu'il, que nous, que vous, qu'ils
  final String ex; // an example using the subjonctif
  const KeyVerb(this.inf, this.ar, this.present, this.pc, this.subj, this.ex);
}

const ue5VerbTricks = <String>[
  'الـ subjonctif العادي: خود فعل ils بالحاضر، شيل -ent، وزيد: e, es, e, ions, iez, ent. مثلاً ils parlent ← que je parle، ils finissent ← que je finisse.',
  'nous و vous بالـ subjonctif متل الـ imparfait: que nous parlions, que vous parliez.',
  'الـ passé composé = avoir أو être (بالحاضر) + participe: j\'ai mangé, je suis allé.',
  'مع être (وبيمشي الـ participe مع الفاعل، elle est allée): aller, venir, partir, arriver, entrer, sortir, rester, tomber, naître, mourir, monter, descendre, retourner، وكل الأفعال اللي فيها se (je me suis levé).',
  'الـ participe: -er ← é (parlé)، -ir ← i (fini)، والشاذّين: été, eu, fait, pu, voulu, dû, su, venu, pris, mis, dit, vu, lu, écrit.',
];

const ue5Verbs = <KeyVerb>[
  KeyVerb('être', 'يكون', ['je suis', 'tu es', 'il est', 'nous sommes', 'vous êtes', 'ils sont'], "j'ai été",
      ['que je sois', 'que tu sois', "qu'il soit", 'que nous soyons', 'que vous soyez', "qu'ils soient"], 'Il faut que tu sois patient.'),
  KeyVerb('avoir', 'يكون عندو', ["j'ai", 'tu as', 'il a', 'nous avons', 'vous avez', 'ils ont'], "j'ai eu",
      ["que j'aie", 'que tu aies', "qu'il ait", 'que nous ayons', 'que vous ayez', "qu'ils aient"], "Il ne faut pas que tu aies peur."),
  KeyVerb('aller', 'يروح', ['je vais', 'tu vas', 'il va', 'nous allons', 'vous allez', 'ils vont'], 'je suis allé(e)',
      ["que j'aille", 'que tu ailles', "qu'il aille", 'que nous allions', 'que vous alliez', "qu'ils aillent"], "Je propose qu'on aille au cinéma."),
  KeyVerb('faire', 'يعمل', ['je fais', 'tu fais', 'il fait', 'nous faisons', 'vous faites', 'ils font'], "j'ai fait",
      ['que je fasse', 'que tu fasses', "qu'il fasse", 'que nous fassions', 'que vous fassiez', "qu'ils fassent"], "Il faut que chacun fasse un petit geste."),
  KeyVerb('pouvoir', 'يقدر', ['je peux', 'tu peux', 'il peut', 'nous pouvons', 'vous pouvez', 'ils peuvent'], "j'ai pu",
      ['que je puisse', 'que tu puisses', "qu'il puisse", 'que nous puissions', 'que vous puissiez', "qu'ils puissent"], "Je suis content que tu puisses venir."),
  KeyVerb('vouloir', 'بدّو / يريد', ['je veux', 'tu veux', 'il veut', 'nous voulons', 'vous voulez', 'ils veulent'], "j'ai voulu",
      ['que je veuille', 'que tu veuilles', "qu'il veuille", 'que nous voulions', 'que vous vouliez', "qu'ils veuillent"], "Je suis content que tu veuilles apprendre le français."),
  KeyVerb('devoir', 'لازم / مجبور', ['je dois', 'tu dois', 'il doit', 'nous devons', 'vous devez', 'ils doivent'], "j'ai dû",
      ['que je doive', 'que tu doives', "qu'il doive", 'que nous devions', 'que vous deviez', "qu'ils doivent"], "Je suis triste que tu doives partir."),
  KeyVerb('savoir', 'يعرف', ['je sais', 'tu sais', 'il sait', 'nous savons', 'vous savez', 'ils savent'], "j'ai su",
      ['que je sache', 'que tu saches', "qu'il sache", 'que nous sachions', 'que vous sachiez', "qu'ils sachent"], "Il faut que tu saches nager."),
  KeyVerb('venir', 'يجي', ['je viens', 'tu viens', 'il vient', 'nous venons', 'vous venez', 'ils viennent'], 'je suis venu(e)',
      ['que je vienne', 'que tu viennes', "qu'il vienne", 'que nous venions', 'que vous veniez', "qu'ils viennent"], "Je veux que tu viennes à ma fête."),
  KeyVerb('prendre', 'ياخد', ['je prends', 'tu prends', 'il prend', 'nous prenons', 'vous prenez', 'ils prennent'], "j'ai pris",
      ['que je prenne', 'que tu prennes', "qu'il prenne", 'que nous prenions', 'que vous preniez', "qu'ils prennent"], "Il faut que tu prennes le temps."),
  KeyVerb('mettre', 'يحط / يلبس', ['je mets', 'tu mets', 'il met', 'nous mettons', 'vous mettez', 'ils mettent'], "j'ai mis",
      ['que je mette', 'que tu mettes', "qu'il mette", 'que nous mettions', 'que vous mettiez', "qu'ils mettent"], "Il faut que vous mettiez des vêtements neufs."),
  KeyVerb('dire', 'يقول', ['je dis', 'tu dis', 'il dit', 'nous disons', 'vous dites', 'ils disent'], "j'ai dit",
      ['que je dise', 'que tu dises', "qu'il dise", 'que nous disions', 'que vous disiez', "qu'ils disent"], "Je doute qu'il dise la vérité."),
  KeyVerb('voir', 'يشوف', ['je vois', 'tu vois', 'il voit', 'nous voyons', 'vous voyez', 'ils voient'], "j'ai vu",
      ['que je voie', 'que tu voies', "qu'il voie", 'que nous voyions', 'que vous voyiez', "qu'ils voient"], "Je veux qu'on se voie bientôt."),
  KeyVerb('lire', 'يقرا', ['je lis', 'tu lis', 'il lit', 'nous lisons', 'vous lisez', 'ils lisent'], "j'ai lu",
      ['que je lise', 'que tu lises', "qu'il lise", 'que nous lisions', 'que vous lisiez', "qu'ils lisent"], "Il est important que tu lises des livres."),
  KeyVerb('écrire', 'يكتب', ["j'écris", 'tu écris', 'il écrit', 'nous écrivons', 'vous écrivez', 'ils écrivent'], "j'ai écrit",
      ["que j'écrive", 'que tu écrives', "qu'il écrive", 'que nous écrivions', 'que vous écriviez', "qu'ils écrivent"], "Je voudrais que tu m'écrives."),
  KeyVerb('parler (‑er)', 'يحكي (متل كل أفعال ‑er)', ['je parle', 'tu parles', 'il parle', 'nous parlons', 'vous parlez', 'ils parlent'], "j'ai parlé",
      ['que je parle', 'que tu parles', "qu'il parle", 'que nous parlions', 'que vous parliez', "qu'ils parlent"], "Il faut que tu parles avec des gens."),
  KeyVerb('finir (‑ir)', 'يخلّص (متل choisir, réussir)', ['je finis', 'tu finis', 'il finit', 'nous finissons', 'vous finissez', 'ils finissent'], "j'ai fini",
      ['que je finisse', 'que tu finisses', "qu'il finisse", 'que nous finissions', 'que vous finissiez', "qu'ils finissent"], "Je veux que tu finisses avant ce soir."),
  KeyVerb('partir', 'يفل / يسافر (متل sortir, dormir)', ['je pars', 'tu pars', 'il part', 'nous partons', 'vous partez', 'ils partent'], 'je suis parti(e)',
      ['que je parte', 'que tu partes', "qu'il parte", 'que nous partions', 'que vous partiez', "qu'ils partent"], "Termine ça avant que tu partes."),
];

/// The study plan, in order (from 11/12 to the writing exam on 06/01).
class StudyStep {
  final String when;
  final String emoji;
  final String title; // Arabic
  final List<String> todo; // Arabic
  const StudyStep(this.when, this.emoji, this.title, this.todo);
}

const ue5StudyPlan = <StudyStep>[
  StudyStep('11 → 15/12', '🎯', 'التركات والأفعال', [
    'كل يوم مجموعة تركات وحدة (٤ مجموعات)، واقرا الأغلاط ❌ ← ✅ بصوت عالي.',
    'كل يوم ٤-٥ أفعال: الحاضر + الـ subjonctif + الـ passé composé. اكتبهن مرة على ورقة.',
    'قبل النوم: ١٠ دقايق "أهم شي" (الخطوة ٤).',
  ]),
  StudyStep('16/12', '📖', 'امتحان القراءة', [
    'اقرا الأسئلة قبل النص.',
    '"Cite 3…" ← انسخ الكلمات من النص متل ما هيي.',
    'vrai / faux ← دوّر على الجملة بالنص.',
  ]),
  StudyStep('18/12', '🎧', 'امتحان السمع', [
    'قبله بيوم: اسمع podcast فرنسي سهل ١٥ دقيقة.',
    'اكتب كلمات مفتاحية بس، مش جمل كاملة.',
  ]),
  StudyStep('19 → 31/12', '✍️', 'المواضيع الأربعة', [
    'كل ٣ أيام موضوع: العيد ← النصايح ← لوك ← الأرض.',
    'احفظ الخطة والجمل الجوكر، مش كل كلمة.',
    'اكتبه من جديد بالمؤقّت (زر "اكتبه من جديد") وشوف التصحيح.',
    'تأكد من قائمة الأستاذ: ٢ subjonctif، ٢ رأي، ٣ كلمات زمن، indéfini، نصيحة.',
  ]),
  StudyStep('1 → 4/1', '🎤', 'الشفهي', [
    'كل يوم احكي موضوع بصوت عالي دقيقتين بلا ما تقرا.',
    'جرّب الممتحن الذكي بمواضيع الشفهي تحت.',
  ]),
  StudyStep('5/1', '📝', 'الامتحان الأخير', [
    'اعمل الامتحان الأخير تحت وشوف علامتك.',
    'راجع بسرعة دروس الجرامر المفصّلة مرة وحدة، بس اللي غلطت فيه.',
    'نام بكّير.',
  ]),
  StudyStep('6/1', '🏁', 'يوم الامتحان', [
    'الكتابة ١٣:١٥: اكتب للقارئ (Chers lecteurs / Salut Luc)، وحوالي ١٤٠ كلمة.',
    'آخر ٥ دقايق: accents، -s تبع tu، قائمة الأستاذ.',
    'الشفهي الساعة ١٧:٠٠: نقّي موضوع من مواضيعك.',
  ]),
];

/// The final mock exam, in the teacher's style: grammar used in sentences,
/// a short Belgian text, then the writing task.
class MockQ {
  final String q;
  final List<String> options;
  final int correct;
  final String why; // Arabic
  const MockQ(this.q, this.options, this.correct, this.why);
}

class MockPart {
  final String title; // French, like the exam sheet
  final String arHint; // Arabic
  final String text; // a reading text, or ''
  final List<MockQ> qs;
  const MockPart(this.title, this.arHint, this.qs, [this.text = '']);
}

const _dp = ['depuis', 'depuis que', 'pendant', 'pendant que', 'il y a'];

const ue5MockExam = <MockPart>[
  MockPart('1) Complète avec « depuis », « depuis que », « pendant », « pendant que » ou « il y a ».', 'مدّة ← بلا que. فاعل وفعل ← مع que.', [
    MockQ("J'habite à Liège ___ deux ans.", _dp, 0, 'بعدو ساكن ← depuis + مدّة.'),
    MockQ('Je suis arrivé en Belgique ___ deux ans.', _dp, 4, 'شي صار بالماضي ← il y a.'),
    MockQ("___ je suis en Belgique, je parle mieux français.", _dp, 1, 'فاعل وفعل، من وقت ما ← depuis que.'),
    MockQ("Avant, j'ai travaillé à Namur ___ six mois.", _dp, 2, 'مدّة وخلصت ← pendant.'),
    MockQ('___ je cuisinais, mon frère regardait la télé.', _dp, 3, 'بنفس الوقت ← pendant que.'),
  ]),
  MockPart('2) Indicatif, subjonctif ou infinitif ?', 'حقيقة/رأي ← indicatif. لازم/بدي/شعور/شك ← subjonctif. نفس الشخص ← infinitif.', [
    MockQ('Je pense que ce film ___ intéressant.', ['est', 'soit'], 0, 'je pense que ← indicatif.'),
    MockQ('Je ne pense pas que ce film ___ intéressant.', ['est', 'soit'], 1, 'النفي ← subjonctif.'),
    MockQ('Il faut que tu ___ patient.', ['es', 'sois', 'être'], 1, 'il faut que ← subjonctif.'),
    MockQ("J'espère que tu ___ bientôt.", ['viendras', 'viennes'], 0, 'espérer ← indicatif (الفخ!).'),
    MockQ('Je suis content que tu ___ là.', ['es', 'sois'], 1, 'شعور ← subjonctif.'),
    MockQ("Je suis sûr qu'il ___ raison.", ['a', 'ait'], 0, 'متأكد ← indicatif.'),
    MockQ("C'est important que nous ___ nos déchets.", ['trions', 'triions'], 1, 'subjonctif، nous ← -ions: triions.'),
    MockQ('Je veux ___ en Belgique.', ['rester', 'que je reste'], 0, 'نفس الشخص ← infinitif.'),
    MockQ("À mon avis, l'écologie ___ un sujet important.", ['est', 'soit'], 0, 'à mon avis ← indicatif.'),
    MockQ("Je doute qu'il ___ la vérité.", ['dit', 'dise'], 1, 'شك ← subjonctif.'),
  ]),
  MockPart('3) Les petits mots : choisis la bonne forme.', 'قبل/لحد/ريثما/مع إنو/مشان ← subjonctif. بعد/أول ما/لأنو ← indicatif.', [
    MockQ('Termine ça avant que tu ___.', ['pars', 'partes'], 1, 'avant que ← subjonctif.'),
    MockQ('Dès que je ___ chez moi, je me douche.', ['rentre', 'rentrer'], 0, 'dès que ← indicatif.'),
    MockQ("J'ai déménagé après avoir ___ la ville.", ['visité', 'visiter', "j'ai visité"], 0, 'après avoir + participe.'),
    MockQ('Je regarde la télé avant de ___.', ['dormir', 'dors', 'dorme'], 0, 'avant de + infinitif.'),
    MockQ("J'attends en attendant que mon ami ___.", ['vient', 'vienne'], 1, 'en attendant que ← subjonctif.'),
    MockQ("Bien qu'il ___ froid, on sort.", ['fait', 'fasse'], 1, 'bien que ← subjonctif.'),
    MockQ('On sort parce que nous ___ libres.', ['sommes', 'soyons'], 0, 'parce que ← indicatif.'),
    MockQ("Je t'explique pour que tu ___.", ['comprends', 'comprennes'], 1, 'pour que ← subjonctif.'),
  ]),
  MockPart('4) Les indéfinis : place le bon mot.', 'اسم بعدها؟ مفرد ولا جمع؟ مذكر ولا مؤنث؟ نفي؟', [
    MockQ('___ jour, je fais mes devoirs.', ['Chaque', 'Chacun', 'Tous'], 0, 'مع اسم مفرد ← chaque.'),
    MockQ('Mes amis ? ___ a son avis.', ['Chaque', 'Chacun', 'Tous'], 1, 'لحالها ← chacun.'),
    MockQ("Je n'ai ___ idée.", ['aucun', 'aucune', 'pas aucune'], 1, 'idée مؤنث، وبلا pas.'),
    MockQ("Il y a quelqu'un ? Non, il n'y a ___.", ['personne', 'rien', 'aucun'], 0, 'ولا حدا ← personne.'),
    MockQ("J'ai travaillé ___ la journée.", ['tout', 'toute', 'tous'], 1, 'la journée مؤنث مفرد ← toute.'),
    MockQ('Je regarde le journal ___ les soirs.', ['tout', 'tous', 'toutes'], 1, 'les soirs مذكر جمع ← tous.'),
    MockQ('___ de mes amis regardent des séries en VO.', ['La plupart', 'Chaque', 'Aucun'], 0, 'أغلب + فعل جمع ← la plupart.'),
    MockQ("J'ai lu ___ livres de cet auteur : trois ou quatre.", ['quelques', 'chaque', 'aucun'], 0, 'كم كتاب ← quelques + جمع.'),
    MockQ('« Ils sont tous là. » Le s de « tous »…', ['se prononce', 'ne se prononce pas'], 0, 'tous لحالها = كلّهم ← "توس".'),
  ]),
  MockPart('5) Les pronoms : remplace par le bon pronom.', 'بلا à ← le/la/les. à + شخص ← lui/leur. à + مكان ← y. de/كمية ← en. بعد حرف جر ← moi/toi/lui/elle/eux.', [
    MockQ('Je regarde ce film. → Je ___ regarde.', ['le', 'lui', 'en'], 0, 'regarder qqch بلا à ← le.'),
    MockQ('Je téléphone à ma mère. → Je ___ téléphone.', ['la', 'lui', 'leur'], 1, 'téléphoner à + شخص مفرد ← lui.'),
    MockQ("J'aide mes voisins. → Je ___ aide.", ['leur', 'les', 'lui'], 1, 'aider qqn بلا à ← les.'),
    MockQ('Je parle à mes parents. → Je ___ parle.', ['les', 'leur', 'leurs'], 1, 'parler à + جمع ← leur (بلا s).'),
    MockQ('Je vais à Namur demain. → J\'___ vais demain.', ['y', 'en', 'le'], 0, 'à + مكان ← y.'),
    MockQ('Tu manges des légumes ? → Oui, j\'___ mange.', ['y', 'en', 'les'], 1, 'des + شي ← en.'),
    MockQ('Je vais au cinéma avec Karim et Marco. → avec ___', ['leur', 'eux', 'les'], 1, 'بعد حرف جر، جمع مذكر ← eux.'),
    MockQ('— Je n\'aime pas le froid. — ___ non plus.', ['Moi', 'Je', 'Me'], 0, 'الجواب القصير ← moi.'),
    MockQ('Ta lettre ? Je l\'ai ___ hier.', ['écrit', 'écrite', 'écrits'], 1, 'la lettre (COD مؤنث) قبل avoir ← écrite.'),
    MockQ('Donne ___ ton numéro !', ['me', 'moi', 'je'], 1, 'بالأمر الإيجابي ← moi.'),
    MockQ('Ce livre ? Je vais ___ lire ce week-end.', ['le', 'lui', 'en'], 0, 'مع فعلين، قبل الـ infinitif ← le lire.'),
    MockQ('Tu as vu Julie ? Non, je ne ___ ai pas vue.', ['la', "l'", 'lui'], 1, "la قبل حرف علّة ← l'."),
  ]),
  MockPart('6) Les verbes dans la phrase.', 'شوف شو قبل الفعل: il faut que / je veux que ← subjonctif. hier ← passé composé.', [
    MockQ('Il faut que tu ___ tes devoirs.', ['fais', 'fasses', 'faire'], 1, 'faire ← que tu fasses.'),
    MockQ('Je veux que vous ___ à ma fête.', ['venez', 'veniez', 'venir'], 1, 'venir ← que vous veniez.'),
    MockQ('Hier, je ___ au marché de Noël.', ['suis allé', 'ai allé', 'allais aller'], 0, 'aller مع être.'),
    MockQ("Il est nécessaire qu'on ___ le temps d'apprendre.", ['prend', 'prenne'], 1, "prendre ← qu'on prenne."),
    MockQ('Ce week-end, nous ___ un film belge.', ['avons vu', 'sommes vus', 'avons voir'], 0, 'voir ← avoir + vu.'),
    MockQ('Je suis content que tu ___ lire en français.', ['peux', 'puisses'], 1, 'pouvoir ← que tu puisses.'),
  ]),
  MockPart('7) Lis ce texte et réponds aux questions.', 'اقرا الأسئلة قبل، ودوّر على الجواب بالنص.', [
    MockQ('Quand fête-t-on Saint-Nicolas ?', ['le 6 décembre', 'le 25 décembre', 'le 31 décembre'], 0, 'Chaque année, le 6 décembre…'),
    MockQ("Que laissent les enfants pour l'âne ?", ['une carotte', 'un verre de lait', 'des spéculoos'], 0, "une carotte pour l'âne"),
    MockQ('Qu\'est-ce que les enfants ne trouvent PAS le matin ?', ['des mandarines', 'des jouets', 'des légumes'], 2, 'des jouets, des mandarines, du chocolat et des spéculoos'),
    MockQ('Vrai ou faux : la fête est célébrée dans toute la France.', ['Vrai', 'Faux'], 1, 'surtout… dans le nord-est de la France'),
    MockQ('« Saint-Nicolas passe dans toutes les maisons » : « toutes » est…', ['un adjectif (avec le nom maisons)', 'un pronom (seul)'], 0, 'مع اسم مؤنث جمع ← toutes les + اسم.'),
  ], '''La Saint-Nicolas, la fête préférée des enfants belges

Chaque année, le 6 décembre, les enfants de Belgique fêtent Saint-Nicolas. La veille au soir, ils déposent leurs chaussures près de la cheminée ou de la porte. Ils laissent aussi une carotte pour l'âne et un verre de lait pour le saint. Pendant la nuit, Saint-Nicolas passe dans toutes les maisons. Le matin, les enfants sages trouvent des jouets, des mandarines, du chocolat et des spéculoos. Dans les écoles et les magasins, on peut rencontrer Saint-Nicolas avec sa grande barbe blanche, son long manteau rouge et sa mitre. Attention : cette fête n'existe pas partout ! Elle est surtout célébrée en Belgique, aux Pays-Bas et dans le nord-est de la France.'''),
];

/// A word of a class lesson: French, Arabic, and English (the English is
/// translated for the other languages, like the rest of the app).
class VocabItem {
  final String fr;
  final String ar;
  final String en;
  const VocabItem(this.fr, this.ar, this.en);
}

/// Reading and listening practice on the class themes (Wallonia, fêtes,
/// ecology, culture), at the level of the exam: normal, not hard.
class PracticeText {
  final String emoji;
  final String title;
  final bool listening; // true: hear it first, the text shows after
  final String text;
  final List<MockQ> qs;
  final String lesson; // the class lesson it comes from, '' for the others
  final List<VocabItem> vocab; // the words of that lesson used in the text
  const PracticeText(this.emoji, this.title, this.listening, this.text, this.qs, {this.lesson = '', this.vocab = const []});
}

const _vf = ['Vrai', 'Faux'];

const ue5Practice = <PracticeText>[
  // ─── Reading ───
  PracticeText('🎭', 'Le Carnaval de Binche', false,
      '''Chaque année, au mois de février ou de mars, la petite ville de Binche, dans le Hainaut, fête son célèbre carnaval. Depuis 2003, il fait partie du patrimoine culturel immatériel de l'UNESCO.

Le personnage principal est le Gille. Le mardi gras, environ mille Gilles dansent dans les rues, au son des tambours. Ils portent un costume en tissu décoré de lions, des sabots en bois et, le matin, un masque de cire. L'après-midi, ils mettent un grand chapeau de plumes d'autruche qui peut peser trois kilos !

Les Gilles lancent des oranges au public. Attention : il ne faut pas les renvoyer, c'est un cadeau qui porte bonheur. Pour devenir Gille, il faut être un homme et habiter à Binche ou y être lié par sa famille. La préparation dure plusieurs mois : les sociétés de Gilles se réunissent dès le mois de janvier.

Pendant ces trois jours de fête, toute la ville s'arrête. Les habitants disent souvent : « Binche sans carnaval, c'est comme un corps sans âme. »''', [
    MockQ('Où se trouve Binche ?', ['dans le Hainaut', 'à Liège', 'à Bruxelles'], 0, 'la petite ville de Binche, dans le Hainaut'),
    MockQ('Depuis quand le carnaval est-il au patrimoine de l\'UNESCO ?', ['1993', '2003', '2013'], 1, 'Depuis 2003'),
    MockQ('Que portent les Gilles le matin ?', ['un chapeau de plumes', 'un masque de cire', 'un manteau rouge'], 1, 'le matin, un masque de cire'),
    MockQ('Vrai ou faux : on peut renvoyer les oranges aux Gilles.', _vf, 1, 'il ne faut pas les renvoyer'),
    MockQ('Qui peut devenir Gille ?', ['tout le monde', 'un homme lié à Binche', 'seulement les enfants'], 1, 'il faut être un homme et habiter à Binche'),
    MockQ('Vrai ou faux : la préparation commence en janvier.', _vf, 0, 'dès le mois de janvier'),
    MockQ('« Il ne faut pas les renvoyer » : « les » remplace…', ['les Gilles', 'les oranges', 'les tambours'], 1, 'COD: les oranges.'),
  ],
      vocab: [
        VocabItem('le patrimoine', 'التراث', 'heritage'),
        VocabItem('un tambour', 'طبل', 'a drum'),
        VocabItem('un costume en tissu', 'لباس من قماش', 'a fabric costume'),
        VocabItem('des sabots en bois', 'قبقاب خشب', 'wooden clogs'),
        VocabItem('un masque de cire', 'قناع من الشمع', 'a wax mask'),
        VocabItem('une plume d\'autruche', 'ريشة نعامة', 'an ostrich feather'),
        VocabItem('lancer', 'يرمي', 'to throw'),
        VocabItem('renvoyer', 'يرجّع (يرمي بالمقابل)', 'to throw back'),
        VocabItem('porter bonheur', 'يجيب الحظ', 'to bring luck'),
        VocabItem('être lié(e) à', 'مرتبط بـ', 'to be linked to'),
        VocabItem('une société', 'جمعية، نادي', 'a society, a club'),
        VocabItem('un habitant', 'ساكن', 'an inhabitant'),
      ]),
  PracticeText('🌲', 'Un week-end dans les Ardennes', false,
      '''Vous cherchez une idée pour un week-end au calme ? Partez dans les Ardennes belges ! À une heure de Liège, cette région offre des forêts immenses, des rivières et de jolis villages en pierre.

À Durbuy, souvent appelée « la plus petite ville du monde », vous pourrez vous promener dans les ruelles et visiter le parc des topiaires, avec ses arbres en forme d'animaux. Si vous aimez le sport, louez un kayak sur l'Ourthe ou faites une randonnée à vélo : il y a des parcours pour tous les niveaux.

Le soir, goûtez les produits du terroir : le jambon d'Ardenne, les fromages locaux et, bien sûr, une bière d'abbaye. Pour dormir, choisissez un gîte ou un camping : c'est moins cher qu'un hôtel et plus proche de la nature.

Notre conseil : venez au printemps ou en automne. En été, il y a beaucoup de touristes, et les prix augmentent. Et n'oubliez pas de respecter la nature : ne laissez aucun déchet dans la forêt !''', [
    MockQ('Combien de temps faut-il pour aller de Liège aux Ardennes ?', ['une heure', 'trois heures', 'une journée'], 0, 'À une heure de Liège'),
    MockQ('Comment appelle-t-on Durbuy ?', ['la ville des fleurs', 'la plus petite ville du monde', 'la capitale du vélo'], 1, '« la plus petite ville du monde »'),
    MockQ('Cite une activité sportive proposée.', ['le kayak', 'le ski', 'la natation à la mer'], 0, 'louez un kayak sur l\'Ourthe'),
    MockQ('Pourquoi choisir un gîte ou un camping ?', ['c\'est plus luxueux', 'c\'est moins cher et proche de la nature', 'il n\'y a pas d\'hôtel'], 1, 'moins cher qu\'un hôtel et plus proche de la nature'),
    MockQ('Vrai ou faux : l\'été est la meilleure saison selon le texte.', _vf, 1, 'venez au printemps ou en automne'),
    MockQ('« ne laissez aucun déchet » veut dire…', ['laissez quelques déchets', 'ne laissez pas un seul déchet', 'laissez tous les déchets'], 1, 'aucun = ولا واحد.'),
  ],
      vocab: [
        VocabItem('au calme', 'بهدوء', 'in peace and quiet'),
        VocabItem('une forêt', 'غابة', 'a forest'),
        VocabItem('une ruelle', 'زقاق', 'a small street'),
        VocabItem('une randonnée', 'نزهة مشي طويلة', 'a hike'),
        VocabItem('louer', 'يأجّر', 'to rent'),
        VocabItem('un parcours', 'مسار', 'a route'),
        VocabItem('les produits du terroir', 'منتجات المنطقة', 'local products'),
        VocabItem('un gîte', 'بيت ريفي للإيجار', 'a holiday cottage'),
        VocabItem('moins cher', 'أرخص', 'cheaper'),
        VocabItem('augmenter', 'يزيد، يغلى', 'to go up'),
        VocabItem('respecter la nature', 'يحترم الطبيعة', 'to respect nature'),
        VocabItem('un déchet', 'نفاية', 'waste'),
      ]),
  PracticeText('♻️', 'Le Repair Café de mon quartier', false,
      '''Depuis deux ans, je suis bénévole au Repair Café de mon quartier, à Liège. Le principe est simple : une fois par mois, le samedi, les habitants viennent avec un objet cassé — un grille-pain, une lampe, un vélo, un pantalon — et des bénévoles les aident à le réparer. C'est gratuit, mais on peut laisser une petite contribution.

Au début, je suis venu pour réparer ma radio. J'ai trouvé l'ambiance tellement sympa que je suis resté ! Aujourd'hui, je m'occupe de l'accueil : je note les objets et j'explique le fonctionnement aux nouveaux.

Pourquoi c'est important ? En Belgique, chaque habitant produit environ 400 kilos de déchets par an. Beaucoup d'objets finissent à la poubelle alors qu'ils pourraient encore fonctionner. En les réparant, on économise de l'argent et on protège la planète.

Mais le plus beau, c'est la rencontre. Des personnes de tous les âges et de toutes les origines discutent autour d'un café. Bien qu'on ne réussisse pas toujours à réparer, personne ne repart déçu.''', [
    MockQ('Quand le Repair Café est-il ouvert ?', ['tous les jours', 'un samedi par mois', 'le dimanche'], 1, 'une fois par mois, le samedi'),
    MockQ('Vrai ou faux : la réparation coûte 10 euros.', _vf, 1, 'C\'est gratuit'),
    MockQ('Pourquoi l\'auteur est-il venu la première fois ?', ['pour réparer sa radio', 'pour boire un café', 'pour travailler'], 0, 'pour réparer ma radio'),
    MockQ('Que fait-il aujourd\'hui ?', ['il répare les vélos', 'il s\'occupe de l\'accueil', 'il vend des objets'], 1, 'je m\'occupe de l\'accueil'),
    MockQ('Combien de déchets produit un Belge par an ?', ['40 kilos', '400 kilos', '4 000 kilos'], 1, 'environ 400 kilos'),
    MockQ('Cite deux avantages de la réparation.', ['économiser de l\'argent et protéger la planète', 'gagner de l\'argent et voyager', 'acheter du neuf'], 0, 'on économise de l\'argent et on protège la planète'),
    MockQ('« Bien qu\'on ne réussisse pas toujours » : pourquoi « réussisse » ?', ['bien que + subjonctif', 'c\'est un passé', 'c\'est un futur'], 0, 'bien que ← subjonctif.'),
  ],
      vocab: [
        VocabItem('un bénévole', 'متطوّع', 'a volunteer'),
        VocabItem('un quartier', 'حيّ', 'a neighbourhood'),
        VocabItem('cassé(e)', 'مكسور', 'broken'),
        VocabItem('réparer', 'يصلّح', 'to repair'),
        VocabItem('gratuit(e)', 'مجاني', 'free'),
        VocabItem('une contribution', 'مساهمة', 'a contribution'),
        VocabItem('l\'ambiance (f.)', 'الجو', 'the atmosphere'),
        VocabItem('l\'accueil (m.)', 'الاستقبال', 'the reception'),
        VocabItem('fonctionner', 'يشتغل', 'to work, to function'),
        VocabItem('un grille-pain', 'محمصة خبز', 'a toaster'),
        VocabItem('économiser', 'يوفّر', 'to save'),
        VocabItem('une rencontre', 'لقاء', 'a meeting'),
      ]),
  PracticeText('🗑️', 'Les bons gestes pour réduire ses déchets', false,
      '''Comment remplir moins sa poubelle ? Voici sept gestes simples.

1. Limiter les emballages
Pour faire les courses, on prend un cabas ou un panier. On peut acheter en vrac (les céréales, les fruits secs) ou à la coupe (le fromage, la charcuterie) et apporter ses bocaux en verre. Par contre, il vaut mieux éviter les portions individuelles, parce qu'elles produisent beaucoup d'emballages.

2. Acheter la quantité juste
Avant de partir, on regarde ce qu'il reste dans le frigo et on fait une liste. Au magasin, on suit sa liste et on fait attention aux dates de péremption. Il ne faut acheter que ce qu'on a le temps de manger.

3. Cuisiner les restes
Au lieu de jeter, on peut cuisiner : du pain perdu avec du pain rassis, un gratin avec un reste de pâtes, une ratatouille avec des légumes un peu abîmés, ou un gâteau avec des œufs qu'il faut manger vite.

4. Offrir une expérience
Pour un cadeau, pourquoi acheter un objet ? On peut offrir un abonnement de cinéma ou un séjour à la campagne. C'est plus original et plus personnel.

5. Donner ou vendre
Un objet qui ne nous sert plus peut avoir une seconde vie. On peut donner ses meubles, ses vêtements ou ses jouets à une association, ou les vendre sur Internet.

6. Faire du compost
Environ un tiers de notre poubelle est fait de déchets organiques. Avec les épluchures et les déchets du jardin, on peut faire du compost pour les plantes. Il existe même de petits composteurs pour un balcon ou une cuisine.

7. Rapporter les médicaments à la pharmacie
Il ne faut jamais jeter ses médicaments à la poubelle ou dans les toilettes. On les rapporte à la pharmacie : ils seront détruits correctement et ne pollueront pas les rivières.

(Résumé en français simple d'un article de RTBF, 01/09/2016.)''', [
    MockQ("Qu'est-ce qu'il vaut mieux éviter ?", ['acheter en vrac', 'les portions individuelles', 'les bocaux en verre'], 1, "elles produisent beaucoup d'emballages"),
    MockQ('Cite deux choses à faire avant de partir au magasin.', ['regarder dans le frigo et faire une liste', 'faire du compost et vendre ses meubles', 'acheter un panier et des œufs'], 0, "on regarde ce qu'il reste dans le frigo et on fait une liste"),
    MockQ('Que peut-on faire avec du pain rassis ?', ['une ratatouille', 'du pain perdu', 'du compost seulement'], 1, 'du pain perdu avec du pain rassis'),
    MockQ('Vrai ou faux : le texte conseille d\'offrir des objets chers.', _vf, 1, 'بينصح تهدي تجربة: سينما أو عطلة بالريف.'),
    MockQ('Quelle part de la poubelle est organique ?', ['la moitié', 'un tiers', 'un dixième'], 1, 'Environ un tiers'),
    MockQ('Vrai ou faux : on ne peut faire du compost que si on a un jardin.', _vf, 1, 'الفخ: في composteurs صغار للبلكون أو المطبخ.'),
    MockQ('Que fait-on des vieux médicaments ?', ['on les jette dans les toilettes', 'on les met dans le compost', 'on les rapporte à la pharmacie'], 2, 'On les rapporte à la pharmacie'),
    MockQ('« On les rapporte à la pharmacie » : « les » remplace…', ['les médicaments', 'les toilettes', 'les rivières'], 0, 'COD: les médicaments.'),
    MockQ('« Il ne faut acheter que ce qu\'on a le temps de manger » : « ne … que » veut dire…', ['jamais', 'seulement', 'pas encore'], 1, 'ne … que = بس.'),
  ],
      vocab: [
        VocabItem('un cabas', 'كيس تسوّق قماش', 'a shopping bag'),
        VocabItem('en vrac', 'بدون تغليف (بالوزن)', 'loose, unpackaged'),
        VocabItem('à la coupe', 'بيتقطّع قدامك حسب طلبك', 'cut to order'),
        VocabItem('un bocal (des bocaux)', 'مرطبان', 'a jar'),
        VocabItem('un emballage', 'تغليف', 'packaging'),
        VocabItem('la date de péremption', 'تاريخ انتهاء الصلاحية', 'the expiry date'),
        VocabItem('les restes', 'الأكل اللي بيضل', 'leftovers'),
        VocabItem('le pain rassis', 'خبز يابس', 'stale bread'),
        VocabItem('le pain perdu', 'خبز بالبيض والحليب مقلي', 'French toast'),
        VocabItem('abîmé(e)', 'تعبان، خربان شوي', 'damaged'),
        VocabItem('un séjour', 'إقامة، كم يوم بمحل', 'a stay'),
        VocabItem('une seconde vie', 'حياة تانية (استعمال من جديد)', 'a second life'),
        VocabItem('les meubles', 'الأثاث', 'furniture'),
        VocabItem('un tiers', 'تلت', 'a third'),
        VocabItem('les épluchures', 'القشر', 'peelings'),
        VocabItem('rapporter', 'يرجّع', 'to take back'),
        VocabItem('les médicaments', 'الأدوية', 'medicines'),
        VocabItem('détruire', 'يتلف', 'to destroy'),
      ]),
  // ─── Listening ───
  PracticeText('🎄', 'Le Village de Noël de Liège', true,
      '''Bonjour à tous et bienvenue dans notre émission « Sortir en Wallonie ». Aujourd'hui, nous parlons du Village de Noël de Liège, le plus ancien et le plus grand marché de Noël de Belgique. Il existe depuis 1986. Cette année, il est ouvert du 21 novembre au 30 décembre, tous les jours de onze heures à vingt-deux heures. Vous y trouverez environ deux cents chalets, sur la place Saint-Lambert et la place du Marché. Qu'est-ce qu'on peut y manger ? Le fameux péket, une boisson typique de Liège, mais aussi des gaufres, des marrons chauds et du vin chaud. Pour les enfants, il y a une grande roue et une patinoire. Notre conseil : venez en semaine, car le samedi, il y a énormément de monde. Et pour l'environnement, prenez le bus ou le train : il est très difficile de se garer au centre-ville !''', [
    MockQ('De quoi parle l\'émission ?', ['d\'un festival de musique', 'du Village de Noël de Liège', 'du carnaval'], 1, 'le Village de Noël de Liège'),
    MockQ('Depuis quand existe-t-il ?', ['1966', '1986', '2006'], 1, 'depuis 1986'),
    MockQ('Jusqu\'à quand est-il ouvert ?', ['le 25 décembre', 'le 30 décembre', 'le 6 janvier'], 1, 'du 21 novembre au 30 décembre'),
    MockQ('Combien de chalets y a-t-il ?', ['environ 20', 'environ 200', 'environ 2 000'], 1, 'environ deux cents chalets'),
    MockQ('Qu\'est-ce que le péket ?', ['un gâteau', 'une boisson typique', 'un chalet'], 1, 'une boisson typique de Liège'),
    MockQ('Vrai ou faux : le journaliste conseille de venir le samedi.', _vf, 1, 'venez en semaine'),
    MockQ('Pourquoi prendre le bus ou le train ?', ['c\'est gratuit', 'il est difficile de se garer', 'il n\'y a pas de route'], 1, 'il est très difficile de se garer'),
  ]),
  PracticeText('🛒', 'Interview : ma vie zéro déchet', true,
      '''— Sarah, vous vivez « zéro déchet » depuis trois ans. Comment avez-vous commencé ?
— Tout a commencé quand j'ai vu un documentaire sur le plastique dans les océans. J'ai été choquée. Le lendemain, j'ai décidé de changer mes habitudes, petit à petit.
— Quels sont vos premiers gestes ?
— D'abord, j'ai arrêté les sacs en plastique : je prends toujours mon sac en tissu. Ensuite, j'achète en vrac, avec mes bocaux en verre. Et je fais moi-même mon savon et ma lessive.
— Ce n'est pas trop cher ?
— Au contraire ! J'économise environ cinquante euros par mois, parce que j'achète seulement ce dont j'ai besoin.
— Et votre famille ?
— Mon mari était un peu sceptique au début, mais maintenant, il trie mieux que moi ! Mes enfants adorent aller au marché le samedi.
— Un conseil pour nos auditeurs ?
— Il ne faut pas tout changer en même temps. Commencez par un seul geste, par exemple une gourde au lieu des bouteilles en plastique.''', [
    MockQ('Depuis combien de temps Sarah vit-elle zéro déchet ?', ['un an', 'trois ans', 'dix ans'], 1, 'depuis trois ans'),
    MockQ('Qu\'est-ce qui l\'a fait changer ?', ['un livre', 'un documentaire', 'un ami'], 1, 'un documentaire sur le plastique'),
    MockQ('Cite un de ses premiers gestes.', ['acheter en vrac', 'acheter une voiture électrique', 'manger au restaurant'], 0, 'j\'achète en vrac'),
    MockQ('Combien économise-t-elle par mois ?', ['15 euros', '50 euros', '500 euros'], 1, 'environ cinquante euros'),
    MockQ('Vrai ou faux : son mari a tout de suite aimé l\'idée.', _vf, 1, 'il était un peu sceptique au début'),
    MockQ('Quel est son conseil ?', ['tout changer en même temps', 'commencer par un seul geste', 'ne rien changer'], 1, 'Commencez par un seul geste'),
  ]),
  PracticeText('📖', 'Lire et faire lire : des retraités qui racontent des histoires', true,
      '''Lire et faire lire est une association soutenue par l'Éducation nationale, de nombreuses entreprises et cent soixante-dix écrivains. Elle propose aux personnes de plus de cinquante ans d'enchanter leur quotidien en racontant des histoires aux enfants.

Des séances de lecture ont lieu chaque semaine, en petits groupes de deux à six enfants volontaires, pendant toute l'année scolaire. Le but est de donner le plaisir des livres, de faire découvrir des histoires et de développer l'expression orale des enfants.

Dans le département, plus de deux cents bénévoles interviennent dans une centaine de structures : des crèches, des écoles, des bibliothèques, des centres de loisirs et des centres hospitaliers. Mais, comme l'expliquent les organisatrices, on manque de bénévoles en milieu rural. Elles ont donc invité une vingtaine de grands-pères et de grands-mères pour faire appel aux personnes disponibles. Les bénévoles sont accompagnés et formés régulièrement.''', [
    MockQ('Qui peut devenir bénévole ?', ['les enfants', 'les personnes de plus de 50 ans', 'les écrivains seulement'], 1, 'les personnes de plus de cinquante ans'),
    MockQ('Que font les bénévoles ?', ['ils racontent des histoires aux enfants', 'ils réparent des objets', 'ils donnent des cours de maths'], 0, 'racontant des histoires aux enfants'),
    MockQ('Combien d\'enfants y a-t-il dans un groupe ?', ['un seul', 'de 2 à 6', 'plus de 20'], 1, 'de deux à six enfants'),
    MockQ('Les séances ont lieu...', ['une fois par an', 'chaque semaine', 'chaque mois'], 1, 'chaque semaine'),
    MockQ('Combien d\'écrivains soutiennent l\'association ?', ['70', '107', '170'], 2, 'cent soixante-dix écrivains'),
    MockQ('Combien de bénévoles interviennent dans le département ?', ['plus de 20', 'plus de 100', 'plus de 200'], 2, 'plus de deux cents bénévoles'),
    MockQ('Où manque-t-on de bénévoles ?', ['en ville', 'en milieu rural', 'à l\'étranger'], 1, 'on manque de bénévoles en milieu rural'),
    MockQ('Vrai ou faux : les bénévoles sont formés régulièrement.', _vf, 0, 'accompagnés et formés régulièrement'),
  ]),
  PracticeText('🎬', 'Message : une sortie au cinéma', true,
      '''Salut Karim, c'est Julie ! J'espère que tu vas bien. Je t'appelle parce qu'on organise une sortie au cinéma vendredi soir avec Marco et Lina. On voudrait voir le nouveau film des frères Dardenne, tu sais, les réalisateurs belges qui ont gagné deux Palmes d'or à Cannes. L'histoire se passe à Seraing, près de Liège : c'est l'histoire d'une jeune mère qui cherche du travail. Il paraît qu'il est très émouvant. La séance commence à vingt heures quinze, au cinéma Sauvenière. Je propose qu'on se retrouve à dix-neuf heures trente devant le cinéma, comme ça on a le temps de prendre un verre. Les places coûtent neuf euros, mais avec ta carte d'étudiant, c'est seulement six euros. Est-ce que tu peux me répondre avant jeudi pour que je réserve les places ? Bisous, à bientôt !''', [
    MockQ('Pourquoi Julie appelle-t-elle Karim ?', ['pour un anniversaire', 'pour une sortie au cinéma', 'pour un examen'], 1, 'une sortie au cinéma vendredi soir'),
    MockQ('Qui sont les frères Dardenne ?', ['des acteurs français', 'des réalisateurs belges', 'des musiciens'], 1, 'les réalisateurs belges'),
    MockQ('Où se passe l\'histoire du film ?', ['à Bruxelles', 'à Seraing', 'à Paris'], 1, 'à Seraing, près de Liège'),
    MockQ('À quelle heure commence la séance ?', ['19 h 30', '20 h 15', '21 h'], 1, 'vingt heures quinze'),
    MockQ('Combien paie Karim avec sa carte d\'étudiant ?', ['6 euros', '9 euros', 'rien'], 0, 'seulement six euros'),
    MockQ('Avant quand doit-il répondre ?', ['mercredi', 'jeudi', 'vendredi'], 1, 'avant jeudi'),
    MockQ('« pour que je réserve » : « réserve » est au…', ['subjonctif', 'futur', 'passé composé'], 0, 'pour que ← subjonctif.'),
  ]),
  PracticeText('🌙', 'Reportage : les fêtes de fin d\'année des Liégeois', true,
      '''Nous sommes dans le centre de Liège et nous avons demandé aux passants comment ils fêtent la fin de l'année. Monique, soixante-dix ans : « Pour moi, Noël, c'est la famille. Mes quatre enfants et mes petits-enfants viennent chez moi. Je prépare une dinde, et à minuit, on ouvre les cadeaux. » Yassine, vingt-cinq ans : « Dans ma famille, on fête surtout l'Aïd, mais j'aime beaucoup l'ambiance de Noël en ville. Le 31 décembre, je sors avec mes amis pour voir le feu d'artifice. » Enfin, Paul, quarante ans : « Moi, je n'aime pas trop les fêtes : il y a trop de monde dans les magasins et tout le monde achète trop. Cette année, je pars en Espagne au soleil ! » Et vous, comment allez-vous fêter la fin de l'année ?''', [
    MockQ('Où se passe le reportage ?', ['à Namur', 'dans le centre de Liège', 'en Espagne'], 1, 'dans le centre de Liège'),
    MockQ('Combien d\'enfants a Monique ?', ['deux', 'trois', 'quatre'], 2, 'Mes quatre enfants'),
    MockQ('Quand la famille de Monique ouvre-t-elle les cadeaux ?', ['le matin', 'à minuit', 'le 6 décembre'], 1, 'à minuit'),
    MockQ('Que fait Yassine le 31 décembre ?', ['il reste chez lui', 'il voit le feu d\'artifice avec ses amis', 'il travaille'], 1, 'je sors avec mes amis pour voir le feu d\'artifice'),
    MockQ('Vrai ou faux : Paul adore les fêtes.', _vf, 1, 'je n\'aime pas trop les fêtes'),
    MockQ('Où va Paul cette année ?', ['en France', 'en Espagne', 'au Maroc'], 1, 'je pars en Espagne'),
  ]),
];

const _isole = ['[tou]  (le s est muet)', '[tous]  (le s se prononce)'];
const _pa = ['un pronom', 'un adjectif'];

/// Texts built from the three class lessons: their vocabulary, and the
/// indéfinis the teacher likes to ask about (tous: [tou] or [tous]?, pronoun
/// or adjective, aucun / aucune, chacun…).
const ue5LessonReadings = <PracticeText>[
  PracticeText('🎉', 'Mon premier mois à Liège', false,
      '''Quand je suis arrivé à Liège, je ne parlais pas bien français. Chaque matin, j'écoutais la radio en prenant mon petit-déjeuner, et tous les soirs, je regardais un épisode d'une série belge avec les sous-titres. Mes voisins, des gens très accueillants, m'ont invité à un repas. Aucun d'eux ne parlait ma langue, alors j'ai dû faire des efforts ! Tout le monde a été patient. À table, plusieurs invités m'ont posé des questions sur mon pays, et chacun a voulu goûter le plat que j'avais apporté.

J'ai compris que pour s'intégrer, il faut que l'on ose parler, même si on fait des erreurs. Maintenant, je connais quelques expressions belges comme « une drache » et « à tantôt », et je les utilise tous les jours.''', [
    MockQ('Quand écoutait-il la radio ?', ['le matin', 'le soir', 'la nuit'], 0, "Chaque matin, j'écoutais la radio"),
    MockQ("Que regardait-il tous les soirs ?", ['un film', "un épisode d'une série belge", 'le journal'], 1, "tous les soirs, je regardais un épisode d'une série belge"),
    MockQ('Vrai ou faux : ses voisins parlaient sa langue.', _vf, 1, "Aucun d'eux ne parlait ma langue"),
    MockQ("Qu'ont fait les invités à table ?", ['ils ont dormi', 'ils ont posé des questions et goûté son plat', 'ils sont partis'], 1, "plusieurs invités m'ont posé des questions… chacun a voulu goûter"),
    MockQ("« Aucun d'eux » : « aucun » est…", _pa, 0, "بعده d'eux وما في اسم ← pronom (ضمير)."),
    MockQ('« tous les soirs » : « tous » est…', _pa, 1, 'بعده اسم (les soirs) ← adjectif.'),
    MockQ('Dans « tous les soirs », comment dit-on « tous » ?', _isole, 0, 'tous + اسم ← "تو" (s muet).'),
    MockQ('« je les utilise tous les jours » : « les » remplace…', ['les voisins', 'les expressions belges', 'les erreurs'], 1, 'COD: les expressions belges.'),
    MockQ("« il faut que l'on ose » : pourquoi « ose » ?", ['il faut que + subjonctif', "c'est un futur", "c'est un impératif"], 0, 'il faut que ← subjonctif.'),
  ],
      lesson: 'Langues, fêtes et traditions',
      vocab: [
        VocabItem("s'intégrer", 'يندمج بالمجتمع', 'to fit in'),
        VocabItem('un voisin / une voisine', 'جار / جارة', 'a neighbour'),
        VocabItem('accueillant(e)', 'مضياف، بيرحّب', 'welcoming'),
        VocabItem('oser', 'يتجرأ', 'to dare'),
        VocabItem('une erreur', 'غلطة', 'a mistake'),
        VocabItem('goûter', 'يتذوّق', 'to taste'),
        VocabItem('les sous-titres (m.)', 'الترجمة عالشاشة', 'subtitles'),
        VocabItem('une drache', 'زخّة مطر قوية، بلجيكية', 'a heavy shower (Belgian)'),
        VocabItem('à tantôt', 'بشوفك بعدين، بلجيكية', 'see you later (Belgian)'),
        VocabItem('un invité', 'ضيف / مدعو', 'a guest'),
      ]),
  PracticeText('🎄', 'Un repas de Noël en Belgique', false,
      '''Chaque année, la famille de Madame Dupont organise un grand repas de Noël. Le 24 décembre au soir, tous les invités arrivent vers dix-huit heures avec un petit cadeau ou des fleurs. Ils sont tous à l'heure : en Belgique, c'est poli. Certains apportent du vin, d'autres un dessert.

Avant de manger, chacun dit « Bon appétit ! » et on trinque : « Santé ! ». Madame Dupont propose toujours plusieurs plats, mais elle n'oblige personne à tout manger. « Je veux bien encore un peu ! » dit Paul, qui adore la dinde. Aucune fête n'est aussi importante pour elle : elle prépare le menu pendant toute la semaine. Après le repas, les enfants ouvrent leurs cadeaux, et toute la famille chante des chansons jusqu'à minuit.''', [
    MockQ('Quand a lieu le repas ?', ['le 24 décembre au soir', 'le 6 décembre', 'le 31 décembre'], 0, 'Le 24 décembre au soir'),
    MockQ('Que fait-on avant de manger ?', ['on danse', 'on dit « Bon appétit ! » et on trinque', 'on ouvre les cadeaux'], 1, 'chacun dit « Bon appétit ! » et on trinque'),
    MockQ('Vrai ou faux : les invités arrivent en retard.', _vf, 1, "Ils sont tous à l'heure"),
    MockQ('Que mange-t-on ?', ['de la dinde', 'des frites seulement', 'du poisson'], 0, 'Paul, qui adore la dinde'),
    MockQ("« Ils sont tous à l'heure » : « tous » est…", _pa, 0, "بعده à l'heure ما في اسم ← pronom."),
    MockQ("Dans « Ils sont tous à l'heure », comment dit-on « tous » ?", _isole, 1, 'tous لحالها (pronom) ← "توس" (s prononcé).'),
    MockQ('Dans « tous les invités », comment dit-on « tous » ?', _isole, 0, 'tous + اسم ← "تو".'),
    MockQ("« elle n'oblige personne » : on écrit…", ['ne … pas personne', 'ne … personne (sans pas)', 'ne … rien'], 1, 'personne بتاخد محل pas.'),
    MockQ('« toute la semaine » veut dire…', ['la semaine entière', 'une partie de la semaine', 'jamais'], 0, 'toute + مفرد مؤنث = كل الأسبوع.'),
  ],
      lesson: 'Langues, fêtes et traditions',
      vocab: [
        VocabItem('un cadeau', 'هدية', 'a gift'),
        VocabItem("à l'heure", 'بالوقت', 'on time'),
        VocabItem('poli(e) ≠ impoli(e)', 'مؤدّب ≠ قليل أدب', 'polite ≠ rude'),
        VocabItem('trinquer', 'يشرب نخب، يقرّع الكاسات', 'to clink glasses'),
        VocabItem('Santé ! / Bon appétit !', 'بصحتك! / بالهنا!', 'Cheers! / Enjoy your meal!'),
        VocabItem('la dinde', 'الديك الرومي', 'the turkey'),
        VocabItem('obliger qqn à', 'يجبر حدا على', 'to force someone to'),
        VocabItem('un plat / un dessert', 'طبق / تحلية', 'a dish / a dessert'),
        VocabItem('une chanson', 'أغنية', 'a song'),
        VocabItem('un invité', 'ضيف / مدعو', 'a guest'),
      ]),
  PracticeText('📺', 'Ma soirée série du vendredi', false,
      '''Le vendredi soir, tous mes amis se retrouvent chez moi pour regarder une série. Chacun apporte quelque chose à manger. Ce soir, nous regardons « Dix pour cent » en VO avec des sous-titres. Certains préfèrent les films, mais la plupart aiment les séries, parce qu'on peut suivre l'histoire pendant plusieurs semaines.

Aucun épisode n'est trop long : quarante minutes, c'est parfait ! À la fin, tout le monde donne son avis. Je trouve que les acteurs jouent très bien, mais je ne pense pas que l'histoire soit réaliste. Quelques-uns de mes amis disent qu'ils veulent revoir la saison entière.''', [
    MockQ('Quand les amis se retrouvent-ils ?', ['le vendredi soir', 'le samedi matin', 'le dimanche'], 0, 'Le vendredi soir'),
    MockQ('Où regardent-ils la série ?', ['au cinéma', "chez l'auteur", 'chez Julie'], 1, 'chez moi'),
    MockQ('Vrai ou faux : tous ses amis préfèrent les films.', _vf, 1, 'Certains préfèrent les films, mais la plupart aiment les séries'),
    MockQ('Pourquoi la plupart aiment-ils les séries ?', ["on peut suivre l'histoire pendant plusieurs semaines", 'elles sont courtes', 'elles sont gratuites'], 0, "on peut suivre l'histoire pendant plusieurs semaines"),
    MockQ('« Aucun épisode » : « aucun » est…', _pa, 1, 'بعده اسم (épisode) ← adjectif.'),
    MockQ('Dans « tous mes amis », comment dit-on « tous » ?', _isole, 0, 'tous + اسم ← "تو".'),
    MockQ("« Quelques-uns de mes amis » : c'est…", _pa, 0, 'quelques-uns لحالها ← pronom.'),
    MockQ("« je ne pense pas que l'histoire soit réaliste » : pourquoi « soit » ?", ['ne pas penser que + subjonctif', 'penser que + indicatif', "c'est un futur"], 0, 'النفي ← subjonctif.'),
    MockQ('« tout le monde donne son avis » : le verbe est au…', ['singulier', 'pluriel'], 0, 'tout le monde ← فعل مفرد.'),
  ],
      lesson: 'Vie culturelle : livres, films, séries',
      vocab: [
        VocabItem('une série', 'مسلسل', 'a series'),
        VocabItem('en VO (version originale)', 'بلغتها الأصلية', 'in the original language'),
        VocabItem('un épisode / une saison', 'حلقة / موسم', 'an episode / a season'),
        VocabItem('un acteur', 'ممثّل', 'an actor'),
        VocabItem('réaliste', 'واقعي', 'realistic'),
        VocabItem('un avis', 'رأي', 'an opinion'),
        VocabItem('suivre une histoire', 'يتابع قصة', 'to follow a story'),
        VocabItem('revoir', 'يعيد المشاهدة', 'to watch again'),
        VocabItem('les sous-titres (m.)', 'الترجمة', 'subtitles'),
        VocabItem('se retrouver', 'يلتقوا', 'to meet up'),
      ]),
  PracticeText('🎬', 'Le débrief au cinéma', false,
      '''Hier soir, je suis allé au cinéma avec Julie et Karim voir le dernier film des frères Dardenne. À la sortie, nous avons fait le débrief. Karim a adoré : « Chaque scène est émouvante ! » Julie, elle, n'est pas d'accord : « Je ne trouve pas que ce soit un chef-d'œuvre. Certaines scènes sont trop longues. »

Moi, je suis partagé. Les acteurs sont tous excellents, mais l'histoire est un peu triste. Aucune scène n'est violente, ce qui est rare ! Nous avons tous aimé la musique. J'ai demandé aux autres spectateurs ce qu'ils en pensaient : plusieurs ont applaudi, d'autres sont partis sans rien dire. En rentrant, nous avons décidé qu'il fallait que chacun écrive une critique.''', [
    MockQ('Avec qui est-il allé au cinéma ?', ['avec Julie et Karim', 'avec ses parents', 'tout seul'], 0, 'avec Julie et Karim'),
    MockQ('Qui a adoré le film ?', ['Julie', 'Karim', 'personne'], 1, 'Karim a adoré'),
    MockQ("Vrai ou faux : Julie pense que c'est un chef-d'œuvre.", _vf, 1, "Je ne trouve pas que ce soit un chef-d'œuvre"),
    MockQ("Que pense l'auteur de l'histoire ?", ['elle est un peu triste', 'elle est drôle', 'elle est violente'], 0, "l'histoire est un peu triste"),
    MockQ('« Les acteurs sont tous excellents » : « tous » est…', _pa, 0, 'بعده excellents ما في اسم ← pronom.'),
    MockQ('Dans « Les acteurs sont tous excellents », « tous » se dit…', _isole, 1, 'pronom ← "توس" (s prononcé).'),
    MockQ('Dans « Nous avons tous aimé la musique », « tous » se dit…', _isole, 1, 'pronom (بعد nous avons) ← "توس".'),
    MockQ('« Aucune scène » : pourquoi « aucune » ?', ['scène est féminin', 'scène est pluriel', "c'est un pronom"], 0, 'scène مؤنث ← aucune.'),
    MockQ('« sans rien dire » : on écrit…', ['sans pas rien', 'sans rien (une seule négation)', 'sans personne'], 1, 'rien بتاخد محل pas.'),
  ],
      lesson: 'Vie culturelle : livres, films, séries',
      vocab: [
        VocabItem('un débrief', 'نقاش بعد الفيلم', 'a discussion afterwards'),
        VocabItem('émouvant(e)', 'مؤثّر', 'moving'),
        VocabItem("un chef-d'œuvre", 'تحفة', 'a masterpiece'),
        VocabItem('un réalisateur', 'مخرج', 'a director'),
        VocabItem('une scène', 'مشهد', 'a scene'),
        VocabItem('partagé(e)', 'متردّد، نص نص', 'torn, undecided'),
        VocabItem('triste', 'حزين', 'sad'),
        VocabItem('applaudir', 'يصفّق', 'to applaud'),
        VocabItem('une critique', 'نقد / مراجعة', 'a review'),
        VocabItem('un spectateur', 'مشاهد', 'a viewer'),
      ]),
  PracticeText('♻️', 'Une semaine zéro déchet au bureau', false,
      '''Dans mon bureau, nous avons décidé de réduire nos déchets pendant une semaine. D'abord, chacun a apporté sa gourde et un mug : plus de bouteilles en plastique ! Ensuite, tous les collègues ont trié leurs déchets en utilisant trois poubelles. Aucun papier n'est parti à la poubelle normale. En économisant le papier, nous avons aussi sauvé quelques arbres.

Certains ont refusé la paille et les sacs jetables, et plusieurs ont acheté en vrac. Pour que tout le monde participe, il faut que le chef donne l'exemple, alors il vient maintenant au travail à vélo. À la fin de la semaine, la plupart des collègues étaient fiers. Ils ont tous promis de continuer, car petit à petit, ces gestes deviennent des habitudes.''', [
    MockQ('Pendant combien de temps ont-ils réduit leurs déchets ?', ['une semaine', 'un mois', 'un jour'], 0, 'pendant une semaine'),
    MockQ("Qu'a apporté chacun ?", ['une gourde et un mug', 'un sac en plastique', 'une bouteille'], 0, 'chacun a apporté sa gourde et un mug'),
    MockQ("Vrai ou faux : du papier est parti à la poubelle normale.", _vf, 1, "Aucun papier n'est parti à la poubelle normale"),
    MockQ('Comment le chef vient-il au travail maintenant ?', ['en voiture', 'à vélo', 'en bus'], 1, 'il vient maintenant au travail à vélo'),
    MockQ('« tous les collègues » : « tous » se dit…', _isole, 0, 'tous + اسم ← "تو".'),
    MockQ('« Ils ont tous promis » : « tous » est…', _pa, 0, 'بعد ils ont ما في اسم ← pronom.'),
    MockQ('Dans « Ils ont tous promis », « tous » se dit…', _isole, 1, 'pronom ← "توس".'),
    MockQ('« Aucun papier » : « aucun » est…', _pa, 1, 'بعده اسم ← adjectif.'),
    MockQ("« En économisant le papier » : c'est…", ['un gérondif', 'un subjonctif', 'un futur'], 0, 'en + participe présent = gérondif.'),
    MockQ('« Pour que tout le monde participe » : « participe » est au…', ['subjonctif', 'indicatif'], 0, 'pour que ← subjonctif.'),
  ],
      lesson: 'Je sauvegarde la Terre',
      vocab: [
        VocabItem('réduire', 'يقلّل', 'to reduce'),
        VocabItem('un déchet', 'نفاية', 'waste'),
        VocabItem('trier', 'يفرز', 'to sort'),
        VocabItem('une gourde', 'قنينة ماء', 'a water bottle'),
        VocabItem('une poubelle', 'سلّة نفايات', 'a bin'),
        VocabItem('jetable', 'للاستعمال مرة وحدة', 'disposable'),
        VocabItem('en vrac', 'بدون تغليف، بالوزن', 'loose, unpackaged'),
        VocabItem('la paille', 'القشّة', 'the straw'),
        VocabItem("donner l'exemple", 'يعطي مثال، قدوة', 'to set an example'),
        VocabItem('économiser', 'يوفّر', 'to save'),
      ]),
  PracticeText('🌿', 'Lettre à un ami : mes petits gestes verts', false,
      '''Salut Sam,
Tu me demandes comment je fais pour vivre de façon plus écologique ? C'est facile ! Chaque matin, je prends une douche au lieu d'un bain, et je coupe l'eau en me savonnant. Je mange moins de viande et je choisis des produits locaux et de saison. Je ne jette rien dans la nature : si je trouve quelques déchets, je les ramasse.

Beaucoup de gens pensent que les gestes verts sont trop contraignants, mais je ne crois pas que ce soit vrai. Toutes mes amies font déjà un effort : elles sont toutes passées au vrac ! Aucune d'elles n'a regretté. À mon avis, il est important que chacun commence par un seul geste. Essaie, et tu verras !''', [
    MockQ("Que fait l'auteur chaque matin ?", ['un bain', 'une douche', 'du sport'], 1, "je prends une douche au lieu d'un bain"),
    MockQ('Que fait-il en se savonnant ?', ["il coupe l'eau", 'il chante', 'il écoute la radio'], 0, "je coupe l'eau en me savonnant"),
    MockQ('Que fait-il des déchets trouvés dans la nature ?', ['il les ramasse', 'il les laisse', 'il les brûle'], 0, 'je les ramasse'),
    MockQ("Vrai ou faux : l'auteur pense que les gestes verts sont contraignants.", _vf, 1, 'je ne crois pas que ce soit vrai'),
    MockQ('« Toutes mes amies » : « toutes » est…', _pa, 1, 'بعده اسم ← adjectif.'),
    MockQ('« elles sont toutes passées » : « toutes » est…', _pa, 0, 'بعد sont ما في اسم ← pronom.'),
    MockQ('Comment dit-on « toutes » dans « elles sont toutes passées » ?', ['[tout]  (avec un t)', '[touz]  (avec un z)'], 0, 'toutes دايماً "توت". بس tous (pronom مذكر) بيتلفظ "توس".'),
    MockQ("« Aucune d'elles » : c'est…", _pa, 0, "aucune d'elles ← pronom مؤنث."),
    MockQ('« il est important que chacun commence » : « commence » est au…', ['subjonctif', 'indicatif'], 0, 'il est important que ← subjonctif.'),
  ],
      lesson: 'Je sauvegarde la Terre',
      vocab: [
        VocabItem('se savonner', 'يتصبّن', 'to soap oneself'),
        VocabItem('une douche ≠ un bain', 'دوش ≠ بانيو', 'a shower ≠ a bath'),
        VocabItem('local(e), de saison', 'محلّي، موسمي', 'local, seasonal'),
        VocabItem('jeter', 'يرمي', 'to throw away'),
        VocabItem('ramasser', 'يلمّ', 'to pick up'),
        VocabItem('contraignant(e)', 'مقيِّد، متعب', 'restrictive'),
        VocabItem('un geste', 'تصرّف صغير', 'a gesture, an action'),
        VocabItem('regretter', 'يندم', 'to regret'),
        VocabItem('la nature', 'الطبيعة', 'nature'),
        VocabItem("couper l'eau", 'يسكّر المي', 'to turn off the water'),
      ]),
];

/// A short review for the day before / the morning of one exam.
class ExamCheat {
  final DateTime day;
  final String when; // shown, e.g. "الأربعاء 16/12"
  final String emoji;
  final String title; // Arabic
  final String calm; // one calm sentence
  final List<CheatPart> parts;
  const ExamCheat(this.day, this.when, this.emoji, this.title, this.calm, this.parts);
}

class CheatPart {
  final String head; // Arabic
  final List<String> lines; // Arabic with French inside
  const CheatPart(this.head, this.lines);
}

final ue5QuickReview = <ExamCheat>[
  ExamCheat(DateTime(2026, 12, 16), 'الأربعاء 16/12', '📖', 'امتحان القراءة', 'نص بلجيكي عادي وأسئلة. مش لازم تفهم كل كلمة، لازم تلاقي الجواب.', [
    CheatPart('📌 الشكل (متل الامتحان الماضي)', [
      'نص حقيقي من موقع سياحة أو بيئة، وعليه: اختيارات، vrai / faux، و«Cite 3…».',
      'وفي أسئلة قواعد جوّا الجمل: indéfinis، ضمائر، subjonctif، depuis / pendant.',
    ]),
    CheatPart('🧭 شو تعمل بالامتحان (بالترتيب)', [
      '١. اقرا الأسئلة كلها أول، بعدين النص.',
      '٢. vrai / faux: دوّر على الجملة اللي بتثبت، وإذا ما لقيتها ← غالباً faux.',
      '٣. Cite 3…: انسخ الكلمات من النص متل ما هيي، بلا تغيير.',
      '٤. كلمة صعبة؟ كمّل. افهمها من الجملة.',
      '٥. جاوب كل سؤال، ما تترك فاضي.',
    ]),
    CheatPart('🔎 قواعد لازم تكون براسك (٥ دقايق قبل)', [
      'tous + اسم ← "تو" (tous les jours). tous لحالها ← "توس" (ils sont tous là). toutes ← "توت" دايماً.',
      'aucun + اسم ← adjectif (aucun épisode). aucun d\'eux ← pronom. معها ne بلا pas.',
      'chaque + اسم مفرد. chacun لحالها. tout le monde ← فعل مفرد.',
      'بلا à ← le / la / les. à + شخص ← lui / leur. à + مكان ← y. de / كمية ← en.',
      'depuis + مدّة (لسا مستمر). pendant + مدّة (خلصت). il y a (من). pendant que / depuis que ← فاعل وفعل.',
      'il faut que، je ne pense pas que، avant que، bien que، pour que ← subjonctif. j\'espère que ← indicatif.',
    ]),
    CheatPart('🌙 الليلة', [
      'اعمل نصين من "قراءة وسماع" (البطاقة ٧)، واقرا التركات ١ و٤ بس.',
      'نام بكّير. ٧٠٪ بتكفي علامة منيحة.',
    ]),
  ]),
  ExamCheat(DateTime(2026, 12, 18), 'الجمعة 18/12', '🎧', 'امتحان السماع', 'بتسمع مرتين. كلمات مفتاحية بس، ما بدك تكتب كل شي.', [
    CheatPart('📌 الشكل', [
      'تسجيل قصير (إذاعة، مقابلة، رسالة صوتية) على مواضيع الصف: أعياد، بيئة، ثقافة، نصايح.',
      'أسئلة: choix multiple، vrai / faux، وأرقام وأوقات.',
    ]),
    CheatPart('🧭 شو تعمل (بالترتيب)', [
      '١. قبل التسجيل: اقرا الأسئلة وحزّر شو بيسأل (مين؟ وين؟ متى؟ كم؟).',
      '٢. السمعة الأولى: افهم الفكرة العامة، واكتب كلمات مفتاحية بس.',
      '٣. السمعة التانية: جاوب وتأكد.',
      '٤. فاتتك كلمة؟ كمّل، ما توقف وتفكّر فيها.',
      '٥. الأرقام والأوقات: انتبه septante = 70، nonante = 90.',
    ]),
    CheatPart('🔎 كلمات بتنتظرها', [
      'Saint-Nicolas (6 déc.)، Noël، le réveillon، un cadeau، une drache (مطر)، à tantôt (بعدين).',
      'trier، réduire، en vrac، une gourde، éteindre la lumière، économiser.',
      'un acteur، un réalisateur، un épisode، le débrief، émouvant.',
      'les conseils: il faut que، tu devrais، je te conseille de.',
    ]),
    CheatPart('🌙 قبل', [
      'اسمع ١٥ دقيقة فرنسي سهل (بودكاست أو أخبار).',
      'جرّب نص سماع من البطاقة ٧، وما تشوف النص قبل ما تجاوب.',
    ]),
  ]),
  ExamCheat(DateTime(2027, 1, 6), 'الأربعاء 6/1 (١٣:١٥ - ١٤:١٥)', '✍️', 'امتحان الكتابة', 'ساعة وحدة، حوالي ١٤٠ كلمة. أنت حافظ جملك، استعملها.', [
    CheatPart('📌 قائمة الأستاذ (٦ أشياء لازم تبيّنها)', [
      'اكتب للقارئ: «Chers lecteurs،» أو «Salut Luc،» (مش لـ «الأستاذ»).',
      '٢ مرات subjonctif على الأقل (il faut que، c\'est important que، bien que).',
      '٢ آراء: «À mon avis،» «Je trouve que…» «Je ne pense pas que + subjonctif».',
      '٣ كلمات زمن: d\'abord، ensuite، puis، dès que، pendant que، depuis que، enfin.',
      'indéfini (tous، chacun، aucun، plusieurs)، ونصيحة (je te conseille de، tu devrais).',
      'gérondif لو بتقدر: en sortant، en triant، en suivant.',
    ]),
    CheatPart('⏱️ الساعة', [
      '٥ دقايق: اختار الموضوع واكتب خطة من ٤ كلمات (d\'abord…).',
      '٤٠ دقيقة: اكتب، وما توقف.',
      '١٠ دقايق: اقرا من جديد (accents، -s مع tu، الاتفاق، الأفعال).',
      '٥ دقايق احتياط للعدّ والعنوان.',
    ]),
    CheatPart('🎯 مواضيعك (البطاقة ٥)', [
      'العيد: «Chers lecteurs…» + الخطة + «Bien que je sois loin…»',
      'النصايح: il faut que tu écoutes… il est important que tu lises…',
      'لوك: مطعم + فيلم + كتاب + رأيك فيهن (زدنا جملتين).',
      'الأرض والكهربا: «Bienvenue dans notre capsule… D\'abord… En bref…»',
    ]),
    CheatPart('⚠️ أغلاطك المعروفة', [
      'j\'espère qu\'on passera (مش passe). tu préfères بـ s. la lessive، la lumière مؤنث.',
      'pendant qu\'il cherchait (مش depuis). après avoir visité (بلا j\'ai).',
    ]),
  ]),
  ExamCheat(DateTime(2027, 1, 6), 'الأربعاء 6/1 الساعة ١٧:٠٠ (وحتى 8/1)', '🎤', 'الشفهي', 'ما تقرا من الورقة (هيك بيرسبوا). احكي من راسك، الأفكار عندك.', [
    CheatPart('📌 العلامة من ١٥', [
      'مفردات ٥ + قواعد ٥ + نطق وطلاقة ٥.',
      'احكي واضح وبهدوء، ومش بسرعة.',
    ]),
    CheatPart('🧭 الخطة (٥-٧ دقايق)', [
      '١. مقدمة: Je voudrais vous présenter… C\'est une fête qui…',
      '٢. الأحداث: D\'abord… Ensuite, après avoir… Dès que… Enfin…',
      '٣. نصيحة: Si un jour vous participez, il faut que vous goûtiez…',
      '٤. رأيك: À mon avis… Bien que je sois loin de mon pays, je ne regrette rien.',
    ]),
    CheatPart('🗣️ إذا نسيت', [
      'قول « Comment dire… » أو « Alors… » وكمّل بجملة تانية. ما تسكت.',
      'استعمل جملك الجاهزة: il faut que، je pense que، c\'est important de.',
    ]),
    CheatPart('🎯 احضّر هالمواضيع (بتختار واحد)', [
      '🌙 العيد (الأقوى عندك). 🗣️ نصايح لتعلم لغة. 🎬 فيلم أو كتاب. 🌍 البيئة.',
      'تدرّب بالممتحن الذكي (البطاقة ٦)، وسجّل صوتك مرة.',
    ]),
  ]),
];

/// The reading the teacher gave in class (Sauver l'environnement, UE5),
/// with the questions of the sheet. Question d is open on paper; here it is
/// a choice around the answer written in class.
const ue5ClassReading = PracticeText('🌱', "Témoignage : J'ai essayé la vie 100% écolo", false,
    '''Au lieu de partir en vacances au soleil, Françoise a consacré ses congés à réinventer son mode de vie pour devenir plus écolo.

« Quand le père de mes deux fils m'a demandé s'il pouvait les emmener durant les deux mois d'été en voyage aux États-Unis, je n'ai pas sauté de joie. Deux mois sans les gamins, ça allait faire un grand vide… Mais en même temps, ils allaient vivre une aventure incroyable et moi, j'allais enfin pouvoir profiter à fond de mes trois semaines annuelles de congé. J'ai donc dressé la liste de mes projets. Réserver un all inclusive au Mexique ? Faire une cure sport et santé dans un spa select ? Rester à Bruxelles et organiser de grandes fêtes chaque soir avec mes potes ? J'étais super excitée. Puis le bon sens a pris le pas sur mes envies : j'étais fauchée.

L'année avait été émotionnellement compliquée et j'avais dépensé mon argent en séances de shopping compulsives et consolatrices. Sur mon compte bancaire, il y avait juste de quoi assurer un mois ordinaire. J'étais à deux doigts de plonger dans une bouderie de longue durée quand un de mes collègues m'a parlé de son projet de simplifier sa vie. Le côté bobo-bio ne m'a jamais vraiment attirée, même si j'ai toujours été attentive aux gestes écolo de base. Mais ce qu'il m'a expliqué m'a vraiment touchée. C'est là qu'est née l'idée de consacrer mes congés à épurer, réorganiser et réinventer mon environnement, ma façon d'être et de consommer.

Au début, j'ai juste envisagé quelques allers-retours à la déchetterie. Mais très vite, le projet a grandi. J'étais impatiente et je n'arrêtais pas de dresser des listes de tout ce que j'avais envie de mettre en place : nettoyage par le vide, recyclage de la déco, préparation de conserves…

Je me demandais : « Par où commencer ? » La première fois que je suis allée au magasin bio de mon quartier, la caissière m'a donné la réponse à cette question : « Commencez par trier. Ne jetez pas. Donnez, vendez, recyclez. Quand vous y verrez plus clair, ça sera déjà gagné. »

O.K. J'allais commencer par les garde-robes. En une après-midi, j'étais noyée sous les vêtements trop petits, jamais portés ou carrément démodés. J'ai donné la moitié et organisé un vide-dressing à prix bradés. À coup de « tout à 5 euros », en quelques heures, j'en avais récupéré près de 400. Je les ai immédiatement convertis en matériel pour installer quatre potagers en carré.

Le hic, c'est que je n'avais jamais touché à une pelle de ma vie et que j'ai une peur panique des insectes. J'ai demandé à des amis de m'aider et on a passé toute une journée à installer ce qui allait devenir mon petit garde-manger. Mais une graine, ça met du temps à pousser… Tout le monde s'est moqué de moi quand, déçue, j'ai compris qu'il allait falloir patienter avant de consommer ma première salade du jardin…

J'allais donc devoir me documenter pour de vrai, réfléchir au côté pratique plutôt qu'à la seule esthétique.

On était à J+5 et il ne me restait que deux grosses semaines pour vraiment rectifier le tir. J'ai appelé le collègue qui m'avait inspirée. Il m'a envoyé par mail une liste de choses basiques à faire : analyser ma consommation d'eau et d'électricité et mettre en place des moyens simples pour économiser, remplacer les produits ménagers polluants par des ingrédients simples et efficaces comme le vinaigre, le bicarbonate de soude, le savon de Marseille. Acheter de la nourriture locale en grande quantité et la stocker. Penser les déplacements plus intelligemment… C'était un peu chiant, j'avoue, mais aussi très éclairant.

Je me suis calmée. J'ai appliqué. Le vrai choc, ça a été quand j'ai mesuré le volume et l'impact de mes déchets. J'étais du genre à jeter mon mégot dans la haie, jusqu'à ce que j'apprenne que ça met un à deux ans à se dégrader. Une bouteille en plastique non recyclée met 400 ans à disparaître. Une pile, c'est 8 000 ans. Flippant. Jusque-là, sans penser, je croyais que tout ce qui partait avec les poubelles n'existait plus. Erreur de base… Alors j'ai recyclé. Et j'ai commencé à faire attention aux emballages (j'ai honte de le dire mais avant, quand j'achetais un melon au supermarché, je le mettais dans un sachet plastique par réflexe…). Les trois semaines se sont terminées et j'ai continué. J'ai appris à lire les étiquettes des produits conditionnés, à me passer de t-shirts achetés par dizaine, à 10 euros, mais dont la fabrication ne respecte ni la nature ni les humains qui les fabriquent. Quand les garçons sont rentrés, ils ont trouvé la maison transformée. Plus clean, plus saine, moins encombrée.

(…)

Ma vie a changé. Je ne prétends pas que je suis moins angoissée, ni que les soucis du quotidien ne m'atteignent pas. Mais je relativise un peu plus. Je prends le temps d'apprécier ce que j'ai. Je suis moins dépensière, plus réfléchie. Du coup, avec les garçons, l'été prochain, on va pouvoir s'offrir un beau voyage… »

(Juliette Debruxelles, elle.be, 27/04/2017)''', [
  MockQ("a) Pourquoi Juliette s'est retrouvée seule pendant ses congés annuels ?", [
    'Parce que ses enfants étaient en vacances avec leur père pendant plusieurs semaines.',
    'Parce que ses enfants ne voulaient plus la voir.',
    "Parce qu'elle voulait être seule, pour se reposer après une année difficile.",
  ], 0, "le père de mes deux fils m'a demandé s'il pouvait les emmener durant les deux mois d'été"),
  MockQ("b) Pourquoi Juliette était fauchée (= n'avait plus d'argent) ?", [
    'Elle avait pris trop de congés non payés.',
    "Elle avait fait beaucoup d'achats pour se consoler.",
    'Elle avait tout donné pour son loyer.',
  ], 1, "j'avais dépensé mon argent en séances de shopping compulsives et consolatrices"),
  MockQ('c) Quelle a été la première action de Juliette pour « se désencombrer » ?', [
    "Elle s'est débarrassée de ses vêtements en les vendant ou en les donnant.",
    'Elle a fait ses produits ménagers elle-même.',
    'Elle a fait un potager.',
    'Elle a acheté des poules pour avoir ses œufs.',
    'Elle a fait un compost pour ses déchets verts.',
  ], 0, "J'ai donné la moitié et organisé un vide-dressing. الخزانة أول، والـ potager بعدين بالمصاري."),
  MockQ('d) Juliette a décidé de faire des potagers en carré. Mais quels étaient les deux problèmes ?', [
    "Elle n'avait pas de jardin et elle n'avait pas d'amis.",
    "Elle n'avait jamais touché à une pelle et elle a une peur panique des insectes.",
    "Elle n'avait pas de temps et les graines coûtaient trop cher.",
  ], 1, "je n'avais jamais touché à une pelle de ma vie et… j'ai une peur panique des insectes"),
], vocab: [
  VocabItem('les congés', 'العطلة من الشغل', 'time off work'),
  VocabItem('les gamins', 'الولاد', 'the kids'),
  VocabItem('le bon sens', 'المنطق', 'common sense'),
  VocabItem('être fauché(e)', 'يكون مفلس', 'to be broke'),
  VocabItem('être à deux doigts de', 'يكون على وشك', 'to be about to'),
  VocabItem('une bouderie', 'زعل، حرد', 'a sulk'),
  VocabItem('la déchetterie', 'مركز النفايات', 'the recycling centre'),
  VocabItem('les conserves', 'المونة، أكل مخزّن', 'preserved food'),
  VocabItem('le potager', 'بستان الخضرة', 'the vegetable garden'),
  VocabItem('le hic', 'المشكلة', 'the catch'),
  VocabItem('une pelle', 'رفش', 'a shovel'),
  VocabItem('une graine', 'بزرة', 'a seed'),
  VocabItem('les produits ménagers', 'مواد التنظيف', 'cleaning products'),
  VocabItem('un mégot', 'عقب سيجارة', 'a cigarette butt'),
  VocabItem('une haie', 'سياج شجر', 'a hedge'),
  VocabItem('une pile', 'بطارية', 'a battery'),
  VocabItem('flippant', 'بخوّف', 'scary'),
  VocabItem('un emballage', 'تغليف', 'packaging'),
  VocabItem('se passer de', 'يستغني عن', 'to do without'),
  VocabItem('dépensier / dépensière', 'مصرفجي', 'a big spender'),
]);

/// Words for the subjects on the teacher's sheet that have no reading text.
const _vocabCliches = <VocabItem>[
  VocabItem('un cliché', 'صورة نمطية', 'a cliché'),
  VocabItem('un préjugé', 'حكم مسبق', 'a prejudice'),
  VocabItem('généraliser', 'يعمّم', 'to generalise'),
  VocabItem("ce n'est pas vrai que", 'مش صحيح إنو', "it isn't true that"),
];
const _vocabLivres = <VocabItem>[
  VocabItem('un roman', 'رواية', 'a novel'),
  VocabItem('un auteur', 'كاتب، مؤلّف', 'an author'),
  VocabItem('un personnage', 'شخصية بالقصة', 'a character'),
  VocabItem('captivant(e)', 'مشوّق', 'gripping'),
  VocabItem('ennuyeux / ennuyeuse', 'مملّ', 'boring'),
];
const _vocabStreaming = <VocabItem>[
  VocabItem('une plateforme', 'منصة', 'a platform'),
  VocabItem('un abonnement', 'اشتراك', 'a subscription'),
  VocabItem('une chaîne', 'قناة', 'a channel'),
  VocabItem('disparaître', 'يختفي', 'to disappear'),
];
const _vocabBenevolat = <VocabItem>[
  VocabItem('une personne âgée / un senior', 'كبير بالسن', 'an elderly person / a senior'),
  VocabItem('un bénévole / être bénévole', 'متطوّع / يتطوّع', 'a volunteer / to volunteer'),
  VocabItem('le bénévolat', 'العمل التطوعي', 'volunteering'),
  VocabItem('une association', 'جمعية', 'an association'),
  VocabItem('lire des histoires aux enfants', 'يقرا قصص للأولاد', 'to read stories to children'),
  VocabItem('transmettre', 'ينقل (خبرة، تقاليد)', 'to pass on'),
  VocabItem('les générations', 'الأجيال', 'generations'),
  VocabItem('se sentir utile', 'يحس إنو مفيد', 'to feel useful'),
  VocabItem('rompre la solitude', 'يكسر الوحدة', 'to break loneliness'),
  VocabItem('À mon avis, il est important que les personnes âgées fassent du bénévolat.', 'برأيي، مهم إنو كبار السن يتطوّعوا.', 'In my opinion, it is important that older people volunteer.'),
  VocabItem('Elles se sentent utiles et les enfants aiment écouter leurs histoires.', 'بيحسوا إنهم مفيدين، والأولاد بيحبوا يسمعوا قصصهم.', 'They feel useful and the children like listening to their stories.'),
];
const _vocabEcoListen = <VocabItem>[
  VocabItem('Il faut éteindre la lumière avant de sortir et utiliser moins de plastique.', 'لازم نطفّي الضو قبل ما نطلع ونستعمل بلاستيك أقل.', 'We must turn off the light before going out and use less plastic.'),
  VocabItem('Il est important d\'éteindre la lumière avant de sortir et d\'utiliser moins de plastique.', 'من المهم نطفّي الضو قبل ما نطلع ونستعمل بلاستيك أقل.', 'It is important to turn off the light before going out and to use less plastic.'),
  VocabItem('Éteins la lumière avant de sortir. Utilise moins de plastique.', 'طفّي الضو قبل ما تطلع. استعمل بلاستيك أقل. (أمر لشخص واحد)', 'Turn off the light before going out. Use less plastic. (to one person)'),
  VocabItem('Éteignez la lumière avant de sortir. Utilisez moins de plastique.', 'طفّوا الضو قبل ما تطلعوا. استعملوا بلاستيك أقل. (أمر لجماعة أو بشكل رسمي)', 'Turn off the light before going out. Use less plastic. (to several people / formal)'),
  VocabItem('Éteignez la lumière avant de sortir.', 'طفّوا الضو قبل ما تطلعوا.', 'Turn off the light before going out.'),
  VocabItem('Utilisez moins de plastique.', 'استعملوا بلاستيك أقل.', 'Use less plastic.'),
  VocabItem('Allez vous promener à pied plutôt qu\'en voiture.', 'روحوا تتمشّوا مشي بدل السيارة.', 'Go for a walk instead of taking the car.'),
  VocabItem('l\'environnement (m.)', 'البيئة', 'the environment'),
  VocabItem('éteindre la lumière', 'يطفّي الضو', 'to turn off the light'),
  VocabItem('allumer', 'يشغّل، يولّع', 'to turn on'),
  VocabItem('avant de sortir', 'قبل ما يطلع', 'before going out'),
  VocabItem('utiliser moins de…', 'يستعمل أقل من…', 'to use less…'),
  VocabItem('le plastique', 'البلاستيك', 'plastic'),
  VocabItem('un sac réutilisable', 'كيس بيتستعمل أكتر من مرة', 'a reusable bag'),
  VocabItem('une bouteille en plastique', 'قنينة بلاستيك', 'a plastic bottle'),
  VocabItem('une gourde', 'قنينة مي شخصية', 'a water bottle'),
  VocabItem('le supermarché', 'السوبرماركت', 'the supermarket'),
  VocabItem('jeter', 'يرمي', 'to throw away'),
  VocabItem('gaspiller', 'يهدر', 'to waste'),
  VocabItem('économiser l\'énergie', 'يوفّر الطاقة', 'to save energy'),
  VocabItem('l\'électricité (f.)', 'الكهربا', 'electricity'),
  VocabItem('débrancher un appareil', 'يفصل جهاز من الكهربا', 'to unplug a device'),
  VocabItem('la veille', 'وضع الانتظار (Standby)', 'standby'),
  VocabItem('le chauffage', 'التدفئة', 'heating'),
  VocabItem('baisser le chauffage', 'ينزّل التدفئة', 'to turn the heating down'),
  VocabItem('la facture', 'الفاتورة', 'the bill'),
  VocabItem('se promener / aller se promener', 'يتمشّى', 'to go for a walk'),
  VocabItem('marcher / aller à pied', 'يمشي', 'to walk'),
  VocabItem('les transports en commun', 'المواصلات العامة', 'public transport'),
  VocabItem('polluer / la pollution', 'يلوّث / التلوث', 'to pollute / pollution'),
  VocabItem('une tonne', 'طن', 'a tonne'),
  VocabItem('soixante mille (60 000)', 'ستين ألف', 'sixty thousand'),
  VocabItem('un millier / des milliers', 'ألف تقريباً / آلاف', 'about a thousand / thousands'),
];
const _vocabBureau = <VocabItem>[
  VocabItem('au bureau / sur le lieu de travail', 'بالمكتب / بمكان الشغل', 'at the office / at the workplace'),
  VocabItem('une entreprise', 'شركة', 'a company'),
  VocabItem('un employé / un collègue', 'موظف / زميل', 'an employee / a colleague'),
  VocabItem('les locaux (m.)', 'مقر الشغل', 'the premises'),
  VocabItem('être écoresponsable / respectueux de l\'environnement', 'صديق للبيئة', 'to be eco-friendly'),
  VocabItem('un geste écologique / un éco-geste', 'تصرّف صغير لصالح البيئة', 'an eco-gesture'),
  VocabItem('sensibiliser les employés', 'يوعّي الموظفين', 'to raise employees\' awareness'),
  VocabItem('imprimer / une imprimante', 'يطبع / طابعة', 'to print / a printer'),
  VocabItem('imprimer recto verso', 'يطبع على الوجهين', 'to print on both sides'),
  VocabItem('le papier / une feuille', 'الورق / ورقة', 'paper / a sheet'),
  VocabItem('gaspiller le papier', 'يهدر الورق', 'to waste paper'),
  VocabItem('recycler le papier', 'يعيد تدوير الورق', 'to recycle paper'),
  VocabItem('la corbeille / la poubelle de tri', 'سلة الفرز', 'the sorting bin'),
  VocabItem('un gobelet (jetable)', 'كاسة (للاستعمال مرة)', 'a (disposable) cup'),
  VocabItem('un mug / une tasse', 'كباية / فنجان', 'a mug / a cup'),
  VocabItem('une machine à café', 'مكنة قهوة', 'a coffee machine'),
  VocabItem('éteindre l\'ordinateur le soir', 'يطفّي الكمبيوتر بالليل', 'to turn off the computer at night'),
  VocabItem('l\'éclairage (m.) / une ampoule LED', 'الإنارة / لمبة ليد', 'lighting / an LED bulb'),
  VocabItem('le chauffage et la climatisation', 'التدفئة والتكييف', 'heating and air conditioning'),
  VocabItem('la facture d\'électricité', 'فاتورة الكهربا', 'the electricity bill'),
  VocabItem('faire des économies / réduire les coûts', 'يوفّر مصاري / يقلّل التكاليف', 'to save money / to cut costs'),
  VocabItem('le télétravail', 'الشغل من البيت', 'working from home'),
  VocabItem('le covoiturage', 'مشاركة السيارة', 'carpooling'),
  VocabItem('venir à vélo / en transports en commun', 'يجي بالبسكليت / بالمواصلات العامة', 'to come by bike / by public transport'),
  VocabItem('les réunions en visioconférence', 'اجتماعات بالفيديو', 'video meetings'),
  VocabItem('l\'empreinte carbone', 'البصمة الكربونية', 'the carbon footprint'),
  VocabItem('le développement durable', 'التنمية المستدامة', 'sustainable development'),
  VocabItem('une campagne / une charte', 'حملة / ميثاق', 'a campaign / a charter'),
];
const _vocabGaspi = <VocabItem>[
  VocabItem('le gaspillage', 'الهدر', 'waste (wasting)'),
  VocabItem('gaspiller', 'يهدر', 'to waste'),
  VocabItem('éviter le gaspillage', 'يتجنّب الهدر', 'to avoid waste'),
  VocabItem('lutter contre le gaspillage', 'يحارب الهدر', 'to fight waste'),
  VocabItem('le gaspillage d\'énergie / de papier / d\'eau', 'هدر الطاقة / الورق / المي', 'waste of energy / paper / water'),
  VocabItem('le gaspillage alimentaire', 'هدر الأكل', 'food waste'),
  VocabItem('un conseil / des conseils', 'نصيحة / نصايح', 'a piece of advice / advice'),
  VocabItem('une consigne / des consignes', 'تعليمات', 'an instruction / instructions'),
  VocabItem('une règle / respecter les règles', 'قاعدة / يلتزم بالقواعد', 'a rule / to follow the rules'),
  VocabItem('Il faut éviter de gaspiller le papier.', 'لازم نتجنّب هدر الورق.', 'We must avoid wasting paper.'),
  VocabItem('N\'oubliez pas d\'éteindre les lumières.', 'لا تنسوا تطفّوا الأضوية.', 'Don\'t forget to turn off the lights.'),
  VocabItem('Pour éviter le gaspillage, imprimez en recto verso.', 'لتجنّب الهدر، اطبعوا على الوجهين.', 'To avoid waste, print on both sides.'),
];
const _vocabLireFaireLire = <VocabItem>[
  VocabItem('Lire et faire lire', 'اسم جمعية: يقرا ويخلّي غيره يقرا', 'name of an association (read and make others read)'),
  VocabItem('s\'inscrire / adhérer à une association', 'ينتسب لجمعية', 'to join an association'),
  VocabItem('un retraité / à la retraite', 'متقاعد / بالتقاعد', 'a retiree / retired'),
  VocabItem('plus de 50 ans', 'فوق الخمسين', 'over 50'),
  VocabItem('lire à voix haute', 'يقرا بصوت عالي', 'to read aloud'),
  VocabItem('un petit groupe d\'enfants', 'مجموعة صغيرة من الأولاد', 'a small group of children'),
  VocabItem('un volontaire / volontaire', 'متطوّع / بإرادته', 'a volunteer / voluntary'),
  VocabItem('soutenir', 'يدعم', 'to support'),
  VocabItem('un écrivain / un auteur', 'كاتب / مؤلّف', 'a writer / an author'),
  VocabItem('participer à un concours', 'يشارك بمسابقة', 'to take part in a contest'),
  VocabItem('un conte / une histoire', 'حكاية / قصة', 'a tale / a story'),
  VocabItem('un recueil', 'مجموعة نصوص مجمّعة', 'a collection (of texts)'),
  VocabItem('publier', 'ينشر', 'to publish'),
  VocabItem('170 écrivains soutiennent l\'association.', '170 كاتب بيدعموا الجمعية.', '170 writers support the association.'),
  VocabItem('Pour lire des histoires aux enfants, il faut s\'inscrire dans une association.', 'لتقرا قصص للأولاد، لازم تنتسب لجمعية.', 'To read stories to children, you have to join an association.'),
];
const _vocabLireTexte = <VocabItem>[
  VocabItem('enchanter son quotidien', 'يخلّي يومه أحلى', 'to brighten one\'s daily life'),
  VocabItem('une séance hebdomadaire', 'جلسة أسبوعية', 'a weekly session'),
  VocabItem('toute l\'année scolaire', 'طول السنة الدراسية', 'throughout the school year'),
  VocabItem('un grand-père / une grand-mère', 'جد / جدة', 'a grandfather / a grandmother'),
  VocabItem('manquer de bénévoles', 'ناقصهم متطوعين', 'to lack volunteers'),
  VocabItem('en milieu rural', 'بالريف', 'in a rural area'),
  VocabItem('une crèche', 'حضانة', 'a nursery'),
  VocabItem('une bibliothèque', 'مكتبة', 'a library'),
  VocabItem('un centre de loisirs', 'مركز ترفيه', 'a leisure centre'),
  VocabItem('un centre hospitalier', 'مركز استشفاء', 'a hospital centre'),
  VocabItem('l\'Éducation nationale', 'وزارة التربية (فرنسا)', 'the (French) national education system'),
  VocabItem('une démarche de plaisir', 'هدفها المتعة', 'an approach based on enjoyment'),
  VocabItem('l\'expression orale', 'التعبير الشفهي', 'oral expression'),
  VocabItem('faire appel aux bénévoles', 'يطلب متطوعين', 'to call for volunteers'),
  VocabItem('accompagner et former', 'يرافق ويدرّب', 'to support and train'),
  VocabItem('un recrutement / recruter', 'تجنيد / يجنّد', 'recruitment / to recruit'),
  VocabItem('créer des liens intergénérationnels', 'يخلق روابط بين الأجيال', 'to create links between generations'),
  VocabItem('une vérification des antécédents judiciaires', 'فحص السجل العدلي', 'a criminal record check'),
  VocabItem('une session / une antenne', 'دورة / فرع', 'a session / a local branch'),
  VocabItem('remplir un formulaire', 'يعبّي استمارة', 'to fill in a form'),
  VocabItem('être disponible', 'يكون متفرّغ', 'to be available'),
  VocabItem('partager sa passion', 'يشارك شغفه', 'to share one\'s passion'),
];
const _vocabClimat = <VocabItem>[
  VocabItem('une manifestation', 'مظاهرة', 'a demonstration'),
  VocabItem('manifester', 'يتظاهر', 'to demonstrate'),
  VocabItem('le réchauffement (climatique)', 'الاحتباس الحراري', 'global warming'),
  VocabItem("s'engager", 'يلتزم، يشارك بقضية', 'to get involved'),
];

class VocabTheme {
  final String title;
  final List<VocabItem> words;
  const VocabTheme(this.title, this.words);
}

/// Every hard word of the reading texts in one place, by theme, each once.
List<VocabTheme> ue5AllVocab() {
  List<VocabItem> lesson(String name) => [
        for (final t in ue5LessonReadings.where((t) => t.lesson == name)) ...t.vocab,
      ];
  List<VocabItem> text(String word) => [
        for (final t in ue5Practice.where((t) => t.title.contains(word))) ...t.vocab,
      ];
  final themes = [
    VocabTheme('🌍 البيئة', [...ue5ClassReading.vocab, ...lesson('Je sauvegarde la Terre'), ...text('Repair'), ...text('réduire ses déchets'), ..._vocabClimat]),
    VocabTheme('🎬 الأفلام، المسلسلات، الكتب', [for (final t in ue5ClassCulture) ...t.vocab, ...lesson('Vie culturelle : livres, films, séries'), ..._vocabLivres, ..._vocabStreaming]),
    VocabTheme('🎉 اللغات، الأعياد، التقاليد', [...lesson('Langues, fêtes et traditions'), ...text('Binche'), ..._vocabCliches]),
    VocabTheme('🗑️ الهدر (gaspillage) والنصايح', _vocabGaspi),
    VocabTheme('🏢 البيئة بالمكتب والشغل', _vocabBureau),
    VocabTheme('🎧 للسماع: ضوء، بلاستيك، تمشّي', _vocabEcoListen),
    VocabTheme('📖 جمعية Lire et faire lire', _vocabLireFaireLire),
    VocabTheme('📰 نص Lire et faire lire (Ouest-France + فيديو)', _vocabLireTexte),
    VocabTheme('🤝 التطوع وكبار السن', _vocabBenevolat),
    VocabTheme('🌲 السياحة (Ardennes)', text('Ardennes')),
  ];
  final seen = <String>{};
  return [
    for (final th in themes) VocabTheme(th.title, [for (final v in th.words) if (seen.add(v.fr)) v]),
  ];
}

/// Two more readings from the class pages « Vie culturelle » (p. 31 and p. 9).
const ue5ClassCulture = <PracticeText>[
  PracticeText('📺', 'Trois générations de téléspectateurs', false,
      '''Chaque année, le temps passé devant le petit écran diminue d'environ 30 minutes par personne. Même si la soirée télé reste la première activité des Français, l'observation de trois générations d'une famille française interroge sur l'avenir de la télé.

Les grands-parents
Ce sont les plus « téléphages ». Ils passent à peu près 7 heures 30 par jour devant la télévision. Jeux, feuilletons, débats… ils sont souvent fidèles à leurs émissions préférées. Le journal télévisé de 13 heures ou de 20 heures est un moment clé de la journée.

Les parents
Il y a ceux qui ont plusieurs télévisions à la maison, et ceux qui ont un immense écran plat dans le salon. Ils y regardent du sport, des reportages, des séries documentaires, ou des films à la demande. Ils ont connu la naissance de la téléréalité et avouent regarder quelques programmes, plus par nostalgie que par intérêt.

Les jeunes
Les 15-24 ans passent plus de temps sur Internet que devant la télévision. Ils préfèrent regarder la plupart des émissions sur YouTube en replay, et visionnent un peu tout et n'importe quoi : des tutoriels, des documentaires, des publicités, des bandes-annonces… L'important, pour eux, c'est de pouvoir regarder des vidéos, n'importe où, n'importe quand, et sur n'importe quel appareil.

Malgré ces différents usages, les grands évènements sportifs ou politiques diffusés en direct rassemblent toute la famille. Il est difficile de prédire l'avenir de la télé, mais ces questions peuvent nous donner des idées : Combien de temps passons-nous devant un écran ? Quel écran ? Regardons-nous des programmes seuls ou à plusieurs ? Quels types de programmes regardons-nous ?''', [
    MockQ('Chaque année, le temps passé devant la télé…', ['augmente de 30 minutes', "diminue d'environ 30 minutes", 'ne change pas'], 1, "diminue d'environ 30 minutes par personne"),
    MockQ('Qui regarde le plus la télévision ?', ['les grands-parents', 'les parents', 'les jeunes'], 0, 'Ce sont les plus « téléphages »'),
    MockQ('Combien de temps les grands-parents passent-ils devant la télé ?', ['3 heures par jour', 'à peu près 7 heures 30 par jour', '7 heures 30 par semaine'], 1, 'à peu près 7 heures 30 par jour'),
    MockQ('Pourquoi les parents regardent-ils encore la téléréalité ?', ['plus par nostalgie que par intérêt', 'plus par intérêt que par nostalgie', 'pour leurs enfants'], 0, 'الفخ: plus par nostalgie que par intérêt = حنين أكتر ما هو اهتمام.'),
    MockQ('Vrai ou faux : les 15-24 ans passent plus de temps devant la télé que sur Internet.', _vf, 1, 'plus de temps sur Internet que devant la télévision'),
    MockQ("Qu'est-ce qui est important pour les jeunes ?", ["regarder la télé en famille", "regarder des vidéos n'importe où et n'importe quand", 'avoir un grand écran plat'], 1, "n'importe où, n'importe quand, et sur n'importe quel appareil"),
    MockQ("Qu'est-ce qui rassemble toute la famille ?", ['les feuilletons', 'les tutoriels', 'les grands évènements sportifs ou politiques en direct'], 2, 'diffusés en direct rassemblent toute la famille'),
    MockQ('« quelques programmes » : « quelques » est…', _pa, 1, 'بعده اسم (programmes) ← adjectif indéfini.'),
    MockQ("« n'importe quand » veut dire…", ['jamais', 'à tout moment', 'rarement'], 1, "n'importe quand = إيمتى ما كان."),
  ],
      vocab: [
        VocabItem('le petit écran', 'التلفزيون', 'television'),
        VocabItem('diminuer', 'يقلّ', 'to decrease'),
        VocabItem("l'avenir", 'المستقبل', 'the future'),
        VocabItem('téléphage', 'مدمن تلفزيون', 'a TV addict'),
        VocabItem('un feuilleton', 'مسلسل طويل', 'a soap, a serial'),
        VocabItem('fidèle à', 'وفيّ لـ', 'loyal to'),
        VocabItem('le journal télévisé', 'نشرة الأخبار', 'the TV news'),
        VocabItem('un écran plat', 'شاشة مسطّحة', 'a flat screen'),
        VocabItem('à la demande', 'حسب الطلب', 'on demand'),
        VocabItem('la téléréalité', 'تلفزيون الواقع', 'reality TV'),
        VocabItem('avouer', 'يعترف', 'to admit'),
        VocabItem('une bande-annonce', 'إعلان فيلم', 'a trailer'),
        VocabItem("n'importe où / quand", 'وين ما كان / إيمتى ما كان', 'anywhere / anytime'),
        VocabItem('un appareil', 'جهاز', 'a device'),
        VocabItem('malgré', 'رغم', 'despite'),
        VocabItem('en direct', 'مباشر', 'live'),
        VocabItem('rassembler', 'يجمع', 'to bring together'),
        VocabItem('prédire', 'يتنبّأ', 'to predict'),
      ]),
  PracticeText('📚', 'Mon blog littéraire : trois critiques', false,
      '''A. Ce que le jour doit à la nuit, de Yasmina Khadra
En Algérie, dans les années 30, le jeune Younes va vivre chez son oncle, un notable d'Oran marié à une Française, parce que ses parents sont trop pauvres pour lui offrir une bonne éducation. Rebaptisé Jonas, Younes intègre alors la jeunesse pied-noir de l'Algérie des années 1950. Sur fond de guerre d'Algérie, Yasmina Khadra nous parle de son pays humilié, de la beauté de ses paysages, de personnages profondément humains qui prennent des chemins différents. Je trouve que ce livre décrit très bien les émotions et la complexité d'une Histoire traumatisante pour la France et l'Algérie. Par contre, j'ai vu le film, et je ne pense pas qu'il soit à la hauteur du livre. Trop mélodramatique !

B. La Malédiction du Lamantin, de Moussa Konaté
Je suis sûr que ce polar africain va vous plaire ! Le commissaire Habib Keita et son jeune inspecteur Sosso mènent l'enquête autour de la découverte du corps d'un vieux chef et de celui de sa femme sur une île, au bord du fleuve Niger, près de Bamako. Les habitants de l'île sont persuadés que c'est Maa, le dieu du fleuve, qui est à l'origine de leur mort. Mais l'inspecteur n'est pas convaincu que ce soit la bonne explication. Le policier rationnel et éduqué « à l'école des Blancs » va devoir aller à la rencontre des habitants de cette île, des membres de l'ethnie Bozo. Cette intrigue nous fait voyager entre modernité et tradition, et c'est une lecture idéale pour occuper quelques heures d'été. Enfin, les critiques sont élogieuses !

C. Les Dix enfants que Madame Ming n'a jamais eus, d'Éric-Emmanuel Schmitt
Voici encore un joli conte que nous offre Éric-Emmanuel Schmitt. C'est l'histoire de la rencontre entre Madame Ming, qui travaille dans les toilettes d'un grand hôtel et d'un Parisien qui voyage souvent en Chine pour signer des contrats avec des magasins de jouets chinois. Au cours de ses négociations, il aime aller se réfugier dans les toilettes du Grand Hôtel. C'est là qu'il fait la connaissance de Madame Ming, avec qui il commence d'interminables conversations sur la vie, la Chine, et les dix enfants de Madame Ming. Mais croyez-vous vraiment qu'elle soit la mère de dix enfants, au pays de l'enfant unique ? Le mystère reste entier jusqu'aux dernières pages du livre. Je pense que vous apprécierez les paroles de Confucius qui incitent à la réflexion, et que vous serez séduits par le charme et la sympathie de cette mère chinoise. Un tout petit livre (115 pages) pour un grand plaisir.''', [
    MockQ('Livre A : où se passe l\'histoire ?', ['en Algérie', 'au Mali', 'en Chine'], 0, 'En Algérie, dans les années 30'),
    MockQ('Livre A : pourquoi Younes va-t-il chez son oncle ?', ['ses parents sont morts', 'ses parents sont trop pauvres pour lui offrir une bonne éducation', 'il veut faire la guerre'], 1, 'parce que ses parents sont trop pauvres'),
    MockQ('Livre A : que pense l\'auteur de la critique du film ?', ['il est meilleur que le livre', 'il est moins bon que le livre', "il ne l'a pas vu"], 1, "je ne pense pas qu'il soit à la hauteur du livre"),
    MockQ('Livre B : quel est le genre du livre ?', ['un polar', 'une biographie', 'un conte'], 0, 'ce polar africain (polar = قصة بوليسية)'),
    MockQ("Livre B : vrai ou faux : l'inspecteur croit que le dieu du fleuve a tué le chef.", _vf, 1, "الأهالي بيصدقوا هيك، أما l'inspecteur n'est pas convaincu."),
    MockQ('Livre C : qui sont les deux personnages ?', ['un chef et sa femme', 'Madame Ming et un Parisien', 'Younes et son oncle'], 1, "la rencontre entre Madame Ming… et d'un Parisien"),
    MockQ("Livre C : pourquoi doute-t-on qu'elle ait dix enfants ?", ["parce qu'elle est trop jeune", "parce que c'est le pays de l'enfant unique", "parce qu'elle travaille trop"], 1, "au pays de l'enfant unique"),
    MockQ("« je ne pense pas qu'il soit » : pourquoi « soit » ?", ['ne pas penser que + subjonctif', 'penser que + indicatif', "c'est un passé"], 0, 'رأي بالنفي ← subjonctif.'),
    MockQ('« Je suis sûr que ce polar … vous plaire » : quel mode après « je suis sûr que » ?', ['indicatif (va)', 'subjonctif (aille)'], 0, 'أكيد ← indicatif.'),
  ],
      vocab: [
        VocabItem('être à la hauteur de', 'يكون بمستوى', 'to live up to'),
        VocabItem('par contre', 'بالمقابل', 'on the other hand'),
        VocabItem('un polar', 'رواية بوليسية', 'a crime novel'),
        VocabItem("mener l'enquête", 'يحقّق', 'to investigate'),
        VocabItem('une île', 'جزيرة', 'an island'),
        VocabItem('un fleuve', 'نهر', 'a river'),
        VocabItem('être persuadé(e) que', 'مقتنع إنو', 'to be persuaded that'),
        VocabItem('une intrigue', 'حبكة', 'a plot'),
        VocabItem('élogieux / élogieuse', 'فيه مديح', 'full of praise'),
        VocabItem('un conte', 'حكاية', 'a tale'),
        VocabItem('interminable', 'ما بيخلص', 'endless'),
        VocabItem('inciter à', 'يشجّع على', 'to encourage'),
        VocabItem('être séduit(e) par', 'ينعجب بـ', 'to be charmed by'),
      ]),
];
