import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.IngG.Ingenieurgesetz2017

/-!
# Fristen aus dem Ingenieurgesetz 2017 für die Übersicht (§ 9 Abs 2)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Fachgespräch mindestens eine Woche vorher absagen (§ 9 Abs 2 IngG 2017) | `ing_absage_eine_woche`

namespace AustrianLawLean.Alltagsfristen.IngG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Absage des Fachgesprächs (§ 9 Abs 2 Satz 3). -/
  | fachgespraechAbsage
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fachgespraechAbsage => .wochen 1

def beginn : Zeile → Beginn
  | .fachgespraechAbsage => .eintrittEreignis

def frei : Zeile → Frei
  | .fachgespraechAbsage => .offen

/-- Sieben Tage vor dem Termin ist rechtzeitig, sechs sind zu spät. -/
theorem ing_absage_eine_woche :
    dauer .fachgespraechAbsage = .wochen 1 ∧
    AustrianLawLean.IngG.Ingenieurgesetz2017.rueckzahlung 50000 false true 7 .nein = .betrag 50000 ∧
    AustrianLawLean.IngG.Ingenieurgesetz2017.rueckzahlung 50000 false true 6 .nein = .verfallen := by
  decide

end AustrianLawLean.Alltagsfristen.IngG
