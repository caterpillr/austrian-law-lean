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
           "monatsbeginn": "ab Monatsbeginn", "jahresbeginn": "zu Jahresbeginn", "eintragungsende": "am letzten Eintragungstag",
           "betriebsversammlung": "am Tag der Betriebsversammlung", "ausschreibung": "am Tag der Ausschreibung"}
fehler: list[str] = []

# Je Zeile: Kennung, Linktexte (Paragraph), Dokumentnummern (bei Unionsrecht CELEX), Modulpfad(e) und Prüfsumme der ganzen Zeile samt
# Adressen. Jede Adresse muss außerdem die übliche Form zu ihrer Nummer haben (`adresse`). Alter und Zeitpunkt stehen nur im Modul
# (`alter`, `beginn`). Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ("ungeboren", "§ 22 ABGB", "NOR12017712", "ABGB/Rechtsfaehigkeit", "b38dc92576"),
    ("karenz", "§ 15 + § 15a + § 15b Mutterschutzgesetz", "NOR40255811 NOR40255812 NOR40255813", "MSchG/Mutterschutz", "5f2b9daae3"),
    ("familienbeihilfeStufe", "§ 8 Familienlastenausgleichsgesetz", "NOR40269646", "FLAG/Familienbeihilfe", "39053e68ac"),
    ("kindergartenpflicht", "§ 19a NÖ Kindergartengesetz", "LNO40064971", "NOeKGG/Pflichtjahr", "e6c526c805"),
    ("schulbeginn", "§ 2 Schulpflichtgesetz", "NOR40197105", "SchPflG/Schulpflicht", "19057d8e29"),
    ("genehmigtesGeschaeft", "§ 865 ABGB", "NOR40193077", "ABGB/Geschaeftsfaehigkeit", "b3ac3377ed"),
    ("fischerkarte", "Fischereigesetze der Länder", "", "Altersgrenzen/Uebersicht", "496557d62c"),
    ("elternteilzeit", "§ 15h Mutterschutzgesetz + § 15j Mutterschutzgesetz", "NOR40255815 NOR40178140", "MSchG/Mutterschutz", "c583fa2af8"),
    ("radfahrausweis", "§ 65 Straßenverkehrsordnung", "NOR40276988", "StVO/Alter", "54aa18c1eb"),
    ("religionAnhoeren", "§ 2 Kindererziehungsgesetz", "NOR12121494", "RelKEG/Kindererziehung", "3123c08371"),
    ("pflegeSpital", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "474a06b63d"),
    ("religionNichtGegenWillen", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "9ec346dcc4"),
    ("fingerabdruck", "§ 8 Passgesetz", "NOR40105904", "PassG/Ausstellung", "95e0555635"),
    ("radAllein", "§ 65 + § 68a Straßenverkehrsordnung", "NOR40276988 NOR40276991", "StVO/Alter", "cf20662f43"),
    ("feuerwerkF1", "§ 15 Pyrotechnikgesetz", "NOR40113770", "PyroTG/Altersgrenzen", "2cff28f736"),
    ("pflegeKind", "§ 16 Urlaubsgesetz", "NOR40255835", "UrlG/Pflegefreistellung", "960741bc2c"),
    ("radhelm", "§ 68 Straßenverkehrsordnung", "NOR40276989", "StVO/Alter", "56433616fb"),
    ("leichteArbeit", "§ 5a Kinder- und Jugendbeschäftigungsgesetz", "NOR40122532", "KJBG/Altersgrenzen", "c053a9635f"),
    ("eigenesGeld", "§ 170 ABGB", "NOR40146782", "ABGB/Geschaeftsfaehigkeit", "24ba611847"),
    ("dienstvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "9b43705ef8"),
    ("notarTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "29ec8dd8aa"),
    ("religionSelbst", "§ 5 Kindererziehungsgesetz", "NOR12121497", "RelKEG/Kindererziehung", "04726e85cb"),
    ("behandlung", "§ 173 ABGB", "NOR40192988", "ABGB/KindEinwilligung", "922d1a85bb"),
    ("deliktsfaehig", "§ 176 ABGB", "NOR40192989", "ABGB/KindEinwilligung", "b8f22d53ab"),
    ("strafmuendig", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "71cdb1d1d5"),
    ("verwaltungsstraf", "§ 4 Verwaltungsstrafgesetz", "NOR40034169", "WrJSchG/Strafen", "881c4de6f0"),
    ("passSelbst", "§ 8 + § 19 Passgesetz", "NOR40105904 NOR40235254", "PassG/Ausstellung", "c97cb63887"),
    ("schutzUnmuendige", "§ 206 + § 207 StGB", "NOR40152325 NOR40152326", "StGB/SexuelleIntegritaet", "4c3d52bce3"),
    ("alleinflugSegel", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU)", "02018R1976-20211115 02018R0395-20211115", "ZLPV/Mindestalter", "b8d87bb2c5"),
    ("verfahrenSelbst", "§ 104 Außerstreitgesetz", "NOR40147051", "AussStrG/MinderjaehrigeImVerfahren", "5e2998b4d5"),
    ("abstammungAuskunft", "§ 20 Fortpflanzungsmedizingesetz", "NOR40168506", "FMedG/Spende", "605ee2ae48"),
    ("idAustria", "§ 4a E-Government-Gesetz", "NOR40263222", "EGovG/Identifikation", "826e850644"),
    ("piercing", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "eaf1ccd5a2"),
    ("kindersitz", "§ 106 Kraftfahrgesetz", "NOR40251915", "KFG/Kindersitz", "3f3057efe2"),
    ("staatsbuergerschaft", "§ 27 Staatsbürgerschaftsgesetz", "NOR40205578", "StbG/Verlust", "9a8be0761d"),
    ("ebikeHelm", "§ 68 Straßenverkehrsordnung", "NOR40276989", "StVO/Alter", "655d424cf6"),
    ("moped", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "d7230528c4"),
    ("jugendlich", "§ 2 Kinder- und Jugendbeschäftigungsgesetz", "NOR40044558", "KJBG/Altersgrenzen", "0b31df2df5"),
    ("schulpflichtEnde", "§ 3 Schulpflichtgesetz", "NOR12121401", "SchPflG/Schulpflicht", "5629352a8f"),
    ("paragleiter", "§ 3 ZLPV", "NOR40180637", "ZLPV/Mindestalter", "390226655e"),
    ("feuerwehr", "Feuerwehrgesetze der Länder", "", "Altersgrenzen/Uebersicht", "264ba8a43b"),
    ("integrationskurs", "§ 4 Integrationsgesetz", "NOR40244536", "IntG/Zielgruppen", "8da7d16e0a"),
    ("waehlenNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "46d2c6b51c"),
    ("waehlenEU", "§ 10 Europawahlordnung", "NOR40245521", "EuWO/Wahlrecht", "567856ba95"),
    ("waehlenLandtag", "Art 95 B-VG", "NOR40180898", "Landesverfassung/Wahlrecht", "4cb4f6b535"),
    ("gemeindeWaehlen", "Gemeindewahlordnungen der Länder", "", "Wahlen/Uebersicht", "d185366fa7"),
    ("motorradA1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "d5a0610244"),
    ("traktor", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "33b7464d07"),
    ("vergehenPrivileg", "§ 4 Jugendgerichtsgesetz", "NOR40093020", "JGG/Strafmuendigkeit", "70a1a3c37c"),
    ("schutz207b", "§ 207b StGB", "NOR40173698", "StGB/SexuelleIntegritaet", "3954cc69da"),
    ("alkohol", "neun Jugendschutzgesetze", "", "Jugendschutz", "4edb2f2b88"),
    ("segelschein", "Segelflug-Verordnung (EU) + Ballon-Verordnung (EU) + Pilotenverordnung (EU)", "02018R1976-20211115 02018R0395-20211115 02011R1178-20260430", "ZLPV/Mindestalter", "bfe9f04dcb"),
    ("fernpilot", "Art 9 Drohnenverordnung (EU)", "02019R0947-20250501", "ZLPV/Mindestalter", "76c7cdca04"),
    ("jagdkarte", "Jagdgesetze der Länder", "", "Altersgrenzen/Uebersicht", "fe562e2bd7"),
    ("tattoo", "§ 2 Piercing- und Tätowierverordnung", "NOR40100339", "GewO/Koerper", "e649775558"),
    ("schoenheit", "§ 7 Ästhetik-Operationen-Gesetz", "NOR40205124", "AesthOpG/Altersgrenze", "456fc6c9c2"),
    ("feuerwerkF2", "§ 15 + § 38 Pyrotechnikgesetz", "NOR40113770 NOR40167843", "PyroTG/Altersgrenzen", "024698347c"),
    ("betriebsratWaehlen", "§ 52 Arbeitsverfassungsgesetz", "NOR40229115", "ArbVG/Wahlrecht", "01f5566956"),
    ("volksbegehren", "§ 7 Volksbegehrengesetz", "NOR40188250", "VoBG/Eintragung", "900d4ef3c0"),
    ("rollerHelm", "§ 68a Straßenverkehrsordnung", "NOR40276991", "StVO/Alter", "ae1a994c6d"),
    ("aufsichtRad", "§ 65 + § 68a Straßenverkehrsordnung", "NOR40276988 NOR40276991", "StVO/Alter", "6798e3c88a"),
    ("l17", "§ 19 Führerscheingesetz", "NOR40277409", "FSG/Mindestalter", "46769d6dbb"),
    ("wehrpflicht", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "13be6753b7"),
    ("privatpilot", "Pilotenverordnung (EU) + § 3 ZLPV", "02011R1178-20260430 NOR40180637", "ZLPV/Mindestalter", "d6edf60127"),
    ("sozialjahr", "§ 7 Freiwilligengesetz", "NOR40254763", "FreiwG/Sozialjahr", "db172f1d4c"),
    ("volljaehrig", "§ 21 ABGB", "NOR40192976", "ABGB/Geschaeftsfaehigkeit", "8c569fb9fb"),
    ("lehrvertrag", "§ 171 ABGB", "NOR40146783", "ABGB/Geschaeftsfaehigkeit", "a65dad0017"),
    ("eigenhaendigTestament", "§ 569 ABGB", "NOR40279765", "ABGB/Testierfaehigkeit", "e14166526e"),
    ("ehe", "§ 1 Ehegesetz", "NOR40270601", "EheG/Ehefaehigkeit", "0ae6e66707"),
    ("waehlbarNR", "Art 26 B-VG", "NOR40188240", "NRWO/Wahlrecht", "752e01e71a"),
    ("auto", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "83163d1830"),
    ("motorradA2", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "1c9600e113"),
    ("lkwC1", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "868cafc44d"),
    ("spielbank", "§ 25 Glücksspielgesetz", "NOR40250726", "GSpG/Spielbank", "ecb7007d5e"),
    ("tabak", "§ 2b Tabakgesetz + Jugendschutz", "NOR40279792", "TNRSG/Jugendliche", "8842ad6e25"),
    ("schusswaffe", "§ 11 Waffengesetz", "NOR40271899", "WaffG/Dokumente", "a99c84768e"),
    ("drohneBetreiber", "§ 24j Luftfahrtgesetz", "NOR40280183", "LFG/Betrieb", "acc1a9f874"),
    ("berufspilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "b1987a6656"),
    ("betriebsratWaehlbar", "§ 53 Arbeitsverfassungsgesetz", "NOR40123091", "ArbVG/Wahlrecht", "72845fc0d2"),
    ("gewerbe", "§ 8 Gewerbeordnung", "NOR40032551", "GewO/Voraussetzungen8", "cbe73592a0"),
    ("beamte", "§ 4 Beamten-Dienstrechtsgesetz", "NOR40185488", "BDG/Ernennung", "42e828559e"),
    ("lebendspende", "§ 8 Organtransplantationsgesetz", "NOR40144657", "OTPG/Lebendspende", "c7ac761cb3"),
    ("sterbeverfuegung", "§ 6 Sterbeverfügungsgesetz", "NOR40279540", "StVfG/Errichtung", "d37b96fe21"),
    ("keimzellspende", "§ 2b + § 13 Fortpflanzungsmedizingesetz", "NOR40168513 NOR40204956", "FMedG/Spende", "fceb30b73c"),
    ("spitalsbeitrag", "§ 27a Krankenanstaltengesetz", "NOR40190593", "KAKuG/Kostenbeitrag", "70b03b86d7"),
    ("feuerwerkF3", "§ 15 + § 17 + § 28 Pyrotechnikgesetz", "NOR40113770 NOR40113772 NOR40167835", "PyroTG/Altersgrenzen", "3b0ca22a87"),
    ("solarium", "§ 1 Solarien-Verordnung", "NOR40116925", "GewO/Koerper", "46b0f59885"),
    ("landtagWaehlbar", "Art 95 B-VG", "NOR40180898", "Landesverfassung/Wahlrecht", "daa9b5c829"),
    ("gemeindeWaehlbar", "Gemeindewahlordnungen der Länder", "", "Wahlen/Uebersicht", "2c4138812c"),
    ("wetten", "§ 19 Wiener Wettengesetz + § 25 Wiener Wettengesetz", "LWI40012705 LWI40012683", "WrWettG/Spielerschutz", "5da5786884"),
    ("ausbildungspflichtEnde", "§ 3 Ausbildungspflichtgesetz", "NOR40262640", "APflG/Ausbildungspflicht", "72f6d5100c"),
    ("arbeitsschutzEnde", "§ 3 Kinder- und Jugendbeschäftigungsgesetz", "NOR12113234", "KJBG/Altersgrenzen", "95ac59fc4c"),
    ("familienbeihilfeGrund", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "03354ec0bc"),
    ("mitversicherungOhneGrund", "§ 123 + § 260 ASVG", "NOR40275019 NOR40276438", "ASVG/Kindeseigenschaft", "155245cc2b"),
    ("nachtruhe", "§ 17 Kinder- und Jugendbeschäftigungsgesetz", "NOR40044560", "KJBG/Altersgrenzen", "11b0bddd90"),
    ("unterhaltsvorschuss", "§ 2 Unterhaltsvorschussgesetz", "NOR40047133", "UVG/Voraussetzungen", "5b5e96e8e8"),
    ("berufsreife", "§ 4 Berufsreifeprüfungsgesetz", "NOR40192070", "BRPG/Zugang", "82b4b566a6"),
    ("motorradAVorbesitz", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "15ae0f3700"),
    ("jungerErwachsenerEnde", "§ 1 Jugendgerichtsgesetz", "NOR40221713", "JGG/Strafmuendigkeit", "58356e9f90"),
    ("lkw", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "83fdddb2d0"),
    ("waffenKategorieC", "§ 35 Waffengesetz", "NOR40271917", "WaffG/Dokumente", "837e7de92b"),
    ("linienpilot", "Pilotenverordnung (EU)", "02011R1178-20260430", "ZLPV/Mindestalter", "135fd1555c"),
    ("motorradADirekt", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "563d1820c8"),
    ("bus", "§ 6 Führerscheingesetz", "NOR40188561", "FSG/Mindestalter", "62fbca259a"),
    ("familienbeihilfeEnde", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "a516cc95b1"),
    ("familienbeihilfeBehindert", "§ 2 Familienlastenausgleichsgesetz", "NOR40280887", "FLAG/Familienbeihilfe", "837ce1a86c"),
    ("waffenbesitzkarte", "§ 21 Waffengesetz", "NOR40271908", "WaffG/Dokumente", "098c666337"),
    ("adoption", "§ 193 ABGB", "NOR40168299", "ABGB/Adoption", "84c2b7cecf"),
    ("arbeitslosUnter25", "§ 14 Arbeitslosenversicherungsgesetz", "NOR40210695", "AlVG/Arbeitslosengeld", "3512afe1a8"),
    ("geschworene", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "9015f86b8d"),
    ("sterilisation", "§ 90 StGB", "NOR40281263", "StGB/Gefaehrdung", "677d61e0a8"),
    ("mitversicherungEnde", "§ 123 ASVG", "NOR40275019", "ASVG/Kindeseigenschaft", "928fdb8206"),
    ("waisenpensionEnde", "§ 252 ASVG", "NOR40264354", "ASVG/Kindeseigenschaft", "b0c9652481"),
    ("mediator", "§ 9 Zivilrechts-Mediations-Gesetz", "NOR40041414", "ZivMediatG/Eintragung", "543d0fa504"),
    ("verjaehrung", "§ 58 StGB", "NOR40234378", "StGB/Verjaehrungsablauf", "8fed9da23f"),
    ("studienbeihilfe", "§ 6 Studienförderungsgesetz", "NOR40244259", "StudFG/Beihilfe", "ae41269a47"),
    ("bundespraesident", "Art 60 B-VG", "NOR40235171", "BPraesWG/Wahlvorschlag", "4b632373f2"),
    ("zivildienstEnde", "§ 7 + § 21 Zivildienstgesetz", "NOR40263249 NOR40221549", "ZDG/Dauer", "d6723e0c49"),
    ("grundwehrdienstEnde", "§ 20 Wehrgesetz", "NOR40218184", "WG/Wehrpflicht", "a05ae39627"),
    ("schulbeihilfe", "§ 2 Schülerbeihilfengesetz", "NOR40153546", "SchBG/Anspruch", "ea9a77243f"),
    ("arbeitslos39", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "1e4f2ec5a0"),
    ("ivfFrau", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "1c5c90acd0"),
    ("eizellenDritter", "§ 3 Fortpflanzungsmedizingesetz", "NOR40168491", "FMedG/Zulaessigkeit", "96d89f767f"),
    ("wehrpflichtEnde", "§ 10 Wehrgesetz", "NOR40218180", "WG/Wehrpflicht", "98cb220ef5"),
    ("arbeitslos52", "§ 18 Arbeitslosenversicherungsgesetz", "NOR40262564", "AlVG/Arbeitslosengeld", "37ca2c09d8"),
    ("ivfPartner", "§ 4 IVF-Fonds-Gesetz", "NOR40235176", "IVFFondsG/Anspruch", "b0cd27b0a4"),
    ("schwerarbeit", "§ 4 Pensionsgesetz (APG)", "NOR40269794", "APG/Pension", "5f2d96ea5f"),
    ("regelpensionFrauen", "§ 16 Abs 6 APG", "NOR40274909", "APG/Pension", "890ad00602"),
    ("korridor", "§ 38 Pensionsgesetz (APG)", "NOR40269795", "APG/Pension", "d485879a2b"),
    ("regelpensionMaenner", "§ 253 ASVG", "NOR40043193", "APG/Pension", "2ebd4f50a6"),
    ("geschworeneEnde", "§ 1 Geschworenen- und Schöffengesetz", "NOR12035404", "GSchG/Berufung", "0f0d206dc8"),
    ("beamteRuhestand", "§ 13 Beamten-Dienstrechtsgesetz", "NOR40185489", "BDG/Ruhestand", "00cbfe0e11"),
]
# Alle Zahlen (auch Zahlwörter) der Texte unter der Tabelle, ohne die Verweisziele
ZAHLEN = "13 drei 12 vier 207 16 18 18 212 16 0 250 9 31 18 21 18 170 24 27 18 27 25 16 2025 62 65 27 17 1965 2026 138 40 2 148 00 3 171 80 10 200 40 19 8 vier 7 39 52 drei 20 17 16 16 14 15 16 10 15 16 10 16 16 12 15 16 12 15 16 14 18 14 16 18 7 17 16 14 18 16 18 16 10 18 18 14 5 31 1 2 31 65 29 28 903 16 6 1963 60 1964 60 6 1964 61 1965 61 6 1965 62 1966 62 6 1966 63 1967 63 6 1967 64 1968 64 6 1968 65 neun 16 18 vier 18"

# Prüfsumme der Seite ohne die Haupttabelle: Einleitung, Ländertabelle, Hinweise, Verweise. Wer sie ändert, trägt den neuen Wert ein.
REST = "633df484e4949415"


# Verweise auf Abschnitte der Seite: Linktext und Ziel
ANKER = {"Fischereigesetze der Länder": "#feuerwehr-jagd-und-fischerei", "Feuerwehrgesetze der Länder": "#feuerwehr-jagd-und-fischerei",
         "Jagdgesetze der Länder": "#feuerwehr-jagd-und-fischerei", "neun Jugendschutzgesetze": "#jugendschutz-alkohol-und-tabak",
         "Jugendschutz": "#jugendschutz-alkohol-und-tabak",
         "Gemeindewahlordnungen der Länder": "wahlen-land-gemeinde.html", "Tabelle": "#regelpensionsalter-der-frauen"}
LAND = "https://www.ris.bka.gv.at/Dokumente/Landesnormen/"


def adresse(url: str, text: str) -> bool:
    """Hat die Adresse genau die übliche Form zu ihrer Nummer, oder ist sie der Anker zum Linktext?"""
    if url.startswith("#") or url == "wahlen-land-gemeinde.html":
        return ANKER.get(text) == url
    if text == "Modell":
        return bool(re.fullmatch(r"AustrianLawLean/[\w/]+\.lean", url))
    return bool(re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/\1\.html", url)
                or re.fullmatch(r"https://www\.ris\.bka\.gv\.at/Dokumente/Landesnormen/((?:L[A-Z]{2})\d+)/\1\.html", url)
                or re.fullmatch(r"https://eur-lex\.europa\.eu/legal-content/DE/TXT/\?uri=CELEX:[0-9A-Z-]+", url))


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
           " ".join(re.findall(r"\(AustrianLawLean/([\w/]+)\.lean\)", z[-1])),
           hashlib.sha256(("| " + " | ".join(z) + " |").encode()).hexdigest()[:10])
    for text, url in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", " ".join(z)):
        if not adresse(url, text):
            fehler.append(f"{name}: Adresse {url!r} hat nicht die übliche Form zu {text!r}")
    for was, i, s in zip(("Paragraph", "Dokumentnummer", "Modulpfad", "Zeile"), ist, (paragraph, nor, pfad, pruefsumme)):
        if i != s:
            fehler.append(f"{name}: {was} der Zeile geändert ({i!r} statt {s!r})")

# Alles außer der Haupttabelle
ist_rest = hashlib.sha256((SEITE[:SEITE.index("| Alter | Was sich ändert |")] +
                           SEITE[SEITE.index("\n\n", SEITE.index("| Alter | Was sich ändert |")):]).encode()).hexdigest()[:16]
if ist_rest != REST:
    fehler.append(f"Text außerhalb der Haupttabelle geändert ({ist_rest} statt {REST})")

# Ländertabelle: jede Zelle gegen die Zahl im Modul (`feuerwehrAlter`, `jagdAlter`, `fischAlter`) und die hier festgehaltene Nummer
LAENDER = [("Burgenland", "burgenland", "LBG40021940", "LBG40023481", "LBG40024442"),
           ("Kärnten", "kaernten", "LKT40015519", "LKT40020194", "LKT40001754"),
           ("Niederösterreich", "niederoesterreich", "LNO40080361", "LNO40035284", "LNO40010854"),
           ("Oberösterreich", "oberoesterreich", "LOO40025506", "LOO40024757", "LOO40021163"),
           ("Salzburg", "salzburg", "LSB40020768", "LSB40016910", "LSB40023722"),
           ("Steiermark", "steiermark", "LST40036512", "LST40033388", "LST40016584"),
           ("Tirol", "tirol", "LTI40048029", "LTI40050102", "LTI40050113"),
           ("Vorarlberg", "vorarlberg", "LVB40003642", "LVB40042188", "LVB40045593"),
           ("Wien", "wien", "LWI40012570", "LWI40008235", "LWI40015037")]
# Was in der Zelle steht, wenn das Modul keine Zahl hat (`none`), und der Zusatz zur Zahl
OHNE_ZAHL = {("feuerwehrAlter", "tirol"): "im Gesetz nicht geregelt",
             ("fischAlter", "niederoesterreich"): "kein Alter im Gesetz; Kurs ab 10"}
ZUSATZ = {("fischAlter", "vorarlberg"): " (Erlaubnis)"}


def laenderzahlen(funktion: str, ende: str) -> dict:
    """Die Zweige `| .land => some n` (oder `none`, `| _ => some n`) der Funktion im Modul."""
    zweige = dict(re.findall(r"^  \| (\.\w+|_) => (some \d+|none)$", abschnitt(f"def {funktion} ", ende), re.M))
    return {l[1]: zweige.get("." + l[1], zweige.get("_")) for l in LAENDER}


zahlen = {f: laenderzahlen(f, e) for f, e in (("fischAlter", "/-- Mindestalter für die Jagdkarte"),
                                             ("jagdAlter", "/-- Mindestalter für den aktiven"),
                                             ("feuerwehrAlter", "/-- Fischereigesetze, je Land"))}
land_ist = tabelle("| Land | Feuerwehr aktiv |")
if len(land_ist) != len(LAENDER):
    fehler.append(f"Ländertabelle: {len(land_ist)} Zeilen statt {len(LAENDER)}")
for z, (titel, land, *nummern) in zip(land_ist, LAENDER):
    soll_zellen = [titel]
    for funktion, nummer in zip(("feuerwehrAlter", "jagdAlter", "fischAlter"), nummern):
        wert = zahlen[funktion].get(land)
        if wert is None:
            fehler.append(f"{titel}: {funktion} fehlt im Modul")
            continue
        text = OHNE_ZAHL.get((funktion, land), "?") if wert == "none" else wert.split()[1] + ZUSATZ.get((funktion, land), "")
        soll_zellen.append(f"[{text}]({LAND}{nummer}/{nummer}.html)")
    if z != soll_zellen:
        fehler.append(f"{titel}: Ländertabelle {z} statt {soll_zellen}")
kurs = re.search(r"def fischerkursMindestalter : Nat := (\d+)",
                 (ROOT / "AustrianLawLean/NOeFischG/Fischerkarte.lean").read_text(encoding="utf-8"))
if not kurs or f"Kurs ab {kurs[1]}" not in OHNE_ZAHL[("fischAlter", "niederoesterreich")]:
    fehler.append("Niederösterreich: Kursalter der Tabelle passt nicht zum Modul")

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
print(f"OK: {len(haupt)} Zeilen, {len(land_ist)} Länder und {len(staffel)} Stufen stimmen mit dem Modul überein")
