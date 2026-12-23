import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Grundverkehrsgesetz 1996: zeitlicher Geltungsbereich der gerechneten Regeln

Fassung: RIS, Landesrecht Tirol, CC BY 4.0, gelesen am 23. Dezember 2026. Die Novellen im Wortlaut ihrer Inkrafttretensbestimmungen:

* **LGBl. Nr. 33/2024** (`LGBLA_TI_20240701_33`), Art. II: „Dieses Gesetz tritt mit dem Ablauf des Tages der Kundmachung in Kraft.“
  Kundgemacht am 1. Juli 2024, also ab 2. Juli 2024 (unter anderem §§ 5, 14a, 23, 36 und 40 Abs 4).
* **LGBl. Nr. 6/2025** (`LGBLA_TI_20250207_6`), Art. III: „(1) Dieses Gesetz tritt mit 1. März 2025 in Kraft, soweit im Folgenden
  nichts anderes bestimmt ist.“ (§ 36 Abs 1: Höchststrafe 80 000 statt 40 000 Euro) und „(3) Art. I Z 15 und Art. II Z 1 bis 6 treten
  mit 1. Jänner 2026 in Kraft.“ (§ 14 Abs 2a: befreite Gemeinden sind keine Vorbehaltsgemeinden).
* **LGBl. Nr. 72/2025** (`LGBLA_TI_20251013_72`), Art. VI Abs 1: „Dieses Gesetz tritt mit dem Ablauf des Tages der Kundmachung in
  Kraft“, kundgemacht am 13. Oktober 2025: § 11 Abs 2 lit b (gemeinnützige Bauvereinigungen, 20 Jahre) ab 14. Oktober 2025.

Übergangsregeln zu diesen Änderungen gibt es nur § 40 Abs 4 („Auf Rechtsgeschäfte, die vor dem Inkrafttreten einer Verordnung nach
§ 14 Abs. 1 für die betreffende Gemeinde geschlossen wurden, ist § 14a nicht anzuwenden.“, in `TGVG.Pflichten` über die Eingabe
`vorbehalt`); ob die lit b des § 11 Abs 2 eine vor dem 14. Oktober 2025 laufende Frist verlängert, sagt keine der Novellen (offen).

`regime` ist die einzige Stelle, die nach dem Datum entscheidet; vor dem 2. Juli 2024 gibt es keine Antwort (frühere Fassungen werden
nicht gerechnet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Inkrafttreten der Novellen LGBl. Nr. 33/2024, 6/2025 und 72/2025 zum TGVG | `regime`, `tgvg_regime_grenzen`

namespace AustrianLawLean.TGVG.Geltung

open Grundlagen Datum

/-- Was am Stichtag gilt. -/
structure Regime where
  /-- § 36 Abs 1: Höchstbetrag der Geldstrafe in Euro. -/
  strafeHoechstEuro : Nat
  /-- § 11 Abs 2 lit b: gemeinnützige Bauvereinigungen (20 Jahre). -/
  bauvereinigungLitB : Bool
  /-- § 14 Abs 2a: befreite Gemeinden sind keine Vorbehaltsgemeinden. -/
  abs2a : Bool
  deriving DecidableEq, Repr

/-- Das Regime am Tag `am`; vor dem 2. Juli 2024 keines. -/
def regime (am : Datum) : Option Regime :=
  if am.toTag < toTag ⟨2024, 7, 2⟩ then none
  else some
    { strafeHoechstEuro := if am.toTag < toTag ⟨2025, 3, 1⟩ then 40000 else 80000
      bauvereinigungLitB := decide (toTag ⟨2025, 10, 14⟩ ≤ am.toTag)
      abs2a := decide (toTag ⟨2026, 1, 1⟩ ≤ am.toTag) }

/-- Gibt es am Tag `am` eine Antwort? -/
def seit2024 (am : Datum) : Bool := (regime am).isSome

set_option maxRecDepth 100000 in
/-- Grenzen beidseitig. -/
theorem tgvg_regime_grenzen :
    regime ⟨2024, 7, 1⟩ = none ∧ regime ⟨2024, 7, 2⟩ = some ⟨40000, false, false⟩ ∧
    regime ⟨2025, 2, 28⟩ = some ⟨40000, false, false⟩ ∧ regime ⟨2025, 3, 1⟩ = some ⟨80000, false, false⟩ ∧
    regime ⟨2025, 10, 13⟩ = some ⟨80000, false, false⟩ ∧ regime ⟨2025, 10, 14⟩ = some ⟨80000, true, false⟩ ∧
    regime ⟨2025, 12, 31⟩ = some ⟨80000, true, false⟩ ∧ regime ⟨2026, 1, 1⟩ = some ⟨80000, true, true⟩ := by decide

end AustrianLawLean.TGVG.Geltung
