import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeAbgG.Strafen

/-!
# Selbst zu berechnende Abgaben in Oberösterreich (§ 12 Oö. AbgG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Selbst zu berechnende Abgaben in Oberösterreich (§ 12 Oö. AbgG) | `ooeabgg_fuenf_tage`

namespace AustrianLawLean.Alltagsfristen.OoeAbgG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zahlung bis zum fünften Tag nach Fälligkeit (§ 12 Abs 1). -/
  | selbstberechneteAbgabe
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .selbstberechneteAbgabe => .tage 5

def beginn : Zeile → Beginn
  | .selbstberechneteAbgabe => .faelligkeit

def frei : Zeile → Frei
  | .selbstberechneteAbgabe => .offen

/-- Am fünften Tag kein Verstoß, am sechsten (nach einem Werktag) Verstoß; war der fünfte Tag kein Werktag, `offen`. -/
theorem ooeabgg_fuenf_tage :
    dauer .selbstberechneteAbgabe = .tage 5 ∧
    AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .ja 5 false 0 = .nein ∧
    AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .ja 6 false 0 = .ja ∧
    AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .ja 6 true 2 = .offen := by decide

end AustrianLawLean.Alltagsfristen.OoeAbgG
