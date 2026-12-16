import AustrianLawLean.EisbBFG.Entschaedigung

/-!
# Zeitfahrkarten-Entschädigung nach §§ 4, 5 EisbBFG: Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EisbBFG.Entschaedigung` für **alle** Eingaben (Cent-Beträge, Laufzeiten, verfehlte Monate),
wo das Ausgangsmodul die 50-Cent-Rundung, die Schwelle von sechs Monaten und die beiden 4-Euro-Lesarten nur an einzelnen Werten
prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut und Dokumentnummern von § 4 Abs 1 Z 5, Abs 5
und § 5 EisbBFG stehen im Kopf von `EisbBFG.Entschaedigung` (geltende Fassung 10. Dezember 2026, `NOR40263470`, `NOR40263471`); die 4-Euro-Grenze steht in § 9 Abs 3 Satz 2 EisbBFG (`NOR40263482`, „Erstattungsbeträge unter vier Euro pro Person können von einer Auszahlung ausgeschlossen werden“).

Alle Sätze gelten für das **Modell**: Die doppelte Ganzzahldivision (Bahnanteil durch Laufzeit, dann durch zehn) und die Bezugsgröße
der 4-Euro-Grenze sind dort Lesarten (`BagatellLesart`). Was ein Satz über das Gesetz sagt, steht in seinem Docstring.

## Befunde

* **50-Cent-Rundung (`runde50Cent_abstand`, `runde50Cent_gleich_gdw`, `runde50Cent_null_gdw`):** Die Rundung weicht nie um mehr als 25 Cent
  nach unten und nie um mehr als 24 Cent nach oben vom Ausgangsbetrag ab; beide Schranken werden erreicht (25 Cent ergeben 0, 26 Cent ergeben 50).
  Sie ändert einen Betrag genau dann nicht, wenn er ein Vielfaches von 50 Cent ist, und ergibt genau dann 0, wenn der Betrag höchstens 25 Cent beträgt.
  Zusammen mit `runde50Cent_durch_50_teilbar` (Ausgangsmodul) legen diese Schranken das Ergebnis für jeden Betrag fest. Die Fortsetzung der Wortlautbereiche
  „1 bis 25 Cent sowie 51 bis 75 Cent“ auf höhere Beträge (Rest 1 bis 25 modulo 50 abrunden) ist Lesart des Modells, nicht Wortlaut.
* **Monatsbetrag (`monatsEntschaedigungCent_monoton`, `monatsEntschaedigungCent_null_gdw`):** Bei gleicher Laufzeit steigt der Betrag je verfehltem Monat
  mit dem Bahnanteil nie ab. Im Modell ist er null, solange der Monatsanteil unter 2,60 Euro liegt (259 Cent null, 260 Cent 50 Cent). Annahme:
  anwendbare Karte nach § 3 und Laufzeit über null (für die Nullgrenze; die Monotonie braucht das nicht); die Lesart ist das Abschneiden von Cent-Bruchteilen (das Gesetz sagt „mindestens 10%“ und rundet danach).
* **Sechs-Monats-Grenze (`unaufgefordert_gdw_ab_sechs_monate`):** Das Modell wählt die Auszahlungsart „unaufgefordert“ genau ab einer Laufzeit von
  sechs Monaten (§ 4 Abs 5 gegenüber § 5), für jede Karte und beide Einstellungen der Bagatellgrenze. Für Laufzeit 0 und Karten außerhalb von § 3 hat diese Art keine Rechtsaussage.
* **Bagatell-Lesarten (`einzelmonat_nie_mehr_als_gesamtbetrag`, `bagatell_null_oder_mindestens_400`):** Die Lesart je Einzelmonat zahlt nie mehr aus als die Lesart
  je Gesamtbetrag der Karte; unter sechs Monaten ist die ausgezahlte Summe mit Bagatellgrenze beider Lesarten null oder mindestens 400 Cent. Welche Lesart das Gesetz
  meint, entscheidet kein Satz (Analogie, Rechtsprechung im RIS nicht gefunden, siehe `EisbBFG.Entschaedigung.BagatellLesart`).

## Nicht modelliert

Laufzeit 0 oder über 12 Monate, mehrere Karten einer Person („pro Person“) und der Kann-Charakter der Bagatellgrenze (das Unternehmen kann sie anwenden), Pünktlichkeitsgrad, Jahresfrist und Gutschein-Form (`EisbBFG.Entschaedigung`), die Entschädigung nach Art. 19 VO (EU) 2021/782 und
die Verkehrsart: dieses Modul sagt dazu nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 EisbBFG (Allaussagen) | `runde50Cent_abstand`, `monatsEntschaedigungCent_monoton`, `unaufgefordert_gdw_ab_sechs_monate`, `einzelmonat_nie_mehr_als_gesamtbetrag`

namespace AustrianLawLean.EisbBFG.Entschaedigung

/-! ## 50-Cent-Rundung -/

/-- § 4 Abs 1 Z 5 Satz 3 EisbBFG (Rundung): für **jeden** Betrag weicht das Ergebnis höchstens 25 Cent nach unten
und höchstens 24 Cent nach oben ab. Aussage über das Modell `runde50Cent`. -/
theorem runde50Cent_abstand (c : Nat) :
    runde50Cent c ≤ c + 24 ∧ c ≤ runde50Cent c + 25 := by
  unfold runde50Cent
  by_cases h1 : c % 50 = 0
  · simp [h1]
  · by_cases h2 : c % 50 ≤ 25 <;> simp [h1, h2] <;> omega

/-- Beide Schranken von `runde50Cent_abstand` werden erreicht (25 Cent ergeben 0, 26 Cent ergeben 50), auch in höheren Beträgen. -/
example : runde50Cent 25 + 25 = 25 ∧ 26 + 24 = runde50Cent 26 ∧
    runde50Cent 1025 + 25 = 1025 ∧ 1026 + 24 = runde50Cent 1026 := by decide

/-- § 4 Abs 1 Z 5 Satz 3 EisbBFG: Die Rundung ändert einen Betrag genau dann nicht, wenn er ein Vielfaches von 50 Cent ist. -/
theorem runde50Cent_gleich_gdw (c : Nat) : runde50Cent c = c ↔ c % 50 = 0 := by
  unfold runde50Cent
  by_cases h1 : c % 50 = 0
  · simp [h1]
  · by_cases h2 : c % 50 ≤ 25 <;> simp [h1, h2] <;> omega

example : runde50Cent 150 = 150 ∧ runde50Cent 151 ≠ 151 ∧ runde50Cent 149 ≠ 149 := by decide

/-- § 4 Abs 1 Z 5 Satz 3 EisbBFG („Beträge von 1 bis 25 Cent … abgerundet“): Das Ergebnis ist genau dann null, wenn der Betrag höchstens 25 Cent beträgt. -/
theorem runde50Cent_null_gdw (c : Nat) : runde50Cent c = 0 ↔ c ≤ 25 := by
  unfold runde50Cent
  by_cases h1 : c % 50 = 0
  · simp [h1]; omega
  · by_cases h2 : c % 50 ≤ 25 <;> simp [h1, h2] <;> omega

example : runde50Cent 25 = 0 ∧ runde50Cent 26 = 50 ∧ runde50Cent 0 = 0 := by decide

/-! ## Monatsbetrag und Auszahlung -/

/-- §§ 4 Abs 1 Z 5, 5 EisbBFG (Modell): Bei gleicher Laufzeit und gleichen übrigen Angaben steigt der Entschädigungsbetrag je verfehltem
Monat mit dem Bahnanteil nie ab. -/
theorem monatsEntschaedigungCent_monoton (z : Zeitkarte) {b : Nat} (h : z.bahnanteilCent ≤ b) :
    monatsEntschaedigungCent z ≤ monatsEntschaedigungCent { z with bahnanteilCent := b } := by
  unfold monatsEntschaedigungCent
  by_cases h0 : z.laufzeitMonate = 0 || !z.anwendbarNachParagraph3
  · simp [h0]
  · simp only [h0, Bool.false_eq_true, ↓reduceIte]
    exact runde50Cent_monoton (Nat.div_le_div_right (Nat.div_le_div_right h))

example : monatsEntschaedigungCent ⟨12, 12000, 1, true⟩ ≤ monatsEntschaedigungCent ⟨12, 24000, 1, true⟩ := by decide

/-- §§ 4 Abs 1 Z 5, 5 EisbBFG (Modell, anwendbare Karte mit Laufzeit über null): Der Betrag je verfehltem Monat ist genau dann null, wenn der
auf den Monat entfallende Bahnanteil unter 260 Cent liegt. Annahme: Abschneiden von Cent-Bruchteilen (Lesart, siehe Kopf). -/
theorem monatsEntschaedigungCent_null_gdw (z : Zeitkarte) (hl : 0 < z.laufzeitMonate) (ha : z.anwendbarNachParagraph3 = true) :
    monatsEntschaedigungCent z = 0 ↔ z.bahnanteilCent / z.laufzeitMonate < 260 := by
  unfold monatsEntschaedigungCent
  have h0 : ¬ (z.laufzeitMonate = 0 || !z.anwendbarNachParagraph3) = true := by simp [ha]; omega
  simp only [h0, Bool.false_eq_true, ↓reduceIte]
  rw [runde50Cent_null_gdw]
  omega

/-- Beide Seiten der Grenze: 259 Cent Monatsanteil ergeben 0, 260 Cent ergeben 50 Cent (Laufzeit 1 Monat). -/
example : monatsEntschaedigungCent ⟨1, 259, 1, true⟩ = 0 ∧ monatsEntschaedigungCent ⟨1, 260, 1, true⟩ = 50 := by decide

/-- §§ 4 Abs 5, 5 EisbBFG (Modell): Es wird genau dann unaufgefordert ausgezahlt, wenn die Laufzeit mindestens sechs Monate beträgt, für jede
Karte, jede Lesart und beide Einstellungen der Bagatellgrenze. -/
theorem unaufgefordert_gdw_ab_sechs_monate (l : BagatellLesart) (z : Zeitkarte) (b : Bool) :
    (zeitkartenEntschaedigungNach l z b).1 = true ↔ 6 ≤ z.laufzeitMonate := by
  unfold zeitkartenEntschaedigungNach
  by_cases h : z.laufzeitMonate ≥ 6
  · simp [h]
  · simp only [h, ite_false]
    cases b <;> cases l <;> simp <;> omega

example : (zeitkartenEntschaedigungNach .jeEinzelmonat ⟨5, 15000, 2, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigungNach .jeEinzelmonat ⟨6, 18000, 2, true⟩ true).1 = true := by decide

/-- §§ 4, 5 EisbBFG (Lesartenvergleich, Modell): Die Lesart je Einzelmonat zahlt für jede Karte nie mehr aus als die Lesart je Gesamtbetrag. -/
theorem einzelmonat_nie_mehr_als_gesamtbetrag (z : Zeitkarte) (b : Bool) :
    (zeitkartenEntschaedigungNach .jeEinzelmonat z b).2 ≤ (zeitkartenEntschaedigungNach .gesamtbetragProKarte z b).2 := by
  unfold zeitkartenEntschaedigungNach
  by_cases h6 : z.laufzeitMonate ≥ 6
  · simp [h6]
  · simp only [h6, ite_false]
    cases b
    · simp
    · simp only [Bool.not_true, Bool.false_eq_true, ite_false]
      by_cases hp : monatsEntschaedigungCent z < 400
      · simp [hp]
      · have hr : 400 ≤ z.verfehlteMonate * monatsEntschaedigungCent z ∨ z.verfehlteMonate = 0 := by
          rcases Nat.eq_zero_or_pos z.verfehlteMonate with h | h
          · exact Or.inr h
          · exact Or.inl (Nat.le_trans (by omega) (Nat.mul_le_mul_right _ h))
        rcases hr with hr | hr
        · simp [hp, Nat.not_lt.mpr hr]
        · simp [hp, hr]

/-- Die Lesarten trennen sich (Fünfmonatskarte, zwei verfehlte Monate zu je 300 Cent): 0 gegen 600 Cent; die Ungleichung ist also im Allgemeinen strikt. -/
example : (zeitkartenEntschaedigungNach .jeEinzelmonat ⟨5, 15000, 2, true⟩ true).2 <
    (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 2, true⟩ true).2 := by decide

/-- §§ 5 Satz 3, 9 Abs 3 Satz 2 EisbBFG (Modell): Mit angewandter Bagatellgrenze ist die Auszahlung bei Laufzeiten unter sechs Monaten in beiden
Lesarten null oder mindestens 400 Cent. -/
theorem bagatell_null_oder_mindestens_400 (l : BagatellLesart) (z : Zeitkarte) (hz : z.laufzeitMonate < 6) :
    (zeitkartenEntschaedigungNach l z true).2 = 0 ∨ 400 ≤ (zeitkartenEntschaedigungNach l z true).2 := by
  unfold zeitkartenEntschaedigungNach
  have h6 : ¬ z.laufzeitMonate ≥ 6 := by omega
  simp only [h6, ite_false, Bool.not_true, Bool.false_eq_true]
  cases l
  · simp only
    by_cases hr : z.verfehlteMonate * monatsEntschaedigungCent z < 400 <;> simp [hr] <;> omega
  · simp only
    by_cases hp : monatsEntschaedigungCent z < 400
    · simp [hp]
    · rcases Nat.eq_zero_or_pos z.verfehlteMonate with h | h
      · simp [hp, h]
      · right
        simp only [hp, ite_false]
        exact Nat.le_trans (by omega) (Nat.mul_le_mul_right _ h)

example : (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 2, true⟩ true).2 = 600 ∧
    (zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 1, true⟩ true).2 = 0 := by decide

end AustrianLawLean.EisbBFG.Entschaedigung
