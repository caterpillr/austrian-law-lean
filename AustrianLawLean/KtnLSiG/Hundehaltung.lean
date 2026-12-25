import AustrianLawLean.Grundlagen.Datum
/-!
# Kärnten: Hunde an öffentlichen Orten (Kärntner Landessicherheitsgesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Kärnten, Gesetzesnummer `10000064`).
§ 8 (`LKT40004491`).

Zitate:
* **§ 8 Abs 1** (Auszug): „An öffentlichen Orten, an denen erfahrungsgemäß mit einer größeren Anzahl von
  Menschen, Tieren oder Verkehrsmitteln gerechnet werden muss“ […] „müssen Hunde entweder mit einem um den
  Fang geschlossenen Maulkorb versehen sein (Maulkorbzwang) oder so an der Leine geführt werden, dass eine
  jederzeitige Beherrschung des Hundes gewährleistet ist (Leinenzwang). Im Übrigen sind Leine oder Maulkorb
  beim Aufenthalt außerhalb eingefriedeter Grundflächen jedenfalls mitzuführen“.
* **§ 8 Abs 2:** „Für bissige Hunde besteht an öffentlichen Orten Maulkorb- und Leinenzwang.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LSicherheitsG Krnt 1977 §8"` bei LVwG und VwGH je 0 Treffer.
Keine Rechtssätze zitiert.

## Befunde

* **Belebte Orte: eines von beiden (`ktn_belebt_leine_oder_maulkorb`):** An Orten mit vielen Menschen,
  Tieren oder Verkehrsmitteln genügt Leine oder Maulkorb; bissige Hunde brauchen beides.

**Annahmen:** Ob ein Ort „belebt“ ist, ist Eingabe. Abseits davon müssen Leine oder Maulkorb nur mitgeführt
werden; das Mitführen ist keine Ausstattung und daher nicht modelliert. Vor dem 31. Dezember 1977 gibt die
Funktion nichts aus.

## Nicht modelliert

* Die Mitführpflicht in § 8 Abs 1 Satz 2, Maulkorbbeschaffenheit (Abs 3), Ausnahmen für Dienst-, Jagd- und
  Rettungshunde (Abs 4), Sandkästen und Spielplätze (Abs 5), Aufträge der Behörde (Abs 6), Hundeverbotszonen
  (§ 9), das Jagdgesetz und die Verordnungen der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Kärntner Landessicherheitsgesetz | `ktn_belebt_leine_oder_maulkorb`

namespace AustrianLawLean.KtnLSiG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der gelesenen Fassung des § 8 (31. Dezember 1977). -/
def inkraft : Datum := ⟨1977, 12, 31⟩

/-- § 8 Abs 1 und 2: Ist der Hund an diesem Ort mit dieser Ausstattung erlaubt? `belebt`: Ort, an dem mit
    vielen Menschen, Tieren oder Verkehrsmitteln gerechnet werden muss. `none` vor der gelesenen Fassung.

@key 10000064/p8/abs1/satz1
@key 10000064/p8/abs2
@nicht-modelliert 10000064/p8/abs1/satz2: Mitführpflicht abseits belebter Orte
@nicht-modelliert 10000064/p8/abs3-6: Maulkorb, Ausnahmen, Spielplätze, Aufträge -/
def erlaubt (d : Datum) (bissig belebt maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none
  else some (if bissig then maulkorb && leine else (!belebt || maulkorb || leine))

/-- Befund: An belebten Orten genügt eines von beiden, bissige Hunde brauchen beides. -/
theorem ktn_belebt_leine_oder_maulkorb :
    erlaubt ⟨2026, 12, 25⟩ false true false true = some true ∧
    erlaubt ⟨2026, 12, 25⟩ false true true false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ false true false false = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true true false true = some false ∧
    erlaubt ⟨1977, 12, 30⟩ false true true true = none := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    erlaubt ⟨1977, 12, 31⟩ false true true false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ true true true false = some false ∧ erlaubt ⟨2026, 12, 25⟩ true true true true = some true ∧
    erlaubt ⟨2026, 12, 25⟩ false false false false = some true := by decide

end AustrianLawLean.KtnLSiG.Hundehaltung
