import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arbeitszeit und Arbeitsruhe an der Universität (§§ 110, 111 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 110 (`NOR40232388`), § 111 (`NOR40232390`).

Zitate:
* **§ 110 UG:**
  * § 110 Abs 1 Satz 1: „Anstelle der Bestimmungen des Arbeitszeitgesetzes – AZG, BGBl. Nr. 461/1969, und des Arbeitsruhegesetzes – ARG, BGBl. Nr. 144/1983, gelten für das wissenschaftliche und künstlerische Personal der Universitäten die nachfolgenden Bestimmungen.“
  * § 110 Abs 1 Satz 2: „Ausgenommen sind“
  * § 110 Abs 1 Z 1: „das wissenschaftliche Personal, auf das das Krankenanstalten-Arbeitszeitgesetz anzuwenden ist, wobei im Hinblick auf § 29 Abs. 5 abweichend von § 4 Abs. 4 Z 2 und Abs. 4b Krankenanstalten-Arbeitszeitgesetz im Einvernehmen mit den gemäß § 34 gewählten Vertreterinnen und Vertretern durch Betriebsvereinbarung zugelassen werden kann, dass die durchschnittliche Wochenarbeitszeit 60 Stunden betragen kann, wenn die einzelne Arbeitnehmerin oder der einzelne Arbeitnehmer im Vorhinein schriftlich zugestimmt hat, und die die durchschnittliche Wochenarbeitszeit von 48 Stunden übersteigenden Zeiten ausschließlich für universitäre Aufgaben in Forschung und Lehre in der Normalarbeitszeit gewidmet werden.“
  * § 110 Abs 1 Z 2: „leitende Angestellte der Universitäten, denen maßgebliche Führungsaufgaben selbstverantwortlich übertragen sind.“
  * § 110 Abs 2 Satz 1: „Im Sinne dieser Bestimmung ist:“
  * § 110 Abs 2 Z 1: „Arbeitszeit: die Zeit vom Beginn bis zum Ende der Arbeit ohne die Ruhepausen und die Ruhezeiten, sie umfasst die Normalarbeitszeit und die Überstundenarbeit;“
  * § 110 Abs 2 Z 2: „Tagesarbeitszeit: die Arbeitszeit innerhalb eines ununterbrochenen Zeitraumes von 24 Stunden;“
  * § 110 Abs 2 Z 3: „Wochenarbeitszeit: die Arbeitszeit innerhalb des Zeitraumes von Montag bis einschließlich Sonntag;“
  * § 110 Abs 2 Z 4: „Nacht: der Zeitraum zwischen 22 Uhr und 6 Uhr;“
  * § 110 Abs 2 Z 5: „Nachtarbeitnehmerin oder Nachtarbeitnehmer: eine Arbeitnehmerin oder ein Arbeitnehmer, die oder der regelmäßig oder, sofern der Kollektivvertrag nichts anderes vorsieht, in mindestens 48 Nächten im Kalenderjahr während der Nacht mindestens drei Stunden arbeitet.“
  * § 110 Abs 2a: „Die wöchentliche Normalarbeitszeit beträgt 40 Stunden, soweit nicht durch Kollektivvertrag abweichende Regelungen getroffen werden.“
  * § 110 Abs 3 Satz 1: „Die Tagesarbeitszeit darf 13 Stunden nicht überschreiten.“
  * § 110 Abs 3 Satz 2: „Die Wochenarbeitszeit darf innerhalb eines Durchrechnungszeitraumes von bis zu 17 Wochen im Durchschnitt 48 Stunden und in den einzelnen Wochen des Durchrechnungszeitraumes 60 Stunden nicht überschreiten.“
  * § 110 Abs 4: „Die Tagesarbeitszeit von Nachtarbeitnehmerinnen und Nachtarbeitnehmern darf innerhalb eines Durchrechnungszeitraumes von 17 Wochen im Durchschnitt acht Stunden nicht überschreiten.“
  * § 110 Abs 5: „Beträgt die Gesamtdauer der Arbeitszeit mehr als sechs Stunden, ist die Arbeitszeit durch eine Ruhepause von mindestens 30 Minuten zu unterbrechen.“
  * § 110 Abs 6: „Nach Beendigung der Tagesarbeitszeit ist den Arbeitnehmerinnen und Arbeitnehmern eine ununterbrochene Ruhezeit von mindestens elf Stunden zu gewähren.“
  * § 110 Abs 7 Satz 1: „Innerhalb eines Zeitraumes von Montag bis einschließlich Sonntag ist den Arbeitnehmerinnen und Arbeitnehmern eine ununterbrochene Ruhezeit von 36 Stunden zu gewähren.“
  * § 110 Abs 7 Satz 2: „Das Ausmaß der wöchentlichen Ruhezeit kann auf 24 Stunden gekürzt werden, wenn der Arbeitnehmerin oder dem Arbeitnehmer innerhalb von 14 Tagen eine durchschnittliche wöchentliche Ruhezeit von 36 Stunden gesichert ist.“
  * § 110 Abs 7a: „Soweit betriebliche Erfordernisse nicht entgegenstehen, sind Sonntage und gesetzliche Feiertage (§ 7 Abs. 2 und 3 ARG) arbeitsfrei zu halten.“
  * § 110 Abs 8: „Nachtarbeitnehmerinnen und Nachtarbeitnehmer sind auf ihr Verlangen auf eine Arbeitsstelle mit Tagesarbeit zu versetzen, wenn sie durch die Nachtarbeit nachweislich in ihrer Gesundheit beeinträchtigt sind und eine Versetzung auf eine Arbeitsstelle mit Tagesarbeit aus betrieblichen Gründen möglich ist.“
  * § 110 Abs 9 Satz 1: „Nachtarbeitnehmerinnen und Nachtarbeitnehmer haben Anspruch auf unentgeltliche Untersuchungen ihres Gesundheitszustands vor Aufnahme der Tätigkeit und danach in regelmäßigen Zeitabständen.“
  * § 110 Abs 9 Satz 2: „Diese Untersuchungen sind besondere Untersuchungen gemäß § 51 des ArbeitnehmerInnenschutzgesetzes (ASchG), BGBl. Nr. 450/1994.“
  * § 110 Abs 10 Satz 1: „Durch Kollektivvertrag kann die ununterbrochene Ruhezeit gemäß Abs. 6 bis auf acht Stunden verkürzt werden.“
  * § 110 Abs 10 Satz 2: „Solche Verkürzungen der Ruhezeit sind innerhalb der nächsten zwei Wochen durch entsprechende Verlängerung einer anderen täglichen oder wöchentlichen Ruhezeit auszugleichen.“
  * § 110 Abs 10 Satz 3: „Überdies kann durch Kollektivvertrag der Durchrechnungszeitraum für die wöchentliche Arbeitszeit gemäß Abs. 3 bis auf zwölf Monate und für die wöchentliche Ruhezeit gemäß Abs. 7 bis auf zwei Monate ausgedehnt werden.“
  * § 110 Abs 10 Satz 4: „Abweichungen durch Kollektivvertrag sind nur dann zulässig, wenn den betroffenen Arbeitnehmerinnen und Arbeitnehmern gleichwertige Ausgleichruhezeiten gewährt werden.“
  * § 110 Abs 11 Satz 1: „Der Arbeitgeber ist, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 36 Euro bis zu 1 500 Euro zu bestrafen, wenn“
  * § 110 Abs 11 Z 1: „Arbeitnehmerinnen oder Arbeitnehmer vom Arbeitgeber über die Höchstgrenzen der täglichen oder wöchentlichen Arbeitszeit gemäß Abs. 3 oder 4 hinaus eingesetzt werden,“
  * § 110 Abs 11 Z 2: „ihnen Ruhepausen gemäß Abs. 5 oder die tägliche oder wöchentliche Ruhezeit gemäß Abs. 6 oder 7 nicht gewährt wird,“
  * § 110 Abs 11 Z 3: „der Gesundheitszustand von Nachtarbeitnehmerinnen oder Nachtarbeitnehmern nicht entsprechend den Bestimmungen des Abs. 9 untersucht wird.“
* **§ 111 UG:**
  * § 111: „Das allgemeine Universitätspersonal, dessen Mitarbeit zur Unterstützung und Aufrechterhaltung des Lehrbetriebs oder des Forschungs- oder Kunstbetriebs unbedingt erforderlich ist, darf während der Wochenend- und Feiertagsruhe gemäß §§ 3 und 7 ARG beschäftigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 110 Abs 1 und 7a in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61). `gilt110` und `strafeArbeitgeber` rechnen ab diesem Tag; die übrigen Funktionen beschreiben die Fassung vom 31. Dezember 2026.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH mit `UniversitätsG 2002 §110`, Justiz mit `UG 2002 §110` (je 0 Treffer). `§111` nur bei Justiz abgefragt (0 Treffer). VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Die Sonderregeln gelten nur für wissenschaftliches und künstlerisches Personal (`uni_arbeitszeit_geltung`).** Für das allgemeine Personal gilt das AZG.

## Annahmen

* Arbeitszeiten in Minuten ohne Pausen. Der Durchrechnungszeitraum wird als Liste von Wochensummen geführt; 12 Monate sind 52 Wochen.
* § 110 Abs 10 Satz 4 („gleichwertige Ausgleichruhezeiten“) ist bei den Abweichungen als Merkmal verlangt.
* Die Verlängerung des Durchrechnungszeitraums für die Wochenruhe auf zwei Monate steckt in der Wertung, ob der Durchschnitt gesichert ist.
* Das Krankenanstalten-Arbeitszeitgesetz und die Betriebsvereinbarung nach Abs 1 Z 1 (60 Stunden) sind nicht gerechnet, ebenso das AZG für das allgemeine Personal.

## Nicht modelliert

* @nicht-modelliert 20002128/p110/abs2/satz1: Einleitung der Begriffsliste.
* @nicht-modelliert 20002128/p110/abs9/satz2: Einordnung der Untersuchungen nach § 51 ASchG, ohne eigene Rechtsfolge in diesem Modell.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 110, 111 UG: Höchstarbeitszeit, Pausen, Ruhe, Nachtarbeit, Strafrahmen | `uni_arbeitszeit_geltung`, `uni_wochenarbeitszeit`, `uni_nachtarbeit`, `uni_tagesruhe`, `uni_wochenruhe`, `uni_arbeitszeit_strafe`

set_option autoImplicit false

namespace AustrianLawLean.UG.Arbeitszeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 143 Abs 61: § 110 Abs 1 und 7a gelten in der heutigen Fassung seit 1. Oktober 2021; die Funktionen rechnen erst ab
    diesem Tag. -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- Wer bei der Universität arbeitet. -/
inductive Arbeitsbereich where
  /-- Wissenschaftliches oder künstlerisches Personal. -/
  | wissenschaftlich
  /-- Wissenschaftliches Personal, für das das Krankenanstalten-Arbeitszeitgesetz gilt. -/
  | wissenschaftlichKaAzg
  /-- Leitende Angestellte mit selbstverantwortlichen Führungsaufgaben. -/
  | leitend
  /-- Allgemeines Universitätspersonal. -/
  | allgemein
  deriving DecidableEq, Repr

/-- § 110 Abs 1: Gelten die Sonderregeln des § 110 (statt AZG und ARG)? Für das allgemeine Personal gilt das AZG.
    * @key 20002128/p110/abs1/satz1
    * @key 20002128/p110/abs1/satz2
    * @key 20002128/p110/abs1/z1
    * @key 20002128/p110/abs1/z2 -/
def gilt110 (heute : Datum) (a : Arbeitsbereich) : Wertung :=
  if !ab.le heute then .offen
  else match a with
    | .wissenschaftlich => .ja
    | .wissenschaftlichKaAzg | .leitend | .allgemein => .nein

/-- § 110 Abs 3 Satz 1: Tagesarbeitszeit höchstens 13 Stunden (Arbeitszeit in 24 Stunden, ohne Pausen), in Minuten.
    * @key 20002128/p110/abs2/z1
    * @key 20002128/p110/abs2/z2
    * @key 20002128/p110/abs3/satz1 -/
def tagEingehalten (minuten : Nat) : Bool := decide (minuten ≤ 780)

/-- § 110 Abs 3 Satz 2: einzelne Woche höchstens 60 Stunden, im Durchschnitt des Durchrechnungszeitraums (bis 17 Wochen,
    durch Kollektivvertrag bis zwölf Monate, § 110 Abs 10 Satz 3) höchstens 48 Stunden. `wochen`: Arbeitsstunden in
    Minuten je Woche des Zeitraums; `kvZwoelfMonate`: Der Kollektivvertrag dehnt auf zwölf Monate (52 Wochen) aus und
    gewährt gleichwertige Ausgleichruhezeiten. Sind mehr Wochen angegeben, als ein Zeitraum umfasst: `nein`, wenn eine
    Woche über 60 Stunden liegt oder der Schnitt aller Wochen über 48 (dann liegt bei jeder Aufteilung mindestens ein
    Zeitraum darüber); `ja`, wenn keine Woche über 48 Stunden liegt; sonst `offen`.
    * @key 20002128/p110/abs2/z3
    * @key 20002128/p110/abs3/satz2
    * @key 20002128/p110/abs10/satz3
    * @key 20002128/p110/abs10/satz4 -/
def wochenEingehalten (wochen : List Nat) (kvZwoelfMonate ausgleich : Bool) : Wertung :=
  let max := if kvZwoelfMonate && ausgleich then 52 else 17
  if wochen.isEmpty then .offen
  else if wochen.any (fun m => decide (3600 < m)) then .nein
  else if decide (2880 * wochen.length < wochen.foldl (· + ·) 0) then .nein
  else if decide (wochen.length ≤ max) || wochen.all (fun m => decide (m ≤ 2880)) then .ja
  else .offen

/-- § 110 Abs 2 Z 4 und 5: Ist jemand Nachtarbeitnehmerin oder Nachtarbeitnehmer? Regelmäßig, oder, wenn der
    Kollektivvertrag nichts anderes vorsieht, in mindestens 48 Nächten im Kalenderjahr mindestens drei Stunden in der
    Nacht (22 bis 6 Uhr). `naechte`: Zahl der Nächte mit mindestens drei Stunden Nachtarbeit.
    * @key 20002128/p110/abs2/z4
    * @key 20002128/p110/abs2/z5 -/
def nachtarbeitnehmer (regelmaessig : Wertung) (naechte : Nat) (kvAndersSeht : Bool) : Wertung :=
  oder regelmaessig (if kvAndersSeht then .offen else ofBool (decide (48 ≤ naechte)))

/-- § 110 Abs 4: Bei Nachtarbeitnehmern darf die Tagesarbeitszeit im Durchschnitt von 17 Wochen acht Stunden nicht
    überschreiten. `summe`: Minuten aller Arbeitstage, `tage`: Zahl der Arbeitstage.
    * @key 20002128/p110/abs4 -/
def nachtDurchschnittEingehalten (summeMinuten tage : Nat) : Wertung :=
  if tage == 0 then .offen else ofBool (decide (summeMinuten ≤ 480 * tage))

/-- § 110 Abs 5: Bei mehr als sechs Stunden Arbeitszeit braucht es eine Ruhepause von mindestens 30 Minuten.
    * @key 20002128/p110/abs5 -/
def pauseEingehalten (arbeitMinuten pauseMinuten : Nat) : Bool :=
  decide (arbeitMinuten ≤ 360) || decide (30 ≤ pauseMinuten)

/-- § 110 Abs 6 und 10 Satz 1 und 2: tägliche Ruhezeit mindestens elf Stunden; der Kollektivvertrag darf bis auf acht
    Stunden verkürzen, wenn die Verkürzung binnen zwei Wochen ausgeglichen wird und gleichwertige Ausgleichsruhe
    gewährt wird. Ruhezeit in Minuten.
    * @key 20002128/p110/abs6
    * @key 20002128/p110/abs10/satz1
    * @key 20002128/p110/abs10/satz2
    * @key 20002128/p110/abs10/satz4 -/
def tagesruheEingehalten (ruhe : Nat) (kvVerkuerzt ausgeglichenBinnenZweiWochen : Bool) : Bool :=
  decide (660 ≤ ruhe) || (kvVerkuerzt && ausgeglichenBinnenZweiWochen && decide (480 ≤ ruhe))

/-- § 110 Abs 7: 36 Stunden ununterbrochene Wochenruhe; Kürzung auf 24 Stunden, wenn innerhalb von 14 Tagen (mit
    Kollektivvertrag: zwei Monaten) im Durchschnitt 36 Stunden gesichert sind. Stunden in Minuten. `schnittGesichert`:
    der Durchschnitt ist im jeweils zulässigen Zeitraum gesichert.
    * @key 20002128/p110/abs7/satz1
    * @key 20002128/p110/abs7/satz2 -/
def wochenruheEingehalten (ruhe : Nat) (schnittGesichert : Wertung) : Wertung :=
  if decide (2160 ≤ ruhe) then .ja
  else if decide (1440 ≤ ruhe) then schnittGesichert
  else .nein

/-- § 110 Abs 7a: Sonn- und Feiertage sind arbeitsfrei zu halten, soweit betriebliche Erfordernisse nicht
    entgegenstehen.
    * @key 20002128/p110/abs7a -/
def sonntagsarbeitVerboten (betrieblicheErfordernisse : Wertung) : Wertung :=
  if betrieblicheErfordernisse == .nein then .ja else .offen

/-- § 110 Abs 8: Versetzung auf Tagesarbeit, wenn die Nachtarbeit nachweislich die Gesundheit beeinträchtigt und eine
    Versetzung betrieblich möglich ist. Verlangt wird sie erst auf Verlangen.
    * @key 20002128/p110/abs8 -/
def tagesarbeitsplatzAnspruch (nachtarbeitnehmer verlangt : Bool) (gesundheitNachweislich betrieblichMoeglich : Wertung) : Wertung :=
  if !nachtarbeitnehmer || !verlangt then .offen else und gesundheitNachweislich betrieblichMoeglich

/-- § 110 Abs 9: Nachtarbeitnehmer haben Anspruch auf unentgeltliche Untersuchungen vor Aufnahme der Tätigkeit und
    danach regelmäßig. `vorAufnahmeOderImAbstand`: Zeitpunkt, zu dem das zutrifft.
    * @key 20002128/p110/abs9/satz1 -/
def untersuchungUnentgeltlich (nachtarbeitnehmer vorAufnahmeOderImAbstand : Bool) : Wertung :=
  if nachtarbeitnehmer && vorAufnahmeOderImAbstand then .ja else .offen

/-- § 110 Abs 2a: wöchentliche Normalarbeitszeit 40 Stunden, soweit der Kollektivvertrag nichts anderes regelt
    (dann ist sie nicht gerechnet). Stunden in Minuten.
    * @key 20002128/p110/abs2a -/
def normalarbeitszeit (kvAbweicht : Bool) : Option Nat := if kvAbweicht then none else some 2400

/-- § 110 Abs 11: Strafrahmen für den Arbeitgeber in Cent. -/
structure Rahmen where
  mindest : Nat
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Der Rahmen 36 bis 1 500 Euro. -/
def rahmen110 : Rahmen := ⟨3600, 150000⟩

/-- § 110 Abs 11: Wird der Arbeitgeber nach § 110 bestraft? `verstoss`: Überschreitung der Höchstgrenzen (Abs 3 oder 4),
    keine Pause oder keine Ruhezeit (Abs 5 bis 7), fehlende Untersuchung (Abs 9). Nach anderen Vorschriften strenger
    strafbar: diese Strafe greift nicht (`none`), ebenso ohne Verstoß und für Personal, für das § 110 nicht gilt
    (`gilt110`; dort gelten die Strafen des AZG oder KA-AZG).
    * @key 20002128/p110/abs11/satz1
    * @key 20002128/p110/abs11/z1
    * @key 20002128/p110/abs11/z2
    * @key 20002128/p110/abs11/z3 -/
def strafeArbeitgeber (heute : Datum) (a : Arbeitsbereich) (verstoss anderswoStrengerStrafbar : Bool) : Option Rahmen :=
  if gilt110 heute a == .ja && verstoss && !anderswoStrengerStrafbar then some rahmen110 else none

/-- § 111: Das allgemeine Universitätspersonal darf während der Wochenend- und Feiertagsruhe beschäftigt werden, wenn
    seine Mitarbeit für den Lehr-, Forschungs- oder Kunstbetrieb unbedingt erforderlich ist. Ohne diese Erforderlichkeit
    hilft diese Ausnahme nicht; andere Ausnahmen des ARG bleiben möglich.
    * @key 20002128/p111/t1 -/
def wochenendarbeitAllgemein (unbedingtErforderlich : Wertung) : Wertung :=
  if unbedingtErforderlich == .ja then .ja else .offen

/-- **Für wen:** nur wissenschaftliches und künstlerisches Personal ohne KA-AZG und ohne Leitungsfunktion. -/
theorem uni_arbeitszeit_geltung :
    gilt110 ⟨2027, 1, 1⟩ .wissenschaftlich = .ja ∧ gilt110 ⟨2027, 1, 1⟩ .wissenschaftlichKaAzg = .nein ∧
    gilt110 ⟨2027, 1, 1⟩ .leitend = .nein ∧ gilt110 ⟨2027, 1, 1⟩ .allgemein = .nein ∧
    gilt110 ⟨2021, 9, 30⟩ .wissenschaftlich = .offen ∧ gilt110 ⟨2021, 10, 1⟩ .wissenschaftlich = .ja := by decide

/-- **Höchstens 13 Stunden am Tag.** -/
theorem uni_tagesarbeitszeit : tagEingehalten 780 = true ∧ tagEingehalten 781 = false := by decide

/-- **Woche:** höchstens 60 Stunden je Woche und 48 im Schnitt bis 17 Wochen, mit Kollektivvertrag bis zwölf Monate. -/
theorem uni_wochenarbeitszeit :
    wochenEingehalten [3600, 2160] false false = .ja ∧ wochenEingehalten [3601] false false = .nein ∧
    wochenEingehalten [2881] false false = .nein ∧ wochenEingehalten [2880] false false = .ja ∧
    wochenEingehalten (List.replicate 17 2880) false false = .ja ∧ wochenEingehalten (List.replicate 18 2400) false false = .ja ∧
    wochenEingehalten (3600 :: List.replicate 17 2000) false false = .offen ∧
    wochenEingehalten (3000 :: List.replicate 17 2880) false false = .nein ∧
    wochenEingehalten (3601 :: List.replicate 17 2000) false false = .nein ∧
    wochenEingehalten ([3600, 2160] ++ List.replicate 15 2880) false false = .ja ∧
    wochenEingehalten (List.replicate 18 2880) false false = .ja ∧
    wochenEingehalten ([2881, 2879] ++ List.replicate 16 2880) false false = .offen ∧
    wochenEingehalten (List.replicate 52 2400) true true = .ja ∧ wochenEingehalten (List.replicate 52 2400) true false = .ja ∧
    wochenEingehalten (3600 :: List.replicate 51 2000) true true = .ja ∧ wochenEingehalten (3600 :: List.replicate 51 2000) true false = .offen ∧
    wochenEingehalten (3600 :: List.replicate 52 2000) true true = .offen ∧ wochenEingehalten [] false false = .offen := by decide

/-- **Nachtarbeit:** ab 48 Nächten, oder regelmäßig; dann im Schnitt höchstens acht Stunden am Tag. -/
theorem uni_nachtarbeit :
    nachtarbeitnehmer .nein 48 false = .ja ∧ nachtarbeitnehmer .nein 47 false = .nein ∧
    nachtarbeitnehmer .ja 0 false = .ja ∧ nachtarbeitnehmer .nein 60 true = .offen ∧
    nachtDurchschnittEingehalten 4800 10 = .ja ∧ nachtDurchschnittEingehalten 4801 10 = .nein ∧
    nachtDurchschnittEingehalten 0 0 = .offen := by decide

/-- **Pause** ab mehr als sechs Stunden mindestens 30 Minuten. -/
theorem uni_ruhepause :
    pauseEingehalten 360 0 = true ∧ pauseEingehalten 361 0 = false ∧ pauseEingehalten 361 29 = false ∧ pauseEingehalten 361 30 = true := by decide

/-- **Tägliche Ruhe** elf Stunden, mit Kollektivvertrag acht bei Ausgleich. -/
theorem uni_tagesruhe :
    tagesruheEingehalten 660 false false = true ∧ tagesruheEingehalten 659 false false = false ∧
    tagesruheEingehalten 480 true true = true ∧ tagesruheEingehalten 479 true true = false ∧
    tagesruheEingehalten 600 true false = false ∧ tagesruheEingehalten 600 false true = false := by decide

/-- **Wochenruhe** 36 Stunden, auf 24 kürzbar mit Ausgleich. -/
theorem uni_wochenruhe :
    wochenruheEingehalten 2160 .nein = .ja ∧ wochenruheEingehalten 2159 .nein = .nein ∧
    wochenruheEingehalten 1440 .ja = .ja ∧ wochenruheEingehalten 1439 .ja = .nein ∧
    wochenruheEingehalten 1440 .offen = .offen := by decide

/-- **Sonntage, Versetzung, Untersuchung, Normalarbeitszeit.** -/
theorem uni_nacht_und_sonntag :
    sonntagsarbeitVerboten .nein = .ja ∧ sonntagsarbeitVerboten .ja = .offen ∧ sonntagsarbeitVerboten .offen = .offen ∧
    tagesarbeitsplatzAnspruch true true .ja .ja = .ja ∧ tagesarbeitsplatzAnspruch true true .ja .nein = .nein ∧
    tagesarbeitsplatzAnspruch true true .nein .ja = .nein ∧ tagesarbeitsplatzAnspruch true false .ja .ja = .offen ∧
    tagesarbeitsplatzAnspruch false true .ja .ja = .offen ∧
    untersuchungUnentgeltlich true true = .ja ∧ untersuchungUnentgeltlich false true = .offen ∧ untersuchungUnentgeltlich true false = .offen ∧
    normalarbeitszeit false = some 2400 ∧ normalarbeitszeit true = none := by decide

/-- **Strafe für den Arbeitgeber** 36 bis 1 500 Euro. -/
theorem uni_arbeitszeit_strafe :
    strafeArbeitgeber ⟨2027, 1, 1⟩ .wissenschaftlich true false = some ⟨3600, 150000⟩ ∧
    strafeArbeitgeber ⟨2027, 1, 1⟩ .wissenschaftlich false false = none ∧
    strafeArbeitgeber ⟨2027, 1, 1⟩ .wissenschaftlich true true = none ∧
    strafeArbeitgeber ⟨2027, 1, 1⟩ .allgemein true false = none ∧
    strafeArbeitgeber ⟨2027, 1, 1⟩ .wissenschaftlichKaAzg true false = none ∧
    strafeArbeitgeber ⟨2021, 9, 30⟩ .wissenschaftlich true false = none := by decide

/-- **Wochenende für allgemeines Personal** nur, wenn unbedingt erforderlich. -/
theorem uni_wochenendarbeit :
    wochenendarbeitAllgemein .ja = .ja ∧ wochenendarbeitAllgemein .nein = .offen ∧ wochenendarbeitAllgemein .offen = .offen := by decide

/-- **Einzelne Woche:** 60 Stunden gehen, eine Minute mehr nicht, auch wenn der Durchschnitt passt. -/
theorem uni_arbeitszeit_einzelwoche :
    wochenEingehalten [3600, 0] false false = .ja ∧ wochenEingehalten [3601, 0] false false = .nein := by decide

end AustrianLawLean.UG.Arbeitszeit
