import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirWWSG.Holzbezug

/-!
# Frist des Tiroler Wald- und Weideservitutengesetzes für die Übersicht (§ 35)

## Geltungsbeginn

§ 35 gilt seit 1. Juli 1952. Die gebundene Funktion antwortet für eine Kenntnis vor dem 1. Jänner 2000 `none`, weil die
Kalenderrechnung nur ab dann gilt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Meldung eines Elementarschadens beim Holzbezug (§ 35 Tiroler Wald- und Weideservitutengesetz) | `tirwwsg_meldung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.TirWWSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ereignis dem Verpflichteten melden (§ 35 Abs 1). -/
  | meldung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .meldung => .wochen 4

def beginn : Zeile → Beginn
  | .meldung => .kenntnisEreignis

def frei : Zeile → Frei
  | .meldung => .offen

/-- Kenntnis am 1. Juni 2026: die Meldung am 29. Juni ist rechtzeitig, am 30. Juni nicht mehr. -/
theorem tirwwsg_meldung_frist :
    dauer .meldung = .wochen 4 ∧
    AustrianLawLean.TirWWSG.Holzbezug.meldeFolge ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .rechtzeitig ∧
    AustrianLawLean.TirWWSG.Holzbezug.meldeFolge ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .beweislastUndAbzug := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirWWSG
