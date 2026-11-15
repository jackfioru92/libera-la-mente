import 'dart:io';

import 'package:calma_la_mente/data/asmr_catalog.dart';
import 'package:calma_la_mente/data/pillole.dart';
import 'package:calma_la_mente/l10n/app_localizations.dart';
import 'package:calma_la_mente/screens/oasi_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Il tab che si apre per primo e' «Oggi», cioe' la pillola del giorno: una
/// pillola senza traduzione ripiega sull'inglese, e la prima cosa che vede un
/// utente spagnolo, brasiliano o francese sarebbe in una lingua che non ha
/// scelto.
///
/// Le prove girano su OGNI lingua aggiuntiva: aggiungerne un'altra vuol dire
/// aggiungere una riga qui sotto, non riscrivere le prove.
const lingueExtra = ['es', 'pt', 'fr'];

/// Una stringa per lingua, presa a campione: serve a provare che il file ARB
/// non sia solo presente ma davvero collegato.
const campioni = {
  'es': {'tabBreathe': 'Respira', 'phaseHold': 'Retén', 'oasisTitle': 'Mi diario'},
  'pt': {'tabBreathe': 'Respire', 'phaseHold': 'Segure', 'oasisTitle': 'Meu diário'},
  'fr': {'tabBreathe': 'Respirer', 'phaseHold': 'Retenez', 'oasisTitle': 'Mon journal'},
};

void main() {
  for (final lingua in lingueExtra) {
    test('ogni pillola ha il testo in "$lingua"', () {
      final senza = [
        for (final p in pillole)
          if ((p.testo.more[lingua] ?? '').trim().isEmpty) p.id,
      ];
      expect(senza, isEmpty, reason: 'pillole senza $lingua: $senza');
      expect(pillole.length, greaterThan(100));
    });

    test('ogni video ASMR ha il titolo in "$lingua"', () {
      final senza = [
        for (final v in asmrVideos)
          if ((v.titolo.more[lingua] ?? '').trim().isEmpty) v.id,
      ];
      expect(senza, isEmpty, reason: 'video senza $lingua: $senza');
      expect(asmrVideos.length, greaterThan(100));
    });

    test('"$lingua" non e_ una copia dell_italiano', () {
      final uguali = [
        for (final p in pillole)
          if (p.testo.more[lingua] == p.testo.it) p.id,
      ];
      // Qualche frase identica e' possibile, ma non in massa.
      expect(uguali.length, lessThan(5), reason: 'troppe uguali: $uguali');
    });

    test('"$lingua" e_ fra le lingue supportate', () {
      final codici =
          AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
      expect(codici, contains(lingua), reason: '$codici');
    });

    testWidgets('le stringhe "$lingua" arrivano davvero a schermo', (t) async {
      late AppLocalizations l;
      await t.pumpWidget(
        Localizations(
          locale: Locale(lingua),
          delegates: AppLocalizations.localizationsDelegates,
          child: Builder(
            builder: (c) {
              l = AppLocalizations.of(c);
              return const SizedBox();
            },
          ),
        ),
      );
      await t.pumpAndSettle();
      final attesi = campioni[lingua]!;
      expect(l.tabBreathe, attesi['tabBreathe']);
      expect(l.phaseHold, attesi['phaseHold']);
      expect(l.oasisTitle, attesi['oasisTitle']);
    });
  }

  test('of() sceglie la lingua giusta e ripiega sull_inglese', () {
    final p = pillole.first;
    expect(p.testo.of('it'), p.testo.it);
    expect(p.testo.of('en'), p.testo.en);
    for (final lingua in lingueExtra) {
      expect(p.testo.of(lingua), p.testo.more[lingua]);
    }
    expect(p.testo.of('de'), p.testo.en, reason: 'lingua ignota -> inglese');
  });

  test('ogni lingua extra ha una clip di voce guida dichiarata', () {
    // Le clip stanno in assets/audio/<lingua>/: se la cartella non e'
    // dichiarata in pubspec.yaml il file non finisce nell_app e la voce
    // ripiega in silenzio sulla sintesi di sistema, che per quella lingua
    // potrebbe non esserci.
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final lingua in lingueExtra) {
      // Non basta che la stringa compaia: una riga commentata la contiene
      // comunque, e l_asset resterebbe fuori dall_app.
      final riga = RegExp(r'^\s*-\s*' +
          RegExp.escape('assets/audio/$lingua/') +
          r'\s*$');
      final dichiarata = pubspec.split('\n').any(riga.hasMatch);
      expect(dichiarata, isTrue,
          reason: 'manca assets/audio/$lingua/ in pubspec.yaml');
      for (final clip in ['inhale', 'hold', 'exhale', 'complete', 'test']) {
        final f = File('assets/audio/$lingua/$clip.mp3');
        expect(f.existsSync(), isTrue, reason: 'manca ${f.path}');
        expect(f.lengthSync(), greaterThan(2000),
            reason: '${f.path} e_ troppo piccolo: clip vuota?');
      }
    }
  });

  test('il selettore della lingua elenca tutte le lingue supportate', () {
    final supportate =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    expect(kLanguageNames.keys.toSet(), supportate,
        reason: 'il menu lingua e le lingue compilate non combaciano');
  });
}
