import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# SchUG-BKV: Aufnahme als ordentlicher oder außerordentlicher Studierender (§§ 5 Abs 1, 6, 7 Abs 1 und 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
SchUG-BKV, Gesetzesnummer `10010057`. Dokumentnummern: § 5 `NOR40136189` (ab 15. Februar 2012), § 6 `NOR40119680` (ab
1. September 2010), § 7 `NOR40196894` (ab 1. September 2017).

Zitate (wörtlich):
* **§ 6 Abs 1 Z 2:** „die Voraussetzungen gemäß § 5 Abs. 1 nicht erfüllt und wichtige in seiner Person liegende Gründe, die die
  Aufnahme rechtfertigen, nachweisen kann.“
* **§ 6 Abs 3:** „ist nur dann zulässig, wenn alle als ordentliche Studierende in Betracht kommenden Aufnahmsbewerber aufgenommen
  worden sind.“
* **§ 7 Abs 1:** „Eine Aufnahme von nach der Frist angemeldeten Studierenden ist zulässig, wenn dadurch keine zusätzlichen Raum-,
  Ausstattungs- oder Personalaufwendungen verursacht werden.“
* **§ 7 Abs 4:** „Wird jedoch ein Aufnahmsbewerber trotz Nichterfüllung der schulrechtlichen Aufnahmsvoraussetzungen aufgenommen,
  so ist der Aufnahmevertrag rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS: ‚SchUG-BKV‘ (BVwG, 32 Treffer; die zehn neuesten gelesen), ‚SchUG-BKV Kolloquium‘ und
‚SchUG-BKV § 32‘ (VwGH, je 3). Keine der gelesenen Entscheidungen legt §§ 6 oder 7 aus.

## Befunde

* **Wichtige Gründe helfen nur, wenn alle ordentlichen Bewerber untergekommen sind (`wichtige_gruende_nachrangig`).**

**Annahmen:** Die Eignung (§ 5 Abs 1 Z 2) und die gesetzlichen Aufnahmsvoraussetzungen (Z 1) sind Eingaben. Die Ausnahme des
§ 6 Abs 4 (Privatschulen ohne Beitrag des Bundes zum Personalaufwand) gilt für Abs 2 zweiter Satz und Abs 3.

## Geltungsbeginn

§ 6 in der geltenden Fassung seit 1. September 2010, § 7 seit 1. September 2017; `ausserordentlichStichtag` und
`verspaetetStichtag` geben davor `none`. § 5 Abs 1 Z 3 und seine Stichtage stehen in `SchUGBKV.Dauer`.

## Nicht modelliert

* @nicht-modelliert 10010057/p7/abs2: Aufnahmsentscheidung nach selbst festzulegenden Kriterien des Schulleiters und ihre Bekanntmachung.
* Einstufungsprüfung (§ 5 Abs 3), Aufnahmsverfahren mit Kriterien und Bekanntmachung (§ 7 Abs 2), Aufnahms- und
  Eignungsprüfungen (§§ 8 bis 10).
* Die Beachtung des § 32 Abs 1 Z 5 bei der Aufnahme zu einzelnen Modulen (§ 6 Abs 2 Satz 1) als eigene Prüfung.

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 5 Abs 1, 6, 7 Abs 1 und 4 SchUG-BKV | `wichtige_gruende_nachrangig`, `ordentlich_vorrangig`

namespace AustrianLawLean.SchUGBKV.Aufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Ergebnis gilt erst ab dem Tag `grenze`, ab dem die gelesene Fassung gilt; davor `none`. -/
def abTag {α : Type} (grenze tag : Datum) (x : α) : Option α := if Datum.le grenze tag then some x else none

/-- @key 10010057/p5/abs1
    § 5 Abs 1: gesetzliche Voraussetzungen, Eignung, keine sperrende Beendigung einer gleichen Ausbildung (Z 3, siehe
    `SchUGBKV.Dauer.sperrtErneuteAufnahme`). -/
def ordentlich (voraussetzungen eignung gesperrt : Bool) : Bool := voraussetzungen && eignung && !gesperrt

/-- Was jemand bei der Anmeldung mitbringt. -/
structure Bewerbung where
  /-- § 5 Abs 1 ist erfüllt. -/
  erfuelltOrdentlich : Bool
  /-- Angestrebt ist nur der Besuch einzelner Module. -/
  einzelneModule : Bool
  /-- Wichtige in der Person liegende Gründe (Nachweis; Wertung). -/
  wichtigeGruende : Wertung
  /-- Die Aufnahme zu einzelnen Modulen verursacht zusätzlichen Aufwand. -/
  zusatzaufwand : Bool
  /-- Alle als ordentliche Studierende in Betracht kommenden Bewerber sind aufgenommen. -/
  alleOrdentlichenAufgenommen : Bool
  /-- Privatschule ohne Beitrag des Bundes zum Personalaufwand (§ 6 Abs 4). -/
  privatOhneBundesbeitrag : Bool

/-- @key 10010057/p6/abs1, 10010057/p6/abs2/satz2, 10010057/p6/abs3, 10010057/p6/abs4
    § 6: Kommt die Aufnahme als außerordentlicher Studierender in Betracht? Z 1 (einzelne Module) nur ohne Zusatzaufwand; Z 2
    (Voraussetzungen nicht erfüllt, wichtige Gründe) nur, wenn alle ordentlichen Bewerber aufgenommen sind. Abs 4 hebt beide
    Schranken für bestimmte Privatschulen auf. -/
def ausserordentlich (b : Bewerbung) : Wertung :=
  let z1 := Wertung.ofBool (b.einzelneModule && (b.privatOhneBundesbeitrag || !b.zusatzaufwand))
  let z2 := Wertung.und (Wertung.ofBool (!b.erfuelltOrdentlich && (b.privatOhneBundesbeitrag || b.alleOrdentlichenAufgenommen)))
    b.wichtigeGruende
  Wertung.oder z1 z2

def muster : Bewerbung :=
  { erfuelltOrdentlich := false, einzelneModule := false, wichtigeGruende := .ja, zusatzaufwand := false,
    alleOrdentlichenAufgenommen := true, privatOhneBundesbeitrag := false }

/-- Für jede Bewerbung ohne Wunsch nach einzelnen Modulen: Ist an einer nicht befreiten Schule noch ein ordentlicher Bewerber
    offen, gibt es keine Aufnahme, auch bei wichtigen Gründen. -/
theorem wichtige_gruende_nachrangig (b : Bewerbung) (h1 : b.einzelneModule = false) (h2 : b.alleOrdentlichenAufgenommen = false)
    (h3 : b.privatOhneBundesbeitrag = false) : ausserordentlich b = .nein := by
  cases hw : b.wichtigeGruende <;>
    simp [ausserordentlich, h1, h2, h3, hw, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- Wer die Voraussetzungen des § 5 Abs 1 erfüllt und keine einzelnen Module anstrebt, wird nicht außerordentlich aufgenommen. -/
theorem ordentlich_vorrangig (b : Bewerbung) (h1 : b.einzelneModule = false) (h2 : b.erfuelltOrdentlich = true) :
    ausserordentlich b = .nein := by
  cases hw : b.wichtigeGruende <;>
    simp [ausserordentlich, h1, h2, hw, Wertung.ofBool, Wertung.und, Wertung.oder]

example : ausserordentlich muster = .ja ∧ ausserordentlich { muster with wichtigeGruende := .offen } = .offen ∧
    ausserordentlich { muster with alleOrdentlichenAufgenommen := false } = .nein ∧
    ausserordentlich { muster with alleOrdentlichenAufgenommen := false, privatOhneBundesbeitrag := true } = .ja ∧
    ausserordentlich { muster with erfuelltOrdentlich := true, einzelneModule := true } = .ja ∧
    ausserordentlich { muster with erfuelltOrdentlich := true, einzelneModule := true, zusatzaufwand := true } = .nein ∧
    ordentlich true true false = true ∧ ordentlich true true true = false := by decide

def ausserordentlichStichtag (tag : Datum) (b : Bewerbung) : Option Wertung :=
  if Datum.le ⟨2010, 9, 1⟩ tag then some (ausserordentlich b) else none

example : ausserordentlichStichtag ⟨2010, 8, 31⟩ muster = none ∧ ausserordentlichStichtag ⟨2010, 9, 1⟩ muster = some .ja := by
  decide +kernel

/-- @key 10010057/p7/abs1/satz2, 10010057/p7/abs4
    § 7 Abs 1 Satz 2: Die Verspätung allein steht nicht entgegen, wenn kein zusätzlicher Aufwand entsteht. Abs 4 nimmt
    Privatschulen aus (`none`: dort Vertrag). -/
def verspaetetNichtAusgeschlossen (privat verspaetet zusatzaufwand : Bool) : Option Bool :=
  if privat then none else some (!verspaetet || !zusatzaufwand)

/-- @key 10010057/p7/abs4/satz3
    § 7 Abs 4: Der Aufnahmevertrag einer Privatschule ist unwirksam, wenn die schulrechtlichen Voraussetzungen fehlen. -/
def privatvertragUnwirksamFestgestellt (privat voraussetzungen : Bool) : Bool := privat && !voraussetzungen

example : verspaetetNichtAusgeschlossen false true false = some true ∧ verspaetetNichtAusgeschlossen false true true = some false ∧
    verspaetetNichtAusgeschlossen true true true = none ∧ privatvertragUnwirksamFestgestellt true false = true ∧
    privatvertragUnwirksamFestgestellt false false = false := by decide

def verspaetetStichtag (anmeldung : Datum) (privat verspaetet zusatzaufwand : Bool) : Option (Option Bool) :=
  abTag ⟨2017, 9, 1⟩ anmeldung (verspaetetNichtAusgeschlossen privat verspaetet zusatzaufwand)

example : verspaetetStichtag ⟨2017, 8, 31⟩ false true false = none ∧
    verspaetetStichtag ⟨2017, 9, 1⟩ false true false = some (some true) := by decide +kernel

end AustrianLawLean.SchUGBKV.Aufnahme
