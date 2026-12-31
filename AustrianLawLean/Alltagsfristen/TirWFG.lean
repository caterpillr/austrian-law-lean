import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirWFG.Ansuchen

/-!
# Tiroler Wohnbauförderung: Fristen für das Ansuchen (§ 19 Abs 3 TWFG 1991)

Drei Zeilen der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Tirol, Ansuchen um Wohnbauförderung (§ 19 Abs 3 TWFG 1991) | `tirwfg_ansuchen_fristen`, `tirwfg_eigenheim_frist`

namespace AustrianLawLean.Alltagsfristen.TirWFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ansuchen nach dem Erwerb, mit Zustimmung des Landes. -/
  | foerderungNachErwerb
  /-- Eigenheim nach dem Baubeginn, mit Zustimmung des Landes. -/
  | eigenheimNachBaubeginn
  /-- Zuschüsse für eine Sanierung. -/
  | zuschussSanierung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .foerderungNachErwerb => .monate 6
  | .eigenheimNachBaubeginn => .monate 6
  | .zuschussSanierung => .monate 18

def beginn : Zeile → Beginn
  | .foerderungNachErwerb => .erwerbWohnung
  | .eigenheimNachBaubeginn => .beginnMassnahme
  | .zuschussSanierung => .eintrittEreignis

def frei : Zeile → Frei
  | .foerderungNachErwerb => .offen
  | .eigenheimNachBaubeginn => .offen
  | .zuschussSanierung => .offen

/-- Eigenheim: mit Zustimmung sechs Monate ab Baubeginn. -/
theorem tirwfg_eigenheim_frist :
    dauer .eigenheimNachBaubeginn = .monate 6 ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 9, 10⟩ (.eigenheim ⟨2026, 3, 10⟩ true) = some .ja ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 9, 11⟩ (.eigenheim ⟨2026, 3, 10⟩ true) = some .nein := by
  decide

/-- Die Zeilen sind die sechs und achtzehn Monate des Modells: letzter sicherer Tag ja, danach offen oder nein. -/
theorem tirwfg_ansuchen_fristen :
    dauer .foerderungNachErwerb = .monate 6 ∧ dauer .zuschussSanierung = .monate 18 ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 10, 3⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .ja ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 10, 6⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .nein ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 9, 10⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ (some ⟨2025, 6, 10⟩)) = some .ja ∧
    AustrianLawLean.TirWFG.Ansuchen.ansuchenRechtzeitig ⟨2026, 12, 11⟩ (.sanierungZuschuss ⟨2025, 3, 10⟩ (some ⟨2025, 6, 10⟩)) = some .nein := by
  decide

end AustrianLawLean.Alltagsfristen.TirWFG
