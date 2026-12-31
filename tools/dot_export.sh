#!/bin/bash
# AP 200: schreibt die DOT-Dateien der Beispiele nach site/dot/ und rendert sie mit Graphviz zu SVG.
#
#   tools/dot_export.sh            schreibt site/dot/*.dot und site/dot/*.svg
#   tools/dot_export.sh --pruefen  schreibt in ein temporäres Verzeichnis und vergleicht die DOT-Dateien mit site/dot/
#                                  (kein Graphviz nötig; Fehlerstatus, wenn eine eingecheckte Datei veraltet ist)
#
# Voraussetzung: `lake build` der Module aus tools/DotExport.lean; zum Rendern `dot` (Graphviz).
# Die SVG-Dateien werden eingecheckt (die CI hat kein Graphviz), wie site/umfang.svg.
set -eu
cd "$(dirname "$0")/.."
source ~/scratch/lean/env.sh 2>/dev/null || true
if [ "${1:-}" = "--pruefen" ]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  tools/begrenzt.sh lake env lean --run tools/DotExport.lean "$tmp" > /dev/null
  status=0
  for f in "$tmp"/*.dot; do
    n=$(basename "$f")
    if ! diff -q "$f" "site/dot/$n" > /dev/null 2>&1; then echo "VERALTET: site/dot/$n"; status=1; fi
  done
  for f in site/dot/*.dot; do
    [ -f "${f%.dot}.svg" ] || { echo "FEHLT: ${f%.dot}.svg"; status=1; }
    [ -f "$tmp/$(basename "$f")" ] || { echo "ÜBERZÄHLIG: $f"; status=1; }
  done
  [ "$status" = 0 ] && echo "OK: site/dot/*.dot stimmen mit der Ausgabe von Lean überein"
  exit "$status"
fi
OUT="${1:-site/dot}"
tools/begrenzt.sh lake env lean --run tools/DotExport.lean "$OUT"
for f in "$OUT"/*.dot; do
  # Alle Bilder laufen von oben nach unten, nur die Länderkästen und der Länderbaum zum Hund von links nach rechts.
  case "$f" in
    */pflichtexemplare-stellen.dot|*/hund-land.dot) dot -Tsvg "$f" -o "${f%.dot}.svg" ;;
    # Grunderwerb: alle Bilder schmaler als 800 pt. Die Endkästen zeichnet tools/dot_schmal.py je Frage.
    */grund-*-was.dot|*/grund-ooe-miete.dot) dot -Grankdir=LR -Gnodesep=0.1 -Granksep=0.2 -Nfontsize=10 -Tsvg "$f" -o "${f%.dot}.svg" ;;
    */grund-stmk-lf.dot) sed 's/\("lffam" -> "eigentum" \[label="ja"\)/\1, weight=0/;s/\(-> "offen" \[label="weiß nicht"\)/\1, weight=0/' "$f" | dot -Gnodesep=0.05 -Nfontsize=10 -Tsvg -o "${f%.dot}.svg" ;;
    */grund-*.dot) python3 tools/dot_schmal.py < "$f" | dot -Gnodesep=0.1 -Tsvg -o "${f%.dot}.svg" ;;
    */immoest-haus.dot) dot -Grankdir=TB -Gnodesep=0.1 -Tsvg "$f" -o "${f%.dot}.svg" ;;   # sonst breiter als 800 pt
    *) dot -Grankdir=TB -Tsvg "$f" -o "${f%.dot}.svg" ;;
  esac
  echo "${f%.dot}.svg"
done
