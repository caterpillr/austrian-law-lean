import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.AktG.Inkrafttreten262
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Aktiengesellschaft: vereinfachte Verschmelzung (§§ 231 und 232 AktG)

Gehört die untergehende Gesellschaft schon fast ganz der übernehmenden, oder ist die Zahl der neuen Aktien klein, muss die Hauptversammlung der übernehmenden
nicht zustimmen. Gehört sie ihr ganz (Tochter auf Mutter), entfallen auch Berichte und Prüfungen.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 231 (`NOR40109390`), § 232 (`NOR40130158`). § 231 gilt seit 1. August 2009, § 232 seit 1. August 2011;
nach § 262 Abs 24 gilt für Verschmelzungen, deren Unterlagen oder Verzicht vor dem 1. August 2011 bereit standen oder wirksam wurden, das bisherige Recht (`NOR12038751`): hier keine Antwort.
Maßgeblich ist dieser Tag, nicht der Tag der Frage: Die Funktionen zu § 232 nehmen als `bereitstellung` den Tag, an dem die Unterlagen bereitgestellt wurden oder der Verzicht darauf wirksam
wurde, und fragen dort `Inkrafttreten262.altesRechtVerschmelzung262_24` (`seit232`).

Zitate:
* **§ 231 AktG:**
  * § 231 Abs 1 Satz 1: „Die Zustimmung der Hauptversammlung der übernehmenden Gesellschaft (§ 221) zur Aufnahme der übertragenden Gesellschaft ist nicht erforderlich,“
  * § 231 Abs 1 Z 1: „wenn sich wenigstens neun Zehntel des Grundkapitals der übertragenden Gesellschaft in der Hand der übernehmenden Gesellschaft befinden, wobei eigene Aktien der übertragenden Gesellschaft oder andere Aktien, die einem anderen für Rechnung der Gesellschaft gehören, vom Grundkapital abzusetzen sind oder“
  * § 231 Abs 1 Z 2: „wenn die zu gewährenden Aktien zehn vom Hundert des Grundkapitals der übernehmenden Gesellschaft nicht übersteigen; wird zur Durchführung der Verschmelzung das Grundkapital der übernehmenden Gesellschaft erhöht, so ist der Berechnung das erhöhte Grundkapital zugrunde zu legen.“
  * § 231 Abs 2: „Verzichtet der Vorstand der übernehmenden Gesellschaft gemäß Abs. 1 auf die Einholung der Zustimmung der Hauptversammlung, so ist für die gemäß § 221a Abs. 1 und 2 bei der übernehmenden Gesellschaft erforderlichen Offenlegungen der Tag maßgebend, für den die Hauptversammlung der übertragenden Gesellschaft einberufen wird.“
  * § 231 Abs 3 Satz 1: „Aktionäre der übernehmenden Gesellschaft, deren Anteile zusammen fünf vom Hundert des Grundkapitals dieser Gesellschaft erreichen, können bis zum Ablauf eines Monats nach der Beschlußfassung der Hauptversammlung der übertragenden Gesellschaft die Einberufung einer Hauptversammlung verlangen, in der über die Zustimmung zu der Verschmelzung beschlossen wird.“
  * § 231 Abs 3 Satz 2: „Die Satzung kann das Recht, die Einberufung der Hauptversammlung zu verlangen, an den Besitz eines geringeren Anteils am Grundkapital knüpfen.“
  * § 231 Abs 3 Satz 3: „In der Veröffentlichung gemäß § 221a Abs. 1 sind die Aktionäre auf dieses Recht hinzuweisen.“
* **§ 232 AktG:**
  * § 232 Abs 1 Satz 1: „Befinden sich alle Aktien einer übertragenden Gesellschaft direkt oder indirekt in der Hand der übernehmenden Gesellschaft, so sind die Angaben über den Umtausch der Aktien (§ 220 Abs. 2 Z 3 und 4), die Verschmelzungsberichte der Vorstände (§§ 220a und 221a Abs. 2 Z 4), die Prüfung der Verschmelzung durch die Verschmelzungsprüfer (§§ 220b und 221a Abs. 2 Z 5) und die Prüfung sowie Berichterstattung durch die Aufsichtsräte (§§ 220c und 221a Abs. 2 Z 6) nicht erforderlich, soweit sie nur die Aufnahme dieser Gesellschaft betreffen.“
  * § 232 Abs 1 Satz 2: „In Bezug auf eine solche Verschmelzung besteht keine Haftung der Mitglieder des Vorstands und des Aufsichtsrats der übertragenden Gesellschaft sowie des Verschmelzungsprüfers gegenüber dieser Gesellschaft und ihrem Aktionär.“
  * § 232 Abs 1a Satz 1: „Bei einer Verschmelzung im Sinn des Abs. 1 ist die Zustimmung der Hauptversammlung der übertragenden Gesellschaft (§ 221) nicht erforderlich.“
  * § 232 Abs 1a Satz 2: „Findet weder in der übertragenden noch in der übernehmenden Gesellschaft eine Hauptversammlung zur Beschlussfassung über den Verschmelzungsvertrag statt, so darf die Eintragung der Verschmelzung gemäß § 225a erst erfolgen, wenn seit der Veröffentlichung oder Bereitstellung nach § 221a Abs. 1, 1a und 2 ein Monat vergangen ist; für den Beginn der Frist nach § 231 Abs. 3 ist der Tag maßgebend, an dem die Unterlagen gemäß § 221a Abs. 2 bereit gestellt werden, im Fall eines Verzichts gemäß Abs. 2 der Tag, an dem der Verzicht wirksam wurde.“
  * § 232 Abs 2: „Die §§ 220a bis 220c und § 221a Abs. 1 bis 3 sind nicht anzuwenden, wenn sämtliche Aktionäre aller beteiligten Gesellschaften schriftlich oder in der Niederschrift zur Hauptversammlung auf die Einhaltung dieser Bestimmungen verzichten.“
  * § 232 Abs 3 Satz 1: „Sofern keine Prüfung durch den Aufsichtsrat (§ 220c) erfolgen soll, hat der Vorstand den Aufsichtsrat unverzüglich über die geplante Verschmelzung zu informieren.“
  * § 232 Abs 3 Satz 2: „Gehören dem Aufsichtsrat gemäß § 110 ArbVG entsandte Mitglieder an, so hat der Vorstand gegebenenfalls auch darüber zu informieren, welche Auswirkungen für die Arbeitnehmer (betreffend Arbeitsplätze, Beschäftigungsbedingungen und Standorte) die Verschmelzung voraussichtlich haben wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), `--gericht Justiz`: ‚AktG §231‘ kein Treffer, ‚AktG §232‘ 1; dazu die Entscheidungstexte zu ‚§ 231 AktG‘ (nicht durchgesehen).

* **OGH RS0131266** (6Ob253/16y, `ECLI:AT:OGH0002:2017:RS0131266`): »Die Bestimmung des § 232 Abs 1a AktG kommt nur zur Anwendung, wenn die Tochter up stream mit ihrer Mutter verschmolzen wird. Auf Side-Stream-Merger kann dies nicht übertragen werden.«
  Entspricht `zustimmungUebertragendeErforderlich232`, das an den Aktien in der Hand der übernehmenden Gesellschaft anknüpft.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 231 Abs 1 Z 1 verlangt neun Zehntel ‚in der Hand‘ der übernehmenden Gesellschaft, § 232 Abs 1 alle Aktien ‚direkt oder indirekt‘. Reichen nur indirekt gehaltene Aktien für die neun Zehntel, ist das Ergebnis `offen`.

## Befunde

* **Neun Zehntel des Kapitals (eigene Aktien abgezogen) oder höchstens zehn Prozent neue Aktien: keine Zustimmung der übernehmenden Hauptversammlung (`zustimmung_231`).**
* **Aktionäre mit fünf Prozent können die Versammlung trotzdem verlangen, binnen eines Monats (`verlangen_231`).**
* **Gehört alles der übernehmenden Gesellschaft, entfallen Berichte, Prüfung und die Haftung gegenüber der untergehenden Gesellschaft und ihrem Aktionär (nicht gegenüber Gläubigern), und sie muss nicht abstimmen (`alleinaktionaer_232`).**
* **Ohne jede Hauptversammlung darf erst nach einem Monat eingetragen werden (`wartefrist_232`).**
* **Verzichten alle Aktionäre aller Gesellschaften, entfallen Bericht, Prüfung und die Offenlegungen der Abs 1 bis 3 des § 221a, nicht Abs 4 bis 6 (`verzicht_232`).**

## Nicht modelliert

* Das Recht vor dem 1. August 2011 (§ 232) und vor dem 1. August 2009 (§ 231), die Offenlegungen nach § 221a selbst (Paket 7a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 231–232 AktG, OGH RS0131266 | `zustimmung_231`, `verlangen_231`, `alleinaktionaer_232`, `wartefrist_232`, `verzicht_232`

namespace AustrianLawLean.AktG.Vereinfacht231

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- Beginn der gelesenen Fassung des § 231. -/
def fassung231 : Datum := ⟨2009, 8, 1⟩
/-- Antwort nur, wenn nicht nach § 262 Abs 24 das alte Recht gilt: `bereitstellung` ist der Tag, an dem die Unterlagen bereitgestellt wurden oder der
    Verzicht darauf wirksam wurde. -/
def seit232 {α : Type} (bereitstellung : Datum) (x : α) : Option α :=
  if Inkrafttreten262.altesRechtVerschmelzung262_24 (some bereitstellung) none = .besteht then none else some x

/-! ## § 231 -/

/-- Die Aktien und das Kapital, auf die § 231 Abs 1 abstellt (Nennbeträge oder Stückzahlen). -/
structure Kapital231 where
  /-- Grundkapital der übertragenden Gesellschaft. -/
  grundkapitalUebertragende : Nat
  /-- Eigene Aktien der übertragenden Gesellschaft. -/
  eigene : Nat
  /-- Aktien, die einem anderen für Rechnung der übertragenden Gesellschaft gehören. -/
  fuerRechnung : Nat
  /-- In der Hand der übernehmenden Gesellschaft. -/
  direkt : Nat
  /-- Zusätzlich nur indirekt in ihrer Hand. -/
  indirekt : Nat
  /-- Zu gewährende Aktien. -/
  zuGewaehren : Nat
  /-- Grundkapital der übernehmenden Gesellschaft nach der Durchführung (bei Erhöhung das erhöhte). -/
  grundkapitalUebernehmende : Nat
  deriving DecidableEq, Repr

/-- Ob die Zustimmung der übernehmenden Hauptversammlung entbehrlich ist. -/
inductive Zustimmung231 where
  /-- Nicht erforderlich. -/
  | entbehrlich
  /-- § 231 befreit nicht (es gilt § 221). -/
  | nichtBefreit
  /-- Offen (indirekte Beteiligung). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 231 Abs 1:** Nicht erforderlich, wenn neun Zehntel des um eigene und für Rechnung gehaltene Aktien bereinigten Grundkapitals der übertragenden in der Hand der übernehmenden sind (Z 1), oder die zu gewährenden Aktien zehn vom Hundert des (erhöhten) Grundkapitals der übernehmenden nicht übersteigen (Z 2).
    * @key 10002070/p231/abs1/satz1
    * @key 10002070/p231/abs1/z1
    * @key 10002070/p231/abs1/z2 -/
def zustimmungUebernehmende231 (tag : Datum) (k : Kapital231) : Option Zustimmung231 :=
  seitTag fassung231 tag
    (let basis := k.grundkapitalUebertragende - k.eigene - k.fuerRechnung
     if 9 * basis ≤ 10 * k.direkt ∨ 10 * k.zuGewaehren ≤ k.grundkapitalUebernehmende then .entbehrlich
     else if 9 * basis ≤ 10 * (k.direkt + k.indirekt) then .offen
     else .nichtBefreit)

/-- Welche Versammlung den Stichtag der Offenlegung bestimmt. -/
inductive Offenlegungstag231 where
  /-- Der Tag, für den die Hauptversammlung der übertragenden Gesellschaft einberufen wird. -/
  | versammlungDerUebertragenden
  /-- Nicht geregelt: es gilt § 221a. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 231 Abs 2:** Verzichtet der Vorstand der übernehmenden auf die Zustimmung, ist für deren Offenlegungen der Tag der übertragenden Versammlung maßgebend.
    * @key 10002070/p231/abs2 -/
def offenlegungstag231 (tag : Datum) (vorstandVerzichtet : Bool) : Option Offenlegungstag231 :=
  seitTag fassung231 tag (if vorstandVerzichtet then .versammlungDerUebertragenden else .nichtGeregelt)

/-- **§ 231 Abs 3 Satz 1 und 2:** Können diese Aktionäre der übernehmenden Gesellschaft die Versammlung verlangen? Zusammen fünf vom Hundert; die Satzung kann eine geringere Schwelle vorsehen (eine höhere wirkt nicht).
    * @key 10002070/p231/abs3/satz1
    * @key 10002070/p231/abs3/satz2 -/
def verlangenBerechtigt231 (tag : Datum) (anteile grundkapital : Nat) (satzungPromille : Option Nat) : Option Ausgang :=
  seitTag fassung231 tag
    (let schwelle := min 50 (satzungPromille.getD 50)
     if schwelle * grundkapital ≤ 1000 * anteile then .besteht else .ausgeschlossen)

/-- **§ 231 Abs 3 Satz 3:** Die Aktionäre sind in der Veröffentlichung (§ 221a Abs 1) auf das Recht hinzuweisen.
    * @key 10002070/p231/abs3/satz3 -/
def hinweisInVeroeffentlichung231 (tag : Datum) (enthalten : Bool) : Option Ausgang :=
  seitTag fassung231 tag (if enthalten then .besteht else .ausgeschlossen)

/-- Womit die Monatsfrist beginnt. -/
inductive Fristbeginn231 where
  /-- Beschlussfassung der Versammlung der übertragenden Gesellschaft. -/
  | beschlussUebertragende
  /-- Ohne jede Versammlung: Bereitstellung der Unterlagen (§ 221a Abs 2). -/
  | bereitstellung
  /-- Ohne jede Versammlung und mit Verzicht (§ 232 Abs 2): Wirksamwerden des Verzichts. -/
  | verzichtWirksam
  deriving DecidableEq, Repr

/-- **§ 231 Abs 3 Satz 1 mit § 232 Abs 1a Satz 2:** Welcher Fristbeginn gilt? Ohne jede Versammlung die Bereitstellung, bei Verzicht dessen Wirksamkeit; sonst der Beschluss der übertragenden Versammlung. `bereitstellung` wie im Kopf; bei altem Recht (vor dem 1. August 2011) `none`.
    * @key 10002070/p232/abs1a/satz2 -/
def fristbeginn231 (bereitstellung : Datum) (keineVersammlung verzichtNach232Abs2 : Bool) : Option Fristbeginn231 :=
  seit232 bereitstellung (if !keineVersammlung then .beschlussUebertragende
    else if verzichtNach232Abs2 then .verzichtWirksam
    else .bereitstellung)

/-- **§ 231 Abs 3 Satz 1:** Wahrt ein Verlangen am Tag `tag` den Monat ab dem maßgebenden Tag (`beginn` ist der Tag, den `fristbeginn231` bezeichnet)? Freie Tage nach § 903 ABGB.
    * @key 10002070/p231/abs3/satz1 -/
def verlangenRechtzeitig231 (k : Fristkalender) (beginn : KalenderTag) (tag : KalenderTag) : Option Wertung :=
  seitTag fassung231 beginn.val ((Regel.zivilrecht.ende k (Datum.plusMonate beginn.val 1).toTag).rechtzeitig tag.val.toTag)

/-! ## § 232 -/

/-- **§ 232 Abs 1 Satz 1:** Sind alle Aktien der übertragenden Gesellschaft direkt oder indirekt in der Hand der übernehmenden? -/
def alleAktien232 (direkt indirekt gesamt : Nat) : Bool := decide (gesamt = direkt + indirekt ∧ 0 < gesamt)

/-- **§ 232 Abs 1 Satz 1:** Angaben über den Umtausch, Berichte und Prüfungen sind nicht erforderlich, ‚soweit‘ sie nur die Aufnahme dieser Gesellschaft betreffen (für alle vier gleich).
    * @key 10002070/p232/abs1/satz1 -/
def erforderlich232 (bereitstellung : Datum) (alle : Bool) (betrifftNurDieseAufnahme : Bool) : Option Ausgang :=
  seit232 bereitstellung (if alle && betrifftNurDieseAufnahme then .ausgeschlossen else .nichtGeregelt)

/-- Wem gegenüber gehaftet würde. -/
inductive Gegenueber232 where
  /-- Die übertragende Gesellschaft. -/
  | gesellschaft
  /-- Ihr Aktionär. -/
  | aktionaer
  /-- Andere, etwa Gläubiger. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 232 Abs 1 Satz 2:** Keine Haftung der Organe der übertragenden Gesellschaft und des Verschmelzungsprüfers gegenüber dieser Gesellschaft und ihrem Aktionär.
    * @key 10002070/p232/abs1/satz2 -/
def haftung232 (bereitstellung : Datum) (alle : Bool) (g : Gegenueber232) : Option Ausgang :=
  seit232 bereitstellung (match g with
    | .andere => .nichtGeregelt
    | _ => if alle then .ausgeschlossen else .nichtGeregelt)

/-- **§ 232 Abs 1a Satz 1:** Bei alleinigem Aktienbesitz ist die Zustimmung der Versammlung der übertragenden Gesellschaft nicht erforderlich.
    * @key 10002070/p232/abs1a/satz1 -/
def zustimmungUebertragendeErforderlich232 (bereitstellung : Datum) (alle : Bool) : Option Ausgang :=
  seit232 bereitstellung (if alle then .ausgeschlossen else .nichtGeregelt)

/-- **§ 232 Abs 1a Satz 2:** Findet in keiner Gesellschaft eine Versammlung statt, darf erst eingetragen werden, wenn seit der Veröffentlichung oder Bereitstellung ein Monat vergangen ist: Ein bloßer Zeitablauf, erster zulässiger Tag ist der Tag nach dem Monatstag.
    * @key 10002070/p232/abs1a/satz2 -/
def eintragungNachWartefrist232 (keineVersammlung : Bool) (veroeffentlichung eintragung : KalenderTag) : Option Ausgang :=
  seit232 veroeffentlichung.val (if !keineVersammlung then .nichtGeregelt
    else if (Datum.plusMonate veroeffentlichung.val 1).toTag < eintragung.val.toTag then .besteht else .ausgeschlossen)

/-- Vorschriften, die ein Verzicht aller Aktionäre ausschaltet. -/
inductive Vorschrift232 where
  /-- §§ 220a bis 220c (Berichte und Prüfungen). -/
  | p220abisc
  /-- § 221a Abs 1 bis 3. -/
  | p221aAbs1bis3
  /-- § 221a Abs 4 bis 6. -/
  | p221aAbs4bis6
  deriving DecidableEq, Repr

/-- **§ 232 Abs 2:** Nicht anzuwenden, wenn sämtliche Aktionäre aller beteiligten Gesellschaften schriftlich oder zur Niederschrift verzichten.
    * @key 10002070/p232/abs2 -/
def anwendbarTrotzVerzicht232 (bereitstellung : Datum) (alleAktionaereAllerGesellschaften schriftlichOderNiederschrift : Bool) (v : Vorschrift232) : Option Ausgang :=
  seit232 bereitstellung (match v with
    | .p221aAbs4bis6 => .nichtGeregelt
    | _ => if alleAktionaereAllerGesellschaften && schriftlichOderNiederschrift then .ausgeschlossen else .nichtGeregelt)

/-- **§ 232 Abs 3 Satz 1:** Ohne Prüfung durch den Aufsichtsrat hat der Vorstand ihn unverzüglich zu informieren.
    * @key 10002070/p232/abs3/satz1 -/
def informationAufsichtsrat232 (bereitstellung : Datum) (aufsichtsratPrueft : Bool) : Option Ausgang :=
  seit232 bereitstellung (if aufsichtsratPrueft then .nichtGeregelt else .besteht)

/-- **§ 232 Abs 3 Satz 2:** Gehören dem Aufsichtsrat nach § 110 ArbVG entsandte Mitglieder an, ist auch über die Auswirkungen auf die Arbeitnehmer zu informieren. ‚Gegebenenfalls‘: wenn solche Auswirkungen zu erwarten sind (Wertung).
    * @key 10002070/p232/abs3/satz2 -/
def arbeitnehmerInfo232 (bereitstellung : Datum) (aufsichtsratPrueft arbvgMitglieder : Bool) (auswirkungen : Wertung) : Option Wertung :=
  seit232 bereitstellung (Wertung.und (Wertung.ofBool (!aufsichtsratPrueft && arbvgMitglieder)) auswirkungen)

/-! ## Sätze -/

/-- **§ 231 Abs 1:** 900 von 1000 genügen, 899 nicht; eigene Aktien zählen nicht (890 von 1000 bei 20 eigenen genügen). Zehn Prozent neue Aktien (100 von 1000) genügen, 101 nicht. Nur indirekt gehaltene Aktien: offen. -/
theorem zustimmung_231 :
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 0, 0, 900, 0, 500, 1000⟩ = some .entbehrlich ∧
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 0, 0, 899, 0, 500, 1000⟩ = some .nichtBefreit ∧
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 10, 10, 882, 0, 500, 1000⟩ = some .entbehrlich ∧
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 0, 0, 0, 0, 100, 1000⟩ = some .entbehrlich ∧
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 0, 0, 0, 0, 101, 1000⟩ = some .nichtBefreit ∧
    zustimmungUebernehmende231 ⟨2026, 12, 25⟩ ⟨1000, 0, 0, 500, 400, 500, 1000⟩ = some .offen ∧
    zustimmungUebernehmende231 ⟨2009, 7, 31⟩ ⟨1000, 0, 0, 900, 0, 500, 1000⟩ = none := by decide

/-- **§ 231 Abs 2 und 3:** Fünf Prozent (50 von 1000); eine geringere Satzungsschwelle wirkt, eine höhere nicht. Offenlegungstag. -/
theorem verlangen_231 :
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 50 1000 none = some .besteht ∧
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 49 1000 none = some .ausgeschlossen ∧
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 20 1000 (some 20) = some .besteht ∧
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 49 1000 (some 100) = some .ausgeschlossen ∧
    offenlegungstag231 ⟨2026, 12, 25⟩ true = some .versammlungDerUebertragenden ∧
    offenlegungstag231 ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    hinweisInVeroeffentlichung231 ⟨2026, 12, 25⟩ false = some .ausgeschlossen ∧
    fristbeginn231 ⟨2026, 12, 25⟩ false true = some .beschlussUebertragende ∧ fristbeginn231 ⟨2026, 12, 25⟩ true false = some .bereitstellung ∧
    fristbeginn231 ⟨2026, 12, 25⟩ true true = some .verzichtWirksam ∧ fristbeginn231 ⟨2011, 7, 31⟩ true true = none := by decide

/-- **§ 231 Abs 3:** Beschluss am 10. März 2026: Verlangen bis 10. April rechtzeitig, am 11. nicht. -/
theorem monatsfrist_231 :
    verlangenRechtzeitig231 (argKalender .offen) (kt 2026 3 10) (kt 2026 4 10) = some .ja ∧
    verlangenRechtzeitig231 (argKalender .offen) (kt 2026 3 10) (kt 2026 4 11) = some .nein ∧
    verlangenRechtzeitig231 (argKalender .offen) (kt 2009 7 31) (kt 2009 8 10) = none := by decide +kernel

/-- **§ 232 Abs 1 und 1a:** Alle Aktien (auch indirekt): Angaben, Berichte, Prüfungen entfallen, soweit sie nur diese Aufnahme betreffen; keine Haftung gegenüber Gesellschaft und Aktionär; keine Versammlung der übertragenden. -/
theorem alleinaktionaer_232 :
    alleAktien232 100 0 100 = true ∧ alleAktien232 60 40 100 = true ∧ alleAktien232 99 0 100 = false ∧ alleAktien232 0 0 0 = false ∧
    erforderlich232 ⟨2026, 12, 25⟩ true true = some .ausgeschlossen ∧
    erforderlich232 ⟨2026, 12, 25⟩ true false = some .nichtGeregelt ∧
    erforderlich232 ⟨2026, 12, 25⟩ false true = some .nichtGeregelt ∧
    haftung232 ⟨2026, 12, 25⟩ true .gesellschaft = some .ausgeschlossen ∧
    haftung232 ⟨2026, 12, 25⟩ true .aktionaer = some .ausgeschlossen ∧
    haftung232 ⟨2026, 12, 25⟩ true .andere = some .nichtGeregelt ∧
    haftung232 ⟨2026, 12, 25⟩ false .gesellschaft = some .nichtGeregelt ∧
    zustimmungUebertragendeErforderlich232 ⟨2026, 12, 25⟩ true = some .ausgeschlossen ∧
    zustimmungUebertragendeErforderlich232 ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    zustimmungUebertragendeErforderlich232 ⟨2011, 7, 31⟩ true = none := by decide

/-- **§ 232 Abs 1a Satz 2:** Veröffentlichung am 10. März: am 10. April noch zu früh, ab 11. April zulässig. -/
theorem wartefrist_232 :
    eintragungNachWartefrist232 true (kt 2026 3 10) (kt 2026 4 10) = some .ausgeschlossen ∧
    eintragungNachWartefrist232 true (kt 2026 3 10) (kt 2026 4 11) = some .besteht ∧
    eintragungNachWartefrist232 false (kt 2026 3 10) (kt 2026 3 11) = some .nichtGeregelt := by decide +kernel

/-- **§ 232 Abs 2 und 3:** Nur alle Aktionäre aller Gesellschaften in der Form; Abs 4 bis 6 des § 221a bleiben; Information des Aufsichtsrats. -/
theorem verzicht_232 :
    anwendbarTrotzVerzicht232 ⟨2026, 12, 25⟩ true true .p220abisc = some .ausgeschlossen ∧
    anwendbarTrotzVerzicht232 ⟨2026, 12, 25⟩ true true .p221aAbs1bis3 = some .ausgeschlossen ∧
    anwendbarTrotzVerzicht232 ⟨2026, 12, 25⟩ true true .p221aAbs4bis6 = some .nichtGeregelt ∧
    anwendbarTrotzVerzicht232 ⟨2026, 12, 25⟩ false true .p220abisc = some .nichtGeregelt ∧
    anwendbarTrotzVerzicht232 ⟨2026, 12, 25⟩ true false .p220abisc = some .nichtGeregelt ∧
    informationAufsichtsrat232 ⟨2026, 12, 25⟩ false = some .besteht ∧
    informationAufsichtsrat232 ⟨2026, 12, 25⟩ true = some .nichtGeregelt ∧
    arbeitnehmerInfo232 ⟨2026, 12, 25⟩ false true .ja = some .ja ∧
    arbeitnehmerInfo232 ⟨2026, 12, 25⟩ false false .ja = some .nein ∧
    arbeitnehmerInfo232 ⟨2026, 12, 25⟩ true true .ja = some .nein ∧
    arbeitnehmerInfo232 ⟨2026, 12, 25⟩ false true .offen = some .offen := by decide

/-- **Geltung der Fassungen:** § 231 ab 1. August 2009, § 232 ab 1. August 2011. -/
theorem geltung_231 :
    (zustimmungUebernehmende231 ⟨2009, 8, 1⟩ ⟨10, 0, 0, 10, 0, 1, 10⟩).isSome = true ∧
    (offenlegungstag231 ⟨2009, 7, 31⟩ true).isNone = true ∧ (offenlegungstag231 ⟨2009, 8, 1⟩ true).isSome = true ∧
    (verlangenBerechtigt231 ⟨2009, 7, 31⟩ 1 1 none).isNone = true ∧ (verlangenBerechtigt231 ⟨2009, 8, 1⟩ 1 1 none).isSome = true ∧
    (hinweisInVeroeffentlichung231 ⟨2009, 7, 31⟩ true).isNone = true ∧ (hinweisInVeroeffentlichung231 ⟨2009, 8, 1⟩ true).isSome = true ∧
    (verlangenRechtzeitig231 (argKalender .offen) (kt 2009 8 1) (kt 2009 8 2)).isSome = true ∧
    (erforderlich232 ⟨2011, 7, 31⟩ true true).isNone = true ∧
    (erforderlich232 ⟨2011, 8, 1⟩ true true).isSome = true ∧
    (haftung232 ⟨2011, 7, 31⟩ true .gesellschaft).isNone = true ∧ (haftung232 ⟨2011, 8, 1⟩ true .gesellschaft).isSome = true ∧
    (zustimmungUebertragendeErforderlich232 ⟨2011, 8, 1⟩ true).isSome = true ∧
    (eintragungNachWartefrist232 true (kt 2011 7 31) (kt 2011 9 9)).isNone = true ∧
    (eintragungNachWartefrist232 true (kt 2011 8 1) (kt 2011 9 9)).isSome = true ∧
    (anwendbarTrotzVerzicht232 ⟨2011, 7, 31⟩ true true .p220abisc).isNone = true ∧
    (anwendbarTrotzVerzicht232 ⟨2011, 8, 1⟩ true true .p220abisc).isSome = true ∧
    (informationAufsichtsrat232 ⟨2011, 7, 31⟩ false).isNone = true ∧ (informationAufsichtsrat232 ⟨2011, 8, 1⟩ false).isSome = true ∧
    (arbeitnehmerInfo232 ⟨2011, 7, 31⟩ false true .ja).isNone = true ∧ (arbeitnehmerInfo232 ⟨2011, 8, 1⟩ false true .ja).isSome = true := by
  decide +kernel

/-- **Ränder:** Die Satzung kann die Schwelle nicht anheben; knapp unter fünf Prozent genügt nicht; eine einzige Aktie kann ‚alle‘ sein. -/
theorem raender_231 :
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 50 1000 (some 100) = some .besteht ∧
    verlangenBerechtigt231 ⟨2026, 12, 25⟩ 49999 1000000 none = some .ausgeschlossen ∧
    alleAktien232 1 0 1 = true := by decide

end AustrianLawLean.AktG.Vereinfacht231
