#!/usr/bin/env python3
"""Die Seite site/wahlen-land-gemeinde.md gegen das Lean-Modul `Wahlen/Uebersicht.lean` und die Landesmodule.

Werte der Tabellenzellen werden aus den Modulen gelesen (Wahlperiode, Bürgermeisterwahl, Sätze über Ausland, Zweitwohnsitz
und Unionsbürger). Belege (Linktext, volle RIS-Adresse, Modul), Spaltenüberschriften, jede Zeile und der übrige Text sind
hier festgehalten: Jede Änderung an Zelle, Zahl, Link, Nummer, Modulpfad, Land oder Hinweis schlägt an."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/wahlen-land-gemeinde.md").read_text(encoding="utf-8")
LEAN = lambda p: (ROOT / "AustrianLawLean" / f"{p}.lean").read_text(encoding="utf-8")
UEB = LEAN("Wahlen/Uebersicht")
fehler: list[str] = []
LAND = "https://www.ris.bka.gv.at/Dokumente/Landesnormen/"
BUND = {"burgenland": "Burgenland", "kaernten": "Kärnten", "niederoesterreich": "Niederösterreich",
        "oberoesterreich": "Oberösterreich", "salzburg": "Salzburg", "steiermark": "Steiermark", "tirol": "Tirol",
        "vorarlberg": "Vorarlberg", "wien": "Wien"}
LAENDER = list(BUND)


def satz(name: str) -> str:
    start = UEB.index(f"theorem {name} :")
    return UEB[start:UEB.index(":= by", start)]


def liste(text: str, muster: str) -> set[str]:
    m = re.search(muster, text)
    if not m:
        fehler.append(f"Satz nicht gefunden: {muster}")
        return set()
    return set(re.findall(r"\.(\w+)", m[1]))


AUSLAND = liste(satz("landtag_ausland"), r"decide \(l ∈ \[([^\]]+)\]\)")
AUSLAND_OHNE_EINTRAGUNG = liste(satz("landtag_ausland_ohne_eintragung"), r"decide \(l ∈ \[([^\]]+)\]\)")
AUSLAND_WAEHLBAR = liste(satz("landtag_ausland_waehlbar"), r"decide \(l = (\.\w+)\)")
ZWEITWOHNSITZ = liste(satz("zweitwohnsitz_nur_burgenland"), r"decide \(l = (\.\w+)\)")
OHNE_EU = liste(satz("gemeinde_eu"), r"decide \(l ≠ (\.\w+)\)")
RAT = liste(satz("buergermeister_direkt"), r"l ∈ \[([^\]]+)\] then \.gemeinderat")
SECHS_GEMEINDE = liste(satz("gemeinde_periode"), r"l ∈ \[([^\]]+)\] then 6")
if "if l = .oberoesterreich then 6 else 5" not in satz("landtag_periode"):
    fehler.append("landtag_periode: Regel geändert")
if "landtagWaehlt l (.imAusland 30 11 true) = false" not in satz("landtag_ausland"):
    fehler.append("landtag_ausland: die Grenze von zehn Jahren steht nicht mehr im Satz")
if (AUSLAND_OHNE_EINTRAGUNG != AUSLAND - {"niederoesterreich"} or AUSLAND != {"niederoesterreich", "salzburg", "tirol", "vorarlberg"}
        or AUSLAND_WAEHLBAR != {"niederoesterreich"} or ZWEITWOHNSITZ != {"burgenland"} or OHNE_EU != {"wien"}):
    fehler.append("Sätze über Ausland, Zweitwohnsitz oder Unionsbürger weichen von der Seite ab")

# Wahlperiode und Bürgermeister je Land aus den Modulen
MODUL_GEMEINDE = {"burgenland": "BgldGWO", "kaernten": "KtnGBWO", "niederoesterreich": "NOeGRWO",
                  "oberoesterreich": "OoeKWO", "salzburg": "SbgGWO", "steiermark": "StmkGWO", "tirol": "TirGWO",
                  "vorarlberg": "VbgGWG", "wien": "WrGWO"}
MODUL_LANDTAG = {"burgenland": "BgldLTWO", "kaernten": "KtnLWO", "niederoesterreich": "NOeLTWO", "oberoesterreich": "OoeLTWO",
                 "salzburg": "SbgLTWO", "steiermark": "StmkLTWO", "tirol": "TirLTWO", "vorarlberg": "VbgLTWG", "wien": "WrGWO"}
VERF = LEAN("Landesverfassung/Wahlrecht")
VERF = VERF[VERF.index("def wahlperiode "):]
periode_land, periode_gem, mayor = {}, {}, {}
for l in LAENDER:
    t = LEAN(MODUL_GEMEINDE[l] + "/Wahlrecht")
    periode_gem[l] = int(re.search(r"def wahlperiodeJahre : Nat := (\d+)", t)[1])
    mayor[l] = re.search(r"def buergermeisterWahl : [\w.]+ := \.(\w+)", t)[1]
    periode_land[l] = int(re.search(rf"\| \.{l} => zelle \(some (\d+)\)", VERF)[1])
    if (periode_gem[l] == 6) != (l in SECHS_GEMEINDE):
        fehler.append(f"{BUND[l]}: Wahlperiode im Modul passt nicht zum Satz gemeinde_periode")
    if (mayor[l] == "gemeinderat") != (l in RAT):
        fehler.append(f"{BUND[l]}: Bürgermeisterwahl im Modul passt nicht zum Satz buergermeister_direkt")


def tabelle(kopf: str) -> list[list[str]]:
    if kopf not in SEITE:
        fehler.append(f"Spaltenüberschriften geändert: {kopf}")
        return []
    zellen = []
    for z in SEITE[SEITE.index(kopf):].splitlines()[2:]:
        if not z.startswith("|"):
            break
        zellen.append([c.strip() for c in z.strip("|").split("|")])
    return zellen


def beleg(text: str, nr: str) -> str:
    return f"[{text}]({LAND}{nr}/{nr}.html)"


def modul(pfad: str) -> str:
    return f"[Modell](AustrianLawLean/{pfad}/Wahlrecht.lean)"


BELEG_LANDTAG = {
    "burgenland": [("§§ 20, 24 LTWO", "LBG40024369"), ("§ 24", "LBG40005517")],
    "kaernten": [("§ 17 K-LTWO", "LKT40014935")], "niederoesterreich": [("§ 21 NÖ LWO", "LNO40060718")],
    "oberoesterreich": [("§ 20 Oö. LWO", "LOO40021887")], "salzburg": [("§ 20 LTWO", "LSB40026587")],
    "steiermark": [("§ 20 LTWO", "LST40024623")], "tirol": [("§ 2 TLWO", "LTI40039983")],
    "vorarlberg": [("§ 19 LTWG", "LVB40000881")], "wien": [("§ 16 GWO", "LWI40005972")]}
BELEG_GEMEINDE = {
    "burgenland": [("§ 16 GemWO", "LBG40024267"), ("§ 1", "LBG40028842")],
    "kaernten": [("§ 17 K-GBWO", "LKT40014970"), ("§ 19 K-AGO", "LKT40015002")],
    "niederoesterreich": [("§ 17 NÖ GRWO", "LNO40060847"), ("§ 26 GO", "LNO40001695")],
    "oberoesterreich": [("§ 17 Oö. KWO", "LOO40021611"), ("§ 2", "LOO12006822")],
    "salzburg": [("§ 19 SGWO", "LSB40006350"), ("§ 22 GdO", "LSB40023437")],
    "steiermark": [("§ 22 GWO", "LST40024698"), ("§ 23 GemO", "LST40003423")],
    "tirol": [("§ 7 TGWO", "LTI40040064"), ("§ 27 TGO", "LTI40016992")],
    "vorarlberg": [("§ 7 GWG", "LVB40000973"), ("§ 2", "LVB40035795")],
    "wien": [("§ 16 GWO", "LWI40005972"), ("§ 31 WStV", "LWI40005625")]}
AUSLANDSTEXT = {"niederoesterreich": "Ja: bis 10 Jahre nach dem Wegzug, auf Antrag"}
WOHNSITZ = {"burgenland": "Wohnsitz (ein weiterer reicht)"}

lt = tabelle("| Land | Wohnsitz | Wählen aus dem Ausland | Wahlperiode | Gesetz und Modell |\n|---|---|---|---|---|")
if len(lt) != 9:
    fehler.append(f"Landtagstabelle: {len(lt)} Zeilen statt 9")
for l, z in zip(LAENDER, lt):
    soll = [BUND[l], WOHNSITZ.get(l, "Hauptwohnsitz"),
            AUSLANDSTEXT.get(l, "Ja: höchstens 10 Jahre") if l in AUSLAND else "Nein",
            f"{periode_land[l]} Jahre",
            ", ".join(beleg(*b) for b in BELEG_LANDTAG[l]) + " · " + modul(MODUL_LANDTAG[l])]
    if z != soll:
        fehler.append(f"Landtag {BUND[l]}: {z} statt {soll}")

gr = tabelle("| Land | EU-Bürger wählen mit? | Reicht ein Zweitwohnsitz? | Wählen Sie den Bürgermeister selbst? | Wahlperiode | Gesetz und Modell |\n|---|---|---|---|---|---|")
if len(gr) != 9:
    fehler.append(f"Gemeindetabelle: {len(gr)} Zeilen statt 9")
EU_TEXT = {"burgenland": "Ja, wenn in der Wählerevidenz", "wien": "Nur die Bezirksvertretung"}
for l, z in zip(LAENDER, gr):
    soll = [BUND[l], EU_TEXT.get(l, "Ja"), "**Ja**, wenn er zählt (siehe unten)" if l in ZWEITWOHNSITZ else "Nein",
            "Nein, der Gemeinderat" if mayor[l] == "gemeinderat" else "Ja", f"{periode_gem[l]} Jahre",
            ", ".join(beleg(*b) for b in BELEG_GEMEINDE[l]) + " · " + modul(MODUL_GEMEINDE[l])]
    if z != soll:
        fehler.append(f"Gemeinde {BUND[l]}: {z} statt {soll}")

# Zahlen, die der Text nennt, gegen die Module
if "def stichtagTageVorWahl : Nat := 82" not in LEAN("OoeLTWO/Wahlrecht") or "der 82. Tag" not in SEITE:
    fehler.append("Stichtag Oberösterreich: 82 Tage stimmen nicht überein")
if "decide (16 ≤ a)" not in satz("landtag_alter") or "decide (18 ≤ a)" not in satz("gemeinde_alter"):
    fehler.append("Altersgrenzen 16 und 18 stehen nicht mehr in den Sätzen")

# Jede genannte Datei gibt es, jede Adresse hat die übliche Form
for text, url in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", SEITE):
    if url.startswith("AustrianLawLean/"):
        if not (ROOT / url).is_file():
            fehler.append(f"Datei fehlt: {url}")
    elif url.startswith("http") and not re.fullmatch(re.escape(LAND) + r"(L[A-Z]{2}\d+)/\1\.html", url):
        fehler.append(f"Adresse nicht in der üblichen Form: {url}")

# Alles außer den Tabellenzeilen (Einleitung, Überschriften, Hinweise, Verweise, Diagramm)
REST = "04eb2884cd75ff3a"
rest = "\n".join(z for z in SEITE.splitlines() if not z.startswith("| ") or z.startswith("| Land "))
ist = hashlib.sha256(rest.encode()).hexdigest()[:16]
if ist != REST:
    fehler.append(f"Text außerhalb der Tabellenzeilen geändert ({ist} statt {REST})")

# Diagramm ist auf der Seite und als Datei vorhanden
if "<!-- SVG:wahlen-gemeinde|" not in SEITE or not (ROOT / "site/dot/wahlen-gemeinde.svg").is_file():
    fehler.append("Das Diagramm fehlt")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(lt)} Zeilen Landtag, {len(gr)} Zeilen Gemeinde stimmen mit den Modulen überein")
