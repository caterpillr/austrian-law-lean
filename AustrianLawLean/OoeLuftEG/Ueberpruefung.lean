/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Wiederkehrende Überprüfung von Feuerungsanlagen und Klimaanlagen

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20000208). Dokumentnummern in Klammern.
§ 25 Abs 1 Z 1 bis 3 stimmt in der Fassung ab 1. Mai 2026 (`LOO40026797`) mit der Fassung überein, die vom 11. Dezember 2020 bis 30. April 2026 galt (`LOO40021774`, abgerufen mit Stand 1. Juni 2025); Abs 1a, 1c und 2 tragen die Anmerkung LGBl. Nr. 30/2026, deren Wortlaut nicht geprüft ist. Für § 31a Abs 1 gilt dasselbe gegenüber `LOO40021781` (Fassung vom 1. Juni 2025, abgerufen).

Zitate (wörtlich, gekürzt mit […]):
* **§ 25 Abs 1 Z 1** (`LOO40026797`): „Feuerungsanlagen mit einer Nennwärmeleistung bis zu 15 kW sind alle drei Jahre auf die Einhaltung der Sicherheitsvorschriften gemäß § 18“.
* **§ 25 Abs 1 Z 2** (`LOO40026797`): „Feuerungsanlagen mit einer Nennwärmeleistung von mehr als 15 und weniger als 50 kW sind alle zwei Jahre auf die Einhaltung der Sicherheits- und Umweltschutzvorschriften gemäß § 18“.
* **§ 25 Abs 1 Z 3** (`LOO40026797`, gekürzt): „a) Feuerungsanlagen mit einer Nennwärmeleistung ab 50 kW und b) Warmwasserbereiter mit einer Nennwärmeleistung ab 26 kW sowie sonstige Feuerungsanlagen mit einer Nennwärmeleistung von weniger als 50 kW, soweit diese mit nicht standardisierten biogenen Brennstoffen betrieben werden, sind jährlich […] zu überprüfen.“
* **§ 31a Abs 1** (`LOO40026799`): „Klimaanlagen mit einer Nennkälteleistung des Kühlsystems von mehr als 70 kW sind von der verfügungsberechtigten Person auf den Wirkungsgrad der Anlage und die Anlagendimensionierung im Verhältnis zum Kühlbedarf des Gebäudes jährlich überprüfen zu lassen.“
* **§ 31a Abs 1a** (`LOO40026799`, gekürzt): „… sind von den Anforderungen gemäß Abs. 1 ausgenommen, falls die Gesamtwirkungen eines solchen Ansatzes denen, die bei Anwendung von Abs. 1 entstehen, gleichwertig sind.“
* **§ 31a Abs 1b** (`LOO40026799`): „Eine Inspektion nach Abs. 1 ist bei Gebäuden, die mit Systemen für die Gebäudeautomatisierung nach § 7 Abs. 2 ausgestattet sind, nicht erforderlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist die Fassung vom 1. Mai 2026 (§ 25, `LOO40026797`) und § 31a Abs 1 in der Fassung `LOO40026799`. Abs 1 Z 1 bis 3 des § 25 und § 31a Abs 1 wurden gegen die Fassung vom 1. Juni 2025 abgeglichen und stimmen überein. Älter als diese Fassung ist der Wortlaut nicht geprüft: `feuerungsRhythmusFassung` und `klimaPruefungFassung` liefern mit `vorStichtag = true` `offen`, und die Sätze `fassung_offen` zeigen beide Seiten.

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur "Oö. Luftreinhalte- und Energietechnikgesetz 2002" --gericht Vwgh --text` und `--gericht Lvwg --text` sowie `--gericht Justiz --text` (je 0 Treffer, nur Rechtssätze). Mit den Suchworten ‚Feuerungsanlage Überprüfung Luftreinhalte‘ in den Entscheidungstexten des Lvwg: vier Treffer, alle Landesverwaltungsgericht Wien zu anderen Materien (Feuerpolizei, Kehrordnung Wien, Straferkenntnisse); keine davon betrifft dieses Gesetz. Zu § 25 Abs 1 und § 31a Abs 1 ist keine Entscheidung verzeichnet. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die Rhythmen des § 25 Abs 1 überschneiden sich für zwei Gruppen.** Eine Feuerungsanlage bis 15 kW mit nicht standardisierten biogenen Brennstoffen fällt unter Z 1 (drei Jahre) und unter Z 3 (jährlich); ebenso eine Anlage zwischen 15 und 50 kW (Z 2 gegen Z 3). Der Text sagt nicht, welche Regel vorgeht; das Wort ‚sonstige‘ in Z 3 schließt Z 1 und Z 2 nicht ausdrücklich aus. Das Modell gibt deshalb `offen` aus, statt eine Lesart festzuschreiben (`feuerungsRhythmus`, Satz `biogen_offen`).
* **Dasselbe bei Warmwasserbereitern zwischen 26 und 50 kW.** Z 3 lit b nennt sie jährlich, Z 2 alle zwei Jahre (`ww_offen`).
* **Ohne Überschneidung ist das Ergebnis nie offen.** Für eine Anlage ohne Warmwasserbereiter und ohne nicht standardisierte biogene Brennstoffe liefert die Funktion immer einen der drei Rhythmen (`ohne_offen`).
* **§ 31a Abs 1b schlägt die Ausnahme des Abs 1a.** Ist das Gebäude mit einem System nach § 7 Abs 2 ausgestattet, fällt die Inspektion weg, auch wenn ein Vertrag nach Abs 1a besteht; ohne Gebäudeautomatisierung bleibt bei einem Vertrag die Gleichwertigkeit offen (`automation_schlaegt_vertrag`).

## Nicht modelliert

* § 25 Abs 1a (Gas-Inneninstallationen alle 15 Jahre bei Erdgas, alle sechs Jahre bei Flüssiggas), Abs 1b (Feuerungsanlagen von 1 MW bis 20 MW alle drei Jahre zusätzlich zu Z 3 lit a, umfassende Überprüfung über 20 MW), Abs 1c (Übernahme von Prüfergebnissen bis ein Jahr alt), Abs 2 (Prüfbericht, Aufbewahrung), Abs 3 bis 6 (Messgeräte, Verordnungsermächtigungen, Ausnahmen).
* § 25a (kontinuierliche Überwachung über 10 MW) und § 31a Abs 2 (Prüfbericht mit Ratschlägen, Meldung an die Landesregierung binnen vier Wochen).
* § 31a Abs 1a: ob die Gesamtwirkung gleichwertig ist (Wertung, hier `offen`).
* Die Übergangsbestimmungen des § 52 sind nicht auf die Rhythmen bezogen gelesen; ältere Sachverhalte vor dem Inkrafttreten der jeweiligen Fassung sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25 Abs 1, 31a Abs 1 Oö. LuftEG 2002 | `biogen_offen`, `ww_offen`, `automation_schlaegt_vertrag`, `ohne_offen`

namespace AustrianLawLean.OoeLuftEG.Ueberpruefung

/-- Ergebnis des wiederkehrenden Rhythmus nach § 25 Abs 1: „offen“, wo zwei Ziffern dieselbe Anlage erfassen und der Text nicht sagt, welche vorgeht. -/
inductive Rhythmus where
  | alleDreiJahre
  | alleZweiJahre
  | jaehrlich
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Z 1 bis Z 3 (Fassung 1. Mai 2026): Rhythmus einer Feuerungsanlage.
Eingaben in Watt (ganze Zahl): `leistungW` ist die Nennwärmeleistung. `warmwasserbereiter` und `nichtStdBiogen` (nicht standardisierter biogener Brennstoff) sind Tatsachen ohne Voreinstellung.
Z 3 lit a (ab 50 kW): jährlich. Z 3 lit b (Warmwasserbereiter ab 26 kW) gegen Z 2 bei weniger als 50 kW: `offen`. Z 3 ‚sonstige‘ mit nicht standardisierten biogenen Brennstoffen gegen Z 1 und Z 2: `offen`. Sonst Z 1 (bis 15 kW, drei Jahre) bzw. Z 2 (mehr als 15 kW bis unter 50 kW, zwei Jahre). -/
def feuerungsRhythmus (leistungW : Nat) (warmwasserbereiter nichtStdBiogen : Bool) : Rhythmus :=
  if 50000 ≤ leistungW then .jaehrlich
  else if warmwasserbereiter && decide (26000 ≤ leistungW) then .offen
  else if nichtStdBiogen then .offen
  else if leistungW ≤ 15000 then .alleDreiJahre
  else .alleZweiJahre

/-- Ergebnis der jährlichen Überprüfung nach § 31a Abs 1. -/
inductive Klimapruefung where
  | jaehrlich
  | entfaelltGebaeudeautomation
  | offenVertrag
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 31a Abs 1, Abs 1a und Abs 1b: Klimaanlagen mit mehr als 70 000 W Kühlleistung.
`gebaeudeautomation` ist die Tatsache, dass das Gebäude mit Systemen nach § 7 Abs 2 ausgestattet ist (Abs 1b: dann nicht erforderlich, feststehend). `vertrag` ist die Tatsache eines Energieleistungsvertrags oder einer Versorgung durch ein Unternehmen nach Abs 1a; ob dann die Gleichwertigkeit gegeben ist, ist eine Wertung, deshalb `offenVertrag`. Unter 70 000 W regelt § 31a Abs 1 nichts. -/
def klimaPruefung (kuehlW : Nat) (gebaeudeautomation vertrag : Bool) : Klimapruefung :=
  if kuehlW ≤ 70000 then .nichtGeregelt
  else if gebaeudeautomation then .entfaelltGebaeudeautomation
  else if vertrag then .offenVertrag
  else .jaehrlich

/-- Wie `feuerungsRhythmus`, mit Stichtag 1. Juni 2025: Sachverhalte davor (Fassung vor diesem Datum nicht geprüft) sind `offen`. -/
def feuerungsRhythmusFassung (vorStichtag : Bool) (leistungW : Nat) (warmwasserbereiter nichtStdBiogen : Bool) : Rhythmus :=
  if vorStichtag then .offen else feuerungsRhythmus leistungW warmwasserbereiter nichtStdBiogen

/-- Wie `klimaPruefung`, mit Stichtag 1. Juni 2025: Sachverhalte davor sind `offen`. -/
def klimaPruefungFassung (vorStichtag : Bool) (kuehlW : Nat) (gebaeudeautomation vertrag : Bool) : Klimapruefung :=
  if vorStichtag then .offen else klimaPruefung kuehlW gebaeudeautomation vertrag

/-- Stichtag 1. Juni 2025: davor ist das Ergebnis offen, danach gilt der geprüfte Wortlaut. -/
theorem fassung_offen :
    feuerungsRhythmusFassung true 30000 false false = .offen ∧
    feuerungsRhythmusFassung false 30000 false false = .alleZweiJahre ∧
    klimaPruefungFassung true 80000 false false = .offen := by
  decide

/-- Grenze bei § 25 Abs 1 Z 1: genau 15 kW (15 000 W) drei Jahre, 15 001 W zwei Jahre, ohne nicht standardisierte biogene Brennstoffe. -/
theorem grenze_15kw :
    feuerungsRhythmus 15000 false false = .alleDreiJahre ∧
    feuerungsRhythmus 15001 false false = .alleZweiJahre := by
  decide

/-- Grenze bei § 25 Abs 1 Z 2 und Z 3 lit a: 49 999 W zwei Jahre, genau 50 kW (50 000 W) jährlich. -/
theorem grenze_50kw :
    feuerungsRhythmus 49999 false false = .alleZweiJahre ∧
    feuerungsRhythmus 50000 false false = .jaehrlich := by
  decide

/-- Überschneidung mit ‚sonstige‘ Feuerungsanlagen unter 50 kW mit nicht standardisierten biogenen Brennstoffen: offen unterhalb 50 kW, jährlich ab 50 kW. -/
theorem biogen_offen :
    feuerungsRhythmus 30000 false true = .offen ∧
    feuerungsRhythmus 60000 false true = .jaehrlich := by
  decide

/-- Überschneidung bei Warmwasserbereitern: 26 000 W bis unter 50 kW offen, 25 999 W nur Z 2. -/
theorem ww_offen :
    feuerungsRhythmus 40000 true false = .offen ∧
    feuerungsRhythmus 25999 true false = .alleZweiJahre := by
  decide

/-- Ohne Warmwasserbereiter und ohne nicht standardisierte biogene Brennstoffe ist das Ergebnis nie offen. -/
theorem ohne_offen (w : Nat) : feuerungsRhythmus w false false ≠ .offen := by
  unfold feuerungsRhythmus
  by_cases h1 : 50000 ≤ w
  · simp [h1]
  · by_cases h2 : w ≤ 15000 <;> simp [h1, h2]

/-- Gebäudeautomatisierung (Abs 1b) schlägt den Vertrag (Abs 1a): über 70 kW entfällt die Inspektion, auch wenn ein Vertrag besteht. -/
theorem automation_schlaegt_vertrag (w : Nat) (h : 70000 < w) :
    klimaPruefung w true true = .entfaelltGebaeudeautomation := by
  unfold klimaPruefung
  simp [show ¬ (w ≤ 70000) by omega]

/-- Grenze bei § 31a Abs 1: genau 70 000 W nicht geregelt, 70 001 W jährlich. -/
theorem klima_grenze :
    klimaPruefung 70000 false false = .nichtGeregelt ∧
    klimaPruefung 70001 false false = .jaehrlich := by
  decide

/-- Nicht-Leerheit: Vertrag ohne Gebäudeautomatisierung ist offen. -/
example : klimaPruefung 80000 false true = .offenVertrag := by decide

/-- Nicht-Leerheit: jeder Rhythmus kommt vor. -/
example : feuerungsRhythmus 10000 false false = .alleDreiJahre := by decide
example : feuerungsRhythmus 30000 false false = .alleZweiJahre := by decide
example : feuerungsRhythmus 60000 false false = .jaehrlich := by decide

end AustrianLawLean.OoeLuftEG.Ueberpruefung
