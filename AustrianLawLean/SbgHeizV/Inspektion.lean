/-!
# Salzburger Heizungsanlagen-Verordnung 2010: Energieeffizienz-Inspektion von Heizungsanlagen

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20000675). Dokumentnummern in Klammern.
§ 28 gilt in der Fassung `LSB40024003` (seit 1. Juni 2020). Die Vorgängerfassung `LSB40022781` (15. August 2019 bis 31. Mai 2020) enthält Abs 1 und Abs 2 wortgleich, aber keinen Abs 3 (keine Entfallsgründe); deshalb liefert die Funktion für Sachverhalte vor dem 1. Juni 2020 `offen`.

Zitate (wörtlich, gekürzt mit […]):
* **§ 28 Abs 1** (`LSB40024003`): „Feuerungsanlagen mit Heizkesseln mit einer Nennwärmeleistung über 70 kW, die ausschließlich oder überwiegend der Beheizung von Räumen und/oder der Warmwasserbereitung dienen, sind zumindest alle 10 Jahre einer Energieeffizienz-Inspektion gemäß den Regeln der Technik zu unterziehen.“
* **§ 28 Abs 3 Z 1** (`LSB40024003`, gekürzt): „bei Heizungsanlagen für Nichtwohngebäude, wenn diese mit einem System der Gebäudeautomatisierung und -steuerung ausgestattet sind, welches die Anforderungen des Art 14 Abs 4 der Richtlinie (EU) 2018/844 erfüllt“.
* **§ 28 Abs 3 Z 2** (`LSB40024003`, gekürzt): „bei Heizungsanlagen für Wohngebäude, wenn diese ausgestattet sind mit a) einer kontinuierlichen elektronischen Überwachungsfunktion […] und b) einer wirksamen Steuerungsfunktion“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung ab dem Stichtag 1. Juni 2020 (`LSB40024003`). Vor dem Stichtag liefert `inspektionSbg` mit `vorStichtag = true` `offen`, sofern die Anlage über 70 kW liegt und beheizt wird (Satz `vor_juni_2020_offen`).

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur --suchworte "Salzburg Heizungsanlage Feuerungsanlage Überprüfung" --gericht Vwgh --entscheidungstexte --text` (ein Treffer, der nur § 37 AVG nennt und zur Heizungsanlage nichts sagt) und `ris.py judikatur "Heizungsanlagen-Verordnung 2010" --gericht Lvwg --text` (0 Treffer). Mit den Suchworten ‚Heizungsanlagen-Verordnung Salzburg Überprüfung‘ in den Entscheidungstexten des Lvwg: 0 Treffer. Keine Entscheidung zu § 28. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die Inspektion entfällt bei Gebäuden mit Gebäudeautomation, je nach Gebäudeart.** Für Nichtwohngebäude genügt eine Automation nach Art 14 Abs 4 der Richtlinie (EU) 2018/844; für Wohngebäude ist es eine Überwachungsfunktion zusammen mit einer Steuerungsfunktion (`entfall_nichtwohn`, `entfall_wohn`). Eine Automation im Wohngebäude allein reicht nicht (`wohn_ohne_monitoring`).
* **Die Grenze liegt bei 70 kW, ausgeschlossen.** Genau 70 000 W sind nicht erfasst, 70 001 W schon (`grenze_70kw`). Ob der Kessel „ausschließlich oder überwiegend“ der Beheizung oder Warmwasserbereitung dient, ist eine Tatsache, die als Eingabe verlangt wird.
* **Die Fassung ist ein Stichtag.** Vor dem 1. Juni 2020 kennt die Vorgängerfassung keinen Entfall nach Abs 3; dort wäre nach dem Wortlaut ‚zehn Jahre‘ die Antwort. Welche Fassung für Sachverhalte davor gilt, ist nicht geklärt (§ 38 Abs 3 nennt nur die §§ 25 und 26), deshalb liefert das Modell dort `offen`.

## Nicht modelliert

* § 28 Abs 2 (Inhalt der Inspektion: Überdimensionierung über 50 %, Umwälzpumpe der Energieeffizienzklasse A bei Errichtung vor 1. Jänner 2013, elektronisch gesteuerte Wärmeverteilung) und die Gleichwertigkeit einer anderen Überprüfung („ist anzuerkennen“, Wertung).
* § 28 Abs 4 (Eintrag in die Heizungsanlagendatenbank).
* § 23 Abs 4 (Aufbewahrung der Ergebnisse für mindestens sechs Jahre bei Anlagen ab 1 MW) und die Überprüfungen der §§ 24 bis 27 (Fristen von zwei Jahren bis jährlich, Jahrestag und Verschiebung um drei Monate).
* § 38 Abs 3 (Stichjahr für Altanlagen): es nennt die §§ 25 und 26, nicht § 28; wie § 28 auf Altanlagen wirkt, ist offen.
* Die Richtlinie (EU) 2018/844 selbst (Art 14 Abs 4 ist eine Anforderung an das Gebäudeautomationssystem, nicht geprüft).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 28 Abs 1 und 3 Salzburger HeizV 2010 | `grenze_70kw`, `entfall_nichtwohn`, `entfall_wohn`, `wohn_ohne_monitoring`

namespace AustrianLawLean.SbgHeizV.Inspektion

/-- Ergebnis der Energieeffizienz-Inspektion nach § 28. -/
inductive Inspektion where
  | zehnJahre
  | entfaelltAbs3
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und Abs 3 (Fassung ab 1. Juni 2020): Energieeffizienz-Inspektion alle zehn Jahre für Feuerungsanlagen mit Heizkesseln über 70 kW, die ausschließlich oder überwiegend der Beheizung oder Warmwasserbereitung dienen.
Eingaben in Watt (ganze Zahl): `kesselW` ist die Nennwärmeleistung. Tatsachen ohne Voreinstellung: `beheizungOderWW` (Abs 1), `nichtWohnen` (Gebäudeart), `automationRL` (Abs 3 Z 1), `wohnMonitoringSteuerung` (Abs 3 Z 2), `vorStichtag` (Sachverhalt vor dem Stichtag 1. Juni 2020: offen). -/
def inspektionSbg (kesselW : Nat) (beheizungOderWW nichtWohnen automationRL wohnMonitoringSteuerung vorStichtag : Bool) : Inspektion :=
  if kesselW ≤ 70000 || !beheizungOderWW then .nichtGeregelt
  else if vorStichtag then .offen
  else if nichtWohnen && automationRL then .entfaelltAbs3
  else if !nichtWohnen && wohnMonitoringSteuerung then .entfaelltAbs3
  else .zehnJahre

/-- Grenze bei § 28 Abs 1: genau 70 000 W nicht geregelt, 70 001 W zehn Jahre. -/
theorem grenze_70kw :
    inspektionSbg 70000 true false false false false = .nichtGeregelt ∧
    inspektionSbg 70001 true false false false false = .zehnJahre := by
  decide

/-- Nichtwohngebäude mit Automation nach Abs 3 Z 1 entfallen. -/
theorem entfall_nichtwohn :
    inspektionSbg 80000 true true true false false = .entfaelltAbs3 := by
  decide

/-- Wohngebäude mit Überwachung und Steuerung nach Abs 3 Z 2 entfallen. -/
theorem entfall_wohn :
    inspektionSbg 80000 true false false true false = .entfaelltAbs3 := by
  decide

/-- Eine Automation im Wohngebäude allein genügt nicht: die Inspektion bleibt, Abs 3 Z 1 gilt nur für Nichtwohngebäude. -/
theorem wohn_ohne_monitoring :
    inspektionSbg 80000 true false true false false = .zehnJahre := by
  decide

/-- Stichtag 1. Juni 2020: für Sachverhalte davor ist das Ergebnis offen. -/
theorem vor_juni_2020_offen :
    inspektionSbg 80000 true false false false true = .offen := by
  decide

/-- Nicht-Leerheit: jeder Ausgang kommt in einem Beispiel vor. -/
example : inspektionSbg 30000 true false false false false = .nichtGeregelt := by decide

end AustrianLawLean.SbgHeizV.Inspektion
