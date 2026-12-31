import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TirLWSchG.Berufsschulpflicht

/-!
# Geldstrafe bei verletzter land- und forstwirtschaftlicher Berufsschulpflicht in Tirol für die Übersicht der Beträge (§ 128 Abs 1 LwSchuG 2012)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe bei verletzter Berufsschulpflicht in der Land- und Forstwirtschaft, Tirol | `zeileTirBerufsschulStrafe`

namespace AustrianLawLean.Betraege.TirLWSchG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.TirLWSchG.Berufsschulpflicht (Strafe)

/-- Höchststrafe in Cent. -/
def berufsschulStrafe : Jahr → List Nat
  | _ =>
    match AustrianLawLean.TirLWSchG.Berufsschulpflicht.strafe (.berufsschulpflichtige true) false true with
    | .bisZu c => [c]
    | _ => []

theorem zeileTirBerufsschulStrafe : berufsschulStrafe .j2026 = [100000] ∧ berufsschulStrafe .j2027 = [100000] := by decide

end AustrianLawLean.Betraege.TirLWSchG
