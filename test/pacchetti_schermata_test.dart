import 'dart:io';

import 'package:calma_la_mente/data/pacchetti.dart';
import 'package:calma_la_mente/l10n/app_localizations.dart';
import 'package:calma_la_mente/screens/pacchetti_screen.dart';
import 'package:calma_la_mente/services/app_scope.dart';
import 'package:calma_la_mente/services/asmr_player.dart';
import 'package:calma_la_mente/services/pacchetti.dart';
import 'package:calma_la_mente/services/prefs.dart';
import 'package:calma_la_mente/services/sound_mixer.dart';
import 'package:calma_la_mente/services/voice_guide.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Al posto della rete: legge i file veri di store/pacchetti/.
///
/// Le prove a schermo girano con un orologio finto, quindi un'attesa di rete
/// vera non si completerebbe mai. Il percorso HTTP vero e' provato in
/// pacchetti_test.dart, che gira con l'orologio normale.
Future<List<int>> Function(String, void Function(int)) daDisco(
        {bool guasto = false}) =>
    (nomeRemoto, avanza) async {
      if (guasto) throw const SocketException('rete finta giu_');
      final pezzi = nomeRemoto.split('__');   // <pacchetto>__<file>
      final dati = File('store/pacchetti/${pezzi[0]}/${pezzi[1]}')
          .readAsBytesSync();
      avanza(dati.length);
      return dati;
    };

Future<void> apri(WidgetTester t, GestorePacchetti g) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await AppPrefs.load();
  final player = AsmrPlayer();
  addTearDown(player.dispose);
  await t.pumpWidget(
    AppScope(
      prefs: prefs,
      player: player,
      nav: AppController(),
      images: const SceneImages.none(),
      voice: VoiceGuide(),
      mixer: SoundMixer(loadVolumes: () => null, saveVolumes: (_) {}),
      pacchetti: g,
      child: const MaterialApp(
        locale: Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: PacchettiScreen(),
      ),
    ),
  );
  await t.pumpAndSettle();
}

/// Preme un bottone che fa I/O vero e aspetta che finisca.
///
/// `testWidgets` gira con un orologio finto: scrivere file e aspettare
/// Future veri funziona solo dentro `runAsync`.
Future<void> premiEAspetta(
    WidgetTester t, GestorePacchetti g, String bottone) async {
  await t.runAsync(() async {
    await t.tap(find.text(bottone).first);
    for (var i = 0; i < 200; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      // Il pump serve dentro il ciclo: l'esito di un'operazione su file
      // arriva nella coda dell'orologio finto, e solo un pump la svuota.
      await t.pumpAndSettle();
      if (!pacchetti.any((p) => g.inCorso(p.id))) break;
    }
  });
  await t.pumpAndSettle();
}

void main() {
  late Directory tmp;
  setUp(() async => tmp = await Directory.systemTemp.createTemp('pack_ui'));
  tearDown(() async {
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  testWidgets('elenca i pacchetti con nome, peso e dove finiscono', (t) async {
    final g = GestorePacchetti(cartella: tmp);
    await apri(t, g);
    for (final p in pacchetti) {
      expect(find.text(p.nome.it), findsOneWidget);
    }
    expect(find.textContaining('MB'), findsNWidgets(pacchetti.length));
    expect(find.text('Entrano nel mixer, nella scheda Ascolta.'), findsOneWidget);
    expect(find.text('Scarica'), findsNWidgets(pacchetti.length));
  });

  testWidgets('il contenuto arriva PRIMA del pannello, e si puo_ saltare',
      (t) async {
    // E' il punto che conta: il pacchetto e' gia' scaricato e usabile quando
    // compare il grazie. Se comparisse prima sarebbe un pedaggio.
    final g = GestorePacchetti(cartella: tmp, scaricaByte: daDisco());
    await apri(t, g);

    await premiEAspetta(t, g, 'Scarica');

    final p = pacchetti.first;
    expect(g.installato(p.id), isTrue, reason: 'il pacchetto deve essere suo');
    expect(find.text('Grazie'), findsOneWidget);
    expect(find.textContaining('non sblocca niente'), findsOneWidget);
    expect(find.text('Salta'), findsOneWidget);

    await t.tap(find.text('Salta'));
    await t.pumpAndSettle();
    await t.pumpAndSettle();
    expect(find.text('Grazie'), findsNothing);
    // saltare non toglie niente
    expect(g.installato(p.id), isTrue);
    expect(find.text('Sul telefono'), findsOneWidget);
  });

  testWidgets('se il download fallisce non si chiede niente', (t) async {
    final g = GestorePacchetti(cartella: tmp, scaricaByte: daDisco(guasto: true));
    await apri(t, g);

    await premiEAspetta(t, g, 'Scarica');

    expect(find.text('Grazie'), findsNothing,
        reason: 'niente richiesta di contributo su un download fallito');
    expect(find.textContaining('Controlla la connessione'), findsOneWidget);
    expect(find.text('Riprova'), findsOneWidget);
  });

  testWidgets('un pacchetto gia_ sul telefono si puo_ rimuovere', (t) async {
    final g = GestorePacchetti(cartella: tmp, scaricaByte: daDisco());
    final p = pacchetti.first;
    await t.runAsync(() => g.scarica(p));
    await apri(t, g);

    expect(find.text('Sul telefono'), findsOneWidget);
    await t.tap(find.text('Rimuovi'));
    await t.pumpAndSettle();
    expect(find.textContaining('Rimuovere'), findsOneWidget);
    // Il dialogo va chiuso con un pump (se no la sua Future non si risolve e
    // elimina() non parte); la cancellazione dei file, che e' I/O vero, va
    // aspettata fuori dall'orologio finto.
    // «Rimuovi» compare sia sulla card sia nel dialogo: senza restringere
    // al dialogo si rischia di riaprirlo invece di confermare.
    await t.tap(find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Rimuovi'),
    ));
    await t.pumpAndSettle();
    await t.runAsync(() async {
      for (var i = 0; i < 60 && g.installato(p.id); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await t.pumpAndSettle();
      }
    });
    await t.pumpAndSettle();
    expect(g.installato(p.id), isFalse);
    expect(find.text('Scarica'), findsNWidgets(pacchetti.length));
  });
}
