#!/usr/bin/env python3
"""Die Seite site/gerichte.md gegen das Lean-Modul `Gerichte/Uebersicht.lean` (erste und nächste Instanz je Zeile), gegen die
Gerichtsliste site/gerichte.json und gegen die hier festgehaltenen Prüfsummen (jede Tabellenzeile, der Text außerhalb der Tabellen,
die Liste)."""
import collections
import glob
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/gerichte.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Gerichte/Uebersicht.lean").read_text(encoding="utf-8")
LISTE = (ROOT / "site/gerichte.json").read_text(encoding="utf-8")

# Die Zeilen der vier Tabellen in Seitenreihenfolge; None: Zeile ohne Wert im Modul.
ZEILEN = [
    ["geld_bis", "geld_ueber", "miete", "wohnungseigentum", "grenze_besitz", "ehe", "obsorge", "erwachsenenvertretung", "unterhalt",
     "verlassenschaft"],
    ["arbeit", "sozial", "firmenstreit_bis", "firmenstreit_ueber", "grundbuch", "firmenbuch", "privatkonkurs", "unternehmensinsolvenz",
     "pfaendung"],
    ["straf_bg", "straf_einzelrichter", "straf_schoeffen", "straf_geschworene", None],
    ["verkehrsstrafe", "gemeindebescheid", "bundesbescheid", "steuerbescheid", None],
]
KOPF = "| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |"

# Wie jede Stelle des Moduls in einer Zelle heißt. Ein Name, den das Modul nicht nennt, darf in der Zelle nicht stehen.
NAMEN = {
    "bg": r"Bezirksgericht(?! für Handelssachen)", "bghs": r"Bezirksgericht für Handelssachen", "lg": r"(?<![\wäöü-])Landesgericht",
    "hg": r"Handelsgericht", "asg": r"Arbeits- und Sozialgericht", "olg": r"Oberlandesgericht", "ogh": r"Oberster Gerichtshof",
    "lgEinzelrichter": r"Einzelrichter", "schoeffen": r"Schöffengericht", "geschworene": r"Geschworenengericht",
    "lvwg": r"Landesverwaltungsgericht", "bvwg": r"Bundesverwaltungsgericht", "bfg": r"Bundesfinanzgericht",
    "vwgh": r"Verwaltungsgerichtshof", "vfgh": r"Verfassungsgerichtshof",
}
# Zusätze in Klammern, die nicht zum Wert der Zeile gehören.
ZUSATZ = [r"\(bei Klagen gegen Firmen[^)]*\)", r"\(Gemeinde- und Landesabgaben:[^)]*\)"]

# SHA-256 (10 Stellen) je Tabellenzeile, des übrigen Textes und der Gerichtsliste. Wer etwas ändert, ändert es hier mit (nach neuem
# Lesen am RIS); `--summen` gibt die Werte aus.
SOLL_ZEILEN: list[str] = [
    "f64a8f8112", "559dbf6a3e", "a823bae92b", "c0d5fd2a7e", "015a076eec", "eae61818d1", "5736fce069", "a36577e346", "098ffcce20",
    "164b3c3d06", "d834532c57", "40e7a7cea4", "0165f875e2", "a89f42bc5a", "5a024b45bc", "d0de59cc1b", "5061c31883", "f23df22d28",
    "872fe3506c", "c36362a9fd", "f3d6d8e14d", "542ea91994", "b462c374fb", "7b3d62ca7d", "ef34b0dbda", "46185aadb8", "0e5bc1e9f0",
    "4a1720ce8e", "768d56af28",
]
SOLL_REST = "f37fd6f6aa"
SOLL_LISTE = "d843434872"
# Gerichte je Art und Land in der Liste.
SOLL_ANZAHL = {
    "BG": {"Burgenland": 6, "Kärnten": 11, "Niederösterreich": 26, "Oberösterreich": 18, "Salzburg": 6, "Steiermark": 15, "Tirol": 13,
           "Vorarlberg": 5, "Wien": 13},
    "LG": {"Burgenland": 1, "Kärnten": 1, "Niederösterreich": 4, "Oberösterreich": 4, "Salzburg": 1, "Steiermark": 3, "Tirol": 1,
           "Vorarlberg": 1, "Wien": 4},
}
# Bezirksgerichte in Kärnten ab 1. Jänner 2027.
SOLL_KAERNTEN_2027 = 8

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def modulwerte() -> dict[str, tuple[set[str], set[str]]]:
    start = MODUL.index("theorem tabelle_werte")
    block = MODUL[start:MODUL.index(":= by", start)]
    werte = {}
    for k, a, b in re.findall(r'\("(\w+)", \[([^\]]*)\], \[([^\]]*)\]\)', block):
        werte[k] = ({x.strip().lstrip(".") for x in a.split(",")}, {x.strip().lstrip(".") for x in b.split(",")})
    return werte


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if z == KOPF:
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if z.startswith("|---"):
                rest.append(z)
            else:
                zeilen[-1].append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def genannt(zelle: str) -> set[str]:
    for z in ZUSATZ:
        zelle = re.sub(z, "", zelle)
    return {k for k, muster in NAMEN.items() if re.search(muster, zelle)}


werte = modulwerte()
tab, rest = tabellen()
if [len(t) for t in tab] != [len(z) for z in ZEILEN]:
    fehler.append(f"Zeilen je Tabelle {[len(t) for t in tab]} statt {[len(z) for z in ZEILEN]}")
alle = [k for z in ZEILEN for k in z if k]
if sorted(alle) != sorted(werte):
    fehler.append(f"Schlüssel im Modul und auf der Seite verschieden: {sorted(set(alle) ^ set(werte))}")
for i, (t, schluessel) in enumerate(zip(tab, ZEILEN)):
    for z, k in zip(t, schluessel):
        c = zellen(z)
        if len(c) != 5:
            fehler.append(f"Tabelle {i + 1}: {len(c)} Spalten in {c[0]!r}")
            continue
        if k is None or k not in werte:
            continue
        for spalte, soll, name in ((1, werte[k][0], "erste"), (3, werte[k][1], "nächste")):
            ist = genannt(c[spalte])
            # „Landesgericht (Einzelrichter)“ nennt das Landesgericht mit
            if soll & {"lgEinzelrichter", "schoeffen", "geschworene"}:
                ist -= {"lg"}
            if ist != soll:
                fehler.append(f"{k}: {name} Instanz {sorted(ist)}, das Modul sagt {sorted(soll)}")

daten = json.loads(LISTE)
namen = collections.Counter((e["art"], e["land"], e["name"]) for e in daten["gerichte"])
fehler += [f"doppelt: {n}" for n, anzahl in namen.items() if anzahl > 1]
for e in daten["gerichte"] + daten["kaernten_ab_2027"]:
    if not e.get("nor") or not e.get("quelle") or e["nor"] not in e["quelle"]:
        fehler.append(f"ohne Quelle: {e['name']}")
    elif f"[{e['name']}]({e['quelle']})" not in SEITE:
        fehler.append(f"nicht auf der Seite: {e['name']}")
for art, je in SOLL_ANZAHL.items():
    ist = dict(collections.Counter(e["land"] for e in daten["gerichte"] if e["art"] == art))
    if ist != je:
        fehler.append(f"{art} je Land {ist}")
if len(daten["kaernten_ab_2027"]) != SOLL_KAERNTEN_2027:
    fehler.append("Kärnten ab 2027: Anzahl geändert")
n_bg = sum(SOLL_ANZAHL["BG"].values())
if f"Bezirksgerichte zählen wir {n_bg}." not in SEITE:
    fehler.append(f"Zahl der Bezirksgerichte ({n_bg}) fehlt")

for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

bekannt = set()
for f in glob.glob(str(ROOT / "stand/*.json")):
    for n in json.loads(pathlib.Path(f).read_text(encoding="utf-8")).get("normen", []):
        bekannt |= {n.get("dokumentnummer"), *n.get("bekannt", []), *n.get("historisch", [])}
fehler += [f"{x} nicht in stand/" for x in sorted(set(re.findall(r"NOR\d{8}", SEITE + LISTE)) - bekannt)]

ist = [pruefsumme(z) for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print(pruefsumme(rest), pruefsumme(LISTE))
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
namen_z = [f"Tabelle {i + 1}, Zeile {j + 1}" for i, t in enumerate(ZEILEN) for j in range(len(t))]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen_z, ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")
if pruefsumme(LISTE) != SOLL_LISTE:
    fehler.append("Gerichtsliste geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein, {len(daten['gerichte'])} Gerichte mit Quelle")
