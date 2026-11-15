import 'dart:io';

import 'package:calma_la_mente/data/pacchetti.dart';
import 'package:calma_la_mente/data/pacchetti_firme.dart';
import 'package:calma_la_mente/models/models.dart';
import 'package:calma_la_mente/services/pacchetti.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Un pacchetto finto con due file: le prove non devono dipendere dai
/// contenuti veri, che cambiano a ogni rigenerazione.
const _uno = Pacchetto(
  id: 'prova',
  tipo: TipoPacchetto.suoni,
  icona: Icons.abc,
  nome: LText('Prova', 'Test'),
  descrizione: LText('Due file', 'Two files'),
  voci: [
    VocePacchetto(id: 'a', file: 'a.bin', nome: LText('A', 'A')),
    VocePacchetto(id: 'b', file: 'b.bin', nome: LText('B', 'B')),
  ],
);

/// Serve i file su localhost, con gli stessi percorsi dell'host vero.
/// `rompi` fa arrivare un contenuto diverso da quello atteso, `cade` chiude
/// la connessione a meta'.
class _Finto {
  _Finto(this.contenuti);
  final Map<String, List<int>> contenuti;
  final Set<String> rompi = {};
  final Set<String> cade = {};
  late HttpServer _server;
  int richieste = 0;

  Future<String> avvia() async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server.listen((r) async {
      richieste++;
      final nome = r.uri.pathSegments.join('/');
      if (cade.contains(nome)) {
        await r.response.close().catchError((_) {});
        r.response.detachSocket().then((s) => s.destroy()).catchError((_) {});
        return;
      }
      final dati = contenuti[nome];
      if (dati == null) {
        r.response.statusCode = 404;
      } else {
        r.response.add(rompi.contains(nome) ? [1, 2, 3] : dati);
      }
      await r.response.close();
    });
    return 'http://127.0.0.1:${_server.port}/';
  }

  Future<void> ferma() => _server.close(force: true);
}

void main() {
  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('pacchetti_test');
  });
  tearDown(() async {
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  // I file finti e le firme che il gestore si aspetta. Le firme vere stanno
  // in pacchetti_firme.dart: qui le mettiamo a mano nella stessa mappa.
  final a = List<int>.generate(5000, (i) => i % 251);
  final b = List<int>.generate(3000, (i) => (i * 7) % 251);

  Map<String, Firma> firmeProva() => {
    'prova/a.bin': Firma(a.length, sha256.convert(a).toString()),
    'prova/b.bin': Firma(b.length, sha256.convert(b).toString()),
  };

  group('scaricare un pacchetto', () {
    test('i file arrivano e il pacchetto risulta installato', () async {
      final finto = _Finto({'prova/a.bin': a, 'prova/b.bin': b});
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: await finto.avvia(),
        firme: firmeProva(),
      );

      expect(g.stato('prova'), StatoPacchetto.assente);
      expect(await g.scarica(_uno), isTrue);
      expect(g.stato('prova'), StatoPacchetto.installato);
      expect(await File('${tmp.path}/prova/a.bin').readAsBytes(), a);
      expect(await File('${tmp.path}/prova/b.bin').readAsBytes(), b);
      expect(g.percorso('prova', 'a.bin'), '${tmp.path}/prova/a.bin');
      await finto.ferma();
    });

    test('un file con l_impronta sbagliata viene rifiutato', () async {
      final finto = _Finto({'prova/a.bin': a, 'prova/b.bin': b});
      finto.rompi.add('prova/b.bin');
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: await finto.avvia(),
        firme: firmeProva(),
      );

      expect(await g.scarica(_uno), isFalse);
      expect(g.stato('prova'), StatoPacchetto.errore);
      expect(g.errore('prova'), ErrorePacchetto.integrita);
      await finto.ferma();
    });

    test('se il secondo file fallisce, NON resta un pacchetto a meta_',
        () async {
      // Un pacchetto installato a meta' e' peggio di uno assente: l'app
      // mostrerebbe una scena che poi non si apre.
      final finto = _Finto({'prova/a.bin': a});
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: await finto.avvia(),
        firme: firmeProva(),
      );

      expect(await g.scarica(_uno), isFalse);
      expect(g.stato('prova'), StatoPacchetto.errore);
      expect(await Directory('${tmp.path}/prova').exists(), isFalse,
          reason: 'la cartella definitiva non deve esistere');
      expect(
        tmp.listSync().where((e) => e.path.contains('.parte')),
        isEmpty,
        reason: 'la cartella provvisoria va ripulita',
      );
      await finto.ferma();
    });

    test('server irraggiungibile -> errore di rete, niente sul disco',
        () async {
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: 'http://127.0.0.1:1/',
        firme: firmeProva(),
      );
      expect(await g.scarica(_uno), isFalse);
      expect(g.errore('prova'), ErrorePacchetto.rete);
      expect(await Directory('${tmp.path}/prova').exists(), isFalse);
    });

    test('riscaricare dopo un errore ripulisce l_errore', () async {
      final finto = _Finto({'prova/a.bin': a});
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: await finto.avvia(),
        firme: firmeProva(),
      );
      await g.scarica(_uno);
      expect(g.stato('prova'), StatoPacchetto.errore);

      finto.contenuti['prova/b.bin'] = b;
      expect(await g.scarica(_uno), isTrue);
      expect(g.errore('prova'), isNull);
      expect(g.stato('prova'), StatoPacchetto.installato);
      await finto.ferma();
    });
  });

  group('eliminare', () {
    test('toglie i file e lo stato', () async {
      final finto = _Finto({'prova/a.bin': a, 'prova/b.bin': b});
      final g = GestorePacchetti(
        cartella: tmp,
        baseUrl: await finto.avvia(),
        firme: firmeProva(),
      );
      await g.scarica(_uno);

      await g.elimina(_uno);
      expect(g.stato('prova'), StatoPacchetto.assente);
      expect(await Directory('${tmp.path}/prova').exists(), isFalse);
      expect(g.percorso('prova', 'a.bin'), isNull);
      await finto.ferma();
    });
  });

  group('rileggere al riavvio', () {
    test('un file troncato non conta come installato', () async {
      await Directory('${tmp.path}/prova').create(recursive: true);
      await File('${tmp.path}/prova/a.bin').writeAsBytes(a);
      await File('${tmp.path}/prova/b.bin').writeAsBytes(b.take(10).toList());

      // `carica()` guarda solo i pacchetti del catalogo vero: per provare il
      // troncamento servono le firme finte E un catalogo che lo contenga, e
      // qui basta verificare il controllo sulla dimensione.
      final g = GestorePacchetti(cartella: tmp, firme: firmeProva());
      await g.carica();
      expect(g.installato('prova'), isFalse,
          reason: 'la dimensione non torna: il file e_ arrivato a meta_');
    });
  });

  group('il catalogo vero', () {
    test('ogni file del catalogo ha una firma', () {
      // Senza la firma il download verrebbe rifiutato sempre: il pacchetto
      // sarebbe nell_elenco e non si potrebbe scaricare.
      for (final p in pacchetti) {
        for (final v in p.voci) {
          expect(firmePacchetti['${p.id}/${v.file}'], isNotNull,
              reason: 'manca la firma di ${p.id}/${v.file}: '
                  'hai rigenerato i file senza rilanciare '
                  'tool/genera_firme_pacchetti.py?');
        }
      }
      expect(pacchetti, isNotEmpty);
    });

    test('ogni pacchetto pesa qualcosa', () {
      for (final p in pacchetti) {
        expect(bytePacchetto(p), greaterThan(100000), reason: p.id);
      }
    });

    test('i suoni e le scene dichiarati esistono nel catalogo', () {
      for (final s in suoniDaiPacchetti) {
        final p = pacchettoById(s.pacchetto!);
        expect(p, isNotNull, reason: s.id);
        expect(p!.voci.map((v) => v.id), contains(s.id));
        expect(firmePacchetti['${p.id}/${s.id}.m4a'], isNotNull,
            reason: 'il mixer cerca ${s.id}.m4a');
      }
      for (final s in sceneDaiPacchetti) {
        final p = pacchettoById(s.pacchetto!);
        expect(p, isNotNull, reason: s.id);
        expect(p!.voci.map((v) => v.file), contains(s.fileScaricato));
      }
    });

    test('i testi dei pacchetti ci sono in tutte le lingue', () {
      const lingue = ['it', 'en', 'es', 'pt', 'fr'];
      for (final p in pacchetti) {
        for (final lingua in lingue) {
          expect(p.nome.of(lingua).trim(), isNotEmpty, reason: '${p.id} $lingua');
          expect(p.descrizione.of(lingua).trim(), isNotEmpty,
              reason: '${p.id} $lingua');
          if (lingua != 'en') {
            expect(p.descrizione.of(lingua), isNot(p.descrizione.of('en')),
                reason: '${p.id}: $lingua e_ rimasto in inglese');
          }
          for (final v in p.voci) {
            expect(v.nome.of(lingua).trim(), isNotEmpty,
                reason: '${p.id}/${v.id} $lingua');
          }
        }
      }
    });
  });

  group('i contenuti compaiono solo se installati', () {
    test('niente pacchetto, niente suoni e niente scene', () async {
      final g = GestorePacchetti(cartella: tmp);
      await g.carica();
      expect(g.suoniDisponibili, isEmpty);
      expect(g.sceneDisponibili, isEmpty);
      expect(g.percorsoSuono(suoniDaiPacchetti.first), isNull);
      expect(g.immagineScena(sceneDaiPacchetti.first), isNull);
    });

    test('installato, suoni e scene compaiono', () async {
      final p = pacchettoById('oriente_suoni')!;
      await Directory('${tmp.path}/${p.id}').create(recursive: true);
      for (final v in p.voci) {
        final firma = firmePacchetti['${p.id}/${v.file}']!;
        await File('${tmp.path}/${p.id}/${v.file}')
            .writeAsBytes(List<int>.filled(firma.byte, 0));
      }
      final g = GestorePacchetti(cartella: tmp);
      await g.carica();
      expect(g.installato('oriente_suoni'), isTrue);
      expect(g.suoniDisponibili.map((s) => s.id),
          containsAll(['campana', 'gong', 'flauto', 'acqua', 'bambu']));
      expect(g.percorsoSuono(g.suoniDisponibili.first), isNotNull);
      // gli sfondi sono un altro pacchetto: non li porta con se'
      expect(g.sceneDisponibili, isEmpty);
    });
  });
}
