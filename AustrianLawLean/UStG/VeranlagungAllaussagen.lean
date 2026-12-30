import AustrianLawLean.UStG.Veranlagung

/-!
# Allaussagen zu Voranmeldung, Fälligkeit und Veranlagung (Ergänzung zu `UStG/Veranlagung.lean`)

Fassung: wie `UStG/Veranlagung.lean` (RIS, geltende Fassung vom 15. Dezember 2026, UStG 1994, Gesetzesnummer `10004873`: § 20 `NOR40218715`, § 21 `NOR40265464`;
die Wortlaute stehen im Kopf von `UStG/Veranlagung.lean`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. `UStG/Veranlagung.lean` prüft einzelne
Werte (`decide`); hier stehen Aussagen **für alle Umsätze, Monate und Daten**, soweit die Voraussetzung im Satz steht.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Voranmeldungszeitraum (§ 21 Abs 2):** das Quartal gilt genau dann, wenn der Vorjahresumsatz höchstens 100 000 Euro betrug, der Kalendermonat nicht gewählt wurde und
  der Veranlagungszeitraum nicht abweicht (`voranmeldungszeitraum_quartal_gdw`); je kleiner der Umsatz, desto eher das Quartal (Antitonie, `quartal_antiton_umsatz`); die Wahl des Monats und ein abweichender
  Veranlagungszeitraum führen bei jedem Umsatz zum Monat (`wahl_fuehrt_zum_monat`, `abweichung_fuehrt_zum_monat`).
* **Fälligkeit (§ 21 Abs 1 Satz 1, Lesart des Moduls `Veranlagung`: der 15. des zweitfolgenden Monats):** für jeden Monat 1 bis 12 ist `faelligkeitstag` ein gültiger Kalendertag (`faelligkeitstag_gueltig`),
  liegt genau zwei Monate nach dem Ende des Zeitraums über die Monatsnummer, auch über den Jahreswechsel (`faelligkeitstag_zwei_monate_spaeter`), und spätere Zeiträume haben nie
  eine frühere Fälligkeit (`faelligkeitstag_monoton`).
* **Gutschrift (§ 21 Abs 1 Satz 7):** `gutschriftTag` ist der späteste der beiden Tage, Einreichung und Tag nach Ablauf des Zeitraums (`gutschriftTag_kleinste_obere_schranke`); er ist nie früher als beide und gleich einem von ihnen.
* **Kleinunternehmer ohne Erklärungspflicht (§ 21 Abs 6):** die Befreiung gilt genau dann, wenn Kleinunternehmer, kein abweichender Veranlagungszeitraum, keine zu entrichtende Steuer und der Umsatz höchstens Grenze plus Hilfsgeschäfte
  (`befreit_gdw`); ein kleinerer Umsatz befreit nie weniger (`befreit_antiton_umsatz`), mehr Hilfsgeschäfte befreien nie weniger (`befreit_monoton_hilfsgeschaefte`).
* **Höchstbeträge (§ 21 Abs 9, § 21 Abs 3 Satz 4):** Höchstbetrag der Erstattung und rückwirkender Überschuss sind nie größer als einer der beiden Beträge und je Betrag monoton (`hoechstbetrag_le_beantragt`, `hoechstbetrag_le_sitzstaat`, `hoechstbetrag_monoton`, `rueckwirkend_le_festgesetzt`, `rueckwirkend_le_vorangemeldet`).
* **Monatsrechnung (§ 20 Abs 2 Z 2):** `ausMonatsnummer` macht `monatsnummer` rückgängig (`aus_monatsnummer`); die Einfuhrumsatzsteuer nach § 26 Abs 3 Z 2 fällt genau zwei Kalendermonate vor den Fälligkeitsmonat,
  auch über den Jahreswechsel (`einfuhrumsatzsteuer_zwei_monate_vorher`).

**Befristung:** Die Fassung des § 21 (`NOR40265464`) ist im RIS mit 31. 12. 2026 befristet. Die Nachfolgefassung (`NOR40273701`) streicht nach dem Wortvergleich vom 30. 12. 2026 nur den Satz über die Zustellung in Abs 11; Daten ab 2027 sind Rechenbeispiele nach derselben Regel.

## Rechtsprechung

Keine eigene. Die Sätze dieses Moduls sind Aussagen über das Modell (Rechnung mit Cent, Monatsnummern und Kalendertagen), keine Rechtsprechungssätze. Abfragen des Moduls `Veranlagung` gelten weiter.

## Befunde

* **Die Quartalsgrenze ist genau eine Zahl** (`voranmeldungszeitraum_quartal_gdw`; ausgewiesen: Entfaltung der Definition): Für jeden Vorjahresumsatz bis einschließlich 100 000 Euro gilt das Quartal, für jeden darüber der Monat;
  Annahme: weder Monat gewählt noch abweichender Veranlagungszeitraum. Wer den Monat wählt (`wahl_fuehrt_zum_monat`) oder dessen Veranlagungszeitraum abweicht (`abweichung_fuehrt_zum_monat`), hat bei jedem Umsatz den Monat.
* **Im Modell ändert kein Wochenende den rechnerischen Fälligkeitstag** (`faelligkeitstag_gueltig`: immer ein 15.); die Fälligkeit liegt für jeden Monat 1 bis 12 zwei Monate nach dem Ende des Zeitraums
  (`faelligkeitstag_zwei_monate_spaeter`). Hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO verschiebt sich eine Fälligkeit an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag.
* **Die Befreiung nach Abs 6 hängt an der Summe aus Grenze und Hilfsgeschäften** (`befreit_gdw`; ausgewiesen: Entfaltung der Definition): Die Hilfsgeschäfte erhöhen den zulässigen Gesamtumsatz um genau ihren Betrag, nicht mehr.
  Annahme: Hilfsgeschäfte sind im Gesamtumsatz enthalten (so rechnet `kleinunternehmerBefreit`).
* **Rückwirkung auf den Einreichungstag oder den Tag nach Ablauf** (`gutschriftTag_kleinste_obere_schranke`): Im Modell wirkt die Gutschrift auf den späteren der beiden Tage, Einreichungstag und Tag nach Ablauf
  des Voranmeldungszeitraums, also nie auf einen Tag vor dem Ablauf und nie auf einen vor der Einreichung (Lesart des Moduls: `gutschriftTag` ist das Maximum beider Tage).

## Nicht modelliert

* Alles, was in `UStG/Veranlagung.lean` unter ‚Nicht modelliert‘ steht.
* Die Verschiebung des Fälligkeitstags nach § 210 Abs 3 BAO und die Rechnung mit Fristenbausteinen (`Grundlagen/Fristende.lean`); die Sätze zur Fälligkeit gelten für das Datum des Moduls `Veranlagung`.
* Der Zeitraum eines Quartals über mehrere Monate: `faelligkeitstag` bekommt den letzten Monat des Zeitraums als Eingabe (Auslegung des Moduls `Veranlagung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21 UStG 1994 (Allaussagen zu Quartal, Fälligkeit, Gutschrift, Befreiung, Erstattung) | `quartal_antiton_umsatz`, `faelligkeitstag_zwei_monate_spaeter`, `befreit_antiton_umsatz`

namespace AustrianLawLean.UStG.VeranlagungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Veranlagung

/-! ## Voranmeldungszeitraum (§ 21 Abs 2) -/

/-- **Satz (Grenze für jeden Umsatz):** Das Quartal gilt genau dann, wenn der Vorjahresumsatz höchstens 100 000 Euro betrug, der Monat nicht gewählt wurde und der
    Veranlagungszeitraum nicht abweicht. -/
theorem voranmeldungszeitraum_quartal_gdw (umsatz : Nat) (wahl weicht : Bool) :
    voranmeldungszeitraum umsatz wahl weicht = .quartal ↔ umsatz ≤ quartalsGrenzeCent ∧ wahl = false ∧ weicht = false := by
  unfold voranmeldungszeitraum
  by_cases h : umsatz ≤ quartalsGrenzeCent ∧ wahl = false ∧ weicht = false
  · simp [h]
  · simp [h]

/-- **Satz (Antitonie):** Hat ein Unternehmer bei einem Umsatz das Quartal, hat er es bei jedem kleineren Umsatz (gleiche Wahl, gleicher Veranlagungszeitraum) auch. -/
theorem quartal_antiton_umsatz {u u' : Nat} (h : u' ≤ u) (wahl weicht : Bool)
    (hq : voranmeldungszeitraum u wahl weicht = .quartal) : voranmeldungszeitraum u' wahl weicht = .quartal := by
  rw [voranmeldungszeitraum_quartal_gdw] at hq ⊢
  obtain ⟨a, b, c⟩ := hq
  exact ⟨Nat.le_trans h a, b, c⟩

/-- **Satz:** Wer den Kalendermonat wählt, hat bei jedem Umsatz den Monat. -/
theorem wahl_fuehrt_zum_monat (umsatz : Nat) (weicht : Bool) : voranmeldungszeitraum umsatz true weicht = .monat := by
  unfold voranmeldungszeitraum
  simp

/-- **Satz:** Bei abweichendem Veranlagungszeitraum gilt bei jedem Umsatz und jeder Wahl der Monat: § 21 Abs 2 findet nach dem Modul `Veranlagung` keine Anwendung
    (§ 20 Abs 1 Schlussteil Satz 3, dort zitiert), es bleibt die Grundregel des Kalendermonats (§ 21 Abs 1 Satz 1). -/
theorem abweichung_fuehrt_zum_monat (umsatz : Nat) (wahl : Bool) : voranmeldungszeitraum umsatz wahl true = .monat := by
  unfold voranmeldungszeitraum
  simp

/-- Beispiel: 40 000 Euro Vorjahresumsatz geben das Quartal, Monatswahl und Abweichung den Monat; 100 000,01 Euro den Monat. -/
example : voranmeldungszeitraum 4000000 false false = .quartal ∧ voranmeldungszeitraum 4000000 true false = .monat ∧
    voranmeldungszeitraum 4000000 false true = .monat ∧ voranmeldungszeitraum 10000001 false false = .monat := by decide

/-! ## Fälligkeit der Voranmeldung (§ 21 Abs 1 Satz 1) -/

/-- Hilfssatz: In jedem Monat 1 bis 12 hat jedes Jahr mindestens 28 Tage. -/
theorem tageImMonat_ge_28 (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 28 ≤ Datum.tageImMonat j m := by
  have : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [Datum.tageImMonat] <;> first | omega | (split <;> omega)

/-- Hilfssatz: Der 15. eines Monats 1 bis 12 ist ein gültiger Kalendertag. -/
theorem fuenfzehnter_gueltig (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : (Datum.mk j m 15).gueltig = true := by
  have := tageImMonat_ge_28 j m h1 h2
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- **Satz:** Für jeden Monat 1 bis 12 ist der Fälligkeitstag ein gültiger Kalendertag, und zwar immer ein 15. -/
theorem faelligkeitstag_gueltig (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    (faelligkeitstag j m).gueltig = true ∧ (faelligkeitstag j m).tag = 15 := by
  unfold faelligkeitstag
  split
  · exact ⟨fuenfzehnter_gueltig j (m + 2) (by omega) (by omega), rfl⟩
  · exact ⟨fuenfzehnter_gueltig (j + 1) (m - 10) (by omega) (by omega), rfl⟩

/-- **Satz (zwei Monate später, auch über den Jahreswechsel):** Die Monatsnummer des Fälligkeitsmonats ist die des Endmonats plus zwei. -/
theorem faelligkeitstag_zwei_monate_spaeter (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    monatsnummer (faelligkeitstag j m).jahr (faelligkeitstag j m).monat = monatsnummer j m + 2 := by
  unfold faelligkeitstag monatsnummer
  split <;> simp <;> omega

/-- **Satz (Monotonie):** Endet ein Zeitraum nicht später als ein anderer (nach der Monatsnummer), ist auch seine Fälligkeit nicht später. -/
theorem faelligkeitstag_monoton (j m j' m' : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) (h1' : 1 ≤ m') (h2' : m' ≤ 12)
    (h : monatsnummer j m ≤ monatsnummer j' m') :
    Datum.le (faelligkeitstag j m) (faelligkeitstag j' m') = true := by
  unfold monatsnummer at h
  unfold faelligkeitstag Datum.le
  split <;> split <;> simp <;> omega

/-- Beispiel: Ende Dezember 2026 fällig am 15. 2. 2027, Ende Oktober 2026 am 15. 12. 2026; Ende Oktober ist nicht später fällig als Ende Dezember. -/
example : faelligkeitstag 2026 12 = ⟨2027, 2, 15⟩ ∧ faelligkeitstag 2026 10 = ⟨2026, 12, 15⟩ ∧
    Datum.le (faelligkeitstag 2026 10) (faelligkeitstag 2026 12) = true := by decide

/-! ## Gutschrift eines Überschusses (§ 21 Abs 1 Satz 7) -/

/-- Hilfssatz: Die kalendarische Ordnung `Datum.le` ist für beliebige Werte total. -/
theorem le_total_datum (a b : Datum) : Datum.le a b = true ∨ Datum.le b a = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- **Satz (kleinste obere Schranke):** Der Gutschrifttag liegt nicht vor dem Einreichungstag und nicht vor dem Tag nach Ablauf des Zeitraums, ist einer von beiden und
    liegt vor jedem Tag, der beide Bedingungen erfüllt. -/
theorem gutschriftTag_kleinste_obere_schranke (einreichung ende : Datum) :
    Datum.le einreichung (gutschriftTag einreichung ende) = true ∧ Datum.le (Datum.folgetag ende) (gutschriftTag einreichung ende) = true ∧
    (gutschriftTag einreichung ende = einreichung ∨ gutschriftTag einreichung ende = Datum.folgetag ende) ∧
    ∀ x : Datum, Datum.le einreichung x = true → Datum.le (Datum.folgetag ende) x = true →
      Datum.le (gutschriftTag einreichung ende) x = true := by
  by_cases h : Datum.le (Datum.folgetag ende) einreichung = true
  · have e : gutschriftTag einreichung ende = einreichung := by unfold gutschriftTag; simp [h]
    rw [e]
    refine ⟨?_, h, Or.inl rfl, fun x hx _ => hx⟩
    simp [Datum.le]
  · have e : gutschriftTag einreichung ende = Datum.folgetag ende := by unfold gutschriftTag; simp [h]
    rw [e]
    refine ⟨?_, ?_, Or.inr rfl, fun x _ hx => hx⟩
    · rcases le_total_datum einreichung (Datum.folgetag ende) with h2 | h2
      · exact h2
      · exact absurd h2 h
    · simp [Datum.le]

/-- Beispiel (beide Ausgänge und der Grenzfall): Einreichung am 20. 1. 2026 für Ende Jänner wirkt auf den 1. 2. 2026, am 10. 2. 2026 auf den 10. 2. 2026, am 1. 2. 2026 (Tag nach Ablauf) auf den 1. 2. 2026. -/
example : gutschriftTag ⟨2026, 1, 20⟩ ⟨2026, 1, 31⟩ = ⟨2026, 2, 1⟩ ∧ gutschriftTag ⟨2026, 2, 10⟩ ⟨2026, 1, 31⟩ = ⟨2026, 2, 10⟩ ∧
    gutschriftTag ⟨2026, 2, 1⟩ ⟨2026, 1, 31⟩ = ⟨2026, 2, 1⟩ := by decide

/-! ## Kleinunternehmer ohne Erklärungspflicht (§ 21 Abs 6) -/

/-- **Satz (genau dann, wenn):** Die Befreiung gilt genau dann, wenn Kleinunternehmer, kein abweichender Veranlagungszeitraum, keine zu entrichtende Steuer und
    der Umsatz höchstens die Grenze plus die Hilfsgeschäfte beträgt. -/
theorem befreit_gdw (klein : Bool) (umsatz hilfs steuer : Nat) (weicht : Bool) :
    kleinunternehmerBefreit klein umsatz hilfs steuer weicht = true ↔
      klein = true ∧ weicht = false ∧ umsatz ≤ Kleinunternehmer.grenzeCent + hilfs ∧ steuer = 0 := by
  unfold kleinunternehmerBefreit
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
    exact ⟨h1, h2, by omega, h4⟩
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩

/-- **Satz (Antitonie im Umsatz):** Wer bei einem Umsatz befreit ist, ist es bei jedem kleineren Umsatz auch. -/
theorem befreit_antiton_umsatz {u u' : Nat} (h : u' ≤ u) (klein : Bool) (hilfs steuer : Nat) (weicht : Bool)
    (hb : kleinunternehmerBefreit klein u hilfs steuer weicht = true) :
    kleinunternehmerBefreit klein u' hilfs steuer weicht = true := by
  rw [befreit_gdw] at hb ⊢
  obtain ⟨a, b, c, d⟩ := hb
  exact ⟨a, b, by omega, d⟩

/-- **Satz (Monotonie in den Hilfsgeschäften):** Wer bei gleichem Gesamtumsatz mit weniger Hilfsgeschäften befreit ist, ist es mit mehr auch. -/
theorem befreit_monoton_hilfsgeschaefte {h h' : Nat} (hle : h ≤ h') (klein : Bool) (umsatz steuer : Nat) (weicht : Bool)
    (hb : kleinunternehmerBefreit klein umsatz h steuer weicht = true) :
    kleinunternehmerBefreit klein umsatz h' steuer weicht = true := by
  rw [befreit_gdw] at hb ⊢
  obtain ⟨a, b, c, d⟩ := hb
  exact ⟨a, b, by omega, d⟩

/-- Beispiel: Mit 20 000 Euro Hilfsgeschäften sind 75 000 Euro Gesamtumsatz befreit, 75 000,01 Euro nicht. -/
example : kleinunternehmerBefreit true 7500000 2000000 0 false = true ∧ kleinunternehmerBefreit true 7500001 2000000 0 false = false := by decide

/-! ## Höchstbeträge (§ 21 Abs 9 und Abs 3 Satz 4) -/

/-- **Satz:** Der Höchstbetrag der Erstattung ist nie größer als der beantragte Betrag. -/
theorem hoechstbetrag_le_beantragt (b a : Nat) : erstattungsHoechstbetrag b a ≤ b := by
  unfold erstattungsHoechstbetrag; omega

/-- **Satz:** Der Höchstbetrag der Erstattung ist nie größer als der Vorsteuerabzug im Sitzstaat. -/
theorem hoechstbetrag_le_sitzstaat (b a : Nat) : erstattungsHoechstbetrag b a ≤ a := by
  unfold erstattungsHoechstbetrag; omega

/-- **Satz (Monotonie):** Ein höherer Antrag und ein höherer Abzug im Sitzstaat ergeben nie einen kleineren Höchstbetrag. -/
theorem hoechstbetrag_monoton {b b' a a' : Nat} (hb : b ≤ b') (ha : a ≤ a') :
    erstattungsHoechstbetrag b a ≤ erstattungsHoechstbetrag b' a' := by
  unfold erstattungsHoechstbetrag; omega

/-- **Satz:** Der rückwirkende Überschuss ist nie größer als der festgesetzte. -/
theorem rueckwirkend_le_festgesetzt (f v : Nat) : rueckwirkenderUeberschuss f v ≤ f := by
  unfold rueckwirkenderUeberschuss; omega

/-- **Satz:** Der rückwirkende Überschuss ist nie größer als der vorangemeldete. -/
theorem rueckwirkend_le_vorangemeldet (f v : Nat) : rueckwirkenderUeberschuss f v ≤ v := by
  unfold rueckwirkenderUeberschuss; omega

/-- Beispiel: Beantragt 1 000 Euro, im Sitzstaat nur 600 Euro abziehbar: 600 Euro; festgesetzt 800, vorangemeldet 500: 500 wirken zurück. -/
example : erstattungsHoechstbetrag 100000 60000 = 60000 ∧ erstattungsHoechstbetrag 50000 60000 = 50000 ∧
    rueckwirkenderUeberschuss 80000 50000 = 50000 ∧ rueckwirkenderUeberschuss 30000 50000 = 30000 := by decide

/-! ## Monatsrechnung (§ 20 Abs 2 Z 2) -/

/-- **Satz:** `ausMonatsnummer` macht `monatsnummer` für jeden Monat 1 bis 12 rückgängig. -/
theorem aus_monatsnummer (j m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : ausMonatsnummer (monatsnummer j m) = (j, m) := by
  unfold ausMonatsnummer monatsnummer
  simp only [Prod.mk.injEq]
  omega

/-- **Satz (zwei Monate vorher, auch über den Jahreswechsel):** Die Einfuhrumsatzsteuer nach § 26 Abs 3 Z 2 fällt in den Kalendermonat zwei Monate vor dem Fälligkeitsmonat:
    die Monatsnummer des Ergebnisses ist um zwei kleiner, und der Monat ist ein gültiger Kalendermonat. Voraussetzung: Jahr ab 1, Monat 1 bis 12. -/
theorem einfuhrumsatzsteuer_zwei_monate_vorher (entrichtet : Nat × Nat) (j m : Nat) (hj : 1 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    monatsnummer (einfuhrumsatzsteuerMonat true entrichtet (j, m)).1 (einfuhrumsatzsteuerMonat true entrichtet (j, m)).2 + 2 = monatsnummer j m ∧
    1 ≤ (einfuhrumsatzsteuerMonat true entrichtet (j, m)).2 ∧ (einfuhrumsatzsteuerMonat true entrichtet (j, m)).2 ≤ 12 := by
  unfold einfuhrumsatzsteuerMonat ausMonatsnummer monatsnummer
  simp only [ite_true]
  omega

/-- Beispiel: Fällig im Jänner 2026 gehört zum November 2025, fällig im Dezember 2026 zum Oktober 2026. -/
example : einfuhrumsatzsteuerMonat true (2026, 5) (2026, 1) = (2025, 11) ∧ einfuhrumsatzsteuerMonat true (2026, 5) (2026, 12) = (2026, 10) := by decide

end AustrianLawLean.UStG.VeranlagungAllaussagen
