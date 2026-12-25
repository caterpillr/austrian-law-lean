import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Dienstzeit und Ruhezeiten (§§ 22 bis 28)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. § 22 `LTI40051644` (seit 1. Jänner 2025), § 23 `LTI40032209`, § 24 `LTI40032210`, § 25 `LTI40032211`,
§ 26 `LTI40032212`, § 27 `LTI40032213`, § 28 `LTI40032214` (alle seit 1. Jänner 2012). Alle Dauern in Minuten.

**§ 22 Abs 2 G-VBG:** „Die regelmäßige Wochendienstzeit des Vertragsbediensteten beträgt 40 Stunden.“ „in diesem Fall darf
die regelmäßige Wochendienstzeit im Durchschnitt von 17 Wochen nicht über- oder unterschritten werden.“

**§ 23 G-VBG:** Abs 1 „Die Tagesdienstzeit darf 13 Stunden nicht überschreiten.“ Abs 2 lit c: „wenn dem betroffenen
Vertragsbediensteten innerhalb der nächsten 14 Kalendertage eine Ruhezeit verlängert wird. Die Ruhezeit ist in dem Ausmaß
zu verlängern, um das der verlängerte Dienst 13 Stunden überstiegen hat.“ Abs 3 „Die Wochendienstzeit darf innerhalb eines
Durchrechnungszeitraumes von 17 Wochen im Durchschnitt 48 Stunden nicht überschreiten.“ Abs 4 „Über die Höchstgrenze nach
Abs. 3 hinaus sind längere Dienstzeiten nur mit Zustimmung des Vertragsbediensteten zulässig.“

**§ 24 G-VBG:** „Beträgt die Gesamtdauer der Tagesdienstzeit mehr als sechs Stunden, so ist eine Ruhepause von einer halben
Stunde einzuräumen.“ „anstelle einer halbstündigen Ruhepause zwei Ruhepausen von je einer Viertelstunde oder drei
Ruhepausen von je zehn Minuten eingeräumt werden.“

**§ 25 G-VBG:** „eine ununterbrochene Ruhezeit von mindestens elf Stunden einzuräumen.“

**§ 26 G-VBG:** „eine ununterbrochene wöchentliche Ruhezeit (Wochenruhezeit) von mindestens 35 Stunden einschließlich der
täglichen Ruhezeit einzuräumen.“ Abs 2: „so ist sie in der nächstfolgenden Kalenderwoche um jenes Ausmaß zu verlängern, um
das sie unterschritten wurde.“

**§ 27 G-VBG:** Abs 1 „der regelmäßig in der Zeit zwischen 22 Uhr und 6 Uhr mindestens drei Stunden seiner dienstlichen
Tätigkeit nachzugehen hat (Nachtarbeit), darf je 24-Stunden-Zeitraum im Durchschnitt von 14 Kalendertagen acht Stunden
nicht überschreiten.“ Abs 2 „darf in einem 24-Stunden-Zeitraum, währenddessen sie Nachtarbeit verrichten, acht Stunden
nicht überschreiten.“ Abs 3 „in regelmäßigen Zeitabständen von nicht mehr als drei Jahren“.

**§ 28 G-VBG:** Abs 1 „Die §§ 23 bis 26 und 27 Abs. 1 und 2 gelten nicht für Vertragsbedienstete mit Vorgesetztenfunktion,
deren Mehrleistungen in zeitlicher und mengenmäßiger Hinsicht durch ein fixes Monatsentgelt oder eine Zulage abgegolten
werden.“ Abs 4: für die Gesundheitsberufe im Geltungsbereich des Krankenanstalten-Arbeitszeitgesetzes gelten §§ 21, 23 bis
26 und 27 Abs 1 und 2 nicht.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 25. Dezember 2026 in den Rechtssätzen (Norm) und in den Entscheidungstexten (Volltext ‚Gemeinde-Vertragsbedienstetengesetz‘
und Tirol) von Justiz, VwGH, VfGH und LVwG. Keine der gefundenen Entscheidungen legt die §§ 22 bis 28 aus.

## Persönlicher Geltungsbereich

Vorausgesetzt ist, dass die §§ 23 bis 27 nicht nach § 28 Abs 2 zurücktreten (spezifische Tätigkeiten wie Feuerwehr- oder
Winterdienst, deren Besonderheiten „zwingend entgegenstehen“). Für pädagogische Fachkräfte beträgt die Wochendienstzeit
ebenfalls 40 Stunden, mit eigener Aufteilung (§ 103, nicht modelliert).

## Geltungsbeginn

Die Funktionen rechnen die Fassung der angeführten Dokumentnummern (§§ 23 bis 28 seit 1. Jänner 2012; `geltung` sagt, ob
ein Tag darin liegt). Die Abweichung in einzelnen Wochen mit 17-Wochen-Durchschnitt (§ 22 Abs 2 dritter Satz) steht erst
in der Fassung seit 1. Jänner 2025 (`LTI40051644`; die Fassung bis 31. Dezember 2024, `LTI40049113`, enthält den Satz
nicht); `normaldienstplan` gibt davor `none`.

## Befunde

* **Die Ruhezeit am Ende der Woche wird nicht verloren, sondern verschoben (`ausgleich_haelt_zwei_wochen`):** Wird eine
  Wochenruhe unter 35 Stunden gekürzt, verlangt das Gesetz für beide Wochen zusammen mindestens 70 Stunden.
* **Für Vorgesetzte mit fixer Abgeltung gelten die Höchstgrenzen nicht (`vorgesetzte_ohne_grenze`):** Zu ihrer
  Tagesdienstzeit sagt § 23 nichts (Ergebnis `none`); § 28 Abs 3 verlangt stattdessen größtmöglichen Gesundheitsschutz (Wertung, nicht gerechnet).

## Nicht modelliert

* § 22 Abs 1, 3, 4, 5 (Gleitzeit, Schichtdienst, Ersatzruhe), Abs 6 (verlängerter Dienstplan), Abs 7 (Ärzte: Monatsdienstzeit).
* § 23 Abs 5 (außergewöhnliche Ereignisse; in `tagesdienstzeit` als Wertung `notfall`).
* § 24 Satz 3 (Pflegeheime: Verlängerung einer Ruhezeit innerhalb von zehn Kalendertagen statt der Pause).
* § 27 Abs 4 (Arbeitsplatz ohne Nachtarbeit), § 28 Abs 2 (Sitzungen, Feuerwehr, Winterdienst: „zwingend entgegenstehen“).
-/

-- Modultabelle: §§ 22 Abs 2, 23, 24, 25, 26, 27 Abs 1 bis 3, 28 Abs 1 und 4 G-VBG 2012 (Tirol) | `ausgleich_haelt_zwei_wochen`, `tagesdienstzeit_ueber13_braucht_grund`

namespace AustrianLawLean.TirGVBG.Arbeitszeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab 1. Jänner 2012 (Inkrafttreten, § 160 Abs 1) rechnet das Modell; davor `none`. -/
def geltung (tag : Datum) : Bool := Datum.le ⟨2012, 1, 1⟩ tag

/-- § 28 Abs 1 und 4: Für wen gelten die §§ 23 bis 26 und 27 Abs 1 und 2 nicht? -/
inductive Personenkreis where
  /-- Alle anderen Vertragsbediensteten. -/
  | allgemein
  /-- § 28 Abs 1: Vorgesetzte, deren Mehrleistungen fix abgegolten werden. -/
  | vorgesetztFix
  /-- § 28 Abs 4: Gesundheitsberufe im Geltungsbereich des Krankenanstalten-Arbeitszeitgesetzes. -/
  | kaAzg
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 4: Gelten die Höchstgrenzen und Ruhezeiten? -/
def grenzenGelten : Personenkreis → Bool
  | .allgemein => true
  | .vorgesetztFix => false
  | .kaAzg => false

/-- § 23 Abs 2: Grund, die 13 Stunden zu überschreiten. -/
inductive Abweichung where
  | keine
  /-- lit a: Tätigkeiten außerhalb des Dienstortes. -/
  | auswaerts
  /-- lit b: notwendig für die Kontinuität des Dienstes (`notwendig`: Wertung). -/
  | kontinuitaet (notwendig : Wertung)
  /-- lit c: vorhersehbarer übermäßiger Arbeitsanfall in land- und forstwirtschaftlichen Betrieben, `uebermaessig`: Wertung,
  `verlaengerung`: die Ruhezeit wird binnen 14 Kalendertagen um diese Minuten verlängert. -/
  | landwirtschaft (uebermaessig : Wertung) (verlaengerung : Nat)
  deriving DecidableEq, Repr

/-- § 23 Abs 1, 2 und 5: Darf an diesem Tag `minuten` Minuten gearbeitet werden? `notfall`: außergewöhnliche Ereignisse, die
eine Abweichung gebieten (Abs 5). Bis 780 Minuten ja. Für die ausgenommenen Personenkreise sagt § 23 nichts (`none`). -/
def tagesdienstzeit (kreis : Personenkreis) (minuten : Nat) (a : Abweichung) (notfall : Wertung) : Option Wertung :=
  if !grenzenGelten kreis then none
  else if minuten ≤ 780 then some .ja
  else some (Wertung.oder notfall (match a with
    | .keine => .nein
    | .auswaerts => .ja
    | .kontinuitaet w => w
    | .landwirtschaft w v => Wertung.und w (Wertung.ofBool (decide (minuten - 780 ≤ v)))))

/-- § 23 Abs 3 und 4: `summe` Dienstminuten in `wochen` anzurechnenden Wochen des 17-Wochen-Zeitraums; Zeiten der
Dienstbefreiung oder gerechtfertigten Abwesenheit sind in beiden Zahlen schon herausgenommen (**Lesart**: außer Betracht
bleiben Stunden und Zeitraum). Darüber nur mit Zustimmung. -/
def wochendienstzeit (summe wochen : Nat) (zustimmung : Bool) : Bool :=
  decide (summe ≤ 2880 * wochen) || zustimmung

/-- § 22 Abs 2: Normaldienstplan, 17 Wochen mit ihren Dienstminuten; der Durchschnitt muss genau 40 Stunden sein.
`none` vor dem 1. Jänner 2025 oder wenn die Liste nicht 17 Wochen hat. -/
def normaldienstplan (stichtag : Datum) (wochen : List Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else if wochen.length = 17 then some (wochen.sum == 17 * 2400) else none

/-- § 24: Genügen die Pausen (Liste der Pausen in Minuten)? `interesse`: im Interesse der Bediensteten gelegen oder
dienstlich notwendig, nur für die geteilte Pause. Bis 360 Minuten ist keine Pause vorgeschrieben. -/
def pausenGenuegen (dauer : Nat) (pausen : List Nat) (interesse : Wertung) : Wertung :=
  if dauer ≤ 360 then .ja
  else if pausen.any (fun p => decide (30 ≤ p)) then .ja
  else if pausen = [15, 15] ∨ pausen = [10, 10, 10] then interesse
  else .nein

/-- § 25: tägliche Ruhezeit von mindestens elf Stunden. -/
def taeglicheRuheGenuegt (minuten : Nat) : Bool := decide (660 ≤ minuten)

/-- § 26 Abs 2: Mindestruhezeit der folgenden Kalenderwoche, wenn die Wochenruhe dieser Woche `diese` Minuten betrug
(35 Stunden sind 2100 Minuten). -/
def ruheFolgewoche (diese : Nat) : Nat := 2100 + (2100 - diese)

/-- § 27 Abs 1: Nachtarbeit, wenn regelmäßig mindestens drei Stunden zwischen 22 und 6 Uhr gearbeitet wird.
`regelmaessig` ist eine Wertung. -/
def nachtarbeit (regelmaessig : Wertung) (minutenNachts : Nat) : Wertung :=
  if minutenNachts < 180 then .nein else regelmaessig

/-- § 27 Abs 1 und 2: Höchstdauer für Nachtarbeiter. Ohne Nachtschwerarbeit zählt der Durchschnitt: `minuten14` sind die
Dienstminuten in 14 Kalendertagen. Bei Nachtschwerarbeit zählt jeder 24-Stunden-Zeitraum mit Nachtarbeit (`hoechsterTag`). -/
def nachtdienstzeit (schwer : Bool) (minuten14 hoechsterTag : Nat) : Bool :=
  if schwer then decide (hoechsterTag ≤ 480) else decide (minuten14 ≤ 14 * 480)

/-- § 27 Abs 3: Die nächste Untersuchung liegt höchstens drei Jahre nach der letzten. -/
def untersuchungRechtzeitig (letzte naechste : Datum) : Bool := Datum.le naechste (Datum.plusJahre letzte 3)

/-! ## Sätze -/

/-- Mehr als 13 Stunden sind ohne Abweichungsgrund und ohne Notfall nicht zulässig. -/
theorem tagesdienstzeit_ueber13_braucht_grund (m : Nat) (h : 780 < m) :
    tagesdienstzeit .allgemein m .keine .nein = some .nein := by
  have h1 : ¬ m ≤ 780 := by omega
  simp [tagesdienstzeit, grenzenGelten, h1, Wertung.oder]

example : tagesdienstzeit .allgemein 781 .keine .nein = some .nein := tagesdienstzeit_ueber13_braucht_grund 781 (by decide)

/-- Die Höchstgrenze ist scharf: 13 Stunden sind zulässig, eine Minute mehr nicht; außerhalb des Dienstorts doch. -/
theorem tagesdienstzeit_grenze :
    tagesdienstzeit .allgemein 780 .keine .nein = some .ja ∧ tagesdienstzeit .allgemein 781 .keine .nein = some .nein ∧
      tagesdienstzeit .allgemein 781 .auswaerts .nein = some .ja ∧
      tagesdienstzeit .allgemein 840 (.kontinuitaet .offen) .nein = some .offen ∧
      tagesdienstzeit .allgemein 840 (.landwirtschaft .ja 60) .nein = some .ja ∧
      tagesdienstzeit .allgemein 840 (.landwirtschaft .ja 59) .nein = some .nein ∧
      tagesdienstzeit .allgemein 840 .keine .ja = some .ja := by
  decide

/-- Für Vorgesetzte mit fixer Abgeltung und für die Gesundheitsberufe sagt § 23 nichts. -/
theorem vorgesetzte_ohne_grenze (m : Nat) (a : Abweichung) (w : Wertung) :
    tagesdienstzeit .vorgesetztFix m a w = none ∧ tagesdienstzeit .kaAzg m a w = none := by
  simp [tagesdienstzeit, grenzenGelten]

example : tagesdienstzeit .vorgesetztFix 900 .keine .nein = none := (vorgesetzte_ohne_grenze 900 .keine .nein).1

/-- Kürzungen der Wochenruhe werden in der nächsten Woche nachgeholt: beide Wochen zusammen mindestens 70 Stunden. -/
theorem ausgleich_haelt_zwei_wochen (diese : Nat) : 4200 ≤ diese + ruheFolgewoche diese := by
  unfold ruheFolgewoche; omega

example : 4200 ≤ 1800 + ruheFolgewoche 1800 := ausgleich_haelt_zwei_wochen 1800

/-- Ohne Kürzung bleibt es bei 35 Stunden; eine um fünf Stunden gekürzte Ruhe verlangt in der Folgewoche 40. -/
theorem ruhe_folgewoche_grenze : ruheFolgewoche 2100 = 2100 ∧ ruheFolgewoche 2160 = 2100 ∧ ruheFolgewoche 1800 = 2400 := by
  decide

/-- Mit Zustimmung gibt es für die Durchschnittsgrenze keine Schranke; ohne sie gilt 48 Stunden je Woche. -/
theorem wochendienstzeit_grenze :
    wochendienstzeit 48960 17 false = true ∧ wochendienstzeit 48961 17 false = false ∧
      wochendienstzeit 60000 17 true = true ∧ wochendienstzeit 2880 1 false = true := by
  decide

example : normaldienstplan ⟨2025, 1, 1⟩ (List.replicate 17 2400) = some true ∧
    normaldienstplan ⟨2025, 1, 1⟩ (2401 :: List.replicate 16 2400) = some false ∧
    normaldienstplan ⟨2025, 1, 1⟩ [2400] = none ∧ normaldienstplan ⟨2024, 12, 31⟩ (List.replicate 17 2400) = none := by decide

example : pausenGenuegen 360 [] .nein = .ja ∧ pausenGenuegen 361 [] .nein = .nein ∧ pausenGenuegen 480 [30] .nein = .ja ∧
    pausenGenuegen 480 [15, 15] .offen = .offen ∧ pausenGenuegen 480 [10, 10, 10] .ja = .ja ∧
    pausenGenuegen 480 [20, 10] .ja = .nein ∧ pausenGenuegen 480 [29] .ja = .nein := by decide

example : taeglicheRuheGenuegt 660 = true ∧ taeglicheRuheGenuegt 659 = false := by decide

example : nachtarbeit .ja 180 = .ja ∧ nachtarbeit .ja 179 = .nein ∧ nachtarbeit .offen 200 = .offen := by decide

example : nachtdienstzeit false 6720 600 = true ∧ nachtdienstzeit false 6721 480 = false ∧
    nachtdienstzeit true 0 480 = true ∧ nachtdienstzeit true 0 481 = false := by decide

example : untersuchungRechtzeitig ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ untersuchungRechtzeitig ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = false := by
  decide

example : geltung ⟨2012, 1, 1⟩ = true ∧ geltung ⟨2011, 12, 31⟩ = false := by decide

end AustrianLawLean.TirGVBG.Arbeitszeit
