import AustrianLawLean.Grundlagen.Bundesland

/-!
# Nationalratswahl: Wahlkreise und Verteilung der 183 Mandate (§§ 2 bis 5 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 2 (`NOR40250810`), § 3
(`NOR40188335`), § 4 (`NOR40088026`), § 5 (`NOR40188336`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

§ 2 Abs 1 NRWO 1992: „Das Bundesgebiet wird für Zwecke der Wahl in neun Landeswahlkreise eingeteilt; hierbei bildet jedes
Bundesland einen Landeswahlkreis.“

§ 4 Abs 2 NRWO 1992: „Die Zahl der Staatsbürger, die nach dem endgültigen Ergebnis der jeweils letzten Volkszählung
(Registerzählungsgesetz, BGBl. I Nr. 33/2006) im Gebiet der Republik ihren Hauptwohnsitz hatten, vermehrt um die Zahl der
im Ausland lebenden Staatsbürger, die am Stichtag (§ 1 Abs. 1 des Registerzählungsgesetzes) in der Wählerevidenz
eingetragen waren, ist durch die Zahl 183 zu teilen. Dieser Quotient ist auf drei Dezimalstellen zu berechnen. Er bildet
die Verhältniszahl.“

§ 4 Abs 4 NRWO 1992: „Können auf diese Weise noch nicht alle 183 Mandate aufgeteilt werden, so sind die gemäß Abs. 3 zu
ermittelnden Quotienten auf je drei Dezimalstellen zu berechnen. Die restlichen Mandate erhalten zusätzlich die
Landeswahlkreise, bei denen sich der Reihenfolge nach die größten Dezimalreste ergeben. Sind hierbei die Dezimalreste bei
zwei oder mehreren Landeswahlkreisen gleich groß, so erhalten diese Landeswahlkreise je ein restliches Mandat, es sei denn,
daß es sich um die Zuweisung des letzten der 183 Mandate handelt. Hätten auf die Zuweisung dieses letzten Mandates infolge
gleich hoher Dezimalreste zwei oder mehrere Landeswahlkreise den gleichen Anspruch, so entscheidet über die Frage, welchem
Landeswahlkreis dieses letzte restliche Mandat zufällt, das Los.“

§ 5 Abs 2 NRWO 1992: „Die so kundgemachte Verteilung der Mandate ist allen Wahlen des Nationalrates zugrunde zu legen, die
vom Wirksamkeitsbeginn der Kundmachung an bis zur Verlautbarung der Kundmachung der Mandatsverteilung auf Grund der jeweils
nächsten Volkszählung stattfinden.“

## Geltungsbeginn

Gerechnet ist die oben genannte geltende Fassung; frühere Fassungen sind nicht verglichen.

## Lesarten

* „Auf drei Dezimalstellen zu berechnen“ sagt nicht, ob gerundet oder abgeschnitten wird. Die Verteilung gibt ein
  Ergebnis nur, wenn beide Lesarten dasselbe ergeben (`verteilung`).
* § 4 Abs 4: Mandate mit gleich großem Rest: alle, wenn sie in die restlichen Mandate passen; sonst Los unter ihnen.

## Befunde

* Sichere und gelostete Mandate zusammen sind 183 (`hare_summe`).

## Nicht modelliert

* Die Volkszählung selbst und die tatsächlich kundgemachten Zahlen (§ 5 Abs 1): hier Eingabe. Eine Kundmachung mit den
  geltenden Zahlen je Wahlkreis ist nicht abgefragt.
* Die Verteilung auf die 39 Regionalwahlkreise (§ 4 Abs 5) ist dieselbe Rechnung mit den Zahlen des Landeswahlkreises
  anstelle der 183 (`hare`); die Liste der Regionalwahlkreise und ihre Stimmbezirke (§ 3, Anlage 1) sind nur als Anzahl je
  Land erfasst.
* @nicht-modelliert 10001199/p2/abs1/satz2: Bezeichnung und Nummern der Landeswahlkreise.
* @nicht-modelliert 10001199/p2/abs2/satz1: Ort der Stimmabgabe; siehe `NRWO.Wahlhandlung`.
* @nicht-modelliert 10001199/p2/abs2/satz2: Welche Behörden örtliche Wahlbehörden sein können (Organisation).
* @nicht-modelliert 10001199/p2/abs3/satz1: Stimmbezirk ist der politische Bezirk bzw. Verwaltungsbezirk oder die Statutarstadt.
* @nicht-modelliert 10001199/p2/abs3/satz2: In Wien ist jeder Gemeindebezirk ein Stimmbezirk.
* @nicht-modelliert 10001199/p3/abs1/satz1: Stimmbezirke sind in Regionalwahlkreisen zusammengefasst (Einteilung).
* @nicht-modelliert 10001199/p3/abs1/satz2: Bezeichnung der Regionalwahlkreise.
* @nicht-modelliert 10001199/p3/abs3: Stimmbezirke laut Anlage 1.
* @nicht-modelliert 10001199/p4/abs1: Verweist auf die Berechnung der Abs 2 bis 5.
* @nicht-modelliert 10001199/p5/abs1: Pflicht des Innenministers zur Ermittlung und Kundmachung.
* @nicht-modelliert 10001199/p5/abs3/satz1: Neue Kundmachung bei Gebietsänderungen.
* @nicht-modelliert 10001199/p5/abs3/satz2: Außerkrafttreten der alten Kundmachung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 5 NRWO 1992: Wahlkreise und Mandate | `hare_summe`, `regionalwahlkreise_39`

namespace AustrianLawLean.NRWO.Wahlkreise

open AustrianLawLean.Grundlagen (Bundesland)

/-- § 2 Abs 1, § 3 Abs 2: die Zahl der Regionalwahlkreise je Landeswahlkreis.
    @key 10001199/p2/abs1/satz1
    @key 10001199/p3/abs2 -/
def regionalwahlkreise : Bundesland → Nat
  | .burgenland => 2 | .kaernten => 4 | .niederoesterreich => 7 | .oberoesterreich => 5 | .salzburg => 3
  | .steiermark => 4 | .tirol => 5 | .vorarlberg => 2 | .wien => 7

/-- Die Zählung des § 3 Abs 2 ergibt 39. -/
theorem regionalwahlkreise_39 :
    ([Bundesland.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol,
      .vorarlberg, .wien].map regionalwahlkreise).sum = 39 := by decide

/-- § 5 Abs 2: Gilt eine kundgemachte Mandatsverteilung für eine Wahl am Tag `wahltag`? `wirksam`: Wirksamkeitsbeginn;
    `naechsteVerlautbart`: Tag der Verlautbarung der nächsten Kundmachung.
    @key 10001199/p5/abs2 -/
def kundmachungGilt (wirksam : Nat) (naechsteVerlautbart : Option Nat) (wahltag : Nat) : Bool :=
  decide (wirksam ≤ wahltag) && (naechsteVerlautbart.map fun v => decide (wahltag < v)).getD true

/-- Von Wirksamkeit bis zur nächsten Verlautbarung, die Tage selbst beidseits. -/
theorem kundmachung_grenzen :
    kundmachungGilt 10 none 10 = true ∧ kundmachungGilt 10 none 9 = false ∧ kundmachungGilt 10 (some 20) 19 = true ∧
    kundmachungGilt 10 (some 20) 20 = false := by decide

/-- § 4 Abs 2: die Verhältniszahl in Tausendsteln, abgeschnitten oder gerundet (`runden`).
    @key 10001199/p4/abs2/satz1
    @key 10001199/p4/abs2/satz2
    @key 10001199/p4/abs2/satz3 -/
def verhaeltniszahl (runden : Bool) (gesamt mandate : Nat) : Nat :=
  if runden then (gesamt * 2000 + mandate) / (2 * mandate) else gesamt * 1000 / mandate

/-- § 4 Abs 3 und 4: der Quotient eines Wahlkreises in Tausendsteln, abgeschnitten oder gerundet. -/
def quotient (runden : Bool) (vz buerger : Nat) : Nat :=
  if runden then (buerger * 2000000 + vz) / (2 * vz) else buerger * 1000000 / vz

/-- Das Ergebnis: sichere Mandate je Wahlkreis, wer an einem Los teilnimmt und wie viele Mandate gelost werden. -/
structure Verteilung where
  mandate : List Nat
  los : List Bool
  losMandate : Nat
  deriving DecidableEq, Repr

/-- § 4 Abs 4 Satz 2 bis 4: die restlichen `r` Mandate nach den größten Resten. Wer mit seinem Rest in jedem Fall dran ist,
    erhält eines; wer im Kreis gleicher Reste nicht alle bedient werden können, nimmt am Los teil. -/
def sicher (reste : List Nat) (r x : Nat) : Bool := decide (reste.countP (fun y => decide (x ≤ y)) ≤ r)

def losberechtigt (reste : List Nat) (r x : Nat) : Bool :=
  decide (reste.countP (fun y => decide (x < y)) < r) && !sicher reste r x

/-- § 4 Abs 3 und 4 mit festgelegter Lesart. `none`: ohne Mandate, ohne Bürger oder wenn die ganzen Zahlen allein schon
    mehr als die Mandate ergeben oder die Reste nicht reichen.
    @key 10001199/p4/abs3
    @key 10001199/p4/abs4/satz1
    @key 10001199/p4/abs4/satz2
    @key 10001199/p4/abs4/satz3
    @key 10001199/p4/abs4/satz4
    @key 10001199/p4/abs5 -/
def hare (runden : Bool) (mandate : Nat) (buerger : List Nat) : Option Verteilung :=
  if mandate = 0 ∨ buerger.sum = 0 then none
  else
    let vz := verhaeltniszahl runden buerger.sum mandate
    if vz = 0 then none
    else
      let q := buerger.map (quotient runden vz)
      let ganz := q.map (· / 1000)
      let reste := q.map (· % 1000)
      if mandate < ganz.sum ∨ buerger.length < mandate - ganz.sum then none
      else
        let r := mandate - ganz.sum
        some ⟨q.map fun x => x / 1000 + (if sicher reste r (x % 1000) then 1 else 0),
          reste.map (losberechtigt reste r), r - reste.countP (sicher reste r)⟩

/-- Die Verteilung nach beiden Lesarten der drei Dezimalstellen; `none`, wenn sie sich unterscheiden. -/
def verteilung (mandate : Nat) (buerger : List Nat) : Option Verteilung :=
  if hare true mandate buerger = hare false mandate buerger then hare false mandate buerger else none

private theorem sicher_le (reste : List Nat) (r : Nat) : reste.countP (sicher reste r) ≤ r := by
  cases h : (reste.filter (sicher reste r)).min? with
  | none =>
    rw [List.min?_eq_none_iff] at h
    rw [List.countP_eq_length_filter, h]; exact Nat.zero_le r
  | some m =>
    obtain ⟨hm, hle⟩ := List.min?_eq_some_iff.mp h
    have hs := (List.mem_filter.mp hm).2
    simp only [sicher, decide_eq_true_eq] at hs
    refine Nat.le_trans (List.countP_mono_left fun x hx hsx => ?_) hs
    simpa using hle x (List.mem_filter.mpr ⟨hx, hsx⟩)

private theorem sum_ganz_add (l : List Nat) (p : Nat → Bool) :
    (l.map fun x => x / 1000 + (if p (x % 1000) then 1 else 0)).sum =
      (l.map (· / 1000)).sum + (l.map (· % 1000)).countP p := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons, ih]; omega

/-- § 4 Abs 4: Sichere und gelostete Mandate ergeben zusammen die Zahl der zu verteilenden Mandate (183). -/
theorem hare_summe (runden : Bool) (mandate : Nat) (buerger : List Nat) (v : Verteilung)
    (h : hare runden mandate buerger = some v) : v.mandate.sum + v.losMandate = mandate := by
  unfold hare at h
  split at h
  · simp at h
  · dsimp only at h
    split at h
    · simp at h
    · split at h
      · simp at h
      · 
        simp only [Option.some.injEq] at h
        subst h
        dsimp only
        rw [sum_ganz_add]
        have := sicher_le ((buerger.map (quotient runden (verhaeltniszahl runden buerger.sum mandate))).map (· % 1000))
          (mandate - ((buerger.map (quotient runden (verhaeltniszahl runden buerger.sum mandate))).map (· / 1000)).sum)
        omega

private theorem verteilung_gleich (m : Nat) (b : List Nat) (v : Option Verteilung) (h1 : hare true m b = v)
    (h2 : hare false m b = v) : verteilung m b = v := by
  unfold verteilung; rw [h1, h2]; simp

/-- Drei Wahlkreise, 10 Mandate: ganze Zahlen 4, 3, 1; die restlichen zwei an die größten Reste. -/
theorem beispiel : verteilung 10 [47, 33, 20] = some ⟨[5, 3, 2], [false, false, false], 0⟩ :=
  verteilung_gleich _ _ _ (by decide) (by decide)

/-- Gleiche Reste am letzten Mandat: Los; die Lesarten stimmen überein. -/
theorem gleiche_reste : verteilung 3 [1, 1] = some ⟨[1, 1], [true, true], 1⟩ :=
  verteilung_gleich _ _ _ (by decide) (by decide)

/-- Ohne Mandate oder Bürger keine Rechnung. -/
theorem keine_rechnung : verteilung 0 [1] = none ∧ verteilung 3 [0, 0] = none :=
  ⟨verteilung_gleich _ _ _ (by decide) (by decide), verteilung_gleich _ _ _ (by decide) (by decide)⟩

/-- § 4 Abs 2 bis 4: beide Lesarten der drei Dezimalstellen an den Grenzen: Abschneiden und kaufmännisch Runden. -/
theorem rundung_grenzen :
    verhaeltniszahl false 1 1 = 1000 ∧ verhaeltniszahl false 2 3 = 666 ∧ verhaeltniszahl true 2 3 = 667 ∧
    verhaeltniszahl true 1 2000 = 1 ∧ verhaeltniszahl true 1 2001 = 0 ∧
    quotient false 1 1 = 1000000 ∧ quotient false 3 1 = 333333 ∧ quotient true 3 2 = 666667 ∧
    quotient true 2000000 1 = 1 ∧ quotient true 2000001 1 = 0 := by decide

/-- Grenzen der Rechnung: ein Mandat, ein Bürger, eine Verhältniszahl von 0,001, ganze Zahlen gleich der Mandatszahl und
    genau so viele Reste wie offene Mandate. -/
theorem rechnung_grenzen :
    hare true 1 [5] = some ⟨[1], [false], 0⟩ ∧ hare true 1 [1] = some ⟨[1], [false], 0⟩ ∧
    hare false 1000 [1] = some ⟨[1000], [false], 0⟩ ∧ hare false 2 [1, 1] = some ⟨[1, 1], [false, false], 0⟩ ∧
    hare true 7 [1] = some ⟨[7], [false], 0⟩ := by decide

/-- Weichen die beiden Lesarten ab, gibt es kein Ergebnis. -/
theorem lesarten_abweichend : verteilung 6 [1, 3] = none := by
  unfold verteilung; rw [ite_eq_right (by decide)]

end AustrianLawLean.NRWO.Wahlkreise
