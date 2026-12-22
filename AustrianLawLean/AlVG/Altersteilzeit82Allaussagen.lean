import AustrianLawLean.AlVG.Altersteilzeit82

/-!
# Übergangsbestimmungen zum Altersteilzeitgeld (§ 82 AlVG): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `AlVG.Altersteilzeit82` für **alle** Tage, Laufzeitbeginne und Zahlen, wo das Ausgangsmodul die Grenzen nur an einzelnen Daten
(`abs1_beispiele`, `dauer_beispiele`, `wochen_beispiele`, `aufwandsersatz_beispiele`) oder für vier Jahre prüft. Es ändert keine Definition und fügt dem Gesetzestext
nichts hinzu; Wortlaut, Dokumentnummer (`NOR40280228`) und Fassung (geltende Fassung vom 16. Dezember 2026) stehen im Kopf von `AlVG.Altersteilzeit82`. Keine neue
Rechtsprechung: Die Rechtssätze zu § 82 stehen dort.

Alle Sätze gelten für das **Modell** (Lesarten der Spannungen im Ausgangsmodul bleiben unentschieden). Wo ein Satz Grenzen für ein Datum voraussetzt, stehen sie als Hypothese
(`1 ≤ monat`, `monat ≤ 12`, `1 ≤ tag`, `tag ≤ 31`); sie schließen nicht aus, dass der Tag im Monat fehlt (etwa 31. Februar); die Sätze sind dadurch nur stärker.

## Befunde

* **Abs 1: das Fenster der Vereinbarung (`abs1_fenster_alle_tage`):** Für jeden gültigen Tag des Wirksamwerdens (und erfüllte übrige Voraussetzungen) gilt Abs 1 genau dann, wenn
  die Vereinbarung im Jahr 2003 ab April wirksam wurde, also im Zeitraum 1. April bis 31. Dezember 2003. Das Ausgangsmodul zeigt das nur an den Tagen um die beiden Grenzen.
* **Abs 2 Satz 1 und 2: „nur dann, wenn“ (`abs2_ja_gdw`, `abs2_nein_gdw`, `abs2_ja_unabhaengig`):** `ja` steht nur bei einer Vereinbarung vor dem 1. Jänner 2005 mit
  Übergangsrecht ohne Bezug, und die Bedingung des Satzes 2 (Laufzeit nach dem frühestmöglichen Stichtag) ändert daran nichts. Ab dem 1. Jänner 2005 ist `ja` nie das Ergebnis; `nein` genau dann,
  wenn die Voraussetzungen des Satzes 1 vorliegen, die Vereinbarung später wirksam wurde und die Bedingung des Satzes 2 fehlt (mit ihr bleibt es `offen`: die Bedingung ist notwendig, nicht hinreichend).
* **Abs 5: COVID-19 (`covid_zeitraum_alle_tage`, `covid_schadet_ja`, `covid_fortsetzung_feststehend`, `covid_schadet_nein_oder_wertung`, `tage_covid_schranke`, `jahreszeitraum_schranken`):** Der Zeitraum 15. März 2020 bis 31. März 2022 gilt für jeden Tag (Monat 1 bis 12, Tag 1 bis 31)
  (ausgeschrieben in Jahr, Monat und Tag). `ja` steht nur, wenn die Wertung `ja` ist, beide Enden im Zeitraum liegen, die Unterbrechung nicht rückwärts läuft und das Dienstverhältnis fortgesetzt wird;
  wird es nicht fortgesetzt, ist das Ergebnis `nein`, auch bei offener Wertung (Feststehend schlägt offen). `nein` heißt wie im Grundmodul nur, dass Abs 5 nicht eingreift, nicht, dass die Unterbrechung schadet; eine nur teilweise im Zeitraum liegende Unterbrechung erfasst `covidSchadetNicht` nicht (Lesart des Grundmoduls). Die im Zeitraum liegenden Tage einer Unterbrechung sind höchstens 747 (die Länge des Zeitraums, `covid_zeitraum_747`; die Zahl folgt aus der Modellierung, der Text nennt sie nicht,
  `tage_covid_schranke`) und nie mehr als die Länge der Unterbrechung (`tage_covid_im_intervall`); der verlängerte Jahreszeitraum liegt damit höchstens 747 Tage über den Basistagen.
* **Abs 6 (`abs6_satz1_gdw`, `abs6_satz2_gdw`):** Satz 1 greift (bei früherem Pensionsantrittsalter) für jeden Bewilligungstag bis 31. Dezember 2022 (Jahr höchstens 2022; Stichtag 1. Jänner 2023 ist Annahme des Ausgangsmoduls), Satz 2 für jeden Antragstag bis 31. Dezember 2023 (Jahr höchstens 2023; „Ende 2023“ als 31. Dezember ist Lesart des Ausgangsmoduls), bei weiblichen Versicherten und höchstens sechs Monaten nach dem Regelpensionsalter.
* **Abs 7 (`neues_recht_blockzeit_gdw`, `berechnung_blockzeit_ja`, `neues_recht_blockzeit_mono`, `aufwandsersatz_schranken`, `aufwandsersatz_antiton`):** Die Neufassung gilt für jeden Laufzeitbeginn ab dem 1. November 2026
  und dann für jeden späteren; der offene Fall des Satzes 5 (Anspruchsbeginn nach Laufzeitbeginn) entsteht dort nicht: das Ergebnis ist `ja`, unabhängig vom Anspruchsbeginn, und `offen` kommt nur bei Laufzeit bis 31. Oktober 2026 mit Anspruchsbeginn ab 1. November 2026 vor (`berechnung_blockzeit_offen_nur`). Die Neufassung betrifft nach Satz 4 nur § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz; das Modell hat keinen Blockzeit-Parameter (die Sätze gelten für Blockzeitvereinbarungen, von denen Satz 4 spricht). Dass der Fall mit Laufzeit bis 31. Oktober 2026 und Anspruchsbeginn danach `offen` bleibt, ist die Entscheidung des Grundmoduls (wie zu § 79 Abs 194); nach dem letzten Satz des Abs 7 liegt auch die Lesart nahe, dass dann die Neufassung gilt. Soweit das Modell einen Anteil nach Abs 7 ausweist (`some p`), ist er
  höchstens 42,5 vH und null genau ab dem maßgeblichen Jahr 2029; er steigt mit dem maßgeblichen Jahr nie (bei gleichem Antragstag). Bewiesen ist das für die Promillewerte 425, 350, 275, 200, 100 und 0 des Modells (`aufwandsersatzPromille`).
* **Abs 8 (`hoechstdauer_antiton`, `hoechstdauer_schranken`, `erfuellung_schranken`, `erfuellung_antiton_monate`, `wochen_schranken`, `wochen_monoton`, `wochen_aussage_gdw`):** Soweit das Modell eine Höchstdauer in Halbjahren bestimmt, ist sie mindestens dreieinhalb und höchstens viereinhalb Jahre (7 bis 9 Halbjahre)
  und wird mit dem Laufzeitbeginn nie länger; ab Laufzeit 1. Jänner 2029 bestimmt das Modell keine (`some .offen`, wörtlich träfen Z 1 und Z 2 weiter zu), dort sagt der Satz nichts. Eine bloße Erfüllung (ohne Bezug, bei Regelpensionsalter binnen fünf Jahren) schadet nicht, solange höchstens sechs Monate je Halbjahr der Höchstdauer, also höchstens 54 Monate, seit Laufzeitbeginn vergangen sind (`erfuellung_schadet_nicht_bis`) (Zählung ab Laufzeitbeginn in vollen Monaten ist Lesart des Ausgangsmoduls); danach sagt Abs 8 nichts (`none`). Das gilt auch bei weniger Monaten (`erfuellung_antiton_monate`). Die erforderlichen
  Wochen liegen für jeden Laufzeitbeginn zwischen 788 und 884, sinken mit späterem Laufzeitbeginn nie und sind genau dann bestimmt, wenn die Laufzeit nach dem 31. Dezember 2025 beginnt.

**Annahmen:** (1) Alle Sätze betreffen die Definitionen von `AlVG.Altersteilzeit82` in der dort geprüften Fassung; ändert eine Novelle eine Zahl, bricht der Beweis. (2) Die Lesarten
des Ausgangsmoduls werden hier nicht entschieden, aber fortgeschrieben, wo es sie festlegt: die spätere Ziffer geht vor (Abs 8 Z 1 bis 3), der Zeitraum des Abs 8 Schlussteil Satz 2 zählt ab Laufzeitbeginn in vollen Monaten,
„Ende 2023“ ist der 31. Dezember 2023 (Abs 6 Satz 2), der Stichtag 1. Jänner 2023 (Abs 6 Satz 1). Gilt eine andere Lesart, gelten die betroffenen Sätze für `hoechstdauerHalbjahre`, `erfuellungSchadetNicht`, `abs6Satz1`, `abs6Satz2` nur wie definiert.
(3) „Antiton“ heißt: nie steigend; „monoton“: nie fallend.

## Nicht modelliert

Dieses Modul fügt zu `AlVG.Altersteilzeit82` nichts hinzu. Offen bleiben dort die Lesarten (Kalendermonat nach Erreichung, überschneidende Ziffern in Abs 8, Zeitraum in Abs 8 Schlussteil Satz 2)
und die Folgen späterer Abänderungen (VwGH 2008/08/0120).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 82 AlVG (Allaussagen) | `neues_recht_blockzeit_mono`, `hoechstdauer_antiton`, `wochen_monoton`, `aufwandsersatz_antiton`

namespace AustrianLawLean.AlVG.Altersteilzeit82Allaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AlVG.Inkrafttreten79 (d)
open AustrianLawLean.AlVG.Altersteilzeit82

/-! ## Hilfssätze über die Ordnung der Tage (ausgewiesen: Entfaltung von `Datum.lt` und `Datum.le`) -/

/-- Ausgewiesen (Entfaltung von `Datum.lt`): `a` liegt vor `b` genau dann, wenn Jahr, Monat, Tag lexikographisch kleiner sind. -/
private theorem datum_lt_iff (a b : Datum) : Datum.lt a b = true ↔
    a.jahr < b.jahr ∨ (a.jahr = b.jahr ∧ (a.monat < b.monat ∨ (a.monat = b.monat ∧ a.tag < b.tag))) := by
  simp [Datum.lt]

/-- Ausgewiesen (Entfaltung von `Datum.le`): `a` liegt nicht nach `b` genau dann, wenn Jahr, Monat, Tag lexikographisch nicht größer sind. -/
private theorem datum_le_iff (a b : Datum) : Datum.le a b = true ↔
    a.jahr < b.jahr ∨ (a.jahr = b.jahr ∧ (a.monat < b.monat ∨ (a.monat = b.monat ∧ a.tag ≤ b.tag))) := by
  simp [Datum.le]

/-- Hilfssatz: Liegt `a` nicht nach `x` und `x` vor `b`, so liegt `a` vor `b` (für beliebige Werte). -/
private theorem datum_le_lt (a x b : Datum) (h1 : Datum.le a x = true) (h2 : Datum.lt x b = true) : Datum.lt a b = true := by
  rw [datum_lt_iff] at h2 ⊢; rw [datum_le_iff] at h1; omega

/-- Hilfssatz: Liegt `x` vor `a` und `a` nicht nach `b`, so liegt `x` vor `b` (für beliebige Werte). -/
private theorem datum_lt_le (x a b : Datum) (h1 : Datum.lt x a = true) (h2 : Datum.le a b = true) : Datum.lt x b = true := by
  rw [datum_lt_iff] at h1 ⊢; rw [datum_le_iff] at h2; omega

/-! ## Abs 1: das Fenster der Vereinbarung -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (Abs 1, für jeden Tag):** Für jeden gültigen Tag des Wirksamwerdens gilt Abs 1 (bei erfüllten übrigen Voraussetzungen) genau dann, wenn die Vereinbarung im Jahr 2003 ab April wirksam wurde,
    das heißt nach dem 31. März 2003 und vor dem 1. Jänner 2004.
    @key art7p82/abs1 -/
theorem abs1_fenster_alle_tage (w : Datum) (hm : 1 ≤ w.monat) (ht0 : 1 ≤ w.tag) (ht : w.tag ≤ 31) :
    abs1Anwendbar w true true true = some true ↔ w.jahr = 2003 ∧ 4 ≤ w.monat := by
  unfold abs1Anwendbar
  split
  · rename_i h
    simp only [Bool.and_true, Bool.and_eq_true, datum_lt_iff, d] at h
    simp only [true_iff]
    exact ⟨by omega, by omega⟩
  · rename_i h
    simp only [Bool.and_true, Bool.and_eq_true, datum_lt_iff, d] at h
    simp only [reduceCtorEq, false_iff]
    intro ⟨h1, h2⟩
    omega

/-- Beispiel zu `abs1_fenster_alle_tage`: Der 1. 4. 2003 liegt im Fenster, der 31. 3. 2003 und der 1. 1. 2004 nicht. -/
example : abs1Anwendbar (d 2003 4 1) true true true = some true ∧ abs1Anwendbar (d 2003 3 31) true true true = none ∧
    abs1Anwendbar (d 2004 1 1) true true true = none := by decide

/-! ## Abs 2: Pensionsleistung nur auf Grund des Übergangsrechts -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (Abs 2, `ja` genau):** `ja` steht genau dann, wenn die Leistung nur auf Grund des Übergangsrechts vorliegt, nicht bezogen wird und die Vereinbarung vor dem 1. Jänner 2005 wirksam wurde.
    Für Vereinbarungen ab dem 1. Jänner 2005 ist `ja` nie das Ergebnis (Satz 2: „nur dann, wenn“ nennt eine notwendige Bedingung).
    @key art7p82/abs2/satz1 -/
theorem abs2_ja_gdw (nu bez l : Bool) (w : Datum) :
    abs2NichtEntgegen nu bez w l = .ja ↔ (nu = true ∧ bez = false ∧ Datum.lt w (d 2005 1 1) = true) := by
  unfold abs2NichtEntgegen
  cases nu <;> cases bez <;> cases l <;> by_cases h : Datum.lt w (d 2005 1 1) = true <;> simp [h]

/-- **Satz (Abs 2, `nein` genau):** `nein` steht genau dann, wenn die Voraussetzungen des Satzes 1 vorliegen, die Vereinbarung ab dem 1. Jänner 2005 wirksam wurde und die Bedingung des Satzes 2
    fehlt; mit ihr bleibt es `offen`.
    @key art7p82/abs2/satz2 -/
theorem abs2_nein_gdw (nu bez l : Bool) (w : Datum) :
    abs2NichtEntgegen nu bez w l = .nein ↔
      (nu = true ∧ bez = false ∧ Datum.lt w (d 2005 1 1) = false ∧ l = false) := by
  unfold abs2NichtEntgegen
  cases nu <;> cases bez <;> cases l <;> by_cases h : Datum.lt w (d 2005 1 1) = true <;> simp [h]

/-- **Satz (Abs 2, unerheblich):** Ob die Laufzeit nach dem frühestmöglichen Stichtag festgelegt wurde (Satz 2), ändert nichts daran, ob `ja` das Ergebnis ist. -/
theorem abs2_ja_unabhaengig (nu bez : Bool) (w : Datum) :
    abs2NichtEntgegen nu bez w true = .ja ↔ abs2NichtEntgegen nu bez w false = .ja := by
  rw [abs2_ja_gdw, abs2_ja_gdw]

/-- Beispiel zu `abs2_ja_gdw`, `abs2_nein_gdw` und `abs2_ja_unabhaengig`: Vereinbarung am 31. 12. 2004 `ja`, am 1. 1. 2005 `nein` ohne die Bedingung des Satzes 2, mit ihr `offen`. -/
example : abs2NichtEntgegen true false (d 2004 12 31) false = .ja ∧ abs2NichtEntgegen true false (d 2004 12 31) true = .ja ∧
    abs2NichtEntgegen true false (d 2005 1 1) false = .nein ∧ abs2NichtEntgegen true false (d 2005 1 1) true = .offen := by decide

/-! ## Abs 5: COVID-19 -/

/-- Ausgewiesen (Entfaltung der Definition). **Satz (Abs 5, für jeden Tag):** Ein gültiger Tag liegt im Zeitraum genau dann, wenn er nicht vor dem 15. März 2020 und nicht nach dem 31. März 2022 liegt (in Jahr, Monat und Tag ausgeschrieben).
    @key art7p82/abs5/satz1 -/
theorem covid_zeitraum_alle_tage (t : Datum) (hm : 1 ≤ t.monat) (hm2 : t.monat ≤ 12) (ht : 1 ≤ t.tag) (ht2 : t.tag ≤ 31) :
    imCovidZeitraum t = true ↔ (2020 < t.jahr ∨ (t.jahr = 2020 ∧ (3 < t.monat ∨ (t.monat = 3 ∧ 15 ≤ t.tag)))) ∧
      (t.jahr < 2022 ∨ (t.jahr = 2022 ∧ (t.monat < 3 ∨ (t.monat = 3 ∧ t.tag ≤ 31)))) := by
  simp only [imCovidZeitraum, covidBeginn, covidEnde, Bool.and_eq_true, datum_le_iff, d]
  omega

/-- Beispiel zu `covid_zeitraum_alle_tage`: der 15. 3. 2020 und der 31. 3. 2022 im Zeitraum, der 14. 3. 2020 und der 1. 4. 2022 nicht. -/
example : imCovidZeitraum (d 2020 3 15) = true ∧ imCovidZeitraum (d 2022 3 31) = true ∧
    imCovidZeitraum (d 2020 3 14) = false ∧ imCovidZeitraum (d 2022 4 1) = false := by decide

/-- **Satz (Abs 5 Satz 1, `ja` nur mit allen Bedingungen):** `ja` steht nur, wenn die Wertung `ja` ist, beide Enden im Zeitraum liegen, die Unterbrechung nicht rückwärts läuft und das
    Dienstverhältnis fortgesetzt wird.
    @key art7p82/abs5/satz1 -/
theorem covid_schadet_ja (v b : Datum) (f : Wertung) (fort : Bool) (h : covidSchadetNicht v b f fort = .ja) :
    f = .ja ∧ imCovidZeitraum v = true ∧ imCovidZeitraum b = true ∧ Datum.le v b = true ∧ fort = true := by
  unfold covidSchadetNicht at h
  split at h
  · rename_i hc; simp only [Bool.and_eq_true] at hc; exact ⟨h, hc.1.1.1, hc.1.1.2, hc.1.2, hc.2⟩
  · cases h

/-- **Satz (Abs 5 Satz 1, Feststehend schlägt offen):** Wird das Dienstverhältnis nicht fortgesetzt, ist das Ergebnis `nein`, auch wenn die Wertung der Folge von Maßnahmen offen ist. -/
theorem covid_fortsetzung_feststehend (v b : Datum) (f : Wertung) :
    covidSchadetNicht v b f false = .nein := by
  simp [covidSchadetNicht]

/-- **Satz (Abs 5 Satz 1):** Das Ergebnis ist entweder `nein` oder genau die Wertung der Folge von Maßnahmen; ist diese nicht `ja`, ist das Ergebnis nie `ja`. -/
theorem covid_schadet_nein_oder_wertung (v b : Datum) (f : Wertung) (fort : Bool) :
    covidSchadetNicht v b f fort = .nein ∨ covidSchadetNicht v b f fort = f := by
  unfold covidSchadetNicht; split <;> simp

/-- Beispiel zu `covid_schadet_ja`, `covid_fortsetzung_feststehend` und `covid_schadet_nein_oder_wertung`: im Zeitraum fortgesetzt mit offener Wertung `offen`; nicht fortgesetzt `nein`; ein Ende nach dem Zeitraum `nein`. -/
example : covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .offen true = .offen ∧ covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .offen false = .nein ∧
    covidSchadetNicht (d 2022 3 1) (d 2022 4 1) .ja true = .nein ∧ covidSchadetNicht (d 2020 4 1) (d 2020 6 30) .ja true = .ja := by decide

/-- **Satz (Abs 5 Satz 5, Schranke des Modells):** Von den Tagen einer Unterbrechung zählen höchstens die Tage des COVID-Zeitraums, für jede Unterbrechung (`covid_zeitraum_747`: 747 Tage; der Text nennt die Zahl nicht).
    @key art7p82/abs5/satz5 -/
theorem tage_covid_schranke (von bis : Datum) : tageImCovidZeitraum von bis ≤ covidEnde.toTag + 1 - covidBeginn.toTag := by
  unfold tageImCovidZeitraum
  dsimp only
  split <;> omega

/-- **Satz (Abs 5 Satz 5):** Es zählen nie mehr Tage als die Unterbrechung selbst lang ist (`bis + 1 - von`). -/
theorem tage_covid_im_intervall (von bis : Datum) : tageImCovidZeitraum von bis ≤ bis.toTag + 1 - von.toTag := by
  unfold tageImCovidZeitraum
  dsimp only
  split <;> omega

/-- **Satz (Abs 5 Satz 5, Schranken des verlängerten Jahreszeitraums):** Ist der Jahreszeitraum verlängert (`some x`), dann liegt `x` zwischen den Basistagen und den Basistagen plus 747,
    und es lag ein Neuantrag vor und die Wertung war `ja`. -/
theorem jahreszeitraum_schranken (n : Bool) (f : Wertung) (basis : Nat) (v b : Datum) (x : Nat)
    (h : verlaengerterJahreszeitraumTage n f basis v b = some x) :
    basis ≤ x ∧ x ≤ basis + (covidEnde.toTag + 1 - covidBeginn.toTag) ∧ n = true ∧ f = .ja := by
  unfold verlaengerterJahreszeitraumTage at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, beq_iff_eq] at hc
    simp at h
    have := tage_covid_schranke v b
    exact ⟨by omega, by omega, hc.1, hc.2⟩
  · simp at h

/-- Ausgewiesen (durch `decide`): Der COVID-Zeitraum hat einschließlich beider Enden 747 Tage. -/
theorem covid_zeitraum_747 : covidEnde.toTag + 1 - covidBeginn.toTag = 747 := by decide +kernel

/-- Beispiel zu `tage_covid_im_intervall`: Eine Unterbrechung vom 1. 4. bis 30. 4. 2020 zählt 30 Tage (nicht mehr als ihre Länge); vom 1. 3. bis 31. 3. 2020 nur 17 (ab 15. 3.). -/
example : tageImCovidZeitraum (d 2020 4 1) (d 2020 4 30) = 30 ∧ tageImCovidZeitraum (d 2020 3 1) (d 2020 3 31) = 17 := by decide +kernel

/-- Beispiel zu `tage_covid_schranke` und `jahreszeitraum_schranken`: Ein Neuantrag mit 365 Basistagen und einer Unterbrechung über den ganzen Zeitraum (1. 1. 2020 bis 31. 12. 2022) verlängert auf 365 + 747 = 1112 Tage. -/
example : tageImCovidZeitraum (d 2020 1 1) (d 2022 12 31) = 747 ∧
    verlaengerterJahreszeitraumTage true .ja 365 (d 2020 1 1) (d 2022 12 31) = some 1112 := by decide +kernel

/-! ## Abs 6 -/

/-- **Satz (Abs 6 Satz 1, für jeden Tag):** Satz 1 greift (bei früherem Pensionsantrittsalter) für jeden Bewilligungstag (Monat und Tag mindestens 1) genau dann, wenn dessen Jahr höchstens 2022 ist (Stichtag 1. 1. 2023: Annahme des Ausgangsmoduls).
    @key art7p82/abs6/satz1 -/
theorem abs6_satz1_gdw (b : Datum) (f : Bool) (hm : 1 ≤ b.monat) (ht : 1 ≤ b.tag) :
    abs6Satz1 b f = some true ↔ f = true ∧ b.jahr ≤ 2022 := by
  unfold abs6Satz1
  cases f <;> simp [datum_lt_iff, d] <;> omega

/-- **Satz (Abs 6 Satz 2, für jeden Tag):** Satz 2 greift für jeden Antragstag (Monat höchstens 12, Tag höchstens 31; „Ende 2023“ als 31. 12. 2023 ist Lesart des Ausgangsmoduls) genau dann, wenn die Versicherte weiblich ist, das Jahr des Antrags höchstens 2023 ist und höchstens sechs Monate
    nach dem Regelpensionsalter liegen.
    @key art7p82/abs6/satz2 -/
theorem abs6_satz2_gdw (w : Bool) (a : Datum) (m : Nat) (hm : a.monat ≤ 12) (ht : a.tag ≤ 31) :
    abs6Satz2 w a m = some true ↔ w = true ∧ a.jahr ≤ 2023 ∧ m ≤ 6 := by
  unfold abs6Satz2
  cases w <;> by_cases h : Datum.le a (d 2023 12 31) = true <;> by_cases h2 : m ≤ 6 <;>
    simp [h, h2] <;> simp [datum_le_iff, d] at h <;> omega

/-- Beispiel zu `abs6_satz1_gdw` und `abs6_satz2_gdw`: bewilligt am 31. 12. 2022 ja, am 1. 1. 2023 nicht; Antrag am 31. 12. 2023 ja, am 1. 1. 2024 nicht. -/
example : abs6Satz1 (d 2022 12 31) true = some true ∧ abs6Satz1 (d 2023 1 1) true = none ∧
    abs6Satz2 true (d 2023 12 31) 6 = some true ∧ abs6Satz2 true (d 2024 1 1) 6 = none := by decide

/-! ## Abs 7: Blockzeitvereinbarungen -/

/-- **Satz (Abs 7 Satz 4, für jeden Tag):** Die Neufassung (von § 27 Abs 2 Z 3 lit a und Abs 5 erster Satz; das Modell hat keinen Blockzeit-Parameter) gilt für jeden Laufzeitbeginn genau dann, wenn er im Jahr 2026 im November oder Dezember oder nach 2026 liegt (also ab dem 1. November 2026).
    @key art7p82/abs7/satz4 -/
theorem neues_recht_blockzeit_gdw (l : Datum) (hm : 1 ≤ l.monat) (hm2 : l.monat ≤ 12) (ht : l.tag ≤ 31) :
    neuesRechtBlockzeit l = true ↔ 2026 < l.jahr ∨ (l.jahr = 2026 ∧ 11 ≤ l.monat) := by
  simp only [neuesRechtBlockzeit, datum_lt_iff, d]; omega

/-- **Satz (Abs 7 Satz 4 und 5, unerheblich):** Gilt die Neufassung nach Satz 4, ist die Berechnung `ja`, gleich wann der Anspruch beginnt; die offene Frage des Satzes 5 entsteht dort nicht.
    @key art7p82/abs7/satz5 -/
theorem berechnung_blockzeit_ja (l a a' : Datum) (h : neuesRechtBlockzeit l = true) :
    neueBerechnungBlockzeit l a = .ja ∧ neueBerechnungBlockzeit l a = neueBerechnungBlockzeit l a' := by
  simp [neueBerechnungBlockzeit, h]

/-- **Satz (Abs 7 Satz 4):** Gilt die Neufassung für einen Laufzeitbeginn, gilt sie für jeden späteren. -/
theorem neues_recht_blockzeit_mono (l l' : Datum) (h : neuesRechtBlockzeit l = true) (hl : Datum.le l l' = true) :
    neuesRechtBlockzeit l' = true := datum_lt_le _ _ _ h hl

/-- **Satz (Abs 7 Satz 5, `offen` nur dort):** Offen ist die Berechnung nur bei Laufzeitbeginn bis 31. Oktober 2026 und Anspruchsbeginn ab 1. November 2026.
    @key art7p82/abs7/satz5 -/
theorem berechnung_blockzeit_offen_nur (l a : Datum) (h : neueBerechnungBlockzeit l a = .offen) :
    neuesRechtBlockzeit l = false ∧ Datum.le (d 2026 11 1) l = false ∧ Datum.le (d 2026 11 1) a = true := by
  unfold neueBerechnungBlockzeit at h
  split at h
  · cases h
  · rename_i hn
    unfold AustrianLawLean.AlVG.Inkrafttreten79.neueBerechnung194 at h
    split at h
    · cases h
    · rename_i h1
      split at h
      · rename_i h2
        refine ⟨by simpa using hn, by simpa using h1, h2⟩
      · cases h

/-- Beispiel zu den vier Sätzen: Laufzeit am 1. 11. 2026 mit Anspruchsbeginn erst im Jahr 2027: Neufassung, Berechnung `ja`; ein späterer Beginn (1. 12. 2026) ebenso; Laufzeit am 31. 10. 2026:
    keine Neufassung, mit Anspruchsbeginn am 1. 11. 2026 `offen`. -/
example : neuesRechtBlockzeit (d 2026 11 1) = true ∧ neueBerechnungBlockzeit (d 2026 11 1) (d 2027 3 1) = .ja ∧
    neuesRechtBlockzeit (d 2026 12 1) = true ∧ neuesRechtBlockzeit (d 2026 10 31) = false ∧
    neueBerechnungBlockzeit (d 2026 10 31) (d 2026 11 1) = .offen := by decide

/-- Hilfssatz: Das maßgebliche Jahr liegt nie vor dem Jahr des Laufzeitbeginns (Abs 7 Satz 2). -/
theorem massgebliches_jahr_ge (l a : Datum) : l.jahr ≤ massgeblichesJahr l a := by
  unfold massgeblichesJahr
  split
  · rename_i h; rw [datum_lt_iff] at h; omega
  · omega

/-- **Satz (Abs 7 Satz 1, Schranken):** Hat der Aufwandsersatz einen Wert `p`, dann liegt eine Blockzeitvereinbarung vor, `p` ist höchstens 42,5 vH (425 Promille), und `p` ist null genau dann,
    wenn das maßgebliche Jahr 2029 oder später ist.
    @key art7p82/abs7/satz1 -/
theorem aufwandsersatz_schranken (b : Bool) (l a t : Datum) (p : Nat) (h : aufwandsersatzPromille b l a t = some p) :
    b = true ∧ p ≤ 425 ∧ (p = 0 ↔ 2029 ≤ massgeblichesJahr l a) := by
  unfold aufwandsersatzPromille at h
  cases b
  · simp at h
  · simp only [Bool.not_true, Bool.false_eq_true, ite_false] at h
    refine ⟨rfl, ?_⟩
    generalize massgeblichesJahr l a = j at h ⊢
    split at h <;> first | (split at h <;> simp at h <;> omega) | (simp at h; omega)

/-- **Satz (Abs 7 Satz 1 und 2, steigt nie):** Bei gleichem Antragstag steigt der abzugeltende Anteil mit dem maßgeblichen Jahr nie: ist das maßgebliche Jahr zweier Vereinbarungen kleiner oder gleich,
    ist der Anteil der späteren höchstens so groß.
    @key art7p82/abs7/satz2 -/
theorem aufwandsersatz_antiton (l a l' a' t : Datum) (p p' : Nat)
    (hj : massgeblichesJahr l a ≤ massgeblichesJahr l' a')
    (hp : aufwandsersatzPromille true l a t = some p) (hp' : aufwandsersatzPromille true l' a' t = some p') : p' ≤ p := by
  unfold aufwandsersatzPromille at hp hp'
  simp only [Bool.not_true, Bool.false_eq_true, ite_false] at hp hp'
  generalize massgeblichesJahr l a = j at hp hj
  generalize massgeblichesJahr l' a' = j' at hp' hj
  split at hp <;> split at hp' <;> (try split at hp) <;> (try split at hp') <;> simp at hp hp' <;> omega

/-- Beispiel zu `aufwandsersatz_schranken` und `aufwandsersatz_antiton`: Laufzeit 2025 350 Promille, Laufzeit 2028 100; Anspruch erst 2027 bei Laufzeit 2025: 200. -/
example : aufwandsersatzPromille true (d 2025 7 1) (d 2025 7 1) (d 2025 1 1) = some 350 ∧
    aufwandsersatzPromille true (d 2028 7 1) (d 2028 7 1) (d 2025 1 1) = some 100 ∧
    aufwandsersatzPromille true (d 2025 7 1) (d 2027 7 1) (d 2025 1 1) = some 200 := by decide

/-! ## Abs 8: Höchstdauer, Wochen und Erfüllung -/

/-- **Satz (Abs 8 Satz 1, für jeden Laufzeitbeginn):** Soweit beide Höchstdauern bestimmt sind (`some (.halbjahre _)`; für Laufzeiten ab 1. 1. 2029 und bis 31. 12. 2025 trifft das Modell keine Aussage,
    siehe Spannungen), wird die Dauer mit dem Laufzeitbeginn nie länger: Liegt `a` nicht nach `b`, ist die Dauer für `b` höchstens die für `a`.
    @key art7p82/abs8/satz1 -/
theorem hoechstdauer_antiton (a b : Datum) (hab : Datum.le a b = true) (n m : Nat)
    (ha : hoechstdauerHalbjahre true a = some (.halbjahre n)) (hb : hoechstdauerHalbjahre true b = some (.halbjahre m)) : m ≤ n := by
  unfold hoechstdauerHalbjahre at ha hb
  simp only [Bool.not_true, Bool.false_eq_true, ite_false] at ha hb
  split at ha <;> (try split at ha) <;> (try split at ha) <;> (try split at ha) <;>
  split at hb <;> (try split at hb) <;> (try split at hb) <;> (try split at hb) <;>
  first
  | (simp at ha; done) | (simp at hb; done)
  | (simp at ha hb; subst ha; subst hb; omega)
  | (simp at ha hb; subst ha; subst hb; exact absurd (datum_lt_le _ a b ‹_› hab) ‹_›)

/-- **Satz (Abs 8 Satz 1, Schranken):** Eine bestimmte Höchstdauer beträgt mindestens sieben und höchstens neun Halbjahre (dreieinhalb bis viereinhalb Jahre). -/
theorem hoechstdauer_schranken (w : Datum) (n : Nat) (h : hoechstdauerHalbjahre true w = some (.halbjahre n)) :
    7 ≤ n ∧ n ≤ 9 := by
  unfold hoechstdauerHalbjahre at h
  simp only [Bool.not_true, Bool.false_eq_true, ite_false] at h
  split at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> simp at h <;> omega

/-- Beispiel zu `hoechstdauer_antiton` und `hoechstdauer_schranken`: Laufzeit am 15. 6. 2026 neun, am 15. 6. 2027 acht, am 15. 6. 2028 sieben Halbjahre. -/
example : hoechstdauerHalbjahre true (d 2026 6 15) = some (.halbjahre 9) ∧ hoechstdauerHalbjahre true (d 2027 6 15) = some (.halbjahre 8) ∧
    hoechstdauerHalbjahre true (d 2028 6 15) = some (.halbjahre 7) := by decide

/-- **Satz (Abs 8 Schlussteil Satz 2, hinreichend):** Bestimmt das Modell eine Höchstdauer von `n` Halbjahren, so schadet eine bloße Erfüllung ohne Bezug nicht, solange höchstens
    `6 · n` Monate seit Laufzeitbeginn vergangen sind (Annahme: Regelpensionsalter binnen fünf Jahren; Zählung in vollen Monaten ab Laufzeitbeginn ist Lesart des Ausgangsmoduls). -/
theorem erfuellung_schadet_nicht_bis (l : Datum) (m n : Nat) (h : hoechstdauerHalbjahre true l = some (.halbjahre n)) (hm : m ≤ 6 * n) :
    erfuellungSchadetNicht true l m false true = some true := by
  simp [erfuellungSchadetNicht, h, hm]

example : erfuellungSchadetNicht true (d 2027 1 1) 48 false true = some true :=
  erfuellung_schadet_nicht_bis (d 2027 1 1) 48 8 (by decide) (by decide)

/-- **Satz (Abs 8 Schlussteil Satz 2, Schranken):** Steht fest, dass die Erfüllung nicht schadet (`some true`), dann bei Regelpensionsalter binnen fünf Jahren, ohne Bezug, bei bloßer Erfüllung und
    höchstens 54 Monate nach dem Laufzeitbeginn (Zählung ab Laufzeitbeginn: Lesart des Ausgangsmoduls). Eine Implikation: danach sagt Abs 8 nichts (`none`), nicht „schadet“.
    @key art7p82/abs8/s1/satz2 -/
theorem erfuellung_schranken (r : Bool) (l : Datum) (m : Nat) (bez nur : Bool)
    (h : erfuellungSchadetNicht r l m bez nur = some true) :
    r = true ∧ bez = false ∧ nur = true ∧ m ≤ 54 := by
  cases r
  · simp [erfuellungSchadetNicht, hoechstdauerHalbjahre] at h
  · unfold erfuellungSchadetNicht at h
    split at h
    · rename_i n hd
      have := hoechstdauer_schranken l n hd
      split at h
      · rename_i hc
        simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hc
        exact ⟨rfl, hc.1.1, hc.1.2, by have := hc.2; omega⟩
      · cases h
    · cases h

/-- **Satz (Abs 8 Schlussteil Satz 2, antiton in den Monaten):** Was nach `m` Monaten nicht schadet, schadet auch nach weniger Monaten nicht. -/
theorem erfuellung_antiton_monate (r : Bool) (l : Datum) (m m' : Nat) (bez nur : Bool) (h : m' ≤ m)
    (hs : erfuellungSchadetNicht r l m bez nur = some true) : erfuellungSchadetNicht r l m' bez nur = some true := by
  unfold erfuellungSchadetNicht at hs ⊢
  split at hs
  · rename_i n hd
    simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hs ⊢
    split at hs
    · rename_i hc
      have hp : (bez = false ∧ nur = true) ∧ m' ≤ 6 * n := ⟨hc.1, by have := hc.2; omega⟩
      simp [hp]
    · cases hs
  · cases hs

/-- Beispiel zu `erfuellung_schranken` und `erfuellung_antiton_monate`: Bei Laufzeit ab 1. 1. 2026 (54 Monate) nach 54 Monaten ja, nach 30 Monaten ja, nach 55 Monaten keine Aussage. -/
example : erfuellungSchadetNicht true (d 2026 1 1) 54 false true = some true ∧ erfuellungSchadetNicht true (d 2026 1 1) 30 false true = some true ∧
    erfuellungSchadetNicht true (d 2026 1 1) 55 false true = none := by decide

/-- Ausgewiesen (durch `decide`): Die Tabelle des Abs 8 steigt Zeile für Zeile. -/
theorem wochen_tabelle_sortiert : wochenTabelle.Pairwise (fun x y => x.2 ≤ y.2) := by decide

/-- Ausgewiesen (durch `decide`): Jede Zeile der Tabelle liegt zwischen 788 und 884 Wochen und hat bei Division durch 8 den Rest 4. -/
theorem wochen_tabelle_schranken : ∀ z ∈ wochenTabelle, 788 ≤ z.2 ∧ z.2 ≤ 884 ∧ z.2 % 8 = 4 := by decide

/-- Ausgewiesen (durch `decide`): Alle Tage der Tabelle liegen nicht vor dem 31. 12. 2025. -/
theorem wochen_tabelle_ab_2025 : ∀ z ∈ wochenTabelle, Datum.le (d 2025 12 31) z.1 = true := by decide

/-- Hilfssatz über Listen: Wächst das Prädikat von `p` zu `q` (`p` impliziert `q`) und steigen die Werte der sortierten Liste, ist der Wert des letzten Elements der Teilliste für `q` mindestens so groß wie der für `p`. -/
theorem last_filter_mono (L : List (Datum × Nat)) (hs : L.Pairwise (fun x y => x.2 ≤ y.2)) (p q : Datum × Nat → Bool)
    (hpq : ∀ z, p z = true → q z = true) (x : Datum × Nat) (hx : (L.filter p).getLast? = some x) :
    ∃ y, (L.filter q).getLast? = some y ∧ x.2 ≤ y.2 := by
  have hxm : x ∈ L.filter p := List.mem_of_getLast? hx
  have hxq : x ∈ L.filter q := by
    rw [List.mem_filter] at hxm ⊢; exact ⟨hxm.1, hpq _ hxm.2⟩
  have hsub : (L.filter q).Pairwise (fun x y => x.2 ≤ y.2) := hs.sublist (List.filter_sublist)
  cases hl : (L.filter q).getLast? with
  | none => rw [List.getLast?_eq_none_iff] at hl; rw [hl] at hxq; cases hxq
  | some y =>
    refine ⟨y, rfl, ?_⟩
    obtain ⟨ys, hys⟩ := List.getLast?_eq_some_iff.1 hl
    rw [hys] at hxq hsub
    rw [List.mem_append] at hxq
    rcases hxq with hx1 | hx1
    · exact (List.pairwise_append.1 hsub).2.2 x hx1 y (by simp)
    · simp at hx1; subst hx1; exact Nat.le_refl _

/-- **Satz (Abs 8 Schlussteil Satz 1, Schranken):** Für jeden Laufzeitbeginn liegen die erforderlichen Wochen zwischen 788 und 884 und lassen bei Division durch 8 den Rest 4.
    @key art7p82/abs8/s1/satz1 -/
theorem wochen_schranken (w : Datum) (x : Nat) (h : wochenErforderlich w = some x) :
    788 ≤ x ∧ x ≤ 884 ∧ x % 8 = 4 := by
  unfold wochenErforderlich at h
  obtain ⟨z, hz, rfl⟩ := Option.map_eq_some_iff.1 h
  have hm := List.mem_of_getLast? hz
  rw [List.mem_filter] at hm
  exact wochen_tabelle_schranken z hm.1

/-- **Satz (Abs 8 Schlussteil Satz 1, fällt nie):** Die erforderlichen Wochen sinken mit späterem Laufzeitbeginn nie: Ist für `a` ein Wert bestimmt und liegt `a` nicht nach `b`, so ist auch für `b` einer bestimmt, und er ist mindestens so groß. -/
theorem wochen_monoton (a b : Datum) (hab : Datum.le a b = true) (x : Nat)
    (ha : wochenErforderlich a = some x) : ∃ y, wochenErforderlich b = some y ∧ x ≤ y := by
  unfold wochenErforderlich at ha ⊢
  obtain ⟨z, hz, rfl⟩ := Option.map_eq_some_iff.1 ha
  obtain ⟨y, hy, hle⟩ := last_filter_mono wochenTabelle wochen_tabelle_sortiert
    (fun z => Datum.lt z.1 a) (fun z => Datum.lt z.1 b) (fun z hz => by simpa using datum_lt_le _ _ _ (by simpa using hz) hab) z hz
  exact ⟨y.2, by rw [hy]; rfl, hle⟩

/-- **Satz (Abs 8 Schlussteil Satz 1, wo die Tabelle gilt):** Für einen Laufzeitbeginn ist ein Wert bestimmt genau dann, wenn er nach dem 31. Dezember 2025 liegt; bis dahin sagt Abs 8 nichts. -/
theorem wochen_aussage_gdw (w : Datum) :
    (∃ x, wochenErforderlich w = some x) ↔ Datum.lt (d 2025 12 31) w = true := by
  constructor
  · rintro ⟨x, hx⟩
    unfold wochenErforderlich at hx
    obtain ⟨z, hz, -⟩ := Option.map_eq_some_iff.1 hx
    have hm := List.mem_of_getLast? hz
    rw [List.mem_filter] at hm
    exact datum_le_lt _ _ _ (wochen_tabelle_ab_2025 z hm.1) (by simpa using hm.2)
  · intro h
    have hne : (wochenTabelle.filter (fun z => Datum.lt z.1 w)) ≠ [] := by
      intro he
      have : (d 2025 12 31, 788) ∈ wochenTabelle.filter (fun z => Datum.lt z.1 w) := by
        rw [List.mem_filter]; exact ⟨by decide, by simpa using h⟩
      rw [he] at this; cases this
    obtain ⟨y, hy⟩ := Option.isSome_iff_exists.1 (List.getLast?_isSome.2 hne)
    exact ⟨y.2, by unfold wochenErforderlich; rw [hy]; rfl⟩

/-- Beispiel zu `wochen_schranken`, `wochen_monoton` und `wochen_aussage_gdw`: Laufzeit am 15. 5. 2026 796 Wochen, am 15. 5. 2027 828, am 31. 12. 2025 keine Aussage. -/
example : wochenErforderlich (d 2026 5 15) = some 796 ∧ wochenErforderlich (d 2027 5 15) = some 828 ∧ wochenErforderlich (d 2025 12 31) = none := by decide

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := abs1_fenster_alle_tage ⟨2003, 6, 1⟩ (by decide) (by decide) (by decide)
example := abs2_ja_gdw true true false ⟨2004, 1, 1⟩
example := abs2_nein_gdw true true false ⟨2004, 1, 1⟩
example := abs2_ja_unabhaengig true true ⟨2004, 1, 1⟩
example := covid_zeitraum_alle_tage ⟨2020, 6, 1⟩ (by decide) (by decide) (by decide) (by decide)
example := covid_schadet_ja ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩ .ja true (by decide +kernel)
example := covid_fortsetzung_feststehend ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩ .offen
example := covid_schadet_nein_oder_wertung ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩ .offen true
example := tage_covid_schranke ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩
example := tage_covid_im_intervall ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩
example := jahreszeitraum_schranken true .ja 365 ⟨2020, 4, 1⟩ ⟨2020, 6, 1⟩ _ rfl
example := covid_zeitraum_747
example := abs6_satz1_gdw ⟨2025, 6, 1⟩ true (by decide) (by decide)
example := abs6_satz2_gdw true ⟨2025, 6, 1⟩ 24 (by decide) (by decide)
example := neues_recht_blockzeit_gdw ⟨2026, 11, 1⟩ (by decide) (by decide) (by decide)
example := berechnung_blockzeit_ja ⟨2026, 11, 1⟩ ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ (by decide +kernel)
example := neues_recht_blockzeit_mono ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ (by decide +kernel) (by decide +kernel)
example := berechnung_blockzeit_offen_nur ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩
example := massgebliches_jahr_ge ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩
example := aufwandsersatz_schranken true ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ _ rfl
example := aufwandsersatz_antiton ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 1⟩ _ _ (by decide +kernel) rfl rfl
example := hoechstdauer_antiton ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ (by decide +kernel) 9 8 (by decide +kernel) (by decide +kernel)
example := hoechstdauer_schranken ⟨2026, 3, 1⟩ 9 (by decide +kernel)
example := erfuellung_schranken true ⟨2026, 3, 1⟩ 1 false true (by decide +kernel)
example := erfuellung_antiton_monate true ⟨2026, 3, 1⟩ 6 1 false true (by decide) (by decide +kernel)
example := wochen_tabelle_sortiert
example := wochen_tabelle_schranken
example := wochen_tabelle_ab_2025
example := last_filter_mono [(⟨2025, 1, 1⟩, 788), (⟨2026, 1, 1⟩, 796)] (by decide) (fun z => z.2 == 788) (fun _ => true) (fun _ _ => rfl) (⟨2025, 1, 1⟩, 788) (by decide)
example := wochen_schranken ⟨2027, 3, 1⟩ _ rfl
example := wochen_monoton ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ (by decide +kernel) _ rfl
example := wochen_aussage_gdw ⟨2027, 3, 1⟩

end AustrianLawLean.AlVG.Altersteilzeit82Allaussagen
