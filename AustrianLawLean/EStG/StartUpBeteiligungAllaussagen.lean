import AustrianLawLean.EStG.StartUpBeteiligung

/-!
# Start-Up-Mitarbeiterbeteiligung (§ 67a EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.StartUpBeteiligung` für **alle** Eingaben, wo das Ausgangsmodul einzelne Werte prüft
(Grenzfälle an Mustern). Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummer
(`NOR40258475`) und Fassung (geltende Fassung vom 15. Dezember 2026) stehen im Kopf von `EStG.StartUpBeteiligung`.

Alle Sätze gelten für das **Modell**, nicht unmittelbar für den Gesetzestext. Wo das Modell eine Lesart wählt (Zählung der Jahresfristen,
Aufteilung 75 % zu 25 %, Annahme für ein noch bestehendes Dienstverhältnis), steht das im Docstring des Ausgangsmoduls `EStG.StartUpBeteiligung` (dort die Definitionen) und, wo ein Satz sie braucht, in seinem eigenen. Die Sätze über Jahresfristen (`dreiJahre_mono`, `ausschuettung_*`, `besteuerungsweg_*`) übernehmen die Zählweise des Ausgangsmoduls (Jahrestag gehört noch zur Frist; keine Verschiebung nach § 903 ABGB modelliert).

## Befunde

* **Umsatzgrenze (`litb_gdw`, `litb_mono_monate`, `litb_anti_umsatz`):** Bei einem Wirtschaftsjahr von höchstens zwölf Monaten erfüllt ein
  Unternehmen die Umsatzvoraussetzung genau dann, wenn die Umsatzerlöse höchstens 40 Millionen Euro mal Monate durch zwölf (abgerundet auf Cent)
  betragen; ein längeres Wirtschaftsjahr erlaubt nie weniger, höhere Umsatzerlöse nie mehr. Die Aliquotierung hat im Modell keinen Sprung bei zwölf Monaten.
* **Gesamtprüfung (`liegtVor_nein_gdw`, `liegtVor_ja_gdw`):** Das Ergebnis `nein` entsteht genau dann, wenn eine Voraussetzung feststehend fehlt
  (offene Wertungen daneben ändern daran nichts); `ja` genau dann, wenn alle sieben Voraussetzungen feststehend erfüllt sind. Eine Gegenleistung über dem Nennwert
  führt nie zu `nein`, nur zu `offen` (`gilltAlsUnentgeltlich_nie_nein`).
* **Zehnjahresfrist (`zehnJahresfrist_ja_gdw`, `zehnJahresfrist_nein_gdw`, `zehnJahresfrist_offen_gdw`):** Für jedes Gründungsjahr und jeden Abgabetag sind
  ja, nein und offen genau beschrieben: ja in den zehn Kalenderjahren nach dem Gründungsjahr, nein davor und danach, offen im Gründungsjahr selbst und ohne feststehendes Gründungsjahr.
* **Begünstigter Teil bei der Zehn-Prozent-Grenze (`beguenstigterTeil_*`):** Er übersteigt weder die abgegebenen Anteile noch zehn Prozent, bringt die Beteiligung
  nie über zehn Prozent, ist bei erreichter Grenze null und sonst bei einer Abgabe über null positiv, und er wächst mit der Abgabe und fällt mit der Vorbeteiligung.
* **Zufluss (`zugeflossen_gdw`):** Der Vorteil ist genau dann zugeflossen, wenn Veräußerung, Liquidation, Tod, Wegfall der Arbeitgeberpflichten, eine nicht durch Erklärung aufgeschobene
  Beendigung oder eine Aufhebung der Vinkulierung ohne Veräußerung oder Beendigung im selben Jahr vorliegt.
* **Fester Satz (`festerSatz_*`, `fest_*`):** Der Tod ist der schwächste Anlass, die Beendigung der nächstschwächere; alle übrigen Anlässe sind gleich streng. Die Dreijahresfrist
  wird mit späterem Zufluss nie wieder unerfüllt. Der feste Teil und der Rest nach Abs 10 ergeben im Modell stets den ganzen Vorteil (Lesart: die übrigen 25 % nach Abs 10); die
  Steuer auf den festen Teil beträgt höchstens 20,625 % des Vorteils (scharf bei Vielfachen von 800 Cent) und liegt um höchstens einen Cent unter dem abgerundeten genauen Wert `33 v / 160` (`festSteuer_rundung`; gegenüber dem ungerundeten Wert können es knapp mehr als ein Cent sein).
* **Besteuerungsweg (`besteuerungsweg_veranlagung_gdw`):** Veranlagung genau dann, wenn das Dienstverhältnis beendet ist und der Zufluss nach dessen Ende liegt; solange es besteht, nie.
* **Gewinnausschüttung (`ausschuettung_*`):** Ein Wert (statt „nicht geregelt“) kommt für jeden Tag, der nicht nach dem dritten Jahrestag der ersten Abgabe liegt (das Ausgangsmodul prüft keine Untergrenze: eine Ausschüttung vor der ersten Abgabe ergäbe ebenfalls einen Wert, `ausschuettung_vor_abgabe_modell`); er ist nie höher als die erhaltene Ausschüttung.

## Nicht modelliert

Was `EStG.StartUpBeteiligung` nicht modelliert, bleibt hier unberührt (Rechtsprechung: Justiz zu § 67a keine Treffer, VwGH und VfGH nicht abgefragt; `liegtVor` liest `beteiligungVorherBp` nicht, die Vorbeteiligung wirkt nur über `beguenstigterTeilBp`; `litb` aliquotiert nur unter zwölf Monaten; Teilzufluss „soweit“ nicht modelliert; Gründung im Sinne des NeuFöG, sachliche Gründe, Verweis des Abs 3 Z 5 als Wertungen
und Parameter). Dieses Modul bewertet keine Lesart neu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 67a EStG 1988 (Allaussagen; Rechtsprechung dort) | `litb_gdw`, `liegtVor_nein_gdw`, `liegtVor_ja_gdw`, `zehnJahresfrist_ja_gdw`, `zugeflossen_gdw`, `festSteuer_obere_schranke`, `festSteuer_scharf`, `besteuerungsweg_veranlagung_gdw`

namespace AustrianLawLean.EStG.StartUpBeteiligungAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.StartUpBeteiligung

/-! ## Hilfssätze über Datum und Wertung -/

/-- `lt` nach `le`: Liegt `b` nicht nach `c` und `a` vor `b`, liegt `a` vor `c` (für beliebige Werte). -/
theorem lt_of_lt_of_le' {a b c : Datum} (h1 : Datum.lt a b = true) (h2 : Datum.le b c = true) :
    Datum.lt a c = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- Das Kleene-Und ist genau dann `ja`, wenn beide Seiten `ja` sind. -/
theorem und_ja_gdw (a b : Wertung) : Wertung.und a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.und]

/-- Das Kleene-Und ist genau dann `nein`, wenn eine Seite `nein` ist. -/
theorem und_nein_gdw (a b : Wertung) : Wertung.und a b = .nein ↔ a = .nein ∨ b = .nein := by
  cases a <;> cases b <;> simp [Wertung.und]

theorem foldl_und_ja_gdw (l : List Wertung) (acc : Wertung) :
    l.foldl Wertung.und acc = .ja ↔ acc = .ja ∧ ∀ w ∈ l, w = .ja := by
  induction l generalizing acc with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, und_ja_gdw, List.mem_cons, forall_eq_or_imp]
    exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem foldl_und_nein_gdw (l : List Wertung) (acc : Wertung) :
    l.foldl Wertung.und acc = .nein ↔ acc = .nein ∨ ∃ w ∈ l, w = .nein := by
  induction l generalizing acc with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, und_nein_gdw, List.mem_cons, exists_eq_or_imp]
    constructor
    · rintro ((h | h) | h)
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
    · rintro (h | h | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h

/-- `alle` ist genau dann `ja`, wenn jede Wertung der Liste `ja` ist (ausgewiesen: Entfaltung der Faltung, bewiesen für jede Liste). -/
theorem alle_ja_gdw (l : List Wertung) : alle l = .ja ↔ ∀ w ∈ l, w = .ja := by
  unfold alle
  rw [foldl_und_ja_gdw]
  simp

/-- `alle` ist genau dann `nein`, wenn eine Wertung der Liste `nein` ist: eine feststehende Absage schlägt jede offene Wertung daneben. -/
theorem alle_nein_gdw (l : List Wertung) : alle l = .nein ↔ ∃ w ∈ l, w = .nein := by
  unfold alle
  rw [foldl_und_nein_gdw]
  simp

example : alle [.ja, .offen, .nein] = .nein ∧ alle [.ja, .offen] = .offen ∧ alle [.ja, .ja] = .ja := by decide

/-! ## Unternehmensmerkmale (Abs 2 Z 2) -/

/-- `@key p67a/abs2/z2/litb` Bei höchstens zwölf Monaten Wirtschaftsjahr: Die Umsatzvoraussetzung ist genau dann erfüllt, wenn die Umsatzerlöse
    höchstens `40 000 000 € · Monate / 12` betragen (abgerundet auf ganze Cent). Das ist die Form der Aliquotierung im Modell
    (Lesart: der Text sagt nur „aliquotiert“). -/
theorem litb_gdw (u : Unternehmen) (h : u.wirtschaftsjahrMonate ≤ 12) :
    litb u = true ↔ u.umsatzerloeseCent ≤ umsatzgrenzeCent * u.wirtschaftsjahrMonate / 12 := by
  unfold litb umsatzgrenzeCent
  split
  · simp only [decide_eq_true_eq]; omega
  · simp only [decide_eq_true_eq]
    have : u.wirtschaftsjahrMonate = 12 := by omega
    omega

example : litb { musterUnternehmen with wirtschaftsjahrMonate := 7, umsatzerloeseCent := 2333333333 } = true ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 7, umsatzerloeseCent := 2333333334 } = false := by decide

/-- Ein längeres Wirtschaftsjahr erlaubt nie weniger: Erfüllt ein Unternehmen die Umsatzvoraussetzung bei `m` Monaten, erfüllt es sie bei jeder
    größeren Monatszahl (auch über zwölf), bei gleichen Umsatzerlösen. Es gibt keinen Sprung bei zwölf Monaten. -/
theorem litb_mono_monate (u : Unternehmen) (m m' : Nat) (h : m ≤ m')
    (hl : litb { u with wirtschaftsjahrMonate := m } = true) :
    litb { u with wirtschaftsjahrMonate := m' } = true := by
  unfold litb umsatzgrenzeCent at *
  simp only at *
  split at hl <;> split <;> simp only [decide_eq_true_eq] at * <;> omega

example : litb { musterUnternehmen with wirtschaftsjahrMonate := 6, umsatzerloeseCent := 2000000000 } = true ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 5, umsatzerloeseCent := 2000000000 } = false ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 13, umsatzerloeseCent := 4000000001 } = false ∧
    litb { musterUnternehmen with wirtschaftsjahrMonate := 12, umsatzerloeseCent := 2000000000 } = true := by decide

/-- Höhere Umsatzerlöse erfüllen die Voraussetzung nie leichter: Gilt sie für `u'`, so für jeden kleineren Umsatz bei gleichen Monaten. -/
theorem litb_anti_umsatz (u : Unternehmen) (x x' : Nat) (h : x ≤ x')
    (hl : litb { u with umsatzerloeseCent := x' } = true) : litb { u with umsatzerloeseCent := x } = true := by
  unfold litb umsatzgrenzeCent at *
  simp only at *
  split at hl <;> split <;> simp only [decide_eq_true_eq] at * <;> omega

example : litb { musterUnternehmen with umsatzerloeseCent := 4000000000 } = true ∧
    litb { musterUnternehmen with umsatzerloeseCent := 4000000001 } = false := by decide

/-- Die vier Voraussetzungen der lit a bis d sind genau die Konjunktion (ausgewiesen: Entfaltung, bewiesen für jedes Unternehmen). -/
theorem unternehmenErfuellt_gdw (u : Unternehmen) :
    unternehmenErfuellt u = true ↔ u.arbeitnehmerImDurchschnitt ≤ 100 ∧ litb u = true ∧ u.vollInKonzernabschluss = false ∧
      u.konzernanteilKapitalBp ≤ 2500 ∧ u.konzernanteilStimmrechteBp ≤ 2500 := by
  simp only [unternehmenErfuellt, lita, litc, litd, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true']
  constructor
  · rintro ⟨⟨⟨a, b⟩, c⟩, d, e⟩
    exact ⟨a, b, c, d, e⟩
  · rintro ⟨a, b, c, d, e⟩
    exact ⟨⟨⟨a, b⟩, c⟩, d, e⟩

example : unternehmenErfuellt musterUnternehmen = true := by decide

/-! ## Gesamtprüfung der Abgabe (Abs 2) -/

/-- Eine Gegenleistung über dem Nennwert (teilentgeltliche Abgabe) wird nie zu `nein`: der Text sagt dazu nichts, das Modell bleibt `offen`. -/
theorem gilltAlsUnentgeltlich_nie_nein (g n : Nat) : gilltAlsUnentgeltlich g n ≠ .nein := by
  unfold gilltAlsUnentgeltlich; split <;> simp

example : gilltAlsUnentgeltlich 101 100 ≠ .nein := gilltAlsUnentgeltlich_nie_nein 101 100

/-- Die Zehnjahresfrist ist genau dann `ja`, wenn das Gründungsjahr feststeht und die Abgabe in einem der zehn Kalenderjahre nach dem Gründungsjahr liegt. -/
theorem zehnJahresfrist_ja_gdw (g : Option Nat) (d : Datum) :
    zehnJahresfrist g d = .ja ↔ ∃ y, g = some y ∧ y < d.jahr ∧ d.jahr ≤ y + 10 := by
  cases g with
  | none => simp [zehnJahresfrist]
  | some y =>
    simp only [zehnJahresfrist, Option.some.injEq, exists_eq_left']
    by_cases h1 : d.jahr < y <;> by_cases h2 : d.jahr = y <;> by_cases h3 : d.jahr ≤ y + 10 <;>
      simp [h1, h2, h3] <;> omega

/-- Die Zehnjahresfrist ist genau dann `nein`, wenn das Gründungsjahr feststeht und die Abgabe vor dem Gründungsjahr oder nach dem zehnten Folgejahr liegt. -/
theorem zehnJahresfrist_nein_gdw (g : Option Nat) (d : Datum) :
    zehnJahresfrist g d = .nein ↔ ∃ y, g = some y ∧ (d.jahr < y ∨ y + 10 < d.jahr) := by
  cases g with
  | none => simp [zehnJahresfrist]
  | some y =>
    simp only [zehnJahresfrist, Option.some.injEq, exists_eq_left']
    by_cases h1 : d.jahr < y <;> by_cases h2 : d.jahr = y <;> by_cases h3 : d.jahr ≤ y + 10 <;>
      simp [h1, h2, h3] <;> omega

/-- Die Zehnjahresfrist ist genau dann `offen`, wenn das Gründungsjahr nicht feststeht oder die Abgabe im Gründungsjahr selbst liegt
    (Lesart des Moduls `StartUpBeteiligung`: „nach Ablauf des Kalenderjahres der Gründung“ erfasst das Gründungsjahr nicht eindeutig). -/
theorem zehnJahresfrist_offen_gdw (g : Option Nat) (d : Datum) :
    zehnJahresfrist g d = .offen ↔ g = none ∨ ∃ y, g = some y ∧ d.jahr = y := by
  cases g with
  | none => simp [zehnJahresfrist]
  | some y =>
    simp only [zehnJahresfrist, reduceCtorEq, false_or, Option.some.injEq, exists_eq_left']
    by_cases h1 : d.jahr < y <;> by_cases h2 : d.jahr = y <;> by_cases h3 : d.jahr ≤ y + 10 <;>
      simp [h1, h2, h3] <;> omega

example : zehnJahresfrist (some 2020) ⟨2030, 12, 31⟩ = .ja ∧ zehnJahresfrist (some 2020) ⟨2031, 1, 1⟩ = .nein ∧
    zehnJahresfrist (some 2020) ⟨2020, 12, 31⟩ = .offen := by decide

/-- `liegtVor` ist genau dann `nein`, wenn eine Voraussetzung feststehend fehlt: sachliche Gründe `nein`, Unternehmensmerkmale nicht erfüllt, Zehnjahresfrist `nein`,
    Beteiligungsgrenze überschritten, Vinkulierung nicht schriftlich oder Option/Lohnkonto fehlt. Offene Wertungen daneben ändern das nicht
    (feststehend schlägt offen, für alle Eingaben). Die Gegenleistung kommt nicht vor, weil sie nie zu `nein` führt. -/
theorem liegtVor_nein_gdw (a : Abgabe) :
    liegtVor a = .nein ↔ a.sachlicheGruende = .nein ∨ unternehmenErfuellt a.unternehmen = false ∨
      zehnJahresfrist a.gruendungsjahr a.abgabe = .nein ∨
      beteiligungsgrenzeEingehalten a.hoechsteBeteiligungBisherBp = false ∨ a.vinkuliertSchriftlich = false ∨
      (a.optionSchriftlich && a.imLohnkonto) = false := by
  unfold liegtVor
  rw [alle_nein_gdw]
  have hg := gilltAlsUnentgeltlich_nie_nein a.gegenleistungCent a.nennwertCent
  simp only [List.mem_cons, List.not_mem_nil, or_false, exists_eq_or_imp, exists_eq_left]
  constructor
  · rintro (h | h | h | h | h | h | h)
    · exact Or.inl h
    · exact absurd h hg
    · exact Or.inr (Or.inl (by cases hb : unternehmenErfuellt a.unternehmen <;> simp_all [Wertung.ofBool]))
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (by cases hb : beteiligungsgrenzeEingehalten a.hoechsteBeteiligungBisherBp <;> simp_all [Wertung.ofBool]))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by cases hb : a.vinkuliertSchriftlich <;> simp_all [Wertung.ofBool])))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by cases hb : (a.optionSchriftlich && a.imLohnkonto) <;> simp_all [Wertung.ofBool])))))
  · rintro (h | h | h | h | h | h)
    · exact Or.inl h
    · exact Or.inr (Or.inr (Or.inl (by simp [h, Wertung.ofBool])))
    · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by simp [h, Wertung.ofBool])))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by simp [h, Wertung.ofBool]))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by simp [h, Wertung.ofBool]))))))

example : liegtVor { musterAbgabe with sachlicheGruende := .offen, gegenleistungCent := 101, vinkuliertSchriftlich := false } = .nein := by decide

/-- `liegtVor` ist genau dann `ja`, wenn alle Voraussetzungen feststehend erfüllt sind: sachliche Gründe `ja`, Gegenleistung höchstens der Nennwert, Unternehmensmerkmale
    erfüllt, Zehnjahresfrist `ja`, Beteiligungsgrenze eingehalten, Vinkulierung schriftlich, Option und Lohnkonto vorhanden. -/
theorem liegtVor_ja_gdw (a : Abgabe) :
    liegtVor a = .ja ↔ a.sachlicheGruende = .ja ∧ a.gegenleistungCent ≤ a.nennwertCent ∧
      unternehmenErfuellt a.unternehmen = true ∧ zehnJahresfrist a.gruendungsjahr a.abgabe = .ja ∧
      beteiligungsgrenzeEingehalten a.hoechsteBeteiligungBisherBp = true ∧ a.vinkuliertSchriftlich = true ∧
      (a.optionSchriftlich && a.imLohnkonto) = true := by
  unfold liegtVor
  rw [alle_ja_gdw]
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  unfold gilltAlsUnentgeltlich
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨h1, ?_, ?_, h4, ?_, ?_, ?_⟩
    · by_cases hc : a.gegenleistungCent ≤ a.nennwertCent
      · exact hc
      · simp [hc] at h2
    · cases hb : unternehmenErfuellt a.unternehmen <;> simp_all [Wertung.ofBool]
    · cases hb : beteiligungsgrenzeEingehalten a.hoechsteBeteiligungBisherBp <;> simp_all [Wertung.ofBool]
    · cases hb : a.vinkuliertSchriftlich <;> simp_all [Wertung.ofBool]
    · cases hb : (a.optionSchriftlich && a.imLohnkonto) <;> simp_all [Wertung.ofBool]
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨h1, by simp [h2], by simp [h3, Wertung.ofBool], h4, by simp [h5, Wertung.ofBool],
      by simp [h6, Wertung.ofBool], by simp [h7, Wertung.ofBool]⟩

example : liegtVor musterAbgabe = .ja ∧ musterAbgabe.gegenleistungCent ≤ musterAbgabe.nennwertCent := by decide

/-! ## Zehn-Prozent-Grenze (Abs 2 Z 4) -/

/-- Der begünstigte Teil übersteigt weder die abgegebenen Anteile noch zehn Prozent. -/
theorem beguenstigterTeil_schranken (v a : Nat) :
    beguenstigterTeilBp v a ≤ a ∧ beguenstigterTeilBp v a ≤ zehnProzentBp := by
  unfold beguenstigterTeilBp zehnProzentBp; omega

/-- Bleibt die Beteiligung nach der Abgabe unter oder bei zehn Prozent, ist die ganze Abgabe begünstigt. -/
theorem beguenstigterTeil_ganz (v a : Nat) (h : v + a ≤ zehnProzentBp) : beguenstigterTeilBp v a = a := by
  unfold beguenstigterTeilBp zehnProzentBp at *; omega

/-- Mit dem begünstigten Teil steigt die Beteiligung nie über zehn Prozent, wenn der Arbeitnehmer vorher höchstens zehn Prozent hielt. -/
theorem beguenstigterTeil_haelt_grenze (v a : Nat) (h : v ≤ zehnProzentBp) :
    v + beguenstigterTeilBp v a ≤ zehnProzentBp := by
  unfold beguenstigterTeilBp zehnProzentBp at *; omega

/-- Ab zehn Prozent Vorbeteiligung ist nichts begünstigt. -/
theorem beguenstigterTeil_null (v a : Nat) (h : zehnProzentBp ≤ v) : beguenstigterTeilBp v a = 0 := by
  unfold beguenstigterTeilBp zehnProzentBp at *; omega

/-- Unter zehn Prozent Vorbeteiligung ist bei jeder Abgabe über null etwas begünstigt. -/
theorem beguenstigterTeil_positiv (v a : Nat) (hv : v < zehnProzentBp) (ha : 0 < a) :
    0 < beguenstigterTeilBp v a := by
  unfold beguenstigterTeilBp zehnProzentBp at *; omega

/-- Der begünstigte Teil wächst mit der Abgabe und fällt mit der Vorbeteiligung. -/
theorem beguenstigterTeil_mono (v v' a a' : Nat) (hv : v ≤ v') (ha : a ≤ a') :
    beguenstigterTeilBp v' a ≤ beguenstigterTeilBp v a' := by
  unfold beguenstigterTeilBp zehnProzentBp; omega

/-- Zusammenhang der beiden Größen (nicht mit `liegtVor`): Ist die Beteiligungsgrenze für die höchste bisherige Beteiligung eingehalten und die Vorbeteiligung nicht höher als diese,
    ist bei jeder Abgabe über null ein Teil begünstigt. -/
theorem beguenstigterTeil_positiv_bei_grenze (v h a : Nat) (hvh : v ≤ h)
    (hg : beteiligungsgrenzeEingehalten h = true) (ha : 0 < a) : 0 < beguenstigterTeilBp v a := by
  unfold beteiligungsgrenzeEingehalten zehnProzentBp at hg
  simp only [decide_eq_true_eq] at hg
  exact beguenstigterTeil_positiv v a (by unfold zehnProzentBp; omega) ha

example : beguenstigterTeilBp 900 101 = 100 ∧ 900 + beguenstigterTeilBp 900 101 ≤ zehnProzentBp ∧
    0 < beguenstigterTeilBp 900 1 := by decide

/-! ## Zufluss (Abs 1 und 3) -/

/-- Der Vorteil ist für jeden Ereignisstand genau dann zugeflossen, wenn eine der Voraussetzungen der Z 1 bis 5 gegeben ist: Veräußerung, eine Beendigung ohne
    Aufschub (Anteile nicht zugleich stimmrechtslos und erfasst mit Erklärung am Lohnzettel), Aufhebung der Vinkulierung ohne Veräußerung oder Beendigung im selben Jahr,
    Liquidation, Tod oder Wegfall der Arbeitgeberpflichten. -/
theorem zugeflossen_gdw (e : Ereignisse) :
    zugeflossen e = true ↔ e.veraeusserung = true ∨
      (e.dienstverhaeltnisBeendet = true ∧ ¬(e.anteileOhneStimmrechtUndErfasst = true ∧ e.erklaerungAmLohnzettel = true)) ∨
      (e.vinkulierungAufgehoben = true ∧ e.veraeusserungOderBeendigungImJahrDerAufhebung = false) ∨
      e.liquidationArbeitgeber = true ∨ e.todArbeitnehmer = true ∨ e.pflichtenNichtMehrWahrgenommen = true := by
  obtain ⟨a, b, c, d, e', f, g, h, i⟩ := e
  cases a <;> cases b <;> cases c <;> cases d <;> cases e' <;> cases f <;> cases g <;> cases h <;> cases i <;>
    simp [zugeflossen, zuflussAnlaesse]

/-- Veräußerung, Liquidation, Tod und Wegfall der Arbeitgeberpflichten lösen den Zufluss bei jedem Ereignisstand aus, was immer sonst vorliegt. -/
theorem zugeflossen_bei_festen_anlaessen (e : Ereignisse)
    (h : e.veraeusserung = true ∨ e.liquidationArbeitgeber = true ∨ e.todArbeitnehmer = true ∨ e.pflichtenNichtMehrWahrgenommen = true) :
    zugeflossen e = true := by
  rw [zugeflossen_gdw]
  rcases h with h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))

example : zugeflossen { keineEreignisse with todArbeitnehmer := true, dienstverhaeltnisBeendet := true, anteileOhneStimmrechtUndErfasst := true, erklaerungAmLohnzettel := true } = true := by decide

/-- Ohne Zufluss liegt keiner der festen Anlässe vor (Umkehrung): Ist nichts zugeflossen, gab es weder Veräußerung noch Liquidation, Tod oder Wegfall der Pflichten. -/
theorem nicht_zugeflossen_folgt (e : Ereignisse) (h : zugeflossen e = false) :
    e.veraeusserung = false ∧ e.liquidationArbeitgeber = false ∧ e.todArbeitnehmer = false ∧
      e.pflichtenNichtMehrWahrgenommen = false := by
  have h' : ¬ zugeflossen e = true := by simp [h]
  rw [zugeflossen_gdw] at h'
  simp only [not_or] at h'
  simp_all

/-- Eine Beendigung des Dienstverhältnisses löst den Zufluss nur dann nicht aus, wenn die Anteile stimmrechtslos und erfasst sind und die Erklärung am Lohnzettel vorliegt
    (und sonst nichts zufließt). -/
theorem beendigung_ohne_zufluss_nur_mit_aufschub (e : Ereignisse) (hb : e.dienstverhaeltnisBeendet = true)
    (hz : zugeflossen e = false) :
    e.anteileOhneStimmrechtUndErfasst = true ∧ e.erklaerungAmLohnzettel = true := by
  have h' : ¬ zugeflossen e = true := by simp [hz]
  rw [zugeflossen_gdw] at h'
  simp only [not_or, hb, true_and, Classical.not_not] at h'
  exact h'.2.1

example : zugeflossen { keineEreignisse with dienstverhaeltnisBeendet := true, anteileOhneStimmrechtUndErfasst := true, erklaerungAmLohnzettel := true } = false := by decide

/-! ## Fester Satz und Besteuerungsweg (Abs 4) -/

/-- Im Fall des Todes gilt der feste Satz bei jedem Fall (Fristen nicht maßgeblich; Abs 4 Z 2 Satz 2). -/
theorem festerSatz_tod (f : Zuflussfall) (h : f.anlass = .tod) : festerSatzAnwendbar f = true := by
  simp [festerSatzAnwendbar, h]

/-- Bei Beendigung des Dienstverhältnisses entscheidet allein die Dienstzeit; der Zuflusstag (Dreijahresfrist) spielt keine Rolle. -/
theorem festerSatz_beendigung (f : Zuflussfall) (h : f.anlass = .beendigung) :
    festerSatzAnwendbar f = zweiJahreGedauert f := by
  simp [festerSatzAnwendbar, h]

/-- Bei Veräußerung, Aufhebung der Vinkulierung, Liquidation und Wegfall der Pflichten (Z 1, 3, 4, 5) braucht es Dienstzeit und Dreijahresfrist; alle vier Anlässe sind gleich streng. -/
theorem festerSatz_uebrige (f : Zuflussfall) (h1 : f.anlass ≠ .tod) (h2 : f.anlass ≠ .beendigung) :
    festerSatzAnwendbar f = (zweiJahreGedauert f && dreiJahreAbgelaufen f) := by
  unfold festerSatzAnwendbar
  cases ha : f.anlass <;> simp_all

/-- Rangfolge der Anlässe: Gilt der feste Satz bei einem anderen Anlass als dem Tod, so auch bei Beendigung mit denselben Daten (zusammen mit `festerSatz_tod`: Tod vor Beendigung vor den übrigen Anlässen). -/
theorem festerSatz_beendigung_schwaecher (f : Zuflussfall) (h : f.anlass ≠ .tod)
    (hf : festerSatzAnwendbar f = true) : festerSatzAnwendbar { f with anlass := .beendigung } = true := by
  have h1 : zweiJahreGedauert { f with anlass := .beendigung } = zweiJahreGedauert f := rfl
  unfold festerSatzAnwendbar at *
  cases ha : f.anlass <;> simp_all

/-- Der Ablauf von drei Jahren bleibt erhalten, wenn der Zufluss später liegt (gleicher Beginn, gleiche Abgabe). -/
theorem dreiJahre_mono (f : Zuflussfall) (z : Datum) (hz : Datum.le f.zuflussTag z = true)
    (h : dreiJahreAbgelaufen f = true) : dreiJahreAbgelaufen { f with zuflussTag := z } = true := by
  unfold dreiJahreAbgelaufen at *
  exact lt_of_lt_of_le' h hz

example : beguenstigterTeilBp 400 500 = 500 ∧ beguenstigterTeilBp 1000 500 = 0 ∧ beguenstigterTeilBp 300 100 ≤ beguenstigterTeilBp 200 100 := by decide

example : dreiJahreAbgelaufen (musterFall .veraeusserung none ⟨2023, 6, 2⟩) = true ∧
    dreiJahreAbgelaufen (musterFall .veraeusserung none ⟨2024, 1, 1⟩) = true := by decide +kernel

/-- Ist das Dienstverhältnis beendet, hängt die Dienstzeit nicht vom Zuflusstag ab. -/
theorem zweiJahre_unabhaengig_vom_zufluss (f : Zuflussfall) (e : Datum) (z : Datum) (h : f.dienstverhaeltnisEnde = some e) :
    zweiJahreGedauert { f with zuflussTag := z } = zweiJahreGedauert f := by
  simp [zweiJahreGedauert, h]

/-- Bei beendetem Dienstverhältnis gilt: Wer bei einem Zufluss den festen Satz hat, hat ihn bei jedem späteren Zufluss (bei gleichem Anlass und gleichen Daten). -/
theorem festerSatz_mono_zufluss (f : Zuflussfall) (e : Datum) (z : Datum) (h : f.dienstverhaeltnisEnde = some e)
    (hz : Datum.le f.zuflussTag z = true) (hf : festerSatzAnwendbar f = true) :
    festerSatzAnwendbar { f with zuflussTag := z } = true := by
  have h2 := zweiJahre_unabhaengig_vom_zufluss f e z h
  have h3 := dreiJahre_mono f z hz
  obtain ⟨an, b, en, ea, zt⟩ := f
  cases an <;> simp_all [festerSatzAnwendbar]

example : festerSatzAnwendbar (musterFall .tod none ⟨2020, 8, 1⟩) = true ∧
    festerSatzAnwendbar (musterFall .beendigung (some ⟨2022, 1, 1⟩) ⟨2022, 1, 1⟩) = true ∧
    festerSatzAnwendbar (musterFall .liquidation (some ⟨2022, 1, 1⟩) ⟨2022, 1, 1⟩) = false := by decide +kernel

example : festerSatzAnwendbar (musterFall .veraeusserung (some ⟨2024, 1, 1⟩) ⟨2023, 6, 2⟩) = true ∧
    festerSatzAnwendbar (musterFall .veraeusserung (some ⟨2024, 1, 1⟩) ⟨2023, 6, 20⟩) = true ∧
    festerSatzAnwendbar (musterFall .veraeusserung (some ⟨2024, 1, 1⟩) ⟨2023, 6, 1⟩) = false := by decide +kernel

/-- Die Aufteilung verliert keinen Cent (Lesart: die übrigen 25 % und alles, wofür der feste Satz nicht gilt, werden nach Abs 10 erfasst, wie das Modul annimmt):
    Mit festem Satz ergeben fester Teil und Rest den ganzen Vorteil, ohne ihn ist der Rest der ganze Vorteil. -/
theorem fest_und_rest (f : Zuflussfall) (v : Nat) :
    (festerSatzAnwendbar f = true → festBasisCent v + tarifBasisCent f v = v) ∧
    (festerSatzAnwendbar f = false → tarifBasisCent f v = v) := by
  unfold tarifBasisCent festBasisCent
  constructor
  · intro h; simp [h]; omega
  · intro h; simp [h]

example : festBasisCent 10000001 + tarifBasisCent (musterFall .tod none ⟨2020, 8, 1⟩) 10000001 = 10000001 := by decide +kernel

/-- Die Steuer auf den festen Teil beträgt höchstens 20,625 % (= 33/160) des Vorteils. -/
theorem festSteuer_obere_schranke (v : Nat) : 160 * festSteuerCent v ≤ 33 * v := by
  unfold festSteuerCent festBasisCent; omega

/-- Die Abrundung nimmt der Steuer auf den festen Teil höchstens einen Cent gegenüber der genauen Rechnung `33 v / 160` (abgerundet). -/
theorem festSteuer_rundung (v : Nat) : 33 * v / 160 ≤ festSteuerCent v + 1 := by
  unfold festSteuerCent festBasisCent; omega

/-- Die Schranke ist scharf: Bei jedem Vorteil, der ein Vielfaches von 800 Cent ist, beträgt die Steuer genau 20,625 %. -/
theorem festSteuer_scharf (k : Nat) : festSteuerCent (800 * k) = 165 * k := by
  unfold festSteuerCent festBasisCent; omega

example : festSteuerCent 10000000 = 2062500 ∧ festSteuerCent 800 = 165 ∧ festSteuerCent 799 = 164 := by decide

/-- Fester Teil und Steuer wachsen mit dem Vorteil nie ab. -/
theorem fest_mono (v w : Nat) (h : v ≤ w) : festBasisCent v ≤ festBasisCent w ∧ festSteuerCent v ≤ festSteuerCent w := by
  unfold festSteuerCent festBasisCent; omega

example : festSteuerCent 1000 ≤ festSteuerCent 1001 := (fest_mono 1000 1001 (by decide)).2

/-- Veranlagung genau dann, wenn das Dienstverhältnis beendet ist und der Zufluss nach dessen Ende liegt; solange es besteht, nie. -/
theorem besteuerungsweg_veranlagung_gdw (f : Zuflussfall) :
    besteuerungsweg f = .veranlagung ↔ ∃ e, f.dienstverhaeltnisEnde = some e ∧ Datum.lt e f.zuflussTag = true := by
  unfold besteuerungsweg
  cases h : f.dienstverhaeltnisEnde with
  | none => simp
  | some e => by_cases hl : Datum.lt e f.zuflussTag = true <;> simp [hl]

/-- Solange das Dienstverhältnis besteht, ist der Weg der Lohnsteuerabzug. -/
theorem besteuerungsweg_bestehend (f : Zuflussfall) (h : f.dienstverhaeltnisEnde = none) :
    besteuerungsweg f = .lohnsteuerabzug := by
  simp [besteuerungsweg, h]

example : besteuerungsweg (musterFall .tod none ⟨2030, 1, 1⟩) = .lohnsteuerabzug ∧
    besteuerungsweg (musterFall .tod (some ⟨2022, 3, 31⟩) ⟨2022, 4, 1⟩) = .veranlagung := by decide

/-! ## Bemessung, Ausschüttung und Sozialversicherung -/

/-- Bei Veräußerung hängt der Vorteil nicht vom gemeinen Wert ab. -/
theorem vorteil_veraeusserung (e g g' z : Nat) : vorteilCent .veraeusserung e g z = vorteilCent .veraeusserung e g' z := by
  simp [vorteilCent]

/-- In allen anderen Fällen hängt der Vorteil nicht vom Erlös ab. -/
theorem vorteil_sonst (a : Zufluss) (h : a ≠ .veraeusserung) (e e' g z : Nat) : vorteilCent a e g z = vorteilCent a e' g z := by
  simp [vorteilCent, h]

/-- Die Zahlungen nach Abs 2 Z 1 mindern den Vorteil, nie unter null: mit den Zahlungen nimmt er nie zu, mit dem Erlös nie ab. -/
theorem vorteil_mono (a : Zufluss) (e e' g z z' : Nat) (he : e ≤ e') (hz : z' ≤ z) :
    vorteilCent a e g z ≤ vorteilCent a e' g z' := by
  unfold vorteilCent; split <;> omega

/-- Der Vorteil ist genau dann null, wenn die Bemessungsgrundlage (Erlös bei Veräußerung, sonst gemeiner Wert) die Zahlungen nach Abs 2 Z 1 nicht übersteigt. -/
theorem vorteil_null_gdw (a : Zufluss) (e g z : Nat) :
    vorteilCent a e g z = 0 ↔ (if a = .veraeusserung then e else g) ≤ z := by
  unfold vorteilCent; split <;> omega

example : vorteilCent .veraeusserung 100 900 100 = 0 ∧ vorteilCent .veraeusserung 101 900 100 = 1 ∧
    vorteilCent .tod 100 900 900 = 0 := by decide

/-- Hilfssatz: Gilt `le x y` nicht, liegt `y` vor `x` (für beliebige Werte). -/
theorem lt_of_le_false' {x y : Datum} (h : Datum.le x y = false) : Datum.lt y x = true := by
  obtain ⟨x1, x2, x3⟩ := x
  obtain ⟨y1, y2, y3⟩ := y
  simp only [Datum.le, Datum.lt] at *
  simp at *
  omega

/-- Ein Wert statt `none` gibt es genau dann, wenn der Ausschüttungstag nicht nach dem dritten Jahrestag der ersten Abgabe liegt (der Jahrestag selbst noch; Zählweise des Ausgangsmoduls); danach `none`, nicht null. Eine Untergrenze (Ausschüttung vor der Abgabe) kennt das Modell nicht. -/
theorem ausschuettung_frist_gdw (e a : Datum) (x g q : Nat) :
    (ausschuettungNachAbs10 e a x g q).isSome = true ↔ Datum.lt (Datum.plusJahre e 3) a = false := by
  unfold ausschuettungNachAbs10
  by_cases h : Datum.le a (Datum.plusJahre e 3) = true
  · simp [h, Datum.lt_eq_false_of_le _ _ h]
  · have h' : Datum.le a (Datum.plusJahre e 3) = false := by simpa using h
    simp [h, lt_of_le_false' h']

/-- Ein geregelter Betrag ist nie höher als die erhaltene Ausschüttung. -/
theorem ausschuettung_hoechstens_erhalten (e a : Datum) (x g q r : Nat) (h : ausschuettungNachAbs10 e a x g q = some r) : r ≤ x := by
  unfold ausschuettungNachAbs10 at h
  split at h <;> simp at h
  omega

/-- Der Betrag nach Abs 10 sinkt, wenn die Quote steigt (bei gleicher Ausschüttung). -/
theorem ausschuettung_anti_quote (e a : Datum) (x g q q' r r' : Nat) (hq : q ≤ q')
    (h : ausschuettungNachAbs10 e a x g q = some r) (h' : ausschuettungNachAbs10 e a x g q' = some r') : r' ≤ r := by
  unfold ausschuettungNachAbs10 at h h'
  by_cases hc : Datum.le a (Datum.plusJahre e 3) = true
  · simp [hc] at h h'
    have : g * q / 10000 ≤ g * q' / 10000 := Nat.div_le_div_right (Nat.mul_le_mul_left g hq)
    omega
  · simp [hc] at h

/-- Grenze des Modells: Eine Ausschüttung vor der ersten Abgabe erhielte im Modell einen Wert (der Text von Abs 4 Z 4 meint die drei Jahre ab der Abgabe). -/
theorem ausschuettung_vor_abgabe_modell :
    (ausschuettungNachAbs10 ⟨2020, 6, 1⟩ ⟨2019, 1, 1⟩ 15000 100000 1000).isSome = true := by decide +kernel

example : ausschuettungNachAbs10 ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ 15000 100000 2000 = some 0 := by decide +kernel

/-- Die Sozialversicherungsbeiträge mindern den Arbeitslohn vor dem Tarif nie unter null: das Ergebnis ist höchstens der Arbeitslohn, wächst mit ihm und fällt mit den Beiträgen. -/
theorem lohnVorTarif_schranken (l l' b b' : Nat) (hl : l ≤ l') (hb : b' ≤ b) :
    lohnVorTarifCent l b ≤ l ∧ lohnVorTarifCent l b ≤ lohnVorTarifCent l' b' := by
  unfold lohnVorTarifCent; omega

/-- Reichen die Beiträge bis zum Arbeitslohn, ist die Bemessung null; sonst bleiben Lohn und Beiträge zusammen der Arbeitslohn. -/
theorem lohnVorTarif_gdw (l b : Nat) :
    (lohnVorTarifCent l b = 0 ↔ l ≤ b) ∧ (b ≤ l → lohnVorTarifCent l b + b = l) := by
  unfold lohnVorTarifCent; omega

example : lohnVorTarifCent 3000 500 + 500 = 3000 ∧ lohnVorTarifCent 500 500 = 0 := by decide

/-- Die Mitteilungspflicht des Arbeitgebers ist nie `nein`: der Text sagt, wo sie besteht, sonst schweigt er (`offen`), und das ist kein „nein“. -/
theorem mitteilung_nie_nein (a : Zufluss) (b : Bool) : mitteilungAnFinanzamtPflicht a b ≠ .nein := by
  unfold mitteilungAnFinanzamtPflicht; split <;> simp

example : mitteilungAnFinanzamtPflicht .liquidation true ≠ .nein := mitteilung_nie_nein .liquidation true

end AustrianLawLean.EStG.StartUpBeteiligungAllaussagen
