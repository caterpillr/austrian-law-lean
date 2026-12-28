import AustrianLawLean.LTWO.Mandate
import AustrianLawLean.Wahlen.Stichzeit

/-!
# Burgenländische Landtagswahlordnung 1995: Mandate der Wahlkreise, Ermittlungsverfahren, Einspruch, Nachrücken (§§ 3, 75 bis 86 LTWO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Landtagswahlordnung 1995 (Gesetzesnummer `10000427`). Dokumentnummern:
§ 3 `LBG40026873`, § 75 `LBG40005519`, § 76 `LBG40000968`, § 77 `LBG40024401`, § 80 `LBG40005520`, § 82 `LBG40000969`,
§ 83 `LBG40024403`, § 84 `LBG40024404`, § 85 `LBG40000970`, § 86 `LBG12005884`, § 88 `LBG40024405`.

Zitate:
* **§ 3 Abs 4 LTWO:** „Die restlichen Mandate erhalten zusätzlich die Wahlkreise, bei denen sich der Reihenfolge nach die größten
  Dezimalreste ergeben.“
* **§ 75 Abs 2 und 3 LTWO:** „Für die Ermittlung der Wahlzahl sind die Parteisummen der Parteien, die im gesamten Landesgebiet mindestens 4
  vH der abgegebenen gültigen Stimmen erzielt haben, heranzuziehen.“ „Die Wahlzahl wird gefunden, indem die Gesamtsumme der im
  Landesgebiet für die Parteien (Abs. 2) abgegebenen gültigen Stimmen durch die Zahl 36 geteilt wird. Die so gewonnene und in jedem Fall
  auf die nächstfolgende ganze Zahl zu erhöhende Zahl ist die Wahlzahl.“
* **§ 76 Abs 2 LTWO:** „Jede Partei erhält soviele Mandate, wie die Wahlzahl in ihrer Parteisumme im Wahlkreis enthalten ist.“
* **§ 77 Abs 2 LTWO:** „Wenn zwei Wahlwerber der Wahlkreisliste einer Partei die gleiche Zahl von Vorzugsstimmen haben, gibt die
  Listenreihung den Ausschlag.“
* **§ 80 LTWO:** „Im zweiten Ermittlungsverfahren nehmen Parteien teil, die 1. im ersten Ermittlungsverfahren zumindest in einem der
  Wahlkreise ein Mandat oder im gesamten Landesgebiet mindestens 4 vH der abgegebenen gültigen Stimmen erzielt haben und 2. einen
  Landeswahlvorschlag (§ 81) eingebracht haben.“
* **§ 82 Abs 3 und 5 LTWO:** „Die Summen der Reststimmen werden, nach ihrer Größe geordnet, nebeneinander geschrieben; unter jede Summe wird
  die Hälfte geschrieben, darunter das Drittel, das Viertel und nach Bedarf die weiterfolgenden Teilzahlen.“ „Jede Partei erhält soviele
  Restmandate, wie die Wahlzahl in ihrer Reststimmensumme enthalten ist. Wenn nach dieser Berechnung zwei Parteien auf ein Restmandat den
  gleichen Anspruch haben, entscheidet das Los.“
* **§ 83 Abs 1 LTWO:** „Die im zweiten Ermittlungsverfahren zugeteilten Mandate (§ 82) werden vorerst nach der Zahl der erreichten
  Vorzugsstimmen der Reihe nach jenen Wahlwerbern zugewiesen, welche mindestens 4 vH der für ihre Partei landesweit abgegebenen gültigen
  Stimmen erreicht haben.“
* **§ 84 Abs 1 LTWO:** „Dem zustellungsbevollmächtigten Vertreter einer Partei steht es frei, gegen die ziffernmäßigen Ermittlungen einer
  Kreiswahlbehörde innerhalb von drei Tagen nach der gemäß § 79 Abs. 1 erfolgten Verlautbarung bei der Landeswahlbehörde schriftlich
  Einspruch zu erheben.“
* **§ 85 Abs 3 LTWO:** „… kann der Landeswahlbehörde binnen vier Tagen auch ein anderes auf dem Landeswahlvorschlag enthaltenes
  Ersatzmitglied zur Berufung auf das frei gewordene Mandat bekanntgeben.“
* **§ 86 Abs 1 LTWO:** „… binnen 14 Tagen bekanntzugeben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 75, 76, 80, 82 stammen aus älteren Fassungen (§ 86 seit 1996, §§ 76, 82 und 85 seit 20. September 2000, §§ 75 und 80 seit 26. Juli 2005, §§ 77, 83 und 84 seit 24. Dezember
2021, § 3 seit 3. September 2024).
Die Rechenfunktionen haben die geltende Fassung ohne Datum; über eine bestimmte Wahl werden ihre Ergebnisse mit `amWahltag` gelesen,
das vor dem 3. September 2024 (`giltAb`) `none` gibt. Frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen des RIS: VfGH und VwGH zu § 82: kein Treffer. Das sagt nur, dass diese Abfragen
nichts ergaben, nicht, dass es keine Entscheidung gibt.

## Befunde

* **Die Parteien ab vier Prozent erhalten in den Wahlkreisen höchstens 35 Mandate (`restmandat_bleibt`):** Weil die Wahlzahl in jedem
  Fall erhöht wird (`S / 36 + 1`), gilt das für alle Stimmen, die in der Summe der Wahlzahl enthalten sind. Grundmandate von Parteien
  unter vier Prozent kommen dazu: Dann können die Wahlkreise alle 36 vergeben (`kleine_partei_fuellt_alle`).
* **Vier Prozent entscheiden zweimal (`vierProzent_grenze`):** Parteien unter vier Prozent zählen nicht für die Wahlzahl und kommen nur
  mit einem Grundmandat in das zweite Verfahren.

## Annahmen (Lesarten)

(1) Reststimmen sind die Stimmen der Wahlkreise, die nicht in ganzen Wahlzahlen verbraucht sind (§§ 77, 79 nennen sie, ohne sie zu
berechnen). (2) Die Verhältniszahl (§ 3 Abs 2) und die Dezimalreste (Abs 4) sind Eingaben in Tausendsteln; ob gerundet oder
abgeschnitten wird, sagt der Text nicht. (3) Die Mandate nach § 82 Abs 2 bis 5 werden wie das Höchstzahlenverfahren gerechnet; bei
gleichem Anspruch entscheidet das Los (`restmandate` gibt dann `none`). (4) § 85 Abs 3 nennt keinen Beginn der vier Tage; das
auslösende Ereignis wählt der Aufrufer.

## Nicht modelliert

§ 83 Abs 1 Satz 4 (Berufung nach § 85 Abs 3 für nicht vergebene Mandate), § 82 Abs 6 (mehr Grundmandate als Mandate des Wahlkreises), die Niederschriften und Verlautbarungen (§§ 78, 79, 81 Abs 5, 83 Abs 2
bis 4), die Prüfung des Einspruchs (§ 84 Abs 2 bis 4), der Verzicht und das Verlangen der Streichung selbst (§ 85 Abs 1, 4 und 5; nur als Liste der Gestrichenen), die Berufung der
Ersatzperson nach § 85 Abs 2 Satz 1, die Erschöpfung der Listen
über die Frist hinaus (§ 86), die Zahl der Wahlkreise (§ 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 75 bis 86 LTWO Burgenland: Wahlkreismandate, Wahlzahl, vier Prozent, Restmandate, Vorzugsstimmen, Einspruch | `restmandat_bleibt`, `vierProzent_grenze`

namespace AustrianLawLean.BgldLTWO.Mandate

open AustrianLawLean.Grundlagen
open AustrianLawLean.Wahlen.Stichzeit

/-- Beginn der jüngsten verwendeten Fassungen (§§ 3 und 54c, LGBl. Nr. 53/2024). -/
def giltAb : Datum := ⟨2024, 9, 3⟩

/-- Jedes Ergebnis über eine bestimmte Wahl wird so gelesen: Für Wahltage vor `giltAb` weiß das Modell es nicht. -/
def amWahltag {α : Type} (wahltag : Datum) (ergebnis : α) : Option α :=
  if Datum.lt wahltag giltAb then none else some ergebnis

/-- § 1 Abs 1 und § 75 Abs 3: Der Landtag hat 36 Mitglieder. -/
def mitglieder : Nat := 36

/-- § 3 Abs 3: Mandate, die die Verhältniszahl (in Tausendsteln) in der Bevölkerung des Wahlkreises enthalten ist. -/
def grundmandateKreis (bevoelkerung verhaeltnisTausendstel : Nat) : Nat := bevoelkerung * 1000 / verhaeltnisTausendstel

/-- Ergebnis der Zuweisung eines Restmandats nach § 3 Abs 4. -/
inductive Zuweisung where
  | ja
  | nein
  /-- Gleiche Dezimalreste beim letzten Mandat: Los. -/
  | los
  deriving DecidableEq, Repr

/-- § 3 Abs 4: `groesser` Wahlkreise haben einen größeren Dezimalrest, `gleich` denselben (den eigenen mitgezählt), `frei` Mandate sind
    zu verteilen. -/
def restmandatKreis (groesser gleich frei : Nat) : Zuweisung :=
  if frei ≤ groesser then .nein else if groesser + gleich ≤ frei then .ja else .los

/-- § 75 Abs 2 und § 80 Z 1: mindestens vier Prozent der gültigen Stimmen im Land. -/
def vierProzent (partei gueltig : Nat) : Bool := NRWO.Mandatsverteilung.ueberSperrklausel partei gueltig 0 && decide (partei ≤ gueltig)

/-- § 75 Abs 2: Summe der Parteisummen, die für die Wahlzahl zählen. `none`, wenn die Parteisummen zusammen die gültigen Stimmen
    übersteigen. -/
def zaehlendeStimmen (gueltig : Nat) (parteien : List Nat) : Option Nat :=
  if gueltig < parteien.sum then none else some (parteien.filter (vierProzent · gueltig)).sum

/-- § 75 Abs 3: Wahlzahl, die Summe durch 36, in jedem Fall erhöht. -/
def wahlzahl (stimmen : Nat) : Nat := NRWO.Mandatsverteilung.wahlzahl stimmen mitglieder

/-- § 76 Abs 2: Mandate einer Partei in einem Wahlkreis. -/
def kreisMandate (parteiImKreis w : Nat) : Nat := NRWO.Mandatsverteilung.regionalMandate parteiImKreis w

/-- Lesart 1: Reststimmen einer Partei über alle Wahlkreise. -/
def reststimmen (kreise : List Nat) (w : Nat) : Nat := (kreise.map (· % w)).sum

/-- § 80: Teilnahme am zweiten Ermittlungsverfahren. `none` ohne gültige Stimmen oder bei mehr Parteistimmen als gültigen Stimmen. -/
def nimmtTeil (grundmandate partei gueltig : Nat) (landesvorschlag : Bool) : Option Bool :=
  if gueltig = 0 || decide (gueltig < partei) then none
  else some (NRWO.Mandatsverteilung.ueberSperrklausel partei gueltig grundmandate && landesvorschlag)

/-- Vertauscht die Stellen `a` und `b` einer Parteiliste. -/
def tausche (a b j : Nat) : Nat := if j = a then b else if j = b then a else j

/-- § 82 Abs 3 bis 5: Restmandate der Partei mit Index `i < n` unter `n` teilnehmenden Parteien. Gerechnet wird mit der Partei einmal an
    der ersten Stelle (sie gewinnt jeden Gleichstand) und einmal an der letzten (sie verliert jeden); weichen die Ergebnisse ab,
    entscheidet bei gleichem Anspruch das Los (Abs 5) und die Antwort ist `none`. Ebenso `none` für `n ≤ i`. -/
def restmandate (n frei : Nat) (rest : Nat → Nat) (i : Nat) : Option Nat :=
  if n ≤ i then none else
  let vorne := NRWO.Mandatsverteilung.dhondt n frei (fun j => rest (tausche 0 i j)) 0
  if vorne = NRWO.Mandatsverteilung.dhondt n frei (fun j => rest (tausche (n - 1) i j)) (n - 1) then some vorne else none

/-- § 77 Abs 1 und 2: Wahlwerber mit Vorzugsstimmen und Listenplatz (kleiner ist weiter vorne): kommt `a` vor `b`? -/
def reihtVor (aStimmen aPlatz bStimmen bPlatz : Nat) : Bool :=
  decide (bStimmen < aStimmen) || (decide (aStimmen = bStimmen) && decide (aPlatz < bPlatz))

/-- § 83 Abs 1 Satz 1: mindestens vier Prozent der für die Partei landesweit abgegebenen gültigen Stimmen in Vorzugsstimmen. -/
def vorzugsvorrang (vorzugsstimmen parteiStimmenLand : Nat) : Bool := decide (4 * parteiStimmenLand ≤ 100 * vorzugsstimmen)

/-- § 83 Abs 1 Sätze 2 und 3 und § 85 Abs 3 Satz 2: die nächste Person auf dem Landeswahlvorschlag (`liste` in seiner Reihenfolge), die
    ihre Streichung nicht verlangt hat (`gestrichen`) und kein Mandat hält (`haelt`, auch aus einem Wahlkreis). Wer die Berufung ablehnt,
    bleibt in der Reihe (§ 85 Abs 4). Der Vertreter kann eine andere Person nennen (`ersatzNennungRechtzeitig`). -/
def nachrueckerLand (liste gestrichen haelt : List Nat) : Option Nat :=
  liste.find? (fun p => !gestrichen.contains p && !haelt.contains p)

/-- § 85 Abs 2 Satz 2: Wer wegen der Wahl in die Landesregierung das Mandat abgegeben hat, bekommt es nach dem Ausscheiden aus dem Amt
    wieder, wenn die Person nicht binnen acht Tagen gegenüber der Wahlbehörde verzichtet. `true`: Verzicht am Tag `eingang` ist noch in
    der Frist (Tageszahlen). -/
def verzichtAufWiederausuebungRechtzeitig (ausscheiden eingang : Nat) : Bool := decide (eingang ≤ vorwaerts ausscheiden 8)

/-- § 84 Abs 1 mit § 88 Abs 1: Einspruch binnen drei Tagen nach der Verlautbarung. -/
def einspruchRechtzeitig (verlautbarung eingang : Nat) : Bool := decide (eingang ≤ vorwaerts verlautbarung 3)

/-- § 85 Abs 3: anderes Ersatzmitglied binnen vier Tagen (der Text nennt keinen Fristbeginn; `ereignis` ist die Lesart des Aufrufers, Lesart 4). -/
def ersatzNennungRechtzeitig (ereignis eingang : Nat) : Bool := decide (eingang ≤ vorwaerts ereignis 4)

/-- § 86: Bekanntgabe binnen 14 Tagen nach der Aufforderung. -/
def erschoepfungRechtzeitig (aufforderung eingang : Nat) : Bool := decide (eingang ≤ vorwaerts aufforderung 14)

/-! ## Sätze -/

theorem sum_filter_le (p : Nat → Bool) (l : List Nat) : (l.filter p).sum ≤ l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    by_cases h : p x = true
    · simp only [List.filter_cons, h, ite_true, List.sum_cons]; omega
    · simp only [List.filter_cons, h, Bool.false_eq_true, ite_false, List.sum_cons]; omega

/-- **Satz (Restmandat, §§ 75, 76):** Ist die Summe der zu verteilenden Wahlkreisstimmen höchstens die Summe, aus der die Wahlzahl
    gebildet ist, vergeben die Wahlkreise zusammen weniger als 36 Mandate. -/
theorem restmandat_bleibt (kreisstimmen : List Nat) (summe : Nat) (h : kreisstimmen.sum ≤ summe) :
    (kreisstimmen.map (kreisMandate · (wahlzahl summe))).sum < mitglieder := by
  have hw : 0 < wahlzahl summe := by simp [wahlzahl, NRWO.Mandatsverteilung.wahlzahl]
  have h1 := NRWO.Mandatsverteilung.sum_div_le_div_sum kreisstimmen (wahlzahl summe) hw
  have h2 : kreisstimmen.sum < mitglieder * wahlzahl summe := by
    have := Nat.lt_mul_div_succ summe (show 0 < mitglieder by decide)
    exact Nat.lt_of_le_of_lt h this
  have h3 : kreisstimmen.sum / wahlzahl summe < mitglieder := (Nat.div_lt_iff_lt_mul hw).mpr h2
  exact Nat.lt_of_le_of_lt h1 h3

/-- **Satz (Gegenbeispiel, §§ 75, 76):** 9 350 Stimmen, die dritte Partei bleibt mit 350 unter vier Prozent: Wahlzahl 251; mit je einem
    Grundmandat der zweiten und dritten und 34 der ersten sind alle 36 im ersten Verfahren vergeben. -/
theorem kleine_partei_fuellt_alle :
    zaehlendeStimmen 9350 [8600, 400, 350] = some 9000 ∧ wahlzahl 9000 = 251 ∧
    (([1255, 1255, 1255, 1255, 1255, 1255, 1004, 251, 251] : List Nat).map (kreisMandate · (wahlzahl 9000))).sum = mitglieder := by
  decide

/-- **Satz (Zählende Stimmen, § 75 Abs 2):** höchstens die Summe aller Parteien. -/
theorem zaehlend_le (gueltig : Nat) (parteien : List Nat) (s : Nat) (h : zaehlendeStimmen gueltig parteien = some s) :
    s ≤ parteien.sum := by
  unfold zaehlendeStimmen at h
  split at h
  · simp at h
  · injection h with h
    exact h ▸ sum_filter_le _ _

/-- **Satz (vier Prozent, §§ 75, 80):** 40 von 1 000 genügen, 39 nicht; ohne Grundmandat und unter vier Prozent keine Teilnahme, ohne
    Landeswahlvorschlag nie. -/
theorem vierProzent_grenze :
    vierProzent 40 1000 = true ∧ vierProzent 39 1000 = false ∧ vierProzent 0 0 = false ∧ nimmtTeil 0 39 1000 true = some false ∧
    nimmtTeil 1 39 1000 true = some true ∧ nimmtTeil 0 40 1000 true = some true ∧ nimmtTeil 5 500 1000 false = some false ∧
    nimmtTeil 0 0 0 true = none := by
  decide

/-- **Satz (Restmandat des Wahlkreises, § 3 Abs 4):** größere Reste zuerst; bei Gleichstand um das letzte Mandat das Los. -/
theorem restmandatKreis_faelle :
    restmandatKreis 0 1 1 = .ja ∧ restmandatKreis 1 1 1 = .nein ∧ restmandatKreis 0 2 2 = .ja ∧ restmandatKreis 0 2 1 = .los ∧
    restmandatKreis 1 3 2 = .los ∧ restmandatKreis 2 1 2 = .nein := by
  decide

/-- **Satz (mehr Dezimalreste davor schaden):** Wer bei mehr Konkurrenten mit größerem Rest noch eines bekommt, bekommt es auch bei
    weniger. -/
theorem restmandatKreis_mono (g g' e f : Nat) (hg : g' ≤ g) (h : restmandatKreis g e f = .ja) : restmandatKreis g' e f = .ja := by
  unfold restmandatKreis at h ⊢
  repeat' split at h
  all_goals first | (simp at h; done) | skip
  rw [ite_eq_right (by omega), ite_eq_left (by omega)]

/-- **Satz (Reihung, § 77):** mehr Vorzugsstimmen zuerst, bei Gleichstand der bessere Listenplatz. -/
theorem reihtVor_total (s1 p1 s2 p2 : Nat) (h : p1 ≠ p2) : reihtVor s1 p1 s2 p2 = !reihtVor s2 p2 s1 p1 := by
  unfold reihtVor
  rw [Bool.eq_iff_iff]
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true', Bool.or_eq_false_iff, Bool.and_eq_false_iff,
    decide_eq_false_iff_not]
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Drei Parteien, 1 000 gültige Stimmen: 30 Stimmen (3 %) zählen nicht. Wahlzahl 970 / 36 + 1 = 27. -/
example : zaehlendeStimmen 1000 [600, 370, 30] = some 970 ∧ wahlzahl 970 = 27 ∧ zaehlendeStimmen 900 [600, 370] = none := by decide

/-- Nachrücken: die erste nicht gestrichene Person ohne Mandat; Verzicht binnen acht Tagen (Ausscheiden Montag, 20. Jänner 2025: bis
    28. Jänner). -/
example : nachrueckerLand [1, 2, 3, 4] [2] [1] = some 3 ∧ nachrueckerLand [1, 2] [1] [2] = none ∧
    verzichtAufWiederausuebungRechtzeitig (Datum.toTag ⟨2025, 1, 20⟩) (Datum.toTag ⟨2025, 1, 28⟩) = true ∧
    verzichtAufWiederausuebungRechtzeitig (Datum.toTag ⟨2025, 1, 20⟩) (Datum.toTag ⟨2025, 1, 29⟩) = false := by decide +kernel

example : (([600, 370] : List Nat).map (kreisMandate · (wahlzahl 970))).sum < 36 :=
  restmandat_bleibt [600, 370] 970 (by decide)

example : reststimmen [100, 55] 27 = 20 := by decide
example : grundmandateKreis 56000 8000000 = 7 := by decide
example : restmandate 2 1 (fun i => if i = 0 then 20 else 10) 0 = some 1 := by decide
example : restmandate 2 1 (fun _ => 10) 0 = none ∧ restmandate 2 1 (fun _ => 10) 1 = none ∧
    restmandate 2 2 (fun _ => 10) 0 = some 1 := by decide
example : restmandate 3 1 (fun _ => 10) 0 = none ∧ restmandate 3 1 (fun _ => 10) 1 = none ∧ restmandate 3 1 (fun _ => 10) 2 = none ∧
    restmandate 3 2 (fun _ => 10) 1 = none ∧ restmandate 3 3 (fun _ => 10) 1 = some 1 := by decide
example : vorzugsvorrang 4 100 = true ∧ vorzugsvorrang 3 100 = false := by decide
example : reihtVor 5 2 5 3 = true ∧ reihtVor 5 3 5 2 = false ∧ reihtVor 6 9 5 1 = true := by decide
example : restmandatKreis 0 1 1 = .ja := restmandatKreis_mono 0 0 1 1 (by decide) (by decide)

/-- Verlautbarung am Montag, 20. Jänner 2025: drei Tage bis Donnerstag, 23.; vier bis Freitag, 24.; vierzehn bis Montag, 3. Februar.
    Verlautbarung am Donnerstag, 23.: drei Tage enden am Sonntag, also Montag, 27. -/
example :
    let t := Datum.toTag ⟨2025, 1, 20⟩
    einspruchRechtzeitig t (t + 3) = true ∧ einspruchRechtzeitig t (t + 4) = false ∧
    einspruchRechtzeitig (t + 3) (t + 7) = true ∧ einspruchRechtzeitig (t + 3) (t + 8) = false ∧
    ersatzNennungRechtzeitig t (t + 4) = true ∧ ersatzNennungRechtzeitig t (t + 5) = false ∧
    erschoepfungRechtzeitig t (t + 14) = true ∧ erschoepfungRechtzeitig t (t + 15) = false := by
  decide +kernel

example : amWahltag ⟨2024, 9, 2⟩ (nimmtTeil 0 40 1000 true) = none ∧
    amWahltag ⟨2024, 9, 3⟩ (nimmtTeil 0 40 1000 true) = some (some true) ∧ amWahltag ⟨2020, 1, 26⟩ (wahlzahl 970) = none := by
  decide +kernel

/-- Alle gültigen Stimmen für eine Partei sind möglich. -/
example : vierProzent 100 100 = true ∧
    nimmtTeil 0 100 100 true = some true := by decide +kernel

end AustrianLawLean.BgldLTWO.Mandate
