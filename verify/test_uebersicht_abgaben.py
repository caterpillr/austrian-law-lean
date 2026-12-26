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
ORF = ["Burgenland", "Kärnten", "Steiermark", "Tirol"]
KOEPFE = [
    ["Land", "Abgabe und Betrag je Nacht", "Wegen des Alters frei", "Gesetz und Modell"],
    ["Land", "Abgabe auf die Zweitwohnung, je Jahr", "Leere Wohnung", "Gesetz und Modell"],
    ["Land", "Wer zahlt", "Betrag je Jahr", "Gesetz und Modell"],
    ["Land", "Erster Hund (Haushund), je Jahr", "Wach- und Berufshunde, je Jahr", "Befreit", "Gesetz und Modell"],
    ["Land", "Zusätzlich je Monat und ORF-Beitrag", "Gesetz und Modell"],
    ["Land", "Was verlangt wird", "Wovon es abhängt", "Gesetz und Modell"],
]
ZEILEN_LAENDER = [LAENDER, LAENDER, LAENDER, LAENDER, ORF, LAENDER]

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge. Wer eine Zeile ändert, ändert sie hier mit (nach neuem Lesen am RIS).
SOLL_ZEILEN: list[str] = ["37e8afa320", "9e1783e524", "5846922187", "b9b83108a4", "66723ca039", "06c83909f8", "1c39899039", "90771f4a8a", "8a5bd74550", "3dedb4cb1d", "7eb577a936", "f110d96dfc", "68aee7cc2a", "056d5df0f3", "53a4fc045a", "096fc4cafe", "125c979f4d", "f28b1a7e69", "c678cbd68b", "9cf2ccda48", "4a1b2864ef", "7584f709d3", "ba11ed535d", "e5d105626d", "88a5665071", "fab21b669c", "009381e61d", "2e86d70080", "cf4b60efc2", "9201937096", "205908b2c0", "0ce62f1429", "a14198eef6", "3010fabd98", "c7976c7104", "4bd6c00df0", "e35f07b189", "8ce3b465cf", "1733c0aef4", "0a387e5a25", "a2906f4891", "08a69ae8c9", "e1642f1234", "150d0a333a", "c39b4c3e48", "384f92bad2", "a7db96ed84", "9b25e31601", "e73e7aca6f"]
# SHA-256 des Textes außerhalb der Tabellen.
SOLL_REST = "57e7586479"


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


def alterstext(land: str) -> str:
    m = re.search(rf"abgabe \.{land}\)\.altersgrenze = \.(\w+) ?(\d*)", MODUL)
    if not m:
        sys.exit(f"FEHLER: Altersgrenze {land} fehlt")
    art, n = m.group(1), int(m.group(2) or 0)
    if art == "unterVollendetem":
        return f"unter {n}"
    if art == "bisEndeKalenderjahr":
        return f"bis Ende des Jahres mit dem {n}. Geburtstag"
    return "keine Altersgrenze; frei sind Minderjährige bei Schulbesuch, Ausbildung oder in Jugendherbergen"


def rahmen(land: str, art: str, f: str, s: str, wohnung: str) -> tuple[int, int]:
    m = re.search(rf"rahmen \.{land} \.{art} \.{f} \.{s} {re.escape(wohnung)} = \.rahmen ⟨(\d+), (\d+)⟩", MODUL)
    if not m:
        sys.exit(f"FEHLER: Rahmen {land} {art} {f} {wohnung} fehlt")
    return int(m.group(1)), int(m.group(2))


def grenze(land: str, art: str) -> tuple[int | str, int | None] | None:
    m = re.search(rf"grenze \.{land} \.{art} 1 (?:0|n) = (none|some ⟨([^,⟩]+), (none|some \d+)⟩)", MODUL)
    if not m:
        sys.exit(f"FEHLER: Grenze {land} {art} fehlt")
    if m.group(1) == "none":
        return None
    mn, mx = m.group(2), m.group(3)
    return (mn if mn == "2 * n" else int(mn)), None if mx == "none" else int(mx[5:])


WORTE = {"blindenOderHilflose": "Blinden- und Hilfshunde", "assistenz": "Assistenzhunde", "therapie": "Therapiehunde",
         "diensthundBund": "Diensthunde des Bundes", "diensthundOeffentlich": "Diensthunde öffentlicher Wachen",
         "forstJagdschutz": "Forst- und Jagdschutzhunde", "bewachungsunternehmen": "Bewachungsunternehmen", "tierheim": "Tierheime",
         "sonstigerNutzhundNoe": "bestimmte Nutzhunde", "rettungshund": "Rettungshunde", "tierheimUebernahme": "Hunde aus dem Tierheim (3 Jahre)"}
WEITERE = {"tierschutzverein", "tierhaendler", "verwaltung", "voelkerrecht"}


def befreit(funktion: str) -> str:
    """Die Befreiungsgründe aus dem Satz `hund_befreiungen` als Zelle."""
    m = re.search(rf"{re.escape(funktion)} = \[([^\]]*)\]", MODUL)
    if not m:
        sys.exit(f"FEHLER: Befreiungen {funktion} fehlen")
    gruende = [g.strip().lstrip(".") for g in m.group(1).split(",")]
    unbekannt = [g for g in gruende if g not in WORTE and g not in WEITERE]
    if unbekannt:
        sys.exit(f"FEHLER: Befreiungsgrund ohne Wort: {unbekannt}")
    text = ", ".join(WORTE[g] for g in gruende if g in WORTE)
    return text + (" und weitere" if any(g in WEITERE for g in gruende) else "")


# --- Übernachten ---------------------------------------------------------------------------------------------------------------
NACHT: dict[str, tuple[str, str]] = {}
kb, kc = nacht("kaernten", 202612, "beherbergung"), nacht("kaernten", 202612, "camping")
n26, k26 = nacht("niederoesterreich", 202612, "beherbergung")[1], nacht("niederoesterreich", 202612, "kurortgemeinde")[1]
n27, k27 = nacht("niederoesterreich", 202701, "beherbergung")[1], nacht("niederoesterreich", 202701, "kurortgemeinde")[1]
assert zahl(r"niederoesterreich 202612 \.beherbergung\)\.map \(·\.erhoehungsfaktor\) = some (\d+)") == 2
assert zahl(r"oberoesterreich 202612 \.beherbergung\)\.map \(·\.erhoehungsfaktor\) = some (\d+)") == 3
s1, s2 = nacht("salzburg", 202612, "beherbergung"), nacht("salzburg", 202612, "hoehereOrtsklasse")
mob27 = nacht("salzburg", 202705, "beherbergung")[2]
mind = zahl(r"mindestProzent\) = some (\d+)")
st, sc, sh = (nacht("steiermark", 202612, k)[1] for k in ("beherbergung", "camping", "schutzhuette"))
tmax = zahl(r"erhoehungAbsolut\) = some (\d+)")
w1, w2 = zahl(r"wienSatz 202612 = (\d+)"), zahl(r"wienSatz 202707 = (\d+)")
RIS = "https://www.ris.bka.gv.at/Dokumente/Landesnormen"
for land, abgabe in (
    ("Burgenland", f"Ortstaxe: {d(nacht('burgenland', 202612, 'beherbergung')[0])} Euro (wertgesichert)"),
    ("Kärnten", f"Aufenthaltsabgabe samt Beitrag: {d(kb[1])} plus {d(kb[2])} Euro; Camping mit eigener Unterkunft {d(kc[1])} plus {d(kc[2])} Euro"),
    ("Niederösterreich", f"{d(n26)} Euro, in Kurorten {d(k26)} (2027: {d(n27)} und {d(k27)}); durch Verordnung des Landes bis zum Doppelten"),
    ("Oberösterreich", f"{d(nacht('oberoesterreich', 202612, 'beherbergung')[1])} Euro, in vielen Tourismusgemeinden mehr ([Beispiel]({RIS}/LOO40026868/LOO40026868.html))"),
    ("Salzburg", f"der Ort legt fest: höchstens {d(s1[0])} oder {d(s2[0])} Euro, mindestens {mind} % davon; plus {d(s1[2])} Euro Mobilitätsbeitrag (ab Mai 2027 {d(mob27)} Euro)"),
    ("Steiermark", f"{d(st)} Euro; Camping {d(sc)}, Schutzhütten {d(sh)} Euro"),
    ("Tirol", f"{d(nacht('tirol', 202612, 'beherbergung')[0])} Euro, in vielen Tourismusverbänden mehr, bis {e(tmax)} Euro "
              "([Beispiel](https://ogd.ris.bka.gv.at/Dokumente/Vbl/VBL_TI_LR_20260318_20/VBL_TI_LR_20260318_20.html))"),
    ("Vorarlberg", f"die Gemeinde legt fest; Ausgangswert für die Obergrenze {d(nacht('vorarlberg', 202612, 'beherbergung')[0])} Euro, seither jährlich angepasst und heute höher"),
    ("Wien", f"Ortstaxe: {w1} % des Entgelts ohne Umsatzsteuer und Frühstück, ab Juli 2027 {w2} %"),
):
    NACHT[land] = (abgabe, alterstext({"Kärnten": "kaernten", "Niederösterreich": "niederoesterreich", "Oberösterreich": "oberoesterreich"}.get(land, land.lower())))

# --- Zweitwohnung ---------------------------------------------------------------------------------------------------------------
k1, k2 = (rahmen("kaernten", "zweitwohnsitz", "stichtag2026", "geltend", f"(wohnung {q})")[1] for q in (30, 91))
k3, k4 = (rahmen("kaernten", "zweitwohnsitz", "ab2027", "geltend", f"(wohnung {q})")[1] for q in (30, 91))
sa1, sa2 = (rahmen("salzburg", "zweitwohnsitz", "stichtag2026", "geltend", f"(wohnung {q})")[1] for q in (40, 221))
sa3, sa4 = (rahmen("salzburg", "zweitwohnsitz", "ab2027", "geltend", f"(wohnung {q})")[1] for q in (40, 221))
neubau = rahmen("salzburg", "leerstand", "stichtag2026", "geltend", "⟨40, 12, true, .a, none⟩")[1]
assert neubau == 2 * rahmen("salzburg", "leerstand", "stichtag2026", "geltend", "(wohnung 40)")[1]
stm = rahmen("steiermark", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 100)")[1]
ti1 = rahmen("tirol", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 30)")
ti2 = rahmen("tirol", "zweitwohnsitz", "stichtag2026", "geltend", "(wohnung 251)")
miete = rahmen("tirol", "leerstand", "stichtag2026", "geltend", "⟨65, 12, false, .a, some 1000⟩")[1] * 100 // (65 * 1000 * 12)
vbg = [zahl(rf"vbgJeQm \.{k} = (\d+)") for k in "abc"]
vbj = [zahl(rf"vbgJahr \.{k} = (\d+)") for k in "abc"]
KEIN = "kein Landesgesetz gefunden"
ZWEIT: dict[str, tuple[str, str]] = {
    "Burgenland": (KEIN, KEIN),
    "Kärnten": (f"2026 höchstens {d(k1)} bis {d(k2)} Euro nach Fläche; 2027 höchstens {e(k3)} bis {e(k4)} Euro", "im Gesetz nicht geregelt"),
    "Niederösterreich": (KEIN, KEIN),
    "Oberösterreich": (KEIN, KEIN),
    "Salzburg": (f"2026 höchstens {e(sa1)} bis {e(sa2)} Euro (2027: {e(sa3)} bis {e(sa4)}) nach Fläche; nur halb so viel, wenn auch die Pauschale anfällt",
                 "bei mehr als 26 Wochen ohne Wohnsitz wie die Zweitwohnung; im Neubau etwa doppelt"),
    "Steiermark": (f"höchstens {e(stm // 100)} Euro je m²", "bei mehr als 26 Wochen ohne Wohnsitz wie die Zweitwohnung"),
    "Tirol": (f"Freizeitwohnsitz: {e(ti1[0])} bis {e(ti1[1])} Euro (bis 30 m²), {e(ti2[0])} bis {e(ti2[1])} Euro (über 250 m²)",
              f"nach sechs Monaten ohne Hauptwohnsitz; bis {miete} % der Basismiete je m² und Monat"),
    "Vorarlberg": (f"je m² nach Gemeinde, Ausgangsgrenzen {d(vbg[0])}, {d(vbg[1])} oder {d(vbg[2])} Euro (im Jahr {e(vbj[0])}, {e(vbj[1])}, {e(vbj[2])}); seither jährlich angepasst, heute höher",
                   "wie die Zweitwohnung bei mehr als 26 Wochen ohne Hauptwohnsitz; viele Ausnahmen"),
    "Wien": (KEIN, KEIN),
}

# --- Pauschale ------------------------------------------------------------------------------------------------------------------
oof1, oof2 = zahl(r"ooeFaktor 50 = (\d+)"), zahl(r"ooeFaktor 51 = (\d+)")
ooz1, ooz2 = zahl(r"ooeZuschlagProzent 50 = (\d+)"), zahl(r"ooeZuschlagProzent 51 = (\d+)")
ort = zahl(r"ooeOrtstaxe 202612 none = some (\d+)")
assert zahl(r"ooePauschale 50 260 = (\d+)") == oof1 * ort and zahl(r"ooePauschale 51 260 = (\d+)") == oof2 * ort
b1, b2 = zahl(r"bgldPauschale 2026 1 100 true = \.betrag (\d+)"), zahl(r"bgldPauschale 2026 1 101 true = \.betrag (\d+)")
bm = zahl(r"bgldMobilie 2026 1 = \.betrag (\d+)")
p1, p2 = zahl(r"kaerntenPauschale 30 = (\d+)"), zahl(r"kaerntenPauschale 91 = (\d+)")
f40, f131 = zahl(r"sbgFaktor 40 = (\d+)"), zahl(r"sbgFaktor 131 = (\d+)")
stp = zahl(r"stmkPauschale 202612 = \(\d+, some (\d+)\)")
stp27 = zahl(r"stmkPauschale 202701 = \(\d+, some (\d+)\)")
nae = [zahl(rf"tirolNaechte {q} = (\d+)") for q in (30, 31, 101)]
tp1, tp2 = zahl(r"tirolPauschale 30 260 0 = (\d+)"), zahl(r"tirolPauschale 101 260 0 = (\d+)")
PAUSCHALE: dict[str, tuple[str, str]] = {
    "Burgenland": ("Eigentümer, nur auf Flächen für Erholung oder Tourismus", f"2026: {e(b1)} Euro bis 100 m², sonst {e(b2)}; Mobilheime und Boote über 6 m: {e(bm)} Euro"),
    "Kärnten": ("Eigentümer der Ferienwohnung", f"ab 2027 {e(p1)} bis {e(p2)} Euro nach Fläche; bezahlte Abgaben der Gäste werden abgezogen"),
    "Niederösterreich": ("nicht gefunden", "im Abgabengesetz nicht gefunden"),
    "Oberösterreich": ("Eigentümer, wenn mehr als 26 Wochen ohne Hauptwohnsitz und zur Freizeit genutzt",
                       f"{oof1}- (bis 50 m²) oder {oof2}-mal die Ortstaxe des Ortes; Zuschlag der Gemeinde bis {ooz1} oder {ooz2} %"),
    "Salzburg": ("Eigentümer oder dauernder Nutzer", f"das {f40}- bis {f131}-Fache der Nächtigungsabgabe samt Beitrag nach Fläche, mindestens die Hälfte davon"),
    "Steiermark": ("wer einen Wohnwagen oder ein Mobilheim dauernd abstellt", f"{e(stp)} Euro (ab 2027 {d(stp27)} Euro)"),
    "Tirol": ("wer über den Freizeitwohnsitz verfügt", f"Abgabe je Nacht mal {nae[0]}, {nae[1]} oder {nae[2]} nach Fläche; bei {d(ort)} Euro {e(tp1)} bis {e(tp2)} Euro"),
    "Vorarlberg": ("wer die Wohnung innehat", "Gästetaxe kann pauschal festgesetzt werden; nicht, wenn eine Zweitwohnungsabgabe anfällt"),
    "Wien": ("nicht gefunden", "im Abgabengesetz nicht gefunden"),
}

# --- Hund -----------------------------------------------------------------------------------------------------------------------
bgl, bgn = grenze("burgenland", "gewoehnlich"), grenze("burgenland", "nutzhund")
kn, nn, on = (grenze(x, "nutzhund") for x in ("kaernten", "niederoesterreich", "oberoesterreich"))
stg, stn, tn = grenze("steiermark", "gewoehnlich"), grenze("steiermark", "nutzhund"), grenze("tirol", "nutzhund")
for land, soll in (("kaernten", (0, None)), ("oberoesterreich", (0, None))):
    assert grenze(land, "gewoehnlich") == soll, land
assert grenze("niederoesterreich", "gewoehnlich") == ("2 * n", None)
assert grenze("tirol", "gewoehnlich") is None
w1a, w2a = zahl(r"hoechstbetrag \.bis2026 1 false = (\d+)"), zahl(r"hoechstbetrag \.bis2026 2 false = (\d+)")
w1n, w2n = zahl(r"hoechstbetrag \.ab2027 1 false = (\d+)"), zahl(r"hoechstbetrag \.ab2027 2 false = (\d+)")
wl = zahl(r"hoechstbetrag \.ab2027 1 true = (\d+)")
# Salzburg und Vorarlberg: keine Befreiung aus einem Landesgesetz (leere Liste im Modul); die Zelle stützt sich auf § 17 Abs 3 Z 2 FAG 2024.
for leer in ("salzburg", "vorarlberg"):
    assert f"befreiungen .{leer} = []" in MODUL, leer
FAG_ASSISTENZ = "Assistenzhunde"
HUND: dict[str, tuple[str, str, str]] = {
    "Burgenland": (f"mindestens {d(bgl[0])} Euro, keine Obergrenze", f"{d(bgn[0])} bis {d(bgn[1])} Euro", befreit("befreiungen .burgenland")),
    "Kärnten": ("im Landesgesetz keine Grenze", f"höchstens {e(kn[1])} Euro", befreit("befreiungen .kaernten")),
    "Niederösterreich": ("mindestens das Doppelte der Abgabe für Berufshunde; Listen- und auffällige Hunde mindestens das Zehnfache", f"höchstens {d(nn[1])} Euro",
                         befreit("befreiungen .niederoesterreich")),
    "Oberösterreich": ("im Landesgesetz keine Grenze", f"höchstens {e(on[1])} Euro", befreit("befreiungen .oberoesterreich")),
    "Salzburg": (KEIN, KEIN, FAG_ASSISTENZ),
    "Steiermark": (f"{e(stg[0])} bis {e(stg[1])} Euro; doppelt, wenn ein verlangter Hundekundenachweis fehlt", f"höchstens {e(stn[1])} Euro",
                   befreit("befreiungen .steiermark")),
    "Tirol": ("im Landesgesetz nicht geregelt", f"höchstens {e(tn[1])} Euro", befreit("befreiungen .tirol")),
    "Vorarlberg": (KEIN, KEIN, FAG_ASSISTENZ),
    "Wien": ("Höhe legt die Stadt fest", f"höchstens {d(w1a)} Euro, weitere je {e(w2a)} Euro; ab 2027 {e(w1n)} und {e(w2n)}, Listenhunde {e(wl)} Euro",
             befreit("HAG.Hundeabgabe.befreiungenVerordnung")),
}

# --- ORF ------------------------------------------------------------------------------------------------------------------------
orf = {land: zahl(rf"orfLandesabgabe \.{land} 1 = some (\d+)") for land in ("burgenland", "kaernten", "steiermark", "tirol")}
beitrag = zahl(r"beitragMonat = (\d+)")
ORFZ = {"Burgenland": (f"{d(orf['burgenland'])} Euro (30 %)",), "Kärnten": (f"{d(orf['kaernten'])} Euro (30 %)",),
        "Steiermark": (f"{d(orf['steiermark'])} Euro",), "Tirol": (f"{d(orf['tirol'])} Euro (20 %)",)}
for land, p in (("burgenland", 30), ("kaernten", 30), ("tirol", 20)):
    assert orf[land] == (beitrag * p + 500) // 1000 * 10, land


# --- Bauen ----------------------------------------------------------------------------------------------------------------------
def grenzen(funktion: str) -> tuple[int, int]:
    """Kleinster und größter zulässiger Satz: die beiden `.betrag`-Zeilen, die je einen unzulässigen Nachbarn haben."""
    gut = [int(x) for x in re.findall(rf"{funktion} (\d+) 100 = \.betrag", MODUL)]
    schlecht = [int(x) for x in re.findall(rf"{funktion} (\d+) 100 = \.satzUnzulaessig", MODUL)]
    if len(gut) != 2 or schlecht != [gut[0] - 1, gut[1] + 1]:
        sys.exit(f"FEHLER: Grenzen {funktion}: zulässig {gut}, unzulässig {schlecht}")
    return gut[0], gut[1]


ka = zahl(r"ooeEinheitssatz \.abwasser false = (\d+)")
kw = zahl(r"ooeEinheitssatz \.wasser false = (\d+)")
es = zahl(r"einheitssatz \.gemeinde none 2026 12 = \.cent (\d+)")
stb = zahl(r"bauEinheitssatz \.geltend = (\d+)")
kan, was = grenzen("ktnKanalAufschliessung"), grenzen("ktnWasserAufschliessung")
tsatz = zahl(r"tirolSatz 100000 (\d+) = some") // 10
zwanzigstel = 1000 // zahl(r"vbgBewertungseinheitPasst 1000 (\d+) = true")
assert zahl(r"bgldKanalErschliessung 1000 100 = (\d+)") == 1000 * 100 // 10
wb1, wb4 = zahl(r"wienHoechstBreiteCm 1 = (\d+)"), zahl(r"wienHoechstBreiteCm 4 = (\d+)")
assert zwanzigstel == 20
BAUZ: dict[str, tuple[str, str]] = {
    "Burgenland": ("Erschließungsbeitrag für den Kanal bei unbebautem Bauland", "ein Zehntel der Grundfläche mal Beitragssatz; nur bis 30 m vom Sammelkanal"),
    "Kärnten": ("Aufschließungsbeitrag für Kanal und Wasser; möglich auch ein Straßenbeitrag", f"Kanal {d(kan[0])} bis {d(kan[1])}, Wasser {d(was[0])} bis {d(was[1])} Euro je m²"),
    "Niederösterreich": ("Aufschließungsabgabe; bei Grenzänderung eine Ergänzung", "Grundfläche, Bauklassenkoeffizient und Einheitssatz der Gemeinde"),
    "Oberösterreich": ("Aufschließungsbeitrag für unbebautes Bauland; Verkehrsflächenbeitrag bei Baubewilligung",
                       f"Kanal {d(ka)}, Wasser {d(kw)} Euro je m²; Straße nach Grundfläche und Einheitssatz (Land {e(es)} Euro; in der Gemeinde kann ein anderer Satz gelten)"),
    "Salzburg": ("Beiträge für Straßenbeleuchtung, Gehsteig und Hauptkanal", "Anteil an den Kosten nach Grundstücksgröße"),
    "Steiermark": ("Bauabgabe bei der Baubewilligung", f"{d(stb)} Euro je m² Geschoßfläche; Erdgeschoß ganz, die übrigen Geschoße halb"),
    "Tirol": ("Erschließungsbeitrag bei Neubau oder Vergrößerung", f"Grundfläche und Baumasse; Satz der Gemeinde höchstens {tsatz} % eines Kostenwerts des Landes"),
    "Vorarlberg": ("möglicher Erschließungsbeitrag für den Kanal", "zählende Fläche (höchstens ein Zwanzigstel der Grundfläche) mal Beitragssatz"),
    "Wien": ("Anliegerbeitrag beim ersten Anbau", f"Länge der Front, Fahrbahnbreite (höchstens {e(wb1)} bis {e(wb4)} m je Bauklasse) und Einheitssatz"),
}

SOLL_ZELLEN = [NACHT, ZWEIT, PAUSCHALE, HUND, ORFZ, BAUZ]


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
    if "ris.bka.gv.at" in ziel and not re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/(Landesnormen|Bundesnormen|Gemeinderecht)/([A-Z0-9_]+)/\2\.(html|pdf)", ziel) and not re.fullmatch(
            r"https://ogd\.ris\.bka\.gv\.at/Dokumente/Vbl/([A-Z0-9_]+)/\1\.html", ziel):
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
