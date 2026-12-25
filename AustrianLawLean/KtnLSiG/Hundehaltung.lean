import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Kärnten: Hunde an öffentlichen Orten (Kärntner Landessicherheitsgesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Kärnten, Gesetzesnummer `10000064`).
§ 8 (`LKT40004491`), § 11 (`LKT40004494`).

Zitate:
* **§ 8 Abs 1** (Auszug): „An öffentlichen Orten, an denen erfahrungsgemäß mit einer größeren Anzahl von
  Menschen, Tieren oder Verkehrsmitteln gerechnet werden muss“ […] „müssen Hunde entweder mit einem um den
  Fang geschlossenen Maulkorb versehen sein (Maulkorbzwang) oder so an der Leine geführt werden, dass eine
  jederzeitige Beherrschung des Hundes gewährleistet ist (Leinenzwang). Im Übrigen sind Leine oder Maulkorb
  beim Aufenthalt außerhalb eingefriedeter Grundflächen jedenfalls mitzuführen“.
* **§ 8 Abs 1 Satz 2** (Fortsetzung): „und im Falle eines unerwarteten Auftretens von Menschen, Tieren oder
  Verkehrsmitteln, aber auch in Situationen, in denen durch den Hund Gefahren verursacht oder vergrößert
  werden können, sofort zu verwenden.“
* **§ 8 Abs 2:** „Für bissige Hunde besteht an öffentlichen Orten Maulkorb- und Leinenzwang.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LSicherheitsG Krnt 1977 §8"` bei LVwG und VwGH je 0 Treffer.
Keine Rechtssätze zitiert.

## Befunde

* **Belebte Orte: eines von beiden, sonst mitführen (`ktn_leine_maulkorb_pflicht`):** An Orten mit vielen
  Menschen, Tieren oder Verkehrsmitteln genügt Leine oder Maulkorb, anderswo muss eines davon dabei sein und
  bei einer unerwarteten Begegnung sofort verwendet werden; bissige Hunde brauchen beides.

**Annahmen:** Ob ein Ort „belebt“ ist und ob eine unerwartete Begegnung oder Gefahrenlage vorliegt, ist
Eingabe. Vor dem 31. Dezember 1977 gibt die Funktion nichts aus.

## Nicht modelliert

* Maulkorbbeschaffenheit (Abs 3), Ausnahmen für Dienst-, Jagd- und Rettungshunde (Abs 4), Sandkästen und
  Spielplätze (Abs 5), Aufträge der Behörde (Abs 6), Warnhinweis am Eingang eingefriedeter Flächen (§ 11),
  Hundeverbotszonen (§ 9), das Jagdgesetz und die Verordnungen der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Kärntner Landessicherheitsgesetz | `ktn_leine_maulkorb_pflicht`

namespace AustrianLawLean.KtnLSiG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der gelesenen Fassung des § 8 (31. Dezember 1977). -/
def inkraft : Datum := ⟨1977, 12, 31⟩

/-- § 8 Abs 1 und 2: Ist die Leinen- und Maulkorbpflicht an diesem Ort mit dieser Ausstattung erfüllt? `belebt`:
    Ort, an dem mit vielen Menschen, Tieren oder Verkehrsmitteln gerechnet werden muss; `unerwartet`: Menschen,
    Tiere oder Verkehrsmittel treten unerwartet auf oder der Hund kann Gefahren verursachen; `dabei`: Leine oder
    Maulkorb werden mitgeführt. Sonst geprüft wird nichts (nicht Spielplätze, nicht Warnschild). `none` vor der
    gelesenen Fassung.

@key 10000064/p8/abs1/satz1
@key 10000064/p8/abs1/satz2
@key 10000064/p8/abs2
@nicht-modelliert 10000064/p8/abs3-6: Maulkorb, Ausnahmen, Spielplätze, Aufträge -/
def leineMaulkorbPflichtErfuellt (d : Datum) (bissig belebt unerwartet dabei maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none
  else some (if bissig then maulkorb && leine
    else if belebt || unerwartet then maulkorb || leine
    else dabei || maulkorb || leine)

/-- Die gelesenen Gesetze kennen keine Rassenliste. -/
def rassenliste : Geregelt (List String) := .schweigt "keine Rassenliste in § 8 und den gelesenen Gesetzen"

/-- Sachkunde: in den gelesenen Gesetzen nicht geregelt. -/
def sachkunde : Geregelt Nat := .schweigt "keine Sachkunde für das Halten in den gelesenen Gesetzen"

/-- Haftpflicht: in den gelesenen Gesetzen nicht geregelt. -/
def haftpflicht : Geregelt Nat := .schweigt "keine Haftpflichtversicherung in den gelesenen Gesetzen"

/-- Höchstzahl: in den gelesenen Gesetzen keine. -/
def hoechstzahl : Geregelt Nat := .schweigt "keine Höchstzahl in den gelesenen Gesetzen"

/-- Mindestalter: in den gelesenen Gesetzen keines. -/
def mindestalter : Geregelt Nat := .schweigt "kein Mindestalter in den gelesenen Gesetzen"

/-- Befund: An belebten Orten genügt eines von beiden, anderswo muss eines dabei sein; bei unerwarteter
    Begegnung muss es angelegt sein; bissige Hunde brauchen beides. -/
theorem ktn_leine_maulkorb_pflicht :
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false true false false false true = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false true false true false false = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false false false true false false = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false false false false false false = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false false false false false true = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false false true true false false = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ false false true true true false = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ true true false true false true = some false ∧
    leineMaulkorbPflichtErfuellt ⟨1977, 12, 30⟩ false true false true true true = none := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    leineMaulkorbPflichtErfuellt ⟨1977, 12, 31⟩ false true false false true false = some true ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ true true false true true false = some false ∧
    leineMaulkorbPflichtErfuellt ⟨2026, 12, 25⟩ true true false true true true = some true := by decide

end AustrianLawLean.KtnLSiG.Hundehaltung
