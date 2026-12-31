import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.Anfall
import AustrianLawLean.BSVG.Entziehung

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 51, 66)

Zeilen der Fristen-Seite zum Anfall und zum Verfall der Leistungen aus der Bauern-Sozialversicherung. Dauer und Beginn stammen
aus `BSVG.Anfall` und `BSVG.Entziehung`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag und Verfall bei Leistungen der Bauernversicherung (§§ 51, 66 BSVG) | `bsvg3_antrag_frist`, `bsvg3_verfall_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Hinterbliebenenpension (§ 51 Abs 2 Z 1). -/
  | bsvgHinterbliebeneAntrag
  /-- Antrag auf Alters- oder Erwerbsunfähigkeitspension (§ 51 Abs 2 Z 2). -/
  | bsvgPensionAntrag
  /-- Antrag auf Leistungen der Unfallversicherung (§ 51 Abs 4). -/
  | bsvgUnfallAntrag
  /-- Leistungen der Krankenversicherung geltend machen (§ 66 Abs 1). -/
  | bsvgKvLeistung
  /-- Kostenerstattung oder -zuschuss verlangen (§ 66 Abs 2). -/
  | bsvgKostenersatz
  /-- Fällige Pensionsrate (§ 66 Abs 3). -/
  | bsvgPensionsrate
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgHinterbliebeneAntrag => .monate 6
  | .bsvgPensionAntrag => .monate 1
  | .bsvgUnfallAntrag => .jahre 2
  | .bsvgKvLeistung => .jahre 2
  | .bsvgKostenersatz => .monate 42
  | .bsvgPensionsrate => .jahre 1

def beginn : Zeile → Beginn
  | .bsvgHinterbliebeneAntrag => .todVersicherten
  | .bsvgPensionAntrag => .erfuellungPensionsvoraussetzungen
  | .bsvgUnfallAntrag => .eintrittEreignis
  | .bsvgKvLeistung => .voraussetzungErfuellt
  | .bsvgKostenersatz => .leistungOderAufwand
  | .bsvgPensionsrate => .faelligkeit

def frei : Zeile → Frei
  | .bsvgHinterbliebeneAntrag => .offen
  | .bsvgPensionAntrag => .offen
  | .bsvgUnfallAntrag => .offen
  | .bsvgKvLeistung => .offen
  | .bsvgKostenersatz => .offen
  | .bsvgPensionsrate => .offen

open AustrianLawLean.BSVG.Anfall in
/-- Sechs Monate für die Hinterbliebenenpension, ein Monat für die Pension, zwei Jahre für die Unfallversicherung. -/
theorem bsvg3_antrag_frist :
    anfallHinterbliebene ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ none none false 0 = some ⟨2026, 3, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ none none false 0 = some ⟨2026, 9, 16⟩ ∧
    anfallPension ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    anfallPension ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 5, 1⟩ ∧
    unfallAnfall ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ ⟨2026, 2, 28⟩ none .nein = some ⟨2024, 3, 1⟩ ∧
    unfallAnfall ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ ⟨2026, 3, 3⟩ none .nein = some ⟨2026, 3, 3⟩ := by decide +kernel

open AustrianLawLean.BSVG.Entziehung in
/-- Verfall: zwei Jahre, 42 Monate, ein Jahr. -/
theorem bsvg3_verfall_frist :
    kvRechtzeitig ⟨2026, 3, 2⟩ none ⟨2028, 3, 2⟩ = .ja ∧ kvRechtzeitig ⟨2026, 3, 2⟩ none ⟨2028, 3, 3⟩ = .nein ∧
    erstattungRechtzeitig ⟨2026, 3, 2⟩ none ⟨2029, 9, 4⟩ = .nein ∧
    rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = .ja ∧ rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG3
