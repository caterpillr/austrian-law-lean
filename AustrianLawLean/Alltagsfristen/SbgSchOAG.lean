import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgSchOAG.Sprengel

/-!
# Fristen beim sprengelfremden Schulbesuch in Salzburg (§ 35a Abs 2 und 3 Salzburger Schulorganisations-Ausführungsgesetz 1995)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: sprengelfremder Schulbesuch in Salzburg, Antrag und Bescheid (§ 35a) | `sbg_bescheidantrag_zwei_wochen`, `sbg_antrag_drei_monate`

namespace AustrianLawLean.Alltagsfristen.SbgSchOAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid verlangen, wenn der Schulerhalter die Zustimmung verweigert (§ 35a Abs 3 Satz 3). -/
  | bescheidantrag
  /-- Antrag auf sprengelfremden Schulbesuch (§ 35a Abs 2 Satz 2, Sollfrist). -/
  | antragSchulbesuch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidantrag => .wochen 2
  | .antragSchulbesuch => .monate 3

def beginn : Zeile → Beginn
  | .bescheidantrag => .zustellung
  | .antragSchulbesuch => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .bescheidantrag => .auchHeiligabend
  | .antragSchulbesuch => .offen

/-- Zustellung am 2. März 2027: am 16. März rechtzeitig, am 17. März nicht. -/
theorem sbg_bescheidantrag_zwei_wochen :
    dauer .bescheidantrag = .wochen 2 ∧
    AustrianLawLean.SbgSchOAG.Sprengel.bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = ja ∧
    AustrianLawLean.SbgSchOAG.Sprengel.bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = nein := by decide +kernel

/-- Schulbesuch ab 6. September 2027: bis 6. Juni eingehalten, am 8. Juni versäumt. -/
theorem sbg_antrag_drei_monate :
    dauer .antragSchulbesuch = .monate 3 ∧
    AustrianLawLean.SbgSchOAG.Sprengel.sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 6⟩ = ja ∧
    AustrianLawLean.SbgSchOAG.Sprengel.sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 8⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgSchOAG
