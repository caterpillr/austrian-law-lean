import AustrianLawLean.Grundlagen.Datum
/-!
# K-SHG 2021: die drei Fassungsstände der modellierten Bestimmungen

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 – K-SHG 2021 (Gesetzesnummer 20000380),
§ 44 (`LKT40015183`), Anlage 1 (`LKT40020465`, Übergangsbestimmungen der Novellen).

Zitate (wörtlich):
* **§ 44 Abs 1:** „Dieses Gesetz tritt am 1. Jänner 2021 in Kraft.“

## Geltungsbeginn
Das Gesetz gilt seit 1. Jänner 2021. Die Novelle LGBl. Nr. 29/2023 tritt nach ihrem Art. IV Abs. 1 an dem der Kundmachung folgenden
Monatsersten in Kraft; das RIS führt die geänderten Paragraphen ab 1. Mai 2023. Die Novelle LGBl. Nr. 82/2024 tritt nach ihrem Art. V
in Teilen am 1. Jänner 2025 und am 1. April 2025 in Kraft; die hier modellierten Paragraphen führt das RIS ab 1. Jänner 2025. Die
Fassungen davor wurden im RIS mit Stichtag 1. Juni 2021 und 1. Juni 2024 abgerufen. Spätere Änderungen (LGBl. Nr. 47/2025 und 71/2025; das RIS führt §§ 30, 40, 42 und Anlage 1 neu) betreffen
keine der in diesem Verzeichnis modellierten Bestimmungen.

## Rechtsprechung
Abgefragt (25. 12. 2026, RIS): `judikatur "K-SHG 2021"` bei `Vwgh`, `Lvwg` und `Vfgh`, in Rechtssätzen und Entscheidungstexten, je 0 Treffer.

## Nicht modelliert
* Die Fortgeltung des Kärntner Mindestsicherungsgesetzes für Fälle vor 2021 (§ 44 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/
namespace AustrianLawLean.KtnSHG.Fassungen
open AustrianLawLean.Grundlagen

/-- Die Fassungsstände der modellierten Bestimmungen. -/
inductive Fassung where
  /-- Stammfassung, LGBl. Nr. 107/2020, ab 1. Jänner 2021. -/
  | stamm
  /-- Nach LGBl. Nr. 29/2023, ab 1. Mai 2023. -/
  | novelle2023
  /-- Nach LGBl. Nr. 82/2024, ab 1. Jänner 2025. -/
  | novelle2025
  deriving DecidableEq, Repr

/-- § 44 Abs 1 und die Kundmachungen der Novellen: welcher Stand am Stichtag gilt; `none` vor dem 1. Jänner 2021 (nicht modelliert). -/
def fassung (stichtag : Datum) : Option Fassung :=
  if Datum.lt stichtag ⟨2021, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2023, 5, 1⟩ then some .stamm
  else if Datum.lt stichtag ⟨2025, 1, 1⟩ then some .novelle2023
  else some .novelle2025

/-- Die Grenzen auf beiden Seiten. -/
theorem fassung_grenzen :
    fassung ⟨2020, 12, 31⟩ = none ∧ fassung ⟨2021, 1, 1⟩ = some .stamm ∧ fassung ⟨2023, 4, 30⟩ = some .stamm ∧
    fassung ⟨2023, 5, 1⟩ = some .novelle2023 ∧ fassung ⟨2024, 12, 31⟩ = some .novelle2023 ∧
    fassung ⟨2025, 1, 1⟩ = some .novelle2025 := by decide

end AustrianLawLean.KtnSHG.Fassungen
