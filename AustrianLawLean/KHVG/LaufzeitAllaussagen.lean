import AustrianLawLean.KHVG.Laufzeit

/-!
# Allaussagen zu Laufzeit, Kündigung und Prämienanpassung der Kfz-Haftpflicht (Ergänzung zu `KHVG/Laufzeit.lean`)

Fassung: wie `KHVG/Laufzeit.lean` (RIS, geltende Fassung am 5. Dezember 2026, KHVG 1994, Gesetzesnummer 10012323: § 14 `NOR12154638`,
§ 14a `NOR40055764`, § 14b `NOR40088462`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. Wortlaut der Bestimmungen,
Lesarten (Issue #77) und Rechtsprechung stehen im Kopf von `KHVG/Laufzeit.lean`; hier wird nichts davon neu behauptet. Die Beispielsätze in
`KHVG/Laufzeit.lean` prüfen einzelne Daten (`decide`); hier stehen Aussagen **für alle gültigen Daten ab dem Jahr 2000**
(`Datum.gueltig`, `2000 ≤ jahr`, wie in `Grundlagen/Datum.lean`).

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Länge der ersten Laufzeit (§ 14 Abs 1):** Beginnt der Vertrag an einem Monatsersten, endet er 365 oder 366 Tage später
  (`laufzeit_monatserster`), sonst 366 bis 396 Tage später (`laufzeit_sonst`); beide Grenzen werden erreicht (`laufzeit_grenzen`).
  Die erste Laufzeit nach der Regel des Abs 1 dauert also mindestens 365 und höchstens 396 Tage (ein Schaltjahr von 366 Tagen plus die höchstens 30 Tage vom zweiten Tag eines 31-tägigen Monats bis zum nächsten Monatsersten).
  Das sagt nichts darüber, wie lange der Versicherungsnehmer gebunden ist: Eine vereinbarte kürzere Laufzeit (§ 14 Abs 1 am Ende, Abs 2 Satz 2) und das Kündigungsrecht bei Prämienerhöhung (§ 14a) bleiben unberührt, und ein Beginn an einem
  Monatsersten gilt hier ohne Rücksicht auf die Uhrzeit (§ 14 Abs 1 Z 1 verlangt „0 Uhr“; beginnt der Vertrag an einem Monatsersten später am Tag, gilt Z 2 und das Ende liegt einen Monat später, die Uhrzeit ist nicht modelliert).
* **Letzter Kündigungstag zum Ablauf (§ 14 Abs 2 Satz 1, strengere Lesart des Moduls `Laufzeit`):** Für jedes Ablaufende an einem
  Monatsersten ist die Kündigung genau dann rechtzeitig (und schriftlich), wenn der Erklärungsmonat mindestens zwei Monate vor
  dem Ablaufmonat liegt (`rechtzeitig_streng_gdw`): der letzte rechtzeitige Tag ist der letzte Tag des Monats vor dem Vormonat des Ablaufs, bei
  Ablauf am 1. April also der 28. Februar (im Schaltjahr der 29.). Für den Ablauf der ersten Laufzeit steht das in Abhängigkeit vom Beginn in
  `kuendigung_zum_ablauf_gdw`.
* **Was die mildere Gegenlesart ausmacht (`rechtzeitig_milde_gdw`, `milde_gewinnt_genau_einen_tag`):** Sie lässt über die strengere Lesart
  hinaus **genau einen Tag** zu, nämlich den Monatsersten des Vormonats des Ablaufs (bei Ablauf am 1. April den 1. März). Der Streit um
  die Lesart (Issue #77) geht also um einen einzigen Kalendertag je Vertragsjahr.
* **Frühere Erklärung ist nie schlechter (`rechtzeitig_monoton`, strengere Lesart):** Ist eine Kündigung an einem Tag rechtzeitig, dann auch an jedem früheren.
* **Kündigung bei Prämienerhöhung (§ 14a Abs 1):** Wer binnen der ersten 28 Tage nach Mitteilung kündigt, ist immer rechtzeitig
  (`erhoehung_fenster_mind`); wer am 32. Tag oder später kündigt, ist es nicht, wenn das Ende der Monatsfrist kein freier Tag ist
  (`erhoehung_fenster_hoechstens`); der frühere mögliche Wirkungstag liegt mindestens 28 Tage nach Mitteilung, nie vor der Erhöhung und
  höchstens 31 Tage nach der Mitteilung, wenn die Erhöhung nicht später wirkt
  (`wirksam_grenzen`; Lesart des Moduls `Laufzeit`, Annahme 3). Mitteilung heißt hier: die Mitteilung der erhöhten Prämie und des Grundes (Abs 1 Satz 2) ist dem Versicherungsnehmer zugegangen; ob die Frist auch läuft, wenn der Versicherer den Hinweis
  auf das Kündigungsrecht nach Abs 2 Satz 2 unterlässt, sagt der Wortlaut nicht (nicht modelliert).
* **Anpassungsklausel (§ 14b Abs 2):** Was an einem Tag zulässig ist, ist es auch an jedem späteren (`anpassung_monoton`); zwischen
  zwei Erhöhungen (`anpassung_abstand`) und nach dem Versicherungsbeginn (`anpassung_abstand_beginn`, auch für die erste Erhöhung) liegen
  mindestens 365 Tage; die Grenze ist scharf
  (`anpassung_abstand_scharf`: Beginn am 29. Februar 2024, Erhöhung am 28. Februar 2025). Dabei folgt das Modell einer **Lesart**
  (`KHVG.Laufzeit.anpassungZulaessig`): Das „Jahr“ des § 14b Abs 2 wird mit `Grundlagen.Datum.plusJahre` gerechnet, der Jahrestag selbst gilt
  schon als „nach einem Jahr“, und ein Beginn am 29. Februar hat seinen Jahrestag am 28. Februar des Folgejahres. Wer das Jahr ab dem 29. Februar erst mit dem
  28. Februar enden lässt, käme auf den 1. März; das sagt § 14b Abs 2 nicht ausdrücklich (RIS, Justiz, Norm „KHVG §14b“ und „KHVG 1994 §14b“ am 13. 12. 2026: keine Treffer).

## Einordnung

Die Sätze sind Folgerungen aus den Definitionen von `Laufzeit` und der Kalenderrechnung in `Grundlagen/Datum.lean` (Monatsklemme, Jahresfrist, Monatsfrist); keiner ist eine bloße Entfaltung. Keiner geht über das Modell hinaus: Die Lesarten (Issue #77, Annahmen
2 und 3 in `KHVG/Laufzeit.lean`) sind vorausgesetzt und keine Aussage über Rechtsprechung (zu §§ 14, 14a, 14b KHVG gibt es im RIS keine).

## Nicht bewiesen

* Allsätze über die Höchstdauer der Kündigungsfrist des § 14a, wenn das Ende verschoben wird (nur die Beispiele in
  `KHVG/Laufzeit.lean`). Die Rückrechnung der Kündigung zum Ablauf (§ 14 Abs 2) rechnet ohne Verschiebung (Annahme 2 dort).
* Ob die zu späte Kündigung in eine rechtzeitige zum nächsten Termin umzudeuten ist (`KHVG/Laufzeit.lean`: Analogie, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 14a, 14b KHVG 1994 (Ergänzung zu `KHVG/Laufzeit.lean`; keine Rechtsprechung, Analogie siehe dort) | `laufzeit_sonst`, `rechtzeitig_streng_gdw`, `milde_gewinnt_genau_einen_tag`, `erhoehung_fenster_mind`, `anpassung_abstand`

namespace AustrianLawLean.KHVG.LaufzeitAllaussagen

open AVG.Fristen KHVG.Laufzeit
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.Grundlagen.Datum (gueltig le lt plusMonate_klemmt lt_of_toTag_lt toTag_lt lt_of_monatsindex toTag_inj)

/-! ## Kündigung zum Ablauf: der letzte rechtzeitige Tag (§ 14 Abs 2 Satz 1) -/

/-- Hilfssatz: eine Monatsfrist von einem Monat rückt den Monatsindex um eins vor und lässt den Tag mindestens 1. -/
theorem plusMonate_eins_index (e : Datum) (he : e.gueltig = true) :
    12 * (Grundlagen.Datum.plusMonate e 1).jahr + (Grundlagen.Datum.plusMonate e 1).monat = 12 * e.jahr + e.monat + 1 ∧
    (Grundlagen.Datum.plusMonate e 1).gueltig = true ∧ 1 ≤ (Grundlagen.Datum.plusMonate e 1).tag := by
  have hk := plusMonate_klemmt e 1 he
  have he' := he
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he'
  have hk' := hk.1
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hk'
  refine ⟨?_, hk.1, by omega⟩
  simp only [Grundlagen.Datum.plusMonate]
  omega

/-- **Letzter Kündigungstag zum Ablauf, strengere Lesart (§ 14 Abs 2 Satz 1 KHVG; Lesart des Moduls `Laufzeit`).** Endet der Vertrag an
    einem Monatsersten (`ende.tag = 1`, 0 Uhr), ist die Kündigung genau dann rechtzeitig, wenn sie schriftlich ist und der
    Erklärungsmonat (gezählt als `12 * jahr + monat`) mindestens zwei Monate vor dem Ablaufmonat liegt. Für jedes gültige Ablauf- und
    Erklärungsdatum ab 2000; die Monatsfrist ab der Erklärung klemmt dabei wie in `Datum.plusMonate`. -/
theorem rechtzeitig_streng_gdw (ende e : Datum) (s : Bool) (hE : ende.gueltig = true) (hT : ende.tag = 1)
    (hE2 : 2000 ≤ ende.jahr) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    kuendigungRechtzeitig ende e s = true ↔
      s = true ∧ 12 * e.jahr + e.monat + 2 ≤ 12 * ende.jahr + ende.monat := by
  obtain ⟨hi, hg, hp1⟩ := plusMonate_eins_index e he
  have hE' := hE
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hE'
  have hp2 : 2000 ≤ (Grundlagen.Datum.plusMonate e 1).jahr := by
    simp only [Grundlagen.Datum.plusMonate]; omega
  have hg' := hg
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg'
  simp only [kuendigungRechtzeitig, AVG.Fristen.plusMonate, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨hs, hlt⟩
    refine ⟨hs, ?_⟩
    have hl := lt_of_toTag_lt _ _ hg hE hE2 hlt
    simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hl
    omega
  · rintro ⟨hs, hidx⟩
    refine ⟨hs, toTag_lt _ _ hg hE hp2 ?_⟩
    exact lt_of_monatsindex _ _ (by omega) (by omega) (by omega) (by omega)

/-- **Dasselbe für die mildere Gegenlesart (Issue #77):** zusätzlich zu den Erklärungen der strengeren Lesart ist die Kündigung am
    Monatsersten des Vormonats des Ablaufs rechtzeitig (`e.tag = 1` und Erklärungsmonat unmittelbar vor dem Ablaufmonat). -/
theorem rechtzeitig_milde_gdw (ende e : Datum) (s : Bool) (hE : ende.gueltig = true) (hT : ende.tag = 1)
    (hE2 : 2000 ≤ ende.jahr) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    kuendigungRechtzeitigMilde ende e s = true ↔
      s = true ∧ (12 * e.jahr + e.monat + 2 ≤ 12 * ende.jahr + ende.monat ∨
        (12 * e.jahr + e.monat + 1 = 12 * ende.jahr + ende.monat ∧ e.tag = 1)) := by
  obtain ⟨hi, hg, hp1⟩ := plusMonate_eins_index e he
  have hE' := hE
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hE'
  have he' := he
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he'
  have hp2 : 2000 ≤ (Grundlagen.Datum.plusMonate e 1).jahr := by
    simp only [Grundlagen.Datum.plusMonate]; omega
  have hg' := hg
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg'
  have hdim := Grundlagen.Datum.tageImMonat_28_31 (Grundlagen.Datum.plusMonate e 1).jahr
    (Grundlagen.Datum.plusMonate e 1).monat (by omega) (by omega)
  simp only [kuendigungRechtzeitigMilde, AVG.Fristen.plusMonate, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨hs, hle⟩
    refine ⟨hs, ?_⟩
    rcases Nat.eq_or_lt_of_le hle with heq | hlt
    · have hinj := toTag_inj _ _ hg hE hp2 hE2 heq
      right
      have h1 := congrArg Grundlagen.Datum.jahr hinj
      have h2 := congrArg Grundlagen.Datum.monat hinj
      have h3 := congrArg Grundlagen.Datum.tag hinj
      have hmin : (Grundlagen.Datum.plusMonate e 1).tag =
          min e.tag (Grundlagen.Datum.tageImMonat (Grundlagen.Datum.plusMonate e 1).jahr
            (Grundlagen.Datum.plusMonate e 1).monat) := rfl
      constructor <;> omega
    · have hl := lt_of_toTag_lt _ _ hg hE hE2 hlt
      simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hl
      left; omega
  · rintro ⟨hs, h | ⟨h1, h2⟩⟩
    · exact ⟨hs, Nat.le_of_lt (toTag_lt _ _ hg hE hp2
        (lt_of_monatsindex _ _ (by omega) (by omega) (by omega) (by omega)))⟩
    · refine ⟨hs, ?_⟩
      have : Grundlagen.Datum.plusMonate e 1 = ende := by
        cases ende with
        | mk j m t =>
          dsimp only at *
          simp only [Grundlagen.Datum.plusMonate, Grundlagen.Datum.mk.injEq] at hT hE' hdim hi ⊢
          omega
      rw [this]; exact Nat.le_refl _

/-- **Eine frühere Erklärung ist nie schlechter (strengere Lesart):** Ist die Kündigung am Tag `e'` rechtzeitig, dann auch an jedem
    Tag `e`, der nicht nach `e'` liegt, für jedes Ablaufdatum (die Klemmregel kann zwei Erklärungstage auf dasselbe Fristende legen, aber nie
    umgekehrt). Folgt aus `Datum.plusMonate_mono`. -/
theorem rechtzeitig_monoton (ende e e' : Datum) (s : Bool) (he : e.gueltig = true) (he' : e'.gueltig = true)
    (h2000 : 2000 ≤ e.jahr) (hle : le e e' = true)
    (h : kuendigungRechtzeitig ende e' s = true) : kuendigungRechtzeitig ende e s = true := by
  simp only [kuendigungRechtzeitig, AVG.Fristen.plusMonate, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.lt_of_le_of_lt (Grundlagen.Datum.plusMonate_mono e e' 1 he he' h2000 hle) h.2⟩

/-! ## Länge der ersten Laufzeit (§ 14 Abs 1) und Kündigung zu ihrem Ablauf -/

/-- Hilfssatz: Vom Monatsersten zum nächsten Monatsersten sind es so viele Tage, wie der Monat hat. -/
theorem monatsende_tage (j m : Nat) (hj : 2000 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate ⟨j, m, 1⟩ 1) =
      Grundlagen.Datum.toTag ⟨j, m, 1⟩ + Grundlagen.Datum.tageImMonat j m := by
  have hl := Grundlagen.Datum.tageImMonat_28_31 j m h1 h2
  by_cases hm : m ≤ 11
  · have hp : Grundlagen.Datum.plusMonate ⟨j, m, 1⟩ 1 = ⟨j, m + 1, 1⟩ := by
      have hl2 := Grundlagen.Datum.tageImMonat_28_31 j (m + 1) (by omega) (by omega)
      simp only [Grundlagen.Datum.plusMonate, Grundlagen.Datum.mk.injEq]
      refine ⟨by omega, by omega, ?_⟩
      rw [show j + (m - 1 + 1) / 12 = j by omega, show (m - 1 + 1) % 12 + 1 = m + 1 by omega]
      omega
    rw [hp]
    have hs := Grundlagen.Datum.tageVorMonat_succ j m h1 hm
    simp only [Grundlagen.Datum.toTag]
    omega
  · have hm' : m = 12 := by omega
    subst hm'
    have hp : Grundlagen.Datum.plusMonate ⟨j, 12, 1⟩ 1 = ⟨j + 1, 1, 1⟩ := by
      simp [Grundlagen.Datum.plusMonate, Grundlagen.Datum.tageImMonat]
    rw [hp]
    have hs := Grundlagen.Datum.tageVorJahr_succ j hj
    have hz := Grundlagen.Datum.tageVorMonat_dezember j
    have h0 : Grundlagen.Datum.tageVorMonat (j + 1) 1 = 0 := by simp [Grundlagen.Datum.tageVorMonat]
    have h31 : Grundlagen.Datum.tageImMonat j 12 = 31 := by simp [Grundlagen.Datum.tageImMonat]
    simp only [Grundlagen.Datum.toTag, h0, h31]
    by_cases hsj : Grundlagen.Datum.schaltjahr j = true <;> simp only [hsj, Bool.false_eq_true, ↓reduceIte] at hs hz <;> omega

/-- Hilfssatz: Aufbau des Endes der ersten Laufzeit (Monatserster, mindestens ein Jahr später). -/
theorem ende_form (b : Datum) (hb : b.gueltig = true) :
    (ersteLaufzeitEnde b).tag = 1 ∧ 1 ≤ (ersteLaufzeitEnde b).monat ∧ (ersteLaufzeitEnde b).monat ≤ 12 ∧
    b.jahr + 1 ≤ (ersteLaufzeitEnde b).jahr ∧ (ersteLaufzeitEnde b).jahr ≤ b.jahr + 2 := by
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  unfold ersteLaufzeitEnde naechsterMonatserster
  split <;> (try split) <;> (dsimp only at *; omega)

/-- Hilfssatz: Beginnt der Vertrag nicht an einem Monatsersten, ist das Ende der Monatserste, der zwölf Monate
    plus einen Monat nach dem Beginnmonat liegt. -/
theorem ende_eq_plusMonate (b : Datum) (hb : b.gueltig = true) (ht : b.tag ≠ 1) :
    ersteLaufzeitEnde b = Grundlagen.Datum.plusMonate ⟨b.jahr, b.monat, 1⟩ 13 := by
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  unfold ersteLaufzeitEnde naechsterMonatserster
  have ht' : ¬ b.tag = 1 := ht
  simp only [ht', ↓reduceIte]
  by_cases hm : b.monat = 12
  · simp only [hm, ↓reduceIte]
    simp only [Grundlagen.Datum.plusMonate]
    simp [Grundlagen.Datum.tageImMonat]
  · simp only [hm, ↓reduceIte]
    have := Grundlagen.Datum.tageImMonat_28_31 (b.jahr + (b.monat - 1 + 13) / 12) ((b.monat - 1 + 13) % 12 + 1)
      (by omega) (by omega)
    simp only [Grundlagen.Datum.plusMonate, Grundlagen.Datum.mk.injEq]
    refine ⟨by omega, by omega, by omega⟩

/-- **Beginn an einem Monatsersten (§ 14 Abs 1 Z 1 KHVG):** Das Ende der ersten Laufzeit liegt 365 oder 366 Tage nach dem Beginn
    (eine Jahresfrist, `Datum.jahresfrist_laenge`). Für jedes gültige Beginndatum ab 2000. -/
theorem laufzeit_monatserster (b : Datum) (hb : b.gueltig = true) (h2000 : 2000 ≤ b.jahr) (ht : b.tag = 1) :
    Grundlagen.Datum.toTag b + 365 ≤ Grundlagen.Datum.toTag (ersteLaufzeitEnde b) ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde b) ≤ Grundlagen.Datum.toTag b + 366 := by
  have h := Grundlagen.Datum.jahresfrist_laenge b hb h2000
  have hp : Grundlagen.Datum.plusJahre b 1 = ersteLaufzeitEnde b := by
    have hb' := hb
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
    unfold ersteLaufzeitEnde
    simp only [ht, ↓reduceIte, Grundlagen.Datum.plusJahre, Grundlagen.Datum.plusMonate, Grundlagen.Datum.mk.injEq]
    refine ⟨by omega, by omega, ?_⟩
    have := Grundlagen.Datum.tageImMonat_28_31 (b.jahr + (b.monat - 1 + 12 * 1) / 12) ((b.monat - 1 + 12 * 1) % 12 + 1)
      (by omega) (by omega)
    omega
  rw [hp] at h
  exact h

/-- **Beginn an einem anderen Tag (§ 14 Abs 1 Z 2 KHVG):** Das Ende der ersten Laufzeit liegt mindestens 366 und höchstens 396 Tage
    nach dem Beginn: ein Jahr (365 oder 366 Tage ab dem Monatsersten des Beginnmonats plus die Tage bis zum nächsten Monatsersten, die
    auf den Monat des Beginns entfallen) abzüglich der Tage vom Monatsersten bis zum Beginn. Für jedes gültige Beginndatum ab 2000. -/
theorem laufzeit_sonst (b : Datum) (hb : b.gueltig = true) (h2000 : 2000 ≤ b.jahr) (ht : b.tag ≠ 1) :
    Grundlagen.Datum.toTag b + 366 ≤ Grundlagen.Datum.toTag (ersteLaufzeitEnde b) ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde b) ≤ Grundlagen.Datum.toTag b + 396 := by
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  have hu : (⟨b.jahr, b.monat, 1⟩ : Datum).gueltig = true := by
    have := Grundlagen.Datum.tageImMonat_pos b.jahr b.monat (by omega) (by omega)
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
  rw [ende_eq_plusMonate b hb ht]
  have h12 := Grundlagen.Datum.plusMonate_zwoelf_mehr ⟨b.jahr, b.monat, 1⟩ 1 hu h2000
  have h1 := monatsende_tage b.jahr b.monat h2000 (by omega) (by omega)
  have hl := Grundlagen.Datum.tageImMonat_28_31 b.jahr b.monat (by omega) (by omega)
  have htb : Grundlagen.Datum.toTag b = Grundlagen.Datum.toTag ⟨b.jahr, b.monat, 1⟩ + (b.tag - 1) := by
    simp only [Grundlagen.Datum.toTag]; omega
  rw [htb]
  have h13 : Grundlagen.Datum.plusMonate ⟨b.jahr, b.monat, 1⟩ 13 =
      Grundlagen.Datum.plusMonate ⟨b.jahr, b.monat, 1⟩ (1 + 12) := rfl
  rw [h13]
  omega

/-- Alle vier Grenzen von `laufzeit_monatserster` und `laufzeit_sonst` werden erreicht: Beginn am 31. Dezember 2026 (366 Tage bis zum
    1. Jänner 2028), am 2. März 2027 (396 Tage bis zum 1. April 2028, mit dem 29. Februar 2028), am 1. Jänner 2027 (365 Tage) und am
    1. März 2027 (366 Tage). -/
theorem laufzeit_grenzen :
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2026, 12, 31⟩) = Grundlagen.Datum.toTag ⟨2026, 12, 31⟩ + 366 ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2027, 3, 2⟩) = Grundlagen.Datum.toTag ⟨2027, 3, 2⟩ + 396 ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2027, 1, 1⟩) = Grundlagen.Datum.toTag ⟨2027, 1, 1⟩ + 365 ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2027, 3, 1⟩) = Grundlagen.Datum.toTag ⟨2027, 3, 1⟩ + 366 := by
  decide

/-- Hilfssatz: Der Monatsindex des Endes der ersten Laufzeit liegt 12 Monate nach dem Beginnmonat, wenn der Vertrag an einem
    Monatsersten beginnt, sonst 13 Monate. -/
theorem ende_index (b : Datum) (hb : b.gueltig = true) :
    12 * (ersteLaufzeitEnde b).jahr + (ersteLaufzeitEnde b).monat =
      12 * b.jahr + b.monat + (if b.tag = 1 then 12 else 13) := by
  have hb' := hb
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  unfold ersteLaufzeitEnde naechsterMonatserster
  by_cases ht : b.tag = 1
  · simp only [ht, ↓reduceIte]; omega
  · simp only [ht, ↓reduceIte]
    split <;> (dsimp only at *; omega)




/-- **Wann endet die Kündigungsfrist zum Ablauf der ersten Laufzeit?** Für jeden Beginn (gültig, ab 2000) und jede Erklärung ist die
    schriftliche Kündigung zum Ablauf der ersten Laufzeit genau dann rechtzeitig (strengere Lesart), wenn der Erklärungsmonat höchstens
    11 Monate nach dem Beginnmonat liegt (Beginn nicht an einem Monatsersten) bzw. höchstens 10 Monate danach (Beginn an einem
    Monatsersten). Beginn am 15. März 2026: Ende am 1. April 2027, letzter Tag der 28. Februar 2027; Beginn am 1. März 2026: Ende am
    1. März 2027, letzter Tag der 31. Jänner 2027. -/
theorem kuendigung_zum_ablauf_gdw (b e : Datum) (hb : b.gueltig = true) (hb2 : 2000 ≤ b.jahr)
    (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    kuendigungRechtzeitig (ersteLaufzeitEnde b) e true = true ↔
      12 * e.jahr + e.monat + 2 ≤ 12 * b.jahr + b.monat + (if b.tag = 1 then 12 else 13) := by
  obtain ⟨hT, hm1, hm2, hj1, _⟩ := ende_form b hb
  have hdim := Grundlagen.Datum.tageImMonat_pos (ersteLaufzeitEnde b).jahr (ersteLaufzeitEnde b).monat hm1 hm2
  have hE : (ersteLaufzeitEnde b).gueltig = true := by
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
  have hi := ende_index b hb
  rw [rechtzeitig_streng_gdw _ e true hE hT (by omega) he he2]
  constructor
  · rintro ⟨_, h⟩; omega
  · intro h; exact ⟨rfl, by omega⟩

/-- **Die mildere Lesart gewinnt genau einen Tag:** Für ein Ablaufende an einem Monatsersten ist die Kündigung genau dann nur nach der
    milderen und nicht nach der strengeren Lesart rechtzeitig, wenn sie schriftlich ist, am Monatsersten erklärt wird und der
    Erklärungsmonat der Vormonat des Ablaufmonats ist. Bei Ablauf am 1. April 2027 ist das allein der 1. März 2027
    (`milde_unterschied` in `KHVG/Laufzeit.lean` zeigt es an diesem Datum). -/
theorem milde_gewinnt_genau_einen_tag (ende e : Datum) (s : Bool) (hE : ende.gueltig = true) (hT : ende.tag = 1)
    (hE2 : 2000 ≤ ende.jahr) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) :
    (kuendigungRechtzeitigMilde ende e s = true ∧ kuendigungRechtzeitig ende e s = false) ↔
      s = true ∧ e.tag = 1 ∧ 12 * e.jahr + e.monat + 1 = 12 * ende.jahr + ende.monat := by
  have h1 := rechtzeitig_streng_gdw ende e s hE hT hE2 he he2
  have h2 := rechtzeitig_milde_gdw ende e s hE hT hE2 he he2
  constructor
  · rintro ⟨hm, hs⟩
    have hs' : ¬ kuendigungRechtzeitig ende e s = true := by simp [hs]
    rw [h1] at hs'
    rw [h2] at hm
    obtain ⟨hs0, hm'⟩ := hm
    refine ⟨hs0, ?_⟩
    rcases hm' with hm' | hm'
    · exact absurd ⟨hs0, hm'⟩ hs'
    · exact ⟨hm'.2, hm'.1⟩
  · rintro ⟨hs0, ht, hi⟩
    refine ⟨(h2.2 ⟨hs0, Or.inr ⟨hi, ht⟩⟩), ?_⟩
    have : ¬ kuendigungRechtzeitig ende e s = true := by
      rw [h1]; omega
    simpa using this


/-! ## Beispiele (Nicht-Leerheit der Sätze) -/

/-- Beginn am 15. März 2026: Kündigung zum Ablauf am 28. Februar 2027 rechtzeitig, am 1. März 2027 nicht (strengere Lesart); Beginn am 1. März
    2026 (Ende am 1. März 2027): bis 31. Jänner 2027 rechtzeitig, am 1. Februar 2027 nicht (Anwendung von `kuendigung_zum_ablauf_gdw`). -/
example : kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 1, 31⟩ true = true ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 2, 1⟩ true = false := by decide

/-- Anwendung von `laufzeit_sonst` und `laufzeit_monatserster` auf Beginn am 15. März 2026 (Ende 1. April 2027, 382 Tage) und am 1. März 2026
    (Ende 1. März 2027, 365 Tage): die Schranken gelten für diese Daten. -/
example :
    Grundlagen.Datum.toTag ⟨2026, 3, 15⟩ + 366 ≤ Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ≤ Grundlagen.Datum.toTag ⟨2026, 3, 15⟩ + 396 ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2026, 3, 15⟩) = Grundlagen.Datum.toTag ⟨2026, 3, 15⟩ + 382 ∧
    Grundlagen.Datum.toTag (ersteLaufzeitEnde ⟨2026, 3, 1⟩) = Grundlagen.Datum.toTag ⟨2026, 3, 1⟩ + 365 :=
  ⟨(laufzeit_sonst ⟨2026, 3, 15⟩ (by decide) (by decide) (by decide)).1,
   (laufzeit_sonst ⟨2026, 3, 15⟩ (by decide) (by decide) (by decide)).2, by decide, by decide⟩

/-- Der Schaltjahrtag verschiebt den letzten Tag nicht: Ablauf am 1. April 2028, letzter Tag der 29. Februar 2028 (Anwendung von
    `rechtzeitig_streng_gdw`), der 1. März 2028 ist nach der strengeren Lesart zu spät, nach der milderen noch rechtzeitig (Anwendung
    von `milde_gewinnt_genau_einen_tag`). -/
example : kuendigungRechtzeitig ⟨2028, 4, 1⟩ ⟨2028, 2, 29⟩ true = true ∧
    kuendigungRechtzeitig ⟨2028, 4, 1⟩ ⟨2028, 3, 1⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2028, 4, 1⟩ ⟨2028, 3, 1⟩ true = true ∧
    kuendigungRechtzeitigMilde ⟨2028, 4, 1⟩ ⟨2028, 3, 2⟩ true = false := by decide

/-- Anwendung von `rechtzeitig_monoton`: Ist die Kündigung zum 1. April 2027 am 28. Februar 2027 rechtzeitig, dann auch am 15. Jänner 2027. -/
example : kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 1, 15⟩ true = true :=
  rechtzeitig_monoton ⟨2027, 4, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 2, 28⟩ true (by decide) (by decide) (by decide) (by decide)
    (by decide)


/-! ## Kündigung bei Prämienerhöhung (§ 14a) und Anpassungsklausel (§ 14b) -/

/-- **Kündigung bei Prämienerhöhung (§ 14a Abs 1 Satz 1 und 2 KHVG):** Am Mitteilungstag und an jedem der folgenden 28 Tage ist die Kündigung
    zulässig, für jedes gültige Mitteilungsdatum ab 2000 und jeden Kalender (die Monatsfrist ist mindestens 28 Tage lang,
    `Datum.monatsfrist_laenge`; die Verschiebung freier Tage verlängert sie nur). -/
theorem erhoehung_fenster_mind (m : Datum) (hm : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) (k : Nat) (hk : k ≤ 28)
    (kal : Fristkalender) : kuendigungBeiErhoehung m (Grundlagen.Datum.plusTage m k) kal = .ja := by
  have h := Grundlagen.Datum.monatsfrist_laenge m hm h2000
  have ht := Grundlagen.Datum.toTag_plusTage m k
  exact erhoehung_bis_rechnerisch_ja m _ kal
    (show Grundlagen.Datum.toTag m ≤ Grundlagen.Datum.toTag (Grundlagen.Datum.plusTage m k) by omega)
    (show Grundlagen.Datum.toTag (Grundlagen.Datum.plusTage m k) ≤
      Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1) by omega)

/-- Am 32. Tag nach der Mitteilung und danach ist die Kündigung nach § 14a nicht mehr zulässig, **wenn das rechnerische Ende der
    Monatsfrist nicht verschoben wird** (`hfrei`: kein freier Tag; die Monatsfrist ist höchstens 31 Tage lang). Fällt das Ende
    auf einen freien Tag, kann die Kündigung später noch rechtzeitig sein (`erhoehung_karfreitag_offen` in `KHVG/Laufzeit.lean`:
    Tag 32 ist dort `offen`). -/
theorem erhoehung_fenster_hoechstens (m : Datum) (hm : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) (k : Nat)
    (hk : 32 ≤ k) (kal : Fristkalender)
    (hfrei : (Regel.zivilrecht.ende kal (Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1))).spaet
      = Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1)) :
    kuendigungBeiErhoehung m (Grundlagen.Datum.plusTage m k) kal = .nein := by
  have h := Grundlagen.Datum.monatsfrist_laenge m hm h2000
  have ht := Grundlagen.Datum.toTag_plusTage m k
  have h1 := Grundlagen.Fristende.ende_frueh_nie_frueher Regel.zivilrecht kal
    (Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1))
  have h2 := Grundlagen.Fristende.ende_frueh_le_spaet Regel.zivilrecht kal
    (Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1))
  unfold kuendigungBeiErhoehung
  rw [ite_eq_right (show ¬ (Grundlagen.Datum.plusTage m k).toTag < m.toTag from
    show ¬ Grundlagen.Datum.toTag (Grundlagen.Datum.plusTage m k) < Grundlagen.Datum.toTag m by omega)]
  have hgt : Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1)
      < Grundlagen.Datum.toTag (Grundlagen.Datum.plusTage m k) := by omega
  change (Regel.zivilrecht.ende kal (Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1))).rechtzeitig
    (Grundlagen.Datum.toTag (Grundlagen.Datum.plusTage m k)) = .nein
  revert h1 h2 hfrei
  generalize Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1) = r at hgt ⊢
  cases Regel.zivilrecht.ende kal r with
  | am a =>
    simp only [Ende.spaet, Ende.frueh, Grundlagen.Fristende.Ende.rechtzeitig]
    intro ha _ _
    rw [ha, decide_eq_false (Nat.not_le.2 hgt)]
    rfl
  | offen f sp =>
    simp only [Ende.spaet, Ende.frueh, Grundlagen.Fristende.Ende.rechtzeitig]
    intro hs hf hfs
    have hfr : f ≤ r := hs ▸ hfs
    rw [ite_eq_right (Nat.not_le.2 (Nat.lt_of_le_of_lt hfr hgt)), ite_eq_left (hs.symm ▸ hgt)]

/-- **Wirksamwerden der Kündigung (§ 14a Abs 1 Satz 3, Lesart des Moduls `Laufzeit`):** Der frühere der beiden möglichen Tage liegt
    mindestens 28 Tage nach der Mitteilung, nie vor der Erhöhung (`w`) und nie später als der spätere von „31 Tage nach
    Mitteilung“ und dem Wirksamwerden der Erhöhung. -/
theorem wirksam_grenzen (m : Datum) (hm : m.gueltig = true) (h2000 : 2000 ≤ m.jahr) (w : Tag) (kal : Fristkalender) :
    Grundlagen.Datum.toTag m + 28 ≤ (kuendigungWirksamAb m w kal).frueh ∧ w ≤ (kuendigungWirksamAb m w kal).frueh ∧
    (kuendigungWirksamAb m w kal).frueh ≤ max (Grundlagen.Datum.toTag m + 31) w := by
  have h := Grundlagen.Datum.monatsfrist_laenge m hm h2000
  have e : (kuendigungWirksamAb m w kal).frueh = max (Grundlagen.Datum.toTag (Grundlagen.Datum.plusMonate m 1)) w := by
    simp only [kuendigungWirksamAb, Grundlagen.Fristende.aus_frueh]
  rw [e]
  exact ⟨Nat.le_trans h.1 (Nat.le_max_left _ _), Nat.le_max_right _ _,
    Nat.max_le.2 ⟨Nat.le_trans h.2 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩⟩

/-- **Anpassungsklausel (§ 14b Abs 2 KHVG): später ist nie schlechter.** Ist eine Erhöhung an einem Tag zulässig, dann an jedem späteren Tag,
    mit oder ohne frühere Erhöhung. -/
theorem anpassung_monoton (b : Datum) (l : Option Datum) (e e' : Datum) (h : e.toTag ≤ e'.toTag)
    (hz : anpassungZulaessig b l e = true) : anpassungZulaessig b l e' = true := by
  unfold anpassungZulaessig at hz ⊢
  cases l with
  | none =>
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hz ⊢
    exact ⟨Nat.le_trans hz.1 h, hz.2⟩
  | some l =>
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hz ⊢
    exact ⟨Nat.le_trans hz.1 h, Nat.le_trans hz.2 h⟩

/-- **Mindestens 365 Tage (§ 14b Abs 2 KHVG):** Nach einer zulässigen Erhöhung an einem Tag `e`, der nach der letzten Erhöhung `l` und dem
    Versicherungsbeginn `b` zulässig ist, liegen mindestens 365 Tage zwischen `l` und `e` und zwischen `b` und `e`. Das „Jahr“ rechnet das
    Modell mit `Grundlagen.Datum.plusJahre` (Lesart: der 29. Februar rückt auf den 28. Februar des Folgejahres, siehe Dateikopf); 365 Tage hat ein Jahr ohne
    29. Februar, die Grenze wird erreicht (`anpassung_abstand_scharf`). -/
theorem anpassung_abstand (b l e : Datum) (hb : b.gueltig = true) (hb2 : 2000 ≤ b.jahr)
    (hl : l.gueltig = true) (hl2 : 2000 ≤ l.jahr) (hz : anpassungZulaessig b (some l) e = true) :
    Grundlagen.Datum.toTag b + 365 ≤ e.toTag ∧ Grundlagen.Datum.toTag l + 365 ≤ e.toTag := by
  have h1 := Grundlagen.Datum.jahresfrist_laenge b hb hb2
  have h2 := Grundlagen.Datum.jahresfrist_laenge l hl hl2
  unfold anpassungZulaessig at hz
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hz
  exact ⟨Nat.le_trans h1.1 hz.1, Nat.le_trans h2.1 hz.2⟩

/-- **Auch die erste Erhöhung liegt mindestens 365 Tage nach dem Versicherungsbeginn (§ 14b Abs 2 KHVG):** Für jedes `l : Option Datum`
    (keine oder eine frühere Erhöhung) folgt aus der Zulässigkeit der Erhöhung am Tag `e`, dass zwischen dem Beginn `b` und `e` mindestens
    365 Tage liegen. -/
theorem anpassung_abstand_beginn (b : Datum) (l : Option Datum) (e : Datum) (hb : b.gueltig = true) (hb2 : 2000 ≤ b.jahr)
    (hz : anpassungZulaessig b l e = true) : Grundlagen.Datum.toTag b + 365 ≤ e.toTag := by
  have h1 := Grundlagen.Datum.jahresfrist_laenge b hb hb2
  unfold anpassungZulaessig at hz
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hz
  exact Nat.le_trans h1.1 hz.1

/-! ## Beispiele (Nicht-Leerheit der Sätze) -/

/-- Beide Grenzen der Monatsfrist des § 14a an Beispielen (Prüfung mit `decide`): Mitteilung am 31. Jänner 2027, die Monatsfrist endet
    rechnerisch am Sonntag, 28. Februar 2027 (28 Tage später): der 29. Tag (Montag) ist noch zulässig, der 30. nicht; Mitteilung am
    16. Jänner 2027, die Monatsfrist endet am Dienstag, 16. Februar (31 Tage später): der 31. Tag noch zulässig, der 32. nicht. -/
example : kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 29) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 30) = .nein ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 31) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 32) = .nein := by decide +kernel

/-- Anwendung von `erhoehung_fenster_mind` und `erhoehung_fenster_hoechstens` auf die Mitteilung am 10. Jänner 2027 (Monatsfrist 31 Tage):
    Kündigung 10 Tage nach der Mitteilung zulässig, 40 Tage danach nicht. -/
example : kuendigungBeiErhoehung ⟨2027, 1, 10⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 10⟩ 10) argKalender = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 10⟩ 40) argKalender = .nein :=
  ⟨erhoehung_fenster_mind ⟨2027, 1, 10⟩ (by decide) (by decide) 10 (by decide) argKalender,
   erhoehung_fenster_hoechstens ⟨2027, 1, 10⟩ (by decide) (by decide) 40 (by decide) argKalender (by decide +kernel)⟩

/-- Anwendung von `wirksam_grenzen` auf die drei Fälle: Mitteilung am 10. Jänner 2027, die Erhöhung wirkt schon am 1. Februar 2027: die
    Kündigung wirkt am 10. Februar (Ablauf der Monatsfrist, nicht schon am 1. Februar); Mitteilung am 31. Jänner 2027: sie wirkt am
    28. Februar (28 Tage später, Untergrenze) oder, mit der Frist auf den Montag gerückt, am 1. März (offen); wirkt die Erhöhung erst am 1. April 2027, wirkt auch die Kündigung erst dann. -/
example : kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 2 1) = .am (tagNr 2027 2 10) ∧
    kuendigungWirksamAb ⟨2027, 1, 31⟩ (tagNr 2027 2 1) = .offen (tagNr 2027 2 28) (tagNr 2027 3 1) ∧
    kuendigungWirksamAb ⟨2027, 1, 10⟩ (tagNr 2027 4 1) = .am (tagNr 2027 4 1) := by decide +kernel

example : (tagNr 2027 2 28 : Nat) = Grundlagen.Datum.toTag ⟨2027, 1, 31⟩ + 28 :=
  by decide

/-- Anwendung von `anpassung_abstand_beginn` und `anpassung_abstand` (scharf): Beginn am 29. Februar 2024; die Anpassung ist am 28. Februar 2025, 365 Tage später, zulässig,
    am 27. Februar 2025 nicht. Nach einer Erhöhung am 28. Februar 2025 ist die nächste am 28. Februar 2026 zulässig, am 27. nicht. -/
theorem anpassung_abstand_scharf :
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 28⟩ = true ∧
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 27⟩ = false ∧
    Grundlagen.Datum.toTag ⟨2025, 2, 28⟩ = Grundlagen.Datum.toTag ⟨2024, 2, 29⟩ + 365 ∧
    anpassungZulaessig ⟨2024, 2, 29⟩ (some ⟨2025, 2, 28⟩) ⟨2026, 2, 28⟩ = true ∧
    anpassungZulaessig ⟨2024, 2, 29⟩ (some ⟨2025, 2, 28⟩) ⟨2026, 2, 27⟩ = false := by decide

/-- Anwendung von `anpassung_monoton`: Am 1. Juli 2027 ist die Anpassung (Beginn 1. Juli 2026) zulässig, dann auch am 15. Jänner 2028. -/
example : anpassungZulaessig ⟨2026, 7, 1⟩ none ⟨2028, 1, 15⟩ = true :=
  anpassung_monoton ⟨2026, 7, 1⟩ none ⟨2027, 7, 1⟩ ⟨2028, 1, 15⟩ (by decide) (by decide)

end AustrianLawLean.KHVG.LaufzeitAllaussagen
