#!/usr/bin/env python3
"""Guarda DENTRO l'aab di rilascio, prima di caricarlo su Play.

    python3 tool/verifica_aab.py

Non si fida del fatto che `flutter build` sia uscito con 0: una build riuscita
puo' comunque produrre un bundle che punta a un indirizzo vecchio, o che si
porta dentro i file dei pacchetti, o con un codice di versione che non e' quello
che credi. I valori attesi si leggono da `pubspec.yaml` e da `lib/config.dart`,
non sono scritti qui: cosi' non possono restare indietro.

Il manifesto di un bundle non e' XML, e' un aapt.pb.XmlNode (protobuf). Il
lettore qui sotto non ha bisogno dello schema: percorre i campi e tira fuori gli
attributi di <manifest>. Provato per mutazione (versionCode cambiato nei byte:
il lettore lo segue).
"""
import re
import sys
import zipfile
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
AAB = RADICE / "build/app/outputs/bundle/release/app-release.aab"


# ----- lettore minimo di protobuf -------------------------------------------

def _varint(dati, i):
    ris = turno = 0
    while i < len(dati):
        b = dati[i]
        i += 1
        ris |= (b & 0x7F) << turno
        if not b & 0x80:
            return ris, i
        turno += 7
        if turno > 63:
            return None, i
    return None, i


def _campi(dati):
    i = 0
    while i < len(dati):
        chiave, i = _varint(dati, i)
        if chiave is None:
            return
        numero, tipo = chiave >> 3, chiave & 7
        if tipo == 0:
            v, i = _varint(dati, i)
        elif tipo == 2:
            lung, i = _varint(dati, i)
            if lung is None or i + lung > len(dati):
                return
            v, i = dati[i:i + lung], i + lung
        elif tipo == 5:
            v, i = dati[i:i + 4], i + 4
        elif tipo == 1:
            v, i = dati[i:i + 8], i + 8
        else:
            return
        yield numero, tipo, v


def _interi(dati, prof=0):
    fuori = []
    if prof > 4:
        return fuori
    for _, tipo, v in _campi(dati):
        if tipo == 0:
            fuori.append(v)
        elif tipo == 2 and isinstance(v, bytes):
            fuori += _interi(v, prof + 1)
    return fuori


def attributi_manifesto(byte_manifesto):
    """{nome: valore} degli attributi di <manifest>."""
    for numero, tipo, v in _campi(byte_manifesto):
        if numero != 1 or tipo != 2:            # XmlNode.element
            continue
        attrs = {}
        for n2, t2, v2 in _campi(v):
            if n2 != 4 or t2 != 2:              # XmlElement.attribute
                continue
            nome = valore = None
            numeri = []
            for n3, t3, v3 in _campi(v2):
                if n3 == 2 and t3 == 2:         # name
                    nome = v3.decode("utf-8", "replace")
                elif n3 == 3 and t3 == 2:       # value, come stringa
                    valore = v3.decode("utf-8", "replace")
                elif n3 == 5 and t3 == 2:       # compiled_item, come numero
                    numeri += _interi(v3)
            if nome:
                if valore:
                    attrs[nome] = valore
                else:
                    utili = [x for x in numeri if x]
                    attrs[nome] = str(utili[-1]) if utili else "0"
        return attrs
    return {}


# ----- valori attesi, letti dal progetto ------------------------------------

def attesi():
    testo = (RADICE / "pubspec.yaml").read_text()
    m = re.search(r"^version:\s*([0-9.]+)\+(\d+)\s*$", testo, re.M)
    if not m:
        sys.exit("non riesco a leggere `version:` da pubspec.yaml")
    nome, codice = m.group(1), m.group(2)

    conf = (RADICE / "lib/config.dart").read_text()
    m = re.search(r"libera-la-mente/'?\s*'?([0-9a-f]{40})", conf)
    if not m:
        sys.exit("non riesco a leggere il commit dei pacchetti da lib/config.dart")
    return nome, codice, m.group(1)


def main():
    nome_atteso, codice_atteso, commit = attesi()

    if not AAB.exists():
        sys.exit(f"il bundle non c'e': {AAB}\nlancia prima: flutter build appbundle --release")

    peso = AAB.stat().st_size
    print(f"file: {AAB.relative_to(RADICE)}")
    print(f"peso: {peso:,} byte ({peso / 1048576:.1f} MB)\n")

    esiti = []

    def controlla(etichetta, passa, dettaglio=""):
        esiti.append(passa)
        print(f"  {'ok  ' if passa else 'NO  '} {etichetta}" + (f" — {dettaglio}" if dettaglio else ""))

    with zipfile.ZipFile(AAB) as z:
        nomi = z.namelist()
        attrs = attributi_manifesto(z.read("base/manifest/AndroidManifest.xml"))

        controlla(f"versionName {nome_atteso}",
                  attrs.get("versionName") == nome_atteso,
                  f"trovato {attrs.get('versionName')}")
        controlla(f"versionCode {codice_atteso}",
                  attrs.get("versionCode") == codice_atteso,
                  f"trovato {attrs.get('versionCode')}")
        controlla("pacchetto it.liberalamente.app",
                  attrs.get("package") == "it.liberalamente.app",
                  f"trovato {attrs.get('package')}")

        lingue = {}
        for n in nomi:
            m = re.search(r"/assets/audio/([a-z]{2})/", n)
            if m:
                lingue[m.group(1)] = lingue.get(m.group(1), 0) + 1
        controlla("5 clip vocali francesi", lingue.get("fr") == 5,
                  f"fr={lingue.get('fr')}  (tutte: {dict(sorted(lingue.items()))})")

        dentro = [n for n in nomi if re.search(
            r"(oriente_suoni|oriente_sfondi|scena_(bambu|fuji|lanterne|torii|zen)\.jpg)", n)]
        controlla("i file dei pacchetti restano FUORI dal bundle", not dentro,
                  "fuori, come deve" if not dentro else f"dentro: {dentro[:4]}")

        atteso = f"libera-la-mente/{commit}/store/pacchetti/".encode()
        vecchio = b"/releases/download/"
        trovato = sbagliato = False
        for n in nomi:
            if n.endswith((".so", ".bin", ".dat")) or "flutter_assets" in n:
                d = z.read(n)
                if atteso in d:
                    trovato = True
                if vecchio in d and b"libera-la-mente" in d:
                    sbagliato = True
        controlla(f"indirizzo dei pacchetti al commit {commit[:7]}", trovato)
        controlla("nessun vecchio indirizzo di release", not sbagliato)

    print()
    if all(esiti):
        print("Il bundle e' coerente. Resta da controllare su Play che il codice "
              f"{codice_atteso} non sia gia' stato usato: Play rifiuta un codice ripetuto.")
        return 0
    print("ALMENO UN CONTROLLO E' FALLITO: non caricare questo bundle.")
    return 1


if __name__ == "__main__":
    sys.exit(main())
