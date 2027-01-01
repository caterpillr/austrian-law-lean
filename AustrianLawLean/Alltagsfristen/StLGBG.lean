import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkLGlBG.Berichte
import AustrianLawLean.StmkLGlBG.Antidiskriminierung

/-!
# Fristen des Steiermärkischen Landes-Gleichbehandlungsgesetzes 2023 für die Übersicht (§ 44 Abs 1 Z 15, § 28 Abs 6)

## Geltungsbeginn

Das Gesetz gilt seit 1. Juni 2023; die gebundene Funktion gibt für ein früheres Verlangen `none`. Die Anfechtungsfrist nach § 28 gilt seit 22. Juli 2026 in der heutigen Fassung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Entgeltauskunft (§ 44 Abs 1 Z 15, § 28 Abs 6 StLGBG 2023) | `stlgbg_entgeltauskunft_frist`, `stlgbg_anfechtung_benachteiligung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StLGBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schriftliche Entgeltauskunft der oder des Gleichbehandlungsbeauftragten. -/
  | entgeltauskunft
  /-- Anfechtung einer Kündigung oder Entlassung als Reaktion auf eine Beschwerde (Vertragsbedienstete). -/
  | anfechtungBenachteiligung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entgeltauskunft => .monate 2
  | .anfechtungBenachteiligung => .tage 14

def beginn : Zeile → Beginn
  | .entgeltauskunft => .anforderung
  | .anfechtungBenachteiligung => .zugangKuendigung

def frei : Zeile → Frei
  | .entgeltauskunft => .offen
  | .anfechtungBenachteiligung => .offen

/-- Verlangen am 3. März 2027: am 3. Mai ist die Auskunft rechtzeitig, am 4. Mai nicht. -/
theorem stlgbg_entgeltauskunft_frist :
    dauer .entgeltauskunft = .monate 2 ∧
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ = some .ja ∧
    AustrianLawLean.StmkLGlBG.Berichte.entgeltAuskunftRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ = some .nein := by
  decide +kernel

/-- Kündigung am 4. Jänner 2027 zugegangen: die Anfechtungsfrist endet am 18. Jänner. -/
theorem stlgbg_anfechtung_benachteiligung_frist :
    dauer .anfechtungBenachteiligung = .tage 14 ∧
    AustrianLawLean.StmkLGlBG.Antidiskriminierung.anfechtungsEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 18⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StLGBG
