import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.EKHG.Haftung

/-!
# Übersicht „Beträge“: Höchstbeträge der Haftung ohne Verschulden (§§ 15, 16 EKHG)

Zeile der Seite `site/beitraege/betraege/EKHG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchstbeträge nach §§ 15, 16 EKHG | `zeileHoechstbetraege`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.EKHG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Kapital und Jahresrente je Person, Personen zusammen je Kraftfahrzeug, Sachen zusammen, in Cent. -/
def hoechstbetraege : Jahr → List Nat
  | _ => [AustrianLawLean.EKHG.Haftung.kapitalHoechstCent, AustrianLawLean.EKHG.Haftung.rentenHoechstCent,
      AustrianLawLean.EKHG.Haftung.gesamtHoechstPersonenCent, AustrianLawLean.EKHG.Haftung.sachHoechstCent]

theorem zeileHoechstbetraege : hoechstbetraege .j2026 = [213000000, 14000000, 645000000, 134000000] ∧ hoechstbetraege .j2027 = [213000000, 14000000, 645000000, 134000000] := by decide

end AustrianLawLean.Betraege.EKHG
