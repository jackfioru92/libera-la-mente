# Lancio

## Rilascio 1.3.0 (francese + pacchetti)

1. **Il bundle in produzione**: `build/app/outputs/bundle/release/app-release.aab`
   (1.3.0, **codice 11**). Note di versione per lingua in `store/traduzioni.csv`.

   > Il 10 è saltato di proposito. Un bundle della 1.3.0 col codice 10 era stato
   > costruito il 16/11 e non si è potuto accertare se fosse già stato caricato:
   > la pagina pubblica mostra la 1.2.2, ma un bundle **in revisione** non si
   > vede da fuori. Play rifiuta un codice già usato e accetta senza problemi un
   > numero più alto, quindi salire a 11 non costa niente mentre insistere sul 10
   > può voler dire caricare 61 MB a mano per due volte. I buchi nella
   > numerazione sono ammessi.
2. Le schede **francesi** (fr-FR e fr-CA) sono **pubblicate**: dal 20/11 Play
   serve `Oasi : respirer et s'apaiser`. Le schermate francesi per ora ereditano
   quelle italiane.
3. Quando la 1.3.0 è live, ripassare le descrizioni delle altre quattro lingue
   dai CSV: quelle su Play sono rimaste indietro — l'italiano dice ancora
   «In italiano, inglese e spagnolo», senza portoghese né francese.

I file dei pacchetti **non** vanno caricati da nessuna parte: stanno nel
repository e l'app li prende da lì.

Prima di caricare, due controlli che si rifiutano di passare a vuoto:

```
bash tool/verifica_pacchetti.sh    # i 10 file si scaricano e le impronte tornano
python3 tool/verifica_aab.py       # cosa c'e' davvero dentro il bundle
```

Il secondo legge i valori attesi da `pubspec.yaml` e da `lib/config.dart`, non
li ha scritti dentro, e controlla versione, codice, le clip francesi, che i file
dei pacchetti siano rimasti fuori e che l'indirizzo sia quello giusto.
Le note di versione pronte da incollare: `python3` sul CSV, oppure prendile da
`store/traduzioni.csv`, riga «Release notes».
Dettagli in [PACCHETTI.md](PACCHETTI.md).

La pubblicazione gestita è **disattivata**: quel che passa la revisione va
online da solo.

---

# Lancio — trovare il pubblico

App pubblica su Play dal 22/10/2026 (solo Android), rinominata **Oasi** lo stesso giorno:
`https://play.google.com/store/apps/details?id=it.liberalamente.app`

> ⚠️ Reddit da questa macchina è bloccato (403 sulle API e sulle pagine), quindi
> i nomi dei subreddit qui sotto sono quelli grandi e storici, **ma le regole di
> ciascuno non le ho potute leggere**: la riga «regole» va controllata nella
> sidebar del sub prima di postare. È l'unico modo per non farsi rimuovere il
> post e bannare l'account.

---

## 0. Dove siamo — aggiornato 05/11/2026

I numeri veri, letti in Play Console (ultimi 28 giorni): **38 acquisizioni,
27 installazioni attuali, 93,1% ancora attive, media 5,00★**. Quindi la
premessa di ottobre («zero recensioni») non vale più, e nemmeno «10 download»:
chi la installa la tiene.

Il collo di bottiglia non è più la prima recensione, è il **numero** di
recensioni: Play ordina i risultati di ricerca anche su quello, e finché sono
poche Oasi la trova solo chi già la conosce. Per questo la v1.2.1 chiede la
valutazione da dentro l'app (§ 0-bis).

| # | Cosa | Stato |
|---|---|---|
| 1 | Chiedere la recensione ai tester del test chiuso | ⚠️ Da fare — ma **devono prima uscire dal programma di test chiuso**, altrimenti la recensione resta invisibile sulla scheda pubblica |
| 2 | Titolo con le parole che la gente cerca | ✅ Fatto 22/10: `Oasi: respira e calma la mente` |
| 3 | Video di 30 s nella scheda Play | ⚠️ Da fare — converte più degli screenshot, ed è lo stesso file per TikTok e Reels |
| 4 | Scheda che dice «nessun annuncio / nessun acquisto in-app» | ✅ Play lo mostra già in automatico |
| 5 | Spagnolo: interfaccia, 192 pillole, 160 titoli ASMR, voce guida, scheda Play | ✅ Fatto 05/11 |
| 6 | Portoghese (Brasile): stesso giro completo | ✅ Fatto 05/11 — insieme allo spagnolo nella **v1.2.2** |

### 0-bis. Cosa resta aperto sulla v1.2.2

In Play Console la scheda è in **sei lingue** (it-IT, en-US, es-419, es-ES,
pt-BR, pt-PT), testi controllati uno per uno, dichiarazione asset AI su «non
etichettare», e le 8 modifiche sono **in revisione** da Google (09/11).

⚠️ **Ma in produzione c'è ancora la 1.2.0**, che parla solo italiano e inglese.
Se la scheda va live prima del bundle, un brasiliano legge una pagina in
portoghese, installa, e trova l'app in italiano: è esattamente il percorso che
produce una stella. **Il bundle va caricato prima, o insieme.**

⚠️ pt-PT ha gli stessi testi di pt-BR, che sono **brasiliani** («celular»,
«ônibus», «tela»). Un portoghese li capisce, ma li riconosce come stranieri;
siccome anche dentro l'app riceve il portoghese brasiliano, la scelta è
coerente. Se un giorno vale la pena, si adatta `store/listing_pt.md` in una
variante europea.

Due cose non le posso fare io:

| Cosa | Perché tocca a te |
|---|---|
| **Caricare `app-release.aab` (63,5 MB, v1.2.2) in Produzione** — è il passo che blocca tutto | Lo strumento di caricamento si ferma a 10 MB |
| Sostituire l'immagine in primo piano | Quella online dice ancora **«Libera la Mente»**; il file giusto è `store/feature-graphic-1024x500.png` (IT) e `-en.png` (EN). Il widget apre un selettore file di sistema, che non posso usare |

### 0-ter. Le stelle: cosa si può fare e cosa no

**Filtrare chi vota male non si può, e non è una questione di volontà.**
L'API di Google non dice mai quante stelle ha messo l'utente — *«The API does
not indicate whether the user reviewed or not, or even whether the review
dialog was shown»*. La recensione va dritta a Play: non ci passa mai dalle
mani, quindi non c'è niente da trattenere.

E l'unico modo per approssimarlo — chiedere prima quante stelle metterebbero e
mandare allo store solo i contenti — è **vietato esplicitamente**: *«Your app
shouldn't ask the user any questions before or while presenting the rating
card, including questions about their opinion (such as "Do you like the app?")
or predictive questions (such as "Would you rate this app 5 stars")»*. Per Play
è manipolazione delle valutazioni, e si paga con la rimozione dell'app.

**Quello che si fa invece**, e che riduce le stelle basse per davvero:

| | dove |
|---|---|
| una via di sfogo facile, **lontana dalla richiesta di voto** | card «Qualcosa non va?» nel diario, e sotto «nessuna voce per questa lingua» |
| l'email arriva già scritta, con versione e sistema operativo in chiaro nel corpo | `lib/services/segnalazione.dart` |
| sapere subito di una recensione bassa e poter rispondere | Play Console → Notifiche email → Recensioni a 1-2-3 stelle **attive** (09/11) |

⚠️ Due prove impediscono di ricollegare le due cose per sbaglio: `review.dart`
non può nominare la segnalazione, `segnalazione.dart` non può nominare il voto,
e nessun testo delle traduzioni può chiedere un'opinione o delle stelle
(`test/segnalazione_test.dart`).

⚠️ La descrizione breve non può contenere parole di prezzo o promozione
(«gratis», «free»): Play la rifiuta. Nella descrizione completa sono ammesse.
Per questo le tre descrizioni brevi ora sono solo descrittive.

---

## 1. I canali che in Italia rendono più di Reddit

Il pubblico italiano del benessere (over 30, ansia, insonnia) **non sta su
Reddit**. Reddit italiano è piccolo e tecnico.

### a) Blog Android italiani — il canale col rapporto migliore
TuttoAndroid, AndroidWorld, SmartWorld, HDblog, Androidiani hanno rubriche tipo
«le app della settimana» e una pagina *Contatti / Segnala un'app*. Una
segnalazione accolta vale migliaia di visite, e sono abituati a riceverle dagli
sviluppatori.

⚠️ Gli indirizzi non li scrivo qui perché cambiano: prendili dalla pagina
Contatti di ciascun sito. Mail pronta al § 3e.

### b) Gruppi Facebook italiani
Mindfulness, meditazione, ansia, insonnia, «app utili». In Italia è lì che sta
il pubblico. Regole: leggi se la promozione è ammessa (molti hanno un giorno
dedicato), scrivi dal profilo vero, e **resta nei commenti a rispondere** —
pubblicare e sparire è ciò che fa cancellare il post.

### c) TikTok / Instagram Reels — il tetto più alto, costo zero
Il quadrato che respira è contenuto nativo per quelle piattaforme: 20-30
secondi, nessuna voce, una riga di testo sopra («respira con il quadrato per
30 secondi»), link in bio. Non serve mostrarsi in faccia.
Tre formati che funzionano: la sessione da un minuto in presa diretta; le
pillole lette su una scena che respira; «l'app che uso per dormire» con il
mixer di suoni.

---

## 2. Reddit — come, prima di dove

Il *come* conta più del *dove*:

1. L'account deve avere storia e karma. Un account nuovo che posta un link
   viene rimosso da AutoModerator senza che tu lo sappia.
2. **Un sub al giorno**, e testo diverso ogni volta. Lo stesso testo in cinque
   sub lo stesso giorno è spam anche per i filtri automatici.
3. Resta nei commenti per le due ore dopo il post. È quello che decide se sale.
4. Niente «upvote please», niente account secondari.
5. Se un sub vieta i link, **non** aggirarlo mettendo il link nel primo
   commento: è la cosa per cui si viene bannati.

### Primo giro — subreddit dei maker (i più accoglienti)
| Sub | Taglio del post |
|---|---|
| r/SideProject | storia del progetto: perché l'ho fatta, quanto ci ho messo, cosa non funziona ancora |
| r/FlutterDev | tecnico: Flutter, player YouTube unico nella shell per non interrompere l'audio, suoni sintetizzati offline |
| r/androidapps | elenco di cosa fa, onesto sui limiti (cerca se hanno un giorno o un tag per gli sviluppatori) |
| r/alphaandbetausers | solo se riapri un canale di test |

### Secondo giro — il pubblico vero (severi)
r/Meditation, r/Mindfulness, r/ASMR, r/Anxiety, r/insomnia.
Quasi tutti **vietano l'autopromozione**. Lì non si posta: si partecipa, e si
nomina l'app solo quando qualcuno chiede esattamente quella cosa («an offline
breathing app with no subscription?»). Testo al § 3d.
Postare un link a freddo in questi sub brucia il sub per sempre: sono quelli
che valgono di più, non sprecarli al primo giorno.

### Terzo giro — privacy
r/privacy, r/degoogle. Il gancio è forte: nessun account, niente pubblicità,
tutto resta sul telefono.
⚠️ **Ma dentro l'app c'è il player YouTube**, cioè un tracciatore Google, e in
quei sub lo trovano in dieci minuti. O lo dichiari nel post («la parte ASMR usa
il player YouTube ufficiale; il mixer di suoni è locale e offline»), o non ci
vai. Mentire lì costa più di quanto rende.

### Italiani
r/Italia (l'autopromozione viene presa male: solo se esiste un thread
dedicato), r/ItalyInformatica (lì «ho fatto un'app» è accettato, taglio
tecnico).

---

## 3. Testi pronti

### a) r/SideProject (inglese)
> **I built a free breathing + ASMR app because every alternative wanted €70/year**
>
> Box breathing (4-4-4-4) guided by a square that breathes with you, a calm
> voice that says the phase out loud and a vibration on every change — so you
> can do it with your eyes closed, on a train or before sleep.
>
> No account, no ads, no subscription, no analytics. Everything stays on the
> phone. 190+ short written "pills" (Seneca, Marcus Aurelius, Lao Tzu, plus
> ideas inspired by Flow and The Power of Now), a local sound mixer (rain,
> fire, wind, white/pink/brown noise — synthesised, works offline and with the
> screen off) and 160 ASMR videos through the official YouTube player.
>
> Flutter, Android only for now. Built it in about five weeks in the evenings.
>
> What I'd like to know: does the voice sound natural enough to use at night,
> and is one minute really enough to feel something?
>
> <link>

### b) r/androidapps (inglese)
> **[Dev] Oasi — box breathing, written pills and ASMR. Free, no account, no ads.**
>
> - breathing square 3-6 s per side, 1-10 min or unlimited, screen stays on
> - voice guide (IT/EN) + haptic metronome: usable with the screen off
> - local sound mixer, synthesised, offline, no copyright
> - 17 ASMR categories (barber, cleaning, shoe shine, fire, rain, train…)
> - 190+ written pills, save your own
> - streak calendar, everything on-device
>
> Honest limits: **Android only** (no iOS yet), the ASMR part needs the
> internet and uses the official YouTube player, and the guide voices were
> generated with a TTS I still want to replace with a human one.
>
> Free forever, there's a "buy me a coffee" button and nothing else.
>
> <link>

### c) r/ItalyInformatica (italiano)
> **Ho fatto un'app di respirazione in Flutter: tre cose che non avevo previsto**
>
> Gratis, senza account e senza pubblicità, su Play da ieri. Le tre cose:
>
> 1. **L'audio che non deve interrompersi cambiando scheda.** Un solo
>    `YoutubePlayer` vive nel mini-player della shell, sempre nella stessa
>    posizione dell'albero dei widget. Spostarlo = ricaricare il video.
> 2. **La vibrazione su Android non è `HapticFeedback`.** Quella passa dal
>    feedback al tocco di sistema: se l'utente l'ha spento, non senti niente.
>    Ci vuole il pacchetto `vibration` con durate e ampiezze esplicite.
> 3. **I suoni li ho sintetizzati** (numpy + FFT, poi AAC) invece di cercarli
>    royalty-free: 4 MB, zero copyright, funzionano offline e a schermo spento.
>
> Codice: <github>. Volentieri critiche, anche cattive.
>
> <link>

### d) Commento (non post) nei sub di meditazione e ansia
Da usare **solo** quando qualcuno chiede esattamente questo:
> I made one for myself for this exact reason, so take it with that bias:
> Oasi, Android, box breathing with a voice that says the phase out
> loud and a vibration at each change, so it works with the screen off. Free,
> no account, no subscription — I'm not monetising it. The ASMR part streams
> from YouTube; the sound mixer is local and offline.

### e) Mail ai blog Android italiani (italiano)
> Oggetto: Oasi — app italiana di respirazione guidata, gratuita e senza pubblicità
>
> Buongiorno,
> vi segnalo **Oasi**, che ho pubblicato su Play il 22 ottobre.
>
> È un'app italiana di respirazione quadrata: un quadrato che respira con
> l'utente, una voce che dice la fase a voce alta e una vibrazione a ogni
> cambio, così si può usare a occhi chiusi o a schermo spento. Dentro ci sono
> anche 190 pillole scritte, un mixer di suoni sintetizzati che funziona
> offline e 17 categorie ASMR.
>
> Quello che la distingue dalle altre: **gratuita per intero, senza account,
> senza pubblicità e senza abbonamenti**. Nessun dato lascia il telefono — non
> c'è nemmeno un sistema di statistiche. Chi vuole può offrire un caffè, e
> basta.
>
> Scheda Play: <link>
> Codice: <github>
> Materiali (icona, grafiche, screenshot): posso mandarveli o trovarli in
> allegato.
>
> Resto a disposizione per una prova o per qualunque domanda.
> Giacomo Fiorucci — fgiacomo92@gmail.com

### f) Gruppi Facebook (italiano)
> Ho passato l'estate a farmi un'app per respirare, perché tutte quelle che
> avevo provato chiedevano 70 € l'anno per quattro respiri.
>
> Si chiama **Oasi**. Un quadrato che respira con te, una voce che
> ti dice quando inspirare e una vibrazione a ogni cambio: puoi farla a occhi
> chiusi, prima di dormire. Dentro ci sono anche frasi brevi da leggere in
> dieci secondi e dei suoni per rilassarsi.
>
> È gratis davvero: nessun account, nessuna pubblicità, nessun abbonamento, e
> niente di quello che fai esce dal telefono. Per ora solo Android.
>
> Se la provate mi fareste un favore enorme a dirmi se la voce è troppo
> robotica — è la cosa su cui sono più in dubbio.
>
> <link>

---

## 4. Misurare, se no non impari niente

Play Console → *Acquisizione utenti* mostra la sorgente **solo se il link la
porta**. Un link per canale:

```
...details?id=it.liberalamente.app&referrer=utm_source%3Dreddit%26utm_medium%3Dpost%26utm_campaign%3Dlancio
...details?id=it.liberalamente.app&referrer=utm_source%3Dfacebook%26utm_medium%3Dgruppo%26utm_campaign%3Dlancio
...details?id=it.liberalamente.app&referrer=utm_source%3Dtiktok%26utm_medium%3Dbio%26utm_campaign%3Dlancio
...details?id=it.liberalamente.app&referrer=utm_source%3Dblog%26utm_medium%3Dpr%26utm_campaign%3Dlancio
```

Il numero che conta non è «installazioni» ma **chi c'è ancora al settimo
giorno**: un'app di respirazione che non si riapre non serve a nessuno.

---

## 5. Le due obiezioni che arriveranno, e la risposta

1. **«iOS?»** — Non c'è. Metà del pubblico internazionale è iPhone e lo
   chiederanno al primo post. Mettilo scritto nel post (come sopra), e tieni
   pronta una risposta onesta sui tempi. In alternativa: rimanda i post
   internazionali a quando esce la versione iOS, e parti dall'Italia.
2. **«Non è open source»** — Il repo su GitHub **è pubblico ma non ha una
   licenza**, quindi legalmente è «tutti i diritti riservati»: il peggio dei
   due mondi, perché il codice si legge ma non ti porta nessun credito.
   Aggiungere un file `LICENSE` (MIT o GPL-3.0) è una riga e apre canali che
   oggi non puoi usare: r/opensource, r/degoogle, **F-Droid** (che è dove sta
   il pubblico Android attento alla privacy).
   ⚠️ Il prezzo: con MIT chiunque può ripubblicare la tua app sul Play Store.
   La GPL-3.0 obbliga a tenere il codice aperto e scoraggia la ripubblicazione
   commerciale. Scelta tua, ma vale la pena farla adesso e non dopo.

---

## 6. Cosa non fare

- comprare recensioni o installazioni: Play lo rileva e sospende l'app
- scrivere ai tester «mettetemi 5 stelle» (violazione delle policy Play)
- lo stesso testo in dieci sub o dieci gruppi lo stesso giorno
- cancellare le recensioni negative: non si può, e rispondere bene a una
  recensione da 2 stelle converte più di dieci da 5

---

## 7. GitHub — cosa ci si ottiene davvero, e come

⚠️ Mettiamoci d'accordo su cosa aspettarsi: i *topic* di GitHub portano
**sviluppatori**, non persone con l'ansia. Non è un canale di acquisizione
utenti. Serve a due cose concrete:

1. dare a Google **una seconda pagina indicizzata** che parla dell'app e
   rimanda alla scheda Play;
2. rendere il repo pescabile dalle liste curate (`awesome-flutter`) e dai
   cataloghi (**F-Droid**, AlternativeTo) — che sono veri canali, ma
   ⚠️ **richiedono una licenza**, e oggi il repo non ne ha (vedi § 5.2).

### Topic da incollare (Repo → About → ingranaggio → Topics)
```
flutter  dart  android  meditation  mindfulness  breathing
breathing-exercises  box-breathing  asmr  mental-health
anxiety-relief  sleep  wellness  relaxation  offline-first
no-ads  privacy-friendly  material-design  italiano  flutter-app
```
Sono 20, il massimo che GitHub accetta.

### I tre campi che contano più dei topic
| Campo | Dove | Cosa mettere |
|---|---|---|
| **Description** | About → ingranaggio | `Respirazione quadrata, pillole e ASMR. App Flutter gratuita, senza account, senza pubblicità, tutto in locale.` |
| **Website** | About → ingranaggio | il link alla scheda Play — è questo il rimando che cerchi |
| **Social preview** | Settings → Social preview | la feature graphic 1024×500 che hai già in `store/`. Senza, un link al repo incollato su Reddit o su X compare come un rettangolo grigio |

### Da riga di comando, se hai un token con permesso `repo`
```bash
curl -s -X PUT -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $GITHUB_TOKEN" \
  https://api.github.com/repos/jackfioru92/libera-la-mente/topics \
  -d '{"names":["flutter","dart","android","meditation","mindfulness","breathing","breathing-exercises","box-breathing","asmr","mental-health","anxiety-relief","sleep","wellness","relaxation","offline-first","no-ads","privacy-friendly","material-design","italiano","flutter-app"]}'
```
(⚠️ `gh` non è installato su questa macchina: o il token, o la pagina web.)

### Nel README
In cima, sotto il titolo: il badge di Play con il link, due screenshot
affiancati e una riga che dica *gratis, senza account, senza pubblicità*. Chi
arriva dal repo decide in cinque secondi se aprire la scheda.
