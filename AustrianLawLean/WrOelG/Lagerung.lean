/-!
# Wiener Ölfeuerungsgesetz 2006: Heizöl-Lagerung außerhalb von Öllagerräumen (§ 9 Abs 1 und 2, § 10) und Übergang (§ 24 Abs 3 und 4)

Fassung: RIS, Landesrecht Wien, in Kraft am 2. Jänner 2027 (Gesetzesnummer 20000059). Dokumentnummern: § 9 (`LWI40001375`), § 10 (`LWI40001376`), § 24 (`LWI40001390`). § 9 und § 10 gelten in dieser Fassung seit 1. Jänner 2014.

Zitate (wörtlich, gekürzt mit […]):
* **§ 9 Abs 1 Satz 2** (`LWI40001375`): „In Gebäuden, die nicht nur der Lagerung von Öl dienen, dürfen nicht mehr als 100 000 l gelagert werden.“
* **§ 9 Abs 2 lit a Z 1** (`LWI40001375`): „bis zu einer Gesamtmenge von 60 l in Kanistern mit einem Inhalt von nicht mehr als jeweils 20 l;“
* **§ 9 Abs 2 lit a Z 2** (`LWI40001375`): „bis zu einer Gesamtmenge von 300 l in Lagerbehältern, die in einer Auffangwanne aufgestellt oder die doppelwandig mit Leckanzeigesystem ausgeführt sind;“
* **§ 10 Abs 1 lit a** (`LWI40001376`): „bei Mengen von 300 Liter bis 100.000 Liter bei Einhaltung eines Mindestabstandes von“, mit den Z 1 bis 3: „1 m zu öffnungslosen, brandabschnittsbildenden Wänden aus Baustoffen der Euroklasse des Brandverhaltens mindestens A2“, „5 m zu Öffnungen in Wänden gemäß Z 1“, „12 m zu sonstigen Wänden und zu brennbaren Lagerungen“.
* **§ 10 Abs 1 lit b** (`LWI40001376`): „bei Mengen über 100.000 Liter bis 200.000 Liter bei Einhaltung eines Mindestabstandes von“, mit den Z 1 bis 3: „5 m zu öffnungslosen, brandabschnittsbildenden Wänden“, „10 m zu Öffnungen in Wänden gemäß Z 1“, „25 m zu Wänden von Gebäuden in nicht brandabschnittsbildender Ausführung und zu brennbaren Lagerungen“.
* **§ 10 Abs 1 lit c** (`LWI40001376`): „in einer Menge von mehr als 200 000 l bei Einhaltung einer Schutzzone als frei zu haltender Bereich mit einer Breite von mindestens 25 m“.
* **§ 10 Abs 2** (`LWI40001376`): „Zu Nachbargrenzen hat im Fall des Abs. 1 lit. a der einzuhaltende Mindestabstand 12 m, im Fall des Abs. 1 lit. b und c 25 m zu betragen.“
* **§ 24 Abs 3** (`LWI40001390`): „Nach den bisher geltenden gesetzlichen Bestimmungen rechtmäßig bestehende Anlagen werden durch die Bestimmungen dieses Gesetzes nicht berührt; es finden jedoch auf diese die Bestimmungen des § 5 Abs. 2 bis 5, §§ 6 bis 8, § 16 Abs. 1, 3, 6 und 7, § 20 Abs. 4 und 5 sowie § 21 Anwendung.“
* **§ 24 Abs 4 Satz 1** (`LWI40001390`): „Im Falle einer Vergrößerung der Nennwärmeleistung oder der Lagermenge bei einer nach den bisher geltenden Bestimmungen rechtmäßig bestehenden Anlage sind die Bestimmungen dieses Gesetzes anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Rechtsprechung: keine gefunden (Suche nach dem Gesetzestitel, Vwgh, Lvwg, Vfgh; Stand 2. Jänner 2027).

## Geltungsbeginn

§ 25: Das Gesetz trat einen Monat nach seiner Kundmachung in Kraft. Die Funktionen geben die Fassung seit 1. Jänner 2014 wieder. Altfassungen sind nicht gelesen. Für Anlagen, die nach dem alten Recht rechtmäßig bestehen, verweist § 24 Abs 3 auf das Übergangsrecht: `altanlageNichtAnwendbar` trennt diesen Fall ab, und die Prüfung ist nur dann die dieses Gesetzes, wenn § 24 Abs 4 die Anwendung anordnet (Vergrößerung der Nennwärmeleistung oder der Lagermenge; ob eine andere Änderung genügt, sagt Abs 4 nicht, das Modell nimmt sie nicht an: Eingabe `vergroessert`).

## Rechtsprechung

Keine Rechtssätze zu den modellierten Stellen gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Ein Öllagerraum ist nicht in jedem Gebäude unbegrenzt.** Gebäude, die nicht nur der Lagerung von Öl dienen, fassen höchstens 100 000 l (§ 9 Abs 1 Satz 2). Ist das Gebäude nur der Ölspeicherung gewidmet, gibt der Satz keine Grenze; das Modell nennt die Grenze nur, wo die Eingabe `nurOellager` fehlt (`oellagerraumErgebnis`).
* **Innerhalb der Wohneinheit ist Kanister und Behälter je eine Grenze.** Sechzig Liter in Kanistern bis 20 Liter und 300 Liter in gesicherten Behältern stehen nebeneinander (`wohneinheitErgebnis`). Der Wortlaut sagt nicht, ob sich beide Mengen addieren; bei beiden zugleich ist das Ergebnis `nichtGeregelt`.
* **Die Abstände im Freien wachsen mit der Menge.** Bei 100 000 l endet die erste Klasse (1, 5 und 12 m), bei 100 001 l beginnt die zweite (5, 10 und 25 m). Unter 300 l sagt § 10 nichts (`mengenklasse` ist `none`).
* **Nachbargrenzen haben eigene Abstände.** 12 m in der ersten Klasse, 25 m in den übrigen (`nachbargrenzeM`).
* **Bei über 200 000 l ist die Schutzzone eine Fläche, kein Abstand zu einem bestimmten Objekt.** Das Modell prüft sie als Mindestabstand von 25 m zu jedem Objekt (Lesart: § 10 Abs 1 lit c nennt keinen Gegenstand; `aussenErgebnis`).
* **Bestehende Anlagen sind nach § 24 Abs 3 von §§ 9 und 10 frei**, außer bei Vergrößerung (§ 24 Abs 4). Das Modell liefert dann `altanlageNichtAnwendbar`, nie `zulaessig` (`altanlageErgebnis`).

Beispiele (jeweils beide Seiten der Grenze): 60 l und 61 l in Kanistern; 300 l und 299 l im Freien; 100 000 l und 100 001 l; 12 m und 11 m zur Nachbargrenze; 50 kW und 51 kW im Heizraum; 5 000 l und 5 001 l.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 9 Abs 2 lit c Z 6: Der Abstand von 2 m gilt ohne Abschirmwand, 60 cm nur mit einer raumhohen Abschirmwand von mindestens 30 Minuten; das Modell hält beides für eine Eingabe (`abschirmung30Min`).
* § 10 Abs 1 lit a und b: Ob ein Abstand nur zur Wand oder auch zu einer Öffnung in derselben Wand zählt, ist im Modell eine Eingabe (`Objekt`).

## Nicht modelliert

* § 2 (Begriffe: Öllagerraum, Heizraum, Heizöl, Flammpunkt) wird vorausgesetzt; die Eingaben sind die Tatsachen, die § 2 beschreibt.
* § 9 Abs 2 lit b Z 1 bis 8 und lit c Z 1 bis 6 sind Eingaben; die Bauausführung (Feuerwiderstand, Euroklassen) wird nicht geprüft.
* § 1 Abs 3 (Lagerungen bis 300 l in einer Wohn- oder Betriebseinheit: das Gesetz gilt dafür nur, soweit es ausdrücklich bestimmt).
* § 10 Abs 3 bis 5 (Aufstellung, Kunststoffbehälter, Auffangwanne) und § 11 bis § 21 (unterirdische Lager, Öllagerräume, Heizräume, Behälter, Leitungen, Brandschutz, Auflassung). Diese Paragraphen stehen in den Nachbarmodulen oder sind offen.
* § 24 Abs 4 Satz 2 (Änderungen mit Abnahmebefund) und § 24 Abs 2 (Umrüstung der Heizölart).
* § 24 Abs 1 (anhängige Verfahren) und § 24 Abs 5 (Frist von fünf Jahren für einwandige Behälter); beide Fristen sind keine Rechtsfolge, die das Modell rechnet.
* § 1 Abs 2 (Bauordnung für Wien gilt subsidiär) und § 23 (Strafbestimmungen; § 33a VStG findet keine Anwendung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9, 10 Wiener Ölfeuerungsgesetz 2006 (Lagerung außerhalb von Öllagerräumen) | `wohneinheitErgebnis`, `aussenErgebnis`, `altanlageErgebnis`

namespace AustrianLawLean.WrOelG.Lagerung

/-- Ergebnis einer Prüfung nach diesem Gesetz. `nichtGeregelt` heißt: das Gesetz sagt für den
Fall nichts, oder die Eingaben reichen nicht aus. Es heißt nie „erlaubt“. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig
  | nichtGeregelt
  | altanlageNichtAnwendbar
  deriving DecidableEq, Repr

/-- Beginn der hier modellierten Fassung von §§ 9 und 10 (1. Jänner 2014), als Datum JJJJMMTT.
@nicht-modelliert 20000059/p10@LWI40001376/abs3: Aufstellung gegen Brand, Verkehr und Schnee; die Eingaben reichen dafür nicht.
@nicht-modelliert 20000059/p10@LWI40001376/abs4: Kunststoffbehälter im Freien; die Eignung ist eine Tatsache, die das Modell nicht prüft.
@nicht-modelliert 20000059/p10@LWI40001376/abs5: Auffangwanne ohne Bodenablauf und Fassungsvermögen; ohne Auffangwanne bleibt § 10 Abs 5 Satz 2 unberücksichtigt.
@nicht-modelliert 20000059/p24@LWI40001390/abs1: anhängige Verfahren vor dem Inkrafttreten.
@nicht-modelliert 20000059/p24@LWI40001390/abs2: Umrüstung der Heizölart innerhalb von zwei Jahren.
@nicht-modelliert 20000059/p24@LWI40001390/abs5: Frist von fünf Jahren für einwandige Behälter und Rohrleitungen. -/
def fassungBeginn : Nat := 20140101

/-- § 9 Abs 2 lit a Z 1: in einer Wohn- oder Betriebseinheit Kanister bis 60 l insgesamt, je Kanister höchstens 20 l. -/
def kanisterOk (gesamtLiter jeKanisterLiter : Nat) : Bool :=
  decide (gesamtLiter ≤ 60 ∧ jeKanisterLiter ≤ 20)

/-- § 9 Abs 2 lit a Z 2: in einer Wohn- oder Betriebseinheit bis 300 l in Behältern, die in einer Auffangwanne stehen oder doppelwandig mit Leckanzeige sind. -/
def behaelterOk (gesamtLiter : Nat) (geschuetzt : Bool) : Bool :=
  decide (gesamtLiter ≤ 300) && geschuetzt

/-- Eingaben für die Lagerung in einer Wohn- oder Betriebseinheit (§ 9 Abs 2 lit a). Alle Felder sind Pflicht. -/
structure Wohneinheit where
  fluchtwegOderBalkon : Bool
  kanisterLiter : Nat
  jeKanisterLiter : Nat
  behaelterLiter : Nat
  behaelterGeschuetzt : Bool

/-- @key 20000059/p9@LWI40001375/abs2
§ 9 Abs 2 lit a: Außerhalb von Öllagerräumen, aber in der Wohn- oder Betriebseinheit.
Fluchtweg und offener Balkon sind ausgeschlossen. Nur Kanister oder nur Behälter entscheiden nach ihrer Grenze.
Beides zugleich: das Gesetz sagt nicht, ob die Mengen sich addieren (Lesart: `nichtGeregelt`). -/
def wohneinheitErgebnis (x : Wohneinheit) : Ergebnis :=
  if x.fluchtwegOderBalkon then .unzulaessig
  else if x.kanisterLiter > 0 && x.behaelterLiter > 0 then .nichtGeregelt
  else if x.behaelterLiter > 0 then
    if behaelterOk x.behaelterLiter x.behaelterGeschuetzt then .zulaessig else .unzulaessig
  else
    if kanisterOk x.kanisterLiter x.jeKanisterLiter then .zulaessig else .unzulaessig

/-- Eingaben für einen Raum (§ 9 Abs 2 lit b), alle acht Bedingungen als Pflichtfelder. -/
structure Raum where
  liter : Nat
  kellerOderErsteZweiHauptgeschosse : Bool
  keinAufenthaltsraum : Bool
  nichtUnterStiegeOderFluchtweg : Bool
  waendeDeckenFussbodenFeuerhemmend : Bool
  tuerenFeuerhemmend : Bool
  keineLeichtBrennbarenMaterialien : Bool
  keineWasserGasZaehlerOderRauchfangtueren : Bool
  auffangwanneOderDoppelwand : Bool

/-- § 9 Abs 2 lit b: Raum bis 1 000 l, wenn die acht Bedingungen Z 1 bis 8 erfüllt sind. -/
def raumOk (x : Raum) : Bool :=
  decide (x.liter ≤ 1000) && x.kellerOderErsteZweiHauptgeschosse && x.keinAufenthaltsraum
    && x.nichtUnterStiegeOderFluchtweg && x.waendeDeckenFussbodenFeuerhemmend && x.tuerenFeuerhemmend
    && x.keineLeichtBrennbarenMaterialien && x.keineWasserGasZaehlerOderRauchfangtueren
    && x.auffangwanneOderDoppelwand

/-- Eingaben für einen Heizraum (§ 9 Abs 2 lit c), alle sechs Bedingungen als Pflichtfelder. -/
structure Heizraum where
  liter : Nat
  erdOderKellergeschoss : Bool
  keinZugangZuAnderenRaeumen : Bool
  einstrangsystem : Bool
  nennwaermeKW : Nat
  aussenStahlblechOderGleichwertig : Bool
  fuellstelle : Bool
  abstandCm : Nat
  abschirmung30Min : Bool

/-- § 9 Abs 2 lit c: Heizraum bis 5 000 l. Die Nennwärmeleistung aller Feuerstätten im Heizraum
ist höchstens 50 kW; der waagrechte Abstand zwischen Feuerstätte und Behälter ist mindestens 2 m,
mit raumhoher Abschirmwand (30 Minuten) mindestens 60 cm. -/
def heizraumOk (x : Heizraum) : Bool :=
  decide (x.liter ≤ 5000) && x.erdOderKellergeschoss && x.keinZugangZuAnderenRaeumen
    && x.einstrangsystem && decide (x.nennwaermeKW ≤ 50) && x.aussenStahlblechOderGleichwertig
    && x.fuellstelle
    && (if x.abschirmung30Min then decide (60 ≤ x.abstandCm) else decide (200 ≤ x.abstandCm))

/-- @key 20000059/p9@LWI40001375/abs2
Lagerung in einem Raum nach § 9 Abs 2 lit b. -/
def raumErgebnis (x : Raum) : Ergebnis :=
  if raumOk x then .zulaessig else .unzulaessig

/-- @key 20000059/p9@LWI40001375/abs2
Lagerung in einem Heizraum nach § 9 Abs 2 lit c. -/
def heizraumErgebnis (x : Heizraum) : Ergebnis :=
  if heizraumOk x then .zulaessig else .unzulaessig

/-- § 9 Abs 1 und 2 lit a am Stichtag (Datum JJJJMMTT, etwa Beginn der Lagerung): vor dem 1. Jänner 2014 `none`, weil
diese Fassung dort nicht galt. Ältere Fassungen sind nicht gelesen. -/
def wohneinheitAm (stichtag : Nat) (x : Wohneinheit) : Option Ergebnis :=
  if stichtag < fassungBeginn then none else some (wohneinheitErgebnis x)

/-- @key 20000059/p9@LWI40001375/abs1
§ 9 Abs 1: innerhalb von Gebäuden nur in Öllagerräumen, sonst höchstens 100 000 l in Gebäuden, die nicht nur der Öllagerung dienen. -/
def oellagerraumErgebnis (liter : Nat) (nurOellager : Bool) : Ergebnis :=
  if nurOellager || decide (liter ≤ 100000) then .zulaessig else .unzulaessig

/-- Mengenklassen des § 10 Abs 1 für die Lagerung im Freien. `none` unter 300 l: § 10 sagt dort nichts. -/
inductive Mengenklasse where
  | a
  | b
  | c
  deriving DecidableEq, Repr

/-- Einordnung der Menge: 300 bis 100 000 l (a), über 100 000 bis 200 000 l (b), über 200 000 l (c). -/
def mengenklasse (liter : Nat) : Option Mengenklasse :=
  if liter < 300 then none
  else if liter ≤ 100000 then some .a
  else if liter ≤ 200000 then some .b
  else some .c

/-- Objekte, zu denen § 10 Abs 1 lit a und b einen Mindestabstand nennt. -/
inductive Objekt where
  | wandOeffnungslos
  | wandMitOeffnung
  | sonstigesOderBrennbar
  deriving DecidableEq, Repr

/-- Mindestabstand in Metern zu einem Objekt (§ 10 Abs 1 lit a und b). Klasse c hat keinen Abstand zu
einzelnen Objekten, sondern die Schutzzone (`schutzzoneM`). -/
def abstandM : Mengenklasse → Objekt → Option Nat
  | .a, .wandOeffnungslos => some 1
  | .a, .wandMitOeffnung => some 5
  | .a, .sonstigesOderBrennbar => some 12
  | .b, .wandOeffnungslos => some 5
  | .b, .wandMitOeffnung => some 10
  | .b, .sonstigesOderBrennbar => some 25
  | .c, _ => none

/-- Schutzzone der Klasse c (§ 10 Abs 1 lit c), gemessen von der Begrenzung der Auffangwanne. -/
def schutzzoneM : Nat := 25

/-- @key 20000059/p10@LWI40001376/abs2
Nachbargrenze (§ 10 Abs 2): 12 m in Klasse a, 25 m in b und c. -/
def nachbargrenzeM : Mengenklasse → Nat
  | .a => 12
  | .b => 25
  | .c => 25

/-- Eingaben für die Lagerung im Freien (§ 10). Der Abstand wird von der Auffangwanne bzw. der Außenwand gemessen. -/
structure Aussen where
  liter : Nat
  industriegebietOderLagerplatz : Bool
  objekt : Objekt
  abstandM : Nat

/-- @key 20000059/p10@LWI40001376/abs1
§ 10 Abs 1: im Industriegebiet, auf Lagerplätzen oder Ländeflächen, mit dem Mindestabstand zum Objekt.
Klasse c: Lesart, die Schutzzone gilt gegenüber jedem Objekt. Unter 300 l: `nichtGeregelt`. -/
def aussenErgebnis (x : Aussen) : Ergebnis :=
  match mengenklasse x.liter with
  | none => .nichtGeregelt
  | some k =>
    if !x.industriegebietOderLagerplatz then .unzulaessig
    else match k with
      | .c => if decide (schutzzoneM ≤ x.abstandM) then .zulaessig else .unzulaessig
      | _ => match abstandM k x.objekt with
        | some d => if decide (d ≤ x.abstandM) then .zulaessig else .unzulaessig
        | none => .nichtGeregelt

/-- § 10 am Stichtag (Datum JJJJMMTT): vor dem 1. Jänner 2014 `none`. -/
def aussenAm (stichtag : Nat) (x : Aussen) : Option Ergebnis :=
  if stichtag < fassungBeginn then none else some (aussenErgebnis x)

/-- @key 20000059/p24@LWI40001390/abs3
@key 20000059/p24@LWI40001390/abs4
§ 24 Abs 3 und 4: Eine rechtmäßig bestehende Anlage fällt nicht unter §§ 9 und 10, außer bei Vergrößerung.
Sonst gibt die Funktion die Prüfung nach §§ 9 und 10 nicht ab: `none`. -/
def altanlageErgebnis (altRechtmaessig vergroessert : Bool) : Option Ergebnis :=
  if altRechtmaessig && !vergroessert then some .altanlageNichtAnwendbar else none

/-! ## Beispiele und Sätze -/

example : wohneinheitErgebnis ⟨false, 60, 20, 0, false⟩ = .zulaessig := by decide
example : wohneinheitErgebnis ⟨false, 61, 20, 0, false⟩ = .unzulaessig := by decide
example : wohneinheitErgebnis ⟨false, 30, 21, 0, false⟩ = .unzulaessig := by decide
example : wohneinheitErgebnis ⟨false, 0, 0, 300, true⟩ = .zulaessig := by decide
example : wohneinheitErgebnis ⟨false, 0, 0, 300, false⟩ = .unzulaessig := by decide
example : wohneinheitErgebnis ⟨true, 10, 10, 0, false⟩ = .unzulaessig := by decide
example : wohneinheitErgebnis ⟨false, 10, 10, 200, true⟩ = .nichtGeregelt := by decide

example : mengenklasse 299 = none := by decide
example : mengenklasse 300 = some .a := by decide
example : mengenklasse 100000 = some .a := by decide
example : mengenklasse 100001 = some .b := by decide
example : mengenklasse 200001 = some .c := by decide

example : aussenErgebnis ⟨100000, true, .wandOeffnungslos, 1⟩ = .zulaessig := by decide
example : aussenErgebnis ⟨100000, true, .wandOeffnungslos, 0⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨100001, true, .wandOeffnungslos, 4⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨100001, true, .wandOeffnungslos, 5⟩ = .zulaessig := by decide
example : aussenErgebnis ⟨100000, false, .wandOeffnungslos, 100⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨299, true, .sonstigesOderBrennbar, 0⟩ = .nichtGeregelt := by decide
example : aussenErgebnis ⟨250000, true, .sonstigesOderBrennbar, 24⟩ = .unzulaessig := by decide
example : aussenErgebnis ⟨250000, true, .sonstigesOderBrennbar, 25⟩ = .zulaessig := by decide

example : nachbargrenzeM .a = 12 ∧ nachbargrenzeM .b = 25 := by decide

example : heizraumErgebnis ⟨5000, true, true, true, 50, true, true, 200, false⟩ = .zulaessig := by decide
example : heizraumErgebnis ⟨5001, true, true, true, 50, true, true, 200, false⟩ = .unzulaessig := by decide
example : heizraumErgebnis ⟨5000, true, true, true, 51, true, true, 200, false⟩ = .unzulaessig := by decide
example : heizraumErgebnis ⟨5000, true, true, true, 50, true, true, 60, true⟩ = .zulaessig := by decide
example : heizraumErgebnis ⟨5000, true, true, true, 50, true, true, 59, true⟩ = .unzulaessig := by decide

example : oellagerraumErgebnis 150000 false = .unzulaessig := by decide
example : oellagerraumErgebnis 150000 true = .zulaessig := by decide

example : altanlageErgebnis true false = some .altanlageNichtAnwendbar := by decide
example : altanlageErgebnis true true = none := by decide

/-- Nichts im Ergebnis heißt „erlaubt“, wo das Gesetz schweigt: Unter 300 l im Freien kommt nie `zulaessig` heraus. -/
theorem freie_lagerung_unter_300_nicht_geregelt (x : Aussen) (h : x.liter < 300) :
    aussenErgebnis x = .nichtGeregelt := by
  unfold aussenErgebnis mengenklasse
  simp [h]

/-- Eine bestehende Anlage ohne Vergrößerung wird nie nach §§ 9 und 10 als zulässig oder unzulässig ausgegeben. -/
theorem altanlage_keine_pruefung (vergroessert : Bool) :
    altanlageErgebnis true vergroessert ≠ some .zulaessig ∧ altanlageErgebnis true vergroessert ≠ some .unzulaessig := by
  cases vergroessert <;> decide

example : Ergebnis.zulaessig ≠ Ergebnis.nichtGeregelt := by decide

example : wohneinheitAm 20131231 ⟨false, 0, 0, 0, false⟩ = none := by decide
example : wohneinheitAm 20140101 ⟨false, 0, 0, 0, false⟩ = some .zulaessig := by decide
example : aussenAm 20131231 ⟨150000, true, .wandOeffnungslos, 5⟩ = none := by decide
example : aussenAm 20140101 ⟨150000, true, .wandOeffnungslos, 5⟩ = some .zulaessig := by decide
example : raumErgebnis ⟨1000, true, true, true, true, true, true, true, true⟩ = .zulaessig := by decide
example : raumErgebnis ⟨1001, true, true, true, true, true, true, true, true⟩ = .unzulaessig := by decide
example : raumErgebnis ⟨1000, true, true, true, true, true, true, true, false⟩ = .unzulaessig := by decide

end AustrianLawLean.WrOelG.Lagerung
