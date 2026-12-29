import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NoeMSchLG.Mutterschutz

/-!
# Schutzfrist nach der Geburt für Landesbedienstete in Niederösterreich (§ 4 Abs 1 NÖ Mutterschutz-Landesgesetz)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schutzfrist nach der Geburt für NÖ Landesbedienstete, acht bis sechzehn Wochen (§ 4 NÖ MSchLG) | `noe_schutzfrist_acht_wochen`

namespace AustrianLawLean.Alltagsfristen.NoeMSchLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschäftigungsverbot nach der Entbindung (§ 4 Abs 1). -/
  | schutzfristNachGeburt
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schutzfristNachGeburt => .wochen 8

def beginn : Zeile → Beginn
  | .schutzfristNachGeburt => .entbindung

def frei : Zeile → Frei
  | .schutzfristNachGeburt => .keine

def zusatz : Zeile → Zusatz
  | .schutzfristNachGeburt => .hoechstens (.wochen 16)

/-- Geburt am 1. März 2027: Schutzfrist bis 26. April, bei Früh-, Mehrlings- oder Kaiserschnittgeburt bis 24. Mai; Arbeit ab dem Tag danach. -/
theorem noe_schutzfrist_acht_wochen :
    dauer .schutzfristNachGeburt = .wochen 8 ∧ zusatz .schutzfristNachGeburt = .hoechstens (.wochen 16) ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.beschaeftigungErlaubtAb ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 27⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.NoeMSchLG
