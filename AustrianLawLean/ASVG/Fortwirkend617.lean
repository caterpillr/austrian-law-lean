import AustrianLawLean.APG.Pension
import AustrianLawLean.ASVG.Angehoerige123
import AustrianLawLean.Grundlagen.Datum

/-!
# Noch wirkende Übergangsregeln der Novellen 2001 bis 2010 (§§ 600, 617, 625, 628, 644, 645, 652, 653 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 600 (`NOR40061166`), § 617 (`NOR40251092`), § 625 (`NOR40134267`), § 628 (`NOR40080766`), § 645 (`NOR40110993`), § 652 (`NOR40123305`), § 644 (`NOR40110561`), § 653 (`NOR40121082`), § 502 (`NOR40275010`).

Ergänzend gelesen: § 16 APG (`NOR40274909`). § 502 Abs 4 und 6 sowie §§ 644 Abs 4 und 653 Abs 3 ASVG sind am 30. Dezember 2026 gelesen.

Zitate:
* **§ 644 Abs 4 ASVG:** „Für Personen, die erst auf Grund des § 502 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 83/2009 Beiträge nachentrichten können, ist § 502 Abs. 4 so anzuwenden, dass auch für die Zeit nach dem 31. März 1959 Beiträge für insgesamt höchstens 180 Versicherungsmonate nachentrichtet werden können.“
* **§ 653 Abs 3 ASVG:** „Auf Personen, die vor dem 1. Jänner 1955 geboren sind, sind die §§ 238 Abs. 3 Z 4 sowie 243 Abs. 1 Z 1 und Abs. 2 in der am 31. Dezember 2004 geltenden Fassung weiterhin anzuwenden.“
* **§ 600 Abs 5 ASVG:** „Personen, die am 31. Dezember 1999 nach § 8 Abs. 1 Z 1 lit. d pflichtversichert waren, sowie Pensionisten aus den in § 273 Abs. 6 GSVG genannten Berufsgruppen mit Pensionsstichtagen ab dem 1. Jänner 2000 bleiben in der Krankenversicherung nach diesem Bundesgesetz pflichtversichert.“
* **§ 625 Abs 5 Satz 2 ASVG:** „Soweit Personen, die nach dem 31. Dezember 1954 geboren sind, bereits vor dem 1. Jänner 2005 Beiträge nach § 227 Abs. 3 unter Vervielfachung der Beitragsgrundlage mit einem Faktor entrichtet haben, sind ihnen die auf die Vervielfachung entfallenden Beitragsteile bei Anfall einer Direktpensionsleistung – aufgewertet mit dem der zeitlichen Lagerung entsprechenden Aufwertungsfaktor (§ 108 Abs. 4) – von Amts wegen zu erstatten; auf Antrag hat die Erstattung schon vor Pensionsanfall zu erfolgen.“
* **§ 617 Abs 6 ASVG:** „§ 70 Abs. 1 und 2 in der am 31. Dezember 2004 geltenden Fassung ist weiterhin auf Beiträge anzuwenden, die für Beitragszeiträume vor dem 1. Jänner 2005 entrichtet wurden.“
* **§ 617 Abs 10 ASVG:** „Abweichend von § 227 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 sind nach dem 31. Dezember 2004 gelegene Monate des Besuches einer Bildungseinrichtung nach Z 1 dieser Bestimmung weiterhin als Versicherungsmonate für die Erfüllung der Wartezeit für Leistungen aus dem Versicherungsfall des Todes zu berücksichtigen.“
* **§ 617 Abs 11 Satz 1 ASVG:** „Abweichend von § 253 Abs. 1 in der am 31. Dezember 2004 geltenden Fassung bestimmt sich das Anfallsalter für weibliche Versicherte, die das 60. Lebensjahr am oder nach dem 1. Jänner 2024 vollenden, nach § 3 des Bundesverfassungsgesetzes über unterschiedliche Altersgrenzen von männlichen und weiblichen Sozialversicherten, BGBl. Nr. 832/1992.“
* **§ 628 Abs 2 ASVG:** „Leidet die versicherte Person am 1. Juli 2006 an einer Krankheit, die erst auf Grund des Bundesgesetzes BGBl. I Nr. 131/2006 als Berufskrankheit gilt, oder ist sie vor dem 1. Juli 2006 an einer solchen Krankheit gestorben, so sind an sie oder an ihre Hinterbliebenen die Leistungen der Unfallversicherung zu erbringen, wenn der Versicherungsfall nach dem 31. Dezember 1955 eingetreten ist; die Leistungen sind frühestens ab 1. Juli 2006 zu erbringen, wenn der Antrag bis zum Ablauf des 30. Juni 2007 gestellt wird; wird der Antrag nach dem 30. Juni 2007 gestellt, so gebühren die Leistungen frühestens ab dem Tag der Antragstellung.“
* **§ 628 Abs 3a ASVG:** „Personen, die nach § 123 Abs. 8 lit. b in der am 31. Juli 2006 geltenden Fassung als Angehörige anspruchsberechtigt sind und zu diesem Zeitpunkt bereits das 27. Lebensjahr vollendet haben, bleiben weiterhin als Angehörige anspruchsberechtigt, so lange sich der maßgebliche Sachverhalt nicht ändert.“
* **§ 628 Abs 3b ASVG:** „Personen, die nach § 123 Abs. 8 lit. b in der am 31. Juli 2006 geltenden Fassung als Angehörige anspruchsberechtigt sind und zu diesem Zeitpunkt das 27. Lebensjahr noch nicht vollendet haben, bleiben weiterhin als Angehörige anspruchsberechtigt, so lange sich der maßgebliche Sachverhalt nicht ändert, längstens jedoch bis zum Ablauf des 31. Dezember 2009.“
* **§ 645 Abs 4 ASVG:** „Der Ausschluss nach § 123 Abs. 10 aufgrund eines Pensionsbezuges gilt nicht für Personen, die am 31. Juli 2009 als Angehörige anspruchsberechtigt sind, solange sich der maßgebliche Sachverhalt nicht ändert.“
* **§ 652 Abs 6 Z 3 ASVG:** „Im Falle des Wechsels der Rechtsform einer Gruppenpraxis in die Rechtsform einer Gesellschaft mit beschränkter Haftung erlischt der Einzelvertrag, wenn kein Gruppenpraxis-Gesamtvertrag nach § 342a Abs. 1 bis 4 anwendbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfragen `ris.py judikatur "ASVG §617"`, `"ASVG §628"`, `"ASVG §645"` mit `--gericht Justiz`: je 0 Treffer. VwGH und VfGH nicht abgefragt.

## Befunde

* **Geld zurück vom Schul- und Studiennachkauf (`nachkauf_erstattung`):** Wer ab 1955 geboren ist und vor 2005 Schul- oder Studienzeiten mit Zuschlag nachgekauft hat, erhält den Zuschlag aufgewertet zurück: bei Anfall einer Direktpension von Amts wegen, früher auf Antrag.
* **Schulzeiten zählen beim Tod weiter (`schulmonate_nur_fuer_tod`):** Monate des Schul- oder Hochschulbesuchs nach 2004 zählen für die Wartezeit von Leistungen aus dem Versicherungsfall des Todes; für andere Leistungen ordnet Abs 10 nichts an.
* **Spät beantragte Berufskrankheit (`berufskrankheit_antrag_spaet`):** Wer die Leistung nach dem 30. Juni 2007 beantragt, erhält sie frühestens ab dem Tag des Antrags.

## Annahmen

* § 617 Abs 10: die Monatszahl des Schulbesuchs ist schon nach § 227 Abs 1 Z 1 (in der bis 2004 geltenden Zählweise) bestimmt.
* § 645 Abs 4 wird nur auf den Pensionsbezug angewandt; die anderen Gründe des § 123 Abs 10 bleiben.

## Nicht modelliert

* @nicht-modelliert 10008147/p617/abs3: Personen vor 1955 (§ 8 Abs 1 Z 2 lit a bis g gilt nicht, §§ 227, 227a weiter); wirkt, soweit sie erstmals eine Pension beantragen, die Anrechnung dieser Zeiten ist hier nicht gerechnet. Abgeltungsbeträge sind Verrechnung zwischen Trägern.
* @nicht-modelliert 10008147/p617/abs4: § 18a in der neuen Fassung gilt auch für Fälle, die wegen des 30. Lebensjahrs des Kindes geendet hatten; die Voraussetzungen sind die des § 18a, nicht dieses Pakets.
* @nicht-modelliert 10008147/p617/abs8: § 76a Abs 1 alter Fassung für vor 1955 Geborene (Beitragsgrundlage der Weiterversicherung), Fassung nicht gelesen; ob sie heute noch Fälle hat, ist offen.
* @nicht-modelliert 10008147/p617/abs11/satz2-7: Tabelle des Frauenpensionsalters, identisch mit § 16 Abs 6 APG; gerechnet in `APG.Pension.regelalter`, hier nur verwiesen.
* @nicht-modelliert 10008147/p628/abs3: Fortgeltung alter Fassungen für vor 2007 eingetragene Gesellschaften ohne Rechtsformzusatz; die alten Fassungen von § 8, § 67 Abs 10 und § 335 nicht gelesen.
* @nicht-modelliert 10008147/p652/abs6/satz1: Einleitungssatz der Übergangsbestimmungen für Gruppenpraxen.
* @nicht-modelliert 10008147/p652/abs6/z1: Abschlussregeln für künftige Gruppenpraxis-Verträge zwischen Kassen und Ärztinnen oder Ärzten.
* @nicht-modelliert 10008147/p652/abs6/z2: Abschluss von Einzelverträgen offener Gesellschaften auf den alten Gesamtverträgen, bis Gruppenpraxis-Gesamtverträge bestehen; Abschlussfreiheit der Vertragsparteien, keine Rechtsfolge für bestehende Verträge.
* @nicht-modelliert 10008147/p594/abs1: Inkrafttreten der Euro-Umstellung mit 1. Jänner 2002 (Datumsliste).
* @nicht-modelliert 10008147/p594/abs2: Außerkrafttreten von §§ 46, 58 Abs 5, 104 Abs 4, 108b mit Ende 2001.
* @nicht-modelliert 10008147/p594/abs3: Einmalige Umrechnung der am 31. Dezember 2001 gespeicherten Schillingbeträge zum 1. Jänner 2002; danach rechnen alle Module in Euro.
* @nicht-modelliert 10008147/p594/abs4: Weitergeltung einer Verordnung über Jungholz und Mittelberg als Bundesgesetz mit Umrechnung 7,04 S je DM; die weitergeltenden Teile der Verordnung wurden nicht gelesen.
* @nicht-modelliert 10008147/p595: Inkrafttreten mit 2002 und Zahlungen aus dem Familienlastenausgleichsfonds für 2002 bis 2004, längst geleistet.
* @nicht-modelliert 10008147/p596: Inkrafttreten mit 2002 und Gebührenanspruch ab 2002 (§ 110 Abs 1); spätere Ansprüche folgen der geltenden Fassung.
* @nicht-modelliert 10008147/p597/abs1-2: Inkrafttretens- und Außerkrafttretensdaten der 59. Novelle.
* @nicht-modelliert 10008147/p597/abs3: Barzahlung laufender Leistungen, die schon vor 2002 bar ausgezahlt wurden: Auszahlungsweise, kein Anspruchsinhalt.
* @nicht-modelliert 10008147/p597/abs4: § 308 Abs 3 gilt auch für vor 2002 Aufgenommene; der Überweisungsbetrag nach geltender Fassung ist in `ASVG.Ueberweisungsbetrag308` gerechnet.
* @nicht-modelliert 10008147/p597/abs5: Auftrag an Hauptverband und Psychotherapieverband und Fortgeltung damals bestehender Verträge (Trägerorganisation).
* @nicht-modelliert 10008147/p597/abs6: Gleichstellung geringfügig Beschäftigter nur bis Ende 2005.
* @nicht-modelliert 10008147/p597/abs7-8: Sitzungsteilnahme im Überleitungsausschuss der Pensionsversicherungsanstalt bis 2005 (Trägerorganisation).
* @nicht-modelliert 10008147/p598: Inkrafttretensdaten 2002.
* @nicht-modelliert 10008147/p599: Inkrafttreten mit 1. Juli 2002.
* @nicht-modelliert 10008147/p600/abs1-4: Inkrafttretens- und Außerkrafttretensdaten der 60. Novelle samt Berichtsauftrag und Verordnungsermächtigung zum ELSY (2003).
* @nicht-modelliert 10008147/p600/abs4a: Berichtsauftrag und Verordnungsermächtigung zum Zeitpunkt des ELSY bis 2003.
* @nicht-modelliert 10008147/p600/abs6: Auflösung der Betriebskrankenkasse Pengg 2002.
* @nicht-modelliert 10008147/p600/abs7: §§ 351c bis 351j alter Fassung nur für Anbotstellungen nach September 2002; die Erstattungsregeln wurden seither neu gefasst.
* @nicht-modelliert 10008147/p600/abs8: § 77 Abs 6 Fassung 2002 für Weiterversicherte (Beitragstragung durch den Bund); spätere Novellen haben § 77 Abs 6 neu gefasst.
* @nicht-modelliert 10008147/p600/abs9: Neue Fassung für Versicherungsfälle nach 2002; heutige Fälle folgen dem geltenden Recht.
* @nicht-modelliert 10008147/p600/abs10: Rücklagen des Ausgleichsfonds 2002, Zweckzuschüsse vor September 2002 und Verwaltungskostenrechnung (Trägerorganisation).
* @nicht-modelliert 10008147/p600/abs12-13: Rücklagen des Ausgleichsfonds 2002, Zweckzuschüsse vor September 2002 und Verwaltungskostenrechnung (Trägerorganisation).
* @nicht-modelliert 10008147/p601: Inkrafttreten mit 2003 und Anwendung ab Beitragszeiträumen 2003 bzw. Prüfungen nach 2002.
* @nicht-modelliert 10008147/p602: Inkrafttreten von §§ 135 Abs 1 und 338 Abs 1 (2003).
* @nicht-modelliert 10008147/p603: Inkrafttreten 2002 und Rückerstattung des Behandlungsbeitrags Ambulanz; Anträge endeten nach § 609 Abs 4 mit 30. Juni 2004.
* @nicht-modelliert 10008147/p604: Inkrafttreten eines Richtsatzes 2003.
* @nicht-modelliert 10008147/p605: Inkrafttreten mit 1. Juni 2003.
* @nicht-modelliert 10008147/p606/abs1-2: Inkrafttretens- und Außerkrafttretensdaten 2003.
* @nicht-modelliert 10008147/p606/abs3: Verordnung zum Kostenbeitrag frühestens ab 2005, e-card-Einführung (Trägerorganisation).
* @nicht-modelliert 10008147/p606/abs4-7: Beitragssätze der Pensionistinnen und Pensionisten zur Krankenversicherung für die Übergangsjahre 2003/2004, längst abgerechnet.
* @nicht-modelliert 10008147/p606/abs8: Behandlungsbeitrag nach § 135a nur für das Kalenderjahr 2003.
* @nicht-modelliert 10008147/p607/abs1-2: Inkrafttretens- und Außerkrafttretensdaten 2004.
* @nicht-modelliert 10008147/p607/abs3: Beitragserstattung nach § 70b: für Stichtage ab 2004 nach neuer Fassung, für ältere Stichtage nur auf Antrag; § 70b selbst ist in diesem Paket nicht gelesen.
* @nicht-modelliert 10008147/p607/abs3a: Abweichende Pensionsanpassung der Jahre 2004 und 2005 über die Medianpension; in heutigen Pensionsbeträgen enthalten.
* @nicht-modelliert 10008147/p607/abs3b: § 108h Abs 1 letzter Satz (erste Anpassung) nur für Stichtage nach 2003; Anpassung heutiger Pensionen richtet sich nach § 108h.
* @nicht-modelliert 10008147/p607/abs15b: § 261 Abs 3 mit Monatsstufen für Stichtage 2004 bis 2008 (685. bis 713. Lebensmonat), längst abgelaufen.
* @nicht-modelliert 10008147/p607/abs8a: Altes Recht (§§ 253, 253b) für Stichtage 2004 bis Juni 2004; diese Personen haben das Regelpensionsalter erreicht.
* @nicht-modelliert 10008147/p607/abs8: Altes Recht für vorzeitige Alterspensionen mit Stichtag vor 2004 bzw. vor Juni 2004; diese Stichtage liegen mehr als zwanzig Jahre zurück, die Bezieher haben das Regelpensionsalter erreicht.
* @nicht-modelliert 10008147/p607/abs9: Altes Recht für vorzeitige Alterspension, wenn die Voraussetzungen bis Ende 2003 erfüllt waren; das Alter lag dabei vor 2004, die Personen haben das Regelpensionsalter erreicht.
* @nicht-modelliert 10008147/p607/abs9a: Alte Ausschlussregel der Invaliditätspension bei erfüllten Voraussetzungen dieser vorzeitigen Pension; nach Ende der Abs-9- bis Abs-22-Jahrgänge ohne neuen Fall.
* @nicht-modelliert 10008147/p607/abs10: Anhebung des Alters der vorzeitigen Alterspension für Stichtage Juli 2004 bis Juni 2014 (Monatstabelle, Jahrgänge bis 1949 bei Männern, bis 1954 bei Frauen); diese Personen sind über dem Regelpensionsalter.
* @nicht-modelliert 10008147/p607/abs10a: Wahrung eines nach Abs 10 bei früherem Antrag erworbenen Anspruchs; die Jahrgänge haben das Regelpensionsalter erreicht.
* @nicht-modelliert 10008147/p607/abs11: Neufeststellung nach Wegfall (0,55 % je Monat) zum Regelpensionsalter der Abs-10-Jahrgänge; bei diesen längst erreicht.
* @nicht-modelliert 10008147/p607/abs16: Alte Fassung von § 264 Abs 1 Z 1 und 2 für Stichtage nach 2003; ihr Verhältnis zur geltenden Fassung ist nicht geklärt, die geltende rechnet `ASVG.Witwenpensionsausmass264`.
* @nicht-modelliert 10008147/p607/abs17/s1: Höchstausmaß 87 % der knappschaftlichen Pension für Stichtage 2004 bis 2008.
* @nicht-modelliert 10008147/p607/abs18: Einkommensanrechnung bei der Ausgleichszulage für die Jahre 2004 bis 2008.
* @nicht-modelliert 10008147/p607/abs19: Befristete Ermächtigung 2004 bis 2006 zu Härteunterstützungen.
* @nicht-modelliert 10008147/p607/abs20: Altes Alter für Stichtage Juli bis November 2004 bei Kündigung bis Juni 2003.
* @nicht-modelliert 10008147/p607/abs21: Anpassung des Pensionsrechts der Dienstordnungen bis Ende 2003.
* @nicht-modelliert 10008147/p607/abs22: Altes Anfallsalter bei Altersteilzeitvereinbarungen vor April 2003; diese Vereinbarungen sind abgelaufen.
* @nicht-modelliert 10008147/p608: Rückwirkendes Inkrafttreten mit 1. Mai 2003.
* @nicht-modelliert 10008147/p609/abs1-2: Inkrafttretens- und Außerkrafttretensdaten der 61. Novelle.
* @nicht-modelliert 10008147/p609/abs3-4: Keine Einhebung alter Behandlungsbeiträge und Rückzahlungsanträge bis 30. Juni 2004.
* @nicht-modelliert 10008147/p609/abs4a: Ausnahme von der Aufwertung für 2003 eingeführte Beträge der Krankenversicherung.
* @nicht-modelliert 10008147/p609/abs9a: Inhalt der Vereinbarung über die ärztliche Bewilligung mit der e-card, frühe Einführungsphase 2004.
* @nicht-modelliert 10008147/p609/abs5-12: Gesamtvertrag, Amtsdauern und Verwaltungskostendeckel 2004, chef- und kontrollärztliche Bewilligung und Erstattungskodex bis 2005 (Trägerorganisation).
* @nicht-modelliert 10008147/p609/abs13-17: Erstbefüllung des Erstattungskodex 2004/2005; spätere Aufnahme und Streichung richten sich nach §§ 351c ff.
* @nicht-modelliert 10008147/p609/abs18: Ersetzt in Bundesrecht das Wort Heilmittelverzeichnis durch Erstattungskodex: Textanpassung ohne eigene Entscheidung.
* @nicht-modelliert 10008147/p609/abs19-20: Rabatt der Vertriebsfirmen 2004 bis 2006 und Prozentsätze für 2004/2005.
* @nicht-modelliert 10008147/p610: Inkrafttretensdaten und Geltung von § 460 Abs 3a und 4a nur für Bestellungen ab 2004 (Trägerorganisation).
* @nicht-modelliert 10008147/p611: Inkrafttreten und Außerkrafttreten 2004.
* @nicht-modelliert 10008147/p612: Einmalzahlung 2004, ausgezahlt bis Juni 2004.
* @nicht-modelliert 10008147/p613: Ersatzanspruch der Länder dafür bis April 2004.
* @nicht-modelliert 10008147/p614: § 264 Abs 2 bis 6a ab Juli 2004 für Todesfälle nach Juni 2004; heutige Todesfälle folgen der geltenden Fassung (`ASVG.Witwenpensionsausmass264`).
* @nicht-modelliert 10008147/p615: Inkrafttretensdaten 2004/2005.
* @nicht-modelliert 10008147/p616: Zahlungen an Gebietskrankenkassen aus dem Ausgleichsfonds 2004 bis 2008.
* @nicht-modelliert 10008147/p617/abs2a: Außerkrafttreten von § 607 Abs 14a mit 1. Jänner 2004 (die Bestimmung wurde später wieder eingefügt).
* @nicht-modelliert 10008147/p617/abs1-2: Inkrafttretens- und Außerkrafttretensdaten der 62. Novelle.
* @nicht-modelliert 10008147/p617/abs5: Beitragstragung für Teilversicherte 2005 bis 2009.
* @nicht-modelliert 10008147/p617/abs7: Beitragssatz zur Krankenversicherung der Pensionisten im Jahr 2005.
* @nicht-modelliert 10008147/p617/abs9: Pensionsanpassung 2006 und 2007 oberhalb des 15-fachen der Höchstbeitragsgrundlage; in heutigen Beträgen enthalten.
* @nicht-modelliert 10008147/p617/abs12: Aufteilung des Vermögens des Ausgleichsfonds zum Ende 2004.
* @nicht-modelliert 10008147/p618: Inkrafttreten und Konstituierung der neuen Gremien des Hauptverbandes 2004/2005.
* @nicht-modelliert 10008147/p619/abs1-2: Inkrafttretensdaten.
* @nicht-modelliert 10008147/p619/abs3: Ermächtigung der Gesamtvertragspartner, die ärztliche Bewilligung auszusetzen: ob sie vereinbart ist, ist Vertragssache.
* @nicht-modelliert 10008147/p619/abs4: Berichtsauftrag bis März 2006.
* @nicht-modelliert 10008147/p620: Inkrafttretens- und Außerkrafttretensdaten 2005.
* @nicht-modelliert 10008147/p621/abs1-2: Inkrafttretensdaten 2005.
* @nicht-modelliert 10008147/p621/abs4: Auftrag an die Landesgesetzgeber (Spitalsrecht), Ausführungsgesetze bis Mitte 2005.
* @nicht-modelliert 10008147/p622: Inkrafttreten für das Burgenland 2006 und Außerkrafttreten 2005.
* @nicht-modelliert 10008147/p623: Inkrafttreten mit 1. Jänner 2006.
* @nicht-modelliert 10008147/p624: Inkrafttretensdaten und Neuberechnung des Wochengeldes mit Antrag bis Ende 2005.
* @nicht-modelliert 10008147/p625/abs1a: Inkrafttreten von § 113 Abs 1 Z 1 und 2 für das Burgenland mit 2006.
* @nicht-modelliert 10008147/p625/abs1-4: Inkrafttretens- und Außerkrafttretensdaten der 65. Novelle, §§ 59 Abs 3, 68a, 225 nicht für Stichtage vor 2006; anhängige Verfahren von 2005.
* @nicht-modelliert 10008147/p625/abs5/satz1: Vervielfachungsfaktoren für Nachkauf durch vor 1955 Geborene; diese haben das Regelpensionsalter erreicht.
* @nicht-modelliert 10008147/p625/abs6-7: Rückzahlung des Härteausgleichsfonds 2006 und unveränderte Richtsätze für 2006.
* @nicht-modelliert 10008147/p626: Inkrafttreten 2006 und Besetzung damals anhängiger Kommissionsverfahren.
* @nicht-modelliert 10008147/p627: Inkrafttretensdaten; die neuen Witwenpensionsregeln gelten für Todesfälle ab 2006, ein Antrag für ältere Fälle lief Ende 2008 ab.
* @nicht-modelliert 10008147/p628/abs1: Inkrafttretensdaten der 66. Novelle.
* @nicht-modelliert 10008147/p628/abs4-5: Antragsstichtag 2007 für den Erstattungskodex und Ausgleich ab dem Jahr 2005.
* @nicht-modelliert 10008147/p629: Einmalzahlung 2007.
* @nicht-modelliert 10008147/p630: Richtsätze und besondere Einmalzahlung 2007.
* @nicht-modelliert 10008147/p631: Inkrafttretensdaten und Einigungsauftrag über die elektronische Abrechnung bis Ende 2007.
* @nicht-modelliert 10008147/p632/abs1-4: Inkrafttretensdaten, unbeachtliche Rechtskraft zu § 44 und Beitragsgrundlage 2006/2007 für Selbstversicherte nach § 18b.
* @nicht-modelliert 10008147/p633: Inkrafttreten mit 2008.
* @nicht-modelliert 10008147/p634/abs1-2: Inkrafttretens- und Außerkrafttretensdaten der 68. Novelle.
* @nicht-modelliert 10008147/p634/abs3-7: Überleitung einer Versicherungsart mit 2008, Richtlinien zur Rezeptgebühr 2008, Krankenversicherungsbeitrag 2008, Landesausführung und Versicherungsfälle nach 2007.
* @nicht-modelliert 10008147/p634/abs8: Kostendämpfungsauftrag 2008 mit Verordnungsfrist 31. Oktober 2008 zum Außerkrafttreten; die Frist ist abgelaufen.
* @nicht-modelliert 10008147/p634/abs8a: Hemmung der Verjährung bis Ende 2013.
* @nicht-modelliert 10008147/p634/abs9-12: Richtsätze 2008 und Pensionsanpassung 2008 bis 2010.
* @nicht-modelliert 10008147/p635: Inkrafttreten der Auftraggeberhaftung durch Verordnung (`ASVG.Auftraggeberhaftung67a`) und Anträge ab November 2008.
* @nicht-modelliert 10008147/p636: Vorgezogene Anpassung für 2009.
* @nicht-modelliert 10008147/p637: Rückwirkendes Inkrafttreten 2008 und Antragsfenster bis Ende 2008.
* @nicht-modelliert 10008147/p638: Energiekostenzuschuss 2008/2009; siehe `OFG.Einmalzahlungen`.
* @nicht-modelliert 10008147/p639: Einmalzahlung 2008.
* @nicht-modelliert 10008147/p640: Anpassungsfaktor 1,034 für 2009.
* @nicht-modelliert 10008147/p641: Höhere Schutzbeträge 2008, seither aufgewertet; die geltenden Werte rechnet `ASVG.Witwenpensionsausmass264`.
* @nicht-modelliert 10008147/p642: Rückwirkendes Inkrafttreten 2009 und altes Verfahrensrecht für Anträge bis Ende 2008.
* @nicht-modelliert 10008147/p643: Außerkrafttreten von § 447a Abs 5 2009 und Verteilung der Beihilfenüberdeckung (Trägerorganisation).
* @nicht-modelliert 10008147/p644/abs1-3: Inkrafttretensdaten der 69. Novelle und erstmalige Anwendung ab Beitragszeiträumen August 2004.
* @nicht-modelliert 10008147/p644/abs5-6: § 506a alter Fassung für vor 1955 Geborene (diese sind über dem Regelpensionsalter) und bedingtes Inkrafttreten des Sanierungskonzepts.
* @nicht-modelliert 10008147/p645/abs1-3: Inkrafttretensdaten der 70. Novelle und Veröffentlichung der Gesamtverträge bis Juli 2010.
* @nicht-modelliert 10008147/p646: Inkrafttreten mit 2010.
* @nicht-modelliert 10008147/p647/abs1-3: Inkrafttretensdaten der 71. Novelle.
* @nicht-modelliert 10008147/p647/abs4: Altersgrenze in Vertragsarztverträgen: Gesamtverträge mit Einigung bis Ende 2010, sonst 70; die heutige Altersgrenze rechnet `ASVG.Einzelvertrag343`.
* @nicht-modelliert 10008147/p648: Inkrafttreten mit 2010.
* @nicht-modelliert 10008147/p649: Einmalzahlung für Dezember 2009.
* @nicht-modelliert 10008147/p650: Inkrafttreten mit 2010.
* @nicht-modelliert 10008147/p651: Inkrafttreten mit September 2010 und Vorauszahlung 2010.
* @nicht-modelliert 10008147/p652/abs1-2: Inkrafttretensdaten der 72. Novelle.
* @nicht-modelliert 10008147/p652/abs3: Inkrafttreten von § 347 Abs 4a dritter und vierter Satz nur durch Verordnung; ob sie erlassen wurde, ist nicht geprüft.
* @nicht-modelliert 10008147/p652/abs4: Auftrag an den Minister und Frist für die elektronische Leistungsdokumentation der Gruppenpraxen bis Ende 2013.
* @nicht-modelliert 10008147/p652/abs5: Neue Bemessungsgrundlage für freie Dienstnehmer für Versicherungsfälle nach November 2010 (alle heutigen) und Evaluierungsberichte bis 2013.
* @nicht-modelliert 10008147/p652/abs7: Bestellung der Schiedskommissionsvorsitzenden bis 2011.
* @nicht-modelliert 10008147/p653/abs1-2: Inkrafttretens- und Außerkrafttretensdaten der 73. Novelle.
* § 653 Abs 3 ist nur als Weiche gerechnet (`alteBemessungsregeln653`); die Bemessung nach §§ 238 und 243 alter Fassung selbst nicht.
  Folge: Wer vor 1955 geboren ist, bekommt aus dem Modell keine Bemessungsgrundlage nach altem Recht.
* @nicht-modelliert 10008147/p653/abs5: Ausfertigungen ohne Unterschrift im Verfahren der Versicherungsträger nur bis Ende 2010.
* @nicht-modelliert 10008147/p653/abs4: § 313 alter Fassung nur bei Austritt vor der Kundmachung 2010.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 600, 617, 625, 628, 644 Abs 4, 645, 652, 653 Abs 3 ASVG | `nachkauf_erstattung`, `schulmonate_nur_fuer_tod`, `berufskrankheit_antrag_spaet`, `bestandsschutz_bei_auslandspension`

namespace AustrianLawLean.ASVG.Fortwirkend617

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 600 Abs 5: bleibt die Person in der Krankenversicherung nach dem ASVG pflichtversichert? `none`, wenn keine der beiden
    Gruppen vorliegt (dann gilt das allgemeine Recht).
    @key 10008147/p600/abs5 -/
def bleibtKrankenversichert (am31Dezember1999LitD pensionistBerufsgruppeGsvg : Bool) (stichtag : Option Datum) : Option Bool :=
  if am31Dezember1999LitD then some true
  else match stichtag with
    | some s => if pensionistBerufsgruppeGsvg && !s.lt ⟨2000, 1, 1⟩ then some true else none
    | none => none

/-- Wann die Erstattung des Vervielfachungsanteils zu leisten ist. -/
inductive Erstattung where
  /-- Von Amts wegen (Direktpension angefallen). -/
  | vonAmtsWegen
  /-- Auf Antrag, schon vor dem Pensionsanfall. -/
  | aufAntrag
  /-- Noch nicht fällig (kein Anfall, kein Antrag). -/
  | nochNicht
  deriving DecidableEq, Repr

/-- § 625 Abs 5 Satz 2: Erstattung des Vervielfachungsanteils eines Nachkaufs vor 2005 für ab 1955 Geborene; `none`, wenn die
    Regel nicht greift.
    @key 10008147/p625/abs5/satz2 -/
def nachkaufErstattung (geburtsjahr : Nat) (bezahltAm : Datum) (mitFaktor direktpensionAngefallen antrag : Bool) :
    Option Erstattung :=
  if decide (1955 ≤ geburtsjahr) && bezahltAm.lt ⟨2005, 1, 1⟩ && mitFaktor then
    some (if direktpensionAngefallen then .vonAmtsWegen else if antrag then .aufAntrag else .nochNicht)
  else none

/-- § 617 Abs 6: Für Beiträge zu Zeiträumen vor 2005 gilt § 70 Abs 1 und 2 in der Fassung vom 31. Dezember 2004 weiter.
    @key 10008147/p617/abs6 -/
def alteFassung70 (beitragszeitraum : Datum) : Bool := beitragszeitraum.lt ⟨2005, 1, 1⟩

/-- § 617 Abs 10: Versicherungsmonate für die Wartezeit: bei Leistungen aus dem Versicherungsfall des Todes zählen die nach
    2004 gelegenen Schulmonate dazu; sonst `none` (Abs 10 ordnet nichts an).
    @key 10008147/p617/abs10 -/
def wartezeitMonate (leistungAusTod : Bool) (versicherungsmonate schulmonateNach2004 : Nat) : Option Nat :=
  if leistungAusTod then some (versicherungsmonate + schulmonateNach2004) else none

/-- § 617 Abs 11: Anfallsalter in Monaten für Frauen, die das 60. Lebensjahr ab 2024 vollenden (ab Jahrgang 1964), nach der
    Tabelle des § 16 Abs 6 APG; für frühere Jahrgänge `none`.
    @key 10008147/p617/abs11/satz1 -/
def anfallsalterFrau (b : APG.Pension.Geburt) : Option Nat :=
  if 1964 ≤ b.jahr then some (APG.Pension.regelalter .weiblich b) else none

/-- § 628 Abs 2: frühester Leistungsbeginn einer erst 2006 anerkannten Berufskrankheit. `none`, wenn die Person am 1. Juli
    2006 nicht daran litt und nicht davor daran gestorben ist, oder der Versicherungsfall nicht nach 1955 eingetreten ist.
    @key 10008147/p628/abs2 -/
def berufskrankheitBeginn (krankOderTotAmStichtag : Bool) (versicherungsfall antrag : Datum) : Option Datum :=
  if !krankOderTotAmStichtag || versicherungsfall.le ⟨1955, 12, 31⟩ then none
  else if antrag.le ⟨2007, 6, 30⟩ then some ⟨2006, 7, 1⟩ else some antrag

/-- § 628 Abs 3a und 3b: bleibt eine am 31. Juli 2006 nach § 123 Abs 8 lit b berechtigte Person Angehörige? `none`, wenn sie
    an diesem Tag nicht so berechtigt war oder der Sachverhalt sich geändert hat (dann gilt das allgemeine Recht).
    @key 10008147/p628/abs3a
    @key 10008147/p628/abs3b -/
def bleibtAngehoerig (berechtigtAm31Juli2006 ueber27 unveraendert : Bool) (tag : Datum) : Option Bool :=
  if berechtigtAm31Juli2006 && unveraendert then some (ueber27 || tag.le ⟨2009, 12, 31⟩) else none

/-- § 645 Abs 4 mit § 123 Abs 10: Wer am 31. Juli 2009 Angehörige war und deren Sachverhalt sich nicht geändert hat, ist
    wegen eines Pensionsbezugs (aus dem Ausland oder von einer internationalen Organisation) nicht ausgeschlossen; eine
    Erwerbstätigkeit im Ausland oder Beschäftigung bei einer internationalen Organisation schließt weiterhin aus.
    @key 10008147/p645/abs4 -/
def auslandsausschluss645 (angehoerigAm31Juli2009 unveraendert : Bool)
    (erwerbAusland pensionAusland organisationBeschaeftigung organisationPension : Wertung) : Wertung :=
  if angehoerigAm31Juli2009 && unveraendert then
    Angehoerige123.auslandsausschluss erwerbAusland nein organisationBeschaeftigung
  else Angehoerige123.auslandsausschluss erwerbAusland pensionAusland (oder organisationBeschaeftigung organisationPension)

/-- § 652 Abs 6 Z 3: erlischt der Einzelvertrag beim Wechsel der Gruppenpraxis zur GmbH? Ja ohne anwendbaren
    Gruppenpraxis-Gesamtvertrag; sonst sagt Z 3 nichts (`none`).
    @key 10008147/p652/abs6/z3 -/
def vertragErlischt (wechselZurGmbH gesamtvertragAnwendbar : Bool) : Option Bool :=
  if wechselZurGmbH && !gesamtvertragAnwendbar then some true else none

/-! ## Sätze -/

theorem nachkauf_erstattung (j : Nat) (d : Datum) (hj : 1955 ≤ j) (hd : d.lt ⟨2005, 1, 1⟩ = true) (a : Bool) :
    nachkaufErstattung j d true true a = some .vonAmtsWegen ∧ nachkaufErstattung j d true false true = some .aufAntrag := by
  simp [nachkaufErstattung, hj, hd]

theorem nachkauf_beispiele :
    nachkaufErstattung 1955 ⟨2004, 12, 31⟩ true false false = some .nochNicht ∧
    nachkaufErstattung 1954 ⟨2004, 12, 31⟩ true true true = none ∧ nachkaufErstattung 1955 ⟨2005, 1, 1⟩ true true true = none ∧
    nachkaufErstattung 1960 ⟨2000, 1, 1⟩ false true true = none := by decide

theorem krankenversicherung_beispiele :
    bleibtKrankenversichert true false none = some true ∧ bleibtKrankenversichert false true (some ⟨2000, 1, 1⟩) = some true ∧
    bleibtKrankenversichert false true (some ⟨1999, 12, 31⟩) = none ∧ bleibtKrankenversichert false false (some ⟨2027, 1, 1⟩) = none ∧
    bleibtKrankenversichert false true none = none := by decide

theorem schulmonate_nur_fuer_tod (v s : Nat) :
    wartezeitMonate true v s = some (v + s) ∧ wartezeitMonate false v s = none := ⟨rfl, rfl⟩

theorem berufskrankheit_antrag_spaet (v a : Datum) (hv : v.le ⟨1955, 12, 31⟩ = false) (ha : a.le ⟨2007, 6, 30⟩ = false) :
    berufskrankheitBeginn true v a = some a := by
  simp [berufskrankheitBeginn, hv, ha]

theorem berufskrankheit_beispiele :
    berufskrankheitBeginn true ⟨1956, 1, 1⟩ ⟨2007, 6, 30⟩ = some ⟨2006, 7, 1⟩ ∧
    berufskrankheitBeginn true ⟨1956, 1, 1⟩ ⟨2007, 7, 1⟩ = some ⟨2007, 7, 1⟩ ∧
    berufskrankheitBeginn true ⟨1955, 12, 31⟩ ⟨2027, 1, 4⟩ = none ∧
    berufskrankheitBeginn false ⟨1960, 1, 1⟩ ⟨2027, 1, 4⟩ = none := by decide

theorem angehoerige_beispiele :
    bleibtAngehoerig true true true ⟨2027, 1, 1⟩ = some true ∧
    bleibtAngehoerig true false true ⟨2009, 12, 31⟩ = some true ∧
    bleibtAngehoerig true false true ⟨2010, 1, 1⟩ = some false ∧
    bleibtAngehoerig false true true ⟨2009, 1, 1⟩ = none ∧
    bleibtAngehoerig true true false ⟨2009, 1, 1⟩ = none := by decide

/-- Ein Pensionsbezug (Ausland oder internationale Organisation) schließt die am 31. Juli 2009 mitversicherte Person nicht aus. -/
theorem bestandsschutz_bei_auslandspension :
    auslandsausschluss645 true true nein ja nein nein = nein ∧ auslandsausschluss645 true true nein nein nein ja = nein ∧
    auslandsausschluss645 true false nein ja nein nein = ja ∧ auslandsausschluss645 false true nein ja nein nein = ja ∧
    auslandsausschluss645 false true nein nein nein ja = ja ∧ auslandsausschluss645 false true nein nein ja nein = ja ∧
    auslandsausschluss645 true true ja nein nein nein = ja ∧ auslandsausschluss645 true true nein nein ja nein = ja ∧
    auslandsausschluss645 false true nein nein nein nein = nein := by decide

theorem fortwirkend_weitere_beispiele :
    alteFassung70 ⟨2004, 12, 31⟩ = true ∧ alteFassung70 ⟨2005, 1, 1⟩ = false ∧
    anfallsalterFrau ⟨1963, 12⟩ = none ∧ anfallsalterFrau ⟨1964, 1⟩ = some 726 ∧ anfallsalterFrau ⟨1968, 7⟩ = some 780 ∧
    vertragErlischt true false = some true ∧ vertragErlischt true true = none ∧ vertragErlischt false false = none := by decide

/-! ## § 644 Abs 4 und § 653 Abs 3 -/

/-- § 644 Abs 4: Wer erst auf Grund des § 502 Abs 6 i.d.F. BGBl. I Nr. 83/2009 Beiträge nachentrichten kann (`erstDurchAbs6`), kann auch für
    die Zeit nach dem 31. März 1959 insgesamt höchstens 180 Versicherungsmonate nachentrichten. `monate` sind die Monate, für die sonst
    nachentrichtet werden könnte. `none`: Der Absatz gilt nicht (§ 502 Abs 4 selbst: längstens bis 31. März 1959).
    @key 10008147/p644/abs4 -/
def nachentrichtbareMonate644 (erstDurchAbs6 : Bool) (monate : Nat) : Option Nat :=
  if erstDurchAbs6 then some (min monate 180) else none

/-- § 653 Abs 3: Sind §§ 238 Abs 3 Z 4 und 243 Abs 1 Z 1 und Abs 2 in der Fassung vom 31. Dezember 2004 weiter anzuwenden? Ja, wenn die
    Person vor dem 1. Jänner 1955 geboren ist.
    @key 10008147/p653/abs3 -/
def alteBemessungsregeln653 (geboren : Datum) : Bool := geboren.lt ⟨1955, 1, 1⟩

example : nachentrichtbareMonate644 true 179 = some 179 ∧ nachentrichtbareMonate644 true 181 = some 180 ∧
    nachentrichtbareMonate644 true 180 = some 180 ∧ nachentrichtbareMonate644 false 200 = none ∧
    alteBemessungsregeln653 ⟨1954, 12, 31⟩ = true ∧ alteBemessungsregeln653 ⟨1955, 1, 1⟩ = false := by decide

end AustrianLawLean.ASVG.Fortwirkend617
