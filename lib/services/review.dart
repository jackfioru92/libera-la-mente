import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';

import 'prefs.dart';

/// Il voto sul Play Store, chiesto con la finestra nativa di Google: non porta
/// fuori dall'app e non si sa mai se l'utente ha votato — l'API non lo dice.
///
/// Perche' conta: con zero valutazioni l'app non puo' salire nei risultati di
/// ricerca di Play, quindi chi la cerca non la trova e tutto deve passare dal
/// passaparola. Le prime venti valutazioni sono l'unica cosa che si accumula.
///
/// ⚠️ Non va mai collegata a un bottone "Vota l'app" ne' accompagnata da un
/// invito a mettere cinque stelle: le regole di Play lo vietano, e un voto
/// sollecitato non direbbe niente a chi legge la scheda.
class ReviewService {
  const ReviewService._();

  /// Apre la finestra se e' il momento giusto. Non solleva mai: se qualcosa
  /// non va, l'utente non deve accorgersene — stava meditando.
  static Future<void> maybeAsk(AppPrefs prefs) async {
    if (!prefs.canAskReview) return;
    try {
      final review = InAppReview.instance;
      if (!await review.isAvailable()) return;
      await review.requestReview();
      // Segnato solo dopo la chiamata riuscita: se fallisce si riprova alla
      // sessione dopo invece di bruciare la soglia.
      await prefs.setReviewAsked();
    } catch (e) {
      debugPrint('Richiesta di voto non riuscita: $e');
    }
  }
}
