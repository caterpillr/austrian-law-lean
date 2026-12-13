import AustrianLawLean.PKG.Ertrag

/-!
# Pensionskasse: Allaussagen zu Fehlbetrag, Sicherheits-VRG und Sollwert (§ 2 Abs 2, 3, § 12a Abs 1 Z 3, 4, Abs 2, § 24 Abs 4 PKG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Pensionskassengesetz (PKG, Gesetzesnummer 10007055): § 2 (`NOR40080973`), § 12a (`NOR40243409`),
§ 24 (`NOR40139488`), im Wortlaut unverändert gegenüber dem Modul `PKG.Ertrag`, auf dessen Definitionen dieses Modul aufbaut. `PKG.Ertrag` prüft nur einzelne Werte
(`decide` an Renditen von 1,00 %, 1,50 %, 3,00 %, 4,00 % und an einem Vermögen von 1 Mio Euro); hier stehen die Aussagen für **alle** Eingaben.

Zitate:
* **§ 2 Abs 2 Satz 1 PKG:** „… im Durchschnitt der letzten 60 Monate nicht mindestens die Hälfte der durchschnittlichen monatlichen Sekundärmarktrendite der Bundesanleihen oder eines an seine Stelle tretenden Indexes der vorangegangenen 60 Monate abzüglich 0,75 Prozentpunkte erreichen, so ist ein Fehlbetrag zu ermitteln.“
* **§ 2 Abs 3 Satz 2 PKG:** „Der Durchrechnungszeitraum für die Ermittlung des Vergleichswertes verlängert sich dabei von 60 Monaten um jeweils zwölf Monate pro Folgejahr.“
* **§ 2 Abs 3 Satz 3 PKG:** „Die Pension, die sich aus der Verrentung des höheren der beiden Werte ergibt, ist dem Leistungsberechtigten im Folgejahr aus den Eigenmitteln der Pensionskasse gutzuschreiben.“
* **§ 12a Abs 1 Z 3 Satz 1 und 2 PKG:** „… mit jenem Zinssatz aufzuzinsen, der sich für das vorangegangene Geschäftsjahr aus der Hälfte der durchschnittlichen monatlichen Sekundärmarktrendite der Bundesanleihen oder eines an seine Stelle tretenden Indexes der vorangegangenen 60 Monate abzüglich 0,75 Prozentpunkte errechnet. Dieser Zinssatz darf nicht negativ sein.“
* **§ 12a Abs 1 Z 4 PKG:** „Wenn zum Bilanzstichtag das verbleibende Ergebnis einer VRG zu einer Entnahme der Deckungsrückstellung führt und die neu berechnete Pension die gemäß Z 2 und 3 garantierte Monatspension unterschreitet, ist im Folgejahr dem Leistungsberechtigten monatlich die Differenz auf die gemäß Z 2 und 3 garantierte Monatspension aus den Eigenmitteln der Pensionskasse gutzuschreiben.“
* **§ 12a Abs 2 PKG:** „Der Anwartschaftsberechtigte kann zum Zeitpunkt des Abrufes der Pensionskassenleistung, jedenfalls aber ab dem Jahr, in dem er das 55. Lebensjahr vollendet, bis spätestens zum Zeitpunkt des Abrufes der Pensionskassenleistung nach nachweislicher Information gemäß § 19b gegenüber der Pensionskasse schriftlich den Wechsel in die Sicherheits-VRG erklären. Die Erklärung muss bis 31. Oktober eines Kalenderjahres bei der Pensionskasse eingehen, damit der Wechsel zum 1. Jänner des folgenden Kalenderjahres wirksam wird; …“
* **§ 24 Abs 4 PKG:** „Der Sollwert der Schwankungsrückstellung ist vom Vorstand festzulegen und im Geschäftsplan anzugeben, wobei er nicht weniger als 10 vH und nicht mehr als 20 vH des Vermögens gemäß Abs. 3 zum jeweiligen Bilanzstichtag betragen darf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; die Aussagen folgen aus den Zahlen des Wortlauts und den Definitionen von `PKG.Ertrag` (dort die Abfrage zu VwGH 2009/17/0024).

## Modellannahmen

* **Lesart der Schwelle (übernommen aus `PKG.Ertrag`):** „die Hälfte der … Rendite … abzüglich 0,75 Prozentpunkte“ wird als „(Rendite : 2) − 0,75“ gelesen, nicht als „(Rendite − 0,75) : 2“. Alle Sätze über die Schwelle gelten in dieser Lesart; der Wortlaut gliedert den Ausdruck nicht eindeutig.
* **Basispunkte:** Renditen und Erträge sind ganze Hundertstel Prozentpunkte (`Int`); die Rechnung steht ohne Bruch („zweifach“), wie in `PKG.Ertrag`. Die Rundung der FMA-Verordnung nach § 2 Abs 4 ist nicht modelliert.
* **Ganze Cent (Modellartefakt):** `PKG.Ertrag.sollwertZulaessig` rechnet in ganzen Cent. Dass für ein winziges Vermögen kein ganzzahliger Sollwert im Band liegt (`sollwert_vorhanden_gdw`), folgt aus dieser Rechenweise, nicht aus dem Gesetz.

## Befunde

* **Der Fehlbetrag hat eine scharfe Schwelle für jede Rendite (`kein_fehlbetrag_gdw`, `fehlbetrag_gdw`):** Ein Fehlbetrag ist zu ermitteln genau dann, wenn der Ertrag unter der aufgerundeten halben Rendite abzüglich 0,75 Prozentpunkten liegt; mit dem Ertrag steigt nie das Risiko eines Fehlbetrags (`fehlbetrag_mono_ertrag`), mit der Rendite fällt es nie (`fehlbetrag_mono_rendite`). Das gilt in der Lesart der Schwelle (siehe Modellannahmen).
* **Die Garantie lebt bei Säumnis auch bei vorliegender Vereinbarung wieder auf (`garantie_saeumig_gleich_ob_vereinbart`):** Lesart des Modells zu § 2 Abs 1 Satz 5 zweiter Halbsatz; der Wortlaut schränkt die Rechtsfolge nicht auf den Fall ohne Vereinbarung ein.
* **Bei einer Rendite bis 1,50 % genügt jeder nicht negative Ertrag (`kein_fehlbetrag_bei_niedriger_rendite`), und nur ein Verlust führt zum Fehlbetrag (`fehlbetrag_nur_bei_verlust`):** Unter 1,50 % ist die Schwelle negativ.
* **Zwei Vorschriften rechnen die Schwelle gleich (`fehlbetrag_gdw_aufzinsung`):** Ab einer Rendite von 1,50 % ist ein Fehlbetrag zu ermitteln genau dann, wenn der doppelte Ertrag unter dem doppelten Aufzinsungssatz der Sicherheits-VRG liegt; darunter ist der Satz null, die Schwelle des Fehlbetrags aber negativ (`aufzinsung_null_gdw`).
* **Die Gutschrift bringt die Pension genau auf die Garantie (`zuschuss_ergaenzt_auf_garantie`):** Mit Entnahme ist die neue Pension plus Gutschrift stets das Maximum aus garantierter und neuer Pension; die Gutschrift allein übersteigt die garantierte Pension nie (`zuschuss_nie_ueber_garantie`) und ist positiv genau bei Entnahme und neuer Pension unter der Garantie (`zuschuss_pos_gdw`).
* **Der Wechsel in die Sicherheits-VRG ist für jede Eingabe zulässig genau unter drei Bedingungen (`wechsel_zulaessig_gdw`):** Nicht abgerufen, nachweislich informiert und entweder mit dem Abruf oder ab dem Jahr, in dem das 55. Lebensjahr vollendet wird; wer ab diesem Jahr erklären kann, kann es bis zum Abruf und bei unveränderter Information auch in jedem späteren Jahr (`wechsel_spaeter_bleibt_zulaessig`); nach dem Abruf nie (`wechsel_nach_abruf_nie`). Die Termin-Regel „31. Oktober“ stimmt mit der des § 12 Abs 7 Z 2 PKG (`PKG.Gemeinschaft.termin2027`) für jede Eingabe überein (`termin_gleich_gemeinschaft`).
* **31. Oktober ist der letzte rechtzeitige Tag in jedem Jahr (`bis31_gdw_monat`):** Für jeden Tag mit Tageszahl bis 31 geht die Erklärung bis zum Ende des Oktobers rechtzeitig ein genau dann, wenn der Monat höchstens 10 ist.
* **Sollwert: ein Band, das für kleinste Vermögen leer ist (`sollwert_gdw`, `sollwert_vorhanden_gdw`):** Der Sollwert ist zulässig genau dann, wenn Vermögen ≤ 10 · Sollwert und 5 · Sollwert ≤ Vermögen; bei einem Vermögen von 1 bis 4 Cent gibt es keinen zulässigen Sollwert in ganzen Cent (Modellartefakt, siehe Modellannahmen).

## Nicht modelliert

* Alles, was `PKG.Ertrag` als „Nicht modelliert“ nennt: die Höhe des Fehlbetrags, die Verrentung, die Aufzinsung der garantierten Pension über fünf Jahre, die Gliederung und Dotierung der Schwankungsrückstellung (§ 24 Abs 2, § 24a), die Folge des Rückwechsels (§ 12a Abs 7), das Schriftlichkeitserfordernis der Erklärung und die Erklärung mit dem Abruf einer Hinterbliebenenpension (§ 12a Abs 2 Satz 1 und 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PKG.ErtragAllaussagen

open Grundlagen
open AustrianLawLean.PKG.Ertrag

/-! ## Fehlbetrag (§ 2 Abs 2) -/

/-- § 2 Abs 2 Satz 1: Ein Fehlbetrag ist zu ermitteln genau dann, wenn der Zweifache des Ertrags kleiner ist als
    die Rendite abzüglich 1,50 Prozentpunkte (Lesart der Schwelle: erst halbieren, dann 0,75 Prozentpunkte abziehen;
    ausgewiesen: Auswicklung der Definition, ohne Bruch in Basispunkten). -/
theorem fehlbetrag_gdw (e r : Int) : fehlbetragFestgestellt e r = true ↔ 2 * e < r - 150 := by
  unfold fehlbetragFestgestellt
  simp only [decide_eq_true_eq]

/-- Scharfe Schwelle für jede Rendite `r`: kein Fehlbetrag genau dann, wenn der Ertrag mindestens die halbe Rendite
    abzüglich 0,75 Prozentpunkte erreicht, aufgerundet auf ganze Basispunkte (`(r − 150 + 1) / 2` ist die
    aufgerundete Hälfte von `r − 150`, auch für negative Werte). -/
theorem kein_fehlbetrag_gdw (e r : Int) : fehlbetragFestgestellt e r = false ↔ (r - 150 + 1) / 2 ≤ e := by
  have h := fehlbetrag_gdw e r
  cases hf : fehlbetragFestgestellt e r <;> simp [hf] at h ⊢ <;> omega

/-- Ein höherer Ertrag macht aus „kein Fehlbetrag“ nie einen Fehlbetrag (für jede Rendite). -/
theorem fehlbetrag_mono_ertrag (e e' r : Int) (h : e ≤ e') :
    fehlbetragFestgestellt e' r = true → fehlbetragFestgestellt e r = true := by
  rw [fehlbetrag_gdw, fehlbetrag_gdw]; omega

/-- Eine höhere Rendite macht aus einem Fehlbetrag nie „keinen Fehlbetrag“ (für jeden Ertrag): die Schwelle steigt mit
    der Rendite. -/
theorem fehlbetrag_mono_rendite (e r r' : Int) (h : r ≤ r') :
    fehlbetragFestgestellt e r = true → fehlbetragFestgestellt e r' = true := by
  rw [fehlbetrag_gdw, fehlbetrag_gdw]; omega

/-- Bei einer Rendite bis 1,50 % (150 Basispunkte) führt kein nicht negativer Ertrag zu einem Fehlbetrag. -/
theorem kein_fehlbetrag_bei_niedriger_rendite (e r : Int) (hr : r ≤ 150) (he : 0 ≤ e) :
    fehlbetragFestgestellt e r = false := by
  have := fehlbetrag_gdw e r
  cases hf : fehlbetragFestgestellt e r <;> simp [hf] at this ⊢ <;> omega

/-- Bei einer Rendite bis 1,50 % ist ein Fehlbetrag nur bei einem Verlust (negativer Ertrag) zu ermitteln. -/
theorem fehlbetrag_nur_bei_verlust (e r : Int) (hr : r ≤ 150) (h : fehlbetragFestgestellt e r = true) : e < 0 := by
  have := (fehlbetrag_gdw e r).mp h
  omega

/-- Beispiel zu `kein_fehlbetrag_gdw`: Bei 3,00 % Rendite (300 Basispunkte) ist 75 der kleinste ertragende Wert; bei
    3,01 % (301) ist die Schwelle 75,5, also erst 76 genug (die Aufrundung wirkt). -/
example : (300 - 150 + 1 : Int) / 2 = 75 ∧ (301 - 150 + 1 : Int) / 2 = 76 ∧
    fehlbetragFestgestellt 75 301 = true ∧ fehlbetragFestgestellt 76 301 = false ∧
    fehlbetragFestgestellt 74 300 = true ∧ fehlbetragFestgestellt 75 300 = false := by decide

/-- Beispiel zur Schwelle bei 1,50 %: Der Satz ist bei 150 null, bei 151 ein halber Basispunkt (zweifach 1); ein Ertrag
    von null genügt bei 150, bei 151 nicht. -/
example : aufzinsungZweifachBp 150 = 0 ∧ aufzinsungZweifachBp 151 = 1 ∧
    fehlbetragFestgestellt 0 150 = false ∧ fehlbetragFestgestellt 0 151 = true := by decide

/-- Beispiel zur negativen Schwelle (Rundung): Bei 1,48 % Rendite (148) ist `(148 − 150 + 1) / 2 = −1`: Ein Verlust von
    einem Basispunkt genügt noch, einer von zwei nicht. -/
example : (148 - 150 + 1 : Int) / 2 = -1 ∧
    fehlbetragFestgestellt (-1) 148 = false ∧ fehlbetragFestgestellt (-2) 148 = true := by decide

/-- Beispiel zu `fehlbetrag_mono_rendite`: Ein Ertrag von 1,00 % (100 Basispunkte) hat bei 2,50 % Rendite keinen
    Fehlbetrag (Schwelle 0,50 %), bei 4,00 % schon (Schwelle 1,25 %). -/
example : fehlbetragFestgestellt 100 250 = false ∧ fehlbetragFestgestellt 100 400 = true := by decide

/-- Bei leistungsorientierter Zusage mit unbeschränkter Nachschusspflicht und säumigem Arbeitgeber wird die Garantie wieder
    geschuldet, ob die Vereinbarung des Ausschlusses vorliegt oder nicht (§ 2 Abs 1 Satz 5 zweiter Halbsatz PKG; der
    Wortlaut schränkt die Rechtsfolge nicht auf den Fall ohne Vereinbarung ein: Lesart des Modells). Ein Ausschluss im
    Vertrag ist vorausgesetzt. -/
theorem garantie_saeumig_gleich_ob_vereinbart (v : Bool) :
    garantie ⟨true, v, true, true⟩ = .garantiert := by
  cases v <;> decide

/-! ## Durchrechnung und Gutschrift (§ 2 Abs 3) -/

/-- § 2 Abs 3 Satz 2: Der Durchrechnungszeitraum besteht für jede Zahl von Folgejahren aus ganzen Jahren, nämlich
    `5 + n` (ausgewiesen: Auswicklung der Definition). -/
theorem durchrechnung_ganze_jahre (n : Nat) : durchrechnungVergleichswertMonate n = 12 * (5 + n) := by
  unfold durchrechnungVergleichswertMonate; omega

/-- Jedes Folgejahr verlängert den Durchrechnungszeitraum um genau zwölf Monate. -/
theorem durchrechnung_schritt (n : Nat) :
    durchrechnungVergleichswertMonate (n + 1) = durchrechnungVergleichswertMonate n + 12 := by
  unfold durchrechnungVergleichswertMonate; omega

/-- Der Gutschrift liegt nie weniger als jeder der beiden Werte zugrunde (§ 2 Abs 3 Satz 3: „des höheren der beiden
    Werte“), und sie ist einer von beiden. -/
theorem gutschriftsbasis_hoeherer (f v : Nat) :
    f ≤ gutschriftsbasisCent f v ∧ v ≤ gutschriftsbasisCent f v ∧
      (gutschriftsbasisCent f v = f ∨ gutschriftsbasisCent f v = v) := by
  unfold gutschriftsbasisCent; omega

/-! ## Aufzinsungssatz der Sicherheits-VRG (§ 12a Abs 1 Z 3) -/

/-- Der Aufzinsungssatz (zweifach in Basispunkten) ist `max 0 (r − 150)` für jede Rendite `r`: die halbe Rendite
    abzüglich 0,75 Prozentpunkte, nicht negativ (Satz 2). -/
theorem aufzinsung_eq_max (r : Int) : (aufzinsungZweifachBp r : Int) = max 0 (r - 150) := by
  unfold aufzinsungZweifachBp; omega

/-- Der Satz ist null genau dann, wenn die Rendite höchstens 1,50 % beträgt. -/
theorem aufzinsung_null_gdw (r : Int) : aufzinsungZweifachBp r = 0 ↔ r ≤ 150 := by
  unfold aufzinsungZweifachBp; omega

/-- Der Satz steigt mit der Rendite nie ab (für alle Renditen). -/
theorem aufzinsung_mono (r r' : Int) (h : r ≤ r') : aufzinsungZweifachBp r ≤ aufzinsungZweifachBp r' := by
  unfold aufzinsungZweifachBp; omega

/-- Beide Definitionen rechnen dieselbe Schwelle (§ 2 Abs 2 und § 12a Abs 1 Z 3 nennen dieselbe Formel): ab 1,50 % Rendite ist
    ein Fehlbetrag zu ermitteln genau dann, wenn der doppelte Ertrag unter dem Aufzinsungssatz (zweifach) liegt. -/
theorem fehlbetrag_gdw_aufzinsung (e r : Int) (hr : 150 ≤ r) :
    fehlbetragFestgestellt e r = true ↔ 2 * e < (aufzinsungZweifachBp r : Int) := by
  rw [fehlbetrag_gdw]; unfold aufzinsungZweifachBp; omega

/-- Beispiel zu `fehlbetrag_gdw_aufzinsung`: Bei 4,00 % Rendite (400) ist der Satz zweifach 250: Ein Ertrag von 124
    Basispunkten unterschreitet 1,25 % (Fehlbetrag), 125 nicht. -/
example : aufzinsungZweifachBp 400 = 250 ∧ fehlbetragFestgestellt 124 400 = true ∧
    fehlbetragFestgestellt 125 400 = false := by decide

/-! ## Gutschrift der Differenz (§ 12a Abs 1 Z 4) -/

/-- Mit Entnahme ist die neue Pension plus Gutschrift das Maximum aus garantierter und neuer Pension: die Gutschrift
    bringt die Pension genau auf die Garantie, wenn sie darunter liegt, sonst bleibt sie. -/
theorem zuschuss_ergaenzt_auf_garantie (g n : Nat) :
    n + zuschussCent true g n = max g n := by
  unfold zuschussCent
  by_cases h : n < g <;> simp [h] <;> omega

/-- Die Gutschrift ist nie größer als die garantierte Pension, für jede Eingabe und mit oder ohne Entnahme. -/
theorem zuschuss_nie_ueber_garantie (b : Bool) (g n : Nat) : zuschussCent b g n ≤ g := by
  unfold zuschussCent; split <;> omega

/-- Ohne Entnahme der Deckungsrückstellung wird nie etwas gutgeschrieben. -/
theorem zuschuss_ohne_entnahme (g n : Nat) : zuschussCent false g n = 0 := by
  unfold zuschussCent; simp

/-- Je höher die neu berechnete Pension, desto kleiner die Gutschrift (nie größer). -/
theorem zuschuss_antiton (b : Bool) (g n n' : Nat) (h : n ≤ n') : zuschussCent b g n' ≤ zuschussCent b g n := by
  unfold zuschussCent
  by_cases h : n < g <;> by_cases h' : n' < g <;> cases b <;> simp [h, h'] <;> omega

/-- Die Gutschrift ist positiv genau dann, wenn eine Entnahme vorliegt und die neue Pension unter der Garantie liegt. -/
theorem zuschuss_pos_gdw (b : Bool) (g n : Nat) : 0 < zuschussCent b g n ↔ (b = true ∧ n < g) := by
  unfold zuschussCent
  by_cases h : n < g <;> cases b <;> simp [h] <;> omega

/-- Beispiel zu `zuschuss_ergaenzt_auf_garantie`: 1 000,00 Euro garantiert, 950,00 Euro neu: 50,00 Euro; bei 1 050,00 Euro
    neu nichts. -/
example : zuschussCent true 100000 95000 = 5000 ∧ 95000 + 5000 = max 100000 95000 ∧
    zuschussCent true 100000 105000 = 0 := by decide

/-- Beispiel zur Grenze: Ein Cent unter der Garantie wird ein Cent gutgeschrieben, bei Gleichheit nichts, ohne Entnahme
    nichts. -/
example : zuschussCent true 100000 99999 = 1 ∧ zuschussCent true 100000 100000 = 0 ∧
    zuschussCent false 100000 99999 = 0 := by decide

/-! ## Wechsel in die Sicherheits-VRG (§ 12a Abs 2) -/

/-- Der Wechsel ist zulässig genau dann, wenn die Leistung nicht abgerufen ist, der Anwartschaftsberechtigte nachweislich
    informiert ist und die Erklärung mit dem Abruf oder ab dem Jahr abgegeben wird, in dem er das 55. Lebensjahr
    vollendet (für jedes Geburts- und Erklärungsjahr). -/
theorem wechsel_zulaessig_gdw (g e : Nat) (abgerufen mitAbruf info : Bool) :
    wechselInSicherheitsVRG g e abgerufen mitAbruf info = .zulaessig ↔
      (abgerufen = false ∧ info = true ∧ (mitAbruf = true ∨ g + 55 ≤ e)) := by
  unfold wechselInSicherheitsVRG
  cases abgerufen <;> cases info <;> cases mitAbruf <;> simp <;> omega

/-- Wer in einem Jahr zulässig erklären kann, kann es in jedem späteren Jahr ebenso (Abruf und Information unverändert). -/
theorem wechsel_spaeter_bleibt_zulaessig (g e e' : Nat) (abgerufen mitAbruf info : Bool) (h : e ≤ e')
    (hz : wechselInSicherheitsVRG g e abgerufen mitAbruf info = .zulaessig) :
    wechselInSicherheitsVRG g e' abgerufen mitAbruf info = .zulaessig := by
  rw [wechsel_zulaessig_gdw] at hz ⊢
  obtain ⟨a, b, c⟩ := hz
  refine ⟨a, b, ?_⟩
  rcases c with c | c
  · exact Or.inl c
  · exact Or.inr (by omega)

/-- Nach dem Abruf geht der Wechsel in keinem Jahr und bei keiner Information (§ 12a Abs 2: „bis spätestens zum Zeitpunkt
    des Abrufes“). -/
theorem wechsel_nach_abruf_nie (g e : Nat) (mitAbruf info : Bool) :
    wechselInSicherheitsVRG g e true mitAbruf info = .unzulaessigNachAbruf := by
  unfold wechselInSicherheitsVRG; simp

/-- Vor dem Jahr des 55. Lebensjahres geht der Wechsel nur mit dem Abruf. -/
theorem wechsel_vor_55_nur_mit_abruf (g e : Nat) (abgerufen info : Bool) (h : e < g + 55) :
    wechselInSicherheitsVRG g e abgerufen false info ≠ .zulaessig := by
  rw [Ne, wechsel_zulaessig_gdw]; simp; omega

/-- Beispiel: Wer 1980 geboren ist, kann ab 2035 erklären (1980 + 55); 2034 ohne Abruf nicht, 2034 mit Abruf schon. -/
example : wechselInSicherheitsVRG 1980 2035 false false true = .zulaessig ∧
    wechselInSicherheitsVRG 1980 2034 false false true = .zuFrueh ∧
    wechselInSicherheitsVRG 1980 2034 false true true = .zulaessig := by decide

/-- Für jeden Tag mit Tageszahl bis 31 geht die Erklärung bis 31. Oktober ein genau dann, wenn der Monat höchstens 10
    ist (der 31. Oktober ist in jedem Jahr der letzte rechtzeitige Tag). -/
theorem bis31_gdw_monat (d : Datum) (h : d.tag ≤ 31) : Gemeinschaft.bis31Oktober d = true ↔ d.monat ≤ 10 := by
  unfold Gemeinschaft.bis31Oktober Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, true_and]
  omega

/-- § 12a Abs 2 Satz 2 und § 12 Abs 7 Z 2 PKG (bis 2027) legen denselben Termin fest: Beide Funktionen sind für jede Eingabe
    gleich (ausgewiesen: gleicher Aufbau). -/
theorem termin_gleich_gemeinschaft (d : Datum) (b : Bool) :
    terminSicherheitsVRG d b = Gemeinschaft.termin2027 d b := by
  unfold terminSicherheitsVRG Gemeinschaft.termin2027; rfl

/-- Beispiel: Eingang am 31. Oktober 2030 wirkt zum 1. Jänner 2031; am 1. November 2030 nur noch mit dem Abruf. -/
example : terminSicherheitsVRG ⟨2030, 10, 31⟩ false = .zumJaenner ⟨2031, 1, 1⟩ ∧
    terminSicherheitsVRG ⟨2030, 11, 1⟩ false = .nichtRechtzeitig ∧
    terminSicherheitsVRG ⟨2030, 11, 1⟩ true = .mitErsterPension := by decide

/-! ## Sollwert der Schwankungsrückstellung (§ 24 Abs 4) -/

/-- Der Sollwert (Cent) ist zulässig genau dann, wenn das Vermögen höchstens das Zehnfache und mindestens das Fünffache
    des Sollwerts beträgt (10 vH und 20 vH, beide Grenzen eingeschlossen; für alle Beträge). -/
theorem sollwert_gdw (s v : Nat) : sollwertZulaessig s v = true ↔ (v ≤ 10 * s ∧ 5 * s ≤ v) := by
  unfold sollwertZulaessig
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Das Band ist zusammenhängend: Liegen zwei Sollwerte im Band, auch jeder dazwischen. -/
theorem sollwert_zusammenhaengend (s₁ s₂ s₃ v : Nat) (h₁ : s₁ ≤ s₂) (h₂ : s₂ ≤ s₃)
    (a : sollwertZulaessig s₁ v = true) (c : sollwertZulaessig s₃ v = true) : sollwertZulaessig s₂ v = true := by
  rw [sollwert_gdw] at a c ⊢; omega

/-- Ein zulässiger Sollwert in ganzen Cent existiert genau dann, wenn das Vermögen null ist oder mindestens 5 Cent
    beträgt. Bei 1 bis 4 Cent liegt keine ganze Zahl im Band (Modellartefakt der Rechnung in Cent, nicht Aussage des
    Gesetzes). -/
theorem sollwert_vorhanden_gdw (v : Nat) : (∃ s, sollwertZulaessig s v = true) ↔ (v = 0 ∨ 5 ≤ v) := by
  constructor
  · rintro ⟨s, hs⟩
    rw [sollwert_gdw] at hs; omega
  · intro h
    refine ⟨(v + 9) / 10, ?_⟩
    rw [sollwert_gdw]; omega

/-- Beispiel: Bei einem Vermögen von 3 Cent gibt es keinen zulässigen Sollwert (0 Cent ist unter 10 vH, 1 Cent über 20 vH);
    bei 5 Cent genau den Sollwert von 1 Cent, bei 100 Cent alle von 10 bis 20 Cent. -/
example : sollwertZulaessig 0 3 = false ∧ sollwertZulaessig 1 3 = false ∧ sollwertZulaessig 1 5 = true ∧
    sollwertZulaessig 0 5 = false ∧ sollwertZulaessig 2 5 = false ∧ sollwertZulaessig 0 0 = true ∧
    sollwertZulaessig 0 1 = false ∧ sollwertZulaessig 1 1 = false ∧ sollwertZulaessig 0 4 = false ∧
    sollwertZulaessig 1 4 = false ∧
    sollwertZulaessig 9 100 = false ∧ sollwertZulaessig 10 100 = true ∧ sollwertZulaessig 20 100 = true ∧
    sollwertZulaessig 21 100 = false := by decide

end AustrianLawLean.PKG.ErtragAllaussagen
