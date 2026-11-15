import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

import '../config.dart';
import '../data/pacchetti.dart';
import '../data/pacchetti_firme.dart';
import '../models/models.dart';
import 'sound_mixer.dart';

/// Come sta andando un pacchetto in questo momento.
enum StatoPacchetto { assente, inCorso, installato, errore }

/// Perche' un download non e' riuscito. Serve a dire all'utente la cosa
/// giusta: «controlla la connessione» e «il file e' arrivato rotto» sono
/// due problemi diversi e si risolvono in due modi diversi.
enum ErrorePacchetto { rete, integrita, disco }

/// Scarica, verifica e tiene i pacchetti di suoni e sfondi.
///
/// I file stanno nella cartella di supporto dell'app, non negli asset: ci
/// arrivano dopo l'installazione. Ogni file viene confrontato con l'impronta
/// in [firmePacchetti] prima di essere accettato, e il pacchetto diventa
/// «installato» solo quando sono arrivati TUTTI i suoi file: un download
/// interrotto a meta' non deve lasciare una scena che poi non si apre.
class GestorePacchetti extends ChangeNotifier {
  GestorePacchetti({
    Directory? cartella,
    HttpClient Function()? creaClient,
    Future<List<int>> Function(String nomeRemoto, void Function(int) avanza)?
        scaricaByte,
    this.baseUrl = kPacchettiBaseUrl,
    this.firme = firmePacchetti,
  }) : _creaClient = creaClient ?? HttpClient.new {
    _cartella = cartella;
    _scaricaByte = scaricaByte;
  }

  /// Dove salvare. Nei test si passa una cartella temporanea, cosi' le prove
  /// non toccano il telefono e non dipendono da path_provider.
  // Non e' `this._cartella` nel costruttore perche' il campo non e' final:
  // `carica()` lo valorizza da solo quando nessuno lo passa.
  Directory? _cartella;
  final HttpClient Function() _creaClient;

  /// Da dove prendere i byte di un file. Normalmente e' la rete; le prove a
  /// schermo la sostituiscono, perche' `testWidgets` gira con un orologio
  /// finto e un'attesa di rete vera non si completerebbe mai.
  // ignore: prefer_final_fields
  Future<List<int>> Function(String, void Function(int))? _scaricaByte;

  final String baseUrl;

  /// Dimensioni e impronte attese. Iniettabile: le prove usano file finti,
  /// perche' quelli veri cambiano a ogni rigenerazione dei contenuti.
  final Map<String, Firma> firme;

  final Set<String> _installati = {};
  final Map<String, double> _progresso = {};
  final Map<String, ErrorePacchetto> _errori = {};
  final Set<String> _inCorso = {};

  Directory? get cartella => _cartella;

  /// Apre la cartella e guarda che cosa c'e' gia'. Da chiamare all'avvio.
  Future<void> carica() async {
    try {
      _cartella ??= Directory(
        '${(await getApplicationSupportDirectory()).path}/pacchetti',
      );
      await _cartella!.create(recursive: true);
    } catch (e) {
      debugPrint('GestorePacchetti: cartella non disponibile: $e');
      return;
    }
    _installati.clear();
    for (final p in pacchetti) {
      if (await _tuttiIFilePresenti(p)) _installati.add(p.id);
    }
    notifyListeners();
  }

  // -------------------------------------------------------------- lettura
  bool installato(String id) => _installati.contains(id);
  bool inCorso(String id) => _inCorso.contains(id);
  double progresso(String id) => _progresso[id] ?? 0;
  ErrorePacchetto? errore(String id) => _errori[id];

  StatoPacchetto stato(String id) {
    if (_inCorso.contains(id)) return StatoPacchetto.inCorso;
    if (_installati.contains(id)) return StatoPacchetto.installato;
    if (_errori.containsKey(id)) return StatoPacchetto.errore;
    return StatoPacchetto.assente;
  }

  /// Quanti pacchetti sono gia' sul telefono.
  int get quantiInstallati => _installati.length;

  /// Percorso di un file di un pacchetto installato, o null.
  String? percorso(String idPacchetto, String file) {
    if (_cartella == null || !_installati.contains(idPacchetto)) return null;
    return '${_cartella!.path}/$idPacchetto/$file';
  }

  /// I suoni del mixer che si possono suonare adesso.
  List<MixerSound> get suoniDisponibili => [
    for (final s in suoniDaiPacchetti)
      if (_installati.contains(s.pacchetto)) s,
  ];

  /// Le scene che si possono scegliere adesso.
  List<CalmSceneDef> get sceneDisponibili => [
    for (final s in sceneDaiPacchetti)
      if (_installati.contains(s.pacchetto)) s,
  ];

  /// Il file del suono, per il mixer.
  String? percorsoSuono(MixerSound s) =>
      s.pacchetto == null ? null : percorso(s.pacchetto!, '${s.id}.m4a');

  /// L'immagine di una scena scaricata, pronta da dare a Flutter.
  ImageProvider? immagineScena(CalmSceneDef s) {
    if (s.pacchetto == null) return null;
    final p = percorso(s.pacchetto!, s.fileScaricato);
    return p == null ? null : FileImage(File(p));
  }

  // ------------------------------------------------------------ scrittura
  /// Scarica un pacchetto intero. Ritorna true se e' andata.
  ///
  /// Si scarica in una cartella a parte e la si sposta al suo posto solo
  /// alla fine: cosi' non esiste mai un pacchetto installato a meta', nemmeno
  /// se l'app viene chiusa durante il download.
  Future<bool> scarica(Pacchetto p) async {
    if (_cartella == null || _inCorso.contains(p.id)) return false;
    _inCorso.add(p.id);
    _errori.remove(p.id);
    _progresso[p.id] = 0;
    notifyListeners();

    final definitiva = Directory('${_cartella!.path}/${p.id}');
    final provvisoria = Directory('${_cartella!.path}/.${p.id}.parte');
    final client = _creaClient();
    try {
      if (await provvisoria.exists()) await provvisoria.delete(recursive: true);
      await provvisoria.create(recursive: true);

      final totale = bytePacchetto(p);
      var fatti = 0;
      for (final voce in p.voci) {
        final firma = firme['${p.id}/${voce.file}'];
        if (firma == null) throw const _Guasto(ErrorePacchetto.integrita);
        final nomeRemoto = nomeRemotoPacchetto(p.id, voce.file);
        void avanza(int n) {
          _progresso[p.id] = totale == 0 ? 0 : (fatti + n) / totale;
          notifyListeners();
        }

        final fonte = _scaricaByte;
        final dati = fonte != null
            ? await fonte(nomeRemoto, avanza)
            : await _scaricaFile(nomeRemoto, client, avanza);

        if (sha256.convert(dati).toString() != firma.sha256) {
          throw const _Guasto(ErrorePacchetto.integrita);
        }
        await File('${provvisoria.path}/${voce.file}').writeAsBytes(dati);
        fatti += dati.length;
        _progresso[p.id] = totale == 0 ? 1 : fatti / totale;
        notifyListeners();
      }

      if (await definitiva.exists()) await definitiva.delete(recursive: true);
      await provvisoria.rename(definitiva.path);
      _installati.add(p.id);
      _progresso[p.id] = 1;
      return true;
    } on _Guasto catch (g) {
      _errori[p.id] = g.motivo;
      return false;
    } on SocketException {
      _errori[p.id] = ErrorePacchetto.rete;
      return false;
    } on HttpException {
      _errori[p.id] = ErrorePacchetto.rete;
      return false;
    } on TimeoutException {
      _errori[p.id] = ErrorePacchetto.rete;
      return false;
    } on FileSystemException catch (e) {
      debugPrint('GestorePacchetti: disco: $e');
      _errori[p.id] = ErrorePacchetto.disco;
      return false;
    } catch (e) {
      debugPrint('GestorePacchetti: ${p.id}: $e');
      _errori[p.id] = ErrorePacchetto.rete;
      return false;
    } finally {
      client.close(force: true);
      if (await provvisoria.exists()) {
        try {
          await provvisoria.delete(recursive: true);
        } catch (_) {}
      }
      _inCorso.remove(p.id);
      notifyListeners();
    }
  }

  Future<List<int>> _scaricaFile(
    String nomeRemoto,
    HttpClient client,
    void Function(int) avanza,
  ) async {
    final richiesta = await client
        .getUrl(Uri.parse('$baseUrl$nomeRemoto'))
        .timeout(const Duration(seconds: 30));
    final risposta = await richiesta.close().timeout(
      const Duration(seconds: 30),
    );
    if (risposta.statusCode != 200) {
      throw HttpException('HTTP ${risposta.statusCode}');
    }
    final dati = <int>[];
    await for (final pezzo in risposta.timeout(const Duration(seconds: 60))) {
      dati.addAll(pezzo);
      avanza(dati.length);
    }
    return dati;
  }

  /// Toglie un pacchetto dal telefono.
  Future<void> elimina(Pacchetto p) async {
    if (_cartella == null) return;
    final d = Directory('${_cartella!.path}/${p.id}');
    try {
      if (await d.exists()) await d.delete(recursive: true);
    } catch (e) {
      debugPrint('GestorePacchetti: non elimino ${p.id}: $e');
    }
    _installati.remove(p.id);
    _progresso.remove(p.id);
    _errori.remove(p.id);
    notifyListeners();
  }

  void dimenticaErrore(String id) {
    if (_errori.remove(id) != null) notifyListeners();
  }

  Future<bool> _tuttiIFilePresenti(Pacchetto p) async {
    for (final voce in p.voci) {
      final firma = firme['${p.id}/${voce.file}'];
      final f = File('${_cartella!.path}/${p.id}/${voce.file}');
      // La dimensione non e' una verifica crittografica, ma intercetta il
      // caso che conta: un file troncato. L'impronta si controlla quando si
      // scarica; rifarla a ogni avvio costerebbe megabyte di letture.
      if (!await f.exists()) return false;
      if (firma != null && await f.length() != firma.byte) return false;
    }
    return true;
  }
}

class _Guasto implements Exception {
  const _Guasto(this.motivo);
  final ErrorePacchetto motivo;
}
