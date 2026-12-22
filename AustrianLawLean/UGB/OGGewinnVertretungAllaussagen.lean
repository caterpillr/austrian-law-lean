import AustrianLawLean.UGB.OGGewinnVertretung

/-!
# Offene Gesellschaft: Allaussagen zu Ergebnisverteilung, Auszahlung, Entnahme und Gesamthand (§§ 120 bis 124 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 120 (`NOR40069836`), § 121 (`NOR40165284`), § 122 (`NOR40069838`), § 124 (`NOR40069840`).
Dieses Modul ändert keine Definition aus `OGGewinnVertretung`; es beweist dazu Aussagen für alle Eingaben, wo dort nur Einzelwerte mit `decide` geprüft sind.
Zitate (wörtlich, RIS; die vollständigen Zitate stehen im Kopf von `OGGewinnVertretung`):
* **§ 120:** „Am Schluß jedes Geschäftsjahrs wird auf Grund des Jahresabschlusses oder, wenn nach den Vorschriften des Dritten Buches keine Pflicht zur Rechnungslegung besteht, nach den Ergebnissen einer sonstigen Abrechnung der Gewinn oder der Verlust des Jahres ermittelt und für jeden Gesellschafter sein Anteil daran berechnet.“
* **§ 121 Abs 1 Satz 2:** „Enthält der Gesellschaftsvertrag eine abweichende Bestimmung nur über den Anteil am Gewinn oder über den Anteil am Verlust, so gilt sie im Zweifel für Gewinn und Verlust.“
* **§ 121 Abs 3 Satz 2:** „Der diesen Betrag übersteigende Teil des Jahresgewinns wird sodann den Gesellschaftern im Verhältnis ihrer Beteiligung zugewiesen.“
* **§ 122 Abs 1 Satz 2:** „Der Anspruch kann jedoch nicht geltend gemacht werden, soweit die Auszahlung zum offenbaren Schaden der Gesellschaft gereicht, die Gesellschafter ein anderes beschließen oder der Gesellschafter vereinbarungswidrig seine Einlage nicht geleistet hat.“
* **§ 122 Abs 2:** „Im Übrigen ist ein Gesellschafter nicht befugt, ohne Einwilligung der anderen Gesellschafter Entnahmen zu tätigen.“
* **§ 124 Abs 1:** „Soweit im Gesellschaftsvertrag nichts anderes bestimmt ist, kann ein Gesellschafter nicht ohne Zustimmung aller Gesellschafter über seinen Gesellschaftsanteil verfügen.“
* **§ 124 Abs 3 Satz 2:** „Ausgenommen sind die einem Gesellschafter aus der Geschäftsführung zustehenden Ansprüche, soweit deren Befriedigung vor der Auseinandersetzung verlangt werden kann, sowie die Ansprüche auf einen Gewinnanteil oder auf das, was dem Gesellschafter bei der Auseinandersetzung zukommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. RS0061550 (OGH 5Ob308/76 u. a., Rechtssatz aus 1977, also zu einer Zeit vor dem Wortlaut des geltenden § 124 UGB) steht im Kopf von `OGGewinnVertretung`; sie wird hier nur im Satz `verfuegung_nie_ja_ohne_vertrag` (drittes Konjunkt) als **Lesart** angewandt: Der Rechtssatz nennt, was genügt (Zustimmung aller Gesellschafter und des Beitretenden); dass ohne die Zustimmung des Beitretenden `nein` folgt, ist ein Umkehrschluss des Modells, nicht Wortlaut des Rechtssatzes.

## Spannungen

Keine eigenen. Die Wortlautfragen (Rundung, „im Zweifel“, „angemessen“) stehen im Kopf von `OGGewinnVertretung`; die Rundung ist eine **Lesart** des Modells (je Anteil abgerundet, der Rest bleibt unverteilt), und `anteilsbetraege_rest_lt_laenge` zeigt, wie groß dieser Rest höchstens werden kann.

## Befunde

* **Verteilung verteilt nie mehr als den Betrag (`anteilsbetraege_summe_le`, `verteilung_summe_le`):** Für jeden Betrag und jede Liste von Gewichten ist die Summe der Anteile höchstens der Betrag, und der unverteilte Rest ist höchstens `n - 1` Cent bei `n` Gesellschaftern (`anteilsbetraege_rest_lt_laenge`, Annahme: die Gewichtssumme ist nicht null). Die Summe der Anteile ergibt nach dem Modell nicht immer den Betrag (Beispiel nach `anteilsbetraege_rest_lt_laenge`: von 100 Cent auf drei gleiche Gewichte werden 99 verteilt). Sind alle Gewichte null, gibt `verteilung` `offen` (die Rechenfunktion `anteilsbetraege` allein liefert lauter Nullen, `anteilsbetraege_gewichte_null`). Das gilt im Modell mit Abrunden je Anteil (Annahme 1 von `OGGewinnVertretung`, **Lesart**); der Text nennt die Rundung nicht.
* **Gleiche Gewichte, gleiche Anteile (`anteilsbetraege_gleiche_gewichte`):** Bei `n` gleichen Gewichten bekommt jeder Gesellschafter `betrag / n` (abgerundet). Im Ergebnis des Modells hat niemand mehr als der andere.
* **Offene Verteilung (`verteilung_rueckfall_ungleich_offen`):** Die Verteilung ist genau dann offen, wenn für das verteilte Ergebnis keine Bestimmung des Vertrags gilt und nicht alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind, oder wenn alle maßgebenden Gewichte null sind. Für den Gewinn ist das § 121 Abs 2 (angemessen zu berücksichtigen, nicht berechenbar); zum Verlust sagt Abs 2 nichts, dort heißt `offen` nur ‚im Modell nicht geregelt‘. Das gilt auch beim Rückfall aus einer Abrede nur über das andere Ergebnis (`verteilung_rueckfall_ungleich_offen`).
* **Arbeitsgesellschafter (`arbeitsgesellschafter_summe_le`, `arbeitsgesellschafter_rest_ohne_beteiligung`):** Im Modell (Annahme von `OGGewinnVertretung`: ein angemessener Betrag über dem Jahresgewinn wird auf ihn begrenzt, der Text sagt dazu nichts) ist der Betrag für die Arbeitsgesellschafter nie größer als der Jahresgewinn, die Summe aus ihm und dem zugewiesenen Rest nach Beteiligung nie größer als der Jahresgewinn; ergeben die Beteiligungen zusammen null, ist ein Rest `offen`; ohne bestimmten angemessenen Betrag kein Ergebnis.
* **Auszahlbarer Betrag (`auszahlbar_le`, `auszahlbar_punkt_gdw`, `auszahlbar_monoton`):** Die Spanne ist nie umgekehrt und nie größer als der Gewinnanteil; dass sich Einlagenrückstand und Schaden dabei addieren, ist eine **Lesart** des Ausgangsmoduls (der Text reiht die Sperrgründe mit „soweit“ und „oder“); ein Beschluss der Gesellschafter sperrt im Modell alles (**Vereinfachung**: § 122 Abs 1 Satz 2 sagt „soweit“ auch beim Beschluss; ein Teilbeschluss ist nicht modelliert); ohne Beschluss ist die Spanne genau dann ein Punkt, wenn der Schaden entschieden ist (`ja` oder `nein`) oder sein Betrag die Auszahlung nicht verkleinert (mit Beschluss ist sie immer der Punkt (0, 0)); ein größerer Gewinnanteil lässt den auszahlbaren Betrag nie sinken.
* **Entnahme (`entnahme_nein_gdw`, `entnahme_einwilligung_aendert_ja_nicht`, `entnahme_monoton`, `entnahme_ueber_gewinnanteil_nie_ja`):** Lesart des Modells: Eine Entnahme bis zum sicher auszahlbaren Betrag ist der Gewinnanspruch nach Abs 1 und braucht keine Einwilligung (`ja` genau dann, wenn der Betrag darin liegt). Ohne Einwilligung ist eine Entnahme über dem größten möglicherweise auszahlbaren Betrag `nein`, dazwischen (bei offenem Schaden) `offen`; mit Einwilligung ist sie dort höchstens `offen`. Die Einwilligung macht aus einer Entnahme nie ein `ja`, das sie nicht schon ohne sie wäre, und nie ein `nein`; je größer die Entnahme, desto schlechter das Ergebnis (`ja` vor `offen` vor `nein`). Über dem Gewinnanteil ist eine Entnahme nie `ja` (hier wird die Ordnung der Spanne aus `auszahlbar_le` gebraucht).
* **Verfügung über den Anteil (`verfuegung_ja_nur_mit_vertrag`, `verfuegung_nie_ja_ohne_vertrag`, `verfuegung_dritter_ohne_zustimmung_nie_ja`):** Ein `ja` gibt es nur, wenn der Vertrag die Verfügung erlaubt, und nie bei einer Übertragung an einen Dritten, der nicht zustimmt (mit Vertragsklausel dann `offen`); ohne Vertragsabrede höchstens `offen`, bei Übertragung an einen Dritten ohne Zustimmung des Beitretenden `nein` (RS0061550, über den Wortlaut hinaus). Ohne Vertragsabrede und ohne Zustimmung aller nie etwas anderes als `nein`. Dass bei Übertragung an einen Dritten ohne Zustimmung des Beitretenden `nein` folgt, ist ein Umkehrschluss aus RS0061550 (**Lesart**, über den Wortlaut hinaus).

## Ausgewiesene Entfaltungen (keine Befunde)

`verteilung_offen_gdw`, `gewichte_nur_gewinn`, `gewichte_nur_verlust`, `gewichte_beide` (Zweifelsregel: eine Abrede nur über ein Ergebnis gilt im Zweifel auch für das andere, sonst im Modell die Kapitalanteile, **Lesart**),
`arbeitsgesellschafter_none_gdw`, `auszahlbar_beschluss`, `entnahme_ja_gdw`, `verbotUebertragungPfaendung_gdw` (das Verbot des § 124 Abs 3 Satz 1 gilt im Modell genau dann nicht, wenn der Anspruch ein Gewinnanteil, ein
Auseinandersetzungsguthaben oder ein vor der Auseinandersetzung verlangbarer Geschäftsführungsanspruch ist).

**Annahmen:** Wie in `OGGewinnVertretung` (Beträge in Cent, Gewichte in Listen, Abrunden). `verteilung_summe_le` gilt für jede Eingabe; die Schranke für den Rest braucht eine Gewichtssumme ungleich null.

## Nicht modelliert

Wie in `OGGewinnVertretung`: das Gerichtsverfahren des Entzugs (§ 127) und die Bemessung des angemessenen Betrags für Arbeitsgesellschafter. Dazu: ein Teilbeschluss der Gesellschafter (§ 122 Abs 1 Satz 2, „soweit“) und Ausnahmen vom Verbot des § 124 Abs 3 Satz 1 außerhalb des Satzes 2 (etwa durch Vertrag); das Modell nimmt jeden anderen Anspruch als gesperrt. Dieses Modul sagt zu §§ 126 und 127 nichts Neues.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120 bis 122, 124 UGB (Allaussagen: Verteilung höchstens der Betrag, Rest höchstens n - 1 Cent, Zweifelsregel, auszahlbarer Betrag, Entnahme, Verfügung) | `anteilsbetraege_summe_le`, `anteilsbetraege_rest_lt_laenge`, `verteilung_summe_le`, `arbeitsgesellschafter_rest_ohne_beteiligung`, `auszahlbar_le`, `entnahme_monoton`, `verfuegung_nie_ja_ohne_vertrag`

namespace AustrianLawLean.UGB.OGGewinnVertretungAllaussagen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.OGGewinnVertretung
open AustrianLawLean.UGB.OGAnmeldungBeteiligung (massgeblich)

/-! ## § 120: Der Anteil am Ergebnis -/

/-- Hilfssatz: Die auf `S` bezogenen abgerundeten Anteile summieren sich, mit `S` multipliziert, auf höchstens `b` mal die Summe der Gewichte. -/
theorem summe_div_mul_le (l : List Nat) (b S : Nat) :
    (l.map (fun g => b * g / S)).sum * S ≤ b * l.sum := by
  induction l with
  | nil => simp
  | cons g t ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : b * g / S * S ≤ b * g := Nat.div_mul_le_self _ _
    calc (b * g / S + (t.map (fun g => b * g / S)).sum) * S
        = b * g / S * S + (t.map (fun g => b * g / S)).sum * S := Nat.add_mul _ _ _
      _ ≤ b * g + b * t.sum := Nat.add_le_add h1 ih
      _ = b * (g + t.sum) := by rw [Nat.mul_add]

/-- Hilfssatz: Die Anteile und die Reste der Division ergeben zusammen genau `b` mal die Summe der Gewichte. -/
theorem summe_div_mod (l : List Nat) (b S : Nat) :
    (l.map (fun g => b * g / S)).sum * S + (l.map (fun g => b * g % S)).sum = b * l.sum := by
  induction l with
  | nil => simp
  | cons g t ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := Nat.div_add_mod (b * g) S
    -- `S * (b * g / S) + b * g % S = b * g`
    calc (b * g / S + (t.map (fun g => b * g / S)).sum) * S + (b * g % S + (t.map (fun g => b * g % S)).sum)
        = (S * (b * g / S) + b * g % S) + ((t.map (fun g => b * g / S)).sum * S + (t.map (fun g => b * g % S)).sum) := by
          rw [Nat.add_mul, Nat.mul_comm (b * g / S) S]; omega
      _ = b * g + b * t.sum := by rw [h, ih]
      _ = b * (g + t.sum) := by rw [Nat.mul_add]

/-- Hilfssatz: Jeder Rest einer Division durch `S` ist kleiner als `S`, die Summe von `n` Resten also höchstens `n * (S - 1)`. -/
theorem summe_mod_le (l : List Nat) (b S : Nat) (hS : 0 < S) :
    (l.map (fun g => b * g % S)).sum ≤ l.length * (S - 1) := by
  induction l with
  | nil => simp
  | cons g t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have h1 : b * g % S < S := Nat.mod_lt _ hS
    have : (t.length + 1) * (S - 1) = t.length * (S - 1) + (S - 1) := by rw [Nat.add_mul, Nat.one_mul]
    omega

/-- **Satz (§ 120, alle Beträge und Gewichte):** Die Länge der Anteilsliste ist die Zahl der Gewichte (jeder Gesellschafter hat einen Anteil). -/
theorem anteilsbetraege_length (betrag : Nat) (gewichte : List Nat) :
    (anteilsbetraege betrag gewichte).length = gewichte.length := by
  simp [anteilsbetraege]

/-- **Satz (§ 120, alle Beträge und Gewichte; Lesart: Abrunden je Anteil):** Die Anteile ergeben zusammen höchstens den Betrag. Es wird nie mehr verteilt, als da ist. -/
theorem anteilsbetraege_summe_le (betrag : Nat) (gewichte : List Nat) :
    (anteilsbetraege betrag gewichte).sum ≤ betrag := by
  unfold anteilsbetraege
  by_cases h : gewichte.sum = 0
  · rw [h]
    have hs : ∀ l : List Nat, (l.map (fun g => betrag * g / 0)).sum = 0 := by
      intro l; induction l with
      | nil => rfl
      | cons g t ih => simp only [List.map_cons, List.sum_cons]; rw [ih, Nat.div_zero]
    rw [hs]; exact Nat.zero_le _
  · have hpos : 0 < gewichte.sum := Nat.pos_of_ne_zero h
    have h1 := summe_div_mul_le gewichte betrag gewichte.sum
    exact Nat.le_of_mul_le_mul_right (by simpa [Nat.mul_comm] using h1) hpos

/-- Hilfssatz (reine Arithmetik): Aus `x * S + r = betrag * S`, `x ≤ betrag` und `r ≤ n * (S - 1)` mit `0 < n` und `0 < S` folgt `betrag - x < n`. -/
theorem rest_arith (betrag x r S n : Nat) (h1 : x * S + r = betrag * S) (hle : x ≤ betrag) (h2 : r ≤ n * (S - 1))
    (hS : 0 < S) (hn : 0 < n) : betrag - x < n := by
  obtain ⟨p, hp⟩ : ∃ p, betrag = x + p := ⟨betrag - x, by omega⟩
  subst hp
  have h3 : p * S = r := by rw [Nat.add_mul] at h1; omega
  have h4 : n * (S - 1) < n * S := Nat.mul_lt_mul_of_pos_left (by omega) hn
  have h5 : p * S < n * S := by omega
  have : x + p - x = p := by omega
  rw [this]
  exact Nat.lt_of_mul_lt_mul_right h5

/-- **Satz (§ 120, Rest; Lesart: Abrunden je Anteil):** Ist die Summe der Gewichte nicht null, so bleibt höchstens ein Rest unverteilt, der kleiner ist als die Zahl der Gesellschafter
    (der Rest ist höchstens `n - 1` Cent). -/
theorem anteilsbetraege_rest_lt_laenge (betrag : Nat) (gewichte : List Nat) (hS : 0 < gewichte.sum) :
    betrag - (anteilsbetraege betrag gewichte).sum < gewichte.length := by
  have hn : 0 < gewichte.length := by
    cases gewichte with
    | nil => simp at hS
    | cons _ _ => simp
  exact rest_arith betrag _ _ gewichte.sum gewichte.length
    (by have := summe_div_mod gewichte betrag gewichte.sum; unfold anteilsbetraege; omega)
    (anteilsbetraege_summe_le betrag gewichte)
    (summe_mod_le gewichte betrag gewichte.sum hS) hS hn

/-- **Beispiel zu `anteilsbetraege_summe_le` und `anteilsbetraege_rest_lt_laenge`:** 100 Cent auf drei gleiche Gewichte: 99 verteilt, ein Rest von 1 (kleiner als drei). -/
example : (anteilsbetraege 100 [1, 1, 1]).sum = 99 ∧ 100 - (anteilsbetraege 100 [1, 1, 1]).sum = 1 ∧ 1 < [1, 1, 1].length := by decide

/-- **Satz (§ 120, gleiche Gewichte):** Bei `n` gleichen, positiven Gewichten bekommt jeder Gesellschafter dasselbe, nämlich `betrag / n` (abgerundet). -/
theorem anteilsbetraege_gleiche_gewichte (betrag n g : Nat) (hg : 0 < g) :
    ∀ x ∈ anteilsbetraege betrag (List.replicate n g), x = betrag / n := by
  intro x hx
  unfold anteilsbetraege at hx
  simp only [List.mem_map, List.mem_replicate] at hx
  obtain ⟨y, ⟨_, hy⟩, rfl⟩ := hx
  subst hy
  simp only [List.sum_replicate_nat]
  exact Nat.mul_div_mul_right betrag n hg

/-- **Beispiel zu `anteilsbetraege_gleiche_gewichte`:** 1000 Cent auf drei gleiche Gewichte: 333 für jeden. -/
example : anteilsbetraege 1000 (List.replicate 3 7) = [333, 333, 333] := by decide


/-- **Satz (Rechenfunktion, Gewichtssumme null):** `anteilsbetraege` allein liefert bei lauter Gewichten null für jeden den Betrag 0; `verteilung` gibt dafür `offen` (`verteilung_offen_gdw`). -/
theorem anteilsbetraege_gewichte_null (betrag : Nat) (gewichte : List Nat) (h : gewichte.sum = 0) :
    ∀ x ∈ anteilsbetraege betrag gewichte, x = 0 := by
  intro x hx
  unfold anteilsbetraege at hx
  rw [h] at hx
  simp only [List.mem_map] at hx
  obtain ⟨g, _, rfl⟩ := hx
  simp

/-- **Beispiel zu `anteilsbetraege_gewichte_null` und `anteilsbetraege_length`:** Bei Gewichten 0, 0 und 1000 Cent bekommt niemand etwas; es gibt trotzdem zwei Anteile. -/
example : anteilsbetraege 1000 [0, 0] = [0, 0] ∧ (anteilsbetraege 1000 [0, 0]).length = 2 := by decide

/-! ## § 121: Verteilung und Zweifelsregel -/

/-- **Satz (§ 121 Abs 1 und 2, alle Eingaben; ausgewiesen: entfaltet die Definition):** Die Verteilung ist genau dann `offen`, wenn für das verteilte Ergebnis keine Bestimmung des Vertrags gilt (`abredeErfasst`) und
    nicht alle Gesellschafter in gleichem Ausmaß zur Mitwirkung verpflichtet sind, oder wenn alle maßgebenden Gewichte null sind. Für den Gewinn ist das bei ungleicher
    Mitwirkung § 121 Abs 2; zum Verlust sagt Abs 2 nichts, dort heißt `offen` nur ‚im Modell nicht geregelt‘. -/
theorem verteilung_offen_gdw (gleich : Bool) (a : Abweichung) (k : List Nat) (n f : Bool) (betrag : Nat) :
    verteilung gleich a k n f betrag = .offen ↔
      ((abredeErfasst a n f = false ∧ gleich = false) ∨ (gewichte a k n f).sum = 0) := by
  unfold verteilung
  split
  · rename_i h
    simpa using h
  · rename_i h
    simpa using h

/-- **Beispiel zu `verteilung_offen_gdw`:** Ohne Abrede und bei ungleicher Mitwirkung offen, mit Abrede nicht. -/
example : verteilung false .keine [60, 40] false true 1000 = .offen ∧
    verteilung false (.beide [1, 1] [1, 3]) [60, 40] false true 1000 ≠ .offen := by decide

/-- **Beispiel (Abrede nur über das andere Ergebnis):** Bei ungleicher Mitwirkung und einer Abrede nur über den Verlust, die nach feststehendem Willen nur dafür gilt, ist die
    Verteilung des Gewinns offen (§ 121 Abs 2: angemessen zu berücksichtigen), nicht die nach Kapitalanteilen. -/
theorem verteilung_rueckfall_ungleich_offen :
    verteilung false (.nurVerlust [1, 3]) [60, 40] true true 1000 = .offen ∧
    verteilung true (.nurVerlust [1, 3]) [60, 40] true true 1000 = .zugewiesen [600, 400] := by decide

/-- **Satz (§ 121, alle Eingaben):** Was die Verteilung zuweist, ergibt zusammen höchstens den Betrag. -/
theorem verteilung_summe_le (gleich : Bool) (a : Abweichung) (k : List Nat) (n f : Bool) (betrag : Nat) (xs : List Nat)
    (h : verteilung gleich a k n f betrag = .zugewiesen xs) : xs.sum ≤ betrag := by
  unfold verteilung at h
  split at h
  · cases h
  · injection h with h; subst h; exact anteilsbetraege_summe_le _ _

/-- **Beispiel zu `verteilung_summe_le`:** Verteilung von 1000 Cent auf 60 : 40 : 33 ergibt weniger als 1000 (ein Rest bleibt). -/
example : ∃ xs, verteilung true .keine [60, 40, 33] false true 1000 = .zugewiesen xs ∧ xs.sum < 1000 := by
  exact ⟨[451, 300, 248], by decide, by decide⟩

/-- **Satz (§ 121 Abs 1 Satz 2, für jede Abrede nur über den Gewinn; ausgewiesen: entfaltet die Definition):** Für den Gewinn gilt die Abrede immer; für den Verlust gilt sie im Zweifel,
    steht aber fest, dass sie nur für den Gewinn gewollt ist, gelten für den Verlust die Kapitalanteile (Lesart: ohne Abrede nach § 121 Abs 1 Satz 1). -/
theorem gewichte_nur_gewinn (g k : List Nat) (n : Bool) :
    gewichte (.nurGewinn g) k n true = g ∧ gewichte (.nurGewinn g) k n false = (if n then k else g) := by
  cases n <;> simp [gewichte]

/-- **Satz (§ 121 Abs 1 Satz 2, spiegelbildlich, für jede Abrede nur über den Verlust; ausgewiesen: entfaltet die Definition).** -/
theorem gewichte_nur_verlust (v k : List Nat) (n : Bool) :
    gewichte (.nurVerlust v) k n false = v ∧ gewichte (.nurVerlust v) k n true = (if n then k else v) := by
  cases n <;> simp [gewichte]

/-- **Satz (§ 121 Abs 1 Satz 2 und § 108, Abrede über beide; ausgewiesen: entfaltet die Definition):** Das Gewicht richtet sich nur danach, ob Gewinn oder Verlust verteilt wird, nie nach dem vermuteten Willen. -/
theorem gewichte_beide (g v k : List Nat) (n n' f : Bool) :
    gewichte (.beide g v) k n f = gewichte (.beide g v) k n' f := by
  cases f <;> simp [gewichte]

/-- **Beispiel zu `gewichte_nur_verlust` und `gewichte_beide`:** Abrede 1 : 3 nur über den Verlust: für den Gewinn im Zweifel ebenfalls, bei feststehendem Willen die Kapitalanteile; eine Abrede über beide ist vom Willen unabhängig. -/
example : gewichte (.nurVerlust [1, 3]) [60, 40] false true = [1, 3] ∧ gewichte (.nurVerlust [1, 3]) [60, 40] true true = [60, 40] ∧
    gewichte (.beide [1] [2]) [60, 40] true true = gewichte (.beide [1] [2]) [60, 40] false true := by decide

/-- **Beispiel zu `gewichte_nur_gewinn`:** Abrede 1 : 1 nur über den Gewinn; im Zweifel gilt sie auch für den Verlust, bei feststehendem Willen nicht. -/
example : gewichte (.nurGewinn [1, 1]) [60, 40] false false = [1, 1] ∧ gewichte (.nurGewinn [1, 1]) [60, 40] true false = [60, 40] := by decide

/-- **Satz (§ 121 Abs 3, alle Eingaben; im Modell mit Begrenzung auf den Jahresgewinn als Annahme):** Ist der angemessene Betrag bestimmt, so ist der Betrag der Arbeitsgesellschafter höchstens der Jahresgewinn, und der Betrag samt dem Rest nach Beteiligung
    übersteigt ihn nicht; ist er nicht bestimmt, gibt es kein Ergebnis (die Wertung ist keine Zahl). -/
theorem arbeitsgesellschafter_summe_le (j : Nat) (b : Nat) (beteiligung : List Nat) (a : Nat) (v : Verteilung)
    (h : arbeitsgesellschafterZuweisung j (some b) beteiligung = some (a, v)) : a ≤ j ∧ ∀ xs, v = .zugewiesen xs → a + xs.sum ≤ j := by
  unfold arbeitsgesellschafterZuweisung at h
  injection h with h
  injection h with h1 h2
  subst h1; subst h2
  refine ⟨Nat.min_le_right _ _, fun xs hx => ?_⟩
  split at hx
  · cases hx
  injection hx with hx; subst hx
  have := anteilsbetraege_summe_le (j - min b j) beteiligung
  omega

/-- **Satz (§ 121 Abs 3 Satz 2, Gewichtssumme null):** Ergeben die Beteiligungen zusammen null, wird der Rest nur dann als zugewiesen ausgewiesen, wenn keiner bleibt: Der Betrag der
    Arbeitsgesellschafter ist dann der ganze Jahresgewinn. Ein Rest verschwindet nicht. -/
theorem arbeitsgesellschafter_rest_ohne_beteiligung (j b : Nat) (beteiligung : List Nat) (a : Nat) (xs : List Nat)
    (h : arbeitsgesellschafterZuweisung j (some b) beteiligung = some (a, .zugewiesen xs)) (hs : beteiligung.sum = 0) : a = j := by
  unfold arbeitsgesellschafterZuweisung at h
  injection h with h
  injection h with h1 h2
  split at h2
  · cases h2
  rename_i hc
  simp [hs] at hc
  omega

/-- **Beispiel zu `arbeitsgesellschafter_rest_ohne_beteiligung`:** 800 Cent Rest ohne Beteiligung sind `offen`. -/
example : arbeitsgesellschafterZuweisung 1000 (some 200) [0, 0] = some (200, .offen) := by decide

/-- **Satz (§ 121 Abs 3 Satz 1; ausgewiesen: entfaltet die Definition):** Ohne bestimmten angemessenen Betrag gibt es kein Ergebnis, mit ihm immer eines. -/
theorem arbeitsgesellschafter_none_gdw (j : Nat) (b : Option Nat) (beteiligung : List Nat) :
    arbeitsgesellschafterZuweisung j b beteiligung = none ↔ b = none := by
  cases b <;> simp [arbeitsgesellschafterZuweisung]

/-- **Beispiel zu `arbeitsgesellschafter_none_gdw`:** Ohne bestimmten angemessenen Betrag kein Ergebnis, mit ihm eines. -/
example : arbeitsgesellschafterZuweisung 1000 none [1, 1] = none ∧ arbeitsgesellschafterZuweisung 1000 (some 0) [1, 1] ≠ none := by decide

/-- **Beispiel zu `arbeitsgesellschafter_summe_le`:** Der angemessene Betrag 1500 übersteigt den Jahresgewinn 1000; die Zuweisung bleibt bei 1000. -/
example : arbeitsgesellschafterZuweisung 1000 (some 1500) [1, 1] = some (1000, .zugewiesen [0, 0]) := by decide

/-! ## § 122: Auszahlung und Entnahme -/

/-- **Satz (§ 122 Abs 1, alle Eingaben):** Die Spanne des auszahlbaren Betrags ist geordnet und höchstens der Gewinnanteil. -/
theorem auszahlbar_le (g : Nat) (s : Sperre) : (auszahlbar g s).1 ≤ (auszahlbar g s).2 ∧ (auszahlbar g s).2 ≤ g := by
  unfold auszahlbar
  rcases s with ⟨w, b, r, sch⟩
  by_cases hb : b = true
  · simp [hb]
  · simp only [hb]
    cases w <;> simp <;> omega

/-- **Satz (§ 122 Abs 1 Satz 2, Beschluss; Vereinfachung des Modells; ausgewiesen: entfaltet die Definition):** Haben die Gesellschafter ein anderes beschlossen, ist im Modell nichts auszahlbar, gleich was sonst vorliegt (das Gesetz sagt „soweit“; ein Teilbeschluss ist nicht modelliert). -/
theorem auszahlbar_beschluss (g : Nat) (w : Wertung) (r sch : Nat) : auszahlbar g ⟨w, true, r, sch⟩ = (0, 0) := by
  simp [auszahlbar]

/-- **Satz (§ 122 Abs 1 Satz 2, Spanne; ohne Beschluss der Gesellschafter, mit Beschluss ist sie immer (0, 0), `auszahlbar_beschluss`):** Die Spanne ist genau dann ein Punkt, wenn der Schaden entschieden ist (`ja` oder `nein`) oder sein Betrag die Auszahlung nicht verkleinert. -/
theorem auszahlbar_punkt_gdw (g : Nat) (s : Sperre) (hb : s.anderesBeschlossen = false) :
    (auszahlbar g s).1 = (auszahlbar g s).2 ↔
      (s.offenbarerSchaden ≠ .offen ∨ g - min g s.einlageRueckstand - min (g - min g s.einlageRueckstand) s.schadensbetrag = g - min g s.einlageRueckstand) := by
  rcases s with ⟨w, b, r, sch⟩
  simp only at hb
  subst hb
  cases w <;> simp [auszahlbar]

/-- **Satz (§ 122 Abs 1, Monotonie):** Ein größerer Gewinnanteil lässt den auszahlbaren Betrag in keinem Ende der Spanne sinken. -/
theorem auszahlbar_monoton (g g' : Nat) (s : Sperre) (h : g ≤ g') :
    (auszahlbar g s).1 ≤ (auszahlbar g' s).1 ∧ (auszahlbar g s).2 ≤ (auszahlbar g' s).2 := by
  unfold auszahlbar
  rcases s with ⟨w, b, r, sch⟩
  by_cases hb : b = true
  · simp [hb]
  · simp only [hb]
    cases w <;> simp <;> omega

/-- **Beispiel zu `auszahlbar_beschluss` und `auszahlbar_punkt_gdw`:** Mit Beschluss ist nichts auszahlbar; ohne Beschluss ist die Spanne bei offenem Schaden von 400 Cent kein Punkt, bei entschiedenem Schaden schon. -/
example : auszahlbar 1000 ⟨.offen, true, 0, 400⟩ = (0, 0) ∧ (auszahlbar 1000 ⟨.offen, false, 0, 400⟩).1 ≠ (auszahlbar 1000 ⟨.offen, false, 0, 400⟩).2 ∧
    (auszahlbar 1000 ⟨.ja, false, 0, 400⟩).1 = (auszahlbar 1000 ⟨.ja, false, 0, 400⟩).2 := by decide

/-- **Beispiel zu `auszahlbar_le` und `auszahlbar_monoton`:** Bei offenem Schaden von 400 Cent ist von 1000 zwischen 600 und 1000 auszahlbar, von 1200 zwischen 800 und 1200. -/
example : auszahlbar 1000 ⟨.offen, false, 0, 400⟩ = (600, 1000) ∧ auszahlbar 1200 ⟨.offen, false, 0, 400⟩ = (800, 1200) := by decide

/-- **Satz (§ 122 Abs 2, Lesart: Entnahmen bis zum sicher auszahlbaren Betrag sind der Gewinnanspruch; ausgewiesen: entfaltet die Definition):** Das Ergebnis ist genau dann `ja` (feststehend zulässig), wenn der Betrag im sicher auszahlbaren Bereich liegt; `offen` heißt nicht schon ‚unzulässig‘ (zu `nein` siehe `entnahme_nein_gdw`). -/
theorem entnahme_ja_gdw (b : Nat) (a : Nat × Nat) (e : Bool) :
    entnahmeZulaessig b a e = .ja ↔ b ≤ a.1 := by
  unfold entnahmeZulaessig
  by_cases h1 : b ≤ a.1
  · simp [h1]
  · by_cases h2 : (e = true ∨ b ≤ a.2) <;> simp [h1, h2]

/-- **Satz (§ 122 Abs 2, „nicht befugt“):** Die Entnahme ist genau dann unzulässig, wenn sie über dem sicher auszahlbaren Bereich liegt, die anderen nicht eingewilligt haben und sie
    auch im offenen Bereich nicht Platz hat. -/
theorem entnahme_nein_gdw (b : Nat) (a : Nat × Nat) (e : Bool) :
    entnahmeZulaessig b a e = .nein ↔ (a.1 < b ∧ e = false ∧ a.2 < b) := by
  unfold entnahmeZulaessig
  cases e <;> by_cases h1 : b ≤ a.1 <;> by_cases h2 : b ≤ a.2 <;> simp [h1, h2] <;> omega

/-- **Satz (§ 122 Abs 2, „im Übrigen“):** Die Einwilligung der anderen macht aus einer Entnahme nie ein `ja`, das sie nicht schon ohne sie wäre; und nie ein `nein`. -/
theorem entnahme_einwilligung_aendert_ja_nicht (b : Nat) (a : Nat × Nat) :
    (entnahmeZulaessig b a true = .ja ↔ entnahmeZulaessig b a false = .ja) ∧ entnahmeZulaessig b a true ≠ .nein := by
  refine ⟨by rw [entnahme_ja_gdw, entnahme_ja_gdw], ?_⟩
  unfold entnahmeZulaessig; split <;> simp

/-- **Satz (§ 122 Abs 2, Monotonie):** Wer mehr entnehmen will, bekommt nie ein besseres Ergebnis: Ist die größere Entnahme zulässig, ist es auch die kleinere; ist die kleinere unzulässig, ist es auch die größere. -/
theorem entnahme_monoton (b b' : Nat) (a : Nat × Nat) (e : Bool) (h : b ≤ b') :
    (entnahmeZulaessig b' a e = .ja → entnahmeZulaessig b a e = .ja) ∧
    (entnahmeZulaessig b a e = .nein → entnahmeZulaessig b' a e = .nein) := by
  constructor
  · intro h1
    rw [entnahme_ja_gdw] at h1 ⊢
    omega
  · intro h1
    rw [entnahme_nein_gdw] at h1 ⊢
    obtain ⟨x, y, z⟩ := h1
    exact ⟨by omega, y, by omega⟩

/-- **Beispiel zu `entnahme_monoton` und `entnahme_einwilligung_aendert_ja_nicht`:** Bei der Spanne (600, 1000): 600 ist mit und ohne Einwilligung `ja`; 700 offen, 1001 ohne Einwilligung `nein`, mit ihr `offen`. -/
example : entnahmeZulaessig 600 (600, 1000) false = .ja ∧ entnahmeZulaessig 600 (600, 1000) true = .ja ∧
    entnahmeZulaessig 700 (600, 1000) false = .offen ∧ entnahmeZulaessig 1001 (600, 1000) false = .nein ∧ entnahmeZulaessig 1001 (600, 1000) true = .offen := by decide

/-- **Beispiel zu `entnahme_ja_gdw` und `entnahme_nein_gdw`:** Bei der Spanne (0, 1000) ist jede Entnahme offen oder unzulässig, nie sicher zulässig; über 1000 ohne Einwilligung unzulässig, mit ihr offen. -/
example : entnahmeZulaessig 1 (0, 1000) false = .offen ∧ entnahmeZulaessig 1001 (0, 1000) false = .nein ∧ entnahmeZulaessig 1001 (0, 1000) true = .offen := by decide

/-- **Satz (§ 122, Zusammenspiel mit `auszahlbar`):** Wer mehr entnehmen will als der Gewinnanteil, bekommt nie ein `ja`: Auch der günstigste Sperrfall lässt keine sichere Entnahme über dem Gewinnanteil zu. -/
theorem entnahme_ueber_gewinnanteil_nie_ja (g : Nat) (s : Sperre) (b : Nat) (e : Bool) (h : g < b) :
    entnahmeZulaessig b (auszahlbar g s) e ≠ .ja := by
  intro hja
  rw [entnahme_ja_gdw] at hja
  have := auszahlbar_le g s
  omega

/-- **Beispiel zu `entnahme_ueber_gewinnanteil_nie_ja`:** Bei 1000 Cent Gewinnanteil ist die Entnahme von 1001 Cent ohne Sperre nicht zulässig. -/
example : entnahmeZulaessig 1001 (auszahlbar 1000 ⟨.nein, false, 0, 0⟩) false = .nein := by decide

/-! ## § 124: Gesamthandbindung -/

/-- **Satz (§ 124 Abs 1, alle Eingaben):** Ein `ja` gibt es nur, wenn der Gesellschaftsvertrag die Verfügung erlaubt (`some true`). `ja` heißt nur: § 124 Abs 1 steht nicht entgegen. -/
theorem verfuegung_ja_nur_mit_vertrag (v : Option Bool) (z d b : Bool)
    (h : verfuegungUeberAnteilZulaessig v z d b = .ja) : v = some true := by
  unfold verfuegungUeberAnteilZulaessig massgeblich at h
  cases v with
  | none => simp [Option.getD] at h; split at h <;> simp_all
  | some x => cases x <;> simp_all [Option.getD]

/-- **Satz (§ 124 Abs 1, Lesart ‚Zustimmung ist notwendig, nicht hinreichend‘):** Ohne Abrede im Vertrag ist das Ergebnis nie `ja`; ohne Zustimmung aller `nein`; bei Übertragung an einen Dritten ohne
    Zustimmung des Beitretenden ebenfalls `nein` (RS0061550, über den Wortlaut hinaus). -/
theorem verfuegung_nie_ja_ohne_vertrag (z d b : Bool) :
    verfuegungUeberAnteilZulaessig none z d b ≠ .ja ∧
    (z = false → verfuegungUeberAnteilZulaessig none z d b = .nein) ∧
    (d = true → b = false → verfuegungUeberAnteilZulaessig none z d b = .nein) := by
  cases z <;> cases d <;> cases b <;> simp [verfuegungUeberAnteilZulaessig, massgeblich]

/-- **Satz (§ 124 Abs 1, Übertragung an einen Dritten, alle Eingaben):** Stimmt der Dritte nicht zu, ist das Ergebnis nie `ja`, auch nicht mit einer Vertragsklausel. -/
theorem verfuegung_dritter_ohne_zustimmung_nie_ja (v : Option Bool) (z : Bool) :
    verfuegungUeberAnteilZulaessig v z true false ≠ .ja := by
  cases z <;> rcases v with _ | (_ | _) <;> decide

/-- **Beispiel zu `verfuegung_ja_nur_mit_vertrag` und `verfuegung_dritter_ohne_zustimmung_nie_ja`:** Erlaubt der Vertrag die Verfügung, ist das Ergebnis `ja`, an einen nicht zustimmenden Dritten `offen`; ohne Abrede nie `ja`. -/
example : verfuegungUeberAnteilZulaessig (some true) false false false = .ja ∧ verfuegungUeberAnteilZulaessig (some true) false true false = .offen ∧ verfuegungUeberAnteilZulaessig none true false false ≠ .ja := by decide

/-- **Beispiel zu `verfuegung_nie_ja_ohne_vertrag`:** Alle stimmen zu, an einen Dritten, der Beitretende nicht: `nein`; mit seiner Zustimmung `offen`. -/
example : verfuegungUeberAnteilZulaessig none true true false = .nein ∧ verfuegungUeberAnteilZulaessig none true true true = .offen := by decide

/-- **Satz (§ 124 Abs 3 Satz 1 und 2, ausgewiesen: entfaltet die Definition):** Das Verbot der Übertragung und Pfändung gilt genau dann nicht, wenn der Anspruch ein Gewinnanteil, ein Auseinandersetzungsguthaben oder
    ein vor der Auseinandersetzung verlangbarer Geschäftsführungsanspruch ist; die Ausnahmen des Satzes 2 sind also im Modell abschließend (ob vertragliche Ausnahmen möglich sind, wurde nicht geprüft). -/
theorem verbotUebertragungPfaendung_gdw (a : Anspruchsart) (v : Bool) :
    verbotUebertragungPfaendung a v = false ↔
      (a = .gewinnanteil ∨ a = .auseinandersetzungsguthaben ∨ (a = .geschaeftsfuehrung ∧ v = true)) := by
  cases a <;> cases v <;> simp [verbotUebertragungPfaendung]

/-- **Beispiel zu `verbotUebertragungPfaendung_gdw`:** Ein sonstiger Anspruch bleibt gesperrt, auch wenn er vor der Auseinandersetzung verlangbar wäre; der Gewinnanteil nicht. -/
example : verbotUebertragungPfaendung .sonstiger true = true ∧ verbotUebertragungPfaendung .gewinnanteil false = false := by decide

end AustrianLawLean.UGB.OGGewinnVertretungAllaussagen
