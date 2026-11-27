// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Oasi';

  @override
  String get mixerTitle => 'Table de mixage';

  @override
  String get mixerSubtitle =>
      'Des sons générés et libres de droits : ils fonctionnent hors ligne et écran éteint, même par-dessus une vidéo.';

  @override
  String get mixerCardDesc =>
      'Pluie, feu, vent, bruit blanc : composez votre fond sonore';

  @override
  String get mixerClear => 'Réinitialiser';

  @override
  String get mixerPlay => 'Lancer le mixage';

  @override
  String get mixerStop => 'Arrêter le mixage';

  @override
  String get mixerActive => 'Mixage en cours';

  @override
  String get mixerRain => 'Pluie';

  @override
  String get mixerFire => 'Feu';

  @override
  String get mixerWind => 'Vent';

  @override
  String get mixerWhite => 'Bruit blanc';

  @override
  String get mixerPink => 'Bruit rose';

  @override
  String get mixerBrown => 'Bruit brun';

  @override
  String get presetNightRain => 'Pluie nocturne';

  @override
  String get presetFireplace => 'Cheminée';

  @override
  String get presetDeepSleep => 'Sommeil profond';

  @override
  String get presetStorm => 'Orage';

  @override
  String get supportTitle => 'Ça vous a aidé ?';

  @override
  String get welcomeTagline =>
      'Une minute pour calmer l\'esprit : respiration carrée, une pensée par jour, des sons pour dormir.';

  @override
  String get welcomeIndie =>
      'Oasi est un projet indépendant, fait par une seule personne. L\'application est gratuite, pour toujours, sans publicité et sans compte, et le restera. Si elle vous fait du bien, une petite contribution — celle que vous voulez — aide à couvrir les frais. Et sinon, ce n\'est pas grave.';

  @override
  String get continueFree => 'Continuer gratuitement';

  @override
  String get last4Weeks => '4 dernières semaines';

  @override
  String get weekdayLetters => 'LMMJVSD';

  @override
  String get tabToday => 'Aujourd\'hui';

  @override
  String get tabBreathe => 'Respirer';

  @override
  String get tabListen => 'Écouter';

  @override
  String get tabOasis => 'Journal';

  @override
  String get greetingNight => 'Bonne nuit';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get howDoYouFeel => 'Comment vous sentez-vous ?';

  @override
  String get quickStart => 'Éteindre le mental';

  @override
  String get quickStartHint =>
      'Un geste : une scène, la respiration carrée et un son au hasard.';

  @override
  String get moodAnxious => 'Anxieux';

  @override
  String get moodSleepless => 'Sans sommeil';

  @override
  String get moodOverloaded => 'Surchargé';

  @override
  String get moodRestless => 'Agité';

  @override
  String get moodLow => 'À plat';

  @override
  String get moodDistracted => 'Dispersé';

  @override
  String get pillSave => 'Enregistrer';

  @override
  String get pillUnsave => 'Retirer des favoris';

  @override
  String get pillCopy => 'Copier';

  @override
  String get pillCopied => 'Pensée copiée';

  @override
  String get pillAnother => 'Une autre';

  @override
  String inspiredBy(String source) {
    return 'Inspiré de $source';
  }

  @override
  String get yourPill => 'Votre pensée';

  @override
  String get phaseInhale => 'Inspirez';

  @override
  String get phaseHold => 'Retenez';

  @override
  String get phaseExhale => 'Expirez';

  @override
  String get ready => 'Prêt';

  @override
  String get labelSide => 'Côté';

  @override
  String get labelMinutes => 'Minutes';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String get noTimeLimit => 'Sans limite de temps';

  @override
  String sessionOf(int minutes) {
    return 'Séance de $minutes min';
  }

  @override
  String cycleElapsed(int cycle, String time) {
    return 'Cycle $cycle · $time';
  }

  @override
  String cycleRemaining(int cycle, String time) {
    return 'Cycle $cycle · encore $time';
  }

  @override
  String get sessionCompletedTitle => 'Séance terminée';

  @override
  String sessionCompletedBody(int cycles, int minutes) {
    return '$cycles cycles en $minutes min.\nRestez encore un instant dans cette respiration.';
  }

  @override
  String get thanks => 'Merci';

  @override
  String get soundButton => 'Son';

  @override
  String get start => 'Commencer';

  @override
  String get stop => 'Arrêter';

  @override
  String get listenSubtitle =>
      'Des sons ASMR de YouTube, classés par catégorie. Ils continuent pendant que vous respirez.';

  @override
  String videoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vidéos',
      one: '1 vidéo',
    );
    return '$_temp0';
  }

  @override
  String get noVideosHere => 'Aucune vidéo ici.';

  @override
  String get removeVideoTitle => 'Retirer cette vidéo ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get remove => 'Retirer';

  @override
  String get chooseSound => 'Choisissez un son';

  @override
  String get favAdd => 'Ajouter aux favoris';

  @override
  String get favRemove => 'Retirer des favoris';

  @override
  String get catBarber => 'ASMR Barbier';

  @override
  String get catBarberDesc => 'Ciseaux, rasoir, blaireau';

  @override
  String get catJapan => 'Barbier japonais';

  @override
  String get catJapanDesc => 'Rasoir classique, ciseaux et massage';

  @override
  String get catCrickets => 'Nuit d\'été';

  @override
  String get catCricketsDesc => 'Grillons et feu de camp';

  @override
  String get catTrain => 'Voyage en train';

  @override
  String get catTrainDesc => 'Le rythme des rails, la nuit';

  @override
  String get catHouse => 'ASMR Ménage';

  @override
  String get catHouseDesc => 'Brosses, éponges, tâches en silence';

  @override
  String get catShoes => 'ASMR Soin des chaussures';

  @override
  String get catShoesDesc => 'Cirage et restauration de chaussures';

  @override
  String get catWhite => 'Bruit blanc';

  @override
  String get catWhiteDesc => 'Blanc et brun : ils couvrent tout';

  @override
  String get catFire => 'Feu qui crépite';

  @override
  String get catFireDesc => 'Une cheminée allumée, le bois qui craque';

  @override
  String get catRain => 'Pluie';

  @override
  String get catRainDesc => 'La pluie sur la vitre, sans tonnerre';

  @override
  String get catStorm => 'Orage';

  @override
  String get catStormDesc => 'Pluie et tonnerre au loin';

  @override
  String get catWaves => 'Vagues de la mer';

  @override
  String get catWavesDesc => 'La mer la nuit, lente et régulière';

  @override
  String get catForest => 'Forêt';

  @override
  String get catForestDesc => 'Oiseaux, ruisseaux, vent dans les feuilles';

  @override
  String get catWhispers => 'Chuchotements (ITA)';

  @override
  String get catWhispersDesc => 'Chuchotements en italien pour s\'endormir';

  @override
  String get catKeyboard => 'Clavier et tapotements';

  @override
  String get catKeyboardDesc => 'Touches mécaniques, tapping lent';

  @override
  String get catPages => 'Pages de livre';

  @override
  String get catPagesDesc => 'Le papier qui tourne, les vieux livres';

  @override
  String get catCat => 'Ronronnement de chat';

  @override
  String get catCatDesc => 'Un chat qui ronronne, pendant des heures';

  @override
  String get catLofi => 'Radio lo-fi';

  @override
  String get catLofiDesc => 'Des rythmes lents pour étudier ou dormir';

  @override
  String get catMine => 'Mes vidéos';

  @override
  String get catMineDesc => 'Les liens YouTube que vous avez ajoutés';

  @override
  String get sceneDawn => 'Aube lente';

  @override
  String get sceneRain => 'Pluie sur la vitre';

  @override
  String get sceneForest => 'Forêt dans la brume';

  @override
  String get sceneNight => 'Nuit étoilée';

  @override
  String get sceneOcean => 'Mer calme';

  @override
  String get sceneLavender => 'Champ de lavande';

  @override
  String get sceneColors => 'Couleurs';

  @override
  String get scenePhoto => 'Photo';

  @override
  String get sceneScaricate => 'Extra';

  @override
  String sleepsIn(String time) {
    return 'S\'arrête dans $time';
  }

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String get sleepTimerTooltip => 'Minuteur d\'arrêt';

  @override
  String get sleepOff => 'Désactivé';

  @override
  String nMinutes(int n) {
    return '$n minutes';
  }

  @override
  String get oneHour => '1 heure';

  @override
  String get oneHourHalf => '1 heure et demie';

  @override
  String get close => 'Fermer';

  @override
  String get oasisTitle => 'Mon journal';

  @override
  String get statSessions => 'séances';

  @override
  String get statMinutes => 'minutes';

  @override
  String get statStreak => 'jours de suite';

  @override
  String get savedPills => 'Pensées enregistrées';

  @override
  String get savedPillsHint =>
      'Touchez le cœur d\'une pensée pour la retrouver ici.';

  @override
  String get myPills => 'Mes pensées';

  @override
  String get add => 'Ajouter';

  @override
  String get myPillsHint =>
      'Écrivez une phrase à vous ou une citation d\'un livre que vous aimez : elle entre dans la rotation de « Une autre ».';

  @override
  String get favSounds => 'Sons favoris';

  @override
  String get favSoundsHint =>
      'Les sons que vous marquez d\'un cœur apparaissent ici.';

  @override
  String get myVideos => 'Mes vidéos';

  @override
  String get addLink => 'Ajouter un lien';

  @override
  String get myVideosHint =>
      'Collez un lien YouTube : la vidéo entre dans la bibliothèque et dans le sélecteur de sons de l\'écran Respirer.';

  @override
  String get sleepTimer => 'Minuteur d\'arrêt';

  @override
  String get sleepTimerHint =>
      'Quand vous lancez un son, il s\'arrête tout seul au bout de ce temps.';

  @override
  String get favScene => 'Scène préférée';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationTitle => 'Une impulsion à chaque changement de phase';

  @override
  String get vibrationSubtitle => 'Vous pouvez ainsi respirer les yeux fermés.';

  @override
  String get voiceGuide => 'Guide vocal';

  @override
  String get voiceGuideTitle => 'Annonce chaque phase à voix haute';

  @override
  String get voiceGuideSubtitle =>
      'Inspirez, retenez, expirez : plus besoin de regarder l\'écran.';

  @override
  String get hapticsOn => 'Vibration activée';

  @override
  String get hapticsOff => 'Vibration désactivée';

  @override
  String get voiceOn => 'Guide vocal activé';

  @override
  String get voiceOff => 'Guide vocal désactivé';

  @override
  String get chooseVoice => 'Choisir la voix';

  @override
  String get voiceAuto => 'Automatique (la meilleure sur ce téléphone)';

  @override
  String get voiceQualityPremium => 'Premium';

  @override
  String get voiceQualityEnhanced => 'Améliorée';

  @override
  String get voiceQualityBase => 'Standard';

  @override
  String get voiceHintIos =>
      'Pour des voix plus naturelles : Réglages › Accessibilité › Contenu énoncé › Voix › Français, puis téléchargez une voix Premium ou Améliorée.';

  @override
  String get voiceHintAndroid =>
      'Pour des voix plus naturelles : Paramètres › Système › Langues › Synthèse vocale › Google, puis téléchargez la voix haute qualité.';

  @override
  String get voiceNone => 'Aucune voix trouvée pour cette langue.';

  @override
  String get voiceClipsInUse =>
      'Utilisé actuellement : voix enregistrée (clips inclus dans l\'application). Les voix du système ci-dessous ne servent qu\'aux phrases sans clip.';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get info => 'À propos';

  @override
  String get infoText =>
      'Oasi est gratuite, sans compte et sans publicité. Aucune donnée ne quitte votre téléphone.\n\nLes sons sont des vidéos YouTube intégrées avec le lecteur officiel : elles restent la propriété de leurs auteurs. Les pensées marquées « inspiré de » paraphrasent les idées des livres cités ; ce ne sont pas des citations littérales.';

  @override
  String get buyMeCoffee => 'Offrez-moi un café';

  @override
  String get donateHint =>
      'Si l\'application vous aide, un café m\'aide à la garder gratuite et sans publicité.';

  @override
  String get contactMe => 'Écrivez-moi';

  @override
  String get newPill => 'Nouvelle pensée';

  @override
  String get pillTextHint => 'Le texte de la pensée';

  @override
  String get pillSourceHint => 'Source (facultatif) : livre, auteur…';

  @override
  String get save => 'Enregistrer';

  @override
  String get addYoutubeVideo => 'Ajouter une vidéo YouTube';

  @override
  String get youtubeLinkHint => 'https://youtu.be/… ou un ID';

  @override
  String get category => 'Catégorie';

  @override
  String get linkNotRecognized => 'Lien YouTube non reconnu';

  @override
  String get addedNoTitle =>
      'Ajoutée (titre indisponible : vérifiez que la vidéo peut être intégrée)';

  @override
  String addedWithTitle(String title) {
    return 'Ajoutée : $title';
  }

  @override
  String get segnalaTitolo => 'Quelque chose ne va pas ?';

  @override
  String get segnalaHint =>
      'Écrivez-moi : c\'est moi qui réponds, pas un service client. S\'il s\'agit d\'un défaut, je le corrige.';

  @override
  String get segnalaAzione => 'Signaler un problème';

  @override
  String get segnalaOggetto => 'Oasi — quelque chose ne va pas';

  @override
  String get segnalaInvito =>
      'Racontez-moi ce qui s\'est passé : ce que vous étiez en train de faire et ce que vous attendiez à la place. Plus vous êtes précis, plus vite je corrige.';

  @override
  String get segnalaAmbiente => 'Envoyé depuis';

  @override
  String segnalaNoMail(Object email) {
    return 'Aucune application de messagerie sur ce téléphone. Écrivez-moi à $email';
  }

  @override
  String get voiceNoneAiuto =>
      'Dites-moi quelle langue il vous faut : j\'essaie de la faire fonctionner.';

  @override
  String get packsOpen => 'Ajouter des sons et des décors';

  @override
  String get packsOpenHint =>
      'Bol tibétain, gong, décors d’Orient : à télécharger à part, quand vous voulez.';

  @override
  String get packsTitle => 'Sons et décors';

  @override
  String get packsSubtitle =>
      'Du contenu en plus, gardé hors de l’application : il ne se télécharge que si vous le voulez, ainsi ceux qui n’en veulent pas ne le transportent pas. C’est gratuit comme tout le reste.';

  @override
  String get packsDownload => 'Télécharger';

  @override
  String get packsDownloading => 'Téléchargement…';

  @override
  String get packsInstalled => 'Sur le téléphone';

  @override
  String get packsRemove => 'Retirer';

  @override
  String packsRemoveTitle(String nome) {
    return 'Retirer « $nome » ?';
  }

  @override
  String get packsRemoveBody =>
      'Les fichiers sont supprimés du téléphone. Vous pourrez les retélécharger quand vous voudrez.';

  @override
  String packsSize(String mb) {
    return '$mb Mo';
  }

  @override
  String get packsErrorNet =>
      'Je n’ai pas réussi à le télécharger. Vérifiez la connexion et réessayez.';

  @override
  String get packsErrorCheck => 'Le fichier est arrivé abîmé. Réessayez.';

  @override
  String get packsErrorDisk => 'Il n’y a pas assez de place sur le téléphone.';

  @override
  String get packsRetry => 'Réessayer';

  @override
  String get packsWhereSounds =>
      'Ils rejoignent la table de mixage, dans l’onglet Écouter.';

  @override
  String get packsWhereScenes =>
      'Ils rejoignent les scènes, dans l’onglet Respirer.';

  @override
  String packsDone(String nome) {
    return '« $nome » est sur le téléphone.';
  }

  @override
  String get packsThanksTitle => 'Merci';

  @override
  String packsThanksBody(String nome) {
    return '« $nome » est déjà sur votre téléphone et il est à vous : ce panneau ne débloque rien, c’est seulement un merci. Je fais Oasi tout seul, sur mon temps libre, et elle reste gratuite et sans publicité. Si le cœur vous en dit, offrez-moi un café.';
  }

  @override
  String get packsSkip => 'Passer';
}
