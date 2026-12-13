import AustrianLawLean.EStG.Absetzbetraege

/-!
# Absetzbeträge nach § 33 EStG 1988: Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.Absetzbetraege` für **alle** Eingaben (Einkommen, Kinderzahl, Zahlungen, Steuerbeträge), wo das
Ausgangsmodul einzelne Werte prüft oder nur das Einschleifen als Grenzwert zeigt. Es ändert keine Definition und fügt dem Gesetzestext nichts
hinzu; der Wortlaut von § 33 Abs 4 bis 8 EStG 1988 und die Dokumentnummern stehen im Kopf von `EStG.Absetzbetraege`
(geltende Fassung 3. Dezember 2026, `NOR40279893`; Werte 2027 nach BGBl. II Nr. 260/2026, `NOR40280617`).

Alle Sätze gelten für das **Modell** (Rundung und Einschleifen sind dort Lesarten, siehe `Absetzbetraege.einschleifen`), nicht unmittelbar
für den Gesetzestext. Was ein Satz über das Gesetz sagt, steht in seinem Docstring.

## Befunde

* **Einschleifen: Absetzbetrag fällt nie stärker, als das Einkommen steigt (`einschleifen_nie_ueber_einkommenszuwachs`):** Wenn der Absetzbetrag beim Einschleifen
  höchstens um den Abstand der Einkommensgrenzen fällt (`hoch - niedrig ≤ ober - unter`, in Cent), sinkt er bei Mehreinkommen nie um mehr als
  das Mehreinkommen. Annahme: Grenzbelastung des Absetzbetrags allein, ohne die Tarifsteuer (mit ihr ist die Gesamtbelastung nicht bewiesen; sie liegt im Bereich des erhöhten Verkehrsabsetzbetrags 2026 bei rund 56 %, `erhoehter_vab_grenzbelastung_ueber_55`).
* **Verkehrsabsetzbetrag und Pensionistenabsetzbetrag (`vab_nie_mehr_verlust_als_mehreinkommen`, `pab_nie_mehr_verlust_als_mehreinkommen`):**
  Für die Beträge 2026 und 2027 verliert man durch ein höheres Einkommen vom Verkehrsabsetzbetrag (mit Erhöhung und
  Zuschlag zusammen) und vom Pensionistenabsetzbetrag (erhöht und einfach) nie mehr, als das Einkommen steigt (Lesart des Einschleifens, Rundung nach Annahme des Moduls).
* **Unterhaltsabsetzbetrag bei Teilzahlung (`uabErfuellteMonate_*`):** Die Zahl der erfüllten Monate ist höchstens zwölf, sinkt mit der Zahlung nie,
  ist null unter einem vollen Monatsbetrag (bei Monatsbetrag über null), zwölf ab zwölf vollen Monatsbeträgen und nie größer als die gezahlten vollen Monatsbeträge.
* **SV-Rückerstattung (`svRueckerstattung_*`):** Sie übersteigt weder den Deckel noch die negative Steuer, ist ohne negative Steuer null
  und sinkt mit den Beiträgen nie. Bewiesen sind nur diese Einzelgrenzen; dass Erstattung des Alleinverdienerabsetzbetrags und SV-Rückerstattung zusammen die
  negative Steuer nicht übersteigen, ist nicht bewiesen. Die Rückerstattung rundet ab (`p * sv / 100`).

## Nicht modelliert

Die Wertungen der Voraussetzungen (Alleinverdiener, Anspruch auf Pendlerpauschale, Familienbeihilfe) liegen in `EStG.Absetzbetraege` als
Parameter; dieses Modul fügt dazu nichts hinzu.

Kindermehrbetrag (§ 33 Abs 7): Dieses Modul enthält dazu keinen Satz. `Absetzbetraege.kindermehrbetragCent` lässt ihn bis zu einer Tarifsteuer
von 700 Euro **je Kind** zu (so die Übersichtsseite des BMF); der Wortlaut knüpft ihn allein an „eine Einkommensteuer unter 700 Euro“. Beide Lesarten und die Sätze dazu
stehen in `EStG.KindermehrbetragSchwelle` (Spannung dort).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Absetzbetraege

/-! ## Einschleifen -/

/-- Hilfssatz: Wächst der Zähler um höchstens `L` je Schritt, wächst der abgerundete Quotient um höchstens den Schritt. -/
theorem div_zuwachs (D L a b : Nat) (hL : 0 < L) (hD : D ≤ L) :
    D * (a + b) / L ≤ D * a / L + b := by
  have h1 : D * (a + b) ≤ D * a + L * b := by
    rw [Nat.mul_add]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right b hD) _
  calc D * (a + b) / L ≤ (D * a + L * b) / L := Nat.div_le_div_right h1
    _ = D * a / L + b := Nat.add_mul_div_left _ _ hL

/-- Hilfssatz: Der abgerundete Abzug ist höchstens der zurückgelegte Weg. -/
theorem abzug_le_weg (D L a : Nat) (hL : 0 < L) (hD : D ≤ L) : D * a / L ≤ a := by
  have := div_zuwachs D L 0 a hL hD
  simpa using this

/-- Hilfssatz: Ist der ganze Weg `L` zurückgelegt, ist der Abzug `D`. -/
theorem abzug_voll (D L : Nat) (hL : 0 < L) : D * L / L = D := Nat.mul_div_cancel D hL

/-- **Satz (Einschleifen: Absetzbetrag fällt nie stärker als das Einkommen steigt, für alle Einkommen):** Fällt der Absetzbetrag beim gleichmäßigen Einschleifen
höchstens um den Abstand der Einkommensgrenzen (`hoch - niedrig ≤ ober - unter`), dann ist für `x ≤ y` der Betrag bei `x` höchstens so
groß wie der bei `y` plus das Mehreinkommen `y - x` (alles in Cent). Aussage über das Modell des Einschleifens (Rundung zugunsten
des Steuerpflichtigen, Lesart), nicht über die Tarifsteuer. -/
theorem einschleifen_nie_ueber_einkommenszuwachs (hoch niedrig unter ober x y : Nat)
    (hhl : niedrig ≤ hoch) (huo : unter < ober) (hD : hoch - niedrig ≤ ober - unter) (hxy : x ≤ y) :
    einschleifen hoch niedrig unter ober x ≤ einschleifen hoch niedrig unter ober y + (y - x) := by
  have hL : 0 < ober - unter := by omega
  have hq : ∀ z, (hoch - niedrig) * z / (ober - unter) ≤ z := fun z => abzug_le_weg _ _ z hL hD
  have hv : (hoch - niedrig) * (ober - unter) / (ober - unter) = hoch - niedrig := abzug_voll _ _ hL
  have hs : ∀ z, unter < z → z < ober →
      (hoch - niedrig) * (z - unter) / (ober - unter) ≤ hoch - niedrig := by
    intro z h1 h2
    have h3 : (hoch - niedrig) * (z - unter) ≤ (hoch - niedrig) * (ober - unter) :=
      Nat.mul_le_mul_left _ (by omega)
    have h4 := Nat.div_le_div_right (c := ober - unter) h3
    omega
  unfold einschleifen
  by_cases hx1 : x ≤ unter
  · by_cases hy1 : y ≤ unter
    · simp [hx1, hy1]
    · by_cases hy2 : ober ≤ y
      · simp [hx1, hy1, hy2]; omega
      · simp only [hx1, hy1, hy2, ite_true, ite_false]
        have := hq (y - unter)
        omega
  · have hy1 : ¬ y ≤ unter := by omega
    by_cases hx2 : ober ≤ x
    · have hy2 : ober ≤ y := by omega
      simp [hx1, hx2, hy1, hy2]
    · by_cases hy2 : ober ≤ y
      · simp only [hx1, hx2, hy1, hy2, ite_true, ite_false]
        have h3 := div_zuwachs (hoch - niedrig) (ober - unter) (x - unter) (ober - x) hL hD
        have h4 : x - unter + (ober - x) = ober - unter := by omega
        rw [h4, hv] at h3
        have := hs x (by omega) (by omega)
        omega
      · simp only [hx1, hx2, hy1, hy2, ite_false]
        have h3 := div_zuwachs (hoch - niedrig) (ober - unter) (x - unter) (y - x) hL hD
        have h4 : x - unter + (y - x) = y - unter := by omega
        rw [h4] at h3
        have := hs x (by omega) (by omega)
        have := hs y (by omega) (by omega)
        omega

/-! ## Verkehrsabsetzbetrag und Pensionistenabsetzbetrag -/

/-- Die Bedingungen, unter denen das Einschleifen der Verkehrsabsetzbeträge nie über 100 % Grenzbelastung führt: der erhöhte Betrag ist nicht
kleiner als der einfache, jeder Einschleifbereich ist nicht leer und mindestens so breit wie der Abfall, und der Bereich des erhöhten Betrags
endet nicht nach dem Beginn des Bereichs des Zuschlags (Beträge in Euro, wie in `Betraege`). -/
def vabEinschleifenOrdnung (b : Betraege) : Bool :=
  decide (b.vab ≤ b.vabErhoeht ∧ b.vabErhoehtUnter < b.vabErhoehtOber ∧
    b.vabErhoeht - b.vab ≤ b.vabErhoehtOber - b.vabErhoehtUnter ∧
    b.vabZuschlagUnter < b.vabZuschlagOber ∧ b.vabZuschlag ≤ b.vabZuschlagOber - b.vabZuschlagUnter ∧
    b.vabErhoehtOber ≤ b.vabZuschlagUnter)

/-- **Satz (Verkehrsabsetzbetrag, für alle Einkommen):** Mit Ordnung der Grenzen (`vabEinschleifenOrdnung`) verliert man durch ein höheres Einkommen
vom Verkehrsabsetzbetrag (mit erhöhtem Betrag und Zuschlag, bei jeder Kombination von Dienstverhältnis und Pendlerpauschale) nie mehr, als das
Einkommen steigt; in Cent, Aussage über das Modell der Einschleifung. Die Ordnung ist für 2026 und 2027 nachgewiesen
(`vab_ordnung_2026_2027`). -/
theorem vab_nie_mehr_verlust_als_mehreinkommen (b : Betraege) (h : vabEinschleifenOrdnung b = true)
    (dv pp : Bool) (x y : Nat) (hxy : x ≤ y) :
    verkehrsabsetzbetragCent b dv pp x ≤ verkehrsabsetzbetragCent b dv pp y + (y - x) := by
  unfold vabEinschleifenOrdnung at h
  have h := of_decide_eq_true h
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  have hz := fun x y (hxy : x ≤ y) => einschleifen_nie_ueber_einkommenszuwachs (100 * b.vabZuschlag) 0
    (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber) x y (by omega) (by omega) (by omega) hxy
  unfold verkehrsabsetzbetragCent
  cases dv
  · simp
  · cases pp
    · simp only [Bool.not_true, ite_false, Bool.false_eq_true]
      have := hz x y hxy
      omega
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      have he := fun x y (hxy : x ≤ y) => einschleifen_nie_ueber_einkommenszuwachs (100 * b.vabErhoeht) (100 * b.vab)
        (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) x y (by omega) (by omega) (by omega) hxy
      by_cases hm : y ≤ 100 * b.vabErhoehtOber
      · have hzx : einschleifen (100 * b.vabZuschlag) 0 (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber) x
            = 100 * b.vabZuschlag := einschleifen_unten _ _ _ _ _ (by omega)
        have hzy : einschleifen (100 * b.vabZuschlag) 0 (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber) y
            = 100 * b.vabZuschlag := einschleifen_unten _ _ _ _ _ (by omega)
        have := he x y hxy
        omega
      · by_cases hx : 100 * b.vabErhoehtOber ≤ x
        · have hex := einschleifen_oben (100 * b.vabErhoeht) (100 * b.vab)
            (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) x (by omega) hx
          have hey := einschleifen_oben (100 * b.vabErhoeht) (100 * b.vab)
            (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) y (by omega) (by omega)
          have := hz x y hxy
          omega
        · have hm1 := he x (100 * b.vabErhoehtOber) (by omega)
          have hey := einschleifen_oben (100 * b.vabErhoeht) (100 * b.vab)
            (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) y (by omega) (by omega)
          have hemo := einschleifen_oben (100 * b.vabErhoeht) (100 * b.vab)
            (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) (100 * b.vabErhoehtOber) (by omega) (by omega)
          have hzx : einschleifen (100 * b.vabZuschlag) 0 (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber) x
            = 100 * b.vabZuschlag := einschleifen_unten _ _ _ _ _ (by omega)
          have hzm : einschleifen (100 * b.vabZuschlag) 0 (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber)
              (100 * b.vabErhoehtOber) = 100 * b.vabZuschlag := einschleifen_unten _ _ _ _ _ (by omega)
          have hmy := hz (100 * b.vabErhoehtOber) y (by omega)
          omega

/-- Die Ordnung der Grenzen gilt für die Beträge 2026 und 2027. -/
theorem vab_ordnung_2026_2027 :
    vabEinschleifenOrdnung betraege2026 = true ∧ vabEinschleifenOrdnung betraege2027 = true := by
  decide

/-- **Satz (Pensionistenabsetzbetrag, für alle Einkommen):** Beim erhöhten und beim einfachen Pensionistenabsetzbetrag 2026 und 2027 sinkt der Betrag
nie um mehr als das Mehreinkommen an Pensionseinkünften (in Cent, Modell des Einschleifens). -/
theorem pab_nie_mehr_verlust_als_mehreinkommen (b : Betraege)
    (hb : b = betraege2026 ∨ b = betraege2027) (dv hp v ha : Bool) (pe x y : Nat) (hxy : x ≤ y) :
    pensionistenabsetzbetragCent b dv hp v ha pe x ≤ pensionistenabsetzbetragCent b dv hp v ha pe y + (y - x) := by
  have hb2 : (b.pabErhoeht ≤ b.pabOber - b.pabErhoehtUnter ∧ b.pabErhoehtUnter < b.pabOber ∧
      b.pab ≤ b.pabOber - b.pabUnter ∧ b.pabUnter < b.pabOber) := by
    rcases hb with rfl | rfl <;> decide
  obtain ⟨h1, h2, h3, h4⟩ := hb2
  unfold pensionistenabsetzbetragCent
  split
  · omega
  · split
    · exact einschleifen_nie_ueber_einkommenszuwachs _ _ _ _ x y (by omega) (by omega) (by omega) hxy
    · exact einschleifen_nie_ueber_einkommenszuwachs _ _ _ _ x y (by omega) (by omega) (by omega) hxy

/-- Beispiel zu `vab_nie_mehr_verlust_als_mehreinkommen` (2026, Pendler): Zwischen 15 069 Euro und 16 056 Euro Einkommen sinkt der erhöhte
Verkehrsabsetzbetrag von 853 Euro auf 496 Euro, also um 357 Euro bei 987 Euro Mehreinkommen. -/
example :
    verkehrsabsetzbetragCent betraege2026 true true 1506900 = 85300 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 true true 1605600 = 49600 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 true true 1506900 ≤
      verkehrsabsetzbetragCent betraege2026 true true 1605600 + (1605600 - 1506900) := by
  decide

/-- Beispiel zu `pab_nie_mehr_verlust_als_mehreinkommen` (2026, einfach, Pensionist ohne Dienstverhältnis): Bis 21 614 Euro Pensionseinkünfte 1 020 Euro, ab
31 494 Euro null; dazwischen fällt er (Einschleifen, Modell). -/
example :
    pensionistenabsetzbetragCent betraege2026 false true false false 0 2161400 = 102000 ∧
    pensionistenabsetzbetragCent betraege2026 false true false false 0 3149400 = 0 ∧
    pensionistenabsetzbetragCent betraege2026 false true false false 0 2161401 ≤ 102000 := by
  decide

/-- Beispiele zu den Zweigen (Zuschlag, erhöhter Pensionistenabsetzbetrag, 2027). Verkehrsabsetzbetrag 2026 ohne Pendlerpauschale: bis 19 761 Euro voller Zuschlag
(496 plus 804 Euro), bei 25 000 Euro 898,77 Euro (der Zuschlag fällt auf 402,77 Euro), ab 30 259 Euro nur noch 496 Euro (bei 30 258,99 Euro ein Cent mehr, Rundung zugunsten des Steuerpflichtigen); ohne Dienstverhältnis steht er nicht zu.
Pensionistenabsetzbetrag 2026: der erhöhte Betrag (1 502 Euro bis 24 616 Euro) gilt bei Partnereinkünften bis einschließlich 2 720 Euro, ohne Anspruch auf den Alleinverdienerabsetzbetrag, bei verheirateten Pensionisten;
sonst gilt der einfache Betrag; ohne Pension oder mit Dienstverhältnis steht er nicht zu. Die Sätze `vab_nie_mehr_verlust_als_mehreinkommen` und `pab_nie_mehr_verlust_als_mehreinkommen` gelten auch für die Werte 2027. -/
example :
    verkehrsabsetzbetragCent betraege2026 true false 1976100 = 49600 + 80400 ∧
    verkehrsabsetzbetragCent betraege2026 true false 2500000 = 89877 ∧
    verkehrsabsetzbetragCent betraege2026 true false 3025899 = 49601 ∧
    verkehrsabsetzbetragCent betraege2026 true false 3025900 = 49600 ∧
    verkehrsabsetzbetragCent betraege2027 true true 1580000 = 155529 ∧
    verkehrsabsetzbetragCent betraege2026 false true 1000000 = 0 ∧ verkehrsabsetzbetragCent betraege2026 false false 2500000 = 0 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2720 2461600 = 150200 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2721 2461600 = 71008 ∧
    pensionistenabsetzbetragCent betraege2026 false true true true 2720 2461600 = 71008 ∧
    pensionistenabsetzbetragCent betraege2026 false true false false 2720 2461600 = 71008 ∧
    pensionistenabsetzbetragCent betraege2026 false true true false 2720 2800000 = 76302 ∧
    pensionistenabsetzbetragCent betraege2026 false false true false 2720 2000000 = 0 ∧
    pensionistenabsetzbetragCent betraege2026 true true true false 2720 2000000 = 0 ∧
    pensionistenabsetzbetragCent betraege2027 false true false false 0 2800000 = 43480 := by
  decide

/-- Die beiden Sätze für die Werte 2027 (Verkehrsabsetzbetrag mit Pendlerpauschale zwischen 15 800 und 17 000 Euro, einfacher Pensionistenabsetzbetrag zwischen 22 000 und 28 000 Euro). -/
example :
    verkehrsabsetzbetragCent betraege2027 true true 1580000 ≤
      verkehrsabsetzbetragCent betraege2027 true true 1700000 + (1700000 - 1580000) ∧
    pensionistenabsetzbetragCent betraege2027 false true false false 0 2200000 ≤
      pensionistenabsetzbetragCent betraege2027 false true false false 0 2800000 + (2800000 - 2200000) :=
  ⟨vab_nie_mehr_verlust_als_mehreinkommen betraege2027 vab_ordnung_2026_2027.2 true true _ _ (by decide),
   pab_nie_mehr_verlust_als_mehreinkommen betraege2027 (Or.inr rfl) false true false false 0 _ _ (by decide)⟩

/-! ## Unterhaltsabsetzbetrag -/

/-- **Satz (erfüllte Monate bei Teilzahlung, Obergrenze):** höchstens zwölf Monate. -/
theorem uabErfuellteMonate_le_zwoelf (g m : Nat) : uabErfuellteMonate g m ≤ 12 := by
  unfold uabErfuellteMonate
  split <;> omega

/-- **Satz (nie mehr Monate als voll bezahlt):** Die erfüllten Monate mal Monatsunterhalt übersteigen die Zahlung nie. -/
theorem uabErfuellteMonate_mal_unterhalt_le (g m : Nat) : uabErfuellteMonate g m * m ≤ g := by
  unfold uabErfuellteMonate
  split
  · simp
  · rename_i hm
    have h1 : min 12 (g / m) ≤ g / m := Nat.min_le_right _ _
    calc min 12 (g / m) * m ≤ g / m * m := Nat.mul_le_mul_right m h1
      _ ≤ g := Nat.div_mul_le_self g m

/-- **Satz (Monotonie):** Wer mehr zahlt, hat nie weniger erfüllte Monate. -/
theorem uabErfuellteMonate_mono (g g' m : Nat) (h : g ≤ g') :
    uabErfuellteMonate g m ≤ uabErfuellteMonate g' m := by
  unfold uabErfuellteMonate
  split
  · simp
  · have := Nat.div_le_div_right (c := m) h
    omega

/-- **Satz (Grenzen beidseitig):** Unter einem vollen Monatsbetrag null Monate, genau ab zwölf vollen Monatsbeträgen zwölf, darunter weniger als zwölf (bei positivem Unterhalt). -/
theorem uabErfuellteMonate_grenzen (g m : Nat) (hm : 0 < m) :
    (g < m → uabErfuellteMonate g m = 0) ∧ (12 * m ≤ g → uabErfuellteMonate g m = 12) ∧
    (g < 12 * m → uabErfuellteMonate g m < 12) := by
  unfold uabErfuellteMonate
  have hne : m ≠ 0 := by omega
  simp only [hne, ite_false]
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have : g / m = 0 := Nat.div_eq_of_lt h
    simp [this]
  · intro h
    have : 12 ≤ g / m := (Nat.le_div_iff_mul_le hm).mpr (by omega)
    omega
  · intro h
    have : g / m < 12 := (Nat.div_lt_iff_lt_mul hm).mpr (by omega)
    omega

/-- Beispiel: 400 Euro Unterhalt im Monat; 399,99 Euro gezahlt: kein Monat, 400 Euro: ein Monat, 4 800 Euro und mehr: zwölf Monate. -/
example :
    uabErfuellteMonate 39999 40000 = 0 ∧ uabErfuellteMonate 40000 40000 = 1 ∧
    uabErfuellteMonate 480000 40000 = 12 ∧ uabErfuellteMonate 479999 40000 = 11 ∧
    uabErfuellteMonate 900000 40000 = 12 := by
  decide

/-- **Satz (Monatsbetrag ist schwach monoton in der Kinderzahl, für jede Betragstabelle):** Ein weiteres nicht haushaltszugehöriges Kind
verringert den monatlichen Unterhaltsabsetzbetrag nie. -/
theorem uabMonatEuro_mono (b : Betraege) (k : Nat) : uabMonatEuro b k ≤ uabMonatEuro b (k + 1) := by
  cases k with
  | zero => simp [uabMonatEuro]
  | succ k =>
    cases k with
    | zero => simp [uabMonatEuro]
    | succ k => simp only [uabMonatEuro]; rw [Nat.add_mul, Nat.one_mul] ; omega

/-! ## SV-Rückerstattung -/

/-- **Satz (SV-Rückerstattung, Schranken):** Sie übersteigt weder den Deckel noch die negative Steuer (Z 5) und ist ohne negative Steuer null. -/
theorem svRueckerstattung_schranken (steuer : Int) (p sv deckel : Nat) :
    svRueckerstattungCent steuer p sv deckel ≤ deckel ∧
    (svRueckerstattungCent steuer p sv deckel : Int) ≤ max 0 (-steuer) ∧
    (0 ≤ steuer → svRueckerstattungCent steuer p sv deckel = 0) := by
  unfold svRueckerstattungCent
  refine ⟨?_, ?_, ?_⟩
  · split <;> omega
  · split <;> omega
  · intro h
    have : ¬ steuer < 0 := by omega
    simp [this]

/-- Beispiel (SV-Rückerstattung): 55 % von 2 400 Euro sind 1 320 Euro, bei Deckel 1 300 Euro und negativer Steuer von 2 000 Euro 1 300 Euro; bei negativer Steuer von
500 Euro 500 Euro; bei Steuer null nichts. Rundung: 55 % von 0,03 Euro sind abgerundet 1 Cent. -/
example :
    svRueckerstattungCent (-200000) 55 240000 130000 = 130000 ∧
    svRueckerstattungCent (-50000) 55 240000 130000 = 50000 ∧
    svRueckerstattungCent 0 55 240000 130000 = 0 ∧
    svRueckerstattungCent (-200000) 55 3 130000 = 1 := by
  decide

/-- Beispiel: Der Prozentsatz bestimmt den Betrag, wenn weder Deckel noch negative Steuer greifen: 55 % von 1 000 Euro sind 550 Euro (Arbeitnehmer), 80 % von 500 Euro 400 Euro (Pensionisten, Deckel 723 Euro),
80 % von 1 000 Euro wären 800 Euro, der Deckel 723 Euro gilt. -/
example :
    svRueckerstattungCent (-200000) 55 100000 130000 = 55000 ∧
    svRueckerstattungCent (-200000) 80 50000 72300 = 40000 ∧
    svRueckerstattungCent (-200000) 80 100000 72300 = 72300 := by
  decide

/-- **Satz (Monotonie in den SV-Beiträgen):** Wer mehr SV-Beiträge gezahlt hat, bekommt nie weniger zurück. -/
theorem svRueckerstattung_mono (steuer : Int) (p sv sv' deckel : Nat) (h : sv ≤ sv') :
    svRueckerstattungCent steuer p sv deckel ≤ svRueckerstattungCent steuer p sv' deckel := by
  unfold svRueckerstattungCent
  split
  · have : p * sv / 100 ≤ p * sv' / 100 :=
      Nat.div_le_div_right (Nat.mul_le_mul_left p h)
    omega
  · simp

end AustrianLawLean.EStG.Absetzbetraege
