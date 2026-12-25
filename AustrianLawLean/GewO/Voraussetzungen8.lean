import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Wer darf ein Gewerbe ausüben? (§§ 8, 9, 12, 14 und 15 GewO 1994)

Eine Einzelperson muss geschäftsfähig (‚eigenberechtigt‘) sein. Eine Gesellschaft braucht einen ‚gewerberechtlichen Geschäftsführer‘: die Person, die der Behörde
gegenüber für die Einhaltung der Gewerbevorschriften einsteht. Fällt er weg, darf der Betrieb noch eine Weile weiterlaufen. Ausländerinnen und Ausländer brauchen
einen Staatsvertrag oder ein Aufenthaltsrecht, das Erwerbsarbeit erlaubt.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 8 (`NOR40032551`) seit 1. August 2002, § 9 (`NOR40084828`) seit 1. Jänner 2007,
§ 12 (`NOR40084831`) seit 1. Jänner 2007, § 16 Abs 1 (`NOR40058312`) seit 30. November 2004, § 14 (`NOR40204189`) seit 13. Juli 2018, § 15 (`NOR40032558`) seit 1. August 2002. Vor dem jeweiligen Beginn
gibt das Modul keine Antwort.

Zitate:
* **§ 8 GewO** (`NOR40032551`):
  * § 8 Abs 1: „Voraussetzung der Ausübung eines Gewerbes durch eine natürliche Person ist ihre Eigenberechtigung.“
  * § 8 Abs 2 Satz 1: „Nicht eigenberechtigte Personen und eigenberechtigte Personen, die noch nicht das 24. Lebensjahr zurückgelegt haben, können trotz Nichterfüllung der persönlichen Voraussetzungen nach diesem Bundesgesetz ein Gewerbe anmelden, wenn auf Grund einer Rechtsnachfolge von Todes wegen oder einer Schenkung auf den Todesfall mehr als die Hälfte eines Gewerbebetriebes auf sie übergegangen ist und hinsichtlich dieses Gewerbebetriebes keine Fortbetriebsrechte gemäß § 41 Abs. 1 Z 2 und 3 bestehen; für die Ausübung des Gewerbes muß jedoch ein Geschäftsführer (§ 39) bestellt werden.“
  * § 8 Abs 2 Satz 2: „Bei nicht eigenberechtigten Personen hat der gesetzliche Vertreter die erforderliche Gewerbeanmeldung zu erstatten sowie den Geschäftsführer zu bestellen.“
  * § 8 Abs 3: „Geht die Eigenberechtigung verloren, so kann ein Gewerbe durch einen vom gesetzlichen Vertreter bestellten Geschäftsführer (§ 39) weiter ausgeübt werden.“
  * § 8 Abs 4 Satz 1: „Hat eine eigenberechtigte Person das 24. Lebensjahr zurückgelegt oder erlangt eine Person, die das 24. Lebensjahr zurückgelegt hat, die Eigenberechtigung und hat sie bei der Anmeldung des Gewerbes den persönlichen Voraussetzungen nicht selbst entsprechen müssen, so darf das Gewerbe nur dann weiter ausgeübt werden, wenn sie nunmehr diesen Voraussetzungen genügt.“
  * § 8 Abs 4 Satz 2: „Die persönliche Ausübung des Gewerbes ist der Behörde anzuzeigen (§ 345 Abs. 1).“
  * § 8 Abs 5: „Alle personenbezogenen Bezeichnungen sind in der Form zu verwenden, die das Geschlecht des Trägers zum Ausdruck bringt.“
* **§ 16 GewO** (`NOR40058312`):
  * § 16 Abs 1 Satz 3: „Dies gilt nicht für das Gewerbe der Rauchfangkehrer (§ 94 Z 55).“
  * § 16 Abs 1 Satz 4: „§ 9 Abs. 2 gilt in diesen Fällen mit der Maßgabe, dass die Bestellung des neues Geschäftsführers binnen einem Monat zu erfolgen hat.“
* **§ 9 GewO** (`NOR40084828`):
  * § 9 Abs 1: „Juristische Personen und eingetragene Personengesellschaften (offene Gesellschaften und Kommanditgesellschaften) können Gewerbe ausüben, müssen jedoch einen Geschäftsführer (§ 39) bestellt haben.“
  * § 9 Abs 2 Satz 1: „Scheidet der Geschäftsführer aus, so darf das Gewerbe bis zur Bestellung eines neuen Geschäftsführers, längstens jedoch während sechs Monaten, weiter ausgeübt werden.“
  * § 9 Abs 2 Satz 2: „Die Behörde hat diese Frist zu verkürzen, wenn mit der weiteren Ausübung des Gewerbes ohne Geschäftsführer eine besondere Gefahr für das Leben oder die Gesundheit von Menschen verbunden ist oder in den vorangegangenen zwei Jahren vor dem Ausscheiden des Geschäftsführers das Gewerbe insgesamt länger als sechs Monate ohne Geschäftsführer ausgeübt wurde.“
  * § 9 Abs 3 Satz 1: „Sofern eingetragene Personengesellschaften ein Gewerbe, für das die Erbringung eines Befähigungsnachweises vorgeschrieben ist, ausüben wollen, muß ein persönlich haftender Gesellschafter, der nach dem Gesellschaftsvertrag zur Geschäftsführung und zur Vertretung der Gesellschaft berechtigt ist, oder ein mindestens zur Hälfte der wöchentlichen Normalarbeitszeit im Betrieb beschäftigter, nach den Bestimmungen des Sozialversicherungsrechtes voll versicherungspflichtiger Arbeitnehmer zum Geschäftsführer (§ 39) bestellt werden.“
  * § 9 Abs 3 Satz 2: „Diese Bestimmung gilt nicht für die in § 7 Abs. 5 angeführten Gewerbe, die in der Form eines Industriebetriebes ausgeübt werden; weiters ist diese Bestimmung im Falle des Todes des Geschäftsführers (§ 39) nicht anzuwenden, wenn die Gesellschaft nach dem Tod dieses persönlich haftenden Gesellschafters das Gewerbe weiter ausübt, bis zur Beendigung der Verlassenschaftsabhandlung nach diesem Gesellschafter, im Falle des vorherigen Ausscheidens der Verlassenschaft aus der Gesellschaft nur bis zum Zeitpunkt des Ausscheidens.“
  * § 9 Abs 4: „Ist eine juristische Person persönlich haftende Gesellschafterin einer eingetragenen Personengesellschaft, so wird dem Abs. 3 auch entsprochen, wenn zum Geschäftsführer (§ 39) dieser Personengesellschaft eine natürliche Person bestellt wird, die dem zur gesetzlichen Vertretung berufenen Organ der betreffenden juristischen Person angehört, oder die ein mindestens zur Hälfte der wöchentlichen Normalarbeitszeit im Betrieb beschäftigter, nach den Bestimmungen des Sozialversicherungsrechtes voll versicherungspflichtiger Arbeitnehmer dieser juristischen Person ist.“
  * § 9 Abs 5 Satz 1: „Ist eine eingetragene Personengesellschaft persönlich haftende Gesellschafterin einer anderen solchen Personengesellschaft, so wird dem Abs. 3 auch entsprochen, wenn zum Geschäftsführer (§ 39) eine natürliche Person bestellt wird, die ein persönlich haftender Gesellschafter der betreffenden Mitgliedsgesellschaft ist und die innerhalb dieser Mitgliedsgesellschaft die im Abs. 3 für den Geschäftsführer vorgeschriebene Stellung hat.“
  * § 9 Abs 5 Satz 2: „Dieser Mitgliedsgesellschaft muß innerhalb der eingetragenen Personengesellschaft die im Abs. 3 für den Geschäftsführer vorgeschriebene Stellung zukommen.“
  * § 9 Abs 6: „Ist eine juristische Person persönlich haftende Gesellschafterin einer eingetragenen Personengesellschaft und ist diese Personengesellschaft persönlich haftende Gesellschafterin einer anderen solchen Personengesellschaft, so wird dem Abs. 3 auch entsprochen, wenn zum Geschäftsführer (§ 39) der zuletzt genannten Personengesellschaft eine Person bestellt wird, die dem zur gesetzlichen Vertretung berufenen Organ der juristischen Person angehört, wenn weiters die juristische Person innerhalb der Mitgliedsgesellschaft die im Abs. 3 vorgeschriebene Stellung hat und wenn schließlich dieser Mitgliedsgesellschaft innerhalb ihrer Mitgliedsgesellschaft ebenfalls die im Abs. 3 vorgeschriebene Stellung zukommt.“
* **§ 12 GewO** (`NOR40084831`):
  * § 12: „Die Umwandlung einer offenen Gesellschaft in eine Kommanditgesellschaft oder einer Kommanditgesellschaft in eine offene Gesellschaft berührt nicht die Gewerbeberechtigung.“
* **§ 14 GewO** (`NOR40204189`):
  * § 14 Abs 1 Satz 1: „Ausländische natürliche Personen dürfen, sofern dieses Bundesgesetz nicht anderes bestimmt, Gewerbe wie Inländer ausüben, wenn dies in Staatsverträgen festgelegt worden ist.“
  * § 14 Abs 1 Satz 2: „Angehörige von Staaten, mit denen kein derartiger Staatsvertrag abgeschlossen wurde, Personen, denen Asyl gewährt wird, oder Staatenlose dürfen, sofern dieses Bundesgesetz nicht anderes bestimmt, Gewerbe wie Inländer ausüben, wenn sie sich nach den für sie in Betracht kommenden Rechtsvorschriften zur Ausübung einer Erwerbstätigkeit bereits in Österreich aufhalten dürfen.“
  * § 14 Abs 1 Satz 3: „Für Drittstaatsangehörige, die noch nicht rechtmäßig aufhältig sind (Erstantragsteller) und in Österreich ein Gewerbe ausüben wollen, ist die Erteilung eines Aufenthaltstitels, der die Ausübung einer selbstständigen Erwerbstätigkeit zulässt, zur rechtmäßigen Ausübung dieses Gewerbes erforderlich.“
  * § 14 Abs 2: „Hat der Gewerbeanmelder vor der Erteilung des Aufenthaltstitels nach dem Niederlassungs- und Aufenthaltsgesetz die erforderliche Berechtigung nachzuweisen und sind die Voraussetzungen für die Ausübung des Gewerbes mit Ausnahme der in Abs. 1 genannten Voraussetzung erfüllt, so hat die Gewerbebehörde eine Bescheinigung auszustellen, dass die Voraussetzungen für die Gewerbeausübung mit Ausnahme des Aufenthaltstitels vorliegen.“
  * § 14 Abs 3 Satz 1: „Familienangehörige von Staatsangehörigen eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR, die das Recht auf Aufenthalt oder das Recht auf Daueraufenthalt in einem Mitgliedstaat der EU oder einem Vertragsstaat des EWR genießen, dürfen ungeachtet ihrer Staatsangehörigkeit Gewerbe wie Inländer ausüben.“
  * § 14 Abs 3 Satz 2: „Als Familienangehörige sind anzusehen“
  * § 14 Abs 3 Z 1: „der Ehegatte oder eingetragene Partner,“
  * § 14 Abs 3 Z 2: „Verwandte in gerade absteigender Linie eines Staatsangehörigen eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR und des Ehegatten oder des eingetragenen Partners, die das 21. Lebensjahr noch nicht vollendet haben oder denen von diesen Unterhalt gewährt wird, und“
  * § 14 Abs 3 Z 3: „Verwandte in gerade aufsteigender Linie eines Staatsangehörigen eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR und des Ehegatten oder des eingetragenen Partners, denen von diesen Unterhalt gewährt wird.“
  * § 14 Abs 4: „Juristische Personen und sonstige ausländische Rechtsträger, die weder ihren Sitz noch eine Niederlassung im Inland haben, dürfen, soweit Staatsverträge nicht anderes vorsehen, Gewerbe nicht ausüben.“
  * § 14 Abs 5 Satz 1: „Die Voraussetzungen für die Ausübung eines Gewerbes gemäß § 121 Abs. 1 Z 2 und 3, § 135 Abs. 3 Z 1 und 2 und § 151a Abs. 2 werden auch erfüllt, wenn“
  * § 14 Abs 5 Z 1: „natürlichen Personen ein Aufenthaltstitel mit einem Recht auf Niederlassung gemäß § 45 oder § 49 Abs. 2 und 4 des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I Nr. 100/2005, in der jeweils geltenden Fassung, erteilt wurde, oder“
  * § 14 Abs 5 Z 2: „bei natürlichen Personen die Staatsangehörigkeit der Schweizerischen Eidgenossenschaft und ein Wohnsitz in der Schweizerischen Eidgenossenschaft oder in einem Vertragsstaat des EWR vorliegen, oder“
  * § 14 Abs 5 Z 3: „bei juristischen Personen und eingetragenen Personengesellschaften der Sitz oder die Hauptniederlassung in der Schweizerischen Eidgenossenschaft oder in einem Vertragsstaat des EWR liegt und die Mitglieder der zur gesetzlichen Vertretung berufenen Organe oder die geschäftsführungs- und vertretungsbefugten Gesellschafter über die Staatsangehörigkeit der Schweizerischen Eidgenossenschaft oder eines Vertragsstaates des EWR verfügen.“
* **§ 15 GewO** (`NOR40032558`):
  * § 15: „Eine gewerbliche Tätigkeit darf nicht ausgeübt werden, wenn Bestimmungen dieses Bundesgesetzes oder der hierauf gegründeten Verordnungen dieser Tätigkeit entgegenstehen; die etwa erforderliche Betriebsanlagengenehmigung muss aber im Zeitpunkt der Gewerbeanmeldung oder der Erlassung eines Bescheides gemäß § 340 Abs. 2 noch nicht vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026, `--gericht Vwgh`): ‚GewO 1994 §9‘ 34 Treffer (10 gezeigt), ‚§14‘ 38 (10 gezeigt); VfGH ‚§9‘ 2 Treffer (beide zum Vergaberecht, nicht verwendet);
zu §§ 8, 12 und 15 nicht abgefragt.

* **VwGH Ra 2025/04/0139** (`ECLI:AT:VWGH:2026:RA2025040139.L01`), zu § 9 Abs 2: Der Rechtssatz betrifft die Fristlosigkeit einer Anordnung (‚unverzüglich‘), nicht die sechs Monate; nicht verwendet.
* **VwGH Ra 2021/04/0145** (`ECLI:AT:VWGH:2022:RA2021040145.L02`, ebenso Ro 2023/04/0012): Mit der Neuregelung 2002 ist der Nachweis der Gegenseitigkeit entfallen; die Berechtigung soll,
  abgesehen vom Staatsvertrag, »nur jenen ausländischen natürlichen Personen zukommen, die über einen aufenthaltsrechtlichen Status zur Ausübung einer Erwerbstätigkeit verfügen.«
  Auf diesen Satz stützt `auslaenderDarf` das ‚nein‘, wenn weder Vertrag noch Aufenthaltsrecht vorliegt.

## Befunde

* **Vor dem 24. Geburtstag geerbt: Anmelden geht trotzdem, aber mit Geschäftsführer (`erbe_unter_24`).** Die Erbschaft muss mehr als die Hälfte des Betriebs sein, und niemand darf
  ein Fortbetriebsrecht als Ehegatte oder Kind haben.
* **Wer selbst nicht befähigt ist und seinen Geschäftsführer verliert, hat nur einen Monat (`ein_monat_bei_fehlender_befaehigung`).**
* **Sechs Monate ohne Geschäftsführer, nicht länger (`sechs_monate_ohne_geschaeftsfuehrer`).** Die Behörde muss kürzen, wenn Gefahr besteht oder das Gewerbe zuvor schon lange ohne war;
  eine Kürzung verlängert nie.
* **Zweistöckige Gesellschaften dürfen Organmitglieder der obersten Kapitalgesellschaft bestellen, wenn die Stellung in jeder Stufe besteht (`ketten_weg`).**
* **Unbekannter Staatsvertrag bleibt offen (`auslaender_offen`).** EU- und EWR-Bürger stehen nicht in § 14; ihr Recht ergibt sich aus Staatsverträgen und den §§ 373a ff (Paket 10).
* **Beim Anmelden schadet eine noch fehlende Betriebsanlagengenehmigung nicht (`anlage_bei_anmeldung`).**

## Annahmen

* Die Altersgrenze von 24 Jahren ist am Geburtstag erreicht (`Datum.vollendetAmAnfang`, § 902 Abs 2 ABGB).
* Ob sich das Ende der sechs Monate auf den nächsten Werktag verschiebt, ist nicht belegt: Zwischen dem rechnerischen und dem verschobenen Tag ist das Ergebnis offen.
* Am Tag der Beendigung der Verlassenschaftsabhandlung ist die Todesfallausnahme offen.

## Nicht modelliert

* Die Folgen des § 366 und die Entziehung (§§ 85 ff) bei Verstößen.
* @nicht-modelliert 10007517/p16/abs2: Begriff des Befähigungsnachweises ohne eigene Rechtsfolge an dieser Stelle.
* @nicht-modelliert 10007517/p16/abs3: Befähigung zum Ausbilden von Lehrlingen (Berufsausbildungsgesetz).
* @nicht-modelliert 10007517/p16/abs4/satz1: Ausländische Prüfungszeugnisse nach Staatsvertrag oder Verordnung (Paket 10).
* @nicht-modelliert 10007517/p16/abs4/satz2: Bestätigung der Behörde, Verfahren.
* @nicht-modelliert 10007517/p8/abs4/satz2: Anzeigepflicht nach § 345 Abs 1 ohne eigene Rechtsfolge an dieser Stelle.
* @nicht-modelliert 10007517/p8/abs5: Geschlechtergerechte Bezeichnungen, keine prüfbare Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 12, 14, 15 GewO, VwGH Ra 2021/04/0145 | `erbe_unter_24`, `sechs_monate_ohne_geschaeftsfuehrer`, `ketten_weg`, `auslaender_offen`

namespace AustrianLawLean.GewO.Voraussetzungen8

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 8. -/
def fassung8 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 9. -/
def fassung9 : Datum := ⟨2007, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 12. -/
def fassung12 : Datum := ⟨2007, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 14. -/
def fassung14 : Datum := ⟨2018, 7, 13⟩
/-- Beginn der gelesenen Fassung des § 15. -/
def fassung15 : Datum := ⟨2002, 8, 1⟩

/-! ## Gemeinsame Begriffe (für spätere Pakete) -/

/-- Die Rechtsform eines Gewerbetreibenden. -/
inductive Rechtsform where
  | natuerlich
  | juristisch
  | offeneGesellschaft
  | kommanditgesellschaft
  deriving DecidableEq, Repr

/-- § 9 Abs 1: eingetragene Personengesellschaften sind offene Gesellschaften und Kommanditgesellschaften. -/
def eingetragenePersonengesellschaft : Rechtsform → Bool
  | .offeneGesellschaft | .kommanditgesellschaft => true
  | _ => false

/-- Ein Dienstverhältnis, gemessen an der wöchentlichen Normalarbeitszeit. -/
structure Anstellung where
  /-- Wochenstunden des Arbeitnehmers in diesem Betrieb. -/
  wochenstunden : Nat
  /-- Die wöchentliche Normalarbeitszeit. -/
  normalarbeitszeit : Nat
  /-- Voll versicherungspflichtig nach dem Sozialversicherungsrecht. -/
  vollversichert : Bool
  deriving DecidableEq, Repr

/-- Die in § 9 Abs 3 und 4 und § 39 Abs 2 gleich beschriebene Voraussetzung: mindestens die Hälfte der Normalarbeitszeit im Betrieb beschäftigt und voll versicherungspflichtig. -/
def halbBeschaeftigt (a : Anstellung) : Bool := decide (a.normalarbeitszeit ≤ 2 * a.wochenstunden) && a.vollversichert

/-! ## § 8: Eigenberechtigung -/

/-- Ergebnis zur Eigenberechtigung. -/
inductive Eigenberechtigung8 where
  /-- Die Voraussetzung des Abs 1 ist erfüllt. -/
  | erfuellt
  /-- Sie fehlt. -/
  | fehlt
  /-- § 8 Abs 1 betrifft nur natürliche Personen. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 8 Abs 1:** Eine natürliche Person muss eigenberechtigt sein.
    * @key 10007517/p8/abs1 -/
def eigenberechtigung8 (tag : Datum) (form : Rechtsform) (eigenberechtigt : Bool) : Option Eigenberechtigung8 :=
  seit fassung8 tag (match form with
    | .natuerlich => if eigenberechtigt then .erfuellt else .fehlt
    | _ => .nichtErfasst)

/-- Wie ein Betrieb oder Anteil erworben wurde. -/
inductive Erwerb8 where
  | vonTodesWegen
  | schenkungAufDenTodesfall
  | anders
  deriving DecidableEq, Repr

/-- Ob die Ausnahme des § 8 Abs 2 greift. -/
inductive Anmeldung8 where
  /-- Anmeldung trotz Nichterfüllung möglich; für die Ausübung ist ein Geschäftsführer zu bestellen. -/
  | trotzdemMitGeschaeftsfuehrer
  /-- Abs 2 greift nicht. -/
  | keineAusnahmeNachAbs2
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2 Satz 1:** Nicht eigenberechtigte und eigenberechtigte, noch nicht 24 Jahre alte Personen können anmelden, wenn mehr als die Hälfte eines Gewerbebetriebs von Todes wegen
    oder durch Schenkung auf den Todesfall auf sie übergegangen ist und keine Fortbetriebsrechte nach § 41 Abs 1 Z 2 und 3 bestehen; dann mit Geschäftsführer.
    * @key 10007517/p8/abs2/satz1 -/
def anmeldungTrotzdem8 (tag geburt : Datum) (eigenberechtigt : Bool) (erwerb : Erwerb8) (anteil ganzes : Nat) (fortbetriebsrechte41Z2u3 : Bool) : Option Anmeldung8 :=
  seit fassung8 tag (
    if (!eigenberechtigt || !Datum.vollendetAmAnfang geburt tag 24) && erwerb ≠ .anders && decide (ganzes < 2 * anteil) && !fortbetriebsrechte41Z2u3 then
      .trotzdemMitGeschaeftsfuehrer else .keineAusnahmeNachAbs2)

/-- Wer handelt. -/
inductive Handelnder8 where
  /-- Der gesetzliche Vertreter erstattet die Anmeldung und bestellt den Geschäftsführer. -/
  | gesetzlicherVertreter
  /-- Der Satz spricht nicht von eigenberechtigten Personen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2 Satz 2:** Bei nicht eigenberechtigten Personen handelt der gesetzliche Vertreter.
    * @key 10007517/p8/abs2/satz2 -/
def handelnder8 (tag : Datum) (eigenberechtigt : Bool) : Option Handelnder8 :=
  seit fassung8 tag (if eigenberechtigt then .nichtGeregelt else .gesetzlicherVertreter)

/-- Fortführung nach Verlust der Eigenberechtigung. -/
inductive Weiter8 where
  /-- Weiterausübung durch einen vom gesetzlichen Vertreter bestellten Geschäftsführer möglich. -/
  | mitGeschaeftsfuehrerDesVertreters
  /-- Abs 3 betrifft nur den Verlust. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 8 Abs 3:** Geht die Eigenberechtigung verloren, kann das Gewerbe durch einen vom gesetzlichen Vertreter bestellten Geschäftsführer weiter ausgeübt werden.
    * @key 10007517/p8/abs3 -/
def nachVerlust8 (tag : Datum) (verloren : Bool) : Option Weiter8 :=
  seit fassung8 tag (if verloren then .mitGeschaeftsfuehrerDesVertreters else .nichtGeregelt)

/-- Ergebnis zu § 8 Abs 4. -/
inductive Nachpruefung8 where
  /-- Das Gewerbe darf nicht weiter ausgeübt werden. -/
  | darfNichtWeiter
  /-- Die Voraussetzung ist erfüllt; dieser Satz steht nicht entgegen. -/
  | stehtNichtEntgegen
  /-- Der Satz setzt andere Umstände voraus. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 8 Abs 4 Satz 1:** Wer eigenberechtigt ist und das 24. Lebensjahr zurückgelegt hat (in welcher Reihenfolge auch immer) und bei der Anmeldung die persönlichen Voraussetzungen
    nicht selbst erfüllen musste, darf nur weiter ausüben, wenn er ihnen jetzt genügt.
    * @key 10007517/p8/abs4/satz1 -/
def nachpruefung8 (tag geburt : Datum) (eigenberechtigt musstePersoenlichBeiAnmeldung genuegtJetzt : Bool) : Option Nachpruefung8 :=
  seit fassung8 tag (
    if eigenberechtigt && Datum.vollendetAmAnfang geburt tag 24 && !musstePersoenlichBeiAnmeldung then
      (if genuegtJetzt then .stehtNichtEntgegen else .darfNichtWeiter)
    else .nichtErfasst)

/-! ## § 9: Geschäftsführer von Gesellschaften -/

/-- Ob die Gesellschaft einen Geschäftsführer haben muss. -/
inductive Pflicht9 where
  | geschaeftsfuehrerNoetig
  /-- § 9 Abs 1 nennt nur juristische Personen und eingetragene Personengesellschaften. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 9 Abs 1:** Juristische Personen und eingetragene Personengesellschaften können Gewerbe ausüben, müssen aber einen Geschäftsführer bestellt haben.
    * @key 10007517/p9/abs1 -/
def geschaeftsfuehrerPflicht9 (tag : Datum) (form : Rechtsform) : Option Pflicht9 :=
  seit fassung9 tag (if form = .juristisch || eingetragenePersonengesellschaft form then .geschaeftsfuehrerNoetig else .nichtErfasst)

/-- Ob die Behörde die sechs Monate verkürzen muss. -/
inductive Verkuerzung9 where
  | zuVerkuerzen
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- **§ 9 Abs 2 Satz 2:** Die Behörde hat zu verkürzen, wenn die weitere Ausübung ohne Geschäftsführer eine besondere Gefahr für Leben oder Gesundheit bedeutet oder das Gewerbe in den zwei
    Jahren davor insgesamt länger als sechs Monate ohne Geschäftsführer ausgeübt wurde.
    * @key 10007517/p9/abs2/satz2 -/
def verkuerzungPflicht9 (tag : Datum) (besondereGefahr : Wertung) (vorherLaengerAlsSechsMonateOhne : Bool) : Option Verkuerzung9 :=
  seit fassung9 tag (match Wertung.oder besondereGefahr (Wertung.ofBool vorherLaengerAlsSechsMonateOhne) with
    | .ja => .zuVerkuerzen
    | .nein => .keinGrund
    | .offen => .offen)

/-- Ob das Gewerbe nach dem Ausscheiden weiter ausgeübt werden darf. -/
inductive Weiter9 where
  /-- Ein neuer Geschäftsführer ist bestellt. -/
  | mitNeuemGeschaeftsfuehrer
  /-- Ohne Geschäftsführer noch zulässig. -/
  | darfOhne
  /-- Die Frist ist abgelaufen. -/
  | darfNicht
  /-- Zwischen dem rechnerischen und dem auf den nächsten Werktag verschobenen Ende. -/
  | offen
  /-- Vor dem Ausscheiden stellt sich die Frage nicht; auch nicht, wenn es die Bestellung nach diesem Grund nicht gibt. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Weshalb der ausgeschiedene Geschäftsführer bestellt war. -/
inductive Bestellgrund9 where
  /-- § 9 Abs 1 (juristische Person, eingetragene Personengesellschaft) oder ein anderer Grund, etwa der Wohnsitz. -/
  | paragraf9OderAnderes
  /-- § 16 Abs 1 Satz 2: Der Inhaber kann den Befähigungsnachweis nicht erbringen. Für die Rauchfangkehrer (§ 94 Z 55) gilt das nicht. -/
  | fehlendeBefaehigung (rauchfangkehrer : Bool)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 4: Die Frist für den neuen Geschäftsführer beträgt, wenn er wegen fehlender Befähigung bestellt war, einen Monat, sonst die sechs Monate des § 9 Abs 2. -/
def monateOhne9 : Bestellgrund9 → Nat
  | .paragraf9OderAnderes => 6
  | .fehlendeBefaehigung _ => 1

/-- Das rechnerische Ende der Frist ab dem Ausscheiden, verkürzt durch die Behörde; eine längere Festsetzung verlängert nicht. -/
def fristEnde9 (ausscheiden : Datum) (monate : Nat) (behoerdeBis : Option Datum) : Datum :=
  match behoerdeBis with
  | none => Datum.plusMonate ausscheiden monate
  | some b => if Datum.lt b (Datum.plusMonate ausscheiden monate) then b else Datum.plusMonate ausscheiden monate

/-- **§ 9 Abs 2 Satz 1 (und die Verkürzung), § 16 Abs 1 Satz 3 und 4:** Bis zur Bestellung eines neuen Geschäftsführers, längstens aber sechs Monate, darf weiter ausgeübt werden. War der Ausgeschiedene
    bestellt, weil der Inhaber den Befähigungsnachweis nicht erbringen kann, ist der neue binnen einem Monat zu bestellen. **Lesart:** ‚In diesen Fällen‘ meint nur die Bestellung nach § 16 Abs 1 Satz 2; bei
    juristischen Personen und eingetragenen Personengesellschaften, deren Geschäftsführer schon § 9 Abs 1 verlangt, bleibt es bei sechs Monaten. Rauchfangkehrer können bei fehlender Befähigung keinen
    Geschäftsführer bestellen (Satz 3), dieser Grund kommt bei ihnen nicht vor.
    * @key 10007517/p9/abs2/satz1
    * @key 10007517/p16/abs1 -/
def weiterausuebung9 (tag ausscheiden : Datum) (grund : Bestellgrund9) (neuBestellt behoerdeBis : Option Datum) : Option Weiter9 :=
  seit fassung9 tag (
    if Datum.lt tag ausscheiden || grund = .fehlendeBefaehigung true then .nichtErfasst
    else if (neuBestellt.map (Datum.le · tag)).getD false then .mitNeuemGeschaeftsfuehrer
    else match rechtzeitigMitOderOhneVerschiebung (fristEnde9 ausscheiden (monateOhne9 grund) behoerdeBis) tag with
      | .ja => .darfOhne
      | .nein => .darfNicht
      | .offen => .offen)

/-! ## § 9 Abs 3 bis 6: Wer bei einer Personengesellschaft Geschäftsführer sein kann -/

/-- Der Weg, auf dem die Person die Anforderung erfüllen soll. -/
inductive Weg9 where
  /-- Abs 3: persönlich haftender Gesellschafter mit Recht zur Geschäftsführung und Vertretung nach dem Gesellschaftsvertrag. -/
  | gesellschafter (phGesellschafter geschaeftsfuehrungUndVertretung : Bool)
  /-- Abs 3: Arbeitnehmer des Betriebs. -/
  | arbeitnehmer (a : Anstellung)
  /-- Abs 4: über eine juristische Person als persönlich haftende Gesellschafterin: Organmitglied oder Arbeitnehmer dieser juristischen Person. -/
  | ueberJuristische (juristischeIstPhGesellschafterin organ : Bool) (arbeitnehmerDerJuristischen : Option Anstellung)
  /-- Abs 5: über eine Personengesellschaft als persönlich haftende Gesellschafterin (Mitgliedsgesellschaft). -/
  | ueberMitgliedsgesellschaft (phGesellschafterDerMitglied stellungInMitglied mitgliedHatStellung : Bool)
  /-- Abs 6: zweistufig: juristische Person, Mitgliedsgesellschaft, Gesellschaft. -/
  | zweistufig (organDerJuristischen juristischeHatStellungInMitglied mitgliedHatStellung : Bool)
  deriving DecidableEq, Repr

/-- § 9 Abs 3 bis 6: ob der Weg der Anforderung genügt. -/
def wegGenuegt : Weg9 → Bool
  | .gesellschafter ph gf => ph && gf
  | .arbeitnehmer a => halbBeschaeftigt a
  | .ueberJuristische ph organ an => ph && (organ || (an.map halbBeschaeftigt).getD false)
  | .ueberMitgliedsgesellschaft ph st mg => ph && st && mg
  | .zweistufig organ jp mg => organ && jp && mg

/-- Die Todesfallausnahme des § 9 Abs 3 Satz 2: ob sie am `tag` greift. -/
inductive Todesfall9 where
  | greift
  | greiftNicht
  | offen
  deriving DecidableEq, Repr

/-- **§ 9 Abs 3 Satz 2 zweiter Halbsatz:** Stirbt der Geschäftsführer, der persönlich haftender Gesellschafter war, und übt die Gesellschaft weiter aus, gilt Abs 3 nicht bis zur Beendigung der
    Verlassenschaftsabhandlung nach ihm; scheidet die Verlassenschaft vorher aus, nur bis dahin. -/
def todesfall9 (tag : Datum) (verstorbenerPhGf uebtWeiter : Bool) (abhandlungBeendet verlassenschaftAusgeschieden : Option Datum) : Todesfall9 :=
  if !(verstorbenerPhGf && uebtWeiter) then .greiftNicht
  else match verlassenschaftAusgeschieden with
    | some a => if Datum.lt tag a then .greift else if tag = a then .offen else .greiftNicht
    | none => match abhandlungBeendet with
      | some e => if Datum.lt tag e then .greift else if tag = e then .offen else .greiftNicht
      | none => .greift

/-- Ergebnis zu § 9 Abs 3. -/
inductive Abs3 where
  | entspricht
  | entsprichtNicht
  /-- Abs 3 ist hier nicht anzuwenden (kein Befähigungsnachweis, Industriebetrieb eines in § 7 Abs 5 angeführten Gewerbes, Todesfall). -/
  | nichtAnzuwenden
  | offen
  deriving DecidableEq, Repr

/-- **§ 9 Abs 3 bis 6:** Eignet sich der Weg, wenn eine eingetragene Personengesellschaft ein Gewerbe mit Befähigungsnachweis ausüben will? Für die in § 7 Abs 5 angeführten Gewerbe in Industriebetriebsform
    gilt Abs 3 nicht, im Todesfall zeitweise nicht (`todesfall9`).
    * @key 10007517/p9/abs3/satz1
    * @key 10007517/p9/abs3/satz2
    * @key 10007517/p9/abs4
    * @key 10007517/p9/abs5/satz1
    * @key 10007517/p9/abs5/satz2
    * @key 10007517/p9/abs6 -/
def abs3Entsprochen (tag : Datum) (form : Rechtsform) (befaehigungsnachweisNoetig industrieAusnahmeGewerbe : Bool) (todesfall : Todesfall9) (weg : Weg9) : Option Abs3 :=
  seit fassung9 tag (
    if !eingetragenePersonengesellschaft form || !befaehigungsnachweisNoetig || industrieAusnahmeGewerbe then .nichtAnzuwenden
    else match todesfall with
      | .greift => .nichtAnzuwenden
      | .offen => if wegGenuegt weg then .entspricht else .offen
      | .greiftNicht => if wegGenuegt weg then .entspricht else .entsprichtNicht)

/-! ## § 12: Formwechsel zwischen OG und KG -/

/-- Wirkung einer Umwandlung auf die Gewerbeberechtigung. -/
inductive Umwandlung12 where
  /-- Die Gewerbeberechtigung bleibt unberührt. -/
  | unberuehrt
  /-- § 12 spricht nur vom Wechsel zwischen OG und KG. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 12:** Die Umwandlung einer offenen Gesellschaft in eine Kommanditgesellschaft oder umgekehrt berührt die Gewerbeberechtigung nicht.
    * @key 10007517/p12/t1 -/
def umwandlung12 (tag : Datum) (von nach : Rechtsform) : Option Umwandlung12 :=
  seit fassung12 tag (
    if (von = .offeneGesellschaft && nach = .kommanditgesellschaft) || (von = .kommanditgesellschaft && nach = .offeneGesellschaft) then .unberuehrt
    else .nichtGeregelt)

/-! ## § 14: Ausländische Personen -/

/-- Zugehörigkeit zur Familie einer Person mit Staatsangehörigkeit eines EU- oder EWR-Staats. -/
inductive Familie14 where
  /-- Ehegatte oder eingetragener Partner. -/
  | ehegatteOderPartner
  /-- Verwandte in gerade absteigender Linie (auch des Ehegatten oder Partners). -/
  | absteigend (geburt : Datum) (erhaeltUnterhalt : Bool)
  /-- Verwandte in gerade aufsteigender Linie (auch des Ehegatten oder Partners). -/
  | aufsteigend (erhaeltUnterhalt : Bool)
  deriving DecidableEq, Repr

/-- **§ 14 Abs 3 Z 1 bis 3:** Wer als Familienangehöriger gilt.
    * @key 10007517/p14/abs3/satz2
    * @key 10007517/p14/abs3/z1
    * @key 10007517/p14/abs3/z2
    * @key 10007517/p14/abs3/z3 -/
def familienangehoerig (tag : Datum) : Familie14 → Bool
  | .ehegatteOderPartner => true
  | .absteigend geburt unterhalt => !Datum.vollendetAmAnfang geburt tag 21 || unterhalt
  | .aufsteigend unterhalt => unterhalt

/-- Die Eingaben zur ausländischen natürlichen Person. -/
structure Auslaender14 where
  /-- Es besteht ein Staatsvertrag, der die Ausübung wie durch Inländer festlegt (auch EU- und EWR-Verträge). -/
  staatsvertrag : Wertung
  /-- Darf sich nach den für sie geltenden Vorschriften zur Ausübung einer Erwerbstätigkeit bereits in Österreich aufhalten. -/
  erwerbsaufenthalt : Wertung
  /-- Die Person ist Angehörige der Familie eines Staatsangehörigen eines EU- oder EWR-Staats. -/
  familie : Option Familie14
  /-- Die Person selbst genießt ein Recht auf Aufenthalt oder Daueraufenthalt in einem EU- oder EWR-Staat. -/
  eigenesAufenthaltsrechtImEwr : Bool
  deriving DecidableEq, Repr

/-- Ob die Ausübung wie durch Inländer erlaubt ist. -/
inductive Auslaender where
  | wieInlaender
  | darfNicht
  | offen
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1 Satz 1 und 2, Abs 3:** Familienangehörige nach Abs 3 dürfen ohne Rücksicht auf ihre Staatsangehörigkeit; sonst genügt ein Staatsvertrag (Satz 1) oder ein Erwerbsaufenthaltsrecht (Satz 2).
    **Lesart** zu Abs 3: Der Relativsatz ‚die das Recht auf Aufenthalt … genießen‘ bezieht sich auf die Familienangehörigen selbst; grammatisch wäre auch ein Bezug auf die EU- oder EWR-Bürger möglich
    (vgl. Art 23 RL 2004/38/EG, dort nicht nachgelesen).
    Fehlt beides, darf die Person nicht (VwGH Ra 2021/04/0145: nur diese Gruppen). Das Gesetz behält anderes vor (‚sofern dieses Bundesgesetz nicht anderes bestimmt‘); solche Sonderregeln sind nicht gerechnet.
    * @key 10007517/p14/abs1/satz1
    * @key 10007517/p14/abs1/satz2
    * @key 10007517/p14/abs3/satz1 -/
def auslaenderDarf (tag : Datum) (a : Auslaender14) : Option Auslaender :=
  seit fassung14 tag (
    if a.eigenesAufenthaltsrechtImEwr && (a.familie.map (familienangehoerig tag)).getD false then .wieInlaender
    else match Wertung.oder a.staatsvertrag a.erwerbsaufenthalt with
      | .ja => .wieInlaender
      | .nein => .darfNicht
      | .offen => .offen)

/-- Ergebnis zum Erstantragsteller. -/
inductive Erstantrag14 where
  | titelVorhanden
  /-- Ohne Aufenthaltstitel, der eine selbständige Erwerbstätigkeit zulässt, keine rechtmäßige Ausübung. -/
  | nichtRechtmaessig
  /-- Satz 3 betrifft nur Drittstaatsangehörige, die noch nicht rechtmäßig aufhältig sind. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1 Satz 3:** Drittstaatsangehörige, die noch nicht rechtmäßig aufhältig sind, brauchen für das Gewerbe einen Aufenthaltstitel für selbständige Erwerbstätigkeit.
    * @key 10007517/p14/abs1/satz3 -/
def erstantrag14 (tag : Datum) (drittstaatUndNochNichtAufhaeltig titelSelbststaendig : Bool) : Option Erstantrag14 :=
  seit fassung14 tag (
    if !drittstaatUndNochNichtAufhaeltig then .nichtErfasst else if titelSelbststaendig then .titelVorhanden else .nichtRechtmaessig)

/-- Ob eine Bescheinigung auszustellen ist. -/
inductive Bescheinigung14 where
  | auszustellen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2:** Muss die Berechtigung vor der Erteilung des Aufenthaltstitels nachgewiesen werden und sind alle anderen Voraussetzungen erfüllt, hat die Behörde eine Bescheinigung auszustellen.
    * @key 10007517/p14/abs2 -/
def bescheinigung14 (tag : Datum) (nachweisVorTitelErforderlich uebrigeVoraussetzungenErfuellt : Bool) : Option Bescheinigung14 :=
  seit fassung14 tag (if nachweisVorTitelErforderlich && uebrigeVoraussetzungenErfuellt then .auszustellen else .nichtGeregelt)

/-- Ergebnis für juristische Personen und sonstige ausländische Rechtsträger. -/
inductive Auslandstraeger14 where
  /-- Sitz oder Niederlassung im Inland: Abs 4 greift nicht. -/
  | nichtBetroffen
  | darfNicht
  /-- Ein Staatsvertrag sieht anderes vor. -/
  | nachStaatsvertrag
  | offen
  deriving DecidableEq, Repr

/-- **§ 14 Abs 4:** Rechtsträger ohne Sitz und ohne Niederlassung im Inland dürfen Gewerbe nicht ausüben, soweit Staatsverträge nicht anderes vorsehen.
    * @key 10007517/p14/abs4 -/
def auslandsTraeger14 (tag : Datum) (sitzImInland niederlassungImInland : Bool) (staatsvertragAnderes : Wertung) : Option Auslandstraeger14 :=
  seit fassung14 tag (
    if sitzImInland || niederlassungImInland then .nichtBetroffen
    else match staatsvertragAnderes with
      | .ja => .nachStaatsvertrag
      | .nein => .darfNicht
      | .offen => .offen)

/-- Die besonderen Voraussetzungen der §§ 121, 135 und 151a, die auf drei Wegen auch erfüllt werden. -/
inductive Weg145 where
  /-- Z 1: natürliche Person mit Aufenthaltstitel mit Niederlassungsrecht nach § 45 oder § 49 Abs 2 und 4 NAG. -/
  | niederlassungstitel (natuerlich titel : Bool)
  /-- Z 2: Schweizer Staatsangehörigkeit und Wohnsitz in der Schweiz oder einem EWR-Staat. -/
  | schweiz (natuerlich schweizerBuerger wohnsitzSchweizOderEwr : Bool)
  /-- Z 3: juristische Person oder Personengesellschaft mit Sitz oder Hauptniederlassung in der Schweiz oder einem EWR-Staat, deren Organmitglieder oder geschäftsführende Gesellschafter Schweizer oder
      EWR-Staatsangehörige sind. -/
  | sitzUndOrgane (juristischOderPersonengesellschaft sitzOderHauptniederlassung organeSchweizOderEwr : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis zu § 14 Abs 5. -/
inductive Zusatz145 where
  /-- Die Voraussetzungen gelten auch als erfüllt. -/
  | auchErfuellt
  /-- Dieser Weg erfüllt sie nicht; die Grundregeln der §§ 121, 135, 151a bleiben maßgeblich. -/
  | nichtUeberDiesenWeg
  deriving DecidableEq, Repr

/-- **§ 14 Abs 5:** Die besonderen Voraussetzungen der §§ 121 Abs 1 Z 2 und 3, 135 Abs 3 Z 1 und 2 und 151a Abs 2 werden auch auf diesen Wegen erfüllt.
    * @key 10007517/p14/abs5/satz1
    * @key 10007517/p14/abs5/z1
    * @key 10007517/p14/abs5/z2
    * @key 10007517/p14/abs5/z3 -/
def zusatzWeg145 (tag : Datum) (weg : Weg145) : Option Zusatz145 :=
  seit fassung14 tag (
    let erfuellt := match weg with
      | .niederlassungstitel n t => n && t
      | .schweiz n s w => n && s && w
      | .sitzUndOrgane j s o => j && s && o
    if erfuellt then .auchErfuellt else .nichtUeberDiesenWeg)

/-! ## § 15: Bestimmungen, die der Tätigkeit entgegenstehen -/

/-- Zeitpunkt der Frage. -/
inductive Zeitpunkt15 where
  /-- Bei der Gewerbeanmeldung oder der Erlassung eines Bescheides nach § 340 Abs 2. -/
  | anmeldungOderBescheid
  /-- Bei der Ausübung. -/
  | ausuebung
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Hindernis15 where
  | darfNicht
  /-- Nach § 15 kein Hindernis. -/
  | keinHindernisNachP15
  | offen
  deriving DecidableEq, Repr

/-- **§ 15:** Eine Tätigkeit darf nicht ausgeübt werden, wenn Bestimmungen der GewO oder ihrer Verordnungen entgegenstehen. Eine noch fehlende Betriebsanlagengenehmigung steht aber bei Anmeldung und
    Bescheid nach § 340 Abs 2 nicht entgegen. Ob eine zur Ausübung fehlende Genehmigung entgegensteht, sagt der Satz nicht (`offen`, §§ 74 ff, Paket zur Betriebsanlage).
    * @key 10007517/p15/t1 -/
def hindernis15 (tag : Datum) (andereEntgegenstehendeBestimmung : Wertung) (betriebsanlagengenehmigungFehlt : Bool) (z : Zeitpunkt15) : Option Hindernis15 :=
  seit fassung15 tag (match andereEntgegenstehendeBestimmung with
    | .ja => .darfNicht
    | w =>
      if betriebsanlagengenehmigungFehlt && z = .ausuebung then .offen
      else if w = .nein then .keinHindernisNachP15 else .offen)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 8:** Die Eigenberechtigung ist Voraussetzung, nur für natürliche Personen. -/
theorem eigenberechtigung_beispiele :
    eigenberechtigung8 heute .natuerlich true = some .erfuellt ∧ eigenberechtigung8 heute .natuerlich false = some .fehlt ∧
    eigenberechtigung8 heute .juristisch false = some .nichtErfasst ∧ eigenberechtigung8 ⟨2002, 7, 31⟩ .natuerlich true = none ∧
    handelnder8 heute false = some .gesetzlicherVertreter ∧ handelnder8 heute true = some .nichtGeregelt ∧
    nachVerlust8 heute true = some .mitGeschaeftsfuehrerDesVertreters ∧ nachVerlust8 heute false = some .nichtGeregelt := by decide

/-- **§ 8 Abs 2:** Unter 24 mit mehr als der Hälfte aus dem Todesfall ohne Fortbetriebsrechte: Anmeldung mit Geschäftsführer. Genau die Hälfte, ein anderer Erwerb, Fortbetriebsrechte oder
    Eigenberechtigung ab 24 schließen die Ausnahme aus. Am 24. Geburtstag ist das Lebensjahr zurückgelegt. -/
theorem erbe_unter_24 :
    anmeldungTrotzdem8 heute ⟨2005, 1, 1⟩ true .vonTodesWegen 3 4 false = some .trotzdemMitGeschaeftsfuehrer ∧
    anmeldungTrotzdem8 heute ⟨2005, 1, 1⟩ true .schenkungAufDenTodesfall 3 4 false = some .trotzdemMitGeschaeftsfuehrer ∧
    anmeldungTrotzdem8 heute ⟨1970, 1, 1⟩ false .vonTodesWegen 3 4 false = some .trotzdemMitGeschaeftsfuehrer ∧
    anmeldungTrotzdem8 heute ⟨2005, 1, 1⟩ true .vonTodesWegen 2 4 false = some .keineAusnahmeNachAbs2 ∧
    anmeldungTrotzdem8 heute ⟨2005, 1, 1⟩ true .anders 3 4 false = some .keineAusnahmeNachAbs2 ∧
    anmeldungTrotzdem8 heute ⟨2005, 1, 1⟩ true .vonTodesWegen 3 4 true = some .keineAusnahmeNachAbs2 ∧
    anmeldungTrotzdem8 ⟨2029, 1, 1⟩ ⟨2005, 1, 1⟩ true .vonTodesWegen 3 4 false = some .keineAusnahmeNachAbs2 ∧
    anmeldungTrotzdem8 ⟨2028, 12, 31⟩ ⟨2005, 1, 1⟩ true .vonTodesWegen 3 4 false = some .trotzdemMitGeschaeftsfuehrer := by decide

/-- **§ 8 Abs 4:** Wer ab 24 und eigenberechtigt die Voraussetzungen nicht selbst erfüllen musste, darf nur weiter, wenn er ihnen jetzt genügt. -/
theorem nachpruefung_beispiele :
    nachpruefung8 heute ⟨2000, 1, 1⟩ true false false = some .darfNichtWeiter ∧
    nachpruefung8 heute ⟨2000, 1, 1⟩ true false true = some .stehtNichtEntgegen ∧
    nachpruefung8 heute ⟨2000, 1, 1⟩ true true false = some .nichtErfasst ∧
    nachpruefung8 heute ⟨2010, 1, 1⟩ true false false = some .nichtErfasst ∧
    nachpruefung8 heute ⟨2000, 1, 1⟩ false false false = some .nichtErfasst := by decide

/-- **§ 9 Abs 1:** Gesellschaften brauchen den Geschäftsführer, die natürliche Person ist nicht erfasst. -/
theorem pflicht_nach_form :
    geschaeftsfuehrerPflicht9 heute .juristisch = some .geschaeftsfuehrerNoetig ∧
    geschaeftsfuehrerPflicht9 heute .offeneGesellschaft = some .geschaeftsfuehrerNoetig ∧
    geschaeftsfuehrerPflicht9 heute .kommanditgesellschaft = some .geschaeftsfuehrerNoetig ∧
    geschaeftsfuehrerPflicht9 heute .natuerlich = some .nichtErfasst := by decide

/-- **§ 9 Abs 2:** Scheidet er am 15. März 2026 aus, darf bis 15. September 2026 weiter ausgeübt werden, danach nicht; ein neuer Geschäftsführer beendet die Frage, die Behörde kann nur
    verkürzen. -/
theorem sechs_monate_ohne_geschaeftsfuehrer :
    weiterausuebung9 ⟨2026, 9, 15⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 9, 16⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes none none = some .darfNicht ∧
    weiterausuebung9 ⟨2026, 9, 16⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes (some ⟨2026, 9, 1⟩) none = some .mitNeuemGeschaeftsfuehrer ∧
    weiterausuebung9 ⟨2026, 8, 1⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes (some ⟨2026, 9, 1⟩) none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 5, 16⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes none (some ⟨2026, 5, 15⟩) = some .darfNicht ∧
    fristEnde9 ⟨2026, 3, 15⟩ 6 (some ⟨2027, 1, 1⟩) = ⟨2026, 9, 15⟩ ∧
    weiterausuebung9 ⟨2026, 3, 14⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes none none = some .nichtErfasst := by decide

/-- Das Fristende auf einem Sonntag (13. September 2026): am Montag, dem 14., ist offen, am 15. nicht mehr. -/
theorem sechs_monate_wochenende :
    weiterausuebung9 ⟨2026, 9, 13⟩ ⟨2026, 3, 13⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 9, 14⟩ ⟨2026, 3, 13⟩ .paragraf9OderAnderes none none = some .offen ∧
    weiterausuebung9 ⟨2026, 9, 15⟩ ⟨2026, 3, 13⟩ .paragraf9OderAnderes none none = some .darfNicht := by decide

/-- **§ 16 Abs 1:** Wer wegen fehlender Befähigung einen Geschäftsführer bestellt hatte, hat nur einen Monat: Scheidet er am 15. März 2026 aus, darf bis 15. April weiter ausgeübt werden, danach nicht.
    Bei der GmbH bleiben es sechs Monate (Lesart), die Behörde kann auch den Monat verkürzen, und für Rauchfangkehrer gibt es die Bestellung nach diesem Grund nicht. Ende am Samstag (15. August 2026):
    Mariä Himmelfahrt fällt auf den Samstag, am Montag ist offen. -/
theorem ein_monat_bei_fehlender_befaehigung :
    weiterausuebung9 ⟨2026, 4, 15⟩ ⟨2026, 3, 15⟩ (.fehlendeBefaehigung false) none none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 4, 16⟩ ⟨2026, 3, 15⟩ (.fehlendeBefaehigung false) none none = some .darfNicht ∧
    weiterausuebung9 ⟨2026, 4, 16⟩ ⟨2026, 3, 15⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 4, 1⟩ ⟨2026, 3, 15⟩ (.fehlendeBefaehigung false) none (some ⟨2026, 3, 31⟩) = some .darfNicht ∧
    weiterausuebung9 ⟨2026, 4, 1⟩ ⟨2026, 3, 15⟩ (.fehlendeBefaehigung true) none none = some .nichtErfasst ∧
    weiterausuebung9 ⟨2026, 8, 17⟩ ⟨2026, 7, 15⟩ (.fehlendeBefaehigung false) none none = some .offen ∧
    monateOhne9 .paragraf9OderAnderes = 6 ∧ monateOhne9 (.fehlendeBefaehigung false) = 1 := by decide

/-- **§ 9 Abs 2 Satz 2:** Eine Gefahr oder die vorherige Zeit ohne Geschäftsführer genügt. -/
theorem verkuerzung_beispiele :
    verkuerzungPflicht9 heute .ja false = some .zuVerkuerzen ∧ verkuerzungPflicht9 heute .nein true = some .zuVerkuerzen ∧
    verkuerzungPflicht9 heute .nein false = some .keinGrund ∧ verkuerzungPflicht9 heute .offen false = some .offen := by decide

private def og : Rechtsform := .offeneGesellschaft

/-- **§ 9 Abs 3:** Gesellschafter mit Geschäftsführung und Vertretung oder halbtags beschäftigter, voll versicherter Arbeitnehmer; 19 von 40 Stunden sind zu wenig, 20 genügen. -/
theorem abs3_personengesellschaft :
    abs3Entsprochen heute og true false .greiftNicht (.gesellschafter true true) = some .entspricht ∧
    abs3Entsprochen heute og true false .greiftNicht (.gesellschafter true false) = some .entsprichtNicht ∧
    abs3Entsprochen heute og true false .greiftNicht (.arbeitnehmer ⟨20, 40, true⟩) = some .entspricht ∧
    abs3Entsprochen heute og true false .greiftNicht (.arbeitnehmer ⟨19, 40, true⟩) = some .entsprichtNicht ∧
    abs3Entsprochen heute og true false .greiftNicht (.arbeitnehmer ⟨40, 40, false⟩) = some .entsprichtNicht ∧
    abs3Entsprochen heute og false false .greiftNicht (.arbeitnehmer ⟨0, 40, false⟩) = some .nichtAnzuwenden ∧
    abs3Entsprochen heute og true true .greiftNicht (.arbeitnehmer ⟨0, 40, false⟩) = some .nichtAnzuwenden ∧
    abs3Entsprochen heute .juristisch true false .greiftNicht (.arbeitnehmer ⟨40, 40, true⟩) = some .nichtAnzuwenden := by decide

/-- **§ 9 Abs 4 bis 6:** Die Ketten GmbH & Co KG, doppelstöckige Personengesellschaft und zweistufige Gestaltung; jede Stufe muss die Stellung haben. -/
theorem ketten_weg :
    wegGenuegt (.ueberJuristische true true none) = true ∧ wegGenuegt (.ueberJuristische true false (some ⟨20, 40, true⟩)) = true ∧
    wegGenuegt (.ueberJuristische false true none) = false ∧ wegGenuegt (.ueberJuristische true false none) = false ∧
    wegGenuegt (.ueberMitgliedsgesellschaft true true true) = true ∧ wegGenuegt (.ueberMitgliedsgesellschaft true true false) = false ∧
    wegGenuegt (.ueberMitgliedsgesellschaft true false true) = false ∧ wegGenuegt (.ueberMitgliedsgesellschaft false true true) = false ∧
    wegGenuegt (.zweistufig true true true) = true ∧ wegGenuegt (.zweistufig true false true) = false ∧
    wegGenuegt (.zweistufig true true false) = false ∧ wegGenuegt (.zweistufig false true true) = false := by decide

/-- **§ 9 Abs 3 Satz 2:** Der Tod des Gesellschafter-Geschäftsführers setzt Abs 3 bis zum Ende der Abhandlung aus, beim früheren Ausscheiden der Verlassenschaft nur bis dahin; am Endtag offen. -/
theorem todesfall_beispiele :
    todesfall9 heute true true none none = .greift ∧ todesfall9 heute false true none none = .greiftNicht ∧
    todesfall9 heute true false none none = .greiftNicht ∧ todesfall9 ⟨2026, 5, 1⟩ true true (some ⟨2026, 5, 2⟩) none = .greift ∧
    todesfall9 ⟨2026, 5, 2⟩ true true (some ⟨2026, 5, 2⟩) none = .offen ∧ todesfall9 ⟨2026, 5, 3⟩ true true (some ⟨2026, 5, 2⟩) none = .greiftNicht ∧
    todesfall9 ⟨2026, 5, 3⟩ true true (some ⟨2026, 6, 1⟩) (some ⟨2026, 5, 2⟩) = .greiftNicht ∧
    abs3Entsprochen heute og true false .greift (.gesellschafter false false) = some .nichtAnzuwenden ∧
    abs3Entsprochen heute og true false .offen (.gesellschafter false false) = some .offen ∧
    abs3Entsprochen heute og true false .offen (.gesellschafter true true) = some .entspricht := by decide

/-- **§ 12:** Nur der Wechsel zwischen OG und KG ist unberührt. -/
theorem formwechsel_beispiele :
    umwandlung12 heute .offeneGesellschaft .kommanditgesellschaft = some .unberuehrt ∧
    umwandlung12 heute .kommanditgesellschaft .offeneGesellschaft = some .unberuehrt ∧
    umwandlung12 heute .juristisch .offeneGesellschaft = some .nichtGeregelt := by decide

private def fremd (sv ea : Wertung) : Auslaender14 := ⟨sv, ea, none, false⟩

/-- **§ 14 Abs 1:** Staatsvertrag oder Erwerbsaufenthalt genügen; fehlt beides, darf die Person nicht; Unbekanntes bleibt offen. -/
theorem auslaender_offen :
    auslaenderDarf heute (fremd .ja .nein) = some .wieInlaender ∧ auslaenderDarf heute (fremd .nein .ja) = some .wieInlaender ∧
    auslaenderDarf heute (fremd .nein .nein) = some .darfNicht ∧ auslaenderDarf heute (fremd .offen .nein) = some .offen ∧
    auslaenderDarf heute (fremd .nein .offen) = some .offen ∧ auslaenderDarf ⟨2018, 7, 12⟩ (fremd .ja .ja) = none := by decide

/-- **§ 14 Abs 3:** Ehegatte oder Partner, Kinder unter 21 oder mit Unterhalt und Eltern mit Unterhalt dürfen ohne Rücksicht auf die Staatsangehörigkeit, wenn sie selbst ein Aufenthaltsrecht im EWR haben. -/
theorem familie_beispiele :
    auslaenderDarf heute ⟨.nein, .nein, some .ehegatteOderPartner, true⟩ = some .wieInlaender ∧
    auslaenderDarf heute ⟨.nein, .nein, some .ehegatteOderPartner, false⟩ = some .darfNicht ∧
    familienangehoerig heute (.absteigend ⟨2010, 1, 1⟩ false) = true ∧ familienangehoerig heute (.absteigend ⟨2005, 12, 26⟩ false) = true ∧
    familienangehoerig heute (.absteigend ⟨2005, 12, 25⟩ false) = false ∧ familienangehoerig heute (.absteigend ⟨2000, 1, 1⟩ true) = true ∧
    familienangehoerig heute (.aufsteigend false) = false ∧ familienangehoerig heute (.aufsteigend true) = true := by decide

/-- **§ 14 Abs 1 Satz 3, Abs 2, 4 und 5.** -/
theorem auslaender_uebrige :
    erstantrag14 heute true false = some .nichtRechtmaessig ∧ erstantrag14 heute true true = some .titelVorhanden ∧
    erstantrag14 heute false false = some .nichtErfasst ∧ bescheinigung14 heute true true = some .auszustellen ∧
    bescheinigung14 heute true false = some .nichtGeregelt ∧ bescheinigung14 heute false true = some .nichtGeregelt ∧
    auslandsTraeger14 heute true false .nein = some .nichtBetroffen ∧ auslandsTraeger14 heute false true .nein = some .nichtBetroffen ∧
    auslandsTraeger14 heute false false .nein = some .darfNicht ∧ auslandsTraeger14 heute false false .ja = some .nachStaatsvertrag ∧
    auslandsTraeger14 heute false false .offen = some .offen ∧
    zusatzWeg145 heute (.niederlassungstitel true true) = some .auchErfuellt ∧ zusatzWeg145 heute (.niederlassungstitel false true) = some .nichtUeberDiesenWeg ∧
    zusatzWeg145 heute (.schweiz true true true) = some .auchErfuellt ∧ zusatzWeg145 heute (.schweiz true true false) = some .nichtUeberDiesenWeg ∧
    zusatzWeg145 heute (.schweiz true false true) = some .nichtUeberDiesenWeg ∧ zusatzWeg145 heute (.sitzUndOrgane true true true) = some .auchErfuellt ∧
    zusatzWeg145 heute (.sitzUndOrgane true true false) = some .nichtUeberDiesenWeg ∧ zusatzWeg145 heute (.sitzUndOrgane true false true) = some .nichtUeberDiesenWeg := by decide

/-- **§ 15:** Ein anderes Hindernis verbietet; die fehlende Genehmigung schadet bei der Anmeldung nicht, bei der Ausübung ist sie nach § 15 offen. -/
theorem anlage_bei_anmeldung :
    hindernis15 heute .nein true .anmeldungOderBescheid = some .keinHindernisNachP15 ∧ hindernis15 heute .nein true .ausuebung = some .offen ∧
    hindernis15 heute .nein false .ausuebung = some .keinHindernisNachP15 ∧ hindernis15 heute .ja false .anmeldungOderBescheid = some .darfNicht ∧
    hindernis15 heute .offen false .anmeldungOderBescheid = some .offen := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_voraussetzungen8 :
    (((eigenberechtigung8 ⟨2002, 7, 31⟩ .natuerlich true).isNone && (eigenberechtigung8 ⟨2002, 8, 1⟩ .natuerlich true).isSome) &&
    ((anmeldungTrotzdem8 ⟨2002, 7, 31⟩ ⟨2010, 1, 1⟩ false .vonTodesWegen 1 1 false).isNone && (anmeldungTrotzdem8 ⟨2002, 8, 1⟩ ⟨2010, 1, 1⟩ false .vonTodesWegen 1 1 false).isSome) &&
    ((handelnder8 ⟨2002, 7, 31⟩ true).isNone && (handelnder8 ⟨2002, 8, 1⟩ true).isSome) &&
    ((nachVerlust8 ⟨2002, 7, 31⟩ true).isNone && (nachVerlust8 ⟨2002, 8, 1⟩ true).isSome) &&
    ((nachpruefung8 ⟨2002, 7, 31⟩ ⟨1980, 1, 1⟩ true false true).isNone && (nachpruefung8 ⟨2002, 8, 1⟩ ⟨1980, 1, 1⟩ true false true).isSome) &&
    ((geschaeftsfuehrerPflicht9 ⟨2006, 12, 31⟩ .juristisch).isNone && (geschaeftsfuehrerPflicht9 ⟨2007, 1, 1⟩ .juristisch).isSome) &&
    ((verkuerzungPflicht9 ⟨2006, 12, 31⟩ .ja true).isNone && (verkuerzungPflicht9 ⟨2007, 1, 1⟩ .ja true).isSome) &&
    ((weiterausuebung9 ⟨2006, 12, 31⟩ ⟨2000, 1, 1⟩ .paragraf9OderAnderes none none).isNone && (weiterausuebung9 ⟨2007, 1, 1⟩ ⟨2000, 1, 1⟩ .paragraf9OderAnderes none none).isSome) &&
    ((abs3Entsprochen ⟨2006, 12, 31⟩ .offeneGesellschaft true false .greiftNicht (.gesellschafter true true)).isNone && (abs3Entsprochen ⟨2007, 1, 1⟩ .offeneGesellschaft true false .greiftNicht (.gesellschafter true true)).isSome) &&
    ((umwandlung12 ⟨2006, 12, 31⟩ .offeneGesellschaft .kommanditgesellschaft).isNone && (umwandlung12 ⟨2007, 1, 1⟩ .offeneGesellschaft .kommanditgesellschaft).isSome) &&
    ((auslaenderDarf ⟨2018, 7, 12⟩ ⟨.ja, .ja, none, false⟩).isNone && (auslaenderDarf ⟨2018, 7, 13⟩ ⟨.ja, .ja, none, false⟩).isSome) &&
    ((erstantrag14 ⟨2018, 7, 12⟩ true true).isNone && (erstantrag14 ⟨2018, 7, 13⟩ true true).isSome) &&
    ((bescheinigung14 ⟨2018, 7, 12⟩ true true).isNone && (bescheinigung14 ⟨2018, 7, 13⟩ true true).isSome) &&
    ((auslandsTraeger14 ⟨2018, 7, 12⟩ true true .nein).isNone && (auslandsTraeger14 ⟨2018, 7, 13⟩ true true .nein).isSome) &&
    ((zusatzWeg145 ⟨2018, 7, 12⟩ (.niederlassungstitel true true)).isNone && (zusatzWeg145 ⟨2018, 7, 13⟩ (.niederlassungstitel true true)).isSome) &&
    ((hindernis15 ⟨2002, 7, 31⟩ .nein false .ausuebung).isNone && (hindernis15 ⟨2002, 8, 1⟩ .nein false .ausuebung).isSome)) = true := by decide

/-- **§§ 8, 9:** Das 24. Lebensjahr am Geburtstag; die behördliche Frist verlängert nie über sechs Monate; am Tag des Ausscheidens und der Neubestellung. -/
theorem raender_p8_p9 :
    nachpruefung8 ⟨2026, 12, 25⟩ ⟨2002, 12, 25⟩ true false false = some .darfNichtWeiter ∧
    nachpruefung8 ⟨2026, 12, 25⟩ ⟨2002, 12, 26⟩ true false false = some .nichtErfasst ∧
    fristEnde9 ⟨2026, 1, 15⟩ 6 (some ⟨2026, 7, 30⟩) = ⟨2026, 7, 15⟩ ∧ fristEnde9 ⟨2026, 1, 15⟩ 6 (some ⟨2026, 7, 1⟩) = ⟨2026, 7, 1⟩ ∧
    weiterausuebung9 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterausuebung9 ⟨2026, 4, 1⟩ ⟨2026, 3, 2⟩ .paragraf9OderAnderes (some ⟨2026, 4, 1⟩) none = some .mitNeuemGeschaeftsfuehrer := by decide

/-- **§ 9 Abs 3 und § 12:** Am Tag des Ereignisses offen, davor gilt die Ausnahme; nur der Wechsel zwischen OG und KG ist geregelt. -/
theorem raender_p9_p12 :
    todesfall9 ⟨2026, 1, 1⟩ true true none (some ⟨2026, 2, 1⟩) = .greift ∧ todesfall9 ⟨2026, 2, 1⟩ true true none (some ⟨2026, 2, 1⟩) = .offen ∧
    todesfall9 ⟨2026, 3, 1⟩ true true none (some ⟨2026, 2, 1⟩) = .greiftNicht ∧
    umwandlung12 ⟨2026, 1, 1⟩ .offeneGesellschaft .offeneGesellschaft = some .nichtGeregelt ∧
    umwandlung12 ⟨2026, 1, 1⟩ .offeneGesellschaft .juristisch = some .nichtGeregelt ∧
    umwandlung12 ⟨2026, 1, 1⟩ .natuerlich .kommanditgesellschaft = some .nichtGeregelt ∧
    umwandlung12 ⟨2026, 1, 1⟩ .juristisch .offeneGesellschaft = some .nichtGeregelt ∧
    auslaenderDarf ⟨2026, 1, 1⟩ ⟨.nein, .nein, none, true⟩ = some .darfNicht := by decide

end AustrianLawLean.GewO.Voraussetzungen8
