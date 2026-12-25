#!/usr/bin/env python3
"""Die Seite site/fristen.md gegen das Lean-Modul `Alltagsfristen/Uebersicht.lean` (Dauer, Beginn, freie Tage, Beispieldaten) und gegen die
hier festgehaltenen Texte und Belege: je Zeile Anlass, Folge, Paragraph, Dokumentnummern und Modulpfade, dazu Zahlen und Belege der Hinweise."""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/fristen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Alltagsfristen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {
    "zustellung": "Zustellung", "zustellungOderVerkuendung": "Zustellung oder mündliche Verkündung", "ausfertigung": "Datum der Ausfertigung",
    "uebergabeMandat": "Übergabe oder Hinterlassen am Tatort", "bekanntgabe": "Bekanntgabe", "zustellungUrteil": "Zustellung des Urteils",
    "wegfallHindernis": "Wegfall des Hindernisses", "kenntnisStoerung": "Kenntnis der Störung",
    "verkuendung": "Verkündung; waren Sie nicht dabei: Verständigung", "erhaltWare": "Erhalt der Ware",
    "erkennenUndBelehrung": "Sie erkennen es und wurden schriftlich belehrt", "vertragOderInfo": "Vertragsschluss, oder später die Unterlagen",
    "uebergabeSache": "Übergabe", "kuendigungstermin": "rückwärts vom Kündigungstermin", "mietzinsvereinbarung": "Mietzinsvereinbarung",
    "zusage": "Ihre Zusage, frühestens mit Kopie und Belehrung", "zugangKuendigung": "Zugang der Kündigung",
    "urlaubsjahrEnde": "Ende des Urlaubsjahres", "anspruchErhebbar": "Tag, an dem Sie klagen konnten",
    "kenntnisTatsachen": "Kenntnis der maßgebenden Tatsachen", "kenntnisScheidungsgrund": "Kenntnis des Scheidungsgrundes",
    "vertragsabschluss": "Vertragsabschluss", "kenntnisSchaden": "Kenntnis von Schaden und Schädiger",
    "rechnung": "Tag, an dem eine Rechnung möglich war", "nichtgebrauch": "erste Möglichkeit, das Recht auszuüben",
    "jahresende": "Ende des Veranlagungsjahres",
}
FREI = {
    "auchHeiligabend": "nächster Werktag, auch nach dem 24.12.", "ohneHeiligabend": "nächster Werktag, der 24.12. zählt",
    "ruht": "nächster Werktag; Pause im Sommer und zu Weihnachten nur in manchen Verfahren", "keine": "rückt nicht",
    "nichtErfasst": "hier nicht geprüft, früher handeln",
}
EINHEIT = {"tage": ("Tag", "Tage"), "wochen": ("Woche", "Wochen"), "monate": ("Monat", "Monate"), "jahre": ("Jahr", "Jahre")}
# Je Zeile: Kennung, Anlass, Versäumt-Zelle, Linktexte (Paragraph), Dokumentnummern, Modulpfade. Dauer, Beginn und freie Tage stehen nur
# im Modul. Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("bescheidbeschwerde", "Beschwerde gegen einen Bescheid an das Verwaltungsgericht", "Wiedereinsetzung",
     "§ 7 VwGVG", "NOR40235305", "VwGVG/Beschwerde"),
    ("einspruchStrafverfuegung", "Einspruch gegen eine Strafverfügung", "Die Strafe wird vollstreckt; Wiedereinsetzung",
     "§ 49 VStG", "NOR40205647", "VStG/Strafverfahren"),
    ("anonymverfuegung", "Anonymverfügung bezahlen", "Sie wird gegenstandslos, die Behörde ermittelt weiter",
     "§ 49a VStG", "NOR40280810", "VStG/Strafverfahren"),
    ("organmandat", "Organstrafverfügung bezahlen", "Gilt als verweigert, es folgt eine Anzeige",
     "§ 50 VStG", "NOR40280811", "VStG/Strafverfahren"),
    ("vorstellung", "Vorstellung gegen einen Mandatsbescheid", "Wiedereinsetzung",
     "§ 57 AVG", "NOR40280800", "AVG/Erlassung"),
    ("vorlageantrag", "Vorlageantrag gegen eine Beschwerdevorentscheidung", "Wiedereinsetzung",
     "§ 15 VwGVG", "NOR40235309", "VwGVG/Vorverfahren"),
    ("finanzamtBeschwerde", "Beschwerde gegen einen Bescheid des Finanzamts", "Wiedereinsetzung (§ 308 BAO)",
     "§ 245 BAO", "NOR40145084", "BAO/Beschwerde"),
    ("finanzamtVorlage", "Vorlageantrag an das Bundesfinanzgericht", "Wiedereinsetzung (§ 308 BAO)",
     "§ 264 BAO", "NOR40189978", "BAO/Beschwerde"),
    ("arbeitnehmerveranlagung", "Arbeitnehmerveranlagung beantragen", "Der Antrag ist verspätet",
     "§ 41 EStG", "NOR40274881", "EStG/Veranlagung"),
    ("zahlungsbefehl", "Einspruch gegen einen Zahlungsbefehl", "Der Zahlungsbefehl kann vollstreckt werden; Wiedereinsetzung",
     "§ 248 ZPO", "NOR40030230", "ZPO/Notfristen464"),
    ("klagebeantwortung", "Klagebeantwortung", "Versäumungsurteil auf Antrag der Gegenseite",
     "§ 230 ZPO", "NOR40030213", "ZPO/Klage226"),
    ("berufung", "Berufung gegen ein Urteil", "Das Urteil wird rechtskräftig; Wiedereinsetzung",
     "§ 464 ZPO", "NOR12039811", "ZPO/Notfristen464"),
    ("rekurs", "Rekurs gegen einen Beschluss (Regelfall)", "Wiedereinsetzung",
     "§ 521 ZPO", "NOR40105052", "ZPO/Rekursverfahren521"),
    ("wiedereinsetzung", "Wiedereinsetzung beantragen", "Es bleibt bei der Säumnis",
     "§ 148 ZPO", "NOR12020281", "ZPO/VersaeumungWiedereinsetzung"),
    ("besitzstoerung", "Besitzstörung einklagen", "Die Besitzstörungsklage ist verspätet",
     "§ 454 ZPO", "NOR12020595", "ZPO/Besitzstoerung454"),
    ("strafurteil", "Strafurteil: Berufung oder Nichtigkeitsbeschwerde anmelden", "Das Rechtsmittel ist verloren",
     "§ 284 StPO + § 466", "NOR40267192 NOR40267205", "StPO/Beendigung"),
    ("onlineKauf", "Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume", "Ohne Belehrung läuft die Frist länger",
     "§ 11 FAGG", "NOR40162337", "FAGG/Ruecktrittsfrist"),
    ("ruecktrittUmstaende", "Rücktritt, weil ein Umstand ausbleibt, den der Unternehmer als wahrscheinlich dargestellt hat (etwa eine Förderung)", "Rücktritt nicht mehr möglich",
     "§ 3a KSchG", "NOR40204683", "KSchG/RuecktrittFristende"),
    ("kreditRuecktritt", "Rücktritt vom Verbraucherkredit (nicht Wohnkredit)", "Ohne Unterlagen läuft die Frist länger",
     "§ 25 VKrG", "NOR40278371", "VKrG/Verbraucherkredit"),
    ("gewaehrleistungWare", "Gewährleistung bei einer Ware (Verbraucherkauf)", "Rechte verjähren",
     "§ 10 VGG + § 28", "NOR40279639 NOR40237889", "VGG/Frist"),
    ("gewaehrleistungImmobilie", "Gewährleistung bei Haus oder Wohnung, auch bei Arbeiten daran (etwa Heizung, Fliesen)", "Rechte verjähren",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("gewaehrleistungSonstige", "Gewährleistung bei Reparaturen beweglicher Sachen und beim Kauf von Privat", "Rechte verjähren",
     "§ 933 ABGB", "NOR40237220", "ABGB/VerjaehrungHemmung"),
    ("mieterKuendigung", "Kündigung bei monatlicher Miete (wenn nichts anderes vereinbart ist): so lange vor dem Kündigungstermin zustellen", "Zu diesem Termin ist es zu spät",
     "§ 560 ZPO", "NOR12020706", "ZPO/Aufkuendigung560"),
    ("aufkuendigungEinwendungen", "Einwendungen gegen eine gerichtliche Aufkündigung", "Die Aufkündigung wird rechtskräftig; Wiedereinsetzung",
     "§ 562 ZPO", "NOR12039902", "ZPO/Aufkuendigung560"),
    ("mietzinsUeberpruefung", "Zu hohen Mietzins überprüfen lassen", "Die Unwirksamkeit kann nicht mehr geltend gemacht werden",
     "§ 16 MRG", "NOR40273694", "MRG/Mietzins"),
    ("wohnungszusage", "Wohnung oder Haus am Tag der ersten Besichtigung zugesagt: zurücktreten", "Rücktritt nicht mehr möglich",
     "§ 30a KSchG", "NOR40162138", "KSchG/Immobiliengeschaefte"),
    ("kuendigungsanfechtung", "Kündigung anfechten", "Anfechtung nicht mehr möglich",
     "§ 105 ArbVG", "NOR40245727", "ArbVG/Kuendigungsverfahren"),
    ("urlaubVerjaehrt", "Urlaub verjährt", "Der Urlaub ist verjährt",
     "§ 4 UrlG", "NOR40137145", "UrlG/Verjaehrung"),
    ("kuendigungsentschaedigung", "Nach Entlassung oder Austritt Entschädigung einklagen", "Der Anspruch ist verloren",
     "§ 1162d ABGB", "NOR12018902", "ABGB/DienstvertragAufloesung"),
    ("pflichtteil", "Pflichtteil einklagen", "Der Anspruch ist verjährt",
     "§ 1487a ABGB", "NOR40173068", "ABGB/VerjaehrungKurzeFristen"),
    ("scheidungVerschulden", "Scheidung wegen Verschuldens", "Dieser Scheidungsgrund zählt nicht mehr",
     "§ 57 EheG", "NOR40013413", "EheG/Scheidung"),
    ("anfechtungIrrtum", "Vertrag wegen Irrtums anfechten", "Das Recht ist verjährt",
     "§ 1487 ABGB", "NOR40173066", "ABGB/VerjaehrungKlage"),
    ("rekursAusserstreit", "Rekurs in Familien-, Erb- und anderen Außerstreitsachen (Regelfall)", "Der Rekurs ist verspätet",
     "§ 46 AußStrG", "NOR40124991", "AussStrG/Rekurs"),
    ("schadenersatz", "Schadenersatz", "Der Anspruch ist verjährt",
     "§ 1489 ABGB", "NOR12019236", "ABGB/VerjaehrungSchadenersatz"),
    ("rechnungen", "Rechnungen für Waren und Leistungen eines Betriebs", "Der Anspruch ist verjährt",
     "§ 1486 ABGB", "NOR40108842", "ABGB/VerjaehrungKlage"),
    ("allgemeineVerjaehrung", "Andere Forderungen, wenn Gesetz oder Vertrag nichts Kürzeres bestimmt", "Das Recht ist verjährt",
     "§ 1478 ABGB", "NOR12019224", "ABGB/VerjaehrungKlage"),
]
# Zahlen, Einheiten und Monatsnamen aller Texte außerhalb der Tabellen, und die Dokumentnummern ihrer Links, je in der Reihenfolge der Seite.
ZAHLEN = "ein ein ein eine Tagen ein keine 25 Dezember 2026 Tage Werktag einem Werktag 24 Dezember Tage eine ein höchstens ein zwei Wochen 71 33 drei Monate 308 49 50 ein Tage einen vier Wochen drei Monaten 67 10 Dezember 2026 zwei Wochen 24 Dezember 28 Dezember 2026 29 Dezember nicht 14 Tagen 461 2 15 Juli 17 August 24 Dezember 6 Jänner 222 39 4 23 ein eine einen 27 nicht vier Wochen 14 Tage 521 nicht ein einen 14 Tagen 397 einer 26 November 2026 24 Dezember 6 Jänner 7 Jänner 2027 eine 14 Tage 11 kein einem 18 50 Euro 1 höchstens zwölf Monate 12 nicht ein 3 nicht spätestens einen Monat nicht 3 keine 14 Tage ein zwei Werktagen 13 zwei Jahre ein Jahr ein Jahr 10 4 933 4 nicht 9 14 Tagen 30 Tagen 5 12 März 2027 14 Tage 26 März 30 März nicht 26 März Tag nicht 33 1 Tag spätestens einen Monat 30 frühestens sechs Monate einem Jahr drei Monaten 29 einer nicht 31 Jänner 2027 spätestens 31 Dezember 2026 Monate drei Jahren zwei Wochen einer 107 nicht zwei Wochen einem nicht 106 34 Tag nicht nicht Tagen eine höchstens ein Monat 19 20 1159 31 Dezember 2024 31 Dezember 2026 nicht 1 Jänner 2027 drei Jahre frühestens ein Jahr dreißig Jahre sechs Monate nicht zehn Jahre drei Jahre nicht nicht nicht eine mindestens vier Wochen 157 12 März 2026 drei Jahre 12 März 2027 12 März 2030 drei Jahren 1486 spätestens 10 Jahren 6 10 Jahre 13 eine nicht 3 Dezember 2026 3 Dezember 2029 4 Dezember 2029 nicht Tage Tag nicht Wochen eine Monaten Monats nicht 33 eine nicht ein Tag nicht 17 24 Dezember eine 33 2 108 3 nicht eine nicht Tage nicht Tagen"
BELEGE = "NOR40254634 NOR40235311 NOR40145137 NOR40280810 NOR40280811 NOR40150743 NOR40124567 NOR40124564 NOR40124905 NOR40124990 NOR40106053 NOR40105052 NOR40030256 NOR40162337 NOR40245435 NOR40279239 NOR40162338 NOR40204682 NOR40204683 NOR40176283 NOR40279639 NOR40237220 NOR40237226 NOR40279617 NOR40105103 NOR40162138 NOR40273695 NOR40123098 NOR12097081 NOR12092403 NOR12092388 NOR40198599 NOR40273789 NOR40204947 NOR40108842 NOR40153328 NOR12036592 NOR40254631 NOR40096031"
ZAHLWORT = (r"\d+|\b(?:ein(?:e[rmn]?)?|zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|elf|zwölf|vierzehn|dreißig)\b"
            r"|\b(?:Tag(?:e|en)?|Werktag(?:e|en)?|Woche(?:n)?|Monat(?:e|en|s)?|Jahr(?:e|en|s)?|Euro|Uhr|Jänner|Februar|März|April|Mai|Juni"
            r"|Juli|August|September|Oktober|November|Dezember|frühestens|spätestens|höchstens|mindestens|nicht|kein(?:e)?)\b")
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
BEREICH = {"behoerde": "Behörde und Steuer", "gericht": "Gericht", "kauf": "Kauf und Vertrag", "wohnen": "Wohnen",
           "arbeit": "Arbeit", "familieErbe": "Familie und Erbe", "schaden": "Schaden und Verjährung"}
# Daten im Beispieltext, die nicht als Literal im Satz stehen: rechnerisches Ende und Grenzen der Hemmung.
ZUSAETZLICH = {"behoerde": {(2026, 12, 24), (None, 12, 24)}, "gericht": {(None, 12, 24), (None, 1, 6)}, "kauf": {(None, 3, 26)},
               "familieErbe": {(2026, 3, 12)}}

fehler: list[str] = []


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


def zuordnung(anfang: str, ende: str, wert: str) -> dict[str, str]:
    """`def f : Zeile → …` mit Zeilen `| .a | .b => wert` (auch über zwei Zeilen)."""
    ergebnis: dict[str, str] = {}
    text = abschnitt(anfang, ende)
    for namen, w in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*" + wert, text):
        for n in re.findall(r"\.(\w+)", namen):
            ergebnis[n] = w
    return ergebnis


def frist(art: str, n: str) -> str:
    return f"{n} {EINHEIT[art][0] if n == '1' else EINHEIT[art][1]}"


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
dauer = {n: w.split() for n, w in zuordnung("def dauer ", "/-- Eine zweite", r"\.(\w+ \d+)").items()}
zusatz_art = {}
for namen, art, d in re.findall(r"((?:\|\s*\.\w+\s*)+)=>\s*\.(danach|hoechstens)\s+\(\.(\w+ \d+)\)",
                                abschnitt("def zusatz ", "/-- Womit")):
    for n in re.findall(r"\.(\w+)", namen):
        zusatz_art[n] = (art, d.split())
beginn = zuordnung("def beginn ", "/-- Was mit dem Ende", r"\.(\w+)")
frei = zuordnung("def frei : Zeile", "/-! ## Die Fristen", r"\.(\w+)")

seite_zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in SEITE.splitlines()
                if z.startswith("|") and not z.startswith(("| Anlass", "|---"))]
if len(seite_zeilen) != len(zeilen):
    fehler.append(f"Seite hat {len(seite_zeilen)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, seite_zeilen):
    if len(z) != 6:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    soll = frist(*dauer[name])
    if name in zusatz_art:
        art, d = zusatz_art[name]
        soll += (f" + {frist(*d)}" if art == "danach" else f", höchstens {frist(*d)}")
    for spalte, ist, erwartet in (("Dauer", z[1], soll), ("Ab wann", z[2], AB_WANN[beginn[name]]), ("Freie Tage", z[3], FREI[frei[name]])):
        if ist != erwartet:
            fehler.append(f"{name}: „{spalte}“ {ist!r} statt {erwartet!r}")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+)\.lean\)", z[5])
    if not pfade:
        fehler.append(f"{name}: Link auf das Modell fehlt")
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / f"{p}.lean").is_file()]

if [s[0] for s in SOLL] != zeilen:
    fehler.append("Die Liste SOLL und die Zeilen des Moduls haben verschiedene Kennungen oder Reihenfolge")
for (name, anlass, folge, paragraph, nor, pfad), z in zip(SOLL, seite_zeilen):
    if len(z) != 6:
        continue
    ist = (z[0], z[4], " + ".join(t for t, _ in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[5]) if t != "Modell"),
           " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", z[5])), " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[5])))
    for was, i, soll in zip(("Anlass", "Versäumt", "Paragraph", "Dokumentnummer", "Modulpfad"), ist, (anlass, folge, paragraph, nor, pfad)):
        if i != soll:
            fehler.append(f"{name}: {was} geändert ({i!r} statt {soll!r})")

PROSA = "\n".join(z for z in SEITE.splitlines() if not z.startswith("|"))
ist_belege = " ".join(re.findall(r"/((?:NOR|LNO)\d+)/", PROSA))
ist_zahlen = " ".join(re.findall(ZAHLWORT, re.sub(r"\]\([^)]*\)", "]", PROSA)))
if ist_belege != BELEGE:
    fehler.append(f"Belege der Hinweise geändert: {ist_belege!r} statt {BELEGE!r}")
if ist_zahlen != ZAHLEN:
    fehler.append(f"Zahlen der Hinweise geändert: {ist_zahlen!r} statt {ZAHLEN!r}")


def daten(text: str) -> set[tuple]:
    return {(int(j) if j else None, MONATE.index(m) + 1, int(t))
            for t, m, j in re.findall(r"(\d+)\. (" + "|".join(MONATE) + r")(?: (\d{4}))?", text)}


beispiele = {n: [(int(a), int(b), int(c)), (int(d), int(e), int(f))] for n, a, b, c, d, e, f in re.findall(
    r"\| \.(\w+) => \(⟨(\d+), (\d+), (\d+)⟩, ⟨(\d+), (\d+), (\d+)⟩\)", MODUL)}
for name, titel in BEREICH.items():
    teil = SEITE[SEITE.index(f"## {titel}\n"):]
    teil = teil[:teil.find("\n## ", 3)] if teil.find("\n## ", 3) > 0 else teil
    if "**Beispiel:**" not in teil:
        fehler.append(f"{name}: Beispiel fehlt")
        continue
    text = " ".join(teil[teil.index("**Beispiel:**"):].split("\n\n")[0].split())
    satz = abschnitt(f"theorem beispiel_{name} ", "decide +kernel")
    literale = {(int(j), int(m), int(t)) for j, m, t in re.findall(r"(?:tagNr |⟨)(\d{4}),? (\d+),? (\d+)", satz)}
    erlaubt = set(beispiele[name]) | literale | ZUSAETZLICH.get(name, set())
    ist = daten(text)
    ohne_jahr = {(m, t) for _, m, t in erlaubt}
    fremd = {d for d in ist if (d[0] is not None and d not in erlaubt) or (d[0] is None and d[1:] not in ohne_jahr)}
    if fremd:
        fehler.append(f"{name}: Daten im Beispiel ohne Satz: {sorted(fremd, key=str)}")
    for j, m, t in beispiele[name]:
        if not any(d[1:] == (m, t) and d[0] in (j, None) for d in ist):
            fehler.append(f"{name}: Das Beispiel nennt den {t}. {MONATE[m - 1]} {j} nicht")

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
print(f"OK: {len(seite_zeilen)} Zeilen und {len(BEREICH)} Beispiele stimmen mit dem Modul überein")
