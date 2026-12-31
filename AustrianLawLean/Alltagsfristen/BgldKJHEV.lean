import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldKJHEV.Einrichtungen

/-!
# Nachweise neuer Betreuungspersonen in Burgenländer Kinder- und Jugendhilfeeinrichtungen (§ 10 Bgld. KJHEV)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, Strafregister- und Gesundheitsnachweis binnen eines Monats (§ 10 Abs 3 und 6 Bgld. KJHEV) | `bgld_kjh_nachweis_ein_monat`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BgldKJHEV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Strafregister- und Gesundheitsnachweis (§ 10 Abs 3 und 6). -/
  | nachweis
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .nachweis => .monate 1

def beginn : Zeile → Beginn
  | .nachweis => .eintrittEreignis

def frei : Zeile → Frei
  | .nachweis => .nichtErfasst

/-- Arbeitsbeginn 15. März 2027: Der Monat endet rechnerisch am 15. April 2027. -/
theorem bgld_kjh_nachweis_ein_monat :
    dauer .nachweis = .monate 1 ∧
    AustrianLawLean.BgldKJHEV.nachweisFristEnde ⟨2027, 3, 15⟩ = some ⟨2027, 4, 15⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BgldKJHEV
