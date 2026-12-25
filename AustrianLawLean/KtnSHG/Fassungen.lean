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
Das RIS führt das Gesetz als „SHG Krnt 2021“, nicht unter dem Kurztitel; Abfragen nach „K-SHG 2021“ liefern nichts. Abgefragt am
25. 12. 2026: beim LVwG Kärnten neun Treffer, beim VwGH und VfGH keine, auch nicht in Entscheidungstexten.

* KLVwG-1495/3/2024 (18. September 2024): § 6 Abs 1 und 2, Hauptwohnsitz und tatsächlicher Aufenthalt zusammen; wie `KtnSHG.Anspruch`.
* KLVwG-367/4/2024 (13. März 2024): § 12 Abs 2 Z 6, Zuschlag ab Gültigkeit des Behindertenpasses, gestützt auf VwGH Ro 2022/10/0027 zum
  niederösterreichischen Recht. Ab wann ein Zuschlag zusteht, ist nicht modelliert (`KtnSHG.Zuschlaege`).
* KLVwG-118/2/2024 (22. Jänner 2024): § 6 Abs 1 und 2 und § 35 Abs 4; wie `KtnSHG.Anspruch`.
* KLVwG-2448/12/2023 (8. Jänner 2024, gekürzte Ausfertigung): Kürzung um 25 vH nach § 11; der Wohnbedarf wurde mangels Nachweises
  nicht berücksichtigt (siehe `KtnSHG.Zuschlaege`).
* KLVwG-1961/8/2022 (7. März 2023): § 6 Abs 1, tatsächlicher Aufenthalt, Abwesenheit über zwei Wochen anzuzeigen; wie
  `KtnSHG.Verfahren.abwesenheitAnzeigepflichtig`.
* KLVwG-1157/4/2022 (8. September 2022, Stammfassung): freiwillige Leistungen über vier Monate sind anzurechnen (§ 8 Abs 4 Z 5, VwGH
  Ra 2018/10/0104; wie `KtnSHG.Einsatz.anzurechnen`); voller Wohnbedarf, weil die Miete darüber lag; § 23 Abs 1 Z 3 (siehe
  `KtnSHG.Ersatz`).
* KLVwG-820/7/2022 (4. Juli 2022) und KLVwG-94/5/2022 (10. März 2022): Für Menschen mit Behinderung geht das Kärntner
  Chancengleichheitsgesetz vor (§ 1 Abs 2 K-ChG); nicht modelliert.
* KLVwG-1037/5/2021 (29. Juli 2021): § 44 Abs 7; wie `KtnSHG.Verfahren.anspruchAm`.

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
theorem ktn_fassung_grenzen :
    fassung ⟨2020, 12, 31⟩ = none ∧ fassung ⟨2021, 1, 1⟩ = some .stamm ∧ fassung ⟨2023, 4, 30⟩ = some .stamm ∧
    fassung ⟨2023, 5, 1⟩ = some .novelle2023 ∧ fassung ⟨2024, 12, 31⟩ = some .novelle2023 ∧
    fassung ⟨2025, 1, 1⟩ = some .novelle2025 := by decide

end AustrianLawLean.KtnSHG.Fassungen
