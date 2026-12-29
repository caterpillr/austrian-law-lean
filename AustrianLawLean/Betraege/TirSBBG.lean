import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TirSBBG.Zulassung

/-!
# Geldstrafe für das Führen einer Sozialbetreuungs-Bezeichnung in Tirol für die Übersicht (§ 59 Abs 1 Tiroler SBBG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Tirol, Berufsbezeichnung ohne Berechtigung (§ 59 Abs 1 Tiroler SBBG) | `zeileSozialbezeichnungTirol`

namespace AustrianLawLean.Betraege.TirSBBG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 59 Abs 1: Höchstbetrag der Geldstrafe in Cent. -/
def sozialbezeichnungTirol : Jahr → List Nat
  | .j2026 => [AustrianLawLean.TirSBBG.hoechstbetragCent .fuehrenOhne]
  | .j2027 => [AustrianLawLean.TirSBBG.hoechstbetragCent .fuehrenOhne]

theorem zeileSozialbezeichnungTirol : sozialbezeichnungTirol .j2026 = [50000] ∧ sozialbezeichnungTirol .j2027 = [50000] := by decide

end AustrianLawLean.Betraege.TirSBBG
