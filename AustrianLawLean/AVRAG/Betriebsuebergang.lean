import AustrianLawLean.Grundlagen.MaterielleFrist
/-!
# Betriebsübergang (§§ 3 bis 6 AVRAG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. AVRAG § 3 (`NOR40118123`, seit
1. Juli 2010), § 4 (`NOR12107362`), § 5 (`NOR40062845`), § 6 (`NOR40033069`). Eine künftige Fassung
ist im RIS (Abfrage mit `--datum 2027-06-01`) nicht kundgemacht.

Zitate:
* **§ 3 Abs 1 AVRAG:** „Geht ein Unternehmen, Betrieb oder Betriebsteil auf einen anderen Inhaber
  über (Betriebsübergang), so tritt dieser als Arbeitgeber mit allen Rechten und Pflichten in die im
  Zeitpunkt des Überganges bestehenden Arbeitsverhältnisse ein.“
* **§ 3 Abs 2 AVRAG:** „Abs. 1 gilt nicht im Fall eines Sanierungsverfahrens ohne Eigenverwaltung
  oder eines Konkursverfahrens des Veräußerers.“
* **§ 3 Abs 3 Satz 2 AVRAG:** „Der Erwerber hat dem Arbeitnehmer jede auf Grund des
  Betriebsüberganges erfolgte Änderung der Arbeitsbedingungen unverzüglich mitzuteilen.“
* **§ 3 Abs 4 AVRAG:** „Der Arbeitnehmer kann dem Übergang seines Arbeitsverhältnisses
  widersprechen, wenn der Erwerber den kollektivvertraglichen Bestandschutz (§ 4) oder die
  betrieblichen Pensionszusagen (§ 5) nicht übernimmt. Der Widerspruch hat innerhalb eines Monats ab
  Ablehnung der Übernahme oder bei Nichtäußerung des Erwerbers zum Zeitpunkt des Betriebsüberganges
  innerhalb eines Monats nach Ablauf einer vom Arbeitnehmer gesetzten angemessenen Frist zur
  Äußerung zu erfolgen. Widerspricht der Arbeitnehmer, so bleibt sein Arbeitsverhältnis zum
  Veräußerer unverändert aufrecht.“
* **§ 3 Abs 5 AVRAG:** „Werden durch den nach Betriebsübergang anzuwendenden Kollektivvertrag oder
  die nach Betriebsübergang anzuwendenden Betriebsvereinbarungen Arbeitsbedingungen wesentlich
  verschlechtert, so kann der Arbeitnehmer innerhalb eines Monats ab dem Zeitpunkt, ab dem er die
  Verschlechterung erkannte oder erkennen mußte, das Arbeitsverhältnis unter Einhaltung der
  gesetzlichen oder der kollektivvertraglichen Kündigungsfristen und -termine lösen. Dem Arbeitnehmer
  stehen die zum Zeitpunkt einer solchen Beendigung des Arbeitsverhältnisses gebührenden Ansprüche
  wie bei einer Arbeitgeberkündigung zu.“
* **§ 4 Abs 1 AVRAG:** „Nach Betriebsübergang hat der Erwerber die in einem Kollektivvertrag
  vereinbarten Arbeitsbedingungen bis zur Kündigung oder zum Ablauf des Kollektivvertrages oder bis
  zum Inkrafttreten oder bis zur Anwendung eines anderen Kollektivvertrages in dem gleichen Maße
  aufrechtzuerhalten, wie sie in dem Kollektivvertrag für den Veräußerer vorgesehen waren. Die
  Arbeitsbedingungen dürfen zum Nachteil des Arbeitnehmers durch Einzelarbeitsvertrag innerhalb eines
  Jahres nach Betriebsübergang weder aufgehoben noch beschränkt werden.“
* **§ 4 Abs 2 AVRAG:** „Durch den Wechsel der Kollektivvertragsangehörigkeit infolge des
  Betriebsüberganges darf das dem Arbeitnehmer vor Betriebsübergang für die regelmäßige
  Arbeitsleistung in der Normalarbeitszeit gebührende kollektivvertragliche Entgelt nicht geschmälert
  werden. Kollektivvertragliche Regelungen über den Bestandschutz des Arbeitsverhältnisses werden
  Inhalt des Arbeitsvertrages zwischen Arbeitnehmer und Erwerber, wenn das Unternehmen des
  Veräußerers im Zusammenhang mit dem Betriebsübergang nicht weiter besteht.“
* **§ 5 Abs 1 AVRAG:** „Eine auf Einzelvereinbarung beruhende betriebliche Pensionszusage wird
  Inhalt des Arbeitsvertrages zwischen Arbeitnehmer und Erwerber, wenn der Erwerber
  Gesamtrechtsnachfolger ist. Liegt keine Gesamtrechtsnachfolge vor, kann der Erwerber durch
  rechtzeitigen Vorbehalt die Übernahme einer solchen betrieblichen Pensionszusage ablehnen.“
* **§ 6 Abs 1 Satz 1 AVRAG:** „Sofern andere gesetzliche Regelungen oder Gläubigerschutzbestimmungen
  für den Arbeitnehmer nicht günstigeres bestimmen, haften für Verpflichtungen aus einem
  Arbeitsverhältnis zum Veräußerer, die vor dem Zeitpunkt des Übergangs begründet wurden, der
  Veräußerer und der Erwerber zur ungeteilten Hand, wobei hinsichtlich der Haftung des Erwerbers
  § 1409 ABGB anzuwenden ist.“
* **§ 6 Abs 2 Satz 1 AVRAG:** „Für Abfertigungsansprüche, die nach dem Betriebsübergang entstehen,
  haftet der Veräußerer fünf Jahre nach dem Betriebsübergang und nur mit jenem Betrag, der dem
  fiktiven Abfertigungsanspruch im Zeitpunkt des Betriebsübergangs entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Anschluss an vorhandene Module

Der Dienstzettel nach § 2 AVRAG und die Kündigungsfristen liegen in `AngG.Arbeitsvertrag`
(`DienstzettelInhalt`, `dienstzettelMaengel`, `gesetzlicheAnFrist`). Das Modul hier verwendet sie nicht
neu, sondern der Fall 2.11 zeigt, dass der Erwerber den Dienstzettel mit seinem Namen als neuem
Arbeitgeber (§ 2 Abs 2 Z 1 AVRAG) ausstellen muss. Die Frist von § 3 Abs 5 AVRAG verweist auf die
Kündigungsfristen, die dort stehen. Lohn- und Sozialdumping (LSD-BG) ist nicht Teil dieses Pakets.

## Rechtsprechung

OGH, Abfrage `ris.py judikatur "AVRAG §3" --gericht Justiz` (71 Treffer, die ersten zehn gelesen).
* **RS0082749** (OGH, 8Ob15/95 u. a.), wörtlich: »Ob ein Betriebsübergang vorliegt, ist aufgrund der
  den betreffenden Vorgang kennzeichnenden tatsächlichen Umstände zu beurteilen, wie etwa der
  Übernahme der materiellen und immateriellen Aktiva und des Großteils der Belegschaft, des
  Überganges der Kundschaft, des Grades der Ähnlichkeit zwischen der vor und nach dem Übergang
  verrichteten Tätigkeit und der Dauer einer eventuellen Einstellung dieser Tätigkeit im
  Zusammenhang mit dem Übergang«. Daher ist der Betriebsübergang selbst ein **Parameter** des
  Modells und wird nicht aus Merkmalen berechnet.
* **RS0110832** (OGH, 9ObA193/98t u. a.): »Es reicht aus, dass der für die Geschicke des Betriebes
  Verantwortliche („Inhaber“) wechselt.« Ob mit oder ohne Gegenleistung, ist nicht entscheidend.
* **RS0126635** (OGH, 8ObA41/10b u. a.): »Es besteht kein allgemeines Widerspruchsrecht des
  Arbeitnehmers gegen den Übergang seines Arbeitsverhältnisses.« Das Modell kennt den Widerspruch
  daher nur in den Fällen des § 3 Abs 4; die weiteren Fälle der Rechtsprechung (gleichgewichtige
  Gründe, Person des Arbeitgebers als Vertragsinhalt, Rechtsmissbrauch) sind nicht modelliert.
* **RS0112978** (OGH, 9ObA213/99k u. a.): Die Haftungsbeschränkung des § 6 Abs 1 AVRAG kann sich »nur auf solche nicht aufgrund des § 3 Abs 1 AVRAG übernommenen Verpflichtungen beziehen, sohin
  auf solche aus zum Zeitpunkt des Überganges nicht mehr bestehenden Arbeitsverhältnissen«.
* **RS0111017** (OGH, 9ObA240/98d u. a.): »Die Regelungen des AVRAG sind insoferne relativ
  zwingend, als nicht zum Nachteil des Arbeitnehmers davon abgewichen werden kann.«

## Befunde

* **Übergang ist Eintritt in alles, außer im Konkurs (`eintritt_ausser_konkurs`):** Bei einem
  Betriebsübergang tritt der Erwerber in alle bestehenden Arbeitsverhältnisse ein; § 3 Abs 1 gilt
  nicht im Sanierungsverfahren ohne Eigenverwaltung und im Konkursverfahren des Veräußerers
  (Abs 2). Das Modell sagt dann `abs1GiltNicht`, nicht „kein Eintritt“, weil die Folge außerhalb von
  Abs 1 liegt (Insolvenzrecht, nicht modelliert). Ohne Betriebsübergang gibt es hier keine Aussage
  (`keinBetriebsuebergang`).
* **Zwei Gründe für den Widerspruch, ein Monat (`widerspruch_nur_bei_nichtuebernahme`):** Nach dem
  Wortlaut des § 3 Abs 4 gibt es den Widerspruch, wenn der Erwerber den kollektivvertraglichen
  Bestandschutz oder die betrieblichen Pensionszusagen nicht übernimmt, und zwar binnen eines Monats ab
  Ablehnung. Übernimmt er beides, gibt es **im Modell** keinen Widerspruch. Das ist nicht das ganze
  Recht: Nach RS0126635 (voller Wortlaut: kein *allgemeines* Widerspruchsrecht) kann der OGH einen
  Widerspruch auch aus gleichgewichtigen Gründen, bei der Person des Arbeitgebers als Vertragsinhalt oder
  bei Rechtsmissbrauch zulassen; das ist nicht modelliert (siehe unten).
* **Ein Jahr Sperre für den Einzelvertrag (`sperre_ein_jahr`):** Eine Verschlechterung der
  kollektivvertraglichen Arbeitsbedingungen durch Einzelvertrag ist innerhalb eines Jahres nach dem
  Betriebsübergang gesperrt (§ 4 Abs 1 Satz 2). Danach sagt § 4 dazu nichts mehr; das ist keine Erlaubnis
  (`nach_einem_jahr_keine_sperre_aus_abs1`).
* **Das Entgelt sinkt nie durch den Wechsel des Kollektivvertrags (`kv_entgelt_nie_geschmaelert`):**
  Das kollektivvertragliche Entgelt für die regelmäßige Normalarbeitszeit ist nach dem Übergang nie
  niedriger als davor (§ 4 Abs 2 Satz 1); das Modell rechnet mit dem Größeren aus altem und neuem
  Kollektivvertrag.
* **Pensionszusage: bei Gesamtrechtsnachfolge nie abgelehnt (`gesamtrechtsnachfolge_nie_abgelehnt`).**
* **Veräußererhaftung für die Abfertigung ist begrenzt und läuft ab
  (`veraeusserer_haftung_hoechstens_fiktiv`, `veraeusserer_haftung_nach_fuenf_jahren_null`,
  `uebergang_zeitraeume`):** Höchstens der fiktive Anspruch im Zeitpunkt des Übergangs, und nur
  für Ansprüche, die bis zum fünften Jahrestag des Betriebsübergangs entstehen.
* **Lösungsrecht bei Verschlechterung (`loesung_nur_bei_verschlechterung`):** Binnen eines Monats ab
  Erkennen, mit den Ansprüchen wie bei Arbeitgeberkündigung (§ 3 Abs 5).

**Annahmen:** (1) Fristen „innerhalb eines Monats“ werden aus Daten gerechnet: Sie enden am Tag, der dem Fristbeginn
(Ablehnung, Erkennen, Ablauf der gesetzten Frist) nach der Zahl entspricht, ein freier letzter Tag rückt ihn
(materielle Frist, `inFrist`). Der Fristbeginn ist Eingabe. (2) Beträge in Cent. (3) Ob wesentlich verschlechtert wurde, ist ein unbestimmter
Begriff und Parameter. (4) Fehlt bei § 5 Abs 1 der Vorbehalt, nimmt das Modell die Übernahme an
(Eintritt in die bestehenden Arbeitsverhältnisse nach § 3 Abs 1; **Schluss aus § 3 Abs 1, nicht aus dem
Wortlaut von § 5**). (5) Die Jahresfrist des § 4 Abs 1 und die fünf Jahre des § 6 Abs 2 sind Zeiträume, gerechnet bis
zum Ablauf des Jahrestags (§ 902 Abs 2 ABGB); ein freier Tag verschiebt nichts. § 6 Abs 2 ist so gelesen, dass der
Anspruch in den fünf Jahren entstehen muss.

## Nicht modelliert

* **Haftung nach § 6 Abs 1** (Veräußerer und Erwerber haften zur ungeteilten Hand für Verpflichtungen aus
  der Zeit vor dem Übergang; Grenze der Haftung nach RS0112978) ist zitiert, aber nicht modelliert;
  ebenso § 6 Abs 2 Satz 2 (Betriebspension, fünf Jahre).
* **Konkurs und Betriebsrat:** Die Ausnahme des § 3 Abs 2 gilt nach RS0108285 nur bei gerichtlich
  eröffnetem Konkurs; nach RS0120564 gehen Betriebsratsmitglieder auch im Konkurs über (Abfrage am
  5. Dezember 2026, hier nicht modelliert; das Modell kennt `konkurs` als Parameter ohne diese
  Unterscheidung).
* Ob ein Betriebsübergang vorliegt (RS0082749, Gesamtwürdigung); Kündigungsverbot wegen des Übergangs
  und Unionsrecht (Richtlinie 2001/23/EG); Informationspflichten über die Mitteilung nach Abs 3 hinaus
  (Frist, Form), Betriebsvereinbarungen (§§ 31, 32 ArbVG) und Rechtsfolge des Abs 5 Satz 2 im
  Einzelnen.
* Abs 6 (Feststellungsklage, Frist ab Rechtskraft), § 5 Abs 2 bis 4 (Unverfallbarkeitsbetrag,
  Rechnungszinssatz 7 % und 3 %), § 6 Abs 2 Satz 3 ff (Übertragung von Wertpapierdeckung, Haftung
  nur für die Differenz, Haftung endet nach einem Jahr), § 6 Abs 3 (Spaltung), die
  Haftung des Erwerbers nach § 1409 ABGB (Beschränkung auf das übernommene Vermögen).
* Das Konkurs- und Sanierungsverfahren selbst und die Haftung des Insolvenz-Entgelt-Fonds.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 6 AVRAG, OGH RS0082749, RS0126635, RS0112978 | `eintritt_ausser_konkurs`, `widerspruch_nur_bei_nichtuebernahme`, `kv_entgelt_nie_geschmaelert`, `uebergang_zeitraeume`

namespace AustrianLawLean.AVRAG.Betriebsuebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-! ## Eintritt des Erwerbers (§ 3 Abs 1 und 2) -/

/-- Insolvenzverfahren des Veräußerers, soweit § 3 Abs 2 AVRAG darauf abstellt. -/
inductive Verfahren where
  /-- Kein Verfahren, oder ein anderes als in Abs 2 genannt. -/
  | keines
  /-- Sanierungsverfahren **mit** Eigenverwaltung: Abs 2 nimmt es nicht aus. -/
  | sanierungMitEigenverwaltung
  /-- Sanierungsverfahren ohne Eigenverwaltung (Abs 2). -/
  | sanierungOhneEigenverwaltung
  /-- Konkursverfahren (Abs 2). -/
  | konkurs
  deriving DecidableEq, Repr

/-- Folge für die bestehenden Arbeitsverhältnisse. -/
inductive Eintritt where
  /-- Der Erwerber tritt als Arbeitgeber mit allen Rechten und Pflichten ein (Abs 1). -/
  | erwerberTrittEin
  /-- Abs 1 gilt nach Abs 2 nicht; was stattdessen gilt, steht nicht in § 3 (nicht modelliert). -/
  | abs1GiltNicht
  /-- Kein Betriebsübergang (Parameter): § 3 Abs 1 ist nicht anzuwenden. -/
  | keinBetriebsuebergang
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2 AVRAG. `uebergang` sagt, ob ein Betriebsübergang (Unternehmen, Betrieb oder
    Betriebsteil geht auf einen anderen Inhaber über) vorliegt (Parameter, RS0082749). -/
def eintritt (uebergang : Bool) (v : Verfahren) : Eintritt :=
  if !uebergang then .keinBetriebsuebergang
  else match v with
    | .sanierungOhneEigenverwaltung => .abs1GiltNicht
    | .konkurs => .abs1GiltNicht
    | .keines => .erwerberTrittEin
    | .sanierungMitEigenverwaltung => .erwerberTrittEin

/-- Bei einem Betriebsübergang tritt der Erwerber ein, außer im Sanierungsverfahren ohne
    Eigenverwaltung und im Konkursverfahren (Abs 2). -/
theorem eintritt_ausser_konkurs (v : Verfahren) :
    eintritt true v = .erwerberTrittEin ↔
      (v ≠ .konkurs ∧ v ≠ .sanierungOhneEigenverwaltung) := by
  cases v <;> simp [eintritt]

/-! ## Widerspruch und Lösungsrecht (§ 3 Abs 4 und 5) -/

/-- Widerspruchsrecht nach § 3 Abs 4: Der Erwerber übernimmt den kollektivvertraglichen Bestandschutz (§ 4) oder die betrieblichen Pensionszusagen
    (§ 5) nicht, und der Widerspruch erfolgt „innerhalb eines Monats“ ab der Ablehnung der Übernahme bzw. nach Ablauf der gesetzten Frist
    (`fristbeginn`); das Ende rückt an freien Tagen (materielle Frist, `inFrist`). -/
def widerspruchMoeglich (k : Fristkalender) (uebernimmtBestandschutz uebernimmtPension : Bool)
    (fristbeginn widerspruch : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (!uebernimmtBestandschutz || !uebernimmtPension))
    (inFrist k (fristbeginn.plusMonate 1) widerspruch)

/-- Übernimmt der Erwerber Bestandschutz und Pensionszusagen, gibt es keinen Widerspruch. -/
theorem widerspruch_nur_bei_nichtuebernahme (k : Fristkalender) (s w : Datum) :
    widerspruchMoeglich k true true s w = .nein := by
  cases h : inFrist k (s.plusMonate 1) w <;> simp [widerspruchMoeglich, Wertung.und, Wertung.ofBool, h]

/-- Lösungsrecht des Arbeitnehmers nach § 3 Abs 5 bei wesentlicher Verschlechterung durch den nach dem Übergang anzuwendenden Kollektivvertrag oder
    die Betriebsvereinbarungen: „innerhalb eines Monats ab dem Zeitpunkt, ab dem er die Verschlechterung erkannte oder erkennen mußte“ (`erkannt`). -/
def loesungsrecht (k : Fristkalender) (wesentlichVerschlechtert : Bool) (erkannt erklaerung : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool wesentlichVerschlechtert) (inFrist k (erkannt.plusMonate 1) erklaerung)

/-- Ohne wesentliche Verschlechterung gibt es das Lösungsrecht nicht. -/
theorem loesung_nur_bei_verschlechterung (k : Fristkalender) (e x : Datum) : loesungsrecht k false e x = .nein := by
  cases h : inFrist k (e.plusMonate 1) x <;> simp [loesungsrecht, Wertung.und, Wertung.ofBool, h]

/-- Grenztage (§ 3 Abs 4 und 5), Fristbeginn 10. März 2027: Der 10. April ist ein Samstag, rechtzeitig noch Montag, 12. April, am 13. April nicht mehr. -/
theorem widerspruch_und_loesung_grenztage :
    widerspruchMoeglich argKalender true false ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧
    widerspruchMoeglich argKalender true false ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein ∧
    widerspruchMoeglich argKalender false true ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = .ja ∧
    loesungsrecht argKalender true ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = .ja ∧
    loesungsrecht argKalender true ⟨2027, 3, 10⟩ ⟨2027, 4, 13⟩ = .nein := by
  decide +kernel

/-! ## Kollektivvertrag (§ 4) -/

/-- § 4 Abs 1 Satz 2: Eine Verschlechterung durch Einzelarbeitsvertrag ist gesperrt, wenn sie
    „innerhalb eines Jahres nach Betriebsübergang“ vereinbart wird: vom Übergangstag bis zum Ablauf des Jahrestags. Ein
    Zeitraum, ein freier Tag verschiebt nichts. `false` heißt nur:
    § 4 Abs 1 Satz 2 sperrt nicht, nicht, dass die Verschlechterung erlaubt ist. -/
def gesperrtNachAbs1Satz2 (zumNachteil : Bool) (uebergang vereinbart : Datum) : Bool :=
  zumNachteil && Datum.le uebergang vereinbart && Datum.le vereinbart (Datum.plusJahre uebergang 1)

/-- Innerhalb eines Jahres ist jede nachteilige Änderung durch Einzelvertrag gesperrt. -/
theorem sperre_ein_jahr (uebergang vereinbart : Datum) (h1 : Datum.le uebergang vereinbart = true)
    (h2 : Datum.le vereinbart (Datum.plusJahre uebergang 1) = true) :
    gesperrtNachAbs1Satz2 true uebergang vereinbart = true := by
  simp [gesperrtNachAbs1Satz2, h1, h2]

/-- Nach einem Jahr sperrt § 4 Abs 1 Satz 2 nicht mehr (das ist keine Erlaubnis, nur der Wegfall
    dieser Sperre). -/
theorem nach_einem_jahr_keine_sperre_aus_abs1 (zumNachteil : Bool) (uebergang vereinbart : Datum)
    (h : Datum.le vereinbart (Datum.plusJahre uebergang 1) = false) :
    gesperrtNachAbs1Satz2 zumNachteil uebergang vereinbart = false := by
  simp [gesperrtNachAbs1Satz2, h]

/-- § 4 Abs 2 Satz 1: das kollektivvertragliche Entgelt für die regelmäßige Arbeitsleistung in der
    Normalarbeitszeit nach dem Übergang, bei bisher `vorher` und nach dem neuen Kollektivvertrag
    `neuerKv` (Cent). Es darf nicht geschmälert werden. -/
def kvEntgeltNachUebergang (vorher neuerKv : Nat) : Nat := max vorher neuerKv

/-- Das kollektivvertragliche Entgelt ist nach dem Übergang nie niedriger als davor. -/
theorem kv_entgelt_nie_geschmaelert (vorher neuerKv : Nat) :
    vorher ≤ kvEntgeltNachUebergang vorher neuerKv := by
  unfold kvEntgeltNachUebergang; omega

/-- § 4 Abs 2 Satz 2: Bestandschutzregeln des Kollektivvertrags werden Inhalt des Arbeitsvertrags,
    wenn das Unternehmen des Veräußerers im Zusammenhang mit dem Übergang nicht weiter besteht. -/
def bestandschutzWirdVertragsinhalt (veraeussererBesteht : Bool) : Bool := !veraeussererBesteht

/-! ## Betriebliche Pensionszusage (§ 5 Abs 1) -/

/-- Schicksal einer auf Einzelvereinbarung beruhenden betrieblichen Pensionszusage. -/
inductive Pensionszusage where
  /-- Wird Inhalt des Arbeitsvertrags mit dem Erwerber. -/
  | uebernommen
  /-- Der Erwerber hat die Übernahme durch rechtzeitigen Vorbehalt abgelehnt (§ 5 Abs 1 Satz 2). -/
  | abgelehnt
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Bei Gesamtrechtsnachfolge wird die Zusage übernommen; sonst kann der Erwerber sie
    durch rechtzeitigen Vorbehalt ablehnen. Ohne Vorbehalt gilt die Übernahme (Schluss aus § 3
    Abs 1, siehe Annahme 4 im Dateikopf). -/
def pensionszusage (gesamtrechtsnachfolge vorbehalt : Bool) : Pensionszusage :=
  if gesamtrechtsnachfolge then .uebernommen
  else if vorbehalt then .abgelehnt
  else .uebernommen

/-- Der Gesamtrechtsnachfolger kann die Zusage nie ablehnen. -/
theorem gesamtrechtsnachfolge_nie_abgelehnt (vorbehalt : Bool) :
    pensionszusage true vorbehalt = .uebernommen := by
  simp [pensionszusage]

/-! ## Haftung (§ 6) -/

/-- Haftung des Veräußerers für Abfertigungsansprüche, die nach dem Betriebsübergang entstehen
    (§ 6 Abs 2 Satz 1): „fünf Jahre nach dem Betriebsübergang“ und nur mit dem fiktiven
    Abfertigungsanspruch im Zeitpunkt des Übergangs. Gelesen als Zeitraum: Der Anspruch muss bis zum Ablauf des fünften
    Jahrestags entstehen (Lesart; ob stattdessen die Geltendmachung befristet ist, sagt der Satz nicht), ein freier Tag
    verschiebt nichts. Für Ansprüche, die vor dem Übergang begründet wurden, gilt Abs 1, nicht diese Funktion.
    `tatsaechlich` ist der später entstandene Anspruch, `fiktiv` der fiktive Anspruch am Übergangsstichtag (Cent). Die
    Sonderregel bei übertragener Wertpapierdeckung (Satz 3 ff) ist nicht modelliert. -/
def veraeussererHaftungAbfertigung (uebergang entstehung : Datum) (fiktiv tatsaechlich : Nat) : Nat :=
  if Datum.le entstehung (Datum.plusJahre uebergang 5) then min tatsaechlich fiktiv else 0

/-- Der Veräußerer haftet nie mehr als den fiktiven Anspruch und nie mehr als den tatsächlichen. -/
theorem veraeusserer_haftung_hoechstens_fiktiv (uebergang entstehung : Datum) (fiktiv tats : Nat) :
    veraeussererHaftungAbfertigung uebergang entstehung fiktiv tats ≤ fiktiv ∧
    veraeussererHaftungAbfertigung uebergang entstehung fiktiv tats ≤ tats := by
  unfold veraeussererHaftungAbfertigung
  split <;> omega

/-- Nach fünf Jahren haftet der Veräußerer für nach dem Übergang entstehende Abfertigungsansprüche
    nicht mehr. -/
theorem veraeusserer_haftung_nach_fuenf_jahren_null (uebergang entstehung : Datum) (fiktiv tats : Nat)
    (h : Datum.le entstehung (Datum.plusJahre uebergang 5) = false) :
    veraeussererHaftungAbfertigung uebergang entstehung fiktiv tats = 0 := by
  simp [veraeussererHaftungAbfertigung, h]

/-- § 4 Abs 1 Satz 2 und § 6 Abs 2: Grenztage. Übergang am 1. 11. 2026: die Sperre gilt bis 1. 11. 2027 (Montag), die Haftung
    erfasst Ansprüche bis 1. 11. 2031 (Samstag; der freie Tag verschiebt nichts). -/
theorem uebergang_zeitraeume :
    gesperrtNachAbs1Satz2 true ⟨2026, 11, 1⟩ ⟨2027, 11, 1⟩ = true ∧
    gesperrtNachAbs1Satz2 true ⟨2026, 11, 1⟩ ⟨2027, 11, 2⟩ = false ∧
    gesperrtNachAbs1Satz2 true ⟨2026, 11, 1⟩ ⟨2026, 10, 31⟩ = false ∧
    veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2031, 11, 1⟩ 100 200 = 100 ∧
    veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2031, 11, 2⟩ 100 200 = 0 ∧
    veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2031, 11, 3⟩ 100 200 = 0 := by decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle drei Ausgänge von `eintritt`. -/
example : eintritt true .keines = .erwerberTrittEin := by decide
example : eintritt true .konkurs = .abs1GiltNicht := by decide
example : eintritt false .keines = .keinBetriebsuebergang := by decide

/-- Bei Sanierung mit Eigenverwaltung tritt der Erwerber ein, ohne Eigenverwaltung nicht. -/
example : eintritt true .sanierungMitEigenverwaltung = .erwerberTrittEin := by decide
example : eintritt true .sanierungOhneEigenverwaltung = .abs1GiltNicht := by decide



example : gesperrtNachAbs1Satz2 false ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = false := by decide

/-- Das neue Kollektivvertragsentgelt ist niedriger (2 800 statt 3 000 Euro): es bleibt bei 3 000. -/
example : kvEntgeltNachUebergang 300000 280000 = 300000 := by decide
example : kvEntgeltNachUebergang 300000 320000 = 320000 := by decide

example : bestandschutzWirdVertragsinhalt false = true := by decide
example : bestandschutzWirdVertragsinhalt true = false := by decide

example : pensionszusage false true = .abgelehnt := by decide
example : pensionszusage false false = .uebernommen := by decide
example : pensionszusage true true = .uebernommen := by decide

/-- Abfertigung: fiktiv 10 000 Euro, später 12 000 Euro; nach drei Jahren haftet der Veräußerer
    mit 10 000 Euro, nach sechs Jahren mit nichts; bei tatsächlich nur 8 000 Euro mit 8 000. -/
example : veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2029, 11, 1⟩ 1000000 1200000 = 1000000 := by decide
example : veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2032, 11, 1⟩ 1000000 1200000 = 0 := by decide
example : veraeussererHaftungAbfertigung ⟨2026, 11, 1⟩ ⟨2029, 11, 1⟩ 1000000 800000 = 800000 := by decide

end AustrianLawLean.AVRAG.Betriebsuebergang
