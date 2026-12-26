import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Inkrafttreten79

/-!
# Übergangsbestimmungen zum Altersteilzeitgeld (§ 82 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 7 § 82 (`NOR40280228`).

Zitate:
* **Art. 7 § 82 AlVG:**
  * Art 7 § 82 Abs 1: „Einem Arbeitgeber, der auf Grund einer Altersteilzeitvereinbarung, die nach dem 31. März 2003 und vor dem 1. Jänner 2004 wirksam geworden ist, Anspruch auf Altersteilzeitgeld gemäß § 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 hat, gebührt Altersteilzeitgeld für Personen, die auf Grund der Erhöhung des für einen Anspruch auf Alterspension erforderlichen Mindestalters nicht mit dem Ende der ursprünglichen Altersteilzeitvereinbarung in Pension gehen können, bei Verlängerung der Altersteilzeitvereinbarung und Erfüllung der übrigen Voraussetzungen nach der bisherigen Rechtslage längstens bis zum Ablauf des Kalendermonates nach Erreichung des frühestmöglichen Pensionsanfallsalters.“
  * Art 7 § 82 Abs 2 Satz 1: „Liegen die Anspruchsvoraussetzungen für eine Leistung aus der gesetzlichen Pensionsversicherung aus dem Versicherungsfall des Alters nur auf Grund des § 607 Abs. 12 und 14 ASVG, des § 298 Abs. 12 und 13a GSVG oder des § 287 Abs. 12 und 13a BSVG vor und wird eine derartige Leistung aber nicht bezogen, so steht § 27 Abs. 3 dem Anspruch auf Altersteilzeitgeld auf Grund einer Altersteilzeitvereinbarung, die vor dem 1. Jänner 2005 wirksam geworden ist, nicht entgegen.“
  * Art 7 § 82 Abs 2 Satz 2: „Bei später wirksam gewordenen Altersteilzeitvereinbarungen gilt das nur dann, wenn das Ende der Laufzeit der Altersteilzeitvereinbarung auf Grund des zum Zeitpunkt des Abschlusses der Vereinbarung bestehenden voraussichtlichen frühestmöglichen Pensionsstichtages festgelegt wurde.“
  * Art 7 § 82 Abs 3: „Liegen die Anspruchsvoraussetzungen für eine Leistung aus der gesetzlichen Pensionsversicherung aus dem Versicherungsfall des Alters auf Grund des § 4 Abs. 2 oder 3 APG vor und wird eine derartige Korridorpension oder Schwerarbeitspension aber nicht bezogen, so steht § 27 Abs. 3 dem Anspruch auf Altersteilzeitgeld nicht entgegen, wenn das Ende der Laufzeit der Altersteilzeitvereinbarung auf Grund des zum Zeitpunkt des Abschlusses der Vereinbarung bestehenden voraussichtlichen frühestmöglichen Pensionsstichtages festgelegt wurde.“
  * Art 7 § 82 Abs 4 Satz 1: „Altersteilzeitvereinbarungen, die eine kontinuierliche Arbeitszeitverkürzung vorsehen, vor dem 1. Jänner 2013 wirksam geworden sind und kürzer als fünf Jahre dauern, können auf bis zu fünf Jahre verlängert werden.“
  * Art 7 § 82 Abs 4 Satz 2: „Außerdem können Altersteilzeitvereinbarungen bis zum frühestmöglichen Pensionsantritt verlängert werden, wenn der Pensionsstichtag für die frühestmögliche Inanspruchnahme einer Pensionsleistung auf Grund von Änderungen im Pensionsrecht auf einen späteren Zeitpunkt fällt.“
  * Art 7 § 82 Abs 4 Satz 3: „Für die Verlängerungszeit gelten im Übrigen die zuvor geltenden Regelungen weiter.“
  * Art 7 § 82 Abs 5 Satz 1: „Unterbrechungen des Dienstverhältnisses wie auch eine Reduzierung oder Anhebung der verkürzten Normalarbeitszeit von Beschäftigten, die sich in Altersteilzeit befinden, zwischen dem 15. März 2020 bis längstens 31. März 2022 als Folge von Maßnahmen zur Verhinderung der Verbreitung von COVID-19 (BGBl. I Nr. 12/2020) schaden der vereinbarten Altersteilzeit (Teilpension) der §§ 27, 27a nicht, wenn das Dienstverhältnis danach entsprechend der wiederauflebenden Altersteilzeitvereinbarung fortgesetzt wird.“
  * Art 7 § 82 Abs 5 Satz 2: „Die Einstellung einer Ersatzarbeitskraft ist im genannten Zeitraum nicht verpflichtend.“
  * Art 7 § 82 Abs 5 Satz 3: „Abweichungen in diesem Zeitraum führen zu keiner Änderung des ursprünglich gewählten Altersteilzeitmodells.“
  * Art 7 § 82 Abs 5 Satz 4: „Entgegenstehende Bestimmungen der §§ 27, 27a und 28 bleiben außer Betracht.“
  * Art 7 § 82 Abs 5 Satz 5: „Bei Neuanträgen auf Altersteilzeitgeld bleiben Unterbrechungen oder Reduzierungen der Normalarbeitszeit infolge der COVID-19-Maßnahmen im oben genannten Zeitraum unberücksichtigt; der in § 27 Abs. 2 Z 2 und 3 bestimmte Jahreszeitraum (oder kürzer bei Beschäftigung in einem neuen Betrieb) verlängert sich um den Zeitraum der unterbrochenen oder reduzierten Normalarbeitszeit.“
  * Art 7 § 82 Abs 5 Satz 6: „Das Höchstausmaß der Altersteilzeit erhöht sich dadurch nicht.“
  * Art 7 § 82 Abs 6 Satz 1: „Altersteilzeitvereinbarungen, bei denen sich durch BGBl. I Nr. 11/2023 ein früheres gesetzliches Pensionsantrittsalter ergibt, können in der ursprünglich vereinbarten, vom Arbeitsmarktservice bewilligten Form fortgeführt oder früher beendet werden, wenn sie vor Inkrafttreten des BGBl. I Nr. 11/2023 bewilligt worden sind.“
  * Art 7 § 82 Abs 6 Satz 2: „Altersteilzeitvereinbarungen mit weiblichen Versicherten, für die bis spätestens Ende 2023 ein Antrag auf Altersteilzeitgeld gestellt wird, können einen Zeitraum von höchstens sechs Monaten umfassen, der nach Vollendung des Regelpensionsalters liegt.“
  * Art 7 § 82 Abs 6 Satz 3: „Entgegenstehende Bestimmungen des § 27 sind für diese Altersteilzeitvereinbarungen unbeachtlich, sofern die höchstmögliche Bezugsdauer von fünf Jahren nicht überschritten und keine der in § 27 Abs. 3 genannten Versicherungsleistungen bezogen wird.“
  * Art 7 § 82 Abs 7 Satz 1: „§ 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2018 ist für Personen, die Altersteilzeit auf Basis einer Blockzeitvereinbarung leisten, weiterhin anwendbar, wobei sich abweichend von § 27 Abs. 4 der abzugeltende Anteil der Aufwendungen wie folgt verringert: Bei Blockzeitvereinbarungen, deren Laufzeit 2024 beginnt, auf 42,5 vH, sofern der Antrag nach dem 12. September 2023 bei der zuständigen regionalen Geschäftsstelle eingelangt ist, bei Blockzeitvereinbarungen, deren Laufzeit 2025 beginnt, auf 35,0 vH, bei Blockzeitvereinbarungen, deren Laufzeit 2026 beginnt, auf 27,5 vH, bei Blockzeitvereinbarungen, deren Laufzeit 2027 beginnt, auf 20,0 vH und bei Blockzeitvereinbarungen, deren Laufzeit 2028 beginnt, auf 10,0 vH. Für Blockzeitvereinbarungen, deren Laufzeit ab dem 1. Jänner 2029 beginnt, gebührt keine Aufwandsabgeltung.“
  * Art 7 § 82 Abs 7 Satz 2: „Besteht der Anspruch auf Altersteilzeitgeld erst nach Beginn der Laufzeit der Blockzeitvereinbarung, so richtet sich der Aufwandsersatz nach dem Jahr des Anspruchsbeginns.“
  * Art 7 § 82 Abs 7 Satz 3: „Die Berechnung des Ober- und Unterwertes für den Lohnausgleich einschließlich Sozialversicherungsbeiträge erfolgt gemäß § 27 Abs. 2 Z 3 und Abs. 5 Satz 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2023.“
  * Art 7 § 82 Abs 7 Satz 4: „§ 27 Abs. 2 Z 3 lit. a und Abs. 5 erster Satz in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, ist auf Blockzeitvereinbarungen anzuwenden, deren Laufzeit nach dem 31. Oktober 2026 beginnt.“
  * Art 7 § 82 Abs 7 Satz 5: „Besteht der Anspruch auf Altersteilzeitgeld erst nach Beginn der Laufzeit, so richtet sich die Berechnung des Lohnausgleiches nach dem Zeitpunkt des Anspruchsbeginns.“
  * Art 7 § 82 Abs 8 Satz 1: „Abweichend von § 27 Abs. 2 Einleitungsteil in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2025 gebührt für Personen, die ihr Regelpensionsalter nach spätestens fünf Jahren vollenden, Altersteilzeitgeld für Altersteilzeitvereinbarungen, deren Laufzeit“
  * Art 7 § 82 Abs 8 Z 1: „nach Ablauf des 31. Dezember 2025 beginnt, für längstens viereinhalb Jahre;“
  * Art 7 § 82 Abs 8 Z 2: „nach Ablauf des 31. Dezember 2026 beginnt, für längstens vier Jahre;“
  * Art 7 § 82 Abs 8 Z 3: „nach Ablauf des 31. Dezember 2027 und vor dem 1. Jänner 2029 beginnt, für längstens dreieinhalb Jahre.“
  * Art 7 § 82 Abs 8 Schlussteil Satz 1: „Abweichend von § 27 Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2025 beträgt das Ausmaß der innerhalb der Rahmenfrist erforderlichen arbeitslosenversicherungspflichten Beschäftigungszeiten für Altersteilzeitvereinbarungen, deren Laufzeit nach dem 31. Dezember 2025 beginnt, 788 Wochen; nach dem 31. März 2026 beginnt, 796 Wochen; nach dem 30. Juni 2026 beginnt, 804 Wochen; nach dem 30. September 2026 beginnt, 812 Wochen; nach dem 31. Dezember 2026 beginnt, 820 Wochen; nach dem 31. März 2027 beginnt, 828 Wochen; nach dem 30. Juni 2027 beginnt, 836 Wochen; nach dem 30. September 2027 beginnt, 844 Wochen; nach dem 31. Dezember 2027 beginnt, 852 Wochen; nach dem 31. März 2028 beginnt, 860 Wochen; nach dem 30. Juni 2028 beginnt, 868 Wochen; nach dem 30. September 2028 beginnt, 876 Wochen; nach dem 31. Dezember 2028 beginnt, 884 Wochen.“
  * Art 7 § 82 Abs 8 Schlussteil Satz 2: „§ 27 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2025 ist mit der Maßgabe anzuwenden, dass die bloße Erfüllung der Anspruchsvoraussetzungen für eine der genannten Leistungen dem Bezug von Altersteilzeitgeld für den jeweils in Z 1 bis 3 genannten Zeitraum nicht schadet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §82“, mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: 0 Treffer. VwGH, Abfrage „AlVG 1977 §82“: 2 Treffer, beide gelesen:
* VwGH 2008/08/0120 (ECLI:AT:VWGH:2011:2008080120.X01): Altersteilzeitvereinbarungen sind »an sich abänderbar«; Abänderungen können nach § 27 Abs 8 zur Einstellung, Neubemessung, zum Widerruf oder zur Berichtigung samt Rückersatz führen. Das Modell prüft die Verlängerung nach Abs 4 nur als Voraussetzung (`verlaengerungen`) und modelliert die Folgen späterer Abänderungen nicht.
* VwGH 2007/08/0078 (ECLI:AT:VWGH:2007:2007080078.X02): Die Übergangsregelung des § 82 Abs 1 »setzt einen Anspruch auf Altersteilzeitgeld nach § 27 in der Fassung des BGBl. I Nr. 92/2000 voraus«, dessen Vorliegen nach § 79 Abs 73 zu beurteilen ist. Das Modell führt diesen Anspruch als Eingabe (`anspruchNachAltemRecht`); für § 79 Abs 73 siehe `AustrianLawLean.AlVG.Inkrafttreten79.atzAltesRechtErhalten`.
Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen festgestellt.** Wortlautfragen ohne eigenen Rechtssatz (nicht entschieden):
* **Kalendermonat nach Erreichung (Abs 1):** Der Satz lässt den Altersteilzeitgeldanspruch »längstens bis zum Ablauf des Kalendermonates nach Erreichung des frühestmöglichen Pensionsanfallsalters« laufen. Gemeint sein kann das Ende des Monats, in dem das Alter erreicht wird, oder das Ende des Folgemonats. Das Modell führt beide Lesarten (`Lesart`) und entscheidet nicht.
* **Überschneidende Ziffern (Abs 8 Z 1 bis 3):** Z 1 gilt für Laufzeiten »nach Ablauf des 31. Dezember 2025«, Z 2 »nach Ablauf des 31. Dezember 2026«, Z 3 »nach Ablauf des 31. Dezember 2027 und vor dem 1. Jänner 2029«. Wörtlich treffen für eine Laufzeit 2028 alle drei zu. Das Modell nimmt die jeweils spätere (spezielle) Ziffer; für Laufzeiten ab 1. Jänner 2029 nennt Z 3 eine Obergrenze, während Z 1 und Z 2 keine haben: Wörtlich treffen dort weiter Z 1 und Z 2 zu (Z 2: vier Jahre), ob Z 3 als abschließend zu lesen ist, sagt der Text nicht. Das Modell liefert dafür `Dauer.offen` (nicht „keine Aussage“).
* **Zeitraum in Abs 8 Schlussteil Satz 2:** „für den jeweils in Z 1 bis 3 genannten Zeitraum“ nennt nicht, ab wann der Zeitraum gerechnet wird; das Modell rechnet ab dem Laufzeitbeginn in Kalendermonaten auf den Tag (`erfuellungSchadetNicht`).
* **Abs 4 Satz 1 und 2 nebeneinander:** Satz 2 beginnt mit „Außerdem“; das Modell führt beide Verlängerungen als Liste (`verlaengerungen`), wenn beide Voraussetzungen vorliegen.
* **Abs 5 Satz 5, Neuantrag und Jahreszeitraum:** Das Modell zählt als verlängernde Tage nur die Tage der Unterbrechung im Zeitraum 15. März 2020 bis 31. März 2022 (`tageImCovidZeitraum`); ob der Neuantrag selbst im Zeitraum liegen muss, sagt der Text nicht und ist Eingabe.
* **Blockzeit und Anspruchsbeginn (Abs 7 Satz 4 und 5):** Satz 4 knüpft die Neufassung des § 27 an die Laufzeit nach dem 31. Oktober 2026; Satz 5 knüpft die Berechnung des Lohnausgleichs an den Anspruchsbeginn, wenn der Anspruch erst nach Laufzeitbeginn besteht. Ob Satz 5 die Laufzeitgrenze des Satzes 4 verschiebt, sagt der Text nicht; das Modell lässt diesen Fall `offen` (wie bei § 79 Abs 194). Für die Neufassung bei Anspruchsbeginn ab dem 1. November 2026 spricht, dass Satz 5 sonst wenig Inhalt hätte: Bei Laufzeit nach dem 31. Oktober 2026 gilt sie ohnehin nach Satz 4. Dagegen begrenzt Satz 4 den Anwendungsbereich ausdrücklich.
* **Zweck der Fristen in Abs 1 und 2:** Die Daten (31. März 2003, 1. Jänner 2004, 1. Jänner 2005) knüpfen an das Wirksamwerden der Vereinbarung an, nicht an den Antrag; das Modell nimmt den Tag des Wirksamwerdens als Eingabe.
* **„Ende 2023“ (Abs 6 Satz 2):** Das Modell nimmt den 31. Dezember 2023 als letzten Tag, an dem der Antrag gestellt werden kann.

## Befunde

* **Verlängerung (`abs1_beispiele`, `verlaengerung_beispiele`):** Abs 1 gilt für Vereinbarungen, die nach dem 31. März 2003 und vor dem 1. Jänner 2004 wirksam wurden; Abs 4 Satz 1 für kontinuierliche Vereinbarungen vor dem 1. Jänner 2013 mit weniger als fünf Jahren Dauer.
* **Pensionsleistungen (`entgegen_beispiele`):** Abs 2 und 3 lassen § 27 Abs 3 nicht entgegenstehen, wenn die Leistung nur auf Grund der Übergangsrechte vorliegt und nicht bezogen wird (und bei späteren Vereinbarungen die Laufzeit nach dem frühestmöglichen Stichtag festgelegt wurde).
* **COVID-19 (`covid_beispiele`):** Zeitraum 15. März 2020 bis 31. März 2022, beidseitig; die Verlängerung des Jahreszeitraums um die im Zeitraum liegenden Tage der Unterbrechung nur bei Neuantrag und festgestellter Folge der Maßnahmen (`jahreszeitraum_beispiele`).
* **Frauen und Pensionsalter (`abs6_beispiele`):** Antrag bis Ende 2023 und höchstens sechs Monate nach dem Regelpensionsalter.
* **Lohnausgleich (`lohnausgleich_fassung_beispiele`):** Abs 7 Satz 3 und 4: Fassung 2023, für den Teil des Satzes 4 bei Laufzeit nach dem 31. Oktober 2026 die Fassung 2026, im Zwischenfall offen.
* **Blockzeit (`aufwandsersatz_beispiele`, `aufwandsersatz_stufen`):** Der Anteil sinkt von 42,5 vH (2024) über 35,0, 27,5 und 20,0 auf 10,0 vH (2028); ab 2029 nichts.
* **Dauer und Wochen (`dauer_beispiele`, `wochen_beispiele`, `wochen_grenzen`, `wochen_stufen`):** 4,5, 4 und 3,5 Jahre je nach Laufzeitbeginn; 788 bis 884 Wochen in Stufen zu 8 Wochen je Quartal.

**Annahmen:** (1) Alle Tatsachen (Wirksamwerden, Antrag, Laufzeitbeginn, Bezug) sind Eingabe; „als Folge von Maßnahmen“ (Abs 5) ist eine Wertung ohne Voreinstellung. (2) Prozentsätze stehen in Promille (42,5 vH = 425), Dauern in Monaten. (3) Der Stichtag „Inkrafttreten des BGBl. I Nr. 11/2023“ in Abs 6 Satz 1 ist der 1. Jänner 2023 (§ 79 Abs 180). (4) Die Fassung des § 82 Abs 5 gilt mit den Daten des Textes; die Befristungen früherer Fassungen in § 79 sind in `AustrianLawLean.AlVG.Inkrafttreten79` erfasst.

## Mutationstest

`tools/mutiere.py`, 418 Mutanten, 394 gültig, 367 getötet, 27 überlebt, 24 ungültig (nach der Zweitlesung mit `Wertung` bei `abs2NichtEntgegen` und `Option Bool` bei `abs1Anwendbar`, `abs6Satz1` bis `abs6Satz3`; vorher mit `verlaengerungen`, `tageImCovidZeitraum`, `verlaengerterJahreszeitraumTage`, `lohnausgleichFassung`, `Dauer` und `erfuellungSchadetNicht`; `hoechstausmassMonate` ist entfallen). Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer. Die 27 Überlebenden sind äquivalent:
* 20 Mutanten setzen in einem Datumsliteral einen Tag oder Monat außerhalb des Kalenders (zum Beispiel `d 2003 3 32`, `d 2028 13 31`, `d 2005 0 1`, `d 2004 1 0`, `d 2013 0 1`): Zwischen dem gültigen Tag und dem mutierten Wert liegt kein gültiges Datum, die Vergleiche (`Datum.lt`, `Datum.le`) liefern für alle gültigen Eingaben dasselbe Ergebnis.
* 3 Mutanten ändern den Tag im Datum `⟨jahr, monat, 1⟩` in `monatsletzter` und `abs1LetzterTag`: Das Monatsende hängt nur vom Monat ab, nicht vom Tag.
* `massgeblichesJahr` (`lt` durch `le`) und `aufwandsersatzPromille` (Argumente von `massgeblichesJahr` vertauscht): Es ist das Jahr des späteren der beiden Tage; bei gleichem Tag ist das Jahr gleich.
* `aufwandsersatzPromille` (`2029 ≤ j` durch `2028 ≤ j`): Die Jahre 2024 bis 2028 sind in den Zweigen davor erfasst, der Zweig wird nie mit 2028 erreicht.
* `neueBerechnungBlockzeit` (Bedingung `neuesRechtBlockzeit` durch `imCovidZeitraum`): Der erste Zweig wiederholt nur den Fall `ja` von `neueBerechnung194`; er bleibt für die Lesbarkeit entlang Abs 7 Satz 4 und 5 stehen.
Der Mutant `covidSchadetNicht` (`le` durch `lt`) wird durch das Beispiel mit gleichem Anfangs- und Endtag getötet.

## Nicht modelliert

* @nicht-modelliert art7p82/abs4/satz3: Verweisung, dass im Übrigen die zuvor geltenden Regelungen weitergelten; keine eigene Rechenregel, die Regeln stehen in § 27.
* @nicht-modelliert art7p82/abs5/satz6: Satz 6 sagt nur, dass sich das Höchstausmaß der Altersteilzeit durch Satz 5 nicht erhöht; das Höchstausmaß steht in § 27 Abs 2 Z 2 und 3 (nicht in § 82), eine eigene Rechenregel besteht nicht (die Unveränderlichkeit wäre nur eine Identität).
* @nicht-modelliert art7p82/abs5/satz4: Vorrangklausel (entgegenstehende Bestimmungen der §§ 27, 27a und 28 bleiben außer Betracht); die Wirkung ist in den Regeln zu Satz 1 bis 3 und 5 enthalten, eigene Rechenregel gibt es nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 82 AlVG (Übergang Altersteilzeitgeld, Wochen- und Dauerstufen), VwGH 2007/08/0078, 2008/08/0120 | `abs1_beispiele`, `entgegen_beispiele`, `verlaengerung_beispiele`, `covid_beispiele`, `jahreszeitraum_beispiele`, `abs6_beispiele`

namespace AustrianLawLean.AlVG.Altersteilzeit82

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Inkrafttreten79 (d)

/-! ## Abs 1: Verlängerung der Vereinbarung wegen höheren Pensionsalters -/

/-- Wann endet der Anspruch nach Abs 1 („Ablauf des Kalendermonates nach Erreichung“)? Die Lesart ist ungeklärt (siehe Spannungen). -/
inductive Lesart where
  /-- Ende des Kalendermonats, in dem das frühestmögliche Pensionsanfallsalter erreicht wird. -/
  | erreichungsmonat
  /-- Ende des auf die Erreichung folgenden Kalendermonats. -/
  | folgemonat
  deriving DecidableEq, Repr

/-- Der letzte Tag des Kalendermonats, in dem `tag` liegt. -/
def monatsletzter (tag : Datum) : Datum := Datum.vortag (Datum.plusMonate ⟨tag.jahr, tag.monat, 1⟩ 1)

/-- Abs 1 AlVG: Altersteilzeitgeld gebührt bei Verlängerung längstens bis zum Ablauf des Kalendermonates nach Erreichung des frühestmöglichen Pensionsanfallsalters (der Tag, an dem das Alter erreicht
    wird, ist `erreicht`). Das Ergebnis ist der letzte Tag des Anspruchs nach der gewählten Lesart.
    @key art7p82/abs1 -/
def abs1LetzterTag (l : Lesart) (erreicht : Datum) : Datum :=
  match l with
  | .erreichungsmonat => monatsletzter erreicht
  | .folgemonat => monatsletzter (Datum.plusMonate ⟨erreicht.jahr, erreicht.monat, 1⟩ 1)

/-- **Satz (Beispiele, Monatsende):** Der 10. 2. 2028 (Schaltjahr) hat den 29. 2. als Monatsletzten, der 1. 2. 2027 den 28. 2.; der 31. 12. 2026 und der 1. 1. 2026 enden am 31. 12. 2026 beziehungsweise 31. 1. 2026. -/
theorem monatsletzter_beispiele :
    monatsletzter (d 2028 2 10) = d 2028 2 29 ∧ monatsletzter (d 2027 2 1) = d 2027 2 28 ∧ monatsletzter (d 2026 12 31) = d 2026 12 31 ∧
    monatsletzter (d 2026 1 1) = d 2026 1 31 ∧ monatsletzter (d 2026 4 30) = d 2026 4 30 := by
  decide

/-- Abs 1: Die Vereinbarung wurde nach dem 31. März 2003 und vor dem 1. Jänner 2004 wirksam, der Arbeitgeber hat Anspruch nach § 27 in der Fassung BGBl. I Nr. 92/2000
    (`anspruchNachAltemRecht`), die Person kann wegen des höheren Mindestalters nicht mit dem Ende in Pension gehen (`nichtInPension`) und die übrigen Voraussetzungen sind erfüllt. `some true`: Abs 1 gilt; `none`: Abs 1 sagt nichts (nicht: gilt nicht). -/
def abs1Anwendbar (wirksam : Datum) (anspruchNachAltemRecht nichtInPension uebrigeErfuellt : Bool) : Option Bool :=
  if Datum.lt (d 2003 3 31) wirksam && Datum.lt wirksam (d 2004 1 1) && anspruchNachAltemRecht && nichtInPension && uebrigeErfuellt then some true else none

/-- **Satz (Beispiele, beidseitig):** Wirksam am 31. 3. 2003 nicht, am 1. 4. 2003 ja; am 31. 12. 2003 ja, am 1. 1. 2004 nicht; Lesarten für das Erreichen am 15. 6. 2026 (30. 6. und 31. 7. 2026), am 31. 12. 2026 (31. 12. 2026 und 31. 1. 2027). -/
theorem abs1_beispiele :
    abs1Anwendbar (d 2003 3 31) true true true = none ∧ abs1Anwendbar (d 2003 4 1) true true true = some true ∧
    abs1Anwendbar (d 2003 12 31) true true true = some true ∧ abs1Anwendbar (d 2004 1 1) true true true = none ∧
    abs1Anwendbar (d 2003 6 1) false true true = none ∧
    abs1LetzterTag .erreichungsmonat (d 2026 6 15) = d 2026 6 30 ∧ abs1LetzterTag .folgemonat (d 2026 6 15) = d 2026 7 31 ∧
    abs1LetzterTag .erreichungsmonat (d 2026 12 31) = d 2026 12 31 ∧ abs1LetzterTag .folgemonat (d 2026 12 31) = d 2027 1 31 := by
  decide

/-! ## Abs 2 und 3: § 27 Abs 3 steht dem Anspruch nicht entgegen -/

/-- Abs 2 AlVG: Liegen die Anspruchsvoraussetzungen für eine Pensionsleistung nur auf Grund der genannten Übergangsrechte vor (`nurUebergangsrecht`) und wird sie nicht bezogen, steht § 27 Abs 3
    dem Anspruch nicht entgegen: bei einer Vereinbarung, die vor dem 1. Jänner 2005 wirksam wurde (Satz 1, hinreichend: `ja`); bei später wirksamen gilt das „nur dann, wenn“ das Ende der Laufzeit nach dem
    zum Abschluss bestehenden voraussichtlichen frühestmöglichen Pensionsstichtag festgelegt wurde (`laufzeitNachStichtag`, Satz 2): ohne diese Bedingung `nein`; mit ihr nur `offen`, weil die Bedingung notwendig,
    nicht als hinreichend bezeichnet ist (die übrigen Voraussetzungen des Satzes 1 gelten weiter). Fehlen die Voraussetzungen des Satzes 1 (`nurUebergangsrecht`, nicht bezogen), sagt Abs 2 nichts (`offen`).
    @key art7p82/abs2/satz1
    @key art7p82/abs2/satz2 -/
def abs2NichtEntgegen (nurUebergangsrecht bezogen : Bool) (wirksam : Datum) (laufzeitNachStichtag : Bool) : Wertung :=
  if !(nurUebergangsrecht && !bezogen) then .offen
  else if Datum.lt wirksam (d 2005 1 1) then .ja
  else if laufzeitNachStichtag then .offen
  else .nein

/-- Abs 3 AlVG: Liegen die Voraussetzungen für eine Korridor- oder Schwerarbeitspension nach § 4 Abs 2 oder 3 APG vor, wird sie nicht bezogen und wurde das Ende der Laufzeit nach dem zum Abschluss
    bestehenden voraussichtlichen frühestmöglichen Pensionsstichtag festgelegt, steht § 27 Abs 3 dem Anspruch nicht entgegen; sonst sagt Abs 3 nichts (`none`).
    @key art7p82/abs3 -/
def abs3NichtEntgegen (korridorOderSchwerarbeit bezogen laufzeitNachStichtag : Bool) : Option Bool :=
  if korridorOderSchwerarbeit && !bezogen && laufzeitNachStichtag then some true else none

/-- **Satz (Beispiele, beidseitig):** Abs 2: wirksam am 31. 12. 2004 `ja`; am 1. 1. 2005 ohne die Bedingung des Satzes 2 `nein`, mit ihr nur `offen`; bei Bezug oder ohne die Übergangsrechte `offen`. Abs 3: alle drei Voraussetzungen nötig. -/
theorem entgegen_beispiele :
    abs2NichtEntgegen true false (d 2004 12 31) false = .ja ∧ abs2NichtEntgegen true false (d 2005 1 1) false = .nein ∧
    abs2NichtEntgegen true false (d 2005 1 1) true = .offen ∧ abs2NichtEntgegen true true (d 2004 1 1) true = .offen ∧
    abs2NichtEntgegen false false (d 2004 1 1) true = .offen ∧
    abs3NichtEntgegen true false true = some true ∧ abs3NichtEntgegen true false false = none ∧ abs3NichtEntgegen true true true = none ∧
    abs3NichtEntgegen false false true = none := by
  decide


/-! ## Abs 4: Verlängerung kontinuierlicher Vereinbarungen -/

/-- Die Verlängerungen, die Abs 4 zulässt. -/
inductive Verlaengerung where
  /-- Verlängerung auf bis zu fünf Jahre (Satz 1). -/
  | bisFuenfJahre
  /-- Verlängerung bis zum frühestmöglichen Pensionsantritt (Satz 2). -/
  | bisFruehestmoeglichenPensionsantritt
  deriving DecidableEq, Repr

/-- Abs 4 Satz 1 und 2 AlVG: Satz 1: Kontinuierliche Vereinbarungen, die vor dem 1. Jänner 2013 wirksam geworden sind und kürzer als fünf Jahre dauern (Dauer in Monaten unter 60), können auf bis zu fünf Jahre
    (60 Monate) verlängert werden. Satz 2 („außerdem“): Vereinbarungen können bis zum frühestmöglichen Pensionsantritt verlängert werden, wenn sich der Pensionsstichtag auf Grund von Änderungen im
    Pensionsrecht nach hinten verschiebt (`spaeterStichtag`). Das Ergebnis führt alle zulässigen Verlängerungen (beide Sätze gelten nebeneinander); die leere Liste: Abs 4 lässt keine Verlängerung zu
    (nicht: sie ist verboten).
    @key art7p82/abs4/satz1
    @key art7p82/abs4/satz2 -/
def verlaengerungen (kontinuierlich : Bool) (wirksam : Datum) (dauerMonate : Nat) (spaeterStichtag : Bool) : List Verlaengerung :=
  (if kontinuierlich && Datum.lt wirksam (d 2013 1 1) && dauerMonate < 60 then [.bisFuenfJahre] else []) ++
  (if spaeterStichtag then [.bisFruehestmoeglichenPensionsantritt] else [])

/-- **Satz (Beispiele, beidseitig, auch beide Sätze zugleich):** 59 Monate, wirksam am 31. 12. 2012: bis fünf Jahre; 60 Monate oder wirksam ab 1. 1. 2013: Satz 1 nicht (Satz 2 nur bei späterem Stichtag); trifft
    beides zu, sind beide Verlängerungen zulässig (Satz 2 geht weiter als Satz 1). -/
theorem verlaengerung_beispiele :
    verlaengerungen true (d 2012 12 31) 59 false = [.bisFuenfJahre] ∧ verlaengerungen true (d 2012 12 31) 60 false = [] ∧
    verlaengerungen true (d 2013 1 1) 59 false = [] ∧ verlaengerungen true (d 2013 1 1) 59 true = [.bisFruehestmoeglichenPensionsantritt] ∧
    verlaengerungen false (d 2012 12 31) 59 false = [] ∧
    verlaengerungen true (d 2012 12 31) 59 true = [.bisFuenfJahre, .bisFruehestmoeglichenPensionsantritt] ∧
    verlaengerungen false (d 2012 12 31) 59 true = [.bisFruehestmoeglichenPensionsantritt] := by
  decide

/-! ## Abs 5: Maßnahmen gegen die Verbreitung von COVID-19 -/

/-- Der erste Tag des Zeitraums nach Abs 5 (15. März 2020). -/
def covidBeginn : Datum := d 2020 3 15

/-- Der letzte Tag des Zeitraums nach Abs 5 (31. März 2022). -/
def covidEnde : Datum := d 2022 3 31

/-- Liegt der Tag im Zeitraum des Abs 5? -/
def imCovidZeitraum (tag : Datum) : Bool := Datum.le covidBeginn tag && Datum.le tag covidEnde

/-- Abs 5 Satz 1 AlVG: Unterbrechungen des Dienstverhältnisses und Änderungen der verkürzten Normalarbeitszeit zwischen dem 15. März 2020 und längstens dem 31. März 2022 schaden der Altersteilzeit
    nicht, wenn sie die Folge von Maßnahmen zur Verhinderung der Verbreitung von COVID-19 sind (`folgeVonMassnahmen`, Wertung) und das Dienstverhältnis danach entsprechend fortgesetzt wird. `ja`:
    schadet nicht; `nein`: Abs 5 greift nicht ein; `offen`: von der Wertung abhängig.
    @key art7p82/abs5/satz1 -/
def covidSchadetNicht (von bis : Datum) (folgeVonMassnahmen : Wertung) (fortgesetzt : Bool) : Wertung :=
  if imCovidZeitraum von && imCovidZeitraum bis && Datum.le von bis && fortgesetzt then folgeVonMassnahmen else .nein

/-- Abs 5 Satz 2 und 3: Im Zeitraum ist die Einstellung einer Ersatzarbeitskraft nicht verpflichtend (Satz 2), und Abweichungen führen zu keiner Änderung des Altersteilzeitmodells (Satz 3); außerhalb
    des Zeitraums sagt Abs 5 nichts (`none`).
    @key art7p82/abs5/satz2
    @key art7p82/abs5/satz3 -/
def ersatzarbeitskraftPflicht (tag : Datum) : Option Bool := if imCovidZeitraum tag then some false else none

/-- Die Tage, an denen ein Zeitraum von `von` bis `bis` (beide eingeschlossen) im COVID-Zeitraum des Abs 5 (15. März 2020 bis 31. März 2022) liegt. -/
def tageImCovidZeitraum (von bis : Datum) : Nat :=
  let lo := max von.toTag covidBeginn.toTag
  let hi := min bis.toTag covidEnde.toTag
  if lo ≤ hi then hi + 1 - lo else 0

/-- Abs 5 Satz 5 AlVG: Bei Neuanträgen auf Altersteilzeitgeld bleiben Unterbrechungen oder Reduzierungen der Normalarbeitszeit infolge der COVID-19-Maßnahmen im Zeitraum unberücksichtigt; der in § 27
    Abs 2 Z 2 und 3 bestimmte Jahreszeitraum (oder kürzer bei Beschäftigung in einem neuen Betrieb, `basisTage`) verlängert sich um den Zeitraum der unterbrochenen oder reduzierten Normalarbeitszeit (in
    Tagen, soweit er im COVID-Zeitraum liegt). `some n`: der verlängerte Jahreszeitraum in Tagen (Neuantrag und die Unterbrechung ist Folge der Maßnahmen); `none`: Satz 5 verlängert nicht
    (kein Neuantrag) oder ist nicht festgestellt (die Wertung `folgeVonMassnahmen` ist `nein` oder `offen`).
    @key art7p82/abs5/satz5 -/
def verlaengerterJahreszeitraumTage (neuantrag : Bool) (folgeVonMassnahmen : Wertung) (basisTage : Nat) (unterbrechungVon unterbrechungBis : Datum) : Option Nat :=
  if neuantrag && folgeVonMassnahmen == .ja then some (basisTage + tageImCovidZeitraum unterbrechungVon unterbrechungBis) else none

/-- **Satz (Beispiele, beidseitig):** Zeitraum: 14. 3. 2020 nicht, 15. 3. 2020 ja; 31. 3. 2022 ja, 1. 4. 2022 nicht; die Wertung bleibt, wenn alle Bedingungen erfüllt sind (`ja`, `offen`), sonst `nein`. -/
theorem covid_beispiele :
    imCovidZeitraum (d 2020 3 14) = false ∧ imCovidZeitraum (d 2020 3 15) = true ∧ imCovidZeitraum (d 2022 3 31) = true ∧ imCovidZeitraum (d 2022 4 1) = false ∧
    covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .ja true = .ja ∧ covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .offen true = .offen ∧
    covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .ja false = .nein ∧ covidSchadetNicht (d 2020 3 1) (d 2020 6 30) .ja true = .nein ∧
    covidSchadetNicht (d 2022 3 1) (d 2022 4 1) .ja true = .nein ∧ covidSchadetNicht (d 2020 4 1) (d 2020 4 1) .ja true = .ja ∧
    ersatzarbeitskraftPflicht (d 2021 1 1) = some false ∧ ersatzarbeitskraftPflicht (d 2022 4 1) = none := by
  decide

/-- **Satz (Jahreszeitraum, beidseitig):** Neuantrag, 365 Tage und Unterbrechung vom 15. 3. bis 14. 5. 2020 (61 Tage): 426 Tage; beginnt die Unterbrechung vor dem COVID-Zeitraum (1. 3. 2020), zählen nur die Tage ab
    dem 15. 3. (61 Tage), endet sie danach (1. 3. bis 31. 5. 2022), nur die Tage bis zum 31. 3. (31 Tage, also 396); liegt sie außerhalb (2019), bleibt es bei 365; im neuen Betrieb mit kürzerem Jahreszeitraum
    (200 Tage) 261; ohne Neuantrag, bei `nein` oder `offen` keine Verlängerung. -/
theorem jahreszeitraum_beispiele :
    verlaengerterJahreszeitraumTage true .ja 365 (d 2020 3 15) (d 2020 5 14) = some 426 ∧
    verlaengerterJahreszeitraumTage true .ja 365 (d 2020 3 1) (d 2020 5 14) = some 426 ∧
    verlaengerterJahreszeitraumTage true .ja 365 (d 2022 3 1) (d 2022 5 31) = some 396 ∧
    verlaengerterJahreszeitraumTage true .ja 365 (d 2019 3 1) (d 2019 5 31) = some 365 ∧
    verlaengerterJahreszeitraumTage true .ja 200 (d 2020 3 15) (d 2020 5 14) = some 261 ∧
    verlaengerterJahreszeitraumTage false .ja 365 (d 2020 3 15) (d 2020 5 14) = none ∧
    verlaengerterJahreszeitraumTage true .nein 365 (d 2020 3 15) (d 2020 5 14) = none ∧
    verlaengerterJahreszeitraumTage true .offen 365 (d 2020 3 15) (d 2020 5 14) = none ∧
    tageImCovidZeitraum (d 2020 3 14) (d 2020 3 14) = 0 ∧ tageImCovidZeitraum (d 2020 3 15) (d 2020 3 15) = 1 ∧
    tageImCovidZeitraum (d 2022 3 31) (d 2022 4 5) = 1 ∧ tageImCovidZeitraum (d 2022 4 1) (d 2022 4 5) = 0 := by
  decide +kernel

/-! ## Abs 6: Pensionsantrittsalter und Frauen -/

/-- Abs 6 Satz 1 AlVG: Vereinbarungen, bei denen sich durch BGBl. I Nr. 11/2023 ein früheres Pensionsantrittsalter ergibt, können wie bewilligt fortgeführt oder früher beendet werden, wenn sie vor dem
    Inkrafttreten (1. Jänner 2023, Annahme 3) bewilligt wurden.
    @key art7p82/abs6/satz1 -/
def abs6Satz1 (bewilligt : Datum) (fruehereresPensionsalter : Bool) : Option Bool :=
  if fruehereresPensionsalter && Datum.lt bewilligt (d 2023 1 1) then some true else none

/-- Abs 6 Satz 2 AlVG: Vereinbarungen mit weiblichen Versicherten, für die bis spätestens Ende 2023 ein Antrag gestellt wird, können einen Zeitraum von höchstens sechs Monaten nach Vollendung des
    Regelpensionsalters umfassen. `vollendung`: Tag der Vollendung des Regelpensionsalters, `ende`: Ende der Vereinbarung; die sechs Monate enden mit dem
    Ablauf des entsprechenden Tages (ein Zeitraum, ein freier Tag verschiebt nichts).
    @key art7p82/abs6/satz2 -/
def abs6Satz2 (weiblich : Bool) (antrag vollendung ende : Datum) : Option Bool :=
  if weiblich && Datum.le antrag (d 2023 12 31) && Datum.le ende (Datum.plusMonate vollendung 6) then some true else none

/-- Abs 6 Satz 3 AlVG: Entgegenstehende Bestimmungen des § 27 sind für diese Vereinbarungen unbeachtlich, sofern die höchstmögliche Bezugsdauer von fünf Jahren (60 Monate) nicht überschritten
    wird und keine der in § 27 Abs 3 genannten Versicherungsleistungen bezogen wird.
    @key art7p82/abs6/satz3 -/
def abs6Satz3 (bezugsdauerMonate : Nat) (versicherungsleistungBezogen : Bool) : Option Bool :=
  if bezugsdauerMonate ≤ 60 && !versicherungsleistungBezogen then some true else none

/-- **Satz (Beispiele, beidseitig):** Satz 1: bewilligt am 31. 12. 2022 `some true`, am 1. 1. 2023 keine Aussage (`none`). Satz 2: Antrag am 31. 12. 2023 `some true`, am 1. 1. 2024 keine Aussage; Ende am Tag sechs Monate nach der Vollendung ja, einen Tag später keine Aussage; für Männer sagt der Satz nichts. Satz 3: 60 Monate `some true`, 61 keine Aussage. -/
theorem abs6_beispiele :
    abs6Satz1 (d 2022 12 31) true = some true ∧ abs6Satz1 (d 2023 1 1) true = none ∧
    abs6Satz2 true (d 2023 12 31) (d 2023 1 15) (d 2023 7 15) = some true ∧ abs6Satz2 true (d 2024 1 1) (d 2023 1 15) (d 2023 7 15) = none ∧
    abs6Satz2 true (d 2023 12 31) (d 2023 1 15) (d 2023 7 16) = none ∧ abs6Satz2 false (d 2023 12 31) (d 2023 1 15) (d 2023 7 15) = none ∧
    abs6Satz3 60 false = some true ∧ abs6Satz3 61 false = none ∧ abs6Satz3 60 true = none := by
  decide

/-! ## Abs 7: Blockzeitvereinbarungen -/

/-- Das Jahr, nach dem sich der Aufwandsersatz bei Blockzeitvereinbarungen richtet: das Jahr des Laufzeitbeginns, bei später beginnendem Anspruch das Jahr des Anspruchsbeginns (Satz 2). -/
def massgeblichesJahr (laufzeitBeginn anspruchsBeginn : Datum) : Nat :=
  if Datum.lt laufzeitBeginn anspruchsBeginn then anspruchsBeginn.jahr else laufzeitBeginn.jahr

/-- Abs 7 Satz 1 und 2 AlVG: Der abzugeltende Anteil der Aufwendungen bei Blockzeitvereinbarungen in Promille (42,5 vH = 425): Laufzeit 2024 425 (nur wenn der Antrag nach dem 12. September 2023 bei der
    regionalen Geschäftsstelle eingelangt ist), 2025 350, 2026 275, 2027 200, 2028 100; ab 1. Jänner 2029 keine Aufwandsabgeltung (0). `none`: Abs 7 nennt für den Fall nichts (keine Blockzeit,
    Jahr vor 2024, Laufzeit 2024 mit früherem Antrag).
    @key art7p82/abs7/satz1
    @key art7p82/abs7/satz2 -/
def aufwandsersatzPromille (blockzeit : Bool) (laufzeitBeginn anspruchsBeginn antragEingelangt : Datum) : Option Nat :=
  if !blockzeit then none
  else
    match massgeblichesJahr laufzeitBeginn anspruchsBeginn with
    | 2024 => if Datum.lt (d 2023 9 12) antragEingelangt then some 425 else none
    | 2025 => some 350
    | 2026 => some 275
    | 2027 => some 200
    | 2028 => some 100
    | j => if 2029 ≤ j then some 0 else none

/-- **Satz (Beispiele, beidseitig):** 2024 mit Antrag am 12. 9. 2023 keine Aussage, am 13. 9. 2023 425; Laufzeit am 31. 12. 2023 keine Aussage, am 1. 1. 2024 425; 31. 12. 2028 100, 1. 1. 2029 null; Anspruch
    erst im Folgejahr zählt das Jahr des Anspruchs; ohne Blockzeit nichts. -/
theorem aufwandsersatz_beispiele :
    aufwandsersatzPromille true (d 2024 3 1) (d 2024 3 1) (d 2023 9 12) = none ∧ aufwandsersatzPromille true (d 2024 3 1) (d 2024 3 1) (d 2023 9 13) = some 425 ∧
    aufwandsersatzPromille true (d 2023 12 31) (d 2023 12 31) (d 2023 9 13) = none ∧ aufwandsersatzPromille true (d 2024 1 1) (d 2024 1 1) (d 2023 9 13) = some 425 ∧
    aufwandsersatzPromille true (d 2025 7 1) (d 2025 7 1) (d 2025 1 1) = some 350 ∧ aufwandsersatzPromille true (d 2027 7 1) (d 2027 7 1) (d 2027 1 1) = some 200 ∧
    aufwandsersatzPromille true (d 2028 12 31) (d 2028 12 31) (d 2028 1 1) = some 100 ∧ aufwandsersatzPromille true (d 2029 1 1) (d 2029 1 1) (d 2028 1 1) = some 0 ∧
    aufwandsersatzPromille true (d 2025 11 1) (d 2026 2 1) (d 2025 1 1) = some 275 ∧ aufwandsersatzPromille false (d 2025 11 1) (d 2025 11 1) (d 2025 1 1) = none := by
  decide

/-- **Satz (Stufen):** Die Sätze 2025 bis 2028 (Laufzeit am 1. Jänner des Jahres) fallen streng. -/
theorem aufwandsersatz_stufen :
    (aufwandsersatzPromille true (d 2025 1 1) (d 2025 1 1) (d 2023 9 13)).bind (fun a =>
      (aufwandsersatzPromille true (d 2026 1 1) (d 2026 1 1) (d 2023 9 13)).bind (fun b =>
        (aufwandsersatzPromille true (d 2027 1 1) (d 2027 1 1) (d 2023 9 13)).bind (fun c =>
          (aufwandsersatzPromille true (d 2028 1 1) (d 2028 1 1) (d 2023 9 13)).map (fun e => decide (a > b ∧ b > c ∧ c > e))))) = some true := by
  decide

/-- Abs 7 Satz 4 AlVG: Die Neufassung von § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz ist auf Blockzeitvereinbarungen anzuwenden, deren Laufzeit nach dem 31. Oktober 2026 beginnt.
    @key art7p82/abs7/satz4 -/
def neuesRechtBlockzeit (laufzeitBeginn : Datum) : Bool := Datum.lt (d 2026 10 31) laufzeitBeginn

/-- Abs 7 Satz 5 AlVG: Besteht der Anspruch erst nach Beginn der Laufzeit, richtet sich die Berechnung des Lohnausgleiches nach dem Zeitpunkt des Anspruchsbeginns; dieselbe offene Frage wie bei
    § 79 Abs 194 (`AustrianLawLean.AlVG.Inkrafttreten79.neueBerechnung194`).
    @key art7p82/abs7/satz5 -/
def neueBerechnungBlockzeit (laufzeitBeginn anspruchsBeginn : Datum) : Wertung :=
  if neuesRechtBlockzeit laufzeitBeginn then .ja
  else AustrianLawLean.AlVG.Inkrafttreten79.neueBerechnung194 laufzeitBeginn anspruchsBeginn

/-- **Satz (Beispiele, beidseitig):** Laufzeit am 31. 10. 2026 nicht, am 1. 11. 2026 ja; bei späterem Anspruchsbeginn ab 1. 11. 2026 bleibt es offen. -/
theorem blockzeit_beispiele :
    neuesRechtBlockzeit (d 2026 10 31) = false ∧ neuesRechtBlockzeit (d 2026 11 1) = true ∧
    neueBerechnungBlockzeit (d 2026 10 1) (d 2026 10 15) = .nein ∧ neueBerechnungBlockzeit (d 2026 10 1) (d 2026 11 1) = .offen ∧
    neueBerechnungBlockzeit (d 2026 11 1) (d 2026 11 1) = .ja := by
  decide

/-- Die Fassung des § 27, nach der sich die Berechnung des Lohnausgleichs richtet. -/
inductive LohnausgleichFassung where
  /-- § 27 in der Fassung BGBl. I Nr. 118/2023 (Abs 7 Satz 3). -/
  | bgbl118_2023
  /-- § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz in der Fassung BGBl. I Nr. 62/2026 (Abs 7 Satz 4). -/
  | bgbl62_2026
  deriving DecidableEq, Repr

/-- Die Teile der Berechnung des Ober- und Unterwerts, auf die sich Satz 3 und Satz 4 unterschiedlich beziehen. -/
inductive Berechnungsteil where
  /-- § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz (Satz 4: Neufassung 2026 möglich). -/
  | z3litAUndAbs5Satz1
  /-- Die übrige Berechnung (Satz 3: Fassung 2023). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Abs 7 Satz 3 AlVG: Die Berechnung des Ober- und Unterwerts des Lohnausgleichs (einschließlich Sozialversicherungsbeiträge) erfolgt nach § 27 Abs 2 Z 3 und Abs 5 Satz 1 und 2 in der Fassung BGBl. I Nr. 118/2023;
    für den Teil des Satzes 4 (Z 3 lit a und Abs 5 erster Satz) gilt bei Laufzeit nach dem 31. Oktober 2026 die Fassung BGBl. I Nr. 62/2026. `none`: nicht festgelegt (keine Blockzeit, oder der Fall zwischen
    Satz 4 und 5 ist `offen`).
    @key art7p82/abs7/satz3 -/
def lohnausgleichFassung (blockzeit : Bool) (teil : Berechnungsteil) (laufzeitBeginn anspruchsBeginn : Datum) : Option LohnausgleichFassung :=
  if !blockzeit then none
  else
    match teil with
    | .uebrige => some .bgbl118_2023
    | .z3litAUndAbs5Satz1 =>
      match neueBerechnungBlockzeit laufzeitBeginn anspruchsBeginn with
      | .nein => some .bgbl118_2023
      | .ja => some .bgbl62_2026
      | .offen => none

/-- **Satz (Beispiele, alle Ausgänge):** Die übrige Berechnung folgt immer der Fassung 2023; der Teil des Satzes 4 bis 31. 10. 2026 der Fassung 2023, ab 1. 11. 2026 der Fassung 2026, im Zwischenfall (Laufzeit davor,
    Anspruch ab 1. 11. 2026) keine Festlegung; ohne Blockzeit nichts. -/
theorem lohnausgleich_fassung_beispiele :
    lohnausgleichFassung true .uebrige (d 2027 1 1) (d 2027 1 1) = some .bgbl118_2023 ∧
    lohnausgleichFassung true .z3litAUndAbs5Satz1 (d 2026 10 31) (d 2026 10 31) = some .bgbl118_2023 ∧
    lohnausgleichFassung true .z3litAUndAbs5Satz1 (d 2026 11 1) (d 2026 11 1) = some .bgbl62_2026 ∧
    lohnausgleichFassung true .z3litAUndAbs5Satz1 (d 2026 10 1) (d 2026 11 1) = none ∧
    lohnausgleichFassung false .uebrige (d 2027 1 1) (d 2027 1 1) = none := by
  decide

/-! ## Abs 8: Regelpensionsalter in fünf Jahren -/

/-- Die Höchstdauer nach Abs 8 Satz 1. -/
inductive Dauer where
  /-- Höchstens so viele Halbjahre (9 = viereinhalb Jahre). -/
  | halbjahre (n : Nat)
  /-- Der Text lässt die Dauer offen (Laufzeit ab 1. Jänner 2029, siehe Spannungen). -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 8 Satz 1 Z 1 bis 3 AlVG: Für Personen, die ihr Regelpensionsalter nach spätestens fünf Jahren vollenden, gebührt Altersteilzeitgeld für Vereinbarungen, deren Laufzeit nach Ablauf des 31. Dezember 2025
    beginnt, für längstens viereinhalb Jahre (9 Halbjahre), nach Ablauf des 31. Dezember 2026 für vier Jahre (8) und nach Ablauf des 31. Dezember 2027 und vor dem 1. Jänner 2029 für dreieinhalb Jahre (7).
    `some (.halbjahre n)`: höchstens `n` Halbjahre; `some .offen`: Laufzeit ab 1. 1. 2029, wörtlich treffen Z 1 und Z 2 (ohne Obergrenze) weiter zu, Z 3 gilt nur vor 2029 (siehe Spannungen); `none`: Abs 8
    trifft keine Aussage (Laufzeit bis 31. 12. 2025 oder Regelpensionsalter später als in fünf Jahren).
    @key art7p82/abs8/satz1
    @key art7p82/abs8/z1
    @key art7p82/abs8/z2
    @key art7p82/abs8/z3 -/
def hoechstdauerHalbjahre (regelpensionsalterBinnenFuenfJahren : Bool) (laufzeitBeginn : Datum) : Option Dauer :=
  if !regelpensionsalterBinnenFuenfJahren then none
  else if Datum.lt (d 2028 12 31) laufzeitBeginn then some .offen
  else if Datum.lt (d 2027 12 31) laufzeitBeginn then some (.halbjahre 7)
  else if Datum.lt (d 2026 12 31) laufzeitBeginn then some (.halbjahre 8)
  else if Datum.lt (d 2025 12 31) laufzeitBeginn then some (.halbjahre 9)
  else none

/-- **Satz (Beispiele, beidseitig an jeder Grenze):** 31. 12. 2025 keine Aussage, 1. 1. 2026 4,5 Jahre; 31. 12. 2026 4,5, 1. 1. 2027 4 Jahre; 31. 12. 2027 4, 1. 1. 2028 3,5 Jahre; 31. 12. 2028 3,5, 1. 1. 2029 offen (auch
    später); bei späterem Regelpensionsalter keine Aussage. -/
theorem dauer_beispiele :
    hoechstdauerHalbjahre true (d 2025 12 31) = none ∧ hoechstdauerHalbjahre true (d 2026 1 1) = some (.halbjahre 9) ∧
    hoechstdauerHalbjahre true (d 2026 12 31) = some (.halbjahre 9) ∧ hoechstdauerHalbjahre true (d 2027 1 1) = some (.halbjahre 8) ∧
    hoechstdauerHalbjahre true (d 2027 12 31) = some (.halbjahre 8) ∧ hoechstdauerHalbjahre true (d 2028 1 1) = some (.halbjahre 7) ∧
    hoechstdauerHalbjahre true (d 2028 12 31) = some (.halbjahre 7) ∧ hoechstdauerHalbjahre true (d 2029 1 1) = some .offen ∧
    hoechstdauerHalbjahre true (d 2035 1 1) = some .offen ∧ hoechstdauerHalbjahre false (d 2026 6 1) = none := by
  decide

/-- Die Tabelle des Abs 8 (Schlussteil, Satz 1): Laufzeit nach Ablauf des Tages: erforderliche Wochen. -/
def wochenTabelle : List (Datum × Nat) :=
  [ (d 2025 12 31, 788), (d 2026 3 31, 796), (d 2026 6 30, 804), (d 2026 9 30, 812), (d 2026 12 31, 820), (d 2027 3 31, 828), (d 2027 6 30, 836),
    (d 2027 9 30, 844), (d 2027 12 31, 852), (d 2028 3 31, 860), (d 2028 6 30, 868), (d 2028 9 30, 876), (d 2028 12 31, 884) ]

/-- Abs 8 Schlussteil Satz 1 AlVG: Das Ausmaß der innerhalb der Rahmenfrist erforderlichen arbeitslosenversicherungspflichtigen Beschäftigungszeiten beträgt für Vereinbarungen, deren Laufzeit nach dem
    31. Dezember 2025 beginnt, 788 Wochen, und steigt je Quartal um 8 Wochen bis 884 Wochen für Laufzeiten nach dem 31. Dezember 2028. Es gilt die letzte Zeile, deren Tag vor dem Laufzeitbeginn liegt;
    `none`: Laufzeit bis 31. 12. 2025, keine Aussage.
    @key art7p82/abs8/s1/satz1 -/
def wochenErforderlich (laufzeitBeginn : Datum) : Option Nat :=
  ((wochenTabelle.filter (fun z => Datum.lt z.1 laufzeitBeginn)).getLast?).map (fun z => z.2)

/-- Abs 8 Schlussteil Satz 2 AlVG: § 27 Abs 4 ist mit der Maßgabe anzuwenden, dass die bloße Erfüllung der Anspruchsvoraussetzungen für eine der genannten Leistungen dem Bezug von Altersteilzeitgeld für den
    jeweils in Z 1 bis 3 genannten Zeitraum nicht schadet (nur Erfüllung, kein Bezug). Der Zeitraum ist die Höchstdauer nach Z 1 bis 3 (`hoechstdauerHalbjahre`), gerechnet ab dem Laufzeitbeginn
    (`tag`, der gefragte Tag; der Zeitraum umfasst den Laufzeitbeginn und endet mit dem Tag vor dem entsprechenden Monatstag,
    ein freier Tag verschiebt nichts). `some true`: schadet nicht; `none`: sagt nichts (Bezug, mehr als Erfüllung, nach dem Zeitraum,
    oder die Höchstdauer ist nicht bestimmt).
    @key art7p82/abs8/s1/satz2 -/
def erfuellungSchadetNicht (regelpensionsalterBinnenFuenfJahren : Bool) (laufzeitBeginn tag : Datum) (bezug nurErfuellung : Bool) : Option Bool :=
  match hoechstdauerHalbjahre regelpensionsalterBinnenFuenfJahren laufzeitBeginn with
  | some (.halbjahre n) =>
    if !bezug && nurErfuellung && Datum.le laufzeitBeginn tag && Datum.lt tag (Datum.plusMonate laufzeitBeginn (6 * n)) then some true else none
  | _ => none

/-- § 82 Abs 8: Der Tag des Laufzeitbeginns gehört zum Zeitraum, der Tag davor nicht. -/
theorem erfuellung_am_laufzeitbeginn :
    erfuellungSchadetNicht true (d 2026 1 1) (d 2026 1 1) false true = some true ∧
    erfuellungSchadetNicht true (d 2026 1 1) (d 2025 12 31) false true = none := by
  decide +kernel

/-- **Satz (Beispiele, beidseitig):** 31. 12. 2025 keine Aussage, 1. 1. 2026 788 Wochen; 31. 3. 2026 788, 1. 4. 2026 796; 31. 12. 2028 876, 1. 1. 2029 884; weit danach weiter 884. Satz 2: nur Erfüllung ohne Bezug und nur innerhalb der Höchstdauer (bei Laufzeit ab 1. 1. 2026 bis 30. 6. 2030, einem Sonntag; ab 1. 1. 2027 bis 31. 12. 2030; ab 1. 1. 2028 bis 30. 6. 2031). -/
theorem wochen_beispiele :
    wochenErforderlich (d 2025 12 31) = none ∧ wochenErforderlich (d 2026 1 1) = some 788 ∧ wochenErforderlich (d 2026 3 31) = some 788 ∧ wochenErforderlich (d 2026 4 1) = some 796 ∧
    wochenErforderlich (d 2028 12 31) = some 876 ∧ wochenErforderlich (d 2029 1 1) = some 884 ∧ wochenErforderlich (d 2035 6 1) = some 884 ∧
    erfuellungSchadetNicht true (d 2026 1 1) (d 2030 6 30) false true = some true ∧ erfuellungSchadetNicht true (d 2026 1 1) (d 2030 7 1) false true = none ∧
    erfuellungSchadetNicht true (d 2027 1 1) (d 2030 12 31) false true = some true ∧ erfuellungSchadetNicht true (d 2027 1 1) (d 2031 1 1) false true = none ∧
    erfuellungSchadetNicht true (d 2028 1 1) (d 2031 6 30) false true = some true ∧ erfuellungSchadetNicht true (d 2028 1 1) (d 2031 7 1) false true = none ∧
    erfuellungSchadetNicht true (d 2026 1 1) (d 2025 12 31) false true = none ∧
    erfuellungSchadetNicht true (d 2026 1 1) (d 2026 2 1) true true = none ∧ erfuellungSchadetNicht true (d 2026 1 1) (d 2026 2 1) false false = none ∧
    erfuellungSchadetNicht true (d 2029 1 1) (d 2029 2 1) false true = none ∧ erfuellungSchadetNicht true (d 2025 12 31) (d 2026 2 1) false true = none ∧
    erfuellungSchadetNicht false (d 2026 1 1) (d 2026 2 1) false true = none := by
  decide

/-- **Satz (Tabelle Zeile für Zeile, Datum als JJJJMMTT):** Jede Zeile führt genau Tag und Wochenzahl des Textes. -/
theorem wochenTabelle_zeilenweise :
    wochenTabelle.map (fun z => (z.1.jahr * 10000 + z.1.monat * 100 + z.1.tag, z.2)) =
      [ (20251231, 788), (20260331, 796), (20260630, 804), (20260930, 812), (20261231, 820), (20270331, 828), (20270630, 836),
        (20270930, 844), (20271231, 852), (20280331, 860), (20280630, 868), (20280930, 876), (20281231, 884) ] := by
  decide

/-- **Satz (Grenzen für jede Zeile):** Am Folgetag jeder Tabellenzeile gilt der Wert der Zeile, am Tag selbst nicht. -/
theorem wochen_grenzen :
    wochenTabelle.all (fun z => wochenErforderlich (Datum.folgetag z.1) == some z.2 && wochenErforderlich z.1 != some z.2) = true := by
  decide +kernel

/-- **Satz (Stufen zu 8 Wochen):** Jede Zeile liegt genau 8 Wochen über der vorigen. -/
theorem wochen_stufen :
    ((wochenTabelle.map (·.2)).zip ((wochenTabelle.map (·.2)).drop 1)).all (fun p => p.2 == p.1 + 8) = true := by
  decide

end AustrianLawLean.AlVG.Altersteilzeit82
