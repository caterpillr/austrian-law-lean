import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Datum: die scharfe obere Schranke einer Frist von `k` Jahren, für jedes `k`

Dieses Modul enthält keine Gesetzeszitate. Es ergänzt `Grundlagen/DatumJahre.lean` (ohne dessen Definitionen oder Sätze zu
ändern). Dort gilt die obere Schranke `jahreObergrenze k = 365 · k + (k + 3) / 4` für jedes `k`, ist aber nur bis `k = 103`
als scharf bewiesen (`jahre_schranken_erreicht`); die Kopfzeile nennt die Schärfe darüber als nicht bewiesen. Ab 197 Jahren ist
die Schranke nicht mehr scharf: Unter 200 Jahren gibt es höchstens 49 Schaltjahre statt 50, unter 400 Jahren genau 97 statt 100
(`jahreObergrenzeAlle_lt`). Hier steht die scharfe Schranke für jedes `k`.

## Befunde

* **Meiste Schalttage unter `k` Jahren (`schalttageMax`):** `(k + 3) / 4 − (k + 3) / 100 + (k + 303) / 400` (ganzzahlig). Unter `k`
  aufeinanderfolgenden Jahren gibt es für jeden Beginn höchstens so viele Schaltjahre (`schaltjahre_obergrenze_alle`), und für jedes
  `k` gibt es einen Beginn, bei dem es genau so viele sind (`schalttageMax_erreicht`). Das Ergebnis ist bis `k = 196` die Zahl
  `(k + 3) / 4` aus `DatumJahre.lean` (`schalttageMax_eq_bis_196`), ab 197 kleiner (`schalttageMax_lt`: 200 Jahre 49, 204 Jahre 50,
  400 Jahre 97 statt 100). Die Formel ist für 400 Jahre periodisch (`schalttageMax_periode`).
* **Frist von `k` Jahren, scharfe obere Schranke für jedes `k` (`jahre_laenge_obergrenze_alle`, `jahre_obergrenze_scharf`):** Für jedes
  gültige Datum `d` ab 2000 liegt `plusJahre d k` höchstens `jahreObergrenzeAlle k = 365 · k + schalttageMax k` Tage nach `d`; und für
  jedes `k` gibt es einen Beginn (am 1. Jänner eines Jahres 2000 bis 2399), bei dem genau diese Länge herauskommt. Die Schranke ist also
  für jedes `k` scharf, auch dort, wo die einfache Formel `jahreObergrenze` nicht mehr erreicht wird.
* **Annahme:** reines Kalendermodell ab dem Jahr 2000 (derselbe Tag im Jahr `k` später, 29. Februar im Nichtschaltjahr als
  28. Februar); die Verschiebung über freie Tage steht in `AVG/Fristen.lean`.

## Nicht modelliert

* `n` Monate mit `n` nicht durch 12 teilbar, scharfe Schranken ab 85 Monaten (siehe `DatumJahre.lean`).
* Frist mit Verschiebung über freie Tage (`AVG/Fristen.lean`); Jahre vor 2000.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Frist von `k` Jahren, obere Schranke scharf für jedes `k` (reines Kalendermodul, keine Norm; Ergänzung zu `Grundlagen/DatumJahre.lean`) | `jahre_laenge_obergrenze_alle`, `jahre_obergrenze_scharf`, `schaltjahre_obergrenze_alle`, `schalttageMax_erreicht`

namespace AustrianLawLean.Grundlagen
namespace Datum

/-- Meiste Schalttage unter `k` aufeinanderfolgenden Jahren: `(k + 3) / 4 − (k + 3) / 100 + (k + 303) / 400` (ganzzahlig). Das ist
    die Formel `(k + 3) / 4 − (k + 3) / 100 + (k + 303) / 400`, hergeleitet durch Auszählen (Kernel-Rechnung über einen Zyklus). Scharf für jedes `k` (`schalttageMax_erreicht`); die Formel wurde gegen die Auszählung
    über alle 400 Beginne für `k` bis 1 199 geprüft, bewiesen wird sie hier durch Kernel-Rechnung über einen Zyklus. -/
def schalttageMax (k : Nat) : Nat := (k + 3) / 4 - (k + 3) / 100 + (k + 303) / 400

/-- Ausgewiesen (Rechenregel): nach 400 Jahren kommen 97 Schalttage dazu. -/
theorem schalttageMax_periode (q r : Nat) : schalttageMax (400 * q + r) = 97 * q + schalttageMax r := by
  simp only [schalttageMax]; omega

/-- Prüfung für `schaltjahre_obergrenze_klein`: Beginnjahre `100 · c` bis `100 · c + 99` und alle Längen unter 400. -/
def schaltjahre_obergrenze_klein_block (c : Nat) : Bool :=
  (List.range 100).all (fun i => (List.range 400).all (fun s =>
    decide (schaltjahreBis (100 * c + i + s) ≤ schalttageMax s + schaltjahreBis (100 * c + i))))

/-- Kernel-Rechnung über die vier Blöcke von je 100 Beginnjahren. -/
theorem schaltjahre_obergrenze_klein_bloecke :
    schaltjahre_obergrenze_klein_block 0 = true ∧ schaltjahre_obergrenze_klein_block 1 = true ∧
    schaltjahre_obergrenze_klein_block 2 = true ∧ schaltjahre_obergrenze_klein_block 3 = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- `schaltjahre_obergrenze_klein_bloecke` als Aussage. -/
theorem schaltjahre_obergrenze_klein :
    ∀ r < 400, ∀ s < 400, schaltjahreBis (r + s) ≤ schalttageMax s + schaltjahreBis r := by
  intro r hr s hs
  have h := schaltjahre_obergrenze_klein_bloecke
  have key : ∀ c, schaltjahre_obergrenze_klein_block c = true → r / 100 = c →
      schaltjahreBis (r + s) ≤ schalttageMax s + schaltjahreBis r := by
    intro c hc hrc
    simp only [schaltjahre_obergrenze_klein_block, List.all_eq_true] at hc
    have h1 := hc (r % 100) (List.mem_range.2 (Nat.mod_lt _ (by omega)))
    have h2 := h1 s (List.mem_range.2 hs)
    rw [show 100 * c + r % 100 = r by omega] at h2
    simpa using h2
  obtain ⟨h0, h1, h2, h3⟩ := h
  rcases (by omega : r / 100 = 0 ∨ r / 100 = 1 ∨ r / 100 = 2 ∨ r / 100 = 3) with e | e | e | e
  · exact key 0 h0 e
  · exact key 1 h1 e
  · exact key 2 h2 e
  · exact key 3 h3 e

/-- **Obere Schranke für die Schaltjahre unter `k` aufeinanderfolgenden Jahren, für jedes `k` und jeden Beginn** (Periode 400
    auf `schaltjahre_obergrenze_klein` zurückgeführt). -/
theorem schaltjahre_obergrenze_alle (y k : Nat) :
    schaltjahreBis (y + k) ≤ schalttageMax k + schaltjahreBis y := by
  have h := schaltjahre_obergrenze_klein (y % 400) (Nat.mod_lt _ (by omega)) (k % 400) (Nat.mod_lt _ (by omega))
  have p1 := schaltjahreBis_periodisch (y / 400) (y % 400)
  have p2 := schalttageMax_periode (k / 400) (k % 400)
  have p3 := schaltjahreBis_periodisch (y / 400 + k / 400) (y % 400 + k % 400)
  rw [show 400 * (y / 400) + y % 400 = y by omega] at p1
  rw [show 400 * (k / 400) + k % 400 = k by omega] at p2
  rw [show 400 * (y / 400 + k / 400) + (y % 400 + k % 400) = y + k by omega] at p3
  omega

/-- Für `k` bis 196 ist `schalttageMax` die Zahl `(k + 3) / 4` aus `DatumJahre.lean`. Kernel-Rechnung über die 197 Fälle. -/
theorem schalttageMax_eq_bis_196 : ∀ k ≤ 196, schalttageMax k = (k + 3) / 4 := by
  decide +kernel

/-- Ab 197 Jahren ist `schalttageMax` kleiner als `(k + 3) / 4` (200 Jahre: 49 statt 50; 400 Jahre: 97 statt 100). Ausgewiesen
    (Rechenregel); die Lücke wächst mit `k`. -/
theorem schalttageMax_lt (k : Nat) (h : 197 ≤ k) : schalttageMax k < (k + 3) / 4 := by
  simp only [schalttageMax]; omega

/-- Die Schranke wird erreicht, für `k < 400`: ein Beginn `y < 400` mit genau `schalttageMax k` Schaltjahren (Kernel-Rechnung
    über einen Zyklus von 400 Jahren). -/
theorem schalttageMax_erreicht_klein :
    ∀ r < 400, (List.range 400).any (fun y =>
      decide (schaltjahreBis (y + r) = schalttageMax r + schaltjahreBis y)) = true := by
  decide +kernel

/-- **Die obere Schranke `schalttageMax k` wird für jedes `k` erreicht:** Es gibt einen Beginn `y < 400` mit genau so vielen
    Schaltjahren unter den `k` Jahren ab `2000 + y`. -/
theorem schalttageMax_erreicht (k : Nat) :
    ∃ y < 400, schaltjahreBis (y + k) = schalttageMax k + schaltjahreBis y := by
  have h := schalttageMax_erreicht_klein (k % 400) (Nat.mod_lt _ (by omega))
  rw [List.any_eq_true] at h
  obtain ⟨y, hy400, hy⟩ := h
  have hy400 := List.mem_range.1 hy400
  simp only [decide_eq_true_eq] at hy
  refine ⟨y, hy400, ?_⟩
  have p1 := schaltjahreBis_periodisch (k / 400) (y + k % 400)
  have p2 := schalttageMax_periode (k / 400) (k % 400)
  rw [show 400 * (k / 400) + (y + k % 400) = y + k by omega] at p1
  rw [show 400 * (k / 400) + k % 400 = k by omega] at p2
  omega

/-! ## Der Kern für jedes `k` -/

/-- Wie `jahre_kern` (Obergrenze), aber mit `schalttageMax`: `k` Jahre weiter im selben Monat, mit Klemmung in beiden Jahren,
    sind höchstens `365 · k + schalttageMax k` Tage. -/
theorem jahre_kern_obergrenze_alle (j m t k : Nat) (hj : 2000 ≤ j) (hm1 : 1 ≤ m) (hm2 : m ≤ 12) (ht : 1 ≤ t) :
    toTag ⟨j + k, m, min t (tageImMonat (j + k) m)⟩ ≤
      toTag ⟨j, m, min t (tageImMonat j m)⟩ + 365 * k + schalttageMax k := by
  obtain ⟨y, rfl⟩ : ∃ y, j = 2000 + y := ⟨j - 2000, by omega⟩
  rw [show 2000 + y + k = 2000 + (y + k) by omega]
  simp only [toTag, tageVorJahr_eq]
  have e0 := schaltjahre_obergrenze_alle y k
  have e1 := schaltjahre_obergrenze_alle (y + 1) k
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

/-- Obere Schranke in Tagen für eine Frist von `k` vollen Jahren, für jedes `k`: 365 Tage je Jahr und die meisten möglichen
    Schalttage (`schalttageMax`). Für `k` bis 196 ist das `jahreObergrenze` (`jahreObergrenzeAlle_eq`). -/
def jahreObergrenzeAlle (k : Nat) : Nat := 365 * k + schalttageMax k

/-- Ausgewiesen (folgt aus `schalttageMax_eq_bis_196`): Für `k` bis 196 stimmt `jahreObergrenzeAlle` mit `jahreObergrenze` aus `DatumJahre.lean` überein; ab 197 ist es kleiner. -/
theorem jahreObergrenzeAlle_eq (k : Nat) (h : k ≤ 196) : jahreObergrenzeAlle k = jahreObergrenze k := by
  simp only [jahreObergrenzeAlle, jahreObergrenze, schalttageMax_eq_bis_196 k h]

/-- Ausgewiesen (folgt aus `schalttageMax_lt`): Ab 197 Jahren ist `jahreObergrenzeAlle` kleiner als `jahreObergrenze`. -/
theorem jahreObergrenzeAlle_lt (k : Nat) (h : 197 ≤ k) : jahreObergrenzeAlle k < jahreObergrenze k := by
  have := schalttageMax_lt k h
  simp only [jahreObergrenzeAlle, jahreObergrenze]; omega

/-- **Eine Frist von `k` vollen Jahren ist für jedes `k` höchstens `jahreObergrenzeAlle k` Tage lang** (Beginn ein gültiges Datum
    ab 2000; derselbe Tag im Jahr `k` später, 29. Februar im Nichtschaltjahr als 28. Februar). Schärfer als `jahre_obergrenze`
    ab 197 Jahren (`jahreObergrenzeAlle_lt`); 200 Jahre: höchstens 73 049 statt 73 050 Tage, 400 Jahre: höchstens 146 097 statt 146 100. -/
theorem jahre_laenge_obergrenze_alle (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag (plusJahre d k) ≤ toTag d + jahreObergrenzeAlle k := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have h := jahre_kern_obergrenze_alle j m t k h2000 h1 h2 h3
  rw [Nat.min_eq_left h4] at h
  have hp : plusJahre ⟨j, m, t⟩ k = ⟨j + k, m, min t (tageImMonat (j + k) m)⟩ := by
    simp only [plusJahre, plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    rw [show (m - 1 + 12 * k) % 12 + 1 = m by omega, show j + (m - 1 + 12 * k) / 12 = j + k by omega]
  rw [hp]
  simp only [jahreObergrenzeAlle]
  omega

/-- Ausgewiesen (Rechnung aus den Definitionen): zum Beginn am 1. Jänner: `k` Jahre sind `365 · k` Tage plus die Schaltjahre unter den Jahren `2000 + y` bis `2000 + y + k − 1`. -/
theorem jahre_laenge_jaenner_ober (y k : Nat) :
    toTag (plusJahre ⟨2000 + y, 1, 1⟩ k) = toTag ⟨2000 + y, 1, 1⟩ + 365 * k + (schaltjahreBis (y + k) - schaltjahreBis y) := by
  have hp : plusJahre ⟨2000 + y, 1, 1⟩ k = ⟨2000 + y + k, 1, 1⟩ := by
    simp only [plusJahre, plusMonate, mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    simp [tageImMonat]
  rw [hp]
  have := schaltjahreBis_mono y k
  simp [toTag, tageVorMonat, tageVorJahr_eq, show 2000 + y + k = 2000 + (y + k) by omega]
  omega

/-- **Die obere Schranke ist für jedes `k` scharf:** Es gibt einen Beginn am 1. Jänner eines Jahres 2000 bis 2399, bei dem die Frist
    von `k` Jahren genau `jahreObergrenzeAlle k` Tage lang ist. Zusammen mit `jahre_laenge_obergrenze_alle` ist
    `jahreObergrenzeAlle k` die größte mögliche Länge einer Frist von `k` Jahren. -/
theorem jahre_obergrenze_scharf (k : Nat) :
    ∃ y < 400, toTag (plusJahre ⟨2000 + y, 1, 1⟩ k) = toTag ⟨2000 + y, 1, 1⟩ + jahreObergrenzeAlle k := by
  obtain ⟨y, hy400, hy⟩ := schalttageMax_erreicht k
  refine ⟨y, hy400, ?_⟩
  rw [jahre_laenge_jaenner_ober]
  simp only [jahreObergrenzeAlle]
  omega

/-! ## Beispiele -/

/-- Beispiel zu `jahre_laenge_obergrenze_alle` und `jahre_obergrenze_scharf`: 104 Jahre ab dem 1. 1. 2301 sind 37 986 Tage (26 Schalttage),
    genau `jahreObergrenzeAlle 104` und gleich `jahreObergrenze 104`; 200 Jahre ab dem 1. 1. 2000 sind 73 049 Tage, einen weniger als
    `jahreObergrenze 200`; 400 Jahre ab dem 1. 1. 2000 sind 146 097 Tage (nicht 146 100); mehr als 146 097 kommt nie vor (`jahre_laenge_obergrenze_alle`). -/
theorem jahre_obergrenze_alle_beispiel :
    jahreObergrenzeAlle 104 = jahreObergrenze 104 ∧
    toTag (plusJahre ⟨2301, 1, 1⟩ 104) = toTag ⟨2301, 1, 1⟩ + jahreObergrenzeAlle 104 ∧
    jahreObergrenzeAlle 200 = 73049 ∧ jahreObergrenze 200 = 73050 ∧
    toTag (plusJahre ⟨2000, 1, 1⟩ 200) = toTag ⟨2000, 1, 1⟩ + jahreObergrenzeAlle 200 ∧
    jahreObergrenzeAlle 400 = 146097 ∧ jahreObergrenze 400 = 146100 := by
  decide +kernel

/-- Beispiel zu `schalttageMax_erreicht` und `schalttageMax_lt`: 200 Jahre ab 2000 haben 49 Schaltjahre (2100 fehlt), 204 Jahre
    höchstens 50 (`schalttageMax`), 400 Jahre höchstens 97, und zwischen den Jahren 100 und 500 sind es genau 97; die Grenze liegt bei 196 gegen 197 Jahre. -/
theorem schalttage_max_beispiel :
    schaltjahreBis 200 - schaltjahreBis 0 = 49 ∧ schalttageMax 200 = 49 ∧
    schalttageMax 204 = 50 ∧ schalttageMax 400 = 97 ∧
    schalttageMax 196 = (196 + 3) / 4 ∧ schalttageMax 197 < (197 + 3) / 4 ∧ schaltjahreBis 500 - schaltjahreBis 100 = 97 := by
  decide

end Datum
end AustrianLawLean.Grundlagen
