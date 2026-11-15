import 'package:flutter/widgets.dart';

import '../data/pacchetti.dart';
import '../models/models.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// `context.l10n.tabToday` invece di `AppLocalizations.of(context).tabToday`.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get lang => Localizations.localeOf(this).languageCode;
}

/// Nomi tradotti per i contenuti identificati da chiave (categorie, scene,
/// stati d'animo, attribuzione delle pillole).
extension L10nData on AppLocalizations {
  String categoryName(String id) => switch (id) {
    'barber' => catBarber,
    'casa' => catHouse,
    'scarpe' => catShoes,
    'bianco' => catWhite,
    'fuoco' => catFire,
    'pioggia' => catRain,
    'temporale' => catStorm,
    'onde' => catWaves,
    'foresta' => catForest,
    'sussurri' => catWhispers,
    'tastiera' => catKeyboard,
    'lofi' => catLofi,
    'pagine' => catPages,
    'giappone' => catJapan,
    'grilli' => catCrickets,
    'treno' => catTrain,
    'gatto' => catCat,
    _ => catMine,
  };

  String categoryDesc(String id) => switch (id) {
    'barber' => catBarberDesc,
    'casa' => catHouseDesc,
    'scarpe' => catShoesDesc,
    'bianco' => catWhiteDesc,
    'fuoco' => catFireDesc,
    'pioggia' => catRainDesc,
    'temporale' => catStormDesc,
    'onde' => catWavesDesc,
    'foresta' => catForestDesc,
    'sussurri' => catWhispersDesc,
    'tastiera' => catKeyboardDesc,
    'lofi' => catLofiDesc,
    'pagine' => catPagesDesc,
    'giappone' => catJapanDesc,
    'grilli' => catCricketsDesc,
    'treno' => catTrainDesc,
    'gatto' => catCatDesc,
    _ => catMineDesc,
  };

  String sceneName(String id, [String lang = 'it']) => switch (id) {
    'alba' => sceneDawn,
    'pioggia' => sceneRain,
    'foresta' => sceneForest,
    'notte' => sceneNight,
    'oceano' => sceneOcean,
    'lavanda' => sceneLavender,
    _ => nomeVocePacchetto(id, TipoPacchetto.sfondi, lang) ?? sceneLavender,
  };

  String moodName(String id) => switch (id) {
    'ansioso' => moodAnxious,
    'insonne' => moodSleepless,
    'sovraccarico' => moodOverloaded,
    'agitato' => moodRestless,
    'giu' => moodLow,
    _ => moodDistracted,
  };

  /// Nome di un suono del mixer. Quelli dei pacchetti non stanno negli ARB
  /// ma nel catalogo, insieme al resto del pacchetto: cosi' per aggiungerne
  /// uno si tocca un file solo.
  String mixerSoundName(String id, [String lang = 'it']) => switch (id) {
    'pioggia' => mixerRain,
    'fuoco' => mixerFire,
    'vento' => mixerWind,
    'bianco' => mixerWhite,
    'rosa' => mixerPink,
    'marrone' => mixerBrown,
    _ => nomeVocePacchetto(id, TipoPacchetto.suoni, lang) ?? mixerBrown,
  };

  String mixerPresetName(String id) => switch (id) {
    'notte' => presetNightRain,
    'camino' => presetFireplace,
    'sonno' => presetDeepSleep,
    _ => presetStorm,
  };

  /// Fasi della respirazione quadrata nell'ordine dei lati.
  List<String> get phases => [phaseInhale, phaseHold, phaseExhale, phaseHold];

  /// Riga di attribuzione sotto una pillola (vuota per le originali).
  String pillAttribution(Pillola p, String lang) {
    final fonte = p.fonte?.of(lang);
    switch (p.tipo) {
      case TipoPillola.originale:
        return '';
      case TipoPillola.classico:
        return [p.autore, fonte].whereType<String>().join(' · ');
      case TipoPillola.ispirata:
        return inspiredBy([fonte, p.autore].whereType<String>().join(' · '));
      case TipoPillola.personale:
        return fonte == null || fonte.isEmpty ? yourPill : fonte;
    }
  }
}
