#!/usr/bin/env python3
"""Die Zellen der Seite site/jagd-fischerei.md gegen das Lean-Modul `JagdFischerei/Uebersicht.lean` (Alter, Dauern, Flächen,
Ruhen, Meldefristen) und gegen die hier festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen.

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
KOEPFE = ["| Land | Karte und Erlaubnis |", "| Land | Prüfung | Mindestalter |", "| Land | Eigenjagd ab |"]

# SHA-256 (10 Stellen) je Tabellenzeile (drei Tabellen mal neun Länder, in Seitenreihenfolge).
SOLL_ZEILEN: list[str] = [
    "bc8339e180", "06585d5ce1", "74a0d8f0ba", "be9d909007", "d4dbda882f", "6312a19548", "426514fe2f", "bbb100a088", "46348c6f95",
    "7ab4f6e954", "67bdaf7727", "6670de788a", "70e41e6933", "1110f29b93", "0f3093d29d", "daa862a7b3", "893ffa592c", "f319697aef",
    "3dcbcb6dbc", "770207e1e2", "a4d15cbd98", "f76c4bd9b6", "ed36625047", "c52e9ef4d8", "878b0e3654", "e80b99668f", "3284770311",
]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Hinweise, Verweise, Links zu den Schonzeiten).
SOLL_REST = "b3f49c2f99"

WORTE_TAGE = {1: ("1 Tag", "24 Stunden"), 3: ("3 Tage", "3 oder"), 7: ("1 Woche", "1 oder", "bis zwei Wochen"), 14: ("2 Wochen", "14 Tage"),
              21: ("21 Tage",), 28: ("4 Wochen",), 30: ("30 Tage",)}
RUHEN = {"vonSelbst": "ruht von selbst", "aufAntrag": "auf Antrag", "nachVerstaendigung": "sobald", "keines": "kein Ruhen"}
FRIST = {("tage", 7): ("1 Woche",), ("tage", 14): ("2 Wochen", "14 Tage"), ("tage", 21): ("3 Wochen",), ("tage", 28): ("4 Wochen",),
         ("monate", 3): ("3 Monate",), ("monate", 6): ("6 Monate",)}

fehler: list[str] = []


def wert(ausdruck: str) -> int:
    """Eine Zahl oder der Verweis auf eine Konstante eines Landesmoduls."""
    ausdruck = ausdruck.strip()
    if m := re.fullmatch(r"(\d+)(?: \* (\d+))?", ausdruck):
        return int(m[1]) * int(m[2] or 1)
    if m := re.fullmatch(r"(.+) / (\d+)", ausdruck):
        return wert(m[1]) // int(m[2])
    if m := re.fullmatch(r"VbgJagdG\.Jagdgebiet\.mindestflaeche \.eigenjagd", ausdruck):
        ordner = ROOT / "AustrianLawLean/VbgJagdG/Jagdgebiet.lean"
        return int(re.search(r"\| \.eigenjagd => (\d+)", ordner.read_text(encoding="utf-8"))[1])
    teile = ausdruck.split(" ")[0].split(".")
    ordner = ROOT / "AustrianLawLean" / teile[0]
    name = teile[-1]
    for datei in sorted(ordner.glob("*.lean")):
        text = datei.read_text(encoding="utf-8")
        if name == "tage" and (m := re.search(rf"\| \.{teile[-2]} => (\d+)", text)):
            return int(m[1])
        if ausdruck.endswith(".beginntNachAusgabe") and (m := re.search(r"\| \.beginntNachAusgabe => (\d+)", text)):
            return int(m[1])
        if m := re.search(rf"^def {name} : Nat := (\d+)\b", text, re.M):
            return int(m[1])
    raise SystemExit(f"Konstante nicht gefunden: {ausdruck}")


def funktion(name: str) -> dict[str, str]:
    start = MODUL.index(f"def {name} :")
    block = MODUL[start:MODUL.index("\n\n", start)]
    paare = re.findall(r"^  \| (\.\w+|_) => (.+)$", block, re.M)
    d = {k.lstrip("."): v for k, v in paare}
    return {k: d.get(k, d.get("_")) for k in KENNUNG}


def liste(text: str) -> list[int]:
    return [] if text == "[]" else [wert(x) for x in text.strip("[]").split(",")]


def enthaelt(zelle: str, woerter: tuple[str, ...]) -> bool:
    return any(w in zelle for w in woerter)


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


def zellenpruefung(tab: list[list[str]]) -> None:
    karte, kind, ftage, fmonate = (funktion(n) for n in ("fischKarteAb", "kindOhneKarte", "fischGastTage", "fischGastMonate"))
    alter, jtage, jmonate = (funktion(n) for n in ("jagdAlter", "jagdGastTage", "jagdGastMonate"))
    eigen, frist = funktion("eigenjagdHa"), funktion("meldefrist")
    for z, land, k in zip(tab[0], LAENDER, KENNUNG):
        c = zellen(z)
        if karte[k] == "none":
            if "Karte ab" in c[3]:
                fehler.append(f"{land}: Mindestalter auf der Seite, im Modul keines")
        elif f"Karte ab {wert(karte[k].removeprefix('some '))}" not in c[3]:
            fehler.append(f"{land}: Alter der Karte {c[3]!r} gegen {karte[k]}")
        if kind[k] != "none":
            lo, hi = (wert(x) for x in kind[k].removeprefix("some (").rstrip(")").split(", "))
            soll = "Ohne Karte mit Aufsicht" if hi > 100 else (f"Unter {hi}" if lo == 0 else f"{lo} bis {hi - 1}")
            if soll not in c[3]:
                fehler.append(f"{land}: Kinder {c[3]!r}, das Modul sagt {soll!r}")
        for t in liste(ftage[k]):
            if not enthaelt(c[4], WORTE_TAGE[t]):
                fehler.append(f"{land}: Gastkarte {c[4]!r} nennt {t} Tage nicht")
        if fmonate[k] != "none" and f"{wert(fmonate[k].removeprefix('some '))} Monate" not in c[4]:
            fehler.append(f"{land}: Monate der Gastkarte")
    for z, land, k in zip(tab[1], LAENDER, KENNUNG):
        c = zellen(z)
        if not c[2].startswith(str(wert(alter[k]))):
            fehler.append(f"{land}: Jagdalter {c[2]!r} gegen {wert(alter[k])}")
        for t in liste(jtage[k]):
            if not enthaelt(c[3], WORTE_TAGE[t]):
                fehler.append(f"{land}: Jagdgastkarte {c[3]!r} nennt {t} Tage nicht")
        if jmonate[k] != "none" and "1 Monat" not in c[3]:
            fehler.append(f"{land}: Monat der Jagdgastkarte")
    start = MODUL.index("theorem jagdfrei_tabelle")
    block = MODUL[start:MODUL.index(":= by\n", start)]
    arme = []
    for teil in re.findall(r"ruhenIn land \w+ = \(match land with(.*?)\)(?: ∧|$)", block, re.S):
        d = {}
        for muster, ergebnis in re.findall(r"\| ((?:\.\w+ \| )*\.\w+|_) => \.(\w+)", teil):
            for n in (re.findall(r"\.(\w+)", muster) or ["_"]):
                d[n] = ergebnis
        arme.append({k: d.get(k, d.get("_")) for k in KENNUNG})
    if len(arme) != 2:
        fehler.append(f"{len(arme)} Arme in jagdfrei_tabelle statt 2")
    for z, land, k in zip(tab[2], LAENDER, KENNUNG):
        c = zellen(z)
        if not c[1].startswith(f"{wert(eigen[k])} ha"):
            fehler.append(f"{land}: Eigenjagd {c[1]!r} gegen {wert(eigen[k])} ha")
        for spalte, arm in zip((2, 3), arme):
            if RUHEN[arm[k]] not in c[spalte]:
                fehler.append(f"{land}: Ruhen {c[spalte]!r}, das Modul sagt {arm[k]}")
        if frist[k] == "none":
            if "keine" not in c[4]:
                fehler.append(f"{land}: Meldefrist {c[4]!r}, im Modul keine Tagesfrist")
            continue
        for art, x in re.findall(r"\.(tage|monate) (\([^)]*\)|[\w.]+)", frist[k]):
            n = 7 if art == "tage" and x == "7" else (wert(x) if not x.startswith("(") else wert_frist(x))
            if not enthaelt(c[4], FRIST[(art, n)]):
                fehler.append(f"{land}: Meldefrist {c[4]!r} nennt {n} {art} nicht")


def wert_frist(ausdruck: str) -> int:
    """`(….meldefristTage false)`: der Zweig `if wald then 28 else 14`."""
    name, arg = ausdruck.strip("()").rsplit(" ", 1)
    teile = name.split(".")
    for datei in sorted((ROOT / "AustrianLawLean" / teile[0]).glob("*.lean")):
        if m := re.search(rf"^def {teile[-1]} \(wald : Bool\) : Nat := if wald then (\d+) else (\d+)$",
                          datei.read_text(encoding="utf-8"), re.M):
            return int(m[1] if arg == "true" else m[2])
    raise SystemExit(f"Frist nicht gefunden: {ausdruck}")


def main() -> int:
    tab, rest = tabellen()
    if len(tab) != 3:
        fehler.append(f"{len(tab)} Tabellen statt 3")
    for i, t in enumerate(tab):
        if [zellen(z)[0] for z in t] != LAENDER:
            fehler.append(f"Tabelle {i + 1}: Länder {[zellen(z)[0] for z in t]}")
    if len(tab) == 3 and all(len(t) == 9 for t in tab):
        zellenpruefung(tab)
    for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
        if not (ROOT / p).is_file():
            fehler.append(f"{p} gibt es nicht")
    ist = [pruefsumme(z) for t in tab for z in t]
    if "--summen" in sys.argv:
        print(ist)
        print(pruefsumme(rest))
        return 0
    if len(ist) != len(SOLL_ZEILEN):
        fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
    namen = [f"Tabelle {i + 1}, {land}" for i in range(3) for land in LAENDER]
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
