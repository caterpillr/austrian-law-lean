import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.BDG.ExekutivMilitaer

/-!
# Übersicht „Altersgrenzen“: Beamten-Dienstrechtsgesetz (§§ 151, 163, 171a, 178a, 191 BDG)

Zeilen der Seite `site/beitraege/altersgrenzen/BDG-5.md`, gebunden an `BDG.UniversitaetsLehrer` und `BDG.ExekutivMilitaer`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Militärpersonen auf Zeit mit 40, Ruhestand an Universitäten zum 30. September (§§ 151, 163 BDG) | `bdg_heer_vierzig_alter_zeile`, `bdg_uni_ruhestand_alter_zeile`

set_option autoImplicit false

namespace AustrianLawLean.Altersgrenzen.BDG5

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.BDG

inductive Zeile where
  | heerAufZeit
  | universitaetRuhestand
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .heerAufZeit => 40
  | .universitaetRuhestand => 65

def beginn : Zeile → Beginn
  | .heerAufZeit => .jahresende
  | .universitaetRuhestand => .schuljahr

def thema : Zeile → Thema
  | .heerAufZeit => .arbeit
  | .universitaetRuhestand => .geldPension

/-- § 151 Abs 3 Z 1: spätestens mit Ablauf des Jahres, in dem das 40. Lebensjahr vollendet wird. -/
theorem bdg_heer_vierzig_alter_zeile :
    alter .heerAufZeit = 40 ∧ ExekutivMilitaer.hoechstalterEnde ⟨1987, 3, 10⟩ = ⟨1987 + alter .heerAufZeit, 12, 31⟩ := by decide +kernel

/-- §§ 163, 171a, 178a, 191: 30. September des Studienjahres, in dem das 65. Lebensjahr vollendet wird. -/
theorem bdg_uni_ruhestand_alter_zeile :
    alter .universitaetRuhestand = 65 ∧ UniversitaetsLehrer.uebertrittstag ⟨1962, 5, 15⟩ = ⟨1962 + alter .universitaetRuhestand, 9, 30⟩ := by decide +kernel

end AustrianLawLean.Altersgrenzen.BDG5
