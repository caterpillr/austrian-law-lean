import AustrianLawLean.AlVG.NotstandshilfeEinkommen

/-!
# Notstandshilfe (Art. 2 §§ 35, 36a, 36b, 37 AlVG): Aussagen für alle Eingaben

Fassung: wie `AustrianLawLean.AlVG.NotstandshilfeEinkommen` (RIS, geltende Fassung vom 16. Dezember 2026, Arbeitslosenversicherungsgesetz 1977, Gesetzesnummer
`10008407`: Art. 2 § 35 `NOR40120686`, § 36a `NOR40269861`, § 36b `NOR12114850`, § 37 `NOR40099687`). Dieses Modul gibt außer zwei kurzen Wortlaut-Fragmenten keinen Gesetzestext neu wieder und ändert
keine Definition; es beweist Sätze über die Definitionen des Moduls `AustrianLawLean.AlVG.NotstandshilfeEinkommen`, dessen Beispiele (`…_beispiele`) nur einzelne
Werte prüfen.

Was hier **für alle Eingaben** bewiesen ist (mit `∀`):
* Gewährungszeitraum (§ 35): Für jeden Beginn ab 2000 ist der 364. Tag (der Beginntag mitgezählt) ein zulässiges Ende, der nächste Tag und jeder spätere nicht mehr; ein kürzerer
  Zeitraum bleibt zulässig (`zeitraum_letztes_ende`, `zeitraum_spaeter_unzulaessig`, `zeitraum_kuerzer_zulaessig`).
* Einkommen (§ 36a Abs 2; die Sätze zu festen Sätzen, Winterfeiertagsvergütung, Hinzurechnung und Pauschalierung sind als Entfaltung der Definition ausgewiesen, unter der Annahme des Grundmoduls, dass der Posten in der Summe enthalten ist): Feste Sätze nach § 67 EStG und die Winterfeiertagsvergütung ändern das Einkommen nie, wenn sie in der Summe des EStG-Einkommens enthalten sind
  (`einkommen_fester_satz_unerheblich`, `einkommen_winterfeiertag_unerheblich`); Unfallversorgungsbezüge zählen im Modell mit der abgerundeten Hälfte
  (`einkommen_unfall_haelfte_einzeln` ausgewiesen, `unfall_haelfte_grenzen`); Hinzurechnungen und Pauschalierungsausgleich wirken eins zu eins (`einkommen_hinzurechnung_additiv`,
  `einkommen_pauschalierung_additiv`).
* Land(forst)wirtschaft und Pauschalierung (§ 36a Abs 4): Das Monatseinkommen liegt für jeden Einheitswert zwischen drei Hundertsteln abzüglich eines Cents und drei Hundertsteln
  (`lf_grenzen`); der Pauschalierungsausgleich ist nie mehr als ein Zehntel der Einkünfte, und für die Land- und Forstwirtschaft immer null (`pauschalierung_grenzen`,
  `pauschalierung_land_forst_null`).
* Monatswerte (§ 36a Abs 7, § 36b Abs 2): Für jeden Jahreswert ist das Zwölftel (bzw. bei `n ≥ 1` Tätigkeitsmonaten der Wert je Monat) abgerundet: nie größer und um weniger als einen Cent kleiner als der genaue Wert; der Wert wächst
  mit dem Jahreswert (`monatswert_durchgehend_grenzen`, `monatswert_voruebergehend_grenzen`, `monatswert_mono`, `vorlaeufiger_monatswert_isSome_gdw`, `vorlaeufiger_monatswert_durchschnitt`).
* Fortbezug (§ 37): Die Frist ist feststehend, die Bedingungen sind es nicht: Außerhalb der Frist ist das Ergebnis immer „außerhalb der Frist“, auch bei offenen oder fehlenden
  Bedingungen (`fortbezug_ausserhalb_gdw`, `fortbezug_ausserhalb_hat_vorrang`, wie die weiteren Fortbezugssätze zur Bedingung ausgewiesen); innerhalb der Frist entscheiden allein die Bedingungen (`fortbezug_ermessen_gdw`,
  `fortbezug_offen_gdw`, `fortbezug_bedingungen_fehlen_gdw`). Bei gleichem letztem Bezug und gleicher Verlängerung macht ein späterer Stichtag nie wieder rechtzeitig (`fortbezug_spaeter_bleibt_ausserhalb`; das ist die Lesart des Grundmoduls: eine Höchstfrist ohne Verschiebung); ist ein gültiger Stichtag ab 2000 mit der Verlängerung `v'` verspätet, ist er es mit jeder kleineren auch
  (`fortbezug_verlaengerung_hilft`); das Fristende liegt 1825 bis 1830 Tage plus Verlängerung nach dem letzten Bezug (`frist_laenge`).

Die Aufzählung ist nicht abschließend. Nicht bewiesen sind Allaussagen zu den Nachweisarten, der Erklärung, den Fristen für Mitteilungen und Vorlage (§ 36c, Kalender des AVG)
und zur Folge fehlender Nachweise; für den Fünfjahreszeitraum ist nur die Schranke 1825 bis 1830 Tage bewiesen (`frist_laenge_beispiele` zeigt 1826 und 1827 Tage als Beispiele).

## Befunde

* **Der Gewährungszeitraum der Notstandshilfe hat im Modell höchstens 364 Tage, einschließlich Beginntag, und kürzere sind zulässig, solange das Ende nicht vor dem Beginn liegt** (`zeitraum_letztes_ende`, `zeitraum_spaeter_unzulaessig`,
  `zeitraum_kuerzer_zulaessig`; Lesart: „52 Wochen“ als 364 Tage ohne Verschiebung über freie Tage, siehe `zeitraum_beispiele` im Grundmodul).
* **Feste Sätze, Winterfeiertagsvergütung und die Hälfte der Unfallversorgung sind im Modell Abzüge von der Summe aus EStG-Einkommen und Hinzurechnungen** (eine gesetzliche Unfallrente steht wegen der Steuerbefreiung nicht im Steuerbescheid und ist vom Aufrufer voll in die Summe zu nehmen; Lesart, siehe Grundmodul, ‚Wortlautfragen ohne eigenen Rechtssatz‘): Ist der Posten in der Summe enthalten, ändert er das Einkommen
  gar nicht (feste Sätze, Winterfeiertagsvergütung) oder nur mit seiner abgerundeten Hälfte (Unfallversorgung). Ob die Hälfte bei ungeradem Betrag auf- oder abzurunden ist, sagt der Text nicht; das Modell
  rundet den zählenden Teil ab (Lesart; `unfall_haelfte_grenzen` zeigt, dass der Unterschied höchstens einen Cent ausmacht).
* **Die Monatswerte sind abgerundet: nie größer als der genaue Wert und um weniger als einen Cent kleiner (je Monatswert; bei vorübergehender Tätigkeit für `n ≥ 1`)** (`monatswert_durchgehend_grenzen`, `monatswert_voruebergehend_grenzen`); der Text nennt keine Rundung (Lesart, abgerundet).
* **Beim Fortbezug geht die feststehende Fristüberschreitung den offenen Bedingungen vor, für alle Eingaben** (`fortbezug_ausserhalb_hat_vorrang`).

## Nicht modelliert

Alles, was `AustrianLawLean.AlVG.NotstandshilfeEinkommen` nicht modelliert; dieses Modul fügt keine Stelle hinzu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36a, 36b, 37 AlVG (Allaussagen: Gewährungszeitraum, Einkommen, Monatswerte, Fortbezugsfrist) | `zeitraum_letztes_ende`, `monatswert_durchgehend_grenzen`, `monatswert_mono`, `fortbezug_verlaengerung_hilft`

namespace AustrianLawLean.AlVG.NotstandshilfeEinkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Hilfssatz: Ordnung der Daten ab 2000 -/

/-- Für gültige Daten ab 2000 ist `Datum.lt` der Vergleich der Tageszahlen (Hilfssatz). -/
private theorem lt_gdw_toTag_alvg (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) :
    Datum.lt a b = true ↔ Datum.toTag a < Datum.toTag b :=
  ⟨Datum.toTag_lt a b ha hb ha2, Datum.lt_of_toTag_lt a b ha hb hb2⟩

/-- Für gültige Daten ab 2000 ist `Datum.le` der Vergleich der Tageszahlen (Hilfssatz). -/
private theorem le_gdw_toTag_alvg (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) :
    Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  have h1 : Datum.le a b = true ↔ ¬ Datum.lt b a = true := by
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  rw [h1, lt_gdw_toTag_alvg b a hb ha hb2 ha2]
  omega

/-! ## § 35: Gewährungszeitraum -/

/-- Ausgewiesen (Entfaltung der Definition): Der Zeitraum ist zulässig, wenn der Beginn nicht nach dem Ende liegt und das Ende höchstens 363 Tage nach dem Beginn liegt. -/
theorem zeitraum_gdw (beginn ende : Datum) :
    gewaehrungszeitraumZulaessig beginn ende = true ↔
      Datum.le beginn ende = true ∧ Datum.toTag ende < Datum.toTag beginn + 364 := by
  simp only [gewaehrungszeitraumZulaessig, Bool.and_eq_true, decide_eq_true_eq]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by omega⟩

/-- **Satz (für jeden Beginn ab 2000):** Der 363. Tag nach dem Beginn (364 Tage, Beginntag mitgezählt = 52 Wochen) ist ein zulässiges Ende, der Tag danach nicht (Lesart der Zählung: siehe `Spannungen` im Grundmodul; zählt man den Beginntag nicht mit, wäre der Tag danach der letzte). Dass auch jeder spätere Tag unzulässig ist, zeigt `zeitraum_spaeter_unzulaessig`. -/
theorem zeitraum_letztes_ende (beginn : Datum) (hb : beginn.gueltig = true) (h2 : 2000 ≤ beginn.jahr) :
    gewaehrungszeitraumZulaessig beginn (Datum.plusTage beginn 363) = true ∧
    gewaehrungszeitraumZulaessig beginn (Datum.plusTage beginn 364) = false := by
  have e363 := Datum.ofTag_spec (Datum.toTag beginn + 363)
  have e364 := Datum.ofTag_spec (Datum.toTag beginn + 364)
  have l363 : Datum.le beginn (Datum.plusTage beginn 363) = true :=
    (le_gdw_toTag_alvg _ _ hb e363.1 h2 e363.2.1).2 (by simp only [e363.2.2]; omega)
  have l364 : Datum.le beginn (Datum.plusTage beginn 364) = true :=
    (le_gdw_toTag_alvg _ _ hb e364.1 h2 e364.2.1).2 (by simp only [e364.2.2]; omega)
  constructor
  · rw [zeitraum_gdw]
    refine ⟨l363, ?_⟩
    rw [Datum.toTag_plusTage]; omega
  · cases hz : gewaehrungszeitraumZulaessig beginn (Datum.plusTage beginn 364)
    · rfl
    have h' := (zeitraum_gdw _ _).1 hz
    rw [Datum.toTag_plusTage] at h'
    omega

/-- **Satz (für alle Eingaben):** Ab dem 364. Tag nach dem Beginn ist jedes Ende unzulässig. -/
theorem zeitraum_spaeter_unzulaessig (beginn ende : Datum) (h : Datum.toTag beginn + 364 ≤ Datum.toTag ende) :
    gewaehrungszeitraumZulaessig beginn ende = false := by
  cases hz : gewaehrungszeitraumZulaessig beginn ende
  · rfl
  · have := (zeitraum_gdw _ _).1 hz; omega

/-- **Satz (für alle Eingaben):** Ein Zeitraum, der zulässig ist, bleibt zulässig, wenn man das Ende vorverlegt (`hk`), solange es nicht vor den Beginn rückt (`hle`). -/
theorem zeitraum_kuerzer_zulaessig (beginn ende ende' : Datum) (h : gewaehrungszeitraumZulaessig beginn ende = true)
    (hle : Datum.le beginn ende' = true) (hk : Datum.toTag ende' ≤ Datum.toTag ende) :
    gewaehrungszeitraumZulaessig beginn ende' = true := by
  rw [zeitraum_gdw] at h ⊢
  exact ⟨hle, by omega⟩

/-- **Beispiel zu `zeitraum_letztes_ende`:** Beginn am 1. 3. 2026: letzter Endtag 27. 2. 2027 (364 Tage), der 28. 2. 2027 nicht mehr. -/
example :
    gewaehrungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2027, 2, 27⟩ = true ∧ gewaehrungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by
  decide +kernel

/-! ## § 36a Abs 2 bis 4: Einkommen -/

/-- **Satz (für alle Beträge):** Der zählende Teil der Unfallversorgung (`unfallHaelfte`, abgerundet) ist höchstens die Hälfte und höchstens einen Cent kleiner als die Hälfte (also höchstens einen Cent weniger als bei Aufrundung; Rundung ist Lesart, siehe Befunde). -/
theorem unfall_haelfte_grenzen (u : Nat) : 2 * unfallHaelfte u ≤ u ∧ u ≤ 2 * unfallHaelfte u + 1 := by
  simp only [unfallHaelfte]; omega

/-- *Ausgewiesen (Entfaltung der Definition; zeigt die Verdrahtung des Modells, unter Annahme 2 des Grundmoduls: Der Posten ist in der Summe enthalten).* **Satz (für alle Eingaben):** Ein fester Satz nach § 67 EStG, der im EStG-Einkommen enthalten ist, ändert das Einkommen nicht (Abs 2 Satz 2: „bleiben außer Betracht“). -/
theorem einkommen_fester_satz_unerheblich (p : Posten) (f : Nat) :
    einkommen { p with einkommenEStG := p.einkommenEStG + f, festerSatzBezuege := p.festerSatzBezuege + f } = einkommen p := by
  simp only [einkommen]; omega

/-- *Ausgewiesen (Entfaltung der Definition; zeigt die Verdrahtung des Modells, unter Annahme 2 des Grundmoduls: Der Posten ist in der Summe enthalten).* **Satz (für alle Eingaben):** Die Winterfeiertagsvergütung, die im EStG-Einkommen enthalten ist, ändert das Einkommen nicht (Abs 2 Satz 3: „bleibt außer Betracht“). -/
theorem einkommen_winterfeiertag_unerheblich (p : Posten) (w : Nat) :
    einkommen { p with einkommenEStG := p.einkommenEStG + w, winterfeiertagsverguetung := p.winterfeiertagsverguetung + w } = einkommen p := by
  simp only [einkommen]; omega

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben, nur Unfallversorgung):** Ohne weitere Unfallversorgung im Posten (`unfallversorgungBezuege = 0`) erhöht ein im EStG-Einkommen enthaltener Bezug `u` das Einkommen um genau `u / 2`. -/
theorem einkommen_unfall_haelfte_einzeln (p : Posten) (h : p.unfallversorgungBezuege = 0) (u : Nat) :
    einkommen { p with einkommenEStG := p.einkommenEStG + u, unfallversorgungBezuege := u } = einkommen p + (unfallHaelfte u : Int) := by
  simp only [einkommen, unfallHaelfte, h]; omega

/-- *Ausgewiesen (Entfaltung der Definition).* **Satz (für alle Eingaben):** Jede Hinzurechnung nach Abs 3 erhöht das Einkommen um genau ihren Betrag. -/
theorem einkommen_hinzurechnung_additiv (p : Posten) (k : Nat) :
    einkommen { p with hinzurechnungen := p.hinzurechnungen + k } = einkommen p + k := by
  simp only [einkommen]; omega

/-- *Ausgewiesen (Entfaltung der Definition).* **Satz (für alle Eingaben):** Der Pauschalierungsausgleich nach Abs 4 erhöht das Einkommen um genau seinen Betrag. -/
theorem einkommen_pauschalierung_additiv (p : Posten) (k : Nat) :
    einkommen { p with pauschalierungsausgleich := p.pauschalierungsausgleich + k } = einkommen p + k := by
  simp only [einkommen]; omega

/-- *Ausgewiesen (Entfaltung der Definition).* **Satz (für alle Eingaben):** Die Hinzurechnung nach Abs 3 ist die Summe ihrer drei Teile und wächst mit jedem Teil. -/
theorem hinzurechnung_mono (a a' b b' c c' : Nat) (ha : a ≤ a') (hb : b ≤ b') (hc : c ≤ c') :
    hinzurechnung a b c ≤ hinzurechnung a' b' c' := by
  simp only [hinzurechnung]; omega

/-- **Satz (für jeden Einheitswert):** Das Monatseinkommen nach Abs 4 Satz 1 (3 vH, abgerundet) ist höchstens 3 vH, und 3 vH ist um weniger als einen Cent größer (Abrundung). -/
theorem lf_grenzen (ew : Nat) : 100 * lfMonatseinkommen ew ≤ 3 * ew ∧ 3 * ew < 100 * lfMonatseinkommen ew + 100 := by
  simp only [lfMonatseinkommen]; omega

/-- **Satz (für alle Einheitswerte):** Das Monatseinkommen nach Abs 4 Satz 1 wächst mit dem Einheitswert. -/
theorem lf_mono (ew ew' : Nat) (h : ew ≤ ew') : lfMonatseinkommen ew ≤ lfMonatseinkommen ew' := by
  simp only [lfMonatseinkommen]; omega

/-- **Satz (für alle Eingaben):** Der Pauschalierungsausgleich beträgt nie mehr als ein Zehntel der Einkünfte (abgerundet: zehn Mal der Ausgleich ist höchstens die Einkünfte), gleich welche
    Voraussetzung vorliegt. -/
theorem pauschalierung_grenzen (e : Nat) (a n : Bool) : 10 * pauschalierungsausgleich e a n ≤ e := by
  simp only [pauschalierungsausgleich]
  split <;> omega

/-- **Satz (für alle Eingaben):** Der Pauschalierungsausgleich wächst mit den Einkünften. -/
theorem pauschalierung_mono (e e' : Nat) (h : e ≤ e') (a n : Bool) :
    pauschalierungsausgleich e a n ≤ pauschalierungsausgleich e' a n := by
  simp only [pauschalierungsausgleich]
  split <;> omega

/-- **Satz (für alle Eingaben):** Für Land- und Forstwirtschaft (keine andere selbständige Erwerbstätigkeit) gibt es keinen Pauschalierungsausgleich nach Satz 2, gleich wie die Gewinne ermittelt werden. -/
theorem pauschalierung_land_forst_null (e : Nat) (n : Bool) : pauschalierungsausgleich e false n = 0 := by
  simp [pauschalierungsausgleich]

/-- *Ausgewiesen (Entfaltung der Definition).* **Satz (für alle Eingaben):** Ohne Ermittlung nach Durchschnittssätzen gibt es keinen Pauschalierungsausgleich; mit ihr bei anderer selbständiger Erwerbstätigkeit (nicht Land- und Forstwirtschaft) ein Zehntel der Einkünfte, abgerundet. -/
theorem pauschalierung_nur_durchschnittssaetze (e : Nat) (a : Bool) :
    pauschalierungsausgleich e a false = 0 ∧ pauschalierungsausgleich e true true = e / 10 := by
  simp [pauschalierungsausgleich]

/-! ## § 36a Abs 7, § 36b Abs 2: Monatswerte -/

/-- **Satz (für jeden Jahreswert):** Bei durchgehender Tätigkeit ist das Zwölftel abgerundet: zwölf Monatswerte ergeben höchstens den Jahreswert und weniger als den Jahreswert plus zwölf. -/
theorem monatswert_durchgehend_grenzen (j : Int) (b : Bool) :
    12 * monatswert j .durchgehend b ≤ j ∧ j < 12 * monatswert j .durchgehend b + 12 := by
  simp only [monatswert]; omega

/-- **Satz (für jeden Jahreswert, jede Zahl `n ≥ 1` von Tätigkeitsmonaten):** In einem Monat mit Tätigkeit ist der Wert der auf `n` Monate verteilte Jahreswert, abgerundet. -/
theorem monatswert_voruebergehend_grenzen (j : Int) (n : Nat) (hn : 1 ≤ n) :
    (n : Int) * monatswert j (.voruebergehend n) true ≤ j ∧ j < (n : Int) * monatswert j (.voruebergehend n) true + n := by
  have hn' : 0 < (n : Int) := by omega
  simp only [monatswert, Bool.true_and, show 0 < n from hn]
  exact ⟨Int.mul_ediv_self_le (by omega), Int.lt_mul_ediv_self_add hn'⟩

/-- *Ausgewiesen (Entfaltung der Definition).* **Satz (für alle Eingaben):** Im Monat ohne Tätigkeit gibt es keinen Wert aus dieser Tätigkeit. -/
theorem monatswert_ohne_taetigkeit_null (j : Int) (n : Nat) : monatswert j (.voruebergehend n) false = 0 := by
  simp [monatswert]

/-- **Satz (für alle Eingaben):** Ein höherer Jahreswert ergibt keinen niedrigeren Monatswert (für jede Art der Tätigkeit und jeden Monat). -/
theorem monatswert_mono (j j' : Int) (h : j ≤ j') (t : Taetigkeit) (b : Bool) : monatswert j t b ≤ monatswert j' t b := by
  cases t with
  | durchgehend => simp only [monatswert]; omega
  | voruebergehend n =>
    simp only [monatswert]
    split
    · rename_i hc
      have hpos : 0 < (n : Int) := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; omega
      exact Int.ediv_le_ediv hpos h
    · exact Int.le_refl _

/-- **Satz (für jede Zahl `m` von Monaten mit Erklärung):** Der vorläufige Monatswert nach Satz 2 liegt genau dann vor, wenn für mindestens einen Monat eine Erklärung vorliegt. -/
theorem vorlaeufiger_monatswert_isSome_gdw (s : Int) (m : Nat) :
    (vorlaeufigerMonatswert s m).isSome = true ↔ 1 ≤ m := by
  simp only [vorlaeufigerMonatswert]
  split <;> simp <;> omega

/-- **Satz (für jede Summe und jede Zahl `m ≥ 1`):** Der vorläufige Monatswert ist der abgerundete Durchschnitt: `m` Werte ergeben höchstens die Summe und weniger als die Summe plus `m`. -/
theorem vorlaeufiger_monatswert_durchschnitt (s : Int) (m : Nat) (hm : 1 ≤ m) :
    ∃ w, vorlaeufigerMonatswert s m = some w ∧ (m : Int) * w ≤ s ∧ s < (m : Int) * w + m := by
  have hn' : 0 < (m : Int) := by omega
  refine ⟨s / m, ?_, Int.mul_ediv_self_le (by omega), Int.lt_mul_ediv_self_add hn'⟩
  have hm0 : ¬ (m = 0) := by omega
  simp [vorlaeufigerMonatswert, hm0]

/-! ## § 37: Fortbezug -/

/-- **Satz (für jeden letzten Bezug ab 2000 und jede Verlängerung):** Das Fristende liegt mindestens 1825 und höchstens 1830 Tage nach dem letzten Bezug, vermehrt um die Verlängerung (die Schranke stammt aus `Datum.monate_laenge`; `frist_laenge_beispiele` zeigt 1826 und 1827 Tage). -/
theorem frist_laenge (b : Datum) (hb : b.gueltig = true) (h2 : 2000 ≤ b.jahr) (v : Nat) :
    Datum.toTag b + 1825 + v ≤ Datum.toTag (fristEndeFortbezug b v) ∧
    Datum.toTag (fristEndeFortbezug b v) ≤ Datum.toTag b + 1830 + v := by
  have h := Datum.monate_laenge b 60 hb h2
  have e1 : Datum.monateUntergrenze 60 = 1825 := by decide
  have e2 : Datum.monateObergrenze 60 = 1830 := by decide
  rw [e1, e2] at h
  simp only [fristEndeFortbezug, Datum.plusJahre, Datum.toTag_plusTage, show 12 * 5 = 60 from rfl]
  omega

/-- Beispiele zu `frist_laenge`: Fünf Jahre ab 10. 3. 2024 sind 1826 Tage (ein Schalttag, der 29. 2. 2028), ab 10. 3. 2027 sind es 1827 (Schalttage 2028 und 2032). -/
theorem frist_laenge_beispiele :
    Datum.toTag (fristEndeFortbezug ⟨2024, 3, 10⟩ 0) = Datum.toTag ⟨2024, 3, 10⟩ + 1826 ∧
    Datum.toTag (fristEndeFortbezug ⟨2027, 3, 10⟩ 0) = Datum.toTag ⟨2027, 3, 10⟩ + 1827 := by
  decide +kernel

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Das Ergebnis ist genau dann „außerhalb der Frist“, wenn das Fristende vor dem Stichtag liegt, gleich wie die Bedingungen ausfallen (`ja`, `nein`, `offen`). -/
theorem fortbezug_ausserhalb_gdw (b s : Datum) (v : Nat) (w : Wertung) :
    fortbezug b s v w = .ausserhalbDerFrist ↔ Datum.lt (fristEndeFortbezug b v) s = true := by
  unfold fortbezug
  by_cases h : Datum.lt (fristEndeFortbezug b v) s = true
  · simp [h]
  · cases w <;> simp [h]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben; feststehend schlägt offen):** Liegt der Stichtag nach dem Fristende, ist das Ergebnis „außerhalb der Frist“, auch wenn die Bedingungen offen sind. -/
theorem fortbezug_ausserhalb_hat_vorrang (b s : Datum) (v : Nat) (h : Datum.lt (fristEndeFortbezug b v) s = true) (w : Wertung) :
    fortbezug b s v w = .ausserhalbDerFrist :=
  (fortbezug_ausserhalb_gdw b s v w).2 h

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Innerhalb der Frist ist der Fortbezug im Ermessen genau dann, wenn die Bedingungen erfüllt sind (`ja`). -/
theorem fortbezug_ermessen_gdw (b s : Datum) (v : Nat) (w : Wertung) (h : Datum.lt (fristEndeFortbezug b v) s = false) :
    fortbezug b s v w = .imErmessen ↔ w = .ja := by
  unfold fortbezug
  cases w <;> simp [h]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Innerhalb der Frist ist das Ergebnis genau dann „offen“, wenn die Bedingungen offen sind. -/
theorem fortbezug_offen_gdw (b s : Datum) (v : Nat) (w : Wertung) (h : Datum.lt (fristEndeFortbezug b v) s = false) :
    fortbezug b s v w = .offen ↔ w = .offen := by
  unfold fortbezug
  cases w <;> simp [h]

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für alle Eingaben):** Innerhalb der Frist fehlen die Bedingungen genau dann feststehend, wenn die Wertung `nein` ist. -/
theorem fortbezug_bedingungen_fehlen_gdw (b s : Datum) (v : Nat) (w : Wertung) (h : Datum.lt (fristEndeFortbezug b v) s = false) :
    fortbezug b s v w = .bedingungenFehlen ↔ w = .nein := by
  unfold fortbezug
  cases w <;> simp [h]

/-- **Satz (für alle Eingaben):** Ist ein Stichtag schon außerhalb der Frist, so ist es jeder spätere auch (die Frist ist eine Höchstfrist, kein Zeitraum, der wieder beginnt). -/
theorem fortbezug_spaeter_bleibt_ausserhalb (b s s' : Datum) (v : Nat) (w w' : Wertung)
    (h : fortbezug b s v w = .ausserhalbDerFrist) (hs : Datum.le s s' = true) :
    fortbezug b s' v w' = .ausserhalbDerFrist := by
  rw [fortbezug_ausserhalb_gdw] at h ⊢
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hs ⊢
  omega

/-- Ausgewiesen (Entfaltung der Definition). **Satz (für jeden letzten Bezug und jede Verlängerung):** Der Stichtag am Fristende ist noch innerhalb der Frist, der Tag danach nicht mehr. -/
theorem fortbezug_grenze (b : Datum) (v : Nat) (w : Wertung) :
    fortbezug b (fristEndeFortbezug b v) v w ≠ .ausserhalbDerFrist ∧
    fortbezug b (Datum.plusTage (fristEndeFortbezug b v) 1) v w = .ausserhalbDerFrist := by
  have eg : (fristEndeFortbezug b v).gueltig = true := Datum.plusTage_gueltig _ _
  have ej : 2000 ≤ (fristEndeFortbezug b v).jahr := (Datum.ofTag_spec _).2.1
  constructor
  · intro h
    rw [fortbezug_ausserhalb_gdw] at h
    exact absurd h (by simp [Datum.lt])
  · rw [fortbezug_ausserhalb_gdw]
    rw [lt_gdw_toTag_alvg _ _ eg (Datum.plusTage_gueltig _ _) ej (Datum.ofTag_spec _).2.1, Datum.toTag_plusTage]
    omega

/-- **Satz (für jeden gültigen Stichtag ab 2000):** Eine größere Verlängerung nach § 37 Satz 2 macht einen Stichtag nie verspätet: Ist ein Stichtag auch mit der größeren Verlängerung `v'` verspätet,
    so ist er es mit jeder kleineren `v ≤ v'` erst recht. -/
theorem fortbezug_verlaengerung_hilft (b s : Datum) (hs : s.gueltig = true) (hs2 : 2000 ≤ s.jahr)
    (v v' : Nat) (hv : v ≤ v') (w w' : Wertung) (h : fortbezug b s v' w = .ausserhalbDerFrist) :
    fortbezug b s v w' = .ausserhalbDerFrist := by
  rw [fortbezug_ausserhalb_gdw] at h ⊢
  have e1 : (fristEndeFortbezug b v).gueltig = true := Datum.plusTage_gueltig _ _
  have e2 : (fristEndeFortbezug b v').gueltig = true := Datum.plusTage_gueltig _ _
  have j1 : 2000 ≤ (fristEndeFortbezug b v).jahr := (Datum.ofTag_spec _).2.1
  have j2 : 2000 ≤ (fristEndeFortbezug b v').jahr := (Datum.ofTag_spec _).2.1
  rw [lt_gdw_toTag_alvg _ _ e2 hs j2 hs2] at h
  rw [lt_gdw_toTag_alvg _ _ e1 hs j1 hs2]
  simp only [fristEndeFortbezug, Datum.toTag_plusTage] at h ⊢
  omega

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := zeitraum_gdw ⟨2026, 3, 1⟩ ⟨2027, 2, 27⟩
example := zeitraum_letztes_ende ⟨2026, 3, 1⟩ (by decide) (by decide)
example := zeitraum_spaeter_unzulaessig ⟨2026, 3, 1⟩ ⟨2027, 4, 1⟩ (by decide +kernel)
example := zeitraum_kuerzer_zulaessig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 6, 1⟩ (by decide +kernel) (by decide +kernel) (by decide +kernel)
example := unfall_haelfte_grenzen 100001
example := einkommen_fester_satz_unerheblich ⟨1200000, 0, 0, 0, 0, 0⟩ 5000
example := einkommen_winterfeiertag_unerheblich ⟨1200000, 0, 0, 0, 0, 0⟩ 5000
example := einkommen_unfall_haelfte_einzeln ⟨1200000, 0, 0, 0, 0, 0⟩ rfl 100000
example := einkommen_hinzurechnung_additiv ⟨1200000, 0, 0, 0, 0, 0⟩ 5000
example := einkommen_pauschalierung_additiv ⟨1200000, 0, 0, 0, 0, 0⟩ 5000
example := hinzurechnung_mono 1 2 3 4 5 6 (by decide) (by decide) (by decide)
example := lf_grenzen 1000000
example := lf_mono 1000000 2000000 (by decide)
example := pauschalierung_grenzen 1000000 true false
example := pauschalierung_mono 1000000 2000000 (by decide) true false
example := pauschalierung_land_forst_null 1000000 false
example := pauschalierung_nur_durchschnittssaetze 1000000 false
example := monatswert_durchgehend_grenzen 1200000 true
example := monatswert_voruebergehend_grenzen 1200000 5 (by decide)
example := monatswert_ohne_taetigkeit_null 1200000 5
example := monatswert_mono 1200000 1300000 (by decide) .durchgehend true
example := vorlaeufiger_monatswert_isSome_gdw 1200000 4
example := vorlaeufiger_monatswert_durchschnitt 1200000 4 (by decide)
example := frist_laenge ⟨2024, 3, 10⟩ (by decide) (by decide) 30
example := frist_laenge_beispiele.1
example := fortbezug_ausserhalb_gdw ⟨2020, 3, 10⟩ ⟨2026, 3, 1⟩ 0 .ja
example := fortbezug_ausserhalb_hat_vorrang ⟨2020, 3, 10⟩ ⟨2026, 3, 1⟩ 0 (by decide +kernel) .offen
example := fortbezug_ermessen_gdw ⟨2024, 3, 10⟩ ⟨2026, 3, 1⟩ 0 .ja (by decide +kernel)
example := fortbezug_offen_gdw ⟨2024, 3, 10⟩ ⟨2026, 3, 1⟩ 0 .offen (by decide +kernel)
example := fortbezug_bedingungen_fehlen_gdw ⟨2024, 3, 10⟩ ⟨2026, 3, 1⟩ 0 .nein (by decide +kernel)
example := fortbezug_spaeter_bleibt_ausserhalb ⟨2020, 3, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ 0 .ja .nein (by decide +kernel) (by decide +kernel)
example := fortbezug_grenze ⟨2024, 3, 10⟩ 0 .ja
example := fortbezug_verlaengerung_hilft ⟨2020, 3, 10⟩ ⟨2026, 3, 1⟩ (by decide) (by decide) 0 30 (by decide) .ja .nein (by decide +kernel)

end AustrianLawLean.AlVG.NotstandshilfeEinkommen
