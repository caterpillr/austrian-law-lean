import AustrianLawLean.SbgHeizV.Ueberpruefungen

/-!
# Salzburger Heizungsanlagen-Verordnung 2010: Meldungen, Ausstattung, Brennstoffe, Altanlagen (§§ 12, 14, 15, 20b, 21, 23, 38, 39)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000675). § 12 (`LSB40025834`) und § 23 (`LSB40025835`) gelten seit 1. April 2022, § 14
(`LSB40011519`) seit 1. Juli 2010, § 15 (`LSB40022770`) seit 15. August 2019, § 20b (`LSB40022979`) seit 10. Oktober 2019, § 21 (`LSB40025022`) seit
1. Juli 2021, § 38 (`LSB40024005`) seit 1. Juni 2020, § 39 (`LSB40025837`) seit 25. März 2022.

Zitate (wörtlich, gekürzt mit […]):
* **§ 12 Abs 2** (`LSB40025834`): „sind jede erstmalige Errichtung und jeder Austausch einer Feuerungsanlage, eines Blockheizkraftwerkes oder von wesentlichen Teilen davon vom Verfügungsberechtigten oder von der Verfügungsberechtigten innerhalb von vier Wochen nach der Errichtung oder dem Austausch der Überwachungsstelle schriftlich zu melden; ebenso die Stilllegung einer solchen Anlage.“
* **§ 12 Abs 3** (`LSB40025834`): „Die Überwachungsstelle hat die gemäß Abs 2 bekanntgegebenen Daten innerhalb längstens zwei Wochen ab Einlangen der Meldung in der Heizungsanlagendatenbank zu erfassen.“
* **§ 14 Abs 1** (`LSB40011519`): „Heizungsanlagen in Wohngebäuden mit über 1.000 m² Geschoßfläche sind mit einem Wärmemengenzähler auszustatten.“
* **§ 15 Abs 1** (`LSB40022770`): „eine verschließbare Messöffnung mit einem Durchmesser von mindestens 12 mm an einer leicht und gefahrenfrei zugänglichen Stelle einzubauen.“
* **§ 20b Abs 2** (`LSB40022979`): „Abs 1 kommt nur zur Anwendung, wenn die Feuerungsanlage oder die Blockheizkraftwerke gleichzeitig betrieben werden.“
* **§ 21 Abs 2** (`LSB40025022`): „Papier, Kartonagen und handelsübliche Anzündhilfen sind nur zum Anfeuern im dafür notwendigen Ausmaß zulässig.“
* **§ 38 Abs 4** (`LSB40024005`): „Auf Blockheizkraftwerke unter 1 MW Brennstoffwärmeleistung, die vor dem im Abs. 1 bestimmten Zeitpunkt errichtet worden sind, sind die Emissionsgrenzwerte des 4. Abschnitts nicht anzuwenden.“
* **§ 39 Abs 2** (`LSB40025837`): „Auf Anlagen, die bis zum 20. Dezember 2018 in Betrieb genommen worden sind, ist § 20b nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen zu § 12 und § 21 antworten vor dem Beginn der hier modellierten Fassung mit `offen`; die übrigen geben nur die heutige Fassung wieder. Ältere Fassungen sind nicht gelesen. § 38 und § 39 Abs 4 sind selbst Übergangsbestimmungen.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: `ris.py judikatur "Heizungsanlagen-Verordnung" --gericht Lvwg` (0 Treffer). Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Schwere Heizöle sind nur in großen Anlagen zulässig.** Heizöl leicht ist nur über 400 kW Nennwärmeleistung zulässig, mittel nur über 5 MW, schwer nur über 10 MW Brennstoffwärmeleistung (`heizoel_leicht_grenze`, `heizoel_mittel_leistungsart`).
  Bei Heizöl mittel nennt die Tabelle nur „> 5 MW“ ohne die Leistungsart; liegen Nennwärme- und Brennstoffwärmeleistung auf verschiedenen Seiten, ist die Antwort offen.
* **Alte Blockheizkraftwerke unter 1 MW haben keine Grenzwerte des 4. Abschnitts.** Vor dem 1. Juli 2010 errichtet, sind sie ausgenommen (`bhkw_alt_ausgenommen`).
* **Große Blockheizkraftwerke wechseln zu festen Tagen auf § 20a.** Für nach dem 1. Juli 2010 errichtete und vor dem 20. Dezember 2018 in Betrieb genommene gelten ab 5 MW seit 1. Jänner 2025 die neuen Werte, von 1 bis unter 5 MW erst ab 1. Jänner 2030 (`bhkw_wechsel_grenzen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 21 Abs 1: Heizöl mittel „> 5 MW“ (Nennwärme oder Brennstoffwärme).
* § 12 Abs 5 nimmt Einzelraumheizgeräte nur von der Erfassung in der Datenbank aus; die Meldepflicht des Abs 2 spricht von Feuerungsanlagen (ein Ofen mit Abgasanlage ist eine solche, § 2 Z 9). Das Modell lässt die Meldepflicht bestehen.
* § 39 Abs 4: Blockheizkraftwerke, die nach dem 1. Juli 2010 errichtet und vor dem 20. Dezember 2018 in Betrieb genommen wurden; ob der 1. Juli 2010 selbst dazugehört, bleibt offen (Abs 4 nennt „nach“, § 38 Abs 4 „vor“ diesem Tag).

## Nicht modelliert

* Der Anwendungsbereich (§ 1 Abs 2: nur Anlagen zur Raumheizung oder Warmwasserbereitung) wird vorausgesetzt.
* § 12 Abs 5 (Einzelraumheizgeräte werden nicht in der Datenbank erfasst; die Meldepflicht bleibt).
* § 12 Abs 1 (Verweis auf Bau- und Gassicherheitsrecht), Abs 2 Z 1 bis 5 und Abs 2a Z 1 bis 4 (Inhalt der Meldung).
* § 13 (Anforderungen beim Errichten: Pufferspeicher, Dimensionierung, Brennwerttechnik), § 14 Abs 2 und 3 (Förderdruck, Betriebsbereitschaftsverluste), § 16 (Betrieb), § 22 (Lagerung); die Grenzwerte der §§ 18 bis 20a stehen in `SbgHeizV.Grenzwerte`.
* § 15 Abs 3 bis 5 und die Abweichungen wegen unverhältnismäßig großen Aufwands.
* § 21 Abs 1: Die Herkunftsbeschreibungen von Flüssiggas, Biogas und Kohle werden nicht geprüft; die Art ist Eingabe.
* § 23 Abs 1 (Sammelpflicht), Abs 6 (An- und Abfahrzeiten), das Zugänglichmachen der Unterlagen für die Prüforgane.
* § 38 Abs 1 und 2 (Außerkrafttreten, Kleinfeuerungen); § 39 Abs 1, 3, 5 und 6.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 14, 15, 20b, 21, 23, 38, 39 Salzburger HeizV 2010 | `bhkw_wechsel_grenzen`, `heizoel_leicht_grenze`, `sbgheizv_meldefrist`

namespace AustrianLawLean.SbgHeizV.Errichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgHeizV.Ueberpruefungen (fristgerecht vierWochenNach Pflicht)

/-! ## Meldungen und Unterlagen (§§ 12, 23) -/

/-- Beginn der Fassung von § 12 und § 23. -/
def ab12 : Datum := ⟨2022, 4, 1⟩

/-- § 12 Abs 2: Errichtung, Austausch (auch wesentlicher Teile) oder Stilllegung einer Feuerungsanlage oder eines Blockheizkraftwerks ist binnen vier Wochen schriftlich der Überwachungsstelle zu melden.
`meldung`: Tag des schriftlichen Eingangs.

@key 20000675/p12/abs2 -/
def meldungRechtzeitig (ereignis meldung : Datum) : Wertung :=
  if Datum.lt ereignis ab12 then .offen else fristgerecht (vierWochenNach ereignis) meldung

/-- Austausch am 6. September 2027: die vier Wochen enden am 4. Oktober, der 5. Oktober ist zu spät. -/
theorem sbgheizv_meldefrist :
    meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 4⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 9, 6⟩ ⟨2027, 10, 5⟩ = .nein ∧
    meldungRechtzeitig ⟨2022, 3, 31⟩ ⟨2022, 4, 1⟩ = .offen := by
  decide +kernel

/-- § 12 Abs 3 erster Satz: die Überwachungsstelle erfasst die Daten binnen längstens zwei Wochen ab Einlangen.

@key 20000675/p12/abs3/satz1 -/
def erfassungRechtzeitig (eingang erfasst : Datum) : Wertung :=
  if Datum.lt eingang ab12 then .offen else fristgerecht (eingang.plusTage 14) erfasst

/-- Eingang am 4. Oktober 2027: bis 18. Oktober zu erfassen. -/
theorem erfassungsfrist :
    erfassungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 18⟩ = .ja ∧ erfassungRechtzeitig ⟨2027, 10, 4⟩ ⟨2027, 10, 19⟩ = .nein := by
  decide +kernel

/-- Wer die Anlagennummer nach § 12 Abs 3 zweiter Satz bekommt. -/
inductive NummernEmpfaenger where
  | verfuegungsberechtigte
  | pruefOrgan
  deriving DecidableEq, Repr

/-- § 12 Abs 3 zweiter Satz, Z 1 und 2: Die Überwachungsstelle teilt die Anlagennummer umgehend den Verfügungsberechtigten mit, den Prüforganen nur, wenn die Verfügungsberechtigten das verlangen (`verlangt`). Eine Zahl für „umgehend“ nennt der Text nicht.

@key 20000675/p12/abs3/satz2
@key 20000675/p12/abs3/z1
@key 20000675/p12/abs3/z2 -/
def anlagennummerMitzuteilen (an : NummernEmpfaenger) (verlangt : Bool) : Bool :=
  match an with
  | .verfuegungsberechtigte => true
  | .pruefOrgan => verlangt

theorem anlagennummer_faelle :
    anlagennummerMitzuteilen .verfuegungsberechtigte false = true ∧ anlagennummerMitzuteilen .pruefOrgan false = false ∧
    anlagennummerMitzuteilen .pruefOrgan true = true := by
  decide

/-- § 12 Abs 4 Satz 2: Das Anlagendatenblatt ist für die Dauer des Bestandes der Anlage bei ihr aufzubewahren. `bestandEndet`: letzter Tag des Bestandes (`none`: die Anlage besteht).

@key 20000675/p12/abs4/satz2 -/
def datenblattNochAufzubewahren (bestandEndet : Option Datum) (heute : Datum) : Bool :=
  bestandEndet.all fun ende => Datum.le heute ende

theorem datenblatt_bestand :
    datenblattNochAufzubewahren none ⟨2060, 1, 1⟩ = true ∧ datenblattNochAufzubewahren (some ⟨2040, 3, 1⟩) ⟨2040, 3, 1⟩ = true ∧
    datenblattNochAufzubewahren (some ⟨2040, 3, 1⟩) ⟨2040, 3, 2⟩ = false := by
  decide

/-- § 23 Abs 2: Prüfberichte sind für jede Anlage, die zu überprüfen oder zu inspizieren ist, im Aufstellungsraum sicher zu verwahren. Eine Dauer nennt der Text nicht. `pflicht`: Ergebnis nach § 24 Abs 1. Von der Überprüfung ausgenommene Anlagen können noch zu inspizieren sein, deshalb dort offen.

@key 20000675/p23/abs2 -/
def pruefberichtZuVerwahren (pflicht : Pflicht) : Wertung :=
  match pflicht with
  | .wiederkehrend | .nutzungskontrolleZweiJahre => .ja
  | .ausgenommen | .offen => .offen

theorem pruefbericht_verwahren_faelle :
    pruefberichtZuVerwahren .wiederkehrend = .ja ∧ pruefberichtZuVerwahren .nutzungskontrolleZweiJahre = .ja ∧
    pruefberichtZuVerwahren .ausgenommen = .offen ∧ pruefberichtZuVerwahren .offen = .offen := by
  decide

/-- § 23 Abs 3: Belege über die Brenn- und Kraftstoffe (Rechnungen, Lieferscheine) sind zumindest bis zur nächsten wiederkehrenden Überprüfung aufzubewahren. `true`: Diese Bestimmung verlangt das Aufheben noch.

@key 20000675/p23/abs3 -/
def belegeNochAufzubewahren (naechsteUeberpruefung heute : Datum) : Bool :=
  Datum.le heute naechsteUeberpruefung

theorem belege_grenze :
    belegeNochAufzubewahren ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧ belegeNochAufzubewahren ⟨2027, 5, 10⟩ ⟨2027, 5, 11⟩ = false := by
  decide

/-- § 12 Abs 2a: zusätzliche Daten (Inbetriebnahme, NACE-Code, Betriebsstunden, geplante Änderungen) sind ab 1 MW Brennstoffwärmeleistung zu melden (neu und bestehend).

@key 20000675/p12/abs2a -/
def zusatzmeldung (bwlW : Nat) : Bool := decide (1000000 ≤ bwlW)

theorem zusatzmeldung_grenze : zusatzmeldung 999999 = false ∧ zusatzmeldung 1000000 = true := by decide

/-- § 12 Abs 3 Schlussteil: die Daten nach Abs 2a gehen bis spätestens acht Wochen nach der Meldung an die Landesregierung.

@key 20000675/p12/abs3/s1 -/
def uebermittlungRechtzeitig (meldung uebermittlung : Datum) : Wertung :=
  if Datum.lt meldung ab12 then .offen else fristgerecht (meldung.plusTage 56) uebermittlung

theorem uebermittlungsfrist :
    uebermittlungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ uebermittlungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- § 12 Abs 4 Satz 1: Das Anlagendatenblatt stellt das Prüforgan der erstmaligen Überprüfung längstens binnen zwei Wochen zur Verfügung. Ab wann die zwei Wochen laufen, sagt der Text nicht; die Zählung ab der erstmaligen Überprüfung ist eine Lesart.

@key 20000675/p12/abs4 -/
def datenblattRechtzeitig (erstpruefung uebergabe : Datum) : Wertung :=
  if Datum.lt erstpruefung ab12 then .offen else fristgerecht (erstpruefung.plusTage 14) uebergabe

/-- Zwei Wochen nach dem 3. Mai 2027 ist Pfingstmontag (17. Mai): der 18. Mai bleibt offen. -/
theorem datenblattfrist :
    datenblattRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = .ja ∧ datenblattRechtzeitig ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = .nein ∧
    datenblattRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 18⟩ = .offen := by
  decide +kernel

/-- § 23 Abs 4: Aufbewahrungspflicht für Unterlagen ab 1 MW Brennstoffwärmeleistung. Ergebnis: Mindestdauer in Jahren (`none`: keine Frist aus Abs 4). Genehmigungsbescheide sind ab 1 MW auf Dauer aufzubewahren.

@key 20000675/p23/abs4 -/
def aufbewahrungJahre (bwlW : Nat) : Option Nat := if 1000000 ≤ bwlW then some 6 else none

theorem sbgheizv_aufbewahrung_grenze : aufbewahrungJahre 999999 = none ∧ aufbewahrungJahre 1000000 = some 6 := by decide

/-! ## Ausstattung (§§ 14, 15) -/

/-- § 14 Abs 1 Satz 1 und 2: Heizungsanlagen brauchen eine Messeinrichtung für den jährlichen Brennstoffverbrauch, außer er ist durch andere Nachweise einfach ermittelbar.

@key 20000675/p14/t1/satz1
@key 20000675/p14/t1/satz2 -/
def messeinrichtungNoetig (verbrauchAndersEinfachErmittelbar : Wertung) : Wertung := verbrauchAndersEinfachErmittelbar.nicht

theorem messeinrichtung_faelle :
    messeinrichtungNoetig .ja = .nein ∧ messeinrichtungNoetig .nein = .ja ∧ messeinrichtungNoetig .offen = .offen := by
  decide

/-- § 14 Abs 1 Satz 3: Wärmemengenzähler in Wohngebäuden mit über 1 000 m² Geschoßfläche (`flaecheQm` in Quadratmetern).

@key 20000675/p14/t1/satz3 -/
def waermemengenzaehlerPflicht (wohngebaeude : Bool) (flaecheQm : Nat) : Bool :=
  wohngebaeude && decide (1000 < flaecheQm)

theorem zaehler_grenze :
    waermemengenzaehlerPflicht true 1000 = false ∧ waermemengenzaehlerPflicht true 1001 = true ∧
    waermemengenzaehlerPflicht false 5000 = false := by
  decide

/-- § 15 Abs 1: Abmessungen einer Messöffnung für die einfache Überprüfung ohne Herstelleröffnung (Maße in Millimetern; `rohr` ist der Rohrdurchmesser; `abstandUmlenkung`: Abstand zu einer Abgasumlenkung davor, `none` ohne Umlenkung).
Nur die Maße werden geprüft, nicht der gerade Teil des Verbindungsstücks, die Verschließbarkeit und die Zugänglichkeit. Abweichungen bei unverhältnismäßig großem Aufwand (§ 15 Abs 5) sind hier nicht berücksichtigt.

@key 20000675/p15/abs1 -/
def messoeffnungEinfachPasst (rohr oeffnung abstandFeuerstaette : Nat) (abstandUmlenkung : Option Nat) (auslauf : Nat) : Bool :=
  decide (12 ≤ oeffnung) && decide (2 * rohr ≤ abstandFeuerstaette) && (abstandUmlenkung.all fun a => decide (2 * rohr ≤ a)) &&
    decide (rohr ≤ auslauf)

theorem messoeffnung_grenzen :
    messoeffnungEinfachPasst 150 12 300 none 150 = true ∧ messoeffnungEinfachPasst 150 11 300 none 150 = false ∧
    messoeffnungEinfachPasst 150 12 299 none 150 = false ∧ messoeffnungEinfachPasst 150 12 300 (some 300) 150 = true ∧
    messoeffnungEinfachPasst 150 12 300 (some 299) 150 = false ∧ messoeffnungEinfachPasst 150 12 300 none 149 = false := by
  decide

/-- § 15 Abs 2: Abstände der Messöffnung für die umfassende Überprüfung: mindestens das Fünffache des Innendurchmessers vor und das Zweifache nach den Öffnungen ohne störende Einbauten.

@key 20000675/p15/abs2 -/
def messstreckeUmfassendPasst (innen vor nach : Nat) : Bool :=
  decide (5 * innen ≤ vor) && decide (2 * innen ≤ nach)

theorem messstrecke_grenzen :
    messstreckeUmfassendPasst 200 1000 400 = true ∧ messstreckeUmfassendPasst 200 999 400 = false ∧
    messstreckeUmfassendPasst 200 1000 399 = false := by
  decide

/-! ## Zusammenrechnung mehrerer Anlagen (§ 20b) -/

/-- § 20b Abs 1 und 2 und § 39 Abs 2 Satz 2: Werden zwei Anlagen als eine gerechnet (Summe der Brennstoffwärmeleistungen)?
`inbetriebnahme1`, `inbetriebnahme2`: Inbetriebnahme der beiden Anlagen; `beideAb1MW`: jede hat mindestens 1 MW; `gemeinsameAbgasanlage`: über eine gemeinsame Abgasanlage abgeleitet;
`koennteGemeinsam`: unter technischen und wirtschaftlichen Gesichtspunkten möglich (Einzelfall); `gleichzeitig`: gleichzeitiger Betrieb. Sind beide bis zum 20. Dezember 2018 in Betrieb, gilt § 20b nicht;
ist es nur eine, ist offen, ob die neue mit der alten zusammengerechnet wird.

@key 20000675/p20b/abs1
@key 20000675/p20b/abs2
@key 20000675/p39/abs2/satz2 -/
def zusammengerechnet (inbetriebnahme1 inbetriebnahme2 : Datum) (beideAb1MW gleichzeitig gemeinsameAbgasanlage : Bool) (koennteGemeinsam : Wertung) : Wertung :=
  let alt1 := Datum.le inbetriebnahme1 ⟨2018, 12, 20⟩
  let alt2 := Datum.le inbetriebnahme2 ⟨2018, 12, 20⟩
  if alt1 && alt2 then .nein
  else if !beideAb1MW || !gleichzeitig then .nein
  else
    let kombiniert : Wertung := if gemeinsameAbgasanlage then .ja else koennteGemeinsam
    if alt1 || alt2 then (match kombiniert with | .nein => .nein | _ => .offen) else kombiniert

theorem zusammenrechnung_grenzen :
    zusammengerechnet ⟨2018, 12, 20⟩ ⟨2018, 12, 20⟩ true true true .nein = .nein ∧
    zusammengerechnet ⟨2018, 12, 20⟩ ⟨2022, 1, 1⟩ true true true .nein = .offen ∧
    zusammengerechnet ⟨2018, 12, 21⟩ ⟨2022, 1, 1⟩ true true true .nein = .ja ∧
    zusammengerechnet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ true false true .ja = .nein ∧
    zusammengerechnet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ false true true .ja = .nein ∧
    zusammengerechnet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ true true false .offen = .offen ∧
    zusammengerechnet ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ true true false .ja = .ja := by
  decide

/-! ## Zulässige Brennstoffe (§ 21) -/

/-- Beginn der Fassung von § 21. -/
def ab21 : Datum := ⟨2021, 7, 1⟩

/-- Brenn- und Kraftstoffe nach der Tabelle des § 21 Abs 1 und sonstige (Abs 3). -/
inductive Brennstoff where
  | erdgas
  /-- Flüssiggas: Propan, Propen, Butan, Buten und Gemische. -/
  | fluessiggas
  /-- Biogas, auch Klär- und Deponiegas. -/
  | biogas
  /-- Holzgas: die Tabelle beschreibt es als Gas aus naturbelassenem unbehandeltem Holz. -/
  | holzgas (ausNaturbelassenemHolz : Bool)
  /-- Heizöl extra leicht, schwefelfrei oder mit biogenen Komponenten; `schwefel` in Zehntausendstel Massenprozent (10 sind 0,0010 %). -/
  | heizoelExtraLeicht (schwefel : Nat)
  /-- Holz- und Rindenpellets. -/
  | pellets (naturbelassen : Bool)
  | hackgut (naturbelassen : Bool)
  | diesel
  /-- Biogene Kraftstoffe. -/
  | biogenerKraftstoff (ueberwiegendNaturbelassen : Bool)
  /-- `schwefel` in Hundertstel Massenprozent. -/
  | heizoelLeicht (schwefel : Nat)
  /-- `schwefel` in Hundertstel Massenprozent. -/
  | heizoelMittel (schwefel : Nat)
  | heizoelSchwer
  /-- Braun- und Steinkohle, Briketts, Koks; `schwefelMgProMJ` in mg je MJ. -/
  | kohle (schwefelMgProMJ : Nat)
  /-- Petrolkoks: ausgenommen. -/
  | petrolkoks
  /-- Stückholz: naturbelassen und unbehandelt, lufttrocken; `wassergehalt` in Prozent. -/
  | stueckholz (naturbelassen : Bool) (wassergehalt : Nat)
  /-- Papier, Kartonagen und Anzündhilfen. -/
  | anzuendmaterial (nurZumAnfeuern : Bool)
  /-- Nicht in Abs 1 angeführt. -/
  | sonstig (geeignet bewilligt : Bool)

/-- § 21: Darf der Brennstoff verfeuert werden? `.ja` heißt: diese Bestimmung steht (nach den modellierten Grenzen) nicht im Weg.
`bhkw`: Blockheizkraftwerk. Diesel und biogene Kraftstoffe führt die Tabelle als Kraftstoffe; ob sie in einer Feuerungsanlage zulässig sind, bleibt offen (Lesart). Die Tabelle erlaubt die drei Heizöle „nur in Feuerungsanlagen“ über der Grenze; ob sie im Blockheizkraftwerk zulässig sind, bleibt offen (Lesart). Ein zu hoher Schwefelgehalt schadet immer.

@key 20000675/p21/abs1
@key 20000675/p21/abs2
@key 20000675/p21/abs3 -/
def zulaessig (b : Brennstoff) (bhkw : Bool) (nwlW bwlW : Nat) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ab21 then .offen else
  match b with
  | .erdgas | .fluessiggas | .biogas => .ja
  | .holzgas natur => if natur then .ja else .nein
  | .heizoelExtraLeicht s => if s ≤ 10 then .ja else .nein
  | .pellets natur | .hackgut natur => if natur then .ja else .nein
  | .diesel => if bhkw then .ja else .offen
  | .biogenerKraftstoff natur => if !natur then .nein else if bhkw then .ja else .offen
  | .heizoelLeicht s => if 20 < s then .nein else if bhkw then .offen else if 400000 < nwlW then .ja else .nein
  | .heizoelMittel s =>
    if 40 < s then .nein
    else if bhkw then .offen
    else if 5000000 < nwlW && 5000000 < bwlW then .ja
    else if 5000000 < nwlW || 5000000 < bwlW then .offen else .nein
  | .heizoelSchwer => if bhkw then .offen else if 10000000 < bwlW then .ja else .nein
  | .kohle s => if s ≤ (if 400000 < nwlW then 200 else 300) then .ja else .nein
  | .petrolkoks => .nein
  | .stueckholz natur w => if natur && decide (w ≤ 20) then .ja else .nein
  | .anzuendmaterial nur => if nur then .ja else .nein
  | .sonstig geeignet bewilligt => if geeignet && bewilligt then .ja else .nein

/-- Gas, Heizöl extra leicht, Pellets, Hackgut und die Kraftstoffe, je mit ihrer Grenze. -/
theorem sbgheizv_gas_holz_oel :
    zulaessig .erdgas false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig .fluessiggas false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig .biogas true 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.holzgas true) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig (.holzgas false) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig (.heizoelExtraLeicht 10) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.heizoelExtraLeicht 11) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig (.pellets true) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.pellets false) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig (.hackgut true) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.hackgut false) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig .diesel true 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig .diesel false 20000 25000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.biogenerKraftstoff true) true 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.biogenerKraftstoff true) false 20000 25000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.biogenerKraftstoff false) true 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig .erdgas false 20000 25000 ⟨2021, 6, 30⟩ = .offen := by
  decide

/-- Heizöl leicht erst über 400 kW Nennwärmeleistung und höchstens 0,20 % Schwefel; im Blockheizkraftwerk offen. -/
theorem heizoel_leicht_grenze :
    zulaessig (.heizoelLeicht 20) false 400000 450000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.heizoelLeicht 20) false 400001 450000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig (.heizoelLeicht 21) false 400001 450000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.heizoelLeicht 20) true 400001 450000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.heizoelMittel 41) false 6000000 6000000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.heizoelMittel 40) false 6000000 6000000 ⟨2026, 1, 1⟩ = .ja := by
  decide

/-- Heizöl mittel: liegt nur eine der Leistungen über 5 MW, ist die Antwort offen; schwer nur nach der Brennstoffwärmeleistung. -/
theorem heizoel_mittel_leistungsart :
    zulaessig (.heizoelMittel 30) false 4900000 5400000 ⟨2026, 1, 1⟩ = .offen ∧ zulaessig (.heizoelMittel 30) false 5500000 6000000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig (.heizoelMittel 30) false 5000000 5000000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig .heizoelSchwer false 11000000 10000000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig .heizoelSchwer false 9000000 10000001 ⟨2026, 1, 1⟩ = .ja := by
  decide

/-- Kohle über 400 kW Nennwärmeleistung darf weniger Schwefel haben; Stückholz höchstens 20 % Wassergehalt. -/
theorem kohle_und_holz_grenzen :
    zulaessig (.kohle 300) false 400000 450000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.kohle 300) false 400001 450000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig (.kohle 200) false 400001 450000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig (.stueckholz true 20) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.stueckholz true 21) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig (.anzuendmaterial false) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.sonstig true false) false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig .petrolkoks false 20000 25000 ⟨2021, 6, 30⟩ = .offen := by
  decide

/-- Die Grenzen der §-21-Tabelle von beiden Seiten: Stichtag der Fassung, Blockheizkraftwerk, Heizöl mittel an 5 MW, Kohle an ihren Schwefelgrenzen, Petrolkoks, Anzündmaterial und sonstige Stoffe. -/
example :
    zulaessig .erdgas false 20000 25000 ⟨2021, 7, 1⟩ = .ja ∧
    zulaessig (.heizoelMittel 30) true 6000000 6000000 ⟨2026, 1, 1⟩ = .offen ∧ zulaessig .heizoelSchwer true 11000000 11000000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.heizoelMittel 30) false 5000001 5000001 ⟨2026, 1, 1⟩ = .ja ∧ zulaessig (.heizoelMittel 30) false 5000000 6000000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.heizoelMittel 30) false 6000000 5000000 ⟨2026, 1, 1⟩ = .offen ∧ zulaessig (.heizoelMittel 30) false 5000001 4000000 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.heizoelMittel 30) false 4000000 5000001 ⟨2026, 1, 1⟩ = .offen ∧
    zulaessig (.kohle 201) false 400001 450000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.kohle 301) false 400000 450000 ⟨2026, 1, 1⟩ = .nein ∧
    zulaessig .petrolkoks false 20000 25000 ⟨2026, 1, 1⟩ = .nein ∧ zulaessig (.anzuendmaterial true) false 20000 25000 ⟨2026, 1, 1⟩ = .ja ∧
    zulaessig (.sonstig true true) false 20000 25000 ⟨2026, 1, 1⟩ = .ja := by
  decide

/-! ## Altanlagen und Übergangsrecht (§§ 38, 39) -/

/-- § 38 Abs 4, nur für Blockheizkraftwerke: Vor dem 1. Juli 2010 errichtete unter 1 MW sind von den Emissionsgrenzwerten des 4. Abschnitts ausgenommen (`false`). `true` heißt nur, dass diese Ausnahme nicht greift.

@key 20000675/p38/abs4 -/
def nichtVonAltausnahmeErfasst (bwlW : Nat) (errichtet : Datum) : Bool :=
  !(decide (bwlW < 1000000) && Datum.lt errichtet ⟨2010, 7, 1⟩)

theorem bhkw_alt_ausgenommen :
    nichtVonAltausnahmeErfasst 999999 ⟨2010, 6, 30⟩ = false ∧ nichtVonAltausnahmeErfasst 999999 ⟨2010, 7, 1⟩ = true ∧
    nichtVonAltausnahmeErfasst 1000000 ⟨2005, 1, 1⟩ = true := by
  decide

/-- Welche Fassung der Emissionsgrenzwerte für Blockheizkraftwerke des § 39 Abs 4 gilt. -/
inductive Grenzwertfassung where
  /-- 4. Abschnitt in der Fassung LGBl Nr 60/2015. -/
  | fassung2015
  /-- § 20a in der Fassung LGBl Nr 62/2020. -/
  | p20a2020
  /-- Die Bestimmung erfasst diese Anlage nicht, oder der Grenztag ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 4: nach dem 1. Juli 2010 errichtet und vor dem 20. Dezember 2018 in Betrieb genommen: unter 1 MW Fassung 2015 ohne zeitliche Grenze;
1 MW bis unter 5 MW Fassung 2015 bis 31. Dezember 2029, dann § 20a; ab 5 MW Fassung 2015 bis 31. Dezember 2024, dann § 20a.

@key 20000675/p39/abs4 -/
def bhkwGrenzwerte (bwlW : Nat) (errichtet inbetrieb heute : Datum) : Grenzwertfassung :=
  if !(Datum.lt ⟨2010, 7, 1⟩ errichtet && Datum.lt inbetrieb ⟨2018, 12, 20⟩) then .offen
  else if bwlW < 1000000 then .fassung2015
  else if bwlW < 5000000 then (if Datum.le heute ⟨2029, 12, 31⟩ then .fassung2015 else .p20a2020)
  else (if Datum.le heute ⟨2024, 12, 31⟩ then .fassung2015 else .p20a2020)

theorem bhkw_wechsel_grenzen :
    bhkwGrenzwerte 3000000 ⟨2012, 1, 1⟩ ⟨2012, 6, 1⟩ ⟨2029, 12, 31⟩ = .fassung2015 ∧
    bhkwGrenzwerte 3000000 ⟨2012, 1, 1⟩ ⟨2012, 6, 1⟩ ⟨2030, 1, 1⟩ = .p20a2020 ∧
    bhkwGrenzwerte 5000000 ⟨2012, 1, 1⟩ ⟨2012, 6, 1⟩ ⟨2024, 12, 31⟩ = .fassung2015 ∧
    bhkwGrenzwerte 5000000 ⟨2012, 1, 1⟩ ⟨2012, 6, 1⟩ ⟨2025, 1, 1⟩ = .p20a2020 ∧
    bhkwGrenzwerte 999999 ⟨2012, 1, 1⟩ ⟨2012, 6, 1⟩ ⟨2040, 1, 1⟩ = .fassung2015 ∧
    bhkwGrenzwerte 3000000 ⟨2010, 7, 1⟩ ⟨2012, 6, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧
    bhkwGrenzwerte 3000000 ⟨2012, 1, 1⟩ ⟨2018, 12, 20⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-! ## Information der Behörde (§ 23 Abs 5) -/

/-- § 23 Abs 5: Ab 1 MW Brennstoffwärmeleistung ist die Behörde über die Nichteinhaltung von Emissionsgrenzwerten und die Maßnahmen unverzüglich schriftlich zu informieren.

@key 20000675/p23/abs5 -/
def behoerdeZuInformieren (bwlW : Nat) (grenzwertVerletzt : Bool) : Bool := grenzwertVerletzt && decide (1000000 ≤ bwlW)

theorem behoerde_grenze :
    behoerdeZuInformieren 999999 true = false ∧ behoerdeZuInformieren 1000000 true = true ∧ behoerdeZuInformieren 2000000 false = false := by
  decide

/-!
Nicht modellierte Stellen mit Grund:

@nicht-modelliert 20000675/p12/abs1: Verweis auf das Baupolizeigesetz 1997 und das Gassicherheitsgesetz
@nicht-modelliert 20000675/p12/abs5: Einzelraumheizgeräte werden nur nicht in der Datenbank erfasst, ohne Zahl; die Meldepflicht des Abs 2 bleibt
@nicht-modelliert 20000675/p12/abs6: aufgehoben durch LGBl Nr 52/2019
@nicht-modelliert 20000675/p14/t1/satz4-9: Abs 2 und 3 (Förderdruck, Nebenluft, Verbrennungsluft, Betriebsbereitschaftsverluste), technische Ausstattung ohne Zahl
@nicht-modelliert 20000675/p15/abs3: Messöffnung am Blockheizkraftwerk, die reproduzierbare Ergebnisse zulässt, ohne Maß
@nicht-modelliert 20000675/p15/abs4: Einzelraumheizgeräte brauchen eine Messöffnung nur bei der außerordentlichen Überprüfung, ohne Maß
@nicht-modelliert 20000675/p15/abs5: Abweichung bei unverhältnismäßig großem Aufwand (Wertung) mit Dokumentation im Prüfbericht
@nicht-modelliert 20000675/p20b/abs3: Mischungsformel nach den Regeln der Technik
@nicht-modelliert 20000675/p23/abs1: Sammelpflicht, die auf die §§ 24 bis 29 und die Brennstoffe verweist
@nicht-modelliert 20000675/p23/abs6: An- und Abfahrzeiten möglichst kurz (Wertung)
@nicht-modelliert 20000675/p39/abs1: Inkrafttreten der Novelle LGBl Nr 56/2014
@nicht-modelliert 20000675/p39/abs2/satz1: Inkrafttreten der Novelle LGBl Nr 52/2019
@nicht-modelliert 20000675/p39/abs3: Inkrafttreten der Novelle LGBl Nr 62/2020
@nicht-modelliert 20000675/p39/abs5: Inkrafttreten der Novelle LGBl Nr 50/2021 (Stichtag von § 21 und § 26)
@nicht-modelliert 20000675/p39/abs6: Inkrafttreten der Novelle LGBl Nr 18/2022 (Stichtag von § 12; die Funktionen zu § 23 haben keinen Stichtag)
-/

end AustrianLawLean.SbgHeizV.Errichtung
