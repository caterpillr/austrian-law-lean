#!/usr/bin/env python3
"""Die Zellen der Seite site/altersgrenzen.md gegen das Lean-Modul `Altersgrenzen/Uebersicht.lean` (Alter, Zeitpunkt, Staffel)
und gegen die hier festgehaltenen Belege und Texte je Zeile."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/altersgrenzen.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Altersgrenzen/Uebersicht.lean").read_text(encoding="utf-8")

AB_WANN = {"vorGeburt": "schon vor der Geburt", "geburtstag": "am Geburtstag", "tagDanach": "am Tag danach", "wahltag": "am Wahltag",
           "schuljahr": "1. September", "monatsende": "Monatsende", "stichtag": "Monatserster danach",
           "umGeburtstag": "um den Geburtstag", "september": "im September",
           "monatsbeginn": "ab Monatsbeginn", "jahresbeginn": "ab Jahresbeginn", "eintragungsende": "am letzten Eintragungstag"}
fehler: list[str] = []

# Je Zeile: Kennung, Linktexte (Paragraph), Dokumentnummern (bei Unionsrecht CELEX), Modulpfad(e) und Prüfsumme des Textes in Spalte 2. Alter und Zeitpunkt stehen
# nur im Modul (`alter`, `beginn`). Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("ungeboren", "§ 22 ABGB", "NOR12017712", "ABGB/Rechtsfaehigkeit", "5a9f506578"),
    ("karenz", "§ 15 Mutterschutzgesetz + § 15a Mutterschutzgesetz", "NOR40255811 NOR40255812", "MSchG/Mutterschutz", "a659138d37"),
    ("familienbeihilfeStufe", "§ 8 Familienlastenausgleichsgesetz", "NOR40269646", "FLAG/Familienbeihilfe", "0b2dd8cf06"),
    ("kindergartenpflicht", "§ 19a NÖ Kindergartengesetz", "LNO40064971", "NOeKGG/Pflichtjahr", "baa59f5e9f"),
    ("schulbeginn", "§ 2 Schulpflichtgesetz", "NOR40197105", "SchPflG/Schulpflicht", "5a2f14cde0"),
    ("genehmigtesGeschaeft", "§ 865 ABGB", "NOR40193077", "ABGB/Geschaeftsfaehigkeit", "26c74458df"),
    ("fischerkarte", "Fischereigesetze der Länder", "", "Altersgrenzen/Uebersicht", "b3de7f632f"),
    ("elternteilzeit", "§ 15h Mutterschutzgesetz + § 15j Mutterschutzgesetz", "NOR40255815 NOR40178140", "MSchG/Mutterschutz", "ff168c0926"),
    ("radfahrausweis", "§ 65 Straßenverkehrsordnung", "NOR40276988", "StVO/Alter", "4dd82465cf"),
    ("religionAnhoeren", "§ 2 Kindererziehungsgesetz", "NOR12121494", "RelKEG/Kindererziehung", "ae5b1dc55c"),
    ("pflegeSpital", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "79085d448f"),
    ("religionNichtGegenWillen", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "e4005bad44"),
    ("fingerabdruck", "§ 8 Passgesetz", "NOR40105904", "PassG/Ausstellung", "ffc0c03cff"),
    ("radAllein", "§ 65 + § 68a Straßenverkehrsordnung", "NOR40276988 NOR40276991", "StVO/Alter", "69f9cd9f90"),
    ("feuerwerkF1", "§ 15 Pyrotechnikgesetz", "NOR40113770", "PyroTG/Altersgrenzen", "8896ff1e09"),
    ("pflegeKind", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "789a91e4f0"),
    ("leichteArbeit", "§ 5a Kinder- und Jugendbeschäftigungsgesetz", "NOR40122532", "KJBG/Altersgrenzen", "b09a4d92a9"),
    ("eigenesGeld", "§ 170 ABGB", "NOR40146782", "ABGB/Geschaeftsfaehigkeit", "cd24ab50e7"),
    ("dienstvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "f039a65a5a"),
    ("notarTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "1be9f5a793"),
    ("religionSelbst", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "afc240123f"),
    ("behandlung", "§ 173 ABGB", "NOR40192988", "ABGB/KindEinwilligung", "db4cc8809c"),
    ("deliktsfaehig", "§ 176 ABGB", "NOR40192989", "ABGB/KindEinwilligung", "70c63a0cde"),
    ("strafmuendig", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "dc6a0338fe"),
    ("verwaltungsstraf", "§ 4 Verwaltungsstrafgesetz", "NOR40034169", "WrJSchG/Strafen", "dff4e3967b"),
    ("passSelbst", "§ 8 + § 19 Passgesetz", "NOR40105904 NOR40235254", "PassG/Ausstellung", "a1f5d817b2"),
    ("schutzUnmuendige", "§ 206 + § 207 StGB", "NOR40152325 NOR40152326", "StGB/SexuelleIntegritaet", "636e9e134b"),
    ("alleinflugSegel", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU)", "02018R1976-20211115 02018R0395-20211115", "ZLPV/Mindestalter", "c707812916"),
    ("verfahrenSelbst", "§ 104 Außerstreitgesetz", "NOR40147051", "AussStrG/MinderjaehrigeImVerfahren", "b55eb6c77f"),
    ("abstammungAuskunft", "§ 20 Fortpflanzungsmedizingesetz", "NOR40168506", "FMedG/Spende", "61b62d3121"),
    ("idAustria", "§ 4a E-Government-Gesetz", "NOR40263222", "EGovG/Identifikation", "ec103b1146"),
    ("piercing", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "90506afb61"),
    ("kindersitz", "§ 106 Kraftfahrgesetz", "NOR40251915", "KFG/Kindersitz", "5db5308c00"),
    ("moped", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "b9e864a3f2"),
    ("jugendlich", "§ 2 Kinder- und Jugendbeschäftigungsgesetz", "NOR40044558", "KJBG/Altersgrenzen", "96d339d3c5"),
    ("schulpflichtEnde", "§ 3 Schulpflichtgesetz", "NOR12121401", "SchPflG/Schulpflicht", "893858bc49"),
    ("paragleiter", "§ 3 ZLPV", "NOR40180637", "ZLPV/Mindestalter", "31a845a077"),
    ("feuerwehr", "Feuerwehrgesetze der Länder", "", "Altersgrenzen/Uebersicht", "df46fadf62"),
    ("waehlenNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "606a647a26"),
    ("waehlenEU", "§ 10 Europawahlordnung", "NOR40245521", "EuWO/Wahlrecht", "b1a4955e52"),
    ("waehlenLandtag", "Art 95 B-VG", "NOR40180898", "Landesverfassung/Wahlrecht", "3addca6409"),
    ("motorradA1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "3b7ab2f47b"),
    ("traktor", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "c6fc708eab"),
    ("vergehenPrivileg", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "650b084a82"),
    ("schutz207b", "§ 207b StGB", "NOR40173698", "StGB/SexuelleIntegritaet", "cee613ae52"),
    ("alkohol", "neun Jugendschutzgesetze", "", "Jugendschutz", "4e5c2e88c6"),
    ("segelschein", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU) + Pilotenverordnung (EU)", "02018R1976-20211115 02018R0395-20211115 02011R1178-20260430", "ZLPV/Mindestalter", "ece94cdc47"),
    ("fernpilot", "Art 9 Drohnenverordnung (EU)", "02019R0947-20250501", "ZLPV/Mindestalter", "da9efae7ef"),
    ("jagdkarte", "Jagdgesetze der Länder", "", "Altersgrenzen/Uebersicht", "ba6d21310c"),
    ("tattoo", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "4e45d65a13"),
    ("schoenheit", "§ 7 Ästhetik-Operationen-Gesetz", "NOR40205124", "AesthOpG/Altersgrenze", "c7a885c6f8"),
    ("feuerwerkF2", "§ 15 Pyrotechnikgesetz", "NOR40113770", "PyroTG/Altersgrenzen", "d92df24d89"),
    ("betriebsratWaehlen", "§ 52 Arbeitsverfassungsgesetz", "NOR40229115", "ArbVG/Wahlrecht", "c5b94f47b0"),
    ("volksbegehren", "§ 7 Volksbegehrengesetz", "NOR40188250", "VoBG/Eintragung", "86616aa1e7"),
    ("l17", "§ 19 Führerscheingesetz", "NOR40277409", "FSG/Mindestalter", "83b8056d13"),
    ("wehrpflicht", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "f0068ef28f"),
    ("privatpilot", "Pilotenverordnung (EU) + § 3 ZLPV", "02011R1178-20260430 NOR40180637", "ZLPV/Mindestalter", "0aeee0df5e"),
    ("sozialjahr", "§ 7 Freiwilligengesetz", "NOR40254763", "FreiwG/Sozialjahr", "584e8aa9cd"),
    ("volljaehrig", "§ 21 ABGB", "NOR40192976", "ABGB/Geschaeftsfaehigkeit", "1f2374a63b"),
    ("lehrvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "d218c862bb"),
    ("eigenhaendigTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "1f99399155"),
    ("ehe", "§ 1 Ehegesetz", "NOR40270601", "EheG/Ehefaehigkeit", "901d4b5df7"),
    ("waehlbarNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "94ab950410"),
    ("auto", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "165876a4af"),
    ("motorradA2", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "47b6fb6d01"),
    ("lkwC1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "d7ab9a7236"),
    ("spielbank", "§ 25 Glücksspielgesetz", "NOR40250726", "GSpG/Spielbank", "9ace78b953"),
    ("tabak", "§ 2b Tabakgesetz + Jugendschutz", "NOR40279792", "TNRSG/Jugendliche", "7f8f259cd9"),
    ("schusswaffe", "§ 11 Waffengesetz", "NOR40271899", "WaffG/Dokumente", "7df14d8ddf"),
    ("drohneBetreiber", "§ 24j Luftfahrtgesetz", "NOR40280183", "LFG/Betrieb", "b29b17bb19"),
    ("berufspilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "ea406e6b95"),
    ("betriebsratWaehlbar", "§ 53 Arbeitsverfassungsgesetz", "NOR40123091", "ArbVG/Wahlrecht", "8126b7b6d9"),
    ("gewerbe", "§ 8 Gewerbeordnung", "NOR40032551", "GewO/Voraussetzungen8", "6ff535b59a"),
    ("beamte", "§ 4 Beamten-Dienstrechtsgesetz", "NOR40185488", "BDG/Ernennung", "5f99ea9822"),
    ("lebendspende", "§ 8 Organtransplantationsgesetz", "NOR40144657", "OTPG/Lebendspende", "1d78a1e35e"),
    ("sterbeverfuegung", "§ 6 Sterbeverfügungsgesetz", "NOR40279540", "StVfG/Errichtung", "bbffe8d494"),
    ("keimzellspende", "§ 2b Fortpflanzungsmedizingesetz", "NOR40168513", "FMedG/Spende", "5f533ff175"),
    ("spitalsbeitrag", "§ 27a Krankenanstaltengesetz", "NOR40190593", "KAKuG/Kostenbeitrag", "f2fcea2943"),
    ("feuerwerkF3", "§ 15 Pyrotechnikgesetz", "NOR40113770", "PyroTG/Altersgrenzen", "b137d89100"),
    ("solarium", "§ 1 Solarien-Verordnung", "NOR40116925", "GewO/Koerper", "c8f710a459"),
    ("landtagWaehlbar", "Art 95 B-VG", "NOR40180898", "Landesverfassung/Wahlrecht", "8f38d0febc"),
    ("wetten", "§ 19 Wiener Wettengesetz + § 25 Wiener Wettengesetz", "LWI40012705 LWI40012683", "WrWettG/Spielerschutz", "8a0a7b5416"),
    ("ausbildungspflichtEnde", "§ 3 Ausbildungspflichtgesetz", "NOR40262640", "APflG/Ausbildungspflicht", "8e8c93562f"),
    ("arbeitsschutzEnde", "§ 3 Kinder- und Jugendbeschäftigungsgesetz", "NOR12113234", "KJBG/Altersgrenzen", "f9e23a9447"),
    ("familienbeihilfeGrund", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "c1556cf056"),
    ("mitversicherungOhneGrund", "§ 123 + § 260 ASVG", "NOR40275019 NOR40276438", "ASVG/Kindeseigenschaft", "4ada97df33"),
    ("berufsreife", "§ 4 Berufsreifeprüfungsgesetz", "NOR40192070", "BRPG/Zugang", "3c8d441a05"),
    ("motorradAVorbesitz", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "13ea28bed0"),
    ("jungerErwachsenerEnde", "§ 1 Jugendgerichtsgesetz", "NOR40221713", "JGG/Strafmuendigkeit", "acc8d4950c"),
    ("lkw", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "0e2d02fa2f"),
    ("waffenKategorieC", "§ 35 Waffengesetz", "NOR40271917", "WaffG/Dokumente", "1f7a619410"),
    ("linienpilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "79115f0030"),
    ("motorradADirekt", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "75c6598bf3"),
    ("bus", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "316979e48f"),
    ("familienbeihilfeEnde", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "5ecd198e23"),
    ("familienbeihilfeBehindert", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "115778113e"),
    ("waffenbesitzkarte", "§ 21 Waffengesetz", "NOR40271908", "WaffG/Dokumente", "7eefc9561a"),
    ("adoption", "§ 193 ABGB", "NOR40168299", "ABGB/Adoption", "47f57e68f1"),
    ("arbeitslosUnter25", "§ 14 Arbeitslosenversicherungsgesetz", "NOR40210695", "AlVG/Arbeitslosengeld", "b8c60deb93"),
    ("geschworene", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "78a003b54a"),
    ("sterilisation", "§ 90 StGB", "NOR40281263", "StGB/Gefaehrdung", "58c4ff882e"),
    ("mitversicherungEnde", "§ 123 ASVG", "NOR40275019", "ASVG/Kindeseigenschaft", "96b477f356"),
    ("waisenpensionEnde", "§ 252 ASVG", "NOR40264354", "ASVG/Kindeseigenschaft", "7d3dd448ad"),
    ("mediator", "§ 9 Zivilrechts-Mediations-Gesetz", "NOR40041414", "ZivMediatG/Eintragung", "49d2d848e7"),
    ("verjaehrung", "§ 58 StGB", "NOR40234378", "StGB/Verjaehrungsablauf", "fe3a28ac9f"),
    ("studienbeihilfe", "§ 6 Studienförderungsgesetz", "NOR40244259", "StudFG/Beihilfe", "a710459777"),
    ("bundespraesident", "Art 60 B-VG", "NOR40235171", "BPraesWG/Wahlvorschlag", "8c3f157af0"),
    ("zivildienstEnde", "§ 7 + § 21 Zivildienstgesetz", "NOR40263249 NOR40221549", "ZDG/Dauer", "34be6b052b"),
    ("grundwehrdienstEnde", "§ 20 Wehrgesetz", "NOR40218184", "WG/Wehrpflicht", "796ba4ae25"),
    ("schulbeihilfe", "§ 2 Schülerbeihilfengesetz", "NOR40153546", "SchBG/Anspruch", "ec813841f1"),
    ("arbeitslos39", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "268ab63d1c"),
    ("ivfFrau", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "038650c5db"),
    ("eizellenDritter", "§ 3 Fortpflanzungsmedizingesetz", "NOR40168491", "FMedG/Zulaessigkeit", "5fa7a3ec94"),
    ("wehrpflichtEnde", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "be22163810"),
    ("arbeitslos52", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "b9f0b590fe"),
    ("ivfPartner", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "61f389d77d"),
    ("schwerarbeit", "§ 4 Pensionsgesetz (APG)", "NOR40269794", "APG/Pension", "cd126d6d50"),
    ("regelpensionFrauen", "§ 16 Abs 6 APG", "NOR40274909", "APG/Pension", "b07fac250b"),
    ("korridor", "§ 38 Pensionsgesetz (APG)", "NOR40269795", "APG/Pension", "dfb160b3fc"),
    ("regelpensionMaenner", "§ 253 ASVG", "NOR40043193", "APG/Pension", "a041f0f8bf"),
    ("geschworeneEnde", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "e1940087f9"),
    ("beamteRuhestand", "§ 13 Beamten-Dienstrechtsgesetz", "NOR40185489", "BDG/Ruhestand", "5cf723d83f"),
]
# Alle Zahlen (auch Zahlwörter) der Texte unter der Tabelle, ohne die Verweisziele
ZAHLEN = "13 drei 12 vier 207 16 18 18 212 16 0 250 9 31 18 21 18 170 24 27 18 27 25 16 2025 62 65 27 17 1965 2026 138 40 2 148 00 3 171 80 10 200 40 19 8 vier 7 39 52 drei 20 17 16 16 14 15 16 10 15 16 16 16 12 15 16 12 15 16 14 18 14 18 7 17 16 14 18 60 16 16 18 18 14 5 31 1 2 31 65 29 28 903 16 6 1963 60 1964 60 6 1964 61 1965 61 6 1965 62 1966 62 6 1966 63 1967 63 6 1967 64 1968 64 6 1968 65 neun 16 18 vier 18"

# Prüfsumme der Seite ohne die Haupttabelle: Einleitung, Ländertabelle, Hinweise, Verweise. Wer sie ändert, trägt den neuen Wert ein.
REST = "4e951d3e6ca7301e"


def abschnitt(anfang: str, ende: str) -> str:
    return MODUL[MODUL.index(anfang):MODUL.index(ende, MODUL.index(anfang))]


zeilen = re.findall(r"^  \| (\w+)$", abschnitt("inductive Zeile", "deriving"), re.M)
alter = {n: int(a) for n, a in re.findall(r"^  \| \.(\w+) => (\d+)$", abschnitt("def alter ", "/-- Wann"), re.M)}
beginn = dict(re.findall(r"^  \| \.(\w+) => \.(\w+)$", abschnitt("def beginn ", "/-- Die Zeilen, die nur"), re.M))


def tabelle(kopf: str) -> list[list[str]]:
    zellen = []
    start = SEITE.index(kopf)
    for z in SEITE[start:].splitlines()[2:]:
        if not z.startswith("|"):
            break
        zellen.append([c.strip() for c in z.strip("|").split("|")])
    return zellen


haupt = tabelle("| Alter | Was sich ändert |")
if len(haupt) != len(zeilen):
    fehler.append(f"Seite hat {len(haupt)} Zeilen, das Modul {len(zeilen)}")
for name, z in zip(zeilen, haupt):
    if len(z) != 4:
        fehler.append(f"{name}: {len(z)} Zellen")
        continue
    if z[0] != str(alter.get(name)):
        fehler.append(f"{name}: Alter {z[0]} statt {alter.get(name)}")
    soll = AB_WANN[beginn.get(name, "geburtstag")]
    if z[2] != soll:
        fehler.append(f"{name}: „Ab wann“ {z[2]!r} statt {soll!r}")
    pfade = re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", z[3])
    fehler += [f"{name}: {p} gibt es nicht" for p in pfade if not (ROOT / p).is_file()]

if [s[0] for s in SOLL] != zeilen:
    fehler.append("Die Liste SOLL und die Zeilen des Moduls haben verschiedene Kennungen oder Reihenfolge")
for soll_zeile, z in zip(SOLL, haupt):
    name, paragraph, nor, pfad, pruefsumme = soll_zeile
    labels = " + ".join(l for l, _ in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", z[-1]) if l != "Modell")
    ist = (labels, " ".join(a or b for a, b in re.findall(r"/((?:NOR|LNO|LWI)\d+)/|CELEX:([0-9A-Z-]+)", z[-1])),
           " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[-1])), hashlib.sha256(z[1].encode()).hexdigest()[:10])
    for was, i, s in zip(("Paragraph", "Dokumentnummer", "Modulpfad", "Text"), ist, (paragraph, nor, pfad, pruefsumme)):
        if i != s:
            fehler.append(f"{name}: {was} der Zeile geändert ({i!r} statt {s!r})")

# Alles außer der Haupttabelle
ist_rest = hashlib.sha256((SEITE[:SEITE.index("| Alter | Was sich ändert |")] +
                           SEITE[SEITE.index("\n\n", SEITE.index("| Alter | Was sich ändert |")):]).encode()).hexdigest()[:16]
if ist_rest != REST:
    fehler.append(f"Text außerhalb der Haupttabelle geändert ({ist_rest} statt {REST})")

# Zahlen der Texte unter der Tabelle
unten = SEITE[SEITE.index("| Alter | Was sich ändert |"):]
unten = re.sub(r"\]\([^)]*\)", "]", unten[unten.index("\n\n"):])
ist_zahlen = " ".join(re.findall(r"\d+|\b(?:zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|zwölf)\b", unten))
if ist_zahlen != ZAHLEN:
    fehler.append(f"Zahlen unter der Tabelle geändert: {ist_zahlen!r} statt {ZAHLEN!r}")

# Staffel der Frauen: (Geburtsdatum, Monate) im Modul gegen die zweite Tabelle
staffel = [int(m) for m in re.findall(r",\s*(\d+)\)", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
frauen = []
for z in tabelle("| Geboren |"):
    m = re.fullmatch(r"(\d+)(?: Jahre(?: (\d+) Monate)?)?", z[1])
    frauen.append(12 * int(m[1]) + int(m[2] or 0) if m else None)
if frauen != staffel:
    fehler.append(f"Staffel: Seite {frauen}, Modul {staffel}")

# Geburtszeiträume der zweiten Tabelle gegen die Monatsgrenzen des Moduls
MONATE = "Jänner Februar März April Mai Juni Juli August September Oktober November Dezember".split()
grenzen = [(int(j), int(m)) for j, m in re.findall(r"⟨(\d+), (\d+)⟩", abschnitt("def frauenStaffel", "theorem frauen_staffel"))]
soll_zeit = [f"bis {MONATE[grenzen[0][1] - 1]} {grenzen[0][0]}"]
for (j, m), (j2, m2) in zip(grenzen[1:], grenzen[2:]):
    jahr_bis, monat_bis = (j2, m2 - 1) if m2 > 1 else (j2 - 1, 12)
    von = MONATE[m - 1] if j == jahr_bis else f"{MONATE[m - 1]} {j}"
    soll_zeit.append(f"{von} bis {MONATE[monat_bis - 1]} {jahr_bis}")
soll_zeit.append(f"ab {MONATE[grenzen[-1][1] - 1]} {grenzen[-1][0]}")
ist_zeit = [z[0] for z in tabelle("| Geboren |")]
if ist_zeit != soll_zeit:
    fehler.append(f"Geburtszeiträume: Seite {ist_zeit}, Modul {soll_zeit}")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(haupt)} Zeilen und {len(staffel)} Stufen stimmen mit dem Modul überein")
