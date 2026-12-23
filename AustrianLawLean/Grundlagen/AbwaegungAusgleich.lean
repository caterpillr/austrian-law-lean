import AustrianLawLean.Grundlagen.Abwaegung

/-!
# Ausgleich im beweglichen System: was aus Präjudizien ohne Gewichte folgt (Issue #396, teilweise)

Fassung: RIS, Rechtsprechung wie in `Grundlagen.Abwaegung` (Stand 10. Dezember 2026, CC BY 4.0). Für dieses Modul ist nichts neu abgefragt.
Dokumentnummer: § 879 ABGB `NOR12018602`.

`Grundlagen.Abwaegung` entscheidet nur nach Dominanz (`staerkerFuer`) und bildet den Ausgleich nicht ab, den OGH RS0023237 so beschreibt:
»dass das größere Gewicht des einen Moments das des anderen ausgleicht« (zur Pistensicherungspflicht; die Übertragung auf die
Familienbürgschaft der Beispiele ist **Analogie**, für sie nennt RS0113490 ein bewegliches System). Hier steht, was man darüber **ohne erfundene Gewichte** sagen kann.

## Zwei Annahmen, zwei Antworten

* **Nur Monotonie** (`Monoton`, die Annahme von `Grundlagen.Abwaegung`): Eine Entscheidungsregel ist jede Funktion auf den Fällen, die bei
  einem Fall, der mindestens so stark für ‚ja‘ spricht, nicht von ‚ja‘ auf ‚nein‘ wechselt, und die die Präjudizien richtig wiedergibt
  (`Vertraeglich`). Gibt es eine solche Regel, so stimmen **alle** im neuen Fall genau dann in `e` überein, wenn ein Präjudiz den Fall für `e`
  deckt (`monoton_einig_gdw`), und `abwaegung` ist genau dann `ja` bzw. `nein`, wenn alle diese Regeln so entscheiden (`abwaegung_exakt`). Dominanz ist also nicht bloß vorsichtig:
  Mehr folgt aus der Monotonie allein nicht. (Beides setzt voraus, dass es überhaupt eine monotone, verträgliche Regel gibt.) Wer mehr entscheiden will, braucht eine weitere Annahme.
* **Zusätzlich Additivität** (`additiv`, **Lesart**, steht in keinem gelesenen Rechtssatz): Jeder Faktor hat ein unbekanntes Gewicht (`Nat`),
  ‚ja‘ gilt, wenn die Summe der Pro-Gewichte minus die der Contra-Gewichte eine unbekannte Schwelle (`Int`) übersteigt. Kein Gewicht und keine
  Schwelle wird gewählt: Ein Schluss gilt nur, wenn er für **alle** mit den Präjudizien verträglichen Gewichte und Schwellen gilt. Dafür
  genügt ein **Zertifikat** aus Präjudizien (`AusgleichJa`, `AusgleichNein`): Man zählt Ja-Fälle zusammen, zieht Nein-Fälle ab und findet den
  neuen Fall darin wieder (`ausgleich_ja`, `ausgleich_nein`).

## Befunde

Alle im Modell, unter den genannten Annahmen; die Fälle sind **erfunden**.

* **Dominanz ist vollständig für die Monotonie**, sofern es eine monotone, verträgliche Regel gibt (`monoton_einig_gdw`, `abwaegung_exakt`,
  `abwaegung_offen_gdw`).
* **Präjudizien können monoton erklärbar, additiv aber unerklärbar sein** (`vierter_nicht_additiv`). Dann gelten die Sätze über Zertifikate
  nur leer: Sie setzen eine verträgliche additive Regel voraus, und ein Zertifikat für ‚ja‘ prüft nicht, ob es eine gibt.
* **Additivität entscheidet mehr** (`beispiel_ausgleich`): Reichen ‚keine Haftungsgrenze mit Überrumpelung‘ und ‚Verharmlosung mit
  Zwangslage‘ für ‚sittenwidrig‘, ‚keine Haftungsgrenze mit Verharmlosung‘ aber nicht, so folgt für ‚Überrumpelung mit Zwangslage‘ bei
  Additivität ‚ja‘, obwohl kein Präjudiz den Fall deckt. Ohne Additivität gibt es eine monotone, verträgliche Regel mit ‚nein‘
  (`ohne_additivitaet_offen`).
* **Dominanz ist ein Sonderfall des Zertifikats** (`ausgleichJa_von_deckt`, `ausgleichNein_von_deckt`).
* **Auch Additivität löst nicht jeden Fall** (`n3_bleibt_offen`): Für `Sittenwidrigkeit.fallN3` (Überrumpelung gegen Eigeninteresse) gibt es zu
  den Präjudizien A und B zwei verträgliche Gewichtungen mit verschiedenem Ergebnis.

## Nicht modelliert

* Faktoren außerhalb der Liste `U` zählen in `additiv` nicht, und ein Zertifikat prüft sie nicht. Alle Aussagen über additive Regeln gelten
  für die Faktoren in `U`; die Anwendung verwendet den ganzen Katalog (`Sittenwidrigkeit.alleFaktoren`).
* Die **Vollständigkeit** des Zertifikats: Ob es immer eines gibt, wenn alle verträglichen Gewichtungen übereinstimmen (Dualität der linearen
  Ungleichungen, Farkas), ist hier nicht bewiesen. Fehlt ein Zertifikat, folgt daraus nichts.
* Reellwertige Gewichte: Die Sätze quantifizieren über natürliche Gewichte und ganzzahlige Schwellen.
* Abstufungen eines Kriteriums (»Je weniger« … »umso geringer«, RS0107723): Ein Faktor liegt vor oder nicht.
* Ob das Recht additiv abwägt. Das bleibt die offene Frage aus Issue #396; dafür braucht es Entscheidungstexte, die einen Ausgleich vornehmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ausgleich im beweglichen System (OGH RS0023237): was aus Präjudizien bei Monotonie und bei Additivität (Lesart) folgt | `monoton_einig_gdw`, `abwaegung_exakt`, `ausgleich_ja`, `ausgleich_nein`, `beispiel_ausgleich`

namespace AustrianLawLean.Grundlagen.Abwaegung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)

variable {K : Type}

/-! ## Nur Monotonie: Dominanz ist genau richtig -/

/-- Annahme Monotonie: Sagt die Regel `f` bei `alt` ‚ja‘, dann auch bei jedem Fall, der mindestens so stark für ‚ja‘ spricht. -/
def Monoton (f : Fall K → Bool) : Prop := ∀ alt neu, staerkerFuer true neu alt → f alt = true → f neu = true

/-- Die Regel `f` gibt jedes Präjudiz richtig wieder. -/
def Vertraeglich (ps : List (Praejudiz K)) (f : Fall K → Bool) : Prop := ∀ p ∈ ps, f p.fall = p.ergebnis

/-- **Satz:** Eine monotone Regel entscheidet jeden gedeckten Fall wie das Präjudiz, für ‚ja‘ und für ‚nein‘. -/
theorem deckt_bindet {ps : List (Praejudiz K)} {f : Fall K → Bool} (hm : Monoton f) (hv : Vertraeglich ps f)
    {p : Praejudiz K} (hp : p ∈ ps) {neu : Fall K} {e : Bool} (hd : p.deckt neu e) : f neu = e := by
  obtain ⟨he, hs⟩ := hd
  have hf : f p.fall = e := (hv p hp).trans he
  cases e
  · cases hn : f neu
    · rfl
    · have := hm neu p.fall ((staerkerFuer_dual neu p.fall false).2 hs) hn
      rw [hf] at this; cases this
  · exact hm p.fall neu hs hf

variable [DecidableEq K]

/-- **Satz (Vollständigkeit der Dominanz):** Gibt es überhaupt eine monotone, verträgliche Regel und deckt kein Präjudiz den Fall für `e`,
    so gibt es eine monotone, verträgliche Regel, die ihn anders als `e` entscheidet. -/
theorem ungedeckt_hat_gegenregel (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool)
    (hex : ∃ f, Monoton f ∧ Vertraeglich ps f) (h : ¬ ∃ p ∈ ps, p.deckt neu e) :
    ∃ f, Monoton f ∧ Vertraeglich ps f ∧ f neu = !e := by
  obtain ⟨f0, hm0, hv0⟩ := hex
  cases e
  · refine ⟨fun x => !(ps.any fun p => !p.ergebnis && decide (staerkerFuer false x p.fall)), ?_, ?_, ?_⟩
    · intro alt n hs halt
      cases hn : (ps.any fun p => !p.ergebnis && decide (staerkerFuer false n p.fall))
      · simp only [hn, Bool.not_false]
      · obtain ⟨p, hp, hq⟩ := List.any_eq_true.1 hn
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hq
        have : (ps.any fun p => !p.ergebnis && decide (staerkerFuer false alt p.fall)) = true :=
          List.any_eq_true.2 ⟨p, hp, by
            simp only [Bool.and_eq_true, decide_eq_true_eq]
            exact ⟨hq.1, staerkerFuer_trans false ((staerkerFuer_dual alt n false).1 hs) hq.2⟩⟩
        simp [this] at halt
    · intro p hp
      cases he : p.ergebnis
      · have : (ps.any fun q => !q.ergebnis && decide (staerkerFuer false p.fall q.fall)) = true :=
          List.any_eq_true.2 ⟨p, hp, by simp [he, staerkerFuer_refl]⟩
        simp only [this, Bool.not_true]
      · cases hn : (ps.any fun q => !q.ergebnis && decide (staerkerFuer false p.fall q.fall))
        · simp only [hn, Bool.not_false]
        · obtain ⟨q, hq, hc⟩ := List.any_eq_true.1 hn
          simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hc
          have h1 := deckt_bindet hm0 hv0 hq (neu := p.fall) (e := false) ⟨hc.1, hc.2⟩
          rw [hv0 p hp, he] at h1; cases h1
    · have : (ps.any fun p => !p.ergebnis && decide (staerkerFuer false neu p.fall)) = false := by
        cases hn : (ps.any fun p => !p.ergebnis && decide (staerkerFuer false neu p.fall))
        · rfl
        · obtain ⟨p, hp, hc⟩ := List.any_eq_true.1 hn
          simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hc
          exact absurd ⟨p, hp, hc.1, hc.2⟩ h
      simp only [this, Bool.not_false]
  · refine ⟨fun x => ps.any fun p => p.ergebnis && decide (staerkerFuer true x p.fall), ?_, ?_, ?_⟩
    · intro alt n hs halt
      obtain ⟨p, hp, hc⟩ := List.any_eq_true.1 halt
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact List.any_eq_true.2 ⟨p, hp, by
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨hc.1, staerkerFuer_trans true hs hc.2⟩⟩
    · intro p hp
      cases he : p.ergebnis
      · cases hn : (ps.any fun q => q.ergebnis && decide (staerkerFuer true p.fall q.fall))
        · exact hn
        · obtain ⟨q, hq, hc⟩ := List.any_eq_true.1 hn
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
          have h1 := deckt_bindet hm0 hv0 hq (neu := p.fall) (e := true) ⟨hc.1, hc.2⟩
          rw [hv0 p hp, he] at h1; cases h1
      · exact List.any_eq_true.2 ⟨p, hp, by simp [he, staerkerFuer_refl]⟩
    · cases hn : (ps.any fun p => p.ergebnis && decide (staerkerFuer true neu p.fall))
      · exact hn
      · obtain ⟨p, hp, hc⟩ := List.any_eq_true.1 hn
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        exact absurd ⟨p, hp, hc.1, hc.2⟩ h

/-- **Hauptsatz:** Gibt es eine monotone, verträgliche Regel, so entscheiden **alle** solchen Regeln den neuen Fall mit `e` genau dann, wenn
    ein Präjudiz ihn für `e` deckt. -/
theorem monoton_einig_gdw (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool) (hex : ∃ f, Monoton f ∧ Vertraeglich ps f) :
    (∀ f, Monoton f → Vertraeglich ps f → f neu = e) ↔ ∃ p ∈ ps, p.deckt neu e := by
  constructor
  · intro h
    refine Decidable.byContradiction fun hn => ?_
    obtain ⟨f, hm, hv, hf⟩ := ungedeckt_hat_gegenregel ps neu e hex hn
    rw [h f hm hv] at hf
    cases e <;> cases hf
  · rintro ⟨p, hp, hd⟩ f hm hv
    exact deckt_bindet hm hv hp hd

/-- **Satz (`abwaegung` ist exakt):** Gibt es eine monotone, verträgliche Regel, so ist die Abwägung genau dann `ja` bzw. `nein`, wenn alle
    monotonen, verträglichen Regeln so entscheiden. Ohne eine solche Regel (widersprüchliche Präjudizien) gilt der Satz nicht. -/
theorem abwaegung_exakt (ps : List (Praejudiz K)) (neu : Fall K) (e : Bool) (hex : ∃ f, Monoton f ∧ Vertraeglich ps f) :
    abwaegung ps neu = ofBool e ↔ ∀ f, Monoton f → Vertraeglich ps f → f neu = e := by
  rw [monoton_einig_gdw ps neu e hex]
  constructor
  · intro h; exact (nie_umgekehrt ps neu e h).1
  · rintro ⟨p, hp, hd⟩
    refine a_fortiori ps neu e p hp hd ?_
    rintro ⟨q, hq, hd'⟩
    obtain ⟨f, hm, hv⟩ := hex
    have h1 := deckt_bindet hm hv hp hd
    rw [deckt_bindet hm hv hq hd'] at h1
    cases e <;> cases h1

/-- **Satz (offen):** Unter derselben Voraussetzung ist die Abwägung genau dann `offen`, wenn zwei monotone, verträgliche Regeln den Fall
    verschieden entscheiden. -/
theorem abwaegung_offen_gdw (ps : List (Praejudiz K)) (neu : Fall K) (hex : ∃ f, Monoton f ∧ Vertraeglich ps f) :
    abwaegung ps neu = .offen ↔
      (∃ f, Monoton f ∧ Vertraeglich ps f ∧ f neu = true) ∧ (∃ f, Monoton f ∧ Vertraeglich ps f ∧ f neu = false) := by
  have einig : ∀ e, (¬ ∃ f, Monoton f ∧ Vertraeglich ps f ∧ f neu = !e) → abwaegung ps neu = ofBool e := by
    intro e h
    refine (abwaegung_exakt ps neu e hex).2 fun f hm hv => ?_
    cases hf : f neu <;> cases e <;> first | rfl | exact absurd ⟨f, hm, hv, hf⟩ h
  constructor
  · intro h
    constructor
    · refine Classical.byContradiction fun hn => ?_
      have := einig false hn
      rw [h] at this; cases this
    · refine Classical.byContradiction fun hn => ?_
      have := einig true hn
      rw [h] at this; cases this
  · rintro ⟨⟨f, hm, hv, hf⟩, ⟨g, hm', hv', hg⟩⟩
    cases h : abwaegung ps neu
    · have := (abwaegung_exakt ps neu true hex).1 h g hm' hv'
      rw [hg] at this; cases this
    · have := (abwaegung_exakt ps neu false hex).1 h f hm hv
      rw [hf] at this; cases this
    · rfl

/-! ## Zusätzlich Additivität: Gewichte unbekannt -/

/-- Das Gewicht des Faktors `x` im Fall `f`: null, wenn er nicht vorliegt, sonst `w x` mit dem Vorzeichen seiner Richtung. -/
def beitrag (w : Faktor K → Nat) (x : Faktor K) (f : Fall K) : Int :=
  if x ∈ f then (match x.richtung with | .pro => (w x : Int) | .contra => -(w x : Int)) else 0

/-- Summe der Beiträge über die Faktoren `U`. Ein im Fall doppelt genannter Faktor zählt einmal, ein in `U`
    doppelt genannter zweimal (`U` ist ohne Wiederholungen gedacht); Faktoren außerhalb von `U` zählen nicht. -/
def punkte (w : Faktor K → Nat) : List (Faktor K) → Fall K → Int
  | [], _ => 0
  | x :: U, f => beitrag w x f + punkte w U f

/-- **Lesart Additivität:** ‚ja‘ genau dann, wenn die Punkte die Schwelle `t` übersteigen. -/
def additiv (w : Faktor K → Nat) (U : List (Faktor K)) (t : Int) : Fall K → Bool := fun f => decide (t < punkte w U f)

/-- **Satz:** Jede additive Regel ist monoton. Additivität ist also eine Verschärfung der Monotonie. -/
theorem additiv_monoton (w : Faktor K → Nat) (U : List (Faktor K)) (t : Int) : Monoton (additiv w U t) := by
  intro alt neu hs h
  have hle : punkte w U alt ≤ punkte w U neu := by
    clear h
    induction U with
    | nil => exact Int.le_refl _
    | cons x U ih =>
      refine Int.add_le_add ?_ ih
      unfold beitrag
      cases hr : x.richtung
      · have h1 := hs.1 x
        by_cases ha : x ∈ alt
        · simp [ha, h1 ha (by simp [hr, Richtung.fuer])]
        · by_cases hn : x ∈ neu <;> simp [ha, hn]
      · have h2 := hs.2 x
        by_cases hn : x ∈ neu
        · simp [hn, h2 hn (by simp [hr, Richtung.fuer, Richtung.gegenteil])]
        · by_cases ha : x ∈ alt <;> simp [ha, hn]
  simp only [additiv, decide_eq_true_eq] at h ⊢
  omega

/-- In wie vielen Fällen der Liste der Faktor vorliegt. -/
def zaehl (x : Faktor K) (L : List (Fall K)) : Nat := L.countP fun f => decide (x ∈ f)

/-- **Zertifikat für ‚ja‘:** `k`-mal der neue Fall spricht mindestens so stark für ‚ja‘ wie die Fälle `ja` abzüglich der Fälle `nein`,
    Faktor für Faktor gezählt. -/
def AusgleichJa (U : List (Faktor K)) (neu : Fall K) (ja nein : List (Fall K)) (k : Nat) : Prop :=
  ∀ x ∈ U, match x.richtung with
    | .pro => zaehl x ja ≤ zaehl x nein + k * (if x ∈ neu then 1 else 0)
    | .contra => zaehl x nein + k * (if x ∈ neu then 1 else 0) ≤ zaehl x ja

/-- **Zertifikat für ‚nein‘:** `k`-mal der neue Fall spricht höchstens so stark für ‚ja‘ wie die Fälle `nein` abzüglich der Fälle `ja`. -/
def AusgleichNein (U : List (Faktor K)) (neu : Fall K) (ja nein : List (Fall K)) (k : Nat) : Prop :=
  ∀ x ∈ U, match x.richtung with
    | .pro => zaehl x ja + k * (if x ∈ neu then 1 else 0) ≤ zaehl x nein
    | .contra => zaehl x nein ≤ zaehl x ja + k * (if x ∈ neu then 1 else 0)

instance (U : List (Faktor K)) (neu : Fall K) (ja nein : List (Fall K)) (k : Nat) : Decidable (AusgleichJa U neu ja nein k) :=
  have : ∀ x : Faktor K, Decidable (match x.richtung with
      | .pro => zaehl x ja ≤ zaehl x nein + k * (if x ∈ neu then 1 else 0)
      | .contra => zaehl x nein + k * (if x ∈ neu then 1 else 0) ≤ zaehl x ja) := fun x => by
    cases x.richtung <;> infer_instance
  by unfold AusgleichJa; infer_instance

instance (U : List (Faktor K)) (neu : Fall K) (ja nein : List (Fall K)) (k : Nat) : Decidable (AusgleichNein U neu ja nein k) :=
  have : ∀ x : Faktor K, Decidable (match x.richtung with
      | .pro => zaehl x ja + k * (if x ∈ neu then 1 else 0) ≤ zaehl x nein
      | .contra => zaehl x nein ≤ zaehl x ja + k * (if x ∈ neu then 1 else 0)) := fun x => by
    cases x.richtung <;> infer_instance
  by unfold AusgleichNein; infer_instance

/-- Summe der Punkte einer Liste von Fällen. -/
def summe (w : Faktor K → Nat) (U : List (Faktor K)) (L : List (Fall K)) : Int := (L.map (punkte w U)).sum

private theorem summe_nil_faktoren (w : Faktor K → Nat) (L : List (Fall K)) : summe w [] L = 0 := by
  induction L with
  | nil => rfl
  | cons f L ih =>
    simp only [summe, List.map_cons, List.sum_cons, punkte] at ih ⊢
    omega

private theorem summe_cons (w : Faktor K → Nat) (x : Faktor K) (U : List (Faktor K)) (L : List (Fall K)) :
    summe w (x :: U) L
      = (match x.richtung with | .pro => (w x : Int) | .contra => -(w x : Int)) * (zaehl x L : Int) + summe w U L := by
  induction L with
  | nil => simp [summe, zaehl]
  | cons f L ih =>
    have hz : (zaehl x (f :: L) : Int) = zaehl x L + (if x ∈ f then 1 else 0) := by
      by_cases h : x ∈ f <;> simp [zaehl, h]
    have hs : ∀ V, summe w V (f :: L) = punkte w V f + summe w V L := fun V => by simp [summe]
    rw [hs, hs, ih, hz, Int.mul_add]
    simp only [punkte, beitrag]
    by_cases h : x ∈ f <;> simp only [h, ite_true, ite_false, Int.mul_one, Int.mul_zero] <;> omega

private theorem bilanz_ja (w : Faktor K → Nat) {neu : Fall K} {ja nein : List (Fall K)} {k : Nat} (U : List (Faktor K))
    (h : AusgleichJa U neu ja nein k) : summe w U ja ≤ summe w U nein + (k : Int) * punkte w U neu := by
  induction U with
  | nil => simp [summe_nil_faktoren, punkte]
  | cons x U ih =>
    have ih := ih fun y hy => h y (List.mem_cons_of_mem _ hy)
    have hx := h x List.mem_cons_self
    rw [summe_cons, summe_cons]
    simp only [punkte, beitrag, Int.mul_add]
    cases hr : x.richtung <;> simp only [hr] at hx ⊢
    · have := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.2 hx) (Int.natCast_nonneg (w x))
      by_cases hm : x ∈ neu <;>
        simp only [hm, ite_true, ite_false, Nat.mul_one, Nat.mul_zero, Nat.add_zero, Int.natCast_add, Int.mul_add, Int.mul_zero]
          at this ⊢ <;> (try rw [Int.mul_comm (k : Int) (w x : Int)]) <;> omega
    · have := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.2 hx) (Int.natCast_nonneg (w x))
      by_cases hm : x ∈ neu <;>
        simp only [hm, ite_true, ite_false, Nat.mul_one, Nat.mul_zero, Nat.add_zero, Int.natCast_add, Int.mul_add, Int.mul_zero,
          Int.neg_mul, Int.mul_neg] at this ⊢ <;> (try rw [Int.mul_comm (k : Int) (w x : Int)]) <;> omega

private theorem bilanz_nein (w : Faktor K → Nat) {neu : Fall K} {ja nein : List (Fall K)} {k : Nat} (U : List (Faktor K))
    (h : AusgleichNein U neu ja nein k) : summe w U ja + (k : Int) * punkte w U neu ≤ summe w U nein := by
  induction U with
  | nil => simp [summe_nil_faktoren, punkte]
  | cons x U ih =>
    have ih := ih fun y hy => h y (List.mem_cons_of_mem _ hy)
    have hx := h x List.mem_cons_self
    rw [summe_cons, summe_cons]
    simp only [punkte, beitrag, Int.mul_add]
    cases hr : x.richtung <;> simp only [hr] at hx ⊢
    · have := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.2 hx) (Int.natCast_nonneg (w x))
      by_cases hm : x ∈ neu <;>
        simp only [hm, ite_true, ite_false, Nat.mul_one, Nat.mul_zero, Nat.add_zero, Int.natCast_add, Int.mul_add, Int.mul_zero]
          at this ⊢ <;> (try rw [Int.mul_comm (k : Int) (w x : Int)]) <;> omega
    · have := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.2 hx) (Int.natCast_nonneg (w x))
      by_cases hm : x ∈ neu <;>
        simp only [hm, ite_true, ite_false, Nat.mul_one, Nat.mul_zero, Nat.add_zero, Int.natCast_add, Int.mul_add, Int.mul_zero,
          Int.neg_mul, Int.mul_neg] at this ⊢ <;> (try rw [Int.mul_comm (k : Int) (w x : Int)]) <;> omega

private theorem summe_ueber (w : Faktor K → Nat) (U : List (Faktor K)) (t : Int) (L : List (Fall K))
    (h : ∀ f ∈ L, t < punkte w U f) : (L.length : Int) * t + L.length ≤ summe w U L := by
  induction L with
  | nil => simp [summe]
  | cons f L ih =>
    have ih := ih fun g hg => h g (List.mem_cons_of_mem _ hg)
    have hf := h f List.mem_cons_self
    simp only [summe, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int, Int.add_mul,
      Int.one_mul] at ih ⊢
    omega

private theorem summe_unter (w : Faktor K → Nat) (U : List (Faktor K)) (t : Int) (L : List (Fall K))
    (h : ∀ f ∈ L, punkte w U f ≤ t) : summe w U L ≤ (L.length : Int) * t := by
  induction L with
  | nil => simp [summe]
  | cons f L ih =>
    have ih := ih fun g hg => h g (List.mem_cons_of_mem _ hg)
    have hf := h f List.mem_cons_self
    simp only [summe, List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int, Int.add_mul,
      Int.one_mul] at ih ⊢
    omega

private theorem vertraeglich_additiv {ps : List (Praejudiz K)} {w : Faktor K → Nat} {U : List (Faktor K)} {t : Int}
    (hv : Vertraeglich ps (additiv w U t)) {L : List (Praejudiz K)} {e : Bool} (hL : ∀ p ∈ L, p ∈ ps ∧ p.ergebnis = e) :
    ∀ f ∈ L.map Praejudiz.fall, additiv w U t f = e := by
  intro f hf
  obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hf
  exact (hv p (hL p hp).1).trans (hL p hp).2

/-- **Hauptsatz (Ausgleich, ‚ja‘):** Gibt es zu `neu` ein Zertifikat aus `k` Ja-Präjudizien mehr als Nein-Präjudizien (`k` positiv; ein
    Präjudiz darf mehrfach vorkommen), so sagt **jede** verträgliche additive Regel ‚ja‘, gleich welche Gewichte und welche Schwelle. -/
theorem ausgleich_ja {ps : List (Praejudiz K)} {w : Faktor K → Nat} {U : List (Faktor K)} {t : Int}
    (hv : Vertraeglich ps (additiv w U t)) {neu : Fall K} {ja nein : List (Praejudiz K)} {k : Nat}
    (hja : ∀ p ∈ ja, p ∈ ps ∧ p.ergebnis = true) (hnein : ∀ p ∈ nein, p ∈ ps ∧ p.ergebnis = false)
    (hk : 0 < k) (hl : ja.length = nein.length + k)
    (hz : AusgleichJa U neu (ja.map Praejudiz.fall) (nein.map Praejudiz.fall) k) : additiv w U t neu = true := by
  have h1 := summe_ueber w U t (ja.map Praejudiz.fall) fun f hf => by
    simpa [additiv] using vertraeglich_additiv hv hja f hf
  have h2 := summe_unter w U t (nein.map Praejudiz.fall) fun f hf => by
    have := vertraeglich_additiv hv hnein f hf
    simp only [additiv, decide_eq_false_iff_not] at this
    omega
  have h3 := bilanz_ja w U hz
  simp only [List.length_map, hl, Int.natCast_add, Int.add_mul] at h1 h2
  refine decide_eq_true (Decidable.byContradiction fun hn => ?_)
  have := Int.mul_le_mul_of_nonneg_left (Int.not_lt.1 hn) (Int.natCast_nonneg k)
  omega

/-- **Hauptsatz (Ausgleich, ‚nein‘):** Das Gegenstück mit `k` Nein-Präjudizien mehr als Ja-Präjudizien. -/
theorem ausgleich_nein {ps : List (Praejudiz K)} {w : Faktor K → Nat} {U : List (Faktor K)} {t : Int}
    (hv : Vertraeglich ps (additiv w U t)) {neu : Fall K} {ja nein : List (Praejudiz K)} {k : Nat}
    (hja : ∀ p ∈ ja, p ∈ ps ∧ p.ergebnis = true) (hnein : ∀ p ∈ nein, p ∈ ps ∧ p.ergebnis = false)
    (hk : 0 < k) (hl : nein.length = ja.length + k)
    (hz : AusgleichNein U neu (ja.map Praejudiz.fall) (nein.map Praejudiz.fall) k) : additiv w U t neu = false := by
  have h1 := summe_ueber w U t (ja.map Praejudiz.fall) fun f hf => by
    simpa [additiv] using vertraeglich_additiv hv hja f hf
  have h2 := summe_unter w U t (nein.map Praejudiz.fall) fun f hf => by
    have := vertraeglich_additiv hv hnein f hf
    simp only [additiv, decide_eq_false_iff_not] at this
    omega
  have h3 := bilanz_nein w U hz
  simp only [List.length_map, hl, Int.natCast_add, Int.add_mul] at h1 h2
  refine decide_eq_false fun hn => ?_
  have h4 : t + 1 ≤ punkte w U neu := hn
  have := Int.mul_le_mul_of_nonneg_left h4 (Int.natCast_nonneg k)
  rw [Int.mul_add, Int.mul_one] at this
  omega

/-- **Satz (Sonderfall Dominanz, ‚ja‘):** Deckt ein Präjudiz den Fall für ‚ja‘, so ist es allein schon ein Zertifikat. -/
theorem ausgleichJa_von_deckt (U : List (Faktor K)) {p : Praejudiz K} {neu : Fall K} (h : p.deckt neu true) :
    AusgleichJa U neu [p.fall] [] 1 := by
  intro x _
  cases hr : x.richtung
  · have h1 := h.2.1 x
    by_cases ha : x ∈ p.fall
    · simp [zaehl, ha, h1 ha (by simp [hr, Richtung.fuer])]
    · simp [zaehl, ha]
  · have h2 := h.2.2 x
    by_cases hn : x ∈ neu
    · simp [zaehl, hn, h2 hn (by simp [hr, Richtung.fuer, Richtung.gegenteil])]
    · simp [zaehl, hn]

/-- **Satz (Sonderfall Dominanz, ‚nein‘).** -/
theorem ausgleichNein_von_deckt (U : List (Faktor K)) {p : Praejudiz K} {neu : Fall K} (h : p.deckt neu false) :
    AusgleichNein U neu [] [p.fall] 1 := by
  intro x _
  cases hr : x.richtung
  · have h2 := h.2.2 x
    by_cases hn : x ∈ neu
    · simp [zaehl, hn, h2 hn (by simp [hr, Richtung.fuer, Richtung.gegenteil])]
    · simp [zaehl, hn]
  · have h1 := h.2.1 x
    by_cases ha : x ∈ p.fall
    · simp [zaehl, ha, h1 ha (by simp [hr, Richtung.fuer])]
    · simp [zaehl, ha]

/-! ## Anwendung: Familienbürgschaft (erfundene Fälle) -/

namespace Sittenwidrigkeit

/-- Alle Faktoren des Katalogs, je mit der Richtung aus `Kriterium.richtung`. -/
def alleFaktoren : List (Faktor Kriterium) :=
  [faktor .schutzvorschriftenAbbedungen, faktor .keineHaftungsgrenze, faktor .hoffnungsloseUeberschuldung, faktor .verharmlosung,
   faktor .ueberrumpelung, faktor .zwangslage, faktor .geschaeftsunerfahrenheit, faktor .eigeninteresse]

/-- **Erfunden:** keine Haftungsgrenze und Überrumpelung, entschieden: sittenwidrig. -/
def tauschJa1 : Praejudiz Kriterium := ⟨[faktor .keineHaftungsgrenze, faktor .ueberrumpelung], true⟩

/-- **Erfunden:** Verharmlosung und Zwangslage, entschieden: sittenwidrig. -/
def tauschJa2 : Praejudiz Kriterium := ⟨[faktor .verharmlosung, faktor .zwangslage], true⟩

/-- **Erfunden:** keine Haftungsgrenze und Verharmlosung, entschieden: nicht sittenwidrig. -/
def tauschNein : Praejudiz Kriterium := ⟨[faktor .keineHaftungsgrenze, faktor .verharmlosung], false⟩

/-- Die drei Präjudizien des Tauschbeispiels. -/
def tausch : List (Praejudiz Kriterium) := [tauschJa1, tauschJa2, tauschNein]

/-- **Erfundener** neuer Fall: Überrumpelung und Zwangslage. -/
def tauschNeu : Fall Kriterium := [faktor .ueberrumpelung, faktor .zwangslage]

/-- Gewichte, die zu `tausch` passen (Schwelle 2): Überrumpelung und Zwangslage zwei, alles andere eins. Nur Zeuge dafür, dass es
    verträgliche additive Regeln gibt; keine Aussage über das Recht. -/
def tauschGewicht (x : Faktor Kriterium) : Nat :=
  match x.kriterium with
  | .ueberrumpelung | .zwangslage => 2
  | _ => 1

/-- Es gibt eine verträgliche additive Regel (die Voraussetzung von `ausgleich_ja` ist nicht leer). -/
theorem tausch_vertraeglich : Vertraeglich tausch (additiv tauschGewicht alleFaktoren 2) := by
  simp only [Vertraeglich, tausch, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
  decide

/-- **Satz (Ausgleich am Beispiel):** Kein Präjudiz deckt den neuen Fall (`abwaegung` ist `offen`), aber jede verträgliche additive Regel
    über den Katalog sagt ‚sittenwidrig‘: (Ja 1) + (Ja 2) − (Nein) ergibt genau den neuen Fall. -/
theorem beispiel_ausgleich :
    abwaegung tausch tauschNeu = .offen ∧
    ∀ w t, Vertraeglich tausch (additiv w alleFaktoren t) → additiv w alleFaktoren t tauschNeu = true := by
  refine ⟨by decide, fun w t hv => ?_⟩
  refine ausgleich_ja hv (ja := [tauschJa1, tauschJa2]) (nein := [tauschNein]) (k := 1) ?_ ?_ (by decide) rfl (by decide)
  · simp [tausch, tauschJa1, tauschJa2]
  · simp [tausch, tauschNein]

/-- Nicht-Leerheit: angewandt auf die Gewichte von oben. -/
example : additiv tauschGewicht alleFaktoren 2 tauschNeu = true :=
  beispiel_ausgleich.2 _ _ tausch_vertraeglich

/-- **Satz (der Ausgleich hängt an der Additivität):** Es gibt eine monotone, verträgliche Regel, die denselben neuen Fall verneint. -/
theorem ohne_additivitaet_offen :
    ∃ f, Monoton f ∧ Vertraeglich tausch f ∧ f tauschNeu = false :=
  ungedeckt_hat_gegenregel tausch tauschNeu true
    ⟨_, additiv_monoton _ _ _, tausch_vertraeglich⟩
    (by
      rintro ⟨p, hp, hd⟩
      have : ∀ q ∈ tausch, ¬ q.deckt tauschNeu true := by
        simp only [tausch, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
        unfold Praejudiz.deckt; decide
      exact this p hp hd)

/-- Nicht-Leerheit der Sätze mit Voraussetzungen: `tausch` hat eine monotone, verträgliche Regel. -/
theorem tausch_regel : ∃ f, Monoton f ∧ Vertraeglich tausch f := ⟨_, additiv_monoton _ _ _, tausch_vertraeglich⟩

example : additiv tauschGewicht alleFaktoren 2 tauschJa1.fall = true :=
  deckt_bindet (additiv_monoton _ _ _) tausch_vertraeglich (p := tauschJa1) (by simp [tausch]) ⟨rfl, staerkerFuer_refl _ _⟩

example : (∀ f, Monoton f → Vertraeglich tausch f → f tauschNeu = true) ↔ ∃ p ∈ tausch, p.deckt tauschNeu true :=
  monoton_einig_gdw tausch tauschNeu true tausch_regel

example : abwaegung tausch tauschNeu = Grundlagen.Wertung.Wertung.ofBool true ↔
    ∀ f, Monoton f → Vertraeglich tausch f → f tauschNeu = true :=
  abwaegung_exakt tausch tauschNeu true tausch_regel

example : (∃ f, Monoton f ∧ Vertraeglich tausch f ∧ f tauschNeu = true) ∧ (∃ f, Monoton f ∧ Vertraeglich tausch f ∧ f tauschNeu = false) :=
  (abwaegung_offen_gdw tausch tauschNeu tausch_regel).1 beispiel_ausgleich.1

example : AusgleichJa alleFaktoren tauschJa1.fall [tauschJa1.fall] [] 1 :=
  ausgleichJa_von_deckt alleFaktoren (p := tauschJa1) ⟨rfl, staerkerFuer_refl _ _⟩

example : AusgleichNein alleFaktoren tauschNein.fall [] [tauschNein.fall] 1 :=
  ausgleichNein_von_deckt alleFaktoren (p := tauschNein) ⟨rfl, staerkerFuer_refl _ _⟩

/-- **Erfunden:** Spiegelbild für ‚nein‘: Die Ja-Entscheidung betrifft die Mischung, die beiden Nein-Entscheidungen die Teile. -/
def spiegel : List (Praejudiz Kriterium) :=
  [⟨tauschNein.fall, true⟩, ⟨tauschJa1.fall, false⟩, ⟨tauschJa2.fall, false⟩]

/-- Nicht-Leerheit von `ausgleich_nein`: Sind die beiden Paare aus `tausch` nicht sittenwidrig, ‚keine Haftungsgrenze mit Verharmlosung‘ aber
    schon, so sagt jede verträgliche additive Regel zu ‚Überrumpelung mit Zwangslage‘ nein. -/
example (w : Faktor Kriterium → Nat) (t : Int) (hv : Vertraeglich spiegel (additiv w alleFaktoren t)) :
    additiv w alleFaktoren t tauschNeu = false := by
  refine ausgleich_nein hv (ja := [⟨tauschNein.fall, true⟩]) (nein := [⟨tauschJa1.fall, false⟩, ⟨tauschJa2.fall, false⟩]) (k := 1)
    ?_ ?_ (by decide) rfl (by decide)
  · simp [spiegel]
  · simp [spiegel]

/-- Auch diese Voraussetzung ist erfüllbar: Gewichte eins für keine Haftungsgrenze und Verharmlosung, sonst null, Schwelle 1. -/
example : Vertraeglich spiegel
    (additiv (fun x => if x.kriterium = .keineHaftungsgrenze ∨ x.kriterium = .verharmlosung then 1 else 0) alleFaktoren 1) := by
  simp only [Vertraeglich, spiegel, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
  decide

/-- **Satz (auch additiv offen):** Zu den Präjudizien A und B gibt es zwei verträgliche additive Regeln, die `fallN3` (Überrumpelung,
    Eigeninteresse) verschieden entscheiden. Hier hilft auch die Additivität nicht. -/
theorem n3_bleibt_offen :
    (∃ w t, Vertraeglich praejudizien (additiv w alleFaktoren t) ∧ additiv w alleFaktoren t fallN3 = true) ∧
    (∃ w t, Vertraeglich praejudizien (additiv w alleFaktoren t) ∧ additiv w alleFaktoren t fallN3 = false) := by
  have h : ∀ u : Nat, u = 1 ∨ u = 5 →
      Vertraeglich praejudizien (additiv (fun x => if x.kriterium = .ueberrumpelung then u
        else if x.kriterium = .eigeninteresse then 3 else 1) alleFaktoren 0) := by
    intro u hu
    simp only [Vertraeglich, praejudizien, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
    rcases hu with rfl | rfl <;> decide
  exact ⟨⟨_, _, h 5 (Or.inr rfl), by decide⟩, ⟨_, _, h 1 (Or.inl rfl), by decide⟩⟩

/-- **Erfunden:** Die drei Präjudizien aus `tausch` und dazu: Überrumpelung mit Zwangslage war nicht sittenwidrig. -/
def tauschVier : List (Praejudiz Kriterium) := ⟨tauschNeu, false⟩ :: tausch

/-- **Satz (nicht additiv erklärbar):** Zu `tauschVier` gibt es eine monotone, verträgliche Regel, aber keine additive über dem Katalog. -/
theorem vierter_nicht_additiv :
    (∃ f, Monoton f ∧ Vertraeglich tauschVier f) ∧ ¬ ∃ w t, Vertraeglich tauschVier (additiv w alleFaktoren t) := by
  constructor
  · obtain ⟨f, hm, hv, hf⟩ := ohne_additivitaet_offen
    exact ⟨f, hm, List.forall_mem_cons.2 ⟨hf, hv⟩⟩
  · rintro ⟨w, t, hv⟩
    have h := List.forall_mem_cons.1 hv
    have := beispiel_ausgleich.2 w t h.2
    rw [h.1] at this; cases this

end Sittenwidrigkeit

end AustrianLawLean.Grundlagen.Abwaegung
