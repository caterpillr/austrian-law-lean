#!/usr/bin/env python3
"""Die Zellen der Seite site/jugendschutz.md gegen das Lean-Modul `Jugendschutz/Uebersicht.lean` (Uhrzeiten, Jugendleitung,
Nikotinbeutel) und gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/jugendschutz.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Jugendschutz/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KENNUNG = {"Burgenland": "burgenland", "Kärnten": "kaernten", "Niederösterreich": "niederoesterreich", "Oberösterreich": "oberoesterreich",
           "Salzburg": "salzburg", "Steiermark": "steiermark", "Tirol": "tirol", "Vorarlberg": "vorarlberg", "Wien": "wien"}
KOEPFE = ["| Land | Unter 14 |", "| Land | Wer außer den Eltern", "| Land | Gasthaus ohne Begleitung |", "| Land | Bier, Wein |"]

# SHA-256 (10 Stellen) je Tabellenzeile: vier Tabellen mal neun Länder, in Seitenreihenfolge. Wer eine Zeile ändert, ändert
# sie hier mit (nach neuem Lesen am RIS).
SOLL_ZEILEN: list[str] = [
    "98af4286ef", "2028d53dd8", "3782cf9cd5", "64f8256a8a", "d290031ac9", "8ffc23c0c1", "7680e543b7", "65663b4cfd", "35cd191c4a",
    "b15ddc54d9", "48817c4c51", "1dca8145ba", "cc7f2d1707", "c3bda554ba", "d8721cc21e", "a76aaf2340", "6e21a34c21", "095bebea96",
    "e93c0dd96d", "93cae2ad64", "7395c4f96a", "ef81e91e78", "cf3631f519", "04bf16929a", "795c54dc4d", "03257db998", "733f9644b4",
    "165f15ae2a", "6a07a96179", "7ca53d22f7", "3ee092fbf4", "678bd485e6", "52df7f7133", "222e7489af", "8612c7eaa8", "4ea735e9cf",
]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Zahlen).
SOLL_REST = "c640d912b9"

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    start = MODUL.index(anfang)
    return MODUL[start:MODUL.index(ende, start)]


def uhrzeit(text: str) -> str:
    """`Uhrzeit.um 0 0` (Mitternacht) heißt auf der Seite 24 Uhr."""
    return "24" if text == "0" else text


ende = {}
for muster, zeiten in re.findall(r"^  \| (\.\w+|_) => \((.+)\)$", abschnitt("def ausgehEnde", "/-- **Tabelle Ausgehzeiten"), re.M):
    ende[muster.lstrip(".")] = [uhrzeit(h) for h in re.findall(r"Uhrzeit\.um (\d+) 0", zeiten)]
leitung = {}
for muster, wert in re.findall(r"^  \| ((?:\.\w+[ |]*)+) => (some \d+|none)$", abschnitt("def jugendleitungAb", "theorem begleitung_jugendleitung"), re.M):
    for n in re.findall(r"\.(\w+)", muster):
        leitung[n] = None if wert == "none" else int(wert.split()[1])
m = re.search(r"\| ((?:\.\w+ \| )*\.\w+) => \.offen", abschnitt("theorem beutel_tabelle", ":= by\n"))
offen = set(re.findall(r"\.(\w+)", m[1]))


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    alle = SEITE.splitlines()
    for z in alle:
        if any(z.startswith(k) for k in KOEPFE):
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if not z.startswith("|---"):
                zeilen[-1].append(z)
            else:
                rest.append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


tab, rest = tabellen()
if len(tab) != 4:
    fehler.append(f"{len(tab)} Tabellen statt 4")
for i, t in enumerate(tab):
    if [zellen(z)[0] for z in t] != LAENDER:
        fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in t]}")

if len(tab) == 4 and all(len(t) == 9 for t in tab):
    for z in tab[0]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        u12, u14, u16 = ende.get(k, ende["_"])
        soll = f"bis {u14} Uhr" if u12 == u14 else f"unter 12: bis {u12} Uhr; 12 und 13: bis {u14} Uhr"
        if c[1] != soll or c[2] != f"bis {u16} Uhr":
            fehler.append(f"{c[0]}: Ausgehzeit {c[1]!r}, {c[2]!r}; das Modul sagt {soll!r}, 'bis {u16} Uhr'")
        if c[3] not in ("keine Uhrzeit", "ohne Zeitgrenze"):
            fehler.append(f"{c[0]}: ab 16 {c[3]!r}")
    for z in tab[1]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        ab = leitung.get(k)
        nennt = "Jugendorganisation" in c[1]
        if nennt != (ab is not None):
            fehler.append(f"{c[0]}: Jugendorganisation auf der Seite {nennt}, im Modul ab {ab}")
        elif ab and f"ab {ab}" not in c[1].split(";")[-1]:
            fehler.append(f"{c[0]}: Alter der Jugendleitung {ab} fehlt")
    for z in tab[3]:
        c = zellen(z)
        k = KENNUNG.get(c[0])
        soll = ["ab 16", "ab 18", "ab 18", "offen" if k in offen else "ab 18"]
        if c[1:5] != soll:
            fehler.append(f"{c[0]}: Alkohol und Tabak {c[1:5]} statt {soll}")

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
namen = [f"Tabelle {i + 1}, {land}" for i in range(4) for land in LAENDER]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
