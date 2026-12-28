import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausbildung in Gesundheitspsychologie und Klinischer Psychologie (§§ 7, 8, 11, 14, 15, 23, 24 Psychologengesetz 2013)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer 20008552.
Dokumentnummern (alle in Kraft seit 1. 7. 2014): § 7 `NOR40155193`, § 8 `NOR40155194`, § 11 `NOR40155238`,
§ 14 `NOR40155200`, § 15 `NOR40155201`, § 23 `NOR40155209`, § 24 `NOR40155210`; Einheit und Stunde: § 1 `NOR40155187`.

## Geltungsbeginn

Die §§ 7, 8, 11, 14, 15, 23 und 24 gelten seit 1. 7. 2014 (§ 50 Abs 4 Z 3, `NOR40271123`; § 11 Abs 5 schon seit
21. 12. 2013). § 48 (`NOR40161772`) lässt davor begonnene Ausbildungen nach altem oder neuem Recht zu Ende führen;
`imRahmen` gibt für sie `offen`. Die Zahlenprüfungen (`praxisErfuellt`, `anrechenbar`, `darfBeginnen`) gelten für
Ausbildungen nach neuem Recht.

## Wortlaut (Auszug)

* **§ 1 Abs 1 Z 6 und 7:** „„Einheit“ bezeichnet ein Zeitmaß von 45 Minuten.“ und „„Stunde “ bezeichnet ein Zeitmaß
  von 60 Minuten.“
* **§ 8 Abs 1 (Auszug):** „Der Erwerb der fachlichen Kompetenz erfolgt jeweils durch eine postgraduelle Ausbildung in
  Gesundheitspsychologie im Gesamtausmaß von 1940 Stunden oder in Klinischer Psychologie im Gesamtausmaß von
  2500 Stunden“
* **§ 8 Abs 2:** „Zumindest 500 Stunden der praktischen Fachausbildungstätigkeit gemäß Abs. 1 Z 2 lit. a oder lit. b
  sind gleichzeitig begleitend zur theoretischen Ausbildung im Grundmodul sowie im Aufbaumodul zu absolvieren.“
* **§ 11 Abs 2 Satz 1:** „Das höchst zulässige Ausmaß der Anrechnung von insgesamt 100 Einheiten darf jeweils ein
  Drittel der im allgemeinen theoretischen Teil (Grundmodul) sowie der im besonderen theoretischen Teil (Aufbaumodul)
  vorgeschriebenen Ausbildungsinhalte nicht überschreiten.“

## Lesarten

* **Anrechnung:** ‚Insgesamt 100 Einheiten‘ ist der Deckel für beide Module zusammen, ‚jeweils ein Drittel‘ ein
  zweiter Deckel je Modul (gemessen an den Mindesteinheiten 220 und 120). Gegenlesart: 100 Einheiten je Modul; dann
  wäre der erste Deckel neben den Dritteln (73 und 40) wirkungslos.
* **Zehn Jahre (§ 11 Abs 1 und 4):** Die Grenze ‚innerhalb der letzten zehn Jahre‘ gilt im Modell auch bei Wechsel oder
  Wiedereintritt, denn § 11 Abs 4 nennt nur die Beschränkungen des Abs 2 und 3. Gegenlesart: Abs 4 stellt ‚ausschließlich auf die
  Gleichwertigkeit‘ ab und lässt damit auch die Zehnjahresgrenze fallen.
* **Drittel:** Gemessen wird je Modul; die Lesart ‚ein Drittel je einzelnem Inhaltsblock‘ rechnet das Modell nicht.
* **Fünf Jahre:** Der fünfjährige Rahmen (§ 8 Abs 1) endet an dem durch Zahl entsprechenden Tag
  (§ 902 Abs 2 ABGB, analog) und wird um die Tage der berücksichtigungswürdigen Unterbrechung verlängert; eine
  Verschiebung auf einen Werktag rechnet das Modell nicht (bloßer Zeitablauf). § 8 Abs 3 spricht von Gründen für
  eine ‚mögliche‘ Überschreitung; das Modell verlängert den Rahmen bei einem genannten Grund ohne Ermessen.
* **Beginn vor dem 1. 7. 2014:** Wer die theoretische Ausbildung davor begonnen hat, kann nach altem oder neuem
  Recht fortsetzen (§ 48 Abs 1). Das Modell prüft nur die neuen Zahlen und gibt für diese Fälle `offen`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Justiz zu den §§ 35 und 37, 47 PlG 2013; VwGH, VfGH und Landesverwaltungsgerichte, Suchwort
‚PlG 2013‘ und ‚PsychologenG 2013‘): zu den hier modellierten Bestimmungen keine Entscheidung, die eine Lesart trägt oder widerlegt.

## Befunde

* **Die Zahlen gehen auf (`gesamtausmass_stimmt_plg`):** Die Einheiten zu 45 und die Stunden zu 60 Minuten ergeben für beide Fächer genau
  das Gesamtausmaß des § 8 Abs 1.

## Nicht modelliert

* § 11 Abs 3 (Anrechnung praktischer Tätigkeit, begrenzt durch § 8 Abs 2) und Abs 5 (Asylberechtigte ohne
  Nachweise); die Prüfungsregeln des § 12 außer der Wiederholung nach Abs 7 (in `PsychG.Anerkennung`); § 48 Abs 2, 4 und 5 (alte Ausbildung, Aufbaumodul für das
  zweite Fach).
* Die Themen der zwölf und fünf Inhaltsblöcke (§§ 14 und 23 Abs 2 und 3): geführt sind nur die Mindesteinheiten in
  der Reihenfolge der Ziffern.
* Die Aufteilung der praktischen Tätigkeit ‚zu möglichst gleichen Anteilen‘ auf die lit a bis d (§§ 15, 24 Abs 1 Z 1),
  die Personen für Anleitung, Fallsupervision und Selbsterfahrung samt
  Unvereinbarkeit (§§ 15, 24 Abs 2 bis 4), Prüfungen und Zertifikat (§ 12), Ausbildungseinrichtungen (§§ 9, 10),
  Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 7, 8, 11, 14, 15, 23, 24 Psychologengesetz 2013 | `gesamtausmass_stimmt_plg`, `module_tragen_340`, `gesamtdeckel_bindet_plg`, `beginnVor2014_offen`

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.PsychG.Ausbildung

/-- Die beiden Ausbildungen. -/
inductive Fach where
  /-- Gesundheitspsychologie. -/
  | gesundheit
  /-- Klinische Psychologie. -/
  | klinisch
  deriving DecidableEq, Repr

/-- Tag des Inkrafttretens der Ausbildungsbestimmungen (§ 50 Abs 4 Z 3). -/
def inkraft : Datum := ⟨2014, 7, 1⟩

/-- § 15 Abs 1 Z 1 und § 24 Abs 1 Z 1: Mindeststunden der praktischen Fachausbildungstätigkeit. -/
def mindestTaetigkeit : Fach → Nat
  | .gesundheit => 1553
  | .klinisch => 2098

/-- §§ 15, 24 Abs 1 Z 2: Mindesteinheiten Fallsupervision. -/
def mindestSupervision : Fach → Nat
  | .gesundheit => 100
  | .klinisch => 120

/-- §§ 15, 24 Abs 1 Z 2: davon Mindesteinheiten in Einzelsupervision. -/
def mindestEinzelsupervision : Fach → Nat
  | .gesundheit => 30
  | .klinisch => 40

/-- § 8 Abs 1 Z 2 lit a und b: Praxisblock in Stunden (Tätigkeit samt Supervision). -/
def praxisblockStunden : Fach → Nat
  | .gesundheit => 1628
  | .klinisch => 2188

/-- § 8 Abs 1: Gesamtausmaß in Stunden. -/
def gesamtStunden : Fach → Nat
  | .gesundheit => 1940
  | .klinisch => 2500

/-- §§ 14 und 23 Abs 2: Mindesteinheiten der zwölf Blöcke des Grundmoduls (Z 1 bis 12). -/
def grundmodulMinima : List Nat := [15, 15, 30, 15, 15, 30, 30, 15, 20, 10, 10, 15]

/-- §§ 14 und 23 Abs 3: Mindesteinheiten der fünf Blöcke des Aufbaumoduls (Z 1 bis 5). -/
def aufbaumodulMinima : Fach → List Nat
  | .gesundheit => [30, 30, 30, 15, 15]
  | .klinisch => [30, 15, 30, 30, 15]

/-- Jeder Block erreicht seine Mindesteinheiten (gleich viele Blöcke, Reihenfolge der Ziffern). -/
def bloeckeErfuellt : List Nat → List Nat → Bool
  | [], [] => true
  | m :: ms, e :: es => decide (m ≤ e) && bloeckeErfuellt ms es
  | _, _ => false

/-- **Konsistenz der Zahlen des Gesetzes:** 340 Theorieeinheiten, der Praxisblock und 76 Einheiten Selbsterfahrung
ergeben, in Minuten gerechnet, genau das Gesamtausmaß des § 8 Abs 1, für beide Fächer; und der Praxisblock ist genau
Tätigkeit plus Supervision. -/
theorem gesamtausmass_stimmt_plg (f : Fach) :
    340 * 45 + praxisblockStunden f * 60 + 76 * 45 = gesamtStunden f * 60 ∧
    mindestTaetigkeit f * 60 + mindestSupervision f * 45 = praxisblockStunden f * 60 := by
  cases f <;> decide

/-- Die Blöcke summieren sich zu den Modulzahlen des § 14 bzw. § 23: 220 und 120. -/
theorem blocksummen_plg (f : Fach) : grundmodulMinima.sum = 220 ∧ (aufbaumodulMinima f).sum = 120 := by
  cases f <;> decide

/-- Erfüllt jeder Block sein Minimum, erreicht das Modul auch die Summe der Minima. -/
theorem summe_ge_minima : ∀ (ms es : List Nat), bloeckeErfuellt ms es = true → ms.sum ≤ es.sum := by
  intro ms
  induction ms with
  | nil => intro es _; simp
  | cons m ms ih =>
    intro es h
    cases es with
    | nil => simp [bloeckeErfuellt] at h
    | cons e es =>
      simp only [bloeckeErfuellt, Bool.and_eq_true, decide_eq_true_eq] at h
      have := ih es h.2
      simp only [List.sum_cons]
      omega

/-- Wer alle Blöcke beider Module erfüllt, hat die 340 Einheiten des § 8 Abs 1 Z 1 erreicht. -/
theorem module_tragen_340 (f : Fach) (g a : List Nat) (hg : bloeckeErfuellt grundmodulMinima g = true)
    (ha : bloeckeErfuellt (aufbaumodulMinima f) a = true) : 340 ≤ g.sum + a.sum := by
  have h1 := summe_ge_minima _ _ hg
  have h2 := summe_ge_minima _ _ ha
  have h3 := blocksummen_plg f
  omega

/-- Praktische Ausbildung: Zahlen aus der Ausbildungsdokumentation (Stunden bzw. Einheiten). -/
structure Praxis where
  /-- Stunden der praktischen Fachausbildungstätigkeit. -/
  taetigkeit : Nat
  /-- Davon gleichzeitig zur theoretischen Ausbildung absolviert. -/
  begleitend : Nat
  /-- Einheiten Fallsupervision. -/
  supervision : Nat
  /-- Davon in Einzelsupervision. -/
  einzelsupervision : Nat
  /-- Einheiten Selbsterfahrung. -/
  selbsterfahrung : Nat
  /-- Davon Einzelselbsterfahrung bei höchstens zwei Personen. -/
  einzelselbsterfahrung : Nat
  /-- § 15 Abs 1 Z 1 lit d: Stunden mitarbeiter- und teambezogener Aufgaben (nur Gesundheitspsychologie). -/
  teamStunden : Nat
  /-- § 8 Abs 1 Z 2: Die Tätigkeit wird unter Anleitung im Rahmen von Arbeitsverhältnissen erbracht. -/
  imArbeitsverhaeltnis : Bool

/-- § 8 Abs 2 und §§ 15, 24 Abs 1: die Zahlen der praktischen Ausbildung. -/
def praxisErfuellt (f : Fach) (p : Praxis) : Bool :=
  decide (mindestTaetigkeit f ≤ p.taetigkeit) && decide (500 ≤ p.begleitend) &&
  decide (mindestSupervision f ≤ p.supervision) && decide (mindestEinzelsupervision f ≤ p.einzelsupervision) &&
  decide (76 ≤ p.selbsterfahrung) && decide (40 ≤ p.einzelselbsterfahrung) && p.imArbeitsverhaeltnis &&
  (match f with | .gesundheit => decide (300 ≤ p.teamStunden) | .klinisch => true)

/-- Genau die Mindestzahlen der Gesundheitspsychologie. -/
def musterPraxisGesundheit : Praxis := ⟨1553, 500, 100, 30, 76, 40, 300, true⟩

/-- Die Mindestzahlen reichen für Gesundheitspsychologie, für Klinische Psychologie nicht. -/
example : praxisErfuellt .gesundheit musterPraxisGesundheit = true ∧
    praxisErfuellt .klinisch musterPraxisGesundheit = false := by decide

/-- Eine Stunde unter jeder Grenze genügt nicht: 1552, 499, 99, 29, 75 oder 39. -/
example :
    praxisErfuellt .gesundheit { musterPraxisGesundheit with taetigkeit := 1552 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with begleitend := 499 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with supervision := 99 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with einzelsupervision := 29 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with selbsterfahrung := 75 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with einzelselbsterfahrung := 39 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with teamStunden := 299 } = false ∧
    praxisErfuellt .gesundheit { musterPraxisGesundheit with imArbeitsverhaeltnis := false } = false := by decide

/-- Klinische Psychologie: genau 2098, 500, 120, 40, 76 und 40. -/
example : praxisErfuellt .klinisch ⟨2098, 500, 120, 40, 76, 40, 0, true⟩ = true ∧
    praxisErfuellt .klinisch ⟨2097, 500, 120, 40, 76, 40, 0, true⟩ = false := by decide

/-- § 7: Voraussetzungen, um die Ausbildung zu beginnen. -/
structure Zulassung where
  /-- Darf die Bezeichnung „Psychologin“ oder „Psychologe“ führen (Z 1, siehe `PsychG.Berechtigung.berechtigt`). -/
  darfTitel : Wertung
  /-- ECTS empirisch-wissenschaftliche Psychologie (Z 2: mindestens 180). -/
  ectsEmpirisch : Nat
  /-- ECTS der in lit a bis d genannten Inhalte samt Praxisnachweis (Z 2: mindestens 75). -/
  ectsInhalte : Nat
  /-- Die Inhalte sind ‚zu möglichst gleichen Anteilen‘ absolviert (Wertung). -/
  gleicheAnteile : Wertung := .offen
  /-- Physische, psychische und persönliche Eignung gegenüber der Einrichtung nachgewiesen (Z 3). -/
  eignungNachgewiesen : Bool
  /-- Offenkundige Mängel der Eignung oder der Vertrauenswürdigkeit (Abs 2). -/
  offenkundigeMaengel : Bool

/-- § 7 Abs 1 und 2: darf die Ausbildung beginnen. -/
def darfBeginnen (z : Zulassung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (180 ≤ z.ectsEmpirisch) && decide (75 ≤ z.ectsInhalte) &&
      z.eignungNachgewiesen && !z.offenkundigeMaengel))
    (Wertung.und z.darfTitel z.gleicheAnteile)

/-- Feststehende Mängel schlagen offene Wertungen: unter 180 ECTS oder mit offenkundigen Mängeln heißt es „nein“. -/
theorem maengel_vor_offen_plg (z : Zulassung) (h : z.ectsEmpirisch < 180 ∨ z.offenkundigeMaengel = true) :
    darfBeginnen z = .nein := by
  unfold darfBeginnen
  rcases h with h | h
  · have : decide (180 ≤ z.ectsEmpirisch) = false := by simp; omega
    simp [this, Wertung.ofBool, Wertung.und]
  · simp [h, Wertung.ofBool, Wertung.und]

/-- Beispiel: alles erfüllt heißt „ja“, 74 ECTS Inhalte „nein“, offene Anteile „offen“. -/
example :
    darfBeginnen ⟨.ja, 180, 75, .ja, true, false⟩ = .ja ∧
    darfBeginnen ⟨.ja, 180, 74, .ja, true, false⟩ = .nein ∧
    darfBeginnen ⟨.ja, 180, 75, .offen, true, false⟩ = .offen := by decide

/-- § 8 Abs 3 Z 1 bis 7: Gründe, die eine Überschreitung der fünf Jahre rechtfertigen; `sonstiger` gehört nicht dazu. -/
inductive Unterbrechungsgrund where
  | erkrankung
  | praesenzdienst
  | zivildienst
  | beschaeftigungsverbot
  | karenz
  | familienhospiz
  | pflegekarenz
  | sonstiger
  deriving DecidableEq, Repr

/-- § 8 Abs 3: berücksichtigungswürdig sind alle Gründe der Z 1 bis 7. -/
def Unterbrechungsgrund.beruecksichtigt : Unterbrechungsgrund → Bool
  | .sonstiger => false
  | _ => true

/-- § 8 Abs 1 und 3: letzter Tag des Rahmens. `unterbrechungen` sind Grund und nachweislich notwendige Tage. -/
def rahmenEnde (aufnahme : Datum) (unterbrechungen : List (Unterbrechungsgrund × Nat)) : Datum :=
  (aufnahme.plusJahre 5).plusTage
    ((unterbrechungen.filter (fun u => u.1.beruecksichtigt)).map (fun u => u.2)).sum

/-- § 8 Abs 1: Die Ausbildung ist rechtzeitig abgeschlossen. Bei Aufnahme vor dem 1. 7. 2014 `offen` (§ 48 Abs 1
und 2: altes oder neues Recht, eigene Fristen), ebenso bei einem Abschluss vor der Aufnahme (unmögliche Eingabe). -/
def imRahmen (aufnahme abschluss : Datum) (unterbrechungen : List (Unterbrechungsgrund × Nat)) : Wertung :=
  if Datum.lt aufnahme inkraft then .offen
  else if Datum.lt abschluss aufnahme then .offen
  else Wertung.ofBool (Datum.le abschluss (rahmenEnde aufnahme unterbrechungen))

/-- Vor dem Inkrafttreten begonnene Ausbildungen beurteilt das Modell nicht. -/
theorem beginnVor2014_offen (a b : Datum) (u : List (Unterbrechungsgrund × Nat)) (h : Datum.lt a inkraft = true) :
    imRahmen a b u = .offen := by
  unfold imRahmen; rw [h]; rfl

/-- Aufnahme am 1. 10. 2020: bis 1. 10. 2025 rechtzeitig, am 2. nicht; 10 Tage Erkrankung verlängern bis 11. 10.,
10 Tage aus sonstigem Grund nicht. -/
example :
    imRahmen ⟨2020, 10, 1⟩ ⟨2025, 10, 1⟩ [] = .ja ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2025, 10, 2⟩ [] = .nein ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2025, 10, 11⟩ [(.erkrankung, 10)] = .ja ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2025, 10, 12⟩ [(.erkrankung, 10)] = .nein ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2025, 10, 2⟩ [(.sonstiger, 10)] = .nein ∧
    imRahmen ⟨2014, 6, 30⟩ ⟨2015, 1, 1⟩ [] = .offen ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2020, 9, 30⟩ [] = .offen ∧
    imRahmen ⟨2020, 10, 1⟩ ⟨2020, 10, 1⟩ [] = .ja := by decide +kernel

/-- §§ 14 und 23 Abs 1: Die theoretische Ausbildung dauert mindestens zwölf Monate ab der ersten Einheit. Ab dem
Jahrestag steht das fest; endet sie am Tag davor, hängt es davon ab, ob der erste Tag mitzählt (`offen`). -/
def theorieDauerErreicht (erste letzte : Datum) : Wertung :=
  if Datum.le (erste.plusMonate 12) letzte then .ja
  else if Datum.le (erste.plusMonate 12) letzte.folgetag then .offen
  else .nein

/-- Beispiel an der Grenze. -/
example : theorieDauerErreicht ⟨2023, 3, 15⟩ ⟨2024, 3, 15⟩ = .ja ∧
    theorieDauerErreicht ⟨2023, 3, 15⟩ ⟨2024, 3, 14⟩ = .offen ∧
    theorieDauerErreicht ⟨2023, 3, 15⟩ ⟨2024, 3, 13⟩ = .nein := by decide

/-- § 11 Abs 1 bis 4: Antrag auf Anrechnung theoretischer Einheiten. -/
structure Anrechnung where
  /-- Angerechnete Einheiten im Grundmodul. -/
  grund : Nat
  /-- Angerechnete Einheiten im Aufbaumodul. -/
  aufbau : Nat
  /-- Die Vorleistung wurde innerhalb der letzten zehn Jahre absolviert (Abs 1). -/
  letzteZehnJahre : Bool
  /-- Gleichwertigkeit (Abs 1, Wertung). -/
  gleichwertig : Wertung := .offen
  /-- Begründeter Wechsel der Einrichtung oder Wiedereintritt nach Ablauf der fünf Jahre (Abs 4 Z 1 und 2). -/
  wechselOderWiedereintritt : Bool

/-- § 11 Abs 2: höchstens 100 Einheiten insgesamt und je Modul höchstens ein Drittel (220 bzw. 120). -/
def innerhalbDeckel (a : Anrechnung) : Bool :=
  decide (a.grund + a.aufbau ≤ 100) && decide (3 * a.grund ≤ 220) && decide (3 * a.aufbau ≤ 120)

/-- § 11 Abs 1, 2 und 4: anrechenbar. Bei Wechsel oder Wiedereintritt **kann** von den Deckeln abgesehen werden
(Ermessen): Liegt die Anrechnung über den Deckeln, ist das Ergebnis dann `offen`, nie `ja`. -/
def anrechenbar (a : Anrechnung) : Wertung :=
  if !a.letzteZehnJahre then .nein
  else if innerhalbDeckel a then a.gleichwertig
  else if a.wechselOderWiedereintritt then Wertung.und a.gleichwertig .offen
  else .nein

/-- Die Drittel erlauben zusammen 113 Einheiten, der Gesamtdeckel nur 100: Er ist kein toter Buchstabe. -/
theorem gesamtdeckel_bindet_plg :
    3 * 73 ≤ 220 ∧ 3 * 40 ≤ 120 ∧ innerhalbDeckel ⟨73, 40, true, .ja, false⟩ = false ∧
    innerhalbDeckel ⟨60, 40, true, .ja, false⟩ = true := by decide

/-- Grenzen: 73 Einheiten im Grundmodul gehen, 74 nicht; im Aufbaumodul 40, nicht 41; zusammen 100, nicht 101. -/
example :
    anrechenbar ⟨73, 0, true, .ja, false⟩ = .ja ∧ anrechenbar ⟨74, 0, true, .ja, false⟩ = .nein ∧
    anrechenbar ⟨0, 40, true, .ja, false⟩ = .ja ∧ anrechenbar ⟨0, 41, true, .ja, false⟩ = .nein ∧
    anrechenbar ⟨60, 40, true, .ja, false⟩ = .ja ∧ anrechenbar ⟨61, 40, true, .ja, false⟩ = .nein ∧
    anrechenbar ⟨74, 0, true, .ja, true⟩ = .offen ∧ anrechenbar ⟨74, 0, true, .nein, true⟩ = .nein ∧
    anrechenbar ⟨10, 0, false, .ja, true⟩ = .nein := by decide

end AustrianLawLean.PsychG.Ausbildung
