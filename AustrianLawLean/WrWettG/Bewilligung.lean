import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wettengesetz: Bewilligung, Zuverlässigkeit, Bankgarantie und Entziehung

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000511, Wiener Wettengesetz). Dokumentnummern
je Bestimmung in Klammern; die Paragraphen gelten nach dem RIS in Fassungen ab 2016 bis 2020.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 3** (`LWI40012696`): „Die Tätigkeit als Wettunternehmerin oder Wettunternehmer darf nur nach Erteilung einer Bewilligung
  durch die Behörde ausgeübt werden, wenn für die betreffende Betriebsstätte gleichzeitig die Eignung festgestellt wird.“
* **§ 2 Z 1 bis 3** (`LWI40013598`, gekürzt): „1. Buchmacherin oder Buchmacher ist, wer Wetten aus Anlass sportlicher
  Veranstaltungen gewerbsmäßig abschließt. 2. Totalisateurin oder Totalisateur ist, wer Wetten zwischen Wettkundinnen und
  Wettkunden aus Anlass sportlicher Veranstaltungen gewerbsmäßig vermittelt. 3. Vermittlerin oder Vermittler ist, wer
  Wettkundinnen oder Wettkunden persönlich oder durch ihr oder sein Personal oder im Wege von Wettterminals (Z 8) gegen
  Entrichtung eines Wetteinsatzes zum Abschluss eines den Bestimmungen dieses Gesetzes unterliegenden Vertrages mit einer Person
  im Sinne der Z 1 oder Z 2 oder einer anderen Person gewerbsmäßig zusammenbringt.“
* **§ 6 Abs 3 und 4** (`LWI40014284`): „(3) Die Bewilligung für die Tätigkeit als Wettunternehmerin oder Wettunternehmer ist für
  die beantragte Dauer, längstens jedoch für die Dauer von zehn Jahren zu erteilen, keinesfalls jedoch länger als die
  Gültigkeitsdauer des Bonitätsnachweises. (4) Bei erstmaliger Erteilung der Bewilligung an die Wettunternehmerin oder den
  Wettunternehmer darf die Dauer dieser Bewilligung 3 Jahre nicht überschreiten.“
* **§ 8 Abs 2 lit d und e** (`LWI40013600`, gekürzt): „Die Bewilligung ist von der Behörde zu entziehen, wenn […] d) zwei
  rechtskräftige Bestrafungen wegen Übertretungen nach § 24 Abs. 1 Z 1, 16 und 17 oder des Wiener Jugendschutzgesetzes gegen die
  Wettunternehmerin oder den Wettunternehmer, gegen die Geschäftsführerin oder den Geschäftsführer gemäß § 4 Abs. 2 lit. b oder
  gegen eine sonstige zur Vertretung nach außen berufene Person, gegen die verantwortliche Person gemäß § 5 Abs. 1 lit. a, gegen
  eine verantwortliche Beauftragte oder einen verantwortlichen Beauftragten, oder gegen eine natürliche Person, die über
  maßgeblichen Einfluss auf den Betrieb verfügt, vorliegen oder e) die Anzeige der Neubestellung oder des Austauschs einer
  verantwortlichen Person gemäß § 5 Abs. 1 lit. a oder einer Geschäftsführerin oder eines Geschäftsführers gemäß § 4 Abs. 2 lit.
  b unter Anschluss der Nachweise gemäß § 4 Abs. 1 lit. a bis c sowie gegebenenfalls gemäß § 10 Abs. 1 Z 3 und 4 nach Ablauf von
  zwei Monaten nach Ausscheiden der verantwortlichen Person bzw. der Geschäftsführerin oder des Geschäftsführers nicht erfolgt“
* **§ 11 Abs 1** (`LWI40012703`): „Die Zuverlässigkeit […] ist jedenfalls dann nicht gegeben, wenn Tatsachen vorliegen, die es
  zweifelhaft machen, ob die Bewilligungswerberin oder der Bewilligungswerber die Gewähr voller Vertrauenswürdigkeit bietet.“
* **§ 11 Abs 2** (gekürzt): „Die Zuverlässigkeit einer Bewilligungswerberin oder eines Bewilligungswerbers ist insbesondere dann
  nicht gegeben, wenn a) sie oder er von einem Gericht wegen einer mit Vorsatz begangenen gerichtlich strafbaren Handlung zu einer
  drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen oder wegen Verstoßes gegen § 168
  des Strafgesetzbuches rechtskräftig verurteilt worden ist, wenn die Verurteilung weder getilgt ist, noch der Beschränkung der
  Auskunft aus dem Strafregister (§ 6 des Tilgungsgesetzes) unterliegt. […] b) sie oder er wegen der Finanzvergehen des
  Schmuggels, der Hinterziehung von Eingangs- oder Ausgangsabgaben, […] von einer Finanzstrafbehörde rechtskräftig bestraft worden
  ist und über sie oder ihn wegen eines solchen Finanzvergehens eine Geldstrafe von mehr als 800 € oder neben einer Geldstrafe eine
  Freiheitsstrafe rechtskräftig verhängt wurde und wenn seit der Bestrafung noch nicht fünf Jahre vergangen sind. […] c) sie oder
  er wegen Verstößen gegen Bestimmungen dieses Gesetzes, wegen eines Verstoßes gegen die Bestimmungen des Glücksspielgesetzes oder
  wegen eines Verstoßes gegen abgabenrechtliche Bestimmungen, […] mehr als einmal rechtskräftig bestraft worden ist und seit der
  letzten rechtskräftigen Bestrafung noch nicht fünf Jahre vergangen sind.“
* **§ 11 Abs 3** (gekürzt): „Die Bewilligungswerberin oder der Bewilligungswerber ist nicht zuverlässig, wenn über ihr oder sein
  Vermögen schon einmal ein Konkursverfahren oder zweimal ein Sanierungsverfahren eröffnet worden ist, oder das Insolvenzverfahren
  mangels eines hinreichenden Vermögens nicht eröffnet oder aufgehoben wurde (es sei denn, die diesen Fällen zugrundeliegende
  Überschuldung oder Zahlungsunfähigkeit ist durch ein Insolvenzverfahren einer oder eines Dritten unmittelbar verursacht worden)
  und der Zeitraum, in dem in der Insolvenzdatei Einsicht für diesen Insolvenzfall gewährt wird, noch nicht abgelaufen ist.“
* **§ 11 Abs 4 Satz 3**: „Diese genannten Nachweise dürfen bei der Vorlage nicht älter als zwei Monate sein.“
* **§ 12 Abs 1** (`LWI40012676`): „Die Bewilligungswerberin oder der Bewilligungswerber hat zum Nachweis ihrer oder seiner
  finanziellen Leistungsfähigkeit eine Bankgarantie in der Höhe von mindestens 75.000 € eines in einem Mitgliedstaat der
  Europäischen Union […] gelegenen Geldinstituts vorzulegen. Die Garantie beträgt ab fünfzig Betriebsstätten 125.000 € und
  erhöht sich für jeweils fünfzig Betriebsstätten um 50.000 €. Im Falle von Betriebsstätten mit einem Wettterminal erhöht sich die
  Garantie je Wettterminal um 10.000 €.“
* **§ 12 Abs 2 Satz 2**: „Im Falle des Vorliegens eines kürzer als zehn Jahre befristeten Bonitätsnachweises hat die
  Bewilligungsinhaberin oder der Bewilligungsinhaber bloß Anspruch auf eine entsprechend zeitlich eingeschränkte Bewilligung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (nur VwGH; das Gesetz heißt im RIS „WettenG Wr 2016“): `ris.py judikatur "WettenG Wr §3"`, `"WettenG Wr §11"`, `"WettenG Wr §12"`
(0 Treffer), `"Wiener Wettengesetz §…"` (0 Treffer unter dieser Bezeichnung). Gelesen sind die Rechtssätze (RS), nicht die
Volltexte der Entscheidungen.

* **VwGH 16. 3. 2023, Ro 2023/02/0004** (ECLI:AT:VWGH:2023:RO2023020004.J03, RS J03): „Der Gesetzgeber hat in § 11 Abs. 2 Wr
  WettenG 2016 eine Aufzählung jener ‚Tatsachen‘ vorgenommen, bei deren Vorliegen er selbst jedenfalls von der fehlenden
  Zuverlässigkeit des Bewilligungswerbers ausgeht. In diesen Fällen bleibt der Behörde kein Beurteilungsspielraum, vielmehr liegt
  keine Zuverlässigkeit vor.“ Das trägt `feststehend_schlaegt_offen`. RS J02 (ECLI …J02): § 11 Abs 1 „räumt der Behörde daher einen
  weiten Beurteilungsspielraum ein“; das ist die offene Wertung `Lage.zweifelAnVertrauenswuerdigkeit`. RS J04 (ECLI …J04): Ein
  Schuldenregulierungsverfahren darf als „Tatsache“ im Sinn des Abs 1 herangezogen werden; auch eine verantwortliche Person
  nach § 5 Abs 1 lit a muss die Voraussetzungen des § 11 erfüllen (RS J01).
* **VwGH 2. 12. 2020, Ra 2020/02/0227** (ECLI:AT:VWGH:2020:RA2020020227.L01, RS L01): Die Bewilligung wird „für die jeweilige ‚Art der
  ausgeübten Tätigkeit als Wettunternehmer‘, sohin für die Tätigkeit als Buchmacher, Totalisateur und/oder Vermittler“ erteilt
  (ebenso VwGH 20. 9. 2019, Ra 2019/02/0080, RS L02). Modell: `Taetigkeitsart`, `darfAusueben`.
* **VwGH 21. 7. 2020, Ra 2020/02/0092** (ECLI:AT:VWGH:2020:RA2020020092.L03, RS L03): „Das Aufstellen oder der Betrieb von
  Wettterminals ist zweifellos eine Tätigkeit im Rahmen der gewerbsmäßigen Vermittlung von Wettkunden“. Modell: `terminalbetrieb`
  (Anwendung auf die Einteilung des Modells).
* **VwGH 12. 2. 2020, Ra 2020/02/0008** (RS L01): Eine Gewerbeberechtigung vermittelt nicht die wettengesetzliche Berechtigung
  nach §§ 3 und 4 (nicht eigens modelliert).

## Befunde

* **Feststehend schlägt offen (`feststehend_schlaegt_offen`, `ohne_grund_offen`, `zuverlaessig_monoton`):** Steht ein Versagungsgrund
  des Abs 2 oder 3 aus den Tatsachen fest, ist die Zuverlässigkeit `nein`, auch wenn die allgemeine Wertung des Abs 1 offen ist;
  ohne solchen Grund bleibt das Ergebnis offen, solange die Wertung offen ist, und folgt ihr monoton.
* **Grenzen beidseitig:** Freiheitsstrafe genau drei Monate genügt nicht, drei Monate und ein Tag schon; 180 Tagessätze genügen
  nicht, 181 schon; Geldstrafe 800 Euro genügt nicht, 800,01 Euro schon; eine Bestrafung genügt für lit c nicht, zwei schon
  (Beispiele zu `Verurteilung.versagungsgrund`, `Finanzstrafe.versagungsgrund`, `Wiederholung.versagungsgrund`).
* **Die Bankgarantie wächst gleichmäßig (`grundgarantie_gleichmaessig`, `grundgarantie_mono`, `je_terminal_zehntausend`):** Der
  Grundbetrag ist 75 000 Euro plus 50 000 Euro je volle fünfzig Betriebsstätten, auch der Sprung von 75 000 auf 125 000 Euro bei der
  fünfzigsten Betriebsstätte ist dieselbe Stufe. Jedes Wettterminal kostet 10 000 Euro mehr (Lesart des Abs 1 Satz 3).
* **Dauer (`dauer_schranken`):** Die erste Bewilligung dauert höchstens 36, jede höchstens 120 Monate und nie länger als die
  Bankgarantie.
* **Zwei Lesarten der Entziehung nach Abs 2 lit d (`lesart_a_impliziert_b`):** Der Wortlaut sagt „zwei rechtskräftige Bestrafungen
  … gegen“ eine Reihe von Personen; ob zwei Bestrafungen gegen verschiedene Personen zählen, nennt er nicht. Lesart B (Summe) ist
  die weitere; ein Beispiel trennt beide. Rechtsprechung dazu fand die Abfrage nicht.

**Annahmen:** Beträge in Cent; Fristen nach der Klemmregel von `Datum.plusMonate`; ein Jahrestag selbst zählt zur Frist
(Lesart, Fristende nach dem Muster § 32 Abs 2 AVG).

## Nicht modelliert

* § 4 Abs 1 lit a, b, e bis h und Abs 2 (Eigenberechtigung, Staatsangehörigkeit, Wettreglement, Konzepte, Geschäftsführung), § 5
  (Eignung der Betriebsstätte, Zahl der verantwortlichen Personen je Wiener Gemeindebezirk), § 6 Abs 1, 2, 5, 6 (Inhalt des
  Bescheids, Änderung der Betriebsstätte, Tabakmonopol), § 7 (Anzeigepflicht: zwei Monate der Behörde), § 8 Abs 1 (Erlöschen) und
  Abs 2 lit a bis c und f, § 9 (Ruhen), § 10 (Antrag), § 11 Abs 5 (Nachweise aus dem Herkunftsland), § 12 Abs 2 Satz 1 (Garantie
  „während der gesamten Bewilligungsdauer“), das Übergangsrecht des § 27.
* § 11 Abs 3 mit mehreren Insolvenzfällen verschiedenen Standes (Drittverursachung und Einsichtszeitraum je Insolvenzfall; das Modell führt je einen Wert).
* Der Beurteilungsspielraum des Abs 1 selbst (welche Tatsachen Zweifel begründen) und der Kalender der Bewilligungsdauer
  (genaues Fristende).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrWettG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 12: Bankgarantie (Bonitätsnachweis) -/

/-- § 12 Abs 1 Satz 1 und 2: Grundbetrag der Bankgarantie in Cent nach der Zahl der Betriebsstätten:
    75 000 Euro, ab fünfzig Betriebsstätten 125 000 Euro, „für jeweils fünfzig Betriebsstätten“ weitere
    50 000 Euro. **Lesart:** „für jeweils fünfzig“ zählt volle Fünfziger über den ersten hinaus (bei 100
    Betriebsstätten 175 000 Euro). -/
def grundgarantieCent (betriebsstaetten : Nat) : Nat :=
  if betriebsstaetten < 50 then 7500000
  else 12500000 + 5000000 * (betriebsstaetten / 50 - 1)

/-- § 12 Abs 1 Satz 3: „Im Falle von Betriebsstätten mit einem Wettterminal erhöht sich die Garantie je
    Wettterminal um 10.000 €.“ **Lesart:** jedes Wettterminal erhöht um 10 000 Euro, gleich in welcher
    Betriebsstätte. -/
def bankgarantieMindestCent (betriebsstaetten wettterminals : Nat) : Nat :=
  grundgarantieCent betriebsstaetten + 1000000 * wettterminals

/-- § 12 Abs 1: Die vorgelegte Bankgarantie (in Cent) reicht aus. -/
def bonitaetAusreichend (betriebsstaetten wettterminals garantieCent : Nat) : Bool :=
  decide (bankgarantieMindestCent betriebsstaetten wettterminals ≤ garantieCent)

/-- Befund: Je mehr Betriebsstätten, desto höher (nie niedriger) der Grundbetrag. -/
theorem grundgarantie_mono {a b : Nat} (h : a ≤ b) : grundgarantieCent a ≤ grundgarantieCent b := by
  unfold grundgarantieCent
  split <;> split <;> omega

/-- Befund: Der Grundbetrag ist gleichmäßig 75 000 Euro plus 50 000 Euro je volle fünfzig Betriebsstätten:
    der Sprung auf 125 000 Euro bei der fünfzigsten Betriebsstätte ist dieselbe Stufe wie jede weitere. -/
theorem grundgarantie_gleichmaessig (n : Nat) : grundgarantieCent n = 7500000 + 5000000 * (n / 50) := by
  unfold grundgarantieCent
  split <;> omega

/-- Beispiel (beide Seiten der Grenzen): 49 Betriebsstätten 75 000, 50 und 99 je 125 000, 100 je 175 000
    Euro. -/
example : grundgarantieCent 49 = 7500000 ∧ grundgarantieCent 50 = 12500000 ∧
    grundgarantieCent 99 = 12500000 ∧ grundgarantieCent 100 = 17500000 := by decide

/-- Jedes Wettterminal erhöht die Mindestgarantie um genau 10 000 Euro. -/
theorem je_terminal_zehntausend (b t : Nat) :
    bankgarantieMindestCent b (t + 1) = bankgarantieMindestCent b t + 1000000 := by
  unfold bankgarantieMindestCent
  omega

/-- Beispiel: Zwei Betriebsstätten mit drei Wettterminals brauchen 105 000 Euro; 104 999,99 Euro genügen nicht,
    105 000 Euro genügen. -/
example : bankgarantieMindestCent 2 3 = 10500000 ∧ bonitaetAusreichend 2 3 10499999 = false ∧
    bonitaetAusreichend 2 3 10500000 = true := by decide

/-! ## § 6 Abs 3, 4 und § 12 Abs 2: Dauer der Bewilligung -/

/-- § 6 Abs 3 und 4: längste Dauer in Monaten: zehn Jahre, bei der erstmaligen Erteilung an die
    Wettunternehmerin oder den Wettunternehmer drei Jahre. -/
def hoechstdauerMonate (erstmalig : Bool) : Nat := if erstmalig then 36 else 120

/-- § 6 Abs 3 und 4, § 12 Abs 2 Satz 2: Dauer der Bewilligung in Monaten: die beantragte Dauer, höchstens die
    gesetzliche Höchstdauer, „keinesfalls jedoch länger als die Gültigkeitsdauer des Bonitätsnachweises“. Die Dauer wird
    in ganzen Monaten gerechnet; das genaue Fristende (Kalender) ist nicht modelliert. -/
def bewilligungsdauerMonate (beantragt : Nat) (erstmalig : Bool) (bonitaetMonate : Nat) : Nat :=
  min beantragt (min (hoechstdauerMonate erstmalig) bonitaetMonate)

/-- Befund: Die erste Bewilligung dauert nie länger als 36 Monate, jede nie länger als 120 Monate und nie länger
    als der Bonitätsnachweis. -/
theorem dauer_schranken (beantragt bonitaet : Nat) (erstmalig : Bool) :
    (erstmalig = true → bewilligungsdauerMonate beantragt erstmalig bonitaet ≤ 36) ∧
    bewilligungsdauerMonate beantragt erstmalig bonitaet ≤ 120 ∧
    bewilligungsdauerMonate beantragt erstmalig bonitaet ≤ bonitaet ∧
    bewilligungsdauerMonate beantragt erstmalig bonitaet ≤ beantragt := by
  unfold bewilligungsdauerMonate hoechstdauerMonate
  cases erstmalig <;> simp <;> omega

/-- Beispiele: Beantragt sind 15 Jahre. Erstmalig werden 36 Monate erteilt, später 120; läuft die Bankgarantie nur
    24 Monate, sind es 24. -/
example : bewilligungsdauerMonate 180 true 120 = 36 ∧ bewilligungsdauerMonate 180 false 120 = 120 ∧
    bewilligungsdauerMonate 180 false 24 = 24 ∧ bewilligungsdauerMonate 12 false 120 = 12 := by decide

/-! ## § 11: Zuverlässigkeit -/

/-- Eine gerichtliche Verurteilung für § 11 Abs 2 lit a. -/
structure Verurteilung where
  /-- Mit Vorsatz begangene gerichtlich strafbare Handlung. -/
  vorsaetzlich : Bool
  /-- Freiheitsstrafe: volle Monate. -/
  freiheitsstrafeMonate : Nat
  /-- Freiheitsstrafe: Tage über die vollen Monate. -/
  freiheitsstrafeTage : Nat
  /-- Geldstrafe in Tagessätzen. -/
  tagessaetze : Nat
  /-- Verurteilung wegen Verstoßes gegen § 168 StGB. -/
  verstossParagraph168 : Bool
  /-- Die Verurteilung ist getilgt oder unterliegt der Beschränkung der Auskunft (§ 6 Tilgungsgesetz). -/
  getilgtOderAuskunftBeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Eine Freiheitsstrafe, die drei Monate übersteigt: mehr als drei Monate, oder drei Monate und mindestens ein
    Tag. **Lesart:** Die Freiheitsstrafe wird in vollen Monaten und Resttagen geführt. -/
def Verurteilung.ueberDreiMonate (v : Verurteilung) : Bool :=
  decide (3 < v.freiheitsstrafeMonate) || (v.freiheitsstrafeMonate == 3 && decide (0 < v.freiheitsstrafeTage))

/-- § 11 Abs 2 lit a: Verurteilung wegen einer vorsätzlichen Tat zu einer Freiheitsstrafe über drei Monate oder zu
    mehr als 180 Tagessätzen, oder wegen Verstoßes gegen § 168 StGB, sofern weder getilgt noch Auskunft beschränkt.
    **Lesart:** Die Verurteilung nach § 168 StGB genügt ohne Mindeststrafe und ohne Vorsatzmerkmal der Höhe nach. -/
def Verurteilung.versagungsgrund (v : Verurteilung) : Bool :=
  !v.getilgtOderAuskunftBeschraenkt &&
    ((v.vorsaetzlich && (v.ueberDreiMonate || decide (180 < v.tagessaetze))) || v.verstossParagraph168)

/-- Rechtskräftige finanzstrafbehördliche Bestrafung für § 11 Abs 2 lit b. -/
structure Finanzstrafe where
  /-- Eines der in lit b genannten Finanzvergehen (Schmuggel, Hinterziehung von Eingangs- oder Ausgangsabgaben,
      Abgabenhehlerei nach § 37 Abs 1 lit a FinStrG, Hinterziehung von Monopoleinnahmen, vorsätzlicher Eingriff in ein
      Monopolrecht, Monopolhehlerei nach § 46 Abs 1 lit a FinStrG). -/
  einschlaegig : Bool
  /-- Geldstrafe in Cent. -/
  geldstrafeCent : Nat
  /-- Neben der Geldstrafe wurde eine Freiheitsstrafe verhängt. -/
  nebenFreiheitsstrafe : Bool
  /-- Tag der rechtskräftigen Bestrafung. -/
  bestraft : Datum
  deriving DecidableEq, Repr

/-- „seit der Bestrafung noch nicht fünf Jahre vergangen“ ist falsch: Der Stichtag liegt nach dem fünften
    Jahrestag. **Lesart (Fristende):** Am Jahrestag selbst sind die fünf Jahre noch nicht vergangen (die Frist endet mit
    Ablauf dieses Tages, vgl. § 32 Abs 2 AVG). -/
def fuenfJahreVergangen (seit stichtag : Datum) : Bool := Datum.lt (Datum.plusJahre seit 5) stichtag

/-- § 11 Abs 2 lit b: einschlägiges Finanzvergehen, Geldstrafe über 800 Euro oder neben einer Geldstrafe eine
    Freiheitsstrafe, und seit der Bestrafung noch nicht fünf Jahre. -/
def Finanzstrafe.versagungsgrund (f : Finanzstrafe) (stichtag : Datum) : Bool :=
  f.einschlaegig &&
    (decide (80000 < f.geldstrafeCent) || (decide (0 < f.geldstrafeCent) && f.nebenFreiheitsstrafe)) &&
    !fuenfJahreVergangen f.bestraft stichtag

/-- § 11 Abs 2 lit c: Zahl der rechtskräftigen Bestrafungen wegen Verstößen gegen das Wiener Wettengesetz, das
    Glücksspielgesetz oder wettbezogene Abgabenbestimmungen, und Tag der letzten. -/
structure Wiederholung where
  anzahl : Nat
  letzte : Datum
  deriving DecidableEq, Repr

/-- § 11 Abs 2 lit c: „mehr als einmal rechtskräftig bestraft“ und seit der letzten Bestrafung noch nicht fünf
    Jahre. -/
def Wiederholung.versagungsgrund (w : Wiederholung) (stichtag : Datum) : Bool :=
  decide (2 ≤ w.anzahl) && !fuenfJahreVergangen w.letzte stichtag

/-- § 11 Abs 3: Lage des Vermögens der Bewilligungswerberin oder des Bewilligungswerbers. **Vereinfachung:** Drittverursachung und Zeitraum der
    Einsicht werden für alle Verfahren zusammen geführt, obwohl der Wortlaut sie je „Insolvenzfall“ nennt; bei mehreren Verfahren mit
    verschiedenem Stand muss das Modell mit dem für die Person ungünstigeren Fall gespeist werden (siehe `## Nicht modelliert`). -/
structure Insolvenzlage where
  /-- Zahl der eröffneten Konkursverfahren. -/
  konkurse : Nat
  /-- Zahl der eröffneten Sanierungsverfahren. -/
  sanierungen : Nat
  /-- Insolvenzverfahren mangels hinreichenden Vermögens nicht eröffnet oder aufgehoben. -/
  mangelsVermoegen : Bool
  /-- Überschuldung oder Zahlungsunfähigkeit durch ein Insolvenzverfahren Dritter unmittelbar verursacht. -/
  durchDritteVerursacht : Bool
  /-- Der Zeitraum der Einsicht in die Insolvenzdatei ist noch nicht abgelaufen. -/
  einsichtNochGewaehrt : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 3: ein Konkurs, zweimal ein Sanierungsverfahren oder Nichteröffnung bzw. Aufhebung mangels Vermögens,
    es sei denn, Dritte haben es unmittelbar verursacht, und solange die Einsicht in die Insolvenzdatei gewährt wird.
    **Lesart:** Die Ausnahme „es sei denn …“ gilt für alle drei Fälle. -/
def Insolvenzlage.versagungsgrund (i : Insolvenzlage) : Bool :=
  (decide (1 ≤ i.konkurse) || decide (2 ≤ i.sanierungen) || i.mangelsVermoegen) &&
    !i.durchDritteVerursacht && i.einsichtNochGewaehrt

/-- Die Tatsachen und die eine Wertung zu § 11. -/
structure Lage where
  verurteilungen : List Verurteilung
  finanzstrafen : List Finanzstrafe
  wiederholung : Wiederholung
  insolvenz : Insolvenzlage
  stichtag : Datum
  /-- § 11 Abs 1: Tatsachen, die es zweifelhaft machen, ob die Person „die Gewähr voller Vertrauenswürdigkeit bietet“
      (Wertung; offen, solange nicht entschieden). -/
  zweifelAnVertrauenswuerdigkeit : Wertung := .offen

/-- Steht aus den Tatsachen ein Versagungsgrund des Abs 2 oder 3 fest? (Tatfrage, ohne Wertung.) -/
def Lage.versagungsgrundFeststehend (l : Lage) : Bool :=
  l.verurteilungen.any Verurteilung.versagungsgrund ||
    l.finanzstrafen.any (·.versagungsgrund l.stichtag) ||
    l.wiederholung.versagungsgrund l.stichtag || l.insolvenz.versagungsgrund

/-- § 11 Abs 1 bis 3: Zuverlässigkeit als Wertung. Ein feststehender Versagungsgrund (Abs 2, 3: „insbesondere“)
    ergibt `nein`, auch wenn die allgemeine Wertung des Abs 1 offen ist (feststehend schlägt offen); sonst hängt das
    Ergebnis an der Wertung des Abs 1: `ja` nur, wenn Zweifel verneint sind. -/
def zuverlaessig (l : Lage) : Wertung :=
  if l.versagungsgrundFeststehend then .nein else Wertung.nicht l.zweifelAnVertrauenswuerdigkeit

/-- Befund: Mit feststehendem Versagungsgrund ist die Person nicht zuverlässig, gleich wie die Wertung ausfällt. -/
theorem feststehend_schlaegt_offen (l : Lage) (h : l.versagungsgrundFeststehend = true) :
    zuverlaessig l = .nein := by
  simp [zuverlaessig, h]

/-- Befund: Ohne feststehenden Grund bleibt das Ergebnis offen, solange die Wertung des Abs 1 offen ist. -/
theorem ohne_grund_offen (l : Lage) (h : l.versagungsgrundFeststehend = false)
    (w : l.zweifelAnVertrauenswuerdigkeit = .offen) : zuverlaessig l = .offen := by
  simp [zuverlaessig, h, w, Wertung.nicht]

/-- Befund: `zuverlaessig` ist monoton in der Wertung des Abs 1 (Schnittstelle `Grundlagen.WertungSchnittstelle`). -/
theorem zuverlaessig_monoton (l : Lage) :
    WertungSchnittstelle.Monoton (fun w : Wertung => zuverlaessig { l with zweifelAnVertrauenswuerdigkeit := w }) := by
  intro a b h
  have e : ∀ w : Wertung, ({ l with zweifelAnVertrauenswuerdigkeit := w } : Lage).versagungsgrundFeststehend =
      l.versagungsgrundFeststehend := fun _ => rfl
  simp only [zuverlaessig, e]
  by_cases hf : l.versagungsgrundFeststehend = true
  · simp only [hf, ite_true]
    exact Or.inr rfl
  · simp only [hf]
    exact Wertung.nicht_mono h

/-- Beispiele zu den Grenzen: Ein Jahrestag selbst zählt noch (fünf Jahre noch nicht vergangen), der Tag danach nicht. -/
example : fuenfJahreVergangen ⟨2021, 3, 15⟩ ⟨2026, 3, 15⟩ = false ∧
    fuenfJahreVergangen ⟨2021, 3, 15⟩ ⟨2026, 3, 16⟩ = true := by decide

/-- Beispiele zu lit a: Drei Monate genügen nicht, drei Monate und ein Tag schon; 180 Tagessätze genügen nicht, 181
    schon; § 168 StGB genügt ohne Mindeststrafe; getilgt zählt nicht. -/
example :
    ({ vorsaetzlich := true, freiheitsstrafeMonate := 3, freiheitsstrafeTage := 0, tagessaetze := 0,
       verstossParagraph168 := false, getilgtOderAuskunftBeschraenkt := false } : Verurteilung).versagungsgrund = false ∧
    ({ vorsaetzlich := true, freiheitsstrafeMonate := 3, freiheitsstrafeTage := 1, tagessaetze := 0,
       verstossParagraph168 := false, getilgtOderAuskunftBeschraenkt := false } : Verurteilung).versagungsgrund = true ∧
    ({ vorsaetzlich := true, freiheitsstrafeMonate := 0, freiheitsstrafeTage := 0, tagessaetze := 180,
       verstossParagraph168 := false, getilgtOderAuskunftBeschraenkt := false } : Verurteilung).versagungsgrund = false ∧
    ({ vorsaetzlich := true, freiheitsstrafeMonate := 0, freiheitsstrafeTage := 0, tagessaetze := 181,
       verstossParagraph168 := false, getilgtOderAuskunftBeschraenkt := false } : Verurteilung).versagungsgrund = true ∧
    ({ vorsaetzlich := false, freiheitsstrafeMonate := 0, freiheitsstrafeTage := 0, tagessaetze := 0,
       verstossParagraph168 := true, getilgtOderAuskunftBeschraenkt := false } : Verurteilung).versagungsgrund = true ∧
    ({ vorsaetzlich := true, freiheitsstrafeMonate := 6, freiheitsstrafeTage := 0, tagessaetze := 0,
       verstossParagraph168 := false, getilgtOderAuskunftBeschraenkt := true } : Verurteilung).versagungsgrund = false := by
  decide

/-- Beispiele zu lit b: Geldstrafe 800 Euro genügt nicht, 800,01 Euro schon; eine kleinere Geldstrafe mit
    Freiheitsstrafe daneben genügt; nach Ablauf der fünf Jahre nicht mehr. -/
example :
    ({ einschlaegig := true, geldstrafeCent := 80000, nebenFreiheitsstrafe := false, bestraft := ⟨2024, 1, 10⟩ } :
      Finanzstrafe).versagungsgrund ⟨2026, 12, 13⟩ = false ∧
    ({ einschlaegig := true, geldstrafeCent := 80001, nebenFreiheitsstrafe := false, bestraft := ⟨2024, 1, 10⟩ } :
      Finanzstrafe).versagungsgrund ⟨2026, 12, 13⟩ = true ∧
    ({ einschlaegig := true, geldstrafeCent := 50000, nebenFreiheitsstrafe := true, bestraft := ⟨2024, 1, 10⟩ } :
      Finanzstrafe).versagungsgrund ⟨2026, 12, 13⟩ = true ∧
    ({ einschlaegig := true, geldstrafeCent := 80001, nebenFreiheitsstrafe := false, bestraft := ⟨2021, 1, 10⟩ } :
      Finanzstrafe).versagungsgrund ⟨2026, 12, 13⟩ = false ∧
    ({ einschlaegig := false, geldstrafeCent := 999999, nebenFreiheitsstrafe := true, bestraft := ⟨2024, 1, 10⟩ } :
      Finanzstrafe).versagungsgrund ⟨2026, 12, 13⟩ = false := by
  decide

/-- Beispiele zu lit c und Abs 3: Eine Bestrafung genügt nicht, zwei schon; ein Konkurs genügt, ein einziges
    Sanierungsverfahren nicht; die Ausnahme „Dritte“ und der Ablauf der Einsicht nehmen den Grund. -/
example :
    (Wiederholung.versagungsgrund ⟨1, ⟨2025, 5, 1⟩⟩ ⟨2026, 12, 13⟩ = false) ∧
    (Wiederholung.versagungsgrund ⟨2, ⟨2025, 5, 1⟩⟩ ⟨2026, 12, 13⟩ = true) ∧
    (Insolvenzlage.versagungsgrund ⟨1, 0, false, false, true⟩ = true) ∧
    (Insolvenzlage.versagungsgrund ⟨0, 1, false, false, true⟩ = false) ∧
    (Insolvenzlage.versagungsgrund ⟨0, 2, false, false, true⟩ = true) ∧
    (Insolvenzlage.versagungsgrund ⟨1, 0, false, true, true⟩ = false) ∧
    (Insolvenzlage.versagungsgrund ⟨1, 0, false, false, false⟩ = false) := by
  decide

/-- Eine Lage ohne jeden Versagungsgrund (für Beispiele). -/
def muster : Lage where
  verurteilungen := []
  finanzstrafen := []
  wiederholung := ⟨0, ⟨2020, 1, 1⟩⟩
  insolvenz := ⟨0, 0, false, false, false⟩
  stichtag := ⟨2026, 12, 13⟩

/-- Beispiel: Alle drei Ausgänge von `zuverlaessig`: `ja` (Zweifel verneint), `nein` (Zweifel bejaht oder feststehender
    Grund), `offen` (Wertung unentschieden). -/
example :
    zuverlaessig { muster with zweifelAnVertrauenswuerdigkeit := .nein } = .ja ∧
    zuverlaessig { muster with zweifelAnVertrauenswuerdigkeit := .ja } = .nein ∧
    zuverlaessig muster = .offen ∧
    zuverlaessig { muster with wiederholung := ⟨2, ⟨2025, 5, 1⟩⟩ } = .nein := by
  decide

/-- § 11 Abs 4 Satz 3: „Diese genannten Nachweise dürfen bei der Vorlage nicht älter als zwei Monate sein.“
    **Lesart:** Ein am Tag `a` ausgestellter Nachweis ist bis zum Tag `a` plus zwei Monate (einschließlich) vorlegbar. -/
def nachweisAktuell (ausgestellt vorlage : Datum) : Bool := Datum.le vorlage (Datum.plusMonate ausgestellt 2)

/-- Beispiel: Ausgestellt am 15. März: am 15. Mai noch, am 16. Mai nicht mehr vorlegbar. -/
example : nachweisAktuell ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = true ∧
    nachweisAktuell ⟨2026, 3, 15⟩ ⟨2026, 5, 16⟩ = false := by decide

/-! ## § 8 Abs 2: Entziehung -/

/-- § 8 Abs 2 lit d, **Lesart A:** Zwei rechtskräftige Bestrafungen gegen **dieselbe** der genannten Personen. -/
def entziehungLesartJePerson (bestrafungenJePerson : List Nat) : Bool :=
  bestrafungenJePerson.any (fun n => decide (2 ≤ n))

/-- § 8 Abs 2 lit d, **Lesart B:** Zwei rechtskräftige Bestrafungen insgesamt, gegen beliebige der genannten Personen. -/
def entziehungLesartSumme (bestrafungenJePerson : List Nat) : Bool :=
  decide (2 ≤ bestrafungenJePerson.foldl (· + ·) 0)

/-- Beispiel: Eine Bestrafung der Geschäftsführerin und eine der verantwortlichen Person genügen nur nach
    Lesart B; zwei gegen dieselbe Person nach beiden. -/
example : entziehungLesartJePerson [1, 1] = false ∧ entziehungLesartSumme [1, 1] = true ∧
    entziehungLesartJePerson [2, 0] = true ∧ entziehungLesartSumme [2, 0] = true := by decide

/-- Befund: Was nach Lesart A genügt, genügt nach Lesart B erst recht (B ist die weitere Lesart). -/
theorem lesart_a_impliziert_b (xs : List Nat) (h : entziehungLesartJePerson xs = true) :
    entziehungLesartSumme xs = true := by
  unfold entziehungLesartJePerson entziehungLesartSumme at *
  rw [List.any_eq_true] at h
  obtain ⟨n, hn, h2⟩ := h
  have hle : n ≤ xs.foldl (· + ·) 0 := by
    clear h2
    suffices ∀ (acc : Nat) (ys : List Nat), n ∈ ys → n ≤ ys.foldl (· + ·) acc by
      exact this 0 xs hn
    intro acc ys
    induction ys generalizing acc with
    | nil => intro h; cases h
    | cons y ys ih =>
      intro hm
      simp only [List.foldl_cons]
      rcases List.mem_cons.mp hm with rfl | hm
      · have : ∀ (acc : Nat) (zs : List Nat), acc ≤ zs.foldl (· + ·) acc := by
          intro acc zs
          induction zs generalizing acc with
          | nil => exact Nat.le_refl _
          | cons z zs ih2 => exact Nat.le_trans (Nat.le_add_right _ _) (ih2 _)
        exact Nat.le_trans (Nat.le_add_left _ _) (this _ ys)
      · exact ih _ hm
  simp only [decide_eq_true_eq] at h2 ⊢
  omega

/-- § 8 Abs 2 lit e: Frist für die Anzeige einer neuen verantwortlichen Person oder Geschäftsführung: zwei Monate
    „nach Ausscheiden“. **Lesart:** Die Frist endet mit Ablauf des Tages, der durch seine Zahl dem Tag des
    Ausscheidens zwei Monate später entspricht; eine Anzeige an diesem Tag ist noch rechtzeitig. -/
def anzeigefristEnde (ausgeschieden : Datum) : Datum := Datum.plusMonate ausgeschieden 2

/-- § 8 Abs 2 lit e: Entziehungsgrund: Die Anzeige ist bis zum Fristende nicht erfolgt und der Stichtag liegt nach
    dem Fristende. **Lesart:** Eine verspätete Anzeige ändert am Grund nichts (nicht modelliert, ob die Behörde
    dann noch entziehen muss). -/
def entziehungWegenFehlenderAnzeige (ausgeschieden : Datum) (anzeige : Option Datum) (stichtag : Datum) : Bool :=
  Datum.lt (anzeigefristEnde ausgeschieden) stichtag &&
    match anzeige with
    | none => true
    | some a => Datum.lt (anzeigefristEnde ausgeschieden) a

/-- Beispiele: Ausgeschieden am 31. Dezember 2025: Fristende 28. Februar 2026 (Klemmregel). Am Fristende ohne
    Anzeige noch kein Grund, am Tag danach ohne Anzeige ein Grund; mit rechtzeitiger Anzeige nie. -/
example :
    anzeigefristEnde ⟨2025, 12, 31⟩ = ⟨2026, 2, 28⟩ ∧
    entziehungWegenFehlenderAnzeige ⟨2025, 12, 31⟩ none ⟨2026, 2, 28⟩ = false ∧
    entziehungWegenFehlenderAnzeige ⟨2025, 12, 31⟩ none ⟨2026, 3, 1⟩ = true ∧
    entziehungWegenFehlenderAnzeige ⟨2025, 12, 31⟩ (some ⟨2026, 2, 28⟩) ⟨2026, 3, 1⟩ = false := by decide

/-! ## § 2 Z 1 bis 3, § 3: Bewilligung je Art der Tätigkeit -/

/-- Die drei Arten der Tätigkeit als Wettunternehmerin oder Wettunternehmer (§ 2 Z 1 bis 3; Z 4 „Wettunternehmerin oder
    Wettunternehmer“ ist der Oberbegriff). -/
inductive Taetigkeitsart where
  /-- Z 1: Wetten aus Anlass sportlicher Veranstaltungen gewerbsmäßig abschließen. -/
  | buchmacher
  /-- Z 2: Wetten zwischen Wettkundinnen und Wettkunden gewerbsmäßig vermitteln. -/
  | totalisateur
  /-- Z 3: Wettkundinnen und Wettkunden gewerbsmäßig zum Vertragsabschluss zusammenbringen (auch über Wettterminals). -/
  | vermittler
  deriving DecidableEq, Repr

/-- § 3 mit § 2 Z 1 bis 3: Die Tätigkeit darf nur nach Erteilung einer Bewilligung ausgeübt werden. **Rechtsprechung:** Die
    Bewilligung wird nicht für die „Tätigkeit als Wettunternehmer“, sondern „für die jeweilige ‚Art der ausgeübten Tätigkeit als
    Wettunternehmer‘“ erteilt (VwGH 2. 12. 2020, Ra 2020/02/0227, RS L01, ECLI:AT:VWGH:2020:RA2020020227.L01; ebenso VwGH 20. 9.
    2019, Ra 2019/02/0080, RS L02). Dieser Satz ist im Modell ausgewiesen (er entfaltet die Definition), nicht bewiesen. -/
def darfAusueben (bewilligt : List Taetigkeitsart) (art : Taetigkeitsart) : Bool := bewilligt.contains art

/-- **Anwendung** von VwGH 21. 7. 2020, Ra 2020/02/0092 (RS L03): „Das Aufstellen oder der Betrieb von Wettterminals ist
    zweifellos eine Tätigkeit im Rahmen der gewerbsmäßigen Vermittlung von Wettkunden“. Der Terminalbetrieb ist daher die Art
    `vermittler`. -/
def terminalbetrieb : Taetigkeitsart := .vermittler

/-- Befund (ausgewiesen): Eine Bewilligung als Buchmacher deckt den Betrieb von Wettterminals nicht; erst die als Vermittler. -/
theorem buchmacher_deckt_terminals_nicht :
    darfAusueben [.buchmacher] terminalbetrieb = false ∧ darfAusueben [.buchmacher, .vermittler] terminalbetrieb = true := by
  decide

end AustrianLawLean.WrWettG.Bewilligung
