/-!
# Datum: gemeinsamer Kalendertyp mit Tageszählung und Fristrechnung

Dieses Modul enthält keine Gesetzeszitate. Es ist das reine Kalendermodul des Repositories (Issue #82):
der Datumstyp `Grundlagen.Datum` (Jahr, Monat, Tag im gregorianischen Kalender), die Gültigkeit, die
kalendarische Ordnung, `folgetag` und `vortag`, die Tageszählung `toTag` (Tage ab dem 1. 1. 2000, Tag 0, ein
Samstag) samt Umkehrung `ofTag`, `wochentag`, `plusTage` und die Monatsrechnung mit Klemmregel
(`plusMonate`, `plusJahre`: fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats). Die Normen, die diese
Rechnung verlangen, stehen in den Modulen, die sie verwenden: § 902 Abs 2 ABGB in `Grundlagen/Lebensalter.lean`,
§ 32 Abs 2 AVG in `AVG/Fristen.lean`, § 108 BAO in `BAO/Fristen.lean`. Die Rechtsprechung zu den
Fristen steht dort, nicht hier.

Bewusste Ausnahme: `APG.Geburt` (Jahr, Monat) bleibt ein eigener Typ, weil das APG die Geburt nur
monatsgenau verwendet.

## Befunde

* **Streng monoton (`toTag_lt`):** Für gültige Daten ab dem Jahr 2000 folgt aus `lt a b` die Ungleichung
  `toTag a < toTag b`. `toTag_folgetag`: Der Folgetag hat die nächste Tageszahl, über
  Monatsende und Jahreswechsel; `vortag_folgetag`: `vortag` macht `folgetag` rückgängig.
* **Monatsfrist klemmt (`plusMonate_klemmt`):** Das Ergebnis von `plusMonate` ist für gültige Daten wieder
  gültig, sein Tag ist nicht größer als der Ausgangstag (31. Jänner plus ein Monat gleich 28. oder 29.
  Februar).
* **Formel (`tageVorJahr`, `tageVorMonat`):** Die Tageszählung ist eine geschlossene Formel statt einer
  Summe über Jahre; das hält `decide` und Beweise klein.
* **Umkehrung bewiesen (`ofTag_toTag`, `toTag_ofTag`, `ofTag_gueltig`):** Für jedes gültige Datum ab 2000 ist
  `ofTag (toTag d) = d`, und für jede Tageszahl `t` ist `ofTag t` gültig, ab 2000 und hat die Tageszahl `t`.
  Daraus: `toTag` ist auf gültigen Daten ab 2000 injektiv (`toTag_inj`), eine Frist von `n` Tagen endet genau
  `n` Tageszahlen später (`toTag_plusTage`), und der Wochentag rückt um `n` weiter (`wochentag_plusTage`);
  kalendarisch gilt beides für Daten ab 2000.
* **Monatsfrist 28 bis 31 Tage (`monatsfrist_laenge`):** Für jedes gültige Datum ab 2000 liegt das
  rechnerische Ende einer Frist von einem Monat (`plusMonate d 1`, mit Klemmregel) mindestens 28 und
  höchstens 31 Tage später; beide Grenzen werden erreicht (`monatsfrist_grenzen`: 31. 1. 2023 bis 28. 2. 2023,
  16. 1. 2026 bis 16. 2. 2026). Nach der Verschiebung über freie Tage kann eine Monatsfrist länger sein
  (`BAO.Saeumnis.faelligkeit_beispiele`: Bekanntgabe 25. 11. 2026, Ende 28. 12. 2026, 33 Tage).
* **Jahresfrist 365 oder 366 Tage (`jahresfrist_laenge`, `jahresfrist_grenzen`):** ebenso für `plusJahre d 1`
  (29. 2. 2024 bis 28. 2. 2025 sind 365 Tage, 1. 3. 2023 bis 1. 3. 2024 sind 366).
* **Monatsrechnung monoton (`plusMonate_mono`):** Für gültige Daten ab 2000 und jede Zahl von Monaten endet die
  Frist eines späteren Beginns rechnerisch nicht früher; wegen der Klemmregel nicht streng
  (`plusMonate_nicht_streng`: 30. und 31. Jänner 2023 plus ein Monat sind beide der 28. Februar 2023).
  Ebenso in der Zahl der Monate (`plusMonate_mono_monate`): Mehr Monate enden rechnerisch nicht früher.
* **Frist von `n` Monaten, scharf bis 24 Monate (`monate_laenge`):** Für jedes gültige Datum ab 2000 und jedes `n` liegt das
  rechnerische Ende von `n` Monaten zwischen `monateUntergrenze n` und `monateObergrenze n` Tagen nach dem Beginn:
  zwei Monate 59 bis 62 Tage (nicht 56 bis 62, wie die einfache Schranke `28 · n` bis `31 · n` sagen würde), drei Monate
  89 bis 92, sechs Monate 181 bis 184. Die untere Schranke wird für jedes `n` bis 24 erreicht, die obere für jedes `n`
  bis 23 (`monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`). Zwölf Monate mehr sind immer 365 oder 366 Tage
  mehr (`plusMonate_zwoelf_mehr`), zwei Jahre 730 oder 731 Tage (`zwei_jahre_laenge`, scharf; die allgemeine obere
  Schranke sagt dort 732). Für jede Zahl von Monaten sind diese Schranken richtig; die obere ist ab 24 Monaten nicht mehr
  scharf, die untere ab 85 Monaten (`scharf_gegen_einfach`).
* **Frist von `n` Monaten, scharf für jedes `n` (`monate_laenge_scharf`):** Für jedes gültige Datum ab 2000 und jedes `n` liegt das
  rechnerische Ende von `n` Monaten zwischen `monateKuerzeste n` und `monateLaengste n` Tagen nach dem Beginn, und beide
  Schranken werden für jedes `n` erreicht: die untere immer beim Beginn am 31. Jänner 2097 (`monate_kuerzeste_erreicht`), die
  obere beim Beginn am 1. März, 1. Mai oder 1. Juli 2303 (`monate_laengste_erreicht`). Die Schranken zählen die Schaltjahre im
  Fenster der Frist: unter `q` aufeinanderfolgenden Jahren ab 2000 sind es mindestens `schaltjahreMindestens q` und höchstens
  `schaltjahreHoechstens q` (`schaltjahre_fenster`); weil 2100, 2200 und 2300 keine Schaltjahre sind, können sieben Jahre
  hintereinander ohne 29. Februar sein (2097 bis 2103). Drei Jahre sind 1095 oder 1096 Tage, fünf Jahre 1825 bis 1827, zehn
  Jahre 3651 bis 3653, dreißig Jahre 10 956 bis 10 958 (`monate_scharf_jahre`). Die kürzesten Längen kommen
  erst bei Fristen um das Jahr 2100 vor: Beginnt eine Frist von `q` Jahren in einem Jahr `j` mit `j + q < 2100`, ist sie
  mindestens `365 · q + q / 4` Tage lang (`jahre_vor_2100`), vier Jahre also 1461 statt 1460, zehn Jahre bei einem Beginn in
  den Jahren 2000 bis 2089 mindestens 3652 statt 3651. Rechnerisch, vor der
  Verschiebung über freie Tage; der gregorianische Kalender wird ohne Ende fortgeschrieben (die Sätze gelten für jedes Jahr ab
  2000).

## Prüfung der Zählung

* **Gegenüber der früheren Definition (Test, kein Beweis):** `AVG.Fristen.Datum.toTag` zählte mit einer
  Summe über die Jahre (`List.foldl` über `List.range`). Ein einmaliger `#eval` in einer Testdatei
  (inzwischen gelöscht) verglich beide Zählungen für alle 36 890 Tage der Jahre 2000 bis 2100: kein
  Unterschied; ebenso für alle 182 987 Tage von 2000 bis 2500. Dasselbe `#eval` prüfte `ofTag (toTag d) = d`
  für alle diese Tage und `toTag (ofTag t) = t` mit gültigem Ergebnis für die ersten 164 000 Tage ab 2000.
* **Vor dem Jahr 2000:** `toTag` zählt dann nur den Tag im Jahr (die Jahre vor 2000 gehen mit 0 ein), wie
  die frühere Definition auch (`toTag ⟨1999, 12, 31⟩ = 364`). Nicht streng monoton und `ofTag` ist dort nicht
  die Umkehrung. Per `grep` über alle Datumsliterale mit Jahr vor 2000 sind das nur Geburtsdaten,
  die an `lebensalter` und `geburtstag` gehen (die rechnen ohne `toTag`), nicht an Fristen.
* **Umkehrung `ofTag`:** Allgemein bewiesen (`ofTag_toTag`, `ofTag_spec`; seit 10. 12. 2026, vorher nur an
  Randfällen und mit dem `#eval` oben geprüft). Der Beweis gleicht die Jahresschätzung in `ofTag` (400 Jahre sind
  146 097 Tage) mit der Formel `tageVorJahr` ab: Diese weicht von `146097 * y / 400` um weniger als zwei Tage ab
  (`tageVorJahr_unten`, `tageVorJahr_oben`), darum liegt die Schätzung höchstens ein Jahr daneben, und die
  Berichtigung in `ofTag` trifft das richtige Jahr (`ofTagJahr_spec`). Die Beispiele an Randfällen unten
  (Monatsende, Jahresende, 28. und 29. Februar, die Jahre 2100 und 2400) bleiben als Rechenbeispiele.

## Nicht modelliert

* Uhrzeiten (siehe `Grundlagen/Uhrzeit.lean`), Zeitzonen, Kalenderwechsel vor dem gregorianischen Kalender,
  Sonn- und Feiertage (Kalender mit Feiertagen: `AVG/Fristen.lean`).
* `plusTage` und `ofTag` gelten für Tageszahlen ab 2000, also für Daten ab dem 1. 1. 2000.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Ein Kalendertag im gregorianischen Kalender (Jahr, Monat 1 bis 12, Tag 1 bis 31; ob ein Wert ein
    wirklicher Kalendertag ist, sagt `Datum.gueltig`). -/
structure Datum where
  /-- Jahr. -/
  jahr : Nat
  /-- Monat 1 bis 12. -/
  monat : Nat
  /-- Tag des Monats. -/
  tag : Nat
  deriving DecidableEq, Repr

namespace Datum

/-- Gregorianische Schaltjahrregel. -/
def schaltjahr (j : Nat) : Bool :=
  (j % 4 == 0 && j % 100 != 0) || j % 400 == 0

/-- Zahl der Tage im Monat `m` des Jahres `j` (0 für ungültige Monatsnummern). -/
def tageImMonat (j m : Nat) : Nat :=
  match m with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if schaltjahr j then 29 else 28
  | _ => 0

/-- Ein gültiger Kalendertag. -/
def gueltig (d : Datum) : Bool :=
  1 ≤ d.monat && d.monat ≤ 12 && 1 ≤ d.tag && d.tag ≤ tageImMonat d.jahr d.monat

/-- Kalendarische Ordnung: `a` liegt vor `b` oder ist gleich `b`. -/
def le (a b : Datum) : Bool :=
  a.jahr < b.jahr ||
    (a.jahr == b.jahr && (a.monat < b.monat || (a.monat == b.monat && a.tag ≤ b.tag)))

/-- Strenge kalendarische Ordnung: `a` liegt vor `b`. -/
def lt (a b : Datum) : Bool :=
  a.jahr < b.jahr ||
    (a.jahr == b.jahr && (a.monat < b.monat || (a.monat == b.monat && a.tag < b.tag)))

/-- Hilfszahl zur linearen Ordnung auf Daten (für gültige Daten streng ordnungserhaltend). -/
def schluessel (d : Datum) : Nat := d.jahr * 400 + d.monat * 32 + d.tag

/-- Liegt `b` nicht nach `a`, so liegt `a` nicht vor `b` (gilt für beliebige Werte). -/
theorem lt_eq_false_of_le (a b : Datum) (h : le b a = true) : lt a b = false := by
  cases hl : lt a b with
  | false => rfl
  | true =>
    simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hl
    simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    omega

/-- Liegt `b` vor `a`, so liegt `a` nicht vor oder gleich `b` (gilt für beliebige Werte). -/
theorem le_eq_false_of_lt (a b : Datum) (h : lt b a = true) : le a b = false := by
  cases hl : le a b with
  | false => rfl
  | true =>
    simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hl
    simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    omega

theorem le_iff_schluessel (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) :
    le a b = true ↔ a.schluessel ≤ b.schluessel := by
  simp only [gueltig, tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  have ham : a.monat ≤ 12 := ha.1.1.2
  have hbm : b.monat ≤ 12 := hb.1.1.2
  have hat : a.tag ≤ 31 := by
    have h := ha.2
    match hm : a.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  have hbt : b.tag ≤ 31 := by
    have h := hb.2
    match hm : b.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  simp only [le, schluessel, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

theorem lt_iff_schluessel (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) :
    lt a b = true ↔ a.schluessel < b.schluessel := by
  simp only [gueltig, tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  have ham : a.monat ≤ 12 := ha.1.1.2
  have hbm : b.monat ≤ 12 := hb.1.1.2
  have hat : a.tag ≤ 31 := by
    have h := ha.2
    match hm : a.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  have hbt : b.tag ≤ 31 := by
    have h := hb.2
    match hm : b.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  simp only [lt, schluessel, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Der Tag nach `d` (Kalendertag, mit Monats- und Jahreswechsel). -/
def folgetag (d : Datum) : Datum :=
  if d.tag < tageImMonat d.jahr d.monat then ⟨d.jahr, d.monat, d.tag + 1⟩
  else if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩
  else ⟨d.jahr + 1, 1, 1⟩

/-- Der Vortag von `d` (Kalendertag, mit Monats- und Jahreswechsel). -/
def vortag (d : Datum) : Datum :=
  if 1 < d.tag then ⟨d.jahr, d.monat, d.tag - 1⟩
  else if 1 < d.monat then ⟨d.jahr, d.monat - 1, tageImMonat d.jahr (d.monat - 1)⟩
  else ⟨d.jahr - 1, 12, 31⟩

/-! ## Tageszählung -/

/-- Zahl der Tage vom 1. 1. 2000 bis zum 1. 1. des Jahres `j` (für `j ≥ 2000`; für frühere Jahre 0).
    Geschlossene Formel der gregorianischen Schaltjahrregel. Sie zählt die Schaltjahre ab 2000 mit
    `(y + 3) / 4 - (y + 99) / 100 + (y + 399) / 400` für `y = j - 2000`; das stimmt, weil 2000 durch 400
    teilbar ist und die Schaltjahrregel sich alle 400 Jahre wiederholt. -/
def tageVorJahr (j : Nat) : Nat :=
  365 * (j - 2000) + (j - 2000 + 3) / 4 - (j - 2000 + 99) / 100 + (j - 2000 + 399) / 400

/-- Zahl der Tage vom 1. Jänner bis zum Anfang des Monats `m` im Jahr `j` (für `m` von 1 bis 12;
    für größere `m` die Länge des ganzen Jahres). -/
def tageVorMonat (j m : Nat) : Nat :=
  (match m with
    | 0 | 1 => 0
    | 2 => 31
    | 3 => 59
    | 4 => 90
    | 5 => 120
    | 6 => 151
    | 7 => 181
    | 8 => 212
    | 9 => 243
    | 10 => 273
    | 11 => 304
    | 12 => 334
    | _ => 365) + (if 3 ≤ m && schaltjahr j then 1 else 0)

/-- Tageszahl ab dem 1. Jänner 2000 (Tag 0, ein Samstag). Für Jahre vor 2000 ist die Jahreszählung
    nach unten auf 0 abgeschnitten (es zählt nur der Tag im Jahr); sinnvoll ist `toTag` ab dem
    Jahr 2000. -/
def toTag (d : Datum) : Nat :=
  tageVorJahr d.jahr + tageVorMonat d.jahr d.monat + d.tag - 1

/-- Wochentag als Zahl: 0 Montag bis 6 Sonntag (Tag 0, der 1. Jänner 2000, war ein Samstag). -/
def wochentag (d : Datum) : Nat := (toTag d + 5) % 7

/-- Das Kalenderdatum zur Tageszahl `t` ab dem 1. 1. 2000 (Umkehrung von `toTag` für Jahre ab 2000).
    Das Jahr wird aus dem Mittelwert von 146 097 Tagen je 400 Jahren geschätzt und um höchstens ein
    Jahr berichtigt, den Monat zählt `tageVorMonat` ab; keine Schleife, damit `decide` flach bleibt. -/
def ofTag (t : Nat) : Datum :=
  let j0 := 2000 + t * 400 / 146097
  let j := if tageVorJahr (j0 + 1) ≤ t then j0 + 1 else if t < tageVorJahr j0 then j0 - 1 else j0
  let dj := t - tageVorJahr j
  let z := fun k => if tageVorMonat j k ≤ dj then 1 else 0
  let m := 1 + z 2 + z 3 + z 4 + z 5 + z 6 + z 7 + z 8 + z 9 + z 10 + z 11 + z 12
  ⟨j, m, dj - tageVorMonat j m + 1⟩

/-- Das Datum `n` Tage nach `d` (über die Tageszählung; für Jahre ab 2000). -/
def plusTage (d : Datum) (n : Nat) : Datum := ofTag (toTag d + n)

/-- Das Datum `n` Monate nach `d` mit Klemmregel: fehlt der Tag im Zielmonat, der letzte Tag dieses
    Monats (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG, § 108 Abs 2 BAO). -/
def plusMonate (d : Datum) (n : Nat) : Datum :=
  let gm := d.monat - 1 + n
  let j := d.jahr + gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (tageImMonat j m)⟩

/-- Das Datum `n` Jahre nach `d` mit Klemmregel (29. Februar wird zum 28. Februar). -/
def plusJahre (d : Datum) (n : Nat) : Datum := plusMonate d (12 * n)

/-! ## Sätze zur Tageszählung -/

theorem tageImMonat_pos (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 1 ≤ tageImMonat j m := by
  match m, h1, h2 with
  | 1, _, _ | 3, _, _ | 5, _, _ | 7, _, _ | 8, _, _ | 10, _, _ | 12, _, _ => simp [tageImMonat]
  | 4, _, _ | 6, _, _ | 9, _, _ | 11, _, _ => simp [tageImMonat]
  | 2, _, _ => simp only [tageImMonat]; split <;> omega

theorem tageVorMonat_succ (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 11) :
    tageVorMonat j (m + 1) = tageVorMonat j m + tageImMonat j m := by
  match m, h1, h2 with
  | 1, _, _ | 3, _, _ | 4, _, _ | 5, _, _ | 6, _, _ | 7, _, _ | 8, _, _ | 9, _, _ | 10, _, _
  | 11, _, _ => cases h : schaltjahr j <;> simp [tageVorMonat, tageImMonat, h]
  | 2, _, _ => cases h : schaltjahr j <;> simp [tageVorMonat, tageImMonat, h]

theorem tageVorMonat_mono (j : Nat) :
    ∀ k m, 1 ≤ m → m + k ≤ 12 → tageVorMonat j m ≤ tageVorMonat j (m + k) := by
  intro k
  induction k with
  | zero => intro m _ _; exact Nat.le_refl _
  | succ k ih =>
    intro m h1 h2
    have := ih m h1 (by omega)
    have h3 := tageVorMonat_succ j (m + k) (by omega) (by omega)
    rw [← Nat.add_assoc, h3]
    omega

/-- Der Anfang des Dezembers plus 31 Tage ist das Jahresende. -/
theorem tageVorMonat_dezember (j : Nat) :
    tageVorMonat j 12 + 31 = if schaltjahr j then 366 else 365 := by
  cases h : schaltjahr j <;> simp [tageVorMonat, h]

theorem tageVorJahr_succ (y : Nat) (hy : 2000 ≤ y) :
    tageVorJahr (y + 1) = tageVorJahr y + (if schaltjahr y then 366 else 365) := by
  by_cases h : schaltjahr y = true
  · simp only [h, ↓reduceIte]
    simp only [schaltjahr, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
    simp only [tageVorJahr]
    rcases h with ⟨h1, h2⟩ | h1 <;> omega
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    have h' : schaltjahr y = false := by simpa using h
    simp only [schaltjahr, Bool.or_eq_false_iff, Bool.and_eq_false_iff] at h'
    simp only [tageVorJahr]
    simp at h'
    obtain ⟨h1 | h1, h2⟩ := h' <;> omega

theorem tageVorJahr_mono (a b : Nat) (ha : 2000 ≤ a) (h : a ≤ b) :
    tageVorJahr a ≤ tageVorJahr b := by
  have key : ∀ k, tageVorJahr a ≤ tageVorJahr (a + k) := by
    intro k
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih =>
      rw [← Nat.add_assoc, tageVorJahr_succ _ (by omega)]
      omega
  have := key (b - a)
  rwa [Nat.add_sub_of_le h] at this

/-- Ein gültiges Datum liegt innerhalb seines Jahres: Tag im Jahr höchstens Jahreslänge. -/
theorem tageImJahr_le (d : Datum) (hd : d.gueltig = true) :
    tageVorMonat d.jahr d.monat + d.tag ≤ if schaltjahr d.jahr then 366 else 365 := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  have h5 := tageVorMonat_mono d.jahr (12 - d.monat) d.monat h1 (by omega)
  have h6 := tageVorMonat_dezember d.jahr
  have h7 : tageVorMonat d.jahr d.monat + tageImMonat d.jahr d.monat ≤ tageVorMonat d.jahr 12 + 31 := by
    by_cases hm : d.monat = 12
    · rw [hm]; simp only [tageImMonat]; omega
    · have h8 := tageVorMonat_succ d.jahr d.monat h1 (by omega)
      have h9 := tageVorMonat_mono d.jahr (12 - (d.monat + 1)) (d.monat + 1) (by omega) (by omega)
      have : d.monat + 1 + (12 - (d.monat + 1)) = 12 := by omega
      rw [this] at h9
      omega
  omega

/-- Die Tageszählung ist auf gültigen Daten ab 2000 streng monoton bezüglich der kalendarischen
    Ordnung `lt`. -/
theorem toTag_lt (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h2000 : 2000 ≤ a.jahr) (hlt : lt a b = true) : toTag a < toTag b := by
  have hla := tageImJahr_le a ha
  have hlb := tageImJahr_le b hb
  have ha' := ha
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
  simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt
  unfold toTag
  rcases hlt with hj | ⟨hj, hm | ⟨hm, ht⟩⟩
  · -- späteres Jahr
    have h1 := tageVorJahr_succ a.jahr h2000
    have h2 := tageVorJahr_mono (a.jahr + 1) b.jahr (by omega) (by omega)
    have h4 : (if schaltjahr a.jahr then 366 else 365) = 366 ∨ (if schaltjahr a.jahr then 366 else 365) = 365 := by
      split <;> simp
    omega
  · -- gleiches Jahr, späterer Monat
    have h1 := tageVorMonat_succ a.jahr a.monat ha'.1.1.1 (by omega)
    have h2 := tageVorMonat_mono a.jahr (b.monat - (a.monat + 1)) (a.monat + 1) (by omega) (by omega)
    have h3 : a.monat + 1 + (b.monat - (a.monat + 1)) = b.monat := by omega
    rw [h3] at h2
    rw [← hj]
    omega
  · rw [hj, hm]
    omega

/-- Der Folgetag hat die nächste Tageszahl (für gültige Daten ab 2000). -/
theorem toTag_folgetag (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (folgetag d) = toTag d + 1 := by
  have hl := tageImJahr_le d hd
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  unfold folgetag
  by_cases ht : d.tag < tageImMonat d.jahr d.monat
  · simp only [ht, ite_true, toTag]
    omega
  · have ht' : d.tag = tageImMonat d.jahr d.monat := by omega
    by_cases hm : d.monat < 12
    · simp only [ht, hm, ite_true, ite_false, toTag]
      have := tageVorMonat_succ d.jahr d.monat h1 (by omega)
      simp only [tageVorMonat]
      simp only [tageVorMonat] at this
      omega
    · have hm' : d.monat = 12 := by omega
      simp only [ht, hm, ite_false, toTag]
      have h5 := tageVorJahr_succ d.jahr h2000
      have h6 := tageVorMonat_dezember d.jahr
      have h8 : tageVorMonat (d.jahr + 1) 1 = 0 := by simp [tageVorMonat]
      rw [hm'] at ht'
      simp only [tageImMonat] at ht'
      rw [h8, hm']
      simp only [hm'] at hl
      omega

/-- Die Monatsfrist klemmt: das Ergebnis ist ein gültiges Datum, dessen Tag nicht größer ist als der
    Tag des Ausgangsdatums. -/
theorem plusMonate_klemmt (d : Datum) (n : Nat) (hd : d.gueltig = true) :
    (plusMonate d n).gueltig = true ∧ (plusMonate d n).tag ≤ d.tag := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  have hm : 1 ≤ (d.monat - 1 + n) % 12 + 1 ∧ (d.monat - 1 + n) % 12 + 1 ≤ 12 := by omega
  have hp := tageImMonat_pos (d.jahr + (d.monat - 1 + n) / 12) ((d.monat - 1 + n) % 12 + 1) hm.1 hm.2
  simp only [plusMonate, gueltig, Bool.and_eq_true]
  exact ⟨⟨⟨⟨decide_eq_true hm.1, decide_eq_true hm.2⟩, decide_eq_true (by omega)⟩,
    decide_eq_true (Nat.min_le_right _ _)⟩, Nat.min_le_left _ _⟩

theorem vortag_folgetag (d : Datum) (hd : d.gueltig = true) : vortag (folgetag d) = d := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  cases d with
  | mk j m t =>
    simp only at h1 h2 h3 h4
    simp only [folgetag, vortag]
    by_cases ht : t < tageImMonat j m
    · simp only [ht, ite_true]
      have : 1 < t + 1 := by omega
      simp only [this, ite_true]
      simp
    · have h5 : t = tageImMonat j m := by omega
      by_cases hm : m < 12
      · have : ¬ (1 < 1) := by omega
        have h6 : 1 < m + 1 := by omega
        simp only [ht, hm, ite_true, ite_false, this, h6]
        simp
        omega
      · have hm' : m = 12 := by omega
        have : ¬ (1 < 1) := by omega
        subst hm'
        simp only [tageImMonat] at h5
        simp only [ht, hm, ite_false, this]
        simp
        omega

/-! ## Umkehrung der Tageszählung (für alle Tageszahlen)

Die Jahresschätzung in `ofTag` liegt nie mehr als ein Jahr daneben: Mit `y = t * 400 / 146097` gilt
`146097 * y ≤ 400 * t`, und die Formel `tageVorJahr` weicht von `146097 * y / 400` um weniger als zwei Tage ab
(`tageVorJahr_unten`, `tageVorJahr_oben`). Daraus folgt, dass `ofTag` für jede Tageszahl das richtige Jahr
wählt (`ofTagJahr_spec`), dann den richtigen Monat (`ofTagMonat_eq`, `monat_existiert`). -/

/-- Untere Schranke der Jahreszählung: Nach `y` Jahren ab 2000 sind mindestens `146097 * y / 400 - 1` Tage
    vergangen (in ganzen Zahlen: `146097 * y ≤ 400 * tageVorJahr (2000 + y) + 396`). -/
theorem tageVorJahr_unten (y : Nat) : 146097 * y ≤ 400 * tageVorJahr (2000 + y) + 396 := by
  simp only [tageVorJahr]
  omega

/-- Obere Schranke der Jahreszählung: Nach `y` Jahren ab 2000 sind höchstens `146097 * y / 400 + 2` Tage
    vergangen (in ganzen Zahlen: `400 * tageVorJahr (2000 + y) ≤ 146097 * y + 699`). -/
theorem tageVorJahr_oben (y : Nat) : 400 * tageVorJahr (2000 + y) ≤ 146097 * y + 699 := by
  simp only [tageVorJahr]
  omega

/-- Das Jahr, das `ofTag` für die Tageszahl `t` wählt (dieselbe Rechnung wie in `ofTag`, als eigene
    Definition für die Beweise; `ofTag_eq`). -/
def ofTagJahr (t : Nat) : Nat :=
  let j0 := 2000 + t * 400 / 146097
  if tageVorJahr (j0 + 1) ≤ t then j0 + 1 else if t < tageVorJahr j0 then j0 - 1 else j0

/-- Das von `ofTag` gewählte Jahr ist richtig: Es beginnt nicht nach dem Tag `t`, und das folgende Jahr
    beginnt nach ihm; es ist nie vor 2000. Gilt für jede Tageszahl `t`. -/
theorem ofTagJahr_spec (t : Nat) :
    2000 ≤ ofTagJahr t ∧ tageVorJahr (ofTagJahr t) ≤ t ∧ t < tageVorJahr (ofTagJahr t + 1) := by
  have hy1 : 146097 * (t * 400 / 146097) ≤ 400 * t := by omega
  have hy2 : 400 * t < 146097 * (t * 400 / 146097 + 1) := by omega
  generalize hy : t * 400 / 146097 = y at hy1 hy2
  simp only [ofTagJahr, hy]
  by_cases h1 : tageVorJahr (2000 + y + 1) ≤ t
  · simp only [h1, ↓reduceIte]
    have := tageVorJahr_unten (y + 2)
    rw [show 2000 + (y + 2) = 2000 + y + 1 + 1 by omega] at this
    exact ⟨by omega, trivial, by omega⟩
  · simp only [h1, ↓reduceIte]
    by_cases h2 : t < tageVorJahr (2000 + y)
    · simp only [h2, ↓reduceIte]
      have hy0 : 1 ≤ y := by
        rcases Nat.eq_zero_or_pos y with h | h
        · subst h; simp [tageVorJahr] at h2
        · exact h
      have := tageVorJahr_oben (y - 1)
      rw [show 2000 + (y - 1) = 2000 + y - 1 by omega] at this
      refine ⟨by omega, by omega, ?_⟩
      rw [show 2000 + y - 1 + 1 = 2000 + y by omega]
      exact h2
    · simp only [h2, ↓reduceIte]
      omega

/-- Der Monat, den `ofTag` aus dem Tag im Jahr `dj` (0 ist der 1. Jänner) bildet: 1 plus die Zahl der
    Monate 2 bis 12, deren Anfang nicht nach `dj` liegt (dieselbe Rechnung wie in `ofTag`). -/
def ofTagMonat (j dj : Nat) : Nat :=
  let z := fun k => if tageVorMonat j k ≤ dj then 1 else 0
  1 + z 2 + z 3 + z 4 + z 5 + z 6 + z 7 + z 8 + z 9 + z 10 + z 11 + z 12

/-- Liegt der Tag im Jahr `dj` im Monat `m` (nicht vor seinem Anfang, vor dem Anfang des nächsten), so
    wählt `ofTag` genau diesen Monat. -/
theorem ofTagMonat_eq (j dj m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (hlo : tageVorMonat j m ≤ dj)
    (hhi : dj < tageVorMonat j m + tageImMonat j m) : ofTagMonat j dj = m := by
  have hz : ∀ k, 1 ≤ k → k ≤ 12 →
      (if tageVorMonat j k ≤ dj then 1 else 0) = (if k ≤ m then 1 else 0) := by
    intro k hk1 hk2
    by_cases hk : k ≤ m
    · have := tageVorMonat_mono j (m - k) k hk1 (by omega)
      rw [show k + (m - k) = m by omega] at this
      simp only [hk, ↓reduceIte, show tageVorMonat j k ≤ dj by omega]
    · have hs := tageVorMonat_succ j m h1 (by omega)
      have := tageVorMonat_mono j (k - (m + 1)) (m + 1) (by omega) (by omega)
      rw [show m + 1 + (k - (m + 1)) = k by omega] at this
      simp only [hk, ↓reduceIte, show ¬ tageVorMonat j k ≤ dj by omega]
  simp only [ofTagMonat]
  rw [hz 2 (by omega) (by omega), hz 3 (by omega) (by omega), hz 4 (by omega) (by omega),
    hz 5 (by omega) (by omega), hz 6 (by omega) (by omega), hz 7 (by omega) (by omega),
    hz 8 (by omega) (by omega), hz 9 (by omega) (by omega), hz 10 (by omega) (by omega),
    hz 11 (by omega) (by omega), hz 12 (by omega) (by omega)]
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals rfl

/-- Jeder Tag im Jahr (`dj` kleiner als die Jahreslänge) liegt in einem der Monate 1 bis 12 (nur die Existenz;
    dass `ofTag` genau diesen Monat wählt, sagt `ofTagMonat_eq`). -/
theorem monat_existiert (j dj : Nat) (h : dj < if schaltjahr j then 366 else 365) :
    ∃ m, 1 ≤ m ∧ m ≤ 12 ∧ tageVorMonat j m ≤ dj ∧ dj < tageVorMonat j m + tageImMonat j m := by
  have hauf : ∀ n, n ≤ 10 → dj < tageVorMonat j (n + 2) →
      ∃ m, 1 ≤ m ∧ m ≤ n + 1 ∧ tageVorMonat j m ≤ dj ∧ dj < tageVorMonat j m + tageImMonat j m := by
    intro n
    induction n with
    | zero =>
      intro _ hd
      refine ⟨1, by omega, by omega, by simp [tageVorMonat], ?_⟩
      have : tageVorMonat j (0 + 2) = tageVorMonat j 1 + tageImMonat j 1 :=
        tageVorMonat_succ j 1 (by omega) (by omega)
      omega
    | succ n ih =>
      intro hn hd
      by_cases hd' : dj < tageVorMonat j (n + 2)
      · obtain ⟨m, h1, h2, h3, h4⟩ := ih (by omega) hd'
        exact ⟨m, h1, by omega, h3, h4⟩
      · have : tageVorMonat j (n + 1 + 2) = tageVorMonat j (n + 2) + tageImMonat j (n + 2) :=
          tageVorMonat_succ j (n + 2) (by omega) (by omega)
        exact ⟨n + 2, by omega, by omega, by omega, by omega⟩
  by_cases h12 : dj < tageVorMonat j 12
  · obtain ⟨m, h1, h2, h3, h4⟩ := hauf 10 (by omega) h12
    exact ⟨m, h1, by omega, h3, h4⟩
  · have := tageVorMonat_dezember j
    refine ⟨12, by omega, by omega, by omega, ?_⟩
    simp only [tageImMonat]
    omega

/-- `ofTag` in Teilen: Jahr `ofTagJahr`, Monat `ofTagMonat`, Tag der Rest (ausgewiesen: entfaltet `ofTag`). -/
theorem ofTag_eq (t : Nat) :
    ofTag t = ⟨ofTagJahr t, ofTagMonat (ofTagJahr t) (t - tageVorJahr (ofTagJahr t)),
      t - tageVorJahr (ofTagJahr t) -
        tageVorMonat (ofTagJahr t) (ofTagMonat (ofTagJahr t) (t - tageVorJahr (ofTagJahr t))) + 1⟩ := by
  rfl

/-- **Umkehrung, erste Richtung:** Für jede Tageszahl `t` ist `ofTag t` ein gültiges Datum ab dem Jahr 2000,
    und seine Tageszahl ist wieder `t`. -/
theorem ofTag_spec (t : Nat) :
    (ofTag t).gueltig = true ∧ 2000 ≤ (ofTag t).jahr ∧ toTag (ofTag t) = t := by
  rw [ofTag_eq]
  obtain ⟨hj, hlo, hhi⟩ := ofTagJahr_spec t
  generalize ofTagJahr t = j at *
  have hs := tageVorJahr_succ j hj
  have hlen : t - tageVorJahr j < (if schaltjahr j then 366 else 365) := by
    rw [hs] at hhi
    omega
  obtain ⟨m, h1, h2, h3, h4⟩ := monat_existiert j (t - tageVorJahr j) hlen
  rw [ofTagMonat_eq j _ m h1 h2 h3 h4]
  simp only [gueltig, toTag, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨⟨h1, h2⟩, by omega⟩, by omega⟩, hj, by omega⟩

/-- Für jede Tageszahl `t`: `toTag (ofTag t) = t`. -/
theorem toTag_ofTag (t : Nat) : toTag (ofTag t) = t := (ofTag_spec t).2.2

/-- Für jede Tageszahl `t` ist `ofTag t` ein gültiges Datum. -/
theorem ofTag_gueltig (t : Nat) : (ofTag t).gueltig = true := (ofTag_spec t).1

/-- Ein gültiges Datum hat einen Tag von höchstens 31. -/
theorem tag_le_31 (d : Datum) (hd : d.gueltig = true) : d.tag ≤ 31 := by
  simp only [gueltig, tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at hd
  have h := hd.2
  match hm : d.monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
  | 4 | 6 | 9 | 11 => simp [hm] at h; omega
  | 2 => simp [hm] at h; split at h <;> omega
  | 0 => omega
  | n + 13 => omega

/-- Zwei gültige Daten ab 2000 mit derselben Tageszahl sind gleich: `toTag` ist dort injektiv. -/
theorem toTag_inj (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) (h : toTag a = toTag b) : a = b := by
  have hta := tag_le_31 a ha
  have htb := tag_le_31 b hb
  have ha' := ha
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
  rcases Nat.lt_trichotomy a.schluessel b.schluessel with hlt | heq | hgt
  · have := toTag_lt a b ha hb ha2 ((lt_iff_schluessel a b ha hb).2 hlt)
    omega
  · simp only [schluessel] at heq
    obtain ⟨ja, ma, ta⟩ := a
    obtain ⟨jb, mb, tb⟩ := b
    simp only at ha' hb' hta htb heq ⊢
    simp only [mk.injEq]
    have hj : ja = jb := by omega
    subst hj
    have hm : ma = mb := by omega
    subst hm
    exact ⟨rfl, rfl, by omega⟩
  · have := toTag_lt b a hb ha hb2 ((lt_iff_schluessel b a hb ha).2 hgt)
    omega

/-- **Umkehrung, zweite Richtung:** Für jedes gültige Datum ab dem Jahr 2000 gilt `ofTag (toTag d) = d`.
    Damit ist die frühere Prüfung an Randfällen und mit `#eval` (siehe Dateikopf) durch einen Beweis ersetzt. -/
theorem ofTag_toTag (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    ofTag (toTag d) = d := by
  obtain ⟨h1, h2, h3⟩ := ofTag_spec (toTag d)
  exact toTag_inj _ _ h1 hd h2 h2000 h3

/-- **Gegenrichtung von `toTag_lt`:** Hat `a` eine kleinere Tageszahl als `b` (beide gültig, `b` ab 2000), so liegt
    `a` kalendarisch vor `b`. Damit lassen sich Aussagen über Tageszahlen (etwa die Länge von Fristen) in Aussagen
    über `lt` übersetzen (verwendet in `LAG.Urlaub.verjaehrt_iff`). -/
theorem lt_of_toTag_lt (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (hb2 : 2000 ≤ b.jahr)
    (h : toTag a < toTag b) : lt a b = true := by
  rcases Nat.lt_trichotomy a.schluessel b.schluessel with hlt | heq | hgt
  · exact (lt_iff_schluessel a b ha hb).2 hlt
  · exfalso
    have hab : a = b := by
      have hta := tag_le_31 a ha
      have htb := tag_le_31 b hb
      have ha' := ha
      have hb' := hb
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
      simp only [schluessel] at heq
      obtain ⟨ja, ma, ta⟩ := a
      obtain ⟨jb, mb, tb⟩ := b
      simp only at ha' hb' hta htb heq ⊢
      simp only [mk.injEq]
      have hj : ja = jb := by omega
      subst hj
      have hm : ma = mb := by omega
      subst hm
      exact ⟨rfl, rfl, by omega⟩
    rw [hab] at h
    exact Nat.lt_irrefl _ h
  · have := toTag_lt b a hb ha hb2 ((lt_iff_schluessel b a hb ha).2 hgt)
    omega

/-- Beispiel zu `lt_of_toTag_lt`: Der 28. Februar 2026 hat eine kleinere Tageszahl als der 1. März 2026, also liegt er
    davor. -/
example : lt ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ = true :=
  lt_of_toTag_lt _ _ (by decide) (by decide) (by decide) (by decide)

/-- Eine Frist von `n` Tagen ab `d` endet genau `n` Tageszahlen später (auch über Monats-, Jahres- und
    Jahrhundertgrenzen). Als Aussage über Tageszahlen gilt das für jedes Datum `d`; kalendarisch sinnvoll ist es
    nur für Daten ab 2000, weil `toTag` vorher nur den Tag im Jahr zählt (Kopf, „Vor dem Jahr 2000“): etwa ist
    `plusTage ⟨1999, 12, 31⟩ 1` der 31. 12. 2000. -/
theorem toTag_plusTage (d : Datum) (n : Nat) : toTag (plusTage d n) = toTag d + n :=
  toTag_ofTag _

/-- `plusTage` liefert für jedes Datum und jedes `n` ein gültiges Datum (ab 2000; für Anfangsdaten vor 2000
    nicht das kalendarisch richtige, siehe `toTag_plusTage`). -/
theorem plusTage_gueltig (d : Datum) (n : Nat) : (plusTage d n).gueltig = true :=
  ofTag_gueltig _

/-- Null Tage nach einem gültigen Datum ab 2000 ist das Datum selbst. -/
theorem plusTage_null (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    plusTage d 0 = d := by
  simp only [plusTage, Nat.add_zero]
  exact ofTag_toTag d hd h2000

/-- Der Wochentag rückt mit jedem Tag um eins weiter: `n` Tage nach `d` ist der Wochentag
    `(wochentag d + n) % 7`; insbesondere ist sieben Tage später derselbe Wochentag (Rechnung über Tageszahlen,
    kalendarisch für Daten ab 2000, siehe `toTag_plusTage`). -/
theorem wochentag_plusTage (d : Datum) (n : Nat) :
    wochentag (plusTage d n) = (wochentag d + n) % 7 := by
  simp only [wochentag, toTag_plusTage]
  omega

/-! ## Länge von Monats- und Jahresfristen (für alle Daten ab 2000) -/

/-- Ein Monat hat 28 bis 31 Tage. -/
theorem tageImMonat_28_31 (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    28 ≤ tageImMonat j m ∧ tageImMonat j m ≤ 31 := by
  match m, h1, h2 with
  | 1, _, _ | 3, _, _ | 5, _, _ | 7, _, _ | 8, _, _ | 10, _, _ | 12, _, _ => simp [tageImMonat]
  | 4, _, _ | 6, _, _ | 9, _, _ | 11, _, _ => simp [tageImMonat]
  | 2, _, _ => simp only [tageImMonat]; split <;> omega

/-- **Eine Monatsfrist ist 28 bis 31 Tage lang.** Für jedes gültige Datum `d` ab 2000 liegt
    `plusMonate d 1` (der Tag gleicher Zahl im nächsten Monat, sonst dessen letzter Tag: § 902 Abs 2 ABGB,
    § 32 Abs 2 AVG, § 108 Abs 2 BAO, siehe dort) mindestens 28 und höchstens 31 Tage nach `d`. Gemeint ist das
    rechnerische Ende, vor der Verschiebung, wenn es auf einen Samstag, Sonntag, gesetzlichen Feiertag,
    Karfreitag oder 24. Dezember fällt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO); danach kann die Frist länger sein als
    31 Tage. Beide Grenzen werden erreicht (`monatsfrist_grenzen`). -/
theorem monatsfrist_laenge (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 28 ≤ toTag (plusMonate d 1) ∧ toTag (plusMonate d 1) ≤ toTag d + 31 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hl := tageImMonat_28_31 d.jahr d.monat h1 h2
  by_cases hm : d.monat ≤ 11
  · have hp : plusMonate d 1 = ⟨d.jahr, d.monat + 1, min d.tag (tageImMonat d.jahr (d.monat + 1))⟩ := by
      simp only [plusMonate, mk.injEq]
      refine ⟨by omega, by omega, ?_⟩
      rw [show d.jahr + (d.monat - 1 + 1) / 12 = d.jahr by omega,
        show (d.monat - 1 + 1) % 12 + 1 = d.monat + 1 by omega]
    rw [hp]
    have hs := tageVorMonat_succ d.jahr d.monat h1 hm
    have hl2 := tageImMonat_28_31 d.jahr (d.monat + 1) (by omega) (by omega)
    simp only [toTag]
    omega
  · have hm' : d.monat = 12 := by omega
    have hp : plusMonate d 1 = ⟨d.jahr + 1, 1, min d.tag 31⟩ := by
      simp [plusMonate, hm', tageImMonat]
    rw [hp]
    have hs := tageVorJahr_succ d.jahr h2000
    have hz := tageVorMonat_dezember d.jahr
    have h0 : tageVorMonat (d.jahr + 1) 1 = 0 := by simp [tageVorMonat]
    simp only [toTag, h0, hm']
    rw [hm'] at h4
    simp only [tageImMonat] at h4
    split at hs <;> split at hz <;> omega

/-- Beide Grenzen von `monatsfrist_laenge` werden erreicht: Vom 31. Jänner 2023 zum 28. Februar 2023 (einem
    Dienstag) sind es 28 Tage, vom 16. Jänner 2026 zum 16. Februar 2026 (einem Montag) sind es 31 Tage. -/
theorem monatsfrist_grenzen :
    toTag (plusMonate ⟨2023, 1, 31⟩ 1) = toTag ⟨2023, 1, 31⟩ + 28 ∧
    toTag (plusMonate ⟨2026, 1, 16⟩ 1) = toTag ⟨2026, 1, 16⟩ + 31 := by
  decide

/-- Hilfssatz: Liegt `a` in einem früheren Monat als `b` (gezählt als `12 * jahr + monat`), so liegt `a`
    vor `b`. -/
theorem lt_of_monatsindex (a b : Datum) (ha : a.monat ≤ 12) (hb1 : 1 ≤ b.monat) (hb2 : b.monat ≤ 12)
    (h : 12 * a.jahr + a.monat < 12 * b.jahr + b.monat) : lt a b = true := by
  unfold lt
  by_cases hj : a.jahr < b.jahr
  · simp [hj]
  · have h1 : a.jahr = b.jahr := by omega
    have h2 : a.monat < b.monat := by omega
    simp [h1, h2]

/-- **Monotonie der Monatsrechnung:** Liegt `a` nicht nach `b` (beide gültig, `a` ab 2000), so liegt
    `plusMonate a n` nicht nach `plusMonate b n`, für jede Zahl `n` von Monaten: Wer später beginnt, dessen
    Monatsfrist endet rechnerisch nicht früher. Wegen der Klemmregel kann sie gleich enden (31. und 30. Jänner
    plus ein Monat sind beide der 28. Februar 2023). -/
theorem plusMonate_mono (a b : Datum) (n : Nat) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h2000 : 2000 ≤ a.jahr) (hle : le a b = true) :
    toTag (plusMonate a n) ≤ toTag (plusMonate b n) := by
  have ha' := ha
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
  simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle
  by_cases hgleich : a.jahr = b.jahr ∧ a.monat = b.monat
  · have ht : a.tag ≤ b.tag := by omega
    obtain ⟨hj, hm⟩ := hgleich
    simp only [plusMonate, toTag, hj, hm]
    omega
  · have hlt : lt (plusMonate a n) (plusMonate b n) = true := by
      have h1 : 12 * a.jahr + a.monat < 12 * b.jahr + b.monat := by omega
      apply lt_of_monatsindex <;> simp only [plusMonate] <;> omega
    have hka := (plusMonate_klemmt a n ha).1
    have hkb := (plusMonate_klemmt b n hb).1
    have := toTag_lt _ _ hka hkb (by simp only [plusMonate]; omega) hlt
    omega

/-- **Monotonie in der Zahl der Monate:** Für ein gültiges Datum `d` ab 2000 endet eine Frist von mehr Monaten
    rechnerisch nicht früher: Aus `n ≤ n'` folgt `toTag (plusMonate d n) ≤ toTag (plusMonate d n')`. -/
theorem plusMonate_mono_monate (d : Datum) (n n' : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr)
    (h : n ≤ n') : toTag (plusMonate d n) ≤ toTag (plusMonate d n') := by
  rcases Nat.eq_or_lt_of_le h with heq | hlt
  · rw [heq]; exact Nat.le_refl _
  · have hd' := hd
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
    have hl : lt (plusMonate d n) (plusMonate d n') = true := by
      apply lt_of_monatsindex <;> simp only [plusMonate] <;> omega
    have := toTag_lt _ _ (plusMonate_klemmt d n hd).1 (plusMonate_klemmt d n' hd).1
      (by simp only [plusMonate]; omega) hl
    omega

/-- Die Klemmregel kann zwei verschiedene Anfangstage auf dasselbe Ende legen: 30. und 31. Jänner 2023 plus
    ein Monat sind beide der 28. Februar 2023 (die Monotonie in `plusMonate_mono` ist nicht streng). -/
theorem plusMonate_nicht_streng :
    plusMonate ⟨2023, 1, 30⟩ 1 = plusMonate ⟨2023, 1, 31⟩ 1 ∧ plusMonate ⟨2023, 1, 31⟩ 1 = ⟨2023, 2, 28⟩ := by
  decide

/-- Beispiel zu `plusMonate_mono`: Wer am 30. Jänner 2023 beginnt, dessen Monatsfrist endet rechnerisch nicht später als
    die eines Beginns am 31. Jänner 2023 (beide enden am 28. Februar 2023, `plusMonate_nicht_streng`). -/
example : toTag (plusMonate ⟨2023, 1, 30⟩ 1) ≤ toTag (plusMonate ⟨2023, 1, 31⟩ 1) :=
  plusMonate_mono _ _ 1 (by decide) (by decide) (by decide) (by decide)

/-- Beispiel zu `plusMonate_mono_monate`: Ab dem 31. Dezember 2026 enden 24 Monate (31. 12. 2028) rechnerisch nicht
    später als 30 Monate (30. 6. 2029). -/
example : toTag (plusMonate ⟨2026, 12, 31⟩ 24) ≤ toTag (plusMonate ⟨2026, 12, 31⟩ 30) :=
  plusMonate_mono_monate _ _ _ (by decide) (by decide) (by decide)

/-- Außer im Februar hängt die Länge eines Monats nicht vom Jahr ab. -/
theorem tageImMonat_nicht_februar (j j' m : Nat) (h : m ≠ 2) : tageImMonat j m = tageImMonat j' m := by
  match m, h with
  | 0, _ | 1, _ | 3, _ | 4, _ | 5, _ | 6, _ | 7, _ | 8, _ | 9, _ | 10, _ | 11, _ | 12, _ => rfl
  | n + 13, _ => rfl

/-- **Eine Jahresfrist ist 365 oder 366 Tage lang.** Für jedes gültige Datum `d` ab 2000 liegt
    `plusJahre d 1` (derselbe Tag im nächsten Jahr, der 29. Februar wird zum 28. Februar) 365 oder 366 Tage
    nach `d` (rechnerisches Ende). Beide Grenzen werden erreicht (`jahresfrist_grenzen`). -/
theorem jahresfrist_laenge (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 365 ≤ toTag (plusJahre d 1) ∧ toTag (plusJahre d 1) ≤ toTag d + 366 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hp : plusJahre d 1 = ⟨d.jahr + 1, d.monat, min d.tag (tageImMonat (d.jahr + 1) d.monat)⟩ := by
    simp only [plusJahre, plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show d.jahr + (d.monat - 1 + 12 * 1) / 12 = d.jahr + 1 by omega,
      show (d.monat - 1 + 12 * 1) % 12 + 1 = d.monat by omega]
  rw [hp]
  have hs := tageVorJahr_succ d.jahr h2000
  simp only [toTag]
  have hx : ∀ x : Nat, (if 3 ≤ d.monat && schaltjahr x then 1 else 0) ≤ 1 := by
    intro x; split <;> omega
  have hfeb : 28 ≤ tageImMonat (d.jahr + 1) 2 ∧ tageImMonat (d.jahr + 1) 2 ≤ 29 := by
    simp only [tageImMonat]; split <;> omega
  by_cases hm2 : d.monat = 2
  · rw [hm2] at h4 hx ⊢
    simp only [tageVorMonat] at hx ⊢
    simp only [tageImMonat] at h4
    cases hs1 : schaltjahr d.jahr <;> simp only [hs1] at hs h4 <;> simp at hs h4 ⊢ <;> omega
  · rw [← tageImMonat_nicht_februar d.jahr (d.jahr + 1) d.monat hm2]
    rw [Nat.min_eq_left h4]
    simp only [tageVorMonat]
    have hx1 := hx (d.jahr + 1)
    by_cases h3m : 3 ≤ d.monat
    · cases hs1 : schaltjahr d.jahr <;> simp [hs1, h3m] at hs hx1 ⊢ <;> omega
    · simp [h3m] at hs ⊢
      split at hs <;> omega

/-- Beide Grenzen von `jahresfrist_laenge` werden erreicht: Vom 29. Februar 2024 zum 28. Februar 2025 sind es
    365 Tage, vom 1. März 2023 zum 1. März 2024 sind es 366 Tage. -/
theorem jahresfrist_grenzen :
    toTag (plusJahre ⟨2024, 2, 29⟩ 1) = toTag ⟨2024, 2, 29⟩ + 365 ∧
    toTag (plusJahre ⟨2023, 3, 1⟩ 1) = toTag ⟨2023, 3, 1⟩ + 366 := by
  decide

/-! ## Länge einer Frist von `n` Monaten (scharfe Schranken bis 24 Monate)

`monatsfrist_laenge` und `jahresfrist_laenge` behandeln einen Monat und ein Jahr. Für `n` Monate ist die Schranke
`28 · n` bis `31 · n` zwar richtig, aber ab zwei Monaten nicht scharf (zwei Monate sind 59 bis 62 Tage, nicht 56 bis 62).
Die Schranken `monateUntergrenze` und `monateObergrenze` beweist `monate_laenge` für jedes gültige Datum ab 2000 und jedes `n`;
`monate_untergrenze_erreicht` und `monate_obergrenze_erreicht` zeigen, dass sie bis 24 bzw. 23 Monate erreicht werden. Für
längere Fristen sind sie nicht mehr scharf; die für jedes `n` scharfen Schranken stehen im Abschnitt „Länge einer Frist von
beliebig vielen Monaten“ (`monate_laenge_scharf`). -/

/-- Ein Jahr weiter im selben Monat (Jahr `j` ab 2000, Tag `t`, mit Klemmregel in beiden Jahren) sind es 365 oder 366 Tage, auch im Februar
    (29. Februar 2024 zum 28. Februar 2025: 365 Tage; 28. Februar 2023 mit `t = 29` zum 29. Februar 2024: 366 Tage). -/
theorem jahr_weiter (j m t : Nat) (hj : 2000 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) (ht : 1 ≤ t) :
    toTag ⟨j, m, min t (tageImMonat j m)⟩ + 365 ≤ toTag ⟨j + 1, m, min t (tageImMonat (j + 1) m)⟩ ∧
    toTag ⟨j + 1, m, min t (tageImMonat (j + 1) m)⟩ ≤ toTag ⟨j, m, min t (tageImMonat j m)⟩ + 366 := by
  have hs := tageVorJahr_succ j hj
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals
    simp only [toTag, tageVorMonat, tageImMonat]
    generalize schaltjahr j = s1 at *
    generalize schaltjahr (j + 1) = s2 at *
    cases s1 <;> cases s2 <;> simp at hs ⊢ <;> omega

/-- **Zwölf Monate mehr sind 365 oder 366 Tage mehr.** Für jedes gültige Datum `d` ab 2000 und jedes `n` endet
    `plusMonate d (n + 12)` rechnerisch 365 oder 366 Tage nach `plusMonate d n`. Das gilt auch, wenn die Klemmregel in den
    beiden Zielmonaten verschieden greift (Beginn 29. Jänner 2023: plus ein Monat 28. Februar 2023, plus 13 Monate
    29. Februar 2024, 366 Tage später). -/
theorem plusMonate_zwoelf_mehr (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusMonate d n) + 365 ≤ toTag (plusMonate d (n + 12)) ∧
    toTag (plusMonate d (n + 12)) ≤ toTag (plusMonate d n) + 366 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hp : plusMonate d (n + 12) =
      ⟨d.jahr + (d.monat - 1 + n) / 12 + 1, (d.monat - 1 + n) % 12 + 1,
        min d.tag (tageImMonat (d.jahr + (d.monat - 1 + n) / 12 + 1) ((d.monat - 1 + n) % 12 + 1))⟩ := by
    simp only [plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show d.jahr + (d.monat - 1 + (n + 12)) / 12 = d.jahr + (d.monat - 1 + n) / 12 + 1 by omega,
      show (d.monat - 1 + (n + 12)) % 12 + 1 = (d.monat - 1 + n) % 12 + 1 by omega]
  rw [hp]
  exact jahr_weiter _ _ _ (by omega) (by omega) (by omega) h3

/-- Beispiel zu `plusMonate_zwoelf_mehr` (Klemmregel verschieden): Beginn 29. Jänner 2023, plus ein Monat ist der
    28. Februar 2023, plus 13 Monate der 29. Februar 2024, 366 Tage später. -/
example : plusMonate ⟨2023, 1, 29⟩ 1 = ⟨2023, 2, 28⟩ ∧ plusMonate ⟨2023, 1, 29⟩ 13 = ⟨2024, 2, 29⟩ ∧
    toTag (plusMonate ⟨2023, 1, 29⟩ 13) = toTag (plusMonate ⟨2023, 1, 29⟩ 1) + 366 := by
  decide

/-- Kürzeste Länge in Tagen einer Frist von `r` Monaten, `r` von 0 bis 11 (für größere `r` der Wert von 11). -/
def monateUntergrenzeRest (r : Nat) : Nat :=
  match r with
  | 0 => 0 | 1 => 28 | 2 => 59 | 3 => 89 | 4 => 120 | 5 => 150 | 6 => 181 | 7 => 212 | 8 => 242
  | 9 => 273 | 10 => 303 | _ => 334

/-- Längste Länge in Tagen einer Frist von `r` Monaten, `r` von 0 bis 11 (für größere `r` der Wert von 11). -/
def monateObergrenzeRest (r : Nat) : Nat :=
  match r with
  | 0 => 0 | 1 => 31 | 2 => 62 | 3 => 92 | 4 => 123 | 5 => 153 | 6 => 184 | 7 => 215 | 8 => 245
  | 9 => 276 | 10 => 306 | _ => 337

/-- Untere Schranke in Tagen für eine Frist von `n` Monaten: 365 Tage je volle zwölf Monate und für den Rest
    `monateUntergrenzeRest` (zwei Monate 59, drei Monate 89, sechs Monate 181, zwölf Monate 365). Erreicht für `n` bis 24 an
    einem Datum (`monate_untergrenze_erreicht`) und überhaupt genau für `n` bis 84 (`scharf_gegen_einfach`); die für jedes `n`
    scharfe untere Schranke ist `monateKuerzeste`. -/
def monateUntergrenze (n : Nat) : Nat := 365 * (n / 12) + monateUntergrenzeRest (n % 12)

/-- Obere Schranke in Tagen für eine Frist von `n` Monaten: 366 Tage je volle zwölf Monate und für den Rest
    `monateObergrenzeRest` (zwei Monate 62, drei Monate 92, sechs Monate 184, zwölf Monate 366). Scharf für `n` bis 23
    (`monate_obergrenze_erreicht`); bei 24 Monaten nicht mehr, weil Schaltjahre mindestens vier Jahre auseinander liegen
    und 24 Monate daher höchstens einen 29. Februar umfassen (24 Monate sind höchstens 731 Tage, `zwei_jahre_laenge`, die Schranke sagt 732). Für mehr als 24 Monate ist
    die Schranke richtig (`monate_laenge`), wird aber ab 24 Monaten nie erreicht (`scharf_gegen_einfach`); die für jedes `n`
    scharfe obere Schranke ist `monateLaengste`. -/
def monateObergrenze (n : Nat) : Nat := 366 * (n / 12) + monateObergrenzeRest (n % 12)

/-- Die Schranken für weniger als zwölf Monate (Hilfssatz zu `monate_laenge`). Der Beweis geht alle Paare aus Monat des
    Beginns und Zahl der Monate durch, jeweils mit und ohne Schaltjahr im Beginn- und im Folgejahr. -/
theorem monate_laenge_unter_zwoelf (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr)
    (hn : n < 12) :
    toTag d + monateUntergrenzeRest n ≤ toTag (plusMonate d n) ∧
    toTag (plusMonate d n) ≤ toTag d + monateObergrenzeRest n := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have hs := tageVorJahr_succ j h2000
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals
    obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 := by
      omega
  all_goals
    simp only [plusMonate, Nat.reduceAdd, Nat.reduceSub, Nat.reduceDiv, Nat.reduceMod, Nat.add_zero] at h4 ⊢
    simp only [toTag, tageVorMonat, tageImMonat, monateUntergrenzeRest, monateObergrenzeRest] at h4 ⊢
    generalize schaltjahr j = s1 at *
    generalize schaltjahr (j + 1) = s2 at *
    cases s1 <;> cases s2 <;> simp at hs h4 ⊢ <;> omega

/-- **Eine Frist von `n` Monaten ist `monateUntergrenze n` bis `monateObergrenze n` Tage lang.** Für jedes gültige
    Datum `d` ab 2000 und jede Zahl `n` von Monaten liegt das rechnerische Ende `plusMonate d n` (Klemmregel, siehe
    `monatsfrist_laenge`; vor der Verschiebung über freie Tage) mindestens `monateUntergrenze n` und höchstens
    `monateObergrenze n` Tage nach `d`: zwei Monate 59 bis 62 Tage, drei Monate 89 bis 92, sechs Monate 181 bis 184,
    18 Monate 546 bis 550. Für `n = 1` und `n = 12` sind das die Schranken von `monatsfrist_laenge` und
    `jahresfrist_laenge`. Erreicht werden die Schranken für `n` bis 24 (untere) bzw. bis 23 (obere), siehe
    `monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`; für 24 Monate scharf: `zwei_jahre_laenge`; für jedes `n`
    scharf: `monate_laenge_scharf`. -/
theorem monate_laenge (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + monateUntergrenze n ≤ toTag (plusMonate d n) ∧
    toTag (plusMonate d n) ≤ toTag d + monateObergrenze n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 12
    · have h := monate_laenge_unter_zwoelf d n hd h2000 hn
      simp only [monateUntergrenze, monateObergrenze, Nat.div_eq_of_lt hn, Nat.mod_eq_of_lt hn]
      omega
    · have h := ih (n - 12) (by omega)
      have hz := plusMonate_zwoelf_mehr d (n - 12) hd h2000
      rw [show n - 12 + 12 = n by omega] at hz
      have hu : monateUntergrenze n = monateUntergrenze (n - 12) + 365 := by
        simp only [monateUntergrenze]
        rw [show n / 12 = (n - 12) / 12 + 1 by omega, show n % 12 = (n - 12) % 12 by omega]
        omega
      have ho : monateObergrenze n = monateObergrenze (n - 12) + 366 := by
        simp only [monateObergrenze]
        rw [show n / 12 = (n - 12) / 12 + 1 by omega, show n % 12 = (n - 12) % 12 by omega]
        omega
      omega

/-- Beispiel zu `monate_laenge`: Eine Frist von zwei Monaten ab dem 31. Jänner 2026 endet rechnerisch 59 bis 62 Tage
    später (tatsächlich am 31. März 2026, nach 59 Tagen). -/
example : toTag ⟨2026, 1, 31⟩ + 59 ≤ toTag (plusMonate ⟨2026, 1, 31⟩ 2) ∧
    toTag (plusMonate ⟨2026, 1, 31⟩ 2) ≤ toTag ⟨2026, 1, 31⟩ + 62 :=
  monate_laenge _ 2 (by decide) (by decide)

/-- **Die untere Schranke wird für jedes `n` von 0 bis 24 erreicht**, und zwar immer beim Beginn am 31. Jänner 2026
    (der Tag 31 wird in jedem kürzeren Zielmonat geklemmt): etwa zwei Monate bis 31. März 2026 (59 Tage), sechs Monate bis
    31. Juli 2026 (181 Tage). Geprüft an diesem Datum für jedes `n` (Kernel-`decide`, 25 Fälle). -/
theorem monate_untergrenze_erreicht :
    ∀ n, n < 25 → toTag (plusMonate ⟨2026, 1, 31⟩ n) = toTag ⟨2026, 1, 31⟩ + monateUntergrenze n := by
  decide

/-- **Die obere Schranke wird für jedes `n` von 1 bis 23 erreicht**, je nach `n` beim Beginn am 1. März, 1. Juli oder
    1. Mai 2027 (ohne Klemmung, mit dem Schalttag 29. Februar 2028 in der Frist, sobald sie über ihn reicht): etwa zwei
    Monate ab 1. Juli 2027 (Juli und August, 62 Tage), sechs Monate ab 1. März 2027 (184 Tage). Für `n = 0` sind beide
    Schranken 0 (`monate_laenge` mit `n = 0`: Länge 0). Geprüft an diesen Daten (Kernel-`decide`). -/
theorem monate_obergrenze_erreicht :
    (∀ n ∈ [1, 3, 5, 6, 8, 10, 11, 12, 13, 15, 17, 18, 20, 22, 23],
      toTag (plusMonate ⟨2027, 3, 1⟩ n) = toTag ⟨2027, 3, 1⟩ + monateObergrenze n) ∧
    (∀ n ∈ [2, 4, 7, 14, 16, 19], toTag (plusMonate ⟨2027, 7, 1⟩ n) = toTag ⟨2027, 7, 1⟩ + monateObergrenze n) ∧
    (∀ n ∈ [9, 21], toTag (plusMonate ⟨2027, 5, 1⟩ n) = toTag ⟨2027, 5, 1⟩ + monateObergrenze n) := by
  decide

/-- Auf ein Schaltjahr folgen drei Jahre, die keine Schaltjahre sind (die Schaltjahre liegen mindestens vier Jahre
    auseinander). -/
theorem schaltjahre_abstand (j : Nat) (h : schaltjahr j = true) :
    schaltjahr (j + 1) = false ∧ schaltjahr (j + 2) = false ∧ schaltjahr (j + 3) = false := by
  simp only [schaltjahr, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  simp only [schaltjahr, Bool.or_eq_false_iff, Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq,
    bne_eq_false_iff_eq]
  omega

/-- **Eine Frist von zwei Jahren (24 Monaten) ist 730 oder 731 Tage lang**, scharf (die allgemeine Schranke
    `monateObergrenze 24` sagt 732): Für jedes gültige Datum `d` ab 2000 liegt `plusMonate d 24` (rechnerisches Ende,
    Klemmregel) mindestens 730 und höchstens 731 Tage nach `d`, weil Schaltjahre mindestens vier Jahre auseinander
    liegen (`schaltjahre_abstand`) und die Frist daher höchstens einen 29. Februar umfasst. Beide Grenzen werden
    erreicht (`zwei_jahre_grenzen`). -/
theorem zwei_jahre_laenge (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 730 ≤ toTag (plusMonate d 24) ∧ toTag (plusMonate d 24) ≤ toTag d + 731 := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have hs1 := tageVorJahr_succ j h2000
  have hs2 := tageVorJahr_succ (j + 1) (by omega)
  have hp : plusMonate ⟨j, m, t⟩ 24 = ⟨j + 1 + 1, m, min t (tageImMonat (j + 1 + 1) m)⟩ := by
    simp only [plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show j + (m - 1 + 24) / 12 = j + 1 + 1 by omega, show (m - 1 + 24) % 12 + 1 = m by omega]
  rw [hp]
  have a0 := schaltjahre_abstand j
  have a1 := schaltjahre_abstand (j + 1)
  rw [show j + 1 + 2 = j + 3 by omega, show j + 1 + 1 = j + 2 by omega] at a1
  rw [show j + 1 + 1 = j + 2 by omega] at hs2 ⊢
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals
    simp only [toTag, tageVorMonat, tageImMonat] at h4 ⊢
    generalize schaltjahr j = s0 at *
    generalize schaltjahr (j + 1) = s1 at *
    generalize schaltjahr (j + 2) = s2 at *
    cases s0 <;> cases s1 <;> cases s2 <;> simp at hs1 hs2 h4 a0 a1 ⊢ <;> omega

/-- Beide Grenzen von `zwei_jahre_laenge` werden erreicht: Vom 31. Jänner 2026 zum 31. Jänner 2028 sind es 730 Tage,
    vom 1. März 2027 zum 1. März 2029 sind es 731 (mit dem 29. Februar 2028); die allgemeine Schranke
    `monateObergrenze 24` ist 732 und wird nie erreicht. -/
theorem zwei_jahre_grenzen :
    toTag (plusMonate ⟨2026, 1, 31⟩ 24) = toTag ⟨2026, 1, 31⟩ + 730 ∧
    toTag (plusMonate ⟨2027, 3, 1⟩ 24) = toTag ⟨2027, 3, 1⟩ + 731 ∧ monateObergrenze 24 = 732 := by
  decide

/-! ## Länge einer Frist von beliebig vielen Monaten (scharf für jedes `n`)

`monateUntergrenze` und `monateObergrenze` rechnen für je zwölf Monate 365 bzw. 366 Tage. Über mehrere Jahre ist das nicht
mehr scharf: Schaltjahre liegen mindestens vier Jahre auseinander, und weil 2100, 2200 und 2300 keine Schaltjahre sind, gibt es
sieben Jahre hintereinander ohne Schaltjahr (2097 bis 2103). Die scharfen Schranken zählen darum die Schaltjahre im Fenster der
Frist: unter `q` aufeinanderfolgenden Jahren ab 2000 liegen mindestens `schaltjahreMindestens q` und höchstens
`schaltjahreHoechstens q` Schaltjahre (`schaltjahre_fenster`). `monate_laenge_scharf` beweist die Schranken `monateKuerzeste n`
und `monateLaengste n` für jedes gültige Datum ab 2000 und jedes `n`; `monate_kuerzeste_erreicht` und
`monate_laengste_erreicht` zeigen, dass beide für jedes `n` erreicht werden. -/

/-- Zahl der Schaltjahre unter den Jahren 2000 bis `2000 + y - 1` (gregorianische Regel; der Anteil der Schalttage in
    `tageVorJahr`, siehe `tageVorJahr_schaltjahre`). -/
def schaltjahreAb2000 (y : Nat) : Nat := (y + 3) / 4 - (y + 99) / 100 + (y + 399) / 400

/-- Höchstzahl der Schaltjahre unter `q` aufeinanderfolgenden Jahren ab 2000 (`schaltjahre_fenster`): `q / 4` aufgerundet,
    weniger die Jahrhundertjahre ohne Schalttag, die das günstigste Fenster nicht vermeiden kann (erstmals ab 197 Jahren: das
    Fenster ab 2304 erreicht 2500). Erreicht im Fenster ab 2304 (`tageVorJahr_ab_2304`). -/
def schaltjahreHoechstens (q : Nat) : Nat := (q + 3) / 4 - (q + 3) / 100 + (q + 303) / 400

/-- Mindestzahl der Schaltjahre unter `q` aufeinanderfolgenden Jahren ab 2000 (`schaltjahre_fenster`): `q / 4` abgerundet,
    weniger die Jahrhundertjahre ohne Schalttag, die das ungünstigste Fenster enthält (erstmals ab vier Jahren: 2097 bis 2100).
    Erreicht im Fenster ab 2097 (`tageVorJahr_ab_2097`): Sieben Jahre können ohne Schaltjahr sein (2097 bis 2103). -/
def schaltjahreMindestens (q : Nat) : Nat := q / 4 - (q + 96) / 100 + (q + 96) / 400

/-- Hilfsfunktion: Zahl der nicht durch vier teilbaren Zahlen von 0 bis `k - 1`; zugleich die Mindestzahl solcher Zahlen unter
    `k` aufeinanderfolgenden (`nichtVier_fenster`). -/
def nichtVier (k : Nat) : Nat := k - (k + 3) / 4

/-- Hilfsfunktion: Höchstzahl der nicht durch vier teilbaren Zahlen unter `k` aufeinanderfolgenden (`nichtVier_fenster_oben`). -/
def nichtVierHoechstens (k : Nat) : Nat := k - k / 4

/-- Hilfsfunktion: Zahl der Schaltjahre unter den ersten `u` durch vier teilbaren Jahren ab 2000 (2000, 2004, …): ohne die
    Jahrhundertjahre, die nicht durch 400 teilbar sind (das 25., 50. und 75. Vielfache von vier, dann ebenso in jedem Block von
    100 Vielfachen). -/
def schaltIndex (u : Nat) : Nat := u - nichtVier ((u + 24) / 25)

/-- Ausgewiesen (Umformung): Die Tage vor dem 1. 1. des Jahres `j` sind 365 je Jahr ab 2000 und ein Tag je Schaltjahr. -/
theorem tageVorJahr_schaltjahre (j : Nat) : tageVorJahr j = 365 * (j - 2000) + schaltjahreAb2000 (j - 2000) := by
  simp only [tageVorJahr, schaltjahreAb2000]
  generalize j - 2000 = y
  have : (y + 99) / 100 ≤ (y + 3) / 4 := by omega
  omega

/-- Hilfssatz: `nichtVier k` ist höchstens `k`. -/
theorem nichtVier_le (k : Nat) : nichtVier k ≤ k := by simp only [nichtVier]; omega

/-- Hilfssatz: `nichtVier` ist monoton. -/
theorem nichtVier_mono (a b : Nat) (h : a ≤ b) : nichtVier a ≤ nichtVier b := by simp only [nichtVier]; omega

/-- Unter `k` aufeinanderfolgenden Zahlen ab `v` sind mindestens `nichtVier k` nicht durch vier teilbar. -/
theorem nichtVier_fenster (v k : Nat) : nichtVier k ≤ nichtVier (v + k) - nichtVier v ∧ nichtVier v ≤ nichtVier (v + k) := by
  simp only [nichtVier]; omega

/-- Unter `k` aufeinanderfolgenden Zahlen ab `v` sind höchstens `nichtVierHoechstens k` nicht durch vier teilbar. -/
theorem nichtVier_fenster_oben (v k : Nat) : nichtVier (v + k) - nichtVier v ≤ nichtVierHoechstens k := by
  simp only [nichtVier, nichtVierHoechstens]; omega

/-- Hilfssatz: `nichtVierHoechstens` ist monoton. -/
theorem nichtVierHoechstens_mono (a b : Nat) (h : a ≤ b) : nichtVierHoechstens a ≤ nichtVierHoechstens b := by
  simp only [nichtVierHoechstens]; omega

/-- Ausgewiesen (Umformung): Die Schaltjahre vor `2000 + y` gezählt über die durch vier teilbaren Jahre. -/
theorem schaltjahreAb2000_index (y : Nat) : schaltjahreAb2000 y = schaltIndex ((y + 3) / 4) := by
  have h1 : (y + 99) / 100 = ((y + 3) / 4 + 24) / 25 := by omega
  have h2 : (y + 399) / 400 = ((y + 3) / 4 + 99) / 100 := by omega
  have h3 : ((y + 3) / 4 + 99) / 100 = (((y + 3) / 4 + 24) / 25 + 3) / 4 := by omega
  simp only [schaltjahreAb2000, schaltIndex, nichtVier]
  rw [h1, h2, h3]
  generalize (y + 3) / 4 = u
  have : (u + 24) / 25 ≤ u + 1 := by omega
  generalize hv : (u + 24) / 25 = v at *
  have hv2 : v ≤ u ∨ u = 0 := by omega
  omega

/-- Obere Schranke für den Zuwachs von `schaltIndex` über `N` aufeinanderfolgende Vielfache von vier. -/
theorem schaltIndex_oben (u N : Nat) : schaltIndex (u + N) ≤ schaltIndex u + (N - nichtVier (N / 25)) := by
  simp only [schaltIndex]
  have hk : (u + 24) / 25 + N / 25 ≤ (u + N + 24) / 25 := by omega
  have hu : nichtVier ((u + 24) / 25) ≤ u := by
    have := nichtVier_le ((u + 24) / 25); simp only [nichtVier] at this ⊢; omega
  generalize hv : (u + 24) / 25 = v at *
  generalize hv' : (u + N + 24) / 25 = v' at *
  generalize hk0 : N / 25 = k0 at *
  obtain ⟨d, rfl⟩ : ∃ d, v' = v + k0 + d := ⟨v' - v - k0, by omega⟩
  have f1 := nichtVier_fenster v (k0 + d)
  have f2 := nichtVier_mono k0 (k0 + d) (by omega)
  rw [← Nat.add_assoc] at f1
  have f3 := nichtVier_le k0
  omega

/-- Untere Schranke für den Zuwachs von `schaltIndex` über `N` aufeinanderfolgende Vielfache von vier. -/
theorem schaltIndex_unten (u N : Nat) :
    schaltIndex u + (N - nichtVierHoechstens ((N + 24) / 25)) ≤ schaltIndex (u + N) := by
  simp only [schaltIndex]
  have hk : (u + N + 24) / 25 ≤ (u + 24) / 25 + (N + 24) / 25 := by omega
  have hk' : (u + 24) / 25 ≤ (u + N + 24) / 25 := by omega
  have hu : nichtVier ((u + N + 24) / 25) ≤ u + N := by
    have := nichtVier_le ((u + N + 24) / 25); simp only [nichtVier] at this ⊢; omega
  have hpsi : nichtVierHoechstens ((N + 24) / 25) ≤ N := by simp only [nichtVierHoechstens]; omega
  have hu0 : nichtVier ((u + 24) / 25) ≤ u := by
    have := nichtVier_le ((u + 24) / 25); simp only [nichtVier] at this ⊢; omega
  generalize hv : (u + 24) / 25 = v at *
  generalize hv' : (u + N + 24) / 25 = v' at *
  generalize hk0 : (N + 24) / 25 = k0 at *
  obtain ⟨d, rfl⟩ : ∃ d, v' = v + d := ⟨v' - v, by omega⟩
  have f1 := nichtVier_fenster_oben v d
  have f2 := nichtVierHoechstens_mono d k0 (by omega)
  have f3 := (nichtVier_fenster v d).2
  omega

/-- **Schaltjahre in einem Fenster von `q` Jahren.** Für jedes `y` und jedes `q` liegen unter den Jahren `2000 + y` bis
    `2000 + y + q - 1` mindestens `schaltjahreMindestens q` und höchstens `schaltjahreHoechstens q` Schaltjahre. Beweis über die
    durch vier teilbaren Jahre im Fenster (mindestens `q / 4`, höchstens `q / 4` aufgerundet) und die Jahrhundertjahre unter ihnen.
    Beide Schranken werden erreicht (`tageVorJahr_ab_2097`, `tageVorJahr_ab_2304`). -/
theorem schaltjahre_fenster (y q : Nat) :
    schaltjahreAb2000 y + schaltjahreMindestens q ≤ schaltjahreAb2000 (y + q) ∧
    schaltjahreAb2000 (y + q) ≤ schaltjahreAb2000 y + schaltjahreHoechstens q := by
  rw [schaltjahreAb2000_index, schaltjahreAb2000_index]
  have hN1 : q / 4 ≤ (y + q + 3) / 4 - (y + 3) / 4 := by omega
  have hN2 : (y + q + 3) / 4 - (y + 3) / 4 ≤ (q + 3) / 4 := by omega
  have hle : (y + 3) / 4 ≤ (y + q + 3) / 4 := by omega
  have hmin : schaltjahreMindestens q = q / 4 - nichtVierHoechstens ((q / 4 + 24) / 25) := by
    simp only [schaltjahreMindestens, nichtVierHoechstens]
    have : (q / 4 + 24) / 25 = (q + 96) / 100 := by omega
    rw [this]
    have : (q + 96) / 100 / 4 = (q + 96) / 400 := by omega
    rw [this]; omega
  have hmax : schaltjahreHoechstens q = (q + 3) / 4 - nichtVier ((q + 3) / 4 / 25) := by
    simp only [schaltjahreHoechstens, nichtVier]
    have : (q + 3) / 4 / 25 = (q + 3) / 100 := by omega
    rw [this]
    have : ((q + 3) / 100 + 3) / 4 = (q + 303) / 400 := by omega
    rw [this]; omega
  rw [hmin, hmax]
  generalize hu : (y + 3) / 4 = u at *
  obtain ⟨N, hN⟩ : ∃ N, (y + q + 3) / 4 = u + N := ⟨(y + q + 3) / 4 - u, by omega⟩
  rw [hN] at hN1 hN2 ⊢
  constructor
  · have h := schaltIndex_unten u N
    have hm : q / 4 - nichtVierHoechstens ((q / 4 + 24) / 25) ≤ N - nichtVierHoechstens ((N + 24) / 25) := by
      obtain ⟨e, he⟩ : ∃ e, N = q / 4 + e := ⟨N - q / 4, by omega⟩
      rw [he]
      generalize q / 4 = a
      simp only [nichtVierHoechstens]; omega
    omega
  · have h := schaltIndex_oben u N
    have hm : N - nichtVier (N / 25) ≤ (q + 3) / 4 - nichtVier ((q + 3) / 4 / 25) := by
      obtain ⟨e, he⟩ : ∃ e, (q + 3) / 4 = N + e := ⟨(q + 3) / 4 - N, by omega⟩
      rw [he]
      simp only [nichtVier]; omega
    omega

/-- **Tage in `q` aufeinanderfolgenden Jahren.** Für jedes Jahr `a` ab 2000 liegen zwischen dem 1. 1. `a` und dem 1. 1. `a + q`
    mindestens `365 · q + schaltjahreMindestens q` und höchstens `365 · q + schaltjahreHoechstens q` Tage. -/
theorem tageVorJahr_fenster (a q : Nat) (ha : 2000 ≤ a) :
    tageVorJahr a + 365 * q + schaltjahreMindestens q ≤ tageVorJahr (a + q) ∧
    tageVorJahr (a + q) ≤ tageVorJahr a + 365 * q + schaltjahreHoechstens q := by
  rw [tageVorJahr_schaltjahre, tageVorJahr_schaltjahre, show a + q - 2000 = (a - 2000) + q by omega]
  have := schaltjahre_fenster (a - 2000) q
  omega

/-- Das Fenster ab 2097 hat die wenigsten Schaltjahre: Vom 1. 1. 2097 bis zum 1. 1. `2097 + q` sind es genau
    `365 · q + schaltjahreMindestens q` Tage (2100, 2200 und 2300 sind keine Schaltjahre). -/
theorem tageVorJahr_ab_2097 (q : Nat) :
    tageVorJahr (2097 + q) = tageVorJahr 2097 + 365 * q + schaltjahreMindestens q := by
  rw [tageVorJahr_schaltjahre, tageVorJahr_schaltjahre, show 2097 + q - 2000 = q + 97 by omega]
  simp only [schaltjahreAb2000, schaltjahreMindestens, Nat.reduceSub, Nat.reduceAdd, Nat.reduceDiv]
  have e1 : (q + 97 + 3) / 4 = q / 4 + 25 := by omega
  have e2 : (q + 97 + 99) / 100 = (q + 96) / 100 + 1 := by omega
  have e3 : (q + 97 + 399) / 400 = (q + 96) / 400 + 1 := by omega
  have e4 : (q + 96) / 100 ≤ q / 4 := by omega
  rw [e1, e2, e3]
  omega

/-- Das Fenster ab 2304 hat die meisten Schaltjahre: Vom 1. 1. 2304 bis zum 1. 1. `2304 + q` sind es genau
    `365 · q + schaltjahreHoechstens q` Tage (2400 ist ein Schaltjahr, 2500 als erstes Jahrhundertjahr nicht). -/
theorem tageVorJahr_ab_2304 (q : Nat) :
    tageVorJahr (2304 + q) = tageVorJahr 2304 + 365 * q + schaltjahreHoechstens q := by
  rw [tageVorJahr_schaltjahre, tageVorJahr_schaltjahre, show 2304 + q - 2000 = q + 304 by omega]
  simp only [schaltjahreAb2000, schaltjahreHoechstens, Nat.reduceSub, Nat.reduceAdd, Nat.reduceDiv]
  have e1 : (q + 304 + 3) / 4 = (q + 3) / 4 + 76 := by omega
  have e2 : (q + 304 + 99) / 100 = (q + 3) / 100 + 4 := by omega
  have e3 : (q + 304 + 399) / 400 = (q + 303) / 400 + 1 := by omega
  have e4 : (q + 3) / 100 ≤ (q + 3) / 4 := by omega
  rw [e1, e2, e3]
  omega

/-- Das erste Jahr, dessen 29. Februar zwischen dem Ende von `n` Monaten und dem Ende von `n + 12 · q` Monaten ab `d` zählt: das
    Jahr des Endes `plusMonate d n`, wenn dieses im Jänner liegt oder im Februar mit einem Tag des Beginns bis 28 (dann liegt
    der 29. Februar desselben Jahres noch vor dem nächsten Ende), sonst das Folgejahr (`plusMonate_jahre`). -/
def fensterJahr (d : Datum) (n : Nat) : Nat :=
  if (plusMonate d n).monat = 1 ∨ ((plusMonate d n).monat = 2 ∧ d.tag ≤ 28) then (plusMonate d n).jahr
  else (plusMonate d n).jahr + 1

/-- Hilfssatz: Für einen Beginn ab 2000 liegt auch `fensterJahr d n` ab 2000. -/
theorem fensterJahr_ab_2000 (d : Datum) (n : Nat) (h2000 : 2000 ≤ d.jahr) : 2000 ≤ fensterJahr d n := by
  have hj : 2000 ≤ (plusMonate d n).jahr := by simp only [plusMonate]; omega
  unfold fensterJahr
  by_cases hc : (plusMonate d n).monat = 1 ∨ ((plusMonate d n).monat = 2 ∧ d.tag ≤ 28)
  · simp only [hc, ↓reduceIte]; exact hj
  · simp only [hc, ↓reduceIte]; omega

/-- Hilfssatz zu `plusMonate_jahre`: `q` Jahre weiter im selben Monat (Tag `t`, mit Klemmregel in beiden Jahren). -/
theorem jahre_weiter (J M t q : Nat) (hJ : 2000 ≤ J) (h1 : 1 ≤ M) (h2 : M ≤ 12) (ht : 1 ≤ t) :
    toTag ⟨J + q, M, min t (tageImMonat (J + q) M)⟩ +
        tageVorJahr (if M = 1 ∨ (M = 2 ∧ t ≤ 28) then J else J + 1) =
      toTag ⟨J, M, min t (tageImMonat J M)⟩ +
        tageVorJahr ((if M = 1 ∨ (M = 2 ∧ t ≤ 28) then J else J + 1) + q) := by
  have hs1 := tageVorJahr_succ J hJ
  have hs2 := tageVorJahr_succ (J + q) (by omega)
  rw [show J + q + 1 = J + 1 + q by omega] at hs2
  by_cases ht28 : t ≤ 28
  · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        M = 1 ∨ M = 2 ∨ M = 3 ∨ M = 4 ∨ M = 5 ∨ M = 6 ∨ M = 7 ∨ M = 8 ∨ M = 9 ∨ M = 10 ∨ M = 11 ∨ M = 12 := by
      omega
    all_goals
      simp only [toTag, tageVorMonat, tageImMonat, ht28]
      generalize schaltjahr J = s1 at *
      generalize schaltjahr (J + q) = s2 at *
      cases s1 <;> cases s2 <;> simp at hs1 hs2 ⊢ <;> omega
  · obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        M = 1 ∨ M = 2 ∨ M = 3 ∨ M = 4 ∨ M = 5 ∨ M = 6 ∨ M = 7 ∨ M = 8 ∨ M = 9 ∨ M = 10 ∨ M = 11 ∨ M = 12 := by
      omega
    all_goals
      simp only [toTag, tageVorMonat, tageImMonat, ht28]
      generalize schaltjahr J = s1 at *
      generalize schaltjahr (J + q) = s2 at *
      cases s1 <;> cases s2 <;> simp at hs1 hs2 ⊢ <;> omega

/-- **Zwölf mal `q` Monate mehr, genau.** Für jedes gültige Datum `d` ab 2000 und alle `n`, `q` endet `plusMonate d (n + 12 · q)`
    genau so viele Tage nach `plusMonate d n`, wie vom 1. 1. `fensterJahr d n` bis zum 1. 1. `fensterJahr d n + q` vergehen:
    365 je Jahr und ein Tag je Schaltjahr im Fenster. Die Gleichung ist ohne Subtraktion geschrieben. -/
theorem plusMonate_jahre (d : Datum) (n q : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusMonate d (n + 12 * q)) + tageVorJahr (fensterJahr d n) =
      toTag (plusMonate d n) + tageVorJahr (fensterJahr d n + q) := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hp : plusMonate d (n + 12 * q) =
      ⟨d.jahr + (d.monat - 1 + n) / 12 + q, (d.monat - 1 + n) % 12 + 1,
        min d.tag (tageImMonat (d.jahr + (d.monat - 1 + n) / 12 + q) ((d.monat - 1 + n) % 12 + 1))⟩ := by
    simp only [plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show d.jahr + (d.monat - 1 + (n + 12 * q)) / 12 = d.jahr + (d.monat - 1 + n) / 12 + q by omega,
      show (d.monat - 1 + (n + 12 * q)) % 12 + 1 = (d.monat - 1 + n) % 12 + 1 by omega]
  rw [hp]
  simp only [fensterJahr, plusMonate]
  exact jahre_weiter _ _ _ _ (by omega) (by omega) (by omega) h3

/-- Hilfssatz: Von einem Ende `plusMonate d n` aus sind weitere `k` Monate (`k` unter zwölf) höchstens
    `monateObergrenzeRest k` Tage, auch wenn das erste Ende geklemmt ist (31. Jänner plus ein Monat ist der 28. Februar,
    plus zwei Monate der 31. März: 31 Tage, nicht mehr als `monateObergrenzeRest 1`). Der Beweis geht alle Paare aus Monat und
    `k` durch, jeweils mit und ohne Schaltjahr. -/
theorem plusMonate_rest_oben (d : Datum) (n k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (hk : k < 12) :
    toTag (plusMonate d (n + k)) ≤ toTag (plusMonate d n) + monateObergrenzeRest k := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hp : plusMonate d (n + k) =
      ⟨d.jahr + (d.monat - 1 + n) / 12 + ((d.monat - 1 + n) % 12 + k) / 12, ((d.monat - 1 + n) % 12 + k) % 12 + 1,
        min d.tag (tageImMonat (d.jahr + (d.monat - 1 + n) / 12 + ((d.monat - 1 + n) % 12 + k) / 12)
          (((d.monat - 1 + n) % 12 + k) % 12 + 1))⟩ := by
    simp only [plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show d.jahr + (d.monat - 1 + (n + k)) / 12 =
        d.jahr + (d.monat - 1 + n) / 12 + ((d.monat - 1 + n) % 12 + k) / 12 by omega,
      show (d.monat - 1 + (n + k)) % 12 + 1 = ((d.monat - 1 + n) % 12 + k) % 12 + 1 by omega]
  rw [hp]
  simp only [plusMonate]
  have hJ : 2000 ≤ d.jahr + (d.monat - 1 + n) / 12 := by omega
  have hr : (d.monat - 1 + n) % 12 < 12 := Nat.mod_lt _ (by omega)
  generalize d.jahr + (d.monat - 1 + n) / 12 = J at *
  generalize (d.monat - 1 + n) % 12 = m at *
  generalize d.tag = t at *
  have hs := tageVorJahr_succ J hJ
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 := by
    omega
  all_goals
    obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 := by
      omega
  all_goals
    simp only [Nat.reduceAdd, Nat.reduceDiv, Nat.reduceMod, Nat.add_zero]
    simp only [toTag, tageVorMonat, tageImMonat, monateObergrenzeRest]
    generalize schaltjahr J = s1 at *
    generalize schaltjahr (J + 1) = s2 at *
    cases s1 <;> cases s2 <;> simp at hs ⊢ <;> omega

/-- Kürzeste Länge in Tagen einer Frist von `n` Monaten (für jedes `n` scharf, `monate_laenge_scharf`,
    `monate_kuerzeste_erreicht`): 365 Tage je volle zwölf Monate, für den Rest `monateUntergrenzeRest` und dazu die Mindestzahl
    der Schaltjahre unter so vielen Jahren, wie die Frist angefangene Jahre hat (`(n + 11) / 12`). -/
def monateKuerzeste (n : Nat) : Nat :=
  365 * (n / 12) + schaltjahreMindestens ((n + 11) / 12) + monateUntergrenzeRest (n % 12)

/-- Längste Länge in Tagen einer Frist von `n` Monaten (für jedes `n` scharf, `monate_laenge_scharf`,
    `monate_laengste_erreicht`): 365 Tage je volle zwölf Monate und die Höchstzahl der Schaltjahre unter so vielen Jahren, für den
    Rest `monateObergrenzeRest`. -/
def monateLaengste (n : Nat) : Nat :=
  365 * (n / 12) + schaltjahreHoechstens (n / 12) + monateObergrenzeRest (n % 12)

/-- Hilfssatz (ausgewiesen: Auswertung der Tabellen für elf Werte): Die kürzeste Länge von `r` Monaten und die längste von
    `12 - r` Monaten ergeben zusammen 365 Tage. -/
theorem untergrenzeRest_obergrenzeRest (r : Nat) (h1 : 1 ≤ r) (h2 : r ≤ 11) :
    monateUntergrenzeRest r + monateObergrenzeRest (12 - r) = 365 := by
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 ∨ r = 6 ∨ r = 7 ∨ r = 8 ∨ r = 9 ∨ r = 10 ∨ r = 11 := by omega
  all_goals rfl

/-- **Eine Frist von `n` Monaten ist `monateKuerzeste n` bis `monateLaengste n` Tage lang, scharf für jedes `n`.** Für jedes
    gültige Datum `d` ab 2000 und jede Zahl `n` von Monaten liegt das rechnerische Ende `plusMonate d n` (Klemmregel, vor der
    Verschiebung über freie Tage) mindestens `monateKuerzeste n` und höchstens `monateLaengste n` Tage nach `d`; beide Schranken
    werden für jedes `n` erreicht (`monate_kuerzeste_erreicht`, `monate_laengste_erreicht`). Etwa drei Jahre 1095 oder 1096 Tage,
    fünf Jahre 1825 bis 1827, zehn Jahre 3651 bis 3653, dreißig Jahre 10 956 bis 10 958 (`monate_scharf_jahre`). Beweis: die
    Frist zerfällt in den Rest unter zwölf Monaten und `n / 12` volle Jahre (`plusMonate_jahre`), deren Schalttage
    `tageVorJahr_fenster` zählt; für die untere Schranke mit Rest wird von `n / 12 + 1` vollen Jahren der fehlende Rest
    abgezogen (`plusMonate_rest_oben`). -/
theorem monate_laenge_scharf (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + monateKuerzeste n ≤ toTag (plusMonate d n) ∧ toTag (plusMonate d n) ≤ toTag d + monateLaengste n := by
  have hr12 : n % 12 < 12 := Nat.mod_lt _ (by omega)
  constructor
  · have h0 := monate_laenge_unter_zwoelf d 0 hd h2000 (by omega)
    simp only [monateUntergrenzeRest, monateObergrenzeRest] at h0
    by_cases hr : n % 12 = 0
    · have hj := plusMonate_jahre d 0 (n / 12) hd h2000
      rw [show 0 + 12 * (n / 12) = n by omega] at hj
      have hf := tageVorJahr_fenster (fensterJahr d 0) (n / 12) (fensterJahr_ab_2000 d 0 h2000)
      simp only [monateKuerzeste, hr, show (n + 11) / 12 = n / 12 by omega, monateUntergrenzeRest]
      omega
    · have hj := plusMonate_jahre d 0 (n / 12 + 1) hd h2000
      have hf := tageVorJahr_fenster (fensterJahr d 0) (n / 12 + 1) (fensterJahr_ab_2000 d 0 h2000)
      have hrest := plusMonate_rest_oben d n (12 - n % 12) hd h2000 (by omega)
      rw [show n + (12 - n % 12) = 0 + 12 * (n / 12 + 1) by omega] at hrest
      have hc := untergrenzeRest_obergrenzeRest (n % 12) (by omega) (by omega)
      simp only [monateKuerzeste, show (n + 11) / 12 = n / 12 + 1 by omega]
      omega
  · have hj := plusMonate_jahre d (n % 12) (n / 12) hd h2000
    rw [show n % 12 + 12 * (n / 12) = n by omega] at hj
    have hf := tageVorJahr_fenster (fensterJahr d (n % 12)) (n / 12) (fensterJahr_ab_2000 d (n % 12) h2000)
    have hu := (monate_laenge_unter_zwoelf d (n % 12) hd h2000 hr12).2
    simp only [monateLaengste]
    omega

/-- **Die kürzeste Länge wird für jedes `n` erreicht**, und zwar immer beim Beginn am 31. Jänner 2097: Der Tag 31 wird in jedem
    kürzeren Zielmonat geklemmt, und die Frist liegt im Fenster ab 2097 mit den wenigsten Schaltjahren (2100 ist keines). Etwa
    84 Monate bis 31. Jänner 2104 (2555 Tage, kein 29. Februar), 120 Monate bis 31. Jänner 2107 (3651 Tage, nur der 29. Februar
    2104). Für alle `n` bewiesen (`plusMonate_jahre`, `tageVorJahr_ab_2097`), nicht nur an Beispielen. -/
theorem monate_kuerzeste_erreicht (n : Nat) :
    toTag (plusMonate ⟨2097, 1, 31⟩ n) = toTag ⟨2097, 1, 31⟩ + monateKuerzeste n := by
  have hr12 : n % 12 < 12 := Nat.mod_lt _ (by omega)
  have hj := plusMonate_jahre ⟨2097, 1, 31⟩ (n % 12) (n / 12) (by decide) (by decide)
  rw [show n % 12 + 12 * (n / 12) = n by omega] at hj
  have key : ∀ r, r < 12 → fensterJahr ⟨2097, 1, 31⟩ r = (if r = 0 then 2097 else 2098) ∧
      toTag (plusMonate ⟨2097, 1, 31⟩ r) = toTag ⟨2097, 1, 31⟩ + monateUntergrenzeRest r := by
    decide
  obtain ⟨hfj, hl⟩ := key (n % 12) hr12
  rw [hfj] at hj
  simp only [monateKuerzeste]
  by_cases h0 : n % 12 = 0
  · simp only [h0, ↓reduceIte] at hj hl
    have ha := tageVorJahr_ab_2097 (n / 12)
    simp only [h0, show (n + 11) / 12 = n / 12 by omega, monateUntergrenzeRest] at hl ⊢
    omega
  · simp only [h0, ↓reduceIte] at hj
    have ha := tageVorJahr_ab_2097 (n / 12 + 1)
    have hb := tageVorJahr_ab_2097 1
    rw [show 2097 + (n / 12 + 1) = 2098 + n / 12 by omega] at ha
    rw [show 2097 + 1 = 2098 by omega] at hb
    have hm : schaltjahreMindestens 1 = 0 := by decide
    simp only [show (n + 11) / 12 = n / 12 + 1 by omega]
    omega

/-- Ein Beginn, an dem eine Frist von `n` Monaten die längste Länge `monateLaengste n` hat: der 1. Mai 2303, wenn `n` bei Teilung
    durch zwölf den Rest 9 lässt, der 1. Juli 2303 bei Rest 2, 4 oder 7, sonst der 1. März 2303 (so liegen die Monate des Rests
    ohne Februar und die vollen Jahre im Fenster ab 2304 mit den meisten Schaltjahren). -/
def beginnLaengste (n : Nat) : Datum :=
  if n % 12 = 9 then ⟨2303, 5, 1⟩ else if n % 12 = 2 ∨ n % 12 = 4 ∨ n % 12 = 7 then ⟨2303, 7, 1⟩ else ⟨2303, 3, 1⟩

/-- **Die längste Länge wird für jedes `n` erreicht**, beim Beginn `beginnLaengste n` (1. März, 1. Mai oder 1. Juli 2303): etwa
    zwölf Monate ab 1. März 2303 (366 Tage, mit dem 29. Februar 2304), 60 Monate ab 1. März 2303 (1827 Tage, mit den
    29. Februaren 2304 und 2308). Für alle `n` bewiesen (`plusMonate_jahre`, `tageVorJahr_ab_2304`). -/
theorem monate_laengste_erreicht (n : Nat) :
    toTag (plusMonate (beginnLaengste n) n) = toTag (beginnLaengste n) + monateLaengste n := by
  have hr12 : n % 12 < 12 := Nat.mod_lt _ (by omega)
  have hb : beginnLaengste n = beginnLaengste (n % 12) := by
    simp only [beginnLaengste, Nat.mod_mod]
  have key : ∀ r, r < 12 → (beginnLaengste r).gueltig = true ∧ 2000 ≤ (beginnLaengste r).jahr ∧
      fensterJahr (beginnLaengste r) r = 2304 ∧
      toTag (plusMonate (beginnLaengste r) r) = toTag (beginnLaengste r) + monateObergrenzeRest r := by
    decide
  obtain ⟨hg, h2000, hfj, hl⟩ := key (n % 12) hr12
  rw [hb]
  have hj := plusMonate_jahre (beginnLaengste (n % 12)) (n % 12) (n / 12) hg h2000
  rw [show n % 12 + 12 * (n / 12) = n by omega, hfj] at hj
  have ha := tageVorJahr_ab_2304 (n / 12)
  simp only [monateLaengste]
  omega

/-- Beispiel zu `monate_laenge_scharf` an einem konkreten Datum: Eine Frist von zehn Jahren (120 Monaten) ab dem 1. Jänner 2027
    endet rechnerisch 3651 bis 3653 Tage später; tatsächlich am 1. Jänner 2037, nach 3653 Tagen (die Frist umfasst die
    29. Februare 2028, 2032 und 2036). -/
example : (toTag ⟨2027, 1, 1⟩ + 3651 ≤ toTag (plusMonate ⟨2027, 1, 1⟩ 120) ∧
    toTag (plusMonate ⟨2027, 1, 1⟩ 120) ≤ toTag ⟨2027, 1, 1⟩ + 3653) ∧
    plusMonate ⟨2027, 1, 1⟩ 120 = ⟨2037, 1, 1⟩ ∧ toTag ⟨2037, 1, 1⟩ = toTag ⟨2027, 1, 1⟩ + 3653 := by
  have h := monate_laenge_scharf ⟨2027, 1, 1⟩ 120 (by decide) (by decide)
  have hk : monateKuerzeste 120 = 3651 := by decide
  have hl : monateLaengste 120 = 3653 := by decide
  rw [hk, hl] at h
  exact ⟨h, by decide, by decide⟩

/-- Beispiele zu den Fenstern: Sieben Jahre hintereinander können ohne Schaltjahr sein (2097 bis 2103), acht nicht; ein Fenster
    von 196 Jahren kann 49 Schaltjahre haben (so viele, wie durch vier teilbare Jahre hineinpassen), eines von 197 Jahren nicht
    mehr als 49. Dazu die Beispiele an den Daten aus den Docstrings von `monate_kuerzeste_erreicht` und
    `monate_laengste_erreicht`. -/
example : schaltjahreMindestens 7 = 0 ∧ schaltjahreMindestens 8 = 1 ∧ schaltjahreHoechstens 196 = 49 ∧
    schaltjahreHoechstens 197 = 49 ∧
    plusMonate ⟨2097, 1, 31⟩ 84 = ⟨2104, 1, 31⟩ ∧ toTag (plusMonate ⟨2097, 1, 31⟩ 84) = toTag ⟨2097, 1, 31⟩ + 2555 ∧
    toTag (plusMonate ⟨2303, 3, 1⟩ 12) = toTag ⟨2303, 3, 1⟩ + 366 ∧
    toTag (plusMonate ⟨2303, 3, 1⟩ 60) = toTag ⟨2303, 3, 1⟩ + 1827 := by
  decide

/-- Beispiel zu `monate_kuerzeste_erreicht` und `monate_laengste_erreicht`: 120 Monate ab dem 31. Jänner 2097 sind 3651 Tage (bis
    31. Jänner 2107, nur der 29. Februar 2104 liegt dazwischen), 120 Monate ab dem 1. März 2303 sind 3653 Tage (bis 1. März 2313,
    mit den 29. Februaren 2304, 2308 und 2312). -/
example : toTag (plusMonate ⟨2097, 1, 31⟩ 120) = toTag ⟨2097, 1, 31⟩ + 3651 ∧ plusMonate ⟨2097, 1, 31⟩ 120 = ⟨2107, 1, 31⟩ ∧
    toTag (plusMonate ⟨2303, 3, 1⟩ 120) = toTag ⟨2303, 3, 1⟩ + 3653 ∧ beginnLaengste 120 = ⟨2303, 3, 1⟩ := by
  refine ⟨?_, by decide, ?_, by decide⟩
  · rw [monate_kuerzeste_erreicht]; decide
  · have h := monate_laengste_erreicht 120
    have hb : beginnLaengste 120 = ⟨2303, 3, 1⟩ := by decide
    rw [hb] at h
    rw [h]; decide

/-- **Häufige Fristen in Jahren, scharf** (ausgewiesen: Auswertung der Definitionen `monateKuerzeste` und `monateLaengste`; dass
    diese Zahlen die Länge der Fristen begrenzen und erreicht werden, sagen `monate_laenge_scharf`, `monate_kuerzeste_erreicht`
    und `monate_laengste_erreicht`): zwei Jahre 730 bis 731 Tage (wie `zwei_jahre_laenge`), drei Jahre 1095 bis 1096,
    vier Jahre 1460 bis 1461, fünf Jahre 1825 bis 1827, sieben Jahre 2555 bis 2557, zehn Jahre 3651 bis 3653, dreißig Jahre
    10 956 bis 10 958 Tage (jeweils `monateKuerzeste` und `monateLaengste`, nach `monate_laenge_scharf` und den beiden Sätzen zur
    Erreichbarkeit für jeden Beginn ab 2000 die genauen Grenzen). Rechnerisches Ende, vor der Verschiebung über freie Tage. -/
theorem monate_scharf_jahre :
    (monateKuerzeste 24, monateLaengste 24) = (730, 731) ∧ (monateKuerzeste 36, monateLaengste 36) = (1095, 1096) ∧
    (monateKuerzeste 48, monateLaengste 48) = (1460, 1461) ∧ (monateKuerzeste 60, monateLaengste 60) = (1825, 1827) ∧
    (monateKuerzeste 84, monateLaengste 84) = (2555, 2557) ∧ (monateKuerzeste 120, monateLaengste 120) = (3651, 3653) ∧
    (monateKuerzeste 360, monateLaengste 360) = (10956, 10958) := by
  decide

/-- Hilfssatz: Für die Jahre 2000 bis 2100 ist die Zahl der Schaltjahre ab 2000 einfach die Zahl der durch vier teilbaren
    Jahre (2000 ist ein Schaltjahr, 2100 liegt noch nicht im Fenster). -/
theorem schaltjahreAb2000_bis_100 (z : Nat) (h : z ≤ 100) : schaltjahreAb2000 z = (z + 3) / 4 := by
  have h1 : (z + 99) / 100 = (z + 399) / 400 := by omega
  have h2 : (z + 99) / 100 ≤ (z + 3) / 4 := by omega
  simp only [schaltjahreAb2000]
  omega

/-- **Vor 2100 ist eine Frist von `q` Jahren mindestens `365 · q + q / 4` Tage lang.** Beginnt die Frist im Jahr `j` ab 2000 mit
    `j + q < 2100` (sie endet also spätestens 2099), umfasst sie mindestens `q / 4` (abgerundet) 29. Februare, weil bis 2099
    jedes durch vier teilbare Jahr ein Schaltjahr ist. Die kürzesten Längen `monateKuerzeste` (vier Jahre 1460, zehn Jahre 3651
    Tage) kommen also erst bei Fristen vor, die bis in das Jahr 2100 reichen (2100 ist kein Schaltjahr): Vier Jahre sind vorher
    1461 Tage, zehn Jahre bei einem Beginn in den Jahren 2000 bis 2089 mindestens 3652 (siehe das Beispiel danach). -/
theorem jahre_vor_2100 (d : Datum) (q : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (h : d.jahr + q < 2100) :
    toTag d + 365 * q + q / 4 ≤ toTag (plusJahre d q) := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, _⟩, _⟩ := hd'
  have h0 := monate_laenge_unter_zwoelf d 0 hd h2000 (by omega)
  simp only [monateUntergrenzeRest, monateObergrenzeRest] at h0
  have hj := plusMonate_jahre d 0 q hd h2000
  rw [Nat.zero_add] at hj
  have ha := fensterJahr_ab_2000 d 0 h2000
  have hb : fensterJahr d 0 ≤ d.jahr + 1 := by
    have hp : (plusMonate d 0).jahr = d.jahr := by simp only [plusMonate]; omega
    unfold fensterJahr
    by_cases hc : (plusMonate d 0).monat = 1 ∨ ((plusMonate d 0).monat = 2 ∧ d.tag ≤ 28)
    · simp only [hc, ↓reduceIte]; omega
    · simp only [hc, ↓reduceIte]; omega
  generalize fensterJahr d 0 = a at *
  rw [tageVorJahr_schaltjahre a, tageVorJahr_schaltjahre (a + q), show a + q - 2000 = (a - 2000) + q by omega,
    schaltjahreAb2000_bis_100 (a - 2000) (by omega), schaltjahreAb2000_bis_100 (a - 2000 + q) (by omega)] at hj
  show toTag d + 365 * q + q / 4 ≤ toTag (plusMonate d (12 * q))
  have hq : q / 4 ≤ (a - 2000 + q + 3) / 4 - (a - 2000 + 3) / 4 := by omega
  omega

/-- Beispiel zu `jahre_vor_2100`: Eine Frist von zehn Jahren ab dem 31. Jänner 2089 ist mindestens 3652 Tage lang (tatsächlich
    3652, bis 31. Jänner 2099, mit den 29. Februaren 2092 und 2096). -/
example : toTag ⟨2089, 1, 31⟩ + 3652 ≤ toTag (plusJahre ⟨2089, 1, 31⟩ 10) ∧
    toTag (plusJahre ⟨2089, 1, 31⟩ 10) = toTag ⟨2089, 1, 31⟩ + 3652 :=
  ⟨jahre_vor_2100 _ 10 (by decide) (by decide) (by decide), by decide⟩

/-- **Die einfachen Schranken sind genau bis 84 bzw. 23 Monate scharf.** Die kürzeste Länge ist nie kleiner als
    `monateUntergrenze n` und gleich ihr genau für `n` bis 84 (sieben Jahre können ohne 29. Februar sein, 2097 bis 2103, acht
    angefangene Jahre nicht); die längste Länge ist nie größer als `monateObergrenze n` und gleich ihr genau für `n` bis 23
    (zwei Jahre umfassen höchstens einen 29. Februar). Für jedes `n` bewiesen. -/
theorem scharf_gegen_einfach (n : Nat) :
    monateUntergrenze n ≤ monateKuerzeste n ∧ (monateKuerzeste n = monateUntergrenze n ↔ n ≤ 84) ∧
    monateLaengste n ≤ monateObergrenze n ∧ (monateLaengste n = monateObergrenze n ↔ n ≤ 23) := by
  simp only [monateKuerzeste, monateUntergrenze, monateLaengste, monateObergrenze, schaltjahreMindestens,
    schaltjahreHoechstens]
  have hq : (n + 11) / 12 ≤ 7 ↔ n ≤ 84 := by omega
  have hq2 : n / 12 ≤ 1 ↔ n ≤ 23 := by omega
  generalize hk : (n + 11) / 12 = k at *
  generalize hq' : n / 12 = q at *
  have hb : k / 4 - (k + 96) / 100 + (k + 96) / 400 = 0 ↔ k ≤ 7 := by omega
  have ha : (q + 3) / 4 - (q + 3) / 100 + (q + 303) / 400 ≤ q := by omega
  have ha2 : (q + 3) / 4 - (q + 3) / 100 + (q + 303) / 400 = q ↔ q ≤ 1 := by omega
  omega

/-- Beispiel zu `scharf_gegen_einfach` an den Grenzen: 84 Monate kürzestens 2555 Tage (gleich der einfachen Schranke), 85 Monate
    kürzestens 2584 statt 2583; 23 Monate längstens 703 Tage (gleich), 24 Monate längstens 731 statt 732. -/
example : monateKuerzeste 84 = monateUntergrenze 84 ∧ (monateKuerzeste 85, monateUntergrenze 85) = (2584, 2583) ∧
    monateLaengste 23 = monateObergrenze 23 ∧ (monateLaengste 24, monateObergrenze 24) = (731, 732) :=
  ⟨((scharf_gegen_einfach 84).2.1).2 (by decide), by decide, ((scharf_gegen_einfach 23).2.2.2).2 (by decide), by decide⟩

/-! ## Randfälle -/

-- Monats- und Jahresenden, Schalttage, Jahrhundertjahr 2100
example : toTag ⟨2000, 1, 1⟩ = 0 ∧ toTag ⟨2000, 12, 31⟩ = 365 ∧ toTag ⟨2001, 1, 1⟩ = 366 := by decide
example : toTag ⟨2028, 3, 1⟩ = toTag ⟨2028, 2, 29⟩ + 1 ∧ toTag ⟨2027, 3, 1⟩ = toTag ⟨2027, 2, 28⟩ + 1 ∧
    toTag ⟨2100, 3, 1⟩ = toTag ⟨2100, 2, 28⟩ + 1 ∧ toTag ⟨2400, 3, 1⟩ = toTag ⟨2400, 2, 29⟩ + 1 := by decide
example : wochentag ⟨2026, 12, 4⟩ = 4 ∧ wochentag ⟨2000, 1, 1⟩ = 5 := by decide

-- Umkehrung `ofTag`, Folge- und Vortag, Monatsfristen mit Klemmregel (31. Jänner plus ein Monat,
-- 29. Februar plus 12 Monate, 28. Februar 2100 plus ein Tag); Kernel-`decide`, nur wenige Fälle
example : ofTag 0 = ⟨2000, 1, 1⟩ ∧ ofTag 59 = ⟨2000, 2, 29⟩ ∧ ofTag 60 = ⟨2000, 3, 1⟩ ∧
    ofTag (toTag ⟨2024, 2, 29⟩) = ⟨2024, 2, 29⟩ ∧ ofTag (toTag ⟨2100, 2, 28⟩ + 1) = ⟨2100, 3, 1⟩ ∧
    ofTag (toTag ⟨2100, 12, 31⟩) = ⟨2100, 12, 31⟩ ∧ ofTag (toTag ⟨2100, 12, 31⟩ + 1) = ⟨2101, 1, 1⟩ ∧
    ofTag (toTag ⟨2400, 2, 29⟩) = ⟨2400, 2, 29⟩ := by decide +kernel
example : folgetag ⟨2100, 2, 28⟩ = ⟨2100, 3, 1⟩ ∧ folgetag ⟨2024, 2, 28⟩ = ⟨2024, 2, 29⟩ ∧
    folgetag ⟨2023, 12, 31⟩ = ⟨2024, 1, 1⟩ ∧ vortag ⟨2100, 3, 1⟩ = ⟨2100, 2, 28⟩ ∧
    vortag ⟨2024, 3, 1⟩ = ⟨2024, 2, 29⟩ ∧ vortag ⟨2024, 1, 1⟩ = ⟨2023, 12, 31⟩ := by decide +kernel
example : plusMonate ⟨2023, 1, 31⟩ 1 = ⟨2023, 2, 28⟩ ∧ plusMonate ⟨2024, 1, 31⟩ 1 = ⟨2024, 2, 29⟩ ∧
    plusMonate ⟨2024, 2, 29⟩ 12 = ⟨2025, 2, 28⟩ ∧ plusMonate ⟨2024, 12, 31⟩ 2 = ⟨2025, 2, 28⟩ ∧
    plusMonate ⟨2024, 11, 30⟩ 15 = ⟨2026, 2, 28⟩ ∧ plusJahre ⟨2024, 2, 29⟩ 4 = ⟨2028, 2, 29⟩ := by decide +kernel
example : plusTage ⟨2024, 2, 28⟩ 2 = ⟨2024, 3, 1⟩ ∧ plusTage ⟨2026, 12, 31⟩ 1 = ⟨2027, 1, 1⟩ := by decide +kernel

end Datum
end AustrianLawLean.Grundlagen
