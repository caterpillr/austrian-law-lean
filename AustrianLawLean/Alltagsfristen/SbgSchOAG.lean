import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgSchOAG.Sprengel
import AustrianLawLean.SbgSchOAG.Errichtung

/-!
# Fristen beim sprengelfremden Schulbesuch und nach der Schulenteignung in Salzburg (§§ 35a und 21 Abs 4 Salzburger Schulorganisations-Ausführungsgesetz 1995)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: sprengelfremder Schulbesuch in Salzburg und Entschädigung nach einer Schulenteignung (§§ 35a, 21 Abs 4) | `sbg_bescheidantrag_zwei_wochen`, `sbg_antrag_drei_monate`, `sbg_schulenteignung_gerichtsfrist`

namespace AustrianLawLean.Alltagsfristen.SbgSchOAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid verlangen, wenn der Schulerhalter die Zustimmung verweigert (§ 35a Abs 3 Satz 3). -/
  | bescheidantrag
  /-- Antrag auf sprengelfremden Schulbesuch (§ 35a Abs 2 Satz 2, Sollfrist). -/
  | antragSchulbesuch
  /-- Antrag auf gerichtliche Festsetzung der Enteignungsentschädigung (§ 21 Abs 4 Z 2). -/
  | gerichtlicheFestsetzung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidantrag => .wochen 2
  | .antragSchulbesuch => .monate 3
  | .gerichtlicheFestsetzung => .jahre 1

def beginn : Zeile → Beginn
  | .bescheidantrag => .zustellung
  | .antragSchulbesuch => .rueckwaertsGewollterBeginn
  | .gerichtlicheFestsetzung => .zustellung

def frei : Zeile → Frei
  | .bescheidantrag => .auchHeiligabend
  | .antragSchulbesuch => .offen
  | .gerichtlicheFestsetzung => .ohneHeiligabend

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

/-- Zustellung am 3. Mai 2027: am 3. Mai 2028 ist der Antrag rechtzeitig, am 4. Mai nicht. -/
theorem sbg_schulenteignung_gerichtsfrist :
    dauer .gerichtlicheFestsetzung = .jahre 1 ∧
    AustrianLawLean.SbgSchOAG.Errichtung.gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 3⟩ = some ja ∧
    AustrianLawLean.SbgSchOAG.Errichtung.gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 4⟩ = some nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgSchOAG
