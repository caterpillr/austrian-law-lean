import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Holzbau149

/-!
# Gewerbeordnung: Handel und Tankstellen (§§ 154, 157 GewO 1994)

Ein Lebensmittelhändler darf ein paar Imbissplätze haben, höchstens acht. Wer mit Antiquitäten oder Altwaren handelt, muss der Polizei Nachschau erlauben. Eine Tankstelle darf neben dem Tanken
bestimmte Waren verkaufen, auf höchstens 80 Quadratmetern und ohne eigene Verkaufsräume außer für Heizöl.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 154 (`NOR40096344`) seit 27. Februar 2008, § 157 (`NOR40042479`) seit
1. August 2003. Vor dem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 154 GewO** (`NOR40096344`):
  * § 154 Abs 1 Satz 1: „Den Gewerbetreibenden, die den Kleinhandel mit Lebensmitteln ausüben, steht das Recht zu, Speisen in einfacher Art zu verabreichen und nichtalkoholische Getränke und Bier auszuschenken, wenn hiebei nicht mehr als acht Verabreichungsplätze (zum Genuss von Speisen und Getränken bestimmte Plätze) bereitgestellt werden.“
  * § 154 Abs 1 Satz 2: „Weiters sind sie berechtigt, vorparierte Stücke Frischfleisch von nicht mehr als zehn Kilogramm zu zerteilen und zu verkaufen.“
  * § 154 Abs 2 Satz 1: „Gewerbetreibende, die den Handel mit Antiquitäten und Kunstgegenständen ausüben, sowie die zur Ausübung des Altwarenhandels berechtigten Gewerbetreibenden sind verpflichtet“
  * § 154 Abs 2 Z 1: „über die Auskunftspflicht des § 338 hinaus auch den Sicherheitsbehörden während der Geschäftsstunden die Nachschau in den Geschäftslokalen zu ermöglichen, Beweismittel vorzulegen, Einsicht in die Geschäftsbücher zu gewähren und die für die Überprüfung notwendigen Auskünfte, insbesondere über die Herkunft von Waren, zu erteilen;“
  * § 154 Abs 2 Z 2: „die ihnen zugekommenen Mitteilungen über verlorene, vergessene, zurückgelassene oder dem rechtmäßigen Besitzer widerrechtlich entzogene Gegenstände geordnet und nachschaubereit aufzubewahren.“
  * § 154 Abs 3: „Gewerbetreibende, die den Handel mit Schmuck und Juwelen ausüben, sind auch zum Stechen von Ohrläppchen unter Verwendung von sterilen Einweg-Ohrlochknöpfen nach vorheriger Hautdesinfektion sowie zur Anbringung eines künstlichen Zahn- oder Hautschmuckes (Kristall) mittels Klebstoff berechtigt.“
  * § 154 Abs 4: „Gewerbetreibende, die den Handel mit Parfumeriewaren ausüben, sind auch zu Schminktätigkeiten berechtigt.“
  * § 154 Abs 5: „Handelsgewerbetreibende, die ihr Gewerbe durch das Beziehen von Märkten ausüben, oder die bei Festen, sportlichen Veranstaltungen oder sonstigen Anlässen, die mit größeren Ansammlungen von Menschen verbunden sind, den Kleinverkauf von Lebensmitteln und Nahrungsergänzungsmitteln und sonstigen Waren, die zu diesen Gelegenheiten üblicherweise angeboten werden, ausüben, sind Marktfahrer.“
  * § 154 Abs 6: „Inhaber eines Tabakfachgeschäftes sind ohne Begründung einer Gewerbeberechtigung berechtigt, im Sinne des § 23 Abs. 3 des Tabakmonopolgesetzes 1996 tätig zu werden.“
  * § 154 Abs 7: „Der Tätigkeitsbereich der Handelsagenten umfasst das Vermitteln oder das Abschließen von Warenhandelsgeschäften in fremdem Namen und für fremde Rechnung zwischen selbständig Erwerbstätigen und Personen, die Waren der angebotenen Art zur Ausübung einer selbständigen Erwerbstätigkeit benötigen, ohne Rücksicht darauf, ob das Vermitteln oder Abschließen im Rahmen einer selbständigen Betrauung oder auf Grund einzelner Aufträge ausgeübt wird.“
* **§ 157 GewO** (`NOR40042479`):
  * § 157 Abs 1 Satz 1: „Gewerbetreibende, die Betriebsstoffe an Kraftfahrer im Betrieb von Zapfstellen abgeben, sind unbeschadet des § 32 zu folgenden Tätigkeiten berechtigt:“
  * § 157 Abs 1 Z 1: „Verrichtung der beim Betrieb von Zapfstellen üblichen Tätigkeiten für Kraftfahrer (zB Abschmieren, Ölwechsel, Batteriepflege, Nachfüllen von Luft, Waschen des Kraftfahrzeuges),“
  * § 157 Abs 1 Z 2 Satz 1: „den Verkauf folgender Waren während der Betriebszeiten der Tankstelle:“
  * § 157 Abs 1 Z 2 lit a: „Heizöl, Grillkohle, Grillkohlenanzünder,“
  * § 157 Abs 1 Z 2 lit b: „Kraftfahrzeugersatzteile und Kraftfahrzeugzubehör, soweit diese Ersatzteile und dieses Zubehör für die Erhaltung oder Wiederherstellung der Betriebsfähigkeit des Kraftfahrzeuges oder für die Verkehrssicherheit notwendig sind, Kraftfahrzeugpflegemittel, Verbandzeug in Behältern im Sinne des § 102 Abs. 10 des Kraftfahrgesetzes 1967, BGBl. Nr. 267 in der Fassung des Bundesgesetzes BGBl. Nr. 615/1977,“
  * § 157 Abs 1 Z 2 lit c: „Waren des üblichen Reisebedarfes (zB Straßenkarten, Fotoverbrauchsmaterial, Toiletteartikel, Ansichtskarten, Reiseandenken),“
  * § 157 Abs 1 Z 2 lit d Satz 1: „vorverpackt gelieferte Lebensmittel (§ 2 LMG) sowie Futtermittel für Heimtiere, löslicher Kaffee, alkoholfreie Getränke und Bier in handelsüblichen verschlossenen Gefäßen.“
  * § 157 Abs 1 Z 2 lit d Satz 2: „Soweit es sich um Getränke handelt, dürfen diese nur in Kleinmengen abgegeben werden.“
  * § 157 Abs 2 Satz 1: „Bei Ausübung der Rechte gemäß Abs. 1 muss der Charakter des Betriebes als Tankstelle gewahrt bleiben und es dürfen, soweit es sich nicht um die Ausübung des Kleinhandels mit Heizöl handelt, keine Räumlichkeiten verwendet werden, welche ausschließlich dem Kleinverkauf von Waren gemäß Abs. 1 Z 2 dienen.“
  * § 157 Abs 2 Satz 2: „Die dem Verkauf von Waren gemäß Abs. 1 Z 2 gewidmete Fläche darf 80 Quadratmeter nicht übersteigen.“
  * § 157 Abs 2 Satz 3: „Die Aufnahme von zusätzlichen Arbeitnehmern für den Warenverkauf kann durch Kollektivvertrag zugelassen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 154 und 157 nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 157 erlaubt den Verkauf ‚während der Betriebszeiten der Tankstelle‘. Ob das Öffnungszeitengesetz dem entgegensteht, rechnet dieses Modul nicht.
* § 157 Abs 1 Z 2 lit b lässt Ersatzteile und Zubehör nur zu, ‚soweit‘ sie für die Betriebsfähigkeit oder Verkehrssicherheit notwendig sind.
* § 154 Abs 2 Z 1 verweist auf die Auskunftspflicht des § 338, die ein späteres Paket behandelt.

## Befunde

* **Acht Imbissplätze beim Lebensmittelhändler gehen, neun nicht (`acht_plaetze`).**
* **Getränke sind ein eigenes Recht, auch ohne Speisen (`getraenke_ohne_speisen`).**
* **Frischfleisch zerteilt und verkauft der Händler nur bis zehn Kilogramm je Stück (`zehn_kilo`).**
* **Getränke an der Tankstelle nur in Kleinmengen und verschlossen (`tankstelle_getraenke`).**
* **Ein eigener Raum nur für den Warenverkauf ist an der Tankstelle nur bei Heizöl erlaubt (`eigener_raum_nur_heizoel`).**

## Annahmen

* ‚In einfacher Art‘, ‚üblich‘, ‚notwendig‘, ‚Kleinmengen‘ und ‚Charakter als Tankstelle gewahrt‘ sind Wertungen; die Verkaufsfläche wird in ganzen Quadratdezimetern eingegeben.

## Nicht modelliert

* § 32 (Nebenrechte, `AustrianLawLean.GewO.Nebenrechte32`), § 2 LMG (vorverpackt) und § 23 Abs 3 TabMG (nur Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154, 157 GewO | `acht_plaetze`, `getraenke_ohne_speisen`, `zehn_kilo`, `tankstelle_getraenke`, `eigener_raum_nur_heizoel`

namespace AustrianLawLean.GewO.Handel154

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis)
open AustrianLawLean.GewO (Aussage)

/-- Beginn der gelesenen Fassung des § 154. -/
def fassung154 : Datum := ⟨2008, 2, 27⟩
/-- Beginn der gelesenen Fassung des § 157. -/
def fassung157 : Datum := ⟨2003, 8, 1⟩

/-! ## § 154: Handel -/

/-- **§ 154 Abs 1 Satz 1:** Kleinhändler mit Lebensmitteln dürfen Speisen in einfacher Art verabreichen, mit höchstens acht Verabreichungsplätzen.
    * @key 10007517/p154/abs1/satz1 -/
def imbissSpeisen (tag : Datum) (kleinhandelMitLebensmitteln : Bool) (speisenInEinfacherArt : Wertung) (plaetze : Nat) : Option Befugnis :=
  seit fassung154 tag (.aus (Wertung.und (.ofBool (kleinhandelMitLebensmitteln && decide (plaetze ≤ 8))) speisenInEinfacherArt))

/-- **§ 154 Abs 1 Satz 1:** Sie dürfen auch alkoholfreie Getränke und Bier ausschenken, ein eigenes Recht neben den Speisen, mit höchstens acht Verabreichungsplätzen.
    * @key 10007517/p154/abs1/satz1 -/
def imbissGetraenke (tag : Datum) (kleinhandelMitLebensmitteln alkoholfreiOderBier : Bool) (plaetze : Nat) : Option Befugnis :=
  seit fassung154 tag (.aus (.ofBool (kleinhandelMitLebensmitteln && alkoholfreiOderBier && decide (plaetze ≤ 8))))

/-- **§ 154 Abs 1 Satz 2:** Vorparierte Stücke Frischfleisch bis zehn Kilogramm zerteilen und verkaufen.
    * @key 10007517/p154/abs1/satz2 -/
def frischfleisch (tag : Datum) (kleinhandelMitLebensmitteln vorpariert : Bool) (gramm : Nat) : Option Befugnis :=
  seit fassung154 tag (.aus (.ofBool (kleinhandelMitLebensmitteln && vorpariert && decide (gramm ≤ 10000))))

/-- Die Händler des Abs 2. -/
inductive Haendler where
  | antiquitaetenKunst | altwaren | anderer
  deriving DecidableEq, Repr

/-- **§ 154 Abs 2 Z 1:** Antiquitäten-, Kunst- und Altwarenhändler müssen den Sicherheitsbehörden während der Geschäftsstunden Nachschau, Beweismittel, Bücher und Auskünfte ermöglichen (über § 338
    hinaus). Außerhalb der Geschäftsstunden und für andere Händler sagt die Ziffer nichts.
    * @key 10007517/p154/abs2/satz1
    * @key 10007517/p154/abs2/z1 -/
def nachschauPflicht (tag : Datum) (h : Haendler) (waehrendGeschaeftsstunden : Bool) : Option (Aussage Bool) :=
  seit fassung154 tag (match h with
    | .anderer => .nichtGeregelt
    | _ => if waehrendGeschaeftsstunden then .gilt true else .nichtGeregelt)

/-- **§ 154 Abs 2 Z 2:** Mitteilungen über verlorene oder entzogene Gegenstände geordnet und nachschaubereit aufbewahren; wird das getan?
    * @key 10007517/p154/abs2/z2 -/
def mitteilungenOrdnung (tag : Datum) (h : Haendler) (geordnet nachschaubereit : Bool) : Option (Aussage Bool) :=
  seit fassung154 tag (match h with | .anderer => .nichtGeregelt | _ => .gilt (geordnet && nachschaubereit))

/-- Die Zusatzrechte der Händler von Schmuck und von Parfumeriewaren. -/
inductive Zusatzrecht where
  | ohrlochstechen (sterileKnoepfeUndDesinfektion : Wertung)
  | zahnHautschmuck
  | schminken

/-- **§ 154 Abs 3 und 4:** Schmuckhändler dürfen Ohrläppchen stechen und Zahn- oder Hautschmuck kleben, Parfumeriehändler schminken.
    * @key 10007517/p154/abs3
    * @key 10007517/p154/abs4 -/
def haendlerZusatz (tag : Datum) (schmuckhandel parfumeriehandel : Bool) (r : Zusatzrecht) : Option Befugnis :=
  seit fassung154 tag (match r with
    | .ohrlochstechen s => .aus (Wertung.und (.ofBool schmuckhandel) s)
    | .zahnHautschmuck => .aus (.ofBool schmuckhandel)
    | .schminken => .aus (.ofBool parfumeriehandel))

/-- **§ 154 Abs 5:** Marktfahrer ist, wer das Handelsgewerbe durch Beziehen von Märkten ausübt, oder bei Festen, Sportveranstaltungen oder sonstigen Anlässen mit Menschenansammlungen den Kleinverkauf
    der dort üblichen Lebensmittel und Waren betreibt.
    * @key 10007517/p154/abs5 -/
def marktfahrer (tag : Datum) (handelsgewerbetreibender beziehtMaerkte beiAnlassMitMenschen kleinverkaufDortUeblicherWaren : Bool) : Option Bool :=
  seit fassung154 tag (handelsgewerbetreibender && (beziehtMaerkte || (beiAnlassMitMenschen && kleinverkaufDortUeblicherWaren)))

/-- **§ 154 Abs 6:** Inhaber eines Tabakfachgeschäfts dürfen ohne Gewerbeberechtigung nach § 23 Abs 3 TabMG tätig werden.
    * @key 10007517/p154/abs6 -/
def tabakfachgeschaeft (tag : Datum) (inhaberEinesFachgeschaefts : Bool) (taetigkeitNachParagraf23Abs3 : Wertung) : Option Befugnis :=
  seit fassung154 tag (.aus (Wertung.und (.ofBool inhaberEinesFachgeschaefts) taetigkeitNachParagraf23Abs3))

/-- **§ 154 Abs 7:** Handelsagentengeschäft: Vermitteln oder Abschließen von Warenhandel in fremdem Namen und für fremde Rechnung zwischen selbständig Erwerbstätigen und Personen, die solche Waren für
    ihre selbständige Erwerbstätigkeit brauchen. Ob dauerhafte Betrauung oder einzelne Aufträge ist gleichgültig.
    * @key 10007517/p154/abs7 -/
def handelsagentengeschaeft (tag : Datum) (vermittelnOderAbschliessen warenhandel fremderNameUndFremdeRechnung anbieterSelbstaendig abnehmerBrauchtFuerErwerb : Bool)
    (staendigeBetrauung : Bool) : Option Bool :=
  seit fassung154 tag (match staendigeBetrauung with
    | true | false => vermittelnOderAbschliessen && warenhandel && fremderNameUndFremdeRechnung && anbieterSelbstaendig && abnehmerBrauchtFuerErwerb)

/-! ## § 157: Tankstellen -/

/-- Die Waren des § 157 Abs 1 Z 2 und andere. -/
inductive Ware where
  | heizoelGrillkohleAnzuender
  | ersatzteilZubehoer (notwendig : Wertung)
  | pflegemittel
  /-- Verbandzeug nur in Behältern im Sinne des § 102 Abs 10 KFG. -/
  | verbandzeug (inBehaeltnisNachParagraf102Abs10 : Bool)
  | reisebedarf (ueblich : Wertung)
  | lebensmittelVorverpackt (vorverpackt : Bool)
  | heimtierfutterLoeslicherKaffee
  | getraenk (alkoholfreiOderBier verschlossenesGefaess : Bool) (kleinmenge : Wertung)
  | andereWare

/-- Ist die Ware nach Abs 1 Z 2 erfasst? -/
def wareErfasst : Ware → Wertung
  | .heizoelGrillkohleAnzuender => .ja
  | .ersatzteilZubehoer n => n
  | .pflegemittel => .ja
  | .verbandzeug b => .ofBool b
  | .reisebedarf u => u
  | .lebensmittelVorverpackt v => .ofBool v
  | .heimtierfutterLoeslicherKaffee => .ja
  | .getraenk a v k => Wertung.und (.ofBool (a && v)) k
  | .andereWare => .nein

/-- **§ 157 Abs 1 Z 2:** Darf die Tankstelle (Betriebsstoffe an Kraftfahrer aus Zapfstellen) die Ware während der Betriebszeiten verkaufen? Unbeschadet § 32.
    * @key 10007517/p157/abs1/satz1
    * @key 10007517/p157/abs1/z2/satz1
    * @key 10007517/p157/abs1/z2/lita
    * @key 10007517/p157/abs1/z2/litb
    * @key 10007517/p157/abs1/z2/litc
    * @key 10007517/p157/abs1/z2/litd/satz1
    * @key 10007517/p157/abs1/z2/litd/satz2 -/
def tankstellenVerkauf (tag : Datum) (zapfstellenbetrieb waehrendBetriebszeit : Bool) (w : Ware) : Option Befugnis :=
  seit fassung157 tag (.aus (Wertung.und (.ofBool (zapfstellenbetrieb && waehrendBetriebszeit)) (wareErfasst w)))

/-- **§ 157 Abs 1 Z 1:** Die beim Zapfstellenbetrieb üblichen Tätigkeiten für Kraftfahrer.
    * @key 10007517/p157/abs1/z1 -/
def tankstellenDienst (tag : Datum) (zapfstellenbetrieb : Bool) (ueblichFuerKraftfahrer : Wertung) : Option Befugnis :=
  seit fassung157 tag (.aus (Wertung.und (.ofBool zapfstellenbetrieb) ueblichFuerKraftfahrer))

/-- **§ 157 Abs 2 Satz 1 und 2:** Charakter als Tankstelle gewahrt, keine Räume ausschließlich für den Kleinverkauf der Waren (außer beim Kleinhandel mit Heizöl), Verkaufsfläche höchstens 80 m²
    (`dezimeter2` in Quadratdezimetern: 80 m² sind 8000).
    * @key 10007517/p157/abs2/satz1
    * @key 10007517/p157/abs2/satz2 -/
def tankstelleEinrichtungZulaessig (tag : Datum) (charakterTankstelle : Wertung) (raumNurFuerWarenverkauf kleinhandelHeizoel : Bool) (dezimeter2 : Nat) : Option Wertung :=
  seit fassung157 tag (Wertung.und charakterTankstelle (.ofBool ((!raumNurFuerWarenverkauf || kleinhandelHeizoel) && decide (dezimeter2 ≤ 8000))))

/-- **§ 157 Abs 2 Satz 3:** Zusätzliche Arbeitnehmer für den Warenverkauf, soweit ein Kollektivvertrag das zulässt; ohne ihn sagt der Satz nichts.
    * @key 10007517/p157/abs2/satz3 -/
def zusaetzlicheArbeitnehmer (tag : Datum) (fuerWarenverkauf kollektivvertragLaesstZu : Bool) : Option (Aussage Bool) :=
  seit fassung157 tag (if fuerWarenverkauf && kollektivvertragLaesstZu then .gilt true else .nichtGeregelt)

/-! ## Sätze -/

/-- Acht Plätze gehen, neun nicht. -/
theorem acht_plaetze :
    imbissSpeisen ⟨2026, 12, 25⟩ true .ja 8 = some .ja ∧ imbissSpeisen ⟨2026, 12, 25⟩ true .ja 9 = some .ausDieserStelleNicht ∧
    imbissGetraenke ⟨2026, 12, 25⟩ true true 8 = some .ja ∧ imbissGetraenke ⟨2026, 12, 25⟩ true true 9 = some .ausDieserStelleNicht := by
  decide

/-- Getränke darf der Händler auch ausschenken, wo die Speisen nicht in einfacher Art sind; Wein nicht. -/
theorem getraenke_ohne_speisen :
    imbissSpeisen ⟨2026, 12, 25⟩ true .nein 4 = some .ausDieserStelleNicht ∧ imbissGetraenke ⟨2026, 12, 25⟩ true true 4 = some .ja ∧
    imbissGetraenke ⟨2026, 12, 25⟩ true false 4 = some .ausDieserStelleNicht := by
  decide

/-- Zehn Kilogramm gehen, ein Gramm mehr nicht. -/
theorem zehn_kilo :
    frischfleisch ⟨2026, 12, 25⟩ true true 10000 = some .ja ∧ frischfleisch ⟨2026, 12, 25⟩ true true 10001 = some .ausDieserStelleNicht := by
  decide

/-- Bier in der Flasche in Kleinmengen: ja; offen ausgeschenkt, in großer Menge oder Wein: nicht aus dieser Stelle. -/
theorem tankstelle_getraenke :
    tankstellenVerkauf ⟨2026, 12, 25⟩ true true (.getraenk true true .ja) = some .ja ∧
    tankstellenVerkauf ⟨2026, 12, 25⟩ true true (.getraenk true false .ja) = some .ausDieserStelleNicht ∧
    tankstellenVerkauf ⟨2026, 12, 25⟩ true true (.getraenk true true .nein) = some .ausDieserStelleNicht ∧
    tankstellenVerkauf ⟨2026, 12, 25⟩ true true (.getraenk false true .ja) = some .ausDieserStelleNicht := by
  decide

/-- Ein eigener Verkaufsraum nur für Heizöl. -/
theorem eigener_raum_nur_heizoel :
    tankstelleEinrichtungZulaessig ⟨2026, 12, 25⟩ .ja true false 8000 = some .nein ∧
    tankstelleEinrichtungZulaessig ⟨2026, 12, 25⟩ .ja true true 8000 = some .ja ∧
    tankstelleEinrichtungZulaessig ⟨2026, 12, 25⟩ .ja false false 8001 = some .nein := by
  decide

/-! ## Grenzfälle -/

theorem grenze_handel :
    let t : Datum := ⟨2008, 2, 27⟩
    let v : Datum := ⟨2008, 2, 26⟩
    imbissSpeisen t false .ja 1 = some .ausDieserStelleNicht ∧ imbissSpeisen t true .nein 1 = some .ausDieserStelleNicht ∧ imbissSpeisen t true .offen 8 = some .offen ∧ imbissSpeisen v true .ja 1 = none ∧
    imbissGetraenke t false true 1 = some .ausDieserStelleNicht ∧ imbissGetraenke t true false 1 = some .ausDieserStelleNicht ∧ imbissGetraenke v true true 1 = none ∧
    frischfleisch t false true 100 = some .ausDieserStelleNicht ∧ frischfleisch t true false 100 = some .ausDieserStelleNicht ∧ frischfleisch v true true 100 = none ∧
    nachschauPflicht t .antiquitaetenKunst true = some (.gilt true) ∧ nachschauPflicht t .altwaren true = some (.gilt true) ∧
    nachschauPflicht t .altwaren false = some .nichtGeregelt ∧ nachschauPflicht t .anderer true = some .nichtGeregelt ∧ nachschauPflicht v .altwaren true = none ∧
    mitteilungenOrdnung t .altwaren true true = some (.gilt true) ∧ mitteilungenOrdnung t .altwaren false true = some (.gilt false) ∧
    mitteilungenOrdnung t .antiquitaetenKunst true false = some (.gilt false) ∧ mitteilungenOrdnung t .anderer true true = some .nichtGeregelt ∧ mitteilungenOrdnung v .altwaren true true = none ∧
    haendlerZusatz t true false (.ohrlochstechen .ja) = some .ja ∧ haendlerZusatz t true false (.ohrlochstechen .nein) = some .ausDieserStelleNicht ∧
    haendlerZusatz t false true (.ohrlochstechen .ja) = some .ausDieserStelleNicht ∧ haendlerZusatz t true false .zahnHautschmuck = some .ja ∧
    haendlerZusatz t false true .zahnHautschmuck = some .ausDieserStelleNicht ∧ haendlerZusatz t false true .schminken = some .ja ∧
    haendlerZusatz t true false .schminken = some .ausDieserStelleNicht ∧ haendlerZusatz v true true .schminken = none := by decide

theorem grenze_marktfahrer_agent :
    let t : Datum := ⟨2008, 2, 27⟩
    let v : Datum := ⟨2008, 2, 26⟩
    marktfahrer t true true false false = some true ∧ marktfahrer t true false true true = some true ∧ marktfahrer t true false true false = some false ∧
    marktfahrer t true false false true = some false ∧ marktfahrer t false true true true = some false ∧ marktfahrer v true true false false = none ∧
    tabakfachgeschaeft t true .ja = some .ja ∧ tabakfachgeschaeft t false .ja = some .ausDieserStelleNicht ∧ tabakfachgeschaeft t true .offen = some .offen ∧ tabakfachgeschaeft v true .ja = none ∧
    handelsagentengeschaeft t true true true true true false = some true ∧ handelsagentengeschaeft t true true true true true true = some true ∧
    handelsagentengeschaeft t false true true true true false = some false ∧ handelsagentengeschaeft t true false true true true false = some false ∧
    handelsagentengeschaeft t true true false true true false = some false ∧ handelsagentengeschaeft t true true true false true false = some false ∧
    handelsagentengeschaeft t true true true true false false = some false ∧ handelsagentengeschaeft v true true true true true false = none := by decide

theorem grenze_tankstelle :
    let t : Datum := ⟨2003, 8, 1⟩
    let v : Datum := ⟨2003, 7, 31⟩
    let f := tankstellenVerkauf t true true
    f .heizoelGrillkohleAnzuender = some .ja ∧ f (.ersatzteilZubehoer .ja) = some .ja ∧ f (.ersatzteilZubehoer .nein) = some .ausDieserStelleNicht ∧
    f (.ersatzteilZubehoer .offen) = some .offen ∧ f .pflegemittel = some .ja ∧ f (.verbandzeug true) = some .ja ∧ f (.verbandzeug false) = some .ausDieserStelleNicht ∧ f (.reisebedarf .ja) = some .ja ∧
    f (.reisebedarf .nein) = some .ausDieserStelleNicht ∧ f (.lebensmittelVorverpackt true) = some .ja ∧ f (.lebensmittelVorverpackt false) = some .ausDieserStelleNicht ∧
    f .heimtierfutterLoeslicherKaffee = some .ja ∧ f .andereWare = some .ausDieserStelleNicht ∧
    tankstellenVerkauf t false true .heizoelGrillkohleAnzuender = some .ausDieserStelleNicht ∧
    tankstellenVerkauf t true false .heizoelGrillkohleAnzuender = some .ausDieserStelleNicht ∧ tankstellenVerkauf v true true .heizoelGrillkohleAnzuender = none ∧
    tankstellenDienst t true .ja = some .ja ∧ tankstellenDienst t true .nein = some .ausDieserStelleNicht ∧ tankstellenDienst t false .ja = some .ausDieserStelleNicht ∧ tankstellenDienst v true .ja = none ∧
    tankstelleEinrichtungZulaessig t .nein false false 100 = some .nein ∧ tankstelleEinrichtungZulaessig v .ja false false 100 = none ∧
    zusaetzlicheArbeitnehmer t true true = some (.gilt true) ∧ zusaetzlicheArbeitnehmer t true false = some .nichtGeregelt ∧ zusaetzlicheArbeitnehmer t false true = some .nichtGeregelt ∧ zusaetzlicheArbeitnehmer v true true = none := by decide

end AustrianLawLean.GewO.Handel154
