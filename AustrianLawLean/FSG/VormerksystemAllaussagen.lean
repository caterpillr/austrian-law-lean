import AustrianLawLean.FSG.Vormerksystem

/-!
# Allaussagen zum Vormerksystem (Ergänzung zu `FSG/Vormerksystem.lean`)

Fassung: wie `FSG/Vormerksystem.lean` (RIS, geltende Fassung am 22. Dezember 2026; FSG § 30a `NOR40277414`, § 30b `NOR40277351`, § 7 `NOR40236370`, § 4 `NOR40277333`;
die Wortlaute stehen im Kopf von `FSG/Vormerksystem.lean`). Dieses Modul fügt **nur Sätze und Beispiele** hinzu und ändert keine Definition. Hier stehen die Fensterregeln und
die Vorrangordnung **für alle Tage und, bei den Fensterregeln, für höchstens zwei frühere Delikte** (für längere Listen sind die allgemeinen Sätze zu Vorrang und Monotonie
bewiesen; Beispiele mit drei früheren Delikten stehen bei `dritte_drei_fruehere`).

Wortlaut, auf den sich die Sätze beziehen: § 30a Abs 4 Satz 1 und 2 FSG („nur dann ein, wenn die die jeweiligen Rechtsfolgen auslösenden Delikte innerhalb von zwei Jahren begangen wurden.
Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre.“), § 30b Abs 1 Z 2 („anlässlich einer zweiten zu berücksichtigenden
Vormerkung (§ 30a Abs. 4)“), § 30b Abs 2 Z 2 und 3 („eine Nachschulung gemäß § 4 Abs. 3 angeordnet wird oder […] eine begleitende Maßnahme gemäß § 24 Abs. 3 angeordnet wird“) und § 7 Abs 3 Z 14 und 15
(„bereits zwei oder mehrere zu berücksichtigende Eintragungen […] vorgemerkt sind“; „obwohl gegenüber ihm zuvor bereits einmal […] eine besondere Maßnahme gemäß § 30b Abs. 1 angeordnet worden ist oder gemäß § 30b Abs. 2
von der Anordnung einer besonderen Maßnahme Abstand genommen wurde“).

Alle Sätze gelten unter den **Annahmen und Lesarten von `FSG/Vormerksystem.lean`** (Jahrestag offen, Zeitraum ab dem früheren Delikt, Übergang 2011 im Zweifel offen, nur zu berücksichtigende Vormerkungen
in `fruehere`). § 30b Abs 1 Z 2 hat den Zusatz „sofern wegen des ersten Deliktes nicht bereits eine Maßnahme gemäß Z 1 angeordnet wurde“; er steckt im Modell in der Eingabe `massnahmeBereits` (dann Z 15), nicht in einer eigenen Prüfung.

## Was bewiesen ist

* **Zwei-Jahres-Zeitraum:** Ein früheres Delikt am Tag `p` macht ein neues am selben Tag zur zweiten Vormerkung, am zweiten Jahrestag ist das offen, danach und davor nie (`zweite_grenzen`).
  Mit nur einem früheren Delikt ist die Folge dann die besondere Maßnahme, die Vormerkung oder offen (`ein_fruehere_folge`).
* **Drei-Jahres-Zeitraum:** Bei zwei früheren Delikten ab dem 1. März 2011, das zweite vor dem zweiten Jahrestag des ersten, gilt Z 14 bis vor dem dritten Jahrestag, an ihm ist es offen, danach nicht
  (`dritte_grenzen`); liegt das zweite nach dem zweiten Jahrestag, gibt es nie Z 14 (`dritte_nie_bei_langem_abstand`). Bei weniger als zwei früheren Delikten nie (`dritte_braucht_zwei`).
  **Grenze der Ordnung:** Z 14 kann gelten, ohne dass das Delikt eine zweite Vormerkung im Zwei-Jahres-Zeitraum wäre (`z14_ohne_zweite`).
* **Z 15 hat im Modell kein Zeitfenster:** Es hängt nur an `massnahmeBereits` (Eingabe), auch bei leerer Liste (`z15_ohne_fenster`); § 30a Abs 4 Satz 1 verlangt das Fenster auch für Z 15, das Modell schiebt es in die Eingabe.
* **Vorrang** (für jedes erfasste neue Delikt): Z 14 steht genau dann fest, wenn es nach jeder Lesart zutrifft, und setzt sich gegen alles durch (`folge_z14_gdw`); Z 15, die reine Vormerkung, die
  besondere Maßnahme und der Abstand davon haben ihre Bedingungen in `folge_z15_gdw`, `folge_nur_vormerkung_gdw`, `folge_massnahme_gdw`.
* **Nachschulung und begleitende Maßnahme** verwandeln nur die besondere Maßnahme in den Abstand, sonst ändern sie nichts (`nachschulung_aendert_nur_massnahme`, `begleitend_aendert_nur_massnahme`).
* **Tateinheit und frühere Maßnahme** machen weder die untere noch die obere Grenze milder (`tateinheit_nie_milder`, `massnahme_bereits_nie_milder`).
* **Nach den Fenstern** bleibt es bei der Vormerkung, solange keine Maßnahme angeordnet wurde und keine Tateinheit vorliegt (`nach_fenster_nur_vormerkung`).

## Rechtsprechung

Keine eigene. Die Abfrage und die Begründung stehen im Kopf von `FSG/Vormerksystem.lean`; die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Das dritte Fenster hängt am früheren der beiden Delikte** (`dritte_grenzen`); ob der Zeitraum des Satzes 2 stattdessen mit dem zweiten Delikt neu beginnt, entscheidet der Wortlaut nicht.
* **Z 14 hat ein längeres Fenster als die zweite Vormerkung** (`z14_ohne_zweite`): Zwei Delikte am selben Tag und ein drittes zweieinhalb Jahre später sind Z 14, obwohl das dritte von jedem
  einzelnen mehr als zwei Jahre entfernt ist. Das ist eine **Lesart** von § 30a Abs 4 Satz 2.
* **Eine Nachschulung wirkt nur in der Mitte** (`nachschulung_aendert_nur_massnahme`): § 30b Abs 2 Z 1 stellt Z 14 und 15 ausdrücklich voran.

## Nicht modelliert

Wie in `FSG/Vormerksystem.lean`. Die Reihenfolge der Einträge in `fruehere` ist für die Sätze über ein oder zwei frühere Delikte ohne Belang (`paare` ordnet jedes Paar), für längere Listen nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b FSG, § 7 Abs 3 Z 14 und 15 FSG | `zweite_grenzen`, `dritte_grenzen`, `nachschulung_aendert_nur_massnahme`, `nach_fenster_nur_vormerkung`

namespace AustrianLawLean.FSG.VormerksystemAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Vormerksystem

/-! ### Hilfssätze zu Kalendertagen -/

/-- Hilfssatz: `le` ist transitiv. -/
theorem le_trans (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Hilfssatz: `lt` ist transitiv. -/
theorem lt_trans (a b c : Datum) (h1 : Datum.lt a b = true) (h2 : Datum.lt b c = true) : Datum.lt a c = true := by
  simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Hilfssatz: Der Jahrestag nach `n` Jahren liegt im Jahr `a.jahr + n`. -/
theorem plusJahre_jahr (a : Datum) (n : Nat) (ha : a.gueltig = true) : (Datum.plusJahre a n).jahr = a.jahr + n := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha
  simp only [Datum.plusJahre, Datum.plusMonate]
  omega

/-- Hilfssatz: Ein früherer Jahrestag liegt vor einem späteren. -/
theorem lt_jahrestage (a : Datum) (ha : a.gueltig = true) (m n : Nat) (h : m < n) :
    Datum.lt (Datum.plusJahre a m) (Datum.plusJahre a n) = true := by
  simp only [Datum.lt, plusJahre_jahr a _ ha, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Hilfssatz: Der Tag selbst liegt vor jedem späteren Jahrestag. -/
theorem lt_selbst_jahrestag (a : Datum) (ha : a.gueltig = true) (n : Nat) (h : 0 < n) :
    Datum.lt a (Datum.plusJahre a n) = true := by
  simp only [Datum.lt, plusJahre_jahr a _ ha, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Am Jahrestag selbst ist der Zeitraum offen. -/
theorem binnenW_jahrestag (a : Datum) (ha : a.gueltig = true) (n : Nat) (h : 0 < n) :
    binnenW n a (Datum.plusJahre a n) = offen :=
  (binnenW_offen_gdw _ _ _).2 ⟨lt_le _ _ (lt_selbst_jahrestag a ha n h), rfl⟩

/-- Vor dem Jahrestag und nicht vor `a` ist der Zeitraum erfüllt. -/
theorem binnenW_davor (n : Nat) (a b : Datum) (h1 : Datum.le a b = true) (h2 : Datum.lt b (Datum.plusJahre a n) = true) :
    binnenW n a b = ja := by
  simp [binnenW, binnen, h1, h2]

/-- Vor `a` liegt nichts im Zeitraum. -/
theorem binnenW_vorher (n : Nat) (a b : Datum) (h : Datum.lt b a = true) : binnenW n a b = nein := by
  have h' := Datum.le_eq_false_of_lt a b h
  simp [binnenW, binnen, h']

/-! ### Zwei-Jahres-Zeitraum (§ 30a Abs 4 Satz 1, § 30b Abs 1 Z 2) -/

/-- Hilfssatz: `irgendeine` ist genau dann `ja`, wenn ein Glied `ja` ist. -/
theorem irgendeine_ja_iff (l : List Wertung) : irgendeine l = ja ↔ ja ∈ l := by
  induction l with
  | nil => simp [irgendeine]
  | cons x xs ih =>
    have h : irgendeine (x :: xs) = oder x (irgendeine xs) := rfl
    rw [h, List.mem_cons, ← ih]
    cases x <;> cases irgendeine xs <;> simp [oder]

/-- § 30a Abs 4 Satz 1, § 30b Abs 1 Z 2: Die zweite Vormerkung steht genau dann fest, wenn ein früheres Delikt nach jeder Lesart binnen zwei Jahren liegt
    (reine Entfaltung von `zweiteW`, ausgewiesen). -/
theorem zweite_gdw (r : Register) (t : Datum) :
    zweiteW r t = ja ↔ ∃ p ∈ r.fruehere, und (ofBool (erfasst p)) (binnenW 2 p t) = ja := by
  simp [zweiteW, irgendeine_ja_iff, List.mem_map]

/-- Hilfssatz: ein früheres Delikt allein. -/
theorem zweite_eins (p t : Datum) (hp : erfasst p = true) : zweiteW { fruehere := [p] } t = binnenW 2 p t := by
  show oder (und (ofBool (erfasst p)) (binnenW 2 p t)) nein = binnenW 2 p t
  rw [hp]
  cases binnenW 2 p t <;> rfl

/-- **Grenzen des Zwei-Jahres-Zeitraums** für jedes erfasste, gültige frühere Delikt `p`: am selben Tag die zweite Vormerkung, am zweiten
    Jahrestag offen, danach und davor nicht. -/
theorem zweite_grenzen (p : Datum) (hp : p.gueltig = true) (he : erfasst p = true) :
    zweiteW { fruehere := [p] } p = ja ∧ zweiteW { fruehere := [p] } (Datum.plusJahre p 2) = offen ∧
    (∀ t, Datum.lt (Datum.plusJahre p 2) t = true → zweiteW { fruehere := [p] } t = nein) ∧
    (∀ t, Datum.lt t p = true → zweiteW { fruehere := [p] } t = nein) := by
  have hle : Datum.le p p = true := by simp [Datum.le]
  refine ⟨?_, ?_, fun t h => ?_, fun t h => ?_⟩
  · rw [zweite_eins p _ he, binnenW_davor 2 p p hle (lt_selbst_jahrestag p hp 2 (by omega))]
  · rw [zweite_eins p _ he, binnenW_jahrestag p hp 2 (by omega)]
  · rw [zweite_eins p _ he, binnenW_nein_nach 2 p t h]
  · rw [zweite_eins p _ he, binnenW_vorher 2 p t h]

example : zweiteW { fruehere := [⟨2027, 1, 15⟩] } ⟨2029, 1, 14⟩ = ja ∧ zweiteW { fruehere := [⟨2027, 1, 15⟩] } ⟨2029, 1, 16⟩ = nein := by decide

/-- Ein früheres Delikt `p` (nichts angeordnet, keine Tateinheit, keine Nachschulung): besondere Maßnahme, wenn `p` nach jeder Lesart binnen zwei
    Jahren liegt, die reine Vormerkung, wenn nach keiner, sonst offen (§ 30a Abs 1; § 30b Abs 1 Z 2 mit Abs 4). -/
theorem ein_fruehere_folge (p t : Datum) (hp : erfasst p = true) (ht : erfasst t = true) :
    folge { fruehere := [p] } { datum := t } =
      match binnenW 2 p t with
      | ja => .besondereMassnahme
      | nein => .nurVormerkung
      | offen => .offen := by
  have h14 : dritteW { fruehere := [p] } t = nein := by
    simp [dritteW, paare, irgendeine]
  simp only [folge, ht, ite_true, h14, zweite_eins p t hp]
  cases binnenW 2 p t <;> decide

/-! ### Drei-Jahres-Zeitraum (§ 30a Abs 4 Satz 2, § 7 Abs 3 Z 14) -/

/-- Z 14 setzt zwei frühere Delikte voraus (§ 7 Abs 3 Z 14: „bereits zwei oder mehrere […] Eintragungen“). Folgt aus der Definition von `paare`, ausgewiesen. -/
theorem dritte_braucht_zwei (r : Register) (t : Datum) (h : r.fruehere.length < 2) : dritteW r t = nein := by
  obtain ⟨l, _⟩ := r
  match l, h with
  | [], _ => simp [dritteW, paare, irgendeine]
  | [_], _ => simp [dritteW, paare, irgendeine]

/-- Z 14 bei genau zwei früheren Delikten: `z14W` mit dem früheren zuerst. Reine Entfaltung, ausgewiesen. -/
theorem dritte_zwei (a b t : Datum) :
    dritteW { fruehere := [a, b] } t = if Datum.le a b then z14W a b t else z14W b a t := by
  have h : ∀ x : Wertung, oder x nein = x := by intro x; cases x <;> rfl
  by_cases hab : Datum.le a b = true
  · simp [dritteW, paare, irgendeine, hab, h]
  · simp [dritteW, paare, irgendeine, hab, h]

/-- **Grenzen des Drei-Jahres-Zeitraums** (erstes Delikt `a` ab dem 1. März 2011, zweites `b` vor dem zweiten Jahrestag): Ein drittes Delikt `c`
    nicht vor `b` und vor dem dritten Jahrestag ist Z 14, am dritten Jahrestag ist es offen, danach nicht. -/
theorem dritte_grenzen (a b : Datum) (ha : a.gueltig = true) (he : erfasst a = true) (h2011 : Datum.le dreiJahreAb a = true)
    (hab : Datum.le a b = true) (hb : Datum.lt b (Datum.plusJahre a 2) = true) :
    (∀ c, Datum.le b c = true → Datum.lt c (Datum.plusJahre a 3) = true → dritteW { fruehere := [a, b] } c = ja) ∧
    dritteW { fruehere := [a, b] } (Datum.plusJahre a 3) = offen ∧
    (∀ c, Datum.lt (Datum.plusJahre a 3) c = true → dritteW { fruehere := [a, b] } c = nein) := by
  have h2 : binnenW 2 a b = ja := binnenW_davor 2 a b hab hb
  have hv : ∀ c, verlaengerung a c = ja := fun c => by simp [verlaengerung, h2011]
  have hd : ∀ c, dritteW { fruehere := [a, b] } c = z14W a b c := fun c => by simp [dritte_zwei, hab]
  have h23 := lt_jahrestage a ha 2 3 (by omega)
  refine ⟨fun c hbc hc => ?_, ?_, fun c hc => ?_⟩
  · have h3 : binnenW 3 a c = ja := binnenW_davor 3 a c (le_trans a b c hab hbc) hc
    rw [hd]; unfold z14W
    rw [he, hbc, h2, hv, h3]
    cases binnenW 2 a c <;> rfl
  · have hbc : Datum.le b (Datum.plusJahre a 3) = true := lt_le _ _ (lt_trans _ _ _ hb h23)
    rw [hd]; unfold z14W
    rw [he, hbc, h2, hv, binnenW_nein_nach 2 a _ h23, binnenW_jahrestag a ha 3 (by omega)]
    rfl
  · have h3 : binnenW 3 a c = nein := binnenW_nein_nach 3 a c hc
    have h2c : binnenW 2 a c = nein := binnenW_nein_nach 2 a c (lt_trans _ _ _ h23 hc)
    rw [hd]; unfold z14W
    rw [h3, h2c, hv]
    cases ofBool (erfasst a && Datum.le b c) <;> cases binnenW 2 a b <;> rfl

/-- Liegt das zweite Delikt nach dem zweiten Jahrestag des ersten, gibt es nie Z 14, an keinem Tag (§ 30a Abs 4 Satz 2). -/
theorem dritte_nie_bei_langem_abstand (a b t : Datum) (hab : Datum.le a b = true)
    (h : Datum.lt (Datum.plusJahre a 2) b = true) : dritteW { fruehere := [a, b] } t = nein := by
  simp only [dritte_zwei, hab, ite_true]
  unfold z14W
  rw [binnenW_nein_nach 2 a b h]
  cases ofBool (erfasst a && Datum.le b t) <;> rfl

example : dritteW { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 2, 1⟩] } ⟨2029, 3, 1⟩ = nein ∧
    dritteW { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 1, 15⟩] } ⟨2030, 1, 14⟩ = offen := by decide

/-- Grenze der Ordnung: Z 14 kann gelten, ohne dass das Delikt eine zweite Vormerkung im Zwei-Jahres-Zeitraum wäre. Zwei Delikte am 15. 1. 2027,
    ein drittes am 15. 6. 2029. Die Eigenschaft, dass Z 14 die zweite Vormerkung impliziert, gilt im Modell **nicht**. -/
theorem z14_ohne_zweite :
    dritteW { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } ⟨2029, 6, 15⟩ = ja ∧
    zweiteW { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } ⟨2029, 6, 15⟩ = nein ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 1, 15⟩] } { datum := ⟨2029, 6, 15⟩ } = .bestimmteTatsacheZ14 := by
  decide

/-! ### Vorrang der Folgen (§ 30b Abs 2 Z 1, § 7 Abs 3 Z 14 und 15) -/

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz über `folgeW` für alle Belegungen. -/
private theorem folgeW_gdw : ∀ (z14 : Wertung) (z15 tat : Bool) (zweite : Wertung) (abstand : Bool),
    (folgeW z14 z15 tat zweite abstand = .bestimmteTatsacheZ14 ↔ z14 = ja) ∧
    (folgeW z14 z15 tat zweite abstand = .bestimmteTatsacheZ15 ↔ z14 = nein ∧ z15 = true) ∧
    (folgeW z14 z15 tat zweite abstand = .nurVormerkung ↔ z14 = nein ∧ z15 = false ∧ tat = false ∧ zweite = nein) ∧
    (folgeW z14 z15 tat zweite abstand = .besondereMassnahme ↔
      z14 = nein ∧ z15 = false ∧ (tat = true ∨ zweite = ja) ∧ abstand = false) ∧
    (folgeW z14 z15 tat zweite abstand = .abstandVonMassnahme ↔
      z14 = nein ∧ z15 = false ∧ (tat = true ∨ zweite = ja) ∧ abstand = true) := by
  intro z14 z15 tat zweite abstand
  cases z14 <;> cases z15 <;> cases tat <;> cases zweite <;> cases abstand <;> decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Ein angeordneter Abstand verwandelt nur die besondere Maßnahme in den Abstand. -/
private theorem folgeW_abstand : ∀ (z14 : Wertung) (z15 tat : Bool) (zweite : Wertung) (abstand : Bool),
    folgeW z14 z15 tat zweite true =
      if folgeW z14 z15 tat zweite abstand = .besondereMassnahme then .abstandVonMassnahme
      else folgeW z14 z15 tat zweite abstand := by
  intro z14 z15 tat zweite abstand
  cases z14 <;> cases z15 <;> cases tat <;> cases zweite <;> cases abstand <;> decide

/-- Z 14 steht genau dann fest, wenn es nach jeder Lesart zutrifft; es setzt sich gegen Z 15, Tateinheit und Nachschulung durch (§ 30b Abs 2 Z 1). -/
theorem folge_z14_gdw (r : Register) (d : NeuesDelikt) (he : erfasst d.datum = true) :
    folge r d = .bestimmteTatsacheZ14 ↔ dritteW r d.datum = ja := by
  simp only [folge, he, ite_true]
  exact (folgeW_gdw _ _ _ _ _).1

/-- Z 15 genau dann, wenn Z 14 nach keiner Lesart vorliegt und schon eine besondere Maßnahme angeordnet oder davon Abstand genommen wurde. -/
theorem folge_z15_gdw (r : Register) (d : NeuesDelikt) (he : erfasst d.datum = true) :
    folge r d = .bestimmteTatsacheZ15 ↔ dritteW r d.datum = nein ∧ r.massnahmeBereits = true := by
  simp only [folge, he, ite_true]
  exact (folgeW_gdw _ _ _ _ _).2.1

/-- Die reine Vormerkung genau dann, wenn nach keiner Lesart Z 14 oder die zweite Vormerkung vorliegt, keine Maßnahme angeordnet war und keine Tateinheit vorliegt. -/
theorem folge_nur_vormerkung_gdw (r : Register) (d : NeuesDelikt) (he : erfasst d.datum = true) :
    folge r d = .nurVormerkung ↔
      dritteW r d.datum = nein ∧ r.massnahmeBereits = false ∧ d.mehrereInTateinheit = false ∧ zweiteW r d.datum = nein := by
  simp only [folge, he, ite_true]
  exact (folgeW_gdw _ _ _ _ _).2.2.1

/-- Die Mitte: Z 14 nach keiner Lesart, keine frühere Maßnahme, Tateinheit oder eine feststehende zweite Vormerkung: besondere Maßnahme, außer es wird eine
    Nachschulung oder begleitende Maßnahme angeordnet; dann Abstand (§ 30b Abs 2 Z 2 und 3). -/
theorem folge_massnahme_gdw (r : Register) (d : NeuesDelikt) (he : erfasst d.datum = true) :
    (folge r d = .besondereMassnahme ↔
      dritteW r d.datum = nein ∧ r.massnahmeBereits = false ∧ (d.mehrereInTateinheit = true ∨ zweiteW r d.datum = ja) ∧
      d.nachschulungAngeordnet = false ∧ d.begleitendeMassnahme = false) ∧
    (folge r d = .abstandVonMassnahme ↔
      dritteW r d.datum = nein ∧ r.massnahmeBereits = false ∧ (d.mehrereInTateinheit = true ∨ zweiteW r d.datum = ja) ∧
      (d.nachschulungAngeordnet = true ∨ d.begleitendeMassnahme = true)) := by
  have h := folgeW_gdw (dritteW r d.datum) r.massnahmeBereits d.mehrereInTateinheit (zweiteW r d.datum)
    (d.nachschulungAngeordnet || d.begleitendeMassnahme)
  simp only [Bool.or_eq_false_iff, Bool.or_eq_true] at h
  simp only [folge, he, ite_true]
  exact ⟨h.2.2.2.1, h.2.2.2.2⟩

example : folge { fruehere := [⟨2027, 1, 15⟩], massnahmeBereits := true } { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true } = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 6, 1⟩], massnahmeBereits := true } { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true } = .abstandVonMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2028, 1, 15⟩, begleitendeMassnahme := true } = .abstandVonMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2028, 1, 15⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 15⟩, nachschulungAngeordnet := true } = .offen ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 15⟩, mehrereInTateinheit := true } = .besondereMassnahme := by decide

/-- Eine Nachschulung (§ 30b Abs 2 Z 2) ändert die Folge nur dort, wo sonst eine besondere Maßnahme angeordnet würde, und dann in den Abstand von ihr. -/
theorem nachschulung_aendert_nur_massnahme (r : Register) (d : NeuesDelikt) :
    folge r { d with nachschulungAngeordnet := true } =
      if folge r d = .besondereMassnahme then .abstandVonMassnahme else folge r d := by
  unfold folge
  by_cases h : erfasst d.datum = true
  · simp only [h, ite_true, Bool.true_or]
    exact folgeW_abstand _ _ _ _ _
  · simp [h]

/-- Dasselbe für die begleitende Maßnahme nach § 24 Abs 3 (§ 30b Abs 2 Z 3). -/
theorem begleitend_aendert_nur_massnahme (r : Register) (d : NeuesDelikt) :
    folge r { d with begleitendeMassnahme := true } =
      if folge r d = .besondereMassnahme then .abstandVonMassnahme else folge r d := by
  unfold folge
  by_cases h : erfasst d.datum = true
  · simp only [h, ite_true, Bool.or_true]
    exact folgeW_abstand _ _ _ _ _
  · simp [h]

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Der Rang wächst nie, wenn `tateinheit` zusätzlich erfüllt ist. -/
private theorem folgeAus_rang_mono_tateinheit : ∀ z14 z15 zweite abstand : Bool,
    (folgeAus z14 z15 false zweite abstand).rang ≤ (folgeAus z14 z15 true zweite abstand).rang := by
  decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Der Rang wächst nie, wenn `z15` zusätzlich erfüllt ist. -/
private theorem folgeAus_rang_mono_z15 : ∀ z14 tateinheit zweite abstand : Bool,
    (folgeAus z14 false tateinheit zweite abstand).rang ≤ (folgeAus z14 true tateinheit zweite abstand).rang := by
  decide

/-- Tateinheit (§ 30a Abs 3, § 30b Abs 1 Z 1) macht weder die untere noch die obere Grenze milder. -/
theorem tateinheit_nie_milder (r : Register) (d : NeuesDelikt) :
    (unten r d).rang ≤ (unten r { d with mehrereInTateinheit := true }).rang ∧
    (oben r d).rang ≤ (oben r { d with mehrereInTateinheit := true }).rang := by
  obtain ⟨t, ti, n, b⟩ := d
  cases ti
  · exact ⟨folgeAus_rang_mono_tateinheit _ _ _ _, folgeAus_rang_mono_tateinheit _ _ _ _⟩
  · exact ⟨Nat.le_refl _, Nat.le_refl _⟩

/-- Eine schon angeordnete (oder unterlassene) besondere Maßnahme (`massnahmeBereits`) macht weder die untere noch die obere Grenze milder. -/
theorem massnahme_bereits_nie_milder (r : Register) (d : NeuesDelikt) :
    (unten r d).rang ≤ (unten { r with massnahmeBereits := true } d).rang ∧
    (oben r d).rang ≤ (oben { r with massnahmeBereits := true } d).rang := by
  obtain ⟨f, mb⟩ := r
  cases mb
  · exact ⟨folgeAus_rang_mono_z15 _ _ _ _, folgeAus_rang_mono_z15 _ _ _ _⟩
  · exact ⟨Nat.le_refl _, Nat.le_refl _⟩

/-- Z 15 hat im Modell kein Zeitfenster: Mit `massnahmeBereits` und leerer Liste ist es an jedem erfassten Tag Z 15 (**Grenze des Modells**, siehe Kopf). -/
theorem z15_ohne_fenster (t : Datum) (ht : erfasst t = true) :
    folge { massnahmeBereits := true } { datum := t } = .bestimmteTatsacheZ15 := by
  rw [folge_z15_gdw _ _ ht]
  exact ⟨dritte_braucht_zwei _ _ (by simp), rfl⟩

example : folge { massnahmeBereits := true } { datum := ⟨2099, 1, 1⟩ } = .bestimmteTatsacheZ15 := z15_ohne_fenster _ (by decide)

/-- Beispiele mit drei und zwei früheren Delikten, auch mit dem Jahrestag. -/
theorem dritte_drei_fruehere :
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 1, 14⟩, ⟨2029, 7, 1⟩] } { datum := ⟨2030, 1, 14⟩ } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 1, 14⟩] } { datum := ⟨2030, 1, 14⟩ } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 1, 14⟩] } { datum := ⟨2030, 1, 16⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 1, 16⟩] } { datum := ⟨2029, 7, 1⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 6, 1⟩, ⟨2027, 1, 15⟩] } { datum := ⟨2027, 1, 10⟩ } = .nurVormerkung := by
  decide

/-! ### Ende der Fenster -/

/-- Nach den Fenstern bleibt es bei der Vormerkung: Liegt das neue Delikt nach dem dritten Jahrestag des ersten und nach dem zweiten Jahrestag des
    zweiten, ist es (ohne angeordnete Maßnahme, ohne Tateinheit) nur eine Vormerkung (§ 30a Abs 1 und 4). -/
theorem nach_fenster_nur_vormerkung (a b t : Datum) (ha : a.gueltig = true) (hab : Datum.le a b = true)
    (ht : erfasst t = true) (h3 : Datum.lt (Datum.plusJahre a 3) t = true) (h2 : Datum.lt (Datum.plusJahre b 2) t = true) :
    folge { fruehere := [a, b] } { datum := t } = .nurVormerkung := by
  have h2a : Datum.lt (Datum.plusJahre a 2) t = true := lt_trans _ _ _ (lt_jahrestage a ha 2 3 (by omega)) h3
  have nein2 := binnenW_nein_nach 2 a t h2a
  have nein3 := binnenW_nein_nach 3 a t h3
  have nein2b := binnenW_nein_nach 2 b t h2
  rw [folge_nur_vormerkung_gdw _ _ ht]
  refine ⟨?_, rfl, rfl, ?_⟩
  · simp only [dritte_zwei, hab, ite_true]
    unfold z14W
    rw [nein2, nein3]
    cases ofBool (erfasst a && Datum.le b t) <;> cases binnenW 2 a b <;> cases verlaengerung a t <;> rfl
  · have h : ∀ x : Wertung, und x nein = nein := by intro x; cases x <;> rfl
    simp [zweiteW, irgendeine, nein2, nein2b, h, oder]

example : folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 6, 1⟩] } { datum := ⟨2030, 2, 1⟩ } = .nurVormerkung := by decide

end AustrianLawLean.FSG.VormerksystemAllaussagen
