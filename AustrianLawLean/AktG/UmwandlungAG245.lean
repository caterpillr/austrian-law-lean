import AustrianLawLean.AktG.UmwandlungGmbH239
import AustrianLawLean.AktG.PruefungAnmeldung
import AustrianLawLean.AktG.Nachgruendung45
import AustrianLawLean.AktG.Kapitalbindung52
import AustrianLawLean.GmbHG.Vertragsaenderung49

/-!
# Umwandlung einer GmbH in eine Aktiengesellschaft (§§ 245 bis 253 AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 245 (`NOR40109406`), § 246 (`NOR40109407`), § 247 (`NOR40109408`), § 248 (`NOR40109409`), § 249 (`NOR40109410`), § 250 (`NOR40109411`), § 251 (`NOR40109412`), § 252 (`NOR40109413`), seit 1. August 2009; § 253 (`NOR40091669`), seit 15. Dezember 2007, nach § 262 Abs 13 auf Umwandlungsbeschlüsse nach diesem Tag anzuwenden. Die Vorfassungen der §§ 245 und 247 (`NOR12038757`, `NOR12027492`, Stand 31. Juli 2009) stimmen im Wortlaut überein, § 253 bis 14. Dezember 2007 (`NOR12027498`) regelt stattdessen das Zurverfügungstellen der Aktien. Vor dem jeweils maßgebenden Tag antwortet das Modul nicht (`none`).

Zitate:
* **§ 245 AktG:**
  * § 245 Abs 1: „Eine Gesellschaft mit beschränkter Haftung kann durch Beschluß der Generalversammlung in eine Aktiengesellschaft umgewandelt werden.“
  * § 245 Abs 2 Satz 1: „Die Vorschriften des Gesetzes über Gesellschaften mit beschränkter Haftung über Abänderungen des Gesellschaftsvertrags sind anzuwenden.“
  * § 245 Abs 2 Satz 2: „Weiters ist dessen § 99 über besondere Zustimmungserfordernisse bei Verschmelzungen sinngemäß anzuwenden.“
  * § 245 Abs 2 Satz 3: „Sind Gesellschaftern außer der Leistung von Kapitaleinlagen noch andere Verpflichtungen gegenüber der Gesellschaft auferlegt und können diese Verpflichtungen wegen der einschränkenden Bestimmung des § 50 bei der Umwandlung nicht aufrechterhalten werden, so bedarf der Umwandlungsbeschluß zu seiner Wirksamkeit der Zustimmung dieser Gesellschafter.“
  * § 245 Abs 3: „Im Beschluß sind die Firma, die Art der Zusammensetzung des Vorstands und des Aufsichtsrats und die weiteren zur Durchführung der Umwandlung nötigen Abänderungen des Gesellschaftsvertrags festzusetzen.“
* **§ 246 AktG:**
  * § 246 Abs 1: „Die Gesellschafter, die für die Umwandlung gestimmt haben, sind in der Niederschrift namentlich anzuführen.“
  * § 246 Abs 2 Satz 1: „Die Gesellschafter haben den ersten Aufsichtsrat zu bestellen; die Bestellung bedarf notarieller Beurkundung.“
  * § 246 Abs 2 Satz 2: „Wenn ein Aufsichtsrat schon für die Gesellschaft mit beschränkter Haftung bestand, können sie seine Mitglieder im Amt bestätigen.“
  * § 246 Abs 3: „Die Geschäftsführer haben eine Bilanz aufzustellen, § 220 Abs. 3 gilt sinngemäß.“
* **§ 247 AktG:**
  * § 247 Abs 1: „Für die Umwandlung gelten, soweit sich aus den folgenden Vorschriften nichts anderes ergibt, die §§ 19, 20, 24 bis 27, §§ 31, 39 bis 47 sinngemäß; den Gründern stehen gleich die Gesellschafter, die für die Umwandlung gestimmt haben.“
  * § 247 Abs 2: „Im Bericht nach § 24 sind der Geschäftsverlauf und die Lage der Gesellschaft mit beschränkter Haftung darzulegen und die Bilanz des § 246 Abs. 3 zu erläutern.“
  * § 247 Abs 3 Satz 1: „Die Prüfung durch einen oder mehrere besondere Prüfer nach § 25 Abs. 2 hat in jedem Fall stattzufinden.“
  * § 247 Abs 3 Satz 2: „Sie hat sich namentlich darauf zu erstrecken, ob die Bilanz den gesetzlichen Vorschriften entsprechend aufgestellt ist.“
  * § 247 Abs 4: „Die Frist von zwei Jahren nach § 45 Abs. 1 wird von der Eintragung der Umwandlung in das Firmenbuch gerechnet.“
* **§ 248 AktG:**
  * § 248 Abs 1 Satz 1: „Zugleich mit dem Umwandlungsbeschluß sind die Vorstandsmitglieder zur Eintragung in das Firmenbuch anzumelden.“
  * § 248 Abs 1 Satz 2: „Eine Ausfertigung oder öffentlich beglaubigte Abschrift der Urkunden über die Bestellung des Vorstands und des Aufsichtsrats ist beizufügen.“
  * § 248 Abs 1 Satz 3: „Der Anmeldung sind ferner die Prüfungsberichte der Mitglieder des Vorstands und des Aufsichtsrats sowie der Prüfer nebst ihren urkundlichen Grundlagen beizufügen.“
  * § 248 Abs 2: „Der Anmeldung ist die Bilanz des § 246 Abs. 3 beizufügen.“
* **§ 249 AktG:**
  * § 249: „In die Veröffentlichung der Eintragung der Umwandlung sind ihr Inhalt und die Mitteilung nach dem sinngemäß anzuwendenden § 33 Abs. 2 aufzunehmen.“
* **§ 250 AktG:**
  * § 250 Satz 1: „Von der Eintragung der Umwandlung an besteht die Gesellschaft als Aktiengesellschaft weiter.“
  * § 250 Satz 2: „Das Stammkapital ist zum Grundkapital, die Geschäftsanteile sind zu Aktien geworden; die an einem Geschäftsanteil bestehenden Rechte Dritter bestehen an der Aktie weiter, die an seine Stelle tritt.“
* **§ 251 AktG:**
  * § 251: „Unverzüglich nach der Eintragung hat der Vorstand die gemäß § 246 Abs. 3 aufzustellende Bilanz gemäß § 18 zu veröffentlichen.“
* **§ 252 AktG:**
  * § 252: „Für den Umtausch der Geschäftsanteile gegen Aktien gilt § 67, bei Zusammenlegung von Geschäftsanteilen § 179 über die Kraftloserklärung von Aktien sinngemäß; einer Genehmigung des Gerichts bedarf es nicht.“
* **§ 253 AktG:**
  * § 253 Satz 1: „Jedem Gesellschafter, der gegen die Umwandlung Widerspruch zur Niederschrift erklärt hat, steht gegenüber der Gesellschaft oder einem Dritten, der die Barabfindung angeboten hat, das Recht auf angemessene Barabfindung gegen Hingabe seiner Aktien zu.“
  * § 253 Satz 2: „§ 244 Abs. 2 und 3 und § 234b gelten mit der Maßgabe sinngemäß, dass der Prüfungsbericht den Gesellschaftern zu übersenden ist.“
  * § 253 Satz 3: „Zwischen dem Tag der Aufgabe der Sendung zur Post und der Beschlussfassung muss mindestens ein Zeitraum von 14 Tagen liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu §§ 245 bis 248, § 250, § 251, § 252 (je 0), § 249 (2) und § 253 (1), alle gelesen; dazu die Suchworte ‚formwechselnde Umwandlung‘. VwGH (25. Dezember 2026): vier Rechtssätze zu § 245; VfGH: keine Treffer.

* **RS0049487** und **RS0049499** (§ 249) betreffen die Verschmelzung, **RS0038773** (§ 253, 1952) die frühere Fassung und das Verstaatlichungsrecht. Keiner ist auf diese Bestimmungen gerechnet.
* §§ 245, 250, VwGH 90/13/0027 (12. Juni 1991, Rechtssatz gelesen): »Die Umwandlung einer GmbH in eine AG bewirkt nicht, daß an die Stelle der bisherigen Rechtsperson eine andere tritt«. Ebenso VwGH 90/13/0028, 96/08/0291 und 2000/16/0027 (Identität bleibt). Stützt § 250 (`wirkung250`); ändert nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 99 GmbHG sinngemäß (§ 245 Abs 2 Satz 2):** Welche seiner Absätze bei einer Umwandlung ohne übernehmende Gesellschaft wie gelten, sagt der Satz nicht. Gerechnet werden Sonderrechte (Abs 1), Zustimmungsrecht (Abs 2), Vinkulierung durch die Satzung der AG (Abs 4) und die Zustimmung außerhalb der Versammlung (Abs 6, der Umwandlungsbeschluss statt des Verschmelzungsvertrags); Abs 3 und 5 setzen eine zweite Gesellschaft voraus: `offen` (`wortlautfrage99_245`).
* **Nebenleistungen (§ 245 Abs 2 Satz 3):** Ob eine Nebenverpflichtung aufrechterhalten werden kann, liest das Modul aus den Voraussetzungen des § 50 Abs 1 AktG (`Kapitalbindung52.nebenpflichtMoeglich50`); diese Fassung liest § 50 ab 1. August 2011, davor antwortet es nicht.
* **Bestätigung des Aufsichtsrats (§ 246 Abs 2 Satz 2):** Ob sie der notariellen Beurkundung bedarf, sagt der Satz nicht.
* **Prüfungsbericht (§ 253 Satz 2):** ‚mit der Maßgabe ..., dass der Prüfungsbericht den Gesellschaftern zu übersenden ist‘: die Frist dafür nennt Satz 3 für die Sendung (14 Tage).

## Befunde

* **GmbH zur AG (`umwandlungAG245`, `beschluss245`):** Die Generalversammlung beschließt wie eine Änderung des Gesellschaftsvertrags (drei Viertel der abgegebenen Stimmen, notarielle Beurkundung). Wer Sonderrechte verliert, ein Zustimmungsrecht hat oder durch vinkulierte Aktien gebunden wird, muss zustimmen (`zustimmung99_245_beispiele`).
* **Wie eine neue Gründung (§ 247):** Die Gründungsvorschriften gelten sinngemäß; wer dafür gestimmt hat, gilt als Gründer. Ein externer Prüfer ist **immer** nötig (`prueferNoetig247_unterschied`); die zwei Jahre für Nachgründungen laufen ab der Eintragung der Umwandlung.
* **Barabfindung (`anspruch253`):** Widerspruch zur Niederschrift und Gesellschafter bis zur Geltendmachung: Barabfindung gegen Hingabe der Aktien, nach den Regeln des § 234b. Der Prüfungsbericht wird übersandt und zwischen Aufgabe zur Post und Beschluss liegen mindestens 14 Tage (`beschlussRechtzeitig253`).

**Annahmen:** (1) Die 14 Tage des § 253 Satz 3 haben denselben Wortlaut wie § 97 Abs 1 Satz 2 GmbHG; gerechnet wie dort (`GmbHG.Verschmelzung96.beschlussRechtzeitig97`). (2) Der Beschluss wird wie nach §§ 49, 50 GmbHG gerechnet (`GmbHG.Vertragsaenderung49.beschlossen49`).

## Nicht modelliert

* @nicht-modelliert p246/abs1: Namentliche Anführung der Zustimmenden in der Niederschrift; die Folge für Gründerstellung rechnet § 247 Abs 1.
* @nicht-modelliert p246/abs3: Aufstellung der Bilanz durch die Geschäftsführer mit Verweis auf § 220 Abs 3; die Frist rechnet `bilanzRechtzeitig246`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 245, 246, 247, 248, 249, 250, 251, 252, 253 AktG | `beschluss245_beispiele`, `prueferNoetig247_unterschied`, `nachgruendung247_frist`, `anspruch253_wie_234b`, `beschlussRechtzeitig253_tage`

namespace AustrianLawLean.AktG.UmwandlungAG245

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.GruenderFirma (seit)
open AustrianLawLean.AktG.VerschmelzungGmbH234a (anspruch234b Ausschluss234b nachStichtag234)
open AustrianLawLean.AktG.UmwandlungGmbH239 (ab239 Umtausch242 umtausch242 Stueck241)

/-! ## Voraussetzungen (§ 245) -/

/-- **§ 245 Abs 1:** Kann die GmbH in eine AG umgewandelt werden? Durch Beschluss der Generalversammlung; ohne Beschluss sagt der Satz nichts.
    * @key p245/abs1 -/
def umwandlungAG245 (tag : Datum) (beschlossen : Bool) : Option Ausgang :=
  seit ab239 tag (if beschlossen then .besteht else .nichtGeregelt)

/-- **§ 245 Abs 2 Satz 1:** Die Vorschriften über Änderungen des Gesellschaftsvertrags (§§ 49, 50 GmbHG) gelten: Beschluss der Gesellschafter, notarielle
    Beurkundung, Mehrheit von drei Vierteln der abgegebenen Stimmen, vertragliche weitere Erfordernisse und die Zustimmung Betroffener nach § 50 Abs 4
    (`GmbHG.Vertragsaenderung49.beschlossen49`). Die Erfordernisse sind notwendig, nicht hinreichend.
    * @key p245/abs2/satz1 -/
def beschluss245 (tag : Datum) (b : GmbHG.Vertragsaenderung49.Beschluss49) : Option Ausgang :=
  (GmbHG.Vertragsaenderung49.beschlossen49 b).bind (seit ab239 tag)

/-- **§ 245 Abs 2 Satz 2 (Sonderrechte, § 99 Abs 1 GmbHG sinngemäß):** Wird ein vertragliches Sonderrecht beeinträchtigt und gewährt die AG keine
    gleichwertigen Rechte, braucht es die Zustimmung des Gesellschafters.
    * @key p245/abs2/satz2 -/
def sonderrechtZustimmung245 (tag : Datum) (beeintraechtigt gleichwertigeRechte : Wertung) (zugestimmt : Bool) : Option Ausgang :=
  seit ab239 tag (GmbHG.Verschmelzung96.zustimmungRechte99 true beeintraechtigt gleichwertigeRechte zugestimmt)

/-- **§ 245 Abs 2 Satz 2 (Zustimmungsrecht, § 99 Abs 2 GmbHG sinngemäß):** Hat ein Gesellschafter ein Zustimmungsrecht bei der Anteilsübertragung,
    bedarf der Beschluss seiner Zustimmung oder deren Ersetzung.
    * @key p245/abs2/satz2 -/
def zustimmungsrechtZustimmung245 (tag : Datum) (b : Option GmbHG.Verschmelzung96.Berechtigter99) (zugestimmt : Bool) (ersetzung : Ausgang) : Option Ausgang :=
  seit ab239 tag (GmbHG.Verschmelzung96.zustimmungVinkulierung99 b zugestimmt ersetzung)

/-- **§ 245 Abs 2 Satz 2 (§ 99 Abs 4 GmbHG sinngemäß):** Waren die Geschäftsanteile frei übertragbar und macht die Satzung der AG die Übertragung der
    Aktien von Voraussetzungen abhängig (etwa vinkulierte Namensaktien), braucht es die Zustimmung aller Gesellschafter. Unmögliche Zahlen: `none`.
    * @key p245/abs2/satz2 -/
def vinkulierungZustimmung245 (tag : Datum) (freiUebertragbar beschraenktBeiDerAG : Bool) (gesellschafter zustimmende : Nat) : Option Ausgang :=
  (GmbHG.Verschmelzung96.zustimmungAbs4_99 freiUebertragbar beschraenktBeiDerAG gesellschafter zustimmende).bind (seit ab239 tag)

/-- **§ 245 Abs 2 Satz 2 (§ 99 Abs 6 GmbHG sinngemäß):** Ist die außerhalb der Generalversammlung erteilte Zustimmung wirksam? Gerichtlich oder
    notariell beglaubigt und binnen drei Monaten nach dem Beschluss der Gesellschaft zugegangen (`GmbHG.Verschmelzung96.zustimmungAusserhalb99`).
    Lesart: An die Stelle des Verschmelzungsvertrags, der aufzunehmen ist, tritt der Umwandlungsbeschluss; fehlt er, höchstens `offen`.
    * @key p245/abs2/satz2 -/
def zustimmungAusserhalb245 (k : Fristkalender) (f : GmbHG.Verschmelzung96.Form99) (beschlussAufgenommen : Bool) (beschluss zugang : KalenderTag) :
    Option Ausgang :=
  seit ab239 beschluss.val (GmbHG.Verschmelzung96.zustimmungAusserhalb99 k f beschlussAufgenommen beschluss zugang)

/-- Die Absätze des § 99 GmbHG, deren sinngemäße Anwendung bei der Umwandlung offen ist. -/
inductive Absatz99_245 where
  /-- Abs 3: höhere Beschlussmehrheiten im Vertrag für einzelne Gegenstände. -/
  | abs3
  /-- Abs 5: noch nicht voll eingezahlte bar zu leistende Stammeinlagen. -/
  | abs5
  deriving DecidableEq, Repr

/-- **§ 245 Abs 2 Satz 2 (§ 99 Abs 3 und 5 GmbHG sinngemäß):** Beide setzen eine zweite (übernehmende oder übrige) Gesellschaft voraus, die es bei der
    Umwandlung nicht gibt. Liegt ihr Anlass vor (höhere Mehrheit im Vertrag bzw. offene Einlagen), ist die Folge darum `offen`, sonst ‚nicht geregelt‘.
    * @key p245/abs2/satz2 -/
def wortlautfrage99_245 (tag : Datum) (a : Absatz99_245) (hoehereMehrheitImVertrag offeneEinlagen : Bool) : Option Ausgang :=
  seit ab239 tag (if (match a with | .abs3 => hoehereMehrheitImVertrag | .abs5 => offeneEinlagen) then .offen else .nichtGeregelt)

/-- **§ 245 Abs 2 Satz 3:** Sind Gesellschaftern andere Verpflichtungen als Kapitaleinlagen auferlegt, die die AG wegen § 50 AktG nicht fortführen kann,
    braucht der Beschluss ihre Zustimmung (`ausgeschlossen` ohne sie). Fortführbar sind nach § 50 Abs 1 nur wiederkehrende, nicht in Geld bestehende
    Leistungen bei zustimmungsgebundenen Aktien; vor dem 1. August 2011 keine Antwort.
    * @key p245/abs2/satz3 -/
def nebenpflichtZustimmung245 (tag : Datum) (auferlegt uebertragungZustimmungsgebunden wiederkehrend nichtInGeld : Bool) (betroffeneZugestimmt : Bool) :
    Option Ausgang :=
  (Kapitalbindung52.nebenpflichtMoeglich50 tag uebertragungZustimmungsgebunden wiederkehrend nichtInGeld).bind (fun m =>
    seit ab239 tag (if !auferlegt || decide (m = .besteht) then .nichtGeregelt else notwendigeBedingung (Wertung.ofBool betroffeneZugestimmt)))

/-- Was der Beschluss festsetzen muss. -/
inductive Festsetzung245 where
  | firma
  | zusammensetzungVorstandUndAufsichtsrat
  | vertragsaenderungen
  deriving DecidableEq, Repr

/-- **§ 245 Abs 3:** Die fehlenden Festsetzungen.
    * @key p245/abs3 -/
def fehlendeFestsetzungen245 (tag : Datum) (firma zusammensetzung aenderungen : Bool) : Option (List Festsetzung245) :=
  seit ab239 tag ((if firma then [] else [.firma]) ++ (if zusammensetzung then [] else [.zusammensetzungVorstandUndAufsichtsrat])
    ++ (if aenderungen then [] else [.vertragsaenderungen]))

/-! ## Durchführung (§ 246) -/

/-- **§ 246 Abs 2 Satz 1:** Ist der erste Aufsichtsrat bestellt? Durch die Gesellschafter mit notarieller Beurkundung; sonst `ausgeschlossen`.
    * @key p246/abs2/satz1 -/
def ersterAufsichtsrat246 (tag : Datum) (durchGesellschafter notariellBeurkundet : Bool) : Option Ausgang :=
  seit ab239 tag (notwendigeBedingung (Wertung.ofBool (durchGesellschafter && notariellBeurkundet)))

/-- **§ 246 Abs 2 Satz 2:** Können die Gesellschafter die bisherigen Mitglieder im Amt bestätigen? Wenn schon für die GmbH ein Aufsichtsrat bestand
    (‚können‘); ohne Aufsichtsrat sagt der Satz nichts.
    * @key p246/abs2/satz2 -/
def bestaetigungMoeglich246 (tag : Datum) (aufsichtsratBestandBeiDerGmbH : Bool) : Option Ausgang :=
  seit ab239 tag (if aufsichtsratBestandBeiDerGmbH then .besteht else .nichtGeregelt)

/-- **§ 246 Abs 3 mit § 220 Abs 3 Satz 3:** Liegt der Stichtag der Bilanz höchstens neun Monate vor der Anmeldung? Dieselbe Frist wie bei § 240 Abs 2.
    * @key p246/abs3 -/
def bilanzRechtzeitig246 (k : Fristkalender) (stichtag anmeldung : KalenderTag) : Option Wertung :=
  UmwandlungGmbH239.bilanzRechtzeitig240 k stichtag anmeldung

/-! ## Gründungsprüfung (§ 247) -/

/-- **§ 247 Abs 1 erster Halbsatz:** Gilt der Paragraph sinngemäß für die Umwandlung? §§ 19, 20, 24 bis 27, 31 und 39 bis 47; andere sagt der Absatz
    nicht. Paragraphen mit Buchstaben (§ 28a, § 29a) sind mit der Nummer nicht erfasst.
    * @key p247/abs1 -/
def vorschrift247 (tag : Datum) (paragraf : Nat) : Option Ausgang :=
  seit ab239 tag (if paragraf = 19 || paragraf = 20 || paragraf = 31 || (24 ≤ paragraf && paragraf ≤ 27) || (39 ≤ paragraf && paragraf ≤ 47) then .besteht
    else .nichtGeregelt)

/-- Ein Gesellschafter mit seinem Stimmverhalten. -/
structure Gesellschafter247 where
  name : Nat
  dafuerGestimmt : Bool
  deriving DecidableEq, Repr

/-- **§ 247 Abs 1 zweiter Halbsatz:** Den Gründern gleich stehen die Gesellschafter, die für die Umwandlung gestimmt haben.
    * @key p247/abs1 -/
def gruender247 (tag : Datum) (gesellschafter : List Gesellschafter247) : Option (List Nat) :=
  seit ab239 tag ((gesellschafter.filter (fun g => g.dafuerGestimmt)).map (fun g => g.name))

/-- Angaben, die der Bericht nach § 24 bei der Umwandlung enthalten muss. -/
inductive Berichtsangabe247 where
  | geschaeftsverlauf
  | lageDerGmbH
  | erlaeuterungDerBilanz
  deriving DecidableEq, Repr

/-- **§ 247 Abs 2:** Was im Bericht nach § 24 fehlt.
    * @key p247/abs2 -/
def fehlendeBerichtsangaben247 (tag : Datum) (geschaeftsverlauf lage bilanzErlaeutert : Bool) : Option (List Berichtsangabe247) :=
  seit ab239 tag ((if geschaeftsverlauf then [] else [.geschaeftsverlauf]) ++ (if lage then [] else [.lageDerGmbH])
    ++ (if bilanzErlaeutert then [] else [.erlaeuterungDerBilanz]))

/-- **§ 247 Abs 3 Satz 1:** Braucht es besondere Prüfer nach § 25 Abs 2? Bei der Umwandlung in jedem Fall (bei der Gründung nur, wie § 25 Abs 2
    verlangt, `PruefungAnmeldung.gruendungsprueferNoetig25`).
    * @key p247/abs3/satz1 -/
def prueferNoetig247 (tag : Datum) : Option Ausgang :=
  seit ab239 tag .besteht

/-- Prüfungspunkte bei der Umwandlung. -/
inductive Pruefpunkt247 where
  | nach26 (p : PruefungAnmeldung.Pruefpunkt26)
  | bilanzGesetzmaessig
  deriving DecidableEq, Repr

/-- **§ 247 Abs 3 Satz 2:** Die Prüfung erstreckt sich ‚namentlich‘ auch auf die gesetzmäßige Aufstellung der Bilanz, zu den Punkten des § 26.
    * @key p247/abs3/satz2 -/
def pruefpunkte247 (tag : Datum) (sacheinlagenOderUebernahmen : Bool) : Option (List Pruefpunkt247) :=
  (PruefungAnmeldung.pruefpunkte26 tag sacheinlagenOderUebernahmen).bind (fun l => seit ab239 tag (l.map Pruefpunkt247.nach26 ++ [.bilanzGesetzmaessig]))

/-- **§ 247 Abs 4:** Fällt der Vertrag in die zwei Jahre nach § 45 Abs 1? Gerechnet ab der **Eintragung der Umwandlung** statt der der Gesellschaft. Für
    Eintragungen vor dem 1. August 2009 keine Antwort.
    * @key p247/abs4 -/
def inNachgruendungsfrist247 (v : Nachgruendung45.Vertrag45) (eintragungUmwandlung : Datum) : Option Bool :=
  seit ab239 eintragungUmwandlung (Nachgruendung45.inZweiJahren45 { v with eintragung := eintragungUmwandlung })

/-! ## Anmeldung (§ 248) -/

/-- Was der Anmeldung beizufügen ist. -/
inductive Beilage248 where
  | bestellungsurkunden
  | pruefungsberichteVorstand
  | pruefungsberichteAufsichtsrat
  | pruefungsberichtePruefer
  | urkundlicheGrundlagen
  | bilanz
  deriving DecidableEq, Repr

/-- **§ 248 Abs 1 Satz 1:** Sind die Vorstandsmitglieder zugleich mit dem Beschluss angemeldet? Ohne die Anmeldung `ausgeschlossen`.
    * @key p248/abs1/satz1 -/
def vorstandAngemeldet248 (tag : Datum) (angemeldet : Bool) : Option Ausgang :=
  seit ab239 tag (notwendigeBedingung (Wertung.ofBool angemeldet))

/-- **§ 248 Abs 1 Satz 2 und 3, Abs 2:** Die fehlenden Beilagen: Ausfertigung oder öffentlich beglaubigte Abschrift der Bestellungsurkunden, die Berichte
    der Mitglieder des Vorstands, des Aufsichtsrats und der Prüfer samt Grundlagen und die Bilanz.
    * @key p248/abs1/satz2
    * @key p248/abs1/satz3
    * @key p248/abs2 -/
def fehlendeBeilagen248 (tag : Datum) (vorhanden : List Beilage248) : Option (List Beilage248) :=
  seit ab239 tag ([Beilage248.bestellungsurkunden, .pruefungsberichteVorstand, .pruefungsberichteAufsichtsrat, .pruefungsberichtePruefer,
    .urkundlicheGrundlagen, .bilanz].filter (fun b => !vorhanden.contains b))

/-! ## Veröffentlichung (§ 249) -/

/-- Was in die Veröffentlichung der Eintragung aufzunehmen ist. -/
inductive Veroeffentlichungsteil249 where
  | inhaltDerEintragung
  | mitteilungNach33Abs2
  deriving DecidableEq, Repr

/-- **§ 249:** Was in der Veröffentlichung fehlt: der Inhalt der Eintragung und die Mitteilung nach dem sinngemäß anzuwendenden § 33 Abs 2.
    * @key p249/t1 -/
def fehlendeVeroeffentlichung249 (tag : Datum) (inhalt mitteilung33 : Bool) : Option (List Veroeffentlichungsteil249) :=
  seit ab239 tag ((if inhalt then [] else [.inhaltDerEintragung]) ++ (if mitteilung33 then [] else [.mitteilungNach33Abs2]))

/-! ## Wirkung, Bilanz, Umtausch (§§ 250 bis 252) -/

/-- **§ 250 Satz 1:** Von der Eintragung an besteht die Gesellschaft als AG weiter. Davor sagt der Satz nichts.
    * @key p250/t1/satz1 -/
def wirkung250 (eintragung : Option Datum) (tag : Datum) : Option Ausgang :=
  seit ab239 tag (match eintragung with
    | none => .nichtGeregelt
    | some e => if Datum.lt tag e then .nichtGeregelt else .besteht)

/-- **§ 250 Satz 2:** Was tritt am Tag `tag` an die Stelle? Ab der Eintragung wird das Stammkapital zum Grundkapital, der Geschäftsanteil zur Aktie, und
    das Recht eines Dritten am Anteil besteht an der Aktie weiter. Vor der Eintragung und für anderes sagt der Satz nichts (`none` innen).
    * @key p250/t1/satz2 -/
def nachfolger250 (eintragung : Option Datum) (tag : Datum) (s : Stueck241) : Option (Option Stueck241) :=
  (wirkung250 eintragung tag).map (fun w =>
    if w = .besteht then
      match s with
      | .stammkapital => some .grundkapital
      | .geschaeftsanteil => some .aktie
      | .rechtDritterAmGeschaeftsanteil => some .rechtDritterAnAktie
      | _ => none
    else none)

/-- **§ 251:** Die Bilanz ist ‚unverzüglich nach der Eintragung‘ zu veröffentlichen: vor der Eintragung ist sie nicht fällig (`offen`), danach richtet sich
    die Rechtzeitigkeit nach der Wertung ‚ohne Verzug‘.
    * @key p251/t1 -/
def bilanzUnverzueglich251 (eintragung veroeffentlichung : Datum) (ohneVerzug : Wertung) : Option Wertung :=
  seit ab239 eintragung (if Datum.lt veroeffentlichung eintragung then .offen else ohneVerzug)

/-- **§ 252:** Umtausch der Geschäftsanteile gegen Aktien: § 67, bei Zusammenlegung § 179; keine Genehmigung des Gerichts (wie § 242).
    * @key p252/t1 -/
def umtausch252 (tag : Datum) (zusammenlegung : Bool) : Option Umtausch242 :=
  umtausch242 tag zusammenlegung

/-! ## Barabfindung (§ 253) -/

/-- **§ 253 Satz 1 mit Satz 2 (§ 234b):** Barabfindung gegen Hingabe der Aktien nach Widerspruch zur Niederschrift, bei durchgehender
    Gesellschafterstellung bis zur Geltendmachung.
    * @key p253/t1/satz1 -/
def anspruch253 (beschluss : Datum) (widerspruch durchgehend : Bool) (a : Ausschluss234b) : Option Ausgang :=
  anspruch234b beschluss true widerspruch durchgehend a

/-- **§ 253 Satz 2:** Der Prüfungsbericht ist den Gesellschaftern zu übersenden: ohne Übersendung `ausgeschlossen` (Maßgabe nicht erfüllt).
    * @key p253/t1/satz2 -/
def pruefberichtUebersandt253 (beschluss : Datum) (uebersandt : Bool) : Option Ausgang :=
  nachStichtag234 beschluss (notwendigeBedingung (Wertung.ofBool uebersandt))

/-- **§ 253 Satz 2 mit § 244 Abs 2 (sinngemäß):** Ist der Bericht zur Barabfindung da? Wie bei der Umwandlung der AG (`bericht244`), an die Stelle der
    Hauptversammlung tritt die Generalversammlung. Für Generalversammlungen, die vor dem 1. August 2009 einberufen wurden, keine Antwort.
    * @key p253/t1/satz2 -/
def bericht253 (einberufen : Datum) (schriftlich begruendet vorgelegtDerGeneralversammlung : Bool) : Option Ausgang :=
  UmwandlungGmbH239.bericht244 einberufen schriftlich begruendet vorgelegtDerGeneralversammlung

/-- **§ 253 Satz 2 mit § 244 Abs 3 (sinngemäß):** Braucht es den sachverständigen Prüfer? Wie bei § 244 (`pruefungNoetig244`); die Vorlage des Berichts
    ersetzt hier die Übersendung (`pruefberichtUebersandt253`).
    * @key p253/t1/satz2 -/
def pruefungNoetig253 (einberufen : Datum) (ausnahmeNach234b : Bool) : Option Ausgang :=
  UmwandlungGmbH239.pruefungNoetig244 einberufen ausnahmeNach234b

/-- **§ 253 Satz 3:** Liegen mindestens 14 Tage zwischen Aufgabe zur Post und Beschluss? Wie § 97 Abs 1 Satz 2 GmbHG (beide Zählweisen, sonst `offen`).
    * @key p253/t1/satz3 -/
def beschlussRechtzeitig253 (k : Fristkalender) (post beschluss : KalenderTag) : Option Wertung :=
  nachStichtag234 beschluss.val (GmbHG.Verschmelzung96.beschlussRechtzeitig97 k post beschluss)

/-! ## Sätze -/

private def k26 : Fristkalender := argKalender .offen

/-- Ohne Beschluss nichts; Festsetzungen. -/
theorem umwandlungAG245_beispiele :
    umwandlungAG245 ⟨2026, 1, 1⟩ true = some .besteht ∧ umwandlungAG245 ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
      umwandlungAG245 ⟨2009, 7, 31⟩ true = none ∧
      fehlendeFestsetzungen245 ⟨2026, 1, 1⟩ false true false = some [.firma, .vertragsaenderungen] ∧
      fehlendeFestsetzungen245 ⟨2026, 1, 1⟩ true false true = some [.zusammensetzungVorstandUndAufsichtsrat] := by decide

private def b245 : GmbHG.Vertragsaenderung49.Beschluss49 :=
  ⟨.beschlussDerGesellschafter, .notarielleBeurkundung, false, false, .sonstige, none, 75, 25, 0, false, .ja, .keiner, 2, 2, 0, 0⟩

/-- Wie eine Änderung des Gesellschaftsvertrags: drei Viertel der abgegebenen Stimmen, notarielle Beurkundung, kein Eingriff ohne Zustimmung der
    Betroffenen. -/
theorem beschluss245_beispiele :
    beschluss245 ⟨2026, 1, 1⟩ b245 = some .nichtGeregelt ∧ beschluss245 ⟨2026, 1, 1⟩ { b245 with ja := 74, nein := 26 } = some .ausgeschlossen ∧
      beschluss245 ⟨2026, 1, 1⟩ { b245 with form := .andere } = some .ausgeschlossen ∧
      beschluss245 ⟨2026, 1, 1⟩ { b245 with eingriff := .leistungsvermehrung, betroffene := 1 } = some .ausgeschlossen ∧
      beschluss245 ⟨2026, 1, 1⟩ { b245 with vertragKnuepftAnWeitere := true, weitereErfuellt := .nein } = some .ausgeschlossen ∧
      beschluss245 ⟨2009, 7, 31⟩ b245 = none := by decide +kernel

/-- Vinkulierung bei der AG: alle müssen zustimmen; außerhalb der Versammlung beglaubigt und binnen drei Monaten; Abs 3 und 5 offen. -/
theorem zustimmung99_245_beispiele :
    vinkulierungZustimmung245 ⟨2026, 1, 1⟩ true true 3 2 = some .ausgeschlossen ∧ vinkulierungZustimmung245 ⟨2026, 1, 1⟩ true true 3 3 = some .nichtGeregelt ∧
      vinkulierungZustimmung245 ⟨2026, 1, 1⟩ false true 3 0 = some .nichtGeregelt ∧ vinkulierungZustimmung245 ⟨2026, 1, 1⟩ true false 3 0 = some .nichtGeregelt ∧
      vinkulierungZustimmung245 ⟨2026, 1, 1⟩ true true 0 0 = none ∧ vinkulierungZustimmung245 ⟨2009, 7, 31⟩ true true 3 3 = none ∧
      zustimmungAusserhalb245 k26 .notariellBeglaubigt true (kt 2026 9 8) (kt 2026 12 9) = some .besteht ∧
      zustimmungAusserhalb245 k26 .notariellBeglaubigt true (kt 2026 9 8) (kt 2026 12 10) = some .ausgeschlossen ∧
      zustimmungAusserhalb245 k26 .andere true (kt 2026 9 8) (kt 2026 10 1) = some .ausgeschlossen ∧
      zustimmungAusserhalb245 k26 .gerichtlichBeglaubigt false (kt 2026 9 8) (kt 2026 10 1) = some .offen ∧
      zustimmungAusserhalb245 k26 .notariellBeglaubigt true (kt 2009 7 31) (kt 2009 9 1) = none ∧
      wortlautfrage99_245 ⟨2026, 1, 1⟩ .abs3 true false = some .offen ∧ wortlautfrage99_245 ⟨2026, 1, 1⟩ .abs3 false true = some .nichtGeregelt ∧
      wortlautfrage99_245 ⟨2026, 1, 1⟩ .abs5 false true = some .offen ∧ wortlautfrage99_245 ⟨2026, 1, 1⟩ .abs5 true false = some .nichtGeregelt ∧
      wortlautfrage99_245 ⟨2009, 7, 31⟩ .abs5 false true = none := by decide +kernel

/-- Sonderrechte und Zustimmungsrecht wie nach § 99 GmbHG; Nebenleistungen, die die AG nicht fortführen kann. -/
theorem sonderzustimmungen245_beispiele :
    sonderrechtZustimmung245 ⟨2026, 1, 1⟩ .ja .nein false = some .ausgeschlossen ∧ sonderrechtZustimmung245 ⟨2026, 1, 1⟩ .ja .ja false = some .nichtGeregelt ∧
      zustimmungsrechtZustimmung245 ⟨2026, 1, 1⟩ (some .gesellschafter) false .ausgeschlossen = some .ausgeschlossen ∧
      zustimmungsrechtZustimmung245 ⟨2026, 1, 1⟩ (some .gesellschafter) true .ausgeschlossen = some .nichtGeregelt ∧
      nebenpflichtZustimmung245 ⟨2026, 1, 1⟩ true false true true false = some .ausgeschlossen ∧
      nebenpflichtZustimmung245 ⟨2026, 1, 1⟩ true false true true true = some .nichtGeregelt ∧
      nebenpflichtZustimmung245 ⟨2026, 1, 1⟩ true true true true false = some .nichtGeregelt ∧
      nebenpflichtZustimmung245 ⟨2026, 1, 1⟩ false false false false false = some .nichtGeregelt ∧
      nebenpflichtZustimmung245 ⟨2010, 1, 1⟩ true false true true false = none := by decide

/-- Erster Aufsichtsrat nur notariell; Bestätigung nur, wenn es einen gab. -/
theorem aufsichtsrat246_beispiele :
    ersterAufsichtsrat246 ⟨2026, 1, 1⟩ true false = some .ausgeschlossen ∧ ersterAufsichtsrat246 ⟨2026, 1, 1⟩ false true = some .ausgeschlossen ∧
      ersterAufsichtsrat246 ⟨2026, 1, 1⟩ true true = some .nichtGeregelt ∧ bestaetigungMoeglich246 ⟨2026, 1, 1⟩ true = some .besteht ∧
      bestaetigungMoeglich246 ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧ vorstandAngemeldet248 ⟨2026, 1, 1⟩ false = some .ausgeschlossen := by decide

/-- Der externe Prüfer ist bei der Umwandlung immer nötig, bei der Gründung nur bei Vorteilen oder Sacheinlagen. -/
theorem prueferNoetig247_unterschied :
    prueferNoetig247 ⟨2026, 1, 1⟩ = some .besteht ∧ PruefungAnmeldung.gruendungsprueferNoetig25 ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧
      prueferNoetig247 ⟨2009, 7, 31⟩ = none := by decide

/-- Sinngemäß: §§ 19, 20, 24 bis 27, 31, 39 bis 47; § 28 und § 33 nicht. Gründer sind die, die dafür gestimmt haben. -/
theorem vorschriften247_beispiele :
    vorschrift247 ⟨2026, 1, 1⟩ 19 = some .besteht ∧ vorschrift247 ⟨2026, 1, 1⟩ 20 = some .besteht ∧ vorschrift247 ⟨2026, 1, 1⟩ 21 = some .nichtGeregelt ∧
      vorschrift247 ⟨2026, 1, 1⟩ 27 = some .besteht ∧ vorschrift247 ⟨2026, 1, 1⟩ 28 = some .nichtGeregelt ∧ vorschrift247 ⟨2026, 1, 1⟩ 31 = some .besteht ∧
      vorschrift247 ⟨2026, 1, 1⟩ 33 = some .nichtGeregelt ∧ vorschrift247 ⟨2026, 1, 1⟩ 39 = some .besteht ∧ vorschrift247 ⟨2026, 1, 1⟩ 47 = some .besteht ∧
      vorschrift247 ⟨2026, 1, 1⟩ 48 = some .nichtGeregelt ∧
      gruender247 ⟨2026, 1, 1⟩ [⟨1, true⟩, ⟨2, false⟩, ⟨3, true⟩] = some [1, 3] := by decide

/-- Bericht und Prüfungspunkte: die Bilanz wird mitgeprüft. -/
theorem bericht247_beispiele :
    fehlendeBerichtsangaben247 ⟨2026, 1, 1⟩ true false false = some [.lageDerGmbH, .erlaeuterungDerBilanz] ∧
      fehlendeBerichtsangaben247 ⟨2026, 1, 1⟩ false true true = some [.geschaeftsverlauf] ∧
      pruefpunkte247 ⟨2026, 1, 1⟩ false = some [.nach26 .angaben, .bilanzGesetzmaessig] ∧
      pruefpunkte247 ⟨2026, 1, 1⟩ true = some [.nach26 .angaben, .nach26 .wert, .bilanzGesetzmaessig] := by decide

/-- Die zwei Jahre zählen ab der Eintragung der Umwandlung, nicht ab der der Gesellschaft. -/
theorem nachgruendung247_frist :
    inNachgruendungsfrist247 { Nachgruendung45.beispiel45 with eintragung := ⟨2015, 1, 1⟩, tag := ⟨2028, 5, 4⟩ } ⟨2026, 5, 4⟩ = some true ∧
      inNachgruendungsfrist247 { Nachgruendung45.beispiel45 with eintragung := ⟨2015, 1, 1⟩, tag := ⟨2028, 5, 5⟩ } ⟨2026, 5, 4⟩ = some false ∧
      inNachgruendungsfrist247 Nachgruendung45.beispiel45 ⟨2009, 7, 31⟩ = none ∧
      Nachgruendung45.inZweiJahren45 { Nachgruendung45.beispiel45 with eintragung := ⟨2015, 1, 1⟩, tag := ⟨2028, 5, 4⟩ } = false := by decide

/-- Beilagen: ohne alle fehlen sechs, mit allen keine. -/
theorem beilagen248_beispiele :
    (fehlendeBeilagen248 ⟨2026, 1, 1⟩ []).map List.length = some 6 ∧
      fehlendeBeilagen248 ⟨2026, 1, 1⟩ [.bestellungsurkunden, .pruefungsberichteVorstand, .pruefungsberichteAufsichtsrat, .pruefungsberichtePruefer,
        .urkundlicheGrundlagen] = some [.bilanz] := by decide

/-- Wirkung ab der Eintragung; Bilanz danach unverzüglich; Umtausch wie § 242. -/
theorem wirkung250_beispiele :
    wirkung250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = some .besteht ∧ wirkung250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = some .nichtGeregelt ∧
      wirkung250 none ⟨2026, 5, 4⟩ = some .nichtGeregelt ∧
      bilanzUnverzueglich251 ⟨2026, 5, 4⟩ ⟨2026, 5, 10⟩ .ja = some .ja ∧ bilanzUnverzueglich251 ⟨2026, 5, 4⟩ ⟨2026, 12, 1⟩ .nein = some .nein ∧
      bilanzUnverzueglich251 ⟨2026, 5, 4⟩ ⟨2026, 5, 3⟩ .ja = some .offen ∧
      umtausch252 ⟨2026, 1, 1⟩ false = some ⟨.p67, .ausgeschlossen⟩ := by decide

/-- Veröffentlichung, Nachfolge der Stücke (umgekehrt zu § 241) und die sinngemäße Anwendung des § 244. -/
theorem sinngemaess253_beispiele :
    fehlendeVeroeffentlichung249 ⟨2026, 1, 1⟩ false false = some [.inhaltDerEintragung, .mitteilungNach33Abs2] ∧
      fehlendeVeroeffentlichung249 ⟨2026, 1, 1⟩ true false = some [.mitteilungNach33Abs2] ∧ fehlendeVeroeffentlichung249 ⟨2009, 7, 31⟩ true true = none ∧
      nachfolger250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .stammkapital = some (some .grundkapital) ∧
      nachfolger250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .geschaeftsanteil = some (some .aktie) ∧
      nachfolger250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .rechtDritterAmGeschaeftsanteil = some (some .rechtDritterAnAktie) ∧
      nachfolger250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .aktie = some none ∧ nachfolger250 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ .stammkapital = some none ∧
      bericht253 ⟨2026, 1, 1⟩ true true false = some .ausgeschlossen ∧ bericht253 ⟨2026, 1, 1⟩ true true true = some .nichtGeregelt ∧
      bericht253 ⟨2009, 7, 31⟩ true true true = none ∧ pruefungNoetig253 ⟨2026, 1, 1⟩ false = some .besteht := by decide

/-- Die Barabfindung des § 253 ist die des § 234b. -/
theorem anspruch253_wie_234b (b : Datum) (w d : Bool) (a : Ausschluss234b) :
    anspruch253 b w d a = anspruch234b b true w d a ∧ anspruch253 ⟨2026, 1, 1⟩ true true .keiner = some .besteht ∧
      anspruch253 ⟨2026, 1, 1⟩ true false .keiner = some .ausgeschlossen ∧ pruefberichtUebersandt253 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧
      pruefberichtUebersandt253 ⟨2026, 1, 1⟩ true = some .nichtGeregelt :=
  ⟨rfl, by decide, by decide, by decide, by decide⟩

/-- Aufgabe am 21. November 2026: nach 14 vollen Tagen (Beschluss ab 8. Dezember, Art 5) sicher, am 4. Dezember zu früh, am 7. Dezember `offen`. -/
theorem beschlussRechtzeitig253_tage :
    beschlussRechtzeitig253 k26 (kt 2026 11 21) (kt 2026 12 4) = some .nein ∧ beschlussRechtzeitig253 k26 (kt 2026 11 21) (kt 2026 12 7) = some .offen ∧
      beschlussRechtzeitig253 k26 (kt 2026 11 21) (kt 2026 12 8) = some .ja := by decide +kernel

/-- Ränder der Verweisliste des § 247 Abs 1: 23, 24, 25, 38 und 39. -/
theorem vorschrift247_raender :
    vorschrift247 ⟨2026, 1, 1⟩ 23 = some .nichtGeregelt ∧ vorschrift247 ⟨2026, 1, 1⟩ 24 = some .besteht ∧
      vorschrift247 ⟨2026, 1, 1⟩ 25 = some .besteht ∧ vorschrift247 ⟨2026, 1, 1⟩ 38 = some .nichtGeregelt ∧
      vorschrift247 ⟨2026, 1, 1⟩ 40 = some .besteht := by decide

/-- Jede der sechs Beilagen fehlt für sich; Bilanzstichtag vor Anmeldung; Veröffentlichung am Tag der Eintragung. -/
theorem anmeldung248_raender :
    fehlendeBeilagen248 ⟨2026, 1, 1⟩ [] = some [.bestellungsurkunden, .pruefungsberichteVorstand, .pruefungsberichteAufsichtsrat,
        .pruefungsberichtePruefer, .urkundlicheGrundlagen, .bilanz] ∧
      bilanzRechtzeitig246 k26 (kt 2026 1 1) (kt 2026 5 4) = some .ja ∧
      bilanzRechtzeitig246 k26 (kt 2025 1 1) (kt 2026 5 4) = some .nein ∧
      bilanzUnverzueglich251 ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ .ja = some .ja := by decide +kernel

end AustrianLawLean.AktG.UmwandlungAG245
