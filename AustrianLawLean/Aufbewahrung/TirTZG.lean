import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.TirTZG.Besamung

/-!
# Aufbewahrung von Belegscheinen und Daten zur Besamung und Embryoübertragung: Tirol (§ 6 Abs 1, § 8 Abs 3, § 11 Abs 2 Tir. TZG 2019)

Zeilen der Seite `site/beitraege/aufbewahrung/TirTZG.md`. Die Übersichtszeilen sprechen vom geltenden Recht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Belegschein, Daten zur Besamung und Embryoübertragung in Tirol (Tir. TZG 2019) | `zahl_belegschein_tirtzg`, `zahl_daten_tirtzg`

namespace AustrianLawLean.Aufbewahrung.TirTZG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | belegschein
  | besamung
  | embryo
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren. -/
def jahre : Zeile → Nat
  | .belegschein | .besamung | .embryo => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .belegschein | .besamung | .embryo => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .belegschein | .besamung | .embryo => .pflicht

/-- Belegschein: am fünften Jahrestag der Belegung noch aufzubewahren, am Tag danach nicht mehr; in der gemeinsamen Herde nie. -/
theorem zahl_belegschein_tirtzg :
    jahre .belegschein = 5 ∧ monateDazu .belegschein = 0 ∧
    AustrianLawLean.TirTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.TirTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false ∧
    AustrianLawLean.TirTZG.Besamung.belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some false := by
  decide +kernel

/-- Daten zur Besamung und zur Embryoübertragung: dieselbe Grenze ab der Verwendung bzw. Übertragung. -/
theorem zahl_daten_tirtzg :
    jahre .besamung = 5 ∧ jahre .embryo = 5 ∧ monateDazu .besamung = 0 ∧ monateDazu .embryo = 0 ∧
    AustrianLawLean.TirTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.TirTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.TirTZG
