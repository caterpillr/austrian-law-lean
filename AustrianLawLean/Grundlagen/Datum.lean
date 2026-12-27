/-!
# Datum: gemeinsamer Kalendertyp mit Tageszählung und Fristrechnung

Dieses Modul enthält keine Gesetzeszitate. Es ist das reine Kalendermodul des Repositories (Issue #82):
der Datumstyp `Grundlagen.Datum` (Jahr, Monat, Tag im gregorianischen Kalender), die Gültigkeit, die
kalendarische Ordnung, `folgetag` und `vortag`, die Tageszählung `toTag` (Tage ab dem 1. 1. 1600, Tag 0, ein
Samstag) samt Umkehrung `ofTag`, `wochentag`, `plusTage` und die Monatsrechnung mit Klemmregel
(`plusMonate`, `plusJahre`: fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats). Die Normen, die diese
Rechnung verlangen, stehen in den Modulen, die sie verwenden: § 902 Abs 2 ABGB in `Grundlagen/Lebensalter.lean`,
§ 32 Abs 2 AVG in `AVG/Fristen.lean`, § 108 BAO in `BAO/Fristen.lean`. Die Rechtsprechung zu den
Fristen steht dort, nicht hier.

Bewusste Ausnahme: `APG.Geburt` (Jahr, Monat) bleibt ein eigener Typ, weil das APG die Geburt nur
monatsgenau verwendet.

## Befunde

* **Streng monoton (`toTag_lt`):** Für gültige Daten ab dem Jahr 1600 folgt aus `lt a b` die Ungleichung
  `toTag a < toTag b`. `toTag_folgetag`: Der Folgetag hat die nächste Tageszahl, über
  Monatsende und Jahreswechsel; `vortag_folgetag`: `vortag` macht `folgetag` rückgängig.
* **Monatsfrist klemmt (`plusMonate_klemmt`):** Das Ergebnis von `plusMonate` ist für gültige Daten wieder
  gültig, sein Tag ist nicht größer als der Ausgangstag (31. Jänner plus ein Monat gleich 28. oder 29.
  Februar).
* **Formel (`tageVorJahr`, `tageVorMonat`):** Die Tageszählung ist eine geschlossene Formel statt einer
  Summe über Jahre; das hält `decide` und Beweise klein.
* **Umkehrung bewiesen (`ofTag_toTag`, `toTag_ofTag`, `ofTag_gueltig`):** Für jedes gültige Datum ab 1600 ist
  `ofTag (toTag d) = d`, und für jede Tageszahl `t` ist `ofTag t` gültig, ab 1600 und hat die Tageszahl `t`.
  Daraus: `toTag` ist auf gültigen Daten ab 1600 injektiv (`toTag_inj`), eine Frist von `n` Tagen endet genau
  `n` Tageszahlen später (`toTag_plusTage`), und der Wochentag rückt um `n` weiter (`wochentag_plusTage`);
  kalendarisch gilt beides für Daten ab 1600.
* **Monatsfrist 28 bis 31 Tage (`monatsfrist_laenge`):** Für jedes gültige Datum ab 1600 liegt das
  rechnerische Ende einer Frist von einem Monat (`plusMonate d 1`, mit Klemmregel) mindestens 28 und
  höchstens 31 Tage später; beide Grenzen werden erreicht (`monatsfrist_grenzen`: 31. 1. 2023 bis 28. 2. 2023,
  16. 1. 2026 bis 16. 2. 2026). Nach der Verschiebung über freie Tage kann eine Monatsfrist länger sein
  (`BAO.Saeumnis.faelligkeit_beispiele`: Bekanntgabe 25. 11. 2026, Ende 28. 12. 2026, 33 Tage).
* **Jahresfrist 365 oder 366 Tage (`jahresfrist_laenge`, `jahresfrist_grenzen`):** ebenso für `plusJahre d 1`
  (29. 2. 2024 bis 28. 2. 2025 sind 365 Tage, 1. 3. 2023 bis 1. 3. 2024 sind 366).
* **Monatsrechnung monoton (`plusMonate_mono`):** Für gültige Daten ab 1600 und jede Zahl von Monaten endet die
  Frist eines späteren Beginns rechnerisch nicht früher; wegen der Klemmregel nicht streng
  (`plusMonate_nicht_streng`: 30. und 31. Jänner 2023 plus ein Monat sind beide der 28. Februar 2023).
  Ebenso in der Zahl der Monate (`plusMonate_mono_monate`): Mehr Monate enden rechnerisch nicht früher.
* **Frist von `n` Monaten, scharf bis 24 Monate (`monate_laenge`):** Für jedes gültige Datum ab 1600 und jedes `n` liegt das
  rechnerische Ende von `n` Monaten zwischen `monateUntergrenze n` und `monateObergrenze n` Tagen nach dem Beginn:
  zwei Monate 59 bis 62 Tage (nicht 56 bis 62, wie die einfache Schranke `28 · n` bis `31 · n` sagen würde), drei Monate
  89 bis 92, sechs Monate 181 bis 184. Die untere Schranke wird für jedes `n` bis 24 erreicht, die obere für jedes `n`
  bis 23 (`monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`). Zwölf Monate mehr sind immer 365 oder 366 Tage
  mehr (`plusMonate_zwoelf_mehr`), zwei Jahre 730 oder 731 Tage (`zwei_jahre_laenge`, scharf; die allgemeine obere
  Schranke sagt dort 732). Für mehr als 24 Monate sind die Schranken richtig; die untere ist dort nicht als scharf
  bewiesen, die obere ist es schon bei 24 Monaten nicht.

## Prüfung der Zählung

* **Gegenüber den früheren Definitionen (Test, kein Beweis):** `AVG.Fristen.Datum.toTag` zählte mit einer
  Summe über die Jahre ab 2000. Ein einmaliger `#eval` in einer Testdatei (inzwischen gelöscht) verglich beide
  Zählungen für alle Tage der Jahre 2000 bis 2500: kein Unterschied. Bis Dezember 2026 begann die Zählung am
  1. 1. 2000 und schnitt frühere Jahre ab; seither beginnt sie am 1. 1. 1600. 1600 ist wie 2000 durch 400 teilbar,
  und der 1. 1. 1600 ist wie der 1. 1. 2000 ein Samstag (146 097 Tage früher, durch 7 teilbar), die Formeln
  blieben darum gleich.
* **Vor dem Jahr 1600:** `toTag` zählt dann nur den Tag im Jahr (die Jahre vor 1600 gehen mit 0 ein); nicht streng
  monoton und `ofTag` ist dort nicht die Umkehrung. Der gregorianische Kalender gilt in Österreich seit Oktober
  1583, die Zählung ab 1600 ist daher unbedenklich.
* **Umkehrung `ofTag`:** Allgemein bewiesen (`ofTag_toTag`, `ofTag_spec`; seit 10. 12. 2026, vorher nur an
  Randfällen und mit einem `#eval` geprüft). Der Beweis gleicht die Jahresschätzung in `ofTag` (400 Jahre sind
  146 097 Tage) mit der Formel `tageVorJahr` ab: Diese weicht von `146097 * y / 400` um weniger als zwei Tage ab
  (`tageVorJahr_unten`, `tageVorJahr_oben`), darum liegt die Schätzung höchstens ein Jahr daneben, und die
  Berichtigung in `ofTag` trifft das richtige Jahr (`ofTagJahr_spec`). Die Beispiele an Randfällen unten
  (Monatsende, Jahresende, 28. und 29. Februar, die Jahre 2100 und 2400) bleiben als Rechenbeispiele.

## Nicht modelliert

* Uhrzeiten (siehe `Grundlagen/Uhrzeit.lean`), Zeitzonen, Kalenderwechsel vor dem gregorianischen Kalender,
  Sonn- und Feiertage (Kalender mit Feiertagen: `AVG/Fristen.lean`).
* `plusTage` und `ofTag` gelten für Tageszahlen ab 0, also für Daten ab dem 1. 1. 1600. Daten davor (und der
  julianische Kalender) sind nicht modelliert.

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

/-- Zahl der Tage vom 1. 1. 1600 bis zum 1. 1. des Jahres `j` (für `j ≥ 1600`; für frühere Jahre 0).
    Geschlossene Formel der gregorianischen Schaltjahrregel. Sie zählt die Schaltjahre ab 1600 mit
    `(y + 3) / 4 - (y + 99) / 100 + (y + 399) / 400` für `y = j - 1600`; das stimmt, weil 1600 durch 400
    teilbar ist und die Schaltjahrregel sich alle 400 Jahre wiederholt. -/
def tageVorJahr (j : Nat) : Nat :=
  365 * (j - 1600) + (j - 1600 + 3) / 4 - (j - 1600 + 99) / 100 + (j - 1600 + 399) / 400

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

/-- Tageszahl ab dem 1. Jänner 1600 (Tag 0, ein Samstag). Für Jahre vor 1600 ist die Jahreszählung
    nach unten auf 0 abgeschnitten (es zählt nur der Tag im Jahr); sinnvoll ist `toTag` ab dem
    Jahr 1600. -/
def toTag (d : Datum) : Nat :=
  tageVorJahr d.jahr + tageVorMonat d.jahr d.monat + d.tag - 1

/-- Wochentag als Zahl: 0 Montag bis 6 Sonntag (Tag 0, der 1. Jänner 1600, war ein Samstag). -/
def wochentag (d : Datum) : Nat := (toTag d + 5) % 7

/-- Das Kalenderdatum zur Tageszahl `t` ab dem 1. 1. 1600 (Umkehrung von `toTag` für Jahre ab 1600).
    Das Jahr wird aus dem Mittelwert von 146 097 Tagen je 400 Jahren geschätzt und um höchstens ein
    Jahr berichtigt, den Monat zählt `tageVorMonat` ab; keine Schleife, damit `decide` flach bleibt. -/
def ofTag (t : Nat) : Datum :=
  let j0 := 1600 + t * 400 / 146097
  let j := if tageVorJahr (j0 + 1) ≤ t then j0 + 1 else if t < tageVorJahr j0 then j0 - 1 else j0
  let dj := t - tageVorJahr j
  let z := fun k => if tageVorMonat j k ≤ dj then 1 else 0
  let m := 1 + z 2 + z 3 + z 4 + z 5 + z 6 + z 7 + z 8 + z 9 + z 10 + z 11 + z 12
  ⟨j, m, dj - tageVorMonat j m + 1⟩

/-- Das Datum `n` Tage nach `d` (über die Tageszählung; für Jahre ab 1600). -/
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

/-- Ein Jahr ab 2000 ist erst recht ein Jahr ab 1600 (für Aufrufer, die ihre Aussagen ab 2000 führen). -/
theorem ab1600 {j : Nat} (h : 2000 ≤ j) : 1600 ≤ j := Nat.le_trans (by decide) h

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

theorem tageVorJahr_succ (y : Nat) (hy : 1600 ≤ y) :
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

theorem tageVorJahr_mono (a b : Nat) (ha : 1600 ≤ a) (h : a ≤ b) :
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

/-- Die Tageszählung ist auf gültigen Daten ab 1600 streng monoton bezüglich der kalendarischen
    Ordnung `lt`. -/
theorem toTag_lt (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h1600 : 1600 ≤ a.jahr) (hlt : lt a b = true) : toTag a < toTag b := by
  have hla := tageImJahr_le a ha
  have hlb := tageImJahr_le b hb
  have ha' := ha
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha' hb'
  simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt
  unfold toTag
  rcases hlt with hj | ⟨hj, hm | ⟨hm, ht⟩⟩
  · -- späteres Jahr
    have h1 := tageVorJahr_succ a.jahr h1600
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

/-- Der Folgetag hat die nächste Tageszahl (für gültige Daten ab 1600). -/
theorem toTag_folgetag (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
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
      have h5 := tageVorJahr_succ d.jahr h1600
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

/-- Untere Schranke der Jahreszählung: Nach `y` Jahren ab 1600 sind mindestens `146097 * y / 400 - 1` Tage
    vergangen (in ganzen Zahlen: `146097 * y ≤ 400 * tageVorJahr (1600 + y) + 396`). -/
theorem tageVorJahr_unten (y : Nat) : 146097 * y ≤ 400 * tageVorJahr (1600 + y) + 396 := by
  simp only [tageVorJahr]
  omega

/-- Obere Schranke der Jahreszählung: Nach `y` Jahren ab 1600 sind höchstens `146097 * y / 400 + 2` Tage
    vergangen (in ganzen Zahlen: `400 * tageVorJahr (1600 + y) ≤ 146097 * y + 699`). -/
theorem tageVorJahr_oben (y : Nat) : 400 * tageVorJahr (1600 + y) ≤ 146097 * y + 699 := by
  simp only [tageVorJahr]
  omega

/-- Das Jahr, das `ofTag` für die Tageszahl `t` wählt (dieselbe Rechnung wie in `ofTag`, als eigene
    Definition für die Beweise; `ofTag_eq`). -/
def ofTagJahr (t : Nat) : Nat :=
  let j0 := 1600 + t * 400 / 146097
  if tageVorJahr (j0 + 1) ≤ t then j0 + 1 else if t < tageVorJahr j0 then j0 - 1 else j0

/-- Das von `ofTag` gewählte Jahr ist richtig: Es beginnt nicht nach dem Tag `t`, und das folgende Jahr
    beginnt nach ihm; es ist nie vor 1600. Gilt für jede Tageszahl `t`. -/
theorem ofTagJahr_spec (t : Nat) :
    1600 ≤ ofTagJahr t ∧ tageVorJahr (ofTagJahr t) ≤ t ∧ t < tageVorJahr (ofTagJahr t + 1) := by
  have hy1 : 146097 * (t * 400 / 146097) ≤ 400 * t := by omega
  have hy2 : 400 * t < 146097 * (t * 400 / 146097 + 1) := by omega
  generalize hy : t * 400 / 146097 = y at hy1 hy2
  simp only [ofTagJahr, hy]
  by_cases h1 : tageVorJahr (1600 + y + 1) ≤ t
  · simp only [h1, ↓reduceIte]
    have := tageVorJahr_unten (y + 2)
    rw [show 1600 + (y + 2) = 1600 + y + 1 + 1 by omega] at this
    exact ⟨by omega, trivial, by omega⟩
  · simp only [h1, ↓reduceIte]
    by_cases h2 : t < tageVorJahr (1600 + y)
    · simp only [h2, ↓reduceIte]
      have hy0 : 1 ≤ y := by
        rcases Nat.eq_zero_or_pos y with h | h
        · subst h; simp [tageVorJahr] at h2
        · exact h
      have := tageVorJahr_oben (y - 1)
      rw [show 1600 + (y - 1) = 1600 + y - 1 by omega] at this
      refine ⟨by omega, by omega, ?_⟩
      rw [show 1600 + y - 1 + 1 = 1600 + y by omega]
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

/-- **Umkehrung, erste Richtung:** Für jede Tageszahl `t` ist `ofTag t` ein gültiges Datum ab dem Jahr 1600,
    und seine Tageszahl ist wieder `t`. -/
theorem ofTag_spec (t : Nat) :
    (ofTag t).gueltig = true ∧ 1600 ≤ (ofTag t).jahr ∧ toTag (ofTag t) = t := by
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

/-- Liegt die Tageszahl nicht vor dem Anfang des Jahres `j`, so liegt `ofTag t` im Jahr `j` oder
    später. -/
theorem jahr_le_ofTag (t j : Nat) (h : tageVorJahr j ≤ t) : j ≤ (ofTag t).jahr := by
  have e : (ofTag t).jahr = ofTagJahr t := rfl
  obtain ⟨h0, _, hhi⟩ := ofTagJahr_spec t
  rw [e]
  rcases Nat.lt_or_ge (ofTagJahr t) j with hlt | hge
  · have := tageVorJahr_mono (ofTagJahr t + 1) j (by omega) (by omega)
    omega
  · exact hge

/-- `plusTage` führt nie in ein früheres Jahr (gültige Daten). -/
theorem jahr_le_plusTage (d : Datum) (n : Nat) (hd : d.gueltig = true) :
    d.jahr ≤ (plusTage d n).jahr := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  refine jahr_le_ofTag _ _ ?_
  simp only [toTag]
  omega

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

/-- Zwei gültige Daten ab 1600 mit derselben Tageszahl sind gleich: `toTag` ist dort injektiv. -/
theorem toTag_inj (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) (h : toTag a = toTag b) : a = b := by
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

/-- **Umkehrung, zweite Richtung:** Für jedes gültige Datum ab dem Jahr 1600 gilt `ofTag (toTag d) = d`.
    Damit ist die frühere Prüfung an Randfällen und mit `#eval` (siehe Dateikopf) durch einen Beweis ersetzt. -/
theorem ofTag_toTag (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    ofTag (toTag d) = d := by
  obtain ⟨h1, h2, h3⟩ := ofTag_spec (toTag d)
  exact toTag_inj _ _ h1 hd h2 h1600 h3

/-- **Gegenrichtung von `toTag_lt`:** Hat `a` eine kleinere Tageszahl als `b` (beide gültig, `b` ab 1600), so liegt
    `a` kalendarisch vor `b`. Damit lassen sich Aussagen über Tageszahlen (etwa die Länge von Fristen) in Aussagen
    über `lt` übersetzen (verwendet in `LAG.Urlaub.rechnerisch_abgelaufen_gdw`). -/
theorem lt_of_toTag_lt (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (hb2 : 1600 ≤ b.jahr)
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
    nur für Daten ab 1600, weil `toTag` vorher nur den Tag im Jahr zählt (Kopf, „Vor dem Jahr 1600“). -/
theorem toTag_plusTage (d : Datum) (n : Nat) : toTag (plusTage d n) = toTag d + n :=
  toTag_ofTag _

/-- `plusTage` liefert für jedes Datum und jedes `n` ein gültiges Datum (ab 1600; für Anfangsdaten vor 1600
    nicht das kalendarisch richtige, siehe `toTag_plusTage`). -/
theorem plusTage_gueltig (d : Datum) (n : Nat) : (plusTage d n).gueltig = true :=
  ofTag_gueltig _

/-- Null Tage nach einem gültigen Datum ab 1600 ist das Datum selbst. -/
theorem plusTage_null (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    plusTage d 0 = d := by
  simp only [plusTage, Nat.add_zero]
  exact ofTag_toTag d hd h1600

/-- Der Wochentag rückt mit jedem Tag um eins weiter: `n` Tage nach `d` ist der Wochentag
    `(wochentag d + n) % 7`; insbesondere ist sieben Tage später derselbe Wochentag (Rechnung über Tageszahlen,
    kalendarisch für Daten ab 1600, siehe `toTag_plusTage`). -/
theorem wochentag_plusTage (d : Datum) (n : Nat) :
    wochentag (plusTage d n) = (wochentag d + n) % 7 := by
  simp only [wochentag, toTag_plusTage]
  omega

/-! ## Länge von Monats- und Jahresfristen (für alle Daten ab 1600) -/

/-- Ein Monat hat 28 bis 31 Tage. -/
theorem tageImMonat_28_31 (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    28 ≤ tageImMonat j m ∧ tageImMonat j m ≤ 31 := by
  match m, h1, h2 with
  | 1, _, _ | 3, _, _ | 5, _, _ | 7, _, _ | 8, _, _ | 10, _, _ | 12, _, _ => simp [tageImMonat]
  | 4, _, _ | 6, _, _ | 9, _, _ | 11, _, _ => simp [tageImMonat]
  | 2, _, _ => simp only [tageImMonat]; split <;> omega

/-- **Eine Monatsfrist ist 28 bis 31 Tage lang.** Für jedes gültige Datum `d` ab 1600 liegt
    `plusMonate d 1` (der Tag gleicher Zahl im nächsten Monat, sonst dessen letzter Tag: § 902 Abs 2 ABGB,
    § 32 Abs 2 AVG, § 108 Abs 2 BAO, siehe dort) mindestens 28 und höchstens 31 Tage nach `d`. Gemeint ist das
    rechnerische Ende, vor der Verschiebung, wenn es auf einen Samstag, Sonntag, gesetzlichen Feiertag,
    Karfreitag oder 24. Dezember fällt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO); danach kann die Frist länger sein als
    31 Tage. Beide Grenzen werden erreicht (`monatsfrist_grenzen`). -/
theorem monatsfrist_laenge (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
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
    have hs := tageVorJahr_succ d.jahr h1600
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

/-- **Monotonie der Monatsrechnung:** Liegt `a` nicht nach `b` (beide gültig, `a` ab 1600), so liegt
    `plusMonate a n` nicht nach `plusMonate b n`, für jede Zahl `n` von Monaten: Wer später beginnt, dessen
    Monatsfrist endet rechnerisch nicht früher. Wegen der Klemmregel kann sie gleich enden (31. und 30. Jänner
    plus ein Monat sind beide der 28. Februar 2023). -/
theorem plusMonate_mono (a b : Datum) (n : Nat) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h1600 : 1600 ≤ a.jahr) (hle : le a b = true) :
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

/-- **Monotonie in der Zahl der Monate:** Für ein gültiges Datum `d` ab 1600 endet eine Frist von mehr Monaten
    rechnerisch nicht früher: Aus `n ≤ n'` folgt `toTag (plusMonate d n) ≤ toTag (plusMonate d n')`. -/
theorem plusMonate_mono_monate (d : Datum) (n n' : Nat) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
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

/-- **Eine Jahresfrist ist 365 oder 366 Tage lang.** Für jedes gültige Datum `d` ab 1600 liegt
    `plusJahre d 1` (derselbe Tag im nächsten Jahr, der 29. Februar wird zum 28. Februar) 365 oder 366 Tage
    nach `d` (rechnerisches Ende). Beide Grenzen werden erreicht (`jahresfrist_grenzen`). -/
theorem jahresfrist_laenge (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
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
  have hs := tageVorJahr_succ d.jahr h1600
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
Die scharfen Schranken stehen in `monateUntergrenze` und `monateObergrenze`; `monate_laenge` beweist sie für jedes
gültige Datum ab 1600 und jedes `n`, `monate_untergrenze_erreicht` und `monate_obergrenze_erreicht` zeigen, für welche
`n` sie erreicht werden. -/

/-- Ein Jahr weiter im selben Monat (Jahr `j` ab 1600, Tag `t`, mit Klemmregel in beiden Jahren) sind es 365 oder 366 Tage, auch im Februar
    (29. Februar 2024 zum 28. Februar 2025: 365 Tage; 28. Februar 2023 mit `t = 29` zum 29. Februar 2024: 366 Tage). -/
theorem jahr_weiter (j m t : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) (ht : 1 ≤ t) :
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

/-- **Zwölf Monate mehr sind 365 oder 366 Tage mehr.** Für jedes gültige Datum `d` ab 1600 und jedes `n` endet
    `plusMonate d (n + 12)` rechnerisch 365 oder 366 Tage nach `plusMonate d n`. Das gilt auch, wenn die Klemmregel in den
    beiden Zielmonaten verschieden greift (Beginn 29. Jänner 2023: plus ein Monat 28. Februar 2023, plus 13 Monate
    29. Februar 2024, 366 Tage später). -/
theorem plusMonate_zwoelf_mehr (d : Datum) (n : Nat) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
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
    `monateUntergrenzeRest` (zwei Monate 59, drei Monate 89, sechs Monate 181, zwölf Monate 365). Scharf für `n` bis 24
    (`monate_untergrenze_erreicht`). -/
def monateUntergrenze (n : Nat) : Nat := 365 * (n / 12) + monateUntergrenzeRest (n % 12)

/-- Obere Schranke in Tagen für eine Frist von `n` Monaten: 366 Tage je volle zwölf Monate und für den Rest
    `monateObergrenzeRest` (zwei Monate 62, drei Monate 92, sechs Monate 184, zwölf Monate 366). Scharf für `n` bis 23
    (`monate_obergrenze_erreicht`); bei 24 Monaten nicht mehr, weil Schaltjahre mindestens vier Jahre auseinander liegen
    und 24 Monate daher höchstens einen 29. Februar umfassen (24 Monate sind höchstens 731 Tage, `zwei_jahre_laenge`, die Schranke sagt 732). Für mehr als 24 Monate ist
    die Schranke richtig (`monate_laenge`), ob sie erreicht wird, ist nicht bewiesen. -/
def monateObergrenze (n : Nat) : Nat := 366 * (n / 12) + monateObergrenzeRest (n % 12)

/-- Die Schranken für weniger als zwölf Monate (Hilfssatz zu `monate_laenge`). Der Beweis geht alle Paare aus Monat des
    Beginns und Zahl der Monate durch, jeweils mit und ohne Schaltjahr im Beginn- und im Folgejahr. -/
theorem monate_laenge_unter_zwoelf (d : Datum) (n : Nat) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
    (hn : n < 12) :
    toTag d + monateUntergrenzeRest n ≤ toTag (plusMonate d n) ∧
    toTag (plusMonate d n) ≤ toTag d + monateObergrenzeRest n := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h1600
  have hs := tageVorJahr_succ j h1600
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
    Datum `d` ab 1600 und jede Zahl `n` von Monaten liegt das rechnerische Ende `plusMonate d n` (Klemmregel, siehe
    `monatsfrist_laenge`; vor der Verschiebung über freie Tage) mindestens `monateUntergrenze n` und höchstens
    `monateObergrenze n` Tage nach `d`: zwei Monate 59 bis 62 Tage, drei Monate 89 bis 92, sechs Monate 181 bis 184,
    18 Monate 546 bis 550. Für `n = 1` und `n = 12` sind das die Schranken von `monatsfrist_laenge` und
    `jahresfrist_laenge`. Erreicht werden die Schranken für `n` bis 24 (untere) bzw. bis 23 (obere), siehe
    `monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`; für 24 Monate scharf: `zwei_jahre_laenge`. -/
theorem monate_laenge (d : Datum) (n : Nat) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    toTag d + monateUntergrenze n ≤ toTag (plusMonate d n) ∧
    toTag (plusMonate d n) ≤ toTag d + monateObergrenze n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 12
    · have h := monate_laenge_unter_zwoelf d n hd h1600 hn
      simp only [monateUntergrenze, monateObergrenze, Nat.div_eq_of_lt hn, Nat.mod_eq_of_lt hn]
      omega
    · have h := ih (n - 12) (by omega)
      have hz := plusMonate_zwoelf_mehr d (n - 12) hd h1600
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
    `monateObergrenze 24` sagt 732): Für jedes gültige Datum `d` ab 1600 liegt `plusMonate d 24` (rechnerisches Ende,
    Klemmregel) mindestens 730 und höchstens 731 Tage nach `d`, weil Schaltjahre mindestens vier Jahre auseinander
    liegen (`schaltjahre_abstand`) und die Frist daher höchstens einen 29. Februar umfasst. Beide Grenzen werden
    erreicht (`zwei_jahre_grenzen`). -/
theorem zwei_jahre_laenge (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    toTag d + 730 ≤ toTag (plusMonate d 24) ∧ toTag (plusMonate d 24) ≤ toTag d + 731 := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h1600
  have hs1 := tageVorJahr_succ j h1600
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

/-! ## Randfälle -/

-- Monats- und Jahresenden, Schalttage, Jahrhundertjahr 2100
example : toTag ⟨1600, 1, 1⟩ = 0 ∧ toTag ⟨1600, 12, 31⟩ = 365 ∧ toTag ⟨1601, 1, 1⟩ = 366 ∧
    toTag ⟨2000, 1, 1⟩ = 146097 := by decide
example : toTag ⟨2028, 3, 1⟩ = toTag ⟨2028, 2, 29⟩ + 1 ∧ toTag ⟨2027, 3, 1⟩ = toTag ⟨2027, 2, 28⟩ + 1 ∧
    toTag ⟨2100, 3, 1⟩ = toTag ⟨2100, 2, 28⟩ + 1 ∧ toTag ⟨2400, 3, 1⟩ = toTag ⟨2400, 2, 29⟩ + 1 := by decide
example : wochentag ⟨2026, 12, 4⟩ = 4 ∧ wochentag ⟨2000, 1, 1⟩ = 5 ∧ wochentag ⟨1600, 1, 1⟩ = 5 := by decide

-- Daten vor 2000: Jahreswechsel 1999/2000, der 1. Mai 1960 ist ein Sonntag, 1900 war kein Schaltjahr
example : plusTage ⟨1999, 12, 31⟩ 1 = ⟨2000, 1, 1⟩ ∧ wochentag ⟨1960, 5, 1⟩ = 6 ∧
    (⟨1900, 2, 29⟩ : Datum).gueltig = false ∧ plusTage ⟨1900, 2, 28⟩ 1 = ⟨1900, 3, 1⟩ := by decide +kernel

-- Umkehrung `ofTag`, Folge- und Vortag, Monatsfristen mit Klemmregel (31. Jänner plus ein Monat,
-- 29. Februar plus 12 Monate, 28. Februar 2100 plus ein Tag); Kernel-`decide`, nur wenige Fälle
example : ofTag 0 = ⟨1600, 1, 1⟩ ∧ ofTag 59 = ⟨1600, 2, 29⟩ ∧ ofTag 60 = ⟨1600, 3, 1⟩ ∧ ofTag 146097 = ⟨2000, 1, 1⟩ ∧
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
