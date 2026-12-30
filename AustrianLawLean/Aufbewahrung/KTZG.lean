import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.KTZG.Zucht

/-!
# Aufbewahrung der Belegscheine für die Übersicht (§ 7 Abs 1 K-TZG 2020)

## Geltungsbeginn

§ 7 K-TZG 2020 gilt seit dem 29. Juli 2020. Für frühere Belegungen antwortet `KTZG.Zucht.belegAufbewahren` mit `offen`; die
Übersichtszeile spricht vom geltenden Recht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Belegschein und Aufzeichnungen zur Belegung in Kärnten (§ 7 Abs 1 K-TZG 2020) | `zahl_belegschein`

namespace AustrianLawLean.Aufbewahrung.KTZG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | belegschein
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren. -/
def jahre : Zeile → Nat
  | .belegschein => 5

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .belegschein => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .belegschein => .pflicht

/-- Die fünf Jahre am Modell: am fünften Jahrestag der Belegung ist noch aufzubewahren, am Tag danach verlangt § 7 Abs 1 nichts mehr. -/
theorem zahl_belegschein :
    jahre .belegschein = 5 ∧ monateDazu .belegschein = 0 ∧
    AustrianLawLean.KTZG.Zucht.belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 10⟩ = .ja ∧
    AustrianLawLean.KTZG.Zucht.belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein ∧
    AustrianLawLean.KTZG.Zucht.belegAufbewahren ⟨2018, 3, 10⟩ false ⟨2020, 3, 10⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.KTZG
