#!/usr/bin/env python3
"""Die Seite site/wahlen-land-gemeinde.md gegen das Lean-Modul `Wahlen/Uebersicht.lean` und die Landesmodule.

Werte der Tabellenzellen werden aus den Modulen gelesen (Wahlperiode, Bürgermeisterwahl, Sätze über Ausland, Zweitwohnsitz
und Unionsbürger, Fristen der Wahlkarte). Belege (Linktext, volle RIS-Adresse, Modul), Spaltenüberschriften, jede Zeile und der übrige Text sind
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
AUSLAND_WAEHLBAR = liste(satz("landtag_ausland_waehlbar"), r"decide \(l = (\.\w+)\)")
ZWEITWOHNSITZ = liste(satz("zweitwohnsitz_nur_burgenland"), r"decide \(l = (\.\w+)\)")
OHNE_EU = liste(satz("gemeinde_eu"), r"decide \(l ≠ (\.\w+)\)")
EU_NUR_MIT_EINTRAGUNG = liste(satz("bgld_eu_ohne_eintragung"), r"decide \(l ≠ \.wien ∧ l ≠ (\.\w+)\)")
RAT = liste(satz("buergermeister_direkt"), r"l ∈ \[([^\]]+)\] then \.gemeinderat")
SECHS_GEMEINDE = liste(satz("gemeinde_periode"), r"l ∈ \[([^\]]+)\] then 6")
if "if l = .oberoesterreich then 6 else 5" not in satz("landtag_periode"):
    fehler.append("landtag_periode: Regel geändert")
if "landtagWaehlt l (.imAusland 30 11 true) = false" not in satz("landtag_ausland"):
    fehler.append("landtag_ausland: die Grenze von zehn Jahren steht nicht mehr im Satz")
if "landtagWaehlt l (.imAusland 30 5 false) = false" not in satz("landtag_ausland_ohne_eintragung"):
    fehler.append("landtag_ausland_ohne_eintragung: die Antragspflicht steht nicht mehr im Satz")
if (AUSLAND != {"niederoesterreich", "salzburg", "tirol", "vorarlberg"} or AUSLAND_WAEHLBAR != {"niederoesterreich"}
        or ZWEITWOHNSITZ != {"burgenland"} or OHNE_EU != {"wien"} or EU_NUR_MIT_EINTRAGUNG != {"burgenland"}):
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


# Jeder Zweig von `Uebersicht` ruft das Modul seines Landes auf (Module mit gleichen Regeln unterscheidet kein Lean-Satz).
ERWARTET = {
    "landtagWaehlt": ["BgldLTWO.Wahlrecht.wahlberechtigt w", "KtnLWO.wahlberechtigt ", "NOeLTWO.Wahlrecht.wahlberechtigt w",
                      "OoeLTWO.Wahlrecht.wahlberechtigt w", "SbgLTWO.wahlberechtigt ", "StmkLTWO.Wahlrecht.wahlberechtigt w",
                      "TirLTWO.wahlberechtigt ", "VbgLTWG.Wahlrecht.wahlberechtigt w", "WrGWO.Wahlrecht.wahlberechtigtGemeinderat w"],
    "landtagWaehlbar": ["BgldLTWO.Wahlrecht.waehlbar w", "KtnLWO.waehlbar ", "NOeLTWO.Wahlrecht.waehlbar w",
                        "OoeLTWO.Wahlrecht.waehlbar w", "SbgLTWO.waehlbar ", "StmkLTWO.Wahlrecht.waehlbar w", "TirLTWO.waehlbar ",
                        "VbgLTWG.Wahlrecht.waehlbar w", "WrGWO.Wahlrecht.waehlbarGemeinderat w"],
    "gemeindeWaehlt": ["BgldGWO.Wahlrecht.wahlberechtigt ", "KtnGBWO.Wahlrecht.wahlberechtigt w",
                       "NOeGRWO.Wahlrecht.wahlberechtigt w", "OoeKWO.Wahlrecht.wahlberechtigt w", "SbgGWO.Wahlrecht.wahlberechtigt ",
                       "StmkGWO.Wahlrecht.wahlberechtigt ", "TirGWO.Wahlrecht.wahlberechtigt w",
                       "VbgGWG.Wahlrecht.wahlberechtigt w", "WrGWO.Wahlrecht.wahlberechtigtGemeinderat w"],
    "gemeindeWaehlbar": ["BgldGWO.Wahlrecht.waehlbar ", "KtnGBWO.Wahlrecht.waehlbar w", "NOeGRWO.Wahlrecht.waehlbar w",
                         "OoeKWO.Wahlrecht.waehlbar w", "SbgGWO.Wahlrecht.waehlbar ", "StmkGWO.Wahlrecht.waehlbar ",
                         "TirGWO.Wahlrecht.waehlbar w", "VbgGWG.Wahlrecht.waehlbar w", "WrGWO.Wahlrecht.waehlbarGemeinderat w"]}
for name, soll in ERWARTET.items():
    start = UEB.index(f"def {name} :")
    block = UEB[start:UEB.index("\n\n", start)]
    zeilen = re.findall(r"^  \| \.(\w+), w => (.+)$", block, re.M)
    if [l for l, _ in zeilen] != LAENDER or any(not z.startswith(s) for (_, z), s in zip(zeilen, soll)):
        fehler.append(f"{name}: ein Zweig ruft nicht das Modul seines Landes auf")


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
    "burgenland": [("§ 20 LTWO", "LBG40024369"), ("§ 24", "LBG40005517")],
    "kaernten": [("§ 17 K-LTWO", "LKT40014935")], "niederoesterreich": [("§ 21 NÖ LWO", "LNO40060718")],
    "oberoesterreich": [("§ 20 Oö. LWO", "LOO40021887")], "salzburg": [("§ 20 LTWO", "LSB40026587")],
    "steiermark": [("§ 20 LTWO", "LST40024623")], "tirol": [("§ 2 TLWO", "LTI40039983")],
    "vorarlberg": [("§ 19 LTWG", "LVB40000881")], "wien": [("§ 16 GWO", "LWI40005972")]}
ANTRAG_AUSLAND = {"niederoesterreich": ("§ 3 LEvG", "LNO40060915"), "salzburg": ("§ 22a LTWO", "LSB40026591"),
                  "tirol": ("§ 17 TLWO", "LTI40055499"), "vorarlberg": ("§ 4 Wählerkarteigesetz", "LVB40001119")}
PERIODE_LANDTAG = {
    "burgenland": ("Art 12", "LBG40016826"), "kaernten": ("Art 14", "LKT40011466"), "niederoesterreich": ("Art 9", "LNO40000238"),
    "oberoesterreich": ("Art 18", "LOO12008784"), "salzburg": ("Art 14", "LSB12014065"),
    "steiermark": ("Art 12", "LST40003764"), "tirol": ("Art 18", "LTI40047242"), "vorarlberg": ("Art 16", "LVB40041549"),
    "wien": ("§ 13", "LWI40005607")}
BUERGERMEISTER = {
    "burgenland": ("§ 1", "LBG40028842"), "kaernten": ("§ 23", "LKT40015004"), "niederoesterreich": ("§ 26", "LNO40001695"),
    "oberoesterreich": ("§ 2", "LOO12006822"), "salzburg": ("§ 2", "LSB40009730"), "steiermark": ("§ 23", "LST40003423"),
    "tirol": ("§ 1", "LTI40055530"), "vorarlberg": ("§ 2", "LVB40035795"), "wien": ("§ 31", "LWI40005625")}
WAEHLBAR = {
    "burgenland": ("§ 19", "LBG40024269"), "kaernten": ("§ 39", "LKT40018450"), "niederoesterreich": ("§ 20", "LNO40023454"),
    "oberoesterreich": ("§ 24", "LOO40026965"), "salzburg": ("§ 36", "LSB40027475"), "steiermark": ("§ 41", "LST40031842"),
    "tirol": ("§ 8", "LTI40033487"), "vorarlberg": ("§ 9", "LVB40035798"), "wien": ("§ 42", "LWI40017253")}
PERIODE_GEMEINDE = {
    "burgenland": ("§ 3", "LBG40018466"), "kaernten": ("§ 19", "LKT40015002"), "niederoesterreich": ("§ 20", "LNO40015510"),
    "oberoesterreich": ("§ 1", "LOO40021607"), "salzburg": ("§ 22", "LSB40023437"), "steiermark": ("§ 3", "LST40017924"),
    "tirol": ("§ 27", "LTI40016992"), "vorarlberg": ("§ 35", "LVB40000667"), "wien": ("§ 13", "LWI40005607")}
BELEG_GEMEINDE = {
    "burgenland": ("§ 16 GemWO", "LBG40024267"), "kaernten": ("§ 17 K-GBWO", "LKT40014970"),
    "niederoesterreich": ("§ 17 NÖ GRWO", "LNO40060847"), "oberoesterreich": ("§ 17 Oö. KWO", "LOO40021611"),
    "salzburg": ("§ 19 SGWO", "LSB40006350"), "steiermark": ("§ 22 GWO", "LST40024698"), "tirol": ("§ 7 TGWO", "LTI40040064"),
    "vorarlberg": ("§ 7 GWG", "LVB40000973"), "wien": ("§ 16 GWO", "LWI40005972")}
BELEG_WAHLKARTE = {
    "burgenland": ([("§ 34", "LBG40026893"), ("§ 54b", "LBG40024414")], [("§ 30b", "LBG40027751"), ("§ 55b", "LBG40024289")]),
    "kaernten": ([("§ 37", "LKT40021257"), ("§ 68b", "LKT40014955")], [("§ 37", "LKT40021197"), ("§ 69a", "LKT40014993")]),
    "niederoesterreich": ([("§ 39", "LNO40057734")], [("§ 39", "LNO40067527")]),
    "oberoesterreich": ([("§ 44", "LOO40021903")], [("§ 48", "LOO40021627")]),
    "salzburg": ([("§ 35", "LSB40026602")], [("§ 34", "LSB40027472")]),
    "steiermark": ([("§ 35", "LST40031766")], [("§ 39", "LST40031839"), ("Graz § 34", "LST40035514")]),
    "tirol": ([("§ 26", "LTI40055504")], [("§ 34a", "LTI40055547"), ("Innsbruck § 35", "LTI40055604")]),
    "vorarlberg": ([("§ 6", "LVB40044087")], [("§ 5", "LVB40044140")]),
    "wien": ([("§ 40", "LWI40017250")], [])}


def links(belege) -> str:
    return ", ".join(beleg(*b) for b in belege)


lt = tabelle("| Land | Wohnsitz | Wählen aus dem Ausland | Wahlperiode | Gesetz und Modell |\n|---|---|---|---|---|")
if len(lt) != 9:
    fehler.append(f"Landtagstabelle: {len(lt)} Zeilen statt 9")
for l, z in zip(LAENDER, lt):
    soll = [BUND[l],
            "Hauptwohnsitz; sonst ein weiterer, wenn er zählt (siehe unten)" if l in ZWEITWOHNSITZ else "Hauptwohnsitz",
            f"Ja, nur auf Antrag: bis 10 Jahre nach dem Wegzug ({beleg(*ANTRAG_AUSLAND[l])})" if l in AUSLAND else "Nein",
            f"{periode_land[l]} Jahre ({beleg(*PERIODE_LANDTAG[l])})",
            links(BELEG_LANDTAG[l]) + " · " + modul(MODUL_LANDTAG[l])]
    if z != soll:
        fehler.append(f"Landtag {BUND[l]}: {z} statt {soll}")

gr = tabelle("| Land | Mit EU-Staatsbürgerschaft wählen? | Reicht ein Zweitwohnsitz? | Wählen Sie den Bürgermeister selbst? "
             "| In den Gemeinderat gewählt werden | Wahlperiode | Gesetz und Modell |\n|---|---|---|---|---|---|---|")
if len(gr) != 9:
    fehler.append(f"Gemeindetabelle: {len(gr)} Zeilen statt 9")
for l, z in zip(LAENDER, gr):
    eu = ("Nur die Bezirksvertretung" if l in OHNE_EU else
          "Ja, wenn in der Wählerevidenz (mit Zweitwohnsitz: Antrag bis zum Stichtag)" if l in EU_NUR_MIT_EINTRAGUNG else "Ja")
    soll = [BUND[l], eu, "**Ja**, wenn er zählt (siehe unten)" if l in ZWEITWOHNSITZ else "Nein",
            ("Nein, der Gemeinderat" if mayor[l] == "gemeinderat" else "Ja") + f" ({beleg(*BUERGERMEISTER[l])})",
            f"ab 18 ({beleg(*WAEHLBAR[l])})", f"{periode_gem[l]} Jahre ({beleg(*PERIODE_GEMEINDE[l])})",
            beleg(*BELEG_GEMEINDE[l]) + " · " + modul(MODUL_GEMEINDE[l])]
    if z != soll:
        fehler.append(f"Gemeinde {BUND[l]}: {z} statt {soll}")

# Wahlkarte und vorgezogener Wahltag: die Zeiten kommen aus dem Modul Wahlen/Wahlkarte.lean
KARTE = LEAN("Wahlen/Wahlkarte")
WOCHENTAG = {"mittwoch": "Mittwoch", "freitag": "Freitag"}


def zeit(t: str) -> str:
    if m := re.fullmatch(r"\.tagVor (\d+) (none|\(some (\d+)\))", t):
        return f"{m[1]}. Tag" + (f", {m[3]} Uhr" if m[3] else "")
    if m := re.fullmatch(r"\.tagVorAmtsstunden (\d+)", t):
        return f"{m[1]}. Tag, Amtsstunden"
    if m := re.fullmatch(r"\.wochentagDavor \.(\w+) (none|\(some (\d+)\))", t):
        return f"{WOCHENTAG[m[1]]} davor" + (f", {m[3]} Uhr" if m[3] else "")
    fehler.append(f"Zeitpunkt unbekannt: {t}")
    return t


wk = tabelle("| Land | Antrag schriftlich bis | Antrag mündlich (persönlich) bis | Vorher wählen | Gesetz |\n|---|---|---|---|---|")
if len(wk) != 9:
    fehler.append(f"Wahlkartentabelle: {len(wk)} Zeilen statt 9")
ZEIT = r"\.\w+(?: \.\w+)?(?: \d+)?(?: none| \(some \d+\))?"
for l, z in zip(LAENDER, wk):
    m = re.search(rf"def {l} : Fristen := ⟨({ZEIT}), ({ZEIT}), (none|some (\d+))⟩", KARTE)
    if not m or f"| .{l} => {l}\n" not in KARTE + "\n":
        fehler.append(f"{BUND[l]}: Fristen im Modul nicht gelesen")
        continue
    landtag, gemeinde = BELEG_WAHLKARTE[l]
    quelle = f"Landtag {links(landtag)}; Gemeinde {links(gemeinde)}" if gemeinde else f"{links(landtag)} (dieselbe Wahl)"
    soll = [BUND[l], zeit(m[1]), zeit(m[2]), f"{m[4]}. Tag" if m[4] else "–", quelle]
    if z != soll:
        fehler.append(f"Wahlkarte {BUND[l]}: {z} statt {soll}")

# Zahlen, die der Text nennt, gegen die Module
for pfad in ["OoeLTWO/Wahlrecht", "KtnLWO/Wahlrecht"]:
    if "def stichtagTageVorWahl : Nat := 82" not in LEAN(pfad):
        fehler.append(f"Stichtag {pfad}: nicht 82 Tage")
if "der 82. Tag" not in SEITE:
    fehler.append("Stichtag: 82. Tag fehlt auf der Seite")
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
REST = "d5f43bc68399321b"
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
print(f"OK: {len(lt)} Zeilen Landtag, {len(gr)} Zeilen Gemeinde, {len(wk)} Zeilen Wahlkarte stimmen mit den Modulen überein")
