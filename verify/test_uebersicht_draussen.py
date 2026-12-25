#!/usr/bin/env python3
"""Die Zellen der Seite site/draussen.md gegen die Sätze des Moduls `Draussen/Uebersicht.lean` (wie verboten, wer schützt,
was beim Betteln verboten ist, Gemeindeverordnungen) und gegen die hier festgehaltene Prüfsumme je Zeile und des Textes
außerhalb der Tabellen (samt Spaltenköpfen, Links und Zahlen). Die Prüfsummen ändert man nach neuem Lesen am RIS."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/draussen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Draussen/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KOEPFE = ["| Land | Zelt |", "| Land | Eigenes", "| Land | Grundregel", "| Land | Still betteln"]

# SHA-256 (10 Stellen) je Zeile: Wald und neun Länder, dann drei Tabellen zu neun Ländern, in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = [
    "8840976c25", "58c2878eb1", "e92485fb47", "252d2fbf94", "10aadcd825", "09d925e658", "736c01cdae", "204179e3e6", "3ea5c3dec8",
    "aaf50759c8", "9c8d9514ee", "e7b35d7972", "b7b68db36c", "8f11eba56e", "1163f8196b", "ee2ab2190e", "3180bb95d8", "80da956413",
    "7068387d57", "2c47195444", "ee938870ca", "ef68058a63", "ba4ed55f81", "25f4284c4d", "0cf949c059", "73f8eb3ca6", "84a334aa43",
    "75f615b5f1", "00d6bd0d38", "0c1d563259", "00ed9ad956", "449796d614", "c072d113ba", "aa42cd3a81", "728d002247", "d1757745c2",
    "deef43ebba",
]
SOLL_REST = "5d0d3602bf"

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def liste(name: str) -> str:
    """Die rechte Seite des Satzes `theorem name : … = [ … ] := by`."""
    start = MODUL.index(f"theorem {name} ")
    rumpf = MODUL[start:MODUL.index(":= by", start)]
    return rumpf[rumpf.index("=\n") + 1:].strip() if "=\n" in rumpf else rumpf


def werte(name: str) -> list[str]:
    return re.findall(r"\.(\w+)", liste(name))


def gruppen(name: str) -> list[list[str]]:
    innen = liste(name).strip()[1:-1]
    return [re.findall(r"\.(\w+)", g) for g in re.findall(r"\[([^\]]*)\]", innen)]


zelt = werte("zelt_tabelle")
wohnmobil = werte("wohnmobil_tabelle")
zustimmung = werte("zustimmung_tabelle")
baum = werte("baum_tabelle")
verboten = gruppen("betteln_verboten_tabelle")
offen = gruppen("betteln_offen_tabelle")
gemeinde_laerm = re.findall(r"true|false", liste("laerm_gemeinde_tabelle"))
gemeinde_bettel = re.findall(r"true|false", liste("betteln_gemeinde_tabelle"))
for name, l in [("zelt", zelt), ("wohnmobil", wohnmobil), ("zustimmung", zustimmung), ("baum", baum), ("verboten", verboten),
                ("offen", offen), ("gemeinde_laerm", gemeinde_laerm), ("gemeinde_bettel", gemeinde_bettel)]:
    if len(l) != 9:
        fehler.append(f"Satz {name}: {len(l)} Werte statt 9")

WER = {"behoerdeNaturdenkmal": "Naturdenkmal", "gemeindeBescheid": "erklärt durch die Gemeinde",
       "gemeinderatVerordnung": "Verordnung des Gemeinderats", "stadtSalzburg": "Stadt Salzburg",
       "gemeindeVerordnung": ("Schutzzone der Gemeinde", "Verordnung der Gemeindevertretung"), "gesetz": "Stammumfang"}
MERKMAL = {"aufdringlich": "aufdringlich oder aggressiv", "gewerbsmaessig": "gewerbsmäßig", "gruppe": "in organisierter Gruppe",
           "kind": "mit Kind unter 14", "tier": "mit Tier", "hausZuHaus": "von Haus zu Haus, wenn erkennbar unerwünscht"}


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if any(z.startswith(k) for k in KOEPFE):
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


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


tab, rest = tabellen()
if len(tab) != 4:
    fehler.append(f"{len(tab)} Tabellen statt 4")
else:
    if [zellen(z)[0] for z in tab[0]] != ["Wald (ganz Österreich)"] + LAENDER:
        fehler.append("Zelttabelle: Zeilen stimmen nicht")
    for i in (1, 2, 3):
        if [zellen(z)[0] for z in tab[i]] != LAENDER:
            fehler.append(f"Tabelle {i + 1}: Länder stimmen nicht")

if not fehler:
    for n, z in enumerate(tab[0][1:]):
        c = zellen(z)
        for spalte, lage in ((1, zelt[n]), (2, wohnmobil[n])):
            if c[spalte].startswith("Verboten") != (lage == "gesetzVerboten") or (
                    lage == "gemeinde" and not c[spalte].startswith("Nur wenn die Gemeinde")):
                fehler.append(f"{c[0]}: {c[spalte]!r} passt nicht zu {lage}")
        hilft = c[3].startswith("Erlaubnis hilft")
        unklar = c[3].startswith("Offen")
        if hilft != (zustimmung[n] == "nein") or unklar != (zustimmung[n] == "offen"):
            fehler.append(f"{c[0]}: Erlaubnis {c[3]!r} passt nicht zu {zustimmung[n]}")
    for n, z in enumerate(tab[1]):
        c = zellen(z)
        soll = WER[baum[n]]
        if not any(s in c[2] for s in ((soll,) if isinstance(soll, str) else soll)):
            fehler.append(f"{c[0]}: {c[2]!r} passt nicht zu {baum[n]}")
        if (c[1] == "Ja") != (c[0] in ("Steiermark", "Wien")):
            fehler.append(f"{c[0]}: eigenes Gesetz {c[1]!r}")
    for n, z in enumerate(tab[2]):
        c = zellen(z)
        if c[1] != "Verboten, wenn ungebührlich und störend":
            fehler.append(f"{c[0]}: Grundregel {c[1]!r}")
        if c[3].startswith("Ja") != (gemeinde_laerm[n] == "true"):
            fehler.append(f"{c[0]}: Gemeinde Lärm {c[3]!r} passt nicht zum Modul ({gemeinde_laerm[n]})")
    for n, z in enumerate(tab[3]):
        c = zellen(z)
        soll = "; ".join(MERKMAL[m] for m in verboten[n])
        if offen[n]:
            soll += ". Offen: " + "; ".join(MERKMAL[m] for m in offen[n])
        if c[2] != soll:
            fehler.append(f"{c[0]}: Betteln {c[2]!r} statt {soll!r}")
        if (c[3] == "Ja") != (gemeinde_bettel[n] == "true"):
            fehler.append(f"{c[0]}: Gemeinde Betteln {c[3]!r}")
        if not c[1].startswith(("Nicht verboten", "Ausdrücklich erlaubt")):
            fehler.append(f"{c[0]}: stilles Betteln {c[1]!r}")

stand = set()
for f in (ROOT / "stand").glob("*.json"):
    for n in json.loads(f.read_text(encoding="utf-8")).get("normen", []):
        stand.add(n["dokumentnummer"])
        stand.update(n.get("historisch", []))
for dok in re.findall(r"Dokumente/(?:Landesnormen|Bundesnormen)/([A-Z]{3}\d+)", SEITE):
    if dok not in stand:
        fehler.append(f"{dok} nicht im Rechtsstand")
for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

ist = [pruefsumme(z) for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print(pruefsumme(rest))
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
namen = [f"Tabelle {i + 1}, Zeile {j + 1}" for i, t in enumerate(tab) for j, _ in enumerate(t)]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
