import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnOG.Objektivierung

/-!
# Auskunft im Kärntner Landesdienst für die Übersicht (§ 10 Abs 1 K-OG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärntner Landesdienst, Auskunft über die Beurteilung binnen drei Tagen (§ 10 Abs 1 K-OG) | `ktnog_auskunft_frist`

namespace AustrianLawLean.Alltagsfristen.KtnOG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Information über die Beurteilung begehren (§ 10 Abs 1). -/
  | auskunft
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .auskunft => .tage 3

def beginn : Zeile → Beginn
  | .auskunft => .eintrittEreignis

def frei : Zeile → Frei
  | .auskunft => .offen

set_option maxRecDepth 100000 in
/-- Mitteilung am 22. 12. 2026: am 25. 12. rechtzeitig, am 30. 12. nicht. -/
theorem ktnog_auskunft_frist :
    dauer .auskunft = .tage 3 ∧
    AustrianLawLean.KtnOG.Objektivierung.informationsbegehrenRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 25⟩ = .ja ∧
    AustrianLawLean.KtnOG.Objektivierung.informationsbegehrenRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnOG
