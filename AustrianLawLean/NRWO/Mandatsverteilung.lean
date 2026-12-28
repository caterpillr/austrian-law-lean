/-!
# Nationalratswahl: Mitgliederzahl und Mandatsverteilung (§§ 1, 96, 97, 100, 101, 107 NRWO 1992)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 1: NOR40166613, § 96: NOR40250866,
§ 97: NOR12013994, § 100: NOR40177088, § 101: NOR12013998, § 107: NOR40250868.

§ 1 Abs 1 NRWO 1992: „Der Nationalrat besteht aus 183 Mitgliedern, die nach den Bestimmungen dieses
Bundesgesetzes gewählt werden.“

§ 96 Abs 7 NRWO 1992: „Die Gesamtsumme der im Landeswahlkreis für die Parteien abgegebenen gültigen
Stimmen wird anschließend durch die Anzahl der im Landeswahlkreis zu vergebenden Mandate geteilt. Die
so gewonnene und in jedem Fall auf die nächstfolgende ganze Zahl zu erhöhende Zahl ist die Wahlzahl.“

§ 97 NRWO 1992 (Erstes Ermittlungsverfahren): „Jede Partei erhält so viele Mandate, wie die Wahlzahl
in ihrer Parteisumme im Regionalwahlkreis enthalten ist.“

§ 100 Abs 1 NRWO 1992 (Sperrklausel): „Im zweiten Ermittlungsverfahren nehmen Parteien teil, die im
ersten Ermittlungsverfahren zumindest in einem der Regionalwahlkreise ein Mandat oder im gesamten
Bundesgebiet mindestens 4% der abgegebenen gültigen Stimmen erzielt haben.“

§ 101 NRWO 1992 (Zweites Ermittlungsverfahren): „Die im Landeswahlkreis zu vergebenden Mandate sind
auf die gemäß § 100 Abs. 3 von der Bundeswahlbehörde bekanntgegebenen Parteien zu verteilen. Jede Partei
erhält so viele Mandate, wie die Wahlzahl in ihrer Parteisumme im Landeswahlkreis enthalten ist,
abzüglich allenfalls im ersten Ermittlungsverfahren erzielter Mandate.“

§ 107 Abs 2 bis 6 NRWO 1992 (Drittes Ermittlungsverfahren, Auszug): „(2) Parteien, denen im ganzen
Bundesgebiet kein Mandat in einem Regionalwahlkreis und weniger als 4% der abgegebenen gültigen Stimmen
zugefallen sind, haben im dritten Ermittlungsverfahren auf die Zuweisung von Mandaten keinen Anspruch.
(3) Auf die übrigen Parteien werden im dritten Ermittlungsverfahren alle 183 Mandate abzüglich der im
ersten und im zweiten Ermittlungsverfahren jenen Parteien, die keinen Bundeswahlvorschlag eingebracht
haben, zugefallenen Mandate mittels der Wahlzahl verteilt, die nach den Abs. 4 und 5 zu berechnen ist.
(4) Die Summen der Parteistimmen werden, nach ihrer Größe geordnet, nebeneinander geschrieben; unter
jede Summe wird die Hälfte geschrieben, darunter das Drittel, das Viertel und die weiterfolgenden
Teilzahlen. (5) Als Wahlzahl gilt bei 183 zu vergebenden Mandaten die hundertdreiundachtziggrößte Zahl
[…]. (6) Jede Partei erhält so viele Mandate, wie die Wahlzahl in ihrer Parteisumme enthalten ist. Wenn
nach dieser Berechnung zwei oder mehrere Parteien auf ein Mandat den gleichen Anspruch haben,
entscheidet das Los.“

§ 107 Abs 7 und 8 NRWO 1992: „(7) Unterschreitet die so für eine Partei ermittelte Gesamtmandatszahl
die Summe der dieser Partei im ersten und im zweiten Ermittlungsverfahren zugefallenen Mandate, ist so
vorzugehen, als hätte diese Partei keinen Bundeswahlvorschlag eingebracht, und der Ermittlungsvorgang
nach den Abs. 3 bis 6 zu wiederholen. (8) Übersteigt die so für eine Partei ermittelte Gesamtmandatszahl
die Summe der dieser Partei im ersten und im zweiten Ermittlungsverfahren zugefallenen Mandate, so erhält
sie soviele weitere Mandate zugewiesen, wie dieser Differenz entspricht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VfGH VfSlg 18.036/2006** (WI-5/06, 12. Dezember 2006, `ECLI:AT:VFGH:2006:WI5.2006`): Keine
  verfassungsrechtlichen Bedenken gegen die 4-%-Hürde des § 100 Abs 1 NRWO 1992 im Verhältniswahlrecht
  (Art 26 B-VG), zumal sie durch die Alternative des Grundmandats im Regionalwahlkreis abgeschwächt ist.

## Befunde

* **Im 1. und 2. Ermittlungsverfahren bleiben immer Restmandate übrig (`wahlzahl_immer_restmandate`):**
  Weil § 96 Abs 7 die Wahlzahl „in jedem Fall auf die nächstfolgende ganze Zahl“ erhöht
  (`stimmen / mandate + 1`), ist `mandate * wahlzahl > stimmen`. Die Summe aller im Landeswahlkreis
  vergebenen Mandate ist daher stets *echt kleiner* als die zu vergebenden Mandate des Landes — kein
  Landeswahlkreis kann je im 1. und 2. Verfahren vollständig ausgeschöpft werden.
* **Nicht-Monotonie im 1. und 2. Verfahren (`wahlzahl_nicht_monoton`):** Bekommt eine Partei eine
  zusätzliche Stimme, kann die Wahlzahl `S / M + 1` um 1 springen, sodass die Partei *in diesem
  Landeswahlkreis* weniger Mandate erhält (etwa bei 10 Mandaten: mit 18 von 19 Stimmen 9 Mandate,
  mit 19 von 20 Stimmen nur 6 Mandate). Die **Gesamtzahl** der Mandate einer Partei bestimmt im
  Normalfall aber das 3. Ermittlungsverfahren (§ 107 Abs 8: Zuweisung der Differenz; nur im
  Überhangfall des Abs 7 wird neu gerechnet); das 1. und 2. Verfahren entscheiden daher meist nur,
  aus welchen Wahlkreisen die Mandate kommen. Das **erste Grundmandat** für die Sperrklausel kann
  eine Partei durch eigene Zusatzstimmen nie verlieren (`grundmandat_monoton`).
* **Gleichwertigkeit von Gesetzestext (§ 107 Abs 4–6) und schrittweisem D'Hondt, exakte Summe 183
  und volle Monotonie:** Das Gesetz bestimmt die Wahlzahl über das Zählen der Teilzahlen `s_i / d`
  (§ 107 Abs 4–5: weniger als `k` Teilzahlen echt größer, mindestens `k` größer oder gleich,
  `istKGroessteTeilzahl`) und teilt dann `⌊s_i / w⌋` (§ 107 Abs 6, `mandateNachWahlzahl`).
  Bewiesen ist beides allgemein ohne Gleichstand: Die Wahlzahl des letzten D'Hondt-Schritts erfüllt
  die unabhängige Zählbedingung des § 107 Abs 4–5 (`dhondt_wahlzahl_ist_k_groesste`), die
  Divisionsformel des § 107 Abs 6 liefert für jede Partei exakt dieselben Mandate
  (`dhondt_aequivalent_wahlzahl`), ihre Summe ist exakt **183** (`wahlzahl_gesetz_summe_183`), und
  mehr Stimmen bringen im 3. Verfahren **niemals** weniger Mandate (`dhondt_monoton`). Am konkreten
  5-Parteien-Beispiel mit 183 Sitzen prüfen `beispiel_183_wahlzahl_unabhaengig` und
  `beispiel_183_unabhaengig` Zählbedingung, Wahlzahl-Division und schrittweises D'Hondt
  (nach `dhondtListe_eq_dhondt` identisch zu `dhondt`) direkt mit `decide`.
* **Verweis zum B-VG:** Die Konstante `mitglieder := 183` aus § 1 Abs 1 NRWO steht nun hier;
  `BVG.Verfassungsgesetz` importiert sie von hier.

## Nicht modelliert

* Der Losentscheid bei exaktem Gleichstand (§ 107 Abs 6), die Wiederholung bei Überhang (§ 107 Abs 7) und Parteien ohne
  Bundeswahlvorschlag (§ 106 Abs 1) sind hier nicht gerechnet; `dhondt` bricht Gleichstände nach dem kleineren
  Listenindex. Die ganze Rechnung mit offen gemeldetem Los steht in `NRWO.DrittesVerfahren`, die eines
  Landeswahlkreises in `NRWO.Landeswahlkreis`.
* Die Verteilung der 183 Mandate auf die Wahlkreise (§ 4) steht in `NRWO.Wahlkreise`, die Vorzugsstimmen (§§ 98, 102,
  108) in `NRWO.Vorzugsstimmen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 96, 97, 100, 101, 107 NRWO 1992, VfGH VfSlg 18.036/2006 | `wahlzahl_immer_restmandate`, `wahlzahl_nicht_monoton`, `grundmandat_monoton`, `dhondt_aequivalent_wahlzahl`, `wahlzahl_gesetz_summe_183`, `dhondt_monoton`

namespace AustrianLawLean.NRWO.Mandatsverteilung

/-- § 1 Abs 1 NRWO 1992: „Der Nationalrat besteht aus 183 Mitgliedern“.
    @key 10001199/p1/abs1 -/
def mitglieder : Nat := 183

/-! ## Erstes und zweites Ermittlungsverfahren (§§ 96 Abs 7, 97, 100, 101) -/

/-- § 96 Abs 7 NRWO: Wahlzahl im Landeswahlkreis — Gesamtsumme der gültigen Stimmen geteilt durch
    die Mandate des Landeswahlkreises, „in jedem Fall auf die nächstfolgende ganze Zahl zu erhöhen“.
    @key 10001199/p96/abs7/satz1
    @key 10001199/p96/abs7/satz2 -/
def wahlzahl (gesamtStimmen mandate : Nat) : Nat :=
  gesamtStimmen / mandate + 1

/-- § 97 NRWO: Mandate einer Partei im Regionalwahlkreis (1. Ermittlungsverfahren).
    @key 10001199/p97/t1 -/
def regionalMandate (parteiStimmen w : Nat) : Nat :=
  parteiStimmen / w

/-- § 100 Abs 1, § 107 Abs 2 NRWO: Erfüllt eine Partei die Eintrittsschwelle (mindestens 1
    Grundmandat in einem Regionalwahlkreis oder mindestens 4 % der bundesweit gültigen Stimmen)?
    Exakt ganzzahlig: `4 %` heißt `gesamtStimmen ≤ 25 * parteiStimmen` (und `0 < gesamtStimmen`).
    @key 10001199/p100/abs2 -/
def ueberSperrklausel (parteiStimmen gesamtStimmen grundmandate : Nat) : Bool :=
  0 < grundmandate || (0 < gesamtStimmen && gesamtStimmen ≤ 25 * parteiStimmen)

/-- § 101 NRWO: Zusätzliche Mandate einer berechtigten Partei im Landeswahlkreis
    (2. Ermittlungsverfahren).
    @key 10001199/p101/t1/satz1
    @key 10001199/p101/t1/satz2 -/
def landesRestmandate (landesParteiStimmen w ersteMandate : Nat) : Nat :=
  landesParteiStimmen / w - ersteMandate

/-- Summe der Quotienten einer Liste bei Division durch `w` ist höchstens der Quotient der Summe. -/
theorem sum_div_le_div_sum (xs : List Nat) (w : Nat) (hw : 0 < w) :
    (xs.map (· / w)).sum ≤ xs.sum / w := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hstep : x / w + xs.sum / w ≤ (x + xs.sum) / w := by
      have h1 : w * (x / w) ≤ x := Nat.mul_div_le x w
      have h2 : w * (xs.sum / w) ≤ xs.sum := Nat.mul_div_le xs.sum w
      have h3 : w * (x / w + xs.sum / w) ≤ x + xs.sum := by
        rw [Nat.mul_add]; omega
      exact (Nat.le_div_iff_mul_le hw).mpr (by rw [Nat.mul_comm]; exact h3)
    omega

/-- Befund zu § 96 Abs 7 NRWO: Weil die Wahlzahl stets auf die nächstfolgende ganze Zahl erhöht wird
    (`S / M + 1`), werden im 1. und 2. Ermittlungsverfahren zusammen immer *echt weniger* als `M`
    Mandate vergeben — in jedem Landeswahlkreis bleiben Restmandate für das 3. Verfahren übrig. -/
theorem wahlzahl_immer_restmandate (stimmen : List Nat) (M : Nat) (hM : 0 < M) :
    (stimmen.map (· / wahlzahl stimmen.sum M)).sum < M := by
  have hw : 0 < wahlzahl stimmen.sum M := by simp [wahlzahl]
  have hle := sum_div_le_div_sum stimmen (wahlzahl stimmen.sum M) hw
  have hlt : stimmen.sum / wahlzahl stimmen.sum M < M := by
    apply (Nat.div_lt_iff_lt_mul hw).mpr
    have hrem : stimmen.sum % M < M := Nat.mod_lt _ hM
    have hdiv : M * (stimmen.sum / M) + stimmen.sum % M = stimmen.sum := Nat.div_add_mod _ _
    have hmul : M * wahlzahl stimmen.sum M = M * (stimmen.sum / M) + M := by
      simp only [wahlzahl, Nat.mul_add, Nat.mul_one]
    omega
  omega

/-- Befund (Nicht-Monotonie im 1./2. Verfahren): Bei 10 zu vergebenden Mandaten erhält eine Partei
    mit 18 von 19 Stimmen (Wahlzahl 2) 9 Mandate; bekommt sie eine Stimme dazu (19 von 20, Wahlzahl 3),
    sinkt ihre Mandatszahl im Landeswahlkreis auf 6! -/
theorem wahlzahl_nicht_monoton :
    regionalMandate 18 (wahlzahl 19 10) = 9 ∧
    regionalMandate 19 (wahlzahl 20 10) = 6 := by
  decide

/-- Das erste Grundmandat (§ 97, § 100 Abs 1 NRWO) kann eine Partei durch eine zusätzliche eigene
    Stimme hingegen nie verlieren. -/
theorem grundmandat_monoton (p S M : Nat) (hM : 0 < M)
    (h : 1 ≤ regionalMandate p (wahlzahl S M)) :
    1 ≤ regionalMandate (p + 1) (wahlzahl (S + 1) M) := by
  simp only [regionalMandate, wahlzahl] at h ⊢
  have hw1 : 0 < S / M + 1 := Nat.succ_pos _
  have hw2 : 0 < (S + 1) / M + 1 := Nat.succ_pos _
  have hp : S / M + 1 ≤ p := by
    have := (Nat.le_div_iff_mul_le hw1).mp h
    omega
  apply (Nat.le_div_iff_mul_le hw2).mpr
  simp only [Nat.one_mul]
  have hstep : (S + 1) / M ≤ S / M + 1 := by
    have : S + 1 ≤ M * (S / M + 1) + (M - 1) := by
      have hdiv := Nat.div_add_mod S M
      have hmod := Nat.mod_lt S hM
      rw [Nat.mul_add, Nat.mul_one]
      omega
    have hlt : S + 1 < M * (S / M + 2) := by
      have hdiv := Nat.div_add_mod S M
      have hmod := Nat.mod_lt S hM
      rw [Nat.mul_add]
      omega
    have := (Nat.div_lt_iff_lt_mul hM).mpr (by rw [Nat.mul_comm]; exact hlt)
    omega
  omega

/-- Beispiele zur 4-%-Sperrklausel (§ 100 Abs 1, VfGH WI-5/06): 40 000 von 1 000 000 Stimmen (4 %)
    reicht; 39 999 ohne Grundmandat reicht nicht; 30 000 (3 %) mit einem Grundmandat reicht. -/
theorem sperrklausel_beispiele :
    ueberSperrklausel 40000 1000000 0 = true ∧
    ueberSperrklausel 39999 1000000 0 = false ∧
    ueberSperrklausel 30000 1000000 1 = true := by
  decide

/-! ## Drittes Ermittlungsverfahren: D'Hondt-Höchstzahlverfahren (§ 107 Abs 3 bis 6) -/

/-- Strenge Vorzugsordnung zweier D'Hondt-Quotienten `(s1 / d1)` vor `(s2 / d2)` mit deterministischem
    Tie-Breaker nach kleinerem Parteiindex `i1 < i2` (bei positivem Nenner `d1, d2 > 0`).
    Exakt ganzzahlig über Kreuzmultiplikation: `s1 * d2 > s2 * d1`. -/
def besser (s1 d1 i1 s2 d2 i2 : Nat) : Bool :=
  s2 * d1 < s1 * d2 || (s1 * d2 == s2 * d1 && i1 < i2)

/-- `besser` ist irreflexiv. -/
theorem besser_irrefl (s d i : Nat) : besser s d i s d i = false := by
  simp [besser]

/-- `besser` ist total für verschiedene Parteiindizes `i1 ≠ i2`: Bei gleich großem Quotienten
    entscheidet der kleinere Index. Für denselben Index gilt das nicht: Gleich große Quotienten wie
    10/1 und 20/2 sind dann in keiner Richtung `besser` (siehe das Beispiel darunter). Im Verfahren
    werden nur Quotienten verschiedener Parteien verglichen. -/
theorem besser_total (s1 d1 i1 s2 d2 i2 : Nat) (hne : i1 ≠ i2) :
    besser s1 d1 i1 s2 d2 i2 = true ∨ besser s2 d2 i2 s1 d1 i1 = true := by
  simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Grenze von `besser_total`: Bei gleichem Index und gleich großem Quotienten (10/1 und 20/2) ist
    keiner der beiden `besser`. -/
example : besser 10 1 0 20 2 0 = false ∧ besser 20 2 0 10 1 0 = false := by decide

/-- `besser` ist transitiv (für positive Nenner `0 < d1, d2, d3`). -/
theorem besser_trans {s1 d1 i1 s2 d2 i2 s3 d3 i3 : Nat}
    (hd1 : 0 < d1) (hd2 : 0 < d2) (hd3 : 0 < d3)
    (h12 : besser s1 d1 i1 s2 d2 i2 = true) (h23 : besser s2 d2 i2 s3 d3 i3 = true) :
    besser s1 d1 i1 s3 d3 i3 = true := by
  simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h12 h23 ⊢
  rcases h12 with h12 | ⟨he12, hi12⟩
  · rcases h23 with h23 | ⟨he23, _⟩
    · left
      have a : s3 * d2 * d1 < s2 * d3 * d1 := Nat.mul_lt_mul_of_pos_right h23 hd1
      have b : s2 * d1 * d3 < s1 * d2 * d3 := Nat.mul_lt_mul_of_pos_right h12 hd3
      have c : s3 * d1 * d2 < s1 * d3 * d2 := by
        have e1 : s3 * d1 * d2 = s3 * d2 * d1 := by ac_rfl
        have e2 : s2 * d3 * d1 = s2 * d1 * d3 := by ac_rfl
        have e3 : s1 * d2 * d3 = s1 * d3 * d2 := by ac_rfl
        omega
      exact Nat.lt_of_mul_lt_mul_right c
    · left
      have a : s3 * d2 * d1 = s2 * d3 * d1 := by rw [he23]
      have b : s2 * d1 * d3 < s1 * d2 * d3 := Nat.mul_lt_mul_of_pos_right h12 hd3
      have c : s3 * d1 * d2 < s1 * d3 * d2 := by
        have e1 : s3 * d1 * d2 = s3 * d2 * d1 := by ac_rfl
        have e2 : s2 * d3 * d1 = s2 * d1 * d3 := by ac_rfl
        have e3 : s1 * d2 * d3 = s1 * d3 * d2 := by ac_rfl
        omega
      exact Nat.lt_of_mul_lt_mul_right c
  · rcases h23 with h23 | ⟨he23, hi23⟩
    · left
      have a : s3 * d2 * d1 < s2 * d3 * d1 := Nat.mul_lt_mul_of_pos_right h23 hd1
      have b : s2 * d1 * d3 = s1 * d2 * d3 := by rw [← he12]
      have c : s3 * d1 * d2 < s1 * d3 * d2 := by
        have e1 : s3 * d1 * d2 = s3 * d2 * d1 := by ac_rfl
        have e2 : s2 * d3 * d1 = s2 * d1 * d3 := by ac_rfl
        have e3 : s1 * d2 * d3 = s1 * d3 * d2 := by ac_rfl
        omega
      exact Nat.lt_of_mul_lt_mul_right c
    · right
      refine ⟨?_, by omega⟩
      have h : s1 * d3 * d2 = s3 * d1 * d2 := by
        calc s1 * d3 * d2 = (s1 * d2) * d3 := by ac_rfl
          _ = (s2 * d1) * d3 := by rw [he12]
          _ = (s2 * d3) * d1 := by ac_rfl
          _ = (s3 * d2) * d1 := by rw [he23]
          _ = s3 * d1 * d2 := by ac_rfl
      exact Nat.eq_of_mul_eq_mul_right hd2 h

/-- Monotonie von `besser` in den Stimmen und umgekehrte Monotonie im Nenner (bei gleichem Index). -/
theorem besser_mono_links {s1 s1' d1 d1' i1 s2 d2 i2 : Nat}
    (hs : s1 ≤ s1') (hd : d1' ≤ d1)
    (h : besser s1 d1 i1 s2 d2 i2 = true) :
    besser s1' d1' i1 s2 d2 i2 = true := by
  simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  have h1 : s2 * d1' ≤ s2 * d1 := Nat.mul_le_mul_left s2 hd
  have h2 : s1 * d2 ≤ s1' * d2 := Nat.mul_le_mul_right d2 hs
  rcases h with hlt | ⟨heq, hi⟩
  · left; omega
  · by_cases heq' : s1' * d2 = s2 * d1'
    · right; exact ⟨heq', hi⟩
    · left; omega

/-- Index der Partei mit dem besten nächsten D'Hondt-Quotienten unter `n` Parteien (`0 < n`). -/
def besterIndex (n : Nat) (stimmen mandate : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | m + 1 =>
    if m = 0 then 0
    else
      let j := besterIndex m stimmen mandate
      if besser (stimmen m) (mandate m + 1) m (stimmen j) (mandate j + 1) j then m else j

theorem besterIndex_lt {n : Nat} (hn : 0 < n) (stimmen mandate : Nat → Nat) :
    besterIndex n stimmen mandate < n := by
  induction n with
  | zero => omega
  | succ m ih =>
    unfold besterIndex
    by_cases hm : m = 0
    · simp [hm]
    · simp only [hm, ite_false]
      have hpos : 0 < m := by omega
      have hlt := ih hpos
      split <;> omega

/-- Der von `besterIndex` gewählte Index schlägt jeden anderen Index `< n`. -/
theorem besterIndex_max {n : Nat} (hn : 0 < n) (stimmen mandate : Nat → Nat)
    (i : Nat) (hi : i < n) (hne : i ≠ besterIndex n stimmen mandate) :
    besser (stimmen (besterIndex n stimmen mandate)) (mandate (besterIndex n stimmen mandate) + 1)
      (besterIndex n stimmen mandate) (stimmen i) (mandate i + 1) i = true := by
  induction n with
  | zero => omega
  | succ m ih =>
    unfold besterIndex at hne ⊢
    by_cases hm : m = 0
    · simp only [hm, ite_true] at hne; omega
    · simp only [hm, ite_false] at hne ⊢
      have hpos : 0 < m := by omega
      let j := besterIndex m stimmen mandate
      have hj : j < m := besterIndex_lt hpos stimmen mandate
      by_cases hb : besser (stimmen m) (mandate m + 1) m (stimmen j) (mandate j + 1) j = true
      · simp only [j, hb, ite_true] at hne ⊢
        have him : i < m := by omega
        by_cases hij : i = j
        · subst hij; exact hb
        · exact besser_trans (Nat.succ_pos _) (Nat.succ_pos _) (Nat.succ_pos _)
            hb (ih hpos him hij)
      · simp only [j, hb, Bool.false_eq_true, ite_false] at hne ⊢
        by_cases him : i = m
        · rw [him]
          rcases besser_total (stimmen m) (mandate m + 1) m (stimmen j) (mandate j + 1) j (by omega)
            with h1 | h2
          · exact absurd h1 hb
          · exact h2
        · exact ih hpos (by omega) hne

/-- Iterative D'Hondt-Verteilung von `k` Mandaten auf `n` Parteien (`0 < n`), gibt die Mandatszahl
    für jeden Parteiindex `i : Nat` zurück. -/
def dhondt (n k : Nat) (stimmen : Nat → Nat) : Nat → Nat :=
  match k with
  | 0 => fun _ => 0
  | k' + 1 =>
    let m := dhondt n k' stimmen
    let w := besterIndex n stimmen m
    fun i => if i = w then m i + 1 else m i

/-- Summe einer Funktion `f : Nat → Nat` über `0, …, n - 1`. -/
def summe (n : Nat) (f : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | m + 1 => summe m f + f m

/-- Erhöht man `f` an einer Stelle `w < n` um eins, wächst die Summe um eins. -/
theorem summe_inc (n w : Nat) (hw : w < n) (f : Nat → Nat) :
    summe n (fun i => if i = w then f i + 1 else f i) = summe n f + 1 := by
  induction n with
  | zero => omega
  | succ m ih =>
    simp only [summe]
    by_cases hwm : m = w
    · subst hwm
      have hrest : summe m (fun i => if i = m then f i + 1 else f i) = summe m f := by
        clear ih hw
        suffices ∀ r, r ≤ m → summe r (fun i => if i = m then f i + 1 else f i) = summe r f from
          this m (Nat.le_refl _)
        intro r hr
        induction r with
        | zero => rfl
        | succ r' ihr =>
          have hne : r' ≠ m := by omega
          simp [summe, hne, ihr (by omega)]
      simp [hrest]
      omega
    · have hw' : w < m := by omega
      simp [hwm, ih hw']
      omega

/-- Hauptsatz 1 (Mandatssumme): Das D'Hondt-Verfahren (§ 107 Abs 4–6 NRWO) verteilt für jede
    nicht-leere Parteienzahl `0 < n` und jede Sitzzahl `k` immer exakt `k` Mandate. -/
theorem dhondt_summe (n k : Nat) (hn : 0 < n) (stimmen : Nat → Nat) :
    summe n (dhondt n k stimmen) = k := by
  induction k with
  | zero =>
    suffices ∀ r, summe r (fun _ => 0) = 0 from this n
    intro r; induction r with | zero => rfl | succ r' ih => simp [summe, ih]
  | succ k' ih =>
    simp only [dhondt]
    rw [summe_inc n _ (besterIndex_lt hn _ _) _, ih]

/-- Insbesondere: Bei der Nationalratswahl (`k = 183`) summieren sich die nach D'Hondt verteilten
    Mandate immer exakt auf 183. -/
theorem bundesMandate_summe_183 (n : Nat) (hn : 0 < n) (stimmen : Nat → Nat) :
    summe n (dhondt n mitglieder stimmen) = 183 :=
  dhondt_summe n mitglieder hn stimmen

/-- Schrittweise Monotonie: Erhält Partei `i` im Schritt `k' + 1` ein Mandat, wächst ihre Zahl um 1. -/
private theorem dhondt_step_le (n k : Nat) (stimmen : Nat → Nat) (i : Nat) :
    dhondt n k stimmen i ≤ dhondt n (k + 1) stimmen i := by
  simp only [dhondt]
  split <;> omega

private theorem dhondt_mono_k (n : Nat) {k1 k2 : Nat} (hk : k1 ≤ k2) (stimmen : Nat → Nat) (i : Nat) :
    dhondt n k1 stimmen i ≤ dhondt n k2 stimmen i := by
  induction hk with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (dhondt_step_le n _ stimmen i)

/-- Charakterisierung von D'Hondt: Hat Partei `a` am Ende mehr Mandate als `d` (`d < m a`), während
    Partei `b` (`b ≠ a`) am Ende höchstens `e` Mandate hat (`m b ≤ e`), dann schlägt `(a, d + 1)` den
    Quotienten `(b, e + 1)`. -/
theorem dhondt_gewinner_schlaegt_nichtgewonnen (n k : Nat) (hn : 0 < n)
    (stimmen : Nat → Nat) {a b : Nat} (hb : b < n) (hne : a ≠ b)
    (hwin : 0 < dhondt n k stimmen a) :
    besser (stimmen a) (dhondt n k stimmen a) a (stimmen b) (dhondt n k stimmen b + 1) b = true := by
  induction k with
  | zero => simp [dhondt] at hwin
  | succ k' ih =>
    by_cases hwa : a = besterIndex n stimmen (dhondt n k' stimmen)
    · have hm1 : dhondt n (k' + 1) stimmen a = dhondt n k' stimmen a + 1 := by
        simp [dhondt, hwa]
      have hmb : dhondt n (k' + 1) stimmen b = dhondt n k' stimmen b := by
        have hbw : b ≠ besterIndex n stimmen (dhondt n k' stimmen) := by rw [← hwa]; exact Ne.symm hne
        simp [dhondt, hbw]
      rw [hm1, hmb, hwa]
      have hne' : b ≠ besterIndex n stimmen (dhondt n k' stimmen) := by rw [← hwa]; exact Ne.symm hne
      exact besterIndex_max hn stimmen (dhondt n k' stimmen) b hb hne'
    · have hma : dhondt n (k' + 1) stimmen a = dhondt n k' stimmen a := by
        simp [dhondt, hwa]
      rw [hma] at hwin ⊢
      have hprev := ih hwin
      have hmb : dhondt n k' stimmen b ≤ dhondt n (k' + 1) stimmen b := dhondt_step_le n k' stimmen b
      simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hprev ⊢
      have hle : dhondt n k' stimmen b + 1 ≤ dhondt n (k' + 1) stimmen b + 1 := by omega
      have hmul : stimmen a * (dhondt n k' stimmen b + 1) ≤ stimmen a * (dhondt n (k' + 1) stimmen b + 1) :=
        Nat.mul_le_mul_left _ hle
      rcases hprev with hlt | ⟨heq, hi⟩
      · left; omega
      · by_cases heq' : stimmen a * (dhondt n (k' + 1) stimmen b + 1) = stimmen b * dhondt n k' stimmen a
        · right; exact ⟨heq', hi⟩
        · left; omega

/-- Schubfachprinzip für Summen: Haben zwei Funktionen dieselbe Summe über `0, …, n - 1` und ist
    `f p < g p` für ein `p < n`, so gibt es ein `q < n` mit `q ≠ p` und `g q < f q`. -/
theorem schubfach_summe (n : Nat) (f g : Nat → Nat) (hsum : summe n f = summe n g)
    (p : Nat) (hp : p < n) (hlt : f p < g p) :
    ∃ q, q < n ∧ q ≠ p ∧ g q < f q := by
  have haux : ∀ r, (∀ q, q < r → f q ≤ g q) → (p < r → f p < g p) →
      if p < r then summe r f < summe r g else summe r f ≤ summe r g := by
    intro r hall hplt
    induction r with
    | zero => simp [summe]
    | succ r' ih =>
      simp only [summe]
      have hall' : ∀ q, q < r' → f q ≤ g q := fun q hq => hall q (by omega)
      have hpr' := ih hall' (fun h => hplt (by omega))
      by_cases hpr : p < r'
      · simp only [hpr, ite_true] at hpr'
        have hpr2 : p < r' + 1 := by omega
        have hle := hall r' (by omega)
        simp only [hpr2, ite_true]; omega
      · simp only [hpr, ite_false] at hpr'
        by_cases hpeq : p = r'
        · subst hpeq
          have hlt' := hplt (by omega)
          have hpr2 : p < p + 1 := by omega
          simp only [hpr2, ite_true]; omega
        · have hpr2 : ¬ p < r' + 1 := by omega
          have hle := hall r' (by omega)
          simp only [hpr2, ite_false]; omega
  -- Per Widerspruch: wenn für alle q < n (q ≠ p) gilt f q ≤ g q, dann gilt f q ≤ g q für alle q < n
  -- und streng bei p, also summe n f < summe n g, Widerspruch zu hsum!
  by_cases hex : ∃ q, q < n ∧ q ≠ p ∧ g q < f q
  · exact hex
  · exfalso
    have hall : ∀ q, q < n → f q ≤ g q := by
      intro q hq
      by_cases hqp : q = p
      · subst hqp; omega
      · by_cases hgf : g q < f q
        · exact absurd ⟨q, hq, hqp, hgf⟩ hex
        · omega
    have hstrict := haux n hall (fun _ => hlt)
    simp only [hp, ite_true] at hstrict
    omega

/-- Hauptsatz 2 (Stimmenmonotonie im 3. Ermittlungsverfahren / D'Hondt, § 107 Abs 4–6 NRWO):
    Erhält eine Partei `p` zusätzliche Stimmen (bei unveränderten Stimmen aller anderen Parteien),
    verliert sie im D'Hondt-Verfahren **niemals** ein Mandat — für jede Parteienzahl `n`, jede
    Sitzzahl `k` und jede Stimmenverteilung. -/
theorem dhondt_monoton (n k p : Nat) (hn : 0 < n) (hp : p < n)
    (s s' : Nat → Nat) (hsp : s p ≤ s' p) (hoth : ∀ i, i ≠ p → s' i = s i) :
    dhondt n k s p ≤ dhondt n k s' p := by
  by_cases hle : dhondt n k s p ≤ dhondt n k s' p
  · exact hle
  · exfalso
    have hlt : dhondt n k s' p < dhondt n k s p := by omega
    have hsum : summe n (dhondt n k s') = summe n (dhondt n k s) := by
      rw [dhondt_summe n k hn s', dhondt_summe n k hn s]
    obtain ⟨q, hqn, hqp, hqlt⟩ := schubfach_summe n (dhondt n k s') (dhondt n k s) hsum p hp hlt
    have hp_pos : 0 < dhondt n k s p := by omega
    have hq_pos : 0 < dhondt n k s' q := by omega
    -- In s gewinnt p seinen (dhondt s p)-ten Sitz vor q's nächstem (dhondt s q + 1)-ten Sitz:
    have h1 := dhondt_gewinner_schlaegt_nichtgewonnen n k hn s hqn (Ne.symm hqp) hp_pos
    -- In s' gewinnt q seinen (dhondt s' q)-ten Sitz vor p's nächstem (dhondt s' p + 1)-ten Sitz:
    have h2 := dhondt_gewinner_schlaegt_nichtgewonnen n k hn s' hp hqp hq_pos
    -- Übertrage h1 auf (s' p, dhondt s' p + 1) ≥ (s p, dhondt s p) und (s' q, dhondt s' q) ≤ (s q, dhondt s q + 1):
    have h1' : besser (s' p) (dhondt n k s' p + 1) p (s q) (dhondt n k s q + 1) q = true :=
      besser_mono_links hsp (by omega) h1
    have hsq : s' q = s q := hoth q hqp
    rw [hsq] at h2
    -- Aus h2 (q, dhondt s' q) ≻ (p, dhondt s' p + 1) und h1' (p, dhondt s' p + 1) ≻ (q, dhondt s q + 1)
    -- folgt (q, dhondt s' q) ≻ (q, dhondt s q + 1), obwohl dhondt s q + 1 ≤ dhondt s' q!
    have hcycle := besser_trans hq_pos (by omega : 0 < dhondt n k s' p + 1)
      (by omega : 0 < dhondt n k s q + 1) h2 h1'
    simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hcycle
    have hle_d : dhondt n k s q + 1 ≤ dhondt n k s' q := by omega
    have hmul : s q * (dhondt n k s q + 1) ≤ s q * dhondt n k s' q := Nat.mul_le_mul_left _ hle_d
    omega

/-- Konkretes Rechenbeispiel mit 183 Sitzen und fünf Parteien (etwa 29 %, 26 %, 21 %, 9 %, 8 %):
    Summe der Mandate ist exakt 183. -/
def beispielStimmen : Nat → Nat
  | 0 => 1408512
  | 1 => 1282734
  | 2 => 1032233
  | 3 => 446379
  | 4 => 402109
  | _ => 0

/-! ## Gesetzesformulierung des § 107 Abs 4 bis 6 NRWO (Wahlzahl) und Gleichwertigkeit -/

/-- § 107 Abs 6 NRWO (Gesetzesformulierung): Jede Partei erhält so viele Mandate, wie die rationale
    Wahlzahl `w = wZaehler / wNenner` in ihrer Parteisumme enthalten ist — rein ganzzahlig exakt
    `⌊stimmen i / (wZaehler / wNenner)⌋ = (stimmen i * wNenner) / wZaehler`. -/
def mandateNachWahlzahl (stimmen : Nat → Nat) (wZaehler wNenner : Nat) (i : Nat) : Nat :=
  (stimmen i * wNenner) / wZaehler

/-- Die `k`-größte Teilzahl im D'Hondt-Schema (§ 107 Abs 4–5 NRWO) als rationales Paar
    `(Zähler, Nenner)` für `k = k' + 1`: genau der Quotient, der das letzte (`k`-te) Mandat gewinnt. -/
def wahlzahlDhondt (n k' : Nat) (stimmen : Nat → Nat) : Nat × Nat :=
  let w := besterIndex n stimmen (dhondt n k' stimmen)
  (stimmen w, dhondt n k' stimmen w + 1)

/-- Hauptsatz 3 (Gleichwertigkeit von Gesetzestext § 107 Abs 4–6 und schrittweisem D'Hondt):
    Gibt es bei der `k`-größten Teilzahl `(wZ, wN)` (`k = k' + 1`, `0 < wZ`) keinen Gleichstand
    (kein Losentscheid nach § 107 Abs 6 Satz 2 nötig), liefert die wörtliche Divisionsformel des
    Gesetzes `mandateNachWahlzahl` für **jede** Partei `i < n` exakt dieselbe Mandatszahl wie das
    schrittweise Verfahren `dhondt n (k' + 1) stimmen`. -/
theorem dhondt_aequivalent_wahlzahl (n k' : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (wahlzahlDhondt n k' stimmen).1)
    (hKeinGleichstand : ∀ i, i < n → i ≠ besterIndex n stimmen (dhondt n k' stimmen) →
      stimmen i * (wahlzahlDhondt n k' stimmen).2 ≠
        (wahlzahlDhondt n k' stimmen).1 * (dhondt n (k' + 1) stimmen i + 1)) :
    ∀ i, i < n →
      mandateNachWahlzahl stimmen (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 i =
        dhondt n (k' + 1) stimmen i := by
  intro i hi
  unfold mandateNachWahlzahl
  unfold wahlzahlDhondt at hwZ hKeinGleichstand ⊢
  dsimp only at hwZ hKeinGleichstand ⊢
  by_cases hiw : i = besterIndex n stimmen (dhondt n k' stimmen)
  · have hm : dhondt n (k' + 1) stimmen i = dhondt n k' stimmen i + 1 := by simp [dhondt, hiw]
    rw [hm, hiw]
    exact Nat.mul_div_right _ hwZ
  · have hm : dhondt n (k' + 1) stimmen i = dhondt n k' stimmen i := by simp [dhondt, hiw]
    -- Obere Schranke: Im (k'+1)-ten Schritt schlägt w den nächsten Quotienten (i, m i + 1).
    have hmax := besterIndex_max hn stimmen (dhondt n k' stimmen) i hi hiw
    simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hmax
    have hneq := hKeinGleichstand i hi hiw
    rw [hm] at hneq
    have hlt : stimmen i * (dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1) <
        stimmen (besterIndex n stimmen (dhondt n k' stimmen)) * (dhondt n k' stimmen i + 1) := by
      rcases hmax with h | ⟨heq, _⟩
      · exact h
      · exact absurd heq.symm hneq
    have hupper :
        stimmen i * (dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1) /
          stimmen (besterIndex n stimmen (dhondt n k' stimmen)) < dhondt n k' stimmen i + 1 := by
      apply (Nat.div_lt_iff_lt_mul hwZ).mpr
      rw [Nat.mul_comm (dhondt n k' stimmen i + 1) _]
      exact hlt
    -- Untere Schranke: Hat i mindestens 1 Mandat, hat es seinen m_i-ten Sitz vor w's nächstem gewonnen.
    have hlower :
        dhondt n k' stimmen i ≤
          stimmen i * (dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1) /
            stimmen (besterIndex n stimmen (dhondt n k' stimmen)) := by
      by_cases h0 : dhondt n k' stimmen i = 0
      · rw [h0]; exact Nat.zero_le _
      · have hpos : 0 < dhondt n k' stimmen i := by omega
        have hwlt : besterIndex n stimmen (dhondt n k' stimmen) < n := besterIndex_lt hn _ _
        have hwin := dhondt_gewinner_schlaegt_nichtgewonnen n k' hn stimmen hwlt hiw hpos
        simp only [besser, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hwin
        have hle :
            stimmen (besterIndex n stimmen (dhondt n k' stimmen)) * dhondt n k' stimmen i ≤
              stimmen i * (dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1) := by
          rcases hwin with h | ⟨heq, _⟩ <;> omega
        apply (Nat.le_div_iff_mul_le hwZ).mpr
        rw [Nat.mul_comm (dhondt n k' stimmen i) _]
        exact hle
    rw [hm]
    omega

/-- Folgerung für den Gesetzestext (§ 107 Abs 6 NRWO): Ohne Gleichstand auf der Wahlzahl summieren
    sich die wörtlich nach der Wahlzahlformel `⌊s_i / w⌋` berechneten Mandate exakt auf `k' + 1`
    (insbesondere für `k' = 182` auf 183 Mandate). -/
theorem wahlzahl_gesetz_summe (n k' : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (wahlzahlDhondt n k' stimmen).1)
    (hKeinGleichstand : ∀ i, i < n → i ≠ besterIndex n stimmen (dhondt n k' stimmen) →
      stimmen i * (wahlzahlDhondt n k' stimmen).2 ≠
        (wahlzahlDhondt n k' stimmen).1 * (dhondt n (k' + 1) stimmen i + 1)) :
    summe n (mandateNachWahlzahl stimmen (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2) =
      k' + 1 := by
  have heq := dhondt_aequivalent_wahlzahl n k' hn stimmen hwZ hKeinGleichstand
  have hsum : ∀ r, r ≤ n →
      summe r (mandateNachWahlzahl stimmen (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2) =
        summe r (dhondt n (k' + 1) stimmen) := by
    intro r hr
    induction r with
    | zero => rfl
    | succ r' ih =>
      simp only [summe, ih (by omega), heq r' (by omega)]
  rw [hsum n (Nat.le_refl n)]
  exact dhondt_summe n (k' + 1) hn stimmen

/-- Insbesondere für die 183 Mandate des Nationalrates (`k' = 182`, `k' + 1 = 183`): Ohne Gleichstand
    auf der 183.-größten Teilzahl summieren sich die wörtlich nach § 107 Abs 6 berechneten Mandate
    immer exakt auf 183. -/
theorem wahlzahl_gesetz_summe_183 (n : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (wahlzahlDhondt n 182 stimmen).1)
    (hKeinGleichstand : ∀ i, i < n → i ≠ besterIndex n stimmen (dhondt n 182 stimmen) →
      stimmen i * (wahlzahlDhondt n 182 stimmen).2 ≠
        (wahlzahlDhondt n 182 stimmen).1 * (dhondt n 183 stimmen i + 1)) :
    summe n (mandateNachWahlzahl stimmen (wahlzahlDhondt n 182 stimmen).1
      (wahlzahlDhondt n 182 stimmen).2) = 183 :=
  wahlzahl_gesetz_summe n 182 hn stimmen hwZ hKeinGleichstand

/-! ## Unabhängige Zähl-Definition der `k`-größten Teilzahl (§ 107 Abs 4 und 5 NRWO) -/

/-- Zählt für eine Partei mit `s` Stimmen, wie viele ihrer Teilzahlen `s / d` (`1 ≤ d ≤ k`) echt
    größer als die rationale Vergleichszahl `wZ / wN` sind (`wZ * d < s * wN`). -/
def teilzahlenProParteiGroesser (k s wZ wN : Nat) : Nat :=
  match k with
  | 0 => 0
  | k' + 1 => teilzahlenProParteiGroesser k' s wZ wN + if wZ * (k' + 1) < s * wN then 1 else 0

/-- Zählt für eine Partei mit `s` Stimmen, wie viele ihrer Teilzahlen `s / d` (`1 ≤ d ≤ k`) größer
    oder gleich der rationalen Vergleichszahl `wZ / wN` sind (`wZ * d ≤ s * wN`). -/
def teilzahlenProParteiGroesserGleich (k s wZ wN : Nat) : Nat :=
  match k with
  | 0 => 0
  | k' + 1 => teilzahlenProParteiGroesserGleich k' s wZ wN + if wZ * (k' + 1) ≤ s * wN then 1 else 0

/-- Gesamtzahl der Teilzahlen `s_i / d` (`i < n`, `1 ≤ d ≤ k`) echt größer als `wZ / wN` (§ 107 Abs 4–5). -/
def anzahlTeilzahlenGroesser (n k : Nat) (stimmen : Nat → Nat) (wZ wN : Nat) : Nat :=
  summe n (fun i => teilzahlenProParteiGroesser k (stimmen i) wZ wN)

/-- Gesamtzahl der Teilzahlen `s_i / d` (`i < n`, `1 ≤ d ≤ k`) größer oder gleich `wZ / wN` (§ 107 Abs 4–5). -/
def anzahlTeilzahlenGroesserGleich (n k : Nat) (stimmen : Nat → Nat) (wZ wN : Nat) : Nat :=
  summe n (fun i => teilzahlenProParteiGroesserGleich k (stimmen i) wZ wN)

/-- Unabhängige Charakterisierung der `k`-größten Teilzahl nach § 107 Abs 4 und 5 NRWO (ohne
    Verwendung von `dhondt`): `(wZ, wN)` steht in der Teilzahlentabelle, weniger als `k` Teilzahlen
    sind echt größer als `wZ / wN`, und mindestens `k` Teilzahlen sind größer oder gleich `wZ / wN`. -/
def istKGroessteTeilzahl (n k : Nat) (stimmen : Nat → Nat) (wZ wN : Nat) : Prop :=
  (∃ i d, i < n ∧ 1 ≤ d ∧ d ≤ k ∧ stimmen i = wZ ∧ d = wN) ∧
  anzahlTeilzahlenGroesser n k stimmen wZ wN < k ∧
  k ≤ anzahlTeilzahlenGroesserGleich n k stimmen wZ wN

private theorem teilzahlenProParteiGroesserGleich_eq (k s wZ wN : Nat) (hwZ : 0 < wZ) :
    teilzahlenProParteiGroesserGleich k s wZ wN = min k ((s * wN) / wZ) := by
  induction k with
  | zero => simp [teilzahlenProParteiGroesserGleich]
  | succ k' ih =>
    simp only [teilzahlenProParteiGroesserGleich, ih]
    have hiff : wZ * (k' + 1) ≤ s * wN ↔ k' + 1 ≤ (s * wN) / wZ := by
      rw [Nat.le_div_iff_mul_le hwZ, Nat.mul_comm]
    by_cases h : wZ * (k' + 1) ≤ s * wN
    · have h' : k' + 1 ≤ (s * wN) / wZ := hiff.mp h
      simp [h]; omega
    · have h' : ¬ (k' + 1 ≤ (s * wN) / wZ) := fun hx => h (hiff.mpr hx)
      simp [h]; omega

private theorem teilzahlenProParteiGroesser_eq_of_no_tie (k s wZ wN : Nat)
    (hno : ∀ d, 1 ≤ d → d ≤ k → wZ * d ≠ s * wN) :
    teilzahlenProParteiGroesser k s wZ wN = teilzahlenProParteiGroesserGleich k s wZ wN := by
  induction k with
  | zero => rfl
  | succ k' ih =>
    simp only [teilzahlenProParteiGroesser, teilzahlenProParteiGroesserGleich]
    have h1 := ih (fun d h1 h2 => hno d h1 (by omega))
    have hne := hno (k' + 1) (by omega) (Nat.le_refl _)
    rw [h1]
    by_cases hlt : wZ * (k' + 1) < s * wN
    · have hle : wZ * (k' + 1) ≤ s * wN := by omega
      simp [hlt, hle]
    · have hnle : ¬ wZ * (k' + 1) ≤ s * wN := by omega
      simp [hlt, hnle]

private theorem teilzahlenProParteiGroesser_self (k wZ wN : Nat) (hwZ : 0 < wZ) (h1 : 1 ≤ wN)
    (hk : wN ≤ k) :
    teilzahlenProParteiGroesser k wZ wZ wN = wN - 1 := by
  have haux : ∀ r, teilzahlenProParteiGroesser r wZ wZ wN = min r (wN - 1) := by
    intro r
    induction r with
    | zero => simp [teilzahlenProParteiGroesser]
    | succ r' ih =>
      simp only [teilzahlenProParteiGroesser, ih]
      have hiff : wZ * (r' + 1) < wZ * wN ↔ r' + 1 < wN := Nat.mul_lt_mul_left hwZ
      by_cases h : wZ * (r' + 1) < wZ * wN
      · have h' : r' + 1 < wN := hiff.mp h
        simp [h]; omega
      · have h' : ¬ r' + 1 < wN := fun hx => h (hiff.mpr hx)
        simp [h]; omega
  rw [haux k]
  omega

private theorem le_summe {n i : Nat} (hi : i < n) (f : Nat → Nat) : f i ≤ summe n f := by
  induction n with
  | zero => omega
  | succ m ih =>
    simp only [summe]
    by_cases him : i = m
    · subst him; omega
    · have := ih (by omega); omega

private theorem summe_dec_at (n w : Nat) (hw : w < n) (f g : Nat → Nat)
    (hgw : g w + 1 = f w) (hoth : ∀ i, i < n → i ≠ w → g i = f i) :
    summe n g + 1 = summe n f := by
  induction n with
  | zero => omega
  | succ m ih =>
    simp only [summe]
    by_cases hwm : m = w
    · subst hwm
      have hrest : ∀ r, r ≤ m → summe r g = summe r f := by
        intro r hr
        induction r with
        | zero => rfl
        | succ r' ihr =>
          simp only [summe, ihr (by omega), hoth r' (by omega) (by omega)]
      rw [hrest m (Nat.le_refl _)]
      omega
    · have := ih (by omega) (fun i hi hne => hoth i (by omega) hne)
      have hm := hoth m (by omega) hwm
      omega

/-- Hauptsatz 4 (Vollständige Gleichwertigkeit zu § 107 Abs 4 und 5 NRWO):
    Ohne Gleichstand auf der Wahlzahl (`wZ / wN`) erfüllt `wahlzahlDhondt n k' stimmen` die
    unabhängige Zählbedingung `istKGroessteTeilzahl` — ist also im exakten Sinn des Gesetzes die
    `(k' + 1)`-größte Teilzahl der Tabelle aller `s_i / d` (`i < n`, `1 ≤ d ≤ k' + 1`). -/
theorem dhondt_wahlzahl_ist_k_groesste (n k' : Nat) (hn : 0 < n) (stimmen : Nat → Nat)
    (hwZ : 0 < (wahlzahlDhondt n k' stimmen).1)
    (hKeinGleichstand : ∀ i, i < n → i ≠ besterIndex n stimmen (dhondt n k' stimmen) →
      ∀ d, 1 ≤ d → d ≤ k' + 1 →
        (wahlzahlDhondt n k' stimmen).1 * d ≠ stimmen i * (wahlzahlDhondt n k' stimmen).2) :
    istKGroessteTeilzahl n (k' + 1) stimmen
      (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 := by
  have hwlt : besterIndex n stimmen (dhondt n k' stimmen) < n := besterIndex_lt hn _ _
  have hmlt : ∀ i, i < n → dhondt n (k' + 1) stimmen i ≤ k' + 1 := by
    intro i hi
    have h1 := le_summe hi (dhondt n (k' + 1) stimmen)
    have h2 := dhondt_summe n (k' + 1) hn stimmen
    omega
  have hwk : dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1 ≤ k' + 1 := by
    have h1 := hmlt (besterIndex n stimmen (dhondt n k' stimmen)) hwlt
    have h2 : dhondt n (k' + 1) stimmen (besterIndex n stimmen (dhondt n k' stimmen)) =
        dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1 := by
      simp [dhondt]
    omega
  have hkg : ∀ i, i < n → i ≠ besterIndex n stimmen (dhondt n k' stimmen) →
      stimmen i * (wahlzahlDhondt n k' stimmen).2 ≠
        (wahlzahlDhondt n k' stimmen).1 * (dhondt n (k' + 1) stimmen i + 1) := by
    intro i hi hne heq
    have hmle := hmlt i hi
    -- Falls dhondt (k'+1) i = k'+1, hätte i schon alle k'+1 Sitze und w hätte 0, Widerspruch zu w ≥ 1
    have hmlt' : dhondt n (k' + 1) stimmen i < k' + 1 := by
      have hne_k : dhondt n (k' + 1) stimmen i ≠ k' + 1 := by
        intro heq_k
        have hsum := dhondt_summe n (k' + 1) hn stimmen
        have hwi : 1 ≤ dhondt n (k' + 1) stimmen (besterIndex n stimmen (dhondt n k' stimmen)) := by
          simp [dhondt]
        have hsum2 : ∀ r, r ≤ n →
            (if i < r then dhondt n (k' + 1) stimmen i else 0) +
            (if besterIndex n stimmen (dhondt n k' stimmen) < r then
              dhondt n (k' + 1) stimmen (besterIndex n stimmen (dhondt n k' stimmen)) else 0) ≤
            summe r (dhondt n (k' + 1) stimmen) := by
          intro r hr
          induction r with
          | zero => simp [summe]
          | succ r' ih =>
            have ih' := ih (by omega)
            simp only [summe]
            by_cases h1 : r' = i
            · subst h1
              have h2 : r' ≠ besterIndex n stimmen (dhondt n k' stimmen) := hne
              split at ih' <;> split at ih' <;> split <;> split <;> omega
            · by_cases h2 : r' = besterIndex n stimmen (dhondt n k' stimmen)
              · subst h2
                split at ih' <;> split at ih' <;> split <;> split <;> omega
              · split at ih' <;> split at ih' <;> split <;> split <;> omega
        have hbound := hsum2 n (Nat.le_refl n)
        simp only [hi, hwlt, ite_true] at hbound
        omega
      omega
    exact hKeinGleichstand i hi hne (dhondt n (k' + 1) stimmen i + 1) (by omega) (by omega) heq.symm
  have haeq := dhondt_aequivalent_wahlzahl n k' hn stimmen hwZ hkg
  have hge_eq : ∀ i, i < n →
      teilzahlenProParteiGroesserGleich (k' + 1) (stimmen i)
        (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 =
      dhondt n (k' + 1) stimmen i := by
    intro i hi
    rw [teilzahlenProParteiGroesserGleich_eq (k' + 1) (stimmen i) _ _ hwZ]
    have hmeq : (stimmen i * (wahlzahlDhondt n k' stimmen).2) / (wahlzahlDhondt n k' stimmen).1 =
        dhondt n (k' + 1) stimmen i := haeq i hi
    rw [hmeq]
    have := hmlt i hi
    omega
  have hsum_ge : anzahlTeilzahlenGroesserGleich n (k' + 1) stimmen
      (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 = k' + 1 := by
    unfold anzahlTeilzahlenGroesserGleich
    have haux : ∀ r, r ≤ n →
        summe r (fun i => teilzahlenProParteiGroesserGleich (k' + 1) (stimmen i)
          (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2) =
        summe r (dhondt n (k' + 1) stimmen) := by
      intro r hr
      induction r with
      | zero => rfl
      | succ r' ih => simp only [summe, ih (by omega), hge_eq r' (by omega)]
    rw [haux n (Nat.le_refl _)]
    exact dhondt_summe n (k' + 1) hn stimmen
  have hsum_gt : anzahlTeilzahlenGroesser n (k' + 1) stimmen
      (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 + 1 =
      anzahlTeilzahlenGroesserGleich n (k' + 1) stimmen
      (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 := by
    unfold anzahlTeilzahlenGroesser anzahlTeilzahlenGroesserGleich
    apply summe_dec_at n (besterIndex n stimmen (dhondt n k' stimmen)) hwlt
    · have hgtw : teilzahlenProParteiGroesser (k' + 1)
          (stimmen (besterIndex n stimmen (dhondt n k' stimmen)))
          (wahlzahlDhondt n k' stimmen).1 (wahlzahlDhondt n k' stimmen).2 =
          (wahlzahlDhondt n k' stimmen).2 - 1 := by
        unfold wahlzahlDhondt at hwZ ⊢
        dsimp only at hwZ ⊢
        exact teilzahlenProParteiGroesser_self (k' + 1) _ _ hwZ (by omega) hwk
      have hgew := hge_eq (besterIndex n stimmen (dhondt n k' stimmen)) hwlt
      have hdw : dhondt n (k' + 1) stimmen (besterIndex n stimmen (dhondt n k' stimmen)) =
          (wahlzahlDhondt n k' stimmen).2 := by
        simp [dhondt, wahlzahlDhondt]
      have hpos : 1 ≤ (wahlzahlDhondt n k' stimmen).2 := by
        simp [wahlzahlDhondt]
      omega
    · intro i hi hne
      exact teilzahlenProParteiGroesser_eq_of_no_tie (k' + 1) (stimmen i) _ _ (hKeinGleichstand i hi hne)
  refine ⟨⟨besterIndex n stimmen (dhondt n k' stimmen),
           dhondt n k' stimmen (besterIndex n stimmen (dhondt n k' stimmen)) + 1,
           hwlt, by omega, hwk, rfl, rfl⟩,
          by omega, by omega⟩

private def dhondtListeStep (n : Nat) (stimmen : Nat → Nat) (acc : List Nat) : List Nat :=
  let m := fun i => acc.getD i 0
  let w := besterIndex n stimmen m
  acc.set w (m w + 1)

private def dhondtListeGo (n : Nat) (stimmen : Nat → Nat) : Nat → List Nat → List Nat
  | 0, acc => acc
  | r + 1, acc => dhondtListeGo n stimmen r (dhondtListeStep n stimmen acc)

/-- Schnelle lineare (O(n·k)) Berechnung der schrittweisen D'Hondt-Mandate als Liste für `decide`
    bei großen Sitzzahlen wie `k = 183`. -/
def dhondtListe (n k : Nat) (stimmen : Nat → Nat) : List Nat :=
  dhondtListeGo n stimmen k (List.replicate n 0)

private theorem besterIndex_congr (n : Nat) (stimmen m₁ m₂ : Nat → Nat)
    (h : ∀ i, i < n → m₁ i = m₂ i) :
    besterIndex n stimmen m₁ = besterIndex n stimmen m₂ := by
  induction n with
  | zero => rfl
  | succ m ih =>
    unfold besterIndex
    by_cases hm : m = 0
    · simp [hm]
    · simp only [hm, ite_false]
      have hpos : 0 < m := by omega
      have hprev := ih (fun i hi => h i (by omega))
      rw [hprev]
      have hj : besterIndex m stimmen m₂ < m := besterIndex_lt hpos stimmen m₂
      rw [h m (by omega), h (besterIndex m stimmen m₂) (by omega)]

/-- Beweis, dass die schnelle lineare Listen-Implementierung `dhondtListe` für jede Partei exakt
    dasselbe Ergebnis liefert wie die rekursive Definition `dhondt`. -/
theorem dhondtListe_eq_dhondt (n k : Nat) (hn : 0 < n) (stimmen : Nat → Nat) (i : Nat) (hi : i < n) :
    (dhondtListe n k stimmen).getD i 0 = dhondt n k stimmen i := by
  have hgo : ∀ r s (acc : List Nat), acc.length = n →
      (∀ j, j < n → acc.getD j 0 = dhondt n s stimmen j) →
      ∀ j, j < n → (dhondtListeGo n stimmen r acc).getD j 0 = dhondt n (s + r) stimmen j := by
    intro r
    induction r with
    | zero =>
      intro s acc _ hacc j hj
      simpa [dhondtListeGo] using hacc j hj
    | succ r' ih =>
      intro s acc hlen hacc j hj
      simp only [dhondtListeGo]
      have hlen' : (dhondtListeStep n stimmen acc).length = n := by
        simp [dhondtListeStep, hlen]
      have hstep : ∀ u, u < n →
          (dhondtListeStep n stimmen acc).getD u 0 = dhondt n (s + 1) stimmen u := by
        intro u hu
        simp only [dhondtListeStep, dhondt]
        have hw_eq : besterIndex n stimmen (fun j => acc.getD j 0) =
            besterIndex n stimmen (dhondt n s stimmen) :=
          besterIndex_congr n stimmen _ _ hacc
        rw [hw_eq]
        have hw_lt : besterIndex n stimmen (dhondt n s stimmen) < acc.length := by
          rw [hlen]; exact besterIndex_lt hn _ _
        have hu_lt : u < acc.length := by rw [hlen]; exact hu
        simp only [List.getD_eq_getElem?_getD, List.getElem?_set]
        by_cases hwu : besterIndex n stimmen (dhondt n s stimmen) = u
        · subst hwu
          have hacc_u := hacc _ hu
          simp only [List.getD_eq_getElem?_getD, hw_lt, getElem?_pos, Option.getD_some] at hacc_u
          simp [hw_lt, hacc_u]
        · have hne : u ≠ besterIndex n stimmen (dhondt n s stimmen) := Ne.symm hwu
          simp [hwu, hne, ← List.getD_eq_getElem?_getD, hacc u hu]
      have hres := ih (s + 1) (dhondtListeStep n stimmen acc) hlen' hstep j hj
      have hsr : s + 1 + r' = s + (r' + 1) := by omega
      rw [← hsr]
      exact hres
  have hinit : ∀ j, j < n → (List.replicate n 0).getD j 0 = dhondt n 0 stimmen j := by
    intro j hj
    simp [dhondt, List.getD_eq_getElem?_getD, hj]
  have := hgo k 0 (List.replicate n 0) (List.length_replicate) hinit i hi
  simpa [dhondtListe] using this

set_option maxRecDepth 2000 in
/-- Konkretes Rechenbeispiel mit allen **183 Mandaten** (`beispielStimmen`, 5 Parteien):
    * Die Teilzahl `(1 408 512, 57)` erfüllt die gesamte unabhängige Zähl-Definition
      `istKGroessteTeilzahl` nach § 107 Abs 4–5 NRWO (Tabellenzugehörigkeit `i = 0, d = 57`,
      exakt 182 Teilzahlen echt größer, exakt 183 größer oder gleich). -/
theorem beispiel_183_wahlzahl_unabhaengig :
    istKGroessteTeilzahl 5 183 beispielStimmen 1408512 57 ∧
    anzahlTeilzahlenGroesser 5 183 beispielStimmen 1408512 57 = 182 ∧
    anzahlTeilzahlenGroesserGleich 5 183 beispielStimmen 1408512 57 = 183 := by
  have h1 : anzahlTeilzahlenGroesser 5 183 beispielStimmen 1408512 57 = 182 := by decide
  have h2 : anzahlTeilzahlenGroesserGleich 5 183 beispielStimmen 1408512 57 = 183 := by decide
  exact ⟨⟨⟨0, 57, by omega, by omega, by omega, rfl, rfl⟩, by omega, by omega⟩, h1, h2⟩

set_option maxRecDepth 2000 in
/-- Im selben 183-Mandate-Beispiel liefern die wörtliche Wahlzahl-Division (§ 107 Abs 6) und das
    schrittweise D'Hondt-Verfahren (`dhondtListe 5 183`, nach `dhondtListe_eq_dhondt` gleich `dhondt`)
    für alle fünf Parteien exakt dieselben Sitzzahlen `[57, 51, 41, 18, 16]` mit Summe 183. -/
theorem beispiel_183_unabhaengig :
    [0, 1, 2, 3, 4].map (mandateNachWahlzahl beispielStimmen 1408512 57) = [57, 51, 41, 18, 16] ∧
    dhondtListe 5 183 beispielStimmen = [57, 51, 41, 18, 16] ∧
    summe 5 (mandateNachWahlzahl beispielStimmen 1408512 57) = 183 := by
  decide

/-- Kleines Rechenbeispiel (3 Parteien mit 100, 70 und 41 Stimmen, 5 Mandate) für den direkten
    `decide`-Vergleich mit `dhondt` selbst. -/
def kleinStimmen : Nat → Nat
  | 0 => 100
  | 1 => 70
  | 2 => 41
  | _ => 0

theorem beispiel_wahlzahl_und_dhondt :
    anzahlTeilzahlenGroesser 3 5 kleinStimmen 70 2 = 4 ∧
    anzahlTeilzahlenGroesserGleich 3 5 kleinStimmen 70 2 = 5 ∧
    (let w := wahlzahlDhondt 3 4 kleinStimmen
     w = (70, 2) ∧
     summe 3 (mandateNachWahlzahl kleinStimmen w.1 w.2) = 5 ∧
     mandateNachWahlzahl kleinStimmen w.1 w.2 0 = dhondt 3 5 kleinStimmen 0 ∧
     mandateNachWahlzahl kleinStimmen w.1 w.2 1 = dhondt 3 5 kleinStimmen 1 ∧
     mandateNachWahlzahl kleinStimmen w.1 w.2 2 = dhondt 3 5 kleinStimmen 2) := by
  decide

end AustrianLawLean.NRWO.Mandatsverteilung
