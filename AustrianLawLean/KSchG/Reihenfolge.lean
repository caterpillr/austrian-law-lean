import AustrianLawLean.KSchG.Ruecktritt

/-!
# „Zwölf Monate und 14 Tage“: wann die beiden Reihenfolgen abweichen, für jeden Fristbeginn (§ 3 Abs 1 KSchG)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 3 (`NOR40204682`, seit 1. Jänner 2019).

Zitat (gekürzt):
* **§ 3 Abs 1 Satz 4 KSchG:** „Ist die Ausfolgung einer solchen Urkunde unterblieben, so steht dem Verbraucher das
  Rücktrittsrecht für eine Frist von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu;“

Der Wortlaut sagt nicht, ob erst die zwölf Monate und dann die 14 Tage gezählt werden (`monateZuerst`) oder erst die 14
Tage und dann die zwölf Monate (`tageZuerst`), siehe `KSchG.Ruecktritt.LesartReihenfolge` (Lesart, Issue #400). In
`KSchG/Ruecktritt.lean` war die Abweichung beider Lesarten nur an Beispielen bewiesen und für die Jahre 2000 bis 2399
nachgerechnet. Dieses Modul beweist sie **für jeden gültigen Fristbeginn ab dem Jahr 1600** und für jede Jahreszahl, ohne
eine Definition zu ändern. Die Monatsrechnung (gleicher Kalendertag, sonst Monatsletzter) ist
`Grundlagen.Datum.plusMonate`, wie sie auch § 902 Abs 2 ABGB und § 32 Abs 2 AVG verlangen.

## Rechtsprechung

Keine. Abfrage `ris.py judikatur "zwölf Monaten und 14 Tagen" --gericht Justiz` am 10. 12. 2026 (siehe
`KSchG.Ruecktritt.LesartReihenfolge`): kein Treffer zum KSchG. Dieses Modul entscheidet die Reihenfolge nicht, es zeigt nur,
wo die Frage überhaupt eine Rolle spielt.

## Befunde

* **Genau wann die Lesarten abweichen (`abweichung_iff`):** Für jeden gültigen Fristbeginn ab 1600 gilt: Die beiden Lesarten enden an
  verschiedenen Tagen genau dann, wenn der Beginn vom 15. bis 28. Februar liegt (`spaetFebruar`) und das Beginnjahr oder das
  Folgejahr ein Schaltjahr ist. Beginn am 29. Februar zählt nicht dazu (`schaltjahr_neunundzwanzig_gleich`).
* **Die Abweichung beträgt genau einen Tag, in beide Richtungen (`tage_spaeter_bei_schaltjahr_im_folgejahr`,
  `tage_frueher_bei_schaltjahr_im_beginnjahr`, `abweichung_hoechstens_ein_tag`):** Ist das Folgejahr ein Schaltjahr
  (2023 → 2024), endet die Frist nach `tageZuerst` einen Tag später, ist das Beginnjahr eines (2028 → 2029), einen Tag früher.
* **Außerhalb des 15. bis 28. Februars oder ohne Schaltjahr keine Abweichung (`gleich_ausser_spaetfebruar`,
  `gleich_ohne_schaltjahr`).**
* **Zählung:** Das passt zu den 2 716 abweichenden Fristbeginnen in 400 Jahren aus der Nachrechnung (97 Schaltjahre, je zwei
  betroffene Beginnjahre, je 14 Tage); der Beweis hier gilt dagegen für jedes Jahr ab 1600, die Zählung selbst ist hier nicht
  bewiesen.

## Nicht modelliert

* Welche Reihenfolge gilt: nicht entschieden (Issue #400); das Modul vergleicht nur.
* Die Fälle mit Urkunde (14 Tage ab Übergabe, Nachholung) und die Verschiebung eines Fristendes auf einen Werktag.
* Jahre vor 2000 (die Zählung hier beginnt am 1. 1. 2000).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Satz 4 KSchG: „zwölf Monate und 14 Tage“, die beiden Reihenfolgen für jeden Fristbeginn ab 1600 | `abweichung_iff`, `tage_monate_allgemein`, `tage_spaeter_bei_schaltjahr_im_folgejahr`, `tage_frueher_bei_schaltjahr_im_beginnjahr`, `abweichung_hoechstens_ein_tag`

namespace AustrianLawLean.KSchG.Reihenfolge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-- Das Datum 14 Tage nach `d`, geschlossen angegeben (Monats- und Jahreswechsel). -/
def plus14 (d : Datum) : Datum :=
  if d.tag + 14 ≤ tageImMonat d.jahr d.monat then ⟨d.jahr, d.monat, d.tag + 14⟩
  else if d.monat < 12 then ⟨d.jahr, d.monat + 1, d.tag + 14 - tageImMonat d.jahr d.monat⟩
  else ⟨d.jahr + 1, 1, d.tag + 14 - 31⟩

theorem schaltjahr_nicht_benachbart (j : Nat) (h : schaltjahr j = true) : schaltjahr (j + 1) = false := by
  simp only [schaltjahr, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq] at h
  simp only [schaltjahr]
  cases h' : (((j + 1) % 4 == 0 && (j + 1) % 100 != 0) || (j + 1) % 400 == 0) <;> simp_all <;> omega

theorem plus14_spec (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    (plus14 d).gueltig = true ∧ toTag (plus14 d) = toTag d + 14 := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hdim := tageImMonat_28_31 d.jahr d.monat h1 h2
  have hs := tageVorJahr_succ d.jahr h1600
  unfold plus14
  split
  · rename_i h
    refine ⟨by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega, ?_⟩
    simp only [toTag]; omega
  · rename_i h
    split
    · rename_i hm
      have hsu := tageVorMonat_succ d.jahr d.monat h1 (by omega)
      have hdim' := tageImMonat_28_31 d.jahr (d.monat + 1) (by omega) (by omega)
      refine ⟨by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega, ?_⟩
      simp only [toTag]; omega
    · rename_i hm
      have hm12 : d.monat = 12 := by omega
      have hdim31 : tageImMonat d.jahr d.monat = 31 := by rw [hm12]; simp [tageImMonat]
      refine ⟨by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]; simp [tageImMonat]; omega, ?_⟩
      have hdz := tageVorMonat_dezember d.jahr
      simp only [toTag]
      rw [hm12]
      by_cases hsj : schaltjahr d.jahr = true
      · simp [tageVorMonat, hsj, schaltjahr_nicht_benachbart d.jahr hsj] at hdz hs ⊢
        omega
      · simp [tageVorMonat, hsj] at hdz hs ⊢
        omega

theorem monat_faelle (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
  omega

theorem ofTag_vierzehn (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    ofTag (toTag d + 14) = plus14 d := by
  obtain ⟨hg, ht⟩ := plus14_spec d hd h1600
  have hj : 1600 ≤ (plus14 d).jahr := by
    unfold plus14; split <;> try split
    all_goals simp only; omega
  rw [← ht]
  exact ofTag_toTag _ hg hj

theorem plusMonate_zwoelf (x : Datum) (hx : 1 ≤ x.monat ∧ x.monat ≤ 12) :
    plusMonate x 12 = ⟨x.jahr + 1, x.monat, min x.tag (tageImMonat (x.jahr + 1) x.monat)⟩ := by
  simp only [plusMonate, mk.injEq]
  refine ⟨by omega, by omega, ?_⟩
  rw [show (x.monat - 1 + 12) % 12 + 1 = x.monat by omega,
    show x.jahr + (x.monat - 1 + 12) / 12 = x.jahr + 1 by omega]

/-- Fristbeginn vom 15. bis 28. Februar: die Beginne, bei denen die beiden Lesarten abweichen können. -/
def spaetFebruar (d : Datum) : Bool := d.monat == 2 && 15 ≤ d.tag && d.tag ≤ 28

/-- **Satz (Hauptsatz):** Für jeden gültigen Fristbeginn `d` ab 1600 gilt: das Ende der langen Frist nach `tageZuerst` plus
    1 (wenn das Beginnjahr ein Schaltjahr ist und der Beginn vom 15. bis 28. Februar liegt) ist gleich dem Ende nach
    `monateZuerst` plus 1 (wenn das Folgejahr ein Schaltjahr ist und der Beginn vom 15. bis 28. Februar liegt). Beweis über die
    Tageszählung: `plus14` gibt das Datum 14 Tage später geschlossen an, `plusMonate_zwoelf` die zwölf Monate. -/
theorem tage_monate_allgemein (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    Ruecktritt.langesEnde .tageZuerst d + (if schaltjahr d.jahr = true ∧ spaetFebruar d = true then 1 else 0) =
      Ruecktritt.langesEnde .monateZuerst d + (if schaltjahr (d.jahr + 1) = true ∧ spaetFebruar d = true then 1 else 0) := by
  have hd' := hd
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  have hs := tageVorJahr_succ d.jahr h1600
  have hs' := tageVorJahr_succ (d.jahr + 1) (by omega)
  have hnb := schaltjahr_nicht_benachbart d.jahr
  have hnb' := schaltjahr_nicht_benachbart (d.jahr + 1)
  simp only [Ruecktritt.langesEnde, AVG.Fristen.Datum.ofTag, AVG.Fristen.Datum.toTag, AVG.Fristen.plusMonate]
  rw [ofTag_vierzehn d hd h1600, plusMonate_zwoelf d ⟨h1, h2⟩]
  have hdim := tageImMonat_28_31 d.jahr d.monat h1 h2
  have hdim1 := tageImMonat_28_31 (d.jahr + 1) d.monat h1 h2
  unfold plus14 spaetFebruar
  split
  · rw [plusMonate_zwoelf ⟨d.jahr, d.monat, d.tag + 14⟩ ⟨h1, h2⟩]
    simp only [Datum.toTag]
    generalize d.monat = m at *
    generalize d.tag = t at *
    rcases monat_faelle m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [tageVorMonat, tageImMonat] at * <;>
    cases hs1 : schaltjahr d.jahr <;> cases hs2 : schaltjahr (d.jahr + 1) <;>
    simp_all <;> (repeat' split) <;> omega
  · split
    · rename_i hm
      have hdim2 := tageImMonat_28_31 d.jahr (d.monat + 1) (by omega) (by omega)
      have hdim3 := tageImMonat_28_31 (d.jahr + 1) (d.monat + 1) (by omega) (by omega)
      rw [plusMonate_zwoelf ⟨d.jahr, d.monat + 1, d.tag + 14 - tageImMonat d.jahr d.monat⟩
        ⟨by show 1 ≤ d.monat + 1; omega, by show d.monat + 1 ≤ 12; omega⟩]
      simp only [Datum.toTag]
      generalize d.monat = m at *
      generalize d.tag = t at *
      rcases monat_faelle m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp only [tageVorMonat, tageImMonat] at * <;>
      cases hs1 : schaltjahr d.jahr <;> cases hs2 : schaltjahr (d.jahr + 1) <;>
      simp_all <;> (repeat' split) <;> omega
    · rename_i hm
      rw [plusMonate_zwoelf ⟨d.jahr + 1, 1, d.tag + 14 - 31⟩ ⟨by show 1 ≤ 1; omega, by show 1 ≤ 12; omega⟩]
      simp only [Datum.toTag]
      generalize d.monat = m at *
      generalize d.tag = t at *
      rcases monat_faelle m h1 h2 with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp only [tageVorMonat, tageImMonat] at * <;>
      cases hs1 : schaltjahr d.jahr <;> cases hs2 : schaltjahr (d.jahr + 1) <;>
      simp_all <;> (repeat' split) <;> omega

open Ruecktritt in
/-- **Satz:** Außerhalb des 15. bis 28. Februars enden beide Lesarten am selben Tag (für jeden Fristbeginn ab 1600). -/
theorem gleich_ausser_spaetfebruar (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
    (h : spaetFebruar d = false) : langesEnde .tageZuerst d = langesEnde .monateZuerst d := by
  have := tage_monate_allgemein d hd h1600
  simp [h] at this
  omega

open Ruecktritt in
/-- **Satz:** Ist weder das Beginnjahr noch das Folgejahr ein Schaltjahr, enden beide Lesarten am selben Tag. -/
theorem gleich_ohne_schaltjahr (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
    (h1 : schaltjahr d.jahr = false) (h2 : schaltjahr (d.jahr + 1) = false) :
    langesEnde .tageZuerst d = langesEnde .monateZuerst d := by
  have := tage_monate_allgemein d hd h1600
  simp [h1, h2] at this
  omega

open Ruecktritt in
/-- **Satz (Folgejahr ein Schaltjahr):** Beginnt die Frist vom 15. bis 28. Februar und ist das Folgejahr ein Schaltjahr,
    endet sie nach `tageZuerst` genau einen Tag später als nach `monateZuerst`. -/
theorem tage_spaeter_bei_schaltjahr_im_folgejahr (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
    (hf : spaetFebruar d = true) (hs : schaltjahr (d.jahr + 1) = true) :
    langesEnde .tageZuerst d = langesEnde .monateZuerst d + 1 := by
  have := tage_monate_allgemein d hd h1600
  have h0 := schaltjahr_nicht_benachbart d.jahr
  have h1 : schaltjahr d.jahr = false := by
    cases h : schaltjahr d.jahr
    · rfl
    · have := h0 h; simp_all
  simp [h1, hs, hf] at this
  omega

open Ruecktritt in
/-- **Satz (Beginnjahr ein Schaltjahr):** Beginnt die Frist vom 15. bis 28. Februar eines Schaltjahrs, endet sie nach
    `tageZuerst` genau einen Tag früher als nach `monateZuerst`. -/
theorem tage_frueher_bei_schaltjahr_im_beginnjahr (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr)
    (hf : spaetFebruar d = true) (hs : schaltjahr d.jahr = true) :
    langesEnde .tageZuerst d + 1 = langesEnde .monateZuerst d := by
  have := tage_monate_allgemein d hd h1600
  have h2 := schaltjahr_nicht_benachbart d.jahr hs
  simp [h2, hs, hf] at this
  omega

open Ruecktritt in
/-- **Satz (genau wann):** Die beiden Lesarten enden genau dann an verschiedenen Tagen, wenn der Fristbeginn vom 15. bis
    28. Februar liegt und das Beginnjahr oder das Folgejahr ein Schaltjahr ist. -/
theorem abweichung_iff (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    langesEnde .tageZuerst d ≠ langesEnde .monateZuerst d ↔
      (spaetFebruar d = true ∧ (schaltjahr d.jahr = true ∨ schaltjahr (d.jahr + 1) = true)) := by
  constructor
  · intro h
    by_cases hf : spaetFebruar d = true
    · refine ⟨hf, ?_⟩
      by_cases h1 : schaltjahr d.jahr = true
      · exact Or.inl h1
      · by_cases h2 : schaltjahr (d.jahr + 1) = true
        · exact Or.inr h2
        · exact absurd (gleich_ohne_schaltjahr d hd h1600 (by simpa using h1) (by simpa using h2)) h
    · exact absurd (gleich_ausser_spaetfebruar d hd h1600 (by simpa using hf)) h
  · rintro ⟨hf, h1 | h2⟩
    · have := tage_frueher_bei_schaltjahr_im_beginnjahr d hd h1600 hf h1
      omega
    · have := tage_spaeter_bei_schaltjahr_im_folgejahr d hd h1600 hf h2
      omega

open Ruecktritt in
/-- **Satz:** Die Lesarten unterscheiden sich nie um mehr als einen Tag. -/
theorem abweichung_hoechstens_ein_tag (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    langesEnde .tageZuerst d ≤ langesEnde .monateZuerst d + 1 ∧
      langesEnde .monateZuerst d ≤ langesEnde .tageZuerst d + 1 := by
  have := tage_monate_allgemein d hd h1600
  split at this <;> split at this <;> omega

/-- **Satz:** Beginnt die Frist am 29. Februar eines Schaltjahrs `j` (ab 1600), enden beide Lesarten am selben Tag. -/
theorem schaltjahr_neunundzwanzig_gleich (j : Nat) (hj : 1600 ≤ j) (h : schaltjahr j = true) :
    Ruecktritt.langesEnde .tageZuerst ⟨j, 2, 29⟩ = Ruecktritt.langesEnde .monateZuerst ⟨j, 2, 29⟩ := by
  refine gleich_ausser_spaetfebruar ⟨j, 2, 29⟩ ?_ hj (by simp [spaetFebruar])
  simp [gueltig, tageImMonat, h]

/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

open Ruecktritt in
/-- Beispiel zu `tage_spaeter_bei_schaltjahr_im_folgejahr`: Fristbeginn 17. Februar 2023, das Folgejahr 2024 ist ein
    Schaltjahr; `tageZuerst` endet einen Tag später als `monateZuerst`. -/
example : langesEnde .tageZuerst ⟨2023, 2, 17⟩ = langesEnde .monateZuerst ⟨2023, 2, 17⟩ + 1 :=
  tage_spaeter_bei_schaltjahr_im_folgejahr ⟨2023, 2, 17⟩ (by decide) (by decide) (by decide) (by decide)

open Ruecktritt in
/-- Beispiel zu `tage_frueher_bei_schaltjahr_im_beginnjahr`: Fristbeginn 15. Februar 2028 (Schaltjahr); `tageZuerst`
    endet einen Tag früher. -/
example : langesEnde .tageZuerst ⟨2028, 2, 15⟩ + 1 = langesEnde .monateZuerst ⟨2028, 2, 15⟩ :=
  tage_frueher_bei_schaltjahr_im_beginnjahr ⟨2028, 2, 15⟩ (by decide) (by decide) (by decide) (by decide)

open Ruecktritt in
/-- Beispiel zu `gleich_ohne_schaltjahr`: Fristbeginn 20. Februar 2025, weder 2025 noch 2026 ist ein Schaltjahr; beide
    Lesarten enden am selben Tag. -/
example : langesEnde .tageZuerst ⟨2025, 2, 20⟩ = langesEnde .monateZuerst ⟨2025, 2, 20⟩ :=
  gleich_ohne_schaltjahr ⟨2025, 2, 20⟩ (by decide) (by decide) (by decide) (by decide)

open Ruecktritt in
/-- Beispiel zu `gleich_ausser_spaetfebruar`, Grenze beidseitig: Am 14. Februar 2023 und am 1. März 2023 sind beide
    Lesarten gleich (kein früherer Beginn als 15. Februar und kein späterer als 28. Februar weicht ab), am 15. und am
    28. Februar 2023 nicht. -/
example :
    langesEnde .tageZuerst ⟨2023, 2, 14⟩ = langesEnde .monateZuerst ⟨2023, 2, 14⟩ ∧
    langesEnde .tageZuerst ⟨2023, 2, 15⟩ ≠ langesEnde .monateZuerst ⟨2023, 2, 15⟩ ∧
    langesEnde .tageZuerst ⟨2023, 2, 28⟩ ≠ langesEnde .monateZuerst ⟨2023, 2, 28⟩ ∧
    langesEnde .tageZuerst ⟨2023, 3, 1⟩ = langesEnde .monateZuerst ⟨2023, 3, 1⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact gleich_ausser_spaetfebruar ⟨2023, 2, 14⟩ (by decide) (by decide) (by decide)
  · exact (abweichung_iff ⟨2023, 2, 15⟩ (by decide) (by decide)).2 (by decide)
  · exact (abweichung_iff ⟨2023, 2, 28⟩ (by decide) (by decide)).2 (by decide)
  · exact gleich_ausser_spaetfebruar ⟨2023, 3, 1⟩ (by decide) (by decide) (by decide)

end AustrianLawLean.KSchG.Reihenfolge
