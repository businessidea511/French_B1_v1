// UE 5 (2026-27, groupe soleil): the two class chapters as lessons, and the
// grammar points of the class sheets that the grammar section did not have.
// Made from the class PDFs "Langues, fêtes et traditions", "Vie culturelle"
// and "Grammaire" (the exercises and long stories are left out).
// French is shown as it is; English text is translated by the app.

import '../models/grammar_topic.dart';
import '../models/lesson_topic.dart';

const ue5Lessons = <LessonTopic>[
  LessonTopic(
    id: 'ue5_fetes',
    title: 'Langues, fêtes et traditions',
    subtitle: 'UE 5 · Languages, fêtes & traditions',
    icon: '🎉',
    description: 'Give advice to learn a language and fit in, present a fête of your country, the Carnaval de Binche, good manners and clichés about Belgians.',
    content: [
      {"type": "section_title", "emoji": "🎯", "title": "What the exam asks in this chapter"},
      {"type": "text", "content": "In writing and speaking you must be able to: give advice (to learn a language, to fit in, to take part in a fête, to make a fête a success), express necessity and will, tell a meeting with a Belgian person, present how a fête goes, give your opinion on a tradition, use useful expressions at the table, give your opinion on good manners and on clichés about the French, the Belgians or the people of your own country."},
      {"type": "tipbox", "title": "Grammar of this chapter", "content": "Ways to give advice (tu devrais, tu pourrais, je te conseille de, the imperative), the subjonctif présent, object pronouns (me, te, lui, la, y, en, leur), time conjunctions (avant que, avant de, après que, après, jusqu'à ce que) and the agreement of the past participle. Each one has its own page in Grammar.", "color": "purple"},

      {"type": "section_title", "emoji": "🗣️", "title": "Donner des conseils"},
      {"type": "text", "content": "On the Reddit forum, Vitu (Brazilian, new in Liège) asks how to learn French and make friends. The answers use every structure for advice. Learn this table by heart: the teacher wants to see several of them in the same text."},
      {"type": "table", "headers": ["Structure", "Exemple"], "rows": [
        ["Il faut que + subjonctif (one person)", "Il faut que tu écoutes et parles régulièrement."],
        ["Il faut + infinitif (everybody)", "Il faut participer à des activités locales."],
        ["C'est important que + subjonctif", "C'est important que vous n'ayez pas peur de faire des erreurs."],
        ["C'est important de + infinitif", "C'est important d'oser parler en français."],
        ["Je te / vous conseille de + infinitif", "Je te conseille de regarder des séries belges."],
        ["Tu devrais + infinitif", "Tu devrais répéter les phrases à voix haute."],
        ["Tu pourrais + infinitif (softer)", "Tu pourrais essayer les groupes Facebook pour expatriés."],
        ["Impératif", "Écoute des chansons ! Visite les lieux typiques !"],
        ["Si + présent → futur", "Si tu t'inscris à un club, tu rencontreras des gens."]
      ]},
      {"type": "tipbox", "title": "Impératif of reflexive verbs", "content": "Positive: the pronoun goes after the verb with a hyphen (Abonne-toi ! Calmons-nous ! Levez-vous !). Negative: it stays before (Ne t'abonne pas ! Ne vous levez pas !). Être and avoir: sois, soyons, soyez / aie, ayons, ayez → N'aie pas peur !", "color": "yellow"},
      {"type": "french_tipbox", "title": "Apprendre une langue", "frenchText": "la langue maternelle → mother tongue\nêtre bilingue → to be bilingual\nl'accent (m.) → accent\nla prononciation → pronunciation\nle vocabulaire / la grammaire → vocabulary / grammar\nla traduction, traduire → translation, to translate\nse tromper, faire des erreurs (des fautes) → to make mistakes\nprendre la parole → to start speaking\ns'immerger dans la langue → to immerse yourself\navoir confiance en soi → to be self-confident\nparler couramment → to speak fluently\nprogresser, mémoriser → to progress, to memorise\nun interlocuteur indulgent → an understanding listener", "color": "blue"},
      {"type": "french_tipbox", "title": "S'intégrer, se faire des amis", "frenchText": "s'intégrer dans un groupe → to fit into a group\nfaire connaissance avec qqn → to get to know someone\nengager une conversation → to start a conversation\nse faire des amis, un cercle d'amis → to make friends, a circle of friends\ns'inscrire à une activité, à un club → to sign up for an activity\nune ASBL (association sans but lucratif) → a non-profit association\nse sentir perdu(e) → to feel lost\nje suis preneur / preneuse → I'm interested, I'll take it\nles petits commerces, les commerçants → small shops, shopkeepers", "color": "green"},

      {"type": "section_title", "emoji": "💪", "title": "Exprimer la nécessité et la volonté"},
      {"type": "text", "content": "After a verb of necessity or will followed by que, the second verb is in the subjonctif: il faut que, il est nécessaire que, exiger que, vouloir que, souhaiter que, rêver que, aimer que."},
      {"type": "example", "french": "Il faut que nous économisions un peu.", "translation": "We need to save a little."},
      {"type": "example", "french": "Le banquier exige que nous réduisions nos dépenses.", "translation": "The banker demands that we cut our spending."},
      {"type": "example", "french": "Je veux vraiment que le banquier finance notre projet !", "translation": "I really want the banker to finance our project!"},
      {"type": "tipbox", "title": "Exception: espérer", "content": "Espérer que is followed by the indicative, often the future: J'espère qu'on passera un bon moment. (never: qu'on passe)", "color": "red"},

      {"type": "section_title", "emoji": "🤝", "title": "Raconter une rencontre avec une personne belge"},
      {"type": "text", "content": "A classic exam subject (about 100-140 words). Put the story in time and place, use the passé composé for the actions, the imparfait for descriptions and feelings, and object pronouns to avoid repeating names."},
      {"type": "example", "french": "À ce moment-là, je venais d'emménager dans mon nouvel appartement.", "translation": "At that time, I had just moved into my new flat."},
      {"type": "example", "french": "J'ai pris mon courage à deux mains et je suis allé(e) sonner chez mes voisins.", "translation": "I plucked up my courage and rang my neighbours' bell."},
      {"type": "example", "french": "La voisine m'a invité(e) à entrer et son mari m'a serré la main.", "translation": "The neighbour invited me in and her husband shook my hand."},
      {"type": "example", "french": "Ravis de vous connaître ! Vous ne le regretterez pas.", "translation": "Delighted to meet you! You won't regret it."},

      {"type": "section_title", "emoji": "🇧🇪", "title": "La Belgique : ce qu'on a vu en classe"},
      {"type": "french_tipbox", "title": "Faits et lieux", "frenchText": "environ 11 800 000 habitants\ntrois langues officielles : le français, le néerlandais, l'allemand (on parle allemand à Eupen)\nl'Atomium (Bruxelles) possède 9 boules\nManneken-Pis et Jeanneke-Pis (Bruxelles)\nLiège : les boulets sauce lapin, la gaufre de Liège, le Musée de la Vie wallonne, La Boverie\nGand : le waterzooi · Ostende : la mer du Nord\nla balle-pelote : un sport traditionnel wallon\nles Hottolfiades : un festival de montgolfières à Hotton\nle 21 juillet : la fête nationale (feu d'artifice)\nle 15 août à Outremeuse (Liège) : l'enterrement de Matî l'Ohê clôture la fête", "color": "yellow"},
      {"type": "french_tipbox", "title": "Mots belges", "frenchText": "septante, nonante → 70, 90\nà tantôt ! → see you later!\nune drache → a heavy shower\nun kot → a student room\nil fait cru → it's cold and damp\nsavoir (= pouvoir) : Tu sais me passer le sel ? → Can you pass me the salt?\ns'il vous plaît (= voilà) → here you are", "color": "blue"},

      {"type": "section_title", "emoji": "🎭", "title": "Le carnaval de Binche"},
      {"type": "text", "content": "The most famous Belgian carnival takes place in Binche for three days, until Mardi gras. Its symbols are the Gilles (about 1000). They wear a costume, sabots, bells (grelots), a wax mask, and a huge hat of ostrich feathers. In the morning they shake bundles of sticks (le ramon) to chase away winter, then in the procession they throw oranges, which bring luck and stand for abundance. More than 100,000 people come to watch. The carnival is on UNESCO's list of intangible cultural heritage."},
      {"type": "french_tipbox", "title": "Le carnaval", "frenchText": "se déguiser, un déguisement → to dress up, a costume\nun masque → a mask\nun cortège, un défilé → a procession, a parade\nun char → a float\nles confettis, la fanfare → confetti, the brass band\nMardi gras → Shrove Tuesday\nun jour férié → a public holiday\nles Gilles (Binche), les Blancs Moussis (Stavelot), les Ours (Andenne) → carnival characters\nd'autres carnavals : Malmedy, Venise, Rio, Nice, Cologne, Bâle, Dunkerque", "color": "purple"},

      {"type": "section_title", "emoji": "🎁", "title": "Les cadeaux et les fêtes dans le monde"},
      {"type": "table", "headers": ["Fête", "Où / quand", "Ce qu'on reçoit"], "rows": [
        ["la Saint-Nicolas", "Belgique, Pays-Bas · 6 décembre", "des jouets, des lettres en chocolat (la première lettre du prénom)"],
        ["Noël", "25 décembre (le réveillon le 24 au soir)", "les cadeaux du Père Noël"],
        ["Ded Moroz (« Grand-Père Gel »)", "Russie, Ukraine · la nuit du Nouvel An (la Saint-Sylvestre)", "des cadeaux ; il est le symbole de l'hiver"],
        ["la Befana", "Italie · 6 janvier", "du chocolat, ou du charbon pour les enfants pas sages"],
        ["Hanoukka (la fête des lumières)", "familles de tradition juive", "des cadeaux"],
        ["l'Aïd al-Fitr", "familles musulmanes · à la fin du Ramadan", "des cadeaux, de l'argent, des sucreries"]
      ]},
      {"type": "french_tipbox", "title": "Expressions avec « fête »", "frenchText": "faire la fête → to party\nêtre à la fête → to be very happy, doing very well\nÇa va être ta fête ! (ironique) → You're in big trouble!\nla fête nationale, la fête des Mères → national day, Mother's Day\nsouhaiter une bonne fête à qqn → to wish someone a happy name day", "color": "green"},

      {"type": "section_title", "emoji": "🍽️", "title": "À table : bonnes manières et expressions utiles"},
      {"type": "text", "content": "The class discussed what you should or shouldn't do as a guest. Be ready to compare Belgium with your country and give your opinion with il faut que, on doit, c'est poli de, c'est impoli de."},
      {"type": "french_tipbox", "title": "Le savoir-vivre", "frenchText": "apporter un petit cadeau, des fleurs, une boisson → to bring a small gift\narriver à l'heure / un peu en retard / à l'improviste → on time / a bit late / unannounced\nfinir son assiette → to finish your plate\nse servir dans le frigo → to help yourself from the fridge\naider à faire la vaisselle → to help with the dishes\nenlever ses chaussures → to take off your shoes\npartir avant le café → to leave before coffee\nles hôtes → the hosts", "color": "yellow"},
      {"type": "french_tipbox", "title": "Expressions utiles à table", "frenchText": "Bon appétit ! → Enjoy your meal!\nÀ votre santé ! / Santé ! → Cheers!\nTu peux me passer le sel, s'il te plaît ? → Can you pass me the salt, please?\nC'est délicieux ! Ça sent bon ! → It's delicious! It smells good!\nJe veux bien encore un peu. → I'd like a little more.\nNon merci, je n'ai plus faim. → No thank you, I'm full.\nJe peux vous aider ? → Can I help you?\nMerci pour ce bon repas ! → Thank you for this lovely meal!", "color": "blue"},

      {"type": "section_title", "emoji": "🧩", "title": "Clichés et stéréotypes"},
      {"type": "text", "content": "Give your opinion on clichés about the Belgians, the French or the people of your country. Say what people think, then say if you agree, with an example."},
      {"type": "example", "french": "On dit souvent que les Belges mangent des frites tous les jours.", "translation": "People often say that Belgians eat chips every day."},
      {"type": "example", "french": "Selon moi, c'est un cliché : je ne pense pas que tous les Belges soient comme ça.", "translation": "In my opinion it's a cliché: I don't think all Belgians are like that."},
      {"type": "example", "french": "Il y a peut-être un fond de vérité, mais il ne faut pas généraliser.", "translation": "There may be some truth in it, but you shouldn't generalise."},

      {"type": "section_title", "emoji": "🎤", "title": "Présenter une fête de ton pays (oral, 5-7 minutes)"},
      {"type": "text", "content": "The teacher's plan, in four steps. Use the subjonctif, pronouns and time conjunctions. Never read your notes: reading gets a failing mark."},
      {"type": "table", "headers": ["Étape", "Ce que tu dis"], "rows": [
        ["1. La fête : présentation générale", "Quand ? Où ? Qui ? Pourquoi ? « Je voudrais vous présenter… C'est une fête qui… Elle a lieu… »"],
        ["2. Le déroulement", "D'abord… Ensuite, après avoir… Dès que… Pendant que… Enfin…"],
        ["3. Si vous y participez, il faut que vous…", "« Si un jour vous participez à cette fête, il faut que vous goûtiez le plat traditionnel et que vous respectiez quelques règles. »"],
        ["4. Mon avis", "Pourquoi j'aime ? Pourquoi je n'aime pas ? « À mon avis… Bien que je sois loin de mon pays… »"]
      ]},
      {"type": "tipbox", "title": "How it is graded (out of 15)", "content": "Vocabulary (lexique) /5, grammar (morphosyntaxe) /5, pronunciation and fluency /5. Speak without your paper, clearly, with the chapter's grammar.", "color": "green"},

      {"type": "exercise", "title": "Vérifie-toi", "instruction": "Choose the right form.", "items": [
        {"question": "Il faut que tu ___ patient.", "options": ["es", "sois", "être"], "correct": 1, "explanation": "Il faut que → subjonctif: que tu sois."},
        {"question": "Je te conseille ___ regarder des séries belges.", "options": ["que", "de", "à"], "correct": 1, "explanation": "conseiller à qqn DE + infinitif."},
        {"question": "Ne ___ pas peur de faire des erreurs !", "options": ["as", "aie", "avoir"], "correct": 1, "explanation": "Impératif of avoir: aie, ayons, ayez."},
        {"question": "J'espère que tu ___ bientôt.", "options": ["viennes", "viendras", "venir"], "correct": 1, "explanation": "espérer que → indicative (here the future)."},
        {"question": "C'est important ___ oser parler.", "options": ["d'", "qu'", "à"], "correct": 0, "explanation": "General advice: c'est important DE + infinitif."}
      ]}
    ],
  ),
  LessonTopic(
    id: 'ue5_culture',
    title: 'Vie culturelle : livres, films, séries',
    subtitle: 'UE 5 · Books, films & series',
    icon: '📚',
    description: 'Give your opinion on a book, a film or a show, express feelings, agree or disagree, debrief a film, and talk about your TV and streaming habits.',
    content: [
      {"type": "section_title", "emoji": "🎯", "title": "What the exam asks in this chapter"},
      {"type": "text", "content": "In writing and speaking you must be able to: give your opinion on a cultural object (book, film, show, exhibition), express feelings about different situations (je suis étonné que, c'est bizarre que, je trouve intéressant que, c'est une bonne chose de), agree or disagree, say what kind of book you like, give your opinion on reading, debrief a film or a show, talk about your audiovisual habits and about the future of TV and streaming."},
      {"type": "tipbox", "title": "Grammar of this chapter", "content": "Subjonctif présent; subjonctif, indicatif or infinitif (and de + infinitif); adjectives to describe a cultural object; indefinite adjectives and pronouns; la mise en relief (at least understand it). Each one has its own page in Grammar.", "color": "purple"},

      {"type": "section_title", "emoji": "📚", "title": "Parler des livres"},
      {"type": "french_tipbox", "title": "Les genres", "frenchText": "un roman d'aventures, d'amour, historique → an adventure, love, historical novel\nun polar, un roman policier, un thriller → a crime novel\nla science-fiction, un roman d'anticipation → science fiction\nun roman fantastique, la fantasy, une dystopie → fantasy, dystopia\nune biographie, une autobiographie → a biography, an autobiography\nun essai, un livre de philosophie → an essay\nune BD (bande dessinée) → a comic\nune nouvelle → a short story\nun conte → a tale\nun journal intime → a diary\nles mémoires (m. pl.) → memoirs\nun poème, un poète / une poétesse, en vers ou en prose → a poem, in verse or prose", "color": "blue"},
      {"type": "french_tipbox", "title": "Le livre et la lecture", "frenchText": "un écrivain, un auteur / une autrice → a writer, an author\nun lecteur / une lectrice → a reader\nun bouquin (familier) → a book\nle titre, un chapitre, une partie → the title, a chapter, a part\nun personnage, le narrateur → a character, the narrator\nl'intrigue (f.), le début, le dénouement → the plot, the beginning, the ending\nla quatrième de couverture → the back cover\nune œuvre, un chef-d'œuvre → a work, a masterpiece\nun livre de poche, un livre numérique, une liseuse, un livre audio → paperback, e-book, e-reader, audiobook\nêtre un rat de bibliothèque → to be a bookworm\nmon livre de chevet → my bedside book\ndévorer un livre → to devour a book\nIl s'agit de… / Ça parle de… → It's about…", "color": "green"},
      {"type": "example", "french": "Ce que je préfère lire à la plage, c'est un polar.", "translation": "What I like reading most on the beach is a crime novel."},
      {"type": "example", "french": "Si je partais sur une île déserte, j'emporterais un roman d'aventures parce que…", "translation": "If I went to a desert island, I would take an adventure novel because…"},

      {"type": "section_title", "emoji": "🎬", "title": "Qualifier une œuvre"},
      {"type": "table", "headers": ["😀 Positif", "😕 Négatif"], "rows": [
        ["amusant, drôle, comique, hilarant", "ennuyeux, assommant, soporifique"],
        ["émouvant, touchant, bouleversant", "banal, sans intérêt, insipide"],
        ["intéressant, instructif, passionnant, captivant", "mauvais, médiocre, nul, quelconque"],
        ["plein de suspense, palpitant", "décevant (je m'attendais à mieux)"],
        ["original, audacieux", "idiot, bête, stupide"],
        ["poétique, romantique, onirique", "choquant, provocateur"],
        ["excellent, remarquable, admirable, formidable, merveilleux", "effrayant, angoissant, terrifiant"],
        ["optimiste, plein d'espoir, inspirant", "triste, sombre, déprimant, tragique"]
      ]},
      {"type": "french_tipbox", "title": "Pour parler d'un film", "frenchText": "le réalisateur, la mise en scène → the director, the directing\nle scénario, l'histoire (f.) → the script, the story\nles rebondissements (m.) → plot twists\nles acteurs, les comédiens → the actors\nles décors, les costumes, les éclairages → sets, costumes, lighting\nl'ambiance (f.), le message, le style → the atmosphere, the message, the style\nune pépite → a gem\nun navet → a really bad film", "color": "yellow"},

      {"type": "section_title", "emoji": "💬", "title": "Opinion, accord, désaccord"},
      {"type": "table", "headers": ["Donner son avis", "D'accord", "Pas d'accord", "± d'accord"], "rows": [
        ["Je pense que / Je trouve que", "Je suis d'accord.", "Je ne suis pas d'accord.", "Je suis plus ou moins d'accord."],
        ["Je considère que / J'estime que", "C'est vrai.", "C'est faux.", "Je suis en partie d'accord."],
        ["Pour moi, / Selon moi, / À mon avis,", "Je partage cet avis.", "Je ne partage pas cet avis.", "Je ne suis pas d'accord à 100 %."],
        ["J'ai l'impression que", "Je suis totalement d'accord !", "Je ne suis vraiment pas d'accord !", ""]
      ]},
      {"type": "french_tipbox", "title": "Justifier et donner un exemple", "frenchText": "parce que, car, vu que, étant donné que → because, since\nmais, cependant, pourtant → but, however\npar exemple, je vous donne un exemple, on peut prendre l'exemple de… → for example\nLes goûts et les couleurs, ça ne se discute pas. / Chacun ses goûts ! → To each their own!", "color": "blue"},
      {"type": "tipbox", "title": "Indicatif or subjonctif?", "content": "Je pense que / je trouve que / je suis sûr que → indicative. Je ne pense pas que / je doute que / croyez-vous que → subjonctif. Full rule in Grammar: Opinion : indicatif ou subjonctif ?", "color": "red"},

      {"type": "section_title", "emoji": "😮", "title": "Exprimer ses sentiments"},
      {"type": "table", "headers": ["Sentiment", "Expressions (+ que + subjonctif)"], "rows": [
        ["la joie", "être heureux, content, ravi, satisfait, enchanté ; se réjouir"],
        ["la surprise", "être surpris, étonné, stupéfait ; s'étonner ; c'est bizarre que"],
        ["le souhait", "vouloir, souhaiter, aimer (espérer → indicatif !)"],
        ["la tristesse", "être triste, déçu ; c'est dommage que"],
        ["la colère", "être furieux, indigné, irrité ; c'est scandaleux que"],
        ["la peur", "avoir peur, craindre"],
        ["le regret", "je suis désolé que, je regrette que"]
      ]},
      {"type": "example", "french": "Je suis étonné que le ministre ne connaisse pas ce film.", "translation": "I'm surprised the minister doesn't know this film."},
      {"type": "example", "french": "Je suis content de voir ces invités. (même sujet → de + infinitif)", "translation": "I'm happy to see these guests."},

      {"type": "section_title", "emoji": "🍿", "title": "Faire le débrief d'un film ou d'un spectacle"},
      {"type": "french_tipbox", "title": "Manières de dire", "frenchText": "Comment est-ce que tu as trouvé le film ? Qu'est-ce que tu en as pensé ?\nÇa t'a plu ? — Oui, ça m'a beaucoup plu ! = Ça m'a emballé(e) !\nQu'est-ce qui t'a plu dans ce spectacle ? — J'ai été ébloui(e) / subjugué(e) par…\nJe l'ai trouvé magnifique, superbe, splendide.\nL'intrigue est bien menée. La mise en scène est vraiment réussie.\nC'est parfait, c'est génial, c'est du grand art, c'est du beau travail !\nQuelle maîtrise ! Je ne m'en lasse pas.", "color": "green"},
      {"type": "french_tipbox", "title": "Quand on n'a pas aimé", "frenchText": "J'ai trouvé ça sans aucun intérêt.\nL'histoire est banale, le style n'est pas original.\nÇa traîne en longueur. Ça ne soutient pas l'intérêt.\nOn se doute toujours de ce qui va se passer.\nCe n'était pas génial, mais je n'ai pas détesté.\nJe me suis ennuyé(e) à mourir.", "color": "red"},
      {"type": "tipbox", "title": "Partitif with abstract words", "content": "C'est du grand art, c'est du beau travail, c'est de la belle musique. J'ai de l'amitié / de l'admiration pour lui. Il éprouve de la haine envers cet homme.", "color": "purple"},

      {"type": "section_title", "emoji": "📺", "title": "Les habitudes audiovisuelles"},
      {"type": "text", "content": "Article « Trois générations de téléspectateurs »: the grandparents are the biggest TV watchers (about 7h30 a day: game shows, series, debates, the TV news at 1 pm and 8 pm). The parents have several TVs or a big flat screen and watch sport, reports, documentaries and films on demand. Young people (15-24) spend more time on the internet than in front of the TV: YouTube, replay, tutorials, trailers; what matters is watching anywhere, anytime, on any device. Big live sports and political events still bring the whole family together."},
      {"type": "french_tipbox", "title": "Être téléspectateur", "frenchText": "le petit écran = la télé(vision) → TV\nune chaîne de télé → a TV channel\nle JT (journal télévisé) → the TV news\nun jeu télévisé, un feuilleton, un débat, un reportage, un documentaire → a game show, a soap, a debate, a report, a documentary\nla téléréalité → reality TV\nune soirée télé → an evening in front of the TV\nen direct, en replay, en streaming → live, on replay, streaming\nune plateforme, s'abonner à / être abonné(e) à → a platform, to subscribe to\nregarder en VO (version originale) / en version doublée → original version / dubbed\nles bandes-annonces, les publicités → trailers, ads\nun téléphage → someone who watches a lot of TV", "color": "blue"},
      {"type": "example", "french": "Je regarde le journal télévisé chaque soir et je suis abonné à plusieurs plateformes.", "translation": "I watch the TV news every evening and I subscribe to several platforms."},
      {"type": "example", "french": "Les jeunes regardent des vidéos n'importe où, n'importe quand et sur n'importe quel appareil.", "translation": "Young people watch videos anywhere, anytime and on any device."},

      {"type": "section_title", "emoji": "🏛️", "title": "Culture vue en classe"},
      {"type": "french_tipbox", "title": "À connaître", "frenchText": "La grotte de Lascaux : découverte en Dordogne en 1940 par des enfants qui suivaient un chien ; peintures du Paléolithique ; patrimoine mondial de l'UNESCO\nLe Petit Nicolas : de René Goscinny (texte) et Jean-Jacques Sempé (dessins) ; un petit garçon des années 1950, l'école, l'amitié, avec humour ; adapté au cinéma\nLuc Baba, « Nous serons heureux » : l'auteur est venu en classe\nYasmina Khadra, « Ce que le jour doit à la nuit » : l'Algérie des années 30 à 50\nMoussa Konaté, « La Malédiction du Lamantin » : un polar africain au Mali\nÉric-Emmanuel Schmitt, « Les Dix enfants que Madame Ming n'a jamais eus » : un conte en Chine\nle B3 : bibliothèques de la Province de Liège", "color": "yellow"},

      {"type": "section_title", "emoji": "🗣️", "title": "Questions for the oral discussion"},
      {"type": "text", "content": "Be ready to answer these with an opinion, a reason and an example: Is reading important in daily life? Does reading help you understand the world? Is reading more useful than watching videos? Is it better to read on paper or on a screen? Will e-books replace paper books? Do social networks reduce the time we spend reading? Are audiobooks a good alternative? Does reading in French really help you progress? Does reading help you write better? Will TV disappear because of streaming platforms?"},

      {"type": "exercise", "title": "Vérifie-toi", "instruction": "Choose the right form.", "items": [
        {"question": "Je ne pense pas que ce livre ___ intéressant.", "options": ["est", "soit", "être"], "correct": 1, "explanation": "Negative opinion → subjonctif."},
        {"question": "Je suis sûr que ce polar ___ vous plaire !", "options": ["va", "aille", "aller"], "correct": 0, "explanation": "Certainty (être sûr que) → indicative."},
        {"question": "Je suis content ___ voir ce film.", "options": ["que", "de", "à"], "correct": 1, "explanation": "Same subject → de + infinitif."},
        {"question": "___ semaine, une nouvelle série apparaît.", "options": ["Tous", "Chaque", "Plusieurs"], "correct": 1, "explanation": "chaque + singular noun."},
        {"question": "Ce qui est incroyable, ___ la luminosité de ces peintures.", "options": ["c'est", "ce sont", "qui est"], "correct": 0, "explanation": "Mise en relief: Ce qui…, c'est + singular noun."}
      ]}
    ],
  ),
  LessonTopic(
    id: 'ue5_terre',
    title: 'Je sauvegarde la Terre, notre maison commune',
    subtitle: 'UE 5 · Ecology and green gestures',
    icon: '🌍',
    description: 'From the class pages « Sauver l\'environnement »: give your opinion on ecology, talk about your green gestures with the gérondif, the ecology words, and the writing tasks of the chapter.',
    content: [
      {"type": "section_title", "emoji": "🎯", "title": "What the class asks in this chapter"},
      {"type": "text", "content": "Say if you agree or not with a sentence about ecology and explain why; talk about your small green gestures of every day; use the gérondif (and the participe présent); write an explanatory text for a greener way of life (at least 120 words, with an introduction, structure words and the gérondif); prepare a video capsule « Les bons gestes éco-conso »; write a letter to the Earth in 2080."},
      {"type": "tipbox", "title": "Grammar of this chapter", "content": "Opinion (indicatif or subjonctif), the gérondif and the participe présent. In the capsule the teacher also asks for the subjonctif when you can.", "color": "blue"},
      {"type": "french_tipbox", "title": "Expressions with « terre »", "frenchText": "avoir les pieds sur terre → to be realistic\nêtre terre à terre → to be very practical, down-to-earth\nremuer ciel et terre → to do everything possible", "color": "purple"},

      {"type": "section_title", "emoji": "💬", "title": "Pour introduire mon opinion"},
      {"type": "french_tipbox", "title": "The box of the class", "frenchText": "selon moi = pour moi = à mon avis\nje pense que + indicatif\nje trouve que + indicatif\nje ne pense pas que + subjonctif\nje doute que + subjonctif\nc'est bien / mal que + subjonctif", "color": "blue"},
      {"type": "text", "content": "In class: D'accord ou pas d'accord ? Explique. Read each sentence, say if you agree, then give a reason and an example."},
      {"type": "french_tipbox", "title": "D'accord ou pas d'accord ?", "frenchText": "Je suis triste que la Terre ne soit pas en bonne santé. → I'm sad the Earth is not healthy.\nJe m'en fiche que la Terre ne soit pas en bonne santé. → I don't care.\nL'écologie est un sujet qui m'intéresse / qui m'attriste. → interests me / makes me sad\nL'écologie, ça m'ennuie. → bores me\nL'écologie est un problème de riches. → a rich people's problem\nOn parle trop d'écologie aujourd'hui. → we talk too much about it\nManger local et de saison, c'est bon pour la planète. → eating local and seasonal food\nOn culpabilise trop le citoyen alors que ce sont les politiciens qui doivent agir ! → citizens are blamed too much\nLes énergies vertes ne pourront jamais satisfaire tous nos besoins. → green energy will never be enough\nJe suis opposé à la sortie du nucléaire. → against leaving nuclear power\nC'est impossible de devenir 100 % vert tout de suite. Il faut que chacun fasse un petit geste à la fois. → one small gesture at a time\nPetit à petit, l'oiseau fait son nid. → little by little (proverb)", "color": "green"},
      {"type": "example", "french": "Je ne suis pas d'accord : je ne pense pas que l'écologie soit un problème de riches. En mangeant moins de viande, on économise de l'argent.", "translation": "I disagree: I don't think ecology is a rich people's problem. By eating less meat, you save money."},
      {"type": "example", "french": "À mon avis, c'est bien que chacun fasse un petit geste. Petit à petit, l'oiseau fait son nid !", "translation": "In my opinion, it's good that everyone makes a small gesture. Little by little…"},

      {"type": "section_title", "emoji": "🗣️", "title": "Les mots pour parler de l'écologie"},
      {"type": "french_tipbox", "title": "From the class box", "frenchText": "contribuer à la sauvegarde de l'environnement, préserver la nature → protect the environment\nêtre pour le développement durable → sustainable development\néviter le gaspillage → avoid waste\nen utilisant des ampoules longue durée / économiques → long-life bulbs\nen ne laissant pas mon ordinateur en veille → not on standby\nen économisant le papier → saving paper\nen triant mes déchets pour le recyclage → sorting my waste\nen prenant une douche au lieu d'un bain → a shower instead of a bath\nfaire des économies d'énergie en me déplaçant à vélo ou à pied → save energy\npratiquer le covoiturage → car-sharing\nprivilégier les produits verts / bio, du commerce équitable, de saison, cultivés dans ma région → fair trade, seasonal, local\ndiminuer ma consommation de viande pour réduire mon empreinte écologique → ecological footprint\nLes gestes écologiques sont trop contraignants / ne sont pas suffisants. → too restrictive / not enough\nJe n'ai pas le réflexe de trier, de recycler. → it's not a habit\nLa pollution a été atténuée grâce au recyclage, à l'isolation des bâtiments. → reduced thanks to\nles véhicules hybrides → hybrid cars\nJ'ai été interpellé(e), marqué(e), choqué(e) par les catastrophes climatiques. → struck, shocked\nêtre pour / opposé(e) à la sortie du nucléaire → leaving nuclear power\ndes équipements moins énergivores → that use less energy\nles énergies renouvelables : éolienne, solaire, hydraulique → wind, solar, hydro", "color": "blue"},
      {"type": "french_tipbox", "title": "Words that look alike (exercise 2.3)", "frenchText": "la sauvegarde (not la garantie) de l'environnement\nla sobriété énergétique (not énergique)\nles énergies renouvelables (not transformables)\nla biodiversité (not la biologie)\nla prévention (not la défense) des nuisances sonores\nl'urbanisme (not l'installation)\nla rénovation (not le renouvellement) urbaine", "color": "red"},

      {"type": "section_title", "emoji": "♻️", "title": "Les petits gestes verts"},
      {"type": "french_tipbox", "title": "Moins de déchets (10 gestes efficaces et faciles)", "frenchText": "limiter les emballages → less packaging\nproduire du compost → make compost\nutiliser un Stop Pub → no advertising mail\nréparer ou donner ses appareils → repair or give away\nacheter en vrac → buy loose (no packaging)\npréférer les écorecharges → refills\nimprimer moins → print less\ndonner ses anciens vêtements → give old clothes\npréférer les cabas ou les sacs réutilisables → reusable bags\nstop au gaspillage alimentaire : acheter la juste quantité → no food waste", "color": "green"},
      {"type": "french_tipbox", "title": "Économiser l'énergie (écoconso)", "frenchText": "couper le chauffage la nuit et quand on s'absente → turn off the heating\nutiliser un pommeau de douche économique → water-saving shower head\néviter le sèche-linge → avoid the dryer\ncouper les appareils en veille → switch off standby\nbaisser le chauffage de 1 °C\nentretenir la chaudière → service the boiler\nprendre une douche de 5 minutes plutôt qu'un bain\nétanchéifier une porte → seal a door\nmettre un couvercle sur la casserole → put a lid on", "color": "yellow"},
      {"type": "french_tipbox", "title": "L'eau, et hors de chez soi", "frenchText": "couper l'eau en se savonnant → turn the water off while soaping\nutiliser un verre d'eau pour se rincer la bouche\nrécupérer l'eau de pluie pour arroser les plantes → collect rainwater\nrefuser les sacs en plastique jetables → disposable bags\nprendre une gourde → a water bottle\namener son contenant, son récipient → bring your own container\nemmener de vrais couverts en pique-nique\nutiliser un mug au travail\nrefuser la paille → the straw\nne rien jeter dans la nature ou en ville\nramasser quelques déchets → pick up litter", "color": "blue"},
      {"type": "french_tipbox", "title": "Manger sain et durable, s'habiller autrement", "frenchText": "manger moins de viande\nacheter moins d'alcool, de snacks et de sodas\néviter le gaspillage alimentaire\ncuisiner davantage de plats maison → home-made\nfaire un potager → a vegetable garden\npréférer les circuits courts → short supply chains\nchoisir des produits locaux et de saison\nacheter en vrac (ou moins emballé)\nprêter attention aux labels\nprivilégier la seconde main → second-hand\npréférer les petites entreprises\nvérifier la transparence de la marque\nattention au greenwashing !\nacheter moins mais mieux → buy less but better", "color": "purple"},
      {"type": "tipbox", "title": "Two remarks of the teacher", "content": "« Amen out barket » is Réunion Creole: in standard French say « Amène ton contenant » or « Amène ton récipient ». And say « Ne jetez rien dans la nature ou en ville » (not « Ne jetez rien nature ou ville »).", "color": "yellow"},

      {"type": "section_title", "emoji": "✍️", "title": "The writing tasks of the chapter"},
      {"type": "text", "content": "1.5: Write an explanatory text for a greener way of life. Give an introduction, use words that structure your text (d'abord, ensuite, de plus, enfin) and the gérondif. At least 120 words."},
      {"type": "text", "content": "Capsule « Les bons gestes éco-conso » (for an environmental association, ASBL): talk about good gestures, use the gérondif (and the subjonctif if you can), use the vocabulary and justify yourself. Subjects: reduce your household waste, reduce your electricity, save water, travel without polluting, find good information on global warming, eat well while respecting the planet, reduce plastic, dress ethically within your budget."},
      {"type": "example", "french": "Pour réduire ses déchets ménagers, il faut adopter plusieurs gestes. D'abord, c'est très important que chacun réduise sa consommation d'emballages en plastique en essayant d'utiliser des emballages en carton ou des contenants réutilisables. Ensuite, …", "translation": "The teacher's model start of a capsule."},
      {"type": "french_tipbox", "title": "Lettre à la Terre (en 2080)", "frenchText": "Ma chère Terre,\nJe suis ravi(e) de / que…\nJe sais que vous avez eu beaucoup de problèmes à cause des humains, mais j'espère que…\nJe voudrais…\nEnsuite, je dois vous dire que je suis très heureux (-euse) de / que…\nDe plus, je dois vous dire aussi que…\nJe pense que votre plus grand problème, c'est…\net je suis très triste que…\nBref, il est possible que… mais j'espère que…\nBien à vous,", "color": "green"},
      {"type": "tipbox", "title": "Watch the moods in the letter", "content": "je suis ravi que, je suis heureux que, je suis triste que, il est possible que + subjonctif. j'espère que, je pense que, je sais que + indicatif. Same person: je suis ravi de vous écrire.", "color": "red"},

      {"type": "exercise", "title": "Vérifie-toi", "instruction": "From exercises 2.2 and 2.3 of the class (the teacher's answers).", "items": [
        {"question": "À la maison, on utilise des ___, ça n'éclaire pas très bien, mais tant pis !", "options": ["ampoules économiques", "éoliennes", "déchets"], "correct": 0, "explanation": "des ampoules économiques / longue durée"},
        {"question": "J'ai horreur de jeter des choses qui peuvent encore servir : j'évite ___.", "options": ["le gaspillage", "le covoiturage", "le tri"], "correct": 0, "explanation": "éviter le gaspillage"},
        {"question": "Il ne prend plus sa voiture. Quelquefois, il pratique le ___ avec ses voisins.", "options": ["recyclage", "covoiturage", "compost"], "correct": 1, "explanation": "le covoiturage = car-sharing"},
        {"question": "Pour réduire mon ___, je procède au tri des déchets.", "options": ["empreinte écologique", "chauffage", "budget"], "correct": 0, "explanation": "réduire son empreinte écologique"},
        {"question": "Le plan Climat promeut la sobriété ___.", "options": ["énergique", "énergétique"], "correct": 1, "explanation": "énergétique = about energy; énergique = full of energy."},
        {"question": "Il cherche à développer les énergies ___.", "options": ["transformables", "renouvelables"], "correct": 1, "explanation": "les énergies renouvelables"},
        {"question": "Des actions concrètes en matière de ___ de l'environnement.", "options": ["garantie", "sauvegarde"], "correct": 1, "explanation": "la sauvegarde de l'environnement"}
      ]}
    ],
  ),
];

const ue5Grammar = <GrammarTopic>[
  GrammarTopic(
    id: 'conseils',
    title: 'Donner des conseils',
    subtitle: 'Advice: tu devrais, il faut que…',
    icon: '🗣️',
    description: 'All the ways to give advice, from the softest to the strongest',
    content: [
      {"type": "section_title", "emoji": "🗣️", "title": "From soft to strong"},
      {"type": "table", "headers": ["Structure", "Exemple"], "rows": [
        ["pouvoir au conditionnel + inf. (soft: one option)", "Tu pourrais prendre des cours de natation."],
        ["devoir au conditionnel + inf.", "Tu devrais prendre des cours de natation."],
        ["conseiller à qqn de + inf.", "Je te conseille de prendre des cours. Je lui conseille de…"],
        ["Il faut + infinitif (general)", "Il faut manger des fruits et légumes chaque jour."],
        ["C'est important de + infinitif (general)", "C'est important de respecter sa santé."],
        ["Il faut que + subjonctif (one person)", "Il faut que tu boives de l'eau chaque jour."],
        ["C'est important que + subjonctif", "C'est important que tu oses parler en français."],
        ["Impératif", "Prends des cours de natation !"],
        ["Si + présent → futur / impératif", "Si tu as le temps, inscris-toi à un club."]
      ]},
      {"type": "tipbox", "title": "General or specific?", "content": "Il faut + infinitif speaks to everybody. Il faut que + subjonctif speaks to one person in particular: Il faut faire les courses. / Il faut que tu fasses les courses.", "color": "yellow"},
      {"type": "section_title", "emoji": "❗", "title": "The imperative"},
      {"type": "table", "headers": ["Verbe", "tu", "nous", "vous"], "rows": [
        ["manger", "mange", "mangeons", "mangez"],
        ["dire", "dis", "disons", "dites"],
        ["faire", "fais", "faisons", "faites"],
        ["être", "sois", "soyons", "soyez"],
        ["avoir", "aie", "ayons", "ayez"],
        ["se mettre", "mets-toi", "mettons-nous", "mettez-vous"]
      ]},
      {"type": "tipbox", "title": "Watch out", "content": "Verbs in -er (and aller) lose the -s with tu: Écoute ! Va te coucher ! Negative imperative: Ne parle pas plus fort ! Ne t'énerve pas ! Ne te lève pas trop tôt ! Va-t'en ! = Pars !", "color": "red"}
    ],
  ),
  GrammarTopic(
    id: 'opinion_mode',
    title: 'Opinion : indicatif ou subjonctif ?',
    subtitle: 'Je pense que… / Je ne pense pas que…',
    icon: '⚖️',
    description: 'When an opinion, a feeling or a doubt takes the indicative, the subjunctive or the infinitive',
    content: [
      {"type": "section_title", "emoji": "⚠️", "title": "A « que » is not enough"},
      {"type": "text", "content": "Reported speech (Mon voisin dit que les travaux seront bientôt terminés) and verbs of observation, opinion or certainty in the positive take the indicative."},
      {"type": "table", "headers": ["+ INDICATIF (sure)", "+ SUBJONCTIF (not sure)"], "rows": [
        ["Je pense que / je crois que / je trouve que", "Je ne pense pas que / je ne crois pas que / je ne trouve pas que"],
        ["Je considère que / j'estime que", "Je ne considère pas que / je n'estime pas que"],
        ["Je suis sûr(e) / certain(e) / convaincu(e) que", "Je ne suis pas sûr(e) / pas convaincu(e) que"],
        ["Il me semble que / il est évident que", "Je doute que"],
        ["Il est vrai / certain que", "Ce n'est pas sûr que / ce n'est pas certain que"],
        ["Il est probable que (also subj.)", "Il est possible / peu probable / impossible que"],
        ["J'espère que", "Croyez-vous que… ? Pensez-vous que… ? (question with inversion)"]
      ]},
      {"type": "example", "french": "Je trouve que ce livre décrit très bien les émotions.", "translation": "I find that this book describes emotions very well."},
      {"type": "example", "french": "Je ne pense pas que le film soit à la hauteur du livre.", "translation": "I don't think the film lives up to the book."},
      {"type": "example", "french": "Croyez-vous vraiment qu'elle soit la mère de dix enfants ? / Est-ce que vous croyez qu'elle est… ?", "translation": "Do you really believe she is the mother of ten children?"},
      {"type": "tipbox", "title": "N.B.", "content": "After a negative opinion you will sometimes hear the indicative: it is not really wrong, it just shows more certainty (Je ne pense pas que Maxime viendra demain, il avait encore de la fièvre). In the exam, use the subjonctif.", "color": "yellow"},
      {"type": "section_title", "emoji": "😮", "title": "Feelings, wishes, possibility → subjonctif"},
      {"type": "example", "french": "Je suis surpris qu'ils soient si calmes.", "translation": "I'm surprised they are so calm."},
      {"type": "example", "french": "Il est peu probable qu'il connaisse le nom de ce fleuve.", "translation": "It's unlikely he knows the name of this river."},
      {"type": "example", "french": "C'est bizarre que les Belges mangent souvent des frites.", "translation": "It's strange that Belgians often eat chips."},
      {"type": "section_title", "emoji": "🔁", "title": "Same subject → infinitif"},
      {"type": "table", "headers": ["Two different subjects → que + subjonctif", "Same subject → (de +) infinitif"], "rows": [
        ["Je suis content qu'on doive lire ce livre.", "Je suis content de lire ce livre."],
        ["Elle voudrait que ses enfants lisent plus.", "Elle voudrait trouver des livres."],
        ["J'ai peur que le ministre soit déçu.", "J'ai peur de ne pas savoir quoi répondre."],
        ["Il est nécessaire que tu lises chaque jour.", "Il est nécessaire de lire chaque jour (everybody)."]
      ]},
      {"type": "tipbox", "title": "de or nothing?", "content": "With être + adjective, avoir peur, c'est + adjective: de + infinitif (je suis ravi de, j'ai peur de, c'est important de). With vouloir, aimer, préférer, espérer, il faut: no de (je voudrais rentrer, il faut partir).", "color": "purple"},
      {"type": "section_title", "emoji": "💬", "title": "À mon avis, selon moi, pour moi"},
      {"type": "text", "content": "These short opinion words are followed by a comma and a normal sentence in the indicative. There is no « que » after them, and they keep the indicative even in the negative."},
      {"type": "french_tipbox", "title": "Donner son avis", "frenchText": "À mon avis, … / Selon moi, … / Pour moi, … / D'après moi, … / Personnellement, … → in my opinion\nJe suis d'accord. / Je partage cet avis. → I agree\nJe ne suis pas d'accord. / Je ne partage pas cet avis. → I disagree\nJe suis plutôt d'accord. / Je suis en partie d'accord. → I partly agree\nD'un côté…, de l'autre… → on the one hand…, on the other…\nEn conclusion, … → to conclude", "color": "blue"},
      {"type": "mistake", "wrong": "À mon avis que c'est une bonne idée.", "right": "À mon avis, c'est une bonne idée.", "why": "No que after à mon avis."},
      {"type": "mistake", "wrong": "Selon moi, ce ne soit pas une bonne idée.", "right": "Selon moi, ce n'est pas une bonne idée.", "why": "selon moi keeps the indicative, even in the negative. Only « je ne pense pas que » takes the subjonctif."},
      {"type": "mistake", "wrong": "Je ne pense pas que c'est vrai.", "right": "Je ne pense pas que ce soit vrai.", "why": "Negative opinion verb → subjonctif."}
    ],
  ),
  GrammarTopic(
    id: 'pronoms_y_en',
    title: 'Les pronoms Y et EN',
    subtitle: "J'y vais, j'en ai deux",
    icon: '🎯',
    description: 'What y and en replace, where to put them, and en or les',
    content: [
      {"type": "section_title", "emoji": "📍", "title": "Y replaces…"},
      {"type": "table", "headers": ["Y remplace", "Exemple"], "rows": [
        ["a place where you are or go (à, dans, chez, sur, en…)", "Je suis au magasin. → J'y suis. On n'est pas allé à la pharmacie. → On n'y est pas allé."],
        ["à + a thing after a verb", "Elle pense à son avenir. → Elle y pense. Je m'intéresse à l'histoire. → Je m'y intéresse."],
        ["à + a thing after an adjective", "Je suis attaché à Liège. → J'y suis attaché."]
      ]},
      {"type": "section_title", "emoji": "📦", "title": "EN replaces…"},
      {"type": "table", "headers": ["EN remplace", "Exemple"], "rows": [
        ["a place you come from (de, du, des)", "Je reviens de la boulangerie. → J'en reviens. Tu viens du Maroc ? Oui, j'en viens."],
        ["de + a thing after a verb", "Elle se souvient de cet événement. → Elle s'en souvient. On m'en a déjà parlé."],
        ["de + a thing after an adjective", "Je suis content de votre travail. → J'en suis content."],
        ["a quantity that is not precise (du, de la, des)", "Tu as des enfants ? Oui, j'en ai. As-tu acheté de la farine ? Non, je n'en ai pas acheté."],
        ["a precise quantity: the number goes at the end", "J'ai acheté deux baguettes. → J'en ai acheté deux. Il y a beaucoup d'inscrits ? Non, il n'y en a pas beaucoup."]
      ]},
      {"type": "tipbox", "title": "People: lui / leur or à lui / de lui", "content": "Y and en are for things. For people use lui / leur (Elle téléphone à son amie → Elle lui téléphone) or keep the preposition with a stressed pronoun (Il s'occupe de son petit frère → Il s'occupe de lui).", "color": "red"},
      {"type": "section_title", "emoji": "📌", "title": "Place"},
      {"type": "text", "content": "Y and en go just before the verb they belong to: Je n'aime pas y aller. Ils en sont revenus tard. In the passé composé, before the auxiliary: J'y suis allé, je n'en ai jamais mangé. In the positive imperative, after the verb: Vas-y ! Prends-en trois ! Manges-en ! (the -s of -er verbs comes back before y and en)"},
      {"type": "section_title", "emoji": "⚖️", "title": "EN (a part) or LES (all)"},
      {"type": "example", "french": "Des romans d'Amélie Nothomb ? J'en ai lu deux. — Moi, je les ai tous lus.", "translation": "Amélie Nothomb novels? I've read two. — I've read them all."},
      {"type": "example", "french": "Il y en a dix, mais je ne peux pas les citer tous.", "translation": "There are ten of them, but I can't name them all."},
      {"type": "tipbox", "title": "EN → no agreement", "content": "With en, the past participle never agrees: Des gaufres, j'en ai fait hier. (not faites)", "color": "purple"},
      {"type": "tipbox", "title": "Speaking", "content": "In everyday speech « il y a » often becomes « y a »: Y a un problème. Y en a encore. Make the liaison: il y en a [il-y-an-na], il n'y en a plus.", "color": "yellow"}
    ],
  ),
  GrammarTopic(
    id: 'accord_pp',
    title: "L'accord du participe passé",
    subtitle: 'Elle est partie, je les ai vues',
    icon: '✅',
    description: 'When the past participle takes -e and -s: with être, with avoir and with reflexive verbs',
    content: [
      {"type": "section_title", "emoji": "1️⃣", "title": "With être → agree with the subject"},
      {"type": "example", "french": "Elle est partie. Les enfants sont rentrés.", "translation": "She left. The children came home."},
      {"type": "section_title", "emoji": "2️⃣", "title": "With avoir → agree with the COD only if it comes before"},
      {"type": "example", "french": "Les gaufres que j'ai mangées hier étaient excellentes. Mon voisin les avait faites lui-même.", "translation": "The waffles I ate yesterday were excellent. My neighbour had made them himself."},
      {"type": "example", "french": "Cette fête, je l'ai adorée. ↔ J'ai mangé toutes les gaufres. (COD after: no agreement)", "translation": "I loved this fête. ↔ I ate all the waffles."},
      {"type": "tipbox", "title": "A COD, not a COI!", "content": "Mes amis, je leur ai téléphoné. (téléphoner À qqn → COI → no agreement) Les gens à qui j'avais pensé… (penser À → no agreement). And with en: never agreement.", "color": "red"},
      {"type": "section_title", "emoji": "3️⃣", "title": "Reflexive verbs → the same rule as avoir"},
      {"type": "example", "french": "Elle s'est levée à 8 heures. (elle a levé qui ? elle-même = s' → COD before → agreement)", "translation": "She got up at 8."},
      {"type": "example", "french": "Ils se sont téléphoné pendant une heure. (téléphoner à → COI → no agreement)", "translation": "They phoned each other for an hour."},
      {"type": "tipbox", "title": "En résumé", "content": "être → always agree. avoir → look for the COD: before = agree, after = no agreement. Reflexive → apply the avoir rule.", "color": "green"},
      {"type": "exercise", "title": "Vérifie-toi", "instruction": "Choose the right participle.", "items": [
        {"question": "La nouvelle déléguée, vous l'avez ___ ?", "options": ["rencontré", "rencontrée"], "correct": 1, "explanation": "l' (= la déléguée) is a COD before avoir → agreement."},
        {"question": "Ils nous ont ___.", "options": ["répondu", "répondus"], "correct": 0, "explanation": "répondre À qqn → COI → no agreement."},
        {"question": "Les mots que j'ai ___ plusieurs fois…", "options": ["étudié", "étudiés"], "correct": 1, "explanation": "que = les mots, COD before → agreement."},
        {"question": "Elles se sont ___ tout de suite.", "options": ["reconnu", "reconnues"], "correct": 1, "explanation": "reconnaître qqn: se = COD before → agreement."}
      ]}
    ],
  ),
  GrammarTopic(
    id: 'conjonctions_temps',
    title: 'Les conjonctions de temps',
    subtitle: 'Quand, dès que, avant que…',
    icon: '⏳',
    description: 'Put two actions in time: indicative or subjunctive after each conjunction, avant de and après + infinitive',
    content: [
      {"type": "section_title", "emoji": "⏳", "title": "Which mood after which conjunction?"},
      {"type": "table", "headers": ["Conjonction", "Sens", "Exemple"], "rows": [
        ["il y a… que, cela fait… que, depuis que + indicatif", "the start of an action that is still going on", "Cela fait trois jours qu'il est là. Il vit seul depuis qu'il est arrivé."],
        ["quand, lorsque, au moment où, le jour où, pendant que + indicatif", "two actions at the same time", "Au moment où je suis arrivé, il pleuvait. Pendant que mon mari repassait, je cuisinais."],
        ["dès que, aussitôt que + indicatif", "one action immediately after the other", "Dès qu'il est rentré, il a téléphoné à ses amis."],
        ["après que + indicatif", "the action in the subordinate clause comes first", "On est partis après qu'il a parlé."],
        ["avant que + subjonctif", "the action in the subordinate clause comes later", "Il a parlé avant qu'on parte."],
        ["jusqu'à ce que + subjonctif", "an action lasts until another one starts", "Je voyagerai jusqu'à ce que je connaisse tous les pays."],
        ["en attendant que + subjonctif", "while waiting for", "On va boire un café en attendant que le prof soit là."]
      ]},
      {"type": "tipbox", "title": "après que", "content": "The rule is the indicative, but many people use the subjonctif after après que. In the exam, write the indicative: après qu'il est arrivé.", "color": "yellow"},
      {"type": "section_title", "emoji": "➡️", "title": "Same subject: avant de + infinitif, après + infinitif passé"},
      {"type": "example", "french": "J'ai pris un café avant de prendre le train.", "translation": "I had a coffee before taking the train."},
      {"type": "example", "french": "Après avoir pris un café, j'ai pris mon train. Après m'être assise dix minutes, je suis partie.", "translation": "After having a coffee, I took my train. After sitting for ten minutes, I left."},
      {"type": "tipbox", "title": "Infinitif passé", "content": "avoir or être + past participle: avoir mangé, avoir pris, être allé(e), s'être couché(e). With a noun: avant le train, après mon café, dès mon retour, depuis / pendant + duration (depuis six mois, pendant trois ans).", "color": "purple"},
      {"type": "exercise", "title": "Vérifie-toi", "instruction": "Choose the right form.", "items": [
        {"question": "Je voudrais te donner des conseils avant que tu ___.", "options": ["pars", "partes", "partir"], "correct": 1, "explanation": "avant que + subjonctif."},
        {"question": "Ils ont attendu le groupe ___ il sorte.", "options": ["aussitôt qu'", "jusqu'à ce qu'"], "correct": 1, "explanation": "sorte is subjonctif → jusqu'à ce que."},
        {"question": "___ les musiciens sont arrivés, les fans ont applaudi.", "options": ["Quand", "Pendant"], "correct": 0, "explanation": "Pendant needs a noun; with a verb: quand / pendant que."},
        {"question": "Il faut savoir nager avant ___ plonger.", "options": ["de", "que"], "correct": 0, "explanation": "Same subject → avant de + infinitif."}
      ]},
      {"type": "section_title", "emoji": "🔗", "title": "Other little words before « que »"},
      {"type": "text", "content": "The same idea: if the action is not real yet or may not happen (a goal, a condition, despite something), use the subjonctif. A real fact or a cause → indicative."},
      {"type": "table", "headers": ["+ subjonctif", "+ indicatif"], "rows": [
        ["pour que, afin que (goal)", "parce que, puisque, comme (cause)"],
        ["à moins que, à condition que (condition)", "alors que, tandis que (contrast)"],
        ["bien que (although), sans que, de peur que", "depuis que, pendant que, dès que, après que"]
      ]},
      {"type": "example", "french": "Je t'explique pour que tu comprennes. · Bien qu'il pleuve, on sort.", "translation": "I explain so that you understand. · Although it's raining, we go out."},
      {"type": "example", "french": "Je reste parce que je suis fatigué.", "translation": "I'm staying because I'm tired."},
      {"type": "mistake", "wrong": "bien que je suis loin", "right": "bien que je sois loin", "why": "bien que + subjonctif."},
      {"type": "mistake", "wrong": "pour que tu comprends", "right": "pour que tu comprennes", "why": "pour que + subjonctif."},
      {"type": "section_title", "emoji": "⏱️", "title": "Depuis, depuis que, pendant, pendant que"},
      {"type": "table", "headers": ["Mot", "Sens", "Exemple"], "rows": [
        ["depuis + durée / date", "since, and it is still true", "Il habite à Bruxelles depuis six mois."],
        ["depuis que + verbe", "since an event (start point)", "Depuis qu'il habite à Liège, il parle mieux français."],
        ["pendant + durée", "a closed period, finished", "Avant, il a habité à Namur pendant trois ans."],
        ["pendant que + verbe", "while (two actions at the same time)", "Pendant qu'il cherchait un emploi, il a rencontré Julie."]
      ]},
      {"type": "tipbox", "title": "The quick test", "content": "A duration or a date after it → depuis / pendant. A subject and a verb after it → depuis que / pendant que. « While it was happening » → pendant que; « since that moment » → depuis que.", "color": "purple"},
      {"type": "mistake", "wrong": "Depuis qu'il cherchait un nouvel emploi, il a rencontré Julie.", "right": "Pendant qu'il cherchait un nouvel emploi, il a rencontré Julie.", "why": "Something happened while another action was going on → pendant que."},
      {"type": "mistake", "wrong": "J'ai déménagé après avoir j'ai visité la ville.", "right": "J'ai déménagé après avoir visité la ville.", "why": "après avoir + past participle directly, no subject and no second verb."}
    ],
  ),
  GrammarTopic(
    id: 'indefinis',
    title: 'Les indéfinis',
    subtitle: 'Chaque, chacun, personne, tout, tous…',
    icon: '🔢',
    description: 'Indefinite adjectives and pronouns: imprecise quantity, totality or none',
    content: [
      {"type": "section_title", "emoji": "🔢", "title": "Adjective (with a noun) or pronoun (alone)"},
      {"type": "example", "french": "Je promène mon chien chaque jour. / Chacun peut écrire un texte.", "translation": "I walk my dog every day. / Everyone can write a text."},
      {"type": "table", "headers": ["Adjectif + nom", "Pronom (seul)", "Sens"], "rows": [
        ["aucun / aucune + nom sg.", "aucun / aucune", "none: Je n'ai aucun projet. Il n'y en a aucun."],
        ["chaque + nom sg.", "chacun / chacune", "each: Chaque lecteur a ses goûts. Chacun a un avis différent."],
        ["tout le / toute la / tous les / toutes les", "tout / tous [tus] / toutes", "all: Il connaît toutes les chansons. Elle les a tous."],
        ["quelques + nom pl.", "quelques-uns / quelques-unes", "a few: J'ai acheté quelques livres. Seuls quelques-uns sont absents."],
        ["plusieurs + nom pl.", "plusieurs", "several: Je suis abonné à plusieurs plateformes."],
        ["certains / certaines + nom pl.", "certains / certaines", "some: Certaines personnes sont sympathiques. Certains se sont ennuyés."],
        ["le / la / les même(s)", "le / la / les même(s)", "the same: J'ai le même pull. Je prends la même !"],
        ["un(e) autre, d'autres", "un(e) autre, d'autres", "another, others: Prends-en d'autres !"],
        ["différents, divers + nom pl.", "la plupart", "various / most: La plupart vont au bureau en métro."]
      ]},
      {"type": "tipbox", "title": "Remarks", "content": "tous les jours = chaque jour, but say « tous les deux jours » (not chaque deux jours). Aucun is never used with pas: Je ne connais aucun étudiant. Quelques is always plural (liaison: quelques‿étudiants). Aucun, plusieurs, certains, quelques-uns, d'autres often come with en: Des langues, ils en connaissent plusieurs.", "color": "yellow"},
      {"type": "section_title", "emoji": "🎲", "title": "N'importe… (any, no matter which)"},
      {"type": "text", "content": "n'importe qui, quoi, où, quand, comment, quel(le)(s) + noun, lequel / laquelle. It can be negative: Tu fais vraiment n'importe quoi ! (never with pourquoi)"},
      {"type": "example", "french": "Ils regardent des vidéos n'importe où, n'importe quand et sur n'importe quel appareil.", "translation": "They watch videos anywhere, anytime, on any device."},
      {"type": "section_title", "emoji": "🎙️", "title": "Pronunciation of tout / tous"},
      {"type": "text", "content": "tout = [tou], but [tout] before a vowel (tout‿être humain). toute(s) = [tout]. tous = [tou] before a noun (tous les vendredis) but [tous] when it is a pronoun (Tous veulent partir. Les grands artistes sont tous des provocateurs)."},
      {"type": "section_title", "emoji": "🙅", "title": "Personne, rien, aucun : the negative ones"},
      {"type": "table", "headers": ["Mot", "Sens", "Exemple"], "rows": [
        ["personne", "nobody (opposite: quelqu'un)", "Je ne connais personne. · Personne n'est venu."],
        ["rien", "nothing (opposite: quelque chose)", "Je n'ai rien compris. · Rien ne me plaît."],
        ["aucun / aucune", "not one (+ a singular noun, or alone with en)", "Je n'ai aucune idée. · Aucun étudiant n'est venu. · Je n'en ai lu aucun."],
        ["quelqu'un", "somebody", "Quelqu'un m'a appelé."],
        ["quelque chose", "something", "Tu as compris quelque chose ?"]
      ]},
      {"type": "tipbox", "title": "They replace « pas »", "content": "personne, rien and aucun already make the sentence negative: ne… personne, ne… rien, ne… aucun. Never add pas. At the start of a sentence: Personne ne…, Rien ne…, Aucun… ne…", "color": "red"},
      {"type": "tipbox", "title": "personne ≠ une personne", "content": "« une personne » is a noun (a person, feminine): Une personne est venue. « personne » alone means nobody: Personne n'est venu.", "color": "yellow"},
      {"type": "section_title", "emoji": "🧮", "title": "Tout, toute, tous, toutes"},
      {"type": "text", "content": "Choose it like an adjective: look at the noun after it. Masculine or feminine, singular or plural."},
      {"type": "table", "headers": ["Le nom après", "Mot", "Exemples"], "rows": [
        ["masculine singular", "tout", "tout le temps, tout le monde, tout le week-end"],
        ["feminine singular", "toute", "toute la journée, toute la nuit, toute ma famille"],
        ["masculine plural", "tous", "tous les jours, tous les ans, tous mes amis"],
        ["feminine plural", "toutes", "toutes les semaines, toutes les fêtes, toutes mes copines"],
        ["alone", "tout / tous / toutes", "Tout va bien. · Ils sont tous là. · Elles sont toutes venues."]
      ]},
      {"type": "tipbox", "title": "tout le monde", "content": "tout le monde = everybody: always singular, with a singular verb (Tout le monde est là). « tous les deux jours » = every other day (never « chaque deux jours »).", "color": "purple"},
      {"type": "section_title", "emoji": "⚧", "title": "Masculine or feminine?"},
      {"type": "text", "content": "chacun / aucun / certains / quelques-uns for a masculine noun; chacune / aucune / certaines / quelques-unes for a feminine noun. chaque, plusieurs, personne and rien never change."},
      {"type": "example", "french": "Mes amis ? Chacun a son avis. · Ces actrices ? Chacune a son style.", "translation": "My friends? Each one has their opinion. · These actresses? Each one has her style."},
      {"type": "mistake", "wrong": "Je ne connais pas personne.", "right": "Je ne connais personne.", "why": "personne replaces pas."},
      {"type": "mistake", "wrong": "Je n'ai pas aucune idée.", "right": "Je n'ai aucune idée.", "why": "aucun replaces pas."},
      {"type": "mistake", "wrong": "chaque jours", "right": "chaque jour", "why": "chaque + a singular noun."},
      {"type": "mistake", "wrong": "Chaque des étudiants…", "right": "Chacun des étudiants…", "why": "Alone (before de): chacun / chacune."},
      {"type": "mistake", "wrong": "Tous le monde est là.", "right": "Tout le monde est là.", "why": "le monde is masculine singular → tout."},
      {"type": "mistake", "wrong": "tout la journée / tout les jours", "right": "toute la journée / tous les jours", "why": "Agree tout with the noun."},
      {"type": "exercise", "title": "Vérifie-toi", "instruction": "Choose the right word.", "items": [
        {"question": "___ soir, je regarde le journal télévisé.", "options": ["Chaque", "Chacun", "Tous"], "correct": 0, "explanation": "chaque + a singular noun."},
        {"question": "Je ne connais ___ dans cette ville.", "options": ["pas personne", "personne", "aucun"], "correct": 1, "explanation": "ne… personne, without pas."},
        {"question": "Elle a travaillé ___ la journée.", "options": ["tout", "toute", "tous"], "correct": 1, "explanation": "la journée is feminine singular → toute."},
        {"question": "Ces chanteuses ? ___ a son style.", "options": ["Chacun", "Chacune", "Chaque"], "correct": 1, "explanation": "Alone, for a feminine noun → chacune."},
        {"question": "Je regarde des séries ___ les jours.", "options": ["tout", "tous", "toutes"], "correct": 1, "explanation": "les jours is masculine plural → tous."},
        {"question": "Je n'ai ___ compris.", "options": ["rien", "personne", "aucun"], "correct": 0, "explanation": "nothing → ne… rien."}
      ]},
      {"type": "section_title", "emoji": "🔊", "title": "Tous : [tou] or [tous] ? (class exercise 8.12)"},
      {"type": "text", "content": "Ask one question: is « tous » next to a noun (les employés, les candidats)? Then it is an adjective and the s is silent [tou]. Does it stand for people already named (all of them)? Then it is a pronoun and you say the s [tous]."},
      {"type": "table", "headers": ["Phrase", "s ?", "Pourquoi"], "rows": [
        ["Tous les employés sont présents aujourd'hui.", "silent [tou]", "tous + les employés (a noun)"],
        ["Le directeur les a tous prévenus.", "said [tous]", "tous = all of them (pronoun)"],
        ["Il a rencontré tous les candidats.", "silent [tou]", "tous + les candidats (a noun)"],
        ["Les grands artistes sont tous des provocateurs.", "said [tous]", "tous = all of them, after the verb"],
        ["Ces penseurs sont tous mal connus.", "said [tous]", "tous = all of them, after the verb"],
        ["Pourquoi ne pas tous les augmenter ?", "said [tous]", "Trap: « les » is a pronoun here (augmenter les employés), not before a noun. tous = all of them."]
      ]},
      {"type": "tipbox", "title": "From the fiche outil", "content": "toutes = [tout], but before a vowel you can make the liaison with a z sound: Elles seront toutes‿au travail. Tout / toute / tous / toutes are followed by an article, a possessive or a demonstrative: tout le match, toute une journée, toutes leurs affaires, tous ces fichiers. And tous / toutes can come after a COD pronoun: On ne les a pas tous vus [tous].", "color": "purple"},
      {"type": "tipbox", "title": "The trap of sentence f", "content": "« tous les » is not always « tous + noun ». In « tous les augmenter », « les » is an object pronoun before a verb: tous is a pronoun → [tous].", "color": "red"},
      {"type": "exercise", "title": "Exercise 8.8 of the class", "instruction": "Complete with chaque, certains, plusieurs, quelques, tous, aucun, différentes… (the teacher's sheet; check your own answers on the paper).", "items": [
        {"question": "___ soir, je regarde un épisode de ma série préférée.", "options": ["Chaque", "Tous", "Chacun"], "correct": 0, "explanation": "chaque + a singular noun (soir)."},
        {"question": "Cet auteur a écrit ___ romans policiers, mais il a surtout écrit des romans d'amour.", "options": ["quelques", "chaque", "aucun"], "correct": 0, "explanation": "a few (plural): quelques (or plusieurs)."},
        {"question": "___ élèves de la classe préfèrent lire des bandes dessinées. Aucun n'aime les romans !", "options": ["Tous les", "Toutes les", "Chaque"], "correct": 0, "explanation": "les élèves, masculine plural → tous les."},
        {"question": "Je regarde la télévision presque ___ les jours.", "options": ["tout", "tous", "toutes"], "correct": 1, "explanation": "les jours, masculine plural → tous."},
        {"question": "___ émission ne m'intéresse ce soir.", "options": ["Aucun", "Aucune", "Chaque"], "correct": 1, "explanation": "une émission is feminine → aucune (with ne, no pas)."},
        {"question": "Elle propose ___ catégories de films et de séries. On trouve facilement ce qu'on veut.", "options": ["différentes", "différents", "chaque"], "correct": 0, "explanation": "une catégorie is feminine → différentes (or plusieurs, diverses)."},
        {"question": "___ lecteur a ses goûts en matière de littérature.", "options": ["Chaque", "Chacun", "Tous"], "correct": 0, "explanation": "With a noun (lecteur) → chaque. Alone it would be chacun."},
        {"question": "Je ne connais ___ livre meilleur que celui-ci !", "options": ["aucun", "aucune", "pas aucun"], "correct": 0, "explanation": "un livre, masculine → aucun; ne… aucun, no pas."},
        {"question": "___ les membres de ma famille regardent des programmes différents.", "options": ["Tous", "Tout", "Chaque"], "correct": 0, "explanation": "les membres, masculine plural → tous."},
        {"question": "___ semaine, une nouvelle série apparaît sur les plateformes de streaming.", "options": ["Chaque", "Toute", "Tous"], "correct": 0, "explanation": "chaque semaine (= toutes les semaines)."}
      ]},
      {"type": "exercise", "title": "Exercise 8.11 of the class", "instruction": "Complete with tout, toute, tous or toutes.", "items": [
        {"question": "C'était mon anniversaire et, comme ___ les ans, je suis allée à la campagne.", "options": ["tout", "tous", "toutes"], "correct": 1, "explanation": "les ans, masculine plural → tous."},
        {"question": "… avec ___ mes copines…", "options": ["tous", "toutes", "toute"], "correct": 1, "explanation": "mes copines, feminine plural → toutes."},
        {"question": "… et ___ ma famille…", "options": ["tout", "toute", "toutes"], "correct": 1, "explanation": "ma famille, feminine singular → toute."},
        {"question": "… pour passer ___ le week-end.", "options": ["tout", "tous", "toute"], "correct": 0, "explanation": "le week-end, masculine singular → tout."},
        {"question": "Nous avons fait des jeux de société ___ la nuit.", "options": ["tout", "toute", "toutes"], "correct": 1, "explanation": "la nuit, feminine singular → toute."},
        {"question": "Ma mère a préparé le petit-déjeuner pour ___ le monde.", "options": ["tout", "tous", "toute"], "correct": 0, "explanation": "tout le monde, always."},
        {"question": "… avec ___ les produits qu'elle avait achetés au marché.", "options": ["tout", "tous", "toutes"], "correct": 1, "explanation": "les produits, masculine plural → tous."},
        {"question": "Elle y connaît ___ les commerçants !", "options": ["tous", "toutes", "tout"], "correct": 0, "explanation": "les commerçants, masculine plural → tous."},
        {"question": "Une fois que ___ la maison était rangée, nous sommes partis.", "options": ["tout", "toute", "toutes"], "correct": 1, "explanation": "la maison, feminine singular → toute."}
      ]},
      {"type": "exercise", "title": "Exercise 8.12: prononçons !", "instruction": "Is the s of « tous » said or not?", "items": [
        {"question": "Tous les employés sont présents aujourd'hui.", "options": ["se prononce", "ne se prononce pas"], "correct": 1, "explanation": "tous + a noun → [tou]."},
        {"question": "Le directeur les a tous prévenus de l'heure de la réunion.", "options": ["se prononce", "ne se prononce pas"], "correct": 0, "explanation": "pronoun (all of them) → [tous]."},
        {"question": "Il a rencontré tous les candidats.", "options": ["se prononce", "ne se prononce pas"], "correct": 1, "explanation": "tous + a noun → [tou]."},
        {"question": "Selon lui, les grands artistes sont tous des provocateurs.", "options": ["se prononce", "ne se prononce pas"], "correct": 0, "explanation": "pronoun → [tous]."},
        {"question": "Ces penseurs sont pour le moment tous mal connus du grand public.", "options": ["se prononce", "ne se prononce pas"], "correct": 0, "explanation": "pronoun → [tous]."},
        {"question": "Pourquoi ne pas tous les augmenter ?", "options": ["se prononce", "ne se prononce pas"], "correct": 0, "explanation": "Trap: les is a pronoun before the verb, so tous = all of them → [tous]."}
      ]}
    ],
  ),
  GrammarTopic(
    id: 'mise_en_relief',
    title: 'La mise en relief',
    subtitle: 'Ce qui me plaît, c\'est…',
    icon: '🔦',
    description: 'Stress one part of the sentence with ce qui, ce que, ce dont… c\'est',
    content: [
      {"type": "section_title", "emoji": "🔦", "title": "Insist on one part of the sentence"},
      {"type": "text", "content": "La mise en relief is very common when speaking. Ce = la chose. Choose qui, que or dont as with relative pronouns."},
      {"type": "table", "headers": ["Structure", "Quand ?", "Exemple"], "rows": [
        ["Ce qui + verbe…, c'est…", "ce is the subject of the verb", "Ce qui est incroyable, c'est la luminosité de ces peintures !"],
        ["Ce que + sujet + verbe…, c'est…", "ce is the object of the verb", "Ce que les gamins ont découvert, c'est un véritable trésor !"],
        ["Ce dont + sujet + verbe…, c'est…", "verbs with de (avoir besoin de, parler de)", "Ce dont j'ai besoin, c'est d'un café !"],
        ["…, ce sont + nom pluriel", "a plural noun at the end", "Ce qui est incroyable, ce sont les dessins !"],
        ["…, c'est que + phrase", "a whole sentence at the end", "Ce qui est incroyable, c'est que des enfants découvrent ça !"]
      ]},
      {"type": "example", "french": "Ce que je préfère lire à la plage, c'est un polar.", "translation": "What I like reading most on the beach is a crime novel."},
      {"type": "example", "french": "Ce qui me plaît dans le train, c'est un roman de gare.", "translation": "What I like on the train is a light paperback novel."},
      {"type": "tipbox", "title": "Also", "content": "C'est… qui / c'est… que: C'est Marcel qui a découvert la grotte. C'est en 1940 que la grotte a été découverte.", "color": "purple"}
    ],
  ),
  GrammarTopic(
    id: 'gerondif',
    title: 'Le gérondif et le participe présent',
    subtitle: 'En triant, en sortant… · étant, ayant',
    icon: '🚶',
    description: 'From the class page: the participe présent (provenant, étant) and the gérondif (en + participe présent): time, way, cause, condition',
    content: [
      {"type": "section_title", "emoji": "🏗️", "title": "Le participe présent : formation"},
      {"type": "text", "content": "Take the nous form of the present, drop -ons and add -ant: provenir → nous provenons → provenant; faire → nous faisons → faisant; trier → nous trions → triant."},
      {"type": "tipbox", "title": "Attention !", "content": "Three irregular ones: avoir → ayant, être → étant, savoir → sachant.", "color": "red"},
      {"type": "section_title", "emoji": "🧩", "title": "Le participe présent : emplois"},
      {"type": "text", "content": "It never changes (invariable). It is used mostly in writing."},
      {"type": "table", "headers": ["Emploi", "Exemple"], "rows": [
        ["it replaces qui + verb", "Nous aidons les personnes disposant de peu de ressources. (= qui disposent)"],
        ["it replaces qui + verb", "J'ai acheté un meuble venant du marché de la seconde main. (= qui venait)"],
        ["cause", "Madame Lemoine étant très âgée, elle a besoin d'une aide à domicile. (= parce qu'elle est très âgée)"],
        ["time", "Se promenant dans la rue, la jeune femme a été témoin de l'accident. (= pendant qu'elle se promenait)"]
      ]},
      {"type": "tipbox", "title": "Another subject is possible", "content": "With the participe présent, the subject can be different from the main verb's: Les dons étant insuffisants, l'association fait de la publicité.", "color": "blue"},
      {"type": "section_title", "emoji": "🚶", "title": "Le gérondif : en + participe présent"},
      {"type": "table", "headers": ["Valeur", "Exemple"], "rows": [
        ["two actions at the same time", "Il travaille en chantant. · Il éteint la lumière en sortant de la pièce."],
        ["the way or the means", "Je respecte la nature en consommant des fruits et des légumes de saison. · L'association Cap48 s'est fait connaître en passant à la télévision."],
        ["the cause", "Le médecin a pu sauver l'enfant en intervenant rapidement. (= parce qu'il est intervenu rapidement)"],
        ["the condition", "En étant plus écoresponsable, on sauverait plus de vies ! (= si on était plus écoresponsable)"]
      ]},
      {"type": "tipbox", "title": "Attention ! Same subject", "content": "The gérondif is only possible when the two actions have the same subject: J'éteins la lumière en sortant (I switch off, I go out).", "color": "red"},
      {"type": "tipbox", "title": "tout en…", "content": "For two actions at the same time, you often add « tout » before the gérondif: Participez ! Vous nous aiderez tout en vous faisant plaisir ! · J'ai accepté tout en sachant que ça serait difficile.", "color": "purple"},
      {"type": "example", "french": "Je me douche en écoutant la radio. · Mes amis et moi regardons toujours le foot en mangeant une pizza.", "translation": "Things you often do at the same time (exercise 1.2 of the class)."},
      {"type": "mistake", "wrong": "en faisons", "right": "en faisant", "why": "Drop -ons, add -ant."},
      {"type": "mistake", "wrong": "en avant / en êtant", "right": "en ayant / en étant", "why": "avoir → ayant, être → étant."},
      {"type": "mistake", "wrong": "En sortant, la lumière s'est éteinte.", "right": "En sortant, j'ai éteint la lumière.", "why": "The gérondif needs the same subject as the main verb."},
      {"type": "exercise", "title": "Vérifie-toi", "instruction": "From the class interview (1.1): put the verb in the gérondif or the participe présent.", "items": [
        {"question": "(réfléchir) ___ à ce sujet, je me dis que nous n'y faisons pas assez attention.", "options": ["En réfléchissant", "En réfléchir", "En réfléchissons"], "correct": 0, "explanation": "nous réfléchissons → réfléchissant."},
        {"question": "(savoir) ___ que le futur de la Terre intéresse tout le monde, on doit s'adresser à tous les âges.", "options": ["En savant", "En sachant", "En savoir"], "correct": 1, "explanation": "savoir → sachant."},
        {"question": "Et (avoir) ___ un discours positif, on sera mieux reçus.", "options": ["en ayant", "en avant", "en avons"], "correct": 0, "explanation": "avoir → ayant."},
        {"question": "Justement (être) ___ jeunes, ils sont ouverts aux changements.", "options": ["en étant", "en êtant", "en sont"], "correct": 0, "explanation": "être → étant."},
        {"question": "(commencer) ___ à l'école, nous pouvons favoriser la conscience écologique des jeunes.", "options": ["En commençant", "En commencant", "En commencer"], "correct": 0, "explanation": "nous commençons → commençant (keep the ç)."},
        {"question": "Nous aidons les personnes ___ de peu de ressources.", "options": ["disposant", "disposantes", "en disposant"], "correct": 0, "explanation": "Participe présent = qui disposent; it never changes."}
      ]}
    ],
  ),
];
