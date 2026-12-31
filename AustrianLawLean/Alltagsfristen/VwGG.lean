import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VwGG.Revisionsfrist

/-!
# Fristen aus dem VwGG für die Übersicht (§ 26 VwGG)

Die Zeile der Fristen-Seite. Dauer und Beginn kommen aus dem Modell `VwGG.Revisionsfrist`; der Satz unten vergleicht sie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: § 26 VwGG | `vwgg_revision_sechs_wochen`

namespace AustrianLawLean.Alltagsfristen.VwGG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 26 VwGG. -/
  | revision
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .revision => .wochen 6

def beginn : Zeile → Beginn
  | .revision => .zustellungOderVerkuendung

def frei : Zeile → Frei
  | .revision => .auchHeiligabend

/-- Die Dauer der Zeile ist die des Modells. -/
theorem vwgg_revision_sechs_wochen (k : AustrianLawLean.AVG.Fristen.Kalender) (b : AustrianLawLean.AVG.Fristen.Tag) :
    dauer .revision = .wochen 6 ∧
    AustrianLawLean.VwGG.Revisionsfrist.fristende k b = AustrianLawLean.AVG.Fristen.fristEndeWochen k b (dauer .revision).zahl := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.Alltagsfristen.VwGG
