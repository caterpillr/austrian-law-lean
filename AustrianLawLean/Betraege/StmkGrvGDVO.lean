import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.StmkGrvGDVO.Verordnung

/-!
# Übersicht „Beträge“: Höchstsätze der Grundversorgung in der Steiermark (§ 1 Z 2 bis 4 StGVG-DVO)

Zeile der Seite `site/beitraege/betraege/StmkGrvGDVO.md`, Stand 31. Dezember 2026. Die Höchstsätze gelten für Leistungen, die in
Geld ausbezahlt werden.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchstsätze Grundversorgung Steiermark | `zeileGrundversorgungStmk`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.StmkGrvGDVO

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.StmkGrvGDVO.Verordnung (betrag)

/-- Miete allein und Familie, Verpflegung Erwachsene und Minderjährige, Taschengeld, in Cent. -/
def grundversorgungStmk : Jahr → List Nat
  | _ => [betrag .mieteEinzelperson, betrag .mieteFamilie, betrag .verpflegungErwachsene,
      betrag .verpflegungMinderjaehrige, betrag .taschengeld]

theorem zeileGrundversorgungStmk : grundversorgungStmk .j2026 = [16500, 33000, 26000, 14500, 4000] ∧ grundversorgungStmk .j2027 = [16500, 33000, 26000, 14500, 4000] := by decide

end AustrianLawLean.Betraege.StmkGrvGDVO
