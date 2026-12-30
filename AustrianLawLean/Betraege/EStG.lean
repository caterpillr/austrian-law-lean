import AustrianLawLean.EStG.Aktivitaetsfreibetrag
import AustrianLawLean.Betraege.Uebersicht

/-!
# Beträge aus dem EStG für die Übersicht (§ 105a Abs 4 EStG)

Höchstbetrag des Aktivitätsfreibetrags je Monat; er gilt für Einkünfte ab 2027 (`EStG.Aktivitaetsfreibetrag`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Aktivitätsfreibetrag (§ 105a Abs 4 EStG) | `zeileAktivitaetsfreibetrag`

namespace AustrianLawLean.Betraege.EStG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.EStG.Aktivitaetsfreibetrag (monatsbetragCent hoechstMonatCent)

/-- Höchstbetrag je Monat in Cent; 2026 gibt es ihn nicht. -/
def aktivitaetsfreibetrag : Jahr → List Nat
  | .j2026 => []
  | .j2027 => [monatsbetragCent (hoechstMonatCent + 1)]

theorem zeileAktivitaetsfreibetrag : aktivitaetsfreibetrag .j2026 = [] ∧ aktivitaetsfreibetrag .j2027 = [125000] := by decide

end AustrianLawLean.Betraege.EStG
