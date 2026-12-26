import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fahrradstraße, Fußgängerzone, Wohnstraße, Begegnungszone, Schulstraße (§§ 67, 76a bis 76d StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 67 (`NOR40245685`), § 76b (`NOR40245690`) und § 76d (`NOR40245698`) in Kraft ab 1. Oktober 2022; § 76a (`NOR40276992`) in Kraft ab 1. Mai 2026;
§ 76c (`NOR40147695`) in Kraft ab 31. März 2013.

* **Fußgängerzone:** Fahren ist verboten, auch mit dem Rad, wenn die Verordnung es nicht erlaubt. Schieben darf man das Rad immer. Ausgenommen sind etwa Müllabfuhr, Feuerwehr und dringende Reparaturen.
* **Wohnstraße:** Radfahren und Zu- und Abfahren sind erlaubt, Durchfahren mit dem Auto nicht. Man darf auf der Fahrbahn gehen und spielen.
* **Begegnungszone:** Alle dürfen fahren, höchstens 20 km/h, wenn verordnet 30. Fußgänger dürfen die ganze Fahrbahn benützen.
* **Fahrradstraße:** Autos dürfen queren sowie zu- und abfahren, höchstens mit 30 km/h.
* **Schulstraße:** Erlaubt sind Radfahren und das Zu- und Abfahren von Anrainern und einigen anderen.
* **Schrittgeschwindigkeit** gilt in Fußgängerzone, Wohnstraße und Schulstraße. Wer aus der Wohnstraße herausfährt, muss warten.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §67“, „StVO §76a“ bis „StVO §76d“ und nach § 76a Abs 1 und 2; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zur Begegnungszone, zur Schulstraße und zur Fahrradstraße gab es keinen; die Treffer zu § 67 betreffen frühere Fassungen mit anderem Inhalt.

* **OGH RS0075449** (`ECLI:AT:OGH0002:1977:RS0075449`): Die Fußgängerzone soll »nach Möglichkeit von jedem Fahrzeugverkehr freigehalten werden«.
* **OGH RS0129284** (`ECLI:AT:OGH0002:2014:RS0129284`): Spielen und Laufräder kleiner Kinder sind in der Fußgängerzone nur verboten, wenn sie Fußgänger oder den erlaubten Verkehr gefährden oder behindern.
* **OGH RS0111362** (`ECLI:AT:OGH0002:1998:RS0111362`): In der Wohnstraße darf nur mit »fahrzeugähnlichem Kinderspielzeug« gespielt werden. Ein Rad zum Spielen muss daher ein Kinderfahrrad sein: Felge höchstens 300 mm, höchstens 5 km/h.
* **VwGH 92/02/0266** (Dokumentnummer `JWR_1992020266_19921216X02`): Was das Zeichen „Wohnstraße“ verbietet, ergibt sich erst aus § 76b.

## Befunde

* **Rad in der Fußgängerzone** (`zonen_beispiele`): Ohne Erlaubnis in der Verordnung ist es verboten, in Wohnstraße, Schulstraße und Fahrradstraße dagegen ausdrücklich erlaubt.
* **E-Scooter wie das Rad** (`roller_in_zonen`): Durch Wohnstraße, Fahrradstraße und Schulstraße darf man auch mit dem E-Scooter fahren, durch die Fußgängerzone nur, wenn die Verordnung es zulässt.
* **Schutz der Fußgänger ist verschieden formuliert** (`ruecksicht_beispiele`): In Wohnstraße, Begegnungszone und Schulstraße darf man sie nicht behindern oder gefährden. Für die Fußgängerzone steht das nicht in § 76a.
* **Spielen auf der Fahrbahn** (`fahrbahn_beispiele`) ist ausdrücklich nur in der Wohnstraße gestattet.

## Auslegung

* **E-Scooter und „Fahrradverkehr“:** Für Wohnstraße, Fahrradstraße und Schulstraße nennt das Gesetz nur den Fahrradverkehr. Das Modell lässt dort auch den E-Scooter zu: Nach den Materialien (ErläutRV 411 BlgNR 28. GP, zu § 68a) darf er auf allen Fahrbahnen fahren, auf denen das Radfahren zulässig ist, ausdrücklich auch in Wohnstraßen.
* **Schulstraße, „zum Zwecke des Zu- und Abfahrens“:** Ob diese Worte nur für Anrainer gelten oder auch für Müllabfuhr, Feuerwehr und die anderen Genannten, lässt der Satzbau offen. Fahren diese durch, ist das Ergebnis `offen`.
* **Krankentransport in der Fahrradstraße:** § 67 verweist auf die Fahrzeuge des § 76a Abs 5. Das Modell verlangt daher auch dort, dass der Transport in dieser Straße beginnt oder endet.
* **„gegebenenfalls“ bei Straßenbahn und Linienbus** (§ 76a Abs 5 lit a) bedeutet nach dem Modell: wenn dort eine Linie verkehrt.

## Zeitlicher Bereich

* Seit 1. Mai 2026 kann die Behörde auch E-Scooter in der Fußgängerzone zulassen (§ 76a Abs 2 Z 3). Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Einsatzfahrzeuge (§ 26) und Dienstfahrten (§ 26a): `Einsatzfahrzeug`. Halten und Parken: `HaltenParken`, `Behindertenausweis`. Ausnahmen im Einzelfall: `Ausnahmebewilligung`. Spielen auf der Straße im Übrigen: `SpielUndWintersport`.
* @nicht-modelliert p67/abs4: siehe `StVO.Verkehrsverordnung`; Kundmachung durch Zeichen am Anfang und Ende.
* @nicht-modelliert p76a/abs1/satz4: siehe `StVO.Ausnahmebewilligung`; Ausnahmen nach § 45.
* @nicht-modelliert p76a/abs3: siehe `StVO.Verkehrsverordnung`; Kundmachung.
* @nicht-modelliert p76a/abs4: Angaben im blauen Feld statt auf einer Zusatztafel; Form des Zeichens.
* @nicht-modelliert p76b/abs5: siehe `StVO.Verkehrsverordnung`; Kundmachung.
* @nicht-modelliert p76c/abs5: siehe `StVO.Verkehrsverordnung`; Kundmachung.
* @nicht-modelliert p76d/abs1/satz2: Bedachtnahme auf Schultage und Tageszeiten; Abwägung der Behörde.
* @nicht-modelliert p76d/abs2/satz5: Bestätigung für die ermächtigten Personen.
* @nicht-modelliert p76d/abs5: siehe `StVO.Verkehrsverordnung`; Kundmachung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67, 76a, 76b, 76c, 76d StVO | `zonen_beispiele`, `ausgenommene_beispiele`, `roller_in_zonen`, `zonentempo_beispiele`, `ruecksicht_beispiele`, `fahrbahn_beispiele`, `freigabe_beispiele`, `stvo_zonenverordnung`

namespace AustrianLawLean.StVO.Verkehrszonen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wer darf fahren -/

/-- Die fünf Arten von Straßen mit eigenen Regeln. -/
inductive Zone where
  | fahrradstrasse
  | fussgaengerzone
  | wohnstrasse
  | begegnungszone
  | schulstrasse
  deriving DecidableEq, Repr

/-- Womit oder wozu gefahren wird. Ob es ein bloßes Zu- und Abfahren ist, fragt `darfBefahren` getrennt. -/
inductive Fahrt where
  | fahrrad
  | radGeschoben
  | eScooter
  | strassendienst
  | muellabfuhr
  /-- Straßenbahn oder Bus einer Linie, die dort verkehrt. -/
  | linienverkehr
  /-- Notwendiges Fahrzeug für eine unaufschiebbare Reparatur eines unvorhersehbaren Gebrechens; ob das zutrifft. -/
  | dringendeReparatur (trifftZu : Wertung)
  | sicherheitsdienst (imDienst : Bool)
  | strafvollzug (imDienst : Bool)
  | feuerwehr (imDienst : Bool)
  /-- `inDerZone`: Der Transport beginnt oder endet dort. -/
  | krankentransport (inDerZone : Bool)
  /-- Schülertransport nach § 106 Abs 10 KFG. -/
  | schuelertransport
  | abschleppdienstOderPannenhilfe
  | anrainer
  /-- Ladetätigkeit; `ladezeit`: in der Zeit, die die Verordnung dafür bestimmt. -/
  | ladetaetigkeit (ladezeit : Bool)
  /-- Mit Ausweis nach § 29b oder beim Befördern eines Inhabers. -/
  | mitAusweis29b (ladezeit : Bool)
  /-- Alle anderen, etwa das private Auto. -/
  | andere
  deriving DecidableEq, Repr

/-- § 76a Abs 5: Gehört das Fahrzeug zu den immer ausgenommenen?
    * @key p76a/abs5/satz1
    * @key p76a/abs5/lita
    * @key p76a/abs5/litb
    * @key p76a/abs5/litc
    * @key p76a/abs5/litd
    * @key p76a/abs5/s1 -/
def Fahrt.immerAusgenommen : Fahrt → Wertung
  | .strassendienst | .muellabfuhr | .linienverkehr => ja
  | .dringendeReparatur w => w
  | .sicherheitsdienst d | .strafvollzug d | .feuerwehr d => ofBool d
  | .krankentransport i => ofBool i
  | .fahrrad | .radGeschoben | .eScooter | .schuelertransport | .abschleppdienstOderPannenhilfe | .anrainer | .ladetaetigkeit _ | .mitAusweis29b _ | .andere => nein

/-- §§ 67, 76a bis 76d: Darf man die Zone befahren? `zuUndAbfahren`: nur, um dort zu- oder abzufahren. `verordnungErlaubt`: Die Verordnung lässt diese Fahrt zu (§ 67 Abs 2, § 76a Abs 2 und 2a, § 76d Abs 2 Satz 3); für die Wohnstraße sieht § 76b das nicht vor.
    Ausnahmebewilligungen und Einsatzfahrten sind nicht berücksichtigt.
    * @key p67/abs1/satz2
    * @key p76a/abs1/satz3
    * @key p76a/abs2a/satz2
    * @key p76b/abs1/satz2
    * @key p76d/abs2/satz1
    * @key p76d/abs2/satz2
    * @key p76d/abs2/satz3 -/
def darfBefahren (z : Zone) (f : Fahrt) (zuUndAbfahren verordnungErlaubt : Bool) : Wertung :=
  match z with
  | .begegnungszone => ja
  | .fahrradstrasse => if zuUndAbfahren || verordnungErlaubt || f == .fahrrad || f == .eScooter || f == .radGeschoben then ja else f.immerAusgenommen
  | .fussgaengerzone => if verordnungErlaubt || f == .radGeschoben || f == .ladetaetigkeit true || f == .mitAusweis29b true then ja else f.immerAusgenommen
  | .wohnstrasse =>
    if zuUndAbfahren then ja else match f with
      | .fahrrad | .eScooter | .radGeschoben | .strassendienst | .muellabfuhr => ja
      | .sicherheitsdienst d | .strafvollzug d | .feuerwehr d => ofBool d
      | .linienverkehr | .dringendeReparatur _ | .krankentransport _ | .schuelertransport | .abschleppdienstOderPannenhilfe | .anrainer | .ladetaetigkeit _ | .mitAusweis29b _ | .andere => nein
  | .schulstrasse =>
    match f with
      | .fahrrad | .eScooter | .radGeschoben => ja
      | .krankentransport _ | .schuelertransport | .strassendienst | .muellabfuhr | .linienverkehr | .abschleppdienstOderPannenhilfe => if zuUndAbfahren then ja else offen
      | .sicherheitsdienst d | .feuerwehr d => if d then (if zuUndAbfahren then ja else offen) else nein
      | .anrainer => ofBool (zuUndAbfahren || verordnungErlaubt)
      | .strafvollzug _ | .dringendeReparatur _ | .ladetaetigkeit _ | .mitAusweis29b _ | .andere => nein

/-- § 67 Abs 2 letzter Halbsatz: Darf man die Zone queren? In der Fahrradstraße jedenfalls. Für die anderen Zonen fehlt eine solche Regel; `none`.
    * @key p67/abs2 -/
def querenErlaubt (z : Zone) : Option Bool := if z == .fahrradstrasse then some true else none

/-- Befund: Mit dem Rad darf man durch Wohnstraße, Schulstraße und Fahrradstraße fahren, durch die Fußgängerzone nur, wenn die Verordnung es erlaubt. Das private Auto darf in die Wohnstraße nur zum Zu- und Abfahren, in die Schulstraße nur als Anrainer. -/
theorem zonen_beispiele :
    darfBefahren .fussgaengerzone .fahrrad false false = nein ∧ darfBefahren .fussgaengerzone .fahrrad true false = nein ∧ darfBefahren .fussgaengerzone .fahrrad false true = ja ∧ darfBefahren .fussgaengerzone .radGeschoben false false = ja ∧
    darfBefahren .wohnstrasse .fahrrad false false = ja ∧ darfBefahren .schulstrasse .fahrrad false false = ja ∧ darfBefahren .fahrradstrasse .fahrrad false false = ja ∧
    darfBefahren .wohnstrasse .radGeschoben false false = ja ∧ darfBefahren .schulstrasse .radGeschoben false false = ja ∧ darfBefahren .fahrradstrasse .radGeschoben false false = ja ∧
    darfBefahren .wohnstrasse .andere false false = nein ∧ darfBefahren .wohnstrasse .andere true false = ja ∧ darfBefahren .wohnstrasse .andere false true = nein ∧
    darfBefahren .fahrradstrasse .andere false false = nein ∧ darfBefahren .fahrradstrasse .andere true false = ja ∧ darfBefahren .fahrradstrasse .andere false true = ja ∧ querenErlaubt .fahrradstrasse = some true ∧ querenErlaubt .wohnstrasse = none ∧
    darfBefahren .schulstrasse .andere true false = nein ∧ darfBefahren .schulstrasse .anrainer true false = ja ∧ darfBefahren .schulstrasse .anrainer false false = nein ∧ darfBefahren .schulstrasse .anrainer false true = ja ∧
    darfBefahren .begegnungszone .andere false false = ja ∧ darfBefahren .fussgaengerzone .andere true false = nein ∧ darfBefahren .fussgaengerzone .anrainer true false = nein := by
  decide

/-- Befund: Müllabfuhr und Feuerwehr im Dienst dürfen in Fußgängerzone, Wohnstraße und Fahrradstraße. Lieferanten dürfen in die Fußgängerzone nur zur Ladezeit; dann darf auch, wer einen Behindertenausweis hat. -/
theorem ausgenommene_beispiele :
    darfBefahren .fussgaengerzone .muellabfuhr false false = ja ∧ darfBefahren .fahrradstrasse .muellabfuhr false false = ja ∧ darfBefahren .wohnstrasse .muellabfuhr false false = ja ∧ darfBefahren .wohnstrasse .strassendienst false false = ja ∧
    darfBefahren .fussgaengerzone .strassendienst false false = ja ∧ darfBefahren .fussgaengerzone .linienverkehr false false = ja ∧ darfBefahren .wohnstrasse .linienverkehr false false = nein ∧
    darfBefahren .fussgaengerzone (.feuerwehr true) false false = ja ∧ darfBefahren .fussgaengerzone (.feuerwehr false) false false = nein ∧ darfBefahren .wohnstrasse (.feuerwehr true) false false = ja ∧ darfBefahren .wohnstrasse (.sicherheitsdienst false) false false = nein ∧
    darfBefahren .fussgaengerzone (.sicherheitsdienst true) false false = ja ∧ darfBefahren .fussgaengerzone (.strafvollzug true) false false = ja ∧ darfBefahren .wohnstrasse (.strafvollzug true) false false = ja ∧ darfBefahren .schulstrasse (.strafvollzug true) true false = nein ∧
    darfBefahren .fussgaengerzone (.krankentransport true) false false = ja ∧ darfBefahren .fussgaengerzone (.krankentransport false) false false = nein ∧ darfBefahren .fussgaengerzone (.dringendeReparatur ja) false false = ja ∧
    darfBefahren .fussgaengerzone (.dringendeReparatur offen) false false = offen ∧ darfBefahren .fussgaengerzone (.ladetaetigkeit true) false false = ja ∧ darfBefahren .fussgaengerzone (.ladetaetigkeit false) false false = nein ∧
    darfBefahren .fussgaengerzone (.mitAusweis29b true) false false = ja ∧ darfBefahren .fussgaengerzone (.mitAusweis29b false) false false = nein ∧ darfBefahren .fussgaengerzone (.mitAusweis29b false) false true = ja ∧
    darfBefahren .schulstrasse .muellabfuhr true false = ja ∧ darfBefahren .schulstrasse .muellabfuhr false false = offen ∧ darfBefahren .schulstrasse (.feuerwehr true) true false = ja ∧ darfBefahren .schulstrasse (.feuerwehr true) false false = offen ∧
    darfBefahren .schulstrasse (.feuerwehr false) true false = nein ∧ darfBefahren .schulstrasse .schuelertransport true false = ja ∧ darfBefahren .schulstrasse (.krankentransport false) true false = ja ∧ darfBefahren .schulstrasse .abschleppdienstOderPannenhilfe true false = ja ∧
    darfBefahren .schulstrasse .linienverkehr true false = ja ∧ darfBefahren .schulstrasse .strassendienst true false = ja ∧ darfBefahren .schulstrasse (.sicherheitsdienst true) true false = ja ∧ darfBefahren .schulstrasse (.dringendeReparatur ja) true false = nein := by
  decide

/-- Befund: Der E-Scooter darf dort fahren, wo das Rad fahren darf; in der Fußgängerzone nur, wenn die Verordnung es zulässt. -/
theorem roller_in_zonen :
    darfBefahren .begegnungszone .eScooter false false = ja ∧ darfBefahren .fussgaengerzone .eScooter false false = nein ∧ darfBefahren .fussgaengerzone .eScooter false true = ja ∧
    darfBefahren .wohnstrasse .eScooter false false = ja ∧ darfBefahren .wohnstrasse .eScooter true false = ja ∧ darfBefahren .fahrradstrasse .eScooter false false = ja ∧ darfBefahren .fahrradstrasse .eScooter true false = ja ∧
    darfBefahren .schulstrasse .eScooter false false = ja := by
  decide

/-! ## Tempo und Rücksicht -/

/-- Wie schnell man höchstens fahren darf. -/
inductive Tempo where
  | schritt
  | kmh (n : Nat)
  /-- Schienenfahrzeuge in der Fußgängerzone: nach dem Eisenbahnrecht. -/
  | eisenbahnrecht
  deriving DecidableEq, Repr

/-- § 67 Abs 3 Satz 1, § 76a Abs 6 Satz 2 und 3, § 76b Abs 3 Satz 1, § 76c Abs 2 und 6, § 76d Abs 4: Höchstgeschwindigkeit. `erhoeht`: Die Verordnung erlaubt in der Begegnungszone 30 km/h.
    * @key p67/abs3/satz1
    * @key p76a/abs6/satz2
    * @key p76a/abs6/satz3
    * @key p76b/abs3/satz1
    * @key p76c/abs2/satz1
    * @key p76d/abs4 -/
def hoechsttempo (z : Zone) (schienenfahrzeug erhoeht : Bool) : Tempo :=
  match z with
  | .fahrradstrasse => .kmh 30
  | .fussgaengerzone => if schienenfahrzeug then .eisenbahnrecht else .schritt
  | .wohnstrasse | .schulstrasse => .schritt
  | .begegnungszone => .kmh (if erhoeht then 30 else 20)

/-- § 76c Abs 6: Darf die Behörde in der Begegnungszone 30 km/h erlauben?
    * @key p76c/abs6 -/
def tempoErhoehungZulaessig (dientLeichtigkeitUndFluessigkeit bedenkenSicherheit : Wertung) : Wertung := und dientLeichtigkeitUndFluessigkeit (nicht bedenkenSicherheit)

/-- Befund: In Fußgängerzone, Wohnstraße und Schulstraße gilt Schrittgeschwindigkeit, auch für Radfahrer. Dreißig in der Begegnungszone braucht eine Verordnung. -/
theorem zonentempo_beispiele :
    hoechsttempo .fussgaengerzone false false = .schritt ∧ hoechsttempo .fussgaengerzone true false = .eisenbahnrecht ∧ hoechsttempo .wohnstrasse false false = .schritt ∧ hoechsttempo .schulstrasse false false = .schritt ∧
    hoechsttempo .begegnungszone false false = .kmh 20 ∧ hoechsttempo .begegnungszone false true = .kmh 30 ∧ hoechsttempo .fahrradstrasse false false = .kmh 30 ∧
    tempoErhoehungZulaessig ja nein = ja ∧ tempoErhoehungZulaessig ja ja = nein ∧ tempoErhoehungZulaessig nein nein = nein := by
  decide

/-- § 67 Abs 3 Satz 2, § 76b Abs 3, § 76c Abs 2, § 76d Abs 4: Verbietet die Regel der Zone dem Lenker eigens, Fußgänger (`rad = false`) oder Radfahrer (`rad = true`) zu gefährden oder zu behindern? `false` heißt nur, dass es dort nicht eigens steht;
    die allgemeinen Pflichten bleiben.
    * @key p67/abs3/satz2
    * @key p76c/abs2/satz2 -/
def eigensGeschuetzt (z : Zone) (rad kraftfahrzeug : Bool) : Bool :=
  match z with
  | .fahrradstrasse => rad
  | .fussgaengerzone => false
  | .wohnstrasse => true
  | .begegnungszone => !rad || kraftfahrzeug
  | .schulstrasse => !rad

/-- Müssen Lenker einen der Verkehrssicherheit entsprechenden Seitenabstand von Häusern, Bäumen und Ähnlichem halten? Für die Fahrradstraße steht das nicht eigens im Gesetz. -/
def seitenabstandEigens (z : Zone) : Bool := z != .fahrradstrasse

/-- § 76a Abs 6 Satz 1: Darf man an dieser Stelle in die Zone einfahren? Nur in der Fußgängerzone braucht es eine dafür vorgesehene Stelle.
    * @key p76a/abs6/satz1 -/
def einfahrtsstelleRichtig (z : Zone) (vorgesehen : Bool) : Bool := z != .fussgaengerzone || vorgesehen

/-- § 76b Abs 3 Satz 2: Muss man beim Ausfahren dem Verkehr außerhalb Vorrang geben? Eigens geregelt nur für die Wohnstraße; im Übrigen gilt § 19.
    * @key p76b/abs3/satz2 -/
def beimAusfahrenWarten (z : Zone) : Bool := z == .wohnstrasse

/-- Befund: In der Begegnungszone müssen Autos auf Radfahrer Rücksicht nehmen, Radfahrer aufeinander nach dieser Regel nicht. Für die Fußgängerzone fehlt ein eigener Satz. -/
theorem ruecksicht_beispiele :
    eigensGeschuetzt .begegnungszone true true = true ∧ eigensGeschuetzt .begegnungszone true false = false ∧ eigensGeschuetzt .begegnungszone false false = true ∧ eigensGeschuetzt .fussgaengerzone false true = false ∧
    eigensGeschuetzt .wohnstrasse true true = true ∧ eigensGeschuetzt .wohnstrasse false false = true ∧ eigensGeschuetzt .schulstrasse false true = true ∧ eigensGeschuetzt .schulstrasse true true = false ∧
    eigensGeschuetzt .fahrradstrasse true true = true ∧ eigensGeschuetzt .fahrradstrasse false true = false ∧
    seitenabstandEigens .wohnstrasse = true ∧ seitenabstandEigens .fahrradstrasse = false ∧ einfahrtsstelleRichtig .fussgaengerzone false = false ∧ einfahrtsstelleRichtig .fussgaengerzone true = true ∧ einfahrtsstelleRichtig .wohnstrasse false = true ∧
    beimAusfahrenWarten .wohnstrasse = true ∧ beimAusfahrenWarten .begegnungszone = false := by
  decide

/-! ## Fußgänger auf der Fahrbahn -/

/-- § 76a Abs 7 Satz 1, § 76b Abs 2 Satz 1, § 76c Abs 3 Satz 1, § 76d Abs 3 Satz 1: Erlaubt die Regel der Zone Fußgängern eigens, auf der Fahrbahn zu gehen? Für die Fahrradstraße sagt § 67 nichts (`none`); dort gilt § 76 (`Fussverkehr.gehort`).
    * @key p76a/abs7/satz1
    * @key p76c/abs3/satz1
    * @key p76d/abs3/satz1 -/
def fahrbahnFuerFussgaenger (z : Zone) : Option Bool := if z = .fahrradstrasse then none else some true

/-- § 76b Abs 2 Satz 1: Gestattet die Regel der Zone das Spielen auf der Fahrbahn? Im Übrigen gilt § 88.
    * @key p76b/abs2/satz1 -/
def spielenGestattet (z : Zone) : Bool := z == .wohnstrasse

/-- § 76a Abs 7 Satz 2, § 76b Abs 2 Satz 2, § 76c Abs 3 Satz 2, § 76d Abs 3 Satz 2: Verstößt der Fußgänger gegen die Regel der Zone, weil er den erlaubten Fahrzeugverkehr mutwillig behindert? Bloßes Behindern genügt nicht.
    * @key p76a/abs7/satz2
    * @key p76b/abs2/satz2
    * @key p76c/abs3/satz2
    * @key p76d/abs3/satz2 -/
def mutwilligBehindertVerboten (z : Zone) (behindert mutwillig : Wertung) : Wertung := und (ofBool (z != .fahrradstrasse)) (und behindert mutwillig)

/-- Befund: Wer in der Begegnungszone auf der Fahrbahn geht, darf Autos aufhalten, nur nicht mutwillig. Spielen gestattet eigens nur § 76b. -/
theorem fahrbahn_beispiele :
    fahrbahnFuerFussgaenger .fussgaengerzone = some true ∧ fahrbahnFuerFussgaenger .begegnungszone = some true ∧ fahrbahnFuerFussgaenger .schulstrasse = some true ∧ fahrbahnFuerFussgaenger .wohnstrasse = some true ∧ fahrbahnFuerFussgaenger .fahrradstrasse = none ∧
    spielenGestattet .wohnstrasse = true ∧ spielenGestattet .begegnungszone = false ∧
    mutwilligBehindertVerboten .begegnungszone ja nein = nein ∧ mutwilligBehindertVerboten .begegnungszone ja ja = ja ∧ mutwilligBehindertVerboten .wohnstrasse nein ja = nein ∧ mutwilligBehindertVerboten .fahrradstrasse ja ja = nein := by
  decide

/-! ## Was die Behörde verordnen darf -/

/-- Fahrten, die die Behörde in der Fußgängerzone zulassen kann. -/
inductive Freigabe where
  | ladetaetigkeit
  /-- Taxi, Mietwagen oder Fiaker; ob Fahrgäste gebracht oder geholt werden. -/
  | taxiOderFiaker (fuerFahrgaeste : Bool)
  /-- Gästewagen; ob Gäste von Beherbergungsbetrieben gebracht oder geholt werden. -/
  | gaestewagen (fuerHotelgaeste : Bool)
  | fahrradOderEScooter
  /-- Handelsvertreter mit Tafel und Amtssiegel; höchstes zulässiges Gesamtgewicht. -/
  | handelsvertreter (gewichtKg : Nat) (tafelMitSiegel : Bool)
  | mitAusweis29b
  /-- Andere, etwa private Autos der Anrainer. -/
  | andere
  deriving DecidableEq, Repr

/-- § 76a Abs 2 und 2a Satz 1: Sieht das Gesetz vor, dass die Verordnung diese Fahrt zulässt? Andere brauchen eine Ausnahme nach § 45.
    * @key p76a/abs2/satz1
    * @key p76a/abs2/satz2
    * @key p76a/abs2/z1
    * @key p76a/abs2/z2
    * @key p76a/abs2/z3
    * @key p76a/abs2/z4
    * @key p76a/abs2/s1
    * @key p76a/abs2a/satz1 -/
def Freigabe.vorgesehen : Freigabe → Bool
  | .ladetaetigkeit | .fahrradOderEScooter | .mitAusweis29b => true
  | .taxiOderFiaker b | .gaestewagen b => b
  | .handelsvertreter kg tafel => decide (kg ≤ 3500) && tafel
  | .andere => false

/-- Befund: Für private Autos der Anrainer sieht § 76a keine Freigabe in der Verordnung vor. -/
theorem freigabe_beispiele :
    Freigabe.vorgesehen .ladetaetigkeit = true ∧ Freigabe.vorgesehen .fahrradOderEScooter = true ∧ Freigabe.vorgesehen .mitAusweis29b = true ∧ Freigabe.vorgesehen (.taxiOderFiaker true) = true ∧ Freigabe.vorgesehen (.taxiOderFiaker false) = false ∧
    Freigabe.vorgesehen (.gaestewagen true) = true ∧ Freigabe.vorgesehen (.gaestewagen false) = false ∧ Freigabe.vorgesehen (.handelsvertreter 3500 true) = true ∧ Freigabe.vorgesehen (.handelsvertreter 3501 true) = false ∧
    Freigabe.vorgesehen (.handelsvertreter 3500 false) = false ∧ Freigabe.vorgesehen .andere = false := by
  decide

/-- § 67 Abs 1 Satz 1, § 76a Abs 1 Satz 1, § 76b Abs 1 Satz 1, § 76c Abs 1, § 76d Abs 1 Satz 1: Darf die Behörde die Zone verordnen? `verkehr`: Verkehrsgründe erfordern es (Fußgängerzone, Wohnstraße) oder es dient dem Verkehr (die anderen). `lage`: Lage, Widmung
    oder Beschaffenheit eines Gebäudes oder Gebiets erfordert es oder rechtfertigt es; bei der Schulstraße kein eigener Grund. `beiSchule`: in unmittelbarer Umgebung eines Schulgebäudes.
    * @key p67/abs1/satz1
    * @key p76a/abs1/satz1
    * @key p76b/abs1/satz1
    * @key p76c/abs1
    * @key p76d/abs1/satz1 -/
def verordnungMoeglich (z : Zone) (verkehr lage beiSchule : Wertung) : Wertung := if z == .schulstrasse then und verkehr beiSchule else oder verkehr lage

/-- § 76a Abs 1 Satz 2: Muss die Eisenbahnbehörde vorher angehört werden? Nur bei der Fußgängerzone, in der Schienenfahrzeuge verkehren.
    * @key p76a/abs1/satz2 -/
def eisenbahnbehoerdeAnhoeren (z : Zone) (schienenverkehr : Bool) : Bool := z == .fussgaengerzone && schienenverkehr

/-- § 76b Abs 4, § 76c Abs 4: Sind Schwellen, Rillen und Ähnliches zulässig? `zweck`: Sie gewährleisten die Schrittgeschwindigkeit (Wohnstraße) oder fördern die Sicherheit oder das Einhalten des Tempos (Begegnungszone). `none`: nicht eigens geregelt.
    * @key p76b/abs4
    * @key p76c/abs4 -/
def schwellenZulaessig (z : Zone) (verkehrsgerecht zweck : Wertung) : Option Wertung := if z == .wohnstrasse || z == .begegnungszone then some (und verkehrsgerecht zweck) else none

/-- § 76d Abs 2 Satz 4: Ist die Sperre in der Schulstraße zulässig?
    * @key p76d/abs2/satz4 -/
def sperreZulaessig (vonErmaechtigtem hindertErlaubtenVerkehr : Bool) : Bool := vonErmaechtigtem && !hindertErlaubtenVerkehr

/-- Befund: Eine Schulstraße braucht beides, die Nähe zur Schule und einen Nutzen für den Verkehr. Das Scherengitter der Eltern ohne Ermächtigung ist nicht zulässig. -/
theorem stvo_zonenverordnung :
    verordnungMoeglich .schulstrasse ja nein ja = ja ∧ verordnungMoeglich .schulstrasse ja ja nein = nein ∧ verordnungMoeglich .schulstrasse nein ja ja = nein ∧ verordnungMoeglich .wohnstrasse nein ja nein = ja ∧
    verordnungMoeglich .fussgaengerzone ja nein nein = ja ∧ verordnungMoeglich .begegnungszone nein nein ja = nein ∧
    eisenbahnbehoerdeAnhoeren .fussgaengerzone true = true ∧ eisenbahnbehoerdeAnhoeren .fussgaengerzone false = false ∧ eisenbahnbehoerdeAnhoeren .wohnstrasse true = false ∧
    schwellenZulaessig .wohnstrasse ja ja = some ja ∧ schwellenZulaessig .begegnungszone ja nein = some nein ∧ schwellenZulaessig .begegnungszone nein ja = some nein ∧ schwellenZulaessig .schulstrasse ja ja = none ∧
    sperreZulaessig true false = true ∧ sperreZulaessig false false = false ∧ sperreZulaessig true true = false := by
  decide

end AustrianLawLean.StVO.Verkehrszonen
