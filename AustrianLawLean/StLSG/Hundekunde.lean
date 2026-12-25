/-!
# Steiermark: Dauer des Hundekundenachweises (Stmk. Hundekundenachweis-Verordnung)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Steiermark, Gesetzesnummer `20000216`).
§ 1 (`LST40003238`).

Zitate:
* **§ 1:** „Die erforderliche Sachkunde für die Haltung eines Hundes ist als gegeben anzunehmen, wenn die
  Absolvierung einer 4-stündigen Ausbildung über die in § 3 festgelegten Inhalte nachgewiesen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Zahl steht im Wortlaut.

## Befunde

* Wer in den letzten fünf Jahren keinen Hund gehalten hat (`StLSG.Tierhaltung.nachweisPflicht`), braucht eine
  vierstündige Ausbildung (`stmk_hundekunde_vier_stunden`).

## Nicht modelliert

* Ausbildungsberechtigung, Inhalte, Kosten und Ausnahmen der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Stmk. Hundekundenachweis-Verordnung | `stmk_hundekunde_vier_stunden`

namespace AustrianLawLean.StLSG.Hundekunde

/-- § 1: Die Ausbildung dauert vier Stunden.

@key 20000216/p1 -/
def ausbildungStunden : Nat := 4

/-- § 1: Genügt eine Ausbildung dieser Dauer? -/
def genuegt (stunden : Nat) : Bool := ausbildungStunden ≤ stunden

/-- Befund: Vier Stunden genügen, drei nicht. -/
theorem stmk_hundekunde_vier_stunden : genuegt 4 = true ∧ genuegt 3 = false := by decide

end AustrianLawLean.StLSG.Hundekunde
