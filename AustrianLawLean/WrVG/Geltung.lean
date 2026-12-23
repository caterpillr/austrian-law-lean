import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Veranstaltungsgesetz 2020: zeitlicher Geltungsbereich

Fassung: RIS, Landesrecht Wien, CC BY 4.0, gelesen am 23. Dezember 2026. § 46 (`LWI40014339`); Novelle LGBl. Nr. 33/2025
(`LGBLA_WI_20250630_33`, kundgemacht am 30. Juni 2025).

* **§ 46 Abs 1 Wr. VG:** „Dieses Gesetz tritt am dritten Monatsersten nach dem Tag der Kundmachung in Kraft.“ Das war der 1. Dezember 2020.
* **Art. II LGBl. Nr. 33/2025:** „Art. I Z 1, 15, 28, 31, 33, 35, 36, 37, 38, 46 und 51 treten ein Jahr nach dem Tag der Kundmachung in
  Kraft. Art. I Z 12 und 18 treten drei Monate nach dem Tag der Kundmachung in Kraft. Die übrigen Ziffern des Art. I treten am Tag
  nach Kundmachung in Kraft.“ Geändert wurden damit unter anderem die §§ 4, 5, 15, 23 Abs 8, 24 und 36 Abs 3 (ab 1. Juli 2025) und
  §§ 16 Abs 3 Z 8, 32 und 43 Abs 1 Z 6 (ein Jahr später).

`regime` ist die einzige Stelle, die nach dem Datum entscheidet: vor dem 1. Dezember 2020 gibt es keine Antwort; die durch die Novelle
2025 geänderten Regeln antworten erst ab dem 1. Juli 2025. Die Fassungen dazwischen und das frühere Recht (Wiener
Veranstaltungsgesetz 1971) werden nicht gerechnet. Die ab 2026 geänderten Stellen (§§ 16 Abs 3 Z 8, 32, 43 Abs 1 Z 6) ändern an den
gerechneten Schwellen und Strafrahmen nichts: § 16 Abs 3 Z 8 hieß vorher ‚Abfallkonzept‘ statt ‚Umwelt- und Abfallkonzept‘.

## Nicht modelliert

Übergangsbestimmungen (§ 47, etwa die anhängigen Verfahren nach Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 Wr. VG, Art. II LGBl. Nr. 33/2025 | `regime`, `wrvg_regime_grenzen`

namespace AustrianLawLean.WrVG.Geltung

open Grundlagen Datum

/-- Welche Regeln am Stichtag gelten. -/
structure Regime where
  /-- Die durch LGBl. Nr. 33/2025 (ab 1. Juli 2025) geänderten Bestimmungen gelten in der heutigen Fassung. -/
  novelle2025 : Bool
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1, Art. II LGBl. Nr. 33/2025:** Das Regime am Tag `am`; vor dem 1. Dezember 2020 keines. -/
def regime (am : Datum) : Option Regime :=
  if am.toTag < toTag ⟨2020, 12, 1⟩ then none else some ⟨decide (toTag ⟨2025, 7, 1⟩ ≤ am.toTag)⟩

/-- Ist das Wr. VG am Tag `am` überhaupt schon in Kraft? -/
def seit2020 (am : Datum) : Bool := (regime am).isSome

/-- Gelten am Tag `am` die Bestimmungen in der Fassung der Novelle 2025? -/
def seit2025 (am : Datum) : Bool := (regime am).any (·.novelle2025)

set_option maxRecDepth 100000 in
/-- Grenzen beidseitig: 30. 11. 2020 kein Regime, 1. 12. 2020 das alte; 30. 6. 2025 das alte, 1. 7. 2025 das neue. -/
theorem wrvg_regime_grenzen :
    regime ⟨2020, 11, 30⟩ = none ∧ regime ⟨2020, 12, 1⟩ = some ⟨false⟩ ∧ regime ⟨2025, 6, 30⟩ = some ⟨false⟩ ∧
    regime ⟨2025, 7, 1⟩ = some ⟨true⟩ := by decide

end AustrianLawLean.WrVG.Geltung
