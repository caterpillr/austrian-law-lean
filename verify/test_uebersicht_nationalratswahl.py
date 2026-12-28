#!/usr/bin/env python3
"""Die Seiten zur Nationalratswahl (`site/nationalratswahl*.md`, `site/mandatsrechner.md`) gegen die Module unter `AustrianLawLean/NRWO/`.

Unterstützungserklärungen, Beitrag, Stichtag, Schwellen der Vorzugsstimmen und Altersgrenzen werden aus den Modulen gelesen;
jede RIS-Adresse muss im Rechtsstand stehen und zum Paragrafen des Linktexts passen; der übrige Text ist als Prüfsumme festgehalten."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITEN = ("nationalratswahl", "nationalratswahl-kandidieren", "mandatsrechner", "nationalratswahl-auszaehlung")
SEITE = "\n".join((ROOT / f"site/{s}.md").read_text(encoding="utf-8") for s in SEITEN)
LEAN = lambda p: (ROOT / "AustrianLawLean" / f"{p}.lean").read_text(encoding="utf-8")
VORSCHLAG = LEAN("NRWO/Wahlvorschlag")
fehler: list[str] = []
BUND = {"burgenland": "Burgenland", "kaernten": "Kärnten", "niederoesterreich": "Niederösterreich",
        "oberoesterreich": "Oberösterreich", "salzburg": "Salzburg", "steiermark": "Steiermark", "tirol": "Tirol",
        "vorarlberg": "Vorarlberg", "wien": "Wien"}

# Unterstützungserklärungen je Land
block = VORSCHLAG[VORSCHLAG.index("def erforderlich :"):]
block = block[:block.index("\n\n")]
modul = {}
for laender, zahl in re.findall(r"\| ([.\w |]+?) => (\d+)", block):
    for l in re.findall(r"\.(\w+)", laender):
        modul[BUND[l]] = int(zahl)
seite = {}
for namen, zahl in re.findall(r"^\| ([^|]+?) \| je (\d+) \|$", SEITE, re.M):
    for n in namen.split(", "):
        seite[n] = int(zahl)
if len(modul) != 9 or seite != modul:
    fehler.append(f"Unterstützungserklärungen: Seite {seite}, Modul {modul}")
if "3 ≤ abgeordnete" not in VORSCHLAG or "**drei Abgeordneten**" not in SEITE:
    fehler.append("drei Abgeordnete: Modul und Seite passen nicht zusammen")

# Beitrag
cent = int(re.search(r"def kostenbeitragCent : Nat := (\d+)", VORSCHLAG)[1])
if f"**{cent // 100} Euro**" not in SEITE:
    fehler.append(f"Beitrag: {cent // 100} Euro fehlt")

# Vorzugsstimmen: die Schwellen aus dem Modul
VZ = LEAN("NRWO/Vorzugsstimmen")
prozent = {e: int(p) for e, p in [("region", re.search(r"\.region => decide \((\d+) \* partei", VZ)[1]),
                                  ("land", re.search(r"decide \((\d+) \* partei ≤ 100 \* vorzug\)\n\s*\| \.bund", VZ)[1]),
                                  ("bund", re.search(r"\.bund => decide \((\d+) \* partei", VZ)[1])]}
soll = [f"| Regionalwahlkreis | {prozent['region']} % der Stimmen der Partei dort |",
        f"| Land | {prozent['land']} % der Stimmen der Partei im Land oder so viele wie die Wahlzahl |",
        f"| Bund | {prozent['bund']} % der Stimmen der Partei |"]
for z in soll:
    if z not in SEITE:
        fehler.append(f"Vorzugsstimmen: Zeile fehlt: {z}")

# Stichtag und Alter
if "der 82. Tag vor dem Wahltag" not in SEITE:
    fehler.append("Stichtag: 82. Tag fehlt")
W = LEAN("NRWO/Wahlrecht")
if "16 ≤ p.alterAmWahltag" not in W or "18 ≤ p.alterAmWahltag" not in W or "**16 Jahre**" not in SEITE or "**18** wird" not in SEITE:
    fehler.append("Altersgrenzen 16 und 18 passen nicht zum Modul")
if "183 Abgeordnete" not in SEITE or "mindestens 4 %" not in SEITE:
    fehler.append("183 Mandate oder 4 % fehlen")

# Die Stellen, an denen die erste Fassung ein falsches Ergebnis nahegelegt hat
DIAGRAMM = LEAN("NRWO/DiagrammWahlrecht")
MD = (ROOT / "site/nationalratswahl-diagramm.md").read_text(encoding="utf-8")
if "Außer beim Alter zählt" in SEITE:
    fehler.append("§ 22 Abs 2: Der Stichtag ist nicht allein maßgeblich")
for ort, text in (("Seite", SEITE), ("Bäume", MD)):
    if not re.search(r"nach dem Stichtag.{0,200}Aufnahme", text, re.S):
        fehler.append(f"{ort}: Aufnahme ins Wählerverzeichnis nach § 22 Abs 2 Satz 2 fehlt")
    if not re.search(r"[Nn]ichts auf das Wahlkuvert|Schreiben Sie nichts darauf", text):
        fehler.append(f"{ort}: beschriftetes Wahlkuvert (§ 81 Abs 2) fehlt")
if "Frist von\\n6 Monaten danach" in DIAGRAMM or "seit dem Ende der Strafe" not in DIAGRAMM:
    fehler.append("Baum: die 6 Monate des § 41 laufen ab dem Ende der Strafe, nicht ab dem Urteil")
if "Wer noch in Haft ist, ist also nicht wählbar" not in SEITE:
    fehler.append("§ 41: Wer in Haft ist, ist nicht wählbar")
if "Rechtsfolgen" not in SEITE or "Rechtsfolgen" not in DIAGRAMM or "widerrufen" not in SEITE:
    fehler.append("§ 41 Abs 2 fehlt (Seite oder Baum)")
for wort in ("eingelangt**", "Duplikat", "Beilagen im Wahlkuvert", "weggefallen", "alle</b> Parteien", "ohne Gleichstand"):
    if wort not in SEITE:
        fehler.append(f"Fehlt: {wort}")

# Wahlbehörden, Auszählung, Wiederholungswahl: Zahlen aus den Modulen
BEH = LEAN("NRWO/Wahlbehoerden")
zahlen = dict(re.findall(r"^  \| \.(sprengel|gemeinde|bezirk|land|bund) => (\d+)$", BEH, re.M))
if zahlen != {"sprengel": "3", "gemeinde": "9", "bezirk": "9", "land": "9", "bund": "17"}:
    fehler.append(f"Beisitzerzahlen im Modul: {zahlen}")
euwo = LEAN("EuWO/Wahlbehoerden")
if "then 3300 else if minuten ≤ 360 then 6600 else 10000" not in euwo or "33, 66 oder 100 Euro" not in SEITE:
    fehler.append("Entschädigung: Modul und Seite passen nicht zusammen")
if "some 5000" not in euwo or "50 Euro" not in SEITE:
    fehler.append("Entschädigung 50 Euro")
for text in ("in der Sprengelwahlbehörde drei, in der Gemeinde-, Bezirks- und Landeswahlbehörde je neun",
             "Bundeswahlbehörde 17, davon zwei Richter", "bis zum zehnten Tag nach dem\nStichtag",
             "| 1 Tag danach, ab 9 Uhr |", "| Wahltag, frühestens 17 Uhr |", "| 4 Tage danach, ab 9 Uhr |", "| 15 Tage danach |"):
    if text not in SEITE:
        fehler.append(f"Fehlt: {text!r}")
AUS = LEAN("NRWO/Auszaehlung")
for teil in ("17 * 60 ≤ minute", "9 * 60 ≤ minute", "wahltag + 15"):
    if teil not in AUS:
        fehler.append(f"Auszählung: {teil} nicht im Modul")

# Jede genannte Datei gibt es; jede RIS-Adresse steht im Rechtsstand und gehört zum Paragrafen
stand = {}
for name in ("NRWO-10001199", "WEviG-2018-20009720", "B-VG-10000138"):
    p = ROOT / "stand" / f"{name}.json"
    if p.is_file():
        for n in json.loads(p.read_text(encoding="utf-8"))["normen"]:
            stand[n["dokumentnummer"]] = n["nummer"]
for text, url in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", SEITE):
    if url.startswith("AustrianLawLean/"):
        if not (ROOT / url).is_file():
            fehler.append(f"Datei fehlt: {url}")
    elif url.startswith("http"):
        m = re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/\1\.html", url)
        if not m:
            fehler.append(f"Adresse nicht in der üblichen Form: {url}")
        elif m[1] not in stand:
            fehler.append(f"Nicht im Rechtsstand: {url}")
        else:
            p = re.match(r"§ (\d+)", text)
            if p and p[1] != stand[m[1]]:
                fehler.append(f"{text}: {m[1]} ist § {stand[m[1]]}")

if "<div id=\"mandatsrechner\"" not in SEITE or "<div id=\"landesrechner\"" not in SEITE:
    fehler.append("Der Rechner fehlt")
if "diagramme/nationalratswahl.html" not in SEITE or not (ROOT / "site/nationalratswahl-diagramm.md").is_file():
    fehler.append("Der Entscheidungsbaum ist nicht verlinkt")

# Das ausgerechnete Beispiel (ohne JavaScript) und der Lean-Code der Startseite passen zum Satz `rechner_beispiele`
DRITTES = LEAN("NRWO/DrittesVerfahren")
satz = re.search(r"theorem rechner_beispiele :.*?= some \[([\d, ]+)\]", DRITTES, re.S)
START = (ROOT / "site/abstimmung.html").read_text(encoding="utf-8")
START = START[START.index('id="wahl"'):]
tupel = lambda t: re.findall(r"⟨(\d+), (\d+), (\d+), true⟩", t)
if not satz or tupel(satz[0]) != tupel(START) or f"some [{satz[1]}]" not in START:
    fehler.append("Startseite: Lean-Beispiel der Wahl weicht von `rechner_beispiele` ab")
for ort, text in (("Mandatsrechner", SEITE), ("Startseite", START)):
    zeilen = re.findall(r'<span class="stimmen">([\d\u00a0]+) Stimmen</span><span class="prozent">[\d,]+ %</span><output>(\d+)</output>', text)
    if not satz or [z.replace("\u00a0", "") for z, _ in zeilen] != [t[0] for t in tupel(satz[0])] or ", ".join(m for _, m in zeilen) != satz[1]:
        fehler.append(f"{ort}: Beispielzeilen weichen von `rechner_beispiele` ab")

REST = "7d6c8b21a5506818"
rest = "\n".join(z for z in SEITE.splitlines() if not z.startswith("| "))
ist = hashlib.sha256(rest.encode()).hexdigest()[:16]
if ist != REST:
    fehler.append(f"Text außerhalb der Tabellen geändert ({ist} statt {REST})")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(modul)} Länder, {len(soll)} Schwellen, {len(stand)} Dokumente im Rechtsstand")
