#!/usr/bin/env python3
"""Die Zellen der Seite site/landesabgaben.md gegen die Werte des Lean-Moduls `LandesAbg/Uebersicht.lean` (Zelle für Zelle, ganz)
und gegen die hier festgehaltene Prüfsumme je Zeile (Links, Namen, Text) und des Textes außerhalb der Tabellen."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/landesabgaben.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/LandesAbg/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
BAUEN = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
ORF = ["Burgenland", "Kärnten", "Steiermark", "Tirol"]
KOEPFE = [
    ["Land", "Abgabe und Betrag je Nacht", "Wegen des Alters frei", "Gesetz und Modell"],
    ["Land", "Abgabe auf die Zweitwohnung", "Leere Wohnung", "Pauschale für die eigene Ferienwohnung", "Gesetz und Modell"],
    ["Land", "Erster Hund (Haushund), je Jahr", "Wach- und Berufshunde, je Jahr", "Befreit", "Gesetz und Modell"],
    ["Land", "Zusätzlich je Monat und ORF-Beitrag", "Gesetz und Modell"],
    ["Land", "Was verlangt wird", "Wovon es abhängt", "Gesetz und Modell"],
]
ZEILEN_LAENDER = [LAENDER, LAENDER, LAENDER, ORF, BAUEN]

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge. Wer eine Zeile ändert, ändert sie hier mit (nach neuem Lesen am RIS).
SOLL_ZEILEN: list[str] = ["ed2d0b5dd6", "657f44269f", "942963d38c", "86570cbac4", "970cd34839", "3cb0df9215", "145b6ea263", "38a5adbb16", "e9cc3b282a", "1f7f2bb936", "05158c41e6", "137c340921", "ab82c56835", "3381a6d557", "292d0ddc44", "e7ce2e5735", "36fceb29a8", "19a04e6c9e", "2e86d70080", "cf4b60efc2", "de33972277", "f072a7c297", "9985fa5d5b", "7cafaee23b", "3010fabd98", "8f78c1d494", "360d0f25c2", "e35f07b189", "8ce3b465cf", "1733c0aef4", "0a387e5a25", "721bcb4c5e", "aa26021701", "0cde5c8752", "7c54870148", "e656b66ea0", "f180dbdc49", "01be2f8514", "6de5ad8c3c", "0ba45ef617"]
# SHA-256 des Textes außerhalb der Tabellen.
SOLL_REST = "a74acae7c1"


def zahl(muster: str) -> int:
    m = re.search(muster, MODUL)
    if not m:
        sys.exit(f"FEHLER: im Modul nicht gefunden: {muster}")
    return int(m.group(1))


def e(c: int) -> str:
    """Cent als Euro wie auf der Seite: ganze Euro ohne Nachkommastellen, Tausenderpunkt."""
    ganz, rest = divmod(c, 100)
    g = f"{ganz:,}".replace(",", ".")
    return g if rest == 0 else f"{g},{rest:02d}"


def d(c: int) -> str:
    """Cent als Euro immer mit zwei Nachkommastellen."""
    return f"{c // 100},{c % 100:02d}"


def nacht(land: str, monat: int, kat: str) -> tuple[int, int, int]:
    """(gesetz, geltend, zusatz) aus `nacht`; ohne geltenden Wert steht das Gesetz."""
    m = re.search(rf"nacht \.{land} {monat} \.{kat} = some \((\d+), (none|some \d+), (\d+)\)", MODUL)
    if not m:
        sys.exit(f"FEHLER: nacht {land} {monat} {kat} fehlt im Modul")
    gesetz, geltend, zusatz = m.groups()
    return int(gesetz), int(gesetz) if geltend == "none" else int(geltend[5:]), int(zusatz)


def alter(land: str) -> tuple[str, int]:
    m = re.search(rf"abgabe \.{land}\)\.altersgrenze = \.(\w+) ?(\d*)", MODUL)
    if not m:
        sys.exit(f"FEHLER: Altersgrenze {land} fehlt")
    return m.group(1), int(m.group(2) or 0)


def alterstext(land: str) -> str:
    art, n = alter(land)
    if art == "unterVollendetem":
        return f"unter {n}"
    if art == "bisEndeKalenderjahr":
        return f"bis Ende des Jahres, in dem man {n} wird"
    return "keine Altersgrenze; frei sind Minderjährige, die wegen Schule, Ausbildung oder in Jugendherbergen da sind"


def rahmen(land: str, art: str, f: str, s: str, wohnung: str) -> tuple[int, int]:
    m = re.search(rf"rahmen \.{land} \.{art} \.{f} \.{s} {re.escape(wohnung)} = \.rahmen ⟨(\d+), (\d+)⟩", MODUL)
    if not m:
        sys.exit(f"FEHLER: Rahmen {land} {art} {f} {wohnung} fehlt")
    return int(m.group(1)), int(m.group(2))


def grenze(land: str, art: str, nr: str = "1") -> tuple[int, int | None] | None:
    m = re.search(rf"grenze \.{land} \.{art} 1 (?:0|n) = (none|some ⟨([^,⟩]+), (none|some \d+)⟩)", MODUL)
    if not m:
        sys.exit(f"FEHLER: Grenze {land} {art} fehlt")
    if m.group(1) == "none":
        return None
    mn = m.group(2)
    mx = m.group(3)
    return (mn if mn == "2 * n" else int(mn)), None if mx == "none" else int(mx[5:])


# --- Übernachten ---------------------------------------------------------------------------------------------------------------
NACHT: dict[str, tuple[str, str]] = {}
bg = nacht("burgenland", 202612, "beherbergung")[0]
NACHT["Burgenland"] = (f"Ortstaxe: {d(bg)} Euro (Betrag im Gesetz, wertgesichert)", alterstext("burgenland"))
kb, kc = nacht("kaernten", 202612, "beherbergung"), nacht("kaernten", 202612, "camping")
NACHT["Kärnten"] = (f"Aufenthaltsabgabe {d(kb[1])} Euro plus {d(kb[2])} Euro Beitrag; am Campingplatz mit eigener Unterkunft {d(kc[1])} plus {d(kc[2])} Euro", alterstext("kaernten"))
n26, k26 = nacht("niederoesterreich", 202612, "beherbergung")[1], nacht("niederoesterreich", 202612, "kurortgemeinde")[1]
n27, k27 = nacht("niederoesterreich", 202701, "beherbergung")[1], nacht("niederoesterreich", 202701, "kurortgemeinde")[1]
zahl(r"niederoesterreich 202612 \.beherbergung\)\.map \(·\.erhoehungsfaktor\) = some (2)")
NACHT["Niederösterreich"] = (f"Nächtigungstaxe {d(n26)} Euro, in Kurorten {d(k26)} Euro; ab 2027 {d(n27)} und {d(k27)} Euro. Das Land kann auf Antrag der Gemeinde bis aufs Doppelte erhöhen", alterstext("niederoesterreich"))
o = nacht("oberoesterreich", 202612, "beherbergung")[1]
zahl(r"oberoesterreich 202612 \.beherbergung\)\.map \(·\.erhoehungsfaktor\) = some (3)")
NACHT["Oberösterreich"] = (f"Ortstaxe {d(o)} Euro seit November 2026. Das Land kann für Tourismusgebiete bis aufs Dreifache erhöhen", alterstext("oberoesterreich"))
s1, s2 = nacht("salzburg", 202612, "beherbergung"), nacht("salzburg", 202612, "hoehereOrtsklasse")
mob27 = nacht("salzburg", 202705, "beherbergung")[2]
mind = zahl(r"mindestProzent\) = some (\d+)")
NACHT["Salzburg"] = (f"Nächtigungsabgabe: höchstens {d(s1[0])} oder {d(s2[0])} Euro (je nach Tourismusgemeinde), mindestens {mind} % davon, plus {d(s1[2])} Euro Mobilitätsbeitrag (ab Mai 2027 {d(mob27)} Euro)", alterstext("salzburg"))
st, sc, sh = (nacht("steiermark", 202612, k)[1] for k in ("beherbergung", "camping", "schutzhuette"))
NACHT["Steiermark"] = (f"Nächtigungsabgabe {d(st)} Euro, am Campingplatz {d(sc)} Euro, auf Schutzhütten {d(sh)} Euro (seit Dezember 2026)", alterstext("steiermark"))
t = nacht("tirol", 202612, "beherbergung")[0]
tmax = zahl(r"erhoehungAbsolut\) = some (\d+)")
NACHT["Tirol"] = (f"Aufenthaltsabgabe {d(t)} Euro; das Land kann für einen Tourismusverband bis {e(tmax)} Euro festsetzen", alterstext("tirol"))
v = nacht("vorarlberg", 202612, "beherbergung")[0]
NACHT["Vorarlberg"] = (f"Gästetaxe: die Gemeinde legt sie fest, höchstens {d(v)} Euro (Betrag im Gesetz, jährlich angepasst)", alterstext("vorarlberg"))
w1, w2 = zahl(r"wienSatz 202612 = (\d+)"), zahl(r"wienSatz 202707 = (\d+)")
NACHT["Wien"] = (f"Ortstaxe: {w1} % des Entgelts ohne Umsatzsteuer und Frühstück, ab Juli 2027 {w2} %", alterstext("wien"))

# --- Zweitwohnung ---------------------------------------------------------------------------------------------------------------
k1 = rahmen("kaernten", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 30)")[1]
k2 = rahmen("kaernten", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 91)")[1]
k3 = rahmen("kaernten", "zweitwohnsitz", "ab2027", "geltend", "(wohnung 30)")[1]
k4 = rahmen("kaernten", "zweitwohnsitz", "ab2027", "geltend", "(wohnung 91)")[1]
p1 = zahl(r"kaerntenPauschale 30 = (\d+)")
p2 = zahl(r"kaerntenPauschale 91 = (\d+)")
sa1 = rahmen("salzburg", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 40)")[1]
sa2 = rahmen("salzburg", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 221)")[1]
sa3 = rahmen("salzburg", "zweitwohnsitz", "ab2027", "geltend", "(wohnung 40)")[1]
sa4 = rahmen("salzburg", "zweitwohnsitz", "ab2027", "geltend", "(wohnung 221)")[1]
f40, f131 = zahl(r"sbgFaktor 40 = (\d+)"), zahl(r"sbgFaktor 131 = (\d+)")
stm = rahmen("steiermark", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 100)")[1]
ti1 = rahmen("tirol", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 30)")
ti2 = rahmen("tirol", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 251)")
tp1, tp2 = zahl(r"tirolPauschale 30 260 0 = (\d+)"), zahl(r"tirolPauschale 101 260 0 = (\d+)")
oo1, oo2 = zahl(r"ooeOrtstaxe 202612\) = (\d+)"), zahl(r"ooePauschale 51 \([^)]*\) = (\d+)")
b1, b2 = zahl(r"bgldPauschale 1 100 true = some (\d+)"), zahl(r"bgldPauschale 1 101 true = some (\d+)")
vbg = [zahl(rf"vbgJeQm \.{k} = (\d+)") for k in "abc"]
vbj = [zahl(rf"vbgJahr \.{k} = (\d+)") for k in "abc"]
KEIN = "kein Landesgesetz gefunden"
ZWEIT: dict[str, tuple[str, str, str]] = {
    "Burgenland": (KEIN, KEIN, f"{e(b1)} Euro bis 100 m², sonst {e(b2)} Euro im Jahr, nur auf Flächen für Erholung oder Tourismus; in Ortsklasse III und IV 25 % weniger"),
    "Kärnten": (f"2026 höchstens {d(k1)} Euro (bis 30 m²) bis {d(k2)} Euro (über 90 m²) im Jahr; ab 2027 höchstens {e(k3)} bis {e(k4)} Euro", "im Gesetz nicht geregelt",
                f"{e(p1)} bis {e(p2)} Euro im Jahr nach Fläche; bezahlte Nächtigungsabgaben werden abgezogen"),
    "Niederösterreich": (KEIN, KEIN, "im Abgabengesetz nicht gefunden"),
    "Oberösterreich": ("kein eigenes Gesetz gefunden", KEIN, f"{d(oo1)} Euro (bis 50 m²) oder {d(oo2)} Euro im Jahr, plus Zuschlag der Gemeinde bis 150 % oder 200 %"),
    "Salzburg": (f"2026 höchstens {e(sa1)} Euro (bis 40 m²) bis {e(sa2)} Euro (über 220 m²) im Jahr; ab 2027 höchstens {e(sa3)} bis {e(sa4)} Euro",
                 "wie die Zweitwohnung, ab 26 Wochen ohne Wohnsitz; bei Neubauten etwa das Doppelte",
                 f"das {f40}- bis {f131}-Fache der Nächtigungsabgabe samt Beitrag, mindestens die Hälfte davon"),
    "Steiermark": (f"höchstens {e(stm // 100)} Euro je m² im Jahr", "wie die Zweitwohnung, ab 26 Wochen ohne Wohnsitz",
                   "nur für dauernd abgestellte Wohnwagen und Mobilheime: 120 Euro im Jahr (ab 2027 132,20 Euro)"),
    "Tirol": (f"Freizeitwohnsitz: {e(ti1[0])} bis {e(ti1[1])} Euro (bis 30 m²), {e(ti2[0])} bis {e(ti2[1])} Euro (über 250 m²) im Jahr",
              "bis 30 % der Basismiete je m² und Monat, nach sechs Monaten ohne Hauptwohnsitz",
              f"Abgabe je Nacht mal 120, 240 oder 360 nach Fläche: bei {d(260)} Euro {e(tp1)}, {e(tp1 * 2)} oder {e(tp2)} Euro"),
    "Vorarlberg": (f"je m² höchstens {d(vbg[0])}, {d(vbg[1])} oder {d(vbg[2])} Euro nach Gemeinde, höchstens {e(vbj[0])}, {e(vbj[1])} oder {e(vbj[2])} Euro im Jahr (Grundbeträge, jährlich angepasst)",
                   "gilt als Zweitwohnung, wenn mehr als 26 Wochen kein Hauptwohnsitz gemeldet ist", "Gästetaxe als Pauschale möglich; keine, wenn Zweitwohnungsabgabe anfällt"),
    "Wien": (KEIN, KEIN, "im Abgabengesetz nicht gefunden"),
}

# --- Hund -----------------------------------------------------------------------------------------------------------------------
bgl = grenze("burgenland", "gewoehnlich")
bgn = grenze("burgenland", "nutzhund")
kn = grenze("kaernten", "nutzhund")
nn = grenze("niederoesterreich", "nutzhund")
on = grenze("oberoesterreich", "nutzhund")
stg = grenze("steiermark", "gewoehnlich")
stn = grenze("steiermark", "nutzhund")
tn = grenze("tirol", "nutzhund")
for land, soll in (("kaernten", (0, None)), ("oberoesterreich", (0, None))):
    assert grenze(land, "gewoehnlich") == soll, land
assert grenze("niederoesterreich", "gewoehnlich") == ("2 * n", None)
assert grenze("tirol", "gewoehnlich") is None
w_alt, w_neu = zahl(r"hoechstbetrag \.bis2026 1 false = (\d+)"), zahl(r"hoechstbetrag \.ab2027 1 false = (\d+)")
HUND: dict[str, tuple[str, str, str]] = {
    "Burgenland": (f"mindestens {d(bgl[0])} Euro, keine Obergrenze", f"{d(bgn[0])} bis {d(bgn[1])} Euro", "Blinden- und Hilfshunde, Diensthunde des Bundes, Therapiehunde"),
    "Kärnten": ("im Landesgesetz keine Grenze", f"höchstens {e(kn[1])} Euro", "Assistenzhunde, Diensthunde des Bundes"),
    "Niederösterreich": ("mindestens das Doppelte der Abgabe für Berufshunde; für Listen- und auffällige Hunde das Zehnfache", f"höchstens {d(nn[1])} Euro",
                         "Blinden- und Hilfshunde, Diensthunde, bestimmte Nutzhunde, Tierheime"),
    "Oberösterreich": ("im Landesgesetz keine Grenze", f"höchstens {e(on[1])} Euro", "Diensthunde öffentlicher Wachen, Assistenzhunde, Bewachungsunternehmen, Tierheime"),
    "Salzburg": (KEIN, KEIN, "nicht geregelt"),
    "Steiermark": (f"{e(stg[0])} bis {e(stg[1])} Euro; mit Begleithundeprüfung halb, ohne Hundekundenachweis doppelt", f"höchstens {e(stn[1])} Euro",
                   "Dienst-, Forst- und Jagdschutzhunde, Blinden-, Hilfs-, Assistenz- und Therapiehunde, Bewachungsunternehmen, Tierheime"),
    "Tirol": ("im Landesgesetz nicht geregelt", f"höchstens {e(tn[1])} Euro", "Assistenzhunde"),
    "Vorarlberg": (KEIN, KEIN, "nicht geregelt"),
    "Wien": ("Höhe legt die Stadt fest", f"höchstens {d(w_alt)} Euro, ab 2027 {e(w_neu)} Euro", "Blindenführ-, Hilfs- und Therapiehunde, Rettungshunde, Tierheimhunde (3 Jahre) und weitere"),
}

# --- ORF ------------------------------------------------------------------------------------------------------------------------
orf = {land: zahl(rf"orfLandesabgabe \.{land} 1 = some (\d+)") for land in ("burgenland", "kaernten", "steiermark", "tirol")}
beitrag = zahl(r"beitragMonat = (\d+)")
ORFZ = {"Burgenland": (f"{d(orf['burgenland'])} Euro (30 %)",), "Kärnten": (f"{d(orf['kaernten'])} Euro (30 %)",),
        "Steiermark": (f"{d(orf['steiermark'])} Euro",), "Tirol": (f"{d(orf['tirol'])} Euro (20 %)",)}
for land, p in (("burgenland", 30), ("kaernten", 30), ("tirol", 20)):
    assert orf[land] == (beitrag * p + 500) // 1000 * 10, land

# --- Bauen ----------------------------------------------------------------------------------------------------------------------
ka = zahl(r"ooeEinheitssatz \.abwasser false = (\d+)")
kw = zahl(r"ooeEinheitssatz \.wasser false = (\d+)")
es = zahl(r"einheitssatz \.gemeinde none 2026 12 = \.cent (\d+)")
stb = zahl(r"bauEinheitssatz \.geltend = (\d+)")
ktk = (zahl(r"ktnKanalAufschliessung \d+ 100 = \.satzUnzulaessig ∧ GemeindeAbg\.Aufschliessung\.ktnKanalAufschliessung (\d+) 100"), 70)
BAUZ: dict[str, tuple[str, str]] = {
    "Burgenland": ("Erschließungsbeitrag für den Kanal bei unbebautem Bauland", "ein Zehntel der Grundfläche mal Beitragssatz"),
    "Kärnten": ("Aufschließungsbeitrag für Kanal und Wasser; möglich ist auch ein Straßenbeitrag", f"Kanal {d(ktk[1])} bis {d(ktk[0])} Euro, Wasser 0,27 bis 0,54 Euro je m²"),
    "Niederösterreich": ("Aufschließungsabgabe; bei Grenzänderung eine Ergänzung", "Seite eines gleich großen Quadrats mal Bauklassenfaktor mal Einheitssatz der Gemeinde"),
    "Oberösterreich": ("Aufschließungsbeitrag für unbebautes Bauland; Verkehrsflächenbeitrag bei Baubewilligung",
                       f"Kanal {d(ka)} Euro und Wasser {d(kw)} Euro je m²; Straße: 3 m mal Seitenlänge mal {e(es)} Euro, bei Wohnhäusern bis drei Wohnungen 60 % weniger"),
    "Salzburg": ("Beiträge für Straßenbeleuchtung, Gehsteig und Hauptkanal", "Anteil an den Kosten (Beleuchtung ein Viertel, Gehsteig bis zur Hälfte, Kanal ein Viertel) nach Grundstück"),
    "Steiermark": ("Bauabgabe bei der Baubewilligung", f"{d(stb)} Euro je m² Geschoßfläche, Erdgeschoß ganz, die übrigen Geschoße halb"),
    "Tirol": ("Erschließungsbeitrag", "Grundfläche und Baumasse mal Beitragssatz (höchstens 7 % eines vom Land festgesetzten Kostenwerts)"),
    "Vorarlberg": ("möglicher Erschließungsbeitrag für den Kanal", "Bewertungseinheit höchstens ein Zwanzigstel der Grundfläche"),
    "Wien": ("Anliegerbeitrag für die Fahrbahn", "Breite (höchstens 3 bis 6 m je Bauklasse) mal Länge mal Einheitssatz"),
}

SOLL_ZELLEN = [NACHT, ZWEIT, HUND, ORFZ, BAUZ]


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:10]


def tabellen() -> tuple[list[list[str]], str]:
    tab: list[list[str]] = []
    rest: list[str] = []
    drin = False
    for zeile in SEITE.split("\n"):
        if zeile.startswith("|"):
            if not drin:
                tab.append([])
                drin = True
            tab[-1].append(zeile)
        else:
            drin = False
            rest.append(zeile)
    return tab, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [z.strip() for z in zeile.strip().strip("|").split("|")]


def summen() -> tuple[list[str], str]:
    tab, rest = tabellen()
    return [pruefsumme(z) for block in tab for z in block[2:]], pruefsumme(rest)


if "--summen" in sys.argv:
    zs, r = summen()
    print("SOLL_ZEILEN: list[str] = [" + ", ".join(f'"{x}"' for x in zs) + "]")
    print(f'SOLL_REST = "{r}"')
    sys.exit(0)

fehler: list[str] = []
tab, rest = tabellen()
if len(tab) != len(KOEPFE):
    sys.exit(f"FEHLER: {len(tab)} Tabellen statt {len(KOEPFE)}")
for i, (block, kopf, laender, soll) in enumerate(zip(tab, KOEPFE, ZEILEN_LAENDER, SOLL_ZELLEN)):
    if zellen(block[0]) != kopf:
        fehler.append(f"Tabelle {i + 1}: Spaltenköpfe {zellen(block[0])}")
    zeilen = block[2:]
    if [zellen(z)[0] for z in zeilen] != laender:
        fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in zeilen]}")
    for z in zeilen:
        c = zellen(z)
        land = c[0]
        if land not in soll:
            continue
        if len(c) != len(kopf):
            fehler.append(f"Tabelle {i + 1}, {land}: {len(c)} Spalten")
            continue
        for k, erwartet in enumerate(soll[land], start=1):
            if c[k] != erwartet:
                fehler.append(f"Tabelle {i + 1}, {land}, Spalte {kopf[k]}: »{c[k]}« statt »{erwartet}«")

# Links: Moduldateien bestehen, RIS-Adressen nennen im Pfad und im Dateinamen dieselbe Nummer.
for ziel in re.findall(r"\]\(([^)]+)\)", SEITE):
    if ziel.startswith("AustrianLawLean/") and not (ROOT / ziel).is_file():
        fehler.append(f"Modul fehlt: {ziel}")
    if "ris.bka.gv.at" in ziel and not re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/(Landesnormen|Bundesnormen)/([A-Z]{3}\d+)/\2\.html", ziel):
        fehler.append(f"RIS-Adresse ungewöhnlich: {ziel}")

zs, r = summen()
if zs != SOLL_ZEILEN:
    for i, (a, b) in enumerate(zip(zs, SOLL_ZEILEN)):
        if a != b:
            fehler.append(f"Zeilenprüfsumme {i + 1}: {a} statt {b} (nach neuem Lesen am RIS: --summen)")
    if len(zs) != len(SOLL_ZEILEN):
        fehler.append(f"{len(zs)} Zeilen statt {len(SOLL_ZEILEN)}")
if r != SOLL_REST:
    fehler.append(f"Text außerhalb der Tabellen geändert: {r} statt {SOLL_REST}")

if fehler:
    for f in fehler:
        print(f"FEHLER: {f}")
    sys.exit(1)
print(f"OK: Übersicht Abgaben, {len(zs)} Zeilen, {sum(len(v) * len(next(iter(v.values()))) for v in SOLL_ZELLEN)} Zellen")
