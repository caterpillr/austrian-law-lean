#!/usr/bin/env python3
"""Die Seite site/gerichte.md gegen das Lean-Modul `Gerichte/Uebersicht.lean` (erste und nächste Instanz je Zeile), gegen die
Gerichtsliste site/gerichte.json und gegen die hier festgehaltenen Prüfsummen (jede Tabellenzeile, der Text außerhalb der Tabellen,
die Liste). Dazu die Aussagen der Sätze (Übersicht, Baum, Fragen samt Antworttext) und die Knoten und Kanten
des Baums in DOT und SVG."""
import collections
import glob
import hashlib
import html
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/gerichte.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Gerichte/Uebersicht.lean").read_text(encoding="utf-8")
LISTE = (ROOT / "site/gerichte.json").read_text(encoding="utf-8")

# Die Zeilen der vier Tabellen in Seitenreihenfolge; None: Zeile ohne Wert im Modul.
ZEILEN = [
    ["geld_bis", "geld_ueber", "mahnklage", "miete", "wohnungseigentum", "grenze_besitz", "ehe", "gewaltschutz", "obsorge",
     "erwachsenenvertretung", "unterhalt_gerade", "unterhalt_partner", "verlassenschaft", "unterbringung"],
    ["arbeit", "sozial", "firmenstreit", "grundbuch", "firmenbuch", "privatkonkurs", "unternehmensinsolvenz", "pfaendung"],
    ["straf_bg", "straf_einzelrichter", "straf_schoeffen", "straf_geschworene", None],
    ["verkehrsstrafe", "gemeindebescheid", "bundesbescheid", "arbeitslosengeld", "steuerbescheid", "amtshaftung", None],
]
KOPF = "| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |"

# Wie jede Stelle des Moduls in einer Zelle heißt. Ein Name, den das Modul nicht nennt, darf in der Zelle nicht stehen.
NAMEN = {
    "bg": r"Bezirksgericht(?! für Handelssachen)", "bghs": r"Bezirksgericht für Handelssachen", "lg": r"(?<![\wäöü-])Landesgericht",
    "hg": r"Handelsgericht", "asg": r"Arbeits- und Sozialgericht", "olg": r"Oberlandesgericht", "ogh": r"Oberster Gerichtshof",
    "lgEinzelrichter": r"Einzelrichter", "schoeffen": r"Schöffengericht", "geschworene": r"Geschworenengericht",
    "lvwg": r"Landesverwaltungsgericht", "bvwg": r"Bundesverwaltungsgericht", "bfg": r"Bundesfinanzgericht",
    "vwgh": r"Verwaltungsgerichtshof", "vfgh": r"Verfassungsgerichtshof",
}
# Zusätze in Klammern, die nicht zum Wert der Zeile gehören.
ZUSATZ = [r"\(bei Klagen gegen eingetragene Firmen[^)]*\)"]
# Nur diese Landes- und Oberlandesgerichte haben eine Vorschrift, die sie einrichtet; die anderen stehen ohne Link da.
MIT_QUELLE = {"Arbeits- und Sozialgericht Wien"}

# Knoten und Kanten des Baums, wie sie im Bild stehen (Zeilenumbruch als \n).
SOLL_KNOTEN: dict[str, str] = {
    "start": r"Ihr Anliegen",
    "qbehoerde": r"Bescheid oder Strafe von\neiner Behörde (nicht\nSozialversicherung)?",
    "qsozial": r"Gesetzliche Pension, Pflege-,\nKranken-, Unfallversicherung\noder Kinderbetreuungsgeld?",
    "qarbeit": r"Streit aus der Arbeit\n(nicht als Beamtin\noder Beamter)?",
    "qschaden": r"Schaden durch eine\nBehörde?",
    "qfamilie": r"Ehe, Partnerschaft, Kinder,\nUnterhalt, Vertretung oder\nVerlassenschaftsverfahren?",
    "qmiete": r"Miete, Grenze, Besitzstörung\noder Beschlüsse im\nWohnungseigentum?",
    "qbetrag": r"Streitwert über\n15 000 Euro?",
    "behoerde": r"Zuerst zur Behörde:\nRechtsmittelbelehrung lesen",
    "lgArbeit": r"Landesgericht\n(in Wien: Arbeits- und\nSozialgericht)",
    "lgSchaden": r"Landesgericht",
    "bgFamilie": r"Bezirksgericht",
    "bgMiete": r"Bezirksgericht",
    "lg": r"Landesgericht\n(eingetragene Firma in Wien:\nHandelsgericht)",
    "bg": r"Bezirksgericht\n(eingetragene Firma in Wien:\nBG für Handelssachen)",
}
SOLL_KANTEN = [
    ("start", "qbehoerde", ""),
    ("qbehoerde", "behoerde", "ja"),
    ("qbehoerde", "qsozial", "nein"),
    ("qsozial", "lgArbeit", "ja"),
    ("qsozial", "qarbeit", "nein"),
    ("qarbeit", "lgArbeit", "ja"),
    ("qarbeit", "qschaden", "nein"),
    ("qschaden", "lgSchaden", "ja"),
    ("qschaden", "qfamilie", "nein"),
    ("qfamilie", "bgFamilie", "ja"),
    ("qfamilie", "qmiete", "nein"),
    ("qmiete", "bgMiete", "ja"),
    ("qmiete", "qbetrag", "nein"),
    ("qbetrag", "lg", "ja"),
    ("qbetrag", "bg", "nein"),
]
# Aussagen der Sätze (Leerraum normalisiert), je Modul und Satz; bei den Fragen auch der Text darüber.
SOLL_SAETZE: dict[str, str] = {
    "Gerichte/Uebersicht.tabelle_werte":
        ": tabelle = [ (\"geld_bis\", [.bg], [.lg]), (\"geld_ueber\", [.lg], [.olg]), (\"mahnklage\", [.bg, .lg], [.lg, .olg]), (\"miete\", [.bg], [.lg]), (\"wohnungseigentum\", [.bg], [.lg]), (\"grenze_besitz\", [.bg, .bg], [.lg]), (\"ehe\", [.bg], [.lg]), (\"gewaltschutz\", [.bg], [.lg]), (\"obsorge\", [.bg], [.lg]), (\"erwachsenenvertretung\", [.bg], [.lg]), (\"unterhalt_gerade\", [.bg], [.lg]), (\"unterhalt_partner\", [.bg], [.lg]), (\"verlassenschaft\", [.bg], [.lg]), (\"unterbringung\", [.bg], [.lg]), (\"arbeit\", [.lg, .asg], [.olg]), (\"sozial\", [.lg, .asg], [.olg]), (\"firmenstreit\", [.bg, .bghs, .lg, .hg], [.lg, .hg, .olg]), (\"grundbuch\", [.bg], [.lg]), (\"firmenbuch\", [.lg, .hg], [.olg]), (\"privatkonkurs\", [.bg], [.lg]), (\"unternehmensinsolvenz\", [.lg, .hg], [.olg]), (\"pfaendung\", [.bg], [.lg]), (\"straf_bg\", [.bg], [.lg]), (\"straf_einzelrichter\", [.lgEinzelrichter], [.olg]), (\"straf_schoeffen\", [.schoeffen], [.olg, .ogh]), (\"straf_geschworene\", [.geschworene], [.olg, .ogh]), (\"verkehrsstrafe\", [.lvwg, .bfg], [.vwgh, .vfgh]), (\"gemeindebescheid\", [.lvwg, .bfg], [.vwgh, .vfgh]), (\"bundesbescheid\", [.bvwg], [.vwgh, .vfgh]), (\"arbeitslosengeld\", [.bvwg], [.vwgh, .vfgh]), (\"steuerbescheid\", [.bfg, .lvwg], [.vwgh, .vfgh]), (\"amtshaftung\", [.lg], [.olg]) ]",
    "Gerichte/Uebersicht.fehlende_voraussetzungen":
        ": wegGericht false = none ∧ grundbuch false = none ∧ firmenbuch false true = [] ∧ firmenbuch true false = [] ∧ pfaendung .ausgeschlossen = none ∧ gewaltschutz 1 2 = none",
    "Gerichte/Uebersicht.oertlich_zivil":
        ": JN.Zustaendigkeit.allgemeineGerichtsstaende { wohnsitze := [1], aufenthalte := [2] } = [1, 2] ∧ JN.Zustaendigkeit.moeglicheGerichte { wohnsitze := [2], liegenschaft := some 7 } true false false = [7] ∧ JN.AusschliesslicherGerichtsstand.bestandGerichtsstand true true 7 = some 7 ∧ WEG.VerfahrenGebuehren.zustaendig52 .beschlussWirksamkeit true = .ja ∧ 3 ∉ KSchG.Gerichtsstand.moeglicheGerichteGegenVerbraucher { wohnsitze := [1], erfuellungsort := some 3 } {} false true false ∧ 1 ∈ KSchG.Gerichtsstand.moeglicheGerichteGegenVerbraucher { wohnsitze := [1], erfuellungsort := some 3 } {} false true false",
    "Gerichte/Uebersicht.oertlich_familie":
        ": JN.Ehegerichtsstand.gerichtsstand76 ⟨false, [1], [2], [1]⟩ = .sprengel [1] ∧ JN.Ehegerichtsstand.gerichtsstand76 ⟨false, [1], [2], [3]⟩ = .sprengel [2] ∧ JN.Pflegschaftszustaendigkeit.pflegschaftsgericht .minderjaehrig ⟨[1], [2], [3], [4], [5]⟩ = .sprengel [1] ∧ JN.Pflegschaftszustaendigkeit.pflegschaftsgericht .sonstigeSchutzberechtigte ⟨[1], [2], [3], [4], [5]⟩ = .sprengel [1] ∧ JN.Ehegerichtsstand.ausschliesslich76a ⟨true, true, 9, none, stand⟩ = some 9 ∧ JN.Familienzustaendigkeit.unterhaltsgericht stand .minderjaehrigesKind ⟨[1], [2], [3], [4]⟩ false = .gericht [1] ∧ JN.Verlassenschaftszustaendigkeit.abhandlungsgericht (JN.Verlassenschaftszustaendigkeit.fall stand false [3] none) = .sprengel [3]",
    "Gerichte/Uebersicht.oertlich_sozial_deutschland":
        ": ASGG.Wohnsitzausland7.gerichte ⟨2026, 12, 28⟩ [.deutschland] = some (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg])",
    "Gerichte/Uebersicht.oertlich_arbeit":
        ": (∀ a : DHG.Arbeitsgericht.Anknuepfung, DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.wohnsitzArbeitnehmer = some true ∧ DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.unternehmenssitz = some true ∧ DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.arbeitsort = some true ∧ DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.zahlungsort = some true ∧ DHG.Arbeitsgericht.zustaendig (.arbeitsrechtssache 1) a a.allgemeinerGerichtsstand = some true) ∧ ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[1], [], []⟩ = some .besteht ∧ ASGG.Zustaendigkeit.sozialZustaendig .leistung 2 ⟨[1], [], []⟩ = some .ausgeschlossen ∧ ASGG.Zustaendigkeit.sozialZustaendig .insolvenzEntgelt 3 ⟨[1], [], [3]⟩ = some .besteht",
    "Gerichte/Uebersicht.oertlich_register":
        ": JN.RealUndGrundbuchsgericht.buchgericht118 stand true .sonstige .tirol 4 = some (.lage 4) ∧ JN.Firmenbuchgericht.oertlichZustaendig stand .firmenbuch ⟨some 1, [], none, none, none⟩ = .sprengel 1 ∧ IO.Insolvenzgericht.zustaendig (σ := Nat) ⟨[1], [2], [], []⟩ = some (.unternehmen, [1]) ∧ IO.Insolvenzgericht.zustaendig (σ := Nat) ⟨[], [2], [], []⟩ = some (.aufenthalt, [2]) ∧ EO.Zustaendigkeit3.gerichteNach4 { wohnsitze := [1] } (some (.sache 9)) = [1] ∧ EO.Zustaendigkeit3.gerichteNach4 {} (some (.sache 9)) = [9]",
    "Gerichte/Uebersicht.oertlich_straf":
        ": (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 1 ∧ (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 2 ∧ (StPO.OertlicheZustaendigkeit.ortHauptverfahren false ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9).gericht = 3 ∧ (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.nichtFeststellbar, .imAusland, .nichtFeststellbar, .imSprengel 4⟩ 9).gericht = 4 ∧ (StPO.OertlicheZustaendigkeit.ortHauptverfahren true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ 9).gericht = 9 ∧ JGG.Zustaendigkeit.oertlich29 17 stand true = some .gewoehnlicherAufenthalt ∧ JGG.Zustaendigkeit.oertlich29 18 stand true = some .nichtNach29",
    "Gerichte/Uebersicht.oertlich_sonder":
        ": gewaltschutz 1 1 = some .bg ∧ EO.Verfuegungsgericht387.zustaendig387 .gleichrangig .wortlaut .wohnung382b (.prozessAnhaengig 5) EO.Verfuegungsgericht387.musterOrte387 5 = .besteht ∧ AHG.Haftung.zustaendig ⟨7, true⟩ 7 = true ∧ AHG.Haftung.zustaendig ⟨7, true⟩ 8 = false",
    "Gerichte/Uebersicht.gericht_ausnahmen":
        ": BVG.Gemeinde.instanzenzug false = .zweistufig ∧ BVG.Gemeinde.instanzenzug true = .ausgeschlossen ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75001 false 40000 = .greiftNicht ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 true 40000 = .greiftNicht ∧ JGG.Zustaendigkeit.geschworenengericht27 16 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧ JGG.Zustaendigkeit.geschworenengericht27 20 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .ja) ∧ JGG.Zustaendigkeit.geschworenengericht27 15 stand .zehnBisZwanzigOderLebenslang .nein = some (.geregelt .nein)",
    "Gerichte/Uebersicht.sozialversicherung_fristen":
        ": ASGG.Sozialklage67.klagefrist .sonstige = .wochen 4 ∧ ASGG.Sozialklage67.klagefrist .pension = .monate 3 ∧ ASGG.Sozialklage67.klagefrist .pflegegeld = .monate 3 ∧ ASGG.Sozialklage67.wartezeitMonate false = 6 ∧ ASGG.Sozialklage67.wartezeitMonate true = 3",
    "Gerichte/Uebersicht.fristen_liste":
        ": VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧ BAO.Beschwerde.monatsfristEnde AVG.Fristen.kalender2026 (AVG.Fristen.tagNr 2026 12 3) = AVG.Fristen.tagNr 2027 1 4 ∧ BFAVG.Beschwerde.beschwerdefrist .artikel67Abs7a = .tage 10 ∧ BFAVG.Beschwerde.beschwerdefrist .ueberstellungsentscheidung = .wochen 2 ∧ VStG.Strafverfahren.rechtsbehelfsfristWochen .einspruch = some 2 ∧ ZPO.Notfristen464.einspruchsfristRechnerisch 100 = 128 ∧ StPO.Beendigung.anmeldefristTage .bezirksgericht .berufung = some 3 ∧ StPO.Beendigung.anmeldefristTage .landesgerichtKollegial .nichtigkeitsbeschwerde = some 3 ∧ ZPO.Besitzstoerung454.klageFristgerecht .zivilrecht Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 11 11) (AVG.Fristen.tagNr 2026 12 11) = .ja ∧ ZPO.Besitzstoerung454.klageFristgerecht .zivilrecht Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 11 11) (AVG.Fristen.tagNr 2026 12 12) = .nein ∧ ArbVG.Kuendigungsanfechtung.letzterTag .zustimmung .arbeitnehmer 0 = some 14",
    "Gerichte/Diagramm.gericht_weg_pruefung":
        "(a : Anliegen) : knotenGerichte ((weg a).getLast?.getD \"\") = erwartet a",
    "Gerichte/Diagramm.behoerde_zuerst":
        "(a : Anliegen) (h : a.behoerdenschreiben = true) : (weg a).getLast? = some \"behoerde\"",
    "Gerichte/Diagramm.endknoten_wert":
        ": ausserStreit = .bg ∧ zivil (some .ehesache) 100000000 = .bg ∧ zivil (some .unterhalt) 100000000 = .bg ∧ zivil (some .bestand) 100000000 = .bg ∧ zivil (some .grenzen) 100000000 = .bg ∧ zivil (some .besitzstoerung) 100000000 = .bg ∧ wegGericht true = some .bg ∧ arbeit false = .lg ∧ arbeit true = .asg ∧ amtshaftung 7 = some .lg",
    "Gerichte/Diagramm.gericht_endknoten_erreichbar":
        ": ([ (⟨true, false, false, false, false, false, 0⟩ : Anliegen), ⟨false, true, false, false, false, false, 0⟩, ⟨false, false, false, true, false, false, 0⟩, ⟨false, false, false, false, true, false, 0⟩, ⟨false, false, false, false, false, true, 0⟩, ⟨false, false, false, false, false, false, 1500001⟩, ⟨false, false, false, false, false, false, 1500000⟩ ].map (fun a => (weg a).getLast?)) = [some \"behoerde\", some \"lgArbeit\", some \"lgSchaden\", some \"bgFamilie\", some \"bgMiete\", some \"lg\", some \"bg\"]",
    "Gerichte/Diagramm.gericht_weg_folgt_kanten":
        "(a : Anliegen) : (weg a).head? = some \"start\" ∧ folgtKanten gerichtDiagramm (weg a) = true",
    "Gerichte/Diagramm.gericht_verlinkt":
        ": alleKnotenVerlinkt gerichtDiagramm = true",
    "Gerichte/Diagramm.gerichtDiagramm_wohlgeformt":
        ": gerichtDiagramm.Wohlgeformt",
    "Fragen/Gerichte.frage_betrag_ueber_grenze":
        ": zivil none 1800000 = .lg ∧ zivil (some .bestand) 1800000 = .bg ∧ zivil (some .unterhalt) 1800000 = .bg ∧ handel 1800000 true = some .hg ∧ JN.Zustaendigkeit.allgemeineGerichtsstaende { wohnsitze := [1], aufenthalte := [2] } = [1, 2]",
    "Fragen/Gerichte.frage_straferkenntnis_verkehr":
        ": verkehrsstrafe = [.lvwg, .bfg] ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧ VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht",
    "Fragen/Gerichte.frage_pflegegeld_gericht":
        ": arbeit false = .lg ∧ arbeit true = .asg ∧ ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[1], [], []⟩ = some .besteht ∧ ASGG.Zustaendigkeit.sozialZustaendig .leistung 2 ⟨[1], [], []⟩ = some .ausgeschlossen ∧ ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[], [], []⟩ = none",
}
SOLL_FRAGEN: dict[str, str] = {
    "frage_betrag_ueber_grenze":
        "**Frage:** Jemand schuldet mir 18 000 Euro. Muss ich beim Bezirksgericht oder beim Landesgericht klagen? **Antwort:** In der Regel beim Landesgericht, denn die Grenze für das Bezirksgericht ist 15 000 Euro (§ 49 Abs 1 JN). Bei Mietstreit und bei manchem Unterhalt bleibt es trotzdem beim Bezirksgericht, und Klagen gegen eine im Firmenbuch eingetragene Firma aus einem Geschäft für ihr Unternehmen gehen in Wien an das Handelsgericht. Örtlich ist meist das Gericht zuständig, wo die andere Person wohnt oder sich gewöhnlich aufhält (§ 66 JN); in manchen Fällen dürfen Sie auch anderswo klagen oder müssen es. Vor dem Landesgericht brauchen Sie eine Anwältin oder einen Anwalt.",
    "frage_straferkenntnis_verkehr":
        "**Frage:** Ich habe wegen eines Verkehrsdelikts ein Straferkenntnis bekommen und will mich wehren. Welches Gericht entscheidet? **Antwort:** Das Landesverwaltungsgericht, auch wenn die Polizei gestraft hat, in Wien bei der Parkometerabgabe (etwa ohne Parkschein) aber das Bundesfinanzgericht (§ 5 WAOR). Sie haben nur vier Wochen Zeit und geben die Beschwerde bei der Behörde ab, die gestraft hat, nicht beim Gericht (§§ 7, 12 VwGVG). Bei kleinen Strafen (höchstens 750 Euro angedroht, keine Haft möglich, höchstens 400 Euro verhängt) gibt es danach keine Revision wegen Verletzung Ihrer Rechte an den Verwaltungsgerichtshof (§ 25a Abs 4 VwGG).",
    "frage_pflegegeld_gericht":
        "**Frage:** Die Pensionsversicherung hat mir das Pflegegeld abgelehnt. Bei welchem Gericht klage ich? **Antwort:** Beim Landesgericht, in Wien beim Arbeits- und Sozialgericht Wien (§ 3 ASGG). Sie haben nur drei Monate ab Zustellung des Bescheides, danach können Sie den Anspruch nicht mehr einklagen (§ 67 Abs 2 ASGG). Örtlich zählt, wo Sie wohnen oder sich gewöhnlich aufhalten (§ 7 Abs 1 ASGG); ohne Wohnsitz im Inland gelten eigene Regeln. In erster Instanz brauchen Sie keinen Anwalt (§ 39 Abs 3 ASGG).",
}

# SHA-256 (10 Stellen) je Tabellenzeile, des übrigen Textes und der Gerichtsliste. Wer etwas ändert, ändert es hier mit (nach neuem
# Lesen am RIS); `--summen` gibt die Werte aus.
SOLL_ZEILEN: list[str] = [
    "bfc81d2d9f", "1b7ea1b2c0", "4a42dd4ade", "a823bae92b", "24207ab91d", "ad5416730a", "52de2a9081", "d8f6f4df5f",
    "5736fce069", "a36577e346", "f5ae633ca8", "0391f811d6", "c045d74770", "5939944a56", "c398bada74", "312dd2e96e",
    "ac6c5e7742", "5a024b45bc", "d0de59cc1b", "5061c31883", "f23df22d28", "6fda782b76", "0264203aae", "eb8343884f",
    "3fbca8b674", "f85d448d0a", "7b3d62ca7d", "d1c00c63e2", "e75b5bb7e4", "05144ef827", "41764983e7", "2ef2d6337f",
    "e8921cbb29", "768d56af28",
]
SOLL_REST = "8f1b3551e9"
SOLL_LISTE = "46be3fe134"
# Gerichte je Art und Land in der Liste.
SOLL_ANZAHL = {
    "BG": {"Burgenland": 6, "Kärnten": 11, "Niederösterreich": 26, "Oberösterreich": 18, "Salzburg": 6, "Steiermark": 15, "Tirol": 13,
           "Vorarlberg": 5, "Wien": 13},
    "LG": {"Burgenland": 1, "Kärnten": 1, "Niederösterreich": 4, "Oberösterreich": 4, "Salzburg": 1, "Steiermark": 3, "Tirol": 1,
           "Vorarlberg": 1, "Wien": 4},
}
# Bezirksgerichte in Kärnten ab 1. Jänner 2027.
SOLL_KAERNTEN_2027 = 8

fehler: list[str] = []


def pruefsumme(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:10]


def modulwerte() -> dict[str, tuple[set[str], set[str]]]:
    start = MODUL.index("theorem tabelle_werte")
    block = MODUL[start:MODUL.index(":= by", start)]
    werte = {}
    for k, a, b in re.findall(r'\("(\w+)", \[([^\]]*)\], \[([^\]]*)\]\)', block):
        werte[k] = ({x.strip().lstrip(".") for x in a.split(",")}, {x.strip().lstrip(".") for x in b.split(",")})
    return werte


def zellen(zeile: str) -> list[str]:
    return [c.strip() for c in zeile.strip("|").split("|")]


def tabellen() -> tuple[list[list[str]], str]:
    zeilen, rest, drin = [], [], False
    for z in SEITE.splitlines():
        if z == KOPF:
            zeilen.append([])
            drin = True
            rest.append(z)
        elif drin and z.startswith("|"):
            if z.startswith("|---"):
                rest.append(z)
            else:
                zeilen[-1].append(z)
        else:
            drin = False
            rest.append(z)
    return zeilen, "\n".join(rest)


def genannt(zelle: str) -> set[str]:
    for z in ZUSATZ:
        zelle = re.sub(z, "", zelle)
    return {k for k, muster in NAMEN.items() if re.search(muster, zelle)}


werte = modulwerte()
tab, rest = tabellen()
if [len(t) for t in tab] != [len(z) for z in ZEILEN]:
    fehler.append(f"Zeilen je Tabelle {[len(t) for t in tab]} statt {[len(z) for z in ZEILEN]}")
alle = [k for z in ZEILEN for k in z if k]
if sorted(alle) != sorted(werte):
    fehler.append(f"Schlüssel im Modul und auf der Seite verschieden: {sorted(set(alle) ^ set(werte))}")
for i, (t, schluessel) in enumerate(zip(tab, ZEILEN)):
    for z, k in zip(t, schluessel):
        c = zellen(z)
        if len(c) != 5:
            fehler.append(f"Tabelle {i + 1}: {len(c)} Spalten in {c[0]!r}")
            continue
        if k is None or k not in werte:
            continue
        for spalte, soll, name in ((1, werte[k][0], "erste"), (3, werte[k][1], "nächste")):
            ist = genannt(c[spalte])
            # „Landesgericht (Einzelrichter)“ nennt das Landesgericht mit
            if soll & {"lgEinzelrichter", "schoeffen", "geschworene"}:
                ist -= {"lg"}
            if ist != soll:
                fehler.append(f"{k}: {name} Instanz {sorted(ist)}, das Modul sagt {sorted(soll)}")

daten = json.loads(LISTE)
namen = collections.Counter((e["art"], e["land"], e["name"]) for e in daten["gerichte"])
fehler += [f"doppelt: {n}" for n, anzahl in namen.items() if anzahl > 1]
for e in daten["gerichte"] + daten["kaernten_ab_2027"]:
    if e.get("art") in ("LG", "OLG") and e["name"] not in MIT_QUELLE:
        if e.get("nor") or e.get("quelle"):
            fehler.append(f"Quelle ohne Einrichtungsvorschrift: {e['name']}")
        elif e["name"] not in SEITE or f"[{e['name']}](" in SEITE:
            fehler.append(f"fehlt oder verlinkt: {e['name']}")
        continue
    if not e.get("nor") or not e.get("quelle") or e["nor"] not in e["quelle"]:
        fehler.append(f"ohne Quelle: {e['name']}")
    elif f"[{e['name']}]({e['quelle']})" not in SEITE:
        fehler.append(f"nicht auf der Seite: {e['name']}")
for art, je in SOLL_ANZAHL.items():
    ist = dict(collections.Counter(e["land"] for e in daten["gerichte"] if e["art"] == art))
    if ist != je:
        fehler.append(f"{art} je Land {ist}")
if len(daten["kaernten_ab_2027"]) != SOLL_KAERNTEN_2027:
    fehler.append("Kärnten ab 2027: Anzahl geändert")
n_bg = sum(SOLL_ANZAHL["BG"].values())
if f"Bezirksgerichte zählen wir {n_bg}." not in SEITE:
    fehler.append(f"Zahl der Bezirksgerichte ({n_bg}) fehlt")

for p in re.findall(r"\((AustrianLawLean/[\w/]+\.lean)\)", SEITE):
    if not (ROOT / p).is_file():
        fehler.append(f"{p} gibt es nicht")

def normal(s: str) -> str:
    return " ".join(s.split())


def quelle(name: str) -> str:
    return (ROOT / f"AustrianLawLean/{name}.lean").read_text(encoding="utf-8")


saetze, fragen = {}, {}
for m in ("Gerichte/Uebersicht", "Gerichte/Diagramm", "Fragen/Gerichte"):
    for name, aussage in re.findall(r"^theorem (\w+)\b(.*?):=\s*by\b", quelle(m), re.M | re.S):
        saetze[f"{m}.{name}"] = normal(aussage)
for text, name in re.findall(r"^/--((?:(?!-/).)*)-/\ntheorem (\w+)", quelle("Fragen/Gerichte"), re.M | re.S):
    fragen[name] = normal(text)
for was, ist_d, soll_d in (("Satz", saetze, SOLL_SAETZE), ("Frage", fragen, SOLL_FRAGEN)):
    for n in sorted(set(ist_d) | set(soll_d)):
        if ist_d.get(n) != soll_d.get(n):
            fehler.append(f"{was} {n}: weicht vom Test ab")

dot = (ROOT / "site/dot/gericht-welches.dot").read_text(encoding="utf-8")
svg = (ROOT / "site/dot/gericht-welches.svg").read_text(encoding="utf-8")
lean_baum = quelle("Gerichte/Diagramm")
knoten = dict(re.findall(r'^  "(\w+)" \[label="((?:[^"\\]|\\.)*)"', dot, re.M))
kanten = re.findall(r'^  "(\w+)" -> "(\w+)" \[label="([^"]*)"\]', dot, re.M)
if knoten != SOLL_KNOTEN:
    fehler.append(f"DOT-Knoten weichen ab: {sorted(k for k in set(knoten) | set(SOLL_KNOTEN) if knoten.get(k) != SOLL_KNOTEN.get(k))}")
if kanten != SOLL_KANTEN:
    fehler.append("DOT-Kanten weichen ab")
fehler += [f"Knoten {k}: Text nicht in Gerichte/Diagramm.lean" for k, v in SOLL_KNOTEN.items() if f'"{v}"' not in lean_baum]
im_svg = {m: [html.unescape(x) for x in re.findall(r"<text [^>]*>([^<]*)</text>", block)]
          for m, block in re.findall(r'<g id="node\d+" class="node">\n<title>(\w+)</title>(.*?)(?=<!-- |\Z)', svg, re.S)}
for k, v in SOLL_KNOTEN.items():
    if im_svg.get(k) != v.split("\\n"):
        fehler.append(f"SVG-Knoten {k}: {im_svg.get(k)}")
if set(im_svg) != set(SOLL_KNOTEN):
    fehler.append("SVG: andere Knoten")

bekannt = set()
for f in glob.glob(str(ROOT / "stand/*.json")):
    for n in json.loads(pathlib.Path(f).read_text(encoding="utf-8")).get("normen", []):
        bekannt |= {n.get("dokumentnummer"), *n.get("bekannt", []), *n.get("historisch", [])}
fehler += [f"{x} nicht in stand/" for x in sorted(set(re.findall(r"NOR\d{8}", SEITE + LISTE)) - bekannt)]

ist = [pruefsumme(z) for t in tab for z in t]
if "--summen" in sys.argv:
    print(ist)
    print(pruefsumme(rest), pruefsumme(LISTE))
    sys.exit(0)
if len(ist) != len(SOLL_ZEILEN):
    fehler.append(f"{len(ist)} Tabellenzeilen statt {len(SOLL_ZEILEN)}")
namen_z = [f"Tabelle {i + 1}, Zeile {j + 1}" for i, t in enumerate(ZEILEN) for j in range(len(t))]
fehler += [f"{n}: Zeile geändert" for n, a, b in zip(namen_z, ist, SOLL_ZEILEN) if a != b]
if pruefsumme(rest) != SOLL_REST:
    fehler.append("Text außerhalb der Tabellen geändert")
if pruefsumme(LISTE) != SOLL_LISTE:
    fehler.append("Gerichtsliste geändert")

for f in fehler:
    print("FEHLER:", f)
if fehler:
    sys.exit(1)
print(f"OK: {len(ist)} Tabellenzeilen stimmen mit Modul und Prüfsummen überein, {len(daten['gerichte'])} Gerichte in der Liste")
