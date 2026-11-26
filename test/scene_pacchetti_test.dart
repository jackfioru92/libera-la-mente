import 'dart:io';

import 'package:calma_la_mente/data/pacchetti.dart';
import 'package:calma_la_mente/data/pacchetti_firme.dart';
import 'package:calma_la_mente/data/scenes.dart';
import 'package:calma_la_mente/services/app_scope.dart';
import 'package:calma_la_mente/services/pacchetti.dart';
import 'package:calma_la_mente/services/sound_mixer.dart';
import 'package:flutter_test/flutter_test.dart';

/// Quello che si scarica deve arrivare dove si sceglie.
///
/// Nasce da una segnalazione: scaricati i pacchetti, ne' gli sfondi ne' i
/// suoni comparivano nelle loro sezioni. Il gestore li conosceva — e c'era
/// gia' una prova che lo diceva — ma `tutteLeScene` prendeva il gestore come
/// parametro OPZIONALE, e in tutti e quattro i punti che disegnano o scelgono
/// uno sfondo era stato dimenticato: le scene scaricate non entravano mai
/// nell'elenco, e niente si lamentava.
///
/// Ora il parametro e' obbligatorio (dimenticarlo non compila) e queste prove
/// fissano il resto del percorso: dal file su disco alla voce selezionabile.
void main() {
  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('scene_pacchetti');
  });

  tearDown(() async {
    if (tmp.existsSync()) await tmp.delete(recursive: true);
  });

  /// Scrive su disco i file di un pacchetto con le dimensioni attese, cosi'
  /// `carica()` lo considera installato senza toccare la rete.
  Future<GestorePacchetti> conPacchetto(String id) async {
    final p = pacchettoById(id)!;
    await Directory('${tmp.path}/${p.id}').create(recursive: true);
    for (final v in p.voci) {
      final firma = firmePacchetti['${p.id}/${v.file}']!;
      await File('${tmp.path}/${p.id}/${v.file}')
          .writeAsBytes(List<int>.filled(firma.byte, 0));
    }
    final g = GestorePacchetti(cartella: tmp);
    await g.carica();
    expect(g.installato(id), isTrue, reason: 'il pacchetto non risulta installato');
    return g;
  }

  group('gli sfondi scaricati entrano nell_elenco', () {
    test('senza pacchetti si vedono solo le scene dell_app', () async {
      final g = GestorePacchetti(cartella: tmp);
      await g.carica();
      final tutte = tutteLeScene(const SceneImages.none(), g);
      expect(tutte.map((s) => s.id), containsAll(scene.map((s) => s.id)));
      expect(tutte.where((s) => s.pacchetto != null), isEmpty);
    });

    test('col pacchetto installato le sue scene sono selezionabili', () async {
      final g = await conPacchetto('oriente_sfondi');
      final attese = sceneDaiPacchetti.map((s) => s.id).toList();
      expect(attese, isNotEmpty, reason: 'il catalogo non ha scene da pacchetto');

      final tutte = tutteLeScene(const SceneImages.none(), g);
      expect(tutte.map((s) => s.id), containsAll(attese),
          reason: 'le scene scaricate non arrivano nell_elenco da cui si scelgono');

      // e le scene dell_app restano: il pacchetto si aggiunge, non sostituisce
      expect(tutte.map((s) => s.id), containsAll(scene.map((s) => s.id)));
    });

    test('scenaById trova una scena scaricata, e la sua immagine esiste',
        () async {
      final g = await conPacchetto('oriente_sfondi');
      final id = sceneDaiPacchetti.first.id;

      final trovata = scenaById(id, const SceneImages.none(), g);
      expect(trovata.id, id,
          reason: 'la scena salvata nelle preferenze non si ritrova');
      expect(g.immagineScena(trovata), isNotNull);
    });

    test('tolto il pacchetto, la scena non si ritrova e si torna alla prima',
        () async {
      final g = await conPacchetto('oriente_sfondi');
      final id = sceneDaiPacchetti.first.id;
      await g.elimina(pacchettoById('oriente_sfondi')!);

      expect(tutteLeScene(const SceneImages.none(), g)
          .where((s) => s.id == id), isEmpty);
      // meglio uno sfondo diverso che una schermata vuota
      expect(scenaById(id, const SceneImages.none(), g).id, scene.first.id);
    });
  });

  group('i suoni scaricati entrano nel mixer', () {
    SoundMixer mixerCon(GestorePacchetti g) => SoundMixer(
          loadVolumes: () => null,
          saveVolumes: (_) {},
          suoniExtra: () => g.suoniDisponibili,
          percorsoFile: g.percorsoSuono,
        );

    test('senza pacchetti ci sono solo i suoni dell_app', () async {
      final g = GestorePacchetti(cartella: tmp);
      await g.carica();
      expect(mixerCon(g).suoni.map((s) => s.id),
          mixerSounds.map((s) => s.id).toList());
    });

    test('col pacchetto installato i suoi suoni sono nell_elenco', () async {
      final g = await conPacchetto('oriente_suoni');
      final m = mixerCon(g);
      final attesi = suoniDaiPacchetti.map((s) => s.id).toList();
      expect(attesi, isNotEmpty);
      expect(m.suoni.map((s) => s.id), containsAll(attesi),
          reason: 'i suoni scaricati non arrivano nel mixer');
      // e il file dove suonarli c_e_
      for (final s in m.suoni.where((s) => s.scaricato)) {
        expect(m.percorsoFile!(s), isNotNull, reason: s.id);
      }
    });

    test('tolto il pacchetto i suoi suoni spariscono dal mixer', () async {
      final g = await conPacchetto('oriente_suoni');
      final m = mixerCon(g);
      await g.elimina(pacchettoById('oriente_suoni')!);
      expect(m.suoni.map((s) => s.id), mixerSounds.map((s) => s.id).toList());
    });

    // Alzare il volume NON si prova qui: `setVolume` costruisce un
    // `AudioPlayer` di just_audio, che senza un dispositivo non parte. Il
    // libretto dei volumi e_ comunque indipendente dall_elenco (`setVolume`
    // cerca in `suoni`, che i pacchetti li contiene), e un file che non si
    // apre `_player` lo cattura gia_.
  });
}
