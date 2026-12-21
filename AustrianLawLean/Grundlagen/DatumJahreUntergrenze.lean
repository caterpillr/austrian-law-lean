import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Datum: die scharfe untere Schranke einer Frist von `k` Jahren, für jedes `k`

Dieses Modul enthält keine Gesetzeszitate. Es ergänzt `Grundlagen/DatumJahre.lean` (ohne dessen Definitionen oder Sätze zu
ändern). Dort gilt die untere Schranke `jahreUntergrenze k = 365 · k + (k − 4) / 4` nur bis `k = 103`; für `k` von 104 bis 999 ist
sie falsch (`jahre_untergrenze_ab_104`, dort bewiesen), und die Kopfzeile von `DatumJahre.lean` nennt als nicht bewiesen, dass sich die
Verhältnisse alle 400 Jahre wiederholen. Hier steht die Antwort für jedes `k`.

## Befunde

* **Wenigste Schalttage unter `k` Jahren (`schalttageMin`):** `k / 4 − (k + 96) / 100 + (k + 96) / 400` (ganzzahlig). Unter `k`
  aufeinanderfolgenden Jahren gibt es für jeden Beginn mindestens so viele Schaltjahre (`schaltjahre_untergrenze_alle`), und
  für jedes `k` gibt es einen Beginn, bei dem es genau so viele sind (`schalttageMin_erreicht`). Das Ergebnis ist für `k` bis 103 die
  Zahl `(k − 4) / 4` aus `DatumJahre.lean` (`schalttageMin_eq_bis_103`) und für 400 Jahre 97 (`schalttageMin_periode`).
* **Frist von `k` Jahren, scharfe untere Schranke für jedes `k` (`jahre_laenge_alle`, `jahre_untergrenze_scharf`):** Für jedes
  gültige Datum `d` ab 2000 liegt `plusJahre d k` mindestens `jahreUntergrenzeAlle k = 365 · k + schalttageMin k` Tage nach `d`;
  und für jedes `k` gibt es einen Beginn (am 1. Jänner eines Jahres 2000 bis 2399, `y < 400` in `schalttageMin_erreicht`), bei dem genau diese Länge herauskommt. Die Schranke
  ist also scharf, für jedes `k`, auch dort, wo die einfache Formel nicht mehr gilt (104 Jahre 37 984, 400 Jahre 146 097 Tage).
* **Die obere Schranke bleibt wie in `DatumJahre.lean`** (`jahre_obergrenze`, für jedes `k`). Die Länge einer Frist von `k` Jahren
  liegt damit für jedes `k` zwischen `jahreUntergrenzeAlle k` und `jahreObergrenze k`.
* **Annahme:** reines Kalendermodell ab dem Jahr 2000 (derselbe Tag im Jahr `k` später, 29. Februar im Nichtschaltjahr als
  28. Februar); die Verschiebung über freie Tage steht in `AVG/Fristen.lean`.

## Nicht modelliert

* Die obere Schranke ist für `k` über 103 nicht als scharf bewiesen (wie in `DatumJahre.lean`).
* `n` Monate mit `n` nicht durch 12 teilbar, untere Schranke (siehe `DatumJahre.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Frist von `k` Jahren, untere Schranke scharf für jedes `k` (reines Kalendermodul, keine Norm; Ergänzung zu `Grundlagen/DatumJahre.lean`) | `jahre_laenge_alle`, `jahre_untergrenze_scharf`, `schaltjahre_untergrenze_alle`, `schalttageMin_erreicht`

namespace AustrianLawLean.Grundlagen
namespace Datum

/-- Wenigste Schalttage unter `k` aufeinanderfolgenden Jahren: `k / 4 − (k + 96) / 100 + (k + 96) / 400` (ganzzahlig). Das ist
    die Zählung der durch 4 teilbaren Jahre, abzüglich der Jahrhundertjahre, plus der durch 400 teilbaren, für den ungünstigsten
    Beginn (welcher das ist, hängt von `k` ab). Scharf für jedes `k` (`schalttageMin_erreicht`). -/
def schalttageMin (k : Nat) : Nat := k / 4 - (k + 96) / 100 + (k + 96) / 400

/-- Ausgewiesen (Rechenregel): nach 400 Jahren kommen 97 Schalttage dazu. -/
theorem schalttageMin_periode (q r : Nat) : schalttageMin (400 * q + r) = 97 * q + schalttageMin r := by
  simp only [schalttageMin]; omega

/-- Prüfung für `schaltjahre_untergrenze_klein`: Beginnjahre `100 · c` bis `100 · c + 99` und alle Längen unter 400, in vier
    Blöcken, damit die Kernel-Rechnung klein bleibt. -/
def schaltjahre_untergrenze_klein_block (c : Nat) : Bool :=
  (List.range 100).all (fun i => (List.range 400).all (fun s =>
    decide (schalttageMin s + schaltjahreBis (100 * c + i) ≤ schaltjahreBis (100 * c + i + s))))

/-- Kernel-Rechnung über die vier Blöcke von je 100 Beginnjahren. -/
theorem schaltjahre_untergrenze_klein_bloecke :
    schaltjahre_untergrenze_klein_block 0 = true ∧ schaltjahre_untergrenze_klein_block 1 = true ∧
    schaltjahre_untergrenze_klein_block 2 = true ∧ schaltjahre_untergrenze_klein_block 3 = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- `schaltjahre_untergrenze_klein_bloecke` als Aussage. -/
theorem schaltjahre_untergrenze_klein :
    ∀ r < 400, ∀ s < 400, schalttageMin s + schaltjahreBis r ≤ schaltjahreBis (r + s) := by
  intro r hr s hs
  have h := schaltjahre_untergrenze_klein_bloecke
  have key : ∀ c, c < 4 → schaltjahre_untergrenze_klein_block c = true → r / 100 = c →
      schalttageMin s + schaltjahreBis r ≤ schaltjahreBis (r + s) := by
    intro c _ hc hrc
    simp only [schaltjahre_untergrenze_klein_block, List.all_eq_true] at hc
    have h1 := hc (r % 100) (List.mem_range.2 (Nat.mod_lt _ (by omega)))
    have h2 := h1 s (List.mem_range.2 hs)
    rw [show 100 * c + r % 100 = r by omega] at h2
    simpa using h2
  obtain ⟨h0, h1, h2, h3⟩ := h
  have : r / 100 < 4 := by omega
  rcases (by omega : r / 100 = 0 ∨ r / 100 = 1 ∨ r / 100 = 2 ∨ r / 100 = 3) with e | e | e | e
  · exact key 0 (by omega) h0 e
  · exact key 1 (by omega) h1 e
  · exact key 2 (by omega) h2 e
  · exact key 3 (by omega) h3 e

/-- **Untere Schranke für die Schaltjahre unter `k` aufeinanderfolgenden Jahren, für jedes `k` und jeden Beginn** (Periode 400
    auf `schaltjahre_untergrenze_klein` zurückgeführt). -/
theorem schaltjahre_untergrenze_alle (y k : Nat) :
    schalttageMin k + schaltjahreBis y ≤ schaltjahreBis (y + k) := by
  have h := schaltjahre_untergrenze_klein (y % 400) (Nat.mod_lt _ (by omega)) (k % 400) (Nat.mod_lt _ (by omega))
  have p1 := schaltjahreBis_periodisch (y / 400) (y % 400)
  have p2 := schalttageMin_periode (k / 400) (k % 400)
  have p3 := schaltjahreBis_periodisch (y / 400 + k / 400) (y % 400 + k % 400)
  rw [show 400 * (y / 400) + y % 400 = y by omega] at p1
  rw [show 400 * (k / 400) + k % 400 = k by omega] at p2
  rw [show 400 * (y / 400 + k / 400) + (y % 400 + k % 400) = y + k by omega] at p3
  omega

/-- Für `k` bis 103 ist `schalttageMin` die Zahl `(k − 4) / 4` aus `DatumJahre.lean` (so folgt `jahre_laenge`
    aus dem Satz für jedes `k`). Kernel-Rechnung über die 104 Fälle. -/
theorem schalttageMin_eq_bis_103 : ∀ k ≤ 103, schalttageMin k = (k - 4) / 4 := by
  decide +kernel

/-- Die Schranke wird erreicht, für `k < 400`: ein Beginn `y < 400` mit genau `schalttageMin k` Schaltjahren (Kernel-Rechnung
    über einen Zyklus von 400 Jahren). -/
theorem schalttageMin_erreicht_klein :
    ∀ r < 400, (List.range 400).any (fun y =>
      decide (schaltjahreBis (y + r) = schalttageMin r + schaltjahreBis y)) = true := by
  decide +kernel

/-- **Die untere Schranke `schalttageMin k` wird für jedes `k` erreicht:** Es gibt einen Beginn `y < 400` mit genau so vielen
    Schaltjahren unter den `k` Jahren ab `2000 + y`. Die Verhältnisse wiederholen sich alle 400 Jahre
    (`schaltjahreBis_periodisch`, `schalttageMin_periode`). -/
theorem schalttageMin_erreicht (k : Nat) :
    ∃ y < 400, schaltjahreBis (y + k) = schalttageMin k + schaltjahreBis y := by
  have h := schalttageMin_erreicht_klein (k % 400) (Nat.mod_lt _ (by omega))
  rw [List.any_eq_true] at h
  obtain ⟨y, hy400, hy⟩ := h
  have hy400 := List.mem_range.1 hy400
  simp only [decide_eq_true_eq] at hy
  refine ⟨y, hy400, ?_⟩
  have p1 := schaltjahreBis_periodisch (k / 400) (y + k % 400)
  have p2 := schalttageMin_periode (k / 400) (k % 400)
  rw [show 400 * (k / 400) + (y + k % 400) = y + k by omega] at p1
  rw [show 400 * (k / 400) + k % 400 = k by omega] at p2
  omega

/-! ## Der Kern für jedes `k` -/

/-- Wie `jahre_kern` (Untergrenze), aber für jedes `k`: `k` Jahre weiter im selben Monat, mit Klemmung in beiden Jahren, sind
    mindestens `365 · k + schalttageMin k` Tage. -/
theorem jahre_kern_untergrenze_alle (j m t k : Nat) (hj : 2000 ≤ j) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (ht : 1 ≤ t) :
    toTag ⟨j, m, min t (tageImMonat j m)⟩ + 365 * k + schalttageMin k ≤
      toTag ⟨j + k, m, min t (tageImMonat (j + k) m)⟩ := by
  obtain ⟨y, rfl⟩ : ∃ y, j = 2000 + y := ⟨j - 2000, by omega⟩
  rw [show 2000 + y + k = 2000 + (y + k) by omega]
  simp only [toTag, tageVorJahr_eq]
  have e0u := schaltjahre_untergrenze_alle y k
  have e1u := schaltjahre_untergrenze_alle (y + 1) k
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

/-- Untere Schranke in Tagen für eine Frist von `k` vollen Jahren, für jedes `k`: 365 Tage je Jahr und die wenigsten
    möglichen Schalttage (`schalttageMin`). Für `k` bis 103 ist das `jahreUntergrenze` (`jahreUntergrenzeAlle_eq`). -/
def jahreUntergrenzeAlle (k : Nat) : Nat := 365 * k + schalttageMin k

/-- Für `k` bis 103 stimmt `jahreUntergrenzeAlle` mit `jahreUntergrenze` aus `DatumJahre.lean` überein. -/
theorem jahreUntergrenzeAlle_eq (k : Nat) (h : k ≤ 103) : jahreUntergrenzeAlle k = jahreUntergrenze k := by
  simp only [jahreUntergrenzeAlle, jahreUntergrenze, schalttageMin_eq_bis_103 k h]

/-- **Eine Frist von `k` vollen Jahren ist für jedes `k` mindestens `jahreUntergrenzeAlle k` Tage lang** (Beginn ein gültiges
    Datum ab 2000; derselbe Tag im Jahr `k` später, 29. Februar im Nichtschaltjahr als 28. Februar). Ersetzt für `k` von 104 bis 999
    die dort falsche Formel von `jahre_laenge` (`jahre_untergrenze_ab_104`); 104 Jahre: 37 984 Tage, 400 Jahre: 146 097. -/
theorem jahre_laenge_alle (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + jahreUntergrenzeAlle k ≤ toTag (plusJahre d k) := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have h := jahre_kern_untergrenze_alle j m t k h2000 h1 h2 h3
  rw [Nat.min_eq_left h4] at h
  have hp : plusJahre ⟨j, m, t⟩ k = ⟨j + k, m, min t (tageImMonat (j + k) m)⟩ := by
    simp only [plusJahre, plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show (m - 1 + 12 * k) % 12 + 1 = m by omega, show j + (m - 1 + 12 * k) / 12 = j + k by omega]
  rw [hp]
  simp only [jahreUntergrenzeAlle]
  omega

/-- Zum Beginn am 1. Jänner: `k` Jahre sind `365 · k` Tage plus die Schaltjahre unter den Jahren `2000 + y` bis `2000 + y + k − 1`. -/
theorem jahre_laenge_jaenner (y k : Nat) :
    toTag (plusJahre ⟨2000 + y, 1, 1⟩ k) = toTag ⟨2000 + y, 1, 1⟩ + 365 * k + (schaltjahreBis (y + k) - schaltjahreBis y) := by
  have hp : plusJahre ⟨2000 + y, 1, 1⟩ k = ⟨2000 + y + k, 1, 1⟩ := by
    simp only [plusJahre, plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    simp [tageImMonat]
  rw [hp]
  have := schaltjahreBis_mono y k
  simp [toTag, tageVorMonat, tageVorJahr_eq, show 2000 + y + k = 2000 + (y + k) by omega]
  omega

/-- **Die untere Schranke ist für jedes `k` scharf:** Es gibt einen Beginn am 1. Jänner eines Jahres 2000 bis 2399, bei dem die Frist von
    `k` Jahren genau `jahreUntergrenzeAlle k` Tage lang ist. Zusammen mit `jahre_laenge_alle` ist `jahreUntergrenzeAlle k` die
    kleinste mögliche Länge einer Frist von `k` Jahren. -/
theorem jahre_untergrenze_scharf (k : Nat) :
    ∃ y < 400, toTag (plusJahre ⟨2000 + y, 1, 1⟩ k) = toTag ⟨2000 + y, 1, 1⟩ + jahreUntergrenzeAlle k := by
  obtain ⟨y, hy400, hy⟩ := schalttageMin_erreicht k
  refine ⟨y, hy400, ?_⟩
  rw [jahre_laenge_jaenner]
  simp only [jahreUntergrenzeAlle]
  omega

/-! ## Beispiele -/

/-- Beispiel zu `jahre_laenge_alle` und `jahre_untergrenze_scharf` an der Grenze 104 und bei 400 Jahren: Vom 1. 3. 2096 zum
    1. 3. 2200 sind es 37 984 Tage, genau `jahreUntergrenzeAlle 104`, einen weniger als `jahreUntergrenze 104`; 400 Jahre ab dem
    1. 1. 2000 sind 146 097 Tage, genau `jahreUntergrenzeAlle 400`. Die Schranke ist um eins schärfer nicht richtig. -/
theorem jahre_alle_beispiel_104_400 :
    jahreUntergrenzeAlle 104 = 37984 ∧ jahreUntergrenze 104 = 37985 ∧
    toTag (plusJahre ⟨2096, 3, 1⟩ 104) = toTag ⟨2096, 3, 1⟩ + jahreUntergrenzeAlle 104 ∧
    jahreUntergrenzeAlle 400 = 146097 ∧
    toTag (plusJahre ⟨2000, 1, 1⟩ 400) = toTag ⟨2000, 1, 1⟩ + jahreUntergrenzeAlle 400 ∧
    jahreUntergrenzeAlle 800 = 292194 ∧ jahreUntergrenzeAlle 1000 = 365242 := by
  decide

/-- Beispiel zu `jahre_laenge_alle` mit Beginn am 29. Februar (Klemmung): 29. 2. 2096 plus 4 Jahre ist der 28. 2. 2100 (1 460 Tage, das
    Minimum für vier Jahre, `jahreUntergrenzeAlle 4`); 29. 2. 2096 plus 104 Jahre ist der 28. 2. 2200, 37 984 Tage, ebenfalls
    genau die Untergrenze. -/
theorem jahre_alle_beispiel_schalttag :
    jahreUntergrenzeAlle 4 = 1460 ∧
    toTag (plusJahre ⟨2096, 2, 29⟩ 4) = toTag ⟨2096, 2, 29⟩ + jahreUntergrenzeAlle 4 ∧
    toTag (plusJahre ⟨2096, 2, 29⟩ 104) = toTag ⟨2096, 2, 29⟩ + jahreUntergrenzeAlle 104 := by
  decide

/-- Beispiel zu `schalttageMin_erreicht`: 100 Jahre ab 2101 haben 24 Schaltjahre (2104 bis 2196, 2100 und 2200 fehlen), 104 Jahre
    ab 2097 ebenso; 400 Jahre immer 97. -/
theorem schalttage_alle_beispiel :
    schaltjahreBis 201 - schaltjahreBis 101 = 24 ∧ schalttageMin 100 = 24 ∧
    schaltjahreBis 201 - schaltjahreBis 97 = 24 ∧ schalttageMin 104 = 24 ∧
    schalttageMin 400 = 97 ∧ schaltjahreBis 500 - schaltjahreBis 100 = 97 := by
  decide

end Datum
end AustrianLawLean.Grundlagen
