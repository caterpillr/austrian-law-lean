#!/usr/bin/env python3
"""Die Seite site/waffen.md: Zahlen und Stichtage gegen die Module `AustrianLawLean/WaffG/*.lean`, alle Links gegen die
Dateien und den Stand (`stand/`), dazu eine Prüfsumme je Tabellenzeile und für den Text außerhalb der Tabellen.

`--summen` druckt die neuen Prüfsummen (nach neuem Lesen am RIS eintragen)."""
import hashlib
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/waffen.md").read_text(encoding="utf-8")

# (Wortfolge auf der Seite, Modul in WaffG/, Ausschnitt des Moduls, der dieselbe Zahl rechnet)
BINDUNGEN = [
    ("frühestens vier Wochen", "Registrierung", "abschluss + 28 < heute"),
    ("Nicht für Inhaber eines Waffenpasses oder bei sofortiger Ausfuhr", "Registrierung", "erstmalig && !waffenpass && !ausfuhr"),
    ("20 oder mehr Schusswaffen", "Registrierung", "20 ≤ anzahl"),
    ("wenn sich die Zahl verdoppelt", "Registrierung", "2 * m ≤ anzahl"),
    ("Zwei.", "Anzahl", "def grundzahl : Nat := 2"),
    ("Doppelt so viele wesentliche Teile", "Anzahl", "(festgesetzt : Nat) : Nat := 2 * festgesetzt"),
    ("Karte ab 21 bei Rechtfertigung", "Dokumente", "21 ≤ alter && rechtfertigt then .anspruch"),
    ("900 bis 5 000 Euro (Wiederholung 1 800 bis 7 000)", "Strafen", "some (1800, 7000) else some (900, 5000)"),
    ("bis 3 600 Euro (Wiederholung 5 000)", "Strafen", "some (0, 5000) else some (0, 3600)"),
    ("vor dem 16. Oktober 2023", "AlteWaffenBehalten", "def kundmachung : Datum := ⟨2025, 10, 16⟩"),
    ("28. April 2028", "AlteWaffenBehalten", "⟨2028, 4, 28⟩"),
    ("bis 28. April 2027", "AlteWaffenBehalten", "teilRechtzeitig ⟨2027, 4, 28⟩ = ja"),
    ("Seit 28. April 2026", "AlteWaffenBehalten", "⟨2026, 4, 28⟩"),
]

# SHA-256 (10 Stellen) je Tabellenzeile in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = ["a8c5134bb5", "803d280e3c", "08c66020c5", "14026f350e", "30baf83d4f", "16b1b50cc6", "3087e0ec89", "897064a073", "44e210dc7a", "53c3156212", "af440e467a", "1a85042525", "86cd26e9f4", "18ff37565e", "3d038ab306", "88e24f0fbe", "f3621077ff", "27d115a2a2", "884e20dfbd", "bb599c4feb", "b24e42f1e9", "9f430c4ab6", "eff51852a8", "147c431a8b", "d8f2c89a8f", "b1587c7f1e", "e8bdc0e270", "190b3e404a", "f28870860b", "a06148f135", "9a92c555c1", "350d0908ac", "792a037cce", "854320ad5f", "0f8ac707eb", "fa7d56a752", "d495102042", "96c3aff3b3", "241585a300", "1edab0d7a2", "6124400bfe", "655488692d", "352f182386", "a3c629b0da", "0847aae5ab", "59749a622e", "e49600aaec", "156d5e0d49", "bb5e911f89", "76dc602d03", "c15ca2804b", "deae3dbe56", "b7498b619b", "9813a3c73a", "6169081b75", "52179de534", "d0f55d8ff7", "24681892a2", "79491a4939", "b8304bc7dd", "40e62f8611", "31d8f013d2", "bbab4db734", "f9f9b76919", "8f5edd5784", "7e872ef2c3", "23be71eaa0"]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Überschriften, Tabellenköpfe, Verweise).
SOLL_REST = "3e60732946"

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def teile() -> tuple[list[str], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if z.startswith("|---"):
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            zeilen.append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def main() -> int:
    zeilen, rest = teile()
    for wort, modul, ausschnitt in BINDUNGEN:
        if wort not in SEITE:
            fehler.append(f"Seite ohne „{wort}“")
        if ausschnitt not in (ROOT / f"AustrianLawLean/WaffG/{modul}.lean").read_text(encoding="utf-8"):
            fehler.append(f"Modul WaffG/{modul}.lean ohne „{ausschnitt}“")
    for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
        if not (ROOT / p).is_file():
            fehler.append(f"{p} gibt es nicht")
    bekannt = {n["dokumentnummer"] for f in (ROOT / "stand").glob("*.json")
               for n in json.loads(f.read_text(encoding="utf-8")).get("normen", [])}
    for nor in sorted(set(re.findall(r"(NOR\d+)\.html", SEITE)) - bekannt):
        fehler.append(f"{nor} steht nicht in stand/")
    for z in zeilen:
        if "ris.bka.gv.at" not in z:
            fehler.append(f"Zeile ohne RIS-Link: {z[:60]}")
    ist = [pruefsumme(z) for z in zeilen]
    if "--summen" in sys.argv:
        print(json.dumps(ist))
        print(pruefsumme(rest))
        for f in fehler:
            print("FEHLER:", f)
        return 0
    if len(ist) != len(SOLL_ZEILEN):
        fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
    fehler.extend(f"Zeile geändert: {z[:60]}" for z, a, b in zip(zeilen, ist, SOLL_ZEILEN) if a != b)
    if pruefsumme(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")
    for f in fehler:
        print("FEHLER:", f)
    if fehler:
        return 1
    print(f"OK: {len(ist)} Tabellenzeilen, {len(BINDUNGEN)} Werte gegen die Module")
    return 0


if __name__ == "__main__":
    sys.exit(main())
