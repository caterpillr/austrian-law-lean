import AustrianLawLean.VersStG.Motorbezogen
import AustrianLawLean.Grundlagen.Datum

/-!
# Motorbezogene Versicherungssteuer für Krafträder (§ 6 Abs 1 Z 1 VersStG 1953, Fassungen 2026 und 2027, Übergangsregel § 12 Abs 3 Z 36)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (VersStG 1953 § 6, `NOR40268817`) und Fassung vom 2. Jänner 2027 (`NOR40273612`); § 12 (`NOR40280865`). Gesetzesnummer 10003834.
Geld in Tausendstel Euro, wie in `VersStG.Motorbezogen` (die Pkw dort, die Krafträder hier).

Zitate:
* **§ 6 Abs 1 Z 1 lit a VersStG, Fassung bis 31. Dezember 2026** (`NOR40268817`): „1. für Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e mit a) rein elektrischem Antrieb 0,50 Euro je Kilowatt der um 5 Kilowatt verringerten Leistung des Elektromotors in Kilowatt; es sind aber mindestens 4 Kilowatt anzusetzen;“
* **§ 6 Abs 1 Z 1 lit a VersStG, Fassung ab 1. Jänner 2027** (`NOR40273612`): „1. für Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e mit a) rein elektrischem Antrieb 0,40 Euro je Kilowatt der um 5 Kilowatt verringerten Leistung des Elektromotors in Kilowatt sowie 0,04 Euro je Kilogramm des um 225 Kilogramm verringerten Eigengewichts in Kilogramm; es sind aber mindestens 4 Kilowatt und mindestens 10 Kilogramm anzusetzen, höchstens aber 40 Euro;“
* **§ 6 Abs 1 Z 1 lit b VersStG** (beide Fassungen gleich): „b) anderem Antrieb, die aa) vor dem 1. Oktober 2020 erstmalig zugelassen wurden, 0,025 Euro je Kubikzentimeter des Hubraums in Kubikzentimetern; bb) nach dem 30. September 2020 erstmalig zugelassen werden, 0,014 Euro je Kubikzentimeter des um 52 Kubikzentimeter verringerten Hubraums sowie 0,20 Euro je Gramm des um 52 verringerten Wertes der CO 2 -Emissionen in Gramm pro Kilometer gemäß Abs. 2 Z 1; es sind aber mindestens 10 Gramm pro Kilometer anzusetzen;“
* **§ 6 Abs 3 VersStG** (Zahlweise): „Die motorbezogene Versicherungssteuer für Kraftfahrzeuge gemäß Abs. 1 Z 1 lit. b sublit. aa, Abs. 1 Z 2 lit. b, Abs. 1 Z 3 lit. b sublit. aa und bb erhöht sich, wenn das Versicherungsentgelt 1. halbjährlich zu entrichten ist, um 6%, 2. vierteljährlich zu entrichten ist, um 8%, 3. monatlich zu entrichten ist, um 10%.“
* **§ 6 Abs 10 VersStG, Fassung ab 1. Jänner 2027** (fehlende Eintragung): „Fehlt eine entsprechende Eintragung, ist bei Kraftfahrzeugen gemäß Abs. 1 1. Z 1 lit. a eine Leistung des Elektromotors von 10 Kilowatt oder ein Eigengewicht von 200 Kilogramm,“
* **§ 12 Abs 3 Z 36 VersStG** (Übergang): „§ 6 Abs. 1 Z 1 lit. a und Abs. 10 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025 tritt mit 1. Jänner 2027 in Kraft und ist erstmalig auf nach dem 31. Dezember 2026 abgeschlossene Versicherungsverhältnisse anzuwenden. Auf vor dem 1. Jänner 2027 abgeschlossene Versicherungsverhältnisse ist § 6 Abs. 1 Z 1 lit. a in der Fassung BGBl. I Nr. 7/2025 weiterhin anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VersStG 1953 §6" --gericht Vwgh`. Zur motorbezogenen Versicherungssteuer gibt es Erkenntnisse zum Steuerschuldner (siehe `VersStG.Steuerschuld`); zu den Tarifen der Krafträder keines.

## Befunde

* **Welche Fassung gilt, hängt vom Tag des Vertragsabschlusses ab (`fassung_nach_abschluss`), nicht vom Tag der Zahlung:** Ein Elektro-Kraftrad-Vertrag vom 31. Dezember 2026 zahlt bis zum Ende des Vertrags nach der Fassung 2026
  (0,50 Euro je Kilowatt), einer vom 1. Jänner 2027 nach der Fassung 2027 (zusätzlich Gewichtsanteil, Deckel 40 Euro). Das KfzStG kennt keine solche Übergangsregel: die Kraftfahrzeugsteuer für Krafträder gilt ab 1. Jänner 2027 für alle, die sie überhaupt trifft (ein Kraftrad mit Haftpflichtversicherung zahlt nur die motorbezogene Versicherungssteuer; die Kraftfahrzeugsteuer trifft es ohne diese Versicherung, bei ausländischer Zulassung oder widerrechtlicher Verwendung; `KfzStG.Berechnung`, `krad_versst_kfzst_verhaeltnis`).
* **Der Deckel 40 Euro und die Mindestwerte gelten nur ab 2027 (`krad_elektro_neu_deckel`, `krad_elektro_neu_mindestens`):** Bis 2026 gibt es keinen Deckel (`krad_elektro_alt_ohne_deckel`).
* **Ein Kraftrad mit Verbrennungsmotor zahlt je nach Erstzulassung verschieden (`krad_verbrenner_alt_neu`):** vor dem 1. Oktober 2020 0,025 Euro je Kubikzentimeter, danach 0,014 Euro je Kubikzentimeter über 52 plus 0,20 Euro je Gramm CO2 über 52 (mindestens 10 Gramm).
* **Der Zuschlag für unterjährige Zahlung trifft nur Krafträder, die vor dem 1. Oktober 2020 erstmals zugelassen wurden (`krad_zuschlag`),** nicht die neueren und nicht die elektrischen.

**Annahmen und Lesarten:** (1) § 6 Abs 10 ab 2027 „eine Leistung des Elektromotors von 10 Kilowatt oder ein Eigengewicht von 200 Kilogramm“: das Modell liest „oder“ so, dass bei fehlender Leistung 10 Kilowatt und bei fehlendem Gewicht 200 Kilogramm anzusetzen sind (jede Eingabe `Option`; `none` ist die fehlende Eintragung). Für die Fassung bis 2026 gilt nur die Leistung. (2) Der CO2-Wert eines Kraftrads nach 30. September 2020 wird als vorhanden vorausgesetzt (WMTC); eine Ersatzregel für den fehlenden Wert enthält § 6 Abs 10 Z 3 (350 Kubikzentimeter oder 85 Gramm), die hier nicht abgebildet ist. (3) Die Rundung auf Cent ist nicht geregelt; `Motorbezogen.inCent` (kaufmännisch). (4) Der Zusatz, dass mindestens 4 Kilowatt (und 10 Kilogramm, 10 Gramm pro Kilometer) anzusetzen sind, gilt wie in `VersStG.Motorbezogen` als Untergrenze des verringerten Wertes (Lesart; Rechtsprechung: keine).

**Definitionssätze (ausgewiesen):** `fassung_nach_abschluss`, `krad_elektro_neu_deckel`, `krad_elektro_alt_ohne_deckel`, `elektro_vertragstag`, `krad_verbrenner_alt_neu` und `krad_zuschlag` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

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

/-- Befund: Auch die kleinste Eingabe zahlt: mindestens 4 Kilowatt und 10 Kilogramm angesetzt (1,60 plus 0,40 Euro). -/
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

end AustrianLawLean.VersStG.Kraftraeder
