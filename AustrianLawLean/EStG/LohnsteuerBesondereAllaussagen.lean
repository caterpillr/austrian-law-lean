import AustrianLawLean.EStG.LohnsteuerBesondere

/-!
# Lohnsteuer in besonderen Fällen (§§ 69, 70, 71, 75 EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.LohnsteuerBesondere` für **alle** Eingaben (Bezüge, Tage, Vorbezüge, Werbungskosten, Zahlungsdaten), wo das Ausgangsmodul
einzelne Werte mit `decide` prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern und Fassungsdatum
(geltende Fassung 15. Dezember 2026; § 69 `NOR40254910`, § 70 `NOR40263370`, § 71 `NOR12049973`, § 75 `NOR12049977`) stehen im Kopf von `EStG.LohnsteuerBesondere`.
Neue wörtliche Zitate enthält dieses Modul nicht.
**Bezugszeitraum:** Die RIS-Dokumente der §§ 71 und 75 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen).

Alle Sätze gelten für das **Modell** (Beträge in Cent, Prozentsätze abgerundet, Annahme des Ausgangsmoduls), nicht unmittelbar für den Gesetzestext; was ein Satz über das Gesetz
sagt, steht in seinem Docstring. Sätze, die nur eine Definition entfalten, sind als ‚ausgewiesen‘ gekennzeichnet und kein Befund.

## Rechtsprechung

Keine eigene Abfrage: Das Ausgangsmodul nennt für §§ 69, 70, 71 und 75 EStG keine Rechtsprechung (Justiz, 15. 12. 2026, je 0 Treffer; VwGH und VfGH dort nicht abgefragt). Alle Sätze dieses
Moduls sind Eigenschaften des Modells, keine Rechtsprechungssätze.

## Befunde

Ausgewiesen (Entfaltung von Definitionen, kein eigenes Ergebnis) sind auch die hier genannten Sätze `pauschbetrag_offen_gdw`, `vorlaeufigerAbzug_nie_nein`, `abzugVom13Oder14_nie_nein`, `lohnzettelUnterbleibt_ja_gdw`,
`schiffsausnahme_nein`, `schiffsausnahme_ja_gdw`, `berechnungsart_nichtGeregelt_gdw` und `berechnungsart_47_gdw`.

* **Höchstsätze des Pauschbetrags (`hoechstPauschbetrag_mono`, `hoechstPauschbetrag_koerperlich_halb`, `hoechstPauschbetrag_unter_sechstel`):** Der Höchstbetrag wächst mit den Bezügen nie fallend; der für
  ausschließlich körperlich tätige Arbeitnehmer (7,5 %) ist verdoppelt nie höher als der für die Künstler-Gruppe (15 %; die statistischen Erhebungen haben denselben Satz), und beide bleiben höchstens bei einem Sechstel der Bezüge.
* **Gestattung (`pauschbetrag_nie_ja`, `pauschbetrag_offen_gdw`, `pauschbetrag_ab_acht_tage_nein`, `pauschbetrag_weniger_tage`):** Im Modell ist die Antwort für **keine** Eingabe `ja`: Auch wenn alle Voraussetzungen des Abs 1 erfüllt
  sind, bleibt die Gestattung (Ermessen des Bundesministers, Verordnung) `offen`; `offen` genau dann, wenn eine der drei Gruppen vorliegt, die Beschäftigung höchstens sieben Tage dauert und die Lohngrenze nicht überschritten
  ist. Annahme (Lesart des Ausgangsmoduls, in den drei Sätzen mitzulesen): die in Abs 1 Schlussteil genannte Dauer „eine Woche“ sind sieben Tage. Weniger Tage machen die Gestattung nie unmöglich, wo sie bei mehr Tagen offen war.
* **Lohngrenzen (`lohnGrenze_mono`):** Wer mit dem Taglohn oder Wochenlohn über der Grenze liegt, bleibt es bei höherem Lohn.
* **Einbehalt bei Kranken- und Unfallversorgung (`einbehaltKranken_mono`, `einbehaltKranken_tage_anti`, `einbehaltKranken_null_gdw`, `einbehaltKranken_erster_cent`, `einbehaltKranken_hoechstens_fuenftel`):**
  Der Einbehalt wächst mit den Bezügen nie fallend und sinkt nie, wenn die Zahl der Tage kleiner wird (die Tagesgrenze trifft weniger Bezüge). Er ist genau dann null, wenn die Bezüge höchstens vier Cent
  über der Tagesgrenze liegen (30 Euro mal Tage, Abrunden von 20 %); der erste Cent fällt beim Überschuss von fünf Cent an. Nie mehr als ein Fünftel der Bezüge.
* **Heeresgebühren, beide Lesarten (`heeresA_null_gdw`, `heeresA_genau_zwei_euro_je_tag_mehr`, `heeresA_hoechstens_fuenftel`, `heeresB_hoechstens_heeresA`):** Lesart A (20 % des Überschusses über 20 Euro täglich)
  ist ab 30 Euro täglich **genau** um 2 Euro je Tag höher als der Einbehalt bei Kranken- und Unfallversorgung (zwei Grenzen im Abstand von 10 Euro, davon 20 %); darunter ist sie nie niedriger.
  Lesart B (20 % der Tarifsteuer) ist nie höher als Lesart A, solange die Tarifsteuer des Überschusses diesen nicht übersteigt (Hypothese des Satzes). Welche Lesart gilt, entscheiden die Sätze nicht (Wortlautfrage des Ausgangsmoduls).
* **Prozentsätze (`winterfeiertag_mono`, `winterfeiertag_null_gdw`, `sechsProzent_mono`, `sechsProzent_null_gdw`, `sechsProzent_teilung`):** Beide sind in den Bezügen nie fallend und höchstens ein Fünftel (20 %) bzw. ein Zehntel
  (6 %); die Bezüge zählen ab fünf Cent (20 %) bzw. 17 Cent (6 %). Zahlt man einen sonstigen Bezug in zwei Teilen, ist die Summe der Steuern nie höher als die Steuer auf die Summe und um höchstens einen Cent niedriger.
* **Siebentel (`siebentel_nah`, `siebentel_nur_vier_faelle`):** Wo der Text das Siebentel anordnet, gilt für jeden Bezug `7 · Siebentel ≤ Bezug < 7 · Siebentel + 7` (Abrunden, Lesart des Ausgangsmoduls); bei Bauarbeiter-Kasse,
  Insolvenz-Entgelt und Abs 9 ordnet der Text nichts an (`none`).
* **Schweigen ist nicht ‚nein‘ (`vorlaeufigerAbzug_nie_nein`, `abzugVom13Oder14_nie_nein`):** Der vorläufige Abzug (`vorlaeufigerAbzugUnterbleibt`, `abzugVom13Oder14Unterbleibt`) ergibt für
  keine Eingabe `some false`; wo der Text nichts anordnet, steht `none`. (Offener Punkt am Ausgangsmodul, hier nicht geändert: `lohnzettelUnterbleibt` gibt bei quotaler Auszahlung über 100 Euro `offen`, obwohl Abs 6 Z 2 Satz 1 den Lohnzettel anordnet und Satz 2 nur Bezüge bis 100 Euro ausnimmt; ‚feststehend schlägt offen‘ spräche für `nein`.) `lohnzettelUnterbleibt` ist `ja` genau bei quotaler Auszahlung durch den Insolvenzverwalter mit Bezügen bis 100 Euro
  und fällt mit höheren Bezügen nie von `offen` zu `ja` (`lohnzettelUnterbleibt_ja_gdw`, `lohnzettelUnterbleibt_anti`).
* **Stichtage (`stichtag_jaenner_immer`, `stichtagQuartal_monat`, `stichtag_insolvenz_abgelaufen`):** Außer bei der Auszahlung nach Abs 6 (im Modell `insolvenzEntgelt`, das auch die quotale Auszahlung durch den Insolvenzverwalter trägt) für ein abgelaufenes Kalenderjahr ist der Stichtag für jede Auszahlung und jedes Datum der
  31. Jänner des folgenden Jahres (`stichtag_jaenner_immer` mit Hypothese; ausgewiesen: folgt aus der Definition). Der Monat des Quartalsstichtags ist April, Juli, Oktober (gleiches Jahr) oder Jänner (Folgejahr) für Zahlungen im ersten, zweiten, dritten bzw. vierten Quartal; der Tag ist das Monatsende (der Satz nennt nur Monat und Jahr).
* **Beschränkt Steuerpflichtige (`steuerZ2_mono`, `steuerZ2MitWK_mono_bezuege`, `steuerZ2MitWK_fast_mono_bisher`, `steuerZ2MitWK_anti_werbungskosten`, `steuerZ2MitWK_zwischen`, `steuerZ2MitWK_unter_grenze`, `steuerZ2MitWK_ueber_grenze`):**
  Die Steuer wächst mit den Bezügen nie fallend und steigt mit höheren Werbungskosten nie. Sie ist nie höher als 25 % der Einkünfte und höchstens einen Cent unter 20 % davon; bleiben alle Einkünfte
  bis 20 000 Euro (einschließlich der bisherigen), sind es genau 20 %, sind die 20 000 Euro schon erreicht, genau 25 %. **Grenze des Modells:** Wegen des Abrundens je Teil (20 % und 25 % getrennt, Annahme des Ausgangsmoduls) ist die Steuer in den
  schon zugeflossenen Einkünften nicht ganz monoton: Sie kann mit mehr Vorbezügen um einen Cent sinken (`steuerZ2MitWK_nicht_monoton_bisher`), und höchstens um einen Cent (`steuerZ2MitWK_fast_mono_bisher`); ebenso kann sie einen Cent unter 20 % liegen (`steuerZ2MitWK_unter_20_gegenbeispiel`).
* **Werbungskosten können die Steuer erhöhen (`werbungskosten_nachteil`, `werbungskosten_vorteil`, `werbungskosten_nachteil_beispiel`):** Im Modell (Vorbezüge null, Werbungskosten echt positiv, Voraussetzungen des Satzes 2 erfüllt, eine einzige Auszahlung; Einkünfte = Bezüge minus Werbungskosten, nicht unter null; Lesart: Satz 2 und 3 vergleichen den Abzug mit dem Zustand
  ohne Abzug, den Satz 1 mit 20 % des vollen Betrags regelt) ist die Steuer mit Abzug der Werbungskosten höher als ohne, wenn die Bezüge die Werbungskosten fünffach plus 20 000 Euro um mehr als 15 Cent übersteigen, und nie höher,
  wenn sie das Fünffache der Werbungskosten plus 20 000 Euro nicht übersteigen. Beispiel: Bezüge 30 000 Euro, Werbungskosten 100 Euro: 6 000 Euro ohne Abzug, 6 475 Euro mit Abzug. Ob der Arbeitgeber den Abzug dennoch vornimmt oder
  ablehnen darf, sagt der Wortlaut nicht; das Modell entscheidet es nicht.
* **Schiffsausnahme (`schiffsausnahme_nein`, `schiffsausnahme_ja_gdw`):** Fehlt eine feststehende Voraussetzung (ausländischer Arbeitnehmer, österreichisches Schiff im ausländischen Hafen), ist das Ergebnis `nein`, gleich wie die
  ‚vorübergehende Dauer‘ bewertet wird; `ja` nur, wenn alles zutrifft.
* **Mehrere Arbeitgeber (`berechnungsart_nichtGeregelt_gdw`, `berechnungsart_47_gdw`):** `nichtGeregelt` genau dann, wenn weder mehrere Arbeitgeber noch mehrere Bezugsarten desselben Arbeitgebers vorliegen (Schweigen ist nicht ‚gesondert‘).
* **Nichtvorlage der Lohnsteuerkarte (`hinzurechnung_ausgenommen`, `hinzurechnung_kein_verschulden`, `hinzurechnung_schilling_gdw`, `hinzurechnung_offen_gdw`, `hinzurechnung_vielfache`):** Für Ausgenommene (§§ 69, 70, 92) ist Abs 1 für jedes Verschulden,
  auch ein offenes, nicht anzuwenden (Feststehendes schlägt Offenes); bei verneintem Verschulden ebenso. Für nicht Ausgenommene kommt ein Betrag nur bei bejahtem Verschulden und einem der drei Zeiträume heraus; `offen` genau bei offenem Verschulden oder, bei bejahtem Verschulden, bei einem anderen Zeitraum. Beide Sätze sind Wiedergaben der Definition (ausgewiesen).
  Zahlen: 1 110 S sind sechs und 4 810 S sind 26 Tagesbeträge zu 185 S (nachgerechnet; der Text sagt nicht, dass diese Zahl von Tagen gemeint ist).

## Nicht modelliert

* Alles, was `EStG.LohnsteuerBesondere` ‚Nicht modelliert‘ nennt (Verweise auf § 67, die Tarifsteuer nach § 66, die Umrechnung anderer Lohnzahlungszeiträume nach § 66 Abs 1).
* Sätze über `beschraenktLohnsteuerpflichtig`, `werbungskostenAbziehbar`, `absetzbetragBeruecksichtigt`, `einbehaltenErforderlich` und `bemessungMitHinzurechnung`: Sie sind einstellige oder zweistellige Boolesche Verknüpfungen bzw. eine Summe, die das Ausgangsmodul vollständig mit `decide` abdeckt.
* Eine Gesamtbetrachtung von Taglohn und Wochenlohn nach Abs 1 Satz 3 (das Modell hat nur einen der beiden Löhne je Aufruf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 71, 75 EStG 1988 (Allaussagen zu Pauschbeträgen, Einbehalten, Siebentel, Stichtagen, beschränkter Steuerpflicht und Hinzurechnung) | `pauschbetrag_nie_ja`, `heeresA_genau_zwei_euro_je_tag_mehr`, `werbungskosten_nachteil`, `hinzurechnung_ausgenommen`

namespace AustrianLawLean.EStG.LohnsteuerBesondere

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.Lohnzettel (monatsende monatsendeNach stichtagQuartal)

/-! ## Pauschbeträge (§ 69 Abs 1) -/

/-- **Satz (Höchstbetrag wächst mit den Bezügen, für jede Gruppe und alle Bezüge):** Mehr Bezüge ergeben nie einen niedrigeren Höchstbetrag. -/
theorem hoechstPauschbetrag_mono (g : Gruppe) (a b : Nat) (h : a ≤ b) :
    hoechstPauschbetragCent g a ≤ hoechstPauschbetragCent g b := by
  cases g <;> simp only [hoechstPauschbetragCent, hoechstsatzBp] <;> omega

/-- **Satz (7,5 % gegen 15 %, für alle Bezüge):** Der Höchstbetrag für ausschließlich körperlich tätige Arbeitnehmer ist verdoppelt nie höher als der für die anderen Gruppen (Abs 1 Satz 2). -/
theorem hoechstPauschbetrag_koerperlich_halb (g : Gruppe) (b : Nat) :
    hoechstPauschbetragCent .koerperlich b ≤ hoechstPauschbetragCent g b ∧
    2 * hoechstPauschbetragCent .koerperlich b ≤ hoechstPauschbetragCent .kuenstler b := by
  constructor
  · cases g <;> simp only [hoechstPauschbetragCent, hoechstsatzBp] <;> omega
  · simp only [hoechstPauschbetragCent, hoechstsatzBp]; omega

/-- **Satz (unter einem Sechstel, für jede Gruppe und alle Bezüge):** Der Höchstbetrag ist höchstens ein Sechstel der Bezüge (15 % sind weniger als 16,7 %). -/
theorem hoechstPauschbetrag_unter_sechstel (g : Gruppe) (b : Nat) :
    hoechstPauschbetragCent g b ≤ b / 6 := by
  cases g <;> simp only [hoechstPauschbetragCent, hoechstsatzBp] <;> omega

/-- Beispiel: 100 Euro Bezüge, Höchstbetrag 7,50 Euro bzw. 15 Euro, beide unter dem Sechstel (16,66 Euro). -/
example : hoechstPauschbetragCent .koerperlich 10000 = 750 ∧ hoechstPauschbetragCent .kuenstler 10000 = 1500 ∧ 10000 / 6 = 1666 := by decide

/-- **Satz (Lohngrenze, für jeden Lohn):** Wer mit dem Taglohn über der Grenze liegt, bleibt es bei höherem Taglohn; ebenso beim Wochenlohn. -/
theorem lohnGrenze_mono (a b : Nat) (h : a ≤ b) :
    (lohnUeberGrenze (.taglohn a) = true → lohnUeberGrenze (.taglohn b) = true) ∧
    (lohnUeberGrenze (.wochenlohn a) = true → lohnUeberGrenze (.wochenlohn b) = true) := by
  simp only [lohnUeberGrenze, decide_eq_true_eq]
  omega

/-- **Satz (nie `ja`, für alle Eingaben):** Die Gestattung ist für keine Eingabe `ja`; Abs 1 gibt dem Bundesminister nur eine Befugnis (Ermessen, Verordnung). -/
theorem pauschbetrag_nie_ja (g : Option Gruppe) (t : Nat) (l : Lohn) : pauschbetragMoeglich g t l ≠ .ja := by
  unfold pauschbetragMoeglich
  split <;> simp

/-- **Satz (genau die drei Voraussetzungen, für alle Eingaben):** `offen` genau dann, wenn eine der drei Gruppen vorliegt, die Beschäftigung höchstens sieben Tage dauert und die Lohngrenze nicht überschritten ist;
sonst `nein`.  Lesart: eine Woche sind sieben Tage. -/
theorem pauschbetrag_offen_gdw (g : Option Gruppe) (t : Nat) (l : Lohn) :
    pauschbetragMoeglich g t l = .offen ↔ (g.isSome = true ∧ t ≤ 7 ∧ lohnUeberGrenze l = false) := by
  unfold pauschbetragMoeglich
  by_cases h1 : g.isSome = true <;> by_cases h2 : t ≤ 7 <;> by_cases h3 : lohnUeberGrenze l = false <;> simp_all

/-- **Satz (ab acht Tagen `nein`, für alle Gruppen und Löhne):** Dauert die Beschäftigung länger als sieben Tage, kann die Gestattung nicht auf Abs 1 gestützt werden.  Lesart: eine Woche sind sieben Tage. -/
theorem pauschbetrag_ab_acht_tage_nein (g : Option Gruppe) (t : Nat) (l : Lohn) (h : 8 ≤ t) :
    pauschbetragMoeglich g t l = .nein := by
  unfold pauschbetragMoeglich
  have : ¬ t ≤ 7 := by omega
  simp [this]

/-- **Satz (weniger Tage, für alle Eingaben):** Was bei `t` Tagen offen ist, ist es bei weniger Tagen auch.  Lesart: eine Woche sind sieben Tage. -/
theorem pauschbetrag_weniger_tage (g : Option Gruppe) (t t' : Nat) (l : Lohn) (h : t' ≤ t)
    (ho : pauschbetragMoeglich g t l = .offen) : pauschbetragMoeglich g t' l = .offen := by
  rw [pauschbetrag_offen_gdw] at ho ⊢
  obtain ⟨h1, h2, h3⟩ := ho
  exact ⟨h1, by omega, h3⟩

/-! ## Besondere Einbehalte (§ 69 Abs 2, 3) -/

/-- **Satz (Einbehalt wächst mit den Bezügen, für alle Tage):** Mehr Bezüge ergeben nie einen niedrigeren Einbehalt. -/
theorem einbehaltKranken_mono (a b t : Nat) (h : a ≤ b) : einbehaltKrankenCent a t ≤ einbehaltKrankenCent b t := by
  simp only [einbehaltKrankenCent, ueberschussCent]; omega

/-- **Satz (weniger Tage, mehr Einbehalt, für alle Bezüge):** Weniger Tage senken die Tagesgrenze insgesamt; der Einbehalt sinkt nie. -/
theorem einbehaltKranken_tage_anti (b t t' : Nat) (h : t' ≤ t) : einbehaltKrankenCent b t ≤ einbehaltKrankenCent b t' := by
  simp only [einbehaltKrankenCent, ueberschussCent]; omega

/-- **Satz (genau wann null, für alle Bezüge und Tage):** Der Einbehalt ist genau dann null, wenn die Bezüge höchstens vier Cent über der Grenze (30 Euro mal Tage) liegen (Abrunden von 20 %). -/
theorem einbehaltKranken_null_gdw (b t : Nat) : einbehaltKrankenCent b t = 0 ↔ b ≤ 3000 * t + 4 := by
  simp only [einbehaltKrankenCent, ueberschussCent]; omega

/-- **Satz (der erste Cent, für alle Tage):** Bei einem Überschuss von vier Cent ist der Einbehalt null, bei fünf Cent ein Cent. -/
theorem einbehaltKranken_erster_cent (t : Nat) :
    einbehaltKrankenCent (3000 * t + 4) t = 0 ∧ einbehaltKrankenCent (3000 * t + 5) t = 1 := by
  simp only [einbehaltKrankenCent, ueberschussCent]; omega

/-- **Satz (höchstens ein Fünftel, für alle Eingaben):** Der Einbehalt überschreitet nie 20 % der Bezüge. -/
theorem einbehaltKranken_hoechstens_fuenftel (b t : Nat) : einbehaltKrankenCent b t ≤ b / 5 := by
  simp only [einbehaltKrankenCent, ueberschussCent]; omega

/-- Beispiel: 10 Tage, 400 Euro Bezüge: 100 Euro über der Grenze, 20 Euro Einbehalt; 300,04 Euro: null; 300,05 Euro: ein Cent. -/
example : einbehaltKrankenCent 40000 10 = 2000 ∧ einbehaltKrankenCent 30004 10 = 0 ∧ einbehaltKrankenCent 30005 10 = 1 := by decide

/-- **Satz (Heeresgebühren, Lesart A, genau wann null, für alle Bezüge und Tage):** Der Einbehalt nach Lesart A ist genau dann null, wenn die Bezüge höchstens vier Cent über 20 Euro mal Tage liegen. -/
theorem heeresA_null_gdw (b t : Nat) : heeresEinbehaltLesartA b t = 0 ↔ b ≤ 2000 * t + 4 := by
  simp only [heeresEinbehaltLesartA, heeresBemessungCent, ueberschussCent]; omega

/-- **Satz (zwei Euro je Tag, für alle Bezüge und Tage; Lesart A):** Ab 30 Euro täglich ist der Einbehalt nach Lesart A genau um 2 Euro je Tag höher als der Einbehalt bei Kranken- und Unfallversorgung;
darunter ist er nie niedriger. Die Grenzen (20 und 30 Euro) liegen 10 Euro auseinander, davon 20 %. -/
theorem heeresA_genau_zwei_euro_je_tag_mehr (b t : Nat) :
    (3000 * t ≤ b → heeresEinbehaltLesartA b t = einbehaltKrankenCent b t + 200 * t) ∧
    einbehaltKrankenCent b t ≤ heeresEinbehaltLesartA b t := by
  simp only [heeresEinbehaltLesartA, heeresBemessungCent, einbehaltKrankenCent, ueberschussCent]
  constructor <;> omega

/-- **Satz (höchstens ein Fünftel, für alle Bezüge und Tage; Lesart A):** Der Einbehalt nach Lesart A überschreitet nie 20 % der Bezüge. -/
theorem heeresA_hoechstens_fuenftel (b t : Nat) : heeresEinbehaltLesartA b t ≤ b / 5 := by
  simp only [heeresEinbehaltLesartA, heeresBemessungCent, ueberschussCent]; omega

/-- **Satz (Lesart B gegen Lesart A, für alle Bezüge, Tage und Tarifsteuern mit der Hypothese):** Übersteigt die Tarifsteuer des Überschusses den Überschuss nicht (Hypothese `h`, Annahme: die Steuer ist
höchstens die Bemessungsgrundlage), ist Lesart B nie höher als Lesart A. -/
theorem heeresB_hoechstens_heeresA (b t tarif : Nat) (h : tarif ≤ heeresBemessungCent b t) :
    heeresEinbehaltLesartB tarif ≤ heeresEinbehaltLesartA b t := by
  simp only [heeresEinbehaltLesartA, heeresEinbehaltLesartB]; omega

/-- Beispiel: 5 Tage, 1 000 Euro: Kranken: 1 000 Euro minus 150 Euro = 850 Euro Überschuss mal 20 % = 170 Euro; Heeres A 900 Euro mal 20 % = 180 Euro (Unterschied 2 Euro mal 5 Tage = 10 Euro). -/
example : einbehaltKrankenCent 100000 5 = 17000 ∧ heeresEinbehaltLesartA 100000 5 = 18000 := by decide

/-! ## Prozentsätze -/

/-- **Satz (Winterfeiertagsvergütung, für alle Beträge):** Die Steuer wächst nie fallend mit der Vergütung und ist nie höher als ein Fünftel (ausgewiesen: Entfaltung der Definition; ohne Abrunden Gleichheit). -/
theorem winterfeiertag_mono (a b : Nat) (h : a ≤ b) : winterfeiertagCent a ≤ winterfeiertagCent b ∧ winterfeiertagCent b ≤ b / 5 := by
  simp only [winterfeiertagCent]; omega

/-- **Satz (Winterfeiertagsvergütung: genau wann null, für alle Beträge):** Die Steuer ist genau bei Vergütungen bis vier Cent null.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem winterfeiertag_null_gdw (v : Nat) : winterfeiertagCent v = 0 ↔ v ≤ 4 := by
  simp only [winterfeiertagCent]; omega

/-- **Satz (6 % für sonstige Bezüge, für alle Beträge):** Die Steuer wächst nie fallend mit dem Bezug und ist nie höher als ein Zehntel. -/
theorem sechsProzent_mono (a b : Nat) (h : a ≤ b) : sonstigerBezug6Cent a ≤ sonstigerBezug6Cent b ∧ sonstigerBezug6Cent b ≤ b / 10 := by
  simp only [sonstigerBezug6Cent]; omega

/-- **Satz (6 %: genau wann null, für alle Bezüge):** Die Steuer ist genau bei Bezügen bis 16 Cent null. -/
theorem sechsProzent_null_gdw (b : Nat) : sonstigerBezug6Cent b = 0 ↔ b ≤ 16 := by
  simp only [sonstigerBezug6Cent]; omega

/-- **Satz (6 %: Teilung, für alle Bezüge):** Zahlt man einen sonstigen Bezug in zwei Teilen, ist die Summe der beiden Steuern nie höher als die Steuer auf die Summe und um höchstens einen Cent niedriger. -/
theorem sechsProzent_teilung (a b : Nat) :
    sonstigerBezug6Cent a + sonstigerBezug6Cent b ≤ sonstigerBezug6Cent (a + b) ∧
    sonstigerBezug6Cent (a + b) ≤ sonstigerBezug6Cent a + sonstigerBezug6Cent b + 1 := by
  simp only [sonstigerBezug6Cent]; omega

/-- Beispiel: Zweimal 8,50 Euro: je 51 Cent, zusammen 102 Cent; 17 Euro auf einmal: 102 Cent. Zweimal 0,10 Euro: je 0 Cent; 0,20 Euro: 1 Cent. -/
example : sonstigerBezug6Cent 850 + sonstigerBezug6Cent 850 = 102 ∧ sonstigerBezug6Cent 1700 = 102 ∧
    sonstigerBezug6Cent 10 + sonstigerBezug6Cent 10 = 0 ∧ sonstigerBezug6Cent 20 = 1 := by decide

/-- **Satz (zwei Definitionen derselben Regel, ausgewiesen):** `sonstigerBezug6Cent` (Abs 4 Z 2) und `sonstigerBezug6ProzentCent` (§ 75 Abs 1 Satz 4) rechnen für jeden Bezug gleich. -/
theorem sechsProzent_gleich (b : Nat) : sonstigerBezug6Cent b = sonstigerBezug6ProzentCent b := rfl

/-! ## Lohnzettel -/

/-- **Satz (Siebentel, für alle Auszahlungen und Bezüge):** Wo der Text das Siebentel anordnet, gilt `7 · Siebentel ≤ Bezug < 7 · Siebentel + 7` (Abrunden: Lesart des Ausgangsmoduls). -/
theorem siebentel_nah (a : Auszahlung) (b s : Nat) (h : siebentelAusweisen a b = some s) : 7 * s ≤ b ∧ b < 7 * s + 7 := by
  cases a <;> simp [siebentelAusweisen] at h <;> omega

/-- **Satz (vier Fälle, für alle Bezüge):** Das Siebentel wird nur bei den Auszahlungen der Abs 2, 3 Satz 1 bis 3, 5 und 7 angeordnet; bei den anderen (Bauarbeiter-Kasse, Insolvenz-Entgelt, Abs 9) schweigt der Text (`none`).  (Ausgewiesen: Entfaltung der Definition.) -/
theorem siebentel_nur_vier_faelle (a : Auszahlung) (b : Nat) :
    (siebentelAusweisen a b).isSome = true ↔
      (a = .krankenUnfall ∨ a = .heeresgebuehren ∨ a = .bezuegeNach25Z3d ∨ a = .dienstleistungsscheck) := by
  cases a <;> simp [siebentelAusweisen]

/-- **Satz (Schweigen ist nicht ‚nein‘, für alle Auszahlungen):** Der vorläufige Lohnsteuerabzug ist nie ausdrücklich ‚nicht unterbleibt‘ (`some false`): der Text ordnet nur das Unterbleiben an. -/
theorem vorlaeufigerAbzug_nie_nein (a : Auszahlung) : vorlaeufigerAbzugUnterbleibt a ≠ some false := by
  cases a <;> simp [vorlaeufigerAbzugUnterbleibt]

/-- **Satz (13. und 14. Bezug, für beide Fälle):** Auch hier nie `some false`. -/
theorem abzugVom13Oder14_nie_nein (z : Bool) : abzugVom13Oder14Unterbleibt z ≠ some false := by
  cases z <;> simp [abzugVom13Oder14Unterbleibt]

/-- **Satz (genau wann `ja`, für alle Eingaben):** `ja` genau bei quotaler Auszahlung durch den Insolvenzverwalter mit Bezügen bis 100 Euro. -/
theorem lohnzettelUnterbleibt_ja_gdw (q : Bool) (b : Nat) : lohnzettelUnterbleibt q b = .ja ↔ (q = true ∧ b ≤ 10000) := by
  unfold lohnzettelUnterbleibt
  by_cases h1 : q = true <;> by_cases h2 : b ≤ 10000 <;> simp_all

/-- **Satz (höhere Bezüge, für alle Eingaben):** Was bei höheren Bezügen `ja` ist, ist es bei niedrigeren auch. -/
theorem lohnzettelUnterbleibt_anti (q : Bool) (b b' : Nat) (h : b' ≤ b) (hj : lohnzettelUnterbleibt q b = .ja) :
    lohnzettelUnterbleibt q b' = .ja := by
  rw [lohnzettelUnterbleibt_ja_gdw] at hj ⊢
  obtain ⟨h1, h2⟩ := hj
  exact ⟨h1, by omega⟩

/-- **Satz (Stichtag Jänner, für alle Auszahlungen und Daten):** Außer bei Insolvenz-Entgelt für ein abgelaufenes Kalenderjahr ist der Stichtag der 31. Jänner des folgenden Jahres.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem stichtag_jaenner_immer (a : Auszahlung) (z : Datum) (f : Bool) (h : ¬ (a = .insolvenzEntgelt ∧ f = true)) :
    stichtagAuszahlung a z f = stichtagJaenner z.jahr := by
  cases a <;> cases f <;> simp_all [stichtagAuszahlung]

/-- **Satz (Monat nach dem Quartal, für alle Zahlungstage):** Der Stichtag nach dem Quartal der Zahlung liegt im April, Juli, Oktober desselben Jahres bzw. im Jänner des Folgejahres, je nachdem, ob die Zahlung im
ersten, zweiten, dritten oder vierten Quartal erfolgte. -/
theorem stichtagQuartal_monat (z : Datum) (h1 : 1 ≤ z.monat) (h2 : z.monat ≤ 12) :
    (z.monat ≤ 3 → (stichtagQuartal z).monat = 4 ∧ (stichtagQuartal z).jahr = z.jahr) ∧
    (4 ≤ z.monat → z.monat ≤ 6 → (stichtagQuartal z).monat = 7 ∧ (stichtagQuartal z).jahr = z.jahr) ∧
    (7 ≤ z.monat → z.monat ≤ 9 → (stichtagQuartal z).monat = 10 ∧ (stichtagQuartal z).jahr = z.jahr) ∧
    (10 ≤ z.monat → (stichtagQuartal z).monat = 1 ∧ (stichtagQuartal z).jahr = z.jahr + 1) := by
  simp only [stichtagQuartal, monatsendeNach, monatsende]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intros <;> constructor <;> omega

/-- **Satz (Insolvenz-Entgelt für ein abgelaufenes Jahr, ausgewiesen: folgt aus der Definition):** Der Stichtag ist für jedes Zahlungsdatum der Quartalsstichtag (`stichtagQuartal_monat` nennt dessen Monat). -/
theorem stichtag_insolvenz_abgelaufen (z : Datum) :
    stichtagAuszahlung .insolvenzEntgelt z true = stichtagQuartal z := rfl

/-! ## Beschränkt Steuerpflichtige (§ 70) -/

/-- **Satz (20 %, für alle Bezüge):** Die Steuer nach Abs 2 Z 2 Satz 1 wächst nie fallend, ist höchstens ein Fünftel der Bezüge und genau bei Bezügen bis vier Cent null. -/
theorem steuerZ2_mono (a b : Nat) (h : a ≤ b) :
    steuerZ2Cent a ≤ steuerZ2Cent b ∧ steuerZ2Cent b ≤ b / 5 ∧ (steuerZ2Cent b = 0 ↔ b ≤ 4) := by
  simp only [steuerZ2Cent]; omega

/-- **Satz (Steuer wächst mit den Bezügen, für alle Vorbezüge und Werbungskosten):** Mehr Bezüge ergeben nie weniger Steuer. -/
theorem steuerZ2MitWK_mono_bezuege (bis a b w : Nat) (h : a ≤ b) :
    steuerZ2MitWerbungskostenCent bis a w ≤ steuerZ2MitWerbungskostenCent bis b w := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Satz (mehr Vorbezüge, höchstens ein Cent weniger Steuer, für alle Bezüge und Werbungskosten):** Je mehr Einkünfte im Kalenderjahr schon zugeflossen sind, desto weniger bleibt im 20 %-Bereich; wegen des
Abrundens je Teil (Annahme des Ausgangsmoduls) kann die Steuer dabei um höchstens einen Cent sinken (`steuerZ2MitWK_nicht_monoton_bisher`). -/
theorem steuerZ2MitWK_fast_mono_bisher (bis bis' b w : Nat) (h : bis ≤ bis') :
    steuerZ2MitWerbungskostenCent bis b w ≤ steuerZ2MitWerbungskostenCent bis' b w + 1 := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Gegenbeispiel (Abrundung je Teil):** Bei fünf Cent Einkünften und bisherigen Einkünften von 19 999,95 Euro fallen 5 Cent im 20 %-Bereich an, die Steuer ist 1 Cent; bei 19 999,96 Euro bleiben 4 Cent im
20 %-Bereich und 1 Cent im 25 %-Bereich, die Steuer ist 0. Mehr Vorbezüge senken hier die Steuer um einen Cent; der Wortlaut sagt nichts zum Abrunden je Teil. -/
theorem steuerZ2MitWK_nicht_monoton_bisher :
    steuerZ2MitWerbungskostenCent 1999995 5 0 = 1 ∧ steuerZ2MitWerbungskostenCent 1999996 5 0 = 0 := by decide

/-- **Satz (mehr Werbungskosten, weniger Steuer, für alle Bezüge und Vorbezüge):** Höhere Werbungskosten erhöhen die Steuer nach Z 2 Satz 3 nie. -/
theorem steuerZ2MitWK_anti_werbungskosten (bis b w w' : Nat) (h : w ≤ w') :
    steuerZ2MitWerbungskostenCent bis b w' ≤ steuerZ2MitWerbungskostenCent bis b w := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Satz (zwischen 20 % und 25 %, für alle Eingaben):** Die Steuer ist nie höher als 25 % der Einkünfte (Bezüge minus Werbungskosten, nicht unter null) und liegt höchstens einen Cent unter 20 % davon
(Abrunden je Teil, Annahme des Ausgangsmoduls; `steuerZ2MitWK_unter_20_gegenbeispiel`). -/
theorem steuerZ2MitWK_zwischen (bis b w : Nat) :
    (b - w) * 20 / 100 ≤ steuerZ2MitWerbungskostenCent bis b w + 1 ∧ steuerZ2MitWerbungskostenCent bis b w ≤ (b - w) * 25 / 100 := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Gegenbeispiel:** Bei zehn Cent Einkünften und bisherigen Einkünften von 19 999,97 Euro sind drei Cent im 20 %-Bereich (0 Cent) und sieben im 25 %-Bereich (1 Cent): Steuer 1 Cent, aber 20 % von 10 Cent
abgerundet sind 2 Cent. -/
theorem steuerZ2MitWK_unter_20_gegenbeispiel :
    steuerZ2MitWerbungskostenCent 1999997 10 0 = 1 ∧ (10 - 0) * 20 / 100 = 2 := by decide

/-- **Satz (bis 20 000 Euro genau 20 %, für alle Eingaben):** Bleiben die bisherigen Einkünfte und die neuen zusammen bei höchstens 20 000 Euro, ist die Steuer genau 20 % der Einkünfte. -/
theorem steuerZ2MitWK_unter_grenze (bis b w : Nat) (h : bis + (b - w) ≤ 2000000) :
    steuerZ2MitWerbungskostenCent bis b w = (b - w) * 20 / 100 := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Satz (ab 20 000 Euro genau 25 %, für alle Eingaben):** Haben die bisherigen Einkünfte die 20 000 Euro schon erreicht, ist die Steuer genau 25 % der neuen Einkünfte. -/
theorem steuerZ2MitWK_ueber_grenze (bis b w : Nat) (h : 2000000 ≤ bis) :
    steuerZ2MitWerbungskostenCent bis b w = (b - w) * 25 / 100 := by
  simp only [steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Satz (Werbungskosten können die Steuer erhöhen, für alle Bezüge und echt positiven Werbungskosten; Vorbezüge null):** Übersteigen die Bezüge das Fünffache der Werbungskosten plus 20 000 Euro um mehr als 15 Cent,
ist die Steuer mit dem Abzug der Werbungskosten (Z 2 Satz 3) höher als die 20 % des vollen Betrags (Z 2 Satz 1): Der 25 %-Satz auf den Teil über 20 000 Euro wiegt dann schwerer als der Abzug.
Lesart (zwei Annahmen): Die Einkünfte sind Bezüge minus Werbungskosten (bei Werbungskosten über den Bezügen null); der Vergleich stellt den Abzug nach Satz 2 und 3 dem Zustand ohne Abzug nach Satz 1 gegenüber; ob der Arbeitgeber abziehen muss, sagt der Wortlaut nicht. -/
theorem werbungskosten_nachteil (b w : Nat) (hw : 0 < w) (h : 5 * w + 2000016 ≤ b) :
    steuerZ2Cent b < steuerZ2MitWerbungskostenCent 0 b w := by
  simp only [steuerZ2Cent, steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- **Satz (Gegenstück, für alle Bezüge und Werbungskosten; Vorbezüge null):** Übersteigen die Bezüge das Fünffache der Werbungskosten plus 20 000 Euro nicht, ist die Steuer mit Abzug nie höher als ohne. -/
theorem werbungskosten_vorteil (b w : Nat) (h : b ≤ 5 * w + 2000000) :
    steuerZ2MitWerbungskostenCent 0 b w ≤ steuerZ2Cent b := by
  simp only [steuerZ2Cent, steuerZ2MitWerbungskostenCent, grenze20000Cent]; omega

/-- Beispiel: Bezüge 30 000 Euro, Werbungskosten 100 Euro: ohne Abzug 6 000 Euro, mit Abzug 6 475 Euro; bei 2 000 Euro Werbungskosten ist es mit Abzug nicht mehr höher (6 000 Euro). -/
theorem werbungskosten_nachteil_beispiel :
    steuerZ2Cent 3000000 = 600000 ∧ steuerZ2MitWerbungskostenCent 0 3000000 10000 = 647500 ∧
    steuerZ2MitWerbungskostenCent 0 3000000 200000 = 600000 := by decide

/-- **Satz (Schiffsausnahme: Feststehendes schlägt Offenes, für alle Bewertungen):** Fehlt eine der beiden feststehenden Voraussetzungen, ist das Ergebnis `nein`, gleich wie die vorübergehende Dauer bewertet wird. -/
theorem schiffsausnahme_nein (a s : Bool) (w : Wertung) (h : a = false ∨ s = false) : schiffsausnahme a s w = .nein := by
  cases a <;> cases s <;> cases w <;> simp_all [schiffsausnahme, Wertung.und, Wertung.ofBool]

/-- **Satz (Schiffsausnahme: genau wann `ja`, für alle Eingaben):** `ja` nur, wenn beide Voraussetzungen zutreffen und die Dauer `ja` ist. -/
theorem schiffsausnahme_ja_gdw (a s : Bool) (w : Wertung) : schiffsausnahme a s w = .ja ↔ (a = true ∧ s = true ∧ w = .ja) := by
  cases a <;> cases s <;> cases w <;> simp [schiffsausnahme, Wertung.und, Wertung.ofBool]

/-! ## Mehrere Arbeitgeber (§ 71) -/

/-- **Satz (Schweigen, für alle Eingaben):** Der Text regelt nichts (`nichtGeregelt`) genau dann, wenn weder mehrere Arbeitgeber noch mehrere Bezugsarten desselben Arbeitgebers vorliegen.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem berechnungsart_nichtGeregelt_gdw (m b w : Bool) :
    berechnungsart m b w = .nichtGeregelt ↔ (m = false ∧ b = false) := by
  cases m <;> cases b <;> cases w <;> simp [berechnungsart]

/-- **Satz (§ 47 Abs 4, für alle Eingaben; Annahme: ob § 47 Abs 4 angewendet wird, ist eine Tatsache je Aufruf, der Text sagt „soweit“):** Nach § 47 Abs 4 wird gerechnet genau dann, wenn mehrere Bezüge vorliegen und die Regel angewendet wird.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem berechnungsart_47_gdw (m b w : Bool) :
    berechnungsart m b w = .nachAbs47Abs4 ↔ ((m = true ∨ b = true) ∧ w = true) := by
  cases m <;> cases b <;> cases w <;> simp [berechnungsart]

/-! ## Nichtvorlage der Lohnsteuerkarte (§ 75) -/

/-- **Satz (Ausgenommene, für jedes Verschulden und jeden Zeitraum):** Für Arbeitnehmer, für die nach den §§ 69, 70 und 92 keine Lohnsteuerkarten auszuschreiben sind, ist Abs 1 nicht anzuwenden, auch wenn das Verschulden offen ist
(Feststehendes schlägt Offenes). -/
theorem hinzurechnung_ausgenommen (s : Wertung) (z : Zeitraum) : hinzurechnung true s z = .nichtAnzuwenden := by
  simp [hinzurechnung]

/-- **Satz (kein Verschulden, für alle Zeiträume):** Bei verneintem Verschulden ist Abs 1 Satz 1 nicht anzuwenden. -/
theorem hinzurechnung_kein_verschulden (a : Bool) (z : Zeitraum) : hinzurechnung a .nein z = .nichtAnzuwenden := by
  cases a <;> simp [hinzurechnung]

/-- **Satz (wann ein Betrag, für alle Eingaben):** Ein Schillingbetrag kommt nur heraus, wenn die Person nicht ausgenommen ist, das Verschulden bejaht ist und der Zeitraum Monat, Woche oder Tag ist; dann der jeweilige Betrag.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem hinzurechnung_schilling_gdw (a : Bool) (s : Wertung) (z : Zeitraum) (n : Nat) :
    hinzurechnung a s z = .schilling n ↔
      (a = false ∧ s = .ja ∧ ((z = .monat ∧ n = 4810) ∨ (z = .woche ∧ n = 1110) ∨ (z = .tag ∧ n = 185))) := by
  cases a <;> cases s <;> cases z <;> simp [hinzurechnung, eq_comm]

/-- **Satz (wann offen, für alle Eingaben):** `offen` genau dann, wenn die Person nicht ausgenommen ist und entweder das Verschulden offen ist oder bei bejahtem Verschulden ein anderer Zeitraum vorliegt.  (Ausgewiesen: Entfaltung der Definition.) -/
theorem hinzurechnung_offen_gdw (a : Bool) (s : Wertung) (z : Zeitraum) :
    hinzurechnung a s z = .offen ↔ (a = false ∧ (s = .offen ∨ (s = .ja ∧ z = .anderer))) := by
  cases a <;> cases s <;> cases z <;> simp [hinzurechnung]

/-- **Satz (Beträge als Vielfache, nachgerechnet am Modell; Zahlenbefund):** Der Wochenbetrag ist das Sechsfache, der Monatsbetrag das 26-fache des Tagesbetrags (Zahlenbefund; der Text sagt nicht, dass diese Zahl von Tagen gemeint ist). -/
theorem hinzurechnung_vielfache :
    hinzurechnung false .ja .woche = .schilling (6 * 185) ∧ hinzurechnung false .ja .monat = .schilling (26 * 185) := by decide

end AustrianLawLean.EStG.LohnsteuerBesondere
