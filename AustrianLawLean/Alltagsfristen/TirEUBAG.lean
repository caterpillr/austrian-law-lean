import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirEUBAG.Fristen

/-!
# Fristen aus dem Tiroler EU-Berufsangelegenheiten-Gesetz für die Übersicht (§ 9 Abs 4 Tir. EU-BAG)

Die Zeile der Fristen-Seite zu den vier Jahren nach der Anerkennung. Ob das Ende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anpassungslehrgang oder Ergänzungsprüfung nach der Anerkennung (§ 9 Abs 4 Tir. EU-BAG) | `tireubag_ausgleich_vier_jahre`

namespace AustrianLawLean.Alltagsfristen.TirEUBAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anpassungslehrgang oder Ergänzungsprüfung (§ 9 Abs 4). -/
  | ausgleichsmassnahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ausgleichsmassnahme => .jahre 4

def beginn : Zeile → Beginn
  | .ausgleichsmassnahme => .eintrittEreignis

def frei : Zeile → Frei
  | .ausgleichsmassnahme => .offen

/-- Vier Jahre nach der Anerkennung: am letzten Tag rechtzeitig, am Tag danach nicht; ein freier letzter Tag bleibt offen. -/
theorem tireubag_ausgleich_vier_jahre :
    AustrianLawLean.TirEUBAG.absolvierungRechtzeitig ⟨2026, 3, 11⟩ ((dauer .ausgleichsmassnahme).ab ⟨2026, 3, 11⟩) = some .ja ∧
    AustrianLawLean.TirEUBAG.absolvierungRechtzeitig ⟨2026, 3, 11⟩ ⟨2030, 3, 12⟩ = some .nein ∧
    AustrianLawLean.TirEUBAG.absolvierungRechtzeitig ⟨2022, 2, 8⟩ ⟨2026, 2, 9⟩ = some .offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.TirEUBAG
