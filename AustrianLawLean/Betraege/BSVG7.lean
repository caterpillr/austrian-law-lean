import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.PvAusgleichszulage
import AustrianLawLean.BSVG.PvAusgleichszulageBetrieb

/-!
# Übersicht „Beträge“: BSVG, Paket 7

Zeilen der Seite `site/beitraege/betraege/BSVG-7.md`: das angenommene Einkommen des Partners ohne Nachweis (§ 142 Abs 4) und die
höchste Pauschale aus einem übergebenen Hof (§ 140 Abs 7).

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG7

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG.Beitragsgrundlage (hbgTag2026 hbgTag2027)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Angenommenes Einkommen des Partners in Cent je Monat (§ 142 Abs 4 BSVG). -/
def partnerEinkommenOhneNachweisBsvg (j : Jahr) : List Nat :=
  [BSVG.PvAusgleichszulage.partnerEinkommen none (match j with | .j2026 => hbgTag2026 | .j2027 => hbgTag2027)]

theorem zeilePartnerEinkommenOhneNachweisBsvg : partnerEinkommenOhneNachweisBsvg .j2026 = [808500] ∧ partnerEinkommenOhneNachweisBsvg .j2027 = [864500] := by decide

/-- Pauschale ab dem Schwellenwert, allein und mit Partner, Cent je Monat (§ 140 Abs 7 BSVG). -/
def ausgedingePauschaleBsvg (j : Jahr) : List Nat :=
  [(5600, false), (5600, true)].map (fun (ew, paar) =>
    match BSVG.PvAusgleichszulageBetrieb.pauschale .ueberlassen true true false ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ (jahr j) ew paar false 1 1
        .nein .nein .nein with
    | some (.pauschal c) => c
    | _ => 0)

theorem zeileAusgedingePauschaleBsvg : ausgedingePauschaleBsvg .j2026 = [9813, 15481] ∧ ausgedingePauschaleBsvg .j2027 = [10137, 15992] := by decide

end AustrianLawLean.Betraege.BSVG7
