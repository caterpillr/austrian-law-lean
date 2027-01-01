import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.Laufbahn

/-!
# Fristen aus dem BDG 1979 für die Übersicht (§ 16 Abs 3)

Die Zeile der Fristen-Seite: Dienstantritt nach der Wiederaufnahme in den Dienststand
(`BDG.Laufbahn.dienstantrittRechtzeitig`). Für Beamtinnen und Beamte des Bundes. Fällt das Ende auf einen freien Tag,
bleibt bis zum nächsten Werktag offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Dienstantritt nach der Wiederaufnahme (§ 16 Abs 3 BDG) | `bdg_dienstantritt_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.BDG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Dienstantritt spätestens zwei Wochen nach Rechtskraft des Wiederaufnahmebescheids (§ 16 Abs 3). -/
  | beamtenDienstantritt
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamtenDienstantritt => .wochen 2

def beginn : Zeile → Beginn
  | .beamtenDienstantritt => .rechtskraft

def frei : Zeile → Frei
  | .beamtenDienstantritt => .offen

/-- Rechtskraft am Freitag, 5. März 2027: am 19. März rechtzeitig, am 20. nicht; endet die Frist an einem Samstag, ist
    bis zum Montag offen. -/
theorem bdg_dienstantritt_zwei_wochen :
    dauer .beamtenDienstantritt = .wochen 2 ∧
    AustrianLawLean.BDG.Laufbahn.dienstantrittRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 19⟩ = ja ∧
    AustrianLawLean.BDG.Laufbahn.dienstantrittRechtzeitig ⟨2027, 3, 5⟩ ⟨2027, 3, 20⟩ = nein ∧
    AustrianLawLean.BDG.Laufbahn.dienstantrittRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.BDG1
