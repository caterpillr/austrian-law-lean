import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.StmkPflSchErhG.Cluster

/-!
# Übersicht „Beträge“: Zweckzuschuss für ganztägige Schulformen in der Steiermark (§ 37a StPEG 2004)

Zeile der Seite `site/beitraege/betraege/StmkPflSchErhG.md`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.StmkPflSchErhG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Je Schüler und Öffnungstag, Mindest- und Höchstbetrag je Gruppe, in Cent. -/
def stmkZweckzuschuss : Jahr → List Nat
  | _ => [AustrianLawLean.StmkPflSchErhG.Cluster.zuschussJeSchuelertag, AustrianLawLean.StmkPflSchErhG.Cluster.zuschussMindest,
      AustrianLawLean.StmkPflSchErhG.Cluster.zuschussHoechst]

theorem zeileStmkZweckzuschuss : stmkZweckzuschuss .j2026 = [3000, 60000, 300000] ∧ stmkZweckzuschuss .j2027 = [3000, 60000, 300000] := by decide

end AustrianLawLean.Betraege.StmkPflSchErhG
