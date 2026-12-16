import AustrianLawLean.TEG.Verschollenheit

/-!
# Todeserklärung: Fristsätze über alle Daten (§§ 3 bis 7 TEG)

Fassung: Todeserklärungsgesetz 1950, Gesetzesnummer 10001905, RIS, geltende Fassung laut Grundmodul (12. Dezember 2026), CC BY 4.0
(unverändert seit 27. Jänner 1951). Wortlaut und Dokumentnummern (`NOR12025192` bis `NOR12025196`) stehen im Kopf
von `TEG/Verschollenheit.lean`; dieses Modul ändert dort nichts, es beweist nur mehr über die dort definierten Fristen.

Das Grundmodul prüft die Fristen an einzelnen Tagen (beidseitig) und beweist, dass eine einmal verstrichene Frist
verstrichen bleibt. Hier stehen Aussagen über die Rechnung des Grundmoduls (Lesarten dort), jeweils mit den
Voraussetzungen, die der Satz trägt:

* **§ 3 Abs 1 und 2** (`frist3_iff`, für jedes `Datum`, ohne Gültigkeitsvoraussetzung): Die Frist ist genau dann
  abgelaufen, wenn das Kalenderjahr des Tags nach dem Jahr der letzten Nachricht plus fünf oder zehn Jahre liegt und
  nach dem Jahr des 25. Geburtstags. Daraus folgt: nie im sechsten Jahr nach der letzten Nachricht oder davor
  (`frist3_nie_vor_sechs_jahren`), nie im Jahr `geburt.jahr + 25` oder davor (`frist3_nie_im_jahr_des_25_geburtstags`),
  und sicher abgelaufen ab dem elften Jahr nach der letzten Nachricht, sobald die Sperre des Abs 2 vorbei ist
  (`frist3_spaetestens_nach_elf_jahren`). Lesarten des Grundmoduls: Ablauf des 31. Dezember als Fristende, der 80. und
  der 25. Geburtstag mit dem Anfang des Geburtstags, das Jahr des 25. Geburtstags ist `geburt.jahr + 25`.
* **§ 4** (`frist4_abs2_nie_spaeter`, braucht ein gültiges Vermisstendatum): Der Rechenwert der Jahresfrist ab dem
  Vermisstwerden (Abs 2) ist nie später als der ab dem Ende des Jahres der Beendigung (Abs 1), wenn der Verschollene
  nicht nach dem Jahr der Beendigung vermisst wurde. Abs 2 gilt nur bei Umständen, die eine hohe Wahrscheinlichkeit des
  Todes begründen (Wertung im Grundmodul); der Satz sagt nichts darüber, ob sie vorliegen. Dass die frühere der beiden
  Fristen genüge, ist die Lesart des Grundmoduls.
* **§§ 4 Abs 2, 5, 6, 7** (`monateSeit_mono_monate`, `fristenfolge`, `monateSeit_laenge`; gültige Daten ab 2000):
  Für denselben Ereignistag endet eine Frist von mehr Monaten nicht früher: zwölf Monate sind mindestens so streng wie
  sechs und diese wie drei. Das vergleicht Rechenwerte, nicht die Tatbestände der §§ 5 bis 7 (verschiedene Ereignisse,
  teils ausgeschlossen). Dazu der Tag, ab dem die Frist verstrichen ist, gemessen am Ereignistag: bei drei Monaten nie
  vor dem 90. und sicher ab dem 93. Tag, bei sechs Monaten nie vor dem 182. und sicher ab dem 185., bei zwölf nie vor
  dem 366. und sicher ab dem 367. (die Frist selbst dauert 89 bis 92, 181 bis 184, 365 oder 366 Tage, `monate_laenge`
  in `Grundlagen/Datum.lean`; verstrichen ist sie einen Tag später).
* **§ 5 Abs 2** (`frist5_kuerzerer_vorlauf`; gültiges Datum ab 2000): Ein vom Gericht verkürzter Vorlauf (drei bis zwölf
  Monate) lässt die Frist nie später enden als ein längerer, auch als der volle von zwölf Monaten.

## Nicht modelliert

* Alles, was im Grundmodul „Nicht modelliert“ steht (Verschollenheit nach § 1, Umstände der §§ 4 bis 7, Verfahren).
* Die Auswahl des Vorlaufs durch das Gericht (Ermessen): `frist5_kuerzerer_vorlauf` sagt nur, wie sich jede Wahl
  auswirkt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.VerschollenheitAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.TEG.Verschollenheit

/-! ## § 3: Jahresrechnung für alle Eingaben -/

/-- **Satz (§ 3 Abs 1 und 2, genau):** Die Todeserklärung nach § 3 ist am Tag `tag` genau dann zeitlich zulässig (Lesarten des Grundmoduls, siehe Kopf), wenn
    das Jahr des Tags nach dem Jahr des letzten Lebenszeichens plus fünf bzw. zehn Jahre liegt und nach dem Jahr des
    25. Geburtstags. Für jede Geburt, jedes Jahr der letzten Nachricht und jeden Tag. -/
theorem frist3_iff (geburt : Datum) (y : Nat) (tag : Datum) :
    frist3 geburt y tag = true ↔
      y + fristJahre3 geburt tag < tag.jahr ∧ geburt.jahr + 25 < tag.jahr := by
  simp only [frist3, jahreSeitJahresende, sperre25Vorbei, geburtstag, Bool.and_eq_true]
  exact and_congr (decide_eq_true_iff) (decide_eq_true_iff)

/-- **Satz (§ 3 Abs 1, nie vor dem sechsten Jahr):** Liegt der Tag höchstens fünf Jahre nach dem Jahr der letzten
    Nachricht (oder im selben Jahr), ist die Frist nie abgelaufen, auch nicht für einen Verschollenen über 80. Für jede
    Geburt (Beispiel für über 80: `frist3_nie_vor_sechs_jahren_ueber_achtzig`). -/
theorem frist3_nie_vor_sechs_jahren (geburt : Datum) (y : Nat) (tag : Datum) (h : tag.jahr ≤ y + 5) :
    frist3 geburt y tag = false := by
  cases hf : frist3 geburt y tag
  · rfl
  · have := (frist3_iff geburt y tag).1 hf
    unfold fristJahre3 at this
    split at this <;> omega

/-- Geburt 1. 3. 1940, letzte Nachricht 2018: Am 31. 12. 2023 (fünf Jahre danach, Verschollener über 80) nie, am 1. 1. 2024 ja. -/
theorem frist3_nie_vor_sechs_jahren_ueber_achtzig :
    frist3 ⟨1940, 3, 1⟩ 2018 ⟨2023, 12, 31⟩ = false ∧ frist3 ⟨1940, 3, 1⟩ 2018 ⟨2024, 1, 1⟩ = true :=
  ⟨frist3_nie_vor_sechs_jahren _ _ _ (by decide), by decide⟩

/-- **Satz (§ 3 Abs 2, nie im Jahr des 25. Geburtstags):** Liegt der Tag im Jahr des 25. Geburtstags oder davor, ist
    die Frist nie abgelaufen, wie lange die letzte Nachricht auch zurückliegt. Das Jahr des Geburtstags ist hier
    `geburt.jahr + 25` (`geburtstag geburt 25`, Lesart des Grundmoduls). -/
theorem frist3_nie_im_jahr_des_25_geburtstags (geburt : Datum) (y : Nat) (tag : Datum)
    (h : tag.jahr ≤ geburt.jahr + 25) : frist3 geburt y tag = false := by
  cases hf : frist3 geburt y tag
  · rfl
  · have := (frist3_iff geburt y tag).1 hf
    omega

/-- **Satz (§ 3 Abs 1, spätestens nach elf Jahren):** Liegt der Tag mindestens elf Jahre nach dem Jahr der letzten
    Nachricht und nach dem Jahr des 25. Geburtstags, ist die Frist abgelaufen, für jede Geburt (die Zehn-Jahres-Frist
    ist die längere). -/
theorem frist3_spaetestens_nach_elf_jahren (geburt : Datum) (y : Nat) (tag : Datum)
    (h1 : y + 11 ≤ tag.jahr) (h2 : geburt.jahr + 25 < tag.jahr) : frist3 geburt y tag = true := by
  rw [frist3_iff]
  unfold fristJahre3
  split <;> omega

/-- Beispiele zu den drei Sätzen: Letzte Nachricht 2010, Geburt 12. 3. 1990. Im Jahr 2015 (fünf Jahre danach) nie, ab
    2021 sicher; ein Kind, geboren 2008, im Jahr seines 25. Geburtstags (2033) nie. -/
example :
    frist3 ⟨1990, 3, 12⟩ 2010 ⟨2015, 12, 31⟩ = false ∧ frist3 ⟨1990, 3, 12⟩ 2010 ⟨2021, 1, 1⟩ = true ∧
    frist3 ⟨2008, 6, 1⟩ 2009 ⟨2033, 12, 31⟩ = false ∧ frist3 ⟨2008, 6, 1⟩ 2009 ⟨2034, 1, 1⟩ = true :=
  ⟨frist3_nie_vor_sechs_jahren _ _ _ (by decide), frist3_spaetestens_nach_elf_jahren _ _ _ (by decide) (by decide),
    frist3_nie_im_jahr_des_25_geburtstags _ _ _ (by decide), by decide⟩

/-! ## § 4: Abs 2 nie später als Abs 1 -/

/-- **Satz (§ 4 Abs 2 gegen Abs 1):** Wurde der Verschollene während des Krieges vermisst (das Jahr des Vermisstwerdens
    liegt nicht nach dem Jahr der Beendigung), ist die Jahresfrist des Abs 2 an jedem Tag abgelaufen, an dem die des
    Abs 1 abgelaufen ist. Für jedes Ende, jeden Tag und jeden gültigen Vermisstentag (`hg`). Es ist ein Satz über die
    beiden Rechenwerte: Abs 2 gilt nur bei Umständen, die eine hohe Wahrscheinlichkeit des Todes begründen (Wertung im
    Grundmodul). Gilt Abs 2, genügt nach der Lesart des Grundmoduls („Nicht modelliert“: die frühere der beiden) seine
    Frist. Ohne `hv` stimmt der Satz nicht (`frist4_abs2_ohne_hv`). -/
theorem frist4_abs2_nie_spaeter (k : Krieg) (e : Nat) (he : k.endeJahr = some e) (hg : k.vermisstAm.gueltig = true) (hv : k.vermisstAm.jahr ≤ e)
    (tag : Datum) (h : frist4Abs1 k tag = true) : frist4Abs2 k tag = true := by
  simp only [frist4Abs1, he, jahreSeitJahresende, decide_eq_true_eq] at h
  simp only [frist4Abs2, monateSeit, plusMonate, lt, Bool.or_eq_true, Bool.and_eq_true]
  left
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have hj : (plusMonate k.vermisstAm 12).jahr = k.vermisstAm.jahr + 1 := by simp only [plusMonate]; omega
  exact decide_eq_true (by omega)

/-- Ohne die Voraussetzung `hv` gilt der Satz nicht: Krieg beendet 2025, vermisst erst 2026: am 1. 1. 2027 ist die Frist
    des Abs 1 abgelaufen, die des Abs 2 (bis 3. 5. 2027) nicht. -/
theorem frist4_abs2_ohne_hv :
    frist4Abs1 ⟨some 2025, ⟨2026, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true ∧ frist4Abs2 ⟨some 2025, ⟨2026, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = false := by
  decide

/-- Beispiele: Krieg beendet 2025, vermisst am 3. 5. 2025. Die Frist des Abs 1 ist ab dem 1. 1. 2027 abgelaufen, die des
    Abs 2 schon am 4. 5. 2026 (`frist4Abs2` ist hier echt früher); am 1. 1. 2027 sind beide abgelaufen. -/
example :
    frist4Abs1 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = false ∧ frist4Abs2 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2026, 5, 4⟩ = true ∧
    frist4Abs1 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true ∧ frist4Abs2 ⟨some 2025, ⟨2025, 5, 3⟩⟩ ⟨2027, 1, 1⟩ = true := by
  decide

/-! ## Monatsfristen (§ 4 Abs 2, §§ 5, 6, 7) -/

/-- Hilfssatz: Hat `a` keine größere Tageszahl als `b` (beide gültig, `b` ab 2000), liegt `a` nicht nach `b`. -/
theorem le_of_toTag_le (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hb2 : 2000 ≤ b.jahr) (h : toTag a ≤ toTag b) : le a b = true := by
  by_cases hlt : lt b a = true
  · have := toTag_lt b a hb ha hb2 hlt
    omega
  · simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt ⊢
    omega

/-- Hilfssatz: Liegt `a` vor `b`, ist das Jahr von `a` nicht größer. -/
theorem jahr_le_of_lt {a b : Datum} (h : lt a b = true) : a.jahr ≤ b.jahr := by
  simp only [lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

/-- **Satz (mehr Monate, spätere Frist):** Für jeden gültigen Ereignistag `e` ab 2000, jedes `n ≤ n'` und jeden gültigen
    Tag `t` ab 2000: Ist die Frist von `n'` Monaten am Tag `t` verstrichen, so auch die von `n` Monaten. -/
theorem monateSeit_mono_monate (e : Datum) (n n' : Nat) (t : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr)
    (ht : t.gueltig = true) (h : n ≤ n') (hm : monateSeit e n' t = true) : monateSeit e n t = true := by
  unfold monateSeit at *
  have hk1 := (plusMonate_klemmt e n he).1
  have hk2 := (plusMonate_klemmt e n' he).1
  have hmono := plusMonate_mono_monate e n n' he he2 h
  have hj2 : 2000 ≤ (plusMonate e n').jahr := by simp only [plusMonate]; omega
  have hj1 : 2000 ≤ (plusMonate e n).jahr := by simp only [plusMonate]; omega
  have ht2 : 2000 ≤ t.jahr := by
    have := jahr_le_of_lt hm
    omega
  have hlt := toTag_lt _ _ hk2 ht hj2 hm
  exact lt_of_toTag_lt _ _ hk1 ht ht2 (by omega)

/-- **Satz (Fristenfolge Luft, See, Gefahr):** Für denselben Ereignistag: Ist die Jahresfrist (zwölf Monate, § 7)
    verstrichen, so auch die Sechs-Monats-Frist (§ 5 Abs 1) und die Drei-Monats-Frist (§ 6). Für jeden Ereignistag ab
    2000 und jeden Tag. -/
theorem fristenfolge (e t : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr) (ht : t.gueltig = true) :
    (monateSeit e 12 t = true → monateSeit e 6 t = true) ∧ (monateSeit e 6 t = true → monateSeit e 3 t = true) :=
  ⟨monateSeit_mono_monate e 6 12 t he he2 ht (by omega), monateSeit_mono_monate e 3 6 t he he2 ht (by omega)⟩

/-- **Satz (Länge einer Monatsfrist in Tagen):** Für jeden gültigen Ereignistag `e` ab 2000, jedes `n` und jeden gültigen
    Tag `t` ab 2000 gilt: Ist die Frist von `n` Monaten verstrichen, liegt `t` mehr als `monateUntergrenze n` Tage nach
    `e`; liegt `t` mehr als `monateObergrenze n` Tage nach `e`, ist sie verstrichen. Für drei Monate: nie vor dem 90.,
    sicher ab dem 93. Tag; für sechs Monate: nie vor dem 182., sicher ab dem 185. Tag; für zwölf: nie vor dem 366., sicher
    ab dem 367. Tag nach dem Ereignis. -/
theorem monateSeit_laenge (e t : Datum) (n : Nat) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr)
    (ht : t.gueltig = true) (ht2 : 2000 ≤ t.jahr) :
    (monateSeit e n t = true → toTag e + monateUntergrenze n < toTag t) ∧
    (toTag e + monateObergrenze n < toTag t → monateSeit e n t = true) := by
  have hl := monate_laenge e n he he2
  have hk := (plusMonate_klemmt e n he).1
  have hj2 : 2000 ≤ (plusMonate e n).jahr := by simp only [plusMonate]; omega
  constructor
  · intro h
    have := toTag_lt _ _ hk ht hj2 h
    omega
  · intro h
    exact lt_of_toTag_lt _ _ hk ht ht2 (by omega)

/-- Beispiele: Ereignis am 5. 4. 2026. Die Drei-Monats-Frist (§ 6) ist am 5. 7. 2026 (91 Tage) noch nicht, am 6. 7. 2026
    abgelaufen; die Sechs-Monats-Frist am 5. 10. 2026 noch nicht und am 6. 10. 2026 abgelaufen. Mit `fristenfolge`:
    Was nach zwölf Monaten gilt, gilt schon nach sechs und drei. -/
example :
    monateSeit ⟨2026, 4, 5⟩ 3 ⟨2026, 7, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 3 ⟨2026, 7, 6⟩ = true ∧
    monateSeit ⟨2026, 4, 5⟩ 6 ⟨2026, 10, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 6 ⟨2026, 10, 6⟩ = true ∧
    monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 5⟩ = false ∧ monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 6⟩ = true := by
  decide

/-- Beispiel zu `fristenfolge`: Ereignis am 5. 4. 2026, Tag 6. 4. 2027: die Jahresfrist ist verstrichen, also auch die
    von sechs und drei Monaten. -/
example : monateSeit ⟨2026, 4, 5⟩ 6 ⟨2027, 4, 6⟩ = true ∧ monateSeit ⟨2026, 4, 5⟩ 3 ⟨2027, 4, 6⟩ = true :=
  let h12 : monateSeit ⟨2026, 4, 5⟩ 12 ⟨2027, 4, 6⟩ = true := by decide
  ⟨(fristenfolge _ _ (by decide) (by decide) (by decide)).1 h12,
    (fristenfolge _ _ (by decide) (by decide) (by decide)).2
      ((fristenfolge _ _ (by decide) (by decide) (by decide)).1 h12)⟩

/-- Beispiel zu `monateSeit_laenge` (drei Monate, Untergrenze und Obergrenze): Ereignis am 30. 11. 2025: Die Frist
    endet am 28. 2. 2026 (90 Tage, Klemmregel), verstrichen ist sie am 1. 3. 2026 (91 Tage). Der Satz gibt dafür die
    gesicherten Grenzen: nie vor Tag 90, sicher ab Tag 93. -/
example :
    toTag ⟨2025, 11, 30⟩ + monateUntergrenze 3 = toTag ⟨2025, 11, 30⟩ + 89 ∧
    monateSeit ⟨2025, 11, 30⟩ 3 ⟨2026, 2, 28⟩ = false ∧ monateSeit ⟨2025, 11, 30⟩ 3 ⟨2026, 3, 1⟩ = true := by
  refine ⟨by decide, by decide, by decide⟩

/-! ## § 5 Abs 2: Vorlauf -/

/-- **Satz (§ 5 Abs 2, kürzerer Vorlauf):** Ist der Untergang nicht feststellbar, rechnet das Gericht mit einem Vorlauf von
    `m` Monaten (drei bis zwölf) vor den sechs Monaten. Für jeden letzten intakten Tag ab 2000, jeden Vorlauf
    `m ≤ m'` im zulässigen Rahmen und jeden gültigen Tag: Ist die Frist mit dem Vorlauf `m'` verstrichen, so auch mit `m`.
    Ein vom Gericht verkürzter Vorlauf lässt die Frist also nie später enden als ein längerer, insbesondere nie
    später als der volle Vorlauf von zwölf Monaten (`frist5_kuerzerer_vorlauf_als_zwoelf`). -/
theorem frist5_kuerzerer_vorlauf (letzter zuerst : Datum) (m m' : Nat) (t : Datum)
    (hl : letzter.gueltig = true) (hl2 : 2000 ≤ letzter.jahr) (ht : t.gueltig = true)
    (hm : vorlaufZulaessig m = true) (hm' : vorlaufZulaessig m' = true) (h : m ≤ m')
    (hf : frist5 ⟨none, letzter, m', zuerst⟩ t = true) : frist5 ⟨none, letzter, m, zuerst⟩ t = true := by
  have e1 : vorlauf m = m := by simp [vorlauf, hm]
  have e2 : vorlauf m' = m' := by simp [vorlauf, hm']
  simp only [frist5, e1, e2, monateSeit] at hf ⊢
  have hk1 := (plusMonate_klemmt letzter m hl).1
  have hk2 := (plusMonate_klemmt letzter m' hl).1
  have h1 : 2000 ≤ (plusMonate letzter m).jahr := by simp only [plusMonate]; omega
  have h2 : 2000 ≤ (plusMonate letzter m').jahr := by simp only [plusMonate]; omega
  have hle : le (plusMonate letzter m) (plusMonate letzter m') = true :=
    le_of_toTag_le _ _ hk1 hk2 h2 (plusMonate_mono_monate letzter m m' hl hl2 h)
  have hmono := plusMonate_mono _ _ 6 hk1 hk2 h1 hle
  have hk3 := (plusMonate_klemmt (plusMonate letzter m) 6 hk1).1
  have hk4 := (plusMonate_klemmt (plusMonate letzter m') 6 hk2).1
  have hj4 : 2000 ≤ (plusMonate (plusMonate letzter m') 6).jahr := by simp only [plusMonate]; omega
  have hj3 : 2000 ≤ (plusMonate (plusMonate letzter m) 6).jahr := by simp only [plusMonate]; omega
  have ht2 : 2000 ≤ t.jahr := by
    have := jahr_le_of_lt hf
    omega
  have hlt := toTag_lt _ _ hk4 ht hj4 hf
  exact lt_of_toTag_lt _ _ hk3 ht ht2 (by omega)

/-- **Folgerung:** Jeder zulässige Vorlauf ergibt eine Frist, die nicht später endet als die mit dem gesetzlichen Jahr
    (zwölf Monate). -/
theorem frist5_kuerzerer_vorlauf_als_zwoelf (letzter zuerst : Datum) (m : Nat) (t : Datum)
    (hl : letzter.gueltig = true) (hl2 : 2000 ≤ letzter.jahr) (ht : t.gueltig = true)
    (hm : vorlaufZulaessig m = true)
    (hf : frist5 ⟨none, letzter, 12, zuerst⟩ t = true) : frist5 ⟨none, letzter, m, zuerst⟩ t = true :=
  frist5_kuerzerer_vorlauf letzter zuerst m 12 t hl hl2 ht hm (by decide)
    (by simp only [vorlaufZulaessig, decide_eq_true_eq] at hm; omega) hf

/-- Beispiel (letzter intakter Tag 10. 1. 2025): Mit dem vollen Vorlauf von zwölf Monaten ist die Frist am 11. 7. 2026
    abgelaufen, mit dem auf drei Monate verkürzten schon dort (und, siehe das Grundmodul, schon am 11. 10. 2025). -/
example :
    frist5 ⟨none, ⟨2025, 1, 10⟩, 12, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true ∧
    frist5 ⟨none, ⟨2025, 1, 10⟩, 3, ⟨2025, 1, 20⟩⟩ ⟨2026, 7, 11⟩ = true :=
  ⟨by decide, frist5_kuerzerer_vorlauf_als_zwoelf _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)⟩

end AustrianLawLean.TEG.VerschollenheitAllaussagen
