import 'package:calma_la_mente/services/prefs.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('le pillole preferite sopravvivono a un riavvio', () async {
    final prima = await AppPrefs.load();
    await prima.toggleFavPill('o01');
    await prima.toggleFavPill('c03');
    await prima.toggleFavPill('o01'); // tolta di nuovo
    await prima.toggleFavVideo('Hvtc9BWahMQ');
    await prima.addCustomPill('Una frase mia', fonte: 'Io');

    // Nuova istanza = app riaperta: rilegge da disco.
    final dopo = await AppPrefs.load();
    expect(dopo.isFavPill('c03'), isTrue);
    expect(dopo.isFavPill('o01'), isFalse);
    expect(dopo.isFavVideo('Hvtc9BWahMQ'), isTrue);
    expect(dopo.customPills.single.testo.it, 'Una frase mia');
    expect(dopo.customPills.single.fonte?.it, 'Io');
  });

  test('sessioni e serie di giorni', () async {
    final p = await AppPrefs.load();
    await p.recordSession(3);
    await p.recordSession(5); // stesso giorno: la serie resta 1
    expect(p.totalSessions, 2);
    expect(p.totalMinutes, 8);
    expect(p.streak, 1);
  });

  group('quando si puo chiedere il voto sul Play Store', () {
    test('mai prima della terza sessione completata', () async {
      final p = await AppPrefs.load();
      expect(p.canAskReview, isFalse, reason: 'zero sessioni');
      await p.recordSession(3);
      expect(p.canAskReview, isFalse, reason: 'alla prima parla il contributo');
      await p.recordSession(3);
      expect(p.canAskReview, isFalse, reason: 'alla seconda e ancora presto');
      await p.recordSession(3);
      expect(p.canAskReview, isTrue, reason: 'alla terza si');
    });

    test('chiesto una volta, non si ripete alla sessione dopo', () async {
      final p = await AppPrefs.load();
      for (var i = 0; i < 3; i++) {
        await p.recordSession(3);
      }
      await p.setReviewAsked();
      expect(p.canAskReview, isFalse);
      for (var i = 0; i < 20; i++) {
        await p.recordSession(3);
      }
      // Soglia 15 superata, ma sono passati zero giorni dall'ultima volta.
      expect(p.canAskReview, isFalse, reason: 'due mesi di distanza minimi');
    });

    test('passati due mesi e raggiunta la soglia, si richiede', () async {
      SharedPreferences.setMockInitialValues({
        'review_asks': 1,
        'review_last': DateTime.now()
            .subtract(const Duration(days: 61))
            .millisecondsSinceEpoch,
        'tot_sessions': 15,
      });
      final p = await AppPrefs.load();
      expect(p.canAskReview, isTrue);
    });

    test('passati due mesi ma soglia non raggiunta, si aspetta', () async {
      SharedPreferences.setMockInitialValues({
        'review_asks': 1,
        'review_last': DateTime.now()
            .subtract(const Duration(days: 400))
            .millisecondsSinceEpoch,
        'tot_sessions': 14,
      });
      final p = await AppPrefs.load();
      expect(p.canAskReview, isFalse);
    });

    test('dopo tre richieste non si chiede mai piu', () async {
      SharedPreferences.setMockInitialValues({
        'review_asks': 3,
        'review_last': DateTime.now()
            .subtract(const Duration(days: 4000))
            .millisecondsSinceEpoch,
        'tot_sessions': 9999,
      });
      final p = await AppPrefs.load();
      expect(p.canAskReview, isFalse);
    });
  });
}
