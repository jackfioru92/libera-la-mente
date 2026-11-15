# Pacchetti di contenuti scaricabili

Suoni e sfondi che **non stanno nell'APK**: si scaricano dall'app, solo se
l'utente li vuole. Due effetti: il bundle resta leggero per chi non li vuole,
e per aggiungerne altri non serve pubblicare una versione nuova sullo store —
basta caricare i file e rilasciare un'app che li elenchi.

## Come sono fatti

| pezzo | dove |
|---|---|
| suoni (5, sintetizzati) | `tool/genera_suoni_oriente.py` → `store/pacchetti/oriente_suoni/` |
| sfondi (5, disegnati) | `tool/genera_sfondi_oriente.py` → `store/pacchetti/oriente_sfondi/` |
| dimensioni e impronte | `tool/genera_firme_pacchetti.py` → `lib/data/pacchetti_firme.dart` |
| catalogo (nomi, icone, colori) | `lib/data/pacchetti.dart` |
| scaricamento e verifica | `lib/services/pacchetti.dart` |
| schermata | `lib/screens/pacchetti_screen.dart` |
| caricamento su GitHub | `tool/pubblica_pacchetti.sh` |

Nessun campione audio e nessuna foto di terzi: tutto generato qui, come i
loop del mixer già nell'app. Niente licenze da inseguire.

⚠️ **Rigenerando i contenuti va rilanciato `genera_firme_pacchetti.py`.** Se
no l'app confronta i file nuovi con le impronte vecchie e rifiuta ogni
download come «danneggiato». C'è una prova che se ne accorge
(`test/pacchetti_test.dart`, «ogni file del catalogo ha una firma»), ma solo
se il file è *nuovo*: un file **cambiato** con la firma vecchia passa il test
e fallisce sul telefono.

## Dove sono ospitati

Fra gli allegati di una release del repository pubblico
`jackfioru92/libera-la-mente`, tag `pacchetti-v1`. HTTPS, CDN, nessun server
da mantenere, nessun costo. L'indirizzo sta in `kPacchettiBaseUrl`
(`lib/config.dart`).

Gli allegati di una release stanno in una cartella piatta, quindi il nome
remoto è `<pacchetto>__<file>`: `oriente_suoni__campana.m4a`.

Spostarli altrove è una riga di `config.dart`. L'app verifica comunque
l'impronta SHA‑256 di ogni file, quindi **l'host non è un punto di fiducia**:
uno che servisse un file diverso verrebbe rifiutato.

## ⚠️ L'ordine del rilascio conta

```bash
# 1. PRIMA i file, se no chi aggiorna trova «Scarica» che non funziona
GITHUB_TOKEN=ghp_... tool/pubblica_pacchetti.sh

# lo script stampa un 200 per ogni file: controllare che ci siano tutti

# 2. POI l'app
flutter build appbundle --release
```

Invertendo i due passi, per il tempo che passa fra la pubblicazione dell'app
e il caricamento dei file, ogni utente che prova a scaricare un pacchetto
legge «Controlla la connessione e riprova» — e il problema non è la sua
connessione.

## Il pannello delle donazioni

Compare **dopo** che il pacchetto è installato e utilizzabile, mai prima, e
dice a chiare lettere che non sblocca niente. Non è una sfumatura di stile:

- un pannello di pagamento *prima* del contenuto è un pedaggio, e su Play i
  contenuti digitali a pagamento devono passare da Play Billing;
- «Salta» è sempre visibile e non toglie niente.

Due prove lo tengono fermo (`test/pacchetti_schermata_test.dart`): il
contenuto risulta installato *prima* che compaia il grazie, e su un download
fallito non si chiede niente. Spostando la richiesta prima del download,
diventano rosse — verificato.

## Aggiungere un pacchetto nuovo

1. generare i file in `store/pacchetti/<id>/`
2. `python3 tool/genera_firme_pacchetti.py`
3. aggiungere il `Pacchetto` in `lib/data/pacchetti.dart` (nomi nelle cinque
   lingue: c'è una prova che lo controlla) e, se sono suoni o scene, le voci
   in `suoniDaiPacchetti` / `sceneDaiPacchetti`
4. `tool/pubblica_pacchetti.sh`, poi la build

## Dove finiscono sul telefono

`<cartella di supporto dell'app>/pacchetti/<id>/`. Si scarica in
`.<id>.parte` e si rinomina alla fine: così non esiste mai un pacchetto
installato a metà, nemmeno se l'app viene chiusa durante il download.
All'avvio si controlla che tutti i file ci siano e pesino quanto devono; uno
troncato non conta come installato.
