import AustrianLawLean.SchUGBKV.Aufnahme
import AustrianLawLean.Grundlagen.Wertung

/-!
# SchUG-BKV: abschließende Prüfungen (§§ 35, 36, 38 Abs 2 und 6, 40 Abs 1, 42 Abs 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
SchUG-BKV, Gesetzesnummer `10010057`. Dokumentnummern: § 35 `NOR40275527` (ab 19. Februar 2026), § 36 `NOR40247620` (ab
1. November 2022), § 38 `NOR40282017` (ab 3.
Dezember 2026; Abs 6 lautet ebenso in `NOR40240079`, Stand 2. Dezember 2026, und `NOR40182203`, Stand 1. Jänner 2017), § 40 `NOR40240080` (31. Dezember 2021 bis 31. August 2027), § 42 `NOR40282019` (ab
3. Dezember 2026).

Zitate (wörtlich):
* **§ 35 Abs 4:** „dass zwischen der letzten Klausurarbeit und dem Beginn der mündlichen Prüfung ein angemessener, mindestens zwei
  Wochen umfassender Zeitraum liegt.“
* **§ 36 Abs 1 Z 1:** „die alle Pflichtgegenständen entsprechenden Module erfolgreich abgeschlossen haben,“
* **§ 36 Abs 2:** „führt zu einem Verlust einer Wiederholungsmöglichkeit (§ 40 Abs. 1) bzw. der mündlichen
  Kompensationsmöglichkeit.“
* **§ 38 Abs 2:** „Wenn die Abgabe bzw. Präsentation und Diskussion der abschließenden Arbeit nicht spätestens drei Jahre nach Ende
  des Prüfungstermins gemäß § 35 Abs. 2 Z 3, an dem die Prüfungskandidatin bzw. der Prüfungskandidat erstmalig zur Hauptprüfung
  angetreten ist, erfolgt, gilt die abschließende Arbeit als nicht beurteilt.“
* **§ 38 Abs 6 Z 1:** „„mit ausgezeichnetem Erfolg bestanden“, wenn mindestens die Hälfte der Prüfungsgebiete mit „Sehr gut“ und
  die übrigen Prüfungsgebiete mit „Gut“ beurteilt werden; Beurteilungen mit „Befriedigend“ hindern diese Feststellung nicht, wenn
  dafür mindestens gleich viele Beurteilungen mit „Sehr gut“ über die Hälfte der Prüfungsgebiete hinaus vorliegen;“
* **§ 40 Abs 1:** „höchstens drei Mal zur Wiederholung dieser Teilprüfungen der Vorprüfung bzw. Prüfungsgebiete der Hauptprüfung
  zuzulassen.“
* **§ 42 Abs 10:** „sind auf ihren Antrag zu höchstens zwei Wiederholungen der Prüfung zuzulassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS: „SchUG-BKV Abschlussprüfung“ (VwGH, 1 Treffer: Ro 2017/04/0015, betrifft das SchUG-BKV
nicht in diesen Fragen), „SchUG-BKV Reifeprüfung Wiederholung“ (VwGH, 0 Treffer). Keine Entscheidung zur Gesamtbeurteilung
gefunden.

## Befunde

* **Ein „Befriedigend“ kostet die Auszeichnung nur, wenn es nicht durch ein weiteres „Sehr gut“ aufgewogen wird
  (`auszeichnung_braucht_ausgleich`):** Bei sechs Prüfungsgebieten reichen vier „Sehr gut“, ein „Gut“ und ein „Befriedigend“,
  nicht aber drei „Sehr gut“, zwei „Gut“ und ein „Befriedigend“.
* **Kein „Genügend“ mit Erfolgsprädikat (`genuegend_nur_bestanden`):** Ein einziges „Genügend“ schließt ‚gut‘ und
  ‚ausgezeichnet‘ aus, gleich wie viele „Sehr gut“ daneben stehen.

**Annahmen (Lesarten):** (1) „Die übrigen“ in Z 1 sind alle nicht mit „Sehr gut“ beurteilten Prüfungsgebiete; „über die Hälfte
hinaus“ wird bei ungerader Zahl mit der rechnerischen Hälfte gelesen. (2) Die zwei Wochen des § 35 Abs 4 liegen ‚zwischen‘ den
beiden Tagen: bei 15 Tagen Abstand sicher, bei genau 14 Tagen (13 volle Tage dazwischen) offen.

## Geltungsbeginn

§ 36 in der geltenden Fassung seit 1. November 2022, § 40 seit 31. Dezember 2021, ab 1. September 2027 in neuer Fassung
(`NOR40282018`, nicht gelesen). Die Dreijahresregel des § 38 Abs 2 gilt in der Fassung der Novelle BGBl. I Nr. 105/2026 erst für
abschließende Prüfungen ab dem Haupttermin 2027 (§ 69): `arbeitStandStichtag` gibt für frühere Haupttermine `none`. § 42 Abs 10
steht so in der Fassung ab 3. Dezember 2026 und in der unmittelbar vorigen (`NOR40235389`, ab 25. August 2021).
§ 38 Abs 6 ist für Haupttermine ab 2017 geführt (`gesamtStichtag`). § 35 Abs 4 (ebenso in `NOR40196897`) seit 16. September
2017 (`mindestabstandStichtag`); § 36 seit 1. November 2022 (`zulassungStichtag`).

## Nicht modelliert

* Prüfungskommission (§ 34), Aufgabenstellung und Prüfungsvorgang (§ 37), Zeugnisse (§ 39), Zusatzprüfungen (§ 41).
* Die Prüfungsfenster des § 35 Abs 2 (Wochen des Schuljahres nach Schulzeitrecht) und die Vorprüfungstermine (Abs 1).
* Die Übergangsfrist von drei Jahren des § 40 Abs 3 für geänderte Prüfungsvorschriften.

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 35, 36, 38 Abs 2 und 6, 40 Abs 1, 42 Abs 10 SchUG-BKV | `auszeichnung_braucht_ausgleich`, `genuegend_nur_bestanden`, `verbleibende_wiederholungen`

namespace AustrianLawLean.SchUGBKV.Pruefungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SchUGBKV.Aufnahme (abTag)

/-! ## Gesamtbeurteilung (§ 38 Abs 6) -/

/-- Die Beurteilungen der Prüfungsgebiete als Anzahlen. -/
structure Gebiete where
  sehrGut : Nat
  gut : Nat
  befriedigend : Nat
  genuegend : Nat
  nichtGenuegend : Nat
  nichtBeurteilt : Nat
  deriving DecidableEq, Repr

def Gebiete.anzahl (g : Gebiete) : Nat :=
  g.sehrGut + g.gut + g.befriedigend + g.genuegend + g.nichtGenuegend + g.nichtBeurteilt

/-- Die vier Ergebnisse des § 38 Abs 6. -/
inductive Erfolg where
  | ausgezeichnet
  | gut
  | bestanden
  | nichtBestanden
  deriving DecidableEq, Repr

/-- @key 10010057/p38/abs6
    § 38 Abs 6 Z 1 bis 4. Ohne Prüfungsgebiet kein Ergebnis (`none`). -/
def gesamt (g : Gebiete) : Option Erfolg :=
  if g.anzahl = 0 then none
  else if 0 < g.nichtGenuegend + g.nichtBeurteilt then some .nichtBestanden
  else if g.genuegend = 0 ∧ g.anzahl + 2 * g.befriedigend ≤ 2 * g.sehrGut then some .ausgezeichnet
  else if g.genuegend = 0 ∧ g.befriedigend ≤ g.sehrGut then some .gut
  else some .bestanden

/-- Sechs Gebiete: Mit einem „Befriedigend“ braucht es vier „Sehr gut“ statt drei. -/
theorem auszeichnung_braucht_ausgleich :
    gesamt ⟨4, 1, 1, 0, 0, 0⟩ = some .ausgezeichnet ∧ gesamt ⟨3, 2, 1, 0, 0, 0⟩ = some .gut ∧
      gesamt ⟨3, 3, 0, 0, 0, 0⟩ = some .ausgezeichnet ∧ gesamt ⟨2, 4, 0, 0, 0, 0⟩ = some .gut := by decide

/-- Bei ungerader Zahl: drei von fünf „Sehr gut“ reichen ohne, vier mit einem „Befriedigend“. -/
example : gesamt ⟨3, 2, 0, 0, 0, 0⟩ = some .ausgezeichnet ∧ gesamt ⟨3, 1, 1, 0, 0, 0⟩ = some .gut ∧
    gesamt ⟨4, 0, 1, 0, 0, 0⟩ = some .ausgezeichnet ∧ gesamt ⟨0, 0, 1, 0, 0, 0⟩ = some .bestanden ∧
    gesamt ⟨5, 0, 0, 0, 0, 1⟩ = some .nichtBestanden ∧ gesamt ⟨0, 0, 0, 0, 0, 0⟩ = none := by decide

/-- Für alle Anzahlen: Ein „Genügend“ lässt nur „bestanden“ (oder, mit einem negativen Gebiet, „nicht bestanden“) zu. -/
theorem genuegend_nur_bestanden (g : Gebiete) (h : 0 < g.genuegend) :
    gesamt g = some .bestanden ∨ gesamt g = some .nichtBestanden := by
  have h0 : g.anzahl ≠ 0 := by unfold Gebiete.anzahl; omega
  have h1 : g.genuegend ≠ 0 := by omega
  unfold gesamt
  by_cases hn : 0 < g.nichtGenuegend + g.nichtBeurteilt
  · exact Or.inr (by rw [ite_eq_right h0, ite_eq_left hn])
  · refine Or.inl ?_
    rw [ite_eq_right h0, ite_eq_right hn, ite_eq_right (fun h => h1 h.1), ite_eq_right (fun h => h1 h.1)]

/-- Für alle Anzahlen: Ein Gebiet von „Befriedigend“ auf „Sehr gut“ verbessert hält eine Auszeichnung. -/
theorem auszeichnung_bleibt_bei_verbesserung (s u b n : Nat)
    (h : gesamt ⟨s, u, b + 1, n, 0, 0⟩ = some .ausgezeichnet) :
    gesamt ⟨s + 1, u, b, n, 0, 0⟩ = some .ausgezeichnet := by
  have hz : n = 0 ∧ s + u + (b + 1) + n + 0 + 0 + 2 * (b + 1) ≤ 2 * s := by
    unfold gesamt Gebiete.anzahl at h
    dsimp only at h
    repeat' split at h
    all_goals first
      | (rename_i hz; exact hz)
      | cases h
  obtain ⟨hn, hle⟩ := hz
  unfold gesamt Gebiete.anzahl
  dsimp only
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]

/-! ## Zulassung zur Hauptprüfung (§ 36 Abs 1) -/

/-- @key 10010057/p36/abs1
    § 36 Abs 1: Alle Pflichtgegenstands-Module erfolgreich, an allen verbindlichen Übungen teilgenommen, alle Pflichtpraktika und
    Praktika zurückgelegt; an einer Höheren Lehranstalt für Pflege und Sozialbetreuung die Pflichtpraktika auch erfolgreich
    (`pflege`, `praktikaErfolgreich`). Der Antrag (Abs 2) ist zusätzlich nötig; die vorgezogenen Teilprüfungen (§ 35 Abs 3)
    bleiben unberührt. -/
def zulassungsvoraussetzungen (module uebungen praktika pflege praktikaErfolgreich : Bool) : Bool :=
  module && uebungen && praktika && (!pflege || praktikaErfolgreich)

example : zulassungsvoraussetzungen true true true false false = true ∧ zulassungsvoraussetzungen true true true true false = false ∧
    zulassungsvoraussetzungen true false true false true = false := by decide

/-! ## Wiederholungen (§§ 36 Abs 2, 40 Abs 1, 42 Abs 10) -/

/-- @key 10010057/p40/abs1, 10010057/p36/abs2
    § 40 Abs 1 mit § 36 Abs 2: höchstens drei Wiederholungen; jede genommene Wiederholung und jedes nicht gerechtfertigte
    Fernbleiben (ohne zulässige Zurücknahme des Antrags) kostet eine. -/
def verbleibendeWiederholungen (wiederholt unentschuldigt : Nat) : Nat := 3 - (wiederholt + unentschuldigt)

/-- Für alle Zahlen: Ein unentschuldigtes Fernbleiben wirkt wie eine verbrauchte Wiederholung. -/
theorem verbleibende_wiederholungen (w u : Nat) :
    verbleibendeWiederholungen w (u + 1) = verbleibendeWiederholungen (w + 1) u := by
  unfold verbleibendeWiederholungen; omega

example : verbleibendeWiederholungen 0 0 = 3 ∧ verbleibendeWiederholungen 1 1 = 1 ∧ verbleibendeWiederholungen 3 0 = 0 ∧
    verbleibendeWiederholungen 2 2 = 0 := by decide

/-- @key 10010057/p42/abs10
    § 42 Abs 10: Bei Externistenprüfungen nach Abs 1 Z 1 bis 3 und bei Zulassungsprüfungen höchstens zwei Wiederholungen. -/
def externistenWiederholungOffen (bisherigeWiederholungen : Nat) : Bool := decide (bisherigeWiederholungen < 2)

example : externistenWiederholungOffen 1 = true ∧ externistenWiederholungOffen 2 = false := by decide

/-- Wiederholungen nach § 40 Abs 1 zum Zeitpunkt `antritt`; `none` außerhalb der gelesenen Fassungen. § 36 Abs 2 gilt seit
    1. November 2022. -/
def wiederholungenStichtag (antritt : Datum) (w u : Nat) : Option Nat :=
  if Datum.le ⟨2022, 11, 1⟩ antritt && Datum.lt antritt ⟨2027, 9, 1⟩ then some (verbleibendeWiederholungen w u) else none

example : wiederholungenStichtag ⟨2022, 10, 31⟩ 0 0 = none ∧ wiederholungenStichtag ⟨2022, 11, 1⟩ 0 0 = some 3 ∧
    wiederholungenStichtag ⟨2027, 8, 31⟩ 1 0 = some 2 ∧ wiederholungenStichtag ⟨2027, 9, 1⟩ 1 0 = none := by decide +kernel

/-! ## Termine (§§ 35 Abs 4, 38 Abs 2) -/

/-- @key 10010057/p35/abs4/satz2
    § 35 Abs 4 letzter Satz: Zwischen letzter Klausurarbeit und Beginn der mündlichen Prüfung mindestens zwei Wochen.
    `tage` ist der Abstand der beiden Kalendertage. Ob der Zeitraum darüber hinaus ‚angemessen‘ ist, bleibt offen; ein `ja`
    sagt nur, dass das Mindestmaß eingehalten ist. -/
def mindestabstandEingehalten (tage : Nat) : Wertung :=
  if 15 ≤ tage then .ja else if tage ≤ 13 then .nein else .offen

example : mindestabstandEingehalten 13 = .nein ∧ mindestabstandEingehalten 14 = .offen ∧ mindestabstandEingehalten 15 = .ja := by
  decide

/-- @key 10010057/p38/abs2/satz2
    § 38 Abs 2: Gilt die abschließende Arbeit als nicht beurteilt? `terminEnde`: Ende des Prüfungstermins des ersten Antretens zur
    Hauptprüfung; `erfolgt`: Tag, an dem Abgabe bzw. Präsentation und Diskussion erfolgten. Ein Ende der Dreijahresfrist am
    selben Kalendertag ist rechtzeitig; ob ein freier Tag das Ende verschiebt, ist nicht geführt, die drei folgenden Tage sind
    `offen`. -/
def arbeitNichtBeurteilt (terminEnde erfolgt : Datum) : Wertung :=
  if Datum.le erfolgt (Datum.plusJahre terminEnde 3) then .nein
  else if Datum.le erfolgt (Datum.plusTage (Datum.plusJahre terminEnde 3) 3) then .offen
  else .ja

/-- Wie `arbeitNichtBeurteilt`, nur für abschließende Prüfungen ab dem Haupttermin 2027 (`haupttermin`: Jahr). -/
def arbeitStandStichtag (haupttermin : Nat) (terminEnde erfolgt : Datum) : Option Wertung :=
  if 2027 ≤ haupttermin then some (arbeitNichtBeurteilt terminEnde erfolgt) else none

example : arbeitStandStichtag 2026 ⟨2026, 6, 30⟩ ⟨2030, 1, 1⟩ = none ∧
    arbeitStandStichtag 2027 ⟨2027, 6, 30⟩ ⟨2030, 6, 30⟩ = some .nein ∧
    arbeitStandStichtag 2027 ⟨2027, 6, 30⟩ ⟨2030, 7, 1⟩ = some .offen ∧
    arbeitStandStichtag 2027 ⟨2027, 6, 30⟩ ⟨2030, 7, 4⟩ = some .ja := by decide +kernel

def gesamtStichtag (haupttermin : Nat) (g : Gebiete) : Option Erfolg :=
  if 2017 ≤ haupttermin then gesamt g else none

def zulassungStichtag (antrag : Datum) (module uebungen praktika pflege erfolgreich : Bool) : Option Bool :=
  abTag ⟨2022, 11, 1⟩ antrag (zulassungsvoraussetzungen module uebungen praktika pflege erfolgreich)

def externistenStichtag (antrag : Datum) (bisherige : Nat) : Option Bool :=
  abTag ⟨2021, 8, 25⟩ antrag (externistenWiederholungOffen bisherige)

def mindestabstandStichtag (klausur : Datum) (tage : Nat) : Option Wertung :=
  abTag ⟨2017, 9, 16⟩ klausur (mindestabstandEingehalten tage)

example : gesamtStichtag 2016 ⟨4, 0, 0, 0, 0, 0⟩ = none ∧ gesamtStichtag 2017 ⟨4, 0, 0, 0, 0, 0⟩ = some .ausgezeichnet ∧
    zulassungStichtag ⟨2022, 10, 31⟩ true true true false false = none ∧
    zulassungStichtag ⟨2022, 11, 1⟩ true true true false false = some true ∧
    externistenStichtag ⟨2021, 8, 24⟩ 0 = none ∧ externistenStichtag ⟨2021, 8, 25⟩ 0 = some true ∧
    mindestabstandStichtag ⟨2017, 9, 15⟩ 15 = none ∧ mindestabstandStichtag ⟨2017, 9, 16⟩ 15 = some .ja := by decide +kernel

end AustrianLawLean.SchUGBKV.Pruefungen
