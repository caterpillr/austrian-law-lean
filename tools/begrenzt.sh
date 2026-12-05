#!/bin/bash
# Führt einen Befehl (meist lake oder lean) mit Speichergrenze aus, damit ein entgleister Beweis
# (großes `decide`, `omega` mit vielen Divisionen) nicht die ganze Maschine in den Swap treibt.
#
#   tools/begrenzt.sh lake build AustrianLawLean --wfail
#   tools/begrenzt.sh lake env lean -M 2048 paket/tmp-xy/Test.lean
#
# Grenze für den ganzen Befehl samt Kindprozessen: BEGRENZT_MAX (Standard 8G), kein Swap.
# Zusätzlich setzt lakefile.toml für jede Datei `-M` (Lean bricht dann mit „excessive memory
# consumption“ ab statt weiterzurechnen). Ohne systemd läuft der Befehl mit `ulimit -v`.
set -u
MAX="${BEGRENZT_MAX:-8G}"
if command -v systemd-run >/dev/null && systemd-run --user --scope -q true 2>/dev/null; then
  exec systemd-run --user --scope -q -p MemoryMax="$MAX" -p MemorySwapMax=0 "$@"
else
  KB=$(numfmt --from=iec "$MAX"); ulimit -v $((KB / 1024)); exec "$@"
fi
