import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Offene Gesellschaft, §§ 106 bis 109 UGB: Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `UGB.OGAnmeldungBeteiligung` für **alle** Eingaben (Listen von Ziffern, Gesellschaftern, Beiträgen,
Kapitalanteilen), wo das Ausgangsmodul einzelne Werte prüft (`anmeldung_vollstaendig_beispiele`, `og_anmeldung_anmelder_beispiele`,
`og_anmeldung_beteiligung_beispiele`, `nachschuss_verteilung_beispiele`). Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu;
Wortlaut, Fassungsdatum (16. Dezember 2026) und Dokumentnummern (`NOR40069822`, `NOR40069823`, `NOR40165277`, `NOR40165296`) stehen im Kopf von
`UGB.OGAnmeldungBeteiligung`.

Alle Sätze gelten für das **Modell**. Was ein Satz über das Gesetz sagt, steht in seinem Docstring; Sätze, die nur eine Definition entfalten,
sind als ‚ausgewiesen‘ gekennzeichnet und keine Schlüsselsätze.

## Befunde

* **Anmeldung § 106 Satz 2 (`anmeldung_vollstaendig_gdw`, `vollstaendig_mono_anmeldung`, `vollstaendig_mono_vorliegend`):**
  Im Modell ist eine Anmeldung genau dann vollständig, wenn jede erforderliche Ziffer des § 3 und des § 4 FBG darin vorkommt. Mehr Tatsachen in der Anmeldung machen sie
  nie unvollständig; je weniger ‚gegebenenfalls‘ geforderte Tatsachen vorliegen, desto weniger ist zu enthalten. Die sieben Pflichtziffern des § 3 FBG sind für jeden Fall
  erforderlich.
* **Anmeldung durch sämtliche Gesellschafter § 107 (`alle_angemeldet_gdw`, `alle_angemeldet_mono`, `alle_angemeldet_fremde_unerheblich`, `zeichnungspflichtige_teilmenge`):**
  Die Anmeldung ist genau dann von sämtlichen bewirkt, wenn jeder Gesellschafter unter den Anmeldenden ist; weitere Anmelder (auch Fremde) schaden nie, fehlt einer, ist sie
  nicht von allen bewirkt. Zeichnen müssen im Modell höchstens so viele, wie Gesellschafter da sind, und nur solche mit dem Merkmal ‚soll vertreten‘.
* **Vorrang des Gesellschaftsvertrags § 108 (`quelle_gdw_bereich`, `quelle_zwingend_gesetz`, `quelle_ohne_abrede_gesetz`, `massgeblich_vertrag_vor_gesetz`):** Die Regel des § 108
  gibt es im Modell genau für die §§ 109 bis 122 (sonst `none`: § 108 sagt nichts); dort gilt das Gesetz, wenn der Vertrag nichts regelt oder die Vorschrift Abweichungen selbst
  ausschließt, sonst der Vertrag.
* **Beteiligung § 109 Abs 1 (`beteiligung_offen_gdw`, `beteiligung_nie_offen_nur_einlagen`, `beteiligung_kapital_summe`, `beteiligung_gleiche_teile_summe_null`):** Die Beteiligung ist genau
  dann `offen`, wenn ein Beitrag keinen bestimmten Wert hat. Bei lauter Einlagen ist sie nie offen. Nach Kapitalanteilen geteilt wird nur bei positiver Summe, mit dem Nenner als Summe der Zähler
  und je Beitrag einem Zähler; gleiche Teile gibt es nur, wenn die Summe der bestimmten Werte null ist (alle Werte null) (Lesart des Ausgangsmoduls zu ‚im Zweifel‘).
* **Nachschüsse § 109 Abs 3, 4 (`nachschuss_keine_gdw`, `nachschuss_besteht_gdw`, `nachschuss_verteilung_summe_le`,
  `austritt_gdw_ohne_zustimmung`):** Ist die Pflicht im Vertrag vereinbart, besteht sie. Sonst steht ‚keine Pflicht‘ schon fest, sobald eine der beiden Voraussetzungen feststehend fehlt
  (Feststehend schlägt offen), und die Pflicht besteht nur, wenn beide feststehen. Die Verteilung nach Kapitalanteilen verteilt nie mehr als den beschlossenen Betrag (Abrunden je Anteil: Lesart des
  Ausgangsmoduls) und weist bei Kapitalanteilen mit Summe null nur zu, wenn nichts zu verteilen ist (`nachschuss_ohne_anteile_nur_ohne_betrag`; sonst `offen`). Ein Austrittsrecht nach Satz 2 gibt es nur für einen, der weder zugestimmt noch geleistet hat.

## Ausgewiesene Entfaltungen (keine Befunde)

* `pflichtziffern_immer_erforderlich`, `nachschuss_vertrag_besteht`, `nachschuss_verteilung_laenge`: Sie entfalten die Definitionen.
* `mitwirkung_ohne_abrede` (ohne Vereinbarung ein gleiches Gewicht je Gesellschafter), `einbringung_ohne_abrede_verschieden` (die beiden Einbringungsarten ergeben ohne Abrede verschiedene Zuordnungen),
  `verzicht_nie_wirksam_festgestellt` (`verzichtAufAustrittWirksam` ist nie `ja`): Sie entfalten die Definitionen.

## Mutationstest

Für dieses Modul nicht gelaufen: `tools/mutiere.py` mutiert Definitionen, und dieses Modul hat keine eigenen. Die Sätze wurden nicht gegen Mutanten des Ausgangsmoduls geprüft; dessen Mutationstest steht dort.

## Nicht modelliert

* Keine neuen Stellen: Alle Stellen sind im Ausgangsmodul zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106 bis 109 UGB (Allaussagen), Fragen zur offenen Gesellschaft | `vollstaendig_mono_anmeldung`, `alle_angemeldet_fremde_unerheblich`, `beteiligung_offen_gdw`, `nachschuss_keine_gdw`, `nachschuss_verteilung_summe_le`

namespace AustrianLawLean.UGB.OGAnmeldungBeteiligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 106: Vollständigkeit der Anmeldung -/

/-- Ausgewiesen als Entfaltung von `anmeldungVollstaendig` (Hilfssatz): Die Fehlliste ist genau dann leer, wenn jede erforderliche Ziffer
    in der Anmeldung steht. -/
theorem fehlend_leer_gdw (l m : List Nat) : (l.filter (fun n => !m.contains n)) = [] ↔ ∀ n ∈ l, n ∈ m := by
  rw [List.filter_eq_nil_iff]
  constructor
  · intro h n hn
    have := h n hn
    simpa using this
  · intro h n hn
    simpa using h n hn

/-- **Satz (§ 106 Satz 2, Modell):** Eine Anmeldung ist genau dann vollständig, wenn jede erforderliche Ziffer des § 3 und des § 4 FBG darin vorkommt. -/
theorem anmeldung_vollstaendig_gdw (a : Anmeldung) (v : Vorliegend) :
    anmeldungVollstaendig a v = true ↔
      (∀ n ∈ (erforderlich v).1, n ∈ a.z3) ∧ (∀ n ∈ (erforderlich v).2, n ∈ a.z4) := by
  unfold anmeldungVollstaendig fehlendeTatsachen
  rw [beq_iff_eq, Prod.mk.injEq, fehlend_leer_gdw, fehlend_leer_gdw]

/-- Mehr Tatsachen in der Anmeldung machen eine vollständige Anmeldung nie unvollständig. -/
theorem vollstaendig_mono_anmeldung (a a' : Anmeldung) (v : Vorliegend)
    (h3 : ∀ n ∈ a.z3, n ∈ a'.z3) (h4 : ∀ n ∈ a.z4, n ∈ a'.z4)
    (h : anmeldungVollstaendig a v = true) : anmeldungVollstaendig a' v = true := by
  rw [anmeldung_vollstaendig_gdw] at h ⊢
  exact ⟨fun n hn => h3 n (h.1 n hn), fun n hn => h4 n (h.2 n hn)⟩

/-- Je weniger ‚gegebenenfalls‘ geforderte Tatsachen vorliegen, desto weniger muss die Anmeldung enthalten: Ist sie für mehr vorliegende Tatsachen vollständig,
    ist sie es auch für weniger. -/
theorem vollstaendig_mono_vorliegend (a : Anmeldung) (v v' : Vorliegend)
    (h3 : ∀ n ∈ v'.z3, n ∈ v.z3) (h4 : ∀ n ∈ v'.z4, n ∈ v.z4)
    (h : anmeldungVollstaendig a v = true) : anmeldungVollstaendig a v' = true := by
  rw [anmeldung_vollstaendig_gdw] at h ⊢
  refine ⟨fun n hn => h.1 n ?_, fun n hn => h.2 n ?_⟩
  · simp only [erforderlich, List.mem_append, List.mem_filter] at hn ⊢
    rcases hn with hn | ⟨hn, hc⟩
    · exact Or.inl hn
    · exact Or.inr ⟨hn, by simpa using h3 n (by simpa using hc)⟩
  · simp only [erforderlich, List.mem_filter] at hn ⊢
    exact ⟨hn.1, by simpa using h4 n (by simpa using hn.2)⟩

/-- Ausgewiesen als Entfaltung der Definition: Die sieben Pflichtziffern des § 3 FBG (2, 3, 4, 5, 7, 8, 16) sind für jeden Fall erforderlich, gleich welche bedingten Tatsachen vorliegen. -/
theorem pflichtziffern_immer_erforderlich (v : Vorliegend) :
    ∀ n ∈ [2, 3, 4, 5, 7, 8, 16], n ∈ (erforderlich v).1 := by
  intro n hn
  simp only [erforderlich, List.mem_append]
  exact Or.inl hn

/-- Beispiel zu `pflichtziffern_immer_erforderlich` und `vollstaendig_mono_anmeldung`: Eine Anmeldung mit den Pflichtziffern ist ohne bedingte Tatsachen vollständig und
    bleibt es, wenn eine weitere Ziffer dazukommt; fehlt eine Pflichtziffer, ist sie es auch bei erweiterter Liste um andere Ziffern nicht. -/
example :
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16], []⟩ ⟨[], []⟩ = true ∧
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 16, 9], []⟩ ⟨[], []⟩ = true ∧
    anmeldungVollstaendig ⟨[2, 3, 4, 5, 7, 8, 9], []⟩ ⟨[], []⟩ = false := by
  decide

/-! ## § 107: Anmeldung durch sämtliche Gesellschafter, Zeichnung -/

/-- **Satz (§ 107 Abs 1, Modell):** Die Anmeldung ist genau dann von sämtlichen Gesellschaftern bewirkt, wenn jeder Gesellschafter unter den Anmeldenden ist. -/
theorem alle_angemeldet_gdw (gesellschafter anmelder : List Nat) :
    alleHabenAngemeldet gesellschafter anmelder = true ↔ ∀ g ∈ gesellschafter, g ∈ anmelder := by
  simp [alleHabenAngemeldet]

/-- Weitere Anmelder (auch Fremde) schaden nie: Haben alle Gesellschafter angemeldet, gilt das auch für eine längere Liste von Anmeldenden. -/
theorem alle_angemeldet_mono (gesellschafter anmelder extra : List Nat)
    (h : alleHabenAngemeldet gesellschafter anmelder = true) :
    alleHabenAngemeldet gesellschafter (anmelder ++ extra) = true := by
  rw [alle_angemeldet_gdw] at h ⊢
  intro g hg
  exact List.mem_append_left _ (h g hg)

/-- Fremde ersetzen keinen Gesellschafter: Fehlt ein Gesellschafter unter den Anmeldenden, ist die Anmeldung nicht von sämtlichen bewirkt, auch wenn beliebig viele
    Personen anmelden, die keine Gesellschafter sind. -/
theorem alle_angemeldet_fremde_unerheblich (gesellschafter anmelder : List Nat) (g : Nat)
    (hg : g ∈ gesellschafter) (hfehlt : g ∉ anmelder) :
    alleHabenAngemeldet gesellschafter anmelder = false := by
  cases h : alleHabenAngemeldet gesellschafter anmelder
  · rfl
  · exact absurd ((alle_angemeldet_gdw _ _).1 h g hg) hfehlt

/-- Beispiel zu `alle_angemeldet_fremde_unerheblich`: Gesellschafter 3 fehlt, auch mit zwei Fremden (7, 8) bleibt die Anmeldung unvollständig. -/
example : alleHabenAngemeldet [1, 2, 3] [1, 2, 7, 8] = false := by decide

/-- **Satz (§ 107 Abs 2, Modell):** Zeichnungspflichtig sind im Modell genau die Gesellschafter mit dem Merkmal ‚soll vertreten‘ (§ 107 Abs 2 sagt nichts über andere); ihre Zahl ist (trivial) nicht größer als die der Gesellschafter. -/
theorem zeichnungspflichtige_teilmenge (gesellschafter : List (Nat × Bool)) :
    (∀ n, n ∈ zeichnungspflichtige gesellschafter ↔ (n, true) ∈ gesellschafter) ∧
    (zeichnungspflichtige gesellschafter).length ≤ gesellschafter.length := by
  refine ⟨fun n => ?_, ?_⟩
  · simp only [zeichnungspflichtige, List.mem_map, List.mem_filter]
    constructor
    · rintro ⟨⟨a, b⟩, ⟨hm, hb⟩, rfl⟩
      have hb' : b = true := hb
      subst hb'
      exact hm
    · intro h
      exact ⟨(n, true), ⟨h, rfl⟩, rfl⟩
  · simp only [zeichnungspflichtige, List.length_map]
    exact List.length_filter_le _ _

/-! ## § 108: Vorrang des Gesellschaftsvertrags -/

/-- **Satz (§ 108, Modell):** Die Regel des § 108 gibt es genau für die §§ 109 bis 122; für jede andere Vorschrift sagt § 108 nichts (`none`, nicht ‚Gesetz‘). -/
theorem quelle_gdw_bereich (p : Nat) (a b : Bool) :
    (quelleP108 p a b).isSome = true ↔ (109 ≤ p ∧ p ≤ 122) := by
  unfold quelleP108
  by_cases h1 : 109 ≤ p <;> by_cases h2 : p ≤ 122 <;> simp [h1, h2]

/-- Ausgewiesen als Entfaltung der Definition: Im Bereich der §§ 109 bis 122 geht eine Vorschrift, die Abweichungen selbst ausschließt, dem Vertrag vor. -/
theorem quelle_zwingend_gesetz (p : Nat) (a : Bool) (h1 : 109 ≤ p) (h2 : p ≤ 122) :
    quelleP108 p a true = some .gesetz := by
  simp [quelleP108, h1, h2]

/-- Ausgewiesen als Entfaltung der Definition: Im Bereich der §§ 109 bis 122 gilt ohne abweichende Regelung im Vertrag das Gesetz, auch bei einer zwingenden Vorschrift. -/
theorem quelle_ohne_abrede_gesetz (p : Nat) (z : Bool) (h1 : 109 ≤ p) (h2 : p ≤ 122) :
    quelleP108 p false z = some .gesetz := by
  simp [quelleP108, h1, h2]

/-- Ausgewiesen als Entfaltung der Definition: Das Hilfsmittel `massgeblich` nimmt die vertragliche Regel, wenn es sie gibt (ob der Vertrag zulässig abweicht, regelt `quelleP108`); fehlt sie, die gesetzliche. -/
theorem massgeblich_vertrag_vor_gesetz {α : Type} (v g : α) :
    massgeblich (some v) g = v ∧ massgeblich (none : Option α) g = g := ⟨rfl, rfl⟩

/-- Beispiel zu `massgeblich_vertrag_vor_gesetz`: auch die vertragliche Regel ‚null‘ geht der gesetzlichen Regel ‚fünf‘ vor. -/
example : massgeblich (some 0) 5 = 0 ∧ massgeblich (none : Option Nat) 5 = 5 := by decide

/-! ## § 109 Abs 1: Beteiligung -/

/-- Ausgewiesen (Hilfssatz): Ist jede Option einer Liste `some`, verliert `filterMap id` kein Element. -/
theorem filterMap_id_length (l : List (Option Nat)) (h : l.all Option.isSome = true) :
    (l.filterMap id).length = l.length := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    cases x with
    | none => simp at h
    | some v => simp [ih h.2]

/-- **Satz (§ 109 Abs 1, Modell, Lesart des Ausgangsmoduls zu ‚im Zweifel‘):** Die Beteiligung ist genau dann `offen`, wenn ein Beitrag keinen bestimmten Wert hat. -/
theorem beteiligung_offen_gdw (beitraege : List Beitrag) :
    beteiligung beitraege = .offen ↔ ∃ b ∈ beitraege, b.kapitalanteil = none := by
  have key : (beitraege.map Beitrag.kapitalanteil).all Option.isSome = true ↔
      ¬ ∃ b ∈ beitraege, b.kapitalanteil = none := by
    rw [List.all_eq_true]
    constructor
    · rintro h ⟨b, hb, hn⟩
      have := h b.kapitalanteil (List.mem_map_of_mem hb)
      simp [hn] at this
    · intro h x hx
      obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hx
      cases hk : b.kapitalanteil with
      | none => exact absurd ⟨b, hb, hk⟩ h
      | some _ => rfl
  unfold beteiligung
  dsimp only
  split
  next hs =>
    have hne := key.1 hs
    simp only [hne, iff_false]
    split <;> simp
  next hs =>
    have : ∃ b ∈ beitraege, b.kapitalanteil = none := by
      exact Classical.byContradiction fun hne => hs (key.2 hne)
    simp [this]

/-- Bei lauter Einlagen (bestimmter Wert je Beitrag) ist die Beteiligung nie offen. -/
theorem beteiligung_nie_offen_nur_einlagen (ws : List Nat) :
    beteiligung (ws.map Beitrag.einlage) ≠ .offen := by
  intro h
  obtain ⟨b, hb, hn⟩ := (beteiligung_offen_gdw _).1 h
  obtain ⟨w, _, rfl⟩ := List.mem_map.1 hb
  simp [Beitrag.kapitalanteil] at hn

/-- Nach Kapitalanteilen wird nur bei positiver Summe geteilt; der Nenner ist die Summe der Zähler, und es gibt je Beitrag einen Zähler. -/
theorem beteiligung_kapital_summe (beitraege : List Beitrag) (z : List Nat) (n : Nat)
    (h : beteiligung beitraege = .nachKapitalanteilen z n) :
    n = z.sum ∧ 0 < n ∧ z.length = beitraege.length := by
  unfold beteiligung at h
  dsimp only at h
  split at h
  next hs =>
    split at h
    next h0 => cases h
    next h0 =>
      injection h with hz hn
      subst hz; subst hn
      refine ⟨rfl, Nat.pos_of_ne_zero (by simpa using h0), ?_⟩
      have := filterMap_id_length _ hs
      simpa using this
  next hs => cases h

/-- Gleiche Teile gibt es nur, wenn die Summe der bestimmten Werte null ist (bei natürlichen Zahlen: alle Werte null); die Zahl der Teile ist die Zahl der Beiträge. -/
theorem beteiligung_gleiche_teile_summe_null (beitraege : List Beitrag) (k : Nat)
    (h : beteiligung beitraege = .gleicheTeile k) :
    k = beitraege.length ∧ ((beitraege.map Beitrag.kapitalanteil).filterMap id).sum = 0 := by
  unfold beteiligung at h
  dsimp only at h
  split at h
  next hs =>
    split at h
    next h0 =>
      injection h with hk
      exact ⟨hk.symm, by simpa using h0⟩
    next h0 => cases h
  next hs => cases h

/-- Ausgewiesen als Entfaltung von `mitwirkungsausmass`: Ohne Vereinbarung hat jeder Gesellschafter das gleiche Gewicht 1 (§ 109 Abs 2 Satz 1). -/
theorem mitwirkung_ohne_abrede (n : Nat) :
    (mitwirkungsausmass none n).length = n ∧ ∀ w ∈ mitwirkungsausmass none n, w = 1 := by
  refine ⟨by simp [mitwirkungsausmass, massgeblich], ?_⟩
  intro w hw
  simp [mitwirkungsausmass, massgeblich] at hw
  exact hw.2

/-- Ausgewiesen als Entfaltung von `sacheBeiAufloesung`: Ohne Abrede führen die beiden Einbringungsarten zu verschiedenen Zuordnungen (RS0022088); mit Abrede gilt sie in beiden. -/
theorem einbringung_ohne_abrede_verschieden :
    sacheBeiAufloesung .quoadSortem none ≠ sacheBeiAufloesung .quoadUsum none ∧
    ∀ (e : Einbringung) (z : Zuordnung), sacheBeiAufloesung e (some z) = z := by
  refine ⟨by decide, fun e z => ?_⟩
  cases e <;> rfl

/-! ## § 109 Abs 3 und 4: Nachschüsse -/

/-- Ausgewiesen als Entfaltung der Definition: Ist die Nachschusspflicht im Vertrag vereinbart, besteht sie, gleich wie die beiden Wertungen ausgehen (Annahme des Ausgangsmoduls). -/
theorem nachschuss_vertrag_besteht (a b : Wertung) : nachschusspflicht true a b = .besteht := by
  simp [nachschusspflicht]

/-- **Feststehend schlägt offen (§ 109 Abs 4 Satz 1, Modell):** Ohne Vereinbarung im Vertrag steht ‚keine Pflicht‘ genau dann fest, wenn die Stimmenmehrheit oder die Unmöglichkeit der
    Fortführung feststehend fehlt; ein offenes Merkmal ändert daran nichts. -/
theorem nachschuss_keine_gdw (a b : Wertung) :
    nachschusspflicht false a b = .keine ↔ (a = .nein ∨ b = .nein) := by
  cases a <;> cases b <;> simp [nachschusspflicht, Wertung.und]

/-- Ohne Vereinbarung besteht die Pflicht genau dann, wenn beide Voraussetzungen feststehen. -/
theorem nachschuss_besteht_gdw (a b : Wertung) :
    nachschusspflicht false a b = .besteht ↔ (a = .ja ∧ b = .ja) := by
  cases a <;> cases b <;> simp [nachschusspflicht, Wertung.und]

/-- Hilfssatz: Die abgerundeten Anteile `betrag * k / c` einer Liste ergeben zusammen höchstens `betrag * Summe / c`. -/
theorem nachschuss_anteile_summe_le (betrag c : Nat) (l : List Nat) :
    (l.map (fun k => betrag * k / c)).sum ≤ betrag * l.sum / c := by
  induction l with
  | nil => simp
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : betrag * k / c + betrag * ks.sum / c ≤ (betrag * k + betrag * ks.sum) / c := by
      by_cases hc : c = 0
      · simp [hc]
      · rw [Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero hc)]
        have a1 := Nat.div_mul_le_self (betrag * k) c
        have a2 := Nat.div_mul_le_self (betrag * ks.sum) c
        rw [Nat.add_mul]
        omega
    have h2 : betrag * (k + ks.sum) = betrag * k + betrag * ks.sum := Nat.mul_add _ _ _
    rw [h2]
    omega

/-- **Satz (§ 109 Abs 4 Satz 1, Modell, Lesart Abrunden):** Die Verteilung der Nachschüsse nach Kapitalanteilen verteilt nie mehr als den beschlossenen Betrag. -/
theorem nachschuss_verteilung_summe_le (betrag : Nat) (kap xs : List Nat) (h : nachschussVerteilung betrag kap = .zugewiesen xs) :
    xs.sum ≤ betrag := by
  unfold nachschussVerteilung at h
  split at h
  · cases h
  injection h with h; subst h
  refine Nat.le_trans (nachschuss_anteile_summe_le betrag kap.sum kap) ?_
  by_cases hc : kap.sum = 0
  · simp [hc]
  · exact Nat.le_of_eq (Nat.mul_div_cancel betrag (Nat.pos_of_ne_zero hc))

/-- Ausgewiesen als Entfaltung der Definition: Die Verteilung hat je Kapitalanteil genau einen Betrag. -/
theorem nachschuss_verteilung_laenge (betrag : Nat) (kap xs : List Nat) (h : nachschussVerteilung betrag kap = .zugewiesen xs) :
    xs.length = kap.length := by
  unfold nachschussVerteilung at h
  split at h
  · cases h
  injection h with h; subst h
  simp

/-- **Satz (§ 109 Abs 4 Satz 1, Modell):** Ein beschlossener Betrag verschwindet nie bei Kapitalanteilen, die zusammen null ergeben: Zugewiesen wird dann nur, wenn nichts zu verteilen ist. -/
theorem nachschuss_ohne_anteile_nur_ohne_betrag (betrag : Nat) (kap xs : List Nat) (h : nachschussVerteilung betrag kap = .zugewiesen xs)
    (hs : kap.sum = 0) : betrag = 0 := by
  unfold nachschussVerteilung at h
  split at h
  · cases h
  rename_i hc
  simp [hs] at hc
  exact hc

/-- **Satz (§ 109 Abs 4 Satz 2, Modell):** Der Satz liefert genau dann ein Ergebnis (`some`), wenn der Gesellschafter weder zugestimmt noch geleistet hat; sonst gibt er nichts
    (`none`, nicht ‚nein‘). Ob die Frist angemessen ist, bleibt die Wertung im Ergebnis. -/
theorem austritt_gdw_ohne_zustimmung (z g : Bool) (w : Wertung) :
    (austrittNachSatz2 z g w).isSome = true ↔ (z = false ∧ g = false) := by
  cases z <;> cases g <;> simp [austrittNachSatz2]

/-- Ausgewiesen als Entfaltung von `verzichtAufAustrittWirksam`: Der Verzicht ist nie als wirksam festgestellt (`ja`). -/
theorem verzicht_nie_wirksam_festgestellt (b : Bool) : verzichtAufAustrittWirksam b ≠ .ja := by
  cases b <;> simp [verzichtAufAustrittWirksam]

/-- Beispiele zu den Allsätzen des Abschnitts: 60 und 40 Kapitalanteile verteilen 1001 Cent auf 600 und 400 (Rest 1 bleibt unverteilt, Summe unter dem Betrag); mit
    Vereinbarung gilt die Pflicht auch bei fehlender Mehrheit; ohne sie schlägt ein feststehendes ‚nein‘ eine offene Wertung. -/
example :
    nachschussVerteilung 1001 [60, 40] = .zugewiesen [600, 400] ∧ [600, 400].sum = 1000 ∧ nachschussVerteilung 1001 [0, 0] = .offen ∧
    nachschusspflicht true .nein .nein = .besteht ∧ nachschusspflicht false .offen .nein = .keine ∧
    nachschusspflicht false .offen .ja = .offen ∧ austrittNachSatz2 true false .ja = none := by
  decide

end AustrianLawLean.UGB.OGAnmeldungBeteiligung
