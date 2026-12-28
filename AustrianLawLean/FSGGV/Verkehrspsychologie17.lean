import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag

/-!
# Verkehrspsychologische Stellungnahme (FSG-GV §§ 17 bis 21)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 17 (`NOR40186034`), § 18 (`NOR40200971`), § 19 (`NOR40186036`), § 20 (`NOR40264475`), § 21 (`NOR40264476`).

§ 17 Abs 1 Satz 1 FSG-GV: „Die Stellungnahme einer verkehrspsychologischen Untersuchungsstelle gemäß § 8 Abs. 2 FSG ist im Hinblick auf ein verkehrspsychologisch auffälliges Verhalten insbesondere dann zu verlangen, wenn der Bewerber um eine Lenkberechtigung oder der Besitzer einer Lenkberechtigung Verkehrsunfälle verursacht oder Verkehrsverstöße begangen hat, die den Verdacht“ (Z 1) „auf verminderte kraftfahrspezifische Leistungsfähigkeit oder“ (Z 2) „auf mangelnde Bereitschaft zur Verkehrsanpassung erwecken.“

§ 17 Abs 1 Z 2 Satz 2 FSG-GV: „Mangelnde Bereitschaft zur Verkehrsanpassung ist jedenfalls dann anzunehmen, wenn einem Lenker innerhalb eines Zeitraumes von fünf Jahren die Lenkberechtigung dreimal entzogen wurde, oder wenn ein Lenker wegen einer Übertretung gemäß § 99 Abs. 1 lit. b oder c StVO 1960 bestraft wurde.“

§ 17 Abs 2 FSG-GV: „Die Vorlage einer verkehrspsychologischen Stellungnahme ist im Hinblick auf das Lebensalter jedenfalls zu verlangen, wenn auf Grund der ärztlichen Untersuchung geistige Reifungsmängel oder ein Leistungsabbau im Vergleich zur Altersnorm zu vermuten sind; hierbei ist auch die Gruppe der Lenkberechtigung zu berücksichtigen.“

§ 17 Abs 3 Z 4 FSG-GV: „Bewerbern um eine Lenkberechtigung, die viermal den praktischen Teil der Fahrprüfung nicht bestanden haben und bei denen auf Grund einer ergänzenden amtsärztlichen Untersuchung Zweifel an deren kraftfahrspezifischer Leistungsfähigkeit, insbesondere an der Intelligenz und am Erinnerungsvermögen bestehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: VwGH zur Norm „FSG-GV 1997 §17“ (51 Treffer, davon 50 gespeichert). Gelesen sind die Kurzfassungen der unten genannten.

* VwGH 13. 12. 2023, Ra 2021/11/0165 (ECLI:AT:VWGH:2023:RA2021110165.L04): »Eine völlige Alkoholabstinenz ist weder im FSG 1997 noch in der FSG-GV 1997 für die Bejahung der Bereitschaft zur Verkehrsanpassung gefordert.«

## Befunde

* **Befund:** § 17 Abs 1 nennt mit »insbesondere« nur Fälle, in denen verlangt werden muss; liegt keiner vor, ist nichts gesagt (`verlangtNachVorfall`).
* **Befund:** Drei Entziehungen in fünf Jahren oder eine Bestrafung nach § 99 Abs 1 lit b oder c StVO begründen jedenfalls mangelnde Bereitschaft (`bereitschaftMangelt`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 17 Abs 3 Z 1 nennt nur »Klasse D«; ob auch D1 erfasst ist, sagt der Text nicht (`klasseVerlangt` antwortet dann `offen`).
* § 20 Abs 1 Z 1 führt das Psychologengesetz 2013 als »BGBl. Nr. 182/2013« an; kundgemacht wurde es im Bundesgesetzblatt I.

## Annahmen

* Verdacht, Zweifel, Vermutung und die Zählung der Entziehungen innerhalb der fünf Jahre werden vorgegeben. Wie der Zeitraum von fünf Jahren zu rechnen ist, sagt die Verordnung nicht.
* § 17: Die Antwort gilt ab 1. September 2016 (Stand der gelesenen Fassung); davor `offen`.
* §§ 18 bis 21 haben kein Datum und antworten mit dem heutigen Text. Die gelesenen Fassungen gelten: § 18 Abs 4 seit 1. März 2018, § 18 Abs 5 und 5a, § 19 Abs 5 und § 20 Abs 1 seit 1. September 2016, § 20 Abs 2 seit 1. August 2024 (§ 25 Abs 6, 7 und 10).

## Nicht modelliert

* Die Durchführung der Untersuchung, die Handbücher, Genehmigungs- und Ermächtigungsverfahren sind nur als Zahlen und Listen erfasst.
* @nicht-modelliert p18/abs1/satz1: Stand der Wissenschaft, keine Rechtsfolge im Einzelfall.
* @nicht-modelliert p18/abs1/satz2: Anforderung an die Verfahren.
* @nicht-modelliert p18/abs4/satz3: Anmerkung zur Aufhebung des Abs 4a, kein Normtext.
* @nicht-modelliert p18/abs6: Genehmigung der Testverfahren, Verwaltungsverfahren.
* @nicht-modelliert p19/abs4/satz1: Pflicht, ein Handbuch zu hinterlegen, ohne Rechtsfolge im Einzelfall.
* @nicht-modelliert p19/abs4/z1-4: Inhalte des Handbuchs, ohne Rechtsfolge im Einzelfall.
* @nicht-modelliert p19/abs1: nur ermächtigte Stellen; Ermächtigung nach § 36 FSG.
* @nicht-modelliert p19/abs3: Nachweis bei Vereinigungen.
* @nicht-modelliert p19/abs5: Abgabe durch den verantwortlichen Psychologen.
* @nicht-modelliert p20/abs3/satz2: Meldung der Ausbildner.
* @nicht-modelliert p20/abs5: Meldung von Personaländerungen.
* @nicht-modelliert p21/abs1-2: Gutachten und Stellungnahmen im Genehmigungs- und Ermächtigungsverfahren.
* @nicht-modelliert p21/abs3: Aufsicht (Anzeige, Untersagung, Entzug) und Anmerkung zur Aufhebung der Abs 4 bis 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 21 FSG-GV (wann eine verkehrspsychologische Stellungnahme verlangt wird, Screening, zweite Untersuchung, Untersuchungsstellen) | `vorfall_bereitschaft`, `bereitschaft_grenzen`, `klasse_d_stellungnahme`, `stelle_mindestzahl`

set_option autoImplicit false

namespace AustrianLawLean.FSGGV.Verkehrspsychologie17

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- Stand der gelesenen Fassung des § 17 (§ 25 Abs 6 FSG-GV: Aufhebung des § 17 Abs 3 Z 2 mit 1. September 2016). -/
def stand2016 : Datum := ⟨2016, 9, 1⟩

/-- § 17 Abs 1 Satz 1, Z 1 und Z 2 Satz 1: Nach Unfällen oder Verstößen ist die Stellungnahme zu verlangen, wenn sie den Verdacht verminderter Leistungsfähigkeit oder mangelnder Bereitschaft erwecken. „insbesondere“: ohne diesen Fall ist nichts gesagt.
    * @key p17/abs1/satz1, p17/abs1/z1, p17/abs1/z2/satz1 -/
def verlangtNachVorfall (tag : Datum) (unfallOderVerstoss verdachtLeistung verdachtBereitschaft : Wertung) : Wertung :=
  FSG.Stichtag.seit stand2016 tag
    (match und unfallOderVerstoss (oder verdachtLeistung verdachtBereitschaft) with
     | .ja => .ja
     | _ => .offen)

/-- § 17 Abs 1 Z 2 Satz 2: Mangelnde Bereitschaft ist jedenfalls anzunehmen bei drei Entziehungen innerhalb von fünf Jahren oder bei Bestrafung nach § 99 Abs 1 lit b oder c StVO; sonst entscheidet diese Vermutung nichts.
    * @key p17/abs1/z2/satz2 -/
def bereitschaftMangelt (tag : Datum) (entziehungenInFuenfJahren : Nat) (bestraftNach99Abs1BOderC : Bool) : Wertung :=
  FSG.Stichtag.seit stand2016 tag
    (if 3 ≤ entziehungenInFuenfJahren ∨ bestraftNach99Abs1BOderC = true then .ja else .offen)

/-- § 17 Abs 2: Vermutet die ärztliche Untersuchung Reifungsmängel oder Leistungsabbau gegenüber der Altersnorm, ist die Stellungnahme jedenfalls zu verlangen.
    * @key p17/abs2 -/
def verlangtNachAlter (tag : Datum) (reifungsmaengelOderAbbauVermutet : Wertung) : Wertung :=
  FSG.Stichtag.seit stand2016 tag
    (match reifungsmaengelOderAbbauVermutet with | .ja => .ja | _ => .offen)

/-- § 17 Abs 3 Satz 1 und Z 1: Bewerber um die Klasse D müssen die Stellungnahme jedenfalls erbringen; für D1, D1E und DE sagt Z 1 nichts.
    * @key p17/abs3/satz1, p17/abs3/z1 -/
def klasseVerlangt (tag : Datum) (klasse : Klasse) : Wertung :=
  FSG.Stichtag.seit stand2016 tag (match klasse with | .D => .ja | _ => .offen)

/-- § 17 Abs 3 Z 4: Viermal die praktische Fahrprüfung nicht bestanden und Zweifel aus einer ergänzenden amtsärztlichen Untersuchung; beides ist nötig. Sonst sagt Z 4 nichts.
    * @key p17/abs3/z4 -/
def verlangtNachPruefung (tag : Datum) (praktischNichtBestanden : Nat) (zweifelAmtsarzt : Wertung) : Wertung :=
  FSG.Stichtag.seit stand2016 tag
    (match und (ofBool (4 ≤ praktischNichtBestanden)) zweifelAmtsarzt with | .ja => .ja | _ => .offen)

theorem vorfall_bereitschaft :
    let t : Datum := ⟨2026, 12, 27⟩
    verlangtNachVorfall t .ja .ja .nein = .ja ∧ verlangtNachVorfall t .ja .nein .ja = .ja ∧
    verlangtNachVorfall t .ja .nein .nein = .offen ∧ verlangtNachVorfall t .nein .ja .ja = .offen := by decide

theorem bereitschaft_grenzen :
    let t : Datum := ⟨2026, 12, 27⟩
    bereitschaftMangelt t 3 false = .ja ∧ bereitschaftMangelt t 2 false = .offen ∧
    bereitschaftMangelt t 0 true = .ja ∧ bereitschaftMangelt ⟨2016, 8, 31⟩ 3 true = .offen := by decide

theorem klasse_d_stellungnahme :
    let t : Datum := ⟨2026, 12, 27⟩
    klasseVerlangt t .D = .ja ∧ klasseVerlangt t .D1 = .offen ∧ klasseVerlangt t .B = .offen ∧
    verlangtNachPruefung t 4 .ja = .ja ∧ verlangtNachPruefung t 3 .ja = .offen ∧
    verlangtNachPruefung t 4 .nein = .offen ∧ verlangtNachAlter t .ja = .ja ∧ verlangtNachAlter t .nein = .offen := by decide

/-! ## § 18 Untersuchung -/

/-- § 18 Abs 2: Fähigkeiten, die insbesondere überprüft werden.
    * @key p18/abs2/satz1, p18/abs2/z1, p18/abs2/z2, p18/abs2/z3, p18/abs2/z4, p18/abs2/z5 -/
def faehigkeiten : List String :=
  ["Beobachtungsfähigkeit und Überblicksgewinnung", "Reaktionsverhalten", "Konzentrationsvermögen", "Sensomotorik",
   "Intelligenz und Erinnerungsvermögen"]

/-- § 18 Abs 3: Gegenstände der Verkehrsanpassung und die Mittel (Persönlichkeitstest und ausführliches Explorationsgespräch).
    * @key p18/abs3/satz1, p18/abs3/satz2 -/
def merkmaleAnpassung : List String :=
  ["soziales Verantwortungsbewusstsein", "Selbstkontrolle", "psychische Stabilität", "Risikobereitschaft",
   "Tendenz zu aggressiver Interaktion", "kritisch von der Norm abweichender Bezug zum Autofahren"]

/-- § 18 Abs 3 Satz 3: Das Explorationsgespräch darf nur ein qualifizierter Psychologe führen oder, unter seiner Verantwortung und in seinem Beisein, einer in Ausbildung.
    * @key p18/abs3/satz3 -/
def darfExplorationFuehren (qualifiziert inAusbildung unterVerantwortung imBeisein : Bool) : Bool :=
  qualifiziert || (inAusbildung && unterVerantwortung && imBeisein)

/-- § 18 Abs 4 Satz 1 und 2: Ergibt das Screening (Klasse D) einen Verdacht, ist die volle Untersuchung durchzuführen. Ohne Verdacht sagt Satz 2 nichts.
    * @key p18/abs4/satz1, p18/abs4/satz2 -/
def volleUntersuchungNachScreening (verdacht : Wertung) : Wertung :=
  match verdacht with | .ja => .ja | _ => .offen

/-- § 18 Abs 5 Satz 1: Die Stellungnahme wird erst nach vollständiger Bezahlung des Entgelts (Cent) übermittelt; die Meldung an die Behörde ist unverzüglich.
    * @key p18/abs5/satz1 -/
def darfUebermittelt (entgelt bezahlt : Nat) : Bool := entgelt ≤ bezahlt

/-- § 18 Abs 5 Satz 2: Innerhalb von zwölf Monaten nach der ersten Untersuchung „nur auf ausdrückliche Anordnung der Behörde“: ohne Anordnung nein, mit ihr ist damit allein noch nichts bejaht (`offen`).
    * @key p18/abs5/satz2 -/
def zweiteUntersuchungZulaessig (innerhalbZwoelfMonate anordnung : Bool) : Wertung :=
  if innerhalbZwoelfMonate && !anordnung then .nein else .offen

/-- § 18 Abs 5a Satz 1: Eine nicht schlüssige oder aus anderen Gründen mangelhafte Stellungnahme ist zur Verbesserung zurückzustellen. Ohne einen solchen Mangel sagt der Satz nichts.
    * @key p18/abs5a/satz1 -/
def zurueckzustellen (nichtSchluessig sonstMangelhaft : Wertung) : Wertung :=
  match oder nichtSchluessig sonstMangelhaft with
  | .ja => .ja
  | _ => .offen

/-- § 18 Abs 5a Satz 2: Die Verbesserung kostet nichts weiter.
    * @key p18/abs5a/satz2 -/
def verbesserungZusatzCent : Nat := 0

theorem untersuchung_grenzen :
    darfExplorationFuehren true false false false = true ∧ darfExplorationFuehren false true true true = true ∧
    darfExplorationFuehren false true true false = false ∧ volleUntersuchungNachScreening .ja = .ja ∧
    volleUntersuchungNachScreening .nein = .offen ∧ darfUebermittelt 48000 47999 = false ∧ darfUebermittelt 48000 48000 = true ∧
    zweiteUntersuchungZulaessig true false = .nein ∧ zweiteUntersuchungZulaessig true true = .offen ∧
    zweiteUntersuchungZulaessig false false = .offen ∧ zurueckzustellen .ja .nein = .ja ∧ zurueckzustellen .nein .ja = .ja ∧
    zurueckzustellen .nein .nein = .offen ∧ zurueckzustellen .offen .nein = .offen ∧ faehigkeiten.length = 5 ∧ merkmaleAnpassung.length = 6 := by decide

/-! ## §§ 19 bis 21 Untersuchungsstellen und Ausbildung -/

/-- § 19 Abs 2: Ermächtigung nur für eine Stelle mit mindestens sechs Verkehrspsychologen mit gültiger Lenkberechtigung B, die in mehr als einem Bundesland gleichzeitig untersuchen kann.
    * @key p19/abs2/satz1, p19/abs2/z1, p19/abs2/z2 -/
def stelleVoraussetzungen (psychologenMitB bundeslaender : Nat) : Bool := 6 ≤ psychologenMitB && 1 < bundeslaender

/-- Folge des Ausscheidens. -/
inductive Personalfolge where
  | keine
  | binnenZwoelfMonatenErgaenzen
  | ermaechtigungEntziehen
  deriving DecidableEq, Repr

/-- § 19 Abs 6: Unter sechs binnen zwölf Monaten ergänzen; unter drei jedenfalls entziehen.
    * @key p19/abs6/satz1, p19/abs6/satz2 -/
def nachAusscheiden (taetig : Nat) : Personalfolge :=
  if taetig < 3 then .ermaechtigungEntziehen else if taetig < 6 then .binnenZwoelfMonatenErgaenzen else .keine

/-- § 19 Abs 4 Z 5: Erfahrungsaustausch und Intervision im Ausmaß von mindestens acht Stunden.
    * @key p19/abs4/z5 -/
def intervisionMindestStunden : Nat := 8

/-- § 20 Abs 1 bis 3: Stunden der Ausbildung in einer Stelle, Theorie, Explorationsgespräche, Stellungnahmen, Jahre des Ausbildners.
    Die vier Jahre des Ausbildners prüft `ausbildnerBefugt`.
    * @key p20/abs1/satz1, p20/abs1/z1, p20/abs1/z2, p20/abs2/satz1, p20/abs2/satz2 -/
def ausbildungErfuellt (berufsbezeichnung : Bool) (stundenStelle stundenTheorie explorationen stellungnahmen : Nat) : Bool :=
  berufsbezeichnung && 1600 ≤ stundenStelle && 160 ≤ stundenTheorie && 100 ≤ explorationen && 150 ≤ stellungnahmen

/-- § 20 Abs 3: Ausbildner, wer seit mindestens vier Jahren selbständig Stellungnahmen abgibt.
    * @key p20/abs3/satz1 -/
def ausbildnerBefugt (jahreSelbstaendig : Nat) : Bool := 4 ≤ jahreSelbstaendig

/-- § 20 Abs 4: Jährlich mindestens acht Stunden Weiterbildung, ein Fall in der Intervision, eine Supervision.
    * @key p20/abs4/satz1, p20/abs4/z1, p20/abs4/z2, p20/abs4/z3 -/
def jahrespflichtErfuellt (weiterbildungsStunden faelle supervisionen : Nat) : Bool :=
  8 ≤ weiterbildungsStunden && 1 ≤ faelle && 1 ≤ supervisionen

/-- § 21 Abs 7: Kostenersatz für die Überprüfung der Standorte in Cent (60 Euro).
    * @key p21/abs7 -/
def standortpruefungCent : Nat := 6000

theorem stelle_mindestzahl :
    stelleVoraussetzungen 6 2 = true ∧ stelleVoraussetzungen 5 2 = false ∧ stelleVoraussetzungen 6 1 = false ∧
    nachAusscheiden 6 = .keine ∧ nachAusscheiden 5 = .binnenZwoelfMonatenErgaenzen ∧ nachAusscheiden 3 = .binnenZwoelfMonatenErgaenzen ∧
    nachAusscheiden 2 = .ermaechtigungEntziehen ∧ ausbildungErfuellt true 1600 160 100 150 = true ∧
    ausbildungErfuellt true 1599 160 100 150 = false ∧ ausbildnerBefugt 4 = true ∧ ausbildnerBefugt 3 = false ∧
    jahrespflichtErfuellt 8 1 1 = true ∧ jahrespflichtErfuellt 7 1 1 = false := by decide

/-- Der Stichtag selbst zählt schon, der Tag davor nicht. -/
theorem vp_stichtag :
    verlangtNachAlter ⟨2016, 9, 1⟩ .ja = .ja ∧ verlangtNachAlter ⟨2016, 8, 31⟩ .ja = .offen := by decide

/-- Jede Schwelle der Ausbildung und der Jahrespflicht an der Grenze. -/
theorem ausbildung_schwellen :
    ausbildungErfuellt false 1600 160 100 150 = false ∧ ausbildungErfuellt true 1600 159 100 150 = false ∧
    ausbildungErfuellt true 1600 160 99 150 = false ∧ ausbildungErfuellt true 1600 160 100 149 = false ∧
    jahrespflichtErfuellt 8 0 1 = false ∧ jahrespflichtErfuellt 8 1 0 = false := by decide

/-- Die Zahlen des Textes: acht Stunden Intervision, 60 Euro Standortprüfung, keine weiteren Beträge für die Verbesserung. -/
theorem vp_zahlen : intervisionMindestStunden = 8 ∧ standortpruefungCent = 6000 ∧ verbesserungZusatzCent = 0 := by decide

end AustrianLawLean.FSGGV.Verkehrspsychologie17
