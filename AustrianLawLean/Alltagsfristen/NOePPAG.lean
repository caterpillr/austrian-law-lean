import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOePPAG.Entschaedigung

/-!
# Frist beim Niederösterreichischen Patienten-Entschädigungsfonds für die Übersicht (§ 11 Abs 3 NÖ PPAG)

Die Zeile der Fristen-Seite: das Begehren beim Fonds binnen eines Jahres nach Abschluss der außergerichtlichen Abklärung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Begehren beim Patienten-Entschädigungsfonds (§ 11 Abs 3 NÖ PPAG) | `noe_fonds_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.NOePPAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Begehren auf Patientenentschädigung (§ 11 Abs 3). -/
  | noeFondsBegehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .noeFondsBegehren => .jahre 1

def beginn : Zeile → Beginn
  | .noeFondsBegehren => .eintrittEreignis

def frei : Zeile → Frei
  | .noeFondsBegehren => .offen

/-- Abklärung am 10. März 2025 abgeschlossen: Der Eingang am 10. März 2026 ist rechtzeitig, am 11. März nicht. -/
theorem noe_fonds_ein_jahr :
    dauer .noeFondsBegehren = .jahre 1 ∧
    AustrianLawLean.NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
    AustrianLawLean.NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOePPAG
