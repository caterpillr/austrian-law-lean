#!/usr/bin/env python3
"""Die Zellen der Seite site/jagd-fischerei.md gegen die ausgeschriebenen Wertetafeln im Lean-Modul
`JagdFischerei/Uebersicht.lean` (die Sätze `*_werte` und `jagdfrei_tabelle` binden sie an die Landesfunktionen) und gegen die hier
festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen.

`--summen` druckt die neuen Prüfsummen (nach neuem Lesen am RIS eintragen)."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/jagd-fischerei.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/JagdFischerei/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KENNUNG = ["burgenland", "kaernten", "niederoesterreich", "oberoesterreich", "salzburg", "steiermark", "tirol", "vorarlberg", "wien"]
KOEPFE = ["| Land | Karte und Nachweis |", "| Land | Prüfung | Mindestalter |", "| Land | Eigenjagd ab", "| Land | melden bis"]

# SHA-256 (10 Stellen) je Tabellenzeile (vier Tabellen mal neun Länder, in Seitenreihenfolge).
SOLL_ZEILEN: list[str] = ["c7bfe00d16", "3b0ad65dbd", "375df908cf", "de827c5981", "50883f1cd1", "de4db60c51", "64ddfadf07", "95c2a91603", "e4428a15c4", "97cc60a9ce", "6275384d00", "7ea754f5ee", "993ef2625e", "414b595b56", "11dcc3cf5c", "5279321442", "fa173721a1", "b980b956c5", "d54a3ac4b6", "ecee3279a1", "b1ac96d4cf", "7eab5ac64f", "f2a1255218", "67a2a44ae2", "651c1a32c2", "260a065592", "a34a0e0701", "1fa92144a7", "0a62875b74", "fd9f45251e", "924da34e04", "85dc07d547", "4ac16ff7fa", "1ccf6a06d4", "fe11a92db6", "115f4d2259"]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Links zu den Schonzeiten).
SOLL_REST = "337a97bad4"

WORTE_TAGE = {1: ("1 Tag", "24 Stunden"), 3: ("3 Tage", "3 oder"), 7: ("1 Woche", "1 oder", "2 Wochen"), 14: ("2 Wochen", "14 Tage"),
              21: ("21 Tage",), 28: ("4 Wochen",), 30: ("30 Tage",)}
RUHEN = {"vonSelbst": "ruht von selbst", "aufAntrag": "auf Antrag", "nachVerstaendigung": "sobald", "keines": "kein Ruhen"}
FRIST = {("tage", 7): ("1 Woche",), ("tage", 14): ("2 Wochen", "14 Tage"), ("tage", 21): ("3 Wochen",), ("tage", 28): ("4 Wochen",),
         ("monate", 3): ("3 Monate",), ("monate", 4): ("4 Monate",), ("monate", 6): ("6 Monate",)}
BEDINGUNG = {1: "Haftpflicht", 2: "Wohnsitz", 3: "Begleitung", 4: "18"}

fehler: list[str] = []


def block(name: str) -> str:
    """Der Text eines Satzes bis vor seinen Beweis."""
    start = MODUL.index(f"theorem {name} ")
    return MODUL[start:MODUL.index(":= by\n", start)]


def arme(text: str) -> list[dict[str, str]]:
    """Alle `match land with`-Listen eines Satzes, als Land -> Ergebnistext."""
    ergebnis = []
    for teil in re.findall(r"match land with(.*?)\)\s*(?:∧|$)", text, re.S):
        d: dict[str, str] = {}
        for m in re.finditer(r"((?:\|\s*(?:\.\w+|_)\s*)+)=>\s*(.*?)(?=(?:\s*\|\s*(?:\.\w+|_)\s*)+=>|$)", teil, re.S):
            for name in re.findall(r"\.(\w+)|(_)", m[1]):
                d[name[0] or "_"] = m[2].strip()
        ergebnis.append({k: d.get(k, d.get("_")) for k in KENNUNG})
    return ergebnis


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if any(z.startswith(k) for k in KOEPFE):
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            (rest if z.startswith("|---") else zeilen[-1]).append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def zahlen(text: str) -> list[int]:
    return [int(x) for x in re.findall(r"\d+", text)]


def nennt(zelle: str, woerter: tuple[str, ...]) -> bool:
    return any(w in zelle for w in woerter)


def fischen(tab: list[str]) -> None:
    karte, kind, tage, monate = arme(block("fisch_werte"))
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if karte[k] == "none":
            if "Karte ab" in c[2]:
                fehler.append(f"{land}: Mindestalter auf der Seite, im Modul keines")
        elif f"Karte ab {zahlen(karte[k])[0]}" not in c[2]:
            fehler.append(f"{land}: Alter der Karte {c[2]!r} gegen {karte[k]}")
        if kind[k] != "none":
            lo, hi = zahlen(kind[k])
            soll = "Ohne Karte mit Aufsicht" if hi > 100 else (f"Unter {hi}" if lo == 0 else f"{lo} bis {hi - 1}")
            if soll not in c[2]:
                fehler.append(f"{land}: Kinder {c[2]!r}, das Modul sagt {soll!r}")
        for t in zahlen(tage[k]):
            if not nennt(c[3], WORTE_TAGE[t]):
                fehler.append(f"{land}: Gastkarte {c[3]!r} nennt {t} Tage nicht")
        if monate[k] != "none" and f"{zahlen(monate[k])[0]} Monate" not in c[3]:
            fehler.append(f"{land}: Monate der Gastkarte")


def jagen(tab: list[str]) -> None:
    alter, tage, monate = arme(block("jagd_werte"))
    start = MODUL.index("def jagdGastBedingung")
    bed = dict(re.findall(r"^  \| \.(\w+) => ⟨(.*?)⟩$", MODUL[start:MODUL.index("\n\n", start)], re.M))
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if not c[2].startswith(alter[k]):
            fehler.append(f"{land}: Jagdalter {c[2]!r} gegen {alter[k]}")
        for t in zahlen(tage[k]):
            if not nennt(c[3], WORTE_TAGE[t]):
                fehler.append(f"{land}: Jagdgastkarte {c[3]!r} nennt {t} Tage nicht")
        if monate[k] != "none" and "1 Monat" not in c[3]:
            fehler.append(f"{land}: Monat der Jagdgastkarte")
        for i, wahr in enumerate(bed[k].split(", ")):
            if i in BEDINGUNG and wahr == "true" and BEDINGUNG[i].lower() not in c[3].lower():
                fehler.append(f"{land}: Gastkarte nennt {BEDINGUNG[i]!r} nicht")


def grund(tab: list[str]) -> None:
    (eigen,), ruhen = arme(block("eigenjagd_werte")), arme(block("jagdfrei_tabelle"))
    if len(ruhen) != 2:
        fehler.append(f"{len(ruhen)} Listen in jagdfrei_tabelle statt 2")
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if not c[1].startswith(f"{eigen[k]} ha"):
            fehler.append(f"{land}: Eigenjagd {c[1]!r} gegen {eigen[k]} ha")
        for spalte, arm in zip((2, 3), ruhen):
            wort = RUHEN[arm[k].lstrip(".")]
            if wort not in c[spalte]:
                fehler.append(f"{land}: Ruhen {c[spalte]!r}, das Modul sagt {arm[k]}")


def schaden(tab: list[str]) -> None:
    erste, zweite = arme(block("fristen_werte"))
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if erste[k] == "none":
            if "keine" not in c[1]:
                fehler.append(f"{land}: Meldefrist {c[1]!r}, im Modul keine Tagesfrist")
        for art, n in re.findall(r"\.(tage|monate) (\d+)", erste[k]):
            if not nennt(c[1], FRIST[(art, int(n))]):
                fehler.append(f"{land}: Meldefrist {c[1]!r} nennt {n} {art} nicht")
        for art, n in re.findall(r"\.(tage|monate) (\d+)", zweite[k]):
            if not nennt(c[3], FRIST[(art, int(n))]):
                fehler.append(f"{land}: zweite Frist {c[3]!r} nennt {n} {art} nicht")


def main() -> int:
    tab, rest = tabellen()
    if len(tab) != 4:
        fehler.append(f"{len(tab)} Tabellen statt 4")
    for i, t in enumerate(tab):
        if [zellen(z)[0] for z in t] != LAENDER:
            fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in t]}")
    if len(tab) == 4 and all(len(t) == 9 for t in tab):
        for pruefung, t in zip((fischen, jagen, grund, schaden), tab):
            pruefung(t)
    for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
        if not (ROOT / p).is_file():
            fehler.append(f"{p} gibt es nicht")
    ist = [pruefsumme(z) for t in tab for z in t]
    if "--summen" in sys.argv:
        print(ist)
        print(pruefsumme(rest))
        for f in fehler:
            print("FEHLER:", f)
        return 0
    if len(ist) != len(SOLL_ZEILEN):
        fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
    namen = [f"Tabelle {i + 1}, {land}" for i in range(4) for land in LAENDER]
    fehler.extend(f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, SOLL_ZEILEN) if a != b)
    if pruefsumme(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")
    for f in fehler:
        print("FEHLER:", f)
    if fehler:
        return 1
    print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
    return 0


if __name__ == "__main__":
    sys.exit(main())
