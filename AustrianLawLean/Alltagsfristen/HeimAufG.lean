import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HeimAufG.Gericht

/-!
# Fristen aus dem HeimAufG für die Übersicht (§ 16 Abs 1 HeimAufG)

Eine Zeile: Rekurs gegen den Beschluss, der eine Freiheitsbeschränkung für zulässig erklärt (§ 16 Abs 1, 14 Tage ab Zustellung, `HeimAufG.Gericht.rekurs`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rekurs gegen eine für zulässig erklärte Freiheitsbeschränkung (§ 16 HeimAufG) | `heimaufg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.HeimAufG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rekurs gegen „zulässig“ (§ 16 Abs 1). -/
  | rekurs
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rekurs => .tage 14

def beginn : Zeile → Beginn
  | .rekurs => .zustellung

def frei : Zeile → Frei
  | .rekurs => .ohneHeiligabend

theorem heimaufg_fristen_uebersicht :
    (dauer .rekurs).zahl = 14 ∧
    AustrianLawLean.HeimAufG.Gericht.rekurs .bewohner .zulaessig 100 false = .bis (AustrianLawLean.UbG.Fristen.fristendeTage 100 14) ∧
    AustrianLawLean.HeimAufG.Gericht.rekurs .vertrauensperson .zulaessig 100 false = .bis (AustrianLawLean.UbG.Fristen.fristendeTage 100 14) := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.HeimAufG
