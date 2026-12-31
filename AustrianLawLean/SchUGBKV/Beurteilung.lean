import AustrianLawLean.SchUGBKV.Aufnahme
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# SchUG-BKV: Modulbeurteilung, Kolloquien, Modulprüfungen und Ende des Schulbesuchs (§§ 21, 23, 23a, 27, 28, 32 Abs 1 Z 4 bis 6, 45)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
Schulunterrichtsgesetz für Berufstätige, Kollegs und Vorbereitungslehrgänge (SchUG-BKV), BGBl. I Nr. 33/1997, Gesetzesnummer `10010057`. Dokumentnummern: § 23 (`NOR40173233`) (4. August 2015 bis 31. August 2027), § 27 (`NOR40182202`) (ab 1. September 2016),
§ 28 (`NOR40173235`) (ab 4. August 2015), § 21 (`NOR40119692`) und § 23a (`NOR40119721`) und § 45 (`NOR40119710`) (alle ab
1. September 2010), § 32 (`NOR40247618`) (ab 1. November 2022).

Zitate (wörtlich):
* **§ 21 Abs 2:** „Tritt der Studierende zu dieser Leistungsfeststellung nicht an, so ist er in diesem Modul nicht zu beurteilen.“
* **§ 23 Abs 1:** „Jeder Studierende, der in einem oder in mehreren Modulen nicht oder mit „Nicht genügend“ beurteilt wurde, ist
  berechtigt, in diesen Modulen außerhalb des lehrplanmäßigen Unterrichtes ein Kolloquium abzulegen.“
* **§ 23 Abs 7:** „Wegen vorgetäuschter Leistungen nicht beurteilte oder mit „Nicht genügend“ beurteilte Kolloquien dürfen
  höchstens zwei Mal wiederholt werden.“
* **§ 23a:** „Eine Wiederholung von Modulprüfungen ist nicht zulässig.“
* **§ 28 Abs 1 Satz 2:** „Werden die Leistungen in diesem Modul nach dessen Wiederholung nicht oder mit „Nicht genügend“ beurteilt,
  so entfällt die zweite Wiederholungsmöglichkeit eines allenfalls negativ beurteilten Kolloquiums.“
* **§ 28 Abs 2 Satz 2:** „Werden die Leistungen in diesem Modul abermals nicht oder mit „Nicht genügend“ beurteilt, so entfallen
  sämtliche Wiederholungsmöglichkeiten eines allenfalls negativ beurteilten Kolloquiums.“
* **§ 32 Abs 1 Z 4:** „mit dem Ende eines Halbjahres, wenn nicht in diesem und in dem vorangegangenen Halbjahr Module im
  Mindestausmaß von 10 Wochenstunden erfolgreich abgeschlossen wurden, sofern dies nicht auf rücksichtswürdige Gründe
  zurückzuführen ist“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS: ‚SchUG-BKV Kolloquium‘ (VwGH, 3 Treffer), ‚SchUG-BKV § 32‘ (VwGH, 3), ‚SchUG-BKV‘ (BVwG, 32).

* VwGH 4. 7. 2018, Ra 2017/10/0007, ECLI:AT:VWGH:2018:RA2017100007.L00: Ob rücksichtswürdige Gründe im Sinne des § 32 Abs 1
  Z 4 vorliegen, ist nach den Verhältnissen des Einzelfalles zu beurteilen (Revision zurückgewiesen). Daher eine `Wertung`.
* BVwG 10. 2. 2023, W128 2259755-1, ECLI:AT:BVWG:2023:W128.2259755.1.00: bestätigt das Ende nach § 32 Abs 1 Z 4, weil das
  Mindestausmaß in einem Wintersemester und dem folgenden Sommersemester nicht erbracht war. Die Entscheidung sagt nicht, ob die
  10 Wochenstunden je Halbjahr oder zusammen zu erreichen sind.
* BVwG 13. 8. 2025, W129 2317269-1, ECLI:AT:BVWG:2025:W129.2317269.1.00: Ende nach § 32 Abs 1 Z 5 (Widerspruch, siehe
  `SchUGBKV.Verfahren`).

## Befunde

* **Die Kolloquien sind nach einer Modulwiederholung weniger (`kolloquiumAntritte_je_wiederholung`):** Ohne Wiederholung des
  Moduls gibt es drei Antritte, nach negativ abgeschlossener erster Wiederholung zwei, nach negativ abgeschlossener weiterer
  Wiederholung nach Abs 2 nur einen: ‚sämtliche Wiederholungsmöglichkeiten‘ entfallen, der erste Antritt nicht.
* **Die zehn Wochenstunden (`halbjahre_lesarten`):** Ob sie je Halbjahr oder über beide zusammen zählen, lässt der Wortlaut
  offen. Das Modell antwortet nur dort, wo beide Lesarten gleich ausgehen.

**Annahmen (Lesarten):** (1) § 28 Abs 1 Satz 2 und Abs 2 Satz 2 nehmen nur Wiederholungen; der erste Antritt zum Kolloquium
nach § 23 Abs 1 bleibt. (2) Im ersten Halbjahr gibt es kein vorangegangenes; unter 10 Wochenstunden bleibt das Ergebnis offen.
(3) Bei einer Höheren Lehranstalt für Pflege und Sozialbetreuung ohne den Praktikumsnachweis nach § 36 Abs 1 lässt der Satzbau
des § 32 Abs 1 Z 4 offen, ob das ein eigener Endigungsgrund ist: `offen`. (4) § 27 Abs 2 Satz 2 erfasst nur das unverschuldete
Versäumnis (`versaeumnisfolge`: mit Verschulden `none`).

**Verweis in § 27 Abs 1:** Er nennt für die Befreiung ‚§ 13 Abs. 4‘; in der gelesenen Fassung steht die Befreiung in § 13 Abs 5,
Abs 4 betrifft Wahlmöglichkeiten. Das Modell nimmt die Befreiung als Eingabe, gleich wo sie steht.

## Geltungsbeginn

§ 23 in der geltenden Fassung seit 4. August 2015, ab 1. September 2027 gilt eine neue Fassung (`NOR40282013`, nicht gelesen);
§ 28 seit 4. August 2015; § 32 seit 1. November 2022. `kolloquiumAntritteStichtag` und `endeZ4Stichtag` geben außerhalb
dieser Zeiträume kein Ergebnis (`none`). § 27 Abs 2 gilt in der gelesenen Fassung seit 1. September 2016 (`versaeumnisStichtag`); §§ 21 und 23a je Schule ab 2010/11 oder 2011/12 (§ 69 Abs 6), geführt ab 1. September 2011
(`modulpruefungStichtag`, `nichtZuBeurteilenStichtag`). § 32 Abs 1 Z 5 und 6 in der Fassung seit 1. November 2022
(`endeZ5Stichtag`, `endeFernbleibenStichtag`).

## Nicht modelliert

* @nicht-modelliert 10010057/p32/abs1/z7: Ende mit Rechtskraft des Ausschlusses (§ 46), ohne eigene Rechenregel.

* @nicht-modelliert 10010057/p21/abs1: Die Gesamtwürdigung der Leistungen durch den Lehrer; kein Rechenweg.
* @nicht-modelliert 10010057/p21/abs3: Wunsch nach einer Leistungsfeststellung, rechtzeitig zu stellen; wann rechtzeitig ist, sagt der Text nicht in Zahlen.
* @nicht-modelliert 10010057/p23/abs2: Wer prüft.
* @nicht-modelliert 10010057/p23/abs3: Terminwunsch, „nach Möglichkeit“.
* @nicht-modelliert 10010057/p23/abs4: Prüfungsformen.
* @nicht-modelliert 10010057/p23/abs5: Prüfungsstoff (Katalog).
* @nicht-modelliert 10010057/p23/abs6: Wer beurteilt, und der Verweis auf § 20 Abs 3 bis 6 (dort nicht geführt).
* @nicht-modelliert 10010057/p23/abs8: Zuhörer.
* @nicht-modelliert 10010057/p23/abs9: Aufzeichnungen.

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 21 Abs 2, 23, 23a, 27, 28, 32 Abs 1 Z 4 bis 6, 45 SchUG-BKV | `kolloquiumAntritte_je_wiederholung`, `halbjahre_lesarten`

namespace AustrianLawLean.SchUGBKV.Beurteilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SchUGBKV.Aufnahme (abTag)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Kolloquium (§§ 23 und 28) -/

/-- Die Beurteilung eines Moduls. -/
inductive Modulnote where
  | positiv
  | nichtGenuegend
  | nichtBeurteilt
  deriving DecidableEq, Repr

/-- @key 10010057/p23/abs1
    § 23 Abs 1: Berechtigt zum Kolloquium ist, wer nicht oder mit „Nicht genügend“ beurteilt wurde. `nachholungFehlt`: nicht
    beurteilt wegen Versäumnis nach § 27 Abs 2 ohne Nachholung; wie sich § 27 Abs 2 Satz 2 zu § 23 Abs 1 verhält, ist `offen`. -/
def kolloquiumOffen (note : Modulnote) (nachholungFehlt : Bool) : Wertung :=
  match note with
  | .positiv => .nein
  | .nichtGenuegend => .ja
  | .nichtBeurteilt => if nachholungFehlt then .offen else .ja

/-- Wie weit das Modul nach § 28 wiederholt wurde, und ob die Wiederholung negativ (nicht oder „Nicht genügend“) ausging. -/
inductive Modulstand where
  | nichtWiederholtOderPositivAusstehend
  | ersteWiederholungNegativ
  | weitereWiederholungNegativ
  deriving DecidableEq, Repr

/-- @key 10010057/p23/abs7, 10010057/p28/abs1/satz2, 10010057/p28/abs2/satz2
    Zahl der Antritte zum Kolloquium eines Moduls insgesamt: der erste (§ 23 Abs 1) und höchstens zwei Wiederholungen (§ 23
    Abs 7). Nach negativer erster Modulwiederholung entfällt die zweite (§ 28 Abs 1 Satz 2), nach negativer weiterer
    Wiederholung entfallen sämtliche (§ 28 Abs 2 Satz 2). -/
def kolloquiumAntritte : Modulstand → Nat
  | .nichtWiederholtOderPositivAusstehend => 3
  | .ersteWiederholungNegativ => 2
  | .weitereWiederholungNegativ => 1

/-- Darf nach `bisher` Antritten (alle negativ) noch einmal angetreten werden? -/
def weitererAntritt (s : Modulstand) (bisher : Nat) : Bool := decide (bisher < kolloquiumAntritte s)

/-- @key 10010057/p23/abs7
    Jede negativ ausgegangene Modulwiederholung nimmt genau einen Antritt. -/
theorem kolloquiumAntritte_je_wiederholung :
    kolloquiumAntritte .ersteWiederholungNegativ + 1 = kolloquiumAntritte .nichtWiederholtOderPositivAusstehend ∧
      kolloquiumAntritte .weitereWiederholungNegativ + 1 = kolloquiumAntritte .ersteWiederholungNegativ := by
  decide

/-- Für jeden Stand: Der erste Antritt steht immer offen, der vierte nie. -/
theorem erster_antritt_bleibt (s : Modulstand) (n : Nat) (h : 3 ≤ n) :
    weitererAntritt s 0 = true ∧ weitererAntritt s n = false := by
  refine ⟨by cases s <;> rfl, ?_⟩
  have h3 : kolloquiumAntritte s ≤ 3 := by cases s <;> decide
  exact decide_eq_false (by omega)

/-- Beispiel: Nach zwei negativen Kolloquien bleibt nur ohne Modulwiederholung noch eines. -/
example : weitererAntritt .nichtWiederholtOderPositivAusstehend 2 = true ∧ weitererAntritt .ersteWiederholungNegativ 2 = false ∧
    weitererAntritt .ersteWiederholungNegativ 1 = true ∧ weitererAntritt .weitereWiederholungNegativ 1 = false ∧
    kolloquiumOffen .nichtBeurteilt false = .ja ∧ kolloquiumOffen .nichtBeurteilt true = .offen ∧
    kolloquiumOffen .positiv false = .nein := by decide

/-- @key 10010057/p32/abs1/z5
    § 32 Abs 1 Z 5: Die Eigenschaft als Studierende endet, wenn bei der letztmöglichen Ablegung eines Kolloquiums nicht oder mit
    „Nicht genügend“ beurteilt wurde. `negativeAntritte` zählt die negativ ausgegangenen Antritte dieses Moduls,
    `letzterWarLetztmoeglich`: Beim letzten davon war schon damals kein weiterer möglich. Sind die Antritte erst durch eine
    spätere Modulwiederholung aufgebraucht, sagt Z 5 dazu nichts (`offen`). -/
def endeZ5 (s : Modulstand) (negativeAntritte : Nat) (letzterWarLetztmoeglich : Bool) : Wertung :=
  if kolloquiumAntritte s ≤ negativeAntritte then (if letzterWarLetztmoeglich then .ja else .offen)
  else (if letzterWarLetztmoeglich then .offen else .nein)

/-- Für jeden Stand und jede Zahl: Z 5 beendet den Schulbesuch sicher genau dann, wenn kein Antritt mehr offen ist und schon der
    letzte Antritt der letztmögliche war. -/
theorem endeZ5_gdw (s : Modulstand) (n : Nat) (l : Bool) : endeZ5 s n l = .ja ↔ weitererAntritt s n = false ∧ l = true := by
  unfold endeZ5 weitererAntritt
  by_cases h : kolloquiumAntritte s ≤ n
  · have h2 : ¬ n < kolloquiumAntritte s := by omega
    cases l <;> simp [h, h2]
  · have h2 : n < kolloquiumAntritte s := by omega
    cases l <;> simp [h, h2]

example : endeZ5 .nichtWiederholtOderPositivAusstehend 2 false = .nein ∧
    endeZ5 .nichtWiederholtOderPositivAusstehend 3 true = .ja ∧ endeZ5 .ersteWiederholungNegativ 2 false = .offen ∧
    endeZ5 .weitereWiederholungNegativ 1 true = .ja := by decide

/-- Antritte zum Zeitpunkt `antritt`; `none` außerhalb der gelesenen Fassung (4. 8. 2015 bis 31. 8. 2027). -/
def kolloquiumAntritteStichtag (antritt : Datum) (s : Modulstand) : Option Nat :=
  if Datum.le ⟨2015, 8, 4⟩ antritt && Datum.lt antritt ⟨2027, 9, 1⟩ then some (kolloquiumAntritte s) else none

example : kolloquiumAntritteStichtag ⟨2015, 8, 3⟩ .ersteWiederholungNegativ = none ∧
    kolloquiumAntritteStichtag ⟨2015, 8, 4⟩ .ersteWiederholungNegativ = some 2 ∧
    kolloquiumAntritteStichtag ⟨2027, 8, 31⟩ .weitereWiederholungNegativ = some 1 ∧
    kolloquiumAntritteStichtag ⟨2027, 9, 1⟩ .weitereWiederholungNegativ = none := by decide +kernel

/-! ## Modulprüfung (§ 23a) und Leistungsfeststellung (§ 21 Abs 2) -/

/-- @key 10010057/p23a
    § 23a: Eine Modulprüfung ohne Besuch des Moduls ist auf Antrag bis zum Ende des Halbjahres möglich, das der Zahl nach dem
    vorletzten Semester der Ausbildung entspricht, und nicht wiederholbar. `halbjahr` ist die Nummer des laufenden Halbjahres,
    `dauer` die Ausbildungsdauer in Semestern, `schonAngetreten` die frühere Modulprüfung in diesem Modul. -/
def modulpruefungNichtAusgeschlossen (dauer halbjahr : Nat) (schonAngetreten : Bool) : Bool :=
  !schonAngetreten && decide (halbjahr + 1 ≤ dauer)

/-- Ausgewiesen (entfaltet die Definition). Bei acht Semestern bis zum siebten, nicht im achten; nie ein zweites Mal. -/
example : modulpruefungNichtAusgeschlossen 8 7 false = true ∧ modulpruefungNichtAusgeschlossen 8 8 false = false ∧
    modulpruefungNichtAusgeschlossen 8 1 true = false := by decide

/-- @key 10010057/p21/abs2
    § 21 Abs 2: Kann der Lehrer nicht sicher beurteilen, ordnet er spätestens in den letzten zwei Wochen des Halbjahres eine
    Leistungsfeststellung an; wer nicht antritt, ist nicht zu beurteilen. `sicher`: eine sichere Beurteilung ist möglich. -/
def istNichtZuBeurteilen (sicher angeordnet angetreten : Bool) : Bool := !sicher && angeordnet && !angetreten

example : istNichtZuBeurteilen false true false = true ∧ istNichtZuBeurteilen true true false = false ∧
    istNichtZuBeurteilen false true true = false := by decide

/-! ## Versäumter praktischer Unterricht (§ 27 Abs 2) -/

/-- Folge eines Versäumnisses im praktischen Unterricht. -/
inductive Versaeumnisfolge where
  | normaleBeurteilung
  | kolloquium
  | nichtZuBeurteilen
  deriving DecidableEq, Repr

/-- @key 10010057/p27/abs2
    § 27 Abs 2: Mehr als das Vierfache der wöchentlichen Stundenzahl eines Moduls ohne eigenes Verschulden versäumt: Gelegenheit
    zum Kolloquium, sofern die Versäumnisse durch facheinschlägige praktische Tätigkeit nachgeholt wurden; sonst oder ohne
    Ablegen des Kolloquiums nicht zu beurteilen. Gilt nur für die im Satz genannten Schulen und Unterrichte (Eingabe
    `erfasst`). Nach der Lesart des Modells erfasst auch Satz 2 nur das unverschuldete Versäumnis; mit Verschulden daher `none`.
    `ohneVerschulden` und `nachgeholt` (facheinschlägig) sind festgestellte Tatsachen. -/
def versaeumnisfolge (erfasst : Bool) (wochenstunden versaeumt : Nat) (ohneVerschulden nachgeholt abgelegt : Bool) :
    Option Versaeumnisfolge :=
  if !erfasst || decide (versaeumt ≤ 4 * wochenstunden) then some .normaleBeurteilung
  else if !ohneVerschulden then none
  else if nachgeholt && abgelegt then some .kolloquium else some .nichtZuBeurteilen

/-- Die Grenze liegt genau beim Vierfachen: bei zwei Wochenstunden sind acht versäumte Stunden noch unschädlich. -/
example : versaeumnisfolge true 2 8 true false false = some .normaleBeurteilung ∧
    versaeumnisfolge true 2 9 true false false = some .nichtZuBeurteilen ∧
    versaeumnisfolge true 2 9 true true true = some .kolloquium ∧
    versaeumnisfolge true 2 9 true true false = some .nichtZuBeurteilen ∧
    versaeumnisfolge true 2 9 false true true = none ∧ versaeumnisfolge false 2 9 false false false = some .normaleBeurteilung := by
  decide

/-- Für jede Stundenzahl: Bis zum Vierfachen ändert § 27 Abs 2 nichts, gleich wie die übrigen Umstände liegen. -/
theorem bis_vierfach_unschaedlich (w v : Nat) (h : v ≤ 4 * w) (o n a : Bool) :
    versaeumnisfolge true w v o n a = some .normaleBeurteilung := by
  simp [versaeumnisfolge, h]

def versaeumnisStichtag (tag : Datum) (erfasst : Bool) (w v : Nat) (o n a : Bool) : Option Versaeumnisfolge :=
  if Datum.le ⟨2016, 9, 1⟩ tag then versaeumnisfolge erfasst w v o n a else none

example : versaeumnisStichtag ⟨2016, 8, 31⟩ true 2 9 true true true = none ∧
    versaeumnisStichtag ⟨2016, 9, 1⟩ true 2 9 true true true = some .kolloquium := by decide +kernel

/-! ## Erfolgreicher Abschluss der Ausbildung (§ 27 Abs 1) -/

/-- @key 10010057/p27/abs1
    § 27 Abs 1: Eine Ausbildung mit abschließender Prüfung ist mit deren Bestehen abgeschlossen, eine ohne sie, wenn jedes Modul
    positiv ist. `alleModulePositiv` berücksichtigt Befreiungen (§ 13 Abs 4) und Anrechnungen (§ 30) schon. -/
def ausbildungAbgeschlossen (mitAbschliessenderPruefung alleModulePositiv pruefungBestanden : Bool) : Bool :=
  if mitAbschliessenderPruefung then pruefungBestanden else alleModulePositiv

/-- Mit abschließender Prüfung reichen positive Module allein nicht; ohne sie kommt es auf keine Prüfung an. -/
example : ausbildungAbgeschlossen true true false = false ∧ ausbildungAbgeschlossen false true false = true ∧
    ausbildungAbgeschlossen true false true = true ∧ ausbildungAbgeschlossen false false true = false := by decide

def ausbildungAbgeschlossenStichtag (tag : Datum) (mit module bestanden : Bool) : Option Bool :=
  abTag ⟨2016, 9, 1⟩ tag (ausbildungAbgeschlossen mit module bestanden)

example : ausbildungAbgeschlossenStichtag ⟨2016, 8, 31⟩ false true false = none ∧
    ausbildungAbgeschlossenStichtag ⟨2016, 9, 1⟩ false true false = some true := by decide +kernel

/-! ## Ende des Schulbesuchs (§ 32 Abs 1 Z 4, 6) -/

/-- Lesart „je Halbjahr“: In jedem der beiden Halbjahre sind es mindestens 10 Wochenstunden. -/
def erreichtJeHalbjahr (vor dieses : Nat) : Bool := decide (10 ≤ vor) && decide (10 ≤ dieses)

/-- Lesart „zusammen“: In beiden Halbjahren zusammen sind es mindestens 10 Wochenstunden. -/
def erreichtZusammen (vor dieses : Nat) : Bool := decide (10 ≤ vor + dieses)

/-- Ist das Mindestausmaß erreicht? `vor = none`: es gibt kein vorangegangenes Halbjahr. `ja` und `nein` nur, wo beide Lesarten
    dasselbe sagen. -/
def mindestausmass (vor : Option Nat) (dieses : Nat) : Wertung :=
  match vor with
  | none => if 10 ≤ dieses then .ja else .offen
  | some v =>
      if erreichtJeHalbjahr v dieses then .ja else if erreichtZusammen v dieses then .offen else .nein

/-- @key 10010057/p32/abs1/z4
    § 32 Abs 1 Z 4: Endet die Eigenschaft als Studierende mit dem Ende dieses Halbjahres? `ruecksicht`: Das Fehlen ist auf
    rücksichtswürdige Gründe zurückzuführen (Wertung). `pflegeOhneNachweis`: Höhere Lehranstalt für Pflege und
    Sozialbetreuung ohne den Nachweis nach § 36 Abs 1. -/
def endeZ4 (vor : Option Nat) (dieses : Nat) (ruecksicht : Wertung) (pflegeOhneNachweis : Bool) : Wertung :=
  let grund := Wertung.und (Wertung.nicht (mindestausmass vor dieses)) (Wertung.nicht ruecksicht)
  if pflegeOhneNachweis then Wertung.oder grund .offen else grund

/-- Die beiden Lesarten trennen sich bei 4 und 6 Wochenstunden; bei 10 und 10 und bei 4 und 5 gehen sie gleich aus. -/
theorem halbjahre_lesarten :
    erreichtJeHalbjahr 4 6 ≠ erreichtZusammen 4 6 ∧ mindestausmass (some 4) 6 = .offen ∧
      mindestausmass (some 10) 10 = .ja ∧ mindestausmass (some 4) 5 = .nein := by decide

/-- Für alle Stundenzahlen: Wer in beiden Halbjahren je 10 Wochenstunden hat, dessen Schulbesuch endet nicht nach Z 4,
    auch ohne Rücksichtsgründe. Ausgenommen davon ist die Höhere Lehranstalt für Pflege und Sozialbetreuung ohne Praktikumsnachweis (Annahme (3)). -/
theorem je_zehn_kein_ende (v d : Nat) (hv : 10 ≤ v) (hd : 10 ≤ d) (r : Wertung) :
    endeZ4 (some v) d r false = .nein := by
  cases r <;> simp [endeZ4, mindestausmass, erreichtJeHalbjahr, hv, hd, Wertung.und, Wertung.nicht]

/-- Für alle Stundenzahlen: Unter 10 Wochenstunden zusammen und ohne Rücksichtsgründe endet der Schulbesuch. -/
theorem zusammen_unter_zehn_ende (v d : Nat) (h : v + d < 10) :
    endeZ4 (some v) d .nein false = .ja := by
  have h1 : ¬ 10 ≤ v := by omega
  have h2 : ¬ 10 ≤ v + d := by omega
  simp [endeZ4, mindestausmass, erreichtJeHalbjahr, erreichtZusammen, h1, h2, Wertung.und, Wertung.nicht]

example : endeZ4 (some 4) 5 .nein false = .ja ∧ endeZ4 (some 4) 5 .ja false = .nein ∧ endeZ4 (some 4) 5 .offen false = .offen ∧
    endeZ4 none 9 .nein false = .offen ∧ endeZ4 (some 10) 10 .nein true = .offen := by decide

def endeZ4Stichtag (halbjahresende : Datum) (vor : Option Nat) (dieses : Nat) (r : Wertung) (pflege : Bool) : Option Wertung :=
  if Datum.le ⟨2022, 11, 1⟩ halbjahresende then some (endeZ4 vor dieses r pflege) else none

example : endeZ4Stichtag ⟨2022, 10, 31⟩ (some 4) 5 .nein false = none ∧
    endeZ4Stichtag ⟨2022, 11, 1⟩ (some 4) 5 .nein false = some .ja := by decide +kernel

/-- @key 10010057/p45
    § 45: Die Aufforderung zur Rechtfertigung ist vorgeschrieben, wenn jemand länger als zwei Wochen ununterbrochen dem gesamten
    Unterricht in den Sozialphasen fernbleibt, ohne das zu begründen. `tageFern`: Dauer in Tagen. -/
def aufforderungVorgeschrieben (tageFern : Nat) (begruendet : Bool) : Bool := decide (14 < tageFern) && !begruendet

example : aufforderungVorgeschrieben 14 false = false ∧ aufforderungVorgeschrieben 15 false = true ∧
    aufforderungVorgeschrieben 15 true = false := by decide

/-- @key 10010057/p32/abs1/z6
    § 32 Abs 1 Z 6: Ist die Eigenschaft am Tag `heute` wegen Fernbleibens beendet? Die zwei Wochen ab der Zustellung der
    Aufforderung; fällt ihr Ende auf einen freien Tag, rückt es nach der Regel `r` (Art 5 EuFrÜb). `gerechtfertigt` und
    `erklaert` (Erklärung, ob man bleiben will): in der Frist abgegeben; bei nur einem von beiden ist offen, ob die Frist
    ‚ungenützt‘ abläuft. -/
def endeFernbleiben (r : Regel) (k : Fristkalender) (zustellung heute : Datum) (gerechtfertigt erklaert : Bool)
    (ruecksicht : Wertung) : Wertung :=
  let t := Datum.toTag zustellung + 14
  let ablauf := Wertung.nicht ((r.ende k t).rechtzeitig (Datum.toTag heute))
  let grund := Wertung.und ablauf (Wertung.nicht ruecksicht)
  if gerechtfertigt && erklaert then .nein else if gerechtfertigt || erklaert then Wertung.und .offen grund else grund

/-- Zustellung Sonntag, 7. Juni 2026: Der 14. Tag ist wieder ein Sonntag. -/
example : endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 21⟩ false false .nein = .nein ∧
    endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 22⟩ false false .nein = .nein ∧
    endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 23⟩ false false .nein = .ja ∧
    endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 23⟩ true false .nein = .offen ∧
    endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 23⟩ true true .nein = .nein ∧
    endeFernbleiben .art5 { freieTage := [], keineFeiertage := [] } ⟨2026, 6, 7⟩ ⟨2026, 6, 23⟩ false false .ja = .nein := by
  decide +kernel

def modulpruefungStichtag (tag : Datum) (dauer halbjahr : Nat) (schon : Bool) : Option Bool :=
  abTag ⟨2011, 9, 1⟩ tag (modulpruefungNichtAusgeschlossen dauer halbjahr schon)

def nichtZuBeurteilenStichtag (tag : Datum) (sicher angeordnet angetreten : Bool) : Option Bool :=
  abTag ⟨2011, 9, 1⟩ tag (istNichtZuBeurteilen sicher angeordnet angetreten)

def endeZ5Stichtag (antritt : Datum) (s : Modulstand) (n : Nat) (l : Bool) : Option Wertung :=
  if Datum.lt antritt ⟨2027, 9, 1⟩ then abTag ⟨2022, 11, 1⟩ antritt (endeZ5 s n l) else none

def endeFernbleibenStichtag (r : Regel) (k : Fristkalender) (zustellung heute : Datum) (g e : Bool) (v : Wertung) :
    Option Wertung :=
  abTag ⟨2022, 11, 1⟩ zustellung (endeFernbleiben r k zustellung heute g e v)

example : modulpruefungStichtag ⟨2011, 8, 31⟩ 8 1 false = none ∧ modulpruefungStichtag ⟨2011, 9, 1⟩ 8 1 false = some true ∧
    nichtZuBeurteilenStichtag ⟨2011, 8, 31⟩ false true false = none ∧
    nichtZuBeurteilenStichtag ⟨2011, 9, 1⟩ false true false = some true ∧
    endeZ5Stichtag ⟨2022, 10, 31⟩ .weitereWiederholungNegativ 1 true = none ∧
    endeZ5Stichtag ⟨2027, 9, 1⟩ .weitereWiederholungNegativ 1 true = none ∧
    endeZ5Stichtag ⟨2022, 11, 1⟩ .weitereWiederholungNegativ 1 true = some .ja ∧
    endeFernbleibenStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2022, 10, 31⟩ ⟨2022, 12, 1⟩ false false .nein = none ∧
    endeFernbleibenStichtag .art5 { freieTage := [], keineFeiertage := [] } ⟨2022, 11, 2⟩ ⟨2022, 12, 1⟩ false false .nein =
      some .ja := by decide +kernel

end AustrianLawLean.SchUGBKV.Beurteilung
