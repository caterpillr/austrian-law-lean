import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum

/-!
# Nationalratswahl: Wählbarkeit und Landeswahlvorschlag (§§ 41 bis 43 und 46 bis 50 NRWO 1992)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Gesetzesnummer `10001199`): § 41 (`NOR40254279`), § 42
(`NOR40250836`), § 43 (`NOR40250837`), § 46 (`NOR40202836`), § 47 (`NOR40148869`), § 48 (`NOR40152575`), § 49
(`NOR40250838`), § 50 (`NOR40148872`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 42 Abs 2 NRWO 1992: „(2) Der Landeswahlvorschlag muss von wenigstens drei Mitgliedern des Nationalrates
unterschrieben oder von Personen, die am Stichtag in einer Gemeinde des Landeswahlkreises in der Wählerevidenz
eingetragen und wahlberechtigt (§ 21 Abs. 1) waren, unterstützt sein, und zwar in den Landeswahlkreisen Burgenland und
Vorarlberg von je 100, in den Landeswahlkreisen Kärnten, Salzburg und Tirol von je 200, in den Landeswahlkreisen
Oberösterreich und Steiermark von je 400 und in den Landeswahlkreisen Niederösterreich und Wien von je 500 Personen.“

§ 43 Abs 4 NRWO 1992: „Die wahlwerbenden Parteien haben an den Bund einen Beitrag für die Kosten der Herstellung der
amtlichen Stimmzettel für die Regionalwahlkreise des Landeswahlkreises in der Höhe von 435 Euro zu leisten.“

§ 46 Abs 1 NRWO 1992: „Die Landeswahlbehörde hat, wenn ein Wahlberechtigter mehrere Landeswahlvorschläge unterstützt
hat, dessen Unterstützung für den als ersten eingelangten Wahlvorschlag als gültig anzuerkennen.“

§ 47 NRWO 1992: „Wenn ein Bewerber verzichtet, stirbt, die Wählbarkeit verliert, wegen Mangels der Wählbarkeit oder
der schriftlichen Erklärung (§ 43 Abs. 2) gestrichen wird, so kann die Partei ihre jeweilige Landesparteiliste oder
Regionalparteiliste durch Nennung eines anderen Bewerbers ergänzen oder die fehlende Erklärung nachbringen.“

## Geltungsbeginn

§§ 42 und 43 gelten in der heutigen Fassung ab 1. Jänner 2024 (§ 129 Abs 14), die §§ 46 bis 50 im Wortlaut seit 2013
bzw. 2018; die Funktionen mit Wahltag geben vor dem 1. Jänner 2024 `none` (`erklaerungsfrist` rechnet nur eine Tageszahl und
kennt keine Geltungsgrenze). Die Voraussetzungen der Wählbarkeit bestimmen sich nach dem Stichtag (§ 1 Abs 2), deshalb ist `am` bei
`ausschlussWaehlbarkeit` der Stichtag, nicht der Wahltag; das 18. Lebensjahr zählt am Wahltag. Z 3 (§§ 304 bis 307b
StGB) gilt ab 1. September 2023 (§ 129 Abs 16); dass es dann auch ältere Taten erfasst, ist eine Lesart.
§ 41 Abs 1 und 2 in der Fassung
BGBl. I Nr. 41/2016 ist nach § 129 Abs 9 nur auf nach dem 31. Dezember 2016 begangene Taten anzuwenden; für frühere
Taten gibt `ausschlussWaehlbarkeit` `none` (die frühere Fassung ist nicht modelliert).

## Fristen

Nach § 123 Abs 1 verschieben Sonn- und Feiertage kein Fristende. Die 17-Uhr-Fristen lassen die Minute 17:00 offen
(Issue #766 zum Bundespräsidentenwahlgesetz).

## Rechtsprechung

* **VfGH 26. 2. 2025, WI6/2024** (`ECLI:AT:VFGH:2025:WI6.2024`): Wahlvorschläge ohne die je Landeswahlkreis
  erforderlichen Unterstützungserklärungen wurden »zu Recht zurückgewiesen und nicht veröffentlicht«; gegen
  Unterstützungserklärungen und Kostenbeitrag bestehen nach ständiger Rechtsprechung keine verfassungsrechtlichen
  Bedenken.
* **VfGH 6. 3. 2018, WI4/2017** (`ECLI:AT:VFGH:2018:WI4.2017`): Parteibezeichnungen sind als unteilbares Ganzes zu
  beurteilen (§ 43 Abs 1; Verwechslungsfähigkeit ist nicht modelliert).
* Abfragen im VfGH zu „NRWO §41“ (0 Rechtssätze), §§ 42, 43, 46, 48, 49 (7, 3, 2, 2, 2), 25. 12. 2026. Die Treffer
  zu §§ 48 und 49 betreffen frühere Wahlordnungen oder die Reihung der Liste.

## Befunde

* **Die Zahl der Unterstützer hängt am Land, nicht an der Zahl der Mandate:** Niederösterreich und Wien brauchen das
  Fünffache von Burgenland und Vorarlberg. Drei Abgeordnete ersetzen die Unterstützungen überall.
* **Ob für jemanden, der wegen einer Doppelkandidatur gestrichen wird (§ 48), bis zum Fristende ein Ergänzungsvorschlag
  möglich ist, ist offen:** § 47 zählt die Anlässe auf, die Streichung nach § 48 nennt er nicht. Nach dem 55. Tag ist es
  für keinen Anlass mehr möglich.

## Auslegung

* **§ 43 Abs 4:** Ordnungsgemäß erlegt ist der Kostenbeitrag nur bar und gleichzeitig mit dem Vorschlag (Satz 2). Die Folge
  ‚gilt als nicht eingebracht‘ knüpft der Text ausdrücklich nur an das Nichterlegen (Satz 3). Dass auch eine unbare oder
  nachträgliche Zahlung als nicht erlegt gilt, ist eine Lesart (`beitragErlegt`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 43 Abs 1 Z 2: „höchstens zwölf oder doppelt so vielen Bewerbern“. Ob die größere oder die kleinere Zahl gilt,
  sagt der Text nicht; `regionallisteNachStreichung` gibt über der kleineren Grenze `none`, wenn die beiden verschieden
  sind.

## Nicht modelliert

* Die Form der Unterstützungserklärung nach Anlage 4 und die Pflichten der Gemeinde (§ 42 Abs 3 und 4) außer den
  Voraussetzungen der Bestätigung; die Unterschrift des zustellungsbevollmächtigten Vertreters und der Inhalt der
  Listen (§ 43 Abs 1 Z 1 und 3, Abs 2 und 3); § 45.
* § 44 (unterscheidende Parteibezeichnung, mit eigenen Regeln zu zehn Jahren und zur Nichteinbringung) und § 45
  (Vertreter, Unterschrift von mehr als der Hälfte der Bewerber), § 49 außer der Streichung überzähliger Bewerber,
  § 106 (Bundeswahlvorschlag, siehe `NRWO.Bundeswahlvorschlag`).
* Die Strafregisterauskunft.
* @nicht-modelliert 10001199/p42/abs4: Pflicht der Gemeinde, die Bestätigung unverzüglich und gebührenfrei auszustellen und Vermerke zu löschen; Verfahren der Gemeinde.
* @nicht-modelliert 10001199/p42/abs1/satz2: Eingangsvermerk des Landeswahlleiters.
* @nicht-modelliert 10001199/p42/abs2/satz2: Anschluss der Unterstützungserklärungen nach Muster Anlage 4.
* @nicht-modelliert 10001199/p43/abs1/satz1: Einleitungssatz der Aufzählung; gerechnet sind die Z 1 und 2.
* @nicht-modelliert 10001199/p43/abs1/z3: Bezeichnung des zustellungsbevollmächtigten Vertreters.
* @nicht-modelliert 10001199/p46/abs1/satz1: Prüfpflicht der Behörde; die erforderliche Zahl rechnet `genuegendUnterstuetzt`.
* @nicht-modelliert 10001199/p46/abs1/satz2: Elektronische Erfassung der Wahlwerber durch den Landeswahlleiter.
* @nicht-modelliert 10001199/p46/abs3/satz4: Verständigung des Vertreters über die Streichung.
* @nicht-modelliert 10001199/p49/abs1/satz1: Abschluss der Wahlvorschläge durch die Behörde bis zum 52. Tag.
* @nicht-modelliert 10001199/p49/abs1/satz3: Veröffentlichung und Kenntnisgabe an die Bundeswahlbehörde.
* @nicht-modelliert 10001199/p43/abs2: Schriftliche Zustimmung jedes Bewerbers; ihr Fehlen ist Eingabe von `bewerberStreichen`.
* @nicht-modelliert 10001199/p43/abs3: Übermittlung von Abschriften zwischen den Wahlbehörden.
* @nicht-modelliert 10001199/p48/abs2: Doppelkandidatur in zwei Landeswahlkreisen: Einvernehmen der Behörden, sonst Entscheidung der Bundeswahlbehörde; keine Regel, nach der sie zu entscheiden ist.
* @nicht-modelliert 10001199/p49/abs2: Mängel nach der Veröffentlichung berühren die Gültigkeit nicht: keine Rechenregel hier.
* @nicht-modelliert 10001199/p49/abs3: Reihung der im Nationalrat vertretenen Parteien.
* @nicht-modelliert 10001199/p49/abs4: Reihung der übrigen Parteien.
* @nicht-modelliert 10001199/p49/abs5: Listennummern.
* @nicht-modelliert 10001199/p49/abs6: Form der Veröffentlichung.
* @nicht-modelliert 10001199/p49/abs7: Druckbild.
* @nicht-modelliert 10001199/p49/abs8: Aufstellungen und Abdrucke für die Behörden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41 bis 43, 46 bis 50 NRWO 1992: Wählbarkeit und Landeswahlvorschlag | `nrwo_frist_grenzen`, `nrwo_ausschluss_grenzen`

namespace AustrianLawLean.NRWO.Wahlvorschlag

open AustrianLawLean.Grundlagen (Bundesland Datum)

/-- Geltung der heutigen Fassungen der §§ 42 und 43: 1. Jänner 2024, als Tageszahl. -/
def geltungsbeginn : Nat := AVG.Fristen.tagNr 2024 1 1

/-! ## Wählbarkeit (§ 41) -/

/-- Eine rechtskräftige Verurteilung eines inländischen Gerichts. -/
structure Verurteilung where
  /-- Vorsätzliche, von Amts wegen zu verfolgende Tat. -/
  vorsatzOffizialdelikt : Bool
  /-- Dauer der Freiheitsstrafe in Monaten. -/
  monate : Nat
  /-- Zur Gänze bedingt nachgesehen. -/
  bedingt : Bool
  /-- Nur ein Teil bedingt nachgesehen (teilbedingt). -/
  teilbedingt : Bool
  /-- Auch oder ausschließlich wegen §§ 304 bis 307b StGB. -/
  korruption : Bool
  /-- § 41 Abs 2 Satz 1: Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen (etwa nach § 5 Z 10 JGG). -/
  rechtsfolgenAusgeschlossen : Bool
  /-- Tag der Tat. -/
  tat : Datum
  /-- Tag, an dem die Verurteilung rechtskräftig wurde. -/
  rechtskraft : Datum
  /-- § 41 Abs 1 letzter Satz: Beginn der sechs Monate: Vollstreckung der Strafe, bei Vorhaft oder gänzlich
      bedingter Nachsicht die Rechtskraft. `none`, solange sie nicht begonnen hat. -/
  fristbeginn : Option Datum
  /-- § 41 Abs 2 Satz 2: Rechtskraft des Beschlusses, mit dem die bedingte Nachsicht widerrufen wurde. -/
  widerruf : Option Datum
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Z 1 bis 3: ob die Strafe die Schwelle erreicht. `z3` sagt, ob Z 3 am Stichtag schon gilt. Alle drei
    Ziffern verlangen mehr als sechs Monate. `none` bei teilbedingter Strafe darüber, die Z 1 und 2 nicht eindeutig
    erfassen. Bei teilbedingter Strafe auch dann `none`, wenn jede Lesart zum selben Ergebnis käme (der unbedingte Teil ist nicht Eingabe). -/
def schwelleErreicht (z3 : Bool) (v : Verurteilung) : Option Bool :=
  if v.monate ≤ 6 then some false
  else if z3 && v.korruption then some true
  else if v.teilbedingt then none
  else if v.bedingt then some (decide (12 < v.monate))
  else some true

/-- Erste Tat, auf die die heutige Fassung des § 41 anzuwenden ist: nach dem 31. Dezember 2016. -/
def neuesRecht : Datum := ⟨2017, 1, 1⟩

/-- Inkrafttreten der Z 3 (§ 129 Abs 16). -/
def korruptionAb : Datum := ⟨2023, 9, 1⟩

/-- Ob seit dem Beginn der sechs Monate der Ausschluss noch besteht; der Tag sechs Monate danach ist offen. -/
def nochAusgeschlossen (fristbeginn : Option Datum) (am : Datum) : Option Bool :=
  match fristbeginn with
  | none => some true
  | some b =>
    let ende := Datum.plusMonate b 6
    if Datum.lt am ende then some true else if am = ende then none else some false

/-- § 41 Abs 1 und 2: ob der Verurteilte am Stichtag `am` von der Wählbarkeit ausgeschlossen ist. Wurde die bedingte
    Nachsicht bis dahin widerrufen, gilt die Strafe ab mehr als sechs Monaten als Ausschlussgrund; darunter ist offen,
    welcher Ausschluss eintreten soll. `none` außerdem: Tat vor 2017, teilbedingte Strafe über sechs Monate ohne
    Korruptionsdelikt, oder `am` ist der Tag sechs Monate nach Fristbeginn. Vor der Rechtskraft besteht kein Ausschluss. Nach einem Widerruf zählt nur ein Fristbeginn am Tag des Widerrufs oder danach (der frühere, aus der bedingten Nachsicht, ist überholt).
    @key 10001199/p41/abs1
    @key 10001199/p41/abs2 -/
def ausschlussWaehlbarkeit (v : Verurteilung) (am : Datum) : Option Bool :=
  if Datum.lt v.tat neuesRecht then none
  else if !v.vorsatzOffizialdelikt || v.rechtsfolgenAusgeschlossen then some false
  else if Datum.lt am v.rechtskraft then some false
  else if (v.bedingt || v.teilbedingt) && (v.widerruf.map fun w => Datum.le w am) == some true then
    if 6 < v.monate then
      nochAusgeschlossen (v.fristbeginn.filter fun b => (v.widerruf.map fun w => Datum.le w b) == some true) am
    else none
  else match schwelleErreicht (Datum.le korruptionAb am) v with
    | none => none
    | some false => some false
    | some true => nochAusgeschlossen v.fristbeginn am

/-- § 41 Abs 1 Satz 1: Staatsbürgerschaft am Stichtag, 18 Jahre am Tag der Wahl, kein Ausschluss. -/
def waehlbar (staatsbuergerAmStichtag : Bool) (alterAmWahltag : Nat) (ausgeschlossen : Option Bool) : Option Bool :=
  if !staatsbuergerAmStichtag || alterAmWahltag < 18 then some false
  else ausgeschlossen.map (!·)

/-! ## Unterstützung und Einbringung (§§ 42, 46) -/

/-- § 42 Abs 2: erforderliche Unterstützungen je Landeswahlkreis.
    @key 10001199/p42/abs2/satz1 -/
def erforderlich : Bundesland → Nat
  | .burgenland | .vorarlberg => 100
  | .kaernten | .salzburg | .tirol => 200
  | .oberoesterreich | .steiermark => 400
  | .niederoesterreich | .wien => 500

/-- § 42 Abs 2 und § 46 Abs 1: drei Mitglieder des Nationalrates oder die Unterstützungen. -/
def genuegendUnterstuetzt (land : Bundesland) (abgeordnete unterstuetzungen : Nat) : Bool :=
  decide (3 ≤ abgeordnete) || decide (erforderlich land ≤ unterstuetzungen)

/-- Was für die Bestätigung der Gemeinde nach § 42 Abs 3 vorliegen muss. -/
structure Erklaerung where
  persoenlichErschienen : Bool
  lichtbildausweis : Bool
  /-- Vornamen, Familienname, Geburtsdatum, Wohnort und Partei angegeben. -/
  angabenVollstaendig : Bool
  vorDerBehoerdeUnterschrieben : Bool
  /-- Am Stichtag in der Wählerevidenz eingetragen und wahlberechtigt. -/
  wahlberechtigt : Bool
  /-- Für diese Person wurde zu dieser Wahl noch keine Unterstützungserklärung bestätigt (§ 42 Abs 4). -/
  nochKeineBestaetigung : Bool
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Die Gemeinde bestätigt nur, wenn alles vorliegt.
    @key 10001199/p42/abs3
    @key 10001199/p42/abs4/satz2 -/
def bestaetigt (e : Erklaerung) : Bool :=
  e.persoenlichErschienen && e.lichtbildausweis && e.angabenVollstaendig && e.vorDerBehoerdeUnterschrieben &&
    e.wahlberechtigt && e.nochKeineBestaetigung

/-- § 46 Abs 1: Von den Wahlvorschlägen, die dieselbe Person unterstützt hat, zählt nur der zuerst eingelangte.
    `eingelangt`: Eingangszeitpunkte (Minuten) der unterstützten Vorschläge; Ergebnis: Index, für den die
    Unterstützung gilt. `none` ohne Vorschlag und bei gleichzeitigem Einlangen der ersten (nicht geregelt).
    @key 10001199/p46/abs1/satz3-4 -/
def unterstuetzungZaehltFuer (eingelangt : List Nat) : Option Nat :=
  match eingelangt.min? with
  | none => none
  | some m => if eingelangt.count m = 1 then some (eingelangt.idxOf m) else none

/-- § 46 Abs 2: Eine Zurückziehung nach dem Einlangen des Vorschlags wirkt nur bei glaubhaft gemachtem Irrtum,
    arglistiger Täuschung oder Drohung, spätestens am 55. Tag vor dem Wahltag.
    @key 10001199/p46/abs2 -/
def zurueckziehungWirkt (wahltag tag : Nat) (irrtumOderZwang : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else some (irrtumOderZwang && decide (tag + 55 ≤ wahltag))

/-- „Bis 17 Uhr“ am Tag `frist` (Minuten seit Mitternacht): davor ja, danach nein, 17:00 offen. -/
def bis17 (frist tag minute : Nat) : Option Bool :=
  if tag < frist then some true
  else if frist < tag then some false
  else if minute < 1020 then some true
  else if 1020 < minute then some false
  else none

/-- § 42 Abs 1: Vorlage spätestens am 58. Tag vor dem Wahltag bis 17 Uhr; Verbesserungen ebenso.
    @key 10001199/p42/abs1/satz1
    @key 10001199/p42/abs1/satz3 -/
def einbringungRechtzeitig (wahltag tag minute : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none else bis17 (wahltag - 58) tag minute

/-- § 43 Abs 4: Der Beitrag von 435 Euro, in Cent. -/
def kostenbeitragCent : Nat := 43500

/-- § 43 Abs 4 Satz 2 und 3: Ist der Beitrag gleichzeitig mit dem Vorschlag bar und in voller Höhe erlegt? Ohne Erlag gilt
    der Vorschlag als nicht eingebracht; dass das auch bei unbarer oder späterer Zahlung gilt, ist eine Lesart (Kopf).
    @key 10001199/p43/abs4 -/
def beitragErlegt (betragCent : Nat) (bar gleichzeitig : Bool) : Bool :=
  decide (kostenbeitragCent ≤ betragCent) && bar && gleichzeitig

/-- § 43 Abs 1 Z 1: Hat die Kurzbezeichnung höchstens fünf Buchstaben? Nur diese Voraussetzung; ob sie „ein Wort ergeben
    können“, ist nicht geprüft.
    @key 10001199/p43/abs1/z1 -/
def kurzbezeichnungHoechstensFuenf (buchstaben : Nat) : Bool := decide (buchstaben ≤ 5)

/-- § 43 Abs 1 Z 2 und § 49 Abs 1 Satz 2: Überzählige Bewerber der Landesparteiliste werden gestrichen (die Liste
    wird nicht zurückgewiesen); Ergebnis: Zahl der verbleibenden Bewerber.
    @key 10001199/p43/abs1/z2
    @key 10001199/p49/abs1/satz2 -/
def landeslisteNachStreichung (bewerber mandate : Nat) : Nat := min bewerber (2 * mandate)

/-- Dasselbe für eine Regionalparteiliste, „höchstens zwölf oder doppelt so vielen“: Bis zur kleineren Grenze bleiben
    alle; sind beide Grenzen gleich, wird darauf gekürzt; sonst ist über der kleineren Grenze offen. -/
def regionallisteNachStreichung (bewerber mandate : Nat) : Option Nat :=
  if bewerber ≤ min 12 (2 * mandate) then some bewerber
  else if 2 * mandate = 12 then some 12
  else none

/-- Ergebnis der Prüfung nach § 46 Abs 3. -/
inductive Pruefung where
  /-- Spätestens am 52. Tag vor dem Wahltag zurückzuweisen. -/
  | zurueckweisen
  /-- Zugelassen; mangelhafte Regionalparteilisten gelten als nicht eingebracht. -/
  | zulassenOhneRegionallisten
  | zulassen
  /-- Ohne den Beitrag gilt der Vorschlag als nicht eingebracht (§ 43 Abs 4). -/
  | nichtEingebracht
  deriving DecidableEq, Repr

/-- § 46 Abs 3: Fehlende Unterstützung oder Mängel außerhalb der Regionallisten führen zur
    Zurückweisung; ohne Beitrag gilt der Vorschlag nach § 43 Abs 4 als nicht eingebracht. Mangelhafte Regionallisten gelten als nicht eingebracht. Bleibt keine Regionalliste übrig, ist offen
    (`none`): § 43 Abs 1 Z 2 verlangt „zumindest eine“, § 46 Abs 3 nimmt die Regionallisten aber von der
    Zurückweisung aus.
    @key 10001199/p46/abs3/satz1-2 -/
def pruefe (unterstuetzt sonstigeVoraussetzungen beitrag : Bool) (regionallisten mangelhafte : Nat) : Option Pruefung :=
  if !beitrag then some .nichtEingebracht
  else if !unterstuetzt || !sonstigeVoraussetzungen then some .zurueckweisen
  else if regionallisten ≤ mangelhafte then none
  else if mangelhafte = 0 then some .zulassen else some .zulassenOhneRegionallisten

/-- § 46 Abs 3 Satz 3: Bewerber, die nicht wählbar sind oder deren Zustimmung fehlt, werden gestrichen.
    @key 10001199/p46/abs3/satz3 -/
def bewerberStreichen (waehlbar zustimmungVorliegt : Bool) : Bool := !waehlbar || !zustimmungVorliegt

/-! ## Ergänzung, Doppelkandidatur, Zurückziehung (§§ 47, 48, 50) -/

/-- Warum ein Bewerber wegfällt. -/
inductive Anlass where
  | verzicht | tod | waehlbarkeitVerloren | nichtWaehlbar | erklaerungFehlt
  /-- Streichung wegen Kandidatur auf mehreren Vorschlägen (§ 48); § 47 nennt sie nicht. -/
  | doppelkandidatur
  deriving DecidableEq, Repr

/-- § 47: ob ein Ergänzungsvorschlag (oder das Nachbringen der Erklärung) möglich ist, rechtzeitig bis zum 55. Tag
    vor dem Wahltag, 17 Uhr. Nach Fristablauf nein, für jeden Anlass. `none` in der Minute 17:00, vor 2024 und, solange die
    Frist läuft, nach einer Streichung wegen Doppelkandidatur, zu der § 47 schweigt.
    @key 10001199/p47 -/
def ergaenzung (wahltag : Nat) (anlass : Anlass) (tag minute : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else match bis17 (wahltag - 55) tag minute with
    | some false => some false
    | r => if anlass = .doppelkandidatur then none else r

/-- § 48 Abs 1 Satz 1: Frist für die Erklärung: acht Tage ab der Aufforderung, spätestens am 55. Tag vor dem
    Wahltag.
    @key 10001199/p48/abs1/satz1 -/
def erklaerungsfrist (wahltag aufgefordert : Nat) : Nat := min (aufgefordert + 8) (wahltag - 55)

/-- § 48 Abs 1 Satz 2 und 3: Auf welchem Vorschlag der Wahlwerber bleibt. `gewaehlt`: seine rechtzeitige Wahl
    (Index), sonst `none`; `eingelangt`: Eingangszeiten der Vorschläge mit seinem Namen.
    @key 10001199/p48/abs1/satz2-3 -/
def verbleibt (gewaehlt : Option Nat) (eingelangt : List Nat) : Option Nat :=
  match gewaehlt with
  | some i => some i
  | none => unterstuetzungZaehltFuer eingelangt

/-- § 50 Abs 1: Zurückziehung des Vorschlags: schriftlich bis zum 55. Tag, 17 Uhr, gezeichnet von den drei
    Abgeordneten oder der Hälfte der Unterstützer. `abgeordnete`: Zahl der unterschreibenden Abgeordneten, die den
    Vorschlag unterschrieben hatten; `unterzeichner` von `unterstuetzer`.
    @key 10001199/p50/abs1 -/
def zurueckziehung (wahltag tag minute abgeordnete unterzeichner unterstuetzer : Nat) (schriftlich : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else if schriftlich && (3 ≤ abgeordnete || (0 < unterstuetzer && unterstuetzer ≤ 2 * unterzeichner)) then
    bis17 (wahltag - 55) tag minute
  else some false

/-- § 50 Abs 2 und 3: Verzichten alle Bewerber der Landesparteiliste schriftlich bis zum 55. Tag vor dem Wahltag,
    gilt der Vorschlag als zurückgezogen; verzichten so nur alle einer Regionalliste, nur diese. Ergebnis: (Vorschlag,
    Regionalliste). `tag`: Tag des letzten Verzichts. `none` vor 2024. (Ausgewiesen: folgt aus der Definition.)
    @key 10001199/p50/abs2
    @key 10001199/p50/abs3 -/
def zurueckgezogenDurchVerzicht (wahltag tag : Nat) (schriftlich alleLandesliste alleRegionalliste : Bool) :
    Option (Bool × Bool) :=
  if wahltag < geltungsbeginn then none
  else
    let wirksam := schriftlich && decide (tag + 55 ≤ wahltag)
    some (wirksam && alleLandesliste, wirksam && (alleLandesliste || alleRegionalliste))

/-! ## Sätze -/

/-- Ausgewiesen: folgt aus der Definition. -/
theorem unterstuetzung_stufen :
    erforderlich .burgenland = 100 ∧ erforderlich .tirol = 200 ∧ erforderlich .steiermark = 400 ∧
    erforderlich .wien = 500 ∧ erforderlich .wien = 5 * erforderlich .vorarlberg := by decide

/-- Ausgewiesen: folgt aus der Definition. -/
theorem drei_abgeordnete_genuegen (land : Bundesland) (n u : Nat) (h : 3 ≤ n) :
    genuegendUnterstuetzt land n u = true := by
  unfold genuegendUnterstuetzt
  simp [h]

example : genuegendUnterstuetzt .wien 3 0 = true := drei_abgeordnete_genuegen _ _ _ (by decide)

theorem nrwo_unterstuetzung_grenze :
    genuegendUnterstuetzt .wien 2 500 = true ∧ genuegendUnterstuetzt .wien 2 499 = false ∧
    genuegendUnterstuetzt .burgenland 0 100 = true ∧ genuegendUnterstuetzt .burgenland 0 99 = false := by decide

theorem bestaetigung_faelle :
    bestaetigt ⟨true, true, true, true, true, true⟩ = true ∧ bestaetigt ⟨false, true, true, true, true, true⟩ = false ∧
    bestaetigt ⟨true, false, true, true, true, true⟩ = false ∧ bestaetigt ⟨true, true, false, true, true, true⟩ = false ∧
    bestaetigt ⟨true, true, true, false, true, true⟩ = false ∧ bestaetigt ⟨true, true, true, true, false, true⟩ = false ∧
    bestaetigt ⟨true, true, true, true, true, false⟩ = false := by
  decide

theorem unterstuetzung_erster :
    unterstuetzungZaehltFuer [30, 10, 20] = some 1 ∧ unterstuetzungZaehltFuer [] = none ∧
    unterstuetzungZaehltFuer [10, 10] = none ∧ verbleibt none [30, 10] = some 1 ∧
    verbleibt (some 0) [30, 10] = some 0 := by decide

/-- Ein Wahltag nach 2024 für die Beispiele: 29. September 2024. -/
def beispielWahltag : Nat := AVG.Fristen.tagNr 2024 9 29

/-- § 42 Abs 1, § 47 und § 50 an den Fristgrenzen: 58. Tag bzw. 55. Tag, 17 Uhr. -/
theorem nrwo_frist_grenzen :
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 58) 1019 = some true ∧
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 58) 1020 = none ∧
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 57) 0 = some false ∧
    ergaenzung beispielWahltag .tod (beispielWahltag - 55) 1019 = some true ∧
    ergaenzung beispielWahltag .tod (beispielWahltag - 54) 0 = some false ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 55) true = some true ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 54) true = some false ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 55) false = some false ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 3 0 0 true = some true ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 2 250 500 true = some true ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 2 249 500 true = some false ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 3 0 0 false = some false ∧
    einbringungRechtzeitig (geltungsbeginn - 1) 0 0 = none := by decide

/-- § 47 zählt die Anlässe auf; die Streichung wegen Doppelkandidatur ist nicht darunter: Bis zum Fristende ist offen, ob
    ergänzt werden kann, danach steht nein fest. Am 55. Tag, davor und danach. -/
theorem nrwo_ergaenzung_nach_doppelkandidatur :
    ergaenzung beispielWahltag .doppelkandidatur (beispielWahltag - 56) 0 = none ∧
    ergaenzung beispielWahltag .doppelkandidatur (beispielWahltag - 55) 1019 = none ∧
    ergaenzung beispielWahltag .doppelkandidatur (beispielWahltag - 55) 1021 = some false ∧
    ergaenzung beispielWahltag .doppelkandidatur (beispielWahltag - 54) 0 = some false ∧
    ergaenzung beispielWahltag .tod (beispielWahltag - 55) 1019 = some true := by decide

/-- Beispiele: Am ersten Tag des Geltungsbeginns wird gerechnet, für eine Wahl davor nicht. -/
example : ergaenzung geltungsbeginn .tod (geltungsbeginn - 60) 0 = some true ∧
    ergaenzung (geltungsbeginn - 1) .tod (geltungsbeginn - 61) 0 = none := by decide +kernel

theorem erklaerungsfrist_faelle :
    erklaerungsfrist 1000 900 = 908 ∧ erklaerungsfrist 1000 940 = 945 := by decide

theorem beitrag_faelle :
    beitragErlegt 43500 true true = true ∧ beitragErlegt 43499 true true = false ∧
    beitragErlegt 43500 false true = false ∧ beitragErlegt 43500 true false = false := by decide

theorem listen_faelle :
    kurzbezeichnungHoechstensFuenf 5 = true ∧ kurzbezeichnungHoechstensFuenf 6 = false ∧
    landeslisteNachStreichung 72 36 = 72 ∧ landeslisteNachStreichung 73 36 = 72 ∧
    regionallisteNachStreichung 8 4 = some 8 ∧ regionallisteNachStreichung 9 4 = none ∧
    regionallisteNachStreichung 13 6 = some 12 ∧ regionallisteNachStreichung 13 8 = none ∧
    regionallisteNachStreichung 12 8 = some 12 := by decide

theorem nrwo_pruefung_faelle :
    pruefe false true true 1 0 = some .zurueckweisen ∧ pruefe true false true 1 0 = some .zurueckweisen ∧
    pruefe true true false 1 0 = some .nichtEingebracht ∧ pruefe true true true 2 1 = some .zulassenOhneRegionallisten ∧
    pruefe true true true 2 0 = some .zulassen ∧ pruefe true true true 1 1 = none ∧
    pruefe true true true 0 0 = none ∧ bewerberStreichen true true = false ∧
    bewerberStreichen false true = true ∧ bewerberStreichen true false = true ∧
    zurueckgezogenDurchVerzicht beispielWahltag (beispielWahltag - 55) true false true = some (false, true) ∧
    zurueckgezogenDurchVerzicht beispielWahltag (beispielWahltag - 55) true true false = some (true, true) ∧
    zurueckgezogenDurchVerzicht beispielWahltag (beispielWahltag - 54) true true true = some (false, false) ∧
    zurueckgezogenDurchVerzicht beispielWahltag (beispielWahltag - 55) false true true = some (false, false) := by
  decide

/-- Eine Verurteilung zu sieben Monaten unbedingt wegen einer Tat 2020, Strafe vollstreckt am 1. März 2024. -/
def beispielUrteil : Verurteilung :=
  { vorsatzOffizialdelikt := true, monate := 7, bedingt := false, teilbedingt := false, korruption := false,
    rechtsfolgenAusgeschlossen := false, tat := ⟨2020, 1, 1⟩, rechtskraft := ⟨2021, 1, 1⟩, fristbeginn := some ⟨2024, 3, 1⟩, widerruf := none }

/-- Neun Monate bedingt, Rechtskraft 2021, Frist ab 2022, Nachsicht 2024 widerrufen. -/
def beispielWiderruf : Verurteilung :=
  { vorsatzOffizialdelikt := true, monate := 9, bedingt := true, teilbedingt := false, korruption := false,
    rechtsfolgenAusgeschlossen := false, tat := ⟨2020, 1, 1⟩, rechtskraft := ⟨2021, 1, 1⟩,
    fristbeginn := some ⟨2022, 3, 1⟩, widerruf := some ⟨2024, 1, 1⟩ }

/-- § 41: sechs Monate nach der Vollstreckung endet der Ausschluss; der Tag selbst bleibt offen. Sechs Monate
    Freiheitsstrafe genügen nicht, ebenso zwölf bedingte; sieben Monate teilbedingt ohne Korruption sind offen. -/
theorem nrwo_ausschluss_grenzen :
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 8, 31⟩ = some true ∧
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 1⟩ = none ∧
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 2⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 6 } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 12, bedingt := true } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 13, bedingt := true } ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with teilbedingt := true } ⟨2024, 4, 1⟩ = none ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, korruption := true } ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with rechtsfolgenAusgeschlossen := true } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with vorsatzOffizialdelikt := false } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with tat := ⟨2016, 12, 31⟩ } ⟨2024, 4, 1⟩ = none ∧
    ausschlussWaehlbarkeit { beispielUrteil with fristbeginn := none } ⟨2030, 1, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, korruption := true } ⟨2023, 8, 31⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with teilbedingt := true, monate := 6 } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, monate := 9 } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, monate := 9, widerruf := some ⟨2024, 1, 1⟩ }
      ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, monate := 6, widerruf := some ⟨2024, 1, 1⟩ }
      ⟨2024, 4, 1⟩ = none ∧
    ausschlussWaehlbarkeit beispielWiderruf ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielWiderruf with fristbeginn := some ⟨2024, 1, 1⟩ } ⟨2024, 7, 2⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielWiderruf with fristbeginn := some ⟨2023, 12, 31⟩ } ⟨2024, 7, 2⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with rechtskraft := ⟨2024, 8, 1⟩ } ⟨2024, 7, 9⟩ = some false := by decide

theorem waehlbar_faelle :
    waehlbar true 18 (some false) = some true ∧ waehlbar true 17 (some false) = some false ∧
    waehlbar false 40 (some false) = some false ∧ waehlbar true 40 (some true) = some false ∧
    waehlbar true 40 none = none ∧ waehlbar true 17 none = some false := by decide

end AustrianLawLean.NRWO.Wahlvorschlag
