import AustrianLawLean.Grundlagen.Datum

/-!
# Seehandel: Rangordnung der Schiffsgläubiger und Verteilung (§§ 766 bis 770, 776 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 766 (`NOR12022303`), § 767 (`NOR12022304`), § 768 (`NOR12022305`), § 769 (`NOR12022306`), § 770 (`NOR12022307`), § 776 (`NOR12022313`).

Fünftes Buch ‚Seehandel‘, Neunter Abschnitt ‚Schiffsgläubiger‘. §§ 768 bis 770 stehen laut RIS in dieser Fassung seit 15. April 1981 (zuletzt geändert durch BGBl. Nr. 174/1981; frühere Fassungen nicht gespeichert, der Text der Novelle nicht gelesen): Vor diesem Tag gibt die Verteilung keine Antwort. §§ 766, 767 und 776 sind seit 1. März 1939 gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

**Eingetragene Schiffe (Vorbehalt, nicht gerechnet):** Die Zwangsversteigerung eingetragener Schiffe regelt die Verordnung dRGBl. I S 1609/1940 (Art 22, im RIS in Geltung, Gesetzesnummer `10011241`). Nach § 21 Abs 2 (`NOR12144905`) werden Schiffsgläubiger, deren Rechte nicht aus dem Schiffsregister ersichtlich sind, aufgefordert, diese spätestens im Versteigerungstermin anzumelden, sonst werden sie bei Widerspruch wegen mangelnder Deckung nicht berücksichtigt und den übrigen Rechten nachgesetzt; nach § 29 Abs 1 (`NOR12144913`) kommen zuerst die Kosten der gerichtlichen Bewachung und Verwahrung, dann die rechtzeitig angemeldeten Schiffsgläubigerrechte und die Schiffshypotheken in der Reihenfolge des Gesetzes. `verteile` unterstellt, dass alle Forderungen rechtzeitig angemeldet sind.

Dieselbe Rangordnung gilt für die Fracht (§ 771 Abs 2) und steckt in der Haftung des Reeders (§§ 771 bis 775, Modul zu Erlöschen und Ersatz).

Zitate:
* **§ 766 UGB:**
  * § 766: „In Ansehung des Schiffes haben die Bewachungs- und Verwahrungskosten seit der Einbringung in den letzten Hafen (§ 754, Nr. 1) vor allen anderen Forderungen der Schiffsgläubiger den Vorzug.“
* **§ 767 UGB:**
  * § 767 Abs 1: „Von den im § 754 unter Nr. 2 bis 9 aufgeführten Forderungen gehen die die letzte Reise (§ 757) betreffenden Forderungen, zu welchen auch die nach der Beendigung der letzten Reise entstandenen Forderungen gerechnet werden, den Forderungen vor, welche die früheren Reisen betreffen.“
  * § 767 Abs 2: „Von den Forderungen, welche nicht die letzte Reise betreffen, gehen die eine spätere Reise betreffenden denjenigen vor, welche eine frühere Reise betreffen.“
  * § 767 Abs 3: „Den im § 754 unter Nr. 3 aufgeführten Schiffsgläubigern gebührt jedoch wegen der eine frühere Reise betreffenden Forderungen dasselbe Vorzugsrecht, welches ihnen wegen der eine spätere Reise betreffenden Forderungen zusteht, sofern die verschiedenen Reisen unter denselben Dienst- oder Heuervertrag fallen.“
  * § 767 Abs 4: „Wenn die Bodmereireise mehrere Reisen im Sinne des § 757 umfaßt, so steht der Bodmereigläubiger denjenigen Schiffsgläubigern nach, deren Forderungen die nach der Vollendung der ersten dieser Reisen angetretenen späteren Reisen betreffen.“
* **§ 768 UGB:**
  * § 768 Satz 1: „Die Forderungen, welche dieselbe Reise betreffen, sowie diejenigen, welche als dieselbe Reise betreffend anzusehen sind (§ 767), sind in nachstehender Ordnung zu berichtigen:“
  * § 768 Z 1: „die aus den Dienst- und Heuerverträgen herrührenden Forderungen der Schiffsbesatzung (§ 754 Nr. 3);“
  * § 768 Z 2: „die Beiträge zur Sozialversicherung der Schiffsbesatzung (§ 754 Nr. 10);“
  * § 768 Z 3: „die Forderungen wegen Nichtablieferung oder Beschädigung von Ladungsgütern und Reisegut (§ 754 Nr. 7);“
  * § 768 Z 4: „die Lotsengelder sowie die Bergungs-, Hilfs-, Loskaufs- und Reklamekosten, (§ 754 Nr. 4), die Beiträge des Schiffes zur großen Haverei (§ 754 Nr. 5), die Forderungen aus den von dem Schiffer in Notfällen abgeschlossenen Bodmerei- und sonstigen Kreditgeschäften sowie die diesen Forderungen gleichzuachtenden Forderungen (§ 754 Nr. 6);“
  * § 768 Z 5: „die im § 754 unter Nr. 8, 9 aufgeführten Forderungen;“
  * § 768 Z 6: „die öffentlichen Schiffs-, Schiffahrts- und Hafenabgaben (§ 754 Nr. 2).“
* **§ 769 UGB:**
  * § 769 Abs 1: „Von den im § 768 unter Nr. 1, 2, 3, 5, 6 aufgeführten Forderungen sind die dort unter derselben Nummer aufgeführten gleichberechtigt.“
  * § 769 Abs 2: „Von den im § 768 unter Nr. 4 aufgeführten Forderungen geht dagegen die später entstandene der früher entstandenen vor; die gleichzeitig entstandenen sind gleichberechtigt.“
  * § 769 Abs 3: „Hat der Schiffer aus Anlaß desselben Notfalls verschiedene Geschäfte abgeschlossen (§ 754 Nr. 6), so gelten die daraus herrührenden Forderungen als gleichzeitig entstanden.“
  * § 769 Abs 4: „Forderungen aus Kreditgeschäften, namentlich aus Bodmereiverträgen, die von dem Schiffer zur Berichtigung früherer unter § 768 Nr. 4 fallender Forderungen eingegangen sind, sowie Forderungen aus Verträgen, die von ihm behufs einer Verlängerung der Zahlungszeit oder behufs der Anerkennung oder Erneuerung solcher früheren Forderungen abgeschlossen sind, haben auch dann, wenn das Kreditgeschäft oder der Vertrag zur Fortsetzung der Reise notwendig war, nur dasjenige Vorzugsrecht, welches der früheren Forderung zustand.“
* **§ 770 UGB:**
  * § 770: „Die im § 754 unter Nr. 10 bezeichneten Forderungen stehen allen übrigen Forderungen von Schiffsgläubigern ohne Rücksicht auf die Zeit ihrer Entstehung nach, soweit sie nicht unter § 768 Nr. 2 fallen.“
* **§ 776 UGB:**
  * § 776: „Treffen Schiffsgläubiger, die ihr Pfandrecht verfolgen, mit anderen Pfandgläubigern oder sonstigen Gläubigern zusammen, so haben die Schiffsgläubiger den Vorzug.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. Zu §§ 766 bis 770 und 776 nichts.

## Spannungen

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung zwischen Wortlaut und Rechtsprechung geführt):
* **Nummer 10.** § 767 Abs 1 nennt nur die Nummern 2 bis 9; § 768 Z 2 reiht Nummer 10 innerhalb derselben Reise; § 770 setzt sie ‚allen übrigen‘ nach, ‚soweit sie nicht unter § 768 Nr. 2 fallen‘. Liest man § 770 für jede andere Reise, entsteht ein Kreis (`wortlaut_kreis`). Das Modell führt zwei Lesarten (`Nr10Lesart`: nur die letzte Reise fällt unter § 768 Nr. 2, oder jede Reise), und ohne gewählte Lesart antwortet es nur, wenn beide dasselbe ergeben.
* **§ 767 Abs 3** gibt der Heuer früherer Reisen ‚dasselbe Vorzugsrecht‘ wie wegen der späteren Reise. Ob dafür eine Forderung der späteren Reise noch offen sein muss oder genügt, dass der Vertrag sie umfasst (die spätere Heuer also auch bezahlt sein kann), sagt der Text nicht: zwei Lesarten (`Abs3Lesart`). Paarweise verglichen ist die Ordnung außerdem nicht transitiv (`paarweise_nicht_transitiv`); das Modell reiht die Forderung nach der spätesten Reise (`rangReise`).
* **§ 769 Abs 3** sagt ‚gleichzeitig‘, nennt aber keinen Zeitpunkt; hängt das Ergebnis davon ab, ob der früheste oder späteste gilt, gibt es keines.
* **§ 769 Abs 4:** Die Ablösung erbt Rang und Reise der früheren Forderung und zählt in Ziffer 4.
* **Rundung:** Gleichberechtigte werden im Verhältnis abgerundet; der Rest bleibt unverteilt.
* § 771 Abs 2 erklärt für die Fracht die §§ 766 bis 770 anwendbar; § 766 spricht ‚in Ansehung des Schiffes‘. Das Modell wendet den Vorzug der Nummer 1 auch bei der Fracht an.
* §§ 766, 776 nennen keine Rangfolge mehrerer Forderungen der Nummer 1; sie sind gleichberechtigt gelesen.

## Befunde

* **Niemand bekommt mehr als seine Forderung, und alle zusammen nicht mehr als den Erlös (`summe_zahlungen_le_erloes`, `anteil_le_betrag`); wer vorgeht, wird voll bedient, bevor der Nachgehende etwas erhält (`vorrang`).**
* **Die Kosten der Bewachung zuerst (`nummer1_vor`), dann die neueste Reise (`spaetere_reise_vor`):** Zwei Reisen, vier Forderungen, 1 000 Euro: Ladungsschaden 500, Havereibeitrag 400, Heuer der ersten Reise 100, Bergungskosten 0 (`beispiel_zwei_reisen`).
* **Die alte Heuer kann nach vorn rücken (`beispiel_selber_vertrag`, `beispiel_abs3_lesarten`):** Fällt sie unter denselben Vertrag wie eine spätere Reise, zählt sie wie diese; ob dafür noch etwas aus der späteren Reise offen sein muss, ist umstritten lesbar.
* **Ablösungskredite stehen dort, wo die alte Forderung stand (`beispiel_abloesung_und_bodmerei`, `ziffern_und_abloesung`).**
* **Wenn der Text zwei Antworten zulässt, sagt das Ergebnis das auch (`beispiel_sozialversicherung`, `beispiel_notfall`).**

**Annahmen:** Reisen sind fortlaufend gezählt, die letzte Reise ist Eingabe; die Forderungen der Liste sind Schiffsgläubigerforderungen. Nummer 1 setzt den Verkauf im Weg der Zwangsvollstreckung voraus (`SchiffsglaeubigerForderungen`).

## Nicht modelliert

* Das Verfahren der Zwangsvollstreckung und die Verteilung dort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 766 bis 770, 776 UGB (Rang der Schiffsgläubiger: Bewachungskosten, Reisen, Ordnung innerhalb der Reise, Gleichrang, Sozialversicherungsbeiträge, Vorrang vor anderen; Verteilung in Cent) | `summe_zahlungen_le_erloes`, `vorrang`, `beispiel_zwei_reisen`, `beispiel_abs3_lesarten`, `paarweise_nicht_transitiv`, `wortlaut_kreis`

namespace AustrianLawLean.UGB.SchiffsglaeubigerRang

/-! ## Allgemeine Verteilung nach einer Rangordnung -/

/-- Ein Rang: vier Zahlen, der Reihe nach verglichen; die kleinere geht vor. -/
structure Rang where
  gruppe : Nat
  reise : Nat
  ziffer : Nat
  zeit : Nat
  deriving DecidableEq, Repr

/-- `a` geht `b` vor. -/
def Rang.vor (a b : Rang) : Prop :=
  a.gruppe < b.gruppe ∨ (a.gruppe = b.gruppe ∧ (a.reise < b.reise ∨ (a.reise = b.reise ∧
    (a.ziffer < b.ziffer ∨ (a.ziffer = b.ziffer ∧ a.zeit < b.zeit)))))

instance (a b : Rang) : Decidable (Rang.vor a b) := by unfold Rang.vor; infer_instance

/-- Der Vergleich ist transitiv. -/
theorem rang_vor_trans {a b c : Rang} (h1 : Rang.vor a b) (h2 : Rang.vor b c) : Rang.vor a c := by
  unfold Rang.vor at *; omega

/-- Von zwei verschiedenen Rängen geht einer vor: Gleichberechtigt ist, was denselben Rang hat. -/
theorem vor_oder_gleich (a b : Rang) : Rang.vor a b ∨ a = b ∨ Rang.vor b a := by
  obtain ⟨g1, r1, z1, t1⟩ := a
  obtain ⟨g2, r2, z2, t2⟩ := b
  simp only [Rang.vor, Rang.mk.injEq]; omega

theorem nicht_vor_selbst (a : Rang) : ¬ Rang.vor a a := by unfold Rang.vor; omega

/-- Eine Forderung im Verteilungsverfahren: ihr Rang und ihr Betrag in Cent. -/
structure Posten where
  rang : Rang
  betragCent : Nat
  deriving DecidableEq, Repr

/-- Summe der Beträge der Posten, die `p` erfüllen. -/
def summeWo (p : Posten → Bool) : List Posten → Nat
  | [] => 0
  | x :: xs => (if p x then x.betragCent else 0) + summeWo p xs

/-- Summe aller Beträge. -/
def summe (l : List Posten) : Nat := summeWo (fun _ => true) l

/-- Der Betrag, den der Posten `x` aus dem Erlös erhält: Was die vorgehenden übrig lassen, erhalten die Posten desselben Rangs
    ganz, wenn es reicht, sonst im Verhältnis ihrer Beträge (abgerundet; der Rest bleibt unverteilt). -/
def anteil (erloesCent : Nat) (l : List Posten) (x : Posten) : Nat :=
  let vorher := summeWo (fun y => decide (Rang.vor y.rang x.rang)) l
  let gleich := summeWo (fun y => decide (y.rang = x.rang)) l
  let rest := erloesCent - vorher
  if gleich ≤ rest then x.betragCent else rest * x.betragCent / gleich

theorem summeWo_cons (p : Posten → Bool) (x : Posten) (xs : List Posten) :
    summeWo p (x :: xs) = (if p x then x.betragCent else 0) + summeWo p xs := rfl

theorem summeWo_le (p q : Posten → Bool) (l : List Posten) (h : ∀ x, p x = true → q x = true) :
    summeWo p l ≤ summeWo q l := by
  induction l with
  | nil => simp [summeWo]
  | cons x xs ih =>
    simp only [summeWo_cons]
    cases hp : p x
    · simp; split <;> omega
    · simp [h x hp]; omega

theorem summeWo_add (p q r : Posten → Bool) (l : List Posten)
    (h : ∀ x, (r x = true) ↔ (p x = true ∨ q x = true)) (hd : ∀ x, ¬ (p x = true ∧ q x = true)) :
    summeWo p l + summeWo q l = summeWo r l := by
  induction l with
  | nil => simp [summeWo]
  | cons x xs ih =>
    simp only [summeWo_cons]
    have := h x
    have := hd x
    cases hp : p x <;> cases hq : q x <;> cases hr : r x <;> simp_all <;> omega

/-- Ein Posten erhält nie mehr als seinen Betrag. -/
theorem anteil_le_betrag (e : Nat) (l : List Posten) (x : Posten) : anteil e l x ≤ x.betragCent := by
  unfold anteil
  generalize summeWo (fun y => decide (Rang.vor y.rang x.rang)) l = v
  generalize hg : summeWo (fun y => decide (y.rang = x.rang)) l = g
  simp only []
  split
  · exact Nat.le_refl _
  · rename_i h
    have h' : e - v ≤ g := by omega
    cases g with
    | zero => omega
    | succ n =>
      apply Nat.div_le_of_le_mul
      exact Nat.mul_le_mul_right _ h'

/-- Vorgehende erhalten ihren vollen Betrag, bevor ein nachgehender Posten etwas bekommt. -/
theorem vorrang (e : Nat) (l : List Posten) (a b : Posten) (hab : Rang.vor a.rang b.rang) (hbl : b ∈ l)
    (hb : 0 < anteil e l b) : anteil e l a = a.betragCent := by
  have hmem : ∀ l : List Posten, b ∈ l → b.betragCent ≤ summeWo (fun y => decide (y.rang = b.rang)) l := by
    intro l
    induction l with
    | nil => intro h; cases h
    | cons x xs ih =>
      intro h
      rcases List.mem_cons.1 h with rfl | h
      · simp [summeWo_cons]
      · have := ih h
        simp only [summeWo_cons]; omega
  have hbg := hmem l hbl
  have hlt : summeWo (fun y => decide (Rang.vor y.rang b.rang)) l < e := by
    unfold anteil at hb
    generalize summeWo (fun y => decide (Rang.vor y.rang b.rang)) l = v at hb ⊢
    generalize summeWo (fun y => decide (y.rang = b.rang)) l = g at hb hbg
    simp only [] at hb
    by_cases hv : v < e
    · exact hv
    · have h0 : e - v = 0 := by omega
      rw [h0] at hb
      split at hb
      · omega
      · simp at hb
  have hsum : summeWo (fun y => decide (Rang.vor y.rang a.rang)) l + summeWo (fun y => decide (y.rang = a.rang)) l
      ≤ summeWo (fun y => decide (Rang.vor y.rang b.rang)) l := by
    rw [summeWo_add _ _ (fun y => decide (Rang.vor y.rang a.rang) || decide (y.rang = a.rang))]
    · apply summeWo_le
      intro x hx
      simp only [Bool.or_eq_true, decide_eq_true_eq] at hx ⊢
      rcases hx with hx | hx
      · exact rang_vor_trans hx hab
      · rw [hx]; exact hab
    · intro x; simp
    · intro x hx
      simp only [decide_eq_true_eq] at hx
      have := nicht_vor_selbst a.rang
      rw [hx.2] at hx
      exact this hx.1
  unfold anteil
  generalize summeWo (fun y => decide (Rang.vor y.rang a.rang)) l = v at hsum ⊢
  generalize summeWo (fun y => decide (y.rang = a.rang)) l = g at hsum ⊢
  generalize summeWo (fun y => decide (Rang.vor y.rang b.rang)) l = w at hsum hlt
  simp only []
  split
  · rfl
  · omega

/-- Beträge im gleichen Rang werden im Verhältnis bedient: Die Anteile eines Rangs übersteigen nicht, was für ihn übrig ist. -/
theorem summe_anteil_rang (e : Nat) (l m : List Posten) (r : Rang) (hm : ∀ x ∈ m, x.rang = r)
    (hsub : summe m ≤ summeWo (fun y => decide (y.rang = r)) l) :
    summe (m.map fun x => { x with betragCent := anteil e l x }) ≤
      e - summeWo (fun y => decide (Rang.vor y.rang r)) l := by
  generalize hg : summeWo (fun y => decide (y.rang = r)) l = g at hsub
  generalize hv : summeWo (fun y => decide (Rang.vor y.rang r)) l = v
  have key : ∀ (m : List Posten), (∀ x ∈ m, x.rang = r) →
      summe (m.map fun x => { x with betragCent := anteil e l x }) * g ≤ (e - v) * summe m ∨ g ≤ e - v := by
    intro m hm
    by_cases hr : g ≤ e - v
    · exact Or.inr hr
    · refine Or.inl ?_
      induction m with
      | nil => simp [summe, summeWo]
      | cons x xs ih =>
        have hx := hm x (by simp)
        have ha : anteil e l x = (e - v) * x.betragCent / g := by
          unfold anteil
          rw [hx]; simp only [hg, hv]
          rw [ite_eq_right hr]
        have ih' := ih (fun y hy => hm y (by simp [hy]))
        have hsx : summe (x :: xs) = x.betragCent + summe xs := by simp [summe, summeWo]
        have hsm : summe ((x :: xs).map fun x => { x with betragCent := anteil e l x }) =
            anteil e l x + summe (xs.map fun x => { x with betragCent := anteil e l x }) := by
          simp [summe, summeWo]
        rw [hsm, hsx, Nat.add_mul, Nat.mul_add]
        apply Nat.add_le_add _ ih'
        rw [ha]
        exact Nat.div_mul_le_self _ _
  rcases key m hm with h | h
  · by_cases hr : g ≤ e - v
    · have : summe (m.map fun x => { x with betragCent := anteil e l x }) ≤ summe m := by
        clear hsub h hm
        induction m with
        | nil => simp [summe, summeWo]
        | cons x xs ih =>
          have := anteil_le_betrag e l x
          simp only [summe, summeWo, List.map_cons] at ih ⊢
          simp only [ite_true]; omega
      omega
    · have h2 : summe (m.map fun x => { x with betragCent := anteil e l x }) * g ≤ (e - v) * g :=
        Nat.le_trans h (Nat.mul_le_mul_left _ hsub)
      exact Nat.le_of_mul_le_mul_right h2 (by omega)
  · have : summe (m.map fun x => { x with betragCent := anteil e l x }) ≤ summe m := by
      clear hsub hm key
      induction m with
      | nil => simp [summe, summeWo]
      | cons x xs ih =>
        have := anteil_le_betrag e l x
        simp only [summe, summeWo, List.map_cons] at ih ⊢
        simp only [ite_true]; omega
    omega

/-- Die Zahlungen an alle Posten einer Liste, berechnet nach der Rangordnung der Liste `l`. -/
def zahlungen (e : Nat) (l m : List Posten) : List Posten := m.map fun x => { x with betragCent := anteil e l x }

theorem summe_posten_cons (x : Posten) (xs : List Posten) : summe (x :: xs) = x.betragCent + summe xs := by
  simp [summe, summeWo]

theorem summe_teilen (p : Posten → Bool) (l : List Posten) :
    summe l = summe (l.filter p) + summe (l.filter fun x => !p x) := by
  induction l with
  | nil => simp [summe, summeWo]
  | cons x xs ih =>
    cases h : p x <;> simp [h, summe_posten_cons] <;> omega

theorem summe_zahlungen_teilen (e : Nat) (p : Posten → Bool) (l m : List Posten) :
    summe (zahlungen e l m) = summe (zahlungen e l (m.filter p)) + summe (zahlungen e l (m.filter fun x => !p x)) := by
  induction m with
  | nil => simp [zahlungen, summe, summeWo]
  | cons x xs ih =>
    cases h : p x <;> simp [h, zahlungen, summe_posten_cons] at ih ⊢ <;> omega

theorem zahlungen_le_summe (e : Nat) (l m : List Posten) : summe (zahlungen e l m) ≤ summe m := by
  induction m with
  | nil => simp [zahlungen, summe, summeWo]
  | cons x xs ih =>
    have := anteil_le_betrag e l x
    simp only [zahlungen, List.map_cons, summe_posten_cons] at ih ⊢
    omega

theorem summeWo_filter (p q : Posten → Bool) (l : List Posten) (h : ∀ x, p x = true → q x = true) :
    summeWo p (l.filter q) = summeWo p l := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases hq : q x
    · have hp : p x = false := by
        cases hp : p x
        · rfl
        · rw [h x hp] at hq; cases hq
      simp [hq, summeWo_cons, hp, ih]
    · simp [hq, summeWo_cons, ih]

theorem summe_filter (q : Posten → Bool) (l : List Posten) : summe (l.filter q) = summeWo q l := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    cases h : q x <;> simp [h, summe_posten_cons, summeWo_cons, ih]

/-- Eine nicht leere Liste hat einen letzten Rang: Kein Rang der Liste steht nach ihm. -/
theorem letzter_rang (l : List Posten) (h : l ≠ []) :
    ∃ w ∈ l, ∀ y ∈ l, ¬ Rang.vor w.rang y.rang := by
  induction l with
  | nil => exact absurd rfl h
  | cons x xs ih =>
    by_cases hx : xs = []
    · exact ⟨x, by simp, by simp [hx, nicht_vor_selbst]⟩
    · obtain ⟨w, hw, hmax⟩ := ih hx
      by_cases hwx : Rang.vor w.rang x.rang
      · refine ⟨x, by simp, ?_⟩
        intro y hy
        rcases List.mem_cons.1 hy with rfl | hy
        · exact nicht_vor_selbst _
        · intro hxy
          exact hmax y hy (rang_vor_trans hwx hxy)
      · refine ⟨w, by simp [hw], ?_⟩
        intro y hy
        rcases List.mem_cons.1 hy with rfl | hy
        · exact hwx
        · exact hmax y hy

/-- **Die Verteilung gibt nie mehr als den Erlös.** -/
theorem summe_zahlungen_le_erloes (e : Nat) (l : List Posten) : summe (zahlungen e l l) ≤ e := by
  generalize hn : l.length = n
  induction n using Nat.strongRecOn generalizing l with
  | ind n ih =>
    by_cases hl : l = []
    · simp [hl, zahlungen, summe, summeWo]
    obtain ⟨w, hw, hmax⟩ := letzter_rang l hl
    let p : Posten → Bool := fun x => decide (x.rang ≠ w.rang)
    have hlt : (l.filter p).length < n := by
      rw [← hn]
      exact List.length_filter_lt_length_iff_exists.2 ⟨w, hw, by simp [p]⟩
    have hih := ih _ hlt (l.filter p) rfl
    have hgleich : summe (zahlungen e l (l.filter p)) = summe (zahlungen e (l.filter p) (l.filter p)) := by
      congr 1
      apply List.map_congr_left
      intro x hx
      have hxl : x ∈ l := (List.mem_filter.1 hx).1
      have hxw : x.rang ≠ w.rang := by simpa [p] using (List.mem_filter.1 hx).2
      have hvor : Rang.vor x.rang w.rang := by
        rcases vor_oder_gleich x.rang w.rang with h | h | h
        · exact h
        · exact absurd h hxw
        · exact absurd h (hmax x hxl)
      have h1 : summeWo (fun y => decide (Rang.vor y.rang x.rang)) (l.filter p) =
          summeWo (fun y => decide (Rang.vor y.rang x.rang)) l := by
        apply summeWo_filter
        intro y hy
        have hy' : Rang.vor y.rang x.rang := by simpa using hy
        have : y.rang ≠ w.rang := fun e' => by
          rw [e'] at hy'
          exact nicht_vor_selbst _ (rang_vor_trans hvor hy')
        simpa [p] using this
      have h2 : summeWo (fun y => decide (y.rang = x.rang)) (l.filter p) =
          summeWo (fun y => decide (y.rang = x.rang)) l := by
        apply summeWo_filter
        intro y hy
        have hy' : y.rang = x.rang := by simpa using hy
        simpa [p, hy'] using hxw
      simp only [anteil, h1, h2]
    have hrest := summe_anteil_rang e l (l.filter fun x => !p x) w.rang
      (by
        intro x hx
        simpa [p] using (List.mem_filter.1 hx).2)
      (by
        have : (l.filter fun x => !p x) = l.filter fun y => decide (y.rang = w.rang) := by
          apply List.filter_congr; intro x _; simp [p]
        rw [this, summe_filter]
        exact Nat.le_refl _)
    have hvorher : summeWo (fun y => decide (Rang.vor y.rang w.rang)) l = summe (l.filter p) := by
      have : (fun y : Posten => decide (Rang.vor y.rang w.rang)) = fun y => decide (Rang.vor y.rang w.rang) := rfl
      have h3 : ∀ x ∈ l, decide (Rang.vor x.rang w.rang) = p x := by
        intro x hx
        by_cases hxw : x.rang = w.rang
        · simp [p, hxw, nicht_vor_selbst]
        · have : Rang.vor x.rang w.rang := by
            rcases vor_oder_gleich x.rang w.rang with h | h | h
            · exact h
            · exact absurd h hxw
            · exact absurd h (hmax x hx)
          simp [p, hxw, this]
      unfold summe
      clear hih hgleich hrest hlt hw hmax hl hn ih
      induction l with
      | nil => rfl
      | cons x xs ih =>
        have hx := h3 x (by simp)
        have ih' := ih (fun y hy => h3 y (by simp [hy]))
        cases hp : p x
        · rw [hp] at hx
          simp [hp, summeWo_cons, hx, ih']
        · rw [hp] at hx
          simp [hp, summeWo_cons, hx, ih']
    rw [hvorher] at hrest
    have hsplit := summe_zahlungen_teilen e p l l
    have h1 := zahlungen_le_summe e l (l.filter p)
    have h2 : summe (zahlungen e l (l.filter fun x => !p x)) ≤ e - summe (l.filter p) := hrest
    omega

/-! ## §§ 766 bis 770: Der Rang der Schiffsgläubigerforderungen am Schiff -/

/-- Eine Forderung eines Schiffsgläubigers mit den Angaben, von denen der Rang abhängt. -/
structure Forderung where
  /-- Nummer in § 754 (1 bis 10). -/
  nummer : Nat
  betragCent : Nat
  /-- Zählung der Reisen nach § 757; die spätere Reise hat die größere Zahl. -/
  reise : Nat
  /-- Zeitpunkt der Entstehung (größer heißt später). -/
  entstanden : Nat
  /-- Die Forderung ist nach der Beendigung der letzten Reise entstanden (§ 767 Abs 1). -/
  nachBeendigungLetzterReise : Bool
  /-- Dienst- oder Heuervertrag, unter den die Forderung fällt (§ 767 Abs 3). -/
  dienstvertrag : Option Nat
  /-- Die letzte Reise, die dieser Vertrag umfasst (auch wenn daraus nichts mehr offen ist); die eigene Reise, wenn keine spätere. -/
  vertragBisReise : Nat
  /-- Der Notfall, aus dessen Anlass der Schiffer das Geschäft geschlossen hat (§ 769 Abs 3). -/
  notfall : Option Nat
  /-- Die erste der Reisen, die die Bodmereireise umfasst (§ 767 Abs 4). -/
  bodmereiErsteReise : Option Nat
  /-- Reise und Entstehung der früheren Forderung der Nummer 4 bis 6, für die das Geschäft eingegangen ist (§ 769 Abs 4). -/
  abloest : Option (Nat × Nat)
  deriving DecidableEq, Repr

/-- Wie Forderungen der Nummer 10 früherer Reisen nach §§ 767, 768 Z 2 und 770 gereiht werden. Der Wortlaut nennt in § 767 Abs 1 nur die Nummern 2 bis 9, ordnet in § 768 Z 2 die Nummer 10 aber in die Reihenfolge derselben Reise ein und setzt sie in § 770 allen nach, soweit sie nicht unter § 768 Nr. 2 fällt. -/
inductive Nr10Lesart where
  /-- Unter § 768 Nr. 2 fallen die Beiträge der letzten Reise; Beiträge früherer Reisen stehen nach § 770 allen anderen nach. -/
  | nurLetzteReise
  /-- Die Beiträge jeder Reise sind wie die anderen Forderungen nach der Reise gereiht; § 770 bleibt für sie ohne Anwendung. -/
  | jedeReise
  deriving DecidableEq, Repr

/-- Wie § 767 Abs 3 (‚dasselbe Vorzugsrecht ... wegen der eine spätere Reise betreffenden Forderungen‘) gelesen wird. -/
inductive Abs3Lesart where
  /-- Die spätere Reise zählt nur, wenn aus ihr eine Forderung derselben Besatzung offen ist. -/
  | nurMitOffenerForderung
  /-- Es genügt, dass der Vertrag die spätere Reise umfasst, auch wenn ihre Heuer schon bezahlt ist. -/
  | jedeSpaetereReise
  deriving DecidableEq, Repr

/-- Welchen gemeinsamen Zeitpunkt die Forderungen aus demselben Notfall haben (§ 769 Abs 3 sagt nur ‚gleichzeitig‘). -/
inductive NotfallZeit where
  | fruehestes
  | spaetestes
  deriving DecidableEq, Repr

/-- § 767 Abs 1, 3 und 4 mit § 769 Abs 4: Die Reise, auf die die Forderung für den Rang zählt. Eine Ablösung erbt die Reise der früheren Forderung, auch wenn sie erst nach Ende der letzten Reise aufgenommen wurde; sonst zählen nach Ende der letzten Reise entstandene Forderungen zur letzten; eine Bodmerei über mehrere Reisen zählt zur ersten; die Besatzung nimmt für frühere Reisen unter demselben Vertrag den Rang der spätesten Reise, für die sie Forderungen der Nummer 3 hat (nach der anderen Lesart genügt, dass der Vertrag sie umfasst).
    @key 10001702/p767/abs1, 10001702/p767/abs3, 10001702/p767/abs4 -/
def rangReise (a : Abs3Lesart) (letzteReise : Nat) (alle : List Forderung) (f : Forderung) : Nat :=
  match f.abloest with
  | some (r, _) => r
  | none =>
    if f.nachBeendigungLetzterReise then letzteReise
    else if f.nummer = 6 then f.bodmereiErsteReise.getD f.reise
    else if f.nummer = 3 then
      match f.dienstvertrag with
      | some v =>
        let offen := (alle.filter fun g => decide (g.nummer = 3 ∧ g.dienstvertrag = some v)).foldl
          (fun m g => max m (if g.nachBeendigungLetzterReise then letzteReise else g.reise)) f.reise
        match a with
        | .nurMitOffenerForderung => offen
        | .jedeSpaetereReise => max offen f.vertragBisReise
      | none => f.reise
    else f.reise

/-- § 769 Abs 3 und 4: Der Zeitpunkt, der für den Rang zählt. Eine Ablösung erbt den Zeitpunkt der früheren Forderung; Geschäfte aus demselben Notfall gelten als gleichzeitig.
    @key 10001702/p769/abs3, 10001702/p769/abs4 -/
def rangZeit (nz : NotfallZeit) (alle : List Forderung) (f : Forderung) : Nat :=
  match f.abloest with
  | some (_, t) => t
  | none =>
    if f.nummer = 6 then
      match f.notfall with
      | some n =>
        let gleiche := (alle.filter fun g => decide (g.nummer = 6 ∧ g.notfall = some n)).map (·.entstanden)
        match nz with
        | .fruehestes => gleiche.foldl min f.entstanden
        | .spaetestes => gleiche.foldl max f.entstanden
      | none => f.entstanden
    else f.entstanden

/-- § 768: Die Ziffer der Ordnung innerhalb einer Reise. Die Nummern 4 bis 6 stehen in Ziffer 4, die Nummern 8 und 9 in Ziffer 5, die Nummer 2 zuletzt.
    @key 10001702/p768/t1/satz1, 10001702/p768/z1, 10001702/p768/z2, 10001702/p768/z3, 10001702/p768/z4, 10001702/p768/z5, 10001702/p768/z6 -/
def ziffer768 (nummer : Nat) : Nat :=
  match nummer with
  | 3 => 1
  | 10 => 2
  | 7 => 3
  | 4 | 5 | 6 => 4
  | 8 | 9 => 5
  | 2 => 6
  | _ => 7

/-- Die späteste Entstehungszeit der Forderungen (für ‚die später entstandene geht vor‘). -/
def spaetesteZeit (alle : List Forderung) : Nat :=
  alle.foldl (fun m g => max (max m g.entstanden) ((g.abloest.map (·.2)).getD 0)) 0

/-- §§ 766 bis 770: Der Rang einer Forderung. Nummer 1 steht allen voran (§ 766); die anderen reihen sich nach der Reise (letzte zuerst), dann nach § 768, innerhalb der Ziffer 4 die später entstandene vor der früheren (§ 769 Abs 1 und 2); Beiträge zur Sozialversicherung außerhalb des § 768 Nr. 2 stehen nach § 770 zuletzt.
    @key 10001702/p766/t1, 10001702/p767/abs2, 10001702/p769/abs1, 10001702/p769/abs2, 10001702/p770/t1 -/
def rang (l : Nr10Lesart) (a : Abs3Lesart) (nz : NotfallZeit) (letzteReise : Nat) (alle : List Forderung) (f : Forderung) : Rang :=
  if f.nummer = 1 then ⟨0, 0, 0, 0⟩
  else if f.nummer = 10 ∧ l = .nurLetzteReise ∧ rangReise a letzteReise alle f ≠ letzteReise then ⟨2, 0, 0, 0⟩
  else
    let z := if f.abloest.isSome then 4 else ziffer768 f.nummer
    ⟨1, letzteReise - rangReise a letzteReise alle f, z,
      if z = 4 then spaetesteZeit alle - rangZeit nz alle f else 0⟩

/-- Die Forderungen als Posten der Verteilung. -/
def posten (l : Nr10Lesart) (a : Abs3Lesart) (nz : NotfallZeit) (letzteReise : Nat) (alle : List Forderung) : List Posten :=
  alle.map fun f => ⟨rang l a nz letzteReise alle f, f.betragCent⟩

/-- Verteilung eines Erlöses in einer Lesart: je Forderung der Betrag, den sie erhält, in der Reihenfolge der Eingabe. -/
def verteileIn (l : Nr10Lesart) (a : Abs3Lesart) (nz : NotfallZeit) (letzteReise erloesCent : Nat) (alle : List Forderung) : List Nat :=
  let ps := posten l a nz letzteReise alle
  ps.map (anteil erloesCent ps)

/-- Die Eingabe ist zulässig: Nummern 1 bis 10 und keine Reise nach der letzten. -/
def zulaessig (letzteReise : Nat) (alle : List Forderung) : Bool :=
  alle.all fun f => decide (1 ≤ f.nummer ∧ f.nummer ≤ 10 ∧ f.reise ≤ letzteReise ∧ (f.abloest.map (·.1)).getD 0 ≤ letzteReise ∧
    f.bodmereiErsteReise.getD 0 ≤ letzteReise ∧ f.vertragBisReise ≤ letzteReise)

/-- Der erste Tag, an dem die §§ 768 bis 770 in der gelesenen Fassung stehen. -/
def fassungAb : AustrianLawLean.Grundlagen.Datum := ⟨1981, 4, 15⟩

/-- Ergebnis einer Verteilung nach der Rangordnung. -/
inductive Verteilungsergebnis where
  /-- Je Forderung der Betrag, in der Reihenfolge der Eingabe. -/
  | verteilt (betraege : List Nat)
  /-- Die Lesarten (Nummer 10, § 767 Abs 3, Zeitpunkt des Notfalls) ergeben Verschiedenes. -/
  | lesartOffen
  /-- Eine Tatsache fehlt, von der das Ergebnis abhängt. -/
  | angabeOffen
  /-- Vor dem 15. April 1981 liegt keine gelesene Fassung vor. -/
  | keineFassung
  /-- Die Eingabe ist unmöglich (Nummer außerhalb 1 bis 10, Reise nach der letzten). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- Die Beträge, soweit verteilt wurde. -/
def Verteilungsergebnis.betraege : Verteilungsergebnis → Option (List Nat)
  | .verteilt b => some b
  | _ => none

/-- §§ 766 bis 770 und § 771 Abs 2: Die Verteilung eines Erlöses (Schiff oder Fracht) unter die Schiffsgläubiger. Ist eine Lesart offen, gibt es nur dann Beträge, wenn alle Lesarten dasselbe ergeben, sonst `lesartOffen`. Für eingetragene Schiffe bei Zwangsversteigerung gilt zusätzlich der Vorbehalt der Anmeldung (Kopf).
    @key 10001702/p771/abs2 -/
def verteile (tag : AustrianLawLean.Grundlagen.Datum) (l : Option Nr10Lesart) (a : Option Abs3Lesart) (nz : Option NotfallZeit)
    (letzteReise erloesCent : Nat) (alle : List Forderung) : Verteilungsergebnis :=
  if AustrianLawLean.Grundlagen.Datum.lt tag fassungAb then .keineFassung
  else if ¬ zulaessig letzteReise alle = true then .unzulaessig
  else
    let ls := match l with | some x => [x] | none => [Nr10Lesart.nurLetzteReise, Nr10Lesart.jedeReise]
    let as := match a with | some x => [x] | none => [Abs3Lesart.nurMitOffenerForderung, Abs3Lesart.jedeSpaetereReise]
    let ns := match nz with | some x => [x] | none => [NotfallZeit.fruehestes, NotfallZeit.spaetestes]
    let ergebnisse := ls.flatMap fun x => as.flatMap fun y => ns.map fun z => verteileIn x y z letzteReise erloesCent alle
    match ergebnisse with
    | [] => .lesartOffen
    | r :: rs => if rs.all (fun s => decide (s = r)) then .verteilt r else .lesartOffen

/-- § 776: Was für andere Pfandgläubiger und sonstige Gläubiger bleibt, nachdem die Schiffsgläubiger den Vorzug hatten.
    @key 10001702/p776/t1 -/
def fuerAndereGlaeubiger (erloesCent : Nat) (schiffsglaeubiger : List Posten) : Nat :=
  erloesCent - summe schiffsglaeubiger

/-! ## Sätze zur Rangordnung -/

/-- **Befund (§ 766):** Die Bewachungs- und Verwahrungskosten (Nummer 1) gehen jeder anderen Forderung vor, gleich welche Lesart. -/
theorem nummer1_vor (l : Nr10Lesart) (k : Abs3Lesart) (nz : NotfallZeit) (n : Nat) (alle : List Forderung) (a b : Forderung)
    (ha : a.nummer = 1) (hb : b.nummer ≠ 1) : Rang.vor (rang l k nz n alle a) (rang l k nz n alle b) := by
  unfold rang
  rw [ite_eq_left ha, ite_eq_right hb]
  split <;> simp [Rang.vor]

/-- **Befund (§ 767 Abs 1 und 2):** Unter den Nummern 2 bis 9 geht die Forderung der späteren Reise vor. -/
theorem spaetere_reise_vor (l : Nr10Lesart) (k : Abs3Lesart) (nz : NotfallZeit) (n : Nat) (alle : List Forderung) (a b : Forderung)
    (ha : 2 ≤ a.nummer ∧ a.nummer ≤ 9) (hb : 2 ≤ b.nummer ∧ b.nummer ≤ 9)
    (h : rangReise k n alle b < rangReise k n alle a) (hn : rangReise k n alle a ≤ n) :
    Rang.vor (rang l k nz n alle a) (rang l k nz n alle b) := by
  have ha1 : a.nummer ≠ 1 := by omega
  have hb1 : b.nummer ≠ 1 := by omega
  have ha10 : ¬ (a.nummer = 10 ∧ l = .nurLetzteReise ∧ rangReise k n alle a ≠ n) := by omega
  have hb10 : ¬ (b.nummer = 10 ∧ l = .nurLetzteReise ∧ rangReise k n alle b ≠ n) := by omega
  unfold rang
  rw [ite_eq_right ha1, ite_eq_right hb1, ite_eq_right ha10, ite_eq_right hb10]
  exact Or.inr ⟨rfl, Or.inl (show n - rangReise k n alle a < n - rangReise k n alle b by omega)⟩

/-- **Befund (§ 776):** Bleibt für andere Gläubiger etwas, so haben alle Schiffsgläubiger ihren vollen Betrag erhalten. -/
theorem andere_nur_bei_voller_befriedigung (e : Nat) (l : List Posten) (h : 0 < fuerAndereGlaeubiger e l) (x : Posten)
    (_ : x ∈ l) : anteil e l x = x.betragCent := by
  unfold fuerAndereGlaeubiger at h
  unfold anteil
  have hle : summeWo (fun y => decide (Rang.vor y.rang x.rang)) l + summeWo (fun y => decide (y.rang = x.rang)) l ≤ summe l := by
    rw [summeWo_add _ _ (fun y => decide (Rang.vor y.rang x.rang) || decide (y.rang = x.rang))]
    · exact summeWo_le _ _ l (fun _ _ => rfl)
    · intro y; simp
    · intro y hy
      simp only [decide_eq_true_eq] at hy
      exact nicht_vor_selbst x.rang (hy.2 ▸ hy.1)
  generalize summeWo (fun y => decide (Rang.vor y.rang x.rang)) l = v at hle ⊢
  generalize summeWo (fun y => decide (y.rang = x.rang)) l = g at hle ⊢
  simp only []
  split
  · rfl
  · omega

/-- Eine Forderung ohne besondere Angaben (Hilfe für Beispiele). -/
def beispielForderung (nummer betrag reise zeit : Nat) : Forderung :=
  { nummer := nummer, betragCent := betrag, reise := reise, entstanden := zeit, nachBeendigungLetzterReise := false,
    dienstvertrag := none, vertragBisReise := reise, notfall := none, bodmereiErsteReise := none, abloest := none }

/-- Zwei Reisen: Heuer und Bergungskosten der ersten Reise, Havereibeitrag und Ladungsschaden der zweiten (letzten). -/
def beispielZweiReisen : List Forderung :=
  [ { beispielForderung 3 30000 1 1 with dienstvertrag := some 1 }, beispielForderung 4 20000 1 5,
    beispielForderung 5 40000 2 10, beispielForderung 7 50000 2 11 ]

/-- **Befund (§§ 767, 768):** Von 1 000 Euro erhält zuerst der Ladungsschaden der letzten Reise 500 Euro, dann der Havereibeitrag
    400 Euro, dann von der Heuer der ersten Reise 100 Euro und die Bergungskosten der ersten Reise nichts. -/
theorem beispiel_zwei_reisen :
    verteile ⟨2026, 1, 1⟩ none none none 2 100000 beispielZweiReisen = .verteilt [10000, 0, 40000, 50000] := by decide +kernel

/-- **Befund (§ 767 Abs 3):** Hat die Besatzung unter demselben Vertrag auch eine Forderung der zweiten Reise, nimmt ihre Heuer der ersten Reise deren Rang: Sie geht dann den Havereibeiträgen und dem Ladungsschaden vor. -/
theorem beispiel_selber_vertrag :
    verteile ⟨2026, 1, 1⟩ none none none 2 60000 (beispielZweiReisen ++ [{ beispielForderung 3 10000 2 12 with dienstvertrag := some 1 }]) =
      .verteilt [30000, 0, 0, 20000, 10000] := by decide +kernel

/-- **Befund (§ 769 Abs 1):** Gleichberechtigte werden im Verhältnis bedient; der Rest von 1 Cent bleibt unverteilt. -/
theorem beispiel_gleichrang :
    verteile ⟨2026, 1, 1⟩ none none none 1 20000 [beispielForderung 7 30000 1 1, beispielForderung 7 10000 1 2] = .verteilt [15000, 5000] ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 100 [beispielForderung 7 100 1 1, beispielForderung 7 100 1 2, beispielForderung 7 100 1 3] =
      .verteilt [33, 33, 33] := by decide +kernel

/-- **Befund (§ 769 Abs 2):** In Ziffer 4 geht die später entstandene Forderung vor, die gleichzeitig entstandenen sind gleichberechtigt. -/
theorem beispiel_ziffer_vier :
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 10000 1 1, beispielForderung 5 10000 1 2] = .verteilt [0, 10000] ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 10000 1 2, beispielForderung 5 10000 1 2] = .verteilt [5000, 5000] := by
  decide +kernel

/-- **Befund (§ 769 Abs 3):** Geschäfte aus demselben Notfall gelten als gleichzeitig; hängt das Ergebnis davon ab, mit welchem
    Zeitpunkt, gibt es keine Antwort. -/
theorem beispiel_notfall :
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [{ beispielForderung 6 10000 1 1 with notfall := some 1 },
      { beispielForderung 6 10000 1 3 with notfall := some 1 }] = .verteilt [5000, 5000] ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [{ beispielForderung 6 10000 1 1 with notfall := some 1 },
      { beispielForderung 6 10000 1 3 with notfall := some 1 }, beispielForderung 4 10000 1 2] = .lesartOffen := by decide +kernel

/-- **Befund (§ 769 Abs 4, § 767 Abs 4):** Ein Kredit zur Berichtigung einer früheren Forderung steht in deren Rang; eine Bodmerei über zwei Reisen steht hinter den Forderungen der zweiten. -/
theorem beispiel_abloesung_und_bodmerei :
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [{ beispielForderung 6 10000 1 9 with abloest := some (1, 1) },
      beispielForderung 4 10000 1 5] = .verteilt [0, 10000] ∧
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 [{ beispielForderung 6 10000 2 9 with bodmereiErsteReise := some 1 },
      beispielForderung 4 10000 2 5] = .verteilt [0, 10000] := by decide +kernel

/-- **Befund (§ 767 Abs 3):** Ist aus der späteren Reise nichts mehr offen, sind zwei Lesarten möglich: Die alte Heuer steht dann hinter oder vor den Forderungen der späteren Reise, und ohne gewählte Lesart gibt es keine Beträge. -/
theorem beispiel_abs3_lesarten :
    let alle := [{ beispielForderung 3 10000 1 1 with dienstvertrag := some 1, vertragBisReise := 2 }, beispielForderung 4 10000 2 5]
    verteile ⟨2026, 1, 1⟩ none (some .nurMitOffenerForderung) none 2 10000 alle = .verteilt [0, 10000] ∧
    verteile ⟨2026, 1, 1⟩ none (some .jedeSpaetereReise) none 2 10000 alle = .verteilt [10000, 0] ∧
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 alle = .lesartOffen := by decide +kernel

/-- **Befund (§ 767 Abs 2 und 3, § 768):** Die Heuer der ersten Reise aus demselben Vertrag rückt mit der der zweiten nach vorn und geht den Bergungskosten der ersten Reise und dem Ladungsschaden der zweiten vor; die Bergungskosten der ersten Reise bleiben zuletzt. -/
theorem beispiel_heuer_gegen_andere :
    verteile ⟨2026, 1, 1⟩ none none none 2 25000 [{ beispielForderung 3 10000 1 1 with dienstvertrag := some 1, vertragBisReise := 2 },
      beispielForderung 4 10000 1 2, beispielForderung 7 10000 2 3, { beispielForderung 3 5000 2 4 with dienstvertrag := some 1 }] =
      .verteilt [10000, 0, 10000, 5000] := by decide +kernel

/-- **Befund (§ 769 Abs 4):** Ein nach Ende der letzten Reise aufgenommener Kredit zur Berichtigung einer Forderung der ersten Reise steht in deren Reise, hinter den Forderungen der zweiten. -/
theorem beispiel_abloesung_nach_ende :
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 [{ beispielForderung 6 10000 2 9 with abloest := some (1, 1), nachBeendigungLetzterReise := true },
      beispielForderung 8 10000 2 5] = .verteilt [0, 10000] := by decide +kernel

/-- **Befund (§ 767 Abs 1):** Eine nach Beendigung der letzten Reise entstandene Forderung zählt zur letzten Reise. -/
theorem beispiel_nach_ende :
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 [{ beispielForderung 4 10000 1 9 with nachBeendigungLetzterReise := true },
      beispielForderung 3 10000 1 1] = .verteilt [10000, 0] := by decide +kernel

/-- **Befund (§ 770 gegen § 768 Z 2):** Der Beitrag einer früheren Reise steht in der einen Lesart allen nach und in der anderen in der Reisenordnung; der Beitrag der letzten Reise steht in beiden vor dem Ladungsschaden. -/
theorem beispiel_sozialversicherung :
    verteileIn .nurLetzteReise .nurMitOffenerForderung .fruehestes 2 10000 [beispielForderung 10 10000 1 1, beispielForderung 2 10000 1 1] = [0, 10000] ∧
    verteileIn .jedeReise .nurMitOffenerForderung .fruehestes 2 10000 [beispielForderung 10 10000 1 1, beispielForderung 2 10000 1 1] = [10000, 0] ∧
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 [beispielForderung 10 10000 1 1, beispielForderung 2 10000 1 1] = .lesartOffen ∧
    verteile ⟨2026, 1, 1⟩ (some .jedeReise) none none 2 10000 [beispielForderung 10 10000 1 1, beispielForderung 2 10000 1 1] =
      .verteilt [10000, 0] ∧
    verteile ⟨2026, 1, 1⟩ none none none 2 10000 [beispielForderung 10 10000 2 1, beispielForderung 7 10000 2 1] =
      .verteilt [10000, 0] := by decide +kernel

/-- **Befund (Stichtage):** Vor dem 15. April 1981 und bei einer Reise nach der letzten gibt es keine Antwort. -/
theorem beispiel_rang_grenzen :
    (Verteilungsergebnis.verteilt [7]).betraege = some [7] ∧ Verteilungsergebnis.lesartOffen.betraege = none ∧
    verteile ⟨1981, 4, 14⟩ none none none 1 10000 [beispielForderung 4 10000 1 1] = .keineFassung ∧
    verteile ⟨1981, 4, 15⟩ none none none 1 10000 [beispielForderung 4 10000 1 1] = .verteilt [10000] ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 10000 2 1] = .unzulaessig ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 11 10000 1 1] = .unzulaessig := by decide +kernel

/-! ## Warum der Wortlaut zwei Vergleiche nicht trägt -/

/-- Lesart, nach der jeder Vergleich nur die beiden Forderungen betrachtet: Zwei Forderungen der Besatzung aus demselben Vertrag zählen zur selben Reise, sonst entscheidet die Reise, dann § 768. -/
def paarweiseVor (a b : Forderung) : Bool :=
  let gleicheReise := decide (a.nummer = 3 ∧ b.nummer = 3 ∧ a.dienstvertrag = b.dienstvertrag ∧ a.dienstvertrag.isSome = true)
  if ¬ gleicheReise = true ∧ a.reise ≠ b.reise then decide (b.reise < a.reise) else decide (ziffer768 a.nummer < ziffer768 b.nummer)

/-- **Befund (§ 767 Abs 3):** Vergleicht man paarweise, ist die Ordnung nicht transitiv: Die Heuer der dritten Reise steht vor den
    Bergungskosten der zweiten, diese vor der Heuer der ersten, aber die Heuer der dritten Reise nicht vor der der ersten. Das Modell
    reiht deshalb die Heuer mit dem Rang der spätesten Reise. -/
theorem paarweise_nicht_transitiv :
    ∃ a b c : Forderung, paarweiseVor a b = true ∧ paarweiseVor b c = true ∧ paarweiseVor a c = false :=
  ⟨{ beispielForderung 3 1 3 1 with dienstvertrag := some 1 }, beispielForderung 4 1 2 1,
    { beispielForderung 3 1 1 1 with dienstvertrag := some 1 }, by decide +kernel⟩

/-- Lesart, nach der § 768 Z 2 nur innerhalb derselben Reise gilt und § 770 sonst den Beitrag nachreiht. -/
def vorNachWortlaut (a b : Forderung) : Bool :=
  if a.reise = b.reise then decide (ziffer768 a.nummer < ziffer768 b.nummer)
  else if a.nummer = 10 then false
  else if b.nummer = 10 then true
  else decide (b.reise < a.reise)

/-- **Befund (§§ 767, 768, 770):** Liest man § 770 für jede Forderung einer anderen Reise, ergibt sich ein Kreis: Der Beitrag der
    zweiten Reise steht vor dem Havereibeitrag der zweiten, dieser vor dem der ersten, dieser vor dem Beitrag der zweiten. -/
theorem wortlaut_kreis :
    ∃ a b c : Forderung, vorNachWortlaut a b = true ∧ vorNachWortlaut b c = true ∧ vorNachWortlaut c a = true :=
  ⟨beispielForderung 10 1 2 1, beispielForderung 5 1 2 1, beispielForderung 5 1 1 1, by decide +kernel⟩

/-- **Befund (§ 768):** Die Ziffern der Ordnung je Nummer; eine Ablösung (§ 769 Abs 4) zählt in Ziffer 4 und geht den Forderungen der
    Nummer 8 derselben Reise vor. -/
theorem ziffern_und_abloesung :
    ziffer768 3 = 1 ∧ ziffer768 10 = 2 ∧ ziffer768 7 = 3 ∧ ziffer768 4 = 4 ∧ ziffer768 5 = 4 ∧ ziffer768 6 = 4 ∧
    ziffer768 8 = 5 ∧ ziffer768 9 = 5 ∧ ziffer768 2 = 6 ∧ ziffer768 1 = 7 ∧ spaetesteZeit [] = 0 ∧
    verteile ⟨2026, 1, 1⟩ none none none 1 100 [{ beispielForderung 6 100 1 2 with abloest := some (1, 1) }, beispielForderung 8 100 1 1] =
      .verteilt [100, 0] := by decide +kernel

/-- Die Zulässigkeit der Eingabe an den Grenzen: Nummern 1 bis 10, keine Reise nach der letzten. -/
theorem rang_zulaessig_grenzen :
    zulaessig 2 [beispielForderung 1 1 2 1] = true ∧ zulaessig 2 [beispielForderung 10 1 2 1] = true ∧
    zulaessig 2 [beispielForderung 0 1 2 1] = false ∧ zulaessig 2 [beispielForderung 11 1 2 1] = false ∧
    zulaessig 2 [beispielForderung 5 1 3 1] = false ∧
    zulaessig 2 [{ beispielForderung 6 1 2 1 with bodmereiErsteReise := some 2 }] = true ∧
    zulaessig 2 [{ beispielForderung 6 1 2 1 with bodmereiErsteReise := some 3 }] = false ∧
    zulaessig 2 [{ beispielForderung 6 1 2 1 with abloest := some (3, 1) }] = false ∧
    zulaessig 0 [beispielForderung 5 1 0 1] = true := by decide +kernel

end AustrianLawLean.UGB.SchiffsglaeubigerRang
