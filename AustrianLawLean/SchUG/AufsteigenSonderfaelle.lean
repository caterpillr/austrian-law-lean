import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Aufsteigen in besonderen Fällen: Volksschule, Leistungsniveaus, Deutschförderung, Praktikum, Auslandsjahr, semestrierte Oberstufe (§ 25 Abs 3 bis 11 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 25 (`NOR40275512`).

Das Aufsteigen im Regelfall (Abs 1 und 2) rechnet `SchUG.Aufsteigen`.

* **Erste und zweite Klasse Volksschule:** Alle steigen auf. Nur nach der zweiten Klasse entscheidet bei zwei oder mehr „Nicht genügend“ die Schulkonferenz.
* **Höheres Leistungsniveau:** Ein „Nicht genügend“ dort hindert das Aufsteigen nicht. Der Schüler wechselt in diesem Fach ins niedrigere Niveau.
* **Auslandsjahr:** Ein fremdsprachiger Schulbesuch im Ausland von fünf Monaten bis zu einem Jahr zählt wie ein erfolgreicher in Österreich.
* **Pflichtpraktikum:** Wer es nicht macht, steigt nicht auf, außer es gab keine Stelle oder er war verhindert.
* **Semestrierte Oberstufe:** Mit einem offenen Fach steigt man auf, mit zwei nur, wenn die Klassenkonferenz zustimmt.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Zu § 25: beim VwGH 79 und 63 Treffer, beim VfGH keiner, beim BVwG 349, davon 100 angezeigt. Gelesen sind 14 Rechtssätze des VwGH und drei Entscheidungen des BVwG.

* **VwGH 2003/10/0262, 26. 2. 2007** (`ECLI:AT:VWGH:2007:2003100262.X01`): § 25 Abs 5a kann »das Aufsteigen auch im Falle der Benotung mehrerer Pflichtgegenstände mit "Nicht genügend"« ermöglichen. Die Behörde muss das prüfen, wenn ein Schüler mit sonderpädagogischem Förderbedarf sich darauf beruft.
* **VwGH 2012/15/0037, 30. 1. 2014** (`ECLI:AT:VWGH:2014:2012150037.X03`): eine Steuersache zum Pauschbetrag für die auswärtige Berufsausbildung (§ 34 Abs 8 EStG). Der Gerichtshof verweist auf § 25 Abs 9: Das Gesetz sieht im begrenzten Schulbesuch im Ausland einen »eigenständigen Ausbildungswert«.
* **BVwG W227 2239730-1, 11. 3. 2021** (`ECLI:AT:BVWG:2021:W227.2239730.1.00`): zur früheren Fassung des Abs 10. Dort war das Aufsteigen mit drei negativen Beurteilungen ausdrücklich »höchstens einmal zulässig«. Diesen Satz gibt es heute nicht mehr.

## Zweifel

* **Zwei negative Beurteilungen ein zweites Mal (Abs 10 Z 2):** Das Gesetz verlangt nur den „Hinweis auf die einmalige Möglichkeit“. Dass es kein zweites Mal geht, steht nicht ausdrücklich da: `offen`.
* **Zwei Schulstufen nebeneinander (Abs 11):** Der Text sagt „oder der vorangegangenen Schulstufe“. Liest man beide Stufen zusammen, gilt die Grenze für alle offenen Beurteilungen. Passt jede Stufe für sich, aber nicht beide zusammen, ist es `offen`.
* **Nicht genügend im höheren Niveau und in einem weiteren Fach (Abs 5):** Ob das zweite „Nicht genügend“ dann allein nach Abs 1 und 2 zu beurteilen ist, sagt das Gesetz nicht: `offen`, wenn es allein nicht schaden würde. Mit zwei „Nicht genügend“ in anderen Fächern liest das Modell den Absatz nicht als Freibrief: `nein`.
* **Abs 5c und 5d:** Bei Deutschförderung gilt Abs 3 nicht. Wer in der Volksschule in einer Deutschförderklasse war, steigt daher nicht von selbst auf.

## Nicht modelliert

* @nicht-modelliert 10009600/p25/abs1: Aufsteigen im Regelfall; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p25/abs2: Aufsteigen mit einem „Nicht genügend“; das rechnet `SchUG.Aufsteigen`.
* @nicht-modelliert 10009600/p25/abs3/satz4: Wechsel der Schulstufe während des Jahres (§ 17 Abs 5) und Aufsteigen an Sonderschulen (§ 20 Abs 8).
* @nicht-modelliert 10009600/p25/abs5b: Lehrplan des Berufsvorbereitungsjahres im neunten Schuljahr, wenn das für Schüler mit Förderbedarf besser ist.
* @nicht-modelliert 10009600/p25/abs6: Die Schulkonferenz entscheidet, ob der Schüler geeignet ist.
* **Weiter in der Deutschförderklasse (Abs 5c):** Der Absatz gilt nur, wenn der Test nach § 18 Abs 14 den Schüler als ordentlichen Schüler oder in den Deutschförderkurs einstuft. Welche Stufe er sonst besucht, sagt er nicht: `offen`.
* @nicht-modelliert 10009600/p25/abs7: Eine Prüfung über häuslichen Unterricht zählt wie ein Zeugnis.
* @nicht-modelliert 10009600/p25/abs10/z2/satz2: Mitteilung an die Eltern.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 25 Abs 3 bis 11 SchUG: Aufsteigen in der Volksschule, mit Leistungsniveaus, nach Deutschförderung, mit Pflichtpraktikum, nach einem Auslandsjahr und in der semestrierten Oberstufe | `volksschule_steigt_auf`, `hoeheres_niveau_schadet_nicht`, `auslandsjahr_zaehlt`, `semestriert_ein_oder_zwei`

namespace AustrianLawLean.SchUG.AufsteigenSonderfaelle

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open AustrianLawLean.SchUG.Aufsteigen

/-! ### Volksschule und Sonderschule (Abs 3 und 4) -/

/-- Die ersten beiden Schulstufen. -/
inductive Anfangsstufe where
  | erste
  | zweite
  deriving DecidableEq, Repr

/-- § 25 Abs 3: Steigt das Kind auf? Nach der ersten Stufe immer. Nach der zweiten mit zwei oder mehr „Nicht genügend“ nur, wenn die Schulkonferenz feststellt, dass es dem Unterricht folgen kann (`voraussetzungen`) und keine Überforderung zu befürchten ist. `deutschfoerderung`: Das Kind war in einer Deutschförderklasse oder in einem Deutschförderkurs; dann gelten Abs 5c und 5d.
    * @key 10009600/p25/abs3/satz1
    * @key 10009600/p25/abs3/satz2
    * @key 10009600/p25/abs3/satz3 -/
def volksschulanfang (s : Anfangsstufe) (deutschfoerderung : Bool) (fuenfer : Nat) (voraussetzungen keineUeberforderung : Wertung) : Option Wertung :=
  if deutschfoerderung then none
  else match s with
    | .erste => some .ja
    | .zweite => some (if fuenfer < 2 then .ja else und voraussetzungen keineUeberforderung)

/-- § 25 Abs 4 Satz 1: Die Fächer, die beim Aufsteigen in die 5. Stufe der Sonderschule nicht zählen. -/
def zaehltNichtFuerFuenfte : List String :=
  ["Musik", "Kunst und Gestaltung", "Technik und Design", "Ernährung und Haushalt", "Bewegung und Sport"]

/-- § 25 Abs 4: Steigt der Schüler einer Sonderschule (Grundschule) auf? In die fünfte Stufe zählen Musik, Zeichnen, Werken, Haushalt und Sport nicht. Ein „Nicht genügend“ im selben Fach wie im Vorjahr schadet hier nicht.
    * @key 10009600/p25/abs4 -/
def sonderschule (inDieFuenfte wiederholt : Bool) (z : Zeugnis) (konferenz : Bool) : Aufstieg :=
  let zaehlend := if inDieFuenfte then z.filter (fun g => !zaehltNichtFuerFuenfte.contains g.name) else z
  aufsteigen ⟨.grundschule, wiederholt, false, .keiner⟩ (zaehlend.map fun g => { g with ngImVorjahr := false }) konferenz

/-! ### Leistungsniveaus und Förderbedarf (Abs 5 und 5a) -/

/-- § 25 Abs 5: Steigt ein Schüler auf, der im höheren Leistungsniveau ein „Nicht genügend“ hat? `uebrige`: das Zeugnis ohne diese Fächer; für sie gilt `ctx` ohne Sonderfall. Ist dort alles in Ordnung, ja. Braucht er dort zusätzlich eine Ausnahme nach Abs 1 oder 2, ist es offen.
    * @key 10009600/p25/abs5 -/
def fuenferImHoeherenNiveau (ctx : Kontext) (uebrige : Zeugnis) (konferenz : Bool) : Wertung :=
  match aufsteigen ctx uebrige konferenz with
  | .erfolgreich => .ja
  | .nichtBerechtigt => .nein
  | .berechtigtTrotzNGWiederholer | .berechtigtMitEinemNG | .ausserhalbDesModells => .offen

/-- § 25 Abs 5a: Steigt ein Schüler mit sonderpädagogischem Förderbedarf auf? Nach den allgemeinen Regeln (`allgemein`) oder, an einer allgemeinen Schule, wenn das für ihn insgesamt besser ist.
    * @key 10009600/p25/abs5a -/
def mitFoerderbedarf (allgemeineSchule : Bool) (allgemein bessereEntwicklung : Wertung) : Wertung :=
  oder allgemein (und (ofBool allgemeineSchule) bessereEntwicklung)

/-! ### Deutschförderung (Abs 5c und 5d) -/

/-- § 18 Abs 14: Was der Test am Ende der Deutschförderklasse für das nächste Schuljahr ergibt. -/
inductive Deutschtest where
  /-- Z 1: ordentlicher Schüler ohne besondere Sprachförderung. -/
  | ordentlich
  /-- Z 2: Deutschförderkurs. -/
  | foerderkurs
  /-- Z 3: weiter in der Deutschförderklasse. -/
  | foerderklasse
  deriving DecidableEq, Repr

/-- Wie der Schüler Deutsch gelernt hat. -/
inductive Deutschfoerderung where
  /-- Deutschförderklasse im zweiten Semester. -/
  | klasse (test : Deutschtest)
  /-- Deutschförderkurs. -/
  | kurs
  deriving DecidableEq, Repr

/-- § 25 Abs 5c und 5d: Kommt der Schüler nächstes Jahr in die nächste Schulstufe? Nach einem Deutschförderkurs mit lauter positiven Noten ja. Sonst entscheidet die Klassenkonferenz oder Schulkonferenz (`feststellung`). Muss er nach dem Test weiter in die Deutschförderklasse, sagt Abs 5c nichts: offen. `z`: die Noten in der Schulbesuchsbestätigung.
    * @key 10009600/p25/abs5c/satz2
    * @key 10009600/p25/abs5d -/
def nachDeutschfoerderung (d : Deutschfoerderung) (z : Zeugnis) (feststellung : Wertung) : Wertung :=
  match d with
  | .klasse .foerderklasse => .offen
  | .klasse _ => feststellung
  | .kurs => if alleBeurteilt z = true ∧ anzahlNG z = 0 then .ja else feststellung

/-- § 25 Abs 5c Satz 1: Darf er dieselbe Stufe noch einmal besuchen? Nach einer Deutschförderklasse ja, wenn er nach dem Test nicht weiter in die Deutschförderklasse muss; für diesen Fall sagt Abs 5c nichts. Für den Kurs sagt Abs 5d dazu nichts.
    * @key 10009600/p25/abs5c/satz1 -/
def dieselbeStufe : Deutschfoerderung → Wertung
  | .klasse .foerderklasse => .offen
  | .klasse _ => .ja
  | .kurs => .offen

/-! ### Pflichtpraktikum (Abs 8) -/

/-- Was ein fehlendes Pflichtpraktikum bewirkt. -/
inductive Praktikumsfolge where
  | keine
  | keinAufstieg
  /-- § 33 Abs 2 lit h. -/
  | schulbesuchEndet
  deriving DecidableEq, Repr

/-- § 25 Abs 8 und § 11 Abs 10: Was passiert, wenn das vorgeschriebene Pflichtpraktikum fehlt? `befreit`: Der Schüler macht glaubhaft, dass es keine Stelle gab, oder weist nach, dass er unvorhersehbar oder unabwendbar verhindert war. Das hilft an der Höheren Lehranstalt für Pflege und Sozialbetreuung nicht.
    * @key 10009600/p25/abs8/satz1
    * @key 10009600/p25/abs8/satz2
    * @key 10009600/p25/abs8/satz3
    * @key 10009600/p25/abs8/satz4
    * @key 10009600/p25/abs8/satz5 -/
def praktikum (pflegeLehranstalt nachgewiesen befreit : Bool) : Praktikumsfolge :=
  if nachgewiesen then .keine
  else if pflegeLehranstalt then .schulbesuchEndet
  else if befreit then .keine
  else .keinAufstieg

/-! ### Schulbesuch im Ausland (Abs 9) -/

/-- § 25 Abs 9: Zählt der Schulbesuch im Ausland wie ein erfolgreicher in Österreich? Er muss nachgewiesen und fremdsprachig sein und mindestens fünf Monate, höchstens ein Jahr dauern. `bis`: letzter Tag.
    * @key 10009600/p25/abs9 -/
def auslandZaehlt (nachgewiesen fremdsprachig : Bool) (von bis : Datum) : Bool :=
  nachgewiesen && fremdsprachig && Datum.le (von.plusMonate 5) (bis.plusTage 1) && Datum.le (bis.plusTage 1) (von.plusJahre 1)

/-! ### Semestrierte Oberstufe (Abs 10 und 11) -/

/-- Ein Pflichtgegenstand über zwei Semester. „Negativ“ heißt: „Nicht genügend“ oder nicht beurteilt. -/
structure Semesterfach where
  negativImWinter : Bool
  negativImSommer : Bool
  inHoehererStufe : Bool
  /-- In einem Semesterzeugnis oder im Jahreszeugnis der vorigen Schulstufe schon negativ. -/
  vorigesJahrNegativ : Bool
  deriving DecidableEq, Repr

/-- Wie viele Beurteilungen im Fach negativ sind. -/
def Semesterfach.negative (f : Semesterfach) : Nat := f.negativImWinter.toNat + f.negativImSommer.toNat

/-- § 25 Abs 10: Steigt der Schüler der semestrierten Oberstufe auf? Ohne negative Beurteilung ja, mit einer oder zwei nur, wenn die betroffenen Fächer in einer höheren Stufe vorkommen und im Vorjahr nicht negativ waren. Bei zwei muss auch die Klassenkonferenz zustimmen. `schonEinmal`: Er ist schon einmal mit zwei negativen Beurteilungen aufgestiegen.
    * @key 10009600/p25/abs10/satz1
    * @key 10009600/p25/abs10/satz2
    * @key 10009600/p25/abs10/satz3
    * @key 10009600/p25/abs10/z1
    * @key 10009600/p25/abs10/z2/satz1 -/
def semestriert (fs : List Semesterfach) (konferenz : Wertung) (schonEinmal : Bool) : Wertung :=
  let betroffen := fs.filter (fun f => decide (0 < f.negative))
  let zahl := (fs.map Semesterfach.negative).sum
  let faecherErlaubt := betroffen.all fun f => f.inHoehererStufe && !f.vorigesJahrNegativ
  if zahl = 0 then .ja
  else if !faecherErlaubt || decide (2 < zahl) then .nein
  else if zahl = 1 then .ja
  else und konferenz (if schonEinmal then .offen else .ja)

/-- Die Grenze des Abs 11: je Fach höchstens eine negative Beurteilung, insgesamt höchstens zwei. -/
def innerhalbDerGrenze (negativeJeFach : List Nat) : Bool :=
  negativeJeFach.all (fun n => decide (n ≤ 1)) && decide (negativeJeFach.sum ≤ 2)

/-- § 25 Abs 11: Steigt der Schüler auf, wenn die Schule eine Festlegung nach § 36a Abs 1a getroffen hat? Je Fach zwei Zahlen: negative Beurteilungen in dieser und in der vorigen Schulstufe.
    * @key 10009600/p25/abs11 -/
def semestriertMitFestlegung (fs : List (Nat × Nat)) : Wertung :=
  if innerhalbDerGrenze (fs.map fun f => f.1 + f.2) then .ja
  else if innerhalbDerGrenze (fs.map (·.1)) then .offen
  else .nein

/-! ### Sätze -/

/-- **Volksschule:** Nach der ersten Klasse steigt jedes Kind auf, auch mit drei „Nicht genügend“, nach der zweiten auch mit einem. Mit zweien entscheidet dort die Schulkonferenz. -/
theorem volksschule_steigt_auf :
    volksschulanfang .erste false 3 .nein .nein = some .ja ∧ volksschulanfang .zweite false 1 .nein .nein = some .ja ∧
    volksschulanfang .zweite false 2 .ja .ja = some .ja ∧ volksschulanfang .zweite false 2 .nein .ja = some .nein ∧
    volksschulanfang .zweite false 2 .ja .nein = some .nein ∧ volksschulanfang .zweite false 2 .offen .ja = some .offen ∧
    volksschulanfang .erste true 0 .ja .ja = none := by decide

/-- Beispiel: Fünfer in Musik, sonst ein Fünfer in Mathematik wie im Vorjahr. -/
def beispielSonderschule : Zeugnis :=
  [pg "Deutsch" .genuegend, pg "Musik" .nichtGenuegend, { pg "Mathematik" .nichtGenuegend with ngImVorjahr := true }]

/-- **Sonderschule:** Beim Aufsteigen in die fünfte Stufe zählt Musik nicht. Der zweite Fünfer in Mathematik in Folge schadet nicht, wenn die Klassenkonferenz zustimmt. -/
theorem sonderschule_fuenfte_stufe :
    sonderschule true false beispielSonderschule true = .berechtigtMitEinemNG ∧ sonderschule false false beispielSonderschule true = .nichtBerechtigt ∧
    sonderschule true false beispielSonderschule false = .nichtBerechtigt ∧
    sonderschule true false (zaehltNichtFuerFuenfte.map fun n => pg n .nichtGenuegend) false = .erfolgreich ∧
    sonderschule true true [{ pg "Deutsch" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }] false = .berechtigtTrotzNGWiederholer := by decide

/-- **Fünfer im höheren Leistungsniveau:** Ist sonst alles positiv, steigt der Schüler auf. Mit zwei Fünfern in anderen Fächern nicht. Mit einem weiteren Fünfer, den die Klassenkonferenz verzeiht, ist es offen. -/
theorem hoeheres_niveau_schadet_nicht :
    fuenferImHoeherenNiveau ahs lauterGenuegend false = .ja ∧ fuenferImHoeherenNiveau ahs zweiFuenfer true = .nein ∧
    fuenferImHoeherenNiveau ahs einFuenfer true = .offen ∧ fuenferImHoeherenNiveau ahs einFuenfer false = .nein ∧
    fuenferImHoeherenNiveau ⟨.semestrierteOberstufe, false, false, .keiner⟩ lauterGenuegend false = .offen ∧
    fuenferImHoeherenNiveau ⟨.sekundar, true, false, .keiner⟩ [{ pg "Deutsch" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }] false = .offen := by decide

/-- **Förderbedarf:** An einer allgemeinen Schule genügt, dass das Aufsteigen für das Kind besser ist, auch mit mehreren Fünfern. -/
theorem foerderbedarf_steigt_auf :
    mitFoerderbedarf true .nein .ja = .ja ∧ mitFoerderbedarf true .nein .nein = .nein ∧ mitFoerderbedarf false .nein .ja = .nein ∧
    mitFoerderbedarf false .ja .nein = .ja ∧ mitFoerderbedarf true .nein .offen = .offen := by decide

/-- **Deutschförderung:** Nach dem Kurs mit lauter positiven Noten steigt der Schüler auf. Nach der Klasse oder mit einem Fünfer entscheidet die Konferenz. Muss er nach dem Test weiter in die Deutschförderklasse, ist beides offen. -/
theorem deutschfoerderung_aufsteigen :
    nachDeutschfoerderung .kurs lauterGenuegend .nein = .ja ∧ nachDeutschfoerderung .kurs einFuenfer .ja = .ja ∧
    nachDeutschfoerderung .kurs einFuenfer .nein = .nein ∧ nachDeutschfoerderung (.klasse .ordentlich) lauterGenuegend .nein = .nein ∧
    nachDeutschfoerderung (.klasse .foerderkurs) einFuenfer .ja = .ja ∧ nachDeutschfoerderung (.klasse .foerderklasse) lauterGenuegend .ja = .offen ∧
    nachDeutschfoerderung .kurs [⟨"Musik", none, false, true, false, false⟩] .nein = .nein ∧
    dieselbeStufe (.klasse .ordentlich) = .ja ∧ dieselbeStufe (.klasse .foerderkurs) = .ja ∧ dieselbeStufe (.klasse .foerderklasse) = .offen ∧ dieselbeStufe .kurs = .offen := by decide

/-- **Pflichtpraktikum:** Ohne Praktikum kein Aufsteigen, außer es gab keine Stelle. In der Pflegeausbildung endet der Schulbesuch auch dann. -/
theorem praktikum_fehlt :
    praktikum false false false = .keinAufstieg ∧ praktikum false false true = .keine ∧ praktikum false true false = .keine ∧
    praktikum true false false = .schulbesuchEndet ∧ praktikum true false true = .schulbesuchEndet ∧ praktikum true true false = .keine := by decide

/-- **Auslandsjahr:** Von 1. September 2026 bis 31. Jänner 2027 sind es fünf Monate, das reicht. Einen Tag kürzer reicht es nicht. Bis 31. August 2027 ist es ein Jahr, einen Tag länger ist es zu viel. -/
theorem auslandsjahr_zaehlt :
    auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = true ∧ auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 1, 30⟩ = false ∧
    auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ = true ∧ auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = false ∧
    auslandZaehlt false true ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = false ∧ auslandZaehlt true false ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = false := by decide +kernel

/-- Beispiel: ein Fach, das im Winter positiv und im Sommer negativ war, in einer höheren Stufe vorkommt und im Vorjahr positiv war. -/
def beispielSommerNegativ : Semesterfach := ⟨false, true, true, false⟩

/-- **Semestrierte Oberstufe:** Mit einem offenen Fach steigt man auf, mit zweien nur mit Zustimmung der Klassenkonferenz, mit dreien nicht. War das Fach schon im Vorjahr negativ oder kommt es nicht mehr vor, geht es auch mit einem nicht. -/
theorem semestriert_ein_oder_zwei :
    semestriert [⟨false, false, true, false⟩] .nein false = .ja ∧ semestriert [⟨false, false, false, true⟩] .nein false = .ja ∧
    semestriert [beispielSommerNegativ] .nein false = .ja ∧
    semestriert [beispielSommerNegativ, beispielSommerNegativ] .ja false = .ja ∧ semestriert [beispielSommerNegativ, beispielSommerNegativ] .nein false = .nein ∧
    semestriert [beispielSommerNegativ, beispielSommerNegativ] .ja true = .offen ∧ semestriert [⟨true, true, true, false⟩] .nein false = .nein ∧
    semestriert [⟨true, true, true, false⟩, beispielSommerNegativ] .ja false = .nein ∧
    semestriert [⟨true, false, true, true⟩] .ja false = .nein ∧ semestriert [⟨true, false, false, false⟩] .ja false = .nein := by decide

/-- **Schule mit Festlegung nach § 36a:** Je Fach höchstens eine, insgesamt höchstens zwei negative Beurteilungen. Eine Zustimmung der Klassenkonferenz ist nicht nötig. -/
theorem festlegung_hoechstens_zwei :
    semestriertMitFestlegung [(1, 0), (1, 0), (0, 0)] = .ja ∧ semestriertMitFestlegung [(1, 0), (1, 0), (1, 0)] = .nein ∧
    semestriertMitFestlegung [(2, 0)] = .nein ∧ semestriertMitFestlegung [(1, 1)] = .offen ∧ semestriertMitFestlegung [(1, 0), (0, 1)] = .ja ∧
    semestriertMitFestlegung [(1, 0), (1, 0), (0, 1)] = .offen := by decide

example : zaehltNichtFuerFuenfte = ["Musik", "Kunst und Gestaltung", "Technik und Design", "Ernährung und Haushalt", "Bewegung und Sport"] ∧
    semestriert [⟨false, false, false, true⟩, beispielSommerNegativ] .nein false = .ja ∧
    sonderschule false false [pg "Deutsch" .genuegend, { pg "Mathematik" .nichtGenuegend with inHoehererStufe := false }] true = .nichtBerechtigt := by decide

end AustrianLawLean.SchUG.AufsteigenSonderfaelle
