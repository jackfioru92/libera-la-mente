import '../models/models.dart';

/// Catalogo delle pillole, ognuna in italiano e inglese.
///
/// Tre famiglie:
///  - [TipoPillola.originale]: testi scritti per l'app.
///  - [TipoPillola.classico]: citazioni da opere di pubblico dominio (Stoici,
///    Tao Te Ching, Dhammapada, Pascal), nella nostra resa.
///  - [TipoPillola.ispirata]: idee-chiave di libri moderni (Libera la mente,
///    Flow, Il potere di adesso, ...) riscritte in parole nostre e attribuite
///    alla fonte. Non sono citazioni letterali: i testi originali sono
///    protetti da copyright.
const List<Pillola> pillole = [
  // ---------------------------------------------------------------- originali
  Pillola(
    id: 'o01',
    tema: 'respiro',
    testo: LText(
      'Non devi risolvere tutto adesso. Adesso devi solo respirare.',
      'You don\'t have to solve everything now. Right now you only have to breathe.',
      more: {'es': 'No tienes que resolverlo todo ahora. Ahora solo tienes que respirar.', 'pt': 'Você não precisa resolver tudo agora. Agora você só precisa respirar.', 'fr': 'Vous n\'avez pas à tout résoudre maintenant. Maintenant, vous n\'avez qu\'à respirer.'},
    ),
  ),
  Pillola(
    id: 'o02',
    tema: 'pensieri',
    testo: LText(
      'I pensieri sono nuvole: passano anche se non fai niente.',
      'Thoughts are clouds: they pass even if you do nothing.',
      more: {'es': 'Los pensamientos son nubes: pasan aunque no hagas nada.', 'pt': 'Os pensamentos são nuvens: passam mesmo que você não faça nada.', 'fr': 'Les pensées sont des nuages : elles passent même si vous ne faites rien.'},
    ),
  ),
  Pillola(
    id: 'o03',
    tema: 'lentezza',
    testo: LText(
      'Rallenta. Il mondo aspetta più di quanto credi.',
      'Slow down. The world waits longer than you think.',
      more: {'es': 'Ve más despacio. El mundo espera más de lo que crees.', 'pt': 'Vá mais devagar. O mundo espera mais do que você imagina.', 'fr': 'Ralentissez. Le monde attend plus longtemps que vous ne croyez.'},
    ),
  ),
  Pillola(
    id: 'o04',
    tema: 'presente',
    testo: LText(
      'Sei già arrivato: sei qui, in questo momento. Non serve altro.',
      'You have already arrived: you are here, in this moment. Nothing else is needed.',
      more: {'es': 'Ya has llegado: estás aquí, en este momento. No hace falta nada más.', 'pt': 'Você já chegou: está aqui, neste momento. Não é preciso mais nada.', 'fr': 'Vous êtes déjà arrivé : vous êtes ici, en cet instant. Rien d\'autre n\'est nécessaire.'},
    ),
  ),
  Pillola(
    id: 'o05',
    tema: 'respiro',
    testo: LText(
      'Un respiro lento dice al corpo che è al sicuro.',
      'A slow breath tells the body it is safe.',
      more: {'es': 'Una respiración lenta le dice al cuerpo que está a salvo.', 'pt': 'Uma respiração lenta avisa o corpo de que ele está seguro.', 'fr': 'Un souffle lent dit au corps qu\'il est en sécurité.'},
    ),
  ),
  Pillola(
    id: 'o06',
    tema: 'pensieri',
    testo: LText(
      'Non sei i tuoi pensieri. Sei chi li osserva.',
      'You are not your thoughts. You are the one watching them.',
      more: {'es': 'No eres tus pensamientos. Eres quien los observa.', 'pt': 'Você não é os seus pensamentos. Você é quem os observa.', 'fr': 'Vous n\'êtes pas vos pensées. Vous êtes celui qui les observe.'},
    ),
  ),
  Pillola(
    id: 'o07',
    tema: 'lentezza',
    testo: LText(
      'Una cosa alla volta. Poi un\'altra. È così che si fa tutto.',
      'One thing at a time. Then another. That is how everything gets done.',
      more: {'es': 'Una cosa a la vez. Luego otra. Así se hace todo.', 'pt': 'Uma coisa de cada vez. Depois outra. É assim que tudo se faz.', 'fr': 'Une chose à la fois. Puis une autre. C\'est ainsi que tout se fait.'},
    ),
  ),
  Pillola(
    id: 'o08',
    tema: 'gentilezza',
    testo: LText(
      'Parla a te stesso come parleresti a un amico stanco.',
      'Talk to yourself the way you would talk to a tired friend.',
      more: {'es': 'Háblate como le hablarías a un amigo cansado.', 'pt': 'Fale com você mesmo como falaria com um amigo cansado.', 'fr': 'Parlez-vous comme vous parleriez à un ami fatigué.'},
    ),
  ),
  Pillola(
    id: 'o09',
    tema: 'presente',
    testo: LText(
      'La calma non è assenza di rumore: è spazio intorno al rumore.',
      'Calm is not the absence of noise: it is space around the noise.',
      more: {'es': 'La calma no es ausencia de ruido: es espacio alrededor del ruido.', 'pt': 'A calma não é ausência de ruído: é espaço em volta do ruído.', 'fr': 'Le calme n\'est pas l\'absence de bruit : c\'est l\'espace autour du bruit.'},
    ),
  ),
  Pillola(
    id: 'o10',
    tema: 'corpo',
    testo: LText(
      'Sciogli le spalle. Apri la mascella. Il corpo ascolta prima della mente.',
      'Drop your shoulders. Unclench your jaw. The body listens before the mind does.',
      more: {'es': 'Suelta los hombros. Abre la mandíbula. El cuerpo escucha antes que la mente.', 'pt': 'Solte os ombros. Afrouxe o maxilar. O corpo escuta antes da mente.', 'fr': 'Relâchez les épaules. Desserrez la mâchoire. Le corps écoute avant l\'esprit.'},
    ),
  ),
  Pillola(
    id: 'o11',
    tema: 'pensieri',
    testo: LText(
      'Non tutto ciò che senti è urgente. Quasi niente lo è.',
      'Not everything you feel is urgent. Almost nothing is.',
      more: {'es': 'No todo lo que sientes es urgente. Casi nada lo es.', 'pt': 'Nem tudo o que você sente é urgente. Quase nada é.', 'fr': 'Tout ce que vous ressentez n\'est pas urgent. Presque rien ne l\'est.'},
    ),
  ),
  Pillola(
    id: 'o12',
    tema: 'respiro',
    testo: LText(
      'Quattro dentro, quattro fermo, quattro fuori, quattro fermo. Il resto può aspettare.',
      'Four in, four hold, four out, four hold. The rest can wait.',
      more: {'es': 'Cuatro dentro, cuatro quieto, cuatro fuera, cuatro quieto. Lo demás puede esperar.', 'pt': 'Quatro para dentro, quatro parado, quatro para fora, quatro parado. O resto pode esperar.', 'fr': 'Quatre pour inspirer, quatre pour retenir, quatre pour expirer, quatre pour retenir. Le reste peut attendre.'},
    ),
  ),
  Pillola(
    id: 'o13',
    tema: 'gentilezza',
    testo: LText(
      'Ciò che ti pesa non deve essere portato tutto insieme.',
      'What weighs on you does not have to be carried all at once.',
      more: {'es': 'Lo que te pesa no hace falta cargarlo todo de golpe.', 'pt': 'O que pesa em você não precisa ser carregado tudo de uma vez.', 'fr': 'Ce qui vous pèse n\'a pas à être porté d\'un seul coup.'},
    ),
  ),
  Pillola(
    id: 'o14',
    tema: 'presente',
    testo: LText(
      'Guarda una cosa nella stanza per dieci secondi. Solo quella.',
      'Look at one thing in the room for ten seconds. Only that.',
      more: {'es': 'Mira una cosa de la habitación durante diez segundos. Solo esa.', 'pt': 'Olhe uma coisa no cômodo por dez segundos. Só ela.', 'fr': 'Regardez une chose dans la pièce pendant dix secondes. Rien qu\'elle.'},
    ),
  ),
  Pillola(
    id: 'o15',
    tema: 'corpo',
    testo: LText(
      'Metti i piedi a terra. Senti il pavimento. Sei sostenuto.',
      'Put your feet on the ground. Feel the floor. You are held.',
      more: {'es': 'Apoya los pies en el suelo. Siente el suelo. Estás sostenido.', 'pt': 'Apoie os pés no chão. Sinta o piso. Você está sustentado.', 'fr': 'Posez les pieds au sol. Sentez le plancher. Vous êtes soutenu.'},
    ),
  ),
  Pillola(
    id: 'o16',
    tema: 'pensieri',
    testo: LText(
      'L\'ansia racconta storie. Non sei obbligato a leggerle fino in fondo.',
      'Anxiety tells stories. You are not obliged to read them to the end.',
      more: {'es': 'La ansiedad cuenta historias. No estás obligado a leerlas hasta el final.', 'pt': 'A ansiedade conta histórias. Você não é obrigado a lê-las até o fim.', 'fr': 'L\'anxiété raconte des histoires. Vous n\'êtes pas obligé de les lire jusqu\'au bout.'},
    ),
  ),
  Pillola(
    id: 'o17',
    tema: 'sonno',
    testo: LText(
      'Riposare non è perdere tempo. È il tempo che ti restituisce.',
      'Resting is not wasting time. It is time giving you back.',
      more: {'es': 'Descansar no es perder el tiempo. Es el tiempo que te devuelve.', 'pt': 'Descansar não é perder tempo. É o tempo que volta para você.', 'fr': 'Se reposer n\'est pas perdre du temps. C\'est le temps qui vous est rendu.'},
    ),
  ),
  Pillola(
    id: 'o18',
    tema: 'respiro',
    testo: LText(
      'Espira più a lungo di quanto inspiri: è il freno naturale del corpo.',
      'Breathe out longer than you breathe in: it is the body\'s natural brake.',
      more: {'es': 'Espira más tiempo del que inspiras: es el freno natural del cuerpo.', 'pt': 'Expire por mais tempo do que inspira: é o freio natural do corpo.', 'fr': 'Expirez plus longtemps que vous n\'inspirez : c\'est le frein naturel du corps.'},
    ),
  ),
  Pillola(
    id: 'o19',
    tema: 'sonno',
    testo: LText(
      'La notte è fatta per lasciare andare, non per risolvere.',
      'Night is for letting go, not for solving.',
      more: {'es': 'La noche está hecha para soltar, no para resolver.', 'pt': 'A noite é feita para soltar, não para resolver.', 'fr': 'La nuit est faite pour lâcher prise, pas pour résoudre.'},
    ),
  ),
  Pillola(
    id: 'o20',
    tema: 'gentilezza',
    testo: LText(
      'Se oggi hai solo respirato, hai fatto abbastanza.',
      'If all you did today was breathe, you did enough.',
      more: {'es': 'Si hoy solo has respirado, has hecho suficiente.', 'pt': 'Se hoje você só respirou, já fez o bastante.', 'fr': 'Si aujourd\'hui vous avez seulement respiré, vous avez fait assez.'},
    ),
  ),
  Pillola(
    id: 'o21',
    tema: 'corpo',
    testo: LText(
      'Bevi un bicchiere d\'acqua. Lentamente. È già una piccola pausa.',
      'Drink a glass of water. Slowly. That is already a small pause.',
      more: {'es': 'Bebe un vaso de agua. Despacio. Ya es una pequeña pausa.', 'pt': 'Beba um copo de água. Devagar. Já é uma pequena pausa.', 'fr': 'Buvez un verre d\'eau. Lentement. C\'est déjà une petite pause.'},
    ),
  ),
  Pillola(
    id: 'o22',
    tema: 'lentezza',
    testo: LText(
      'Non stai restando indietro. Stai andando al tuo passo.',
      'You are not falling behind. You are going at your own pace.',
      more: {'es': 'No te estás quedando atrás. Vas a tu ritmo.', 'pt': 'Você não está ficando para trás. Você está indo no seu ritmo.', 'fr': 'Vous n\'êtes pas en retard. Vous allez à votre rythme.'},
    ),
  ),
  Pillola(
    id: 'o23',
    tema: 'sonno',
    testo: LText(
      'Lascia il telefono dall\'altra parte della stanza. Il sonno arriva a piedi.',
      'Leave the phone on the other side of the room. Sleep arrives on foot.',
      more: {'es': 'Deja el teléfono al otro lado de la habitación. El sueño llega andando.', 'pt': 'Deixe o celular do outro lado do quarto. O sono chega a pé.', 'fr': 'Laissez le téléphone à l\'autre bout de la pièce. Le sommeil vient à pied.'},
    ),
  ),
  Pillola(
    id: 'o24',
    tema: 'presente',
    testo: LText(
      'Adesso. Solo adesso. Il resto è racconto.',
      'Now. Only now. The rest is a story.',
      more: {'es': 'Ahora. Solo ahora. Lo demás es relato.', 'pt': 'Agora. Só agora. O resto é história contada.', 'fr': 'Maintenant. Rien que maintenant. Le reste est un récit.'},
    ),
  ),

  // ----------------------------------------------------- classici (pubblico dominio)
  Pillola(
    id: 'c01',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Epitteto',
    fonte: LText('Manuale', 'Enchiridion'),
    testo: LText(
      'Non sono le cose a turbarci, ma le opinioni che abbiamo delle cose.',
      'It is not things that disturb us, but our opinions about things.',
      more: {'es': 'No son las cosas las que nos turban, sino las opiniones que tenemos de ellas.', 'pt': 'Não são as coisas que nos perturbam, mas as opiniões que temos sobre elas.', 'fr': 'Ce ne sont pas les choses qui nous troublent, mais les opinions que nous avons des choses.'},
    ),
  ),
  Pillola(
    id: 'c02',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Epitteto',
    fonte: LText('Manuale', 'Enchiridion'),
    testo: LText(
      'Alcune cose dipendono da noi, altre no. La serenità comincia dal distinguerle.',
      'Some things are up to us, others are not. Serenity begins with telling them apart.',
      more: {'es': 'Algunas cosas dependen de nosotros, otras no. La serenidad empieza por distinguirlas.', 'pt': 'Algumas coisas dependem de nós, outras não. A serenidade começa quando se distingue uma da outra.', 'fr': 'Certaines choses dépendent de nous, d\'autres non. La sérénité commence par les distinguer.'},
    ),
  ),
  Pillola(
    id: 'c03',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Soffriamo più spesso nell\'immaginazione che nella realtà.',
      'We suffer more often in imagination than in reality.',
      more: {'es': 'Sufrimos más a menudo en la imaginación que en la realidad.', 'pt': 'Sofremos mais vezes na imaginação do que na realidade.', 'fr': 'Nous souffrons plus souvent en imagination qu\'en réalité.'},
    ),
  ),
  Pillola(
    id: 'c04',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('La brevità della vita', 'On the Shortness of Life'),
    testo: LText(
      'Non è vero che abbiamo poco tempo: è che ne sprechiamo molto.',
      'It is not that we have little time: it is that we waste a lot of it.',
      more: {'es': 'No es cierto que tengamos poco tiempo: es que desperdiciamos mucho.', 'pt': 'Não é verdade que temos pouco tempo: é que desperdiçamos muito.', 'fr': 'Ce n\'est pas que nous ayons peu de temps : c\'est que nous en perdons beaucoup.'},
    ),
  ),
  Pillola(
    id: 'c05',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Chi è ovunque, non è in nessun luogo.',
      'To be everywhere is to be nowhere.',
      more: {'es': 'Quien está en todas partes no está en ninguna.', 'pt': 'Quem está em toda parte não está em lugar nenhum.', 'fr': 'Être partout, c\'est n\'être nulle part.'},
    ),
  ),
  Pillola(
    id: 'c06',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Hai potere sulla tua mente, non sugli eventi. Comprendilo, e troverai la forza.',
      'You have power over your mind, not over events. Realise this, and you will find strength.',
      more: {'es': 'Tienes poder sobre tu mente, no sobre los acontecimientos. Compréndelo y hallarás la fuerza.', 'pt': 'Você tem poder sobre a sua mente, não sobre os acontecimentos. Entenda isso e encontrará a força.', 'fr': 'Vous avez pouvoir sur votre esprit, non sur les événements. Comprenez-le, et vous trouverez la force.'},
    ),
  ),
  Pillola(
    id: 'c07',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Non lasciare che il futuro ti turbi: lo affronterai con la stessa ragione che oggi usi per il presente.',
      'Do not let the future disturb you: you will meet it with the same reason you use for the present today.',
      more: {'es': 'No dejes que el futuro te turbe: lo afrontarás con la misma razón que hoy usas para el presente.', 'pt': 'Não deixe o futuro perturbá-lo: você o enfrentará com a mesma razão que hoje usa para o presente.', 'fr': 'Ne laissez pas l\'avenir vous troubler : vous l\'affronterez avec la même raison qui vous sert aujourd\'hui pour le présent.'},
    ),
  ),
  Pillola(
    id: 'c08',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Guarda dentro di te: lì c\'è la fonte del bene, e può sempre zampillare se scavi.',
      'Look within: there lies the source of good, and it will keep springing up if you keep digging.',
      more: {'es': 'Mira dentro de ti: ahí está la fuente del bien, y siempre puede brotar si cavas.', 'pt': 'Olhe para dentro de você: ali está a fonte do bem, e ela sempre pode jorrar se você cavar.', 'fr': 'Regardez en vous : là se trouve la source du bien, et elle peut toujours jaillir si vous creusez.'},
    ),
  ),
  Pillola(
    id: 'c09',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('Tao Te Ching', 'Tao Te Ching'),
    testo: LText(
      'La natura non ha fretta, eppure tutto si compie.',
      'Nature does not hurry, yet everything is accomplished.',
      more: {'es': 'La naturaleza no tiene prisa y, sin embargo, todo se cumple.', 'pt': 'A natureza não tem pressa, e no entanto tudo se cumpre.', 'fr': 'La nature n\'est pas pressée, et pourtant tout s\'accomplit.'},
    ),
  ),
  Pillola(
    id: 'c10',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('Tao Te Ching', 'Tao Te Ching'),
    testo: LText(
      'Un viaggio di mille miglia comincia con un solo passo.',
      'A journey of a thousand miles begins with a single step.',
      more: {'es': 'Un viaje de mil millas comienza con un solo paso.', 'pt': 'Uma viagem de mil milhas começa com um único passo.', 'fr': 'Un voyage de mille lieues commence par un seul pas.'},
    ),
  ),
  Pillola(
    id: 'c11',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('Tao Te Ching', 'Tao Te Ching'),
    testo: LText(
      'Chi sa accontentarsi è ricco.',
      'Whoever knows they have enough is rich.',
      more: {'es': 'Quien sabe contentarse es rico.', 'pt': 'Quem sabe se contentar é rico.', 'fr': 'Qui sait se contenter est riche.'},
    ),
  ),
  Pillola(
    id: 'c12',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Buddha',
    fonte: LText('Dhammapada', 'Dhammapada'),
    testo: LText(
      'Siamo ciò che pensiamo. Tutto ciò che siamo nasce dai nostri pensieri.',
      'We are what we think. All that we are arises with our thoughts.',
      more: {'es': 'Somos lo que pensamos. Todo lo que somos nace de nuestros pensamientos.', 'pt': 'Somos aquilo que pensamos. Tudo o que somos nasce dos nossos pensamentos.', 'fr': 'Nous sommes ce que nous pensons. Tout ce que nous sommes naît de nos pensées.'},
    ),
  ),
  Pillola(
    id: 'c13',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Blaise Pascal',
    fonte: LText('Pensieri', 'Pensées'),
    testo: LText(
      'Tutta l\'infelicità degli uomini viene da una cosa sola: non saper restare tranquilli in una stanza.',
      'All of humanity\'s problems stem from one thing: not being able to sit quietly in a room.',
      more: {'es': 'Toda la infelicidad de los hombres viene de una sola cosa: no saber quedarse tranquilos en una habitación.', 'pt': 'Toda a infelicidade dos homens vem de uma só coisa: não saber ficar quieto num quarto.', 'fr': 'Tout le malheur des hommes vient d\'une seule chose : ne savoir pas demeurer en repos dans une chambre.'},
    ),
  ),
  Pillola(
    id: 'c14',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Qohelet',
    fonte: LText('Ecclesiaste', 'Ecclesiastes'),
    testo: LText(
      'C\'è un tempo per ogni cosa, e un momento per ogni cosa sotto il cielo.',
      'There is a time for everything, and a season for every activity under heaven.',
      more: {'es': 'Hay un tiempo para cada cosa, y un momento para cada cosa bajo el cielo.', 'pt': 'Há um tempo para cada coisa, e um momento para tudo debaixo do céu.', 'fr': 'Il y a un temps pour tout, et un moment pour toute chose sous le ciel.'},
    ),
  ),

  // ------------------------------------------ ispirate a libri moderni (parafrasi)
  Pillola(
    id: 'h01',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'La mente è un cielo azzurro. I pensieri sono nuvole: possono coprirlo, ma il cielo è sempre lì.',
      'The mind is a blue sky. Thoughts are clouds: they can cover it, but the sky is always there.',
      more: {'es': 'La mente es un cielo azul. Los pensamientos son nubes: pueden cubrirlo, pero el cielo sigue ahí.', 'pt': 'A mente é um céu azul. Os pensamentos são nuvens: podem cobri-lo, mas o céu está sempre ali.', 'fr': 'L\'esprit est un ciel bleu. Les pensées sont des nuages : elles peuvent le couvrir, mais le ciel est toujours là.'},
    ),
  ),
  Pillola(
    id: 'h02',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'Siediti sul bordo della strada e guarda passare il traffico dei pensieri. Non correre in mezzo a fermarlo.',
      'Sit by the side of the road and watch the traffic of your thoughts. Don\'t run out to stop the cars.',
      more: {'es': 'Siéntate al borde del camino y mira pasar el tráfico de los pensamientos. No corras al medio a detenerlo.', 'pt': 'Sente-se na beira da estrada e veja passar o trânsito dos pensamentos. Não corra para o meio para pará-lo.', 'fr': 'Asseyez-vous au bord de la route et regardez passer le trafic des pensées. Ne courez pas au milieu pour l\'arrêter.'},
    ),
  ),
  Pillola(
    id: 'h03',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'Dieci minuti al giorno bastano. Non per svuotare la mente: per cambiare il rapporto con ciò che contiene.',
      'Ten minutes a day is enough. Not to empty the mind, but to change your relationship with what is in it.',
      more: {'es': 'Diez minutos al día bastan. No para vaciar la mente: para cambiar la relación con lo que contiene.', 'pt': 'Dez minutos por dia bastam. Não para esvaziar a mente: para mudar a relação com o que ela contém.', 'fr': 'Dix minutes par jour suffisent. Non pour vider l\'esprit : pour changer votre rapport à ce qu\'il contient.'},
    ),
  ),
  Pillola(
    id: 'h04',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'Il momento in cui ti accorgi di esserti distratto non è un fallimento: è già consapevolezza.',
      'The moment you notice you have drifted off is not a failure: it is already awareness.',
      more: {'es': 'El momento en que te das cuenta de que te has distraído no es un fracaso: ya es consciencia.', 'pt': 'O instante em que você percebe que se distraiu não é um fracasso: já é consciência.', 'fr': 'L\'instant où vous vous apercevez que vous êtes distrait n\'est pas un échec : c\'est déjà de la conscience.'},
    ),
  ),
  Pillola(
    id: 'h05',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'Non devi fermare i pensieri. Devi solo smettere di inseguirli.',
      'You don\'t have to stop your thoughts. You just have to stop chasing them.',
      more: {'es': 'No tienes que parar los pensamientos. Solo tienes que dejar de perseguirlos.', 'pt': 'Você não precisa parar os pensamentos. Só precisa parar de correr atrás deles.', 'fr': 'Vous n\'avez pas à arrêter les pensées. Vous avez seulement à cesser de les poursuivre.'},
    ),
  ),
  Pillola(
    id: 'i01',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'M. Csikszentmihalyi',
    fonte: LText('Flow', 'Flow'),
    testo: LText(
      'I momenti migliori non arrivano quando ti rilassi, ma quando sei così immerso in qualcosa che il tempo sparisce.',
      'The best moments don\'t come when you relax, but when you are so absorbed in something that time disappears.',
      more: {'es': 'Los mejores momentos no llegan cuando te relajas, sino cuando estás tan metido en algo que el tiempo desaparece.', 'pt': 'Os melhores momentos não chegam quando você relaxa, mas quando está tão imerso em algo que o tempo some.', 'fr': 'Les meilleurs moments n\'arrivent pas quand vous vous détendez, mais quand vous êtes si absorbé par quelque chose que le temps disparaît.'},
    ),
  ),
  Pillola(
    id: 'i02',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'M. Csikszentmihalyi',
    fonte: LText('Flow', 'Flow'),
    testo: LText(
      'L\'attenzione è la tua energia più preziosa: dove la metti, lì va la tua vita.',
      'Attention is your most precious energy: wherever you place it, that is where your life goes.',
      more: {'es': 'La atención es tu energía más valiosa: donde la pones, allí va tu vida.', 'pt': 'A atenção é a sua energia mais preciosa: para onde você a leva, para lá vai a sua vida.', 'fr': 'L\'attention est votre énergie la plus précieuse : là où vous la mettez, là va votre vie.'},
    ),
  ),
  Pillola(
    id: 'i03',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'M. Csikszentmihalyi',
    fonte: LText('Flow', 'Flow'),
    testo: LText(
      'Scegli un compito alla tua altezza: né troppo facile né impossibile. Lì nasce la calma attiva.',
      'Pick a task that matches you: neither too easy nor impossible. That is where active calm is born.',
      more: {'es': 'Elige una tarea a tu altura: ni demasiado fácil ni imposible. Ahí nace la calma activa.', 'pt': 'Escolha uma tarefa do seu tamanho: nem fácil demais, nem impossível. Ali nasce a calma ativa.', 'fr': 'Choisissez une tâche à votre mesure : ni trop facile ni impossible. C\'est là que naît le calme actif.'},
    ),
  ),
  Pillola(
    id: 'i04',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'E. Tolle',
    fonte: LText('Il potere di adesso', 'The Power of Now'),
    testo: LText(
      'Il momento presente è l\'unica cosa che hai davvero. Non perderlo per un futuro che ancora non c\'è.',
      'The present moment is the only thing you truly have. Don\'t lose it to a future that isn\'t here yet.',
      more: {'es': 'El momento presente es lo único que tienes de verdad. No lo pierdas por un futuro que aún no existe.', 'pt': 'O momento presente é a única coisa que você tem de verdade. Não o perca por um futuro que ainda não existe.', 'fr': 'L\'instant présent est la seule chose que vous ayez vraiment. Ne le perdez pas pour un avenir qui n\'existe pas encore.'},
    ),
  ),
  Pillola(
    id: 'i05',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'E. Tolle',
    fonte: LText('Il potere di adesso', 'The Power of Now'),
    testo: LText(
      'Osserva chi pensa dentro di te: il solo fatto di guardarlo lo fa tacere.',
      'Watch the thinker inside you: simply looking at it makes it fall silent.',
      more: {'es': 'Observa a quien piensa dentro de ti: el solo hecho de mirarlo lo hace callar.', 'pt': 'Observe quem pensa dentro de você: só o fato de olhar já o faz calar.', 'fr': 'Observez celui qui pense en vous : le simple fait de le regarder le fait taire.'},
    ),
  ),
  Pillola(
    id: 'i06',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'E. Tolle',
    fonte: LText('Il potere di adesso', 'The Power of Now'),
    testo: LText(
      'Accetta, cambia o lascia andare. Ma non restare a lottare dentro.',
      'Accept it, change it or let it go. But don\'t stay inside, fighting.',
      more: {'es': 'Acepta, cambia o suelta. Pero no te quedes luchando por dentro.', 'pt': 'Aceite, mude ou deixe para lá. Mas não fique lutando por dentro.', 'fr': 'Acceptez, changez ou lâchez prise. Mais ne restez pas à lutter au-dedans.'},
    ),
  ),
  Pillola(
    id: 'i07',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'Thich Nhat Hanh',
    fonte: LText(
      'Il miracolo della presenza mentale',
      'The Miracle of Mindfulness',
    ),
    testo: LText(
      'Lava i piatti per lavare i piatti. Il segreto è tutto lì.',
      'Wash the dishes to wash the dishes. That is the whole secret.',
      more: {'es': 'Lava los platos para lavar los platos. El secreto está todo ahí.', 'pt': 'Lave a louça para lavar a louça. O segredo está todo aí.', 'fr': 'Lavez la vaisselle pour laver la vaisselle. Tout le secret est là.'},
    ),
  ),
  Pillola(
    id: 'i08',
    tema: 'respiro',
    tipo: TipoPillola.ispirata,
    autore: 'Thich Nhat Hanh',
    fonte: LText(
      'Il miracolo della presenza mentale',
      'The Miracle of Mindfulness',
    ),
    testo: LText(
      'Inspirando, so che sto inspirando. Basta questo per tornare a casa.',
      'Breathing in, I know I am breathing in. That alone brings you home.',
      more: {'es': 'Al inspirar, sé que estoy inspirando. Con esto basta para volver a casa.', 'pt': 'Inspirando, sei que estou inspirando. Isso basta para voltar para casa.', 'fr': 'En inspirant, je sais que j\'inspire. Cela suffit pour rentrer à la maison.'},
    ),
  ),
  Pillola(
    id: 'i09',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'D. Carnegie',
    fonte: LText(
      'Come smettere di preoccuparsi e cominciare a vivere',
      'How to Stop Worrying and Start Living',
    ),
    testo: LText(
      'Vivi in compartimenti stagni di un solo giorno: chiudi la porta a ieri e a domani.',
      'Live in day-tight compartments: shut the door on yesterday and on tomorrow.',
      more: {'es': 'Vive en compartimentos estancos de un solo día: cierra la puerta a ayer y a mañana.', 'pt': 'Viva em compartimentos estanques de um dia só: feche a porta para ontem e para amanhã.', 'fr': 'Vivez dans des compartiments étanches d\'une seule journée : fermez la porte à hier et à demain.'},
    ),
  ),
  Pillola(
    id: 'i10',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'D. Carnegie',
    fonte: LText(
      'Come smettere di preoccuparsi e cominciare a vivere',
      'How to Stop Worrying and Start Living',
    ),
    testo: LText(
      'Chiediti qual è il peggio che può succedere. Accettalo. Poi lavora per migliorarlo.',
      'Ask yourself what the worst that could happen is. Accept it. Then work to improve on it.',
      more: {'es': 'Pregúntate qué es lo peor que puede pasar. Acéptalo. Luego trabaja para mejorarlo.', 'pt': 'Pergunte-se qual é a pior coisa que pode acontecer. Aceite-a. Depois trabalhe para melhorá-la.', 'fr': 'Demandez-vous quel est le pire qui puisse arriver. Acceptez-le. Puis travaillez à l\'améliorer.'},
    ),
  ),
  Pillola(
    id: 'i11',
    tema: 'sonno',
    tipo: TipoPillola.ispirata,
    autore: 'N. V. Peale',
    fonte: LText(
      'Il potere del pensiero positivo',
      'The Power of Positive Thinking',
    ),
    testo: LText(
      'Ogni sera svuota la mente dalle paure, come svuoti le tasche prima di dormire.',
      'Every evening empty your mind of fears, the way you empty your pockets before bed.',
      more: {'es': 'Cada noche vacía la mente de miedos, como vacías los bolsillos antes de dormir.', 'pt': 'Toda noite esvazie a mente dos medos, como esvazia os bolsos antes de dormir.', 'fr': 'Chaque soir, videz votre esprit de ses peurs, comme vous videz vos poches avant de dormir.'},
    ),
  ),
  Pillola(
    id: 'i12',
    tema: 'gentilezza',
    tipo: TipoPillola.ispirata,
    autore: 'N. V. Peale',
    fonte: LText(
      'Il potere del pensiero positivo',
      'The Power of Positive Thinking',
    ),
    testo: LText(
      'Una fiducia umile ma solida in te stesso è il primo mattone di ogni giornata buona.',
      'A humble but solid confidence in yourself is the first brick of every good day.',
      more: {'es': 'Una confianza humilde pero firme en ti mismo es el primer ladrillo de cualquier buen día.', 'pt': 'Uma confiança humilde mas firme em você mesmo é o primeiro tijolo de todo dia bom.', 'fr': 'Une confiance humble mais solide en vous-même est la première pierre de toute bonne journée.'},
    ),
  ),
  Pillola(
    id: 'i13',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'V. Frankl',
    fonte: LText('Uno psicologo nei lager', 'Man\'s Search for Meaning'),
    testo: LText(
      'Tra ciò che ti accade e come rispondi c\'è uno spazio. In quello spazio c\'è la tua libertà.',
      'Between what happens to you and how you respond there is a space. In that space lies your freedom.',
      more: {'es': 'Entre lo que te ocurre y cómo respondes hay un espacio. En ese espacio está tu libertad.', 'pt': 'Entre o que acontece com você e como você responde existe um espaço. Nesse espaço está a sua liberdade.', 'fr': 'Entre ce qui vous arrive et la façon dont vous y répondez, il y a un espace. Dans cet espace se trouve votre liberté.'},
    ),
  ),
  Pillola(
    id: 'i14',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'R. Sharma',
    fonte: LText(
      'Il monaco che vendette la sua Ferrari',
      'The Monk Who Sold His Ferrari',
    ),
    testo: LText(
      'La mente è un giardino: se non semini fiori, crescono le erbacce.',
      'The mind is a garden: if you don\'t plant flowers, weeds grow.',
      more: {'es': 'La mente es un jardín: si no siembras flores, crecen las malas hierbas.', 'pt': 'A mente é um jardim: se você não planta flores, crescem ervas daninhas.', 'fr': 'L\'esprit est un jardin : si vous n\'y semez pas de fleurs, les mauvaises herbes poussent.'},
    ),
  ),
  Pillola(
    id: 'i15',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'J. Kabat-Zinn',
    fonte: LText(
      'Dovunque tu vada, ci sei già',
      'Wherever You Go, There You Are',
    ),
    testo: LText(
      'Non puoi fermare le onde, ma puoi imparare a fare surf.',
      'You can\'t stop the waves, but you can learn to surf.',
      more: {'es': 'No puedes parar las olas, pero puedes aprender a surfearlas.', 'pt': 'Você não pode parar as ondas, mas pode aprender a surfar.', 'fr': 'Vous ne pouvez pas arrêter les vagues, mais vous pouvez apprendre à surfer.'},
    ),
  ),
  Pillola(
    id: 'i16',
    tema: 'gentilezza',
    tipo: TipoPillola.ispirata,
    autore: 'Dalai Lama',
    fonte: LText('L\'arte della felicità', 'The Art of Happiness'),
    testo: LText(
      'La felicità non è già pronta da qualche parte: nasce da ciò che fai, un gesto alla volta.',
      'Happiness isn\'t ready-made somewhere: it comes from what you do, one act at a time.',
      more: {'es': 'La felicidad no está lista en algún sitio: nace de lo que haces, un gesto a la vez.', 'pt': 'A felicidade não está pronta em algum lugar: nasce do que você faz, um gesto de cada vez.', 'fr': 'Le bonheur n\'est pas déjà prêt quelque part : il naît de ce que vous faites, un geste à la fois.'},
    ),
  ),
  // ------------------------------------------------------------ originali (2)
  Pillola(
    id: 'o25',
    tema: 'respiro',
    testo: LText(
      'Il respiro è l\'unica cosa che fai da quando sei nato. Sai già come si fa.',
      'Breathing is the one thing you have done since the day you were born. You already know how.',
      more: {'es': 'La respiración es lo único que haces desde que naciste. Ya sabes cómo se hace.', 'pt': 'A respiração é a única coisa que você faz desde que nasceu. Você já sabe como se faz.', 'fr': 'Le souffle est la seule chose que vous faites depuis votre naissance. Vous savez déjà comment faire.'},
    ),
  ),
  Pillola(
    id: 'o26',
    tema: 'pensieri',
    testo: LText(
      'Un pensiero ripetuto cento volte non diventa più vero. Solo più rumoroso.',
      'A thought repeated a hundred times does not become truer. Only louder.',
      more: {'es': 'Un pensamiento repetido cien veces no se vuelve más cierto. Solo más ruidoso.', 'pt': 'Um pensamento repetido cem vezes não fica mais verdadeiro. Só mais barulhento.', 'fr': 'Une pensée répétée cent fois n\'en devient pas plus vraie. Seulement plus bruyante.'},
    ),
  ),
  Pillola(
    id: 'o27',
    tema: 'lentezza',
    testo: LText(
      'Fai la prossima cosa piano. Poi vedi se serve davvero la fretta.',
      'Do the next thing slowly. Then see whether the hurry was really needed.',
      more: {'es': 'Haz la próxima cosa despacio. Luego mira si de verdad hacía falta la prisa.', 'pt': 'Faça a próxima coisa devagar. Depois veja se a pressa era mesmo necessária.', 'fr': 'Faites la prochaine chose lentement. Puis voyez si la hâte est vraiment nécessaire.'},
    ),
  ),
  Pillola(
    id: 'o28',
    tema: 'corpo',
    testo: LText(
      'Il corpo è sempre nel presente. Quando ti perdi, torna da lui.',
      'The body is always in the present. When you get lost, go back to it.',
      more: {'es': 'El cuerpo siempre está en el presente. Cuando te pierdas, vuelve a él.', 'pt': 'O corpo está sempre no presente. Quando você se perder, volte para ele.', 'fr': 'Le corps est toujours dans le présent. Quand vous vous perdez, revenez à lui.'},
    ),
  ),
  Pillola(
    id: 'o29',
    tema: 'sonno',
    testo: LText(
      'Non devi addormentarti. Devi solo smettere di cercare di restare sveglio.',
      'You do not have to fall asleep. You only have to stop trying to stay awake.',
      more: {'es': 'No tienes que dormirte. Solo tienes que dejar de intentar seguir despierto.', 'pt': 'Você não precisa adormecer. Só precisa parar de tentar ficar acordado.', 'fr': 'Vous n\'avez pas à vous endormir. Vous avez seulement à cesser d\'essayer de rester éveillé.'},
    ),
  ),
  Pillola(
    id: 'o30',
    tema: 'gentilezza',
    testo: LText(
      'Anche oggi hai fatto del tuo meglio con quello che avevi. È così che si fa.',
      'Today, too, you did your best with what you had. That is how it is done.',
      more: {'es': 'Hoy también lo has hecho lo mejor que has podido con lo que tenías. Así se hace.', 'pt': 'Hoje também você fez o seu melhor com o que tinha. É assim que se faz.', 'fr': 'Aujourd\'hui aussi, vous avez fait de votre mieux avec ce que vous aviez. C\'est ainsi qu\'on fait.'},
    ),
  ),

  // ----------------------------------------------------- classici (2)
  Pillola(
    id: 'c15',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText('Limitati al presente.', 'Confine yourself to the present.',
      more: {'es': 'Limítate al presente.', 'pt': 'Atenha-se ao presente.', 'fr': 'Bornez-vous au présent.'},
    ),
  ),
  Pillola(
    id: 'c16',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'La vita di un uomo è ciò che i suoi pensieri ne fanno.',
      'A man\'s life is what his thoughts make of it.',
      more: {'es': 'La vida de un hombre es lo que sus pensamientos hacen de ella.', 'pt': 'A vida de um homem é aquilo que os seus pensamentos fazem dela.', 'fr': 'La vie d\'un homme est ce que ses pensées en font.'},
    ),
  ),
  Pillola(
    id: 'c17',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Il modo migliore per vendicarsi è non assomigliare a chi ti ha fatto torto.',
      'The best revenge is not to be like the one who wronged you.',
      more: {'es': 'La mejor manera de vengarse es no parecerse a quien te hizo daño.', 'pt': 'A melhor forma de se vingar é não se parecer com quem lhe fez mal.', 'fr': 'La meilleure façon de se venger est de ne pas ressembler à celui qui vous a fait du tort.'},
    ),
  ),
  Pillola(
    id: 'c18',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Mentre rimandiamo, la vita passa.',
      'While we put things off, life goes by.',
      more: {'es': 'Mientras aplazamos, la vida pasa.', 'pt': 'Enquanto adiamos, a vida passa.', 'fr': 'Pendant que nous remettons à plus tard, la vie passe.'},
    ),
  ),
  Pillola(
    id: 'c19',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Chi teme di soffrire, soffre già di ciò che teme.',
      'He who fears suffering is already suffering from what he fears.',
      more: {'es': 'Quien teme sufrir ya sufre lo que teme.', 'pt': 'Quem teme sofrer já sofre aquilo que teme.', 'fr': 'Qui craint de souffrir souffre déjà de ce qu\'il craint.'},
    ),
  ),
  Pillola(
    id: 'c20',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('La tranquillità dell\'animo', 'On Tranquillity of Mind'),
    testo: LText(
      'La mente deve potersi rilassare: riposata, si rialza più forte.',
      'The mind must be given relaxation: it rises stronger after rest.',
      more: {'es': 'La mente necesita poder relajarse: descansada, se levanta más fuerte.', 'pt': 'A mente precisa poder relaxar: descansada, levanta-se mais forte.', 'fr': 'L\'esprit doit pouvoir se détendre : reposé, il se relève plus fort.'},
    ),
  ),
  Pillola(
    id: 'c21',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Epitteto',
    fonte: LText('Manuale', 'Enchiridion'),
    testo: LText(
      'Non pretendere che le cose vadano come vuoi tu; vogli che vadano come vanno, e sarai sereno.',
      'Do not demand that things happen as you wish; wish them to happen as they do, and you will be at peace.',
      more: {'es': 'No pretendas que las cosas vayan como tú quieres; quiere que vayan como van, y estarás sereno.', 'pt': 'Não exija que as coisas sejam como você quer; queira que sejam como são, e você terá paz.', 'fr': 'N\'exigez pas que les choses se passent comme vous le voulez ; voulez qu\'elles se passent comme elles se passent, et vous serez serein.'},
    ),
  ),
  Pillola(
    id: 'c22',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Epitteto',
    fonte: LText('Diatribe', 'Discourses'),
    testo: LText(
      'Quanto tempo ancora aspetterai prima di pretendere il meglio da te stesso?',
      'How long will you wait before you demand the best of yourself?',
      more: {'es': '¿Cuánto tiempo más esperarás antes de exigirte lo mejor de ti?', 'pt': 'Quanto tempo mais você vai esperar antes de exigir o melhor de si mesmo?', 'fr': 'Combien de temps attendrez-vous encore avant d\'exiger le meilleur de vous-même ?'},
    ),
  ),
  Pillola(
    id: 'c23',
    tema: 'lentezza',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('Tao Te Ching', 'Tao Te Ching'),
    testo: LText(
      'Chi ha pazienza vede l\'acqua torbida farsi limpida da sola.',
      'Have patience and muddy water becomes clear by itself.',
      more: {'es': 'Quien tiene paciencia ve el agua turbia aclararse por sí sola.', 'pt': 'Quem tem paciência vê a água turva clarear sozinha.', 'fr': 'Qui a de la patience voit l\'eau trouble s\'éclaircir d\'elle-même.'},
    ),
  ),
  Pillola(
    id: 'c24',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('Tao Te Ching', 'Tao Te Ching'),
    testo: LText(
      'Lasciare andare è la vera padronanza.',
      'Letting go is true mastery.',
      more: {'es': 'Soltar es el verdadero dominio.', 'pt': 'Soltar é o verdadeiro domínio.', 'fr': 'Lâcher prise est la véritable maîtrise.'},
    ),
  ),
  Pillola(
    id: 'c25',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Chuang Tzu',
    fonte: LText('Zhuangzi', 'Zhuangzi'),
    testo: LText(
      'La mente dell\'uomo saggio è uno specchio: non trattiene, non rifiuta. Riceve, e non conserva.',
      'The mind of the wise is a mirror: it does not grasp, it does not refuse. It receives, but does not keep.',
      more: {'es': 'La mente del sabio es un espejo: no retiene, no rechaza. Recibe, y no conserva.', 'pt': 'A mente do sábio é um espelho: não retém, não recusa. Recebe, e não guarda.', 'fr': 'L\'esprit du sage est un miroir : il ne retient pas, il ne refuse pas. Il reçoit, et ne conserve rien.'},
    ),
  ),
  Pillola(
    id: 'c26',
    tema: 'pensieri',
    tipo: TipoPillola.classico,
    autore: 'Buddha',
    fonte: LText('Dhammapada', 'Dhammapada'),
    testo: LText(
      'Non dimorare nel passato, non sognare il futuro: raccogli la mente nel momento presente.',
      'Do not dwell in the past, do not dream of the future: gather the mind in the present moment.',
      more: {'es': 'No habites el pasado, no sueñes el futuro: recoge la mente en el momento presente.', 'pt': 'Não more no passado, não sonhe com o futuro: recolha a mente no momento presente.', 'fr': 'Ne demeurez pas dans le passé, ne rêvez pas l\'avenir : rassemblez l\'esprit dans l\'instant présent.'},
    ),
  ),
  Pillola(
    id: 'c27',
    tema: 'gentilezza',
    tipo: TipoPillola.classico,
    autore: 'Rumi',
    fonte: LText('Poesie', 'Poems'),
    testo: LText(
      'Il dolore è il luogo da cui entra la luce.',
      'The wound is the place where the light enters you.',
      more: {'es': 'La herida es el lugar por donde entra la luz.', 'pt': 'A dor é o lugar por onde entra a luz.', 'fr': 'La douleur est l\'endroit par où la lumière entre.'},
    ),
  ),
  Pillola(
    id: 'c28',
    tema: 'presente',
    tipo: TipoPillola.classico,
    autore: 'Michel de Montaigne',
    fonte: LText('Saggi', 'Essays'),
    testo: LText(
      'Quando ballo, ballo. Quando dormo, dormo.',
      'When I dance, I dance. When I sleep, I sleep.',
      more: {'es': 'Cuando bailo, bailo. Cuando duermo, duermo.', 'pt': 'Quando danço, danço. Quando durmo, durmo.', 'fr': 'Quand je danse, je danse ; quand je dors, je dors.'},
    ),
  ),
  Pillola(
    id: 'c29',
    tema: 'sonno',
    tipo: TipoPillola.classico,
    autore: 'Confucio',
    fonte: LText('Dialoghi', 'Analects'),
    testo: LText(
      'Non importa quanto vai piano, purché tu non ti fermi.',
      'It does not matter how slowly you go, so long as you do not stop.',
      more: {'es': 'No importa lo despacio que vayas, mientras no te detengas.', 'pt': 'Não importa o quanto você vá devagar, contanto que não pare.', 'fr': 'Peu importe la lenteur de votre marche, pourvu que vous ne vous arrêtiez pas.'},
    ),
  ),

  // ------------------------------------------ ispirate (2)
  Pillola(
    id: 'h06',
    tema: 'pensieri',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'Non puoi controllare quale pensiero arriva. Puoi scegliere se seguirlo fuori dalla stanza.',
      'You cannot control which thought arrives. You can choose whether to follow it out of the room.',
      more: {'es': 'No puedes controlar qué pensamiento llega. Puedes elegir si lo sigues fuera de la habitación.', 'pt': 'Você não controla qual pensamento chega. Pode escolher se o segue para fora do cômodo.', 'fr': 'Vous ne pouvez pas choisir quelle pensée arrive. Vous pouvez choisir de la suivre hors de la pièce ou non.'},
    ),
  ),
  Pillola(
    id: 'h07',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'A. Puddicombe',
    fonte: LText('Libera la mente', 'The Headspace Guide to Meditation'),
    testo: LText(
      'La consapevolezza non si aggiunge alla giornata: si porta dentro le cose che fai già.',
      'Awareness is not added to the day: you carry it into the things you already do.',
      more: {'es': 'La consciencia no se añade al día: se lleva dentro de las cosas que ya haces.', 'pt': 'A atenção plena não se acrescenta ao dia: leva-se para dentro das coisas que você já faz.', 'fr': 'La pleine conscience ne s\'ajoute pas à la journée : elle se porte dans ce que vous faites déjà.'},
    ),
  ),
  Pillola(
    id: 'i17',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'J. Kabat-Zinn',
    fonte: LText(
      'Dovunque tu vada, ci sei già',
      'Wherever You Go, There You Are',
    ),
    testo: LText(
      'Finché respiri, in te c\'è più di giusto che di sbagliato, qualunque cosa non vada.',
      'As long as you are breathing, there is more right with you than wrong, whatever is the matter.',
      more: {'es': 'Mientras respires, hay en ti más de bueno que de malo, por mucho que algo no vaya bien.', 'pt': 'Enquanto você respira, há em você mais coisa certa do que errada, seja lá o que estiver ruim.', 'fr': 'Tant que vous respirez, il y a en vous plus de juste que de faux, quoi qu\'il n\'aille pas.'},
    ),
  ),
  Pillola(
    id: 'i18',
    tema: 'respiro',
    tipo: TipoPillola.ispirata,
    autore: 'Thich Nhat Hanh',
    fonte: LText(
      'Il miracolo della presenza mentale',
      'The Miracle of Mindfulness',
    ),
    testo: LText(
      'Sorridi, respira, vai piano. È tutto qui il segreto.',
      'Smile, breathe and go slowly. That is the whole secret.',
      more: {'es': 'Sonríe, respira, ve despacio. Todo el secreto está ahí.', 'pt': 'Sorria, respire, vá devagar. O segredo está todo aí.', 'fr': 'Souriez, respirez et allez lentement. Tout le secret est là.'},
    ),
  ),
  Pillola(
    id: 'i19',
    tema: 'attenzione',
    tipo: TipoPillola.ispirata,
    autore: 'M. Csikszentmihalyi',
    fonte: LText('Flow', 'Flow'),
    testo: LText(
      'La noia e l\'ansia sono lo stesso segnale: la sfida e le tue forze non sono in equilibrio.',
      'Boredom and anxiety are the same signal: the challenge and your skills are out of balance.',
      more: {'es': 'El aburrimiento y la ansiedad son la misma señal: el reto y tus fuerzas no están en equilibrio.', 'pt': 'O tédio e a ansiedade são o mesmo sinal: o desafio e as suas forças não estão em equilíbrio.', 'fr': 'L\'ennui et l\'anxiété sont le même signal : le défi et vos forces ne sont pas en équilibre.'},
    ),
  ),
  Pillola(
    id: 'i20',
    tema: 'presente',
    tipo: TipoPillola.ispirata,
    autore: 'E. Tolle',
    fonte: LText('Il potere di adesso', 'The Power of Now'),
    testo: LText(
      'Il problema non è mai questo momento. È la storia che gli costruisci intorno.',
      'The problem is never this moment. It is the story you build around it.',
      more: {'es': 'El problema nunca es este momento. Es la historia que le construyes alrededor.', 'pt': 'O problema nunca é este momento. É a história que você constrói em volta dele.', 'fr': 'Le problème n\'est jamais cet instant. C\'est l\'histoire que vous construisez autour.'},
    ),
  ),
  Pillola(
    id: 'i21',
    tema: 'gentilezza',
    tipo: TipoPillola.ispirata,
    autore: 'V. Frankl',
    fonte: LText('Uno psicologo nei lager', 'Man\'s Search for Meaning'),
    testo: LText(
      'Non chiedere cosa ti aspetti dalla vita. Chiediti cosa la vita si aspetta da te, oggi.',
      'Do not ask what you expect from life. Ask what life expects from you, today.',
      more: {'es': 'No preguntes qué esperas de la vida. Pregúntate qué espera la vida de ti, hoy.', 'pt': 'Não pergunte o que você espera da vida. Pergunte o que a vida espera de você, hoje.', 'fr': 'Ne demandez pas ce que vous attendez de la vie. Demandez-vous ce que la vie attend de vous, aujourd\'hui.'},
    ),
  ),
  Pillola(
    id: 'i22',
    tema: 'lentezza',
    tipo: TipoPillola.ispirata,
    autore: 'J. Clear',
    fonte: LText('Piccole abitudini per grandi cambiamenti', 'Atomic Habits'),
    testo: LText(
      'Un minuto di respiro al giorno vale più di un\'ora una volta al mese. Le abitudini vincono sull\'intensità.',
      'One minute of breathing a day beats an hour once a month. Habits win over intensity.',
      more: {'es': 'Un minuto de respiración al día vale más que una hora una vez al mes. El hábito gana a la intensidad.', 'pt': 'Um minuto de respiração por dia vale mais do que uma hora uma vez por mês. Os hábitos vencem a intensidade.', 'fr': 'Une minute de souffle par jour vaut mieux qu\'une heure une fois par mois. Les habitudes gagnent sur l\'intensité.'},
    ),
  ),
  // ------------------------------------------ mattino: citazioni (3)
  Pillola(
    id: 'c30',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Christopher Morley',
    testo: LText(
      'C\'è un solo tipo di successo: fare della propria vita ciò che si desidera.',
      'There is only one success: to be able to spend your life in your own way.',
      more: {'es': 'Solo hay un tipo de éxito: hacer de la propia vida lo que uno desea.', 'pt': 'Só existe um tipo de sucesso: fazer da própria vida aquilo que se deseja.', 'fr': 'Il n\'y a qu\'une sorte de réussite : faire de sa vie ce que l\'on désire.'},
    ),
  ),
  Pillola(
    id: 'c31',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Nathaniel Hawthorne',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La felicità è come una farfalla: se la insegui non la prendi mai; se ti siedi tranquillo, può posarsi su di te.',
      'Happiness is like a butterfly: pursued, it is always beyond your grasp; sit down quietly, and it may alight upon you.',
      more: {'es': 'La felicidad es como una mariposa: si la persigues nunca la atrapas; si te sientas tranquilo, puede posarse en ti.', 'pt': 'A felicidade é como uma borboleta: se você a persegue, nunca a pega; se fica quieto, ela pode pousar em você.', 'fr': 'Le bonheur est comme un papillon : si vous le poursuivez, vous ne l\'attrapez jamais ; si vous vous asseyez tranquillement, il peut se poser sur vous.'},
    ),
  ),
  Pillola(
    id: 'c32',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Antoine de Saint-Exupéry',
    testo: LText(
      'Fai della tua vita un sogno, e di un sogno una realtà.',
      'Make your life a dream, and a dream a reality.',
      more: {'es': 'Haz de tu vida un sueño, y de un sueño una realidad.', 'pt': 'Faça da sua vida um sonho, e de um sonho uma realidade.', 'fr': 'Faites de votre vie un rêve, et d\'un rêve une réalité.'},
    ),
  ),
  Pillola(
    id: 'c33',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Peter Drucker',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Il modo migliore per predire il futuro è crearlo.',
      'The best way to predict the future is to create it.',
      more: {'es': 'La mejor manera de predecir el futuro es crearlo.', 'pt': 'A melhor forma de prever o futuro é criá-lo.', 'fr': 'La meilleure façon de prédire l\'avenir est de le créer.'},
    ),
  ),
  Pillola(
    id: 'c34',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Non è perché le cose sono difficili che non osiamo: è perché non osiamo che sono difficili.',
      'It is not because things are difficult that we do not dare; it is because we do not dare that they are difficult.',
      more: {'es': 'No es porque las cosas sean difíciles que no nos atrevemos: es porque no nos atrevemos que son difíciles.', 'pt': 'Não é porque as coisas são difíceis que não ousamos: é porque não ousamos que elas são difíceis.', 'fr': 'Ce n\'est pas parce que les choses sont difficiles que nous n\'osons pas : c\'est parce que nous n\'osons pas qu\'elles sont difficiles.'},
    ),
  ),
  Pillola(
    id: 'c35',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Vincent van Gogh',
    fonte: LText('Lettere', 'Letters'),
    testo: LText(
      'Le grandi cose non si fanno d\'impulso, ma con una serie di piccole cose messe insieme.',
      'Great things are not done by impulse, but by a series of small things brought together.',
      more: {'es': 'Las grandes cosas no se hacen por impulso, sino con una serie de pequeñas cosas reunidas.', 'pt': 'As grandes coisas não se fazem por impulso, mas com uma série de pequenas coisas reunidas.', 'fr': 'Les grandes choses ne se font pas sur un coup de tête, mais par une série de petites choses réunies.'},
    ),
  ),
  Pillola(
    id: 'c36',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Proverbio giapponese',
    testo: LText(
      'Cadi sette volte, rialzati otto.',
      'Fall down seven times, get up eight.',
      more: {'es': 'Cae siete veces, levántate ocho.', 'pt': 'Caia sete vezes, levante-se oito.', 'fr': 'Tombez sept fois, relevez-vous huit.'},
    ),
  ),
  Pillola(
    id: 'c37',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Helen Keller',
    testo: LText(
      'Se guardi il sole, non vedrai mai le ombre.',
      'Keep your face to the sunshine and you cannot see a shadow.',
      more: {'es': 'Si miras al sol, nunca verás las sombras.', 'pt': 'Se você olhar para o sol, nunca verá as sombras.', 'fr': 'Si vous regardez le soleil, vous ne verrez jamais les ombres.'},
    ),
  ),
  Pillola(
    id: 'c38',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Charles R. Swindoll',
    testo: LText(
      'La vita è per il 10% ciò che ti accade e per il 90% come reagisci.',
      'Life is 10% what happens to you and 90% how you react to it.',
      more: {'es': 'La vida es un 10 % lo que te ocurre y un 90 % cómo reaccionas.', 'pt': 'A vida é 10% o que acontece com você e 90% como você reage.', 'fr': 'La vie, c\'est 10 % ce qui vous arrive et 90 % la façon dont vous y réagissez.'},
    ),
  ),
  Pillola(
    id: 'c39',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Robert Louis Stevenson',
    testo: LText(
      'Non giudicare ogni giorno dal raccolto che ottieni, ma dai semi che pianti.',
      'Don\'t judge each day by the harvest you reap, but by the seeds you plant.',
      more: {'es': 'No juzgues cada día por la cosecha que recoges, sino por las semillas que plantas.', 'pt': 'Não julgue cada dia pela colheita que você faz, mas pelas sementes que planta.', 'fr': 'Ne jugez pas chaque jour à la récolte que vous faites, mais aux graines que vous semez.'},
    ),
  ),

  // ------------------------------------------ mattino: originali (3)
  Pillola(
    id: 'o31',
    tema: 'mattino',
    testo: LText(
      'Il mattino non porta solo la luce: porta la possibilità di cambiare ciò che non ti rende felice.',
      'Morning brings more than light: it brings the chance to change what does not make you happy.',
      more: {'es': 'La mañana no trae solo la luz: trae la posibilidad de cambiar lo que no te hace feliz.', 'pt': 'A manhã não traz só a luz: traz a chance de mudar aquilo que não o deixa feliz.', 'fr': 'Le matin n\'apporte pas seulement la lumière : il apporte la possibilité de changer ce qui ne vous rend pas heureux.'},
    ),
  ),
  Pillola(
    id: 'o32',
    tema: 'mattino',
    testo: LText(
      'La mente è un giardino: pianta un pensiero di gratitudine appena sveglio e guarda fiorire la giornata.',
      'The mind is a garden: plant one grateful thought as you wake, and watch the day bloom.',
      more: {'es': 'La mente es un jardín: planta un pensamiento de gratitud nada más despertar y mira florecer el día.', 'pt': 'A mente é um jardim: plante um pensamento de gratidão ao acordar e veja o dia florescer.', 'fr': 'L\'esprit est un jardin : plantez une pensée de gratitude au réveil et regardez la journée fleurir.'},
    ),
  ),
  Pillola(
    id: 'o33',
    tema: 'mattino',
    testo: LText(
      'Ogni giorno è una tela bianca che aspetta i tuoi colori migliori.',
      'Every day is a blank canvas waiting for your best colours.',
      more: {'es': 'Cada día es un lienzo en blanco que espera tus mejores colores.', 'pt': 'Cada dia é uma tela em branco esperando as suas melhores cores.', 'fr': 'Chaque jour est une toile blanche qui attend vos plus belles couleurs.'},
    ),
  ),
  Pillola(
    id: 'o34',
    tema: 'mattino',
    testo: LText(
      'Non aspettare il momento perfetto: prendi questo momento e rendilo perfetto.',
      'Don\'t wait for the perfect moment: take this moment and make it perfect.',
      more: {'es': 'No esperes el momento perfecto: toma este momento y hazlo perfecto.', 'pt': 'Não espere o momento perfeito: pegue este momento e torne-o perfeito.', 'fr': 'N\'attendez pas le moment parfait : prenez ce moment-ci et rendez-le parfait.'},
    ),
  ),
  Pillola(
    id: 'o35',
    tema: 'mattino',
    testo: LText(
      'Oggi hai ventiquattro ore nuove di zecca per fare la differenza.',
      'Today you have twenty-four brand-new hours to make a difference.',
      more: {'es': 'Hoy tienes veinticuatro horas recién estrenadas para marcar la diferencia.', 'pt': 'Hoje você tem vinte e quatro horas novinhas para fazer diferença.', 'fr': 'Aujourd\'hui, vous avez vingt-quatre heures tout neuves pour faire la différence.'},
    ),
  ),
  Pillola(
    id: 'o36',
    tema: 'mattino',
    testo: LText(
      'Lascia andare i pesi di ieri: il mattino è fatto per camminare più leggero.',
      'Let go of yesterday\'s weight: the morning is made for walking lighter.',
      more: {'es': 'Suelta los pesos de ayer: la mañana está hecha para caminar más ligero.', 'pt': 'Solte os pesos de ontem: a manhã é feita para caminhar mais leve.', 'fr': 'Laissez derrière vous les poids d\'hier : le matin est fait pour marcher plus léger.'},
    ),
  ),
  Pillola(
    id: 'o37',
    tema: 'mattino',
    testo: LText(
      'Ogni alba porta con sé una nuova prospettiva e una nuova forza.',
      'Every dawn brings a new perspective and new strength.',
      more: {'es': 'Cada amanecer trae consigo una nueva perspectiva y una nueva fuerza.', 'pt': 'Cada amanhecer traz consigo uma nova perspectiva e uma nova força.', 'fr': 'Chaque aube apporte une nouvelle perspective et une force nouvelle.'},
    ),
  ),
  Pillola(
    id: 'o38',
    tema: 'mattino',
    testo: LText(
      'Inizia oggi credendo che qualcosa di buono stia per accadere.',
      'Start today believing that something good is about to happen.',
      more: {'es': 'Empieza hoy creyendo que algo bueno está a punto de ocurrir.', 'pt': 'Comece hoje acreditando que algo bom está para acontecer.', 'fr': 'Commencez aujourd\'hui en croyant que quelque chose de bon va arriver.'},
    ),
  ),
  Pillola(
    id: 'o39',
    tema: 'mattino',
    testo: LText(
      'Il tuo sorriso del mattino è il miglior biglietto da visita per il mondo.',
      'Your morning smile is your best calling card for the world.',
      more: {'es': 'Tu sonrisa de la mañana es la mejor carta de presentación para el mundo.', 'pt': 'O seu sorriso de manhã é o melhor cartão de visita para o mundo.', 'fr': 'Votre sourire du matin est la meilleure carte de visite pour le monde.'},
    ),
  ),
  // ------------------------------------------ dai calendari filosofici 2026-2027: citazioni
  Pillola(
    id: 'c41',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Socrate',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La saggezza inizia nella meraviglia.',
      'Wisdom begins in wonder.',
      more: {'es': 'La sabiduría empieza en el asombro.', 'pt': 'A sabedoria começa no espanto.', 'fr': 'La sagesse commence dans l\'émerveillement.'},
    ),
  ),
  Pillola(
    id: 'c42',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Aristotele',
    fonte: LText('Etica Nicomachea', 'Nicomachean Ethics'),
    testo: LText(
      'La felicità dipende da noi stessi.',
      'Happiness depends upon ourselves.',
      more: {'es': 'La felicidad depende de nosotros mismos.', 'pt': 'A felicidade depende de nós mesmos.', 'fr': 'Le bonheur dépend de nous-mêmes.'},
    ),
  ),
  Pillola(
    id: 'c43',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Biante di Priene',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'L\'unica vera sfortuna è non saper sopportare la sfortuna.',
      'The only real misfortune is not being able to bear misfortune.',
      more: {'es': 'La única verdadera desgracia es no saber soportar la desgracia.', 'pt': 'O único verdadeiro infortúnio é não saber suportar o infortúnio.', 'fr': 'Le seul vrai malheur est de ne pas savoir supporter le malheur.'},
    ),
  ),
  Pillola(
    id: 'c44',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Vivi ogni giorno come se fosse una vita intera.',
      'Live each day as if it were a whole life.',
      more: {'es': 'Vive cada día como si fuera una vida entera.', 'pt': 'Viva cada dia como se fosse uma vida inteira.', 'fr': 'Vivez chaque jour comme s\'il était une vie entière.'},
    ),
  ),
  Pillola(
    id: 'c45',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Mahatma Gandhi',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Sii il cambiamento che vuoi vedere nel mondo.',
      'Be the change you wish to see in the world.',
      more: {'es': 'Sé el cambio que quieres ver en el mundo.', 'pt': 'Seja a mudança que você quer ver no mundo.', 'fr': 'Soyez le changement que vous voulez voir dans le monde.'},
    ),
  ),
  Pillola(
    id: 'c46',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'William Jennings Bryan',
    testo: LText(
      'Il destino non è questione di fortuna, ma di scelte.',
      'Destiny is not a matter of chance; it is a matter of choice.',
      more: {'es': 'El destino no es cuestión de suerte, sino de elecciones.', 'pt': 'O destino não é questão de sorte, mas de escolhas.', 'fr': 'Le destin n\'est pas une question de chance, mais de choix.'},
    ),
  ),
  Pillola(
    id: 'c47',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Friedrich Nietzsche',
    fonte: LText('Crepuscolo degli idoli', 'Twilight of the Idols'),
    testo: LText(
      'Chi ha un perché per vivere può sopportare quasi ogni come.',
      'He who has a why to live can bear almost any how.',
      more: {'es': 'Quien tiene un porqué para vivir puede soportar casi cualquier cómo.', 'pt': 'Quem tem um porquê para viver suporta quase qualquer como.', 'fr': 'Celui qui a un pourquoi pour vivre peut supporter presque n\'importe quel comment.'},
    ),
  ),
  Pillola(
    id: 'c48',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Albert Einstein',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Impara da ieri, vivi per oggi, spera nel domani.',
      'Learn from yesterday, live for today, hope for tomorrow.',
      more: {'es': 'Aprende de ayer, vive para hoy, espera en el mañana.', 'pt': 'Aprenda com ontem, viva o hoje, tenha esperança no amanhã.', 'fr': 'Apprenez d\'hier, vivez pour aujourd\'hui, espérez pour demain.'},
    ),
  ),
  Pillola(
    id: 'c49',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Winston Churchill',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Il successo è andare di fallimento in fallimento senza perdere l\'entusiasmo.',
      'Success is going from failure to failure without losing enthusiasm.',
      more: {'es': 'El éxito es ir de fracaso en fracaso sin perder el entusiasmo.', 'pt': 'O sucesso é ir de fracasso em fracasso sem perder o entusiasmo.', 'fr': 'Le succès, c\'est d\'aller d\'échec en échec sans perdre son enthousiasme.'},
    ),
  ),
  Pillola(
    id: 'c50',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Confucio',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Ovunque tu vada, vacci con tutto il cuore.',
      'Wherever you go, go with all your heart.',
      more: {'es': 'Vayas donde vayas, ve con todo el corazón.', 'pt': 'Aonde quer que você vá, vá de todo o coração.', 'fr': 'Où que vous alliez, allez-y de tout votre cœur.'},
    ),
  ),
  Pillola(
    id: 'c51',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'John Wooden',
    testo: LText(
      'Rendi ogni giorno il tuo capolavoro.',
      'Make each day your masterpiece.',
      more: {'es': 'Haz de cada día tu obra maestra.', 'pt': 'Faça de cada dia a sua obra-prima.', 'fr': 'Faites de chaque jour votre chef-d\'œuvre.'},
    ),
  ),
  Pillola(
    id: 'c52',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Helen Keller',
    testo: LText(
      'L\'ottimismo è la fede che porta al compimento. Niente si fa senza speranza e fiducia.',
      'Optimism is the faith that leads to achievement. Nothing can be done without hope and confidence.',
      more: {'es': 'El optimismo es la fe que lleva al logro. Nada se hace sin esperanza y confianza.', 'pt': 'O otimismo é a fé que leva à realização. Nada se faz sem esperança e confiança.', 'fr': 'L\'optimisme est la foi qui mène à la réussite. Rien ne se fait sans espoir ni confiance.'},
    ),
  ),
  Pillola(
    id: 'c53',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Walt Disney',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Se puoi sognarlo, puoi farlo.',
      'If you can dream it, you can do it.',
      more: {'es': 'Si puedes soñarlo, puedes hacerlo.', 'pt': 'Se você consegue sonhar, consegue fazer.', 'fr': 'Si vous pouvez le rêver, vous pouvez le faire.'},
    ),
  ),
  Pillola(
    id: 'c54',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Nelson Mandela',
    testo: LText(
      'Il coraggio non è l\'assenza di paura, ma il trionfo su di essa.',
      'Courage is not the absence of fear, but the triumph over it.',
      more: {'es': 'El valor no es la ausencia de miedo, sino el triunfo sobre él.', 'pt': 'A coragem não é a ausência do medo, mas o triunfo sobre ele.', 'fr': 'Le courage n\'est pas l\'absence de peur, mais la victoire sur elle.'},
    ),
  ),
  Pillola(
    id: 'c55',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Jean-Jacques Rousseau',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La pazienza è amara, ma il suo frutto è dolce.',
      'Patience is bitter, but its fruit is sweet.',
      more: {'es': 'La paciencia es amarga, pero su fruto es dulce.', 'pt': 'A paciência é amarga, mas o seu fruto é doce.', 'fr': 'La patience est amère, mais son fruit est doux.'},
    ),
  ),
  Pillola(
    id: 'c56',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Henry Ward Beecher',
    testo: LText(
      'L\'arte di essere felici sta nel saper trarre felicità dalle cose comuni.',
      'The art of being happy lies in the power of extracting happiness from common things.',
      more: {'es': 'El arte de ser feliz está en saber sacar felicidad de las cosas comunes.', 'pt': 'A arte de ser feliz está em saber tirar felicidade das coisas comuns.', 'fr': 'L\'art d\'être heureux consiste à savoir tirer du bonheur des choses ordinaires.'},
    ),
  ),
  Pillola(
    id: 'c57',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'T. S. Eliot',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Ogni momento è un nuovo inizio.',
      'Every moment is a fresh beginning.',
      more: {'es': 'Cada momento es un nuevo comienzo.', 'pt': 'Cada momento é um novo começo.', 'fr': 'Chaque instant est un nouveau commencement.'},
    ),
  ),
  Pillola(
    id: 'c58',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Richard Wagner',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La gioia non è nelle cose: è in noi.',
      'Joy is not in things; it is in us.',
      more: {'es': 'La alegría no está en las cosas: está en nosotros.', 'pt': 'A alegria não está nas coisas: está em nós.', 'fr': 'La joie n\'est pas dans les choses : elle est en nous.'},
    ),
  ),
  Pillola(
    id: 'c59',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Proverbio',
    testo: LText(
      'Non aspettare che il vento gonfi la vela. Rema.',
      'Don\'t wait for the wind to fill the sail. Row.',
      more: {'es': 'No esperes a que el viento hinche la vela. Rema.', 'pt': 'Não espere o vento encher a vela. Reme.', 'fr': 'N\'attendez pas que le vent gonfle la voile. Ramez.'},
    ),
  ),
  Pillola(
    id: 'c60',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Alessandro Magno',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Niente è impossibile per chi ci prova.',
      'There is nothing impossible to him who will try.',
      more: {'es': 'Nada es imposible para quien lo intenta.', 'pt': 'Nada é impossível para quem tenta.', 'fr': 'Rien n\'est impossible à qui essaie.'},
    ),
  ),
  Pillola(
    id: 'c61',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Proverbio giapponese',
    testo: LText(
      'Il tempo passato a ridere è tempo passato con gli dei.',
      'The time you spend laughing is time spent with the gods.',
      more: {'es': 'El tiempo que pasas riendo es tiempo que pasas con los dioses.', 'pt': 'O tempo passado rindo é tempo passado com os deuses.', 'fr': 'Le temps passé à rire est du temps passé avec les dieux.'},
    ),
  ),
  Pillola(
    id: 'c62',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Melody Beattie',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La gratitudine trasforma ciò che abbiamo in abbastanza.',
      'Gratitude turns what we have into enough.',
      more: {'es': 'La gratitud transforma lo que tenemos en suficiente.', 'pt': 'A gratidão transforma o que temos em suficiente.', 'fr': 'La gratitude transforme ce que nous avons en assez.'},
    ),
  ),
  Pillola(
    id: 'c63',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Albert Einstein',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Nel mezzo delle difficoltà nascono le opportunità.',
      'In the middle of difficulty lies opportunity.',
      more: {'es': 'En medio de las dificultades nacen las oportunidades.', 'pt': 'No meio das dificuldades nascem as oportunidades.', 'fr': 'Au milieu des difficultés naissent les opportunités.'},
    ),
  ),
  Pillola(
    id: 'c64',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Ian Maclaren',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Ogni persona che incontri sta combattendo una battaglia di cui non sai nulla. Sii gentile. Sempre.',
      'Everyone you meet is fighting a battle you know nothing about. Be kind. Always.',
      more: {'es': 'Cada persona que te encuentras está librando una batalla de la que no sabes nada. Sé amable. Siempre.', 'pt': 'Cada pessoa que você encontra está travando uma batalha da qual você não sabe nada. Seja gentil. Sempre.', 'fr': 'Chaque personne que vous rencontrez mène un combat dont vous ne savez rien. Soyez bienveillant. Toujours.'},
    ),
  ),
  Pillola(
    id: 'c65',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Margaret Lee Runbeck',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La felicità non è una stazione d\'arrivo, ma un modo di viaggiare.',
      'Happiness is not a station you arrive at, but a manner of travelling.',
      more: {'es': 'La felicidad no es una estación de llegada, sino una forma de viajar.', 'pt': 'A felicidade não é uma estação de chegada, mas um jeito de viajar.', 'fr': 'Le bonheur n\'est pas une destination, mais une manière de voyager.'},
    ),
  ),
  Pillola(
    id: 'c66',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Confucio',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La nostra gloria più grande non sta nel non cadere mai, ma nel rialzarci ogni volta che cadiamo.',
      'Our greatest glory is not in never falling, but in rising every time we fall.',
      more: {'es': 'Nuestra mayor gloria no está en no caer nunca, sino en levantarnos cada vez que caemos.', 'pt': 'A nossa maior glória não está em nunca cair, mas em nos levantarmos toda vez que caímos.', 'fr': 'Notre plus grande gloire n\'est pas de ne jamais tomber, mais de nous relever chaque fois que nous tombons.'},
    ),
  ),
  Pillola(
    id: 'c67',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'La felicità della tua vita dipende dalla qualità dei tuoi pensieri.',
      'The happiness of your life depends upon the quality of your thoughts.',
      more: {'es': 'La felicidad de tu vida depende de la calidad de tus pensamientos.', 'pt': 'A felicidade da sua vida depende da qualidade dos seus pensamentos.', 'fr': 'Le bonheur de votre vie dépend de la qualité de vos pensées.'},
    ),
  ),
  Pillola(
    id: 'c68',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Dalai Lama',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Ricorda: non ottenere ciò che vuoi è, a volte, un meraviglioso colpo di fortuna.',
      'Remember that sometimes not getting what you want is a wonderful stroke of luck.',
      more: {'es': 'Recuerda: no conseguir lo que quieres es, a veces, un maravilloso golpe de suerte.', 'pt': 'Lembre-se: não conseguir o que você quer é, às vezes, um maravilhoso golpe de sorte.', 'fr': 'Souvenez-vous : ne pas obtenir ce que l\'on veut est parfois un merveilleux coup de chance.'},
    ),
  ),
  Pillola(
    id: 'c69',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Steve Jobs',
    testo: LText(
      'L\'unico modo di fare un gran lavoro è amare quello che fai.',
      'The only way to do great work is to love what you do.',
      more: {'es': 'La única manera de hacer un gran trabajo es amar lo que haces.', 'pt': 'O único jeito de fazer um grande trabalho é amar o que você faz.', 'fr': 'La seule façon de faire du bon travail est d\'aimer ce que l\'on fait.'},
    ),
  ),
  Pillola(
    id: 'c70',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La fortuna è ciò che accade quando la preparazione incontra l\'occasione.',
      'Luck is what happens when preparation meets opportunity.',
      more: {'es': 'La suerte es lo que ocurre cuando la preparación se encuentra con la ocasión.', 'pt': 'A sorte é o que acontece quando o preparo encontra a oportunidade.', 'fr': 'La chance, c\'est ce qui arrive quand la préparation rencontre l\'occasion.'},
    ),
  ),
  Pillola(
    id: 'c71',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Walt Whitman',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Tieni il viso rivolto al sole e le ombre cadranno dietro di te.',
      'Keep your face always toward the sunshine, and shadows will fall behind you.',
      more: {'es': 'Mantén el rostro hacia el sol y las sombras caerán detrás de ti.', 'pt': 'Mantenha o rosto voltado para o sol e as sombras cairão atrás de você.', 'fr': 'Gardez le visage tourné vers le soleil et les ombres tomberont derrière vous.'},
    ),
  ),
  Pillola(
    id: 'c72',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Ralph Waldo Emerson',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'L\'unica persona che sei destinato a diventare è quella che decidi di essere.',
      'The only person you are destined to become is the person you decide to be.',
      more: {'es': 'La única persona que estás destinado a ser es aquella que decides ser.', 'pt': 'A única pessoa que você está destinado a ser é aquela que você decide ser.', 'fr': 'La seule personne que vous êtes destiné à devenir est celle que vous décidez d\'être.'},
    ),
  ),
  Pillola(
    id: 'c73',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Seneca',
    fonte: LText('Lettere a Lucilio', 'Letters to Lucilius'),
    testo: LText(
      'Se un uomo non sa verso quale porto è diretto, nessun vento gli è favorevole.',
      'If a man knows not to which port he sails, no wind is favourable.',
      more: {'es': 'Si un hombre no sabe hacia qué puerto se dirige, ningún viento le es favorable.', 'pt': 'Se um homem não sabe para qual porto se dirige, nenhum vento lhe é favorável.', 'fr': 'Si un homme ne sait vers quel port il navigue, aucun vent ne lui est favorable.'},
    ),
  ),
  Pillola(
    id: 'c74',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Muhammad Ali',
    testo: LText(
      'Non contare i giorni: fai in modo che i giorni contino.',
      'Don\'t count the days; make the days count.',
      more: {'es': 'No cuentes los días: haz que los días cuenten.', 'pt': 'Não conte os dias: faça com que os dias contem.', 'fr': 'Ne comptez pas les jours : faites que les jours comptent.'},
    ),
  ),
  Pillola(
    id: 'c75',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Will Durant',
    fonte: LText('su Aristotele', 'on Aristotle'),
    testo: LText(
      'Siamo ciò che facciamo ripetutamente. L\'eccellenza, quindi, non è un atto ma un\'abitudine.',
      'We are what we repeatedly do. Excellence, then, is not an act but a habit.',
      more: {'es': 'Somos lo que hacemos repetidamente. La excelencia, entonces, no es un acto sino un hábito.', 'pt': 'Somos o que fazemos repetidamente. A excelência, portanto, não é um ato, mas um hábito.', 'fr': 'Nous sommes ce que nous faisons de façon répétée. L\'excellence n\'est donc pas un acte, mais une habitude.'},
    ),
  ),
  Pillola(
    id: 'c76',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Albert Einstein',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'La creatività è l\'intelligenza che si diverte.',
      'Creativity is intelligence having fun.',
      more: {'es': 'La creatividad es la inteligencia divirtiéndose.', 'pt': 'A criatividade é a inteligência se divertindo.', 'fr': 'La créativité, c\'est l\'intelligence qui s\'amuse.'},
    ),
  ),
  Pillola(
    id: 'c77',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Maya Angelou',
    testo: LText(
      'Le persone dimenticheranno ciò che hai detto, ma non dimenticheranno mai come le hai fatte sentire.',
      'People will forget what you said, but they will never forget how you made them feel.',
      more: {'es': 'La gente olvidará lo que dijiste, pero nunca olvidará cómo la hiciste sentir.', 'pt': 'As pessoas esquecerão o que você disse, mas nunca esquecerão como você as fez sentir.', 'fr': 'Les gens oublieront ce que vous avez dit, mais ils n\'oublieront jamais ce que vous leur avez fait ressentir.'},
    ),
  ),
  Pillola(
    id: 'c78',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Charlie Chaplin',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Un giorno senza un sorriso è un giorno perso.',
      'A day without a smile is a day wasted.',
      more: {'es': 'Un día sin una sonrisa es un día perdido.', 'pt': 'Um dia sem um sorriso é um dia perdido.', 'fr': 'Un jour sans sourire est un jour perdu.'},
    ),
  ),
  Pillola(
    id: 'c79',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Mark Twain',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Tra vent\'anni sarai più deluso dalle cose che non hai fatto che da quelle che hai fatto.',
      'Twenty years from now you will be more disappointed by the things you didn\'t do than by the ones you did.',
      more: {'es': 'Dentro de veinte años estarás más decepcionado por las cosas que no hiciste que por las que hiciste.', 'pt': 'Daqui a vinte anos você estará mais decepcionado com as coisas que não fez do que com as que fez.', 'fr': 'Dans vingt ans, vous serez plus déçu par les choses que vous n\'avez pas faites que par celles que vous avez faites.'},
    ),
  ),
  Pillola(
    id: 'c80',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Mark Twain',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Il segreto per andare avanti è iniziare.',
      'The secret of getting ahead is getting started.',
      more: {'es': 'El secreto para salir adelante es empezar.', 'pt': 'O segredo para seguir em frente é começar.', 'fr': 'Le secret pour avancer, c\'est de commencer.'},
    ),
  ),
  Pillola(
    id: 'c81',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Accetta le cose a cui il destino ti lega, e ama le persone con cui il destino ti unisce: ma fallo con tutto il cuore.',
      'Accept the things to which fate binds you, and love the people with whom fate brings you together, but do so with all your heart.',
      more: {'es': 'Acepta las cosas a las que el destino te ata, y ama a las personas con las que el destino te une: pero hazlo con todo el corazón.', 'pt': 'Aceite as coisas às quais o destino o prende, e ame as pessoas com quem o destino o une: mas faça isso de todo o coração.', 'fr': 'Acceptez les choses auxquelles le destin vous lie, et aimez les personnes que le destin vous donne : mais faites-le de tout votre cœur.'},
    ),
  ),
  Pillola(
    id: 'c82',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Ralph Waldo Emerson',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Non andare dove porta il sentiero: vai dove il sentiero non c\'è ancora, e lascia una traccia.',
      'Do not go where the path may lead; go instead where there is no path and leave a trail.',
      more: {'es': 'No vayas por donde lleva el sendero: ve por donde aún no hay sendero, y deja una huella.', 'pt': 'Não vá por onde o caminho leva: vá onde ainda não há caminho, e deixe um rastro.', 'fr': 'N\'allez pas où le chemin mène : allez là où il n\'y a pas encore de chemin, et laissez une trace.'},
    ),
  ),
  Pillola(
    id: 'c83',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Antoine de Saint-Exupéry',
    fonte: LText('Il piccolo principe', 'The Little Prince'),
    testo: LText(
      'Tutti i grandi sono stati bambini una volta. Ma pochi se ne ricordano.',
      'All grown-ups were once children. But only few of them remember it.',
      more: {'es': 'Todas las personas mayores fueron niños alguna vez. Pero pocas lo recuerdan.', 'pt': 'Todos os grandes já foram crianças um dia. Mas poucos se lembram disso.', 'fr': 'Toutes les grandes personnes ont d\'abord été des enfants, mais peu d\'entre elles s\'en souviennent.'},
    ),
  ),
  Pillola(
    id: 'c84',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Oscar Wilde',
    fonte: LText('L\'anima dell\'uomo', 'The Soul of Man'),
    testo: LText(
      'Vivere è la cosa più rara al mondo. La maggior parte della gente esiste, e basta.',
      'To live is the rarest thing in the world. Most people exist, that is all.',
      more: {'es': 'Vivir es lo más raro del mundo. La mayoría de la gente existe, y nada más.', 'pt': 'Viver é a coisa mais rara do mundo. A maioria das pessoas apenas existe.', 'fr': 'Vivre est la chose la plus rare au monde. La plupart des gens se contentent d\'exister.'},
    ),
  ),
  Pillola(
    id: 'c85',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Dan Millman',
    fonte: LText('La via del guerriero di pace', 'Way of the Peaceful Warrior'),
    testo: LText(
      'Il segreto del cambiamento è mettere tutta l\'energia non nel combattere il vecchio, ma nel costruire il nuovo.',
      'The secret of change is to focus all of your energy not on fighting the old, but on building the new.',
      more: {'es': 'El secreto del cambio está en poner toda la energía no en combatir lo viejo, sino en construir lo nuevo.', 'pt': 'O segredo da mudança é pôr toda a energia não em combater o velho, mas em construir o novo.', 'fr': 'Le secret du changement est de mettre toute son énergie non pas à combattre l\'ancien, mais à construire le nouveau.'},
    ),
  ),
  Pillola(
    id: 'c86',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Oscar Wilde',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Sii te stesso: tutto il resto è già stato preso.',
      'Be yourself; everyone else is already taken.',
      more: {'es': 'Sé tú mismo: todo lo demás ya está cogido.', 'pt': 'Seja você mesmo: todo o resto já está ocupado.', 'fr': 'Soyez vous-même : tout le reste est déjà pris.'},
    ),
  ),
  Pillola(
    id: 'c87',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Detto zen',
    testo: LText(
      'Se cammini, cammina. Se siedi, siedi. Soprattutto, non tentennare.',
      'When walking, walk. When sitting, sit. Above all, don\'t wobble.',
      more: {'es': 'Si caminas, camina. Si te sientas, siéntate. Sobre todo, no titubees.', 'pt': 'Se você caminha, caminhe. Se você senta, sente. Acima de tudo, não vacile.', 'fr': 'Si vous marchez, marchez. Si vous êtes assis, soyez assis. Surtout, n\'hésitez pas.'},
    ),
  ),
  Pillola(
    id: 'c88',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Albert Einstein',
    fonte: LText('Lettera al figlio Eduard', 'Letter to his son Eduard'),
    testo: LText(
      'La vita è come andare in bicicletta: per restare in equilibrio devi continuare a muoverti.',
      'Life is like riding a bicycle. To keep your balance you must keep moving.',
      more: {'es': 'La vida es como ir en bicicleta: para mantener el equilibrio tienes que seguir moviéndote.', 'pt': 'A vida é como andar de bicicleta: para manter o equilíbrio você precisa continuar em movimento.', 'fr': 'La vie, c\'est comme une bicyclette : pour garder l\'équilibre, il faut continuer d\'avancer.'},
    ),
  ),
  Pillola(
    id: 'c89',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Lao Tzu',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Se sei depresso vivi nel passato, se sei ansioso vivi nel futuro, se sei in pace vivi nel presente.',
      'If you are depressed you are living in the past; if you are anxious you are living in the future; if you are at peace you are living in the present.',
      more: {'es': 'Si estás deprimido vives en el pasado, si estás ansioso vives en el futuro, si estás en paz vives en el presente.', 'pt': 'Se você está deprimido, vive no passado; se está ansioso, vive no futuro; se está em paz, vive no presente.', 'fr': 'Si vous êtes déprimé, vous vivez dans le passé ; si vous êtes anxieux, vous vivez dans le futur ; si vous êtes en paix, vous vivez dans le présent.'},
    ),
  ),
  Pillola(
    id: 'c90',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Proverbio africano',
    testo: LText(
      'Se vuoi andare veloce, vai da solo. Se vuoi andare lontano, vai insieme.',
      'If you want to go fast, go alone. If you want to go far, go together.',
      more: {'es': 'Si quieres ir rápido, ve solo. Si quieres llegar lejos, ve acompañado.', 'pt': 'Se quiser ir rápido, vá sozinho. Se quiser ir longe, vá acompanhado.', 'fr': 'Si vous voulez aller vite, allez seul. Si vous voulez aller loin, allez ensemble.'},
    ),
  ),
  Pillola(
    id: 'c91',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Eleanor Roosevelt',
    testo: LText(
      'Il futuro appartiene a chi crede nella bellezza dei propri sogni.',
      'The future belongs to those who believe in the beauty of their dreams.',
      more: {'es': 'El futuro pertenece a quienes creen en la belleza de sus sueños.', 'pt': 'O futuro pertence a quem acredita na beleza dos próprios sonhos.', 'fr': 'L\'avenir appartient à ceux qui croient en la beauté de leurs rêves.'},
    ),
  ),
  Pillola(
    id: 'c92',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Marco Aurelio',
    fonte: LText('Pensieri', 'Meditations'),
    testo: LText(
      'Concentrati sulla bellezza della vita. Guarda le stelle, e vediti correre con loro.',
      'Dwell on the beauty of life. Watch the stars, and see yourself running with them.',
      more: {'es': 'Céntrate en la belleza de la vida. Mira las estrellas, y verte corriendo con ellas.', 'pt': 'Concentre-se na beleza da vida. Olhe as estrelas, e veja-se correndo com elas.', 'fr': 'Concentrez-vous sur la beauté de la vie. Regardez les étoiles, et voyez-vous courir avec elles.'},
    ),
  ),
  Pillola(
    id: 'c93',
    tema: 'mattino',
    tipo: TipoPillola.classico,
    autore: 'Dolly Parton',
    fonte: LText('attribuita', 'attributed'),
    testo: LText(
      'Le tempeste fanno mettere agli alberi radici più profonde.',
      'Storms make trees take deeper roots.',
      more: {'es': 'Las tormentas hacen que los árboles echen raíces más profundas.', 'pt': 'As tempestades fazem as árvores criarem raízes mais fundas.', 'fr': 'Les tempêtes font pousser aux arbres des racines plus profondes.'},
    ),
  ),

  // ------------------------------------------ dai calendari filosofici 2026-2027: aforismi
  Pillola(
    id: 'o40',
    tema: 'mattino',
    testo: LText(
      'Il mattino ha l\'oro in bocca, se accogli il giorno con un sorriso.',
      'The early morning has gold in its mouth, if you greet the day with a smile.',
      more: {'es': 'A quien madruga la mañana le regala oro, si recibes el día con una sonrisa.', 'pt': 'A manhã tem ouro na boca, se você receber o dia com um sorriso.', 'fr': 'Le matin a de l\'or en bouche, si vous accueillez le jour avec un sourire.'},
    ),
  ),
  Pillola(
    id: 'o41',
    tema: 'mattino',
    testo: LText(
      'Ogni giorno è un nuovo inizio. Fai un respiro profondo e ricomincia.',
      'Every day is a new beginning. Take a deep breath and start again.',
      more: {'es': 'Cada día es un nuevo comienzo. Respira hondo y vuelve a empezar.', 'pt': 'Cada dia é um novo começo. Respire fundo e recomece.', 'fr': 'Chaque jour est un nouveau départ. Prenez une grande respiration et recommencez.'},
    ),
  ),
  Pillola(
    id: 'o42',
    tema: 'mattino',
    testo: LText(
      'La calma è la virtù dei forti.',
      'Calm is the virtue of the strong.',
      more: {'es': 'La calma es la virtud de los fuertes.', 'pt': 'A calma é a virtude dos fortes.', 'fr': 'Le calme est la vertu des forts.'},
    ),
  ),
  Pillola(
    id: 'o43',
    tema: 'mattino',
    testo: LText(
      'Trova la bellezza nelle piccole cose.',
      'Find beauty in the small things.',
      more: {'es': 'Encuentra la belleza en las cosas pequeñas.', 'pt': 'Encontre a beleza nas coisas pequenas.', 'fr': 'Trouvez la beauté dans les petites choses.'},
    ),
  ),
  Pillola(
    id: 'o44',
    tema: 'mattino',
    testo: LText(
      'Un piccolo pensiero positivo al mattino può cambiare l\'intera giornata.',
      'One small positive thought in the morning can change the whole day.',
      more: {'es': 'Un pequeño pensamiento positivo por la mañana puede cambiar el día entero.', 'pt': 'Um pequeno pensamento positivo de manhã pode mudar o dia inteiro.', 'fr': 'Une petite pensée positive le matin peut changer toute la journée.'},
    ),
  ),
  Pillola(
    id: 'o45',
    tema: 'mattino',
    testo: LText(
      'Fai spazio alle cose che ti fanno sentire vivo.',
      'Make room for the things that make you feel alive.',
      more: {'es': 'Haz sitio a las cosas que te hacen sentir vivo.', 'pt': 'Abra espaço para as coisas que fazem você se sentir vivo.', 'fr': 'Faites de la place aux choses qui vous font sentir vivant.'},
    ),
  ),
  Pillola(
    id: 'o46',
    tema: 'mattino',
    testo: LText(
      'Circondati di persone che alimentano la tua luce, non la tua ombra.',
      'Surround yourself with people who feed your light, not your shadow.',
      more: {'es': 'Rodéate de personas que alimenten tu luz, no tu sombra.', 'pt': 'Cerque-se de pessoas que alimentam a sua luz, não a sua sombra.', 'fr': 'Entourez-vous de personnes qui nourrissent votre lumière, pas votre ombre.'},
    ),
  ),
  Pillola(
    id: 'o47',
    tema: 'mattino',
    testo: LText(
      'Sii gentile con te stesso, oggi.',
      'Be kind to yourself, today.',
      more: {'es': 'Sé amable contigo mismo, hoy.', 'pt': 'Seja gentil com você mesmo, hoje.', 'fr': 'Soyez bienveillant envers vous-même, aujourd\'hui.'},
    ),
  ),
  Pillola(
    id: 'o48',
    tema: 'mattino',
    testo: LText(
      'Fai oggi qualcosa per cui il te stesso di domani ti ringrazierà.',
      'Do something today that your future self will thank you for.',
      more: {'es': 'Haz hoy algo por lo que el tú de mañana te dé las gracias.', 'pt': 'Faça hoje algo pelo qual o você de amanhã vá agradecer.', 'fr': 'Faites aujourd\'hui quelque chose dont le vous de demain vous remerciera.'},
    ),
  ),
  Pillola(
    id: 'o49',
    tema: 'mattino',
    testo: LText(
      'Accetta ciò che è, lascia andare ciò che era, abbi fiducia in ciò che sarà.',
      'Accept what is, let go of what was, have faith in what will be.',
      more: {'es': 'Acepta lo que es, suelta lo que fue, confía en lo que será.', 'pt': 'Aceite o que é, solte o que foi, confie no que será.', 'fr': 'Acceptez ce qui est, laissez aller ce qui était, ayez confiance en ce qui sera.'},
    ),
  ),
  Pillola(
    id: 'o50',
    tema: 'mattino',
    testo: LText(
      'Più sei grato, più bellezza vedrai.',
      'The more grateful you are, the more beauty you will see.',
      more: {'es': 'Cuanto más agradecido estés, más belleza verás.', 'pt': 'Quanto mais grato você for, mais beleza vai ver.', 'fr': 'Plus vous êtes reconnaissant, plus vous verrez de beauté.'},
    ),
  ),
  Pillola(
    id: 'o51',
    tema: 'mattino',
    testo: LText(
      'Le cose migliori della vita non sono cose.',
      'The best things in life are not things.',
      more: {'es': 'Las mejores cosas de la vida no son cosas.', 'pt': 'As melhores coisas da vida não são coisas.', 'fr': 'Les meilleures choses de la vie ne sont pas des choses.'},
    ),
  ),
  Pillola(
    id: 'o52',
    tema: 'mattino',
    testo: LText(
      'Sii fiero di quanto sei arrivato lontano, e abbi fiducia in quanto lontano puoi ancora arrivare.',
      'Be proud of how far you have come, and have faith in how far you can still go.',
      more: {'es': 'Siéntete orgulloso de lo lejos que has llegado, y confía en lo lejos que aún puedes llegar.', 'pt': 'Tenha orgulho de quão longe você chegou, e confie em quão longe ainda pode ir.', 'fr': 'Soyez fier du chemin parcouru, et confiant dans celui qu\'il vous reste à parcourir.'},
    ),
  ),
  Pillola(
    id: 'o53',
    tema: 'mattino',
    testo: LText(
      'Coltiva la gentilezza nel tuo cuore.',
      'Cultivate kindness in your heart.',
      more: {'es': 'Cultiva la amabilidad en tu corazón.', 'pt': 'Cultive a gentileza no seu coração.', 'fr': 'Cultivez la bienveillance dans votre cœur.'},
    ),
  ),
  Pillola(
    id: 'o54',
    tema: 'mattino',
    testo: LText(
      'Concentrati sul presente: è l\'unico momento che hai.',
      'Focus on the present: it is the only moment you have.',
      more: {'es': 'Céntrate en el presente: es el único momento que tienes.', 'pt': 'Concentre-se no presente: é o único momento que você tem.', 'fr': 'Concentrez-vous sur le présent : c\'est le seul instant que vous ayez.'},
    ),
  ),
  Pillola(
    id: 'o55',
    tema: 'mattino',
    testo: LText(
      'Non c\'è fretta: le cose belle richiedono tempo.',
      'There is no hurry: beautiful things take time.',
      more: {'es': 'No hay prisa: las cosas bonitas necesitan tiempo.', 'pt': 'Não há pressa: as coisas boas pedem tempo.', 'fr': 'Rien ne presse : les belles choses demandent du temps.'},
    ),
  ),
  Pillola(
    id: 'o56',
    tema: 'mattino',
    testo: LText(
      'Sorridi allo specchio: è il primo passo per cambiare l\'energia della giornata.',
      'Smile at the mirror: it is the first step to changing the energy of your day.',
      more: {'es': 'Sonríe al espejo: es el primer paso para cambiar la energía del día.', 'pt': 'Sorria para o espelho: é o primeiro passo para mudar a energia do dia.', 'fr': 'Souriez-vous dans le miroir : c\'est le premier pas pour changer l\'énergie de la journée.'},
    ),
  ),
  Pillola(
    id: 'o57',
    tema: 'mattino',
    testo: LText(
      'Accogli la giornata con il cuore aperto e la mente pronta a meravigliarsi.',
      'Welcome the day with an open heart and a mind ready to wonder.',
      more: {'es': 'Recibe el día con el corazón abierto y la mente dispuesta a asombrarse.', 'pt': 'Receba o dia de coração aberto e com a mente pronta para se encantar.', 'fr': 'Accueillez la journée le cœur ouvert et l\'esprit prêt à s\'émerveiller.'},
    ),
  ),
  Pillola(
    id: 'o58',
    tema: 'mattino',
    testo: LText(
      'Il successo è fare piccoli passi avanti, ogni singolo giorno.',
      'Success is taking small steps forward, every single day.',
      more: {'es': 'El éxito es dar pequeños pasos adelante, cada día.', 'pt': 'O sucesso é dar pequenos passos à frente, todo santo dia.', 'fr': 'La réussite, c\'est faire de petits pas en avant, chaque jour.'},
    ),
  ),
  Pillola(
    id: 'o59',
    tema: 'mattino',
    testo: LText(
      'Coltiva la pazienza: è la chiave che apre tutte le porte del benessere.',
      'Cultivate patience: it is the key that opens every door to well-being.',
      more: {'es': 'Cultiva la paciencia: es la llave que abre todas las puertas del bienestar.', 'pt': 'Cultive a paciência: é a chave que abre todas as portas do bem-estar.', 'fr': 'Cultivez la patience : c\'est la clé qui ouvre toutes les portes du bien-être.'},
    ),
  ),
  Pillola(
    id: 'o60',
    tema: 'mattino',
    testo: LText(
      'Ciò che è per te troverà la strada per raggiungerti.',
      'What is meant for you will find its way to you.',
      more: {'es': 'Lo que es para ti encontrará el camino para llegarte.', 'pt': 'O que é para você vai encontrar o caminho até você.', 'fr': 'Ce qui est pour vous trouvera le chemin pour vous rejoindre.'},
    ),
  ),
  Pillola(
    id: 'o61',
    tema: 'mattino',
    testo: LText(
      'La luce del mattino ci ricorda che possiamo sempre ricominciare.',
      'The morning light reminds us that we can always begin again.',
      more: {'es': 'La luz de la mañana nos recuerda que siempre podemos volver a empezar.', 'pt': 'A luz da manhã nos lembra de que sempre podemos recomeçar.', 'fr': 'La lumière du matin nous rappelle que l\'on peut toujours recommencer.'},
    ),
  ),
  Pillola(
    id: 'o62',
    tema: 'mattino',
    testo: LText(
      'La pace interiore comincia quando decidi di non lasciare che un\'altra persona o un evento controlli le tue emozioni.',
      'Inner peace begins the moment you decide not to let another person or event control your emotions.',
      more: {'es': 'La paz interior empieza cuando decides no dejar que otra persona o un suceso controlen tus emociones.', 'pt': 'A paz interior começa quando você decide não deixar que outra pessoa ou um acontecimento controle as suas emoções.', 'fr': 'La paix intérieure commence quand vous décidez de ne plus laisser une personne ou un événement contrôler vos émotions.'},
    ),
  ),
  Pillola(
    id: 'o63',
    tema: 'mattino',
    testo: LText(
      'Fidati del processo: ogni giorno ti stai avvicinando.',
      'Trust the process: every day you are getting closer.',
      more: {'es': 'Confía en el proceso: cada día estás más cerca.', 'pt': 'Confie no processo: a cada dia você está mais perto.', 'fr': 'Faites confiance au processus : chaque jour vous rapproche du but.'},
    ),
  ),
  Pillola(
    id: 'o64',
    tema: 'mattino',
    testo: LText(
      'Oggi è un giorno perfetto per iniziare a essere felici.',
      'Today is a perfect day to start being happy.',
      more: {'es': 'Hoy es un día perfecto para empezar a ser feliz.', 'pt': 'Hoje é um dia perfeito para começar a ser feliz.', 'fr': 'Aujourd\'hui est un jour parfait pour commencer à être heureux.'},
    ),
  ),
  Pillola(
    id: 'o65',
    tema: 'mattino',
    testo: LText(
      'La vita ti riserva sempre sorprese: impara a coglierne il lato migliore.',
      'Life always has surprises in store: learn to see their best side.',
      more: {'es': 'La vida siempre te guarda sorpresas: aprende a quedarte con su mejor cara.', 'pt': 'A vida sempre reserva surpresas: aprenda a ver o lado bom delas.', 'fr': 'La vie vous réserve toujours des surprises : apprenez à en saisir le meilleur côté.'},
    ),
  ),
  Pillola(
    id: 'o66',
    tema: 'mattino',
    testo: LText(
      'Ogni risveglio è un nuovo inizio e una nuova occasione per fare ciò che ami.',
      'Every awakening is a new beginning and a new chance to do what you love.',
      more: {'es': 'Cada despertar es un nuevo comienzo y una nueva ocasión para hacer lo que amas.', 'pt': 'Cada despertar é um novo começo e uma nova chance de fazer o que você ama.', 'fr': 'Chaque réveil est un nouveau départ et une nouvelle occasion de faire ce que vous aimez.'},
    ),
  ),
  Pillola(
    id: 'o67',
    tema: 'mattino',
    testo: LText(
      'Rendi la gentilezza un\'abitudine quotidiana.',
      'Make kindness a daily habit.',
      more: {'es': 'Haz de la amabilidad un hábito diario.', 'pt': 'Faça da gentileza um hábito diário.', 'fr': 'Faites de la bienveillance une habitude quotidienne.'},
    ),
  ),
  Pillola(
    id: 'o68',
    tema: 'mattino',
    testo: LText(
      'Fai le cose con amore, e il resto seguirà.',
      'Do things with love, and the rest will follow.',
      more: {'es': 'Haz las cosas con amor, y lo demás vendrá solo.', 'pt': 'Faça as coisas com amor, e o resto vem junto.', 'fr': 'Faites les choses avec amour, et le reste suivra.'},
    ),
  ),
  Pillola(
    id: 'o69',
    tema: 'mattino',
    testo: LText(
      'Sii la ragione per cui qualcuno sorride, oggi.',
      'Be the reason someone smiles today.',
      more: {'es': 'Sé el motivo por el que alguien sonríe, hoy.', 'pt': 'Seja o motivo pelo qual alguém sorri, hoje.', 'fr': 'Soyez la raison pour laquelle quelqu\'un sourit, aujourd\'hui.'},
    ),
  ),
  Pillola(
    id: 'o70',
    tema: 'mattino',
    testo: LText(
      'Trova la pace dentro di te e tutto il resto andrà al suo posto.',
      'Find peace within and everything else will fall into place.',
      more: {'es': 'Encuentra la paz dentro de ti y todo lo demás se pondrá en su sitio.', 'pt': 'Encontre a paz dentro de você e todo o resto se ajeita.', 'fr': 'Trouvez la paix en vous et tout le reste se mettra en place.'},
    ),
  ),
  Pillola(
    id: 'o71',
    tema: 'mattino',
    testo: LText(
      'La vita è un dono: non dimenticarlo mai.',
      'Life is a gift: never forget it.',
      more: {'es': 'La vida es un regalo: no lo olvides nunca.', 'pt': 'A vida é um presente: nunca se esqueça disso.', 'fr': 'La vie est un cadeau : ne l\'oubliez jamais.'},
    ),
  ),
];

/// Pillola del giorno: cambia ogni giorno, uguale per tutti.
Pillola pillolaDelGiorno([DateTime? now]) {
  final d = now ?? DateTime.now();
  final giorno = d.difference(DateTime(d.year, 1, 1)).inDays;
  return pillole[(giorno + d.year) % pillole.length];
}
