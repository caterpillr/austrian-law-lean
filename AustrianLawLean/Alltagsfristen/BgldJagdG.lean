import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldJagdG.Betreten

/-!
# Hasen in der Baumschule für die Übersicht (§ 101 Abs 4 Bgld. JagdG 2017)

Die Zeile der Fristen-Seite: selbst erlegen erst 48 Stunden nach der Aufforderung. Eine Wartezeit, sie rückt nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, Hasen in der Baumschule selbst erlegen erst nach 48 Stunden (§ 101 Bgld. JagdG) | `bgld_baumschule_48_stunden`

namespace AustrianLawLean.Alltagsfristen.BgldJagdG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Selbst erlegen nach Aufforderung der Jagdausübungsberechtigten (§ 101 Abs 4). -/
  | baumschuleSelbstErlegen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .baumschuleSelbstErlegen => .tage 2

def beginn : Zeile → Beginn
  | .baumschuleSelbstErlegen => .eintrittEreignis

def frei : Zeile → Frei
  | .baumschuleSelbstErlegen => .keine

/-- Zwei Tage sind die 48 Stunden des Gesetzes: nach 48 Stunden noch nicht, eine Minute später schon. -/
theorem bgld_baumschule_48_stunden :
    dauer .baumschuleSelbstErlegen = .tage 2 ∧ AustrianLawLean.BgldJagdG.Betreten.frist48 = 2 * 24 * 60 ∧
    AustrianLawLean.BgldJagdG.Betreten.selbstErlegen ⟨true, true, true, some 2880, false⟩ = false ∧
    AustrianLawLean.BgldJagdG.Betreten.selbstErlegen ⟨true, true, true, some 2881, false⟩ = true := by
  decide

end AustrianLawLean.Alltagsfristen.BgldJagdG
