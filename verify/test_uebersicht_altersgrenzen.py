#!/usr/bin/env python3
"""Die Zellen der Seite site/altersgrenzen.md gegen das Lean-Modul `Altersgrenzen/Uebersicht.lean` (Alter, Zeitpunkt, Staffel)."""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/altersgrenzen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Altersgrenzen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {"vorGeburt": "schon vor der Geburt", "geburtstag": "am Geburtstag", "tagDanach": "am Tag danach", "wahltag": "am Wahltag",
           "schuljahr": "1. September", "monatsende": "Monatsende", "monate": "Alter in Monaten"}
fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
alter = {n: int(a) for n, a in re.findall(r"^  \| \.(\w+) => (\d+)$", abschnitt("def alter ", "/-- Wann"), re.M)}
beginn = dict(re.findall(r"^  \| \.(\w+) => \.(\w+)$", abschnitt("def beginn ", "/-- Die Zeilen, die nur"), re.M))


def tabelle(kopf: str) -> list[list[str]]:
    zellen = []
    start = SEITE.index(kopf)
    for z in SEITE[start:].splitlines()[2:]:
        if not z.startswith("|"):
            break
        zellen.append([c.strip() for c in z.strip("|").split("|")])
    return zellen


haupt = tabelle("| Alter | Was sich ändert |")
if len(haupt) != len(zeilen):
    fehler.append(f"Seite hat {len(haupt)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, haupt):
    if len(z) != 4:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    if z[0] != str(alter.get(name)):
        fehler.append(f"{name}: Alter {z[0]} statt {alter.get(name)}")
    soll = AB_WANN[beginn.get(name, "geburtstag")]
    if z[2].split(" (")[0] != soll:
        fehler.append(f"{name}: „Ab wann“ {z[2]!r} statt {soll!r}")
    if "ris.bka.gv.at" not in z[3] and name != "alkohol":
        fehler.append(f"{name}: RIS-Link fehlt")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", z[3])
    if not pfade:
        fehler.append(f"{name}: Link auf das Modell fehlt")
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / p).is_file()]

# Staffel der Frauen: (Geburtsdatum, Monate) im Modul gegen die zweite Tabelle
staffel = [int(m) for m in re.findall(r",\s*(\d+)\)", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
frauen = []
for z in tabelle("| Geboren |"):
    m = re.fullmatch(r"(\d+)(?: Jahre(?: (\d+) Monate)?)?", z[1])
    frauen.append(12 * int(m[1]) + int(m[2] or 0) if m else None)
if frauen != staffel:
    fehler.append(f"Staffel: Seite {frauen}, Modul {staffel}")

# Geburtszeiträume der zweiten Tabelle gegen die Monatsgrenzen des Moduls
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
grenzen = [(int(j), int(m)) for j, m in re.findall(r"⟨(\d+), (\d+)⟩", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
soll_zeit = [f"bis {MONATE[grenzen[0][1] - 1]} {grenzen[0][0]}"]
for (j, m), (j2, m2) in zip(grenzen[1:], grenzen[2:]):
    jahr_bis, monat_bis = (j2, m2 - 1) if m2 > 1 else (j2 - 1, 12)
    von = MONATE[m - 1] if j == jahr_bis else f"{MONATE[m - 1]} {j}"
    soll_zeit.append(f"{von} bis {MONATE[monat_bis - 1]} {jahr_bis}")
soll_zeit.append(f"ab {MONATE[grenzen[-1][1] - 1]} {grenzen[-1][0]}")
ist_zeit = [z[0] for z in tabelle("| Geboren |")]
if ist_zeit != soll_zeit:
    fehler.append(f"Geburtszeiträume: Seite {ist_zeit}, Modul {soll_zeit}")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(haupt)} Zeilen und {len(staffel)} Stufen stimmen mit dem Modul überein")
