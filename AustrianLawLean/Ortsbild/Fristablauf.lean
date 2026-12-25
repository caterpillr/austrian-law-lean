import AustrianLawLean.Grundlagen.Fristende

/-!
# Ortsbild: Ist eine Frist zum Handeln ungenützt verstrichen?

Gemeinsamer Baustein für die Fristen der Ortsbildgesetze, an deren Ende eine Handlung eines Betroffenen hängt (Übernahme eines
entfernten Gegenstandes, nachträgliches Ansuchen, Vollendung einer Anlage); dieses Modul zitiert selbst keine Norm.

**Lesart zum Fristende:** Das Ende (`Grundlagen.Fristende.Ende`) berechnet der Aufrufer; ist offen, ob ein Ende an einem freien Tag
auf den nächsten Werktag rückt, gibt es zwei Tage, und dazwischen ist die Antwort `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsamer Baustein: Frist zum Handeln ungenützt verstrichen (Ortsbildgesetze) | `versaeumt_bleibt`, `rechtzeitig_nie_versaeumt`

namespace AustrianLawLean.Ortsbild.Fristablauf

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)

/-- Ist die Frist mit dem Ende `e` am Tag `heute` versäumt? `gehandeltAm`: Tag der Handlung, `none`: bis `heute` nicht gehandelt.
`ja`: versäumt, `nein`: (noch) nicht, `offen`: hängt von der offenen Verschiebung ab. -/
def versaeumt (e : Ende) (gehandeltAm : Option Datum) (heute : Datum) : Wertung :=
  match gehandeltAm with
  | some u => Wertung.nicht (e.rechtzeitig u.toTag)
  | none => if heute.toTag ≤ e.frueh then .nein else if e.spaet < heute.toTag then .ja else .offen

/-- **Wer rechtzeitig handelt, versäumt nie:** Steht fest, dass die Handlung rechtzeitig war, ist die Antwort an jedem Tag `nein`. -/
theorem rechtzeitig_nie_versaeumt (e : Ende) (u heute : Datum) (h : e.rechtzeitig u.toTag = .ja) :
    versaeumt e (some u) heute = .nein := by
  simp [versaeumt, h, Wertung.nicht]

/-- **Versäumt bleibt versäumt:** Wurde nicht gehandelt und steht die Versäumung fest, so auch an jedem späteren Tag. -/
theorem versaeumt_bleibt (e : Ende) (h h' : Datum) (hh : h.toTag ≤ h'.toTag)
    (hv : versaeumt e none h = .ja) : versaeumt e none h' = .ja := by
  simp only [versaeumt] at hv ⊢
  by_cases h1 : h.toTag ≤ e.frueh
  · simp [h1] at hv
  · by_cases h2 : e.spaet < h.toTag
    · have h3 : ¬ h'.toTag ≤ e.frueh := by omega
      have h4 : e.spaet < h'.toTag := Nat.lt_of_lt_of_le h2 hh
      simp [h3, h4]
    · simp [h1, h2] at hv

/-- Beispiele zu `versaeumt`: bis zum Fristtag `nein`, danach `ja`; bei zwei möglichen Enden dazwischen `offen`. -/
example :
    versaeumt (.am (Datum.toTag ⟨2027, 2, 4⟩)) none ⟨2027, 2, 4⟩ = .nein ∧
    versaeumt (.am (Datum.toTag ⟨2027, 2, 4⟩)) none ⟨2027, 2, 5⟩ = .ja ∧
    versaeumt (.am (Datum.toTag ⟨2027, 2, 4⟩)) (some ⟨2027, 2, 4⟩) ⟨2027, 3, 1⟩ = .nein ∧
    versaeumt (.offen (Datum.toTag ⟨2027, 2, 6⟩) (Datum.toTag ⟨2027, 2, 8⟩)) none ⟨2027, 2, 7⟩ = .offen := by decide +kernel

example : versaeumt (.am (Datum.toTag ⟨2027, 2, 4⟩)) (some ⟨2027, 2, 3⟩) ⟨2027, 6, 1⟩ = .nein :=
  rechtzeitig_nie_versaeumt _ _ _ (by decide +kernel)

example : versaeumt (.am (Datum.toTag ⟨2027, 2, 4⟩)) none ⟨2027, 6, 1⟩ = .ja :=
  versaeumt_bleibt _ ⟨2027, 2, 5⟩ _ (by decide +kernel) (by decide +kernel)

end AustrianLawLean.Ortsbild.Fristablauf
