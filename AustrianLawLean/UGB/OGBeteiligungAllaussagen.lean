import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Offene Gesellschaft: Allaussagen zu Beteiligung und Nachschüssen (§ 109 UGB)

Keine Rechtsauskunft. Siehe README.

Fassung: wie in `UGB.OGAnmeldungBeteiligung` (RIS, geltende Fassung vom 16. Dezember 2026, UGB, Gesetzesnummer `10001702`, § 109: `NOR40165296`). Dieses Modul fügt dem
Modul keine Definition hinzu; es beweist für **beliebige** Eingaben, was `UGB.OGAnmeldungBeteiligung` an einzelnen Werten zeigt (`og_anmeldung_beteiligung_beispiele`,
`nachschuss_verteilung_beispiele`, `og_anmeldung_nachschuss_beispiele`, `nichtleistung_beispiele`).

Zitate (Wortlaut aus `UGB.OGAnmeldungBeteiligung`, dort gegen den RIS-Text geprüft):
* § 109 Abs 1 Satz 1: „Soweit die Gesellschafter nichts anderes vereinbart haben, bestimmt sich ihre Beteiligung an der Gesellschaft nach dem Verhältnis des Wertes der vereinbarten Einlagen (Kapitalanteil).“
* § 109 Abs 1 Satz 2: „Im Zweifel sind die Gesellschafter zu gleichen Teilen beteiligt.“
* § 109 Abs 4 Satz 1: „Auch ohne Vereinbarung im Gesellschaftsvertrag können die Gesellschafter mit Stimmenmehrheit die Leistung von Nachschüssen im Verhältnis ihrer Kapitalanteile beschließen, wenn die Fortführung der Gesellschaft sonst nicht möglich wäre.“
* § 109 Abs 4 Satz 2: „Ein Gesellschafter, der dem Beschluss nicht zugestimmt hat und den Nachschuss nicht leistet, kann innerhalb angemessener Frist aus der Gesellschaft austreten oder aufgrund einer Klage der übrigen Gesellschafter vom Gericht ausgeschlossen werden.“

## Was bewiesen ist

Voraussetzung der Sätze zur Verteilung: Summe der Kapitalanteile größer als null (nötig für `nachschuss_rest_lt`).

* **Verteilung der Nachschüsse** (`nachschussVerteilung`, Lesart: ganzzahlig abgerundet, ein Rest bleibt unverteilt; der Text nennt keine Rundung): Die Anteile summieren
  sich nie auf mehr als den beschlossenen Betrag (`nachschuss_summe_le`); der unverteilte Rest ist kleiner als die Zahl der Gesellschafter (`nachschuss_rest_lt`) und dieser
  Wert wird erreicht (`nachschuss_rest_scharf`); mehr Kapitalanteil bringt nie weniger Nachschuss, mehr beschlossener Betrag nie weniger Nachschuss je Gesellschafter.
* **Verhältnis zur Beteiligung:** Verteilt wird nach denselben Zählern wie die Beteiligung (`nachschuss_nach_beteiligung`); die Zähler der Beteiligung ergeben stets
  den Nenner (`beteiligung_zaehler_summe`).
* **Alle Kapitalanteile null:** Der Text sagt zum Verhältnis ‚null zu null‘ nichts. Das Modell (Division durch null ergibt in Lean null) verteilt dann nichts
  (`nachschuss_alle_null`); das ist ein Modellergebnis ‚nicht geregelt‘, kein ‚es besteht kein Nachschuss‘. `beteiligung` behandelt dieselbe Lage anders (`gleicheTeile`, Abs 1 Satz 2); beide Funktionen sind in diesem Punkt nicht aufeinander abgestimmt, die Lesart ist im Code entschieden, nicht offen gelassen (Wortlautfrage ohne Rechtssatz).
* **Offen und Wertungen:** `beteiligung` ist genau dann `.offen`, wenn ein Beitrag keinen bestimmten Wert hat (`beteiligung_offen_gdw`). `nachschusspflicht` ist genau
  dann `.besteht`, wenn die Pflicht im Vertrag steht oder beide Wertungen `ja` sind (`nachschusspflicht_besteht_gdw`), und genau dann `.offen`, wenn sie nicht im Vertrag
  steht, keine Wertung `nein` ist und eine `offen` ist (`nachschusspflicht_offen_gdw`); eine verneinte Wertung schlägt eine offene (`nachschusspflicht_nein_schlaegt_offen`).
* **Austritt und Ausschluss nach Abs 4 Satz 2:** Satz 2 erfasst genau den Personenkreis, der weder zugestimmt noch geleistet hat (`austritt_gdw`, `ausschluss_gdw`).

## Nicht modelliert

Rundung durch den Text (keine), Verteilung eines Rests, Stimmenmehrheit (`OGBeschlussfassung`), Frist des Austritts (Wertung), Rechtsfolge des Austritts (§ 109 Abs 4 Satz 4,
`stichtagAuseinandersetzung`).
-/

-- Modultabelle: § 109 Abs 1 und 4 UGB | `nachschuss_summe_le`, `nachschuss_rest_lt`, `nachschusspflicht_offen_gdw`

namespace AustrianLawLean.UGB.OGBeteiligungAllaussagen

open AustrianLawLean.UGB.OGAnmeldungBeteiligung
open AustrianLawLean.Grundlagen.Wertung

/-! ## Hilfssätze über Summen -/

/-- Hilfssatz (ausgewiesen: Induktion über die Liste): Ist jedes `f k` mit `S` multipliziert höchstens `g k`, gilt das auch für die Summen. -/
theorem summe_mul_le (S : Nat) (f g : Nat → Nat) (l : List Nat) (h : ∀ k ∈ l, f k * S ≤ g k) :
    (l.map f).sum * S ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun k hk => h k (by simp [hk]))
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    omega

/-- Hilfssatz (ausgewiesen): Ist `g k` jeweils kleiner als `(f k + 1)` mal `S`, gilt für die Summen `Σ g + Länge ≤ (Σ f + Länge) · S`. -/
theorem summe_lt_mul (S : Nat) (f g : Nat → Nat) (l : List Nat) (h : ∀ k ∈ l, g k < (f k + 1) * S) :
    (l.map g).sum + l.length ≤ ((l.map f).sum + l.length) * S := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun k hk => h k (by simp [hk]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have : ((f a + (t.map f).sum) + (t.length + 1)) * S = (f a + 1) * S + ((t.map f).sum + t.length) * S := by
      rw [← Nat.add_mul]; congr 1; omega
    rw [this]
    omega

/-- Hilfssatz (ausgewiesen): Die Summe der mit `b` multiplizierten Kapitalanteile ist `b` mal die Summe. -/
theorem summe_mul_links (b : Nat) (ks : List Nat) : (ks.map (fun k => b * k)).sum = b * ks.sum := by
  induction ks with
  | nil => simp
  | cons a t ih => simp [Nat.mul_add, ih]

/-! ## Verteilung der Nachschüsse (§ 109 Abs 4 Satz 1) -/

/-- **Die verteilten Nachschüsse übersteigen den beschlossenen Betrag nie** (für jede Liste von Kapitalanteilen mit positiver Summe und jeden Betrag).
    @key p109/abs4/satz1 -/
theorem nachschuss_summe_le (betrag : Nat) (ks : List Nat) (hS : 0 < ks.sum) :
    (nachschussVerteilung betrag ks).sum ≤ betrag := by
  have h := summe_mul_le ks.sum (fun k => betrag * k / ks.sum) (fun k => betrag * k) ks
    (fun k _ => by simpa [Nat.mul_comm] using Nat.mul_div_le (betrag * k) ks.sum)
  have hsum := summe_mul_links betrag ks
  unfold nachschussVerteilung
  rw [hsum] at h
  exact Nat.le_of_mul_le_mul_right h hS

/-- **Der unverteilte Rest ist kleiner als die Zahl der Gesellschafter** (nie mehr als `n - 1` Cent bei `n` Gesellschaftern; Lesart: Abrundung).
    @key p109/abs4/satz1 -/
theorem nachschuss_rest_lt (betrag : Nat) (ks : List Nat) (hS : 0 < ks.sum) :
    betrag < (nachschussVerteilung betrag ks).sum + ks.length := by
  have h := summe_lt_mul ks.sum (fun k => betrag * k / ks.sum) (fun k => betrag * k) ks
    (fun k _ => by
      have h1 := Nat.div_add_mod (betrag * k) ks.sum
      have h2 := Nat.mod_lt (betrag * k) hS
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (betrag * k / ks.sum)]
      omega)
  have hsum := summe_mul_links betrag ks
  have hn : 0 < ks.length := by
    cases ks with
    | nil => simp at hS
    | cons a t => simp
  unfold nachschussVerteilung
  rw [hsum] at h
  by_cases hc : betrag < (ks.map (fun k => betrag * k / ks.sum)).sum + ks.length
  · exact hc
  · exfalso
    have h3 : ((ks.map (fun k => betrag * k / ks.sum)).sum + ks.length) * ks.sum ≤ betrag * ks.sum :=
      Nat.mul_le_mul_right _ (by omega)
    have h4 : 1 * ks.sum ≤ ks.length * ks.sum := Nat.mul_le_mul_right _ hn
    omega

/-- Zu `nachschuss_summe_le` und `nachschuss_rest_lt`: 1000 Cent auf [60, 40] ohne Rest; 100 Cent auf drei gleiche Anteile mit Rest 1. -/
example : (nachschussVerteilung 1000 [60, 40]).sum = 1000 ∧ (nachschussVerteilung 100 [1, 1, 1]).sum = 99 ∧ 100 < 99 + 3 := by decide

/-- **Der Rest `Länge - 1` wird erreicht** (die Schranke von `nachschuss_rest_lt` ist scharf): Bei `n + 1` gleichen Kapitalanteilen und dem Betrag `n` werden null Cent verteilt
    (Summe 0, Länge `n + 1`), der Rest ist also `n = Länge - 1`. Für jedes `n` bewiesen. -/
theorem nachschuss_rest_scharf (n : Nat) :
    (nachschussVerteilung n (List.replicate (n + 1) 1)).sum = 0 ∧ (List.replicate (n + 1) 1).length = n + 1 := by
  refine ⟨?_, by simp⟩
  have hs : (List.replicate (n + 1) 1).sum = n + 1 := by simp
  unfold nachschussVerteilung
  rw [hs]
  have hz : ∀ m : Nat, ((List.replicate m 1).map (fun k => n * k / (n + 1))).sum = 0 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [List.replicate_succ, List.map_cons, List.sum_cons, ih]
      simp [Nat.div_eq_of_lt (Nat.lt_succ_self n)]
  have := hz (n + 1)
  simpa using this

/-- Zu `nachschuss_rest_scharf`: Betrag 4 auf fünf gleiche Anteile: jeder null, Rest 4. -/
example : nachschussVerteilung 4 (List.replicate 5 1) = [0, 0, 0, 0, 0] := by decide

/-- **Mehr Kapitalanteil, nie weniger Nachschuss** (Rechenausdruck `betrag * k / S` des Anteils in `nachschussVerteilung`, bei gleicher Summe `S`; ausgewiesen: er entfaltet die Division).
    @key p109/abs4/satz1 -/
theorem nachschuss_anteil_mono_kapital (betrag S k k' : Nat) (h : k ≤ k') : betrag * k / S ≤ betrag * k' / S :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Ein höherer beschlossener Betrag bringt jedem Gesellschafter nie weniger** (Rechenausdruck des Anteils; ausgewiesen). -/
theorem nachschuss_anteil_mono_betrag (b b' S k : Nat) (h : b ≤ b') : b * k / S ≤ b' * k / S :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Zu den beiden Monotonie-Sätzen: bei Summe 100 bringen 30 von 1000 Cent 300, 40 bringen 400; 1000 Cent bringen 300, 1100 bringen 330. -/
example : 1000 * 30 / 100 = 300 ∧ 1000 * 40 / 100 = 400 ∧ 1100 * 30 / 100 = 330 := by decide

/-- **Alle Kapitalanteile null: das Modell verteilt nichts** (Rechenartefakt: Division durch null). Der Text sagt zum Verhältnis ‚null zu null‘ nichts; das Ergebnis
    ‚nichts verteilt‘ ist nicht ‚kein Nachschuss geschuldet‘. Der ganze Betrag bleibt unverteilt. -/
theorem nachschuss_alle_null (betrag : Nat) (ks : List Nat) (h : ks.sum = 0) :
    nachschussVerteilung betrag ks = ks.map (fun _ => 0) := by
  unfold nachschussVerteilung
  rw [h]
  simp

/-- Zu `nachschuss_alle_null`: Betrag 500 auf zwei Kapitalanteile 0 und 0. -/
example : nachschussVerteilung 500 [0, 0] = [0, 0] ∧ (nachschussVerteilung 500 [0, 0]).sum = 0 := by decide

/-! ## Beteiligung (§ 109 Abs 1) -/

/-- Hilfssatz (ausgewiesen): Alle Kapitalanteile haben einen bestimmten Wert genau dann, wenn kein Beitrag `none` ist. -/
theorem alle_bestimmt_gdw (bs : List Beitrag) :
    (bs.map Beitrag.kapitalanteil).all Option.isSome = true ↔ ¬ ∃ b ∈ bs, b.kapitalanteil = none := by
  simp [List.all_eq_true, Option.isSome_iff_ne_none]

/-- **Die Zähler der Beteiligung ergeben den Nenner, und der Nenner ist positiv** (für jede Liste von Beiträgen; im Kern Entfaltung der Definition, ausgewiesen).
    @key p109/abs1/satz1 -/
theorem beteiligung_zaehler_summe (bs : List Beitrag) (z : List Nat) (n : Nat)
    (h : beteiligung bs = .nachKapitalanteilen z n) : z.sum = n ∧ 0 < n := by
  unfold beteiligung at h
  dsimp only at h
  by_cases h1 : (bs.map Beitrag.kapitalanteil).all Option.isSome = true
  · simp only [h1, ↓reduceIte] at h
    by_cases h2 : ((List.filterMap id (bs.map Beitrag.kapitalanteil)).sum == 0) = true
    · simp only [h2, ↓reduceIte] at h; cases h
    · simp only [h2] at h
      injection h with e1 e2
      subst e1; subst e2
      exact ⟨rfl, Nat.pos_of_ne_zero (by simpa using h2)⟩
  · simp only [h1] at h; cases h

/-- **Die Beteiligung ist genau dann offen, wenn ein Beitrag keinen bestimmten Wert hat** (Arbeitsgesellschafter ohne zugebilligten Kapitalanteil).
    @key p109/abs1/satz1 -/
theorem beteiligung_offen_gdw (bs : List Beitrag) :
    beteiligung bs = .offen ↔ ∃ b ∈ bs, b.kapitalanteil = none := by
  have key := alle_bestimmt_gdw bs
  unfold beteiligung
  dsimp only
  by_cases h1 : (bs.map Beitrag.kapitalanteil).all Option.isSome = true
  · simp only [h1, ↓reduceIte]
    have h1' := key.mp h1
    simp only [h1', iff_false]
    split <;> intro h <;> cases h
  · simp only [h1]
    have : ∃ b ∈ bs, b.kapitalanteil = none := by
      by_cases hx : ∃ b ∈ bs, b.kapitalanteil = none
      · exact hx
      · exact absurd (key.mpr hx) h1
    simp [this]

/-- Zu `beteiligung_zaehler_summe` und `beteiligung_offen_gdw`. -/
example : beteiligung [.einlage 300, .einlage 100] = .nachKapitalanteilen [300, 100] 400 ∧ 300 + 100 = 400 ∧
    beteiligung [.einlage 100, .dienste none] = .offen := by decide

/-- **Die Nachschüsse werden (ausgewiesen: Entfaltung der Definition) nach denselben Zählern verteilt wie die Beteiligung bestimmt ist** (Abs 4 Satz 1 „im Verhältnis ihrer Kapitalanteile“, Lesart: der Kapitalanteil
    nach Abs 1 Satz 1): Wo die Beteiligung nach Kapitalanteilen bestimmt ist, ist die Verteilung `betrag * zähler / nenner` je Gesellschafter.
    @key p109/abs4/satz1 -/
theorem nachschuss_nach_beteiligung (bs : List Beitrag) (z : List Nat) (n : Nat) (betrag : Nat)
    (h : beteiligung bs = .nachKapitalanteilen z n) :
    nachschussVerteilung betrag z = z.map (fun k => betrag * k / n) := by
  have := (beteiligung_zaehler_summe bs z n h).1
  unfold nachschussVerteilung
  rw [this]

/-- Zu `nachschuss_nach_beteiligung`: Einlagen 300 und 100, Nachschuss 80: 60 und 20. -/
example : nachschussVerteilung 80 [300, 100] = [60, 20] := by decide

/-! ## Nachschusspflicht und Austritt (§ 109 Abs 4 Satz 1 und 2) -/

/-- **Die Nachschusspflicht besteht genau dann, wenn sie im Vertrag steht oder beide Wertungen bejaht sind** (alle Eingaben, vollständig durchgerechnet).
    @key p109/abs3, p109/abs4/satz1 -/
theorem nachschusspflicht_besteht_gdw (v : Bool) (s f : Wertung) :
    nachschusspflicht v s f = .besteht ↔ (v = true ∨ (s = .ja ∧ f = .ja)) := by
  cases v <;> cases s <;> cases f <;> decide

/-- **Die Nachschusspflicht ist genau dann offen, wenn sie nicht im Vertrag steht, keine Wertung verneint ist und mindestens eine offen ist.**
    @key p109/abs4/satz1 -/
theorem nachschusspflicht_offen_gdw (v : Bool) (s f : Wertung) :
    nachschusspflicht v s f = .offen ↔ (v = false ∧ s ≠ .nein ∧ f ≠ .nein ∧ (s = .offen ∨ f = .offen)) := by
  cases v <;> cases s <;> cases f <;> decide

/-- **Eine verneinte Wertung schlägt eine offene** (‚feststehend schlägt offen‘): Steht eine der beiden Voraussetzungen des Abs 4 Satz 1 fest nicht vor und ist die Pflicht nicht
    im Vertrag vereinbart, ist das Ergebnis `.keine`, auch wenn die andere Wertung offen ist.
    @key p109/abs4/satz1 -/
theorem nachschusspflicht_nein_schlaegt_offen (s f : Wertung) (h : s = .nein ∨ f = .nein) :
    nachschusspflicht false s f = .keine := by
  cases s <;> cases f <;> simp_all <;> decide

/-- **Eine Vereinbarung im Gesellschaftsvertrag geht vor** (ausgewiesen: Entfaltung der Definition): Steht die Pflicht im Vertrag, besteht sie bei jeder Wertung (Annahme des Moduls `OGAnmeldungBeteiligung`, § 108). -/
theorem nachschusspflicht_vertrag_vorrang (s f : Wertung) : nachschusspflicht true s f = .besteht := by
  cases s <;> cases f <;> decide

/-- Zu den vier Sätzen: Beispiele für jeden Ausgang. -/
example : nachschusspflicht false .ja .ja = .besteht ∧ nachschusspflicht false .ja .offen = .offen ∧
    nachschusspflicht false .nein .offen = .keine ∧ nachschusspflicht true .nein .nein = .besteht := by decide

/-- **Austritt: Satz 2 erfasst genau den Personenkreis, der weder zugestimmt noch geleistet hat** (ob das Recht besteht, hängt dann noch an der Wertung ‚angemessene Frist‘, `austritt_reicht_wertung_durch`) (für alle Eingaben; sonst `none`, ‚Satz 2 gibt das Recht nicht‘, nicht ‚kein Recht‘).
    @key p109/abs4/satz2 -/
theorem austritt_gdw (z g : Bool) (w : Wertung) :
    austrittNachSatz2 z g w ≠ none ↔ (z = false ∧ g = false) := by
  cases z <;> cases g <;> simp [austrittNachSatz2]

/-- **Ausschluss: derselbe Personenkreis** (für alle Eingaben). -/
theorem ausschluss_gdw (z g k : Bool) :
    ausschlussVoraussetzungen z g k ≠ none ↔ (z = false ∧ g = false) := by
  cases z <;> cases g <;> simp [ausschlussVoraussetzungen]

/-- **Wer nicht zugestimmt und nicht geleistet hat, hat das Recht genau so weit, wie die Frist angemessen ist** (die Wertung wird unverändert durchgereicht, nie entschieden). -/
theorem austritt_reicht_wertung_durch (w : Wertung) : austrittNachSatz2 false false w = some w := by
  simp [austrittNachSatz2]

/-- Zu `austritt_gdw` und `ausschluss_gdw`: jeder der vier Fälle. -/
example : austrittNachSatz2 false false .offen = some .offen ∧ austrittNachSatz2 true false .ja = none ∧
    austrittNachSatz2 false true .ja = none ∧ austrittNachSatz2 true true .ja = none ∧
    ausschlussVoraussetzungen false false true = some true := by decide

end AustrianLawLean.UGB.OGBeteiligungAllaussagen
