#!/bin/zsh
# Carica i file di store/pacchetti/ fra gli allegati di una release GitHub.
#
#   GITHUB_TOKEN=ghp_... tool/pubblica_pacchetti.sh [tag]
#
# Il tag predefinito e' quello che l'app cerca (vedi kPacchettiBaseUrl in
# lib/config.dart): cambiarlo qui senza cambiarlo li' rende i pacchetti
# non scaricabili.
#
# Gli allegati di una release stanno in una cartella piatta, quindi il nome
# remoto e' `<pacchetto>__<file>`: e' la stessa forma che l'app compone.
#
# Il token serve il permesso `contents:write` sul repository.
set -euo pipefail
cd "$(dirname "$0")/.."

REPO=jackfioru92/libera-la-mente
TAG=${1:-pacchetti-v1}
: "${GITHUB_TOKEN:?serve GITHUB_TOKEN (permesso contents:write su $REPO)}"

api() { curl -sS -H "Authorization: Bearer $GITHUB_TOKEN" \
             -H 'Accept: application/vnd.github+json' "$@"; }

# Il tag esiste gia'?
ID=$(api "https://api.github.com/repos/$REPO/releases/tags/$TAG" \
     | python3 -c 'import json,sys; print(json.load(sys.stdin).get("id",""))')

if [[ -z $ID ]]; then
  echo "Creo la release $TAG"
  ID=$(api -X POST "https://api.github.com/repos/$REPO/releases" \
        -d "$(python3 -c "import json,sys; print(json.dumps({
              'tag_name': '$TAG', 'name': 'Pacchetti di contenuti',
              'body': 'Suoni e sfondi scaricabili dall\'app. Generati da tool/genera_suoni_oriente.py e tool/genera_sfondi_oriente.py.'}))")" \
       | python3 -c 'import json,sys; print(json.load(sys.stdin)["id"])')
else
  echo "Release $TAG gia_ presente (id $ID)"
fi

# Allegati gia' caricati: vanno cancellati prima di sostituirli, GitHub non
# sovrascrive e rifiuterebbe un nome duplicato.
GIA=$(api "https://api.github.com/repos/$REPO/releases/$ID/assets" \
      | python3 -c 'import json,sys
for a in json.load(sys.stdin): print(a["id"], a["name"])')

for cartella in store/pacchetti/*/; do
  pacchetto=$(basename "$cartella")
  for f in "$cartella"*; do
    nome="${pacchetto}__$(basename "$f")"
    vecchio=$(echo "$GIA" | awk -v n="$nome" '$2==n {print $1}')
    if [[ -n $vecchio ]]; then
      api -X DELETE "https://api.github.com/repos/$REPO/releases/assets/$vecchio" >/dev/null
    fi
    curl -sS -X POST \
      -H "Authorization: Bearer $GITHUB_TOKEN" \
      -H 'Content-Type: application/octet-stream' \
      --data-binary @"$f" \
      "https://uploads.github.com/repos/$REPO/releases/$ID/assets?name=$nome" \
      >/dev/null
    echo "  caricato $nome ($(du -h "$f" | cut -f1))"
  done
done

echo
echo "Prova che siano davvero scaricabili:"
for cartella in store/pacchetti/*/; do
  pacchetto=$(basename "$cartella")
  for f in "$cartella"*; do
    nome="${pacchetto}__$(basename "$f")"
    url="https://github.com/$REPO/releases/download/$TAG/$nome"
    stato=$(curl -sSL -o /dev/null -w '%{http_code}' "$url")
    echo "  $stato  $nome"
  done
done
