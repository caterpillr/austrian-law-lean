import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnJG.Verwertung

/-!
# Fristen der Gemeindejagd in Kärnten für die Übersicht (§§ 33, 35 K-JG)

Zwei Zeilen der Fristen-Seite: Einwendungen gegen die freihändige Verpachtung und Beschwerde gegen die Abrechnung, je zwei Wochen.
Fällt das Ende auf einen freien Tag, führt die Seite die Verschiebung als nicht sicher.

## Geltungsbeginn

§§ 33 und 35 K-JG in der Fassung seit 18. März 2025 (§ 33 `LKT40020191`, § 35 `LKT40020192`). Die Zeile nennt die Dauer dieser Fassung;
den Tag prüfen die Funktionen in `KtnJG.Verwertung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Gemeindejagd (§§ 33, 35 K-JG) | `ktnjg_fristen_zwei_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KtnJG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einwendungen der Eigentümer (§ 33 Abs 5). -/
  | jagdEinwendungen
  /-- Beschwerde gegen die Abrechnung (§ 35 Abs 3). -/
  | jagdAbrechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .jagdEinwendungen | .jagdAbrechnung => .wochen 2

def beginn : Zeile → Beginn
  | .jagdEinwendungen | .jagdAbrechnung => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .jagdEinwendungen | .jagdAbrechnung => .offen

/-- Ab der Kundmachung am Montag, 1. März 2027: Der 15. März ist rechtzeitig, der 16. März nicht. -/
theorem ktnjg_fristen_zwei_wochen :
    dauer .jagdEinwendungen = .wochen 2 ∧ dauer .jagdAbrechnung = .wochen 2 ∧
    AustrianLawLean.KtnJG.Verwertung.einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.KtnJG.Verwertung.einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    AustrianLawLean.KtnJG.Verwertung.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.KtnJG.Verwertung.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnJG
