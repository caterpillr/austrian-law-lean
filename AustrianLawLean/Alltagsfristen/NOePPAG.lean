import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOePPAG.Entschaedigung

/-!
# Frist beim Niederösterreichischen Patienten-Entschädigungsfonds für die Übersicht (§ 11 Abs 3 NÖ PPAG)

Die Zeilen der Fristen-Seite: das Begehren beim Fonds binnen eines Jahres und die Entgegennahme binnen drei Jahren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Begehren beim Patienten-Entschädigungsfonds (§ 11 Abs 3 und 4 NÖ PPAG) | `noe_fonds_ein_jahr`, `noe_fonds_entgegennahme_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.NOePPAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Begehren auf Patientenentschädigung (§ 11 Abs 3). -/
  | noeFondsBegehren
  /-- Zugesprochene Entschädigung entgegennehmen (§ 11 Abs 4). -/
  | noeFondsEntgegennahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .noeFondsBegehren => .jahre 1
  | .noeFondsEntgegennahme => .jahre 3

def beginn : Zeile → Beginn
  | .noeFondsBegehren => .eintrittEreignis
  | .noeFondsEntgegennahme => .zuerkennungZuschuss

def frei : Zeile → Frei
  | .noeFondsBegehren => .offen
  | .noeFondsEntgegennahme => .offen

/-- Abklärung am 10. März 2025 abgeschlossen: Der Eingang am 10. März 2026 ist rechtzeitig, am 11. März nicht. -/
theorem noe_fonds_ein_jahr :
    dauer .noeFondsBegehren = .jahre 1 ∧
    AustrianLawLean.NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
    AustrianLawLean.NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein := by
  decide +kernel

/-- Zuerkannt am 1. Juni 2024: am 1. Juni 2027 noch nicht verfallen, am 2. Juni 2027 verfallen. -/
theorem noe_fonds_entgegennahme_drei_jahre :
    dauer .noeFondsEntgegennahme = .jahre 3 ∧
    AustrianLawLean.NOePPAG.Entschaedigung.entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2024, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.NOePPAG.Entschaedigung.entgegennahmeFrist ⟨2026, 12, 29⟩ ⟨2024, 6, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOePPAG
