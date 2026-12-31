import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KBGG.Kinderbetreuungsgeld
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

/-!
# Fristen aus dem Kinderbetreuungsgeldgesetz für die Übersicht (§§ 4, 5b KBGG)

Zwei Zeilen der Fristen-Seite: der Antrag, mit dem nichts verfällt (§ 4 Abs 2: rückwirkend höchstens 182 Tage), und der Antrag auf den Partnerschaftsbonus (§ 5b Satz 5: 124 Tage). Die Dauern stehen im Modell.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Kinderbetreuungsgeld und Partnerschaftsbonus (§§ 4, 5b KBGG) | `kbgg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.KBGG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag, damit nichts verfällt (§ 4 Abs 2). -/
  | antragRueckwirkend
  /-- Antrag auf den Partnerschaftsbonus (§ 5b Satz 5). -/
  | bonusAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .antragRueckwirkend => .tage 182
  | .bonusAntrag => .tage 124

def beginn : Zeile → Beginn
  | .antragRueckwirkend => .entbindung
  | .bonusAntrag => .eintrittEreignis

def frei : Zeile → Frei
  | .antragRueckwirkend => .offen
  | .bonusAntrag => .offen

/-- Die Dauern stehen im Modell: 182 Tage Rückwirkung, 124 Tage für den Bonusantrag, am 124. Tag noch rechtzeitig, am 125. nicht. -/
theorem kbgg_fristen_uebersicht :
    (dauer .antragRueckwirkend).zahl = AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.rueckwirkungHoechstTage ∧
    (dauer .bonusAntrag).zahl = AustrianLawLean.KBGG.Kinderbetreuungsgeld.bonusAntragsfristTage ∧
    AustrianLawLean.KBGG.Kinderbetreuungsgeld.bonusAntragRechtzeitig 1000 1124 = true ∧
    AustrianLawLean.KBGG.Kinderbetreuungsgeld.bonusAntragRechtzeitig 1000 1125 = false := by decide

end AustrianLawLean.Alltagsfristen.KBGG
