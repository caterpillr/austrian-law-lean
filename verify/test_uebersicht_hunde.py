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
ZEILEN1 = ["1ac989ad1e", "447119f033", "8bc7439433", "e41aa3565d", "b3e5fd1205", "7fdb28c216", "a662f4f48a", "0db4a19de8", "24469ec1ab"]
ZEILEN2 = ["daf30eeec9", "5e1a7ead38", "cdab64d793", "1aa8f61555", "9006fafab4", "e51abe4a8f", "a10132408c", "bbce54d6f2", "92e7c9aee6"]
REST = "160e1b4b95"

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


def zahl(wert: str) -> int:
    return int(re.search(r"\d+", wert)[0])


def euro(cent: int) -> str:
    return f"{cent // 100:,}".replace(",", ".") + " €"


GRUND = {"blindenOderHilflose": "Blinden", "assistenz": "Assistenz", "therapie": "Therapie", "diensthundBund": "Dienst",
         "diensthundOeffentlich": "Dienst", "forstJagdschutz": "Forst", "bewachungsunternehmen": "Bewachung",
         "tierheim": "Tierheim", "sonstigerNutzhundNoe": "Nutz"}


def erwartet1(w: list[str]) -> list[list[str]]:
    """Je Zelle die Zeichenfolgen, die darin vorkommen müssen."""
    leine, rassen, sach, haft, frist, schwelle = w
    a = {"some .leineOderMaulkorb": ["Leine oder Maulkorb"], "some .keine": ["keine Pflicht im Landesgesetz"]}[leine]
    b = [f"{rassen} Rassen"] if rassen != "0" else ["keine Liste"]
    if sach == ".vorAnschaffung":
        c = ["vor der Anschaffung"]
    elif sach.startswith(".stunden"):
        c = [f"{zahl(sach)} Stunden"]
    elif sach.startswith(".einheiten"):
        c = [f"{zahl(sach)} Einheiten"]
    else:
        c = {".nurAuffaellig": ["nur für auffällige"], ".nichtGeregelt": ["nicht geregelt"]}[sach]
    if haft.startswith(".summe"):
        d = [euro(zahl(haft))]
    elif haft.startswith(".nurAuffaellig"):
        d = ["nur auffällige", euro(zahl(haft))]
    else:
        d = {".ohneSumme": ["keine Mindestsumme"], ".nichtGeregelt": ["nicht geregelt"]}[haft]
    if frist == ".unverzueglich":
        e = ["sofort"]
    elif frist.startswith(".werktage"):
        e = [f"{zahl(frist)} Werktage"]
    elif frist.startswith(".wochen"):
        e = [f"{zahl(frist)} Woche"]
    elif frist.startswith(".monate"):
        e = [f"{zahl(frist)} Monat"]
    else:
        e = {".nichtErfasst": ["nicht erfasst"], ".nichtGeregelt": ["nicht geregelt"]}[frist]
    if schwelle.startswith(".ueberWochen"):
        e = e + [f"über {zahl(schwelle)} Wochen"]
    elif schwelle.startswith(".ueberMonate"):
        e = e + [f"über {zahl(schwelle)} Monate"]
    return [a, b, c, d, e]


def erwartet2(w: list[str]) -> list[list[str]]:
    abgabe, befreit, anzahl, alter = w
    if abgabe == ".keinLandesgesetz":
        a = ["kein Landesgesetz gefunden"]
    elif ".ueberMonate" in abgabe:
        a = [f"über {zahl(abgabe)} Monate"]
    elif ".abWochen" in abgabe:
        a = [f"ab {zahl(abgabe)} Wochen"]
    else:
        a = ["kein Alter"]
    b = sorted({GRUND[g] for g in re.findall(r"\.(\w+)", befreit)})
    if anzahl.startswith(".haushalt"):
        g, l = re.findall(r"\d+", anzahl)
        c = [f"{g} je Haushalt", f"davon {l}"]
    elif anzahl.startswith(".bewilligungUeber"):
        c = [f"mehr als {zahl(anzahl)}"]
    elif anzahl.startswith(".grosseGleichzeitig"):
        c = [f"{zahl(anzahl)} große"]
    else:
        c = ["keine Zahl"]
    d = [str(zahl(alter))] if alter.startswith("some") else ["kein Alter"]
    return [a, b, c, d]


def pruefen(kopf, praefix, erwartung, summen):
    zeilen = tabelle(kopf)
    if len(zeilen) != len(LAENDER):
        fehler.append(f"{kopf}: {len(zeilen)} Zeilen statt {len(LAENDER)}")
    for i, (z, (name, kennung)) in enumerate(zip(zeilen, LAENDER)):
        c = zellen(z)
        if not c[0].startswith(f"**{name}**"):
            fehler.append(f"Zeile {i + 1}: {name} erwartet")
        for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", z):
            if not (ROOT / p).is_file():
                fehler.append(f"{name}: {p} gibt es nicht")
        werte = satz(f"{praefix}_{kennung}")
        if werte:
            soll = erwartung(teile(werte))
            if len(c) != len(soll) + 1:
                fehler.append(f"{name}: {len(c)} Zellen")
                continue
            for spalte, (zelle, muss) in enumerate(zip(c[1:], soll), 1):
                for wort in muss:
                    if wort not in zelle:
                        fehler.append(f"{name}, Spalte {spalte}: {wort!r} fehlt in {zelle!r}")
        if i >= len(summen) or summe(z) != summen[i]:
            fehler.append(f"{name}: Zeile geändert (Prüfsumme {summe(z)})")


pruefen(KOPF1, "uebersicht_hunde", erwartet1, ZEILEN1)
pruefen(KOPF2, "uebersicht_abgabe", erwartet2, ZEILEN2)
rest = "\n".join(z for z in SEITE.splitlines() if not z.startswith("| **"))
if summe(rest) != REST:
    fehler.append(f"Text außerhalb der Tabellenzeilen geändert (Prüfsumme {summe(rest)})")
for p in re.findall(r"\]\((AustrianLawLean/[\w/]+\.lean)\)", rest):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print("OK: Seite Hunde stimmt mit dem Modul und den Prüfsummen überein")
