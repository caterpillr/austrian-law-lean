import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.SlbgTZG.Besamung

/-!
# Aufbewahrung von Belegscheinen und Daten zur Besamung und Embryoübertragung: Salzburg (§ 10 Abs 1, § 12 Abs 3, § 14 Abs 2 Sbg. TZG 2021)

Zeilen der Seite `site/beitraege/aufbewahrung/SlbgTZG.md`. Die Übersichtszeilen sprechen vom geltenden Recht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Belegschein, Daten zur Besamung und Embryoübertragung in Salzburg (Sbg. TZG 2021) | `zahl_belegschein_slbgtzg`, `zahl_daten_slbgtzg`

namespace AustrianLawLean.Aufbewahrung.SlbgTZG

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
theorem zahl_belegschein_slbgtzg :
    jahre .belegschein = 5 ∧ monateDazu .belegschein = 0 ∧
    AustrianLawLean.SlbgTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.SlbgTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false ∧
    AustrianLawLean.SlbgTZG.Besamung.belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some false := by
  decide +kernel

/-- Daten zur Besamung und zur Embryoübertragung: dieselbe Grenze ab der Verwendung bzw. Übertragung. -/
theorem zahl_daten_slbgtzg :
    jahre .besamung = 5 ∧ jahre .embryo = 5 ∧ monateDazu .besamung = 0 ∧ monateDazu .embryo = 0 ∧
    AustrianLawLean.SlbgTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.SlbgTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.SlbgTZG
