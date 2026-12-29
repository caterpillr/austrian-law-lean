import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirAbgG.Strafen

/-!
# Selbst zu berechnende Abgaben in Tirol (§ 9 Abs 1 Tir. AbgG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Selbst zu berechnende Abgaben in Tirol (§ 9 Abs 1 Tir. AbgG) | `tirabgg_fuenf_tage`

namespace AustrianLawLean.Alltagsfristen.TirAbgG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zahlung bis zum fünften Tag nach Fälligkeit (§ 9 Abs 1). -/
  | selbstberechneteAbgabeTirol
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .selbstberechneteAbgabeTirol => .tage 5

def beginn : Zeile → Beginn
  | .selbstberechneteAbgabeTirol => .faelligkeit

def frei : Zeile → Frei
  | .selbstberechneteAbgabeTirol => .offen

/-- Am fünften Tag kein Verstoß, am sechsten (nach einem Werktag) Verstoß; war der fünfte Tag kein Werktag, `offen`; wer Höhe und
Gründe bekanntgegeben hat, ist nicht strafbar. -/
theorem tirabgg_fuenf_tage :
    dauer .selbstberechneteAbgabeTirol = .tage 5 ∧
    AustrianLawLean.TirAbgG.Strafen.selbstberechnet true false 5 false false false 0 .ja = .nein ∧
    AustrianLawLean.TirAbgG.Strafen.selbstberechnet true false 6 false false false 0 .ja = .ja ∧
    AustrianLawLean.TirAbgG.Strafen.selbstberechnet true false 6 true false false 2 .ja = .offen ∧
    AustrianLawLean.TirAbgG.Strafen.selbstberechnet true true 6 false false false 0 .ja = .nein := by decide

end AustrianLawLean.Alltagsfristen.TirAbgG
