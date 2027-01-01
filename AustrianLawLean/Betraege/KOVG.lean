import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.KOVG.Pflegezulage
import AustrianLawLean.KOVG.Witwenrente

/-!
# Kriegsopferversorgung für die Übersicht (§§ 11, 18, 35 KOVG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Grundrente, Pflegezulage und Witwengrundrente der Kriegsopferversorgung (§§ 11, 18, 35 KOVG) | `zeileGrundrente`, `zeilePflegezulage`, `zeileWitwenGrundrente`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.KOVG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.KOVG

/-- § 11 Abs 1: Grundrente bei 90 oder 100 vH Minderung der Erwerbsfähigkeit je Monat in Cent. -/
def grundrente : Jahr → List Nat
  | .j2026 => (Rente.grundrenteCent ⟨2026, 1, 1⟩ 100).toList
  | .j2027 => (Rente.grundrenteCent ⟨2027, 1, 1⟩ 100).toList

theorem zeileGrundrente : grundrente .j2026 = [78380] ∧ grundrente .j2027 = [81040] := by decide

/-- § 18 Abs 4: Pflegezulage der Stufen I bis V je Monat in Cent, bei Zuerkennung oder Neubemessung. -/
def pflegezulage : Jahr → List Nat
  | .j2026 => [Pflegezulage.Stufe.I, .II, .III, .IV, .V].filterMap (Pflegezulage.pflegezulageCent ⟨2026, 1, 1⟩)
  | .j2027 => [Pflegezulage.Stufe.I, .II, .III, .IV, .V].filterMap (Pflegezulage.pflegezulageCent ⟨2027, 1, 1⟩)

theorem zeilePflegezulage : pflegezulage .j2026 = [103020, 154430, 205980, 257530, 308950] ∧ pflegezulage .j2027 = [106520, 159680, 212980, 266290, 319450] := by decide

/-- § 35 Abs 2: Witwen- oder Witwergrundrente je Monat in Cent. -/
def witwenGrundrente : Jahr → List Nat
  | .j2026 => (Witwenrente.grundrenteAm ⟨2026, 1, 1⟩).toList
  | .j2027 => (Witwenrente.grundrenteAm ⟨2027, 1, 1⟩).toList

theorem zeileWitwenGrundrente : witwenGrundrente .j2026 = [31350] ∧ witwenGrundrente .j2027 = [32420] := by decide

end AustrianLawLean.Betraege.KOVG
