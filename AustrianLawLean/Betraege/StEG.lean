import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.StEG.Hoehe

/-!
# Übersicht „Beträge“: Haftentschädigung je Hafttag (§ 5 StEG)

Zeile der Seite `site/beitraege/betraege/StEG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Haftentschädigung je Tag nach § 5 Abs 2 StEG | `zeileHafttag`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.StEG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Mindest- und Höchstbetrag je Tag in Cent. -/
def hafttag : Jahr → List Nat
  | _ => [AustrianLawLean.StEG.Hoehe.mindestProTagCent, AustrianLawLean.StEG.Hoehe.hoechstProTagCent]

theorem zeileHafttag : hafttag .j2026 = [2000, 5000] ∧ hafttag .j2027 = [2000, 5000] := by decide

end AustrianLawLean.Betraege.StEG
