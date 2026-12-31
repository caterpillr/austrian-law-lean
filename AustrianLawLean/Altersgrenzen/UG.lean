import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.UG.Ausserordentliche

/-!
# Übersicht „Altersgrenzen“: Universitätsgesetz

Zeilen der Seite `site/beitraege/altersgrenzen/UG.md`, gebunden an `UG.Ausserordentliche`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Vorbereitungslehrgang (§ 70 Abs 2 UG) | `ug_vorbereitungslehrgang_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.UG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | vorbereitungslehrgang
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .vorbereitungslehrgang => 20

def beginn : Zeile → Beginn
  | .vorbereitungslehrgang => .geburtstag

def thema : Zeile → Thema
  | .vorbereitungslehrgang => .schuleAusbildung

/-- § 70 Abs 2: am 20. Geburtstag ist das Lebensjahr vollendet, am Tag davor nicht; mit Curriculumsregel erst am
    25. Geburtstag. -/
theorem ug_vorbereitungslehrgang_alter_zeile :
    alter .vorbereitungslehrgang = 20 ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ false = .nein ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 2, 28⟩ false = .offen ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true = .offen ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2002, 3, 1⟩ ⟨2027, 3, 1⟩ true = .nein := by decide

end AustrianLawLean.Altersgrenzen.UG
