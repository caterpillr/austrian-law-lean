import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BKUVG.FreiwilligeVersicherung

/-!
# Fristen aus dem Beamten-Kranken- und Unfallversicherungsgesetz für die Übersicht (§ 7b Abs 2 B-KUVG)

Die Zeile der Fristen-Seite: Weiterversicherung in der Krankenversicherung binnen sechs Monaten ab Zustellung der Verständigung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weiterversicherung nach dem B-KUVG (§ 7b Abs 2 B-KUVG) | `bkuvg_weiterversicherung_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.BKUVG1

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Weiterversicherung in der Krankenversicherung (§ 7b Abs 2 Satz 2). -/
  | weiterversicherung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .weiterversicherung => .monate 6

def beginn : Zeile → Beginn
  | .weiterversicherung => .zustellung

def frei : Zeile → Frei
  | .weiterversicherung => .offen

/-- Sechs Monate ab Zustellung; fällt das Ausscheiden in eine der Zeiten nach lit a bis c, erst ab deren Ende. -/
theorem bkuvg_weiterversicherung_sechs_monate :
    dauer .weiterversicherung = .monate 6 ∧
    AustrianLawLean.BKUVG.FreiwilligeVersicherung.antragsfristEnde ⟨2027, 1, 15⟩ none = ⟨2027, 7, 15⟩ ∧
    AustrianLawLean.BKUVG.FreiwilligeVersicherung.antragsfristEnde ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 9, 1⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BKUVG1
