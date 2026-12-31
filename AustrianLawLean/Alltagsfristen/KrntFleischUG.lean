import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntFleischUG.Gesetz

/-!
# Frist für den Bescheidantrag nach § 12 Abs 1 K-FlUGG

## Geltungsbeginn

§ 12 Abs 1 Kärntner Fleischuntersuchungsgebührengesetz 2015 gilt seit dem 1. November 2015.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheidantrag nach § 12 Abs 1 K-FlUGG | `krnt_fleisch_bescheid_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KrntFleischUG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Erlassung eines Abgabenbescheides (§ 12 Abs 1 K-FlUGG). -/
  | bescheidantrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidantrag => .wochen 2

def beginn : Zeile → Beginn
  | .bescheidantrag => .zustellung

def frei : Zeile → Frei
  | .bescheidantrag => .auchHeiligabend

/-- Zustellung am 2. März 2027: ein Antrag, der am 16. März zur Post geht, ist rechtzeitig, am 17. März nicht; fällt das Ende auf
den 24. Dezember, reicht der 28. Dezember. -/
theorem krnt_fleisch_bescheid_frist :
    dauer .bescheidantrag = .wochen 2 ∧
    AustrianLawLean.KrntFleischUG.Gesetz.istErklaerung ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 16⟩) = nein ∧
    AustrianLawLean.KrntFleischUG.Gesetz.istErklaerung ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 17⟩) = ja ∧
    AustrianLawLean.KrntFleischUG.Gesetz.antragsFristEnde ⟨2026, 12, 10⟩ = ⟨2026, 12, 28⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KrntFleischUG
