import AustrianLawLean.KHVG.Versicherungssumme

/-!
# Allaussagen zur gesetzlichen Versicherungssumme der Kfz-Haftpflicht (Ergänzung zu `KHVG/Versicherungssumme.lean`)

Fassung: wie `KHVG/Versicherungssumme.lean` (RIS, geltende Fassung am 5. Dezember 2026, KHVG 1994, Gesetzesnummer 10012323: § 9
`NOR40256446`, § 10 `NOR12154635`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. Wortlaut von § 9 Abs 3 bis 6 und
§ 10, die Lesart zu § 9 Abs 4 Z 1 lit b und die Rechtsprechung stehen im Kopf von `KHVG/Versicherungssumme.lean`; hier wird nichts davon neu
behauptet. Die Beispiele dort prüfen einzelne Fahrzeuge und Beträge (`decide`); hier stehen Aussagen **für alle Platzzahlen, Schäden und
Kapitalwerte**.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen)

* **„Je weitere angefangene fünf Plätze“ (`stufen`, § 9 Abs 3 Z 2 und 3):** Bis zur Grenze gibt es keine Stufe (`stufen_null_gdw`); darüber ist die
  Stufenzahl die aufgerundete Zahl der Fünfergruppen (`stufen_angefangen`), und die Zahl springt genau bei Platz Grenze + 1, + 6, + 11, … um
  eins (`stufen_schritt`). Das Modell rechnet damit tatsächlich „angefangene“ und nicht „volle“ Fünfergruppen.
* **Pauschalsumme je Fahrzeugart in geschlossener Form:** Omnibus `pauschal_omnibus` (15 580 000 Euro plus Stufen über 19 Plätze, auch unter 19
  Plätzen mit null Stufen), Lkw `pauschal_lkw` (bis acht Plätze 7 790 000 Euro, darüber wie der Omnibus), Omnibusanhänger
  `pauschal_omnibusanhaenger` (7 790 000 Euro plus Stufen über zehn Plätze), alle anderen Fahrzeuge `pauschal_sonstiges` (immer 7 790 000 Euro,
  gleich bei wie vielen Plätzen).
* **Sprungstellen (`pauschal_omnibus_schritt`, `pauschal_anhaenger_schritt`, `pauschal_lkw_sprung_bei_neun`):** Beim Omnibus steigt die Summe
  vom Platz 19 an bei Platz 20, 25, 30, … (jeweils der erste Platz einer neuen Fünfergruppe über 19) um genau 3 900 000 Euro, sonst nie. Der Omnibusanhänger steigt ab Platz
  11, dann 16, 21, … Der Lkw springt von acht auf neun Plätze um 7 790 000 Euro (Z 4 gegen Z 1).
* **Monotonie in den Plätzen (`pauschal_monoton_plaetze`):** Für jede Fahrzeugart gilt: Mehr Plätze machen die Pauschalsumme nie kleiner.
* **Untergrenze (`pauschal_mindestens`, `gesamtsumme_mindestens`; die Sätze der Pauschalsumme gelten für jeden Wert des Feldes `gefahrgut`, das die Rechnung nicht liest, also nur für Fahrzeuge ohne Gefahrgut im Sinn von Abs 6):** Jedes Fahrzeug hat im Modell eine Pauschalsumme von mindestens 7 790 000 Euro,
  samt Vermögenschäden mindestens 7 870 000 Euro; der Omnibus mit höchstens acht Plätzen hat im Modell das Doppelte des Lkw gleicher Platzzahl
  (`omnibus_lkw`: ab neun Plätzen sind beide gleich; ob ein Omnibus mit so wenigen Plätzen vorkommt, ist nicht geprüft, § 2 KFG nicht gelesen). Das folgt aus dem Wortlaut von Abs 3 Z 1 („Omnibusse mit nicht mehr als 19 Plätzen“, keine Untergrenze)
  und ist Lesart des Wortlauts, nicht Rechtsprechung.
* **Deckung (`gedeckt`):** Der Versicherer deckt nie mehr als den Schaden (`gedeckt_le_schaden`) und nie mehr als die Gesamtsumme
  (`gedeckt_le_gesamtsumme`); mehr Schaden bedeutet nie weniger Deckung (`gedeckt_monoton`). Der Schaden ist **genau dann** voll gedeckt, wenn Personen- und
  Sachschäden zusammen die Pauschalsumme und die Vermögenschäden 80 000 Euro nicht übersteigen (`gedeckt_voll_gdw`). Die Beträge des Abs 4 sind Untergrenzen innerhalb der Pauschalsumme
  („jedenfalls … voll zu decken“), keine Obergrenzen je Schadensart: Ein Personenschaden über dem Personenteil ist gedeckt, solange die Pauschalsumme reicht
  (`gedeckt_ohne_teilgrenzen`; das ist die **Lesart** des Moduls `Versicherungssumme`, `gedeckt` rechnet Personen- und Sachschäden zusammen gegen die
  Pauschalsumme nach Abs 2).
* **Rente (§ 10):** Die gekürzte Rente steht im Verhältnis Restsumme zu Kapitalwert, abgerundet (`rente_verhaeltnis`: `gekürzt · Kapitalwert ≤ Rente · Restsumme <
  (gekürzt + 1) · Kapitalwert`), wächst mit der Restsumme (`rente_monoton_rest`), steigt nie mit höherem Kapitalwert (`rente_antiton_kapitalwert`: eine höhere Kapitalisierung kürzt mehr),
  und ist null, wenn nichts mehr verbleibt und der Kapitalwert positiv ist (`rente_null_ohne_rest`). `rente_verhaeltnis` gilt nur für Restsumme < Kapitalwert. Die Rundung nach unten ist **Lesart** (Beispiel mit Rest: `gekuerzteRente 3 1 10 = 3`) des Moduls (§ 10 sagt dazu nichts).

## Einordnung

Die Sätze zu `stufen`, den Pauschalsummen, den Sprungstellen und der Rente sind Folgerungen aus den Definitionen im Modul `Versicherungssumme`, keine bloßen
Entfaltungen mit `rfl`; die geschlossenen Formen (`pauschal_omnibus` u. a.) entfalten die Definition in je einer Fahrzeugart und sind als **ausgewiesene Entfaltung**
gekennzeichnet. Das Feld `Fahrzeug.gefahrgut` liest keine Definition des Moduls `Versicherungssumme`; § 9 Abs 6 (`gefahrgutSummen`) ist mit `gedeckt` nicht verbunden. Das ist hier nicht
behoben. `gefahrgut_sach_ueber_sachteil` ist nur ein Zahlenvergleich (Abs 6 Z 3 gegen den Sachteil des Abs 4 Z 2) und belegt nicht, dass `gedeckt` Gefahrgut ignoriert; dass `gedeckt` nur für Fahrzeuge ohne Gefahrgut gilt, sagt der Docstring von `gedeckt`.

## Nicht bewiesen

* Die Verordnung nach § 9 Abs 7 Satz 1 und 2, die Verteilung auf mehrere Geschädigte, der Kapitalwert der Rente (alles „Nicht modelliert“ im Modul `Versicherungssumme`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 3 bis 6, § 10 KHVG (Allaussagen) | `stufen_angefangen`, `pauschal_monoton_plaetze`, `gedeckt_voll_gdw`, `rente_verhaeltnis`

namespace AustrianLawLean.KHVG.VersicherungssummeAllaussagen

open AustrianLawLean.KHVG.Versicherungssumme

/-! ## Stufen („je weitere angefangene fünf Plätze“) -/

/-- Keine Stufe bis zur Grenze, ab dem ersten Platz darüber mindestens eine. -/
theorem stufen_null_gdw (p g : Nat) : stufen p g = 0 ↔ p ≤ g := by
  unfold stufen
  omega

/-- Die Stufenzahl ist die **aufgerundete** Zahl der Fünfergruppen über der Grenze: Die Plätze über der Grenze passen in `stufen` Gruppen und nicht in eine weniger (bis zur Grenze ist `stufen` null und die Aussage trivial). -/
theorem stufen_angefangen (p g : Nat) :
    p - g ≤ 5 * stufen p g ∧ 5 * stufen p g < p - g + 5 := by
  unfold stufen
  omega

/-- Die Stufenzahl springt genau dann um eins, wenn der neue Platz der erste einer neuen Fünfergruppe über der Grenze ist (Platz Grenze + 1, + 6, + 11, …). -/
theorem stufen_schritt (p g : Nat) :
    stufen (p + 1) g = stufen p g + (if g ≤ p ∧ (p - g) % 5 = 0 then 1 else 0) := by
  unfold stufen
  split <;> omega

/-- Beispiel: Über 19 Plätzen bringen 20 bis 24 Plätze eine Stufe, 25 zwei, 26 drei (`g = 19`: 20 ist der 1. Platz der ersten Gruppe, 25 der 6. Platz, also der erste der zweiten). -/
example : stufen 19 19 = 0 ∧ stufen 20 19 = 1 ∧ stufen 24 19 = 1 ∧ stufen 25 19 = 2 ∧ stufen 30 19 = 3 := by
  decide

/-! ## Pauschalsumme je Fahrzeugart (ausgewiesene Entfaltung der Definitionen) -/

/-- Omnibus: 15 580 000 Euro plus 3 900 000 Euro je angefangene fünf Plätze über 19 (bis 19 Plätze keine Stufe). Ausgewiesene Entfaltung. -/
theorem pauschal_omnibus (p : Nat) (g : Bool) :
    pauschal { art := .omnibus, plaetze := p, gefahrgut := g } = 1558000000 + 390000000 * stufen p 19 := by
  by_cases h19 : p ≤ 19
  · simp [pauschal, pauschalZ, zusatzStufen, zeile, pauschalGrund, h19, (stufen_null_gdw p 19).2 h19]
  · simp [pauschal, pauschalZ, zusatzStufen, zeile, pauschalGrund, h19]

/-- Lkw: bis acht Plätze 7 790 000 Euro, darüber wie der Omnibus. Ausgewiesene Entfaltung. -/
theorem pauschal_lkw (p : Nat) (g : Bool) :
    pauschal { art := .lkw, plaetze := p, gefahrgut := g } =
      if p ≤ 8 then 779000000 else 1558000000 + 390000000 * stufen p 19 := by
  have h0 : p ≤ 19 → stufen p 19 = 0 := fun h => (stufen_null_gdw p 19).2 h
  by_cases h8 : p ≤ 8
  · simp [pauschal, pauschalZ, zusatzStufen, zeile, pauschalGrund, h8]
  · by_cases h19 : p ≤ 19
    · simp [pauschal, pauschalZ, zusatzStufen, zeile, pauschalGrund, h8, h19, h0 h19]
    · simp [pauschal, pauschalZ, zusatzStufen, zeile, pauschalGrund, h8, h19]

/-- Omnibusanhänger: 7 790 000 Euro plus 3 900 000 Euro je angefangene fünf Plätze über zehn. Ausgewiesene Entfaltung. -/
theorem pauschal_omnibusanhaenger (p : Nat) (g : Bool) :
    pauschal { art := .omnibusanhaenger, plaetze := p, gefahrgut := g } = 779000000 + 390000000 * stufen p 10 := by
  rfl

/-- Alle anderen Fahrzeuge: immer 7 790 000 Euro, gleich bei wie vielen Plätzen. Ausgewiesene Entfaltung. -/
theorem pauschal_sonstiges (p : Nat) (g : Bool) :
    pauschal { art := .sonstiges, plaetze := p, gefahrgut := g } = 779000000 := by
  rfl

/-! ## Sprungstellen und Monotonie -/

/-- Beim Omnibus steigt die Summe von Platz 19 an bei Platz 20, 25, 30, … um genau 3 900 000 Euro, sonst nie. -/
theorem pauschal_omnibus_schritt (p : Nat) (g : Bool) :
    pauschal { art := .omnibus, plaetze := p + 1, gefahrgut := g } =
      pauschal { art := .omnibus, plaetze := p, gefahrgut := g } +
        (if 19 ≤ p ∧ (p - 19) % 5 = 0 then 390000000 else 0) := by
  rw [pauschal_omnibus, pauschal_omnibus, stufen_schritt]
  split <;> omega

/-- Beim Omnibusanhänger steigt die Summe von Platz 10 an bei Platz 11, 16, 21, … um genau 3 900 000 Euro, sonst nie. -/
theorem pauschal_anhaenger_schritt (p : Nat) (g : Bool) :
    pauschal { art := .omnibusanhaenger, plaetze := p + 1, gefahrgut := g } =
      pauschal { art := .omnibusanhaenger, plaetze := p, gefahrgut := g } +
        (if 10 ≤ p ∧ (p - 10) % 5 = 0 then 390000000 else 0) := by
  rw [pauschal_omnibusanhaenger, pauschal_omnibusanhaenger, stufen_schritt]
  split <;> omega

/-- Der Lkw springt von acht auf neun Plätze um 7 790 000 Euro (Z 4 gegen Z 1). -/
theorem pauschal_lkw_sprung_bei_neun (g : Bool) :
    pauschal { art := .lkw, plaetze := 9, gefahrgut := g } =
      pauschal { art := .lkw, plaetze := 8, gefahrgut := g } + 779000000 := by
  rw [pauschal_lkw, pauschal_lkw]
  decide

/-- Der Omnibus hat bis acht Plätze das Doppelte des Lkw gleicher Platzzahl, ab neun Plätzen sind beide gleich (Lesart des Wortlauts von Abs 3 Z 1: keine Untergrenze der Platzzahl für den Omnibus). -/
theorem omnibus_lkw (p : Nat) (g : Bool) :
    pauschal { art := .omnibus, plaetze := p, gefahrgut := g } =
      pauschal { art := .lkw, plaetze := p, gefahrgut := g } + (if p ≤ 8 then 779000000 else 0) := by
  rw [pauschal_omnibus, pauschal_lkw]
  have h0 : p ≤ 8 → stufen p 19 = 0 := fun h => (stufen_null_gdw p 19).2 (by omega)
  by_cases h : p ≤ 8
  · simp [h, h0 h]
  · simp [h]

/-- Für jede Fahrzeugart gilt: Mehr Plätze machen die Pauschalsumme nie kleiner. -/
theorem pauschal_monoton_plaetze (a : Art) (p q : Nat) (g : Bool) (h : p ≤ q) :
    pauschal { art := a, plaetze := p, gefahrgut := g } ≤ pauschal { art := a, plaetze := q, gefahrgut := g } := by
  have hs : ∀ x y z : Nat, x ≤ y → stufen x z ≤ stufen y z := by
    intro x y z hxy
    unfold stufen
    omega
  cases a
  · rw [pauschal_omnibus, pauschal_omnibus]
    have := hs p q 19 h
    omega
  · rw [pauschal_lkw, pauschal_lkw]
    have := hs p q 19 h
    split <;> split <;> omega
  · rw [pauschal_omnibusanhaenger, pauschal_omnibusanhaenger]
    have := hs p q 10 h
    omega
  · rw [pauschal_sonstiges, pauschal_sonstiges]
    exact Nat.le_refl _

/-- Jedes Fahrzeug hat im Modell eine Pauschalsumme von mindestens 7 790 000 Euro. -/
theorem pauschal_mindestens (f : Fahrzeug) : 779000000 ≤ pauschal f := by
  have h := pauschal_ist_summe_der_teile f
  unfold pauschal pauschalZ
  generalize zeile f = z
  have : 779000000 ≤ pauschalGrund z := by cases z <;> decide
  omega

/-- Samt der Summe für bloße Vermögenschäden (Abs 5) mindestens 7 870 000 Euro. -/
theorem gesamtsumme_mindestens (f : Fahrzeug) : 787000000 ≤ gesamtsumme f := by
  have := pauschal_mindestens f
  unfold gesamtsumme vermoegenSumme
  omega

/-- Beispiel: Omnibus mit 20 Plätzen: 19 → 20 steigt um 3 900 000 Euro, 20 → 21 nicht; Lkw mit 8 und 9 Plätzen; ein Omnibus mit 5 Plätzen hat das Doppelte des Lkw mit 5 Plätzen. -/
example :
    pauschal { art := .omnibus, plaetze := 20 } = pauschal { art := .omnibus, plaetze := 19 } + 390000000 ∧
    pauschal { art := .omnibus, plaetze := 21 } = pauschal { art := .omnibus, plaetze := 20 } ∧
    pauschal { art := .lkw, plaetze := 9 } = pauschal { art := .lkw, plaetze := 8 } + 779000000 ∧
    pauschal { art := .omnibus, plaetze := 5 } = pauschal { art := .lkw, plaetze := 5 } + 779000000 := by
  decide

/-! ## Deckung -/

/-- Der Versicherer deckt nie mehr als den Schaden. -/
theorem gedeckt_le_schaden (f : Fahrzeug) (p s v : Nat) : gedeckt f p s v ≤ p + s + v := by
  unfold gedeckt
  omega

/-- Der Versicherer deckt nie mehr als die gesetzliche Gesamtsumme (Pauschalsumme plus 80 000 Euro). -/
theorem gedeckt_le_gesamtsumme (f : Fahrzeug) (p s v : Nat) : gedeckt f p s v ≤ gesamtsumme f := by
  unfold gedeckt gesamtsumme vermoegenSumme
  omega

/-- Mehr Schaden bedeutet nie weniger Deckung. -/
theorem gedeckt_monoton (f : Fahrzeug) (p s v p' s' v' : Nat) (hp : p ≤ p') (hs : s ≤ s') (hv : v ≤ v') :
    gedeckt f p s v ≤ gedeckt f p' s' v' := by
  unfold gedeckt
  omega

/-- Der Schaden ist genau dann voll gedeckt, wenn Personen- und Sachschäden zusammen die Pauschalsumme und die bloßen Vermögenschäden 80 000 Euro nicht übersteigen. -/
theorem gedeckt_voll_gdw (f : Fahrzeug) (p s v : Nat) :
    gedeckt f p s v = p + s + v ↔ (p + s ≤ pauschal f ∧ v ≤ vermoegenSumme) := by
  unfold gedeckt
  omega

/-- Übersteigen Personen- und Sachschäden zusammen die Pauschalsumme nicht (höchstens), sind sie voll gedeckt, **auch wenn der Personenschaden den Personenteil des Abs 4 Z 1 übersteigt**
    (Lesart des Moduls `Versicherungssumme`: Abs 4 nennt Untergrenzen, keine Obergrenzen je Schadensart; Beispiel unten). -/
theorem gedeckt_ohne_teilgrenzen (f : Fahrzeug) (p s : Nat) (h : p + s ≤ pauschal f) :
    gedeckt f p s 0 = p + s := by
  have := (gedeckt_voll_gdw f p s 0).2 ⟨h, by unfold vermoegenSumme; omega⟩
  omega

/-- Beispiel: Pkw, Personenschaden 7 000 000 Euro (über dem Personenteil von 6 450 000 Euro, unter der Pauschalsumme von 7 790 000 Euro): voll gedeckt;
    bei 8 000 000 Euro nur bis zur Pauschalsumme. -/
example :
    gedeckt { art := .sonstiges } 700000000 0 0 = 700000000 ∧
    personenTeil { art := .sonstiges } < 700000000 ∧
    gedeckt { art := .sonstiges } 800000000 0 0 = 779000000 := by
  decide

/-- Gefahrgut (Abs 6 Z 3): Die Summe für Sachschäden insgesamt ist mehr als das Zehnfache des Sachteils des Abs 4 Z 2. Reiner Zahlenvergleich ohne Aussage über `gedeckt`; ausgewiesene Entfaltung. -/
theorem gefahrgut_sach_ueber_sachteil : 10 * sachTeil < gefahrgutSummen.sachInsgesamt := by
  decide

/-! ## Rente (§ 10) -/

/-- Übersteigt der Kapitalwert die Restsumme, gebührt die Rente im Verhältnis Restsumme zu Kapitalwert, abgerundet:
    `gekürzt · Kapitalwert ≤ Rente · Restsumme < (gekürzt + 1) · Kapitalwert`. -/
theorem rente_verhaeltnis (kw rest rente : Nat) (h : rest < kw) :
    gekuerzteRente kw rest rente * kw ≤ rente * rest ∧
    rente * rest < (gekuerzteRente kw rest rente + 1) * kw := by
  have hk : 0 < kw := by omega
  have hn : ¬ kw ≤ rest := by omega
  simp only [gekuerzteRente, hn, ite_false]
  refine ⟨Nat.div_mul_le_self _ _, ?_⟩
  have := Nat.lt_mul_div_succ (rente * rest) hk
  rw [Nat.mul_comm _ kw]
  exact this

/-- Eine größere Restsumme macht die Rente nie kleiner. -/
theorem rente_monoton_rest (kw rest rest' rente : Nat) (h : rest ≤ rest') :
    gekuerzteRente kw rest rente ≤ gekuerzteRente kw rest' rente := by
  by_cases h1 : kw ≤ rest
  · have h2 : kw ≤ rest' := by omega
    simp [gekuerzteRente, h1, h2]
  · by_cases h2 : kw ≤ rest'
    · simp only [gekuerzteRente, h1, h2, ite_true, ite_false]
      have := rente_nie_mehr_als_vereinbart kw rest rente
      simpa [gekuerzteRente, h1] using this
    · simp only [gekuerzteRente, h1, h2, ite_false]
      exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Ein höherer Kapitalwert der Rente kürzt sie nie weniger. -/
theorem rente_antiton_kapitalwert (kw kw' rest rente : Nat) (h : kw ≤ kw') :
    gekuerzteRente kw' rest rente ≤ gekuerzteRente kw rest rente := by
  by_cases h1 : kw ≤ rest
  · simp only [gekuerzteRente, h1, ite_true]
    exact rente_nie_mehr_als_vereinbart kw' rest rente
  · have h2 : ¬ kw' ≤ rest := by omega
    simp only [gekuerzteRente, h1, h2, ite_false]
    exact Nat.div_le_div_left h (by omega)

/-- Verbleibt von der Versicherungssumme nichts mehr, gebührt keine Rente, sofern ihr Kapitalwert positiv ist (bei Kapitalwert 0 gilt die volle Rente, siehe `rente_voll_wenn_kapitalwert_passt`). -/
theorem rente_null_ohne_rest (kw rente : Nat) (h : 0 < kw) : gekuerzteRente kw 0 rente = 0 := by
  have hn : ¬ kw ≤ 0 := by omega
  simp [gekuerzteRente, hn]

/-- Beispiel: Kapitalwert 400 000 Euro, Rente 1000 Euro im Monat (100 000 Cent): Restsumme 300 000 Euro ergibt 75 000 Cent, 350 000 Euro ergeben 87 500 Cent,
    Kapitalwert 500 000 Euro bei Restsumme 300 000 Euro ergeben 60 000 Cent (kürzer), ohne Rest 0. -/
example :
    gekuerzteRente 40000000 30000000 100000 = 75000 ∧
    gekuerzteRente 40000000 35000000 100000 = 87500 ∧
    gekuerzteRente 50000000 30000000 100000 = 60000 ∧
    gekuerzteRente 40000000 0 100000 = 0 ∧
    gekuerzteRente 3 1 10 = 3 := by
  decide

end AustrianLawLean.KHVG.VersicherungssummeAllaussagen
