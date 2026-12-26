#!/usr/bin/env python3
"""Prüft die Übersichtsseite „Nationalparks und Schutzgebiete“ (`site/schutzgebiete.md`) gegen die Lean-Module.

* Tabellenköpfe: wörtlich (`SOLL_KOEPFE`); das Übersichtsmodul muss jede Zeile an ihr Modul binden (`SOLL_MODUL`).
* Länder-Fundstellen und das Betretungsverbot in Niederösterreich: wörtlich aus `Schutzgebiete/Formen.lean`.
* Fragen: Aussagen der Sätze wörtlich (`SOLL_FRAGEN`). Jede Beispielzelle muss die Verbote der Liste nennen (`WORT_VERBOT`).
* Liste: jeder Treffer der Titelsuche (`verify/naturschutzgebiete_treffer.json`, ohne Netz) ist gelistet oder mit Grund ausgeschlossen.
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
TREFFER = ROOT / "verify/naturschutzgebiete_treffer.json"
DATEN = ROOT / "site/naturschutzgebiete.json"
MODULE = ROOT / "AustrianLawLean"
LAENDER = ["Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol",
           "Vorarlberg", "Wien"]
THEMEN = ["wege", "hund", "zelten", "feuer", "pflanzen", "rad"]

WORT = {
    "betretenVerboten": "Betreten verboten", "nurMarkierteWege": "nur auf markierten Wegen",
    "nurBesucherwege": "nur auf den Besucherwegen", "nurGekennzeichnet": "nur auf gekennzeichneten Wegen",
    "betretenErlaubt": "Betreten zur Erholung erlaubt; im Naturschutzgebiet nur auf bezeichneten Wegen",
    "wandernNichtErfasst": "herkömmliches Wandern fällt nicht unter das Gesetz, außer Sonderschutzgebiete bestimmen anderes",
    "wandernNachPlan": "Wandern nach dem Besucherlenkungsplan", "wandernGestattet": "Wandern gestattet",
    "leine": "an die Leine", "nichtFreilaufend": "nicht frei laufen lassen",
    "ausserhalbPlaetze": "außerhalb bewilligter Plätze verboten",
    "nurMitBewilligung": "außerhalb von Campingplätzen nur mit Bewilligung",
    "nurVorgesehen": "Übernachten und Campieren nur auf gekennzeichneten Plätzen", "nurFeuerstellen": "nur auf bewilligten Feuerstellen",
    "feuerstellenEinvernehmen": "Feuerstellen nur mit Zustimmung der Nationalparkgesellschaft, sonst verboten",
    "verboten": "verboten", "jederEingriff": "jeder Eingriff verboten",
    "nichtGenanntEingriff": "nicht genannt, jeder Eingriff verboten",
    "erheblich": "erhebliche oder nachhaltige Beeinträchtigung verboten",
    "gefaehrdend": "verboten, was die Schutzziele gefährdet", "zielwidrig": "verboten, was den Schutzzielen widerspricht",
    "mutwillig": "mutwilliges Beschädigen verboten",
    "verbotenAusserEigenbedarf": "verboten, außer Pilze und Beeren für den Eigenbedarf",
    "pilzeBeeren": "Pilze und Beeren sammeln gestattet (im Wald höchstens 2 kg Pilze am Tag), sonst verboten, was den Schutzzielen widerspricht",
    "alpinNurStrassen": "in der Alpinregion nur auf Straßen und Wegen",
    "nichtAbseits": "nicht abseits von Straßen und Radwegen", "nurFahrwege": "nur auf dafür bestimmten Fahrwegen",
    "fahrzeugeVerboten": "Fahrzeuge verboten", "abseitsGestattet": "das Gesetz gestattet es auch abseits von Straßen; im Wald nur mit Zustimmung",
    "nichtGenannt": "keine eigene Regel gefunden",
    "zeltenLagernVerboten": "Zelten und Lagern verboten (Verordnung Neusiedlersee, nicht im ganzen Park)",
    "imWaldZustimmung": "keine eigene Regel gefunden; im Wald nur mit Zustimmung",
    "imWaldFeuerVerbot": "keine eigene Regel gefunden; im Wald verboten",
    "imWaldSchonen": "keine eigene Regel gefunden; im Wald keine Bäume und Sträucher beschädigen, höchstens 2 kg Pilze am Tag",
    "artenschutz": "keine eigene Regel gefunden; geschützte Arten bleiben geschützt",
    "artenschutzNsg": "geschützte Arten bleiben geschützt; im Naturschutzgebiet jeder Eingriff verboten",
    "nsgWege": "keine eigene Regel gefunden; im Naturschutzgebiet nur auf bezeichneten Wegen",
    "erheblichUndCampingG": "erhebliche oder nachhaltige Beeinträchtigung verboten; außerhalb von Campingplätzen gilt auch das Campinggesetz",
}

# (Park, Land, Modul, Kern-Funktion, Außen-Funktion, RIS-Nummern, Werte Kern, Werte Außen)
ZEILEN = [
    ("Neusiedler See", "Burgenland", "NeusiedlerSee", "kern", "aussen", "LBG40029135 LBG40006057 LBG40006056 LBG40006062",
     "betretenVerboten betretenVerboten betretenVerboten betretenVerboten betretenVerboten betretenVerboten",
     "nurMarkierteWege gefaehrdend zeltenLagernVerboten gefaehrdend gefaehrdend gefaehrdend"),
    ("Hohe Tauern", "Kärnten", "HoheTauernKtn", "kern", "aussen",
     "LKT40012863 LKT40019763 LKT40012865 LKT40006624 LKT40011636 LKT40015748 LKT40011638 LKT40006627 LKT40006626",
     "nichtGenannt nichtFreilaufend ausserhalbPlaetze nichtGenanntEingriff jederEingriff fahrzeugeVerboten",
     "nichtGenannt nichtGenannt ausserhalbPlaetze imWaldFeuerVerbot mutwillig alpinNurStrassen"),
    ("Hohe Tauern", "Salzburg", "HoheTauernSbg", "kern", "aussen", "LSB40032135 LSB40032136 LSB40032133",
     "wandernNichtErfasst leine ausserhalbPlaetze nurFeuerstellen jederEingriff nichtGenanntEingriff",
     "wandernNichtErfasst leine ausserhalbPlaetze nurFeuerstellen imWaldSchonen imWaldZustimmung"),
    ("Hohe Tauern", "Tirol", "HoheTauernTir", "kern", "aussen", "LTI40037364 LTI12003417 LTI12003416 LTI12003412 LTI12003418",
     "nichtGenannt erheblich erheblichUndCampingG erheblich erheblich nurFahrwege",
     "nichtGenannt nichtGenannt nurMitBewilligung imWaldFeuerVerbot artenschutz nurFahrwege"),
    ("Donau-Auen", "Niederösterreich", "DonauAuen", "noeKern", "noeAussen",
     "LNO40027085 LNO40027086 LNO40036552 LNO40036555 LNO40027084 LNO40088817 LNO40007765",
     "nurBesucherwege leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nichtGenanntEingriff",
     "betretenErlaubt nichtGenannt imWaldZustimmung imWaldFeuerVerbot artenschutzNsg nurGekennzeichnet"),
    ("Donau-Auen", "Wien", "DonauAuen", "wien", "wien", "LWI40013528",
     "nurGekennzeichnet leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nurGekennzeichnet",
     "nurGekennzeichnet leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nurGekennzeichnet"),
    ("Thayatal", "Niederösterreich", "Thayatal", "kern", "aussen",
     "LNO40027085 LNO40027086 LNO40023254 LNO40027084 LNO40088817 LNO40007765",
     "nurBesucherwege leine nichtGenanntEingriff nichtGenanntEingriff jederEingriff nichtGenanntEingriff",
     "nsgWege nichtGenannt imWaldZustimmung imWaldFeuerVerbot artenschutzNsg imWaldZustimmung"),
    ("Oö. Kalkalpen", "Oberösterreich", "Kalkalpen", "kern", "aussen",
     "LOO40026700 LOO40002300 LOO40026999 LOO40027000",
     "wandernNachPlan leine nurVorgesehen feuerstellenEinvernehmen verboten nichtAbseits",
     "wandernNachPlan leine nurVorgesehen feuerstellenEinvernehmen verbotenAusserEigenbedarf nichtAbseits"),
    ("Gesäuse", "Steiermark", "Gesaeuse", "kern", "aussen", "LST40015332 LST40021238",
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
    "vorarlberg": "pflanzen zelten hundeNichtFrei streuewiesenBetreten",
    "wien": "wegeNichtVerlassen feuer keineHunde rad badenCampieren",
}

# Länder-Tabelle: Kürzel im Modul und die Formen der Spalten
FORM_SPALTEN = [["naturschutzgebiet"], ["landschaftsschutzgebiet", "naturdenkmal", "europaschutzgebiet"], ["naturpark"],
                ["biosphaerenpark"]]


SOLL_KOEPFE = [
    "| Nationalpark | Wege | Hunde | Zelten und Feuer | Pflücken | Rad |",
    "| Land | Naturschutzgebiet: Wer verbietet? | Landschaftsschutz, Naturdenkmal, Europaschutz | Naturpark | Biosphärenpark |",
    "| Land, Gebiet | Zum Beispiel verboten | Verordnung |",
]

# Übersichtsmodul: welches Nationalpark-Modul welche Zeile liefert
SOLL_MODUL = {'neusiedlerSee': 'NeusiedlerSee.regel',
 'hoheTauernKtn': 'HoheTauernKtn.regel',
 'hoheTauernSbg': 'HoheTauernSbg.regel',
 'hoheTauernTir': 'HoheTauernTir.regel',
 'donauAuenNoe': 'DonauAuen.noe',
 'donauAuenWien': 'DonauAuen.wien',
 'thayatal': 'Thayatal.regel',
 'kalkalpen': 'Kalkalpen.regel',
 'gesaeuse': 'Gesaeuse.regel'}

# Schutzgebiete/Formen.lean: jede Fundstelle wörtlich
SOLL_FUNDSTELLEN = {'burgenland.naturschutzgebiet': '§ 21 Bgld. NG',
 'burgenland.landschaftsschutzgebiet': '§ 23 Bgld. NG',
 'burgenland.naturdenkmal': '§ 27 Bgld. NG',
 'burgenland.europaschutzgebiet': '§ 22b Bgld. NG',
 'burgenland.naturpark': '§ 25 Bgld. NG',
 'kaernten.naturschutzgebiet': '§ 23 K-NSG',
 'kaernten.landschaftsschutzgebiet': '§ 25 K-NSG',
 'kaernten.naturdenkmal': '§ 28 K-NSG',
 'kaernten.europaschutzgebiet': '§ 24a K-NSG',
 'kaernten.naturpark': '§ 26 K-NSG',
 'kaernten.biosphaerenpark': '§ 24 K-NBG',
 'niederoesterreich.naturschutzgebiet': '§ 11 NÖ NSchG',
 'niederoesterreich.landschaftsschutzgebiet': '§ 8 NÖ NSchG',
 'niederoesterreich.naturdenkmal': '§ 12 NÖ NSchG',
 'niederoesterreich.europaschutzgebiet': '§ 9 NÖ NSchG',
 'niederoesterreich.naturpark': '§ 13 NÖ NSchG',
 'niederoesterreich.biosphaerenpark': '§ 1 Biosphärenpark-Wienerwald-Gesetz',
 'oberoesterreich.naturschutzgebiet': '§ 25 Oö. NSchG',
 'oberoesterreich.landschaftsschutzgebiet': '§ 11 Oö. NSchG',
 'oberoesterreich.naturdenkmal': '§ 16 Oö. NSchG',
 'oberoesterreich.europaschutzgebiet': '§ 24 Oö. NSchG',
 'oberoesterreich.naturpark': '§ 11 Abs 3 Oö. NSchG',
 'salzburg.naturschutzgebiet': '§ 19 Sbg. NSchG',
 'salzburg.landschaftsschutzgebiet': '§ 16 Sbg. NSchG',
 'salzburg.naturdenkmal': '§ 6 Sbg. NSchG',
 'salzburg.europaschutzgebiet': '§ 22a Sbg. NSchG',
 'salzburg.naturpark': '§ 23 Sbg. NSchG',
 'salzburg.biosphaerenpark': '§ 23a Sbg. NSchG',
 'steiermark.naturschutzgebiet': '§ 7 StNSchG',
 'steiermark.landschaftsschutzgebiet': '§ 8 StNSchG',
 'steiermark.naturdenkmal': '§ 11 StNSchG',
 'steiermark.europaschutzgebiet': '§ 9 StNSchG',
 'steiermark.naturpark': '§ 10 StNSchG',
 'steiermark.biosphaerenpark': '§ 1 StBpG',
 'tirol.naturschutzgebiet': '§ 21 TNSchG',
 'tirol.landschaftsschutzgebiet': '§ 10 TNSchG',
 'tirol.naturdenkmal': '§ 27 TNSchG',
 'tirol.europaschutzgebiet': '§ 14 TNSchG',
 'tirol.naturpark': '§ 12 TNSchG',
 'vorarlberg.naturschutzgebiet': '§ 26 GNL',
 'vorarlberg.landschaftsschutzgebiet': '§ 26 GNL',
 'vorarlberg.naturdenkmal': '§ 28 GNL',
 'vorarlberg.europaschutzgebiet': '§ 26a GNL',
 'vorarlberg.naturpark': '§ 27a GNL',
 'vorarlberg.biosphaerenpark': '§ 27 GNL',
 'wien.naturschutzgebiet': '§ 23 Wr. NSchG',
 'wien.landschaftsschutzgebiet': '§ 24 Wr. NSchG',
 'wien.naturdenkmal': '§ 28 Wr. NSchG',
 'wien.europaschutzgebiet': '§ 22 Wr. NSchG',
 'wien.biosphaerenpark': '§ 1 Wiener Biosphärenparkgesetz',
 'tirol.ruhegebiet': '§ 11 TNSchG'}

SOLL_NOE = "def noeBetretenVerboten (aufBezeichnetemWeg berechtigt : Bool) : Bool := !aufBezeichnetemWeg && !berechtigt"

# Fragen: die Aussagen der Sätze
SOLL_FRAGEN = {'frage_hund_tauern': 'wert .hoheTauernSbg .kern .hund = .leine ∧ wert .hoheTauernSbg .aussen .hund = .leine ∧ wert '
                      '.hoheTauernKtn .kern .hund = .nichtFreilaufend ∧ wert .hoheTauernKtn .aussen .hund = '
                      '.nichtGenannt ∧ wert .hoheTauernTir .kern .hund = .erheblich ∧ wert .hoheTauernTir .aussen '
                      '.hund = .nichtGenannt',
 'frage_noe_querfeldein': 'noeBetretenVerboten false false = true ∧ noeBetretenVerboten true false = false ∧ '
                          'noeBetretenVerboten false true = false',
 'frage_kalkalpen_schwammerl': 'wert .kalkalpen .aussen .pflanzen = .verbotenAusserEigenbedarf ∧ wert .kalkalpen '
                               '.kern .pflanzen = .verboten'}

# Was die Beispielzelle je Verbot nennen muss
WORT_VERBOT = {'aufenthaltEingriff': 'Aufenthalt und Eingriffe verboten',
 'betretenNurWege': 'betreten nur auf markierten Wegen',
 'hundeAnLeine': 'Hunde an die Leine',
 'laerm': 'Lärm',
 'fahrenAbseits': 'Fahren',
 'reitenAbseits': 'Reiten abseits von Wegen',
 'eingriffeUeberGesetz': 'jeder Eingriff verboten',
 'kraftfahrzeuge': 'keine Kraftfahrzeuge',
 'feuer': 'kein Feuer',
 'naturschaedigend': 'die Natur schädigt',
 'wasserguete': 'Wassergüte',
 'neueAnlagen': 'keine neuen Anlagen',
 'pflanzen': 'nichts pflücken',
 'zelten': 'keine Zelt- und Lagerplätze',
 'hundeNichtFrei': 'Hunde nicht frei laufen',
 'streuewiesenBetreten': 'Streuewiesen, Nutzflächen und Brachen von 15. März bis 15. September nicht betreten',
 'wegeNichtVerlassen': 'Wege, Lagerwiesen und Spielplätze nicht verlassen',
 'keineHunde': 'keine Hunde',
 'rad': 'kein Rad',
 'badenCampieren': 'nicht baden und campieren'}

SOLL_TREFFER = 423

SOLL_ZEILEN = ["f20bbca38fb7", "5413e097d66d", "650b8819ea86", "5350f7b0c7d6", "a55ac3a095ac", "6cc5a9855975", "7a1d47671232", "911a4304f13f", "1dc02d7616bf", "e6023656cc93", "1dec34e448db", "e7cfdb4b28c3", "8cd4497fd308", "ca36d7854355", "3a869cc5b342", "f9dfb0195472", "638451c52c2f", "9fb27c42b473", "9daa8da4623d", "37fd948c74ba", "7d681dd07a7f", "a3f1c75fec6e", "e8bd84fb933c", "6e3dfc17a472", "eb7add621464", "65e6bd7d316c"]
SOLL_REST = "432993115c9c"
SOLL_DATEN = "c9d8c3df6865"
SOLL_ANZAHL = {"Burgenland": 9, "Kärnten": 43, "Niederösterreich": 76, "Oberösterreich": 120, "Salzburg": 28,
               "Steiermark": 130, "Tirol": 19, "Vorarlberg": 24, "Wien": 1}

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
    return WORT[k] if k == a else f"Kern: {WORT[k]}<br>Außen: {WORT[a]}"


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
    return {x for f in (ROOT / "stand").glob("*.json") for n in json.loads(f.read_text(encoding="utf-8")).get("normen", [])
            for x in [n.get("dokumentnummer"), *n.get("bekannt", [])]}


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
        pruefe(re.findall(r"Landesnormen/(\w+)/\1\.html", zeile[0]) == nummern.split()[:2], f"{wo}: RIS-Links der Zelle weichen ab")
        quellen = re.search(rf"^  \* {re.escape(park)}, {land}: (.*)$", md, re.M)
        pruefe(bool(quellen) == (len(nummern.split()) > 2) and (not quellen or
               re.findall(r"Landesnormen/(\w+)/\1\.html", quellen.group(1)) == nummern.split()[2:]),
               f"{wo}: Punkt ‚Quellen je Park‘ weicht ab")
        pruefe(f"(AustrianLawLean/Nationalparks/{modul}.lean)" in zeile[0], f"{wo}: Modell-Link fehlt")
        pruefe((MODULE / "Nationalparks" / f"{modul}.lean").is_file(), f"{wo}: Modul fehlt")

    koepfe = [z for z, n in zip(md.split("\n"), md.split("\n")[1:] + [""]) if z.startswith("|") and n.startswith("|---")]
    pruefe(koepfe == SOLL_KOEPFE, f"Tabellenköpfe weichen ab: {koepfe}")
    ueb = (MODULE / "Schutzgebiete/Uebersicht.lean").read_text(encoding="utf-8")
    arme = re.search(r"def wert : Zeile → Zone → Thema → Wert\n((?:\s*\| \.\w+ => [\w.]+\n)+)", ueb)
    pruefe(bool(arme) and dict(re.findall(r"\| \.(\w+) => ([\w.]+)", arme.group(1))) == SOLL_MODUL,
           "Uebersicht.wert bindet eine Zeile an das falsche Modul")

    # Länder: verlinkte Paragrafen gegen das Modul
    formen = (MODULE / "Schutzgebiete/Formen.lean").read_text(encoding="utf-8")
    fund = {(l, s): p for l, s, p in re.findall(r"\| \.(\w+), \.(\w+) => some \"([^\"]+)\"", formen)}
    kuerzel = ["burgenland", "kaernten", "niederoesterreich", "oberoesterreich", "salzburg", "steiermark", "tirol",
               "vorarlberg", "wien"]
    pruefe({f"{l}.{s}": p for (l, s), p in fund.items()} == SOLL_FUNDSTELLEN, "Formen: Fundstellen weichen ab")
    pruefe(SOLL_NOE in formen, "Formen: noeBetretenVerboten weicht ab")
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

    for zeile, l in zip(beispiele, [l for l in kuerzel if l != "niederoesterreich"]):
        for v in SOLL_VERBOTE[l].split():
            pruefe(WORT_VERBOT[v] in zeile[1], f"Beispiele {l}: Zelle nennt das Verbot {v} nicht")
    fragen = (MODULE / "Fragen/Schutzgebiete.lean").read_text(encoding="utf-8")
    ist = {n: " ".join(a.split()) for n, a in re.findall(r"^theorem (\w+) :\s*(.*?):= by", fragen, re.M | re.S)}
    pruefe(ist == SOLL_FRAGEN, f"Fragen: Aussagen weichen ab: {ist}")

    # Liste
    treffer = json.loads(TREFFER.read_text(encoding="utf-8"))
    pruefe(len(treffer) == SOLL_TREFFER, f"Trefferliste: {len(treffer)} statt {SOLL_TREFFER}")
    gelistet = {(e["land"], e["nr"]) for e in daten}
    for t in treffer:
        pruefe(((t["land"], t["nr"]) in gelistet) != bool(t.get("ausgeschlossen")),
               f"Liste: Treffer weder gelistet noch begründet ausgeschlossen (oder beides): {t['land']} {t['nr']}")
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
