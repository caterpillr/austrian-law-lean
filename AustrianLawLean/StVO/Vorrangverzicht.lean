import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StVO.Vorrang

/-!
# Abknickende Vorrangstraße, Radweg-Ende, Wartepflicht und Vorrangverzicht (§ 19 Abs 4, 6a, 6b, 7, 8, § 11 Abs 5 Satz 2 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 19 (`NOR40245672`) in Kraft ab
1. Oktober 2022, § 11 (`NOR40245669`) in Kraft ab 1. Oktober 2022.

* **Stehen bleiben heißt verzichten:** Wer sein Fahrzeug anhält, egal warum, gibt den Vorrang auf. Ausgenommen ist die Straßenbahn in der Haltestelle.
* **Sonst nur bei klarem Zeichen:** Ohne zweifelsfreien Verzicht darf man nicht losfahren. Winkt einer, gilt das nicht für die anderen.
* **Warten heißt,** niemanden mit Vorrang zu unvermitteltem Bremsen oder zum Ausweichen zu zwingen.
* **Abknickende Vorrangstraße:** Vorrang hat, wer auf ihr kommt, auch wenn er sie verlässt. Kommen beide auf ihr und einander entgegen, wartet der Linksabbieger.
* **Halt-Tafel:** Hier muss man immer anhalten, auch wenn niemand kommt.
* **Ende des Radwegs:** Wer ihn verlässt, muss warten, außer eine Radfahrerüberfahrt setzt ihn fort oder das andere Fahrzeug hat ein Vorrangzeichen gegen sich. Läuft er im Ort parallel zur Fahrbahn aus und fährt man geradeaus weiter, gilt das Reißverschlusssystem.
* **Ende des Radfahrstreifens:** Hier gilt das Reißverschlusssystem überall, auch im Freiland.

Wer Vorrang hat, steht in `StVO.Vorrang`.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §19“, dazu einzeln nach § 19 Abs 4, 6a, 7 und 8; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Weitere stehen in `StVO.Vorrang`.

*Verzicht*

* **OGH RS0074862** (`ECLI:AT:OGH0002:1984:RS0074862`): Wie lange man steht, ist egal; »es genügt, dass ein anderer Verkehrsteilnehmer den durch das Zum-Stillstand-Bringen des Fahrzeuges zum Ausdruck gebrachten Vorrangverzicht zweifelsfrei zur Kenntnis nehmen kann«.
* **OGH RS0074972** (Dokumentnummer `JJR_19660610_OGH0002_0020OB00158_6600000_002`): Auch ob man verzichten wollte, ist egal; niemand muss prüfen, warum der andere angehalten hat.
* **OGH RS0074944** (`ECLI:AT:OGH0002:1976:RS0074944`): »Kein Vorrangsverzicht, wenn der nachrangige Fahrer das vorrangige Fahrzeug erst wahrnahm, als es sich nach einem Anhalten schon wieder in Bewegung befand.«
* **OGH RS0074845** (Dokumentnummer `JJR_19720530_OGH0002_0080OB00101_7200000_005`): Der Verzicht eines Lenkers berührt den Vorrang der anderen nicht, auch nicht den eines Vorbeifahrenden.

*Warten*

* **OGH RS0074524** (`ECLI:AT:OGH0002:1969:RS0074524`): Keine Verletzung, »wenn dem Vorrangberechtigten nur eine geringfügige Ermäßigung seiner Geschwindigkeit zugemutet wird«.
* **VwGH Ra 2019/02/0162** (`ECLI:AT:VWGH:2020:RA2019020162.L01`): Das unvermittelte Bremsen oder Ablenken »ist objektiv zu verstehen«. Es genügt, dass der andere hätte bremsen müssen. Ein Unfall allein beweist die Verletzung aber nicht.
* **OGH RS0074800** (`ECLI:AT:OGH0002:1978:RS0074800`): Die Pflicht dauert, bis das Kreuzen, Einbiegen oder Einordnen beendet ist.

*Vorrangzeichen und Radwegende*

* **OGH 2 Ob 135/11h, RS0127628** (Dokumentnummer `JJR_20120119_OGH0002_0020OB00135_11H0000_001`): »Die eindeutigere Vorrangregelung des § 19 Abs 4 StVO geht der Regelung des § 19 Abs 6a StVO vor.« Hat das andere Fahrzeug ein Vorrangzeichen gegen sich, muss der Radfahrer also nicht warten.
* **OGH RS0073405** (`ECLI:AT:OGH0002:1964:RS0073405`): Das Zeichen gilt für die gesamte folgende Kreuzung.
* **OGH RS0073400** (`ECLI:AT:OGH0002:1985:RS0073400`): Auch der Gehsteig zählt zu den Verkehrsflächen, von denen kommend man nach Abs 6 warten muss.

## Befunde

* **Anhalten an der eigenen Stopptafel kostet den Vorrang** (`stehenbleiben_ist_verzicht`): Auch wer nur wegen eines Verkehrszeichens hält, gilt als verzichtend.
* **Radwegende: im Ort und im Freiland verschieden** (`radwegende_beispiele`): Läuft der Radweg im Ort parallel in die Fahrbahn ein, reiht sich der Radfahrer beim geraden Weiterfahren abwechselnd ein; im Freiland muss er warten. Endet ein Radfahrstreifen, reiht er sich auch im Freiland ein.
* **Leichtes Verlangsamen genügt nicht** für eine Verletzung des Vorrangs; das Gesetz verlangt unvermitteltes Bremsen oder Ablenken.

## Auslegung

* **Zwei Fahrzeuge auf dem Verlauf der abknickenden Vorrangstraße** oder zwei außerhalb: Es gilt wieder die Rechtsregel („ansonsten gilt Abs. 1“). Weil Abs 1 selbst den folgenden Absätzen den Vortritt lässt, muss bei Gegenverkehr der Linksabbieger warten.
* **Nebenfahrbahn und Querverkehr:** Dafür enthalten Abs 6 und 6b keine Regel. Nach OGH RS0073274 (`ECLI:AT:OGH0002:1975:RS0073274`) haben Fahrzeuge auf der Nebenfahrbahn »grundsätzlich keinen Vorrang gegenüber Fahrzeugen, die auf kreuzenden oder einmündenden Straßen fahren«, außer der Querverkehr hat schon vor der Nebenfahrbahn ein Vorrangzeichen gegen sich. Die Funktion gibt hier `none`.

## Zeitlicher Bereich

* § 19 gilt in dieser Fassung seit 1. Oktober 2022, § 11 ebenso. Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* Vertrauensgrundsatz (§ 3) und Haftung nach Unfällen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 Abs 4, 6a, 6b, 7, 8, § 11 Abs 5 Satz 2 StVO | `abknickende_vorrangstrasse`, `radwegende_beispiele`, `stehenbleiben_ist_verzicht`

namespace AustrianLawLean.StVO.Vorrangverzicht

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open StVO.Vorrang (Ergebnis Fahrzeug Lage regelAbs1 regelAbs5)

/-! ## Zusatztafel mit besonderem Verlauf (Abs 4) -/

/-- § 19 Abs 4 Satz 2: Eine Zusatztafel zeigt den besonderen Verlauf der Straße mit Vorrang. Wer auf dem dargestellten Straßenzug **kommt**, hat den Vorrang, ob er ihm
    folgt oder ihn verlässt; zwischen zwei Fahrzeugen, die beide auf ihm oder beide nicht auf ihm kommen, gilt nach dem Wortlaut („ansonsten gilt Abs. 1“) die Rechtsregel, und bei Gegenverkehr
    wartet der Linksabbieger (Abs 5), weil Abs 1 nur gilt, „sofern die folgenden Absätze nichts anderes bestimmen“.
    Einsatzfahrzeuge (Abs 2) und Fahrzeuge aus Ausfahrten (Abs 6) sind hier nicht gemeint.
    * @key p19/abs4/satz2 -/
def vorrangMitZusatztafel (aAufStrassenzug bAufStrassenzug : Bool) (a b : Fahrzeug) (l : Lage) : Ergebnis :=
  match aAufStrassenzug, bAufStrassenzug with
  | true, false => .erstes
  | false, true => .zweites
  | _, _ => (regelAbs5 a b l).getD (regelAbs1 a b l)

/-- § 19 Abs 4 Satz 3: Muss jedenfalls angehalten werden? Beim Vorschriftszeichen „Halt“ immer, auch wenn niemand kommt; bei „Vorrang geben“ nur, wenn es der Vorrang
    erfordert.
    * @key p19/abs4/satz3 -/
def anhaltenPflicht (haltTafel vorrangErfordertEs : Bool) : Bool := haltTafel || vorrangErfordertEs

/-- Befund: Auf der abknickenden Vorrangstraße hat Vorrang, wer auf ihr kommt, auch wenn er geradeaus weiterfährt und sie verlässt. Kommen beide auf ihr oder beide
    nicht auf ihr, entscheiden der Vorrang vor dem entgegenkommenden Linksabbieger und sonst die Rechtsregel. -/
theorem abknickende_vorrangstrasse (a b : Fahrzeug) (l : Lage) :
    vorrangMitZusatztafel true false a b l = .erstes ∧ vorrangMitZusatztafel false true a b l = .zweites ∧
    vorrangMitZusatztafel false false a b l = (regelAbs5 a b l).getD (regelAbs1 a b l) ∧
    vorrangMitZusatztafel true true a b l = (regelAbs5 a b l).getD (regelAbs1 a b l) :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Zwei Autos ohne Vorrang an der abknickenden Vorrangstraße: Das von rechts kommende geht vor. Kommen zwei Autos einander auf ihr entgegen, wartet, wer nach links
    abbiegt. Die Halt-Tafel verlangt auch ohne Verkehr den Stillstand. -/
theorem zusatztafel_beispiele :
    vorrangMitZusatztafel false false {} {} .vonRechts = .zweites ∧ vorrangMitZusatztafel false false {} {} .vonLinks = .erstes ∧
    vorrangMitZusatztafel true true {} { absicht := .linksEinbiegen } .entgegen = .erstes ∧ vorrangMitZusatztafel true true { absicht := .linksEinbiegen } {} .entgegen = .zweites ∧
    vorrangMitZusatztafel false false {} { absicht := .linksEinbiegen } .entgegen = .erstes ∧ vorrangMitZusatztafel true true {} {} .entgegen = .nichtGeregelt ∧
    anhaltenPflicht true false = true ∧ anhaltenPflicht false false = false ∧ anhaltenPflicht false true = true := by
  decide

/-! ## Radwegende und Nebenfahrbahn (Abs 6a und 6b) -/

/-- Wie ein Radweg oder Geh- und Radweg endet. -/
structure Radwegende where
  /-- Eine Radfahrerüberfahrt (§ 56a) setzt ihn fort. -/
  radfahrerueberfahrt : Bool
  /-- Er mündet parallel zur Fahrbahn ein. -/
  parallelEinmuendend : Bool
  ortsgebiet : Bool
  /-- Der Radfahrer behält danach die Fahrtrichtung bei. -/
  fahrtrichtungBeibehalten : Bool
  /-- Das andere Fahrzeug kommt auf einer Straße mit dem Zeichen „Vorrang geben“ oder „Halt“ (Abs 4). -/
  zeichenGegenAnderen : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 6a: Muss der Radfahrer, der den Radweg verlässt, dem fließenden Verkehr den Vorrang geben? Ja, wenn keine Radfahrerüberfahrt den Weg fortsetzt; ausgenommen der
    parallel einmündende Radweg im Ortsgebiet mit beibehaltener Fahrtrichtung, dort gilt das Reißverschlusssystem (§ 11 Abs 5 Satz 2).
    Hat das andere Fahrzeug ein Vorrangzeichen gegen sich, geht Abs 4 vor (OGH RS0127628). `false` heißt nur, dass Abs 6a die Pflicht
    nicht auferlegt.
    * @key p19/abs6a -/
def radfahrerWartepflichtig (r : Radwegende) : Bool :=
  !r.zeichenGegenAnderen && !r.radfahrerueberfahrt && !(r.parallelEinmuendend && r.ortsgebiet && r.fahrtrichtungBeibehalten)

/-- Welche Spur für den Radfahrer endet oder nicht weiter befahrbar ist. -/
inductive Radspur where
  | radfahrstreifen
  /-- Radweg oder Geh- und Radweg; `parallelEinmuendend`: Er läuft parallel zur Fahrbahn in sie ein; `fahrtrichtungBeibehalten`: Der Radfahrer behält danach die Fahrtrichtung bei. -/
  | radweg (parallelEinmuendend fahrtrichtungBeibehalten : Bool)
  deriving DecidableEq, Repr

/-- § 11 Abs 5 Satz 2: Gilt das Reißverschlusssystem auch für den Radfahrer, dessen Spur endet oder nicht durchgehend befahrbar ist? Beim Radfahrstreifen überall; beim Radweg nur im
    Ortsgebiet, wenn er parallel einmündet und der Radfahrer die Fahrtrichtung beibehält.
    * @key p11/abs5/satz2 -/
def reissverschlussFuerRad (s : Radspur) (ortsgebiet : Bool) : Bool :=
  match s with
  | .radfahrstreifen => true
  | .radweg parallel beibehalten => ortsgebiet && parallel && beibehalten

/-- § 11 Abs 5 Satz 2 und § 19 Abs 6a passen zusammen: Ohne Radfahrerüberfahrt und ohne Vorrangzeichen gegen den anderen muss der Radfahrer am Ende des Radwegs genau dann warten, wenn das
    Reißverschlusssystem nicht gilt. -/
theorem radwegende_entweder_reissverschluss_oder_warten (parallel ortsgebiet beibehalten : Bool) :
    radfahrerWartepflichtig ⟨false, parallel, ortsgebiet, beibehalten, false⟩ = !reissverschlussFuerRad (.radweg parallel beibehalten) ortsgebiet := by
  cases parallel <;> cases ortsgebiet <;> cases beibehalten <;> rfl

/-- § 19 Abs 6b: Hat das Fahrzeug auf der Nebenfahrbahn Vorrang gegenüber dem anderen? Gegenüber Fahrzeugen aus Fußgängerzonen, Wohnstraßen, Ausfahrten, Garagen, Parkplätzen, Tankstellen,
    Feldwegen und dergleichen ja; gegenüber dem fließenden Verkehr nicht (Abs 6). `none`: Abs 6 und 6b entscheiden nicht (Querverkehr auf Straßen).
    * @key p19/abs6b -/
def nebenfahrbahnVorrang (anderesAusAusfahrtOderDergleichen anderesFliessenderVerkehrDerHauptfahrbahn : Bool) : Option Bool :=
  if anderesAusAusfahrtOderDergleichen then some true else if anderesFliessenderVerkehrDerHauptfahrbahn then some false else none

/-- Befund: Endet der Radweg im Ort parallel zur Fahrbahn und fährt das Rad geradeaus weiter, gilt das Reißverschlusssystem; im Freiland oder beim Queren muss es warten, außer das andere
    Fahrzeug hat „Vorrang geben“ oder „Halt“ gegen sich. Endet ein Radfahrstreifen, gilt das Reißverschlusssystem auch im Freiland. -/
theorem radwegende_beispiele :
    radfahrerWartepflichtig ⟨false, true, true, true, false⟩ = false ∧ radfahrerWartepflichtig ⟨false, true, false, true, false⟩ = true ∧
    radfahrerWartepflichtig ⟨false, false, true, true, false⟩ = true ∧ radfahrerWartepflichtig ⟨false, true, true, false, false⟩ = true ∧
    radfahrerWartepflichtig ⟨true, false, false, false, false⟩ = false ∧ radfahrerWartepflichtig ⟨false, false, true, true, true⟩ = false ∧
    reissverschlussFuerRad .radfahrstreifen false = true ∧ reissverschlussFuerRad .radfahrstreifen true = true ∧
    reissverschlussFuerRad (.radweg true true) true = true ∧ reissverschlussFuerRad (.radweg true true) false = false ∧
    nebenfahrbahnVorrang true false = some true ∧ nebenfahrbahnVorrang false true = some false ∧ nebenfahrbahnVorrang false false = none := by
  decide

/-! ## Wartepflicht und Verzicht (Abs 7 und 8) -/

/-- § 19 Abs 7: Hat der Wartepflichtige den Vorrang verletzt? Wenn er durch Kreuzen, Einbiegen oder Einordnen den anderen zu unvermitteltem Bremsen **oder** zum Ablenken nötigt; ein
    bloß leichtes Verlangsamen genügt nicht (OGH RS0074524). Es zählt, ob das Bremsen oder Ablenken objektiv nötig wäre, nicht, ob der andere wirklich gebremst hat (VwGH Ra 2019/02/0162).
    * @key p19/abs7 -/
def vorrangVerletzt (kreuztBiegtOderOrdnetEin : Bool) (unvermitteltesBremsen ablenken : Wertung) : Wertung :=
  und (ofBool kreuztBiegtOderOrdnetEin) (oder unvermitteltesBremsen ablenken)

/-- Was der Vorrangberechtigte tut. -/
inductive Zeichen where
  /-- Er gibt deutlich erkennbar zu verstehen, dass er verzichtet. -/
  | deutlicherVerzicht
  /-- Er bringt sein Fahrzeug zum Stillstand, aus welchem Grund immer. -/
  | bleibtStehen
  /-- Er hat angehalten, fährt aber schon wieder, als der Wartepflichtige ihn erst wahrnimmt. -/
  | faehrtSchonWieder
  /-- Schienenfahrzeug, das in einer Haltestelle steht. -/
  | schienenfahrzeugInHaltestelle
  /-- Er wird langsamer oder gibt ein undeutliches Zeichen. -/
  | undeutlich
  | nichts
  deriving DecidableEq, Repr

/-- § 19 Abs 8 Satz 1 bis 3: Gilt das Verhalten gegenüber dem Wartepflichtigen als Verzicht auf den Vorrang? Stehenbleiben immer, auch wenn ein Gebot es verlangt; ausgenommen das
    Schienenfahrzeug in der Haltestelle. Wer ihn erst sieht, wenn er schon wieder fährt, kann sich nicht darauf berufen (OGH RS0074944). Ohne zweifelsfreies Zeichen darf der Wartepflichtige keinen Verzicht annehmen.
    * @key p19/abs8/satz1
    * @key p19/abs8/satz2 -/
def Zeichen.verzicht : Zeichen → Bool
  | .deutlicherVerzicht | .bleibtStehen => true
  | .faehrtSchonWieder | .schienenfahrzeugInHaltestelle | .undeutlich | .nichts => false

/-- § 19 Abs 8 Satz 3: Darf der Wartepflichtige fahren, wenn mehrere andere Vorrang haben? Nur, wenn **jeder** von ihnen erkennbar verzichtet; der Verzicht des einen gilt nicht für die
    anderen.
    * @key p19/abs8/satz3 -/
def alleVerzichten (vorrangberechtigte : List Zeichen) : Bool := vorrangberechtigte.all Zeichen.verzicht

/-- Befund: Wer stehen bleibt, verzichtet, auch an der eigenen Stopptafel; die Straßenbahn in der Haltestelle nicht. Winkt einer durch, gilt das nicht für den nächsten. -/
theorem stehenbleiben_ist_verzicht :
    Zeichen.verzicht .bleibtStehen = true ∧ Zeichen.verzicht .deutlicherVerzicht = true ∧ Zeichen.verzicht .schienenfahrzeugInHaltestelle = false ∧
    Zeichen.verzicht .faehrtSchonWieder = false ∧ Zeichen.verzicht .undeutlich = false ∧ Zeichen.verzicht .nichts = false ∧
    alleVerzichten [.deutlicherVerzicht, .nichts] = false ∧ alleVerzichten [.deutlicherVerzicht, .bleibtStehen] = true ∧
    vorrangVerletzt true ja nein = ja ∧ vorrangVerletzt true nein ja = ja ∧ vorrangVerletzt true nein nein = nein ∧ vorrangVerletzt false ja ja = nein ∧
    vorrangVerletzt true offen nein = offen := by
  decide

end AustrianLawLean.StVO.Vorrangverzicht
