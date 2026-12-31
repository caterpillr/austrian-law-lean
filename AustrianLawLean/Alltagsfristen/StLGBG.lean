import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkLGlBG.Berichte

/-!
# Fristen des Steiermärkischen Landes-Gleichbehandlungsgesetzes 2023 für die Übersicht (§ 44 Abs 1 Z 15)

## Geltungsbeginn

Das Gesetz gilt seit 1. Juni 2023; die gebundene Funktion gibt für ein früheres Verlangen `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Entgeltauskunft (§ 44 Abs 1 Z 15 StLGBG 2023) | `stlgbg_entgeltauskunft_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StLGBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftliche Entgeltauskunft der oder des Gleichbehandlungsbeauftragten. -/
  | entgeltauskunft
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entgeltauskunft => .monate 2

def beginn : Zeile → Beginn
  | .entgeltauskunft => .anforderung

def frei : Zeile → Frei
  | .entgeltauskunft => .offen

/-- Verlangen am 3. März 2027: am 3. Mai ist die Auskunft rechtzeitig, am 4. Mai nicht. -/
theorem stlgbg_entgeltauskunft_frist :
    dauer .entgeltauskunft = .monate 2 ∧
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ = some .ja ∧
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StLGBG
