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
* **Umkehrung `ofTag`:** Für `ofTag (toTag d) = d` ist hier nur die Prüfung an Randfällen mit `decide`
  (unten: Monatsende, Jahresende, 28. und 29. Februar sowie 1. März in Schalt- und Nicht-Schaltjahren, das
  Jahr 2100, das kein Schaltjahr ist, und 2400, das eines ist; `ofTag` für 2000, 2024, 2100, 2400) und der `#eval` oben vorhanden. **Die
  allgemeine Umkehrung ist nicht bewiesen.** Der Grund: die Jahresschätzung in `ofTag` (400 Jahre sind 146 097
  Tage) müsste dafür symbolisch mit der Zählung abgeglichen werden.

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
