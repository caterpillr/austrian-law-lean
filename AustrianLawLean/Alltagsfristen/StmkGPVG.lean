import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermark, Wahlvorschlag zur Gemeinde-Personalvertretungswahl (§ 28 Abs 1)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Wahlvorschlag zur Gemeinde-Personalvertretungswahl (§ 28 Abs 1) | `stmk_wahlvorschlag_drei_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkGPVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Wahlvorschlag einbringen. -/
  | wahlvorschlag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .wahlvorschlag => .wochen 3

def beginn : Zeile → Beginn
  | .wahlvorschlag => .rueckwaertsWahltag

def frei : Zeile → Frei
  | .wahlvorschlag => .offen

set_option maxRecDepth 100000 in
/-- § 28 Abs 1: drei Wochen vor dem Wahltag am Mittwoch, 9. Juni 2027.
    @key 20000442/p28/abs1/satz1 -/
theorem stmk_wahlvorschlag_drei_wochen :
    dauer .wahlvorschlag = .wochen 3 ∧
    AustrianLawLean.StmkGPVG.Wahl.wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 19⟩ = .ja ∧
    AustrianLawLean.StmkGPVG.Wahl.wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 20⟩ = .nein := by
  decide

end AustrianLawLean.Alltagsfristen.StmkGPVG
