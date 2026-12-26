#!/usr/bin/env python3
"""Die Zellen der Seite site/hunde.md gegen die Sätze in `AustrianLawLean/Hundehaltung/Uebersicht.lean` und gegen
die hier festgehaltenen Prüfsummen (jede Tabellenzeile mit Land, Links, Nummern und Texten, der Rest der Seite)."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/hunde.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Hundehaltung/Uebersicht.lean").read_text(encoding="utf-8")

# Reihenfolge der Zeilen: Name auf der Seite und Konstruktor im Modul
LAENDER = [("Wien", "wien"), ("Niederösterreich", "niederoesterreich"), ("Oberösterreich", "oberoesterreich"),
           ("Salzburg", "salzburg"), ("Steiermark", "steiermark"), ("Tirol", "tirol"), ("Kärnten", "kaernten"),
           ("Burgenland", "burgenland"), ("Vorarlberg", "vorarlberg")]
KOPF1 = "| Land | Leine oder Maulkorb im Ort | Rassenliste | Sachkunde | Haftpflicht | Meldung |"
KOPF2 = "| Land | Hundeabgabe ab Alter | befreit | Höchstzahl Hunde | Mindestalter |"

# Prüfsummen (sha256, zehn Zeichen) der Tabellenzeilen und des übrigen Textes. Wer die Seite ändert, ändert sie hier mit.
ZEILEN1 = ["cd2932d898", "447119f033", "f1c6f4003e", "13d2494b98", "b3e5fd1205", "7fdb28c216", "a03ba30f8a", "06799bedf4", "67fb2b6ba6"]
ZEILEN2 = ["f9930d4c49", "f8aff4c14b", "e3e73a062b", "c777078303", "24194743a5", "b44810fe53", "1040f7cb92", "f8cd403bb7", "4191c8e8a5"]
REST = "65042eb061"

fehler: list[str] = []


def summe(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def tabelle(kopf: str) -> list[str]:
    zeilen = []
    for z in SEITE[SEITE.index(kopf):].splitlines()[2:]:
        if not z.startswith("|"):
            break
        zeilen.append(z)
    return zeilen


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def satz(name: str) -> str:
    """Der erwartete Wert aus dem Satz `theorem name : … = ⟨…⟩ := by`."""
    m = re.search(rf"theorem {name} :\s*zeile2? \.\w+ =\s*⟨(.*?)⟩ := by", MODUL, re.S)
    if not m:
        fehler.append(f"Satz {name} nicht gefunden")
        return ""
    return " ".join(m[1].split())


# Je Land und Spalte: der Wert im Satz des Moduls und der sichtbare Zellentext der Seite, beide exakt.
SOLL = {
    ('uebersicht_hunde', 'wien'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb; in Parks Leine; bei Menschenansammlungen Maulkorb'),
        ('12',
         '12 Rassen (Verordnung): Hundeführschein'),
        ('.vorAnschaffung',
         'Nachweis vor der Anschaffung'),
        ('.summe 72500000',
         '725.000 €'),
        ('.tage 14 / .abMonate 3',
         '14 Tage ab 3 Monaten'),
    ],
    ('uebersicht_hunde', 'niederoesterreich'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb (im Ortsbereich)'),
        ('8',
         '8 Rassen (Gesetz)'),
        ('.stunden 3',
         '3 Stunden'),
        ('.summe 72500000',
         '725.000 €'),
        ('.unverzueglich / .ohne',
         'sofort (unverzüglich)'),
    ],
    ('uebersicht_hunde', 'oberoesterreich'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb (im Ortsgebiet); großer Hund ohne Prüfung: beides'),
        ('6',
         '6 Rassen (Gesetz)'),
        ('.stunden 6',
         '6 Stunden mit Prüfung'),
        ('.summe 72500000',
         '725.000 €'),
        ('.werktage 5 / .ueberWochen 12',
         '5 Werktage, Hunde über 12 Wochen'),
    ],
    ('uebersicht_hunde', 'salzburg'): [
        ('some .keine',
         'Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen'),
        ('0',
         'keine Liste'),
        ('.stunden 2',
         '2 Stunden'),
        ('.summe 72500000',
         '725.000 €'),
        ('.wochen 1 / .ueberWochen 12',
         '1 Woche, Hunde über 12 Wochen'),
    ],
    ('uebersicht_hunde', 'steiermark'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb; in Parks Leine'),
        ('0',
         'keine Liste'),
        ('.stunden 4',
         '4 Stunden'),
        ('.summe 72500000',
         '725.000 €'),
        ('.wochen 4 / .ueberMonate 3',
         '4 Wochen, Hunde über 3 Monate'),
    ],
    ('uebersicht_hunde', 'tirol'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb (in Ortschaften)'),
        ('0',
         'keine Liste'),
        ('.einheiten 3',
         '3 Einheiten zu 50 Minuten'),
        ('.ohneSumme',
         'Pflicht, keine Mindestsumme'),
        ('.wochen 1 / .ueberMonate 3',
         '1 Woche, Hunde über 3 Monate'),
    ],
    ('uebersicht_hunde', 'kaernten'): [
        ('some .leineOderMaulkorb',
         'Leine oder Maulkorb an belebten Orten; sonst eines davon mitführen'),
        ('0',
         'keine Liste'),
        ('.nichtGeregelt',
         'nicht geregelt'),
        ('.nichtGeregelt',
         'nicht geregelt'),
        ('.monate 1 / .ueberMonate 3',
         '1 Monat (zur Abgabe), Hunde über 3 Monate'),
    ],
    ('uebersicht_hunde', 'burgenland'): [
        ('some .keine',
         'Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen'),
        ('0',
         'keine Liste'),
        ('.nurAuffaellig',
         'nur für auffällige Hunde'),
        ('.nurAuffaellig 75000000',
         'nur auffällige: 750.000 €'),
        ('.wochen 2 / .ueberWochen 12',
         '2 Wochen, Hunde über 12 Wochen'),
    ],
    ('uebersicht_hunde', 'vorarlberg'): [
        ('some .keine',
         'Keine allgemeine Leinenpflicht, aber niemanden gefährden oder belästigen; die Gemeinde kann Leine anordnen (Spielplatz: beides)'),
        ('15',
         '15 Rassen und Kreuzungen (Bewilligung)'),
        ('.nichtGeregelt',
         'nicht geregelt'),
        ('.nichtGeregelt',
         'nicht geregelt'),
        ('.nichtGeregelt / .ohne',
         'nicht geregelt'),
    ],
    ('uebersicht_abgabe', 'wien'): [
        ('.ab (.ueberMonate 3)',
         'über 3 Monate'),
        ('[.blindenOderHilflose, .assistenz, .therapie, .rettungshund, .tierheimUebernahme, .tierschutzverein, .tierhaendler, .verwaltung, .voelkerrecht]',
         'Blindenführ-, Hilfs- und Therapiehunde, Rettungshunde, Tierheimhunde (3 Jahre), Tierschutzvereine, Tierhändler, Behörden'),
        ('.keine',
         'keine Höchstzahl'),
        ('.fuehrschein 16',
         'Führschein ab 16 (Listenhund)'),
    ],
    ('uebersicht_abgabe', 'niederoesterreich'): [
        ('.ab (.ueberMonate 3)',
         'über 3 Monate'),
        ('[.blindenOderHilflose, .diensthundBund, .diensthundOeffentlich, .sonstigerNutzhundNoe, .tierheim]',
         'Blindenführ- und Hilfshunde, Diensthunde, geprüfte Nutzhunde, Tierheim; sonstige Nutzhunde zahlen weniger'),
        ('.haushalt 5 2',
         '5 je Haushalt, davon 2 Listen- oder auffällige'),
        ('.keines',
         'kein Alter genannt'),
    ],
    ('uebersicht_abgabe', 'oberoesterreich'): [
        ('.ab .nichtGenannt',
         'kein Alter genannt'),
        ('[.diensthundOeffentlich, .assistenz, .bewachungsunternehmen, .tierheim]',
         'Dienst- und Assistenzhunde, Hunde von Bewachungsunternehmen, Tierheim'),
        ('.grosseGleichzeitig 2',
         '2 große Hunde gleichzeitig führen'),
        ('.halten 16',
         '16 (Halten)'),
    ],
    ('uebersicht_abgabe', 'salzburg'): [
        ('.keinLandesgesetz',
         'kein Landesgesetz gefunden'),
        ('[]',
         '–'),
        ('.keine',
         'keine Höchstzahl'),
        ('.gefaehrlichEigenberechtigt',
         'volljährig (gefährliche)'),
    ],
    ('uebersicht_abgabe', 'steiermark'): [
        ('.ab (.ueberMonate 3)',
         'über 3 Monate'),
        ('[.diensthundOeffentlich, .forstJagdschutz, .blindenOderHilflose, .assistenz, .therapie, .bewachungsunternehmen, .tierheim]',
         'Dienst- und Forstschutzhunde, Blinden-, Hilfs-, Assistenz- und Therapiehunde, Hunde von Bewachungsunternehmen, Tierheim'),
        ('.keine',
         'keine Höchstzahl'),
        ('.keines',
         'kein Alter genannt'),
    ],
    ('uebersicht_abgabe', 'tirol'): [
        ('.ab (.ueberMonate 3)',
         'über 3 Monate'),
        ('[.assistenz]',
         'Assistenzhunde'),
        ('.keine',
         'keine Höchstzahl'),
        ('.keines',
         'kein Alter genannt'),
    ],
    ('uebersicht_abgabe', 'kaernten'): [
        ('.ab (.ueberMonate 3)',
         'über 3 Monate'),
        ('[.assistenz, .diensthundBund]',
         'Assistenz- und Diensthunde'),
        ('.keine',
         'keine Höchstzahl'),
        ('.keines',
         'kein Alter genannt'),
    ],
    ('uebersicht_abgabe', 'burgenland'): [
        ('.ab (.abWochen 6)',
         'ab 6 Wochen'),
        ('[.blindenOderHilflose, .diensthundBund, .therapie]',
         'Blinden- und Hilfshunde, Diensthunde, Therapiehunde'),
        ('.bewilligungUeber 4',
         'mehr als 4 nur mit Bewilligung'),
        ('.auffaellig 18',
         '18 (auffällige)'),
    ],
    ('uebersicht_abgabe', 'vorarlberg'): [
        ('.keinLandesgesetz',
         'kein Landesgesetz gefunden'),
        ('[]',
         '–'),
        ('.keine',
         'keine Höchstzahl'),
        ('.keines',
         'kein Alter genannt'),
    ],
}


def teile(werte: str) -> list[str]:
    """Die Felder eines Tupels, Listen in eckigen Klammern bleiben ein Feld."""
    out, tiefe, aktuell = [], 0, ""
    for c in werte:
        tiefe += {"[": 1, "(": 1, "]": -1, ")": -1}.get(c, 0)
        if c == "," and tiefe == 0:
            out.append(aktuell.strip())
            aktuell = ""
        else:
            aktuell += c
    return out + [aktuell.strip()]


def pruefen(kopf, praefix, summen):
    zeilen = tabelle(kopf)
    if len(zeilen) != len(LAENDER):
        fehler.append(f"{kopf}: {len(zeilen)} Zeilen statt {len(LAENDER)}")
    for i, (z, (name, kennung)) in enumerate(zip(zeilen, LAENDER)):
        c = zellen(z)
        if not c or not c[0].startswith(f"**{name}**"):
            fehler.append(f"Zeile {i + 1}: {name} erwartet")
        for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", z):
            if not (ROOT / p).is_file():
                fehler.append(f"{name}: {p} gibt es nicht")
        werte = teile(satz(f"{praefix}_{kennung}"))
        if praefix == "uebersicht_hunde" and len(werte) == 6:
            werte = werte[:4] + [f"{werte[4]} / {werte[5]}"]
        soll = SOLL[(praefix, kennung)]
        sichtbar = [x.split("<br>")[0] for x in c[1:]]
        if len(werte) != len(soll) or len(sichtbar) != len(soll):
            fehler.append(f"{name}: {len(sichtbar)} Zellen, {len(werte)} Werte")
            continue
        for spalte, (wert, text, (w_soll, t_soll)) in enumerate(zip(werte, sichtbar, soll), 1):
            if wert != w_soll:
                fehler.append(f"{name}, Spalte {spalte}: Wert im Modul {wert!r} statt {w_soll!r}")
            if text != t_soll:
                fehler.append(f"{name}, Spalte {spalte}: Zelle {text!r} statt {t_soll!r}")
        if i >= len(summen) or summe(z) != summen[i]:
            fehler.append(f"{name}: Zeile geändert (Prüfsumme {summe(z)})")


pruefen(KOPF1, "uebersicht_hunde", ZEILEN1)
pruefen(KOPF2, "uebersicht_abgabe", ZEILEN2)
# Zahl aller Tabellenzeilen: je Tabelle Kopf, Trennzeile und neun Länder
alle = SEITE.splitlines()
anzahl = sum(z.startswith("|") for z in alle)
if anzahl != 2 * (2 + len(LAENDER)):
    fehler.append(f"{anzahl} Tabellenzeilen statt {2 * (2 + len(LAENDER))}")
# Alles andere: die Seite ohne die achtzehn Länderzeilen (nach Stelle, nicht nach Anfang)
laender_zeilen: set[int] = set()
for kopf in (KOPF1, KOPF2):
    start = alle.index(kopf) + 2
    laender_zeilen.update(range(start, start + len(LAENDER)))
rest = "\n".join(z for i, z in enumerate(alle) if i not in laender_zeilen)
if summe(rest) != REST:
    fehler.append(f"Text außerhalb der Länderzeilen geändert (Prüfsumme {summe(rest)})")
for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", rest):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print("OK: Seite Hunde stimmt mit dem Modul und den Prüfsummen überein")
