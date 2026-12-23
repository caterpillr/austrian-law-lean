import AustrianLawLean.BAO.Fristen
import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Steuerschuld

/-!
# Grunderwerbsteuer: Rückgängigmachung und Herabsetzung (§ 17 GrEStG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 17
(`NOR40105821`, im RIS seit 18. 6. 2009). Zum Vergleich gelesen: die Fassung von 1994 (`NOR12054036`).

Zitate:
* **§ 17 Abs 1 GrEStG:** „Die Steuer wird auf Antrag nicht festgesetzt, 1. wenn der Erwerbsvorgang innerhalb von drei Jahren seit der Entstehung der Steuerschuld durch Vereinbarung, durch Ausübung eines vorbehaltenen Rücktrittsrechtes oder eines Wiederkaufsrechtes rückgängig gemacht wird, 2. wenn der Erwerbsvorgang auf Grund eines Rechtsanspruches rückgängig gemacht wird, weil die Vertragsbestimmungen nicht erfüllt werden, 3. wenn das Rechtsgeschäft, das den Anspruch auf Übereignung begründen sollte, ungültig ist und das wirtschaftliche Ergebnis des ungültigen Rechtsgeschäftes beseitigt wird, 4. wenn das geschenkte Grundstück aufgrund eines Rechtsanspruches herausgegeben werden musste oder ein von Todes wegen erworbenes Grundstück herausgegeben werden musste und dieses beim Empfänger einen Erwerb von Todes wegen darstellt.“
* **§ 17 Abs 2 GrEStG:** „Ist zur Durchführung einer Rückgängigmachung zwischen dem seinerzeitigen Veräußerer und dem seinerzeitigen Erwerber ein Rechtsvorgang erforderlich, der selbst einen Erwerbsvorgang nach § 1 darstellt, so gelten die Bestimmungen des Abs. 1 Z 1, 2 und 4. sinngemäß.“
* **§ 17 Abs 3 GrEStG:** „Wird die Gegenleistung für das Grundstück herabgesetzt, so wird die Steuer auf Antrag der Herabsetzung entsprechend festgesetzt, 1. wenn die Herabsetzung innerhalb von drei Jahren seit der Entstehung der Steuerschuld stattfindet, 2. wenn die Herabsetzung (Minderung) auf Grund der §§ 932 und 933 des Allgemeinen Bürgerlichen Gesetzbuches vollzogen wird.“
* **§ 17 Abs 4 GrEStG:** „Ist in den Fällen der Abs. 1 bis 3 die Steuer bereits festgesetzt, so ist auf Antrag die Festsetzung entsprechend abzuändern. Bei Selbstberechnung ist in den Fällen der Abs. 1 bis 3 die Steuer entsprechend festzusetzen oder ein Bescheid zu erlassen, wonach die Steuer nicht festgesetzt wird.“
* **§ 17 Abs 5 GrEStG:** „Anträge nach Abs. 1 bis 4 sind bis zum Ablauf des fünften Kalenderjahres zu stellen, das auf das Jahr folgt, in dem das den Anspruch auf Nichtfestsetzung oder Abänderung der Steuer begründende Ereignis eingetreten ist. Die Frist endet keinesfalls jedoch vor Ablauf eines Jahres nach Wirksamwerden der Festsetzung.“
* **§ 11 Abs 1 Satz 3 GrEStG** (`NOR40254516`)**:** „Die Anwendung des § 17 ist von der Selbstberechnung ausgenommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §17“ (94 Treffer, alle geholt, nicht alle gelesen), VfGH (0), OGH aus der Vorbereitung (§ 17: 3 Treffer, RS0038509,
RS0060919, RS0060965, keiner zur Rückgängigmachung). Entscheidungstexte nicht geprüft.
* **Verfügungsmacht (ECLI:AT:VWGH:2026:RA2025160028.L01):** »Nach ständiger Judikatur des VwGH setzt das Rückgängigmachen eines Kaufvertrages iSd § 17 Abs 1 Z 1 GrEStG 1987 voraus, dass der ursprüngliche Verkäufer jene Verfügungsmacht wiedererlangt, die er vor dem Vertragsabschluss hatte. Das ist aber unter anderem dann nicht der Fall, wenn ein Vertrag nur zu dem Zweck aufgehoben wird, das Grundstück an einen im Voraus bestimmten neuen Käufer zu veräußern.«
* **Steuerschuld muss entstanden sein (ECLI:AT:VWGH:2021:RA2018160128.L02):** »setzen die Vorschriften des § 17 GrEStG 1987 über die Nichtfestsetzung oder Abänderung der Steuer voraus, dass die Steuerschuld bereits nach § 8 GrEStG 1987 entstanden ist.«
* **Dieselben Parteien bei der Vereinbarung (ECLI:AT:VWGH:1998:1998160115.X03):** »Eine Parteienvereinbarung nach § 17 Abs 1 Z 1 GrEStG 1987 muß zwischen denselben Vertragsparteien abgeschlossen werden, zwischen denen der seinerzeitige Erwerbsvorgang vereinbart wurde«.
* **Nicht bei Z 2 (ECLI:AT:VWGH:2011:2011160001.X04):** »Dem Wortlaut des § 17 Abs. 1 Z. 2 GrEStG 1987 ist nicht zu entnehmen, dass die Rückgängigmachung des Erwerbsvorganges zwischen dem seinerzeitigen Veräußerer und dem seinerzeitigen Erwerber erfolgen müsste.«
* **Einvernehmliche Aufhebung ist nicht Z 3 (ECLI:AT:VWGH:2001:2001160489.X01).**
* **Z 1 auch bei Schenkungen (ECLI:AT:VWGH:2016:RO2016160015.J01):** »Dem Gesetzeswortlaut ist nicht zu entnehmen, dass auf Schenkungen (oder Erwerbe von Todes wegen) ausschließlich § 17 Abs. 1 Z 4 anwendbar sein soll.«
* **Kein gesetzliches Rücktrittsrecht nach § 21 KO (ECLI:AT:VWGH:2008:2007160143.X01):** »bleibt für die Anwendung des gesetzlich geregelten Rücktrittsrechtes gemäß § 21 KO als Grund für die Nichtfestsetzung der Grunderwerbsteuer kein Raum«; `Mittel` kennt nur Vereinbarung, vorbehaltenen Rücktritt und Wiederkaufsrecht.
* **Ereignis ist die tatsächliche Rückgängigmachung (ECLI:AT:VWGH:2001:2000160085.X02):** »Der Anspruch auf Rückerstattung der Steuer entsteht nicht schon mit der rechtlichen Möglichkeit, die Auflösung der Verträge zu verlangen, sondern erst mit der tatsächlichen Rückgängigmachung der Verträge«.

## Spannungen

**Wortlautfragen:**
* Abs 1 Z 4: Ob »und dieses beim Empfänger einen Erwerb von Todes wegen darstellt« auch die Schenkung einschränkt, sagt der Satzbau nicht sicher. `grundZ4` rechnet beide Lesarten und bleibt offen, wo sie auseinanderfallen.
* Abs 3: Die zwei Ziffern stehen ohne »oder«; gelesen als Alternativen.
* Abs 2 nennt Z 1, 2 und 4, nicht Z 3; für den Rückerwerb nach Z 3 bleibt `rueckerwerb` ohne Antwort.

## Befunde

* **Ohne entstandene Schuld keine Nichtfestsetzung nach § 17 (`ohne_schuld_nicht`).**
* **Die Dreijahresfrist gilt nur für Z 1 und Abs 3 Z 1 (`frist_nur_bei_z1_und_abs3`).**
* **Weiterverkauf an einen vorbestimmten Käufer ist kein Rückgängigmachen (`nur_weiterverkauf_nicht`).**
* **Antragsfrist: nie vor dem fünften Folgejahr und nie vor einem Jahr nach der Festsetzung (`antragsfrist_mindestens`, `grestg_antragsfrist_beispiele`).**

**Annahmen:** Der Kalender ist Eingabe; § 108 Abs 3 BAO wird auf die Antragsfrist angewendet. Liegt ein Ereignis nach dem Ablauf der drei Jahre, aber nicht nach dem nächsten
freien Tag, bleibt das Ergebnis offen. Ereignisse vor dem 1. Jänner 1994 und bei Z 4 und Abs 2 vor dem 18. Juni 2009 bleiben offen (älteste gelesene Fassungen).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, die bei der Review-Behebung geänderten Definitionen (`innerhalbDreiJahren`): 9 gültige Mutanten, alle getötet.

## Nicht modelliert

* Ob eine Rückgängigmachung wirtschaftlich gelingt, entscheidet die Behörde; hier nur die Eingaben (`Wertung`).
* §§ 932 und 933 ABGB: ob eine Minderung vorliegt, ist Eingabe.
* Verzinsung und Rückzahlung der Steuer (BAO).
* Werterhöhende Aufwendungen am rückerworbenen Grundstück: Ihr Ersatz bleibt steuerpflichtig (VwGH 98/16/0115, ECLI:AT:VWGH:1998:1998160115.X01: »Für den Ersatz der werterhöhenden Aufwendungen am Grundstück kann also die Steuerfreiheit nicht gewährt werden«).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 GrEStG (Rückgängigmachung, Herabsetzung, Antragsfrist), VwGH Ra 2025/16/0028 und Ra 2018/16/0128 | `ohne_schuld_nicht`, `nur_weiterverkauf_nicht`, `frist_nur_bei_z1_und_abs3`, `antragsfrist_mindestens`, `grestg_antragsfrist_beispiele`

namespace AustrianLawLean.GrEStG.Rueckabwicklung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.GrEStG.Steuerschuld (Entstehung)

private def abStand (ab d : Datum) (w : Wertung) : Wertung := if Datum.lt d ab then .offen else w

/-- § 17 Abs 1 Z 1 und Abs 3 Z 1: Liegt das Ereignis innerhalb von drei Jahren seit der Entstehung der Steuerschuld? Der letzte Tag zählt; zwischen ihm
    und dem nächsten nicht freien Tag (§ 108 Abs 3 BAO) bleibt es offen. -/
def innerhalbDreiJahren (k : Kalender) (schuld ereignis : Datum) : Wertung :=
  let ende := Datum.plusJahre schuld 3
  if Datum.le ereignis ende then .ja
  else if ereignis.toTag ≤ BAO.Fristen.fristEnde k (.tage 0) ende then .offen
  else .nein

/-- VwGH Ra 2025/16/0028: Rückgängig gemacht ist der Vertrag, wenn der Verkäufer die Verfügungsmacht wiedererlangt, die er vorher hatte; wird er nur
    aufgehoben, um an einen im Voraus bestimmten neuen Käufer zu veräußern, nicht.
    @key 10004531/p17/abs1/z1 -/
def rueckgaengig (verfuegungsmachtZurueck nurZumWeiterverkaufAnBestimmten : Wertung) : Wertung :=
  Wertung.und verfuegungsmachtZurueck (Wertung.nicht nurZumWeiterverkaufAnBestimmten)

/-- Befund: Die Aufhebung zum Weiterverkauf an einen vorbestimmten Käufer genügt nicht. -/
theorem nur_weiterverkauf_nicht :
    rueckgaengig .ja .ja = .nein ∧ rueckgaengig .ja .nein = .ja ∧ rueckgaengig .nein .nein = .nein ∧
    rueckgaengig .ja .offen = .offen := by
  decide

/-- Wodurch der Vorgang rückgängig gemacht wird (Z 1). -/
inductive Mittel where
  /-- Vereinbarung; die Angabe: zwischen den Parteien des seinerzeitigen Vorgangs. -/
  | vereinbarung (dieselbenParteien : Bool)
  | vorbehaltenerRuecktritt
  | wiederkaufsrecht
  deriving DecidableEq, Repr

/-- Welcher Fall des § 17 Abs 1 geltend gemacht wird. -/
inductive Grund where
  | z1 (mittel : Mittel) (rueckgaengig : Wertung)
  | z2 (rechtsanspruch nichterfuellung rueckgaengig : Wertung)
  | z3 (ungueltig ergebnisBeseitigt : Wertung)
  /-- Z 4, geschenktes Grundstück; `empfaengerVonTodesWegen` meint den Nachsatz. -/
  | z4Schenkung (herausgabeAufRechtsanspruch empfaengerVonTodesWegen : Wertung)
  /-- Z 4, von Todes wegen erworbenes Grundstück. -/
  | z4VonTodesWegen (herausgabeMuss empfaengerVonTodesWegen : Wertung)
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Z 4, Schenkung: Lesart 1 lässt den Rechtsanspruch genügen, Lesart 2 verlangt auch den Nachsatz; gleich, sonst offen.
    @key 10004531/p17/abs1/z4 -/
def grundZ4 (anspruch empfaengerTodesWegen : Wertung) : Wertung :=
  if anspruch = Wertung.und anspruch empfaengerTodesWegen then anspruch else .offen

/-- Der Tatbestand des Abs 1 für ein Ereignis; die Steuerschuld muss entstanden sein (VwGH Ra 2018/16/0128).
    @key 10004531/p17/abs1/satz1, 10004531/p17/abs1/z2, 10004531/p17/abs1/z3 -/
def nichtfestsetzung (k : Kalender) (e : Entstehung) (g : Grund) (ereignis : Datum) : Wertung :=
  match e with
  | .nochNicht => .nein
  | .offen => .offen
  | .am schuld =>
    let w := match g with
      | .z1 m r => Wertung.und (match m with
          | .vereinbarung p => Wertung.ofBool p
          | .vorbehaltenerRuecktritt => .ja
          | .wiederkaufsrecht => .ja) (Wertung.und r (innerhalbDreiJahren k schuld ereignis))
      | .z2 a n r => Wertung.und a (Wertung.und n r)
      | .z3 u b => Wertung.und u b
      | .z4Schenkung a t => abStand ⟨2009, 6, 18⟩ ereignis (grundZ4 a t)
      | .z4VonTodesWegen m t => abStand ⟨2009, 6, 18⟩ ereignis (Wertung.und m t)
    abStand ⟨1994, 1, 1⟩ ereignis w

/-- Befund: Ohne entstandene Steuerschuld greift § 17 nicht, egal welcher Grund. -/
theorem ohne_schuld_nicht (k : Kalender) (g : Grund) (d : Datum) : nichtfestsetzung k .nochNicht g d = .nein := rfl

/-- Befund: Die Dreijahresfrist trifft Z 1, nicht Z 2 und Z 3. Grenzen: Schuld 2. März 2026, Vereinbarung am 2. März 2029 (letzter Tag) und am 5. März 2029. -/
theorem frist_nur_bei_z1_und_abs3 :
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung true) .ja) ⟨2029, 3, 2⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung true) .ja) ⟨2029, 3, 5⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .ja .ja) ⟨2040, 1, 1⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z3 .ja .ja) ⟨2040, 1, 1⟩ = .ja := by
  decide

/-- Befund: Vereinbarung nur zwischen denselben Parteien; Z 4 bei der Schenkung ist ohne den Nachsatz offen, vor Juni 2009 ebenfalls. -/
theorem grestg_grund_beispiele :
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 (.vereinbarung false) .ja) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 .wiederkaufsrecht .ja) ⟨2026, 4, 1⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z4Schenkung .ja .nein) ⟨2027, 1, 1⟩ = .offen ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z4Schenkung .ja .ja) ⟨2027, 1, 1⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2008, 1, 1⟩) (.z4Schenkung .ja .ja) ⟨2008, 2, 1⟩ = .offen ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z4VonTodesWegen .ja .nein) ⟨2027, 1, 1⟩ = .nein := by
  decide

/-- § 17 Abs 2: Befreit ein dafür nötiger Rückerwerb (selbst ein Erwerbsvorgang nach § 1)? Nur zwischen den seinerzeitigen Parteien und für Z 1, 2 und 4; `none`:
    nicht geregelt (auch für Z 3).
    @key 10004531/p17/abs2 -/
def rueckerwerb (k : Kalender) (e : Entstehung) (g : Grund) (ereignis : Datum) (zwischenDenSeinerzeitigen : Bool) : Option Wertung :=
  if !zwischenDenSeinerzeitigen then none
  else match g with
    | .z3 _ _ => none
    | _ => some (abStand ⟨2009, 6, 18⟩ ereignis (nichtfestsetzung k e g ereignis))

/-- Befund: Z 3 nennt Abs 2 nicht; dort gibt es keine Antwort. -/
theorem rueckerwerb_beispiele :
    rueckerwerb kalender2026 (.am ⟨2026, 3, 2⟩) (.z3 .ja .ja) ⟨2026, 4, 1⟩ true = none ∧
    rueckerwerb kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .ja .ja) ⟨2026, 4, 1⟩ false = none ∧
    rueckerwerb kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .ja .ja) ⟨2026, 4, 1⟩ true = some .ja := by
  decide

/-! ## Herabsetzung der Gegenleistung (Abs 3) -/

/-- § 17 Abs 3: Ist die Steuer der herabgesetzten Gegenleistung entsprechend festzusetzen? Innerhalb von drei Jahren oder bei Minderung nach §§ 932 und
    933 ABGB; die Steuerschuld muss entstanden sein.
    @key 10004531/p17/abs3/satz1, 10004531/p17/abs3/z1, 10004531/p17/abs3/z2 -/
def herabsetzung (k : Kalender) (e : Entstehung) (minderungGewaehrleistung : Bool) (ereignis : Datum) : Wertung :=
  match e with
  | .nochNicht => .nein
  | .offen => .offen
  | .am schuld => abStand ⟨1994, 1, 1⟩ ereignis (Wertung.oder (Wertung.ofBool minderungGewaehrleistung) (innerhalbDreiJahren k schuld ereignis))

/-- Befund: Nach drei Jahren zählt nur die Gewährleistungsminderung. -/
theorem herabsetzung_beispiele :
    herabsetzung kalender2026 (.am ⟨2026, 3, 2⟩) false ⟨2029, 3, 2⟩ = .ja ∧
    herabsetzung kalender2026 (.am ⟨2026, 3, 2⟩) false ⟨2031, 1, 1⟩ = .nein ∧
    herabsetzung kalender2026 (.am ⟨2026, 3, 2⟩) true ⟨2031, 1, 1⟩ = .ja := by
  decide

/-- Nicht-Leerheit: Sinkt der Kaufpreis (Gegenleistung) unter Fremden von 300 000 auf 280 000 Euro, sinkt die Steuer von 10 500 auf 9 800 Euro
    (`GrEStG/Steuer`). -/
theorem herabgesetzte_steuer :
    Steuer.steuer { gegenleistung := 30000000, grundstueckswert := 25000000, verhaeltnis := .sonstige } = 1050000 ∧
    Steuer.steuer { gegenleistung := 28000000, grundstueckswert := 25000000, verhaeltnis := .sonstige } = 980000 := by
  decide

/-- Jede Voraussetzung der Z 2 und Z 3 ist nötig; der vorbehaltene Rücktritt genügt wie die Vereinbarung; eine offene Entstehung lässt offen. -/
theorem voraussetzungen_noetig :
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .nein .ja .ja) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .nein .ja) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z2 .ja .ja .nein) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z3 .nein .ja) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z3 .ja .nein) ⟨2026, 4, 1⟩ = .nein ∧
    nichtfestsetzung kalender2026 (.am ⟨2026, 3, 2⟩) (.z1 .vorbehaltenerRuecktritt .ja) ⟨2026, 4, 1⟩ = .ja ∧
    nichtfestsetzung kalender2026 .offen (.z3 .ja .ja) ⟨2026, 4, 1⟩ = .offen ∧
    herabsetzung kalender2026 .nochNicht true ⟨2026, 4, 1⟩ = .nein ∧ herabsetzung kalender2026 .offen true ⟨2026, 4, 1⟩ = .offen := by
  decide

/-- Grenztage der gelesenen Fassungen: 1. Jänner 1994 und, für Z 4 und Abs 2, der 18. Juni 2009. -/
theorem fassungsgrenzen17 :
    nichtfestsetzung kalender2026 (.am ⟨1993, 1, 1⟩) (.z3 .ja .ja) ⟨1993, 12, 31⟩ = .offen ∧
    nichtfestsetzung kalender2026 (.am ⟨1993, 1, 1⟩) (.z3 .ja .ja) ⟨1994, 1, 1⟩ = .ja ∧
    herabsetzung kalender2026 (.am ⟨1993, 1, 1⟩) true ⟨1993, 12, 31⟩ = .offen ∧
    herabsetzung kalender2026 (.am ⟨1993, 1, 1⟩) true ⟨1994, 1, 1⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2009, 1, 1⟩) (.z4Schenkung .ja .ja) ⟨2009, 6, 17⟩ = .offen ∧
    nichtfestsetzung kalender2026 (.am ⟨2009, 1, 1⟩) (.z4Schenkung .ja .ja) ⟨2009, 6, 18⟩ = .ja ∧
    nichtfestsetzung kalender2026 (.am ⟨2009, 1, 1⟩) (.z4VonTodesWegen .ja .ja) ⟨2009, 6, 17⟩ = .offen ∧
    nichtfestsetzung kalender2026 (.am ⟨2009, 1, 1⟩) (.z4VonTodesWegen .ja .ja) ⟨2009, 6, 18⟩ = .ja ∧
    rueckerwerb kalender2026 (.am ⟨2009, 1, 1⟩) (.z2 .ja .ja .ja) ⟨2009, 6, 17⟩ true = some .offen ∧
    rueckerwerb kalender2026 (.am ⟨2009, 1, 1⟩) (.z2 .ja .ja .ja) ⟨2009, 6, 18⟩ true = some .ja := by
  decide

/-- Die drei Jahre am Rand: fällt das Ende auf einen freien Tag (2. Mai 2026, Samstag), bleibt der nächste Werktag offen, der Tag danach ist zu spät.
    Ein Ereignis nach dem Ende eines Werktags ist sofort zu spät. -/
theorem drei_jahre_freier_tag :
    innerhalbDreiJahren kalender2026 ⟨2023, 5, 2⟩ ⟨2026, 5, 4⟩ = .offen ∧
    innerhalbDreiJahren kalender2026 ⟨2023, 5, 2⟩ ⟨2026, 5, 5⟩ = .nein ∧
    innerhalbDreiJahren kalender2026 ⟨1996, 3, 1⟩ ⟨1999, 6, 1⟩ = .nein ∧
    innerhalbDreiJahren kalender2026 ⟨1997, 3, 1⟩ ⟨2001, 6, 1⟩ = .nein := by
  decide

/-! ## Erledigung und Antragsfrist (Abs 4 und 5) -/

/-- Stand der Steuer beim Antrag. -/
inductive Stand where
  | nichtFestgesetzt
  | festgesetzt
  | selbstberechnet
  deriving DecidableEq, Repr

/-- Wie die Behörde den Fall erledigt. -/
inductive Erledigung where
  | nichtfestsetzung
  | abaenderung
  /-- Festsetzung entsprechend oder Bescheid, dass nicht festgesetzt wird. -/
  | festsetzungOderBescheid
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 4: Ohne Antrag keine Erledigung (`none`).
    @key 10004531/p17/abs4, 10004531/p11/abs1/satz3 -/
def erledigung (s : Stand) (antrag : Bool) : Option Erledigung :=
  if !antrag then none
  else some (match s with
    | .nichtFestgesetzt => .nichtfestsetzung
    | .festgesetzt => .abaenderung
    | .selbstberechnet => .festsetzungOderBescheid)

/-- Befund: Die Selbstberechnung wendet § 17 nicht an (§ 11 Abs 1 Satz 3); die Behörde setzt fest oder bescheidet. -/
theorem grestg_erledigung_beispiele :
    erledigung .selbstberechnet true = some .festsetzungOderBescheid ∧ erledigung .festgesetzt true = some .abaenderung ∧
    erledigung .nichtFestgesetzt true = some .nichtfestsetzung ∧ erledigung .festgesetzt false = none := by
  decide

/-- Ende des fünften Kalenderjahres nach dem Ereignisjahr, verschoben nach § 108 Abs 3 BAO. -/
def fuenftesJahr (k : Kalender) (ereignis : Datum) : Tag := BAO.Fristen.fristEnde k (.tage 0) ⟨ereignis.jahr + 5, 12, 31⟩

/-- § 17 Abs 5: Letzter Tag für den Antrag; `festsetzungWirksam` ist der Tag des Wirksamwerdens der Festsetzung, `none`, wenn keine vorliegt. Das Ereignis ist die
    tatsächliche Rückgängigmachung (VwGH 2000/16/0085).
    @key 10004531/p17/abs5/satz1, 10004531/p17/abs5/satz2 -/
def antragsfrist (k : Kalender) (ereignis : Datum) (festsetzungWirksam : Option Datum) : Tag :=
  match festsetzungWirksam with
  | none => fuenftesJahr k ereignis
  | some w => max (fuenftesJahr k ereignis) (BAO.Fristen.fristEnde k (.tage 0) (Datum.plusJahre w 1))

/-- Befund: Die Frist endet nie vor dem fünften Folgejahr und, bei Festsetzung, nie vor einem Jahr nach deren Wirksamwerden. -/
theorem antragsfrist_mindestens (k : Kalender) (d w : Datum) :
    fuenftesJahr k d ≤ antragsfrist k d (some w) ∧ BAO.Fristen.fristEnde k (.tage 0) (Datum.plusJahre w 1) ≤ antragsfrist k d (some w) := by
  exact ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Nicht-Leerheit: Ereignis 2026: bis 31. Dezember 2031; eine spät (am 1. März 2031) wirksame Festsetzung verlängert bis 1. März 2032. -/
theorem grestg_antragsfrist_beispiele :
    antragsfrist kalender2026 ⟨2026, 6, 1⟩ none = tagNr 2031 12 31 ∧
    antragsfrist kalender2026 ⟨2026, 6, 1⟩ (some ⟨2027, 1, 4⟩) = tagNr 2031 12 31 ∧
    antragsfrist kalender2026 ⟨2026, 6, 1⟩ (some ⟨2031, 3, 1⟩) = tagNr 2032 3 1 := by
  decide

end AustrianLawLean.GrEStG.Rueckabwicklung
