import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Finanzierung der Universitäten aus Bundesmitteln (§§ 12 bis 12b UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 12 (`NOR40232308`), § 12a (`NOR40200469`), § 12b (`NOR40252836`).

Zitate:
* **§ 12 UG:**
  * § 12 Abs 2 Satz 1: „Die Bundesministerin oder der Bundesminister hat im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen bis spätestens 31. Oktober des zweiten Jahres jeder Leistungsvereinbarungsperiode gemäß § 13 unter Berücksichtigung der zu erwartenden Studierendenzahlen und der Betreuungsverhältnisse den für die nächste Leistungsvereinbarungsperiode zur Finanzierung der Universitäten zur Verfügung stehenden Gesamtbetrag und dessen Aufteilung auf Budgetsäulen für die universitären Leistungsbereiche“
  * § 12 Abs 2 Z 1: „Lehre (‚Budgetsäule Lehre‘),“
  * § 12 Abs 2 Z 2: „Forschung bzw. Entwicklung und Erschließung der Künste (‚Budgetsäule Forschung bzw. EEK‘) und“
  * § 12 Abs 2 Z 3: „Infrastruktur und strategische Entwicklung (‚Budgetsäule Infrastruktur und strategische Entwicklung‘)“
  * § 12 Abs 2 Schlussteil: „festzusetzen und darüber das Einvernehmen gemäß § 60 des Bundeshaushaltsgesetzes 2013 (BHG 2013), BGBl. I Nr. 139/2009, in der Fassung des Bundesgesetzes BGBl. I Nr. 53/2017, herzustellen.“
  * § 12 Abs 3 Satz 2: „Von den Budgetsäulen Lehre und Forschung bzw. EEK darf jedoch nur ein Anteil von jeweils bis zu 2 vH der Budgetsäule Infrastruktur und strategische Entwicklung zugeschlagen werden.“
  * § 12 Abs 3 Satz 3: „Im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen kann auch ein höherer Anteil der Budgetsäule Infrastruktur und strategische Entwicklung zugeschlagen werden.“
  * § 12 Abs 4 Z 1 lit b: „Betrag, welcher anhand von mindestens einem wettbewerbsorientierten Indikator berechnet wird und höchstens 20 vH der Budgetsäule Lehre betragen darf.“
  * § 12 Abs 4 Z 2 lit b: „Betrag für die Universitäten gemäß § 6 Abs. 1 Z 1 bis 15 (‚wissenschaftliche Universitäten‘), welcher anhand von mindestens einem wettbewerbsorientierten Indikator berechnet wird;“
  * § 12 Abs 4 Z 2 lit c: „Betrag für die Universitäten gemäß § 6 Abs. 1 Z 16 bis 21 (‚künstlerische Universitäten‘), welcher anhand von mindestens einem wettbewerbsorientierten Indikator berechnet wird,“
  * § 12 Abs 4 Z 2 Schlussteil: „wobei die Beträge gemäß lit. b und c gemeinsam höchstens 20 vH der Säule Forschung bzw. EEK betragen dürfen.“
  * § 12 Abs 10 Satz 1: „Die Bundesministerin oder der Bundesminister kann bis zu 2 vH des Gesamtbetrags gemäß Abs. 2 für besondere Finanzierungserfordernisse sowie zur Ergänzung von Leistungsvereinbarungen gemäß § 13 einbehalten.“
  * § 12 Abs 10 Satz 2: „Die einbehaltenen Mittel müssen den Universitäten in voller Höhe zur Verfügung gestellt werden.“
* **§ 12a UG:**
  * § 12a Abs 2 Z 1 lit b Satz 2: „Jede Universität erhält jenen Anteil aus diesem Betrag, der ihrem Anteil am Indikatorwert aller Universitäten entspricht.“
  * § 12a Abs 2 Z 2 lit b Satz 2: „Jede Universität gemäß § 6 Abs. 1 Z 1 bis 15 erhält jenen Anteil aus diesem Betrag, der ihrem Anteil am Indikatorwert aller Universitäten gemäß § 6 Abs. 1 Z 1 bis 15 entspricht.“
  * § 12a Abs 2 Z 2 lit b Satz 3: „Jede Universität gemäß § 6 Abs. 1 Z 16 bis 21 erhält jenen Anteil aus diesem Betrag, der ihrem Anteil am Indikatorwert aller Universitäten gemäß § 6 Abs. 1 Z 16 bis 21 entspricht.“
  * § 12a Abs 3 Satz 3: „Eine allfällige Reduktion des Globalbudgets einer Universität beträgt im ersten Jahr der dreijährigen Leistungsvereinbarungsperiode höchstens 2 vH, im zweiten Jahr höchstens 4 vH und im dritten Jahr höchstens 6 vH eines Drittels des für die vorangegangene dreijährige Periode festgesetzten Globalbudgets.“
  * § 12a Abs 4 Satz 1: „Zur Sicherstellung der Umsetzung der Maßnahmen zur sozialen Dimension in der Lehre sowie zur Einbeziehung von unterrepräsentierten Gruppen in die Hochschulbildung gemäß § 13 Abs. 2 Z 1 lit. g kann die Bundesministerin oder der Bundesminister bis zu 0,5 vH des Globalbudgets einbehalten.“
  * § 12a Abs 4 Satz 2: „Der einbehaltene Betrag wird bei Nachweis der Umsetzung der in der Leistungsvereinbarung vereinbarten Maßnahmen ausbezahlt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Ab der Leistungsvereinbarungsperiode 2019 bis 2021 (§ 143 Abs 49 Satz 2); die Frist nach § 12 Abs 2 rechnet nur für solche Perioden. § 143 Abs 102 und 108 verlangen eine neue Festsetzung für die Periode 2025 bis 2027; das ist nicht gerechnet.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Gelesen sind Rechtssätze, nicht die Volltexte. Zu § 12a keine Treffer, § 12b nicht abgefragt.

* **OGH 2 Ob 92/11k** (30. August 2012): RS0128453 (die Finanzierungspflicht des § 12 Abs 1 ist mit den Aufgaben nach § 3 und der Leistungsvereinbarung verknüpft), RS0128454 (Globalbudget aus Grund- und formelgebundenem Budget, frei disponierbar), RS0128456 (der spätere Kodex der §§ 12 ff derogiert § 3 Abs 3 Errichtungsgesetz 1973). Alle stammen aus der Zeit vor der heutigen Fassung der §§ 12 bis 12b; die neuen Regeln (Basisindikatoren, Wettbewerbsanteile) berühren sie nicht. Keine Funktion stützt sich darauf.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Das Globalbudget darf je Jahr um höchstens 2, 4 und 6 vH eines Drittels des Vorperiodenbudgets sinken (`uni_globalbudget`).**

## Annahmen

* Verordnungen nach §§ 12 und 12a (Universitätsfinanzierungsverordnung, BGBl II 2018/202, § 2 in der Fassung `NOR40264886`: Indikatoren und Gewichte) sind nicht gerechnet; Anteile und Beträge sind Eingaben.
* Geld in Cent; die Indikatorwerte sind Eingaben.
* § 12 Abs 3: ‚Anteil von jeweils bis zu 2 vH‘ ist als Anteil der abgebenden Säule gelesen.

## Nicht modelliert

* @nicht-modelliert 20002128/p12/abs1: Finanzierungspflicht und Kriterien ohne Maß; RS0128453 nur im Kopf.
* @nicht-modelliert 20002128/p12/abs3/satz1: Verschiebung im Zuge der Verhandlungen, ohne Grenze außer Satz 2 und 3.
* @nicht-modelliert 20002128/p12/abs4/satz1: Einleitung der Zusammensetzung.
* @nicht-modelliert 20002128/p12/abs4/z1/satz1: Einleitung.
* @nicht-modelliert 20002128/p12/abs4/z1/lita: Zahl der Studienplätze aus dem Basisindikator (Verordnung).
* @nicht-modelliert 20002128/p12/abs4/z2/satz1: Einleitung.
* @nicht-modelliert 20002128/p12/abs4/z2/lita: Zahl der Vollzeitäquivalente aus dem Basisindikator (Verordnung).
* @nicht-modelliert 20002128/p12/abs4/z3: Bestandteile der Säule Infrastruktur, Höhe nach Bedarf.
* @nicht-modelliert 20002128/p12/abs5: Gewichtung der Fächergruppen durch Verordnung.
* @nicht-modelliert 20002128/p12/abs6: Ermittlung der Finanzierungssätze durch Verordnung.
* @nicht-modelliert 20002128/p12/abs7: Verordnungsinhalt.
* @nicht-modelliert 20002128/p12/abs8: Erhöhung um Bezugserhöhungen des Bundespersonals; historischer Personenkreis am Stichtag, keine Entscheidung eines Einzelnen.
* @nicht-modelliert 20002128/p12/abs9: Deckel zur Erhöhung nach Abs 8.
* @nicht-modelliert 20002128/p12/abs11/satz1: Ausweisungspflicht.
* @nicht-modelliert 20002128/p12/abs11/satz2: Drittmittelerlöse verbleiben der Universität und mindern die Zuweisung nicht: kein Rechenschritt.
* @nicht-modelliert 20002128/p12/abs12: Monatliche Zuteilung, veränderbar.
* @nicht-modelliert 20002128/p12/abs13: Sanierungskonzept bei Zahlungsunfähigkeit, Ermessen.
* @nicht-modelliert 20002128/p12a/abs1: Globalbudget und freie Verfügung im Rahmen der Aufgaben.
* @nicht-modelliert 20002128/p12a/abs2/satz1: Einleitung.
* @nicht-modelliert 20002128/p12a/abs2/z1/satz1: Einleitung.
* @nicht-modelliert 20002128/p12a/abs2/z1/lita: Finanzierungssatz je Studienplatz (Sätze durch Verordnung).
* @nicht-modelliert 20002128/p12a/abs2/z1/litb/satz1: Wettbewerbsorientierter Betrag; die Aufteilung rechnet `indikatoranteilCent`.
* @nicht-modelliert 20002128/p12a/abs2/z2/satz1: Einleitung.
* @nicht-modelliert 20002128/p12a/abs2/z2/lita: Finanzierungssatz je Vollzeitäquivalent (Verordnung).
* @nicht-modelliert 20002128/p12a/abs2/z2/litb/satz1: Wettbewerbsorientierter Betrag; die Aufteilung rechnet `indikatoranteilCent`.
* @nicht-modelliert 20002128/p12a/abs2/z3: Teilbetrag Infrastruktur nach Bedarf.
* @nicht-modelliert 20002128/p12a/abs3/satz1: Festlegung im Voraus für drei Jahre, ohne Voraussetzung.
* @nicht-modelliert 20002128/p12a/abs3/satz2: Jährliche Ermittlung der Indikatorbeträge.
* @nicht-modelliert 20002128/p12b: Gesamtösterreichischer Entwicklungsplan: Planungsaufgabe mit Fristen für Behörden, ohne Rechtsfolge für Einzelne.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12–12b UG: Budgetsäulen, Höchstanteile, Anteil nach Indikator, Kürzungsgrenzen | `uni_budget_grenzen`, `uni_globalbudget`

set_option autoImplicit false

namespace AustrianLawLean.UG.Finanzierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- §§ 12, 12a und 12b in der Fassung BGBl I 8/2018 gelten erstmals für die Leistungsvereinbarungsperiode 2019 bis 2021
    (§ 143 Abs 49 Satz 2). `periodenBeginn`: erstes Jahr der Periode. -/
def abPeriode : Nat := 2019

/-- § 12 Abs 2 Satz 1: Die Bundesministerin oder der Bundesminister setzt den Gesamtbetrag und seine Aufteilung auf die
    Budgetsäulen bis spätestens 31. Oktober des zweiten Jahres jeder Periode für die nächste fest.
    * @key 20002128/p12/abs2/satz1
    * @key 20002128/p12/abs2/z1
    * @key 20002128/p12/abs2/z2
    * @key 20002128/p12/abs2/z3
    * @key 20002128/p12/abs2/s1 -/
def gesamtbetragFestgesetztRechtzeitig (periodenBeginn : Nat) (tag : Datum) : Wertung :=
  if decide (periodenBeginn < abPeriode) then .offen
  else rechtzeitigMitOderOhneVerschiebung ⟨periodenBeginn + 1, 10, 31⟩ tag

/-- § 12 Abs 3 Satz 2 und 3: Aus den Säulen Lehre und Forschung darf je bis zu 2 vH der Säule in die Säule Infrastruktur
    verschoben werden, mehr nur im Einvernehmen mit dem Finanzministerium.
    * @key 20002128/p12/abs3/satz2
    * @key 20002128/p12/abs3/satz3 -/
def verschiebungZulaessig (saeuleCent verschobenCent : Nat) (einvernehmenBMF : Bool) : Wertung :=
  if decide (saeuleCent < verschobenCent) then .offen
  else ofBool (decide (50 * verschobenCent ≤ saeuleCent) || einvernehmenBMF)

/-- § 12 Abs 4 Z 1 lit b: Der wettbewerbsorientierte Betrag beträgt höchstens 20 vH der Säule Lehre.
    * @key 20002128/p12/abs4/z1/litb -/
def lehreWettbewerbImRahmen (saeuleCent betragCent : Nat) : Bool := decide (5 * betragCent ≤ saeuleCent)

/-- § 12 Abs 4 Z 2 Schlussteil: Die Beträge nach lit b und c betragen gemeinsam höchstens 20 vH der Säule Forschung.
    * @key 20002128/p12/abs4/z2/litb
    * @key 20002128/p12/abs4/z2/litc
    * @key 20002128/p12/abs4/z2/s1 -/
def forschungWettbewerbImRahmen (saeuleCent wissenschaftlichCent kuenstlerischCent : Nat) : Bool :=
  decide (5 * (wissenschaftlichCent + kuenstlerischCent) ≤ saeuleCent)

/-- § 12 Abs 10 Satz 1: Einbehalten werden dürfen höchstens 2 vH des Gesamtbetrags.
    * @key 20002128/p12/abs10/satz1 -/
def einbehaltBundImRahmen (gesamtCent einbehaltCent : Nat) : Bool := decide (50 * einbehaltCent ≤ gesamtCent)

/-- § 12 Abs 10 Satz 2: Die einbehaltenen Mittel müssen den Universitäten in voller Höhe zur Verfügung gestellt werden.
    * @key 20002128/p12/abs10/satz2 -/
def einbehaltAusgeschoepft (einbehaltCent ausgezahltCent : Nat) : Wertung := if decide (ausgezahltCent < einbehaltCent) then .nein else .ja

/-- § 12a Abs 2 Z 1 lit b Satz 2 (und Z 2 lit b): Jede Universität erhält ihren Anteil am Betrag nach ihrem Anteil am
    Indikatorwert aller. Ergebnis abgerundet auf Cent (Lesart: keine Rundungsregel); ohne Indikatorwert offen.
    * @key 20002128/p12a/abs2/z1/litb/satz2
    * @key 20002128/p12a/abs2/z2/litb/satz2
    * @key 20002128/p12a/abs2/z2/litb/satz3 -/
def indikatoranteilCent (topfCent eigenerWert summeWerte : Nat) : Option Nat :=
  if summeWerte == 0 || decide (summeWerte < eigenerWert) then none else some (topfCent * eigenerWert / summeWerte)

/-- § 12a Abs 3 Satz 3: Höchstbetrag einer Reduktion des Globalbudgets im `jahr` (1 bis 3) der Periode: 2, 4 oder 6 vH eines
    Drittels des für die vorangegangene Periode festgesetzten Globalbudgets.
    * @key 20002128/p12a/abs3/satz3 -/
def kuerzungZulaessig (jahr vorperiodeCent reduktionCent : Nat) : Wertung :=
  if jahr == 1 || jahr == 2 || jahr == 3 then ofBool (decide (300 * reduktionCent ≤ vorperiodeCent * (2 * jahr))) else .offen

/-- § 12a Abs 4: Bis zu 0,5 vH des Globalbudgets können einbehalten werden; ausgezahlt wird bei Nachweis der Umsetzung.
    * @key 20002128/p12a/abs4/satz1
    * @key 20002128/p12a/abs4/satz2 -/
def sozialEinbehaltImRahmen (globalbudgetCent einbehaltCent : Nat) : Bool := decide (200 * einbehaltCent ≤ globalbudgetCent)

/-- § 12a Abs 4 Satz 2.
    * @key 20002128/p12a/abs4/satz2 -/
def sozialEinbehaltAuszuzahlen (nachgewiesen : Bool) : Wertung := if nachgewiesen then .ja else .offen

/-- **Fristen und Grenzen der Budgetsäulen.** -/
theorem uni_budget_grenzen :
    gesamtbetragFestgesetztRechtzeitig 2025 ⟨2026, 11, 2⟩ = .offen ∧ gesamtbetragFestgesetztRechtzeitig 2025 ⟨2026, 10, 30⟩ = .ja ∧
    gesamtbetragFestgesetztRechtzeitig 2025 ⟨2026, 11, 3⟩ = .nein ∧ gesamtbetragFestgesetztRechtzeitig 2018 ⟨2019, 1, 1⟩ = .offen ∧
    gesamtbetragFestgesetztRechtzeitig 2019 ⟨2020, 1, 1⟩ = .ja ∧
    verschiebungZulaessig 100 2 false = .ja ∧ verschiebungZulaessig 100 3 false = .nein ∧ verschiebungZulaessig 100 3 true = .ja ∧
    verschiebungZulaessig 100 101 true = .offen ∧ verschiebungZulaessig 100 100 true = .ja ∧
    lehreWettbewerbImRahmen 100 20 = true ∧ lehreWettbewerbImRahmen 100 21 = false ∧
    forschungWettbewerbImRahmen 100 10 10 = true ∧ forschungWettbewerbImRahmen 100 11 10 = false ∧
    einbehaltBundImRahmen 100 2 = true ∧ einbehaltBundImRahmen 100 3 = false ∧
    einbehaltAusgeschoepft 100 99 = .nein ∧ einbehaltAusgeschoepft 100 100 = .ja ∧
    gesamtbetragFestgesetztRechtzeitig 2029 ⟨2030, 11, 1⟩ = .nein ∧ verschiebungZulaessig 49 1 false = .nein ∧
    einbehaltBundImRahmen 49 1 = false ∧ sozialEinbehaltImRahmen 199 1 = false := by decide +kernel

/-- **Aufteilung nach Indikator und Schutz vor Kürzungen.** -/
theorem uni_globalbudget :
    indikatoranteilCent 1000 25 100 = some 250 ∧ indikatoranteilCent 1000 1 3 = some 333 ∧ indikatoranteilCent 1000 0 0 = none ∧
    indikatoranteilCent 1000 101 100 = none ∧ indikatoranteilCent 1000 100 100 = some 1000 ∧
    kuerzungZulaessig 1 30000 200 = .ja ∧ kuerzungZulaessig 1 30000 201 = .nein ∧
    kuerzungZulaessig 2 30000 400 = .ja ∧ kuerzungZulaessig 2 30000 401 = .nein ∧
    kuerzungZulaessig 3 30000 600 = .ja ∧ kuerzungZulaessig 3 30000 601 = .nein ∧ kuerzungZulaessig 0 30000 0 = .offen ∧
    kuerzungZulaessig 4 30000 0 = .offen ∧ sozialEinbehaltImRahmen 200 1 = true ∧ sozialEinbehaltImRahmen 200 2 = false ∧
    sozialEinbehaltAuszuzahlen true = .ja ∧ sozialEinbehaltAuszuzahlen false = .offen := by decide

end AustrianLawLean.UG.Finanzierung
