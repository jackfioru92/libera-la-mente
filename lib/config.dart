// Costanti di configurazione dell'app (contatti, donazioni).

/// Versione mostrata nelle segnalazioni.
///
/// Tenuta allineata a `pubspec.yaml` da una prova
/// (`test/segnalazione_test.dart`): senza, una segnalazione direbbe
/// la versione sbagliata e manderebbe a cercare un difetto gia' corretto.
const String kAppVersion = '1.3.1';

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
/// Sono i file che stanno nel repository pubblico dell'app, serviti da
/// raw.githubusercontent: HTTPS, nessun server da tenere in piedi, nessun
/// costo, e soprattutto nessun passo manuale prima di una pubblicazione.
///
/// L'indirizzo e' fissato a un COMMIT, non a un ramo: cosi' non puo' rompersi
/// se un giorno la cartella viene spostata o la storia riscritta. Rigenerando
/// i contenuti va aggiornato anche questo (insieme a pacchetti_firme.dart).
///
/// ⚠️ raw.githubusercontent non e' una CDN per il pubblico: GitHub lo tollera
/// per volumi piccoli. Se l'app cresce, i file vanno spostati fra gli
/// allegati di una release (c'e' gia' tool/pubblica_pacchetti.sh) o su un
/// host statico qualunque: cambia questa riga e [nomeRemotoPacchetto].
/// L'app verifica comunque l'impronta SHA-256 di ogni file (vedi
/// lib/data/pacchetti_firme.dart), quindi l'host non e' un punto di fiducia:
/// uno che servisse un file diverso verrebbe rifiutato.
const String kPacchettiBaseUrl =
    'https://raw.githubusercontent.com/jackfioru92/libera-la-mente/'
    'db409ca43fd96044e4a2094abe11a272d76c2ab7/store/pacchetti/';

/// Come si chiama un file del pacchetto sull'host.
///
/// Qui ricalca le cartelle del repository. Gli allegati di una release GitHub
/// invece stanno tutti insieme, senza cartelle: passando a quelli, questa
/// diventa `'${idPacchetto}__$file'` (ed e' il nome che compone
/// tool/pubblica_pacchetti.sh).
String nomeRemotoPacchetto(String idPacchetto, String file) =>
    '$idPacchetto/$file';
