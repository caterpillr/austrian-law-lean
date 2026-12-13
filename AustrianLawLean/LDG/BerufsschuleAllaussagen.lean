import AustrianLawLean.LDG.Berufsschule

/-!
# Landeslehrer an Berufsschulen: Allaussagen zu Abzugsstunden, Stellvertretung und Minderungen (§ 52 LDG 1984)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 52 (`NOR40277182`, gültig vom 1. 9. 2026 bis 31. 8. 2029). Die Normtexte und die Lesarten stehen im Kopf von `LDG.Berufsschule`; dieses Modul
ändert dort nichts und beweist nur Aussagen für **alle** Eingaben, wo `LDG.Berufsschule` einzelne Werte prüft (`decide` an den Grenzen).

Zitate (wörtlich, § 52 LDG, `NOR40277182`):
* **Abs 3 (Einleitung, Z 1 und Z 2):** „Die Lehrverpflichtung nach Abs. 1 vermindert sich mit der Maßgabe, daß die Gesamtminderung nicht mehr als vier Wochenstunden beträgt, 1. für den Unterricht in Gegenständen der Fachgruppe I, in denen lehrplanmäßig
  Schularbeiten vorgeschrieben sind, um eine Wochenstunde; würden sich dabei mehr als vier Anspruchsberechtigungen ergeben, um zwei Wochenstunden der Lehrverpflichtung von 23 Wochenstunden; 2. für den Unterricht in den Gegenständen der Fachgruppe II“
  (Z 2 mit demselben Wortlaut). „Darüber hinaus vermindert sich die Lehrverpflichtung der Lehrer an lehrgangsmäßigen Berufsschulen um 0,25 Wochenstunden der Lehrverpflichtung von 23 Wochenstunden.“
* **Abs 10:** „Die Lehrverpflichtung der Leiter von Berufsschulen beträgt 23 Wochenstunden. Sie vermindert sich für je 28 Schüler, soweit es sich aber um Schüler mit Werkstättenunterricht oder Laboratoriumsunterricht an Berufsschulen handelt, für je 20 Schüler um eine Wochenstunde.“
* **Abs 11:** „Ergeben sich nach der Berechnung nach Abs. 10 mehr als 29 Abzugsstunden, so ist eine Stellvertretung der Schulleitung zu bestellen, deren Lehrverpflichtung 23 Wochenstunden beträgt. Die Lehrverpflichtung vermindert sich höchstens um so viele Wochenstunden,
  als die Anzahl der gemäß Abs. 10 errechneten Abzugsstunden der Schulleitung 23 übersteigt. Die Schulleitung kann zusätzlich zur Stellvertretung eine weitere, ab 46 Abzugsstunden nach der Berechnung gemäß Abs. 10 zusätzlich zur Stellvertretung bis zu drei weitere
  Landeslehrpersonen mit der verwaltungsmäßigen Unterstützung der Schulleitung betrauen.“
* **Abs 18:** „Zu der Zahl der Wochenstunden, für welche die zeitlich geringere Lehrverpflichtung gilt, sind die im Verhältnis der geringeren zur höheren Lehrverpflichtung umgerechneten Wochenstunden, für welche die zeitlich höhere Lehrverpflichtung gilt, zuzuzählen, bis das
  Ausmaß der geringeren Lehrverpflichtung erreicht ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage in diesem Modul: Die Sätze unten sind Folgerungen aus dem Gesetzestext und aus den Definitionen von `LDG.Berufsschule`, keine Rechtsprechungssätze. Die Rechtsprechung (VwGH 2003/12/0066, 2006/12/0054, Abfragen zu § 52) und die Materialien
(ErläutRV 405 BlgNR XXVIII. GP) stehen im Kopf von `LDG.Berufsschule`.

## Befunde

Alle Aussagen gelten für **jede** Schüler-, Abzugsstunden- oder Stundenzahl (Hundertstel Wochenstunden wie in `LDG.Berufsschule`) und **in den Lesarten von `LDG.Berufsschule`** (Abrundung auf volle Gruppen; „Anspruchsberechtigungen“ als Angabe des Aufrufers).

* **Schwellen der Abzugsstunden (`abzugsstunden_ge_iff`, `abzugsstunden_werkstaette_ge_iff`):** Mindestens `n` Abzugsstunden ergeben sich genau ab `28 · n` Schülern, wenn es keine Werkstätten- oder Laboratoriumsschüler gibt, beziehungsweise `20 · n` Werkstättenschülern, wenn es keine sonstigen Schüler gibt; die Schwellen der Abs 11 (30 Abzugsstunden: 840 Schüler; 46: 1288) sind der Sonderfall.
* **Monotonie (`abzugsstunden_mono`, `leiterLehrverpflichtung_anti`, `stellvertretungMinimum_anti`, `weitereUnterstuetzung_mono`):** Mehr Schüler bedeuten nie weniger Abzugsstunden, nie mehr Unterricht der Leitung und der Stellvertretung und nie weniger mögliche weitere Unterstützungspersonen.
* **Stellvertretung (`stellvertretungNoetig_iff`, `stellvertretung_summe`):** Eine Stellvertretung ist genau ab 30 Abzugsstunden zu bestellen; zwischen 23 und 46 Abzugsstunden (rechtlich relevant ab 30) ergibt die Mindestlehrverpflichtung der Stellvertretung zusammen mit den über 23 hinausgehenden Abzugsstunden immer 23.
  Die Stellvertretung kann auf 0 vermindert sein genau ab 46 Abzugsstunden (`stellvertretungMinimum_null_iff`); dort setzt auch die Staffel der weiteren Personen auf drei (`weitereUnterstuetzung_drei_iff`).
* **Abs 11 Satz 1 und Satz 3 stimmen überein (`weitere_gdw_stellvertretung`):** Weitere Unterstützungspersonen sind im Modell genau dann möglich, wenn eine Stellvertretung zu bestellen ist.
* **Die Obergrenze von vier Wochenstunden bindet im Modell nie (`gesamtminderung_deckel_wirkungslos`):** Z 1 und Z 2 mindern je Fachgruppe höchstens um zwei Wochenstunden; zusammen sind das höchstens vier. Der Satzteil „daß die Gesamtminderung nicht mehr als vier Wochenstunden beträgt“ hat bei den im Modell abgebildeten
  Ziffern (Z 1 und Z 2, die der Abs 3 in dieser Fassung allein enthält) keine Wirkung. Ob der Deckel auch den Zuschlag von 0,25 Wochenstunden („Darüber hinaus“) einschließen soll, sagt der Text nicht; das Modell zählt ihn dazu (höchstens 4,25, `gesamtminderung_hoechstens`). **Lesart.**
* **EDV-Minderung (`minderungEdv_hoechstens`, `minderungEdvAnlagen_mono`, `minderungEdvKlassen_mono`):** Sie wächst mit den Anlagen und Klassen nie ab und beträgt höchstens 4,5 Wochenstunden; mit Verwaltungsbedienstetem ist sie immer 0.
* **Mischverwendung (`erfuellt_mono`, `erfuellt_gleiche_lv`):** Mehr Wochenstunden erfüllen die Lehrverpflichtung nie schlechter; bei gleicher Lehrverpflichtung beider Gruppen zählt die Summe der Stunden.
* **Viertel-Minderung (`hoechstminderungViertel_le`):** Höchstens ein Viertel der Lehrverpflichtung (abgerundet, `≤ lv / 4`; damit auch nie mehr als diese selbst); ab 1. 9. 2029 keine.

**Annahmen:** Wie in `LDG.Berufsschule`: Die Schülerzahlen sind die des Stichtags (Abs 12), Abrundung auf volle Gruppen (Lesart, Issue #277), „Anspruchsberechtigungen“ vom Aufrufer angegeben.

## Nicht modelliert

Was `LDG.Berufsschule` nicht modelliert (Abs 3a, 5, 7, 8, 9, 13 Satz 2, 14, 15, 19, 20); ebenso die Vergütung und der Organisationsplan der Schulleitung (Abs 11 Satz 4 und 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.BerufsschuleAllaussagen

open AustrianLawLean.LDG.Berufsschule

/-! ## Abzugsstunden der Schulleitung (Abs 10) -/

/-- Abs 10, Schwelle für alle `n`: Mindestens `n` Abzugsstunden aus der Schülerzahl (ohne Werkstättenschüler) ergeben sich genau ab `28 · n` Schülern.
    Folgerung aus der Abrundung auf volle Gruppen (Lesart von `abzugsstunden`). -/
theorem abzugsstunden_ge_iff (n schueler : Nat) :
    n ≤ abzugsstunden schueler 0 ↔ 28 * n ≤ schueler := by
  unfold abzugsstunden
  rw [Nat.zero_div, Nat.add_zero, Nat.le_div_iff_mul_le (by decide), Nat.mul_comm]

/-- Abs 10, Schwelle für Werkstätten- und Laboratoriumsschüler für alle `n`, wenn es keine sonstigen Schüler gibt: mindestens `n` Abzugsstunden genau ab `20 · n` solchen Schülern. -/
theorem abzugsstunden_werkstaette_ge_iff (n werkstaetten : Nat) :
    n ≤ abzugsstunden 0 werkstaetten ↔ 20 * n ≤ werkstaetten := by
  unfold abzugsstunden
  rw [Nat.zero_div, Nat.zero_add, Nat.le_div_iff_mul_le (by decide), Nat.mul_comm]

/-- Beispiel zu `abzugsstunden_ge_iff`: 840 Schüler sind die kleinste Schülerzahl mit 30 Abzugsstunden (ab denen eine Stellvertretung zu bestellen ist), 1288 die kleinste mit 46. -/
example : 30 ≤ abzugsstunden 840 0 ∧ ¬ 30 ≤ abzugsstunden 839 0 ∧ 46 ≤ abzugsstunden 1288 0 ∧ ¬ 46 ≤ abzugsstunden 1287 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (abzugsstunden_ge_iff 30 840).2 (by decide)
  · exact fun h => absurd ((abzugsstunden_ge_iff 30 839).1 h) (by decide)
  · exact (abzugsstunden_ge_iff 46 1288).2 (by decide)
  · exact fun h => absurd ((abzugsstunden_ge_iff 46 1287).1 h) (by decide)

/-- Beispiel zu `abzugsstunden_werkstaette_ge_iff`: Bei lauter Werkstättenschülern sind 600 die kleinste Zahl mit 30 Abzugsstunden und 920 die kleinste mit 46. -/
example : 30 ≤ abzugsstunden 0 600 ∧ ¬ 30 ≤ abzugsstunden 0 599 ∧ 46 ≤ abzugsstunden 0 920 ∧ ¬ 46 ≤ abzugsstunden 0 919 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact (abzugsstunden_werkstaette_ge_iff 30 600).2 (by decide)
  · exact fun h => absurd ((abzugsstunden_werkstaette_ge_iff 30 599).1 h) (by decide)
  · exact (abzugsstunden_werkstaette_ge_iff 46 920).2 (by decide)
  · exact fun h => absurd ((abzugsstunden_werkstaette_ge_iff 46 919).1 h) (by decide)

/-- Abs 10: Mehr Schüler bedeuten nie weniger Abzugsstunden (in beiden Zählern). -/
theorem abzugsstunden_mono {s₁ s₂ w₁ w₂ : Nat} (hs : s₁ ≤ s₂) (hw : w₁ ≤ w₂) :
    abzugsstunden s₁ w₁ ≤ abzugsstunden s₂ w₂ := by
  unfold abzugsstunden
  have h1 : s₁ / 28 ≤ s₂ / 28 := Nat.div_le_div_right hs
  have h2 : w₁ / 20 ≤ w₂ / 20 := Nat.div_le_div_right hw
  omega

/-- Beispiel zu `abzugsstunden_mono`: 811 → 812 Schüler hebt die Abzugsstunden von 28 auf 29, nie darunter. -/
example : abzugsstunden 811 0 ≤ abzugsstunden 812 0 ∧ abzugsstunden 811 0 = 28 ∧ abzugsstunden 812 0 = 29 :=
  ⟨abzugsstunden_mono (by decide) (Nat.le_refl 0), by decide, by decide⟩

/-! ## Leitung, Stellvertretung und Unterstützung (Abs 10 und 11) -/

/-- Abs 10: Mehr Abzugsstunden bedeuten nie mehr Unterricht der Leitung. -/
theorem leiterLehrverpflichtung_anti {a b : Nat} (h : a ≤ b) :
    leiterLehrverpflichtung b ≤ leiterLehrverpflichtung a := by
  unfold leiterLehrverpflichtung
  omega

/-- Abs 10: Die Leitung unterrichtet bis 23 Abzugsstunden genau `23 − abzug` Wochenstunden, danach nicht mehr. -/
theorem leiterLehrverpflichtung_gleich (abzug : Nat) :
    leiterLehrverpflichtung abzug = if abzug ≤ 23 then 23 - abzug else 0 := by
  unfold leiterLehrverpflichtung
  repeat' split
  all_goals omega

/-- Abs 11 Satz 1: Eine Stellvertretung ist genau ab 30 Abzugsstunden zu bestellen („mehr als 29“). -/
theorem stellvertretungNoetig_iff (abzug : Nat) :
    stellvertretungNoetig abzug = true ↔ 30 ≤ abzug := by
  unfold stellvertretungNoetig
  simp only [decide_eq_true_eq]
  omega

/-- Abs 11 Satz 2: Die Mindestlehrverpflichtung der Stellvertretung nimmt mit den Abzugsstunden nie zu. -/
theorem stellvertretungMinimum_anti {a b : Nat} (h : a ≤ b) :
    stellvertretungMinimum b ≤ stellvertretungMinimum a := by
  unfold stellvertretungMinimum
  omega

/-- Abs 11 Satz 2: Die Stellvertretung kann auf 0 Wochenstunden vermindert sein genau ab 46 Abzugsstunden (23 über der Grenze von 23). -/
theorem stellvertretungMinimum_null_iff (abzug : Nat) :
    stellvertretungMinimum abzug = 0 ↔ 46 ≤ abzug := by
  unfold stellvertretungMinimum
  omega

/-- Abs 11 Satz 2: Zwischen 23 und 46 Abzugsstunden ergeben die Mindestlehrverpflichtung der Stellvertretung und die über 23 hinausgehenden Abzugsstunden zusammen immer 23 Wochenstunden
    (die Stellvertretung gibt nur her, was die Leitung nicht mehr abdeckt). Rechtlich gibt es eine Stellvertretung erst ab 30 Abzugsstunden (`stellvertretungNoetig_iff`); unter 30 ist dies nur eine Eigenschaft der total definierten Funktion. -/
theorem stellvertretung_summe {abzug : Nat} (h1 : 23 ≤ abzug) (h2 : abzug ≤ 46) :
    stellvertretungMinimum abzug + (abzug - 23) = 23 := by
  unfold stellvertretungMinimum
  omega

/-- Abs 11 Satz 3 (Lesart von `weitereUnterstuetzung`): Mehr Abzugsstunden bedeuten nie weniger mögliche weitere Personen. -/
theorem weitereUnterstuetzung_mono {a b : Nat} (h : a ≤ b) :
    weitereUnterstuetzung a ≤ weitereUnterstuetzung b := by
  unfold weitereUnterstuetzung
  repeat' split
  all_goals omega

/-- Abs 11 Satz 3: Drei weitere Personen sind im Modell genau ab 46 Abzugsstunden („ab 46 Abzugsstunden […] bis zu drei weitere“). -/
theorem weitereUnterstuetzung_drei_iff (abzug : Nat) :
    weitereUnterstuetzung abzug = 3 ↔ 46 ≤ abzug := by
  unfold weitereUnterstuetzung
  repeat' split
  all_goals omega

/-- Abs 11 Satz 1 und Satz 3 (Lesart): Weitere Unterstützungspersonen sind genau dann möglich, wenn eine Stellvertretung zu bestellen ist. -/
theorem weitere_gdw_stellvertretung (abzug : Nat) :
    0 < weitereUnterstuetzung abzug ↔ stellvertretungNoetig abzug = true := by
  rw [stellvertretungNoetig_iff]
  unfold weitereUnterstuetzung
  repeat' split
  all_goals omega

/-- Beispiel zu den Abs-11-Sätzen: bei 1288 Schülern (46 Abzugsstunden) ist die Leitung vom Unterricht befreit, die Stellvertretung kann auf 0 vermindert sein und es sind drei weitere Personen möglich;
    bei 1287 Schülern (45) hat die Stellvertretung mindestens eine Wochenstunde und es ist eine weitere Person möglich. -/
example :
    leiterLehrverpflichtung (abzugsstunden 1288 0) = 0 ∧ stellvertretungMinimum (abzugsstunden 1288 0) = 0 ∧ weitereUnterstuetzung (abzugsstunden 1288 0) = 3 ∧
    stellvertretungMinimum (abzugsstunden 1287 0) = 1 ∧ weitereUnterstuetzung (abzugsstunden 1287 0) = 1 := by
  decide

/-! ## Minderungen (Abs 3, 4 und 6) -/

/-- Abs 3 Z 1 und 2: Die Minderung je Fachgruppe nimmt mit der Zahl der Anspruchsberechtigungen nie ab (Treppenfunktion, nicht streng wachsend). -/
theorem minderungSchularbeiten_mono {a b : Nat} (h : a ≤ b) :
    minderungSchularbeiten a ≤ minderungSchularbeiten b := by
  unfold minderungSchularbeiten
  repeat' split
  all_goals omega

/-- Abs 3 Z 1 und 2: Je Fachgruppe höchstens zwei Wochenstunden (200 Hundertstel). -/
theorem minderungSchularbeiten_le (n : Nat) : minderungSchularbeiten n ≤ 200 := by
  unfold minderungSchularbeiten
  repeat' split
  all_goals omega

/-- Abs 3 Einleitung: Die Obergrenze „nicht mehr als vier Wochenstunden“ bindet im Modell (Z 1 und Z 2) nie: Die Summe der Minderungen beider Fachgruppen ist ohnehin höchstens vier Wochenstunden.
    **Aussage über das Modell:** Der Deckel ist dort ohne Wirkung, weil die zwei Ziffern je höchstens zwei Wochenstunden ergeben. -/
theorem gesamtminderung_deckel_wirkungslos (nI nII : Nat) (l : Bool) :
    gesamtminderung nI nII l = minderungSchularbeiten nI + minderungSchularbeiten nII + (if l then 25 else 0) := by
  have h1 := minderungSchularbeiten_le nI
  have h2 := minderungSchularbeiten_le nII
  unfold gesamtminderung
  have : min 400 (minderungSchularbeiten nI + minderungSchularbeiten nII) = minderungSchularbeiten nI + minderungSchularbeiten nII := by omega
  rw [this]

/-- Abs 3: Die Gesamtminderung ist höchstens 4,25 Wochenstunden (vier und, an lehrgangsmäßigen Berufsschulen, 0,25 darüber hinaus; Lesart, dass der Zuschlag nicht unter den Deckel fällt). -/
theorem gesamtminderung_hoechstens (nI nII : Nat) (l : Bool) : gesamtminderung nI nII l ≤ 425 := by
  rw [gesamtminderung_deckel_wirkungslos]
  have h1 := minderungSchularbeiten_le nI
  have h2 := minderungSchularbeiten_le nII
  repeat' split
  all_goals omega

/-- Abs 3: Mehr Anspruchsberechtigungen in einer Fachgruppe mindern nie weniger. -/
theorem gesamtminderung_mono {a₁ a₂ b₁ b₂ : Nat} (l : Bool) (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) :
    gesamtminderung a₁ b₁ l ≤ gesamtminderung a₂ b₂ l := by
  rw [gesamtminderung_deckel_wirkungslos, gesamtminderung_deckel_wirkungslos]
  have := minderungSchularbeiten_mono ha
  have := minderungSchularbeiten_mono hb
  omega

/-- Beispiel: Je Fachgruppe fünf Anspruchsberechtigungen ergeben genau die Obergrenze von vier Wochenstunden; an einer lehrgangsmäßigen Berufsschule 4,25. -/
example : gesamtminderung 5 5 false = 400 ∧ gesamtminderung 5 5 true = 425 ∧ gesamtminderung 5 5 true ≤ 425 :=
  ⟨by decide, by decide, gesamtminderung_hoechstens 5 5 true⟩

/-- Abs 4 Satz 1: Die Minderung für EDV-Anlagen nimmt mit der Zahl der Anlagen nie ab. -/
theorem minderungEdvAnlagen_mono {a b : Nat} (h : a ≤ b) :
    minderungEdvAnlagen a ≤ minderungEdvAnlagen b := by
  unfold minderungEdvAnlagen
  repeat' split
  all_goals omega

/-- Abs 4 Satz 2: Die Minderung für EDV-Klassen nimmt mit der Zahl der Klassen nie ab. -/
theorem minderungEdvKlassen_mono {a b : Nat} (h : a ≤ b) :
    minderungEdvKlassen a ≤ minderungEdvKlassen b := by
  unfold minderungEdvKlassen
  repeat' split
  all_goals omega

/-- Abs 4 und 6: Die Minderung für EDV beträgt höchstens 4,5 Wochenstunden (3 für Anlagen, 1,5 für Klassen); mit Verwaltungsbedienstetem (Abs 6) immer 0. -/
theorem minderungEdv_hoechstens (anlagen klassen : Nat) (vb : Bool) :
    minderungEdv anlagen klassen vb ≤ 450 ∧ (vb = true → minderungEdv anlagen klassen vb = 0) := by
  unfold minderungEdv minderungEdvAnlagen minderungEdvKlassen
  cases vb <;> simp
  · repeat' split
    all_goals omega

/-- Beispiel: 26 Anlagen und 21 Klassen erreichen die Höchstminderung von 4,5 Wochenstunden; mit Verwaltungsbedienstetem 0. -/
example : minderungEdv 26 21 false = 450 ∧ minderungEdv 26 21 true = 0 :=
  ⟨by decide, (minderungEdv_hoechstens 26 21 true).2 rfl⟩

/-! ## Mischverwendung (Abs 18) und Viertel-Minderung (Abs 3 letzter Satz) -/

/-- Abs 18: Mehr Wochenstunden (in beiden Gruppen) erfüllen die Lehrverpflichtung nie schlechter. -/
theorem erfuellt_mono {lvLow lvHigh a₁ a₂ b₁ b₂ : Nat} (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) :
    erfuellt lvLow lvHigh a₁ b₁ = true → erfuellt lvLow lvHigh a₂ b₂ = true := by
  unfold erfuellt
  simp only [decide_eq_true_eq]
  intro h
  have h1 : a₁ * lvHigh ≤ a₂ * lvHigh := Nat.mul_le_mul_right _ ha
  have h2 : b₁ * lvLow ≤ b₂ * lvLow := Nat.mul_le_mul_right _ hb
  omega

/-- Abs 18: Haben beide Gruppen dieselbe Lehrverpflichtung `lv`, zählt die Summe der Wochenstunden: erfüllt genau dann, wenn `lv ≤ a + b` (die Umrechnung ist dann die Identität). -/
theorem erfuellt_gleiche_lv (lv a b : Nat) (hlv : 0 < lv) :
    erfuellt lv lv a b = true ↔ lv ≤ a + b := by
  unfold erfuellt
  simp only [decide_eq_true_eq]
  have : a * lv + b * lv = (a + b) * lv := (Nat.add_mul a b lv).symm
  rw [this, Nat.mul_comm lv lv]
  constructor
  · intro h
    exact Nat.le_of_mul_le_mul_right h hlv
  · intro h
    exact Nat.mul_le_mul_right lv h

/-- Beispiel: Mit 11 Wochenstunden in Fachgruppe I (23) genügen 12,66 in Fachgruppe III (24,25), weniger Stunden nicht; die Monotonie reicht von 1266 auf 1300. -/
example : erfuellt 2300 2425 1100 1266 = true ∧ erfuellt 2300 2425 1100 1300 = true ∧ erfuellt 2300 2425 1100 1265 = false :=
  ⟨by decide, erfuellt_mono (lvLow := 2300) (lvHigh := 2425) (Nat.le_refl 1100) (show 1266 ≤ 1300 by decide) (by decide), by decide⟩

/-- Abs 3 letzter Satz: Die höchstmögliche Minderung ist nie größer als ein (abgerundetes) Viertel der Lehrverpflichtung, und in der Fassung ab 1. 9. 2029 immer 0. -/
theorem hoechstminderungViertel_le (f : Fassung) (lv : Nat) :
    hoechstminderungViertel f lv ≤ lv / 4 ∧ (f = .ohneViertel → hoechstminderungViertel f lv = 0) := by
  cases f <;> simp [hoechstminderungViertel] <;> omega

end AustrianLawLean.LDG.BerufsschuleAllaussagen
