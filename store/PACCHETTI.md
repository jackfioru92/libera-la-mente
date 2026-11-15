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
| controllo prima di pubblicare | `tool/verifica_pacchetti.sh` |
| spostamento su una release (alternativa) | `tool/pubblica_pacchetti.sh` |

Nessun campione audio e nessuna foto di terzi: tutto generato qui, come i
loop del mixer già nell'app. Niente licenze da inseguire.

⚠️ **Rigenerando i contenuti va rilanciato `genera_firme_pacchetti.py`.** Se
no l'app confronta i file nuovi con le impronte vecchie e rifiuta ogni
download come «danneggiato». C'è una prova che se ne accorge
(`test/pacchetti_test.dart`, «ogni file del catalogo ha una firma»), ma solo
se il file è *nuovo*: un file **cambiato** con la firma vecchia passa il test
e fallisce sul telefono.

## Dove sono ospitati

Nel repository pubblico stesso (`store/pacchetti/`), serviti da
raw.githubusercontent. HTTPS, nessun server, nessun costo e — la cosa che
conta di più — **nessun passo manuale prima di pubblicare una versione**:
basta che il commit sia pushato.

L'indirizzo in `kPacchettiBaseUrl` è fissato a un **commit**, non a un ramo:
così non si rompe nemmeno spostando la cartella o riscrivendo la storia.

```bash
tool/verifica_pacchetti.sh
```

Scarica ogni file dall'indirizzo che l'app ha compilato dentro e ne ricontrolla
l'impronta. Da lanciare prima di ogni pubblicazione.

⚠️ **Rigenerando i contenuti servono tre cose, in quest'ordine**: rilanciare
`genera_firme_pacchetti.py`, committare e pushare i file nuovi, aggiornare il
commit dentro `kPacchettiBaseUrl`. Saltandone una, l'app scarica i file vecchi,
l'impronta non torna e l'utente legge «il file è arrivato danneggiato».
`verifica_pacchetti.sh` se ne accorge subito.

⚠️ **raw.githubusercontent non è una CDN per il pubblico**: GitHub lo tollera
per volumi piccoli, non per servire contenuti a migliaia di installazioni.
Quando l'app cresce, i file vanno spostati fra gli allegati di una release
(`tool/pubblica_pacchetti.sh`, già pronto) o su un host statico qualunque: si
cambiano `kPacchettiBaseUrl` e `nomeRemotoPacchetto` in `lib/config.dart`, due
righe. L'impronta si verifica comunque, quindi l'host non è mai un punto di
fiducia.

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
4. committare e pushare, poi aggiornare il commit in `kPacchettiBaseUrl`
5. `tool/verifica_pacchetti.sh`, poi la build

## Dove finiscono sul telefono

`<cartella di supporto dell'app>/pacchetti/<id>/`. Si scarica in
`.<id>.parte` e si rinomina alla fine: così non esiste mai un pacchetto
installato a metà, nemmeno se l'app viene chiusa durante il download.
All'avvio si controlla che tutti i file ci siano e pesino quanto devono; uno
troncato non conta come installato.
