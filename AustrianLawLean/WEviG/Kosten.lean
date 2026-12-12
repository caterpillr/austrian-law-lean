import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Wählerevidenz: Pauschalentschädigung des Bundes an die Gemeinden (§ 14 WEviG 2018)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Wählerevidenzgesetz 2018, BGBl. I Nr. 106/2016,
Gesetzesnummer 20009720). § 14 (`NOR40188290`, in Kraft seit 1. 1. 2018), § 19 Abs 1 Z 2 (`NOR40271278`).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 14 Abs 1 WEviG:** „Die durch die Führung der Wählerevidenz verursachten Kosten sind von den Gemeinden zu
  tragen. Der Bund hat an die Gemeinden jedoch hierfür jährlich eine Pauschalentschädigung in der Höhe von
  0,40 Euro (Anm. 1) pro zum 31. Dezember des vorangegangenen Jahres erfasster Person zu leisten.“ Die
  Anmerkung 1 im RIS-Text lautet: „gemäß BGBl. II Nr. 80/2023 ab 1.4.2023: 0,49 Euro gemäß BGBl. II Nr. 94/2026
  ab 1.5.2026: 0,54 Euro“.
* **§ 14 Abs 2 WEviG:** „Der in Abs. 1 festgesetzte Vergütungssatz vermindert oder erhöht sich, beginnend mit
  dem 1. Jänner 2019, jährlich in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik
  Österreich verlautbarten Verbraucherpreisindex 2015 oder des an seine Stelle tretenden Index gegenüber der
  für Jänner 2018 verlautbarten Indexzahl ergibt, wobei Änderungen der Indexzahlen solange nicht zu
  berücksichtigen sind, als sie zehn Prozent der für Jänner 2018 verlautbarten Indexzahl oder der in der
  Folge als Bemessungsgrundlage für eine Änderung des Vergütungssatzes herangezogene Indexzahl nicht
  übersteigen. Ändert sich der Vergütungssatz, so ist er auf einen ganzen Eurocent-Betrag zu runden und im
  Bundesgesetzblatt kundzumachen.“
* **§ 14 Abs 3 WEviG:** „Die Pauschalentschädigungen sind innerhalb von zwei Jahren nach dem in Abs. 1
  genannten Zeitpunkt an die Landeshauptmänner anzuweisen. Die Landeshauptmänner haben die
  Pauschalentschädigungen unverzüglich an die Gemeinden weiterzuleiten. Hat eine Anpassung nach Abs. 2
  stattgefunden, so ist für ein Kalenderjahr dennoch der am 31. Dezember dieses Jahres in Geltung gewesene
  Vergütungssatz anzuwenden.“
* **§ 14 Abs 4 WEviG:** „Die Pauschalentschädigung für die Stadt Wien ist innerhalb der in Abs. 3 bezeichneten
  Frist vom Bundesminister für Inneres anzuweisen.“
* **§ 19 Abs 1 WEviG:** „Dieses Bundesgesetz tritt in Kraft: 1. § 17 Abs. 1 mit 1. Jänner 2017; 2. die übrigen
  Bestimmungen mit 1. Jänner 2018.“

Der Betrag von 0,40 Euro gilt demnach seit dem 1. Jänner 2018; die Anmerkung 1 nennt die Kundmachungen der
Anpassungen.

## Rechtsprechung

Abgefragt (12. 12. 2026): `ris.py judikatur "WählerevidenzG 2018 §2"` bei VfGH, VwGH, BVwG und LVwG (nur ein
Rechtssatz des VfGH, zu §§ 1, 2). Zu § 14 WEviG 2018 gibt es im RIS keine Entscheidung (Volltextsuche
„Wählerevidenz Berichtigungsantrag“ beim VfGH: 3 Rechtssätze, keiner zu den Kosten). Keine Rechtsprechung
zu § 14 gefunden.

## Befunde

* **Die Sätze der Anmerkung 1 gelten je Kalenderjahr als der Satz vom 31. Dezember (`satzFuerJahr`,
  `satz_je_jahr`):** 2018 bis 2022 40 Cent, 2023 bis 2025 49 Cent, ab 2026 54 Cent. Die Anpassung vom
  1. April 2023 und die vom 1. Mai 2026 wirken damit für das ganze Kalenderjahr, in dem sie eintreten
  (**Lesart** des § 14 Abs 3 letzter Satz, siehe unten).
* **Der Satz der Tabelle fällt von Jahr zu Jahr nie (`satz_monoton`, für alle Jahre ab 2018);** die
  allgemeine Regel des Abs 2 kennt auch eine Verminderung (`aenderungBeruecksichtigt` rechnet beide Richtungen).
* **Die Zehn-Prozent-Schwelle ist scharf (`schwelle_grenze`):** Bei Bemessungsgrundlage 1000 ändert 1100 den
  Satz noch nicht, 1101 schon; nach unten ändert 900 noch nicht, 899 schon (Indexzahlen in Zehnteln, fiktives
  Beispiel).
* **Zwei Jahre (`anweisungsfrist_beispiel`):** Die Pauschale für das Jahr `J` ist spätestens bis zum Ablauf
  des 31. Dezember des Jahres `J + 1` anzuweisen (§ 14 Abs 3 Satz 1; Abs 1 nennt den 31. Dezember des Vorjahres
  als Zeitpunkt), bei einem freien Tag am Fristende der nächste Werktag.

## Lesarten und Annahmen

* **Welcher Satz gilt für ein Jahr?** § 14 Abs 3 letzter Satz: „für ein Kalenderjahr dennoch der am 31. Dezember
  dieses Jahres in Geltung gewesene Vergütungssatz“. Das Modell versteht „dieses Jahres“ als das Kalenderjahr,
  für das die Pauschale gezahlt wird. Dann gilt für 2023 der Satz von 49 Cent, obwohl er erst ab 1. April 2023
  gilt. Der Wortlaut sagt nicht ausdrücklich, ob „dieses Jahres“ das Jahr der Erfassung (31. Dezember des
  Vorjahres) oder das der Zahlung meint; das ist eine **Lesart**, keine Entscheidung. Eine Rechtsprechung dazu gibt
  es nicht (Abfrage oben).
* **Indexrechnung (Abs 2):** Das Modell enthält die Schwellenregel und die Rundung, nicht die Indexzahlen des
  Verbraucherpreisindex 2015 und nicht die Kundmachungen. Es rechnet den neuen Satz als
  `Satz in Abs 1 × aktuelle Indexzahl / Indexzahl Jänner 2018`, kaufmännisch auf ganze Cent gerundet
  (`neuerSatz`). Ob der Wortlaut („in dem Maß, das sich aus der Veränderung … gegenüber der für Jänner 2018
  verlautbarten Indexzahl ergibt“) das ausdrücklich so meint oder die Anpassung an der jeweils zuletzt
  herangezogenen Bemessungsgrundlage ansetzt, ist eine **Lesart**; die Beispiele verwenden erfundene
  Indexzahlen, nicht die kundgemachten (Kundmachungen BGBl. II Nr. 80/2023 und Nr. 94/2026: nicht gelesen).
* Die Zahl der erfassten Personen ist eine Eingabe.

## Nicht modelliert

* Die tatsächlichen Indexzahlen, die Kundmachung im Bundesgesetzblatt und das Verhältnis zur Pauschale nach
  § 15 Abs 1 EuWEG und § 21 Abs 1 VoBG (die BGBl. II Nr. 94/2026 gemeinsam anpasst).
* Die Weiterleitung durch die Landeshauptmänner (Abs 3 Satz 2) und die Anweisung für Wien (Abs 4).
* Die Zeit vor dem 1. Jänner 2018 (Wählerevidenzgesetz 1973): das Modell liefert dafür keinen Satz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEviG.Kosten

open Grundlagen Grundlagen.Datum

/-! ## Sätze nach Anmerkung 1 zu § 14 Abs 1 -/

/-- § 14 Abs 1 WEviG mit Anmerkung 1: Der Satz der Pauschalentschädigung in Cent je erfasster Person, der am Tag
    `d` in Geltung ist: 40 Cent seit 1. Jänner 2018 (§ 19 Abs 1 Z 2), 49 Cent ab 1. April 2023 (BGBl. II
    Nr. 80/2023), 54 Cent ab 1. Mai 2026 (BGBl. II Nr. 94/2026). `none`: vor dem 1. Jänner 2018 gilt dieses
    Gesetz nicht, das Modell nennt keinen Satz. -/
def satzAm (d : Datum) : Option Nat :=
  if le ⟨2026, 5, 1⟩ d then some 54
  else if le ⟨2023, 4, 1⟩ d then some 49
  else if le ⟨2018, 1, 1⟩ d then some 40
  else none

/-- § 14 Abs 3 letzter Satz WEviG (**Lesart**, siehe Dateikopf): Für das Kalenderjahr `jahr` gilt der Satz, der am
    31. Dezember dieses Jahres in Geltung war. -/
def satzFuerJahr (jahr : Nat) : Option Nat := satzAm ⟨jahr, 12, 31⟩

/-- § 14 Abs 1 WEviG: Die Pauschalentschädigung für das Kalenderjahr `jahr` in Cent, bei `erfasste` Personen, die am
    31. Dezember des vorangegangenen Jahres erfasst waren. `none`, wenn für das Jahr kein Satz gilt. -/
def pauschale (jahr erfasste : Nat) : Option Nat := (satzFuerJahr jahr).map (· * erfasste)

/-- Die Sätze nach Kalenderjahr (Lesart des Modells): bis 2017 keiner, 2018 bis 2022 40 Cent, 2023 bis 2025
    49 Cent, ab 2026 54 Cent. -/
theorem satz_je_jahr (jahr : Nat) :
    satzFuerJahr jahr =
      if 2026 ≤ jahr then some 54 else if 2023 ≤ jahr then some 49 else if 2018 ≤ jahr then some 40 else none := by
  simp only [satzFuerJahr, satzAm, le]
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  have e1 : (2026 < jahr ∨ 2026 = jahr ∧ (5 < 12 ∨ 5 = 12 ∧ 1 ≤ 31)) ↔ 2026 ≤ jahr := by omega
  have e2 : (2023 < jahr ∨ 2023 = jahr ∧ (4 < 12 ∨ 4 = 12 ∧ 1 ≤ 31)) ↔ 2023 ≤ jahr := by omega
  have e3 : (2018 < jahr ∨ 2018 = jahr ∧ (1 < 12 ∨ 1 = 12 ∧ 1 ≤ 31)) ↔ 2018 ≤ jahr := by omega
  simp only [e1, e2, e3]

/-- Der Satz fällt von Jahr zu Jahr nie (für die Jahre ab 2018 nach der Tabelle der Anmerkung 1). -/
theorem satz_monoton (j k a b : Nat) (hj : 2018 ≤ j) (hjk : j ≤ k)
    (hs1 : satzFuerJahr j = some a) (hs2 : satzFuerJahr k = some b) : a ≤ b := by
  rw [satz_je_jahr] at hs1 hs2
  by_cases h1 : 2026 ≤ j <;> by_cases h2 : 2023 ≤ j <;> by_cases h3 : 2026 ≤ k <;> by_cases h4 : 2023 ≤ k <;>
    simp_all <;> omega

/-- Beispiele (Nicht-Leerheit, jeder Ausgang): 2017 kein Satz, 2018 und 2022 je 40 Cent, 2023 und 2025 je
    49 Cent, 2026 54 Cent; bei 6 400 000 erfassten Personen sind das für 2026 3 456 000 Euro in Cent
    (345 600 000 Cent). -/
example :
    satzFuerJahr 2017 = none ∧ satzFuerJahr 2018 = some 40 ∧ satzFuerJahr 2022 = some 40 ∧
    satzFuerJahr 2023 = some 49 ∧ satzFuerJahr 2025 = some 49 ∧ satzFuerJahr 2026 = some 54 ∧
    pauschale 2026 6400000 = some 345600000 ∧ pauschale 2017 6400000 = none := by
  decide

/-- Die Grenzen der Anmerkung 1 beidseitig: der Satz von 49 Cent gilt am 1. April 2023, am 31. März 2023 noch
    nicht; der Satz von 54 Cent gilt am 1. Mai 2026, am 30. April 2026 noch nicht; 40 Cent gelten am 1. Jänner 2018,
    am 31. Dezember 2017 gilt kein Satz. -/
theorem satz_grenzen :
    satzAm ⟨2023, 3, 31⟩ = some 40 ∧ satzAm ⟨2023, 4, 1⟩ = some 49 ∧
    satzAm ⟨2026, 4, 30⟩ = some 49 ∧ satzAm ⟨2026, 5, 1⟩ = some 54 ∧
    satzAm ⟨2017, 12, 31⟩ = none ∧ satzAm ⟨2018, 1, 1⟩ = some 40 := by
  decide

/-! ## Indexanpassung (§ 14 Abs 2) -/

/-- § 14 Abs 2 WEviG: Wird die Änderung der Indexzahl berücksichtigt? Die Änderung ist „nicht zu
    berücksichtigen“, solange sie zehn Prozent der Bemessungsgrundlage nicht übersteigt; berücksichtigt wird
    sie also, wenn die Indexzahl um mehr als ein Zehntel über oder unter der Bemessungsgrundlage liegt
    (ganzzahlig: `11 * basis < 10 * aktuell` oder `10 * aktuell < 9 * basis`). Indexzahlen sind ganze Zahlen
    (etwa in Zehnteln eines Indexpunkts). -/
def aenderungBeruecksichtigt (basis aktuell : Nat) : Bool :=
  decide (11 * basis < 10 * aktuell) || decide (10 * aktuell < 9 * basis)

/-- § 14 Abs 2 WEviG (**Lesart**, siehe Dateikopf): Der neue Satz in Cent ist der Satz des Abs 1
    (`satzAbs1`, 40 Cent) mal die aktuelle Indexzahl durch die Indexzahl vom Jänner 2018, auf ganze Cent
    kaufmännisch gerundet. -/
def neuerSatz (satzAbs1 indexJaenner2018 aktuell : Nat) : Nat :=
  (2 * satzAbs1 * aktuell + indexJaenner2018) / (2 * indexJaenner2018)

/-- Die Schwelle ist scharf, beidseitig: Bei Bemessungsgrundlage 1000 (fiktiv) ändert die Indexzahl 1100 den
    Satz noch nicht, 1101 schon; nach unten 900 noch nicht, 899 schon. -/
theorem schwelle_grenze :
    aenderungBeruecksichtigt 1000 1100 = false ∧ aenderungBeruecksichtigt 1000 1101 = true ∧
    aenderungBeruecksichtigt 1000 900 = false ∧ aenderungBeruecksichtigt 1000 899 = true := by
  decide

/-- Die Schwelle ist die Zehn-Prozent-Regel: Ohne Berücksichtigung heißt, die Indexzahl liegt höchstens um ein
    Zehntel der Bemessungsgrundlage darüber und höchstens um ein Zehntel darunter (ganzzahlig, ohne
    Brüche). -/
theorem schwelle_gdw (basis aktuell : Nat) :
    aenderungBeruecksichtigt basis aktuell = false ↔
      10 * aktuell ≤ 11 * basis ∧ 9 * basis ≤ 10 * aktuell := by
  simp only [aenderungBeruecksichtigt, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

/-- Unverändert bleibt der Satz bei gleicher Indexzahl: Mit der Indexzahl vom Jänner 2018 ergibt sich der Satz
    des Abs 1 (kein Rundungsfehler). -/
theorem neuerSatz_gleicher_index (satz index : Nat) (h : 0 < index) : neuerSatz satz index index = satz := by
  unfold neuerSatz
  have h2 : 2 * satz * index + index = (2 * index) * satz + index := by
    simp [Nat.mul_comm, Nat.mul_left_comm]
  rw [h2, Nat.mul_add_div (by omega : 0 < 2 * index), Nat.div_eq_of_lt (by omega : index < 2 * index)]
  rfl

/-- Rechenbeispiel (fiktive Indexzahlen in Zehnteln, nicht die kundgemachten): Jänner 2018 = 1000, aktuell = 1228.
    Das sind mehr als 10 Prozent über 1000, also wird die Änderung berücksichtigt; 40 × 1228 / 1000 = 49,12 Cent,
    gerundet 49 Cent. Bei aktuell = 1237 ergibt 40 × 1237 / 1000 = 49,48 gerundet 49, bei 1238 ergibt es 49,52, gerundet
    50 Cent: die Rundung kippt genau zwischen 1237 und 1238. -/
theorem rechenbeispiel :
    aenderungBeruecksichtigt 1000 1228 = true ∧ neuerSatz 40 1000 1228 = 49 ∧
    neuerSatz 40 1000 1237 = 49 ∧ neuerSatz 40 1000 1238 = 50 := by
  decide

/-- Rundung am Gleichstand (kaufmännisch, halb auf): Bei Jänner 2018 = 800 und aktuell = 1010 ergibt
    40 × 1010 / 800 genau 50,5 Cent, gerundet 51 (halb ab ergäbe 50); bei 1009 sind es 50,45, gerundet 50. -/
theorem rundung_gleichstand :
    neuerSatz 40 800 1010 = 51 ∧ neuerSatz 40 800 1009 = 50 := by
  decide

/-! ## Anweisung (§ 14 Abs 3) -/

/-- § 14 Abs 3 Satz 1 WEviG, § 13 Abs 1 WEviG, § 32 Abs 2 und § 33 Abs 2 AVG: Letzter Tag der Frist von zwei Jahren
    nach dem 31. Dezember des Vorjahres von `jahr` (dem „in Abs. 1 genannten Zeitpunkt“), zur Anweisung der
    Pauschale für `jahr` an die Landeshauptmänner. Der Kalender `k` ist ein Parameter. -/
def anweisungsfristEnde (k : AVG.Fristen.Kalender) (jahr : Nat) : AVG.Fristen.Tag :=
  AVG.Fristen.fristEndeMonate k ⟨jahr - 1, 12, 31⟩ 24

/-- Beispiele (Kalender 2026/2027): Für 2026 gilt der 31. Dezember 2025 als Zeitpunkt, die Frist endet am
    31. Dezember 2027, einem Freitag; für 2025 (Zeitpunkt 31. Dezember 2024) endet sie am 31. Dezember 2026,
    einem Donnerstag. Beide Tage sind Werktage und im Kalender `kalender2026` nicht frei; die Frist
    verschiebt sich nicht. -/
theorem anweisungsfrist_beispiel :
    anweisungsfristEnde AVG.Fristen.kalender2026 2026 = AVG.Fristen.tagNr 2027 12 31 ∧
    anweisungsfristEnde AVG.Fristen.kalender2026 2025 = AVG.Fristen.tagNr 2026 12 31 := by
  decide

end AustrianLawLean.WEviG.Kosten
