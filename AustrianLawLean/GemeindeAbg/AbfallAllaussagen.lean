import AustrianLawLean.GemeindeAbg.Abfall

/-!
# Allaussagen zu den Abfallgebühren der Gemeinden (Ergänzung zu `GemeindeAbg/Abfall.lean`)

Fassung: wie `GemeindeAbg/Abfall.lean` (RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026). Wortlaut, auf den sich die Sätze stützen:
* Tirol, § 2 Abs 4 (`LTI40051380`): „Haben sich Gemeinden zur Besorgung von Aufgaben der Entsorgung von Abfällen oder der Abfallberatung zu einem Gemeindeverband zusammengeschlossen, so dürfen die Abfallgebühren höchstens so hoch festgesetzt werden, daß der auf die Gemeinde entfallende Anteil am Aufwand des Gemeindeverbandes durch das zu erwartende Gebührenaufkommen nicht überschritten wird.“
* Niederösterreich, § 24 Abs 3 (`LNO40062560`): „Der voraussichtliche Jahresertrag der Abfallwirtschaftsgebühr und die Summe der Erträgnisse aus der Erfassung und Behandlung von Abfällen dürfen den voraussichtlichen doppelten Jahresaufwand der Abfallwirtschaft nicht überschreiten.“
* Kärnten, § 56 Abs 4 K-AWO (`LKT40015052`): „spätestens nach dem Ablauf des dritten Monats lediglich die Bereitstellungsgebühr zu entrichten haben“.
* Salzburg, § 19 Abs 4 (`LSB40020664`): „Mit dem Gesamtaufkommen an Bereitstellungsgebühren dürfen höchstens 70 % des zu erwartenden Jahreserfordernisses bedeckt werden.“
* Wien, § 36 Abs 1 (`LWI40013912`): „ein fiktives Fassungsvermögen von 110 Litern bzw. 0,11 Kubikmetern“ für 120 Liter, „von 220 Litern bzw. 0,22 Kubikmetern“ für 240 Liter.

## Was bewiesen ist (Aussagen mit `∀`)

* Tirol, Grenze des Landesgesetzes (`tirolLandesgrenze`): `tirol_landesgrenze_enger`: Besorgt der Verband alle Aufgaben und ist der Anteil höchstens so hoch wie das Jahreserfordernis der Gemeinde, ist jedes Aufkommen über dem Anteil nach dem Landesgesetz unzulässig; bis zum Doppelten des Erfordernisses hielte es ohne Verband die Grenze des Landesgesetzes ein. `tirol_teil_offen_gdw`: Bei teilweiser Besorgung ist die Grenze des Landesgesetzes genau zwischen den beiden Beträgen offen.
* Tirol mit § 17 Abs 3 Z 4 FAG 2024 (`tirolPruefen`): `tirol_verband_offen_gdw`: Mit Verband (alle oder ein Teil der Aufgaben) ist das Ergebnis genau dann offen, wenn das Aufkommen über dem Anteil und höchstens beim Doppelten liegt. `tirol_vertraeglich`: Was die Grenze des Landesgesetzes bejaht, bejaht auch die Antwort; was die Antwort verneint, verneint auch die Grenze.
* Niederösterreich: `noe_gebuehr_gdw`, `noe_abzug_zu_streng`: Die Erträgnisse zählen zur begrenzten Summe. Wer sie stattdessen vom Aufwand abzieht, verliert bei der Höchstgebühr genau ihren Betrag (Erträgnisse größer null und höchstens so hoch wie der Aufwand).
* Salzburg: `sbg_bereitstellung_groesster`: Der höchste zulässige Betrag der Bereitstellungsgebühren ist `7 e / 10` (abgerundet).
* Kärnten (Höchstbeträge, Lesart des Moduls `Abfall`: anteilig je Monat, Leerstand ab Jahresbeginn): `ktn_leerstand_zwischen`, `ktn_leerstand_antiton`, `ktn_ganzes_jahr`.
* Wien, nur Umleersystem (§ 36 Abs 1): `wien_zwei_mal_120_ist_240` (für alle Entleerungen und Grundbeträge), `wien_nicht_monoton_im_volumen` (ein Gegenbeispiel an einem 119-Liter-Behälter, den das Gesetz nicht nennt; Eigenschaft der Rechenfunktion, kein Befund).

## Rechtsprechung

Abfragen im RIS (Rechtssätze) am 23. Dezember 2026: VwGH und VfGH zu „K-AWO §56“ ohne Treffer; VwGH zu „Tir AbfallgebührenG §2“ sechs Rechtssätze (darunter VwGH 17. 12. 2001, 97/17/0027), keiner nennt in seinem Text den Gemeindeverband (Abs 4), VfGH ohne Treffer; VwGH zu „NÖ AWG 1992 §24“ die im Kopf von `Abfall` genannten Entscheidungen. Keine Rechtsprechungssätze. Zum Verhältnis von Landesschranken und § 17 Abs 3 Z 4 FAG 2024 siehe `Abfall`, Abschnitt Rechtsprechung (VfGH G229/02 ua, G76/02 ua, B260/01). Zu den Sätzen dieses Moduls wurden keine Entscheidungstexte nach eigenen Auslegungen durchsucht.

## Befunde

* **Tirol: Im Gemeindeverband ist der Bereich zwischen Anteil und Doppeltem offen (`tirol_verband_offen_gdw`).** Das Landesgesetz begrenzt, wenn der Verband alle Aufgaben besorgt, auf den Anteil (`tirol_landesgrenze_enger`); der VfGH hat vergleichbare Schranken anderer Länder aufgehoben, zu Tirol wurde keine Entscheidung gefunden. Bei einem Teil der Aufgaben lässt schon die Grenze des Landesgesetzes den Bereich offen (Lesart aus dem Zweck: nach dem Wortlaut deckelte der Anteil auch dort).
* **Niederösterreich: Erträgnisse sind kein Abzug vom Aufwand (`noe_abzug_zu_streng`).** Ohne Förderungen (§ 24 Abs 3 Satz 2).

## Nicht modelliert

* Alles, was in `Abfall` unter „Nicht modelliert“ steht.
* Burgenland § 64 Abs 7 Satz 2 (`LBG40020635`): „Bei der Kostenermittlung ist ein zehnjähriger Betrachtungszeitraum zulässig.“ Das Erfordernis ist Eingabe und wird nicht aus Jahreskosten gerechnet.
* Kärnten: ein Leerstand, der über ein Jahr hinausreicht; die Rechnung gilt für ein Jahr mit höchstens zwölf unbewohnten Monaten. Werte über zwölf (in `ktn_unbewohnt`, `ktn_leerstand_zwischen`, `ktn_leerstand_antiton`) sind rein rechnerisch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Allaussagen zu den Abfallgebühren (Tiroler Gemeindeverband, NÖ Erträgnisse, Salzburger 70-vH-Grenze, Kärntner Höchstbetrag bei Leerstand, Wiener Fassungsvermögen) | `tirol_verband_offen_gdw`, `tirol_landesgrenze_enger`, `noe_abzug_zu_streng`, `ktn_ganzes_jahr`, `wien_zwei_mal_120_ist_240`

namespace AustrianLawLean.GemeindeAbg.AbfallAllaussagen

open Kanal Abfall Grundlagen.Wertung

/-! ## Tirol: Gemeindeverband -/

/-- Grenze des Landesgesetzes: Besorgt der Verband alle Aufgaben und liegt der Anteil `v` nicht über dem Jahreserfordernis `e`, so ist jedes Aufkommen über `v` unzulässig; ohne Verband hielte es bis `2 * e` die Grenze des Landesgesetzes ein. -/
theorem tirol_landesgrenze_enger {e v a : Nat} (hv : v ≤ e) (ha : v < a) (h2 : a ≤ 2 * e) :
    tirolLandesgrenze e a (.alleAufgaben v) = .nein ∧ tirolLandesgrenze e a .keiner = .ja ∧ v ≤ 2 * e := by
  refine ⟨?_, ?_, by omega⟩
  · simp [tirolLandesgrenze, show ¬ e < v by omega, show ¬ a ≤ v by omega]
  · simp [tirolLandesgrenze, h2]

/-- Aufwand der Gemeinde 10.000 Euro, Verbandsanteil 8.000 Euro: 16.000 Euro halten ohne Verband die Grenze des Landesgesetzes ein, mit Verband nicht. -/
example : tirolLandesgrenze 1000000 1600000 (.alleAufgaben 800000) = .nein ∧ tirolLandesgrenze 1000000 1600000 .keiner = .ja ∧ 800000 ≤ 2 * 1000000 :=
  tirol_landesgrenze_enger (by omega) (by omega) (by omega)

/-- Besorgt der Verband nur einen Teil (Anteil höchstens so hoch wie das Erfordernis), ist die Grenze des Landesgesetzes genau dann offen, wenn das Aufkommen über dem Anteil und höchstens beim Doppelten liegt. -/
theorem tirol_teil_offen_gdw {e v : Nat} (hv : v ≤ e) (a : Nat) :
    tirolLandesgrenze e a (.teilAufgaben v) = .offen ↔ v < a ∧ a ≤ 2 * e := by
  simp only [tirolLandesgrenze, show ¬ e < v by omega, ↓reduceIte]
  split
  · simp; omega
  · split
    · simp; omega
    · simp; omega

/-- Mit Verband (alle oder ein Teil der Aufgaben): Die Antwort ist genau dann offen, wenn das Aufkommen über dem Anteil und höchstens beim Doppelten liegt. -/
theorem tirol_verband_offen_gdw {e v : Nat} (hv : v ≤ e) (a : Nat) :
    (tirolPruefen e a (.alleAufgaben v) = .offen ↔ v < a ∧ a ≤ 2 * e) ∧
    (tirolPruefen e a (.teilAufgaben v) = .offen ↔ v < a ∧ a ≤ 2 * e) := by
  have h1 : ¬ e < v := by omega
  have hf : v < a → Grundlagen.Wertung.Wertung.und .offen (fagHoehe e a .offen) = if a ≤ 2 * e then .offen else .nein := by
    intro _
    unfold fagHoehe
    by_cases h : a ≤ e <;> by_cases h' : a ≤ 2 * e <;> simp [h, h', Grundlagen.Wertung.Wertung.und] <;> omega
  by_cases h2 : a ≤ v
  · simp [tirolPruefen, h1, h2]; omega
  · rw [show tirolPruefen e a (.alleAufgaben v) = if a ≤ 2 * e then .offen else .nein by simp [tirolPruefen, h1, h2, hf (by omega)],
        show tirolPruefen e a (.teilAufgaben v) = if a ≤ 2 * e then .offen else .nein by simp [tirolPruefen, h1, h2, hf (by omega)]]
    by_cases h3 : a ≤ 2 * e <;> simp [h3] <;> omega

/-- Steht der innere Zusammenhang fest, widersprechen sich die beiden Funktionen nicht: Ein Ja der Grenze des Landesgesetzes ist ein Ja der Antwort, ein Nein der Antwort ist ein Nein der Grenze. -/
theorem tirol_vertraeglich (e a : Nat) (verband : Verband) :
    (tirolLandesgrenze e a verband = .ja → tirolPruefen e a verband .ja = .ja) ∧
    (tirolPruefen e a verband .ja = .nein → tirolLandesgrenze e a verband = .nein) := by
  have hf : fagHoehe e a .ja = if a ≤ 2 * e then .ja else .nein := by
    unfold fagHoehe
    by_cases h : a ≤ e <;> by_cases h' : a ≤ 2 * e <;> simp [h, h'] <;> omega
  cases verband with
  | keiner => simp only [tirolPruefen, tirolLandesgrenze, hf]; exact ⟨id, id⟩
  | alleAufgaben v =>
      by_cases h1 : e < v <;> by_cases h2 : a ≤ v <;> by_cases h3 : a ≤ 2 * e <;>
        simp [tirolPruefen, tirolLandesgrenze, hf, h1, h2, h3, Grundlagen.Wertung.Wertung.und]
  | teilAufgaben v =>
      by_cases h1 : e < v <;> by_cases h2 : a ≤ v <;> by_cases h3 : a ≤ 2 * e <;>
        simp [tirolPruefen, tirolLandesgrenze, hf, h1, h2, h3, Grundlagen.Wertung.Wertung.und]

/-- Ohne Verband ist die Antwort die der bundesgesetzlichen Ermächtigung (ausgewiesen, Definitionssatz). -/
theorem tirol_ohne_verband (e a : Nat) (z : Grundlagen.Wertung.Wertung) : tirolPruefen e a .keiner z = fagHoehe e a z := rfl

example : tirolPruefen 100 150 .keiner = .offen := tirol_ohne_verband 100 150 .offen

/-- Alle drei Ausgänge bei teilweiser Besorgung. -/
example : tirolLandesgrenze 100 50 (.teilAufgaben 60) = .ja ∧ tirolLandesgrenze 100 201 (.teilAufgaben 60) = .nein ∧
    tirolLandesgrenze 100 61 (.teilAufgaben 60) = .offen := by decide

example : tirolLandesgrenze 100 61 (.teilAufgaben 60) = .offen := (tirol_teil_offen_gdw (by omega) 61).2 (by omega)

example : tirolPruefen 100 61 (.alleAufgaben 60) = .offen := ((tirol_verband_offen_gdw (by omega) 61).1).2 (by omega)

/-! ## Niederösterreich: Erträgnisse -/

/-- § 24 Abs 3, für alle Beträge: Die Gebühr hält die Grenze genau dann ein, wenn Gebühr und Erträgnisse zusammen höchstens das Doppelte des Aufwands sind (ausgewiesen, Definitionssatz). -/
theorem noe_gebuehr_gdw (aufwand ertraege g : Nat) :
    noeGebuehrPruefen aufwand ertraege g = .bisZumDoppelten ↔ g + ertraege ≤ 2 * aufwand := by
  unfold noeGebuehrPruefen aufkommenPruefen
  simp only [deckel]
  split <;> simp <;> omega

/-- Wer die Erträgnisse vom Aufwand abzieht (`erfordernisNetto`, so in Tirol oder Kärnten), lässt in Niederösterreich zu wenig zu: Decken die Erträgnisse den Aufwand höchstens, so ist die Gebühr
    `2 * aufwand - ertraege` innerhalb der Grenze des § 24, nach der Abzugsrechnung aber um den Betrag der Erträgnisse zu hoch. -/
theorem noe_abzug_zu_streng {aufwand ertraege : Nat} (h : ertraege ≤ aufwand) (hp : 0 < ertraege) :
    noeGebuehrPruefen aufwand ertraege (2 * aufwand - ertraege) = .bisZumDoppelten ∧
    aufkommenPruefen .niederoesterreich (erfordernisNetto aufwand ertraege) (2 * aufwand - ertraege) = .unzulaessig ∧
    (2 * aufwand - ertraege) - 2 * erfordernisNetto aufwand ertraege = ertraege := by
  refine ⟨(noe_gebuehr_gdw _ _ _).2 (by omega), ?_, by unfold erfordernisNetto; omega⟩
  unfold aufkommenPruefen erfordernisNetto
  simp only [deckel]
  split <;> first | omega | rfl

/-- Aufwand 1,00 Euro, Erträgnisse 0,80 Euro: 1,20 Euro Gebühr halten die Grenze ein; die Abzugsrechnung erlaubte nur 0,40 Euro. -/
example : noeGebuehrPruefen 100 80 120 = .bisZumDoppelten ∧ noeGebuehrPruefen 100 80 121 = .unzulaessig ∧
    aufkommenPruefen .niederoesterreich (erfordernisNetto 100 80) 40 = .bisZumDoppelten ∧
    aufkommenPruefen .niederoesterreich (erfordernisNetto 100 80) 41 = .unzulaessig := by decide

/-- Beispiel zu `noe_abzug_zu_streng`: Aufwand 100, Erträgnisse 80. -/
example : noeGebuehrPruefen 100 80 (2 * 100 - 80) = .bisZumDoppelten ∧
    aufkommenPruefen .niederoesterreich (erfordernisNetto 100 80) (2 * 100 - 80) = .unzulaessig ∧
    (2 * 100 - 80) - 2 * erfordernisNetto 100 80 = 80 :=
  noe_abzug_zu_streng (by omega) (by omega)

/-! ## Salzburg -/

/-- § 19 Abs 4, für jedes Erfordernis: Der größte zulässige Betrag der Bereitstellungsgebühren ist `7 e / 10` (abgerundet), ein Cent mehr ist unzulässig. -/
theorem sbg_bereitstellung_groesster (e : Nat) :
    sbgBereitstellung (7 * e / 10) e = .zulaessig ∧ sbgBereitstellung (7 * e / 10 + 1) e = .unzulaessig := by
  unfold sbgBereitstellung
  split <;> split <;> first | omega | simp

/-- Bei 1.234,57 Euro Jahreserfordernis höchstens 864,19 Euro (70 vH wären 864,199 Euro). -/
example : sbgBereitstellung 86419 123457 = .zulaessig ∧ sbgBereitstellung 86420 123457 = .unzulaessig :=
  sbg_bereitstellung_groesster 123457

/-! ## Kärnten: Höchstbeträge bei Leerstand -/

/-- § 56 Abs 4: Der Höchstbetrag liegt zwischen der Grundgebühr und der vollen Gebühr. -/
theorem ktn_leerstand_zwischen (g : Gebuehr) (m : Nat) : g.grund ≤ ktnMitLeerstand g m ∧ ktnMitLeerstand g m ≤ g.summe := by
  have h : g.menge * (12 - (m - 3)) / 12 ≤ g.menge :=
    Nat.div_le_of_le_mul (by have := Nat.mul_le_mul_left g.menge (Nat.sub_le 12 (m - 3)); omega)
  unfold ktnMitLeerstand Gebuehr.summe
  split <;> omega

/-- Mit längerem Leerstand steigt der Höchstbetrag nie. -/
theorem ktn_leerstand_antiton (g : Gebuehr) {m m' : Nat} (h : m ≤ m') : ktnMitLeerstand g m' ≤ ktnMitLeerstand g m := by
  by_cases h1 : m < 3
  · have := (ktn_leerstand_zwischen g m').2
    simpa [ktnMitLeerstand, h1] using this
  · have h2 : ¬ m' < 3 := by omega
    have := Nat.div_le_div_right (c := 12) (Nat.mul_le_mul_left g.menge (show 12 - (m' - 3) ≤ 12 - (m - 3) by omega))
    simp only [ktnMitLeerstand, h1, h2, ↓reduceIte]
    omega

/-- Ein ganzes Jahr Leerstand: höchstens die Grundgebühr und ein Viertel der Entsorgungsgebühr (die ersten drei Monate). -/
theorem ktn_ganzes_jahr (g : Gebuehr) : ktnMitLeerstand g 12 = g.grund + g.menge / 4 := by
  simp only [ktnMitLeerstand, show ¬ (12 : Nat) < 3 by omega, ↓reduceIte]
  omega

/-- Grundgebühr 60 Euro, Entsorgung 120 Euro. -/
example : ktnMitLeerstand ⟨6000, 12000⟩ 12 = 9000 ∧ ktnMitLeerstand ⟨6000, 12000⟩ 4 = 17000 := by decide
example : ktnMitLeerstand ⟨6000, 12000⟩ 12 = 6000 + 12000 / 4 := ktn_ganzes_jahr _
example : ktnMitLeerstand ⟨6000, 12000⟩ 12 ≤ ktnMitLeerstand ⟨6000, 12000⟩ 4 := ktn_leerstand_antiton _ (by omega)
example : 6000 ≤ ktnMitLeerstand ⟨6000, 12000⟩ 5 ∧ ktnMitLeerstand ⟨6000, 12000⟩ 5 ≤ 18000 := ktn_leerstand_zwischen ⟨6000, 12000⟩ 5

/-! ## Wien -/

/-- § 36 Abs 1: Zwei 120-Liter-Behälter kosten genau so viel wie ein 240-Liter-Behälter (110 + 110 = 220), für alle Entleerungen und Grundbeträge. -/
theorem wien_zwei_mal_120_ist_240 (b e g : Nat) :
    wienJahresabgabe (2 * b) e g 120 = wienJahresabgabe b e g 240 := by
  have h1 : wienFiktiv 120 = 110 := by decide
  have h2 : wienFiktiv 240 = 220 := by decide
  unfold wienJahresabgabe
  rw [h1, h2]
  congr 1
  rw [show (220 : Nat) = 2 * 110 from rfl]
  ac_rfl

example : wienJahresabgabe (2 * 1) 52 3000 120 = wienJahresabgabe 1 52 3000 240 := wien_zwei_mal_120_ist_240 1 52 3000

/-- Die Abgabe ist nicht monoton im Fassungsvermögen: Ein Behälter mit 119 Litern zahlt (52 Entleerungen, 30 Euro Grundbetrag) mehr als einer mit 120 Litern. -/
theorem wien_nicht_monoton_im_volumen :
    wienJahresabgabe 1 52 3000 120 < wienJahresabgabe 1 52 3000 119 := by decide

end AustrianLawLean.GemeindeAbg.AbfallAllaussagen
