import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Studienförderungsgesetz 1992: Meldepflicht der Bezieher (§ 48 Abs 4 StudFG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. StudFG § 48 (`NOR40244308`). Gesetzesnummer `10009824`.

Zitate:
* **§ 48 Abs 4 StudFG** (`NOR40244308`): „Bezieher von Studienbeihilfe haben der Studienbeihilfenbehörde binnen zwei Wochen
  nach Kenntnis jeden Sachverhalt zu melden, der ein Ruhen, eine Verminderung oder ein Erlöschen ihres Anspruches auf
  Studienbeihilfe zur Folge hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "StudFG 1992 §48" --gericht Vwgh` (3 Rechtssätze). Keiner wurde für diese
Frist ausgewertet.

## Befunde

* **Befund:** Die zwei Wochen laufen ab Kenntnis (`studfg_meldung_beispiele`).

## Nicht modelliert

* Ob ein Sachverhalt ein Ruhen, eine Verminderung oder ein Erlöschen zur Folge hat (§§ 49, 50).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p48/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p48/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p48/abs3: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 Abs 4 StudFG | `studfg_meldung_beispiele`

namespace AustrianLawLean.StudFG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 48 Abs 4: Frist der Meldung; `none`, wenn der Sachverhalt weder Ruhen noch Verminderung noch Erlöschen zur Folge hat.
    @key p48/abs4 -/
def meldeFrist (ruhen verminderung erloeschen : Bool) : Option Meldefrist :=
  if ruhen || verminderung || erloeschen then some (.wochen 2) else none

theorem studfg_meldung_beispiele :
    meldeFrist true false false = some (.wochen 2) ∧ meldeFrist false true false = some (.wochen 2) ∧
    meldeFrist false false true = some (.wochen 2) ∧ meldeFrist false false false = none := by decide

end AustrianLawLean.StudFG.Meldung
