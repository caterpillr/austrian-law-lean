import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.OoeKAG.Bewilligung

/-!
# Salzburger Krankenanstaltengesetz 2000: Errichtungs- und Betriebsbewilligung, Haftpflichtversicherung, Zurücknahme (§§ 6, 7, 10, 12, 13, 20a SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000045): § 6 (`LSB40000942`, seit 26. Februar 2000), § 7 (`LSB40028692`, seit 1. Jänner 2024), § 10 (`LSB40016842`, seit 1. März 2015), § 11 (`LSB40012557`, seit 1. Juni 2011), § 12 (`LSB40028695`, seit
15. November 2024), § 13 (`LSB40016844`, seit 1. März 2015), § 20a (`LSB40014391`, seit 1. Jänner 2013). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 7 Abs 4 Satz 1:** „Die Prüfung des Bedarfs hat zu entfallen, wenn nach dem beabsichtigten Leistungsangebot in der Krankenanstalt ausschließlich sozialversicherungsrechtlich nicht erstattungsfähige Leistungen erbracht werden sollen.“
* **§ 10 Abs 2:** „Im Bewilligungsbescheid ist eine Frist zu setzen, binnen der mit der Ausführung der bewilligten Maßnahme zu beginnen ist. Die Frist darf nicht mehr als zwei Jahre betragen. Die Errichtungsbewilligung erlischt mit Ablauf der gesetzten Frist, wenn bis dahin nicht mit der Ausführung begonnen worden ist.“
* **§ 12 Abs 2:** „Die Bewilligung zum Betrieb einer Krankenanstalt eines Sozialversicherungsträgers ist zu erteilen, wenn die Voraussetzungen des Abs 1 lit b, c, e, f und g gegeben sind.“
* **§ 20a Abs 2 Z 1:** „die Mindestversicherungssumme muss 2.000.000 Euro für jeden Versicherungsfall betragen;“
* **§ 13 Abs 3:** „Die Landesregierung kann in den Fällen der Abs 1 und 2 eine angemessene Frist zur Behebung des Mangels einräumen.“

## Geltungsbeginn

§ 7 ab 1. Jänner 2024, § 10 ab 1. März 2015, § 12 ab 15. November 2024, § 20a ab 1. Juni 2011 (§ 97 Abs 11 und 12: für Verfahren ab 1. März
2011; Träger mit Betriebsbewilligung am 19. August 2010 bis 19. August 2011), § 13 ab 1. März 2015. Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

* VwGH 11. 10. 2016, Ro 2014/11/0056, ECLI:AT:VWGH:2016:RO2014110056.J01: Voraussetzung der Errichtungsbewilligung ist »das Bestehen eines
  Bedarfs nach einer bettenführenden Krankenanstalt mit dem angegebenen Anstaltszweck und dem in Aussicht genommenen Leistungsangebot«.
* VwGH 29. 6. 2023, Ra 2020/11/0113, ECLI:AT:VWGH:2023:RA2020110113.L02: nennt für juristische Personen § 6 Abs 2 SKAG und verlangt, solche
  Versagungsgründe mit Rücksicht auf die Erwerbsfreiheit anzuwenden. Die Merkmale sind hier Wertungen.
* Zu § 20a ergab die Suche nach der Norm bei VwGH, VfGH und LVwG am 28. Dezember 2026 keine Treffer. Von den 22 Treffern des VwGH zu § 7
  wurden die sechs neuesten Entscheidungen angesehen.

## Annahmen und Lesarten

* Persönliche Bedenken (§ 6), Bedarf und Eignung sind Wertungen. Bei in den Verordnungen nach dem G-ZG geregelten Leistungen steht
  `bedarf` für die Übereinstimmung mit ihnen (§ 7 Abs 3). Anders als in Oberösterreich ordnet § 7 keine Unterbrechung an.
* Fristbeginn nach § 10 Abs 2: Ob die Frist an einem freien Tag weiterläuft, sagt der Text nicht (`offen`).
* § 20a Abs 2 Z 2: Das Fünffache wird auf die gesetzliche Mindestsumme bezogen.
* Die Fristenunterbrechungen des Jahres 2020 (COVID-19) sind nicht berücksichtigt.

## Nicht modelliert

* Bedarfsprüfung im Einzelnen (§ 7 Abs 2, 3, 5 bis 7), selbstständige Ambulatorien (§§ 12a bis 12h), Vorabfeststellung (§ 10a).
* Veränderung, Verpachtung, Sperre (§§ 14 bis 18), Verfahren und Parteien (§§ 8, 9).
* Abänderung bei überholten Auflagen (§ 13 Abs 3a) und Anpassung an den Krankenanstaltenplan (§ 4 Abs 4).
* § 20a Abs 3 und 4.
* Militärische Krankenanstalten (§ 78a): Sie brauchen zur Errichtung keine Bewilligung; die Funktionen setzen eine nicht militärische Anstalt voraus.
* Die Anzeige der Errichtung durch einen Krankenversicherungsträger (§ 11 Abs 2).
-/

-- Modultabelle: §§ 6, 7, 10, 11, 12, 13, 20a SKAG (Errichtung, Betrieb, Haftpflicht, Zurücknahme) | `errichtung_lesart`

namespace AustrianLawLean.SKAG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb Vergabe Errichtung Traeger Folge)
open AustrianLawLean.OoeKAG.Bewilligung (vertragGenuegtGeltend durchgriffGeltend)

/-- Wer die Errichtungsbewilligung beantragt (§ 6). -/
inductive Bewerber where
  | physischePerson
  | juristischePerson
  | gebietskoerperschaft
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der Errichtungsbewilligung: § 6 (Person), § 7 Abs 1 lit a bis d, Abs 4. `gebaeude` ist lit c (Vorschriften und
    Eignung nach Lage und Beschaffenheit). -/
structure Antrag where
  bewerber : Bewerber
  /-- § 6 Abs 1, nur bei physischen Personen. -/
  personOhneBedenken : Wertung
  /-- § 6 Abs 2, nur bei juristischen Personen ohne Gebietskörperschaften. -/
  zurErrichtungBerufen : Wertung
  /-- § 6 Abs 2, nur bei juristischen Personen ohne Gebietskörperschaften. -/
  gesetzmaessigerBetriebZuErwarten : Wertung
  bedarf : Wertung
  nurNichtErstattungsfaehig : Bool
  anlageGesichert : Bool
  gebaeudeGeeignet : Wertung
  vergabe : Vergabe

/-- § 6: Bei physischen Personen keine Bedenken (Abs 1); juristische Personen ausgenommen Gebietskörperschaften müssen zur
    Errichtung berufen sein, und ein gesetzmäßiger Betrieb muss zu erwarten sein (Abs 2). -/
def persoenlich (a : Antrag) : Wertung :=
  match a.bewerber with
  | .physischePerson => a.personOhneBedenken
  | .juristischePerson => und a.zurErrichtungBerufen a.gesetzmaessigerBetriebZuErwarten
  | .gebietskoerperschaft => .ja

/-- § 7 Abs 4: Bei ausschließlich sozialversicherungsrechtlich nicht erstattungsfähigen Leistungen entfällt die Bedarfsprüfung. Eine
    Ausnahme für die Verlegung wie in Oberösterreich enthält § 7 nicht. -/
def voraussetzungen (a : Antrag) : Wertung :=
  und (persoenlich a) <| und (if a.nurNichtErstattungsfaehig then .ja else a.bedarf) <|
  und (ofBool a.anlageGesichert) a.gebaeudeGeeignet

/-- Lesart ‚gebundene Entscheidung‘: § 7 Abs 1 lit d: Läuft ein Vergabeverfahren der Sozialversicherung oder wird es binnen drei Monaten eingeleitet, braucht es die
    Vertragszusage. Anders als in Oberösterreich ordnet der Text keine Unterbrechung an; solange das Ergebnis aussteht, ist offen, was
    geschieht. Fehlt eine andere Voraussetzung, ist zu versagen. -/
def errichtungGebunden (a : Antrag) : Errichtung :=
  match voraussetzungen a, a.vergabe with
  | .nein, _ => .versagen
  | _, .keineZusage => .versagen
  | .ja, .keines | .ja, .zusage => .erteilen
  | _, _ => .offen

/-- Der Wortlaut sagt nur „darf nur erteilt werden, wenn“ (notwendige Bedingungen). Liegen alle Voraussetzungen vor, folgt daraus allein noch nicht, dass zu
    erteilen ist. -/
def nachWortlaut : Errichtung → Errichtung
  | .erteilen => .offen
  | e => e

/-- Die Antwort nach dem Wortlaut: Eine fehlende Voraussetzung führt zum Versagen, sind alle erfüllt, bleibt es `offen`. Die Lesart, dass
    dann zu erteilen ist, steht getrennt in `errichtungGebunden`. -/
def errichtungGeltend (a : Antrag) : Errichtung := nachWortlaut (errichtungGebunden a)

def musterAntrag : Antrag :=
  { bewerber := .physischePerson, personOhneBedenken := .ja, zurErrichtungBerufen := .ja, gesetzmaessigerBetriebZuErwarten := .ja,
    bedarf := .ja, nurNichtErstattungsfaehig := false, anlageGesichert := true, gebaeudeGeeignet := .ja,
    vergabe := .keines }

theorem errichtung_faelle :
    errichtungGebunden musterAntrag = .erteilen
    ∧ errichtungGebunden { musterAntrag with personOhneBedenken := .nein } = .versagen
    ∧ errichtungGebunden { musterAntrag with bedarf := .nein } = .versagen
    ∧ errichtungGebunden { musterAntrag with bedarf := .nein, nurNichtErstattungsfaehig := true } = .erteilen
    ∧ errichtungGebunden { musterAntrag with anlageGesichert := false } = .versagen
    ∧ errichtungGebunden { musterAntrag with gebaeudeGeeignet := .offen } = .offen
    ∧ errichtungGebunden { musterAntrag with vergabe := .ohneErgebnis } = .offen
    ∧ errichtungGebunden { musterAntrag with vergabe := .keineZusage } = .versagen
    ∧ errichtungGebunden { musterAntrag with vergabe := .zusage } = .erteilen
    ∧ errichtungGebunden { musterAntrag with bewerber := .juristischePerson, personOhneBedenken := .nein } = .erteilen
    ∧ errichtungGebunden { musterAntrag with bewerber := .juristischePerson, zurErrichtungBerufen := .nein } = .versagen
    ∧ errichtungGebunden { musterAntrag with bewerber := .juristischePerson, gesetzmaessigerBetriebZuErwarten := .offen } = .offen
    ∧ errichtungGebunden { musterAntrag with bewerber := .gebietskoerperschaft, personOhneBedenken := .nein, zurErrichtungBerufen := .nein } = .erteilen := by decide

/-- § 10 Abs 2: Die im Bescheid gesetzte Frist für den Beginn der Ausführung darf nicht mehr als zwei Jahre betragen. -/
def beginnfristZulaessigGeltend (monate : Nat) : Bool := decide (monate ≤ 24)

theorem beginnfrist_grenze : beginnfristZulaessigGeltend 24 = true ∧ beginnfristZulaessigGeltend 25 = false := by decide

/-- § 10 Abs 2 Satz 3: Die Errichtungsbewilligung erlischt mit Ablauf der Frist, wenn bis dahin nicht mit der Ausführung begonnen worden
    ist. `ja`: erloschen. `beginn = none`: bis `heute` nicht begonnen. Ob die Frist an einem freien Tag weiterläuft, sagt der Text nicht
    (dazwischen `offen`). -/
def erloschenWegenNichtbeginnsGeltend (fristEnde heute : Datum) (beginn : Option Datum) : Wertung :=
  nicht (rechtzeitigMitOderOhneVerschiebung fristEnde (beginn.getD heute))

/-- Frist bis Montag, 9. März 2026: Beginn an diesem Tag wahrt sie, am 10. März ist die Bewilligung erloschen. -/
theorem erloeschen_grenze :
    erloschenWegenNichtbeginnsGeltend ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ (some ⟨2026, 3, 9⟩) = .nein
    ∧ erloschenWegenNichtbeginnsGeltend ⟨2026, 3, 9⟩ ⟨2027, 1, 1⟩ (some ⟨2026, 3, 10⟩) = .ja
    ∧ erloschenWegenNichtbeginnsGeltend ⟨2026, 3, 9⟩ ⟨2026, 3, 10⟩ none = .ja
    ∧ erloschenWegenNichtbeginnsGeltend ⟨2026, 3, 8⟩ ⟨2026, 3, 9⟩ none = .offen := by decide +kernel

/-- § 12 Abs 1 lit a bis h. -/
structure Betriebsantrag where
  errichtungsbewilligung : Bool
  ausstattungSicher : Wertung
  strukturqualitaetErfuellt : Wertung
  bedingungenErfuellt : Wertung
  anstaltsordnungGenehmigbar : Wertung
  leitungenBestellt : Wertung
  personalGlaubhaft : Wertung
  versicherungErforderlich : Bool
  versicherungNachgewiesen : Bool

/-- § 12 Abs 1 und 2, Lesart ‚gebundene Entscheidung‘ (`ja`: alle Voraussetzungen liegen vor): Ein Sozialversicherungsträger braucht nur lit b, c, e, f und g. -/
def betriebGebunden (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Wertung :=
  let kern := und a.ausstattungSicher <| und a.strukturqualitaetErfuellt <| und a.anstaltsordnungGenehmigbar <|
    und a.leitungenBestellt a.personalGlaubhaft
  if sozialversicherungstraeger then kern
  else und (ofBool a.errichtungsbewilligung) <| und a.bedingungenErfuellt <|
    und kern (ofBool (!a.versicherungErforderlich || a.versicherungNachgewiesen))

/-- Die Antwort nach dem Wortlaut: Für Sozialversicherungsträger ordnet § 12 Abs 2 an, dass zu erteilen ist. Sonst sagt Abs 1 nur „darf
    nur erteilt werden, wenn“: Fehlt eine Voraussetzung, `nein`; sind alle erfüllt, `offen`. -/
def betriebGeltend (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Wertung :=
  if sozialversicherungstraeger then betriebGebunden true a
  else match betriebGebunden false a with
    | .ja => .offen
    | w => w

def musterBetrieb : Betriebsantrag :=
  { errichtungsbewilligung := true, ausstattungSicher := .ja, strukturqualitaetErfuellt := .ja, bedingungenErfuellt := .ja,
    anstaltsordnungGenehmigbar := .ja, leitungenBestellt := .ja, personalGlaubhaft := .ja, versicherungErforderlich := true,
    versicherungNachgewiesen := true }

theorem betrieb_faelle :
    betriebGebunden false musterBetrieb = .ja
    ∧ betriebGebunden false { musterBetrieb with errichtungsbewilligung := false } = .nein
    ∧ betriebGebunden false { musterBetrieb with bedingungenErfuellt := .nein } = .nein
    ∧ betriebGebunden true { musterBetrieb with bedingungenErfuellt := .nein, errichtungsbewilligung := false } = .ja
    ∧ betriebGebunden false { musterBetrieb with versicherungNachgewiesen := false } = .nein
    ∧ betriebGebunden true { musterBetrieb with versicherungNachgewiesen := false } = .ja
    ∧ betriebGebunden true { musterBetrieb with ausstattungSicher := .nein } = .nein
    ∧ betriebGebunden true { musterBetrieb with strukturqualitaetErfuellt := .nein } = .nein
    ∧ betriebGebunden true { musterBetrieb with anstaltsordnungGenehmigbar := .nein } = .nein
    ∧ betriebGebunden true { musterBetrieb with leitungenBestellt := .offen } = .offen
    ∧ betriebGebunden true { musterBetrieb with personalGlaubhaft := .nein } = .nein := by decide

theorem betrieb_lesart :
    betriebGebunden false musterBetrieb = .ja ∧ betriebGeltend false musterBetrieb = .offen
    ∧ betriebGeltend true musterBetrieb = .ja
    ∧ betriebGeltend false { musterBetrieb with versicherungNachgewiesen := false } = .nein := by decide

/-- Inkrafttreten des § 20a (1. Juni 2011, § 97 Abs 11 SKAG). -/
def versicherungAb : Datum := ⟨2011, 6, 1⟩

/-- § 20a Abs 1 und Übergangsbestimmung § 97 Abs 11 und 12: Versicherungspflichtig sind Träger, die weder Gebietskörperschaft noch
    Körperschaft öffentlichen Rechts noch deren Eigengesellschaft sind. Wer am 19. August 2010 schon eine rechtskräftige Betriebsbewilligung
    hatte, hatte bis 19. August 2011 Zeit. `none`: Tag vor dem 1. Juni 2011. -/
def versicherungPflichtig (tag : Datum) (t : Traeger) (bewilligtAm19August2010 : Bool) : Option Bool :=
  if Datum.lt tag versicherungAb then none
  else if bewilligtAm19August2010 && Datum.le tag ⟨2011, 8, 19⟩ then some false
  else some (t == .sonstiger)

theorem versicherung_uebergang :
    versicherungPflichtig ⟨2011, 5, 31⟩ .sonstiger false = none
    ∧ versicherungPflichtig ⟨2011, 6, 1⟩ .sonstiger false = some true
    ∧ versicherungPflichtig ⟨2011, 8, 19⟩ .sonstiger true = some false
    ∧ versicherungPflichtig ⟨2011, 8, 20⟩ .sonstiger true = some true
    ∧ versicherungPflichtig ⟨2026, 1, 1⟩ .eigengesellschaft false = some false
    ∧ versicherungPflichtig ⟨2026, 1, 1⟩ .gebietskoerperschaft false = some false := by decide +kernel

/-- § 13 Abs 2 und 4: Die Betriebsbewilligung ist zurückzunehmen oder abzuändern (lit a bis e), sie kann zurückgenommen werden bei
    nicht behobenen schweren Mängeln oder wiederholter Bestrafung wegen der Werbebeschränkung. -/
def betriebsbewilligungGeltend (voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher
    gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss : Bool) : Folge :=
  if voraussetzungWeg || strukturkriterienNeuNichtErfuellt || mangelNachtraeglich || bedingungenNichtErfuelltUndBetriebUnsicher
      || gesetzwidrigUnterbrochen then .zuruecknehmen
  else if schwererMangelNichtBehoben || wiederholtWerbeverstoss then .darfZuruecknehmen
  else .keine

theorem zuruecknahme_faelle :
    betriebsbewilligungGeltend true false false false false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false true false false false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false true false false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false false true false false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false true false false = .zuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false false true false = .darfZuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false false false true = .darfZuruecknehmen
    ∧ betriebsbewilligungGeltend false false false false false false false = .keine := by decide

/-- § 13 Abs 1: Die Errichtungsbewilligung ist abzuändern oder zurückzunehmen, wenn eine vorgeschriebene Voraussetzung weggefallen ist oder ein
    ursprünglich bestandener, noch fortdauernder Mangel nachträglich hervorkommt. `zuruecknehmen` steht für „abzuändern oder
    zurückzunehmen“. -/
def errichtungsbewilligungEingriffGeltend (voraussetzungWeg mangelNachtraeglich : Bool) : Folge :=
  if voraussetzungWeg || mangelNachtraeglich then .zuruecknehmen else .keine

theorem eingriff_faelle :
    errichtungsbewilligungEingriffGeltend true false = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false true = .zuruecknehmen
    ∧ errichtungsbewilligungEingriffGeltend false false = .keine := by decide

/-- § 11 Abs 1 SKAG: Die Errichtung einer bettenführenden Krankenanstalt durch einen Krankenversicherungsträger bedarf keiner Bewilligung. -/
def bewilligungNoetigGeltend (krankenversicherungstraeger : Bool) : Bool := !krankenversicherungstraeger

theorem versicherungstraeger_ohne_bewilligung : bewilligungNoetigGeltend true = false ∧ bewilligungNoetigGeltend false = true := by decide

theorem errichtung_lesart :
    errichtungGebunden musterAntrag = .erteilen ∧ errichtungGeltend musterAntrag = .offen
    ∧ errichtungGeltend { musterAntrag with anlageGesichert := false } = .versagen := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `errichtungGeltend` ab dem 1. 1. 2024. -/
def errichtung (stichtag : Datum) (a : Antrag) : Option Errichtung :=
  fassungAb ⟨2024, 1, 1⟩ stichtag (errichtungGeltend a)

/-- `beginnfristZulaessigGeltend` ab dem 1. 3. 2015. -/
def beginnfristZulaessig (stichtag : Datum) (monate : Nat) : Option Bool :=
  fassungAb ⟨2015, 3, 1⟩ stichtag (beginnfristZulaessigGeltend monate)

/-- `betriebGeltend` ab dem 15. 11. 2024. -/
def betrieb (stichtag : Datum) (sozialversicherungstraeger : Bool) (a : Betriebsantrag) : Option Wertung :=
  fassungAb ⟨2024, 11, 15⟩ stichtag (betriebGeltend sozialversicherungstraeger a)

/-- `betriebsbewilligungGeltend` ab dem 1. 3. 2015. -/
def betriebsbewilligung (stichtag : Datum) (voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss : Bool) : Option Folge :=
  fassungAb ⟨2015, 3, 1⟩ stichtag (betriebsbewilligungGeltend voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss)

/-- `errichtungsbewilligungEingriffGeltend` ab dem 1. 3. 2015. -/
def errichtungsbewilligungEingriff (stichtag : Datum) (voraussetzungWeg mangelNachtraeglich : Bool) : Option Folge :=
  fassungAb ⟨2015, 3, 1⟩ stichtag (errichtungsbewilligungEingriffGeltend voraussetzungWeg mangelNachtraeglich)

/-- § 20a Abs 2: derselbe Mindestinhalt wie § 27a Abs 2 Oö. KAG, ab dem 1. 6. 2011. -/
def vertragGenuegt (stichtag : Datum) (versichererBerechtigt : Bool) (jeFallCent : Nat) (jeJahrCent : Option Nat) (nachhaftungBeschraenkt : Bool) : Option Bool :=
  fassungAb versicherungAb stichtag (vertragGenuegtGeltend versichererBerechtigt jeFallCent jeJahrCent nachhaftungBeschraenkt)

/-- § 20a Abs 1 Satz 2: Durchgriff bei der Eigengesellschaft ohne entsprechende Versicherung, ab dem 1. 6. 2011. -/
def durchgriff (stichtag : Datum) (t : Traeger) (versichert : Bool) : Option Bool :=
  fassungAb versicherungAb stichtag (durchgriffGeltend t versichert)

theorem vertrag_stichtag :
    vertragGenuegt ⟨2026, 1, 1⟩ true 200000000 (some 1000000000) false = some true
    ∧ vertragGenuegt ⟨2026, 1, 1⟩ true 199999999 none false = some false
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft false = some true
    ∧ durchgriff ⟨2026, 1, 1⟩ .eigengesellschaft true = some false := by decide +kernel

/-- `erloschenWegenNichtbeginnsGeltend` für einen Tag `heute` ab dem 1. 3. 2015; davor `none`. -/
def erloschenWegenNichtbeginns (fristEnde heute : Datum) (beginn : Option Datum) : Option Wertung :=
  fassungAb ⟨2015, 3, 1⟩ heute (erloschenWegenNichtbeginnsGeltend fristEnde heute beginn)

/-- Vor dem Beginn der Fassung keine Antwort der Fristfunktion. -/
theorem frist_stichtag (heute : Datum) (h : Datum.lt heute ⟨2015, 3, 1⟩ = true) (e : Datum) (b : Option Datum) :
    erloschenWegenNichtbeginns e heute b = none := by
  simp [erloschenWegenNichtbeginns, fassungAb, h]

/-- `bewilligungNoetigGeltend` ab dem 1. 6. 2011. -/
def bewilligungNoetig (stichtag : Datum) (krankenversicherungstraeger : Bool) : Option Bool :=
  fassungAb ⟨2011, 6, 1⟩ stichtag (bewilligungNoetigGeltend krankenversicherungstraeger)

theorem bewilligung_stichtag : bewilligungNoetig ⟨2011, 5, 31⟩ true = none ∧ bewilligungNoetig ⟨2011, 6, 1⟩ true = some false := by decide +kernel

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (a : Antrag), errichtung ⟨2023, 12, 31⟩ a = none
      ∧ errichtung ⟨2024, 1, 1⟩ a = some (errichtungGeltend a)) ∧
    (∀ (monate : Nat), beginnfristZulaessig ⟨2015, 2, 28⟩ monate = none
      ∧ beginnfristZulaessig ⟨2015, 3, 1⟩ monate = some (beginnfristZulaessigGeltend monate)) ∧
    (∀ (sozialversicherungstraeger : Bool) (a : Betriebsantrag), betrieb ⟨2024, 11, 14⟩ sozialversicherungstraeger a = none
      ∧ betrieb ⟨2024, 11, 15⟩ sozialversicherungstraeger a = some (betriebGeltend sozialversicherungstraeger a)) ∧
    (∀ (voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss : Bool), betriebsbewilligung ⟨2015, 2, 28⟩ voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss = none
      ∧ betriebsbewilligung ⟨2015, 3, 1⟩ voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss = some (betriebsbewilligungGeltend voraussetzungWeg strukturkriterienNeuNichtErfuellt mangelNachtraeglich bedingungenNichtErfuelltUndBetriebUnsicher gesetzwidrigUnterbrochen schwererMangelNichtBehoben wiederholtWerbeverstoss)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.SKAG.Bewilligung
