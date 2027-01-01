import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.LWAG.Zuwendungen

/-!
# Beträge der Übersicht ‚Beträge 2027‘ aus dem LWA-G

Die Zahlen stammen aus `LWAG.Zuwendungen`. 2026 gab es die Zuwendung nach § 3c noch nicht.

## Mutation

`tools/mutiere.py`: 17 gültige Mutanten, 13 getötet. Die vier Überlebenden ändern nur das erste Argument von `einkommensgrenze` (Zahl der
Unterhaltspflichtigen), bei dem `0` wie `1` und `3` wie `2` zählt: gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: 300 € je Kind und Einkommensgrenzen (§ 3c LWA-G), Schulstartpaket (§ 3b LWA-G) | `zeileLwagZuwendung`, `zeileLwagGrenzen`, `zeileLwagSchulstartpaket`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.LWAG

open AustrianLawLean.LWAG.Zuwendungen
open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 3c Abs 1: 300 Euro jährlich je Kind, ab 2027. -/
def lwagZuwendungJeKind : Jahr → List Nat
  | .j2026 => []
  | .j2027 => [betrag3c]

/-- § 3c Abs 5a: Jahres-Netto-Grenzen (eine, zwei, getrennt lebende Unterhaltspflichtige), dazu die Erhöhung je Kind unter 14 und ab 14. -/
def lwagEinkommensgrenzen : Jahr → List Nat
  | .j2026 => []
  | .j2027 => [einkommensgrenze 1 false 0 0, einkommensgrenze 2 false 0 0, einkommensgrenze 2 true 0 0,
      jeKindUnter14, jeKindAb14]

/-- § 3b Abs 1: Schulstartpaket bei Sozialhilfe, zweimal 150 Euro im Jahr. -/
def lwagSchulstartpaket : Jahr → List Nat
  | .j2026 => [schulstartpaketCent]
  | .j2027 => [schulstartpaketCent]

theorem zeileLwagZuwendung : lwagZuwendungJeKind .j2026 = [] ∧ lwagZuwendungJeKind .j2027 = [30000] := by decide

theorem zeileLwagGrenzen : lwagEinkommensgrenzen .j2026 = [] ∧ lwagEinkommensgrenzen .j2027 = [2192800, 3289100, 4385600, 657800, 1096400] := by decide

theorem zeileLwagSchulstartpaket : lwagSchulstartpaket .j2026 = [30000] ∧ lwagSchulstartpaket .j2027 = [30000] := by decide



end AustrianLawLean.Betraege.LWAG
