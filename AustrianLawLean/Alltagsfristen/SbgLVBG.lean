import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgLVBG.Leistungsfeststellung
import AustrianLawLean.SbgLVBG.Zulagen

/-!
# Fristen für Vertragsbedienstete des Landes Salzburg (§§ 21e und 56 L-VBG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburger Landes-Vertragsbedienstete, Leistungsfeststellung und Nebengebührenwerte (§§ 21e, 56) | `sbg_lvwg_vier_wochen`, `sbg_bestreitung_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.SbgLVBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überprüfung der Dienstgebererklärung beim Landesverwaltungsgericht (§ 21e Abs 3). -/
  | leistungsfeststellungGericht
  /-- Bestreitung der bekanntgegebenen Summe der Nebengebührenwerte (§ 56 Abs 2). -/
  | nebengebuehrenwerte
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .leistungsfeststellungGericht => .wochen 4
  | .nebengebuehrenwerte => .jahre 3

def beginn : Zeile → Beginn
  | .leistungsfeststellungGericht => .zustellung
  | .nebengebuehrenwerte => .bekanntgabe

def frei : Zeile → Frei
  | .leistungsfeststellungGericht => .auchHeiligabend
  | .nebengebuehrenwerte => .ohneHeiligabend

/-- Zustellung am 4. Jänner 2027: Die vier Wochen enden am 1. Februar. -/
theorem sbg_lvwg_vier_wochen :
    dauer .leistungsfeststellungGericht = .wochen 4 ∧
    AustrianLawLean.SbgLVBG.Leistungsfeststellung.fristLvwg ⟨2027, 1, 4⟩ = some (.am (Datum.toTag ⟨2027, 2, 1⟩)) := by
  decide +kernel

/-- Bekanntgabe am 2. Jänner 2024: Das Ende ist der 4. Jänner 2027. -/
theorem sbg_bestreitung_drei_jahre :
    dauer .nebengebuehrenwerte = .jahre 3 ∧
    AustrianLawLean.SbgLVBG.Zulagen.bestreitungsEnde ⟨⟨2010, 1, 1⟩, false⟩ ⟨2024, 1, 2⟩ = some (.am (Datum.toTag ⟨2027, 1, 4⟩)) := by
  decide +kernel


end AustrianLawLean.Alltagsfristen.SbgLVBG
