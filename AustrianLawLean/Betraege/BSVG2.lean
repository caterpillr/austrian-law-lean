import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.BeitraegeWeitere
import AustrianLawLean.BSVG.Beitragsgrundlage

/-!
# Übersicht „Beträge“: BSVG, Paket 2

Zeilen der Seite `site/beitraege/betraege/BSVG-2.md`: Mindestbeitragsgrundlage in der Kranken- und Pensionsversicherung
(§ 23 Abs 10 BSVG) und Gutschrift von Krankenversicherungsbeiträgen (§ 24f BSVG).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG2

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Mindestbeitragsgrundlage in der Kranken- und Pensionsversicherung der Bauern in Cent. -/
def mindestbeitragsgrundlage : Jahr → List Nat
  | .j2026 => [55110]
  | .j2027 => [55110]

/-- Niedrigste und höchste Gutschrift je versicherter Person in Cent (§ 24f Abs 3; der Text ist 2027 unverändert). -/
def gutschriftSpanne : Jahr → List Nat
  | .j2026 => [6000, 31500]
  | .j2027 => [6000, 31500]

theorem zeileMindestbeitragsgrundlage : mindestbeitragsgrundlage .j2026 = [55110] ∧ mindestbeitragsgrundlage .j2027 = [55110] := by decide

theorem zeileGutschriftSpanne : gutschriftSpanne .j2026 = [6000, 31500] ∧ gutschriftSpanne .j2027 = [6000, 31500] := by decide

/-- Die Zeilenwerte sind die der Funktionen. -/
theorem zeilen_wie_modell :
    mindestbeitragsgrundlage .j2026 = [BSVG.Beitragsgrundlage.mindestKvPv2026] ∧
    mindestbeitragsgrundlage .j2027 = [BSVG.Beitragsgrundlage.mindestKvPv2027] ∧
    BSVG.BeitraegeWeitere.gutschrift true 290000 = 6000 ∧ BSVG.BeitraegeWeitere.gutschrift true 180000 = 31500 ∧
    BSVG.BeitraegeWeitere.gutschrift true 290001 = 0 ∧
    (BSVG.BeitraegeWeitere.tabelle.map (·.2)).all (fun b => decide (6000 ≤ b ∧ b ≤ 31500)) = true := by decide

end AustrianLawLean.Betraege.BSVG2
