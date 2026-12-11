import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.Grundlagen.Datum

/-!
# Motorbezogene Versicherungssteuer für Krafträder (§ 6 Abs 1 Z 1 VersStG 1953, Fassungen 2026 und 2027, Übergangsregel § 12 Abs 3 Z 36)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (VersStG 1953 § 6, `NOR40268817`) und Fassung vom 2. Jänner 2027 (`NOR40273612`); § 12 (`NOR40280865`); § 4 Abs 3 Z 6 und 7 (`NOR40268815`, abgefragt am 10. Dezember 2026; in der Fassung ab 1. Jänner 2028, `NOR40280862`, gleichlautend). Gesetzesnummer 10003834.
Geld in Tausendstel Euro, wie in `VersStG.Motorbezogen` (die Pkw dort, die Krafträder hier).

Zitate:
* **§ 6 Abs 1 Z 1 lit a VersStG, Fassung bis 31. Dezember 2026** (`NOR40268817`): „1. für Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e mit a) rein elektrischem Antrieb 0,50 Euro je Kilowatt der um 5 Kilowatt verringerten Leistung des Elektromotors in Kilowatt; es sind aber mindestens 4 Kilowatt anzusetzen;“
* **§ 6 Abs 1 Z 1 lit a VersStG, Fassung ab 1. Jänner 2027** (`NOR40273612`): „1. für Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e mit a) rein elektrischem Antrieb 0,40 Euro je Kilowatt der um 5 Kilowatt verringerten Leistung des Elektromotors in Kilowatt sowie 0,04 Euro je Kilogramm des um 225 Kilogramm verringerten Eigengewichts in Kilogramm; es sind aber mindestens 4 Kilowatt und mindestens 10 Kilogramm anzusetzen, höchstens aber 40 Euro;“
* **§ 6 Abs 1 Z 1 lit b VersStG** (beide Fassungen gleich): „b) anderem Antrieb, die aa) vor dem 1. Oktober 2020 erstmalig zugelassen wurden, 0,025 Euro je Kubikzentimeter des Hubraums in Kubikzentimetern; bb) nach dem 30. September 2020 erstmalig zugelassen werden, 0,014 Euro je Kubikzentimeter des um 52 Kubikzentimeter verringerten Hubraums sowie 0,20 Euro je Gramm des um 52 verringerten Wertes der CO 2 -Emissionen in Gramm pro Kilometer gemäß Abs. 2 Z 1; es sind aber mindestens 10 Gramm pro Kilometer anzusetzen;“
* **§ 6 Abs 3 VersStG** (Zahlweise): „Die motorbezogene Versicherungssteuer für Kraftfahrzeuge gemäß Abs. 1 Z 1 lit. b sublit. aa, Abs. 1 Z 2 lit. b, Abs. 1 Z 3 lit. b sublit. aa und bb erhöht sich, wenn das Versicherungsentgelt 1. halbjährlich zu entrichten ist, um 6%, 2. vierteljährlich zu entrichten ist, um 8%, 3. monatlich zu entrichten ist, um 10%.“
* **§ 6 Abs 10 VersStG, Fassung ab 1. Jänner 2027** (fehlende Eintragung): „Fehlt eine entsprechende Eintragung, ist bei Kraftfahrzeugen gemäß Abs. 1 1. Z 1 lit. a eine Leistung des Elektromotors von 10 Kilowatt oder ein Eigengewicht von 200 Kilogramm,“
* **§ 6 Abs 10 Satz 4 Z 2 und 3 VersStG** (fehlende Eintragung, Fassung `NOR40268817`; § 12 Abs 3 Z 36 ändert ab 2027 nur Abs 10 Z 1): „2. Z 1 lit. b sublit. aa ein Hubraum von 350 Kubikzentimeter, 3. Z 1 lit. b sublit. bb ein Hubraum von 350 Kubikzentimeter oder ein CO 2 -Ausstoß von 85 Gramm pro Kilometer,“
* **§ 4 Abs 3 Z 6 und 7 VersStG** (`NOR40268815`): „6. Elektrisch angetriebene Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Leistung des Elektromotors in Kilowatt 4 Kilowatt nicht übersteigt; 7. Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Hubraum 100 Kubikzentimeter nicht übersteigt;“
* **§ 12 Abs 3 Z 36 VersStG** (Übergang): „§ 6 Abs. 1 Z 1 lit. a und Abs. 10 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025 tritt mit 1. Jänner 2027 in Kraft und ist erstmalig auf nach dem 31. Dezember 2026 abgeschlossene Versicherungsverhältnisse anzuwenden. Auf vor dem 1. Jänner 2027 abgeschlossene Versicherungsverhältnisse ist § 6 Abs. 1 Z 1 lit. a in der Fassung BGBl. I Nr. 7/2025 weiterhin anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VersStG 1953 §6" --gericht Vwgh`. Zur motorbezogenen Versicherungssteuer gibt es Erkenntnisse zum Steuerschuldner (siehe `VersStG.Steuerschuld`); zu den Tarifen der Krafträder keines (am 10. Dezember 2026 erneut abgefragt, dieselben 11 Treffer).

## Befunde

* **Welche Fassung gilt, hängt vom Tag des Vertragsabschlusses ab (`fassung_nach_abschluss`), nicht vom Tag der Zahlung:** Ein Elektro-Kraftrad-Vertrag vom 31. Dezember 2026 zahlt nach der Fassung 2026 (Lesart 6: ohne Neuabschluss)
  (0,50 Euro je Kilowatt), einer vom 1. Jänner 2027 nach der Fassung 2027 (zusätzlich Gewichtsanteil, Deckel 40 Euro). Das KfzStG kennt keine solche Übergangsregel: die Kraftfahrzeugsteuer für Krafträder gilt ab 1. Jänner 2027 für alle, die sie überhaupt trifft (ein Kraftrad mit Haftpflichtversicherung zahlt nur die motorbezogene Versicherungssteuer; die Kraftfahrzeugsteuer trifft es ohne diese Versicherung, bei ausländischer Zulassung oder widerrechtlicher Verwendung; `KfzStG.Berechnung`, `krad_versst_kfzst_verhaeltnis`).
* **Der Deckel 40 Euro und der Mindestwert von 10 Kilogramm gelten nur ab 2027 (`krad_elektro_neu_deckel`, `krad_elektro_neu_mindestens`; die Untergrenze von 2,00 Euro unter Lesart 4):** Bis 2026 gibt es keinen Deckel (`krad_elektro_alt_ohne_deckel`); der Mindestwert von 4 Kilowatt gilt in beiden Fassungen.
* **Ein Kraftrad mit Verbrennungsmotor zahlt je nach Erstzulassung verschieden (`krad_verbrenner_alt_neu`):** vor dem 1. Oktober 2020 0,025 Euro je Kubikzentimeter, danach 0,014 Euro je Kubikzentimeter über 52 plus 0,20 Euro je Gramm CO2 über 52 (mindestens 10 Gramm).
* **Der Zuschlag für unterjährige Zahlung trifft nur Krafträder, die vor dem 1. Oktober 2020 erstmals zugelassen wurden (`krad_zuschlag`),** nicht die neueren und nicht die elektrischen.

* **Die Fassung 2027 ist nicht für alle günstiger (`krad_fassungsvergleich`, `krad_fassungen_beide_richtungen`):** Für alle Werte bewiesen: Die neue Fassung ist genau dann nicht teurer, wenn die alte Steuer schon 40 Euro erreicht oder das Zweifache der angesetzten Kilogramm (über 225) höchstens das Fünffache der angesetzten Kilowatt (über 5) ist. Ein schweres Kraftrad mit kleinem Motor (10 kW, 400 kg) zahlt ab 2027 9,00 statt 2,50 Euro im Monat, ein starkes (200 kW) 40 statt 97,50 Euro.
* **Der Höchstbetrag 2027 genau (`krad_elektro_neu_deckel_genau`):** 40 Euro sind erreicht, wenn zehnmal die angesetzten Kilowatt plus die angesetzten Kilogramm mindestens 1 000 ergeben.
* **Sockel bis 9 kW (`krad_elektro_alt_sockel`, `krad_elektro_alt_ueber_sockel`; hängt an Lesart 4):** Nach der Fassung 2026 zahlen alle elektrischen Krafträder von 5 bis 9 kW 2,00 Euro; erst ab 10 kW mehr.
* **Nach der Ausnahme ein Sprung (`krad_elektro_ausnahme_sprung`, `krad_verbrenner_ausnahme_sprung`; beim Elektroantrieb unter den Lesarten 4 und 5, beim Verbrennungsmotor nach dem 30. September 2020 unter Lesart 4):** Bis 4 kW bzw. 100 cm³ ist ein Kraftrad nach § 4 Abs 3 Z 6 und 7 ausgenommen; mit 5 kW zahlt es in beiden Fassungen mindestens 2,00 Euro im Monat, mit 101 cm³ mindestens 2,525 Euro. Es gibt keinen gleitenden Übergang.
* **Mehr kostet nie weniger (`krad_elektro_neu_monoton`, `krad_verbrenner_neu_monoton`).**

**Annahmen und Lesarten:** (1) § 6 Abs 10 ab 2027 „eine Leistung des Elektromotors von 10 Kilowatt oder ein Eigengewicht von 200 Kilogramm“: das Modell liest „oder“ so, dass bei fehlender Leistung 10 Kilowatt und bei fehlendem Gewicht 200 Kilogramm anzusetzen sind (jede Eingabe `Option`; `none` ist die fehlende Eintragung). Für die Fassung bis 2026 gilt nur die Leistung. (2) Fehlen bei Krafträdern mit anderem Antrieb Hubraum oder CO2-Wert, setzt das Modell nach § 6 Abs 10 Satz 4 Z 2 und 3 350 Kubikzentimeter bzw. 85 Gramm an, jeden fehlenden Wert für sich (`verbrennerNeuKradMitEintragung`; Lesart wie (1)); die Hauptfunktionen setzen die Werte als vorhanden voraus. (3) Die Rundung auf Cent ist nicht geregelt; `Motorbezogen.inCent` (kaufmännisch). (4) Der Zusatz, dass mindestens 4 Kilowatt (und 10 Kilogramm, 10 Gramm pro Kilometer) anzusetzen sind, gilt wie in `VersStG.Motorbezogen` als Untergrenze des verringerten Wertes (Lesart; Rechtsprechung: keine). (5) § 4 Abs 3 Z 7 („deren Hubraum 100 Kubikzentimeter nicht übersteigt“) wendet das Modell nur auf Krafträder mit anderem als elektrischem Antrieb an (`Motorbezogen.kraftradAusgenommen`); für elektrische gilt allein Z 6 (bis 4 Kilowatt). Der Wortlaut von Z 7 nennt keinen Antrieb; ein elektrisches Kraftrad hat keinen Hubraum. Läse man Z 7 auch für sie, wäre jedes elektrische Kraftrad ausgenommen und Z 6 ohne Wirkung; darum diese Lesart (Rechtsprechung: keine gefunden). (6) Maßgeblich für die Fassung ist der Tag, an dem das Versicherungsverhältnis abgeschlossen wurde (§ 12 Abs 3 Z 36). Ob die stillschweigende Verlängerung eines Vertrags nach dem 31. Dezember 2026 ein neu „abgeschlossenes“ Versicherungsverhältnis ist, sagt der Wortlaut nicht; das Modell kennt nur den einen Abschlusstag (Lesart).

**Definitionssätze (ausgewiesen):** `fassung_nach_abschluss`, `krad_elektro_neu_deckel`, `krad_elektro_alt_ohne_deckel`, `elektro_vertragstag`, `krad_verbrenner_alt_neu`, `krad_zuschlag` sowie die Grenzbeispiele `krad_elektro_alt_sockel_grenze`, `krad_elektro_neu_deckel_grenze` und `krad_verbrenner_neu_co2_grenze` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* Die Zahlungsmodalitäten, der Versicherungsschein (Abs 7), die Berichtigung (Abs 8), Zeiträume unter einem Monat (Abs 5, siehe `Motorbezogen.anteilig`), Wechselkennzeichen für Krafträder (Abs 6, siehe `Motorbezogen.wechselkennzeichen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersStG.Kraftraeder

open Grundlagen
open Motorbezogen

/-- Die beiden Fassungen von § 6 Abs 1 Z 1 lit a (elektrische Krafträder). -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- § 12 Abs 3 Z 36: Die Fassung bestimmt der Tag des Abschlusses des Versicherungsverhältnisses: vor dem 1. Jänner 2027 die alte, sonst die neue. -/
def fassungFuerVertrag (abschluss : Datum) : Fassung :=
  if Datum.lt abschluss ⟨2027, 1, 1⟩ then .bis2026 else .ab2027

/-- Fassung bis 2026: 0,50 Euro je Kilowatt über 5, mindestens 4 Kilowatt angesetzt (Tausendstel Euro). -/
def elektroAlt (kw : Nat) : Nat := 500 * max (kw - 5) 4

/-- Fassung ab 2027: 0,40 Euro je Kilowatt der um 5 verringerten Leistung (mindestens 4) und 0,04 Euro je Kilogramm des um 225 verringerten Eigengewichts (mindestens 10), höchstens 40 Euro. -/
def elektroNeu (kw kg : Nat) : Nat := min 40000 (400 * max (kw - 5) 4 + 40 * max (kg - 225) 10)

/-- Mit fehlender Eintragung (`none`): ab 2027 Leistung 10 Kilowatt, Eigengewicht 200 Kilogramm (§ 6 Abs 10; Lesart 1). -/
def elektroNeuMitEintragung (kw kg : Option Nat) : Nat := elektroNeu (kw.getD 10) (kg.getD 200)

/-- Die motorbezogene Versicherungssteuer eines elektrischen Kraftrads je Monat, nach der für den Vertrag maßgebenden Fassung (die Eingaben: Abschlusstag, Leistung, Eigengewicht). -/
def elektro (abschluss : Datum) (kw kg : Nat) : Nat :=
  match fassungFuerVertrag abschluss with
  | .bis2026 => elektroAlt kw
  | .ab2027 => elektroNeu kw kg

/-- Kraftrad mit Verbrennungsmotor, vor dem 1. Oktober 2020 erstmals zugelassen: 0,025 Euro je Kubikzentimeter. -/
def verbrennerAltKrad (ccm : Nat) : Nat := 25 * ccm

/-- Kraftrad mit Verbrennungsmotor, nach dem 30. September 2020 erstmals zugelassen: 0,014 Euro je Kubikzentimeter über 52 und 0,20 Euro je Gramm CO2 über 52, mindestens 10 Gramm angesetzt. -/
def verbrennerNeuKrad (ccm co2 : Nat) : Nat := 14 * (ccm - 52) + 200 * max (co2 - 52) 10

/-- § 6 Abs 3: Zuschlag der Zahlweise nur für Krafträder vor dem 1. Oktober 2020 (sublit aa); sonst keiner. -/
def kradMitZuschlag (erstzulassungVor2020Okt : Bool) (z : Zahlweise) (monatlich : Nat) : Nat :=
  if erstzulassungVor2020Okt then monatlich * (100 + z.zuschlag) / 100 else monatlich

/-! ## Sätze -/

/-- Befund: Die Fassung folgt dem Abschlusstag: 31. Dezember 2026 alt, 1. Jänner 2027 neu. -/
theorem fassung_nach_abschluss :
    fassungFuerVertrag ⟨2026, 12, 31⟩ = .bis2026 ∧ fassungFuerVertrag ⟨2027, 1, 1⟩ = .ab2027 ∧
    fassungFuerVertrag ⟨2025, 6, 15⟩ = .bis2026 ∧ fassungFuerVertrag ⟨2030, 3, 1⟩ = .ab2027 := by
  decide

/-- Befund: Ab 2027 ist die Steuer für das elektrische Kraftrad höchstens 40 Euro. -/
theorem krad_elektro_neu_deckel (kw kg : Nat) : elektroNeu kw kg ≤ 40000 := Nat.min_le_left _ _

/-- Befund: Auch die kleinste Eingabe zahlt: mindestens 4 Kilowatt und 10 Kilogramm angesetzt (1,60 plus 0,40 Euro; Lesart 4: die Mindestwerte gelten für die verringerten Werte). -/
theorem krad_elektro_neu_mindestens (kw kg : Nat) : 2000 ≤ elektroNeu kw kg := by
  unfold elektroNeu
  have h1 : 4 ≤ max (kw - 5) 4 := Nat.le_max_right _ _
  have h2 : 10 ≤ max (kg - 225) 10 := Nat.le_max_right _ _
  apply Nat.le_min.2 ⟨by omega, by omega⟩

/-- Befund: Bis 2026 gibt es keinen Deckel: 500 Kilowatt ergeben 247,50 Euro im Monat. -/
theorem krad_elektro_alt_ohne_deckel : elektroAlt 500 = 247500 ∧ 40000 < elektroAlt 500 := by decide

/-- Befund: Elektrokraftrad, Vertrag vom 31. Dezember 2026 (alt) gegen 1. Jänner 2027 (neu), 20 kW, 180 kg: alt 7,50 Euro, neu 6,00 plus 0,40 Euro (Gewicht unter 225: auf 10 Kilogramm angesetzt) = 6,40 Euro. -/
theorem elektro_vertragstag :
    elektro ⟨2026, 12, 31⟩ 20 180 = 7500 ∧ elektro ⟨2027, 1, 1⟩ 20 180 = 6400 := by decide

/-- Befund: Krafträder mit Verbrennungsmotor: 300 Kubikzentimeter, vor Oktober 2020: 7,50 Euro; danach mit 100 Gramm CO2: 0,014 mal 248 gleich 3,472 plus 0,20 mal 48 gleich 9,60 Euro, zusammen 13,072 Euro. -/
theorem krad_verbrenner_alt_neu :
    verbrennerAltKrad 300 = 7500 ∧ verbrennerNeuKrad 300 100 = 13072 := by decide

/-- Befund: Der Zuschlag der Zahlweise trifft nur die Krafträder vor Oktober 2020: bei monatlicher Zahlung 10 % mehr, sonst gleich. -/
theorem krad_zuschlag :
    kradMitZuschlag true .monatlich 7500 = 8250 ∧ kradMitZuschlag false .monatlich 13072 = 13072 ∧
    kradMitZuschlag true .jaehrlich 7500 = 7500 := by decide

/-- Beispiel: ohne Eintragung ab 2027: 10 kW und 200 kg (10 Kilogramm angesetzt, weil 200 unter 225): 0,40 mal 5 gleich 2,00 plus 0,04 mal 10 gleich 0,40 Euro; mit Eintragung 30 kW, 300 kg. -/
example : elektroNeuMitEintragung none none = 2400 ∧ elektroNeuMitEintragung (some 30) (some 300) = 10000 + 3000 := by decide

/-! ## Grenzen, Monotonie und der Vergleich der Fassungen -/

/-- Befund: Nach der Fassung bis 2026 zahlen alle elektrischen Krafträder von 5 bis 9 kW gleich viel,
    2,00 Euro im Monat (der Mindestwert von 4 kW über 5 kW greift); erst ab 10 kW zahlt man mehr. -/
theorem krad_elektro_alt_sockel (kw : Nat) (h : kw ≤ 9) : elektroAlt kw = 2000 := by
  unfold elektroAlt
  omega

/-- Befund (zweite Hälfte): Ab 10 kW zahlt man nach der Fassung bis 2026 mehr als 2,00 Euro, für alle
    Werte. -/
theorem krad_elektro_alt_ueber_sockel (kw : Nat) (h : 10 ≤ kw) : 2000 < elektroAlt kw := by
  unfold elektroAlt
  omega

/-- Die Grenze beidseitig: 9 kW 2,00 Euro, 10 kW 2,50 Euro. -/
theorem krad_elektro_alt_sockel_grenze : elektroAlt 9 = 2000 ∧ elektroAlt 10 = 2500 := by decide

/-- Befund: Wann ab 2027 der Höchstbetrag von 40 Euro erreicht ist, für alle Werte: genau dann, wenn
    zehnmal die angesetzten Kilowatt plus die angesetzten Kilogramm mindestens 1 000 ergeben
    (0,40 Euro je kW sind so viel wie 10 kg zu 0,04 Euro). -/
theorem krad_elektro_neu_deckel_genau (kw kg : Nat) :
    elektroNeu kw kg = 40000 ↔ 1000 ≤ 10 * max (kw - 5) 4 + max (kg - 225) 10 := by
  unfold elektroNeu
  omega

/-- Die Grenze des Höchstbetrags beidseitig, bei 235 kg (10 kg angesetzt): 103 kW 39,60 Euro, 104 kW
    genau 40 Euro (ohne Deckel), 105 kW rechnerisch 40,40, gedeckelt 40 Euro. -/
theorem krad_elektro_neu_deckel_grenze :
    elektroNeu 103 235 = 39600 ∧ elektroNeu 104 235 = 40000 ∧ elektroNeu 105 235 = 40000 ∧
    400 * (105 - 5) + 40 * 10 = 40400 := by decide

/-- Befund: Die Fassung 2027 ist für ein elektrisches Kraftrad genau dann nicht teurer als die
    Fassung 2026, wenn entweder die alte Steuer schon 40 Euro erreicht oder das Zweifache der
    angesetzten Kilogramm höchstens das Fünffache der angesetzten Kilowatt ist (0,10 Euro je kW
    weniger gegen 0,04 Euro je kg mehr). Für alle Werte. -/
theorem krad_fassungsvergleich (kw kg : Nat) :
    elektroNeu kw kg ≤ elektroAlt kw ↔
      40000 ≤ elektroAlt kw ∨ 2 * max (kg - 225) 10 ≤ 5 * max (kw - 5) 4 := by
  unfold elektroNeu elektroAlt
  omega

/-- Befund: Die neue Fassung ist nicht für alle günstiger. Ein schweres Kraftrad mit kleinem Motor
    (10 kW, 400 kg) zahlt statt 2,50 Euro nun 2,00 plus 7,00 = 9,00 Euro, mehr als das Dreieinhalbfache;
    ein leichtes mit 20 kW und 180 kg statt 7,50 nur 6,40 Euro; ein starkes (200 kW, 250 kg) statt
    97,50 nur 40 Euro. -/
theorem krad_fassungen_beide_richtungen :
    elektroAlt 10 = 2500 ∧ elektroNeu 10 400 = 9000 ∧
    elektroAlt 20 = 7500 ∧ elektroNeu 20 180 = 6400 ∧
    elektroAlt 200 = 97500 ∧ elektroNeu 200 250 = 40000 := by decide

/-- Befund: Mehr Leistung oder mehr Gewicht kosten nach der Fassung 2027 nie weniger. -/
theorem krad_elektro_neu_monoton {kw kw' kg kg' : Nat} (h1 : kw ≤ kw') (h2 : kg ≤ kg') :
    elektroNeu kw kg ≤ elektroNeu kw' kg' := by
  unfold elektroNeu
  omega

/-- Befund: Ebenso beim Verbrennungsmotor nach dem 30. September 2020: mehr Hubraum oder mehr CO2
    kosten nie weniger. -/
theorem krad_verbrenner_neu_monoton {c c' g g' : Nat} (h1 : c ≤ c') (h2 : g ≤ g') :
    verbrennerNeuKrad c g ≤ verbrennerNeuKrad c' g' := by
  unfold verbrennerNeuKrad
  omega

/-- Beispiele zu `krad_elektro_neu_monoton` und `krad_verbrenner_neu_monoton` (Fassung 2027 bzw. nach dem
    30. September 2020): 20 kW und 180 kg 6,40 Euro, 30 kW und 300 kg 13,00 Euro; 125 cm³ und 80 g/km
    6,622 Euro, 125 cm³ und 90 g/km 8,622 Euro, 300 cm³ und 90 g/km 11,072 Euro. -/
example : elektroNeu 20 180 ≤ elektroNeu 30 300 ∧ elektroNeu 20 180 = 6400 ∧ elektroNeu 30 300 = 13000 ∧
    verbrennerNeuKrad 125 80 ≤ verbrennerNeuKrad 300 90 ∧ verbrennerNeuKrad 125 80 = 6622 ∧
    verbrennerNeuKrad 125 90 = 8622 ∧ verbrennerNeuKrad 300 90 = 11072 :=
  ⟨krad_elektro_neu_monoton (by decide) (by decide), by decide, by decide,
    krad_verbrenner_neu_monoton (by decide) (by decide), by decide, by decide, by decide⟩

/-- Die Untergrenze von 10 g/km beidseitig (Lesart 4): bis 62 g/km zahlt man für das CO2 2,00 Euro, ab 63 g/km
    mehr (bei 52 cm³ Hubraum ist der Hubraumteil null). -/
theorem krad_verbrenner_neu_co2_grenze :
    verbrennerNeuKrad 52 62 = 2000 ∧ verbrennerNeuKrad 52 63 = 2200 := by decide

/-! ## Ausnahme bis 4 kW bzw. 100 cm³ (§ 4 Abs 3 Z 6 und 7) und der Sprung danach -/

/-- Die Steuer eines elektrischen Kraftrads samt Ausnahme nach § 4 Abs 3 Z 6 (bis 4 kW keine Steuer),
    sonst nach der für den Vertrag maßgebenden Fassung. -/
def elektroMitAusnahme (abschluss : Datum) (kw kg : Nat) : Nat :=
  if kraftradAusgenommen true kw 0 then 0 else elektro abschluss kw kg

/-- Die Steuer eines Kraftrads mit anderem Antrieb samt Ausnahme nach § 4 Abs 3 Z 7 (bis 100 cm³
    keine Steuer), sonst nach Z 1 lit b sublit aa (vor dem 1. Oktober 2020 erstmals zugelassen) oder
    sublit bb (danach), vor dem Zuschlag nach Abs 3. -/
def verbrennerMitAusnahme (vorOkt2020 : Bool) (ccm co2 : Nat) : Nat :=
  if kraftradAusgenommen false 0 ccm then 0
  else if vorOkt2020 then verbrennerAltKrad ccm else verbrennerNeuKrad ccm co2

/-- Befund: Die Ausnahme endet mit einem Sprung, in beiden Fassungen und für jedes Gewicht: 4 kW zahlen
    nichts, 5 kW mindestens 2,00 Euro im Monat (Mindestwert 4 kW zu 0,50 bzw. 0,40 Euro, ab 2027 dazu
    mindestens 10 kg zu 0,04 Euro). Unter Lesart 4 und Lesart 5 (Z 7 nur für Krafträder ohne
    Elektroantrieb). -/
theorem krad_elektro_ausnahme_sprung (abschluss : Datum) (kg : Nat) :
    elektroMitAusnahme abschluss 4 kg = 0 ∧ 2000 ≤ elektroMitAusnahme abschluss 5 kg := by
  refine ⟨by simp [elektroMitAusnahme, kraftradAusgenommen], ?_⟩
  have hn := krad_elektro_neu_mindestens 5 kg
  unfold elektroMitAusnahme elektro
  cases fassungFuerVertrag abschluss with
  | bis2026 => simp [kraftradAusgenommen, elektroAlt]
  | ab2027 => simpa [kraftradAusgenommen] using hn

/-- Befund: Ebenso beim Verbrennungsmotor, für jeden CO2-Wert und beide Zulassungszeiträume: 100 cm³
    zahlen nichts, 101 cm³ mindestens 2,525 Euro (vor Oktober 2020: 101 mal 0,025 Euro; danach 49
    mal 0,014 plus mindestens 10 g/km zu 0,20 Euro, also mindestens 2,686 Euro). -/
theorem krad_verbrenner_ausnahme_sprung (vorOkt2020 : Bool) (co2 : Nat) :
    verbrennerMitAusnahme vorOkt2020 100 co2 = 0 ∧ 2525 ≤ verbrennerMitAusnahme vorOkt2020 101 co2 := by
  refine ⟨by cases vorOkt2020 <;> simp [verbrennerMitAusnahme, kraftradAusgenommen], ?_⟩
  cases vorOkt2020
  · simp only [verbrennerMitAusnahme, verbrennerNeuKrad, kraftradAusgenommen]
    simp
    omega
  · simp [verbrennerMitAusnahme, kraftradAusgenommen, verbrennerAltKrad]

/-- Nicht-Leerheit: Ein Vertrag vom 1. Jänner 2027 für 5 kW und 300 kg: 1,60 plus 0,04 mal 75 = 3,00,
    zusammen 4,60 Euro; derselbe vom 31. Dezember 2026: 2,00 Euro. -/
example : elektroMitAusnahme ⟨2027, 1, 1⟩ 5 300 = 4600 ∧ elektroMitAusnahme ⟨2026, 12, 31⟩ 5 300 = 2000 ∧
    verbrennerMitAusnahme false 101 60 = 686 + 2000 := by decide

/-- Abs 10 Satz 4 Z 2 und 3: Fehlt beim Kraftrad mit anderem Antrieb die Eintragung, gelten 350 cm³
    bzw. 85 g/km (`none` ist die fehlende Eintragung; „oder“ wie in Lesart 1 gelesen). -/
def verbrennerAltKradMitEintragung (ccm : Option Nat) : Nat := verbrennerAltKrad (ccm.getD 350)

/-- Abs 10 Satz 4 Z 3: sublit bb mit 350 cm³ bzw. 85 g/km. -/
def verbrennerNeuKradMitEintragung (ccm co2 : Option Nat) : Nat :=
  verbrennerNeuKrad (ccm.getD 350) (co2.getD 85)

/-- Beispiele: ohne Eintragung vor Oktober 2020 350 mal 0,025 = 8,75 Euro; danach 298 mal 0,014 =
    4,172 plus 33 mal 0,20 = 6,60, zusammen 10,772 Euro. -/
example : verbrennerAltKradMitEintragung none = 8750 ∧ verbrennerNeuKradMitEintragung none none = 10772 ∧
    verbrennerNeuKradMitEintragung (some 125) none = 14 * 73 + 6600 := by decide

end AustrianLawLean.VersStG.Kraftraeder
