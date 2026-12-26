import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StVO.Vorrang

/-!
# Einsatzfahrzeuge, Fahrzeuge im öffentlichen Dienst, Linienbusse (§§ 26, 26a, 2 Abs 1 Z 25 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 26 (`NOR40245676`) in Kraft ab
1. Oktober 2022, § 26a (`NOR40261449`) in Kraft ab 1. Juli 2024, § 2 (`NOR40276985`) in Kraft ab 1. Oktober 2026.

* **Einsatzfahrzeug** ist ein Rettungs-, Feuerwehr- oder Polizeiauto nur, solange Blaulicht oder Folgetonhorn eingeschaltet ist. Beides darf nur bei dringenden Einsätzen verwendet werden und, soweit nötig, bei Staatsbesuchen, Staatsakten und völkerrechtlichen Verpflichtungen. Das Blaulicht allein darf aus Gründen der Verkehrssicherheit auch am Einsatzort und bei einer vorgeschriebenen Transportbegleitung laufen.
* **An Verkehrsverbote und Beschränkungen** ist es dann nicht gebunden, darf aber niemanden gefährden und nichts beschädigen. Bei Rot muss es zuerst anhalten.
* **Alle anderen** müssen Platz machen und dürfen nicht unmittelbar hinterherfahren.
* **Ohne Blaulicht** dürfen Polizei, Rettung (seit 1. Juli 2024), Feuerwehr und einige andere Dienste auf nötigen Dienstfahrten im Halteverbot stehen, Busspuren benützen und schneller fahren.
* **Linienbusse** muss man im Ort aus der Haltestelle ausfahren lassen, sobald sie blinken.
* **Post, Paketdienste und Geldtransporte** dürfen beim Zustellen im Halteverbot stehen, wenn es nötig ist und den Verkehr nicht wesentlich stört.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §26“, „StVO §26a“ und „StVO §2 Abs1 Z25“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **OGH RS0073515** (Dokumentnummer `JJR_19690522_OGH0002_0020OB00044_6900000_001`): Es genügt, dass Blaulicht »oder Schallzeichen mit Aufeinanderfolge verschieden hoher Töne tatsächlich verwendet werden«.
* **VwGH Ra 2017/16/0128** (`ECLI:AT:VWGH:2018:RA2017160128.L01`) und **Ra 2020/16/0011** (`ECLI:AT:VWGH:2020:RA2020160011.L01`): § 26a spricht nicht von Einsatzfahrzeugen. Seine Erleichterungen gelten »auch dann, wenn die Signale nicht verwendet werden«. Ein angebrachtes Blaulicht allein genügt aber nicht: Das Fahrzeug muss nach den kraftfahrrechtlichen Vorschriften damit ausgestattet sein (`ECLI:AT:VWGH:2018:RA2017160128.L02`).
* **OGH RS0075097** (`ECLI:AT:OGH0002:1993:RS0075097`): Wer bei Rot anhalten muss, darf erst nach Vergewisserung einfahren; »ein Vorrang gegenüber dem Querverkehr, für den grünes Licht gilt, kommt ihm nicht zu«. Nach 2 Ob 95/23v gilt der allgemeine Vorrang der Einsatzfahrzeuge an Ampelkreuzungen nicht.
* **OGH RS0074442** (`ECLI:AT:OGH0002:1981:RS0074442`): Platz machen muss man, sobald man »nach dem vorhersehbaren Fortbewegungsweg« ein Hindernis sein könnte. Das gilt nach späteren Vermerken auch für Fußgänger und für alle, denen das Herannahen erkennbar ist. **OGH RS0075093** (Dokumentnummer `JJR_19801120_OGH0002_0080OB00194_8000000_001`): »Schon beim Ertönen des Folgetonhornes« ist freie Bahn zu schaffen.
* **OGH RS0075010** (`ECLI:AT:OGH0002:1966:RS0075010`) und **RS0075034** (`ECLI:AT:OGH0002:1968:RS0075034`): Welches Signal nötig ist, hängt vom Einzelfall ab; bei schlechter Sicht kann es ein Verschulden sein, nur das Blaulicht zu verwenden.

## Befunde

* **Blaulicht bei Rot gibt keinen Vorrang** (`gruen_geht_vor`): Wer Grün hat, hat Vorrang. Er muss dem Einsatzfahrzeug aber trotzdem Platz machen, sobald er es bemerken kann. Nach einem Vermerk zu OGH RS0074442 ist diese Pflicht eine Schutznorm: Wer sie verletzt, muss beweisen, dass ihn kein Vorwurf trifft.
* **Rettung vor Feuerwehr vor Polizei** (`blaulicht_rangfolge_beispiele`): Für zwei Rettungsautos sagt das Gesetz nichts.
* **Radweg für die Polizei** (`dienstfahrt_beispiele`): Streifenwagen dürfen ihn nur benützen, wenn es unerlässlich ist; für das Halteverbot genügt, dass es erforderlich ist.
* **Der Bus hat innerorts Vortritt, im Freiland nicht** (`bus_abfahrt_beispiele`).

## Auslegung

* **Busspur auf Dienstfahrten:** Das Modell verlangt auch dafür, dass es der Dienst erfordert, weil der Satz an die Dienstfahrt anknüpft.
* **Verbot zu gefährden (§ 26a Abs 1 letzter Satz):** Es steht nach dem Satz über die Polizei auf Radfahranlagen. Das Modell wendet es auf alle Fälle des Abs 1 an. Bezieht man es nur auf Radfahranlagen, steht es den übrigen Befreiungen, etwa für das Halteverbot, nicht entgegen (`gefaehrdungsverbot_lesarten`).
* **Bei Rot Platz machen:** Ob man dafür selbst bei Rot in die Kreuzung fahren darf, sagt das Gesetz nicht.
* **Zwei gleichrangige Einsatzfahrzeuge:** `nichtGeregelt`.

## Zeitlicher Bereich

* **Rettungsdienst seit 1. Juli 2024:** Erst seither nennt § 26a Abs 1 ihn ausdrücklich. `Dienst.genannt` rechnet mit dem Tag.
* § 26 gilt in dieser Fassung seit 1. Oktober 2022. Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p26a/abs1b: Fahrräder der Polizei dürfen Blaulicht und Folgetonhorn führen; eine Frage der Ausrüstung.
* Welche Fahrzeuge Blaulicht führen dürfen (§§ 20 und 22 KFG): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 26a, 2 Abs 1 Z 25 StVO | `rotlicht_nur_nach_anhalten`, `blaulicht_rangfolge_beispiele`, `bus_abfahrt_beispiele`, `paketdienst_beispiele`

namespace AustrianLawLean.StVO.Einsatzfahrzeug

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Begriff und Signale (§ 2 Abs 1 Z 25, § 26 Abs 1) -/

/-- Welche Signale gerade verwendet werden. -/
structure Signale where
  blaulicht : Bool
  folgetonhorn : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 25: Ist das Fahrzeug gerade ein Einsatzfahrzeug? Es führt die Signale auf Grund der Vorschriften (`berechtigtAusgestattet`), und eines davon
    ist eingeschaltet: Blaulicht oder Folgetonhorn genügt.
    * @key p2/abs1/z25 -/
def istEinsatzfahrzeug (berechtigtAusgestattet : Bool) (s : Signale) : Bool := berechtigtAusgestattet && (s.blaulicht || s.folgetonhorn)

/-- Wofür die Signale verwendet werden. -/
inductive Zweck where
  /-- Gefahr im Verzug, etwa die Fahrt zum oder vom Ort der dringenden Hilfe oder zu einem sonstigen dringenden Einsatz (Satz 1). -/
  | gefahrImVerzug
  /-- Protokoll eines Staatsbesuchs oder Staatsakts oder völkerrechtliche Verpflichtung (Satz 2), nur „soweit als notwendig“ (`notwendig`). -/
  | staatsaktOderVoelkerrecht (notwendig : Wertung)
  /-- Absicherung am Ort der Hilfeleistung oder des Einsatzes (Satz 3). -/
  | amEinsatzort
  /-- Behördlich vorgeschriebene Transportbegleitung (Satz 3). -/
  | transportbegleitung
  | sonst
  deriving DecidableEq, Repr

/-- § 26 Abs 1: Dürfen diese Signale für diesen Zweck verwendet werden? Am Einsatzort und bei der Transportbegleitung nur das Blaulicht, und dort „aus Gründen der
    Verkehrssicherheit“. Ob der Zweck wirklich vorliegt, ist Eingabe.
    * @key p26/abs1/satz1
    * @key p26/abs1/satz2
    * @key p26/abs1/satz3 -/
def signaleErlaubt (z : Zweck) (s : Signale) : Wertung :=
  if !s.blaulicht && !s.folgetonhorn then ja
  else match z with
    | .gefahrImVerzug => ja
    | .staatsaktOderVoelkerrecht notwendig => notwendig
    | .amEinsatzort | .transportbegleitung => ofBool (!s.folgetonhorn)
    | .sonst => nein

/-- Befund: Ein Rettungsauto ohne eingeschaltetes Signal ist kein Einsatzfahrzeug; Blaulicht allein genügt. Am Unfallort darf das Blaulicht laufen, das
    Folgetonhorn nicht. -/
theorem signale_beispiele :
    istEinsatzfahrzeug true ⟨false, false⟩ = false ∧ istEinsatzfahrzeug true ⟨true, false⟩ = true ∧ istEinsatzfahrzeug true ⟨false, true⟩ = true ∧
    istEinsatzfahrzeug false ⟨true, true⟩ = false ∧
    signaleErlaubt .gefahrImVerzug ⟨true, true⟩ = ja ∧ signaleErlaubt (.staatsaktOderVoelkerrecht ja) ⟨true, true⟩ = ja ∧
    signaleErlaubt (.staatsaktOderVoelkerrecht nein) ⟨true, true⟩ = nein ∧ signaleErlaubt (.staatsaktOderVoelkerrecht offen) ⟨true, false⟩ = offen ∧
    signaleErlaubt (.staatsaktOderVoelkerrecht nein) ⟨false, false⟩ = ja ∧
    signaleErlaubt .amEinsatzort ⟨true, false⟩ = ja ∧ signaleErlaubt .amEinsatzort ⟨true, true⟩ = nein ∧
    signaleErlaubt .transportbegleitung ⟨true, false⟩ = ja ∧ signaleErlaubt .transportbegleitung ⟨true, true⟩ = nein ∧
    signaleErlaubt .sonst ⟨true, false⟩ = nein ∧ signaleErlaubt .sonst ⟨false, true⟩ = nein ∧ signaleErlaubt .sonst ⟨false, false⟩ = ja := by
  decide

/-! ## Rechte des Lenkers (§ 26 Abs 2 und 3) -/

/-- Verkehrsregeln, über die sich ein Einsatzfahrzeug hinwegsetzen will. -/
inductive Regel where
  /-- Verkehrsverbot oder Verkehrsbeschränkung, die nicht in Abs 3 steht (etwa Fahrverbot, Geschwindigkeitsbeschränkung, Halteverbot). -/
  | sonstigesVerbot
  /-- Rotes Licht an einer Kreuzung. -/
  | rotesLicht
  /-- Einbahnstraße oder Richtungsfahrbahn gegen die Fahrtrichtung. -/
  | gegenrichtung
  deriving DecidableEq, Repr

/-- Umstände der Einsatzfahrt. -/
structure Fahrt where
  /-- Personen werden gefährdet oder Sachen beschädigt. -/
  gefaehrdetOderBeschaedigt : Wertung
  /-- Vor dem Rotlicht wurde angehalten. -/
  angehalten : Bool
  /-- Der Lenker hat sich überzeugt, dass er niemanden gefährdet und nichts beschädigt. -/
  ueberzeugt : Bool
  /-- Der Einsatzort ist sonst nicht oder nicht in der gebotenen Zeit erreichbar. -/
  sonstNichtRechtzeitig : Wertung
  /-- Für andere Kraftfahrzeuge oder Fuhrwerke bestehen Ausnahmen vom Verbot der Gegenrichtung. -/
  ausnahmeFuerAndere : Bool
  deriving DecidableEq, Repr

/-- § 26 Abs 2 und 3: Darf sich der Lenker eines Einsatzfahrzeugs über die Regel hinwegsetzen? Nie, wenn er Personen gefährdet oder Sachen beschädigt. Bei Rot
    nur nach dem Anhalten und nach Vergewisserung; gegen die Einbahn nur, wenn der Einsatzort sonst nicht rechtzeitig erreichbar ist oder für andere
    Kraftfahrzeuge oder Fuhrwerke Ausnahmen bestehen.
    * @key p26/abs2/satz1
    * @key p26/abs2/satz2
    * @key p26/abs3/satz2
    * @key p26/abs3/satz3 -/
def darfHinwegsetzen (r : Regel) (f : Fahrt) : Wertung :=
  und (nicht f.gefaehrdetOderBeschaedigt)
    (match r with
     | .sonstigesVerbot => ja
     | .rotesLicht => ofBool (f.angehalten && f.ueberzeugt)
     | .gegenrichtung => oder f.sonstNichtRechtzeitig (ofBool f.ausnahmeFuerAndere))

/-- Eine Einsatzfahrt ohne Besonderheiten. -/
def fahrt : Fahrt := { gefaehrdetOderBeschaedigt := nein, angehalten := false, ueberzeugt := false, sonstNichtRechtzeitig := nein, ausnahmeFuerAndere := false }

/-- Befund: Auch das Einsatzfahrzeug muss bei Rot stehen bleiben und schauen, bevor es in die Kreuzung fährt. -/
theorem rotlicht_nur_nach_anhalten :
    darfHinwegsetzen .rotesLicht fahrt = nein ∧ darfHinwegsetzen .rotesLicht { fahrt with angehalten := true } = nein ∧
    darfHinwegsetzen .rotesLicht { fahrt with ueberzeugt := true } = nein ∧
    darfHinwegsetzen .rotesLicht { fahrt with angehalten := true, ueberzeugt := true } = ja ∧
    darfHinwegsetzen .rotesLicht { fahrt with angehalten := true, ueberzeugt := true, gefaehrdetOderBeschaedigt := ja } = nein ∧
    darfHinwegsetzen .sonstigesVerbot fahrt = ja ∧ darfHinwegsetzen .sonstigesVerbot { fahrt with gefaehrdetOderBeschaedigt := ja } = nein ∧
    darfHinwegsetzen .sonstigesVerbot { fahrt with gefaehrdetOderBeschaedigt := offen } = offen ∧
    darfHinwegsetzen .gegenrichtung fahrt = nein ∧ darfHinwegsetzen .gegenrichtung { fahrt with sonstNichtRechtzeitig := ja } = ja ∧
    darfHinwegsetzen .gegenrichtung { fahrt with ausnahmeFuerAndere := true } = ja ∧
    darfHinwegsetzen .gegenrichtung { fahrt with sonstNichtRechtzeitig := offen } = offen := by
  decide

/-- § 26 Abs 3 Satz 2 und § 19 Abs 2: Hat das Einsatzfahrzeug auf der Kreuzung Vorrang vor dem Querverkehr? Nach § 19 Abs 2 sonst immer; an der Kreuzung mit Lichtzeichen richtet sich
    der Vorrang aber nach der Ampel (OGH RS0075097): Hat das Einsatzfahrzeug Rot, geht der Querverkehr mit Grün vor. Dessen Pflicht, Platz zu machen (Abs 5), bleibt. -/
def vorrangVorQuerverkehr (lichtgeregelt einsatzfahrzeugHatRot : Bool) : Bool := !(lichtgeregelt && einsatzfahrzeugHatRot)

/-- Befund: Mit Blaulicht bei Rot hat man keinen Vorrang vor dem, der Grün hat. Ohne Ampel hat das Einsatzfahrzeug Vorrang. -/
theorem gruen_geht_vor :
    vorrangVorQuerverkehr true true = false ∧ vorrangVorQuerverkehr true false = true ∧ vorrangVorQuerverkehr false true = true ∧
    StVO.Vorrang.vorrang { einsatzfahrzeug := true } {} .vonLinks = .erstes := by
  decide

/-! ## Rangfolge (§ 26 Abs 4) und die anderen Straßenbenützer (Abs 3 Satz 1, Abs 5) -/

/-- Arten von Einsatzfahrzeugen in der Reihenfolge des Gesetzes. -/
inductive Einsatzart where
  | rettung
  | feuerwehr
  | sicherheitsdienst
  | sonstige
  deriving DecidableEq, Repr

/-- § 26 Abs 4: Rang beim Zusammentreffen, 1 geht vor.
    * @key p26/abs4/satz1
    * @key p26/abs4/z1
    * @key p26/abs4/z2
    * @key p26/abs4/z3
    * @key p26/abs4/z4 -/
def Einsatzart.rang : Einsatzart → Nat
  | .rettung => 1
  | .feuerwehr => 2
  | .sicherheitsdienst => 3
  | .sonstige => 4

/-- § 26 Abs 4: Wer hat beim Zusammentreffen zweier Einsatzfahrzeuge den Vorrang? Bei gleicher Art entscheidet Abs 4 nicht (`nichtGeregelt`). -/
def vorrangUnterEinsatzfahrzeugen (a b : Einsatzart) : StVO.Vorrang.Ergebnis :=
  if a.rang < b.rang then .erstes else if b.rang < a.rang then .zweites else .nichtGeregelt

/-- Befund: Die Rettung geht vor der Feuerwehr, die Feuerwehr vor der Polizei. Zwischen zwei Rettungsautos sagt § 26 nichts. Damit ist entschieden, was § 19
    Abs 2 offenlässt. -/
theorem blaulicht_rangfolge_beispiele :
    vorrangUnterEinsatzfahrzeugen .rettung .feuerwehr = .erstes ∧ vorrangUnterEinsatzfahrzeugen .sicherheitsdienst .feuerwehr = .zweites ∧
    vorrangUnterEinsatzfahrzeugen .sicherheitsdienst .sonstige = .erstes ∧ vorrangUnterEinsatzfahrzeugen .rettung .rettung = .nichtGeregelt ∧
    StVO.Vorrang.vorrang { einsatzfahrzeug := true } { einsatzfahrzeug := true } .vonRechts = .nichtGeregelt := by
  decide

/-- Der Vorrang zwischen Einsatzfahrzeugen ist widerspruchsfrei: Aus der anderen Sicht ergibt sich das vertauschte Ergebnis. -/
theorem rangfolge_vertauscht (a b : Einsatzart) :
    vorrangUnterEinsatzfahrzeugen b a = (vorrangUnterEinsatzfahrzeugen a b).tausch := by
  cases a <;> cases b <;> rfl

/-- Was jemand tut, wenn ein Einsatzfahrzeug kommt. -/
inductive Verhalten where
  /-- Platz machen. -/
  | platzMachen
  /-- Nicht Platz machen. -/
  | nichtPlatzMachen
  /-- Als Lenker eines anderen Fahrzeugs unmittelbar hinterherfahren. -/
  | unmittelbarNachfahren
  /-- Als Lenker eines anderen Fahrzeugs vor ihm in eine Kreuzung einfahren; `umPlatzZuMachen`, wenn das nur dazu dient. -/
  | vorIhmInDieKreuzung (umPlatzZuMachen : Bool)
  deriving DecidableEq, Repr

/-- § 26 Abs 5: Ist das Verhalten gegenüber einem herannahenden Einsatzfahrzeug verboten? Zum Verhalten bei Rot, um Platz zu machen, sagt Abs 5 nur, dass vor dem
    Einsatzfahrzeug in die Kreuzung gefahren werden darf, um ihm Platz zu machen; ob das auch das Rotlicht aufhebt, ist nicht gesagt.
    * @key p26/abs5/satz1
    * @key p26/abs5/satz2 -/
def abs5Verboten : Verhalten → Bool
  | .platzMachen => false
  | .nichtPlatzMachen => true
  | .unmittelbarNachfahren => true
  | .vorIhmInDieKreuzung um => !um

/-- § 26 Abs 3 Satz 1: Muss der Verkehrsposten, der auf der Kreuzung durch Arm- oder Lichtzeichen regelt, „Freie Fahrt“ geben? Einsatzfahrzeugen ja.
    * @key p26/abs3/satz1 -/
def freieFahrtGeben (postenRegelt einsatzfahrzeug : Bool) : Bool := postenRegelt && einsatzfahrzeug

/-- Befund: Hinter der Rettung herfahren ist verboten; vor ihr in die Kreuzung fahren darf man nur, um ihr Platz zu machen. -/
theorem platz_machen_beispiele :
    abs5Verboten .platzMachen = false ∧ abs5Verboten .nichtPlatzMachen = true ∧ abs5Verboten .unmittelbarNachfahren = true ∧
    abs5Verboten (.vorIhmInDieKreuzung true) = false ∧ abs5Verboten (.vorIhmInDieKreuzung false) = true ∧
    freieFahrtGeben true true = true ∧ freieFahrtGeben true false = false ∧ freieFahrtGeben false true = false := by
  decide

/-! ## Fahrzeuge im öffentlichen Dienst (§ 26a Abs 1, 1a) -/

/-- Regeln, von denen § 26a Abs 1 befreit oder nicht. -/
inductive Dienstregel where
  | halteOderParkverbot
  | geschwindigkeitsbeschraenkung
  /-- Fahrverbote nach § 52 lit a Z 1, 6a bis 6d, 7a, 7b, 8a bis 8c. -/
  | genanntesFahrverbot
  /-- Verbote, zum linken Fahrbahnrand zuzufahren (§ 7 Abs 4). -/
  | zufahrenLinkerRand
  /-- Fahrstreifen oder Straße für Omnibusse. -/
  | busspur
  /-- Radfahranlage. -/
  | radfahranlage
  /-- Alles andere (etwa Rotlicht, Einbahn). -/
  | andere
  deriving DecidableEq, Repr

/-- Dienste, deren Fahrzeuge § 26a Abs 1 begünstigt. -/
inductive Dienst where
  /-- Öffentlicher Sicherheitsdienst (Polizei). -/
  | sicherheitsdienst
  /-- Rettungsdienst; erst seit 1. Juli 2024 genannt. -/
  | rettung
  /-- Feuerwehr, Entminungsdienst, Militärpolizei, militärische Nachrichtendienste, Strafvollzugsverwaltung, Finanzverwaltung. -/
  | andererGenannter
  /-- Ein Dienst, den Abs 1 nicht nennt, etwa die Gemeindeverwaltung oder ein Pflegedienst. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 26a Abs 1: Nennt das Gesetz den Dienst an diesem Tag? Geprüft für Tage seit 1. Oktober 2022. -/
def Dienst.genannt (amTag : Datum) : Dienst → Bool
  | .sicherheitsdienst | .andererGenannter => true
  | .rettung => (⟨2024, 7, 1⟩ : Datum).le amTag
  | .nichtGenannt => false

/-- Eine Dienstfahrt. -/
structure Dienstfahrt where
  amTag : Datum
  dienst : Dienst
  /-- Für die ordnungsgemäße Ausübung des Dienstes erforderlich. -/
  erforderlich : Wertung
  /-- Für die ordnungsgemäße Ausübung des Dienstes unerlässlich (strenger; nur für Radfahranlagen). -/
  unerlaesslich : Wertung
  /-- Einspurig mit höchstens 45 km/h Bauartgeschwindigkeit. -/
  einspurigBis45 : Bool
  /-- Personen werden gefährdet, Sachen beschädigt oder der Radverkehr übermäßig behindert. -/
  gefaehrdetOderBehindertRad : Wertung
  deriving DecidableEq, Repr

/-- § 26a Abs 1: Darf sich der Lenker auf der Dienstfahrt, auch ohne Blaulicht, über die Regel hinwegsetzen? Busspuren darf er benützen („auch“; dass die Fahrt
    dafür dienstlich erforderlich sein muss, ist Lesart: Satz 2 knüpft mit „Sie“ an Satz 1 an). Radfahranlagen dürfen nur langsame einspurige Fahrzeuge
    benützen und, wenn es unerlässlich ist, alle Fahrzeuge der Polizei; auf wen sich Satz 4 (nicht gefährden) bezieht, liest das Modell weit: auf alle Fälle.
    `nein` heißt: Abs 1 befreit nicht.
    * @key p26a/abs1/satz1
    * @key p26a/abs1/satz2
    * @key p26a/abs1/satz3
    * @key p26a/abs1/satz4 -/
def dienstBefreit (r : Dienstregel) (d : Dienstfahrt) : Wertung :=
  und (und (ofBool (d.dienst.genannt d.amTag)) (nicht d.gefaehrdetOderBehindertRad))
    (match r with
     | .halteOderParkverbot | .geschwindigkeitsbeschraenkung | .genanntesFahrverbot | .zufahrenLinkerRand | .busspur => d.erforderlich
     | .radfahranlage => oder (und d.erforderlich (ofBool d.einspurigBis45)) (und (ofBool (d.dienst == .sicherheitsdienst)) d.unerlaesslich)
     | .andere => nein)

/-- Dienstfahrt eines Streifenwagens, erforderlich, aber das Befahren des Radwegs nicht unerlässlich. -/
def streife : Dienstfahrt :=
  { amTag := ⟨2026, 12, 26⟩, dienst := .sicherheitsdienst, erforderlich := ja, unerlaesslich := nein, einspurigBis45 := false, gefaehrdetOderBehindertRad := nein }

/-- Befund: Die Polizei darf auf Dienstfahrten auch ohne Blaulicht im Halteverbot stehen und auf der Busspur fahren, bei Rot aber nicht weiterfahren. Den Radweg
    darf der Streifenwagen nur benützen, wenn es unerlässlich ist; andere Dienste nur mit langsamen einspurigen Fahrzeugen. -/
theorem dienstfahrt_beispiele :
    dienstBefreit .halteOderParkverbot streife = ja ∧ dienstBefreit .geschwindigkeitsbeschraenkung streife = ja ∧ dienstBefreit .genanntesFahrverbot streife = ja ∧
    dienstBefreit .zufahrenLinkerRand streife = ja ∧ dienstBefreit .busspur streife = ja ∧ dienstBefreit .andere streife = nein ∧
    dienstBefreit .halteOderParkverbot { streife with erforderlich := nein } = nein ∧ dienstBefreit .busspur { streife with erforderlich := offen } = offen ∧
    dienstBefreit .busspur { streife with gefaehrdetOderBehindertRad := ja } = nein ∧
    dienstBefreit .radfahranlage streife = nein ∧ dienstBefreit .radfahranlage { streife with unerlaesslich := ja } = ja ∧
    dienstBefreit .radfahranlage { streife with unerlaesslich := ja, dienst := .andererGenannter } = nein ∧
    dienstBefreit .radfahranlage { streife with einspurigBis45 := true, dienst := .andererGenannter } = ja ∧
    dienstBefreit .halteOderParkverbot { streife with dienst := .nichtGenannt } = nein ∧ dienstBefreit .halteOderParkverbot { streife with dienst := .rettung } = ja ∧
    dienstBefreit .halteOderParkverbot { streife with dienst := .rettung, amTag := ⟨2024, 7, 1⟩ } = ja ∧
    dienstBefreit .halteOderParkverbot { streife with dienst := .rettung, amTag := ⟨2024, 6, 30⟩ } = nein := by
  decide

/-- § 26a Abs 1 in der engeren Lesart: Satz 4 (nicht gefährden, nichts beschädigen, den Radverkehr nicht übermäßig behindern) bezieht sich nur auf Radfahranlagen. Nur zum Vergleich;
    das Modell folgt `dienstBefreit`. -/
def dienstBefreitSatz4NurRadanlagen (r : Dienstregel) (d : Dienstfahrt) : Wertung :=
  if r == .radfahranlage then dienstBefreit r d else dienstBefreit r { d with gefaehrdetOderBehindertRad := nein }

/-- Lesarten zu Satz 4: Gefährdet der Streifenwagen im Halteverbot oder auf der Busspur jemanden, ist er nach dem Modell nicht befreit, nach der engeren Lesart schon. Auf Radfahranlagen und
    ohne Gefährdung sagen beide dasselbe. -/
theorem gefaehrdungsverbot_lesarten (r : Dienstregel) (d : Dienstfahrt) :
    dienstBefreit .halteOderParkverbot { streife with gefaehrdetOderBehindertRad := ja } = nein ∧
    dienstBefreitSatz4NurRadanlagen .halteOderParkverbot { streife with gefaehrdetOderBehindertRad := ja } = ja ∧
    dienstBefreit .busspur { streife with gefaehrdetOderBehindertRad := ja } = nein ∧
    dienstBefreitSatz4NurRadanlagen .busspur { streife with gefaehrdetOderBehindertRad := ja } = ja ∧
    dienstBefreitSatz4NurRadanlagen .radfahranlage d = dienstBefreit .radfahranlage d ∧
    (d.gefaehrdetOderBehindertRad = nein → dienstBefreitSatz4NurRadanlagen r d = dienstBefreit r d) := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, ?_⟩
  intro h
  cases r <;> simp [dienstBefreitSatz4NurRadanlagen, dienstBefreit, h]

/-- Regeln, um die es in § 26a Abs 1a geht. -/
inductive Abs1aRegel where
  /-- Fahrstreifen oder Straße für Omnibusse. -/
  | busspur
  /-- Fahrverbot oder „Einfahrt verboten“ (§ 52 lit a Z 1 und 2). -/
  | fahrverbotOderEinfahrtVerboten
  /-- Vorgeschriebene Fahrtrichtung (§ 52 lit b Z 15). -/
  | vorgeschriebeneFahrtrichtung
  /-- Jede andere Regel, etwa Halteverbot oder Geschwindigkeit. -/
  | andere
  deriving DecidableEq, Repr

/-- § 26a Abs 1a: Ist ein mit Blaulicht und Folgetonhorn ausgestattetes Fahrzeug auch **außerhalb** einer Einsatzfahrt befreit? Von der Busspur immer; vom Fahrverbot
    und Einfahrt-verboten-Zeichen (§ 52 lit a Z 1 und 2) und von der vorgeschriebenen Fahrtrichtung (§ 52 lit b Z 15) nur, wenn für andere Kraftfahrzeuge und Fuhrwerke Ausnahmen
    bestehen; von anderen Regeln nach Abs 1a nie. `ausgestattet` heißt: nach den kraftfahrrechtlichen Vorschriften (§ 20 KFG); dass ein Blaulicht bloß angebracht ist, genügt nicht.
    * @key p26a/abs1a/satz1
    * @key p26a/abs1a/satz2 -/
def abs1aBefreit (r : Abs1aRegel) (ausgestattet ausnahmenFuerAndere : Bool) : Bool :=
  ausgestattet && (match r with
    | .busspur => true
    | .fahrverbotOderEinfahrtVerboten | .vorgeschriebeneFahrtrichtung => ausnahmenFuerAndere
    | .andere => false)

/-! ## Linienbus (§ 26a Abs 2 und 3) -/

/-- § 26a Abs 2: Muss dem Linienbus das Abfahren ermöglicht werden (langsamer werden, notfalls anhalten)? Im Ortsgebiet, an einer gekennzeichneten Haltestelle,
    sobald der Bus blinkt.
    * @key p26a/abs2/satz1
    * @key p26a/abs2/satz2 -/
def abfahrtErmoeglichen (linienbus ortsgebiet gekennzeichneteHaltestelle blinkt : Bool) : Bool := linienbus && ortsgebiet && gekennzeichneteHaltestelle && blinkt

/-- § 26a Abs 2 Satz 3: Hat der Buslenker seinen Teil eingehalten? Er darf erst blinken, wenn der Bus abfahrbereit ist, und darf beim Abfahren niemanden
    gefährden.
    * @key p26a/abs2/satz3 -/
def buslenkerRichtig (abfahrbereitBeimBlinken : Bool) (gefaehrdet : Wertung) : Wertung := und (ofBool abfahrbereitBeimBlinken) (nicht gefaehrdet)

/-- § 26a Abs 3: Ist das Halten auf der Busspur so, wie Abs 3 es verlangt? Während der Betriebszeiten muss der Lenker im Fahrzeug bleiben und beim Herannahen
    eines Linienfahrzeugs so rasch wie möglich wegfahren.
    * @key p26a/abs3 -/
def haltenAufBusspurRichtig (betriebszeit imFahrzeug linienfahrzeugNaht : Bool) (raschWeggefahren : Wertung) : Wertung :=
  if !betriebszeit then ja else if !imFahrzeug then nein else if linienfahrzeugNaht then raschWeggefahren else ja

/-- Befund: Blinkt der Linienbus im Ort an der Haltestelle, müssen nachkommende Autos ihn hinauslassen; im Freiland gilt das nicht. Der Bus darf dabei aber
    niemanden gefährden. -/
theorem bus_abfahrt_beispiele :
    abfahrtErmoeglichen true true true true = true ∧ abfahrtErmoeglichen true false true true = false ∧ abfahrtErmoeglichen true true true false = false ∧
    abfahrtErmoeglichen false true true true = false ∧ abfahrtErmoeglichen true true false true = false ∧
    buslenkerRichtig true nein = ja ∧ buslenkerRichtig true ja = nein ∧ buslenkerRichtig false nein = nein ∧ buslenkerRichtig true offen = offen ∧
    haltenAufBusspurRichtig true true false nein = ja ∧ haltenAufBusspurRichtig true false false ja = nein ∧
    haltenAufBusspurRichtig true true true nein = nein ∧ haltenAufBusspurRichtig true true true ja = ja ∧ haltenAufBusspurRichtig false false true nein = ja ∧
    abs1aBefreit .busspur true false = true ∧ abs1aBefreit .busspur false true = false ∧
    abs1aBefreit .fahrverbotOderEinfahrtVerboten true true = true ∧ abs1aBefreit .fahrverbotOderEinfahrtVerboten true false = false ∧
    abs1aBefreit .vorgeschriebeneFahrtrichtung true true = true ∧ abs1aBefreit .vorgeschriebeneFahrtrichtung true false = false ∧
    abs1aBefreit .andere true true = false := by
  decide

/-! ## Post, Paketdienst, Werttransport (§ 26a Abs 4) -/

/-- Dienste, die § 26a Abs 4 nennt. -/
inductive Dienstleister where
  /-- Österreichische Post AG, Telekom Austria AG und sonstige Post-, Paket-, Telekommunikations- oder Fernmeldedienste (Z 1 und 2). -/
  | postPaketTelekom
  /-- Werttransport (Z 3). -/
  | werttransport
  /-- Fernmeldebüro (Z 4). -/
  | fernmeldebuero
  /-- Im Auftrag eines Dienstes nach Z 1 bis 3 (Z 5). -/
  | imAuftrag
  /-- Alle anderen, etwa ein Handwerker oder ein Möbelhaus mit eigener Zustellung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 26a Abs 4: Darf der Lenker trotz Halte- oder Parkverbots stehen bleiben? Nur die genannten Dienste, nur bei der genannten Tätigkeit (Zustellung und Abholung
    von Postsendungen, Bargeld oder Edelmetallen, Instandhaltung von Telekommunikation, Funküberwachung: `genannteTaetigkeit`), nur soweit es der Betriebseinsatz
    erfordert und ohne den übrigen Verkehr wesentlich zu beeinträchtigen.
    * @key p26a/abs4/satz1
    * @key p26a/abs4/z1
    * @key p26a/abs4/z2
    * @key p26a/abs4/z3
    * @key p26a/abs4/z4
    * @key p26a/abs4/z5
    * @key p26a/abs4/s1 -/
def abs4Befreit (d : Dienstleister) (genannteTaetigkeit : Bool) (betriebseinsatzErfordert wesentlichBeeintraechtigt : Wertung) : Wertung :=
  und (ofBool (d != .andere && genannteTaetigkeit)) (und betriebseinsatzErfordert (nicht wesentlichBeeintraechtigt))

/-- Befund: Der Paketdienst darf beim Zustellen im Halteverbot stehen, wenn es nötig ist und den Verkehr nicht wesentlich stört; in der Mittagspause nicht. Wer keinem
    der genannten Dienste angehört, hat das Recht nicht. -/
theorem paketdienst_beispiele :
    abs4Befreit .postPaketTelekom true ja nein = ja ∧ abs4Befreit .postPaketTelekom false ja nein = nein ∧ abs4Befreit .postPaketTelekom true ja ja = nein ∧
    abs4Befreit .postPaketTelekom true nein nein = nein ∧ abs4Befreit .postPaketTelekom true ja offen = offen ∧ abs4Befreit .imAuftrag true ja nein = ja ∧
    abs4Befreit .werttransport true ja nein = ja ∧ abs4Befreit .fernmeldebuero true ja nein = ja ∧ abs4Befreit .andere true ja nein = nein := by
  decide

end AustrianLawLean.StVO.Einsatzfahrzeug
