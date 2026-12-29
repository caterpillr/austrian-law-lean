import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.DVG.Dienstrechtsmandat

/-!
# Vorstellung gegen ein Dienstrechtsmandat (§ 9 Abs 3 DVG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vorstellung gegen ein Dienstrechtsmandat (§ 9 Abs 3 DVG) | `dvg_vorstellung_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.DVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zwei Wochen ab Zustellung, dazu die Tage auf dem Dienstweg (§ 9 Abs 3). -/
  | vorstellungDienstrecht
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vorstellungDienstrecht => .wochen 2

def beginn : Zeile → Beginn
  | .vorstellungDienstrecht => .zustellung

def frei : Zeile → Frei
  | .vorstellungDienstrecht => .auchHeiligabend

/-- Zustellung am Sonntag, 1. März 2026, ohne Dienstweg: am Montag, 16. März rechtzeitig, am 17. März nicht. -/
theorem dvg_vorstellung_zwei_wochen :
    dauer .vorstellungDienstrecht = .wochen 2 ∧
    AustrianLawLean.DVG.Dienstrechtsmandat.vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ none 0 = .ja ∧
    AustrianLawLean.DVG.Dienstrechtsmandat.vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ none 0 = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.DVG
