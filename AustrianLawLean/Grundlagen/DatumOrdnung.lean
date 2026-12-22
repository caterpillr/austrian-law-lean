import AustrianLawLean.Grundlagen.Datum

/-!
# Datum: Ordnung und ein Jahr später (reines Kalendermodul)

Ergänzung zu `Grundlagen/Datum.lean` ohne Gesetzeszitate: die kalendarische Ordnung ist total, und „plus ein Jahr“ erhält die
Reihenfolge. Die Transitivität steht in `Grundlagen/Pflichtschablone.lean`.

## Befunde

* **Ein Jahr später bleibt geordnet (`datum_plusJahre_eins_mono`):** Liegt ein Datum nicht nach einem anderen, gilt das auch für
  die beiden Daten ein Jahr später (Klemmregel für den 29. Februar).

## Nicht modelliert

* Mehr als ein Jahr und Daten mit ungültigem Monat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ordnung der Kalendertage und ein Jahr später (reines Kalendermodul, keine Norm) | `datum_le_total`, `datum_plusJahre_eins_mono`

namespace AustrianLawLean.Grundlagen.DatumOrdnung

open AustrianLawLean.Grundlagen

/-- Ein Jahr nach `d` (Klemmregel für den 29. Februar), ausgeschrieben für gültige Monate. -/
theorem datum_plusJahre_eins (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    Datum.plusJahre d 1 = ⟨d.jahr + 1, d.monat, min d.tag (Datum.tageImMonat (d.jahr + 1) d.monat)⟩ := by
  have hj : (d.monat - 1 + 12 * 1) / 12 = 1 := by omega
  have hm : (d.monat - 1 + 12 * 1) % 12 + 1 = d.monat := by omega
  simp only [Datum.plusJahre, Datum.plusMonate, hj, hm]

/-- Liegt `a` nicht nach `b`, liegt auch `a` plus ein Jahr nicht nach `b` plus ein Jahr. -/
theorem datum_plusJahre_eins_mono (a b : Datum) (ha1 : 1 ≤ a.monat) (ha2 : a.monat ≤ 12) (hb1 : 1 ≤ b.monat)
    (hb2 : b.monat ≤ 12) (h : Datum.le a b = true) :
    Datum.le (Datum.plusJahre a 1) (Datum.plusJahre b 1) = true := by
  rw [datum_plusJahre_eins a ha1 ha2, datum_plusJahre_eins b hb1 hb2]
  obtain ⟨aj, am, ad⟩ := a
  obtain ⟨bj, bm, bd⟩ := b
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  rcases h with h | ⟨rfl, h | ⟨rfl, h⟩⟩
  · left; omega
  · right; exact ⟨rfl, Or.inl h⟩
  · right; exact ⟨rfl, Or.inr ⟨rfl, by omega⟩⟩

/-- Die kalendarische Ordnung ist total: Liegt `a` nicht vor oder auf `b`, liegt `b` vor oder auf `a`. -/
theorem datum_le_total (a b : Datum) (h : Datum.le a b = false) : Datum.le b a = true := by
  simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

end AustrianLawLean.Grundlagen.DatumOrdnung
