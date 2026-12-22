import AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte

/-!
# Allaussagen zu §§ 262 bis 264 UGB: Zuordnung des Unterschiedsbetrags, Folgewert, Anteilsprobe

Fassung: wie `AnteilmaessigeKonsolidierungAssoziierte` (RIS, geltende Fassung vom 16. Dezember 2026, UGB (Gesetzesnummer `10001702`): § 262 (`NOR12021982`), § 263 (`NOR40167696`), § 264 (`NOR40167697`)).
Das Ausgangsmodul prüft die Zuordnung des Unterschiedsbetrags (§ 264 Abs 2) und den Folgewert (Abs 4) an Einzelwerten; dieses Modul beweist sie für alle Beträge und alle Listen von Posten.
Der Wortlaut der Normen steht im Ausgangsmodul; hier wird nichts Neues zitiert. Keine Rechtsprechung (unter ‚UGB §N‘ ist nichts verzeichnet).

**Lesarten des Ausgangsmodells** (nicht des Gesetzes; § 264 Abs 2 Satz 1 sagt weder die Reihenfolge noch das Vorzeichen bei Schulden): Zuordnung der Reihe nach, höchstens bis zum Mehrwert, nur bei gleichem Vorzeichen. Gegenlesart zum Vorzeichen (‚höher oder niedriger‘): Auch entgegengesetzte Mehrwerte werden zugeordnet; dann ist der Rest im Allgemeinen ein anderer (Beispiel in `Fragen.AssoziierteAllaussagen`). Der Unterschiedsbetrag abzüglich der Summe aller Mehrwerte ist er nur, solange die Deckelung (höchstens bis zum Mehrwert und bis zum Restbetrag) nicht greift. Die Formeln zum Rest unten gelten nur für die Lesart des Modells.

## Befunde

* **Der Rest hängt nicht von der Reihenfolge ab (`rest_pos_formel`, `rest_neg_formel`, `rest_perm_pos`, `rest_perm_neg`):** Im Modell verbleibt bei positivem Unterschiedsbetrag `u` genau `max 0 (u - S)`, wobei `S` die Summe der positiven Mehrwerte ist (negative Mehrwerte ordnen nichts zu); bei negativem Unterschiedsbetrag spiegelbildlich `min 0 (u - T)` mit der Summe `T` der negativen Mehrwerte. Daraus folgt für jede Umordnung der Posten dasselbe Ergebnis. Die Frage nach der Reihenfolge, die der Text offen lässt (Abschnitt ‚Spannungen‘ des Ausgangsmoduls), ändert damit **im Modell** den Rest nicht, nur die Verteilung auf die einzelnen Posten.
* **Der Rest bleibt auf der Seite des Unterschiedsbetrags (`rest_grenzen_pos`, `rest_grenzen_neg`):** Aus einem positiven Unterschiedsbetrag wird nie ein negativer Rest und umgekehrt; der Rest ist dem Betrag nach nie größer als der Ausgangsbetrag. Jeder weitere Posten lässt den Rest höchstens schrumpfen (`rest_anfuegen_pos`, `rest_anfuegen_neg`).
* **Wann nichts übrig bleibt (`rest_pos_formel`, `restart_keiner_gdw`):** Bei positivem Unterschiedsbetrag verbleibt genau dann nichts (`restart = .keiner`), wenn die positiven Mehrwerte zusammen den Unterschiedsbetrag erreichen (nicht nur übersteigen: bei Gleichheit bleibt null).
* **Zuordnung im Einzelnen (`zugeordnet_null_gdw`, `zugeordnet_vorzeichen`, `zugeordnet_grenzen_neg`):** Es wird genau dann etwas zugeordnet, wenn Unterschiedsbetrag und Mehrwert dasselbe Vorzeichen haben und beide nicht null sind; der zugeordnete Betrag hat dieses Vorzeichen.
* **Folgewert (`folgewert_anti_ausschuettung`, `folgewert_mono_veraenderung`, `folgewert_ausschuettung_gleich_veraenderung`; Rechenregel, im Modell):** Mehr Ausschüttung lässt den Wertansatz nicht steigen, mehr Eigenkapitalveränderung lässt ihn nicht sinken; wird genau die Veränderung ausgeschüttet, bleibt der Wertansatz unverändert (ohne die Fortschreibung zugeordneter Unterschiedsbeträge nach § 264 Abs 2 Satz 2, die `folgewert` nicht rechnet). Das folgt aus der Lesart des Ausgangsmoduls (Veränderung vor Ausschüttung) und ist als Rechenregel ausgewiesen.
* **Anteilsprobe (`anteilsbetrag_eindeutig`, `anteilsbetrag_existiert_gdw`):** Der Anteil in Promille bestimmt den Betrag eindeutig. Ein ganzzahliger Betrag in Cent, der dem Anteil exakt entspricht, existiert genau dann, wenn `1000` das Produkt aus Gesamtbetrag und Promille teilt. Beispiel: von einem Zwischenergebnis von 1 Cent kann bei 25 % kein Anteil in ganzen Cent exakt weggelassen werden (der Text nennt keine Rundung; das Modell rundet nicht, Lesart des Ausgangsmoduls).

## Nicht modelliert

* Alles, was das Ausgangsmodul nicht modelliert (Verteilung auf die einzelnen Posten über die Summe hinaus, Reihenfolge der Posten bei der Verteilung, Zeitwerte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262 bis 264 UGB, Allaussagen: Rest nach Zuordnung ohne Reihenfolgeabhängigkeit, Folgewert, Anteilsprobe | `rest_pos_formel`, `rest_perm_pos`, `restart_keiner_gdw`, `anteilsbetrag_existiert_gdw`

namespace AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte

open AustrianLawLean.UGB.KonsolidierungZusammenfassung (UnterschiedsbetragArt unterschiedsbetragArt)

/-! ## § 264 Abs 2 Satz 1: Zuordnung des Unterschiedsbetrags für alle Beträge -/

/-- Summe der positiven Mehrwerte (Hilfsgröße der Rechnung). -/
def summePositive (ms : List Int) : Int := (ms.map (fun m => max m 0)).sum

/-- Summe der negativen Mehrwerte (Hilfsgröße der Rechnung, nie positiv). -/
def summeNegative (ms : List Int) : Int := (ms.map (fun m => min m 0)).sum

/-- Ausgewiesen (entfaltet die Definition). -/
theorem summePositive_cons (m : Int) (ms : List Int) : summePositive (m :: ms) = max m 0 + summePositive ms := by
  simp [summePositive]

/-- Ausgewiesen (entfaltet die Definition). -/
theorem summeNegative_cons (m : Int) (ms : List Int) : summeNegative (m :: ms) = min m 0 + summeNegative ms := by
  simp [summeNegative]

/-- Die Summe der positiven Mehrwerte ist nie negativ. -/
theorem summePositive_nichtneg (ms : List Int) : 0 ≤ summePositive ms := by
  induction ms with
  | nil => simp [summePositive]
  | cons m ms ih => rw [summePositive_cons]; omega

/-- Die Summe der negativen Mehrwerte ist nie positiv. -/
theorem summeNegative_nichtpos (ms : List Int) : summeNegative ms ≤ 0 := by
  induction ms with
  | nil => simp [summeNegative]
  | cons m ms ih => rw [summeNegative_cons]; omega

/-- Ausgewiesen (entfaltet die Definition): die drei Fälle von `zugeordnet`. -/
theorem zugeordnet_fall (u m : Int) :
    (0 < u → 0 < m → zugeordnet u m = min u m) ∧
    (u < 0 → m < 0 → zugeordnet u m = max u m) ∧
    (¬ (0 < u ∧ 0 < m) → ¬ (u < 0 ∧ m < 0) → zugeordnet u m = 0) :=
  ⟨fun h1 h2 => by unfold zugeordnet; simp [h1, h2],
   fun h1 h2 => by
     have : ¬ (0 < u ∧ 0 < m) := by omega
     unfold zugeordnet; simp [this, h1, h2],
   fun h1 h2 => by unfold zugeordnet; simp [h1, h2]⟩

/-- **Satz (genau wann zugeordnet wird; Lesart des Ausgangsmodells, § 264 Abs 2 Satz 1):** Es wird genau dann nichts zugeordnet, wenn Unterschiedsbetrag und Mehrwert nicht beide positiv und nicht beide negativ sind. -/
theorem zugeordnet_null_gdw (u m : Int) :
    zugeordnet u m = 0 ↔ ¬ (0 < u ∧ 0 < m) ∧ ¬ (u < 0 ∧ m < 0) := by
  obtain ⟨f1, f2, f3⟩ := zugeordnet_fall u m
  by_cases h1 : 0 < u ∧ 0 < m
  · rw [f1 h1.1 h1.2]; omega
  · by_cases h2 : u < 0 ∧ m < 0
    · rw [f2 h2.1 h2.2]; omega
    · rw [f3 h1 h2]; simp [h1, h2]

/-- **Satz (Vorzeichen):** Der zugeordnete Betrag hat das Vorzeichen des Unterschiedsbetrags (oder ist null), und er überschreitet den Unterschiedsbetrag dem Betrag nach nicht. -/
theorem zugeordnet_vorzeichen (u m : Int) :
    (0 ≤ u → 0 ≤ zugeordnet u m ∧ zugeordnet u m ≤ u) ∧
    (u ≤ 0 → u ≤ zugeordnet u m ∧ zugeordnet u m ≤ 0) := by
  obtain ⟨f1, f2, f3⟩ := zugeordnet_fall u m
  by_cases h1 : 0 < u ∧ 0 < m
  · rw [f1 h1.1 h1.2]; omega
  · by_cases h2 : u < 0 ∧ m < 0
    · rw [f2 h2.1 h2.2]; omega
    · rw [f3 h1 h2]; omega

/-- **Satz (negativer Fall der Grenzen):** Bei negativem Unterschiedsbetrag und negativem Mehrwert liegt der zugeordnete Betrag zwischen beiden und null (Gegenstück zu `assoz_zuordnung_grenzen`). -/
theorem zugeordnet_grenzen_neg (u m : Int) (hu : u < 0) (hm : m < 0) :
    u ≤ zugeordnet u m ∧ m ≤ zugeordnet u m ∧ zugeordnet u m ≤ 0 := by
  rw [(zugeordnet_fall u m).2.1 hu hm]; omega

/-- Hilfssatz: Summe über eine Umordnung (Lean-Core hat ihn für `Int` nicht). -/
theorem summe_perm (ms ns : List Int) (h : ms.Perm ns) : ms.sum = ns.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- Ausgewiesen (entfaltet die Definition): ein Schritt der Zuordnung. -/
theorem rest_cons (u m : Int) (ms : List Int) :
    restNachZuordnung u (m :: ms) = restNachZuordnung (u - zugeordnet u m) ms := rfl

/-- Ausgewiesen (entfaltet die Definition): ohne Posten bleibt der Unterschiedsbetrag. -/
theorem rest_nil (u : Int) : restNachZuordnung u [] = u := rfl

/-- **Satz (Rest, positiver Unterschiedsbetrag, geschlossene Form):** Bei `0 ≤ u` verbleibt `max 0 (u - S)` mit der Summe `S` der positiven Mehrwerte. -/
theorem rest_pos_formel (u : Int) (ms : List Int) (hu : 0 ≤ u) :
    restNachZuordnung u ms = max 0 (u - summePositive ms) := by
  induction ms generalizing u with
  | nil => simp [restNachZuordnung, summePositive]; omega
  | cons m ms ih =>
    have hz : u - zugeordnet u m = max 0 (u - max m 0) := by
      obtain ⟨f1, _, f3⟩ := zugeordnet_fall u m
      by_cases h1 : 0 < u ∧ 0 < m
      · rw [f1 h1.1 h1.2]; omega
      · rw [f3 h1 (by omega)]; omega
    have := summePositive_nichtneg ms
    rw [rest_cons, hz, ih _ (by omega), summePositive_cons]
    omega

/-- **Satz (Rest, negativer Unterschiedsbetrag, geschlossene Form):** Bei `u ≤ 0` verbleibt `min 0 (u - T)` mit der Summe `T` der negativen Mehrwerte. -/
theorem rest_neg_formel (u : Int) (ms : List Int) (hu : u ≤ 0) :
    restNachZuordnung u ms = min 0 (u - summeNegative ms) := by
  induction ms generalizing u with
  | nil => simp [restNachZuordnung, summeNegative]; omega
  | cons m ms ih =>
    have hz : u - zugeordnet u m = min 0 (u - min m 0) := by
      obtain ⟨_, f2, f3⟩ := zugeordnet_fall u m
      by_cases h2 : u < 0 ∧ m < 0
      · rw [f2 h2.1 h2.2]; omega
      · rw [f3 (by omega) h2]; omega
    have := summeNegative_nichtpos ms
    rw [rest_cons, hz, ih _ (by omega), summeNegative_cons]
    omega

/-- **Satz (Reihenfolge, positiver Unterschiedsbetrag):** Jede Umordnung der Posten lässt den Rest unverändert (im Modell; zur Reihenfolge sagt § 264 Abs 2 Satz 1 nichts). -/
theorem rest_perm_pos (u : Int) (ms ns : List Int) (hu : 0 ≤ u) (h : ms.Perm ns) :
    restNachZuordnung u ms = restNachZuordnung u ns := by
  rw [rest_pos_formel u ms hu, rest_pos_formel u ns hu]
  have : summePositive ms = summePositive ns := by
    unfold summePositive; exact summe_perm _ _ (h.map _)
  rw [this]

/-- **Satz (Reihenfolge, negativer Unterschiedsbetrag):** Wie `rest_perm_pos` für `u ≤ 0`. -/
theorem rest_perm_neg (u : Int) (ms ns : List Int) (hu : u ≤ 0) (h : ms.Perm ns) :
    restNachZuordnung u ms = restNachZuordnung u ns := by
  rw [rest_neg_formel u ms hu, rest_neg_formel u ns hu]
  have : summeNegative ms = summeNegative ns := by
    unfold summeNegative; exact summe_perm _ _ (h.map _)
  rw [this]

/-- **Satz (Grenzen des Rests, positiv):** Der Rest liegt zwischen null und dem Unterschiedsbetrag. -/
theorem rest_grenzen_pos (u : Int) (ms : List Int) (hu : 0 ≤ u) :
    0 ≤ restNachZuordnung u ms ∧ restNachZuordnung u ms ≤ u := by
  have hS := summePositive_nichtneg ms
  rw [rest_pos_formel u ms hu]; omega

/-- **Satz (Grenzen des Rests, negativ):** Der Rest liegt zwischen dem Unterschiedsbetrag und null. -/
theorem rest_grenzen_neg (u : Int) (ms : List Int) (hu : u ≤ 0) :
    u ≤ restNachZuordnung u ms ∧ restNachZuordnung u ms ≤ 0 := by
  have hT := summeNegative_nichtpos ms
  rw [rest_neg_formel u ms hu]; omega

/-- **Satz (ein weiterer Posten, positiv):** Ein angefügter Posten lässt den Rest höchstens schrumpfen. -/
theorem rest_anfuegen_pos (u : Int) (ms : List Int) (m : Int) (hu : 0 ≤ u) :
    restNachZuordnung u (ms ++ [m]) ≤ restNachZuordnung u ms := by
  rw [rest_pos_formel u _ hu, rest_pos_formel u _ hu]
  have : summePositive (ms ++ [m]) = summePositive ms + max m 0 := by
    simp [summePositive, List.map_append, List.sum_append]
  omega

/-- **Satz (ein weiterer Posten, negativ):** Ein angefügter Posten lässt den Rest (dem Betrag nach) höchstens schrumpfen. -/
theorem rest_anfuegen_neg (u : Int) (ms : List Int) (m : Int) (hu : u ≤ 0) :
    restNachZuordnung u ms ≤ restNachZuordnung u (ms ++ [m]) := by
  rw [rest_neg_formel u _ hu, rest_neg_formel u _ hu]
  have : summeNegative (ms ++ [m]) = summeNegative ms + min m 0 := by
    simp [summeNegative, List.map_append, List.sum_append]
  omega

/-- **Satz (wann nichts übrig bleibt):** Bei positivem Unterschiedsbetrag verbleibt genau dann kein Rest (`.keiner`), wenn die positiven Mehrwerte zusammen den Unterschiedsbetrag erreichen. -/
theorem restart_keiner_gdw (u : Int) (ms : List Int) (hu : 0 < u) :
    restart u ms = .keiner ↔ u ≤ summePositive ms := by
  unfold restart unterschiedsbetragArt
  rw [rest_pos_formel u ms (by omega)]
  have hS := summePositive_nichtneg ms
  by_cases h : max 0 (u - summePositive ms) = 0
  · simp only [h, ite_true]
    exact ⟨fun _ => by omega, fun _ => trivial⟩
  · have h' : 0 < max 0 (u - summePositive ms) := by omega
    simp only [h, h', ite_true, ite_false]
    constructor
    · intro hh; cases hh
    · intro hh; omega

/-- Beispiel zu `rest_perm_pos` und `restart_keiner_gdw`: 100 mit den Mehrwerten 30, −20, 50 und in anderer Reihenfolge; positive Summe 80, Rest 20 (Geschäftswert); mit 60 statt 30 genau 110 ≥ 100, Rest null. -/
example :
    restNachZuordnung 100 [30, -20, 50] = 20 ∧ restNachZuordnung 100 [50, 30, -20] = 20 ∧
    summePositive [30, -20, 50] = 80 ∧ restart 100 [30, -20, 50] = .geschaeftswert ∧
    restart 100 [60, -20, 50] = .keiner ∧ restart 100 [50, 50] = .keiner ∧ restart 100 [50, 49] = .geschaeftswert := by decide

/-- Beispiel zu `rest_neg_formel`: −100 mit den Mehrwerten −30, 40, −50: negative Summe −80, Rest −20 (Passivposten). -/
example :
    restNachZuordnung (-100) [-30, 40, -50] = -20 ∧ restNachZuordnung (-100) [-50, -30, 40] = -20 ∧
    summeNegative [-30, 40, -50] = -80 ∧ restart (-100) [-30, 40, -50] = .passivposten := by decide

/-! ## § 264 Abs 4 Satz 1: Folgewert -/

/-- **Satz (Rechenregel, ausgewiesen):** Mehr Ausschüttung lässt den Wertansatz nicht steigen. -/
theorem folgewert_anti_ausschuettung (v e a a' : Int) (h : a ≤ a') : folgewert v e a' ≤ folgewert v e a := by
  unfold folgewert; omega

/-- **Satz (Rechenregel, ausgewiesen):** Eine größere Eigenkapitalveränderung lässt den Wertansatz nicht sinken. -/
theorem folgewert_mono_veraenderung (v e e' a : Int) (h : e ≤ e') : folgewert v e a ≤ folgewert v e' a := by
  unfold folgewert; omega

/-- **Satz (Rechenregel, ausgewiesen):** Wird genau die Eigenkapitalveränderung ausgeschüttet, bleibt der Wertansatz unverändert (Lesart: Veränderung vor Ausschüttung; Annahme: kein zugeordneter Unterschiedsbetrag ist nach § 264 Abs 2 Satz 2 fortzuschreiben, `folgewert` rechnet ihn nicht). -/
theorem folgewert_ausschuettung_gleich_veraenderung (v e : Int) : folgewert v e e = v := by
  unfold folgewert; omega

example : folgewert 1000 200 200 = 1000 ∧ folgewert 1000 200 250 = 950 ∧ folgewert 1000 250 200 = 1050 := by decide

/-! ## § 262 Abs 1, § 264 Abs 5 Satz 4: Anteilsprobe -/

/-- **Satz (Eindeutigkeit):** Zu Gesamtbetrag und Anteil gibt es höchstens einen exakten Betrag (für jeden Gesamtbetrag und jeden Anteil, auch null). -/
theorem anteilsbetrag_eindeutig (b b' g : Int) (p : Nat)
    (h : anteilsbetragKorrekt b g p = true) (h' : anteilsbetragKorrekt b' g p = true) : b = b' := by
  unfold anteilsbetragKorrekt at h h'
  simp only [decide_eq_true_eq] at h h'
  omega

/-- **Satz (Existenz):** Ein ganzzahliger Betrag, der dem Anteil exakt entspricht, existiert genau dann, wenn 1000 das Produkt aus Gesamtbetrag und Promille teilt (das Modell rundet nicht; der Text nennt keine Rundung). -/
theorem anteilsbetrag_existiert_gdw (g : Int) (p : Nat) :
    (∃ b : Int, anteilsbetragKorrekt b g p = true) ↔ (1000 : Int) ∣ g * (p : Int) := by
  unfold anteilsbetragKorrekt
  simp only [decide_eq_true_eq]
  constructor
  · rintro ⟨b, hb⟩; exact ⟨b, by omega⟩
  · rintro ⟨k, hk⟩; exact ⟨k, by omega⟩

/-- Beispiel zu `anteilsbetrag_existiert_gdw`: Von 100 Cent sind 25 % genau 25 Cent; von 1 Cent ist 25 % kein ganzer Cent (kein Betrag erfüllt die Probe, etwa weder 0 noch 1). -/
example : anteilsbetragKorrekt 25 100 250 = true ∧ anteilsbetragKorrekt 0 1 250 = false ∧ anteilsbetragKorrekt 1 1 250 = false ∧ ¬ (1000 : Int) ∣ 1 * 250 := by decide

end AustrianLawLean.UGB.AnteilmaessigeKonsolidierungAssoziierte
