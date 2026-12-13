import AustrianLawLean.GmbHG.Gruendung

/-!
# GmbH gründen: Aussagen für alle Verträge (§§ 4, 6, 6a, 10 GmbHG)

Ergänzt `GmbHG.Gruendung`. Dort stehen Einzelbeispiele und ein Satz zur Einzahlung (`viertel_und_fuenftausend`); hier stehen
Aussagen, die für **jeden** Vertrag, jede Einlage und jeden Betrag gelten. Der Gesetzestext und seine Fassung (RIS, 4. Dezember
2026, GmbHG § 6 `NOR40258368`, § 6a `NOR40098230`, § 10 `NOR40258370`) stehen im Kopf von `GmbHG.Gruendung`; dieses Modul
fügt keine Bestimmung hinzu und ändert keine Definition.

## Rechtsprechung

Keine eigene; die Aussagen folgen aus den Definitionen von `GmbHG.Gruendung` und sind **Rechnung im Modell**, keine Rechtsprechungssätze.

## Befunde

* **Mängelfrei heißt: alle Bedingungen zugleich (`maengel_nil_iff`).** Die Prüfung `Gruendung.maengel` liefert genau dann keinen Mangel,
  wenn Firma, Sitz und Gegenstand bestimmt sind, die Angabe des Stammkapitals mindestens 10 000 Euro beträgt und der Summe der Einlagen
  entspricht, mindestens eine Einlage besteht, jede Stammeinlage den Mindestbetrag erreicht, der Baranteil (§ 6a Abs 1), die
  Einzahlung (§ 10 Abs 1) und die Form stimmen. Das ist eine Lesart der Mängelliste des Modells (Lesart der Verfasser des Moduls: die Liste ist
  vollständig im Sinn der Bedingungen, das Gesetz nennt keine Liste).
* **Aus einem tauglichen Vertrag folgt (ohne Ausnahme des § 6a Abs 2 bis 4) (`tauglich_folgerungen`):** Stammkapital mindestens 10 000
  Euro, mindestens 5 000 Euro bar zu leisten, mindestens 5 000 Euro eingezahlt, und höchstens `Stammkapital / 70 Euro` Gesellschafter (bei
  10 000 Euro Stammkapital höchstens 142).
* **Wer mehr einzahlt, verschlechtert nichts (`einzahlung_einlage_mono`)** und **ein niedrigerer Mindestbetrag macht die Einzahlungsregel nicht
  strenger (`einzahlung_einlage_antitone`)**.
* **Einzelgründerin, genau (`einzahlung_einzeln_genau`):** Bei einer einzigen Bareinlage `B` (mindestens 70 Euro) genügt die Einzahlung `x` genau dann, wenn
  `x ≥ 5 000 Euro` und `4 x ≥ B` (das Modell kennt keine Obergrenze `x ≤ B`). Bis `B = 20 000 Euro` entscheidet allein die 5-000-Euro-Grenze, ab 20 000 Euro das Viertel
  (`einzahlung_einzeln_schwelle`): Das ist die Aussage, die der Befund von `viertel_und_fuenftausend` nannte, jetzt als Äquivalenz.
* **GmbH-tauglich ist auch mit dem Mindestbetrag der FlexKapG tauglich (`tauglich_antitone`):** Nur für die Prüfung `maengel` mit kleinerem
  Mindestbetrag (1 Euro statt 70 Euro, § 3 und § 5 FlexKapGG): Was mit 70 Euro mängelfrei ist, ist es auch mit 1 Euro. Die übrigen Unterschiede der
  FlexKapG (Anwaltsurkunde, § 12 FlexKapGG) sind in `maengel` nicht Teil dieses Satzes.

## Nicht modelliert

Wie in `GmbHG.Gruendung`: die Ausnahmen des § 6a Abs 2 bis 4 (die Sätze gelten für `ausnahme6a = false`), Sacheinlagen im Einzelnen, § 9 und § 10 Abs 2 bis 6.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GmbHG.Gruendung

/-! ## Mängelfreiheit als Konjunktion -/

/-- **Satz (Mängelfreiheit):** `maengel m v` ist genau dann leer, wenn alle Bedingungen der §§ 4, 6, 6a, 10 zugleich erfüllt sind. Das ist
    eine Aussage über die Mängelliste des Modells (Lesart), keine über das Gesetz. -/
theorem maengel_nil_iff (m : Nat) (v : Vertrag) :
    maengel m v = [] ↔
      (v.firma = true ∧ v.sitz = true ∧ v.gegenstand = true ∧
        ∃ k, v.stammkapitalAngabe = some k ∧ mindestStammkapital ≤ k ∧ k = stammkapital v.einlagen) ∧
      v.einlagen.isEmpty = false ∧ stammeinlagenOk m v.einlagen = true ∧
      barAnteilOk v.ausnahme6a v.einlagen = true ∧ einzahlungOk m v.ausnahme6a v.einlagen = true ∧
      formOk v = true := by
  unfold maengel
  simp only [List.append_eq_nil_iff, ite_eq_left_iff, reduceCtorEq, imp_false, Classical.not_not]
  cases h : v.stammkapitalAngabe with
  | none => simp
  | some k =>
    simp only [List.append_eq_nil_iff, ite_eq_left_iff, imp_false, Classical.not_not,
      Option.some.injEq, exists_eq_left', List.cons_ne_nil, List.isEmpty_iff]
    cases hi : v.einlagen.isEmpty <;> simp_all [and_assoc]

/-! ## Folgerungen aus einem tauglichen Vertrag -/

/-- Hilfssatz: Erreicht jede Einlage den Betrag `m`, so ist die Summe mindestens `m` mal die Zahl der Einlagen. -/
theorem summe_stammeinlage_ge (m : Nat) :
    ∀ es : List Einlage, stammeinlagenOk m es = true → m * es.length ≤ stammkapital es
  | [], _ => by simp [stammkapital, summe]
  | e :: es, h => by
    simp only [stammeinlagenOk, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have h2 := summe_stammeinlage_ge m es (by simpa [stammeinlagenOk] using h.2)
    simp only [stammkapital, summe, List.length_cons, Einlage.stammeinlage] at h2 ⊢
    have := h.1
    simp only [Einlage.stammeinlage] at this
    rw [Nat.mul_add, Nat.mul_one]
    omega

/-- **Satz (Folgerungen aus einem tauglichen Vertrag), ohne Ausnahme des § 6a Abs 2 bis 4:** Ist ein Vertrag mängelfrei, so beträgt das
    Stammkapital mindestens 10 000 Euro, die Bareinlagen mindestens 5 000 Euro, die Einzahlung mindestens 5 000 Euro, und die Zahl der
    Gesellschafter mal der Mindestbetrag überschreitet das Stammkapital nicht (bei 70 Euro also höchstens `Stammkapital / 70` Gesellschafter). -/
theorem tauglich_folgerungen (m : Nat) (v : Vertrag) (h : maengel m v = []) (ha : v.ausnahme6a = false) :
    mindestStammkapital ≤ stammkapital v.einlagen ∧
    mindestStammkapital ≤ 2 * summe Einlage.bar v.einlagen ∧
    mindestEinzahlungGesamt ≤ summe Einlage.eingezahlt v.einlagen ∧
    m * v.einlagen.length ≤ stammkapital v.einlagen := by
  obtain ⟨⟨_, _, _, k, _, hk1, hk2⟩, _, ho, hb, hz, _⟩ := (maengel_nil_iff m v).1 h
  refine ⟨by omega, ?_, ?_, summe_stammeinlage_ge m _ ho⟩
  · simp only [barAnteilOk, ha, Bool.false_or, decide_eq_true_eq] at hb
    omega
  · have := (viertel_und_fuenftausend m v.einlagen (by simpa [ha] using hz)).1
    exact this

/-- Beispiel zu `tauglich_folgerungen`: Der Beispielvertrag (zwei Einlagen zu je 5 000 Euro, je 2 500 Euro eingezahlt) hat 10 000 Euro Stammkapital, 10 000 Euro
    Bareinlagen, 5 000 Euro eingezahlt, und `70 Euro · 2 ≤ 10 000 Euro`. -/
example : stammkapital beispielVertrag.einlagen = 1000000 ∧ summe Einlage.bar beispielVertrag.einlagen = 1000000 ∧
    summe Einlage.eingezahlt beispielVertrag.einlagen = 500000 ∧ mindestStammeinlage * beispielVertrag.einlagen.length ≤ 1000000 := by
  decide

/-! ## Einzahlung: Monotonie und genaue Grenze -/

/-- **Satz (mehr einzahlen schadet nie):** Erfüllt eine Einlage § 10 Abs 1 mit dem Betrag `x`, so auch mit jedem größeren Betrag `x'`. -/
theorem einzahlung_einlage_mono (m b s : Nat) (sb : Bool) (x x' : Nat) (hx : x ≤ x')
    (h : einzahlungEinlageOk m { bar := b, sach := s, eingezahlt := x, sachBewirkt := sb } = true) :
    einzahlungEinlageOk m { bar := b, sach := s, eingezahlt := x', sachBewirkt := sb } = true := by
  simp only [einzahlungEinlageOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  by_cases h0 : b = 0
  · simp [h0]
  · by_cases hm : b < m
    · simp only [h0, hm, ite_true, ite_false, decide_eq_true_eq] at h ⊢
      omega
    · simp only [h0, hm, ite_false, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
      omega

/-- **Satz (niedrigerer Mindestbetrag, nicht strenger):** Erfüllt eine Einlage § 10 Abs 1 mit dem Mindestbetrag `m'`, so auch mit jedem
    kleineren Mindestbetrag `m ≤ m'`. -/
theorem einzahlung_einlage_antitone (m m' : Nat) (e : Einlage) (hm : m ≤ m')
    (h : einzahlungEinlageOk m' e = true) : einzahlungEinlageOk m e = true := by
  simp only [einzahlungEinlageOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  by_cases h0 : e.bar = 0
  · simp [h0]
  · by_cases hm' : e.bar < m'
    · by_cases hm2 : e.bar < m
      · simp only [h0, hm', hm2, ite_true, ite_false, decide_eq_true_eq] at h ⊢
        exact h.1
      · simp only [h0, hm', hm2, ite_true, ite_false, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
        omega
    · have hm2 : ¬ e.bar < m := by omega
      simp only [h0, hm', hm2, ite_false, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
      omega

/-- **Satz (Einzelgründerin, genau):** Hat die einzige Einlage eine Bareinlage `B` von mindestens dem Mindestbetrag `m` (und mehr als null),
    so erfüllt die Einzahlung `x` § 10 Abs 1 (ohne Ausnahme) genau dann, wenn `x` mindestens `m` und 5 000 Euro (500 000 Cent)
    beträgt und `B ≤ 4 x` gilt. **Annahme des Modells:** `einzahlungOk` prüft keine Obergrenze `x ≤ B` (eine Einzahlung über den Nennbetrag der Einlage
    hinaus wird nicht ausgeschlossen); der Satz sagt daher nichts darüber, ob solche Beträge als Einzahlung auf die Stammeinlage zählen. -/
theorem einzahlung_einzeln_genau (m B x : Nat) (hB : m ≤ B) (hpos : 0 < B) :
    einzahlungOk m false [bareinlage B x] = true ↔ B ≤ 4 * x ∧ m ≤ x ∧ mindestEinzahlungGesamt ≤ x := by
  have hB' : ¬ B < m ∧ B ≠ 0 := ⟨by omega, by omega⟩
  simp [einzahlungOk, einzahlungEinlageOk, einzahlungGesamtOk, bareinlage, summe, hB'.1, hB'.2, mindestEinzahlungGesamt]
  by_cases h : 500000 ≤ x <;> simp [h]

/-- **Satz (die 5-000-Euro-Grenze und das Viertel):** Bei einer einzigen Bareinlage `B` von mindestens 70 Euro gilt: Bis `B = 20 000 Euro`
    entscheidet allein die Einzahlung von 5 000 Euro, ab `B = 20 000 Euro` allein das Viertel von `B` (jeweils im Modell ohne Obergrenze `x ≤ B`, siehe `einzahlung_einzeln_genau`). -/
theorem einzahlung_einzeln_schwelle (B x : Nat) (hB : mindestStammeinlage ≤ B) :
    (B ≤ 2000000 → (einzahlungOk mindestStammeinlage false [bareinlage B x] = true ↔ 500000 ≤ x)) ∧
    (2000000 ≤ B → (einzahlungOk mindestStammeinlage false [bareinlage B x] = true ↔ B ≤ 4 * x)) := by
  have hp : 0 < B := by simp only [mindestStammeinlage] at hB; omega
  have h := einzahlung_einzeln_genau mindestStammeinlage B x hB hp
  simp only [mindestStammeinlage, mindestEinzahlungGesamt] at h ⊢
  exact ⟨fun h1 => by rw [h]; omega, fun h1 => by rw [h]; omega⟩

/-- Beispiel zu `einzahlung_einzeln_schwelle`: Bei 20 000 Euro Bareinlage sind 5 000 Euro eingezahlt genug (genau ein Viertel), 4 999,99 Euro nicht;
    bei 20 000,01 Euro Bareinlage (2 000 001 Cent) reichen 5 000 Euro nicht mehr (das Viertel, 5 000,0025 Euro, ist im Modell auf den Cent aufgerundet:
    5 000,01 Euro), 5 000,01 Euro ja. -/
example :
    einzahlungOk mindestStammeinlage false [bareinlage 2000000 500000] = true ∧
    einzahlungOk mindestStammeinlage false [bareinlage 2000000 499999] = false ∧
    einzahlungOk mindestStammeinlage false [bareinlage 2000001 500000] = false ∧
    einzahlungOk mindestStammeinlage false [bareinlage 2000001 500001] = true := by
  decide

/-! ## Mindestbetrag der FlexKapG -/

/-- Hilfssatz: Eine Liste von Einlagen, die § 10 Abs 1 mit `m'` erfüllt, erfüllt ihn mit jedem kleineren `m`. -/
theorem einzahlung_ok_antitone (m m' : Nat) (hm : m ≤ m') (ausnahme : Bool) (es : List Einlage)
    (h : einzahlungOk m' ausnahme es = true) : einzahlungOk m ausnahme es = true := by
  simp only [einzahlungOk, Bool.and_eq_true, List.all_eq_true] at h ⊢
  exact ⟨fun e he => einzahlung_einlage_antitone m m' e hm (h.1 e he), h.2⟩

/-- **Satz (kleinerer Mindestbetrag):** Ist ein Vertrag nach `maengel` mit dem Mindestbetrag `m'` (etwa 70 Euro der GmbH) mängelfrei, so auch mit
    jedem kleineren Mindestbetrag `m ≤ m'` (etwa 1 Euro der FlexKapG, § 3 und § 5 FlexKapGG). Aussage über die Prüfung `maengel` allein, nicht über
    die FlexKapG insgesamt. -/
theorem tauglich_antitone (m m' : Nat) (hm : m ≤ m') (v : Vertrag) (h : maengel m' v = []) : maengel m v = [] := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := (maengel_nil_iff m' v).1 h
  refine (maengel_nil_iff m v).2 ⟨h1, h2, ?_, h4, einzahlung_ok_antitone m m' hm _ _ h5, h6⟩
  simp only [stammeinlagenOk, List.all_eq_true, decide_eq_true_eq] at h3 ⊢
  intro e he
  have := h3 e he
  omega

/-- Der Beispielvertrag mit einer Stammeinlage von 50 Euro (5 000 Cent) neben einer von 9 950 Euro. -/
def vertragKleineEinlage : Vertrag :=
  { beispielVertrag with
    einlagen := [bareinlage 5000 5000, bareinlage 995000 500000], stammkapitalAngabe := some 1000000 }

/-- Beispiel zu `tauglich_antitone`: Der Beispielvertrag ist mit 70 Euro mängelfrei und daher auch mit 1 Euro (100 Cent); die Umkehrung gilt nicht: Mit einer
    Stammeinlage von 50 Euro ist der Vertrag nur mit dem Mindestbetrag 1 Euro mängelfrei. -/
example :
    maengel mindestStammeinlage beispielVertrag = [] ∧ maengel 100 beispielVertrag = [] ∧
    maengel 100 vertragKleineEinlage = [] ∧ maengel mindestStammeinlage vertragKleineEinlage ≠ [] := by
  decide

end AustrianLawLean.GmbHG.Gruendung
