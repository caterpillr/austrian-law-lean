#!/bin/bash
# Bau der Webseite mit Astro samt Typprüfung und Tests (konzepte/astro-umstieg.md): baut Daten und Seite wie
# verify/check_links.sh (verify/bau_webseite.sh: web/.daten, web/dist), dann `astro check` (Typen, Schema der Daten) und den
# Tests: Rechner der Startseite gegen Lean (verify/RechnerWerte.lean, web/test/rechner.test.ts), Regeln der Suche (web/test/suche.test.ts).
# Links und Seitengröße prüfen danach `verify/check_links.sh web/dist` und `verify/check_seitengroesse.sh web/dist` (so in lean.yml).
# Voraussetzung: `lake build AustrianLawLean` ist durch, Node 24 und pnpm (Corepack) sind da.
#
#   verify/check_astro.sh
set -euo pipefail
cd "$(dirname "$0")/.."
export ASTRO_TELEMETRY_DISABLED=1
export NODE_DISABLE_COMPILE_CACHE=1  # Node räumt den Cache nie auf (rund 200 MB je Bau), der Gewinn sind wenige Sekunden
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lake env lean --run verify/RechnerWerte.lean > "$tmp/rechner-werte.json"
verify/bau_webseite.sh
(cd web && pnpm --silent pruefen && RECHNER_WERTE="$tmp/rechner-werte.json" pnpm --silent test > "$tmp/test.log") \
  || { tail -40 "$tmp/test.log" 2>/dev/null; exit 1; }
echo "OK: Bau mit Astro, Typprüfung und Tests (Rechner, Suche)"
