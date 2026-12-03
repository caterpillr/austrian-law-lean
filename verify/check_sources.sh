#!/usr/bin/env bash
# Quellen-Prüfung, ergänzt verify/Axioms.lean. Aus dem Repo-Wurzelverzeichnis ausführen.
# 1. Jede Datei unter AustrianLawLean/ wird in AustrianLawLean.lean importiert, damit `lake build`
#    sie übersetzt und verify/Axioms.lean sie prüft.
# 2. Keine Optionen oder Befehle, die einen Beweis am Kernel vorbeischleusen oder Teile einer Datei
#    verstecken. (Übernommen aus math-convex-analysis.)
set -euo pipefail
fail=0
while IFS= read -r f; do
  m="$(printf "%s" "${f%.lean}" | tr / .)"
  if ! grep -Eq "^(public )?import ${m//./\\.}\$" AustrianLawLean.lean; then
    echo "nicht in AustrianLawLean.lean importiert: $m"
    fail=1
  fi
done < <(find AustrianLawLean -name "*.lean" | sort)
if grep -rnE "debug\.|#exit|native_decide|implemented_by|@\[extern" AustrianLawLean AustrianLawLean.lean; then
  echo "verbotene Option oder verbotener Befehl (siehe oben)"
  fail=1
fi
[ "$fail" = 0 ] && echo "OK: Quellen"
exit "$fail"
