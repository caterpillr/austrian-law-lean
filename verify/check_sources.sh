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
# 3. Jede zitierte RIS-Fassung (Dokumentnummer NOR… im Bundesrecht, LWI…, LNO… usw. im Landesrecht)
#    steht in stand.json, damit `tools/ris.py stand` Änderungen an ihr bemerkt.
for nor in $(grep -rhoE "(NOR|L[A-Z]{2})[0-9]{5,}" AustrianLawLean | sort -u); do
  if ! grep -q "\"$nor\"" stand.json; then
    echo "zitierte Fassung $nor fehlt in stand.json"
    fail=1
  fi
done
# 4. Literatur ist Gegenstand der Untersuchung, nie Beleg (AGENTS.md Abschnitt 4 Punkt 9): Nur Dateien unter
#    AustrianLawLean/Literatur/ und die Sammeldatei AustrianLawLean.lean dürfen Literatur-Module importieren.
if grep -rlE "^(public )?import AustrianLawLean\.Literatur\." AustrianLawLean | grep -v "^AustrianLawLean/Literatur/"; then
  echo "Literatur-Modul außerhalb von AustrianLawLean/Literatur/ importiert (siehe oben)"
  fail=1
fi
[ "$fail" = 0 ] && echo "OK: Quellen"
exit "$fail"
