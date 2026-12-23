import AustrianLawLean.Grundlagen.Fristende

/-!
# Ortsbild: Beginn nach einer Anzeige, wenn die Behörde nicht binnen Frist untersagt

Gemeinsamer Baustein für Kärnten (§§ 7a, 9 K-OBG) und Salzburg (§ 5 Salzburger Ortsbildschutzgesetz 1999); dieses Modul
zitiert selbst keine Norm. Der rechnerische letzte Tag der Untersagungsfrist kommt vom Aufrufer (Wochen oder Monate nach dem
Einlangen der vollständigen Anzeige).

**Lesart zum Fristende:** An die Frist ist eine Handlung der Behörde geknüpft (die Untersagung). Ob sie auf einem freien Tag
erst am nächsten Werktag endet (§ 33 Abs 2 AVG), ist für diese Frist der Behörde nicht entschieden; das Modell rechnet beide
Enden und antwortet dazwischen `offen` (`Grundlagen.Fristende`).

**Lesart zur verspäteten Untersagung:** Die Gesetze knüpfen den Beginn daran, dass nicht *binnen* der Frist untersagt wird. Eine
Untersagung nach dem Ende der Frist hindert den Beginn im Modell nicht. Ob ein solcher verspäteter Bescheid dennoch bekämpft
werden muss, ist nicht modelliert.

**Annahme:** `untersagtAm` ist der Tag, an dem die Untersagung gegenüber der anzeigenden Person wirksam wird. Die Anzeige ist
vollständig; der rechnerische Tag ist richtig berechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsamer Baustein: Beginn nach Anzeige, wenn nicht binnen Frist untersagt wird (Kärnten, Salzburg) | `verspaetet_wie_nie`, `ja_bleibt`

namespace AustrianLawLean.Ortsbild.Anzeige

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)

/-- Das Ende der Untersagungsfrist: zwischen dem rechnerischen Tag und dem nach § 33 Abs 2 AVG verschobenen Tag (Lesart, siehe
Modulkopf). -/
def fristende (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- Ob nach Ablauf der Frist begonnen werden darf, wenn bis `heute` nichts untersagt ist: `ja` nach dem späteren Ende, `nein` bis
zum früheren, dazwischen `offen`. -/
def nachFristablauf (e : Ende) (heute : Tag) : Wertung :=
  if e.spaet < heute then .ja else if e.frueh < heute then .offen else .nein

/-- Ist die Freigabe (Feststellung der Behörde oder ausdrückliche Zustimmung der Gemeinde) bis `heute` erfolgt? -/
def freigegeben (freigegebenAm : Option Datum) (heute : Datum) : Bool :=
  match freigegebenAm with
  | none => false
  | some f => decide (f.toTag ≤ heute.toTag)

/-- Darf am Tag `heute` mit dem angezeigten Vorhaben begonnen werden? `freigegebenAm`: Tag, an dem die Behörde festgestellt hat,
dass keine Untersagungsgründe entgegenstehen (Kärnten), oder die Gemeinde vor Ablauf der Frist ausdrücklich zugestimmt hat
(Salzburg), `none`: nicht. `freigabeNurVorAblauf`: Die Bestimmung lässt die Freigabe nur „vor Ablauf“ der Frist zählen (§ 5
Abs 1 Salzburg, § 9 Abs 5 K-OBG; § 7a Abs 4 K-OBG nennt keine solche Grenze); eine Freigabe nach dem späteren Fristende wird
dann nicht berücksichtigt. `untersagtAm`: Tag der Untersagung, `none`: keine. Wurde fristgerecht untersagt und zugleich
freigegeben, widersprechen sich die Eingaben: `offen`. -/
def darfBeginnen (rechnerisch : Datum) (freigabeNurVorAblauf : Bool) (untersagtAm freigegebenAm : Option Datum)
    (heute : Datum) : Wertung :=
  let e := fristende rechnerisch
  let v := freigegeben
    (if freigabeNurVorAblauf then freigegebenAm.filter (fun d => decide (d.toTag ≤ e.spaet)) else freigegebenAm) heute
  match untersagtAm with
  | none => if v then .ja else nachFristablauf e heute.toTag
  | some u =>
    if u.toTag ≤ e.frueh then (if v then .offen else .nein)
    else if u.toTag ≤ e.spaet then (if heute.toTag ≤ e.frueh && !v then .nein else .offen)
    else if v then .ja else nachFristablauf e heute.toTag

/-- **Verspätet ist wie nie:** Eine Untersagung nach dem späteren Fristende ändert die Antwort an keinem Tag (Lesart, siehe
Modulkopf). -/
theorem verspaetet_wie_nie (r u h : Datum) (b : Bool) (f : Option Datum) (hu : (fristende r).spaet < u.toTag)
    (hle : (fristende r).frueh ≤ (fristende r).spaet) :
    darfBeginnen r b (some u) f h = darfBeginnen r b none f h := by
  have h1 : ¬ u.toTag ≤ (fristende r).frueh := Nat.not_le.mpr (Nat.lt_of_le_of_lt hle hu)
  have h2 : ¬ u.toTag ≤ (fristende r).spaet := Nat.not_le.mpr hu
  simp [darfBeginnen, h1, h2]

/-- **Einmal ja, immer ja:** Ohne Untersagung bleibt die Antwort `ja` an jedem späteren Tag. -/
theorem ja_bleibt (r h h' : Datum) (b : Bool) (f : Option Datum) (hh : h.toTag ≤ h'.toTag)
    (hja : darfBeginnen r b none f h = .ja) : darfBeginnen r b none f h' = .ja := by
  simp only [darfBeginnen] at hja ⊢
  generalize (if b then f.filter (fun d => decide (d.toTag ≤ (fristende r).spaet)) else f) = f at hja ⊢
  by_cases hv : freigegeben f h' = true
  · simp [hv]
  · have hv0 : freigegeben f h = false := by
      cases f with
      | none => rfl
      | some d =>
        simp only [freigegeben, decide_eq_true_eq, decide_eq_false_iff_not] at hv ⊢
        exact fun hd => hv (Nat.le_trans hd hh)
    simp only [hv0, Bool.false_eq_true, ↓reduceIte, nachFristablauf] at hja
    simp only [hv, nachFristablauf]
    by_cases h1 : (fristende r).spaet < h.toTag
    · have : (fristende r).spaet < h'.toTag := Nat.lt_of_lt_of_le h1 hh
      simp [this]
    · simp only [h1, ↓reduceIte] at hja
      split at hja <;> exact absurd hja (by decide)

/-- Beispiel: Zwei Wochen ab Montag, 4. Jänner 2027, enden am Montag, 18. Jänner 2027; ohne Untersagung darf am 19. begonnen
werden, am 18. noch nicht, und die Untersagung am 25. Jänner kommt zu spät. -/
example : darfBeginnen ⟨2027, 1, 18⟩ true none none ⟨2027, 1, 19⟩ = .ja ∧
    darfBeginnen ⟨2027, 1, 18⟩ true none none ⟨2027, 1, 18⟩ = .nein ∧
    darfBeginnen ⟨2027, 1, 18⟩ true (some ⟨2027, 1, 25⟩) none ⟨2027, 1, 26⟩ = .ja ∧
    darfBeginnen ⟨2027, 1, 18⟩ true (some ⟨2027, 1, 18⟩) none ⟨2027, 1, 26⟩ = .nein ∧
    darfBeginnen ⟨2027, 1, 18⟩ true none (some ⟨2027, 1, 10⟩) ⟨2027, 1, 9⟩ = .nein ∧
    darfBeginnen ⟨2027, 1, 18⟩ true none (some ⟨2027, 1, 10⟩) ⟨2027, 1, 10⟩ = .ja ∧
    darfBeginnen ⟨2027, 1, 16⟩ true (some ⟨2027, 1, 18⟩) none ⟨2027, 1, 10⟩ = .nein := by decide +kernel

/-- Beispiel: Das rechnerische Ende Samstag, 16. Jänner 2027, rückt nach § 33 Abs 2 AVG auf Montag, 18. Jänner; am 18. ist offen,
ob schon begonnen werden darf, und eine Untersagung an diesem Tag ist offen wirksam. -/
example : darfBeginnen ⟨2027, 1, 16⟩ true none none ⟨2027, 1, 18⟩ = .offen ∧
    darfBeginnen ⟨2027, 1, 16⟩ true none none ⟨2027, 1, 19⟩ = .ja ∧
    darfBeginnen ⟨2027, 1, 16⟩ true (some ⟨2027, 1, 18⟩) none ⟨2027, 2, 1⟩ = .offen := by decide +kernel

/-- Beispiel zu `ja_bleibt`: Darf am 19. Jänner begonnen werden, dann auch am 1. März. -/
example : darfBeginnen ⟨2027, 1, 18⟩ true none none ⟨2027, 3, 1⟩ = .ja :=
  ja_bleibt ⟨2027, 1, 18⟩ ⟨2027, 1, 19⟩ ⟨2027, 3, 1⟩ true none (by decide +kernel) (by decide +kernel)

/-- Beispiel zu `verspaetet_wie_nie`. -/
example : darfBeginnen ⟨2027, 1, 18⟩ true (some ⟨2027, 1, 25⟩) none ⟨2027, 1, 26⟩
    = darfBeginnen ⟨2027, 1, 18⟩ true none none ⟨2027, 1, 26⟩ :=
  verspaetet_wie_nie _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- Beispiel: Eine Zustimmung nach Ablauf heilt eine rechtzeitige Untersagung nicht, wo die Bestimmung „vor Ablauf“ verlangt;
ohne diese Grenze (§ 7a Abs 4 K-OBG) bleibt die Lage offen. -/
example : darfBeginnen ⟨2027, 3, 4⟩ true (some ⟨2027, 2, 1⟩) (some ⟨2027, 4, 1⟩) ⟨2027, 5, 1⟩ = .nein ∧
    darfBeginnen ⟨2027, 3, 4⟩ false (some ⟨2027, 2, 1⟩) (some ⟨2027, 4, 1⟩) ⟨2027, 5, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.Ortsbild.Anzeige
