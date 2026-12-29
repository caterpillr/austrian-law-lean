import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeWVTriesting.Strafen

/-!
# Veränderungsanzeige an den Triestingtal-Wasserverband (§ 29)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Veränderungsanzeige an den Triestingtal-Wasserverband (§ 29) | `triestingtal_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.NOeWVTriesting

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Zwei Wochen nach dem Eintritt der Veränderung (§ 29 Abs 1). -/
  | veraenderungsanzeige
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .veraenderungsanzeige => .wochen 2

def beginn : Zeile → Beginn
  | .veraenderungsanzeige => .eintrittAenderung

def frei : Zeile → Frei
  | .veraenderungsanzeige => .offen

/-- Am 14. Tag nicht versäumt, am 15. versäumt, mit Verlängerung `offen`. -/
theorem triestingtal_zwei_wochen :
    dauer .veraenderungsanzeige = .wochen 2 ∧
    AustrianLawLean.NOeWVTriesting.Strafen.anzeigeVerpasst 14 false 0 false = .nein ∧
    AustrianLawLean.NOeWVTriesting.Strafen.anzeigeVerpasst 15 false 0 false = .ja ∧
    AustrianLawLean.NOeWVTriesting.Strafen.anzeigeVerpasst 15 false 0 true = .offen := by decide

end AustrianLawLean.Alltagsfristen.NOeWVTriesting
