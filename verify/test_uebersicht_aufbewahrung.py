#!/usr/bin/env python3
"""Die Seite site/aufbewahrung.md gegen das Lean-Modul `Aufbewahrung/Uebersicht.lean` (Jahre, Monate, Höchstdauer, Pflicht oder klug) und
gegen die hier festgehaltenen Texte und Belege: je Zeile alle Zellen, Paragraphen, Dokumentnummern und Modulpfade; dazu der Text außerhalb
der Tabellen (Prüfsumme und Belege) und die Beispieldaten."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/aufbewahrung.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Aufbewahrung/Uebersicht.lean").read_text(encoding="utf-8")

# Je Zeile: Kennung im Modul (leer: ohne Lean-Zahl), alle Zellen ohne die letzte, Linktexte, Dokumentnummern, Modulpfade, Gerüst der
# letzten Zelle. Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("", "Kassenbon beim Einkauf", "mitnehmen, bis Sie draußen sind", "Erhalt", "Pflicht",
     "§ 132a BAO", "NOR40274682", "", "·"),
    ("ware", "Rechnung für ein Gerät oder andere Ware vom Händler", "2 Jahre und 3 Monate aufheben", "Übergabe", "klug",
     "§ 10 + § 28 VGG", "NOR40279639 NOR40237889", "VGG/Frist", "·, · · ·"),
    ("hauskauf", "Unterlagen zum Kauf von Haus oder Wohnung", "3 Jahre und 3 Monate aufheben", "Übergabe", "klug",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung", "· · ·"),
    ("arbeitenAmHaus", "Rechnung für Arbeiten am Haus", "sicherheitshalber 3 Jahre und 3 Monate aufheben", "Übergabe", "klug",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung", "· · ·"),
    ("privatkauf", "Kaufbeleg für eine bewegliche Sache von Privat", "2 Jahre und 3 Monate aufheben", "Übergabe", "klug",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung", "· · ·"),
    ("zahlung", "Zahlungsbeleg zur Rechnung eines Betriebs", "3 Jahre aufheben", "Tag, an dem die Forderung erstmals verlangt werden konnte", "klug",
     "§ 1486 ABGB", "NOR40108842", "ABGB/Verjaehrung", "· · ·"),
    ("miete", "Nachweis Ihrer Mietzahlungen", "3 Jahre aufheben", "Fälligkeit", "klug",
     "§ 1486 ABGB", "NOR40108842", "ABGB/Verjaehrung", "· · ·"),
    ("arbeitsentgelt", "Lohnabrechnungen und eigene Arbeitsaufzeichnungen", "3 Jahre aufheben", "Fälligkeit", "klug",
     "§ 1486 ABGB", "NOR40108842", "ABGB/Verjaehrung", "· · ·"),
    ("schaden", "Unterlagen zu Schaden oder Unfall", "3 Jahre aufheben; ist der Schädiger noch unbekannt, länger, höchstens 30 Jahre", "Kenntnis von Schaden und Schädiger", "klug",
     "§ 1489 ABGB", "NOR12019236", "ABGB/Verjaehrung", "· · ·"),
    ("veranlagung", "Belege zur Arbeitnehmerveranlagung", "5 Jahre aufheben; bei Schritten des Finanzamts länger, höchstens 10", "Ende des Veranlagungsjahres", "klug",
     "§ 207 + § 209 BAO", "NOR40161286 NOR40178362", "BAO/Verjaehrung", "·, · · ·"),
    ("buecher", "Bücher, Aufzeichnungen und Belege (Unternehmen, auch Vermietung)", "7 Jahre aufheben", "Ende des Kalenderjahres", "Pflicht",
     "§ 132 BAO", "NOR12057374", "BAO/AufzeichnungenUndKasse", "· · ·"),
    ("unternehmensunterlagen", "Unterlagen nach dem Unternehmensgesetzbuch (auch Geschäftsbriefe)", "7 Jahre aufheben", "Ende des Kalenderjahres", "Pflicht",
     "§ 212 UGB", "NOR40167603", "UGB/GeschaefteAufbewahrung", "· · ·"),
    ("kassenbeleg", "Zweitschrift der Kassenbelege", "7 Jahre aufheben", "Ende des Jahres der Ausstellung", "Pflicht",
     "§ 132a BAO", "NOR40274682", "BAO/AufzeichnungenUndKasse", "· · ·"),
    ("grundstueck", "Unterlagen zu Grundstücken (Umsatzsteuer)", "22 Jahre aufheben", "Beginn nennt das Gesetz nicht", "Pflicht",
     "§ 18 UStG", "NOR40263529", "UStG/Aufzeichnung", "· · ·"),
    ("lohnkonto", "Lohnkonto", "7 Jahre aufheben", "Ende des Kalenderjahres", "Pflicht",
     "§ 76 EStG + § 132 BAO", "NOR40263371 NOR12057374", "BAO/AufzeichnungenUndKasse", "·, · · ·"),
    ("arbeitszeit", "Arbeitszeitaufzeichnungen", "sicherheitshalber 7 Jahre aufheben; das Gesetz nennt keine Dauer", "Ende des Kalenderjahres", "klug",
     "§ 26 AZG + § 132 BAO", "NOR40206209 NOR12057374", "", "·, ·"),
    ("urlaub", "Urlaubsaufzeichnungen", "mindestens 2 Jahre aufheben, besser länger", "Ende des Urlaubsjahres", "klug",
     "§ 8 + § 4 UrlG", "NOR12097977 NOR40137145", "UrlG/Verjaehrung", "·, · · ·"),
    ("", "Kleiner Verein: Einnahmen-Ausgaben-Rechnung", "sicherheitshalber 7 Jahre aufheben; das Vereinsgesetz nennt keine Dauer", "Ende des Jahres", "klug",
     "§ 21 VerG", "NOR40029832", "", "·"),
    ("vereinGross", "Großer Verein (über 1 Million Euro in zwei Jahren hintereinander)", "7 Jahre aufheben", "Ende des Kalenderjahres", "Pflicht",
     "§ 22 VerG", "NOR40167773", "VerG/Aufbewahrung", "· · ·"),
    ("betriebskosten", "Belege zur Betriebskostenabrechnung (Vermieter)", "7 Jahre aufheben", "Ende des Kalenderjahres", "Pflicht",
     "§ 18 UStG + § 132 BAO", "NOR40263529 NOR12057374", "BAO/AufzeichnungenUndKasse", "·, · · ·"),
    ("bewerbung", "Unterlagen zu einer abgelehnten Bewerbung", "6 Monate ab der Absage aufheben, dann löschen, wenn kein Grund mehr besteht", "Absage", "klug",
     "§ 15 + § 29 GlBG", "NOR40151377 NOR40100145", "GlBG/Bewerbung", "·, · · ·"),
    ("arzt", "Ärztin oder Arzt", "mindestens 10 Jahre aufheben", "nennt das Gesetz nicht", "Einsicht, die erste Kopie gratis",
     "§ 51 ÄrzteG", "NOR40279710", "AerzteG/Dokumentation", "· · ·"),
    ("spital", "Spital (Krankengeschichte)", "mindestens 30 Jahre aufheben", "nennt das Gesetz nicht", "Einsicht und Kopien",
     "§ 10 KAKuG", "NOR40203841", "KAKuG/Krankengeschichte", "· · ·"),
    ("pflege", "Freiberufliche Pflege", "mindestens 10 Jahre aufheben", "nennt das Gesetz nicht", "Einsicht, die erste Kopie gratis",
     "§ 5 GuKG", "NOR40264584", "GuKG/Pflichten", "· · ·"),
    ("hebamme", "Freiberufliche Hebamme", "mindestens 10 Jahre aufheben", "nennt das Gesetz nicht", "Einsicht und Kopien gegen Kostenersatz",
     "§ 9 HebG", "NOR40156286", "HebG/Pflichten", "· · ·"),
    ("medizinischTechnisch", "Freiberuflich medizinisch-technisch (z. B. Physiotherapie)", "10 Jahre aufheben, dann vernichten", "nennt das Gesetz nicht", "Einsicht, die erste Kopie gratis",
     "§ 34 MTDG", "NOR40264039", "MTDG/Pflichten", "· · ·"),
    ("psychologie", "Psychologin oder Psychologe", "mindestens 10 Jahre aufheben", "nennt das Gesetz nicht", "Einsicht oder Abschriften gegen Kostenersatz",
     "§ 35 Psychologengesetz", "NOR40205109", "PsychG/Berufspflichten", "· · ·"),
    ("psychotherapie", "Psychotherapeutin oder Psychotherapeut", "10 Jahre aufheben, dann vernichten", "Ende der Leistungen", "Einsicht und Abschriften",
     "§ 44 PsychThG", "NOR40261815", "PsychThG/Pflichten", "· · ·"),
    ("mediator", "Mediatorin oder Mediator", "mindestens 7 Jahre aufheben", "Ende der Mediation", "auf Verlangen eine Gleichschrift",
     "§ 17 ZivMediatG", "NOR40041422", "ZivMediatG/Pflichten", "· · ·"),
    ("notar", "Notariat (Urkunden ab 2000, elektronisch gespeichert)", "frühestens nach 10 Jahren darf die Urkunde vernichtet werden, wenn nichts Längeres verlangt ist", "Ende des Geschäftsfalls", "nicht Gegenstand dieser Bestimmung",
     "§ 110a NO", "NOR40097922", "NO/Aktenverwahrung", "· · ·"),
    ("fortpflanzung", "Samen- oder Eizellspende (Krankenanstalt)", "30 Jahre aufheben, danach verwahrt sie der Landeshauptmann dauerhaft", "nennt das Gesetz nicht", "Kind ab 14 Jahren: Einsicht und Auskunft",
     "§ 15 + § 20 FMedG", "NOR40203414 NOR40168506", "FMedG/Aufzeichnungen", "·, · · ·"),
    ("blutspende", "Blutspendeeinrichtung", "mindestens 15 Jahre aufheben, für die Rückverfolgung bei Transfusionen 30", "nennt das Gesetz nicht", "Einsicht regelt das Gesetz nur für Kontrollorgane",
     "§ 11 BSG", "NOR40061668", "BSG/Dokumentation", "· · ·"),
    ("wertpapier", "Bank und Wertpapierfirma: aufgezeichnete Telefonate und Nachrichten zu Aufträgen", "5 Jahre aufheben; die Aufsicht kann bis 7 anordnen", "nennt das Gesetz nicht", "auf Anfrage gratis",
     "§ 33 WAG", "NOR40203229", "WAG/Aufzeichnung", "· · ·"),
    ("geldwaescheGewerbe", "Gewerbebetrieb mit Geldwäschepflichten", "5 Jahre aufheben, dann löschen", "Ende der Beziehung oder Transaktion", "nicht geregelt",
     "§ 365y GewO", "NOR40224736", "GewO/Aufbewahrung365y", "· · ·"),
    ("geldwaescheBank", "Bank (Geldwäsche-Unterlagen)", "10 Jahre aufheben, dann löschen", "Ende der Beziehung oder Transaktion", "nicht geregelt",
     "§ 21 FM-GwG", "NOR40230839", "FMGwG/Sorgfaltspflichten", "· · ·"),
]
BELEGE = 'NOR40255840 NOR40279639 NOR40279639 NOR12032509 NOR12057374 NOR40167603 NOR12057374 NOR40279622 NOR40185855 NOR40195909'
PRUEFSUMME = "4a8ef640d8f2118bb47c048b75c5055bb7a61289733b659e25c0e71b7a520be0"
# Beispiele der Seite: die Daten müssen so auf der Seite und im Modul stehen.
BEISPIELE = [
    ("10. April 2026", "⟨2026, 4, 10⟩"), ("10. Juli 2028", "tagNr 2028 7 10"), ("12. März 2026", "⟨2026, 3, 12⟩"),
    ("12. März 2029", "tagNr 2029 3 12"), ("1. Jänner 2034", "2034 ⟨.nein, .nein⟩"), ("10. März 2036", "⟨2036, 3, 10⟩"),
]
# Ab dieser Zeile (gezählt ab 0) beginnt die Berufstabelle ohne Spalte „Pflicht oder klug“.
ERSTE_BERUFSZEILE = 21

fehler: list[str] = []


def zuordnung(anfang: str, ende: str) -> dict[str, str]:
    """`def f : Zeile → …` mit Zeilen `| .a | .b => wert`; `_` steht für den Rest."""
    teil = MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]
    ergebnis: dict[str, str] = {}
    for namen, w in re.findall(r"^  \| ([^=]+?) => (.+)$", teil, re.M):
        for n in namen.replace("|", " ").split():
            ergebnis[n.lstrip(".")] = w.strip()
    return ergebnis


JAHRE = zuordnung("def jahre ", "/-- Monate")
MONATE = zuordnung("def monateDazu ", "/-- Höchstfrist")
HOECHSTENS = zuordnung("def hoechstens ", "/-- Was die Zeile")
ART = zuordnung("def art ", "/-- § 132 BAO")


def wert(tabelle: dict[str, str], n: str) -> str:
    return tabelle.get(n, tabelle.get("_", ""))


zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in SEITE.splitlines()
          if z.startswith("|") and not z.startswith(("| Unterlage |", "| Wer führt", "|---"))]
if len(zeilen) != len(SOLL):
    fehler.append(f"Seite hat {len(zeilen)} Zeilen, die Liste SOLL {len(SOLL)}")

enum = re.findall(r"^  \| (\w+)$", MODUL[MODUL.index("inductive Zeile"):MODUL.index("deriving DecidableEq")], re.M)
if sorted(enum) != sorted(s[0] for s in SOLL if s[0]):
    fehler.append("Kennungen der Liste SOLL und des Moduls verschieden")

for nummer, (soll, z) in enumerate(zip(SOLL, zeilen)):
    kennung = soll[0]
    name = kennung or z[0]
    if len(z) != 5 or len(soll) != 9:
        fehler.append(f"{name}: {len(z)} Zellen statt 5")
        continue
    for i, (a, b) in enumerate(zip(z[:4], soll[1:5])):
        if a != b:
            fehler.append(f"{name}: Zelle {i + 1} geändert ({a!r} statt {b!r})")
    links = re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[4])
    ist = (" + ".join(t for t, _ in links if t != "Modell"), " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", z[4])),
           " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[4])), re.sub(r"\[[^\]]+\]\([^)]*\)", "·", z[4]))
    for was, a, b in zip(("Paragraph", "Dokumentnummer", "Modulpfad", "Aufbau der Belegzelle"), ist, soll[5:]):
        if a != b:
            fehler.append(f"{name}: {was} geändert ({a!r} statt {b!r})")
    for _, ziel in links:
        if ziel.startswith("https://www.ris.bka.gv.at/") and ziel.split("/")[-2] + ".html" != ziel.split("/")[-1]:
            fehler.append(f"{name}: RIS-Link {ziel} passt nicht zu sich selbst")
        if ziel.startswith("AustrianLawLean/") and not (ROOT / ziel).is_file():
            fehler.append(f"{name}: {ziel} gibt es nicht")
    if not kennung:
        continue
    dauer = z[1]
    j, m = int(wert(JAHRE, kennung)), int(wert(MONATE, kennung))
    for zahl, einheit in ((j, "Jahre"), (m, "Monate")):
        if zahl and not re.search(rf"(?<!\d){zahl} {einheit}|(?<!\d){zahl}(?= bis| anordnen|, für)", dauer):
            fehler.append(f"{name}: {zahl} {einheit} aus dem Modul fehlen in {dauer!r}")
    hoch = wert(HOECHSTENS, kennung)
    if hoch.startswith("some") and not re.search(rf"(?<!\d){hoch.split()[1]}(?!\d)", dauer):
        fehler.append(f"{name}: Höchstdauer {hoch.split()[1]} fehlt in {dauer!r}")
    if nummer < ERSTE_BERUFSZEILE:
        art = {"Pflicht": ".pflicht", "klug": ".klug"}.get(z[3])
        if art != wert(ART, kennung):
            fehler.append(f"{name}: „Pflicht oder klug“ {z[3]!r}, das Modul sagt {wert(ART, kennung)}")
    elif wert(ART, kennung) != ".pflicht":
        fehler.append(f"{name}: in der Berufstabelle, das Modul sagt aber {wert(ART, kennung)}")

PROSA = "\n".join(z for z in SEITE.splitlines() if not z.startswith("|"))
ist_belege = " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", PROSA))
if ist_belege != BELEGE:
    fehler.append(f"Belege außerhalb der Tabellen geändert: {ist_belege!r}")
summe = hashlib.sha256(PROSA.encode()).hexdigest()
if summe != PRUEFSUMME:
    fehler.append(f"Text außerhalb der Tabellen geändert (Prüfsumme {summe}); nach Prüfung hier nachtragen")

for seite_datum, modul_datum in BEISPIELE:
    if seite_datum not in PROSA:
        fehler.append(f"Beispiel: {seite_datum} fehlt auf der Seite")
    if modul_datum not in MODUL:
        fehler.append(f"Beispiel: {modul_datum} fehlt im Modul")

for slug in re.findall(r"\]\(fragen/([\w-]+)\.html", SEITE):
    titel = []
    for datei in (ROOT / "AustrianLawLean/Fragen").glob("*.lean"):
        kopf = re.search(r"^# (?:Fragen:\s*)?(.+)$", datei.read_text(encoding="utf-8"), re.M)
        t = kopf.group(1).strip().lower() if kopf else datei.stem.lower()
        for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
            t = t.replace(a, b)
        titel.append(re.sub(r"[^a-z0-9]+", "-", t).strip("-"))
    if slug not in titel:
        fehler.append(f"Link auf fragen/{slug}.html: keine Fragen-Datei mit diesem Titel")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(zeilen)} Zeilen und {len(BEISPIELE)} Beispieldaten stimmen mit dem Modul überein")
