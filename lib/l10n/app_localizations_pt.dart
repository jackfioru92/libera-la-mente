// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Oasi';

  @override
  String get mixerTitle => 'Mixer de sons';

  @override
  String get mixerSubtitle =>
      'Sons gerados e livres de direitos: funcionam sem internet e com a tela apagada, até junto com um vídeo.';

  @override
  String get mixerCardDesc =>
      'Chuva, fogo, vento, ruído branco: monte o seu fundo sonoro';

  @override
  String get mixerClear => 'Zerar';

  @override
  String get mixerPlay => 'Iniciar o mixer';

  @override
  String get mixerStop => 'Parar o mixer';

  @override
  String get mixerActive => 'Mixer ligado';

  @override
  String get mixerRain => 'Chuva';

  @override
  String get mixerFire => 'Fogo';

  @override
  String get mixerWind => 'Vento';

  @override
  String get mixerWhite => 'Ruído branco';

  @override
  String get mixerPink => 'Ruído rosa';

  @override
  String get mixerBrown => 'Ruído marrom';

  @override
  String get presetNightRain => 'Chuva da noite';

  @override
  String get presetFireplace => 'Lareira';

  @override
  String get presetDeepSleep => 'Sono profundo';

  @override
  String get presetStorm => 'Temporal';

  @override
  String get supportTitle => 'Te ajudou?';

  @override
  String get welcomeTagline =>
      'Um minuto para acalmar a mente: respiração quadrada, uma pílula por dia, sons para dormir.';

  @override
  String get welcomeIndie =>
      'O Oasi é um projeto independente, feito por uma pessoa só. É grátis, para sempre, sem anúncios e sem conta, e vai continuar assim. Se te faz bem, uma pequena contribuição — do tamanho que você quiser — ajuda a cobrir os custos. E se não, tudo bem do mesmo jeito.';

  @override
  String get continueFree => 'Continuar de graça';

  @override
  String get last4Weeks => 'Últimas 4 semanas';

  @override
  String get weekdayLetters => 'STQQSSD';

  @override
  String get tabToday => 'Hoje';

  @override
  String get tabBreathe => 'Respire';

  @override
  String get tabListen => 'Ouça';

  @override
  String get tabOasis => 'Diário';

  @override
  String get greetingNight => 'Boa noite';

  @override
  String get greetingMorning => 'Bom dia';

  @override
  String get greetingAfternoon => 'Boa tarde';

  @override
  String get greetingEvening => 'Boa noite';

  @override
  String get howDoYouFeel => 'Como você está?';

  @override
  String get quickStart => 'Desligue a mente';

  @override
  String get quickStartHint =>
      'Um toque: uma cena, respiração quadrada e um som ao acaso.';

  @override
  String get moodAnxious => 'Ansioso';

  @override
  String get moodSleepless => 'Sem sono';

  @override
  String get moodOverloaded => 'Sobrecarregado';

  @override
  String get moodRestless => 'Agitado';

  @override
  String get moodLow => 'Para baixo';

  @override
  String get moodDistracted => 'Disperso';

  @override
  String get pillSave => 'Salvar';

  @override
  String get pillUnsave => 'Tirar dos salvos';

  @override
  String get pillCopy => 'Copiar';

  @override
  String get pillCopied => 'Pílula copiada';

  @override
  String get pillAnother => 'Outra';

  @override
  String inspiredBy(String source) {
    return 'Inspirada em $source';
  }

  @override
  String get yourPill => 'A sua pílula';

  @override
  String get phaseInhale => 'Inspire';

  @override
  String get phaseHold => 'Segure';

  @override
  String get phaseExhale => 'Expire';

  @override
  String get ready => 'Pronto';

  @override
  String get labelSide => 'Lado';

  @override
  String get labelMinutes => 'Minutos';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String get noTimeLimit => 'Sem limite de tempo';

  @override
  String sessionOf(int minutes) {
    return 'Sessão de $minutes min';
  }

  @override
  String cycleElapsed(int cycle, String time) {
    return 'Ciclo $cycle · $time';
  }

  @override
  String cycleRemaining(int cycle, String time) {
    return 'Ciclo $cycle · faltam $time';
  }

  @override
  String get sessionCompletedTitle => 'Sessão concluída';

  @override
  String sessionCompletedBody(int cycles, int minutes) {
    return '$cycles ciclos em $minutes min.\nFique mais um instante com essa respiração.';
  }

  @override
  String get thanks => 'Obrigado';

  @override
  String get soundButton => 'Som';

  @override
  String get start => 'Começar';

  @override
  String get stop => 'Parar';

  @override
  String get listenSubtitle =>
      'Sons ASMR do YouTube, separados por categoria. Continuam tocando enquanto você respira.';

  @override
  String videoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos',
      one: '1 vídeo',
    );
    return '$_temp0';
  }

  @override
  String get noVideosHere => 'Nenhum vídeo aqui.';

  @override
  String get removeVideoTitle => 'Remover este vídeo?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Remover';

  @override
  String get chooseSound => 'Escolha um som';

  @override
  String get favAdd => 'Adicionar aos favoritos';

  @override
  String get favRemove => 'Tirar dos favoritos';

  @override
  String get catBarber => 'ASMR Barbearia';

  @override
  String get catBarberDesc => 'Tesoura, navalha, pincel de barba';

  @override
  String get catJapan => 'Barbearia japonesa';

  @override
  String get catJapanDesc => 'Navalha, tesoura e massagem à moda antiga';

  @override
  String get catCrickets => 'Noite de verão';

  @override
  String get catCricketsDesc => 'Grilos e fogueira';

  @override
  String get catTrain => 'Viagem de trem';

  @override
  String get catTrainDesc => 'O ritmo dos trilhos, de noite';

  @override
  String get catHouse => 'ASMR Limpeza da casa';

  @override
  String get catHouseDesc => 'Escovas, esponjas, tarefas em silêncio';

  @override
  String get catShoes => 'ASMR Cuidado dos sapatos';

  @override
  String get catShoesDesc => 'Engraxar e restaurar sapatos';

  @override
  String get catWhite => 'Ruído branco';

  @override
  String get catWhiteDesc => 'Branco e marrom: cobrem tudo';

  @override
  String get catFire => 'Fogo crepitando';

  @override
  String get catFireDesc => 'Uma lareira acesa, a lenha estalando';

  @override
  String get catRain => 'Chuva';

  @override
  String get catRainDesc => 'Chuva na janela, sem trovões';

  @override
  String get catStorm => 'Temporal';

  @override
  String get catStormDesc => 'Chuva e trovões ao longe';

  @override
  String get catWaves => 'Ondas do mar';

  @override
  String get catWavesDesc => 'O mar de noite, lento e constante';

  @override
  String get catForest => 'Floresta';

  @override
  String get catForestDesc => 'Pássaros, riachos, vento entre as folhas';

  @override
  String get catWhispers => 'Sussurros (ITA)';

  @override
  String get catWhispersDesc => 'Sussurros em italiano para dormir';

  @override
  String get catKeyboard => 'Teclado e tapping';

  @override
  String get catKeyboardDesc => 'Teclas mecânicas, tapping lento';

  @override
  String get catPages => 'Páginas de livro';

  @override
  String get catPagesDesc => 'Papel sendo folheado, livros antigos';

  @override
  String get catCat => 'Ronronar de gato';

  @override
  String get catCatDesc => 'Um gato ronronando, por horas';

  @override
  String get catLofi => 'Rádio lo-fi';

  @override
  String get catLofiDesc => 'Batidas lentas para estudar ou dormir';

  @override
  String get catMine => 'Meus vídeos';

  @override
  String get catMineDesc => 'Links do YouTube que você adicionou';

  @override
  String get sceneDawn => 'Amanhecer lento';

  @override
  String get sceneRain => 'Chuva na janela';

  @override
  String get sceneForest => 'Floresta na neblina';

  @override
  String get sceneNight => 'Noite estrelada';

  @override
  String get sceneOcean => 'Mar calmo';

  @override
  String get sceneLavender => 'Campo de lavanda';

  @override
  String get sceneColors => 'Cores';

  @override
  String get scenePhoto => 'Foto';

  @override
  String get sceneScaricate => 'Extra';

  @override
  String sleepsIn(String time) {
    return 'Para em $time';
  }

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String get sleepTimerTooltip => 'Timer para dormir';

  @override
  String get sleepOff => 'Desligado';

  @override
  String nMinutes(int n) {
    return '$n minutos';
  }

  @override
  String get oneHour => '1 hora';

  @override
  String get oneHourHalf => '1 hora e meia';

  @override
  String get close => 'Fechar';

  @override
  String get oasisTitle => 'Meu diário';

  @override
  String get statSessions => 'sessões';

  @override
  String get statMinutes => 'minutos';

  @override
  String get statStreak => 'dias seguidos';

  @override
  String get savedPills => 'Pílulas salvas';

  @override
  String get savedPillsHint =>
      'Toque no coração de uma pílula para encontrá-la aqui.';

  @override
  String get myPills => 'Minhas pílulas';

  @override
  String get add => 'Adicionar';

  @override
  String get myPillsHint =>
      'Escreva uma frase sua ou uma citação de um livro que você gosta: ela entra no rodízio de «Outra».';

  @override
  String get favSounds => 'Sons favoritos';

  @override
  String get favSoundsHint =>
      'Os sons que você marcar com o coração aparecem aqui.';

  @override
  String get myVideos => 'Meus vídeos';

  @override
  String get addLink => 'Adicionar link';

  @override
  String get myVideosHint =>
      'Cole um link do YouTube: o vídeo entra na biblioteca e no seletor de sons da tela Respire.';

  @override
  String get sleepTimer => 'Timer para dormir';

  @override
  String get sleepTimerHint =>
      'Quando você põe um som, ele para sozinho depois desse tempo.';

  @override
  String get favScene => 'Cena favorita';

  @override
  String get vibration => 'Vibração';

  @override
  String get vibrationTitle => 'Um toque a cada mudança de fase';

  @override
  String get vibrationSubtitle => 'Assim você respira de olhos fechados.';

  @override
  String get voiceGuide => 'Guia de voz';

  @override
  String get voiceGuideTitle => 'Diz cada fase em voz alta';

  @override
  String get voiceGuideSubtitle =>
      'Inspire, segure, expire: sem precisar olhar a tela.';

  @override
  String get hapticsOn => 'Vibração ligada';

  @override
  String get hapticsOff => 'Vibração desligada';

  @override
  String get voiceOn => 'Guia de voz ligado';

  @override
  String get voiceOff => 'Guia de voz desligado';

  @override
  String get chooseVoice => 'Escolha a voz';

  @override
  String get voiceAuto => 'Automática (a melhor neste celular)';

  @override
  String get voiceQualityPremium => 'Premium';

  @override
  String get voiceQualityEnhanced => 'Melhorada';

  @override
  String get voiceQualityBase => 'Básica';

  @override
  String get voiceHintIos =>
      'Vozes mais naturais: Ajustes › Acessibilidade › Conteúdo Falado › Vozes › Português, baixe uma voz Premium ou Melhorada.';

  @override
  String get voiceHintAndroid =>
      'Vozes mais naturais: Configurações › Sistema › Idiomas › Conversão de texto em voz › Google, baixe a voz em alta qualidade.';

  @override
  String get voiceNone => 'Nenhuma voz encontrada para este idioma.';

  @override
  String get voiceClipsInUse =>
      'Em uso: voz gravada (clipes que vêm com o app). As vozes do sistema abaixo só são usadas nas frases sem clipe.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get info => 'Sobre';

  @override
  String get infoText =>
      'O Oasi é grátis, sem conta e sem anúncios. Nenhum dado sai do seu celular.\n\nOs sons são vídeos do YouTube incorporados com o player oficial: continuam sendo propriedade de seus criadores. As pílulas marcadas como «inspirada em» parafraseiam as ideias dos livros citados; não são citações literais.';

  @override
  String get buyMeCoffee => 'Me pague um café';

  @override
  String get donateHint =>
      'Se o app te ajuda, um café me ajuda a mantê-lo grátis e sem anúncios.';

  @override
  String get contactMe => 'Me escreva';

  @override
  String get newPill => 'Nova pílula';

  @override
  String get pillTextHint => 'O texto da pílula';

  @override
  String get pillSourceHint => 'Fonte (opcional): livro, autor…';

  @override
  String get save => 'Salvar';

  @override
  String get addYoutubeVideo => 'Adicionar vídeo do YouTube';

  @override
  String get youtubeLinkHint => 'https://youtu.be/… ou o ID';

  @override
  String get category => 'Categoria';

  @override
  String get linkNotRecognized => 'Link do YouTube não reconhecido';

  @override
  String get addedNoTitle =>
      'Adicionado (título indisponível: confira se o vídeo pode ser incorporado)';

  @override
  String addedWithTitle(String title) {
    return 'Adicionado: $title';
  }

  @override
  String get segnalaTitolo => 'Algo não está funcionando?';

  @override
  String get segnalaHint =>
      'Me escreva: quem responde sou eu, não um atendimento. Se for um defeito, eu conserto.';

  @override
  String get segnalaAzione => 'Relatar um problema';

  @override
  String get segnalaOggetto => 'Oasi — algo não está certo';

  @override
  String get segnalaInvito =>
      'Me conte o que aconteceu: o que você estava fazendo e o que esperava em vez disso. Quanto mais preciso, mais rápido eu conserto.';

  @override
  String get segnalaAmbiente => 'Enviado de';

  @override
  String segnalaNoMail(Object email) {
    return 'Nenhum app de e-mail neste celular. Me escreva em $email';
  }

  @override
  String get voiceNoneAiuto =>
      'Me diga de qual idioma você precisa: vou tentar fazer funcionar.';

  @override
  String get packsOpen => 'Adicionar sons e cenários';

  @override
  String get packsOpenHint =>
      'Tigela tibetana, gongo, cenários do Oriente: baixam à parte, quando você quiser.';

  @override
  String get packsTitle => 'Sons e cenários';

  @override
  String get packsSubtitle =>
      'Conteúdo extra, fora do app: só baixa se você quiser, assim quem não quer não carrega junto. É grátis como todo o resto.';

  @override
  String get packsDownload => 'Baixar';

  @override
  String get packsDownloading => 'Baixando…';

  @override
  String get packsInstalled => 'No telefone';

  @override
  String get packsRemove => 'Remover';

  @override
  String packsRemoveTitle(String nome) {
    return 'Remover «$nome»?';
  }

  @override
  String get packsRemoveBody =>
      'Os arquivos são apagados do telefone. Você pode baixá-los de novo quando quiser.';

  @override
  String packsSize(String mb) {
    return '$mb MB';
  }

  @override
  String get packsErrorNet =>
      'Não consegui baixar. Verifique a conexão e tente de novo.';

  @override
  String get packsErrorCheck => 'O arquivo chegou danificado. Tente de novo.';

  @override
  String get packsErrorDisk => 'Não há espaço suficiente no telefone.';

  @override
  String get packsRetry => 'Tentar de novo';

  @override
  String get packsWhereSounds => 'Entram no mixer, na aba Escute.';

  @override
  String get packsWhereScenes => 'Entram entre os cenários, na aba Respire.';

  @override
  String packsDone(String nome) {
    return '«$nome» está no telefone.';
  }

  @override
  String get packsThanksTitle => 'Obrigado';

  @override
  String packsThanksBody(String nome) {
    return '«$nome» já está no seu telefone e é seu: este painel não desbloqueia nada, é só um obrigado. Faço o Oasi sozinho, no tempo livre, e ele continua grátis e sem publicidade. Se quiser, me pague um café.';
  }

  @override
  String get packsSkip => 'Pular';
}
