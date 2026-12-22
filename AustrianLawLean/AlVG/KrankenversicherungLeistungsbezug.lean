import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kranken- und Unfallversicherung der Leistungsbezieher, Krankengeld und Wochengeld (Art. 2 §§ 40 bis 43a AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 40 (`NOR40210705`), Art. 2 § 40a (`NOR40149271`), Art. 2 § 41 (`NOR40240907`), Art. 2 § 42 (`NOR40269863`), Art. 2 § 43 (`NOR40198284`), Art. 2 § 43a (`NOR40210707`).

§ 40 AlVG versichert die Bezieher bestimmter Leistungen bei der Österreichischen Gesundheitskasse (Sonderfall Bildungsteilzeitgeld, Nachwirkung von sechs Wochen). § 40a stellt Teilnehmer an Maßnahmen und Bezieher einiger Leistungen den Teilnehmern von Ausbildungslehrgängen in der Unfallversicherung gleich. § 41 regelt Krankengeld (Höhe der zuletzt bezogenen Leistung), Wochengeld (um 80 vH erhöht, mit Vergleichsrechnung bei Notstandshilfe), die ersten drei Krankheitstage, die direkte Kostentragung bei Versehen des Arbeitsmarktservice und zwei COVID-19-Einmalzahlungen. § 42 regelt den Krankenversicherungsbeitrag (7,55 vH, 2005 bis 2007 7,5 vH, ab 2008 7,65 vH) und die Abgeltung des Krankengeldes ab dem vierten Tag. § 43 verweist auf das ASVG, § 43a regelt die Abgeltung für die Schutzfrist. Beträge, die anderswo bestimmt werden (Beitragsgrundlagen nach dem ASVG, Existenzminimum), sind Eingaben. Die Leistungen selbst (§ 6 Abs 1) sind in diesem Modul als eigene Aufzählung geführt.

Zitate:
* **Art. 2 § 40 AlVG:**
  * § 40 Abs 1 Satz 1: „Die Bezieher von Leistungen nach § 6 Abs. 1 Z 1 bis 5 sowie 7 bis 9 sind während des Leistungsbezuges bei der Österreichischen Gesundheitskasse krankenversichert.“
  * § 40 Abs 1 Satz 2: „Für diese Versicherung gelten die Vorschriften des Allgemeinen Sozialversicherungsgesetzes über die gesetzliche Krankenversicherung für Pflichtversicherte, soweit sich nicht aus den folgenden Bestimmungen Abweichendes ergibt.“
  * § 40 Abs 2 Satz 1: „Abweichend von Abs. 1 sind Personen, die Bildungsteilzeitgeld beziehen, bei jenem Krankenversicherungsträger versichert, bei dem sie auf Grund ihres Arbeitsverhältnisses versichert sind, oder haben, wenn sie von der Krankenversicherung ausgenommen sind, Anspruch auf Leistungen jener betrieblichen Gesundheitseinrichtung, der sie auf Grund ihres Arbeitsverhältnisses zugehörig sind.“
  * § 40 Abs 2 Satz 2: „An die Stelle der Beiträge zur Krankenversicherung treten entsprechende Beitragsleistungen an jene Rechtsträger, die die Leistungen der betrieblichen Gesundheitseinrichtung tragen.“
  * § 40 Abs 3: „Die Bezieher von Leistungen gemäß § 6 Abs. 1 Z 1 bis 3 sowie 7 bis 9 sind überdies während der Zeit zwischen dem Ende der Anspruchsberechtigung auf die Leistungen der Krankenversicherung und dem Beginn (Wiederbeginn) des Anspruches auf eine Leistung gemäß § 6 Abs. 1 Z 1 bis 3 sowie 7 bis 9 bei fehlender Schutzfrist nach § 122 Abs. 2 Z 2 ASVG für längstens sechs Wochen in gleicher Weise wie während der Schutzfrist des § 122 Abs. 2 ASVG krankenversichert.“
* **Art. 2 § 40a AlVG:**
  * § 40a Satz 1: „Während der Teilnahme an einer Maßnahme der Nach- und Umschulung sowie zur Wiedereingliederung in den Arbeitsmarkt im Auftrag des Arbeitsmarktservice und während einer Bezugsdauer gemäß § 18 Abs. 5 infolge Teilnahme an einer vom Arbeitsmarktservice anerkannten Maßnahme sowie während der Teilnahme an einer beruflichen Maßnahme der Rehabilitation gelten Personen, die Arbeitslosengeld, Notstandshilfe oder Umschulungsgeld beziehen, als Teilnehmer von Ausbildungslehrgängen im Sinne des § 8 Abs. 1 Z 3 lit. c ASVG.“
  * § 40a Satz 2: „Dies gilt ebenso für Personen, die Weiterbildungsgeld oder Bildungsteilzeitgeld beziehen.“
  * § 40a Satz 3: „Abweichend von § 74 Abs. 2 ASVG gilt als Beitragsgrundlage die jeweils bezogene Leistung nach diesem Bundesgesetz.“
  * § 40a Satz 4: „Abweichend von § 74 Abs. 3 Z 2 ASVG werden die Beiträge aus Mitteln der Arbeitslosenversicherung bestritten.“
  * § 40a Satz 5: „Dem Dienstgeber obliegende Meldungen hat jeweils die regionale Geschäftsstelle zu erstatten.“
* **Art. 2 § 41 AlVG:**
  * § 41 Abs 1 Satz 1: „Das Krankengeld gebührt in der Höhe der zuletzt bezogenen Leistung (gemäß § 6 Abs. 1 Z 1, 2, 3 soweit eine Leistung gemäß § 23 Abs. 1 Z 2 beantragt wurde, 4, 5, 7, 8 und 9) nach diesem Bundesgesetz, ohne Berücksichtigung eines allfälligen Zusatzbetrages gemäß § 20 Abs. 6.“
  * § 41 Abs 1 Satz 2: „Als Wochengeld gebührt ein Betrag in der Höhe des um 80 vH erhöhten Leistungsbezuges nach diesem Bundesgesetz, bei Beziehern von Weiterbildungsgeld oder Bildungsteilzeitgeld jedoch in der Höhe, die sich gemäß § 162 Abs. 3 und 4 ASVG aus dem Arbeitsverdienst ergibt, der dem Bezug von Weiterbildungsgeld oder Bildungsteilzeitgeld vorangeht.“
  * § 41 Abs 1 Satz 3: „Wenn es für die Bezieherinnen einer Notstandshilfe günstiger ist, ist das Wochengeld mit der Maßgabe nach § 162 Abs. 3 ASVG zu berechnen, dass für Zeiten des Bezuges von Kinderbetreuungsgeld das bezogene Kinderbetreuungsgeld, höchstens jedoch der nach § 162 Abs. 3a Z 2 ASVG maßgebliche Betrag, und für Zeiten des Bezuges einer Leistung nach diesem Bundesgesetz die jeweils bezogene Leistung, ohne Berücksichtigung eines allfälligen Zusatzbetrages gemäß § 20 Abs. 6, als Arbeitsverdienst heranzuziehen ist.“
  * § 41 Abs 1 Satz 4: „Die §§ 126 Abs. 1 und 139 Abs. 3 des Allgemeinen Sozialversicherungsgesetzes gelten sinngemäß.“
  * § 41 Abs 2: „Wenn Ansprüche auf Leistungen der Krankenversicherung davon abhängen, ob der Leistungsbezieher seinen Angehörigen aus seinem Entgelt Unterhalt geleistet hat, gelten die Leistungen nach diesem Bundesgesetz als Entgelt.“
  * § 41 Abs 3: „Leistungsbeziehern, die während des Bezuges von Leistungen nach diesem Bundesgesetz erkranken oder sich in Anstaltspflege befinden, gebührt in den ersten drei Tagen der Erkrankung oder Anstaltspflege die bisher bezogene Leistung.“
  * § 41 Abs 4 Satz 1: „Leistungen der Krankenversicherung werden auf Antrag der Arbeitslosen, der Krankenversicherungsträger oder der Spitalserhalter nach Entscheidung der zuständigen Landesgeschäftsstelle direkt getragen und ein entsprechender Kostenersatz geleistet, wenn“
  * § 41 Abs 4 Z 1: „Arbeitslosen auf Grund eines Versehens des Arbeitsmarktservice unberechtigt ein Leistungsbezug oder ein Versicherungsschutz nach diesem Bundesgesetz zuerkannt und später widerrufen wurde,“
  * § 41 Abs 4 Z 2: „Leistungen der Krankenversicherung in Anspruch genommen wurden,“
  * § 41 Abs 4 Z 3: „kein Krankenversicherungsschutz auf Grund sonstiger gesetzlicher Bestimmungen besteht und“
  * § 41 Abs 4 Z 4: „ein Krankenversicherungsträger, ein Spital oder ein Spitalserhalter den Ersatz der Kosten begehrt.“
  * § 41 Abs 5 Satz 1: „Personen, die in den Monaten September bis November 2020 im Anschluss an Arbeitslosengeld oder Notstandshilfe Krankengeld gemäß § 41 in einem in Z 1 bis 3 festgelegten Ausmaß bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise für Jänner 2021 eine Einmalzahlung in der in den Z 1 bis 3 festgelegten Höhe,“
  * § 41 Abs 5 Z 1: „bei Vorliegen von mindestens 47 Bezugstagen in Höhe von 150 Euro,“
  * § 41 Abs 5 Z 2: „bei Vorliegen von mindestens 62 Bezugstagen in Höhe von 300 Euro,“
  * § 41 Abs 5 Z 3: „bei Vorliegen von mindestens 77 Bezugstagen in Höhe von 450 Euro.“
  * § 41 Abs 5 Schlussteil Satz 1: „§ 66 Abs. 1 zweiter bis vierter Satz gelten sinngemäß auch für diese Einmalzahlung.“
  * § 41 Abs 5 Schlussteil Satz 2: „Der Bund hat abweichend von § 42 Abs. 2 dem Krankenversicherungsträger die ausgewiesenen tatsächlichen Kosten für die Einmalzahlung aus dem COVID-19 Krisenbewältigungsfonds, eingerichtet mit Bundesgesetzblatt BGBl. I Nr. 12/2020, zu ersetzen.“
  * § 41 Abs 6 Satz 1: „Personen, die in den Monaten November bis Dezember 2021 im Anschluss an Arbeitslosengeld oder Notstandshilfe Krankengeld gemäß § 41 für mindestens 32 Tage bezogen haben, erhalten zur Abdeckung des Sonderbedarfs aufgrund der COVID-19-Krise eine Einmalzahlung in Höhe von 150 Euro.“
  * § 41 Abs 6 Satz 2: „§ 66 Abs. 1 zweiter bis vierter Satz gelten sinngemäß auch für diese Einmalzahlung.“
  * § 41 Abs 6 Satz 3: „Der Bund hat abweichend von § 42 Abs. 2 dem Krankenversicherungsträger die ausgewiesenen tatsächlichen Kosten für die Einmalzahlung aus dem COVID-19 Krisenbewältigungsfonds, eingerichtet mit Bundesgesetz BGBl. I Nr. 12/2020, zu ersetzen.“
* **Art. 2 § 42 AlVG:**
  * § 42 Abs 1: „Die Aufwendungen der Träger der Krankenversicherung für an Leistungsbezieher nach diesem Bundesgesetz zu erbringende Leistungen sind durch einen Krankenversicherungsbeitrag in der Höhe von 7,55 vH der bezogenen Leistung, ohne Berücksichtigung eines allfälligen Zusatzbetrages gemäß § 20 Abs. 6, abzugelten.“
  * § 42 Abs 2 Satz 1: „Überdies sind die Aufwendungen der Träger der Krankenversicherung für an Leistungsbezieher nach diesem Bundesgesetz zu erbringende Leistungen für Krankengeld ab dem vierten Tag der Erkrankung pro Krankenstandsfall abzugelten.“
  * § 42 Abs 2 Satz 2: „Die Abgeltung hat monatlich gemeinsam mit dem Krankenversicherungsbeitrag auf der Grundlage der Anzahl der entsprechenden Tage der Erkrankung und der durchschnittlichen Höhe der Leistungen des zweitvorangegangenen Jahres in der Höhe eines Zwölftels der entsprechenden Jahresaufwendungen zu erfolgen.“
  * § 42 Abs 2 Satz 3: „Nach Vorliegen der Anzahl der entsprechenden Tage der Erkrankung und der durchschnittlichen Höhe der Leistungen des jeweiligen Vorjahres ist der Differenzbetrag zwischen geleisteter und auf Grund der Jahresdaten ermittelter Höhe der Abgeltung im zweiten Quartal des laufenden Jahres auszugleichen.“
  * § 42 Abs 3: „Die Beiträge zur Krankenversicherung werden aus den Mitteln der Arbeitslosenversicherung bestritten.“
  * § 42 Abs 4 Satz 1: „Meldungen, die nach den Vorschriften der gesetzlichen Krankenversicherung dem Dienstgeber obliegen, hat die regionale Geschäftsstelle zu erstatten.“
  * § 42 Abs 4 Satz 2: „Die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit und Konsumentenschutz kann durch Verordnung Bestimmungen über die Vereinfachung des Meldewesens und über die Art der Entrichtung der Beiträge erlassen.“
  * § 42 Abs 5 Satz 1: „Abweichend von Abs. 1 beträgt der Beitrag zur Krankenversicherung in den Jahren 2005 bis 2007 7,5 vH und ab dem Jahr 2008 7,65 vH der bezogenen Leistung.“
  * § 42 Abs 5 Satz 2: „(Anm.: Abs. 6 aufgehoben durch Z 7, BGBl. I Nr. 157/2017)“
* **Art. 2 § 43 AlVG:**
  * § 43: „Die Bestimmungen über die Krankenversicherung beim Ausscheiden aus einer durch eine Beschäftigung begründeten Pflichtversicherung und anschließender Erwerbslosigkeit sind auf Leistungsbezieher, die aus dem Bezug von Leistungen nach diesem Bundesgesetz ausscheiden, anzuwenden.“
* **Art. 2 § 43a AlVG:**
  * § 43a Abs 1 Satz 1: „Zur Abgeltung des Aufwandes der Träger der Krankenversicherung auf Grund des § 122 Abs. 2 Z 2 lit. b des Allgemeinen Sozialversicherungsgesetzes und des § 40 Abs. 3 ist aus Mitteln der Arbeitslosenversicherung für jeweils ein Kalenderjahr bis spätestens Ende Feber des darauffolgenden Jahres an den jeweils zuständigen Träger der Krankenversicherung ein Betrag zu entrichten, der vom Bundesministerium für Arbeit, Soziales, Gesundheit und Konsumentenschutz unter Heranziehung folgender Kriterien zu berechnen ist:“
  * § 43a Abs 1 Z 1: „Zahl der Tage gemäß § 122 Abs. 2 Z 2 lit. b ASVG auf der Grundlage der Bescheide nach §§ 10, 11 und 25 Abs. 2 und der Tage gemäß § 40 Abs. 3,“
  * § 43a Abs 1 Z 2: „tägliche Beitragsgrundlage gemäß § 44 Abs. 6 lit. c des Allgemeinen Sozialversicherungsgesetzes und“
  * § 43a Abs 1 Z 3: „davon der Beitrag gemäß § 51 Abs. 1 Z 1 lit. f des Allgemeinen Sozialversicherungsgesetzes.“
  * § 43a Abs 2: „Abs. 1 gilt sinngemäß zur Abgeltung des Aufwandes der Träger der Krankenversicherung auf Grund des § 122 Abs. 2 Z 3 des Allgemeinen Sozialversicherungsgesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §40“, „AlVG §40a“, „AlVG §41“, „AlVG §42“, „AlVG §43“ und „AlVG §43a“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 41 (6 Treffer), die übrigen Paragraphen 0 Treffer, das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.
* **RS0050754** (`ECLI:AT:OGH0002:1988:RS0050754`, 10ObS102/88; 10ObS115/92; 10ObS11/20w; 10ObS77/20a; 10ObS106/20s; 2020-09-01), zu § 41 Abs 1 Satz 1: »Die Sonderbestimmung des § 41 Abs 1 Satz 1 ALVG schließt die Anwendung der die Bemessungsgrundlage für die Barleistungen aus dem Versicherungsfall der Arbeitsunfähigkeit infolge Krankheit betreffenden Bestimmungen des § 125 ASVG und die die Höhe des Krankengeldes betreffenden Bestimmungen des § 141 ASVG aus.« Das Modell bemisst das Krankengeld nur nach der zuletzt bezogenen Leistung (`KrankenversicherungLeistungsbezug.krankengeld`), nicht nach dem ASVG.
* **RS0050753** (`ECLI:AT:OGH0002:1992:RS0050753`, 10ObS115/92; 10ObS179/10m; 2011-02-01), zu § 41 Abs 1: »Eine Absicht des Gesetzgebers, die Höhe des Wochengeldes anders als die des Krankengeldes nicht vom letzten Leistungsbezug nach ALVG ausgehend zu bemessen, lässt sich den Gesetzesmaterialien nicht entnehmen.« Der Rechtssatz stützt, dass auch das Wochengeld vom letzten Leistungsbezug ausgeht (`KrankenversicherungLeistungsbezug.wochengeld`).
* **RS0126533** (`ECLI:AT:OGH0002:2011:RS0126533`, 10ObS179/10m; 2011-02-01), zu § 41 Abs 1: »Fällt der Beginn der Mutterschutzfrist auf einen Zeitpunkt, zu dem die Versicherte nach vorangegangenem Arbeitslosengeldbezug nur mehr Notstandshilfe bezieht, ist das Wochengeld im Rahmen einer Vergleichsrechnung nach § 41 AlVG iVm § 162 Abs 3 ASVG (Durchschnitt der letzten 13 Wochen) durch die Gegenüberstellung der um 80 % erhöhten Notstandshilfe und des einfachen - nicht ebenfalls um 80 % erhöhten - Arbeitslosengelds zu ermitteln.« Das Modell führt die Vergleichsrechnung als Höchstwert aus der um 80 vH erhöhten Notstandshilfe und dem ASVG-Vergleichsbetrag (`KrankenversicherungLeistungsbezug.wochengeldNotstandshilfe`); der Vergleichsbetrag ist Eingabe und nach dem Rechtssatz aus dem einfachen, nicht erhöhten Arbeitslosengeld gebildet.
* **RS0126328** (`ECLI:AT:OGH0002:2010:RS0126328`, 10ObS29/10b; 2010-10-19), zu § 41: »Gelangt die besondere Bemessungsregelung für den Wochengeldanspruch der Bezieherinnen von Weiterbildungsgeld mangels Vorliegens eines konkreten Arbeitsverdienstes, welcher dem Bezug von Weiterbildungsgeld unmittelbar vorangeht, nicht zur Anwendung, ist es sachgerecht, bei der Bemessung des Wochengeldanspruchs auf die allgemeine Bemessungsregelung für Wochengeldansprüche im Anwendungsbereich des AlVG zurückzugreifen.« Das Modell folgt dem: Fehlt der Arbeitsverdienst, gilt die allgemeine Regel (um 80 vH erhöhter Leistungsbezug).
* **RS0111043** (`ECLI:AT:OGH0002:1998:RS0111043`, 10ObS179/98s; 9ObA96/16g; 2016-08-18), zu § 41: »Aus § 28 Abs 4 GehKG ergibt sich, dass eine Ergänzung auf die vollen Bezüge erst in Betracht kommt, wenn die laufenden Leistungen des Krankenversicherungsträgers die Höhe der vollen Nettobezüge nicht erreichen.« Der Rechtssatz betrifft die Ergänzung durch die Gehaltskasse nach dem GehKG; nicht modelliert (gelesen).
* **RS0129250** (`ECLI:AT:OGH0002:2013:RS0129250`, 10ObS118/13w; 2013-11-19), zu § 41: »Ein Wochengeldbezug auf Basis zuletzt bezogener Notstandshilfe, bei der ein Partnerbezug berücksichtigt wurde, fällt nicht in den Regelungsbereich des Art 4 RL 79/7/EWG.« Unionsrechtliche Einordnung der Gleichbehandlung; nicht modelliert (gelesen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 40 Abs 2 Satz 1: Nach dem Text sind Bezieher von Bildungsteilzeitgeld entweder beim Träger ihres Arbeitsverhältnisses versichert oder haben, wenn sie von der Krankenversicherung ausgenommen sind, Anspruch auf Leistungen der betrieblichen Gesundheitseinrichtung; eine dritte Lage nennt er nicht. Das Modell kennt deshalb nur diese beiden (`KrankenversicherungLeistungsbezug.traeger_beispiele`).
* § 40 Abs 3: Die Nachwirkung bezieht sich auf die Leistungen nach § 6 Abs 1 Z 1 bis 3 und 7 bis 9, nicht auf Z 4 und 5. Das Modell gibt für Z 4 und 5 „nicht erfasst“ (`none`), nicht null Tage (`KrankenversicherungLeistungsbezug.nachwirkung_beispiele`). „Längstens sechs Wochen“ zählt es als 42 Tage ohne Verschiebung (Höchstdauer, kein § 33 Abs 2 AVG).
* § 40a Satz 2: „Dies gilt ebenso“ lässt offen, ob für Bezieher von Weiterbildungsgeld oder Bildungsteilzeitgeld ebenfalls die Teilnahme an einer der Maßnahmen des Satzes 1 verlangt ist. Das Modell gibt mit Teilnahme `ja`, ohne `offen` (`KrankenversicherungLeistungsbezug.ausbildung_beispiele`).
* § 41 Abs 1 Satz 2 sagt, anders als Satz 1 und Satz 3, nichts über den Zusatzbetrag nach § 20 Abs 6; das Modell nimmt den Leistungsbezug als gegebene Eingabe.
* § 41 Abs 1 Satz 2: Eine Rundung der um 80 vH erhöhten Leistung nennt der Text nicht; das Modell rechnet in Hundertstel Cent (`KrankenversicherungLeistungsbezug.wochengeld_beispiele`).
* § 41 Abs 3: Der Text sagt nicht, wer die Leistung in den ersten drei Tagen zahlt, sondern nur, dass die bisher bezogene Leistung gebührt; § 42 Abs 2 Satz 1 spricht vom Krankengeld „ab dem vierten Tag“. Das Modell unterscheidet die Tage 1 bis 3 und ab 4 (`KrankenversicherungLeistungsbezug.anspruch_am_tag_beispiele`).
* § 41 Abs 5 und 6: Ob der Krankengeldbezug „im Anschluss an Arbeitslosengeld oder Notstandshilfe“ liegt, ist Eingabe; die „Monate“ sind gerechnet: Das Modell zählt nur die Bezugstage im Fenster (September bis November 2020, November bis Dezember 2021). Die Gegenlesart zählte alle Bezugstage, wenn der Bezug im Fenster liegt. Unter 47 (Abs 5) bzw. 32 Tagen (Abs 6) gibt es keine Einmalzahlung nach diesen Absätzen (`KrankenversicherungLeistungsbezug.einmalzahlung_beispiele`).
* § 41 Abs 1 Satz 3: Das Modell rechnet den Arbeitsverdienst nach dem Text (Kinderbetreuungsgeld bis zum Höchstbetrag nach § 162 Abs 3a Z 2 ASVG, bei Leistungen nach diesem Bundesgesetz ohne Zusatzbetrag); wie das ASVG daraus das Wochengeld rechnet (§ 162 Abs 3 ASVG), steht nicht in diesem Text, das Modell setzt den Arbeitsverdienst als Tagesbetrag mal 100 an (Hundertstel Cent, Annahme) und nimmt „günstiger“ als den höheren Betrag (`KrankenversicherungLeistungsbezug.wochengeld_nh_beispiele`).
* § 42 Abs 2 Satz 2: Eine Rundung des Zwölftels nennt der Text nicht; das Modell rundet ab. Der Ausgleich nach Satz 3 gleicht den Rest aus (`KrankenversicherungLeistungsbezug.ausgleich_schliesst`).
* § 43a Abs 1: Die Zahlung „bis spätestens Ende Feber des darauffolgenden Jahres“ ist ein Zahlungstermin zwischen Rechtsträgern, keine Frist im Verfahren; ein freier Tag verschiebt ihn nicht (kein § 33 Abs 2 AVG).

## Befunde

* **Krankenversicherung nach § 40 Abs 1 mit Sonderfall Bildungsteilzeitgeld und Nachwirkung von höchstens sechs Wochen (`KrankenversicherungLeistungsbezug.traeger_beispiele`, `KrankenversicherungLeistungsbezug.nachwirkung_beispiele`).**
* **Gleichstellung als Teilnehmer von Ausbildungslehrgängen: Teilnahme ja, sonst offen, nie nein (`KrankenversicherungLeistungsbezug.ausbildung_beispiele`).**
* **Krankengeld und Wochengeld mit Vergleichsrechnung und Rückgriff bei fehlendem Arbeitsverdienst (`KrankenversicherungLeistungsbezug.krankengeld_beispiele`, `KrankenversicherungLeistungsbezug.wochengeld_beispiele`, `KrankenversicherungLeistungsbezug.wochengeld_nh_beispiele`).**
* **Die ersten drei Krankheitstage und der Beginn der Abgeltung ab dem vierten Tag (`KrankenversicherungLeistungsbezug.anspruch_am_tag_beispiele`, `KrankenversicherungLeistungsbezug.abgeltungstage_beispiele`).**
* **COVID-19-Einmalzahlungen in den Staffeln 47, 62, 77 und 32 Tage (`KrankenversicherungLeistungsbezug.einmalzahlung_beispiele`).**
* **Beitragssatz 7,5 vH 2005 bis 2007, 7,65 vH ab 2008; vor 2005 rechnet das Modell mit den 7,55 vH des heutigen Abs 1, ohne Aussage über das damalige Recht (`KrankenversicherungLeistungsbezug.beitragssatz_grenzfaelle`).**
* **Abgeltung des Krankengeldes mit Zwölftel und Ausgleich im zweiten Quartal (`KrankenversicherungLeistungsbezug.ausgleich_schliesst`, `KrankenversicherungLeistungsbezug.quartal_grenzfaelle`).**
* **Fälligkeit der Abgeltung der Schutzfrist: Ende Februar des Folgejahres, im Schaltjahr der 29. (`KrankenversicherungLeistungsbezug.faelligkeit_beispiele`).**

**Annahmen:** (1) Beträge sind Cent; Tagessätze in Cent, Beiträge und Abgeltungen in Zehntausendstel Cent, Wochengeld in Hundertstel Cent (ohne Rundung). (2) Die Beträge nach dem ASVG (Vergleichsbetrag, Beitragsgrundlage nach § 44 Abs 6 lit c ASVG, Beitragssatz nach § 51 Abs 1 Z 1 lit f ASVG) sind Eingaben. (3) Die Leistungen des § 6 Abs 1 sind in diesem Modul als Aufzählung `KrankenversicherungLeistungsbezug.Leistung` geführt; ob eine Person Bezieher ist, ist feststehende Eingabe. (4) Die Zeiträume der Abs 5 und 6 des § 41 sind Eingabe.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung: 186 Mutanten, 168 gültig, 168 getötet, 0 überlebt, 18 ungültig (Fehler in einer Definition). Die Ränder der Fenster der Einmalzahlungen (September bis November 2020, November bis Dezember 2021) sind in `einmalzahlung_beispiele` mit Schwellenfällen gebunden. Sätze ohne brechenden Mutanten: `beitragsgrundlage_ist_leistung`; Definitionen ohne gültigen Mutanten: `beitragsgrundlageUnfall` (reicht den Betrag nur weiter); von Hand mutiert (Betrag plus 1): getötet. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art2p40/abs1/satz2: Anwendung der Vorschriften des ASVG über die gesetzliche Krankenversicherung für Pflichtversicherte: Verweis auf ein anderes Gesetz.
* @nicht-modelliert art2p40a/t1/satz4: Die Beiträge werden aus Mitteln der Arbeitslosenversicherung bestritten: Kostentragung ohne Rechenregel.
* @nicht-modelliert art2p40a/t1/satz5: Die dem Dienstgeber obliegenden Meldungen erstattet die regionale Geschäftsstelle: Zuständigkeit ohne Rechenfolge.
* @nicht-modelliert art2p41/abs1/satz4: Die §§ 126 Abs 1 und 139 Abs 3 ASVG gelten sinngemäß: Verweis auf ein anderes Gesetz.
* @nicht-modelliert art2p41/abs5/s1/satz1: § 66 Abs 1 zweiter bis vierter Satz gelten sinngemäß für die Einmalzahlung: Verweis auf eine Bestimmung außerhalb dieses Pakets.
* @nicht-modelliert art2p41/abs5/s1/satz2: Der Bund ersetzt dem Krankenversicherungsträger die Kosten aus dem COVID-19 Krisenbewältigungsfonds: Kostentragung ohne Rechenregel.
* @nicht-modelliert art2p41/abs6/satz2: § 66 Abs 1 zweiter bis vierter Satz gelten sinngemäß für die Einmalzahlung: Verweis auf eine Bestimmung außerhalb dieses Pakets.
* @nicht-modelliert art2p41/abs6/satz3: Der Bund ersetzt dem Krankenversicherungsträger die Kosten aus dem COVID-19 Krisenbewältigungsfonds: Kostentragung ohne Rechenregel.
* @nicht-modelliert art2p42/abs3: Die Beiträge zur Krankenversicherung werden aus den Mitteln der Arbeitslosenversicherung bestritten: Kostentragung ohne Rechenregel.
* @nicht-modelliert art2p42/abs4/satz1: Die regionale Geschäftsstelle erstattet die dem Dienstgeber obliegenden Meldungen: Zuständigkeit ohne Rechenfolge.
* @nicht-modelliert art2p42/abs4/satz2: Verordnungsermächtigung zur Vereinfachung des Meldewesens und zur Art der Entrichtung der Beiträge: keine Rechtsregel für Einzelfälle.
* @nicht-modelliert art2p42/abs5/satz2: Anmerkung des RIS zur Aufhebung eines Absatzes: keine Rechtsregel.
* @nicht-modelliert art2p43/t1: Anwendung der ASVG-Bestimmungen über die Krankenversicherung beim Ausscheiden aus einer Pflichtversicherung und anschließender Erwerbslosigkeit auf Leistungsbezieher: Verweis, dessen Inhalt im ASVG steht.
* @nicht-modelliert art2p43a/abs2: Sinngemäße Anwendung des Abs 1 auf § 122 Abs 2 Z 3 ASVG: Verweis, dessen Inhalt im ASVG steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 40a, 41, 42, 43, 43a AlVG | `beitragsgrundlage_ist_leistung`, `ausgleich_schliesst`, `krankengeld_beispiele`

namespace AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Geldleistungen aus der Arbeitslosenversicherung nach § 6 Abs 1 Z 1 bis 10. -/
inductive Leistung where
  /-- Z 1. -/
  | arbeitslosengeld
  /-- Z 2. -/
  | notstandshilfe
  /-- Z 3: Bevorschussung von Leistungen aus der Pensionsversicherung. -/
  | pensionsvorschuss
  /-- Z 4. -/
  | weiterbildungsgeld
  /-- Z 5. -/
  | bildungsteilzeitgeld
  /-- Z 6. -/
  | altersteilzeitgeld
  /-- Z 6a: Teilpension, erweiterte Altersteilzeit. -/
  | teilpension
  /-- Z 7. -/
  | uebergangsgeldAltersteilzeit
  /-- Z 8. -/
  | uebergangsgeld
  /-- Z 9. -/
  | umschulungsgeld
  /-- Z 10. -/
  | einmalzahlung
  deriving DecidableEq, Repr

/-! ## § 40: Krankenversicherung -/

/-- § 40 Abs 1 Satz 1: Die Bezieher der Leistungen nach § 6 Abs 1 Z 1 bis 5 sowie 7 bis 9 sind krankenversichert.
    @key art2p40/abs1/satz1 -/
def krankenversichertNach40 : Leistung → Bool
  | .arbeitslosengeld | .notstandshilfe | .pensionsvorschuss | .weiterbildungsgeld | .bildungsteilzeitgeld => true
  | .uebergangsgeldAltersteilzeit | .uebergangsgeld | .umschulungsgeld => true
  | .altersteilzeitgeld | .teilpension | .einmalzahlung => false

/-- Die Lage eines Beziehers von Bildungsteilzeitgeld im Arbeitsverhältnis (Abs 2 Satz 1). -/
inductive KvStellung where
  /-- Er ist auf Grund des Arbeitsverhältnisses krankenversichert. -/
  | versichert
  /-- Er ist von der Krankenversicherung ausgenommen. -/
  | ausgenommen
  deriving DecidableEq, Repr

/-- Der Versicherungsträger. -/
inductive Versicherungstraeger where
  /-- Abs 1: die Österreichische Gesundheitskasse. -/
  | oegk
  /-- Abs 2 Satz 1: der Krankenversicherungsträger, bei dem die Person auf Grund ihres Arbeitsverhältnisses versichert ist. -/
  | traegerDesArbeitsverhaeltnisses
  /-- Abs 2 Satz 1: die betriebliche Gesundheitseinrichtung, der die Person auf Grund ihres Arbeitsverhältnisses zugehört. -/
  | betrieblicheGesundheitseinrichtung
  /-- Die Leistung ist in Abs 1 nicht genannt: § 40 trifft keine Aussage. -/
  | nichtVon40Erfasst
  deriving DecidableEq, Repr

/-- Abs 1 und Abs 2 Satz 1: Bezieher der genannten Leistungen sind bei der Österreichischen Gesundheitskasse versichert; abweichend davon Bezieher von
    Bildungsteilzeitgeld beim Träger ihres Arbeitsverhältnisses oder, wenn sie von der Krankenversicherung ausgenommen sind, mit Anspruch auf Leistungen der
    betrieblichen Gesundheitseinrichtung. Für andere Leistungen trifft § 40 keine Aussage.
    @key art2p40/abs1/satz1, art2p40/abs2/satz1 -/
def traeger (l : Leistung) (stellung : KvStellung) : Versicherungstraeger :=
  if krankenversichertNach40 l = false then .nichtVon40Erfasst
  else if l = .bildungsteilzeitgeld then
    match stellung with
    | .versichert => .traegerDesArbeitsverhaeltnisses
    | .ausgenommen => .betrieblicheGesundheitseinrichtung
  else .oegk

/-- Abs 2 Satz 2: An die Stelle der Beiträge zur Krankenversicherung treten entsprechende Beitragsleistungen an die Rechtsträger der betrieblichen
    Gesundheitseinrichtung.
    @key art2p40/abs2/satz2 -/
def beitragsleistungAnEinrichtung (l : Leistung) (stellung : KvStellung) : Bool :=
  traeger l stellung = .betrieblicheGesundheitseinrichtung

theorem traeger_beispiele :
    traeger .arbeitslosengeld .versichert = .oegk ∧ traeger .umschulungsgeld .ausgenommen = .oegk ∧
    traeger .bildungsteilzeitgeld .versichert = .traegerDesArbeitsverhaeltnisses ∧
    traeger .bildungsteilzeitgeld .ausgenommen = .betrieblicheGesundheitseinrichtung ∧
    traeger .altersteilzeitgeld .versichert = .nichtVon40Erfasst ∧ traeger .teilpension .versichert = .nichtVon40Erfasst ∧
    traeger .einmalzahlung .ausgenommen = .nichtVon40Erfasst ∧
    traeger .weiterbildungsgeld .ausgenommen = .oegk ∧
    beitragsleistungAnEinrichtung .bildungsteilzeitgeld .ausgenommen = true ∧
    beitragsleistungAnEinrichtung .bildungsteilzeitgeld .versichert = false ∧
    beitragsleistungAnEinrichtung .weiterbildungsgeld .ausgenommen = false := by
  decide

/-- Ob die Leistung zu den Leistungen des § 40 Abs 3 gehört (§ 6 Abs 1 Z 1 bis 3 sowie 7 bis 9). -/
def nachwirkungsleistung : Leistung → Bool
  | .arbeitslosengeld | .notstandshilfe | .pensionsvorschuss => true
  | .uebergangsgeldAltersteilzeit | .uebergangsgeld | .umschulungsgeld => true
  | .weiterbildungsgeld | .bildungsteilzeitgeld | .altersteilzeitgeld | .teilpension | .einmalzahlung => false

/-- Abs 3: Zwischen dem Ende der Anspruchsberechtigung auf Leistungen der Krankenversicherung und dem Beginn (Wiederbeginn) des Anspruchs auf eine dieser
    Leistungen sind die Bezieher bei fehlender Schutzfrist nach § 122 Abs 2 Z 2 ASVG für längstens sechs Wochen (42 Tage) wie während der Schutzfrist
    krankenversichert. Das Ergebnis ist die Zahl der Tage der Lücke, die erfasst sind; `none`, wenn die Leistung vom Absatz nicht erfasst ist.
    @key art2p40/abs3 -/
def nachwirkungTage (l : Leistung) (lueckeTage : Nat) (schutzfristNachAsvg : Bool) : Option Nat :=
  if nachwirkungsleistung l then (if schutzfristNachAsvg then some 0 else some (min lueckeTage 42)) else none

theorem nachwirkung_beispiele :
    nachwirkungTage .arbeitslosengeld 41 false = some 41 ∧ nachwirkungTage .arbeitslosengeld 42 false = some 42 ∧
    nachwirkungTage .arbeitslosengeld 43 false = some 42 ∧ nachwirkungTage .arbeitslosengeld 0 false = some 0 ∧
    nachwirkungTage .arbeitslosengeld 30 true = some 0 ∧
    nachwirkungTage .weiterbildungsgeld 30 false = none ∧ nachwirkungTage .bildungsteilzeitgeld 30 false = none ∧
    nachwirkungTage .umschulungsgeld 100 false = some 42 ∧ nachwirkungTage .pensionsvorschuss 10 false = some 10 := by
  decide

/-! ## § 40a: Unfallversicherung -/

/-- Die Maßnahmen des § 40a Satz 1. -/
inductive Massnahme where
  /-- Nach- und Umschulung sowie Wiedereingliederung in den Arbeitsmarkt im Auftrag des Arbeitsmarktservice. -/
  | nachUmschulungImAuftrag
  /-- Bezugsdauer nach § 18 Abs 5 infolge Teilnahme an einer vom Arbeitsmarktservice anerkannten Maßnahme. -/
  | bezugsdauerParagraph18Abs5
  /-- Berufliche Maßnahme der Rehabilitation. -/
  | berufRehabilitation
  /-- Keine dieser Maßnahmen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 40a Satz 1 und 2: Während der Teilnahme an einer der Maßnahmen gelten Bezieher von Arbeitslosengeld, Notstandshilfe und Umschulungsgeld (Satz 1) und
    ebenso Bezieher von Weiterbildungsgeld und Bildungsteilzeitgeld (Satz 2) als Teilnehmer von Ausbildungslehrgängen im Sinn des § 8 Abs 1 Z 3 lit c ASVG.
    Ohne Teilnahme und für andere Leistungen begründet § 40a die Gleichstellung nicht; das Ergebnis ist dann `offen` (nicht `nein`).
    @key art2p40a/t1/satz1, art2p40a/t1/satz2 -/
def giltAlsAusbildungsteilnehmer (l : Leistung) (m : Massnahme) : Wertung :=
  match l with
  | .arbeitslosengeld | .notstandshilfe | .umschulungsgeld | .weiterbildungsgeld | .bildungsteilzeitgeld =>
    if m = .keine then .offen else .ja
  | _ => .offen

theorem ausbildung_beispiele :
    giltAlsAusbildungsteilnehmer .arbeitslosengeld .nachUmschulungImAuftrag = .ja ∧
    giltAlsAusbildungsteilnehmer .notstandshilfe .bezugsdauerParagraph18Abs5 = .ja ∧
    giltAlsAusbildungsteilnehmer .umschulungsgeld .berufRehabilitation = .ja ∧
    giltAlsAusbildungsteilnehmer .weiterbildungsgeld .nachUmschulungImAuftrag = .ja ∧
    giltAlsAusbildungsteilnehmer .bildungsteilzeitgeld .berufRehabilitation = .ja ∧
    giltAlsAusbildungsteilnehmer .arbeitslosengeld .keine = .offen ∧
    giltAlsAusbildungsteilnehmer .weiterbildungsgeld .keine = .offen ∧
    giltAlsAusbildungsteilnehmer .altersteilzeitgeld .nachUmschulungImAuftrag = .offen := by
  decide

/-- § 40a Satz 3: Beitragsgrundlage ist abweichend von § 74 Abs 2 ASVG die jeweils bezogene Leistung (Tagessatz in Cent).
    @key art2p40a/t1/satz3 -/
def beitragsgrundlageUnfall (bezogeneLeistung : Nat) : Nat := bezogeneLeistung

theorem beitragsgrundlage_ist_leistung : beitragsgrundlageUnfall 4200 = 4200 ∧ beitragsgrundlageUnfall 0 = 0 := ⟨rfl, rfl⟩

/-! ## § 41: Krankengeld, Wochengeld und weitere Leistungen -/

/-- Satz 1: Die Leistungen, nach deren Höhe das Krankengeld gebührt: Z 1, 2, 3 (soweit eine Leistung nach § 23 Abs 1 Z 2 beantragt wurde), 4, 5, 7, 8 und 9. -/
def krankengeldBasis (z : Leistung) (z3NachParagraph23Abs1Z2Beantragt : Bool) : Bool :=
  match z with
  | .arbeitslosengeld | .notstandshilfe | .weiterbildungsgeld | .bildungsteilzeitgeld => true
  | .uebergangsgeldAltersteilzeit | .uebergangsgeld | .umschulungsgeld => true
  | .pensionsvorschuss => z3NachParagraph23Abs1Z2Beantragt
  | .altersteilzeitgeld | .teilpension | .einmalzahlung => false

/-- Satz 1: Das Krankengeld gebührt in der Höhe der zuletzt bezogenen Leistung, ohne den Zusatzbetrag nach § 20 Abs 6 (Tagessatz in Cent). Für andere
    zuletzt bezogene Leistungen trifft Satz 1 keine Aussage (`none`).
    @key art2p41/abs1/satz1 -/
def krankengeld (zuletzt : Leistung) (z3Beantragt : Bool) (bezogen zusatzbetrag : Nat) : Option Nat :=
  if krankengeldBasis zuletzt z3Beantragt then some (bezogen - zusatzbetrag) else none

theorem krankengeld_beispiele :
    krankengeld .arbeitslosengeld false 5000 300 = some 4700 ∧ krankengeld .notstandshilfe false 5000 0 = some 5000 ∧
    krankengeld .pensionsvorschuss true 5000 0 = some 5000 ∧ krankengeld .pensionsvorschuss false 5000 0 = none ∧
    krankengeld .altersteilzeitgeld false 5000 0 = none ∧ krankengeld .einmalzahlung true 5000 0 = none ∧
    krankengeld .umschulungsgeld false 5000 0 = some 5000 := by
  decide

/-- Satz 2: Als Wochengeld gebührt der um 80 vH erhöhte Leistungsbezug (Tagessatz in Cent, Ergebnis in Hundertstel Cent); bei Beziehern von
    Weiterbildungsgeld oder Bildungsteilzeitgeld die Höhe, die sich nach § 162 Abs 3 und 4 ASVG aus dem Arbeitsverdienst vor dem Bezug ergibt (Eingabe, in
    Cent). Fehlt der Arbeitsverdienst, gilt die allgemeine Regel (RS0126328).
    @key art2p41/abs1/satz2 -/
def wochengeld (zuletzt : Leistung) (leistungsbezug : Nat) (asvgAusArbeitsverdienst : Option Nat) : Nat :=
  match zuletzt with
  | .weiterbildungsgeld | .bildungsteilzeitgeld =>
    match asvgAusArbeitsverdienst with
    | some a => a * 100
    | none => leistungsbezug * 180
  | _ => leistungsbezug * 180

theorem wochengeld_beispiele :
    -- um 80 vH erhöht: 5 000 Cent werden 9 000 Cent, in Hundertstel Cent 900 000
    wochengeld .arbeitslosengeld 5000 none = 900000 ∧ wochengeld .notstandshilfe 5000 (some 1) = 900000 ∧
    -- Weiterbildungsgeld und Bildungsteilzeitgeld: der Betrag aus dem Arbeitsverdienst, sonst die allgemeine Regel
    wochengeld .weiterbildungsgeld 5000 (some 7000) = 700000 ∧ wochengeld .bildungsteilzeitgeld 5000 (some 7000) = 700000 ∧
    wochengeld .weiterbildungsgeld 5000 none = 900000 ∧ wochengeld .bildungsteilzeitgeld 5000 none = 900000 := by
  decide

/-- Satz 3: Der Arbeitsverdienst für Zeiten, die nach § 162 Abs 3 ASVG heranzuziehen sind. -/
inductive Bezugszeit where
  /-- Zeit des Bezugs von Kinderbetreuungsgeld: das bezogene Kinderbetreuungsgeld und der nach § 162 Abs 3a Z 2 ASVG maßgebliche Höchstbetrag (Cent je Tag). -/
  | kinderbetreuungsgeld (bezogen hoechstbetrag : Nat)
  /-- Zeit des Bezugs einer Leistung nach diesem Bundesgesetz: die bezogene Leistung und ein allfälliger Zusatzbetrag nach § 20 Abs 6 (Cent je Tag). -/
  | leistungNachAlvg (bezogeneLeistung zusatzbetrag : Nat)
  deriving DecidableEq, Repr

/-- Satz 3: Als Arbeitsverdienst ist heranzuziehen: bei Kinderbetreuungsgeld das bezogene Kinderbetreuungsgeld, höchstens der nach § 162 Abs 3a Z 2 ASVG
    maßgebliche Betrag; bei einer Leistung nach diesem Bundesgesetz die jeweils bezogene Leistung ohne einen allfälligen Zusatzbetrag nach § 20 Abs 6.
    @key art2p41/abs1/satz3 -/
def arbeitsverdienst : Bezugszeit → Nat
  | .kinderbetreuungsgeld bezogen hoechstbetrag => min bezogen hoechstbetrag
  | .leistungNachAlvg bezogeneLeistung zusatzbetrag => bezogeneLeistung - zusatzbetrag

/-- Satz 3: Ist es für Bezieherinnen einer Notstandshilfe günstiger, wird das Wochengeld mit der Maßgabe nach § 162 Abs 3 ASVG berechnet, also aus dem
    Arbeitsverdienst der Bezugszeit; das Wochengeld ist dann der höhere der beiden Beträge (in Hundertstel Cent). Wie das ASVG aus dem Arbeitsverdienst das
    Wochengeld rechnet, steht nicht in diesem Text; das Modell nimmt den Arbeitsverdienst als Tagesbetrag und rechnet ihn hundertfach (Annahme).
    @key art2p41/abs1/satz3 -/
def wochengeldNotstandshilfe (notstandshilfe : Nat) (z : Bezugszeit) : Nat := max (notstandshilfe * 180) (arbeitsverdienst z * 100)

theorem wochengeld_nh_beispiele :
    -- Vergleichsbetrag niedriger, gleich und höher als die erhöhte Notstandshilfe (9 000 Cent)
    wochengeldNotstandshilfe 5000 (.kinderbetreuungsgeld 8000 20000) = 900000 ∧ wochengeldNotstandshilfe 5000 (.kinderbetreuungsgeld 9000 20000) = 900000 ∧
    wochengeldNotstandshilfe 5000 (.kinderbetreuungsgeld 9001 20000) = 900100 ∧
    -- Kinderbetreuungsgeld begrenzt durch den Höchstbetrag nach § 162 Abs 3a Z 2 ASVG
    wochengeldNotstandshilfe 5000 (.kinderbetreuungsgeld 12000 9500) = 950000 ∧
    -- Leistung nach diesem Bundesgesetz ohne Zusatzbetrag
    wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9500 600) = 900000 ∧ wochengeldNotstandshilfe 5000 (.leistungNachAlvg 9700 600) = 910000 ∧
    arbeitsverdienst (.leistungNachAlvg 9500 0) = 9500 ∧ arbeitsverdienst (.kinderbetreuungsgeld 100 200) = 100 := by
  decide

/-- Abs 2: Hängt ein Anspruch auf Leistungen der Krankenversicherung davon ab, ob der Leistungsbezieher seinen Angehörigen aus seinem Entgelt Unterhalt
    geleistet hat, gelten die Leistungen nach diesem Bundesgesetz als Entgelt.
    @key art2p41/abs2 -/
def unterhaltAusEntgeltGeleistet (ausEntgelt ausLeistungNachAlvg : Bool) : Bool := ausEntgelt || ausLeistungNachAlvg

theorem unterhalt_beispiele :
    unterhaltAusEntgeltGeleistet false true = true ∧ unterhaltAusEntgeltGeleistet true false = true ∧
    unterhaltAusEntgeltGeleistet false false = false := by
  decide

/-- Was an einem Tag der Erkrankung oder Anstaltspflege gebührt. -/
inductive Anspruchsart where
  /-- Abs 3: In den ersten drei Tagen die bisher bezogene Leistung. -/
  | bisherigeLeistung
  /-- Ab dem vierten Tag das Krankengeld (§ 42 Abs 2 Satz 1: Abgeltung „ab dem vierten Tag der Erkrankung“). -/
  | krankengeld
  deriving DecidableEq, Repr

/-- Abs 3: Erkranken Leistungsbezieher oder befinden sie sich in Anstaltspflege, gebührt in den ersten drei Tagen die bisher bezogene Leistung. Tag 1 ist
    der erste Tag der Erkrankung oder Anstaltspflege; Tag 0 ist kein Tag der Erkrankung.
    @key art2p41/abs3 -/
def anspruchAmTag (tagDerErkrankung : Nat) : Option Anspruchsart :=
  if tagDerErkrankung = 0 then none
  else if tagDerErkrankung ≤ 3 then some .bisherigeLeistung
  else some .krankengeld

theorem anspruch_am_tag_beispiele :
    anspruchAmTag 0 = none ∧ anspruchAmTag 1 = some .bisherigeLeistung ∧ anspruchAmTag 3 = some .bisherigeLeistung ∧
    anspruchAmTag 4 = some .krankengeld ∧ anspruchAmTag 30 = some .krankengeld := by
  decide

/-- Die Voraussetzungen der direkten Kostentragung nach Abs 4 (Z 1 bis 4 und Antrag). -/
structure Kostentragung where
  /-- Z 1: Dem Arbeitslosen wurde auf Grund eines Versehens des Arbeitsmarktservice unberechtigt ein Leistungsbezug oder Versicherungsschutz zuerkannt und
      später widerrufen. -/
  versehenWiderruf : Bool
  /-- Z 2: Leistungen der Krankenversicherung wurden in Anspruch genommen. -/
  leistungenInAnspruchGenommen : Bool
  /-- Z 3: Kein Krankenversicherungsschutz auf Grund sonstiger gesetzlicher Bestimmungen. -/
  keinSonstigerSchutz : Bool
  /-- Z 4: Ein Krankenversicherungsträger, Spital oder Spitalserhalter begehrt den Ersatz der Kosten. -/
  kostenersatzBegehrt : Bool
  /-- Der Arbeitslose, der Krankenversicherungsträger oder der Spitalserhalter hat den Antrag gestellt. -/
  antrag : Bool
  deriving Repr

/-- Abs 4 Satz 1: Die Voraussetzungen, unter denen die Landesgeschäftsstelle entscheidet, die Leistungen der Krankenversicherung direkt zu tragen und
    Kostenersatz zu leisten: Antrag und alle vier Ziffern (Z 3 und Z 4 stehen mit „und“ verbunden).
    @key art2p41/abs4/satz1, art2p41/abs4/z1, art2p41/abs4/z2, art2p41/abs4/z3, art2p41/abs4/z4 -/
def kostentragungVoraussetzungenErfuellt (k : Kostentragung) : Bool :=
  k.antrag && k.versehenWiderruf && k.leistungenInAnspruchGenommen && k.keinSonstigerSchutz && k.kostenersatzBegehrt

theorem kostentragung_beispiele :
    kostentragungVoraussetzungenErfuellt ⟨true, true, true, true, true⟩ = true ∧
    kostentragungVoraussetzungenErfuellt ⟨false, true, true, true, true⟩ = false ∧
    kostentragungVoraussetzungenErfuellt ⟨true, false, true, true, true⟩ = false ∧
    kostentragungVoraussetzungenErfuellt ⟨true, true, false, true, true⟩ = false ∧
    kostentragungVoraussetzungenErfuellt ⟨true, true, true, false, true⟩ = false ∧
    kostentragungVoraussetzungenErfuellt ⟨true, true, true, true, false⟩ = false := by
  decide

/-- Die Zahl der Tage eines Bezugs von `von` bis `bis` (beide eingeschlossen), die im Fenster von `fensterVon` bis `fensterBis` (beide eingeschlossen) liegen.
    Lesart der Einmalzahlungen: Es zählen die Bezugstage in den genannten Monaten. -/
def tageImFenster (von bis fensterVon fensterBis : Datum) : Nat :=
  let a := max (Datum.toTag von) (Datum.toTag fensterVon)
  let b := min (Datum.toTag bis) (Datum.toTag fensterBis)
  if a ≤ b then b - a + 1 else 0

/-- Abs 5: Wer in den Monaten September bis November 2020 im Anschluss an Arbeitslosengeld oder Notstandshilfe Krankengeld bezogen hat, erhält für Jänner 2021
    bei mindestens 47 Bezugstagen 150 Euro, bei mindestens 62 Tagen 300 Euro, bei mindestens 77 Tagen 450 Euro (Cent). Unter 47 Tagen besteht nach diesem
    Absatz kein Anspruch.
    @key art2p41/abs5/satz1, art2p41/abs5/z1, art2p41/abs5/z2, art2p41/abs5/z3 -/
def einmalzahlungJaenner2021 (imAnschluss : Bool) (von bis : Datum) : Option Nat :=
  let bezugstage := tageImFenster von bis ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩
  if imAnschluss = false then none
  else if 77 ≤ bezugstage then some 45000
  else if 62 ≤ bezugstage then some 30000
  else if 47 ≤ bezugstage then some 15000
  else none

/-- Abs 6: Wer in den Monaten November bis Dezember 2021 im Anschluss an Arbeitslosengeld oder Notstandshilfe Krankengeld für mindestens 32 Tage bezogen hat,
    erhält eine Einmalzahlung von 150 Euro (Cent).
    @key art2p41/abs6/satz1 -/
def einmalzahlungDezember2021 (imAnschluss : Bool) (von bis : Datum) : Option Nat :=
  if imAnschluss && 32 ≤ tageImFenster von bis ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ then some 15000 else none

theorem einmalzahlung_beispiele :
    tageImFenster ⟨2020, 9, 1⟩ ⟨2020, 10, 31⟩ ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = 61 ∧
    tageImFenster ⟨2020, 8, 15⟩ ⟨2020, 9, 30⟩ ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = 30 ∧ tageImFenster ⟨2020, 12, 1⟩ ⟨2020, 12, 31⟩ ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = 0 ∧
    tageImFenster ⟨2020, 9, 1⟩ ⟨2020, 9, 1⟩ ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = 1 ∧
    -- 1. 10. bis 16. 11. 2020 sind 47 Tage, bis 15. 11. nur 46
    einmalzahlungJaenner2021 true ⟨2020, 10, 1⟩ ⟨2020, 11, 16⟩ = some 15000 ∧ einmalzahlungJaenner2021 true ⟨2020, 10, 1⟩ ⟨2020, 11, 15⟩ = none ∧
    -- 1. 9. bis 31. 10. 2020 sind 61 Tage, bis 1. 11. 62 Tage
    einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 10, 31⟩ = some 15000 ∧ einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 11, 1⟩ = some 30000 ∧
    -- 1. 9. bis 15. 11. 2020 sind 76 Tage, bis 16. 11. 77 Tage
    einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 11, 15⟩ = some 30000 ∧ einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 11, 16⟩ = some 45000 ∧
    -- der Bezug über das Fenster hinaus zählt nur mit den Tagen im Fenster
    einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 12, 31⟩ = some 45000 ∧ einmalzahlungJaenner2021 true ⟨2020, 8, 1⟩ ⟨2020, 9, 30⟩ = none ∧
    einmalzahlungJaenner2021 false ⟨2020, 9, 1⟩ ⟨2020, 11, 30⟩ = none ∧
    -- die Ränder des Fensters: 31. 8. liegt davor (46 Tage bis 16. 10.), 1. 12. dahinter (16. 10. bis 1. 12. nur 46 Tage im Fenster, ab 15. 10. 47)
    einmalzahlungJaenner2021 true ⟨2020, 8, 31⟩ ⟨2020, 10, 16⟩ = none ∧ einmalzahlungJaenner2021 true ⟨2020, 9, 1⟩ ⟨2020, 10, 17⟩ = some 15000 ∧
    einmalzahlungJaenner2021 true ⟨2020, 10, 16⟩ ⟨2020, 12, 1⟩ = none ∧ einmalzahlungJaenner2021 true ⟨2020, 10, 15⟩ ⟨2020, 12, 1⟩ = some 15000 ∧
    einmalzahlungJaenner2021 true ⟨2020, 10, 16⟩ ⟨2021, 12, 31⟩ = none ∧
    -- Abs 6: 1. 11. bis 2. 12. 2021 sind 32 Tage, bis 1. 12. nur 31
    einmalzahlungDezember2021 true ⟨2021, 11, 1⟩ ⟨2021, 12, 2⟩ = some 15000 ∧ einmalzahlungDezember2021 true ⟨2021, 11, 1⟩ ⟨2021, 12, 1⟩ = none ∧
    einmalzahlungDezember2021 true ⟨2021, 10, 20⟩ ⟨2021, 12, 31⟩ = some 15000 ∧ einmalzahlungDezember2021 true ⟨2021, 10, 1⟩ ⟨2021, 11, 20⟩ = none ∧
    einmalzahlungDezember2021 false ⟨2021, 11, 1⟩ ⟨2021, 12, 31⟩ = none ∧
    -- die Ränder des Fensters: 31. 10. und 1. 1. 2022 liegen außerhalb
    einmalzahlungDezember2021 true ⟨2021, 10, 31⟩ ⟨2021, 12, 1⟩ = none ∧ einmalzahlungDezember2021 true ⟨2021, 11, 30⟩ ⟨2021, 12, 31⟩ = some 15000 ∧
    einmalzahlungDezember2021 true ⟨2021, 12, 1⟩ ⟨2022, 1, 1⟩ = none ∧ einmalzahlungDezember2021 true ⟨2021, 11, 30⟩ ⟨2021, 12, 30⟩ = none := by
  decide

/-! ## § 42: Beitrag und Abgeltung -/

/-- Abs 1 und Abs 5 Satz 1: Der Krankenversicherungsbeitrag in Hundertstel Prozent (Basispunkten): 7,55 vH (heutiger Abs 1, im Modell für Jahre vor 2005; keine Aussage über das damalige Recht), abweichend 7,5 vH in den
    Jahren 2005 bis 2007 und 7,65 vH ab dem Jahr 2008.
    @key art2p42/abs5/satz1 -/
def beitragssatz (jahr : Nat) : Nat :=
  if jahr < 2005 then 755 else if jahr ≤ 2007 then 750 else 765

/-- Abs 1: Der Beitrag in Zehntausendstel Cent: Satz vH der bezogenen Leistung ohne den Zusatzbetrag nach § 20 Abs 6.
    @key art2p42/abs1 -/
def krankenversicherungsbeitrag (bezogeneLeistung zusatzbetrag jahr : Nat) : Nat :=
  (bezogeneLeistung - zusatzbetrag) * beitragssatz jahr

theorem beitragssatz_grenzfaelle :
    beitragssatz 2004 = 755 ∧ beitragssatz 2005 = 750 ∧ beitragssatz 2007 = 750 ∧ beitragssatz 2008 = 765 ∧ beitragssatz 2026 = 765 ∧
    -- 10 000 Cent Leistung, davon 1 000 Zusatzbetrag: 9 000 Cent Grundlage; 7,65 vH sind 688,5 Cent (6 885 000 Zehntausendstel)
    krankenversicherungsbeitrag 10000 1000 2026 = 6885000 ∧ krankenversicherungsbeitrag 10000 0 2006 = 7500000 := by
  decide

/-- Abs 2 Satz 1: Die Tage, für die Krankengeld abzugelten ist: ab dem vierten Tag der Erkrankung pro Krankenstandsfall.
    @key art2p42/abs2/satz1 -/
def abgeltungstage (krankenstandstage : Nat) : Nat := krankenstandstage - 3

theorem abgeltungstage_beispiele :
    abgeltungstage 0 = 0 ∧ abgeltungstage 3 = 0 ∧ abgeltungstage 4 = 1 ∧ abgeltungstage 10 = 7 := by
  decide

/-- Abs 2 Satz 2: Der Jahresaufwand aus der Zahl der Tage und der durchschnittlichen Höhe der Leistungen (Cent). -/
def jahresaufwand (tage durchschnittlicheHoehe : Nat) : Nat := tage * durchschnittlicheHoehe

/-- Abs 2 Satz 2: Die monatliche Abgeltung ist ein Zwölftel der Jahresaufwendungen auf Grundlage der Tage und der durchschnittlichen Höhe des
    zweitvorangegangenen Jahres (abgerundet).
    @key art2p42/abs2/satz2 -/
def monatsabgeltung (tageZweitvorjahr hoeheZweitvorjahr : Nat) : Nat := jahresaufwand tageZweitvorjahr hoeheZweitvorjahr / 12

/-- Abs 2 Satz 3: Nach Vorliegen der Tage und der durchschnittlichen Höhe des Vorjahres ist der Differenzbetrag zwischen geleisteter und ermittelter Abgeltung
    auszugleichen (positiv: nachzuzahlen).
    @key art2p42/abs2/satz3 -/
def ausgleich (geleistet : Nat) (tageVorjahr hoeheVorjahr : Nat) : Int := (jahresaufwand tageVorjahr hoeheVorjahr : Int) - geleistet

/-- Der Ausgleich schließt die Lücke: Geleistetes und Ausgleich ergeben genau den ermittelten Jahresaufwand. -/
theorem ausgleich_schliesst (geleistet tage hoehe : Nat) :
    (geleistet : Int) + ausgleich geleistet tage hoehe = jahresaufwand tage hoehe := by
  unfold ausgleich
  omega

theorem monatsabgeltung_beispiele :
    monatsabgeltung 1200 100 = 10000 ∧ monatsabgeltung 1201 100 = 10008 ∧
    -- zwölf Monatsbeträge bleiben um den Rest unter dem Jahresaufwand; der Ausgleich holt ihn nach
    ausgleich (12 * monatsabgeltung 1201 100) 1201 100 = 4 := by
  decide

/-- Die Abgeltung nach Abs 2 Satz 3 erfolgt im zweiten Quartal des laufenden Jahres (April bis Juni). -/
def imZweitenQuartal (monat : Nat) : Bool := 4 ≤ monat && monat ≤ 6

theorem quartal_grenzfaelle :
    imZweitenQuartal 3 = false ∧ imZweitenQuartal 4 = true ∧ imZweitenQuartal 6 = true ∧ imZweitenQuartal 7 = false := by
  decide

/-! ## § 43a: Abgeltung der Schutzfrist -/

/-- Abs 1 Z 1: Die Tage als Summe der Tage nach § 122 Abs 2 Z 2 lit b ASVG (auf Grundlage der Bescheide nach den §§ 10, 11 und 25 Abs 2) und der Tage nach
    § 40 Abs 3.
    @key art2p43a/abs1/z1 -/
def abgeltungsTage (tageNachAsvg tageNach40Abs3 : Nat) : Nat := tageNachAsvg + tageNach40Abs3

/-- Abs 1 Satz 1, Z 2 und Z 3: Der Betrag je Kalenderjahr: Tage mal tägliche Beitragsgrundlage nach § 44 Abs 6 lit c ASVG (Cent) mal der Beitragssatz nach
    § 51 Abs 1 Z 1 lit f ASVG (Basispunkte), in Zehntausendstel Cent.
    @key art2p43a/abs1/satz1, art2p43a/abs1/z2, art2p43a/abs1/z3 -/
def abgeltungBetrag (tage taeglicheGrundlage beitragssatz : Nat) : Nat := tage * taeglicheGrundlage * beitragssatz

/-- Abs 1 Satz 1: Der Betrag ist für ein Kalenderjahr bis spätestens Ende Feber des darauffolgenden Jahres zu entrichten. Ein Zahlungstermin zwischen
    Rechtsträgern, kein Termin im Verfahren: ein freier Tag verschiebt ihn nicht (kein § 33 Abs 2 AVG).
    @key art2p43a/abs1/satz1 -/
def faelligkeit (jahr : Nat) : Datum := ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩

/-- Ob die Zahlung am Tag `zahlung` rechtzeitig ist. -/
def rechtzeitigEntrichtet (jahr : Nat) (zahlung : Datum) : Bool := Datum.le zahlung (faelligkeit jahr)

theorem faelligkeit_beispiele :
    faelligkeit 2026 = ⟨2027, 2, 28⟩ ∧ faelligkeit 2027 = ⟨2028, 2, 29⟩ ∧
    rechtzeitigEntrichtet 2026 ⟨2027, 2, 28⟩ = true ∧ rechtzeitigEntrichtet 2026 ⟨2027, 3, 1⟩ = false ∧
    rechtzeitigEntrichtet 2027 ⟨2028, 2, 29⟩ = true ∧ rechtzeitigEntrichtet 2027 ⟨2028, 3, 1⟩ = false := by
  decide +kernel

theorem abgeltung_beispiele :
    abgeltungsTage 100 20 = 120 ∧ abgeltungBetrag 120 3000 765 = 120 * 3000 * 765 ∧ abgeltungBetrag 0 3000 765 = 0 := by
  decide

end AustrianLawLean.AlVG.KrankenversicherungLeistungsbezug
