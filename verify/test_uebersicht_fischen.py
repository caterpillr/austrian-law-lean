#!/usr/bin/env python3
"""Die Zellen der Seite site/fischen.md gegen die ausgeschriebenen Wertetafeln im Lean-Modul
`JagdFischerei/Uebersicht.lean` (die Sätze `*_werte` und die Sätze `behinderung_*`, `betreten_*` binden sie an die Landesfunktionen) und gegen die hier
festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen.

`--summen` druckt die neuen Prüfsummen (nach neuem Lesen am RIS eintragen)."""
import re
import sys

from uebersicht_jagdfischerei import (KENNUNG, LAENDER, MODUL, WORTE_TAGE, arme, block, fehler, nennt,
                                      pruefe_seite, zahlen, zellen)

# SHA-256 (10 Stellen) je Tabellenzeile, in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = ["c7bfe00d16", "3b0ad65dbd", "375df908cf", "de827c5981", "50883f1cd1", "de4db60c51", "64ddfadf07", "95c2a91603", "e4428a15c4", "c10c15f840", "741c3b382a", "56d98ef8c0", "6ee4dfc8e8", "4b10aad772", "cb20385d32", "4cafb29627", "53ef299888", "c1b60f59af", "f7e78d5a02", "38b7d31642", "fcbc0ccf8e", "f28c1c71b8"]
# SHA-256 des Textes außerhalb der Tabellen.
SOLL_REST = "f44e595a52"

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


def behinderung(tab: list[str]) -> None:
    """Je Land das Wort, an dem die Voraussetzung hängt (Belege: die Sätze `behinderung_*`)."""
    woerter = {"Kärnten": ("Erlaubnisschein", "Begleitung"), "Salzburg": ("Begleitung", "volljährig", "Fischerkarte", "Erlaubnis"),
               "Tirol": ("schriftliche Zustimmung", "Begleitung"), "Vorarlberg": ("zwei Wochen", "Begleitung"),
               "Wien": ("assistiert", "Lizenz", "einer Person")}
    for z in tab:
        c = zellen(z)
        for w in woerter[c[0]]:
            if w not in c[1]:
                fehler.append(f"{c[0]}: Behinderung nennt {w!r} nicht")
    for satz in ("behinderung_kaernten", "behinderung_salzburg", "behinderung_tirol", "behinderung_vorarlberg", "behinderung_wien",
                 "jugendausweis_vorarlberg", "betreten_vorarlberg", "betreten_wien"):
        if f"theorem {satz} " not in MODUL:
            fehler.append(f"Satz {satz} fehlt im Modul")


def euro(n: str) -> str:
    return f"{int(n):,} €".replace(",", " ")


def strafen(tab: list[str]) -> None:
    (werte,) = arme(block("fischStrafe_werte"))
    if werte["burgenland"] != "none":
        fehler.append("Burgenland: Strafe im Modul, aber nicht auf der Seite")
    for z, land, k in zip(tab, LAENDER[1:], KENNUNG[1:]):
        c = zellen(z)
        m = re.match(r"some \((\d+), (?:some (\d+)|(none))\)", werte[k])
        if not m:
            fehler.append(f"{land}: Strafen im Modul unlesbar: {werte[k]}")
            continue
        if not c[1].startswith(euro(m[1])):
            fehler.append(f"{land}: Strafe {c[1]!r} gegen {m[1]}")
        soll = euro(m[2]) if m[2] else "hier nicht erfasst"
        if not c[2].startswith(soll):
            fehler.append(f"{land}: Strafe für Papiere {c[2]!r} gegen {soll!r}")
    erschwert = re.search(r"erschwerend := true \} = some (\d+)", MODUL)
    if not erschwert or euro(erschwert[1]) not in tab[-1]:
        fehler.append("Wien: Strafe bei erschwerenden Umständen")


def main() -> int:
    return pruefe_seite("site/fischen.md", ["| Land | Karte und Nachweis |", "| Land | Voraussetzung |", "| Land | Ohne nötige Karte"],
                        [LAENDER, ["Kärnten", "Salzburg", "Tirol", "Vorarlberg", "Wien"], LAENDER[1:]],
                        (fischen, behinderung, strafen), SOLL_ZEILEN, SOLL_REST)


if __name__ == "__main__":
    sys.exit(main())
