import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BKUVG.KvBehelfe

/-!
# Übersicht „Beträge“: B-KUVG, Paket 3

Zeilen der Seite `site/beitraege/betraege/BKUVG-3.md`: Mindest-Selbstbehalt bei Heilbehelfen und Brillen (§ 65 Abs 2 und 2a B-KUVG) und Zuzahlung bei
Rehabilitation je Verpflegstag (§ 65a Abs 5 B-KUVG). Die Aufrufe sind `BKUVG.KvBehelfe.grundaufteilung` und `zuzahlungReha`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BKUVG3

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Mindest-Selbstbehalt bei Heilbehelfen und Brillen (Versicherte) in Cent. -/
def mindestanteilBkuvg (j : Jahr) : List Nat :=
  [((BKUVG.KvBehelfe.grundaufteilung .behelf (jahr j) 10000).map (·.versicherte)).getD 0,
    ((BKUVG.KvBehelfe.grundaufteilung (.brille false) (jahr j) 20000).map (·.versicherte)).getD 0]

theorem zeileMindestanteilBkuvg : mindestanteilBkuvg .j2026 = [4620, 13860] ∧ mindestanteilBkuvg .j2027 = [4940, 14820] := by decide

/-- Niedrigste und höchste Zuzahlung je Verpflegstag in Cent (Einkommen 1 500 € und 3 000 € im Monat). -/
def zuzahlungRehaBkuvg (j : Jahr) : List Nat :=
  [(BKUVG.KvBehelfe.zuzahlungReha (jahr j) 150000 1 0 true false).getD 0,
    (BKUVG.KvBehelfe.zuzahlungReha (jahr j) 300000 1 0 true false).getD 0]

theorem zeileZuzahlungRehaBkuvg : zuzahlungRehaBkuvg .j2026 = [1106, 2687] ∧ zuzahlungRehaBkuvg .j2027 = [1157, 2811] := by decide

end AustrianLawLean.Betraege.BKUVG3
