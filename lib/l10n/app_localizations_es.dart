// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Oasi';

  @override
  String get mixerTitle => 'Mezclador de sonidos';

  @override
  String get mixerSubtitle =>
      'Sonidos generados y libres de derechos: funcionan sin conexión y con la pantalla apagada, incluso junto a un vídeo.';

  @override
  String get mixerCardDesc =>
      'Lluvia, fuego, viento, ruido blanco: crea tu propio fondo';

  @override
  String get mixerClear => 'Restablecer';

  @override
  String get mixerPlay => 'Iniciar mezclador';

  @override
  String get mixerStop => 'Detener mezclador';

  @override
  String get mixerActive => 'Mezclador activo';

  @override
  String get mixerRain => 'Lluvia';

  @override
  String get mixerFire => 'Fuego';

  @override
  String get mixerWind => 'Viento';

  @override
  String get mixerWhite => 'Ruido blanco';

  @override
  String get mixerPink => 'Ruido rosa';

  @override
  String get mixerBrown => 'Ruido marrón';

  @override
  String get presetNightRain => 'Lluvia nocturna';

  @override
  String get presetFireplace => 'Chimenea';

  @override
  String get presetDeepSleep => 'Sueño profundo';

  @override
  String get presetStorm => 'Tormenta';

  @override
  String get supportTitle => '¿Te ha servido?';

  @override
  String get welcomeTagline =>
      'Un minuto para calmar la mente: respiración cuadrada, una píldora al día, sonidos para dormir.';

  @override
  String get welcomeIndie =>
      'Oasi es un proyecto independiente, hecho por una sola persona. Es gratis, para siempre, sin publicidad y sin cuenta, y así seguirá. Si te hace bien, una pequeña aportación —la que quieras— ayuda a cubrir los gastos. Y si no, tampoco pasa nada.';

  @override
  String get continueFree => 'Seguir gratis';

  @override
  String get last4Weeks => 'Últimas 4 semanas';

  @override
  String get weekdayLetters => 'LMXJVSD';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabBreathe => 'Respira';

  @override
  String get tabListen => 'Escucha';

  @override
  String get tabOasis => 'Diario';

  @override
  String get greetingNight => 'Buenas noches';

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String get howDoYouFeel => '¿Cómo te sientes?';

  @override
  String get quickStart => 'Apaga la mente';

  @override
  String get quickStartHint =>
      'Un toque: una escena, respiración cuadrada y un sonido al azar.';

  @override
  String get moodAnxious => 'Con ansiedad';

  @override
  String get moodSleepless => 'Sin sueño';

  @override
  String get moodOverloaded => 'Saturado';

  @override
  String get moodRestless => 'Inquieto';

  @override
  String get moodLow => 'Decaído';

  @override
  String get moodDistracted => 'Disperso';

  @override
  String get pillSave => 'Guardar';

  @override
  String get pillUnsave => 'Quitar de guardadas';

  @override
  String get pillCopy => 'Copiar';

  @override
  String get pillCopied => 'Píldora copiada';

  @override
  String get pillAnother => 'Otra';

  @override
  String inspiredBy(String source) {
    return 'Inspirado en $source';
  }

  @override
  String get yourPill => 'Tu píldora';

  @override
  String get phaseInhale => 'Inspira';

  @override
  String get phaseHold => 'Retén';

  @override
  String get phaseExhale => 'Espira';

  @override
  String get ready => 'Listo';

  @override
  String get labelSide => 'Lado';

  @override
  String get labelMinutes => 'Minutos';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String get noTimeLimit => 'Sin límite de tiempo';

  @override
  String sessionOf(int minutes) {
    return 'Sesión de $minutes min';
  }

  @override
  String cycleElapsed(int cycle, String time) {
    return 'Ciclo $cycle · $time';
  }

  @override
  String cycleRemaining(int cycle, String time) {
    return 'Ciclo $cycle · faltan $time';
  }

  @override
  String get sessionCompletedTitle => 'Sesión completada';

  @override
  String sessionCompletedBody(int cycles, int minutes) {
    return '$cycles ciclos en $minutes min.\nQuédate un momento más con esta respiración.';
  }

  @override
  String get thanks => 'Gracias';

  @override
  String get soundButton => 'Sonido';

  @override
  String get start => 'Empezar';

  @override
  String get stop => 'Parar';

  @override
  String get listenSubtitle =>
      'Sonidos ASMR de YouTube, ordenados por categoría. Siguen sonando mientras respiras.';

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
  String get noVideosHere => 'Aquí no hay vídeos.';

  @override
  String get removeVideoTitle => '¿Quitar este vídeo?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get remove => 'Quitar';

  @override
  String get chooseSound => 'Elige un sonido';

  @override
  String get favAdd => 'Añadir a favoritos';

  @override
  String get favRemove => 'Quitar de favoritos';

  @override
  String get catBarber => 'ASMR Barbería';

  @override
  String get catBarberDesc => 'Tijeras, navaja, brocha de afeitar';

  @override
  String get catJapan => 'Barbería japonesa';

  @override
  String get catJapanDesc => 'Navaja clásica, tijeras y masaje';

  @override
  String get catCrickets => 'Noche de verano';

  @override
  String get catCricketsDesc => 'Grillos y fuego de campamento';

  @override
  String get catTrain => 'Viaje en tren';

  @override
  String get catTrainDesc => 'El ritmo de los raíles, de noche';

  @override
  String get catHouse => 'ASMR Limpieza del hogar';

  @override
  String get catHouseDesc => 'Cepillos, esponjas, tareas en silencio';

  @override
  String get catShoes => 'ASMR Cuidado del calzado';

  @override
  String get catShoesDesc => 'Lustrado y restauración de zapatos';

  @override
  String get catWhite => 'Ruido blanco';

  @override
  String get catWhiteDesc => 'Blanco y marrón: lo tapan todo';

  @override
  String get catFire => 'Fuego crepitante';

  @override
  String get catFireDesc => 'Una chimenea encendida, leña crepitando';

  @override
  String get catRain => 'Lluvia';

  @override
  String get catRainDesc => 'Lluvia en la ventana, sin truenos';

  @override
  String get catStorm => 'Tormenta';

  @override
  String get catStormDesc => 'Lluvia y truenos lejanos';

  @override
  String get catWaves => 'Olas del mar';

  @override
  String get catWavesDesc => 'El mar de noche, lento y constante';

  @override
  String get catForest => 'Bosque';

  @override
  String get catForestDesc => 'Pájaros, arroyos, viento entre las hojas';

  @override
  String get catWhispers => 'Susurros (ITA)';

  @override
  String get catWhispersDesc => 'Susurros en italiano para dormir';

  @override
  String get catKeyboard => 'Teclado y golpecitos';

  @override
  String get catKeyboardDesc => 'Teclas mecánicas, tapping lento';

  @override
  String get catPages => 'Páginas de libro';

  @override
  String get catPagesDesc => 'Papel que pasa, libros antiguos';

  @override
  String get catCat => 'Ronroneo de gato';

  @override
  String get catCatDesc => 'Un gato ronroneando, durante horas';

  @override
  String get catLofi => 'Radio lo-fi';

  @override
  String get catLofiDesc => 'Ritmos lentos para estudiar o dormir';

  @override
  String get catMine => 'Mis vídeos';

  @override
  String get catMineDesc => 'Enlaces de YouTube que has añadido';

  @override
  String get sceneDawn => 'Amanecer lento';

  @override
  String get sceneRain => 'Lluvia en la ventana';

  @override
  String get sceneForest => 'Bosque entre la niebla';

  @override
  String get sceneNight => 'Noche estrellada';

  @override
  String get sceneOcean => 'Mar en calma';

  @override
  String get sceneLavender => 'Campo de lavanda';

  @override
  String get sceneColors => 'Colores';

  @override
  String get scenePhoto => 'Foto';

  @override
  String get sceneScaricate => 'Extra';

  @override
  String sleepsIn(String time) {
    return 'Se detiene en $time';
  }

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String get sleepTimerTooltip => 'Temporizador de apagado';

  @override
  String get sleepOff => 'Apagado';

  @override
  String nMinutes(int n) {
    return '$n minutos';
  }

  @override
  String get oneHour => '1 hora';

  @override
  String get oneHourHalf => '1 hora y media';

  @override
  String get close => 'Cerrar';

  @override
  String get oasisTitle => 'Mi diario';

  @override
  String get statSessions => 'sesiones';

  @override
  String get statMinutes => 'minutos';

  @override
  String get statStreak => 'días seguidos';

  @override
  String get savedPills => 'Píldoras guardadas';

  @override
  String get savedPillsHint =>
      'Toca el corazón de una píldora para encontrarla aquí.';

  @override
  String get myPills => 'Mis píldoras';

  @override
  String get add => 'Añadir';

  @override
  String get myPillsHint =>
      'Escribe una frase tuya o una cita de un libro que te guste: entra en la rotación de «Otra».';

  @override
  String get favSounds => 'Sonidos favoritos';

  @override
  String get favSoundsHint =>
      'Los sonidos que marques con el corazón aparecen aquí.';

  @override
  String get myVideos => 'Mis vídeos';

  @override
  String get addLink => 'Añadir enlace';

  @override
  String get myVideosHint =>
      'Pega un enlace de YouTube: el vídeo entra en la biblioteca y en el selector de sonidos de la pantalla Respira.';

  @override
  String get sleepTimer => 'Temporizador de apagado';

  @override
  String get sleepTimerHint =>
      'Cuando pones un sonido, se detiene solo pasado este tiempo.';

  @override
  String get favScene => 'Escena favorita';

  @override
  String get vibration => 'Vibración';

  @override
  String get vibrationTitle => 'Un toque en cada cambio de fase';

  @override
  String get vibrationSubtitle => 'Así puedes respirar con los ojos cerrados.';

  @override
  String get voiceGuide => 'Guía de voz';

  @override
  String get voiceGuideTitle => 'Dice cada fase en voz alta';

  @override
  String get voiceGuideSubtitle =>
      'Inspira, retén, espira: no hace falta mirar la pantalla.';

  @override
  String get hapticsOn => 'Vibración activada';

  @override
  String get hapticsOff => 'Vibración desactivada';

  @override
  String get voiceOn => 'Guía de voz activada';

  @override
  String get voiceOff => 'Guía de voz desactivada';

  @override
  String get chooseVoice => 'Elige la voz';

  @override
  String get voiceAuto => 'Automática (la mejor en este teléfono)';

  @override
  String get voiceQualityPremium => 'Premium';

  @override
  String get voiceQualityEnhanced => 'Mejorada';

  @override
  String get voiceQualityBase => 'Básica';

  @override
  String get voiceHintIos =>
      'Voces más naturales: Ajustes › Accesibilidad › Contenido hablado › Voces › Español, descarga una voz Premium o Mejorada.';

  @override
  String get voiceHintAndroid =>
      'Voces más naturales: Ajustes › Sistema › Idiomas › Texto a voz › Google, descarga la voz de alta calidad.';

  @override
  String get voiceNone => 'No se ha encontrado ninguna voz para este idioma.';

  @override
  String get voiceClipsInUse =>
      'En uso: voz grabada (clips incluidos en la app). Las voces del sistema de abajo solo se usan para frases sin clip.';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get info => 'Acerca de';

  @override
  String get infoText =>
      'Oasi es gratis, sin cuenta y sin publicidad. Ningún dato sale de tu teléfono.\n\nLos sonidos son vídeos de YouTube incrustados con el reproductor oficial: siguen siendo propiedad de sus autores. Las píldoras marcadas como «inspirado en» parafrasean las ideas de los libros citados; no son citas literales.';

  @override
  String get buyMeCoffee => 'Invítame a un café';

  @override
  String get donateHint =>
      'Si la app te ayuda, un café me ayuda a mantenerla gratis y sin publicidad.';

  @override
  String get contactMe => 'Escríbeme';

  @override
  String get newPill => 'Nueva píldora';

  @override
  String get pillTextHint => 'El texto de la píldora';

  @override
  String get pillSourceHint => 'Fuente (opcional): libro, autor…';

  @override
  String get save => 'Guardar';

  @override
  String get addYoutubeVideo => 'Añadir vídeo de YouTube';

  @override
  String get youtubeLinkHint => 'https://youtu.be/… o un ID';

  @override
  String get category => 'Categoría';

  @override
  String get linkNotRecognized => 'Enlace de YouTube no reconocido';

  @override
  String get addedNoTitle =>
      'Añadido (título no disponible: comprueba que el vídeo se pueda incrustar)';

  @override
  String addedWithTitle(String title) {
    return 'Añadido: $title';
  }

  @override
  String get segnalaTitolo => '¿Algo no funciona?';

  @override
  String get segnalaHint =>
      'Escríbeme: te contesto yo, no un servicio de atención. Si es un fallo, lo arreglo.';

  @override
  String get segnalaAzione => 'Informar de un problema';

  @override
  String get segnalaOggetto => 'Oasi — algo no va bien';

  @override
  String get segnalaInvito =>
      'Cuéntame qué ha pasado: qué estabas haciendo y qué esperabas en su lugar. Cuanto más preciso seas, antes lo arreglo.';

  @override
  String get segnalaAmbiente => 'Enviado desde';

  @override
  String segnalaNoMail(Object email) {
    return 'No hay ninguna app de correo en este teléfono. Escríbeme a $email';
  }

  @override
  String get voiceNoneAiuto =>
      'Dime qué idioma necesitas: intento hacerlo funcionar.';

  @override
  String get packsOpen => 'Añadir sonidos y fondos';

  @override
  String get packsOpenHint =>
      'Cuenco tibetano, gong, escenas de Oriente: se descargan aparte, cuando quieras.';

  @override
  String get packsTitle => 'Sonidos y fondos';

  @override
  String get packsSubtitle =>
      'Contenido extra, fuera de la app: solo se descarga si lo quieres, así quien no lo quiere no lo lleva encima. Es gratis como todo lo demás.';

  @override
  String get packsDownload => 'Descargar';

  @override
  String get packsDownloading => 'Descargando…';

  @override
  String get packsInstalled => 'En el teléfono';

  @override
  String get packsRemove => 'Quitar';

  @override
  String packsRemoveTitle(String nome) {
    return '¿Quitar «$nome»?';
  }

  @override
  String get packsRemoveBody =>
      'Los archivos se borran del teléfono. Puedes volver a descargarlos cuando quieras.';

  @override
  String packsSize(String mb) {
    return '$mb MB';
  }

  @override
  String get packsErrorNet =>
      'No he podido descargarlo. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get packsErrorCheck =>
      'El archivo ha llegado dañado. Inténtalo de nuevo.';

  @override
  String get packsErrorDisk => 'No hay espacio suficiente en el teléfono.';

  @override
  String get packsRetry => 'Reintentar';

  @override
  String get packsWhereSounds =>
      'Entran en el mezclador, en la pestaña Escucha.';

  @override
  String get packsWhereScenes =>
      'Entran entre las escenas, en la pestaña Respira.';

  @override
  String packsDone(String nome) {
    return '«$nome» está en el teléfono.';
  }

  @override
  String get packsThanksTitle => 'Gracias';

  @override
  String packsThanksBody(String nome) {
    return '«$nome» ya está en tu teléfono y es tuyo: este panel no desbloquea nada, es solo un gracias. Hago Oasi yo solo, en mi tiempo libre, y sigue siendo gratis y sin publicidad. Si te apetece, invítame a un café.';
  }

  @override
  String get packsSkip => 'Omitir';
}
