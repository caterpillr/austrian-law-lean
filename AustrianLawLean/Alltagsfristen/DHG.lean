import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.DHG.Fristen

/-!
# Fristen aus dem DHG für die Übersicht (§ 6 DHG)

Die Zeile der Fristen-Seite zur Sechsmonatsfrist zwischen Dienstgeber und Dienstnehmer. Länge und Geltungsbereich kommen aus `DHG.Fristen`;
dort stehen Beginn, Verschiebung am freien Tag (Karfreitag offen), Anerkenntnis und Verlängerung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ansprüche zwischen Dienstgeber und Dienstnehmer binnen sechs Monaten (§ 6 DHG) | `dhg_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.DHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Gerichtliche Geltendmachung nach § 6. -/
  | klage
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .klage => .monate 6

def beginn : Zeile → Beginn
  | .klage => .anspruchErhebbar

def frei : Zeile → Frei
  | .klage => .ohneHeiligabend

/-- Sechs Monate wie im Modell zu § 6; sie gelten beim minderen Grad des Versehens und bei entschuldbarer Fehlleistung, nicht bei grobem Versehen und Vorsatz. -/
theorem dhg_sechs_monate :
    dauer .klage = .monate AustrianLawLean.DHG.Fristen.fristMonate ∧
    AustrianLawLean.DHG.Fristen.unterliegtFrist .mindererGrad = true ∧
    AustrianLawLean.DHG.Fristen.unterliegtFrist .entschuldbareFehlleistung = true ∧
    AustrianLawLean.DHG.Fristen.unterliegtFrist .groberGrad = false := by decide +kernel

end AustrianLawLean.Alltagsfristen.DHG
