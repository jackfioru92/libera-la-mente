#!/bin/zsh
# Controlla che ogni file dei pacchetti sia scaricabile dall'indirizzo che
# l'app ha compilato dentro, e che sia byte per byte quello atteso.
#
#   tool/verifica_pacchetti.sh
#
# Da lanciare SEMPRE prima di pubblicare una versione, e ogni volta che si
# rigenerano i contenuti: se si cambia un file senza aggiornare il commit in
# kPacchettiBaseUrl, l'app scarica la versione vecchia, l'impronta non torna
# e all'utente compare «il file e' arrivato danneggiato».
set -euo pipefail
cd "$(dirname "$0")/.."

BASE=$(grep -A2 'const String kPacchettiBaseUrl' lib/config.dart \
       | tail -2 | tr -d " '" | tr -d '\n' | sed 's/;//')
echo "indirizzo: $BASE"
echo

GUAI=0
while read -r chiave byte sha; do
  code=$(curl -sS -L -o /tmp/vp.bin -w '%{http_code}' "$BASE$chiave" || echo 000)
  got=$(shasum -a 256 /tmp/vp.bin | cut -d' ' -f1)
  gotb=$(wc -c < /tmp/vp.bin | tr -d ' ')
  if [[ $code == 200 && $got == "$sha" && $gotb == "$byte" ]]; then
    echo "  ok   $chiave ($byte byte)"
  else
    echo "  NO   $chiave  http=$code byte=$gotb atteso=$byte"
    GUAI=$((GUAI+1))
  fi
done < <(python3 -c "
import re
t = open('lib/data/pacchetti_firme.dart').read()
for k, b, s in re.findall(r\"'([^']+)': Firma\((\d+), '([0-9a-f]{64})'\)\", t):
    print(k, b, s)
")
rm -f /tmp/vp.bin

echo
if (( GUAI )); then
  echo "$GUAI file non vanno: l'app NON puo' scaricare i pacchetti."
  echo "Hai rigenerato i contenuti senza rilanciare genera_firme_pacchetti.py,"
  echo "o senza aggiornare il commit in kPacchettiBaseUrl dopo averli pushati?"
  exit 1
fi
echo "Tutti i file sono scaricabili e integri."
