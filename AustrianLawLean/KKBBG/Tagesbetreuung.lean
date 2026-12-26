import AustrianLawLean.Grundlagen.Sammlungsrecht

/-!
# K-KBBG: Sperre, Tagesbetreuung und Kleingruppen (§§ 19, 45, 46, 50 bis 51d)

Wortlaut aus dem RIS, Fassung vom 26. Dezember 2026 (Gesetzesnummer 20000229), CC BY 4.0.

§ 45 Abs 1 Satz 2, Dokumentnummer LKT40017895:

„Die Bewilligung ist mindestens vier Monate vor Aufnahme der Tätigkeit bei der Landesregierung zu beantragen.“

§ 45 Abs 5, Dokumentnummer LKT40017895:

„Eine Bewilligung nach Abs. 1 ist zu entziehen, wenn a) die Sperre gemäß § 49 iVm § 19 mehr als sechs Monate nicht
aufgehoben wurde oder b) die Tätigkeit als Tagesmutter oder Tagesvater mehr als zwei Jahre ohne Unterbrechung nicht ausgeübt
wird, ausgenommen Unterbrechungen der Tätigkeit bis zu einem Ausmaß von drei Jahren aufgrund einer Krankheit, Zeiten des
Bezuges des Kinderbetreuungsgeldes oder einer Pflegekarenz oder Familienhospizkarenz oder aus sonstigen
berücksichtigungswürdigen Gründen.“

§ 51a Abs 2 lit c, Dokumentnummer LKT40021363:

„pro Gruppe höchstens sechs Kinder zeitgleich anwesend sind und pro Standort einer Kleingruppe höchstens zwei Gruppen
vorgesehen sind“

Fassung: § 19 (`LKT40011279`), § 45 (`LKT40017895`), § 46 (`LKT40019746`), § 50 (`LKT40019748`), § 51 (`LKT40019749`),
§ 51a (`LKT40021363`), § 51d (`LKT40021366`); Gesetzesnummer 20000229.

## Geltungsbeginn

§ 19 gilt seit 1. Jänner 2017 in dieser Fassung, § 45 seit 1. September 2023 (davor mit Regeln für Kindertagesstätten,
`LKT40011716`), § 46 seit 1. September 2024 (davor Praktikum „80 Stunden“ statt „80 Unterrichtseinheiten“,
`LKT40013123`), die §§ 50 und 51 seit 1. September 2024, die §§ 51a bis 51d seit 1. September 2026. Die Funktionen mit
`stichtag` antworten vor ihrem Beginn mit `none`.

## Rechtsprechung

Abgefragt am 26.12.2026 (Justiz, VwGH, VfGH, LVwG): ‚K-KBBG §19‘ und ‚K-KBBG §45‘ sowie das Suchwort ‚K-KBBG‘ in den Entscheidungstexten, je 0 Treffer.

## Lesart

* **Vier Monate zurück.** „mindestens vier Monate vor Aufnahme der Tätigkeit“ rechnet das Modell mit
  `Grundlagen.Sammlungsrecht.monatsfristRueckwaerts`: Wo Verschiebung und Monatsende die Antwort ändern, ist sie `offen`.
* **Meldung einen Tag vorher.** „einen Tag vor der Übernahme“ wird als spätestens am Vortag gelesen; ob der Vortag an einem
  freien Tag vorgezogen wird, ist nicht geprüft.
* **Zwei Jahre ohne Ausübung** nach Kalender (Jahrestag); mit einem der Gründe höchstens drei Jahre.
* **„ist zu erteilen, wenn“** (§ 51a Abs 2): Fehlt eine Voraussetzung, ist zu versagen (§ 51a Abs 1 spricht von Aufnahme oder
  Versagung); das Modell liest die Aufzählung als abschließende Bedingung.

## Befunde

* **Für eine Sperre wegen Betriebs ohne Bewilligung nennt § 19 Abs 2 keinen Aufhebungsgrund** (`aufhebung_ohne_bewilligung`).
  Die lit a bis e des Abs 2 entsprechen den lit b bis f des Abs 1. Für Tagesmütter gilt § 19 über § 49 sinngemäß.
* **Entscheidungsfrist.** Über Anträge nach §§ 45 und 51a ist „innerhalb von drei Monaten“ zu entscheiden;
  eine Folge des Versäumens nennen die Bestimmungen nicht, `entscheidungBis` gibt nur den Tag.

## Nicht modelliert

* § 36 Abs 2 lit e (Kindergärten und -tagesstätten): Elternbeiträge sind dort bis zum Beginn der Schulpflicht beschränkt;
  `beitragZulaessig` bildet nur die §§ 50, 51 und 51d ab.
* Die Verordnungen nach §§ 46 Abs 2, 48, 50 Abs 3, 51 Abs 3, 51b und 51d Abs 3 (Räume, Kinderzahl bei Tagesmüttern,
  Förderhöhen, Mindestentlohnung).
* § 46 Abs 3 (Anerkennung), § 49 außer dem Verweis auf § 19, § 51c außer demselben Verweis.
* § 45 Abs 1 Satz 3 und die Beilagen; das Verfahren nach dem AVG.
* § 50 Abs 2 lit a, b und d, § 51d Abs 2 lit a, b und d, § 51a Abs 1 Satz 2 (Frist der Trägerin; wie § 45, nicht gerechnet),
  § 57 lit h (Strafen).
* § 51a Abs 2 lit b: welches Personal im Einzelnen genügt (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 45, 46, 50 bis 51d K-KBBG (Kärnten): Sperre, Bewilligung für Tagesmütter und Kleingruppen, Eignung, Förderbedingungen | `aufhebung_ohne_bewilligung`, `entzug_grenzen`, `kleingruppe_grenzen_kkbbg`

namespace AustrianLawLean.KKBBG.Tagesbetreuung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Sammlungsrecht (Erteilungsausgang monatsfristRueckwaerts)

/-! ## Sperre (§ 19) -/

/-- Die Gründe des § 19 Abs 1. -/
inductive Sperrgrund where
  | ohneBewilligung
  | voraussetzungenTraegerin
  | auftraegeNichtErfuellt
  | gefaehrlicheMaengel
  | aufsichtBehindert
  | wohlGefaehrdet
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Die Sperre ist mit Bescheid anzuordnen, wenn einer der Gründe vorliegt. -/
def sperreAnzuordnen (gruende : List Sperrgrund) : Bool := !gruende.isEmpty

/-- Stand der Behebung beim Antrag auf Aufhebung. -/
structure Behebung where
  /-- Die Voraussetzungen nach § 4 liegen wieder vor. -/
  traegerin : Bool
  /-- Die Aufträge nach § 18 Abs 4 sind erfüllt. -/
  auftraege : Bool
  /-- Die Mängel sind beseitigt. -/
  maengel : Bool
  /-- Es ist anzunehmen, dass die Aufsicht nicht mehr behindert wird. -/
  aufsicht : Wertung
  /-- Bewilligungsvoraussetzungen oder Personal sind wieder erfüllt, oder ein Mängelbehebungsauftrag ist erteilt und die
  Gefährdung nicht mehr unmittelbar. -/
  wohl : Bool

/-- § 19 Abs 2: Ist die Sperre wegen dieses Grundes aufzuheben (auf Antrag)? Für den Betrieb ohne Bewilligung nennt Abs 2
nichts: `none`. -/
def aufzuheben (g : Sperrgrund) (b : Behebung) : Option Wertung :=
  match g with
  | .ohneBewilligung => none
  | .voraussetzungenTraegerin => some (if b.traegerin then .ja else .nein)
  | .auftraegeNichtErfuellt => some (if b.auftraege then .ja else .nein)
  | .gefaehrlicheMaengel => some (if b.maengel then .ja else .nein)
  | .aufsichtBehindert => some b.aufsicht
  | .wohlGefaehrdet => some (if b.wohl then .ja else .nein)

/-- § 19 Abs 2: Der Grund des Abs 1 lit a ist der einzige ohne Aufhebungsregel. -/
theorem aufhebung_ohne_bewilligung (g : Sperrgrund) (b : Behebung) : aufzuheben g b = none ↔ g = .ohneBewilligung := by
  cases g <;> simp [aufzuheben]

/-- Beispiele: erfüllte Aufträge heben die Sperre auf, ohne Bewilligung bleibt es ungeregelt, eine offene Prognose zur
Aufsicht bleibt offen. -/
theorem aufhebung_beispiele_kkbbg :
    aufzuheben .auftraegeNichtErfuellt ⟨false, true, false, .nein, false⟩ = some .ja ∧
      aufzuheben .ohneBewilligung ⟨true, true, true, .ja, true⟩ = none ∧
      aufzuheben .aufsichtBehindert ⟨true, true, true, .offen, true⟩ = some .offen ∧
      sperreAnzuordnen [] = false ∧ sperreAnzuordnen [.gefaehrlicheMaengel] = true := by
  decide

/-! ## Bewilligung für Tagesmütter und Tagesväter (§ 45) -/

/-- § 45 Abs 1 Satz 2: Ist der Antrag mindestens vier Monate vor der Aufnahme der Tätigkeit gestellt? -/
def antragRechtzeitig (aufnahme antrag : Datum) : Wertung :=
  if aufnahme.jahr < 2001 || antrag.jahr < 2000 then .offen
  else (monatsfristRueckwaerts aufnahme 4).rechtzeitig antrag.toTag

/-- § 45 Abs 2 und § 51a Abs 1 Satz 3: rechnerisches Ende der drei Monate ab Einlangen. -/
def entscheidungBis (einlangen : Datum) : Datum := einlangen.plusMonate 3

/-- § 45 Abs 3 lit a bis f: die Versagungsgründe als Wertungen. -/
structure Versagungsgruende where
  /-- lit a: Voraussetzungen nach § 48 oder der Verordnung nicht erfüllt. -/
  voraussetzungenFehlen : Wertung
  /-- lit b: besondere Umstände gefährden das Wohl der Kinder. -/
  wohlGefaehrdet : Wertung
  /-- lit c: ansteckende, schwere chronische oder psychische Krankheit oder Sucht (Antragstellerin, im eigenen Haushalt auch
  Mitbewohner). -/
  krankheit : Wertung
  /-- lit d: Betreuungsdefizite bei eigenen oder mitwohnenden Kindern. -/
  betreuungsdefizite : Wertung
  /-- lit e: fehlende fachliche und persönliche Eignung nach § 46. -/
  eignungFehlt : Wertung
  /-- lit f: Kinderzahl übersteigt die persönlichen oder räumlichen Möglichkeiten. -/
  zuVieleKinder : Wertung

/-- § 45 Abs 3: Die Bewilligung ist zu versagen, sobald ein Grund vorliegt. -/
def zuVersagen (v : Versagungsgruende) : Wertung :=
  (((v.voraussetzungenFehlen.oder v.wohlGefaehrdet).oder v.krankheit).oder v.betreuungsdefizite).oder
    v.eignungFehlt |>.oder v.zuVieleKinder

theorem versagung_beispiele :
    zuVersagen ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
      zuVersagen ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩ = .ja ∧
      zuVersagen ⟨.offen, .nein, .nein, .nein, .nein, .nein⟩ = .offen ∧
      zuVersagen ⟨.offen, .nein, .ja, .nein, .nein, .nein⟩ = .ja := by
  decide

/-- § 45 Abs 4: Die Übernahme eines Kindes ist spätestens am Vortag zu melden. -/
def meldungRechtzeitig (meldung uebernahme : Datum) : Bool := Datum.lt meldung uebernahme

/-- § 45 Abs 5 lit a: Die Sperre ist mehr als sechs Monate nicht aufgehoben, gesehen am `tag`; `aufgehoben` ist der Tag der
Aufhebung, falls es eine gab. -/
def entzugWegenSperre (sperre tag : Datum) (aufgehoben : Option Datum) : Bool :=
  Datum.lt (sperre.plusMonate 6) tag && aufgehoben.all (fun a => Datum.lt (sperre.plusMonate 6) a)

/-- § 45 Abs 5 lit b: Die Tätigkeit ruht seit `seit` ununterbrochen, gesehen am `tag`. Bis zwei Jahre kein Entzug; mit
Krankheit, Kinderbetreuungsgeld, Pflegekarenz, Familienhospizkarenz oder einem anderen berücksichtigungswürdigen Grund
(`grund`) bis drei Jahre kein Entzug. Für den Zeitraum der Unterbrechung zählt nach Art. II Abs. 3 LGBl. Nr. 72/2014 nur die
Zeit ab 1. Jänner 2015; ein früherer Beginn `seit` wird auf diesen Tag gesetzt. -/
def entzugWegenUntaetigkeit (seit tag : Datum) (grund : Wertung) : Wertung :=
  let ab : Datum := if Datum.lt seit ⟨2015, 1, 1⟩ then ⟨2015, 1, 1⟩ else seit
  if !Datum.lt (ab.plusJahre 2) tag then .nein
  else if !Datum.lt (ab.plusJahre 3) tag then grund.nicht
  else .ja

/-- Grenzen des Abs 5: sechs Monate und der Tag danach; zwei und drei Jahre und der Tag danach. -/
theorem entzug_grenzen :
    entzugWegenSperre ⟨2027, 1, 10⟩ ⟨2027, 7, 10⟩ none = false ∧
      entzugWegenSperre ⟨2027, 1, 10⟩ ⟨2027, 7, 11⟩ none = true ∧
      entzugWegenSperre ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 3, 1⟩) = false ∧
      entzugWegenUntaetigkeit ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ .nein = .nein ∧
      entzugWegenUntaetigkeit ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ .nein = .ja ∧
      entzugWegenUntaetigkeit ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ .ja = .nein ∧
      entzugWegenUntaetigkeit ⟨2025, 3, 1⟩ ⟨2028, 3, 2⟩ .ja = .ja ∧
      entzugWegenUntaetigkeit ⟨2025, 3, 1⟩ ⟨2027, 9, 1⟩ .offen = .offen ∧
      entzugWegenUntaetigkeit ⟨2010, 1, 1⟩ ⟨2016, 6, 1⟩ .nein = .nein ∧
      meldungRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 10⟩ = true ∧ meldungRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = false := by
  decide

/-- Beispiel zur Antragsfrist: Aufnahme am 15. Juni 2027, vier Monate davor ist der 15. Februar (ein Montag). -/
theorem antrag_beispiele_kkbbg :
    antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 2, 15⟩ = .ja ∧ antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 2, 16⟩ = .nein ∧
      entscheidungBis ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩ := by
  decide

/-! ## Eignung (§ 46) -/

/-- Erster Tag der Fassung `LKT40019746` des § 46. -/
def beginnEignung : Datum := ⟨2024, 9, 1⟩

/-- § 46 Abs 1: facheinschlägige Ausbildung von zumindest 320 Unterrichtseinheiten mit einem Praktikum von zumindest 80;
`ersatz` ist die Wertung, ob eine Verordnung nach Abs 2 die Ausbildung zur Kleinkinderzieherin an ihre Stelle setzt. `none`
vor dem 1. September 2024.

`altausbildung`: die Ausbildung zur Tagesmutter war beim Inkrafttreten des LGBl. Nr. 63/2019 schon abgeschlossen
(Art. II Abs. 6 in Anlage 1 zum K-KBBG, `LKT40021380`); `praxisMonate` sind die Monate praktischer Tätigkeit zu diesem Zeitpunkt. Bei drei Monaten entfällt der
Nachweis des Praktikums, sonst ist er binnen zehn Jahren zu erbringen. Die Frist endet 2029 an einem nicht gerechneten Tag:
ohne Praktikum gibt das Modell bis Ende 2028 `ja` (die Frist läuft noch), 2029 `offen`, ab 2030 den `ersatz`. Ob eine alte
Ausbildung mit weniger als 320 Einheiten genügt, ist `offen`. Die ältere Übergangsregel des § 59 Abs 9 für Tagesmütter von
2011 ist nicht modelliert. -/
def ausbildungErfuellt (stichtag : Datum) (einheiten praktikum praxisMonate : Nat) (altausbildung : Bool)
    (ersatz : Wertung) : Option Wertung :=
  if Datum.lt stichtag beginnEignung then none
  else some
    (if !altausbildung then (if 320 ≤ einheiten ∧ 80 ≤ praktikum then .ja else ersatz)
     else if einheiten < 320 then (if ersatz = .ja then .ja else .offen)
     else if 80 ≤ praktikum ∨ 3 ≤ praxisMonate ∨ stichtag.jahr < 2029 then .ja
     else if stichtag.jahr = 2029 then .offen
     else ersatz)

/-- § 46 Abs 4: Zwingt der Absatz dazu, die persönliche Eignung zu verneinen? Vorausgesetzt ist eine rechtskräftige, nicht
getilgte Verurteilung. Eine Verurteilung nach den §§ 201 bis 220a StGB gilt „jedenfalls“ als eine, die eine Gefährdung
vermuten lässt; bei anderen ist das eine Wertung. `nein` heißt nur, dass Abs 4 nicht zwingt. -/
def eignungZuVerneinen (rechtskraeftig getilgt sexualdelikt : Bool) (vermutetGefaehrdung : Wertung) : Wertung :=
  if !rechtskraeftig || getilgt then .nein
  else if sexualdelikt then .ja else vermutetGefaehrdung

theorem eignung_beispiele :
    ausbildungErfuellt ⟨2027, 1, 1⟩ 320 80 0 false .nein = some .ja ∧
      ausbildungErfuellt ⟨2027, 1, 1⟩ 319 80 0 false .nein = some .nein ∧
      ausbildungErfuellt ⟨2027, 1, 1⟩ 320 79 6 false .nein = some .nein ∧
      ausbildungErfuellt ⟨2024, 8, 31⟩ 320 80 0 false .nein = none ∧
      ausbildungErfuellt ⟨2027, 1, 1⟩ 320 0 0 true .nein = some .ja ∧
      ausbildungErfuellt ⟨2031, 1, 1⟩ 320 0 3 true .nein = some .ja ∧
      ausbildungErfuellt ⟨2031, 1, 1⟩ 320 0 2 true .nein = some .nein ∧
      ausbildungErfuellt ⟨2027, 1, 1⟩ 300 0 0 true .nein = some .offen ∧
      ausbildungErfuellt ⟨2027, 1, 1⟩ 300 0 0 true .ja = some .ja ∧
      eignungZuVerneinen true false true .nein = .ja ∧ eignungZuVerneinen true true true .ja = .nein ∧
      eignungZuVerneinen false false true .ja = .nein ∧ eignungZuVerneinen true false false .offen = .offen := by
  decide

/-! ## Förderbedingungen (§§ 50, 51, 51d) -/

/-- §§ 50 Abs 2 lit c, 51 Abs 2 lit c und 51d Abs 2 lit c: Elternbeiträge sind nur für
Zusatzleistungen zulässig und dürfen deren tatsächlich entstandene Kosten nicht überschreiten. `false` heißt unzulässig;
`true` heißt nur, dass diese Obergrenze eingehalten ist (welche Zusatzleistungen und welche Höchstbeträge gelten, bestimmt die
Verordnung). -/
def beitragZulaessig (fuerZusatzleistung : Bool) (beitragCent kostenCent : Nat) : Bool :=
  decide (beitragCent = 0) || (fuerZusatzleistung && decide (beitragCent ≤ kostenCent))

theorem beitrag_grenzen :
    beitragZulaessig true 500 500 = true ∧ beitragZulaessig true 501 500 = false ∧
      beitragZulaessig false 1 500 = false ∧ beitragZulaessig false 0 0 = true := by
  decide

/-- § 51 Abs 2 lit a bis f: Bedingungen für die Förderung von Anstellungsträgerinnen (die Mindestzahl und die angemessene
Entlohnung richten sich nach der Verordnung). -/
structure Anstellungstraegerin where
  alleMitBewilligung : Bool
  betreuungGesetzmaessig : Bool
  beitraegeZulaessig : Bool
  mindestzahlUndEntlohnung : Wertung
  /-- § 51 Abs 4: die weiteren Voraussetzungen der Verordnung. -/
  verordnungErfuellt : Wertung
  keineEigeneFoerderungDerAngestellten : Bool
  verwendungsnachweisZugesagt : Bool

/-- § 51 Abs 2: alle Bedingungen zugleich; `nein`, sobald eine feststehende fehlt. -/
def anstellungFoerderbar (a : Anstellungstraegerin) : Wertung :=
  if a.alleMitBewilligung && a.betreuungGesetzmaessig && a.beitraegeZulaessig && a.keineEigeneFoerderungDerAngestellten &&
      a.verwendungsnachweisZugesagt then a.mindestzahlUndEntlohnung.und a.verordnungErfuellt
  else .nein

theorem anstellung_beispiele :
    anstellungFoerderbar ⟨true, true, true, .ja, .ja, true, true⟩ = .ja ∧
      anstellungFoerderbar ⟨true, true, true, .offen, .ja, true, true⟩ = .offen ∧
      anstellungFoerderbar ⟨true, true, true, .offen, .ja, false, true⟩ = .nein ∧
      anstellungFoerderbar ⟨true, true, true, .ja, .offen, true, true⟩ = .offen := by
  decide

/-! ## Kleingruppen (§ 51a) -/

/-- Erster Tag der §§ 51a bis 51d. -/
def beginnKleingruppe : Datum := ⟨2026, 9, 1⟩

/-- § 51a Abs 2: die Angaben zum Antrag. -/
structure Kleingruppe where
  /-- lit a: die Trägerin erfüllt die Voraussetzungen nach § 4. -/
  traegerin : Wertung
  /-- lit b: pädagogisches Personal oder Tagesmütter oder Tagesväter nach § 46. -/
  personal : Wertung
  /-- lit c: Höchstzahl der zeitgleich anwesenden Kinder je Gruppe. -/
  kinderJeGruppe : Nat
  /-- lit c: vorgesehene Gruppen am Standort. -/
  gruppenAmStandort : Nat
  /-- lit d: die Voraussetzungen nach § 51b und der Verordnung. -/
  grundsaetze : Wertung

/-- § 51a Abs 2 lit c: höchstens sechs Kinder je Gruppe und höchstens zwei Gruppen am Standort. -/
def zahlenEingehalten (kinderJeGruppe gruppen : Nat) : Bool := decide (kinderJeGruppe ≤ 6 ∧ gruppen ≤ 2)

/-- § 51a Abs 2: Ist die Bewilligung zu erteilen? `none` vor dem 1. September 2026. -/
def kleingruppeBewilligung (stichtag : Datum) (k : Kleingruppe) : Option Erteilungsausgang :=
  if Datum.lt stichtag beginnKleingruppe then none
  else
    let zahlen : Wertung := if zahlenEingehalten k.kinderJeGruppe k.gruppenAmStandort then .ja else .nein
    some (Erteilungsausgang.aus .zuErteilen (((k.traegerin.und k.personal).und zahlen).und k.grundsaetze))

theorem kleingruppe_grenzen_kkbbg :
    zahlenEingehalten 6 2 = true ∧ zahlenEingehalten 7 2 = false ∧ zahlenEingehalten 6 3 = false ∧
      kleingruppeBewilligung ⟨2026, 8, 31⟩ ⟨.ja, .ja, 6, 2, .ja⟩ = none ∧
      kleingruppeBewilligung ⟨2026, 9, 1⟩ ⟨.ja, .ja, 6, 2, .ja⟩ = some .zuErteilen ∧
      kleingruppeBewilligung ⟨2027, 1, 1⟩ ⟨.ja, .ja, 7, 2, .offen⟩ = some .zuVersagen ∧
      kleingruppeBewilligung ⟨2027, 1, 1⟩ ⟨.ja, .offen, 6, 2, .ja⟩ = some .offen := by
  decide

end AustrianLawLean.KKBBG.Tagesbetreuung
