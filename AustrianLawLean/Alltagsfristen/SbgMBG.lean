import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgMBG.Urlaub

/-!
# Fristen aus dem Salzburger Magistrats-Bedienstetengesetz für die Übersicht (§ 79 Abs 1 MBG)

Die Zeile der Fristen-Seite zum Verfall des Erholungsurlaubs der Bediensteten der Stadt Salzburg. Die Rechnung kommt aus
`SbgMBG.Urlaub`; dort stehen Hemmung, Mindesturlaub und das Unionsrecht.

## Geltungsbeginn

§ 79 Abs 1 MBG in der Fassung seit 1. September 2012 (`SbgMBG.Urlaub`, Kopf). Die Zeile gilt für Urlaubsjahre ab dann.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verfall des Urlaubs bei der Stadt Salzburg (§ 79 MBG) | `sbg_mbg_urlaub_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.SbgMBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verbrauch des Erholungsurlaubs vor dem Verfall. -/
  | urlaubVerfall
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urlaubVerfall => .jahre 1

def beginn : Zeile → Beginn
  | .urlaubVerfall => .urlaubsjahrEnde

def frei : Zeile → Frei
  | .urlaubVerfall => .offen

/-- Ein Jahr nach dem Ende des Urlaubsjahres 2026: am 31. Dezember 2027 nicht verfallen, am Tag danach verfallen, wenn keine Hemmung
vorliegt und es nicht um den unionsrechtlichen Mindesturlaub geht. -/
theorem sbg_mbg_urlaub_ein_jahr :
    dauer .urlaubVerfall = .jahre 1 ∧
    AustrianLawLean.SbgMBG.Urlaub.verfallen 2026 ⟨2027, 12, 31⟩ true false .offen = .nein ∧
    AustrianLawLean.SbgMBG.Urlaub.verfallen 2026 ⟨2028, 1, 1⟩ true false .offen = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgMBG
