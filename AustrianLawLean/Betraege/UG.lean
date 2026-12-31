import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.UG.Nostrifizierung
import AustrianLawLean.UG.Strafbestimmungen

/-!
# Übersicht „Beträge“: Universitätsgesetz (§§ 90 Abs 6, 116 und 116a UG)

Zeilen der Seite `site/beitraege/betraege/UG.md`, Stand 31. Dezember 2026. Die Beträge stehen im Gesetz selbst.
Die Strafbeträge sind Höchststrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Nostrifizierungstaxe (§ 90 Abs 6 UG), Höchststrafen für Titel und Ghostwriting (§§ 116, 116a UG) | `zeileNostrifizierung`, `zeileTitelstrafe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.UG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Taxe für die Nostrifizierung, in Cent. -/
def nostrifizierung : Jahr → List Nat
  | _ => [AustrianLawLean.UG.Nostrifizierung.taxeCent]

theorem zeileNostrifizierung : nostrifizierung .j2026 = [15000] ∧ nostrifizierung .j2027 = [15000] := by decide

/-- § 116 Abs 1: Höchststrafe für unberechtigte akademische Bezeichnungen, in Cent. -/
def titelstrafe : Jahr → List Nat
  | _ => [AustrianLawLean.UG.Strafbestimmungen.hoechststrafe116]

theorem zeileTitelstrafe : titelstrafe .j2026 = [1500000] ∧ titelstrafe .j2027 = [1500000] := by decide

/-- § 116a Abs 1 und 3: Höchststrafe für Ghostwriting (Herstellen, Bereitstellen, öffentliches Anbieten), in Cent. -/
def ghostwriting : Jahr → List Nat
  | _ => [AustrianLawLean.UG.Strafbestimmungen.hoechststrafe116a false]

theorem zeileGhostwriting : ghostwriting .j2026 = [2500000] ∧ ghostwriting .j2027 = [2500000] := by decide

/-- § 116a Abs 4 Satz 1: Höchststrafe für Ghostwriting, um wiederkehrend Einkommen zu erzielen, in Cent. -/
def ghostwritingGewerbsmaessig : Jahr → List Nat
  | _ => [AustrianLawLean.UG.Strafbestimmungen.hoechststrafe116a true]

theorem zeileGhostwritingGewerbsmaessig : ghostwritingGewerbsmaessig .j2026 = [6000000] ∧ ghostwritingGewerbsmaessig .j2027 = [6000000] := by decide

end AustrianLawLean.Betraege.UG
