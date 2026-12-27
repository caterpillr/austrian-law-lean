import AustrianLawLean.SchUG.Zeugnisse

/-!
# Matura: Abstimmung, Kompensationsprüfung, Gesamtergebnis (§§ 35, 37, 38, 39 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 35 (`NOR40281994`), § 37 (`NOR40275518`), § 38 (`NOR40281997`), § 39 (`NOR40264630`).

Ab 1. September 2027 gelten § 37 (`NOR40281996`) und § 38 (`NOR40282007`) neu, beide hier ohne Änderung im Ergebnis.

Wer antreten darf und wie oft, rechnet `SchUG.AbschliessendePruefung`.

* **Negative Klausur:** Mit einer mündlichen Kompensationsprüfung im selben Termin ist noch höchstens „Befriedigend“ möglich.
* **Ausgezeichneter Erfolg:** mindestens die Hälfte „Sehr gut“, der Rest „Gut“. Jedes „Befriedigend“ braucht ein „Sehr gut“ mehr als die Hälfte.
* **Nicht bestanden:** sobald ein Prüfungsgebiet negativ oder nicht beurteilt ist. Zu wiederholen ist nur dieses Gebiet.
* **Zuhören:** Die mündliche Prüfung und die Präsentation der abschließenden Arbeit sind öffentlich, die Beratung über die Noten nicht.

## Rechtsprechung

@@RSPR@@

## Zweifel

* **Kompensationsprüfung negativ (§ 38 Abs 5):** Das Gesetz nennt nur die drei möglichen Noten und keine Rechenregel. Näheres steht in Verordnungen. Das Modell gibt deshalb alle drei Noten als möglich zurück.
* **Klausur und Kompensationsprüfung (§ 37 Abs 5):** Öffentlich sind nach dem Text die mündliche Prüfung und die Präsentation. Ob das auch für die mündliche Kompensationsprüfung gilt, die zur Klausurprüfung gehört, ist `offen`.

## Nicht modelliert

@@NM@@

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 35, 37, 38, 39 SchUG: Matura: Abstimmung der Kommission, Kompensationsprüfung, Gesamtergebnis | `kompensation_hoechstens_befriedigend`, `gesamtergebnis_beispiele`, `vorsitz_entscheidet_bei_gleichstand`

namespace AustrianLawLean.SchUG.Pruefungsbeurteilung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open AustrianLawLean.SchUG.Aufsteigen (Note)
open AustrianLawLean.SchUG.Zeugnisse (Fachnote ausgezeichnet guterErfolg)

/-! ### Abstimmung (§ 35 Abs 3) -/

/-- § 35 Abs 3: Ist der Antrag angenommen? Alle Mitglieder müssen da sein, nötig ist mehr als die Hälfte der Stimmen. Bei Gleichstand entscheidet der Vorsitz. `vorsitz`, `andere`: `true` heißt dafür. Bei mündlichen Prüfungen haben Prüfer und Beisitzer zusammen eine Stimme, sie stehen dann einmal in der Liste.
    * @key 10009600/p35/abs3/satz1
    * @key 10009600/p35/abs3/satz2
    * @key 10009600/p35/abs3/satz3
    * @key 10009600/p35/abs3/satz4 -/
def angenommen (alleAnwesend vorsitz : Bool) (andere : List Bool) : Bool :=
  let stimmen := vorsitz :: andere
  let dafuer := stimmen.count true
  alleAnwesend && (decide (stimmen.length < 2 * dafuer) || (decide (stimmen.length = 2 * dafuer) && vorsitz))

/-! ### Öffentlichkeit (§ 37 Abs 5, § 38 Abs 6) -/

/-- Ein Teil der abschließenden Prüfung. -/
inductive Teil where
  | muendlich
  | praesentationDerArbeit
  | klausur
  | kompensation
  | beratungUeberNoten
  deriving DecidableEq, Repr

/-- § 37 Abs 5 Satz 1 und § 38 Abs 6 Satz 1: Dürfen andere zuhören?
    * @key 10009600/p37/abs5/satz1
    * @key 10009600/p38/abs6/satz1 -/
def oeffentlich : Teil → Wertung
  | .muendlich | .praesentationDerArbeit => .ja
  | .beratungUeberNoten => .nein
  | .klausur | .kompensation => .offen

/-! ### Noten (§ 38) -/

/-- § 38 Abs 3 und 5: Welche Noten sind in einem Prüfungsgebiet der Klausurprüfung möglich? Eine positive Klausurarbeit zählt, wie sie ist. Nach einer negativen gibt es mit Kompensationsprüfung im selben Termin „Befriedigend“, „Genügend“ oder „Nicht genügend“.
    * @key 10009600/p38/abs3/satz1
    * @key 10009600/p38/abs3/satz2
    * @key 10009600/p38/abs5/satz2 -/
def moeglicheNoten (klausur : Note) (kompensationspruefung : Bool) : List Note :=
  if klausur = .nichtGenuegend ∧ kompensationspruefung = true then [.befriedigend, .genuegend, .nichtGenuegend] else [klausur]

/-- Ein Prüfungsgebiet mit seiner Beurteilung. -/
structure Gebiet where
  /-- `none`: nicht beurteilt. -/
  note : Option Note
  /-- § 41 Abs 1: Zusatzprüfung, etwa aus Latein. Sie zählt nicht für das Gesamtergebnis. -/
  zusatz : Bool
  deriving DecidableEq, Repr

/-- § 38 Abs 6: das Gesamtergebnis. -/
inductive Ergebnis where
  | ausgezeichnet
  | guterErfolg
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-- § 38 Abs 6 und § 41 Abs 1 Satz 4: Das Gesamtergebnis der abschließenden Prüfung. Alle Prüfungsgebiete der Vorprüfung und der Hauptprüfung zählen, Zusatzprüfungen nicht. Für den Erfolg gilt dieselbe Rechnung wie im Jahreszeugnis.
    * @key 10009600/p38/abs6/satz2
    * @key 10009600/p38/abs6/satz3
    * @key 10009600/p38/abs6/z1
    * @key 10009600/p38/abs6/z2
    * @key 10009600/p38/abs6/z3
    * @key 10009600/p38/abs6/z4 -/
def gesamtergebnis (gebiete : List Gebiet) : Ergebnis :=
  let z : List Fachnote := (gebiete.filter fun g => !g.zusatz).map fun g => ⟨g.note, none, false⟩
  if z.any fun f => f.note == none || f.note == some .nichtGenuegend then .nichtBestanden
  else if ausgezeichnet true z then .ausgezeichnet
  else if guterErfolg true z then .guterErfolg
  else .bestanden

/-- § 40 Abs 1: Welche Prüfungsgebiete sind zu wiederholen? Nur die negativen und die nicht beurteilten.
    * @key 10009600/p40/abs1 -/
def zuWiederholen (gebiete : List (String × Gebiet)) : List String :=
  (gebiete.filter fun g => !g.2.zusatz && (g.2.note == none || g.2.note == some .nichtGenuegend)).map (·.1)

/-! ### Sätze -/

/-- **Bei Gleichstand entscheidet der Vorsitz.** Stimmen zwei von vier dafür, kommt es darauf an, ob der Vorsitz dabei ist. Fehlt ein Mitglied, gibt es keinen Beschluss. -/
theorem vorsitz_entscheidet_bei_gleichstand :
    angenommen true true [true, false, false] = true ∧ angenommen true false [true, true, false] = false ∧ angenommen true false [true, true, true] = true ∧
    angenommen true true [false, false] = false ∧ angenommen true false [true, true] = true ∧ angenommen false true [true, true] = false := by decide

/-- **Kompensationsprüfung:** Nach einer negativen Klausur ist höchstens „Befriedigend“ möglich. Eine positive Klausur bleibt, wie sie ist. -/
theorem kompensation_hoechstens_befriedigend :
    (∀ n ∈ moeglicheNoten .nichtGenuegend true, 3 ≤ n.wert) ∧ moeglicheNoten .nichtGenuegend true = [.befriedigend, .genuegend, .nichtGenuegend] ∧
    moeglicheNoten .nichtGenuegend false = [.nichtGenuegend] ∧ moeglicheNoten .genuegend true = [.genuegend] := by decide

/-- Beispiel: Prüfungsgebiete mit diesen Noten, ohne Zusatzprüfung. -/
def beispielGebiete (noten : List Note) : List Gebiet := noten.map fun n => ⟨some n, false⟩

/-- **Gesamtergebnis bei sieben Prüfungsgebieten:** vier Einser und drei Zweier sind ausgezeichnet. Mit einem Dreier braucht es fünf Einser, sonst ist es ein guter Erfolg. Ein Vierer schließt beides aus, ein Fünfer das Bestehen. -/
theorem gesamtergebnis_beispiele :
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .gut]) = .ausgezeichnet ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .gut, .gut, .gut, .gut]) = .guterErfolg ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .befriedigend]) = .ausgezeichnet ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .befriedigend]) = .guterErfolg ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .gut, .gut, .gut, .gut, .befriedigend, .befriedigend]) = .bestanden ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .genuegend]) = .bestanden ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .nichtGenuegend]) = .nichtBestanden ∧
    gesamtergebnis (⟨none, false⟩ :: beispielGebiete [.sehrGut, .sehrGut]) = .nichtBestanden := by decide

/-- **Zusatzprüfung:** Ein Fünfer in der Zusatzprüfung aus Latein ändert am Gesamtergebnis nichts. -/
theorem zusatzpruefung_zaehlt_nicht (gebiete : List Gebiet) (n : Option Note) :
    gesamtergebnis (⟨n, true⟩ :: gebiete) = gesamtergebnis gebiete := by simp [gesamtergebnis]

/-- **Nur das negative Gebiet** ist zu wiederholen. -/
theorem nur_negatives_wiederholen :
    zuWiederholen [("Deutsch", ⟨some .gut, false⟩), ("Mathematik", ⟨some .nichtGenuegend, false⟩), ("Abschließende Arbeit", ⟨none, false⟩), ("Latein", ⟨some .nichtGenuegend, true⟩)] =
      ["Mathematik", "Abschließende Arbeit"] := by decide

example : [Teil.muendlich, .praesentationDerArbeit, .klausur, .kompensation, .beratungUeberNoten].map oeffentlich = [.ja, .ja, .offen, .offen, .nein] := by decide

end AustrianLawLean.SchUG.Pruefungsbeurteilung
