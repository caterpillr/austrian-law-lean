import AustrianLawLean.LandesAbg.Windkraft

/-!
# Allaussagen zur Burgenländischen Windkraft- und Photovoltaikabgabe (Ergänzung zu `LandesAbg/Windkraft.lean`)

Fassung: wie `LandesAbg/Windkraft.lean` (RIS, Landesrecht Burgenland, Bgld. RPG 2019 § 22e, `LBG40027529`, Fassung ab 20. 12. 2024; Verordnung zur
Bemessungsgrundlage § 2 `LBG40029567`, § 3 `LBG40029568`; geltende Fassung vom 7. Dezember 2026). Dieses Modul fügt **nur Sätze** hinzu und ändert keine
Definition. Die Sätze in `LandesAbg/Windkraft.lean` prüfen einzelne Werte (`decide`); hier stehen Aussagen **für alle** Anlagenarten, Jahre der Abgabenpflicht,
Leistungen und Fertigstellungsmonate.

Wortlaut, auf den sich die Sätze beziehen (Zitate im Kopf von `LandesAbg/Windkraft.lean`): Verordnung § 2 Abs 2 („im ersten Jahr der Abgabenpflicht: 800 Euro pro Megawatt“ bis
„ab dem fünften Jahr der Abgabenpflicht: 3 000 Euro pro Megawatt“) und Abs 3 (Photovoltaik 700 bis 1 400 Euro), § 22e Abs 2 („in Höhe von jährlich 700 Euro pro Megawatt“ und „1 500 Euro pro Megawatt“ für die Gemeinde,
„im Übrigen fallen sie dem Land zu“), Abs 4 („drei Monate nach Ablauf des Monats der Fertigstellung“), Abs 6 („Dabei sind Beträge auf zwei Kommastellen abzurunden.“) und Abs 3 (Schuldner).

## Was bewiesen ist (Aussagen mit `∀`; die Beispiele stehen bei den Sätzen oder in den Fragen)

* **Staffel der Altanlagen (Verordnung § 2 Abs 2 und 3):** Sie sinkt mit dem Jahr der Abgabenpflicht nie (`staffel_monoton`), liegt nie über dem Grundbetrag, und sie erreicht ihn genau ab dem fünften Jahr
  (`staffel_scharf`, beide Seiten der Grenze). Ab dem fünften Jahr gilt für Altanlagen für jedes Jahr der Entrichtung dieselbe Abgabe je Megawatt wie für Neuanlagen (`bestand_ab_fuenf_gleich_neu`); davor nie mehr (`bestand_nie_mehr_als_neu`).
* **Rundung (§ 22e Abs 6 letzter Satz):** Der Betrag je Megawatt nach der Erhöhung ist die abgerundete exakte Rechnung: weniger als einen Cent unter dem exakten Wert, nie darüber (`betrag_abgerundet`),
  und nie kleiner als der Betrag vor der Erhöhung (`betrag_nicht_unter_grundbetrag`).
* **Lesart zu Abs 5 (Höchstbetrag):** Jeder gelesene Betrag je Megawatt einer Neuanlage liegt **über** dem Höchstbetrag des Abs 5 (3 000 und 1 400 Euro; `neu_ueber_hoechstbetrag`; das Modell liest den Höchstbetrag als Grenze der Grundabgabe, nicht der erhöhten Beträge; Issue #122, offen).
* **Wo das Modell einen Wert hat:** Für eine Neuanlage gibt es einen Betrag genau für 2025 (beide Anlagenarten) und für Windkraft zusätzlich 2023 und 2024 (`betrag_gelesen_gdw`); alle anderen Jahre sind eine Lücke, nicht ein Betrag.
* **Jahresabgabe:** Für ganze Megawatt (Leistung in kW ein Vielfaches von 1 000) ist sie genau das Vielfache des Betrags je Megawatt (`jahresabgabe_ganze_megawatt`); jedes weitere ganze Megawatt kostet genau einen Betrag je Megawatt mehr (`jahresabgabe_je_megawatt`);
  sie weicht von der exakten Rechnung um weniger als einen Cent ab (`jahresabgabe_abgerundet`) und ist für die Altanlage nie höher als für die Neuanlage derselben Leistung (`jahresabgabe_bestand_le_neu`).
* **Teilung 2025:** Für jede ganze Zahl von Megawatt erhält die Gemeinde genau 1 500 Euro (Windkraft) oder 700 Euro (Photovoltaik) je Megawatt und das Land den Rest (`verteilung_2025_ganze_megawatt`); das Land bekommt dann für jede **Neuanlage** ab einem Megawatt mehr als die Gemeinde (`land_mehr_als_gemeinde`; Lesart: die Gemeindebeträge des Abs 2 gelten ohne weitere Verordnung; Altanlagen haben eigene Gemeindestufen und sind nicht modelliert).
* **Erste Fälligkeit (Abs 4, Lesart: Ende des dritten Folgemonats):** Für jeden Fertigstellungsmonat 1 bis 12 liegt sie genau drei Monate danach und im Monat 1 bis 12 (`erstfaelligkeit_drei_monate`), wandert nie nach vorn, wenn die Fertigstellung später liegt (`erstfaelligkeit_monoton`), und fällt genau bei Fertigstellung ab Oktober ins Folgejahr (`erstfaelligkeit_folgejahr_gdw`).
* **Schuldner (Abs 3):** Der frühere Inhaber ist genau dann Schuldner, wenn ein Wechsel eingetreten und nicht angezeigt ist (`schuldner_frueherer_gdw`); sonst entscheidet allein, ob eine Genehmigung nach dem Bgld. ElWG 2006 erforderlich ist (`schuldner_sonst`). Die Aussage ist für alle Eingaben (`Bool`) erschöpfend, mit `decide` geprüft.

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `LandesAbg/Windkraft.lean` („Rechtsprechung“: keine Treffer bei VfGH, VwGH und Landesverwaltungsgerichten). Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Die Altanlage holt die Neuanlage am Anfang des fünften Jahres ein, nie früher** (`bestand_ab_fuenf_gleich_neu`; vor der Erhöhung ist die Staffelstufe in den Jahren 1 bis 4 echt kleiner, `staffel_scharf`). Vorher zahlt sie für jedes Jahr der Entrichtung und jede Leistung weniger oder gleich viel (`bestand_nie_mehr_als_neu`, `jahresabgabe_bestand_le_neu`); die Staffelstufe selbst ist vor der Erhöhung in den Jahren 1 bis 4 echt kleiner als der Grundbetrag (`staffel_scharf`).
  Annahme: Die Erhöhung wirkt auf die Staffelbeträge wie auf die Grundbeträge (Lesart des Moduls `Windkraft`, Annahme 4).
* **Für Neuanlagen liest das Modell nur vier Beträge je Megawatt; jedes andere Jahr ist eine Lücke** (`betrag_gelesen_gdw`). Insbesondere gibt es **keinen** Betrag für 2026 und später (die jährliche Erhöhung nach Abs 6 ist im RIS nicht gelesen), und ein Modell darf das nicht als „unverändert“ lesen.
* **Das Land bekommt von jedem ganzen Megawatt einer Neuanlage mehr als die Gemeinde** (`land_mehr_als_gemeinde`): 2025 je Megawatt Windkraft 2 598,30 gegen 1 500 Euro, Photovoltaik 1 212,54 gegen 700 Euro. Das gilt für die Lesart, dass die Gemeindebeträge des Abs 2 ohne weitere Verordnung wirken (`Windkraft.verteilung_neuanlage`; die Abgabe 2023 und 2024 ist nicht geteilt modelliert).

## Nicht modelliert

* Alles, was in `LandesAbg/Windkraft.lean` unter „Nicht modelliert“ steht.
* Der Zusammenhang der Prozentsätze der Verordnung mit dem Marktpreis (Eingabe der Verordnung); kein Satz darüber, ob die Erhöhung angemessen ist (§ 56 Abs 13a Bgld. RPG 2019).
* Die Frage, ob der Höchstbetrag des Abs 5 die erhöhten Beträge begrenzt (Issue #122): `neu_ueber_hoechstbetrag` hält nur fest, was das Modell mit der Verordnung rechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesAbg.WindkraftAllaussagen

open Windkraft

/-! ## Staffel der Altanlagen (Verordnung § 2 Abs 2 und 3) -/

/-- **Allgemein:** Die Staffel sinkt mit dem Jahr der Abgabenpflicht nie (ab dem ersten Jahr). -/
theorem staffel_monoton (a : Anlage) {j j' : Nat} (h1 : 1 ≤ j) (h : j ≤ j') :
    ∃ x y, staffelCentJeMW a j = some x ∧ staffelCentJeMW a j' = some y ∧ x ≤ y := by
  cases a
  all_goals
    by_cases hj : j ≤ 4 <;> by_cases hj' : j' ≤ 4
    · obtain rfl | rfl | rfl | rfl : j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
      all_goals obtain rfl | rfl | rfl | rfl : j' = 1 ∨ j' = 2 ∨ j' = 3 ∨ j' = 4 := by omega
      all_goals simp_all [staffelCentJeMW]
    · obtain ⟨k, rfl⟩ : ∃ k, j' = k + 5 := ⟨j' - 5, by omega⟩
      obtain rfl | rfl | rfl | rfl : j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
      all_goals simp [staffelCentJeMW]
    · omega
    · obtain ⟨k, rfl⟩ : ∃ k, j = k + 5 := ⟨j - 5, by omega⟩
      obtain ⟨k', rfl⟩ : ∃ k, j' = k + 5 := ⟨j' - 5, by omega⟩
      simp [staffelCentJeMW]

/-- **Allgemein, scharf:** Ab dem ersten Jahr ist die Staffel nie höher als der Grundbetrag und sie erreicht ihn genau ab dem fünften Jahr (beide Seiten der Grenze). -/
theorem staffel_scharf (a : Anlage) {j : Nat} (h1 : 1 ≤ j) :
    ∃ x, staffelCentJeMW a j = some x ∧ x ≤ grundCentJeMW a ∧ (x = grundCentJeMW a ↔ 5 ≤ j) := by
  cases a
  all_goals
    by_cases hj : j ≤ 4
    · obtain rfl | rfl | rfl | rfl : j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 := by omega
      all_goals simp [staffelCentJeMW, grundCentJeMW]
    · obtain ⟨k, rfl⟩ : ∃ k, j = k + 5 := ⟨j - 5, by omega⟩
      simp [staffelCentJeMW, grundCentJeMW]

/-- Beispiel zu `staffel_scharf`: Windkraft im vierten Jahr 2 450 Euro (unter 3 000), im fünften und im zwanzigsten Jahr 3 000 Euro. -/
example : staffelCentJeMW .wind 4 = some 245000 ∧ staffelCentJeMW .wind 5 = some 300000 ∧ staffelCentJeMW .wind 20 = some 300000 := by decide

/-- **Allgemein:** Ab dem fünften Jahr der Abgabenpflicht zahlt die Altanlage im selben Jahr der Entrichtung genau den Betrag je Megawatt der Neuanlage. -/
theorem bestand_ab_fuenf_gleich_neu (a : Anlage) (j jahr : Nat) (h : 5 ≤ j) :
    centJeMW a (.bestand j) jahr = centJeMW a .neu jahr := by
  simp only [centJeMW, bestand_ab_fuenf_wie_neu a j h]

/-- Beispiel zu `bestand_ab_fuenf_gleich_neu`: Windkraft im achten Jahr der Abgabenpflicht zahlt 2025 wie die Neuanlage 4 098,30 Euro je Megawatt. -/
example : centJeMW .wind (.bestand 8) 2025 = .cent 409830 ∧ centJeMW .wind .neu 2025 = .cent 409830 := by decide

/-- **Allgemein:** Die Altanlage zahlt je Megawatt nie mehr als die Neuanlage im selben Jahr (ab dem ersten Jahr der Abgabenpflicht, wo beide einen Betrag haben). -/
theorem bestand_nie_mehr_als_neu (a : Anlage) {j : Nat} (h1 : 1 ≤ j) (jahr x y : Nat)
    (hx : centJeMW a (.bestand j) jahr = .cent x) (hy : centJeMW a .neu jahr = .cent y) : x ≤ y := by
  obtain ⟨s, hs, hle, _⟩ := staffel_scharf a h1
  unfold centJeMW at hx hy
  simp only [vorErhoehungCentJeMW, hs] at hx hy
  cases hb : erhoehungBp a jahr with
  | luecke l => simp [hb] at hx
  | cent bp =>
    simp only [hb, Wert.cent.injEq] at hx hy
    subst hx hy
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ hle)

/-- Beispiel zu `bestand_nie_mehr_als_neu`: im zweiten Jahr der Abgabenpflicht 2025 zahlt Windkraft 1 350 Euro mal 1,3661, also 1 844,235, abgerundet 1 844,23 Euro, die Neuanlage 4 098,30 Euro. -/
example : centJeMW .wind (.bestand 2) 2025 = .cent 184423 ∧ centJeMW .wind .neu 2025 = .cent 409830 := by decide

/-! ## Rundung und Erhöhung (§ 22e Abs 6 letzter Satz, Verordnung § 2 Abs 4 bis 6) -/

/-- **Allgemein:** Ist ein Betrag je Megawatt gelesen, so ist er die abgerundete exakte Rechnung: Betrag vor der Erhöhung mal (1 plus Prozentsatz), weniger als einen Cent darunter, nie darüber.
    Die Aussage steht in Hundertstel-Prozent und Cent ohne Division: `10000 * Betrag ≤ vor * (10000 + bp) < 10000 * (Betrag + 1)`. -/
theorem betrag_abgerundet (a : Anlage) (g : Genehmigung) (jahr c : Nat) (h : centJeMW a g jahr = .cent c) :
    ∃ s bp, vorErhoehungCentJeMW a g = some s ∧ erhoehungBp a jahr = .cent bp ∧
      10000 * c ≤ s * (10000 + bp) ∧ s * (10000 + bp) < 10000 * (c + 1) := by
  unfold centJeMW at h
  cases hv : vorErhoehungCentJeMW a g with
  | none => simp [hv] at h
  | some s =>
    cases hb : erhoehungBp a jahr with
    | luecke l => simp [hv, hb] at h
    | cent bp =>
      simp only [hv, hb, Wert.cent.injEq] at h
      refine ⟨s, bp, rfl, rfl, ?_⟩
      have h1 := Nat.div_add_mod (s * (10000 + bp)) 10000
      have h2 := Nat.mod_lt (s * (10000 + bp)) (show 10000 > 0 by omega)
      rw [h] at h1
      omega

/-- Beispiel zu `betrag_abgerundet`: Photovoltaik 2025: 1 400 Euro mal 1,3661 sind 1 912,54 Euro (exakt 1 912,54), und es gilt `10000 * 191254 ≤ 140000 * 13661 < 10000 * 191255`. -/
example : 10000 * 191254 ≤ 140000 * (10000 + 3661) ∧ 140000 * (10000 + 3661) < 10000 * (191254 + 1) := by decide

/-- **Allgemein:** Die Erhöhung senkt nie: Der Betrag je Megawatt nach der Erhöhung ist nie kleiner als der Betrag vor der Erhöhung. -/
theorem betrag_nicht_unter_grundbetrag (a : Anlage) (g : Genehmigung) (jahr c s : Nat)
    (h : centJeMW a g jahr = .cent c) (hs : vorErhoehungCentJeMW a g = some s) : s ≤ c := by
  obtain ⟨s', bp, hs', _, h1, _⟩ := betrag_abgerundet a g jahr c h
  rw [hs] at hs'
  cases hs'
  have : 10000 * s ≤ 10000 * c := by
    have : s * 10000 ≤ s * (10000 + bp) := Nat.mul_le_mul_left _ (by omega)
    omega
  omega

/-- Hilfssatz: Jeder gelesene Prozentsatz der Verordnung beträgt mindestens 19,41 vH (1 941 Hundertstel Prozent): 62,28, 19,41 und 36,61 vH. -/
theorem erhoehung_mindestens (a : Anlage) (jahr bp : Nat) (hb : erhoehungBp a jahr = .cent bp) : 1941 ≤ bp := by
  unfold erhoehungBp at hb
  split at hb
  · cases hb; omega
  · cases hb; omega
  · cases hb; omega
  · split at hb <;> cases hb

/-- Hilfssatz: Es gibt einen Prozentsatz genau für 2025 (beide Anlagenarten) und für Windkraft 2023 und 2024. -/
theorem erhoehung_gelesen_gdw (a : Anlage) (jahr : Nat) :
    (∃ bp, erhoehungBp a jahr = .cent bp) ↔ (jahr = 2025 ∨ (a = .wind ∧ (jahr = 2023 ∨ jahr = 2024))) := by
  constructor
  · rintro ⟨bp, hb⟩
    refine Classical.byContradiction fun hn => ?_
    have h25 : jahr ≠ 2025 := fun h => hn (Or.inl h)
    unfold erhoehungBp at hb
    split at hb
    · exact hn (Or.inr ⟨rfl, Or.inl rfl⟩)
    · exact hn (Or.inr ⟨rfl, Or.inr rfl⟩)
    · exact h25 rfl
    · split at hb <;> cases hb
  · intro h
    rcases h with rfl | ⟨rfl, rfl | rfl⟩
    · exact ⟨3661, by cases a <;> rfl⟩
    · exact ⟨6228, rfl⟩
    · exact ⟨1941, rfl⟩

/-- **Allgemein (Lesart zu § 22e Abs 5, Issue #122):** Jeder gelesene Betrag je Megawatt einer Neuanlage liegt über dem Höchstbetrag des Abs 5 (3 000 Euro Windkraft, 1 400 Euro Photovoltaik): Das Modell liest den Höchstbetrag als Grenze der Grundabgabe, nicht der erhöhten Beträge. -/
theorem neu_ueber_hoechstbetrag (a : Anlage) (jahr c : Nat) (h : centJeMW a .neu jahr = .cent c) :
    grundCentJeMW a < c := by
  unfold centJeMW at h
  cases hb : erhoehungBp a jahr with
  | luecke l => simp [vorErhoehungCentJeMW, hb] at h
  | cent bp =>
    have hbp := erhoehung_mindestens a jahr bp hb
    simp only [vorErhoehungCentJeMW, hb, Wert.cent.injEq] at h
    have hs : 140000 ≤ grundCentJeMW a := by cases a <;> simp [grundCentJeMW]
    generalize grundCentJeMW a = g at hs h ⊢
    have key : (g + 1) * 10000 ≤ g * (10000 + bp) := by
      have h1 : 140000 * 1941 ≤ g * bp := Nat.mul_le_mul hs hbp
      rw [Nat.mul_add, Nat.add_mul]
      omega
    have : g + 1 ≤ c := by
      rw [← h]
      exact (Nat.le_div_iff_mul_le (show 0 < 10000 by decide)).2 key
    omega

/-- **Allgemein:** Für eine Neuanlage gibt es einen Betrag je Megawatt genau für 2025 (beide Anlagenarten) und für Windkraft zusätzlich 2023 und 2024; jedes andere Jahr ist eine Lücke, nicht ein Betrag. -/
theorem betrag_gelesen_gdw (a : Anlage) (jahr : Nat) :
    (∃ c, centJeMW a .neu jahr = .cent c) ↔ (jahr = 2025 ∨ (a = .wind ∧ (jahr = 2023 ∨ jahr = 2024))) := by
  rw [← erhoehung_gelesen_gdw]
  constructor
  · rintro ⟨c, h⟩
    unfold centJeMW at h
    cases hb : erhoehungBp a jahr with
    | luecke l => simp [vorErhoehungCentJeMW, hb] at h
    | cent bp => exact ⟨bp, rfl⟩
  · rintro ⟨bp, hb⟩
    exact ⟨grundCentJeMW a * (10000 + bp) / 10000, by simp only [centJeMW, vorErhoehungCentJeMW, hb]⟩

/-- Beispiel zu `betrag_gelesen_gdw`: Für 2026 gibt es keinen Betrag (Erhöhung nicht gelesen), für Photovoltaik 2024 auch nicht (andere Bezugsgröße). -/
example : centJeMW .wind .neu 2026 = .luecke .erhoehungNichtGelesen ∧ centJeMW .photovoltaik .neu 2024 = .luecke .nichtModelliert := by decide

/-! ## Jahresabgabe einer Anlage -/

/-- **Allgemein:** Bei ganzen Megawatt (Leistung in kW gleich 1 000 mal Megawatt) ist die Jahresabgabe genau das Vielfache des Betrags je Megawatt. -/
theorem jahresabgabe_ganze_megawatt (a : Anlage) (g : Genehmigung) (jahr c mw : Nat) (h : centJeMW a g jahr = .cent c) :
    jahresabgabe a g jahr (1000 * mw) = .cent (mw * c) := by
  unfold jahresabgabe
  simp only [h, Wert.cent.injEq]
  rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by omega)]

/-- Beispiel zu `jahresabgabe_ganze_megawatt`: 15 Megawatt Windkraft 2025: 15 mal 4 098,30 Euro, 61 474,50 Euro. -/
example : jahresabgabe .wind .neu 2025 (1000 * 15) = .cent (15 * 409830) := by decide

/-- **Allgemein:** Jedes weitere ganze Megawatt kostet genau einen Betrag je Megawatt mehr. -/
theorem jahresabgabe_je_megawatt (a : Anlage) (g : Genehmigung) (jahr c kw x : Nat) (h : centJeMW a g jahr = .cent c)
    (hx : jahresabgabe a g jahr kw = .cent x) : jahresabgabe a g jahr (kw + 1000) = .cent (x + c) := by
  unfold jahresabgabe at hx ⊢
  simp only [h, Wert.cent.injEq] at hx ⊢
  subst hx
  have e : (kw + 1000) * c = kw * c + 1000 * c := Nat.add_mul _ _ _
  rw [e, Nat.add_mul_div_left _ _ (by omega : 0 < 1000)]

/-- Beispiel zu `jahresabgabe_je_megawatt`: 2 000 kW Photovoltaik 2025 kosten 3 825,08 Euro, 3 000 kW um 1 912,54 Euro mehr. -/
example : jahresabgabe .photovoltaik .neu 2025 2000 = .cent 382508 ∧ jahresabgabe .photovoltaik .neu 2025 3000 = .cent (382508 + 191254) := by decide

/-- **Allgemein:** Die Jahresabgabe ist die abgerundete exakte Rechnung: `1000 * Abgabe ≤ Leistung in kW mal Betrag je MW < 1000 * (Abgabe + 1)`, also weniger als einen Cent darunter, nie darüber. -/
theorem jahresabgabe_abgerundet (a : Anlage) (g : Genehmigung) (jahr kw x : Nat) (h : jahresabgabe a g jahr kw = .cent x) :
    ∃ c, centJeMW a g jahr = .cent c ∧ 1000 * x ≤ kw * c ∧ kw * c < 1000 * (x + 1) := by
  unfold jahresabgabe at h
  cases hc : centJeMW a g jahr with
  | luecke l => simp [hc] at h
  | cent c =>
    simp only [hc, Wert.cent.injEq] at h
    refine ⟨c, rfl, ?_⟩
    have h1 := Nat.div_add_mod (kw * c) 1000
    have h2 := Nat.mod_lt (kw * c) (show 1000 > 0 by omega)
    rw [h] at h1
    omega

/-- **Allgemein:** Für dieselbe Leistung, dasselbe Jahr und dieselbe Anlagenart ist die Jahresabgabe der Altanlage (ab dem ersten Jahr der Abgabenpflicht) nie höher als die der Neuanlage. -/
theorem jahresabgabe_bestand_le_neu (a : Anlage) {j : Nat} (h1 : 1 ≤ j) (jahr kw x y : Nat)
    (hx : jahresabgabe a (.bestand j) jahr kw = .cent x) (hy : jahresabgabe a .neu jahr kw = .cent y) : x ≤ y := by
  unfold jahresabgabe at hx hy
  cases hcx : centJeMW a (.bestand j) jahr with
  | luecke l => simp [hcx] at hx
  | cent cx =>
    cases hcy : centJeMW a .neu jahr with
    | luecke l => simp [hcy] at hy
    | cent cy =>
      simp only [hcx, hcy, Wert.cent.injEq] at hx hy
      have := bestand_nie_mehr_als_neu a h1 jahr cx cy hcx hcy
      rw [← hx, ← hy]
      exact Nat.div_le_div_right (Nat.mul_le_mul_left _ this)

/-- Beispiel zu `jahresabgabe_bestand_le_neu`: 2 000 kW Windkraft 2025, drittes Jahr der Abgabenpflicht 5 191,18 Euro gegen 8 196,60 Euro der Neuanlage. -/
example : jahresabgabe .wind (.bestand 3) 2025 2000 = .cent 519118 ∧ jahresabgabe .wind .neu 2025 2000 = .cent 819660 := by decide

/-! ## Teilung zwischen Gemeinde und Land (§ 22e Abs 2) -/

/-- **Allgemein (Lesart: die Gemeindebeträge des Abs 2 gelten ohne weitere Verordnung):** Für jede ganze Zahl von Megawatt erhält die Gemeinde einer Neuanlage 2025 genau 1 500 Euro (Windkraft) und 700 Euro (Photovoltaik) je Megawatt und das Land den Rest (2 598,30 und 1 212,54 Euro je Megawatt). -/
theorem verteilung_2025_ganze_megawatt (mw : Nat) :
    verteilung .wind .neu 2025 (1000 * mw) = .geteilt (mw * 150000) (mw * 259830) ∧
    verteilung .photovoltaik .neu 2025 (1000 * mw) = .geteilt (mw * 70000) (mw * 121254) := by
  have e1 : ∀ c g, 1000 * mw * c / 1000 = mw * c → 1000 * mw * g / 1000 = mw * g := by
    intro c g _; rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by omega)]
  have key : ∀ k : Nat, 1000 * mw * k / 1000 = mw * k := fun k => by
    rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by omega)]
  constructor <;>
  · simp only [verteilung, centJeMW, erhoehungBp, vorErhoehungCentJeMW, grundCentJeMW, gemeindeCentJeMW]
    simp [key]
    omega

/-- Beispiel zu `verteilung_2025_ganze_megawatt`: 3 Megawatt Windkraft 2025: Gemeinde 4 500 Euro, Land 7 794,90 Euro. -/
example : verteilung .wind .neu 2025 3000 = .geteilt 450000 779490 := by decide

/-- **Allgemein:** Für eine Neuanlage bekommt 2025 (dem einzigen Jahr mit Teilung im Modell) das Land bei jeder Anlagenart ab einem Megawatt mehr als die Gemeinde (ganze Megawatt; Lesart wie bei `verteilung_2025_ganze_megawatt`). -/
theorem land_mehr_als_gemeinde (a : Anlage) (mw : Nat) (h : 1 ≤ mw) :
    ∃ gem land, verteilung a .neu 2025 (1000 * mw) = .geteilt gem land ∧ gem < land := by
  obtain ⟨h1, h2⟩ := verteilung_2025_ganze_megawatt mw
  cases a
  · exact ⟨_, _, h1, by omega⟩
  · exact ⟨_, _, h2, by omega⟩

/-! ## Erste Fälligkeit (§ 22e Abs 4) -/

/-- **Allgemein (Lesart: Ende des dritten Folgemonats):** Für jeden Fertigstellungsmonat 1 bis 12 liegt die erste Fälligkeit genau drei Monate danach und selbst im Monat 1 bis 12. -/
theorem erstfaelligkeit_drei_monate (jahr monat : Nat) (h1 : 1 ≤ monat) (h2 : monat ≤ 12) :
    1 ≤ (erstfaelligkeit jahr monat).2 ∧ (erstfaelligkeit jahr monat).2 ≤ 12 ∧
    (erstfaelligkeit jahr monat).1 * 12 + (erstfaelligkeit jahr monat).2 = jahr * 12 + monat + 3 := by
  unfold erstfaelligkeit
  split <;> simp <;> omega

/-- **Allgemein (Lesart: Ende des dritten Folgemonats):** Liegt die Fertigstellung später (Monate seit Jahr 0 gezählt), so liegt die erste Fälligkeit nie früher. -/
theorem erstfaelligkeit_monoton (j m j' m' : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (h3 : 1 ≤ m') (h4 : m' ≤ 12)
    (h : j * 12 + m ≤ j' * 12 + m') :
    (erstfaelligkeit j m).1 * 12 + (erstfaelligkeit j m).2 ≤ (erstfaelligkeit j' m').1 * 12 + (erstfaelligkeit j' m').2 := by
  have a := erstfaelligkeit_drei_monate j m h1 h2
  have b := erstfaelligkeit_drei_monate j' m' h3 h4
  omega

/-- **Allgemein, scharf (Lesart: Ende des dritten Folgemonats):** Die erste Fälligkeit fällt genau dann ins Folgejahr, wenn die Fertigstellung im Oktober, November oder Dezember liegt (beide Seiten der Grenze: September noch im selben Jahr, Oktober im nächsten). -/
theorem erstfaelligkeit_folgejahr_gdw (jahr monat : Nat) (h1 : 1 ≤ monat) (h2 : monat ≤ 12) :
    (erstfaelligkeit jahr monat).1 = jahr + 1 ↔ 10 ≤ monat := by
  unfold erstfaelligkeit
  split <;> simp <;> omega

/-- Beispiel zu `erstfaelligkeit_folgejahr_gdw`: Fertigstellung im September 2025: Ende Dezember 2025; im Oktober 2025: Ende Jänner 2026. -/
example : erstfaelligkeit 2025 9 = (2025, 12) ∧ erstfaelligkeit 2025 10 = (2026, 1) := by decide

/-! ## Schuldner (§ 22e Abs 3) -/

/-- **Allgemein (erschöpfend über `Bool`):** Der frühere Inhaber ist genau dann Schuldner, wenn ein Inhaberwechsel eingetreten und nicht angezeigt ist. -/
theorem schuldner_frueherer_gdw (genehmigung wechsel angezeigt : Bool) :
    schuldner genehmigung wechsel angezeigt = .fruehererInhaber ↔ (wechsel = true ∧ angezeigt = false) := by
  cases genehmigung <;> cases wechsel <;> cases angezeigt <;> decide

/-- **Allgemein (erschöpfend über `Bool`):** Sonst entscheidet allein, ob eine Genehmigung nach dem Bgld. ElWG 2006 erforderlich ist. -/
theorem schuldner_sonst (genehmigung wechsel angezeigt : Bool) (h : ¬ (wechsel = true ∧ angezeigt = false)) :
    schuldner genehmigung wechsel angezeigt = (if genehmigung then .genehmigungInhaber else .baubewilligungInhaber) := by
  cases genehmigung <;> cases wechsel <;> cases angezeigt <;> simp_all [schuldner]

/-- Beispiel zu `schuldner_frueherer_gdw`: Wechsel ohne Anzeige: der frühere Inhaber; mit Anzeige: der neue Inhaber der Genehmigung. -/
example : schuldner true true false = .fruehererInhaber ∧ schuldner true true true = .genehmigungInhaber := by decide

end AustrianLawLean.LandesAbg.WindkraftAllaussagen
