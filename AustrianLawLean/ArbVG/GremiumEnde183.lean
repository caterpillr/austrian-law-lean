import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Wahlanfechtung59

/-!
# Verhandlungsgremium: Beschlüsse, Dauer, Mitgliedschaft, Kosten (§§ 183 bis 188 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 183 (`NOR12112298`), § 184 (`NOR12112299`), § 185 (`NOR12112300`), § 186 (`NOR40123117`), § 187 (`NOR12112302`), § 188 (`NOR40123118`).

Zitate:
* **§ 183 ArbVG:**
  * § 183 Abs 1: „Das besondere Verhandlungsgremium ist beschlußfähig, wenn mindestens die Hälfte der Mitglieder anwesend ist.“
  * § 183 Abs 2: „Die Beschlüsse werden, soweit in diesem Bundesgesetz keine strengeren Erfordernisse festgesetzt sind, mit einfacher Mehrheit der abgegebenen Stimmen gefaßt.“
* **§ 184 ArbVG:**
  * § 184 Abs 1: „Die Tätigkeitsdauer des besonderen Verhandlungsgremiums beginnt mit dem Tage der Konstituierung.“
  * § 184 Abs 2 Satz 1: „Die Tätigkeitsdauer des besonderen Verhandlungsgremiums endet“
  * § 184 Abs 2 Z 1: „wenn das Unternehmen bzw. die Unternehmensgruppe die Voraussetzungen des § 171 Abs. 1 nicht mehr erfüllt;“
  * § 184 Abs 2 Z 2: „wenn das besondere Verhandlungsgremium einen Beschluß gemäß § 188 Abs. 1 faßt;“
  * § 184 Abs 2 Z 3: „wenn das Gericht die Errichtung (§ 177 Abs. 1) für ungültig erklärt; die Klage ist spätestens einen Monat nach Konstituierung des besonderen Verhandlungsgremiums einzubringen;“
  * § 184 Abs 2 Z 4: „mit dem Abschluß einer Vereinbarung gemäß den §§ 189 oder 190, sofern in der Vereinbarung nichts anderes bestimmt wird;“
  * § 184 Abs 2 Z 5: „in den Fällen des § 191 Abs. 1 Z 1 bis 3.“
* **§ 185 ArbVG:**
  * § 185 Abs 1: „Die Mitgliedschaft zum besonderen Verhandlungsgremium beginnt mit der Bekanntgabe des Entsendungsbeschlusses (§ 180 Abs. 4).“
  * § 185 Abs 2 Satz 1: „Die Mitgliedschaft zum besonderen Verhandlungsgremium endet, wenn“
  * § 185 Abs 2 Z 1: „die Tätigkeitsdauer des besonderen Verhandlungsgremiums endet;“
  * § 185 Abs 2 Z 2: „die Mitgliedschaft zum Betriebsrat bzw. die Tätigkeit bei der zuständigen freiwilligen Berufsvereinigung oder gesetzlichen Interessenvertretung der Arbeitnehmer endet;“
  * § 185 Abs 2 Z 3: „das Mitglied zurücktritt;“
  * § 185 Abs 2 Z 4: „das Organ der Arbeitnehmerschaft, das das Mitglied in das besondere Verhandlungsgremium entsendet hat, dieses abberuft;“
  * § 185 Abs 2 Z 5: „der Betrieb bzw. das Unternehmen, dem das Mitglied angehört, aus dem Unternehmen bzw. der Unternehmensgruppe ausscheidet;“
  * § 185 Abs 2 Z 6: „wenn das Gericht den Entsendungsbeschluß (§ 179 Abs. 1) für ungültig erklärt; die Klage ist spätestens einen Monat nach Konstituierung des besonderen Verhandlungsgremiums einzubringen.“
  * § 185 Abs 3: „In den Fällen des Abs. 2 Z 2 bis 6 können nach Maßgabe der §§ 179 und 180 neue Mitglieder in das besondere Verhandlungsgremium entsendet werden.“
* **§ 186 ArbVG:**
  * § 186 Abs 1: „Dem besonderen Verhandlungsgremium sind zur ordnungsgemäßen Erfüllung seiner Aufgaben Sacherfordernisse in einem der Größe des Unternehmens bzw. der Unternehmensgruppe und den Bedürfnissen des besonderen Verhandlungsgremiums angemessenen Ausmaß von der zentralen Leitung unentgeltlich zur Verfügung zu stellen.“
  * § 186 Abs 2: „Die für die ordnungsgemäße Erfüllung der Aufgaben erforderlichen Verwaltungsausgaben des besonderen Verhandlungsgremiums, insbesondere die für die Veranstaltung der Sitzungen und jeweils vorbereitenden und nachbereitenden Sitzungen anfallenden Kosten einschließlich der Dolmetschkosten und der Kosten für jedenfalls einen Sachverständigen sowie die Aufenthalts- und Reisekosten für die Mitglieder des besonderen Verhandlungsgremiums und für jedenfalls einen Sachverständigen sind von der zentralen Leitung zu tragen.“
* **§ 187 ArbVG:**
  * § 187: „Das besondere Verhandlungsgremium hat die Aufgabe, mit der zentralen Leitung eine schriftliche Vereinbarung über die Errichtung eines Europäischen Betriebsrates oder über die Durchführungsmodalitäten eines Verfahrens zur Unterrichtung und Anhörung der Arbeitnehmer abzuschließen.“
* **§ 188 ArbVG:**
  * § 188 Abs 1: „Das besondere Verhandlungsgremium kann mit mindestens zwei Dritteln seiner Stimmen beschließen, keine Verhandlungen zum Abschluß einer Vereinbarung im Sinne von § 187 zu eröffnen oder die bereits eröffneten Verhandlungen zu beenden.“
  * § 188 Abs 2: „Ein neuer Antrag auf Einberufung des besonderen Verhandlungsgremiums kann frühestens zwei Jahre nach dem Beschluss gemäß Abs. 1 gestellt werden, es sei denn, zentrale Leitung und besonderes Verhandlungsgremium setzen eine kürzere Frist fest.“
  * § 188 Abs 3: „Wenn das besondere Verhandlungsgremium einen Beschluß im Sinne von Abs. 1 faßt, finden die Bestimmungen des 3. Hauptstückes keine Anwendung.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Fristen des ArbVG werden nach §§ 32 und 33 AVG gerechnet (§ 169 ArbVG, siehe `AVG.Fristen`). Die
Monatsfrist der Klagen nach § 184 Abs. 2 Z 3, § 185 Abs. 2 Z 6 und § 196 rechnet wie die Wahlanfechtung
(`ArbVG.Wahlanfechtung59`): Wird die Klage zur Post gegeben, zählt der Aufgabetag (§ 33 Abs. 3 AVG), die
Übertragung von RS0052030 ist eine Analogie. Für das Frühjahr 2020 gibt es keinen Endtag.

## Rechtsprechung

Abfragen des RIS (Justiz, je Norm ‚ArbVG §183‘ bis ‚ArbVG §188‘) vom 26. Dezember 2026: Treffer nur zu § 186
(3). VwGH und VfGH nicht je Norm abgefragt.

* **RS0052030** (`ECLI:AT:OGH0002:1994:RS0052030`, zu §§ 105 Abs. 4 und 107 ArbVG; **Analogie** für die Klagen
  dieser Paragrafen): »In die Anfechtungsfrist der §§ 105 Abs 4 und 107 ArbVG sind gemäß § 169 ArbVG in Verbindung
  mit § 33 Abs 3 AVG die Tage des Postenlaufes nicht einzurechnen.«
* **RS0134582** (`ECLI:AT:OGH0002:2023:RS0134582`; 8ObA28/23k; 2023-08-29): »Das Gesetz begrenzt die Kosten mit den „für die ordnungsgemäße Erfüllung der Aufgaben erforderlichen Verwaltungsausgaben“. Naturgemäß lässt sich nur nach den jeweiligen Umständen des Einzelfalls beurteilen, welche der demonstrativ aufgezählten und allenfalls weitere Aufwendungen in welchem Umfang angemessen sind. Eine generalisierende Aussage kann dazu nicht getroffen werden. Damit liegt in der Frage, ob einzelne Kosten zu ersetzen sind, im Allgemeinen keine Rechtsfrage von erheblicher Bedeutung.« (§ 186 Abs. 2 über § 197: auch bei aufgezählten Posten ist der Umfang eine Einzelfallfrage.)
* **RS0134581** (`ECLI:AT:OGH0002:2023:RS0134581`; 8ObA28/23k; 2023-08-29): »Ob sich der beigezogene Sachverständige weiterer Subsachverständiger zur Erbringung seiner Leistung bedient, ist nicht ausschlaggebend, soweit dadurch keine zusätzlichen Kosten entstehen. Dagegen können Kosten, die durch die Koordination mehrerer zu jeweils unterschiedlichen konkreten Fragestellungen – Fachgebieten – erforderlichen Sachverständigen entstehen, im Einzelfall als erforderlich angesehen werden.« (§ 186 Abs. 2.)
* **RS0134580** (`ECLI:AT:OGH0002:2023:RS0134580`; 8ObA28/23k; 2023-08-29): »Weder aus den Grundsätzen einer ordnungsgemäßen Geschäftsführung noch aus der nach den „subsidiären“ Vorschriften nach Art 7 in Anhang I der Richtlinie 2009/38/EG normierten Beachtung der jeweiligen Rechte und gegenseitigen Verpflichtungen lässt sich ableiten, dass der Europäische Betriebsrat bei Beiziehung eines Sachverständigen nur die Gratisinformation durch Interessensvertretungen eines bestimmten Mitgliedstaats in Anspruch nehmen dürfte.« (§ 186 Abs. 2 über § 197.)

## Spannungen

### Vereinbarung mit einfacher statt absoluter Mehrheit (§ 183 Abs. 2)

**Art:** Unionsrecht

**Wortlaut:** § 183 Abs. 2 verlangt, soweit das Gesetz nichts Strengeres festsetzt, nur die einfache Mehrheit
der abgegebenen Stimmen. Für den Abschluss der Vereinbarung nach §§ 189 oder 190 setzt das ArbVG nichts
Strengeres fest.

**Richtlinie:** Art. 6 Abs. 5 der Richtlinie 2009/38/EG: ‚Für den Abschluss der Vereinbarungen im Sinne der
Absätze 2 und 3 ist die Mehrheit der Stimmen der Mitglieder des besonderen Verhandlungsgremiums erforderlich.‘

**Modell:** `ArbVG.GremiumEnde183.arbvgAbschlussmehrheit` rechnet beide Lesarten und gibt `offen`, wenn sie verschieden ausfallen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 188 Abs. 1 verlangt „zwei Dritteln seiner Stimmen“; ob alle Mitgliederstimmen oder die abgegebenen gemeint
  sind, lässt der Wortlaut offen; das Modell gibt dann ‚offen‘.
* § 188 Abs. 2: Ob der Jahrestag selbst schon „frühestens zwei Jahre nach“ dem Beschluss liegt, ist offen.

## Befunde

* **Bei der Post reicht das Aufgeben (`arbvg_klagefrist`).** Die Klage gegen die Errichtung oder die Entsendung ist
  rechtzeitig, wenn sie innerhalb eines Monats ab Konstituierung aufgegeben wird; der Postlauf zählt nicht.
* **Kein neuer Antrag vor zwei Jahren (`arbvg_neuer_antrag_grenztage`).** Nach dem Beschluss, nicht oder nicht mehr
  zu verhandeln, gilt das, solange keine kürzere Frist vereinbart ist (§ 188 Abs. 2).

## Annahmen

* Anwesend und abgegeben werden als Zahlen eingegeben; Enthaltungen zählen nicht als abgegebene Stimme.
* Mehrheit und Zweidrittelmehrheit werden mit ganzen Zahlen gerechnet.

## Nicht modelliert

* @nicht-modelliert p188/abs3: Folge für das 3. Hauptstück; gerechnet in
  `ArbVG.EuropaVereinbarung189.arbvgBetriebsratKraftGesetzes`.
* @nicht-modelliert p186/abs1: Sachausstattung nach Größe und Bedarf; reine Wertung ohne Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 183 bis 188 ArbVG, OGH RS0134580 bis RS0134582 | `arbvg_abschluss_zwei_lesarten`, `arbvg_beendigung_lesarten`, `arbvg_neuer_antrag_grenztage`, `arbvg_klagefrist`

namespace AustrianLawLean.ArbVG.GremiumEnde183

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen hiding Datum
open AustrianLawLean.ArbVG.Wahlanfechtung59 (Frist arbvgAnfechtungsEnde)

/-! ## § 183: Beschlussfassung -/

/-- Beschlussfähig, wenn mindestens die Hälfte der Mitglieder anwesend ist. `none`: unmögliche Zahlen (kein
Mitglied oder mehr Anwesende als Mitglieder).
@key p183/abs1 -/
def arbvgBeschlussfaehig (mitglieder anwesend : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < anwesend then none else some (decide (mitglieder ≤ 2 * anwesend))

/-- Sind die Zahlen einer Abstimmung möglich? Höchstens so viele Stimmen wie Anwesende, höchstens so viele
Anwesende wie Mitglieder. -/
def arbvgStimmenMoeglich (mitglieder anwesend dafuer dagegen : Nat) : Bool :=
  decide (0 < mitglieder) && decide (anwesend ≤ mitglieder) && decide (dafuer + dagegen ≤ anwesend)

/-- Einfache Mehrheit der abgegebenen Stimmen.
@key p183/abs2 -/
def arbvgMehrheit183 (ja nein : Nat) : Bool := decide (nein < ja)

/-- Kommt die Vereinbarung zustande? Nach § 183 Abs. 2 die einfache Mehrheit; nach Art. 6 Abs. 5 der Richtlinie
die Mehrheit aller Mitglieder. Stimmen beide Lesarten überein, gilt das Ergebnis, sonst `offen`; `offen` auch bei
unmöglichen Zahlen.
@key p183/abs2 -/
def arbvgAbschlussmehrheit (mitglieder anwesend dafuer dagegen : Nat) : Wertung :=
  if !arbvgStimmenMoeglich mitglieder anwesend dafuer dagegen then offen
  else if arbvgBeschlussfaehig mitglieder anwesend != some true then nein
  else if arbvgMehrheit183 dafuer dagegen then (if mitglieder < 2 * dafuer then ja else offen)
  else nein

/-! ## § 188: Beendigung der Verhandlungen -/

/-- Kann das Gremium beschließen, nicht zu verhandeln oder abzubrechen? Zwei Drittel „seiner Stimmen“: Erreicht
die Zustimmung zwei Drittel aller Mitglieder, ja; erreicht sie nicht einmal zwei Drittel der abgegebenen, nein;
sonst `offen`.
@key p188/abs1 -/
def arbvgBeendigungsbeschluss (mitglieder anwesend dafuer dagegen : Nat) : Wertung :=
  if !arbvgStimmenMoeglich mitglieder anwesend dafuer dagegen then offen
  else if arbvgBeschlussfaehig mitglieder anwesend != some true || decide (dafuer = 0) then nein
  else if 2 * mitglieder ≤ 3 * dafuer then ja
  else if 2 * (dafuer + dagegen) ≤ 3 * dafuer then offen
  else nein

/-- Der Jahrestag des Beschlusses nach zwei Jahren.
@key p188/abs2 -/
def arbvgSperrfristEnde (beschluss : Datum) : Datum := Datum.plusJahre beschluss 2

/-- Darf am Tag `antrag` ein neuer Antrag gestellt werden? Eine kürzer vereinbarte Frist (`kuerzer`, ihr Ende)
ersetzt die zwei Jahre. Am Ende der Frist selbst `offen`.
@key p188/abs2 -/
def arbvgNeuerAntrag (beschluss antrag : Datum) (kuerzer : Option Datum) : Wertung :=
  let ende := match kuerzer with
    | some e => if Datum.lt e (arbvgSperrfristEnde beschluss) then e else arbvgSperrfristEnde beschluss
    | none => arbvgSperrfristEnde beschluss
  if Datum.lt ende antrag then ja else if Datum.lt antrag ende then nein else offen

/-! ## § 184: Tätigkeitsdauer -/

/-- Umstände, die die Tätigkeit des Gremiums beenden. -/
structure Endumstaende where
  voraussetzungenWeg : Bool
  beschluss188 : Bool
  errichtungUngueltig : Bool
  vereinbarungAbgeschlossen : Bool
  vereinbarungAnders : Bool
  fallDes191 : Bool
  deriving DecidableEq, Repr

/-- Besteht die Tätigkeit des Gremiums am Tag `tag` noch? Sie beginnt mit der Konstituierung und endet in den
Fällen des Abs. 2; die Vereinbarung beendet sie nicht, wenn sie anderes bestimmt.
@key p184/abs1 @key p184/abs2/satz1 @key p184/abs2/z1 @key p184/abs2/z2 @key p184/abs2/z3
@key p184/abs2/z4 @key p184/abs2/z5 -/
def arbvgGremiumTaetig (konstituierung tag : Datum) (e : Endumstaende) : Bool :=
  Datum.le konstituierung tag &&
    !(e.voraussetzungenWeg || e.beschluss188 || e.errichtungUngueltig
      || (e.vereinbarungAbgeschlossen && !e.vereinbarungAnders) || e.fallDes191)

/-- Ende der Klagefrist: ein Monat ab Konstituierung (§ 33 Abs. 2 AVG verschiebt Wochenende und Feiertage); im
Frühjahr 2020 kein Endtag.
@key p184/abs2/z3 @key p185/abs2/z6 -/
def arbvgKlagefristEnde (k : Kalender) (konstituierung : Datum) : Frist := arbvgAnfechtungsEnde k konstituierung

/-- Ist die Klage rechtzeitig? Maßgeblich ist der Aufgabetag, wenn sie zur Post gegeben wurde, sonst der Tag des
Einlangens (§ 33 Abs. 3 AVG; RS0052030 als Analogie). Im Frühjahr 2020 `offen`.
@key p184/abs2/z3 @key p185/abs2/z6 -/
def arbvgKlageRechtzeitig (k : Kalender) (konstituierung eingelangt : Datum) (aufgabe : Option Datum) : Wertung :=
  match arbvgKlagefristEnde k konstituierung with
  | .bis e => ofBool (rechtzeitigMitPostlauf e.toTag (aufgabe.getD eingelangt).toTag)
  | .fruehjahr2020 => offen

/-! ## § 185: Mitgliedschaft -/

/-- Gründe, aus denen die Mitgliedschaft endet. -/
inductive Endgrund where
  | taetigkeitEndet | amtsverlust | ruecktritt | abberufung | betriebScheidetAus | entsendungUngueltig
  deriving DecidableEq, Repr

/-- Ist eine Person am Tag `tag` Mitglied? Ab Bekanntgabe des Entsendungsbeschlusses, solange kein Endgrund
eingetreten ist.
@key p185/abs1 @key p185/abs2/satz1 @key p185/abs2/z1 @key p185/abs2/z2 @key p185/abs2/z3
@key p185/abs2/z4 @key p185/abs2/z5 -/
def arbvgMitgliedImGremium (bekanntgabe tag : Datum) (gruende : List Endgrund) : Bool :=
  Datum.le bekanntgabe tag && gruende.isEmpty

/-- Kann nachentsendet werden? In den Fällen Z 2 bis 6, nicht wenn die Tätigkeit des Gremiums endet.
@key p185/abs3 -/
def arbvgNachentsendung : Endgrund → Bool
  | .taetigkeitEndet => false
  | _ => true

/-! ## §§ 186 und 187: Kosten und Aufgabe -/

/-- Posten, für die die zentrale Leitung aufkommen kann. `nr` zählt die Sachverständigen. -/
inductive Posten where
  | sitzung | dolmetsch | reiseMitglied
  | sachverstaendiger (nr : Nat) | reiseSachverstaendiger (nr : Nat) | sonstiges
  deriving DecidableEq, Repr

/-- Trägt die zentrale Leitung den Posten? Bei den aufgezählten Posten und beim ersten Sachverständigen kommt es
auf den Umfang an (RS0134582); bei weiteren Sachverständigen und Sonstigem auch auf die Erforderlichkeit.
@key p186/abs2 -/
def arbvgKostenTraegt (posten : Posten) (erforderlich angemessen : Wertung) : Wertung :=
  match posten with
  | .sitzung => angemessen
  | .dolmetsch => angemessen
  | .reiseMitglied => angemessen
  | .sachverstaendiger nr => if nr ≤ 1 then angemessen else und erforderlich angemessen
  | .reiseSachverstaendiger nr => if nr ≤ 1 then angemessen else und erforderlich angemessen
  | .sonstiges => und erforderlich angemessen

/-- Womit das Gremium seine Aufgabe erfüllt. -/
inductive Gegenstand where
  | europaeischerBetriebsrat | verfahrenUnterrichtung | anderes
  deriving DecidableEq, Repr

/-- Erfüllt die Vereinbarung die Aufgabe? Schriftlich und über einen Europäischen Betriebsrat oder ein
Verfahren.
@key p187/t1 -/
def arbvgAufgabeErfuellt (schriftlich : Bool) (gegenstand : Gegenstand) : Bool :=
  schriftlich && gegenstand != .anderes

/-! ## Sätze -/

/-- Beschlussfähig ab der Hälfte; Gleichstand ist keine Mehrheit; unmögliche Zahlen geben kein Ergebnis. -/
theorem arbvg_beschlussfaehig_grenzen :
    arbvgBeschlussfaehig 9 5 = some true ∧ arbvgBeschlussfaehig 9 4 = some false ∧
    arbvgBeschlussfaehig 10 5 = some true ∧ arbvgBeschlussfaehig 0 0 = none ∧
    arbvgBeschlussfaehig 9 10 = none ∧
    arbvgMehrheit183 3 2 = true ∧ arbvgMehrheit183 3 3 = false ∧
    arbvgStimmenMoeglich 10 10 10 0 = true ∧ arbvgStimmenMoeglich 10 11 0 0 = false ∧
    arbvgStimmenMoeglich 10 10 6 5 = false ∧ arbvgStimmenMoeglich 1 1 1 0 = true ∧ arbvgStimmenMoeglich 0 0 0 0 = false := by decide

/-- Eine Mehrheit der abgegebenen, aber nicht aller Stimmen lässt das Ergebnis offen. -/
theorem arbvg_abschluss_zwei_lesarten :
    arbvgAbschlussmehrheit 10 10 6 4 = ja ∧ arbvgAbschlussmehrheit 10 6 4 2 = offen ∧
    arbvgAbschlussmehrheit 10 10 5 4 = offen ∧ arbvgAbschlussmehrheit 10 6 3 3 = nein ∧
    arbvgAbschlussmehrheit 10 4 4 0 = nein ∧ arbvgAbschlussmehrheit 10 10 20 0 = offen := by decide

/-- Zwei Drittel aller reichen sicher, weniger als zwei Drittel der abgegebenen sicher nicht, dazwischen offen. -/
theorem arbvg_beendigung_lesarten :
    arbvgBeendigungsbeschluss 9 9 6 3 = ja ∧ arbvgBeendigungsbeschluss 9 6 4 2 = offen ∧
    arbvgBeendigungsbeschluss 9 9 5 4 = nein ∧ arbvgBeendigungsbeschluss 9 4 4 0 = nein ∧
    arbvgBeendigungsbeschluss 0 0 0 0 = offen ∧ arbvgBeendigungsbeschluss 9 9 0 0 = nein ∧
    arbvgBeendigungsbeschluss 9 10 6 3 = offen := by decide

/-- Nach dem Beschluss vom 10. März 2026: vor dem zweiten Jahrestag nein, am Tag selbst offen, danach ja; eine
kürzere Vereinbarung ersetzt die Frist, eine längere nicht. -/
theorem arbvg_neuer_antrag_grenztage :
    arbvgSperrfristEnde ⟨2026, 3, 10⟩ = ⟨2028, 3, 10⟩ ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2028, 3, 9⟩ none = nein ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2028, 3, 10⟩ none = offen ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2028, 3, 11⟩ none = ja ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2027, 1, 2⟩ (some ⟨2027, 1, 1⟩) = ja ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2026, 12, 31⟩ (some ⟨2027, 1, 1⟩) = nein ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2028, 3, 11⟩ (some ⟨2030, 1, 1⟩) = ja := by decide

/-- Die Tätigkeit beginnt am Tag der Konstituierung und endet bei jedem Grund; die Vereinbarung nur ohne
abweichende Bestimmung. -/
theorem arbvg_gremium_taetigkeit :
    let k : Datum := ⟨2026, 3, 10⟩
    let nichts : Endumstaende := ⟨false, false, false, false, false, false⟩
    arbvgGremiumTaetig k k nichts = true ∧ arbvgGremiumTaetig k ⟨2026, 3, 9⟩ nichts = false ∧
    arbvgGremiumTaetig k k ⟨true, false, false, false, false, false⟩ = false ∧
    arbvgGremiumTaetig k k ⟨false, true, false, false, false, false⟩ = false ∧
    arbvgGremiumTaetig k k ⟨false, false, true, false, false, false⟩ = false ∧
    arbvgGremiumTaetig k k ⟨false, false, false, true, false, false⟩ = false ∧
    arbvgGremiumTaetig k k ⟨false, false, false, true, true, false⟩ = true ∧
    arbvgGremiumTaetig k k ⟨false, false, false, false, false, true⟩ = false := by decide

/-- Konstituierung am 10. März 2026: Die Klage ist bis 10. April rechtzeitig. Aufgegeben am 10. April, angekommen am
14.: rechtzeitig; dasselbe Einlangen ohne Aufgabetag: verspätet. Vom 3. März aus verschiebt das Osterwochenende
(3. bis 6. April) das Ende auf den 7. April. Für das Frühjahr 2020 gibt es keinen Endtag. -/
theorem arbvg_klagefrist :
    arbvgKlageRechtzeitig kalender2026 ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ none = ja ∧
    arbvgKlageRechtzeitig kalender2026 ⟨2026, 3, 10⟩ ⟨2026, 4, 14⟩ (some ⟨2026, 4, 10⟩) = ja ∧
    arbvgKlageRechtzeitig kalender2026 ⟨2026, 3, 10⟩ ⟨2026, 4, 14⟩ none = nein ∧
    arbvgKlageRechtzeitig kalender2026 ⟨2026, 3, 10⟩ ⟨2026, 4, 14⟩ (some ⟨2026, 4, 11⟩) = nein ∧
    arbvgKlagefristEnde kalender2026 ⟨2026, 3, 3⟩ = .bis ⟨2026, 4, 7⟩ ∧
    arbvgKlagefristEnde kalender2026 ⟨2020, 3, 10⟩ = .fruehjahr2020 ∧
    arbvgKlageRechtzeitig kalender2026 ⟨2020, 3, 10⟩ ⟨2020, 3, 11⟩ none = offen := by decide +kernel

/-- Mitglied ab der Bekanntgabe, solange kein Grund vorliegt; nachentsendet wird nur nicht beim Ende der
Tätigkeit. -/
theorem arbvg_gremium_mitgliedschaft :
    arbvgMitgliedImGremium ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ [] = true ∧
    arbvgMitgliedImGremium ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ [] = false ∧
    arbvgMitgliedImGremium ⟨2026, 3, 1⟩ ⟨2026, 5, 1⟩ [.ruecktritt] = false ∧
    arbvgNachentsendung .taetigkeitEndet = false ∧ arbvgNachentsendung .amtsverlust = true ∧
    arbvgNachentsendung .entsendungUngueltig = true := by decide

/-- Ein Sachverständiger ist jedenfalls erforderlich, weitere nur bei Erforderlichkeit; schriftlich muss die
Vereinbarung sein. -/
theorem arbvg_gremium_kosten :
    arbvgKostenTraegt (.sachverstaendiger 1) nein ja = ja ∧
    arbvgKostenTraegt (.sachverstaendiger 2) nein ja = nein ∧
    arbvgKostenTraegt (.sachverstaendiger 2) ja ja = ja ∧
    arbvgKostenTraegt (.reiseSachverstaendiger 1) nein offen = offen ∧
    arbvgKostenTraegt (.reiseSachverstaendiger 2) nein ja = nein ∧
    arbvgKostenTraegt .dolmetsch nein ja = ja ∧ arbvgKostenTraegt .sitzung nein nein = nein ∧
    arbvgKostenTraegt .reiseMitglied nein ja = ja ∧ arbvgKostenTraegt .sonstiges offen ja = offen ∧
    arbvgAufgabeErfuellt true .europaeischerBetriebsrat = true ∧
    arbvgAufgabeErfuellt true .verfahrenUnterrichtung = true ∧
    arbvgAufgabeErfuellt true .anderes = false ∧
    arbvgAufgabeErfuellt false .europaeischerBetriebsrat = false := by decide

/-- RS0134582 (`ECLI:AT:OGH0002:2023:RS0134582`): Auch bei den aufgezählten Posten lässt sich der Umfang nur nach
den Umständen des Einzelfalls beurteilen. Solange die Angemessenheit offen ist, ist die Kostentragung offen, auch
wenn die Erforderlichkeit feststeht. -/
theorem arbvg_rs0134582_einzelfall (erforderlich : Wertung) :
    arbvgKostenTraegt .sitzung erforderlich offen = offen ∧ arbvgKostenTraegt .dolmetsch erforderlich offen = offen ∧
    arbvgKostenTraegt .reiseMitglied erforderlich offen = offen ∧
    arbvgKostenTraegt (.sachverstaendiger 1) erforderlich offen = offen := by
  cases erforderlich <;> decide

end AustrianLawLean.ArbVG.GremiumEnde183
