import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgLWSchG.Berufsschulpflicht

/-!
# Geldstrafe bei verletzter land- und forstwirtschaftlicher Berufsschulpflicht in Salzburg für die Übersicht der Beträge (§ 128 Abs 1 Slbg. LWSchG 2018)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe bei verletzter Berufsschulpflicht in der Land- und Forstwirtschaft, Salzburg | `zeileSbgBerufsschulStrafe`

namespace AustrianLawLean.Betraege.SbgLWSchG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.SbgLWSchG.Berufsschulpflicht (Strafe)

/-- Höchststrafe in Cent. -/
def berufsschulStrafe : Jahr → List Nat
  | _ =>
    match AustrianLawLean.SbgLWSchG.Berufsschulpflicht.strafe .schulpflichtige true false true with
    | .bisZu c => [c]
    | _ => []

theorem zeileSbgBerufsschulStrafe : berufsschulStrafe .j2026 = [73000] ∧ berufsschulStrafe .j2027 = [73000] := by decide

end AustrianLawLean.Betraege.SbgLWSchG
