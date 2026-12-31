import AustrianLawLean.RPflG.Verlassenschaft

/-!
# Richter oder Rechtspfleger: Wirkungskreise nach §§ 16, 17a, 19, 20, 21 und 22 RPflG

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Jede Funktion hat ihren eigenen Stichtag und gibt davor `fassungNichtModelliert` aus:

* § 19 (Kindschaft, Erwachsenenschutz, Kuratel): ab 1. August 2018 (§ 45 Abs 14 RPflG, BGBl. I Nr. 58/2018). Nach § 46 Abs 4 und 5
  knüpfen § 19 Abs 2 Z 4 (BGBl. I Nr. 98/2016) und Z 5 (BGBl. I Nr. 59/2017) an den Tag, an dem der verfahrenseinleitende Antrag
  angebracht wird, bei Entscheidungen von Amts wegen an den Tag des Beschlusses. Dieser Tag ist der `stichtag`.
* § 22 (Firmenbuch): ab 1. Jänner 2024 (§ 45 Abs 20), seit dort auch die Flexible Kapitalgesellschaft genannt ist. Abs 2 Z 9
  (Zwangsstrafverfahren nach § 284 UGB und Strafverfahren nach § 9 DriBeG) erst ab 19. Februar 2026 (§ 45 Abs 22); die Fassung davor
  (`NOR40258424`) hat keine Z 9.
* § 17a (Insolvenz): ab 23. Mai 2019 (§ 45 Abs 15). Davor behielt Abs 2 dem Richter auch bei den Bezirksgerichten Entscheidungen vor.
* § 20 Abs 2 (Einziehung von Verwahrnissen): für Einziehungsverfahren, die nach dem 30. April 2011 eingeleitet werden (§ 45 Abs 7).
* § 21 (Grundbuch): ab 1. September 2024 (§ 45 Abs 21).

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`), § 16 (`NOR40187855`),
§ 17a (`NOR40214157`), § 19 (`NOR40204991`), § 20 (`NOR40124547`), § 21 (`NOR40263291`), § 22 (`NOR40275625`).

Zitate:
* **§ 16 Abs 2:** „Dem Richter bleiben stets vorbehalten:“
* **§ 16 Abs 2 Z 6:** „Entscheidungen, bei denen ausländisches Recht anzuwenden ist.“
* **§ 17a:** „Der Wirkungskreis in Insolvenzsachen umfasst die Geschäfte vor dem Bezirksgericht.“
* **§ 19 Abs 1 Z 4:** „Verfahren über den gesetzlichen Unterhaltsanspruch volljähriger Kinder;“
* **§ 19 Abs 2 Z 3:** „die Genehmigung von Vertretungshandlungen oder Zustimmungserklärungen gesetzlicher Vertreter, ausgenommen die
  Genehmigung von Unterhaltsvereinbarungen;“
* **§ 19 Abs 2 Z 4:** „die Überwachung der Anlegung, der Verwaltung und der Veränderung am Stand des Vermögens eines Minderjährigen oder
  einer sonstigen schutzberechtigten Person, wenn der in sinngemäßer Anwendung des § 18 Abs. 3 ermittelte Wert des Vermögens 150 000 Euro
  übersteigt;“
* **§ 20 Abs 2:** „umfasst die Einziehung von Verwahrnissen, deren Wert 10 000 Euro nicht übersteigt“
* **§ 21 Abs 3:** „Dem Richter bleibt die Erledigung von Anträgen nach § 6b GUG vorbehalten.“
* **§ 22 Abs 2 Z 1 lit b:** „einer Gesellschaft mit beschränkter Haftung oder einer Flexiblen Kapitalgesellschaft mit einem Stammkapital ab
  100 000 Euro;“

## Lesarten

* **Eine Sache je Aufruf.** Ein Geschäft kann unter mehrere Sachen fallen (etwa die erste Eintragung einer GmbH, die durch Spaltung oder
  Umwandlung entsteht, § 22 Abs 2 Z 1 lit b und Z 4). Dann entscheidet der Richter, sobald eine davon vorbehalten ist; das Modell prüft je
  Aufruf nur eine.
* **„Richter“ heißt: nicht im Wirkungskreis.** Fällt ein Geschäft nicht in den Wirkungskreis des Rechtspflegers, gibt das Modell `richter` aus.
* **Stammkapital bei Änderungen (§ 22 Abs 2 Z 2 lit a).** Der Text sagt nicht, ob das Stammkapital vor oder nach der Änderung zählt. Liegen
  beide Werte auf derselben Seite der Grenze, ist das gleichgültig; liegen sie auf verschiedenen Seiten, ist die Antwort `offen`.
* **§ 19 Abs 2 Z 6.** Der Richtervorbehalt trifft Personen, die nicht österreichische Staatsbürger sind oder ihren gewöhnlichen Aufenthalt
  im Ausland haben, bei allen „nicht rein vermögensrechtlichen Entscheidungen“. Ob eine Entscheidung rein vermögensrechtlich ist, ist eine
  Rechtsfrage (Eingabe `reinVermoegensrechtlich`, Voreinstellung `offen`).

## Rechtsprechung

Abfragen im RIS nach `RpflG 1985` (Justiz, VwGH, VfGH, LVwG, 29. Dezember 2026): VwGH 2013/16/0225 und 2002/16/0211 zu § 22
(die Bestellung von Prüfern fällt in die Zuständigkeit des Firmenbuchgerichts und ist dort dem Richter vorbehalten); OGH 1Ob589/86 zu einer
früheren Fassung des § 19 Abs 2. Keine dieser Entscheidungen betrifft eine der Wertgrenzen.

## Befunde

* Über das Vermögen eines Minderjährigen wacht der Richter, wenn es 150 000 Euro übersteigt; bis zu diesem Betrag ist es der Rechtspfleger,
  wenn kein anderer Vorbehalt greift (`vermoegen_ueber_grenze`, `vermoegen_bis_grenze`).
* Die erste Eintragung einer GmbH oder FlexKapG ab 100 000 Euro Stammkapital ist dem Richter vorbehalten (`kapital_ab_grenze`,
  `kapital_unter_grenze`).
* Ein Vorbehalt des § 16 Abs 2 gilt in jedem dieser Wirkungskreise (`allgemeiner_vorbehalt`).

## Nicht modelliert

* § 17 (Zivilprozess- und Exekutionssachen). Die gemeinsamen Geschäfte des § 16 Abs 1 und § 18 stehen im Modul Verlassenschaft.
* Die Verfügungen zur Einziehung nach dem VerwEinzG.
* §§ 9 und 10: Der Richter kann eine Sache an sich ziehen, der Rechtspfleger muss in Fällen vorlegen. Das Modell sagt, wer nach dem
  Wirkungskreis zuständig ist.
* § 18 Abs 3 und § 19 Abs 2 Z 4: die Ermittlung des Wertes; der Wert ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17a, 19 bis 22 RPflG (Richter oder Rechtspfleger: Obsorge, Unterhalt, Vermögen über 150 000 Euro, GmbH ab 100 000 Euro Stammkapital, Verwahrnisse bis 10 000 Euro, Insolvenz, Grundbuch) | `vermoegen_ueber_grenze`, `kapital_ab_grenze`, `allgemeiner_vorbehalt`

namespace AustrianLawLean.RPflG.Wirkungskreis

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RPflG.Verlassenschaft (Zustaendigkeit AllgemeineVorbehalte musterOhneVorbehalt)

/-- Die Wertgrenze des § 19 Abs 2 Z 4: 150 000 Euro in Cent. -/
def vermoegensgrenzeCent : Nat := 15000000

/-- Aus dem Richtervorbehalt wird die Zuständigkeit; vor dem Beginn der modellierten Fassung gibt es kein Ergebnis. -/
def ausVorbehalt (stichtag beginn : Tag) (vorbehalt : Wertung) : Zustaendigkeit :=
  if stichtag < beginn then .fassungNichtModelliert
  else match vorbehalt with
    | .ja => .richter
    | .nein => .rechtspfleger
    | .offen => .offen

/-- Ist ein Betrag in Cent größer als die Grenze? Ein nicht ermittelter Betrag ist `offen`. -/
def uebersteigt (grenzeCent : Nat) : Option Nat → Wertung
  | some w => Wertung.ofBool (decide (grenzeCent < w))
  | none => .offen

/-! ## § 19: Kindschaft, Erwachsenenschutz, Kuratel -/

/-- Die Sachen des § 19, die das Modell unterscheidet. -/
inductive PflegschaftsSache where
  /-- Gesetzlicher Unterhaltsanspruch eines volljährigen Kindes (Abs 1 Z 4). -/
  | unterhaltVolljaehriger
  /-- Ein anderes Geschäft in Pflegschaftsangelegenheiten, das unter keine Ziffer des Abs 2 fällt (Abs 1 Z 1). -/
  | sonstigesPflegschaftsgeschaeft
  /-- Abstammung, Ehelicherklärung, Ehefähigkeit, Pflegevertrag, Annahme an Kindes statt (Abs 2 Z 1). -/
  | abstammungOderAdoption
  /-- Obsorge, persönliche Kontakte und andere rein persönliche Rechte und Pflichten, Ersetzung von Zustimmungen (Abs 2 Z 2). -/
  | obsorgeOderKontakte
  /-- Genehmigung einer Vertretungshandlung oder Zustimmung eines gesetzlichen Vertreters (Abs 2 Z 3). -/
  | vertretungsgenehmigung (unterhaltsvereinbarung : Bool)
  /-- Überwachung des Vermögens eines Minderjährigen oder einer schutzberechtigten Person (Abs 2 Z 4); Wert in Cent. -/
  | vermoegensueberwachung (wertCent : Option Nat)
  /-- Erwachsenenvertreter oder Kurator für Ungeborene (Abs 2 Z 5 lit a und b). -/
  | erwachsenenvertreterOderUngeborenenkurator
  /-- Kurator für Abwesende (Abs 2 Z 5 lit c, erster Fall). -/
  | abwesenheitskurator (nichtOesterreicher anhaltspunkteAuslandsaufenthalt : Bool)
  /-- Kurator für unbekannte Teilnehmer an einem Geschäft (Abs 2 Z 5 lit c, zweiter Fall). -/
  | kuratorUnbekannteTeilnehmer
  /-- Belehrung eines Minderjährigen nach einer zurückgelegten Anzeige (Abs 2 Z 7). -/
  | belehrungMinderjaehriger
  /-- Angelegenheiten nach dem UbG oder dem HeimAufG (Abs 2 Z 8 und 9). -/
  | unterbringungOderHeimaufenthalt
  /-- Exekution zur Sicherstellung (Abs 1 Z 2): auf einen Titel des Pflegschaftsgerichts über Unterhalt, ohne Zwangsverwaltung. -/
  | exekutionZurSicherstellung (titelPflegschaftsgericht zwangsverwaltung : Bool)
  /-- Einstweilige Verfügung nach § 382a oder § 382 Z 8 lit a EO (Abs 1 Z 3); fällt die Hauptsache in den Wirkungskreis des Rechtspflegers? -/
  | einstweiligeVerfuegung (hauptsacheBeimRechtspfleger : Bool)
  /-- Antrag nach § 35 oder § 36 EO (Abs 1 Z 5); betrifft er eine Unterhaltssache nach Z 1 oder 4? -/
  | antragNach35oder36EO (unterhaltssache : Bool)
  deriving Repr, DecidableEq

/-- Der Vorbehalt, der sich aus der Art der Sache ergibt (§ 19 Abs 2 Z 1 bis 5 und 7 bis 9). -/
def sacheVorbehalten : PflegschaftsSache → Wertung
  | .unterhaltVolljaehriger => .nein
  | .sonstigesPflegschaftsgeschaeft => .nein
  | .abstammungOderAdoption => .ja
  | .obsorgeOderKontakte => .ja
  | .vertretungsgenehmigung u => Wertung.ofBool (!u)
  | .vermoegensueberwachung w => uebersteigt vermoegensgrenzeCent w
  | .erwachsenenvertreterOderUngeborenenkurator => .ja
  | .abwesenheitskurator a b => Wertung.ofBool (a || b)
  | .kuratorUnbekannteTeilnehmer => .ja
  | .belehrungMinderjaehriger => .ja
  | .unterbringungOderHeimaufenthalt => .ja
  | .exekutionZurSicherstellung t z => if t && !z then .nein else .offen
  | .einstweiligeVerfuegung h => if h then .nein else .offen
  | .antragNach35oder36EO u => if u then .nein else .offen

/-- Ein Fall in Kindschafts-, Erwachsenenschutz- oder Kuratelsangelegenheiten. -/
structure Pflegschaftsfall where
  sache : PflegschaftsSache
  /-- Die betroffene Person ist nicht österreichische Staatsbürgerin oder hat den gewöhnlichen Aufenthalt im Ausland (Abs 2 Z 6). -/
  auslandsbezug : Bool
  /-- Ist die Entscheidung rein vermögensrechtlich (Abs 2 Z 6)? -/
  reinVermoegensrechtlich : Wertung := .offen
  vorbehalte : AllgemeineVorbehalte
  deriving Repr

/-- Der Beginn der modellierten Fassung des § 19: 1. August 2018. -/
def beginnPflegschaft : Tag := tagNr 2018 8 1

/-- Der Richtervorbehalt aus § 19 Abs 2 Z 6: Auslandsbezug und nicht rein vermögensrechtlich. -/
def auslandsVorbehalt (f : Pflegschaftsfall) : Wertung :=
  Wertung.und (Wertung.ofBool f.auslandsbezug) f.reinVermoegensrechtlich.nicht

/-- Wer in einer Pflegschaftssache zuständig ist; `stichtag` ist der Tag des verfahrenseinleitenden Antrags oder des Beschlusses von Amts
wegen (§ 46 Abs 4 und 5).

@key 10002703/p19/abs1/satz1
@key 10002703/p19/abs1/z1
@key 10002703/p19/abs1/z4
@key 10002703/p19/abs2
@key 10002703/p19/abs1/z2
@key 10002703/p19/abs1/z3
@key 10002703/p19/abs1/z5

Wo die Bedingung der Z 2, 3 oder 5 fehlt, nennt Abs 1 die Sache nicht: `offen`. Bei Z 3 bezieht das Modell das „sofern“ auf beide
Verfügungen (**Lesart**); ohne Hauptsache beim Rechtspfleger bleibt auch die nach § 382a `offen`. -/
def zustaendigPflegschaft (stichtag : Tag) (f : Pflegschaftsfall) : Zustaendigkeit :=
  ausVorbehalt stichtag beginnPflegschaft
    (Wertung.oder (Wertung.oder (Wertung.ofBool f.vorbehalte.greift) (sacheVorbehalten f.sache)) (auslandsVorbehalt f))

/-! ## § 22: Firmenbuch -/

/-- Die Sachen des Firmenbuchs, die das Modell unterscheidet. -/
inductive FirmenbuchSache where
  /-- Erste Eintragung eines Rechtsträgers nach § 2 Z 4, 6, 7, 8 oder 9 FBG, nicht nur seiner Zweigniederlassung (Abs 2 Z 1 lit a). -/
  | ersteEintragungNachFbgListe
  /-- Erste Eintragung einer GmbH oder FlexKapG (Abs 2 Z 1 lit b); Stammkapital in Cent. -/
  | ersteEintragungGmbH (stammkapitalCent : Option Nat)
  /-- Erste Eintragung der Zweigniederlassung eines ausländischen Rechtsträgers (Abs 2 Z 1 lit c). -/
  | ersteEintragungAuslandsniederlassung (sitzInEU : Bool)
  /-- Änderung des Gesellschaftsvertrags einer GmbH oder FlexKapG (Abs 2 Z 2 lit a); Stammkapital vor und nach der Änderung in Cent. -/
  | aenderungGmbHVertrag (vorherCent nachherCent : Option Nat)
  /-- Änderung einer Satzung, eines anderen Gesellschafts- oder Genossenschaftsvertrags oder einer Stiftungsurkunde (Abs 2 Z 2 lit a). -/
  | aenderungAndereSatzung
  /-- Auflösung einer Kapitalgesellschaft, Genossenschaft, eines Versicherungsvereins auf Gegenseitigkeit oder einer Privatstiftung
  (Abs 2 Z 2 lit b). -/
  | aufloesung (kraftGesetzes : Bool)
  /-- Nichtigkeit von Beschlüssen der Hauptversammlung, Generalversammlung oder Gesellschafter (Abs 2 Z 2 lit c). -/
  | nichtigkeitVonBeschluessen
  /-- Gerichtliche Bestellung oder Abberufung von Vertretern, Aufsichtsräten, Prüfern, Abwicklern (Abs 2 Z 3). -/
  | bestellungOderAbberufung
  /-- Verschmelzung, Umwandlung, Betriebsübergang, Spaltung, EWIV, Gesellschafterausschluss, EU-Umgründung (Abs 2 Z 4, 5, 7 und 8). -/
  | umgruendung
  /-- Angelegenheit nach SEG oder SCEG (Abs 2 Z 6); `ausgenommeneEintragung`: eine Eintragung nach § 3 Abs 1 Z 8, 9, 12, 13, 14 oder
  § 5a Z 3 FBG. -/
  | europaeischeGesellschaft (ausgenommeneEintragung : Bool)
  /-- Ordentliches Zwangsstrafverfahren nach § 284 UGB bei einer mittelgroßen oder großen Gesellschaft oder Genossenschaft (Abs 2 Z 9). -/
  | zwangsstrafeOrdentlich (mittelgrossOderGross : Bool)
  /-- Strafverfahren nach § 9 DriBeG (Abs 2 Z 9). -/
  | drittlandBerichtStrafverfahren
  /-- Verfahren nach § 280a UGB (Abs 1). -/
  | verfahren280a (sitzInEU : Bool)
  /-- Ein anderes mit der Führung des Firmenbuchs zusammenhängendes Geschäft, das unter keine Ziffer des Abs 2 fällt (Abs 1). -/
  | sonstiges
  deriving Repr, DecidableEq

/-- Die Grenze des Stammkapitals nach § 22 Abs 2 Z 1 lit b und Z 2 lit a: 100 000 Euro in Cent. -/
def kapitalGrenzeCent : Nat := 10000000

/-- Erreicht das Stammkapital die Grenze („ab 100 000 Euro“)? -/
def abKapitalGrenze : Option Nat → Wertung
  | some k => Wertung.ofBool (decide (kapitalGrenzeCent ≤ k))
  | none => .offen

/-- Liegt das Stammkapital vor und nach der Änderung auf derselben Seite der Grenze, entscheidet diese Seite; sonst `offen`. -/
def beideSeiten (a b : Wertung) : Wertung := if a = b then a else .offen

/-- Der Vorbehalt aus der Art der Firmenbuchsache. -/
def firmenbuchVorbehalten : FirmenbuchSache → Wertung
  | .ersteEintragungNachFbgListe => .ja
  | .ersteEintragungGmbH k => abKapitalGrenze k
  | .ersteEintragungAuslandsniederlassung eu => Wertung.ofBool (!eu)
  | .aenderungGmbHVertrag v n => beideSeiten (abKapitalGrenze v) (abKapitalGrenze n)
  | .aenderungAndereSatzung => .ja
  | .aufloesung kraft => Wertung.ofBool (!kraft)
  | .nichtigkeitVonBeschluessen => .ja
  | .bestellungOderAbberufung => .ja
  | .umgruendung => .ja
  | .europaeischeGesellschaft aus => Wertung.ofBool (!aus)
  | .zwangsstrafeOrdentlich g => Wertung.ofBool g
  | .drittlandBerichtStrafverfahren => .ja
  | .verfahren280a eu => Wertung.ofBool (!eu)
  | .sonstiges => .nein

/-- Der Beginn der modellierten Fassung je Sache: 1. Jänner 2024, für die Verfahren des Abs 2 Z 9 der 19. Februar 2026. -/
def beginnFirmenbuch : FirmenbuchSache → Tag
  | .drittlandBerichtStrafverfahren => tagNr 2026 2 19
  | .zwangsstrafeOrdentlich _ => tagNr 2026 2 19
  | _ => tagNr 2024 1 1

/-- Wer in einer Firmenbuchsache zuständig ist; `stichtag` ist der Tag des verfahrenseinleitenden Antrags oder des Beschlusses von Amts
wegen (§ 46 Abs 4).

@key 10002703/p22/abs1
@key 10002703/p22/abs2 -/
def zustaendigFirmenbuch (stichtag : Tag) (s : FirmenbuchSache) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (beginnFirmenbuch s) (Wertung.oder (Wertung.ofBool v.greift) (firmenbuchVorbehalten s))

/-! ## § 17a: Insolvenz, § 20 Abs 2: Verwahrnisse, § 21: Grundbuch -/

/-- Insolvenzsachen: Der Wirkungskreis umfasst die Geschäfte vor dem Bezirksgericht; `stichtag` ist der Tag des Geschäfts.

@key 10002703/p17a -/
def zustaendigInsolvenz (stichtag : Tag) (vorBezirksgericht : Bool) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (tagNr 2019 5 23) (Wertung.ofBool (v.greift || !vorBezirksgericht))

/-- Einziehung eines gerichtlichen Verwahrnisses; `eingeleitet` ist der Tag der Einleitung des Einziehungsverfahrens, der Wert in Cent.

@key 10002703/p20/abs2 -/
def zustaendigVerwahrnis (eingeleitet : Tag) (wertCent : Option Nat) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt eingeleitet (tagNr 2011 5 1) (Wertung.oder (Wertung.ofBool v.greift) (uebersteigt 1000000 wertCent))

/-- Geschäfte des Grundbuchsverfahrens und der Urkundenhinterlegung (§ 21 Abs 1 Z 1): Dem Richter bleiben die Anträge nach § 6b GUG
(Abs 3).

@key 10002703/p21/abs1/satz1
@key 10002703/p21/abs1/z1
@key 10002703/p21/abs3 -/
def zustaendigGrundbuch (stichtag : Tag) (antragNach6bGUG : Bool) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (tagNr 2024 9 1) (Wertung.ofBool (v.greift || antragNach6bGUG))

/-- Gerichtliche Hinterlegung nach § 1425 ABGB im Außerstreitverfahren.

@key 10002703/p20/abs1 -/
def zustaendigErlag (stichtag : Tag) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (tagNr 2011 5 1) (Wertung.ofBool v.greift)

/-- Die Schritte im Anlegungs- und Ergänzungsverfahren (§ 21 Abs 1 Z 2). -/
inductive AnlegungsSchritt where
  /-- Verzeichnisse, Entwürfe und Einlagen verfassen. -/
  | verfassen
  /-- Einwendungen, Anmeldungen und Widersprüche; wird nur die Berichtigung offenbarer Unrichtigkeiten begehrt? -/
  | einwendung (nurOffenbareUnrichtigkeit : Bool)
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Z 2: Anlegung und Ergänzung des Grundbuchs. Das „sofern“ bezieht das Modell auf die Einwendungen, Anmeldungen und
    Widersprüche (**Lesart**); geht das Begehren weiter, nennt der Text es nicht (`offen`).

@key 10002703/p21/abs1/z2 -/
def zustaendigAnlegung (stichtag : Tag) (s : AnlegungsSchritt) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (tagNr 2024 9 1) (Wertung.oder (Wertung.ofBool v.greift)
    (match s with
      | .verfassen => .nein
      | .einwendung nur => if nur then .nein else .offen))

/-- § 21 Abs 2: die Geschäfte der Schiffsregister.

@key 10002703/p21/abs2 -/
def zustaendigSchiffsregister (stichtag : Tag) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  ausVorbehalt stichtag (tagNr 2024 9 1) (Wertung.ofBool v.greift)

example : zustaendigErlag (tagNr 2026 6 1) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigAnlegung (tagNr 2026 6 1) .verfassen musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigAnlegung (tagNr 2026 6 1) (.einwendung false) musterOhneVorbehalt = .offen ∧
    zustaendigSchiffsregister (tagNr 2026 6 1) ⟨false, false, true, false, false⟩ = .richter := by decide

example : zustaendigErlag (tagNr 2011 4 30) musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigErlag (tagNr 2011 5 1) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigAnlegung (tagNr 2024 8 31) .verfassen musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigAnlegung (tagNr 2024 9 1) (.einwendung true) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigSchiffsregister (tagNr 2024 8 31) musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigSchiffsregister (tagNr 2024 9 1) musterOhneVorbehalt = .rechtspfleger ∧
    sacheVorbehalten (.antragNach35oder36EO false) = .offen := by decide

/-! ## Sätze und Beispiele -/

/-- Ein Vorbehalt des § 16 Abs 2 gilt in jedem dieser Wirkungskreise: Ab dem spätesten der Beginntage aller fünf Funktionen entscheidet
jeweils der Richter. -/
theorem allgemeiner_vorbehalt (t : Tag) (f : Pflegschaftsfall) (s : FirmenbuchSache) (b : Bool) (w : Option Nat)
    (v : AllgemeineVorbehalte) (hv : v.greift = true) (hf : f.vorbehalte = v) (h1 : beginnPflegschaft ≤ t)
    (h2 : beginnFirmenbuch s ≤ t) (h3 : tagNr 2024 9 1 ≤ t) (h4 : tagNr 2019 5 23 ≤ t) (h5 : tagNr 2011 5 1 ≤ t) :
    zustaendigPflegschaft t f = .richter ∧ zustaendigFirmenbuch t s v = .richter ∧ zustaendigInsolvenz t b v = .richter ∧
      zustaendigVerwahrnis t w v = .richter ∧ zustaendigGrundbuch t b v = .richter := by
  have hja : ∀ x : Wertung, Wertung.oder .ja x = .ja := fun _ => rfl
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [zustaendigPflegschaft, ausVorbehalt, Nat.not_lt.mpr h1, hf, hv, Wertung.ofBool, hja]
  · simp [zustaendigFirmenbuch, ausVorbehalt, Nat.not_lt.mpr h2, hv, Wertung.ofBool, hja]
  · simp [zustaendigInsolvenz, ausVorbehalt, Nat.not_lt.mpr h4, hv, Wertung.ofBool]
  · simp [zustaendigVerwahrnis, ausVorbehalt, Nat.not_lt.mpr h5, hv, Wertung.ofBool, hja]
  · simp [zustaendigGrundbuch, ausVorbehalt, Nat.not_lt.mpr h3, hv, Wertung.ofBool]

example : zustaendigInsolvenz (tagNr 2026 6 1) true ⟨false, false, false, true, false⟩ = .richter := by decide

/-- Übersteigt das Vermögen 150 000 Euro, überwacht der Richter; das gilt auch, wenn sonst nichts feststeht. -/
theorem vermoegen_ueber_grenze (t : Tag) (w : Nat) (a : Bool) (r : Wertung) (v : AllgemeineVorbehalte)
    (h : beginnPflegschaft ≤ t) (hw : 15000000 < w) :
    zustaendigPflegschaft t ⟨.vermoegensueberwachung (some w), a, r, v⟩ = .richter := by
  have hn : ¬ t < beginnPflegschaft := Nat.not_lt.mpr h
  simp only [zustaendigPflegschaft, ausVorbehalt, sacheVorbehalten, uebersteigt, vermoegensgrenzeCent, auslandsVorbehalt, hn, hw, decide_true]
  cases v.greift <;> cases a <;> cases r <;> rfl

example : zustaendigPflegschaft (tagNr 2026 6 1) ⟨.vermoegensueberwachung (some 15000001), false, .offen, musterOhneVorbehalt⟩ =
    .richter := by decide

/-- Bis zu 150 000 Euro wacht der Rechtspfleger, wenn kein Vorbehalt des § 16 Abs 2 greift und kein Auslandsbezug besteht. -/
theorem vermoegen_bis_grenze (t : Tag) (w : Nat) (r : Wertung) (h : beginnPflegschaft ≤ t) (hw : w ≤ 15000000) :
    zustaendigPflegschaft t ⟨.vermoegensueberwachung (some w), false, r, musterOhneVorbehalt⟩ = .rechtspfleger := by
  have hn : ¬ t < beginnPflegschaft := Nat.not_lt.mpr h
  have hw' : ¬ 15000000 < w := Nat.not_lt.mpr hw
  simp only [zustaendigPflegschaft, ausVorbehalt, sacheVorbehalten, uebersteigt, vermoegensgrenzeCent, auslandsVorbehalt, hn, hw', decide_false]
  cases r <;> rfl

example : zustaendigPflegschaft (tagNr 2026 6 1) ⟨.vermoegensueberwachung (some 15000000), false, .offen, musterOhneVorbehalt⟩ =
    .rechtspfleger := by decide

/-- Die erste Eintragung einer GmbH oder FlexKapG ab 100 000 Euro Stammkapital ist dem Richter vorbehalten. -/
theorem kapital_ab_grenze (t : Tag) (k : Nat) (v : AllgemeineVorbehalte) (h : tagNr 2024 1 1 ≤ t) (hk : kapitalGrenzeCent ≤ k) :
    zustaendigFirmenbuch t (.ersteEintragungGmbH (some k)) v = .richter := by
  have hn : ¬ t < tagNr 2024 1 1 := Nat.not_lt.mpr h
  simp only [zustaendigFirmenbuch, beginnFirmenbuch, ausVorbehalt, firmenbuchVorbehalten, abKapitalGrenze, hn, hk, decide_true]
  cases v.greift <;> rfl

/-- Unter 100 000 Euro Stammkapital ist die erste Eintragung für sich genommen nicht vorbehalten: Der Rechtspfleger ist zuständig, wenn kein
Vorbehalt des § 16 Abs 2 greift und die Eintragung nicht zugleich eine Maßnahme nach einer anderen Ziffer ist (etwa Z 4). -/
theorem kapital_unter_grenze (t : Tag) (k : Nat) (h : tagNr 2024 1 1 ≤ t) (hk : k < kapitalGrenzeCent) :
    zustaendigFirmenbuch t (.ersteEintragungGmbH (some k)) musterOhneVorbehalt = .rechtspfleger := by
  have hn : ¬ t < tagNr 2024 1 1 := Nat.not_lt.mpr h
  have hk' : ¬ kapitalGrenzeCent ≤ k := Nat.not_le.mpr hk
  simp only [zustaendigFirmenbuch, beginnFirmenbuch, ausVorbehalt, firmenbuchVorbehalten, abKapitalGrenze, hn, hk', decide_false]
  rfl

example : zustaendigFirmenbuch (tagNr 2026 6 1) (.ersteEintragungGmbH (some 10000000)) musterOhneVorbehalt = .richter ∧
    zustaendigFirmenbuch (tagNr 2026 6 1) (.ersteEintragungGmbH (some 9999999)) musterOhneVorbehalt = .rechtspfleger := by
  decide

/-- Wird das Stammkapital bei der Änderung über die Grenze gehoben oder unter sie gesenkt, ist die Zuständigkeit offen. -/
theorem beispiel_kapitalwechsel :
    zustaendigFirmenbuch (tagNr 2026 6 1) (.aenderungGmbHVertrag (some 3500000) (some 10000000)) musterOhneVorbehalt = .offen ∧
    zustaendigFirmenbuch (tagNr 2026 6 1) (.aenderungGmbHVertrag (some 10000000) (some 3500000)) musterOhneVorbehalt = .offen ∧
    zustaendigFirmenbuch (tagNr 2026 6 1) (.aenderungGmbHVertrag (some 3500000) (some 9999999)) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigFirmenbuch (tagNr 2026 6 1) (.aenderungGmbHVertrag (some 10000000) (some 20000000)) musterOhneVorbehalt = .richter := by
  decide

/-- Jede Ziffer des § 22 Abs 2 an je einem Beispiel, dazu die Ausnahmen, die beim Rechtspfleger bleiben. -/
theorem beispiel_firmenbuch_ziffern :
    let t := tagNr 2026 6 1
    let z := fun s => zustaendigFirmenbuch t s musterOhneVorbehalt
    z .ersteEintragungNachFbgListe = .richter ∧ z (.ersteEintragungGmbH none) = .offen ∧
    z (.ersteEintragungAuslandsniederlassung false) = .richter ∧ z (.ersteEintragungAuslandsniederlassung true) = .rechtspfleger ∧
    z .aenderungAndereSatzung = .richter ∧ z (.aufloesung false) = .richter ∧ z (.aufloesung true) = .rechtspfleger ∧
    z .nichtigkeitVonBeschluessen = .richter ∧ z .bestellungOderAbberufung = .richter ∧ z .umgruendung = .richter ∧
    z (.europaeischeGesellschaft false) = .richter ∧ z (.europaeischeGesellschaft true) = .rechtspfleger ∧
    z (.zwangsstrafeOrdentlich true) = .richter ∧ z (.zwangsstrafeOrdentlich false) = .rechtspfleger ∧
    z .drittlandBerichtStrafverfahren = .richter ∧ z (.verfahren280a true) = .rechtspfleger ∧
    z (.verfahren280a false) = .richter ∧ z .sonstiges = .rechtspfleger := by
  decide

/-- Jede Art der Pflegschaftssache an je einem Beispiel, ohne Auslandsbezug und ohne Vorbehalt des § 16 Abs 2. -/
theorem beispiel_pflegschaft_ziffern :
    let t := tagNr 2026 6 1
    let z := fun s => zustaendigPflegschaft t ⟨s, false, .offen, musterOhneVorbehalt⟩
    z .unterhaltVolljaehriger = .rechtspfleger ∧ z .sonstigesPflegschaftsgeschaeft = .rechtspfleger ∧
    z .abstammungOderAdoption = .richter ∧ z .obsorgeOderKontakte = .richter ∧
    z (.vertretungsgenehmigung true) = .rechtspfleger ∧ z (.vertretungsgenehmigung false) = .richter ∧
    z (.vermoegensueberwachung none) = .offen ∧ z .erwachsenenvertreterOderUngeborenenkurator = .richter ∧
    z (.abwesenheitskurator false false) = .rechtspfleger ∧ z (.abwesenheitskurator true false) = .richter ∧
    z (.abwesenheitskurator false true) = .richter ∧ z .kuratorUnbekannteTeilnehmer = .richter ∧
    z .belehrungMinderjaehriger = .richter ∧ z .unterbringungOderHeimaufenthalt = .richter ∧
    z (.exekutionZurSicherstellung true false) = .rechtspfleger ∧ z (.exekutionZurSicherstellung true true) = .offen ∧
    z (.einstweiligeVerfuegung true) = .rechtspfleger ∧ z (.einstweiligeVerfuegung false) = .offen ∧
    z (.antragNach35oder36EO true) = .rechtspfleger := by
  decide

/-- Mit Auslandsbezug entscheidet die Frage, ob die Entscheidung rein vermögensrechtlich ist (§ 19 Abs 2 Z 6). -/
theorem beispiel_auslandsbezug :
    let t := tagNr 2026 6 1
    let z := fun r => zustaendigPflegschaft t ⟨.unterhaltVolljaehriger, true, r, musterOhneVorbehalt⟩
    z .ja = .rechtspfleger ∧ z .nein = .richter ∧ z .offen = .offen := by
  decide

/-- Verwahrnisse bis 10 000 Euro zieht der Rechtspfleger ein, darüber der Richter. -/
theorem beispiel_verwahrnis_grenze :
    zustaendigVerwahrnis (tagNr 2026 6 1) (some 1000000) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigVerwahrnis (tagNr 2026 6 1) (some 1000001) musterOhneVorbehalt = .richter ∧
    zustaendigVerwahrnis (tagNr 2026 6 1) none musterOhneVorbehalt = .offen := by
  decide

/-- Insolvenz vor dem Bezirksgericht oder dem Landesgericht; Grundbuch mit und ohne Antrag nach § 6b GUG. -/
theorem beispiel_insolvenz_grundbuch :
    zustaendigInsolvenz (tagNr 2026 6 1) true musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigInsolvenz (tagNr 2026 6 1) false musterOhneVorbehalt = .richter ∧
    zustaendigGrundbuch (tagNr 2026 6 1) false musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigGrundbuch (tagNr 2026 6 1) true musterOhneVorbehalt = .richter := by
  decide

/-- Der erste Tag jeder modellierten Fassung und der Tag davor. -/
theorem beispiel_fassungen_wirkungskreis :
    zustaendigInsolvenz (tagNr 2019 5 22) true musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigInsolvenz (tagNr 2019 5 23) true musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigGrundbuch (tagNr 2024 8 31) false musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigGrundbuch (tagNr 2024 9 1) false musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigVerwahrnis (tagNr 2011 4 30) (some 1) musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigVerwahrnis (tagNr 2011 5 1) (some 1) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigFirmenbuch (tagNr 2023 12 31) .sonstiges musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigFirmenbuch (tagNr 2024 1 1) .sonstiges musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigFirmenbuch (tagNr 2026 2 18) .drittlandBerichtStrafverfahren musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigFirmenbuch (tagNr 2026 2 19) .drittlandBerichtStrafverfahren musterOhneVorbehalt = .richter ∧
    zustaendigFirmenbuch (tagNr 2026 2 18) (.zwangsstrafeOrdentlich true) musterOhneVorbehalt = .fassungNichtModelliert ∧
    zustaendigFirmenbuch (tagNr 2026 2 19) (.zwangsstrafeOrdentlich true) musterOhneVorbehalt = .richter ∧
    zustaendigPflegschaft (tagNr 2018 7 31) ⟨.obsorgeOderKontakte, false, .offen, musterOhneVorbehalt⟩ = .fassungNichtModelliert ∧
    zustaendigPflegschaft (tagNr 2018 8 1) ⟨.obsorgeOderKontakte, false, .offen, musterOhneVorbehalt⟩ = .richter := by
  decide

end AustrianLawLean.RPflG.Wirkungskreis
