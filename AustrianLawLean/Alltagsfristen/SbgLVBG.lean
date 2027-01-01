import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgLVBG.Leistungsfeststellung
import AustrianLawLean.SbgLVBG.Zulagen

/-!
# Fristen für Vertragsbedienstete des Landes Salzburg (§§ 21d, 21e und 56 L-VBG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburger Landes-Vertragsbedienstete, Leistungsfeststellung und Nebengebührenwerte, Antrag bis 31. Oktober (§§ 21d, 21e, 56) | `sbg_lvwg_vier_wochen`, `sbg_bestreitung_drei_jahre`, `sbg_antrag_bis_oktober`

namespace AustrianLawLean.Alltagsfristen.SbgLVBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überprüfung der Dienstgebererklärung beim Landesverwaltungsgericht (§ 21e Abs 3). -/
  | leistungsfeststellungGericht
  /-- Bestreitung der bekanntgegebenen Summe der Nebengebührenwerte (§ 56 Abs 2). -/
  | nebengebuehrenwerte
  /-- Antrag auf Leistungsfeststellung bis 31. Oktober (§ 21d Abs 1). -/
  | leistungsfeststellungAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .leistungsfeststellungGericht => .wochen 4
  | .nebengebuehrenwerte => .jahre 3
  | .leistungsfeststellungAntrag => .monate 10

def beginn : Zeile → Beginn
  | .leistungsfeststellungGericht => .zustellung
  | .nebengebuehrenwerte => .bekanntgabe
  | .leistungsfeststellungAntrag => .jahresende

def frei : Zeile → Frei
  | .leistungsfeststellungGericht => .auchHeiligabend
  | .nebengebuehrenwerte => .ohneHeiligabend
  | .leistungsfeststellungAntrag => .offen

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
/-- Zehn Monate ab Ende 2026 enden am 31. Oktober 2027; in der Fassung (bis 30. Juni 2027) ist der November 2026 zu spät. -/
theorem sbg_antrag_bis_oktober :
    dauer .leistungsfeststellungAntrag = .monate 10 ∧
    AustrianLawLean.SbgLVBG.Leistungsfeststellung.bisOktober ⟨2026, 11, 15⟩ = .nein ∧
    AustrianLawLean.SbgLVBG.Leistungsfeststellung.bisOktober ⟨2026, 11, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgLVBG
