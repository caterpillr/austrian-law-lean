#!/usr/bin/env bash
# Quellen-Prüfung, ergänzt verify/Axioms.lean. Aus dem Repo-Wurzelverzeichnis ausführen.
# 1. Jede Datei unter AustrianLawLean/ wird in AustrianLawLean.lean importiert, damit `lake build`
#    sie übersetzt und verify/Axioms.lean sie prüft (die Datei erzeugt tools/module_erzeugen.py, siehe 15).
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
#
#   verify/check_sources.sh               # alles (so läuft es im Gate)
#   verify/check_sources.sh --ohne-tests  # ohne die Selbsttests der Werkzeuge (verify/test_*.py), nur die Prüfungen am Bestand;
#                                         # für verify/check_negative.sh, das dieselben Prüfungen viele Male aufruft
set -euo pipefail
tests=1
case "${1:-}" in
  "") ;;
  --ohne-tests) tests=0 ;;
  *) echo "unbekannte Option: $1" >&2; exit 2 ;;
esac
fail=0
selbsttest() { if [ "$tests" = 1 ]; then python3 "verify/$1" || fail=1; fi; }
python3 - <<'PY' || fail=1
import re
import sys
from pathlib import Path

sys.path.insert(0, "tools")
import stand_daten

root_imports = Path("AustrianLawLean.lean").read_text(encoding="utf-8")
importiert = set(re.findall(r"^(?:public )?import\s+(\S+)\s*$", root_imports, re.M))
stand_nors = set(re.findall(r'"((?:NOR|L[A-Z]{2})[0-9]{5,})"', stand_daten.text()))
nor_re = re.compile(r"(NOR|L[A-Z]{2})[0-9]{5,}")

gefunden_nors: set[str] = set()
bad = False
for f in sorted(Path("AustrianLawLean").rglob("*.lean")):
    mod = ".".join(f.with_suffix("").parts)
    if mod not in importiert:
        print(f"nicht in AustrianLawLean.lean importiert: {mod}")
        bad = True
    src = f.read_text(encoding="utf-8")
    if f.parent.name == "Gruppen" and f.name.endswith("Daten.lean"):
        continue   # erzeugte Instanzen einer Gruppe (tools/gruppen_formal.py): die Gruppe zählt im Stand, nicht jede Instanz
    for m in nor_re.finditer(src):
        gefunden_nors.add(m.group(0))

for nor in sorted(gefunden_nors):
    if nor not in stand_nors:
        print(f"zitierte Fassung {nor} fehlt in stand/")
        bad = True

if bad:
    raise SystemExit(1)
PY
if grep -rnE "debug\.|#exit|native_decide|implemented_by|@\[extern" AustrianLawLean AustrianLawLean.lean; then
  echo "verbotene Option oder verbotener Befehl (siehe oben)"
  fail=1
fi
# 3. (inkl. aller NOR…/L??…-Prüfungen oben in einem Durchgang gegen stand/ geprüft)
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
selbsttest test_kernlogik.py
# 8. Richtlinien-Gate (offline, konzepte/bmf-richtlinien.md Abschnitt 5c): prüft quellen/richtlinien/ (Pflichtfelder,
#    Abrufdatum nicht in der Zukunft, Alter >= 180 Tage als Warnung, status != geaendert/entfallen), Fundstellen
#    `<Kürzel> Rz <Nr>` in Lean-Dateien gegen das Register und den Ratchet verify/richtlinien_bestand.json.
python3 verify/richtlinien_gate.py || fail=1
# 9. Hash des Normtextes (Issue #912, offline): jede Norm in stand.json mit `hash` hat Format `sha256:<64 Hex>`, eine bekannte
#    `hash_art` (norm-text-v1) und ein `hash_stand`; Normen ohne Hash zählen getrennt gegen verify/hash_bestand.json
#    (Ratchet; Regeln im Docstring von verify/hash_gate.py). Ob der Hash zum heutigen RIS-Text passt, prüft von Hand `python3 tools/ris.py stand --hash-pruefen`
#    (Netz, nie im Gate).
python3 verify/hash_gate.py || fail=1
# Seite „Körperschaften und Gesellschaften“ (offline): site/koerperschaften.json (Felder, Eindeutigkeit, Dokumentnummern, https).
python3 verify/koerperschaften_gate.py || fail=1
selbsttest test_koerperschaften.py
# Seiten „Verträge mit anderen Ländern“ und „Rechtshilfe und Auslieferung“ (offline): jede RIS-Bezeichnung zugeordnet, Lean-Daten aktuell.
python3 tools/laendervertraege.py --pruefen || fail=1
selbsttest test_laendervertraege.py
# 10. Seiten „Gesetze“ (offline, Konzept abdeckung-grosse-gesetze.md): site/gesetze/*.json (Gliederung und Überschriften aus dem RIS,
#    tools/gesetze_gliederung.py) und die erzeugten Seiten gegen stand.json: Zahlen, jede Norm auf einer Seite, Seitengröße.
#    Dazu die Gruppen kleiner Gesetze (tools/gesetzesgruppen.py): Regel, höchstens eine Gruppe je Eintrag, Zahlen, Orte der Karte.
selbsttest test_argv_anlage.py
selbsttest test_vorpruefung.py
selbsttest test_gesetze.py
selbsttest test_gesetzesgruppen.py
# Zahlen der Seite Pflichtexemplare gegen die Tabelle im Modul.
selbsttest test_pflichtexemplare.py
# Tage der Seite Feiertage gegen die Module.
selbsttest test_feiertage.py
selbsttest test_uebersicht_altersgrenzen.py
selbsttest test_uebersicht_draussen.py
selbsttest test_uebersicht_aufbewahrung.py
selbsttest test_uebersicht_hunde.py
selbsttest test_uebersicht_jugendschutz.py
selbsttest test_uebersicht_meldepflichten.py
selbsttest test_uebersicht_fristen.py
selbsttest test_uebersicht_fischen.py
selbsttest test_uebersicht_jagen.py
selbsttest test_uebersicht_waffen.py
selbsttest test_uebersicht_formvorschriften.py
selbsttest test_uebersicht_nationalratswahl.py
selbsttest test_uebersicht_bestattung.py
selbsttest test_uebersicht_abgaben.py
selbsttest test_uebersicht_betraege.py
selbsttest test_uebersicht_beitraege.py
selbsttest test_uebersicht_wahlen.py
selbsttest test_uebersicht_schutzgebiete.py
selbsttest test_uebersicht_gerichte.py
#    Rechtsprechung als Tabelle in der API-Dokumentation und Detailseiten rechtsprechung/ (tools/rechtsprechung_seite.py): Parser, Ersetzung, Querverweise.
selbsttest test_rechtsprechung.py
# 11. Freiwillige Aufgaben und Hall of Fame (offline, kein GitHub-Zugriff).
selbsttest test_aufgaben.py
selbsttest test_beitraege.py
# 12. Zwischenspeicher (offline): Werkzeuge schreiben im git worktree in den `.ris-cache` des Haupt-Checkouts, damit geholte
#    RIS-Texte das Entfernen des Worktrees überleben (tools/zwischenspeicher.py). Dazu Offline-Tests für tools/zitate.py und tools/cellar.py.
selbsttest test_zwischenspeicher.py
selbsttest test_zitate.py
#    Verteilen einer Schleife über viele Dateien auf höchstens vier Prozesse (tools/parallel.py, genutzt von verify/zitate_gate.py).
selbsttest test_parallel.py
selbsttest test_zitate_gate.py
selbsttest test_saetze_cache.py
selbsttest test_grundrechte_karte.py
selbsttest test_cellar.py
# 13. Merge-Treiber für stand/*.json (offline, Wegwerf-Repo in /tmp): Dreiwegemerge je Eintrag und Datei, Konflikte, Byte-Gleichheit
#    (tools/merge_stand.py, eingerichtet mit tools/git_einrichten.sh).
selbsttest test_merge_stand.py
# 14. Rechtsstand je Gesetz (tools/stand_daten.py): jede Datei in stand/ im Format, jeder Eintrag in der Datei seines
#    Gesetzes, kein altes stand.json mehr. Werkzeuge lesen und schreiben den Stand nur über tools/stand_daten.py (laden,
#    speichern, text, laden_rev), nie stand.json direkt (Ausnahmen: Tests mit eigenen Dateien, die Webseite schreibt
#    eine Gesamtdatei zum Herunterladen).
python3 tools/stand_daten.py pruefen || fail=1
selbsttest test_stand_daten.py
if grep -nE '(ROOT|root|wurzel)\s*/\s*"stand\.json"|:stand\.json"|open\("stand\.json"' tools/*.py site/*.py verify/*.py verify/*.sh \
    | grep -vE '^(tools/stand_daten\.py|verify/test_[a-z_]+\.py|site/build\.py:.*ziel / "stand\.json"):'; then
  echo "stand.json direkt gelesen oder geschrieben (siehe oben): über tools/stand_daten.py gehen"
  fail=1
fi
# 15. Erzeugte Dateien (tools/module_erzeugen.py): AustrianLawLean.lean importiert alle Module (alphabetisch), site/module.md
#    ist die Tabelle aus den Zeilen „-- Modultabelle:“ der Module plus site/module-text.md; beide wie erzeugt.
python3 tools/module_erzeugen.py --pruefen || fail=1
selbsttest test_module_erzeugen.py
selbsttest test_codezeilen.py
selbsttest test_statistik.py
# 16. Prüfungsseiten-Formular-Gate (#903, AGENTS.md 3a): `formularText` jeder Prüfungsseite wird aus dem Lean-Wert erzeugt (Funktion mit Wert-Parameter,
#     Parameter im Rumpf verwendet, `#eval` mit Wert); parameterlose Altfälle gibt es nicht mehr (ALT_BESTAND ist leer, darf nicht wachsen; sonst Ausgang 1).
python3 verify/pruefungen_formular_gate.py || fail=1
selbsttest test_pruefungen_formular.py
# 17. Kleine Vorschriften formal (tools/gruppen_formal.py): die erzeugten Instanzen `AustrianLawLean/Gruppen/*Daten.lean` stimmen mit dem überein,
#     was der Erzeuger offline aus dem Zwischenspeicher erzeugt. Ohne Zwischenspeicher (z. B. in der CI) oder ohne die Texte der Gruppen darin
#     nur die Offline-Tests.
selbsttest test_gruppen_formal.py
# Zählung der Umfangskarte: Instanzen formal erfasster Gruppen zählen als im Modell (tools/gruppen_erfasst.py, tools/umfang_karte.py), nie doppelt.
selbsttest test_umfang_karte.py
# Kataloge und Vordrucke (site/katalog.json) und die beiden Anteile (tools/katalog.py).
selbsttest test_katalog.py
selbsttest test_lehrplaene.py
if [ -d .ris-cache ] || [ -d "$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null)/../.ris-cache" ]; then
  # Exit 2: dem Zwischenspeicher fehlen Texte der Gruppen (lokal oft unvollständig) – dann wie ohne Zwischenspeicher übersprungen
  rc=0; python3 tools/gruppen_formal.py --pruefen > /dev/null 2>&1 || rc=$?  # set -e: Exit-Code abfangen, nicht abbrechen
  if [ "$rc" = 2 ]; then
    echo "gruppen_formal --pruefen übersprungen (Zwischenspeicher ohne die Texte der Gruppen; python3 tools/gruppen_formal.py --holen)"
  elif [ "$rc" != 0 ]; then
    python3 tools/gruppen_formal.py --pruefen || true; fail=1
  fi
else
  echo "gruppen_formal --pruefen übersprungen (kein Zwischenspeicher)"
fi
# 18. Diagramm „Verweise“ der Seite Zivilprozess (tools/zpo_verweise.py): `AustrianLawLean/ZPO/DiagrammVerweiseDaten.lean` stimmt mit dem überein, was der Erzeuger
#     aus den Modultabellen der ZPO-Module und den Textverweisen der ZPO (Zwischenspeicher) erzeugt. Ohne Zwischenspeicher (Ausgang 2) nur die Offline-Tests.
selbsttest test_zpo_verweise.py
rc=0; python3 tools/zpo_verweise.py --pruefen > /dev/null 2>&1 || rc=$?  # set -e: Exit-Code abfangen, nicht abbrechen
if [ "$rc" = 2 ]; then
  echo "zpo_verweise --pruefen übersprungen (kein Zwischenspeicher mit der Gesamtfassung der ZPO)"
elif [ "$rc" != 0 ]; then
  python3 tools/zpo_verweise.py --pruefen || true; fail=1
fi
# 19. Dasselbe für die Seite Strafprozess (tools/stpo_verweise.py, `AustrianLawLean/StPO/DiagrammVerweiseDaten.lean`).
selbsttest test_stpo_verweise.py
rc=0; python3 tools/stpo_verweise.py --pruefen > /dev/null 2>&1 || rc=$?
if [ "$rc" = 2 ]; then
  echo "stpo_verweise --pruefen übersprungen (kein Zwischenspeicher mit der Gesamtfassung der StPO)"
elif [ "$rc" != 0 ]; then
  python3 tools/stpo_verweise.py --pruefen || true; fail=1
fi
if [ "$fail" = 0 ]; then
  if [ "$tests" = 1 ]; then echo "OK: Quellen"; else echo "OK: Quellen (ohne Selbsttests)"; fi
fi
exit "$fail"
