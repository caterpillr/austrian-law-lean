import AustrianLawLean.ArbVG.Kuendigungsverfahren
import AustrianLawLean.BAO.Fristen

/-!
# Kündigung mit Betriebsrat: die Sätze für alle Tage und Kalender (§§ 105, 106, 107, 169 ArbVG)

Fassung: wie `AustrianLawLean.ArbVG.Kuendigungsverfahren` (RIS, geltende Fassung am 10. Dezember 2026): Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer 10008329: § 105 (`NOR40245727`),
§ 106 (`NOR12097081`), § 107 (`NOR40123098`), § 169 (`NOR12112274`); AVG § 32 (`NOR12063019`), § 33 (`NOR40254631`). Dieses Modul ändert keine Definition von `Kuendigungsverfahren`; es beweist,
was dort nur an einzelnen Kalendertagen im Beispielkalender `AVG.Fristen.kalender2026` mit `decide` geprüft ist: Aussagen für jeden Kalender, jeden Beginn der Frist und jeden Kündigungstag.

Zitate (Wortlaut wie im Dateikopf von `Kuendigungsverfahren`):
* **§ 105 Abs 1 ArbVG:** „Der Betriebsinhaber hat vor jeder Kündigung eines Arbeitnehmers den Betriebsrat zu verständigen, der innerhalb einer Woche hierzu Stellung nehmen kann.“
* **§ 105 Abs 2 Satz 2 ArbVG:** „Eine vor Ablauf dieser Frist ausgesprochene Kündigung ist rechtsunwirksam, es sei denn, dass der Betriebsrat eine Stellungnahme bereits abgegeben hat.“
* **§ 105 Abs 4 ArbVG** (Auszug): „Der Betriebsrat kann auf Verlangen des gekündigten Arbeitnehmers binnen einer Woche nach Verständigung vom Ausspruch der Kündigung diese beim Gericht anfechten, wenn er der Kündigungsabsicht ausdrücklich widersprochen hat. Kommt der Betriebsrat dem Verlangen des Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den Betriebsrat geltenden Frist die Kündigung selbst beim Gericht anfechten.“
* **§ 106 Abs 1 ArbVG:** „Der Betriebsinhaber hat den Betriebsrat von jeder Entlassung eines Arbeitnehmers unverzüglich zu verständigen und innerhalb von drei Arbeitstagen nach erfolgter Verständigung auf Verlangen des Betriebsrates mit diesem die Entlassung zu beraten.“
* **§ 107 ArbVG** (Auszug, Satz 1): „In Betrieben, in denen Betriebsräte zu errichten sind, solche aber nicht bestehen, kann der betroffene Arbeitnehmer binnen zwei Wochen nach Zugang der Kündigung oder der Entlassung diese beim Gericht anfechten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; die Rechtssätze zu §§ 105 bis 107 (RS0051100, RS0132155, RS0051587, RS0133000, RS0111403) stehen im Kopf von `Kuendigungsverfahren`. Dieses Modul stützt keinen Satz auf eine Entscheidung, die dort nicht steht.

## Befunde

Alle Befunde gelten für die Rechnung von `Kuendigungsverfahren` (Fristen nach § 169 ArbVG mit §§ 32, 33 AVG über `AVG.Fristen`, Kalender als Parameter) und für gültige Tage ab dem Jahr 2000 (Bereich von `Datum.toTag`).

* **Die Wochenfrist ist sieben bis 21 Tage lang, die Zwei-Wochen-Frist 14 bis 28** (`wochenfrist_grenzen`, `zweiWochenEnde_grenzen`, jeder Kalender): Nach unten wegen § 32 Abs 2 AVG scharf; die obere Zahl ist die Modellgrenze `maxVerschiebung = 14`
  (mehr als 14 freie Tage in Folge sieht das Modell nicht vor), keine Aussage des Gesetzes. **Scharf ohne Feiertage** (nur Samstag und Sonntag frei): sieben, acht oder neun Tage (`wochenfristEnde_ohne_feiertage`), bei zwei Wochen 14, 15 oder 16 Tage
  (`zweiWochenEnde_ohne_feiertage`), je nachdem, ob der Beginn ein Montag bis Freitag, ein Sonntag oder ein Samstag ist. Mit Feiertagen kommt bis zu ein Tag je freiem Tag in Folge hinzu (Beispiel: Zugang am 23. 12. 2026, `anfechtungsfrist_verschiebung`).
* **Das Vorverfahren (§ 105 Abs 2 Satz 2) für alle Tage:** Ohne Stellungnahme ist eine Kündigung bis zum 7. Tag nach der Verständigung in jedem Kalender unwirksam (`kuendigung_bis_sieben_tage`) und nach dem 21. Tag in jedem Kalender nach dem Modell nicht mehr wegen
  des Vorverfahrens (`kuendigung_nach_einundzwanzig_tagen`; Vorbehalt zum zeitlichen Zusammenhang siehe unten); ohne Feiertage ist die Grenze scharf der siebte, achte oder neunte Tag (`kuendigung_ohne_feiertage_scharf`). Wer später kündigt, steht im Modell nie schlechter da (`kuendigung_spaeter_bleibt_wirksam`; **Vorbehalt:** Das Modell kennt keine zeitliche Obergrenze zwischen Vorverfahren und Kündigung, der OGH geht aber von einem erforderlichen zeitlichen und sachlichen Zusammenhang zwischen Vorverfahren und Kündigung aus, RS0051590, ECLI:AT:OGH0002:1990:RS0051590; eine Kündigung lange nach der Verständigung gilt nach dem Modell als nicht mehr wegen des Vorverfahrens unwirksam, ohne dass das Recht das so entscheidet).
  Bei bestehendem Betriebsrat und Verständigung genügt eine abgegebene Stellungnahme an jedem Tag (`stellungnahme_genuegt`); ohne Verständigung ist die Kündigung bei bestehendem Betriebsrat (Lesart) an jedem Tag unwirksam (`ohne_verstaendigung_unwirksam`; bei zweifelhafter Verständigung bleibt der Ausgang offen), ohne Betriebsrat entfällt das Vorverfahren (`ohne_betriebsrat_kein_vorverfahren`).
  **Grenze:** Das Modell behandelt einen Kündigungstag vor dem Tag der Verständigung wie einen Tag innerhalb der Frist (`unwirksamVorAblaufDerFrist`) und nicht als `unwirksamOhneVerstaendigung`; die Eingabe `Verstaendigung.am v` setzt eine Verständigung vor der Kündigung voraus.
* **Die Anfechtungsfristen für alle Zugangstage ab dem 30. April 2020** (davor wirkt die Hemmung des § 170 Abs 2 ArbVG, `coronaFristEnde`): Der Arbeitnehmer hat ohne Widerspruch des Betriebsrats und ohne Betriebsrat mit Errichtungspflicht ein Fristende von mindestens 14 Tagen nach dem Zugang (`anfechtung_zwei_wochen`); der Betriebsrat hat nur nach Widerspruch auf Verlangen
  des Arbeitnehmers eine Frist (`betriebsrat_nur_nach_widerspruch_und_verlangen`); nach Widerspruch und auf Verlangen des Arbeitnehmers beim Betriebsrat kommt die Frist des Arbeitnehmers mindestens 14 Tage nach der des Betriebsrats (`arbeitnehmer_nach_widerspruch`). Ein späterer Zugang gibt (Arbeitnehmer, bestehender Betriebsrat ohne Stellungnahme) nie ein früheres Fristende, aber nicht
  streng später (`anfechtung_zugang_mono` für „nie früher“, das Beispiel danach für „nicht streng“; Beispiel: Zugang am 18., 19. und 21. 12. 2026 haben dasselbe Fristende, den 4. 1. 2027). Eine rechtzeitige Anfechtung bleibt rechtzeitig, wenn sie früher erhoben wird (`rechtzeitig_frueher_auch`, `rechtzeitig_gdw`).
* **Beratungsfrist der Entlassung (Anwendung, `dritterArbeitstag_montagBisFreitag`):** Im Betriebskalender Montag bis Freitag liegt der dritte Arbeitstag nach der Verständigung nie weniger als drei und nie mehr als fünf Kalendertage danach (3, 4 oder 5 je nach Wochentag).
  Ob „Arbeitstag“ in § 106 Abs 1 wie in der Rechtsprechung zu § 105 Abs 1 (RS0111403) zu lesen ist, ist eine **Analogie**; der Kalender ist ein Beispiel (der Betriebskalender ist im Modell Parameter).

## Nicht modelliert

Die Sätze zu den Anfechtungsfristen setzen voraus, dass die Frist nicht vor dem 30. April 2020 beginnt; für die Zeit davor gibt es hier keine Allaussage.
Das Modell kennt keine zeitliche Obergrenze zwischen der Verständigung (Vorverfahren) und der Kündigung: Eine Kündigung nach dem 7. bis 9. Tag gilt dort an jedem späteren Tag als nicht wegen des Vorverfahrens unwirksam. Nach RS0051590 (OGH 9 ObA 255/90, 10. 10. 1990, ECLI:AT:OGH0002:1990:RS0051590) geht es um einen erforderlichen zeitlichen und sachlichen Zusammenhang zwischen Vorverfahren und Kündigung („Der erforderliche zeitliche und sachliche Zusammenhang zwischen Vorverfahren und Kündigung geht durch den Hinweis auf den vor der Kündigung beabsichtigten Einigungsversuch nicht verloren.“, im Fall eines angekündigten Einigungsversuchs); wie lang der Abstand sein darf, sagt der Rechtssatz nicht, und das Modell bildet den Zusammenhang nicht ab (`kuendigung_nach_einundzwanzig_tagen`, `kuendigung_spaeter_bleibt_wirksam` sind Sätze über das Modell). Was in `Kuendigungsverfahren` nicht modelliert ist (Inhalt von Verständigung und Stellungnahme, Anfechtungsgründe und ihr Erfolg, § 105 Abs 4a, Klagsrücknahme, Postlauf nach § 33 Abs 3 AVG), bleibt es. Für die Entlassung gibt es nur den Satz zum Betriebskalender
Montag bis Freitag; beliebige Betriebskalender und ein zu kleiner Fuel von `naechsterArbeitstag` (im Modell 366) sind nicht behandelt. Keine Aussage über die Auslegung durch Gerichte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 106, 107, 169 ArbVG: Wochenfrist, Vorverfahren, Anfechtungsfristen und Beratungsfrist für alle Tage und Kalender | `wochenfrist_grenzen`, `kuendigung_bis_sieben_tage`, `kuendigung_ohne_feiertage_scharf`, `anfechtung_zugang_mono`, `dritterArbeitstag_montagBisFreitag`

namespace AustrianLawLean.ArbVG.KuendigungsverfahrenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.ArbVG.Kuendigungsverfahren
open AustrianLawLean.ArbVG.Kuendigungsanfechtung (BrStellung Anfechtender)
open AustrianLawLean.AVG.Fristen (Kalender verschiebe frei wtNr kalender2026)


/-- Hilfssatz (für jeden Kalender): Das Verschieben nach § 33 Abs 2 AVG (`AVG.Fristen.verschiebe`) verlängert höchstens um die Zahl `n` der erlaubten Schritte; zusammen mit `AVG.Fristen.verschiebe_nie_frueher` liegt das Ergebnis zwischen `t` und `t + n`. -/
theorem verschiebe_hoechstens (k : Kalender) : ∀ (n t : Nat), verschiebe k n t ≤ t + n := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebe]
  | succ n ih =>
    intro t
    by_cases h : frei k t = true
    · have := ih (t + 1)
      have e : verschiebe k (n + 1) t = verschiebe k n (t + 1) := by simp [verschiebe, h]
      rw [e]; exact Nat.le_trans this (by omega)
    · simp only [verschiebe]
      simp [h]

/-- Hilfssatz: Für gültige Daten ab 2000 ist `Datum.lt` die Ordnung der Tageszahlen (aus `Datum.toTag_lt` und `Datum.lt_of_toTag_lt`). -/
theorem lt_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) : Datum.lt a b = true ↔ Datum.toTag a < Datum.toTag b :=
  ⟨Datum.toTag_lt a b ha hb ha2, Datum.lt_of_toTag_lt a b ha hb hb2⟩

/-- Das Ende der Wochenfrist in Tageszahlen (für jedes Datum und jeden Kalender): sieben Tage nach dem Beginn, danach höchstens `maxVerschiebung` Schritte nach § 33 Abs 2 AVG (`AVG.Fristen.verschiebe`). -/
theorem wochenfristEnde_toTag (k : Kalender) (b : Datum) :
    (wochenfristEnde k b).toTag = verschiebe k 14 (b.toTag + 7) := by
  unfold wochenfristEnde
  rw [Datum.toTag_ofTag]
  simp [AVG.Fristen.fristEndeWochen, AVG.Fristen.maxVerschiebung]

/-- Das Ende der Wochenfrist ist ein gültiges Datum ab dem Jahr 2000 (für jeden Kalender und jeden Beginn). -/
theorem wochenfristEnde_ok (k : Kalender) (b : Datum) :
    (wochenfristEnde k b).gueltig = true ∧ 2000 ≤ (wochenfristEnde k b).jahr := by
  unfold wochenfristEnde
  exact ⟨Datum.ofTag_gueltig _, (Datum.ofTag_spec _).2.1⟩

/-- **Die Wochenfrist des § 105 Abs 1 ArbVG ist mindestens sieben Tage lang.** Für jeden Kalender und jeden Beginn gilt: Das Fristende liegt nicht vor dem siebten Tag nach dem Beginn (§ 32 Abs 2 AVG) und, wegen der Obergrenze `maxVerschiebung = 14` des Modells, nicht nach dem 21. Tag. Die Obergrenze 21 ist keine Aussage des Gesetzes, sondern eine Grenze der Modellierung (mehr als 14 aufeinanderfolgende freie Tage sieht das Modell nicht vor); scharf ist die Rechnung ohne Feiertage (`wochenfristEnde_ohne_feiertage`). -/
theorem wochenfrist_grenzen (k : Kalender) (b : Datum) :
    b.toTag + 7 ≤ (wochenfristEnde k b).toTag ∧ (wochenfristEnde k b).toTag ≤ b.toTag + 7 + 14 := by
  rw [wochenfristEnde_toTag]
  exact ⟨AVG.Fristen.verschiebe_nie_frueher k 14 _, verschiebe_hoechstens k 14 _⟩

/-- Hilfssatz zu den Kalendern ohne Feiertagsliste (`freieTage = []`, also nur Samstag und Sonntag frei): Mit mindestens drei Schritten endet das Verschieben am gleichen Tag, wenn er ein Montag bis Freitag ist, am Sonntag um einen Tag, am Samstag um zwei Tage später (Wochentag `wtNr`: 5 Samstag, 6 Sonntag). -/
theorem verschiebe_ohne_feiertage (k : Kalender) (hk : k.freieTage = []) (n t : Nat) :
    verschiebe k (n + 3) t = t + (if wtNr t = 5 then 2 else if wtNr t = 6 then 1 else 0) := by
  have hf : ∀ s, frei k s = decide (5 ≤ wtNr s) := by
    intro s; simp [frei, hk]
  have e : ∀ s, wtNr (s + 1) = (wtNr s + 1) % 7 := by intro s; unfold wtNr; omega
  have hw : wtNr t < 7 := by unfold wtNr; omega
  by_cases h5 : wtNr t = 5
  · have h6 : wtNr (t + 1) = 6 := by rw [e]; omega
    have h0 : wtNr (t + 2) = 0 := by unfold wtNr at *; omega
    simp [verschiebe, hf, h5, h6, h0]
  · by_cases h6 : wtNr t = 6
    · have h0 : wtNr (t + 1) = 0 := by rw [e]; omega
      simp [verschiebe, hf, h6, h0]
    · have : ¬ 5 ≤ wtNr t := by omega
      simp [verschiebe, hf, h5, h6, this]


/-- **Scharf ohne Feiertage:** Ohne Feiertage im Kalender endet die Wochenfrist nach sieben Tagen (Beginn Montag bis Freitag), nach acht Tagen (Beginn Sonntag) oder nach neun Tagen (Beginn Samstag): das rechnerische Ende liegt dann am gleichen Wochentag wie der Beginn, und ein Samstag oder Sonntag rückt auf den Montag (§ 33 Abs 2 AVG). -/
theorem wochenfristEnde_ohne_feiertage (k : Kalender) (hk : k.freieTage = []) (b : Datum) :
    (wochenfristEnde k b).toTag =
      b.toTag + 7 + (if wtNr b.toTag = 5 then 2 else if wtNr b.toTag = 6 then 1 else 0) := by
  rw [wochenfristEnde_toTag]
  have := verschiebe_ohne_feiertage k hk 11 (b.toTag + 7)
  have hw : wtNr (b.toTag + 7) = wtNr b.toTag := by unfold wtNr; omega
  rw [hw] at this
  exact this

/-- Der Ausgang `ohneMangelDesVorverfahrens` von `kuendigungAusgesprochen` bei bestehendem Betriebsrat und Verständigung am Tag `v` liegt genau dann vor, wenn der Betriebsrat Stellung genommen hat oder die Kündigung nach dem Ende der Wochenfrist liegt (§ 105 Abs 2 Satz 2 ArbVG). *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungAusgesprochen` (kein Befund über das Recht). -/
theorem kuendigung_am_gdw (k : Kalender) (v tag : Datum) (st : Bool) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) st tag = .ohneMangelDesVorverfahrens ↔
      (st = true ∨ (wochenfristEnde k v).lt tag = true) := by
  unfold kuendigungAusgesprochen
  by_cases h : (st || (wochenfristEnde k v).lt tag) = true
  · simp only [h, ite_true]; simp at h; simp [h]
  · simp only [h]; simp at h; simp [h]

/-- Der Ausgang `unwirksamVorAblaufDerFrist` liegt genau dann vor, wenn keine Stellungnahme abgegeben wurde und die Kündigung nicht nach dem Ende der Wochenfrist liegt (also am Fristende oder früher). *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungAusgesprochen` (kein Befund über das Recht). -/
theorem kuendigung_unwirksam_gdw (k : Kalender) (v tag : Datum) (st : Bool) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) st tag = .unwirksamVorAblaufDerFrist ↔
      (st = false ∧ (wochenfristEnde k v).lt tag = false) := by
  unfold kuendigungAusgesprochen
  by_cases h : (st || (wochenfristEnde k v).lt tag) = true
  · simp only [h, ite_true]; simp at h ⊢; rcases h with h | h <;> simp_all
  · simp only [h]; simp at h; simp [h]

/-- Dasselbe in Tageszahlen (gültige Tage ab 2000): `ohneMangelDesVorverfahrens` genau dann, wenn eine Stellungnahme vorliegt oder der Tag der Kündigung nach dem Tag des Fristendes (`verschiebe k 14 (v + 7)`) liegt. -/
theorem kuendigung_am_gdw_tage (k : Kalender) (v tag : Datum)
    (ht : tag.gueltig = true) (ht2 : 2000 ≤ tag.jahr) (st : Bool) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) st tag = .ohneMangelDesVorverfahrens ↔
      (st = true ∨ verschiebe k 14 (v.toTag + 7) < tag.toTag) := by
  rw [kuendigung_am_gdw]
  obtain ⟨g, j⟩ := wochenfristEnde_ok k v
  rw [lt_iff_toTag _ _ g ht j ht2, wochenfristEnde_toTag]

/-- **Bis zum siebten Tag nach der Verständigung ist die Kündigung ohne Stellungnahme in jedem Kalender unwirksam** (§ 105 Abs 2 Satz 2 ArbVG, für alle Kündigungstage bis `v + 7`). Das Modell behandelt dabei auch Tage vor der Verständigung wie Tage innerhalb der Frist; nach OGH RS0051587 ist eine am selben Tag mit der Kündigung übergebene Gleichschrift keine Verständigung von der beabsichtigten Kündigung; dass das für eine spätere Verständigung ebenso gilt, ist eine Analogie, und sie wäre dann `Verstaendigung.keine` (Grenze der Eingabe, nicht des Satzes). -/
theorem kuendigung_bis_sieben_tage (k : Kalender) (v tag : Datum)
    (ht : tag.gueltig = true) (ht2 : 2000 ≤ tag.jahr) (h : tag.toTag ≤ v.toTag + 7) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) false tag = .unwirksamVorAblaufDerFrist := by
  rw [kuendigung_unwirksam_gdw]
  refine ⟨rfl, ?_⟩
  obtain ⟨g, j⟩ := wochenfristEnde_ok k v
  have h1 := (wochenfrist_grenzen k v).1
  cases hl : (wochenfristEnde k v).lt tag
  · rfl
  · have := (lt_iff_toTag _ _ g ht j ht2).1 hl
    omega

/-- **Nach dem 21. Tag nach der Verständigung ist das Vorverfahren im Modell in jedem Kalender erledigt:** Der Ausgang ist `ohneMangelDesVorverfahrens` (andere Unwirksamkeitsgründe bleiben offen). **Vorbehalt:** Das Modell kennt keine zeitliche Obergrenze zwischen Verständigung und Kündigung; RS0051590 (ECLI:AT:OGH0002:1990:RS0051590) geht von einem erforderlichen zeitlichen und sachlichen Zusammenhang zwischen Vorverfahren und Kündigung aus (nicht modelliert). Zwischen dem 8. und dem 21. Tag hängt es vom Kalender ab (Wochenende, Feiertage); die 21 ist die Obergrenze des Modells (`wochenfrist_grenzen`). -/
theorem kuendigung_nach_einundzwanzig_tagen (k : Kalender) (v tag : Datum)
    (ht : tag.gueltig = true) (ht2 : 2000 ≤ tag.jahr) (st : Bool) (h : v.toTag + 21 < tag.toTag) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) st tag = .ohneMangelDesVorverfahrens := by
  rw [kuendigung_am_gdw_tage k v tag ht ht2]
  right
  have := (wochenfrist_grenzen k v).2
  rw [wochenfristEnde_toTag] at this
  exact Nat.lt_of_le_of_lt this (by omega)

/-- **Scharf ohne Feiertage:** Ohne Feiertage ist die Kündigung ohne Stellungnahme genau dann wirksam im Sinn des Vorverfahrens, wenn der Tag der Kündigung nach dem siebten, achten oder neunten Tag nach der Verständigung liegt (je nach Wochentag der Verständigung: Montag bis Freitag 7, Sonntag 8, Samstag 9 Tage). -/
theorem kuendigung_ohne_feiertage_scharf (k : Kalender) (hk : k.freieTage = []) (v tag : Datum)
    (ht : tag.gueltig = true) (ht2 : 2000 ≤ tag.jahr) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) false tag = .ohneMangelDesVorverfahrens ↔
      v.toTag + 7 + (if wtNr v.toTag = 5 then 2 else if wtNr v.toTag = 6 then 1 else 0) < tag.toTag := by
  rw [kuendigung_am_gdw]
  obtain ⟨g, j⟩ := wochenfristEnde_ok k v
  rw [lt_iff_toTag _ _ g ht j ht2, wochenfristEnde_ohne_feiertage k hk]
  simp

/-- **Wer später kündigt, steht im Modell nie schlechter da:** Ist die Kündigung an einem Tag nicht wegen des Vorverfahrens unwirksam, ist sie es an jedem späteren Tag auch nicht (gleiche Verständigung, gleiche Stellungnahme, gleicher Kalender). **Vorbehalt:** Eine Aussage über das Modell, nicht über das Recht: Es kennt keine zeitliche Obergrenze zwischen Verständigung und Kündigung, RS0051590 (ECLI:AT:OGH0002:1990:RS0051590) geht aber von einem erforderlichen zeitlichen und sachlichen Zusammenhang aus. Eine Kündigung lange nach der Verständigung kann daher unwirksam sein, was das Modell nicht abbildet. -/
theorem kuendigung_spaeter_bleibt_wirksam (k : Kalender) (v t1 t2 : Datum) (st : Bool)
    (h1 : t1.gueltig = true) (h12 : 2000 ≤ t1.jahr) (h2 : t2.gueltig = true) (h22 : 2000 ≤ t2.jahr)
    (hle : t1.toTag ≤ t2.toTag)
    (h : kuendigungAusgesprochen k .betriebsratBesteht (.am v) st t1 = .ohneMangelDesVorverfahrens) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) st t2 = .ohneMangelDesVorverfahrens := by
  rw [kuendigung_am_gdw_tage k v t1 h1 h12] at h
  rw [kuendigung_am_gdw_tage k v t2 h2 h22]
  rcases h with h | h
  · exact Or.inl h
  · exact Or.inr (Nat.lt_of_lt_of_le h hle)

/-- Hat der Betriebsrat rechtzeitig und eindeutig Stellung genommen (`stellungnahmeAbgegeben`), ist die Kündigung bei jeder Verständigung am Tag `v` und an jedem Kündigungstag nicht wegen des Vorverfahrens unwirksam (§ 105 Abs 2 Satz 2 ArbVG, letzter Halbsatz; RS0132155). *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungAusgesprochen` (kein Befund über das Recht). -/
theorem stellungnahme_genuegt (k : Kalender) (v tag : Datum) :
    kuendigungAusgesprochen k .betriebsratBesteht (.am v) true tag = .ohneMangelDesVorverfahrens := by
  simp [kuendigungAusgesprochen]

/-- Ohne Verständigung ist die Kündigung bei bestehendem Betriebsrat an jedem Tag und bei jeder Stellungnahme `unwirksamOhneVerstaendigung` (**Lesart** des Moduls `Kuendigungsverfahren`, siehe dort die Annahmen). *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungAusgesprochen` (kein Befund über das Recht). -/
theorem ohne_verstaendigung_unwirksam (k : Kalender) (st : Bool) (tag : Datum) :
    kuendigungAusgesprochen k .betriebsratBesteht .keine st tag = .unwirksamOhneVerstaendigung := rfl

/-- Besteht kein Betriebsrat (mit oder ohne Errichtungspflicht), entfällt das Vorverfahren für jede Verständigung, Stellungnahme, jeden Tag und Kalender (RS0051100 betrifft den Betrieb ohne Betriebsrat trotz Errichtungspflicht; die Anwendung auf Betriebe ohne Errichtungspflicht ist eine Anwendung des Wortlauts von § 105 Abs 1, nicht des Rechtssatzes). *Ausgewiesen:* folgt unmittelbar aus der Definition von `kuendigungAusgesprochen` (kein Befund über das Recht). -/
theorem ohne_betriebsrat_kein_vorverfahren (k : Kalender) (lage : BrLage) (h : lage = .keinBetriebsratAberZuErrichten ∨ lage = .keineErrichtungspflicht)
    (ver : Verstaendigung) (st : Bool) (tag : Datum) :
    kuendigungAusgesprochen k lage ver st tag = .ohneMangelDesVorverfahrens := by
  rcases h with rfl | rfl <;> rfl


/-- Hilfssatz: Für gültige Daten ab 2000 ist `Datum.le` die Ordnung der Tageszahlen (nicht größer). -/
theorem le_iff_toTag (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 2000 ≤ a.jahr) (hb2 : 2000 ≤ b.jahr) : Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  constructor
  · intro h
    have h1 : Datum.lt b a = false := Datum.lt_eq_false_of_le b a h
    rcases Nat.lt_or_ge (Datum.toTag b) (Datum.toTag a) with hc | hc
    · have := (lt_iff_toTag b a hb ha hb2 ha2).2 hc
      rw [h1] at this
      exact absurd this (by decide)
    · exact hc
  · intro h
    cases hc : Datum.le a b with
    | true => rfl
    | false =>
      have h2 : Datum.lt b a = true := by
        simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not,
          beq_eq_false_iff_ne] at hc
        simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
        omega
      have := (lt_iff_toTag b a hb ha hb2 ha2).1 h2
      omega

/-- Das Ende einer Frist von zwei Wochen ab `z` in Tageszahlen: 14 Tage nach `z`, danach Verschieben nach § 33 Abs 2 AVG. -/
theorem zweiWochenEnde_toTag (k : Kalender) (z : Datum) :
    (Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag 2)).toTag = verschiebe k 14 (z.toTag + 14) := by
  rw [Datum.toTag_ofTag]
  simp [AVG.Fristen.fristEndeWochen, AVG.Fristen.maxVerschiebung]

/-- Die Zwei-Wochen-Frist ist für jeden Kalender mindestens 14 und (Modellgrenze `maxVerschiebung`) höchstens 28 Tage lang. -/
theorem zweiWochenEnde_grenzen (k : Kalender) (z : Datum) :
    z.toTag + 14 ≤ (Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag 2)).toTag ∧
    (Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag 2)).toTag ≤ z.toTag + 14 + 14 := by
  rw [zweiWochenEnde_toTag]
  exact ⟨AVG.Fristen.verschiebe_nie_frueher k 14 _, verschiebe_hoechstens k 14 _⟩

/-- **Scharf ohne Feiertage:** Zwei Wochen enden nach 14 Tagen (Beginn Montag bis Freitag), 15 Tagen (Sonntag) oder 16 Tagen (Samstag). -/
theorem zweiWochenEnde_ohne_feiertage (k : Kalender) (hk : k.freieTage = []) (z : Datum) :
    (Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag 2)).toTag =
      z.toTag + 14 + (if wtNr z.toTag = 5 then 2 else if wtNr z.toTag = 6 then 1 else 0) := by
  rw [zweiWochenEnde_toTag]
  have := verschiebe_ohne_feiertage k hk 11 (z.toTag + 14)
  have hw : wtNr (z.toTag + 14) = wtNr z.toTag := by unfold wtNr; omega
  rw [hw] at this
  exact this

/-- **Zwei Wochen ab Zugang für den Arbeitnehmer** (§ 105 Abs 4, § 107 ArbVG): Besteht ein Betriebsrat, der nicht widersprochen hat (keine Stellungnahme oder Zustimmung), oder besteht keiner trotz Errichtungspflicht, gibt es für jeden Zugangstag, jede Verständigung vom Ausspruch und jeden Kalender ein Fristende `e` mit mindestens 14 und höchstens 28 Tagen Abstand zum Zugang (die 28 ist die Modellgrenze `maxVerschiebung`). Das Ende ist ein gültiges Datum ab 2000. -/
theorem anfechtung_zwei_wochen (k : Kalender) (lage : BrLage)
    (hl : lage = .betriebsratBesteht ∨ lage = .keinBetriebsratAberZuErrichten)
    (br : BrStellung) (hbr : lage = .betriebsratBesteht → br ≠ .widerspruch) (verlangt : Bool) (vom z : Datum)
    (hz : (⟨2020, 4, 30⟩ : Datum).toTag ≤ z.toTag) :
    ∃ e, anfechtungsfrist k lage .arbeitnehmer br verlangt vom z = .bis e ∧ z.toTag + 14 ≤ e.toTag ∧
      e.toTag ≤ z.toTag + 14 + 14 ∧ e.gueltig = true ∧ 2000 ≤ e.jahr := by
  have hg := zweiWochenEnde_grenzen k z
  have hs := Datum.ofTag_spec (AVG.Fristen.fristEndeWochen k z.toTag 2)
  refine ⟨Datum.ofTag (AVG.Fristen.fristEndeWochen k z.toTag 2), ?_, hg.1, hg.2, hs.1, hs.2.1⟩
  rcases hl with rfl | rfl
  · have := hbr rfl
    cases br <;> simp_all [anfechtungsfrist, anfechtungsfristAb_nach_hemmung k z 2 hz]
  · simp [anfechtungsfrist, anfechtungsfristAb_nach_hemmung k z 2 hz]

/-- **Der Betriebsrat hat nur dann eine Anfechtungsfrist, wenn er besteht, ausdrücklich widersprochen hat und der Arbeitnehmer es verlangt hat** (§ 105 Abs 4 Satz 2 ArbVG, Wortlaut; RS0133000 betrifft nur die Seite des Arbeitnehmers): In jedem anderen Fall liefert `anfechtungsfrist` für den Betriebsrat nie ein Fristende. -/
theorem betriebsrat_nur_nach_widerspruch_und_verlangen (k : Kalender) (lage : BrLage) (br : BrStellung) (verlangt : Bool)
    (vom z : Datum) (e : Datum) (h : anfechtungsfrist k lage .betriebsrat br verlangt vom z = .bis e) :
    lage = .betriebsratBesteht ∧ br = .widerspruch ∧ verlangt = true := by
  cases lage <;> cases br <;> cases verlangt <;> simp_all [anfechtungsfrist]

/-- **Nach Widerspruch ficht der Arbeitnehmer nach dem Betriebsrat an:** Auf Verlangen des Arbeitnehmers endet die Frist des Betriebsrats mindestens sieben Tage nach der Verständigung, die des Arbeitnehmers mindestens 14 Tage nach dem Betriebsratsende (also strikt später) und höchstens 28 Tage danach (§ 105 Abs 4 ArbVG; Modellgrenze für die 28). -/
theorem arbeitnehmer_nach_widerspruch (k : Kalender) (vom z : Datum) (hv : (⟨2020, 4, 30⟩ : Datum).toTag ≤ vom.toTag) :
    ∃ eBr eAn, anfechtungsfrist k .betriebsratBesteht .betriebsrat .widerspruch true vom z = .bis eBr ∧
      anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .widerspruch true vom z = .bis eAn ∧
      vom.toTag + 7 ≤ eBr.toTag ∧ eBr.toTag + 14 ≤ eAn.toTag ∧ eAn.toTag ≤ eBr.toTag + 14 + 14 := by
  have h7 := (wochenfrist_grenzen k vom).1
  have hbr : (⟨2020, 4, 30⟩ : Datum).toTag ≤ (wochenfristEnde k vom).toTag := by omega
  have h1 : coronaFristEnde k vom 1 = some (wochenfristEnde k vom) := coronaFristEnde_nach_hemmung k vom 1 hv
  refine ⟨wochenfristEnde k vom, Datum.ofTag (AVG.Fristen.fristEndeWochen k (wochenfristEnde k vom).toTag 2),
    by simp [anfechtungsfrist, anfechtungsfristAb, h1], by simp [anfechtungsfrist, h1, anfechtungsfristAb_nach_hemmung k _ 2 hbr], h7, ?_⟩
  exact zweiWochenEnde_grenzen k _

/-- **Wer später zugestellt bekommt, hat nie ein früheres Fristende** (Arbeitnehmer bei bestehendem Betriebsrat ohne Widerspruch und ohne Stellungnahme; für Zustimmung und für einen fehlenden Betriebsrat mit Errichtungspflicht gilt dieselbe Rechnung, ist hier aber nicht eigens bewiesen; nicht streng: mehrere Zugangstage können dasselbe Fristende haben, siehe das Beispiel zu Freitag, 18., Samstag, 19. und Montag, 21. 12. 2026). -/
theorem anfechtung_zugang_mono (k : Kalender) (z z' vom : Datum) (hz : z.toTag ≤ z'.toTag)
    (hh : (⟨2020, 4, 30⟩ : Datum).toTag ≤ z.toTag) (e e' : Datum)
    (h : anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .keineStellungnahme false vom z = .bis e)
    (h' : anfechtungsfrist k .betriebsratBesteht .arbeitnehmer .keineStellungnahme false vom z' = .bis e') :
    e.toTag ≤ e'.toTag := by
  have hh' : (⟨2020, 4, 30⟩ : Datum).toTag ≤ z'.toTag := Nat.le_trans hh hz
  simp only [anfechtungsfrist, anfechtungsfristAb_nach_hemmung k z 2 hh, anfechtungsfristAb_nach_hemmung k z' 2 hh',
    AnfechtungsFrist.bis.injEq] at h h'
  subst h; subst h'
  rw [zweiWochenEnde_toTag, zweiWochenEnde_toTag]
  exact BAO.Fristen.verschiebe_mono k 14 _ _ (by omega)

/-- Die Anfechtung ist genau dann rechtzeitig (`innerhalbDerFrist`), wenn der Tag nicht nach dem Fristende liegt (Tageszahlen, gültige Tage ab 2000). -/
theorem rechtzeitig_gdw (e tag : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr)
    (ht : tag.gueltig = true) (ht2 : 2000 ≤ tag.jahr) :
    rechtzeitigAm (.bis e) tag = .innerhalbDerFrist ↔ tag.toTag ≤ e.toTag := by
  unfold rechtzeitigAm
  have := le_iff_toTag tag e ht he ht2 he2
  by_cases h : Datum.le tag e = true
  · simp [h]; exact this.1 h
  · have h' : Datum.le tag e = false := by simpa using h
    simp [h']; exact Nat.lt_of_not_le (fun hh => h (this.2 hh))

/-- Eine rechtzeitige Anfechtung bleibt rechtzeitig, wenn sie früher erhoben wird (Tag nicht nach dem späteren Tag). -/
theorem rechtzeitig_frueher_auch (e t1 t2 : Datum) (he : e.gueltig = true) (he2 : 2000 ≤ e.jahr)
    (h1 : t1.gueltig = true) (h12 : 2000 ≤ t1.jahr) (h2 : t2.gueltig = true) (h22 : 2000 ≤ t2.jahr)
    (hle : t1.toTag ≤ t2.toTag) (h : rechtzeitigAm (.bis e) t2 = .innerhalbDerFrist) :
    rechtzeitigAm (.bis e) t1 = .innerhalbDerFrist := by
  rw [rechtzeitig_gdw e t2 he he2 h2 h22] at h
  rw [rechtzeitig_gdw e t1 he he2 h1 h12]
  exact Nat.le_trans hle h


/-- Hilfssatz: Der Folgetag eines gültigen Datums ist gültig. -/
theorem folgetag_gueltig (d : Datum) (hd : d.gueltig = true) : (Datum.folgetag d).gueltig = true := by
  have hp := Datum.tageImMonat_pos d.jahr d.monat
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  unfold Datum.folgetag
  split
  · simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
  · split
    · have := Datum.tageImMonat_pos d.jahr (d.monat + 1) (by omega) (by omega)
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega
    · have := Datum.tageImMonat_pos (d.jahr + 1) 1 (by omega) (by omega)
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]; omega

/-- Hilfssatz: Der Folgetag liegt nie in einem früheren Jahr. -/
theorem folgetag_jahr (d : Datum) : d.jahr ≤ (Datum.folgetag d).jahr := by
  unfold Datum.folgetag
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.le_refl _
    · exact Nat.le_succ _

/-- Schritt zum nächsten Arbeitstag im Betriebskalender Montag bis Freitag, nach dem Wochentag `r` (0 Montag bis 6 Sonntag). -/
def sw (r : Nat) : Nat := if r = 4 then 3 else if r = 5 then 2 else 1

/-- **Ein Arbeitstagschritt im Betriebskalender Montag bis Freitag:** Von einem Tag aus (Fuel mindestens 2) ist der nächste Arbeitstag am Folgetag, außer am Freitag (drei Tage später) und am Samstag (zwei Tage später); das Ergebnis ist ein gültiges Datum ab 2000. -/
theorem schritt_montagBisFreitag (d : Datum) (hd : d.gueltig = true) (h2 : 2000 ≤ d.jahr) (n : Nat) :
    (naechsterArbeitstag montagBisFreitag d (n + 2)).gueltig = true ∧
    2000 ≤ (naechsterArbeitstag montagBisFreitag d (n + 2)).jahr ∧
    (naechsterArbeitstag montagBisFreitag d (n + 2)).toTag =
      d.toTag + sw (wtNr d.toTag) := by
  have g1 := folgetag_gueltig d hd
  have j1 := Nat.le_trans h2 (folgetag_jahr d)
  have t1 := Datum.toTag_folgetag d hd h2
  have g2 := folgetag_gueltig _ g1
  have j2 := Nat.le_trans j1 (folgetag_jahr _)
  have t2 := Datum.toTag_folgetag _ g1 j1
  have g3 := folgetag_gueltig _ g2
  have j3 := Nat.le_trans j2 (folgetag_jahr _)
  have t3 := Datum.toTag_folgetag _ g2 j2
  have m1 : montagBisFreitag (Datum.folgetag d) = decide ((d.toTag + 1 + 5) % 7 < 5) := by
    simp [montagBisFreitag, Datum.wochentag, t1]
  have m2 : montagBisFreitag (Datum.folgetag (Datum.folgetag d)) = decide ((d.toTag + 1 + 1 + 5) % 7 < 5) := by
    simp [montagBisFreitag, Datum.wochentag, t2, t1]
  have m3 : montagBisFreitag (Datum.folgetag (Datum.folgetag (Datum.folgetag d))) =
      decide ((d.toTag + 1 + 1 + 1 + 5) % 7 < 5) := by
    simp [montagBisFreitag, Datum.wochentag, t3, t2, t1]
  have hw : wtNr d.toTag = (d.toTag + 5) % 7 := rfl
  by_cases c1 : (d.toTag + 1 + 5) % 7 < 5
  · have : naechsterArbeitstag montagBisFreitag d (n + 2) = Datum.folgetag d := by
      simp [naechsterArbeitstag, m1, c1]
    rw [this]
    refine ⟨g1, j1, ?_⟩
    rw [t1]; rw [hw] at *; unfold sw; split <;> try split
    all_goals omega
  · by_cases c2 : (d.toTag + 1 + 1 + 5) % 7 < 5
    · have : naechsterArbeitstag montagBisFreitag d (n + 2) = Datum.folgetag (Datum.folgetag d) := by
        simp [naechsterArbeitstag, m1, m2, c1, c2]
      rw [this]
      refine ⟨g2, j2, ?_⟩
      rw [t2, t1]; rw [hw] at *; unfold sw; split <;> try split
      all_goals omega
    · have c3 : (d.toTag + 1 + 1 + 1 + 5) % 7 < 5 := by omega
      have : naechsterArbeitstag montagBisFreitag d (n + 2) = Datum.folgetag (Datum.folgetag (Datum.folgetag d)) := by
        cases n <;> simp [naechsterArbeitstag, m1, m2, m3, c1, c2, c3]
      rw [this]
      refine ⟨g3, j3, ?_⟩
      rw [t3, t2, t1]; rw [hw] at *; unfold sw; split <;> try split
      all_goals omega


/-- Hilfssatz zur Zahlenrechnung: Drei Arbeitstagschritte (`sw`) summieren sich nach dem Wochentag `r` des Ausgangstags auf 4 (Samstag), 3 (Montag, Dienstag, Sonntag) oder 5 (Mittwoch bis Freitag). -/
theorem drei_schritte (x : Nat) :
    sw ((x + 5) % 7) + sw ((x + sw ((x + 5) % 7) + 5) % 7) +
      sw ((x + sw ((x + 5) % 7) + sw ((x + sw ((x + 5) % 7) + 5) % 7) + 5) % 7) =
      (if (x + 5) % 7 = 5 then 4 else if (x + 5) % 7 = 0 ∨ (x + 5) % 7 = 1 ∨ (x + 5) % 7 = 6 then 3 else 5) := by
  have h7 : (x + 5) % 7 = 0 ∨ (x + 5) % 7 = 1 ∨ (x + 5) % 7 = 2 ∨ (x + 5) % 7 = 3 ∨ (x + 5) % 7 = 4 ∨ (x + 5) % 7 = 5 ∨ (x + 5) % 7 = 6 := by omega
  rcases h7 with h | h | h | h | h | h | h
  · rw [h]
    have ea : sw 0 = 1 := by decide
    rw [ea]
    have h1 : (x + 1 + 5) % 7 = 1 := by omega
    rw [h1]
    have eb : sw 1 = 1 := by decide
    rw [eb]
    have h2 : (x + 1 + 1 + 5) % 7 = 2 := by omega
    rw [h2]
    have ec : sw 2 = 1 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 1 = 1 := by decide
    rw [ea]
    have h1 : (x + 1 + 5) % 7 = 2 := by omega
    rw [h1]
    have eb : sw 2 = 1 := by decide
    rw [eb]
    have h2 : (x + 1 + 1 + 5) % 7 = 3 := by omega
    rw [h2]
    have ec : sw 3 = 1 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 2 = 1 := by decide
    rw [ea]
    have h1 : (x + 1 + 5) % 7 = 3 := by omega
    rw [h1]
    have eb : sw 3 = 1 := by decide
    rw [eb]
    have h2 : (x + 1 + 1 + 5) % 7 = 4 := by omega
    rw [h2]
    have ec : sw 4 = 3 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 3 = 1 := by decide
    rw [ea]
    have h1 : (x + 1 + 5) % 7 = 4 := by omega
    rw [h1]
    have eb : sw 4 = 3 := by decide
    rw [eb]
    have h2 : (x + 1 + 3 + 5) % 7 = 0 := by omega
    rw [h2]
    have ec : sw 0 = 1 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 4 = 3 := by decide
    rw [ea]
    have h1 : (x + 3 + 5) % 7 = 0 := by omega
    rw [h1]
    have eb : sw 0 = 1 := by decide
    rw [eb]
    have h2 : (x + 3 + 1 + 5) % 7 = 1 := by omega
    rw [h2]
    have ec : sw 1 = 1 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 5 = 2 := by decide
    rw [ea]
    have h1 : (x + 2 + 5) % 7 = 0 := by omega
    rw [h1]
    have eb : sw 0 = 1 := by decide
    rw [eb]
    have h2 : (x + 2 + 1 + 5) % 7 = 1 := by omega
    rw [h2]
    have ec : sw 1 = 1 := by decide
    rw [ec]
    decide
  · rw [h]
    have ea : sw 6 = 1 := by decide
    rw [ea]
    have h1 : (x + 1 + 5) % 7 = 0 := by omega
    rw [h1]
    have eb : sw 0 = 1 := by decide
    rw [eb]
    have h2 : (x + 1 + 1 + 5) % 7 = 1 := by omega
    rw [h2]
    have ec : sw 1 = 1 := by decide
    rw [ec]
    decide

/-- **Die Beratungsfrist der Entlassung (§ 106 Abs 1 ArbVG) im Betriebskalender Montag bis Freitag:** Der dritte Arbeitstag nach der Verständigung liegt drei Tage danach (Verständigung Montag, Dienstag oder Sonntag), vier Tage danach (Samstag) oder fünf Tage danach (Mittwoch, Donnerstag, Freitag); also nie weniger als drei und nie mehr als fünf Kalendertage. **Anwendung** der Rechtsprechung zum Arbeitstag (RS0111403) auf § 106 Abs 1 (Analogie, siehe `Kuendigungsverfahren`): Der Betriebskalender ist ein Beispiel. -/
theorem dritterArbeitstag_montagBisFreitag (v : Datum) (hv : v.gueltig = true) (h2 : 2000 ≤ v.jahr) :
    (dritterArbeitstag montagBisFreitag v).toTag =
      v.toTag + (if wtNr v.toTag = 5 then 4 else if wtNr v.toTag = 0 ∨ wtNr v.toTag = 1 ∨ wtNr v.toTag = 6 then 3 else 5) := by
  unfold dritterArbeitstag
  obtain ⟨g1, j1, t1⟩ := schritt_montagBisFreitag v hv h2 364
  obtain ⟨g2, j2, t2⟩ := schritt_montagBisFreitag _ g1 j1 364
  obtain ⟨g3, j3, t3⟩ := schritt_montagBisFreitag _ g2 j2 364
  rw [t3, t2, t1]
  clear t1 t2 t3 g1 g2 g3 j1 j2 j3
  have := drei_schritte v.toTag
  simp only [wtNr, Nat.add_assoc]
  simp only [Nat.add_assoc] at this
  rw [this]
  rfl


/-! ## Beispiele zu den allgemeinen Sätzen -/

/-- Beispiel zu `wochenfrist_grenzen` und `wochenfristEnde_ohne_feiertage`: Verständigung am Samstag, 5. 12. 2026: Ohne Feiertage endet die Wochenfrist nach neun Tagen (Montag, 14. 12.), bei Verständigung am Montag, 7. 12. nach sieben (Montag, 14. 12.),
    mit dem Kalender 2026 ergibt sich bei Beginn am Montag, 7. 12. dasselbe Ende (der Feiertag 8. 12. liegt in der Frist, nicht an ihrem Ende). -/
example : (wochenfristEnde ({} : Kalender) ⟨2026, 12, 5⟩) = ⟨2026, 12, 14⟩ ∧
    (wochenfristEnde ({} : Kalender) ⟨2026, 12, 7⟩) = ⟨2026, 12, 14⟩ ∧
    (wochenfristEnde ({} : Kalender) ⟨2026, 12, 5⟩).toTag = Datum.toTag ⟨2026, 12, 5⟩ + 9 ∧
    (wochenfristEnde ({} : Kalender) ⟨2026, 12, 7⟩).toTag = Datum.toTag ⟨2026, 12, 7⟩ + 7 ∧
    (wochenfristEnde kalender2026 ⟨2026, 12, 7⟩) = ⟨2026, 12, 14⟩ := by
  decide +kernel

/-- Beispiel zu `wochenfrist_grenzen` (der Satz auf Daten angewendet): Beginn am 5. 12. 2026 im Kalender 2026: das Fristende liegt zwischen 7 und 21 Tagen danach. -/
example : Datum.toTag ⟨2026, 12, 5⟩ + 7 ≤ (wochenfristEnde kalender2026 ⟨2026, 12, 5⟩).toTag ∧
    (wochenfristEnde kalender2026 ⟨2026, 12, 5⟩).toTag ≤ Datum.toTag ⟨2026, 12, 5⟩ + 7 + 14 :=
  wochenfrist_grenzen kalender2026 ⟨2026, 12, 5⟩

/-- Beispiel zu `wochenfristEnde_ohne_feiertage` und `zweiWochenEnde_ohne_feiertage` (Sonntag und Samstag): Ohne Feiertage endet die Wochenfrist bei Beginn am Sonntag, 6. 12. 2026 nach acht Tagen (Montag, 14. 12.); zwei Wochen ab Samstag, 5. 12. enden nach 16 Tagen
    (Montag, 21. 12.), ab Sonntag, 6. 12. nach 15 Tagen (Montag, 21. 12.), ab Montag, 7. 12. nach 14 Tagen. -/
example : (wochenfristEnde ({} : Kalender) ⟨2026, 12, 6⟩) = ⟨2026, 12, 14⟩ ∧
    (wochenfristEnde ({} : Kalender) ⟨2026, 12, 6⟩).toTag = Datum.toTag ⟨2026, 12, 6⟩ + 8 ∧
    anfechtungsfrist ({} : Kalender) .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 5⟩ ⟨2026, 12, 5⟩ = .bis ⟨2026, 12, 21⟩ ∧
    anfechtungsfrist ({} : Kalender) .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 6⟩ ⟨2026, 12, 6⟩ = .bis ⟨2026, 12, 21⟩ ∧
    anfechtungsfrist ({} : Kalender) .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ = .bis ⟨2026, 12, 21⟩ ∧
    (Datum.ofTag (AVG.Fristen.fristEndeWochen ({} : Kalender) (Datum.toTag ⟨2026, 12, 5⟩) 2)).toTag = Datum.toTag ⟨2026, 12, 5⟩ + 16 ∧
    (Datum.ofTag (AVG.Fristen.fristEndeWochen ({} : Kalender) (Datum.toTag ⟨2026, 12, 6⟩) 2)).toTag = Datum.toTag ⟨2026, 12, 6⟩ + 15 := by
  decide +kernel

/-- Beispiel zu `kuendigung_bis_sieben_tage`: Verständigung am 2. 3. 2026, Kündigung am 9. 3. 2026 ohne Stellungnahme: unwirksam. -/
example : kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 9⟩ = .unwirksamVorAblaufDerFrist :=
  kuendigung_bis_sieben_tage kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ (by decide) (by decide) (by decide)

/-- Beispiel zu `kuendigung_nach_einundzwanzig_tagen`: Verständigung am 2. 3. 2026, Kündigung am 24. 3. 2026 (22 Tage danach): nicht wegen des Vorverfahrens unwirksam. -/
example : kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 24⟩ = .ohneMangelDesVorverfahrens :=
  kuendigung_nach_einundzwanzig_tagen kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 24⟩ (by decide) (by decide) false (by decide)

/-- Beispiel zu `kuendigung_ohne_feiertage_scharf`: Ohne Feiertage, Verständigung am Samstag, 5. 12. 2026: Am 14. 12. (neunter Tag) unwirksam, am 15. 12. nicht wegen des Vorverfahrens. -/
example : kuendigungAusgesprochen ({} : Kalender) .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 14⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen ({} : Kalender) .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 15⟩ = .ohneMangelDesVorverfahrens := by
  refine ⟨?_, ?_⟩
  · have h := kuendigung_unwirksam_gdw ({} : Kalender) ⟨2026, 12, 5⟩ ⟨2026, 12, 14⟩ false
    exact h.2 (by decide +kernel)
  · exact (kuendigung_ohne_feiertage_scharf ({} : Kalender) rfl ⟨2026, 12, 5⟩ ⟨2026, 12, 15⟩ (by decide) (by decide)).2 (by decide +kernel)

/-- Beispiel zu `kuendigung_spaeter_bleibt_wirksam`: Wirksam im Sinn des Vorverfahrens am 10. 3. 2026 (Verständigung am 2. 3.), also auch am 20. 3. 2026. -/
example : kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 20⟩ = .ohneMangelDesVorverfahrens :=
  kuendigung_spaeter_bleibt_wirksam kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ false (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide +kernel)

/-- Beispiel zu `stellungnahme_genuegt`: Mit Stellungnahme schon am Tag nach der Verständigung wirksam. -/
example : kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) true ⟨2026, 3, 3⟩ = .ohneMangelDesVorverfahrens :=
  stellungnahme_genuegt kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩

/-- Grenze der Eingabe (siehe `kuendigung_bis_sieben_tage`): Eine Kündigung am 1. 3. 2026, einen Tag vor der Verständigung am 2. 3., liefert im Modell `unwirksamVorAblaufDerFrist`. -/
example : kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 1⟩ = .unwirksamVorAblaufDerFrist := by
  decide +kernel

/-- Beispiel zu `anfechtung_zwei_wochen`: Zugang am 2. 3. 2026 bei Zustimmung des Betriebsrats: ein Fristende zwischen 14 und 28 Tagen danach (hier der 16. 3. 2026). -/
example : ∃ e, anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .zustimmung false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis e ∧
      Datum.toTag ⟨2026, 3, 2⟩ + 14 ≤ e.toTag ∧ e.toTag ≤ Datum.toTag ⟨2026, 3, 2⟩ + 14 + 14 ∧ e.gueltig = true ∧ 2000 ≤ e.jahr := by
  have := anfechtung_zwei_wochen kalender2026 .betriebsratBesteht (Or.inl rfl) .zustimmung (by intro _; decide) false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (by decide)
  exact this

/-- Beispiel zu `betriebsrat_nur_nach_widerspruch_und_verlangen`: Der Betriebsrat ohne Verlangen des Arbeitnehmers hat keine Anfechtungsfrist. -/
example : ¬ ∃ e, anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .widerspruch false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis e := by
  rintro ⟨e, h⟩
  have := (betriebsrat_nur_nach_widerspruch_und_verlangen kalender2026 _ _ _ _ _ e h).2.2
  cases this

/-- Beispiel zu `arbeitnehmer_nach_widerspruch`: Verständigung vom Ausspruch und Zugang am 2. 3. 2026: Betriebsrat bis 9. 3., Arbeitnehmer bis 23. 3. 2026 (14 Tage danach). -/
example : anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 9⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 23⟩ ∧
    (∃ eBr eAn, anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis eBr ∧
      anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .widerspruch true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis eAn ∧
      Datum.toTag ⟨2026, 3, 2⟩ + 7 ≤ eBr.toTag ∧ eBr.toTag + 14 ≤ eAn.toTag ∧ eAn.toTag ≤ eBr.toTag + 14 + 14) := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  exact arbeitnehmer_nach_widerspruch kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ (by decide)

/-- Beispiel zu `anfechtung_zugang_mono` (nicht streng): Zugang am Freitag, 18. 12. 2026, am Samstag, 19. 12. und am Montag, 21. 12. 2026: Alle drei Fristen enden am 4. 1. 2027
    (14 Tage nach dem 18. 12. ist Freitag, der 1. 1. 2027, Feiertag; 14 Tage nach dem 19. 12. ist Samstag; nach dem 21. 12. ist es Montag, der 4. 1.); der Zugang am 22. 12. endet erst am 5. 1. 2027. -/
example : anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 18⟩ ⟨2026, 12, 18⟩ = .bis ⟨2027, 1, 4⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 19⟩ ⟨2026, 12, 19⟩ = .bis ⟨2027, 1, 4⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 21⟩ ⟨2026, 12, 21⟩ = .bis ⟨2027, 1, 4⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 22⟩ ⟨2026, 12, 22⟩ = .bis ⟨2027, 1, 5⟩ := by
  decide +kernel

/-- Beispiel zu `rechtzeitig_gdw` und `rechtzeitig_frueher_auch`: Fristende 16. 3. 2026: Der 10. 3. und der 16. 3. sind rechtzeitig, der 17. 3. nicht. -/
example : rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 10⟩ = .innerhalbDerFrist ∧
    ¬ (rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = .innerhalbDerFrist) := by
  refine ⟨(rechtzeitig_gdw _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide), ?_, ?_⟩
  · exact rechtzeitig_frueher_auch ⟨2026, 3, 16⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 16⟩ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
      (by decide) ((rechtzeitig_gdw _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide))
  · intro h
    have := (rechtzeitig_gdw _ _ (by decide) (by decide) (by decide) (by decide)).1 h
    revert this; decide

/-- Beispiel zu `dritterArbeitstag_montagBisFreitag` (**Betriebskalender Montag bis Freitag ohne Feiertage:** Der 8. 12. 2026 ist Feiertag, zählt hier aber als Arbeitstag, obwohl RS0111403 nur Tage mit betrieblicher Tätigkeit zählt; mit dem Kalender `montagBisFreitagOhneAchtenDezember` verschiebt sich das Ergebnis, siehe `Kuendigungsverfahren`): Verständigung am Samstag, 5. 12. 2026 (4 Tage: Mittwoch, 9. 12.), am Sonntag, 6. 12. (3 Tage: Mittwoch, 9. 12.), am Montag, 7. 12. (3 Tage: Donnerstag, 10. 12.), am Freitag, 4. 12. (5 Tage: Mittwoch, 9. 12.). -/
example : dritterArbeitstag montagBisFreitag ⟨2026, 12, 5⟩ = ⟨2026, 12, 9⟩ ∧ dritterArbeitstag montagBisFreitag ⟨2026, 12, 6⟩ = ⟨2026, 12, 9⟩ ∧
    dritterArbeitstag montagBisFreitag ⟨2026, 12, 7⟩ = ⟨2026, 12, 10⟩ ∧ dritterArbeitstag montagBisFreitag ⟨2026, 12, 4⟩ = ⟨2026, 12, 9⟩ ∧
    (dritterArbeitstag montagBisFreitag ⟨2026, 12, 5⟩).toTag = Datum.toTag ⟨2026, 12, 5⟩ + 4 ∧
    (dritterArbeitstag montagBisFreitag ⟨2026, 12, 4⟩).toTag = Datum.toTag ⟨2026, 12, 4⟩ + 5 := by
  decide

/-- Der Satz `dritterArbeitstag_montagBisFreitag` auf Daten angewendet: Verständigung am Samstag, 5. 12. 2026: vier Tage. -/
example : (dritterArbeitstag montagBisFreitag ⟨2026, 12, 5⟩).toTag = Datum.toTag ⟨2026, 12, 5⟩ + 4 := by
  have := dritterArbeitstag_montagBisFreitag ⟨2026, 12, 5⟩ (by decide) (by decide)
  rw [this]; decide

end AustrianLawLean.ArbVG.KuendigungsverfahrenAllaussagen
