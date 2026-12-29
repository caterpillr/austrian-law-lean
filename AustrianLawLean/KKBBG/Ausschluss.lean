import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz: Ausschluss vom Besuch (§ 14a)

Wortlaut aus dem RIS (Gesetzesnummer 20000229), CC BY 4.0. § 14a Dokumentnummer LKT40021369, seit 1. September 2026.

§ 14a Abs 1: „Die Trägerin einer Kinderbildungs- und -betreuungseinrichtung darf im Einvernehmen mit der Leiterin und nach
schriftlicher Mahnung an die Erziehungsberechtigte ein Kind vom Besuch einer Kinderbildungs- und -betreuungseinrichtung
ausschließen, wenn a) aufgrund einer psychischen oder physischen Behinderung die Gefährdung anderer Kinder oder des Personals
oder eine schwerwiegende Störung der Bildungsarbeit zu befürchten ist, b) aufgrund anderer Gründe eine Gefährdung anderer
Kinder oder des Personals oder eine schwerwiegende Störung der Bildungsarbeit zu befürchten ist, c) die Erziehungsberechtigte
den Informationspflichten hinsichtlich der Gesundheit der Kinder, insbesondere bei ansteckenden Krankheiten, wiederholt nicht
nachkommt, oder d) die Erziehungsberechtigte die Elternbeiträge wiederholt nicht leistet.“

§ 14a Abs 2: „Die Trägerin der Kinderbildungs- und -betreuungseinrichtung hat im Einvernehmen mit der Leiterin und nach
schriftlicher Mahnung an die Erziehungsberechtigte aus den in Abs. 1 lit. a bis d genannten Gründen das Kind befristet vom
Besuch der Kinderbildungs- und -betreuungseinrichtung auszuschließen, wenn im konkreten Fall davon auszugehen ist, dass die
Ausschlussgründe nicht dauerhaft oder nachhaltig gegeben sind. Die Befristung hat maximal zwei Wochen zu betragen.“

§ 14a Abs 3: „Im verpflichtenden Kindergartenjahr ist aus den in Abs. 1 lit. b und c genannten Gründen nur ein befristeter
Ausschluss des Kindes vom Besuch des Kindergartens im Sinne des Abs. 2 und insgesamt höchstens im Ausmaß des zulässigen
Fernbleibens gemäß § 23 zulässig.“

§ 14a Abs 4: „Den Gemeinden steht im Falle des Ausschlusses eines Kindes vom Besuch des Kindergartens im verpflichtenden
Kindergartenjahr das Antragsrecht nach § 21 Abs. 3 zu.“

§ 14a Abs 5: „Die Trägerin der Kinderbildungs- und -betreuungseinrichtung hat die Landesregierung binnen drei Tagen über eine
schriftliche Mahnung nach Abs. 1 oder 2 unter Beifügung einer Begründung und der erforderlichen Unterlagen zu informieren.“

## Befunde

* **Ohne Mahnung kein Ausschluss.** Einvernehmen mit der Leiterin und schriftliche Mahnung sind in Abs 1 und 2 verlangt;
  fehlt eines, ist jeder Ausschluss unzulässig, auch wenn der Grund vorliegt (`ohne_mahnung`, `ohne_einvernehmen`).
* **Vorübergehende Gründe: nur befristet, dann aber verpflichtend.** Sind die Gründe nicht dauerhaft oder nachhaltig, muss
  befristet ausgeschlossen werden, höchstens zwei Wochen (`voruebergehend_befristet`).
* **Im Pflichtjahr bleibt der Ausschluss wegen Behinderung oder Elternbeiträgen nach Abs 3 unberührt.** Abs 3 beschränkt nur
  lit b und c. Ein dauerhafter Ausschluss wegen Behinderung (lit a) oder wegen nicht bezahlter Beiträge (lit d) ist danach
  durch Abs 3 nicht verboten (`pflichtjahr_beitraege_dauerhaft`).

## Geltungsbeginn

§ 14a in der Fassung LKT40021369 gilt seit 1. September 2026. Die Vorfassung LKT40015028 (9. Oktober 2020 bis 31. August 2026)
hat Abs 1 bis 4 gleich, Abs 5 verlangt dort nur die Information über den Ausschluss und nennt keine Frist. `ausschluss` gibt
für frühere Tage ab dem 9. Oktober 2020 dieselbe Antwort, davor `offen`.

## Lesart

* **„wiederholt“** (lit c und d) und **„zu befürchten“** (lit a und b) sind Wertungen.
* **„hat … befristet … auszuschließen“** (Abs 2): Bei nicht dauerhaften Gründen ist ein dauerhafter Ausschluss unzulässig.
* **Zwei Wochen:** 14 Kalendertage.
* **Zulässiges Fernbleiben** (Abs 3, § 23 Abs 3): Als Zahl nennt § 23 nur die fünf Wochen Urlaub (35 Kalendertage). Bis dahin
  ist die Summe der befristeten Ausschlüsse gedeckt, darüber `offen`, weil § 23 andere Gründe ohne Zahl zulässt. Ob schon
  verbrauchter Urlaub anzurechnen ist, sagt der Text nicht und ist nicht modelliert.
* **Drei Tage** (Abs 5): drei Kalendertage nach der Mahnung; ob das Ende an einem freien Tag verschoben wird, ist offen.

## Rechtsprechung

RIS-Suche nach dem Gesetzestitel ‚Kärntner Kinderbildungs- und -betreuungsgesetz‘ bei VwGH, LVwG und VfGH (29. 12. 2026):
keine Rechtssätze.
Ebenso ohne Treffer: die Abfragen nach den Normkürzeln ‚K-KBBG‘ und ‚K-KBG‘ bei VwGH, LVwG und VfGH (29. 12. 2026). Die Wortsuche ‚Kindergarten Ausschluss‘ (LVwG Kärnten, VwGH) ergab keine hier einschlägige Entscheidung
(zwei VwGH-Treffer nach Stichworten nicht einschlägig und nicht gelesen).

## Nicht modelliert

* Ob die Einrichtung in den Anwendungsbereich fällt (§ 1 Abs 3: etwa Praxiskindergärten, ganztägige Schulen, bloß stundenweise
  Betreuung): Die Funktionen setzen eine Einrichtung nach § 1 voraus.
* Das Antragsrecht der Gemeinde nach § 21 Abs 3 (Abs 4) außer als Hinweis, dass es den Ausschluss im Pflichtjahr voraussetzt
  (`gemeindeAntragsrecht`); das Verfahren des § 21 Abs 3 selbst steht in `KKBBG.Besuchsausnahmen`.
* Die Begründung und die Unterlagen der Meldung nach Abs 5.
* Ob ein Bildungs- und Betreuungsvertrag oder die Kinderbildungs- und -betreuungsordnung weitere Gründe vorsieht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14a K-KBBG (Kärnten): Ausschluss vom Besuch, befristet oder dauerhaft, Pflichtjahr, Meldung | `ausschluss`, `gesamtdauerGedeckt`, `meldungRechtzeitig`

namespace AustrianLawLean.KKBBG.Ausschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Erster Tag, für den der Wortlaut der Abs 1 bis 4 gelesen ist (LKT40015028). -/
def modellBeginn : Datum := ⟨2020, 10, 9⟩

/-- Die Gründe des § 14a Abs 1 lit a bis d. -/
inductive Grund where
  /-- Lit a: Behinderung mit befürchteter Gefährdung oder Störung. -/
  | behinderung
  /-- Lit b: andere Gründe mit befürchteter Gefährdung oder Störung. -/
  | andereGefaehrdung
  /-- Lit c: Informationspflichten zur Gesundheit wiederholt verletzt. -/
  | information
  /-- Lit d: Elternbeiträge wiederholt nicht geleistet. -/
  | beitraege
  deriving DecidableEq, Repr

/-- Die Lage vor einem Ausschluss. -/
structure Lage where
  grund : Grund
  /-- Liegt der Grund vor („zu befürchten“ bzw. „wiederholt“)? -/
  liegtVor : Wertung := .offen
  einvernehmenMitLeiterin : Bool
  schriftlicheMahnung : Bool
  /-- Ist der Grund dauerhaft oder nachhaltig gegeben? -/
  dauerhaft : Wertung := .offen
  /-- Besucht das Kind das verpflichtende Kindergartenjahr? -/
  pflichtjahr : Bool
  /-- Schon verhängte Kalendertage befristeten Ausschlusses in diesem Pflichtjahr. -/
  bisherigeTage : Nat

/-- Was die Trägerin darf oder muss. -/
inductive Folge where
  /-- Kein Ausschluss. -/
  | unzulaessig
  /-- Ausschluss ohne Befristung steht im Ermessen (Abs 1). -/
  | dauerhaftMoeglich
  /-- Es ist befristet auszuschließen, höchstens zwei Wochen (Abs 2). -/
  | befristetGeboten
  /-- Im Pflichtjahr wegen lit b oder c, die Gründe sind dauerhaft: Ein dauerhafter Ausschluss ist nicht zulässig (Abs 3). Ob
  trotzdem befristet ausgeschlossen werden darf, sagt der Text nicht, denn Abs 2 setzt nicht dauerhafte Gründe voraus. -/
  | pflichtjahrKeinDauerausschluss
  /-- Nicht feststellbar. -/
  | offen
  deriving DecidableEq, Repr

/-- Gründe, die Abs 3 im Pflichtjahr beschränkt (lit b und c). -/
def Grund.imPflichtjahrBeschraenkt : Grund → Bool
  | .andereGefaehrdung => true
  | .information => true
  | .behinderung => false
  | .beitraege => false

/-- § 14a Abs 3: Ist die Summe `tage` der befristeten Ausschlüsse (lit b, c) im Pflichtjahr vom zulässigen Fernbleiben
gedeckt? Bis fünf Wochen ja, darüber `offen` (Lesart; verbrauchter Urlaub wird nicht angerechnet). -/
def gesamtdauerGedeckt (tage : Nat) : Wertung := if tage ≤ 35 then .ja else .offen

/-- § 14a Abs 1 bis 3: Folge eines Ausschlussgrundes am Tag `stichtag`. Feststehende Mängel (Mahnung, Einvernehmen, Grund)
gehen offenen Wertungen vor. -/
def ausschluss (stichtag : Datum) (l : Lage) : Folge :=
  if Datum.lt stichtag modellBeginn then .offen
  else if !l.einvernehmenMitLeiterin || !l.schriftlicheMahnung || l.liegtVor == .nein then .unzulaessig
  else if l.liegtVor == .offen then .offen
  else match l.dauerhaft with
    | .nein => if l.pflichtjahr && l.grund.imPflichtjahrBeschraenkt && gesamtdauerGedeckt (l.bisherigeTage + 1) != .ja
        then .offen else .befristetGeboten
    | .ja => if l.pflichtjahr && l.grund.imPflichtjahrBeschraenkt then .pflichtjahrKeinDauerausschluss else .dauerhaftMoeglich
    | .offen => .offen

/-- § 14a Abs 2: höchste Befristung in Kalendertagen. -/
def befristungHoechstensTage : Nat := 14

/-- § 14a Abs 2 und 3: Ist eine (weitere) Befristung von `tage` Tagen zulässig? Mehr als zwei Wochen nie. `beschraenkt`: im
Pflichtjahr wegen lit b oder c; dann zählen die schon verhängten `bisherige` Tage mit, und über 35 Tage insgesamt ist `offen`. -/
def befristungZulaessig (beschraenkt : Bool) (bisherige tage : Nat) : Wertung :=
  if befristungHoechstensTage < tage then .nein
  else if beschraenkt then gesamtdauerGedeckt (bisherige + tage) else .ja

/-- § 14a Abs 4: Das Antragsrecht der Gemeinde besteht bei einem Ausschluss aus dem Kindergarten im Pflichtjahr. -/
def gemeindeAntragsrecht (ausgeschlossen kindergarten pflichtjahr : Bool) : Bool := ausgeschlossen && kindergarten && pflichtjahr

/-- § 14a Abs 5: Kommt die Information an die Landesregierung rechtzeitig (binnen drei Tagen nach der Mahnung)? Vor dem
1. September 2026 nennt der Text keine Frist: `offen`. Fällt das rechnerische Ende auf einen freien Tag, ist die Zeit bis zum
nächsten Werktag `offen`. -/
def meldungRechtzeitig (mahnung meldung : Datum) : Wertung :=
  if Datum.lt mahnung ⟨2026, 9, 1⟩ || meldung.jahr < 2000 || Datum.lt meldung mahnung then .offen
  else
    let ende := Datum.toTag mahnung + 3
    (Ende.aus ende (Regel.avg33.ende argKalender ende).spaet).rechtzeitig (Datum.toTag meldung)

/-! ## Sätze -/

/-- Ohne schriftliche Mahnung ist kein Ausschluss zulässig. -/
theorem ohne_mahnung (t : Datum) (l : Lage) (ht : Datum.lt t modellBeginn = false) (h : l.schriftlicheMahnung = false) :
    ausschluss t l = .unzulaessig := by
  simp [ausschluss, ht, h]

/-- Ohne Einvernehmen mit der Leiterin ist kein Ausschluss zulässig. -/
theorem ohne_einvernehmen (t : Datum) (l : Lage) (ht : Datum.lt t modellBeginn = false) (h : l.einvernehmenMitLeiterin = false) :
    ausschluss t l = .unzulaessig := by
  simp [ausschluss, ht, h]

/-- Außerhalb des Pflichtjahres muss bei feststehendem, nicht dauerhaftem Grund befristet ausgeschlossen werden, gleich welcher
Grund. -/
theorem voruebergehend_befristet (t : Datum) (l : Lage) (ht : Datum.lt t modellBeginn = false)
    (h1 : l.einvernehmenMitLeiterin = true) (h2 : l.schriftlicheMahnung = true) (h3 : l.liegtVor = .ja)
    (h4 : l.dauerhaft = .nein) (h5 : l.pflichtjahr = false) : ausschluss t l = .befristetGeboten := by
  simp [ausschluss, ht, h1, h2, h3, h4, h5]

/-- Ein dauerhafter Ausschluss wegen nicht geleisteter Beiträge ist auch im Pflichtjahr möglich (Abs 3 nennt lit d nicht). -/
theorem pflichtjahr_beitraege_dauerhaft :
    ausschluss ⟨2026, 10, 1⟩ ⟨.beitraege, .ja, true, true, .ja, true, 0⟩ = .dauerhaftMoeglich ∧
    ausschluss ⟨2026, 10, 1⟩ ⟨.information, .ja, true, true, .ja, true, 0⟩ = .pflichtjahrKeinDauerausschluss := by
  decide

/-! ## Beispiele -/

example : ausschluss ⟨2026, 10, 1⟩ ⟨.beitraege, .ja, true, false, .nein, false, 0⟩ = .unzulaessig :=
  ohne_mahnung _ _ (by decide) rfl
example : ausschluss ⟨2026, 10, 1⟩ ⟨.behinderung, .ja, false, true, .ja, false, 0⟩ = .unzulaessig :=
  ohne_einvernehmen _ _ (by decide) rfl
example : ausschluss ⟨2026, 10, 1⟩ ⟨.andereGefaehrdung, .ja, true, true, .nein, false, 0⟩ = .befristetGeboten :=
  voruebergehend_befristet _ _ (by decide) rfl rfl rfl rfl rfl
-- Pflichtjahr: bis 35 Tage Gesamtausschluss gedeckt, darüber offen (Abs 3).
example : ausschluss ⟨2026, 10, 1⟩ ⟨.andereGefaehrdung, .ja, true, true, .nein, true, 34⟩ = .befristetGeboten ∧
    ausschluss ⟨2026, 10, 1⟩ ⟨.andereGefaehrdung, .ja, true, true, .nein, true, 35⟩ = .offen := by decide
-- Pflichtjahr, lit a: Abs 3 nennt die Behinderung nicht.
example : ausschluss ⟨2026, 10, 1⟩ ⟨.behinderung, .ja, true, true, .ja, true, 100⟩ = .dauerhaftMoeglich := by decide
example : ausschluss ⟨2026, 10, 1⟩ ⟨.andereGefaehrdung, .nein, true, true, .offen, false, 0⟩ = .unzulaessig := by decide
example : ausschluss ⟨2026, 10, 1⟩ ⟨.andereGefaehrdung, .offen, true, true, .nein, false, 0⟩ = .offen := by decide
example : ausschluss ⟨2026, 10, 1⟩ ⟨.information, .ja, true, true, .offen, false, 0⟩ = .offen := by decide
example : ausschluss ⟨2020, 10, 8⟩ ⟨.beitraege, .ja, true, true, .ja, false, 0⟩ = .offen ∧
    ausschluss ⟨2020, 10, 9⟩ ⟨.beitraege, .ja, true, true, .ja, false, 0⟩ = .dauerhaftMoeglich := by decide
example : befristungZulaessig false 0 14 = .ja ∧ befristungZulaessig false 0 15 = .nein ∧
    befristungZulaessig true 21 14 = .ja ∧ befristungZulaessig true 34 14 = .offen ∧ befristungZulaessig false 34 14 = .ja := by decide
-- Gegenlesart zum Urlaub: Wäre ein schon verbrauchter Urlaub von 10 Tagen anzurechnen, wären 30 Tage nicht mehr gedeckt.
example : gesamtdauerGedeckt 30 = .ja ∧ gesamtdauerGedeckt (30 + 10) = .offen := by decide
example : gesamtdauerGedeckt 35 = .ja ∧ gesamtdauerGedeckt 36 = .offen := by decide
example : gemeindeAntragsrecht true true true = true ∧ gemeindeAntragsrecht true true false = false := by decide

-- Mahnung am Dienstag, 1. 9. 2026: drei Tage bis Freitag, 4. 9.; Samstag ist zu spät.
example : meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 4⟩ = .ja ∧ meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 5⟩ = .nein := by decide
-- Mahnung am Mittwoch, 2. 9. 2026: das rechnerische Ende ist Samstag, 5. 9.; bis Montag, 7. 9., offen.
example : meldungRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 7⟩ = .offen ∧ meldungRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 8⟩ = .nein := by decide
example : meldungRechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩ = .offen := by decide

end AustrianLawLean.KKBBG.Ausschluss
