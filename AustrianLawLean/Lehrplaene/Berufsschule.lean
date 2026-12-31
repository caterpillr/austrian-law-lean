import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrpläne für Berufsschulen (Lehrplan 2016): Rahmen, Aufgaben der Bildungsdirektion, Inkrafttreten (§§ 1 bis 6)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrpläne für Berufsschulen (Lehrplan 2016) (Verordnung,
Gesetzesnummer `20009625`): § 1 (`NOR40256030`), § 2 (`NOR40207717`), § 3 (`NOR40225775`), § 4 (`NOR40207719`), § 5 (`NOR40186264`),
§ 5a (`NOR40207720`), § 6 (`NOR40256031`), Art. 2 (`NOR40186266`).

Zitate:
* **§ 3 Abs 1a:** „Es sind jedoch jedenfalls zumindest 280 Unterrichtsstunden pro Schulstufe vorzusehen.“
* **§ 3 Abs 3:** „Im Rahmen der zusätzlichen Lehrplanbestimmungen im Sinne des Abs. 1 hat die Bildungsdirektion für den oder die
  praktischen Unterrichtsgegenstand bzw. -gegenstände zusammen bis zu einem Drittel der Gesamtstundenzahl ohne Religionsunterricht
  vorzusehen.“
* **§ 6 Abs 1:** „Die Bildungsdirektion wird gemäß § 6 Abs. 1 des Schulorganisationsgesetzes ermächtigt, die in den nachstehenden Absätzen
  vorgesehenen Inkrafttretenstermine um bis zu einem Jahr zu verschieben, soweit dies aus organisatorischen Gründen (zB aus Gründen der
  Lehrerinnen- und Lehrerversorgung oder aus räumlichen Gründen) erforderlich ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: VfGH mit den Suchworten „Lehrplanverordnung“ (zwei Treffer; einer betrifft die frühere Lehrplanverordnung für
Berufsschulen BGBl. Nr. 430/1976 und § 6 Abs 4 SchOG, nicht diese Verordnung). Sonst nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Die Fassung 2016 läuft seit 2019/20 in allen vier Klassen (`lehrplan2016`); die Bildungsdirektion kann einen Beginn um bis zu ein Jahr
  verschieben (`verschiebung`).

## Annahmen

* Schuljahr mit Beginnjahr; Stunden sind Unterrichtsstunden.

## Nicht modelliert

* Die Zuordnung der Lehrberufe zu den Anlagen, die Anlagen selbst und die Änderungen einzelner Anlagen (§ 6 Abs 3 bis 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5a, 6 Lehrpläne für Berufsschulen | `lehrplan2016`, `verschiebung`, `berufsschule_stunden_grenzen`

namespace AustrianLawLean.Lehrplaene.Berufsschule

open AustrianLawLean.Lehrplaene

/-- § 2: Sieht eine Anlage einen Stundenrahmen vor, legt die Bildungsdirektion das Ausmaß innerhalb dieses Rahmens fest; Bedürfnisse der
    betrieblichen Ausbildung und die Wirtschaft der Region sind zu berücksichtigen, Stellungnahmen der Arbeiterkammer und der
    Wirtschaftskammer einzuholen.
    @key 20009625/p2 -/
def festlegungImRahmen (untergrenze obergrenze stunden : Nat) : Bool := untergrenze ≤ stunden && stunden ≤ obergrenze

/-- § 3 Abs 1a: Die Bildungsdirektion darf das Mindeststundenausmaß je Schulstufe unterschreiten, wenn das aus organisatorischen oder
    pädagogischen Gründen erforderlich ist (hier nicht geprüft), aber nie unter 280 Stunden.
    @key 20009625/p3/abs1a -/
def mindeststundenEingehalten (stunden : Nat) : Bool := 280 ≤ stunden

/-- § 3 Abs 3: Praktische Gegenstände zusammen bis zu einem Drittel der Gesamtstunden ohne Religion; sie können bei Ausbildung in
    Lehrwerkstätten zugunsten der Fachtheorie entfallen.
    @key 20009625/p3/abs3 -/
def praxisAnteilZulaessig (praxis gesamtOhneReligion : Nat) : Bool := 3 * praxis ≤ gesamtOhneReligion

/-- § 3 Abs 9: Ein Freigegenstand oder eine unverbindliche Übung darf höchstens 120 Stunden (auf die ganze Ausbildung) umfassen.
    @key 20009625/p3/abs9 -/
def freigegenstandZulaessig (stunden : Nat) : Bool := stunden ≤ 120

/-- § 3 Abs 6: Höchstens drei Pflichtgegenstände mit Leistungsgruppen; wird ein erweitertes
    Bildungsangebot geführt, dann mit 40 Stunden (`none`: nur vertieftes Angebot).
    @key 20009625/p3/abs6 -/
def leistungsgruppenZulaessig (gegenstaende : Nat) (erweitertStunden : Option Nat) : Bool :=
  gegenstaende ≤ 3 && (erweitertStunden == none || erweitertStunden == some 40)

/-- Verlängerte Lehre oder Teilqualifikation (§ 8b BAG): welcher Lehrplan? -/
inductive Anwendung where
  | ganzerLehrplan | teile
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Bei § 8b Abs 1 BAG grundsätzlich der Lehrplan des Lehrberufs, bei Abs 2 Teile davon und allenfalls anderer Lehrpläne.
    `absatz2`: Ausbildung nach § 8b Abs 2 BAG (Teilqualifikation).
    @key 20009625/p4/abs2 -/
def lehrplanBei8b (absatz2 : Bool) : Anwendung := if absatz2 then .teile else .ganzerLehrplan

/-- § 5a: Verordnungen der Bildungsdirektion dürfen ab dem Tag nach der Kundmachung der durchzuführenden Verordnung erlassen, aber nicht
    vor der durchzuführenden Bestimmung in Kraft gesetzt werden. Tage als Zahlen (Reihenfolge).
    @key 20009625/p5a -/
def bdVerordnungZulaessig (kundmachung erlassen inKraft bestimmungInKraft : Nat) : Bool :=
  kundmachung < erlassen && bestimmungInKraft ≤ inKraft

/-- § 6 Abs 2: Lehrplan 2016: 1. Klasse 2016, 2. 2017, 3. 2018, 4. 2019.
    @key 20009625/p6/abs2 -/
def fassung2016 : Anlaufen := fun k => if 1 ≤ k ∧ k ≤ 4 then some (2015 + k) else none

/-- § 6 Abs 1: Verschiebung eines Inkrafttretenstermins um bis zu ein Jahr, soweit aus organisatorischen Gründen erforderlich.
    @key 20009625/p6/abs1 -/
def verschiebungZulaessig (jahre : Nat) (ausOrganisatorischenGruendenErforderlich : Bool) : Bool :=
  decide (jahre ≤ 1) && ausOrganisatorischenGruendenErforderlich

/-- @nicht-modelliert 20009625/p1: Liste der Lehrberufe und ihrer Anlagen (Zuordnungsdaten, keine Regel).
    @nicht-modelliert 20009625/p3/abs1, 20009625/p3/abs2, 20009625/p3/abs4-5, 20009625/p3/abs7-8, 20009625/p3/abs10: Aufgaben und
    Ermächtigungen der Bildungsdirektion ohne Zahlen (Aufteilung, Zusammenfassen, Abweichungen), Ermessen.
    @nicht-modelliert 20009625/p4/abs1, 20009625/p4/abs3: Ermächtigung und Festlegungen im Einzelfall, Ermessen.
    @nicht-modelliert 20009625/p4/abs4: Befreiung richtet sich nach § 23 Abs 2 SchPflG.
    @nicht-modelliert 20009625/p5: Verweisung auf Bundesgesetze in der jeweils geltenden Fassung.
    @nicht-modelliert 20009625/p6/abs3-8: Inkrafttreten und Außerkrafttreten einzelner Anlagen (Lehrberufe).
    @nicht-modelliert 20009625/art2: Bekanntmachung der Religionslehrpläne; keine eigene Regel. -/
theorem lehrplan2016 :
    (∀ k < 5, 1 ≤ k → fassung fassung2016 k 2019 = .neu) ∧ fassung fassung2016 4 2018 = .bisher ∧
    fassung fassung2016 1 2016 = .neu ∧ fassung fassung2016 1 2015 = .bisher ∧ fassung fassung2016 5 2030 = .nichtErfasst := by
  decide

example : fassung fassung2016 0 2030 = .nichtErfasst := by decide

/-- Höchstens ein Jahr und nur, wenn erforderlich. -/
theorem verschiebung :
    verschiebungZulaessig 1 true = true ∧ verschiebungZulaessig 2 true = false ∧ verschiebungZulaessig 1 false = false := by decide

/-- Die Grenzen der Bildungsdirektion. -/
theorem berufsschule_stunden_grenzen :
    mindeststundenEingehalten 280 = true ∧ mindeststundenEingehalten 279 = false ∧ praxisAnteilZulaessig 100 300 = true ∧
    praxisAnteilZulaessig 101 300 = false ∧ freigegenstandZulaessig 120 = true ∧ freigegenstandZulaessig 121 = false ∧
    leistungsgruppenZulaessig 3 (some 40) = true ∧ leistungsgruppenZulaessig 4 (some 40) = false ∧
    leistungsgruppenZulaessig 1 (some 39) = false ∧ leistungsgruppenZulaessig 3 none = true ∧ leistungsgruppenZulaessig 4 none = false ∧
    lehrplanBei8b false = .ganzerLehrplan ∧ lehrplanBei8b true = .teile ∧ festlegungImRahmen 40 80 40 = true ∧ festlegungImRahmen 40 80 80 = true ∧
    festlegungImRahmen 40 80 39 = false ∧ festlegungImRahmen 40 80 81 = false ∧ bdVerordnungZulaessig 5 6 9 9 = true ∧ bdVerordnungZulaessig 5 5 9 9 = false ∧
    bdVerordnungZulaessig 5 6 8 9 = false := by decide

end AustrianLawLean.Lehrplaene.Berufsschule
