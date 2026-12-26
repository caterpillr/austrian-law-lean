#!/usr/bin/env python3
"""Die Seite site/betraege.md gegen das Lean-Modul `Betraege/Uebersicht.lean`.

Jede Tabellenzeile gehört zu einer Definition des Moduls; die Beträge der Zelle müssen die des Satzes `zeile…` sein (der Bau
beweist den Satz). Zusätzlich je Zeile eine Prüfsumme (Text, Verweise, Nummern, Modulpfad) und eine für den übrigen Text.
`--summen` gibt die Prüfsummen aus; wer sie erneuert, hat die Zeile am RIS neu gelesen.

Jährlich (Dezember 2027): im Modul `Jahr` und die Zeilen auf 2027 und 2028 verschieben (neue Werte in den Fachmodulen), die
Seite und hier `JAHRE`, die Zeilen und die Prüfsummen nachziehen."""
import hashlib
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
    ["geringfuegigkeit", "hoechstbeitragsgrundlage", "rezeptgebuehr", "wochengeldSelbstversichert", "selbstversicherung"],
    ["familienbeihilfe", "kinderabsetzbetrag", "schulstartgeld", "mehrkindzuschlag", "kinderbetreuungsgeldKonto",
     "kinderbetreuungsgeldEinkommen", "familienzeitbonus"],
    ["richtsatzAlleinstehend", "richtsatzPaar", "richtsatzKind", "pflegegeldStufe1", "pflegegeldStufe2", "pflegegeldStufe3",
     "pflegegeldStufe4", "pflegegeldStufe5", "pflegegeldStufe6", "pflegegeldStufe7", "angehoerigenbonus"],
    ["tarifgrenze1", "tarifgrenze2", "tarifgrenze3", "tarifgrenze4", "tarifgrenze5", "verkehrsabsetzbetrag", "alleinverdiener",
     "pendlereuro", "familienbonus", "kinderzuschlag"],
    ["existenzminimumMitSonderzahlung", "existenzminimumOhneSonderzahlung", "unterhaltsZuschlag", "hoechstberechnungsgrundlage"],
    ["vignettePkwJahr", "vignetteMotorradJahr", "vignettePkwZehnTage", "vignettePkwEinTag", "reisepass", "personalausweis",
     "orfBeitrag"],
]

SOLL_ZEILEN: list[str] = [
    "39f818f11b", "9d6b42260c", "0e7930a6ec", "7b5b1ada2d", "2240778d6b", "081b384625", "208b4016ff", "5068180419", "11895ea0bd",
    "b0f9d57c7c", "66463fb9f9", "58874b375d", "fdd793e856", "08823af7d2", "620787b1fa", "be5d00d681", "1866f14768", "91845ca49f",
    "959f90148e", "c98eb75e6c", "a4a4ae9547", "8840868c04", "7e062471cb", "ab95f29713", "c8ea1597ee", "166ceeaf1b", "8448d81f9f",
    "569dbb1e67", "0da7ad642f", "9ed5929fb7", "622fe324f9", "85feac046b", "fcac8403b2", "48a16c3e27", "556ebdca12", "c643181e84",
    "8d48d803d9", "bb2e527de3", "34396ebbe0", "4ea6153c9d", "ad76167662", "d2b0749754", "a76a53210f", "428acbe7bf",
]
SOLL_REST = "bfa2f092b2"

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
        if not neu:
            if c[2] != "noch nicht kundgemacht":
                fehler.append(f"{name} {JAHRE[1]}: im Modul nicht kundgemacht, Seite {c[2]!r}")
        elif neu == alt:
            if c[2] != "unverändert":
                fehler.append(f"{name} {JAHRE[1]}: unverändert, Seite {c[2]!r}")
        elif betraege(c[2]) != neu:
            fehler.append(f"{name} {JAHRE[1]}: Seite {betraege(c[2])}, Modul {neu}")
        if "(https://" not in c[3] or "](AustrianLawLean/" not in c[3]:
            fehler.append(f"{name}: Quelle oder Modell fehlt")

for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")


def fliesstext() -> str:
    return re.sub(r"\s+", " ", rest)


def euro(cent: int) -> str:
    e, c = divmod(cent, 100)
    s = f"{e:,}".replace(",", " ")
    return f"{s},{c:02d} €" if c else f"{s} €"


def aus_modul(datei: str, muster: str) -> int:
    return int(re.search(muster, (ROOT / datei).read_text(encoding="utf-8"), re.M | re.S)[1])


PA = "AustrianLawLean/ASVG/Pensionsanpassung2027.lean"
AB = "AustrianLawLean/BPGG/Angehoerigenbonus.lean"
EA = "AustrianLawLean/EStG/Absetzbetraege.lean"
FLIESS_AUS_MODUL = [
    f"bis {euro(aus_modul(PA, r'^def grenze : Nat := (\d+)'))} im Monat steigt sie um 2,95 %, darüber um "
    f"{euro(aus_modul(PA, r'^def fixbetrag : Nat := (\d+)'))}",
    f"bis {euro(aus_modul(AB, r'jahr = 2026 then some (\d+)'))[:-2]} € (2026) bzw. "
    f"{euro(aus_modul(AB, r'jahr = 2027 then some (\d+)'))} (2027)",
    f"höchstens {aus_modul(EA, r'^def betraege2026 .*?partnerGrenze := (\d+)'):,} € (2026)".replace(",", " "),
    f"bzw. {aus_modul(EA, r'^def betraege2027 .*?partnerGrenze := (\d+)'):,} € (2027)".replace(",", " "),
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
