import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Privatschulgesetz: Öffentlichkeitsrecht und Subvention (§§ 13 bis 16, 17, 18, 21 PrivSchG, Fassung bis 31. 12. 2026)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (gelesen über die RIS-Schnittstelle am 13. 12. 2026), CC BY 4.0.
Privatschulgesetz (PrivSchG), BGBl. Nr. 244/1962, Gesetzesnummer `10009266`: § 13 (`NOR12118594`, ab 1. 11. 1962), § 14
(`NOR40197041`, ab 1. 9. 2018), § 15 (`NOR12118596`, ab 1. 11. 1962, gilt bis 31. 12. 2026), § 16 (`NOR12118597`, ab 1. 11. 1962,
gilt bis 31. 12. 2026), § 17 (`NOR12118598`, ab 1. 11. 1962), § 18 (`NOR12118599`, ab 1. 9. 1971), § 21 (`NOR40212210`, ab
1. 9. 2019).
**Künftige Fassung:** § 15 und § 16 Abs 1 werden mit Wirkung vom 1. 1. 2027 durch die Novelle BGBl. I Nr. 31/2026 neu gefasst
(§ 29 Abs 16 Z 1, `NOR40277618`; neue Fassungen `NOR40277613` und `NOR40277614`); die Neufassung ist in
`PrivSchG/Novelle2027.lean` modelliert. § 14 und §§ 17 bis 21 bleiben unverändert.

Zitate:
* **§ 13 Abs 1 PrivSchG:** „Durch die Verleihung des Öffentlichkeitsrechtes wird einer Privatschule das Recht übertragen,
  Zeugnisse über den Erfolg des Schulbesuches auszustellen, die mit der Beweiskraft öffentlicher Urkunden und mit den gleichen
  Rechtswirkungen ausgestattet sind wie Zeugnisse gleichartiger öffentlicher Schulen.“
* **§ 14 Abs 1 PrivSchG:** „Privatschulen, die gemäß § 11 eine gesetzlich geregelte Schulartbezeichnung führen, ist das
  Öffentlichkeitsrecht zu verleihen, wenn a) der Schulerhalter (bei juristischen Personen dessen vertretungsbefugte Organe), der
  Leiter und die Lehrer Gewähr für einen ordnungsgemäßen und den Aufgaben des österreichischen Schulwesens gerecht werdenden
  Unterricht bieten und b) der Unterrichtserfolg jenem an einer gleichartigen öffentlichen Schule entspricht.“
* **§ 14 Abs 2 PrivSchG:** „Privatschulen, die keiner öffentlichen Schulart entsprechen, ist das Öffentlichkeitsrecht zu
  verleihen, wenn a) die Voraussetzungen nach Abs. 1 lit. a vorliegen, b) die Organisation, der Lehrplan und die Ausstattung der
  Schule sowie die Lehrbefähigung des Leiters und der Lehrer mit einem vom zuständigen Bundesminister erlassenen oder genehmigten
  Organisationsstatut übereinstimmen, c) die Privatschule sich hinsichtlich ihrer Unterrichtserfolge bewährt hat und d) die
  Privatschule über für die Erfüllung der Aufgaben der österreichischen Schule geeignete Unterrichtsmittel verfügt.“
* **§ 14 Abs 3 PrivSchG:** „Bei Gebietskörperschaften, gesetzlich anerkannten Kirchen und Religionsgesellschaften und sonstigen
  Körperschaften des öffentlichen Rechts wird die Erfüllung der Voraussetzungen des Abs. 1 lit. a und des Abs. 2 lit. a von
  Gesetzes wegen angenommen.“
* **§ 15 PrivSchG:** „Das Öffentlichkeitsrecht darf an Privatschulen vor ihrem lehrplanmäßig vollen Ausbau jeweils nur für die
  bestehenden Klassen (Jahresstufen) und jeweils nur für ein Schuljahr verliehen werden. Nach Erreichung des lehrplanmäßig vollen
  Ausbaues kann das Öffentlichkeitsrecht nach Maßgabe der Unterrichtserfolge auch auf mehrere Schuljahre verliehen werden. Wenn
  Gewähr für eine fortdauernde Erfüllung der gesetzlichen Bedingungen besteht, ist das Öffentlichkeitsrecht nach Erreichung des
  lehrplanmäßig vollen Ausbaues der Schule auf die Dauer der Erfüllung der gesetzlichen Bedingungen zu verleihen.“
* **§ 16 Abs 1 PrivSchG:** „Wenn die im § 14 genannten Voraussetzungen während der Dauer des Öffentlichkeitsrechtes nicht mehr
  voll erfüllt werden, ist dem Schulerhalter unter Androhung des Entzuges beziehungsweise der Nichtweiterverleihung des
  Öffentlichkeitsrechtes eine Frist bis längstens zum Ende des darauffolgenden Schuljahres zur Behebung der Mängel zu setzen.
  Werden die Mängel innerhalb der gesetzten Frist nicht behoben, so ist das Öffentlichkeitsrecht zu entziehen beziehungsweise
  nicht weiterzuverleihen.“
* **§ 18 Abs 5 und 6 PrivSchG:** „(5) Wenn für eine konfessionelle Schule a) erstmals um das Öffentlichkeitsrecht angesucht wurde
  oder b) im vorangegangenen Schuljahr das Öffentlichkeitsrecht verliehen und nicht gemäß § 16 Abs. 1 entzogen worden ist sowie
  für das laufende Schuljahr um die Verleihung des Öffentlichkeitsrechtes angesucht wurde, ist sie hinsichtlich der
  Subventionierung auf Antrag der betreffenden gesetzlich anerkannten Kirche oder Religionsgesellschaft so zu behandeln, als ob
  ihr das Öffentlichkeitsrecht bereits verliehen worden wäre. Wird das Öffentlichkeitsrecht jedoch nicht verliehen, so hat die
  gesetzlich anerkannte Kirche oder Religionsgesellschaft dem Bund den durch die Subventionierung entstandenen Aufwand zu
  ersetzen. (6) Die Feststellung der den einzelnen konfessionellen Schulen zukommenden Lehrerdienstposten wird mit Beginn des auf
  die Einbringung des Antrages gemäß Abs. 2 und die Änderung der maßgeblichen Voraussetzungen folgenden Monatsersten wirksam,
  sofern der Antrag jedoch für ein bevorstehendes Schuljahr oder einen bevorstehenden Teil eines Schuljahres vorgelegt wird,
  frühestens mit Beginn des Schuljahres beziehungsweise des Teiles des Schuljahres.“
* **§ 21 Abs 1 und 2 PrivSchG:** „(1) Für Privatschulen mit Öffentlichkeitsrecht, die nicht unter § 17 fallen, kann der Bund nach
  Maßgabe der auf Grund des jeweiligen Bundesfinanzgesetzes zur Verfügung stehenden Mittel Subventionen zum Personalaufwand
  gewähren, wenn a) die Schule einem Bedarf der Bevölkerung entspricht, b) mit der Führung der Schule nicht die Erzielung eines
  Gewinnes bezweckt wird, c) für die Aufnahme der Schüler nur die für öffentliche Schulen geltenden Aufnahmsbedingungen maßgebend
  sind und d) die Schülerzahl in den einzelnen Klassen nicht unter den an öffentlichen Schulen gleicher Art und gleicher örtlicher
  Lage üblichen Klassenschülerzahlen liegt. (2) Ein Bedarf im Sinne des Abs. 1 lit. a ist bei privaten Volksschulen oder
  Mittelschulen jedenfalls nicht gegeben, wenn dadurch die Organisationshöhe einer öffentlichen Volksschule oder Mittelschule, in
  deren Sprengel die Privatschule liegt, gemindert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (RIS-Schnittstelle, 13. 12. 2026): Norm „Privatschulgesetz“ beim VwGH (0 Treffer), beim OGH/Justiz (0 Treffer) und beim
VfGH (3 Rechtssätze, vollständig gelesen).
* **VfGH 27. 9. 1965, B178/64 (ECLI:AT:VFGH:1965:B178.1965, Sammlungsnummer 5034), zu § 14 Abs 3:** „Gegen die Regelung des § 14
  Abs. 3 des Privatschulgesetzes, BGBl. Nr. 244/1962, gemäß der bei Gebietskörperschaften, gesetzlich anerkannten Kirchen und
  Religionsgesellschaften und sonstigen Körperschaften des öffentlichen Rechtes die Erfüllung der Voraussetzungen des § 14 Abs. 1
  lit. a und des Abs. 2 lit. a von Gesetzes wegen angenommen wird, bestehen keine Bedenken im Hinblick auf das Gleichheitsgebot.“
  Die Entscheidung bestätigt die Vermutung des Abs 3 verfassungsrechtlich; sie geht über den Gesetzestext nicht hinaus und ist
  deshalb Quelle, kein Rechtsprechungssatz im Sinn von `AGENTS.md`.
* **VfGH 6. 5. 1977, G39/76 (ECLI:AT:VFGH:1977:G39.1977), zu §§ 19 und 21:** betrifft die Antragslegitimation gegen § 69 Abs 1
  Lehrerdienstpragmatik; die Zuweisung von Bundeslehrern als „lebende Subvention“ wird nur wiedergegeben. Nichts für die Modelle.
* **VfGH 30. 6. 1972, V7/72; V10/72 (ECLI:AT:VFGH:1972:V7.1972), zu § 13 Abs 2 lit b:** Erlässe zu Probelehrern; § 13 Abs 2 lit b
  wird nur im Zusammenhang erwähnt. Nichts für die Modelle.

## Befunde

* **Die Vermutung des § 14 Abs 3 nimmt die Gewähr-Prüfung weg (`koerperschaft_gewaehr_entfaellt`):** Bei einer Körperschaft des
  öffentlichen Rechts hängt das Ergebnis nicht von der Wertung zu lit a ab, bei beiden Arten der Verleihung (Schulart mit
  gesetzlich geregelter Bezeichnung und Statutschule). Der Unterrichtserfolg (Abs 1 lit b, Abs 2 lit c) und bei Statutschulen
  Organisationsstatut und Unterrichtsmittel (Abs 2 lit b und d) bleiben zu prüfen.
* **Vor dem vollen Ausbau gilt höchstens ein Schuljahr (`vor_ausbau_ein_schuljahr`):** Solange die Schule nicht lehrplanmäßig voll
  ausgebaut ist, darf das Öffentlichkeitsrecht nur für ein Schuljahr verliehen werden, auch bei offener oder bejahter Gewähr für
  die Dauer; die unbefristete Verleihung gibt es erst nach dem vollen Ausbau (`dauer_ausgaenge`).
* **Feststehend schlägt offen bei der Subvention (`vs_minderung_schlaegt_offen`):** Mindert eine private Volksschule oder
  Mittelschule die Organisationshöhe einer öffentlichen im Sprengel, fehlt der Bedarf nach § 21 Abs 2 „jedenfalls“; die
  Voraussetzungen des Abs 1 sind dann nicht erfüllt, auch wenn alles andere offen ist.
* **Klassenschülerzahl: gleich ist genug (`klassenschuelerzahl_grenze`):** Die Schülerzahl darf „nicht unter“ der üblichen
  liegen; eine Klasse mit genau der üblichen Zahl erfüllt lit d, eine mit einem Schüler weniger nicht.
* **Wirksamkeit am nächsten Monatsersten (`wirksam_nach_antrag`, `wirksamkeit_grenze`):** Der Antrag wirkt immer erst nach dem
  Tag der Einbringung, am Ersten des Folgemonats; wer am Monatsersten einbringt, wartet einen vollen Monat (Lesart (3)).

**Lesarten:** (1) § 21 Abs 1 gibt der Behörde Ermessen („kann“) und hängt an den Mitteln des Bundesfinanzgesetzes; das Ergebnis
`ja` der Funktion `voraussetzungenSubvention` heißt nur, dass die Voraussetzungen des Abs 1 erfüllt sind, nicht dass eine
Subvention zusteht. (2) „Nicht unter den … üblichen Klassenschülerzahlen“ wird je Klasse als Vergleich mit einer einzigen üblichen
Zahl gelesen. (3) „Auf die Einbringung … folgenden Monatsersten“: Bei Einbringung am Monatsersten ist das der Erste des
Folgemonats, nicht der Tag selbst (Wortlaut „folgenden“; keine Rechtsprechung gefunden). (4) § 15 Satz 2 („kann … auch auf mehrere
Schuljahre verliehen werden“) wird als Möglichkeit modelliert (`mehrereSchuljahreMoeglich`), nicht als Pflicht.

## Nicht modelliert

* Die Prüfung der Gewähr, des Unterrichtserfolgs und der Eignung der Unterrichtsmittel selbst (Wertungen, Parameter).
* § 13 Abs 2 (weitere Rechtswirkungen), § 16 Abs 2 (Erlöschen mit der Auflassung), § 17 Abs 2 (Begriff der konfessionellen
  Privatschule), § 18 Abs 1 bis 4 (Zahl der Lehrerdienstposten nach dem Schüler-Lehrer-Verhältnis), §§ 19 und 20 (Art der
  Subvention, Vergütung), § 21 Abs 3 und die Fälle des § 26 (namentlich genannte Schulen).
* Die Fassung des § 15 und § 16 Abs 1 ab 1. 1. 2027 (siehe `PrivSchG/Novelle2027.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PrivSchG.Oeffentlichkeitsrecht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verleihung (§ 14) -/

/-- Art der Privatschule im Sinn des § 14: mit gesetzlich geregelter Schulartbezeichnung (Abs 1) oder ohne (Abs 2, Statutschule). -/
inductive Schulart where
  /-- Privatschule mit gesetzlich geregelter Schulartbezeichnung nach § 11 (§ 14 Abs 1). -/
  | geregelteSchulartbezeichnung
  /-- Privatschule, die keiner öffentlichen Schulart entspricht (§ 14 Abs 2). -/
  | keinerSchulartEntsprechend
  deriving DecidableEq, Repr

/-- Eingaben für die Verleihung des Öffentlichkeitsrechts. Wertungen haben die Voreinstellung `offen`. -/
structure Verleihung where
  /-- Abs 1 lit a, auch Abs 2 lit a: Schulerhalter, Leiter und Lehrer bieten „Gewähr für einen ordnungsgemäßen und den Aufgaben
      des österreichischen Schulwesens gerecht werdenden Unterricht“. Wertung. -/
  gewaehrUnterricht : Wertung := .offen
  /-- Abs 1 lit b: Der Unterrichtserfolg entspricht jenem an einer gleichartigen öffentlichen Schule. Wertung. -/
  erfolgWieOeffentlich : Wertung := .offen
  /-- Abs 2 lit b: Organisation, Lehrplan, Ausstattung und Lehrbefähigung stimmen mit dem Organisationsstatut überein.
      Wertung. -/
  statutKonform : Wertung := .offen
  /-- Abs 2 lit c: Die Privatschule hat sich hinsichtlich ihrer Unterrichtserfolge bewährt. Wertung. -/
  erfolgBewaehrt : Wertung := .offen
  /-- Abs 2 lit d: geeignete Unterrichtsmittel. Wertung. -/
  unterrichtsmittelGeeignet : Wertung := .offen
  /-- Abs 3: Der Schulerhalter ist eine Gebietskörperschaft, gesetzlich anerkannte Kirche oder Religionsgesellschaft oder
      sonstige Körperschaft des öffentlichen Rechts. -/
  koerperschaft : Bool

/-- Abs 1 lit a mit Abs 3: Bei einer Körperschaft des öffentlichen Rechts wird die Erfüllung von Gesetzes wegen angenommen. -/
def Verleihung.gewaehr (v : Verleihung) : Wertung :=
  if v.koerperschaft then .ja else v.gewaehrUnterricht

/-- § 14 Abs 1 und 2: Das Öffentlichkeitsrecht ist zu verleihen (`ja`), nicht zu verleihen (`nein`) oder das Modell entscheidet
    nicht (`offen`). Kleene-Verknüpfung der Voraussetzungen (Feststehendes schlägt Offenes). -/
def verleihungZuErteilen (art : Schulart) (v : Verleihung) : Wertung :=
  match art with
  | .geregelteSchulartbezeichnung => und v.gewaehr v.erfolgWieOeffentlich
  | .keinerSchulartEntsprechend =>
      und v.gewaehr (und v.statutKonform (und v.erfolgBewaehrt v.unterrichtsmittelGeeignet))

/-- **§ 14 Abs 3:** Bei einer Körperschaft des öffentlichen Rechts hängt das Ergebnis nicht von der Wertung zu lit a ab, für beide
    Arten der Verleihung und jede Eingabe. -/
theorem koerperschaft_gewaehr_entfaellt (art : Schulart) (v : Verleihung) (w : Wertung) (h : v.koerperschaft = true) :
    verleihungZuErteilen art { v with gewaehrUnterricht := w } = verleihungZuErteilen art v := by
  cases art <;> simp [verleihungZuErteilen, Verleihung.gewaehr, h]

/-- Beispiel zu `koerperschaft_gewaehr_entfaellt`: Eine Diözese als Schulerhalter einer Schule mit geregelter Schulartbezeichnung,
    Erfolg entspricht (`ja`), Gewähr offen: Das Öffentlichkeitsrecht ist zu verleihen; ein Verein mit offener Gewähr: offen. -/
theorem verleihung_koerperschaft_beispiel :
    verleihungZuErteilen .geregelteSchulartbezeichnung ⟨.offen, .ja, .offen, .offen, .offen, true⟩ = .ja ∧
    verleihungZuErteilen .geregelteSchulartbezeichnung ⟨.offen, .ja, .offen, .offen, .offen, false⟩ = .offen := by
  decide

/-- Alle Ausgänge von `verleihungZuErteilen` und beide Arten sind erreichbar: Statutschule mit verneintem Unterrichtsmittel (nein),
    Statutschule mit allem bejaht (ja), Schule mit Schulartbezeichnung und offenem Erfolg (offen). -/
theorem verleihung_ausgaenge :
    verleihungZuErteilen .keinerSchulartEntsprechend ⟨.ja, .offen, .ja, .ja, .nein, false⟩ = .nein ∧
    verleihungZuErteilen .keinerSchulartEntsprechend ⟨.ja, .offen, .ja, .ja, .ja, false⟩ = .ja ∧
    verleihungZuErteilen .geregelteSchulartbezeichnung ⟨.ja, .offen, .offen, .offen, .offen, false⟩ = .offen := by
  decide

/-- **Monotonie:** Wird eine Wertung entschieden, ändert sich ein entschiedenes Ergebnis nicht. -/
theorem verleihung_monoton (art : Schulart) (v v' : Verleihung) (h1 : v.gewaehrUnterricht ⊑ v'.gewaehrUnterricht)
    (h2 : v.erfolgWieOeffentlich ⊑ v'.erfolgWieOeffentlich) (h3 : v.statutKonform ⊑ v'.statutKonform)
    (h4 : v.erfolgBewaehrt ⊑ v'.erfolgBewaehrt) (h5 : v.unterrichtsmittelGeeignet ⊑ v'.unterrichtsmittelGeeignet)
    (hk : v'.koerperschaft = v.koerperschaft) :
    verleihungZuErteilen art v ⊑ verleihungZuErteilen art v' := by
  have hg : v.gewaehr ⊑ v'.gewaehr := by
    unfold Verleihung.gewaehr
    rw [hk]
    split
    · exact verfeinert_refl _
    · exact h1
  cases art
  · exact und_mono hg h2
  · exact und_mono hg (und_mono h3 (und_mono h4 h5))

/-! ## Dauer (§ 15, Fassung bis 31. 12. 2026) -/

/-- Dauer, für die das Öffentlichkeitsrecht nach § 15 verliehen werden darf oder muss. -/
inductive Dauer where
  /-- Höchstens für ein Schuljahr und die bestehenden Klassen (§ 15 Satz 1). -/
  | einSchuljahr
  /-- Auch auf mehrere Schuljahre verleihbar, nach Maßgabe der Unterrichtserfolge (§ 15 Satz 2). -/
  | mehrereSchuljahreMoeglich
  /-- Auf die Dauer der Erfüllung der gesetzlichen Bedingungen zu verleihen (§ 15 Satz 3). -/
  | aufDauer
  /-- Das Modell entscheidet nicht (die Gewähr für fortdauernde Erfüllung ist offen). -/
  | offen
  deriving DecidableEq, Repr

/-- § 15: Dauer, gegeben ob die Schule lehrplanmäßig voll ausgebaut ist und ob Gewähr für eine fortdauernde Erfüllung der
    gesetzlichen Bedingungen besteht (Wertung). -/
def dauer (vollAusgebaut : Bool) (gewaehrFortdauer : Wertung) : Dauer :=
  if vollAusgebaut then
    match gewaehrFortdauer with
    | .ja => .aufDauer
    | .nein => .mehrereSchuljahreMoeglich
    | .offen => .offen
  else .einSchuljahr

/-- **§ 15 Satz 1:** Vor dem vollen Ausbau gilt höchstens ein Schuljahr, bei jeder Gewähr-Wertung (auch `offen`). -/
theorem vor_ausbau_ein_schuljahr (g : Wertung) : dauer false g = .einSchuljahr := rfl

/-- Alle Ausgänge von `dauer` sind erreichbar. -/
theorem dauer_ausgaenge :
    dauer false .ja = .einSchuljahr ∧ dauer true .nein = .mehrereSchuljahreMoeglich ∧ dauer true .ja = .aufDauer ∧
    dauer true .offen = .offen := by
  decide

/-! ## Entzug (§ 16 Abs 1) -/

/-- Maßnahme der Behörde nach § 16 Abs 1. -/
inductive Entzug where
  /-- Die Voraussetzungen des § 14 liegen vor: nichts. -/
  | keine
  /-- Frist bis längstens zum Ende des darauffolgenden Schuljahres setzen, unter Androhung des Entzuges (Satz 1). -/
  | fristSetzen
  /-- Die gesetzte Frist läuft noch: abwarten. -/
  | fristLaeuft
  /-- Das Öffentlichkeitsrecht ist zu entziehen (Satz 2). -/
  | entziehen
  /-- Das Modell entscheidet nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Maßnahme, gegeben ob die Voraussetzungen des § 14 „nicht mehr voll erfüllt“ werden (Wertung), ob eine Frist
    gesetzt wurde und ob sie fruchtlos verstrichen ist. -/
def entzug (nichtMehrVollErfuellt : Wertung) (fristGesetzt fristVerstrichen : Bool) : Entzug :=
  match nichtMehrVollErfuellt with
  | .nein => .keine
  | .offen => .offen
  | .ja => if !fristGesetzt then .fristSetzen else if fristVerstrichen then .entziehen else .fristLaeuft

/-- Alle Ausgänge von `entzug` sind erreichbar. -/
theorem entzug_ausgaenge :
    entzug .nein false false = .keine ∧ entzug .ja false false = .fristSetzen ∧ entzug .ja true false = .fristLaeuft ∧
    entzug .ja true true = .entziehen ∧ entzug .offen true true = .offen := by
  decide

/-- § 16 Abs 1 Satz 1: Die Frist reicht „bis längstens zum Ende des darauffolgenden Schuljahres“. `schuljahrsende` ist das Ende
    des auf die Feststellung folgenden Schuljahres (vom Aufrufer genannt, nicht berechnet). -/
def fristZulaessig (schuljahrsende fristende : Datum) : Bool := Datum.le fristende schuljahrsende

/-- Grenze: Das Fristende am letzten Tag des folgenden Schuljahres (hier 31. August 2027) ist zulässig, der Tag danach nicht. -/
theorem frist_grenze :
    fristZulaessig ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧ fristZulaessig ⟨2027, 8, 31⟩ ⟨2027, 9, 1⟩ = false := by
  decide

/-! ## Subventionen konfessioneller Schulen: Wirksamkeit (§ 18 Abs 5 und 6) -/

/-- § 18 Abs 6: Erster Tag des Monats nach dem Monat des Datums (Lesart (3): auch bei einem Datum am Monatsersten der Erste des
    Folgemonats). -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- § 18 Abs 6: Die Feststellung wird wirksam mit dem Ersten des auf die Einbringung folgenden Monats, bei einem Antrag für ein
    bevorstehendes Schuljahr (oder Teil eines Schuljahres) frühestens mit dessen Beginn (`beginn`; `none` = kein bevorstehender
    Zeitraum). -/
def wirksamAb (antrag : Datum) (beginn : Option Datum) : Datum :=
  match beginn with
  | none => naechsterMonatserster antrag
  | some b => if Datum.le (naechsterMonatserster antrag) b then b else naechsterMonatserster antrag

/-- Der Antrag wirkt immer erst nach seiner Einbringung (für Daten mit gültigem Monat): `naechsterMonatserster d` liegt nach `d`. -/
theorem wirksam_nach_antrag (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    Datum.lt d (naechsterMonatserster d) = true := by
  unfold naechsterMonatserster
  split
  · apply Datum.lt_of_monatsindex <;> (try dsimp only) <;> omega
  · apply Datum.lt_of_monatsindex <;> (try dsimp only) <;> omega

/-- Der Zeitpunkt ist stets ein Monatserster. -/
theorem wirksam_monatserster (d : Datum) : (naechsterMonatserster d).tag = 1 := by
  unfold naechsterMonatserster
  split <;> rfl

/-- Grenzen: Antrag am 31. März wirkt am 1. April, Antrag am 1. April am 1. Mai (nicht am selben Tag), Antrag am 15. Dezember 2026
    am 1. Jänner 2027; mit bevorstehendem Schuljahr ab 7. September 2026 wirkt ein Antrag vom 15. Juni erst dann. -/
theorem wirksamkeit_grenze :
    wirksamAb ⟨2026, 3, 31⟩ none = ⟨2026, 4, 1⟩ ∧ wirksamAb ⟨2026, 4, 1⟩ none = ⟨2026, 5, 1⟩ ∧
    wirksamAb ⟨2026, 12, 15⟩ none = ⟨2027, 1, 1⟩ ∧
    wirksamAb ⟨2026, 6, 15⟩ (some ⟨2026, 9, 7⟩) = ⟨2026, 9, 7⟩ ∧
    wirksamAb ⟨2026, 9, 7⟩ (some ⟨2026, 9, 7⟩) = ⟨2026, 10, 1⟩ := by
  decide

/-- § 18 Abs 5: Eine konfessionelle Schule wird auf Antrag der Kirche für die Subventionierung so behandelt, als ob ihr das
    Öffentlichkeitsrecht verliehen wäre, wenn erstmals angesucht wurde oder im Vorjahr verliehen (und nicht nach § 16 Abs 1
    entzogen) und für das laufende Schuljahr angesucht wurde. -/
def subventionWieVerliehen (erstmalsAngesucht vorjahrVerliehenNichtEntzogen angesuchtLaufendesJahr : Bool) : Bool :=
  erstmalsAngesucht || (vorjahrVerliehenNichtEntzogen && angesuchtLaufendesJahr)

/-- Beide Fälle und der Gegenfall (Vorjahr verliehen, aber kein Ansuchen für das laufende Jahr) sind erreichbar. -/
theorem wie_verliehen_ausgaenge :
    subventionWieVerliehen true false false = true ∧ subventionWieVerliehen false true true = true ∧
    subventionWieVerliehen false true false = false := by
  decide

/-! ## Subventionen sonstiger Privatschulen (§ 21 Abs 1 und 2) -/

/-- Eingaben für § 21 Abs 1 und 2. Wertungen haben die Voreinstellung `offen`. -/
structure Subvention where
  /-- Lit a: Die Schule entspricht einem Bedarf der Bevölkerung. Wertung. -/
  bedarf : Wertung := .offen
  /-- Lit b: Mit der Führung wird nicht die Erzielung eines Gewinnes bezweckt. Wertung. -/
  ohneGewinnabsicht : Wertung := .offen
  /-- Lit c: Für die Aufnahme sind nur die für öffentliche Schulen geltenden Aufnahmsbedingungen maßgebend. -/
  nurOeffentlicheAufnahme : Bool
  /-- Lit d: Schülerzahl in der einzelnen Klasse. -/
  klassenschuelerzahl : Nat
  /-- Lit d: an öffentlichen Schulen gleicher Art und Lage übliche Klassenschülerzahl. -/
  ueblicheKlassenschuelerzahl : Nat
  /-- Abs 2: Die Schule ist eine private Volksschule oder Mittelschule. -/
  volksschuleOderMittelschule : Bool
  /-- Abs 2: Dadurch wird die Organisationshöhe einer öffentlichen Volksschule oder Mittelschule im Sprengel gemindert. -/
  mindertOeffentlicheOrganisationshoehe : Bool

/-- Lit a mit Abs 2: Bei einer privaten Volksschule oder Mittelschule, die die Organisationshöhe einer öffentlichen mindert, ist
    der Bedarf „jedenfalls nicht gegeben“. -/
def Subvention.bedarfWirksam (s : Subvention) : Wertung :=
  if s.volksschuleOderMittelschule && s.mindertOeffentlicheOrganisationshoehe then .nein else s.bedarf

/-- § 21 Abs 1 lit a bis d: Die Voraussetzungen der Subvention sind erfüllt (`ja`), nicht erfüllt (`nein`) oder das Modell
    entscheidet nicht (`offen`). `ja` heißt nicht, dass eine Subvention zusteht: Sie steht im Ermessen („kann“) und unter dem
    Vorbehalt der Mittel des Bundesfinanzgesetzes (Lesart (1)). -/
def voraussetzungenSubvention (s : Subvention) : Wertung :=
  und s.bedarfWirksam
    (und s.ohneGewinnabsicht
      (und (ofBool s.nurOeffentlicheAufnahme) (ofBool (decide (s.ueblicheKlassenschuelerzahl ≤ s.klassenschuelerzahl)))))

/-- Muster: eine private Volksschule mit bejahtem Bedarf und ohne Gewinnabsicht, 20 Schüler bei üblichen 20. -/
def musterSubvention : Subvention := ⟨.ja, .ja, true, 20, 20, true, false⟩

/-- **§ 21 Abs 2:** Mindert eine private Volksschule oder Mittelschule die Organisationshöhe einer öffentlichen, sind die
    Voraussetzungen nicht erfüllt, auch wenn alle Wertungen offen sind (für jede Eingabe dieser Art). -/
theorem vs_minderung_schlaegt_offen (s : Subvention) (h1 : s.volksschuleOderMittelschule = true)
    (h2 : s.mindertOeffentlicheOrganisationshoehe = true) : voraussetzungenSubvention s = .nein := by
  simp [voraussetzungenSubvention, Subvention.bedarfWirksam, h1, h2, und]

/-- Beispiel zu `vs_minderung_schlaegt_offen`: alle Wertungen offen, Minderung festgestellt: `nein`; ohne Minderung `offen`. -/
theorem vs_minderung_beispiel :
    voraussetzungenSubvention ⟨.offen, .offen, true, 20, 20, true, true⟩ = .nein ∧
    voraussetzungenSubvention ⟨.offen, .offen, true, 20, 20, true, false⟩ = .offen := by
  decide

/-- Lit d, beidseitig scharf: Mit genau der üblichen Klassenschülerzahl (20) sind die Voraussetzungen erfüllt, mit 19 nicht. -/
theorem klassenschuelerzahl_grenze :
    voraussetzungenSubvention musterSubvention = .ja ∧
    voraussetzungenSubvention { musterSubvention with klassenschuelerzahl := 19 } = .nein := by
  decide

/-- Lit c: Nehmen die Aufnahmsbedingungen über die öffentlichen hinaus Schüler aus, sind die Voraussetzungen nicht erfüllt. -/
theorem aufnahme_nicht_nur_oeffentlich :
    voraussetzungenSubvention { musterSubvention with nurOeffentlicheAufnahme := false } = .nein := by
  decide

end AustrianLawLean.PrivSchG.Oeffentlichkeitsrecht
