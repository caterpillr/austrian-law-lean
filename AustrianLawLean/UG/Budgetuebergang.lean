import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Budgetübergang, Verweisungen und Vollziehung (§§ 141 bis 142, 144 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 141 (`NOR40232397`), § 141b (`NOR40227884`), § 141c (`NOR40200484`), § 142 (`NOR40034036`), § 144 (`NOR40269701`).

Außerdem gelesen: Bildungsdokumentationsgesetz 2020 (Gesetzesnummer `20011451`) § 18 (`NOR40269781`).

Zitate:
* **§ 141 UG:**
  * § 141 Abs 1 Satz 1: „Die Auswirkungen der Budgetierung der Universitäten aufgrund der §§ 12, 12a, und 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 sind ab der Leistungsvereinbarungsperiode 2019 bis 2021 durch die Bundesministerin oder den Bundesminister in Zusammenarbeit mit der Bundesministerin oder dem Bundesminister für Finanzen begleitend zu evaluieren.“
  * § 141 Abs 1 Satz 2: „Die Evaluierung hat insbesondere die Erbringung der in der Leistungsvereinbarung vereinbarten Leistungen durch die Universität in der Lehre sowie in der Forschung bzw. Entwicklung und Erschließung der Künste anhand der Indikatoren … Anzahl der mit mindestens 16 ECTS-Anrechnungspunkten oder 8 positiv beurteilten Semesterstunden prüfungsaktiv betriebenen ordentlichen Bachelor-, Diplom- und Masterstudien mit Gewichtung nach Fächergruppen … sowie … Personal in ausgewählten Verwendungen nach Fächergruppen in Vollzeitäquivalenten … sowie die praktische Umsetzung der vereinbarten Maßnahmen bei Nichterfüllung der Leistungsvereinbarung zu beinhalten.“
  * § 141 Abs 2: „Die Universitäten können im Rahmen von Aufnahme- oder Auswahlverfahren von Studienwerberinnen und -werbern bzw. Prüfungsteilnehmerinnen und –teilnehmern personenbezogene Daten gemäß § 18 Abs. 6 BilDokG 2020 erfassen und anonymisiert und aggregiert für statistische Zwecke und Evaluierungszwecke verarbeiten.“
  * § 141 Abs 3 Satz 1: „Zur Sicherstellung der Umsetzung der Maßnahmen gemäß § 12a Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 sowie zur Vornahme eines umfassenden personenbezogenen Monitorings zur Verhinderung von Studienabbruch und Erhöhung des Studienfortschritts haben die Universitäten“
  * § 141 Abs 3 Z 1: „datenbezogene Evidenzen zur sozialen Dimension in der Lehre sowie zur Einbeziehung von unterrepräsentierten Gruppen in die Hochschulbildung gemäß § 13 Abs. 2 Z 1 lit. g in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 zu führen bzw. bestehende Erhebungen in diesem Bereich heranzuziehen und mit“
  * § 141 Abs 3 Z 2: „Daten zu den Studierenden und deren Studienfortschritt gemäß § 9 BilDokG 2020 zu verknüpfen“
  * § 141 Abs 3 Schlussteil Satz 1: „und damit die quantitativen Entwicklungen dieser Aspekte zu dokumentieren und nachweisbar zu machen.“
  * § 141 Abs 3 Schlussteil Satz 2: „Zu diesem Zweck ist den Universitäten insbesondere Zugriff auf jene personenbezogenen Daten einzuräumen, die aufgrund des § 18 Abs. 6 BilDokG 2020 anlässlich der Aufnahme der Studierenden sowie des Abgangs der Studierenden erhoben werden.“
  * § 141 Abs 5 Satz 1: „Die §§ 12, 12a und 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 sind auf die Budgetierung der an der Universität Linz eingerichteten Medizinischen Fakultät ab dem 1. Jänner 2029 anwendbar.“
  * § 141 Abs 5 Satz 2: „Bis zum Ablauf der Geltungsdauer der Vereinbarung gemäß Art. 15a B-VG zwischen dem Bund und dem Land Oberösterreich über die Errichtung und den Betrieb einer Medizinischen Fakultät und die Einrichtung des Studiums der Humanmedizin an der Universität Linz, BGBl. I Nr. 18/2014, mit 31. Dezember 2028 erfolgt die Budgetierung und Finanzierung der an der Universität Linz eingerichteten Medizinischen Fakultät gemäß der Art. 15a B-VG-Vereinbarung, BGBl. I Nr. 18/2014.“
  * § 141 Abs 6 Satz 1: „§ 12 Abs. 2 ist hinsichtlich der Einvernehmensherstellung mit der Bundesministerin oder dem Bundesminister für Finanzen für die Leistungsvereinbarungsperiode 2019 bis 2021 nicht anzuwenden.“
  * § 141 Abs 6 Satz 2: „Über die Aufteilung des Gesamtbetrags gemäß § 141b auf die drei in § 12 Abs. 2 genannten Budgetsäulen hat die Bundesministerin oder der Bundesminister spätestens bis einen Monat nach Inkrafttreten dieses Bundesgesetzes das Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen herzustellen.“
  * § 141 Abs 6 Satz 3: „Der gemäß § 141b in der Fassung des Bundesgesetzes BGBl. I Nr. 129/2017 zur Finanzierung der Universitäten festgelegte Gesamtbetrag umfasst für die Leistungsvereinbarungsperiode 2019 bis 2021 die Aufwendungen gemäß § 12 Abs. 8 und 9, die für die Finanzierung der Medizinischen Fakultät an der Universität Linz gemäß der Vereinbarung gemäß Art. 15a B-VG, BGBl. I Nr. 18/2014, sowie die für die Finanzierung der Universität für Weiterbildung Krems auf Grund der Vereinbarung gemäß Art. 15a B-VG, BGBl. I Nr. 81/2004, vom Bund zu erbringenden Mittel.“
  * § 141 Abs 7 Satz 1: „Die der Bundesimmobiliengesellschaft m.b.H. gegenüber den Universitäten insgesamt aufgrund von vertraglichen Vereinbarungen zustehenden Mietforderungen reduzieren sich für die Jahre 2018 bis 2021 um 17.391.000 Euro jährlich.“
  * § 141 Abs 7 Satz 2: „Der gemäß § 12 Abs. 2 festgelegte Gesamtbetrag für die Leistungsvereinbarungsperiode 2016 bis 2018 sowie der gemäß § 141b festgelegte Gesamtbetrag für die Leistungsvereinbarungsperiode 2019 bis 2021 verringern sich im gleichen Ausmaß.“
  * § 141 Abs 7 Satz 3: „Das Rektorat ist verpflichtet, ein Angebot der Bundesimmobiliengesellschaft m.b.H. zur Reduktion der der Bundesimmobiliengesellschaft m.b.H. vertraglich zustehenden Mietforderungen auch unter allfälligen Bedingungen anzunehmen, sofern diese für die Universität wirtschaftlich vertretbar sind.“
  * § 141 Abs 7 Satz 4: „Das zwischen der Bundesministerin oder dem Bundesminister und einer Universität in der Leistungsvereinbarung für die Periode 2016 bis 2018 vereinbarte Globalbudget der Universität verringert sich in jenem Ausmaß, in dem die Bundesimmobiliengesellschaft m.b.H. die ihr gegenüber dieser Universität aufgrund vertraglicher Vereinbarung zustehenden Mietforderungen für das Jahr 2018 reduziert.“
* **§ 141b UG:**
  * § 141b: „Der Gesamtbetrag zur Finanzierung der Universitäten (§ 12 Abs. 2) beträgt für die Leistungsvereinbarungsperiode 2019 bis 2021 11 004 600 000 €.“
* **§ 141c UG:**
  * § 141c Satz 1: „Die Bundesregierung hat dem Nationalrat bis zum 31. Jänner 2018 eine Regierungsvorlage zur Neuregelung der Finanzierung der Universitäten im Sinne des § 141a zuzuleiten.“
* **§ 142 UG:**
  * § 142 Abs 1: „Die Bezeichnungen … Bundesministerin … oder … Bundesminister … in diesem Bundesgesetz beziehen sich, soweit nicht ausdrücklich anderes angeführt ist, auf die Bundesministerin oder den Bundesminister, die oder der für die Angelegenheiten der Universitäten zuständig ist.“
  * § 142 Abs 2: „Soweit in diesem Bundesgesetz auf andere Bundesgesetze verwiesen wird, sind diese Bundesgesetze in der jeweils geltenden Fassung anzuwenden.“
  * § 142 Abs 3: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem In-Kraft-Treten dieses Bundesgesetzes neue Bestimmungen wirksam werden, sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
* **§ 144 UG:**
  * § 144 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut:“
  * § 144 Z 1: „hinsichtlich des § 17 die Bundesministerin oder der Bundesminister für Finanzen;“
  * § 144 Z 2: „hinsichtlich der §§ 137 und 139 die Bundesministerin oder der Bundesminister für Finanzen im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Frauen, Wissenschaft und Forschung;“
  * § 144 Z 3: „hinsichtlich der §§ 12 Abs. 2 und 7, 16 Abs. 2, 121 Abs. 17 und § 141 die Bundesministerin oder der Bundesminister für Frauen, Wissenschaft und Forschung im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen;“
  * § 144 Z 4: „hinsichtlich des § 18 Abs. 2 die Bundesministerin oder der Bundesminister für Justiz, soweit Gerichts- und Justizverwaltungsgebühren betroffen sind, im Übrigen die Bundesministerin oder der Bundesminister für Finanzen;“
  * § 144 Z 5: „hinsichtlich des § 29 Abs. 6 die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit, Pflege und Konsumentenschutz im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Frauen, Wissenschaft und Forschung;“
  * § 144 Z 6: „hinsichtlich des § 44 die Bundesministerin oder der Bundesminister für Frauen, Wissenschaft und Forschung;“
  * § 144 Z 7: „hinsichtlich der §§ 106 Abs. 2 und 3, 108 Abs. 1, 3 und 4, 109 bis 113, 115 sowie 135 die Bundesministerin oder der Bundesminister für Arbeit, Soziales, Gesundheit, Pflege und Konsumentenschutz im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Frauen, Wissenschaft und Forschung;“
  * § 144 Z 8: „hinsichtlich der §§ 8 und 21 Abs. 6 Z 2 die Bundesregierung;“
  * § 144 Z 9: „im Übrigen die Bundesministerin oder der Bundesminister für Frauen, Wissenschaft und Forschung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 141 Abs 2 in der heutigen Fassung seit Kundmachung des BGBl. I Nr. 20/2021 (§ 143 Abs 60). § 141 Abs 5 wirkt bis 31. Dezember 2028 nach der Vereinbarung gemäß Art 15a B-VG (BGBl. I Nr. 18/2014) und danach nach den §§ 12 bis 13. `medFakultaetLinz` rechnet ab dem 1. Jänner 2019.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz (‚UG §141‘ und ‚UG 2002 §141‘, kein Treffer), VwGH und VfGH (‚UniversitätsG 2002 §141‘); ein Treffer beim VfGH (G279/2016) betrifft § 125 Abs 12, nicht § 141. §§ 141b, 141c, 142 und 144 nur bei Justiz ohne Treffer.

## Spannungen

## Befunde

**Annahmen:** ‚Ab dem 1. Jänner 2029‘ nach dem Tag.

## Nicht modelliert

* @nicht-modelliert 20002128/p141/abs1/satz1: Begleitende Evaluierung durch die Behörden.
* @nicht-modelliert 20002128/p141/abs1/satz2: Inhalt der Evaluierung.
* @nicht-modelliert 20002128/p141/abs3/satz1: Einleitungssatz der Monitoringpflicht (Organisation); auch die Anmerkung zur Aufhebung des Abs 4 steht unter diesem Schlüssel.
* @nicht-modelliert 20002128/p141/abs3/z1: Pflicht der Universitäten, Daten zur sozialen Dimension zu führen (Organisation).
* @nicht-modelliert 20002128/p141/abs3/z2: Verknüpfung mit Studierendendaten (Organisation).
* @nicht-modelliert 20002128/p141/abs3/s1/satz1: Dokumentationszweck.
* @nicht-modelliert 20002128/p141/abs3/s1/satz2: Datenzugriff der Universitäten (Organisation).
* @nicht-modelliert 20002128/p141/abs6/satz1: Ausnahme vom Einvernehmen für die Periode 2019 bis 2021, abgelaufen.
* @nicht-modelliert 20002128/p141/abs6/satz2: Aufteilung des Gesamtbetrags 2019 bis 2021, abgelaufen.
* @nicht-modelliert 20002128/p141/abs6/satz3: Umfang des Gesamtbetrags 2019 bis 2021, abgelaufen.
* @nicht-modelliert 20002128/p141/abs7/satz1: Mietminderung der Bundesimmobiliengesellschaft um 17 391 000 Euro jährlich für 2018 bis 2021, abgelaufen.
* @nicht-modelliert 20002128/p141/abs7/satz2: Kürzung der Gesamtbeträge in gleicher Höhe, abgelaufen.
* @nicht-modelliert 20002128/p141/abs7/satz3: Pflicht zur Annahme eines Angebots, abgelaufen.
* @nicht-modelliert 20002128/p141/abs7/satz4: Kürzung des Globalbudgets 2016 bis 2018, abgelaufen.
* @nicht-modelliert 20002128/p141b/t1: Gesamtbetrag 11 004 600 000 Euro für die Periode 2019 bis 2021, abgelaufen; ein Betrag ohne Voraussetzung.
* @nicht-modelliert 20002128/p141c/t1/satz1: Regierungsvorlage bis 31. Jänner 2018, abgelaufen.
* @nicht-modelliert 20002128/p141c/t1/satz2: Anmerkung zur Aufhebung der Abs 2 und 3.
* @nicht-modelliert 20002128/p142/abs1: Begriffsbestimmung: zuständig ist, wer für Universitäten zuständig ist.
* @nicht-modelliert 20002128/p142/abs2: Verweisungen auf die jeweils geltende Fassung.
* @nicht-modelliert 20002128/p142/abs3: Umdeutung alter Verweisungen, ohne Voraussetzung.
* @nicht-modelliert 20002128/p144/t1/satz1: Einleitungssatz der Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z1: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z2: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z3: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z4: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z5: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z6: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z7: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z8: Vollziehungsklausel.
* @nicht-modelliert 20002128/p144/z9: Vollziehungsklausel.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 141 Abs 2 und 5 UG: Herkunftsdaten in Aufnahmeverfahren, Finanzierung der Medizinischen Fakultät Linz ab 2029 | `uni_budgetuebergang_daten_linz`

set_option autoImplicit false

namespace AustrianLawLean.UG.Budgetuebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wozu die Daten verarbeitet werden. -/
inductive Zweck where
  | statistik
  | evaluierung
  | anderer
  deriving DecidableEq, Repr

/-- § 141 Abs 2: Darf die Universität in einem Aufnahme- oder Auswahlverfahren personenbezogene Daten nach § 18 Abs 6 BilDokG
    2020 erfassen (Sozialversicherungsnummer oder Ersatzkennzeichen, Geschlecht, Geburtsdatum, Herkunft, Staatsangehörigkeit,
    Auslandsaufenthalte, Herkunft und Bildungslaufbahn der Eltern, private E-Mail-Adresse und weitere dort genannte)? Ja. Für
    andere Daten und außerhalb solcher Verfahren erlaubt der Satz nichts; andere Rechtsgründe bleiben möglich (`offen`).
    * @key 20002128/p141/abs2 -/
def erfassenNachAbs2 (aufnahmeOderAuswahlverfahren datenNach18Abs6 : Bool) : Wertung :=
  if aufnahmeOderAuswahlverfahren && datenNach18Abs6 then .ja else .offen

/-- § 141 Abs 2: Darf sie die so erfassten Daten weiterverarbeiten? Ja, anonymisiert und aggregiert für Statistik und
    Evaluierung. Für andere Zwecke oder nicht anonymisiert erlaubt der Satz nichts; andere Rechtsgründe bleiben möglich
    (`offen`).
    * @key 20002128/p141/abs2 -/
def verarbeitenNachAbs2 (aufnahmeOderAuswahlverfahren datenNach18Abs6 anonymisiertUndAggregiert : Bool) (z : Zweck) :
    Wertung :=
  if aufnahmeOderAuswahlverfahren && datenNach18Abs6 && anonymisiertUndAggregiert && z != .anderer then .ja else .offen

/-- Wonach die Medizinische Fakultät in Linz budgetiert und finanziert wird. -/
inductive LinzFinanzierung where
  /-- Vereinbarung nach Art 15a B-VG, BGBl. I Nr. 18/2014. -/
  | vereinbarung15a
  /-- §§ 12, 12a und 13 in der Fassung BGBl. I Nr. 8/2018. -/
  | paragraphen12Bis13
  deriving DecidableEq, Repr

/-- § 141 Abs 5: Nach welchen Regeln wird die Medizinische Fakultät an der Universität Linz am Tag `tag` finanziert? Bis 31.
    Dezember 2028 nach der Vereinbarung, ab 1. Jänner 2029 nach den §§ 12 bis 13. Vor 2019 `none` (ältere Fassungen nicht
    gelesen).
    * @key 20002128/p141/abs5/satz1
    * @key 20002128/p141/abs5/satz2 -/
def medFakultaetLinz (tag : Datum) : Option LinzFinanzierung :=
  if tag.lt ⟨2019, 1, 1⟩ then none else if tag.lt ⟨2029, 1, 1⟩ then some .vereinbarung15a else some .paragraphen12Bis13

/-- **Daten und Finanzierung.** -/
theorem uni_budgetuebergang_daten_linz :
    erfassenNachAbs2 true true = .ja ∧ erfassenNachAbs2 true false = .offen ∧ erfassenNachAbs2 false true = .offen ∧
    verarbeitenNachAbs2 true true true .statistik = .ja ∧ verarbeitenNachAbs2 true true true .evaluierung = .ja ∧
    verarbeitenNachAbs2 true true true .anderer = .offen ∧ verarbeitenNachAbs2 true true false .statistik = .offen ∧
    verarbeitenNachAbs2 true false true .statistik = .offen ∧ verarbeitenNachAbs2 false true true .statistik = .offen ∧
    medFakultaetLinz ⟨2028, 12, 31⟩ = some .vereinbarung15a ∧ medFakultaetLinz ⟨2029, 1, 1⟩ = some .paragraphen12Bis13 ∧
    medFakultaetLinz ⟨2019, 1, 1⟩ = some .vereinbarung15a ∧ medFakultaetLinz ⟨2018, 12, 31⟩ = none := by decide

end AustrianLawLean.UG.Budgetuebergang
