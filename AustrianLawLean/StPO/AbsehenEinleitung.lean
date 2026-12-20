import AustrianLawLean.StPO.AntragFortfuehrung
import AustrianLawLean.StPO.EinstellungFortfuehrung
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.Akteneinsicht
import AustrianLawLean.StPO.OpferAkteneinsichtAnsprueche
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Absehen von der Einleitung eines Ermittlungsverfahrens (§§ 197a, 197b, 197c StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 197a (`NOR40267218`), § 197b (`NOR40267219`), § 197c (`NOR40267220`).

Das Modul rechnet, **wann die Staatsanwaltschaft von der Einleitung eines Ermittlungsverfahrens abzusehen hat** (§ 197a Abs 1: ‚erster Fall‘ rechtlich unzulässige Führung, ‚zweiter Fall‘ kein Anfangsverdacht), **wessen Zuständigkeit dafür gilt** (§§ 25 bis 27 sinngemäß), **wann sie danach doch ein Ermittlungsverfahren einleiten kann** (Abs 2), **wer vom Absehen zu verständigen ist und was die Verständigung enthält** (§ 197b) und **wer einen Antrag auf Verfolgung stellen kann und wie darüber entschieden wird** (§ 197c, mit § 195 und § 196 sinngemäß). Die Verständigungen und der Antrag auf Fortführung bei Einstellung stehen in `StPO.EinstellungFortfuehrung` und `StPO.AntragFortfuehrung`, die Zuständigkeit der Staatsanwaltschaft in `StPO.ZustaendigkeitStaatsanwaltschaft`, die Akteneinsicht in `StPO.Akteneinsicht` und `StPO.OpferAkteneinsichtAnsprueche`; das Modul führt dorthin Brücken.

Zitate:
* **§ 197a StPO:**
  * § 197a Abs 1 Satz 1: „Die Staatsanwaltschaft hat von der Einleitung eines Ermittlungsverfahrens abzusehen, wenn die Führung eines Ermittlungsverfahrens aus rechtlichen Gründen unzulässig wäre oder der angezeigte Sachverhalt sonst keinen Anfangsverdacht einer Straftat (§ 1 Abs. 3) begründet.“
  * § 197a Abs 1 Satz 2: „Die §§ 25 bis 27 gelten sinngemäß.“
  * § 197a Abs 2 Satz 1: „Geht die Staatsanwaltschaft nach Abs. 1 vor, kann sie ein Ermittlungsverfahren nur einleiten, solange die Strafbarkeit der Tat nicht verjährt ist, und“
  * § 197a Abs 2 Z 1: „das Gesetz verletzt oder unrichtig angewendet wurde oder“
  * § 197a Abs 2 Z 2: „neue Tatsachen oder Beweismittel beigebracht werden, die für sich allein oder im Zusammenhalt mit übrigen Verfahrensergebnissen geeignet erscheinen, einen Anfangsverdacht (§ 1 Abs. 3) zu begründen.“
* **§ 197b StPO:**
  * § 197b Abs 1: „Vom Absehen von der Einleitung eines Ermittlungsverfahrens nach § 197a Abs. 1 erster Fall sind alle Personen zu verständigen, die im Fall der Führung eines Ermittlungsverfahrens nach diesem Gesetz von seiner Einstellung zu verständigen wären; die §§ 51 bis 53 und § 68 gelten sinngemäß.“
  * § 197b Abs 2 Satz 1: „In der Verständigung ist anzuführen, aus welchem Grund von der Einleitung eines Ermittlungsverfahrens abgesehen wurde.“
  * § 197b Abs 2 Satz 2: „§ 194 Abs. 3 gilt sinngemäß.“
  * § 197b Abs 2 Satz 3: „Überdies sind Personen, die zur Einbringung eines Antrags auf Verfolgung einer Straftat (§ 197c) berechtigt sind, über die Möglichkeit der Einbringung eines solchen Antrags und seine Voraussetzungen zu informieren.“
* **§ 197c StPO:**
  * § 197c Satz 1: „Im Fall eines Vorgehens nach § 197a Abs. 1 erster Fall sind Personen, die Opfer (§ 65 Z 1) einer Straftat sein könnten, berechtigt, einen Antrag auf Verfolgung dieser Straftat zu stellen.“
  * § 197c Satz 2: „Für den Antrag und die Entscheidung darüber gelten § 195 und § 196 mit Ausnahme des Abs. 1 vorletzter und letzter Satz sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text): § 197a: 1 Treffer, gelesen; § 197b und § 197c: keine Treffer. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0143744** (`ECLI:AT:OGH0002:2026:RS0143744`, 13Os26/26m; 2026-05-27; zu § 197a Abs 1): »Die Führung eines Ermittlungsverfahrens ist dann iSd ersten Falles des § 197a Abs 1 StPO aus rechtlichen Gründen unzulässig, wenn das Fehlen eines Tatbestandsmerkmals oder die Verwirklichung eines Ausnahmesatzes anzunehmen ist.«
  Gerechnet in `fuehrungUnzulaessig`: Das Fehlen eines Tatbestandsmerkmals und die Verwirklichung eines Ausnahmesatzes genügen für den ersten Fall (hinreichend, ‚dann, wenn‘); der Rechtssatz sagt nicht, dass es keine anderen rechtlichen Gründe gibt, deshalb bleibt ein sonstiger rechtlicher Grund als Eingabe.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Alle Personen‘ in § 197b Abs 1:** Der Text spricht von ‚Personen‘, die im Fall eines Ermittlungsverfahrens von der Einstellung zu verständigen wären. Das sind der Beschuldigte und die Antragsberechtigten; ob auch die Kriminalpolizei und das Gericht (Behörden) darunter fallen, sagt der Text nicht. Das Modell führt die Lesart als Eingabe (behoerdenAlsPersonen), bei offener Lesart bleibt die Verständigung dieser Behörden offen. Der Rechtsschutzbeauftragte ist in Abs 2 Satz 2 ausdrücklich genannt.
* **‚Sinngemäß‘ in § 197a Abs 1 Satz 2:** Die §§ 25 bis 27 werden für das Absehen angewendet; das Modell rechnet die zuständige Staatsanwaltschaft nach `ermittlungszustaendigkeit` (§§ 25 bis 28a). Ob für das Absehen eine unzuständige Staatsanwaltschaft den Anzeigenden verweisen oder weiterleiten muss, folgt aus den §§ 25 bis 27 selbst und steht dort.
* **‚Mit Ausnahme des Abs. 1 vorletzter und letzter Satz‘ in § 197c Satz 2:** Der Verweis ist auf § 196 Abs 1 gelesen (§ 195 Abs 1 hat nur einen Satz); ausgenommen sind damit die Ermittlungsaufträge und Aufklärungsverlangen des Gerichts (Satz 3) und das Vorgehen nach § 107 Abs 2 (Satz 4). Für Anträge nach § 197c entsteht diese Befugnis damit nicht aus § 196; ob sie sich aus anderen Vorschriften ergibt, sagt der Text nicht (nicht geregelt).
* **Fristen bei sinngemäßer Anwendung von § 195 Abs 2:** § 197b Abs 2 Satz 2 verweist nur auf § 194 Abs 3, nicht auf § 194 Abs 2 (Verlangen der Begründung); das Modell rechnet die Frist deshalb ab der Verständigung vom Absehen (vierzehn Tage) und ohne Verständigung drei Monate ab dem Absehen, ohne Begründungsverlangen. Das Datum des Absehens tritt an die Stelle der Einstellung.

## Befunde

* **Absehen (`absehen_beispiele_stpo197a`):** Zu den beiden Fällen kommt der Fall, dass ein sonstiger rechtlicher Grund offen ist; ohne Anfangsverdacht und ohne rechtliche Unzulässigkeit besteht keine Pflicht, sondern nur offen oder nicht geregelt. Bei verjährter Tat kann nach dem Absehen kein Ermittlungsverfahren eingeleitet werden.
* **Verständigung (`absehen_verstaendigung_beispiele`):** Nur im ersten Fall; im zweiten Fall sagt § 197b nichts. Die Einsicht in die Akten richtet sich beim Beschuldigten nach §§ 51 bis 53, beim Opfer nach § 68.
* **Antrag auf Verfolgung (`antrag_verfolgung_beispiele`):** Antragsberechtigt sind im ersten Fall Personen, die Opfer sein könnten; Rechtzeitigkeit, Berechtigung und Form sind Wertungen, bei offener Berechtigung bleibt die Entscheidung offen.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 43 Mutanten, 28 gültig, 23 getötet, 5 überlebt, 15 ungültig. Die 5 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` oder die beiden Wertungen in `berechtigtZumAntrag` (kommutativ und assoziativ, auch mit `.offen`; im zweiten Fall liefert jede Belegung dasselbe Ergebnis, weil `entscheidungUeberAntrag` die Berechtigung nur aus dem Ergebnis ableitet); sie sind gleichwertig. Sechs Definitionen haben keinen gültigen Mutanten (`if … then .besteht else .nichtGeregelt` über `Ausgang` und Aufzählungen). Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der Begründung im Einzelnen (§ 194 Abs 2 gilt nach § 197b nicht), die Frage, wann Tatbestandsmerkmale fehlen (Eingabe), und die Verjährung selbst (Eingabe, siehe `StGB.AllgemeinerTeil.verjaehrungsfrist`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 197a, 197b, 197c StPO, OGH RS0143744 | `absehen_beispiele_stpo197a`, `absehen_verstaendigung_beispiele`, `antrag_verfolgung_beispiele`

namespace AustrianLawLean.StPO.AbsehenEinleitung

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.EinstellungFortfuehrung (Adressat Anlass)
open AustrianLawLean.StPO.AntragFortfuehrung (Entscheidung opferFristbeginn opferAntragRechtzeitig)
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (Anknuepfung ermittlungszustaendigkeit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 197a: Absehen -/

/-- Die Lage bei der Prüfung, ob die Führung eines Ermittlungsverfahrens aus rechtlichen Gründen unzulässig wäre: Das Fehlen eines Tatbestandsmerkmals, die Verwirklichung eines Ausnahmesatzes (beides RS0143744) und ein sonstiger rechtlicher Grund (Eingabe, standardmäßig offen). -/
structure Absehenslage where
  tatbestandsmerkmalFehlt : Wertung
  ausnahmesatzVerwirklicht : Wertung
  sonstigerRechtlicherGrund : Wertung := .offen

/-- Rechtsprechung zu § 197a Abs 1 (RS0143744): Die Führung eines Ermittlungsverfahrens ist im Sinn des ersten Falles aus rechtlichen Gründen unzulässig, wenn das Fehlen eines Tatbestandsmerkmals oder die Verwirklichung eines Ausnahmesatzes anzunehmen ist (hinreichende Bedingungen); sonstige rechtliche Gründe bleiben Eingabe.
    * Rechtsprechung zu § 197a. -/
def fuehrungUnzulaessig (l : Absehenslage) : Wertung :=
  Wertung.oder (Wertung.oder l.tatbestandsmerkmalFehlt l.ausnahmesatzVerwirklicht) l.sonstigerRechtlicherGrund

/-- § 197a Abs 1 Satz 1: Die Staatsanwaltschaft hat von der Einleitung eines Ermittlungsverfahrens abzusehen, wenn die Führung aus rechtlichen Gründen unzulässig wäre (erster Fall) oder der angezeigte Sachverhalt sonst keinen Anfangsverdacht einer Straftat begründet (zweiter Fall). Pflicht, hinreichende Bedingungen (`besteht`, sonst nicht geregelt).
    * @key p197a/abs1/satz1 -/
def absehenGeboten (unzulaessig anfangsverdachtBegruendet : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder unzulaessig (Wertung.nicht anfangsverdachtBegruendet))

/-- § 197a Abs 1 Satz 2: Die §§ 25 bis 27 gelten sinngemäß, auch für das Absehen. Ist die Staatsanwaltschaft nach `ermittlungszustaendigkeit` (Brücke zu `StPO.ZustaendigkeitStaatsanwaltschaft`) die zuständige, gelten ihre Befugnis und Pflicht nach Satz 1 (`besteht`); für jede andere gilt Satz 1 nicht (nicht geregelt: sie verweist nach §§ 25 bis 27).
    * @key p197a/abs1/satz2 -/
def zustaendigZumAbsehen (handelndeStaatsanwaltschaft : Nat) (a : Anknuepfung) (inlaendischeGerichtsbarkeit : Bool) (zuerstKenntnis : Option Nat) : Ausgang :=
  if (ermittlungszustaendigkeit a inlaendischeGerichtsbarkeit zuerstKenntnis).staatsanwaltschaft = some handelndeStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 197a Abs 2 Z 2: Neue Tatsachen oder Beweismittel werden beigebracht, die für sich allein oder im Zusammenhalt mit übrigen Verfahrensergebnissen geeignet erscheinen, einen Anfangsverdacht zu begründen (beide Wertungen sind Eingaben).
    * @key p197a/abs2/z2 -/
def z2NeueTatsachen (beigebracht geeignetFuerAnfangsverdacht : Wertung) : Wertung := Wertung.und beigebracht geeignetFuerAnfangsverdacht

/-- § 197a Abs 2 Satz 1 mit Z 1 und Z 2: Ist die Staatsanwaltschaft nach Abs 1 vorgegangen, kann sie ein Ermittlungsverfahren nur einleiten, solange die Strafbarkeit der Tat nicht verjährt ist, und wenn Z 1 (das Gesetz wurde verletzt oder unrichtig angewendet, Brücke zu `StPO.AntragFortfuehrung.z1Gesetzesverletzung`) oder Z 2 vorliegt (notwendige Bedingungen: ‚nur‘; sie sind nicht hinreichend). Ohne vorheriges Absehen nach Abs 1 ist Abs 2 nicht anwendbar (nicht geregelt).
    * @key p197a/abs2/satz1
    * @key p197a/abs2/z1 -/
def einleitungNachAbsehen (nachAbs1Vorgegangen : Bool) (verjaehrt gesetzVerletzt gesetzUnrichtigAngewendet z2 : Wertung) : Ausgang :=
  if nachAbs1Vorgegangen then
    vonWertungNotwendig (Wertung.und (Wertung.nicht verjaehrt) (Wertung.oder (AntragFortfuehrung.z1Gesetzesverletzung gesetzVerletzt gesetzUnrichtigAngewendet) z2))
  else .nichtGeregelt

/-! ## § 197b: Verständigungen -/

/-- Aus der Wertung, ob eine Bedingung vorliegt, und dem Ausgang, der unter dieser Bedingung gilt: bei `ja` der Ausgang, bei `nein` nicht geregelt, bei `offen` offen, wenn der Ausgang sonst etwas regeln würde. -/
def nurWenn (bedingung : Wertung) (a : Ausgang) : Ausgang :=
  match bedingung with
  | .ja => a
  | .nein => .nichtGeregelt
  | .offen => if a = .nichtGeregelt then .nichtGeregelt else .offen

/-- § 197b Abs 1 Satz 1 erster Teil: Vom Absehen nach § 197a Abs 1 erster Fall sind alle Personen zu verständigen, die im Fall der Führung eines Ermittlungsverfahrens von seiner Einstellung zu verständigen wären (Brücke zu `StPO.EinstellungFortfuehrung.zuVerstaendigen` mit Anlass Einstellung). Nur im ersten Fall; die Kriminalpolizei und das Gericht nur, wenn sie als ‚Personen‘ gelten (Eingabe, siehe Spannungen).
    * @key p197b/abs1 -/
def zuVerstaendigen (ersterFall : Wertung) (behoerdenAlsPersonen : Wertung) (a : Adressat) (gerichtBefasst : Bool) (rechtsschutzbeauftragterFall : Wertung) : Ausgang :=
  let nachEinstellung := EinstellungFortfuehrung.zuVerstaendigen .einstellung a gerichtBefasst rechtsschutzbeauftragterFall
  nurWenn ersterFall
    (match a with
      | .kriminalpolizei | .gericht => nurWenn behoerdenAlsPersonen nachEinstellung
      | _ => nachEinstellung)

/-- § 197b Abs 1 Satz 1 zweiter Teil: Die §§ 51 bis 53 und § 68 gelten sinngemäß; der Beschuldigte hat die Akteneinsicht nach §§ 51 bis 53 (Brücke zu `StPO.Akteneinsicht.einsichtsrecht`), das Opfer, das nicht als Privatbeteiligter mitwirkt, nach § 68 Abs 2 (Brücke zu `StPO.OpferAkteneinsichtAnsprueche.akteneinsichtBerechtigt`). Nur im ersten Fall.
    * @key p197b/abs1 -/
def akteneinsichtNachAbsehen (ersterFall : Wertung) (a : Adressat) (ergebnisVorliegend : Bool) (interessenBetroffen : Wertung) : Ausgang :=
  nurWenn ersterFall
    (match a with
      | .beschuldigter => Akteneinsicht.einsichtsrecht true ergebnisVorliegend
      | .antragsberechtigter => OpferAkteneinsichtAnsprueche.akteneinsichtBerechtigt .opferOhneBeteiligung interessenBetroffen
      | _ => .nichtGeregelt)

/-- § 197b Abs 2 Satz 1: In der Verständigung ist anzuführen, aus welchem Grund von der Einleitung eines Ermittlungsverfahrens abgesehen wurde (Pflicht, wenn eine Verständigung nach Abs 1 erfolgt; sonst nicht geregelt).
    * @key p197b/abs2/satz1 -/
def grundAnzufuehren (verstaendigungNachAbs1 : Ausgang) : Ausgang :=
  match verstaendigungNachAbs1 with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- § 197b Abs 2 Satz 2: § 194 Abs 3 gilt sinngemäß: Von der Einstellung nach Z 1 oder Z 2 ist überdies der Rechtsschutzbeauftragte zu verständigen; hier vom Absehen im ersten Fall (Brücke zu `StPO.EinstellungFortfuehrung.rechtsschutzbeauftragterZuVerstaendigen` mit Anlass Einstellung; die Wertungen der Z 1 und Z 2 sind Eingaben).
    * @key p197b/abs2/satz2 -/
def rechtsschutzbeauftragterZuVerstaendigen (ersterFall z1 z2 : Wertung) : Ausgang :=
  nurWenn ersterFall (EinstellungFortfuehrung.rechtsschutzbeauftragterZuVerstaendigen .einstellung z1 z2)

/-! ## § 197c: Antrag auf Verfolgung -/

/-- § 197c Satz 1: Im Fall eines Vorgehens nach § 197a Abs 1 erster Fall sind Personen, die Opfer einer Straftat sein könnten, berechtigt, einen Antrag auf Verfolgung dieser Straftat zu stellen (Berechtigung, hinreichende Bedingung). Im zweiten Fall sagt Satz 1 nichts (nicht geregelt).
    * @key p197c/t1/satz1 -/
def berechtigtZumAntrag (ersterFall koennteOpferSein : Wertung) : Ausgang :=
  nurWenn ersterFall (vonWertungHinreichend koennteOpferSein)

/-- § 197b Abs 2 Satz 3: Überdies sind Personen, die zur Einbringung eines Antrags auf Verfolgung berechtigt sind (§ 197c), über die Möglichkeit der Einbringung eines solchen Antrags und seine Voraussetzungen zu informieren (Pflicht, folgt der Berechtigung nach `berechtigtZumAntrag`).
    * @key p197b/abs2/satz3 -/
def ueberAntragZuInformieren (berechtigt : Ausgang) : Ausgang :=
  match berechtigt with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- § 197c Satz 2 mit § 195 Abs 2: Rechtzeitigkeit des Antrags: vierzehn Tage ab der Verständigung vom Absehen, ohne Verständigung drei Monate ab dem Absehen (Brücke zu `StPO.AntragFortfuehrung.opferAntragRechtzeitig`; ohne Begründungsverlangen, siehe Spannungen).
    * @key p197c/t1/satz2 -/
def antragRechtzeitig (k : Fristkalender) (verstaendigung : Option { d : Datum // d.gueltig = true }) (absehen : { d : Datum // d.gueltig = true }) (heute : Tag) : Wertung :=
  opferAntragRechtzeitig k (opferFristbeginn k verstaendigung none none) absehen none heute

/-- Die Antragsverfahren, in denen das Gericht über einen Antrag entscheidet: auf Fortführung nach § 195 oder auf Verfolgung nach § 197c. -/
inductive Antragsart where
  | fortfuehrungNach195
  | verfolgungNach197c
  deriving DecidableEq, Repr

/-- § 197c Satz 2 mit § 196 Abs 1 Satz 3: Das Gericht kann vor der Entscheidung die Kriminalpolizei mit Ermittlungen beauftragen oder tatsächliche Aufklärung verlangen (Brücke zu `StPO.AntragFortfuehrung.ermittlungenVorEntscheidung`); beim Antrag auf Verfolgung ist der vorletzte Satz des Abs 1 ausgenommen, die Befugnis entsteht nicht aus § 196 (nicht geregelt).
    * @key p197c/t1/satz2 -/
def ermittlungenVorDerEntscheidung (a : Antragsart) (vorDerEntscheidung : Bool) : Ausgang :=
  match a with
  | .fortfuehrungNach195 => AntragFortfuehrung.ermittlungenVorEntscheidung vorDerEntscheidung
  | .verfolgungNach197c => .nichtGeregelt

/-- § 197c Satz 2 mit § 196 Abs 1 Satz 4: Vorgehen nach § 107 Abs 2 (Brücke zu `StPO.AntragFortfuehrung.vorgehenNach107Abs2`); beim Antrag auf Verfolgung ist der letzte Satz des Abs 1 ausgenommen (nicht geregelt).
    * @key p197c/t1/satz2 -/
def muendlicheVerhandlungVorgehen (a : Antragsart) (umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar : Wertung) : Ausgang :=
  match a with
  | .fortfuehrungNach195 => AntragFortfuehrung.vorgehenNach107Abs2 umstaendeNurDurchUnmittelbareBeweisaufnahmeKlaerbar
  | .verfolgungNach197c => .nichtGeregelt

/-- § 197c Satz 2 mit § 196 Abs 2 und 3: Die Entscheidung des Gerichts über den Antrag auf Verfolgung (Brücke zu `StPO.AntragFortfuehrung.entscheidung`): Zurückweisung bei Verspätung, fehlender Berechtigung nach Satz 1 oder fehlender Form, sonst Stattgabe bei einem Grund zur Verfolgung, sonst Abweisung. Ist die Berechtigung nach Satz 1 nicht geregelt (zweiter Fall), bleibt sie offen.
    * @key p197c/t1/satz2 -/
def entscheidungUeberAntrag (e : Entscheidung) (ersterFall koennteOpferSein rechtzeitig formErfuellt : Wertung) (bereitsRechtskraeftigErledigt : Bool) (grundZurVerfolgung : Wertung) : Ausgang :=
  let berechtigt : Wertung :=
    match berechtigtZumAntrag ersterFall koennteOpferSein with
    | .besteht => .ja
    | .nichtGeregelt => if ersterFall = .ja then .nein else .offen
    | _ => .offen
  AntragFortfuehrung.entscheidung e rechtzeitig berechtigt formErfuellt bereitsRechtskraeftigErledigt grundZurVerfolgung

/-! ## Beispiele -/

/-- Beispiele zu § 197a (Absehen, Zuständigkeit, Einleitung nach Absehen). -/
theorem absehen_beispiele_stpo197a :
    fuehrungUnzulaessig { tatbestandsmerkmalFehlt := .ja, ausnahmesatzVerwirklicht := .nein } = .ja ∧
    fuehrungUnzulaessig { tatbestandsmerkmalFehlt := .nein, ausnahmesatzVerwirklicht := .nein } = .offen ∧
    fuehrungUnzulaessig { tatbestandsmerkmalFehlt := .nein, ausnahmesatzVerwirklicht := .nein, sonstigerRechtlicherGrund := .nein } = .nein ∧
    absehenGeboten .ja .ja = .besteht ∧ absehenGeboten .nein .nein = .besteht ∧
    absehenGeboten .nein .ja = .nichtGeregelt ∧ absehenGeboten .offen .ja = .offen ∧
    einleitungNachAbsehen true .ja .ja .nein .nein = .ausgeschlossen ∧
    einleitungNachAbsehen true .nein .nein .nein .nein = .ausgeschlossen ∧
    einleitungNachAbsehen true .nein .ja .nein .nein = .nichtGeregelt ∧
    einleitungNachAbsehen true .nein .nein .nein .ja = .nichtGeregelt ∧
    einleitungNachAbsehen false .nein .ja .ja .ja = .nichtGeregelt ∧
    z2NeueTatsachen .ja .nein = .nein ∧
    zustaendigZumAbsehen 1 ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true (some 5) = .besteht ∧
    zustaendigZumAbsehen 2 ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ true (some 5) = .nichtGeregelt ∧
    zustaendigZumAbsehen 7 ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ true (some 7) = .besteht ∧
    zustaendigZumAbsehen 7 ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ false (some 7) = .nichtGeregelt ∧
    zustaendigZumAbsehen 7 ⟨.imAusland, .imAusland, .imAusland, .imAusland⟩ true none = .nichtGeregelt := by
  decide

/-- Beispiele zu § 197b (Verständigung nur im ersten Fall, Behörden nach Lesart, Akteneinsicht, Rechtsschutzbeauftragter). -/
theorem absehen_verstaendigung_beispiele :
    zuVerstaendigen .ja .nein .beschuldigter false .nein = .besteht ∧
    zuVerstaendigen .ja .nein .antragsberechtigter false .nein = .besteht ∧
    zuVerstaendigen .nein .nein .beschuldigter false .nein = .nichtGeregelt ∧
    zuVerstaendigen .ja .nein .kriminalpolizei false .nein = .nichtGeregelt ∧
    zuVerstaendigen .ja .ja .kriminalpolizei false .nein = .besteht ∧
    zuVerstaendigen .ja .offen .kriminalpolizei false .nein = .offen ∧
    zuVerstaendigen .ja .offen .gericht false .nein = .nichtGeregelt ∧
    zuVerstaendigen .offen .nein .beschuldigter false .nein = .offen ∧
    akteneinsichtNachAbsehen .ja .beschuldigter true .nein = .besteht ∧
    akteneinsichtNachAbsehen .ja .beschuldigter false .nein = .nichtGeregelt ∧
    akteneinsichtNachAbsehen .ja .antragsberechtigter false .ja = .besteht ∧
    akteneinsichtNachAbsehen .ja .antragsberechtigter false .nein = .ausgeschlossen ∧
    akteneinsichtNachAbsehen .nein .beschuldigter true .ja = .nichtGeregelt ∧
    grundAnzufuehren .besteht = .besteht ∧ grundAnzufuehren .nichtGeregelt = .nichtGeregelt ∧
    rechtsschutzbeauftragterZuVerstaendigen .ja .ja .nein = .besteht ∧
    rechtsschutzbeauftragterZuVerstaendigen .ja .nein .nein = .nichtGeregelt ∧
    rechtsschutzbeauftragterZuVerstaendigen .nein .ja .ja = .nichtGeregelt := by
  decide

/-- Beispiele zu § 197c (Berechtigung, Information, Frist, Verfahren und Entscheidung). -/
theorem antrag_verfolgung_beispiele :
    berechtigtZumAntrag .ja .ja = .besteht ∧ berechtigtZumAntrag .ja .nein = .nichtGeregelt ∧
    berechtigtZumAntrag .nein .ja = .nichtGeregelt ∧ berechtigtZumAntrag .ja .offen = .offen ∧
    ueberAntragZuInformieren (berechtigtZumAntrag .ja .ja) = .besteht ∧
    ueberAntragZuInformieren (berechtigtZumAntrag .nein .ja) = .nichtGeregelt ∧
    ermittlungenVorDerEntscheidung .fortfuehrungNach195 true = .besteht ∧
    ermittlungenVorDerEntscheidung .verfolgungNach197c true = .nichtGeregelt ∧
    muendlicheVerhandlungVorgehen .fortfuehrungNach195 .ja = .besteht ∧
    muendlicheVerhandlungVorgehen .verfolgungNach197c .ja = .nichtGeregelt ∧
    entscheidungUeberAntrag .stattgabe .ja .ja .ja .ja false .ja = .besteht ∧
    entscheidungUeberAntrag .zurueckweisung .ja .nein .ja .ja false .ja = .besteht ∧
    entscheidungUeberAntrag .stattgabe .nein .ja .ja .ja false .ja = .offen ∧
    entscheidungUeberAntrag .stattgabe .offen .ja .ja .ja false .ja = .offen := by
  decide

end AustrianLawLean.StPO.AbsehenEinleitung
