import 'package:calma_la_mente/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// In che lingua si apre l'app.
///
/// Nasce da una segnalazione: «l'app mi si e' aperta su francese». Qui si
/// fissa la regola, perche' la lingua con cui si apre non e' una preferenza
/// estetica: se e' sbagliata l'app e' inutilizzabile.
///
/// Si monta un MaterialApp con gli STESSI tre parametri di `main.dart`
/// (`locale`, `supportedLocales`, `localizationsDelegates`): la scelta la fa
/// Flutter, e quello che si prova e' la configurazione che gli passiamo.
void main() {
  /// Apre l'app con una certa lista di lingue del telefono e restituisce il
  /// codice della lingua con cui si e' davvero aperta.
  Future<String> apriCon(
    WidgetTester tester, {
    required List<Locale> telefono,
    String preferenzaSalvata = '',
  }) async {
    tester.platformDispatcher.localesTestValue = telefono;
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    late String risolta;
    await tester.pumpWidget(MaterialApp(
      locale: preferenzaSalvata.isEmpty ? null : Locale(preferenzaSalvata),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Builder(builder: (context) {
        risolta = Localizations.localeOf(context).languageCode;
        return const SizedBox();
      }),
    ));
    return risolta;
  }

  group('la lingua di partenza segue il telefono', () {
    testWidgets('telefono italiano -> italiano, mai francese', (t) async {
      expect(await apriCon(t, telefono: const [Locale('it', 'IT')]), 'it');
    });

    testWidgets('telefono inglese -> inglese', (t) async {
      expect(await apriCon(t, telefono: const [Locale('en', 'US')]), 'en');
    });

    testWidgets('italiano con il francese come seconda lingua -> italiano',
        (t) async {
      // Un telefono con piu' lingue preferite: vince la prima che sappiamo
      // parlare, non l'ultima aggiunta all'app.
      expect(
        await apriCon(t, telefono: const [Locale('it', 'IT'), Locale('fr', 'FR')]),
        'it',
      );
    });

    testWidgets('lingua che non parliamo -> si ripiega sull_inglese', (t) async {
      // Il ripiego di Flutter e' `supportedLocales.first`, e l'elenco lo
      // genera gen-l10n in ordine alfabetico: va tenuto d_occhio, perche' una
      // lingua aggiunta domani prima di `en` diventerebbe il ripiego.
      expect(await apriCon(t, telefono: const [Locale('de', 'DE')]), 'en');
      expect(AppLocalizations.supportedLocales.first.languageCode, 'en');
    });

    testWidgets('francese solo se il telefono e_ francese', (t) async {
      expect(await apriCon(t, telefono: const [Locale('fr', 'FR')]), 'fr');
      expect(await apriCon(t, telefono: const [Locale('fr', 'CA')]), 'fr');
    });
  });

  group('la lingua scelta a mano vince sul telefono', () {
    testWidgets('scelto francese su telefono italiano -> francese', (t) async {
      // E_ voluto: chi tocca «Français» in Oasi lo vuole. Ma vale anche al
      // contrario — e_ la spiegazione piu_ probabile di un_app che «si apre
      // in francese» da sola: quel bottone e_ stato premuto una volta, e la
      // scelta sopravvive agli aggiornamenti.
      expect(
        await apriCon(t,
            telefono: const [Locale('it', 'IT')], preferenzaSalvata: 'fr'),
        'fr',
      );
    });

    testWidgets('«Sistema» torna a seguire il telefono', (t) async {
      expect(
        await apriCon(t,
            telefono: const [Locale('it', 'IT')], preferenzaSalvata: ''),
        'it',
      );
    });

    for (final codice in ['it', 'en', 'es', 'pt', 'fr']) {
      testWidgets('scelto "$codice" si apre in "$codice"', (t) async {
        expect(
          await apriCon(t,
              telefono: const [Locale('de', 'DE')], preferenzaSalvata: codice),
          codice,
        );
      });
    }
  });
}
