import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.KvBehelfe

/-!
# Übersicht „Beträge“: GSVG, Paket 4

Zeilen der Seite `site/beitraege/betraege/GSVG-4.md`. Die Aufrufe sind `GSVG.KvBehelfe.heilbehelf`,
`GSVG.KvBehelfe.brille` und `GSVG.KvAnstalt.pauschaleJeTag`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG4

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Mindest-Selbstbehalt bei Heilbehelfen und Brillen in Cent (§ 93 Abs 2 und 2a GSVG). -/
def mindestanteilGsvg (j : Jahr) : List Nat :=
  [((GSVG.KvBehelfe.heilbehelf (jahr j) 10000 false false).map (·.versicherte)).getD 0,
    ((GSVG.KvBehelfe.brille false (jahr j) 20000 false false).map (·.versicherte)).getD 0]

theorem zeileMindestanteilGsvg : mindestanteilGsvg .j2026 = [4620, 13860] ∧ mindestanteilGsvg .j2027 = [4940, 14820] := by decide

/-- Pflegekostenzuschuss je Tag in Cent (SVS-Satzung § 12 Abs 1). -/
def pflegekostenzuschussGsvg (j : Jahr) : List Nat := [(GSVG.KvAnstalt.pauschaleJeTag (jahr j)).getD 0]

theorem zeilePflegekostenzuschussGsvg : pflegekostenzuschussGsvg .j2026 = [43581] ∧ pflegekostenzuschussGsvg .j2027 = [45873] := by decide

end AustrianLawLean.Betraege.GSVG4
