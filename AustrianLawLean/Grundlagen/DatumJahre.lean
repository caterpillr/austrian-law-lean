import AustrianLawLean.Grundlagen.Datum

/-!
# Datum: scharfe Schranken für Fristen von `k` vollen Jahren

Dieses Modul enthält keine Gesetzeszitate. Es baut auf dem reinen Kalendermodul `Grundlagen/Datum.lean` auf
(AP 202, Issues #737, #772) und steht bewusst in einer eigenen Datei: eine Änderung an `Datum.lean` würde über
2 700 Module neu bauen lassen. `Datum.lean` beweist die Länge einer Frist von einem Jahr (`jahresfrist_laenge`),
von zwei Jahren (`zwei_jahre_laenge`) und von `n` Monaten (`monate_laenge`); für mehr als zwei Jahre ist die untere
Schranke dort nicht als scharf bewiesen, die obere schon bei 24 Monaten nicht (dort steht: 366 Tage je Jahr, obwohl
Schaltjahre mindestens vier Jahre auseinander liegen). Dieses Modul schließt die Lücke für volle Jahre bis 103; die
für jedes `k` scharfen Schranken stehen in `Grundlagen/DatumJahreUntergrenze.lean` (`jahre_untergrenze_scharf`) und
`Grundlagen/DatumJahreObergrenze.lean` (`jahre_obergrenze_scharf`).

## Befunde

* **Frist von `k` Jahren, scharf (`jahre_laenge`):** Für jedes gültige Datum `d` ab 2000 und jedes `k` bis 103 liegt das
  rechnerische Ende `plusJahre d k` (derselbe Tag im Jahr `k` später, der 29. Februar wird im Nichtschaltjahr zum
  28. Februar) mindestens `jahreUntergrenze k` und höchstens `jahreObergrenze k` Tage nach `d`. Dabei ist
  `jahreUntergrenze k = 365 · k + (k - 4) / 4` und `jahreObergrenze k = 365 · k + (k + 3) / 4` (ganzzahlige Division;
  `(k - 4) / 4` ist für `k < 8` null). Zwei Jahre 730 bis 731 Tage, drei Jahre 1 095 bis 1 096, vier Jahre 1 460 bis 1 461
  (`vier_jahre_laenge`), fünf Jahre 1 825 bis 1 827, zehn Jahre 3 651 bis 3 653, hundert Jahre 36 524 bis 36 525. Die obere
  Schranke zählt höchstens `⌈k / 4⌉` Schalttage (so viele Schaltjahre liegen unter `k` aufeinanderfolgenden Jahren), und sie
  gilt für jedes `k` (`jahre_obergrenze`). Die untere zählt `⌊k / 4⌋ - 1` Schalttage (ab `k = 4`, darunter keinen): Unter `k`
  aufeinanderfolgenden Jahren sind mindestens `⌊k / 4⌋` durch 4 teilbar, und ein Jahrhundertjahr ohne Schalttag (2100) nimmt
  einen davon weg. Zwei solche Jahrhundertjahre (2100 und 2200) brauchen mindestens 101 Jahre, und bis 103 Jahre
  liegen dann mindestens `⌊k / 4⌋ + 1` durch 4 teilbare Jahre in der Frist, so dass der eine Abzug reicht; bei 104 Jahren
  (1. 3. 2096 bis 1. 3. 2200: 26 durch 4 teilbare Jahre, davon 2100 und 2200 ohne Schalttag, also 24 Schalttage statt 25) reicht er
  nicht mehr.
* **Bewiesen für `k` bis 103 statt 100:** Der Beweis geht über die Zahl der Schaltjahre `schaltjahreBis` (ein Zyklus von 400
  Jahren, Kernel-`decide`) und trägt bis 103. Dass zwei Jahrhundertjahre in der Frist liegen, bricht die untere Schranke noch nicht
  (`jahre_beispiel_zwei_jahrhunderte`: 1. 3. 2097 bis 1. 3. 2200, 103 Jahre, und 28. 2. 2100 bis 28. 2. 2201, 101 Jahre, erreichen
  `jahreUntergrenze` genau); erst bei 104 Jahren (`jahre_untergrenze_104`, `jahre_untergrenze_ab_104`).
* **Beide Schranken werden erreicht (`jahre_schranken_erreicht`):** für jedes `k` bis 103 bei einem Beginn am Ersten des
  Jänners oder Märzes eines Jahres 2000 bis 2399 (die obere für `k` gleich 101, 102 und 103 erst ab dem Jahr 2303, 2302 und 2301).
  Die Beispiele (`jahre_beispiel_zwei`, `jahre_beispiel_drei`,
  `jahre_beispiel_vier`, `jahre_beispiel_fuenf`, `jahre_beispiel_acht`, `jahre_beispiel_zehn`, `jahre_beispiel_hundert`)
  zeigen für `k` gleich 2, 3, 4, 5, 8, 10 und 100 je einen Beginn mit Ende und Länge an der unteren und an der oberen
  Schranke und dass die Schranke um eins schärfer nicht gilt.
* **Beginn am 29. Februar (`jahre_beispiel_schalttag`, `jahre_beispiel_schalttag_jahrhundert`):** Im Nichtschaltjahr endet die
  Frist am 28. Februar (29. 2. 2024 plus 2 Jahre ist der 28. 2. 2026, 730 Tage), im Schaltjahr am 29. Februar (plus 4 und
  plus 8 Jahre: 1 461 und 2 922 Tage, die obere Schranke). Der 29. 2. 2096 plus 4 Jahre ist der 28. 2. 2100 (das Jahr 2100 ist
  kein Schaltjahr), 1 460 Tage, die untere Schranke.
* **Grenze der unteren Schranke (`jahre_untergrenze_104`, `jahre_untergrenze_ab_104`, `jahre_untergrenze_400`):** Ab 104 Jahren gilt
  die untere Schranke nicht mehr: Vom 1. 3. 2096 zum 1. 3. 2200 sind es 37 984 Tage, die Formel verlangt 37 985. Das gilt für jedes `k`
  von 104 bis 999 (bewiesen, Beginn am 1. März eines Jahres 2000 bis 2099; darüber trägt die Periode von 400 Jahren, die Formel wächst
  je 400 Jahre um drei Tage mehr als die wahre Länge; die für jedes `k` scharfe Schranke steht in `Grundlagen/DatumJahreUntergrenze.lean`). Bei 400 Jahren sind es 146 097 Tage, die Formel sagt
  146 099.
* **Jahre mehr, auch mit Klemmung (`plusMonate_jahre_mehr`, `plusMonate_vier_jahre_grenzen`):** Für jedes `n` endet
  `plusMonate d (n + 12 * k)` mindestens `jahreUntergrenze k` (für `k` bis 103) und höchstens `jahreObergrenze k` Tage nach
  `plusMonate d n`. Das ist der 4-Jahres-Schritt (`k = 4`, 1 460 bis 1 461 Tage) und gilt auch dort, wo die Klemmregel im
  Ausgangs- und im Zielmonat verschieden greift (29. 1. 2092 und 29. 1. 2100 als Beginn). Bewiesen über `jahre_kern`, das
  die Klemmung des Beginns mitführt (eine Frist von Jahren, die an einem geklemmten Ausgangsdatum beginnt).
* **Frist von `n` Monaten, obere Schranke scharf (`monate_obergrenze_scharf`):** Mit `n = 12 · q + r` ist die Länge höchstens
  `monateObergrenzeScharf n = 365 · q + (q + 3) / 4 + monateObergrenzeRest r`, für jedes gültige Datum ab 2000 und jedes `n`.
  Das ist ab 24 Monaten schärfer als `monateObergrenze` aus `Datum.lean` (24 Monate 731 statt 732 Tage, 48 Monate 1 461 statt
  1 464, 168 Monate 5 114 statt 5 124; `monate_beispiel_scharf`, `monateObergrenzeScharf_le`, `monateObergrenzeScharf_lt`) und gleich
  darunter (`monateObergrenzeScharf_eq`). Sie wird für jedes `n` bis 240 erreicht
  (`monate_obergrenze_scharf_erreicht`, Beginn am Ersten eines Monats 2024 bis 2028), ist dort also die kleinste mögliche.

## Nicht modelliert

* `n` Monate mit `n` nicht durch 12 teilbar, untere Schranke: `monateUntergrenze` aus `Datum.lean` bleibt, scharf (erreicht)
  bis 84 Monate; ab 85 Monaten (sieben Jahre und ein Monat) liegt das Minimum nach der Python-Rechnung (Beginntage 2000
  bis 2599) darüber (bei 85 Monaten um einen Tag, 2 584 statt 2 583; ab 133 Monaten um zwei und mehr, bis 240 Monate um höchstens vier),
  nicht bewiesen (für Vielfache von 12 liefert `jahreUntergrenze` die scharfe Schranke). Klemmung am Monatsende und Lage des 29. Februars wirken zusammen.
* Die obere Schranke `jahreObergrenze` ist für `k` über 103 richtig, hier aber nicht als scharf bewiesen (bis 196 scharf, die für jedes `k`
  scharfe Schranke steht in `Grundlagen/DatumJahreObergrenze.lean`); die untere gilt dort nicht (scharf in `Grundlagen/DatumJahreUntergrenze.lean`).
* Frist mit Verschiebung über freie Tage (`AVG/Fristen.lean`); Jahre vor 2000.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fristen von vollen Jahren (reines Kalendermodul, keine Norm; Ergänzung zu `Grundlagen/Datum.lean`) | `jahre_laenge`, `jahre_obergrenze`, `vier_jahre_laenge`, `plusMonate_jahre_mehr`, `jahre_schranken_erreicht`, `jahre_beispiel_zwei_jahrhunderte`, `jahre_untergrenze_104`, `jahre_untergrenze_ab_104`, `monate_obergrenze_scharf`, `monate_obergrenze_scharf_erreicht`, `monateObergrenzeScharf_lt`, `plusMonate_vier_jahre_grenzen`

namespace AustrianLawLean.Grundlagen
namespace Datum

/-! ## Schaltjahre zählen -/

/-- Zahl der Schaltjahre von 2000 (einschließlich) bis `2000 + y` (ausschließlich). Das ist der Schaltjahr-Anteil von
    `tageVorJahr` (`tageVorJahr_eq`). -/
def schaltjahreBis (y : Nat) : Nat := (y + 3) / 4 - (y + 99) / 100 + (y + 399) / 400

/-- `tageVorJahr` als 365 Tage je Jahr plus die Schalttage (`schaltjahreBis`). -/
theorem tageVorJahr_eq (y : Nat) : tageVorJahr (2000 + y) = 365 * y + schaltjahreBis y := by
  simp only [tageVorJahr, schaltjahreBis, Nat.add_sub_cancel_left]
  omega

/-- Die Schaltjahrregel als Rechnung mit Rest (für `omega`). -/
theorem schaltjahr_iff (x : Nat) :
    schaltjahr x = true ↔ ((x % 4 = 0 ∧ x % 100 ≠ 0) ∨ x % 400 = 0) := by
  simp only [schaltjahr, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq]

/-- Ein Jahr weiter zählt `schaltjahreBis` genau dann eins mehr, wenn das Jahr `2000 + y` ein Schaltjahr ist. -/
theorem schaltjahreBis_succ (y : Nat) :
    schaltjahreBis (y + 1) = schaltjahreBis y + (if schaltjahr (2000 + y) then 1 else 0) := by
  simp only [schaltjahreBis]
  by_cases a : schaltjahr (2000 + y) = true
  · have h := (schaltjahr_iff _).1 a
    simp only [a, ↓reduceIte]
    omega
  · have h : ¬ ((((2000 + y) % 4 = 0 ∧ (2000 + y) % 100 ≠ 0) ∨ (2000 + y) % 400 = 0)) :=
      fun hh => a ((schaltjahr_iff _).2 hh)
    simp only [a, Bool.false_eq_true, ↓reduceIte]
    omega

/-- Alle 400 Jahre wiederholen sich die Schaltjahre: 97 je 400 Jahre. -/
theorem schaltjahreBis_periodisch (q r : Nat) :
    schaltjahreBis (400 * q + r) = 97 * q + schaltjahreBis r := by
  simp only [schaltjahreBis]; omega

/-- `schaltjahreBis` ist monoton. -/
theorem schaltjahreBis_mono (y k : Nat) : schaltjahreBis y ≤ schaltjahreBis (y + k) := by
  simp only [schaltjahreBis]; omega

/-- Obere Schranke für die Zahl der Schaltjahre unter `k` aufeinanderfolgenden Jahren: höchstens `⌈k / 4⌉`, für jedes `k`
    (das Jahrhundertjahr zählt nie mehr, als es abzieht). -/
theorem schaltjahre_oben (y k : Nat) : schaltjahreBis (y + k) ≤ schaltjahreBis y + (k + 3) / 4 := by
  simp only [schaltjahreBis]; omega

/-- Untere und obere Schranke für `k` bis 103 Jahre, für Beginn im Jahr `2000 + r` mit `r < 400` (Kernel-Rechnung über die
    400 · 104 Fälle, das ist ein ganzer Zyklus der Schaltjahrregel). -/
theorem schaltjahre_klein : ∀ r < 400, ∀ k ≤ 103,
    (k - 4) / 4 ≤ schaltjahreBis (r + k) - schaltjahreBis r ∧
    schaltjahreBis (r + k) - schaltjahreBis r ≤ (k + 3) / 4 := by
  decide +kernel

/-- Unter `k` aufeinanderfolgenden Jahren gibt es für jedes `k` höchstens `⌈k / 4⌉` Schaltjahre, für `k` bis 103 mindestens
    `(k - 4) / 4` (die Periode 400 führt auf `schaltjahre_klein` zurück). -/
theorem schaltjahre_zwischen (y k : Nat) (hk : k ≤ 103) :
    (k - 4) / 4 + schaltjahreBis y ≤ schaltjahreBis (y + k) := by
  have h := schaltjahre_klein (y % 400) (Nat.mod_lt _ (by omega)) k hk
  have h1 := schaltjahreBis_periodisch (y / 400) (y % 400)
  have h2 := schaltjahreBis_periodisch (y / 400) (y % 400 + k)
  have h3 := schaltjahreBis_mono (y % 400) k
  rw [show 400 * (y / 400) + y % 400 = y by omega] at h1
  rw [show 400 * (y / 400) + (y % 400 + k) = y + k by omega] at h2
  omega

/-! ## Der Kern: `k` Jahre weiter im selben Monat, mit Klemmung -/

/-- Schranken für `k` Jahre weiter im selben Monat, mit Klemmung in beiden Jahren (Jahr `j` ab 2000, Monat `m`, Tag `t`;
    der Tag wird im Monat des Zieljahres auf dessen Länge geklemmt, der Beginn ebenso). Das ist `jahr_weiter` aus `Datum.lean`
    für `k` Jahre statt eines Jahres, und es braucht nicht, dass der Beginn selbst gültig ist (so lässt es sich auf das
    Ergebnis von `plusMonate` anwenden): untere Schranke `365 · k + (k − 4) / 4` für `k` bis 103, obere
    `365 · k + (k + 3) / 4` für jedes `k`. -/
theorem jahre_kern (j m t k : Nat) (hj : 2000 ≤ j) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (ht : 1 ≤ t) :
    (k ≤ 103 → toTag ⟨j, m, min t (tageImMonat j m)⟩ + 365 * k + (k - 4) / 4 ≤
      toTag ⟨j + k, m, min t (tageImMonat (j + k) m)⟩) ∧
    toTag ⟨j + k, m, min t (tageImMonat (j + k) m)⟩ ≤
      toTag ⟨j, m, min t (tageImMonat j m)⟩ + 365 * k + (k + 3) / 4 := by
  obtain ⟨y, rfl⟩ : ∃ y, j = 2000 + y := ⟨j - 2000, by omega⟩
  rw [show 2000 + y + k = 2000 + (y + k) by omega]
  simp only [toTag, tageVorJahr_eq]
  have e0 := schaltjahre_oben y k
  have e1 := schaltjahre_oben (y + 1) k
  have e0u := fun hk => schaltjahre_zwischen y k hk
  have e1u := fun hk => schaltjahre_zwischen (y + 1) k hk
  have s0 := schaltjahreBis_succ y
  have s1 := schaltjahreBis_succ (y + k)
  rw [show y + k + 1 = y + 1 + k by omega] at s1
  have hm := tageImMonat_pos (2000 + y) m hm1 hm2
  have hm' := tageImMonat_pos (2000 + (y + k)) m hm1 hm2
  by_cases h3m : 3 ≤ m
  · rw [← tageImMonat_nicht_februar (2000 + y) (2000 + (y + k)) m (by omega)]
    simp only [tageVorMonat]
    by_cases a : schaltjahr (2000 + y) = true <;> by_cases b : schaltjahr (2000 + (y + k)) = true <;>
      simp [a, b, h3m] at s0 s1 ⊢ <;> omega
  · obtain rfl | rfl : m = 1 ∨ m = 2 := by omega
    · simp [tageImMonat, tageVorMonat]
      omega
    · simp only [tageImMonat, tageVorMonat]
      by_cases a : schaltjahr (2000 + y) = true <;> by_cases b : schaltjahr (2000 + (y + k)) = true <;>
        simp [a, b] at s0 s1 ⊢ <;> omega

/-! ## Schranken für Jahre -/

/-- Untere Schranke in Tagen für eine Frist von `k` vollen Jahren: 365 Tage je Jahr und für `k ≥ 8` ein Schalttag je vier
    weitere Jahre (`(k - 4) / 4`, vier Jahre 1 460, hundert Jahre 36 524). Gilt für `k` bis 103 (`jahre_laenge`), scharf
    (`jahre_schranken_erreicht`). -/
def jahreUntergrenze (k : Nat) : Nat := 365 * k + (k - 4) / 4

/-- Obere Schranke in Tagen für eine Frist von `k` vollen Jahren: 365 Tage je Jahr und ein Schalttag je angefangene vier
    Jahre (`(k + 3) / 4`, vier Jahre 1 461, fünf Jahre 1 827, hundert Jahre 36 525). Gilt für jedes `k`
    (`jahre_obergrenze`), scharf bis 103 (`jahre_schranken_erreicht`). -/
def jahreObergrenze (k : Nat) : Nat := 365 * k + (k + 3) / 4

/-- Null Monate mehr ändern ein gültiges Datum nicht. -/
theorem plusMonate_null (d : Datum) (hd : d.gueltig = true) : plusMonate d 0 = d := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  obtain ⟨j, m, t⟩ := d
  simp only at h1 h2 h3 h4
  simp only [plusMonate, Nat.add_zero, show (m - 1) / 12 = 0 by omega, show (m - 1) % 12 + 1 = m by omega,
    Nat.min_eq_left h4]

/-- **`k` Jahre mehr sind `jahreUntergrenze k` bis `jahreObergrenze k` Tage mehr, auch nach der Klemmregel.** Für jedes
    gültige Datum `d` ab 2000 und jedes `n` endet `plusMonate d (n + 12 * k)` rechnerisch mindestens
    `jahreUntergrenze k` (für `k` bis 103) und höchstens `jahreObergrenze k` Tage nach `plusMonate d n`. Für `k = 1`
    ist das `plusMonate_zwoelf_mehr`. Ein Schritt von vier Jahren (`k = 4`) ist 1 460 bis 1 461 Tage, auch wenn die Klemmregel
    im Ausgangs- und im Zielmonat verschieden greift (Beginn 29. Jänner 2092, `n = 49`: der 29. Februar 2096 und der
    28. Februar 2100, 1 460 Tage; Beginn 29. Jänner 2100, `n = 1`: der 28. Februar 2100 und der 29. Februar 2104, 1 461 Tage,
    `plusMonate_vier_jahre_grenzen`). -/
theorem plusMonate_jahre_mehr (d : Datum) (n k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (k ≤ 103 → toTag (plusMonate d n) + jahreUntergrenze k ≤ toTag (plusMonate d (n + 12 * k))) ∧
    toTag (plusMonate d (n + 12 * k)) ≤ toTag (plusMonate d n) + jahreObergrenze k := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have hp : plusMonate ⟨j, m, t⟩ (n + 12 * k) =
      ⟨j + (m - 1 + n) / 12 + k, (m - 1 + n) % 12 + 1,
        min t (tageImMonat (j + (m - 1 + n) / 12 + k) ((m - 1 + n) % 12 + 1))⟩ := by
    simp only [plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show j + (m - 1 + (n + 12 * k)) / 12 = j + (m - 1 + n) / 12 + k by omega,
      show (m - 1 + (n + 12 * k)) % 12 + 1 = (m - 1 + n) % 12 + 1 by omega]
  have h0 : plusMonate ⟨j, m, t⟩ n =
      ⟨j + (m - 1 + n) / 12, (m - 1 + n) % 12 + 1,
        min t (tageImMonat (j + (m - 1 + n) / 12) ((m - 1 + n) % 12 + 1))⟩ := by
    simp only [plusMonate]
  rw [hp, h0]
  have := jahre_kern (j + (m - 1 + n) / 12) ((m - 1 + n) % 12 + 1) t k (by omega) (by omega) (by omega) h3
  simp only [jahreUntergrenze, jahreObergrenze]
  omega

/-- **Eine Frist von `k` vollen Jahren ist `jahreUntergrenze k` bis `jahreObergrenze k` Tage lang, scharf für `k` bis 103.**
    Für jedes gültige Datum `d` ab 2000 und jedes `k` bis 103 liegt `plusJahre d k` (derselbe Tag im Jahr `k` später, der
    29. Februar im Nichtschaltjahr als 28. Februar) mindestens `365 · k + (k − 4) / 4` und höchstens `365 · k + (k + 3) / 4`
    Tage nach `d`: zwei Jahre 730 bis 731, vier Jahre 1 460 bis 1 461, fünf Jahre 1 825 bis 1 827, zehn Jahre 3 651 bis
    3 653, hundert Jahre 36 524 bis 36 525. Für `k = 1` ist das `jahresfrist_laenge`, für `k = 2` `zwei_jahre_laenge`.
    Beide Schranken werden für jedes `k` bis 103 erreicht (`jahre_schranken_erreicht`); ab 104 gilt die untere nicht mehr
    (`jahre_untergrenze_104`: ein Beginn knapp nach dem Schalttag 2096 und die Jahrhundertjahre 2100 und 2200 ohne Schalttag). -/
theorem jahre_laenge (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (hk : k ≤ 103) :
    toTag d + jahreUntergrenze k ≤ toTag (plusJahre d k) ∧
    toTag (plusJahre d k) ≤ toTag d + jahreObergrenze k := by
  have h := plusMonate_jahre_mehr d 0 k hd h2000
  rw [plusMonate_null d hd, Nat.zero_add] at h
  exact ⟨h.1 hk, h.2⟩

/-- Die obere Schranke gilt für jedes `k` (nicht nur bis 103): höchstens `⌈k / 4⌉` Schalttage. -/
theorem jahre_obergrenze (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusJahre d k) ≤ toTag d + jahreObergrenze k := by
  have h := plusMonate_jahre_mehr d 0 k hd h2000
  rw [plusMonate_null d hd, Nat.zero_add] at h
  exact h.2

/-- Vier Jahre (`k = 4`) sind 1 460 bis 1 461 Tage. -/
theorem vier_jahre_laenge (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 1460 ≤ toTag (plusJahre d 4) ∧ toTag (plusJahre d 4) ≤ toTag d + 1461 := by
  have h := jahre_laenge d 4 hd h2000 (by omega)
  simp only [jahreUntergrenze, jahreObergrenze] at h
  omega

/-! ## Monate: obere Schranke mit Jahren und Rest -/

/-- Obere Schranke in Tagen für eine Frist von `n` Monaten, mit `n = 12 · q + r` und `r < 12`:
    `365 · q + (q + 3) / 4 + monateObergrenzeRest r` (die Schalttage der vollen Jahre wie bei `jahreObergrenze`, dazu die
    längste Frist von `r` Monaten). Vier Jahre 1 461 Tage statt `monateObergrenze` 1 464, 14 Jahre 5 114 statt 5 124.
    Scharf für `n` bis 240 (`monate_obergrenze_scharf_erreicht`). -/
def monateObergrenzeScharf (n : Nat) : Nat :=
  365 * (n / 12) + (n / 12 + 3) / 4 + monateObergrenzeRest (n % 12)

/-- Die scharfe Schranke ist nie größer als `monateObergrenze` (ab 24 Monaten ist sie kleiner, `monateObergrenzeScharf_lt`). -/
theorem monateObergrenzeScharf_le (n : Nat) : monateObergrenzeScharf n ≤ monateObergrenze n := by
  simp only [monateObergrenzeScharf, monateObergrenze]
  omega

/-- Unter 24 Monaten ist die scharfe Schranke gleich `monateObergrenze` (bis 23 Monate ist diese scharf, `monate_obergrenze_erreicht`). -/
theorem monateObergrenzeScharf_eq (n : Nat) (h : n < 24) : monateObergrenzeScharf n = monateObergrenze n := by
  simp only [monateObergrenzeScharf, monateObergrenze]
  omega

/-- Ab 24 Monaten ist die scharfe Schranke kleiner als `monateObergrenze` (24 Monate 731 statt 732 Tage): `monateObergrenze` zählt
    für jedes volle Jahr einen Schalttag, die scharfe Schranke nur für jedes vierte angefangene. -/
theorem monateObergrenzeScharf_lt (n : Nat) (h : 24 ≤ n) : monateObergrenzeScharf n < monateObergrenze n := by
  simp only [monateObergrenzeScharf, monateObergrenze]
  omega

/-- **Obere Schranke für `n` Monate, scharf in den Jahren.** Für jedes gültige Datum `d` ab 2000 und jedes `n` endet
    `plusMonate d n` rechnerisch höchstens `monateObergrenzeScharf n` Tage nach `d`. Gegenüber `monate_laenge` zählt die
    Frist die Schalttage der vollen Jahre mit `⌈q / 4⌉` statt mit `q`. Beweis: erst die `r` Monate
    (`monate_laenge_unter_zwoelf`), dann `q` Jahre weiter (`plusMonate_jahre_mehr`, das die Klemmregel mitführt). -/
theorem monate_obergrenze_scharf (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusMonate d n) ≤ toTag d + monateObergrenzeScharf n := by
  have h1 := monate_laenge_unter_zwoelf d (n % 12) hd h2000 (Nat.mod_lt _ (by omega))
  have h2 := (plusMonate_jahre_mehr d (n % 12) (n / 12) hd h2000).2
  rw [show n % 12 + 12 * (n / 12) = n by omega] at h2
  simp only [monateObergrenzeScharf, jahreObergrenze] at h2 ⊢
  omega

/-- **Die scharfe obere Schranke wird für jedes `n` bis 240 erreicht** (Beginn am Ersten eines Monats, Jänner 2024 bis
    Dezember 2028; Kernel-`decide`). Zusammen mit `monate_obergrenze_scharf` heißt das: für diese `n` ist sie die kleinste
    mögliche Schranke. -/
theorem monate_obergrenze_scharf_erreicht :
    ∀ n, n < 241 → ((List.range 60).any fun i =>
      toTag (plusMonate ⟨2024 + i / 12, i % 12 + 1, 1⟩ n) ==
        toTag ⟨2024 + i / 12, i % 12 + 1, 1⟩ + monateObergrenzeScharf n) = true := by
  decide +kernel

/-! ## Beispiele und Randfälle -/

/-- **Beide Schranken von `jahre_laenge` werden für jedes `k` bis 103 erreicht**, die untere bei einem Beginn am 1. Jänner
    (oder 1. März) eines Jahres 2000 bis 2399, die obere ebenso (Kernel-`decide`; für `k` gleich 101, 102 und 103 liegt der
    früheste Beginn für die obere Schranke im Jahr 2303, 2302 und 2301, weil die Frist dort das Schaltjahr 2400 und kein
    Jahrhundertjahr ohne Schalttag enthält). «Erreicht» heißt hier nur: ein Beginn hat genau diese Länge. Die kleinste (größte)
    mögliche Länge ist es erst zusammen mit `jahre_laenge` (`k` bis 103); bei `k = 104` kommt die Länge `jahreUntergrenze 104`
    ebenfalls vor (`jahre_untergrenze_104`), ist aber nicht mehr die kleinste. -/
theorem jahre_schranken_erreicht :
    ∀ k, k ≤ 103 →
      ((List.range 800).any fun i =>
        toTag (plusJahre ⟨2000 + i / 2, if i % 2 == 0 then 1 else 3, 1⟩ k) ==
          toTag ⟨2000 + i / 2, if i % 2 == 0 then 1 else 3, 1⟩ + jahreUntergrenze k) = true ∧
      ((List.range 800).any fun i =>
        toTag (plusJahre ⟨2000 + i / 2, if i % 2 == 0 then 1 else 3, 1⟩ k) ==
          toTag ⟨2000 + i / 2, if i % 2 == 0 then 1 else 3, 1⟩ + jahreObergrenze k) = true := by
  decide +kernel

/-- Beispiel zu `jahre_laenge` für 2 Jahre: Von 1. 1. 2025 bis 1. 1. 2027 sind es 730 Tage (die untere Schranke
    `jahreUntergrenze 2`), von 1. 3. 2026 bis 1. 3. 2028 sind es 731 Tage (die obere Schranke `jahreObergrenze 2`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_zwei :
    plusJahre ⟨2025, 1, 1⟩ 2 = ⟨2027, 1, 1⟩ ∧ toTag (plusJahre ⟨2025, 1, 1⟩ 2) = toTag ⟨2025, 1, 1⟩ + 730 ∧
    plusJahre ⟨2026, 3, 1⟩ 2 = ⟨2028, 3, 1⟩ ∧ toTag (plusJahre ⟨2026, 3, 1⟩ 2) = toTag ⟨2026, 3, 1⟩ + 731 ∧
    jahreUntergrenze 2 = 730 ∧ jahreObergrenze 2 = 731 ∧
    ¬ (toTag ⟨2025, 1, 1⟩ + 730 + 1 ≤ toTag (plusJahre ⟨2025, 1, 1⟩ 2)) ∧
    ¬ (toTag (plusJahre ⟨2026, 3, 1⟩ 2) + 1 ≤ toTag ⟨2026, 3, 1⟩ + 731) := by
  decide

/-- Beispiel zu `jahre_laenge` für 3 Jahre: Von 1. 1. 2025 bis 1. 1. 2028 sind es 1095 Tage (die untere Schranke
    `jahreUntergrenze 3`), von 1. 3. 2025 bis 1. 3. 2028 sind es 1096 Tage (die obere Schranke `jahreObergrenze 3`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_drei :
    plusJahre ⟨2025, 1, 1⟩ 3 = ⟨2028, 1, 1⟩ ∧ toTag (plusJahre ⟨2025, 1, 1⟩ 3) = toTag ⟨2025, 1, 1⟩ + 1095 ∧
    plusJahre ⟨2025, 3, 1⟩ 3 = ⟨2028, 3, 1⟩ ∧ toTag (plusJahre ⟨2025, 3, 1⟩ 3) = toTag ⟨2025, 3, 1⟩ + 1096 ∧
    jahreUntergrenze 3 = 1095 ∧ jahreObergrenze 3 = 1096 ∧
    ¬ (toTag ⟨2025, 1, 1⟩ + 1095 + 1 ≤ toTag (plusJahre ⟨2025, 1, 1⟩ 3)) ∧
    ¬ (toTag (plusJahre ⟨2025, 3, 1⟩ 3) + 1 ≤ toTag ⟨2025, 3, 1⟩ + 1096) := by
  decide

/-- Beispiel zu `jahre_laenge` für 4 Jahre: Von 1. 3. 2096 bis 1. 3. 2100 sind es 1460 Tage (die untere Schranke
    `jahreUntergrenze 4`), von 1. 1. 2025 bis 1. 1. 2029 sind es 1461 Tage (die obere Schranke `jahreObergrenze 4`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_vier :
    plusJahre ⟨2096, 3, 1⟩ 4 = ⟨2100, 3, 1⟩ ∧ toTag (plusJahre ⟨2096, 3, 1⟩ 4) = toTag ⟨2096, 3, 1⟩ + 1460 ∧
    plusJahre ⟨2025, 1, 1⟩ 4 = ⟨2029, 1, 1⟩ ∧ toTag (plusJahre ⟨2025, 1, 1⟩ 4) = toTag ⟨2025, 1, 1⟩ + 1461 ∧
    jahreUntergrenze 4 = 1460 ∧ jahreObergrenze 4 = 1461 ∧
    ¬ (toTag ⟨2096, 3, 1⟩ + 1460 + 1 ≤ toTag (plusJahre ⟨2096, 3, 1⟩ 4)) ∧
    ¬ (toTag (plusJahre ⟨2025, 1, 1⟩ 4) + 1 ≤ toTag ⟨2025, 1, 1⟩ + 1461) := by
  decide

/-- Beispiel zu `jahre_laenge` für 5 Jahre: Von 1. 3. 2096 bis 1. 3. 2101 sind es 1825 Tage (die untere Schranke
    `jahreUntergrenze 5`), von 1. 3. 2027 bis 1. 3. 2032 sind es 1827 Tage (die obere Schranke `jahreObergrenze 5`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_fuenf :
    plusJahre ⟨2096, 3, 1⟩ 5 = ⟨2101, 3, 1⟩ ∧ toTag (plusJahre ⟨2096, 3, 1⟩ 5) = toTag ⟨2096, 3, 1⟩ + 1825 ∧
    plusJahre ⟨2027, 3, 1⟩ 5 = ⟨2032, 3, 1⟩ ∧ toTag (plusJahre ⟨2027, 3, 1⟩ 5) = toTag ⟨2027, 3, 1⟩ + 1827 ∧
    jahreUntergrenze 5 = 1825 ∧ jahreObergrenze 5 = 1827 ∧
    ¬ (toTag ⟨2096, 3, 1⟩ + 1825 + 1 ≤ toTag (plusJahre ⟨2096, 3, 1⟩ 5)) ∧
    ¬ (toTag (plusJahre ⟨2027, 3, 1⟩ 5) + 1 ≤ toTag ⟨2027, 3, 1⟩ + 1827) := by
  decide

/-- Beispiel zu `jahre_laenge` für 8 Jahre: Von 1. 3. 2092 bis 1. 3. 2100 sind es 2921 Tage (die untere Schranke
    `jahreUntergrenze 8`), von 1. 1. 2025 bis 1. 1. 2033 sind es 2922 Tage (die obere Schranke `jahreObergrenze 8`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_acht :
    plusJahre ⟨2092, 3, 1⟩ 8 = ⟨2100, 3, 1⟩ ∧ toTag (plusJahre ⟨2092, 3, 1⟩ 8) = toTag ⟨2092, 3, 1⟩ + 2921 ∧
    plusJahre ⟨2025, 1, 1⟩ 8 = ⟨2033, 1, 1⟩ ∧ toTag (plusJahre ⟨2025, 1, 1⟩ 8) = toTag ⟨2025, 1, 1⟩ + 2922 ∧
    jahreUntergrenze 8 = 2921 ∧ jahreObergrenze 8 = 2922 ∧
    ¬ (toTag ⟨2092, 3, 1⟩ + 2921 + 1 ≤ toTag (plusJahre ⟨2092, 3, 1⟩ 8)) ∧
    ¬ (toTag (plusJahre ⟨2025, 1, 1⟩ 8) + 1 ≤ toTag ⟨2025, 1, 1⟩ + 2922) := by
  decide

/-- Beispiel zu `jahre_laenge` für 10 Jahre: Von 1. 3. 2092 bis 1. 3. 2102 sind es 3651 Tage (die untere Schranke
    `jahreUntergrenze 10`), von 1. 3. 2026 bis 1. 3. 2036 sind es 3653 Tage (die obere Schranke `jahreObergrenze 10`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_zehn :
    plusJahre ⟨2092, 3, 1⟩ 10 = ⟨2102, 3, 1⟩ ∧ toTag (plusJahre ⟨2092, 3, 1⟩ 10) = toTag ⟨2092, 3, 1⟩ + 3651 ∧
    plusJahre ⟨2026, 3, 1⟩ 10 = ⟨2036, 3, 1⟩ ∧ toTag (plusJahre ⟨2026, 3, 1⟩ 10) = toTag ⟨2026, 3, 1⟩ + 3653 ∧
    jahreUntergrenze 10 = 3651 ∧ jahreObergrenze 10 = 3653 ∧
    ¬ (toTag ⟨2092, 3, 1⟩ + 3651 + 1 ≤ toTag (plusJahre ⟨2092, 3, 1⟩ 10)) ∧
    ¬ (toTag (plusJahre ⟨2026, 3, 1⟩ 10) + 1 ≤ toTag ⟨2026, 3, 1⟩ + 3653) := by
  decide

/-- Beispiel zu `jahre_laenge` für 100 Jahre: Von 1. 3. 2000 bis 1. 3. 2100 sind es 36524 Tage (die untere Schranke
    `jahreUntergrenze 100`), von 1. 1. 2000 bis 1. 1. 2100 sind es 36525 Tage (die obere Schranke `jahreObergrenze 100`). Die
    Schranken sind scharf: Die untere um eins erhöht und die obere um eins gesenkt gilt für diese Beginne nicht. -/
theorem jahre_beispiel_hundert :
    plusJahre ⟨2000, 3, 1⟩ 100 = ⟨2100, 3, 1⟩ ∧ toTag (plusJahre ⟨2000, 3, 1⟩ 100) = toTag ⟨2000, 3, 1⟩ + 36524 ∧
    plusJahre ⟨2000, 1, 1⟩ 100 = ⟨2100, 1, 1⟩ ∧ toTag (plusJahre ⟨2000, 1, 1⟩ 100) = toTag ⟨2000, 1, 1⟩ + 36525 ∧
    jahreUntergrenze 100 = 36524 ∧ jahreObergrenze 100 = 36525 ∧
    ¬ (toTag ⟨2000, 3, 1⟩ + 36524 + 1 ≤ toTag (plusJahre ⟨2000, 3, 1⟩ 100)) ∧
    ¬ (toTag (plusJahre ⟨2000, 1, 1⟩ 100) + 1 ≤ toTag ⟨2000, 1, 1⟩ + 36525) := by
  decide

/-- Beginn am 29. Februar 2024 (Schaltjahr): Im Nichtschaltjahr wird der Tag auf den 28. Februar geklemmt (ein, zwei, drei,
    fünf und zehn Jahre später), im Schaltjahr bleibt es der 29. Februar (vier, acht und hundert Jahre später). Die Längen
    365, 730, 1 095, 1 826, 3 652 und 36 524 Tage liegen in den Schranken, 1 461 (vier Jahre) und 2 922 (acht Jahre) sind
    die obere Schranke, 365, 730, 1 095 und 36 524 die untere. -/
theorem jahre_beispiel_schalttag :
    plusJahre ⟨2024, 2, 29⟩ 1 = ⟨2025, 2, 28⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 1) = toTag ⟨2024, 2, 29⟩ + 365 ∧
    plusJahre ⟨2024, 2, 29⟩ 2 = ⟨2026, 2, 28⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 2) = toTag ⟨2024, 2, 29⟩ + 730 ∧
    plusJahre ⟨2024, 2, 29⟩ 3 = ⟨2027, 2, 28⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 3) = toTag ⟨2024, 2, 29⟩ + 1095 ∧
    plusJahre ⟨2024, 2, 29⟩ 4 = ⟨2028, 2, 29⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 4) = toTag ⟨2024, 2, 29⟩ + 1461 ∧
    plusJahre ⟨2024, 2, 29⟩ 5 = ⟨2029, 2, 28⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 5) = toTag ⟨2024, 2, 29⟩ + 1826 ∧
    plusJahre ⟨2024, 2, 29⟩ 8 = ⟨2032, 2, 29⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 8) = toTag ⟨2024, 2, 29⟩ + 2922 ∧
    plusJahre ⟨2024, 2, 29⟩ 10 = ⟨2034, 2, 28⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 10) = toTag ⟨2024, 2, 29⟩ + 3652 ∧
    plusJahre ⟨2024, 2, 29⟩ 100 = ⟨2124, 2, 29⟩ ∧ toTag (plusJahre ⟨2024, 2, 29⟩ 100) = toTag ⟨2024, 2, 29⟩ + 36524 ∧
    jahreObergrenze 4 = 1461 ∧ jahreObergrenze 8 = 2922 ∧ jahreUntergrenze 3 = 1095 ∧ jahreUntergrenze 100 = 36524 := by
  decide

/-- Beginn am 29. Februar 2096 (Schaltjahr, das Jahr 2100 nicht): vier Jahre später ist der 28. Februar 2100, 1 460 Tage, die
    untere Schranke (der Schalttag des Beginns zählt nicht, der 29. Februar 2100 gibt es nicht). Fünf Jahre: 28. Februar
    2101, 1 825 Tage; acht Jahre: 29. Februar 2104, 2 921 Tage; zehn Jahre: 28. Februar 2106, 3 651 Tage; jeweils die untere
    Schranke. -/
theorem jahre_beispiel_schalttag_jahrhundert :
    plusJahre ⟨2096, 2, 29⟩ 4 = ⟨2100, 2, 28⟩ ∧ toTag (plusJahre ⟨2096, 2, 29⟩ 4) = toTag ⟨2096, 2, 29⟩ + 1460 ∧
    plusJahre ⟨2096, 2, 29⟩ 5 = ⟨2101, 2, 28⟩ ∧ toTag (plusJahre ⟨2096, 2, 29⟩ 5) = toTag ⟨2096, 2, 29⟩ + 1825 ∧
    plusJahre ⟨2096, 2, 29⟩ 8 = ⟨2104, 2, 29⟩ ∧ toTag (plusJahre ⟨2096, 2, 29⟩ 8) = toTag ⟨2096, 2, 29⟩ + 2921 ∧
    plusJahre ⟨2096, 2, 29⟩ 10 = ⟨2106, 2, 28⟩ ∧ toTag (plusJahre ⟨2096, 2, 29⟩ 10) = toTag ⟨2096, 2, 29⟩ + 3651 ∧
    jahreUntergrenze 4 = 1460 ∧ jahreUntergrenze 5 = 1825 ∧ jahreUntergrenze 8 = 2921 ∧ jahreUntergrenze 10 = 3651 := by
  decide

/-- **Zwei Jahrhundertjahre ohne Schalttag in der Frist brechen die untere Schranke noch nicht.** Vom 1. März 2097 zum
    1. März 2200 (103 Jahre) und vom 28. Februar 2100 zum 28. Februar 2201 (101 Jahre) liegen die Februare 2100 und 2200 beide in
    der Frist; die Längen 37 619 und 36 889 Tage sind genau `jahreUntergrenze 103` und `jahreUntergrenze 101`, nicht weniger.
    Erst ein Beginn knapp nach dem Schalttag 2096 mit 104 Jahren bricht sie (`jahre_untergrenze_104`). -/
theorem jahre_beispiel_zwei_jahrhunderte :
    plusJahre ⟨2097, 3, 1⟩ 103 = ⟨2200, 3, 1⟩ ∧ toTag (plusJahre ⟨2097, 3, 1⟩ 103) = toTag ⟨2097, 3, 1⟩ + 37619 ∧
    jahreUntergrenze 103 = 37619 ∧
    toTag ⟨2097, 3, 1⟩ ≤ toTag ⟨2100, 2, 28⟩ ∧ toTag ⟨2200, 3, 1⟩ ≤ toTag (plusJahre ⟨2097, 3, 1⟩ 103) ∧
    plusJahre ⟨2100, 2, 28⟩ 101 = ⟨2201, 2, 28⟩ ∧ toTag (plusJahre ⟨2100, 2, 28⟩ 101) = toTag ⟨2100, 2, 28⟩ + 36889 ∧
    jahreUntergrenze 101 = 36889 ∧
    toTag ⟨2200, 3, 1⟩ ≤ toTag (plusJahre ⟨2100, 2, 28⟩ 101) ∧
    toTag ⟨2100, 2, 28⟩ + 1 = toTag ⟨2100, 3, 1⟩ ∧ toTag ⟨2200, 2, 28⟩ + 1 = toTag ⟨2200, 3, 1⟩ := by
  decide

/-- **Die Grenze der unteren Schranke (Gegenbeispiel).** Bei 104 Jahren gilt die untere Schranke nicht mehr: Vom 1. März 2096
    zum 1. März 2200 sind es 37 984 Tage, `jahreUntergrenze 104` ist 37 985 (die Jahre 2100 und 2200 sind beide keine
    Schaltjahre). Die Länge 37 985 selbst kommt bei 104 Jahren vor (1. 3. 2000 bis 1. 3. 2104), ist aber nicht mehr die kleinste.
    Bei 400 Jahren sind es 146 097 Tage (97 Schaltjahre), die Formel sagt 146 099. Darum gilt `jahre_laenge` nur bis `k = 103`;
    die obere Schranke ist weiterhin richtig (`jahre_obergrenze`). -/
theorem jahre_untergrenze_104 :
    plusJahre ⟨2096, 3, 1⟩ 104 = ⟨2200, 3, 1⟩ ∧ toTag (plusJahre ⟨2096, 3, 1⟩ 104) + 1 = toTag ⟨2096, 3, 1⟩ + jahreUntergrenze 104 ∧
    jahreUntergrenze 104 = 37985 ∧ toTag (plusJahre ⟨2000, 3, 1⟩ 104) = toTag ⟨2000, 3, 1⟩ + jahreUntergrenze 104 := by
  decide

/-- Zu `jahre_untergrenze_104`: Für jedes `k` von 104 bis 999 gibt es einen Beginn am 1. März eines Jahres 2000 bis 2099, bei dem
    die Frist von `k` Jahren kürzer ist als `jahreUntergrenze k` (Kernel-`decide`). -/
theorem jahre_untergrenze_ab_104 :
    ∀ k < 1000, 104 ≤ k →
      ((List.range 100).any fun i =>
        decide (toTag (plusJahre ⟨2000 + i, 3, 1⟩ k) < toTag ⟨2000 + i, 3, 1⟩ + jahreUntergrenze k)) = true := by
  decide +kernel

/-- Zu `jahre_untergrenze_104`: 400 Jahre sind 146 097 Tage, zwei weniger als `jahreUntergrenze 400`. -/
theorem jahre_untergrenze_400 :
    toTag (plusJahre ⟨2000, 1, 1⟩ 400) = toTag ⟨2000, 1, 1⟩ + 146097 ∧ jahreUntergrenze 400 = 146099 := by
  decide

/-- Beispiel zu `monate_obergrenze_scharf`: 48 Monate ab dem 1. Jänner 2025 sind 1 461 Tage (bis zum 1. Jänner 2029), die
    scharfe Schranke ist 1 461, die Schranke aus `monate_laenge` 1 464; 168 Monate (14 Jahre) ab dem 1. Jänner 2024 sind
    5 114 Tage, die Schranken 5 114 und 5 124. Die scharfe Schranke wird erreicht: um eins gesenkt gilt sie nicht. -/
theorem monate_beispiel_scharf :
    plusMonate ⟨2025, 1, 1⟩ 48 = ⟨2029, 1, 1⟩ ∧ toTag (plusMonate ⟨2025, 1, 1⟩ 48) = toTag ⟨2025, 1, 1⟩ + 1461 ∧
    monateObergrenzeScharf 48 = 1461 ∧ monateObergrenze 48 = 1464 ∧
    ¬ (toTag (plusMonate ⟨2025, 1, 1⟩ 48) + 1 ≤ toTag ⟨2025, 1, 1⟩ + monateObergrenzeScharf 48) ∧
    toTag (plusMonate ⟨2024, 1, 1⟩ 168) = toTag ⟨2024, 1, 1⟩ + 5114 ∧
    monateObergrenzeScharf 168 = 5114 ∧ monateObergrenze 168 = 5124 := by
  decide

/-- Beispiel zu `plusMonate_jahre_mehr` (Klemmregel verschieden im Ausgangs- und im Zielmonat): Beginn 29. Jänner 2092, plus 49
    Monate der 29. Februar 2096, plus 97 Monate der 28. Februar 2100, dazwischen 1 460 Tage (die untere Schranke
    `jahreUntergrenze 4`). Beginn 29. Jänner 2100, plus ein Monat der 28. Februar 2100, plus 49 Monate der 29. Februar 2104,
    dazwischen 1 461 Tage (die obere Schranke `jahreObergrenze 4`). Ein Schritt von 48 Monaten ist also immer 1 460 bis
    1 461 Tage. -/
theorem plusMonate_vier_jahre_grenzen :
    plusMonate ⟨2092, 1, 29⟩ 49 = ⟨2096, 2, 29⟩ ∧ plusMonate ⟨2092, 1, 29⟩ 97 = ⟨2100, 2, 28⟩ ∧
    toTag (plusMonate ⟨2092, 1, 29⟩ 97) = toTag (plusMonate ⟨2092, 1, 29⟩ 49) + jahreUntergrenze 4 ∧
    plusMonate ⟨2100, 1, 29⟩ 1 = ⟨2100, 2, 28⟩ ∧ plusMonate ⟨2100, 1, 29⟩ 49 = ⟨2104, 2, 29⟩ ∧
    toTag (plusMonate ⟨2100, 1, 29⟩ 49) = toTag (plusMonate ⟨2100, 1, 29⟩ 1) + jahreObergrenze 4 := by
  decide

end Datum
end AustrianLawLean.Grundlagen
