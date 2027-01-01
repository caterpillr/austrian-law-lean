#!/usr/bin/env python3
"""Die Seite site/betraege.md gegen das Lean-Modul `Betraege/Uebersicht.lean`.

Jede Tabellenzeile gehört zu einer Definition des Moduls; die Beträge der Zelle müssen die des Satzes `zeile…` sein (der Bau
beweist den Satz). Zusätzlich je Zeile eine Prüfsumme (Text, Verweise, Nummern, Modulpfad) und eine für den übrigen Text.
`--summen` gibt die Prüfsummen aus; wer sie erneuert, hat die Zeile am RIS neu gelesen.

Jährlich (Dezember 2027): im Modul `Jahr` und die Zeilen auf 2027 und 2028 verschieben (neue Werte in den Fachmodulen), die
Seite und hier `JAHRE`, die Zeilen und die Prüfsummen nachziehen. Dazu prüfen: die Pensionsanpassung 2028 (§ 823 gilt nur 2027),
die Richtsatzregel, die Höchstbeitragsgrundlage 2028 (Zuschlag 1,67 Euro), die Obergrenze der Rezeptgebühr, das Service-Entgelt,
den Kinderzuschlag, Fragen/BetraegeDesJahres, Titel und Stand der Seite, den Satz in UEBERSICHT_GRUPPEN in site/build.py und
die Muster in FLIESS_AUS_MODUL (feste Jahreszahlen)."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/betraege.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Betraege/Uebersicht.lean").read_text(encoding="utf-8")
JAHRE = ["2026", "2027"]
KOPF = f"| Wofür | {JAHRE[0]} | {JAHRE[1]} | Quelle und Modell |"

# Je Tabelle die Definitionen des Moduls in Seitenreihenfolge.
TABELLEN = [
    ["geringfuegigkeit", "hoechstbeitragsgrundlage", "rezeptgebuehr", "wochengeldSelbstversichert", "selbstversicherung",
     "serviceEntgelt", "zuverdienstSchutzfrist", "teilzeitStellen",
     "dienstgeberFreibetrag", "selbstbehaltBehelfe", "rehaZuzahlung", "kovgZuschuss", "essensgutschein", "betriebsveranstaltung", "grundwehrdienst"],
    ["familienbeihilfe", "behinderungszuschlag", "kinderabsetzbetrag", "familienbeihilfeEinkommensgrenze", "schulstartgeld", "mehrkindzuschlag", "kinderbetreuungsgeldKonto",
     "kinderbetreuungsgeldEinkommen", "familienzeitbonus", "schulbeihilfe", "heimbeihilfe", "freifahrtEigenanteil",
     "schulfahrtbeihilfe", "lehrlingsfahrten", "studienbeitrag"],
    ["richtsatzAlleinstehend", "richtsatzPaar", "richtsatzKind", "anteilspensionFrei", "pflegegeldStufe1", "pflegegeldStufe2", "pflegegeldStufe3",
     "pflegegeldStufe4", "pflegegeldStufe5", "pflegegeldStufe6", "pflegegeldStufe7", "angehoerigenbonus",
     "heimgeldSalzburg"],
    ["tarifgrenze1", "tarifgrenze2", "tarifgrenze3", "tarifgrenze4", "tarifgrenze5", "verkehrsabsetzbetrag", "pensionistenabsetzbetrag",
     "alleinverdiener",
     "pendlereuro", "familienbonus", "kinderzuschlag"],
    [],  # Selbständige und kleine Betriebe: nur Beitragszeilen (verify/beitraege/betraege/UGB.json)
    ["existenzminimumMitSonderzahlung", "existenzminimumOhneSonderzahlung", "unterhaltsZuschlag", "hoechstberechnungsgrundlage"],
    ["vignettePkwJahr", "vignetteMotorradJahr", "vignettePkwZehnTage", "vignettePkwEinTag", "zulassungKostenersatz", "importEintragung", "auslaufmodellAusnahme", "reisepass", "personalausweis",
     "orfBeitrag", "telefonzuschuss", "fuehrerscheinGutachten", "verkehrspsychologie", "fuehrerscheinPruefung", "fuehrerscheinVerlaengerung", "verkehrscoaching"],
    ["zwangsgeld"],
]

# Zeilen, deren leere Liste für 2027 „entfällt“ heißt statt „noch nicht kundgemacht“.
ENTFAELLT = {"dienstgeberFreibetrag"}

SOLL_ZEILEN: list[str] = [
    "39c83ead69", "9d6b42260c", "0e7930a6ec", "7b5b1ada2d", "2240778d6b", "ae60bc1f8e", "526bc904bb", "56da1c3c68", "02df861663", "b4fbe4913a",
    "ba9519c44c", "6320d9b826", "aaaef73623", "7056726383", "aa6d92fa35", "081b384625", "aa08940b8b", "208b4016ff", "c3cf9e8ae4", "08b3e626b1",
    "11895ea0bd", "b0f9d57c7c", "66463fb9f9", "58874b375d", "7518034072", "2a17896203", "f2bd98b539", "2190601534", "fda805ecfd", "3e0b5b241b",
    "236cb3f080", "351d81e15f", "60ae71b3fa", "31e0e83a02", "be5d00d681", "44922f5790", "f55d95d4e0", "59da10bed0", "5ce01a88aa", "e355d6d2e4",
    "fcc89771ba", "7e062471cb", "100473f9b2", "ab95f29713", "c8ea1597ee", "166ceeaf1b", "8448d81f9f", "569dbb1e67", "0da7ad642f", "c68693f0b3",
    "9ed5929fb7", "622fe324f9", "85feac046b", "aeffd2366d", "48a16c3e27", "556ebdca12", "c643181e84", "e5dc9496d8", "672463859c", "633e425a49",
    "d0563c9adf", "9cded0eae3", "194ef71b08", "3be162cc9c", "3f9c3e253a", "5aee6ebeb8", "9be4dec626", "eb09d4f20f", "4d103fb2c3", "af2093303b",
    "0e88b805e2", "a9c62428af", "44224c8151", "0ebba49d96", "4c033f1489",
]
SOLL_REST = "47eeeaa5d5"

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def liste(text: str) -> list[int]:
    return [int(x) for x in text.split(",") if x.strip()]


modul = {}
for name, a, b in re.findall(r"^theorem zeile\w+ : (\w+) \.j2026 = \[([\d, ]*)\] ∧ \1 \.j2027 = \[([\d, ]*)\] := by decide$", MODUL, re.M):
    modul[name] = (liste(a), liste(b))


def betraege(zelle: str) -> list[int]:
    """Alle Eurobeträge der Zelle in Cent, in Reihenfolge."""
    aus = []
    for euro, cent in re.findall(r"(?<![\d,])(\d{1,3}(?: \d{3})+|\d+)(?:,(\d\d))? €", zelle):
        aus.append(100 * int(euro.replace(" ", "")) + int(cent or 0))
    return aus


def zerlegen() -> tuple[list[list[str]], str]:
    tabellen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if z == KOPF:
            tabellen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if z.startswith("|---"):
                rest.append(z)
            else:
                tabellen[-1].append(z)
        else:
            drin = False
            rest.append(z)
    return tabellen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


tab, rest = zerlegen()
if [len(t) for t in tab] != [len(t) for t in TABELLEN]:
    fehler.append(f"Zeilen je Tabelle {[len(t) for t in tab]} statt {[len(t) for t in TABELLEN]}")
if sorted(modul) != sorted(n for t in TABELLEN for n in t):
    fehler.append("Sätze `zeile…` des Moduls und TABELLEN passen nicht zusammen: "
                  f"{sorted(set(modul) ^ {n for t in TABELLEN for n in t})}")

for zeilen, namen in zip(tab, TABELLEN):
    for z, name in zip(zeilen, namen):
        c = zellen(z)
        if len(c) != 4 or name not in modul:
            fehler.append(f"{name}: Zeile ohne 4 Spalten oder ohne Satz")
            continue
        alt, neu = modul[name]
        if betraege(c[1]) != alt:
            fehler.append(f"{name} {JAHRE[0]}: Seite {betraege(c[1])}, Modul {alt}")
        if not neu and name in ENTFAELLT:
            if c[2] != "entfällt":
                fehler.append(f"{name} {JAHRE[1]}: im Modul entfallen, Seite {c[2]!r}")
        elif not neu:
            if c[2] != "noch nicht kundgemacht":
                fehler.append(f"{name} {JAHRE[1]}: im Modul nicht kundgemacht, Seite {c[2]!r}")
        elif neu == alt:
            if c[2] != "unverändert":
                fehler.append(f"{name} {JAHRE[1]}: unverändert, Seite {c[2]!r}")
        elif betraege(c[2]) != neu:
            fehler.append(f"{name} {JAHRE[1]}: Seite {betraege(c[2])}, Modul {neu}")
        if "(https://" not in c[3] or "](AustrianLawLean/" not in c[3]:
            fehler.append(f"{name}: Quelle oder Modell fehlt")

# Hinweis (kein Fehler): Die verlinkte Fassung hat laut stand/ eine kundgemachte Nachfolgerin; vor dem Jahreswechsel prüfen, ob sie
# bis Ende 2027 gilt (das Ende steht nicht in stand/).
NACHFOLGER = {e["dokumentnummer"]: e["bekannt"] for f in (ROOT / "stand").glob("*.json")
              for e in json.loads(f.read_text(encoding="utf-8")).get("normen", []) if e.get("bekannt")}
for nor in dict.fromkeys(re.findall(r"/(NOR\d+)\.html", SEITE)):
    if nor in NACHFOLGER:
        print(f"HINWEIS: {nor} hat eine kundgemachte Nachfolgerin {', '.join(NACHFOLGER[nor])}: Laufzeit prüfen")

for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")


def fliesstext() -> str:
    return re.sub(r"\s+", " ", rest)


def euro(cent: int) -> str:
    e, c = divmod(cent, 100)
    s = f"{e:,}".replace(",", " ")
    return f"{s},{c:02d} €" if c else f"{s} €"


def dezimal(zahl: int, stellen: int) -> str:
    """Ganze Zahl als Dezimalzahl mit Komma, ohne Nullen am Ende (295, 2 -> 2,95)."""
    e, rest = divmod(zahl, 10 ** stellen)
    r = f"{rest:0{stellen}d}".rstrip("0") if stellen else ""
    return f"{e},{r}" if r else str(e)


def aus_modul(datei: str, muster: str) -> int:
    return int(re.search(muster, (ROOT / datei).read_text(encoding="utf-8"), re.M | re.S)[1])


PA = "AustrianLawLean/ASVG/Pensionsanpassung2027.lean"
BG = "AustrianLawLean/ASVG/Beitragsgrundlage.lean"
RG = "AustrianLawLean/ASVG/RezeptgebuehrAufwertung.lean"
KB = "AustrianLawLean/KBGG/Kinderbetreuungsgeld.lean"
MK = "AustrianLawLean/FLAG/Mehrkindzuschlag.lean"
AN = "AustrianLawLean/BPGG/Anpassung.lean"
AB = "AustrianLawLean/BPGG/Angehoerigenbonus.lean"
EA = "AustrianLawLean/EStG/Absetzbetraege.lean"
FLIESS_AUS_MODUL = [
    f"bis {euro(aus_modul(PA, r'^def grenze : Nat := (\d+)'))} im Monat steigt sie um {dezimal(aus_modul(PA, r'^def satzHundertstelProzent : Nat := (\d+)'), 2)} %, darüber um "
    f"{euro(aus_modul(PA, r'^def fixbetrag : Nat := (\d+)'))}",
    f"bis {euro(aus_modul(AB, r'jahr = 2026 then some (\d+)'))[:-2]} € (2026) bzw. "
    f"{euro(aus_modul(AB, r'jahr = 2027 then some (\d+)'))} (2027)",
    f"höchstens {aus_modul(EA, r'^def betraege2026 .*?partnerGrenze := (\d+)'):,} € (2026)".replace(",", " "),
    f"bzw. {aus_modul(EA, r'^def betraege2027 .*?partnerGrenze := (\d+)'):,} € (2027)".replace(",", " "),
    f"Richtsätze 2027** steigen nach einer eigenen Regel um {dezimal(aus_modul(BG, r'^def richtsatzFaktor2027 : Nat := (\d+)') - 1000, 1)} %",
    f"(BGBl. II 386/2026, {dezimal(aus_modul(BG, r'^def aufwertungszahl2027 : Nat := (\d+)'), 3)})",
    f"(BGBl. II 308/2026, {dezimal(aus_modul(AN, r'\(2027, (\d+)\)\]\.lookup'), 3)})",
    f"Konto {aus_modul(KB, r'^def zuverdienstgrenzeKontoEuro : Nat := (\d+)'):,} € im Jahr".replace(",", " "),
    f"einkommensabhängigen {aus_modul(KB, r'^def zuverdienstgrenzeEaeEuro : Nat := (\d+)'):,} €".replace(",", " "),
    f"höchstens {euro(aus_modul(MK, r'^def einkommensgrenzeCent : Nat := (\d+)'))} betrug",
    f"bis {dezimal(aus_modul(RG, r'obergrenzeHunderttausendstel : Nat → Option Nat.*?\| 2026 => some (\d+)'), 3)} % (2027: "
    f"{dezimal(aus_modul(RG, r'obergrenzeHunderttausendstel : Nat → Option Nat.*?\| 2027 => some (\d+)'), 3)} %)",
]
for satz in FLIESS_AUS_MODUL:
    if satz not in fliesstext():
        fehler.append(f"Fließtext weicht vom Modul ab, erwartet: {satz!r}")

ist = [pruefsumme(z) for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print(pruefsumme(rest))
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
fehler += [f"{n}: Zeile geändert" for n, a, b in zip([n for t in TABELLEN for n in t], ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
