import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntLPMG.Ausbildung

/-!
# Fristen für die Ausbildungsbescheinigung in Kärnten (§ 6 Abs 9 und 9a K-LPG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Kurs vor Ablauf und vor Neuausstellung (§ 6 Abs 9, 9a K-LPG) | `ktn_lpmg_verlaengerungsfrist`, `ktn_lpmg_neuausstellungsfrist`

namespace AustrianLawLean.Alltagsfristen.KrntLPMG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Kurs vor dem Ablauf (§ 6 Abs 9). -/
  | verlaengerung
  /-- Kurs vor dem Antrag auf Neuausstellung (§ 6 Abs 9a). -/
  | neuausstellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .verlaengerung => .jahre 4
  | .neuausstellung => .jahre 2

def beginn : Zeile → Beginn
  | .verlaengerung => .rueckwaertsAblaufBescheinigung
  | .neuausstellung => .rueckwaertsAntragKurs

def frei : Zeile → Frei
  | .verlaengerung => .nichtErfasst
  | .neuausstellung => .nichtErfasst

/-- Ablauf am 1. Juni 2030: Ein Kurs am 1. Juni 2026 zählt noch, einer am 31. Mai 2026 nicht sicher. -/
theorem ktn_lpmg_verlaengerungsfrist :
    dauer .verlaengerung = .jahre 4 ∧
    AustrianLawLean.KrntLPMG.Ausbildung.verlaengerungAbs9 ⟨2027, 1, 1⟩ ⟨2030, 6, 1⟩ ⟨2026, 6, 1⟩ 5 true = some .ja ∧
    AustrianLawLean.KrntLPMG.Ausbildung.verlaengerungAbs9 ⟨2027, 1, 1⟩ ⟨2030, 6, 1⟩ ⟨2026, 5, 31⟩ 5 true = some .offen := by decide

/-- Antrag am 10. März 2027: Ein Kurs am 10. März 2025 zählt, einer am Tag davor nicht. -/
theorem ktn_lpmg_neuausstellungsfrist :
    dauer .neuausstellung = .jahre 2 ∧
    AustrianLawLean.KrntLPMG.Ausbildung.neuausstellung ⟨2026, 1, 1⟩ ⟨2027, 3, 10⟩ ⟨2025, 3, 10⟩ 5 .ja = .ja ∧
    AustrianLawLean.KrntLPMG.Ausbildung.neuausstellung ⟨2026, 1, 1⟩ ⟨2027, 3, 10⟩ ⟨2025, 3, 9⟩ 5 .ja = .nein := by decide

end AustrianLawLean.Alltagsfristen.KrntLPMG
