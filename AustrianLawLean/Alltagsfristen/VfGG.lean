import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BVG.Beschwerde

/-!
# Fristen aus dem VfGG für die Übersicht (§ 82 VfGG)

Die Zeile der Fristen-Seite. Dauer und Beginn kommen aus dem Modell `BVG.Beschwerde`; der Satz unten vergleicht sie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: § 82 VfGG | `vfgg_beschwerde_sechs_wochen`

namespace AustrianLawLean.Alltagsfristen.VfGG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 82 VfGG. -/
  | beschwerdeVfgh
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beschwerdeVfgh => .wochen 6

def beginn : Zeile → Beginn
  | .beschwerdeVfgh => .zustellung

def frei : Zeile → Frei
  | .beschwerdeVfgh => .offen

/-- Die Dauer der Zeile ist die des Modells. -/
theorem vfgg_beschwerde_sechs_wochen (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (b : Nat) (e : AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH.Einbringung) :
    dauer .beschwerdeVfgh = .wochen 6 ∧
    AustrianLawLean.BVG.Beschwerde.beschwerdefristGewahrt k b e = AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH.fristgerechtLesarten k b (dauer .beschwerdeVfgh).zahl e := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.Alltagsfristen.VfGG
