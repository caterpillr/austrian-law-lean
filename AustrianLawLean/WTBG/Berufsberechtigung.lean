import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.RAO.Haftpflicht

/-!
# Wirtschaftstreuhänder: Berufsberechtigung, Voraussetzungen, Haftpflicht, Fachprüfung (§§ 5, 8, 9, 10, 11, 13 WTBG 2017)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wirtschaftstreuhandberufsgesetz 2017 (WTBG 2017), BGBl. I Nr. 137/2017: § 5 (`NOR40197353`), § 8 (`NOR40197356`),
§ 9 (`NOR40197357`), § 10 (`NOR40197358`), § 11 (`NOR40197359`), § 13 (`NOR40275636`). Keine dieser Bestimmungen hat eine kundgemachte spätere Fassung (abgefragt mit `--datum 2029-06-01`:
dieselben Dokumentnummern).

Zitate:
* **§ 5 Abs 2 und 3 WTBG 2017:** „Eine natürliche Person ist berufsberechtigt und somit zur selbständigen Ausübung eines Wirtschaftstreuhandberufes berechtigt, nachdem sie durch die Kammer der Wirtschaftstreuhänder öffentlich bestellt wurde. (3) Eine Gesellschaft ist berufsberechtigt und somit zur selbständigen Ausübung eines Wirtschaftstreuhandberufes berechtigt, nachdem sie durch die Kammer der Wirtschaftstreuhänder anerkannt wurde.“
* **§ 8 Abs 1 WTBG 2017:** „Allgemeine Voraussetzungen für die öffentliche Bestellung sind: 1. die volle Handlungsfähigkeit, 2. die besondere Vertrauenswürdigkeit, 3. geordnete wirtschaftliche Verhältnisse, 4. eine aufrechte Vermögensschaden-Haftpflichtversicherung und 5. ein Berufssitz.“
* **§ 8 Abs 2 WTBG 2017:** „Weitere Voraussetzungen für die öffentliche Bestellung als 1. Steuerberater sind die erfolgreich abgelegte Fachprüfung für Steuerberater und eine zumindest dreijährige Praxiszeit als Berufsanwärter, davon eine mindestens zwei Jahre umfassende hauptberufliche steuerberatende Tätigkeit in Österreich und 2. Wirtschaftsprüfer sind ein erfolgreich absolviertes facheinschlägiges Hochschulstudium oder ein facheinschlägiges Fachhochschulstudium mit einem Arbeitsaufwand von zumindest 180 ECTS-Anrechnungspunkten, die erfolgreich abgelegte Fachprüfung für Wirtschaftsprüfer und eine zumindest dreijährige Praxiszeit als Berufsanwärter, davon eine mindestens zwei Jahre umfassende hauptberufliche wirtschaftsprüfende Tätigkeiten in einem Mitgliedstaat der EU oder einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum.“
* **§ 8 Abs 3 und 4 WTBG 2017:** „(3) Ein Berufsberechtigter ist von der Aufrechterhaltung der Vermögensschaden-Haftpflichtversicherung befreit, wenn er den Wirtschaftstreuhandberuf ausschließlich in einem Dienstverhältnis bei einem anderen Wirtschaftstreuhänder ausübt. (4) Ein Berufsberechtigter ist von der Aufrechterhaltung eines Berufssitzes befreit, 1. wenn er den Wirtschaftstreuhandberuf ausschließlich in einem Dienstverhältnis ausübt oder 2. während des Ruhens seiner Befugnis.“
* **§ 9 WTBG 2017:** „Die besondere Vertrauenswürdigkeit liegt dann nicht vor, wenn der Berufswerber rechtskräftig verurteilt oder bestraft worden ist 1. a) von einem Gericht wegen einer mit Vorsatz begangenen strafbaren Handlung zu einer mehr als dreimonatigen Freiheitsstrafe oder b) von einem Gericht wegen einer mit Bereicherungsvorsatz begangenen strafbaren Handlung oder c) von einem Gericht wegen eines Finanzvergehens oder d) von einer Finanzstrafbehörde wegen eines vorsätzlichen Finanzvergehens mit Ausnahme einer Finanzordnungswidrigkeit und 2. diese Verurteilung oder Bestrafung noch nicht getilgt ist oder solange die Beschränkung der Auskunft gemäß § 6 Abs. 2 oder Abs. 3 des Tilgungsgesetzes 1972, BGBl. Nr. 68, noch nicht eingetreten ist.“
* **§ 10 Abs 1 WTBG 2017:** „Geordnete wirtschaftliche Verhältnisse liegen dann nicht vor, wenn 1. über das Vermögen des Berufswerbers ein Insolvenzverfahren anhängig oder innerhalb der letzten zehn Jahre rechtskräftig eröffnet worden ist, sofern dieses nicht durch Bestätigung eines Sanierungsplanes mit einer Quote von zumindest 20% oder eines Zahlungsplanes aufgehoben worden ist, oder 2. über das Vermögen des Berufswerbers innerhalb der letzten zehn Jahre zweimal rechtskräftig ein Sanierungsverfahren eröffnet worden ist und mittlerweile nicht sämtliche diesen Verfahren zugrundeliegenden Verbindlichkeiten nachgelassen oder beglichen worden sind, oder 3. gegen den Berufswerber innerhalb der letzten zehn Jahre ein Insolvenzverfahren mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben worden ist und die Überschuldung nicht beseitigt wurde.“
* **§ 11 Abs 1 WTBG 2017:** „Berufsberechtigte sind verpflichtet, für Schäden aus ihrer Tätigkeit eine Vermögensschaden-Haftpflichtversicherung bei einem zum Betrieb nach den Bestimmungen des Versicherungsaufsichtsgesetzes 2016, BGBl. I Nr. 34/2015, berechtigten Versicherer abzuschließen und für die gesamte Dauer des Bestehens ihrer Berufsberechtigung aufrechtzuerhalten.“
* **§ 11 Abs 3 WTBG 2017:** „Die Versicherungssumme dieser Versicherung darf nicht geringer sein als 72 673 Euro für jeden einzelnen Versicherungsfall.“
* **§ 11 Abs 4 WTBG 2017:** „Ist der Versicherungspflichtige Versicherter in einer Versicherung für fremde Rechnung, wird nur dann der Versicherungspflicht entsprochen, wenn nur er über die seinen Versicherungsschutz betreffenden Rechte aus dem Versicherungsvertrag verfügen kann und ihm für jeden Versicherungsfall zumindest die gesetzliche Mindestversicherungssumme zur Verfügung steht.“
* **§ 13 Abs 1 WTBG 2017:** „Zur Fachprüfung ist zuzulassen, wer ein facheinschlägiges Hochschulstudium oder ein facheinschlägiges Fachhochschulstudium in Österreich oder in einem Mitgliedstaat der EU oder eines Vertragsstaates des Abkommens über den Europäischen Wirtschaftsraum oder der Schweiz mit einem Arbeitsaufwand von zumindest 180 ECTS-Anrechnungspunkten erfolgreich absolviert hat und 1. mindestens eineinhalb Jahre als Berufsanwärter bei einem Berufsberechtigten oder 2. mindestens eineinhalb Jahre bei einem anerkannten Revisionsverband […] tätig war oder 3. die Fachprüfung zum Genossenschaftsrevisor erfolgreich abgelegt hat.“
* **§ 13 Abs 2 und 3 WTBG 2017:** „(2) Zur Fachprüfung ist ebenfalls zuzulassen, wer 1. nach der öffentlichen Bestellung zum Bilanzbuchhalter den Beruf Bilanzbuchhalter mindestens dreieinhalb Jahre hauptberuflich selbständig oder unselbständig ausgeübt hat oder 2. über eine Berufsberechtigung nach diesem Bundesgesetz verfügt. (3) Tätigkeiten gemäß Abs. 1 Z 1 und 2 und Abs. 2 Z 1, welche die bei Wirtschaftstreuhändern festgesetzte Arbeitszeit nicht erreichen, sind nur verhältnismäßig anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WTBG 2017 §9"`, `"§10"`, `"§11"`, `"§13"` (Justiz): jeweils 0 Treffer. Es wird keine Rechtsprechung zitiert.

## Befunde

* **Alle fünf allgemeinen Voraussetzungen sind kumulativ** (§ 8 Abs 1); die Befreiungen von Versicherung und Berufssitz nach § 8 Abs 3 und 4 gelten nur bei ausschließlicher Tätigkeit im Dienstverhältnis (Versicherung: bei einem *anderen Wirtschaftstreuhänder*, Berufssitz: in einem Dienstverhältnis allgemein) und beim Berufssitz zusätzlich beim Ruhen. Der Unterschied ist im Modell sichtbar (`dienstverhaeltnis_andere_befreiungen`). Die Ausnahme der Versicherungspflicht für einzelne Tätigkeiten nach § 11 Abs 2 (ein anderer Berufsberechtigter haftet und ist mitversichert) ist nicht modelliert.
* **Mindestversicherungssumme 72 673 Euro** je Versicherungsfall, im Modell 7 267 300 Cent (`mindestsummeCent`). Das ist weniger als die 400 000 Euro, die § 21a RAO für die Einzelanwaltskanzlei verlangt (siehe `RAO.Haftpflicht`). Eine Obergrenze für alle Versicherungsfälle eines Jahres regelt § 11 Abs 3 Satz 2 nur durch Verweis auf § 158c VersVG; sie ist nicht modelliert.
* **Fachprüfung (§ 13):** Die Zulassung ist ohne Praxis nicht möglich (bei einer festgesetzten Vollzeit von mehr als null Stunden, siehe `zeitErfuellt`); die teilweise Anrechnung von Teilzeittätigkeit (Abs 3) rechnet das Modell ohne Rundung als Bruchteil der Vollzeit (`zeitErfuellt`, Lesart). Teilzeit wird höchstens bis zur Vollzeit angerechnet.
* Sätze, die nur Definitionen entfalten (ausgewiesen): `dienstverhaeltnis_andere_befreiungen`, `zeitErfuellt_vollzeit`, `kein_berufssitz_im_ruhen`.

## Annahmen und Lesarten

* Beträge in Cent, Zeiten in Monaten, Quoten in Prozent.
* **§ 9 Z 2** (Issue-Kandidat, Lesart): Das Gesetz verbindet „noch nicht getilgt ist“ mit „oder solange die Beschränkung der Auskunft … noch nicht eingetreten ist“. Das Modell liest wörtlich: Die Vertrauenswürdigkeit fehlt, solange die Verurteilung noch nicht getilgt ist **oder** die Auskunftsbeschränkung noch nicht eingetreten ist. Weil die Auskunftsbeschränkung der Tilgung regelmäßig vorangeht, hat der zweite Teil nach dieser Lesart keinen eigenen Anwendungsbereich; ob gemeint war, dass die Beschränkung der Auskunft die Wirkung beendet, ist offen (`Tilgungsstand`).
* **§ 9 Z 1:** Die „mehr als dreimonatige“ Freiheitsstrafe ist ein Parameter (`ueberDreiMonate`); das Modell rechnet sie nicht aus Tagen. Die Z 1 lit a bis d sind Alternativen.
* **§ 10 Abs 1 Z 1:** Die Ausnahme („sofern dieses nicht … aufgehoben worden ist“) bezieht das Modell auf das rechtskräftig eröffnete Verfahren; ein noch anhängiges Verfahren kann nicht durch Aufhebung ausgenommen sein. „Innerhalb der letzten zehn Jahre“ ist mit `Datum.plusJahre` (Klemmregel) gerechnet, der letzte Tag zählt noch dazu (Lesart; das Gesetz sagt nichts zum Fristende). Dass Sanierungsplan mit Quote und Zahlungsplan alternativ sind, liest das Modell aus „oder“.
* **§ 10 Abs 1 Z 2 und 3** sind als Merkmale gegeben (`Verhaeltnisse`), das Modell prüft nicht, ob „sämtliche diesen Verfahren zugrundeliegenden Verbindlichkeiten nachgelassen oder beglichen“ sind.
* **§ 8 Abs 2:** Bei beiden Berufen verlangt das Modell 36 Monate Praxiszeit insgesamt, davon 24 Monate hauptberuflich; der Ort der hauptberuflichen Tätigkeit ist Parameter (Steuerberater: Österreich; Wirtschaftsprüfer: EU oder EWR). Für „insgesamt ist eine Ausbildung gemäß Art. 6 und 10 der Abschlussprüfungs-RL nachzuweisen“ (Satz 2 der Z 2) gibt es keine Rechenregel.

## Nicht modelliert

* Die Ausnahme von der Versicherungspflicht nach § 11 Abs 2, die Meldepflicht der Versicherer (§ 11 Abs 5), die „Vertrauenswürdigkeit“ jenseits der Verurteilungen des § 9, Handlungsfähigkeit, Gesellschaften (Anerkennung, §§ 41 ff), Dienstleistungs- und Niederlassungsfreiheit (§§ 6, 7), Berufssitz (§ 12), das Verfahren (§§ 14 bis 16), das Fachprüfungsverfahren selbst, die Bestellungsurkunde, das Ruhen und Erlöschen (§§ 18 ff) und der Verordnungsinhalt zu § 13 Abs 4.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WTBG.Berufsberechtigung

open AustrianLawLean.Grundlagen

/-- Die beiden Wirtschaftstreuhandberufe (§ 1 Abs 1 WTBG 2017). -/
inductive Beruf where
  /-- Steuerberater. -/
  | steuerberater
  /-- Wirtschaftsprüfer. -/
  | wirtschaftspruefer
  deriving DecidableEq, Repr

/-! ## Besondere Vertrauenswürdigkeit (§ 9) -/

/-- Stand der Tilgung einer Verurteilung oder Bestrafung (§ 9 Z 2 WTBG 2017). -/
inductive Tilgungsstand where
  /-- Weder die Beschränkung der Auskunft (§ 6 Abs 2 oder 3 TilgG 1972) noch die Tilgung ist eingetreten. -/
  | auskunftNochNichtBeschraenkt
  /-- Die Beschränkung der Auskunft ist eingetreten, die Tilgung noch nicht. -/
  | auskunftBeschraenktNichtGetilgt
  /-- Die Verurteilung ist getilgt. -/
  | getilgt
  deriving DecidableEq, Repr

/-- Eine rechtskräftige Verurteilung oder Bestrafung mit den Merkmalen des § 9 Z 1 WTBG 2017. -/
structure Verurteilung where
  /-- lit a: vom Gericht wegen einer vorsätzlichen strafbaren Handlung zu mehr als drei Monaten Freiheitsstrafe. -/
  gerichtVorsatzUeberDreiMonate : Bool
  /-- lit b: vom Gericht wegen einer mit Bereicherungsvorsatz begangenen strafbaren Handlung. -/
  gerichtBereicherungsvorsatz : Bool
  /-- lit c: vom Gericht wegen eines Finanzvergehens. -/
  gerichtFinanzvergehen : Bool
  /-- lit d: von einer Finanzstrafbehörde wegen eines vorsätzlichen Finanzvergehens, ausgenommen Finanzordnungswidrigkeit. -/
  finanzbehoerdeVorsaetzlichOhneOrdnungswidrigkeit : Bool
  /-- Stand der Tilgung (Z 2). -/
  stand : Tilgungsstand
  deriving DecidableEq, Repr

/-- § 9 Z 1: Die Verurteilung oder Bestrafung hat eines der Merkmale lit a bis d. -/
def tatbestand (v : Verurteilung) : Bool :=
  v.gerichtVorsatzUeberDreiMonate || v.gerichtBereicherungsvorsatz || v.gerichtFinanzvergehen ||
  v.finanzbehoerdeVorsaetzlichOhneOrdnungswidrigkeit

/-- § 9 Z 2 (wörtliche Lesart, siehe Dateikopf): Die Verurteilung wirkt noch, solange sie nicht getilgt ist. -/
def wirktNoch (s : Tilgungsstand) : Bool :=
  match s with
  | .getilgt => false
  | _ => true

/-- § 9 WTBG 2017: Die besondere Vertrauenswürdigkeit liegt vor, wenn keine einschlägige, noch wirkende Verurteilung vorhanden ist. -/
def vertrauenswuerdig (vs : List Verurteilung) : Bool :=
  !(vs.any (fun v => tatbestand v && wirktNoch v.stand))

/-- Eine getilgte Verurteilung schließt die Vertrauenswürdigkeit nicht aus. -/
theorem getilgt_schadet_nicht (v : Verurteilung) (h : v.stand = .getilgt) : vertrauenswuerdig [v] = true := by
  simp [vertrauenswuerdig, wirktNoch, h]

/-- Befund: Eine nicht getilgte Verurteilung wegen eines Finanzvergehens durch das Gericht schließt die Vertrauenswürdigkeit aus, auch wenn die Auskunft schon beschränkt ist (wörtliche Lesart). -/
theorem finanzvergehen_schliesst_aus (v : Verurteilung) (h1 : v.gerichtFinanzvergehen = true) (h2 : v.stand ≠ .getilgt) :
    vertrauenswuerdig [v] = false := by
  cases hs : v.stand <;> simp_all [vertrauenswuerdig, tatbestand, wirktNoch]

/-! ## Geordnete wirtschaftliche Verhältnisse (§ 10) -/

/-- Wie ein eröffnetes Insolvenzverfahren beendet wurde. -/
inductive Aufhebung where
  /-- Nicht aufgehoben (noch anhängig oder anders beendet). -/
  | nichtAufgehoben
  /-- Aufgehoben durch Bestätigung eines Sanierungsplans mit der gegebenen Quote in Prozent. -/
  | sanierungsplan (quoteProzent : Nat)
  /-- Aufgehoben durch Bestätigung eines Zahlungsplans. -/
  | zahlungsplan
  /-- Aus einem anderen Grund aufgehoben (zum Beispiel Schlussverteilung). -/
  | sonst
  deriving DecidableEq, Repr

/-- Das Vermögen des Berufswerbers betreffende Verfahren (§ 10 Abs 1 WTBG 2017). -/
structure Verhaeltnisse where
  /-- Ein Insolvenzverfahren ist anhängig. -/
  insolvenzAnhaengig : Bool
  /-- Tag der rechtskräftigen Eröffnung eines Insolvenzverfahrens; `none`: keines eröffnet. -/
  eroeffnet : Option Datum
  /-- Wie dieses Verfahren aufgehoben wurde. -/
  aufhebung : Aufhebung
  /-- Z 2: Innerhalb von zehn Jahren wurde zweimal rechtskräftig ein Sanierungsverfahren eröffnet. -/
  sanierungsverfahrenZweimal : Bool
  /-- Z 2: Nicht sämtliche Verbindlichkeiten aus diesen Verfahren sind nachgelassen oder beglichen. -/
  verbindlichkeitenOffen : Bool
  /-- Z 3: Innerhalb von zehn Jahren wurde ein Insolvenzverfahren mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben. -/
  mangelsVermoegens : Bool
  /-- Z 3: Die Überschuldung wurde nicht beseitigt. -/
  ueberschuldungBesteht : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 1: Das Verfahren hindert die geordneten Verhältnisse nicht, wenn es durch Sanierungsplan mit Quote von mindestens 20 Prozent oder durch Zahlungsplan aufgehoben wurde. -/
def aufhebungEntlastet : Aufhebung → Bool
  | .sanierungsplan q => 20 ≤ q
  | .zahlungsplan => true
  | _ => false

/-- § 10 Abs 1 WTBG 2017: Geordnete wirtschaftliche Verhältnisse fehlen bei Z 1, Z 2 oder Z 3. `heute` ist der Tag der Prüfung. -/
def geordnet (v : Verhaeltnisse) (heute : Datum) : Bool :=
  let z1Eroeffnet :=
    match v.eroeffnet with
    | some d => heute.le (d.plusJahre 10) && !aufhebungEntlastet v.aufhebung
    | none => false
  let z1 := v.insolvenzAnhaengig || z1Eroeffnet
  let z2 := v.sanierungsverfahrenZweimal && v.verbindlichkeitenOffen
  let z3 := v.mangelsVermoegens && v.ueberschuldungBesteht
  !(z1 || z2 || z3)

/-! ## Haftpflichtversicherung (§ 11, § 8 Abs 3) -/

/-- § 11 Abs 3 WTBG 2017: Mindestversicherungssumme je Versicherungsfall, 72 673 Euro in Cent. -/
def mindestsummeCent : Nat := 7267300

/-- Die Versicherung eines Berufsberechtigten (§ 11 Abs 3 und 4 WTBG 2017). -/
structure Versicherung where
  /-- Versicherungssumme je Versicherungsfall in Cent. -/
  summeCent : Nat
  /-- Es handelt sich um eine Versicherung für fremde Rechnung (Abs 4). -/
  fuerFremdeRechnung : Bool
  /-- Abs 4: Nur der Versicherte kann über die seinen Versicherungsschutz betreffenden Rechte verfügen. -/
  nurVersicherterVerfuegt : Bool
  /-- Abs 4: Dem Versicherten steht für jeden Versicherungsfall zumindest die gesetzliche Mindestsumme zur Verfügung. -/
  mindestsummeFuerIhnVerfuegbar : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 3 und 4 WTBG 2017: Die Versicherung entspricht der Versicherungspflicht. -/
def entspricht (v : Versicherung) : Bool :=
  mindestsummeCent ≤ v.summeCent && (!v.fuerFremdeRechnung || (v.nurVersicherterVerfuegt && v.mindestsummeFuerIhnVerfuegbar))

/-- Wie ein Berufsberechtigter den Beruf ausübt (für die Befreiungen des § 8 Abs 3 und 4). -/
inductive Ausuebung where
  /-- Selbständig. -/
  | selbstaendig
  /-- Ausschließlich im Dienstverhältnis bei einem anderen Wirtschaftstreuhänder. -/
  | dienstverhaeltnisWirtschaftstreuhaender
  /-- Ausschließlich im Dienstverhältnis bei einem anderen Arbeitgeber. -/
  | dienstverhaeltnisSonst
  deriving DecidableEq, Repr

/-- § 8 Abs 3 WTBG 2017: Von der Aufrechterhaltung der Versicherung befreit ist, wer ausschließlich bei einem anderen Wirtschaftstreuhänder im Dienstverhältnis tätig ist (die Ausnahme der Versicherungspflicht für einzelne Tätigkeiten nach § 11 Abs 2 ist nicht modelliert). -/
def versicherungBefreit (a : Ausuebung) : Bool := a == .dienstverhaeltnisWirtschaftstreuhaender

/-- § 8 Abs 4 WTBG 2017: Vom Berufssitz befreit ist, wer ausschließlich in einem Dienstverhältnis tätig ist, und wer sich im Ruhen der Befugnis befindet. -/
def berufssitzBefreit (a : Ausuebung) (ruht : Bool) : Bool := a != .selbstaendig || ruht

/-- (ausgewiesen: entfaltet `versicherungBefreit` und `berufssitzBefreit`) Das Dienstverhältnis bei einem Arbeitgeber, der kein Wirtschaftstreuhänder ist, befreit vom Berufssitz, nicht von der Versicherung. -/
theorem dienstverhaeltnis_andere_befreiungen :
    versicherungBefreit .dienstverhaeltnisSonst = false ∧ berufssitzBefreit .dienstverhaeltnisSonst false = true := by
  decide

/-- (ausgewiesen: entfaltet `berufssitzBefreit`) Während des Ruhens ist der Berufssitz entbehrlich, auch bei selbständiger Ausübung. -/
theorem kein_berufssitz_im_ruhen (a : Ausuebung) : berufssitzBefreit a true = true := by
  simp [berufssitzBefreit]

/-- Befund: Die Mindestsumme für Wirtschaftstreuhänder (72 673 Euro) liegt unter der des Einzelanwalts nach § 21a Abs 3 RAO (400 000 Euro). -/
theorem mindestsumme_kleiner_als_einzelanwalt :
    mindestsummeCent < RAO.Haftpflicht.mindestsummeCent .einzelanwaltOderPartnerschaft := by
  decide

/-- Eine Versicherung für eigene Rechnung mit genau der Mindestsumme genügt; eine mit einem Cent weniger nicht. -/
theorem summe_grenze :
    entspricht ⟨7267300, false, false, false⟩ = true ∧ entspricht ⟨7267299, false, false, false⟩ = false := by
  decide

/-- Befund: Bei einer Versicherung für fremde Rechnung genügt die Summe allein nicht (Abs 4). -/
theorem fremde_rechnung_braucht_verfuegung :
    entspricht ⟨10000000, true, false, true⟩ = false ∧ entspricht ⟨10000000, true, true, false⟩ = false ∧
    entspricht ⟨10000000, true, true, true⟩ = true := by
  decide

/-! ## Voraussetzungen der öffentlichen Bestellung (§§ 5, 8) -/

/-- Praxis eines Berufswerbers in Monaten (§ 8 Abs 2 WTBG 2017). -/
structure Praxis where
  /-- Praxiszeit als Berufsanwärter insgesamt in Monaten. -/
  gesamtMonate : Nat
  /-- Davon hauptberufliche Tätigkeit der jeweiligen Art (Steuerberatung beziehungsweise Wirtschaftsprüfung) in Monaten. -/
  hauptberuflichMonate : Nat
  /-- Die hauptberufliche Tätigkeit lag im geforderten Gebiet (Steuerberater: Österreich; Wirtschaftsprüfer: Mitgliedstaat der EU oder des EWR). -/
  imGeforderteGebiet : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 2: mindestens 36 Monate Praxis, davon mindestens 24 Monate hauptberuflich im geforderten Gebiet. -/
def praxisErfuellt (p : Praxis) : Bool :=
  36 ≤ p.gesamtMonate && 24 ≤ p.hauptberuflichMonate && p.imGeforderteGebiet

/-- Ein Berufswerber für die öffentliche Bestellung einer natürlichen Person. -/
structure Berufswerber where
  /-- Der angestrebte Beruf. -/
  beruf : Beruf
  /-- Volle Handlungsfähigkeit (§ 8 Abs 1 Z 1). -/
  handlungsfaehig : Bool
  /-- Verurteilungen und Bestrafungen (§ 9). -/
  verurteilungen : List Verurteilung
  /-- Verfahren über das Vermögen (§ 10). -/
  verhaeltnisse : Verhaeltnisse
  /-- Eine aufrechte Versicherung (§ 11); `none`: keine. -/
  versicherung : Option Versicherung
  /-- Ein Berufssitz ist vorhanden. -/
  berufssitz : Bool
  /-- Wie der Beruf ausgeübt werden soll (für die Befreiungen). -/
  ausuebung : Ausuebung
  /-- Das Ruhen der Befugnis ist beantragt oder eingetreten (für den Berufssitz). -/
  ruht : Bool
  /-- Facheinschlägiges Hochschul- oder Fachhochschulstudium mit mindestens 180 ECTS (nur Wirtschaftsprüfer). -/
  ectsStudium : Nat
  /-- Die Fachprüfung für den jeweiligen Beruf wurde bestanden. -/
  fachpruefung : Bool
  /-- Praxis (§ 8 Abs 2). -/
  praxis : Praxis
  deriving DecidableEq, Repr

/-- Was für die öffentliche Bestellung fehlen kann. -/
inductive Fehlt where
  /-- Volle Handlungsfähigkeit (Abs 1 Z 1). -/
  | handlungsfaehigkeit
  /-- Besondere Vertrauenswürdigkeit (Abs 1 Z 2, § 9). -/
  | vertrauenswuerdigkeit
  /-- Geordnete wirtschaftliche Verhältnisse (Abs 1 Z 3, § 10). -/
  | wirtschaftlicheVerhaeltnisse
  /-- Aufrechte Haftpflichtversicherung (Abs 1 Z 4, § 11). -/
  | haftpflichtversicherung
  /-- Berufssitz (Abs 1 Z 5). -/
  | berufssitz
  /-- Fachprüfung (Abs 2). -/
  | fachpruefung
  /-- Praxis (Abs 2). -/
  | praxis
  /-- Studium mit 180 ECTS (Abs 2 Z 2, Wirtschaftsprüfer). -/
  | studium
  deriving DecidableEq, Repr

/-- § 8 Abs 1 bis 4 WTBG 2017: Die fehlenden Voraussetzungen in der Reihenfolge des Gesetzes. -/
def fehlende (b : Berufswerber) (heute : Datum) : List Fehlt :=
  (if b.handlungsfaehig then [] else [Fehlt.handlungsfaehigkeit]) ++
  (if vertrauenswuerdig b.verurteilungen then [] else [Fehlt.vertrauenswuerdigkeit]) ++
  (if geordnet b.verhaeltnisse heute then [] else [Fehlt.wirtschaftlicheVerhaeltnisse]) ++
  (if versicherungBefreit b.ausuebung ||
      (match b.versicherung with
       | some v => entspricht v
       | none => false) then [] else [Fehlt.haftpflichtversicherung]) ++
  (if berufssitzBefreit b.ausuebung b.ruht || b.berufssitz then [] else [Fehlt.berufssitz]) ++
  (if b.fachpruefung then [] else [Fehlt.fachpruefung]) ++
  (if praxisErfuellt b.praxis then [] else [Fehlt.praxis]) ++
  (if b.beruf == .wirtschaftspruefer && b.ectsStudium < 180 then [Fehlt.studium] else [])

/-- § 5 Abs 2: Die öffentliche Bestellung durch die Kammer ist möglich, wenn nichts fehlt. -/
def bestellbar (b : Berufswerber) (heute : Datum) : Bool := (fehlende b heute).isEmpty

/-- Befund: Wer bestellbar ist, hat alle Voraussetzungen; wer nicht bestellbar ist, dem fehlt mindestens eine. -/
theorem bestellbar_iff (b : Berufswerber) (heute : Datum) : bestellbar b heute = true ↔ fehlende b heute = [] := by
  simp [bestellbar]

/-! ## Zulassung zur Fachprüfung (§ 13) -/

/-- Auf welchem Weg die Zulassung zur Fachprüfung erreicht wird (§ 13 Abs 1 und 2). -/
inductive Weg where
  /-- Abs 1 Z 1: Studium und mindestens 18 Monate als Berufsanwärter bei einem Berufsberechtigten. -/
  | berufsanwaerter
  /-- Abs 1 Z 2: Studium und mindestens 18 Monate bei einem anerkannten Revisionsverband oder der Prüfungsstelle des Sparkassen-Prüfungsverbandes. -/
  | revisionsverband
  /-- Abs 1 Z 3: Studium und Fachprüfung zum Genossenschaftsrevisor. -/
  | genossenschaftsrevisor
  /-- Abs 2 Z 1: Bilanzbuchhalter mit mindestens dreieinhalb Jahren hauptberuflicher Ausübung nach der öffentlichen Bestellung. -/
  | bilanzbuchhalter
  /-- Abs 2 Z 2: schon über eine Berufsberechtigung nach dem WTBG 2017 verfügend. -/
  | berufsberechtigter
  deriving DecidableEq, Repr

/-- § 13 Abs 3 WTBG 2017: Eine Tätigkeit zählt höchstens im Verhältnis ihrer Wochenarbeitszeit zur bei Wirtschaftstreuhändern festgesetzten Vollzeit (Lesart ohne Rundung): Die erforderlichen
    `erforderlichMonate` sind erfüllt, wenn `erforderlichMonate * vollzeit ≤ monate * min wochenstunden vollzeit`. Eine festgesetzte Vollzeit von null Stunden gibt es nicht; dann ist nichts erfüllt (sonst wäre jede Zeit, auch keine, genug). -/
def zeitErfuellt (monate wochenstunden vollzeit erforderlichMonate : Nat) : Bool :=
  0 < vollzeit && erforderlichMonate * vollzeit ≤ monate * min wochenstunden vollzeit

/-- (ausgewiesen: entfaltet `zeitErfuellt`) Bei Vollzeit zählen die Monate ungekürzt. -/
theorem zeitErfuellt_vollzeit (m v e : Nat) (hv : 0 < v) : zeitErfuellt m v v e = decide (e * v ≤ m * v) := by
  simp [zeitErfuellt, hv]

/-- Befund: Mehr als Vollzeit zählt nicht mehr als Vollzeit. -/
theorem zeitErfuellt_nicht_ueber_vollzeit (m w v e : Nat) (h : zeitErfuellt m w v e = true) : zeitErfuellt m v v e = true := by
  unfold zeitErfuellt at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, Nat.le_trans h.2 (Nat.mul_le_mul_left m (by omega))⟩

/-- Ein Bewerber um die Zulassung zur Fachprüfung. -/
structure Zulassungswerber where
  /-- ECTS-Anrechnungspunkte des facheinschlägigen Studiums (Abs 1). -/
  ects : Nat
  /-- Monate als Berufsanwärter bei einem Berufsberechtigten (Abs 1 Z 1). -/
  monateBerufsanwaerter : Nat
  /-- Wochenstunden dieser Tätigkeit (für die verhältnismäßige Anrechnung, Abs 3). -/
  stundenBerufsanwaerter : Nat
  /-- Monate beim Revisionsverband und so weiter (Abs 1 Z 2). -/
  monateRevisionsverband : Nat
  /-- Wochenstunden dieser Tätigkeit (Abs 3). -/
  stundenRevisionsverband : Nat
  /-- Fachprüfung zum Genossenschaftsrevisor bestanden (Abs 1 Z 3). -/
  genossenschaftsrevisor : Bool
  /-- Monate hauptberuflicher Ausübung als Bilanzbuchhalter nach der öffentlichen Bestellung (Abs 2 Z 1). -/
  monateBilanzbuchhalter : Nat
  /-- Wochenstunden dieser Tätigkeit (Abs 3). -/
  stundenBilanzbuchhalter : Nat
  /-- Verfügt über eine Berufsberechtigung nach dem WTBG 2017 (Abs 2 Z 2). -/
  berufsberechtigt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Zulassungsprüfung nach § 13. -/
inductive Zulassung where
  /-- Zuzulassen, auf diesem Weg (der erste erfüllte nach der Reihenfolge des Gesetzes). -/
  | zugelassen (weg : Weg)
  /-- Nicht zuzulassen: kein Weg ist erfüllt. -/
  | nichtZugelassen
  deriving DecidableEq, Repr

/-- § 13 WTBG 2017: Zulassung. `vollzeit` ist die bei Wirtschaftstreuhändern festgesetzte Wochenarbeitszeit (Parameter). Die Wege werden in der Reihenfolge des Gesetzes geprüft. -/
def zulassung (w : Zulassungswerber) (vollzeit : Nat) : Zulassung :=
  let studium := 180 ≤ w.ects
  if studium && zeitErfuellt w.monateBerufsanwaerter w.stundenBerufsanwaerter vollzeit 18 then .zugelassen .berufsanwaerter
  else if studium && zeitErfuellt w.monateRevisionsverband w.stundenRevisionsverband vollzeit 18 then .zugelassen .revisionsverband
  else if studium && w.genossenschaftsrevisor then .zugelassen .genossenschaftsrevisor
  else if zeitErfuellt w.monateBilanzbuchhalter w.stundenBilanzbuchhalter vollzeit 42 then .zugelassen .bilanzbuchhalter
  else if w.berufsberechtigt then .zugelassen .berufsberechtigter
  else .nichtZugelassen

/-- Befund: Ohne Studium mit 180 ECTS führen die Wege des Abs 1 nicht zur Zulassung, auch nicht mit langer Praxis. -/
theorem ohne_studium_kein_weg_abs1 (w : Zulassungswerber) (v : Nat) (h : w.ects < 180) (h2 : w.berufsberechtigt = false)
    (h3 : zeitErfuellt w.monateBilanzbuchhalter w.stundenBilanzbuchhalter v 42 = false) : zulassung w v = .nichtZugelassen := by
  have : ¬ (180 ≤ w.ects) := by omega
  simp [zulassung, this, h2, h3]

/-- Gegenbeispiel zur Nullstunden-Falle: Bei einer festgesetzten Vollzeit von null Stunden ist keine Zeit genug, auch nicht mit Monaten. -/
example : zeitErfuellt 0 0 0 18 = false ∧ zeitErfuellt 36 20 0 18 = false ∧
    zulassung ⟨180, 0, 0, 0, 0, false, 0, 0, false⟩ 0 = .nichtZugelassen := by
  decide

example : zeitErfuellt 18 40 40 18 = true ∧ zeitErfuellt 17 40 40 18 = false ∧ zeitErfuellt 36 20 40 18 = true ∧ zeitErfuellt 35 20 40 18 = false ∧
    zeitErfuellt 18 60 40 18 = true := by
  decide

/-- Studium mit 180 ECTS und 18 Monate Vollzeit bei einem Berufsberechtigten: zugelassen über Abs 1 Z 1; mit 17 Monaten und ohne anderen Weg nicht. -/
example :
    zulassung ⟨180, 18, 40, 0, 0, false, 0, 0, false⟩ 40 = .zugelassen .berufsanwaerter ∧
    zulassung ⟨180, 17, 40, 0, 0, false, 0, 0, false⟩ 40 = .nichtZugelassen ∧
    zulassung ⟨179, 18, 40, 0, 0, false, 0, 0, false⟩ 40 = .nichtZugelassen ∧
    zulassung ⟨180, 0, 0, 0, 0, true, 0, 0, false⟩ 40 = .zugelassen .genossenschaftsrevisor ∧
    zulassung ⟨0, 0, 0, 0, 0, false, 42, 40, false⟩ 40 = .zugelassen .bilanzbuchhalter ∧
    zulassung ⟨0, 0, 0, 0, 0, false, 41, 40, false⟩ 40 = .nichtZugelassen ∧
    zulassung ⟨0, 0, 0, 0, 0, false, 0, 0, true⟩ 40 = .zugelassen .berufsberechtigter := by
  decide

/-- Fiktives Beispiel: Wirtschaftsprüfer-Bewerber, Vollzeit, 36 Monate Praxis, 24 hauptberuflich im EU-Gebiet, Studium mit 240 ECTS, alle Voraussetzungen erfüllt, keine Verurteilung. -/
example :
    bestellbar ⟨.wirtschaftspruefer, true, [], ⟨false, none, .nichtAufgehoben, false, false, false, false⟩,
      some ⟨7267300, false, false, false⟩, true, .selbstaendig, false, 240, true, ⟨36, 24, true⟩⟩ ⟨2027, 1, 1⟩ = true ∧
    fehlende ⟨.wirtschaftspruefer, true, [], ⟨false, none, .nichtAufgehoben, false, false, false, false⟩,
      some ⟨7267299, false, false, false⟩, false, .selbstaendig, false, 179, true, ⟨35, 24, true⟩⟩ ⟨2027, 1, 1⟩ =
      [Fehlt.haftpflichtversicherung, Fehlt.berufssitz, Fehlt.praxis, Fehlt.studium] := by
  decide

/-- Wirtschaftliche Verhältnisse: Ein am 1. Februar 2020 eröffnetes, durch Sanierungsplan mit 19 Prozent Quote aufgehobenes Verfahren steht am 1. Februar 2030 noch entgegen (letzter Tag der zehn Jahre), am 2. Februar 2030 nicht mehr;
    mit 20 Prozent Quote stand es nie entgegen. -/
example :
    geordnet ⟨false, some ⟨2020, 2, 1⟩, .sanierungsplan 19, false, false, false, false⟩ ⟨2030, 2, 1⟩ = false ∧
    geordnet ⟨false, some ⟨2020, 2, 1⟩, .sanierungsplan 19, false, false, false, false⟩ ⟨2030, 2, 2⟩ = true ∧
    geordnet ⟨false, some ⟨2020, 2, 1⟩, .sanierungsplan 20, false, false, false, false⟩ ⟨2021, 1, 1⟩ = true ∧
    geordnet ⟨true, none, .nichtAufgehoben, false, false, false, false⟩ ⟨2027, 1, 1⟩ = false := by
  decide

/-- Vertrauenswürdigkeit: Eine nicht getilgte Verurteilung wegen Bereicherungsvorsatzes schließt aus; eine ohne die Merkmale der lit a bis d nicht. -/
example :
    vertrauenswuerdig [⟨false, true, false, false, .auskunftNochNichtBeschraenkt⟩] = false ∧
    vertrauenswuerdig [⟨false, false, false, false, .auskunftNochNichtBeschraenkt⟩] = true := by
  decide

end AustrianLawLean.WTBG.Berufsberechtigung
