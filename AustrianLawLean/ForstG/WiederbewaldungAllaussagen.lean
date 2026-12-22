import AustrianLawLean.ForstG.Wiederbewaldung

/-!
# Forstgesetz 1975: Allaussagen zur Wiederbewaldungsfrist und zum Großkahlhieb (§ 13 Abs 2, 5, 6, 8; § 82 Abs 1 und 2)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 13 (`NOR40029310`), § 82 (`NOR12132213`), unverändert gegenüber dem Modul
`ForstG.Wiederbewaldung`, auf dessen Definitionen dieses Modul aufbaut. `ForstG.Wiederbewaldung` prüft nur einzelne Werte (Jahre 2026 bis 2034, vier Rechtecke); hier stehen
die Aussagen für **alle** Eingaben.

Zitate:
* **§ 13 Abs 2 ForstG:** „Die Wiederbewaldung gilt als rechtzeitig, wenn die hiezu erforderlichen Maßnahmen (Saat oder Pflanzung) bis längstens Ende des fünften, dem Entstehen der Kahlfläche oder Räumde nachfolgenden Kalenderjahres ordnungsgemäß
  durchgeführt wurden.“
* **§ 82 Abs 2 ForstG:** „Ein Großkahlhieb gemäß Abs. 1 lit. b liegt vor, wenn die entstehende Kahlfläche a) bei einer Breite bis zu 50 Meter
  über eine Länge von 600 Metern hinausgeht oder b) bei einer Breite über 50 Meter ein Ausmaß von 2 ha überschreitet. Hiebei sind angrenzende Kahlflächen oder noch nicht gesicherte Verjüngungen ohne Rücksicht auf die Eigentumsgrenzen anzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Aussagen folgen aus den Zahlen des Wortlauts und, beim Großkahlhieb, aus der Untergrenze des Rechtssatzes. Die Abfragen zu `ForstG.Wiederbewaldung` (VwGH, ForstG 1975 § 17 und § 1a) ergaben nichts zur Fristrechnung. Zu § 82 (Review, `ris.py judikatur "ForstG 1975 §82" --gericht Vwgh --text`, drei Treffer):

* **VwGH 2003/10/0223 (Rechtssatz, 3. 10. 2008, ECLI:AT:VWGH:2008:2003100223.X01):** Ein Großkahlhieb im Hochwald liegt nach § 82 Abs 2 nur bei Kahlflächen vor, die einen halben Hektar übersteigen (sinngemäß; Wortlaut des Rechtssatzes in `ForstG.Wiederbewaldung`). `istGrosskahlhieb` enthält diese Untergrenze.
* VwGH 87/10/0126 (Rechtssatz): Das Verbot gilt auch für hiebsunreife Bestände; ohne Einfluss auf die Sätze.

## Modellannahmen

* **Rechteck (Anwendung):** Die Sätze über Rechtecke (`istGrosskahlhieb b l (b * l)`) wenden § 82 Abs 2 auf eine rechteckige Kahlfläche an, deren Fläche Breite mal Länge ist. Das Gesetz sagt nicht, wie bei unregelmäßigen Flächen „Breite“ und „Länge“ zu messen sind; das ist offen
  und hier nicht entschieden.
* **Untergrenze von einem halben Hektar (Rechtsprechung):** `istGrosskahlhieb` verlangt nach VwGH 2003/10/0223 mehr als 5 000 m²; der Wortlaut allein steht in `istGrosskahlhiebWortlaut`. Ein Streifen bis 5 000 m² ist im Modell kein Großkahlhieb, auch wenn er länger als 600 m ist.
* **Anrechnung (Lesart):** Dass angrenzende Kahlflächen und nicht gesicherte Verjüngungen (Satz 2) Länge und Fläche nur vergrößern, ist die Lesart des Modells (`grosskahlhieb_anrechnung_mono`); wie das Maß dann gemessen wird, regelt das Gesetz nicht.
* **Fristrechnung:** Wie in `ForstG.Wiederbewaldung` (Kalenderjahre, Verlängerung als Eingabe).
* **Ein Verlängerungsgrund:** Die Sätze über die Höchstfrist nehmen die Frist nach Abs 2 (Saat oder Pflanzung) mit **einem** Verlängerungsgrund (Abs 5 oder Abs 6). Ob die
  Verlängerung wegen Notlage (Abs 5, „die gemäß den Abs. 2 und 3 vorgeschriebenen Wiederbewaldungsfristen“) zu einer nach Abs 6 verlängerten Frist hinzutreten kann, sagt der Text nicht
  ausdrücklich; das ist hier nicht entschieden. Die Naturverjüngung (Abs 3 und 4, Zeitraum von zehn Jahren) ist nicht modelliert. Die Verlängerung wegen Notlage gilt nach Abs 5 Satz 2 nicht für Wälder, auf die die §§ 21, 25 Abs 1 und 27 Abs 1 anzuwenden sind (nicht modelliert, siehe `ForstG.Wiederbewaldung`); für sie ist `notlage_spaetestens_jahr_plus_7` nur eine nicht erreichbare Obergrenze, und »beide Grenzen werden erreicht« gilt im Modell.

## Befunde

* **Das Fristende ist genau Jahr + 5 + Verlängerung (`rechtzeitig_gdw`):** Eine Maßnahme ist rechtzeitig genau dann, wenn ihr Jahr nicht nach Entstehungsjahr + 5 + Verlängerung liegt; das Jahr danach ist für jede Eingabe zu spät (`verspaetet_gdw`).
* **Höchstens sieben bzw. zehn Jahre nach dem Beginnjahr (`notlage_spaetestens_jahr_plus_7`, `schaden_spaetestens_jahr_plus_10`; Frist nach Abs 2, ein Verlängerungsgrund, siehe Modellannahmen):** Gemessen vom Beginnjahr Y der Frist endet sie mit zulässiger Verlängerung spätestens im Jahr Y + 7 (Notlage, Abs 5) bzw. Y + 10 (großflächiger Schaden, Abs 6); beide Grenzen werden erreicht. Y ist das Entstehungsjahr der Kahlfläche, bei Abs 6 aber das Jahr der Beendigung der Schadholzaufarbeitung (Abs 6 Satz 1); vom Jahr des Schadens aus kann es also später werden.
* **Ein Großkahlhieb kann klein sein, ein Hieb von 3 ha keiner (`grosskahlhieb_kleine_flaeche`, `kein_grosskahlhieb_flaeche_max`; die Beispiele stehen als `example`):** Für Rechtecke ist ein Streifen von 10 m mal 601 m (6 010 m²) ein Großkahlhieb, 8 m mal 625 m (5 000 m²) keiner, ein Rechteck von 50 m mal 600 m (30 000 m²) nicht. Die Fläche allein entscheidet bei einer Breite bis 50 m nicht
  (lit a stellt auf die Länge ab; die Untergrenze des Rechtssatzes kommt dazu). Für Rechtecke über 5 000 m² ist jede Länge über 600 m bei jeder Breite ein Großkahlhieb (`laenge_ueber_600`, Anwendung auf Rechtecke); bei einer unregelmäßigen Fläche mit angegebener Fläche unter 2 ha und Breite über 50 m gilt das nicht. Ein Rechteck, das nur nach dem Wortlaut ein Großkahlhieb ist, ist bei ganzen Metern höchstens 8 m breit (`untergrenze_nur_schmale_streifen`).
* **Breiter wird nie besser (`grosskahlhieb_breite_mono`):** Für Rechtecke gleicher Länge macht eine größere Breite aus einem Großkahlhieb nie einen Nicht-Großkahlhieb, obwohl die Regel bei 50 m von der Länge auf die Fläche wechselt (Anwendung auf Rechtecke).

## Nicht modelliert

* Unregelmäßige Kahlflächen, die Messung von Breite und Länge, der Begriff des Hochwalds, die Ausnahmebewilligung nach § 82 Abs 3 im Einzelnen, die Kahlhiebe nach Abs 1 lit a (siehe `ForstG.Wiederbewaldung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 2, 5, 6, 8, § 82 Abs 1 und 2 ForstG (Allaussagen) | `rechtzeitig_gdw`, `notlage_spaetestens_jahr_plus_7`, `grosskahlhieb_kleine_flaeche`, `grosskahlhieb_breite_mono`, `untergrenze_nur_schmale_streifen`

namespace AustrianLawLean.ForstG.WiederbewaldungAllaussagen

open AustrianLawLean.ForstG.Wiederbewaldung

/-! ## Fristende (§ 13 Abs 2, 5, 6) -/

/-- § 13 Abs 2 ForstG: Eine Maßnahme im Jahr `m` ist rechtzeitig genau dann, wenn `m` höchstens das fünfte dem Entstehungsjahr `b` nachfolgende Kalenderjahr plus die Verlängerung `v` ist (für alle Jahre; Anwendung der Definition
    `fristEndeJahr` mit der Lesart des Wortlauts zum fünften nachfolgenden Kalenderjahr, ausgewiesen). -/
theorem rechtzeitig_gdw (b v m : Nat) : rechtzeitig b v m = true ↔ m ≤ b + 5 + v := by
  unfold rechtzeitig fristEndeJahr
  simp only [decide_eq_true_eq]

/-- Das Jahr nach dem Fristende ist für jede Eingabe zu spät, und jedes spätere auch: nicht rechtzeitig genau dann, wenn `m ≥ b + 6 + v`. -/
theorem verspaetet_gdw (b v m : Nat) : rechtzeitig b v m = false ↔ b + 6 + v ≤ m := by
  have h := rechtzeitig_gdw b v m
  cases e : rechtzeitig b v m <;> simp [e] at h ⊢ <;> omega

/-- Ein späteres Entstehungsjahr verschiebt das Fristende nie nach vorne (für alle Jahre). -/
theorem rechtzeitig_beginn_mono (b b' v m : Nat) (h : b ≤ b') (e : rechtzeitig b v m = true) : rechtzeitig b' v m = true := by
  rw [rechtzeitig_gdw] at *
  omega

/-- Beispiel zu `rechtzeitig_gdw` und `verspaetet_gdw`: Kahlfläche 2026, keine Verlängerung: 2031 ist rechtzeitig, 2032 zu spät. -/
example : rechtzeitig 2026 0 2031 = true ∧ rechtzeitig 2026 0 2032 = false :=
  ⟨(rechtzeitig_gdw 2026 0 2031).2 (by decide), (verspaetet_gdw 2026 0 2032).2 (by decide)⟩

/-- Mit zulässiger Verlängerung wegen Notlage (Abs 5, höchstens zwei Jahre) ist eine Maßnahme spätestens im Jahr `b + 7` rechtzeitig (für alle `b`, `v`, `m`; Frist nach Abs 2 mit diesem einen
    Verlängerungsgrund, siehe Modellannahmen). -/
theorem notlage_spaetestens_jahr_plus_7 (b v m : Nat) (hv : verlaengerungZulaessig .notlage v = true) (e : rechtzeitig b v m = true) : m ≤ b + 7 := by
  simp only [verlaengerungZulaessig, hoechstverlaengerungJahre] at hv
  replace hv := of_decide_eq_true hv
  rw [rechtzeitig_gdw] at e
  omega

/-- Mit zulässiger Verlängerung wegen großflächigen Schadens (Abs 6, höchstens fünf Jahre) ist eine Maßnahme spätestens im Jahr `b + 10` rechtzeitig; dabei ist `b` das Beginnjahr der Frist,
    bei Abs 6 das Jahr der Beendigung der Schadholzaufarbeitung (Satz 1). Ein Verlängerungsgrund; ob eine Verlängerung nach Abs 5 hinzutreten kann, ist nicht entschieden (siehe Modellannahmen). -/
theorem schaden_spaetestens_jahr_plus_10 (b v m : Nat) (hv : verlaengerungZulaessig .grossflaechigerSchaden v = true) (e : rechtzeitig b v m = true) : m ≤ b + 10 := by
  simp only [verlaengerungZulaessig, hoechstverlaengerungJahre] at hv
  replace hv := of_decide_eq_true hv
  rw [rechtzeitig_gdw] at e
  omega

/-- Die Grenzen sind scharf (Beginnjahr 2026): Notlage: 2033 rechtzeitig, 2034 nicht; großflächiger Schaden: 2036 rechtzeitig, 2037 nicht. Die Obergrenzen werden also erreicht. -/
example :
    verlaengerungZulaessig .notlage 2 = true ∧ rechtzeitig 2026 2 2033 = true ∧ rechtzeitig 2026 2 2034 = false ∧
    verlaengerungZulaessig .grossflaechigerSchaden 5 = true ∧ rechtzeitig 2026 5 2036 = true ∧ rechtzeitig 2026 5 2037 = false := by decide

/-- Bei Abs 6 beginnt die Frist erst mit dem Ende der Schadholzaufarbeitung: Endet sie im Jahr 2027 nach einem Sturm im Jahr 2026, ist eine Pflanzung im Jahr 2032 ohne Verlängerung rechtzeitig (`beginnJahr` = 2027), vom Sturmjahr
    aus gezählt wäre sie es nicht (zwei Auswertungen; `rechtzeitig_beginn_mono` sagt nur, dass ein späterer Beginn nie schadet). -/
example : rechtzeitig 2027 0 2032 = true ∧ rechtzeitig 2026 0 2032 = false := by decide

/-! ## Wiederbewaldungspflicht und gesicherte Verjüngung (§ 13 Abs 1, 8) -/

/-- § 1a Abs 7, § 13 Abs 1 ForstG: Wiederzubewalden ist genau dann, wenn kein Bewuchs besteht oder die Überschirmung unter 30 % liegt (für alle Überschirmungen; Definitionssatz, ausgewiesen: entfaltet `waldzustand` und `wiederbewaldungspflichtig`). -/
theorem pflichtig_gdw (u : Nat) (bewuchs : Bool) :
    wiederbewaldungspflichtig (waldzustand u bewuchs) = true ↔ (bewuchs = false ∨ u < 30) := by
  unfold waldzustand wiederbewaldungspflichtig
  cases bewuchs <;> by_cases h : u < 30 <;> simp [h]

/-- Eine geringere Überschirmung hebt die Pflicht nie auf: Besteht sie bei `u`, besteht sie bei jedem kleineren `u'`. -/
theorem pflichtig_mono (u u' : Nat) (bewuchs : Bool) (h : u' ≤ u) (e : wiederbewaldungspflichtig (waldzustand u bewuchs) = true) :
    wiederbewaldungspflichtig (waldzustand u' bewuchs) = true := by
  rw [pflichtig_gdw] at *
  rcases e with e | e
  · exact Or.inl e
  · exact Or.inr (by omega)

/-- Beispiel zu `pflichtig_gdw` und `pflichtig_mono`: Mit Bewuchs und 29 % Überschirmung ist wiederzubewalden, mit 30 % nicht; mit 20 % erst recht. -/
example : wiederbewaldungspflichtig (waldzustand 29 true) = true ∧ wiederbewaldungspflichtig (waldzustand 30 true) = false ∧
    wiederbewaldungspflichtig (waldzustand 20 true) = true :=
  ⟨(pflichtig_gdw 29 true).2 (Or.inr (by decide)), by decide, pflichtig_mono 29 20 true (by decide) (by decide)⟩

/-- § 13 Abs 8 ForstG: Mehr Wachstumsperioden machen eine gesicherte Verjüngung nie ungesichert (für alle Periodenzahlen). -/
theorem gesichert_mono (p p' : Nat) (a g : Bool) (h : p ≤ p') (e : verjuengungGesichert p a g = true) : verjuengungGesichert p' a g = true := by
  unfold verjuengungGesichert at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨by omega, e.1.2⟩, e.2⟩

/-- Beispiel zu `gesichert_mono`: Mit ausreichender Pflanzenzahl und ohne erkennbare Gefährdung ist eine Verjüngung nach zwei Wachstumsperioden nicht gesichert, nach drei schon, nach fünf also auch. -/
example : verjuengungGesichert 2 true true = false ∧ verjuengungGesichert 5 true true = true :=
  ⟨by decide, gesichert_mono 3 5 true true (by decide) (by decide)⟩

/-! ## Großkahlhieb (§ 82 Abs 1 und 2) -/

/-- § 82 Abs 2 lit a ForstG, Rechteck: Bis 50 m Breite ist ein Rechteck genau dann ein Großkahlhieb, wenn die Länge über 600 m hinausgeht und die Fläche über 5 000 m² liegt (VwGH 2003/10/0223; für alle Längen; Definitionssatz, ausgewiesen: entfaltet `istGrosskahlhieb`). -/
theorem grosskahlhieb_schmal (b l : Nat) (h : b ≤ 50) : istGrosskahlhieb b l (b * l) = true ↔ (600 < l ∧ 5000 < b * l) := by
  unfold istGrosskahlhieb istGrosskahlhiebWortlaut
  simp [h]

/-- § 82 Abs 2 lit b ForstG, Rechteck: Über 50 m Breite ist ein Rechteck genau dann ein Großkahlhieb, wenn die Fläche 2 ha (20 000 m²) überschreitet; die Länge allein spielt keine Rolle (Definitionssatz, ausgewiesen: entfaltet `istGrosskahlhieb`). -/
theorem grosskahlhieb_breit (b l : Nat) (h : 50 < b) : istGrosskahlhieb b l (b * l) = true ↔ 20000 < b * l := by
  unfold istGrosskahlhieb istGrosskahlhiebWortlaut
  have : ¬ b ≤ 50 := by omega
  simp [this]
  omega

/-- Jede Länge über 600 m ist bei jeder Breite ein Großkahlhieb, wenn die Rechteckfläche über einem halben Hektar liegt (VwGH 2003/10/0223; ohne diese Bedingung falsch, siehe `untergrenze_unterschied`). -/
theorem laenge_ueber_600 (b l : Nat) (h : 600 < l) (hf : 5000 < b * l) : istGrosskahlhieb b l (b * l) = true := by
  by_cases hb : b ≤ 50
  · exact (grosskahlhieb_schmal b l hb).2 ⟨h, hf⟩
  · have hb' : 50 < b := by omega
    rw [grosskahlhieb_breit b l hb']
    have : 51 * 601 ≤ b * l := Nat.mul_le_mul (by omega) (by omega)
    omega

/-- Beispiel zu `laenge_ueber_600`: 9 m mal 601 m (5 409 m²). -/
example : istGrosskahlhieb 9 601 (9 * 601) = true := laenge_ueber_600 9 601 (by decide) (by decide)

/-- Wortlaut und Rechtssatz gehen bei Rechtecken nur bei schmalen Streifen auseinander: Ist ein Rechteck nach dem Wortlaut ein Großkahlhieb, mit der Untergrenze aber nicht, so ist es höchstens 8 m breit und länger als 600 m (für alle Maße). -/
theorem untergrenze_nur_schmale_streifen (b l : Nat) (w : istGrosskahlhiebWortlaut b l (b * l) = true) (n : istGrosskahlhieb b l (b * l) = false) : b ≤ 8 ∧ 600 < l := by
  have hf : b * l ≤ 5000 := by
    unfold istGrosskahlhieb at n
    simp [w] at n
    omega
  unfold istGrosskahlhiebWortlaut at w
  by_cases hb : b ≤ 50
  · simp [hb] at w
    refine ⟨?_, w⟩
    apply Nat.le_of_lt_succ
    apply Nat.lt_of_not_le
    intro h9
    have : 9 * 601 ≤ b * l := Nat.mul_le_mul h9 (by omega)
    omega
  · simp [hb] at w
    omega

/-- Beispiel zu `untergrenze_nur_schmale_streifen`: 8 m mal 601 m (4 808 m²). -/
example : (8 : Nat) ≤ 8 ∧ 600 < 601 := untergrenze_nur_schmale_streifen 8 601 (by decide) (by decide)

/-- Ein Großkahlhieb kann klein sein: Ist die Rechteckfläche höchstens 2 ha und liegt ein Großkahlhieb vor, so ist das Rechteck höchstens 50 m breit und mindestens 601 m lang (also ein Streifen). -/
theorem grosskahlhieb_kleine_flaeche (b l : Nat) (hf : b * l ≤ 20000) (e : istGrosskahlhieb b l (b * l) = true) : b ≤ 50 ∧ 601 ≤ l := by
  by_cases hb : b ≤ 50
  · have := (grosskahlhieb_schmal b l hb).1 e
    omega
  · have := (grosskahlhieb_breit b l (by omega)).1 e
    omega

/-- Beispiel zu `grosskahlhieb_kleine_flaeche`: 10 m mal 601 m. -/
example : (10 : Nat) ≤ 50 ∧ 601 ≤ 601 := grosskahlhieb_kleine_flaeche 10 601 (by decide) (by decide)

/-- Liegt kein Großkahlhieb vor, so hat das Rechteck höchstens 30 000 m² (3 ha); die Grenze wird von 50 m mal 600 m erreicht (scharf). -/
theorem kein_grosskahlhieb_flaeche_max (b l : Nat) (e : istGrosskahlhieb b l (b * l) = false) : b * l ≤ 30000 := by
  by_cases hb : b ≤ 50
  · by_cases hf : b * l ≤ 5000
    · omega
    have h : ¬ 600 < l := by
      intro h
      have := (grosskahlhieb_schmal b l hb).2 ⟨h, by omega⟩
      simp [e] at this
    have : b * l ≤ 50 * 600 := Nat.mul_le_mul hb (by omega)
    omega
  · have h : ¬ 20000 < b * l := by
      intro h
      have := (grosskahlhieb_breit b l (by omega)).2 h
      simp [e] at this
    omega

/-- Die Beispiele zu den Rechtecksätzen: 1 m mal 601 m (601 m², unter einem halben Hektar) ist kein Großkahlhieb, 10 m mal 601 m (6 010 m²) ist einer, 50 m mal 600 m (30 000 m²) nicht; 51 m mal 393 m (20 043 m²) ist einer, 51 m mal 392 m (19 992 m²) nicht; 400 m mal 51 m (20 400 m²) ist einer; genau 20 000 m² (100 m mal 200 m) sind keiner, 100 m mal 201 m (20 100 m²) einer. -/
example :
    istGrosskahlhieb 1 601 (1 * 601) = false ∧ istGrosskahlhieb 10 601 (10 * 601) = true ∧ istGrosskahlhieb 50 600 (50 * 600) = false ∧
    istGrosskahlhieb 51 393 (51 * 393) = true ∧ istGrosskahlhieb 51 392 (51 * 392) = false ∧
    istGrosskahlhieb 400 51 (400 * 51) = true ∧ istGrosskahlhieb 100 200 (100 * 200) = false ∧ istGrosskahlhieb 100 201 (100 * 201) = true := by decide

/-- Für Rechtecke gleicher Länge wird eine größere Breite nie besser: Aus einem Großkahlhieb wird bei größerer Breite kein Nicht-Großkahlhieb, obwohl die Regel bei 50 m von der Länge zur Fläche wechselt. -/
theorem grosskahlhieb_breite_mono (b b' l : Nat) (h : b ≤ b') (e : istGrosskahlhieb b l (b * l) = true) : istGrosskahlhieb b' l (b' * l) = true := by
  by_cases hb' : b' ≤ 50
  · have hb : b ≤ 50 := by omega
    rw [grosskahlhieb_schmal b l hb] at e
    have : b * l ≤ b' * l := Nat.mul_le_mul_right l h
    exact (grosskahlhieb_schmal b' l hb').2 ⟨e.1, by omega⟩
  · have hl : 20000 < b' * l := by
      by_cases hb : b ≤ 50
      · have e' := (grosskahlhieb_schmal b l hb).1 e
        have : 51 * 601 ≤ b' * l := Nat.mul_le_mul (by omega) (by omega)
        omega
      · have e' := (grosskahlhieb_breit b l (by omega)).1 e
        have : b * l ≤ b' * l := Nat.mul_le_mul_right l h
        omega
    exact (grosskahlhieb_breit b' l (by omega)).2 hl

/-- Ein Beispiel zu `grosskahlhieb_breite_mono`: 50 m mal 601 m ist ein Großkahlhieb, 60 m mal 601 m auch. -/
example : istGrosskahlhieb 50 601 (50 * 601) = true ∧ istGrosskahlhieb 60 601 (60 * 601) = true := by decide

/-- § 82 Abs 2 Satz 2 ForstG (Lesart): Rechnet man angrenzende Kahlflächen oder nicht gesicherte Verjüngungen an, wachsen Länge und Fläche; ein Großkahlhieb bleibt es dann bei gleicher Breite (für alle Längen und Flächen). -/
theorem grosskahlhieb_anrechnung_mono (b l l' f f' : Nat) (hl : l ≤ l') (hf : f ≤ f') (e : istGrosskahlhieb b l f = true) : istGrosskahlhieb b l' f' = true := by
  unfold istGrosskahlhieb istGrosskahlhiebWortlaut at *
  by_cases h : b ≤ 50 <;> simp [h] at e ⊢ <;> omega

/-- Ein Beispiel zur Anrechnung: Eine eigene Fläche von 51 m mal 300 m (15 300 m²) ist kein Großkahlhieb; mit einer angrenzenden Kahlfläche von 6 000 m² (insgesamt 21 300 m²) ist es einer. -/
example : istGrosskahlhieb 51 300 15300 = false ∧ istGrosskahlhieb 51 300 21300 = true := by decide

/-- § 82 Abs 1 lit b und Abs 3 ForstG: Verboten ist ein Kahlhieb genau dann, wenn er im Hochwald liegt, ein Großkahlhieb ist und keine Ausnahme bewilligt wurde (für alle Eingaben; Definitionssatz, ausgewiesen: entfaltet `kahlhieb`). -/
theorem kahlhieb_verboten_gdw (h : Bool) (b l f : Nat) (a : Bool) :
    kahlhieb h b l f a = .verboten ↔ (h = true ∧ istGrosskahlhieb b l f = true ∧ a = false) := by
  unfold kahlhieb
  cases h <;> cases a <;> cases istGrosskahlhieb b l f <;> simp

/-- Mit bewilligter Ausnahme oder außerhalb des Hochwalds ist ein Kahlhieb nach § 82 Abs 1 lit b nie verboten. -/
theorem kahlhieb_nie_verboten (b l f : Nat) :
    (∀ h, kahlhieb h b l f true ≠ .verboten) ∧ (∀ a, kahlhieb false b l f a ≠ .verboten) := by
  constructor
  · intro h
    rw [Ne, kahlhieb_verboten_gdw]
    simp
  · intro a
    rw [Ne, kahlhieb_verboten_gdw]
    simp

end AustrianLawLean.ForstG.WiederbewaldungAllaussagen
