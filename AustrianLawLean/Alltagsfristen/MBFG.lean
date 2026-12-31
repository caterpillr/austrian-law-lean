import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MBFG.Verjaehrung

/-!
# Verjährung der Geldleistungen nach dem Militärberufsförderungsgesetz (§ 13a MBFG 2004)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

§ 13a MBFG 2004 gilt seit 30. Juni 2015 (§ 14 Abs 4 Z 1). Für früher entstandene Ansprüche ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Geldleistungen der Militärberufsförderung verjähren in drei Jahren (§ 13a MBFG 2004) | `mbfg_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.MBFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anspruch auf Geldleistungen geltend machen (§ 13a Abs 1). -/
  | geldleistung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .geldleistung => .jahre 3

def beginn : Zeile → Beginn
  | .geldleistung => .eintrittEreignis

def frei : Zeile → Frei
  | .geldleistung => .offen

/-- Entstanden am 30. Juni 2015: bis 30. Juni 2018 rechtzeitig; danach steht wegen Hemmung nichts fest. -/
theorem mbfg_drei_jahre :
    dauer .geldleistung = .jahre 3 ∧
    AustrianLawLean.MBFG.Verjaehrung.anspruchGeltendGemacht ⟨2015, 6, 30⟩ ⟨2018, 6, 30⟩ = ja ∧
    AustrianLawLean.MBFG.Verjaehrung.anspruchGeltendGemacht ⟨2015, 6, 30⟩ ⟨2018, 7, 1⟩ = offen := by decide +kernel

/-- Vor dem 30. Juni 2015 entstanden: `offen`. -/
example : AustrianLawLean.MBFG.Verjaehrung.anspruchGeltendGemacht ⟨2015, 6, 29⟩ ⟨2015, 7, 1⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.MBFG
