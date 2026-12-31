import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.ASVG.Nettoeinkommen292

/-!
# Wert der freien Station für die Übersicht (§ 292 Abs 3 ASVG)

Die Zeile der Beträge-Seite, aus `ASVG.Nettoeinkommen292.freieStation`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: freie Station bei der Ausgleichszulage 2026 und 2027 (§ 292 ASVG) | `zeileFreieStation`

namespace AustrianLawLean.Betraege.ASVGLuecken

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG

/-- Wert der vollen freien Station in Cent je Monat. -/
def freieStation : Jahr → List Nat
  | .j2026 => (Nettoeinkommen292.freieStation 2026).toList
  | .j2027 => (Nettoeinkommen292.freieStation 2027).toList

theorem zeileFreieStation : freieStation .j2026 = [38643] ∧ freieStation .j2027 = [39957] := by decide

end AustrianLawLean.Betraege.ASVGLuecken
