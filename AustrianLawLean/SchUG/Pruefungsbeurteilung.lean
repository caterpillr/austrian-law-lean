import AustrianLawLean.SchUG.Zeugnisse

/-!
# Matura: Abstimmung, Kompensationsprüfung, Gesamtergebnis (§§ 35, 37, 38, 39 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 35 (`NOR40281994`), § 37 (`NOR40275518`), § 38 (`NOR40281997`), § 39 (`NOR40264630`).

Ab 1. September 2027 gelten § 37 (`NOR40281996`) und § 38 (`NOR40282007`) neu, beide hier ohne Änderung im Ergebnis. § 35 Abs 3 gilt in dieser Fassung ab dem Haupttermin 2027 (§ 82 Abs 31 Z 2). Neu sind darin nur die Regeln zur Stellvertretung, die vier gerechneten Sätze standen schon in der Fassung davor (`NOR40275516`).

Wer antreten darf und wie oft, rechnet `SchUG.AbschliessendePruefung`.

* **Negative Klausur:** Mit einer mündlichen Kompensationsprüfung im selben Termin ist noch höchstens „Befriedigend“ möglich.
* **Ausgezeichneter Erfolg:** mindestens die Hälfte „Sehr gut“, der Rest „Gut“. Jedes „Befriedigend“ braucht ein „Sehr gut“ mehr als die Hälfte.
* **Nicht bestanden:** sobald ein Prüfungsgebiet negativ oder nicht beurteilt ist. Zu wiederholen ist nur dieses Gebiet.
* **Zuhören:** Die mündliche Prüfung und die Präsentation der abschließenden Arbeit sind öffentlich, die Beratung über die Noten nicht.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 35: beim VwGH 5 und 3 Treffer, beim BVwG 3. § 37: je 3, beim BVwG 7. § 38: 9 und 8, beim BVwG 30. § 39: 2 und einer, beim BVwG 2. Beim VfGH bei keinem dieser Paragrafen ein Treffer.

* **VwGH Ra 2016/10/0106, 21. 12. 2016** (`ECLI:AT:VWGH:2016:RA2016100106.L03`): Wird eine Klausur wegen vorgetäuschter Leistung nicht beurteilt, gibt es dagegen keinen eigenen Widerspruch. Der Fehler »können lediglich im Widerspruch gegen eine Entscheidung gemäß § 38 Abs. 6 Z. 4« geltend gemacht werden, also gegen das Ergebnis „nicht bestanden“ (`ECLI:AT:VWGH:2016:RA2016100106.L01`).
* **BVwG W203 2257713-1, 6. 10. 2022** (`ECLI:AT:BVWG:2022:W203.2257713.1.00`): Gegen die Ablehnung einer besonderen Form der Präsentation der abschließenden Arbeit gibt es keinen Widerspruch.

## Zweifel

* **Kompensationsprüfung negativ (§ 38 Abs 5):** Das Gesetz nennt nur die drei möglichen Noten und keine Rechenregel. Näheres steht in Verordnungen. Das Modell gibt deshalb alle drei Noten als möglich zurück.
* **Klausur und Kompensationsprüfung (§ 37 Abs 5):** Öffentlich sind nach dem Text die mündliche Prüfung und die Präsentation. Ob das auch für die mündliche Kompensationsprüfung gilt, die zur Klausurprüfung gehört, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p35/abs1/satz1: Einleitung zur Kommission der Vorprüfung.
* @nicht-modelliert 10009600/p35/abs1/z1: Vorsitz bei der Vorprüfung.
* @nicht-modelliert 10009600/p35/abs1/z2: Fachvorstand oder Lehrperson.
* @nicht-modelliert 10009600/p35/abs1/z3: Prüfer der Vorprüfung.
* @nicht-modelliert 10009600/p35/abs2/satz1: Einleitung zur Kommission der Hauptprüfung.
* @nicht-modelliert 10009600/p35/abs2/z1/satz1: Vorsitz bei der Hauptprüfung, bestellt von der Schulbehörde.
* @nicht-modelliert 10009600/p35/abs2/z1/lita: Wer zum Vorsitz bestellt werden kann.
* @nicht-modelliert 10009600/p35/abs2/z1/litb: Wer zum Vorsitz bestellt werden kann.
* @nicht-modelliert 10009600/p35/abs2/z1/litc: Wer zum Vorsitz bestellt werden kann.
* @nicht-modelliert 10009600/p35/abs2/z1/litd: Wer zum Vorsitz bestellt werden kann.
* @nicht-modelliert 10009600/p35/abs2/z1/lite: Wer zum Vorsitz bestellt werden kann.
* @nicht-modelliert 10009600/p35/abs2/z2: Schulleitung oder Klassenvorstand als Mitglied.
* @nicht-modelliert 10009600/p35/abs2/z3: Prüfer der Hauptprüfung.
* @nicht-modelliert 10009600/p35/abs2/z4: Beisitzer bei mündlichen Prüfungen.
* @nicht-modelliert 10009600/p35/abs2/s1/satz1: Zwei Prüfer in einem Prüfungsgebiet.
* @nicht-modelliert 10009600/p35/abs2/s1/satz2: Ihre gemeinsame Stimme; sie stehen in `angenommen` einmal in der Liste.
* @nicht-modelliert 10009600/p35/abs2/s1/satz3: Ersatz, wenn keine fachkundige Lehrperson da ist.
* @nicht-modelliert 10009600/p35/abs3/satz5: Stellvertretung im Vorsitz.
* @nicht-modelliert 10009600/p35/abs3/satz6: Vertretung verhinderter Mitglieder.
* @nicht-modelliert 10009600/p35/abs4/satz1: Kommission in der Pflegeausbildung.
* @nicht-modelliert 10009600/p35/abs4/satz2: Ausbildung dieses Mitglieds.
* @nicht-modelliert 10009600/p37/abs1: Prüfungsordnung, durch Verordnung.
* @nicht-modelliert 10009600/p37/abs1a/satz1: Andere Prüfungsformen, durch Verordnung.
* @nicht-modelliert 10009600/p37/abs1a/satz2: Wer die andere Prüfungsform festlegt.
* @nicht-modelliert 10009600/p37/abs2/satz1: Einleitung zu den Aufgabenstellungen.
* @nicht-modelliert 10009600/p37/abs2/z1: Aufgaben der Vorprüfung.
* @nicht-modelliert 10009600/p37/abs2/z2: Thema der abschließenden Arbeit.
* @nicht-modelliert 10009600/p37/abs2/z3: Standardisierte Klausuren.
* @nicht-modelliert 10009600/p37/abs2/z4/satz1: Themenbereiche der mündlichen Prüfung.
* @nicht-modelliert 10009600/p37/abs2/z4/satz2: Ziehen von zwei Themenbereichen.
* @nicht-modelliert 10009600/p37/abs2/z4/satz3: Wahl eines der beiden.
* @nicht-modelliert 10009600/p37/abs2/z5/satz1: Ablauf der anderen Prüfungsform.
* @nicht-modelliert 10009600/p37/abs2/z5/satz2: Ablauf der anderen Prüfungsform.
* @nicht-modelliert 10009600/p37/abs2/z5/satz3: Ablauf der anderen Prüfungsform.
* @nicht-modelliert 10009600/p37/abs2/z5/satz4: Ablauf der anderen Prüfungsform.
* @nicht-modelliert 10009600/p37/abs2/z5/satz5: Ablauf der anderen Prüfungsform.
* @nicht-modelliert 10009600/p37/abs3/satz1: Gestaltung der Prüfung.
* @nicht-modelliert 10009600/p37/abs3/satz2: Aufgabenstellung der abschließenden Arbeit.
* @nicht-modelliert 10009600/p37/abs3/satz3: Fremdsprachige Prüfungsgebiete.
* @nicht-modelliert 10009600/p37/abs3a: Andere Aufgaben bei Körper- oder Sinnesbehinderung, durch Verordnung.
* @nicht-modelliert 10009600/p37/abs3b/satz1: Veröffentlichung der standardisierten Klausuraufgaben.
* @nicht-modelliert 10009600/p37/abs3b/satz2: Veröffentlichung von Aufgaben der Kompensationsprüfung.
* @nicht-modelliert 10009600/p37/abs3c/satz1: Prüfung im Krankenhaus bei langer Behandlung.
* @nicht-modelliert 10009600/p37/abs3c/satz2: Aufsicht dort.
* @nicht-modelliert 10009600/p37/abs3c/satz3: Verweis auf § 18b.
* @nicht-modelliert 10009600/p37/abs4: Betreuung der abschließenden Arbeit.
* @nicht-modelliert 10009600/p37/abs5/satz2: Der Vorsitz leitet die Prüfung.
* @nicht-modelliert 10009600/p37/abs5/satz3: Protokoll.
* @nicht-modelliert 10009600/p38/abs1: Beurteilung der Vorprüfung.
* @nicht-modelliert 10009600/p38/abs2/satz1: Beurteilung der abschließenden Arbeit.
* @nicht-modelliert 10009600/p38/abs3/satz3: Beurteilung standardisierter Klausuren.
* @nicht-modelliert 10009600/p38/abs3/satz4: Einbeziehung der Leistungen in der letzten Klasse, durch Verordnung.
* @nicht-modelliert 10009600/p38/abs4/satz1: Beurteilung der mündlichen Prüfung.
* @nicht-modelliert 10009600/p38/abs4/satz2: Beurteilung der Kompensationsprüfung.
* @nicht-modelliert 10009600/p38/abs4/satz3: Einbeziehung der Leistungen in der letzten Klasse, durch Verordnung.
* @nicht-modelliert 10009600/p38/abs5/satz1: Verbindung mit den Teilprüfungen der Vorprüfung.
* @nicht-modelliert 10009600/p39/abs1/satz1: Zeugnis.
* @nicht-modelliert 10009600/p39/abs1/satz2: Gesamtbeurteilung im Zeugnis.
* @nicht-modelliert 10009600/p39/abs2/satz1: Einleitung zum Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z1: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z2: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z3: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z4: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z5: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z6: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z7: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z8: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs2/z9: Inhalt des Zeugnisses.
* @nicht-modelliert 10009600/p39/abs3: Gestaltung des Zeugnisses, durch Verordnung.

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

/-- § 38 Abs 6 und § 41 Abs 1 Satz 4: Das Gesamtergebnis der abschließenden Prüfung. Alle Prüfungsgebiete der Vorprüfung und der Hauptprüfung zählen, Zusatzprüfungen nicht. Für den Erfolg gilt dieselbe Rechnung wie im Jahreszeugnis. `none`: In der Liste steht kein Prüfungsgebiet, das zählt.
    * @key 10009600/p38/abs6/satz2
    * @key 10009600/p38/abs6/satz3
    * @key 10009600/p38/abs6/z1
    * @key 10009600/p38/abs6/z2
    * @key 10009600/p38/abs6/z3
    * @key 10009600/p38/abs6/z4 -/
def gesamtergebnis (gebiete : List Gebiet) : Option Ergebnis :=
  let z : List Fachnote := (gebiete.filter fun g => !g.zusatz).map fun g => ⟨g.note, none, false⟩
  if z.isEmpty then none
  else if z.any fun f => f.note == none || f.note == some .nichtGenuegend then some .nichtBestanden
  else if ausgezeichnet true z then some .ausgezeichnet
  else if guterErfolg true z then some .guterErfolg
  else some .bestanden

/-- § 38 Abs 6 Z 4: Welche Prüfungsgebiete sind nicht bestanden? Die negativen und die nicht beurteilten. Nur sie kommen für eine Wiederholung infrage; ob sie zusteht, rechnet `AbschliessendePruefung.nochmals`. Zusatzprüfungen stehen nicht in der Liste, auch sie kann man wiederholen (§ 41 Abs 3).
    * @key 10009600/p38/abs6/z4 -/
def nichtBestandeneGebiete (gebiete : List (String × Gebiet)) : List String :=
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
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .gut]) = some .ausgezeichnet ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .gut, .gut, .gut, .gut]) = some .guterErfolg ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .befriedigend]) = some .ausgezeichnet ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .befriedigend]) = some .guterErfolg ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .gut, .gut, .gut, .gut, .befriedigend, .befriedigend]) = some .bestanden ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .genuegend]) = some .bestanden ∧
    gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .nichtGenuegend]) = some .nichtBestanden ∧
    gesamtergebnis (⟨none, false⟩ :: beispielGebiete [.sehrGut, .sehrGut]) = some .nichtBestanden ∧
    gesamtergebnis [] = none ∧ gesamtergebnis [⟨some .sehrGut, true⟩] = none := by decide

/-- **Zusatzprüfung:** Ein Fünfer in der Zusatzprüfung aus Latein ändert am Gesamtergebnis nichts. -/
theorem zusatzpruefung_zaehlt_nicht (gebiete : List Gebiet) (n : Option Note) :
    gesamtergebnis (⟨n, true⟩ :: gebiete) = gesamtergebnis gebiete := by simp [gesamtergebnis]

/-- **Nicht bestanden** sind nur das negative und das nicht beurteilte Gebiet. Die anderen Noten bleiben. -/
theorem nur_negatives_wiederholen :
    nichtBestandeneGebiete [("Deutsch", ⟨some .gut, false⟩), ("Mathematik", ⟨some .nichtGenuegend, false⟩), ("Abschließende Arbeit", ⟨none, false⟩), ("Latein", ⟨some .nichtGenuegend, true⟩)] =
      ["Mathematik", "Abschließende Arbeit"] := by decide

example : [Teil.muendlich, .praesentationDerArbeit, .klausur, .kompensation, .beratungUeberNoten].map oeffentlich = [.ja, .ja, .offen, .offen, .nein] := by decide

end AustrianLawLean.SchUG.Pruefungsbeurteilung
