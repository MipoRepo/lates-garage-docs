#!/usr/bin/env bash
# .claude/hooks/validate-json.sh
# Validoi JSON-tiedostot data/-kansion alla ennen tallennusta.
#
# Käyttö:
#   bash .claude/hooks/validate-json.sh [tiedosto1 tiedosto2 ...]
#
# Ilman argumenteja validoidaan kaikki data/-kansion JSON-tiedostot.
# Skripti palauttaa lopetuskoodin 1, jos jokin tiedosto ei ole validi JSON.

set -u

DATA_DIR="data"
EXIT=0

if [ "$#" -gt 0 ]; then
  FILES=("$@")
else
  FILES=()
  while IFS= read -r f; do
    FILES+=("$f")
  done < <(find "$DATA_DIR" -type f -name '*.json' 2>/dev/null)
fi

PY=""
if command -v python3 >/dev/null 2>&1; then
  PY=python3
elif command -v python >/dev/null 2>&1; then
  PY=python
fi

for f in "${FILES[@]}"; do
  [ -f "$f" ] || continue
  case "$f" in
    *.json)
      if [ -n "$PY" ]; then
        if ! "$PY" -c "import json, sys; json.load(open(sys.argv[1], encoding='utf-8'))" "$f" 2>/dev/null; then
          echo "VIRHE: $f ei ole validi JSON-tiedosto" >&2
          EXIT=1
        fi
      else
        echo "VAROITUS: pythonia ei löydy, JSON-validointi ohitetaan tiedostolle $f" >&2
      fi
      ;;
  esac
done

exit $EXIT
