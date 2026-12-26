#!/usr/bin/env python3
"""Prüft die Übersichtsseite „Nationalparks und Schutzgebiete“ (`site/schutzgebiete.md`) gegen die Lean-Module.

* Nationalpark-Tabelle: jede Zelle wird aus den Werten der Module neu gebildet (Wortfassung `WORT`); die Werte selbst
  stehen zusätzlich wörtlich in `SOLL_WERTE`, damit auch eine Änderung im Modul auffällt.
* Länder-Tabelle: jeder verlinkte Paragraf muss zum Modul `Schutzgebiete/Formen.lean` passen.
* Beispiele: die Verbotslisten des Moduls stehen wörtlich in `SOLL_VERBOTE`.
* Naturschutzgebiets-Liste: genau aus `site/naturschutzgebiete.json` gebildet, ohne doppelte Einträge.
* Prüfsummen je Tabellenzeile, für den übrigen Text und für die Liste; jede RIS-Nummer der Seite steht in `stand/`.

`--summen` druckt die Prüfsummen (nach bewusster Änderung und erneutem Lesen am Gesetz eintragen).
"""
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SEITE = ROOT / "site/schutzgebiete.md"
DATEN = ROOT / "site/naturschutzgebiete.json"
MODULE = ROOT / "AustrianLawLean"
LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol",
           "Vorarlberg", "Wien"]
THEMEN = ["wege", "hund", "zelten", "feuer", "pflanzen", "rad"]

WORT = {
    "betretenVerboten": "Betreten verboten", "nurMarkierteWege": "nur auf markierten Wegen",
    "nurBesucherwege": "nur auf den Besucherwegen", "nurGekennzeichnet": "nur auf gekennzeichneten Wegen",
    "betretenErlaubt": "Betreten zur Erholung erlaubt",
    "wandernNichtErfasst": "herkömmliches Wandern fällt nicht unter das Gesetz",
    "wandernNachPlan": "Wandern nach dem Besucherlenkungsplan", "wandernGestattet": "Wandern gestattet",
    "leine": "an die Leine", "nichtFreilaufend": "nicht frei laufen lassen",
    "ausserhalbPlaetze": "außerhalb bewilligter Plätze verboten",
    "nurMitBewilligung": "außerhalb von Campingplätzen nur mit Bewilligung",
    "nurVorgesehen": "nur auf gekennzeichneten Plätzen", "nurFeuerstellen": "nur auf bewilligten Feuerstellen",
    "feuerstellenEinvernehmen": "Feuerstellen nur im Einvernehmen mit der Nationalparkgesellschaft",
    "verboten": "verboten", "jederEingriff": "jeder Eingriff verboten",
    "nichtGenanntEingriff": "nicht genannt, jeder Eingriff verboten",
    "erheblich": "erhebliche oder nachhaltige Beeinträchtigung verboten",
    "gefaehrdend": "verboten, was die Schutzziele gefährdet", "zielwidrig": "verboten, was den Schutzzielen widerspricht",
    "mutwillig": "mutwilliges Beschädigen verboten",
    "verbotenAusserEigenbedarf": "verboten, außer Pilze und Beeren für den Eigenbedarf",
    "pilzeBeeren": "Pilze und Beeren sammeln gestattet, sonst verboten, was den Schutzzielen widerspricht",
    "alpinNurStrassen": "in der Alpinregion nur auf Straßen und Wegen",
    "nichtAbseits": "nicht abseits von Straßen und Radwegen", "nurFahrwege": "nur auf dafür bestimmten Fahrwegen",
    "fahrzeugeVerboten": "Fahrzeuge verboten", "abseitsGestattet": "auch abseits von Straßen gestattet",
    "nichtGenannt": "nicht geregelt",
}

# (Park, Land, Modul, Kern-Funktion, Außen-Funktion, RIS-Nummern, Werte Kern, Werte Außen)
ZEILEN = [
    ("Neusiedler See", "Burgenland", "NeusiedlerSee", "kern", "aussen", "LBG40029135",
     "betretenVerboten betretenVerboten betretenVerboten betretenVerboten betretenVerboten betretenVerboten",
     "nurMarkierteWege nichtGenannt nichtGenannt nichtGenannt gefaehrdend nichtGenannt"),
    ("Hohe Tauern", "Kärnten", "HoheTauernKtn", "kern", "aussen",
     "LKT40012863 LKT40012865 LKT40019763 LKT40006624 LKT40011636 LKT40015748 LKT40011638",
     "nichtGenannt nichtFreilaufend ausserhalbPlaetze nichtGenanntEingriff jederEingriff fahrzeugeVerboten",
     "nichtGenannt nichtGenannt ausserhalbPlaetze nichtGenannt mutwillig alpinNurStrassen"),
    ("Hohe Tauern", "Salzburg", "HoheTauernSbg", "kern", "aussen", "LSB40026404 LSB40016698 LSB40026405",
     "wandernNichtErfasst leine ausserhalbPlaetze nurFeuerstellen jederEingriff nichtGenanntEingriff",
     "wandernNichtErfasst leine ausserhalbPlaetze nurFeuerstellen nichtGenannt nichtGenannt"),
    ("Hohe Tauern", "Tirol", "HoheTauernTir", "kern", "aussen", "LTI40037364 LTI12003416 LTI12003417",
     "nichtGenannt erheblich erheblich erheblich erheblich nurFahrwege",
     "nichtGenannt nichtGenannt nurMitBewilligung nichtGenannt nichtGenannt nurFahrwege"),
    ("Donau-Auen", "Niederösterreich", "DonauAuen", "noeKern", "noeAussen",
     "LNO40027085 LNO40027086 LNO40036552 LNO40036555",
     "nurBesucherwege leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nichtGenanntEingriff",
     "betretenErlaubt nichtGenannt nichtGenannt nichtGenannt nichtGenannt nurGekennzeichnet"),
    ("Donau-Auen", "Wien", "DonauAuen", "wien", "wien", "LWI40013528",
     "nurGekennzeichnet leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nurGekennzeichnet",
     "nurGekennzeichnet leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nurGekennzeichnet"),
    ("Thayatal", "Niederösterreich", "Thayatal", "kern", "aussen", "LNO40027085 LNO40027086 LNO40023254",
     "nurBesucherwege leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nichtGenanntEingriff",
     "nichtGenannt nichtGenannt nichtGenannt nichtGenannt nichtGenannt nichtGenannt"),
    ("Oö. Kalkalpen", "Oberösterreich", "Kalkalpen", "kern", "aussen",
     "LOO40002300 LOO40026999 LOO40027000 LOO40026700",
     "wandernNachPlan leine nurVorgesehen feuerstellenEinvernehmen verboten nichtAbseits",
     "wandernNachPlan leine nurVorgesehen feuerstellenEinvernehmen verbotenAusserEigenbedarf nichtAbseits"),
    ("Gesäuse", "Steiermark", "Gesaeuse", "kern", "aussen", "LST40015332",
     "zielwidrig zielwidrig zielwidrig zielwidrig pilzeBeeren zielwidrig",
     "wandernGestattet zielwidrig zielwidrig zielwidrig pilzeBeeren abseitsGestattet"),
]

SOLL_VERBOTE = {
    "burgenland": "aufenthaltEingriff betretenNurWege",
    "kaernten": "hundeAnLeine laerm fahrenAbseits reitenAbseits",
    "niederoesterreich": "",
    "oberoesterreich": "eingriffeUeberGesetz",
    "salzburg": "kraftfahrzeuge laerm feuer",
    "steiermark": "naturschaedigend wasserguete",
    "tirol": "kraftfahrzeuge laerm neueAnlagen",
    "vorarlberg": "pflanzen zelten hundeNichtFrei",
    "wien": "wegeNichtVerlassen feuer keineHunde rad badenCampieren",
}

# Länder-Tabelle: Kürzel im Modul und die Formen der Spalten
FORM_SPALTEN = [["naturschutzgebiet"], ["landschaftsschutzgebiet", "naturdenkmal", "europaschutzgebiet"], ["naturpark"],
                ["biosphaerenpark"]]

SOLL_ZEILEN = ["189ed776a812", "556d6b73e1d3", "f638f81bcef4", "cf95f4d8ae78", "5596ff97f74e", "6cc5a9855975", "d2fca01ea003", "ef2af42751fc", "be52ed07a5b1", "e6023656cc93", "1dec34e448db", "e7cfdb4b28c3", "8cd4497fd308", "ca36d7854355", "3a869cc5b342", "d2b601ce1cd8", "638451c52c2f", "9fb27c42b473", "9daa8da4623d", "37fd948c74ba", "da26a8f8d07a", "a3f1c75fec6e", "e8bd84fb933c", "6e3dfc17a472", "5a7be631d623", "65e6bd7d316c"]
SOLL_REST = "e45b212eec02"
SOLL_DATEN = "9c86b98e3a14"
SOLL_ANZAHL = {"Burgenland": 8, "Kärnten": 42, "Niederösterreich": 76, "Oberösterreich": 119, "Salzburg": 14,
               "Steiermark": 124, "Tirol": 18, "Vorarlberg": 24, "Wien": 1}

fehler: list[str] = []


def pruefe(bedingung, text):
    if not bedingung:
        fehler.append(text)


def kurz(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:12]


def modulwerte(modul: str, funktion: str) -> dict:
    src = (MODULE / "Nationalparks" / f"{modul}.lean").read_text(encoding="utf-8")
    if funktion == "wien":
        m = re.search(r"def wien : Zone → Thema → Wert\n((?:\s*\| _, \.\w+ => \.\w+\n)+)", src)
        return dict(re.findall(r"_, \.(\w+) => \.(\w+)", m.group(1))) if m else {}
    m = re.search(rf"def {funktion} : Thema → Wert\n((?:\s*\| \.\w+ => \.\w+\n)+)", src)
    return dict(re.findall(r"\| \.(\w+) => \.(\w+)", m.group(1))) if m else {}


def zelle(k: str, a: str) -> str:
    return WORT[k] if k == a else f"K: {WORT[k]}<br>A: {WORT[a]}"


def tabellen(md: str) -> list[list[list[str]]]:
    """Alle Tabellen als Listen von Zeilen (ohne Kopf und Trennzeile)."""
    erg, akt = [], []
    for z in md.split("\n") + [""]:
        if z.startswith("|"):
            akt.append([c.strip() for c in z.strip().strip("|").split("|")])
        elif akt:
            erg.append(akt[2:])
            akt = []
    return erg


def stand_nummern() -> set[str]:
    return {n.get("dokumentnummer") for f in (ROOT / "stand").glob("*.json")
            for n in json.loads(f.read_text(encoding="utf-8")).get("normen", [])}


def listen_block(eintraege: list[dict]) -> str:
    bloecke = []
    for land in LAENDER:
        x = [e for e in eintraege if e["land"] == land]
        was = "Gebiete in der Verordnung über die Naturschutzgebiete" if land == "Niederösterreich" else "Verordnungen"
        if len(x) == 1:
            was = "Verordnung"
        zeilen = "\n".join(f"- [{e['name']}]({e['url']})" + (f", {e['ort']}" if e["ort"] else "") for e in x)
        bloecke.append(f'<details markdown="1">\n<summary>{land} ({len(x)} {was})</summary>\n\n{zeilen}\n\n</details>\n')
    return "\n".join(bloecke)


def main() -> int:
    md = SEITE.read_text(encoding="utf-8")
    roh = DATEN.read_text(encoding="utf-8")
    daten = json.loads(roh)
    tab = tabellen(md)
    pruefe(len(tab) == 3, f"3 Tabellen erwartet, {len(tab)} gefunden")
    if len(tab) != 3:
        return ende()
    parks, laender, beispiele = tab

    # Nationalparks
    pruefe(len(parks) == len(ZEILEN), f"Nationalpark-Tabelle: {len(parks)} statt {len(ZEILEN)} Zeilen")
    for zeile, (park, land, modul, fk, fa, nummern, wk, wa) in zip(parks, ZEILEN):
        wo = f"{park} {land}"
        k, a = modulwerte(modul, fk), modulwerte(modul, fa)
        pruefe([k.get(t) for t in THEMEN] == wk.split(), f"{wo}: Modulwerte Kern weichen ab")
        pruefe([a.get(t) for t in THEMEN] == wa.split(), f"{wo}: Modulwerte Außen weichen ab")
        if len(k) != 6 or len(a) != 6 or len(zeile) != 6:
            fehler.append(f"{wo}: Zeile oder Modul unvollständig")
            continue
        z, f = zelle(k["zelten"], a["zelten"]), zelle(k["feuer"], a["feuer"])
        soll = [zelle(k["wege"], a["wege"]), zelle(k["hund"], a["hund"]), z if z == f else f"Zelten: {z}<br>Feuer: {f}",
                zelle(k["pflanzen"], a["pflanzen"]), zelle(k["rad"], a["rad"])]
        pruefe(zeile[1:] == soll, f"{wo}: Zellen weichen vom Modul ab: {zeile[1:]} != {soll}")
        pruefe(zeile[0].startswith(f"**{park}**, {land}<br>"), f"{wo}: erste Zelle nennt Park und Land nicht")
        pruefe(re.findall(r"Landesnormen/(\w+)/\1\.html", zeile[0]) == nummern.split(), f"{wo}: RIS-Links weichen ab")
        pruefe(f"(AustrianLawLean/Nationalparks/{modul}.lean)" in zeile[0], f"{wo}: Modell-Link fehlt")
        pruefe((MODULE / "Nationalparks" / f"{modul}.lean").is_file(), f"{wo}: Modul fehlt")

    # Länder: verlinkte Paragrafen gegen das Modul
    formen = (MODULE / "Schutzgebiete/Formen.lean").read_text(encoding="utf-8")
    fund = {(l, s): p for l, s, p in re.findall(r"\| \.(\w+), \.(\w+) => some \"([^\"]+)\"", formen)}
    kuerzel = ["burgenland", "kaernten", "niederoesterreich", "oberoesterreich", "salzburg", "steiermark", "tirol",
               "vorarlberg", "wien"]
    regel = dict(re.findall(r"^  \| \.(\w+) => \.(gesetz|verordnung)$", formen, re.M))
    pruefe(len(laender) == 9, "Länder-Tabelle: neun Zeilen erwartet")
    for zeile, land, l in zip(laender, LAENDER, kuerzel):
        pruefe(zeile[0] == land, f"Länder-Tabelle: {zeile[0]} statt {land}")
        gesetz = zeile[1].startswith("Das Gesetz verbietet Eingriffe selbst")
        pruefe(gesetz == (regel.get(l) == "gesetz") and (gesetz or zeile[1].startswith("Die Verordnung des Gebiets")),
               f"{land}: Grundregel weicht vom Modul ab")
        for spalte, formen_ in zip(zeile[1:], FORM_SPALTEN):
            soll = [re.match(r"§ \d+[a-z]?(?: Abs \d+)?", fund[(l, s)]).group(0) for s in formen_ if (l, s) in fund]
            texte = re.findall(r"\[([^\]]+)\]\(https://", spalte)
            if not soll:
                pruefe(spalte == "nicht vorgesehen", f"{land}: {formen_} nicht vorgesehen, Zelle: {spalte}")
                continue
            for s in soll:
                nr = re.match(r"§ \d+[a-z]?", s).group(0)
                pruefe(any(t == s or t.startswith(nr + " ") or t == nr or t.endswith(nr) for t in texte),
                       f"{land}: {s} aus dem Modul fehlt in {texte}")

    # Beispiele
    bsp = (MODULE / "Schutzgebiete/Beispiele.lean").read_text(encoding="utf-8")
    listen = {l: " ".join(re.findall(r"\.(\w+)", v)) for l, v in re.findall(r"^  \| \.(\w+) => \[([^\]]*)\]$", bsp, re.M)}
    pruefe(listen == SOLL_VERBOTE, "Beispiele: Verbotslisten im Modul weichen ab")
    pruefe([z[0].split(":")[0] for z in beispiele] == [l for l in LAENDER if l != "Niederösterreich"],
           "Beispiele: je Land außer Niederösterreich eine Zeile")

    # Liste
    pruefe(listen_block(daten) in md, "Liste auf der Seite passt nicht zu site/naturschutzgebiete.json")
    schluessel = [(e["land"], e["nr"], e.get("absatz")) for e in daten]
    pruefe(len(schluessel) == len(set(schluessel)), "Liste: doppelter Eintrag")
    for e in daten:
        pruefe(e.get("land") in LAENDER and e.get("name") and e.get("url", "").startswith("https://www.ris.bka.gv.at/")
               and (e["nr"] in e["url"] or e.get("absatz")), f"Liste: Eintrag ohne Land, Name oder Quelle: {e}")
    for land, n in SOLL_ANZAHL.items():
        pruefe(sum(e["land"] == land for e in daten) == n, f"Liste {land}: nicht {n} Einträge")

    # RIS-Nummern, Links, Prüfsummen
    nummern = set(re.findall(r"Landesnormen/(\w+)/\1\.html", md.split("## Alle Naturschutzgebiete")[0]))
    pruefe(nummern <= stand_nummern(), f"nicht in stand/: {sorted(nummern - stand_nummern())}")
    for ziel in re.findall(r"\]\((AustrianLawLean/[^)#]+)\)", md):
        pruefe((ROOT / ziel).is_file(), f"Link ins Leere: {ziel}")
    for ziel in re.findall(r"\]\(([\w-]+)\.html\)", md):
        pruefe((ROOT / "site" / f"{ziel}.md").is_file(), f"Seite fehlt: {ziel}.html")

    zeilen = [kurz("|".join(z)) for t in tab for z in t]
    rest = "\n".join(z for z in md.replace(listen_block(daten), "").split("\n") if not z.startswith("| "))
    if "--summen" in sys.argv:
        print("SOLL_ZEILEN =", json.dumps(zeilen))
        print("SOLL_REST =", json.dumps(kurz(rest)))
        print("SOLL_DATEN =", json.dumps(kurz(roh)))
    pruefe(len(zeilen) == len(SOLL_ZEILEN), f"Tabellenzeilen: {len(zeilen)} statt {len(SOLL_ZEILEN)}")
    for i, (ist, soll) in enumerate(zip(zeilen, SOLL_ZEILEN)):
        pruefe(ist == soll, f"Tabellenzeile {i + 1} geändert (Prüfsumme {ist})")
    pruefe(kurz(rest) == SOLL_REST, f"Text außerhalb der Tabellen geändert (Prüfsumme {kurz(rest)})")
    pruefe(kurz(roh) == SOLL_DATEN, f"site/naturschutzgebiete.json geändert (Prüfsumme {kurz(roh)})")
    return ende()


def ende() -> int:
    if fehler:
        print("\n".join("FEHLER: " + f for f in fehler))
        return 1
    print("OK: Übersicht Schutzgebiete passt zu Modulen, Daten und Prüfsummen")
    return 0


if __name__ == "__main__":
    sys.exit(main())
