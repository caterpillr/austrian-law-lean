import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.UG.Ausserordentliche
import AustrianLawLean.UG.BehoerdenVerfahren

/-!
# Übersicht „Altersgrenzen“: Universitätsgesetz

Zeilen der Seite `site/beitraege/altersgrenzen/UG.md`, gebunden an `UG.Ausserordentliche` und
`UG.BehoerdenVerfahren`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Verfahrensfähigkeit ab 16 (§ 46 Abs 5 UG), Vorbereitungslehrgang (§ 70 Abs 2 UG) | `ug_verfahrensfaehig_alter_zeile`, `ug_vorbereitungslehrgang_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.UG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

inductive Zeile where
  | verfahrensfaehig
  | vorbereitungslehrgang
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .verfahrensfaehig => 16
  | .vorbereitungslehrgang => 20

def beginn : Zeile → Beginn
  | .verfahrensfaehig => .geburtstag
  | .vorbereitungslehrgang => .geburtstag

def thema : Zeile → Thema
  | .verfahrensfaehig => .schuleAusbildung
  | .vorbereitungslehrgang => .schuleAusbildung

/-- § 46 Abs 5: mit 16 vollendeten Jahren ja, mit 15 sagt das UG nichts (`offen`). -/
theorem ug_verfahrensfaehig_alter_zeile :
    alter .verfahrensfaehig = 16 ∧
    AustrianLawLean.UG.BehoerdenVerfahren.verfahrensfaehig ⟨2027, 3, 1⟩ true true (alter .verfahrensfaehig) = .ja ∧
    AustrianLawLean.UG.BehoerdenVerfahren.verfahrensfaehig ⟨2027, 3, 1⟩ true true 15 = .offen := by decide

/-- § 70 Abs 2: am 20. Geburtstag ist das Lebensjahr vollendet, am Tag davor nicht. Sieht eine Kunstuniversität
    wegen der Studieninhalte ein höheres Alter vor, ist es der 25. Geburtstag; ohne dieses Erfordernis bleibt es bei
    20. -/
theorem ug_vorbereitungslehrgang_alter_zeile :
    alter .vorbereitungslehrgang = 20 ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ false false .nein = .nein ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 2, 28⟩ false false .nein = .offen ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .offen ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .nein = .nein ∧
    AustrianLawLean.UG.Ausserordentliche.vorbereitungslehrgangAlter ⟨2002, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .nein := by decide

end AustrianLawLean.Altersgrenzen.UG
