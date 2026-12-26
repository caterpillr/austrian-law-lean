import AustrianLawLean.Draussen.Begriffe

/-!
# Salzburger Naturschutzgesetz 1999: Baumschutz in der Stadt Salzburg

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000003`, Stand 25. Dezember 2026: § 11 (`LSB40009039`), § 6 (Naturdenkmal). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 11 Abs 1:** „In der Stadt Salzburg kann der auf öffentlichem oder privatem Grund befindliche Baumbestand durch Verordnung des Gemeinderates mit dem Ziel unter Schutz gestellt werden“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Den Baumschutz nach § 11 gibt es nur in der Stadt Salzburg (`sbg_nur_stadt`); dort sind Walnussbäume nicht als
  Obstbäume ausgenommen (`sbg_walnuss`).

## Nicht modelliert

* Die übrigen Ausnahmen des § 11 Abs 2, Höhe und Ausmaß des Ersatzes, Naturdenkmal-Erklärungen im Einzelnen und geschützte Gebiete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Baumschutz nur durch Verordnung der Stadt Salzburg (§ 11 Sbg. NSchG) | `sbg_nur_stadt`

set_option autoImplicit false

namespace AustrianLawLean.SbgNSchG.Baeume

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 11 Abs 1: Geschützt nur, wenn der Baum in der Stadt Salzburg steht und eine Verordnung ihn erfasst.

@key 20000003/p11/abs1

@nicht-modelliert 20000003/p11/abs2: Ausnahmen, Verbote, Bewilligung und Ersatz in der Stadt Salzburg sind nicht modelliert
@nicht-modelliert 20000003/p11/abs3: Ausnahmen, Verbote, Bewilligung und Ersatz in der Stadt Salzburg sind nicht modelliert
@nicht-modelliert 20000003/p11/abs4: Ausnahmen, Verbote, Bewilligung und Ersatz in der Stadt Salzburg sind nicht modelliert
@nicht-modelliert 20000003/p11/abs6: Ausnahmen, Verbote, Bewilligung und Ersatz in der Stadt Salzburg sind nicht modelliert -/
def geschuetzt (stadtSalzburg : Bool) (verordnungErfasst : Wertung) : Wertung := und (ofBool stadtSalzburg) verordnungErfasst

/-- Außerhalb der Stadt kein Schutz nach § 11. -/
theorem sbg_nur_stadt (w : Wertung) : geschuetzt false w = .nein := by cases w <;> rfl

/-- § 11 Abs 2 Z 4: Obstbäume sind ausgenommen, außer Walnussbäume und Mostobstbäume an Straßen und Wegen. -/
def obstausnahme (walnuss mostobstAnStrasse : Bool) : Bool := !(walnuss || mostobstAnStrasse)

/-- **Satz:** Die Walnuss ist kein ausgenommener Obstbaum, ein gewöhnlicher Obstbaum schon. -/
theorem sbg_walnuss : obstausnahme true false = false ∧ obstausnahme false false = true ∧ obstausnahme false true = false := by
  decide

/-- **Satz:** In der Stadt ist ein von der Verordnung erfasster Baum geschützt. -/
theorem sbg_stadt_erfasst : geschuetzt true .ja = .ja := rfl

/-- Die Stadt Salzburg durch Verordnung (§ 11); Naturdenkmale durch Bescheid (§ 6). -/
def baumSchuetzer : List Schuetzer := [.stadtSalzburg, .behoerdeNaturdenkmal]

/-- § 11 Abs 5: Die Verordnung der Stadt kann Ersatzpflanzungen oder Ausgleichsabgaben vorsehen.

@key 20000003/p11/abs5 -/
def ersatzRegel : Ersatzregel := .verordnungKannPflanzungOderAbgabe

end AustrianLawLean.SbgNSchG.Baeume
