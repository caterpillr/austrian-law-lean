import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HDG.Verjaehrung

/-!
# Überprüfung einer im Einsatz verhängten Disziplinarstrafe (§ 82 Heeresdisziplinargesetz 2014)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Gerechnet wird ab 9. Juli 2019; davor ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfung einer im Einsatz verhängten Disziplinarstrafe beantragen (§ 82 Abs 6 HDG) | `hdg_ueberpruefung_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.HDG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Überprüfung (§ 82 Abs 6). -/
  | ueberpruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ueberpruefung => .wochen 4

def beginn : Zeile → Beginn
  | .ueberpruefung => .einsatzende

def frei : Zeile → Frei
  | .ueberpruefung => .auchHeiligabend

/-- Einsatzende 1. März 2021: am 29. März rechtzeitig, am 30. März nicht mehr. -/
theorem hdg_ueberpruefung_vier_wochen :
    dauer .ueberpruefung = .wochen 4 ∧
    AustrianLawLean.HDG.Verjaehrung.ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 29⟩ = ja ∧
    AustrianLawLean.HDG.Verjaehrung.ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 30⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.HDG
