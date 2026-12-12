#!/bin/bash
# Schnappschuss-Test („Doctests“) der Prüfungsseiten: erzeugt die Ausgaben aller Seiten aus site/pruefungen.json neu
# (tools/pruefungen_ausgaben.sh: `lake env lean <Datei>`) und vergleicht sie mit den eingecheckten Schnappschüssen unter
# verify/snapshots/pruefungen/. Weicht eine Ausgabe ab, bricht das Skript mit einem Unterschied ab, damit sich der Wortlaut der
# Berichte (und damit der Webseite) nie unbemerkt ändert.
#
#   verify/check_snapshots.sh                      # alle vergleichen
#   verify/check_snapshots.sh mietvertrag          # nur eine Seite
#   verify/check_snapshots.sh --aktualisieren      # Schnappschüsse bewusst erneuern (danach Unterschied ansehen und committen)
#
# Voraussetzung: `lake build AustrianLawLean` ist durch. Die Ausgaben sind deterministisch (kein Datum, keine absoluten Pfade).
set -euo pipefail
shopt -s nullglob
cd "$(dirname "$0")/.."
snap=verify/snapshots/pruefungen
aktualisieren=0
namen=()
for a in "$@"; do
  case "$a" in
    --aktualisieren) aktualisieren=1 ;;
    -*) echo "Aufruf: $0 [--aktualisieren] [name ...]" >&2; exit 2 ;;
    *) namen+=("$a") ;;
  esac
done
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
tools/pruefungen_ausgaben.sh "$tmp" "${namen[@]}"
mkdir -p "$snap"
abweichend=()
for neu in "$tmp"/*.txt; do
  datei=$(basename "$neu")
  if [ ! -f "$snap/$datei" ]; then
    abweichend+=("$datei")
    echo "FEHLT: Schnappschuss $snap/$datei (neue Seite?)" >&2
    [ "$aktualisieren" = 1 ] && cp "$neu" "$snap/$datei"
  elif ! diff -u --label "erwartet: $snap/$datei" --label "erzeugt: $datei" "$snap/$datei" "$neu" >&2; then
    abweichend+=("$datei")
    [ "$aktualisieren" = 1 ] && cp "$neu" "$snap/$datei"
  fi
done
if [ ${#namen[@]} -eq 0 ]; then  # Schnappschüsse ohne Seite in der Liste
  for alt in "$snap"/*.txt; do
    [ -f "$tmp/$(basename "$alt")" ] && continue
    abweichend+=("$(basename "$alt")")
    echo "VERWAIST: $alt gehört zu keiner Seite in site/pruefungen.json" >&2
    [ "$aktualisieren" = 1 ] && rm "$alt"
  done
fi
if [ ${#abweichend[@]} -eq 0 ]; then
  echo "OK: Ausgaben aller Prüfungsseiten stimmen mit den Schnappschüssen überein"
elif [ "$aktualisieren" = 1 ]; then
  echo "Schnappschüsse erneuert: ${abweichend[*]}. Unterschied mit „git diff $snap“ ansehen und mitcommitten." >&2
else
  echo "FEHLER: ${#abweichend[@]} Schnappschuss/Schnappschüsse weichen ab: ${abweichend[*]}" >&2
  echo "Ist die Änderung gewollt (neue Fassung, geänderter Bericht), so erneuern: verify/check_snapshots.sh --aktualisieren" >&2
  echo "und den neuen Schnappschuss mitcommitten; sonst den Code korrigieren." >&2
  exit 1
fi
