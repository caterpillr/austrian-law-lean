#!/usr/bin/env python3
"""Die Seite site/aufbewahrung.md gegen das Lean-Modul `Aufbewahrung/Uebersicht.lean` (Jahre, Monate, Höchstdauer, Pflicht oder klug) und
gegen die hier festgehaltenen Texte und Belege: je Zeile alle Zellen, Paragraphen, volle Adressen und Modulpfade; dazu alles außer diesen
Zeilen (Prüfsumme: Überschriften, Spaltenköpfe, Text, jede weitere Tabellenzeile), die Zahl der Tabellenzeilen und die Beispieldaten."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/aufbewahrung.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Aufbewahrung/Uebersicht.lean").read_text(encoding="utf-8")

# Je Zeile: Kennung im Modul (leer: ohne Lean-Zahl), alle Zellen ohne die letzte, Linktexte, Adressen (RIS, EUR-Lex), Modulpfade, Gerüst
# der letzten Zelle. Wer eine Zeile ändert, ändert sie hier mit.
SOLL = [
    ('', 'Kassenbon beim Einkauf',
     'mitnehmen; für Reklamation und Garantie besser aufheben',
     'Erhalt', 'Pflicht',
     '§ 132a BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274682/NOR40274682.html',
     '',
     '·'),
    ('ware', 'Rechnung für ein Gerät oder andere Ware vom Händler',
     'mindestens 2 Jahre und 3 Monate aufheben',
     'Übergabe', 'klug',
     '§ 10 + § 28 VGG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279639/NOR40279639.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237889/NOR40237889.html',
     'AustrianLawLean/VGG/Frist.lean',
     '·, · · ·'),
    ('hauskauf', 'Unterlagen zum Kauf von Haus oder Wohnung',
     'solange die Immobilie Ihnen gehört, mindestens 3 Jahre und 3 Monate; nach einem Verkauf bis zum Ende der Steuerfristen',
     'Übergabe', 'klug',
     '§ 933 ABGB + § 30 EStG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279891/NOR40279891.html',
     'AustrianLawLean/ABGB/VerjaehrungHemmung.lean AustrianLawLean/EStG/Immobilienertragsteuer.lean',
     '·, · · · · ·'),
    ('arbeitenAmHaus', 'Rechnungen für Arbeiten am Haus oder an der Wohnung (auch Heizung, Bad, Fliesen)',
     'solange die Immobilie Ihnen gehört, mindestens 3 Jahre und 3 Monate; nach einem Verkauf bis zum Ende der Steuerfristen',
     'Übergabe', 'klug',
     '§ 933 ABGB + § 30 EStG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279891/NOR40279891.html',
     'AustrianLawLean/ABGB/VerjaehrungHemmung.lean AustrianLawLean/EStG/Immobilienertragsteuer.lean',
     '·, · · · · ·'),
    ('privatkauf', 'Kaufbeleg für eine bewegliche Sache von Privat',
     'mindestens 2 Jahre und 3 Monate aufheben',
     'Übergabe', 'klug',
     '§ 933 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html',
     'AustrianLawLean/ABGB/VerjaehrungHemmung.lean',
     '· · ·'),
    ('urteil', 'Urteile und gerichtliche Vergleiche über Geld',
     '30 Jahre aufheben',
     'Urteil oder Vergleich', 'klug',
     '§ 1478 + § 1479 ABGB + OGH 3 Ob 157/22t',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019224/NOR12019224.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019225/NOR12019225.html https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Justiz&Dokumentnummer=JJT_20220929_OGH0002_0030OB00157_22T0000_000',
     'AustrianLawLean/ABGB/Verjaehrung.lean',
     '·, ·, · · ·'),
    ('zahlung', 'Zahlungsbeleg zur Rechnung eines Betriebs',
     'mindestens 3 Jahre aufheben',
     'Tag, an dem die Forderung erstmals verlangt werden konnte', 'klug',
     '§ 1486 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html',
     'AustrianLawLean/ABGB/Verjaehrung.lean',
     '· · ·'),
    ('', 'Mietvertrag, Übergabeprotokoll, Nachweis der Kaution',
     'bis die Miete zu Ende und die Kaution abgerechnet ist, sicherheitshalber 3 Jahre darüber hinaus',
     'Ende der Miete', 'klug',
     '§ 1486 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html',
     '',
     '·'),
    ('miete', 'Nachweis Ihrer Mietzahlungen',
     'mindestens 3 Jahre aufheben',
     'Fälligkeit', 'klug',
     '§ 1486 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html',
     'AustrianLawLean/ABGB/Verjaehrung.lean',
     '· · ·'),
    ('arbeitsentgelt', 'Lohnabrechnungen und eigene Arbeitsaufzeichnungen, für offenes Geld',
     'mindestens 3 Jahre aufheben; für die Pension viel länger (nächste Zeile)',
     'Fälligkeit', 'klug',
     '§ 1486 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html',
     'AustrianLawLean/ABGB/Verjaehrung.lean',
     '· · ·'),
    ('', 'Lohnzettel, Dienstzeugnisse und Nachweise über Versicherungszeiten',
     'bis Ihre Pension zuerkannt ist und der Bescheid stimmt',
     'Beginn der Arbeit', 'klug',
     '§ 247 ASVG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40196110/NOR40196110.html',
     '',
     '·'),
    ('schaden', 'Unterlagen zu Schaden oder Unfall',
     'mindestens 3 Jahre aufheben; ist der Schädiger noch unbekannt, länger, höchstens 30 Jahre',
     'Kenntnis von Schaden und Schädiger', 'klug',
     '§ 1489 ABGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019236/NOR12019236.html',
     'AustrianLawLean/ABGB/Verjaehrung.lean',
     '· · ·'),
    ('veranlagung', 'Belege zur Arbeitnehmerveranlagung',
     '7 Jahre aufheben; das Finanzamt kann Belege verlangen',
     'Ende des Veranlagungsjahres', 'klug',
     '§ 207 + § 209 + § 138 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40161286/NOR40161286.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40178362/NOR40178362.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12043912/NOR12043912.html',
     'AustrianLawLean/BAO/Verjaehrung.lean',
     '·, ·, · · ·'),
    ('', 'Kaufbelege für Wertpapiere',
     'bis nach dem Verkauf und bis zum Ende der Steuerfristen',
     'Kauf', 'klug',
     '§ 93 EStG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40282706/NOR40282706.html',
     '',
     '·'),
    ('oldtimer', 'Fahrtenbuch für ein Auto oder Motorrad, das als historisches Fahrzeug (Oldtimer) genehmigt ist',
     '3 Jahre aufheben',
     'letzte Eintragung', 'Pflicht',
     '§ 34 KFG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40277017/NOR40277017.html',
     'AustrianLawLean/KFG/HistorischeFahrzeuge.lean',
     '· · ·'),
    ('buecher', 'Bücher, Aufzeichnungen und Belege (Unternehmen, auch Vermietung)',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'Pflicht',
     '§ 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     'AustrianLawLean/BAO/AufzeichnungenUndKasse.lean',
     '· · ·'),
    ('unternehmensunterlagen', 'Unterlagen buchführungspflichtiger Unternehmen nach dem Unternehmensgesetzbuch (auch Geschäftsbriefe)',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'Pflicht',
     '§ 212 UGB',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40167603/NOR40167603.html',
     'AustrianLawLean/UGB/GeschaefteAufbewahrung.lean',
     '· · ·'),
    ('kassenbeleg', 'Zweitschrift der Kassenbelege',
     '7 Jahre aufheben',
     'Ende des Jahres der Ausstellung', 'Pflicht',
     '§ 132a BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274682/NOR40274682.html',
     'AustrianLawLean/BAO/AufzeichnungenUndKasse.lean',
     '· · ·'),
    ('grundstueck', 'Unterlagen zu Grundstücken (Umsatzsteuer)',
     '22 Jahre aufheben',
     'nennt das Gesetz nicht; sicherheitshalber ab Jahresende', 'Pflicht',
     '§ 18 UStG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263529/NOR40263529.html',
     'AustrianLawLean/UStG/Aufzeichnung.lean',
     '· · ·'),
    ('lohnkonto', 'Lohnkonto',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'Pflicht',
     '§ 76 EStG + § 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263371/NOR40263371.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     'AustrianLawLean/BAO/AufzeichnungenUndKasse.lean',
     '·, · · ·'),
    ('arbeitszeit', 'Arbeitszeitaufzeichnungen',
     'sicherheitshalber 7 Jahre aufheben; das Arbeitszeitgesetz nennt keine Dauer',
     'Ende des Kalenderjahres', 'klug',
     '§ 26 AZG + § 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40206209/NOR40206209.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     '',
     '·, ·'),
    ('urlaub', 'Urlaubsaufzeichnungen',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'klug',
     '§ 8 UrlG + § 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12097977/NOR12097977.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     'AustrianLawLean/BAO/AufzeichnungenUndKasse.lean',
     '·, · · ·'),
    ('', 'Kleiner Verein: Einnahmen-Ausgaben-Rechnung',
     'sicherheitshalber 7 Jahre aufheben; mit Aufzeichnungspflichten für das Finanzamt ist das Pflicht',
     'Ende des Jahres', 'klug',
     '§ 21 VerG + § 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40029832/NOR40029832.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     '',
     '·, ·'),
    ('vereinGross', 'Großer Verein: gewöhnliche Einnahmen oder Ausgaben zwei Jahre nacheinander jeweils über 1 Million Euro (ab dem Jahr danach)',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'Pflicht',
     '§ 22 VerG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40167773/NOR40167773.html',
     'AustrianLawLean/VerG/Aufbewahrung.lean',
     '· · ·'),
    ('thanatopraxie', 'Bestattung (Steiermark): Protokoll über eine Thanatopraxie',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Pflicht',
     '§ 20 Stmk. Leichenbestattungsgesetz',
     'https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000221/LST40000221.html',
     'AustrianLawLean/StmkLBG/Ueberfuehrung.lean',
     '· · ·'),
    ('graeberverzeichnis', 'Friedhofsträger (Steiermark): Gräberverzeichnis samt Übersichtsplan nach der Auflassung',
     'mindestens 30 Jahre aufheben oder der Bezirksverwaltungsbehörde übergeben',
     'Auflassung', 'Pflicht',
     '§ 38 Stmk. Leichenbestattungsgesetz',
     'https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40000239/LST40000239.html',
     'AustrianLawLean/StmkLBG/Grab.lean',
     '· · ·'),
    ('fanglizenzKopie', 'Tirol, wer ein Fischereirevier bewirtschaftet: Kopien der erteilten Fanglizenzen',
     '2 Jahre aufheben',
     'nennt das Gesetz nicht; das Modell zählt ab der Erteilung', 'Pflicht',
     '§ 30 Abs 5 Tiroler Fischereigesetz',
     'https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40046285/LTI40046285.html',
     'AustrianLawLean/TirFischG/Lizenz.lean',
     '· · ·'),
    ('betriebskosten', 'Belege zur Betriebskostenabrechnung (Vermieter)',
     '7 Jahre aufheben',
     'Ende des Kalenderjahres', 'Pflicht',
     '§ 18 UStG + § 132 BAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40263529/NOR40263529.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12057374/NOR12057374.html',
     'AustrianLawLean/BAO/AufzeichnungenUndKasse.lean',
     '·, · · ·'),
    ('bewerbung', 'Unterlagen zu einer abgelehnten Bewerbung',
     'mindestens 7 Monate ab Zugang der Absage aufheben; läuft ein Verfahren, bis zu dessen Ende und der Klagefrist danach',
     'Zugang der Absage', 'klug',
     '§ 15 + § 29 GlBG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40151377/NOR40151377.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40100145/NOR40100145.html',
     'AustrianLawLean/GlBG/Bewerbung.lean',
     '·, · · ·'),
    ('fahrtschreiber', 'Fahrtschreiber in Bussen und schweren Lastwagen: Schaublätter, Ausdrucke und heruntergeladene Daten',
     '2 Jahre aufheben',
     'letzte Eintragung oder Aufzeichnung', 'Pflicht',
     '§ 103 KFG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40253991/NOR40253991.html',
     'AustrianLawLean/KFG/Fahrtschreiber.lean',
     '· · ·'),
    ('fahrtschreiberPruefung', 'Werkstatt, die Fahrtschreiber prüft: Prüfnachweise (Prüfungen ab 1. Dezember 2026)',
     '5 Jahre aufheben',
     'nennt das Gesetz nicht; das Modell zählt ab der Prüfung', 'Pflicht',
     '§ 24 KFG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279607/NOR40279607.html',
     'AustrianLawLean/KFG/TachoUndKilometerstand.lean',
     '· · ·'),
    ('arbeitsunfall', 'Als Arbeitgeber: Aufzeichnungen über Arbeitsunfälle (tödliche und solche mit mehr als drei Kalendertagen Ausfall)',
     'mindestens 5 Jahre aufheben',
     'nennt das Gesetz nicht; das Modell zählt ab der Aufzeichnung', 'Pflicht',
     '§ 16 ASchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40196055/NOR40196055.html',
     'AustrianLawLean/ASchG/Arbeitnehmerpflichten.lean',
     '· · ·'),
    ('', 'Als Arbeitgeber: Prüfbefunde für Kran, Hebebühne, Stapler, Tor und andere prüfpflichtige Arbeitsmittel',
     'bis das Arbeitsmittel ausgeschieden wird',
     'Prüfung', 'Pflicht',
     '§ 37 ASchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40026128/NOR40026128.html',
     'AustrianLawLean/ASchG/ArbeitsmittelPruefung.lean',
     '· · ·'),
    ('', 'Als Arbeitgeber: Verzeichnis der Beschäftigten, die krebserzeugenden oder ähnlich gefährlichen Stoffen ausgesetzt sind',
     'bis zum Ende der Einwirkung, dann an die Unfallversicherung geben',
     'Beginn der Einwirkung', 'Pflicht',
     '§ 47 ASchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40170196/NOR40170196.html',
     'AustrianLawLean/ASchG/Arbeitsstoffverzeichnis.lean',
     '· · ·'),
    ('', 'Als Arbeitgeber: Unterlagen über Pflichtuntersuchungen der Beschäftigten',
     'bis die Person aus dem Betrieb ausscheidet, dann an die Unfallversicherung geben',
     'Untersuchung', 'Pflicht',
     '§ 58 ASchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40149487/NOR40149487.html',
     'AustrianLawLean/ASchG/UntersuchungKosten.lean',
     '· · ·'),
    ('', 'Als Arbeitgeber: Verzeichnis der Beschäftigten, für die Lärm am Arbeitsplatz gefährlich ist',
     'bis zum Ende der Belastung, dann an die Unfallversicherung geben',
     'Beginn der Belastung', 'Pflicht',
     '§ 65 ASchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12108962/NOR12108962.html',
     'AustrianLawLean/ASchG/Laerm.lean',
     '· · ·'),
    ('', 'Als Arbeitgeber: Prüfbefunde für Ausrüstung gegen Absturz',
     'bis die Ausrüstung ausgeschieden wird',
     'Prüfung', 'Pflicht',
     '§ 14 PSA-V',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40161927/NOR40161927.html',
     'AustrianLawLean/ASchG/Schutzausruestung.lean',
     '· · ·'),
    ('hinweisdaten', 'Hinweisgeber-Meldestelle (intern oder extern): personenbezogene Daten aus Hinweisen',
     '5 Jahre aufheben, länger, solange ein schon eingeleitetes Verfahren sie braucht; danach löschen',
     'letzte Verarbeitung oder Übermittlung', 'Pflicht',
     '§ 8 HSchG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40251203/NOR40251203.html',
     'AustrianLawLean/HSchG/Hinweisgeber.lean',
     '· · ·'),
    ('arzt', 'Ärztin oder Arzt',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 51 ÄrzteG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279710/NOR40279710.html',
     'AustrianLawLean/AerzteG/Dokumentation.lean',
     '· · ·'),
    ('', 'Zahnärztin oder Zahnarzt',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 19 ZÄG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279023/NOR40279023.html',
     '',
     '·'),
    ('spital', 'Spital (Krankengeschichte)',
     'mindestens 30 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht und Kopien',
     '§ 10 KAKuG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40203841/NOR40203841.html',
     'AustrianLawLean/KAKuG/Krankengeschichte.lean',
     '· · ·'),
    ('pflege', 'Freiberufliche Pflege',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 5 GuKG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40264584/NOR40264584.html',
     'AustrianLawLean/GuKG/Pflichten.lean',
     '· · ·'),
    ('hebamme', 'Freiberufliche Hebamme',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 9 HebG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40156286/NOR40156286.html',
     'AustrianLawLean/HebG/Pflichten.lean',
     '· · ·'),
    ('medizinischTechnisch', 'Freiberuflich medizinisch-technisch (z. B. Physiotherapie)',
     '10 Jahre aufheben, dann vernichten',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 34 MTDG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40264039/NOR40264039.html',
     'AustrianLawLean/MTDG/Pflichten.lean',
     '· · ·'),
    ('psychologie', 'Psychologin oder Psychologe',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht oder Abschriften, die erste Kopie gratis',
     '§ 35 Psychologengesetz',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205109/NOR40205109.html',
     'AustrianLawLean/PsychG/Berufspflichten.lean',
     '· · ·'),
    ('psychotherapie', 'Psychotherapeutin oder Psychotherapeut',
     '10 Jahre aufheben, dann vernichten',
     'Ende der Leistungen', 'Einsicht und Abschriften, die erste Kopie gratis',
     '§ 44 PsychThG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40261815/NOR40261815.html',
     'AustrianLawLean/PsychThG/Pflichten.lean',
     '· · ·'),
    ('', 'Sanitäterinnen und Sanitäter (ihre Rettungsorganisation)',
     'mindestens 10 Jahre aufheben',
     'nennt das Gesetz nicht', 'Einsicht, die erste Kopie gratis',
     '§ 5 SanG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40027446/NOR40027446.html',
     '',
     '·'),
    ('rechtsanwalt', 'Rechtsanwältin oder Rechtsanwalt (Akten)',
     '5 Jahre aufheben',
     'Ende der Vertretung', 'Ihre Urkunden im Original und auf Verlangen Abschriften',
     '§ 12 RAO',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40221680/NOR40221680.html',
     'AustrianLawLean/RAO/Aktenaufbewahrung.lean',
     '· · ·'),
    ('ziviltechniker', 'Ziviltechnikerin oder Ziviltechniker (öffentliche Urkunden)',
     'mindestens 30 Jahre aufheben',
     'nennt das Gesetz nicht', 'hier nicht geprüft',
     '§ 15 ZTG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213941/NOR40213941.html',
     'AustrianLawLean/ZTG/Ausuebung.lean',
     '· · ·'),
    ('mediator', 'Eingetragene Mediatorin oder eingetragener Mediator',
     'mindestens 7 Jahre aufheben',
     'Ende der Mediation', 'auf Verlangen eine Gleichschrift',
     '§ 17 ZivMediatG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40041422/NOR40041422.html',
     'AustrianLawLean/ZivMediatG/Pflichten.lean',
     '· · ·'),
    ('fortpflanzung', 'Samen- oder Eizellspende (Krankenanstalt)',
     '30 Jahre aufheben, danach verwahrt sie der Landeshauptmann dauerhaft',
     'nennt das Gesetz nicht', 'Kind ab 14 Jahren: Einsicht und Auskunft',
     '§ 15 + § 20 FMedG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40203414/NOR40203414.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40168506/NOR40168506.html',
     'AustrianLawLean/FMedG/Aufzeichnungen.lean',
     '·, · · ·'),
    ('organspende', 'Organspende (Krankenanstalt, die Organe entnimmt oder verpflanzt)',
     'mindestens 30 Jahre aufheben',
     'nennt das Gesetz nicht', 'hier nicht geprüft',
     '§ 3e + § 3f KAKuG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40143493/NOR40143493.html https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40143494/NOR40143494.html',
     'AustrianLawLean/KAKuG/OrganeUndAusland.lean',
     '·, · · ·'),
    ('blutdepot', 'Bluttransfusion (Blutdepot des Spitals)',
     'mindestens 30 Jahre aufheben',
     'nennt das Gesetz nicht', 'hier nicht geprüft',
     '§ 8f KAKuG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40060867/NOR40060867.html',
     'AustrianLawLean/KAKuG/BlutUndMuttermilch.lean',
     '· · ·'),
    ('gewebe', 'Krankenanstalt oder freiberuflich verantwortliche Ärztin oder Zahnarzt: Verwendung menschlicher Zellen oder Gewebe',
     'mindestens 30 Jahre aufheben',
     'nennt das Gesetz nicht; das Modell zählt ab der Verwendung', 'hier nicht geprüft',
     '§ 32 Abs 1 GSG',
     'https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40203835/NOR40203835.html',
     'AustrianLawLean/GSG/Anwender.lean',
     '· · ·'),
    ('', 'Wettunternehmen in Niederösterreich: Aufzeichnungen zu ausgestellten Wettkundenkarten (Identität und Ausweisdaten)',
     'mindestens 5 Jahre aufheben',
     'nennt das Gesetz nicht', 'Pflicht',
     '§ 13 Abs 4 NÖ Wettgesetz',
     'https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40049318/LNO40049318.html',
     '',
     '·'),
]
PRUEFSUMME = "af84df95cfe531be31a34d5aa9de60c861b126602c2ce1cc3a15dd47ed32f701"
# Beispiele der Seite: die Daten müssen so auf der Seite und im Modul stehen.
BEISPIELE = [
    ("10. April 2026", "⟨2026, 4, 10⟩"), ("10. Juli 2028", "tagNr 2028 7 10"), ("12. März 2026", "⟨2026, 3, 12⟩"),
    ("12. März 2029", "tagNr 2029 3 12"), ("1. Jänner 2034", "2034 ⟨.nein, .nein⟩"), ("10. März 2036", "⟨2036, 3, 10⟩"),
]
# Ab dieser Zeile (gezählt ab 0) beginnt die Berufstabelle ohne Spalte „Pflicht oder klug“.
ERSTE_BERUFSZEILE = 38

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


alle = SEITE.splitlines()
namen = [s[1] for s in SOLL]
gefunden: list[str] = []
andere: list[str] = []
offen = list(namen)
for z in alle:
    erste = z.strip("|").split("|")[0].strip() if z.startswith("|") else None
    if offen and erste == offen[0]:
        gefunden.append(z)
        offen.pop(0)
    else:
        andere.append(z)
if offen:
    fehler.append(f"Zeilen fehlen oder stehen anders: {offen[:3]}")
tabellenzeilen = sum(z.startswith("|") for z in alle)
if tabellenzeilen != len(SOLL) + 6:
    fehler.append(f"Seite hat {tabellenzeilen} Tabellenzeilen, erwartet {len(SOLL) + 6} (mit Köpfen und Trennzeilen)")
zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in gefunden]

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
    ist = (" + ".join(t for t, _ in links if t != "Modell"), " ".join(u for _, u in links if u.startswith("http")),
           " ".join(u for _, u in links if not u.startswith("http")), re.sub(r"\[[^\]]+\]\([^)]*\)", "·", z[4]))
    for was, a, b in zip(("Paragraph", "Adresse", "Modulpfad", "Aufbau der Belegzelle"), ist, soll[5:]):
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

summe = hashlib.sha256("\n".join(andere).encode()).hexdigest()
if summe != PRUEFSUMME:
    fehler.append(f"Text außerhalb der Zeilen geändert (Prüfsumme {summe}); nach Prüfung hier nachtragen")

for seite_datum, modul_datum in BEISPIELE:
    if seite_datum not in SEITE:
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
