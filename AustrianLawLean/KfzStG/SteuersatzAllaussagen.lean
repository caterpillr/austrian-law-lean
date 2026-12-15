import AustrianLawLean.KfzStG.Steuersatz

/-!
# Kraftfahrzeugsteuer: Sätze für alle Eingaben zu § 5 KfzStG 1992 (Vertiefung zu `KfzStG.Steuersatz`)

Dieses Modul ergänzt `KfzStG.Steuersatz` um Aussagen, die dort nur an einzelnen Werten (`decide`) oder für die schweren Fahrzeuge bewiesen sind. Hier steht jede Aussage für **alle** Leistungen,
Gewichte, Hubräume und CO2-Werte. Der Wortlaut des § 5 KfzStG 1992 (`NOR40273400`, Fassung bis 31. Dezember 2026; § 5 Abs 1 Z 1 lit a ab 1. Jänner 2027 `NOR40273407`), die Dokumentnummern, die
Lesarten und die Rechtsprechung (keine) stehen im Kopf von `KfzStG.Steuersatz`; dieses Modul zitiert keinen neuen Wortlaut und verändert keine Definition. Es trifft keine Aussage über das, was das Gesetz
nicht sagt (etwa die Ersatzwerte des Abs 3 Z 1 bis 8).

## Was bewiesen ist

* **Mehr Leistung, mehr Gewicht, mehr Hubraum kosten nie weniger** (die Stufentarife des Gesetzes sind schwach monoton, Lesart des Moduls `KfzStG.Steuersatz` für die Mindestwerte): Pkw (`pkw_elektro_monoton`,
  `pkw_alt_monoton`, `pkw_ohne_co2_monoton`, `pkw_wltp_monoton` und `pkw_hybrid_monoton`, die beiden bei festem Jahr der Erstzulassung), übrige Kraftfahrzeuge bis 3,5 t (`uebrige_stufen_monoton`, `uebrige_monatlich_monoton`) und Krafträder (`krad_elektro_2026_monoton`, `krad_elektro_monoton`, `krad_verbrenner_alt_monoton`,
  `krad_verbrenner_neu_monoton`). Für `kradElektro` mit der Fassung ab 2027 gilt das in Leistung **und** Eigengewicht gemeinsam.
* **Derselbe Pkw zahlt später nicht weniger, außer beim extern aufladbaren Hybrid (`pkw_wltp_jahr_monoton`, `pkw_hybrid_jahr_nicht_monoton`):** Die Abzugsbeträge für Leistung und kombiniertes CO2 (§ 5 Abs 1 Z 2 lit c sublit cc, erster und zweiter
  Teilstrich) sinken von Jahr zu Jahr der Erstzulassung; ein Pkw mit Verbrennungsmotor und denselben Leistungs- und CO2-Werten, der in einem späteren Jahr (ab 2020) erstmals zugelassen wird, zahlt nie weniger. Beim extern aufladbaren
  Hybrid gilt das nicht: Die Reihe des dritten Teilstrichs (gewichtet kombiniertes CO2, `VersStG.Motorbezogen.reiheGewichtet`) springt, und ein Hybrid mit 60 g/km und 90 kW zahlt bei Erstzulassung 2026 oder 2028 weniger als bei
  der im Jahr davor (Folge der Reihe in `VersStG.Motorbezogen.abzug_gewichtet_springt`, kein eigener Befund zum Gesetz).
* **Der Höchstbetrag von 80 Euro wird scharf an einer Leistungsgrenze erreicht** (`uebrige_neu_deckel_gdw`, `uebrige_elektro_deckel_gdw`): Bei den übrigen Kraftfahrzeugen bis 3,5 t (Z 3 lit c) gilt der Höchstbetrag genau ab
  135 kW, beim Elektroantrieb (Z 3 lit a, Abzug 16 kW) genau ab 127 kW; darunter liegt die Steuer unter 80 Euro. Das Wohnmobil der Aufbauart „SA“ mit anderem Antrieb vor dem 1. Oktober 2020 (lit b sublit aa) hat keinen Höchstbetrag
  und zahlt bei gleicher Leistung nie weniger als die Fahrzeuge der lit b sublit bb (`wohnmobil_alt_nie_billiger`); Elektrofahrzeuge mit demselben kW-Wert zahlen nie weniger als die der lit c (anderer Antrieb, nach dem 30. September 2020), weil nur 16 statt 24 kW
  abgezogen werden (`uebrige_elektro_nie_billiger_als_neu`).
* **Elektrische Krafträder, beide Fassungen im Vergleich (`krad_elektro_vergleich_gdw`):** Die Fassung ab 1. Jänner 2027 ist für ein Fahrzeug genau dann nicht teurer als die bis 31. Dezember 2026, wenn der
  angesetzte kW-Wert mindestens 80 beträgt (Höchstbetrag 40 Euro) oder der angesetzte Gewichtswert höchstens das Zweieinhalbfache des kW-Werts ist (`2 · kg' ≤ 5 · kw'` mit `kw' = max (kW − 5) 4` und `kg' = max (kg − 225) 10`). Der Satz gilt unter der Lesart von `KfzStG.Steuersatz`, dass die Mindestwerte (4 kW, 10 kg) für die verringerten Werte gelten. Wer
  viel wiegt und wenig leistet, zahlt ab 2027 mehr (`krad_elektro_2027_teurer_beispiel`).
* **Anhänger zahlen bei gleichem Gewicht nie mehr als Zugfahrzeuge (`schwer_anhaenger_nie_teurer`)**, für jedes Gewicht (Höchstbetrag 66 statt 80 Euro).

## Rechtsprechung

Keine; die Sätze sind Rechnung aus dem Wortlaut (siehe `KfzStG.Steuersatz`: im RIS keine Rechtssätze zu § 5 KfzStG 1992). Die Sätze sind rein mathematische Eigenschaften der Modelldefinitionen und keine Aussage, wie ein Gericht
sie auslegen würde.

## Nicht modelliert

* Alles, was `KfzStG.Steuersatz` „Nicht modelliert“ nennt (Ersatzwerte bei fehlender Eintragung außer Z 4, Umrechnung der Leistung, Bestimmung der CO2-Werte, Verordnungsermächtigung des Abs 7).
* Die Sätze über `pkwWltp` und `pkwHybrid` gelten für Fahrzeuge nach dem 30. September 2020 (nur dann gilt lit c); nur `pkw_wltp_jahr_monoton` braucht ein Erstzulassungsjahr ab 2020; ab 2059 setzt das Modell den CO2-Abzug null (Lesart von `VersStG.Motorbezogen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KfzStG.SteuersatzAllaussagen

open VersStG.Motorbezogen
open KfzStG.Steuersatz

/-- Hilfssatz: Der Stufentarif ist in der Menge schwach monoton (wie `VersStG.Motorbezogen`, dort nicht öffentlich). -/
theorem stufen_monoton (s1 s2 k1 k2 k3 : Nat) {a b : Nat} (h : a ≤ b) :
    stufen a s1 s2 k1 k2 k3 ≤ stufen b s1 s2 k1 k2 k3 := by
  unfold stufen
  have h1 : min a s1 ≤ min b s1 := by omega
  have h2 : min (a - s1) s2 ≤ min (b - s1) s2 := by omega
  have h3 : a - s1 - s2 ≤ b - s1 - s2 := by omega
  have := Nat.mul_le_mul_left k1 h1
  have := Nat.mul_le_mul_left k2 h2
  have := Nat.mul_le_mul_left k3 h3
  omega

/-! ## Pkw bis 3,5 Tonnen (Z 2) -/

/-- Beispiel für `stufen_monoton`: dieselben Stufen, 40 und 41 verringerte kW. -/
example : stufen 40 66 20 682 726 825 ≤ stufen 41 66 20 682 726 825 := stufen_monoton 66 20 682 726 825 (by decide)

/-- § 5 Abs 1 Z 2 lit a: Ein rein elektrischer Pkw zahlt mit mehr Leistung und mehr Eigengewicht nie weniger. -/
theorem pkw_elektro_monoton {kw kw' kg kg' : Nat} (h1 : kw ≤ kw') (h2 : kg ≤ kg') :
    pkwElektro kw kg ≤ pkwElektro kw' kg' := by
  unfold pkwElektro
  have a := stufen_monoton 35 25 250 350 450 (a := max (kw - 45) 10) (b := max (kw' - 45) 10) (by omega)
  have b := stufen_monoton 500 700 15 30 45 (a := max (kg - 900) 200) (b := max (kg' - 900) 200) (by omega)
  omega

/-- § 5 Abs 1 Z 2 lit b: Pkw mit anderem Antrieb vor dem 1. Oktober 2020: mehr Leistung kostet nie weniger. -/
theorem pkw_alt_monoton {kw kw' : Nat} (h : kw ≤ kw') : pkwAlt kw ≤ pkwAlt kw' := by
  unfold pkwAlt
  have := stufen_monoton 66 20 682 726 825 (a := kw - 24) (b := kw' - 24) (by omega)
  omega

/-- § 5 Abs 1 Z 2 lit d: ebenso für Pkw ohne CO2-Wert nach Abs 2 Z 2. -/
theorem pkw_ohne_co2_monoton {kw kw' : Nat} (h : kw ≤ kw') : pkwOhneCo2 kw ≤ pkwOhneCo2 kw' := by
  unfold pkwOhneCo2
  have := stufen_monoton 66 20 682 726 825 (a := kw - 24) (b := kw' - 24) (by omega)
  omega

/-- § 5 Abs 1 Z 2 lit c sublit bb: Bei festem Jahr der Erstzulassung kosten mehr Leistung und mehr CO2 nie weniger. -/
theorem pkw_wltp_monoton (jahr : Nat) {kw kw' co2 co2' : Nat} (h1 : kw ≤ kw') (h2 : co2 ≤ co2') :
    pkwWltp jahr kw co2 ≤ pkwWltp jahr kw' co2' := by
  unfold pkwWltp
  omega

/-- § 5 Abs 1 Z 2 lit c sublit aa: ebenso beim extern aufladbaren Hybrid (gewichtetes CO2). -/
theorem pkw_hybrid_monoton (jahr : Nat) {kw kw' co2 co2' : Nat} (h1 : kw ≤ kw') (h2 : co2 ≤ co2') :
    pkwHybrid jahr kw co2 ≤ pkwHybrid jahr kw' co2' := by
  unfold pkwHybrid
  omega

/-- Beispiele zu den Monotoniesätzen: Elektro-Pkw 100 kW/1 800 kg 35,25 Euro, 120 kW/2 000 kg nicht weniger; Pkw alt 70 kW 31,372 Euro, 90 kW mehr; WLTP 2026: 110 kW/133 g/km 62,64 Euro, 120 kW/140 g/km mehr. -/
example :
    pkwElektro 100 1800 = 352500 ∧ pkwElektro 100 1800 ≤ pkwElektro 120 2000 ∧
    pkwAlt 70 = 313720 ∧ pkwAlt 70 ≤ pkwAlt 90 ∧ pkwOhneCo2 70 ≤ pkwOhneCo2 90 ∧
    pkwWltp 2026 110 133 = 626400 ∧ pkwWltp 2026 110 133 ≤ pkwWltp 2026 120 140 ∧
    pkwHybrid 2026 90 30 ≤ pkwHybrid 2026 100 40 := by
  refine ⟨by decide, pkw_elektro_monoton (by decide) (by decide), by decide, pkw_alt_monoton (by decide),
    pkw_ohne_co2_monoton (by decide), by decide, pkw_wltp_monoton 2026 (by decide) (by decide),
    pkw_hybrid_monoton 2026 (by decide) (by decide)⟩

/-- Ein Pkw mit denselben Leistungs- und CO2-Werten, dessen Erstzulassung in ein späteres Jahr (ab 2020) fällt, zahlt nie weniger: die Abzugsbeträge sinken
    (`VersStG.Motorbezogen.abzugKw_formel`, `abzugCo2_formel`). -/
theorem pkw_wltp_jahr_monoton {j j' : Nat} (hj : 2020 ≤ j) (h : j ≤ j') (kw co2 : Nat) :
    pkwWltp j kw co2 ≤ pkwWltp j' kw co2 := by
  unfold pkwWltp
  rw [abzugKw_formel j, abzugKw_formel j', abzugCo2_formel j, abzugCo2_formel j']
  omega

/-- Beim extern aufladbaren Hybrid gilt das **nicht**: Der Abzug vom gewichtet kombinierten CO2-Wert springt (12, 24, 24, 36 g/km für 2025 bis 2028, `VersStG.Motorbezogen.abzug_gewichtet_springt`); ein Hybrid mit
    90 kW und 60 g/km gewichtet zahlt bei Erstzulassung 2026 weniger als bei 2025 und bei 2028 weniger als bei 2027. Rechnung aus der Reihe des Wortlauts, keine Aussage über die Auslegung. -/
theorem pkw_hybrid_jahr_nicht_monoton :
    pkwHybrid 2026 90 60 < pkwHybrid 2025 90 60 ∧ pkwHybrid 2028 90 60 < pkwHybrid 2027 90 60 := by
  decide

/-- Beispiel zu `pkw_wltp_jahr_monoton`: dasselbe Fahrzeug (110 kW, 133 g/km) kostet bei Erstzulassung 2026 626 400 Zehntausendstel Euro je Monat (62,64 Euro), bei Erstzulassung 2027 nicht weniger; ebenso 2020 gegen 2033. -/
example : pkwWltp 2026 110 133 = 626400 ∧ pkwWltp 2026 110 133 ≤ pkwWltp 2027 110 133 ∧
    pkwWltp 2020 110 133 ≤ pkwWltp 2033 110 133 :=
  ⟨by decide, pkw_wltp_jahr_monoton (by decide) (by decide) 110 133, pkw_wltp_jahr_monoton (by decide) (by decide) 110 133⟩

/-! ## Übrige Kraftfahrzeuge bis 3,5 Tonnen (Z 3) -/

/-- Z 3: Die Stufensteuer (ohne Höchstbetrag) ist in der Leistung schwach monoton, für jeden Abzug. -/
theorem uebrige_stufen_monoton (abzug : Nat) {kw kw' : Nat} (h : kw ≤ kw') :
    uebrigeStufen abzug kw ≤ uebrigeStufen abzug kw' := by
  unfold uebrigeStufen
  have := stufen_monoton 66 20 682 726 825 (a := kw - abzug) (b := kw' - abzug) (by omega)
  omega

/-- Z 3, alle vier Fälle: Mehr Leistung bei derselben Fahrzeugart kostet nie weniger, mit und ohne Höchstbetrag. -/
theorem uebrige_monatlich_monoton {kw kw' : Nat} (h : kw ≤ kw') :
    (Steuersatz.Uebrige.elektro kw).monatlich ≤ (Steuersatz.Uebrige.elektro kw').monatlich ∧
    (Steuersatz.Uebrige.wohnmobilAlt kw).monatlich ≤ (Steuersatz.Uebrige.wohnmobilAlt kw').monatlich ∧
    (Steuersatz.Uebrige.alt kw).monatlich ≤ (Steuersatz.Uebrige.alt kw').monatlich ∧
    (Steuersatz.Uebrige.neu kw).monatlich ≤ (Steuersatz.Uebrige.neu kw').monatlich := by
  have h16 := uebrige_stufen_monoton 16 h
  have h24 := uebrige_stufen_monoton 24 h
  simp only [Steuersatz.Uebrige.monatlich]
  omega

/-- Der Höchstbetrag von 80 Euro (800 000 Zehntausendstel Euro) gilt bei Z 3 lit c genau ab 135 kW: bei 134 kW liegt die Steuer darunter. -/
theorem uebrige_neu_deckel_gdw (kw : Nat) : (Steuersatz.Uebrige.neu kw).monatlich = 800000 ↔ 135 ≤ kw := by
  simp only [Steuersatz.Uebrige.monatlich, uebrigeStufen, stufen]
  omega

/-- Ebenso bei Z 3 lit a (rein elektrisch, Abzug 16 kW): der Höchstbetrag gilt genau ab 127 kW. -/
theorem uebrige_elektro_deckel_gdw (kw : Nat) : (Steuersatz.Uebrige.elektro kw).monatlich = 800000 ↔ 127 ≤ kw := by
  simp only [Steuersatz.Uebrige.monatlich, uebrigeStufen, stufen]
  omega

/-- Beispiele zu den Grenzen: 134 kW bei lit c 793 320, 135 kW 800 000; Elektro 126 kW unter, 127 kW 800 000. -/
example : (Steuersatz.Uebrige.neu 134).monatlich = 793320 ∧ (Steuersatz.Uebrige.neu 135).monatlich = 800000 ∧
    (Steuersatz.Uebrige.elektro 126).monatlich < 800000 ∧ (Steuersatz.Uebrige.elektro 127).monatlich = 800000 := by decide

/-- Ohne Höchstbetrag zahlt das Wohnmobil der Aufbauart „SA“ (lit b sublit aa) bei gleicher Leistung nie weniger als ein übriges Fahrzeug nach lit b sublit bb. -/
theorem wohnmobil_alt_nie_billiger (kw : Nat) : (Steuersatz.Uebrige.alt kw).monatlich ≤ (Steuersatz.Uebrige.wohnmobilAlt kw).monatlich := by
  simp only [Steuersatz.Uebrige.monatlich]
  omega

/-- Beispiel: bei 200 kW zahlt das Wohnmobil mehr als die 80 Euro, die lit b sublit bb deckelt. -/
example : (Steuersatz.Uebrige.alt 200).monatlich = 800000 ∧ 800000 < (Steuersatz.Uebrige.wohnmobilAlt 200).monatlich := by decide

/-- Ein rein elektrisches Fahrzeug mit demselben kW-Wert zahlt nie weniger als eines mit Verbrennungsmotor nach dem 30. September 2020 (Abzug 16 statt 24 kW). -/
theorem uebrige_elektro_nie_billiger_als_neu (kw : Nat) : (Steuersatz.Uebrige.neu kw).monatlich ≤ (Steuersatz.Uebrige.elektro kw).monatlich := by
  simp only [Steuersatz.Uebrige.monatlich, uebrigeStufen, stufen]
  omega

/-- Beispiel: bei 100 kW zahlt das elektrische Fahrzeug 580 800, das mit Verbrennungsmotor weniger. -/
example : (Steuersatz.Uebrige.neu 100).monatlich < (Steuersatz.Uebrige.elektro 100).monatlich ∧ (Steuersatz.Uebrige.elektro 100).monatlich = 580800 := by decide

/-! ## Krafträder (Z 1) -/

/-- Z 1 lit a, Fassung bis 2026: mehr Leistung kostet nie weniger. -/
theorem krad_elektro_2026_monoton {kw kw' : Nat} (kg kg' : Nat) (h : kw ≤ kw') :
    kradElektro .bis2026 kw kg ≤ kradElektro .bis2026 kw' kg' := by
  simp only [kradElektro]
  omega

/-- Z 1 lit a, Fassung ab 2027: mehr Leistung und mehr Eigengewicht gemeinsam kosten nie weniger. -/
theorem krad_elektro_monoton {kw kw' kg kg' : Nat} (h1 : kw ≤ kw') (h2 : kg ≤ kg') :
    kradElektro .ab2027 kw kg ≤ kradElektro .ab2027 kw' kg' := by
  simp only [kradElektro]
  omega

/-- Z 1 lit b sublit aa: mehr Hubraum kostet nie weniger. -/
theorem krad_verbrenner_alt_monoton {c c' : Nat} (h : c ≤ c') : kradVerbrennerAlt c ≤ kradVerbrennerAlt c' := by
  simp only [kradVerbrennerAlt]
  omega

/-- Z 1 lit b sublit bb: mehr Hubraum und mehr CO2 gemeinsam kosten nie weniger. -/
theorem krad_verbrenner_neu_monoton {c c' g g' : Nat} (h1 : c ≤ c') (h2 : g ≤ g') :
    kradVerbrennerNeu c g ≤ kradVerbrennerNeu c' g' := by
  simp only [kradVerbrennerNeu]
  omega

/-- Beispiele: elektrisch 25 kW/220 kg gegen 60 kW/300 kg ab 2027 (84 000 gegen 250 000) und bis 2026; 125 cm³ gegen 300 cm³ alt; 125 cm³/80 g/km gegen 300 cm³/90 g/km neu. -/
example : kradElektro .ab2027 25 220 = 84000 ∧ kradElektro .ab2027 25 220 ≤ kradElektro .ab2027 60 300 ∧
    kradElektro .bis2026 25 220 ≤ kradElektro .bis2026 60 300 ∧
    kradVerbrennerAlt 125 ≤ kradVerbrennerAlt 300 ∧ kradVerbrennerNeu 125 80 ≤ kradVerbrennerNeu 300 90 := by
  refine ⟨by decide, krad_elektro_monoton (by decide) (by decide), krad_elektro_2026_monoton _ _ (by decide),
    krad_verbrenner_alt_monoton (by decide), krad_verbrenner_neu_monoton (by decide) (by decide)⟩

/-- Vergleich der beiden Fassungen des § 5 Abs 1 Z 1 lit a (Änderung zum 1. Jänner 2027), unter der Lesart von `KfzStG.Steuersatz`, dass die Mindestwerte für die verringerten Werte gelten: Die neue Fassung ist für ein Fahrzeug genau dann nicht teurer als die alte, wenn der angesetzte
    kW-Wert (`max (kW − 5) 4`) mindestens 80 beträgt (der Höchstbetrag von 40 Euro greift) oder der angesetzte Gewichtswert (`max (kg − 225) 10`) höchstens das Zweieinhalbfache davon ist. -/
theorem krad_elektro_vergleich_gdw (kw kg : Nat) :
    kradElektro .ab2027 kw kg ≤ kradElektro .bis2026 kw kg ↔
      80 ≤ max (kw - 5) 4 ∨ 2 * max (kg - 225) 10 ≤ 5 * max (kw - 5) 4 := by
  simp only [kradElektro]
  omega

/-- Wer viel wiegt und wenig leistet, zahlt ab 2027 mehr: 10 kW und 400 kg 9,00 statt 2,50 Euro (Zehntausendstel: 90 000 gegen 25 000); wer leistet und leicht ist, zahlt weniger: 60 kW und 300 kg
    250 000 statt 275 000. -/
theorem krad_elektro_2027_teurer_beispiel :
    kradElektro .bis2026 10 400 = 25000 ∧ kradElektro .ab2027 10 400 = 90000 ∧
    kradElektro .bis2026 60 300 = 275000 ∧ kradElektro .ab2027 60 300 = 250000 := by decide

/-! ## Schwere Fahrzeuge (Z 4) -/

/-- Z 4: Wegen des niedrigeren Höchstbetrags (66 statt 80 Euro) zahlt ein Anhänger bei gleichem Gewicht nie mehr als ein Zugfahrzeug. -/
theorem schwer_anhaenger_nie_teurer (kg : Nat) : schwerMonat kg true ≤ schwerMonat kg false := by
  unfold schwerMonat
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

/-- Beispiel: bei 20 Tonnen zahlen Anhänger und Zugfahrzeug gleich (380 000, der Höchstbetrag greift noch nicht), bei 40 Tonnen der Anhänger 660 000 (Höchstbetrag 66 Euro), das Zugfahrzeug 760 000. -/
example : schwerMonat 40000 true = 660000 ∧ schwerMonat 40000 false = 760000 ∧ schwerMonat 20000 true = 380000 := by decide

end AustrianLawLean.KfzStG.SteuersatzAllaussagen
