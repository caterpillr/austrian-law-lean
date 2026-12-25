import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.EntzugNachWegfall
import AustrianLawLean.GewO.Aussage

/-!
# Gewerbeordnung: Unternehmensberatung und gewerbliche Vermögensberatung (§§ 136, 136a GewO 1994)

Was Unternehmensberater und Vermögensberater dürfen, unter welchen Bedingungen sie Wertpapiere vermitteln (GISA ist das Gewerbeinformationssystem, das Register der Gewerbeberechtigungen), welche Schulungen und welche Haftungsabsicherung sie brauchen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 136 (`NOR40194288`) seit 18. Juli 2017 und § 136a (`NOR40212624`) seit 28. Jänner 2019. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 136 GewO 1994:**
  * § 136 Abs 1: „Unternehmensberater einschließlich der Unternehmensorganisatoren (§ 94 Z 74) sind auch zur Ausübung der auf den Personenkreis der Führungskräfte eingeschränkten Arbeitsvermittlung berechtigt, wenn sie den für diese Tätigkeit erforderlichen Befähigungsnachweis erbringen.“
  * § 136 Abs 2: „Die Vermittlung von Führungskräften im Sinne des Abs. 1 ist die Vermittlungstätigkeit in Bezug auf offene Stellen, die nach dem Inhalt der Tätigkeit mit leitenden Angestellten, denen maßgebender Einfluss auf die Führung des Betriebes zusteht, welche nicht als Arbeitnehmer gelten und hinsichtlich derer das angebotene Entgelt zumindest die Höhe der Höchstbeitragsgrundlage in der Pensionsversicherung nach § 45 des Allgemeinen Sozialversicherungsgesetzes erreicht, besetzt werden.“
  * § 136 Abs 3 Satz 1: „Unternehmensberater einschließlich der Unternehmensorganisatoren sind im Rahmen ihrer Gewerbeberechtigung insbesondere auch berechtigt zur“
  * § 136 Abs 3 Z 1: „Beratung in Angelegenheiten der Unternehmensgründung, Unternehmensschließung und der Betriebsübergabe;“
  * § 136 Abs 3 Z 2: „Sanierungs- und Insolvenzberatung;“
  * § 136 Abs 3 Z 3: „berufsmäßigen Vertretung des Auftraggebers gegenüber Dritten, wie insbesondere Kunden und Lieferanten, sowie vor Behörden und Körperschaften öffentlichen Rechts.“
* **§ 136a GewO 1994:**
  * § 136a Abs 1 Satz 1: „Der Gewerbliche Vermögensberater (§ 94 Z 75) ist berechtigt zur“
  * § 136a Abs 1 Z 1: „Beratung bei Aufbau, Sicherung und Erhaltung von Vermögen und Finanzierung mit Ausnahme der Anlageberatung in Bezug auf Finanzinstrumente (§ 3 Abs. 2 Z 1 WAG 2018),“
  * § 136a Abs 1 Z 2 Satz 1: „Vermittlung von“
  * § 136a Abs 1 Z 2 lit a: „Veranlagungen und Investitionen, ausgenommen Finanzinstrumente (§ 3 Abs. 2 Z 3 WAG 2018),“
  * § 136a Abs 1 Z 2 lit b: „Personalkrediten und Hypothekarkrediten und Finanzierungen (Vorstellen, Anbieten und andere Vorarbeiten zu Kreditverträgen sowie deren Abschließen für den Kreditgeber) und“
  * § 136a Abs 1 Z 2 lit c: „Lebens- und Unfallversicherungen.“
  * § 136a Abs 2: „Bezüglich der Vermittlung von Lebens- und Unfallversicherungen unterliegt der Gewerbliche Vermögensberater den Bestimmungen der §§ 137 bis 138 und den sonstigen Bestimmungen betreffend Versicherungsvermittlung.“
  * § 136a Abs 3 Satz 1: „Gewerbliche Vermögensberater sind zu den Tätigkeiten des § 1 Z 45 WAG 2018 als Wertpapiervermittler (§ 94 Z 77) berechtigt.“
  * § 136a Abs 3 Satz 2: „Tätigkeiten als gebundener Vermittler gemäß § 1 Z 44 WAG 2018 dürfen in diesem Fall nicht ausgeübt werden.“
  * § 136a Abs 4 Satz 1: „Bei der Anmeldung des Gewerbes der Gewerblichen Vermögensberatung (§ 94 Z 75) ist, sofern die Tätigkeit des Wertpapiervermittlers ausgeübt wird, zusätzlich zu den Belegen gemäß § 339 Abs. 3 der Nachweis des Bestehens eines Vertretungsverhältnisses anzuschließen.“
  * § 136a Abs 4 Satz 2: „Mit der Ausübung der Tätigkeit der Wertpapiervermittlung darf der Anmelder erst ab dem Zeitpunkt der Eintragung in das GISA beginnen.“
  * § 136a Abs 5 Satz 1: „Der Gewerbetreibende hat der Gewerbebehörde unverzüglich die Endigung des letzten Vertretungsverhältnisses mitzuteilen.“
  * § 136a Abs 5 Satz 2: „Nach Bekanntwerden des Wegfalls des letzten Vertretungsverhältnisses hat die Behörde unverzüglich ein Entziehungsverfahren betreffend die Tätigkeit als Wertpapiervermittler einzuleiten und, wenn ein Vertretungsverhältnis nicht unverzüglich nachgewiesen wird, die Berechtigung als Wertpapiervermittler längstens binnen zweier Monate zu entziehen.“
  * § 136a Abs 5 Satz 3: „§ 361 Abs. 2 erster Satz ist in diesem Fall nicht anzuwenden.“
  * § 136a Abs 5 Satz 4: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 136a Abs 5 Satz 5: „Die Einleitung des Entziehungsverfahrens ist im GISA zu vermerken.“
  * § 136a Abs 6 Satz 1: „Gewerbliche Vermögensberater haben den Anforderungen ständiger beruflicher Schulung und Weiterbildung zu genügen, um ein angemessenes Leistungsniveau aufrechtzuerhalten, das den von ihnen wahrgenommenen Aufgaben und dem entsprechenden Markt entspricht.“
  * § 136a Abs 6 Satz 2: „Hiefür haben diese Personen ab dem der Eintragung in das GISA nächstfolgenden Kalenderjahr mindestens 20 Stunden beruflicher Schulung oder Weiterbildung pro Jahr zu absolvieren.“
  * § 136a Abs 6 Satz 3: „Diese Verpflichtung ersetzt für Gewerbliche Vermögensberater die Verpflichtung nach § 137b Abs. 3.“
  * § 136a Abs 6 Satz 4: „Der Nachweis über die Teilnahme an der Schulung ist am Standort des Gewerbes zumindest fünf Jahre zur jederzeitigen Einsichtnahme durch die Behörde bereitzuhalten.“
  * § 136a Abs 6 Satz 5: „Gewerbliche Vermögensberater dürfen nur Personal einsetzen, das den Anforderungen dieses Absatzes entspricht.“
  * § 136a Abs 6a Satz 1: „Als Schulungen im Sinne des Abs. 6 gelten einschlägige Lehrgänge.“
  * § 136a Abs 6a Satz 2: „Die zuständige Fachorganisation der Wirtschaftskammer Österreich hat einen Lehrplan für den Schulungsinhalt zu erarbeiten.“
  * § 136a Abs 6a Satz 3: „Der Lehrplan hat für den Gewerbeinhaber vorzusehen, dass zumindest die Hälfte der Weiterbildungsverpflichtung nur bei bestimmten unabhängigen Bildungsinstitutionen durchgeführt werden darf.“
  * § 136a Abs 6a Satz 4: „Der Lehrplan kann sich über mehrere Jahre erstrecken.“
  * § 136a Abs 6a Satz 5: „Der Lehrplan bedarf einer Bestätigung des Bundesministers für Digitalisierung und Wirtschaftsstandort.“
  * § 136a Abs 6a Satz 6: „Der Finanzmarktaufsicht (FMA) ist vom Bundesminister für Digitalisierung und Wirtschaftsstandort vor Erteilung der Bestätigung Gelegenheit zur Stellungnahme innerhalb angemessener Frist zu geben.“
  * § 136a Abs 6a Satz 7: „Der Lehrplan kann eine geringere Mindeststundenanzahl für Gewerbetreibende oder deren Personal vorsehen, sofern Tätigkeitsbereiche aus dem Gewerbeumfang ausgenommen sind.“
  * § 136a Abs 7 Satz 1: „Als Wertpapiervermittler tätige Gewerbliche Vermögensberater dürfen für nicht mehr als drei Unternehmen die in § 1 Z 45 WAG 2018 genannten Tätigkeiten erbringen.“
  * § 136a Abs 7 Satz 2: „Der als Wertpapiervermittler tätige Gewerbliche Vermögensberater hat dem Vertragspartner (Wertpapierkunden) bei jeder Geschäftsaufnahme den jeweiligen Geschäftsherrn eindeutig offen zu legen und auf die Eintragung im Register bei der FMA hinzuweisen.“
  * § 136a Abs 7 Satz 3: „Erfolgt durch den Wertpapiervermittler keine eindeutige Offenlegung des vertragsgegenständlichen Geschäftsherrn, so haften alle gemäß § 37 Abs. 7 WAG 2018 eingetragenen Geschäftsherren solidarisch.“
  * § 136a Abs 8 Satz 1: „Gewerbliche Vermögensberater sind zu den Tätigkeiten des § 1 Z 44 WAG 2018 als gebundener Vermittler berechtigt.“
  * § 136a Abs 8 Satz 2: „Tätigkeiten als Wertpapiervermittler gemäß § 1 Z 45 WAG 2018 dürfen in diesem Fall nicht ausgeübt werden.“
  * § 136a Abs 9 Satz 1: „Bei der Anmeldung des Gewerbes der Gewerblichen Vermögensberatung (§ 94 Z 75) ist, sofern die Tätigkeit des gebundenen Vermittlers ausgeübt wird, zusätzlich zu den Belegen gemäß § 339 Abs. 3 der Nachweis des Bestehens des Vertretungsverhältnisses anzuschließen.“
  * § 136a Abs 9 Satz 2: „Mit der Ausübung der Tätigkeit des gebundenen Vermittlers darf der Anmelder erst ab dem Zeitpunkt der Eintragung in das GISA beginnen.“
  * § 136a Abs 10 Satz 1: „Der Gewerbetreibende hat der Gewerbebehörde unverzüglich die Endigung des letzten Vertretungsverhältnisses mitzuteilen.“
  * § 136a Abs 10 Satz 2: „Nach Bekanntwerden des Wegfalls des Vertretungsverhältnisses hat die Behörde unverzüglich ein Entziehungsverfahren betreffend die Tätigkeit als gebundener Vermittler einzuleiten und, wenn ein Vertretungsverhältnis nicht unverzüglich nachgewiesen wird, die Berechtigung als gebundener Vermittler längstens binnen zweier Monate zu entziehen.“
  * § 136a Abs 10 Satz 3: „§ 361 Abs. 2 erster Satz ist in diesem Fall nicht anzuwenden.“
  * § 136a Abs 10 Satz 4: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 136a Abs 10 Satz 5: „Die Einleitung des Entziehungsverfahrens ist im GISA zu vermerken.“
  * § 136a Abs 11: „Gewerbliche Vermögensberater müssen bei der Annahme und Übermittlung von Aufträgen im Zusammenhang mit Veranlagungen gemäß § 1 Abs. 1 Z 3 Kapitalmarktgesetz, KMG, BGBl. Nr. 625/1991, dem § 56 WAG 2018, BGBl. I Nr. 107/2017 in der jeweils geltenden Fassung, entsprechen.“
  * § 136a Abs 12 Satz 1: „Die zur Ausübung des Gewerbes der Vermögensberater berechtigten Gewerbetreibenden haben für ihre Berufstätigkeit eine Vermögensschadenhaftpflichtversicherung mit einer Versicherungssumme von mindestens 1.111.675 Euro für jeden einzelnen Schadensfall und von 1.667.513 Euro für alle Schadensfälle eines Jahres abzuschließen.“
  * § 136a Abs 12 Satz 2: „Dies gilt nicht für Tätigkeiten, für die eine Haftungsabsicherung im Sinne von Abs. 4 oder Abs. 9 oder § 137c besteht.“
  * § 136a Abs 12 Satz 3: „Die genannten Mindestversicherungssummen erhöhen oder vermindern sich ab 15.1.2013 und danach regelmäßig alle fünf Jahre prozentuell entsprechend den von Eurostat veröffentlichten Änderungen des Europäischen Verbraucherpreisindexes, wobei sie auf den nächst höheren vollen Eurobetrag aufzurunden sind.“
  * § 136a Abs 12 Satz 4: „Die Bestimmungen des § 117 Abs. 8 bis 10 sind sinngemäß anzuwenden.“
  * § 136a Abs 12 Satz 5: „Für Tätigkeiten der Vermittlung von Hypothekarkrediten gemäß Abs. 1 Z 2 lit. b muss aus den genannten Deckungssummen die Berufshaftpflichtversicherung oder gleichwertige Garantie gemäß Art. 1 der Delegierten Verordnung (EU) Nr. 1125/2014 zur Verfügung stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 136a‘ 5 Treffer, ‚§ 136‘ 19 Treffer. Von den zu § 136 gelesenen Rechtssätzen ändert keiner ein Ergebnis:
VwGH Ra 2025/11/0065 verlangt für eine Befugnis zur Parteienvertretung eine ausdrückliche Regelung (§ 136 Abs 3 Z 3 enthält sie), Ra 2026/04/0077 betrifft den Befähigungsnachweis.

* **VwGH Ro 2024/04/0004** (5. Juni 2025, Volltext gelesen): Schuldnerberatung gehört nicht zur Vermögensberatung. ECLI:AT:VWGH:2025:RO2024040004.J01 »keinen Hinweis darauf, dass den Gewerblichen Vermögensberatern die ehemals durch Ausgleichsvermittler ausgeübten Tätigkeiten zustehen sollen«.

## Spannungen

### Nach dem Wegfall verlangt § 87 die Entziehung beim Wegfall, diese Absätze erst ohne neuen Nachweis

**Art:** Einschränkung

**Wortlaut:** § 87 Abs 1 Z 4b und 4c verlangen die Entziehung, wenn das Vertretungsverhältnis bzw. die Haftpflichtversicherung wegfällt. § 136a Abs 5, 10 und 12 (mit § 117 Abs 10) verlangen sie nur, „wenn
ein Vertretungsverhältnis nicht unverzüglich nachgewiesen wird“.

**Modell:** Nach der einen Lesart sind diese Absätze die speziellere Regel mit Ausnahme, die § 87 einschränkt; nach der Gegenlesart greift § 87 mit dem Wegfall. `vertreterEntzug` und
`versicherungsentzug` lassen den Fall eines unverzüglich neuen Nachweises offen.

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 136a Abs 11 verweist auf das KMG 1991. An seine Stelle ist das KMG 2019 getreten, dessen § 1 Abs 1 Z 3 die Veranlagungen weiterhin bestimmt; der Verweis geht nicht ins Leere.

## Befunde

* **Ein Vermögensberater darf beim Wertpapiergeschäft nur Wertpapiervermittler oder gebundener Vermittler sein, nie beides (`nie_beide_formen`).** Gebundener Vermittler heißt: er handelt fest für ein Wertpapierunternehmen und dieses haftet für ihn.
* **Vermitteln darf er erst ab der Eintragung in das GISA (`anmeldung_und_beginn`), für höchstens drei Unternehmen.** Legt er nicht offen, für wen er handelt, haften alle eingetragenen Geschäftsherren gemeinsam (`drei_unternehmen_und_haftung`).
* **Ohne Haftungsabsicherung (Versicherung für Schäden aus Beratungsfehlern) wird die Berechtigung binnen zwei Monaten entzogen (`entzug_binnen_zwei`).** Die Mindestsummen werden alle fünf Jahre angepasst; eine Kundmachung der heutigen Beträge wurde nicht gefunden, das Modell nennt sie nur als Angabe des Fachverbands (`versicherung_vermoegensberater`).

## Annahmen

* Die angepassten Mindestsummen des § 136a Abs 12 sind nicht amtlich belegt. `mindestsummen136a` nennt ab dem 15. Jänner 2023 nur die Angabe des Fachverbands, ausdrücklich nicht als Gesetzesstand; nachgerechnet (Verbraucherpreisindex) wurde sie nicht.
* Der Lehrplan kann eine geringere Stundenzahl vorsehen; dann ist diese Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p136a/abs6a/satz1: Begriff der Schulung (einschlägige Lehrgänge).
* @nicht-modelliert 10007517/p136a/abs6a/satz2: Aufgabe der Fachorganisation, einen Lehrplan zu erarbeiten.
* @nicht-modelliert 10007517/p136a/abs6a/satz4: Möglichkeit für den Lehrplan, sich über mehrere Jahre zu erstrecken.
* @nicht-modelliert 10007517/p136a/abs6a/satz5: Ministeraufgabe.
* @nicht-modelliert 10007517/p136a/abs6a/satz6: Ministeraufgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136 und 136a GewO | `fuehrungskraefte`, `taetigkeiten_vermoegensberater`, `nie_beide_formen`, `anmeldung_und_beginn`, `entzug_binnen_zwei`, `schulung_vermoegensberater`

namespace AustrianLawLean.GewO.Vermoegensberatung136

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)
open AustrianLawLean.GewO.Sicherheitspersonal130 (Berechtigung ausW)
open AustrianLawLean.GewO.EntzugNachWegfall (Entzug entzugBinnenZweiMonaten)
open AustrianLawLean.GewO (Aussage)

/-- Beginn der gelesenen Fassung des § 136. -/
def fassung136 : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 136a. -/
def fassung136a : Datum := ⟨2019, 1, 28⟩

/-! ## Bausteine: Beginn ab Eintragung, Schulung, Nachweis (Entziehung in zwei Monaten: `GewO/EntzugNachWegfall`) -/

/-- **‚Erst ab der Eintragung‘** (§ 136a Abs 4 und 9, § 136b Abs 2, § 136e, § 137c Abs 3): Ab dem Tag der Eintragung in das Register darf begonnen werden, vorher nicht. -/
def abEintragung (tag : Datum) (eintragung : Option Datum) : Bool :=
  match eintragung with | some e => Datum.le e tag | none => false

/-- Die Schulungspflicht in einem Kalenderjahr. -/
inductive Schulungsstand where
  | erfuellt
  | nichtErfuellt
  /-- Das Jahr der Eintragung oder davor. -/
  | nochNichtVerlangt
  | offen
  deriving DecidableEq, Repr

/-- **Jahresschulung ab dem Jahr nach der Eintragung** (§ 136a Abs 6 Satz 2, § 137b Abs 3 Satz 2): `mindest` Stunden je Kalenderjahr. -/
def jahresschulung (mindest eintragungsjahr jahr stunden : Nat) : Schulungsstand :=
  if jahr ≤ eintragungsjahr then .nochNichtVerlangt else if mindest ≤ stunden then .erfuellt else .nichtErfuellt

/-- **Nachweise fünf Jahre bereithalten** (§ 136a Abs 6 Satz 4, § 136c Satz 2, § 137b Abs 3 Satz 3): ‚zumindest fünf Jahre‘ ab der Teilnahme. Für die Zeit danach sagt die Stelle nichts.
    `true`: an diesem Tag noch bereitzuhalten. -/
def nachweisNochBereitzuhalten (tag teilnahme : Datum) : Bool := Datum.le teilnahme tag && Datum.le tag (teilnahme.plusMonate 60)

/-! ## § 136: Unternehmensberater -/

/-- **§ 136 Abs 1:** Unternehmensberater dürfen auf Führungskräfte eingeschränkt vermitteln, wenn sie den Befähigungsnachweis für diese Tätigkeit erbringen.
    * @key 10007517/p136/abs1 -/
def fuehrungskraefteVermittlung (tag : Datum) (unternehmensberater befaehigungsnachweisFuerDiese : Bool) : Option Berechtigung :=
  seit fassung136 tag (
    if unternehmensberater && befaehigungsnachweisFuerDiese then .nebenrecht else .ausDieserStelleNicht)

/-- **§ 136 Abs 2:** Ist die offene Stelle eine Führungskraft? Leitende Angestellte mit maßgebendem Einfluss auf die Führung des Betriebes, die nicht als Arbeitnehmer gelten und
    deren angebotenes Entgelt mindestens die Höchstbeitragsgrundlage in der Pensionsversicherung (§ 45 ASVG) erreicht. Die Höchstbeitragsgrundlage wechselt jedes Jahr und ist Eingabe
    (Cent, gleiche Zeiteinheit wie das Entgelt).
    * @key 10007517/p136/abs2 -/
def istFuehrungskraft (tag : Datum) (massgebenderEinfluss giltNichtAlsArbeitnehmer : Wertung) (entgeltCent hoechstbeitragsgrundlageCent : Nat) : Option Wertung :=
  seit fassung136 tag (
    Wertung.und (Wertung.und massgebenderEinfluss giltNichtAlsArbeitnehmer) (.ofBool (decide (hoechstbeitragsgrundlageCent ≤ entgeltCent))))

/-- Beratungsleistungen der Unternehmensberater. -/
inductive Unternehmensberatung136 where
  | gruendungSchliessungUebergabe
  | sanierungsUndInsolvenzberatung
  | vertretungGegenueberDrittenUndBehoerden
  | andere
  deriving DecidableEq, Repr

/-- **§ 136 Abs 3:** ‚insbesondere auch‘ berechtigt; was nicht in der Liste steht, ist aus dieser Stelle offen.
    * @key 10007517/p136/abs3/satz1
    * @key 10007517/p136/abs3/z1
    * @key 10007517/p136/abs3/z2
    * @key 10007517/p136/abs3/z3 -/
def unternehmensberaterLeistung (tag : Datum) (l : Unternehmensberatung136) : Option Berechtigung :=
  seit fassung136 tag (
    match l with | .andere => .offen | _ => .nebenrecht)

/-! ## § 136a: Gewerbliche Vermögensberater -/

/-- Die Tätigkeiten der gewerblichen Vermögensberater. -/
inductive Vermoegenstaetigkeit where
  /-- Abs 1 Z 1: Beratung bei Aufbau, Sicherung und Erhaltung von Vermögen und Finanzierung. -/
  | beratung (anlageberatungZuFinanzinstrumenten : Bool)
  /-- Z 2 lit a: Vermittlung von Veranlagungen und Investitionen. -/
  | veranlagungen (finanzinstrumente : Bool)
  /-- Z 2 lit b: Vermittlung von Personal- und Hypothekarkrediten und Finanzierungen. -/
  | kredite
  /-- Z 2 lit c: Lebens- und Unfallversicherungen. -/
  | lebenUnfall
  /-- Schuldnerberatung und außergerichtlicher Ausgleich (VwGH Ro 2024/04/0004). -/
  | schuldnerberatung
  | andere
  deriving DecidableEq, Repr

/-- **§ 136a Abs 1:** Gehört die Tätigkeit zum Gewerbe? Die Anlageberatung in Bezug auf Finanzinstrumente und die Vermittlung von Finanzinstrumenten sind ausgenommen. Nach VwGH
    Ro 2024/04/0004 ist die Schuldenregulierung für Private keine gewerbliche Vermögensberatung.
    * @key 10007517/p136a/abs1/satz1
    * @key 10007517/p136a/abs1/z1
    * @key 10007517/p136a/abs1/z2/satz1
    * @key 10007517/p136a/abs1/z2/lita
    * @key 10007517/p136a/abs1/z2/litb
    * @key 10007517/p136a/abs1/z2/litc -/
def vermoegensberaterTaetigkeit (tag : Datum) (t : Vermoegenstaetigkeit) : Option Berechtigung :=
  seit fassung136a tag (
    match t with
    | .beratung anlageFI => if anlageFI then .ausDieserStelleNicht else .nebenrecht
    | .veranlagungen fi => if fi then .ausDieserStelleNicht else .nebenrecht
    | .kredite | .lebenUnfall => .nebenrecht
    | .schuldnerberatung => .ausDieserStelleNicht
    | .andere => .ausDieserStelleNicht)

/-- **§ 136a Abs 2:** Für die Vermittlung von Lebens- und Unfallversicherungen gelten die §§ 137 bis 138 und die sonstigen Bestimmungen über die Versicherungsvermittlung.
    * @key 10007517/p136a/abs2 -/
def versicherungsrechtGilt (tag : Datum) (t : Vermoegenstaetigkeit) : Option Bool :=
  seit fassung136a tag (decide (t = .lebenUnfall))

/-- Welche Art der Wertpapiervermittlung der Vermögensberater gewählt hat. -/
inductive Vermittlerwahl where
  /-- Wertpapiervermittler (§ 1 Z 45 WAG 2018). -/
  | wertpapiervermittler
  /-- Gebundener Vermittler (§ 1 Z 44 WAG 2018). -/
  | gebundenerVermittler
  | keine
  deriving DecidableEq, Repr

/-- Die beiden Tätigkeiten. -/
inductive Wertpapiertaetigkeit where
  | alsWertpapiervermittler
  | alsGebundenerVermittler
  deriving DecidableEq, Repr

/-- **§ 136a Abs 3 und 8:** Ein Vermögensberater darf die eine oder die andere Form ausüben, nie beide. Ohne Wahl ist offen.
    * @key 10007517/p136a/abs3/satz1
    * @key 10007517/p136a/abs3/satz2
    * @key 10007517/p136a/abs8/satz1
    * @key 10007517/p136a/abs8/satz2 -/
def wertpapierForm (tag : Datum) (w : Vermittlerwahl) (t : Wertpapiertaetigkeit) : Option Erlaubnis :=
  seit fassung136a tag (
    match w, t with
    | .wertpapiervermittler, .alsWertpapiervermittler => .gestattet
    | .gebundenerVermittler, .alsGebundenerVermittler => .gestattet
    | .wertpapiervermittler, .alsGebundenerVermittler => .verboten
    | .gebundenerVermittler, .alsWertpapiervermittler => .verboten
    | .keine, _ => .offen)

/-- **§ 136a Abs 4 Satz 1 und Abs 9 Satz 1:** Wird eine der beiden Vermittlertätigkeiten ausgeübt, ist zusätzlich zu den Belegen nach § 339 Abs 3 der Nachweis des Vertretungsverhältnisses
    anzuschließen. Ohne diese Tätigkeit sagt der Satz nichts (`true`: hier nichts zu beanstanden).
    * @key 10007517/p136a/abs4/satz1
    * @key 10007517/p136a/abs9/satz1 -/
def anmeldungVermoegensberater (tag : Datum) (w : Vermittlerwahl) (belege339 nachweisVertretung : Bool) : Option Bool :=
  seit fassung136a tag (belege339 && (decide (w = .keine) || nachweisVertretung))

/-- **§ 136a Abs 4 Satz 2 und Abs 9 Satz 2:** Mit der Vermittlertätigkeit darf erst ab der Eintragung in das GISA begonnen werden.
    * @key 10007517/p136a/abs4/satz2
    * @key 10007517/p136a/abs9/satz2 -/
def vermittlerBeginn (tag : Datum) (eintragung : Option Datum) : Option Bool :=
  seit fassung136a tag (abEintragung tag eintragung)

/-- Was nach dem Ende des letzten Vertretungsverhältnisses zu tun ist. -/
inductive Wegfallpflicht where
  /-- Der Gewerbetreibende teilt die Endigung unverzüglich mit. -/
  | mitteilen
  /-- Die Behörde leitet unverzüglich ein Entziehungsverfahren ein und vermerkt das im GISA. -/
  | verfahrenEinleiten
  /-- Beschwerden haben keine aufschiebende Wirkung; § 361 Abs 2 erster Satz gilt nicht. -/
  | keineAufschiebung
  deriving DecidableEq, Repr

/-- **§ 136a Abs 5 Satz 1 und 3 bis 5, Abs 10 Satz 1 und 3 bis 5:** Die Pflichten nach dem Wegfall des letzten Vertretungsverhältnisses. Ohne Wegfall entstehen keine.
    * @key 10007517/p136a/abs5/satz1
    * @key 10007517/p136a/abs5/satz3
    * @key 10007517/p136a/abs5/satz4
    * @key 10007517/p136a/abs5/satz5
    * @key 10007517/p136a/abs10/satz1
    * @key 10007517/p136a/abs10/satz3
    * @key 10007517/p136a/abs10/satz4
    * @key 10007517/p136a/abs10/satz5 -/
def wegfallPflichten (tag : Datum) (letztesVertretungsverhaeltnisGeendet : Bool) : Option (List Wegfallpflicht) :=
  seit fassung136a tag (if letztesVertretungsverhaeltnisGeendet then [.mitteilen, .verfahrenEinleiten, .keineAufschiebung] else [])

/-- **§ 136a Abs 5 Satz 2 und Abs 10 Satz 2:** Wird ein Vertretungsverhältnis nicht unverzüglich nachgewiesen, ist die Berechtigung der Vermittlertätigkeit längstens binnen zwei
    Monaten zu entziehen (ab Bekanntwerden oder ab Einleitung gerechnet).
    * @key 10007517/p136a/abs5/satz2
    * @key 10007517/p136a/abs10/satz2 -/
def vertreterEntzug (tag bekanntwerden einleitung bescheid : Datum) (neuesVerhaeltnisUnverzueglichNachgewiesen : Bool) : Option Entzug :=
  seit fassung136a tag (entzugBinnenZweiMonaten bekanntwerden einleitung bescheid neuesVerhaeltnisUnverzueglichNachgewiesen)

/-- **§ 136a Abs 6 und Abs 6a Satz 7:** Gewerbliche Vermögensberater (und ihr Personal) absolvieren ab dem Kalenderjahr nach der Eintragung mindestens 20 Stunden Schulung im Jahr;
    der Lehrplan kann bei ausgenommenen Tätigkeitsbereichen weniger vorsehen (`lehrplanMindest`). Sie ersetzt die Schulung nach § 137b Abs 3 (`GewO/VersicherungsvermittlerPflichten137b`).
    Was der Lehrplan wirklich vorsieht, ist Eingabe: `none`, wenn er nichts Geringeres vorsieht.
    * @key 10007517/p136a/abs6/satz1
    * @key 10007517/p136a/abs6/satz2
    * @key 10007517/p136a/abs6/satz3
    * @key 10007517/p136a/abs6a/satz7 -/
def schulungVermoegensberater (tag : Datum) (eintragungsjahr jahr stunden : Nat) (lehrplanMindest : Option Nat) (bereicheAusgenommen : Bool) : Option Schulungsstand :=
  seit fassung136a tag (
    let mindest := match lehrplanMindest with
      | some m => if bereicheAusgenommen then min m 20 else 20
      | none => 20
    jahresschulung mindest eintragungsjahr jahr stunden)

/-- **§ 136a Abs 6a Satz 3:** Der Lehrplan hat für den Gewerbeinhaber vorzusehen, dass zumindest die Hälfte der Weiterbildungsverpflichtung nur bei bestimmten unabhängigen
    Bildungsinstitutionen durchgeführt werden darf. `true`: Von den Pflichtstunden (`pflichtstunden`: 20 oder die geringere Zahl des Lehrplans) ist mindestens die Hälfte dort
    absolviert; der Lehrplan darf mehr verlangen. Für Personal sagt der Satz nichts.
    * @key 10007517/p136a/abs6a/satz3 -/
def haelfteBeiUnabhaengigen136a (tag : Datum) (gewerbeinhaber : Bool) (pflichtstunden beiBestimmtenInstitutionen : Nat) : Option (Aussage Bool) :=
  seit fassung136a tag (
    if !gewerbeinhaber then .nichtGeregelt else .gilt (decide (pflichtstunden ≤ 2 * beiBestimmtenInstitutionen)))

/-- **§ 136a Abs 6 Satz 4:** Der Nachweis ist am Standort mindestens fünf Jahre bereitzuhalten.
    * @key 10007517/p136a/abs6/satz4 -/
def schulungsnachweisBereit (tag teilnahme : Datum) : Option Bool :=
  seit fassung136a tag (nachweisNochBereitzuhalten tag teilnahme)

/-- **§ 136a Abs 6 Satz 5:** Nur Personal, das den Anforderungen entspricht, darf eingesetzt werden.
    * @key 10007517/p136a/abs6/satz5 -/
def personalEinsetzbar (tag : Datum) (s : Schulungsstand) : Option Erlaubnis :=
  seit fassung136a tag (
    match s with | .erfuellt | .nochNichtVerlangt => .gestattet | .nichtErfuellt => .verboten | .offen => .offen)

/-- **§ 136a Abs 7 Satz 1** (gleich: § 136d Satz 1): Ein Wertpapiervermittler darf für nicht mehr als drei Unternehmen tätig sein.
    * @key 10007517/p136a/abs7/satz1 -/
def hoechstensDreiUnternehmen (tag : Datum) (anzahl : Nat) : Option Erlaubnis :=
  seit fassung136a tag (if anzahl ≤ 3 then .gestattet else .verboten)

/-- **§ 136a Abs 7 Satz 2** (gleich: § 136d Satz 2): Bei jeder Geschäftsaufnahme ist der Geschäftsherr eindeutig offen zu legen und auf die Eintragung bei der FMA hinzuweisen.
    * @key 10007517/p136a/abs7/satz2 -/
def offenlegungErfuellt (tag : Datum) (geschaeftsherrEindeutigOffengelegt : Wertung) (hinweisAufRegister : Bool) : Option Wertung :=
  seit fassung136a tag (Wertung.und geschaeftsherrEindeutigOffengelegt (.ofBool hinweisAufRegister))

/-- Wer haftet. -/
inductive Haftung136 where
  /-- Alle nach § 37 Abs 7 WAG 2018 eingetragenen Geschäftsherren haften solidarisch. -/
  | alleGeschaeftsherrenSolidarisch
  | nichtAusDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 136a Abs 7 Satz 3** (gleich: § 136d Satz 3): Fehlt die eindeutige Offenlegung des Geschäftsherrn, haften alle eingetragenen Geschäftsherren solidarisch. Der Hinweis auf das
    Register allein löst die Haftung nicht aus.
    * @key 10007517/p136a/abs7/satz3 -/
def haftungGeschaeftsherren (tag : Datum) (geschaeftsherrEindeutigOffengelegt : Wertung) : Option Haftung136 :=
  seit fassung136a tag (
    match geschaeftsherrEindeutigOffengelegt with
    | .nein => .alleGeschaeftsherrenSolidarisch | .ja => .nichtAusDiesemSatz | .offen => .offen)

/-- **§ 136a Abs 11:** Bei Annahme und Übermittlung von Aufträgen zu Veranlagungen (§ 1 Abs 1 Z 3 KMG) ist § 56 WAG 2018 einzuhalten (`ja`: Pflicht). Sonst sagt der Absatz nichts. Das KMG
    1991 ist ersetzt; die Veranlagungen stehen im KMG 2019 ebenfalls in § 1 Abs 1 Z 3.
    * @key 10007517/p136a/abs11 -/
def paragraf56WAGGilt (tag : Datum) (t : Vermoegenstaetigkeit) (annahmeUndUebermittlungVonAuftraegen : Bool) : Option Wertung :=
  seit fassung136a tag (
    if annahmeUndUebermittlungVonAuftraegen && decide (t = .veranlagungen false) then .ja else .offen)

/-! ## § 136a Abs 12: Versicherung -/

/-- Mindestsummen in Cent: je Schadensfall und für alle Schadensfälle eines Jahres. -/
structure Mindestsummen where
  jeFall : Nat
  jeJahr : Nat
  deriving DecidableEq, Repr

/-- Die im Gesetz genannten Ausgangsbeträge (Cent). -/
def textsummen136a : Mindestsummen := ⟨111167500, 166751300⟩

/-- Was zu den angepassten Mindestsummen bekannt ist. -/
inductive Summenstand136a where
  /-- Nach Angabe des Fachverbands Finanzdienstleister der Wirtschaftskammer (keine Kundmachung gefunden, nicht Gesetzesstand). -/
  | nachAngabeDesFachverbands (s : Mindestsummen)
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Beträge, die der Fachverband Finanzdienstleister seit 15. Jänner 2023 nennt (wko.at, ‚Vermögensschadenhaftpflichtversicherung‘, Seitenstand 29. Oktober 2026,
    abgerufen am 25. Dezember 2026): 1 503 730 Euro je Schadensfall und 2 255 594 Euro je Jahr; die nächste Anpassung nennt er mit 15. Jänner 2028. -/
def fachverbandssummen136a : Mindestsummen := ⟨150373000, 225559400⟩

/-- Ab diesem Tag gelten nach dem Fachverband diese Beträge. -/
def fachverbandAb : Datum := ⟨2023, 1, 15⟩
/-- Ab diesem Tag steht nach § 136a Abs 12 Satz 3 die nächste Anpassung an. -/
def fachverbandBis : Datum := ⟨2028, 1, 15⟩

/-- **§ 136a Abs 12 Satz 1 und 3:** Welche Beträge gelten? Ab 15. Jänner 2013 und dann alle fünf Jahre ändern sie sich nach dem Verbraucherpreisindex und werden auf volle Euro
    aufgerundet. Eine Kundmachung der angepassten Beträge wurde nicht gefunden (Bundesgesetzblatt durchsucht). Für die Zeit vom 15. Jänner 2023 bis zur nächsten Anpassung gibt das Modell
    die Zahlen des Fachverbands als solche aus, sonst `unbekannt`, nie die Beträge des Gesetzestexts als heutige. `none`: vor der gelesenen Fassung.
    * @key 10007517/p136a/abs12/satz1
    * @key 10007517/p136a/abs12/satz3 -/
def mindestsummen136a (tag : Datum) : Option Summenstand136a :=
  seit fassung136a tag (
    if Datum.le fachverbandAb tag && Datum.lt tag fachverbandBis then .nachAngabeDesFachverbands fachverbandssummen136a else .unbekannt)

/-- Ergebnis der Versicherungsprüfung. -/
inductive Versicherungsstand where
  /-- Reicht für die belegten Beträge (Eingabe). -/
  | genuegt
  | genuegtNicht
  /-- Reicht für die Beträge, die der Fachverband nennt; nicht Gesetzesstand. -/
  | genuegtNachFachverband
  | genuegtNichtNachFachverband
  /-- § 136a Abs 12 Satz 2: Für die Tätigkeit besteht schon eine Haftungsabsicherung. -/
  | nichtNoetig
  | offen
  deriving DecidableEq, Repr

/-- Reichen die Summen? -/
def summenReichen (m : Mindestsummen) (summeJeFall summeJeJahr : Nat) : Bool := decide (m.jeFall ≤ summeJeFall) && decide (m.jeJahr ≤ summeJeJahr)

/-- **§ 136a Abs 12 Satz 1 bis 3 und 5:** Reicht die Versicherung? Nicht nötig für Tätigkeiten mit Haftungsabsicherung nach Abs 4 oder 9 oder § 137c. Bei Vermittlung von
    Hypothekarkrediten muss aus den Summen auch die Berufshaftpflicht nach Art 1 der Delegierten Verordnung (EU) 1125/2014 zur Verfügung stehen. `angepasst`: belegte Beträge (etwa aus
    einer Kundmachung). Ohne sie gelten nur als Angabe die Zahlen des Fachverbands (`mindestsummen136a`), sonst ist offen.
    * @key 10007517/p136a/abs12/satz1
    * @key 10007517/p136a/abs12/satz2
    * @key 10007517/p136a/abs12/satz5 -/
def versicherung136a (tag : Datum) (angepasst : Option Mindestsummen) (andereAbsicherung : Bool) (summeJeFall summeJeJahr : Nat)
    (hypothekarVermittlung hypothekarDeckung : Bool) : Option Versicherungsstand :=
  seit fassung136a tag (
    if andereAbsicherung then .nichtNoetig
    else if hypothekarVermittlung && !hypothekarDeckung then .genuegtNicht
    else match angepasst with
      | some m => if summenReichen m summeJeFall summeJeJahr then .genuegt else .genuegtNicht
      | none =>
        match mindestsummen136a tag with
        | some (.nachAngabeDesFachverbands m) => if summenReichen m summeJeFall summeJeJahr then .genuegtNachFachverband else .genuegtNichtNachFachverband
        | _ => .offen)

/-- **§ 136a Abs 12 Satz 4, sinngemäß § 117 Abs 8:** Ist die Anmeldung vollständig? Zu den Erfordernissen nach § 339 Abs 3 kommt der Nachweis der Versicherung. Übt der Anmelder nur
    Tätigkeiten aus, für die eine andere Haftungsabsicherung besteht (Satz 2), ist offen, ob es den Nachweis braucht.
    * @key 10007517/p136a/abs12/satz4 -/
def anmeldung136a (tag : Datum) (erfordernisseP339Abs3 versicherungsnachweis nurAbgesicherteTaetigkeiten : Bool) : Option Wertung :=
  seit fassung136a tag (
    if !erfordernisseP339Abs3 then .nein
    else if versicherungsnachweis then .ja
    else if nurAbgesicherteTaetigkeiten then .offen else .nein)

/-- **§ 136a Abs 12 Satz 4, sinngemäß § 117 Abs 9:** § 92 und §§ 158b bis 158i VersVG mit zwei Monaten Nachhaftung gegenüber Dritten. Gerechnet wie dort: Wirkt der Umstand gegen den
    Dritten?
    * @key 10007517/p136a/abs12/satz4 -/
def nachhaftungZweiMonate (tag anzeigeBehoerde : Datum) : Option Bool :=
  seit fassung136a tag (Datum.lt (Datum.plusMonate anzeigeBehoerde 2) tag)

/-- **§ 136a Abs 12 Satz 4, sinngemäß § 117 Abs 10:** Entziehung binnen zwei Monaten nach Wegfall der Versicherung.
    * @key 10007517/p136a/abs12/satz4 -/
def versicherungsentzug (tag wegfall einleitung bescheid : Datum) (neueUnverzueglichNachgewiesen : Bool) : Option Entzug :=
  seit fassung136a tag (entzugBinnenZweiMonaten wegfall einleitung bescheid neueUnverzueglichNachgewiesen)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem fuehrungskraefte :
    fuehrungskraefteVermittlung tag0 true true = some .nebenrecht ∧ fuehrungskraefteVermittlung tag0 true false = some .ausDieserStelleNicht ∧
    fuehrungskraefteVermittlung tag0 false true = some .ausDieserStelleNicht ∧
    istFuehrungskraft tag0 .ja .ja 700000 700000 = some .ja ∧ istFuehrungskraft tag0 .ja .ja 699999 700000 = some .nein ∧
    istFuehrungskraft tag0 .offen .ja 700000 700000 = some .offen ∧ istFuehrungskraft tag0 .offen .ja 0 700000 = some .nein ∧
    istFuehrungskraft tag0 .ja .nein 700000 700000 = some .nein := by decide

theorem taetigkeiten_vermoegensberater :
    unternehmensberaterLeistung tag0 .sanierungsUndInsolvenzberatung = some .nebenrecht ∧ unternehmensberaterLeistung tag0 .andere = some .offen ∧
    vermoegensberaterTaetigkeit tag0 (.beratung false) = some .nebenrecht ∧ vermoegensberaterTaetigkeit tag0 (.beratung true) = some .ausDieserStelleNicht ∧
    vermoegensberaterTaetigkeit tag0 (.veranlagungen true) = some .ausDieserStelleNicht ∧ vermoegensberaterTaetigkeit tag0 .kredite = some .nebenrecht ∧
    vermoegensberaterTaetigkeit tag0 .schuldnerberatung = some .ausDieserStelleNicht ∧
    versicherungsrechtGilt tag0 .lebenUnfall = some true ∧ versicherungsrechtGilt tag0 .kredite = some false := by decide

/-- Nie beide Formen: Wer die eine gewählt hat, dem ist die andere verboten. -/
theorem nie_beide_formen (w : Vermittlerwahl) :
    ¬ (wertpapierForm tag0 w .alsWertpapiervermittler = some .gestattet ∧ wertpapierForm tag0 w .alsGebundenerVermittler = some .gestattet) := by
  cases w <;> decide

theorem anmeldung_und_beginn :
    anmeldungVermoegensberater tag0 .wertpapiervermittler true false = some false ∧
    anmeldungVermoegensberater tag0 .gebundenerVermittler true true = some true ∧
    anmeldungVermoegensberater tag0 .keine true false = some true ∧ anmeldungVermoegensberater tag0 .keine false false = some false ∧
    vermittlerBeginn tag0 (some ⟨2026, 12, 25⟩) = some true ∧ vermittlerBeginn tag0 (some ⟨2026, 12, 26⟩) = some false ∧
    vermittlerBeginn tag0 none = some false ∧
    wegfallPflichten tag0 true = some [.mitteilen, .verfahrenEinleiten, .keineAufschiebung] ∧ wegfallPflichten tag0 false = some [] := by decide

/-- Bekanntwerden am 4. Jänner 2027, Einleitung am 11.: Entziehung am 4. März sicher rechtzeitig, am 8. März offen, am 12. März zu spät. -/
theorem entzug_binnen_zwei :
    vertreterEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false = some (.entzugInDerFrist .ja) ∧
    vertreterEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 8⟩ false = some (.entzugInDerFrist .offen) ∧
    vertreterEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ false = some (.entzugInDerFrist .nein) ∧
    vertreterEntzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ true = some .offen ∧
    versicherungsentzug ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false = some (.entzugInDerFrist .ja) := by decide +kernel

theorem schulung_vermoegensberater :
    schulungVermoegensberater tag0 2026 2026 0 none false = some .nochNichtVerlangt ∧ schulungVermoegensberater tag0 2026 2027 20 none false = some .erfuellt ∧
    schulungVermoegensberater tag0 2026 2027 19 none false = some .nichtErfuellt ∧ schulungVermoegensberater tag0 2026 2027 10 (some 10) true = some .erfuellt ∧
    schulungVermoegensberater tag0 2026 2027 10 (some 10) false = some .nichtErfuellt ∧
    schulungVermoegensberater tag0 2026 2027 20 (some 30) true = some .erfuellt ∧
    schulungsnachweisBereit ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧ schulungsnachweisBereit ⟨2031, 3, 2⟩ ⟨2026, 3, 1⟩ = some false ∧
    personalEinsetzbar tag0 .nichtErfuellt = some .verboten ∧ personalEinsetzbar tag0 .erfuellt = some .gestattet ∧
    personalEinsetzbar tag0 .nochNichtVerlangt = some .gestattet ∧ personalEinsetzbar tag0 .offen = some .offen := by decide +kernel

theorem drei_unternehmen_und_haftung :
    hoechstensDreiUnternehmen tag0 3 = some .gestattet ∧ hoechstensDreiUnternehmen tag0 4 = some .verboten ∧
    offenlegungErfuellt tag0 .ja true = some .ja ∧ offenlegungErfuellt tag0 .ja false = some .nein ∧
    haftungGeschaeftsherren tag0 .nein = some .alleGeschaeftsherrenSolidarisch ∧ haftungGeschaeftsherren tag0 .ja = some .nichtAusDiesemSatz ∧
    haftungGeschaeftsherren tag0 .offen = some .offen ∧ paragraf56WAGGilt tag0 (.veranlagungen false) true = some .ja ∧ paragraf56WAGGilt tag0 (.veranlagungen false) false = some .offen ∧
    paragraf56WAGGilt tag0 .kredite true = some .offen := by decide

theorem versicherung_vermoegensberater :
    mindestsummen136a tag0 = some (.nachAngabeDesFachverbands fachverbandssummen136a) ∧ mindestsummen136a ⟨2023, 1, 14⟩ = some .unbekannt ∧
    mindestsummen136a ⟨2023, 1, 15⟩ = some (.nachAngabeDesFachverbands fachverbandssummen136a) ∧ mindestsummen136a ⟨2028, 1, 14⟩ = some (.nachAngabeDesFachverbands fachverbandssummen136a) ∧
    mindestsummen136a ⟨2028, 1, 15⟩ = some .unbekannt ∧ mindestsummen136a ⟨2019, 1, 27⟩ = none ∧
    versicherung136a tag0 none true 0 0 false false = some .nichtNoetig ∧
    versicherung136a tag0 none false 150373000 225559400 false false = some .genuegtNachFachverband ∧
    versicherung136a tag0 none false 150372999 225559400 false false = some .genuegtNichtNachFachverband ∧
    versicherung136a tag0 none false 150373000 225559399 false false = some .genuegtNichtNachFachverband ∧
    versicherung136a ⟨2028, 1, 15⟩ none false 999999999 999999999 false false = some .offen ∧
    versicherung136a tag0 none false 0 0 true false = some .genuegtNicht ∧
    versicherung136a tag0 (some textsummen136a) false 111167500 166751300 true true = some .genuegt ∧
    versicherung136a tag0 (some textsummen136a) false 111167499 166751300 false false = some .genuegtNicht ∧
    versicherung136a tag0 (some textsummen136a) false 111167500 166751299 false false = some .genuegtNicht ∧
    nachhaftungZweiMonate ⟨2027, 3, 10⟩ ⟨2027, 1, 10⟩ = some false ∧ nachhaftungZweiMonate ⟨2027, 3, 11⟩ ⟨2027, 1, 10⟩ = some true := by decide +kernel

/-- Anmeldung mit Versicherungsnachweis; die Hälfte der Weiterbildung bei unabhängigen Instituten. -/
theorem anmeldung_und_institutionen136a :
    anmeldung136a tag0 true true false = some .ja ∧ anmeldung136a tag0 true false false = some .nein ∧ anmeldung136a tag0 true false true = some .offen ∧
    anmeldung136a tag0 false true false = some .nein ∧ anmeldung136a tag0 false false true = some .nein ∧
    haelfteBeiUnabhaengigen136a tag0 true 20 10 = some (.gilt true) ∧ haelfteBeiUnabhaengigen136a tag0 true 20 9 = some (.gilt false) ∧
    haelfteBeiUnabhaengigen136a tag0 true 11 5 = some (.gilt false) ∧ haelfteBeiUnabhaengigen136a tag0 true 11 6 = some (.gilt true) ∧
    haelfteBeiUnabhaengigen136a tag0 false 20 20 = some .nichtGeregelt ∧
    (anmeldung136a ⟨2019, 1, 27⟩ true true false).isNone = true ∧ (haelfteBeiUnabhaengigen136a ⟨2019, 1, 27⟩ true 20 10).isNone = true := by decide +kernel

theorem fassungsgrenzen_136_136a :
    unternehmensberaterLeistung ⟨2017, 7, 17⟩ .andere = none ∧ (unternehmensberaterLeistung ⟨2017, 7, 18⟩ .andere).isSome = true ∧
    vermoegensberaterTaetigkeit ⟨2019, 1, 27⟩ .kredite = none ∧ (vermoegensberaterTaetigkeit ⟨2019, 1, 28⟩ .kredite).isSome = true := by decide

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_unternehmensberatung :
    (fuehrungskraefteVermittlung ⟨2017, 7, 17⟩ true true).isNone = true ∧ (fuehrungskraefteVermittlung ⟨2017, 7, 18⟩ true true).isSome = true ∧
    (istFuehrungskraft ⟨2017, 7, 17⟩ .ja .ja 100 100).isNone = true ∧ (istFuehrungskraft ⟨2017, 7, 18⟩ .ja .ja 100 100).isSome = true ∧
    (versicherung136a ⟨2019, 1, 27⟩ none true 0 0 false false).isNone = true ∧ (versicherung136a ⟨2019, 1, 28⟩ none true 0 0 false false).isSome = true ∧
    (anmeldung136a ⟨2019, 1, 27⟩ true true false).isNone = true ∧ (anmeldung136a ⟨2019, 1, 28⟩ true true false).isSome = true := by decide +kernel

/-- Der Lehrplan senkt die 20 Stunden nur für ausgenommene Bereiche; der letzte Bereithaltetag. -/
theorem stundenraender :
    schulungVermoegensberater tag0 2026 2027 19 (some 20) true = some .nichtErfuellt ∧
    schulungVermoegensberater tag0 2026 2027 19 (some 10) false = some .nichtErfuellt ∧
    schulungVermoegensberater tag0 2026 2027 20 (some 10) false = some .erfuellt ∧
    nachweisNochBereitzuhalten ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = true := by decide +kernel

end AustrianLawLean.GewO.Vermoegensberatung136
