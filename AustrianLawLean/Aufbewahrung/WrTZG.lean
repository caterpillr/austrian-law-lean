import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.WrTZG.Besamung

/-!
# Aufbewahrung von Belegscheinen und Daten zur Besamung und Embryoübertragung: Wien (§ 7 Abs 1, § 9 Abs 3, § 11 Abs 2 Wr. TZG 2021)

Zeilen der Seite `site/beitraege/aufbewahrung/WrTZG.md`. Die Übersichtszeilen sprechen vom geltenden Recht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Belegschein, Daten zur Besamung und Embryoübertragung in Wien (Wr. TZG 2021) | `zahl_belegschein_wrtzg`, `zahl_daten_wrtzg`

namespace AustrianLawLean.Aufbewahrung.WrTZG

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
theorem zahl_belegschein_wrtzg :
    jahre .belegschein = 5 ∧ monateDazu .belegschein = 0 ∧
    AustrianLawLean.WrTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.WrTZG.Besamung.belegAufzubewahren false ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false ∧
    AustrianLawLean.WrTZG.Besamung.belegAufzubewahren true ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some false := by
  decide +kernel

/-- Daten zur Besamung und zur Embryoübertragung: dieselbe Grenze ab der Verwendung bzw. Übertragung. -/
theorem zahl_daten_wrtzg :
    jahre .besamung = 5 ∧ jahre .embryo = 5 ∧ monateDazu .besamung = 0 ∧ monateDazu .embryo = 0 ∧
    AustrianLawLean.WrTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧
    AustrianLawLean.WrTZG.Besamung.aufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.WrTZG
