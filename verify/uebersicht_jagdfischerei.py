"""Gemeinsames der Tests zu site/fischen.md und site/jagen.md: die Wertetafeln im Lean-Modul `JagdFischerei/Uebersicht.lean` lesen,
Tabellen der Seite zerlegen, Zeilen und übrigen Text gegen Prüfsummen halten."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
MODUL = (ROOT / "AustrianLawLean/JagdFischerei/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KENNUNG = ["burgenland", "kaernten", "niederoesterreich", "oberoesterreich", "salzburg", "steiermark", "tirol", "vorarlberg", "wien"]
WORTE_TAGE = {1: ("1 Tag", "24 Stunden"), 3: ("3 Tage", "3 oder"), 7: ("1 Woche", "1 oder", "2 Wochen"), 14: ("2 Wochen", "14 Tage"),
              21: ("21 Tage",), 28: ("4 Wochen",), 30: ("30 Tage",)}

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


def tabellen(seite: str, koepfe: list[str]) -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in seite.splitlines():
        if any(z.startswith(k) for k in koepfe):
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


def pruefe_seite(name: str, koepfe: list[str], laender: list[list[str]], pruefungen, soll_zeilen: list[str], soll_rest: str) -> int:
    """Prüft eine Seite: Tabellen und Länder, Zellen je Tabelle, Modul-Links und Prüfsummen. `--summen` druckt die neuen."""
    seite = (ROOT / name).read_text(encoding="utf-8")
    tab, rest = tabellen(seite, koepfe)
    if len(tab) != len(koepfe):
        fehler.append(f"{len(tab)} Tabellen statt {len(koepfe)}")
    for i, (t, soll) in enumerate(zip(tab, laender)):
        if [zellen(z)[0] for z in t] != soll:
            fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in t]}")
    if len(tab) == len(koepfe) and all(len(t) == len(s) for t, s in zip(tab, laender)):
        for pruefung, t in zip(pruefungen, tab):
            pruefung(t)
    for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", seite):
        if not (ROOT / p).is_file():
            fehler.append(f"{p} gibt es nicht")
    ist = [pruefsumme(z) for t in tab for z in t]
    if "--summen" in sys.argv:
        print(ist)
        print(pruefsumme(rest))
        for f in fehler:
            print("FEHLER:", f)
        return 0
    if len(ist) != len(soll_zeilen):
        fehler.append(f"{len(ist)} Tabellenzeilen statt {len(soll_zeilen)}")
    namen = [f"Tabelle {i + 1}, {land}" for i, s in enumerate(laender) for land in s]
    fehler.extend(f"{n}: Zeile geändert" for n, a, b in zip(namen, ist, soll_zeilen) if a != b)
    if pruefsumme(rest) != soll_rest:
        fehler.append("Text außerhalb der Tabellen geändert")
    for f in fehler:
        print("FEHLER:", f)
    if fehler:
        return 1
    print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein")
    return 0
