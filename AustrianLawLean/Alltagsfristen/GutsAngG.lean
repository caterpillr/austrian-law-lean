import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GutsAG.Kuendigung

/-!
# Kündigungsfrist im Gutsbetrieb (§ 17 Abs 2 Gutsangestelltengesetz)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kündigungsfrist des Dienstgebers im Gutsbetrieb, sechs Wochen bis fünf Monate (§ 17 GutsAngG) | `gutsangg_dienstgeberfrist`

namespace AustrianLawLean.Alltagsfristen.GutsAngG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Kündigung durch den Dienstgeber (§ 17 Abs 2). -/
  | dienstgeberKuendigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .dienstgeberKuendigung => .wochen 6

def beginn : Zeile → Beginn
  | .dienstgeberKuendigung => .kuendigungstermin

def frei : Zeile → Frei
  | .dienstgeberKuendigung => .nichtErfasst

def zusatz : Zeile → Zusatz
  | .dienstgeberKuendigung => .hoechstens (.monate 5)

/-- Kündigung 2027: bis zum vollendeten zweiten Dienstjahr sechs Wochen, danach zwei Monate, ab 25 Jahren fünf Monate. -/
theorem gutsangg_dienstgeberfrist :
    dauer .dienstgeberKuendigung = .wochen 6 ∧ zusatz .dienstgeberKuendigung = .hoechstens (.monate 5) ∧
    AustrianLawLean.GutsAG.Kuendigung.dienstgeberFrist ⟨2027, 1, 1⟩ 23 = some (.wochen 6) ∧
    AustrianLawLean.GutsAG.Kuendigung.dienstgeberFrist ⟨2027, 1, 1⟩ 24 = some (.monate 2) ∧
    AustrianLawLean.GutsAG.Kuendigung.dienstgeberFrist ⟨2027, 1, 1⟩ 300 = some (.monate 5) := by decide +kernel

end AustrianLawLean.Alltagsfristen.GutsAngG
