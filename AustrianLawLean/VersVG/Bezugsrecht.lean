import AustrianLawLean.VersVG.Leben

/-!
# Lebensversicherung: Wer das Geld bekommt (§§ 166 bis 168, 177, 177a VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 166 (`NOR12026604`), § 167 (`NOR40200795`, bis 24. April 2018 `NOR12026605`), § 168 (`NOR12026606`), § 177 (`NOR40119970`, bis Juli 2010 `NOR12026615`), § 177a (`NOR12026616`).

* **Der Kunde bestimmt, wer das Geld bekommt,** und kann das im Zweifel jederzeit ändern. Der Versicherer muss nicht zustimmen, aber davon erfahren.
* **Vor dem Todesfall** hat der Bezugsberechtigte im Zweifel noch kein Recht. Stirbt er vor dem Versicherungsfall, erben seine Erben nichts daraus. Anders bei einer unwiderruflichen Bezeichnung.
* **Mehrere Bezugsberechtigte** ohne genannte Anteile teilen gleich. Fällt einer weg, bekommen die anderen seinen Teil.
* **„An die Erben“:** Das sind im Zweifel alle, die beim Tod als Erben berufen sind, nach ihren Erbteilen, auch wer die Erbschaft ausschlägt. Der Staat bekommt nichts.
* **Niemand berechtigt:** Dann gehört der Anspruch dem Kunden oder fällt in seinen Nachlass.
* **Pfändung oder Insolvenz des Kunden:** Der namentlich genannte Bezugsberechtigte kann den Vertrag binnen eines Monats übernehmen, wenn der Kunde zustimmt. Er zahlt den Gläubigern höchstens, was der Kunde bei einer Kündigung bekäme. Ist niemand namentlich genannt, können das Ehepartner, eingetragene Partner und Kinder.

## Rechtsprechung

Abfrage wie in `VersVG.Leben`.

* **OGH RS0080835** (`ECLI:AT:OGH0002:1986:RS0080835`): Unwiderruflich ist eine Begünstigung nur, wenn das »ausdrücklich vereinbart« ist.
* **OGH RS0013943** (`ECLI:AT:OGH0002:1979:RS0013943`), **RS0080839** (`ECLI:AT:OGH0002:1979:RS0080839`): Der Kunde übt sein Recht gegenüber dem Versicherer aus. Das geht »auch mündlich«.
* **OGH RS0080995** (`ECLI:AT:OGH0002:1984:RS0080995`): Für den Versicherer zählt nur die Begünstigung, die ihm mitgeteilt wurde. Streiten mehrere um das Geld, zählt, was sie mit dem Kunden vereinbart haben, auch wenn das der Mitteilung widerspricht. Auch ein Testament kann die Begünstigung begründen, ändern oder widerrufen.
* **OGH RS0007837** (`ECLI:AT:OGH0002:1976:RS0007837`), **RS0112822** (`ECLI:AT:OGH0002:1999:RS0112822`): Vor dem Versicherungsfall ist das Recht noch nicht erworben, es besteht »nur ein Anwartschaftsrecht, das unvererblich ist«. Bei einer unwiderruflichen Begünstigung wird das Recht schon vorher erworben und ist vererblich.
* **OGH RS0112824** (`ECLI:AT:OGH0002:1999:RS0112824`): Sterben Kunde und Bezugsberechtigter gleichzeitig, fällt das Geld in den Nachlass des Kunden.
* **OGH 2 Ob 73/20d** (`ECLI:AT:OGH0002:2021:E131099`), **RS0133526** (`ECLI:AT:OGH0002:2021:RS0133526`): „Die Erben“ sind bezugsberechtigt, auch wenn ihnen die Verlassenschaft nie eingeantwortet wird, etwa weil sie überschuldet war.
* **OGH 7 Ob 52/20b** (`ECLI:AT:OGH0002:2020:0070OB00052.20B.0916.000`): Geschiedene hatten sich vor Gericht geeinigt, dass die Versicherung dem Kunden allein gehört. Das war ein wirksamer Widerruf, auch wenn der Versicherer nichts davon wusste. Die Mitteilung schützt nur ihn vor doppelter Zahlung. Ob eine Begünstigung schon durch die Scheidung wegfällt wie ein Testament (§ 725 ABGB), ließ der OGH ausdrücklich offen.
* **BGH, im RIS als RS0104022** (`ECLI:AT:AUSL000:1975:RS0104022`), deutsches Recht: Ist der Ehepartner als Bezugsberechtigter genannt, endet das »nicht ohne weiteres« mit der Scheidung.
* **OGH RS0080565** (`ECLI:AT:OGH0002:1986:RS0080565`): Ein Pfandgläubiger geht dem Bezugsberechtigten vor, bis zur Höhe seiner Forderung.
* **OGH RS0004115** (`ECLI:AT:OGH0002:1986:RS0004115`), **RS0080836** (`ECLI:AT:OGH0002:1986:RS0080836`): Gläubiger können die Rechte aus dem Vertrag trotz eines Bezugsberechtigten pfänden. Hat der betreibende Gläubiger die Begünstigung bis zum Tod des Kunden nicht widerrufen, bekommt der Bezugsberechtigte das Geld ohne Abzug.
* **OGH RS0114167** (`ECLI:AT:OGH0002:2000:RS0114167`): Kündigt der Kunde oder sein Insolvenzverwalter, liegt darin grundsätzlich auch der Widerruf einer widerruflichen Begünstigung. Erklärt der Insolvenzverwalter nur, dass der Vertrag weiterläuft, bleibt sie (**RS0114165**, `ECLI:AT:OGH0002:2000:RS0114165`).
* **OGH RS0114166** (`ECLI:AT:OGH0002:2000:RS0114166`): In der Insolvenz läuft der Monat ab der Eröffnung. Zustimmen muss der Kunde selbst, »nicht vom Masseverwalter« ist die Zustimmung auszuüben.

## Befunde

* **Alte Bezeichnung, neues Leben** (`versvg_bezugsrecht_trennung`): Der Versicherer zahlt meist an die Person, die ihm genannt wurde, auch nach einer Trennung. Ob sie das Geld nach einer Scheidung behalten darf, ist nicht geklärt.
* **Ausschlagen schadet nicht** (`versvg_bezugsrecht_erben`): Wer eine überschuldete Erbschaft ausschlägt, behält das Bezugsrecht, wenn „die Erben“ bezeichnet sind.
* **Ein Monat, um die Versicherung zu retten** (`versvg_bezugsrecht_eintritt`): In der Insolvenz läuft er auch dann, wenn die Familie von der Eröffnung nichts weiß.
* **Vergessener Widerruf** (`versvg_bezugsrecht_pfaendung`): Stirbt die versicherte Person, bevor der Gläubiger die Begünstigung widerruft, geht dieser leer aus.

## Auslegung

* **Am selben Tag gestorben:** Das Modell kennt nur Tage. Starb der Bezugsberechtigte am Tag des Versicherungsfalls, ist es `offen`; bei gleichzeitigem Tod erwirbt er nichts (RS0112824).
* **Nach einer Trennung:** § 725 ABGB hebt Testamente zugunsten früherer Ehepartner, eingetragener Partner und Lebensgefährten auf. Das Berufungsgericht in 7 Ob 52/20b wendete das auch auf das Bezugsrecht an, nach deutschem Recht bleibt es bestehen. Das Modell gibt `offen`. Weiß der Versicherer nichts von einem Widerruf, wird er mit der Zahlung an die genannte Person frei.
* **Eingetragene Partner:** § 177 gilt für sie sinngemäß (§ 43 Abs 1 Z 23 EPG).
* **Unwiderrufliche Begünstigung und Gläubiger:** Der Bezugsberechtigte hat sein Recht schon, ein Gläubiger des Kunden kann es nicht mehr widerrufen (Folgerung aus RS0007837). Eine Anfechtung ist damit nicht ausgeschlossen.
* **Der Monat in § 177:** Fällt sein Ende auf einen freien Tag, genügt der nächste Werktag, wie sonst im Zivilrecht. Die Anzeige muss bis dahin beim Versicherer sein.
* **Beträge** in Cent, abgerundet.

## Zeitlicher Bereich

§§ 166, 168 und 177a seit 6. April 1959 unverändert. § 167 Abs 3 nennt seit 25. April 2018 die Aneignung durch den Bund statt des Heimfalls, das Ergebnis ist gleich. § 177 spricht für Verfahren ab 1. August 2010 von Insolvenz, davor nur vom Konkurs.

## Nicht modelliert

* Wer im Einzelfall Erbe ist und mit welchem Anteil: Eingaben.
* Pflichtteil, Anfechtung durch Gläubiger und Steuern.
* Ob eine Erklärung ein Widerruf ist, und die Vinkulierung für eine Bank.
* Andere Versicherungen als Kapitalversicherungen; § 180 verweist für die Unfallversicherung auf §§ 166 bis 168.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 166 bis 168, 177, 177a VersVG (Lebensversicherung: Bezugsberechtigte, Erben, Tod vor dem Versicherungsfall, Eintritt bei Pfändung und Insolvenz), OGH RS0080995, 7 Ob 52/20b, RS0007837, RS0112824, RS0133526, RS0080836, RS0114166 | `versvg_bezugsrecht_aendern`, `versvg_bezugsrecht_mitteilung`, `versvg_bezugsrecht_trennung`, `versvg_bezugsrecht_erwerb`, `versvg_bezugsrecht_teilen`, `versvg_bezugsrecht_erben`, `versvg_bezugsrecht_empfaenger`, `versvg_bezugsrecht_eintritt`, `versvg_bezugsrecht_eintrittspreis`, `versvg_bezugsrecht_pfaendung`

namespace AustrianLawLean.VersVG.Bezugsrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Bezeichnung -/

/-- Was der Vertrag zur Bezeichnung des Bezugsberechtigten sagt. -/
inductive Abrede where
  /-- Nichts dazu, ob sie geändert werden darf; auch wenn der Bezugsberechtigte schon im Vertrag steht. -/
  | keine
  /-- Der Kunde darf sie ändern. -/
  | widerruflich
  /-- Sie ist ausdrücklich unwiderruflich. -/
  | unwiderruflich
  deriving DecidableEq, Repr

/-- **§ 166 Abs 1 mit OGH RS0080835:** Darf der Kunde den Bezugsberechtigten ohne Zustimmung des Versicherers austauschen?

* @key p166/abs1/satz1
* @key p166/abs1/satz2 -/
def darfAendern (a : Abrede) : Bool := a ≠ .unwiderruflich

/-- **OGH RS0080995:** Welche Bezeichnung zählt? `gegenVersicherer`: Es geht darum, an wen er zahlen muss; sonst streiten zwei Personen untereinander um das Geld. `mitgeteilt`: was der Versicherer weiß; `vereinbart`: was mit dem Kunden wirklich vereinbart oder von ihm verfügt ist. -/
def massgebend {α : Type} (gegenVersicherer : Bool) (mitgeteilt vereinbart : α) : α := if gegenVersicherer then mitgeteilt else vereinbart

/-- **§ 166 Abs 2 mit OGH RS0007837, RS0112824:** Hat der Bezugsberechtigte das Recht auf das Geld erworben? `fall`: Tag des Versicherungsfalls; `tod`: Tag, an dem der Bezugsberechtigte starb, `none`: Er lebt. Bei einer unwiderruflichen Bezeichnung erwirbt er sofort, das Recht geht dann auf seine Erben über.

* @key p166/abs2/satz1 -/
def erworben (a : Abrede) (fall : Datum) (tod : Option Datum) : Wertung :=
  if a = .unwiderruflich then .ja
  else tod.elim .ja fun t => if Datum.lt fall t then .ja else if t = fall then .offen else .nein

/-- Was nach einer Trennung mit der Begünstigung der früheren Partnerin oder des früheren Partners geschah. -/
inductive NachTrennung where
  /-- Nichts. -/
  | nichts
  /-- Der Kunde hat sie danach bestätigt. -/
  | bestaetigt
  /-- Sie wurde wirksam widerrufen, etwa in einem Vergleich bei der Scheidung. -/
  | widerrufen
  deriving DecidableEq, Repr

/-- **OGH 7 Ob 52/20b:** Darf die genannte Person das Geld nach einer Scheidung oder Trennung behalten? -/
def darfBehalten : NachTrennung → Wertung
  | .nichts => .offen
  | .bestaetigt => .ja
  | .widerrufen => .nein

/-- **OGH RS0080995, 7 Ob 52/20b:** Hat der Versicherer seine Pflicht erfüllt, wenn er an die genannte Person zahlt? `weiss`: Er wusste vorher von der Trennung und davon, was mit der Begünstigung geschah. -/
def zahlungBefreit (weiss : Bool) (n : NachTrennung) : Wertung := if weiss then darfBehalten n else .ja

/-! ## Mehrere und die Erben -/

/-- **§ 167 Abs 1:** Was jeder bekommt, der das Recht erworben hat, wenn keine Anteile bestimmt sind. `erworben`: für jeden Bezeichneten, ob er es erworben hat. `none`: niemand; dann gilt § 168.

* @key p167/abs1/satz1 -/
def jeder (summe : Nat) (erworben : List Bool) : Option Nat :=
  let n := erworben.count true
  if n = 0 then none else some (summe / n)

/-- **§ 167 Abs 2, 3:** Was jemand bekommt, wenn die Zahlung „an die Erben“ vereinbart ist und sonst nichts. `zaehler`, `nenner`: Erbteil, zu dem er beim Tod des Kunden berufen war. Ob er die Erbschaft annimmt oder ausschlägt, spielt keine Rolle. `staat`: Es ist der Staat.

* @key p167/abs2/satz1
* @key p167/abs2/satz2
* @key p167/abs3/satz1 -/
def alsErbe (staat : Bool) (summe zaehler nenner : Nat) : Nat := if staat then 0 else summe * zaehler / nenner

/-- Wem das Recht auf die Leistung zusteht. -/
inductive Empfaenger where
  /-- Dem Bezugsberechtigten oder seinen Erben. -/
  | bezugsberechtigter
  /-- Dem Kunden, nach seinem Tod seinem Nachlass. -/
  | kunde
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 168, § 170 Abs 2:** Wem steht das Geld zu? `erworben`: `none`, wenn niemand bezeichnet ist, sonst ob der einzige Bezeichnete das Recht erworben hat; `tat`: Folge, wenn der Versicherte getötet wurde (`Leben.nachToetung`). Ist der Versicherer deswegen frei, gibt es kein Ergebnis.

* @key p168/t1/satz1 -/
def empfaenger (erworben : Option Wertung) (tat : Leben.NachToetung := .unveraendert) : Option Empfaenger :=
  match tat, erworben with
  | .versichererFrei, _ => none
  | .bezugsrechtWeg, _ => some .kunde
  | .unveraendert, none | .unveraendert, some .nein => some .kunde
  | .unveraendert, some .ja => some .bezugsberechtigter
  | .unveraendert, some .offen => some .offen

/-! ## Pfändung und Insolvenz -/

/-- Wer den Vertrag übernehmen will. -/
inductive Eintretender where
  /-- Der Bezugsberechtigte, mit Namen bezeichnet. -/
  | bezugsberechtigter
  /-- Ehepartner, eingetragener Partner oder Kind des Kunden. -/
  | familie
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 177 Abs 1, 2 mit OGH RS0114166:** Darf er an die Stelle des Kunden treten? `namentlich`: Ein Bezugsberechtigter ist mit Namen bezeichnet; `zustimmung`: Der Kunde selbst stimmt zu.

* @key p177/abs1/satz1
* @key p177/abs2/satz1 -/
def darfEintreten (e : Eintretender) (namentlich zustimmung : Bool) : Bool :=
  zustimmung && match e with
    | .bezugsberechtigter => namentlich
    | .familie => !namentlich
    | .andere => false

/-- **§ 177 Abs 3:** Ist der Eintritt rechtzeitig angezeigt? `beginn`: bei einer Pfändung der Tag, an dem der Eintretende davon erfuhr; bei einer Insolvenz der Tag der Eröffnung, auch wenn er nichts davon wusste; `anzeige`: Tag, an dem die Anzeige beim Versicherer ankam.

* @key p177/abs3/satz1
* @key p177/abs3/satz2 -/
def eintrittRechtzeitig (beginn anzeige : Datum) (k : Fristkalender := argKalender) : Wertung := inFrist k (beginn.plusMonate 1) anzeige

/-- **§ 177 Abs 1 Satz 2:** Was der Eintretende den Gläubigern zahlen muss. `rueckkaufswert`: was der Kunde bei einer Kündigung bekäme.

* @key p177/abs1/satz2 -/
def eintrittspreis (forderungen rueckkaufswert : Nat) : Nat := min forderungen rueckkaufswert

/-- **§ 177a mit OGH RS0080836, RS0114167:** Kann ein Gläubiger, dem der gepfändete Anspruch zur Einziehung überwiesen ist, das Geld für sich einziehen? `bezugsberechtigter`: `none`, wenn niemand bezeichnet ist; `rechtzeitig`: Er hat vor dem Versicherungsfall gekündigt oder die Begünstigung widerrufen.

* @key p177a/t1/satz1
* @key p177a/t1/satz2 -/
def glaeubigerBekommt (bezugsberechtigter : Option Abrede) (rechtzeitig : Bool) : Bool :=
  bezugsberechtigter.all fun a => darfAendern a && rechtzeitig

/-! ## Sätze -/

/-- **Ändern:** Der Kunde darf es immer, außer die Bezeichnung ist ausdrücklich unwiderruflich. -/
theorem versvg_bezugsrecht_aendern :
    darfAendern .keine = true ∧ darfAendern .widerruflich = true ∧ darfAendern .unwiderruflich = false := by decide

/-- **Nicht mitgeteilt:** Der Versicherer kennt nur die erste Bezeichnung (1) und zahlt an diese Person. Hat der Kunde das Geld später wirksam einer anderen (2) zugedacht, muss sie es sich von der ersten holen. -/
theorem versvg_bezugsrecht_mitteilung :
    massgebend true 1 2 = 1 ∧ massgebend false 1 2 = 2 := by decide

/-- **Nach der Scheidung:** Weiß der Versicherer von nichts, darf er an die genannte Person zahlen. Ob sie das Geld behalten darf, ist offen, wenn niemand etwas geregelt hat. Wurde die Begünstigung im Vergleich widerrufen, darf sie es nicht. -/
theorem versvg_bezugsrecht_trennung :
    zahlungBefreit false .nichts = .ja ∧ zahlungBefreit false .widerrufen = .ja ∧ zahlungBefreit true .nichts = .offen ∧ zahlungBefreit true .widerrufen = .nein ∧
    darfBehalten .nichts = .offen ∧ darfBehalten .bestaetigt = .ja ∧ darfBehalten .widerrufen = .nein := by decide

/-- **Vorher gestorben:** Wer vor dem Versicherungsfall stirbt, hat nichts erworben, außer die Bezeichnung war unwiderruflich. Tod am selben Tag: offen. -/
theorem versvg_bezugsrecht_erwerb :
    let f : Datum := ⟨2026, 10, 6⟩
    erworben .keine f none = .ja ∧ erworben .keine f (some ⟨2026, 10, 5⟩) = .nein ∧ erworben .widerruflich f (some ⟨2026, 10, 7⟩) = .ja ∧ erworben .keine f (some f) = .offen ∧
    erworben .unwiderruflich f (some ⟨2026, 10, 5⟩) = .ja := by decide

/-- **Drei Kinder bezeichnet:** Jedes bekommt ein Drittel von 90.000 Euro. Ist eines vorher gestorben, bekommen die anderen je 45.000. -/
theorem versvg_bezugsrecht_teilen :
    jeder 9000000 [true, true, true] = some 3000000 ∧ jeder 9000000 [true, false, true] = some 4500000 ∧ jeder 9000000 [false, false] = none ∧ jeder 9000000 [] = none := by decide

/-- **„An die Erben“:** Wer zu einem Drittel berufen ist, bekommt von 90.000 Euro 30.000, auch wenn er die Erbschaft ausschlägt. Der Staat bekommt nichts. -/
theorem versvg_bezugsrecht_erben :
    alsErbe false 9000000 1 3 = 3000000 ∧ alsErbe false 9000000 2 3 = 6000000 ∧ alsErbe true 9000000 1 1 = 0 := by decide

/-- **Wer das Geld bekommt:** der Bezugsberechtigte, sonst der Kunde oder sein Nachlass. Hat der Bezugsberechtigte den Versicherten getötet, auch. -/
theorem versvg_bezugsrecht_empfaenger :
    empfaenger (some .ja) = some .bezugsberechtigter ∧ empfaenger none = some .kunde ∧ empfaenger (some .nein) = some .kunde ∧ empfaenger (some .offen) = some .offen ∧
    empfaenger (some .ja) (Leben.nachToetung .bezugsberechtigter true true) = some .kunde ∧ empfaenger (some .ja) (Leben.nachToetung .kunde true true) = none := by decide

/-- **Vertrag übernehmen:** Insolvenz eröffnet am 6. Oktober 2026, Anzeige beim Versicherer bis 6. November. Ist ein Bezugsberechtigter mit Namen genannt, nur er, sonst die Familie, immer mit Zustimmung des Kunden. -/
theorem versvg_bezugsrecht_eintritt :
    darfEintreten .bezugsberechtigter true true = true ∧ darfEintreten .bezugsberechtigter false true = false ∧ darfEintreten .familie false true = true ∧
    darfEintreten .familie true true = false ∧ darfEintreten .andere false true = false ∧ darfEintreten .bezugsberechtigter true false = false ∧
    eintrittRechtzeitig ⟨2026, 10, 6⟩ ⟨2026, 11, 6⟩ = .ja ∧ eintrittRechtzeitig ⟨2026, 10, 6⟩ ⟨2026, 11, 7⟩ = .nein := by decide +kernel

/-- **Preis der Übernahme:** Schulden 50.000 Euro, Rückkaufswert 12.000: Es sind 12.000 zu zahlen. -/
theorem versvg_bezugsrecht_eintrittspreis : eintrittspreis 5000000 1200000 = 1200000 ∧ eintrittspreis 800000 1200000 = 800000 := by decide

/-- **Gepfändet:** Der Gläubiger bekommt das Geld nur, wenn er vor dem Versicherungsfall kündigt oder die Begünstigung widerruft. Bei einer Ablebensversicherung heißt das: vor dem Tod der versicherten Person. Bei einer unwiderruflichen Begünstigung bekommt er es nicht. -/
theorem versvg_bezugsrecht_pfaendung :
    glaeubigerBekommt none false = true ∧ glaeubigerBekommt (some .keine) false = false ∧ glaeubigerBekommt (some .keine) true = true ∧ glaeubigerBekommt (some .unwiderruflich) true = false := by decide

end AustrianLawLean.VersVG.Bezugsrecht
