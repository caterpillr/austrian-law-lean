import AustrianLawLean.FSG.Vorgezogen19
import AustrianLawLean.StVO.Alkohol

/-!
# Übungsfahrten mit privatem Begleiter (§ 122 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 122 (`NOR40251928`). Für L17 gilt der größte Teil davon mit (§ 19 Abs 2 FSG).

* **Mit Vater oder Mutter üben:** Das geht mit Bewilligung der Behörde. Der Antrag läuft über die Fahrschule. Theorie, Vorschulung und Grundschulung müssen dort schon erledigt sein.
* **Begleiter:** Er braucht den Führerschein für die Klasse seit mindestens sieben Jahren, muss die letzten drei Jahre gefahren sein, dem Fahrschüler nahestehen und darf kein Geld nehmen. Zwei Vormerkungen oder eine Strafe wegen eines schweren Delikts schließen ihn aus.
* **Alkohol:** höchstens 0,1 Promille, für beide.
* **Mitnehmen:** Bescheid und Lichtbildausweis, der Begleiter seinen Führerschein. Vorne und hinten am Auto sind die Tafeln „L“ und „Übungsfahrt“ nötig, oder die Tafel für L17.
* **1 000 km,** dann eine Beobachtungsfahrt und die Perfektionsschulung in der Fahrschule. Die Bewilligung gilt höchstens 18 Monate, und für denselben Führerschein gibt es sie nur einmal.
* **L17 unter 18:** Ist kein Begleiter erziehungsberechtigt, braucht die Fahrschule eine Zustimmungserklärung der Erziehungsberechtigten (§ 19 Abs 2 FSG).
* **Seit wann:** Die Fassung gilt seit 1. Mai 2023. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §122` 2 Treffer, beide gelesen; sie betreffen Strafen von Fahrschullehrern und nicht die Übungsfahrten. OGH und VfGH keine.

## Zweifel

* **„besonderen Naheverhältnis“:** Das Gesetz sagt nicht, ob Freunde oder Nachbarn genügen. Eingabe des Modells.
* **Klassen mit schwerem Anhänger (BE, CE):** Abs 1 spricht von einer „Lenkberechtigung für Kraftwagen“. Ob das auch Züge mit Anhänger meint, ist offen.
* **„nur einmal“:** Abs 3 erlaubt die Bewilligung „einem Bewerber um eine Lenkberechtigung nur einmal“. Ob das den Menschen oder das einzelne Verfahren meint, sagt er nicht. Wer früher für eine andere Klasse, als L17 oder in einem früheren Verfahren eine Bewilligung hatte, bekommt im Modell `offen`.
* **Fehlende Zustimmung bei L17:** Sie ist der Fahrschule vorzulegen. Unter den Voraussetzungen für die Bewilligung (§ 122 Abs 2) steht sie nicht. Ob die Behörde ohne sie bewilligen muss, ist daher `offen`.
* **Zweite Bewilligung mit ausländischem Führerschein:** Abs 3 erlaubt nur eine Bewilligung. Ob das auch für die eigene Bewilligung nach Abs 4 zählt, ist offen.
* **Letzter Tag der 18 Monate:** Ob eine Bewilligung „für nicht länger als 18 Monate“ am gleichnamigen Tag noch gelten darf oder am Tag davor enden muss, sagt das Gesetz nicht. Dieser eine Tag ist `offen` (`bescheidDauerErlaubt`), wie bei den Bewilligungen für ein Jahr (`KFG.Beladung.hoechstensEinJahr`). Es zählt ohnehin der Tag, der im Bescheid steht.
* **Drei Jahre Protokoll:** Das Gesetz sagt nicht, ab wann gerechnet wird. Das Modell rechnet ab der Abgabe in der Fahrschule.
* **Gurt:** Die Pflichten des Fahrlehrers gelten für den Begleiter nur bis § 114 Abs 4 Z 5 lit a. Die Pflicht, für den Gurt zu sorgen (Z 6), fehlt (`KFG.Schulfahrten`). Wer lenkt, muss sich trotzdem anschnallen.

## Nicht modelliert

* @nicht-modelliert 10011384/p122/abs3/satz3: Welche Auflagen die Behörde in den Bescheid schreibt.
* @nicht-modelliert 10011384/p122/abs5/satz4: Verordnung über die Ausbildung in der Fahrschule.
* @nicht-modelliert 10011384/p122/abs8/s1: Nach dem Entzug ist der Bescheid sofort abzugeben.
* Fahrten auf Privatgrund ohne öffentlichen Verkehr. Dort gilt § 122 nicht.
* Strafen (`KFG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 122 KFG: Übungsfahrten mit privatem Begleiter (Voraussetzungen, 18 Monate, 1 000 km, Papiere, L-Tafel, Alkohol, Entzug der Bewilligung) | `uebungsfahrt_begleiter_sieben_jahre`, `uebungsfahrt_bewerber`, `uebungsfahrt_l17_zustimmung`, `uebungsfahrt_unterwegs`, `uebungsfahrt_entzug`

namespace AustrianLawLean.KFG.Uebungsfahrten

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open FSG.Mindestalter (Klasse Ausnahmen mindestalter)
open StVO.Alkohol (Messung uebersteigt)

/-- Wofür man mit einem privaten Begleiter üben will. -/
inductive Art where
  /-- Übungsfahrten für den gewöhnlichen Führerschein (§ 122 KFG). -/
  | gewoehnlich
  /-- Ausbildungsfahrten für den vorgezogenen B-Führerschein (L17, § 19 FSG). -/
  | l17
  /-- Vorbereitung auf die praktische Prüfung mit einem Führerschein von außerhalb des EWR, der in Österreich nicht mehr gilt (§ 122 Abs 4 KFG). -/
  | auslaendischerSchein
  deriving DecidableEq, Repr

/-- § 122 Abs 1 Satz 1: Gibt es für die Klasse überhaupt Übungsfahrten? Nur für Kraftwagen, also Kraftfahrzeuge mit mindestens vier Rädern (§ 2 Abs 1 Z 3), auch Traktoren (Z 9). Zu Klassen mit schwerem Anhänger siehe Zweifel. L17 gibt es nur für B. -/
def klasseMoeglich (a : Art) (k : Klasse) : Wertung :=
  if a == .l17 then Wertung.ofBool (k == .B) else
  match k with
  | .B | .C1 | .C | .D1 | .D | .F => .ja
  | .AM | .A1 | .A2 | .A | .A_dreiraedrig => .nein
  | .BE | .C1E | .CE | .D1E | .DE => .offen

/-- Ob es schon einmal eine Bewilligung für Übungsfahrten gab. -/
inductive Frueher where
  | keine
  /-- Für dieselbe Lenkberechtigung, im selben Verfahren. -/
  | dieselbe
  /-- Für eine andere Klasse, als L17 statt gewöhnlich (oder umgekehrt) oder in einem früheren Verfahren. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer den Führerschein machen will. -/
structure Bewerber where
  geburt : Datum
  art : Art
  klasse : Klasse
  /-- Ausnahmen vom Mindestalter, etwa Lkw ab 18 oder Traktor in der Landwirtschaft ab 16 (`FSG.Mindestalter`). L17 steht in `art`. -/
  ausnahmen : Ausnahmen
  /-- Verkehrszuverlässig nach § 7 FSG. -/
  verkehrszuverlaessig : Wertung
  /-- Gesundheitlich geeignet nach § 8 FSG. -/
  gesund : Wertung
  /-- Theoretische Schulung, praktische Vorschulung und Grundschulung in der Fahrschule sind erledigt (bei L17: die Ausbildung nach § 19 Abs 4 Z 2 FSG). -/
  fahrschulteilFertig : Bool
  /-- Die theoretische Einweisung in der Fahrschule haben Bewerber und Begleiter gemeinsam besucht. -/
  einweisungMitBegleiter : Bool
  /-- Der Führerschein ist gerade entzogen. -/
  fuehrerscheinEntzogen : Bool
  schonBewilligt : Frueher
  /-- Die Erziehungsberechtigten haben der Fahrschule eine Zustimmungserklärung vorgelegt (zählt nur bei L17). -/
  zustimmung : Bool
  deriving DecidableEq, Repr

/-- § 122 Abs 2 Z 1 lit a: Ist der Bewerber alt genug? Höchstens sechs Monate dürfen auf das Mindestalter fehlen. Bei L17 geht es schon mit 15½ (§ 19 Abs 1 FSG).
    * @key 10011384/p122/abs2/z1/lita -/
def altGenug (b : Bewerber) (tag : Datum) : Wertung :=
  if b.art == .l17 then FSG.Vorgezogen19.ausbildungAlterErreicht b.geburt tag
  else FSG.Mindestalter6.vorVollendung b.geburt tag (mindestalter b.klasse { b.ausnahmen with l17 := false }) 6

/-- § 122 Abs 2 Z 1, Abs 3 und Abs 4: Erfüllt der Bewerber am `tag` die Voraussetzungen? Bei Abs 4 genügt die gemeinsame Einweisung.
    * @key 10011384/p122/abs2/z1/satz1
    * @key 10011384/p122/abs2/z1/litb
    * @key 10011384/p122/abs2/z1/litc
    * @key 10011384/p122/abs2/z1/litd
    * @key 10011384/p122/abs3/satz4
    * @key 10011384/p122/abs4/satz3 -/
def bewerberErfuellt (b : Bewerber) (tag : Datum) : Wertung :=
  let schulung := b.einweisungMitBegleiter && (b.fahrschulteilFertig || b.art == .auslaendischerSchein)
  Wertung.und (Wertung.ofBool (schulung && !b.fuehrerscheinEntzogen))
    (Wertung.und (altGenug b tag) (Wertung.und b.verkehrszuverlaessig b.gesund))

/-- Wer mitfahren will. -/
structure Begleiter where
  /-- Seit wann er die Lenkberechtigung für diese Klasse hat. `none`: Er hat keine. -/
  berechtigtSeit : Option Datum
  /-- Er hat in den drei Jahren vor dem Antrag Fahrzeuge dieser Klasse gelenkt. -/
  gelenktDreiJahre : Wertung
  /-- Er steht dem Bewerber besonders nahe (siehe Zweifel). -/
  naheverhaeltnis : Wertung
  /-- Er wurde in diesen drei Jahren wegen eines Delikts nach § 7 Abs 3 FSG bestraft, etwa wegen Alkohol ab 0,8 Promille am Steuer. -/
  schweresDelikt : Bool
  /-- Zahl seiner Vormerkungen im Führerscheinregister, die noch zählen. -/
  vormerkungen : Nat
  /-- Er ist erziehungsberechtigt für den Bewerber (zählt nur bei L17). -/
  erziehungsberechtigt : Bool
  deriving DecidableEq, Repr

/-- § 122 Abs 2 Z 2: Darf er am `tag` als Begleiter eingetragen werden?
    * @key 10011384/p122/abs2/z2/satz1
    * @key 10011384/p122/abs2/z2/lita
    * @key 10011384/p122/abs2/z2/litb
    * @key 10011384/p122/abs2/z2/litc
    * @key 10011384/p122/abs2/z2/litd -/
def begleiterErfuellt (g : Begleiter) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (g.berechtigtSeit.any (fun d => Datum.le (d.plusJahre 7) tag) && !g.schweresDelikt && decide (g.vormerkungen < 2)))
    (Wertung.und g.gelenktDreiJahre g.naheverhaeltnis)

/-- § 19 Abs 2 Satz 2 FSG: Ist bei L17 geklärt, dass die Erziehungsberechtigten einverstanden sind? Nötig nur, wenn der Bewerber minderjährig und kein Begleiter erziehungsberechtigt ist (`FSG.Vorgezogen19.zustimmungNoetig`). Fehlt die Zustimmung, ist das Ergebnis `offen` (siehe Zweifel). -/
def zustimmungGeklaert (b : Bewerber) (begleiter : List Begleiter) (tag : Datum) : Wertung :=
  if b.art != .l17 || b.zustimmung || FSG.Vorgezogen19.zustimmungNoetig b.geburt tag (begleiter.any (·.erziehungsberechtigt)) == .nein then .ja else .offen

/-- § 122 Abs 1, 2 und 3, bei L17 mit § 19 Abs 2 FSG: Muss die Behörde die Bewilligung erteilen? Im Antrag stehen ein oder zwei Begleiter. Für dieselbe Lenkberechtigung gibt es nach Abs 3 keine zweite Bewilligung. Bei einer anderen früheren Bewilligung und bei Abs 4 ist das offen.
    * @key 10011384/p122/abs1/satz4
    * @key 10011384/p122/abs2/satz1
    * @key 10011384/p122/abs4/satz1
    * @key 10012723/p19/abs2/satz1 -/
def bewilligen (b : Bewerber) (begleiter : List Begleiter) (tag : Datum) : Wertung :=
  let frueher : Wertung := match b.schonBewilligt with | .keine => .ja | .andere => .offen | .dieselbe => if b.art == .auslaendischerSchein then .offen else .nein
  if begleiter.isEmpty || 2 < begleiter.length then .nein else
  Wertung.und (Wertung.und (klasseMoeglich b.art b.klasse) (Wertung.und frueher (zustimmungGeklaert b begleiter tag)))
    (Wertung.und (bewerberErfuellt b tag) (begleiter.foldr (fun g w => Wertung.und (begleiterErfuellt g tag) w) .ja))

/-- § 122 Abs 3 Satz 1 und Abs 4 Satz 1: Bis wann darf die Bewilligung höchstens gelten? Im Bescheid kann ein früherer Tag stehen.
    * @key 10011384/p122/abs3/satz1 -/
def hoechstensBis (a : Art) (erteilt : Datum) : Datum := erteilt.plusMonate (if a == .auslaendischerSchein then 6 else 18)

/-- § 122 Abs 3 Satz 1 und Abs 4 Satz 1: Darf im Bescheid dieser letzte Tag stehen? Am gleichnamigen Tag ist es `offen` (siehe Zweifel). `none`: Das Ende liegt vor dem Beginn. -/
def bescheidDauerErlaubt (a : Art) (erteilt bis : Datum) : Option Wertung :=
  if Datum.lt bis erteilt then none else if Datum.lt bis (hoechstensBis a erteilt) then some .ja else if bis = hoechstensBis a erteilt then some .offen else some .nein

/-- Wo man den Antrag stellt. -/
inductive Antragsstelle where
  /-- In der eigenen Fahrschule. Es entscheidet die Behörde am Sitz der Fahrschule, nicht die am Wohnort. -/
  | eigeneFahrschule
  | jedeBehoerde
  deriving DecidableEq, Repr

/-- § 122 Abs 1 Satz 2 und 3, Abs 4 Satz 2: Wo stellt man den Antrag?
    * @key 10011384/p122/abs1/satz2
    * @key 10011384/p122/abs1/satz3
    * @key 10011384/p122/abs4/satz2 -/
def antragBei (a : Art) : Antragsstelle := if a == .auslaendischerSchein then .jedeBehoerde else .eigeneFahrschule

/-! ### Unterwegs -/

/-- Welche Tafel vorne und hinten am Auto ist. -/
inductive Tafel where
  /-- »L« weiß auf blau und dazu »Übungsfahrt«. -/
  | lUndUebungsfahrt
  /-- Die Tafel für Ausbildungsfahrten nach § 19 Abs 2 FSG (L17). -/
  | ausbildungsfahrt
  /-- Nur ein »L« ohne weitere Aufschrift. -/
  | nurL
  | keine
  deriving DecidableEq, Repr

/-- § 122 Abs 7: Ist das Auto richtig gekennzeichnet? Vorne und hinten. Bei L17 gilt § 19 Abs 2 FSG, dort nur die eigene Tafel.
    * @key 10011384/p122/abs7/satz1
    * @key 10011384/p122/abs7/satz2
    * @key 10012723/p19/abs2/satz5 -/
def richtigGekennzeichnet (a : Art) (vorne hinten : Tafel) : Bool :=
  let passt (t : Tafel) := t == .ausbildungsfahrt || (a != .l17 && t == .lUndUebungsfahrt)
  passt vorne && passt hinten

/-- Eine einzelne Fahrt. -/
structure Fahrt where
  art : Art
  tag : Datum
  /-- Letzter Tag, an dem die Bewilligung laut Bescheid gilt. `none`: keine Bewilligung. -/
  bewilligtBis : Option Datum
  /-- Der Begleiter steht im Bescheid und fährt mit. -/
  begleiterAusBescheid : Bool
  /-- Der Begleiter bekommt dafür Geld. -/
  begleiterBezahlt : Bool
  /-- Alle Auflagen und Beschränkungen aus dem Bescheid sind eingehalten. -/
  auflagenEingehalten : Bool
  alkoholLenker : Messung
  alkoholBegleiter : Messung
  /-- Der Bewerber hat Bescheid und amtlichen Lichtbildausweis mit. -/
  papiereLenker : Bool
  /-- Der Begleiter hat seinen Führerschein mit. -/
  papiereBegleiter : Bool
  /-- Das Fahrtenprotokoll wird geführt. Bei Abs 4 (ausländischer Führerschein) ist keines nötig. -/
  protokoll : Bool
  /-- Der Begleiter hat seine Lenkberechtigung noch. -/
  begleiterBerechtigt : Bool
  /-- Der Begleiter erfüllt seine Pflichten auf der Fahrt, etwa daneben zu sitzen und bei Gefahr einzugreifen (`KFG.Schulfahrten.hatPflicht`). -/
  begleiterPflichten : Bool
  tafelVorne : Tafel
  tafelHinten : Tafel
  deriving DecidableEq, Repr

/-- § 122 Abs 6 Satz 3: Höchstens 0,1 Promille (0,05 mg/l), beim Lenker und beim Begleiter.
    * @key 10011384/p122/abs6/satz3 -/
def alkoholInOrdnung (f : Fahrt) : Bool := !uebersteigt f.alkoholLenker .nullKommaEins && !uebersteigt f.alkoholBegleiter .nullKommaEins

/-- § 122 Abs 1 und 5 bis 8: Hält die Fahrt die Regeln über Übungsfahrten ein? Fahrkönnen und Verhalten im Verkehr prüft das Modell nicht.
    * @key 10011384/p122/abs1/satz1
    * @key 10011384/p122/abs1/satz5
    * @key 10011384/p122/abs3/satz2
    * @key 10011384/p122/abs6/satz1
    * @key 10011384/p122/abs8/satz1
    * @key 10012723/p19/abs2/satz3
    * @key 10012723/p19/abs2/satz4 -/
def fahrtRichtig (f : Fahrt) : Bool :=
  f.bewilligtBis.any (fun b => Datum.le f.tag b) && f.begleiterAusBescheid && !f.begleiterBezahlt && f.auflagenEingehalten && alkoholInOrdnung f && f.papiereLenker && f.papiereBegleiter &&
  (f.protokoll || f.art == .auslaendischerSchein) && f.begleiterBerechtigt && f.begleiterPflichten &&
  richtigGekennzeichnet f.art f.tafelVorne f.tafelHinten

/-! ### Weg zur Prüfung -/

/-- § 122 Abs 5 Satz 1 bis 3 und Abs 4 Satz 3: Ist die praktische Hauptschulung erledigt? Mindestens 1 000 km, danach eine Beobachtungsfahrt mit dem Begleiter und die Perfektionsschulung in der Fahrschule. Bei Abs 4 fällt das weg. Bei L17 gelten eigene Zahlen (`none`, siehe `FSG.Vorgezogen19`).
    * @key 10011384/p122/abs5/satz1
    * @key 10011384/p122/abs5/satz2
    * @key 10011384/p122/abs5/satz3 -/
def uebungsteilFertig (a : Art) (kilometer : Nat) (protokoll beobachtungsfahrt perfektionsschulung : Bool) : Option Bool :=
  match a with
  | .gewoehnlich => some (decide (1000 ≤ kilometer) && protokoll && beobachtungsfahrt && perfektionsschulung)
  | .auslaendischerSchein => some true
  | .l17 => none

/-- § 122 Abs 5 letzter Satz: Bis wann muss die Fahrschule das Fahrtenprotokoll mindestens aufheben? Gerechnet ab der Abgabe (siehe Zweifel).
    * @key 10011384/p122/abs5/satz5 -/
def protokollAufhebenBis (abgegeben : Datum) : Datum := abgegeben.plusJahre 3

/-! ### Entzug der Bewilligung -/

/-- Was bei den Übungsfahrten schiefgegangen ist. -/
structure Verstoesse where
  /-- Eine Voraussetzung für die Bewilligung ist weggefallen. -/
  voraussetzungWeg : Bool
  auflageVerletzt : Bool
  /-- Das Auto war nicht verkehrs- und betriebssicher. -/
  autoUnsicher : Bool
  /-- So oft war das Auto nicht richtig gekennzeichnet. -/
  ohneTafel : Nat
  /-- So oft fehlten Bescheid, Ausweis oder der Führerschein des Begleiters. -/
  ohnePapiere : Nat
  /-- Lenker oder Begleiter hatten mehr als 0,1 Promille. -/
  alkohol : Bool
  deriving DecidableEq, Repr

/-- § 122 Abs 8: Muss die Behörde die Bewilligung entziehen? Fehlende Tafeln und Papiere zählen erst ab dem zweiten Mal.
    * @key 10011384/p122/abs8/satz2
    * @key 10011384/p122/abs8/z1
    * @key 10011384/p122/abs8/z2
    * @key 10011384/p122/abs8/z3
    * @key 10011384/p122/abs8/z4
    * @key 10011384/p122/abs8/z5 -/
def entziehen (v : Verstoesse) : Bool :=
  v.voraussetzungWeg || v.auflageVerletzt || v.autoUnsicher || decide (2 ≤ v.ohneTafel) || decide (2 ≤ v.ohnePapiere) || v.alkohol

/-! ### Sätze -/

/-- Beispiel: Führerschein B seit 1. März 2020, fährt regelmäßig, Elternteil, unbestraft. -/
def mutter : Begleiter := ⟨some ⟨2020, 3, 1⟩, .ja, .ja, false, 0, true⟩

/-- **Begleiter:** sieben Jahre Führerschein, Fahrpraxis, Naheverhältnis, kein schweres Delikt, höchstens eine Vormerkung. -/
theorem uebungsfahrt_begleiter_sieben_jahre :
    begleiterErfuellt mutter ⟨2027, 2, 28⟩ = .nein ∧ begleiterErfuellt mutter ⟨2027, 3, 1⟩ = .ja ∧
    begleiterErfuellt { mutter with berechtigtSeit := none } ⟨2027, 3, 1⟩ = .nein ∧ begleiterErfuellt { mutter with gelenktDreiJahre := .nein } ⟨2027, 3, 1⟩ = .nein ∧
    begleiterErfuellt { mutter with naheverhaeltnis := .offen } ⟨2027, 3, 1⟩ = .offen ∧ begleiterErfuellt { mutter with schweresDelikt := true } ⟨2027, 3, 1⟩ = .nein ∧
    begleiterErfuellt { mutter with vormerkungen := 1 } ⟨2027, 3, 1⟩ = .ja ∧ begleiterErfuellt { mutter with vormerkungen := 2 } ⟨2027, 3, 1⟩ = .nein := by decide

/-- Beispiel: geboren am 10. Juni 2009, will den B-Führerschein, Fahrschulteil und Einweisung sind erledigt. -/
def kind : Bewerber := ⟨⟨2009, 6, 10⟩, .gewoehnlich, .B, {}, .ja, .ja, true, true, false, .keine, false⟩

/-- **Bewerber:** ab 17½ für B, als L17 ab 15½, und nur mit dem Fahrschulteil. Mit einem ausländischen Führerschein genügt die Einweisung. -/
theorem uebungsfahrt_bewerber :
    bewerberErfuellt kind ⟨2026, 12, 9⟩ = .nein ∧ bewerberErfuellt kind ⟨2026, 12, 10⟩ = .ja ∧
    bewerberErfuellt { kind with geburt := ⟨2011, 6, 10⟩ } ⟨2026, 12, 10⟩ = .nein ∧ bewerberErfuellt { kind with geburt := ⟨2011, 6, 10⟩, art := .l17 } ⟨2026, 12, 10⟩ = .ja ∧
    bewerberErfuellt { kind with fahrschulteilFertig := false } ⟨2026, 12, 10⟩ = .nein ∧ bewerberErfuellt { kind with fahrschulteilFertig := false, art := .auslaendischerSchein } ⟨2026, 12, 10⟩ = .ja ∧
    bewerberErfuellt { kind with einweisungMitBegleiter := false } ⟨2026, 12, 10⟩ = .nein ∧ bewerberErfuellt { kind with fuehrerscheinEntzogen := true } ⟨2026, 12, 10⟩ = .nein ∧
    bewerberErfuellt { kind with gesund := .offen } ⟨2026, 12, 10⟩ = .offen ∧ bewerberErfuellt { kind with verkehrszuverlaessig := .nein } ⟨2026, 12, 10⟩ = .nein ∧
    bewerberErfuellt { kind with klasse := .C } ⟨2027, 6, 10⟩ = .nein ∧ bewerberErfuellt { kind with klasse := .C, ausnahmen := { qualifikationCD := true } } ⟨2027, 6, 10⟩ = .ja ∧ bewerberErfuellt { kind with ausnahmen := { l17 := true } } ⟨2026, 12, 9⟩ = .nein := by decide

/-- **Bewilligung:** ein oder zwei Begleiter, und jeder muss passen. Für denselben Führerschein gibt es sie kein zweites Mal. Für Motorräder gibt es keine. -/
theorem uebungsfahrt_bewilligung :
    bewilligen kind [mutter] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen kind [mutter, mutter] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen kind [mutter, mutter, mutter] ⟨2027, 3, 1⟩ = .nein ∧ bewilligen kind [] ⟨2027, 3, 1⟩ = .nein ∧
    bewilligen kind [mutter, { mutter with vormerkungen := 2 }] ⟨2027, 3, 1⟩ = .nein ∧ bewilligen { kind with schonBewilligt := .dieselbe } [mutter] ⟨2027, 3, 1⟩ = .nein ∧ bewilligen { kind with schonBewilligt := .andere } [mutter] ⟨2027, 3, 1⟩ = .offen ∧
    bewilligen { kind with schonBewilligt := .dieselbe, art := .auslaendischerSchein } [mutter] ⟨2027, 3, 1⟩ = .offen ∧ bewilligen { kind with klasse := .A1 } [mutter] ⟨2027, 3, 1⟩ = .nein ∧
    bewilligen { kind with fahrschulteilFertig := false } [mutter] ⟨2027, 3, 1⟩ = .nein := by decide

/-- Beispiel: ein Onkel mit denselben Voraussetzungen, aber nicht erziehungsberechtigt. -/
def onkel : Begleiter := { mutter with erziehungsberechtigt := false }

/-- **L17 mit dem Onkel:** Unter 18 braucht es die Zustimmung der Erziehungsberechtigten, außer einer von ihnen begleitet mit. Ab 18 und bei gewöhnlichen Übungsfahrten verlangt § 19 FSG sie nicht. -/
theorem uebungsfahrt_l17_zustimmung :
    let l17 : Bewerber := { kind with geburt := ⟨2010, 6, 10⟩, art := .l17 }
    bewilligen l17 [onkel] ⟨2027, 3, 1⟩ = .offen ∧ bewilligen { l17 with zustimmung := true } [onkel] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen l17 [mutter] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen l17 [onkel, mutter] ⟨2027, 3, 1⟩ = .ja ∧
    bewilligen { l17 with geburt := ⟨2009, 3, 1⟩ } [onkel] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen { l17 with geburt := ⟨2009, 3, 2⟩ } [onkel] ⟨2027, 3, 1⟩ = .offen ∧ bewilligen { l17 with art := .gewoehnlich, geburt := ⟨2009, 6, 10⟩ } [onkel] ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- **Klassen:** Übungsfahrten gibt es für Auto, Lkw, Bus und Traktor, nicht für Moped und Motorrad. L17 gibt es nur für B. -/
theorem uebungsfahrt_klassen :
    [Klasse.B, .C1, .C, .D1, .D, .F].all (fun k => klasseMoeglich .gewoehnlich k == .ja) = true ∧ [Klasse.AM, .A1, .A2, .A, .A_dreiraedrig].all (fun k => klasseMoeglich .gewoehnlich k == .nein) = true ∧
    [Klasse.BE, .C1E, .CE, .D1E, .DE].all (fun k => klasseMoeglich .auslaendischerSchein k == .offen) = true ∧ klasseMoeglich .l17 .B = .ja ∧ klasseMoeglich .l17 .C = .nein := by decide

/-- **Dauer:** höchstens 18 Monate, mit ausländischem Führerschein höchstens sechs. Den Antrag stellt man in der Fahrschule. -/
theorem uebungsfahrt_achtzehn_monate :
    bescheidDauerErlaubt .gewoehnlich ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = some .ja ∧ bescheidDauerErlaubt .gewoehnlich ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = some .offen ∧ bescheidDauerErlaubt .gewoehnlich ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩ = some .nein ∧
    bescheidDauerErlaubt .auslaendischerSchein ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .nein ∧ bescheidDauerErlaubt .gewoehnlich ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧ bescheidDauerErlaubt .gewoehnlich ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    hoechstensBis .gewoehnlich ⟨2027, 3, 1⟩ = ⟨2028, 9, 1⟩ ∧ hoechstensBis .l17 ⟨2027, 3, 1⟩ = ⟨2028, 9, 1⟩ ∧ hoechstensBis .auslaendischerSchein ⟨2027, 3, 1⟩ = ⟨2027, 9, 1⟩ ∧
    antragBei .gewoehnlich = .eigeneFahrschule ∧ antragBei .l17 = .eigeneFahrschule ∧ antragBei .auslaendischerSchein = .jedeBehoerde := by decide

/-- Beispiel: eine Übungsfahrt, bei der alles stimmt. -/
def fahrtBeispiel : Fahrt :=
  ⟨.gewoehnlich, ⟨2027, 5, 1⟩, some ⟨2028, 9, 1⟩, true, false, true, .blut 0, .blut 0, true, true, true, true, true, .lUndUebungsfahrt, .lUndUebungsfahrt⟩

/-- **Unterwegs:** Begleiter aus dem Bescheid, unbezahlt, mit aufrechtem Führerschein, beide höchstens 0,1 Promille, beide mit Papieren, Fahrtenprotokoll, Tafeln vorne und hinten. -/
theorem uebungsfahrt_unterwegs :
    fahrtRichtig fahrtBeispiel = true ∧ fahrtRichtig { fahrtBeispiel with tag := ⟨2028, 9, 1⟩ } = true ∧ fahrtRichtig { fahrtBeispiel with tag := ⟨2028, 9, 2⟩ } = false ∧
    fahrtRichtig { fahrtBeispiel with bewilligtBis := none } = false ∧ fahrtRichtig { fahrtBeispiel with begleiterAusBescheid := false } = false ∧ fahrtRichtig { fahrtBeispiel with begleiterBezahlt := true } = false ∧
    fahrtRichtig { fahrtBeispiel with auflagenEingehalten := false } = false ∧ fahrtRichtig { fahrtBeispiel with papiereLenker := false } = false ∧ fahrtRichtig { fahrtBeispiel with papiereBegleiter := false } = false ∧
    fahrtRichtig { fahrtBeispiel with protokoll := false } = false ∧ fahrtRichtig { fahrtBeispiel with protokoll := false, art := .auslaendischerSchein } = true ∧ fahrtRichtig { fahrtBeispiel with begleiterBerechtigt := false } = false ∧ fahrtRichtig { fahrtBeispiel with begleiterPflichten := false } = false ∧
    fahrtRichtig { fahrtBeispiel with alkoholLenker := .blut 10, alkoholBegleiter := .atemluft 5 } = true ∧ fahrtRichtig { fahrtBeispiel with alkoholLenker := .blut 11 } = false ∧
    fahrtRichtig { fahrtBeispiel with alkoholBegleiter := .blut 11 } = false ∧ fahrtRichtig { fahrtBeispiel with alkoholBegleiter := .atemluft 6 } = false := by decide

/-- **Tafel:** Ein »L« allein genügt nicht, und eine Tafel nur hinten auch nicht. Die Tafel für L17 geht auch bei gewöhnlichen Übungsfahrten, umgekehrt nicht. -/
theorem uebungsfahrt_tafel :
    richtigGekennzeichnet .gewoehnlich .nurL .nurL = false ∧ richtigGekennzeichnet .gewoehnlich .keine .lUndUebungsfahrt = false ∧ richtigGekennzeichnet .gewoehnlich .lUndUebungsfahrt .keine = false ∧
    richtigGekennzeichnet .gewoehnlich .ausbildungsfahrt .ausbildungsfahrt = true ∧ richtigGekennzeichnet .l17 .ausbildungsfahrt .ausbildungsfahrt = true ∧ richtigGekennzeichnet .l17 .lUndUebungsfahrt .lUndUebungsfahrt = false ∧
    fahrtRichtig { fahrtBeispiel with tafelHinten := .nurL } = false ∧ fahrtRichtig { fahrtBeispiel with art := .l17 } = false := by decide

/-- **1 000 km** mit Protokoll, dann Beobachtungsfahrt und Perfektionsschulung. Das Protokoll bleibt drei Jahre in der Fahrschule. -/
theorem uebungsfahrt_tausend_kilometer :
    uebungsteilFertig .gewoehnlich 999 true true true = some false ∧ uebungsteilFertig .gewoehnlich 1000 true true true = some true ∧ uebungsteilFertig .gewoehnlich 1000 false true true = some false ∧
    uebungsteilFertig .gewoehnlich 1000 true false true = some false ∧ uebungsteilFertig .gewoehnlich 1000 true true false = some false ∧ uebungsteilFertig .auslaendischerSchein 0 false false false = some true ∧
    uebungsteilFertig .l17 3000 true true true = none ∧ protokollAufhebenBis ⟨2027, 12, 1⟩ = ⟨2030, 12, 1⟩ := by decide

/-- Beispiel: keine Verstöße. -/
def sauber : Verstoesse := ⟨false, false, false, 0, 0, false⟩

/-- **Entzug:** Einmal ohne Tafel oder ohne Papiere kostet die Bewilligung noch nicht, das zweite Mal schon. Alkohol, ein unsicheres Auto und eine verletzte Auflage reichen sofort. -/
theorem uebungsfahrt_entzug :
    entziehen sauber = false ∧ entziehen { sauber with ohneTafel := 1, ohnePapiere := 1 } = false ∧ entziehen { sauber with ohneTafel := 2 } = true ∧ entziehen { sauber with ohnePapiere := 2 } = true ∧
    entziehen { sauber with alkohol := true } = true ∧ entziehen { sauber with autoUnsicher := true } = true ∧ entziehen { sauber with auflageVerletzt := true } = true ∧ entziehen { sauber with voraussetzungWeg := true } = true := by decide

end AustrianLawLean.KFG.Uebungsfahrten
