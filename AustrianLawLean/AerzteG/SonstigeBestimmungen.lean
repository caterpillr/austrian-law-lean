import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Ausbildungsstellen, Gemeindeärzte, Gebührenbefreiung (§§ 196 bis 198, 200 bis 203)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 196 (`NOR40260713`) (Grundsatzbestimmung), § 197 (`NOR40150174`), § 198 (`NOR12142836`), § 200 (`NOR12142838`),
§ 201 (`NOR12142839`), § 202 (`NOR12142840`),
§ 203 (`NOR12142841`). § 199 steht in `Strafbestimmungen`, § 204 ebenso.

Zitate:
* **§ 197 Abs 1:** „Distrikts-, Gemeinde-, Kreis- und Sprengelärzte sind verpflichtet, als nichtamtliche Sachverständige
  Untersuchungen zwecks Ausstellung einer Bescheinigung gemäß § 8 Unterbringungsgesetz, BGBl. Nr. 155/1990, vorzunehmen, wenn
  hiefür ein anderer im öffentlichen Sanitätsdienst stehender Arzt oder ein Polizeiarzt nicht zur Verfügung steht.“
* **§ 197 Abs 3 Satz 1:** „Der Anspruch nach Abs. 2 ist binnen sechs Monaten mündlich oder schriftlich bei der
  Bezirksverwaltungsbehörde geltend zu machen, in deren örtlichen Zuständigkeitsbereich die Untersuchung zur Ausstellung einer
  Bescheinigung gemäß § 8 des Unterbringungsgesetzes erfolgte.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze): Justiz kein Treffer. Nur Rechtssatz gelesen:
* **VwGH 2004/11/0032** (2007-04-24, `ECLI:AT:VWGH:2007:2004110032.X02`): Verpflichtet und entschädigt sind nur Distrikts-,
  Gemeinde-, Kreis- und Sprengelärzte; wer nur deren Aufgaben wahrnimmt, hat keinen Anspruch.

## Spannungen

### Ermächtigte Ärzte nach dem heutigen § 8 UbG

**Art:** Wortlaut. **Wortlaut:** § 197 Abs 1 verpflichtet die Gemeindeärzte, wenn kein Sanitätsdienst- oder Polizeiarzt zur
Verfügung steht; § 8 Abs 1 UbG (`UbG/Aufnahme`) kennt daneben vom Landeshauptmann ermächtigte Ärzte, die § 197 nicht erwähnt.
**Modell:** `gemeindearztMussUntersuchen` rechnet den Wortlaut des § 197.

### Beginn der Sechsmonatsfrist

**Art:** Wortlaut. **Wortlaut:** § 197 Abs 3 nennt eine Frist von sechs Monaten, aber kein Ereignis, mit dem sie beginnt.
**Modell:** `anspruchRechtzeitig` bejaht nur, wenn selbst der frühestmögliche Beginn (die Untersuchung) die Frist wahrt.

## Annahmen

* Die sechs Monate werden bis zum gleich bezeichneten Tag gerechnet; ein Wochenende verschiebt nicht (offen ist es ohnehin
  nach Fristablauf).

## Nicht modelliert

* `@nicht-modelliert 10011138/p197/abs3/satz2: Auszahlung kostenfrei`
* `@nicht-modelliert 10011138/p197/abs3/satz3: Anmerkung des RIS`
* `@nicht-modelliert 10011138/p198/t1: Frist zur Erlassung der Ausführungsgesetze zu § 196`
* `@nicht-modelliert 10011138/p201/t1/satz1: Geschlechtsneutralität der Bezeichnungen`
* `@nicht-modelliert 10011138/p201/t1/satz2: Verwendung der geschlechtsspezifischen Form`
* `@nicht-modelliert 10011138/p202/t1: Anpassung von Verweisen auf das ÄrzteG 1984`
* `@nicht-modelliert 10011138/p203/t1: dynamische Verweise auf andere Bundesgesetze und EU-Rechtsakte`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 196, 197, 200 ÄrzteG (Ausbildungsstellen, Gemeindearzt nach dem UbG, Gebührenbefreiung), VwGH 2004/11/0032 | `aerzteg_gemeindearzt_nur_nachrangig`, `aerzteg_gemeindearzt_87_euro`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.SonstigeBestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p196/t1
    § 196 (Grundsatzbestimmung): Die Länder müssen den Trägern die Vorsorge für Ausbildungsstellen auferlegen; unmittelbar aus
    § 196 ist der Träger nicht verpflichtet. Ergebnis: Ist er verpflichtet? -/
def traegerVerpflichtet (ueberLandesfondsAbgerechnet ausfuehrungsgesetzSiehtVor : Bool) : Wertung :=
  if !ueberLandesfondsAbgerechnet then .offen else .ofBool ausfuehrungsgesetzSiehtVor

/-! ## Gemeindearzt und Unterbringung (§ 197) -/

/-- Welcher Arzt. -/
inductive Gemeindearzt where
  /-- Distrikts-, Gemeinde-, Kreis- oder Sprengelarzt. -/
  | gemeindeSprengelKreisDistrikt
  /-- Ein anderer Arzt, auch wenn er deren Aufgaben wahrnimmt. -/
  | andererArzt
  deriving DecidableEq, Repr

/-- @key 10011138/p197/abs1
    § 197 Abs 1: Muss der Arzt nach § 8 UbG untersuchen? Nur Gemeindeärzte, und nur wenn kein anderer Sanitätsdienstarzt und
    kein Polizeiarzt zur Verfügung steht. -/
def gemeindearztMussUntersuchen (a : Gemeindearzt) (anderAmtsarztOderPolizeiarztVerfuegbar : Bool) : Wertung :=
  match a with
  | .andererArzt => .offen
  | .gemeindeSprengelKreisDistrikt => if anderAmtsarztOderPolizeiarztVerfuegbar then .nein else .ja

/-- Pauschale Abgeltung in Cent. -/
def pauschale : Nat := 8700

/-- @key 10011138/p197/abs2
    § 197 Abs 2: Wer nach Abs 1 herangezogen wird, erhält 87 Euro und allenfalls die Kilometervergütung der
    Reisegebührenvorschrift (`kfzVerguetung`, Cent; 0 ohne eigenes Fahrzeug). Nur Gemeindeärzte (VwGH 2004/11/0032); andere Ärzte
    bekommen nach § 197 nichts, über ein Entgelt aus anderem Grund sagt die Stelle nichts. -/
def abgeltung (a : Gemeindearzt) (herangezogen : Bool) (kfzVerguetung : Nat) : Option Nat :=
  match a with
  | .andererArzt => some 0
  | .gemeindeSprengelKreisDistrikt => if herangezogen then some (pauschale + kfzVerguetung) else none

/-- @key 10011138/p197/abs3/satz1
    § 197 Abs 3: Gemeindeärzte machen den Anspruch binnen sechs Monaten bei der Bezirksverwaltungsbehörde des
    Untersuchungsorts geltend. Der Satz nennt weder den Fristbeginn noch die Folge der Versäumung: Wir rechnen ab der
    Untersuchung; innerhalb dieser Zeit `ja`, sonst `offen`. -/
def anspruchRechtzeitig (untersuchung geltendMachung : Datum) : Wertung :=
  if Datum.lt geltendMachung untersuchung then .offen
  else if Datum.le geltendMachung (untersuchung.plusMonate 6) then .ja else .offen

/-! ## Gebühren (§ 200) -/

/-- @key 10011138/p200/t1
    § 200: Der Schriftwechsel der Ärztekammern, der Österreichischen Ärztekammer und ihrer Organe mit Behörden und Ämtern ist
    von Stempel- und Rechtsgebühren befreit; für anderen Schriftwechsel sagt die Stelle nichts. -/
def gebuehrenfrei (vonKammerOderOrgan mitBehoerde : Bool) : Wertung := if vonKammerOderOrgan && mitBehoerde then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Nur der Gemeindearzt muss, und nur wenn weder Amts- noch Polizeiarzt da ist. -/
theorem aerzteg_gemeindearzt_nur_nachrangig :
    gemeindearztMussUntersuchen .gemeindeSprengelKreisDistrikt false = .ja ∧
    gemeindearztMussUntersuchen .gemeindeSprengelKreisDistrikt true = .nein ∧
    gemeindearztMussUntersuchen .andererArzt false = .offen := by decide

/-- 87 Euro plus Kilometervergütung, nur für den Gemeindearzt. -/
theorem aerzteg_gemeindearzt_87_euro :
    abgeltung .gemeindeSprengelKreisDistrikt true 0 = some 8700 ∧
    abgeltung .gemeindeSprengelKreisDistrikt true 500 = some 9200 ∧ abgeltung .andererArzt true 500 = some 0 ∧
    abgeltung .gemeindeSprengelKreisDistrikt false 500 = none := by decide

example : traegerVerpflichtet true true = .ja ∧ traegerVerpflichtet true false = .nein ∧ traegerVerpflichtet false true = .offen := by
  decide
example : anspruchRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ = .ja ∧ anspruchRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ = .offen ∧
    anspruchRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen ∧ anspruchRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja := by
  decide +kernel
example : gebuehrenfrei true true = .ja ∧ gebuehrenfrei false true = .offen ∧ gebuehrenfrei true false = .offen := by decide

end AustrianLawLean.AerzteG.SonstigeBestimmungen
