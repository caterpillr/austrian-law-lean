import AustrianLawLean.EStG.Wegzug
import AustrianLawLean.EStG.WegzugBetrieb
import AustrianLawLean.EStG.Krypto

/-!
# Wegzugsbesteuerung bei Kapitalvermögen und Kryptowährungen (§ 27 Abs 6 Z 1 lit a bis f, § 27a Abs 3 Z 2 lit b EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 27 (`NOR40282696`), § 27a
(`NOR40263362`), § 1 (`NOR40274820`), § 31 (`NOR40137548`), § 124b (`NOR40282710`, Z 384 und Z 493). Die Grundzüge (Tatbestand, Wert) stehen in
`EStG/Wegzug` (AP 87), die Ratenzahlung nach § 6 Z 6 in `EStG/WegzugBetrieb`.
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 27 `NOR40278425`, § 124b `NOR40280839`.

Zitate:
* **§ 1 Abs 2 EStG:** „Unbeschränkt steuerpflichtig sind jene natürlichen Personen, die im Inland einen
  Wohnsitz oder ihren gewöhnlichen Aufenthalt haben.“
* **§ 1 Abs 3 Satz 1 EStG:** „Beschränkt steuerpflichtig sind jene natürlichen Personen, die im Inland weder
  einen Wohnsitz noch ihren gewöhnlichen Aufenthalt haben.“
* **§ 27 Abs 6 Z 1 lit a EStG:** „Bei Wegzug einer natürlichen Person in einen EU/EWR-Staat ist auf Antrag
  über die dadurch entstandene Abgabenschuld im Abgabenbescheid nur abzusprechen, die Abgabenschuld jedoch
  bis zur tatsächlichen Veräußerung des Wirtschaftsgutes oder Derivates nicht festzusetzen. Dies gilt ebenso
  bei der unentgeltlichen Übertragung eines Wirtschaftsgutes oder Derivates an eine andere natürliche Person,
  die in einem EU/EWR-Staat ansässig ist.“
* **§ 27 Abs 6 Z 1 lit b EStG:** „Als tatsächliche Veräußerung gilt auch – ein späterer Wegzug oder die
  spätere Überführung des Wirtschaftsgutes oder Derivates in einen Staat, der von lit. a nicht erfasst ist
  oder – die Verletzung der Nachweispflicht (lit. f).“
* **§ 27 Abs 6 Z 1 lit c EStG:** „Die tatsächliche Veräußerung gilt als rückwirkendes Ereignis im Sinne des
  § 295a der Bundesabgabenordnung. § 205 der Bundesabgabenordnung ist nicht anzuwenden.“
* **§ 27 Abs 6 Z 1 lit d EStG:** „In allen nicht in lit. a genannten Fällen sind die § 6 Z 6 lit. c und d
  sinngemäß anzuwenden.“
* **§ 27 Abs 6 Z 1 lit e EStG:** „Im Falle der Entstehung des Besteuerungsrechts der Republik Österreich im
  Verhältnis zu anderen Staaten gilt der gemeine Wert als Anschaffungskosten. Erfolgt in den Fällen nicht
  festgesetzter Abgabenschuld ein Wiedereintritt in das Besteuerungsrecht der Republik Österreich, sind
  weiterhin die ursprünglichen Anschaffungskosten, höchstens aber die gemeinen Werte maßgeblich. Die spätere
  Veräußerung gilt nicht als rückwirkendes Ereignis im Sinne des § 295a der Bundesabgabenordnung. Weist der
  Steuerpflichtige nach, dass Wertsteigerungen im EU/EWR-Raum eingetreten sind, sind diese vom
  Veräußerungserlös abzuziehen.“
* **§ 27 Abs 6 Z 1 lit f EStG:** „Betragen in den Fällen der lit. a die gemäß § 27a Abs. 3 Z 2 lit. b erster
  Satz ermittelten Einkünfte in einem Veranlagungsjahr insgesamt mehr als 100 000 Euro, hat der
  Steuerpflichtige oder sein Rechtsnachfolger bis zur Festsetzung der Abgabenschuld dem zuständigen
  Finanzamt unter Angabe seiner aktuellen Anschrift schriftlich oder durch Übermittlung im Verfahren
  FinanzOnline nachzuweisen, dass noch kein die Festsetzung der Steuerschuld auslösendes Ereignis
  eingetreten ist (Nachweispflicht). Der Nachweis ist jährlich zu erbringen, ausgehend von dem Jahr, in dem
  die Abgabenschuld nicht festgesetzt wurde und hat jeweils bis zum Ablauf des folgenden Jahres zu erfolgen.
  Im Falle eines mangelhaften Nachweises hat das Finanzamt den Steuerpflichtigen aufzufordern, diesen
  innerhalb einer angemessenen Frist zu verbessern.“
* **§ 27a Abs 3 Z 2 lit b Satz 2 EStG:** „In den Fällen nicht festgesetzter Abgabenschuld (§ 27 Abs. 6 Z 1
  lit. a) sind zwischen Wegzug bzw. Übertragung und Veräußerung eingetretene Wertminderungen höchstens im
  Umfang der Bemessungsgrundlage bei Wegzug bzw. Übertragung zu berücksichtigen, soweit diese nicht in einem
  anderen Staat berücksichtigt werden.“
* **§ 27a Abs 3 Z 4 lit b EStG** (Kryptowährungen, gekürzt): „im Falle der Einschränkung des Besteuerungsrechts
  gilt Z 2 lit. b sinngemäß.“
* **§ 124b Z 493 lit b EStG:** „§ 27 Abs. 6 Z 1 lit. b und f in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2026
  treten mit 1. Juli 2026 in Kraft und sind für Nichtfestsetzungsanträge anzuwenden, über die in Bescheiden
  nach dem 30. Juni 2026 abgesprochen wurde.“ (Das Modell folgt der neuen Fassung; für ältere Bescheide mit
  mehr als 100 000 Euro nicht festgesetzter Schuld verlangt Z 493 lit a den Nachweis bis 31. Dezember 2026.)
* **§ 124b Z 384 lit a EStG** (Ende): „[…] treten mit 1. März 2022 in Kraft und sind erstmals auf
  Kryptowährungen anzuwenden, die nach dem 28. Februar 2021 angeschafft wurden.“ (In der Aufzählung steht
  auch § 27 Abs 6.)
* **§ 31 Abs 1 Satz 1 EStG:** „Spekulationsgeschäfte sind Veräußerungsgeschäfte von Wirtschaftsgütern des
  Privatvermögens, wenn die Einkünfte nicht gemäß § 27 oder § 30 steuerlich zu erfassen sind und der Zeitraum
  zwischen Anschaffung und Veräußerung nicht mehr als ein Jahr beträgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **EStR 2000 Rz 6156** (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 20.2.2.4.9, Kapitelfassung ab 21. 4. 2026; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-6156`; Quelle: Bundesministerium für Finanzen, Findok): „Bei Wegzug einer natürlichen Person in einen Staat der Europäischen Union oder des Europäischen Wirtschaftsraumes ist auf Grund eines Antrages (siehe sogleich in Rz 6156a) über die durch den Wegzug entstandene Steuerschuld im Abgabenbescheid nur abzusprechen, die Steuerschuld jedoch bis zur tatsächlichen Veräußerung der Beteiligung nicht festzusetzen (§ 27 Abs. 6 Z 1 lit. a EStG 1988).“ Und: „Das Antragsrecht steht dabei für jedes im Zeitpunkt des Wegzugs vorhandene Wirtschaftsgut oder Derivat gesondert zu.“ Verhältnis zum modellierten Gesetz (§ 27 Abs 6 Z 1 lit a EStG 1988, `NOR40278425`): **deckt** den Antrag, das bloße Absprechen und die Nichtfestsetzung bis zur tatsächlichen Veräußerung (`nichtfestsetzungMoeglich`), auch für die unentgeltliche Übertragung an eine in der EU oder im EWR ansässige natürliche Person (Satz 2 des Gesetzes). Die Randzahl **ergänzt** den Antrag je Wirtschaftsgut, den das Modell nicht je Gegenstand trennt (**offen**); sie spricht von der Veräußerung „der Beteiligung“, das Gesetz allgemein von Wirtschaftsgütern und Derivaten (die Randzahl ist insoweit **enger** im Wortlaut, nicht in der Sache).

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §27 Abs6" --gericht Vwgh` (2 Rechtssätze).
* **VwGH 2013/13/0038 (RS X01, ECLI:AT:VWGH:2016:2013130038.X01)** zu § 31 Abs 2 Z 2 alt, im Wortlaut: »Für die erfassten Transfers insbesondere innerhalb der Europäischen Union sollte ‚sichergestellt‘ werden, ‚dass nur tatsächlich realisierte Wertsteigerungen der Besteuerung unterliegen‘.« und: »Ein Vollzug der Regelung
  in einer Form, die für den Fall des Nichteintritts dieses Ereignisses zur selben steuerlichen Belastung
  wie im Fall seines Eintritts führt, kann nicht im Sinne des Gesetzes sein.« Der Rechtssatz zitiert das
  EuGH-Urteil vom 21. Mai 2015, C-657/13, Verder LabTec (EU:C:2015:331, Rn 43 bis 45) und die Änderung durch
  das Abgabenänderungsgesetz 2015 (BGBl. I Nr. 163). Er betrifft die alte Regelung; das Modell folgt dem
  heutigen Wortlaut (Nichtfestsetzung bis zur tatsächlichen Veräußerung).
* **VwGH Ro 2020/15/0016 (RS J05)**: siehe `EStG/Wegzug` (Z 1 regelt Rechtsfolgen bei Einschränkung des
  Besteuerungsrechts; die Ausnahmen der Z 2 setzen das Weiterbestehen der Steuerpflicht voraus).

## Befunde

* **Wer als natürliche Person auf Antrag in einen EU/EWR-Staat zieht, zahlt zunächst nichts; die Schuld hängt am
  Ereignis (`nichtfestsetzung_nur_auf_antrag_in_eu`, `nichtfestsetzung_nur_wenn`, `festsetzung_ausloeser`).**
  Das ist die geltende Fassung (lit a, zuletzt geändert durch BGBl. I Nr. 110/2023 und Nr. 43/2026), nicht
  nur die Ratenzahlung: Raten (lit d mit § 6 Z 6 lit c, d) gibt es nur in den Fällen, die **nicht** in lit a
  stehen, etwa bei der Übertragung an eine nicht natürliche Person in der EU oder bei sonstigen Umständen
  gegenüber einem EU/EWR-Staat; ein Drittstaat macht alles sofort fällig. Auslöser sind die tatsächliche
  Veräußerung, ein späterer Wegzug in einen Drittstaat und die Verletzung der Nachweispflicht; die Rückkehr
  ist keiner (`rueckkehr_kein_ausloeser`).
* **Die Nachweispflicht beginnt erst über 100 000 Euro Einkünfte in einem Veranlagungsjahr
  (`nachweispflicht_grenze`: „mehr als“, also `<`), der Nachweis für ein Jahr ist bis zum 31. Dezember des
  Folgejahres zu erbringen (`nachweis_frist_beispiel`).** Genau 100 000 Euro lösen sie nicht aus. Lit f sagt
  „ausgehend von dem Jahr, in dem die Abgabenschuld nicht festgesetzt wurde“. **Materialien** (ErläutRV 504 BlgNR
  28. GP, Budgetmaßnahmengesetz 2026, zu Z 1 und 3, § 27 Abs 6 Z 1 lit f): Der Nachweis soll „jährlich erbracht
  werden, ausgehend von dem Jahr, in dem die Abgabenschuld bescheidmäßig nicht festgesetzt wurde“, und zwar „jeweils
  bis zum Ablauf des der bescheidmäßigen Nichtfestsetzung folgenden Jahres“; im Beispiel: „Nichtfestsetzung der
  Abgabenschuld erfolgte im Jahr X1: der Nachweis ist erstmals bis zum 31.12.X2 zu erbringen“. Maßgeblich ist also
  das Jahr des Bescheids, der nicht festsetzt, nicht das Wegzugsjahr (Wegzug 2027, Bescheid 2028: erster Nachweis
  bis 31. 12. 2029 für den Stand zum 31. 12. 2028, `nachweis_bescheidjahr_beispiel`). Eine Entscheidung eines
  Gerichts oder einen Erlass dazu fand sich nicht (die EStR 2000 sind älter als die Regierungsvorlage und können dazu
  noch nichts enthalten). `nachweisFrist` nimmt das Bescheidjahr als Eingabe. Die Pflicht gilt für Bescheide nach dem
  30. Juni 2026 (§ 124b Z 493 lit b).
* **Die Wertminderung nach dem Wegzug mindert die Schuld höchstens bis null, nie darüber
  (`bemessung_nie_ueber_wegzugswert`, `verkauf_unter_kosten_keine_schuld`)**; steigt der Wert, bleibt die Schuld
  beim Wegzugswert (`verkauf_ueber_wegzugswert_gedeckelt`). Die Steuer auf die spätere Wertsteigerung im Ausland
  fällt in Österreich nicht an.
* **Bei Rückkehr nach nicht festgesetzter Schuld bleibt es bei den ursprünglichen Anschaffungskosten, höchstens
  beim gemeinen Wert (`wiedereintritt_ak_hoechstens_urspruenglich`)**; wer nach Besteuerung zurückkehrt, hat den
  gemeinen Wert als Anschaffungskosten (`zuzug_nach_besteuerung_neutral`). Wertsteigerungen im EU/EWR-Raum zieht
  das Gesetz vom Erlös ab (`einkuenfte_nach_rueckkehr_abzug`).
* **Kryptowährungen vor dem 1. März 2021 lösen nichts aus (`krypto_altbestand_kein_wegzug`)**: § 124b Z 384
  lit a lässt § 27 Abs 6 erst für Kryptowährungen gelten, die nach dem 28. Februar 2021 angeschafft wurden
  (Wortlaut). Wertpapier-Altbestand: § 31 hat heute keinen Wegzugstatbestand mehr (Abs 1 bis 4 kennen nur
  Spekulationsgeschäfte binnen eines Jahres), und § 27 Abs 6 spricht von Veräußerung „im Sinne der Abs. 3
  und 4“, die Z 185 lit a auf den Neubestand beschränkt. Das ist **Anwendung**, nicht im Wortlaut
  (`EStG/Wegzug`, `altbestand_kein_wegzugstatbestand`).
* **Einschränkung des Besteuerungsrechts heißt im Modell: nicht mehr unbeschränkt steuerpflichtig oder nach
  Abkommen im Ausland ansässig (`besteuerungsrecht_beibehalten_kein_wegzug`).** **Anwendung**: Der Wortlaut
  sagt nur „Umstände […], die zu einer Einschränkung des Besteuerungsrechtes […] führen“; Wohnsitz oder
  gewöhnlicher Aufenthalt im Inland (§ 1 Abs 2) sind die Anknüpfung, die Abkommensansässigkeit ist Parameter.

## Nicht modelliert

* Altbestand-Krypto, der nach dem 28. Februar 2022 zur Erzielung laufender Einkünfte verwendet wird, gilt
  als neu angeschafft (§ 124b Z 384 lit b); `einkuenfteKrypto` kennt das nicht. Ebenso nicht: die Option nach
  § 1 Abs 4 (Staatsangehörige der EU/EWR als unbeschränkt steuerpflichtig behandeln), die das Besteuerungsrecht
  beibehalten kann, und der Nachweis für ältere Bescheide (§ 124b Z 493 lit a).
* Doppelbesteuerungsabkommen im Einzelnen, Ansässigkeit nach Abkommen (nur als Wahrheitswert), Ermittlung des
  gemeinen Werts, Wegzug im Meldewesen (`MeldeG`: Abmeldung ist kein Wegzug im Sinn des § 1 EStG).
* Ob bei einer natürlichen Person ohne Antrag bei Wegzug in die EU Raten zustehen (Lit d spricht von „nicht in
  lit. a genannten Fällen“): im Modell **nein, sofort fällig**; Zweifelsfrage, zu klären.
* Ratenzahlung für Kapitalvermögen: lit d verweist „sinngemäß“ auf § 6 Z 6 lit c und d; ob Kapitalvermögen
  Anlagevermögen ist (fünf Jahre), steht nicht im Gesetz; **Annahme** fünf Jahre.
* Verlustausgleich der Wegzugsverluste im Einzelnen (hier: Saldo des Jahres), Mitteilungen der Bank, Anspruchszinsen
  (lit c: § 205 BAO nicht anzuwenden), Verjährung (die Judikatur nennt die absolute Verjährungsgrenze).
* Wegzug nicht natürlicher Personen im Einzelnen (nur Parameter `natuerlich`), Derivate und Stückzinsen,
  Wegzug über die Grenze des EWR-Abkommens mit Staaten ohne Amts- und Vollstreckungshilfe (Eingabe des Zielstaats).
* Aufschub bei der Einkommensteuererklärung, Antragstellung im Einzelnen (Wahrheitswert `antrag`).

**Änderung BGBl. I Nr. 129/2026** (§ 27 Abs 6 Z 1 lit f letzter Satz, `NOR40282696`, seit 29. Dezember 2026): „Erfolgt die Festsetzung ausschließlich aufgrund der Verletzung der Nachweispflicht, ist § 27a Abs. 3 Z 2 lit. b letzter Satz nicht anzuwenden, es sei denn, die Wirtschaftsgüter, für die die Festsetzung erfolgt ist, werden bis zum Ablauf der Beschwerdefrist gegen den ergangenen Festsetzungsbescheid veräußert.“ Modelliert in `bemessungBeiFestsetzung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 Abs 6 Z 1 lit a bis f, § 27a Abs 3 Z 2 lit b und Z 4 lit b, § 1, § 31 EStG, VwGH 2013/13/0038 | `nichtfestsetzung_nur_auf_antrag_in_eu`, `nachweispflicht_grenze`, `bemessung_nie_ueber_wegzugswert`, `wiedereintritt_ak_hoechstens_urspruenglich`

namespace AustrianLawLean.EStG.WegzugFolgen

open Wegzug WegzugBetrieb Grundlagen

/-! ## § 1: Anknüpfung an die unbeschränkte Steuerpflicht -/

/-- § 1 Abs 2: unbeschränkt steuerpflichtig ist, wer im Inland Wohnsitz oder gewöhnlichen Aufenthalt hat. -/
def unbeschraenkt (wohnsitzInland aufenthaltInland : Bool) : Bool := wohnsitzInland || aufenthaltInland

/-- Besteuerungsrecht eingeschränkt (**Anwendung** des § 27 Abs 6 Z 1): Die Person ist nach dem Wegzug nicht
    mehr unbeschränkt steuerpflichtig, oder sie ist nach einem Abkommen im Ausland ansässig. -/
def besteuerungsrechtEingeschraenkt (wohnsitzInland aufenthaltInland abkommenAnsaessigAusland : Bool) : Bool :=
  !unbeschraenkt wohnsitzInland aufenthaltInland || abkommenAnsaessigAusland

/-! ## Anlass und Schuld -/

/-- Anlass der Einschränkung des Besteuerungsrechts (§ 27 Abs 6 Z 1). -/
inductive Anlass where
  /-- Wegzug der Person in den Staat `ziel`. -/
  | wegzug (ziel : Zielstaat)
  /-- Unentgeltliche Übertragung an eine im Staat `ziel` ansässige Person (lit a Satz 2:
      `empfaengerNatuerlich`, andere natürliche Person). -/
  | uebertragungUnentgeltlich (empfaengerNatuerlich : Bool) (ziel : Zielstaat)
  /-- Sonstiger Umstand gegenüber dem Staat `ziel`. -/
  | sonstigerUmstand (ziel : Zielstaat)
  deriving DecidableEq, Repr

/-- Zielstaat des Anlasses. -/
def Anlass.ziel : Anlass → Zielstaat
  | .wegzug z => z
  | .uebertragungUnentgeltlich _ z => z
  | .sonstigerUmstand z => z

/-- Lit a: Nichtfestsetzung kommt in Betracht beim Wegzug in einen EU/EWR-Staat und bei der unentgeltlichen
    Übertragung an eine dort ansässige natürliche Person; sonstige Umstände sind nicht von lit a erfasst. -/
def nichtfestsetzungMoeglich : Anlass → Bool
  | .wegzug z => z.istEuEwr
  | .uebertragungUnentgeltlich n z => n && z.istEuEwr
  | .sonstigerUmstand _ => false

/-- Der Anlass als `Ausscheiden` aus `EStG/Wegzug` (Veräußerung zum gemeinen Wert). Das Argument von
    `Ausscheiden.wegzug` bedeutet dort „lit a greift“; hier hängt es von Rechtsform (`natuerlich`) und Anlass ab.
    `Wegzug.nichtFestgesetzt` bleibt die einzige Stelle, die Antrag und lit a verknüpft. -/
def Anlass.ausscheiden (natuerlich : Bool) (a : Anlass) : Ausscheiden :=
  .wegzug (natuerlich && nichtfestsetzungMoeglich a)

/-- Wie die Abgabenschuld behandelt wird. -/
inductive Abgabenschuld where
  /-- Festgesetzt und fällig. -/
  | sofortFaellig
  /-- Lit a: nicht festgesetzt bis zur tatsächlichen Veräußerung. -/
  | nichtFestgesetzt
  /-- Lit d mit § 6 Z 6 lit c, d: Raten (Anzahl der Jahre). -/
  | raten (anzahl : Nat)
  deriving DecidableEq, Repr

/-- Behandlung der Schuld: Auf Antrag und bei einer natürlichen Person, bei der lit a greift,
    Nichtfestsetzung; sonst auf Antrag in einen EU/EWR-Staat Raten (lit d, Annahme fünf Jahre); sonst sofort.
    `natuerlich`: Steuerpflichtiger ist eine natürliche Person. Die Nichtfestsetzung entscheidet
    `Wegzug.nichtFestgesetzt` (AP 87) über `Anlass.ausscheiden`. -/
def abgabenschuld (natuerlich : Bool) (a : Anlass) (antrag : Bool) : Abgabenschuld :=
  if Wegzug.nichtFestgesetzt (a.ausscheiden natuerlich) antrag then .nichtFestgesetzt
  else if antrag && a.ziel.istEuEwr then .raten (ratenAnzahl true)
  else .sofortFaellig

/-! ## Ereignisse, die die Schuld festsetzen -/

/-- Spätere Ereignisse bei nicht festgesetzter Schuld. -/
inductive Folge where
  /-- Tatsächliche Veräußerung. -/
  | veraeusserung
  /-- Späterer Wegzug oder Überführung in einen Staat, der von lit a nicht erfasst ist. -/
  | spaeterWegzugDrittstaat
  /-- Verletzung der Nachweispflicht. -/
  | nachweisVerletzt
  /-- Rückkehr (Wiedereintritt in das Besteuerungsrecht). -/
  | wiedereintritt
  /-- Nichts davon. -/
  | nichts
  deriving DecidableEq, Repr

/-- Lit b: Welche Ereignisse gelten als tatsächliche Veräußerung und setzen die Schuld fest? Die
    Rückkehr gehört nicht dazu (lit e). -/
def loestFestsetzungAus : Folge → Bool
  | .veraeusserung => true
  | .spaeterWegzugDrittstaat => true
  | .nachweisVerletzt => true
  | .wiedereintritt => false
  | .nichts => false

/-- Lit f: Nachweispflicht, wenn die Einkünfte des Veranlagungsjahres (Cent) „mehr als 100 000 Euro“
    betragen. -/
def nachweispflicht (einkuenfte : Int) : Bool := decide (10000000 < einkuenfte)

/-- Summe der nach § 27a Abs 3 Z 2 lit b erster Satz ermittelten Einkünfte mehrerer Wirtschaftsgüter. -/
def summeEinkuenfte (l : List Int) : Int := l.foldl (· + ·) 0

/-- Lit f: Der Nachweis für ein Jahr ist bis zum Ablauf des folgenden Jahres zu erbringen.
    `nachweisjahr`: das Jahr, in dem die Abgabenschuld nicht festgesetzt wurde, nach den Materialien (ErläutRV
    504 BlgNR 28. GP) das Jahr des Bescheids, der nicht festsetzt; danach jedes Jahr. -/
def nachweisFrist (nachweisjahr : Nat) : Datum := ⟨nachweisjahr + 1, 12, 31⟩

/-- Ist der Nachweis (Abgabetag) rechtzeitig? -/
def nachweisRechtzeitig (nachweisjahr : Nat) (abgabe : Datum) : Bool := Datum.le abgabe (nachweisFrist nachweisjahr)

/-- Lit f und b: Verletzt ist die Pflicht, wenn sie besteht und der Nachweis (auch nach Verbesserung auf
    Aufforderung des Finanzamts) nicht erbracht ist. -/
def nachweisVerletzt (pflicht erbracht : Bool) : Bool := pflicht && !erbracht

/-! ## Bemessung -/

/-- § 27a Abs 3 Z 2 lit b Satz 1: Bemessung (Cent) beim Wegzug, nie negativ als Schuld. -/
def wegzugBemessung (gemeinerWert ak : Nat) : Nat := (wert gemeinerWert ak).toNat

/-- § 27a Abs 3 Z 2 lit b Satz 2: Bemessung bei der späteren tatsächlichen Veräußerung zu `erloes` (Cent):
    Bemessung beim Wegzug minus die Wertminderung (gemeiner Wert beim Wegzug minus Erlös), die
    Wertminderung höchstens bis zur Bemessung. `anderswoBeruecksichtigt`: die Wertminderung wird in einem
    anderen Staat berücksichtigt (dann zählt sie hier nicht). -/
def bemessungNachVeraeusserung (gemeinerWert ak erloes : Nat) (anderswoBeruecksichtigt : Bool) : Nat :=
  let b := wegzugBemessung gemeinerWert ak
  b - (if anderswoBeruecksichtigt then 0 else beruecksichtigteWertminderung (gemeinerWert - erloes) b)

/-- Steuer (Cent) mit 27,5 % (§ 27a Abs 1) auf die Bemessung. -/
def steuerAufBemessung (bemessung : Nat) : Nat := bemessung * 275 / 1000

/-- Einkünfte aus Kryptowährungen beim Wegzug: § 27a Abs 3 Z 4 lit b zweiter Teilstrich (Z 2 lit b
    sinngemäß). Altbestand (vor dem 1. März 2021 angeschafft) nur **Anwendung**: nichts (siehe Dateikopf). -/
def einkuenfteKrypto (jahr monat : Nat) (a : Anlass) (gemeinerWert ak : Nat) : Int :=
  if Krypto.altbestand jahr monat then 0 else Wegzug.einkuenfte (a.ausscheiden true) gemeinerWert ak

/-! ## Rückkehr (lit e) -/

/-- Anschaffungskosten nach der Rückkehr: bei nicht festgesetzter Schuld die ursprünglichen, höchstens der
    gemeine Wert (Satz 2); nach Besteuerung der gemeine Wert (Satz 1, Entstehung des Besteuerungsrechts). -/
def akNachRueckkehr (nichtFestgesetzt : Bool) (ak gemeinerWertRueckkehr : Nat) : Nat :=
  wiedereintrittWert nichtFestgesetzt ak gemeinerWertRueckkehr

/-- Einkünfte (Cent) aus der Veräußerung nach der Rückkehr. Bei nicht festgesetzter Schuld werden
    nachgewiesene Wertsteigerungen im EU/EWR-Raum vom Erlös abgezogen (Satz 4; **Anwendung**: nur in diesem
    Fall, weil nach Besteuerung der gemeine Wert schon Ausgangswert ist). -/
def einkuenfteNachRueckkehr (nichtFestgesetzt : Bool) (erloes ak gemeinerWertRueckkehr steigerungEuEwr : Nat) : Int :=
  if nichtFestgesetzt then
    ((erloes : Int) - steigerungEuEwr) - akNachRueckkehr true ak gemeinerWertRueckkehr
  else (erloes : Int) - akNachRueckkehr false ak gemeinerWertRueckkehr

/-! ## Sätze -/

/-- Eine Wohnsitzaufgabe ohne Abkommensansässigkeit im Ausland beschränkt das Besteuerungsrecht;
    wer Wohnsitz oder Aufenthalt behält und nicht nach Abkommen im Ausland ansässig ist, nicht. -/
theorem besteuerungsrecht_beibehalten_kein_wegzug (w a : Bool) (h : unbeschraenkt w a = true) :
    besteuerungsrechtEingeschraenkt w a false = false := by
  simp [besteuerungsrechtEingeschraenkt, h]

/-- Nicht-Leerheit: Wer Wohnsitz und Aufenthalt aufgibt, ist eingeschränkt. -/
theorem wohnsitz_aufgegeben_eingeschraenkt :
    besteuerungsrechtEingeschraenkt false false false = true ∧
    besteuerungsrechtEingeschraenkt true false false = false ∧
    besteuerungsrechtEingeschraenkt true false true = true := by decide

/-- Nichtfestsetzung gibt es nur auf Antrag, nur für natürliche Personen und nur in einen EU/EWR-Staat. -/
theorem nichtfestsetzung_nur_auf_antrag_in_eu :
    abgabenschuld true (.wegzug .euEwr) true = .nichtFestgesetzt ∧
    abgabenschuld true (.wegzug .euEwr) false = .sofortFaellig ∧
    abgabenschuld true (.wegzug .drittstaat) true = .sofortFaellig ∧
    abgabenschuld true (.uebertragungUnentgeltlich true .euEwr) true = .nichtFestgesetzt ∧
    abgabenschuld true (.uebertragungUnentgeltlich false .euEwr) true = .raten 5 ∧
    abgabenschuld false (.wegzug .euEwr) true = .raten 5 ∧
    abgabenschuld true (.sonstigerUmstand .euEwr) true = .raten 5 ∧
    abgabenschuld true (.sonstigerUmstand .drittstaat) true = .sofortFaellig := by decide

/-- Eine Quelle der Wahrheit: `abgabenschuld` ergibt genau dann „nicht festgesetzt“, wenn `Wegzug.nichtFestgesetzt`
    (AP 87) für das aus dem Anlass gebildete `Ausscheiden` gilt. -/
theorem nichtfestsetzung_iff (n : Bool) (a : Anlass) (antrag : Bool) :
    abgabenschuld n a antrag = .nichtFestgesetzt ↔
      Wegzug.nichtFestgesetzt (a.ausscheiden n) antrag = true := by
  unfold abgabenschuld Anlass.ausscheiden Wegzug.nichtFestgesetzt
  cases h : (n && nichtfestsetzungMoeglich a) <;> cases antrag <;> cases a.ziel.istEuEwr <;> simp

/-- Nichtfestsetzung gibt es nur auf Antrag, nur für natürliche Personen und nur in einen EU/EWR-Staat
    (allgemein, nicht nur an Beispielen). -/
theorem nichtfestsetzung_nur_wenn (n : Bool) (a : Anlass) (antrag : Bool)
    (h : abgabenschuld n a antrag = .nichtFestgesetzt) :
    antrag = true ∧ n = true ∧ a.ziel.istEuEwr = true := by
  have h' := (nichtfestsetzung_iff n a antrag).1 h
  cases a with
  | wegzug z => cases z <;> cases n <;> cases antrag <;>
      simp_all [Wegzug.nichtFestgesetzt, Anlass.ausscheiden, nichtfestsetzungMoeglich, Anlass.ziel,
        Zielstaat.istEuEwr]
  | uebertragungUnentgeltlich e z => cases z <;> cases e <;> cases n <;> cases antrag <;>
      simp_all [Wegzug.nichtFestgesetzt, Anlass.ausscheiden, nichtfestsetzungMoeglich, Anlass.ziel,
        Zielstaat.istEuEwr]
  | sonstigerUmstand z => cases n <;> cases antrag <;>
      simp_all [Wegzug.nichtFestgesetzt, Anlass.ausscheiden, nichtfestsetzungMoeglich]

/-- Veräußerung, späterer Wegzug in einen Drittstaat und Verletzung der Nachweispflicht setzen die Schuld
    fest, die Rückkehr und „nichts“ nicht. -/
theorem festsetzung_ausloeser :
    loestFestsetzungAus .veraeusserung = true ∧ loestFestsetzungAus .spaeterWegzugDrittstaat = true ∧
    loestFestsetzungAus .nachweisVerletzt = true ∧ loestFestsetzungAus .wiedereintritt = false ∧
    loestFestsetzungAus .nichts = false := by decide

/-- Die Rückkehr setzt die Schuld nicht fest. -/
theorem rueckkehr_kein_ausloeser : loestFestsetzungAus .wiedereintritt = false := rfl

/-- Eine Verletzung der Nachweispflicht setzt die Schuld fest, und sie setzt die Pflicht voraus. -/
theorem nachweisverletzung_setzt_fest (p e : Bool) (h : nachweisVerletzt p e = true) :
    p = true ∧ loestFestsetzungAus .nachweisVerletzt = true := by
  cases p <;> cases e <;> simp_all [nachweisVerletzt, loestFestsetzungAus]

/-- Grenze: Genau 100 000 Euro (10 000 000 Cent) lösen die Nachweispflicht nicht aus, einen Cent mehr
    schon; Verluste nie. -/
theorem nachweispflicht_grenze :
    nachweispflicht 10000000 = false ∧ nachweispflicht 10000001 = true ∧ nachweispflicht (-500) = false := by
  decide

/-- Monotonie: Wer bei weniger Einkünften nachweisen muss, muss es bei mehr erst recht. -/
theorem nachweispflicht_monoton (a b : Int) (hab : a ≤ b) (h : nachweispflicht a = true) :
    nachweispflicht b = true := by
  simp only [nachweispflicht, decide_eq_true_eq] at *
  omega

/-- Nachweis für das Bescheidjahr 2027 ist bis zum 31. Dezember 2028 zu erbringen; Wegzug 2027 und Bescheid 2028
    heißt: Bescheidjahr 2028, erster Nachweis bis 31. Dezember 2029 (Materialien, Beispiel X1/X2). -/
theorem nachweis_frist_beispiel :
    nachweisFrist 2027 = ⟨2028, 12, 31⟩ ∧ nachweisRechtzeitig 2027 ⟨2028, 12, 31⟩ = true ∧
    nachweisRechtzeitig 2027 ⟨2029, 1, 2⟩ = false := by decide

/-- Wegzug im Juli 2027, Bescheid mit Nichtfestsetzung im Mai 2028: Maßgeblich ist 2028, der erste Nachweis ist bis
    zum 31. Dezember 2029 zu erbringen. -/
theorem nachweis_bescheidjahr_beispiel :
    nachweisFrist 2028 = ⟨2029, 12, 31⟩ ∧ nachweisRechtzeitig 2028 ⟨2029, 6, 1⟩ = true ∧
    nachweisRechtzeitig 2028 ⟨2030, 1, 2⟩ = false := by decide

/-- Nachweisverletzung: Ohne Pflicht nie, mit Pflicht nur ohne Nachweis. -/
theorem nachweisverletzung_beispiel :
    nachweisVerletzt false false = false ∧ nachweisVerletzt true true = false ∧
    nachweisVerletzt true false = true := by decide

/-- Die Bemessung bei späterer Veräußerung ist nie höher als beim Wegzug. -/
theorem bemessung_nie_ueber_wegzugswert (gw ak erloes : Nat) (b : Bool) :
    bemessungNachVeraeusserung gw ak erloes b ≤ wegzugBemessung gw ak := by
  unfold bemessungNachVeraeusserung
  dsimp only
  omega

/-- Ein Verkauf zu oder unter den Anschaffungskosten (ohne Berücksichtigung in einem anderen Staat) lässt
    keine Schuld übrig; Verluste entstehen daraus nicht. -/
theorem verkauf_unter_kosten_keine_schuld (gw ak erloes : Nat) (h : erloes ≤ ak) (hak : ak ≤ gw) :
    bemessungNachVeraeusserung gw ak erloes false = 0 := by
  unfold bemessungNachVeraeusserung beruecksichtigteWertminderung wegzugBemessung wert
  dsimp only
  simp only [Bool.false_eq_true, ite_false]
  omega

/-- Steigt der Wert nach dem Wegzug (Erlös mindestens gemeiner Wert beim Wegzug), bleibt die Bemessung
    beim Wegzugswert: Das Ausland bekommt die Steigerung, Österreich nur den Zuwachs bis zum Wegzug. -/
theorem verkauf_ueber_wegzugswert_gedeckelt (gw ak erloes : Nat) (h : gw ≤ erloes) (b : Bool) :
    bemessungNachVeraeusserung gw ak erloes b = wegzugBemessung gw ak := by
  unfold bemessungNachVeraeusserung beruecksichtigteWertminderung
  dsimp only
  have : gw - erloes = 0 := by omega
  simp [this]

/-- Beispiel: Kosten 20 000, Wegzugswert 100 000 Euro (Bemessung 80 000); Verkauf für 70 000 Euro:
    Bemessung 50 000 Euro; für 120 000 Euro: 80 000 Euro; für 15 000 Euro: null; wird die Wertminderung in
    einem anderen Staat berücksichtigt, bleibt es bei 80 000 Euro. -/
theorem bemessung_beispiele :
    bemessungNachVeraeusserung 10000000 2000000 7000000 false = 5000000 ∧
    bemessungNachVeraeusserung 10000000 2000000 12000000 false = 8000000 ∧
    bemessungNachVeraeusserung 10000000 2000000 1500000 false = 0 ∧
    bemessungNachVeraeusserung 10000000 2000000 7000000 true = 8000000 := by decide

/-- Steuer 27,5 % von 80 000 Euro sind 22 000 Euro. -/
theorem steuer_beispiel : steuerAufBemessung 8000000 = 2200000 := by decide

/-- Altbestand-Krypto löst nichts aus, Neubestand schon (gemeiner Wert 100 000, Kosten 20 000 Euro). -/
theorem krypto_altbestand_kein_wegzug :
    einkuenfteKrypto 2019 5 (.wegzug .euEwr) 10000000 2000000 = 0 ∧
    einkuenfteKrypto 2021 2 (.wegzug .drittstaat) 10000000 2000000 = 0 ∧
    einkuenfteKrypto 2021 3 (.wegzug .euEwr) 10000000 2000000 = 8000000 ∧
    einkuenfteKrypto 2023 4 (.wegzug .drittstaat) 10000000 2000000 = 8000000 := by decide

/-- Nach nicht festgesetzter Schuld sind die Anschaffungskosten nach der Rückkehr nie höher als die
    ursprünglichen und nie höher als der gemeine Wert. -/
theorem wiedereintritt_ak_hoechstens_urspruenglich (ak gw : Nat) :
    akNachRueckkehr true ak gw ≤ ak ∧ akNachRueckkehr true ak gw ≤ gw := by
  simp only [akNachRueckkehr, wiedereintrittWert, ite_true]
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Nach Besteuerung (Schuld festgesetzt) ist der gemeine Wert bei der Rückkehr der Ausgangswert: Ein
    Verkauf zu diesem Wert ergibt null Einkünfte. -/
theorem zuzug_nach_besteuerung_neutral (ak gw st : Nat) :
    einkuenfteNachRueckkehr false gw ak gw st = 0 := by
  simp [einkuenfteNachRueckkehr, akNachRueckkehr, wiedereintrittWert]

/-- Abzug nachgewiesener Wertsteigerungen im EU/EWR-Raum: Mehr Nachweis, nie mehr Einkünfte. -/
theorem einkuenfte_nach_rueckkehr_abzug (erloes ak gw s s' : Nat) (h : s ≤ s') :
    einkuenfteNachRueckkehr true erloes ak gw s' ≤ einkuenfteNachRueckkehr true erloes ak gw s := by
  simp only [einkuenfteNachRueckkehr, ite_true]
  omega

/-- Beispiel Rückkehr (Kosten 50 000, Wert bei Rückkehr 70 000 Euro, Verkauf für 65 000 Euro): bei nicht
    festgesetzter Schuld 15 000 Euro Einkünfte, bei Drittstaatswegzug (schon besteuert) minus 5 000 Euro; bei
    nachgewiesener Steigerung im EU/EWR-Raum von 8 000 Euro nur 7 000 Euro. -/
theorem rueckkehr_beispiele :
    einkuenfteNachRueckkehr true 6500000 5000000 7000000 0 = 1500000 ∧
    einkuenfteNachRueckkehr false 6500000 5000000 7000000 0 = -500000 ∧
    einkuenfteNachRueckkehr true 6500000 5000000 7000000 800000 = 700000 := by decide

/-! ## Festsetzung nur wegen Verletzung der Nachweispflicht (§ 27 Abs 6 Z 1 lit f letzter Satz) -/

/-- § 27 Abs 6 Z 1 lit f letzter Satz (BGBl. I Nr. 129/2026, in Kraft seit 29. Dezember 2026, ohne eigene
    Übergangsbestimmung): Erfolgt die Festsetzung ausschließlich aufgrund der Verletzung der Nachweispflicht, ist
    die Berücksichtigung späterer Wertminderungen (§ 27a Abs 3 Z 2 lit b letzter Satz) nicht anzuwenden, außer die
    Wirtschaftsgüter werden bis zum Ablauf der Beschwerdefrist gegen den Festsetzungsbescheid veräußert.
    Ergebnis: Bemessung in Cent. Lesart: maßgeblich ist der Tag der Festsetzung; vorher gilt die Wertminderung wie
    bisher.
    Stelle: § 27 Abs 6 Z 1 lit f letzter Satz. -/
def bemessungBeiFestsetzung (festsetzung : Datum) (nurNachweisVerletzt bisBeschwerdefristVeraeussert : Bool)
    (gemeinerWert ak erloes : Nat) (anderswoBeruecksichtigt : Bool) : Nat :=
  if Datum.le ⟨2026, 12, 29⟩ festsetzung && nurNachweisVerletzt && !bisBeschwerdefristVeraeussert then
    wegzugBemessung gemeinerWert ak
  else bemessungNachVeraeusserung gemeinerWert ak erloes anderswoBeruecksichtigt

theorem nachweis_wertminderung :
    bemessungBeiFestsetzung ⟨2028, 3, 1⟩ true false 100000 40000 70000 false = 60000 ∧
    bemessungBeiFestsetzung ⟨2028, 3, 1⟩ true true 100000 40000 70000 false = 30000 ∧
    bemessungBeiFestsetzung ⟨2028, 3, 1⟩ false false 100000 40000 70000 false = 30000 ∧
    bemessungBeiFestsetzung ⟨2026, 12, 28⟩ true false 100000 40000 70000 false = 30000 ∧
    bemessungBeiFestsetzung ⟨2026, 12, 29⟩ true false 100000 40000 70000 false = 60000 := by decide

end AustrianLawLean.EStG.WegzugFolgen
