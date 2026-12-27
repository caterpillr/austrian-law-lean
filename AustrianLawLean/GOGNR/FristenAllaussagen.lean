import AustrianLawLean.GOGNR.Fristen

/-!
# Allaussagen zu den Fristen im Nationalrat (Ergänzung zu `GOGNR/Fristen.lean`)

Fassung: wie `GOGNR/Fristen.lean` (RIS, Fassung vom 9. Dezember 2026, GOG-NR, Gesetzesnummer 10000576; §§ 24, 26, 33, 46, 107). Dieses
Modul fügt **nur Sätze** hinzu und ändert keine Definition. Die Sätze in `GOGNR/Fristen.lean` prüfen einzelne Daten (`decide`); hier
stehen Aussagen **für alle gültigen Daten ab dem Jahr 1600** (`Datum.gueltig`, `1600 ≤ jahr`, wie in `Grundlagen/Datum.lean`).

Wortlaut, auf den sich die Sätze beziehen (Zitate und Dokumentnummern im Kopf von `GOGNR/Fristen.lean`): § 26 Abs 7 („binnen sechs
Monaten nach Zuweisung“, „innerhalb von acht Wochen nach der Übergabe“), § 26 Abs 8 („innerhalb von sechs Monaten nach Zuweisung
überreicht“), § 24 Abs 2 („nach weiteren vier Monaten“), § 33 Abs 6 („binnen vier Wochen“, „innerhalb weiterer vier Wochen“), § 46
Abs 2 („binnen zwei Wochen“) und § 107 (Hemmung durch die tagungsfreie Zeit).

## Was bewiesen ist (Aussagen mit `∀`; die Beispiele stehen bei den Sätzen oder in den Fragen)

* **Hemmung (§ 107, Lesart des Moduls `Fristen`):** `endeMitHemmung` ist ohne tagungsfreie Zeit die Monatsfrist
  (`endeMitHemmung_ohne_pause`), liegt nie vor dem rechnerischen Ende (`endeMitHemmung_nicht_frueher`) und fällt nie in die
  tagungsfreie Zeit, **solange die Zählgrenze von 800 Schritten nicht erreicht ist** (`ende_nie_in_der_pause` für Fristen in Tagen,
  `ende_monate_nie_in_der_pause` für Fristen von 1 bis 25 Monaten). Gezählt werden alle Schritte, die gezählten und die tagungsfreien
  Tage zusammen. Dass diese Grenze eine Grenze des Modells ist und nicht des Gesetzes, zeigen `deckel_beispiel` (jeder Tag
  tagungsfrei) und `deckel_mit_sommerpause` (die Sommerpause des Beispiels mit 61 Tagen und 25 Monate Frist).
* **Verlangen nach § 26 Abs 7:** der erste Tag, an dem verlangt werden kann, ist für jede Zuweisung und für jede tagungsfreie Zeit der
  Tag nach dem Ende der (gehemmten) Sechsmonatsfrist, solange die Vorberatung nicht begonnen hat (`vorberatung_erster_tag`,
  `vorberatung_verlangbar_gdw`); die Hemmung verschiebt das Verlangen nie nach vorn
  (`verlangbar_mit_hemmung_ohne_hemmung`).
* **Verlangen nach § 26 Abs 8:** `berichtsverlangenZulaessig` ist genau dann wahr, wenn alle drei Voraussetzungen erfüllt sind
  (`berichtsverlangen_gdw`, nur die Auflösung der Definition); der letzte rechtzeitige Tag ist für jede Zuweisung der Tag gleicher Benennung nach sechs Monaten
  (`berichtsverlangen_letzter_tag`).
* **Wochenfristen ohne Hemmung:** vier, acht und zwei Wochen enden auf denselben Wochentag wie der Anfangstag
  (`wochenfrist_wochentag`), ihre Länge in Tagen steht fest. Für die acht Wochen des § 26 Abs 7 gilt das nur in der Rechnung ohne
  § 107 (`vorberatungSpaetestens`); mit der Hemmung (`vorberatungSpaetestensGehemmt`, Lesart) nicht (`hemmung_wochentag_beispiel`).
* **Volksbegehren (§ 24 Abs 2), Rechnung ohne § 107:** die zweistufige Rechnung (ein Monat, dann vier weitere) endet nie später und
  höchstens zwei Tage früher als eine Gesamtfrist von fünf Monaten (`zweistufig_hoechstens_zwei_tage`). Das ersetzt die Aussage »höchstens zwei Tage« im
  Kommentar zu `zweistufig_gegen_fuenf_monate` (Einzelfall) durch einen Beweis. Beide Rechnungen sind Lesarten (siehe `Fristen`). Mit der
  Hemmung nach § 107 (`volksbegehrenBerichtGehemmt`) gilt das nicht: `zweistufig_gehemmt_spaeter` zeigt ein Datum, an dem die zweistufige
  Rechnung einen Tag nach der Gesamtfrist von fünf Monaten (ebenfalls gehemmt) endet.

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `GOGNR/Fristen.lean` (VfGH, 0 Treffer; Materialien ohne Aussage zur Hemmung). Die Sätze
dieses Moduls sind Aussagen über das Modell (Rechnung mit Tageszahlen), keine Rechtsprechungssätze. Im RIS gesucht wurde nur beim VfGH (0 Treffer), nicht bei anderen Gerichten.

## Befunde

* **Die Hemmung kann eine Frist nur verlängern, nie verkürzen.** Für jede tagungsfreie Zeit `frei`, jedes gültige Anfangsdatum und
  jede Frist von höchstens 25 Monaten ist `Datum.plusMonate start monate` nie später als `endeMitHemmung frei start monate`
  (`endeMitHemmung_nicht_frueher`). Annahme: die Lesart des Moduls `Fristen` (die Tage der tagungsfreien Zeit zählen nicht mit).
* **Das Modell hat eine Grenze, die das Gesetz nicht hat:** `zaehleBis` macht höchstens 800 Schritte, und jeder Schritt ist ein Tag,
  gezählt oder tagungsfrei. Schon bei einer Frist von 25 Monaten mit einer Pause von 61 Tagen kann die Grenze erreicht werden:
  `endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25` liefert den 20. August 2029, einen Tag mitten in der Sommerpause des Beispiels und zu früh
  (`deckel_mit_sommerpause`). Die Sätze `endeMitHemmung_nicht_frueher` und `ende_nie_in_der_pause` bleiben richtig, sie sagen es nur so:
  »nie in der Pause« gilt außerhalb der Grenze. Für die Fristen von sechs Monaten oder weniger, die das Modul `Fristen` in Beispielen
  rechnet, liegt die Grenze bei normalen Pausen weit entfernt (im Beispiel 6 Monate + 61 Tage ≈ 250 Schritte).
* **Die »höchstens zwei Tage« des Volksbegehrens stimmen in der Rechnung ohne § 107 für jedes Datum** (`zweistufig_hoechstens_zwei_tage`), nicht
  nur am 31. Jänner. Mit der Hemmung (Lesart des Moduls `Fristen`) kann die zweistufige Rechnung später enden als die Gesamtfrist
  (`zweistufig_gehemmt_spaeter`).

## Nicht modelliert

* Alles, was in `GOGNR/Fristen.lean` unter „Nicht modelliert“ steht (weitere Fristen des GOG-NR, § 43, § 44 Abs 3).
* Eine Aussage über die Sitzungsfrist des § 46 Abs 6 und 7 für alle Daten (`sitzungSpaetestens`) steht in `GOGNR/SitzungAllaussagen.lean`
  (Zählung der acht Werktage unter der Voraussetzung `Begrenzt`, Länge 10 bis 12 Kalendertage ohne Feiertage); das Modell fällt bei
  zehn aufeinanderfolgenden freien Tagen (den zehn Tagen nach dem Anfangstag) auf den nächsten Kalendertag zurück (`naechsterArbeitstag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 26, 33, 46, 107 GOG-NR (Ergänzung zu `GOGNR/Fristen.lean`; keine Rechtsprechung) | `endeMitHemmung_nicht_frueher`, `ende_nie_in_der_pause`, `vorberatung_erster_tag`, `berichtsverlangen_letzter_tag`, `wochenfrist_wochentag`, `zweistufig_hoechstens_zwei_tage`

namespace AustrianLawLean.GOGNR.FristenAllaussagen

open Grundlagen Fristen

/-! ## Hilfssätze zur Tageszählung -/

/-- Der Folgetag eines gültigen Datums ist gültig (Hilfssatz). -/
theorem folgetag_gueltig (d : Datum) (hd : d.gueltig = true) : (Datum.folgetag d).gueltig = true := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  have hp := Datum.tageImMonat_pos d.jahr d.monat h1 h2
  have hp1 := Datum.tageImMonat_pos (d.jahr + 1) 1 (by omega) (by omega)
  by_cases a : d.tag < Datum.tageImMonat d.jahr d.monat
  · simp only [Datum.folgetag, a, ↓reduceIte, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
    omega
  · by_cases b : d.monat < 12
    · have hp2 := Datum.tageImMonat_pos d.jahr (d.monat + 1) (by omega) (by omega)
      simp only [Datum.folgetag, a, b, ↓reduceIte, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
      refine ⟨⟨⟨by omega, by omega⟩, by omega⟩, ?_⟩
      omega
    · simp only [Datum.folgetag, a, b, ↓reduceIte, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
      omega

/-- Das Jahr des Folgetags ist nicht kleiner (Hilfssatz). -/
theorem folgetag_jahr (d : Datum) : d.jahr ≤ (Datum.folgetag d).jahr := by
  unfold Datum.folgetag
  split <;> try split
  all_goals simp

/-- Ein gültiges Datum ab 1600 (Hilfsbegriff für die Sätze unten). -/
def Brauchbar (d : Datum) : Prop := d.gueltig = true ∧ 1600 ≤ d.jahr

theorem brauchbar_folgetag (d : Datum) (h : Brauchbar d) : Brauchbar (Datum.folgetag d) :=
  ⟨folgetag_gueltig d h.1, Nat.le_trans h.2 (folgetag_jahr d)⟩

theorem brauchbar_plusMonate (d : Datum) (n : Nat) (h : Brauchbar d) : Brauchbar (Datum.plusMonate d n) := by
  refine ⟨(Datum.plusMonate_klemmt d n h.1).1, ?_⟩
  have := h.2
  simp only [Datum.plusMonate]
  omega

/-- Das Zählen (`zaehleBis`) bleibt bei gültigen Daten ab 1600 (Hilfssatz). -/
theorem zaehleBis_brauchbar (frei : Datum → Bool) (rest : Nat) (f : Nat) :
    ∀ d : Datum, Brauchbar d → Brauchbar (zaehleBis frei d rest f) := by
  induction f generalizing rest with
  | zero => intro d h; simpa [zaehleBis] using h
  | succ f ih =>
    intro d h
    simp only [zaehleBis]
    split
    · exact h
    · have h' := brauchbar_folgetag d h
      split
      · exact ih _ _ h'
      · exact ih _ _ h'

/-- Bei `rest = 0` ist das Ende der Anfang selbst, gleich wie viele Schritte erlaubt sind (Hilfssatz). -/
theorem zaehleBis_null (frei : Datum → Bool) (d : Datum) (f : Nat) : zaehleBis frei d 0 f = d := by
  cases f <;> simp [zaehleBis]

/-- **Ohne tagungsfreie Zeit zählt `zaehleBis` Tag für Tag:** Reicht die Zählgrenze (`rest ≤ f`), liegt das Ergebnis genau `rest`
    Tage nach dem Anfang. -/
theorem zaehleBis_ohne_pause (rest f : Nat) :
    ∀ d : Datum, Brauchbar d → rest ≤ f →
      Datum.toTag (zaehleBis (fun _ => false) d rest f) = Datum.toTag d + rest := by
  induction f generalizing rest with
  | zero => intro d _ h; simp [zaehleBis]; omega
  | succ f ih =>
    intro d hd h
    simp only [zaehleBis]
    by_cases hr : rest = 0
    · simp [hr]
    · have h1 := brauchbar_folgetag d hd
      have h2 := ih (rest - 1) _ h1 (by omega)
      have h3 := Datum.toTag_folgetag d hd.1 hd.2
      simp only [hr, ite_false, Bool.false_eq_true]
      omega

/-- **Hemmung verkürzt nie:** Mit beliebiger tagungsfreier Zeit `frei` liegt das Ergebnis mindestens `min rest f` Tage nach dem
    Anfang, also bei ausreichender Zählgrenze (`rest ≤ f`) mindestens `rest` Tage danach. -/
theorem zaehleBis_mindestens (frei : Datum → Bool) (rest f : Nat) :
    ∀ d : Datum, Brauchbar d → Datum.toTag d + min rest f ≤ Datum.toTag (zaehleBis frei d rest f) := by
  induction f generalizing rest with
  | zero => intro d _; simp [zaehleBis]
  | succ f ih =>
    intro d hd
    simp only [zaehleBis]
    by_cases hr : rest = 0
    · simp [hr]
    · have h1 := brauchbar_folgetag d hd
      have h3 := Datum.toTag_folgetag d hd.1 hd.2
      simp only [hr, ite_false]
      split
      · have := ih rest _ h1
        omega
      · have := ih (rest - 1) _ h1
        omega

/-- **Nur die Zählgrenze führt in die tagungsfreie Zeit:** Bleibt am Anfang etwas zu zählen (`0 < rest`) und ist das Ergebnis ein
    tagungsfreier Tag, dann sind alle `f` Schritte der Zählgrenze verbraucht (das Ergebnis liegt genau `f` Tage nach dem Anfang). -/
theorem zaehleBis_frei_nur_am_deckel (frei : Datum → Bool) (rest f : Nat) :
    ∀ d : Datum, Brauchbar d → 0 < rest → frei (zaehleBis frei d rest f) = true →
      Datum.toTag (zaehleBis frei d rest f) = Datum.toTag d + f := by
  induction f generalizing rest with
  | zero => intro d _ _ _; simp [zaehleBis]
  | succ f ih =>
    intro d hd hr hfr
    have h1 := brauchbar_folgetag d hd
    have h3 := Datum.toTag_folgetag d hd.1 hd.2
    have hr' : rest ≠ 0 := by omega
    simp only [zaehleBis, hr', ite_false] at hfr ⊢
    cases hfv : frei (Datum.folgetag d)
    · simp only [hfv, Bool.false_eq_true, ite_false] at hfr ⊢
      by_cases hr1 : rest - 1 = 0
      · rw [hr1, zaehleBis_null, hfv] at hfr
        exact absurd hfr (by decide)
      · have := ih (rest - 1) _ h1 (by omega) hfr
        omega
    · simp only [hfv, ite_true] at hfr ⊢
      have := ih rest _ h1 hr hfr
      omega

/-- `lt` ist bei gültigen Daten ab 1600 der Vergleich der Tageszahlen (Hilfssatz). -/
theorem lt_iff_toTag (a b : Datum) (ha : Brauchbar a) (hb : Brauchbar b) :
    Datum.lt a b = true ↔ Datum.toTag a < Datum.toTag b :=
  ⟨fun h => Datum.toTag_lt a b ha.1 hb.1 ha.2 h, fun h => Datum.lt_of_toTag_lt a b ha.1 hb.1 hb.2 h⟩

/-- `le` ist bei gültigen Daten ab 1600 der Vergleich der Tageszahlen (Hilfssatz). -/
theorem le_iff_toTag (a b : Datum) (ha : Brauchbar a) (hb : Brauchbar b) :
    Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  have h1 : Datum.le a b = true ↔ ¬ Datum.lt b a = true := by
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  rw [h1, lt_iff_toTag b a hb ha]
  omega

/-! ## Hemmung nach § 107 für alle Daten -/

/-- Für Fristen bis zu 25 Monaten liegt das rechnerische Ende höchstens 800 Tage nach dem Anfang, mindestens aber 28 Tage danach,
    wenn die Frist mindestens einen Monat beträgt (Hilfssatz aus `Datum.monate_laenge`; die Zählgrenze von `zaehleBis` ist 800). -/
theorem monate_tage_bis_25 (d : Datum) (n : Nat) (hd : Brauchbar d) (hn : n ≤ 25) :
    Datum.toTag d ≤ Datum.toTag (Datum.plusMonate d n) ∧
    Datum.toTag (Datum.plusMonate d n) - Datum.toTag d ≤ 800 ∧
    (1 ≤ n → 28 ≤ Datum.toTag (Datum.plusMonate d n) - Datum.toTag d) := by
  have h := Datum.monate_laenge d n hd.1 hd.2
  have ho : ∀ k, k ≤ 25 → Datum.monateObergrenze k ≤ 800 := by decide
  have hu : ∀ k, k ≤ 25 → 1 ≤ k → 28 ≤ Datum.monateUntergrenze k := by decide
  have := ho n hn
  refine ⟨by omega, by omega, fun h1 => ?_⟩
  have := hu n hn h1
  omega

/-- **Ohne tagungsfreie Zeit ist die gehemmte Frist die Monatsfrist:** Für jedes gültige Datum ab 1600 und jede Frist von
    höchstens 25 Monaten ist `endeMitHemmung (fun _ => false) start monate = Datum.plusMonate start monate`. -/
theorem endeMitHemmung_ohne_pause (start : Datum) (monate : Nat) (hs : Brauchbar start) (hm : monate ≤ 25) :
    endeMitHemmung (fun _ => false) start monate = Datum.plusMonate start monate := by
  obtain ⟨h1, h2, _⟩ := monate_tage_bis_25 start monate hs hm
  have hb := brauchbar_plusMonate start monate hs
  have hr := zaehleBis_brauchbar (fun _ => false)
    (Datum.toTag (Datum.plusMonate start monate) - Datum.toTag start) 800 start hs
  have ht := zaehleBis_ohne_pause (Datum.toTag (Datum.plusMonate start monate) - Datum.toTag start) 800 start hs h2
  unfold endeMitHemmung
  exact Datum.toTag_inj _ _ hr.1 hb.1 hr.2 hb.2 (by omega)

/-- **Die Hemmung verkürzt nie:** Für jede tagungsfreie Zeit `frei`, jedes gültige Datum ab 1600 und jede Frist von höchstens
    25 Monaten liegt das gehemmte Ende nicht vor dem rechnerischen Ende ohne Hemmung. -/
theorem endeMitHemmung_nicht_frueher (frei : Datum → Bool) (start : Datum) (monate : Nat) (hs : Brauchbar start)
    (hm : monate ≤ 25) :
    Datum.toTag (Datum.plusMonate start monate) ≤ Datum.toTag (endeMitHemmung frei start monate) := by
  obtain ⟨h1, h2, _⟩ := monate_tage_bis_25 start monate hs hm
  have := zaehleBis_mindestens frei (Datum.toTag (Datum.plusMonate start monate) - Datum.toTag start) 800 start hs
  unfold endeMitHemmung
  omega

/-- Ebenso für Fristen in Tagen bis zu 800 Tagen (`endeTageMitHemmung`, etwa die acht Wochen des § 26 Abs 7): nie vor dem Ende ohne Hemmung. -/
theorem endeTageMitHemmung_nicht_frueher (frei : Datum → Bool) (start : Datum) (tage : Nat) (hs : Brauchbar start)
    (ht : tage ≤ 800) :
    Datum.toTag start + tage ≤ Datum.toTag (endeTageMitHemmung frei start tage) := by
  have := zaehleBis_mindestens frei tage 800 start hs
  unfold endeTageMitHemmung
  omega

/-- **Das Ende einer gehemmten Frist liegt nie in der tagungsfreien Zeit** (Fristen in Tagen, mindestens ein Tag), außer die
    Zählgrenze von 800 Schritten (gezählte und tagungsfreie Tage zusammen) ist verbraucht. Dass ein Frist*ende* in der tagungsfreien Zeit läge, wäre für die Hemmung des § 107 ein
    Widerspruch: Die Tage der tagungsfreien Zeit zählen nicht mit. -/
theorem ende_nie_in_der_pause (frei : Datum → Bool) (start : Datum) (tage : Nat) (hs : Brauchbar start) (ht : 0 < tage)
    (hfrei : frei (endeTageMitHemmung frei start tage) = true) :
    Datum.toTag (endeTageMitHemmung frei start tage) = Datum.toTag start + 800 :=
  zaehleBis_frei_nur_am_deckel frei tage 800 start hs ht hfrei

/-- Dasselbe für Fristen in Monaten (1 bis 25): Ein Ende in der tagungsfreien Zeit gibt es nur an der Zählgrenze. -/
theorem ende_monate_nie_in_der_pause (frei : Datum → Bool) (start : Datum) (monate : Nat) (hs : Brauchbar start)
    (h1 : 1 ≤ monate) (hm : monate ≤ 25) (hfrei : frei (endeMitHemmung frei start monate) = true) :
    Datum.toTag (endeMitHemmung frei start monate) = Datum.toTag start + 800 := by
  obtain ⟨_, _, h3⟩ := monate_tage_bis_25 start monate hs hm
  have := h3 h1
  exact zaehleBis_frei_nur_am_deckel frei _ 800 start hs (by omega) hfrei

/-- **Die Grenze des Modells:** Ist jeder Tag tagungsfrei, bleibt `endeTageMitHemmung` nach 800 Schritten mitten in der tagungsfreien
    Zeit stehen (`ende_nie_in_der_pause` gilt nur außerhalb dieser Grenze). Aussage über das Modell, nicht über das Gesetz. -/
theorem deckel_beispiel :
    endeTageMitHemmung (fun _ => true) ⟨2027, 3, 1⟩ 5 = Datum.plusTage ⟨2027, 3, 1⟩ 800 ∧
    Datum.toTag (endeTageMitHemmung (fun _ => true) ⟨2027, 3, 1⟩ 5) = Datum.toTag ⟨2027, 3, 1⟩ + 800 := by
  constructor
  · decide +kernel
  · decide +kernel

/-- **Die Grenze liegt näher, als man denkt:** Mit der Sommerpause des Beispiels (61 Tage, Parameter) und 25 Monaten Frist ab 12. Juni
    2027 zählt `endeMitHemmung` 800 Schritte und liefert den 20. August 2029, einen Tag in der Pause, genau 800 Tage nach dem Anfang
    (`ende_monate_nie_in_der_pause` bleibt anwendbar und nennt als Ausnahme genau die erreichte Zählgrenze von 800 Schritten). Das Ergebnis ist zu
    früh: Die richtige Hemmung läge später. Aussage über das Modell. -/
theorem deckel_mit_sommerpause :
    endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25 = ⟨2029, 8, 20⟩ ∧
    sommerpause (endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25) = true ∧
    Datum.toTag (endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 25) = Datum.toTag ⟨2027, 6, 12⟩ + 800 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiele zu den Sätzen dieses Abschnitts (Daten aus `Fristen`): ohne Pause ist die Frist die Monatsfrist; mit der Sommerpause
    des Beispiels (Parameter) liegt das Ende nach dem rechnerischen Ende und selbst nicht in der Pause. -/
example :
    endeMitHemmung (fun _ => false) ⟨2027, 1, 10⟩ 6 = Datum.plusMonate ⟨2027, 1, 10⟩ 6 ∧
    Datum.toTag (Datum.plusMonate ⟨2027, 6, 12⟩ 6) < Datum.toTag (endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 6) ∧
    sommerpause (endeMitHemmung sommerpause ⟨2027, 6, 12⟩ 6) = false := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-! ## Verlangen nach § 26 Abs 7 und 8 für alle Daten -/

/-- **Der erste Tag, an dem nach § 26 Abs 7 verlangt werden kann,** ist für jede Zuweisung (gültiges Datum ab 1600) und jede
    tagungsfreie Zeit der Tag nach dem Ende der (gehemmten) Sechsmonatsfrist: Am Fristende selbst noch nicht, am Folgetag schon
    (jeweils ohne begonnene Vorberatung, `beginn = none`). Lesart des Moduls `Fristen` (der Tag der Zuweisung zählt nicht mit; das
    Fristende ist noch Teil der Frist). Das Fristende ist das von `endeMitHemmung`, also mit der Zählgrenze von 800 Schritten (bei so langen
    tagungsfreien Zeiten, dass sie erreicht wird, ist es zu früh: `deckel_mit_sommerpause`); ob an einem Tag der tagungsfreien Zeit selbst
    verlangt werden kann, sagt der Satz nicht. -/
theorem vorberatung_erster_tag (frei : Datum → Bool) (zuweisung : Datum) (hz : Brauchbar zuweisung) :
    vorberatungVerlangbar frei zuweisung (Datum.folgetag (endeMitHemmung frei zuweisung 6)) none = true ∧
    vorberatungVerlangbar frei zuweisung (endeMitHemmung frei zuweisung 6) none = false := by
  have he : Brauchbar (endeMitHemmung frei zuweisung 6) := zaehleBis_brauchbar frei _ 800 zuweisung hz
  have hf := brauchbar_folgetag _ he
  have ht := Datum.toTag_folgetag _ he.1 he.2
  unfold vorberatungVerlangbar
  simp only [Bool.and_true]
  constructor
  · exact (lt_iff_toTag _ _ he hf).2 (by omega)
  · cases h : Datum.lt (endeMitHemmung frei zuweisung 6) (endeMitHemmung frei zuweisung 6)
    · rfl
    · have := (lt_iff_toTag _ _ he he).1 h
      omega

/-- **Ab wann nach § 26 Abs 7 verlangt werden kann, für jeden Tag:** Ohne begonnene Vorberatung (`beginn = none`) kann an einem Tag
    `heute` (gültiges Datum ab 1600) genau dann verlangt werden, wenn er nach dem Ende der (gehemmten) Sechsmonatsfrist liegt. Mit
    `vorberatung_erster_tag` ist der Tag nach dem Fristende damit der erste Tag. -/
theorem vorberatung_verlangbar_gdw (frei : Datum → Bool) (zuweisung heute : Datum) (hz : Brauchbar zuweisung)
    (hh : Brauchbar heute) :
    vorberatungVerlangbar frei zuweisung heute none = true ↔
      Datum.toTag (endeMitHemmung frei zuweisung 6) < Datum.toTag heute := by
  have he : Brauchbar (endeMitHemmung frei zuweisung 6) := zaehleBis_brauchbar frei _ 800 zuweisung hz
  unfold vorberatungVerlangbar
  simp only [Bool.and_true]
  exact lt_iff_toTag _ _ he hh

/-- **Die Hemmung verschiebt das Verlangen nie nach vorn:** Kann mit tagungsfreier Zeit `frei` zu einem Tag `heute` verlangt werden
    (bei beliebigem Beginn der Vorberatung `beginn`, dessen Datum gültig ist), dann auch ohne tagungsfreie Zeit. -/
theorem verlangbar_mit_hemmung_ohne_hemmung (frei : Datum → Bool) (zuweisung heute : Datum) (beginn : Option Datum)
    (hz : Brauchbar zuweisung) (hh : Brauchbar heute) (hb : ∀ b, beginn = some b → Brauchbar b)
    (h : vorberatungVerlangbar frei zuweisung heute beginn = true) :
    vorberatungVerlangbar (fun _ => false) zuweisung heute beginn = true := by
  have hnf := endeMitHemmung_nicht_frueher frei zuweisung 6 hz (by omega)
  have ho := endeMitHemmung_ohne_pause zuweisung 6 hz (by omega)
  have hpb := brauchbar_plusMonate zuweisung 6 hz
  have he : Brauchbar (endeMitHemmung frei zuweisung 6) := zaehleBis_brauchbar frei _ 800 zuweisung hz
  unfold vorberatungVerlangbar at h ⊢
  rw [ho]
  simp only [Bool.and_eq_true] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨?_, ?_⟩
  · have := (lt_iff_toTag _ _ he hh).1 h1
    exact (lt_iff_toTag _ _ hpb hh).2 (by omega)
  · cases hbg : beginn with
    | none => rfl
    | some b =>
      rw [hbg] at h2
      have hb' := hb b hbg
      have := (lt_iff_toTag _ _ he hb').1 h2
      exact (lt_iff_toTag _ _ hpb hb').2 (by omega)

/-- **§ 26 Abs 8, Wahrheitstafel** (ausgewiesen: entfaltet die Definition): Das Verlangen ist genau dann zulässig, wenn es spätestens am Ende der sechs Monate überreicht ist (eine untere Grenze hat das Modell nicht, siehe `berichtsverlangen_frueher`), von
    mindestens fünf Abgeordneten unterstützt wird und kein Unterstützer schon zwei solche Verlangen im Jahr unterstützt hat. -/
theorem berichtsverlangen_gdw (zuweisung ueberreicht : Datum) (unterstuetzer hoechstBisher : Nat) :
    berichtsverlangenZulaessig zuweisung ueberreicht unterstuetzer hoechstBisher = true ↔
      Datum.le ueberreicht (Datum.plusMonate zuweisung 6) = true ∧ 5 ≤ unterstuetzer ∧ hoechstBisher < 2 := by
  simp [berichtsverlangenZulaessig, and_assoc]

/-- **Letzter rechtzeitiger Tag des Berichtsverlangens (§ 26 Abs 8) für jede Zuweisung:** Am Tag gleicher Benennung nach sechs
    Monaten (`Datum.plusMonate zuweisung 6`, mit Klemmregel) ist das Verlangen noch rechtzeitig, am Tag danach nicht mehr
    (bei fünf Unterstützern und ohne Mehrfachunterstützung). Lesart: Fristende ist noch Teil der Frist (siehe `Fristen`). -/
theorem berichtsverlangen_letzter_tag (zuweisung : Datum) (hz : Brauchbar zuweisung) :
    berichtsverlangenZulaessig zuweisung (Datum.plusMonate zuweisung 6) 5 0 = true ∧
    berichtsverlangenZulaessig zuweisung (Datum.folgetag (Datum.plusMonate zuweisung 6)) 5 0 = false := by
  have hb := brauchbar_plusMonate zuweisung 6 hz
  have hf := brauchbar_folgetag _ hb
  have ht := Datum.toTag_folgetag _ hb.1 hb.2
  constructor
  · rw [berichtsverlangen_gdw]
    exact ⟨(le_iff_toTag _ _ hb hb).2 (Nat.le_refl _), by omega, by omega⟩
  · cases h : berichtsverlangenZulaessig zuweisung (Datum.folgetag (Datum.plusMonate zuweisung 6)) 5 0
    · rfl
    · have := (berichtsverlangen_gdw _ _ _ _).1 h
      have := (le_iff_toTag _ _ hf hb).1 this.1
      omega

/-- **Früher überreichen schadet nie:** Ist ein Berichtsverlangen an einem Tag zulässig, dann auch an jedem früheren Tag
    (gültige Daten ab 1600), bei gleicher Zahl der Unterstützer. Grenze des Modells: `berichtsverlangenZulaessig` hat keine untere
    Grenze, auch Tage vor der Zuweisung gelten als rechtzeitig. Beispiel unten: am 29. Februar 2028 zulässig, also auch am 1. Februar 2028. -/
theorem berichtsverlangen_frueher (zuweisung u u' : Datum) (n h : Nat) (hz : Brauchbar zuweisung) (hu : Brauchbar u)
    (hu' : Brauchbar u') (hle : Datum.toTag u' ≤ Datum.toTag u)
    (hzl : berichtsverlangenZulaessig zuweisung u n h = true) :
    berichtsverlangenZulaessig zuweisung u' n h = true := by
  have hb := brauchbar_plusMonate zuweisung 6 hz
  rw [berichtsverlangen_gdw] at hzl ⊢
  obtain ⟨h1, h2, h3⟩ := hzl
  exact ⟨(le_iff_toTag _ _ hu' hb).2 (Nat.le_trans hle ((le_iff_toTag _ _ hu hb).1 h1)), h2, h3⟩

/-- Beispiele zu den Sätzen dieses Abschnitts: Zuweisung am 31. August 2027: sechs Monate enden am 29. Februar 2028 (Schaltjahr,
    Klemmregel), der erste Tag zum Verlangen nach § 26 Abs 7 ist ohne tagungsfreie Zeit der 1. März 2028, das Berichtsverlangen ist am
    29. Februar 2028 noch zulässig (und daher nach `berichtsverlangen_frueher` auch am 1. Februar 2028), am 1. März nicht. -/
example :
    berichtsverlangenZulaessig ⟨2027, 8, 31⟩ ⟨2028, 2, 1⟩ 5 0 = true ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ none = true ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ none = false ∧
    berichtsverlangenZulaessig ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ 5 0 = true ∧
    berichtsverlangenZulaessig ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ 5 0 = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-! ## Wochenfristen enden auf denselben Wochentag -/

/-- **Wochenfristen ohne Hemmung (§ 26 Abs 7, § 33 Abs 6, § 46 Abs 2):** Für jedes Datum liegt das Ende der acht Wochen nach der Übergabe
    (`vorberatungSpaetestens`) genau 56 Tage danach, das Ende der vier Wochen für die Beratung des Geschäftsordnungsausschusses
    (`beratungBeginnSpaetestens`) 28 Tage, das Ende der weiteren vier Wochen (`berichtUASpaetestens`) 56 Tage nach der Zuweisung und
    das Ende der zwei Wochen für die außerordentliche Tagung (`ausserordentlicheTagungSpaetestens`) 14 Tage danach; alle enden auf
    demselben Wochentag wie der Anfangstag (kalendarisch nur für gültige Daten ab 1600 sinnvoll, siehe `Datum.toTag_plusTage`). Das ist die Rechnung des Moduls `Fristen` (Wochen als Vielfache von sieben Tagen,
    Lesart), nicht eine Aussage des Gesetzes über Wochentage. Für die acht Wochen des § 26 Abs 7 gilt es nur ohne die Hemmung des § 107
    (`hemmung_wochentag_beispiel`); § 33 Abs 6 und § 46 Abs 2 nennt § 107 nicht. -/
theorem wochenfrist_wochentag (d : Datum) :
    (Datum.toTag (vorberatungSpaetestens d) = Datum.toTag d + 56 ∧
      Datum.wochentag (vorberatungSpaetestens d) = Datum.wochentag d) ∧
    (Datum.toTag (beratungBeginnSpaetestens d) = Datum.toTag d + 28 ∧
      Datum.wochentag (beratungBeginnSpaetestens d) = Datum.wochentag d) ∧
    (Datum.toTag (berichtUASpaetestens d) = Datum.toTag d + 56 ∧
      Datum.wochentag (berichtUASpaetestens d) = Datum.wochentag d) ∧
    (Datum.toTag (ausserordentlicheTagungSpaetestens d) = Datum.toTag d + 14 ∧
      Datum.wochentag (ausserordentlicheTagungSpaetestens d) = Datum.wochentag d) := by
  simp only [vorberatungSpaetestens, beratungBeginnSpaetestens, berichtUASpaetestens, ausserordentlicheTagungSpaetestens,
    Datum.toTag_plusTage, Datum.wochentag, true_and]
  omega

/-- Beispiel: Zuweisung an den Geschäftsordnungsausschuss am Donnerstag, 7. Oktober 2027 (Datum aus `untersuchungsausschuss_fristen`):
    Beratung bis Donnerstag, 4. November, Bericht bis Donnerstag, 2. Dezember 2027 (Wochentag 3 = Donnerstag). -/
example :
    Datum.wochentag ⟨2027, 10, 7⟩ = 3 ∧ Datum.wochentag (beratungBeginnSpaetestens ⟨2027, 10, 7⟩) = 3 ∧
    Datum.wochentag (berichtUASpaetestens ⟨2027, 10, 7⟩) = 3 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-! ## Volksbegehren: zweistufige Rechnung gegen fünf Monate -/

/-- Vier Monate später hat der Zielmonat höchstens zwei Tage mehr als der Ausgangsmonat (Hilfssatz: Februar 28 oder 29 gegen Juni 30;
    alle anderen Monate höchstens einen Tag mehr). -/
theorem tage_vier_monate_spaeter (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    Datum.tageImMonat (j + (m - 1 + 4) / 12) ((m - 1 + 4) % 12 + 1) ≤ Datum.tageImMonat j m + 2 := by
  have hm : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by omega
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Datum.tageImMonat] <;> (repeat' split) <;> omega

/-- **„Nach weiteren vier Monaten“ (§ 24 Abs 2 Satz 2), zweistufig gegen fünf Monate, für jedes Datum, ohne Hemmung nach § 107:** Die zweistufige Rechnung
    des Modells (`volksbegehrenBerichtSpaetestens`: ein Monat, dann vier weitere, jeweils mit Klemmregel) endet nie nach einer
    Gesamtfrist von fünf Monaten ab Zuweisung (`Datum.plusMonate zuweisung 5`) und höchstens zwei Tage vor ihr. Beide Rechnungen sind
    Lesarten (das Gesetz sagt nur „nach weiteren vier Monaten“). -/
theorem zweistufig_hoechstens_zwei_tage (zuweisung : Datum) (hz : Brauchbar zuweisung) :
    Datum.toTag (volksbegehrenBerichtSpaetestens zuweisung) ≤ Datum.toTag (Datum.plusMonate zuweisung 5) ∧
    Datum.toTag (Datum.plusMonate zuweisung 5) ≤ Datum.toTag (volksbegehrenBerichtSpaetestens zuweisung) + 2 := by
  have hg := hz.1
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  obtain ⟨⟨⟨hm1, hm2⟩, _⟩, _⟩ := hg
  have hd := tage_vier_monate_spaeter (zuweisung.jahr + (zuweisung.monat - 1 + 1) / 12)
    ((zuweisung.monat - 1 + 1) % 12 + 1) (by omega) (by omega)
  have ej : zuweisung.jahr + (zuweisung.monat - 1 + 1) / 12 +
      (((zuweisung.monat - 1 + 1) % 12 + 1) - 1 + 4) / 12 = zuweisung.jahr + (zuweisung.monat - 1 + 5) / 12 := by omega
  have em : (((zuweisung.monat - 1 + 1) % 12 + 1) - 1 + 4) % 12 + 1 = (zuweisung.monat - 1 + 5) % 12 + 1 := by omega
  rw [ej, em] at hd
  simp only [volksbegehrenBerichtSpaetestens, volksbegehrenBeginnSpaetestens, Datum.plusMonate, Datum.toTag]
  rw [ej, em]
  generalize Datum.tageImMonat (zuweisung.jahr + (zuweisung.monat - 1 + 5) / 12) ((zuweisung.monat - 1 + 5) % 12 + 1) = a at *
  generalize Datum.tageImMonat (zuweisung.jahr + (zuweisung.monat - 1 + 1) / 12) ((zuweisung.monat - 1 + 1) % 12 + 1) = b at *
  omega

/-- Beispiele zu `zweistufig_hoechstens_zwei_tage`: Zuweisung am 15. März 2027 (beide Rechnungen enden am 15. August 2027, Abstand 0),
    am 31. Jänner 2027 (28. Juni gegen 30. Juni 2027, Abstand 2) und am 29. Jänner 2028 (Schaltjahr: 29. Juni gegen 29. Juni, Abstand 0;
    nach dem Februar 2028 mit 29 Tagen klemmt der 29. Jänner nicht). -/
example :
    Datum.toTag (Datum.plusMonate ⟨2027, 3, 15⟩ 5) = Datum.toTag (volksbegehrenBerichtSpaetestens ⟨2027, 3, 15⟩) ∧
    Datum.toTag (Datum.plusMonate ⟨2027, 1, 31⟩ 5) = Datum.toTag (volksbegehrenBerichtSpaetestens ⟨2027, 1, 31⟩) + 2 ∧
    Datum.toTag (Datum.plusMonate ⟨2028, 1, 29⟩ 5) = Datum.toTag (volksbegehrenBerichtSpaetestens ⟨2028, 1, 29⟩) := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel zu `endeTageMitHemmung_nicht_frueher`: die acht Wochen (56 Tage) ab 20. Juli 2027 enden mit der Sommerpause des Beispiels
    nicht vor dem 14. September 2027 (Ende ohne Hemmung), tatsächlich am 9. November 2027. -/
example :
    Datum.toTag (Datum.plusTage ⟨2027, 7, 20⟩ 56) ≤ Datum.toTag (vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 20⟩) ∧
    vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 20⟩ = ⟨2027, 11, 9⟩ := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

/-- **Grenze der Wochentags-Aussage:** Mit der Hemmung des § 107 (Lesart, Sommerpause des Beispiels als Parameter) endet die Frist von
    acht Wochen nicht auf dem Wochentag der Übergabe: Übergabe am Samstag, 10. Juli 2027, Ende am Donnerstag, 4. November 2027
    (Wochentag 3), ohne Hemmung am Samstag, 4. September 2027 (Wochentag 5). -/
theorem hemmung_wochentag_beispiel :
    Datum.wochentag ⟨2027, 7, 10⟩ = 5 ∧
    Datum.wochentag (vorberatungSpaetestens ⟨2027, 7, 10⟩) = 5 ∧
    vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 10⟩ = ⟨2027, 11, 4⟩ ∧
    Datum.wochentag (vorberatungSpaetestensGehemmt sommerpause ⟨2027, 7, 10⟩) = 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- **Grenze der Zwei-Tage-Aussage:** Mit der Hemmung des § 107 (Lesart, Sommerpause des Beispiels als Parameter) endet die zweistufige
    Rechnung bei Zuweisung am 10. Juli 2027 am 10. Februar 2028, eine Gesamtfrist von fünf Monaten (ebenso gehemmt) am 9. Februar 2028:
    einen Tag früher. `zweistufig_hoechstens_zwei_tage` gilt nur für die Rechnung ohne Hemmung. -/
theorem zweistufig_gehemmt_spaeter :
    volksbegehrenBerichtGehemmt sommerpause ⟨2027, 7, 10⟩ = ⟨2028, 2, 10⟩ ∧
    endeMitHemmung sommerpause ⟨2027, 7, 10⟩ 5 = ⟨2028, 2, 9⟩ := by
  constructor <;> decide +kernel

/-- Beispiel zu `verlangbar_mit_hemmung_ohne_hemmung` und `vorberatung_verlangbar_gdw`: Zuweisung am 12. Juni 2027; mit der Sommerpause
    des Beispiels (Parameter) endet die Sechsmonatsfrist am 11. Februar 2028, am 12. Februar 2028 kann verlangt werden, und ohne
    tagungsfreie Zeit (Fristende 12. Dezember 2027) ebenso. -/
example :
    vorberatungVerlangbar sommerpause ⟨2027, 6, 12⟩ ⟨2028, 2, 12⟩ none = true ∧
    vorberatungVerlangbar sommerpause ⟨2027, 6, 12⟩ ⟨2028, 2, 11⟩ none = false ∧
    vorberatungVerlangbar (fun _ => false) ⟨2027, 6, 12⟩ ⟨2028, 2, 12⟩ none = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.GOGNR.FristenAllaussagen
