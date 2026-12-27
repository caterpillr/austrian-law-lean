import AustrianLawLean.MSchG.Schutzfristen

/-!
# Ende des Kündigungsschutzes nach der Entbindung für jedes Datum (Vertiefung zu `MSchG.Schutzfristen`)

Fassung: wie `MSchG.Schutzfristen` (RIS, geltende Fassung am 6. Dezember 2026; § 10 MSchG `NOR40178133`,
§ 902 ABGB `NOR12018626`, Wortlaut dort). Zum Wortlaut von § 10 Abs 1 MSchG: „Dienstnehmerinnen kann während
der Schwangerschaft und bis zum Ablauf von vier Monaten nach der Entbindung rechtswirksam nicht gekündigt
werden, es sei denn, daß dem Dienstgeber die Schwangerschaft beziehungsweise Entbindung nicht bekannt ist.“

`MSchG.Schutzfristen` hat das Ende des Schutzes zweimal gerechnet: als Tag, der dem Entbindungstag
entspricht (`Schutzfristen.geschuetztNachEntbindungAm`, § 902 Abs 2 ABGB), und über die Zahl der abgelaufenen
Monatsfristen, die `Mutterschutz.inSchutzfrist` verlangt (`Schutzfristen.geschuetztNachModulAm`). Dass beide
übereinstimmen, steht dort als `Schutzfristen.grenztag_stimmt` an fünf Tagen. Dieses Modul beweist es für jede
Entbindung und jeden Tag (gültige Daten ab dem 1. Jänner 2000, `modul_gleich_tag`) und zeigt, was daraus für das Ende folgt:
der Schutz endet am Tag `plusMonate b 4` und nie später oder früher (`schutz_gdw_tageszahl`), er lebt nach
seinem Ende nicht wieder auf (`schutz_endet_endgueltig`), bei späterer Entbindung endet der Schutz nicht
früher (`schutzende_mono`). Hilfssatz: Die Zählung der abgelaufenen Monatsfristen reicht aus Bauart nicht über zwölf
(`volleMonate_hoechstens_12`).

Hinweis zur Aussage von `modul_gleich_tag`: Beide Seiten rechnen mit `plusMonate` und derselben Lesart (§ 902
Abs 2 ABGB, entsprechender Tag). Der Satz zeigt die innere Übereinstimmung zweier Formulierungen des Modells
(Tagesvergleich mit dem Fristende gegen Zählung abgelaufener Monatsfristen), keine unabhängige Bestätigung
gegen das Gesetz.

Das Modul ändert nichts an `MSchG.Schutzfristen`. Alles gilt unter der Lesart dieses Moduls (Ende der Frist am
entsprechenden Tag nach § 902 Abs 2 ABGB; die andere Lesart zeigt `Schutzfristen.lesart_vortag_unterschied`,
Issue #99 offen). Die Sätze sagen nichts darüber, welche Lesart die Gerichte anwenden.

## Rechtsprechung

Keine eigene: Die Sätze sind Rechnung aus dem Wortlaut (Rechtsprechung zum Fristende des § 10 Abs 1 MSchG und
die Suchen dazu stehen in `MSchG.Schutzfristen`, Issue #99).

## Befunde

* **Beide Zählungen des Schutzendes stimmen für jeden Tag überein (`modul_gleich_tag`):** Für jede Entbindung
  `b` und jeden Tag `k` (gültige Daten ab 1600) ist `geschuetztNachModulAm b k = geschuetztNachEntbindungAm b k`.
  Das trägt auch Monatsenden: Bei der Entbindung am 31. Oktober endet der Schutz am 28. Februar (29. im
  Schaltjahr: `modul_gleich_tag_schaltjahr`), nicht am 1. März (`modul_gleich_tag_beispiel`).
* **Das Ende ist an der Tageszahl scharf (`schutz_gdw_tageszahl`):** Der Schutz besteht am Tag `k` genau dann,
  wenn `toTag k ≤ toTag (plusMonate b 4)`; die Grenze ist also einschließlich. Gilt für gültige Daten ab 1600 und für Tage `k` nach der Entbindung (davor ist der Schutz nicht Gegenstand; ohne Dienstgeberkenntnis, Lesart des Fristendes: Issue #99).
* **Kein Wiederaufleben, spätere Entbindung nicht früher (`schutz_endet_endgueltig`, `schutzende_mono`):** Wer
  an einem Tag nicht mehr geschützt ist, ist es an keinem späteren; für die spätere Entbindung
  liegt das Ende nicht früher: Ein Tag, an dem die frühere Entbindung noch geschützt ist, ist es auch für die
  spätere (Tage vor der Entbindung selbst sind nicht Gegenstand, das Modell nimmt `k` nach der Entbindung an).

## Nicht modelliert

* Alles, was `MSchG.Schutzfristen` nicht modelliert (Kenntnis des Dienstgebers, Fehlgeburt, Zustimmung des
  Gerichts, Schutz während der Schwangerschaft). Insbesondere gilt das Ende nach vier Monaten nur ohne Karenz: Wird Karenz nach § 15 Abs 1 und 3 MSchG in Anspruch genommen,
  „so erstreckt sich der Kündigungs- und Entlassungsschutz nach den §§ 10 und 12 bis zum Ablauf von vier Wochen nach Beendigung der Karenz“ (§ 15 Abs 4 MSchG, `NOR40255811`). Die Sätze gelten für Daten ab dem 1. Jänner 2000
  (Tageszählung in `Grundlagen.Datum`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 1 MSchG, § 902 Abs 2 ABGB (Ende des Kündigungsschutzes nach der Entbindung für jedes Datum) | `modul_gleich_tag`, `schutz_gdw_tageszahl`, `schutz_endet_endgueltig`, `schutzende_mono`

namespace AustrianLawLean.MSchG.SchutzfristenAllgemein

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum (toTag plusMonate)
open AustrianLawLean.MSchG

/-- `Datum.lt` ist auf gültigen Daten ab 1600 die Ordnung der Tageszahlen. -/
theorem lt_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) : Datum.lt a b = true ↔ toTag a < toTag b :=
  ⟨Datum.toTag_lt a b ha hb ha2, Datum.lt_of_toTag_lt a b ha hb hb2⟩

/-- `Datum.le` ist auf gültigen Daten ab 1600 die Ordnung der Tageszahlen (nicht größer). -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) : Datum.le a b = true ↔ toTag a ≤ toTag b := by
  constructor
  · intro h
    have h1 : Datum.lt b a = false := Datum.lt_eq_false_of_le b a h
    rcases Nat.lt_or_ge (toTag b) (toTag a) with hc | hc
    · have := (lt_iff_toTag b a hb ha hb2 ha2).2 hc
      rw [h1] at this
      exact absurd this (by decide)
    · exact hc
  · intro h
    cases hc : Datum.le a b with
    | true => rfl
    | false =>
      have h2 : Datum.lt b a = true := by
        simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not,
          beq_eq_false_iff_ne] at hc
        simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
        omega
      have := (lt_iff_toTag b a hb ha hb2 ha2).1 h2
      omega

/-- Eine Frist von `m` Monaten ab einem gültigen Datum ab 1600 endet an einem gültigen Datum ab 1600. -/
theorem plusMonate_ok (b : Datum) (m : Nat) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr) :
    (plusMonate b m).gueltig = true ∧ 1600 ≤ (plusMonate b m).jahr := by
  refine ⟨(Datum.plusMonate_klemmt b m hb).1, ?_⟩
  simp only [plusMonate]
  omega

/-- Liegt das Ende der Frist von `m + 1` Monaten vor dem Tag `k`, so auch das Ende der Frist von `m` Monaten. -/
theorem lt_antitone (b k : Datum) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr)
    (hk : k.gueltig = true) (hk2 : 1600 ≤ k.jahr) (m : Nat)
    (h : Datum.lt (plusMonate b (m + 1)) k = true) : Datum.lt (plusMonate b m) k = true := by
  obtain ⟨g1, j1⟩ := plusMonate_ok b m hb h2
  obtain ⟨g2, j2⟩ := plusMonate_ok b (m + 1) hb h2
  have h1 := (lt_iff_toTag _ _ g2 hk j2 hk2).1 h
  have h3 := Datum.plusMonate_mono_monate b m (m + 1) hb h2 (Nat.le_succ m)
  exact (lt_iff_toTag _ _ g1 hk j1 hk2).2 (by omega)

/-- Es gibt höchstens zwölf abgelaufene Monatsfristen: Die Zählung ist durch die Liste der Monate 0 bis 12
    beschränkt (so ist `Schutzfristen.volleMonateSeit` gebaut). -/
theorem volleMonate_hoechstens_12 (b k : Datum) : Schutzfristen.volleMonateSeit b k ≤ 12 := by
  unfold Schutzfristen.volleMonateSeit
  have := List.length_filter_le (fun m => Datum.lt (plusMonate b m) k) (List.range 13)
  simp only [List.length_range] at this
  omega

/-- Die Länge der gefilterten Liste wächst um höchstens eins, wenn `n` um eins wächst. -/
theorem laenge_succ (p : Nat → Bool) (n : Nat) :
    ((List.range (n + 1)).filter p).length = ((List.range n).filter p).length + (if p n = true then 1 else 0) := by
  rw [List.range_succ, List.filter_append]
  by_cases h : p n = true <;> simp [h]

/-- Gilt `p` für `k` nicht und folgt aus `p (m + 1)` immer `p m`, so erfüllen höchstens `k` Zahlen unter `n`
    die Bedingung. -/
theorem laenge_hoechstens (p : Nat → Bool) (anti : ∀ m, p (m + 1) = true → p m = true) (k : Nat)
    (hk : p k = false) (n : Nat) : ((List.range n).filter p).length ≤ k := by
  have alle' : ∀ d, p (k + d) = false := by
    intro d
    induction d with
    | zero => exact hk
    | succ d ih =>
      cases h : p (k + (d + 1)) with
      | false => rfl
      | true => rw [anti (k + d) h] at ih; exact absurd ih (by decide)
  have alle : ∀ m, k ≤ m → p m = false := by
    intro m hm
    have := alle' (m - k)
    rwa [show k + (m - k) = m by omega] at this
  induction n with
  | zero => simp
  | succ n ih =>
    rw [laenge_succ]
    by_cases hn : k ≤ n
    · rw [alle n hn]; simpa using ih
    · have := List.length_filter_le p (List.range n)
      simp only [List.length_range] at this
      by_cases h : p n = true <;> simp [h] <;> omega

/-- Gilt `p` für `k`, und folgt aus `p (m + 1)` immer `p m`, so erfüllen mindestens `min n (k + 1)` Zahlen
    unter `n` die Bedingung. -/
theorem laenge_mindestens (p : Nat → Bool) (anti : ∀ m, p (m + 1) = true → p m = true) (k : Nat)
    (hk : p k = true) (n : Nat) : min n (k + 1) ≤ ((List.range n).filter p).length := by
  have alle' : ∀ d, d ≤ k → p (k - d) = true := by
    intro d
    induction d with
    | zero => intro _; simpa using hk
    | succ d ih =>
      intro hd
      have := anti (k - (d + 1)) (by rw [show k - (d + 1) + 1 = k - d by omega]; exact ih (by omega))
      exact this
  have alle : ∀ m, m ≤ k → p m = true := by
    intro m hm
    have := alle' (k - m) (by omega)
    rwa [show k - (k - m) = m by omega] at this
  induction n with
  | zero => simp
  | succ n ih =>
    rw [laenge_succ]
    by_cases hn : n ≤ k
    · rw [alle n hn]; simp; omega
    · by_cases h : p n = true <;> simp [h] <;> omega

/-- **Tagesvergleich mit dem Fristende und Zählung abgelaufener Monatsfristen stimmen für jeden Tag überein:** Für jede
    Entbindung `b` und jeden Tag `k` (gültige Daten ab 1600) ist der Schutz nach `Mutterschutz.inSchutzfrist`
    bei der Zahl der abgelaufenen Monatsfristen genau dann gegeben, wenn `k` nicht nach dem Tag
    `plusMonate b 4` liegt. Damit ist `Schutzfristen.grenztag_stimmt` (fünf Tage) für alle Tage bewiesen. -/
theorem modul_gleich_tag (b k : Datum) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr)
    (hk : k.gueltig = true) (hk2 : 1600 ≤ k.jahr) :
    Schutzfristen.geschuetztNachModulAm b k = Schutzfristen.geschuetztNachEntbindungAm b k := by
  have anti := lt_antitone b k hb h2 hk hk2
  obtain ⟨g4, j4⟩ := plusMonate_ok b 4 hb h2
  have hle : Datum.le k (plusMonate b 4) = true ↔ ¬ Datum.lt (plusMonate b 4) k = true := by
    rw [le_iff_toTag _ _ hk g4 hk2 j4, lt_iff_toTag _ _ g4 hk j4 hk2]
    omega
  unfold Schutzfristen.geschuetztNachModulAm Schutzfristen.geschuetztNachEntbindungAm
    Schutzfristen.volleMonateSeit Mutterschutz.inSchutzfrist
  by_cases p4 : Datum.lt (plusMonate b 4) k = true
  · have hn : Datum.le k (plusMonate b 4) = false := by
      cases h : Datum.le k (plusMonate b 4) with
      | false => rfl
      | true => exact absurd p4 (hle.1 h)
    have := laenge_mindestens (fun m => Datum.lt (plusMonate b m) k) anti 4 p4 13
    simp only [hn]
    have : ¬ (((List.range 13).filter (fun m => Datum.lt (plusMonate b m) k)).length - 1 < 4) := by
      have h5 : min 13 (4 + 1) = 5 := by decide
      rw [h5] at this
      omega
    simp [this]
  · have hl := hle.2 p4
    have := laenge_hoechstens (fun m => Datum.lt (plusMonate b m) k) anti 4 (by simpa using p4) 13
    simp only [hl]
    have h4 : ((List.range 13).filter (fun m => Datum.lt (plusMonate b m) k)).length - 1 < 4 := by omega
    simp [h4]

/-- **Das Ende ist an der Tageszahl scharf:** Der Schutz nach § 10 Abs 1 MSchG besteht am Tag `k` genau dann,
    wenn die Tageszahl von `k` nicht größer ist als die des Tages `plusMonate b 4` (einschließlich). Das Modell nimmt `k` nach der
    Entbindung an: Für Tage vor der Entbindung liefert der Satz „geschützt“, was hier nicht Gegenstand ist; die Kenntnis des
    Dienstgebers und die Lesart des Fristendes (Issue #99) stehen unter „Nicht modelliert“ bzw. im Kopf. -/
theorem schutz_gdw_tageszahl (b k : Datum) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr)
    (hk : k.gueltig = true) (hk2 : 1600 ≤ k.jahr) :
    Schutzfristen.geschuetztNachEntbindungAm b k = true ↔ toTag k ≤ toTag (plusMonate b 4) := by
  obtain ⟨g4, j4⟩ := plusMonate_ok b 4 hb h2
  exact le_iff_toTag k _ hk g4 hk2 j4

/-- **Kein Wiederaufleben:** Ist die Dienstnehmerin nach derselben Entbindung `b` an einem Tag `k` nicht mehr
    geschützt, so an keinem späteren Tag `k'` (Tageszahl nicht kleiner). -/
theorem schutz_endet_endgueltig (b k k' : Datum) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr)
    (hk : k.gueltig = true) (hk2 : 1600 ≤ k.jahr) (hk' : k'.gueltig = true) (hk'2 : 1600 ≤ k'.jahr)
    (hkk : toTag k ≤ toTag k') (h : Schutzfristen.geschuetztNachEntbindungAm b k = false) :
    Schutzfristen.geschuetztNachEntbindungAm b k' = false := by
  cases h' : Schutzfristen.geschuetztNachEntbindungAm b k' with
  | false => rfl
  | true =>
    have a := (schutz_gdw_tageszahl b k' hb h2 hk' hk'2).1 h'
    have : Schutzfristen.geschuetztNachEntbindungAm b k = true :=
      (schutz_gdw_tageszahl b k hb h2 hk hk2).2 (by omega)
    rw [h] at this
    exact absurd this (by decide)

/-- **Wer später entbindet, hat ein nicht früheres Schutzende (nicht: eine nicht kürzere Schutzdauer):** Liegt die Entbindung `b` nicht nach `b'`, so ist jeder
    Tag, an dem die Entbindung `b` geschützt ist, auch für `b'` geschützt (das Ende `plusMonate b' 4` liegt nicht
    vor `plusMonate b 4`; mit der Klemmregel kann es gleich liegen, `Datum.plusMonate_nicht_streng`). Der Satz
    sagt nichts über Tage vor der Entbindung `b'` (das Modell nimmt `k` nach der Entbindung an). -/
theorem schutzende_mono (b b' k : Datum) (hb : b.gueltig = true) (hb' : b'.gueltig = true)
    (h2 : 1600 ≤ b.jahr) (hle : Datum.le b b' = true) (hk : k.gueltig = true) (hk2 : 1600 ≤ k.jahr)
    (h : Schutzfristen.geschuetztNachEntbindungAm b k = true) :
    Schutzfristen.geschuetztNachEntbindungAm b' k = true := by
  have h2' : 1600 ≤ b'.jahr := by
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle
    omega
  have a := (schutz_gdw_tageszahl b k hb h2 hk hk2).1 h
  have m := Datum.plusMonate_mono b b' 4 hb hb' h2 hle
  exact (schutz_gdw_tageszahl b' k hb' h2' hk hk2).2 (by omega)

/-- Beispiele zu den Sätzen: Bei der Entbindung am 31. Oktober 2026 endet der Schutz am 28. Februar 2027
    (Kontrollrechnung mit `decide`; beide Zählungen sagen „geschützt“), am
    1. März nicht mehr (beide Zählungen sagen „nicht geschützt“, ebenso am 2. März).
    Auch die Entbindung am 30. Oktober hat am 28. Februar noch Schutz (die Grenze fällt bei beiden auf
    denselben Tag, die Klemmregel). -/
theorem modul_gleich_tag_beispiel :
    Schutzfristen.geschuetztNachModulAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    Schutzfristen.geschuetztNachModulAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 3, 2⟩ = false ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 30⟩ ⟨2027, 2, 28⟩ = true := by
  decide +kernel

/-- Die Sätze greifen an einem Beispiel: Für die Entbindung am 31. Oktober 2026 und den Tag 1. März 2027 gilt
    `modul_gleich_tag` (beide Zählungen gleich) und der Schutz ist beendet. -/
example : Schutzfristen.geschuetztNachModulAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ =
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ :=
  modul_gleich_tag _ _ (by decide) (by decide) (by decide) (by decide)

/-- `schutzende_mono` an Daten: Der Schutz der Entbindung am 30. Oktober 2026 am 28. Februar 2027 überträgt sich
    auf die Entbindung am 31. Oktober 2026. -/
example : Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true :=
  schutzende_mono ⟨2026, 10, 30⟩ ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)

/-- Im Schaltjahr: Bei der Entbindung am 31. Oktober 2027 endet der Schutz am 29. Februar 2028, am 1. März 2028
    nicht mehr (beide Zählungen). -/
theorem modul_gleich_tag_schaltjahr :
    Schutzfristen.geschuetztNachModulAm ⟨2027, 10, 31⟩ ⟨2028, 2, 29⟩ = true ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2027, 10, 31⟩ ⟨2028, 2, 29⟩ = true ∧
    Schutzfristen.geschuetztNachModulAm ⟨2027, 10, 31⟩ ⟨2028, 3, 1⟩ = false ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2027, 10, 31⟩ ⟨2028, 3, 1⟩ = false := by
  decide +kernel

/-- `schutz_gdw_tageszahl` und `schutz_endet_endgueltig` an Daten (Entbindung am 15. März 2026, Ende am 15. Juli
    2026): Der 15. Juli liegt nicht nach dem Ende, der 16. Juli ist nicht mehr geschützt, und damit auch der
    1. August nicht. Außerdem `schutzende_mono` mit echt späterem Ende: Bei Entbindung am 15. März ist der 15. Juli
    geschützt, also auch bei Entbindung am 20. März (Ende 20. Juli). -/
example : Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 3, 15⟩ ⟨2026, 7, 15⟩ = true ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 3, 15⟩ ⟨2026, 8, 1⟩ = false ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 3, 20⟩ ⟨2026, 7, 15⟩ = true :=
  ⟨(schutz_gdw_tageszahl _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide),
   schutz_endet_endgueltig ⟨2026, 3, 15⟩ ⟨2026, 7, 16⟩ ⟨2026, 8, 1⟩ (by decide) (by decide) (by decide)
     (by decide) (by decide) (by decide) (by decide) (by decide),
   schutzende_mono ⟨2026, 3, 15⟩ ⟨2026, 3, 20⟩ ⟨2026, 7, 15⟩ (by decide) (by decide) (by decide) (by decide)
     (by decide) (by decide)
     ((schutz_gdw_tageszahl _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide))⟩

end AustrianLawLean.MSchG.SchutzfristenAllgemein
