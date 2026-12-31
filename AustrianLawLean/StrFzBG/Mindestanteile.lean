import AustrianLawLean.Grundlagen.Datum

/-!
# Straßenfahrzeug-Beschaffungsgesetz: Mindestanteile sauberer Straßenfahrzeuge (§§ 5, 6 StrFzBG)

Titel: Straßenfahrzeug-Beschaffungsgesetz (Bund, Gesetzesnummer 20011618), Gesamtfassung in Kraft am 31. 12. 2026.

Fassung: § 5 (`NOR40236637`), § 6 (`NOR40275240`), § 7 (`NOR40275241`).

Frühere Fassungen von § 6 (`NOR40236638`) und § 7 (`NOR40236639`), in Kraft vom 28. 7. 2021 bis 27. 2. 2026, sind verglichen:
§ 6 Abs 1 Satz 1, Abs 2 und 3 sind wortgleich, neu ist nur Abs 1 Satz 2 (Rahmenvereinbarung). Aus § 7 ist der alte Abs 1
(Dreijahresbericht, erstmals bis 10. 2. 2029) entfallen, er wurde also nie fällig; die alten Abs 2 bis 6 sind die heutigen
Abs 1 bis 5. Die früheren Fassungen von § 2 Z 4 lit b und § 4 Z 2 (laut § 12 Abs 6 geändert) sind nicht verglichen; beide
gehen hier nur als Eingaben ein.

Zitate (RIS, CC BY 4.0):
* **§ 5 Abs 3 Satz 2:** „Der Mindestanteil an sauberen Straßenfahrzeugen für diesen Bezugszeitraum beträgt 38,5% für saubere leichte Straßenfahrzeuge, 10% für saubere schwere Straßenfahrzeuge der Klassen N 2 und N 3 und 45% für saubere schwere Straßenfahrzeuge der Klasse M 3 , wobei bei letzteren die Hälfte des Mindestanteils auf emissionsfreie schwere Straßenfahrzeuge entfällt.“
* **§ 5 Abs 4 Satz 2:** „Der Mindestanteil an sauberen Straßenfahrzeugen für diesen Bezugszeitraum beträgt 38,5% für saubere leichte Straßenfahrzeuge, 15% für saubere schwere Straßenfahrzeuge der Klassen N 2 und N 3 und 65% für saubere schwere Straßenfahrzeuge der Klasse M 3 , wobei bei letzteren die Hälfte des Mindestanteils auf emissionsfreie schwere Straßenfahrzeuge entfällt.“
* **§ 5 Abs 3 Satz 1 (Zeitraum):** „Der erste Bezugszeitraum umfasst den Zeitraum vom 3. August 2021 bis zum 31. Dezember 2025.“
* **§ 5 Abs 4 Satz 1 (Zeitraum):** „Der zweite Bezugszeitraum umfasst den Zeitraum vom 1. Jänner 2026 bis zum 31. Dezember 2030.“
* **§ 5 Abs 5:** „Jeder weitere Bezugszeitraum erfasst eine Zeitspanne von jeweils fünf Jahren, beginnend mit 1. Jänner 2031. Für die Mindestanteile dieser Bezugszeiträume ist Abs. 4 anzuwenden.“
* **§ 6 Abs 1 Satz 1:** „Bei Aufträgen und Konzessionsverträgen gemäß § 3 Z 1 bis 4 sind die beschafften, einzusetzenden oder nachzurüstenden Straßenfahrzeuge jenem Bezugszeitraum zuzurechnen, in dem die Zuschlagserteilung im betreffenden Vergabeverfahren erfolgt.“
* **§ 7 Abs 1 (Termin):** „… hat bis zum 10. Februar nach Ende des jeweiligen Bezugszeitraumes der Bundesministerin für Justiz … einen gesonderten Gesamtbericht gemäß Anhang III zu übermitteln.“

Zählweise (Annahme): Ein Bezugszeitraum endet mit seinem letzten Tag, die Anteile gelten als erreicht, wenn der
Anteil der sauberen Fahrzeuge den Promille-Satz mindestens erreicht (`p * gesamt ≤ 1000 * sauber`, Untergrenze).
Die Anteile sind in Promille gerechnet (1000 = 100 %), damit keine Brüche entstehen; 38,5 % sind 385 Promille,
die Hälfte von 45 % sind 225 Promille.

Lesart (nicht im Gesetz entschieden): § 5 Abs 1 spricht vom „Anteil aller … Straßenfahrzeuge“ und Abs 3 und 4 nennen je
Kategorie einen Satz. Das Modell prüft jede Kategorie für sich (`ergebnis`, Beispiel `lesart_je_kategorie`). Eine Zusammenrechnung
über alle Fahrzeuge wäre eine andere Lesart; sie ist nicht modelliert. Eine Kategorie ohne
Fahrzeuge zählt nicht (`nichtBerechenbar`, kein Anteil zu messen; Lesart).

## Geltungsbeginn

§ 12 Abs 2 und 3 erfassen Aufträge und Dienstleistungsaufträge, deren Bekanntmachung, Einleitung oder Zuschlag nach dem
2. August 2021 liegt (`giltFuer`). Die Zeiträume des § 5 beginnen am 3. 8. 2021; `zeitraumFuer` liefert `none` davor.
§ 6 Abs 1 Satz 2 (die Zuschlagserteilung zum Abschluss einer Rahmenvereinbarung zählt nicht) gilt seit 28. 2. 2026
(`NOR40275240`). Für einen solchen Zuschlag davor liefert `zurechnungFuer` `nichtGeregelt`; für alle anderen Zuschläge
ist der Text unverändert.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (Justiz, Vwgh, Vfgh, Bvwg, Lvwg) nach dem Titel des Gesetzes mit § 5 und § 6: jeweils 0 Treffer.
Deshalb hier kein Rechtssatz, und keine Lesart stützt sich auf eine Entscheidung.

## Spannungen

Keine.

## Befunde

* Die Anteile je Kategorie sind keine einfachen Zahlen: 38,5 % für leichte Fahrzeuge gelten in beiden Bezugszeiträumen,
  der Satz für schwere Fahrzeuge steigt von 10 auf 15 %, der für M3 von 45 auf 65 %, und die Hälfte des M3-Satzes muss
  emissionsfrei sein (`m3Emissionsfrei_halb`).
* Die Grenze ist scharf: 385 saubere von 1000 leichten Fahrzeugen erreichen den Satz; 384 nicht (`anteil_grenze_leicht`).
* Eine Erhöhung der sauberen Fahrzeuge kann einen Anteil nie verschlechtern (`strfzbg_anteil_monoton`).

## Nicht modelliert

* § 1 (Regelungsgegenstand), § 2 (Begriffsbestimmungen, mit Klassen und CO2-Grenzen): Eingaben; ob ein Fahrzeug sauber
  ist, entscheidet sich nach § 2 Z 4 und Anhang I (Emissionsgrenzwerte, mit strengeren Werten ab 1. 1. 2026). Beides ist nicht
  gerechnet: die Zahl der sauberen Fahrzeuge ist eine Eingabe, die diese Prüfung schon enthalten muss.
* § 3 (Geltungsbereich) und § 4 (Ausnahmen): die Vergabe- und Einsatzarten sind Eingaben; die Schwellenwerte des
  BVergG 2018 sind in `BVergG/Schwellenwerte.lean` gerechnet und hier nicht übernommen.
* § 5 Abs 2 (Erfassungsgemeinschaft nachweisen): die Vereinbarung ist eine Tatsache; ihre Wirkung steht in § 9 Abs 2.
* § 12 Abs 4 (Rahmenvereinbarungen und dynamische Beschaffungssysteme mit Bekanntmachung vor dem 2. 8. 2021): Ausnahme vom Geltungsbereich, nicht als Eingabe modelliert; `giltFuer` prüft nur das Datum.
* § 6 Abs 2 (Nachrüstung, Meldung über die Nachrüstung) und Abs 3 (Vertragsänderung, Gerichtsentscheidung): die
  Zurechnung der Nachrüstung nimmt das Datum der Meldung, des Abschlusses oder der Änderung als Eingabe auf; hier
  nicht gesondert gerechnet.
* § 7 Abs 3 bis 5 (Darstellung der Länder, zentrales Meldesystem, Umsetzungsbericht) und Anhang III (Berichtsdaten): kein
  Rechenschritt; der Termin der Abs 1 und 2 steht in `berichtTermin`.
* § 10, § 11 (Verweisungen, Vollziehung), § 12 Abs 5 (Umsetzungshinweis): keine Rechtsfolge, die hier gerechnet würde.
  § 12 Abs 6 (Fassung 2026 der §§ 2, 4, 6 Abs 1, 7, 8 Z 2 und 12 Abs 5, in Kraft mit der Kundmachung)
  ist als Fassungsfrage nicht modelliert.

## Modellfassung

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StrFzBG

open AustrianLawLean.Grundlagen

-- Modultabelle: §§ 5, 6, 7 Straßenfahrzeug-Beschaffungsgesetz | `m3Emissionsfrei_halb`, `anteil_grenze_leicht`, `lesart_je_kategorie`, `zeitraum_erster_beginn`, `berichtTermin_2025`

/-- Die Kategorien, für die § 5 einen Anteil nennt. `m3Emissionsfrei` ist der Teil der M3-Anteile, den emissionsfreie
Fahrzeuge erfüllen müssen (§ 5 Abs 3 und 4: die Hälfte des Mindestanteils der Klasse M3). -/
inductive Kategorie where
  /-- Saubere leichte Straßenfahrzeuge der Klassen M1, M2 oder N1. -/
  | leicht
  /-- Saubere schwere Straßenfahrzeuge der Klassen N2 und N3. -/
  | schwerN
  /-- Saubere schwere Straßenfahrzeuge der Klasse M3. -/
  | m3
  /-- Emissionsfreie schwere Straßenfahrzeuge der Klasse M3 (Teil der M3-Fahrzeuge). -/
  | m3Emissionsfrei
  deriving DecidableEq, Repr

/-- Die Bezugszeiträume des § 5. `weitere` sind die Zeiträume ab dem 1. 1. 2031 zu je fünf Jahren (§ 5 Abs 5). -/
inductive Bezugszeitraum where
  /-- Vom 3. 8. 2021 bis zum 31. 12. 2025 (§ 5 Abs 3). -/
  | erster
  /-- Vom 1. 1. 2026 bis zum 31. 12. 2030 (§ 5 Abs 4). -/
  | zweiter
  /-- Ab dem 1. 1. 2031, je fünf Jahre (§ 5 Abs 5). -/
  | weitere
  deriving DecidableEq, Repr

/-- Die Mindestanteile in Promille (1000 = 100 %) je Bezugszeitraum und Kategorie.
@key 20011618/p5/abs3
@key 20011618/p5/abs4
@key 20011618/p5/abs5 -/
def mindestPromille : Bezugszeitraum → Kategorie → Nat
  | .erster, .leicht => 385
  | .erster, .schwerN => 100
  | .erster, .m3 => 450
  | .erster, .m3Emissionsfrei => 225
  | _, .leicht => 385
  | _, .schwerN => 150
  | _, .m3 => 650
  | _, .m3Emissionsfrei => 325

/-- Die Hälfte des M3-Anteils entfällt auf emissionsfreie Fahrzeuge (§ 5 Abs 3 und 4, letzter Halbsatz): der
emissionsfreie Satz mal zwei ist der M3-Satz, in jedem Bezugszeitraum. -/
theorem m3Emissionsfrei_halb (z : Bezugszeitraum) :
    2 * mindestPromille z .m3Emissionsfrei = mindestPromille z .m3 := by
  cases z <;> rfl

/-- Der Bezugszeitraum, dem ein Datum zugehört: der erste vom 3. 8. 2021 bis 31. 12. 2025, der zweite vom 1. 1. 2026 bis
31. 12. 2030, danach `weitere`; davor `none`. Welcher Tag einzusetzen ist, sagt § 6: bei Aufträgen und Konzessionsverträgen
nach § 3 Z 1 bis 4 der Tag der Zuschlagserteilung (Abs 1); für ein nachgerüstetes Fahrzeug einer Dienstleistung nach § 3 Z 2
oder 3 der Tag, an dem der Auftraggeber die Meldung über die Nachrüstung erhält, und bei § 3 Z 5 der Abschluss der
Nachrüstung (Abs 2).
@key 20011618/p6/abs2
@nicht-modelliert 20011618/p5/abs2: Erfassungsgemeinschaft nachweisen: die Vereinbarung ist eine Tatsache, ihre Wirkung steht in § 9 Abs 2 (`Bussgeld.lean`).
@nicht-modelliert 20011618/p6/abs3: nachträgliche Änderung der Zahl durch Vertrag oder Gericht: Eingabe der Zahlen, keine eigene Rechnung.
@key 20011618/p5/abs3 -/
def zeitraumFuer (d : Datum) : Option Bezugszeitraum :=
  if Datum.le ⟨2021, 8, 3⟩ d && Datum.le d ⟨2025, 12, 31⟩ then some .erster
  else if Datum.le ⟨2026, 1, 1⟩ d && Datum.le d ⟨2030, 12, 31⟩ then some .zweiter
  else if Datum.le ⟨2031, 1, 1⟩ d then some .weitere
  else none

/-- § 12 Abs 2 und 3: das Gesetz gilt für Aufträge, deren Bekanntmachung oder Einleitung nach dem 2. 8. 2021 liegt, bei
Nachrüstungen und Dienstleistungsaufträgen deren Zuschlag oder Abschluss. Das Datum `d` ist die Eingabe, die dafür gilt;
`zeitraumFuer` prüft diese Voraussetzung nicht. Rahmenvereinbarungen und dynamische Systeme sind nicht modelliert (§ 12 Abs 4). -/
def giltFuer (d : Datum) : Bool := Datum.lt ⟨2021, 8, 2⟩ d

theorem giltFuer_2_8_2021 : giltFuer ⟨2021, 8, 2⟩ = false := by decide

theorem giltFuer_3_8_2021 : giltFuer ⟨2021, 8, 3⟩ = true := by decide

/-- Stichtag 28. 2. 2026: ab diesem Tag sagt § 6 Abs 1 Satz 2, dass der Zuschlag zum Abschluss einer Rahmenvereinbarung
nicht zählt (`NOR40275240`). -/
def stichtagZurechnung : Datum := ⟨2026, 2, 28⟩

/-- Ergebnis der Zurechnung eines Zuschlags nach § 6 Abs 1. -/
inductive Zurechnung where
  /-- Die Fahrzeuge zählen in diesem Bezugszeitraum. -/
  | zeitraum (z : Bezugszeitraum)
  /-- Der Zuschlag schließt eine Rahmenvereinbarung ab und zählt nicht (§ 6 Abs 1 Satz 2). -/
  | zaehltNicht
  /-- Abschluss einer Rahmenvereinbarung vor dem 28. 2. 2026: die damalige Fassung sagt dazu nichts. -/
  | nichtGeregelt
  /-- Vor dem 3. 8. 2021 gibt es keinen Bezugszeitraum. -/
  | keinZeitraum
  deriving DecidableEq, Repr

/-- Zurechnung eines Zuschlags: § 6 Abs 1. `abschlussRahmenvereinbarung` sagt, ob der Zuschlag nur eine Rahmenvereinbarung
abschließt.
@key 20011618/p6/abs1 -/
def zurechnungFuer (d : Datum) (abschlussRahmenvereinbarung : Bool) : Zurechnung :=
  match zeitraumFuer d with
  | none => .keinZeitraum
  | some z =>
    if abschlussRahmenvereinbarung then
      if Datum.lt d stichtagZurechnung then .nichtGeregelt else .zaehltNicht
    else .zeitraum z

theorem zurechnung_vor_2026 : zurechnungFuer ⟨2025, 12, 31⟩ false = .zeitraum .erster := by decide

theorem zurechnung_ab_2026 : zurechnungFuer ⟨2026, 2, 28⟩ false = .zeitraum .zweiter := by decide

theorem zurechnung_rahmen_vor : zurechnungFuer ⟨2026, 2, 27⟩ true = .nichtGeregelt := by decide

theorem zurechnung_rahmen_ab : zurechnungFuer ⟨2026, 2, 28⟩ true = .zaehltNicht := by decide

theorem zurechnung_vor_gesetz : zurechnungFuer ⟨2021, 8, 2⟩ false = .keinZeitraum := by decide

theorem zeitraum_vor_2021 : zeitraumFuer ⟨2021, 8, 2⟩ = none := by decide

theorem zeitraum_erster_beginn : zeitraumFuer ⟨2021, 8, 3⟩ = some .erster := by decide

theorem zeitraum_erster_ende : zeitraumFuer ⟨2025, 12, 31⟩ = some .erster := by decide

theorem zeitraum_zweiter_beginn : zeitraumFuer ⟨2026, 1, 1⟩ = some .zweiter := by decide

theorem zeitraum_zweiter_ende : zeitraumFuer ⟨2030, 12, 31⟩ = some .zweiter := by decide

theorem zeitraum_weitere : zeitraumFuer ⟨2031, 1, 1⟩ = some .weitere := by decide

/-- Die Zahlen eines Bezugszeitraums (§ 5 Abs 1, § 6): je Kategorie die Gesamtzahl und die sauberen Fahrzeuge. Alle
Zahlen sind Eingaben. Nachrüstungen zählen mit (§ 5 Abs 1 letzter Satz). -/
structure Bestand where
  /-- Leichte Straßenfahrzeuge insgesamt. -/
  leichtGesamt : Nat
  /-- Davon saubere leichte Straßenfahrzeuge. -/
  leichtSauber : Nat
  /-- Schwere Straßenfahrzeuge der Klassen N2 und N3 insgesamt. -/
  schwerGesamt : Nat
  /-- Davon saubere. -/
  schwerSauber : Nat
  /-- Schwere Straßenfahrzeuge der Klasse M3 insgesamt. -/
  m3Gesamt : Nat
  /-- Davon saubere (einschließlich der emissionsfreien). -/
  m3Sauber : Nat
  /-- Davon emissionsfreie (sie sind in `m3Sauber` enthalten). -/
  m3Emissionsfrei : Nat
  deriving DecidableEq, Repr

/-- Die Eingaben widersprechen sich: mehr saubere als Fahrzeuge, oder mehr emissionsfreie M3 als saubere M3. -/
def Bestand.moeglich (b : Bestand) : Bool :=
  decide (b.leichtSauber ≤ b.leichtGesamt) && decide (b.schwerSauber ≤ b.schwerGesamt) &&
    decide (b.m3Sauber ≤ b.m3Gesamt) && decide (b.m3Emissionsfrei ≤ b.m3Sauber)

/-- Ergebnis der Prüfung nach § 5 Abs 1. `verfehlt`: mindestens ein Anteil ist unterschritten. `unmoeglich`: die
Eingaben widersprechen sich. `nichtBerechenbar`: keine Fahrzeuge, also kein Anteil zu messen. -/
inductive Ergebnis where
  | eingehalten
  | verfehlt
  | unmoeglich
  | nichtBerechenbar
  deriving DecidableEq, Repr

/-- Ein Anteil ist erreicht, wenn die sauberen Fahrzeuge den Promille-Satz mindestens ausmachen. Ohne Fahrzeuge
(`gesamt = 0`) gibt es keinen Anteil: `none`.
@key 20011618/p5/abs1 -/
def anteilErreicht (p gesamt sauber : Nat) : Option Bool :=
  if gesamt = 0 then none else some (decide (p * gesamt ≤ 1000 * sauber))

/-- Die vier Prüfungen des § 5 Abs 3 bis 5 für einen Bezugszeitraum (Lesart: je Kategorie, siehe Dateikopf). -/
def pruefungen (z : Bezugszeitraum) (b : Bestand) : List (Option Bool) :=
  [ anteilErreicht (mindestPromille z .leicht) b.leichtGesamt b.leichtSauber,
    anteilErreicht (mindestPromille z .schwerN) b.schwerGesamt b.schwerSauber,
    anteilErreicht (mindestPromille z .m3) b.m3Gesamt b.m3Sauber,
    anteilErreicht (mindestPromille z .m3Emissionsfrei) b.m3Gesamt b.m3Emissionsfrei ]

/-- Das Ergebnis nach § 5 Abs 1 mit der Lesart je Kategorie: ein unterschrittener Anteil macht das Ganze `verfehlt`;
sonst ist es `eingehalten`, wenn ein Anteil gemessen wurde; sonst `nichtBerechenbar`.
@key 20011618/p5/abs1 -/
def ergebnis (z : Bezugszeitraum) (b : Bestand) : Ergebnis :=
  if !b.moeglich then .unmoeglich
  else if (pruefungen z b).any (fun x => decide (x = some false)) then .verfehlt
  else if (pruefungen z b).any (fun x => decide (x = some true)) then .eingehalten
  else .nichtBerechenbar

/-- Ein Anteil, der erreicht ist, bleibt erreicht, wenn mehr der Fahrzeuge sauber sind. -/
theorem strfzbg_anteil_monoton (p g s s' : Nat) (h : s ≤ s') (hg : anteilErreicht p g s = some true) :
    anteilErreicht p g s' = some true := by
  unfold anteilErreicht at hg ⊢
  by_cases h0 : g = 0
  · simp [h0] at hg
  · simp only [h0, ↓reduceIte, Option.some.injEq, decide_eq_true_eq] at hg ⊢
    exact Nat.le_trans hg (Nat.mul_le_mul_left 1000 h)

/-- Die Grenzen der Sätze des § 5 Abs 3 und 4 für schwere Fahrzeuge, Busse und emissionsfreie Busse, je mit 1000
Fahrzeugen: erster Zeitraum 10, 45 und 22,5 %, zweiter Zeitraum 15, 65 und 32,5 %. -/
theorem anteil_grenzen_schwer :
    ergebnis .erster ⟨0, 0, 1000, 100, 1000, 450, 225⟩ = .eingehalten ∧
    ergebnis .erster ⟨0, 0, 1000, 99, 0, 0, 0⟩ = .verfehlt ∧
    ergebnis .erster ⟨0, 0, 0, 0, 1000, 449, 225⟩ = .verfehlt ∧
    ergebnis .erster ⟨0, 0, 0, 0, 1000, 450, 224⟩ = .verfehlt ∧
    ergebnis .zweiter ⟨0, 0, 1000, 150, 1000, 650, 325⟩ = .eingehalten ∧
    ergebnis .zweiter ⟨0, 0, 1000, 149, 0, 0, 0⟩ = .verfehlt ∧
    ergebnis .zweiter ⟨0, 0, 0, 0, 1000, 649, 325⟩ = .verfehlt ∧
    ergebnis .zweiter ⟨0, 0, 0, 0, 1000, 650, 324⟩ = .verfehlt := by
  decide

/-- Grenze: 385 saubere von 1000 leichten Fahrzeugen erreichen 38,5 %, 384 nicht. -/
theorem anteil_grenze_leicht :
    anteilErreicht 385 1000 385 = some true ∧ anteilErreicht 385 1000 384 = some false := by
  decide

/-- Der Bestand des Beispiels (zweiter Bezugszeitraum): alle Anteile knapp erreicht. -/
def bestandBeispiel : Bestand :=
  { leichtGesamt := 1000, leichtSauber := 385, schwerGesamt := 100, schwerSauber := 15,
    m3Gesamt := 20, m3Sauber := 13, m3Emissionsfrei := 7 }

/-- Beispiel für `eingehalten`: alle vier Anteile erreicht. -/
theorem ergebnis_eingehalten : ergebnis .zweiter bestandBeispiel = .eingehalten := by decide

/-- Beispiel für `verfehlt`: 384 statt 385 saubere leichte Fahrzeuge. -/
theorem ergebnis_verfehlt :
    ergebnis .zweiter { bestandBeispiel with leichtSauber := 384 } = .verfehlt := by decide

/-- Beispiel für `unmoeglich`: mehr saubere als Fahrzeuge. -/
theorem ergebnis_unmoeglich :
    ergebnis .zweiter { bestandBeispiel with leichtSauber := 1001 } = .unmoeglich := by decide

/-- Beispiel für `nichtBerechenbar`: keine Fahrzeuge. -/
theorem ergebnis_nichtBerechenbar :
    ergebnis .erster ⟨0, 0, 0, 0, 0, 0, 0⟩ = .nichtBerechenbar := by decide

/-- Lesart je Kategorie: zehn saubere von zehn leichten Fahrzeugen, aber kein sauberer schwerer Lkw. Die Kategorie
der schweren Fahrzeuge (10 % im ersten Zeitraum) ist verfehlt; eine Zusammenrechnung über alle zwanzig Fahrzeuge
wäre nach einer Zusammenrechnung (10 von 20 = 500 Promille) anders zu beurteilen; das ist nicht bewiesen. Der Satz beweist die Lesart je Kategorie, nicht die Zusammenrechnung. -/
theorem lesart_je_kategorie :
    ergebnis .erster ⟨10, 10, 10, 0, 0, 0, 0⟩ = .verfehlt := by decide

/-- § 7 Abs 1 und 2: der Bericht (auch der gemeinsame einer Erfassungsgemeinschaft) ist „bis zum 10. Februar nach Ende des
jeweiligen Bezugszeitraumes“ zu übermitteln, also bis zum 10. Februar des Jahres nach dem Ende. Die Funktion liefert immer
den rechnerischen Tag; ob er sich verschiebt, wenn er auf einen Samstag, Sonntag oder Feiertag fällt (2036: Sonntag), sagt
das Modell nicht.
@key 20011618/p7/abs1
@key 20011618/p7/abs2
@nicht-modelliert 20011618/p7/abs3: Darstellung der Berichte je Land bis 1. April, keine Rechtsfolge gerechnet.
@nicht-modelliert 20011618/p7/abs4: zentrales Meldesystem nach Verordnung, Verfahrensregel ohne Rechenschritt.
@nicht-modelliert 20011618/p7/abs5: Umsetzungsbericht der Bundesministerin, kein Rechenschritt. -/
def berichtTermin (ende : Datum) : Datum := ⟨ende.jahr + 1, 2, 10⟩

theorem berichtTermin_2025 : berichtTermin ⟨2025, 12, 31⟩ = ⟨2026, 2, 10⟩ := rfl

end AustrianLawLean.StrFzBG

/-! Keine Rechtsauskunft. Siehe README. -/
