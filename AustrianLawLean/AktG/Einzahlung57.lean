import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.GmbHG.Stammeinlagen61

/-!
# Aktiengesellschaft: Säumige Aktionäre, Ausschluss und Vormänner (§§ 57 bis 60 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 57 (`NOR40109188`), § 58 (`NOR40109189`), § 59 (`NOR40109190`), § 60 (`NOR40109191`); Geltungsbeginn 1. August 2009. § 179 Abs 3 (`NOR40109300`), soweit § 59 darauf verweist. Gelesene Vorfassungen: `NOR40034185`, `NOR12027304`, `NOR12027305`, `NOR12027306`; für sie gibt das Modul keine Antwort.

Erklärungen der Begriffe: **Kaduzierung** ist der Ausschluss eines Aktionärs, der seine Einlage nicht zahlt; er verliert die Aktie und das schon Gezahlte. **Vormann** ist, wer die Aktie vor ihm gehalten hat.

Zitate:
* **§ 57 AktG:**
  * § 57 Abs 1 Satz 1: „Die Aktionäre haben die Einlagen nach Aufforderung durch den Vorstand einzuzahlen.“
  * § 57 Abs 1 Satz 2: „Die Aufforderung ist, wenn die Satzung nichts anderes bestimmt, gemäß § 18 zu veröffentlichen.“
  * § 57 Abs 2 Satz 1: „Aktionäre, die den eingeforderten Betrag nicht rechtzeitig einzahlen, haben ihn vom Eintritt der Fälligkeit an zu verzinsen.“
  * § 57 Abs 2 Satz 2: „Weitere Schadenersatzansprüche sind nicht ausgeschlossen.“
  * § 57 Abs 3: „Für den Fall nicht rechtzeitiger Einzahlung kann die Satzung Vertragsstrafen festsetzen.“
* **§ 58 AktG:**
  * § 58 Abs 1: „Aktionären, die den eingeforderten Betrag nicht rechtzeitig einzahlen, kann eine Nachfrist mit der Androhung gesetzt werden, daß sie nach Fristablauf ihrer Aktien und der geleisteten Einzahlungen für verlustig erklärt werden.“
  * § 58 Abs 2 Satz 1: „Die Nachfrist muß dreimal gemäß § 18 veröffentlicht werden; die erste Veröffentlichung muß mindestens drei Monate, die letzte mindestens einen Monat vor Fristablauf ergehen.“
  * § 58 Abs 2 Satz 2: „Ist die Übertragung der Aktien an die Zustimmung der Gesellschaft gebunden, so genügt an Stelle der Veröffentlichungen die einmalige Einzelaufforderung an die säumigen Aktionäre; dabei muß eine Nachfrist gewährt werden, die mindestens einen Monat seit dem Empfang der Aufforderung beträgt.“
  * § 58 Abs 3: „Aktionäre, die den eingeforderten Betrag trotzdem nicht zahlen, werden durch Veröffentlichung gemäß § 18 ihrer Aktien und der geleisteten Einzahlungen zugunsten der Gesellschaft für verlustig erklärt.“
  * § 58 Abs 4 Satz 1: „An Stelle der alten Urkunden werden neue ausgegeben; diese haben außer den geleisteten Teilzahlungen den rückständigen Betrag anzugeben.“
  * § 58 Abs 4 Satz 2: „Für den Ausfall der Gesellschaft an diesem Betrag oder an den später eingeforderten Beträgen haftet ihr der ausgeschlossene Aktionär.“
* **§ 59 AktG:**
  * § 59 Abs 1 Satz 1: „Jeder im Aktienbuch verzeichnete Vormann des ausgeschlossenen Aktionärs ist der Gesellschaft zur Zahlung des rückständigen Betrags verpflichtet, soweit dieser von seinen Nachmännern nicht zu erlangen ist.“
  * § 59 Abs 1 Satz 2: „Von der Zahlungsaufforderung an einen früheren Aktionär hat die Gesellschaft seinen unmittelbaren Vormann zu benachrichtigen.“
  * § 59 Abs 1 Satz 3: „Es wird vermutet, daß die Zahlung nicht zu erlangen ist, wenn sie nicht innerhalb eines Monats seit der Zahlungsaufforderung und der Benachrichtigung des Vormanns eingegangen ist.“
  * § 59 Abs 1 Satz 4: „Gegen Zahlung des rückständigen Betrags wird die neue Urkunde ausgehändigt.“
  * § 59 Abs 2: „Jeder Vormann ist nur zur Zahlung der Beträge verpflichtet, die binnen zwei Jahren eingefordert werden; die Frist beginnt mit dem Tag, an dem die Übertragung der Aktie zum Aktienbuch der Gesellschaft angemeldet wird.“
  * § 59 Abs 3 Satz 1: „Ist die Zahlung des rückständigen Betrags von Vormännern nicht zu erlangen, so hat die Gesellschaft die Aktie zum Börsenpreis durch Vermittlung eines Börsesensals und beim Fehlen eines Börsenpreises durch öffentliche Versteigerung zu verkaufen.“
  * § 59 Abs 3 Satz 2: „Im übrigen gilt § 179 Abs. 3 sinngemäß.“
* **§ 179 AktG:**
  * § 179 Abs 3 Satz 2: „Ist von der Versteigerung am Sitz der Gesellschaft kein angemessener Erfolg zu erwarten, so sind die Aktien zwecks Erzielung eines höheren Erlöses an einen anderen Ort zur Versteigerung zu übersenden.“
  * § 179 Abs 3 Satz 3: „Zeit, Ort und Gegenstand der Versteigerung sind zu veröffentlichen.“
  * § 179 Abs 3 Satz 4: „Die Beteiligten sind besonders zu benachrichtigen; die Benachrichtigung kann unterbleiben, wenn sie untunlich ist.“
  * § 179 Abs 3 Satz 5: „Veröffentlichung und Benachrichtigung müssen mindestens vierzehn Tage vor der Versteigerung ergehen.“
  * § 179 Abs 3 Satz 6: „Der Erlös ist den Beteiligten auszuzahlen oder, wenn ein Recht zur Hinterlegung besteht, zu hinterlegen.“
* **§ 60 AktG:**
  * § 60: „Die Aktionäre und ihre Vormänner können von ihren Leistungspflichten nach den §§ 49 und 59 nicht befreit werden, sie können gegen diese Pflichten eine Forderung an die Gesellschaft nicht aufrechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚AktG §57‘ bis ‚AktG §60‘ je 0 Rechtssätze; ‚Kaduzierung Aktien‘ 0; ‚Vormänner UND Aktien‘ 1 Entscheidungstext (3Ob196/98i, betrifft eine GmbH). Mit diesen Suchworten wurde zu den §§ 57 bis 60 nichts gefunden. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen (§§ 58 und 60):**

* **Aufrechnung der Gesellschaft:** § 60 verbietet dem Aktionär und dem Vormann die Aufrechnung; ob die Gesellschaft selbst aufrechnen darf, sagt der Text nicht. `befreiung60` gibt `nichtGeregelt` aus, für den Aufrechnungsvertrag `offen`.
* **Zurückgerechnete Frist:** Die Abstände von drei Monaten und einem Monat vor Fristablauf rechnen rückwärts; fällt der so bestimmte Tag auf einen freien Tag, ist offen, ob er noch genügt (`nachfristGenuegt58`).

## Befunde

* **Drei Veröffentlichungen (`nachfrist_abstaende_ag58`):** Die erste mindestens drei Monate, die letzte mindestens einen Monat vor Fristablauf; bei vinkulierten Aktien genügt statt dessen eine Aufforderung an den Säumigen mit mindestens einem Monat seit dem Empfang.
* **Ausschluss erst am Ende (`verlust_erst_nach_erklaerung_ag58`):** Nachfrist mit Androhung, fruchtloser Ablauf, veröffentlichte Erklärung.
* **Vormänner (`vormann_zwei_jahre_ag59`):** Nur, soweit vom Nachmann nicht zu erlangen, und nur für Beträge, die binnen zwei Jahren ab Anmeldung der Übertragung eingefordert werden. Nach einem Monat ohne Zahlung wird vermutet, dass nichts zu erlangen ist.
* **Versteigerung (`versteigerung_vierzehn_tage_ag59`):** Ohne Börsenpreis wird versteigert, angekündigt und dem Ausgeschlossenen mitgeteilt mindestens 14 Tage vorher.
* **Kein Erlass (`kein_erlass_ag60`):** Erlass und Aufrechnung durch den Zahlungspflichtigen befreien nicht.

**Annahmen:** (1) Beträge in Cent. (2) Eine Veröffentlichung genau drei Monate (einen Monat) vor Fristablauf genügt. (3) Ein freies Ende einer Zahlungsfrist oder des Zweijahreszeitraums rückt nach Art 5 EuFrÜb. (4) Die Frist für die Vermutung beginnt mit dem späteren von Zahlungsaufforderung und Benachrichtigung. (5) Beteiligter im Sinn des sinngemäß angewendeten § 179 Abs 3 ist der ausgeschlossene Aktionär.

## Nicht modelliert

* @nicht-modelliert p58/abs4/satz1: Inhalt der neuen Urkunden; keine Rechtsfolge.
* Aus § 179 Abs 3 der Verkauf selbst, den § 59 Abs 3 Satz 1 regelt; die übrigen Absätze des § 179 rechnet dieses Modul nicht.
* @nicht-modelliert p179/abs1: Kraftloserklärung bei der Kapitalherabsetzung; § 59 verweist nicht darauf.
* @nicht-modelliert p179/abs2: Verfahren der Kraftloserklärung bei der Kapitalherabsetzung; § 59 verweist nicht darauf.
* @nicht-modelliert p179/abs3/satz1: Verkauf der neuen Aktien bei der Kapitalherabsetzung; für § 59 regelt ihn dessen Abs 3 Satz 1.
* Die Höhe der Zinsen und die Art der Veröffentlichung nach § 18.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 58, 59, 60 AktG | `nachfrist_abstaende_ag58`, `verlust_erst_nach_erklaerung_ag58`, `vormann_zwei_jahre_ag59`, `kein_erlass_ag60`, `versteigerung_vierzehn_tage_ag59`

namespace AustrianLawLean.AktG.Einzahlung57

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.GmbHG.Stammeinlagen61 (Aufrechnung63)

/-- Erster Tag der gelesenen Fassungen. -/
def ab57 : Datum := ⟨2009, 8, 1⟩

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab57 then none else some x

/-! ## Einzahlung und Verzug (§ 57) -/

/-- **§ 57 Abs 1:** Muss der Aktionär die Einlage jetzt einzahlen? Nach Aufforderung durch den Vorstand, die gemäß § 18
    veröffentlicht ist oder, wenn die Satzung etwas anderes bestimmt, so wie sie es bestimmt. Ohne eine solche Aufforderung
    verlangt § 57 keine Zahlung.
    @key 10002070/p57/abs1/satz1
    @key 10002070/p57/abs1/satz2 -/
def zahlungGeschuldet57 (tag : Datum) (aufgefordert satzungBestimmtAnders nachSatzung nachParagraf18 : Bool) : Option Ausgang :=
  gelesen tag
    (if aufgefordert && (if satzungBestimmtAnders then nachSatzung else nachParagraf18) then .besteht else .nichtGeregelt)

/-- Die Folgen nicht rechtzeitiger Einzahlung. -/
structure Folgen57 where
  /-- Zinsen ab diesem Tag (`none`: keine). -/
  zinsenAb : Option Datum
  /-- Weitere Schadenersatzansprüche: nicht ausgeschlossen (`offen`: ob es sie gibt, folgt aus anderen Regeln). -/
  weitererSchadenMoeglich : Ausgang
  vertragsstrafe : Ausgang
  deriving DecidableEq

/-- **§ 57 Abs 2 und 3:** Was folgt, wenn der eingeforderte Betrag nicht rechtzeitig gezahlt wird? Zinsen ab Fälligkeit,
    weiterer Schadenersatz nicht ausgeschlossen (also möglich, nicht zugesprochen), Vertragsstrafe nur, wenn die Satzung sie
    festsetzt.
    @key 10002070/p57/abs2/satz1
    @key 10002070/p57/abs2/satz2
    @key 10002070/p57/abs3 -/
def folgenDesVerzugs57 (faellig : Datum) (rechtzeitig satzungSetztStrafeFest : Bool) : Option Folgen57 :=
  gelesen faellig
    (if rechtzeitig then { zinsenAb := none, weitererSchadenMoeglich := .nichtGeregelt, vertragsstrafe := .nichtGeregelt }
     else { zinsenAb := some faellig, weitererSchadenMoeglich := .offen,
            vertragsstrafe := if satzungSetztStrafeFest then .besteht else .nichtGeregelt })

/-! ## Nachfrist und Ausschluss (§ 58) -/

/-- Wie die Nachfrist bekannt gegeben wurde. -/
structure Nachfrist58 where
  /-- Die Übertragung der Aktien ist an die Zustimmung der Gesellschaft gebunden. -/
  vinkuliert : Bool
  /-- Die Tage der Veröffentlichungen. -/
  veroeffentlichungen : List Datum
  /-- Empfang einer Einzelaufforderung durch den Säumigen. -/
  einzelaufforderungEmpfangen : Option Datum
  /-- Ablauf der Nachfrist. -/
  fristende : Datum
  deriving DecidableEq

private def fruehester (l : List Datum) : Option Datum :=
  l.foldl (fun a d => match a with | none => some d | some x => some (if Datum.lt d x then d else x)) none

private def spaetester (l : List Datum) : Option Datum :=
  l.foldl (fun a d => match a with | none => some d | some x => some (if Datum.lt x d then d else x)) none

/-- Genügen die Veröffentlichungen? Mindestens drei, die erste mindestens drei Monate, die letzte mindestens einen Monat
    vor Fristablauf. -/
def veroeffentlichungenGenuegen58 (k : Fristkalender) (n : Nachfrist58) : Wertung :=
  match fruehester n.veroeffentlichungen, spaetester n.veroeffentlichungen with
  | some erste, some letzte =>
    Wertung.und (Wertung.ofBool (decide (3 ≤ n.veroeffentlichungen.length)))
      (Wertung.und ((Fristfunktion.rueckwaerts.ende k (monateZurueck n.fristende 3).toTag).rechtzeitig erste.toTag)
        ((Fristfunktion.rueckwaerts.ende k (monateZurueck n.fristende 1).toTag).rechtzeitig letzte.toTag))
  | _, _ => .nein

/-- **§ 58 Abs 2:** Ist die Nachfrist richtig gesetzt? Durch die Veröffentlichungen, bei vinkulierten Aktien auch durch
    die einmalige Einzelaufforderung mit mindestens einem Monat seit dem Empfang.
    @key 10002070/p58/abs2/satz1
    @key 10002070/p58/abs2/satz2 -/
def nachfristGenuegt58 (k : Fristkalender) (n : Nachfrist58) : Option Wertung :=
  gelesen n.fristende
    (Wertung.oder (veroeffentlichungenGenuegen58 k n)
      (match n.einzelaufforderungEmpfangen with
        | some e => Wertung.ofBool (n.vinkuliert && Datum.le (Datum.plusMonate e 1) n.fristende)
        | none => .nein))

/-- **§ 58:** Ist die Zahlung am Tag `zahlung` noch rechtzeitig vor Ablauf der Nachfrist? Ein freies Ende rückt. -/
def zahlungVorFristablauf58 (k : Fristkalender) (fristende zahlung : Datum) : Option Wertung :=
  gelesen zahlung ((Regel.zivilrecht.ende k fristende.toTag).rechtzeitig zahlung.toTag)

/-- **§ 58 Abs 1 und 3:** Sind Aktie und Einzahlungen verloren? Erst wenn die Nachfrist mit Androhung richtig gesetzt, sie
    ohne Zahlung abgelaufen und die Verlusterklärung veröffentlicht ist.
    @key 10002070/p58/abs1
    @key 10002070/p58/abs3 -/
def verlustig58 (tag : Datum) (androhung : Bool) (nachfristGenuegt : Wertung) (trotzdemNichtGezahlt erklaerungVeroeffentlicht : Bool) :
    Option Ausgang :=
  gelesen tag
    (match Wertung.und (Wertung.ofBool (androhung && trotzdemNichtGezahlt && erklaerungVeroeffentlicht)) nachfristGenuegt with
      | .ja => .besteht
      | .offen => .offen
      | .nein => .ausgeschlossen)

/-- **§ 58 Abs 4 Satz 2:** Wie viel haftet der Ausgeschlossene für den Ausfall? Den Ausfall, höchstens den Rückstand
    zusammen mit den später eingeforderten Beträgen. Wer nicht ausgeschlossen ist, fällt nicht unter diesen Satz (`none`);
    er schuldet die Einlage nach § 57.
    @key 10002070/p58/abs4/satz2 -/
def ausfallHaftung58 (tag : Datum) (ausgeschlossen : Bool) (rueckstand spaeterEingefordert ausfall : Nat) : Option Nat :=
  if ausgeschlossen then gelesen tag (min ausfall (rueckstand + spaeterEingefordert)) else none

/-! ## Vormänner (§ 59) -/

/-- **§ 59 Abs 1 Satz 2:** Muss die Gesellschaft den unmittelbaren Vormann benachrichtigen? Wenn sie einen früheren Aktionär
    zur Zahlung auffordert und dieser selbst einen Vormann hat. Sonst sagt der Satz nichts.
    @key 10002070/p59/abs1/satz2 -/
def benachrichtigungVormann59 (tag : Datum) (aufforderungAnFrueherenAktionaer hatUnmittelbarenVormann : Bool) : Option Ausgang :=
  gelesen tag (if aufforderungAnFrueherenAktionaer && hatUnmittelbarenVormann then .besteht else .nichtGeregelt)

/-- **§ 59 Abs 1 Satz 3 mit Satz 2:** Wird vermutet, dass die Zahlung nicht zu erlangen ist? Wenn sie nicht innerhalb
    eines Monats seit Zahlungsaufforderung und Benachrichtigung des Vormanns eingegangen ist. Ohne Benachrichtigung gibt
    es keine Vermutung. `stand` ist der Tag, für den gefragt wird.
    @key 10002070/p59/abs1/satz2
    @key 10002070/p59/abs1/satz3 -/
def vermutungNichtZuErlangen59 (k : Fristkalender) (aufforderung : Datum) (benachrichtigung zahlung : Option Datum)
    (stand : Datum) : Option Wertung :=
  gelesen aufforderung
    (match benachrichtigung with
      | none => .nein
      | some b =>
        let beginn := if Datum.lt aufforderung b then b else aufforderung
        let ende := Regel.zivilrecht.ende k (Datum.plusMonate beginn 1).toTag
        let eingegangen : Wertung := match zahlung with
          | some z => ende.rechtzeitig z.toTag
          | none => .nein
        Wertung.und (Wertung.nicht (ende.rechtzeitig stand.toTag)) (Wertung.nicht eingegangen))

/-- **§ 59 Abs 2:** Wird ein Betrag, eingefordert am Tag `forderung`, noch in den zwei Jahren seit der Anmeldung der
    Übertragung zum Aktienbuch eingefordert? Ein freies Ende rückt.
    @key 10002070/p59/abs2 -/
def binnenZweiJahren59 (k : Fristkalender) (anmeldung forderung : Datum) : Option Wertung :=
  gelesen forderung ((Regel.zivilrecht.ende k (Datum.plusJahre anmeldung 2).toTag).rechtzeitig forderung.toTag)

/-- **§ 59 Abs 1 Satz 1:** Wie viel schuldet ein Vormann des Ausgeschlossenen vom Rückstand? Nur der im Aktienbuch
    Verzeichnete, nur soweit
    von den Nachmännern nicht zu erlangen und nur für rechtzeitig eingeforderte Beträge. `none`: offen.
    @key 10002070/p59/abs1/satz1 -/
def vormannSchuld59 (tag : Datum) (imAktienbuch : Bool) (rechtzeitigEingefordert : Wertung) (rueckstand vonNachmaennernZuErlangen : Nat) :
    Option Nat :=
  match Wertung.und (Wertung.ofBool imAktienbuch) rechtzeitigEingefordert with
  | .ja => gelesen tag (rueckstand - vonNachmaennernZuErlangen)
  | .nein => gelesen tag 0
  | .offen => none

/-- **§ 59 Abs 1 Satz 4:** Wird die neue Urkunde ausgehändigt? Gegen Zahlung des ganzen Rückstands.
    @key 10002070/p59/abs1/satz4 -/
def neueUrkundeAushaendigen59 (tag : Datum) (rueckstand gezahlt : Nat) : Option Bool :=
  gelesen tag (decide (rueckstand ≤ gezahlt))

/-- Wie die Aktie verwertet wird. -/
inductive Verwertung59 where
  | boersensensal
  | oeffentlicheVersteigerung
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- **§ 59 Abs 3 Satz 1:** Wie wird die Aktie verkauft, wenn die Zahlung von Vormännern nicht zu erlangen ist? Zum
    Börsenpreis durch einen Börsesensal, ohne Börsenpreis durch öffentliche Versteigerung. Ist sie zu erlangen, sagt der
    Satz nichts.
    @key 10002070/p59/abs3/satz1 -/
def verwertung59 (tag : Datum) (vonVormaennernNichtZuErlangen : Wertung) (hatBoersenpreis : Bool) : Option Verwertung59 :=
  gelesen tag
    (match vonVormaennernNichtZuErlangen with
      | .ja => if hatBoersenpreis then .boersensensal else .oeffentlicheVersteigerung
      | .nein => .nichtGeregelt
      | .offen => .offen)

/-- Was bei der öffentlichen Versteigerung nach § 179 Abs 3 sinngemäß gilt. -/
structure Versteigerung59 where
  /-- Müssen die Aktien an einen anderen Ort übersendet werden? -/
  andererOrt : Ausgang
  /-- Sind Veröffentlichung und Benachrichtigung rechtzeitig (mindestens 14 Tage vorher)? -/
  ankuendigung : Wertung
  /-- Ist der Erlös zu hinterlegen? Sonst ist er auszuzahlen. -/
  hinterlegen : Bool
  deriving DecidableEq

/-- **§ 59 Abs 3 Satz 2 mit § 179 Abs 3:** Was gilt für die Versteigerung am Tag `versteigerung`? Ist am Sitz kein
    angemessener Erfolg zu erwarten, anderer Ort; Zeit, Ort und Gegenstand veröffentlichen und den Ausgeschlossenen
    benachrichtigen (außer wenn untunlich), beides mindestens 14 Tage vorher; Erlös auszahlen oder hinterlegen.
    @key 10002070/p59/abs3/satz2
    @key 10002070/p179/abs3/satz2
    @key 10002070/p179/abs3/satz3
    @key 10002070/p179/abs3/satz4
    @key 10002070/p179/abs3/satz5
    @key 10002070/p179/abs3/satz6 -/
def versteigerung59 (k : Fristkalender) (versteigerung : Datum) (veroeffentlicht benachrichtigt : Option Datum)
    (benachrichtigungUntunlich : Bool) (erfolgAmSitzZuErwarten : Wertung) (rechtZurHinterlegung : Bool) :
    Option Versteigerung59 :=
  let frist := Fristfunktion.rueckwaerts.ende k (versteigerung.toTag - 14)
  let rechtzeitig : Option Datum → Wertung
    | some d => frist.rechtzeitig d.toTag
    | none => .nein
  gelesen versteigerung
    { andererOrt := match erfolgAmSitzZuErwarten with
        | .ja => .nichtGeregelt
        | .nein => .besteht
        | .offen => .offen
      ankuendigung := Wertung.und (rechtzeitig veroeffentlicht)
        (Wertung.oder (Wertung.ofBool benachrichtigungUntunlich) (rechtzeitig benachrichtigt))
      hinterlegen := rechtZurHinterlegung }

/-! ## Keine Befreiung (§ 60) -/

/-- Auf welchem Weg der Schuldner seine Pflicht loswerden will. -/
inductive Weg60 where
  | erlass
  | aufrechnung (a : Aufrechnung63)
  deriving DecidableEq

/-- **§ 60:** Befreit der Weg von der Pflicht nach § 49 (Einzahlung) oder § 59 (Vormänner)? Erlass und Aufrechnung durch
    den Aktionär oder Vormann nicht. Aufrechnung durch die Gesellschaft: nicht geregelt; Vertrag: offen. Andere
    Pflichten erfasst § 60 nicht.
    @key 10002070/p60/t1 -/
def befreiung60 (tag : Datum) (pflichtNachParagraf49oder59 : Bool) (w : Weg60) : Option Ausgang :=
  gelesen tag
    (if !pflichtNachParagraf49oder59 then .nichtGeregelt
     else match w with
       | .erlass => .ausgeschlossen
       | .aufrechnung .einseitigDurchDenGesellschafter => .ausgeschlossen
       | .aufrechnung .einseitigDurchDieGesellschaft => .nichtGeregelt
       | .aufrechnung .aufrechnungsvertrag => .offen)

/-! ## Sätze -/

/-- Fristablauf 1. Juni 2026: erste Veröffentlichung spätestens am 1. März (ein Sonntag, offen bis zum Freitag davor),
    letzte spätestens am 1. Mai (Feiertag). -/
def beispielNachfrist58 : Nachfrist58 :=
  { vinkuliert := false, veroeffentlichungen := [⟨2026, 2, 16⟩, ⟨2026, 3, 16⟩, ⟨2026, 4, 15⟩],
    einzelaufforderungEmpfangen := none, fristende := ⟨2026, 6, 1⟩ }

theorem nachfrist_abstaende_ag58 :
    nachfristGenuegt58 argKalender beispielNachfrist58 = some .ja ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [⟨2026, 3, 2⟩, ⟨2026, 3, 16⟩, ⟨2026, 4, 15⟩] } =
      some .nein ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [⟨2026, 3, 1⟩, ⟨2026, 3, 16⟩, ⟨2026, 4, 15⟩] } =
      some .offen ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [⟨2026, 2, 16⟩, ⟨2026, 3, 16⟩, ⟨2026, 5, 4⟩] } =
      some .nein ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [⟨2026, 2, 16⟩, ⟨2026, 4, 15⟩] } = some .nein ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [] } = some .nein ∧
    nachfristGenuegt58 argKalender
      { beispielNachfrist58 with vinkuliert := true, veroeffentlichungen := [], einzelaufforderungEmpfangen := some ⟨2026, 5, 1⟩ } =
      some .ja ∧
    nachfristGenuegt58 argKalender
      { beispielNachfrist58 with vinkuliert := true, veroeffentlichungen := [], einzelaufforderungEmpfangen := some ⟨2026, 5, 2⟩ } =
      some .nein ∧
    nachfristGenuegt58 argKalender
      { beispielNachfrist58 with veroeffentlichungen := [], einzelaufforderungEmpfangen := some ⟨2026, 3, 1⟩ } = some .nein ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with fristende := ⟨2009, 7, 1⟩ } = none := by
  decide +kernel

/-- Verlust nur bei Androhung, genügender Nachfrist, Nichtzahlung und veröffentlichter Erklärung. Zahlung am Tag des
    Fristablaufs rechtzeitig; fällt er auf einen Sonntag, noch am Montag. -/
theorem verlust_erst_nach_erklaerung_ag58 :
    verlustig58 ⟨2026, 6, 2⟩ true .ja true true = some .besteht ∧
    verlustig58 ⟨2026, 6, 2⟩ false .ja true true = some .ausgeschlossen ∧
    verlustig58 ⟨2026, 6, 2⟩ true .nein true true = some .ausgeschlossen ∧
    verlustig58 ⟨2026, 6, 2⟩ true .ja false true = some .ausgeschlossen ∧
    verlustig58 ⟨2026, 6, 2⟩ true .ja true false = some .ausgeschlossen ∧
    verlustig58 ⟨2026, 6, 2⟩ true .offen true true = some .offen ∧
    zahlungVorFristablauf58 argKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = some .ja ∧
    zahlungVorFristablauf58 argKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .nein ∧
    zahlungVorFristablauf58 argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    ausfallHaftung58 ⟨2026, 6, 2⟩ true 300 100 500 = some 400 ∧
    ausfallHaftung58 ⟨2026, 6, 2⟩ true 300 100 250 = some 250 ∧
    ausfallHaftung58 ⟨2026, 6, 2⟩ false 300 100 500 = none ∧
    ausfallHaftung58 ⟨2026, 6, 2⟩ false 300 100 0 = none := by
  decide +kernel

/-- Folgen des Verzugs und Aufforderung: Zinsen ab Fälligkeit, Schadenersatz bleibt möglich, Strafe nur mit Satzung. -/
theorem verzug_folgen_ag57 :
    folgenDesVerzugs57 ⟨2026, 3, 2⟩ false true =
      some { zinsenAb := some ⟨2026, 3, 2⟩, weitererSchadenMoeglich := .offen, vertragsstrafe := .besteht } ∧
    folgenDesVerzugs57 ⟨2026, 3, 2⟩ false false =
      some { zinsenAb := some ⟨2026, 3, 2⟩, weitererSchadenMoeglich := .offen, vertragsstrafe := .nichtGeregelt } ∧
    folgenDesVerzugs57 ⟨2026, 3, 2⟩ true true =
      some { zinsenAb := none, weitererSchadenMoeglich := .nichtGeregelt, vertragsstrafe := .nichtGeregelt } ∧
    zahlungGeschuldet57 ⟨2026, 3, 2⟩ true false false true = some .besteht ∧
    zahlungGeschuldet57 ⟨2026, 3, 2⟩ false false false true = some .nichtGeregelt ∧
    zahlungGeschuldet57 ⟨2026, 3, 2⟩ true false true false = some .nichtGeregelt ∧
    zahlungGeschuldet57 ⟨2026, 3, 2⟩ true true true false = some .besteht ∧
    zahlungGeschuldet57 ⟨2026, 3, 2⟩ true true false true = some .nichtGeregelt := by
  decide

/-- Vormänner: Die Vermutung entsteht erst nach dem Monat (ab der späteren von Aufforderung und Benachrichtigung);
    Zahlung im Monat schließt sie aus. Zwei Jahre ab Anmeldung der Übertragung, einschließlich. -/
theorem vormann_zwei_jahre_ag59 :
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) none ⟨2026, 4, 9⟩ = some .nein ∧
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) none ⟨2026, 4, 10⟩ = some .ja ∧
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 9⟩ (some ⟨2026, 3, 2⟩) none ⟨2026, 4, 10⟩ = some .ja ∧
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) (some ⟨2026, 4, 9⟩) ⟨2026, 4, 20⟩ = some .nein ∧
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) (some ⟨2026, 4, 10⟩) ⟨2026, 4, 20⟩ = some .ja ∧
    vermutungNichtZuErlangen59 argKalender ⟨2026, 3, 2⟩ none none ⟨2026, 9, 1⟩ = some .nein ∧
    binnenZweiJahren59 argKalender ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    binnenZweiJahren59 argKalender ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ = some .nein ∧
    binnenZweiJahren59 argKalender ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    binnenZweiJahren59 argKalender ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    vormannSchuld59 ⟨2026, 3, 9⟩ true .ja 500 200 = some 300 ∧
    vormannSchuld59 ⟨2026, 3, 9⟩ true .nein 500 200 = some 0 ∧
    vormannSchuld59 ⟨2026, 3, 9⟩ false .ja 500 200 = some 0 ∧
    vormannSchuld59 ⟨2026, 3, 9⟩ true .offen 500 200 = none ∧
    neueUrkundeAushaendigen59 ⟨2026, 3, 9⟩ 500 500 = some true ∧
    neueUrkundeAushaendigen59 ⟨2026, 3, 9⟩ 500 499 = some false ∧
    verwertung59 ⟨2026, 3, 9⟩ .ja true = some .boersensensal ∧
    verwertung59 ⟨2026, 3, 9⟩ .ja false = some .oeffentlicheVersteigerung ∧
    verwertung59 ⟨2026, 3, 9⟩ .nein true = some .nichtGeregelt ∧
    verwertung59 ⟨2026, 3, 9⟩ .offen true = some .offen ∧
    benachrichtigungVormann59 ⟨2026, 3, 9⟩ true true = some .besteht ∧
    benachrichtigungVormann59 ⟨2026, 3, 9⟩ true false = some .nichtGeregelt ∧
    benachrichtigungVormann59 ⟨2026, 3, 9⟩ false true = some .nichtGeregelt := by
  decide +kernel

/-- Versteigerung am 22. April 2026: 14 Tage vorher ist der 8. April, ein Tag später ist zu spät; ohne
    Benachrichtigung nur, wenn sie untunlich ist; ohne angemessenen Erfolg am Sitz anderer Ort. -/
theorem versteigerung_vierzehn_tage_ag59 :
    versteigerung59 argKalender ⟨2026, 4, 22⟩ (some ⟨2026, 4, 8⟩) (some ⟨2026, 4, 8⟩) false .ja false =
      some { andererOrt := .nichtGeregelt, ankuendigung := .ja, hinterlegen := false } ∧
    versteigerung59 argKalender ⟨2026, 4, 22⟩ (some ⟨2026, 4, 9⟩) (some ⟨2026, 4, 8⟩) false .nein true =
      some { andererOrt := .besteht, ankuendigung := .nein, hinterlegen := true } ∧
    versteigerung59 argKalender ⟨2026, 4, 22⟩ (some ⟨2026, 4, 8⟩) (some ⟨2026, 4, 9⟩) false .offen false =
      some { andererOrt := .offen, ankuendigung := .nein, hinterlegen := false } ∧
    versteigerung59 argKalender ⟨2026, 4, 22⟩ (some ⟨2026, 4, 8⟩) none true .ja false =
      some { andererOrt := .nichtGeregelt, ankuendigung := .ja, hinterlegen := false } ∧
    versteigerung59 argKalender ⟨2026, 4, 22⟩ (some ⟨2026, 4, 8⟩) none false .ja false =
      some { andererOrt := .nichtGeregelt, ankuendigung := .nein, hinterlegen := false } ∧
    versteigerung59 argKalender ⟨2026, 4, 22⟩ none (some ⟨2026, 4, 8⟩) false .ja false =
      some { andererOrt := .nichtGeregelt, ankuendigung := .nein, hinterlegen := false } ∧
    versteigerung59 argKalender ⟨2009, 7, 31⟩ none none true .ja false = none := by
  decide +kernel

/-- Kein Erlass und keine Aufrechnung durch den Schuldner; die übrigen Wege und andere Pflichten regelt § 60 nicht. -/
theorem kein_erlass_ag60 :
    befreiung60 ⟨2026, 1, 1⟩ true .erlass = some .ausgeschlossen ∧
    befreiung60 ⟨2026, 1, 1⟩ true (.aufrechnung .einseitigDurchDenGesellschafter) = some .ausgeschlossen ∧
    befreiung60 ⟨2026, 1, 1⟩ true (.aufrechnung .einseitigDurchDieGesellschaft) = some .nichtGeregelt ∧
    befreiung60 ⟨2026, 1, 1⟩ true (.aufrechnung .aufrechnungsvertrag) = some .offen ∧
    befreiung60 ⟨2026, 1, 1⟩ false .erlass = some .nichtGeregelt ∧
    befreiung60 ⟨2009, 7, 31⟩ true .erlass = none := by
  decide

/-- Jede Funktion antwortet ab dem 1. August 2009 und nicht am Vortag. -/
theorem geltungstage_ag57 :
    (zahlungGeschuldet57 ⟨2009, 8, 1⟩ true false true true).isSome = true ∧
    zahlungGeschuldet57 ⟨2009, 7, 31⟩ true false true true = none ∧
    (benachrichtigungVormann59 ⟨2009, 8, 1⟩ true true).isSome = true ∧
    benachrichtigungVormann59 ⟨2009, 7, 31⟩ true true = none ∧
    (versteigerung59 argKalender ⟨2009, 8, 1⟩ none none true .ja false).isSome = true ∧
    (folgenDesVerzugs57 ⟨2009, 8, 1⟩ true true).isSome = true ∧
    folgenDesVerzugs57 ⟨2009, 7, 31⟩ true true = none ∧
    (nachfristGenuegt58 argKalender { beispielNachfrist58 with fristende := ⟨2009, 8, 1⟩ }).isSome = true ∧
    nachfristGenuegt58 argKalender { beispielNachfrist58 with fristende := ⟨2009, 7, 31⟩ } = none ∧
    (zahlungVorFristablauf58 argKalender ⟨2009, 9, 1⟩ ⟨2009, 8, 1⟩).isSome = true ∧
    zahlungVorFristablauf58 argKalender ⟨2009, 9, 1⟩ ⟨2009, 7, 31⟩ = none ∧
    (verlustig58 ⟨2009, 8, 1⟩ true .ja true true).isSome = true ∧
    verlustig58 ⟨2009, 7, 31⟩ true .ja true true = none ∧
    (ausfallHaftung58 ⟨2009, 8, 1⟩ true 1 1 1).isSome = true ∧
    ausfallHaftung58 ⟨2009, 7, 31⟩ true 1 1 1 = none ∧
    (vermutungNichtZuErlangen59 argKalender ⟨2009, 8, 1⟩ none none ⟨2010, 1, 1⟩).isSome = true ∧
    vermutungNichtZuErlangen59 argKalender ⟨2009, 7, 31⟩ none none ⟨2010, 1, 1⟩ = none ∧
    (binnenZweiJahren59 argKalender ⟨2009, 1, 1⟩ ⟨2009, 8, 1⟩).isSome = true ∧
    binnenZweiJahren59 argKalender ⟨2009, 1, 1⟩ ⟨2009, 7, 31⟩ = none ∧
    (vormannSchuld59 ⟨2009, 8, 1⟩ true .ja 1 0).isSome = true ∧
    vormannSchuld59 ⟨2009, 7, 31⟩ true .ja 1 0 = none ∧
    (neueUrkundeAushaendigen59 ⟨2009, 8, 1⟩ 1 1).isSome = true ∧
    neueUrkundeAushaendigen59 ⟨2009, 7, 31⟩ 1 1 = none ∧
    (verwertung59 ⟨2009, 8, 1⟩ .ja true).isSome = true ∧
    verwertung59 ⟨2009, 7, 31⟩ .ja true = none ∧
    (befreiung60 ⟨2009, 8, 1⟩ true .erlass).isSome = true ∧
    befreiung60 ⟨2009, 7, 31⟩ true .erlass = none := by
  decide +kernel

/-- Die letzte Veröffentlichung zählt, auch wenn sie nicht zuletzt genannt ist. -/
theorem letzte_veroeffentlichung_ag58 :
    nachfristGenuegt58 argKalender { beispielNachfrist58 with veroeffentlichungen := [⟨2026, 2, 16⟩, ⟨2026, 5, 4⟩, ⟨2026, 3, 16⟩] } =
      some .nein := by
  decide +kernel

end AustrianLawLean.AktG.Einzahlung57
