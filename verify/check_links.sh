#!/bin/bash
# Prüft, dass jeder Name einer Lean-Deklaration im Text der Webseite (site/*.md, Kommentare der
# Lean-Dateien) in der API existiert: erzeugt den Index aller Konstanten aus den gebauten .olean-Dateien
# (verify/ApiIndex.lean) und baut die Seite mit `--api-index`; der Bau bricht ab, wenn ein Name
# nicht (mehr) aufgelöst wird oder mehrdeutig ist. Voraussetzung: `lake build AustrianLawLean` ist durch.
# Ausnahmen (Namen, die keine Deklarationen sind): site/code-ohne-api.txt.
set -euo pipefail
cd "$(dirname "$0")/.."
PY=python3
if ! python3 -c "import markdown, pygments" 2>/dev/null; then
  PY="uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python"
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lake env lean --run verify/ApiIndex.lean > "$tmp/api-index.tsv"
# Die Seiten unter „Ausprobieren“ werden mit den Schnappschüssen als Ausgabe gebaut (ohne Lean-Lauf; dass die Schnappschüsse
# stimmen, prüft verify/check_snapshots.sh); so prüft der Bau auch, dass die Ausgaben so gegliedert sind, wie die Liste es erwartet.
$PY site/build.py --check-only --api-index "$tmp/api-index.tsv" --ausprobieren verify/snapshots/pruefungen > /dev/null
echo "OK: alle Verweise auf die API sind auflösbar ($(grep -c . "$tmp/api-index.tsv") Einträge im Index)"
