import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config.dart';

/// Il canale per chi NON e' contento: apre il client di posta con un'email
/// gia' scritta verso [kContactEmail].
///
/// Perche' esiste, e perche' e' tenuto LONTANO dalla richiesta di voto.
/// Chi si trova male di solito non scrive: lascia una stella e sparisce, e
/// quella stella resta per sempre senza che nessuno sappia il motivo. Questo
/// e' l'unico modo lecito di ridurle — dare una strada piu' comoda dello
/// sfogo sullo store, non filtrare chi vota.
///
/// ⚠️ NON va mai mostrato prima o durante la finestra di valutazione, ne'
/// usato per decidere a chi proporla. Le regole di Play vietano di chiedere
/// all'utente la sua opinione prima della scheda di voto («Do you like the
/// app?», «Would you rate this app 5 stars?») e di sollecitare selettivamente
/// le recensioni positive: un filtro del genere fa rimuovere l'app. E non
/// servirebbe comunque, perche' l'API non dice mai quante stelle ha messo.
class Segnalazione {
  const Segnalazione._();

  /// Riga con l'ambiente, messa in chiaro nel corpo dell'email.
  ///
  /// Sta nel testo e non in un campo nascosto apposta: l'app promette che
  /// nessun dato lascia il telefono, quindi cio' che parte deve essere
  /// visibile a chi preme invia, e cancellabile se non lo vuole mandare.
  static String ambiente() {
    final parti = <String>['Oasi $kAppVersion'];
    if (!kIsWeb) {
      try {
        parti.add(Platform.operatingSystem);
        final v = Platform.operatingSystemVersion;
        if (v.isNotEmpty) parti.add(v);
      } catch (_) {
        // Piattaforma che non espone le informazioni: non e' un problema,
        // l'email parte lo stesso con la sola versione dell'app.
      }
    }
    return parti.join(' · ');
  }

  /// L'indirizzo `mailto:` con oggetto e corpo gia' compilati.
  static Uri componi({
    required String oggetto,
    required String invito,
    required String etichettaAmbiente,
  }) {
    final corpo = '$invito\n\n\n—\n$etichettaAmbiente: ${ambiente()}';
    // Costruito a mano invece che con Uri(queryParameters:): quello codifica
    // in form-urlencoded, quindi gli spazi diventano '+' e diversi client di
    // posta li mostrano cosi' come sono. L'email arriverebbe piena di '+'.
    final q = 'subject=${Uri.encodeComponent(oggetto)}'
        '&body=${Uri.encodeComponent(corpo)}';
    // L'indirizzo NON si codifica: encodeComponent trasformerebbe la '@'
    // in '%40', che Uri.parse si tiene nel path e qualche client di
    // posta non rimette a posto.
    return Uri.parse('mailto:$kContactEmail?$q');
  }

  /// Apre il client di posta. Restituisce false se non ce n'e' uno.
  static Future<bool> apri({
    required String oggetto,
    required String invito,
    required String etichettaAmbiente,
  }) async {
    final uri = componi(
      oggetto: oggetto,
      invito: invito,
      etichettaAmbiente: etichettaAmbiente,
    );
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Segnalazione non aperta: $e');
      return false;
    }
  }
}
