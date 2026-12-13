import AustrianLawLean.LandesAbg.Dienstgeberabgabe

/-!
# Allaussagen zur Wiener Dienstgeberabgabe (Ergänzung zu `LandesAbg/Dienstgeberabgabe.lean`)

Fassung: wie `LandesAbg/Dienstgeberabgabe.lean` (RIS, Landesrecht Wien, Wr. Dienstgeberabgabegesetz, Gesetzesnummer 20000133, geltende Fassung
vom 7. Dezember 2026; §§ 3, 5 und 7 Abs 1 mit den dort zitierten Dokumenten `LWI40015633`, `LWI40002545` und `LWI40002548`). Dieses Modul fügt
**nur Sätze** hinzu und ändert keine Definition. Die Sätze in `LandesAbg/Dienstgeberabgabe.lean` prüfen einzelne Werte (`decide`); hier stehen Aussagen
**für alle** Alter, Arbeitszeiten, Wochenzahlen, Dienstgeber, Entgelte, Einkommen und Listen von Dienstverhältnissen.

Wortlaut, auf den sich die Sätze beziehen (Zitate im Kopf von `LandesAbg/Dienstgeberabgabe.lean`): § 3 lit b („das 55. Lebensjahr überschritten“),
lit e („wöchentlich das Ausmaß von zehn Stunden nicht übersteigt“), § 5 („für jeden Dienstnehmer und für jede angefangene Woche eines bestehenden Dienstverhältnisses 2 Euro“)
und § 7 Abs 1 („monatlich 218,02 Euro nicht erreicht“, „2 180,19 Euro nicht überstiegen“, „erhöht sich für den Ehegatten oder dem eingetragenen Partner um 20 v. H.
und für jede Person, … um je weitere 10 v. H.“).

## Was bewiesen ist (Aussagen mit `∀`; die Beispiele stehen bei den Sätzen oder in den Fragen)

* **Höhe (§ 5):** Die Abgabe eines Dienstverhältnisses ist entweder null oder genau 200 Cent je Woche; sie ist genau dann null, wenn keine Woche abgabepflichtig ist,
  der Dienstgeber befreit ist oder das Dienstverhältnis nicht abgabepflichtig ist (Beschäftigungsort nicht in Wien oder Befreiung nach § 3; `abgabe_gleich_null_gdw`, Auflösung der Definition). Sie sinkt mit der Wochenzahl nie (`abgabe_monoton_wochen`) und steigt je Woche um höchstens 2 Euro
  (`abgabe_schritt`).
* **Befreiung nach Alter (lit b):** Die Abgabe steigt mit dem Alter nie (`abgabe_antiton_alter`): Wer älter ist, zahlt nie mehr. Ab 55 vollendeten
  Lebensjahren ist sie für jede Ausgestaltung des übrigen Dienstverhältnisses null (`abgabe_ab_55_null`); unter 55 hängt sie nur an den übrigen Merkmalen (`abgabe_unter_55`).
* **Befreiung nach Arbeitszeit (lit e):** Die Abgabe sinkt mit der Arbeitszeit nie (`abgabe_monoton_arbeitszeit`); bis einschließlich 600 Minuten ist sie für jedes Dienstverhältnis
  null (`abgabe_bis_600_null`), ab 601 Minuten hängt sie nur an den übrigen Merkmalen (`abgabe_ab_601`).
* **Dienstgeber (lit a):** Für einen befreiten Dienstgeber ist die Abgabe für jedes Dienstverhältnis und für jeden Betrieb null (`abgabe_befreiter_dienstgeber`,
  `abgabeBetrieb_befreiter_dienstgeber`).
* **Betrieb:** Die Abgabe eines Betriebs ist additiv in den Dienstverhältnissen (`abgabeBetrieb_cons`, `abgabeBetrieb_append`) und nie größer als 200 Cent je abgabepflichtiger Woche, die insgesamt gemeldet ist (`abgabeBetrieb_le`).
* **Angefangene Wochen (§ 5, Lesart: Wochen ab Beginn des Dienstverhältnisses):** `angefangeneWochen t` ist die kleinste Zahl `w` mit `t ≤ 7 * w`
  (`angefangeneWochen_kleinste`), nie kleiner als die vollen Wochen und höchstens eine mehr (`angefangeneWochen_grenzen`), sinkt mit den Tagen nie
  (`angefangeneWochen_monoton`) und mit jeder vollen Woche um genau eins (`angefangeneWochen_add_sieben`).
* **Rückerstattung (§ 7 Abs 1):** Bei erfüllter Einkommensbedingung gilt die Rückerstattung genau bis 21 801 Cent Monatsentgelt (`rueckerstattung_entgelt_gdw`), bei erfüllter Entgeltbedingung genau bis zur Einkommensgrenze
  (`rueckerstattung_einkommen_gdw`); beide Bedingungen zusammen sind `rueckerstattung_gdw`, und die Abrundung der Grenze ändert für ganze Cent keine Entscheidung (`rueckerstattung_exakt`). Die Einkommensgrenze sinkt mit jedem Unterhaltsberechtigten und mit dem Ehegatten nie (`einkommensGrenze_monoton`), ist nie kleiner als der Grundbetrag
  (`einkommensGrenze_ge_basis`), und die Abrundung auf ganze Cent weicht um weniger als einen Cent von der exakten Rechnung ab (`einkommensGrenze_rundung`). Wer die Rückerstattung bekommt, bekommt sie auch bei
  weniger Entgelt, weniger Einkommen und mehr Familie (`rueckerstattung_monoton`).

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `LandesAbg/Dienstgeberabgabe.lean` (VfGH G35/92 betrifft die Zulässigkeit eines Individualantrags, keine Rechnung; im RIS keine Entscheidung zu § 7).
Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Wer älter ist, zahlt nie mehr; wer länger arbeitet, nie weniger.** Für jedes Dienstverhältnis, jeden Dienstgeber und jede Wochenzahl ist die Abgabe in `alter` fallend
  (`abgabe_antiton_alter`) und in `arbeitszeitMinutenWoche` steigend (`abgabe_monoton_arbeitszeit`). Annahme: die übrigen Merkmale bleiben gleich.
* **Die Altersbefreiung schlägt jede andere Eigenschaft** (`abgabe_ab_55_null`) und **unter 55 kommt es auf das Alter nicht an** (`abgabe_unter_55`): Zwischen 0 und 54 Jahren ist die Abgabe dieselbe.
  Das gilt unter der Lesart des Moduls, dass die Befreiung mit dem 55. Geburtstag beginnt (der Wortlaut „überschritten“ nennt keinen Stichtag).
* **Die Rundung der Einkommensgrenze ist harmlos.** `einkommensGrenze` rechnet mit ganzzahliger Division; der Fehler gegenüber der exakten Rechnung beträgt für jede Familiengröße weniger als einen Cent (Abrundung,
  `einkommensGrenze_rundung`). Annahme: die Zuschläge werden zusammengerechnet (Lesart des Moduls `Dienstgeberabgabe`, offen im Issue #121).

## Nicht modelliert

* Alles, was in `LandesAbg/Dienstgeberabgabe.lean` unter „Nicht modelliert“ steht.
* Die Frage, ob auch die Entgeltgrenze um die Zuschläge erhöht wird (Issue #121): kein Satz darüber; die Sätze zur Rückerstattung gelten für die Lesart „nur die Einkommensgrenze“.
* Eine Aussage über die zeitabhängigen Befreiungen (lit g, h): die Wochen sind Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesAbg.DienstgeberabgabeAllaussagen

open Dienstgeberabgabe

/-! ## Höhe der Abgabe (§ 5) -/

/-- **Allgemein:** Die Abgabe ist null genau dann, wenn keine Woche abgabepflichtig ist, der Dienstgeber befreit ist oder das Dienstverhältnis nicht abgabepflichtig ist. -/
theorem abgabe_gleich_null_gdw (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) :
    abgabe g d w = 0 ↔ (w = 0 ∨ dienstgeberBefreit g = true ∨ abgabepflichtig d = false) := by
  unfold abgabe abgabeJeWoche
  by_cases h1 : dienstgeberBefreit g = true
  · simp [h1]
  · by_cases h2 : abgabepflichtig d = true
    · simp [h1, h2]; omega
    · simp [h1, h2]

/-- **Allgemein:** Ist der Dienstgeber nicht befreit und das Dienstverhältnis abgabepflichtig, beträgt die Abgabe genau 2 Euro je angefangene Woche. -/
theorem abgabe_pflichtig (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat)
    (hg : dienstgeberBefreit g = false) (hd : abgabepflichtig d = true) : abgabe g d w = 200 * w := by
  simp [abgabe, hg, hd, abgabeJeWoche]

/-- **Allgemein:** Mehr abgabepflichtige Wochen, nie weniger Abgabe. -/
theorem abgabe_monoton_wochen (g : Dienstgeber) (d : Dienstverhaeltnis) {w w' : Nat} (h : w ≤ w') :
    abgabe g d w ≤ abgabe g d w' := by
  unfold abgabe abgabeJeWoche
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.mul_le_mul_left _ h
    · exact Nat.le_refl _

/-- **Allgemein:** Eine weitere Woche kostet höchstens 2 Euro (200 Cent). -/
theorem abgabe_schritt (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) :
    abgabe g d (w + 1) ≤ abgabe g d w + 200 := by
  unfold abgabe abgabeJeWoche
  split
  · omega
  · split <;> omega

/-- Beispiel zu `abgabe_monoton_wochen` und `abgabe_schritt` (erfundene Zahlen): 26 Wochen kosten 52 Euro, 27 Wochen 54 Euro. -/
example : abgabe unternehmen beispielNormal 26 = 5200 ∧ abgabe unternehmen beispielNormal 27 = 5400 := by decide

/-! ## Befreiungen nach Alter und Arbeitszeit (§ 3 lit b und e) -/

/-- **Allgemein:** Wer älter ist, zahlt nie mehr (übrige Merkmale gleich). -/
theorem abgabe_antiton_alter (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) {a a' : Nat} (h : a ≤ a') :
    abgabe g { d with alter := a' } w ≤ abgabe g { d with alter := a } w := by
  have key : alterBefreit a = true → alterBefreit a' = true := by
    simp only [alterBefreit, decide_eq_true_eq]; omega
  unfold abgabe abgabepflichtig dienstverhaeltnisBefreit
  by_cases hg : dienstgeberBefreit g = true
  · simp [hg]
  · by_cases hb : alterBefreit a' = true
    · simp [hg, hb]
    · have hb' : alterBefreit a = false := by
        cases e : alterBefreit a
        · rfl
        · exact absurd (key e) hb
      have hb'' : alterBefreit a' = false := by simpa using hb
      simp [hg, hb', hb'']

/-- **Allgemein:** Ab 55 vollendeten Lebensjahren ist die Abgabe für jede Ausgestaltung des übrigen Dienstverhältnisses und jede Wochenzahl null. -/
theorem abgabe_ab_55_null (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) (h : 55 ≤ d.alter) : abgabe g d w = 0 := by
  have hb : alterBefreit d.alter = true := by simpa [alterBefreit] using h
  simp [abgabe, abgabepflichtig, dienstverhaeltnisBefreit, hb]

/-- **Allgemein:** Unter 55 hängt die Abgabe nicht vom Alter ab: zwei Dienstnehmer unter 55 mit gleichen übrigen Merkmalen zahlen gleich viel. -/
theorem abgabe_unter_55 (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) {a a' : Nat} (ha : a < 55) (ha' : a' < 55) :
    abgabe g { d with alter := a } w = abgabe g { d with alter := a' } w := by
  have h1 : alterBefreit a = false := by simp [alterBefreit]; omega
  have h2 : alterBefreit a' = false := by simp [alterBefreit]; omega
  simp [abgabe, abgabepflichtig, dienstverhaeltnisBefreit, h1, h2]

/-- Beispiel zu `abgabe_ab_55_null` und `abgabe_unter_55` (erfundene Zahlen): mit 54 Jahren 104 Euro, mit 55 null; mit 18 und 54 Jahren gleich viel. -/
example : abgabe unternehmen { beispielNormal with alter := 54 } 52 = 10400 ∧
    abgabe unternehmen { beispielNormal with alter := 55 } 52 = 0 ∧
    abgabe unternehmen { beispielNormal with alter := 18 } 52 = 10400 := by decide

/-- **Allgemein:** Wer länger arbeitet, zahlt nie weniger (übrige Merkmale gleich). -/
theorem abgabe_monoton_arbeitszeit (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) {m m' : Nat} (h : m ≤ m') :
    abgabe g { d with arbeitszeitMinutenWoche := m } w ≤ abgabe g { d with arbeitszeitMinutenWoche := m' } w := by
  have key : geringfuegigBefreit m' = true → geringfuegigBefreit m = true := by
    simp only [geringfuegigBefreit, decide_eq_true_eq]; omega
  unfold abgabe abgabepflichtig dienstverhaeltnisBefreit
  by_cases hg : dienstgeberBefreit g = true
  · simp [hg]
  · by_cases hb : geringfuegigBefreit m = true
    · simp [hg, hb]
    · have hb' : geringfuegigBefreit m' = false := by
        cases e : geringfuegigBefreit m'
        · rfl
        · exact absurd (key e) hb
      have hb'' : geringfuegigBefreit m = false := by simpa using hb
      simp [hg, hb', hb'']

/-- **Allgemein:** Bis einschließlich zehn Wochenstunden (600 Minuten) ist die Abgabe für jedes Dienstverhältnis null. -/
theorem abgabe_bis_600_null (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) (h : d.arbeitszeitMinutenWoche ≤ 600) :
    abgabe g d w = 0 := by
  have hb : geringfuegigBefreit d.arbeitszeitMinutenWoche = true := by simpa [geringfuegigBefreit] using h
  simp [abgabe, abgabepflichtig, dienstverhaeltnisBefreit, hb]

/-- **Allgemein:** Ab 601 Minuten kommt es auf die Arbeitszeit nicht mehr an: zwei Arbeitszeiten über zehn Stunden ergeben dieselbe Abgabe. -/
theorem abgabe_ab_601 (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) {m m' : Nat} (hm : 600 < m) (hm' : 600 < m') :
    abgabe g { d with arbeitszeitMinutenWoche := m } w = abgabe g { d with arbeitszeitMinutenWoche := m' } w := by
  have h1 : geringfuegigBefreit m = false := by simp [geringfuegigBefreit]; omega
  have h2 : geringfuegigBefreit m' = false := by simp [geringfuegigBefreit]; omega
  simp [abgabe, abgabepflichtig, dienstverhaeltnisBefreit, h1, h2]

/-- Beispiel zu `abgabe_bis_600_null` und `abgabe_ab_601` (erfundene Zahlen): 600 Minuten null, 601 und 2400 Minuten je 104 Euro bei 52 Wochen. -/
example : abgabe unternehmen { beispielNormal with arbeitszeitMinutenWoche := 600 } 52 = 0 ∧
    abgabe unternehmen { beispielNormal with arbeitszeitMinutenWoche := 601 } 52 = 10400 ∧
    abgabe unternehmen { beispielNormal with arbeitszeitMinutenWoche := 2400 } 52 = 10400 := by decide

/-! ## Dienstgeber (lit a) und Betrieb -/

/-- **Allgemein:** Für einen befreiten Dienstgeber ist die Abgabe jedes Dienstverhältnisses null. -/
theorem abgabe_befreiter_dienstgeber (g : Dienstgeber) (d : Dienstverhaeltnis) (w : Nat) (h : dienstgeberBefreit g = true) :
    abgabe g d w = 0 := by
  simp [abgabe, h]

/-- Hilfssatz: `foldl` mit Anfangswert. -/
theorem foldl_add_anfang (l : List Nat) (a : Nat) : l.foldl (· + ·) a = a + l.foldl (· + ·) 0 := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih => simp only [List.foldl_cons]; rw [ih (a + x), ih (0 + x)]; omega

/-- **Allgemein:** Die Abgabe eines Betriebs ist die Summe der Abgaben seiner Dienstverhältnisse (rekursive Form). -/
theorem abgabeBetrieb_cons (g : Dienstgeber) (p : Dienstverhaeltnis × Nat) (dv : List (Dienstverhaeltnis × Nat)) :
    abgabeBetrieb g (p :: dv) = abgabe g p.1 p.2 + abgabeBetrieb g dv := by
  unfold abgabeBetrieb
  simp only [List.map_cons, List.foldl_cons]
  rw [foldl_add_anfang]; omega

/-- **Allgemein:** Die Abgabe ist additiv: zwei Listen von Dienstverhältnissen zusammen kosten, was sie einzeln kosten. -/
theorem abgabeBetrieb_append (g : Dienstgeber) (a b : List (Dienstverhaeltnis × Nat)) :
    abgabeBetrieb g (a ++ b) = abgabeBetrieb g a + abgabeBetrieb g b := by
  induction a with
  | nil => simp [abgabeBetrieb]
  | cons p a ih => rw [List.cons_append, abgabeBetrieb_cons, abgabeBetrieb_cons, ih]; omega

/-- **Allgemein:** Für einen befreiten Dienstgeber ist die Abgabe des Betriebs für jede Liste null. -/
theorem abgabeBetrieb_befreiter_dienstgeber (g : Dienstgeber) (h : dienstgeberBefreit g = true)
    (dv : List (Dienstverhaeltnis × Nat)) : abgabeBetrieb g dv = 0 := by
  induction dv with
  | nil => rfl
  | cons p dv ih => rw [abgabeBetrieb_cons, ih, abgabe_befreiter_dienstgeber g p.1 p.2 h]

/-- **Allgemein:** Die Abgabe eines Betriebs ist höchstens 2 Euro mal die Summe aller gemeldeten Wochen. -/
theorem abgabeBetrieb_le (g : Dienstgeber) (dv : List (Dienstverhaeltnis × Nat)) :
    abgabeBetrieb g dv ≤ 200 * (dv.map (·.2)).foldl (· + ·) 0 := by
  induction dv with
  | nil => simp [abgabeBetrieb]
  | cons p dv ih =>
    rw [abgabeBetrieb_cons]
    simp only [List.map_cons, List.foldl_cons]
    rw [foldl_add_anfang]
    have : abgabe g p.1 p.2 ≤ 200 * p.2 := by
      unfold abgabe abgabeJeWoche
      split
      · exact Nat.zero_le _
      · split <;> omega
    omega

/-- Beispiel zu `abgabeBetrieb_append` (erfundene Zahlen): zwei Betriebsteile mit 104 Euro und 52 Euro ergeben 156 Euro; eine Gebietskörperschaft zahlt nichts. -/
example :
    abgabeBetrieb unternehmen ([(beispielNormal, 52)] ++ [({ beispielNormal with alter := 25, arbeitszeitMinutenWoche := 1200 }, 26)]) = 15600 ∧
    abgabeBetrieb ⟨true, false⟩ [(beispielNormal, 52)] = 0 := by decide

/-! ## Angefangene Wochen (§ 5) -/

/-- **Allgemein (Lesart: Wochen ab Beginn):** `angefangeneWochen t` ist die kleinste Zahl `w` mit `t ≤ 7 * w`. -/
theorem angefangeneWochen_kleinste (t : Nat) :
    t ≤ 7 * angefangeneWochen t ∧ ∀ w : Nat, t ≤ 7 * w → angefangeneWochen t ≤ w := by
  unfold angefangeneWochen
  exact ⟨by omega, fun w h => by omega⟩

/-- **Allgemein:** Die angefangenen Wochen liegen zwischen den vollen Wochen und einer mehr (`t / 7 ≤ w ≤ t / 7 + 1`), und `w = t / 7` genau bei vollen Wochen (`t % 7 = 0`). -/
theorem angefangeneWochen_grenzen (t : Nat) :
    t / 7 ≤ angefangeneWochen t ∧ angefangeneWochen t ≤ t / 7 + 1 ∧
    (angefangeneWochen t = t / 7 ↔ t % 7 = 0) := by
  unfold angefangeneWochen
  refine ⟨by omega, by omega, ?_⟩
  omega

/-- **Allgemein:** Mehr Tage, nie weniger angefangene Wochen. -/
theorem angefangeneWochen_monoton {t t' : Nat} (h : t ≤ t') : angefangeneWochen t ≤ angefangeneWochen t' := by
  unfold angefangeneWochen; omega

/-- **Allgemein:** Eine volle Woche mehr, genau eine angefangene Woche mehr. -/
theorem angefangeneWochen_add_sieben (t : Nat) : angefangeneWochen (t + 7) = angefangeneWochen t + 1 := by
  unfold angefangeneWochen; omega

/-- Beispiel zu `angefangeneWochen_grenzen` (erfundene Zahlen): 14 Tage sind zwei Wochen, 15 Tage drei; 15 Tage kosten bei einem abgabepflichtigen Dienstverhältnis 6 Euro. -/
example : angefangeneWochen 14 = 2 ∧ angefangeneWochen 15 = 3 ∧
    abgabe unternehmen beispielNormal (angefangeneWochen 15) = 600 := by decide

/-! ## Rückerstattung bei Kleinstentgelt (§ 7 Abs 1) -/

/-- **Allgemein:** Die Einkommensgrenze sinkt mit dem Ehegatten und mit jedem Unterhaltsberechtigten nie. -/
theorem einkommensGrenze_monoton {e e' : Bool} {n n' : Nat} (he : e = true → e' = true) (hn : n ≤ n') :
    einkommensGrenze e n ≤ einkommensGrenze e' n' := by
  unfold einkommensGrenze einkommensGrenzeBasis
  have h1 : (if e = true then 20 else 0) ≤ (if e' = true then 20 else 0) := by
    by_cases a : e = true
    · simp [a, he a]
    · simp [a]
  apply Nat.div_le_div_right
  have := Nat.mul_le_mul_left 218019 (show 100 + (if e = true then 20 else 0) + 10 * n ≤ 100 + (if e' = true then 20 else 0) + 10 * n' by omega)
  exact this

/-- **Allgemein:** Die Einkommensgrenze ist nie kleiner als der Grundbetrag von 2.180,19 Euro. -/
theorem einkommensGrenze_ge_basis (e : Bool) (n : Nat) : einkommensGrenzeBasis ≤ einkommensGrenze e n := by
  have := einkommensGrenze_monoton (e := false) (e' := e) (n := 0) (n' := n) (by simp) (by omega)
  have h0 : einkommensGrenze false 0 = einkommensGrenzeBasis := by decide
  omega

/-- **Allgemein:** Die Einkommensgrenze ist der abgerundete exakte Wert: `100 * grenze ≤ Basis * (100 + Zuschläge) < 100 * grenze + 100`;
    die Abrundung kostet also weniger als einen Cent. -/
theorem einkommensGrenze_rundung (e : Bool) (n : Nat) :
    100 * einkommensGrenze e n ≤ einkommensGrenzeBasis * (100 + (if e = true then 20 else 0) + 10 * n) ∧
    einkommensGrenzeBasis * (100 + (if e = true then 20 else 0) + 10 * n) < 100 * einkommensGrenze e n + 100 := by
  unfold einkommensGrenze
  omega

/-- **Allgemein:** Ist die Einkommensbedingung erfüllt (`ei ≤ einkommensGrenze e n`), gilt die Rückerstattung genau dann, wenn das Monatsentgelt höchstens 21 801 Cent (218,01 Euro) beträgt; bei 218,02 Euro ist die Grenze erreicht, die Bedingung „nicht erreicht“ scheitert. -/
theorem rueckerstattung_entgelt_gdw (en ei : Nat) (e : Bool) (n : Nat) (h : ei ≤ einkommensGrenze e n) :
    rueckerstattung en ei e n = true ↔ en ≤ 21801 := by
  unfold rueckerstattung entgeltGrenze
  simp [h]
  omega

/-- **Allgemein:** Die Rückerstattung gilt genau dann, wenn das Entgelt höchstens 21 801 Cent beträgt und das Einkommen die Einkommensgrenze nicht übersteigt (Auflösung der Definition). -/
theorem rueckerstattung_gdw (en ei : Nat) (e : Bool) (n : Nat) :
    rueckerstattung en ei e n = true ↔ en ≤ 21801 ∧ ei ≤ einkommensGrenze e n := by
  unfold rueckerstattung entgeltGrenze
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- **Allgemein:** Die Abrundung der Einkommensgrenze ändert keine Entscheidung: für jedes Einkommen in ganzen Cent gilt die Einkommensbedingung genau dann,
    wenn `100 * Einkommen ≤ Grundbetrag * (100 + Zuschläge)` (exakte Rechnung ohne Abrunden). -/
theorem rueckerstattung_exakt (en ei : Nat) (e : Bool) (n : Nat) :
    rueckerstattung en ei e n = true ↔
      en ≤ 21801 ∧ 100 * ei ≤ einkommensGrenzeBasis * (100 + (if e = true then 20 else 0) + 10 * n) := by
  rw [rueckerstattung_gdw]
  unfold einkommensGrenze
  rw [Nat.le_div_iff_mul_le (by decide)]
  rw [Nat.mul_comm ei 100]

/-- **Allgemein:** Bei erfüllter Entgeltbedingung gilt die Einkommensbedingung genau bis zur Einkommensgrenze (einschließlich). -/
theorem rueckerstattung_einkommen_gdw (en ei : Nat) (e : Bool) (n : Nat) (h : en ≤ 21801) :
    rueckerstattung en ei e n = true ↔ ei ≤ einkommensGrenze e n := by
  unfold rueckerstattung entgeltGrenze
  have : en < 21802 := by omega
  simp [this]

/-- **Allgemein:** Wer die Rückerstattung bekommt, bekommt sie auch bei weniger Entgelt, weniger Einkommen und mehr Familie (Ehegatte, Unterhaltsberechtigte). -/
theorem rueckerstattung_monoton {en en' ei ei' : Nat} {e e' : Bool} {n n' : Nat}
    (h : rueckerstattung en' ei' e' n' = true) (hen : en ≤ en') (hei : ei ≤ ei') (he : e' = true → e = true) (hn : n' ≤ n) :
    rueckerstattung en ei e n = true := by
  unfold rueckerstattung at h ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  have := einkommensGrenze_monoton (e := e') (e' := e) (n := n') (n' := n) he hn
  exact ⟨by omega, by omega⟩

/-- Beispiel zu den Sätzen zur Rückerstattung (erfundene Zahlen): Entgelt 218,01 Euro im Monat und Einkommen 2.180,19 Euro: Rückerstattung; mit Ehegatten und einem Kind
    (Zuschlag 30 v. H.: 2.834,24 Euro) auch bei 2.834,24 Euro, nicht bei 2.834,25 Euro. -/
example : rueckerstattung 21801 218019 false 0 = true ∧ rueckerstattung 21802 218019 false 0 = false ∧
    einkommensGrenze true 1 = 283424 ∧ rueckerstattung 21801 283424 true 1 = true ∧
    rueckerstattung 21801 283425 true 1 = false := by decide

end AustrianLawLean.LandesAbg.DienstgeberabgabeAllaussagen
