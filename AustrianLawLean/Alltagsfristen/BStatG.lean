import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BStatG.Klassifikation

/-!
# Antrag gegen die statistische Zuordnung für die Übersicht (§ 21 Abs 4 BStatG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheid zur statistischen Zuordnung verlangen (§ 21 Abs 4 BStatG) | `bstatg_antrag_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.BStatG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Bescheid über die Zuordnung. -/
  | zuordnungBescheid
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .zuordnungBescheid => .wochen 4

def beginn : Zeile → Beginn
  | .zuordnungBescheid => .zustellung

def frei : Zeile → Frei
  | .zuordnungBescheid => .offen

/-- Zusendung am Sonntag, 1. März 2026: der Antrag ist am Montag, 30. März, rechtzeitig, am 31. März nicht mehr. -/
theorem bstatg_antrag_vier_wochen :
    dauer .zuordnungBescheid = .wochen 4 ∧
    AustrianLawLean.BStatG.Klassifikation.antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .ja ∧
    AustrianLawLean.BStatG.Klassifikation.antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BStatG
