#!/usr/bin/env python3
"""Die Tabellen der Seite site/bestattung.md gegen das Lean-Modul `Bestattung/Uebersicht.lean` (Fristen, Reihenfolge,
Ruhejahre) und gegen die hier festgehaltenen Prüfsummen je Tabellenzeile und des Textes außerhalb der Tabellen.

`--summen` gibt die Prüfsummen neu aus (nach neuem Lesen am RIS)."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/bestattung.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Bestattung/Uebersicht.lean").read_text(encoding="utf-8")

LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien"]
KENNUNG = {"Burgenland": "burgenland", "Kärnten": "kaernten", "Niederösterreich": "niederoesterreich",
           "Oberösterreich": "oberoesterreich", "Salzburg": "salzburg", "Steiermark": "steiermark", "Tirol": "tirol",
           "Vorarlberg": "vorarlberg", "Wien": "wien"}
KOEPFE = ["| Land | Frühestens |", "| Land | Urne daheim |"]

# SHA-256 (10 Stellen) je Tabellenzeile: zwei Tabellen mal neun Länder, in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = [
    "0e5642ac99", "841e209112", "1544c715fa", "3a5fd0f5e2", "761e089044", "bad79a939b", "a361da82fb", "49a6a68995", "b6f9b53096",
    "e16d56bd84", "ca8697122e", "d9ad0f6861", "966ab271b6", "c621f6e6ad", "ba2b6b39cb", "45fa8b33c2", "80fa4e2ab9", "dd1eeb4cce",
]
# SHA-256 des Textes außerhalb der Tabellen (Einleitung, Ausnahmen, erste Schritte, Ausland, Fehlgeburt, Verweise).
SOLL_REST = "7199a1124b"

fehler: list[str] = []


def summe(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:10]


def definition(name: str) -> dict[str, object]:
    """Liest `def <name> : Bundesland → …` des Moduls: Land → Wert (int, Liste oder None)."""
    start = MODUL.index(f"def {name} : Bundesland")
    block = MODUL[start:MODUL.index("\n\n", start)]
    werte: dict[str, object] = {}
    for muster, wert in re.findall(r"^  \| ([^=]+?) => (.+)$", block, re.M):
        if wert.startswith("some "):
            w: object = int(wert[5:])
        elif wert.startswith("["):
            w = re.findall(r'"([^"]*)"', wert)
        else:
            w = None
        for n in muster.split("|"):
            werte[n.strip().lstrip(".")] = w
    return {land: werte.get(k, werte.get("_")) for land, k in KENNUNG.items()}


def tabellen() -> tuple[list[list[str]], str]:
    zeilen: list[list[str]] = []
    rest: list[str] = []
    drin = False
    for z in SEITE.splitlines():
        if any(z.startswith(k) for k in KOEPFE):
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|") and not z.startswith("|---"):
            zeilen[-1].append(z)
        else:
            drin = drin and z.startswith("|")
            rest.append(z)
    return zeilen, "\n".join(rest)


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip().strip("|").split("|")]


def main() -> int:
    tab, rest = tabellen()
    if len(tab) != len(KOEPFE):
        print(f"FEHLER: {len(tab)} Tabellen statt {len(KOEPFE)}")
        return 1
    summen = [summe(z) for t in tab for z in t]
    if "--summen" in sys.argv:
        print("SOLL_ZEILEN:", summen)
        print("SOLL_REST:", summe(rest))
        return 0
    for nr, t in enumerate(tab, 1):
        laender = [zellen(z)[0] for z in t]
        if laender != LAENDER:
            fehler.append(f"Tabelle {nr}: Länder {laender} statt {LAENDER}")
    if summen != SOLL_ZEILEN:
        anders = [i for i, (a, b) in enumerate(zip(summen, SOLL_ZEILEN)) if a != b]
        fehler.append(f"Tabellenzeilen geändert (Nummern ab 0: {anders}, {len(summen)} statt {len(SOLL_ZEILEN)} Zeilen)")
    if summe(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")

    frueh = definition("fruehestensStunden")
    hoechst = definition("hoechstTage")
    kuehl = definition("mitKuehlungTage")
    wer = definition("entscheidet")
    ruhe = definition("ruhejahre")
    nach_beschau = int(re.search(r"def fruehestensNachBeschauStunden : Nat := (\d+)", MODUL)[1])
    # Länder, deren Seite die Frist in Stunden nennt.
    in_stunden = {"Oberösterreich", "Salzburg", "Vorarlberg"}

    for z in tab[0]:
        c = zellen(z)
        land = c[0]
        if len(c) != 5:
            fehler.append(f"{land}: {len(c)} Zellen statt 5")
            continue
        _, fr, sp, werzelle, _ = c
        soll = nach_beschau if land == "Burgenland" else frueh[land]
        zahlen = [int(x) for x in re.findall(r"\d+", fr)]
        if zahlen != ([soll] if soll is not None else []):
            fehler.append(f"{land}: frühestens {zahlen}, Modul {soll}")
        h = hoechst[land]
        if land == "Kärnten":
            if h is not None or re.search(r"\d", sp):
                fehler.append(f"{land}: spätestens {sp!r}, Modul {h}")
        else:
            erwartet = str(h * 24) + " Stunden" if land in in_stunden else str(h)
            if erwartet not in sp:
                fehler.append(f"{land}: spätestens {sp!r} ohne {erwartet!r}")
        if kuehl[land] is not None and str(kuehl[land]) not in re.findall(r"\d+", sp):
            fehler.append(f"{land}: Kühlfrist {kuehl[land]} fehlt in {sp!r}")
        namen = wer[land]
        if namen and not werzelle.startswith(", ".join(namen)):
            fehler.append(f"{land}: Reihenfolge {werzelle!r}, Modul {namen}")

    for z in tab[1]:
        c = zellen(z)
        land = c[0]
        if len(c) != 5:
            fehler.append(f"{land}: {len(c)} Zellen statt 5")
            continue
        jahre = ruhe[land]
        if jahre is not None and not c[3].startswith(f"{jahre} Jahre"):
            fehler.append(f"{land}: Ruhezeit {c[3]!r}, Modul {jahre}")
        if jahre is None and not (c[3].startswith("keine Zahl") or c[3].startswith("im Gesetz keine")):
            fehler.append(f"{land}: Ruhezeit {c[3]!r}, das Modul nennt keine")

    for pfad in re.findall(r"\]\((AustrianLawLean/[^)#]+)\)", SEITE):
        if not (ROOT / pfad).is_file():
            fehler.append(f"Modul fehlt: {pfad}")

    for f in fehler:
        print("FEHLER:", f)
    if not fehler:
        print(f"OK: {len(summen)} Zeilen der Seite bestattung.md gegen Bestattung/Uebersicht.lean")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
