#!/usr/bin/env python3
"""Genera store/traduzioni.csv e traduzioni_it.csv dai listing_*.md.

I file .md sono la fonte: i CSV servono solo a incollare i testi nella Play
Console. Finche' erano scritti a mano hanno preso strade diverse (le note di
rilascio spagnole mancavano, e due descrizioni dicevano ancora "in italiano e
in inglese" dopo l'arrivo dello spagnolo). Qui si rigenerano, cosi' non possono
piu' discordare.

    python3 tool/genera_csv_store.py

I .md hanno le stesse sezioni nello stesso ordine, in lingue diverse:
le sezioni si prendono per POSIZIONE, non per titolo.
"""

import csv
import re
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
LINGUE = [("it-IT", "listing_it.md"), ("en-US", "listing_en.md"),
          ("es-ES", "listing_es.md"), ("pt-BR", "listing_pt.md"),
          ("fr-FR", "listing_fr.md")]

# posizione della sezione nel file -> (etichetta inglese, etichetta italiana, limite)
CAMPI = [
    (0, "App name", "Nome app", 30),
    (1, "Short description", "Descrizione breve", 80),
    (2, "Full description", "Descrizione completa", 4000),
    (5, "Release notes", "Note di rilascio", 500),
]


def sezioni(percorso: Path) -> list[str]:
    """Il testo sotto ogni '## ...', nell'ordine in cui compare."""
    testo = percorso.read_text(encoding="utf-8")
    pezzi = re.split(r"^## .*$", testo, flags=re.MULTILINE)[1:]  # [0] e' il titolo
    # i commenti HTML sono note per noi, non testo da incollare su Play
    return [re.sub(r"<!--.*?-->", "", p, flags=re.DOTALL).strip() for p in pezzi]


def main() -> int:
    contenuti = {}
    for codice, nome in LINGUE:
        p = RADICE / "store" / nome
        s = sezioni(p)
        if len(s) <= max(i for i, *_ in CAMPI):
            print(f"{nome}: solo {len(s)} sezioni, ne servono almeno {max(i for i, *_ in CAMPI) + 1}")
            return 1
        contenuti[codice] = s

    errori = []
    for indice, etichetta, _, limite in CAMPI:
        for codice, _ in LINGUE:
            n = len(contenuti[codice][indice])
            if n > limite:
                errori.append(f"{codice} {etichetta}: {n} caratteri, il massimo e' {limite}")
    if errori:
        print("\n".join(errori))
        return 1

    for percorso, posizione in (("traduzioni.csv", 1), ("traduzioni_it.csv", 2)):
        righe = [["Field" if posizione == 1 else "Campo"] + [c for c, _ in LINGUE]]
        for indice, *etichette, _ in CAMPI:
            righe.append([etichette[posizione - 1]] + [contenuti[c][indice] for c, _ in LINGUE])
        with (RADICE / "store" / percorso).open("w", encoding="utf-8", newline="") as f:
            csv.writer(f, quoting=csv.QUOTE_ALL).writerows(righe)
        print(f"store/{percorso}: {len(righe) - 1} campi x {len(LINGUE)} lingue")

    for indice, etichetta, _, limite in CAMPI:
        misure = ", ".join(f"{c} {len(contenuti[c][indice])}" for c, _ in LINGUE)
        print(f"  {etichetta} (max {limite}): {misure}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
