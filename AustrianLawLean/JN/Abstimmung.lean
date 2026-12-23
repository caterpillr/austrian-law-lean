import AustrianLawLean.JN.Besetzung

/-!
# Beratung und Abstimmung im Senat (§§ 9 bis 14 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 9 (`NOR12020785`), § 10 (`NOR40243719`), § 11 (`NOR12020787`), § 12 (`NOR12020788`), § 13 (`NOR12020789`), § 14 (`NOR12020790`).

Zitate:
* **§ 9 JN:**
  * § 9 Abs 1 Satz 1: „Bei den vor Gerichtshöfen stattfindenden Verhandlungen in bürgerlichen Rechtssachen und bei allen in solchen Rechtssachen vorkommenden, dem Gerichte vorbehaltenen Entscheidungen darf die Zahl der Stimmführer in den Senaten mit Einschluß des Vorsitzenden nicht kleiner sein, als sie in den §§.“
  * § 9 Abs 1 Satz 2: „7 und 8 festgesetzt ist.“
  * § 9 Abs 2: „Zu Verhandlungen von längerer Dauer können vom Vorsitzenden Ergänzungsrichter zugezogen werden, welche an der Verhandlung theilnehmen und im Falle der Verhinderung eines Mitgliedes des Senates einzutreten haben.“
* **§ 10 JN:**
  * § 10 Abs 1: „Der Vorsitzende leitet die Abstimmung, sowie die der Abstimmung etwa vorausgehende Berathung.“
  * § 10 Abs 2 Satz 1: „Der Berichterstatter, wenn ein solcher bestellt ist, gibt seine Stimme zuerst, der Vorsitzende, welcher sich an der Abstimmung gleich jedem anderen Senatsmitgliede zu betheiligen hat, gibt die seine zuletzt ab.“
  * § 10 Abs 2 Satz 2: „Außerdem stimmen die dem Dienstrange nach älteren Richter vor den jüngeren.“
  * § 10 Abs 2 Satz 3: „Der fachkundige Laienrichter hat seine Stimme unmittelbar nach dem Berichterstatter, und wenn kein solcher bestellt ist, vor den übrigen Senatsmitgliedern abzugeben.“
* **§ 11 JN:**
  * § 11 Abs 1: „Kein Richter darf die Abstimmung über eine zur Beschlußfassung gestellte Frage verweigern; dies gilt namentlich auch dann, wenn er bei der Abstimmung über eine Vorfrage in der Minderheit geblieben ist.“
  * § 11 Abs 2 Satz 1: „Über die Zuständigkeit des Gerichtes, über die Nothwendigkeit von Ergänzungen des Verfahrens und andere Vorfragen muß immer zuerst abgestimmt werden.“
  * § 11 Abs 2 Satz 2: „Ist bei der Entscheidung der Hauptsache über mehrere Ansprüche zu erkennen, so muß über jeden einzelnen Anspruch besonders abgestimmt werden.“
* **§ 12 JN:**
  * § 12 Abs 1: „Zu jedem Beschlusse des Gerichtes wird absolute Stimmenmehrheit, das ist mehr als die Hälfte sämmtlicher Stimmen, erfordert.“
  * § 12 Abs 2: „Ergeben sich hiebei Schwierigkeiten, welche durch Theilung der Fragen und Wiederholung der Umfrage nicht behoben werden, so hat der Vorsitzende die Frage, über welche Beschluß zu fassen ist, in die einzelnen, für die Entscheidung erheblichen Punkte aufzulösen und durch Einleitung besonderer Abstimmungen über dieselben in geeigneter Weise die Vereinigung der Stimmen zu einem Mehrheitsbeschluß über den zur Verhandlung stehenden Gegenstand herbeizuführen.“
  * § 12 Abs 3: „Bilden sich in Beziehung auf Summen, über welche Beschluß zu fassen ist, mehr als zwei Meinungen, deren keine die Mehrheit für sich hat, so werden die für die größte Summe abgegebenen Stimmen den für die zunächst geringere Summe abgegebenen so lange hinzugezählt, bis sich eine absolute Stimmenmehrheit ergibt.“
* **§ 13 JN:**
  * § 13: „Über Meinungsverschiedenheiten, welche über die Richtigkeit des vom Vorsitzenden bekanntgegebenen Ergebnisses einer Abstimmung entstehen, entscheidet der Senat.“
* **§ 14 JN:**
  * § 14 Satz 1: „Die Aufzeichnungen über die Berathung und Abstimmung des Gerichtes sind in ein besonderes Protokoll aufzunehmen.“
  * § 14 Satz 2: „Dessen Führung wird durch die über die innere Einrichtung und Geschäftsordnung der Gerichte erlassenen Vorschriften geregelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 9 (0 Treffer), § 10 (1 Treffer), §§ 11 bis 14 (0 Treffer). Die Suche nach ‚§ 12 Abs 3 JN‘ im Volltext ergab
0 Treffer. Nicht abgefragt: VwGH und VfGH.
* OGH **RS0042086**: führt der Vorsitzende auch die Berichterstattung, so verletzt das § 10 Abs 2, begründet aber keine Nichtigkeit wegen der Besetzung.

## Spannungen

Keine gefunden.

## Befunde

Die Reihenfolge der Stimmabgabe ist für jede Besetzung geordnet (`reihenfolge_sortiert`): ist ein Berichterstatter bestellt, stimmt er zuerst, der
Vorsitzende zuletzt. Bei ungerader Zahl von Summen ist das Ergebnis nach § 12 Abs 3 der mittlere Wert (Median), und die Reihenfolge der Stimmen spielt keine Rolle. Bei zwei
Meinungen mit gleich vielen Stimmen regelt § 12 Abs 3 nichts, weil er ‚mehr als zwei Meinungen‘ voraussetzt.

## Annahmen

Stimmen über Summen sind ganze Beträge in Cent. Wer Berichterstatter, Laienrichter oder Vorsitzender ist, und das Dienstalter, sind Eingaben. Ein
Vorsitzender, der zugleich berichtet, wird als Vorsitzender geführt (RS0042086).

## Nicht modelliert

Die Leitung der Beratung, die Teilung und Wiederholung der Umfrage (§ 12 Abs 2) und die Protokollführung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 14 JN, OGH RS0042086 | `summe_ungerade_median`, `reihenfolge_sortiert`

namespace AustrianLawLean.JN.Abstimmung

/-- § 9 Abs 1: nicht weniger Stimmführer mit dem Vorsitzenden, als §§ 7 und 8 festsetzen.
@key 10001697/p9/abs1/satz1
@key 10001697/p9/abs1/satz2 -/
def genugStimmfuehrer : Besetzung.Besetzung → Nat → Bool
  | .einzelrichter, anwesend => decide (1 ≤ anwesend)
  | .senat berufsrichter laienrichter, anwesend => decide (berufsrichter + laienrichter ≤ anwesend)

theorem stimmfuehrer_grenzfall :
    genugStimmfuehrer (.senat 2 1) 3 = true ∧ genugStimmfuehrer (.senat 2 1) 2 = false ∧ genugStimmfuehrer (.senat 3 0) 4 = true ∧
      genugStimmfuehrer .einzelrichter 0 = false := by decide

/-- § 9 Abs 2: Ein Ergänzungsrichter tritt ein, wenn er zugezogen ist und ein Mitglied verhindert ist.
@key 10001697/p9/abs2 -/
def ergaenzungsrichterTrittEin (zugezogen verhindert : Bool) : Bool := zugezogen && verhindert

theorem ergaenzungsrichter_nur_bei_verhinderung :
    ergaenzungsrichterTrittEin true true = true ∧ ergaenzungsrichterTrittEin true false = false ∧
      ergaenzungsrichterTrittEin false true = false := by decide

/-- Die Rolle eines Senatsmitglieds bei der Stimmabgabe. -/
inductive Rolle where
  | berichterstatter
  | fachkundigerLaienrichter
  | richter
  | vorsitzender
  deriving DecidableEq, Repr

/-- Ein Mitglied: Rolle und Dienstalter in Jahren (höher = dem Dienstrange nach älter). -/
structure Mitglied where
  rolle : Rolle
  dienstalter : Nat
  deriving DecidableEq, Repr

/-- § 10 Abs 2: Berichterstatter zuerst, dann der Laienrichter, dann die Richter, der Vorsitzende zuletzt. -/
def platz : Rolle → Nat
  | .berichterstatter => 0
  | .fachkundigerLaienrichter => 1
  | .richter => 2
  | .vorsitzender => 3

/-- `a` stimmt vor oder mit `b`: nach Platz, innerhalb desselben Platzes die dienstälteren zuerst. -/
def vor (a b : Mitglied) : Bool :=
  decide (platz a.rolle < platz b.rolle) || (platz a.rolle == platz b.rolle && decide (b.dienstalter ≤ a.dienstalter))

def einfuegen (m : Mitglied) : List Mitglied → List Mitglied
  | [] => [m]
  | x :: rest => if vor m x then m :: x :: rest else x :: einfuegen m rest

/-- § 10 Abs 2: die Reihenfolge der Stimmabgabe.
@key 10001697/p10/abs2/satz1
@key 10001697/p10/abs2/satz2
@key 10001697/p10/abs2/satz3
@nicht-modelliert 10001697/p10/abs1: die Leitung der Abstimmung durch den Vorsitzenden hat keinen berechenbaren Tatbestand -/
def reihenfolge : List Mitglied → List Mitglied
  | [] => []
  | m :: rest => einfuegen m (reihenfolge rest)

theorem einfuegen_perm (m : Mitglied) (l : List Mitglied) : (einfuegen m l).Perm (m :: l) := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons x rest ih =>
    unfold einfuegen
    split
    · exact List.Perm.refl _
    · exact ((ih.cons x).trans (List.Perm.swap m x rest))

/-- Alle geben ihre Stimme ab, niemand kommt hinzu. -/
theorem reihenfolge_perm (l : List Mitglied) : (reihenfolge l).Perm l := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons m rest ih => exact (einfuegen_perm m _).trans (ih.cons m)

theorem vor_total (a b : Mitglied) : vor a b = true ∨ vor b a = true := by
  simp only [vor, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

theorem vor_trans {a b c : Mitglied} (h1 : vor a b = true) (h2 : vor b c = true) : vor a c = true := by
  simp only [vor, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

theorem einfuegen_sortiert (m : Mitglied) {l : List Mitglied} (h : l.Pairwise (fun a b => vor a b = true)) :
    (einfuegen m l).Pairwise (fun a b => vor a b = true) := by
  induction l with
  | nil => simp [einfuegen]
  | cons x rest ih =>
    rw [List.pairwise_cons] at h
    unfold einfuegen
    split
    next hm =>
      refine List.pairwise_cons.2 ⟨fun y hy => ?_, List.pairwise_cons.2 h⟩
      rcases List.mem_cons.1 hy with rfl | hy
      · exact hm
      · exact vor_trans hm (h.1 y hy)
    next hm =>
      refine List.pairwise_cons.2 ⟨fun y hy => ?_, ih h.2⟩
      rcases List.mem_cons.1 ((einfuegen_perm m rest).mem_iff.1 hy) with rfl | hy
      · exact (vor_total y x).resolve_left hm
      · exact h.1 y hy

/-- § 10 Abs 2: Die Reihenfolge der Stimmabgabe ist bezüglich `vor` geordnet, für jede Besetzung.
@key 10001697/p10/abs2/satz1
@key 10001697/p10/abs2/satz2
@key 10001697/p10/abs2/satz3 -/
theorem reihenfolge_sortiert (l : List Mitglied) : (reihenfolge l).Pairwise (fun a b => vor a b = true) := by
  induction l with
  | nil => exact List.Pairwise.nil
  | cons m rest ih => exact einfuegen_sortiert m ih

theorem platz_le_of_vor {a b : Mitglied} (h : vor a b = true) : platz a.rolle ≤ platz b.rolle := by
  simp only [vor, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

theorem rolle_eq_berichterstatter {r : Rolle} (h : platz r ≤ 0) : r = .berichterstatter := by
  cases r <;> simp [platz] at h ⊢

theorem rolle_eq_vorsitzender {r : Rolle} (h : 3 ≤ platz r) : r = .vorsitzender := by
  cases r <;> simp [platz] at h ⊢

/-- § 10 Abs 2 Satz 1: Ist ein Berichterstatter im Senat, stimmt einer zuerst.
@key 10001697/p10/abs2/satz1 -/
theorem berichterstatter_zuerst (l : List Mitglied) (h : ∃ m ∈ l, m.rolle = .berichterstatter) :
    ∃ erster rest, reihenfolge l = erster :: rest ∧ erster.rolle = .berichterstatter := by
  obtain ⟨b, hb, hr⟩ := h
  have hb' : b ∈ reihenfolge l := (reihenfolge_perm l).mem_iff.2 hb
  have hs := reihenfolge_sortiert l
  cases hl : reihenfolge l with
  | nil => rw [hl] at hb'; cases hb'
  | cons x rest =>
    refine ⟨x, rest, rfl, ?_⟩
    rw [hl] at hb' hs
    rcases List.mem_cons.1 hb' with rfl | hmem
    · exact hr
    · have := platz_le_of_vor ((List.pairwise_cons.1 hs).1 b hmem)
      rw [hr] at this
      exact rolle_eq_berichterstatter this

/-- § 10 Abs 2 Satz 1: Der Vorsitzende stimmt zuletzt.
@key 10001697/p10/abs2/satz1 -/
theorem vorsitzender_stimmt_zuletzt (l : List Mitglied) (h : ∃ m ∈ l, m.rolle = .vorsitzender) :
    ∃ vorher letzter, reihenfolge l = vorher ++ [letzter] ∧ letzter.rolle = .vorsitzender := by
  obtain ⟨v, hv, hr⟩ := h
  have hv' : v ∈ reihenfolge l := (reihenfolge_perm l).mem_iff.2 hv
  have hne : reihenfolge l ≠ [] := fun h => by rw [h] at hv'; cases hv'
  have hzer := (List.dropLast_concat_getLast hne).symm
  refine ⟨(reihenfolge l).dropLast, (reihenfolge l).getLast hne, hzer, ?_⟩
  have hs := reihenfolge_sortiert l
  rw [hzer] at hs hv'
  rcases List.mem_append.1 hv' with hmem | hmem
  · have := platz_le_of_vor ((List.pairwise_append.1 hs).2.2 v hmem _ (List.mem_singleton.2 rfl))
    rw [hr] at this
    exact rolle_eq_vorsitzender this
  · rw [List.mem_singleton.1 hmem] at hr
    exact hr

theorem reihenfolge_mit_berichterstatter :
    reihenfolge [⟨.vorsitzender, 30⟩, ⟨.richter, 5⟩, ⟨.fachkundigerLaienrichter, 0⟩, ⟨.richter, 9⟩, ⟨.berichterstatter, 2⟩] =
      [⟨.berichterstatter, 2⟩, ⟨.fachkundigerLaienrichter, 0⟩, ⟨.richter, 9⟩, ⟨.richter, 5⟩, ⟨.vorsitzender, 30⟩] := by decide

theorem reihenfolge_ohne_berichterstatter :
    reihenfolge [⟨.richter, 9⟩, ⟨.vorsitzender, 40⟩, ⟨.fachkundigerLaienrichter, 1⟩] =
      [⟨.fachkundigerLaienrichter, 1⟩, ⟨.richter, 9⟩, ⟨.vorsitzender, 40⟩] := by decide

/-- § 11 Abs 1: Kein Richter darf die Stimme verweigern; die Abstimmung ist erst vollständig, wenn jede Stimme abgegeben ist, auch die der bei einer
Vorfrage Überstimmten.
@key 10001697/p11/abs1 -/
def abstimmungVollstaendig {α : Type} (stimmen : List (Option α)) : Bool := stimmen.all Option.isSome

theorem vollstaendig_braucht_alle_stimmen : abstimmungVollstaendig [some true, none] = false ∧ abstimmungVollstaendig [some true, some false] = true := by decide

/-- Eine zur Beschlussfassung gestellte Frage. -/
structure Frage where
  vorfrage : Bool
  nummer : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1: erst alle Vorfragen, dann die Hauptsache.
@key 10001697/p11/abs2/satz1 -/
def abstimmungsfolge (fragen : List Frage) : List Frage := fragen.filter (·.vorfrage) ++ fragen.filter (!·.vorfrage)

theorem vorfragen_zuerst :
    abstimmungsfolge [⟨false, 1⟩, ⟨true, 2⟩, ⟨false, 3⟩, ⟨true, 4⟩] = [⟨true, 2⟩, ⟨true, 4⟩, ⟨false, 1⟩, ⟨false, 3⟩] := by decide

/-- § 12 Abs 1: absolute Mehrheit, mehr als die Hälfte sämtlicher Stimmen.
@key 10001697/p12/abs1
@nicht-modelliert 10001697/p12/abs2: die Teilung der Fragen und Wiederholung der Umfrage sind eine Verfahrensanweisung an den Vorsitzenden ohne berechenbares Ergebnis -/
def mehrheit (dafuer gesamt : Nat) : Bool := decide (gesamt < 2 * dafuer)

theorem haelfte_reicht_nicht : mehrheit 2 4 = false ∧ mehrheit 3 4 = true ∧ mehrheit 1 1 = true ∧ mehrheit 0 0 = false := by decide

/-- § 11 Abs 2 Satz 2: über jeden Anspruch besonders.
@key 10001697/p11/abs2/satz2 -/
def jeAnspruch (stimmen : List (Nat × Nat)) : List Bool := stimmen.map fun s => mehrheit s.1 s.2

theorem jeAnspruch_einzeln : jeAnspruch [(2, 3), (1, 3)] = [true, false] ∧ (jeAnspruch [(2, 3), (1, 3)]).length = 2 := by decide

/-- § 13: Über Streit um die Richtigkeit des verkündeten Ergebnisses entscheidet der Senat, mit der Mehrheit des § 12 Abs 1.
@key 10001697/p13/t1
@nicht-modelliert 10001697/p14/t1/satz1: Protokollpflicht ohne berechenbaren Tatbestand
@nicht-modelliert 10001697/p14/t1/satz2: verweist auf die Geschäftsordnung der Gerichte -/
def ergebnisBestaetigt (stimmenFuerErgebnis mitglieder : Nat) : Bool := mehrheit stimmenFuerErgebnis mitglieder

theorem ergebnisstreit_mehrheit : ergebnisBestaetigt 2 3 = true ∧ ergebnisBestaetigt 1 3 = false := by decide

/-- Die Zahl der Stimmen für mindestens `s`: die Stimmen für die größeren Summen werden hinzugezählt. -/
def mindestens (stimmen : List Nat) (s : Nat) : Nat := stimmen.countP fun x => decide (s ≤ x)

/-- Die größte Summe, die so eine absolute Mehrheit erreicht. -/
def groessteMitMehrheit (stimmen : List Nat) : Nat :=
  (stimmen.filter fun s => mehrheit (mindestens stimmen s) stimmen.length).foldl max 0

/-- Ob eine Summe für sich die Mehrheit hat. -/
def hatMehrheit (stimmen : List Nat) : Bool := stimmen.any fun s => mehrheit (stimmen.count s) stimmen.length

/-- Ob mehr als zwei Meinungen bestehen. -/
def mehrAlsZweiMeinungen (stimmen : List Nat) : Bool :=
  stimmen.any fun a => stimmen.any fun b => stimmen.any fun c => a != b && b != c && a != c

/-- § 12 Abs 3: Meinungen über Summen. Hat eine die Mehrheit, gilt sie (Abs 1); bei mehr als zwei Meinungen ohne Mehrheit die nach dem Zusammenzählen
erreichte. `none`: keine Stimmen, oder zwei Meinungen mit gleich vielen Stimmen (Abs 3 setzt mehr als zwei voraus).
@key 10001697/p12/abs3 -/
def summe (stimmen : List Nat) : Option Nat :=
  if hatMehrheit stimmen || mehrAlsZweiMeinungen stimmen then some (groessteMitMehrheit stimmen) else none

theorem abstimmung_summe_beispiele :
    summe [1000, 800, 500] = some 800 ∧ summe [1000, 1000, 500] = some 1000 ∧ summe [1000, 500] = none ∧ summe [] = none ∧
      summe [900, 800, 700, 600, 500] = some 700 ∧ summe [900, 900, 700, 600, 500] = some 700 ∧ summe [900, 800, 600, 500] = some 600 := by decide

/-- Die größte Zahl einer Liste hängt nicht von der Reihenfolge ab. -/
theorem foldl_max_perm {a b : List Nat} (p : a.Perm b) : ∀ start : Nat, a.foldl max start = b.foldl max start := by
  induction p with
  | nil => intro _; rfl
  | cons x _ ih => intro start; exact ih (max start x)
  | swap x y l => intro start; simp only [List.foldl_cons, Nat.max_assoc, Nat.max_comm x y]
  | trans _ _ ih1 ih2 => intro start; exact (ih1 start).trans (ih2 start)

theorem summe_reihenfolge_egal {a b : List Nat} (p : a.Perm b) : summe a = summe b := by
  have hcount : ∀ s, mindestens a s = mindestens b s := fun s => p.countP_eq _
  have hmem : ∀ x, x ∈ a ↔ x ∈ b := fun x => p.mem_iff
  have hany : ∀ (f g : Nat → Bool), (∀ x, f x = g x) → a.any f = b.any g := by
    intro f g h
    rw [Bool.eq_iff_iff, List.any_eq_true, List.any_eq_true]
    constructor
    · rintro ⟨x, hx, hf⟩; exact ⟨x, (hmem x).1 hx, h x ▸ hf⟩
    · rintro ⟨x, hx, hf⟩; exact ⟨x, (hmem x).2 hx, (h x).symm ▸ hf⟩
  have h1 : hatMehrheit a = hatMehrheit b :=
    hany _ _ fun s => by rw [p.count_eq, p.length_eq]
  have h2 : mehrAlsZweiMeinungen a = mehrAlsZweiMeinungen b :=
    hany _ _ fun x => hany _ _ fun y => hany _ _ fun _ => rfl
  have h3 : groessteMitMehrheit a = groessteMitMehrheit b := by
    have hf : (fun s => mehrheit (mindestens a s) a.length) = fun s => mehrheit (mindestens b s) b.length := by
      funext s; rw [hcount, p.length_eq]
    unfold groessteMitMehrheit
    rw [hf]
    exact foldl_max_perm (p.filter _) 0
  unfold summe
  rw [h1, h2, h3]

theorem le_summenmax (l : List Nat) : ∀ start : Nat, start ≤ l.foldl max start ∧ ∀ x ∈ l, x ≤ l.foldl max start := by
  induction l with
  | nil => intro start; exact ⟨Nat.le_refl _, fun x hx => by cases hx⟩
  | cons y rest ih =>
    intro start
    have h := ih (max start y)
    refine ⟨Nat.le_trans (Nat.le_max_left _ _) h.1, fun x hx => ?_⟩
    rcases List.mem_cons.1 hx with rfl | hx
    · exact Nat.le_trans (Nat.le_max_right _ _) h.1
    · exact h.2 x hx

theorem summenmax_mem (l : List Nat) : ∀ start : Nat, l.foldl max start = start ∨ l.foldl max start ∈ l := by
  induction l with
  | nil => intro _; exact Or.inl rfl
  | cons y rest ih =>
    intro start
    rcases ih (max start y) with h | h
    · rcases Nat.le_total y start with hy | hy
      · exact Or.inl (h.trans (Nat.max_eq_left hy))
      · exact Or.inr (List.mem_cons.2 (Or.inl (h.trans (Nat.max_eq_right hy))))
    · exact Or.inr (List.mem_cons.2 (Or.inr h))

theorem gibt_kleinste (l : List Nat) (h : l ≠ []) : ∃ m ∈ l, ∀ x ∈ l, m ≤ x := by
  induction l with
  | nil => exact absurd rfl h
  | cons y rest ih =>
    cases rest with
    | nil => exact ⟨y, List.mem_singleton.2 rfl, fun x hx => (List.mem_singleton.1 hx) ▸ Nat.le_refl _⟩
    | cons z zs =>
      obtain ⟨m, hm, hmin⟩ := ih (List.cons_ne_nil _ _)
      rcases Nat.le_total y m with hy | hy
      · refine ⟨y, List.mem_cons_self, fun x hx => ?_⟩
        rcases List.mem_cons.1 hx with rfl | hx
        · exact Nat.le_refl _
        · exact Nat.le_trans hy (hmin x hx)
      · refine ⟨m, List.mem_cons_of_mem _ hm, fun x hx => ?_⟩
        rcases List.mem_cons.1 hx with rfl | hx
        · exact hy
        · exact hmin x hx

/-- § 12 Abs 3 bei ungerader Zahl von Stimmen: das Ergebnis ist der mittlere Wert. Mehr als die Hälfte stimmt für mindestens so viel, mehr als die
Hälfte für höchstens so viel.
@key 10001697/p12/abs3 -/
theorem summe_ungerade_median (l : List Nat) (hu : l.length % 2 = 1) (r : Nat) (hr : summe l = some r) :
    l.length < 2 * mindestens l r ∧ l.length < 2 * l.countP (fun x => decide (x ≤ r)) := by
  have hr' : r = groessteMitMehrheit l := by
    unfold summe at hr
    split at hr
    · exact (Option.some.inj hr).symm
    · cases hr
  have hne : l ≠ [] := by
    intro h; rw [h] at hu; simp at hu
  obtain ⟨m, hm, hmin⟩ := gibt_kleinste l hne
  have hmf : m ∈ l.filter fun s => mehrheit (mindestens l s) l.length := by
    refine List.mem_filter.2 ⟨hm, ?_⟩
    have : mindestens l m = l.length := by
      unfold mindestens
      exact List.countP_eq_length.2 fun x hx => decide_eq_true (hmin x hx)
    have hpos : 0 < l.length := List.length_pos_iff.2 hne
    unfold mehrheit
    rw [this]
    exact decide_eq_true (by omega)
  have hrf : r ∈ l.filter fun s => mehrheit (mindestens l s) l.length := by
    rw [hr']
    unfold groessteMitMehrheit
    rcases summenmax_mem (l.filter fun s => mehrheit (mindestens l s) l.length) 0 with h | h
    · have hm0 : m = 0 := Nat.le_zero.1 (h ▸ (le_summenmax _ 0).2 m hmf)
      rw [h, ← hm0]; exact hmf
    · exact h
  have h1 : l.length < 2 * mindestens l r := of_decide_eq_true (List.mem_filter.1 hrf).2
  refine ⟨h1, ?_⟩
  apply Classical.byContradiction
  intro h2
  have hsum := List.length_eq_countP_add_countP (fun x => decide (x ≤ r)) (l := l)
  have hgr : (l.filter fun x => decide (r < x)) ≠ [] := by
    intro h
    have hall : l.countP (fun x => decide (x ≤ r)) = l.length :=
      List.countP_eq_length.2 fun x hx => decide_eq_true (by
        apply Classical.byContradiction
        intro hx'
        have : x ∈ l.filter fun x => decide (r < x) := List.mem_filter.2 ⟨hx, decide_eq_true (by omega)⟩
        rw [h] at this; cases this)
    have := List.length_pos_iff.2 hne
    omega
  obtain ⟨s, hs, hsmin⟩ := gibt_kleinste _ hgr
  have hsl := (List.mem_filter.1 hs).1
  have hsr : r < s := of_decide_eq_true (List.mem_filter.1 hs).2
  have hms : mindestens l s = l.countP fun x => !decide (x ≤ r) := by
    unfold mindestens
    apply List.countP_congr
    intro x hx
    simp only [decide_eq_true_eq, Bool.not_eq_true', decide_eq_false_iff_not]
    constructor
    · intro h; omega
    · intro h
      exact hsmin x (List.mem_filter.2 ⟨hx, decide_eq_true (by omega)⟩)
  have hsf : s ∈ l.filter fun s => mehrheit (mindestens l s) l.length := by
    refine List.mem_filter.2 ⟨hsl, decide_eq_true ?_⟩
    have e : (l.countP fun x => !decide (x ≤ r)) = l.countP fun a => decide (¬decide (a ≤ r) = true) := by
      apply List.countP_congr; intro x _; simp
    rw [hms, e]
    omega
  have : s ≤ r := by
    rw [hr']
    exact (le_summenmax _ 0).2 s hsf
  omega

theorem einzelrichter_genuegt_einer : genugStimmfuehrer .einzelrichter 1 = true := by decide

/-- Der Platz geht dem Dienstalter vor: der jüngste Berichterstatter stimmt vor dem ältesten Laienrichter. -/
theorem platz_vor_dienstalter :
    reihenfolge [⟨.fachkundigerLaienrichter, 9⟩, ⟨.berichterstatter, 0⟩] = [⟨.berichterstatter, 0⟩, ⟨.fachkundigerLaienrichter, 9⟩] := by
  decide

end AustrianLawLean.JN.Abstimmung
