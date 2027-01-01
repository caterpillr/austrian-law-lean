import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VbgHSchG.Hinweisgeber

/-!
# Fristen des Vorarlberger Hinweisgeberschutzgesetzes für die Übersicht (§§ 17 und 18 Abs 1)

## Geltungsbeginn

Beide Bestimmungen gelten seit 14. Juni 2022; die gebundenen Funktionen geben vor diesem Tag keine Frist (`none`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schadenersatz und Unwirksamkeit nach Benachteiligung (Vorarlberger HSchG §§ 17, 18 Abs 1) | `vbg_hschg_fristen_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.VbgHSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schadenersatz und Entschädigung (§ 17). -/
  | schadenersatz
  /-- Unwirksamkeit der Maßnahme bei Dienstverhältnissen in Landessache (§ 18 Abs 1). -/
  | unwirksamkeit
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schadenersatz => .monate 6
  | .unwirksamkeit => .monate 1

def beginn : Zeile → Beginn
  | .schadenersatz => .kenntnisEreignis
  | .unwirksamkeit => .kenntnisEreignis

def frei : Zeile → Frei
  | .schadenersatz => .offen
  | .unwirksamkeit => .offen

/-- Beide Fristen am Modell, Kenntnis am 2. März 2026: letzter Tag ja, Tag danach nein. -/
theorem vbg_hschg_fristen_uebersicht :
    dauer .schadenersatz = .monate 6 ∧ dauer .unwirksamkeit = .monate 1 ∧
    (AustrianLawLean.VbgHSchG.Hinweisgeber.anspruchEnde ⟨2026, 3, 2⟩).map
      (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : AustrianLawLean.Grundlagen.Datum).toTag) = some .ja ∧
    (AustrianLawLean.VbgHSchG.Hinweisgeber.anspruchEnde ⟨2026, 3, 2⟩).map
      (fun e => e.rechtzeitig (⟨2026, 9, 3⟩ : AustrianLawLean.Grundlagen.Datum).toTag) = some .nein ∧
    (AustrianLawLean.VbgHSchG.Hinweisgeber.unwirksamkeitEnde true ⟨2026, 3, 2⟩).map
      (fun e => e.rechtzeitig (⟨2026, 4, 2⟩ : AustrianLawLean.Grundlagen.Datum).toTag) = some .ja ∧
    (AustrianLawLean.VbgHSchG.Hinweisgeber.unwirksamkeitEnde true ⟨2026, 3, 2⟩).map
      (fun e => e.rechtzeitig (⟨2026, 4, 3⟩ : AustrianLawLean.Grundlagen.Datum).toTag) = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.VbgHSchG
