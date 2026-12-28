import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Leichen- und Bestattungsgesetz 1986: Bestattungsanlagen, Friedhofsgebühren, Friedhofsordnung (§§ 24 bis 28, 34 bis 45)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Leichen- und Bestattungsgesetz 1986, Gesetzesnummer 10000519, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 21 (`LSB40010907`), § 24 (`LSB40011366`), § 25 (`LSB40011367`), § 26 (`LSB12009301`), § 27 (`LSB40010909`), § 28 (`LSB12009302`),
§ 34 (`LSB12005895`), § 35 (`LSB12005896`), § 36 (`LSB40007955`), § 38 (`LSB12005899`), § 41 (`LSB12005902`), § 42
(`LSB12005903`), § 43 (`LSB12005904`), § 44 (`LSB12005905`), § 45 (`LSB12005906`), § 49 (`LSB40027107`). Frühere Fassungen, gelesen:
§ 24 am 27. Dezember 2009 (`LSB12009300`), § 25 am 27. Dezember 2009 (`LSB12005886`), § 26 am 31. Dezember 1993 (`LSB12005887`),
§ 27 am 31. August 2009 (`LSB12005888`), § 28 am 31. Dezember 1993 (`LSB12005889`), § 36 am 31. August 2006 (`LSB12005897`).

* **§ 25 Abs 1:** „Die Bewilligung darf nur erteilt werden, wenn sich gegen das Vorhaben keine sanitätspolizeilichen Bedenken ergeben.“
* **§ 25 Abs 3a:** „Die Bewilligung gilt als erteilt, wenn der Bescheid nicht binnen einer Entscheidungsfrist von drei Monaten erlassen
  wird.“
* **§ 36 Abs 2:** „Die jährlichen Friedhofsgebühren dürfen in ihrer Gesamtheit das doppelte Jahreserfordernis für die Erhaltung und den
  Betrieb der Gemeindefriedhöfe sowie für die Verzinsung und Tilgung der Errichtungskosten nicht übersteigen.“
* **§ 41:** „Hiebei sind die Tage, die eine Leiche auf Grund behördlicher Anordnung über die übliche Zeit hinaus aufgebahrt bleiben
  muß, bei der Berechnung der Gebühr außer Betracht zu lassen.“
* **§ 44 Abs 3:** „wenn es sich um die Beisetzung in einem Familiengrab handelt oder wenn sich in der Ortsgemeinde, in der der Todesfall
  eintrat oder die Leiche gefunden worden ist, ein für Angehörige der Kirche oder Religionsgesellschaft des Verstorbenen bestimmter
  Friedhof oder eine Bestattungsanlage der Gemeinde (§ 28 Abs. 1) nicht befindet“

## Geltungsbeginn

Die Funktionen mit Stichtag nennen den Beginn der geprüften Fassung und geben davor `none` (`fristTag`, `covidBeruehrt` und
`altesRechtEnde` sind Hilfsrechnungen ohne Stichtag): § 27 ab 1. September 2009, §§ 24 und 25 ab
28. Dezember 2009 (§ 49 Abs 1), §§ 21 Abs 4, 26 und 28 ab 1. Jänner 1994 (§ 48 Abs 2), § 36 Abs 2 ab 1. September 2006, die übrigen ab 1. Oktober 1986.
Für Anträge, die vor dem 28. Dezember 2009 eingebracht wurden, beginnt die Entscheidungsfrist des § 25 Abs 3a an diesem Tag
(§ 49 Abs 1). Vor 2006 durften die Gebühren den jährlichen Aufwand nur einfach decken; vor 1994 gab es auf geschlossenen Friedhöfen
keine Beisetzungen.

## Rechtsprechung

Zu § 27 (Enteignung) und dem Kostenersatz dazu gibt es VwGH 25. 2. 2003, 2001/11/0129, und VwGH 21. 11. 2006, 2003/11/0191,
wiedergegeben in `SbgLBG/Grab.lean`; keine der beiden entscheidet eine der hier modellierten Fragen anders. Für die übrigen Bestimmungen ist die Suche noch nicht verlässlich: abgefragt wurde unter dem vollen Gesetzesnamen, nicht unter der Kurzbezeichnung, die das RIS bei
Entscheidungen führt.

## Lesarten

* Ob das Ende der Fristen (§ 25 Abs 3a: Entscheidungsfrist; § 27 lit c: Antrag beim Gericht; § 27 lit e) an einem Samstag, Sonntag oder
  Feiertag auf den nächsten Werktag rückt, entscheidet der Text nicht: bis zum rechnerischen Tag ist die Frist offen, nach dem
  verschobenen abgelaufen, dazwischen `offen`.
* § 25 Abs 3a in der COVID-Zeit 2020: Ob und um wie viel die Entscheidungsfrist verlängert war, rechnet das Modell nicht (die
  COVID-Regel ist hier nicht gelesen); berührt die (auch verschoben gerechnete) Frist den Zeitraum 22. März bis 30. April 2020, wird
  ein `ja` zu `offen`.
* § 27 lit c und e in der COVID-Zeit 2020: Die Regeln über unterbrochene Fristen bei Gericht und Behörde sind hier nicht gelesen;
  berührt die Frist den Zeitraum, wird aus „verspätet“ `offen`.
* § 25 Abs 3a: Das Modell setzt voraus, dass der Antrag vollständig und wirksam eingebracht ist.
* § 44 Abs 3: Ist von den beiden Anlagen (eigene Konfession, Gemeinde) genau eine vorhanden, lässt der Satzbau beide Lesarten zu
  (`offen`).

## Nicht modelliert

* § 25 Abs 3a Satz 2 und 3 (Zustellfiktion an Abgabestellen im Ausland).
* § 24 Abs 2 und 3, § 25 Abs 3 und 4, § 26 Abs 3 (Verfahren, Verordnungen), § 28 Abs 3; von § 28 Abs 2
  ist nur das Verleihungsverbot modelliert.
* § 27 lit a, b, d und f (Verfahren des Enteignungsbescheids, Schätzung, Einvernehmen) und die Höhe der Entschädigung.
* § 36 Abs 1, 3 und 4 (Gebührenordnung, Kundmachung), § 37 (Aufzählung der Arten: `Gebuehr`), §§ 39 und 40 (`SbgLBG.Grab`), § 43
  Abs 1 (Rückersatz nach der Gebührenordnung), § 44 Abs 1, 2 und 4.
* § 46 (`SbgLBG.Strafen`), § 45a, § 47, § 47a, § 48.
-/

-- Modultabelle: §§ 24 bis 28, 34 bis 45 Salzburger Leichen- und Bestattungsgesetz 1986, Friedhöfe und Gebühren | `friedhofsfiktion_nach_frist`, `gebuehrendeckel_monoton`

namespace AustrianLawLean.SbgLBG.Anlagen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Gibt `f` nur für Stichtage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

def inKraft1986 : Datum := ⟨1986, 10, 1⟩
def inKraft1994 : Datum := ⟨1994, 1, 1⟩
def inKraft2006 : Datum := ⟨2006, 9, 1⟩
def inKraft21 : Datum := ⟨2009, 9, 1⟩
def inKraft24 : Datum := ⟨2009, 12, 28⟩

/-! ## §§ 24 und 25: Errichtung und Bewilligung -/

/-- Die Bestattungsanlagen des § 24 Abs 1. -/
inductive Anlage where
  | friedhof
  | feuerbestattung
  | urnenhain
  | urnenhalle
  deriving DecidableEq, Repr

inductive Traeger where
  | gemeinde
  | anerkannteKirche
  | sonstige (pietaetVerpflichtet : Bool)
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Wer kommt als Träger einer Bestattungsanlage in Betracht? `true` ist noch keine Erlaubnis: Errichtung und
    Erweiterung brauchen die Bewilligung nach § 25 Abs 1. -/
def kommtAlsTraegerInBetracht (stichtag : Datum) (t : Traeger) : Option Bool :=
  ab inKraft24 stichtag <|
    match t with
    | .sonstige p => p
    | _ => true

/-- § 24 Abs 1 Satz 2: Die Gemeinde hat für Friedhöfe zu sorgen, soweit Errichtung und Erhaltung sonst nicht gesichert sind. -/
def gemeindeMussSorgen (stichtag : Datum) (gesichertDurchAndere : Bool) : Option Bool :=
  ab inKraft24 stichtag (!gesichertDurchAndere)

inductive Vorhaben where
  | errichtung
  | erweiterung
  | auflassung
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Steht der Bewilligung etwas entgegen? `nein`, wenn sanitätspolizeiliche Bedenken bestehen oder (bei Errichtung oder
    Erweiterung) ein Widerspruch zum Flächenwidmungsplan; sonst `offen` („darf nur … wenn“ nennt nur notwendige Bedingungen). -/
def bewilligungErteilbar (stichtag : Datum) (v : Vorhaben) (bedenken widerspruch : Wertung) : Option Wertung :=
  ab inKraft24 stichtag <|
    match v with
    | .auflassung => und (nicht bedenken) .offen
    | _ => und (und (nicht bedenken) (nicht widerspruch)) .offen

/-- § 25 Abs 1 letzter Satz: „Friedhöfe und Urnenhaine müssen eingefriedet sein.“
    Zu Feuerbestattungsanlage und Urnenhalle sagt der Satz nichts (`offen`). -/
def einfriedungNoetig (stichtag : Datum) (a : Anlage) : Option Wertung :=
  ab inKraft24 stichtag (if a == .friedhof || a == .urnenhain then .ja else .offen)

inductive Behoerde where
  | landesregierung
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 25 Abs 2: Zuständige Behörde. -/
def behoerde (stichtag : Datum) (a : Anlage) (stadtSalzburg gemeindeeigen : Bool) : Option Behoerde :=
  ab inKraft24 stichtag <|
    if a == .feuerbestattung || (stadtSalzburg && gemeindeeigen) then .landesregierung
    else .bezirksverwaltungsbehoerde

/-- § 25 Abs 3a und § 49 Abs 1: Der rechnerisch letzte Tag der Entscheidungsfrist. -/
def fristTag (eingang : Datum) : Datum :=
  (if Datum.lt eingang inKraft24 then inKraft24 else eingang).plusMonate 3

/-- Berührt die Frist die Zeit vom 22. März bis 30. April 2020, in der die COVID-19-Fristenregeln des Verwaltungsverfahrens galten? -/
def covidZeit (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 ende)

/-- § 25 Abs 3a: `covidZeit` für die Entscheidungsfrist. -/
def covidBeruehrt (eingang : Datum) : Bool :=
  covidZeit eingang (fristTag eingang)

/-- § 25 Abs 3a: Gilt die Bewilligung am `tag` als erteilt, wenn bis dahin kein Bescheid erlassen wurde (`bescheid = none`) oder
    erst am `b` (`some b`)? `none` vor dem 28. Dezember 2009. Berührt die Frist die COVID-Zeit 2020, wird aus `ja` `offen`. -/
def fiktion (eingang tag : Datum) (bescheid : Option Datum) : Option Wertung :=
  ab inKraft24 tag <|
    let stand : Datum := match bescheid with
      | some b => if Datum.le b tag then b else tag
      | none => tag
    let w := nicht (rechtzeitigMitOderOhneVerschiebung (fristTag eingang) stand)
    if covidBeruehrt eingang then und w .offen else w

/-! ## § 26 und § 21 Abs 4: Schließung und Auflassung -/

/-- § 26 Abs 1: Darf die Behörde die Schließung oder Auflassung verfügen? Nur wenn sanitätspolizeiliche Rücksichten sie erfordern;
    dann „kann“ sie (`offen`). -/
def schliessungZulaessig (stichtag : Datum) (erfordern : Wertung) : Option Wertung :=
  ab inKraft1994 stichtag (und erfordern .offen)

/-- § 26 Abs 2: Sind Bestattungen (Leichen) auf dem Friedhof noch zulässig? Nach der Schließung nein; sonst sagt Abs 2 nichts. -/
def bestattungZulaessig (stichtag : Datum) (geschlossen : Bool) : Option Wertung :=
  ab inKraft1994 stichtag (if geschlossen then .nein else .offen)

/-- § 28 Abs 2 (Gemeindeanlagen): Dürfen noch Benutzungsrechte verliehen werden? Ab der Schließung nicht. -/
def verleihungZulaessig (stichtag : Datum) (geschlossen : Bool) : Option Wertung :=
  ab inKraft1994 stichtag (if geschlossen then .nein else .offen)

/-- §§ 26 Abs 2, 21 Abs 4: Urnenbeisetzung auf einem geschlossenen Friedhof nur mit Bewilligung des Bürgermeisters, in Ausnahmefällen
    aus besonders berücksichtigungswürdigen Gründen; ohne Gründe `nein`, mit Gründen `offen` (Ermessen: „kann“). -/
def urneAufGeschlossenem (stichtag : Datum) (gruende : Wertung) : Option Wertung :=
  ab inKraft1994 stichtag (und gruende .offen)

/-! ## § 27: Enteignung -/

/-- § 27: Darf enteignet werden? Nur, wenn es „unbedingt erforderlich“ ist. -/
def enteignungZulaessig (stichtag : Datum) (erforderlich : Wertung) : Option Wertung :=
  ab inKraft21 stichtag (und erforderlich .offen)

/-- § 27 lit c: Ist der Antrag auf gerichtliche Festsetzung der Entschädigung am `tag` noch rechtzeitig? Ein Jahr nach Zustellung. -/
def gerichtsantragRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  ab inKraft21 zustellung <|
    let w := rechtzeitigMitOderOhneVerschiebung (zustellung.plusJahre 1) tag
    if covidZeit zustellung (zustellung.plusJahre 1) && w == .nein then .offen else w

inductive Aufhebungsberechtigt where
  | rechtsperson
  | enteigneter
  | niemand
  | offen
  deriving DecidableEq, Repr

/-- § 27 lit e: Wer darf am `tag` die Aufhebung des Enteignungsbescheids begehren? `bezug` ist die Zustellung oder, wenn später
    vereinbart, der Auszahlungszeitpunkt; `gezahlt` heißt ausbezahlt oder gerichtlich hinterlegt. „nicht vollzogen und … nicht
    ausbezahlt“: Ist nur eines von beiden geschehen, ist `offen`. -/
def aufhebungsbegehren (bezug tag : Datum) (vollzogen gezahlt : Bool) : Option Aufhebungsberechtigt :=
  ab inKraft21 bezug <|
    if vollzogen && gezahlt then .niemand else
    if vollzogen || gezahlt then .offen else
    match rechtzeitigMitOderOhneVerschiebung (bezug.plusJahre 3) tag with
    | .ja => .rechtsperson
    | .nein => if covidZeit bezug (bezug.plusJahre 3) then .offen else .enteigneter
    | .offen => .offen

/-! ## § 28: Anlagen der Gemeinden -/

inductive Beschlussart where
  | errichtung
  | schliessung
  | auflassung
  deriving DecidableEq, Repr

/-- § 28 Abs 1: Braucht die Gemeinde dafür einen Beschluss der Gemeindevertretung? Nicht bei Schließung oder Auflassung nach § 26.
    `none` innen: Die Auflassung einer Feuerbestattungsanlage nennt der Satz nicht. -/
def beschlussNoetig (stichtag : Datum) (a : Anlage) (art : Beschlussart) (nachP26 : Bool) : Option (Option Bool) :=
  ab inKraft1994 stichtag <|
    match a, art with
    | .feuerbestattung, .auflassung => none
    | .friedhof, .schliessung => some (!nachP26)
    | .friedhof, .auflassung => some (!nachP26)
    | _, _ => some true

/-! ## §§ 34, 35, 43 Abs 2: Alte und erhaltenswerte Grabstellen -/

/-- §§ 34, 32 Abs 1 lit a und c: Bis wann gilt ein beim Inkrafttreten bestehendes Recht? `befristetBis` ist das Ende eines auf
    bestimmte Dauer erworbenen Rechts, `geschlossen` der Tag der Schließung oder Auflassung. Innen heißt `none`: das Recht besteht
    noch ohne Ende. Außen heißt `none` (offen): Ein befristetes Recht auf einem Friedhof, der nicht von der Gemeinde ist, der vor
    Fristablauf geschlossen wird; § 34 sagt „auf diese Dauer“, und die §§ 28 bis 33 gelten nur für Gemeindeanlagen. Entzug und
    Verzicht (§ 32 Abs 1 lit b und d) sind nicht berücksichtigt. -/
def altesRechtEnde (gemeindeFriedhof : Bool) (befristetBis geschlossen : Option Datum) : Option (Option Datum) :=
  match befristetBis, geschlossen with
  | some d, some c => if Datum.le d c then some (some d) else if gemeindeFriedhof then some (some c) else none
  | some d, none => some (some d)
  | none, c => some c

/-- § 43 Abs 2: In den Fällen des § 34 gilt die Grabstellengebühr bis zum Ende des Rechts als abgegolten. -/
def gebuehrAbgegolten (tag : Datum) (ende : Option Datum) : Option Bool :=
  ab inKraft1986 tag (match ende with | some e => Datum.le tag e | none => true)

/-- § 35: Darf eine erhaltungswürdige Grabstelle einer anderen Rechtsperson übertragen werden? -/
def uebertragbarErhaltenswert (stichtag : Datum) (interesse : Wertung) (gemeindeUebernimmt instandhaltungGesichert : Bool) :
    Option Wertung :=
  ab inKraft1986 stichtag (und interesse (ofBool (!gemeindeUebernimmt && instandhaltungGesichert)))

/-! ## §§ 36 bis 43: Friedhofsgebühren -/

/-- § 36 Abs 2: Halten die jährlichen Gebühren in ihrer Gesamtheit den Deckel ein? Beträge in Cent. -/
def gebuehrendeckel (stichtag : Datum) (gebuehren jahreserfordernis : Nat) : Option Bool :=
  ab inKraft2006 stichtag (decide (gebuehren ≤ 2 * jahreserfordernis))

/-- § 38 Abs 2: Richtsatz („soll“) für eine Verlängerung um `jahre` in verhältnismäßiger Höhe des Satzes für zehn Jahre. -/
def verlaengerungsRichtwert (stichtag : Datum) (satzZehnJahre jahre : Nat) : Option Rat :=
  ab inKraft1986 stichtag ((satzZehnJahre : Rat) * (jahre : Rat) / 10)

/-- § 41: Gebührenpflichtige Tage der Leichenhalle: die Tage, die die Leiche auf behördliche Anordnung über die übliche Zeit hinaus
    aufgebahrt bleiben muss, zählen nicht. `none` bei mehr solchen Tagen als Tagen insgesamt. -/
def hallenTage (stichtag : Datum) (tage behoerdlichUeberUeblich : Nat) : Option Nat :=
  if behoerdlichUeberUeblich ≤ tage then ab inKraft1986 stichtag (tage - behoerdlichUeberUeblich) else none

inductive Gebuehr where
  | grabstelle
  | beisetzung
  /-- `behoerdlich`: Die Ausgrabung erfolgt auf behördliche Anordnung (§ 40 Satz 2: dann keine Gebühr). -/
  | enterdigung (behoerdlich : Bool)
  | leichenhalle
  deriving DecidableEq, Repr

inductive Entstehung where
  | verleihungOderErneuerung
  | erfolgteBeisetzung
  | vorlageDerBewilligung
  | beginnDerBenutzung
  | keineGebuehr
  deriving DecidableEq, Repr

/-- §§ 40 Satz 2 und 42 Abs 1: Wann entsteht die Gebührenschuld? -/
def schuldEntsteht (stichtag : Datum) (g : Gebuehr) : Option Entstehung :=
  ab inKraft1986 stichtag <|
    match g with
    | .grabstelle => .verleihungOderErneuerung
    | .beisetzung => .erfolgteBeisetzung
    | .enterdigung false => .vorlageDerBewilligung
    | .enterdigung true => .keineGebuehr
    | .leichenhalle => .beginnDerBenutzung

inductive Schuldner where
  | antragsteller
  | benutzungsberechtigter
  | bestattungsSorgepflichtiger
  /-- Es ist keine Gebühr zu entrichten. -/
  | niemand
  deriving DecidableEq, Repr

/-- §§ 40 Satz 2 und 42 Abs 2: Wer schuldet die Gebühr? -/
def schuldner (stichtag : Datum) (g : Gebuehr) (berechtigterWirdSelbstBestattet : Bool) : Option Schuldner :=
  ab inKraft1986 stichtag <|
    match g with
    | .grabstelle => .antragsteller
    | .enterdigung true => .niemand
    | _ => if berechtigterWirdSelbstBestattet then .bestattungsSorgepflichtiger else .benutzungsberechtigter

/-! ## §§ 44 und 45: Friedhofsordnung und Verbote -/

/-- § 44 Abs 3: Muss die Friedhofsordnung eines kirchlichen (oder Vereins-)Friedhofs die Beerdigung eines Nichtmitglieds zulassen? -/
def zulassungsPflicht (stichtag : Datum) (familiengrab konfessionsFriedhofImOrt gemeindeAnlageImOrt : Bool) : Option Wertung :=
  ab inKraft1986 stichtag <|
    if familiengrab then .ja
    else if !konfessionsFriedhofImOrt && !gemeindeAnlageImOrt then .ja
    else if konfessionsFriedhofImOrt && gemeindeAnlageImOrt then .nein
    else .offen

/-- Die Handlungen des § 45. -/
inductive Handlung where
  | tiereMitbringen
  | laermenOderRadfahren
  | drucksortenVerteilen
  /-- Lit d: Feilbieten von Waren sowie Anbieten gewerblicher Dienste. -/
  | warenFeilbieten
  | gewerblicheDiensteAnbieten
  | abraumAblagern (aufBestimmtemPlatz : Bool)
  | gewerblicheArbeit (angemeldet : Bool)
  | rauchen (friedhofsbesucher : Bool)
  deriving DecidableEq, Repr

/-- § 45 lit a bis g: Ist die Handlung im Friedhof nach § 45 verboten? `false` heißt nur: § 45 nennt sie nicht; die Friedhofsordnung
    kann Weiteres bestimmen. Lit e gilt für Abraum außerhalb der dafür bestimmten Plätze. -/
def verboten (stichtag : Datum) (h : Handlung) : Option Bool :=
  ab inKraft1986 stichtag <|
    match h with
    | .gewerblicheArbeit a => !a
    | .rauchen b => b
    | .abraumAblagern platz => !platz
    | _ => true

/-! ## Sätze und Beispiele -/

theorem friedhofsanlagen_faelle :
    kommtAlsTraegerInBetracht ⟨2026, 1, 1⟩ (.sonstige false) = some false ∧ kommtAlsTraegerInBetracht ⟨2026, 1, 1⟩ (.sonstige true) = some true ∧
    kommtAlsTraegerInBetracht ⟨2026, 1, 1⟩ .gemeinde = some true ∧ kommtAlsTraegerInBetracht ⟨2009, 12, 27⟩ .gemeinde = none ∧
    gemeindeMussSorgen ⟨2026, 1, 1⟩ false = some true ∧ gemeindeMussSorgen ⟨2026, 1, 1⟩ true = some false ∧
    bewilligungErteilbar ⟨2026, 1, 1⟩ .errichtung .ja .nein = some .nein ∧
    bewilligungErteilbar ⟨2026, 1, 1⟩ .erweiterung .nein .ja = some .nein ∧
    bewilligungErteilbar ⟨2026, 1, 1⟩ .auflassung .nein .ja = some .offen ∧
    bewilligungErteilbar ⟨2026, 1, 1⟩ .errichtung .nein .nein = some .offen ∧
    einfriedungNoetig ⟨2026, 1, 1⟩ .urnenhain = some .ja ∧ einfriedungNoetig ⟨2026, 1, 1⟩ .urnenhalle = some .offen ∧
    behoerde ⟨2026, 1, 1⟩ .feuerbestattung false false = some .landesregierung ∧
    behoerde ⟨2026, 1, 1⟩ .friedhof true true = some .landesregierung ∧
    behoerde ⟨2026, 1, 1⟩ .friedhof true false = some .bezirksverwaltungsbehoerde ∧
    behoerde ⟨2026, 1, 1⟩ .friedhof false true = some .bezirksverwaltungsbehoerde := by decide

/-- **§ 25 Abs 3a:** Ist am `tag` kein Bescheid ergangen und die auch verschoben gerechnete Frist vorbei, gilt die Bewilligung als
    erteilt, wenn die Frist die COVID-Zeit 2020 nicht berührt. -/
theorem friedhofsfiktion_nach_frist (e t : Datum) (hab : Datum.le inKraft24 t = true)
    (hc : covidBeruehrt e = false) (h : rechtzeitigMitOderOhneVerschiebung (fristTag e) t = .nein) :
    fiktion e t none = some .ja := by
  simp [fiktion, ab, hab, hc, h, nicht]

/-- Anwendung: Antrag am 2. März 2026, kein Bescheid bis 1. Juli 2026. -/
example : fiktion ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩ none = some .ja :=
  friedhofsfiktion_nach_frist _ _ (by decide) (by decide +kernel) (by decide +kernel)

/-- Ein Antrag vom 10. Februar 2020 (Ende 10. Mai 2020) fällt in die COVID-Zeit: ein Ja wird `offen`, ein Nein bleibt. -/
theorem fiktion_covid :
    fiktion ⟨2020, 2, 10⟩ ⟨2020, 6, 1⟩ none = some .offen ∧ fiktion ⟨2020, 2, 10⟩ ⟨2020, 5, 8⟩ none = some .nein := by
  decide +kernel

/-- Antrag 21. Dezember 2019: Das rechnerische Ende (Samstag, 21. März 2020) liegt vor der COVID-Zeit, das verschobene darin. -/
theorem fiktion_covid_verschoben : fiktion ⟨2019, 12, 21⟩ ⟨2020, 3, 24⟩ none = some .offen := by decide +kernel

/-- § 27 lit c und e in der COVID-Zeit 2020: „verspätet“ wird `offen`. -/
theorem enteignung_covid :
    gerichtsantragRechtzeitig ⟨2019, 4, 1⟩ ⟨2020, 4, 2⟩ = some .offen ∧
    aufhebungsbegehren ⟨2017, 4, 3⟩ ⟨2020, 4, 6⟩ false false = some .offen := by decide +kernel

/-- Grenzen: Antrag 2. März 2026 (Ende 2. Juni 2026, Dienstag); Antrag 28. Februar 2026 (Ende 28. Mai, Donnerstag); Antrag 14. März 2026
    (Ende 14. Juni, ein Sonntag: am 15. Juni `offen`, ab 16. Juni eingetreten). Ein Altantrag
    vom 5. Jänner 2009 läuft ab 28. Dezember 2009 (§ 49 Abs 1); das Ende 28. März 2010 ist ein Sonntag. -/
theorem fiktion_grenzen :
    fiktion ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ none = some .nein ∧ fiktion ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ none = some .ja ∧
    fiktion ⟨2026, 3, 14⟩ ⟨2026, 6, 14⟩ none = some .nein ∧ fiktion ⟨2026, 3, 14⟩ ⟨2026, 6, 15⟩ none = some .offen ∧
    fiktion ⟨2026, 3, 14⟩ ⟨2026, 6, 16⟩ none = some .ja ∧
    fiktion ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 6, 2⟩) = some .nein ∧
    fiktion ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 6, 3⟩) = some .ja ∧
    fiktion ⟨2009, 1, 5⟩ ⟨2010, 3, 28⟩ none = some .nein ∧ fiktion ⟨2009, 1, 5⟩ ⟨2010, 3, 29⟩ none = some .offen ∧ fiktion ⟨2009, 1, 5⟩ ⟨2010, 3, 30⟩ none = some .ja ∧
    fiktion ⟨2009, 1, 5⟩ ⟨2009, 12, 27⟩ none = none := by decide +kernel

theorem friedhofsschliessung_faelle :
    bestattungZulaessig ⟨2026, 1, 1⟩ true = some .nein ∧ bestattungZulaessig ⟨2026, 1, 1⟩ false = some .offen ∧
    bestattungZulaessig ⟨1993, 12, 31⟩ true = none ∧
    schliessungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein ∧ schliessungZulaessig ⟨2026, 1, 1⟩ .ja = some .offen ∧
    verleihungZulaessig ⟨2026, 1, 1⟩ true = some .nein ∧ verleihungZulaessig ⟨2026, 1, 1⟩ false = some .offen ∧
    urneAufGeschlossenem ⟨2026, 1, 1⟩ .nein = some .nein ∧ urneAufGeschlossenem ⟨2026, 1, 1⟩ .ja = some .offen ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein ∧ enteignungZulaessig ⟨2026, 1, 1⟩ .ja = some .offen ∧
    beschlussNoetig ⟨2026, 1, 1⟩ .friedhof .errichtung false = some (some true) ∧
    beschlussNoetig ⟨2026, 1, 1⟩ .friedhof .schliessung true = some (some false) ∧
    beschlussNoetig ⟨2026, 1, 1⟩ .friedhof .auflassung false = some (some true) ∧
    beschlussNoetig ⟨2026, 1, 1⟩ .feuerbestattung .schliessung true = some (some true) ∧
    beschlussNoetig ⟨2026, 1, 1⟩ .feuerbestattung .auflassung false = some none := by decide

theorem enteignung_fristen :
    gerichtsantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    gerichtsantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    gerichtsantragRechtzeitig ⟨2026, 3, 13⟩ ⟨2027, 3, 15⟩ = some .offen ∧
    aufhebungsbegehren ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ false false = some .rechtsperson ∧
    aufhebungsbegehren ⟨2026, 3, 2⟩ ⟨2029, 3, 3⟩ false false = some .enteigneter ∧
    aufhebungsbegehren ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ true true = some .niemand ∧
    aufhebungsbegehren ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ true false = some .offen ∧
    aufhebungsbegehren ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ false true = some .offen := by decide +kernel

theorem grabstellen_alt :
    altesRechtEnde true (some ⟨2001, 1, 1⟩) none = some (some ⟨2001, 1, 1⟩) ∧
    altesRechtEnde true none (some ⟨2030, 1, 1⟩) = some (some ⟨2030, 1, 1⟩) ∧
    altesRechtEnde true (some ⟨2040, 1, 1⟩) (some ⟨2030, 1, 1⟩) = some (some ⟨2030, 1, 1⟩) ∧
    altesRechtEnde true (some ⟨2001, 1, 1⟩) (some ⟨2030, 1, 1⟩) = some (some ⟨2001, 1, 1⟩) ∧
    altesRechtEnde false (some ⟨2040, 1, 1⟩) (some ⟨2030, 1, 1⟩) = none ∧
    altesRechtEnde true none none = some none ∧
    gebuehrAbgegolten ⟨2001, 1, 1⟩ (some ⟨2001, 1, 1⟩) = some true ∧ gebuehrAbgegolten ⟨2001, 1, 2⟩ (some ⟨2001, 1, 1⟩) = some false ∧
    gebuehrAbgegolten ⟨2026, 1, 1⟩ none = some true ∧
    uebertragbarErhaltenswert ⟨2026, 1, 1⟩ .ja false true = some .ja ∧ uebertragbarErhaltenswert ⟨2026, 1, 1⟩ .ja true true = some .nein ∧
    uebertragbarErhaltenswert ⟨2026, 1, 1⟩ .ja false false = some .nein := by decide

/-- **§ 36 Abs 2:** Ist eine Gebührensumme zulässig, ist es jede niedrigere auch. -/
theorem gebuehrendeckel_monoton (d : Datum) (a b e : Nat) (hab : a ≤ b)
    (h : gebuehrendeckel d b e = some true) : gebuehrendeckel d a e = some true := by
  simp only [gebuehrendeckel, ab] at h ⊢
  split at h
  · rename_i hd
    simp only [Option.some.injEq, decide_eq_true_eq] at h
    simp only [hd, ite_true, Option.some.injEq, decide_eq_true_eq]
    omega
  · exact absurd h (by simp)

example : gebuehrendeckel ⟨2026, 1, 1⟩ 150000 100000 = some true :=
  gebuehrendeckel_monoton _ 150000 200000 _ (by decide) (by decide)

theorem gebuehren_faelle :
    gebuehrendeckel ⟨2026, 1, 1⟩ 200000 100000 = some true ∧ gebuehrendeckel ⟨2026, 1, 1⟩ 200001 100000 = some false ∧
    gebuehrendeckel ⟨2006, 9, 1⟩ 200000 100000 = some true ∧ gebuehrendeckel ⟨2006, 8, 31⟩ 1 100000 = none ∧
    hallenTage ⟨2026, 1, 1⟩ 7 3 = some 4 ∧ hallenTage ⟨2026, 1, 1⟩ 3 3 = some 0 ∧ hallenTage ⟨2026, 1, 1⟩ 2 3 = none ∧
    schuldEntsteht ⟨2026, 1, 1⟩ .grabstelle = some .verleihungOderErneuerung ∧
    schuldEntsteht ⟨2026, 1, 1⟩ .beisetzung = some .erfolgteBeisetzung ∧
    schuldEntsteht ⟨2026, 1, 1⟩ (.enterdigung false) = some .vorlageDerBewilligung ∧
    schuldEntsteht ⟨2026, 1, 1⟩ (.enterdigung true) = some .keineGebuehr ∧
    schuldner ⟨2026, 1, 1⟩ (.enterdigung true) false = some .niemand ∧
    schuldEntsteht ⟨2026, 1, 1⟩ .leichenhalle = some .beginnDerBenutzung ∧
    schuldner ⟨2026, 1, 1⟩ .grabstelle true = some .antragsteller ∧
    schuldner ⟨2026, 1, 1⟩ .beisetzung false = some .benutzungsberechtigter ∧
    schuldner ⟨2026, 1, 1⟩ .leichenhalle true = some .bestattungsSorgepflichtiger := by decide

theorem richtwert_fall :
    verlaengerungsRichtwert ⟨2026, 1, 1⟩ 50000 3 = some 15000 ∧ verlaengerungsRichtwert ⟨2026, 1, 1⟩ 50000 10 = some 50000 := by
  decide +kernel

theorem friedhofsordnung_faelle :
    zulassungsPflicht ⟨2026, 1, 1⟩ true true true = some .ja ∧ zulassungsPflicht ⟨2026, 1, 1⟩ false false false = some .ja ∧
    zulassungsPflicht ⟨2026, 1, 1⟩ false true true = some .nein ∧ zulassungsPflicht ⟨2026, 1, 1⟩ false true false = some .offen ∧
    zulassungsPflicht ⟨2026, 1, 1⟩ false false true = some .offen ∧
    verboten ⟨2026, 1, 1⟩ .tiereMitbringen = some true ∧
    verboten ⟨2026, 1, 1⟩ .gewerblicheDiensteAnbieten = some true ∧ verboten ⟨2026, 1, 1⟩ (.rauchen false) = some false ∧
    verboten ⟨2026, 1, 1⟩ (.rauchen true) = some true ∧ verboten ⟨2026, 1, 1⟩ (.abraumAblagern false) = some true ∧
    verboten ⟨2026, 1, 1⟩ (.abraumAblagern true) = some false ∧ verboten ⟨2026, 1, 1⟩ (.gewerblicheArbeit true) = some false ∧
    verboten ⟨2026, 1, 1⟩ (.gewerblicheArbeit false) = some true := by decide

end AustrianLawLean.SbgLBG.Anlagen
