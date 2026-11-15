// Costanti di configurazione dell'app (contatti, donazioni).

/// Versione mostrata nelle segnalazioni.
///
/// Tenuta allineata a `pubspec.yaml` da una prova
/// (`test/segnalazione_test.dart`): senza, una segnalazione direbbe
/// la versione sbagliata e manderebbe a cercare un difetto gia' corretto.
const String kAppVersion = '1.3.0';

/// Email dell'autore: usata per le donazioni PayPal e per il contatto.
const String kContactEmail = 'fgiacomo92@gmail.com';

/// Link "offrimi un caffè".
///
/// Il flusso PayPal "Donate" (`/donate/?business=...`) è riservato alle
/// organizzazioni: con un conto personale mostra "l'organizzazione non può
/// accettare donazioni". Qui si usa il pagamento classico a importo libero,
/// che i conti personali accettano. Se crei un link PayPal.Me (paypal.me),
/// sostituisci l'intera stringa con `https://paypal.me/<tuonome>`.
///
/// Nota store: donazioni e abbonamenti allo sviluppatore dentro l'app
/// dovrebbero passare da Google Play Billing / Apple IAP; il link esterno
/// è tollerato su Play, a rischio su App Store. Da valutare prima del rilascio.
final String kDonateUrl = Uri.https('www.paypal.com', '/cgi-bin/webscr', {
  'cmd': '_xclick',
  'business': kContactEmail,
  'currency_code': 'EUR',
  'item_name': 'Un caffè per Oasi',
  'no_shipping': '1',
}).toString();

/// Da dove si scaricano i pacchetti di suoni e sfondi.
///
/// Sono ospitati fra gli allegati di una release GitHub del repository
/// pubblico dell'app: HTTPS, nessun server da tenere in piedi, nessun costo.
/// Il nome remoto e' `<pacchetto>__<file>` perche' gli allegati di una
/// release stanno tutti nella stessa cartella piatta.
///
/// Per spostarli altrove basta cambiare questa riga: l'app verifica comunque
/// l'impronta SHA-256 di ogni file (vedi lib/data/pacchetti_firme.dart),
/// quindi un host che servisse un file diverso verrebbe rifiutato.
const String kPacchettiBaseUrl =
    'https://github.com/jackfioru92/libera-la-mente/releases/download/pacchetti-v1/';
