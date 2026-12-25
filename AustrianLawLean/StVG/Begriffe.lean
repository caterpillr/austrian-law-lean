import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Begriffe, Strafzeit und Reihenfolge mehrerer Strafen (§§ 1, 2 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 1 (`NOR40281181`), seit 1. November 2026,
davor `NOR12028161`, 1. Jänner 1975 bis 31. Oktober 2026, und § 2 (`NOR12037081`).

Die Strafzeit selbst (Monate und Tage, Ende, Entlassung) steht in `StVG.Strafzeit`; dieses Modul regelt nur, was § 1 darüber hinaus bestimmt.

Zitate:
* **§ 1 StVG:**
  * § 1 Satz 1: „Im Sinne dieses Bundesgesetzes ist:“
  * § 1 Z 1: „Strafurteil: jedes Erkenntnis eines Strafgerichtes, mit dem wegen einer den Gerichten zur Aburteilung zugewiesenen strafbaren Handlung eine Freiheitsstrafe verhängt worden ist;“
  * § 1 Z 2: „Verurteilter: jede Person, über die in einem Strafurteil eine Freiheitsstrafe verhängt worden ist;“
  * § 1 Z 3: „Strafgefangener: jeder Verurteilte, an dem eine in einem Strafurteil verhängte Freiheitsstrafe vollzogen wird;“
  * § 1 Z 4: „Untergebrachter: jede Person, an der eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme vollzogen wird;“
  * § 1 Z 5 Satz 1: „Strafzeit: die Zeit, die der Verurteilte auf Grund eines Strafurteiles oder mehrerer unmittelbar nacheinander zu vollziehender Strafurteile ( … Strafblock … – § 46 Abs. 5 StGB) in Strafhaft zu verbringen hat.“
  * § 1 Z 5 Satz 2: „Als Strafhaft ist jede dem Vollzug eines Strafurteiles dienende Haft anzusehen.“
  * § 1 Z 5 Satz 3: „Übersteigt eine auf die Strafe anzurechnende Zeit einen Monat, so ist sie in Monaten, Tagen und Stunden, sonst in Tagen oder Stunden anzurechnen.“
  * § 1 Z 5 Satz 4: „Soweit Bruchteile von Jahren, Monaten oder Wochen der Strafzeit zu bilden sind, die keine ganzen Jahre, Monate oder Wochen ergeben, ist ein Jahr zwölf Monaten, ein Monat dreißig Tagen und eine Woche sieben Tagen gleichzusetzen.“
  * § 1 Z 5 Satz 5: „Für den Vollzug mehrerer Freiheitsstrafen gilt, dass eine Freiheitsstrafe stets vor einer Ersatzfreiheitsstrafe, im Übrigen jedoch die Strafen nach der Reihenfolge des Einlangens der Strafvollzugsanordnungen in der Anstalt zu vollziehen sind.“
  * § 1 Z 5 Satz 6: „Bei gleichzeitigem Einlangen mehrerer Strafvollzugsanordnungen ist zunächst jene Freiheitsstrafe zu vollziehen, deren Ausspruch am längsten rechtskräftig ist.“
  * § 1 Z 5 Satz 7: „Soweit jedoch die Voraussetzungen für die Erwirkung einer Strafvollstreckung durch das Ausland vorliegen oder voraussichtlich vorliegen werden, sind stets kürzere Freiheitsstrafen vor längeren zu vollziehen.“
  * § 1 Z 5 Satz 8: „Der bereits begonnene Vollzug einer längeren Freiheitsstrafe ist in diesem Fall zu unterbrechen, die kürzere Freiheitsstrafe zu vollziehen und anschließend der Vollzug der längeren wieder fortzusetzen.“
* **§ 2 StVG:**
  * § 2: „Für den Jugendstrafvollzug und für den Vollzug der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen an Jugendlichen gilt dieses Bundesgesetz nur insoweit, als das Jugendgerichtsgesetz 1988 nicht etwas anderes bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §1"` (14 Treffer) und `"StVG §2"` (keine Treffer).

* **RS0087254 (OGH):** »Aus dem § 1 Z 4 StVG ergibt sich nicht, dass auf Grund mehrerer Urteile nacheinander zu vollziehende gleichartige Freiheitsstrafen eine
  einheitliche Strafzeit darstellen.« Das steht neben RS0087290 (Zusammenrechnung mehrerer Strafen für die Wahl der Anstalt nach § 9, siehe `StVG.Anstalten`):
  Ob zusammengerechnet wird, hängt von der Frage ab, für die man die Strafzeit braucht. Die Zusammenrechnung nach § 1 Z 5 Satz 1 betrifft nur Strafurteile, die
  unmittelbar nacheinander zu vollziehen sind.
* **RS0087337 (OGH):** Haft nach Rechtskraft des Urteils zählt zur Strafhaft; **RS0087344:** Untersuchungshaft vor Rechtskraft nicht.
* **RS0087272, RS0087280 und RS0087284 (OGH 9 Os 53/72):** Sie betreffen geflohene Strafgefangene: Auch die ausländische Auslieferungshaft eines im Inland Entwichenen ist Strafhaft, und die Haft von der Festnahme bis
  zur Wiedereinlieferung in die zuständige Anstalt ist Strafhaft. Das Modell bildet die Fälle in `Haftlage` ab.
* **RS0087340 (OGH 9Os110/76, zur früheren Fassung des § 46 StGB):** kürzeste zu messende Strafzeit ist eine Stunde; das Modell rechnet in ganzen Tagen
  und gibt bei einem Bruchteil, der keine ganze Zahl von Tagen ergibt, nichts aus (`bruchteil`).
* **RS0128144 (OGH, zu § 133a StVG):** betrifft die Anrechnung beim vorläufigen Absehen; siehe `StVG.BedingteEntlassung`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Frühere Fassung.** Bis 31. Oktober 2026 stand in § 1 Z 5 nichts über die Reihenfolge (die früheren vier Sätze enden bei den Bruchteilen); `reihung` sagt für solche Tage „keine Regel in § 1“, nicht, dass es keine Reihenfolge gab.
* **Reihenfolge und Zusammenrechnung.** § 1 Z 5 Satz 5 ordnet den Vollzug „nach der Reihenfolge des Einlangens“ der Vollzugsanordnungen; die Grenzfälle gleichen Einlangens und gleicher Rechtskraft regelt das Gesetz nicht (`stvgReihungGleichzeitigUndGleichRechtskraeftigNichtGeregelt`).

## Befunde

* **Eine Freiheitsstrafe geht immer vor einer Ersatzfreiheitsstrafe (`stvgFreiheitsstrafeVorErsatzfreiheitsstrafe`):** auch wenn die Vollzugsanordnung
  zur Ersatzfreiheitsstrafe zuerst einlangte.
* **Jeder Strafgefangene ist Verurteilter (`stvgStrafgefangenerIstVerurteilter`), nicht umgekehrt.**

**Annahme:** Die Summe mehrerer Strafzeiten wird nur gebildet, solange die Tage zusammen höchstens 30 sind (`Strafzeit` setzt das voraus); wie Tage in Monate
umzurechnen wären, sagt § 1 Z 5 Satz 4 nur für Bruchteile. Die Sätze 7 und 8 sind auf Freiheitsstrafen bezogen, nicht auf zwei Ersatzfreiheitsstrafen (Lesart).

## Nicht modelliert

* Ob eine Vollstreckung durch das Ausland voraussichtlich erwirkt werden kann (§§ 76 ff ARHG): Wertung des Entscheidenden, als Eingabe.
* Uhrzeiten und die Anrechnung in Stunden (Satz 3 nennt nur die Einheiten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 StVG (Begriffe, Strafblock, Strafhaft, Bruchteile, Reihenfolge mehrerer Strafen, Jugendliche), OGH RS0087254, RS0087337, RS0087344 | `stvgFreiheitsstrafeVorErsatzfreiheitsstrafe`, `stvgStrafgefangenerIstVerurteilter`, `stvgReihungGleichzeitigUndGleichRechtskraeftigNichtGeregelt`

namespace AustrianLawLean.StVG.Begriffe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)
open AustrianLawLean.StVG.Geltung

/-- Die vier Personenbegriffe und das Strafurteil (Z 1 bis 4). -/
inductive Status where
  /-- Verurteilter (Z 2). -/
  | verurteilter
  /-- Strafgefangener (Z 3). -/
  | strafgefangener
  /-- Untergebrachter (Z 4). -/
  | untergebrachter
  deriving DecidableEq, Repr

/-- Ein Erkenntnis ist ein Strafurteil, wenn ein Strafgericht es erlassen hat, die Tat den Gerichten zur Aburteilung zugewiesen ist und eine Freiheitsstrafe verhängt wurde.
@key p1/z1 -/
def istStrafurteil (strafgericht gerichtlicheStraftat freiheitsstrafeVerhaengt : Bool) : Bool :=
  strafgericht && gerichtlicheStraftat && freiheitsstrafeVerhaengt

/-- Ist die Person Verurteilter, Strafgefangener, Untergebrachter?
@key p1/t1/satz1
@key p1/z2
@key p1/z3
@key p1/z4 -/
def istStatus (s : Status) (freiheitsstrafeVerhaengt freiheitsstrafeWirdVollzogen vorbeugendeMassnahmeWirdVollzogen : Bool) : Bool :=
  match s with
  | .verurteilter => freiheitsstrafeVerhaengt
  | .strafgefangener => freiheitsstrafeVerhaengt && freiheitsstrafeWirdVollzogen
  | .untergebrachter => vorbeugendeMassnahmeWirdVollzogen

/-- Die Strafzeit mehrerer unmittelbar nacheinander zu vollziehender Strafurteile (Strafblock): Monate und Tage addiert. Ergeben die Tage mehr als 30, gibt es keine Antwort
(siehe Annahme).
@key p1/z5/satz1 -/
def strafblockZeit (s : List Strafzeit) : Option Strafzeit :=
  let tage := (s.map (·.tage)).sum
  if tage ≤ 30 then some ⟨(s.map (·.monate)).sum, tage⟩ else none

/-- Eine Haft in Bezug auf das Strafurteil. -/
inductive Haftlage where
  /-- Vollzug der verhängten Strafe. -/
  | vollzug
  /-- Haft nach Rechtskraft des Urteils, die dem Vollzug dient. -/
  | nachRechtskraft
  /-- Haft eines geflohenen Strafgefangenen von der Festnahme bis zur Wiedereinlieferung in die zuständige Anstalt. -/
  | geflohenBisWiedereinlieferung
  /-- Untersuchungshaft vor Rechtskraft. -/
  | untersuchungshaftVorRechtskraft
  deriving DecidableEq, Repr

/-- Ist die Haft Strafhaft, also jede dem Vollzug eines Strafurteiles dienende Haft?
@key p1/z5/satz2 -/
def istStrafhaft (h : Haftlage) : Bool :=
  match h with
  | .untersuchungshaftVorRechtskraft => false
  | _ => true

/-- Die Einheiten, in denen eine anzurechnende Zeit anzurechnen ist. -/
inductive Einheit where
  | monate
  | tage
  | stunden
  deriving DecidableEq, Repr

/-- Übersteigt die anzurechnende Zeit einen Monat: Monate, Tage und Stunden; sonst Tage oder Stunden.
@key p1/z5/satz3 -/
def anrechnungseinheiten (uebersteigtEinenMonat : Bool) : List Einheit :=
  if uebersteigtEinenMonat then [.monate, .tage, .stunden] else [.tage, .stunden]

/-- Der Bruchteil `z/n` einer Strafzeit: ganze Monate, der Rest mit 30 Tagen je Monat. Ergibt sich keine ganze Zahl von Tagen, gibt es keine Antwort.
@key p1/z5/satz4 -/
def bruchteil (s : Strafzeit) (z n : Nat) : Option Strafzeit :=
  if n = 0 then none
  else
    let monate := s.monate * z / n
    let rest := s.monate * z % n
    let zaehler := 30 * rest + s.tage * z
    if zaehler % n = 0 then some ⟨monate + zaehler / n / 30, zaehler / n % 30⟩ else none

/-- Eine Strafvollzugsanordnung. -/
structure Vollzugsanordnung where
  /-- Ersatzfreiheitsstrafe (statt einer Geldstrafe). -/
  ersatzfreiheitsstrafe : Bool
  /-- Tag des Einlangens in der Anstalt. -/
  einlangen : Datum
  /-- Rechtskraft des Ausspruchs. -/
  rechtskraft : Datum
  /-- Dauer der Strafe. -/
  dauer : Strafzeit
  deriving Repr

/-- Welche Strafe wird zuerst vollzogen? -/
inductive Reihung where
  /-- Die erste. -/
  | ersteZuerst
  /-- Die zweite. -/
  | zweiteZuerst
  /-- Das Gesetz regelt diesen Gleichstand nicht. -/
  | nichtGeregelt
  /-- Die Antwort hängt an der offenen Wertung zur Auslandsvollstreckung. -/
  | offen
  /-- Die Fassung dieses Tages enthält keine Regel zur Reihenfolge. -/
  | keineRegelInDerFassung
  deriving DecidableEq, Repr

/-- Kürzer: weniger Monate, bei gleichen Monaten weniger Tage. -/
def kuerzer (a b : Strafzeit) : Bool := decide (a.monate < b.monate ∨ (a.monate = b.monate ∧ a.tage < b.tage))

/-- Reihenfolge ohne die Auslandsregel: früheres Einlangen, bei gleichem Einlangen die am längsten rechtskräftige. -/
def nachEinlangen (a b : Vollzugsanordnung) : Reihung :=
  if Datum.lt a.einlangen b.einlangen then .ersteZuerst
  else if Datum.lt b.einlangen a.einlangen then .zweiteZuerst
  else if Datum.lt a.rechtskraft b.rechtskraft then .ersteZuerst
  else if Datum.lt b.rechtskraft a.rechtskraft then .zweiteZuerst
  else .nichtGeregelt

/-- Reihenfolge des Vollzugs zweier Freiheitsstrafen am Tag `tag`. `ausland`: Liegen die Voraussetzungen für eine Vollstreckung durch das Ausland vor oder voraussichtlich vor?
@key p1/z5/satz5
@key p1/z5/satz6
@key p1/z5/satz7 -/
def reihung (tag : Datum) (ausland : Wertung) (a b : Vollzugsanordnung) : Reihung :=
  match fassung standP1 tag with
  | some .neu =>
    if a.ersatzfreiheitsstrafe != b.ersatzfreiheitsstrafe then
      (if a.ersatzfreiheitsstrafe then .zweiteZuerst else .ersteZuerst)
    else
      let regulaer := nachEinlangen a b
      let kurzZuerst : Option Reihung :=
        if a.ersatzfreiheitsstrafe then none
        else if kuerzer a.dauer b.dauer then some .ersteZuerst
        else if kuerzer b.dauer a.dauer then some .zweiteZuerst
        else none
      match ausland, kurzZuerst with
      | _, none => regulaer
      | .nein, _ => regulaer
      | .ja, some r => r
      | .offen, some r => if r = regulaer then r else .offen
  | _ => .keineRegelInDerFassung

/-- Ist der begonnene Vollzug einer längeren Freiheitsstrafe zu unterbrechen, um die kürzere zu vollziehen? Nur im Fall der Auslandsvollstreckung und wenn die neue kürzer ist.
@key p1/z5/satz8 -/
def unterbrechenFuerKuerzere (tag : Datum) (ausland : Wertung) (laufende neue : Vollzugsanordnung) : Wertung :=
  match fassung standP1 tag with
  | some .neu =>
    if kuerzer neue.dauer laufende.dauer && !laufende.ersatzfreiheitsstrafe && !neue.ersatzfreiheitsstrafe then ausland else .nein
  | _ => .offen

/-- Für wen gilt das StVG im Vollzug an Jugendlichen? -/
inductive Anwendung where
  /-- Das StVG. -/
  | stvg
  /-- Das Jugendgerichtsgesetz 1988 bestimmt etwas anderes. -/
  | jgg
  /-- Offen, ob das Jugendgerichtsgesetz etwas anderes bestimmt. -/
  | offen
  deriving DecidableEq, Repr

/-- Bei Jugendlichen gilt das StVG nur, soweit das Jugendgerichtsgesetz 1988 nichts anderes bestimmt.
@key p2 -/
def anwendung (jugendlicher : Bool) (jggBestimmtAnderes : Wertung) : Anwendung :=
  if !jugendlicher then .stvg
  else match jggBestimmtAnderes with
    | .ja => .jgg
    | .nein => .stvg
    | .offen => .offen

/-- Wer Strafgefangener ist, ist auch Verurteilter. -/
theorem stvgStrafgefangenerIstVerurteilter (v voll m : Bool) (h : istStatus .strafgefangener v voll m = true) :
    istStatus .verurteilter v voll m = true := by
  simp only [istStatus, Bool.and_eq_true] at h ⊢; exact h.1

/-- Untersuchungshaft vor der Rechtskraft ist keine Strafhaft, die übrigen Hafttypen sind es. -/
theorem stvgUntersuchungshaftKeineStrafhaft :
    istStrafhaft .untersuchungshaftVorRechtskraft = false ∧ istStrafhaft .nachRechtskraft = true ∧ istStrafhaft .vollzug = true
      ∧ istStrafhaft .geflohenBisWiedereinlieferung = true := by decide

/-- Die Hälfte von drei Monaten und zehn Tagen sind ein Monat und zwanzig Tage; die Hälfte von 25 Tagen lässt sich nicht in ganzen Tagen ausdrücken. -/
theorem stvgBruchteilBeispiele :
    bruchteil ⟨3, 10⟩ 1 2 = some ⟨1, 20⟩ ∧ bruchteil ⟨0, 25⟩ 1 2 = none ∧ bruchteil ⟨18, 0⟩ 2 3 = some ⟨12, 0⟩ := by decide

/-- Beispiel: eine lange Freiheitsstrafe, deren Anordnung später einlangte als die der kurzen Ersatzfreiheitsstrafe, geht dennoch vor. -/
theorem stvgFreiheitsstrafeVorErsatzfreiheitsstrafe (ausland : Wertung) :
    reihung ⟨2026, 11, 1⟩ ausland ⟨true, ⟨2026, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨1, 0⟩⟩ ⟨false, ⟨2026, 2, 1⟩, ⟨2026, 1, 1⟩, ⟨24, 0⟩⟩ = .zweiteZuerst := by
  cases ausland <;> decide

/-- Gleicher Tag des Einlangens und der Rechtskraft, gleiche Dauer: Das Gesetz sagt nichts. -/
theorem stvgReihungGleichzeitigUndGleichRechtskraeftigNichtGeregelt :
    reihung ⟨2026, 11, 1⟩ .nein ⟨false, ⟨2026, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨6, 0⟩⟩ ⟨false, ⟨2026, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨6, 0⟩⟩ = .nichtGeregelt := by
  decide

/-- Bei Auslandsvollstreckung geht die kürzere vor, auch wenn die längere früher einlangte; bei offener Wertung bleibt es offen; vor dem 1. November 2026 gibt es keine Regel. -/
theorem stvgKuerzereVorBeiAuslandsvollstreckung :
    let lang : Vollzugsanordnung := ⟨false, ⟨2026, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨24, 0⟩⟩
    let kurz : Vollzugsanordnung := ⟨false, ⟨2026, 2, 1⟩, ⟨2025, 6, 1⟩, ⟨6, 0⟩⟩
    reihung ⟨2026, 11, 1⟩ .ja lang kurz = .zweiteZuerst ∧ reihung ⟨2026, 11, 1⟩ .nein lang kurz = .ersteZuerst
      ∧ reihung ⟨2026, 11, 1⟩ .offen lang kurz = .offen ∧ reihung ⟨2026, 10, 31⟩ .ja lang kurz = .keineRegelInDerFassung
      ∧ unterbrechenFuerKuerzere ⟨2026, 11, 1⟩ .ja lang kurz = .ja ∧ unterbrechenFuerKuerzere ⟨2026, 11, 1⟩ .ja kurz lang = .nein := by
  decide

/-- § 2: Erwachsene immer StVG; Jugendliche je nach Jugendgerichtsgesetz. -/
theorem stvgJugendlicheNurSoweitJggNichtsAnderes (w : Wertung) :
    anwendung false w = .stvg ∧ anwendung true .ja = .jgg ∧ anwendung true .nein = .stvg ∧ anwendung true .offen = .offen := by
  cases w <;> decide

/-- Strafurteil und Status verlangen jede ihrer Voraussetzungen. -/
theorem stvgBegriffeVollstaendig :
    istStrafurteil true true true = true ∧ istStrafurteil false true true = false ∧ istStrafurteil true false true = false
      ∧ istStrafurteil true true false = false ∧ istStatus .strafgefangener true true false = true
      ∧ istStatus .strafgefangener true false false = false ∧ istStatus .untergebrachter false false true = true
      ∧ istStatus .untergebrachter true true false = false := by decide

/-- Strafblock: Monate und Tage werden addiert, solange die Tage höchstens 30 sind. -/
theorem stvgStrafblockGrenzen :
    strafblockZeit [⟨6, 20⟩, ⟨4, 10⟩] = some ⟨10, 30⟩ ∧ strafblockZeit [⟨6, 20⟩, ⟨4, 11⟩] = none ∧ strafblockZeit [⟨2, 0⟩, ⟨3, 29⟩] = some ⟨5, 29⟩ := by
  decide

/-- Die Einheiten der Anrechnung. -/
theorem stvgAnrechnungseinheiten :
    anrechnungseinheiten true = [.monate, .tage, .stunden] ∧ anrechnungseinheiten false = [.tage, .stunden] := by decide

/-- Bruchteile: Rest mit 30 Tagen je Monat, Übertrag bei 30 Tagen, keine Antwort ohne ganze Tage oder bei Nenner 0. -/
theorem stvgBruchteilUebertrag :
    bruchteil ⟨5, 20⟩ 2 3 = none ∧ bruchteil ⟨2, 9⟩ 2 3 = some ⟨1, 16⟩ ∧ bruchteil ⟨1, 30⟩ 1 1 = some ⟨2, 0⟩ ∧ bruchteil ⟨4, 0⟩ 1 0 = none
      ∧ bruchteil ⟨3, 0⟩ 1 1 = some ⟨3, 0⟩ ∧ bruchteil ⟨0, 29⟩ 1 1 = some ⟨0, 29⟩ ∧ bruchteil ⟨5, 0⟩ 1 4 = none
      ∧ bruchteil ⟨4, 0⟩ 3 4 = some ⟨3, 0⟩ ∧ bruchteil ⟨1, 0⟩ 2 3 = some ⟨0, 20⟩ := by decide

/-- Reihenfolge ohne Auslandsregel: erst das frühere Einlangen, dann die frühere Rechtskraft, in beiden Richtungen; Ersatzfreiheitsstrafe auf jeder Seite; vor dem 1. November 2026 nichts zum Unterbrechen. -/
theorem stvgReihungEinlangenUndRechtskraft :
    let a : Vollzugsanordnung := ⟨false, ⟨2026, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨6, 0⟩⟩
    let spaeter : Vollzugsanordnung := { a with einlangen := ⟨2026, 2, 1⟩ }
    let juenger : Vollzugsanordnung := { a with rechtskraft := ⟨2025, 6, 1⟩ }
    reihung ⟨2026, 11, 1⟩ .nein a spaeter = .ersteZuerst ∧ reihung ⟨2026, 11, 1⟩ .nein spaeter a = .zweiteZuerst
      ∧ reihung ⟨2026, 11, 1⟩ .nein a juenger = .ersteZuerst ∧ reihung ⟨2026, 11, 1⟩ .nein juenger a = .zweiteZuerst
      ∧ reihung ⟨2026, 11, 1⟩ .nein a { a with ersatzfreiheitsstrafe := true } = .ersteZuerst
      ∧ reihung ⟨2026, 11, 1⟩ .ja { a with dauer := ⟨6, 1⟩ } { a with dauer := ⟨6, 2⟩ } = .ersteZuerst
      ∧ kuerzer ⟨6, 2⟩ ⟨6, 2⟩ = false ∧ kuerzer ⟨6, 0⟩ ⟨6, 1⟩ = true ∧ kuerzer ⟨6, 5⟩ ⟨7, 0⟩ = true ∧ kuerzer ⟨7, 0⟩ ⟨6, 5⟩ = false
      ∧ unterbrechenFuerKuerzere ⟨2026, 10, 31⟩ .ja a a = .offen := by decide

end AustrianLawLean.StVG.Begriffe
