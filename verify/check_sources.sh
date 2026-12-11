#!/usr/bin/env bash
# Quellen-Prüfung, ergänzt verify/Axioms.lean. Aus dem Repo-Wurzelverzeichnis ausführen.
# 1. Jede Datei unter AustrianLawLean/ wird in AustrianLawLean.lean importiert, damit `lake build`
#    sie übersetzt und verify/Axioms.lean sie prüft.
# 2. Keine Optionen oder Befehle, die einen Beweis am Kernel vorbeischleusen oder Teile einer Datei
#    verstecken. (Übernommen aus math-convex-analysis.)
# 3. Kernlogik, hart (AGENTS.md 3.2, Issue #744): Keine stille Wertung als Voreinstellung. In `structure`-Feldern und
#    Funktionsparametern sind `: Wertung := .ja`, `: Wertung := .nein` und `: Wertung := true/false` ein Fehler;
#    erlaubt ist nur `.offen` (und eine konstante `def x : Wertung := .nein` ohne Parameter).
# 4. Kernlogik, Ratchet (AGENTS.md 3.2, Audit reviews/2026-12-11-kernlogik-audit.md): Stille `Bool := true/false`-Defaults in
#    `structure`-Feldern dürfen nur sinken. Der Bestand je Datei steht in verify/bool_defaults.json; mehr Treffer in einer
#    Datei oder ein Treffer in einer ungelisteten (neuen) Datei ist ein Fehler. Sinkt ein Zähler, meldet das Gate
#    „Bestand kann gesenkt werden“ (kein Fehler); dann `python3 verify/kernlogik.py --aktualisieren` und die Liste mitcommitten.
#    Dazu eine Warnung (kein Fehler) für `def … : Bool`, die eine Wertung mit `.ja`/`.nein` vergleichen, ohne
#    `Festgestellt`/`Feststehend`/`Entschieden` im Namen. Gezählt wird in verify/kernlogik.py (Kommentare vorher entfernt).
set -euo pipefail
fail=0
python3 - <<'PY' || fail=1
import re
from pathlib import Path

root_imports = Path("AustrianLawLean.lean").read_text(encoding="utf-8")
importiert = set(re.findall(r"^(?:public )?import\s+(\S+)\s*$", root_imports, re.M))
stand_nors = set(re.findall(r'"((?:NOR|L[A-Z]{2})[0-9]{5,})"', Path("stand.json").read_text(encoding="utf-8")))
nor_re = re.compile(r"(NOR|L[A-Z]{2})[0-9]{5,}")

gefunden_nors: set[str] = set()
bad = False
for f in sorted(Path("AustrianLawLean").rglob("*.lean")):
    mod = ".".join(f.with_suffix("").parts)
    if mod not in importiert:
        print(f"nicht in AustrianLawLean.lean importiert: {mod}")
        bad = True
    src = f.read_text(encoding="utf-8")
    for m in nor_re.finditer(src):
        gefunden_nors.add(m.group(0))

for nor in sorted(gefunden_nors):
    if nor not in stand_nors:
        print(f"zitierte Fassung {nor} fehlt in stand.json")
        bad = True

if bad:
    raise SystemExit(1)
PY
if grep -rnE "debug\.|#exit|native_decide|implemented_by|@\[extern" AustrianLawLean AustrianLawLean.lean; then
  echo "verbotene Option oder verbotener Befehl (siehe oben)"
  fail=1
fi
# 3. (inkl. aller NOR…/L??…-Prüfungen oben in einem Durchgang gegen stand.json geprüft)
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
# 6. Steuern-Übersicht (PLAN AP 112 und 113, site/steuern.json): Jede Zeile hat die neun Felder (dazu `land`, `volksmund`,
#    `volksmund_quelle`, siehe unten), einen eindeutigen Namen, eine
#    Gruppe aus der festen Liste `STEUER_GRUPPEN` in site/build.py, eine `quelle` und mindestens eine `grundlage`
#    mit `kurz`, `norm` und https-`url`. Jede genannte Moduldatei besteht und ist in AustrianLawLean.lean importiert;
#    ein `satzname` (nur mit Modul) kommt als `theorem`, `def`, `abbrev` oder `lemma` in einer der genannten Dateien vor.
python3 - <<'PY' || fail=1
import ast, json, re, sys
from pathlib import Path

felder = {"name", "gruppe", "erhebung", "grundlage", "satz", "module", "satzname", "anmerkung", "quelle"}
optional = {"land", "volksmund", "volksmund_quelle"}
listen = {}
for knoten in ast.parse(Path("site/build.py").read_text(encoding="utf-8")).body:
    if isinstance(knoten, ast.Assign):
        for ziel in knoten.targets:
            if getattr(ziel, "id", "") in ("STEUER_GRUPPEN", "STEUER_LAND_GRUPPEN", "STEUER_LAENDER"):
                listen[ziel.id] = ast.literal_eval(knoten.value)
for pflicht in ("STEUER_GRUPPEN", "STEUER_LAND_GRUPPEN", "STEUER_LAENDER"):
    if not listen.get(pflicht):
        sys.exit(f"site/build.py: {pflicht} fehlt")
gruppen, land_gruppen, laender = listen["STEUER_GRUPPEN"], listen["STEUER_LAND_GRUPPEN"], listen["STEUER_LAENDER"]
importiert = set(re.findall(r"^(?:public )?import (AustrianLawLean\.\S+)$",
                            Path("AustrianLawLean.lean").read_text(encoding="utf-8"), re.M))
fehler, namen = [], set()
zeilen = json.loads(Path("site/steuern.json").read_text(encoding="utf-8"))
if not isinstance(zeilen, list) or not zeilen:
    sys.exit("site/steuern.json: keine Liste von Zeilen")
for i, z in enumerate(zeilen):
    wo = f"site/steuern.json Zeile {i + 1} ({z.get('name') if isinstance(z, dict) else '?'})"
    if not isinstance(z, dict) or not felder <= set(z) or not set(z) <= felder | optional:
        fehler.append(f"{wo}: Felder sind nicht die neun Pflichtfelder {sorted(felder)} plus höchstens {sorted(optional)}")
        continue
    # Land: Pflicht bei Landes- und Gemeindeabgaben, sonst nicht erlaubt; jede Landes- oder Gemeindeabgabe eines Landes
    # braucht einen RIS-Link auf Landesrecht oder Gemeinderecht (Bundesgesetze: `land` ist "Bundesweit").
    if z["gruppe"] in land_gruppen:
        if z.get("land") not in laender:
            fehler.append(f"{wo}: land fehlt oder steht nicht in STEUER_LAENDER")
        elif z["land"] != "Bundesweit" and not any(
                isinstance(e, dict) and re.match(r"https://www\.ris\.bka\.gv\.at/Dokumente/(Landesnormen|Gemeinderecht)/",
                                                 str(e.get("url", ""))) for e in z["grundlage"] if isinstance(z["grundlage"], list)):
            fehler.append(f"{wo}: Landes- oder Gemeindeabgabe ohne RIS-Link auf Landesnormen oder Gemeinderecht")
    elif "land" in z:
        fehler.append(f"{wo}: land ist nur bei Landes- und Gemeindeabgaben erlaubt")
    # Volksmund-Namen nur mit Beleg (Fundstelle mit Link und Jahr) und umgekehrt
    if ("volksmund" in z) != ("volksmund_quelle" in z):
        fehler.append(f"{wo}: volksmund und volksmund_quelle gehören zusammen")
    elif "volksmund" in z:
        for k in ("volksmund", "volksmund_quelle"):
            if not isinstance(z[k], list) or not z[k] or not all(isinstance(t, str) and t.strip() for t in z[k]):
                fehler.append(f"{wo}: {k} ist keine nichtleere Liste von Texten")
        if isinstance(z["volksmund_quelle"], list) and not all(
                isinstance(t, str) and "https://" in t and re.search(r"(19|20)\d\d", t) for t in z["volksmund_quelle"]):
            fehler.append(f"{wo}: jede volksmund_quelle braucht Link (https://) und Datum")
    if not isinstance(z["name"], str) or not z["name"].strip() or z["name"] in namen:
        fehler.append(f"{wo}: Name leer oder doppelt")
    namen.add(z["name"])
    if z["gruppe"] not in gruppen:
        fehler.append(f"{wo}: Gruppe '{z['gruppe']}' nicht in der festen Liste")
    if not isinstance(z["quelle"], str) or not z["quelle"].strip():
        fehler.append(f"{wo}: quelle fehlt")
    g = z["grundlage"]
    if not isinstance(g, list) or not g:
        fehler.append(f"{wo}: grundlage fehlt")
        g = []
    for e in g:
        if (not isinstance(e, dict) or not all(isinstance(e.get(k), str) and e[k].strip() for k in ("kurz", "norm", "url"))
                or not e["url"].startswith("https://")):
            fehler.append(f"{wo}: grundlage braucht kurz, norm und eine https-url")
    for k in ("erhebung", "satz", "satzname"):
        if z[k] is not None and not (isinstance(z[k], str) and z[k].strip()):
            fehler.append(f"{wo}: {k} ist weder null noch Text")
    if not isinstance(z["anmerkung"], str):
        fehler.append(f"{wo}: anmerkung ist kein Text")
    texte = []
    if not isinstance(z["module"], list):
        fehler.append(f"{wo}: module ist keine Liste")
        continue
    for m in z["module"]:
        d = Path(m) if isinstance(m, str) else None
        if d is None or d.suffix != ".lean" or d.parts[:1] != ("AustrianLawLean",) or not d.is_file():
            fehler.append(f"{wo}: Modul {m} gibt es nicht")
            continue
        if ".".join(d.with_suffix("").parts) not in importiert:
            fehler.append(f"{wo}: Modul {m} ist nicht in AustrianLawLean.lean importiert")
        texte.append(d.read_text(encoding="utf-8"))
    if z["satzname"]:
        muster = re.compile(r"^\s*(?:(?:private|protected|noncomputable)\s+)*(?:theorem|def|abbrev|lemma)\s+(?:[A-Za-z0-9_.]+\.)?"
                            + re.escape(z["satzname"]) + r"(?![A-Za-z0-9_'])", re.M)
        if not any(muster.search(t) for t in texte):
            fehler.append(f"{wo}: satzname '{z['satzname']}' kommt in den genannten Modulen nicht als theorem/def vor")
for f in fehler:
    print(f)
sys.exit(1 if fehler else 0)
PY
# 7. Kernlogik-Gate (Regeln 3 und 4 im Kopf dieser Datei): verify/kernlogik.py, gleiche Fehlerausgabe und Exit-Konvention
python3 verify/kernlogik.py || fail=1
[ "$fail" = 0 ] && echo "OK: Quellen"
exit "$fail"
