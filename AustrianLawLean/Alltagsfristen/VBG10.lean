import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Ueberleitung

/-!
# Fristen aus dem VBG für die Übersicht (§ 89 Abs 7 Z 2)

Die Zeile der Fristen-Seite: Widerruf der Überleitung in die Entlohnungsschemata v und h (`VBG.Ueberleitung.widerrufRechtzeitig`). Für
Vertragsbedienstete des Bundes.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Widerruf der Überleitung (§ 89 Abs 7 VBG) | `vbg_uebersicht_widerruf`

namespace AustrianLawLean.Alltagsfristen.VBG10

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.VBG.Ueberleitung (widerrufRechtzeitig)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überleitung widerrufen (§ 89 Abs 7 Z 2). -/
  | vertragsbediensteteUeberleitungWiderruf
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vertragsbediensteteUeberleitungWiderruf => .monate 3

def beginn : Zeile → Beginn
  | .vertragsbediensteteUeberleitungWiderruf => .bekanntgabe

def frei : Zeile → Frei
  | .vertragsbediensteteUeberleitungWiderruf => .ohneHeiligabend

set_option maxRecDepth 100000 in
/-- Bekanntgabe am 12. März 2027: Das Ende am Samstag, 12. Juni rückt auf Montag, 14. Juni. -/
theorem vbg_uebersicht_widerruf :
    dauer .vertragsbediensteteUeberleitungWiderruf = .monate 3 ∧
    widerrufRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 6, 14⟩ = .ja ∧ widerrufRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 6, 15⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.VBG10
