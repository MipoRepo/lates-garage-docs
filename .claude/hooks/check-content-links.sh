#!/usr/bin/env bash
# .claude/hooks/check-content-links.sh
# Tarkistaa sisäiset linkit juurikansion HTML-dokumenteissa.
#
# Käyttö:
#   bash .claude/hooks/check-content-links.sh
#
# Skripti palauttaa lopetuskoodin 2, jos jokin suhteellinen paikallinen linkki
# osoittaa puuttuvaan tiedostoon.

set -u

EXIT=0

for f in *.html; do
  [ -f "$f" ] || continue
  while IFS= read -r target; do
    [ -n "$target" ] || continue

    # Hylkää absoluuttiset URL:it, sähköpostilinkit, ankkurit ja skriptit
    case "$target" in
      http://*|https://*|mailto:*) continue ;;
      \#*|javascript:*) continue ;;
    esac

    # Poista kyselymerkkiosa ja ankkuri
    target="${target%%\?*}"
    target="${target%%\#*}"

    if [ ! -e "$target" ]; then
      echo "HUOM: $f viittaa puuttuvaan tiedostoon: $target" >&2
      EXIT=2
    fi
  done < <(grep -oE '(href|src)="[^"]+"' "$f" 2>/dev/null | cut -d'"' -f2)
done

exit $EXIT
