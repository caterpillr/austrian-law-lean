import AustrianLawLean.SchUGBKV.Aufnahme
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# SchUG-BKV: abschließende Prüfungen und Externistenprüfungen (§§ 35, 36, 38, 40, 42)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht konsolidiert, Gesamtfassung vom 28. Dezember 2026 (Abruf über die Webseite des RIS), CC BY 4.0.
SchUG-BKV, Gesetzesnummer `10010057`. Dokumentnummern: § 35 (`NOR40275527`) (ab 19. Februar 2026), § 36 (`NOR40247620`) (ab
1. November 2022), § 38 (`NOR40282017`) (ab 3.
Dezember 2026; Abs 6 lautet ebenso in `NOR40240079`, Stand 2. Dezember 2026, und `NOR40182203`, Stand 1. Jänner 2017), § 40 (`NOR40240080`) (31. Dezember 2021 bis 31. August 2027), § 42 (`NOR40282019`) (ab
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

Abgefragt am 28. Dezember 2026 im RIS: ‚SchUG-BKV Abschlussprüfung‘ (VwGH, 1 Treffer: Ro 2017/04/0015, betrifft das SchUG-BKV
nicht in diesen Fragen), ‚SchUG-BKV Reifeprüfung Wiederholung‘ (VwGH, 0 Treffer). Keine Entscheidung zur Gesamtbeurteilung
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
§ 38 Abs 6 ist für Haupttermine ab 2017 geführt (`gesamtStichtag`); ein nach § 69 Abs 9 durch Verordnung späterer Haupttermin und
Wiederholungen nach altem Recht sind dabei nicht erfasst (ebenso `kompensationsnoteStichtag`). § 35 Abs 4 (ebenso in `NOR40196897`) seit 16. September
2017 (`mindestabstandStichtag`); § 36 seit 1. November 2022 (`zulassungStichtag`).

## Nicht modelliert

* @nicht-modelliert 10010057/p35/abs1: Vorprüfungstermine, durch Verordnung und Schulbehörde festzulegen.
* @nicht-modelliert 10010057/p35/abs2: Prüfungsfenster in Wochen des Schuljahres nach Schulzeitrecht, mit Verordnungsabweichung.
* @nicht-modelliert 10010057/p35/abs4/satz1: Einleitung; die Termine legen Behörde, Schulleitung und Regierungsmitglied fest.
* @nicht-modelliert 10010057/p35/abs4/z1: Wer den Abgabetermin festlegt.
* @nicht-modelliert 10010057/p35/abs4/z2: Wer die Klausurtermine festlegt.
* @nicht-modelliert 10010057/p35/abs4/z3: Wer die mündlichen Termine festlegt.
* @nicht-modelliert 10010057/p35/abs4a: Ersatztermin durch Verordnung der Schulbehörde.
* @nicht-modelliert 10010057/p35/abs5: Wiederantritt im selben Termin nur nach organisatorischer Möglichkeit.
* @nicht-modelliert 10010057/p38/abs1: Zuständigkeit für die Beurteilung in der Vorprüfung.
* @nicht-modelliert 10010057/p38/abs3: Zuständigkeit, Beurteilungsanleitungen und Verordnung zur Einrechnung der Unterrichtsleistungen.
* @nicht-modelliert 10010057/p38/abs4: Wie Abs 3, für die mündliche Prüfung.
* @nicht-modelliert 10010057/p40/abs2: Art der Wiederholungsaufgabe, Verordnung.
* @nicht-modelliert 10010057/p40/abs4: Terminzuweisung auf Antrag.
* @nicht-modelliert 10010057/p42/abs2: Stoffumfang (Katalog).
* @nicht-modelliert 10010057/p42/abs3: Stoffumfang (Katalog).
* @nicht-modelliert 10010057/p42/abs4: Stoffumfang (Katalog).
* @nicht-modelliert 10010057/p42/abs5: Stoff der Zulassungsprüfungen und Prüfer; §§ 33 und 37 nicht geführt.
* @nicht-modelliert 10010057/p42/abs6: Zusammensetzung der Prüfer und Kommissionen.
* @nicht-modelliert 10010057/p42/abs9: Aufgabenstellung und Prüfungsform; die schriftliche Form hängt an Schularbeiten im Lehrplan.
* @nicht-modelliert 10010057/p42/abs12: Protokoll und sinngemäße Anwendung der §§ 20, 24, 35, 36, 38 bis 40; wie weit § 40 neben
  Abs 10 reicht, ist nicht geprüft.
* @nicht-modelliert 10010057/p36/abs2/satz1: Jede Zulassung nur auf Antrag; als zusätzliche Voraussetzung bei `zulassungsvoraussetzungen` genannt.
* @nicht-modelliert 10010057/p36/abs2/satz2: Zulassung zur mündlichen Kompensationsprüfung auf Antrag nach negativer Klausurarbeit;
  `kompensationsnoteMoeglich` setzt die abgelegte Kompensationsprüfung voraus.
* @nicht-modelliert 10010057/p38/abs2/satz1: Zuständigkeit für die Beurteilung der abschließenden Arbeit.
* @nicht-modelliert 10010057/p38/abs5/satz1: Festsetzung aus Teilbeurteilungen durch die Kommission.
* @nicht-modelliert 10010057/p40/abs3/satz2: Übergangsregeln in der Prüfungsordnung bei geänderten standardisierten Gebieten.
* @nicht-modelliert 10010057/p40/abs3/satz3: Nach drei Jahren geltende Vorschriften; Vergleichbarkeit früherer Prüfungen.
* @nicht-modelliert 10010057/p42/abs1/satz1: Gegenstände der Externistenprüfung (Z 1 bis 4).
* @nicht-modelliert 10010057/p42/abs1/z1: Art der Externistenprüfung.
* @nicht-modelliert 10010057/p42/abs1/z2: Art der Externistenprüfung.
* @nicht-modelliert 10010057/p42/abs1/z3: Art der Externistenprüfung.
* @nicht-modelliert 10010057/p42/abs1/z4: Art der Externistenprüfung.
* Beschlussfassung der Prüfungskommission (§ 34 Abs 3: Anwesenheit, unbedingte Mehrheit, Stimme des Vorsitzes), rechenbar, aber
  hier nicht geführt.
* Prüfungskommission (§ 34), Aufgabenstellung und Prüfungsvorgang (§ 37), Zeugnisse (§ 39), Zusatzprüfungen (§ 41).
* Die Prüfungsfenster des § 35 Abs 2 (Wochen des Schuljahres nach Schulzeitrecht) und die Vorprüfungstermine (Abs 1).

## Keine Lücke behauptet

Die Fassungen vor den genannten Tagen sind nicht geprüft.
-/

-- Modultabelle: §§ 35 Abs 3 und 4, 36, 38 Abs 2, 5 und 6, 40 Abs 1 und 3, 42 Abs 1, 7, 8, 10 und 11 SchUG-BKV | `auszeichnung_braucht_ausgleich`, `genuegend_nur_bestanden`, `verbleibende_wiederholungen`

namespace AustrianLawLean.SchUGBKV.Pruefungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SchUGBKV.Aufnahme (abTag)
open AustrianLawLean.Grundlagen.Fristende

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

/-- @key 10010057/p40/abs1, 10010057/p36/abs2/satz3
    § 40 Abs 1 mit § 36 Abs 2: höchstens drei Wiederholungen; jede genommene Wiederholung und jedes nicht gerechtfertigte
    Fernbleiben (ohne zulässige Zurücknahme des Antrags) kostet eine. Beim Fernbleiben von der mündlichen Kompensationsprüfung
    geht nach § 36 Abs 2 diese verloren; dafür gilt die Funktion nicht. -/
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

/-! ## Vorgezogene Teilprüfungen und Kompensation (§§ 35 Abs 3, 38 Abs 5, 40 Abs 3) -/

/-- @key 10010057/p35/abs3
    § 35 Abs 3: Teilprüfungen vor dem ersten Hauptprüfungstermin auf Antrag, wenn die Unterrichtsgegenstände positiv
    abgeschlossen sind oder in ihnen Modulprüfungen (§ 23a) bestanden wurden. `vorHaupttermin`: Die Teilprüfung liegt vor dem
    Termin der erstmaligen Zulassung zur Hauptprüfung. -/
def vorgezogenZulaessig (antrag vorHaupttermin gegenstaendePositiv modulpruefungen : Bool) : Bool :=
  antrag && vorHaupttermin && (gegenstaendePositiv || modulpruefungen)

example : vorgezogenZulaessig true true false true = true ∧ vorgezogenZulaessig true true true false = true ∧
    vorgezogenZulaessig false true true true = false ∧ vorgezogenZulaessig true false true true = false ∧
    vorgezogenZulaessig true true false false = false := by decide

/-- @key 10010057/p38/abs5/satz2
    § 38 Abs 5 Satz 2: Nach negativer Klausurarbeit und mündlicher Kompensationsprüfung lautet das Prüfungsgebiet auf
    „Befriedigend“ (3), „Genügend“ (4) oder „Nicht genügend“ (5). -/
def kompensationsnoteMoeglich (note : Nat) : Bool := decide (3 ≤ note) && decide (note ≤ 5)

example : kompensationsnoteMoeglich 2 = false ∧ kompensationsnoteMoeglich 3 = true ∧ kompensationsnoteMoeglich 5 = true ∧
    kompensationsnoteMoeglich 6 = false := by decide

/-- @key 10010057/p40/abs3/satz1
    § 40 Abs 3 Satz 1: Gelten für die Wiederholung noch die Prüfungsvorschriften des ersten Antretens? Drei Jahre ab diesem;
    fällt das Ende auf einen freien Tag, ist die Verschiebung offen. Der Satz gilt für Teilprüfungen der Vorprüfung und nicht
    standardisierte Prüfungsgebiete; für standardisierte `none`. -/
def alteVorschriften (r : Regel) (k : Fristkalender) (standardisiert : Bool) (erstesAntreten wiederholung : Datum) :
    Option Wertung :=
  let t := Datum.toTag (Datum.plusJahre erstesAntreten 3)
  if standardisiert then none else some ((Ende.aus t (r.verschiebe k true t)).rechtzeitig (Datum.toTag wiederholung))

example : alteVorschriften .art5 { freieTage := [], keineFeiertage := [] } false ⟨2023, 6, 7⟩ ⟨2026, 6, 7⟩ = some .ja ∧
    alteVorschriften .art5 { freieTage := [], keineFeiertage := [] } false ⟨2023, 6, 7⟩ ⟨2026, 6, 8⟩ = some .offen ∧
    alteVorschriften .art5 { freieTage := [], keineFeiertage := [] } false ⟨2023, 6, 7⟩ ⟨2026, 6, 9⟩ = some .nein ∧
    alteVorschriften .art5 { freieTage := [], keineFeiertage := [] } true ⟨2023, 6, 7⟩ ⟨2026, 6, 7⟩ = none := by decide +kernel

/-! ## Externistenprüfungen (§ 42 Abs 1, 7, 8, 11) -/

/-- @key 10010057/p42/abs1/s1
    § 42 Abs 1 letzter Satz: An Schulen und Sonderformen für Berufstätige nur dann, wenn es keinen vergleichbaren Lehrplan einer
    Tagesform gibt. Notwendige Bedingung: `true` heißt nur, dass dieser Satz nicht entgegensteht. -/
def externistenAnBerufstaetigenformNichtAusgeschlossen (vergleichbareTagesform : Bool) : Bool := !vergleichbareTagesform

/-- @key 10010057/p42/abs7, 10010057/p42/abs8
    § 42 Abs 7 und 8: Aufnahmsvoraussetzungen der Ausbildung; bei praktischer Unterweisung im Lehrplan zusätzlich der Nachweis
    der Fertigkeiten. Notwendige Voraussetzungen, keine Zulassung: Der Schlussteil des Abs 1, die Zulassungsprüfungen (Abs 5) und Abs 12
    sind nicht geprüft. -/
def externistenZulassungVoraussetzungen (aufnahmsvoraussetzungen praktisch fertigkeitenNachgewiesen : Bool) : Bool :=
  aufnahmsvoraussetzungen && (!praktisch || fertigkeitenNachgewiesen)

/-- @key 10010057/p42/abs11
    § 42 Abs 11: Befreiung von einem Prüfungsgebiet auf Antrag bei Nachweis durch Zeugnis einer öffentlichen Schule, einer
    Schule mit Öffentlichkeitsrecht oder ein Externistenprüfungszeugnis. -/
def externistenBefreiung (antrag zeugnisNachweis : Bool) : Bool := antrag && zeugnisNachweis

example : externistenAnBerufstaetigenformNichtAusgeschlossen true = false ∧ externistenAnBerufstaetigenformNichtAusgeschlossen false = true ∧
    externistenZulassungVoraussetzungen true true false = false ∧ externistenZulassungVoraussetzungen true true true = true ∧
    externistenZulassungVoraussetzungen true false false = true ∧ externistenZulassungVoraussetzungen false false true = false ∧
    externistenBefreiung true true = true ∧ externistenBefreiung false true = false ∧
    externistenBefreiung true false = false := by decide

def vorgezogenStichtag (antragstag : Datum) (antrag vor positiv module : Bool) : Option Bool :=
  abTag ⟨2017, 9, 16⟩ antragstag (vorgezogenZulaessig antrag vor positiv module)

def kompensationsnoteStichtag (haupttermin note : Nat) : Option Bool :=
  if 2017 ≤ haupttermin then some (kompensationsnoteMoeglich note) else none

def alteVorschriftenStichtag (r : Regel) (k : Fristkalender) (standardisiert : Bool) (erstesAntreten wiederholung : Datum) :
    Option Wertung :=
  if Datum.le ⟨2021, 12, 31⟩ wiederholung then alteVorschriften r k standardisiert erstesAntreten wiederholung else none

def externistenZulassungVoraussetzungenStichtag (antrag : Datum) (voraussetzungen praktisch nachgewiesen : Bool) : Option Bool :=
  abTag ⟨2021, 8, 25⟩ antrag (externistenZulassungVoraussetzungen voraussetzungen praktisch nachgewiesen)

example : vorgezogenStichtag ⟨2017, 9, 15⟩ true true true true = none ∧
    vorgezogenStichtag ⟨2017, 9, 16⟩ true true true true = some true ∧
    kompensationsnoteStichtag 2016 3 = none ∧ kompensationsnoteStichtag 2017 3 = some true ∧
    alteVorschriftenStichtag .art5 { freieTage := [], keineFeiertage := [] } false ⟨2018, 1, 1⟩ ⟨2021, 1, 1⟩ = none ∧
    alteVorschriftenStichtag .art5 { freieTage := [], keineFeiertage := [] } false ⟨2023, 1, 1⟩ ⟨2024, 1, 1⟩ = some .ja ∧
    externistenZulassungVoraussetzungenStichtag ⟨2021, 8, 24⟩ true false false = none ∧
    externistenZulassungVoraussetzungenStichtag ⟨2021, 8, 25⟩ true false false = some true := by decide +kernel

/-! ## Termine (§§ 35 Abs 4, 38 Abs 2) -/

/-- @key 10010057/p35/abs4/s1
    § 35 Abs 4 letzter Satz: Zwischen letzter Klausurarbeit und Beginn der mündlichen Prüfung mindestens zwei Wochen.
    `tage` ist der Abstand der beiden Kalendertage. Ob der Zeitraum darüber hinaus ‚angemessen‘ ist, bleibt offen; ein `ja`
    sagt nur, dass das Mindestmaß eingehalten ist. -/
def mindestabstandEingehalten (tage : Nat) : Wertung :=
  if 15 ≤ tage then .ja else if tage ≤ 13 then .nein else .offen

example : mindestabstandEingehalten 13 = .nein ∧ mindestabstandEingehalten 14 = .offen ∧ mindestabstandEingehalten 15 = .ja := by
  decide

/-- @key 10010057/p38/abs2/satz2
    § 38 Abs 2: Gilt die abschließende Arbeit als nicht beurteilt? `terminEnde`: Ende des Prüfungstermins des ersten Antretens zur
    Hauptprüfung; `erfolgt`: Tag, an dem Abgabe bzw. Präsentation und Diskussion erfolgten. Fällt das Ende der drei Jahre auf
    einen freien Tag, ist die Verschiebung offen. -/
def arbeitNichtBeurteilt (r : Regel) (k : Fristkalender) (terminEnde erfolgt : Datum) : Wertung :=
  let t := Datum.toTag (Datum.plusJahre terminEnde 3)
  Wertung.nicht ((Ende.aus t (r.verschiebe k true t)).rechtzeitig (Datum.toTag erfolgt))

/-- Wie `arbeitNichtBeurteilt`, nur für abschließende Prüfungen ab dem Haupttermin 2027 (`haupttermin`: Jahr). Maßgeblich ist der Haupttermin des erstmaligen Antretens (§ 69 Abs 25). -/
def arbeitStandStichtag (r : Regel) (k : Fristkalender) (haupttermin : Nat) (terminEnde erfolgt : Datum) : Option Wertung :=
  if 2027 ≤ haupttermin then some (arbeitNichtBeurteilt r k terminEnde erfolgt) else none

/-- Der 30. Juni 2030 ist ein Sonntag. -/
example : arbeitStandStichtag .art5 { freieTage := [], keineFeiertage := [] } 2026 ⟨2026, 6, 30⟩ ⟨2030, 1, 1⟩ = none ∧
    arbeitStandStichtag .art5 { freieTage := [], keineFeiertage := [] } 2027 ⟨2027, 6, 30⟩ ⟨2030, 6, 30⟩ = some .nein ∧
    arbeitStandStichtag .art5 { freieTage := [], keineFeiertage := [] } 2027 ⟨2027, 6, 30⟩ ⟨2030, 7, 1⟩ = some .offen ∧
    arbeitStandStichtag .art5 { freieTage := [], keineFeiertage := [] } 2027 ⟨2027, 6, 30⟩ ⟨2030, 7, 2⟩ = some .ja := by
  decide +kernel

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
