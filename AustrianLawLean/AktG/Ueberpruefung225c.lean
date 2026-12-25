import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Überprüfung des Umtauschverhältnisses (§§ 225c bis 225e AktG)

Bei einer Verschmelzung bekommen die Aktionäre der untergehenden Gesellschaft Aktien der übernehmenden Gesellschaft. Das **Umtauschverhältnis** sagt, wie viele
Aktien der neuen für wie viele der alten gegeben werden. Ein Ausgleich in Geld heißt **bare Zuzahlung**. Ist eines der beiden nicht angemessen, kann ein Aktionär
das gerichtlich überprüfen lassen. Das Modul rechnet Anspruch, Antragsrecht, Verzicht, die Frist für den Antrag und den Rekurs.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 225c (`NOR40132743`), § 225d (`NOR12038735`), § 225e (`NOR40109376`).
§ 225c Abs 3 hatte bis 9. November 2011 eine Z 2 (Mindestbeteiligung, `NOR40109374`); der Verfassungsgerichtshof hat sie mit Erkenntnis vom 21. September 2011,
G 175/10-12, aufgehoben (Kundmachung BGBl I 98/2011). Der Verfahrensteil (§ 225e) antwortet für Verfahren ab 1. August 2009.

Zitate:
* **§ 225c AktG:**
  * § 225c Abs 1: „Ist das Umtauschverhältnis oder sind die allfälligen baren Zuzahlungen nicht angemessen festgelegt, so hat jeder Aktionär einer der beteiligten Gesellschaften einen Anspruch gegen die übernehmende Gesellschaft auf Ausgleich durch bare Zuzahlungen.“
  * § 225c Abs 2: „Im Fall des Abs. 1 kann ein Antrag bei Gericht gestellt werden, daß das Umtauschverhältnis überprüft wird und die übernehmende Gesellschaft einen Ausgleich durch bare Zuzahlungen zu leisten hat.“
  * § 225c Abs 3 Satz 1: „Antragsberechtigt sind nur Aktionäre, die“
  * § 225c Abs 3 Z 1 lit a: „vom Zeitpunkt der Beschlußfassung der Hauptversammlung der übertragenden Gesellschaft bis zur Antragstellung Aktionäre waren und“
  * § 225c Abs 3 Z 1 lit b: „nicht auf Zuzahlungen und zusätzliche Aktien gemäß § 225d verzichtet haben.“
  * § 225c Abs 4: „Die Voraussetzung gemäß Abs. 3 Z 1 lit. a ist glaubhaft zu machen.“
* **§ 225d AktG:**
  * § 225d Satz 1: „Die Aktionäre können auf ihren Ausgleichsanspruch verzichten.“
  * § 225d Satz 2: „Ein solcher Verzicht ist nur wirksam, wenn er schriftlich oder zur Niederschrift in der Hauptversammlung erklärt worden ist; er wirkt auch gegen Erwerber dieser Aktien.“
* **§ 225e AktG:**
  * § 225e Abs 1: „Soweit nichts anderes bestimmt ist, entscheidet das Gericht nach den allgemeinen Bestimmungen des Außerstreitgesetzes, ausgenommen dessen §§ 72 bis 77 über das Abänderungsverfahren.“
  * § 225e Abs 2 Satz 1: „Ein Antrag gemäß § 225c Abs. 2 kann binnen eines Monats gestellt werden; die Frist beginnt mit dem Tag zu laufen, an dem die Eintragung der Verschmelzung gemäß § 10 UGB als bekanntgemacht gilt.“
  * § 225e Abs 2 Satz 2: „Das Gericht hat den Antrag in den Bekanntmachungsblättern (§ 18) der beteiligten Gesellschaften bekanntzumachen.“
  * § 225e Abs 2 Satz 3: „Aktionäre, die die Voraussetzungen gemäß § 225c Abs. 3 Z 1 erfüllen, können binnen eines weiteren Monats nach dieser Bekanntmachung eigene Anträge gemäß § 225c Abs. 2 stellen; nach Ablauf dieser Frist sind Anträge weiterer Aktionäre unzulässig; darauf ist in der Bekanntmachung hinzuweisen.“
  * § 225e Abs 3 Satz 1: „Anträge gemäß § 225c Abs. 2 sind gegen die übernehmende Gesellschaft zu richten.“
  * § 225e Abs 3 Satz 2: „Diese kann ihrerseits im gerichtlichen Verfahren erster Instanz den Antrag stellen, sie zu ermächtigen, an Stelle von baren Zuzahlungen zusätzliche Aktien zu leisten.“
  * § 225e Abs 4 Satz 1: „Gegen eine Entscheidung über einen Antrag gemäß § 225c Abs. 2 steht nur der übernehmenden Gesellschaft, jedem Antragsteller und jedem gemeinsamen Vertreter (§ 225f) der Rekurs zu.“
  * § 225e Abs 4 Satz 2: „Das Rechtsmittel der Vorstellung ist ausgeschlossen.“
  * § 225e Abs 4 Satz 3: „Die Rekursfrist beträgt vier Wochen.“
  * § 225e Abs 4 Satz 4: „Erhobene Rekurse sind den anderen Parteien zuzustellen; sie können binnen vier Wochen nach der Zustellung des Rekurses eine Rekursbeantwortung einbringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), `--gericht Justiz`: ‚AktG §225c‘ 2 Treffer, ‚AktG §225d‘ keiner, ‚AktG §225e‘ 4 Treffer, dazu die Suche nach ‚§ 225c AktG‘ und ‚§ 225e AktG‘
in Rechtssätzen und Entscheidungstexten. VfGH: ‚G175/10‘ 1 Treffer.

* **VfGH G175/10** (`ECLI:AT:VFGH:2011:G175.2010`), Leitsatz: »Unverhältnismäßiger Eigentumseingriff durch den – auch sachlich nicht gerechtfertigten - Ausschluss der Kleinaktionäre von der Antragstellung auf eine gerichtliche Überprüfung des Umtauschverhältnisses bzw der Barabfindung im Fall einer Verschmelzung von Aktiengesellschaften«
* **OGH RS0112536** (6Ob199/99d, `ECLI:AT:OGH0002:1999:RS0112536`): »"Entscheidung über einen Antrag gemäß § 225c Abs 2 AktG" ist auch ein Beschluß, mit dem der Antrag als unzulässig zurückgewiesen wird. Auch in einem solchen Fall beträgt die Rekursfrist vier Wochen.«
  Entspricht `rekursfristEnde225e`.
* **OGH RS0133932** (6Ob148/21i, `ECLI:AT:OGH0002:2022:RS0133932`): »§ 225e Abs 4 AktG ist insoweit teleologisch zu reduzieren, als ein Rekurs (Revisionsrekurs) eines Antragstellers den übrigen Antragstellern nicht zuzustellen ist; diese haben auch kein Recht, dazu eine Rekursbeantwortung (Revisionsrekursbeantwortung) zu erstatten.«
  Siehe Spannung und `beantwortungsberechtigt225e`.
* **OGH 6Ob317/03s** (`ECLI:AT:OGH0002:2004:0060OB00317.03S.0708.000`), zum UmwG mit § 225e Abs 2: Die Vorinstanzen hielten die Antragsfrist für materiell-rechtlich; ob sie das ist oder
  bloß eine verfahrensrechtliche Frist, ließ der Oberste Gerichtshof ausdrücklich offen. Darum rechnet `rechtzeitig225e` beide Lesarten.
* **OGH RS0113264** (6Ob31/00b; 6Ob170/01w; 6Ob161/05b, `ECLI:AT:OGH0002:2000:RS0113264`): »Die Zurückweisung des Überprüfungsantrages bewirkt noch keinen Anspruchsverlust.« Wer zurückgewiesen wurde und nicht verzichtet, wird nach demselben Rechtssatz vom gemeinsamen Vertreter vertreten (`Gremium225g.Nichtantragsteller225f`).
* **OGH RS0124449** (6Ob91/08p u. a., `ECLI:AT:OGH0002:2008:RS0124449`), zum Gesellschafter-Ausschlussgesetz, das die §§ 225c ff anwendet: »Neben der Beschlussanfechtung steht mit dem Verfahren nach §§ 225c ff AktG ein eigenes Verfahren zur Überprüfung der Angemessenheit der Barabfindung zur Verfügung.«

## Spannungen

### Wer muss den Rekurs eines Antragstellers bekommen?
**Art:** Einschränkung

**Wortlaut:** § 225e Abs 4 Satz 4 AktG „Erhobene Rekurse sind den anderen Parteien zuzustellen; sie können binnen vier Wochen nach der Zustellung des Rekurses eine Rekursbeantwortung einbringen.“ (`NOR40109376`)

**Rechtsprechung:** OGH RS0133932 (6Ob148/21i) »§ 225e Abs 4 AktG ist insoweit teleologisch zu reduzieren, als ein Rekurs (Revisionsrekurs) eines Antragstellers den übrigen Antragstellern nicht zuzustellen ist«

**Modell:** `beantwortungsberechtigt225e` führt beide Sichten als Eingabe: nach dem Wortlaut besteht das Recht, nach der Rechtsprechung nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Die Antragsfrist nennt keine Regel für das Ende an einem freien Tag. Als materiell-rechtliche Frist rückt es wie im Zivilrecht (`Regel.zivilrecht`), als Verfahrensfrist nach § 126 ZPO; die beiden
  unterscheiden sich am Karfreitag und darin, ob die Tage des Postlaufs zählen.
* Ein Antrag nach dem ersten Monat, aber vor der Bekanntmachung eines fremden Antrags: Der Text erlaubt den weiteren Antrag ‚binnen eines weiteren Monats nach dieser Bekanntmachung‘ und sagt über einen früheren nichts ausdrücklich; das Modell lässt ihn `offen` (bei erfüllter Z 1).

## Befunde

* **Der Anspruch steht jedem Aktionär zu, den Antrag kann nur stellen, wer dabei geblieben ist (`antragsberechtigt_225c`).** Wer die Aktien erst nach dem Beschluss gekauft hat, ist nicht antragsberechtigt.
* **Wer verzichtet hat, ist draußen; das gilt auch für den Käufer seiner Aktien (`verzicht_225d`).**
* **Seit 10. November 2011 zählt die Größe der Beteiligung nicht mehr (`mindestbeteiligung_225c`).**
* **Ein Monat ab der Bekanntmachung der Eintragung, ein weiterer Monat ab der Bekanntmachung des Antrags (`antragsfrist_225e`).** Bei Eintragungen vor dem 1. Dezember 2022 zählt der Tag der Bekanntmachung in der Ediktsdatei, nicht der Eintragung (`antragsfrist225e_vor2022`).
* **Gegen die Entscheidung gibt es vier Wochen Rekurs, nicht die üblichen vierzehn Tage (`rekurs_225e`).**

**Annahmen:** (1) Ab dem 1. Dezember 2022 gilt die Eintragung mit ihrem Vollzugstag als bekannt gemacht, davor mit der Bekanntmachung in der Ediktsdatei (§ 10 Abs 1 UGB). (2) Ob das Verhältnis oder die Zuzahlung angemessen ist, ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert p225e/abs3/satz1: Adressat des Antrags (übernehmende Gesellschaft); der Text knüpft keine eigene Rechtsfolge an einen anderen Gegner.
* Die Berechnung der Angemessenheit und die Höhe der Zuzahlung (Bewertung). Verfahrensrecht außerhalb der §§ 225c bis 225e (AußStrG) und das Verfahren vor dem Gremium (§§ 225f ff, eigene Module).
  Antragsfrist und Rekursfrist für Verfahren vor dem 1. August 2009.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 225c–225e AktG, VfGH G175/10, OGH RS0112536, RS0133932 | `antragsberechtigt_225c`, `mindestbeteiligung_225c`, `verzicht_225d`, `antragsfrist_225e`, `rekurs_225e`

namespace AustrianLawLean.AktG.Ueberpruefung225c

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)
open AustrianLawLean.AussStrG.Rekurs (Eigenfrist46 rekursRechtzeitig46 beantwortungsfristEnde48)

/-- Ab diesem Tag gibt es die Mindestbeteiligung des § 225c Abs 3 Z 2 nicht mehr (BGBl I 98/2011, kundgemacht am 9. November 2011). -/
def aufhebungZ2 : Datum := ⟨2011, 11, 10⟩
/-- Frühester Tag der rechenbaren Fassung (Datumsrechnung ab 2000; die Schillingbeträge der Fassung bis 1998 sind nicht erfasst). -/
def fassung225c : Datum := ⟨2000, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 225d. -/
def fassung225d : Datum := ⟨1996, 7, 1⟩
/-- Beginn der gelesenen Fassung des § 225e. -/
def fassung225e : Datum := ⟨2009, 8, 1⟩

/-! ## § 225c: Anspruch und Antragsrecht -/

/-- **§ 225c Abs 1:** Anspruch auf Ausgleich durch bare Zuzahlungen. Ist das Umtauschverhältnis oder die Zuzahlung nicht angemessen (`unangemessen = ja`), `besteht`; ist es angemessen, sagt Abs 1 nichts (‚nicht geregelt‘). Ein wirksamer Verzicht schließt den Anspruch aus, auch wenn die Bewertung offen ist.
    * @key 10002070/p225c/abs1 -/
def anspruch225c (tag : Datum) (unangemessen : Wertung) (verzichtet : Bool) : Option Ausgang :=
  seitTag fassung225c tag (if verzichtet then .ausgeschlossen else
    match unangemessen with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen)

/-- Die Beteiligung, um die es für die frühere Z 2 ging (Beträge in Cent je beteiligter Gesellschaft, gemeinsam mit anderen). -/
structure Minderheit225c where
  /-- Anteiliger Betrag der gemeinsam gehaltenen Aktien. -/
  anteiligerBetrag : Nat
  /-- Grundkapital derselben Gesellschaft. -/
  grundkapital : Nat
  /-- Verfügen die Antragsteller gemeinsam über alle Aktien, für die die Voraussetzungen der Z 1 erfüllt sind? -/
  alleAktienDerZ1 : Bool
  deriving DecidableEq, Repr

/-- **§ 225c Abs 3 Z 2 (bis 9. November 2011):** mindestens ein Hundertstel des Grundkapitals, anteilig mindestens 70 000 Euro, oder alle Aktien, für die die Z 1 erfüllt ist. -/
def mindestbeteiligungErfuellt225c (m : Minderheit225c) : Bool :=
  decide (m.grundkapital ≤ 100 * m.anteiligerBetrag) || decide (7000000 ≤ m.anteiligerBetrag) || m.alleAktienDerZ1

/-- **§ 225c Abs 3 und 4:** Antragsberechtigt sind ‚nur‘ Aktionäre, die vom Beschluss bis zur Antragstellung Aktionäre waren (glaubhaft zu machen, Abs 4: Wertung) und nicht verzichtet haben; bis 9. November 2011 zusätzlich mit der Mindestbeteiligung (außer im Anlassfall des VfGH-Erkenntnisses). Fehlt eine dieser Voraussetzungen, `ausgeschlossen`.
    * @key 10002070/p225c/abs2
    * @key 10002070/p225c/abs3/satz1
    * @key 10002070/p225c/abs3/z1/lita
    * @key 10002070/p225c/abs3/z1/litb
    * @key 10002070/p225c/abs4 -/
def antragsberechtigt225c (antragstag : Datum) (anlassfall : Bool) (durchgehendGlaubhaft : Wertung) (verzichtet : Bool) (m : Minderheit225c) :
    Option Ausgang :=
  seitTag fassung225c antragstag (if verzichtet then .ausgeschlossen
    else if Datum.lt antragstag aufhebungZ2 && !anlassfall && !mindestbeteiligungErfuellt225c m then .ausgeschlossen
    else match durchgehendGlaubhaft with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-! ## § 225d: Verzicht -/

/-- Wer den Verzicht erklärt hat. -/
inductive Verzichtende225d where
  /-- Der Aktionär selbst. -/
  | selbst
  /-- Ein Voreigentümer der Aktien. -/
  | vorgaenger
  /-- Niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- **§ 225d:** Die Aktionäre können verzichten; wirksam ‚nur‘ schriftlich oder zur Niederschrift in der Hauptversammlung; er wirkt auch gegen Erwerber der Aktien. `besteht` heißt: Der Ausgleichsanspruch ist durch Verzicht weg.
    * @key 10002070/p225d/t1/satz1
    * @key 10002070/p225d/t1/satz2 -/
def verzichtWirkt225d (tag : Datum) (durch : Verzichtende225d) (schriftlich niederschrift : Bool) : Option Ausgang :=
  seitTag fassung225d tag (match durch with
    | .niemand => .ausgeschlossen
    | .selbst | .vorgaenger => if schriftlich || niederschrift then .besteht else .ausgeschlossen)

/-! ## § 225e: Verfahren -/

/-- **§ 225e Abs 1:** Es gelten die allgemeinen Bestimmungen des Außerstreitgesetzes (I. Hauptstück, §§ 1 bis 80) ohne die §§ 72 bis 77 über das Abänderungsverfahren. Zu anderen Paragraphen sagt der Satz nichts.
    * @key 10002070/p225e/abs1 -/
def aussStrGAnwendbar225e (tag : Datum) (paragraf : Nat) : Option Ausgang :=
  seitTag fassung225e tag (if 72 ≤ paragraf ∧ paragraf ≤ 77 then .ausgeschlossen
    else if 1 ≤ paragraf ∧ paragraf ≤ 80 then .besteht else .nichtGeregelt)

/-- **§ 225e Abs 2 Satz 1 (rechnerisches Ende):** ein Monat ab dem Tag der Bekanntmachung (`UGB.FirmenbuchFuehrung.bekanntmachungstag10`), ohne Verschiebung. -/
def monatsende225e (beginn : KalenderTag) : Tag := (Datum.plusMonate beginn.val 1).toTag

/-- **§ 225e Abs 2 Satz 1 und 3:** Wahrt ein Antrag mit Postaufgabe und Einlangen die Monatsfrist ab `beginn`? Lesart materiell-rechtlich: Er muss bis zum (nach § 903 ABGB verschobenen) Ende einlangen. Lesart verfahrensrechtlich: § 126 ZPO verschiebt, und die Tage des Postlaufs zählen bei richtiger Adresse nicht (`AussStrG.Fristen.rechtzeitigBeiPost`). Stimmen beide überein, gilt das; sonst `offen` (OGH 6Ob317/03s ließ die Einordnung offen). Vor dem Beginn der Frist `none`. -/
def rechtzeitig225e (k : Fristkalender) (beginn : KalenderTag) (aufgabe einlangen : Tag) (anZustaendigesGericht : Bool) : Option Wertung :=
  if aufgabe < beginn.val.toTag then none else
    let materiell := (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beginn.val (fun d => Datum.plusMonate d 1)).rechtzeitig einlangen
    let ende := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zpo126 k beginn.val (fun d => Datum.plusMonate d 1)
    let frueh := AustrianLawLean.AussStrG.Fristen.rechtzeitigBeiPost ende.frueh aufgabe einlangen anZustaendigesGericht
    let spaet := AustrianLawLean.AussStrG.Fristen.rechtzeitigBeiPost ende.spaet aufgabe einlangen anZustaendigesGericht
    let verfahren := if frueh = spaet then frueh else .offen
    some (if materiell = verfahren then materiell else .offen)

/-- **§ 225e Abs 2 Satz 1 und 3:** Ist der Antrag nach der Zeit zulässig? Im ersten Monat ab der Bekanntmachung der Eintragung; danach nur, wenn das Gericht einen Antrag bekannt gemacht hat, für einen Aktionär, der die Z 1 des § 225c Abs 3 erfüllt, im weiteren Monat ab dieser Bekanntmachung; danach unzulässig. Lesart: Wer nach dem ersten Monat, aber schon vor der Bekanntmachung eines fremden Antrags einbringt, ist bei erfüllter Z 1 `offen` (der Text nennt nur die Frist ‚nach dieser Bekanntmachung‘). Für Eintragungen vor dem 1. Dezember 2022 läuft der erste Monat ab der Bekanntmachung in der Ediktsdatei (`bekanntmachung`, § 10 Abs 1 UGB `NOR40069782`); ohne ihren Tag, vor Beginn der Frist oder vor dem 1. August 2009 `none`.
    * @key 10002070/p225e/abs2/satz1
    * @key 10002070/p225e/abs2/satz3 -/
def antragRechtzeitig225e (k : Fristkalender) (eintragung : KalenderTag) (bekanntmachung antragBekanntgemacht : Option KalenderTag) (erfuelltZ1 : Wertung)
    (aufgabe einlangen : Tag) (anZustaendigesGericht : Bool) : Option Wertung :=
  if Datum.lt eintragung.val fassung225e then none else
    ((AustrianLawLean.UGB.FirmenbuchFuehrung.bekanntmachungstag10 eintragung.val (bekanntmachung.map (·.val))).bind (fun b =>
        (if b = eintragung.val then some eintragung else bekanntmachung).bind (fun beginn =>
          rechtzeitig225e k beginn aufgabe einlangen anZustaendigesGericht))).map
      (fun erste =>
      match antragBekanntgemacht with
      | none => erste
      | some b => Wertung.oder erste (Wertung.und erfuelltZ1
          ((rechtzeitig225e k b aufgabe einlangen anZustaendigesGericht).getD .offen)))

/-- **§ 225e Abs 2 Satz 2 und 3:** Ist die Bekanntmachung des Antrags in Ordnung? Sie muss in den Bekanntmachungsblättern aller beteiligten Gesellschaften erfolgen und auf den Ablauf der Frist hinweisen.
    * @key 10002070/p225e/abs2/satz2
    * @key 10002070/p225e/abs2/satz3 -/
def bekanntmachungInOrdnung225e (tag : Datum) (inAllenBlaettern hinweisAufUnzulaessigkeit : Bool) : Option Ausgang :=
  seitTag fassung225e tag (if inAllenBlaettern && hinweisAufUnzulaessigkeit then .besteht else .ausgeschlossen)

/-- **§ 225e Abs 3 Satz 2:** Die übernehmende Gesellschaft kann beantragen, statt Geld zusätzliche Aktien leisten zu dürfen, und zwar im Verfahren erster Instanz. In der Rechtsmittelinstanz ist es ausgeschlossen.
    * @key 10002070/p225e/abs3/satz2 -/
def ermaechtigungsantrag225e (tag : Datum) (ersteInstanz : Bool) : Option Ausgang :=
  seitTag fassung225e tag (if ersteInstanz then .besteht else .ausgeschlossen)

/-- Wer ein Rechtsmittel erheben oder beantworten will. -/
inductive Partei225e where
  /-- Die übernehmende Gesellschaft. -/
  | gesellschaft
  /-- Ein Antragsteller. -/
  | antragsteller
  /-- Ein gemeinsamer Vertreter (§ 225f). -/
  | gemeinsamerVertreter
  /-- Jemand anderer. -/
  | dritter
  deriving DecidableEq, Repr

/-- Das Rechtsmittel. -/
inductive Rechtsmittel225e where
  /-- Rekurs. -/
  | rekurs
  /-- Vorstellung. -/
  | vorstellung
  deriving DecidableEq, Repr

/-- **§ 225e Abs 4 Satz 1 und 2:** Gegen die Entscheidung über den Antrag steht der Rekurs ‚nur‘ der Gesellschaft, jedem Antragsteller und jedem gemeinsamen Vertreter zu; die Vorstellung ist ausgeschlossen.
    * @key 10002070/p225e/abs4/satz1
    * @key 10002070/p225e/abs4/satz2 -/
def rechtsmittelbefugnis225e (tag : Datum) (p : Partei225e) (r : Rechtsmittel225e) : Option Ausgang :=
  seitTag fassung225e tag (match r, p with
    | .vorstellung, _ => .ausgeschlossen
    | .rekurs, .dritter => .ausgeschlossen
    | .rekurs, _ => .besteht)

/-- **§ 225e Abs 4 Satz 3:** Letzter Tag der Rekursfrist: vier Wochen ab Zustellung (`AussStrG.Fristen.wochenfrist23`, statt der vierzehn Tage des § 46 AußStrG).
    * @key 10002070/p225e/abs4/satz3 -/
def rekursfristEnde225e (k : Fristkalender) (zustellung : Tag) : Tag := AustrianLawLean.AussStrG.Fristen.wochenfrist23 k zustellung 4

/-- **§ 225e Abs 4 Satz 3:** Ist der Rekurs rechtzeitig (mit Postlauf, `AussStrG.Rekurs.rekursRechtzeitig46` mit eigener Frist)?
    * @key 10002070/p225e/abs4/satz3 -/
def rekursRechtzeitig225e (k : Fristkalender) (zustellung aufgabe einlangen : Tag) (anZustaendigesGericht : Bool) : Wertung :=
  rekursRechtzeitig46 k (.endet (rekursfristEnde225e k zustellung)) zustellung aufgabe einlangen anZustaendigesGericht

/-- **§ 225e Abs 4 Satz 4:** Letzter Tag der Rekursbeantwortung: vier Wochen ab Zustellung des Rekurses.
    * @key 10002070/p225e/abs4/satz4 -/
def beantwortungsfristEnde225e (k : Fristkalender) (zustellungRekurs : Tag) : Option Tag :=
  beantwortungsfristEnde48 k (.endet (AustrianLawLean.AussStrG.Fristen.wochenfrist23 k zustellungRekurs 4)) zustellungRekurs

/-- Welche Sicht: Wortlaut oder Rechtsprechung. -/
inductive Sicht225e where
  /-- Der Wortlaut des § 225e Abs 4 Satz 4. -/
  | wortlaut
  /-- OGH RS0133932. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 225e Abs 4 Satz 4 mit OGH RS0133932:** Darf diese Partei den Rekurs jener beantworten? Zum eigenen Rekurs sagt der Satz nichts (‚nicht geregelt‘, er nennt die ‚anderen Parteien‘); nach der Rechtsprechung darf ein anderer Antragsteller den Rekurs eines Antragstellers nicht beantworten. Dritte sind keine Parteien.
    * @key 10002070/p225e/abs4/satz4 -/
def beantwortungsberechtigt225e (tag : Datum) (s : Sicht225e) (rekurrent antwortende : Partei225e) (eigenerRekurs : Bool) : Option Ausgang :=
  seitTag fassung225e tag (match antwortende with
    | .dritter => .ausgeschlossen
    | _ =>
      if eigenerRekurs then .nichtGeregelt
      else if s = .rechtsprechung ∧ rekurrent = .antragsteller ∧ antwortende = .antragsteller then .ausgeschlossen
      else .besteht)

/-! ## Sätze -/

/-- **§ 225c Abs 1:** Unangemessen: Anspruch. Angemessen: nicht geregelt. Nach Verzicht: ausgeschlossen, auch bei offener Bewertung. -/
theorem anspruch_225c :
    anspruch225c ⟨2026, 12, 25⟩ .ja false = some .besteht ∧
    anspruch225c ⟨2026, 12, 25⟩ .nein false = some .nichtGeregelt ∧
    anspruch225c ⟨2026, 12, 25⟩ .offen false = some .offen ∧
    anspruch225c ⟨2026, 12, 25⟩ .offen true = some .ausgeschlossen ∧
    anspruch225c ⟨1999, 12, 31⟩ .ja false = none := by decide

/-- **§ 225c Abs 3 und 4:** Heute genügen durchgehende Aktionärseigenschaft und kein Verzicht. Wer nachträglich gekauft hat (nicht durchgehend), ist ausgeschlossen. -/
theorem antragsberechtigt_225c :
    antragsberechtigt225c ⟨2026, 12, 25⟩ false .ja false ⟨1, 100000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2026, 12, 25⟩ false .nein false ⟨1, 100000000, false⟩ = some .ausgeschlossen ∧
    antragsberechtigt225c ⟨2026, 12, 25⟩ false .offen false ⟨1, 100000000, false⟩ = some .offen ∧
    antragsberechtigt225c ⟨2026, 12, 25⟩ false .ja true ⟨1, 100000000, false⟩ = some .ausgeschlossen := by decide

/-- **§ 225c Abs 3 Z 2 (frühere Fassung):** Am 9. November 2011 schließt eine Kleinstbeteiligung aus, am 10. November nicht. Ein Hundertstel, 70 000 Euro oder alle Aktien der Z 1 genügten; im Anlassfall des Erkenntnisses galt die Z 2 nicht. -/
theorem mindestbeteiligung_225c :
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨1, 100000000, false⟩ = some .ausgeschlossen ∧
    antragsberechtigt225c ⟨2011, 11, 10⟩ false .ja false ⟨1, 100000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ true .ja false ⟨1, 100000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨1000000, 100000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨999999, 100000000, false⟩ = some .ausgeschlossen ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨7000000, 10000000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨6999999, 10000000000, false⟩ = some .ausgeschlossen ∧
    antragsberechtigt225c ⟨2011, 11, 9⟩ false .ja false ⟨1, 100000000, true⟩ = some .besteht := by decide

/-- **§ 225d:** Schriftlich oder zur Niederschrift wirksam, sonst nicht; gegen den Erwerber wirkt der Verzicht des Vorgängers genauso. -/
theorem verzicht_225d :
    verzichtWirkt225d ⟨2026, 12, 25⟩ .selbst true false = some .besteht ∧
    verzichtWirkt225d ⟨2026, 12, 25⟩ .selbst false true = some .besteht ∧
    verzichtWirkt225d ⟨2026, 12, 25⟩ .selbst false false = some .ausgeschlossen ∧
    verzichtWirkt225d ⟨2026, 12, 25⟩ .vorgaenger true false = some .besteht ∧
    verzichtWirkt225d ⟨2026, 12, 25⟩ .vorgaenger false false = some .ausgeschlossen ∧
    verzichtWirkt225d ⟨2026, 12, 25⟩ .niemand true true = some .ausgeschlossen := by decide

/-- **§ 225e Abs 1:** §§ 72 bis 77 sind ausgenommen, die übrigen allgemeinen Bestimmungen gelten. -/
theorem ausstrg_225e :
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 16 = some .besteht ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 71 = some .besteht ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 72 = some .ausgeschlossen ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 77 = some .ausgeschlossen ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 78 = some .besteht ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 81 = some .nichtGeregelt ∧
    aussStrGAnwendbar225e ⟨2009, 7, 31⟩ 16 = none := by decide

/-- **§ 225e Abs 2:** Eintragung am 10. März 2026 (bekannt gemacht), Ende Freitag 10. April: Einlangen an diesem Tag ja; Aufgabe am 10. und Einlangen am 13. April: je nach Einordnung, `offen`. Nach der Bekanntmachung eines Antrags am 15. April läuft der weitere Monat bis 15. Mai; ohne Z 1 oder ohne Bekanntmachung bleibt es beim Nein. -/
theorem antragsfrist_225e :
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 4 10) (tagNr 2026 4 10) true = some .ja ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 4 10) (tagNr 2026 4 13) true = some .offen ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 4 11) (tagNr 2026 4 11) true = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 4 15)) .ja (tagNr 2026 5 15) (tagNr 2026 5 15) true = some .ja ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 4 15)) .nein (tagNr 2026 5 15) (tagNr 2026 5 15) true = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 4 15)) .ja (tagNr 2026 5 18) (tagNr 2026 5 18) true = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 6 1)) .ja (tagNr 2026 5 15) (tagNr 2026 5 15) true = some .offen ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 6 1)) .nein (tagNr 2026 5 15) (tagNr 2026 5 15) true = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 3 9) (tagNr 2026 3 9) true = none := by
  decide +kernel

/-- Vor dem 1. Dezember 2022 läuft der Monat ab der Bekanntmachung in der Ediktsdatei: Eintragung am 5. Juli 2012, bekannt gemacht am 20. Juli. Ohne diesen
    Tag keine Antwort. -/
theorem antragsfrist225e_vor2022 :
    antragRechtzeitig225e (argKalender .offen) (kt 2012 7 5) (some (kt 2012 7 20)) none .ja (tagNr 2012 8 20) (tagNr 2012 8 20) true = some .ja ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2012 7 5) (some (kt 2012 7 20)) none .ja (tagNr 2012 8 21) (tagNr 2012 8 21) true = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2012 7 5) none none .ja (tagNr 2012 8 1) (tagNr 2012 8 1) true = none := by
  decide +kernel

/-- **§ 225e Abs 3 und 4:** Ermächtigungsantrag nur in erster Instanz, Rekurs nur für die Genannten, keine Vorstellung. -/
theorem parteien_225e :
    ermaechtigungsantrag225e ⟨2026, 12, 25⟩ true = some .besteht ∧
    ermaechtigungsantrag225e ⟨2026, 12, 25⟩ false = some .ausgeschlossen ∧
    rechtsmittelbefugnis225e ⟨2026, 12, 25⟩ .gesellschaft .rekurs = some .besteht ∧
    rechtsmittelbefugnis225e ⟨2026, 12, 25⟩ .antragsteller .rekurs = some .besteht ∧
    rechtsmittelbefugnis225e ⟨2026, 12, 25⟩ .gemeinsamerVertreter .rekurs = some .besteht ∧
    rechtsmittelbefugnis225e ⟨2026, 12, 25⟩ .dritter .rekurs = some .ausgeschlossen ∧
    rechtsmittelbefugnis225e ⟨2026, 12, 25⟩ .gesellschaft .vorstellung = some .ausgeschlossen ∧
    bekanntmachungInOrdnung225e ⟨2026, 12, 25⟩ true true = some .besteht ∧
    bekanntmachungInOrdnung225e ⟨2026, 12, 25⟩ false true = some .ausgeschlossen ∧
    bekanntmachungInOrdnung225e ⟨2026, 12, 25⟩ true false = some .ausgeschlossen := by decide

/-- **§ 225e Abs 4:** Zustellung am 2. März 2026: Rekurs bis Montag, 30. März; der 31. März ist zu spät. Die Beantwortung läuft ebenfalls vier Wochen. -/
theorem rekurs_225e :
    rekursfristEnde225e (argKalender .offen) (tagNr 2026 3 2) = tagNr 2026 3 30 ∧
    rekursRechtzeitig225e (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 30) (tagNr 2026 3 30) true = .ja ∧
    rekursRechtzeitig225e (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 31) (tagNr 2026 3 31) true = .nein ∧
    beantwortungsfristEnde225e (argKalender .offen) (tagNr 2026 3 2) = some (tagNr 2026 3 30) := by
  decide +kernel

/-- **Spannung RS0133932:** Ein Antragsteller darf den Rekurs eines anderen Antragstellers nach dem Wortlaut beantworten, nach der Rechtsprechung nicht; die Gesellschaft darf in beiden Sichten. -/
theorem beantwortung_225e :
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .wortlaut .antragsteller .antragsteller false = some .besteht ∧
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .rechtsprechung .antragsteller .antragsteller false = some .ausgeschlossen ∧
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .rechtsprechung .antragsteller .gesellschaft false = some .besteht ∧
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .rechtsprechung .gesellschaft .antragsteller false = some .besteht ∧
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .wortlaut .antragsteller .antragsteller true = some .nichtGeregelt ∧
    beantwortungsberechtigt225e ⟨2026, 12, 25⟩ .wortlaut .antragsteller .dritter false = some .ausgeschlossen := by decide

/-- **Geltung der Fassungen:** am Vortag keine Antwort, am ersten Tag eine (§ 225c ab 2000, § 225d ab 1. Juli 1996, § 225e ab 1. August 2009). -/
theorem geltung_225c :
    (anspruch225c ⟨2000, 1, 1⟩ .ja false).isSome = true ∧
    (antragsberechtigt225c ⟨1999, 12, 31⟩ false .ja false ⟨1, 1, false⟩).isNone = true ∧
    (antragsberechtigt225c ⟨2000, 1, 1⟩ false .ja false ⟨1, 1, false⟩).isSome = true ∧
    (verzichtWirkt225d ⟨1996, 6, 30⟩ .selbst true true).isNone = true ∧
    (verzichtWirkt225d ⟨1996, 7, 1⟩ .selbst true true).isSome = true ∧
    (aussStrGAnwendbar225e ⟨2009, 7, 31⟩ 1).isNone = true ∧ (aussStrGAnwendbar225e ⟨2009, 8, 1⟩ 1).isSome = true ∧
    (bekanntmachungInOrdnung225e ⟨2009, 7, 31⟩ true true).isNone = true ∧ (bekanntmachungInOrdnung225e ⟨2009, 8, 1⟩ true true).isSome = true ∧
    (ermaechtigungsantrag225e ⟨2009, 7, 31⟩ true).isNone = true ∧ (ermaechtigungsantrag225e ⟨2009, 8, 1⟩ true).isSome = true ∧
    (rechtsmittelbefugnis225e ⟨2009, 7, 31⟩ .gesellschaft .rekurs).isNone = true ∧
    (rechtsmittelbefugnis225e ⟨2009, 8, 1⟩ .gesellschaft .rekurs).isSome = true ∧
    (beantwortungsberechtigt225e ⟨2009, 7, 31⟩ .wortlaut .gesellschaft .antragsteller false).isNone = true ∧
    (beantwortungsberechtigt225e ⟨2009, 8, 1⟩ .wortlaut .gesellschaft .antragsteller false).isSome = true := by decide

/-- **Ränder:** §§ 1 und 80 AußStrG sind erfasst, 0 nicht. Am Tag der Bekanntmachung selbst wird geantwortet. Beim Rekurs zählt die richtige Adresse für den Postlauf. -/
theorem raender_225e :
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 0 = some .nichtGeregelt ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 1 = some .besteht ∧
    aussStrGAnwendbar225e ⟨2026, 12, 25⟩ 80 = some .besteht ∧
    (antragRechtzeitig225e (argKalender .offen) (kt 2009 8 1) (some (kt 2009 8 1)) none .ja (tagNr 2009 8 1) (tagNr 2009 8 1) true).isSome = true ∧
    (antragRechtzeitig225e (argKalender .offen) (kt 2009 7 31) (some (kt 2009 7 31)) none .ja (tagNr 2009 8 3) (tagNr 2009 8 3) true).isNone = true ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 3 10) (tagNr 2026 3 10) true = some .ja ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 4 15)) .ja (tagNr 2026 5 15) (tagNr 2026 5 19) false = some .nein ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none (some (kt 2026 4 15)) .ja (tagNr 2026 5 15) (tagNr 2026 5 19) true = some .offen ∧
    rekursRechtzeitig225e (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 30) (tagNr 2026 4 2) true = .offen ∧
    rekursRechtzeitig225e (argKalender .offen) (tagNr 2026 3 2) (tagNr 2026 3 30) (tagNr 2026 4 2) false = .nein := by
  decide +kernel

/-- Frühjahr 2020: Beginn am 2. März, der Monat endet mit den 40 Tagen am 12. Mai. -/
example :
    rechtzeitig225e (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨⟨2020, 3, 2⟩, by decide⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 12) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 12) true = some .ja ∧
    rechtzeitig225e (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨⟨2020, 3, 2⟩, by decide⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 13) (AustrianLawLean.AVG.Fristen.tagNr 2020 5 13) true = some .nein := by decide +kernel

end AustrianLawLean.AktG.Ueberpruefung225c
