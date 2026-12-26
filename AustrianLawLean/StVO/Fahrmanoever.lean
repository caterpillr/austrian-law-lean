import AustrianLawLean.StVO.Verkehrsverordnung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ausweichen, Einbiegen, Umkehren, Bremsen, Hupen (§§ 10, 13, 14, 20 Abs 1, 2a, 3, 3a, 21, 22 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 10 (`NOR12146599`) in Kraft ab
1. Jänner 1961, § 13 (`NOR12159062`) in Kraft ab 22. Juli 1998, § 14 (`NOR12146603`) in Kraft ab 1. Juli 1983, § 20 (`NOR40276968`) in Kraft ab
24. April 2026, § 21 (`NOR40245673`) in Kraft ab 1. Oktober 2022, § 22 (`NOR12155402`) in Kraft ab 1. Oktober 1994.

* **Ausweichen:** nach rechts. Reicht der Platz nicht, bleiben beide stehen, und es fährt zurück, wer es leichter hat.
* **Umkehren** ist unter anderem auf engen und unübersichtlichen Stellen, bei starkem Verkehr, auf Einbahnstraßen und auf Vorrangstraßen im Ort verboten, dort außer an geregelten Kreuzungen. Es darf nie jemanden gefährden oder behindern.
* **Abbiegen:** Wer die Straße, in die man einbiegt, schon betreten hat, darf fertig queren. Kraftfahrzeuge über 3,5 Tonnen müssen im Ort in Schrittgeschwindigkeit rechts abbiegen, wenn mit Radfahrern oder Fußgängern zu rechnen ist.
* **Bremsen:** Jähes, überraschendes Bremsen, das andere gefährdet oder behindert, ist nur erlaubt, wenn es die Verkehrssicherheit verlangt. Grundlos so langsam zu fahren, dass man andere behindert, ist verboten.
* **Hupen** ist verboten, wenn es die Sicherheit nicht erfordert.
* **Schülertransport:** Busse mit mehr als neun Sitzplätzen brauchen die Kindertafel und beim Ein- und Aussteigen Warnblinker und Warnleuchten.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §10“, „§13“, „§14“, „§20 Abs2a“, „§21“ und „§22“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

*Ausweichen*

* **OGH RS0073609** (`ECLI:AT:OGH0002:1979:RS0073609`): Ist kein Platz für zwei, »so haben zunächst beide Kraftfahrzeuglenker anzuhalten«.
* **OGH RS0073624** (`ECLI:AT:OGH0002:1961:RS0073624`): Nach links ausweichen darf man »nur im äußersten Notfall«.
* **OGH RS0073502** (`ECLI:AT:OGH0002:1978:RS0073502`): Ist die Straße unübersichtlich und zu schmal für eine gefahrlose Begegnung, muss man auf halbe Sicht fahren.

*Umkehren und Rückwärtsfahren*

* **VwGH 2000/02/0298** (Dokumentnummer `JWR_2000020298_20010420X02`): Die Liste enthält »nur eine demonstrative Aufzählung von Umkehrverboten«. Weitere können sich aus anderen Bestimmungen ergeben.
* **OGH RS0073935** (Dokumentnummer `JJR_19910618_OGH0002_0110OS00055_9100000_003`): Der Fall betraf einen Lastkraftwagenzug auf der Autobahn. Umkehren ist nur das Wenden »auf der Autobahn selbst«. Wer dazu nach links auf einen Parkplatz fährt, muss die Regeln für das Linkseinbiegen beachten und den Gegenverkehr in Sichtweite vorlassen.
* **VwGH 86/18/0241** (Dokumentnummer `JWR_1986180241_19910322X03`): Starker Verkehr herrscht, wenn zwischen den herannahenden Fahrzeugen »nur "kleine"« Lücken bestehen.
* **OGH RS0073861** (`ECLI:AT:OGH0002:1962:RS0073861`): Ein Einweiser ist beim Rückwärtsfahren vor allem nötig, wenn man die Fahrbahn nicht voll sieht. **OGH RS0073277** (Dokumentnummer `JJR_19681205_OGH0002_0020OB00355_6800000_001`): Bei 60 m freier Sicht braucht man ihn beim Ausfahren aus einem Haus nicht.

*Bremsen und Warnen*

* **OGH RS0075009** (`ECLI:AT:OGH0002:1976:RS0075009`): »"Überraschend" bedeutet, dass andere Straßenbenützer den Umständen nach "nicht damit rechnen konnten"«. **OGH RS0075002** (Dokumentnummer `JJR_19790508_OGH0002_0020OB00052_7900000_002`): Jäh ist ein plötzliches und besonders starkes Bremsen.
* **OGH RS0074752** (`ECLI:AT:OGH0002:1982:RS0074752`): Verlangt es die Verkehrssicherheit, muss man auf den Nachfolgenden keine Rücksicht nehmen. **OGH RS0074266** (Dokumentnummer `JJR_19780209_OGH0002_0020OB00013_7800000_001`): Für ein Kleintier (dort eine Katze) kann es umgekehrt geboten sein, nicht voll zu bremsen. **OGH RS0075048** (`ECLI:AT:OGH0002:1982:RS0075048`): Wer nur wegen des eigenen zu kleinen Abstands jäh bremst, ist nicht gerechtfertigt.
* **VwGH 91/18/0008** (Dokumentnummer `JWR_1991180008_19910426X04`): Vor einem Radarposten jäh zu bremsen ist nicht durch die Verkehrssicherheit gerechtfertigt.
* **VwGH 2006/02/0168** (Dokumentnummer `JWR_2006020168_20061030X01`) und **VfGH B 227/75** (`ECLI:AT:VFGH:1975:B227.1975`): Für unnötige Blinkzeichen enthält die StVO kein Verbot. Im Fall des VwGH hatte jemand andere mit der Lichthupe vor Radarmessungen gewarnt. Blendet das Zeichen andere, ist es strafbar. Die gegenteilige Ansicht (88/02/0160) hat der VwGH aufgegeben.

## Befunde

* **Lichthupe und Hupe verschieden** (`hupen_beispiele`): Unnötig zu hupen verbietet die StVO, unnötig zu blinken nicht. Das Kraftfahrrecht hat eigene Regeln für die Lichthupe.
* **Wer zurückfahren muss** (`engstelle_ausweichen_beispiele`): Entscheidend ist nicht, wer zuerst in der Engstelle war, sondern wer leichter zurückkann.
* **Fußgänger beim Abbiegen** (`einbiegen_beispiele`): Ohne Zebrastreifen schützt diese Regel nur, wer schon auf der Fahrbahn ist.
* **Genau 3,5 Tonnen** (`lkw_rechtsabbiegen_grenze`): Für einen Kastenwagen mit 3 500 kg gilt die Schrittgeschwindigkeit beim Rechtsabbiegen nicht.
* **Eine Kindertafel ohne Kinder** (`schulbus_grenze`) ist verboten. Sie muss weg oder abgedeckt werden, sobald nicht nur Schüler befördert werden.

## Auslegung

* **Hupverbot und nötiges Hupen:** Ein verordnetes Hupverbot verdrängt die allgemeine Regel des § 22 Abs 2. Erlaubt bleibt nur, was § 43 Abs 2 ausnimmt.
* **Zu langes Hupen:** Kirche, Schule, Krankenhaus und Nacht sind nur Beispiele. An anderen Orten bleibt das Ergebnis `offen`.
* **Verordnung für das ganze Ortsgebiet:** „Geringere“ Geschwindigkeit heißt unter 50 km/h.
* **Fünf Jahre bis zur nächsten Untersuchung:** Ab wann sie zählen, sagt das Gesetz nicht. Der Aufrufer gibt die vollen Jahre an.
* **Zurufe:** Ein Verbot unnötiger Zurufe steht in § 22 nicht.

## Zeitlicher Bereich

* Die Fassungen gelten seit: § 10 1961, § 14 Juli 1983, § 22 Oktober 1994, § 13 Juli 1998, § 21 Oktober 2022. In § 20 änderte sich am 24. April 2026 nur der Name des Ministeriums.
* Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p14/abs4: Umkehren am Bahnübergang richtet sich nach dem Eisenbahnrecht; siehe `StVO.Geltungsbereich.eisenbahnrechtGilt`.
* @nicht-modelliert p20/abs1/satz1: Angepasste Geschwindigkeit; siehe `StVO.Geschwindigkeit`.
* @nicht-modelliert p20/abs2: Allgemeine Höchstgeschwindigkeiten; siehe `StVO.Geschwindigkeit.allgemeineHoechstgeschwindigkeit`.
* @nicht-modelliert p20/abs4: Stellt nur klar, dass Abs 1 neben den Tempolimits gilt.
* @nicht-modelliert p21/abs4: Verweis auf das Eisenbahnrecht für Schienenfahrzeuge.
* Schadenersatz und Teilung des Verschuldens nach Unfällen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 13, 14, 20 Abs 1, 2a, 3, 3a, 21, 22 StVO | `umkehren_beispiele`, `lkw_rechtsabbiegen_grenze`, `engstelle_ausweichen_beispiele`, `schulbus_grenze`

namespace AustrianLawLean.StVO.Fahrmanoever

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Ausweichen (§ 10) -/

/-- Was der Lenker tun muss, wenn ihm jemand entgegenkommt. -/
inductive Ausweichen where
  | nachRechts
  | nachLinks
  /-- Ausweichen geht nicht oder nicht genug: Beide halten an. -/
  | beideAnhalten
  | offen
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und Abs 2 Satz 1: Wohin ist auszuweichen? Rechtzeitig und ausreichend nach rechts; einem Schienenfahrzeug, das rechts keinen Platz lässt, unter
    Bedachtnahme auf den Gegenverkehr nach links. Reicht der Platz auch so nicht, halten beide an.
    * @key p10/abs1/satz1
    * @key p10/abs1/satz2
    * @key p10/abs2/satz1 -/
def ausweichen (entgegenkommendesSchienenfahrzeug : Bool) (rechtsMoeglich linksMoeglich : Wertung) : Ausweichen :=
  match rechtsMoeglich with
  | .ja => .nachRechts
  | .offen => .offen
  | .nein =>
    if !entgegenkommendesSchienenfahrzeug then .beideAnhalten
    else match linksMoeglich with
      | .ja => .nachLinks
      | .nein => .beideAnhalten
      | .offen => .offen

/-- § 10 Abs 2 Satz 2: Muss der eigene Wagen zurückfahren, wenn beide stehen? Jener, mit dem es wegen seiner Art und der örtlichen Verhältnisse leichter ist
    (`eigenerLeichter`, Wertung); wer zuerst da war, zählt nach dem Wortlaut nicht.
    * @key p10/abs2/satz2 -/
def zurueckfahren (beideAngehalten : Bool) (eigenerLeichter : Wertung) : Wertung := und (ofBool beideAngehalten) eigenerLeichter

/-- Befund: Links ausweichen kommt nur bei der Straßenbahn in Betracht. Auf der engen Straße muss zurück, wer es leichter hat. -/
theorem engstelle_ausweichen_beispiele :
    ausweichen false ja nein = .nachRechts ∧ ausweichen false nein ja = .beideAnhalten ∧ ausweichen true nein ja = .nachLinks ∧
    ausweichen true ja ja = .nachRechts ∧ ausweichen true nein nein = .beideAnhalten ∧ ausweichen true nein offen = .offen ∧
    ausweichen false offen ja = .offen ∧
    zurueckfahren true ja = ja ∧ zurueckfahren true nein = nein ∧ zurueckfahren false ja = nein ∧ zurueckfahren true offen = offen := by
  decide

/-! ## Einbiegen, Ein- und Ausfahren (§ 13) -/

/-- § 13 Abs 1 und 2: Bogen beim Einbiegen. -/
inductive Bogen where
  /-- Nach rechts: kurzer Bogen. -/
  | kurz
  /-- Nach links: weiter Bogen, auf Kreuzungen links am Kreuzungsmittelpunkt vorbei. -/
  | weit
  /-- Bodenmarkierungen oder Hilfszeichen bestimmen es anders. -/
  | nachMarkierung
  deriving DecidableEq, Repr

/-- § 13 Abs 1 und Abs 2 Halbsatz 2: Welcher Bogen? Nach rechts kurz, nach links weit; Bodenmarkierungen und Hilfszeichen (§ 41) gehen beim Linkseinbiegen auf
    Kreuzungen vor.
    * @key p13/abs1 -/
def bogen (links aufKreuzung markierungAnders : Bool) : Bogen :=
  if !links then .kurz else if aufKreuzung && markierungAnders then .nachMarkierung else .weit

/-- § 13 Abs 2: Wie weit darf der Linksabbieger auf der Kreuzung? Bis unmittelbar vor die Kreuzungsmitte; einbiegen, sobald es der Gegenverkehr zulässt.
    * @key p13/abs2 -/
def linksEinbiegenJetzt (eingeordnet : Bool) (gegenverkehrLaesstZu : Wertung) : Wertung := und (ofBool eingeordnet) gegenverkehrLaesstZu

/-- § 13 Abs 2a: Darf beim Einbiegen auf der Kreuzung mehrstreifiger Fahrbahnen der Fahrstreifen gewechselt werden? Grundsätzlich ist der bisherige zu
    benützen; wechseln darf, wer sich überzeugt hat, dass niemand gefährdet oder behindert wird.
    * @key p13/abs2a/satz1
    * @key p13/abs2a/satz2 -/
def streifenwechselBeimEinbiegen (ueberzeugt : Bool) (gefaehrdetOderBehindert : Wertung) : Wertung := und (ofBool ueberzeugt) (nicht gefaehrdetOderBehindert)

/-- Fahrmanöver, bei denen das Gesetz einen Einweiser verlangt. -/
inductive Einweiserfall where
  /-- Einfahren in ein oder Ausfahren aus einem Haus oder Grundstück (§ 13 Abs 3). -/
  | hausOderGrundstueck
  /-- Rückwärtsfahren (§ 14 Abs 3). -/
  | rueckwaerts
  | anderes
  deriving DecidableEq, Repr

/-- § 13 Abs 3 und § 14 Abs 3: Muss sich der Lenker einweisen lassen? Wenn es die Verkehrssicherheit erfordert (Wertung), beim Ein- und Ausfahren aus Häusern
    und Grundstücken und beim Rückwärtsfahren.
    * @key p13/abs3
    * @key p14/abs3 -/
def einweiserPflicht (f : Einweiserfall) (verkehrssicherheitErfordert : Wertung) : Wertung :=
  und (ofBool (f != .anderes)) verkehrssicherheitErfordert

/-- § 13 Abs 4: Muss beim Einbiegen dem Fußgänger das Überqueren ermöglicht werden? Ja, wenn er die Fahrbahn, in die eingebogen wird, schon betreten hat; nicht
    für Schienenfahrzeuge. `false` heißt nur, dass Abs 4 es nicht verlangt (auf dem Schutzweg gilt § 9 Abs 2, siehe `StVO.Schutzweg`).
    * @key p13/abs4 -/
def fussgaengerDurchlassen (schienenfahrzeug fahrbahnSchonBetreten : Bool) : Bool := !schienenfahrzeug && fahrbahnSchonBetreten

/-- Befund: Beim Abbiegen hat der Fußgänger, der schon auf der Fahrbahn ist, auch ohne Zebrastreifen das Recht, fertig zu queren; wer noch am Gehsteig steht,
    nach § 13 nicht. -/
theorem einbiegen_beispiele :
    fussgaengerDurchlassen false true = true ∧ fussgaengerDurchlassen false false = false ∧ fussgaengerDurchlassen true true = false ∧
    bogen false true true = .kurz ∧ bogen true true false = .weit ∧ bogen true true true = .nachMarkierung ∧ bogen true false true = .weit ∧
    linksEinbiegenJetzt true ja = ja ∧ linksEinbiegenJetzt true nein = nein ∧ linksEinbiegenJetzt false ja = nein ∧
    streifenwechselBeimEinbiegen true nein = ja ∧ streifenwechselBeimEinbiegen false nein = nein ∧ streifenwechselBeimEinbiegen true ja = nein ∧
    einweiserPflicht .rueckwaerts ja = ja ∧ einweiserPflicht .hausOderGrundstueck ja = ja ∧ einweiserPflicht .rueckwaerts nein = nein ∧
    einweiserPflicht .anderes ja = nein ∧ einweiserPflicht .rueckwaerts offen = offen := by
  decide

/-! ## Umkehren (§ 14 Abs 1 und 2) -/

/-- Umstände des Umkehrens. -/
structure Umkehren where
  /-- Abs 1: Andere werden gefährdet oder behindert. -/
  gefaehrdetOderBehindert : Wertung
  /-- lit a: im Bereich von „Einbiegen nach links verboten“, „Umkehren verboten“ oder „Vorgeschriebene Fahrtrichtung“. -/
  verbotszeichen : Bool
  /-- lit b: enge oder unübersichtliche Stelle. -/
  engOderUnuebersichtlich : Wertung
  /-- lit c: starker Verkehr. -/
  starkerVerkehr : Wertung
  /-- lit d: auf einer Vorrangstraße. -/
  vorrangstrasse : Bool
  ortsgebiet : Bool
  /-- lit d: auf einer geregelten Kreuzung (Ampel oder Verkehrsposten, § 2 Abs 1 Z 18). -/
  geregelteKreuzung : Bool
  /-- lit e: auf einer Einbahnstraße oder Richtungsfahrbahn. -/
  einbahnOderRichtungsfahrbahn : Bool
  /-- Eine andere Bestimmung verbietet schon den Beginn des Manövers, etwa Sperrlinie oder Richtungspfeile (§ 9 Abs 1 und 6) oder der Tunnel (§ 8b); VwGH 2000/02/0298. -/
  andereBestimmung : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Besteht ein Umkehrverbot nach dem Ort oder dem Verkehr? Auf Vorrangstraßen nur im Ortsgebiet und dort nicht auf geregelten Kreuzungen.
    * @key p14/abs2/satz1
    * @key p14/abs2/lita
    * @key p14/abs2/litb
    * @key p14/abs2/litc
    * @key p14/abs2/litd
    * @key p14/abs2/lite -/
def Umkehren.verbotAbs2 (u : Umkehren) : Wertung :=
  oder (ofBool (u.verbotszeichen || (u.vorrangstrasse && u.ortsgebiet && !u.geregelteKreuzung) || u.einbahnOderRichtungsfahrbahn))
    (oder u.engOderUnuebersichtlich u.starkerVerkehr)

/-- § 14 Abs 1 und 2: Darf umgekehrt werden? Nur ohne Gefährdung und Behinderung und außerhalb der Fälle des Abs 2. Die Liste des Abs 2 ist nicht abschließend (VwGH 2000/02/0298);
    Verbote aus anderen Bestimmungen gibt der Aufrufer an (`andereBestimmung`), etwa `StVO.BesondereAnlagen.tunnelVerbot`. Am Bahnübergang gilt das Eisenbahnrecht (Abs 4).
    * @key p14/abs1 -/
def Umkehren.erlaubt (u : Umkehren) : Wertung := und (ofBool (!u.andereBestimmung)) (und (nicht u.gefaehrdetOderBehindert) (nicht u.verbotAbs2))

/-- Freie, übersichtliche Straße ohne Verkehr. -/
def freieStrasse : Umkehren :=
  { gefaehrdetOderBehindert := nein, verbotszeichen := false, engOderUnuebersichtlich := nein, starkerVerkehr := nein, vorrangstrasse := false,
    ortsgebiet := true, geregelteKreuzung := false, einbahnOderRichtungsfahrbahn := false, andereBestimmung := false }

/-- Befund: Auf der Vorrangstraße im Ort darf man nur an der geregelten Kreuzung umkehren, im Freiland auch sonst. Ohne eines der Verbote bleibt immer die Frage,
    ob jemand behindert wird. -/
theorem umkehren_beispiele :
    freieStrasse.erlaubt = ja ∧ Umkehren.erlaubt { freieStrasse with vorrangstrasse := true } = nein ∧
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, geregelteKreuzung := true } = ja ∧
    Umkehren.erlaubt { freieStrasse with vorrangstrasse := true, ortsgebiet := false } = ja ∧
    Umkehren.erlaubt { freieStrasse with verbotszeichen := true } = nein ∧ Umkehren.erlaubt { freieStrasse with engOderUnuebersichtlich := ja } = nein ∧
    Umkehren.erlaubt { freieStrasse with starkerVerkehr := ja } = nein ∧ Umkehren.erlaubt { freieStrasse with einbahnOderRichtungsfahrbahn := true } = nein ∧
    Umkehren.erlaubt { freieStrasse with andereBestimmung := true } = nein ∧ Umkehren.erlaubt { freieStrasse with gefaehrdetOderBehindert := ja } = nein ∧ Umkehren.erlaubt { freieStrasse with starkerVerkehr := offen } = offen := by
  decide

/-! ## Bremsen, langsam fahren, Schrittgeschwindigkeit (§§ 20 Abs 1, 21) -/

/-- § 20 Abs 1 Satz 2: Ist das Tempo zu hoch, weil andere oder Sachen an der Straße beschmutzt oder Vieh verletzt werden? Nur, wenn es vermeidbar war.
    * @key p20/abs1/satz2 -/
def zuSchnellWegenSchmutz (beschmutztOderViehVerletzt : Bool) (vermeidbar : Wertung) : Wertung := und (ofBool beschmutztOderViehVerletzt) vermeidbar

/-- § 20 Abs 1 Satz 3: Ist das Tempo zu niedrig? Wenn es den übrigen Verkehr behindert und kein zwingender Grund besteht.
    * @key p20/abs1/satz3 -/
def zuLangsam (behindertUebrigenVerkehr zwingenderGrund : Wertung) : Wertung := und behindertUebrigenVerkehr (nicht zwingenderGrund)

/-- § 21 Abs 1: War das Bremsen verboten? Jäh **und** für den Nachfolgenden überraschend **und** andere werden dadurch gefährdet oder behindert, außer die
    Verkehrssicherheit erforderte es.
    * @key p21/abs1 -/
def bremsenVerboten (jaeh ueberraschend gefaehrdetOderBehindert sicherheitErfordert : Wertung) : Wertung :=
  und (und jaeh ueberraschend) (und gefaehrdetOderBehindert (nicht sicherheitErfordert))

/-- Womit das Bremsen (§ 21 Abs 2) anzuzeigen ist. -/
inductive Bremsanzeige where
  | bremslicht
  | armHochheben
  | signalstange
  /-- Kein Kraftfahrzeug: § 21 Abs 2 schreibt keine Anzeige vor. -/
  | nichtVorgeschrieben
  deriving DecidableEq, Repr

/-- § 21 Abs 2: Bremslicht; fehlt es oder ist es gestört, den Arm hochheben; ist der Arm wegen des Fahrzeugs oder der Ladung nicht zu sehen, eine Signalstange.
    * @key p21/abs2/satz1
    * @key p21/abs2/satz2 -/
def bremsanzeige (kraftfahrzeug bremslichtFunktioniert armErkennbar : Bool) : Bremsanzeige :=
  if !kraftfahrzeug then .nichtVorgeschrieben else if bremslichtFunktioniert then .bremslicht else if armErkennbar then .armHochheben else .signalstange

/-- § 21 Abs 3: Muss mit Schrittgeschwindigkeit rechts abgebogen werden? Kraftfahrzeuge über 3 500 kg höchstes zulässiges Gesamtgewicht, im Ortsgebiet, wenn mit
    geradeaus fahrenden oder ebenso abbiegenden Radfahrern oder mit querenden Fußgängern zu rechnen ist (`mitRadOderFussverkehrZuRechnen`, Wertung).
    * @key p21/abs3 -/
def schrittgeschwindigkeitBeimRechtsabbiegen (kraftfahrzeug ortsgebiet rechtsabbiegen : Bool) (hoechstesGesamtgewichtKg : Nat)
    (mitRadOderFussverkehrZuRechnen : Wertung) : Wertung :=
  und (ofBool (kraftfahrzeug && ortsgebiet && rechtsabbiegen && 3500 < hoechstesGesamtgewichtKg)) mitRadOderFussverkehrZuRechnen

/-- Befund (Grenze beidseitig): Die Pflicht zur Schrittgeschwindigkeit beginnt über 3 500 kg; der Kastenwagen mit genau 3,5 Tonnen fällt nicht darunter. Im Freiland
    gilt sie nicht. -/
theorem lkw_rechtsabbiegen_grenze :
    schrittgeschwindigkeitBeimRechtsabbiegen true true true 3501 ja = ja ∧ schrittgeschwindigkeitBeimRechtsabbiegen true true true 3500 ja = nein ∧
    schrittgeschwindigkeitBeimRechtsabbiegen true false true 7500 ja = nein ∧ schrittgeschwindigkeitBeimRechtsabbiegen true true false 7500 ja = nein ∧
    schrittgeschwindigkeitBeimRechtsabbiegen false true true 7500 ja = nein ∧
    schrittgeschwindigkeitBeimRechtsabbiegen true true true 7500 nein = nein ∧ schrittgeschwindigkeitBeimRechtsabbiegen true true true 7500 offen = offen := by
  decide

/-- Befund: Ein jähes Bremsen ist nicht immer verboten; es muss auch überraschen und jemanden gefährden oder behindern. Verlangt es die Verkehrssicherheit, ist es
    erlaubt. Grundlos zu schleichen ist verboten. -/
theorem bremsen_und_schleichen :
    bremsenVerboten ja ja ja nein = ja ∧ bremsenVerboten ja ja ja ja = nein ∧ bremsenVerboten nein ja ja nein = nein ∧ bremsenVerboten ja nein ja nein = nein ∧
    bremsenVerboten ja ja nein nein = nein ∧ bremsenVerboten ja ja ja offen = offen ∧
    zuLangsam ja nein = ja ∧ zuLangsam ja ja = nein ∧ zuLangsam nein nein = nein ∧
    zuSchnellWegenSchmutz true ja = ja ∧ zuSchnellWegenSchmutz true nein = nein ∧ zuSchnellWegenSchmutz false ja = nein ∧
    bremsanzeige true true false = .bremslicht ∧ bremsanzeige true false true = .armHochheben ∧ bremsanzeige true false false = .signalstange ∧
    bremsanzeige false true true = .nichtVorgeschrieben := by
  decide

/-! ## Verordnungen über die Geschwindigkeit (§ 20 Abs 2a, 3 und 3a) -/

/-- § 20 Abs 2a: Darf die Behörde für ein **gesamtes Ortsgebiet** ein niedrigeres Tempo als 50 verordnen? Wenn es zur Erhöhung der Verkehrssicherheit, zum Schutz vor
    Gefahren oder Belästigungen oder aus anderen wichtigen Gründen geeignet erscheint. Einzelne Straßen sind auszunehmen, wenn der Zweck dadurch nicht leidet.
    * @key p20/abs2a/satz1
    * @key p20/abs2a/satz2 -/
def ortsgebietVerordnungZulaessig (kmh : Nat) (geeignet : Wertung) (ausnahmenMoeglichOhneZweckZuGefaehrden ausgenommen : Wertung) : Wertung :=
  und (ofBool (kmh < 50)) (und geeignet (oder (nicht ausnahmenMoeglichOhneZweckZuGefaehrden) ausgenommen))

/-- Anlass einer Verordnung des Ministers nach § 20 Abs 3. -/
inductive Ministeranlass where
  /-- Für Zeiten, in denen eine besondere Verkehrsdichte zu erwarten ist, und nur für deren Dauer. -/
  | verkehrsdichte (zuErwarten : Wertung)
  /-- Für wissenschaftliche Untersuchungen (Abs 3a). -/
  | untersuchung
  deriving DecidableEq, Repr

/-- § 20 Abs 3 und 3a: Darf der Minister ein Tempolimit durch Verordnung bestimmen? Das Tempo muss immer mit Bedacht auf die Verkehrssicherheit oder nach dem
    Zweck der Maßnahme bestimmt sein (`tempoNachSicherheitOderZweck`). Wegen besonderer Verkehrsdichte nur, wenn sie zu erwarten ist, ohne feste Höchstdauer; für eine Untersuchung nur,
    wenn sie im überwiegenden Interesse des Straßenverkehrs liegt und von der Behörde oder vom Straßenerhalter beauftragt ist, im unbedingt nötigen Ausmaß, höchstens
    ein Jahr lang und für denselben Zweck frühestens nach fünf Jahren wieder. `jahreSeitLetzter` in vollen Jahren; `none`: keine frühere Untersuchung. Ab wann die
    fünf Jahre laufen, sagt Abs 3 nicht; das zählt der Aufrufer.
    * @key p20/abs3/satz1
    * @key p20/abs3/satz2
    * @key p20/abs3a -/
def ministerverordnungZulaessig (a : Ministeranlass) (tempoNachSicherheitOderZweck ueberwiegendesInteresse : Wertung) (beauftragt : Bool) (noetigesAusmass : Wertung) (dauerMonate : Nat)
    (jahreSeitLetzter : Option Nat) : Wertung :=
  und tempoNachSicherheitOderZweck
    (match a with
     | .verkehrsdichte zuErwarten => zuErwarten
     | .untersuchung =>
       und (ofBool (beauftragt && dauerMonate ≤ 12 && (match jahreSeitLetzter with | none => true | some j => 5 ≤ j))) (und ueberwiegendesInteresse noetigesAusmass))

/-- Befund (Grenzen beidseitig): Tempo 40 für das ganze Ortsgebiet ist möglich, Tempo 50 ist keine Senkung. Ein Tempolimit für eine Untersuchung darf zwölf, nicht
    dreizehn Monate dauern und für denselben Zweck erst nach fünf Jahren wiederkommen. -/
theorem tempoverordnung_grenzen :
    ortsgebietVerordnungZulaessig 49 ja nein nein = ja ∧ ortsgebietVerordnungZulaessig 50 ja nein nein = nein ∧ ortsgebietVerordnungZulaessig 30 nein nein nein = nein ∧
    ortsgebietVerordnungZulaessig 30 ja ja nein = nein ∧ ortsgebietVerordnungZulaessig 30 ja ja ja = ja ∧
    ministerverordnungZulaessig .untersuchung ja ja true ja 12 none = ja ∧ ministerverordnungZulaessig .untersuchung ja ja true ja 13 none = nein ∧
    ministerverordnungZulaessig .untersuchung ja ja true ja 6 (some 4) = nein ∧ ministerverordnungZulaessig .untersuchung ja ja true ja 6 (some 5) = ja ∧
    ministerverordnungZulaessig .untersuchung ja ja false ja 6 none = nein ∧ ministerverordnungZulaessig .untersuchung ja nein true ja 6 none = nein ∧
    ministerverordnungZulaessig .untersuchung ja ja true nein 6 none = nein ∧
    ministerverordnungZulaessig .untersuchung nein ja true ja 6 none = nein ∧
    ministerverordnungZulaessig (.verkehrsdichte ja) ja nein false nein 24 none = ja ∧ ministerverordnungZulaessig (.verkehrsdichte nein) ja nein false nein 24 none = nein ∧
    ministerverordnungZulaessig (.verkehrsdichte ja) nein nein false nein 24 none = nein ∧ ministerverordnungZulaessig (.verkehrsdichte offen) ja nein false nein 24 none = offen := by
  decide

/-! ## Warnzeichen und Schulbus (§ 22) -/

/-- Womit gewarnt wird. -/
inductive Warnmittel where
  | hupe
  | zuruf
  | blinkzeichen
  deriving DecidableEq, Repr

/-- § 22 Abs 1: Hat der Lenker die geschuldete Warnung mit diesem Mittel erfüllt? Geschuldet ist sie nur, wenn es die Verkehrssicherheit erfordert. Die Hupe genügt immer, der Zuruf nur,
    wenn sie fehlt oder gestört ist, das Blinkzeichen nur, wenn es ausreicht und nicht blendet (`reichtUndBlendetNicht`, Wertung).
    * @key p22/abs1/satz1
    * @key p22/abs1/satz2 -/
def warnpflichtErfuellt (w : Warnmittel) (hupeFunktioniert : Bool) (reichtUndBlendetNicht : Wertung) : Wertung :=
  match w with
  | .hupe => ofBool hupeFunktioniert
  | .zuruf => ofBool (!hupeFunktioniert)
  | .blinkzeichen => reichtUndBlendetNicht

/-- § 22 Abs 2 Satz 1: Verbietet die StVO dieses Warnzeichen? Hupen ist verboten, wenn es die Sicherheit des Verkehrs nicht erfordert. Gilt zusätzlich ein Hupverbot (§ 43 Abs 2), darf
    man nur hupen, wenn nichts anderes eine Gefahr von Menschen abwenden kann (`Verkehrsverordnung.hupenTrotzHupverbot`); `hupverbot := none`: Es gilt keines. Blinkzeichen verbietet § 22 nicht, auch wenn sie unnötig sind (VwGH 2006/02/0168); wer dabei andere blendet,
    fällt unter § 99 Abs 3 lit g. Das Kraftfahrrecht (§ 100 KFG) ist nicht geprüft.
    * @key p22/abs2/satz1 -/
def warnzeichenVerboten (w : Warnmittel) (sicherheitErfordert : Wertung) (hupverbot : Option Verkehrsverordnung.Hupgrund) (blendet : Wertung) : Wertung :=
  match w with
  | .hupe => oder (nicht sicherheitErfordert) (match hupverbot with | some g => nicht (Verkehrsverordnung.hupenTrotzHupverbot g) | none => nein)
  | .zuruf => nein
  | .blinkzeichen => blendet

/-- § 22 Abs 2 Satz 2: War das Schallzeichen zu lang? Vor Kirchen, vor gekennzeichneten Schulen und Krankenhäusern und in der Nacht nicht länger als unbedingt nötig
    („insbesondere“: nur Beispiele; anderswo bleibt es `offen`).
    * @key p22/abs2/satz2 -/
def zuLangGehupt (geschuetzterOrtOderNacht : Bool) (laengerAlsUnbedingtNoetig : Wertung) : Wertung :=
  if geschuetzterOrtOderNacht then laengerAlsUnbedingtNoetig else und laengerAlsUnbedingtNoetig offen

/-- Was der Lenker eines Schülertransports tun muss. -/
structure Schulbus where
  tafelAnbringen : Bool
  tafelEntfernenOderAbdecken : Bool
  alarmblinkerUndWarnleuchten : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 3: Pflichten beim Schülertransport nach § 106 Abs 6 Satz 2 KFG mit einem Kraftfahrzeug mit **mehr als** neun Sitzplätzen insgesamt: Kindertafel hinten,
    solange ausschließlich Schüler befördert werden, sonst weg damit; Alarmblinker und zwei gelbrote Warnleuchten, wenn das Fahrzeug steht und Schüler ein- oder
    aussteigen. Dass die Tafel in „allen anderen Fällen“ zu entfernen ist, gilt auch für kleinere Fahrzeuge, die sie tragen.
    * @key p22/abs3/satz1
    * @key p22/abs3/satz2
    * @key p22/abs3/satz3 -/
def schulbus (sitzplaetze : Nat) (ausschliesslichSchuelertransport stehtUndSchuelerSteigen : Bool) : Schulbus :=
  let faellt := decide (9 < sitzplaetze) && ausschliesslichSchuelertransport
  { tafelAnbringen := faellt, tafelEntfernenOderAbdecken := !faellt, alarmblinkerUndWarnleuchten := faellt && stehtUndSchuelerSteigen }

/-- Befund (Grenze beidseitig): Die Kindertafel ist ab zehn Sitzplätzen Pflicht, bei neun nicht. Nach der Schülerfahrt muss sie weg. -/
theorem schulbus_grenze :
    schulbus 10 true true = ⟨true, false, true⟩ ∧ schulbus 9 true true = ⟨false, true, false⟩ ∧ schulbus 10 true false = ⟨true, false, false⟩ ∧
    schulbus 50 false true = ⟨false, true, false⟩ := by
  decide

/-- Befund: Hupen ist nur erlaubt, wenn es die Sicherheit erfordert, also nicht zum Gruß und nicht aus Ärger. Für die Lichthupe gibt es in der StVO kein solches Verbot, solange sie
    niemanden blendet. Im Hupverbot darf man
    nur hupen, um Menschen vor einer Gefahr zu bewahren, wenn nichts anderes hilft. Zurufen genügt als Warnung nur, wenn die Hupe nicht geht. -/
theorem hupen_beispiele :
    warnzeichenVerboten .hupe ja none nein = nein ∧ warnzeichenVerboten .hupe nein none nein = ja ∧ warnzeichenVerboten .hupe ja (some (.gefahrFuerPersonen ja)) nein = nein ∧
    warnzeichenVerboten .hupe ja (some .gefahrNurFuerSachen) nein = ja ∧ warnzeichenVerboten .hupe nein (some (.gefahrFuerPersonen ja)) nein = ja ∧
    warnzeichenVerboten .hupe ja none ja = nein ∧ warnzeichenVerboten .zuruf nein none ja = nein ∧
    warnzeichenVerboten .blinkzeichen nein none nein = nein ∧ warnzeichenVerboten .blinkzeichen ja none ja = ja ∧
    warnpflichtErfuellt .hupe true nein = ja ∧ warnpflichtErfuellt .hupe false ja = nein ∧ warnpflichtErfuellt .zuruf true ja = nein ∧
    warnpflichtErfuellt .zuruf false nein = ja ∧ warnpflichtErfuellt .blinkzeichen true ja = ja ∧ warnpflichtErfuellt .blinkzeichen false nein = nein ∧
    zuLangGehupt true ja = ja ∧ zuLangGehupt true nein = nein ∧ zuLangGehupt false ja = offen ∧ zuLangGehupt false nein = nein := by
  decide

end AustrianLawLean.StVO.Fahrmanoever
