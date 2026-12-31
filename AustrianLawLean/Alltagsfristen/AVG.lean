import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AVG.Berufung

/-!
# Fristen aus dem AVG für die Übersicht (§ 63 Abs 5 AVG)

Die Zeile der Fristen-Seite. Dauer und Beginn kommen aus dem Modell `AVG.Berufung`; der Satz unten vergleicht sie.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: § 63 Abs 5 AVG | `avg_berufung_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.AVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 63 Abs 5 AVG. -/
  | berufung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .berufung => .wochen 2

def beginn : Zeile → Beginn
  | .berufung => .zustellungOderVerkuendung

def frei : Zeile → Frei
  | .berufung => .auchHeiligabend

/-- Die Dauer der Zeile ist die des Modells. -/
theorem avg_berufung_zwei_wochen (k : AustrianLawLean.AVG.Fristen.Kalender) (b t : AustrianLawLean.AVG.Fristen.Tag) :
    dauer .berufung = .wochen 2 ∧
    AustrianLawLean.AVG.Berufung.berufungRechtzeitig k (some b) none .erstinstanz t =
      some (AustrianLawLean.AVG.Fristen.rechtzeitigMitPostlauf (AustrianLawLean.AVG.Fristen.fristEndeWochen k b (dauer .berufung).zahl) t) := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.Alltagsfristen.AVG
