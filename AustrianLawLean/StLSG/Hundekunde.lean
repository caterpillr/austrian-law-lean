import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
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
  vierstündige Ausbildung (`stmk_hundekunde_vier_stunden`); vor dem 1. Jänner 2013 sagt das Modell nichts.

## Nicht modelliert

* Ausbildungsberechtigung, Inhalte, Kosten und Ausnahmen der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Stmk. Hundekundenachweis-Verordnung | `stmk_hundekunde_vier_stunden`

namespace AustrianLawLean.StLSG.Hundekunde

open AustrianLawLean.Grundlagen

/-- § 1 gilt seit 1. Jänner 2013 (RIS, `LST40003238`). -/
def inkraft : Datum := ⟨2013, 1, 1⟩

/-- § 1: Die Ausbildung dauert vier Stunden.

@key 20000216/p1 -/
def ausbildungStunden : Nat := 4

/-- § 1: Genügt an diesem Tag eine Ausbildung dieser Dauer? `none` vor dem 1. Jänner 2013. -/
def genuegt (d : Datum) (stunden : Nat) : Option Bool :=
  if Datum.lt d inkraft then none else some (ausbildungStunden ≤ stunden)

/-- Die gelesenen Gesetze kennen keine Rassenliste. -/
def rassenliste : Geregelt (List String) := .schweigt "keine Rassenliste im Sicherheitsgesetz und der Verordnung"

/-- Höchstzahl: in den gelesenen Gesetzen keine. -/
def hoechstzahl : Geregelt Nat := .schweigt "keine Höchstzahl in den gelesenen Bestimmungen"

/-- Mindestalter: in den gelesenen Gesetzen keines. -/
def mindestalter : Geregelt Nat := .schweigt "kein Mindestalter in den gelesenen Bestimmungen" 

/-- Befund: Vier Stunden genügen, drei nicht. -/
theorem stmk_hundekunde_vier_stunden :
    genuegt ⟨2026, 12, 25⟩ 4 = some true ∧ genuegt ⟨2026, 12, 25⟩ 3 = some false ∧
    genuegt ⟨2013, 1, 1⟩ 4 = some true ∧ genuegt ⟨2012, 12, 31⟩ 4 = none := by decide

end AustrianLawLean.StLSG.Hundekunde
