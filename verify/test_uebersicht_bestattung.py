#!/usr/bin/env python3
"""Die Tabellen der Seite site/bestattung.md Zelle für Zelle (samt Spaltenköpfen, Zeilenzahl und vollen RIS-Links) gegen
die hier festgehaltenen Sollwerte, die Sollwerte gegen das Lean-Modul `Bestattung/Uebersicht.lean` (Fristen, Reihenfolge,
Ruhejahre, Fehlgeburt, Urnen-Überführung) und eine Prüfsumme des Textes außerhalb der Tabellen.

`--summen` gibt die Prüfsumme neu aus (nach neuem Lesen am RIS)."""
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
ANZAHL_ZEILEN = 27

SOLL_KOEPFE = [
    ["Land", "Frühestens", "Spätestens", "Wer entscheidet", "Gesetz und Modell"],
    ["Land", "Urne daheim", "Urne anderswo als am Friedhof", "Mindestruhezeit", "Gesetz und Modell"],
    ["Land", "Tod melden bei", "Überführung ins Ausland"],
]
SOLL_TABELLEN = [
    [
        ["Burgenland", "24 Stunden nach der Totenbeschau", "8 Tage nach der Totenbeschau; länger bei amtlicher Freigabe oder mit Bewilligung", "Ehegatte, eingetragener Partner, Lebensgefährte (nur die Art)", "[§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020402/LBG40020402.html) · [§ 20](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020403/LBG40020403.html) · [Modell](AustrianLawLean/BgldLBG/Fristen.lean) · [Reihenfolge](AustrianLawLean/BgldLBG/Grab.lean)"],
        ["Kärnten", "36 Stunden nach dem Tod", "keine feste Frist", "Ehegatte oder eingetragener Partner, volljährige Nachkommen, Vorfahren", "[§ 13](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40013037/LKT40013037.html) · [§ 14](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40017354/LKT40017354.html) · [Modell](AustrianLawLean/KtnBStG/Fristen.lean) · [Reihenfolge](AustrianLawLean/KtnBStG/Bestimmung.lean)"],
        ["Niederösterreich", "im Gesetz keine Mindestzeit", "4 Tage nach der Todesbescheinigung, mit Kühlung 10; länger, wenn die Verwesung verzögert wird", "Ehegatte oder eingetragener Partner, Lebensgefährte, Kinder (nur die Art)", "[§ 11](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40014724/LNO40014724.html) · [§ 12](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40014725/LNO40014725.html) · [Modell](AustrianLawLean/NOeBestG/Fristen.lean) · [Reihenfolge](AustrianLawLean/NOeBestG/Bestimmung.lean)"],
        ["Oberösterreich", "48 Stunden nach dem Tod", "vor Ablauf von 96 Stunden nach dem Tod, mit Kühlung vor 10 Tagen; später mit Bewilligung", "Ehegatte, Partner oder Lebensgefährte, Nachkommen, Vorfahren; nur wer selbst bestattet", "[§ 15](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024874/LOO40024874.html) · [§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024876/LOO40024876.html) · [§ 10](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024871/LOO40024871.html) · [Modell](AustrianLawLean/OoeLBG/Fristen.lean) · [Reihenfolge](AustrianLawLean/OoeLBG/Grab.lean)"],
        ["Salzburg", "in der Regel 48 Stunden nach dem Tod", "in der Regel vor Ablauf von 96 Stunden nach dem Tod, im Kühlraum bis 10 Tage; Ausnahmen möglich", "Ehegatte oder eingetragener Partner, volljährige Kinder, Eltern", "[§ 15](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40020416/LSB40020416.html) · [§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB12005880/LSB12005880.html) · [Modell](AustrianLawLean/SbgLBG/Fristen.lean) · [Reihenfolge](AustrianLawLean/SbgLBG/Bestimmung.lean)"],
        ["Steiermark", "sobald der Totenbeschauschein vorliegt", "vor Ablauf von 14 Tagen nach dem Tod; länger nur ohne gesundheitliche Bedenken oder mit Konservierung, mit Anzeige", "Ehegatte oder eingetragener Partner, volljährige Kinder, Eltern", "[§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000218/LST40000218.html) · [§ 23](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40035726/LST40035726.html) · [Modell](AustrianLawLean/StmkLBG/Fristen.lean) · [Reihenfolge](AustrianLawLean/StmkLBG/Angehoerige.lean)"],
        ["Tirol", "nach der Totenbeschau", "in der Regel 7 Tage nach dem Tod; aus privaten Gründen länger mit Bewilligung der Gemeinde, nach unserer Lesart höchstens 3 Monate nach dem Tod", "im Landesgesetz nicht geregelt (siehe unten)", "[§ 30](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051850/LTI40051850.html) · [§ 32](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051851/LTI40051851.html) · [Modell](AustrianLawLean/TirGSDG/Bestattung.lean)"],
        ["Vorarlberg", "im Gesetz keine Mindestzeit", "72 Stunden nach dem Tod (oder dem Auffinden), mit Kühlung 10 Tage; später mit Genehmigung", "Ehegatte, eingetragener Partner, Lebensgefährte", "[§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40005450/LVB40005450.html) · [§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40033028/LVB40033028.html) · [Modell](AustrianLawLean/VbgBestG/Fristen.lean) · [Reihenfolge](AustrianLawLean/VbgBestG/Bestimmung.lean)"],
        ["Wien", "im Gesetz keine Mindestzeit", "keine feste Frist; kümmert sich 5 Tage nach der Todesbescheinigung niemand, tut es der Magistrat", "wer die Bestattung beauftragt (nur die Art)", "[§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016401/LWI40016401.html) · [§ 28](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40012877/LWI40012877.html) · [Modell](AustrianLawLean/WrLBG/Bestattung.lean)"],
    ],
    [
        ["Burgenland", "Nein. Bis zur Beisetzung bleibt die Urne beim Bestatter.", "Beisetzen ist möglich, wenn keine privaten oder öffentlichen Interessen verletzt werden, nie in Gewässern. Vorher den Bürgermeister des Beisetzungsorts verständigen.", "10 Jahre", "[§ 23](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020406/LBG40020406.html) · [§ 24](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020407/LBG40020407.html) · [§ 27](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020410/LBG40020410.html) · [Modell](AustrianLawLean/BgldLBG/Aussen.lean) · [Grab](AustrianLawLean/BgldLBG/Grab.lean)"],
        ["Kärnten", "nach unserer Lesart nur in einer bewilligten Familienanlage", "nur in einer Bestattungsanlage (auch Naturbestattung dort)", "keine Zahl; Gräber werden mindestens 10 Jahre vergeben", "[§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40009201/LKT40009201.html) · [§ 20](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40013040/LKT40013040.html) · [§ 26](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40013044/LKT40013044.html) · [Modell](AustrianLawLean/KtnBStG/Bestimmung.lean)"],
        ["Niederösterreich", "Bewilligung der Gemeinde, dazu die Zustimmung des Eigentümers", "ebenso mit Bewilligung; abzulehnen nur bei Verstoß gegen den Anstand", "10 Jahre", "[§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40014730/LNO40014730.html) · [§ 19](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40014732/LNO40014732.html) · [Modell](AustrianLawLean/NOeBestG/Bestimmung.lean) · [Grab](AustrianLawLean/NOeBestG/Grab.lean)"],
        ["Oberösterreich", "Bewilligung der Gemeinde, nicht an allgemein zugänglichem Ort", "mit Bewilligung der Gemeinde; Verstreuen nur auf einer Wiese im Friedhof oder Urnenhain", "keine Zahl; die Friedhofsordnung regelt die Wiederbelegung", "[§ 21](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024879/LOO40024879.html) · [§ 21a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024880/LOO40024880.html) · [§ 34](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40010401/LOO40010401.html) · [Modell](AustrianLawLean/OoeLBG/Grab.lean)"],
        ["Salzburg", "Bewilligung des Bürgermeisters möglich", "ebenso, nicht gegen den öffentlichen Anstand. Verstreuen außerhalb eines Friedhofs ist verboten.", "10 Jahre bei Erdgräbern", "[§ 21](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40010907/LSB40010907.html) · [§ 21a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40010908/LSB40010908.html) · [§ 29](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB12005890/LSB12005890.html) · [§ 2 Verordnung](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40006521/LSB40006521.html) · [Modell](AustrianLawLean/SbgLBG/Bestimmung.lean) · [Grab](AustrianLawLean/SbgLBG/Grab.lean)"],
        ["Steiermark", "Bewilligung der Gemeinde, wenn sicher kein Missbrauch zu erwarten ist, der Anstand gewahrt bleibt und der Wille der verstorbenen Person nicht dagegen steht (unsere Lesart)", "mit Bewilligung der Gemeinde; Vergraben oder Verstreuen nur in genehmigten Bestattungsanlagen", "keine Zahl; die Friedhofsordnung regelt die Wiederbelegung", "[§ 24](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000225/LST40000225.html) · [§ 36](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000237/LST40000237.html) · [Modell](AustrianLawLean/StmkLBG/Grab.lean)"],
        ["Tirol", "Bewilligung der Bezirksverwaltungsbehörde; sonst binnen 14 Tagen beisetzen", "ebenso mit Bewilligung, auch im Erdgrab (biologisch abbaubare Urne); Verstreuen verboten", "10 Jahre bei Erdgräbern", "[§ 32](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051851/LTI40051851.html) · [§ 33](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051852/LTI40051852.html) · [§ 41a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051857/LTI40051857.html) · [Modell](AustrianLawLean/TirGSDG/Bestattung.lean)"],
        ["Vorarlberg", "nur ausnahmsweise mit Genehmigung des Bürgermeisters", "ebenso", "keine Zahl; die Friedhofsordnung legt sie fest", "[§ 25](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40005467/LVB40005467.html) · [§ 31](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40005471/LVB40005471.html) · [Modell](AustrianLawLean/VbgBestG/Bestimmung.lean)"],
        ["Wien", "ausnahmsweise mit Bewilligung des Magistrats und schriftlicher Zustimmung der Eigentümer", "nur Privatbegräbnisstätte auf Privatgrund eines nahen Angehörigen, mit Bewilligung; Verstreuen nur in Bestattungsanlagen", "im Gesetz keine", "[§ 25](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016403/LWI40016403.html) · [§ 25a](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016404/LWI40016404.html) · [§ 30](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40016406/LWI40016406.html) · [Modell](AustrianLawLean/WrLBG/Urne.lean)"],
    ],
    [
        ["Burgenland", "Totenbeschauer [§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020386/LBG40020386.html)", "Leichenpass der Bezirksverwaltungsbehörde [§ 24](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40020407/LBG40020407.html)"],
        ["Kärnten", "Bürgermeister [§ 1](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT12000274/LKT12000274.html)", "Bewilligung der Bezirksverwaltungsbehörde, wenn die Leiche Kärnten verlässt [§ 16](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40013039/LKT40013039.html)"],
        ["Niederösterreich", "Gemeinde, Totenbeschauer oder Bestatter, unverzüglich (nicht bei Tod im Spital) [§ 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40009923/LNO40009923.html)", "internationales Abkommen; beide Gemeinden werden schriftlich verständigt [§ 18](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40014731/LNO40014731.html)"],
        ["Oberösterreich", "Totenbeschauer oder Gemeindeamt [§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024865/LOO40024865.html)", "internationale Abkommen [§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40024881/LOO40024881.html)"],
        ["Salzburg", "Totenbeschauer [§ 3](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40006754/LSB40006754.html)", "für das Ausland nicht eigens geregelt [§ 22](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40005715/LSB40005715.html)"],
        ["Steiermark", "Gemeinde oder Totenbeschauer [§ 4](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000205/LST40000205.html)", "Bewilligung der Bezirksverwaltungsbehörde [§ 25](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000226/LST40000226.html)"],
        ["Tirol", "Gemeinde oder Totenbeschauer [§ 30](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051850/LTI40051850.html)", "Leichenpass und Bescheinigung der Bezirksverwaltungsbehörde [§ 42](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40051847/LTI40051847.html) [§ 43](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40012561/LTI40012561.html)"],
        ["Vorarlberg", "Bürgermeister oder Totenbeschauer [§ 5](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40005452/LVB40005452.html)", "Genehmigung der Bezirkshauptmannschaft; Abkommen mit anderen Staaten gehen vor [§ 20](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40033027/LVB40033027.html)"],
        ["Wien", "Magistrat [§ 2](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40005112/LWI40005112.html)", "Leichenpass des Magistrats [§ 17](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40005127/LWI40005127.html)"],
    ],
]
# SHA-256 (10 Stellen) des Textes außerhalb der Tabellen.
SOLL_REST = "c20fb53e93"

fehler: list[str] = []


def summe(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:10]


def definition(name: str) -> dict[str, object]:
    """Liest `def <name> : Bundesland → …` des Moduls: Land → Wert (int, str, Liste oder None)."""
    start = MODUL.index(f"def {name} : Bundesland")
    block = MODUL[start:MODUL.index("\n\n", start)]
    werte: dict[str, object] = {}
    for muster, wert in re.findall(r"^  \| ([^=]+?) => (.+)$", block, re.M):
        if wert.startswith("some "):
            w: object = wert[5:].lstrip(".")
            w = int(w) if str(w).isdigit() else w
        elif wert.startswith("["):
            w = re.findall(r'"([^"]*)"', wert)
        else:
            w = None
        for n in muster.split("|"):
            werte[n.strip().lstrip(".")] = w
    return {land: werte.get(k, werte.get("_")) for land, k in KENNUNG.items()}


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip().strip("|").split("|")]


def tabellen() -> tuple[list[tuple[list[str], list[list[str]]]], str]:
    """Alle Tabellen der Seite (Kopfzeile, Zeilen) und der übrige Text."""
    tab: list[tuple[list[str], list[list[str]]]] = []
    rest: list[str] = []
    drin = False
    for z in SEITE.splitlines():
        if z.startswith("|"):
            if not drin:
                tab.append((zellen(z), []))
                drin = True
            elif not z.startswith("|---"):
                tab[-1][1].append(zellen(z))
        else:
            drin = False
            rest.append(z)
    return tab, "\n".join(rest)


def aufzaehlung(namen: list[str], satz: str) -> list[str]:
    return [n for n in LAENDER if re.search(rf"\b(?:{n}|{n.replace('Steiermark', 'der Steiermark')})\b", satz)]


def main() -> int:
    tab, rest = tabellen()
    if "--summen" in sys.argv:
        print("SOLL_REST:", summe(rest))
        return 0
    if len(tab) != len(SOLL_KOEPFE):
        print(f"FEHLER: {len(tab)} Tabellen statt {len(SOLL_KOEPFE)}")
        return 1
    anzahl = sum(len(zl) for _, zl in tab)
    if anzahl != ANZAHL_ZEILEN:
        fehler.append(f"{anzahl} Tabellenzeilen statt {ANZAHL_ZEILEN}")
    for nr, ((kopf, zl), skopf, soll) in enumerate(zip(tab, SOLL_KOEPFE, SOLL_TABELLEN), 1):
        if kopf != skopf:
            fehler.append(f"Tabelle {nr}: Kopf {kopf}")
        if [z[0] for z in soll] != LAENDER or len(zl) != len(soll):
            fehler.append(f"Tabelle {nr}: {len(zl)} Zeilen, Länder {[z[0] for z in zl]}")
        for ist, s in zip(zl, soll):
            for spalte, (a, b) in enumerate(zip(ist, s)):
                if a != b:
                    fehler.append(f"Tabelle {nr}, {s[0]}, Spalte {spalte + 1}: {a!r} statt {b!r}")
            if len(ist) != len(s):
                fehler.append(f"Tabelle {nr}, {s[0]}: {len(ist)} Zellen statt {len(s)}")
    if summe(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert")

    # Die Sollwerte selbst gegen das Modul.
    frueh = definition("fruehestensStunden")
    hoechst = definition("hoechstTage")
    kuehl = definition("mitKuehlungTage")
    wer = definition("entscheidet")
    ruhe = definition("ruhejahre")
    nach_beschau = int(re.search(r"def fruehestensNachBeschauStunden : Nat := (\d+)", MODUL)[1])
    in_stunden = {"Oberösterreich", "Salzburg", "Vorarlberg"}
    for land, fr, sp, werzelle, _ in SOLL_TABELLEN[0]:
        soll = nach_beschau if land == "Burgenland" else frueh[land]
        zahlen = [int(x) for x in re.findall(r"\d+", fr)]
        if zahlen != ([soll] if soll is not None else []):
            fehler.append(f"{land}: frühestens {zahlen}, Modul {soll}")
        h = hoechst[land]
        if h is None:
            if re.search(r"\d", sp):
                fehler.append(f"{land}: spätestens {sp!r}, Modul keine")
        else:
            erwartet = f"{h * 24} Stunden" if land in in_stunden else str(h)
            if not re.search(rf"(?<!\d){erwartet}(?!\d)", sp):
                fehler.append(f"{land}: spätestens {sp!r} ohne {erwartet!r}")
        if kuehl[land] is not None and str(kuehl[land]) not in re.findall(r"\d+", sp):
            fehler.append(f"{land}: Kühlfrist {kuehl[land]} fehlt in {sp!r}")
        namen = wer[land]
        if namen and not werzelle.startswith(", ".join(namen)):
            fehler.append(f"{land}: Reihenfolge {werzelle!r}, Modul {namen}")
    for land, _, _, ruhezelle, _ in SOLL_TABELLEN[1]:
        jahre = ruhe[land]
        if jahre is not None and not ruhezelle.startswith(f"{jahre} Jahre"):
            fehler.append(f"{land}: Ruhezeit {ruhezelle!r}, Modul {jahre}")
        if jahre is None and not ruhezelle.startswith(("keine Zahl", "im Gesetz keine")):
            fehler.append(f"{land}: Ruhezeit {ruhezelle!r}, das Modul nennt keine")

    satz = " ".join(rest.split())
    urnen = definition("urneUeberfuehrungOhneBewilligung")
    m = re.search(r"Urnen brauchen dafür in (.+?) keine Bewilligung", satz)
    if not m or aufzaehlung(LAENDER, m[1]) != [n for n in LAENDER if urnen[n] == "true"]:
        fehler.append("Urnen-Überführung: Länder passen nicht zum Modul")
    frucht = definition("fehlgeburtRegel")
    m = re.search(r"Bestattet werden muss eine Fehlgeburt in (.+?)\. In Kärnten", satz)
    if not m or aufzaehlung(LAENDER, m[1]) != [n for n in LAENDER if frucht[n] == "pflicht"]:
        fehler.append("Fehlgeburt: Länder passen nicht zum Modul")

    for pfad in re.findall(r"\]\((AustrianLawLean/[^)#]+)\)", SEITE):
        if not (ROOT / pfad).is_file():
            fehler.append(f"Modul fehlt: {pfad}")

    for f in fehler:
        print("FEHLER:", f)
    if not fehler:
        print(f"OK: {anzahl} Zeilen der Seite bestattung.md gegen Bestattung/Uebersicht.lean")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
