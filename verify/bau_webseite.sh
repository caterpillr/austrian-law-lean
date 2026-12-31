#!/bin/bash
# Baut die Webseite lokal wie in docs.yml, nur ohne API-Dokumentation und Deklarationskarte: den Index der API
# (verify/ApiIndex.lean), die Daten mit site/build.py (Namen in Code-Schrift gegen die API aufgelöst, Seiten unter
# „Ausprobieren“ mit den Schnappschüssen aus verify/snapshots/pruefungen als Ausgabe) nach web/.daten und daraus mit Astro die
# Seite nach web/dist. Den Index legt es zusätzlich als web/.daten/api-index.tsv ab (für verify/check_links.py).
# Voraussetzung: `lake build AustrianLawLean` ist durch, Node 24 und pnpm (Corepack: `corepack enable`) sind da.
# Genutzt von verify/check_links.sh, verify/check_seitengroesse.sh und verify/check_astro.sh; nicht zweimal gleichzeitig
# im selben Verzeichnis aufrufen (beide schreiben web/.daten und web/dist).
#
#   verify/bau_webseite.sh          # danach liegt die Seite in web/dist (ansehen: cd web && pnpm vorschau)
set -euo pipefail
cd "$(dirname "$0")/.."
PY=python3
if ! python3 -c "import markdown, pygments" 2>/dev/null; then
  PY="uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python"
fi
if ! command -v pnpm >/dev/null; then
  echo "FEHLER: pnpm fehlt; der Bau der Webseite braucht Node 24 und pnpm (corepack enable)" >&2
  exit 2
fi
export ASTRO_TELEMETRY_DISABLED=1
export NODE_DISABLE_COMPILE_CACHE=1  # Node räumt den Cache nie auf (rund 200 MB je Bau), der Gewinn sind wenige Sekunden
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lake env lean --run verify/ApiIndex.lean > "$tmp/api-index.tsv"
$PY site/build.py --daten web/.daten --api-index "$tmp/api-index.tsv" --ausprobieren verify/snapshots/pruefungen > /dev/null
cp "$tmp/api-index.tsv" web/.daten/api-index.tsv
(cd web && pnpm install --frozen-lockfile --silent && pnpm --silent bau > "$tmp/astro.log" 2>&1) \
  || { tail -40 "$tmp/astro.log" 2>/dev/null; echo "FEHLER: Bau mit Astro gescheitert" >&2; exit 1; }
echo "Webseite gebaut: web/dist ($(find web/dist -name '*.html' | wc -l) HTML-Dateien)"
