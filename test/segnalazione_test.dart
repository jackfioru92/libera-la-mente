import 'dart:convert';
import 'dart:io';

import 'package:calma_la_mente/config.dart';
import 'package:calma_la_mente/l10n/app_localizations.dart';
import 'package:calma_la_mente/services/segnalazione.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('l_email di segnalazione', () {
    test('arriva all_indirizzo dell_autore', () {
      final uri = Segnalazione.componi(
        oggetto: 'Oggetto',
        invito: 'Invito',
        etichettaAmbiente: 'Inviato da',
      );
      expect(uri.scheme, 'mailto');
      expect(uri.path, kContactEmail);
      expect(kContactEmail, contains('@'));
    });

    test('gli spazi NON diventano "+"', () {
      // Costruire il mailto con Uri(queryParameters:) codifica in
      // form-urlencoded: gli spazi diventano '+', e diversi client di posta
      // li mostrano tali e quali. L_email arriverebbe piena di '+'.
      final uri = Segnalazione.componi(
        oggetto: 'Oasi — qualcosa non va',
        invito: 'Raccontami cosa e successo',
        etichettaAmbiente: 'Inviato da',
      );
      expect(uri.query, contains('%20'));
      expect(uri.query, isNot(contains('+')));
    });

    test('oggetto e corpo si rileggono interi', () {
      const oggetto = 'Oasi — qualcosa non va';
      const invito = 'Raccontami cosa è successo: cosa stavi facendo?';
      final uri = Segnalazione.componi(
        oggetto: oggetto,
        invito: invito,
        etichettaAmbiente: 'Inviato da',
      );
      // Si decodifica a mano: queryParameters userebbe le regole dei form
      // e trasformerebbe eventuali '+' in spazi, nascondendo il difetto.
      final parti = {
        for (final p in uri.query.split('&'))
          p.split('=').first: Uri.decodeComponent(p.split('=').last),
      };
      expect(parti['subject'], oggetto);
      expect(parti['body'], startsWith(invito));
      expect(parti['body'], contains('Inviato da: '));
    });

    test('l_ambiente e_ nel CORPO, visibile a chi invia', () {
      // L_app promette che nessun dato lascia il telefono: cio' che parte
      // deve stare sotto gli occhi di chi preme invia, e potersi cancellare.
      final uri = Segnalazione.componi(
        oggetto: 'x',
        invito: 'y',
        etichettaAmbiente: 'Inviato da',
      );
      final corpo = Uri.decodeComponent(
        uri.query.split('&').firstWhere((p) => p.startsWith('body=')).substring(5),
      );
      expect(corpo, contains(kAppVersion));
      expect(corpo, contains(Platform.operatingSystem));
    });

    test('la versione dichiarata e_ quella del pubspec', () {
      final riga = File('pubspec.yaml')
          .readAsLinesSync()
          .firstWhere((r) => r.startsWith('version:'));
      final versione = riga.split(':')[1].trim().split('+').first;
      expect(
        kAppVersion,
        versione,
        reason: 'kAppVersion in lib/config.dart non segue pubspec.yaml: '
            'una segnalazione direbbe la versione sbagliata',
      );
    });
  });

  group('le regole di Google Play sulle valutazioni', () {
    // Il filtro "chiedi quante stelle e manda allo store solo i contenti" e_
    // vietato: Play non permette di chiedere all_utente la sua opinione prima
    // della finestra di voto, ne_ di sollecitare solo le recensioni positive.
    // E_ anche impossibile: l_API non dice mai quante stelle ha messo.
    // Queste due prove impediscono di ricollegare le due cose per sbaglio.
    test('il voto non sa niente della segnalazione', () {
      final codice = File('lib/services/review.dart').readAsStringSync();
      expect(codice, isNot(contains('segnalazione')));
      expect(codice, isNot(contains('Segnalazione')));
    });

    test('la segnalazione non sa niente del voto', () {
      final codice = File('lib/services/segnalazione.dart').readAsStringSync();
      expect(codice, isNot(contains('in_app_review')));
      expect(codice, isNot(contains('ReviewService')));
      expect(codice, isNot(contains('requestReview')));
    });

    test('nessun testo a schermo chiede un voto o l_opinione', () {
      // Una domanda del tipo "ti piace l_app?" o "ci daresti 5 stelle?" prima
      // della scheda di valutazione fa rimuovere l_app.
      //
      // Si guardano i file delle traduzioni, cioe' tutto cio' che l_utente
      // legge davvero: cercare nei .dart pescherebbe anche i commenti che
      // spiegano questa regola, e la prova fallirebbe sulla propria sentinella.
      final vietate = RegExp(
        r'(cinque|5|five|cinco)\s*(stelle|stars|estrellas)'
        r'|ti\s*piace\s*l.app|do\s*you\s*like|te\s*gusta\s*la\s*app'
        r'|voto\s*all.app|rate\s*(this\s*)?app',
        caseSensitive: false,
      );
      for (final f in Directory('lib/l10n').listSync()) {
        if (f is! File || !f.path.endsWith('.arb')) continue;
        final frasi = (jsonDecode(f.readAsStringSync()) as Map)
          ..removeWhere((k, _) => (k as String).startsWith('@'));
        for (final e in frasi.entries) {
          expect(
            vietate.hasMatch('${e.value}'),
            isFalse,
            reason: '${f.path}: "${e.key}" chiede un voto o l_opinione',
          );
        }
      }
    });
  });

  group('le stringhe della segnalazione', () {
    for (final lingua in ['it', 'en', 'es', 'pt']) {
      testWidgets('ci sono in "$lingua" e non sono vuote', (t) async {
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
        for (final s in [
          l.segnalaTitolo,
          l.segnalaHint,
          l.segnalaAzione,
          l.segnalaOggetto,
          l.segnalaInvito,
          l.segnalaAmbiente,
          l.voiceNoneAiuto,
        ]) {
          expect(s.trim(), isNotEmpty);
        }
        // Il ripiego senza app di posta deve DIRE l_indirizzo, senno_ chi non
        // ha un client di posta resta senza nessun modo di scrivere.
        expect(l.segnalaNoMail(kContactEmail), contains(kContactEmail));
      });
    }
  });
}
