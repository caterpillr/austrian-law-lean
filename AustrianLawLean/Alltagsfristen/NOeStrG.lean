import AustrianLawLean.NOeStrG.Bewilligung
import AustrianLawLean.Alltagsfristen.Uebersicht

/-!
# Fristen für die Übersichtsseiten: NÖ Straßengesetz

Die Zeilen der Seite site/fristen.md stehen in site/beitraege/fristen/NOeStrG.md.

## Geltungsbeginn

Die Zeile gilt für Anträge ab dem 1. Jänner 2026 (`giltAb`, § 27 Abs 3); für frühere Anträge gibt die Fachfunktion `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: NÖ Straßengesetz: Einwendungsfrist (Zeilen der Übersichtsseite Fristen) | `dauer`, `beginn`, `frei`

namespace AustrianLawLean.Alltagsfristen.NOeStrG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeStrG.Bewilligung (parteistellungErloschen beispielKalender)

/-- Erster Tag der Anträge, für die die Zeile gilt (§ 27 Abs 3). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2026, 1, 1⟩

/-- Die Zeilen. -/
inductive Zeile where
  /-- Einwendungen ohne Verhandlung (§ 12 Abs 3). -/
  | einwendungen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einwendungen => .wochen 2

def beginn : Zeile → Beginn
  | .einwendungen => .zustellung

def frei : Zeile → Frei
  | .einwendungen => .auchHeiligabend

/-- Zustellung am 1. Juni 2026: am 15. Juni noch Partei, am 16. Juni nicht mehr. -/
theorem noestrg_einwendungen_zwei_wochen :
    dauer .einwendungen = .wochen 2 ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ none none false true = some nein ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ none none false true = some ja := by
  decide

/-- Aufgabe zur Post am letzten Tag (15. Juni 2026), Einlangen am 18. Juni: Die Parteistellung bleibt. -/
theorem noestrg_einwendungen_postlauf :
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 18⟩) (some ⟨2026, 6, 15⟩)
      false true = some nein := by
  decide +kernel

/-- Antrag am 31. Dezember 2025: Das Modell dieser Zeile sagt nichts. -/
theorem noestrg_einwendungen_alter_antrag :
    giltAb = ⟨2026, 1, 1⟩ ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ none none false true = none := by
  decide

end AustrianLawLean.Alltagsfristen.NOeStrG
