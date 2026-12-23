import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fischerei: „noch nicht vollendet“ am Geburtstag selbst

Keine Rechtsauskunft. Siehe README.

Dieses Modul zitiert keine Norm. Es hält eine Lesartenfrage fest, die die Altersgrenzen mehrerer Fischereigesetze (Kärnten,
Salzburg, Tirol, Vorarlberg, Wien) gemeinsam haben: Ob das `n`-te Lebensjahr am `n`-ten Geburtstag schon vollendet ist
(`Datum.vollendetAmAnfang`, Konvention des Repos) oder erst mit dessen Ablauf (`Datum.vollendetNachAblauf`; zur Spannung
der Rechtsprechung siehe `Grundlagen/Lebensalter.lean`). Statt eine Lesart festzulegen, gibt `unterBisVollendet` genau an
diesem einen Tag `offen`.

Offen lassen den Tag nur die Höchstgrenzen. Untergrenzen für den Erwerb eines Rechts (Tirol § 16, Salzburg § 16) gelten am
Geburtstag (§ 903 Satz 1 ABGB). Nicht umgestellt sind die Funktionen mit `alter : Nat` und die Grenzen, die weiter nach der
Konvention rechnen (Kärnten § 25, Wien § 27 Abs 2, Vorarlberg § 12).
-/

-- Modultabelle: Altersgrenzen der Fischereigesetze von fünf Ländern, offener Geburtstag | `unterBisVollendet_offen_gdw`, `unterBisVollendet_ja_lebensalter`

namespace AustrianLawLean.Fischerei

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ist das `n`-te Lebensjahr am `stichtag` noch nicht vollendet (‚bis zum vollendeten `n`-ten Lebensjahr‘, „noch nicht
vollendet“)? `ja` vor dem `n`-ten Geburtstag, `nein` nach ihm, `offen` an ihm: Dort gehen die beiden Vollendungsregeln
auseinander. Die Verneinung ist „vollendet haben“. -/
def unterBisVollendet (geb stichtag : Datum) (n : Nat) : Wertung :=
  if Datum.vollendetNachAblauf geb stichtag n then nein
  else if Datum.vollendetAmAnfang geb stichtag n then offen
  else ja

/-- Offen ist genau der `n`-te Geburtstag. -/
theorem unterBisVollendet_offen_gdw (geb stichtag : Datum) (n : Nat) :
    unterBisVollendet geb stichtag n = offen ↔ stichtag = Datum.geburtstag geb n := by
  constructor
  · intro h
    unfold unterBisVollendet at h
    split at h
    · exact absurd h (by simp)
    · rename_i hn
      split at h
      · rename_i ha
        obtain ⟨sj, sm, st⟩ := stichtag
        simp only [Datum.vollendetNachAblauf, Datum.vollendetAmAnfang, Datum.lt, Datum.le, Bool.or_eq_true,
          Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hn ha
        show (⟨sj, sm, st⟩ : Datum) = ⟨(Datum.geburtstag geb n).jahr, (Datum.geburtstag geb n).monat,
          (Datum.geburtstag geb n).tag⟩
        simp only [Datum.mk.injEq]
        omega
      · exact absurd h (by simp)
  · intro h
    have h2 := Datum.am_geburtstag_unterschied geb n
    simp [unterBisVollendet, h, h2.1, h2.2]

/-- Ein festes `ja` heißt für gültige Daten: Die Zahl der vollendeten Lebensjahre (`Datum.lebensalter`) ist kleiner als `n`. -/
theorem unterBisVollendet_ja_lebensalter (geb stichtag : Datum) (n : Nat) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : unterBisVollendet geb stichtag n = ja) :
    Datum.lebensalter geb stichtag < n := by
  have ha : Datum.vollendetAmAnfang geb stichtag n = false := by
    unfold unterBisVollendet at h
    split at h
    · exact absurd h (by simp)
    · split at h
      · exact absurd h (by simp)
      · rename_i ha; simpa using ha
  have h2 : ¬ n ≤ Datum.lebensalter geb stichtag := fun h' =>
    absurd ((Datum.lebensalter_charakterisierung geb stichtag n hg hle).mpr h') (by simp [ha])
  omega

/-- Ein festes `nein` heißt für gültige Daten: Mindestens `n` Lebensjahre sind vollendet. -/
theorem unterBisVollendet_nein_lebensalter (geb stichtag : Datum) (n : Nat) (hg : geb.gueltig = true)
    (hle : Datum.le geb stichtag = true) (h : unterBisVollendet geb stichtag n = nein) :
    n ≤ Datum.lebensalter geb stichtag := by
  have ha : Datum.vollendetNachAblauf geb stichtag n = true := by
    unfold unterBisVollendet at h
    split at h
    · rename_i ha; exact ha
    · split at h <;> exact absurd h (by simp)
  exact (Datum.lebensalter_charakterisierung geb stichtag n hg hle).mp
    (Datum.nach_ablauf_impliziert_am_anfang geb stichtag n ha)

/-- Wer am `m`-ten Geburtstag steht, hat ein höheres `n`-tes Lebensjahr sicher noch nicht vollendet. -/
theorem unterBisVollendet_hoeher (geb : Datum) (m n : Nat) (h : m < n) :
    unterBisVollendet geb (Datum.geburtstag geb m) n = ja := by
  have hj : (Datum.geburtstag geb m).jahr < (Datum.geburtstag geb n).jahr := by
    simp only [Datum.geburtstag]; omega
  have h1 : Datum.vollendetNachAblauf geb (Datum.geburtstag geb m) n = false := by
    simp only [Datum.vollendetNachAblauf, Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_imp, decide_eq_false_iff_not,
      beq_iff_eq]
    omega
  have h2 : Datum.vollendetAmAnfang geb (Datum.geburtstag geb m) n = false := by
    simp only [Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_imp, decide_eq_false_iff_not,
      beq_iff_eq]
    omega
  simp [unterBisVollendet, h1, h2]

/-- Wer am `n`-ten Geburtstag steht, hat ein niedrigeres `m`-tes Lebensjahr sicher vollendet. -/
theorem unterBisVollendet_niedriger (geb : Datum) (m n : Nat) (h : m < n) :
    unterBisVollendet geb (Datum.geburtstag geb n) m = nein := by
  have h1 : Datum.vollendetNachAblauf geb (Datum.geburtstag geb n) m = true := by
    have hj : (Datum.geburtstag geb m).jahr < (Datum.geburtstag geb n).jahr := by
      simp only [Datum.geburtstag]; omega
    simp [Datum.vollendetNachAblauf, Datum.lt, hj]
  simp [unterBisVollendet, h1]

example : unterBisVollendet ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ 14 = ja := by decide
example : unterBisVollendet ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = offen := by decide
example : unterBisVollendet ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = nein := by decide
example : unterBisVollendet ⟨2012, 5, 15⟩ ⟨2022, 5, 15⟩ 14 = ja := unterBisVollendet_hoeher ⟨2012, 5, 15⟩ 10 14 (by decide)
example : unterBisVollendet ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 10 = nein := unterBisVollendet_niedriger ⟨2012, 5, 15⟩ 10 14 (by decide)
example : Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ < 14 :=
  unterBisVollendet_ja_lebensalter _ _ _ (by decide) (by decide) (by decide)
example : 14 ≤ Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ :=
  unterBisVollendet_nein_lebensalter _ _ _ (by decide) (by decide) (by decide)

end AustrianLawLean.Fischerei
