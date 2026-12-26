import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bodenmarkierungen, Schutzwege und Leiteinrichtungen: wo und wie (§§ 55, 56, 56a, 57 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 55 (`NOR40128463`) in Kraft ab 31. Mai 2011; § 56 (`NOR12146649`) in Kraft ab 1. Juli 1983; § 56a (`NOR12151909`) in Kraft ab 1. März 1989;
§ 57 (`NOR12155426`) in Kraft ab 1. Oktober 1994.

* **Durchgezogen** sind Linien, die etwas verbieten oder gebieten, und die Randlinie. **Unterbrochen** sind Linien, die nur leiten, ordnen oder abgrenzen.
* **Farben:** grundsätzlich weiß; blau für Kurzparkzonen; gelb für Zickzacklinien sowie für Halte- und Parkverbote am Rand. Vorübergehende Markierungen haben eine andere Farbe als die ersetzten.
* **Zebrastreifen** muss es im Ort bei Ampeln und Blinklicht geben, wenn nicht anders für Fußgänger gesorgt ist, etwa durch eine Unterführung.
* **Anderswo** ist ein Schutzweg anzulegen, wenn Sicherheit und Zahl der Fußgänger das verlangen; gesichert ist er durch Ampel, gelbes Blinklicht oder das Hinweiszeichen.
* **Rückstrahler:** rechts rot, links weiß, gelb, wenn man an beiden Seiten vorbeifahren kann.

Was man bei den Markierungen tun muss, steht in `StVO.Bodenmarkierungen` und `StVO.Schutzweg`.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §55“, „StVO §56“, „StVO §57“ und nach einzelnen Absätzen; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH Ra 2021/02/0080** (`ECLI:AT:VWGH:2022:RA2021020080.L01`): Ein Halte- und Parkverbot gilt auch bei teilweise abgefahrener Linie weiter; es ist nur dann nicht mehr zu beachten, »wenn die Bodenmarkierung nicht mehr erkennbar wäre«.
* **OGH 8 Ob 148/78** (Dokumentnummer `JJR_19780927_OGH0002_0080OB00148_7800000_001`): Die Markierung einer Kurzparkzone ist nur eine Kann-Vorschrift. Fehlt sie, ändert das an der Zone nichts; siehe `StVO.Kurzparkzone`.
* **OGH RS0073415** (`ECLI:AT:OGH0002:1976:RS0073415`): »Das Überfahren einer Leitlinie ist durch das Gesetz nicht verboten.«
* **OGH RS0053083** (`ECLI:AT:OGH0002:1981:RS0053083`): Anders als die Haltelinie gebietet die Ordnungslinie nicht, an ihr anzuhalten.
* **OGH 8 Ob 199/78** (Dokumentnummer `JJR_19781205_OGH0002_0080OB00199_7800000_001`): Der Fahrbahnrand liegt an der Randlinie und nicht dort, wo der Asphalt endet.
* **VwGH 98/02/0277** (Dokumentnummer `JWR_1998020277_20010126X01`): Der durch eine Randlinie abgegrenzte Pannenstreifen gehört deshalb nicht zur Fahrbahn.
* **VwGH 2371/71** (Dokumentnummern `JWR_1971002371_19720914X01` und `JWR_1971002371_19720914X02`): Beim Schutzweg an der Ampel sind weder Blinklicht noch Hinweiszeichen zusätzlich nötig. Das Blinklicht darf auch über der Kreuzungsmitte hängen.
* **OGH 2 Ob 298/00p** (Dokumentnummern `JJR_20001123_OGH0002_0020OB00298_00P0000_001` und `JJR_20001123_OGH0002_0020OB00298_00P0000_002`): Auch Stahlsäulen sind Leiteinrichtungen. Sie sind kein Verkehrshindernis und nur nach § 57 zu kennzeichnen.

## Befunde

* **Halb abgefahrene gelbe Linie** (`verbot_beispiele`): Das Verbot gilt, solange man die Linie erkennt.
* **Unterführung statt Zebrastreifen** (`schutzweg_beispiele`): Auch an einer Ampel im Ort muss es dann keinen Schutzweg geben.
* **Zebrastreifen ohne Ampel** (`sicherung_beispiele`): Er braucht gelbes Blinklicht oder das blaue Hinweiszeichen.
* **Zwei Sperrlinien** (`linien_beispiele`): Sind in jeder Richtung mindestens zwei Fahrstreifen markiert, trennt eine doppelte Sperrlinie die Richtungen.

## Auslegung

* **Ampel im Ort, aber Unterführung vorhanden:** Abs 2 gilt nur für „andere“ Stellen. Das Modell verlangt dort deshalb auch nach Abs 2 keinen Schutzweg.
* **Farbe der vorübergehenden Markierung:** Das Gesetz verlangt nur eine „andere“ Farbe und nennt keine.
* **Kein Anspruch:** §§ 56 und 56a richten sich an die Behörde und den Straßenerhalter. Ob jemand einen Schutzweg verlangen kann, prüft das Modell nicht.

## Zeitlicher Bereich

* Gelbe Linien für Halte- und Parkverbote am Fahrbahnrand regelt § 55 Abs 8 seit 31. Mai 2011. Die Pflicht zu Randlinien außerhalb des Ortes gilt seit 1. Oktober 1994. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Maße und genaue Ausführung: Bodenmarkierungsverordnung.
* @nicht-modelliert p55/abs1: Kann-Vorschrift über Arten von Markierungen.
* @nicht-modelliert p55/abs4/satz2: siehe `StVO.HaltenParken`; Parkverbot durch Zickzacklinie, hier nur ihre Farbe.
* @nicht-modelliert p55/abs5/satz1: siehe `StVO.Bodenmarkierungen`; Leitlinie neben der Sperrlinie.
* @nicht-modelliert p55/abs7: Technik der Markierung (Beschichtung, Beläge, Steine).
* @nicht-modelliert p55/abs8/satz3: Anmerkung des RIS zum aufgehobenen Abs 9.
* @nicht-modelliert p57/abs1/satz1-3: Kann-Vorschriften über Leit- und Sicherungseinrichtungen.
* @nicht-modelliert p57/abs2/satz5: Lichtquelle statt Rückstrahler in derselben Farbe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 56a, 57 StVO | `linien_beispiele`, `verbot_beispiele`, `schutzweg_beispiele`, `sicherung_beispiele`, `rueckstrahler_beispiele`

namespace AustrianLawLean.StVO.Leiteinrichtungen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Bodenmarkierungen (§ 55) -/

/-- Arten von Bodenmarkierungen. -/
inductive Markierung where
  | sperrlinie
  /-- Haltelinie vor einer Kreuzung. -/
  | haltelinie
  /-- Zeigt den Fahrbahnrand an. -/
  | randlinie
  | leitlinie
  | ordnungslinie
  /-- Trennt die Fahrbahn von Einmündungen, Ausfahrten und Ähnlichem. -/
  | begrenzungslinie
  | sperrflaeche
  /-- Parkverbot durch Zickzacklinie. -/
  | zickzacklinie
  | kurzparkzone
  /-- Halteverbot durch gelbe Linie (§ 24 Abs 1 lit p). -/
  | halteverbotslinie
  /-- Parkverbot durch gelbe Linie (§ 24 Abs 3 lit a). -/
  | parkverbotslinie
  /-- Ein auf die Straße gemaltes Verkehrszeichen. -/
  | verkehrszeichen
  deriving DecidableEq, Repr

/-- Ausführung einer Linie. -/
inductive Strich where
  | durchgezogen
  | unterbrochen
  /-- Schräge parallele Linien mit durchgezogenem Rand. -/
  | schraffen
  | zickzack
  deriving DecidableEq, Repr

/-- § 55 Abs 2, 3, 4 und 8: Wie ist die Linie auszuführen? `none`: Dieses Gesetz sagt es nicht.
    * @key p55/abs2
    * @key p55/abs3
    * @key p55/abs4/satz1 -/
def Markierung.strich : Markierung → Option Strich
  | .sperrlinie | .haltelinie | .randlinie | .halteverbotslinie => some .durchgezogen
  | .leitlinie | .ordnungslinie | .begrenzungslinie | .parkverbotslinie => some .unterbrochen
  | .sperrflaeche => some .schraffen
  | .zickzacklinie => some .zickzack
  | .kurzparkzone | .verkehrszeichen => none

/-- Farbe einer Markierung. -/
inductive Farbe where
  | weiss
  | gelb
  | blau
  /-- Eine andere Farbe als die ersetzte Markierung. -/
  | andereAlsErsetzte
  /-- Wie das Verkehrszeichen. -/
  | wieZeichen
  deriving DecidableEq, Repr

/-- § 55 Abs 6 und 8: Welche Farbe hat die Markierung? `voruebergehend`: Sie ersetzt eine andere Regelung für kurze Zeit, etwa in der Baustelle.
    * @key p55/abs6/satz1
    * @key p55/abs6/satz2
    * @key p55/abs8/satz1 -/
def Markierung.farbe (m : Markierung) (voruebergehend : Bool) : Farbe :=
  if voruebergehend then .andereAlsErsetzte
  else match m with
    | .zickzacklinie | .halteverbotslinie | .parkverbotslinie => .gelb
    | .kurzparkzone => .blau
    | .verkehrszeichen => .wieZeichen
    | _ => .weiss

/-- § 55 Abs 5 Satz 2: Wie viele Sperrlinien trennen die Fahrtrichtungen? Zwei, wenn in jeder Richtung mindestens zwei Fahrstreifen markiert werden müssen; sonst schreibt das Gesetz nichts vor.
    * @key p55/abs5/satz2 -/
def sperrlinienZwischenRichtungen (streifenHin streifenZurueck : Nat) : Option Nat := if 2 ≤ streifenHin ∧ 2 ≤ streifenZurueck then some 2 else none

/-- § 55 Abs 8 Satz 2: Darf die gelbe Linie hier sein? Auf der Fahrbahn außerhalb einer Randlinie, auf dem Gehsteig höchstens 30 cm vom Fahrbahnrand (`amGehsteigCm`; `none`: nicht auf dem Gehsteig).
    * @key p55/abs8/satz2 -/
def gelbeLinieRichtig (innerhalbDerRandlinie : Bool) (amGehsteigCm : Option Nat) : Bool :=
  match amGehsteigCm with
  | some cm => decide (cm ≤ 30)
  | none => !innerhalbDerRandlinie

/-- Befund: Was verbietet, ist durchgezogen; was nur leitet, ist unterbrochen. Das Parkverbot am Rand ist die Ausnahme: Seine gelbe Linie ist unterbrochen. -/
theorem linien_beispiele :
    Markierung.sperrlinie.strich = some .durchgezogen ∧ Markierung.haltelinie.strich = some .durchgezogen ∧ Markierung.randlinie.strich = some .durchgezogen ∧ Markierung.leitlinie.strich = some .unterbrochen ∧ Markierung.ordnungslinie.strich = some .unterbrochen ∧
    Markierung.begrenzungslinie.strich = some .unterbrochen ∧ Markierung.halteverbotslinie.strich = some .durchgezogen ∧ Markierung.parkverbotslinie.strich = some .unterbrochen ∧ Markierung.sperrflaeche.strich = some .schraffen ∧ Markierung.zickzacklinie.strich = some .zickzack ∧
    Markierung.kurzparkzone.strich = none ∧ Markierung.verkehrszeichen.strich = none ∧
    Markierung.sperrlinie.farbe false = .weiss ∧ Markierung.halteverbotslinie.farbe false = .gelb ∧ Markierung.parkverbotslinie.farbe false = .gelb ∧ Markierung.zickzacklinie.farbe false = .gelb ∧ Markierung.kurzparkzone.farbe false = .blau ∧
    Markierung.verkehrszeichen.farbe false = .wieZeichen ∧ Markierung.sperrlinie.farbe true = .andereAlsErsetzte ∧
    sperrlinienZwischenRichtungen 2 2 = some 2 ∧ sperrlinienZwischenRichtungen 2 1 = none ∧ sperrlinienZwischenRichtungen 1 2 = none ∧
    gelbeLinieRichtig false (some 30) = true ∧ gelbeLinieRichtig false (some 31) = false ∧ gelbeLinieRichtig false none = true ∧ gelbeLinieRichtig true none = false := by
  decide

/-- Wie gut die Linie noch zu sehen ist. -/
inductive Zustand where
  | gut
  | teilweiseAbgefahren
  | nichtMehrErkennbar
  deriving DecidableEq, Repr

/-- § 55, VwGH Ra 2021/02/0080: Muss man das Halte- oder Parkverbot am Fahrbahnrand noch beachten? Ja, solange man die Linie erkennen kann. -/
def verbotZuBeachten : Zustand → Bool
  | .gut | .teilweiseAbgefahren => true
  | .nichtMehrErkennbar => false

/-- Befund: Eine halb abgefahrene gelbe Linie gilt noch, eine nicht mehr erkennbare nicht. -/
theorem verbot_beispiele : verbotZuBeachten .gut = true ∧ verbotZuBeachten .teilweiseAbgefahren = true ∧ verbotZuBeachten .nichtMehrErkennbar = false := by
  decide

/-! ## Schutzweg und Radfahrerüberfahrt (§§ 56, 56a) -/

/-- Querung für Fußgänger oder Radfahrer. -/
inductive Querung where
  /-- Zebrastreifen (§ 56). -/
  | schutzweg
  /-- Radfahrerüberfahrt (§ 56a); `fortsetzung`: Sie ist nötig, um einen Radfahrstreifen, Radweg oder Geh- und Radweg fortzusetzen. -/
  | radfahrerueberfahrt (fortsetzung : Wertung)
  deriving DecidableEq, Repr

/-- § 56 Abs 1 und 2 Satz 1, § 56a Abs 1 und 2 Satz 1: Ist hier eine Querung anzulegen? Im Ortsgebiet bei ständig betriebener Ampel oder Blinklicht ja, wenn nicht etwa durch eine Unterführung vorgesorgt ist (`andereVorsorge`); die Radfahrerüberfahrt nur, um eine
    Radverbindung fortzusetzen. An allen anderen Stellen kommt es darauf an, ob Sicherheit und Umfang des Verkehrs es erfordern (`bedarf`).
    * @key p56/abs1
    * @key p56/abs2/satz1
    * @key p56a/abs1
    * @key p56a/abs2/satz1 -/
def anzulegen (q : Querung) (ortsgebiet lichtzeichen andereVorsorge : Bool) (bedarf : Wertung) : Wertung :=
  if ortsgebiet && lichtzeichen then
    und (ofBool (!andereVorsorge)) (match q with | .schutzweg => ja | .radfahrerueberfahrt f => f)
  else bedarf

/-- Befund: Bei der Ampel im Ort gehört ein Zebrastreifen dazu, außer es gibt eine Unterführung. Anderswo entscheidet der Bedarf. -/
theorem schutzweg_beispiele :
    anzulegen .schutzweg true true false nein = ja ∧ anzulegen .schutzweg true true true ja = nein ∧ anzulegen .schutzweg true false false nein = nein ∧ anzulegen .schutzweg true false false ja = ja ∧ anzulegen .schutzweg false true false nein = nein ∧
    anzulegen (.radfahrerueberfahrt nein) true true false ja = nein ∧ anzulegen (.radfahrerueberfahrt ja) true true false nein = ja ∧ anzulegen (.radfahrerueberfahrt nein) false true false ja = ja := by
  decide

/-- Wie die Querung gesichert ist. -/
inductive Sicherung where
  | ampel
  /-- Blinkendes gelbes Licht. -/
  | blinklicht
  /-- Hinweiszeichen „Kennzeichnung eines Schutzweges“ oder „Kennzeichnung einer Radfahrerüberfahrt“. -/
  | hinweiszeichen
  | keine
  deriving DecidableEq, Repr

/-- § 56 Abs 2 Satz 2 und Abs 3, § 56a Abs 2 Satz 2 und Abs 3: Ist die Querung ausreichend gesichert, wenn sie nicht ohnehin an einer Ampel im Ort liegt? Mit einer Ampel immer. Mit Blinklicht oder Hinweiszeichen, solange die Verkehrsverhältnisse keine Ampel erfordern.
    * @key p56/abs2/satz2
    * @key p56/abs3/satz1
    * @key p56/abs3/satz2
    * @key p56a/abs2/satz2
    * @key p56a/abs3/satz1
    * @key p56a/abs3/satz2 -/
def gesichert (s : Sicherung) (verkehrErfordertAmpel : Wertung) : Wertung :=
  match s with
  | .ampel => ja
  | .blinklicht | .hinweiszeichen => nicht verkehrErfordertAmpel
  | .keine => nein

/-- Befund: Ein Zebrastreifen ohne Ampel braucht Blinklicht oder das Hinweiszeichen; die Streifen allein genügen nicht. -/
theorem sicherung_beispiele :
    gesichert .ampel ja = ja ∧ gesichert .blinklicht nein = ja ∧ gesichert .hinweiszeichen nein = ja ∧ gesichert .hinweiszeichen ja = nein ∧ gesichert .blinklicht ja = nein ∧ gesichert .keine nein = nein ∧ gesichert .hinweiszeichen Wertung.offen = Wertung.offen := by
  decide

/-! ## Randlinien und Rückstrahler (§ 57) -/

/-- § 57 Abs 1 Satz 4: Braucht die Straße Randlinien? Außerhalb des Ortes auf Bundes- und Landesstraßen ab 5,5 m Fahrbahnbreite.
    * @key p57/abs1/satz4 -/
def randlinienNoetig (ortsgebiet bundesOderLandesstrasse : Bool) (fahrbahnbreiteCm : Nat) : Bool := !ortsgebiet && bundesOderLandesstrasse && decide (550 ≤ fahrbahnbreiteCm)

/-- Einrichtungen neben oder auf der Fahrbahn. -/
inductive Einrichtung where
  /-- Leitplanke, Leitbake oder Leitmal. -/
  | leitplankeBakeMal
  /-- Lauflichtanlage oder andere Anlage mit blinkendem Licht. -/
  | blinkanlage
  /-- Alles Übrige, etwa Leitpflock, Schneestange oder Poller. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Wo man an der Einrichtung vorbeifährt. -/
inductive Lage where
  | rechterRand
  | linkerRand
  | beideSeitenBefahrbar
  deriving DecidableEq, Repr

/-- Vorgeschriebene Farbe von Rückstrahlern oder Licht. -/
inductive Leuchtfarbe where
  | rotUndWeiss
  | gelbOderWeissgelb
  | rot
  | weiss
  | gelb
  deriving DecidableEq, Repr

/-- § 57 Abs 2 Satz 1 bis 4: Welche Farbe hat der Rückstrahler oder das Licht?
    * @key p57/abs2/satz1
    * @key p57/abs2/satz2
    * @key p57/abs2/satz3
    * @key p57/abs2/satz4 -/
def leuchtfarbe : Einrichtung → Lage → Leuchtfarbe
  | .leitplankeBakeMal, _ => .rotUndWeiss
  | .blinkanlage, _ => .gelbOderWeissgelb
  | .uebrige, .rechterRand => .rot
  | .uebrige, .linkerRand => .weiss
  | .uebrige, .beideSeitenBefahrbar => .gelb

/-- Befund (Grenzen beidseitig): Am Leitpflock leuchtet es rechts rot und links weiß; die Säule, an der man beidseits vorbeifahren kann, ist gelb. Außerorts braucht eine Landesstraße ab 5,5 m Breite Randlinien. -/
theorem rueckstrahler_beispiele :
    leuchtfarbe .uebrige .rechterRand = .rot ∧ leuchtfarbe .uebrige .linkerRand = .weiss ∧ leuchtfarbe .uebrige .beideSeitenBefahrbar = .gelb ∧ leuchtfarbe .leitplankeBakeMal .rechterRand = .rotUndWeiss ∧ leuchtfarbe .blinkanlage .linkerRand = .gelbOderWeissgelb ∧
    randlinienNoetig false true 550 = true ∧ randlinienNoetig false true 549 = false ∧ randlinienNoetig true true 600 = false ∧ randlinienNoetig false false 600 = false := by
  decide

end AustrianLawLean.StVO.Leiteinrichtungen
