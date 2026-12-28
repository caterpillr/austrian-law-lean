import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Nationalratswahl: drittes Ermittlungsverfahren als eine Rechnung (§ 106 Abs 1, § 107 Abs 2 bis 8 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 106 (`NOR40250867`), § 107
(`NOR40250868`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 106 Abs 1 NRWO 1992: „(1) Wahlwerbenden Parteien, die Landeswahlvorschläge eingebracht haben, steht nur dann ein
Anspruch auf Zuweisung von Mandaten im dritten Ermittlungsverfahren zu, wenn sie einen Bundeswahlvorschlag eingebracht
haben und gemäß § 107 Abs. 2 nicht von der Zuweisung von Mandaten ausgeschlossen sind.“

§ 107 Abs 2 NRWO 1992: „(2) Parteien, denen im ganzen Bundesgebiet kein Mandat in einem Regionalwahlkreis und weniger
als 4% der abgegebenen gültigen Stimmen zugefallen sind, haben im dritten Ermittlungsverfahren auf die Zuweisung von
Mandaten keinen Anspruch.“

§ 107 Abs 3 NRWO 1992: „(3) Auf die übrigen Parteien werden im dritten Ermittlungsverfahren alle 183 Mandate abzüglich
der im ersten und im zweiten Ermittlungsverfahren jenen Parteien, die keinen Bundeswahlvorschlag eingebracht haben,
zugefallenen Mandate mittels der Wahlzahl verteilt, die nach den Abs. 4 und 5 zu berechnen ist.“

§ 107 Abs 6 NRWO 1992: „(6) Jede Partei erhält so viele Mandate, wie die Wahlzahl in ihrer Parteisumme enthalten ist.
Wenn nach dieser Berechnung zwei oder mehrere Parteien auf ein Mandat den gleichen Anspruch haben, entscheidet das Los.
Würde der Losentscheid für eine der Parteien zu einer Gesamtmandatszahl nach Abs. 7 führen, so erhält sie das Mandat.
Trifft dies auf mehr als eine Partei zu, ist der Losentscheid unter diesen Parteien herbeizuführen.“

§ 107 Abs 7 und 8 NRWO 1992: „(7) Unterschreitet die so für eine Partei ermittelte Gesamtmandatszahl die Summe der
dieser Partei im ersten und im zweiten Ermittlungsverfahren zugefallenen Mandate, ist so vorzugehen, als hätte diese
Partei keinen Bundeswahlvorschlag eingebracht, und der Ermittlungsvorgang nach den Abs. 3 bis 6 zu wiederholen.
(8) Übersteigt die so für eine Partei ermittelte Gesamtmandatszahl die Summe der dieser Partei im ersten und im zweiten
Ermittlungsverfahren zugefallenen Mandate, so erhält sie soviele weitere Mandate zugewiesen, wie dieser Differenz
entspricht.“

## Geltungsbeginn

Gerechnet ist die oben genannte geltende Fassung. Ob eine frühere Fassung dasselbe verlangt, ist nicht verglichen;
die Funktionen haben keinen Wahltag als Eingabe.

## Rechtsprechung

Zu § 107 nicht abgefragt; zur 4-%-Hürde siehe `NRWO.Mandatsverteilung`.

## Lesarten

* Die Wahlzahl und die Mandatszahlen werden mit dem schrittweisen Verfahren (`dhondtListe`) gerechnet; die Wahlzahl ist die
  kleinste zugeteilte Teilzahl (§ 107 Abs 4 und 5, Gleichwertigkeit siehe `NRWO.Mandatsverteilung`).
* § 107 Abs 6 Satz 3: „Würde der Losentscheid für eine der Parteien zu einer Gesamtmandatszahl nach Abs. 7 führen“
  wird als Verlieren des Loses gelesen: Die Partei läge ohne dieses Mandat unter ihren Mandaten aus dem ersten und zweiten
  Verfahren, mit ihm genau darauf. Liegt sie auch mit ihm darunter, führt nicht das Los zu Abs 7.
* § 107 Abs 7: Unterschreiten in einem Durchgang mehrere Parteien, werden alle zugleich wie Parteien ohne
  Bundeswahlvorschlag behandelt. Ob eine Reihenfolge nacheinander zu anderen Zahlen führen könnte, ist hier nicht bewiesen.
* Bleibt nach Satz 3 und 4 das Los darüber, welche von zwei Parteien unter Abs 7 fällt, ist das Ergebnis offen
  (`losUeberAbs7`).

## Befunde

* **Das dritte Verfahren endet immer** (`nie_erschoepft`): Jede Wiederholung nimmt mindestens eine Partei heraus.
* **Es kann mehrmals zu wiederholen sein** (`zwei_wiederholungen`): Erst fällt eine Partei unter Abs 7; weil dann mehr Mandate
  abgezogen werden, als ihr gerechnet zugefallen waren, fällt danach noch eine.
* **Keine Partei verliert** ein Mandat aus dem ersten und zweiten Verfahren (`niemand_verliert`), und die sicheren Mandate
  samt dem Los ergeben 183 (`summe_183`).
* **Ohne Überhang und ohne Los** sind es die D'Hondt-Zahlen über die teilnehmenden Parteien
  (`ohne_ueberhang_dhondt`).
* **Der Losvorrang** nach Abs 6 Satz 3 wirkt nur, wenn er die Partei gerade vor Abs 7 bewahrt
  (`los_vorrang`, `los_ohne_vorrang`).

## Nicht modelliert

* Wie das Los gezogen wird und wer es zieht (der Text sagt nur, dass es entscheidet).
* Die Zuweisung an Bewerber (§ 108, siehe `NRWO.Vorzugsstimmen`) und der Bundeswahlvorschlag selbst
  (§ 106 Abs 2 bis 8, siehe `NRWO.Bundeswahlvorschlag`).
* @nicht-modelliert 10001199/p107/abs1: Feststellung der Parteisummen durch die Bundeswahlbehörde; die Summen sind Eingabe.
* @nicht-modelliert 10001199/p107/abs9/satz1: Aufbewahrung der Wahlakten; keine Mandatsregel.
* @nicht-modelliert 10001199/p107/abs9/satz2: Vernichtung von Beilagen; keine Mandatsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106, 107 NRWO 1992: drittes Ermittlungsverfahren | `nie_erschoepft`, `summe_183`, `niemand_verliert`, `ohne_ueberhang_dhondt`

namespace AustrianLawLean.NRWO.DrittesVerfahren

open AustrianLawLean.NRWO.Mandatsverteilung (dhondt dhondtListe summe ueberSperrklausel mitglieder dhondt_summe
  dhondtListe_eq_dhondt dhondt_gewinner_schlaegt_nichtgewonnen besser)

/-- Eine Partei im Ganzen: Parteisumme im Bundesgebiet, Mandate in Regionalwahlkreisen (erstes Verfahren), alle Mandate aus
    dem ersten und zweiten Verfahren zusammen und ob sie einen Bundeswahlvorschlag eingebracht hat. -/
structure Partei where
  stimmen : Nat
  grundmandate : Nat
  vorher : Nat
  bundeswahlvorschlag : Bool
  deriving DecidableEq, Repr

/-- Die Partei an der Stelle `i`. -/
def teil (ps : List Partei) (i : Nat) : Partei := ps.getD i ⟨0, 0, 0, false⟩

/-- Alle abgegebenen gültigen Stimmen; auch die der Parteien, die an der Hürde scheitern. -/
def gesamtStimmen (ps : List Partei) : Nat := summe ps.length fun i => (teil ps i).stimmen

/-- § 100 Abs 1, § 107 Abs 2: ein Grundmandat oder mindestens 4 % aller gültigen Stimmen.
    @key 10001199/p107/abs2 -/
def qualifiziert (ps : List Partei) (i : Nat) : Bool :=
  ueberSperrklausel (teil ps i).stimmen (gesamtStimmen ps) (teil ps i).grundmandate

/-- Stimmen die Eingaben mit dem Gesetz überein? Grundmandate gehören zu den Mandaten aus dem ersten und zweiten
    Verfahren, solche Mandate hat nur, wer die Hürde nimmt, und zusammen sind es höchstens 183. -/
def stimmig (ps : List Partei) : Bool :=
  ((List.range ps.length).all fun i =>
    decide ((teil ps i).grundmandate ≤ (teil ps i).vorher) && ((teil ps i).vorher == 0 || qualifiziert ps i)) &&
  decide ((summe ps.length fun i => (teil ps i).vorher) ≤ mitglieder)

/-- Die Teilnehmer des ersten Durchgangs: qualifiziert und mit Bundeswahlvorschlag.
    @key 10001199/p106/abs1 -/
def anfang (ps : List Partei) : List Bool :=
  (List.range ps.length).map fun i => qualifiziert ps i && (teil ps i).bundeswahlvorschlag

/-- Nimmt die Partei `i` teil? -/
def aktiv (a : List Bool) (i : Nat) : Bool := a.getD i false

/-- Die Stimmen, mit denen verteilt wird: die der Teilnehmer, sonst null. -/
def aktivStimmen (ps : List Partei) (a : List Bool) (i : Nat) : Nat :=
  if aktiv a i then (teil ps i).stimmen else 0

/-- § 107 Abs 3: die Mandate aus dem ersten und zweiten Verfahren der Parteien ohne (oder wie ohne) Bundeswahlvorschlag. -/
def abzug (ps : List Partei) (a : List Bool) : Nat :=
  summe ps.length fun i => if aktiv a i then 0 else (teil ps i).vorher

/-- § 107 Abs 3: zu verteilende Mandate.
    @key 10001199/p107/abs3 -/
def sitze (ps : List Partei) (a : List Bool) : Nat := mitglieder - abzug ps a

/-- Die Mandatszahlen des schrittweisen Verfahrens in diesem Durchgang. -/
def gerechnet (ps : List Partei) (a : List Bool) : List Nat :=
  dhondtListe ps.length (sitze ps a) (aktivStimmen ps a)

/-- Die kleinste zugeteilte Teilzahl als Bruch `(Stimmen, Teiler)`: die Wahlzahl; `(0, 1)`, wenn nichts zu verteilen ist.
    @key 10001199/p107/abs4
    @key 10001199/p107/abs5 -/
def wahlzahl (ps : List Partei) (a : List Bool) : Nat × Nat :=
  let m := gerechnet ps a
  match (List.range ps.length).filterMap fun i =>
      if 0 < m.getD i 0 then some (aktivStimmen ps a i, m.getD i 0) else none with
  | [] => (0, 1)
  | q :: qs => qs.foldl (fun w x => if x.1 * w.2 < w.1 * x.2 then x else w) q

/-- Mandate, die der Partei sicher zustehen: ohne den Anspruch auf ein Mandat in Höhe genau der Wahlzahl. -/
def grund (ps : List Partei) (a : List Bool) (i : Nat) : Nat :=
  let m := (gerechnet ps a).getD i 0
  let w := wahlzahl ps a
  if decide (0 < m) && (aktivStimmen ps a i * w.2 == w.1 * m) then m - 1 else m

/-- Hat die Partei Anspruch auf ein Mandat in Höhe genau der Wahlzahl (§ 107 Abs 6 Satz 2)? -/
def gleich (ps : List Partei) (a : List Bool) (i : Nat) : Bool :=
  aktiv a i && (aktivStimmen ps a i * (wahlzahl ps a).2 == (wahlzahl ps a).1 * (grund ps a i + 1))

/-- Mandate, die noch auf den Anspruch in Höhe der Wahlzahl entfallen. -/
def rest (ps : List Partei) (a : List Bool) : Nat := sitze ps a - summe ps.length (grund ps a)

/-- Zahl der Parteien mit diesem Anspruch. -/
def anzahlGleich (ps : List Partei) (a : List Bool) : Nat :=
  summe ps.length fun i => if gleich ps a i then 1 else 0

/-- § 107 Abs 6 Satz 3: Würde die Partei ohne das Mandat unter Abs 7 fallen und mit ihm nicht?
    @key 10001199/p107/abs6/satz3 -/
def vorrang (ps : List Partei) (a : List Bool) (i : Nat) : Bool :=
  gleich ps a i && (grund ps a i + 1 == (teil ps i).vorher)

/-- Zahl der Parteien mit Vorrang. -/
def anzahlVorrang (ps : List Partei) (a : List Bool) : Nat :=
  summe ps.length fun i => if vorrang ps a i then 1 else 0

/-- Das Ergebnis eines Durchgangs. `mindestens`: sichere Mandate; `los`: diese Parteien losen um `losMandate`. -/
structure Durchgang where
  mindestens : List Nat
  los : List Bool
  losMandate : Nat
  deriving DecidableEq, Repr

/-- § 107 Abs 6: ein Durchgang. Reichen die Mandate für alle mit gleichem Anspruch, erhalten alle eines. Sonst zuerst
    die mit Vorrang; die übrigen Mandate werden gelost. `none`: mehr Parteien mit Vorrang als Mandate, das Los entscheidet,
    wer unter Abs 7 fällt.
    @key 10001199/p107/abs6/satz1
    @key 10001199/p107/abs6/satz2
    @key 10001199/p107/abs6/satz4 -/
def durchgang (ps : List Partei) (a : List Bool) : Option Durchgang :=
  if anzahlGleich ps a ≤ rest ps a then
    some ⟨(List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0),
      (List.range ps.length).map fun _ => false, 0⟩
  else if rest ps a < anzahlVorrang ps a then none
  else some ⟨(List.range ps.length).map fun i => grund ps a i + (if vorrang ps a i then 1 else 0),
      (List.range ps.length).map fun i => gleich ps a i && !vorrang ps a i && decide (anzahlVorrang ps a < rest ps a),
      rest ps a - anzahlVorrang ps a⟩

/-- § 107 Abs 7: Wer unterschreitet in diesem Durchgang seine Mandate aus dem ersten und zweiten Verfahren? -/
def unter (ps : List Partei) (a : List Bool) (d : Durchgang) (i : Nat) : Bool :=
  aktiv a i && decide (d.mindestens.getD i 0 < (teil ps i).vorher)

/-- Das Ergebnis des dritten Verfahrens: Mandate je Partei im Ganzen (Abs 8), davon offen durch Los. -/
structure Verteilung where
  mandate : List Nat
  los : List Bool
  losMandate : Nat
  teilnahme : List Bool
  wahlzahl : Nat × Nat
  runden : Nat
  deriving DecidableEq, Repr

/-- Das Ergebnis der ganzen Rechnung. -/
inductive Ergebnis where
  /-- Die Eingaben widersprechen § 100 Abs 1 oder ergeben mehr als 183 Mandate. -/
  | unstimmig
  /-- Keine Partei kann die Mandate erhalten; der Text regelt das nicht. -/
  | keinePartei
  /-- Das Los entscheidet, welche Partei unter Abs 7 fällt. -/
  | losUeberAbs7
  /-- Nur für die Rechnung: Wiederholungen aufgebraucht (tritt nicht ein, `nie_erschoepft`). -/
  | erschoepft
  | verteilt (v : Verteilung)
  deriving DecidableEq, Repr

/-- Die Mandate je Partei, wenn sie ohne Los feststehen; `none`, wenn gelost wird oder es kein Ergebnis gibt. -/
def mandateOhneLos : Ergebnis → Option (List Nat)
  | .verteilt v => if v.losMandate == 0 then some v.mandate else none
  | _ => none

/-- § 107 Abs 7 und 8: Durchgänge, bis keine Partei unterschreitet. Wer unterschreitet, wird wie ohne
    Bundeswahlvorschlag behandelt. `fuel` begrenzt die Zahl der Durchgänge (`nie_erschoepft`: es reicht).
    @key 10001199/p107/abs7
    @key 10001199/p107/abs8 -/
def rechne (ps : List Partei) : Nat → List Bool → Nat → Ergebnis
  | 0, _, _ => .erschoepft
  | fuel + 1, a, runde =>
    if 0 < sitze ps a && (summe ps.length (aktivStimmen ps a) == 0) then .keinePartei
    else match durchgang ps a with
    | none => .losUeberAbs7
    | some d =>
      if (List.range ps.length).any (unter ps a d) then
        rechne ps fuel ((List.range ps.length).map fun i => aktiv a i && !unter ps a d i) (runde + 1)
      else .verteilt
        { mandate := (List.range ps.length).map fun i => if aktiv a i then d.mindestens.getD i 0 else (teil ps i).vorher
          los := d.los
          losMandate := d.losMandate
          teilnahme := a
          wahlzahl := wahlzahl ps a
          runden := runde }

/-- Das dritte Ermittlungsverfahren. -/
def ermittlung (ps : List Partei) : Ergebnis :=
  if stimmig ps then rechne ps (ps.length + 1) (anfang ps) 1 else .unstimmig

/-! ## Hilfssätze -/

private theorem summe_le {n : Nat} {f g : Nat → Nat} (h : ∀ i, i < n → f i ≤ g i) : summe n f ≤ summe n g := by
  induction n with
  | zero => simp [summe]
  | succ m ih =>
    simp only [summe]
    exact Nat.add_le_add (ih fun i hi => h i (by omega)) (h m (by omega))

private theorem summe_congr {n : Nat} {f g : Nat → Nat} (h : ∀ i, i < n → f i = g i) : summe n f = summe n g := by
  induction n with
  | zero => rfl
  | succ m ih => simp only [summe, ih fun i hi => h i (by omega), h m (by omega)]

private theorem summe_add (n : Nat) (f g : Nat → Nat) : summe n (fun i => f i + g i) = summe n f + summe n g := by
  induction n with
  | zero => rfl
  | succ m ih => simp only [summe, ih]; omega

private theorem summe_zero (n : Nat) : summe n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ m ih => simp [summe, ih]

private theorem sum_map_range (n : Nat) (f : Nat → Nat) : ((List.range n).map f).sum = summe n f := by
  induction n with
  | zero => rfl
  | succ m ih => simp [List.range_succ, summe, ih]

private theorem getD_map_range {α : Type} (n i : Nat) (f : Nat → α) (d : α) (h : i < n) :
    ((List.range n).map f).getD i d = f i := by
  simp [List.getD_eq_getElem?_getD, h]

/-- Eine Partei ohne Stimmen erhält nichts, wenn eine andere Stimmen hat. -/
private theorem ohne_stimmen (n k : Nat) (s : Nat → Nat) (i j : Nat) (hj : j < n) (hsj : 0 < s j)
    (hi : s i = 0) : dhondt n k s i = 0 := by
  have hn : 0 < n := by omega
  refine Nat.eq_zero_of_not_pos fun hpos => ?_
  have hne : i ≠ j := fun h => by subst h; omega
  have h := dhondt_gewinner_schlaegt_nichtgewonnen n k hn s hj hne hpos
  simp only [besser, hi, Nat.zero_mul, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  have hp : 0 < s j * dhondt n k s i := Nat.mul_pos hsj hpos
  omega

private theorem exists_pos_of_summe {n : Nat} {f : Nat → Nat} (h : 0 < summe n f) : ∃ j, j < n ∧ 0 < f j := by
  induction n with
  | zero => simp [summe] at h
  | succ m ih =>
    by_cases hm : 0 < f m
    · exact ⟨m, by omega, hm⟩
    · simp only [summe] at h
      obtain ⟨j, hj, hf⟩ := ih (by omega)
      exact ⟨j, by omega, hf⟩

/-- Für `i < n`: die Listenrechnung ist `dhondt`. -/
private theorem gerechnet_getD (ps : List Partei) (a : List Bool) (i : Nat) (hi : i < ps.length) :
    (gerechnet ps a).getD i 0 = dhondt ps.length (sitze ps a) (aktivStimmen ps a) i :=
  dhondtListe_eq_dhondt _ _ (by omega) _ i hi

private theorem summe_gerechnet (ps : List Partei) (a : List Bool) (hn : 0 < ps.length) :
    summe ps.length (fun i => (gerechnet ps a).getD i 0) = sitze ps a := by
  rw [summe_congr (fun i hi => gerechnet_getD ps a i hi)]
  exact dhondt_summe _ _ hn _

/-- Jede Partei erhält sicher höchstens so viel wie gerechnet, mit dem gleichen Anspruch mindestens so viel. -/
private theorem grund_schranken (ps : List Partei) (a : List Bool) (i : Nat) (hi : i < ps.length)
    (hv : 0 < sitze ps a → 0 < summe ps.length (aktivStimmen ps a)) :
    grund ps a i ≤ (gerechnet ps a).getD i 0 ∧
      (gerechnet ps a).getD i 0 ≤ grund ps a i + (if gleich ps a i then 1 else 0) := by
  have haktiv : 0 < (gerechnet ps a).getD i 0 → aktiv a i = true := by
    intro hm
    refine Classical.byContradiction fun hna => ?_
    have h0 : aktivStimmen ps a i = 0 := by simp [aktivStimmen, hna]
    rw [gerechnet_getD ps a i hi] at hm
    have hk : 0 < sitze ps a := by
      refine Nat.pos_of_ne_zero fun h => ?_
      rw [h] at hm; simp [dhondt] at hm
    obtain ⟨j, hj, hsj⟩ := exists_pos_of_summe (hv hk)
    rw [ohne_stimmen _ _ _ i j hj hsj h0] at hm
    omega
  have hgrund : grund ps a i = if (decide (0 < (gerechnet ps a).getD i 0) &&
      (aktivStimmen ps a i * (wahlzahl ps a).2 == (wahlzahl ps a).1 * (gerechnet ps a).getD i 0)) = true
      then (gerechnet ps a).getD i 0 - 1 else (gerechnet ps a).getD i 0 := rfl
  have hgleich : gleich ps a i = (aktiv a i &&
      (aktivStimmen ps a i * (wahlzahl ps a).2 == (wahlzahl ps a).1 * (grund ps a i + 1))) := rfl
  generalize (gerechnet ps a).getD i 0 = m at haktiv hgrund ⊢
  by_cases hc : (decide (0 < m) && (aktivStimmen ps a i * (wahlzahl ps a).2 == (wahlzahl ps a).1 * m)) = true
  · rw [ite_eq_left hc] at hgrund
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc
    have h1 : grund ps a i + 1 = m := by omega
    have hgl : gleich ps a i = true := by
      rw [hgleich, haktiv hc.1, h1]; simpa using hc.2
    rw [hgl]; simp; omega
  · rw [ite_eq_right hc] at hgrund
    rw [hgrund]; split <;> omega

/-! ## Sätze -/

/-- Ein Durchgang mit Parteien, die unterschreiten, hat mindestens eine Partei weniger als vorher. -/
private theorem weniger (n : Nat) (a : List Bool) (u : Nat → Bool) (hu : ∀ i, i < n → u i = true → aktiv a i = true)
    (hex : (List.range n).any u = true) :
    summe n (fun i => if aktiv ((List.range n).map fun j => aktiv a j && !u j) i then 1 else 0) <
      summe n (fun i => if aktiv a i then 1 else 0) := by
  have hcongr : ∀ i, i < n → (if aktiv ((List.range n).map fun j => aktiv a j && !u j) i then 1 else 0) =
      if (aktiv a i && !u i) then 1 else 0 := by
    intro i hi
    have : aktiv ((List.range n).map fun j => aktiv a j && !u j) i = (aktiv a i && !u i) :=
      getD_map_range n i (fun j => aktiv a j && !u j) false hi
    rw [this]
  rw [summe_congr hcongr]
  obtain ⟨j, hj, huj⟩ := List.any_eq_true.mp hex
  have hj' : j < n := List.mem_range.mp hj
  have key : ∀ m, m ≤ n → summe m (fun i => if (aktiv a i && !u i) then 1 else 0) + (if j < m then 1 else 0) ≤
      summe m (fun i => if aktiv a i then 1 else 0) := by
    intro m hm
    induction m with
    | zero => simp [summe]
    | succ m ih =>
      have ih' := ih (by omega)
      simp only [summe]
      by_cases hjm : j = m
      · subst hjm
        have hak := hu j hj' huj
        simp [hak, huj, Nat.lt_irrefl] at ih' ⊢; omega
      · have hle : (if (aktiv a m && !u m) then 1 else 0) ≤ (if aktiv a m then 1 else 0 : Nat) := by
          cases aktiv a m <;> cases u m <;> decide
        have hiff : (j < m + 1) ↔ j < m := by omega
        simp only [hiff]
        omega
  have := key n (Nat.le_refl n)
  simp only [hj', ite_true] at this
  omega

/-- § 107 Abs 7: Die Wiederholungen enden. Mit einem Durchgang mehr als Teilnehmern ist die Rechnung immer fertig. -/
theorem rechne_nie_erschoepft (ps : List Partei) : ∀ (fuel : Nat) (a : List Bool) (runde : Nat),
    summe ps.length (fun i => if aktiv a i then 1 else 0) < fuel → rechne ps fuel a runde ≠ .erschoepft := by
  intro fuel
  induction fuel with
  | zero => intro a runde h; omega
  | succ fuel ih =>
    intro a runde h
    unfold rechne
    split
    · simp
    · split
      · simp
      · rename_i d hd
        split
        · rename_i hany
          apply ih
          have := weniger ps.length a (unter ps a d) (fun i _ h => by
            simp only [unter, Bool.and_eq_true] at h; exact h.1) hany
          omega
        · simp

private theorem summe_ein_le (n : Nat) (f : Nat → Bool) : summe n (fun i => if f i then 1 else 0) ≤ n := by
  induction n with
  | zero => simp [summe]
  | succ m ih => simp only [summe]; split <;> omega

/-- Das dritte Verfahren endet für jede Parteienliste. -/
theorem nie_erschoepft (ps : List Partei) : ermittlung ps ≠ .erschoepft := by
  unfold ermittlung
  split
  · apply rechne_nie_erschoepft
    have := summe_ein_le ps.length (fun i => aktiv (anfang ps) i)
    omega
  · simp

/-- Eigenschaften, die jedes `verteilt` trägt: Summe 183 und kein Verlust. -/
private theorem rechne_verteilt (ps : List Partei) (hst : (summe ps.length fun i => (teil ps i).vorher) ≤ mitglieder) :
    ∀ (fuel : Nat) (a : List Bool) (runde : Nat) (v : Verteilung), rechne ps fuel a runde = .verteilt v →
      v.mandate.sum + v.losMandate = mitglieder ∧
      ∀ i, i < ps.length → (teil ps i).vorher ≤ v.mandate.getD i 0 := by
  intro fuel
  induction fuel with
  | zero => intro a runde v h; simp [rechne] at h
  | succ fuel ih =>
    intro a runde v h
    unfold rechne at h
    split at h
    · simp at h
    · rename_i hstimmen
      split at h
      · simp at h
      · rename_i d hd
        split at h
        · exact ih _ _ _ h
        · rename_i hany
          simp only [Ergebnis.verteilt.injEq] at h
          subst h
          have hv : 0 < sitze ps a → 0 < summe ps.length (aktivStimmen ps a) := by
            intro hk
            refine Nat.pos_of_ne_zero fun h0 => hstimmen ?_
            simp [hk, h0]
          have habz : abzug ps a ≤ mitglieder := by
            refine Nat.le_trans (summe_le fun i _ => ?_) hst
            split <;> omega
          have hmd : ∀ i, i < ps.length → aktiv a i = true → (teil ps i).vorher ≤ d.mindestens.getD i 0 := by
            intro i hi hai
            refine Nat.le_of_not_lt fun hlt => hany ?_
            refine List.any_eq_true.mpr ⟨i, List.mem_range.mpr hi, ?_⟩
            simp only [unter, hai, Bool.true_and, decide_eq_true_eq]; exact hlt
          -- Summe der sicheren Mandate
          have hsum : (summe ps.length fun i => if aktiv a i then d.mindestens.getD i 0 else 0) + d.losMandate =
              sitze ps a ∧ ∀ i, i < ps.length → aktiv a i = false → d.mindestens.getD i 0 = 0 := by
            rcases Nat.eq_zero_or_pos ps.length with hn | hn
            · have hz : ps = [] := List.eq_nil_of_length_eq_zero hn
              subst hz
              have hk : sitze [] a = 0 := by
                refine Nat.eq_zero_of_not_pos fun hk => ?_
                have := hv hk; simp [summe] at this
              refine ⟨?_, fun i hi => by simp at hi⟩
              unfold durchgang at hd
              have hg : anzahlGleich [] a ≤ rest [] a := by simp [anzahlGleich, summe]
              simp only [hg, ite_true, Option.some.injEq] at hd
              subst hd; simp [summe, hk]
            have hm := summe_gerechnet ps a hn
            have hgr := fun i (hi : i < ps.length) => grund_schranken ps a i hi hv
            have hgsum : summe ps.length (grund ps a) ≤ sitze ps a := by
              rw [← hm]; exact summe_le fun i hi => (hgr i hi).1
            have hnull : ∀ i, i < ps.length → aktiv a i = false → grund ps a i = 0 ∧ gleich ps a i = false := by
              intro i hi hna
              have hmi : (gerechnet ps a).getD i 0 = 0 := by
                rw [gerechnet_getD ps a i hi]
                rcases Nat.eq_zero_or_pos (sitze ps a) with hk | hk
                · rw [hk]; rfl
                · obtain ⟨j, hj, hsj⟩ := exists_pos_of_summe (hv hk)
                  exact ohne_stimmen _ _ _ i j hj hsj (by simp [aktivStimmen, hna])
              have := (hgr i hi).1
              exact ⟨by omega, by simp [gleich, hna]⟩
            have hvor : ∀ i, i < ps.length → aktiv a i = false → vorrang ps a i = false := by
              intro i hi hna; simp [vorrang, (hnull i hi hna).2]
            unfold durchgang at hd
            split at hd
            · rename_i hle
              simp only [Option.some.injEq] at hd
              subst hd
              have hz : ∀ i, i < ps.length → aktiv a i = false →
                  ((List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0)).getD i 0 = 0 := by
                intro i hi hna
                rw [getD_map_range _ _ _ _ hi, (hnull i hi hna).1, (hnull i hi hna).2]; rfl
              refine ⟨?_, hz⟩
              have h1 : (summe ps.length fun i => if aktiv a i then
                    ((List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0)).getD i 0 else 0) =
                  summe ps.length (fun i => grund ps a i + (if gleich ps a i then 1 else 0)) := by
                refine summe_congr fun i hi => ?_
                cases hai : aktiv a i
                · simp [(hnull i hi hai).1, (hnull i hi hai).2]
                · rw [ite_eq_left rfl, getD_map_range _ _ _ _ hi]
              have h2 : sitze ps a ≤ summe ps.length (fun i => grund ps a i + (if gleich ps a i then 1 else 0)) := by
                rw [← hm]; exact summe_le fun i hi => (hgr i hi).2
              rw [h1, summe_add]
              rw [summe_add] at h2
              simp only [anzahlGleich, rest] at hle
              simp only [Nat.add_zero]
              omega
            · split at hd
              · simp at hd
              · rename_i hgt hnv
                simp only [Option.some.injEq] at hd
                subst hd
                have hz : ∀ i, i < ps.length → aktiv a i = false →
                    ((List.range ps.length).map fun i => grund ps a i + (if vorrang ps a i then 1 else 0)).getD i 0 = 0 := by
                  intro i hi hna
                  rw [getD_map_range _ _ _ _ hi, (hnull i hi hna).1, hvor i hi hna]; rfl
                refine ⟨?_, hz⟩
                have h1 : (summe ps.length fun i => if aktiv a i then
                      ((List.range ps.length).map fun i => grund ps a i + (if vorrang ps a i then 1 else 0)).getD i 0
                      else 0) = summe ps.length (fun i => grund ps a i + (if vorrang ps a i then 1 else 0)) := by
                  refine summe_congr fun i hi => ?_
                  cases hai : aktiv a i
                  · simp [(hnull i hi hai).1, hvor i hi hai]
                  · rw [ite_eq_left rfl, getD_map_range _ _ _ _ hi]
                rw [h1, summe_add]
                simp only [anzahlVorrang, rest] at hnv ⊢
                omega
          refine ⟨?_, ?_⟩
          · simp only [sum_map_range]
            have hsplit : (summe ps.length fun i => if aktiv a i then d.mindestens.getD i 0 else (teil ps i).vorher) =
                (summe ps.length fun i => if aktiv a i then d.mindestens.getD i 0 else 0) + abzug ps a := by
              rw [abzug, ← summe_add]
              refine summe_congr fun i _ => ?_
              cases aktiv a i <;> simp
            rw [hsplit]
            have := hsum.1
            simp only [sitze] at this
            omega
          · intro i hi
            simp only [getD_map_range _ _ _ _ hi]
            split
            · rename_i hai; exact hmd i hi hai
            · exact Nat.le_refl _

/-- § 107 Abs 3 und 8: Sichere Mandate und gelostes zusammen sind 183. -/
theorem summe_183 (ps : List Partei) (v : Verteilung) (h : ermittlung ps = .verteilt v) :
    v.mandate.sum + v.losMandate = 183 := by
  unfold ermittlung at h
  split at h
  · rename_i hs
    have hs' : (summe ps.length fun i => (teil ps i).vorher) ≤ mitglieder := by
      simp only [stimmig, Bool.and_eq_true, decide_eq_true_eq] at hs; exact hs.2
    exact (rechne_verteilt ps hs' _ _ _ _ h).1
  · simp at h

private theorem mandateOhneLos_some {e : Ergebnis} {m : List Nat} (h : mandateOhneLos e = some m) :
    ∃ v, e = .verteilt v ∧ v.losMandate = 0 ∧ v.mandate = m := by
  cases e with
  | verteilt v =>
    simp only [mandateOhneLos] at h
    split at h
    · rename_i hl
      exact ⟨v, rfl, by simpa using hl, by simpa using h⟩
    · simp at h
  | _ => simp [mandateOhneLos] at h

/-- Stehen die Mandate ohne Los fest, sind es zusammen 183. -/
theorem ohne_los_183 (ps : List Partei) (m : List Nat)
    (h : mandateOhneLos (ermittlung ps) = some m) : m.sum = 183 := by
  obtain ⟨v, he, _, rfl⟩ := mandateOhneLos_some h
  have := summe_183 ps v he
  omega

/-- Das Ausgangsbeispiel des Mandatsrechners und ein Gleichstand. -/
theorem rechner_beispiele :
    mandateOhneLos (ermittlung [⟨1290000, 29, 35, true⟩, ⟨1150000, 25, 30, true⟩, ⟨1030000, 22, 28, true⟩, ⟨420000, 6, 7, true⟩,
      ⟨395000, 3, 5, true⟩, ⟨150000, 0, 0, true⟩]) = some [55, 49, 44, 18, 17, 0] ∧
    mandateOhneLos (ermittlung [⟨1500000, 1, 1, true⟩, ⟨1500000, 1, 1, true⟩]) = none := by decide +kernel

/-- § 107 Abs 7 und 8: Keine Partei verliert Mandate aus dem ersten und zweiten Verfahren. -/
theorem niemand_verliert (ps : List Partei) (v : Verteilung) (h : ermittlung ps = .verteilt v) (i : Nat)
    (hi : i < ps.length) : (teil ps i).vorher ≤ v.mandate.getD i 0 := by
  unfold ermittlung at h
  split at h
  · rename_i hs
    have hs' : (summe ps.length fun i => (teil ps i).vorher) ≤ mitglieder := by
      simp only [stimmig, Bool.and_eq_true, decide_eq_true_eq] at hs; exact hs.2
    exact (rechne_verteilt ps hs' _ _ _ _ h).2 i hi
  · simp at h

/-- Kein Los: Keine Partei hat auf ein Mandat in Höhe der Wahlzahl denselben Anspruch, ohne es zu bekommen. -/
def keinLos (ps : List Partei) (a : List Bool) : Prop :=
  ∀ i, i < ps.length → aktivStimmen ps a i * (wahlzahl ps a).2 ≠ (wahlzahl ps a).1 * ((gerechnet ps a).getD i 0 + 1)

/-- § 107 Abs 3 bis 8, ohne Überhang und ohne Los: Die Teilnehmer erhalten die Zahlen des D'Hondt-Verfahrens über die
    Teilnehmer, die übrigen ihre Mandate aus dem ersten und zweiten Verfahren. -/
theorem ohne_ueberhang_dhondt (ps : List Partei) (hs : stimmig ps = true)
    (hv : 0 < sitze ps (anfang ps) → 0 < summe ps.length (aktivStimmen ps (anfang ps)))
    (hk : keinLos ps (anfang ps))
    (hu : ∀ i, i < ps.length → aktiv (anfang ps) i = true →
      (teil ps i).vorher ≤ dhondt ps.length (sitze ps (anfang ps)) (aktivStimmen ps (anfang ps)) i) :
    ∃ v, ermittlung ps = .verteilt v ∧ v.losMandate = 0 ∧ v.runden = 1 ∧ ∀ i, i < ps.length → v.mandate.getD i 0 =
      if aktiv (anfang ps) i then dhondt ps.length (sitze ps (anfang ps)) (aktivStimmen ps (anfang ps)) i
      else (teil ps i).vorher := by
  generalize ha : anfang ps = a at hv hk hu ⊢
  have hgl : ∀ i, i < ps.length → grund ps a i + (if gleich ps a i then 1 else 0) = (gerechnet ps a).getD i 0 := by
    intro i hi
    have hg := grund_schranken ps a i hi hv
    cases hge : gleich ps a i
    · rw [hge] at hg
      simp at hg ⊢; omega
    · have h' := hge
      simp only [gleich, Bool.and_eq_true, beq_iff_eq] at h'
      have hne : grund ps a i ≠ (gerechnet ps a).getD i 0 := by
        intro hc; rw [hc] at h'; exact hk i hi h'.2
      have h2 : (gerechnet ps a).getD i 0 ≤ grund ps a i + 1 := by simpa [hge] using hg.2
      have h3 := hg.1
      simp only [ite_true]
      omega
  have hcount : anzahlGleich ps a ≤ rest ps a := by
    have h1 : summe ps.length (fun i => grund ps a i + (if gleich ps a i then 1 else 0)) = sitze ps a := by
      rcases Nat.eq_zero_or_pos ps.length with hn | hn
      · have hz : ps = [] := List.eq_nil_of_length_eq_zero hn
        subst hz
        have : sitze [] a = 0 := by
          refine Nat.eq_zero_of_not_pos fun hk => ?_
          have := hv hk; simp [summe] at this
        simp [summe, this]
      · rw [summe_congr hgl]; exact summe_gerechnet ps a hn
    rw [summe_add] at h1
    simp only [anzahlGleich, rest]
    omega
  have hd : durchgang ps a = some ⟨(List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0),
      (List.range ps.length).map fun _ => false, 0⟩ := by
    unfold durchgang; rw [ite_eq_left hcount]
  have hmd : ∀ i, i < ps.length →
      ((List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0)).getD i 0 =
      dhondt ps.length (sitze ps a) (aktivStimmen ps a) i := by
    intro i hi
    rw [getD_map_range _ _ _ _ hi, hgl i hi, gerechnet_getD ps a i hi]
  have hkeine : (0 < sitze ps a && (summe ps.length (aktivStimmen ps a) == 0)) = false := by
    refine Bool.eq_false_iff.mpr fun h => ?_
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    have := hv h.1; omega
  have hany : (List.range ps.length).any (unter ps a ⟨(List.range ps.length).map fun i =>
      grund ps a i + (if gleich ps a i then 1 else 0), (List.range ps.length).map fun _ => false, 0⟩) = false := by
    refine List.any_eq_false.mpr fun i hi => ?_
    have hi' := List.mem_range.mp hi
    simp only [unter, Bool.and_eq_true, decide_eq_true_eq, not_and]
    intro hai
    rw [hmd i hi']
    have := hu i hi' hai
    omega
  refine ⟨⟨(List.range ps.length).map (fun i => if aktiv a i then
      ((List.range ps.length).map fun i => grund ps a i + (if gleich ps a i then 1 else 0)).getD i 0 else (teil ps i).vorher),
    (List.range ps.length).map (fun _ => false), 0, a, wahlzahl ps a, 1⟩, ?_, rfl, rfl, ?_⟩
  · unfold ermittlung
    rw [ite_eq_left hs, ha]
    conv => lhs; unfold rechne
    simp only [hkeine, hd, hany]
    rfl
  · intro i hi
    simp only [getD_map_range _ _ _ _ hi]
    split
    · rw [← getD_map_range _ i (fun i => grund ps a i + (if gleich ps a i then 1 else 0)) 0 hi]
      exact hmd i hi
    · rfl

/-! ## Beispiele -/

/-- Überhang: Eine kleine Partei mit drei Mandaten aus dem ersten und zweiten Verfahren bekäme weniger; sie behält sie und
    die anderen teilen die restlichen 180 (zwei Durchgänge). -/
def ueberhangBeispiel : List Partei := [⟨1000, 1, 1, true⟩, ⟨900, 0, 0, true⟩, ⟨10, 1, 3, true⟩]

set_option maxRecDepth 4000 in
theorem ueberhang_ergebnis :
    ermittlung ueberhangBeispiel = .verteilt ⟨[95, 85, 3], [false, false, false], 0, [true, true, false], (1000, 95), 2⟩ := by
  decide +kernel

/-- Zwei Wiederholungen: Erst fällt die dritte Partei unter Abs 7, dann auch die zweite; die erste bekommt den Rest. -/
def zweimalBeispiel : List Partei := [⟨5, 1, 1, true⟩, ⟨19, 1, 67, true⟩, ⟨28, 1, 101, true⟩]

set_option maxRecDepth 4000 in
theorem zwei_wiederholungen :
    ermittlung zweimalBeispiel = .verteilt ⟨[15, 67, 101], [false, false, false], 0, [true, false, false], (5, 15), 3⟩ := by
  decide +kernel

set_option maxRecDepth 4000 in
/-- Gleichstand am letzten Mandat: zwei gleich starke Parteien, 183 ist ungerade; das Los ist offen. -/
theorem gleichstand_offen :
    ermittlung [⟨100, 0, 0, true⟩, ⟨100, 0, 0, true⟩] =
      .verteilt ⟨[91, 91], [true, true], 1, [true, true], (100, 92), 1⟩ := by decide +kernel

/-- Zwei gleich starke Parteien und eine dritte; das letzte Mandat liegt zwischen den zweien. Ohne Vorrang: Los. -/
def losBeispiel (a b : Nat) : List Partei := [⟨100, 0, a, true⟩, ⟨100, 0, b, true⟩, ⟨154, 0, 0, true⟩]

set_option maxRecDepth 4000 in
theorem los_ohne_vorrang :
    ermittlung (losBeispiel 1 1) = .verteilt ⟨[51, 51, 80], [true, true, false], 1, [true, true, true], (100, 52), 1⟩ := by
  decide +kernel

set_option maxRecDepth 4000 in
/-- § 107 Abs 6 Satz 3: Fiele die erste Partei ohne das Mandat unter Abs 7, bekommt sie es ohne Los. -/
theorem los_vorrang :
    ermittlung (losBeispiel 52 1) = .verteilt ⟨[52, 51, 80], [false, false, false], 0, [true, true, true], (100, 52), 1⟩ := by
  decide +kernel

set_option maxRecDepth 4000 in
/-- § 107 Abs 6 Satz 4: Trifft das auf beide zu, entscheidet das Los, welche unter Abs 7 fällt. -/
theorem los_ueber_abs7 : ermittlung (losBeispiel 52 52) = .losUeberAbs7 := by decide +kernel

/-- § 107 Abs 2, genau auf, knapp unter und über 4 Prozent ohne Grundmandat: 400 von 10 000 Stimmen nimmt teil, 399 nicht,
    401 ja; mit Grundmandat auch mit 300. -/
theorem huerde_grenzen :
    qualifiziert [⟨9600, 0, 0, true⟩, ⟨400, 0, 0, true⟩] 1 = true ∧
    qualifiziert [⟨9601, 0, 0, true⟩, ⟨399, 0, 0, true⟩] 1 = false ∧
    qualifiziert [⟨9599, 0, 0, true⟩, ⟨401, 0, 0, true⟩] 1 = true ∧
    qualifiziert [⟨9700, 0, 0, true⟩, ⟨300, 1, 1, true⟩] 1 = true := by decide

set_option maxRecDepth 4000 in
/-- § 106 Abs 1: Ohne Bundeswahlvorschlag keine Teilnahme; die Mandate aus dem ersten und zweiten Verfahren werden
    abgezogen (§ 107 Abs 3). -/
theorem ohne_bundeswahlvorschlag :
    ermittlung [⟨600, 0, 0, true⟩, ⟨400, 3, 3, false⟩] =
      .verteilt ⟨[180, 3], [false, false], 0, [true, false], (600, 180), 1⟩ := by decide +kernel

/-- Widersprüchliche Eingaben (Mandate ohne Hürde, mehr als 183) und das Fehlen jeder Partei. -/
theorem grenzfaelle :
    ermittlung [⟨9800, 0, 0, true⟩, ⟨200, 0, 5, true⟩] = .unstimmig ∧
    ermittlung [⟨500, 100, 100, true⟩, ⟨500, 100, 100, true⟩] = .unstimmig ∧
    ermittlung [⟨500, 0, 0, true⟩] ≠ .unstimmig ∧
    ermittlung [⟨500, 0, 0, false⟩] = .keinePartei ∧ ermittlung [] = .keinePartei := by decide +kernel

set_option maxRecDepth 4000 in
/-- § 107 Abs 4 und 5: die Wahlzahl ist die kleinste zugeteilte Teilzahl. Eine Partei ohne Teilnahme zählt nicht, bei gleichen
    Teilzahlen gilt die der ersten Partei, auch die einzige Teilzahl einer kleinen Partei kann die kleinste sein; ohne
    Parteien ist sie (0, 1). -/
theorem wahlzahl_faelle :
    (let ps : List Partei := [⟨100, 0, 0, false⟩, ⟨100, 0, 0, true⟩, ⟨200, 0, 0, true⟩]; wahlzahl ps (anfang ps)) = (100, 61) ∧
    (let ps : List Partei := [⟨100, 0, 0, true⟩, ⟨200, 0, 0, true⟩]; wahlzahl ps (anfang ps)) = (100, 61) ∧
    (let ps : List Partei := [⟨200, 0, 0, true⟩, ⟨100, 0, 0, true⟩]; wahlzahl ps (anfang ps)) = (200, 122) ∧
    (let ps : List Partei := [⟨100000, 0, 0, true⟩, ⟨547, 1, 1, true⟩]; wahlzahl ps (anfang ps)) = (547, 1) ∧
    (let ps : List Partei := [⟨200, 0, 0, true⟩, ⟨300, 0, 0, true⟩]; wahlzahl ps (anfang ps)) = (300, 110) ∧
    wahlzahl [] [] = (0, 1) := by decide +kernel

/-- Die Eingaben: Mandate aus den ersten beiden Verfahren hat nur, wer die Hürde nimmt (auch ein einziges zählt); eine Stelle
    außerhalb der Liste ist eine leere Partei, und ohne Durchgänge gibt es keine Antwort. -/
theorem eingaben_faelle :
    stimmig [⟨9800, 0, 0, true⟩, ⟨200, 0, 1, true⟩] = false ∧ stimmig [⟨9800, 0, 0, true⟩, ⟨200, 0, 0, true⟩] = true ∧
    teil [] 0 = ⟨0, 0, 0, false⟩ ∧ rechne [] 0 [] 1 = .erschoepft := by decide

end AustrianLawLean.NRWO.DrittesVerfahren
