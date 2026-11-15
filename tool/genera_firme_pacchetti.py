#!/usr/bin/env python3
"""Scrive lib/data/pacchetti_firme.dart leggendo store/pacchetti/.

    python3 tool/genera_firme_pacchetti.py

Dimensione e impronta SHA-256 di ogni file che l'app puo' scaricare. Scritte
a mano si sbaglierebbero al primo file rigenerato, e l'app rifiuterebbe un
download perfettamente valido (o, peggio, ne accetterebbe uno corrotto).

Va rilanciato ogni volta che si rigenerano i suoni o gli sfondi.
"""
import hashlib, os, sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
PACCHETTI = RADICE / 'store' / 'pacchetti'
USCITA = RADICE / 'lib' / 'data' / 'pacchetti_firme.dart'


def main():
    if not PACCHETTI.is_dir():
        print(f'manca {PACCHETTI}: lancia prima i due generatori')
        return 1
    righe = []
    totale = 0
    for cartella in sorted(PACCHETTI.iterdir()):
        if not cartella.is_dir():
            continue
        for f in sorted(cartella.iterdir()):
            if f.name.startswith('.'):
                continue
            dati = f.read_bytes()
            chiave = f'{cartella.name}/{f.name}'
            righe.append(f"  '{chiave}': Firma({len(dati)}, "
                         f"'{hashlib.sha256(dati).hexdigest()}'),")
            totale += len(dati)

    USCITA.write_text(
        "// GENERATO DA tool/genera_firme_pacchetti.py — non modificare a mano.\n"
        "//\n"
        "// Dimensione e impronta di ogni file scaricabile. L'app rifiuta un file\n"
        "// che non corrisponde: un download interrotto a meta' non deve finire\n"
        "// nella cartella dei pacchetti e sembrare installato.\n"
        "\n"
        "/// Quanto pesa un file e che impronta deve avere.\n"
        "class Firma {\n"
        "  const Firma(this.byte, this.sha256);\n"
        "  final int byte;\n"
        "  final String sha256;\n"
        "}\n"
        "\n"
        "/// Chiave: `<pacchetto>/<file>`.\n"
        "const Map<String, Firma> firmePacchetti = {\n"
        + "\n".join(righe) + "\n};\n",
        encoding='utf-8')
    print(f'{USCITA.relative_to(RADICE)}: {len(righe)} file, '
          f'{totale / 1024 / 1024:.1f} MB in tutto')
    return 0


if __name__ == '__main__':
    sys.exit(main())
