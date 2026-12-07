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
# 5. Praxisfälle (AGENTS.md Abschnitt 4 Punkt 12, PLAN AP 111): Jede Datei unter AustrianLawLean/Praxisfaelle/ hat
#    den Kopf `# Praxisfall <Nr>: …` mit fortlaufender, eindeutiger Nummer, nennt Geschäftszahl und Datum, ECLI
#    (bei Kundmachungen die BGBl-Nummer statt der ECLI) und eine RIS-Dokumentnummer, und hat die sechs Abschnitte.
#    Kein anderes Modul importiert einen Praxisfall (sie sind Tests, nie Beleg).
nummern=""
for f in $(find AustrianLawLean/Praxisfaelle -name "*.lean" 2>/dev/null | sort); do
  nr="$(sed -n 's/^# Praxisfall \([0-9][0-9]*\): .*/\1/p' "$f" | head -n1)"
  if [ -z "$nr" ]; then echo "$f: Kopf '# Praxisfall <Nr>: …' fehlt"; fail=1; else nummern="$nummern $nr"; fi
  grep -Eq '^\* \*\*Gericht, Geschäftszahl, Datum:\*\* .*[0-9]' "$f" || { echo "$f: Zeile 'Gericht, Geschäftszahl, Datum' fehlt"; fail=1; }
  grep -Eq '^\* \*\*(ECLI|Kundmachung):\*\* .*(ECLI:AT:|BGBl)' "$f" || { echo "$f: ECLI (oder BGBl-Kundmachung) fehlt"; fail=1; }
  grep -Eq '^\* \*\*RIS-Dokumentnummer:\*\* *(JJT|JWT|JFT|JJR|JWR|JFR|BGBL|NOR)' "$f" || { echo "$f: RIS-Dokumentnummer fehlt"; fail=1; }
  for a in "Entscheidung" "Sachverhalt" "Wertungen des Gerichts" "Ergebnis" "Verwendete Module" "Nicht nachgerechnet"; do
    grep -q "^## $a" "$f" || { echo "$f: Abschnitt '## $a' fehlt"; fail=1; }
  done
done
if [ -n "$nummern" ]; then
  anzahl="$(printf "%s\n" $nummern | wc -l)"
  erwartet="$(seq 1 "$anzahl" | tr '\n' ' ')"
  gefunden="$(printf "%s\n" $nummern | sort -n | tr '\n' ' ')"
  if [ "$erwartet" != "$gefunden" ]; then
    echo "Praxisfall-Nummern nicht fortlaufend von 1 an: $gefunden"
    fail=1
  fi
fi
if grep -rlE "^(public )?import AustrianLawLean\.Praxisfaelle\." AustrianLawLean | grep -v "^AustrianLawLean/Praxisfaelle/"; then
  echo "Praxisfall außerhalb von AustrianLawLean/Praxisfaelle/ importiert (siehe oben)"
  fail=1
fi
[ "$fail" = 0 ] && echo "OK: Quellen"
exit "$fail"
