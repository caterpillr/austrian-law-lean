/-!
# Rezeptgebühr (§ 136 ASVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Abfrage am 5. Dezember 2026; mit `--datum
2027-07-01` derselbe Text). Allgemeines Sozialversicherungsgesetz (ASVG, Gesetzesnummer 10008147)
§ 136 (`NOR40269464`), § 809 (`NOR40269470`).

Zitate:
* **§ 136 Abs 3 ASVG:** „Für jedes auf einem Rezept verordnete und auf Rechnung des Versicherungsträgers
  bezogene Heilmittel ist, soweit im Folgenden nichts anderes bestimmt wird, eine Rezeptgebühr in der
  Höhe von 4,35 € (Anm. 1) zu zahlen. An die Stelle dieses Betrages tritt ab 1. Jänner eines jeden
  Jahres der unter Bedachtnahme auf § 108 Abs. 6 mit der jeweiligen Aufwertungszahl (§ 108a Abs.
  1) vervielfachte Betrag. Der vervielfachte Betrag ist auf fünf Cent zu runden.“
* **§ 136 Abs 4 ASVG:** „Bei anzeigepflichtigen übertragbaren Krankheiten darf eine Rezeptgebühr nicht
  eingehoben werden.“
* **§ 136 Abs 5 ASVG:** „Der Versicherungsträger hat bei Vorliegen einer besonderen sozialen
  Schutzbedürftigkeit des Versicherten nach Maßgabe der vom Dachverband hiezu erlassenen
  Richtlinien von der Einhebung der Rezeptgebühr abzusehen.“
* **§ 136 Abs 6 ASVG:** „Der Versicherungsträger hat von der Einhebung der Rezeptgebühr auch bei
  Erreichen der in den Richtlinien nach § 30a Abs. 1 Z 15 vorgesehenen Obergrenze abzusehen.“
* **§ 136 Abs 2 Satz 2 ASVG** (Auszug): „Erfolgt keine Abgabe auf Rechnung eines Trägers der
  Krankenversicherung, weil der Kassenverkaufspreis inklusive Umsatzsteuer niedriger ist als die
  Rezeptgebühr, […]“

* **§ 809 Abs 3 ASVG** (Schlussbestimmungen zu Art. 8 des Bundesgesetzes BGBl. I Nr. 20/2025): „Abweichend
  von § 136 Abs. 3 ist die Rezeptgebühr für das Jahr 2026 nicht zu vervielfachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Betrag von 4,35 Euro im Gesetz ist der Ausgangswert; die geltende Höhe wird jährlich
kundgemacht (Anmerkung 1 des RIS-Textes nennt Beträge bis 2025: 7,55 Euro, BGBl. II Nr. 417/2024). Für 2026
wurde keine neue Höhe kundgemacht (die Kundmachung BGBl. II Nr. 263/2025 mit der Aufwertungszahl 2026 von
1,073 nennt die Rezeptgebühr nicht; Prüfung am 5. Dezember 2026), und § 809 Abs 3 sagt, warum: **Für 2026
gilt der Betrag von 2025 weiter, 7,55 Euro** (`gebuehr2026`; die Aufwertung nach § 136 Abs 3 Satz 2 findet für
dieses Jahr nicht statt). Für andere Jahre ist die Höhe weiter **Parameter** (`gebuehr`), kein Gesetzeswert im
Modell; `gebuehr2025` ist der kundgemachte Wert von 2025.

## Rechtsprechung

Abgefragt: OGH (Justiz) zu ASVG § 136 am 5. Dezember 2026 (14 Treffer). Keine Rechtssätze zur
Rezeptgebühr selbst; die Treffer betreffen den Begriff des Heilmittels:
* **OGH RS0106404** (10ObS131/19s): Von einem Heilmitteleinsatz im Sinn des Rechts der gesetzlichen
  Krankenversicherung kann nur gesprochen werden, wenn das Heilmittel von einem Arzt verordnet wird.
  Das Modell setzt ein Rezept voraus (`aufRezept`).

## Befunde

* **Gebühr nur für Heilmittel auf Rezept auf Rechnung der Kasse (`gebuehr_nur_auf_rezept`,
  `ohne_kassenuebernahme_keine_gebuehr`):** Ohne Rezept oder ohne Abgabe auf Rechnung des
  Versicherungsträgers (Parameter `kasseUebernimmt`, etwa weil das Mittel nicht erstattet wird) wird
  keine Rezeptgebühr eingehoben.
* **Befreiungen (`befreiung_senkt_nie`):** Anzeigepflichtige übertragbare Krankheit, besondere
  soziale Schutzbedürftigkeit und Erreichen der Obergrenze führen jeweils zu 0 (Abs 4 bis 6); keine
  zusätzliche Befreiung macht die Gebühr höher.
* **Billige Heilmittel (`billig_nicht_auf_rechnung`):** Liegt der Kassenverkaufspreis unter der
  Rezeptgebühr, erfolgt keine Abgabe auf Rechnung (Abs 2); das Modell sagt dann nur „nicht auf Rechnung“ und
  hebt keine Gebühr ein. Was der Versicherte stattdessen zahlt (den Preis selbst), ist eine **Lehre**
  aus dem Satzteil „weil der Kassenverkaufspreis … niedriger ist“, nicht modelliert.

**Annahmen:** Beträge in Cent. Die Rezeptgebühr gilt je Heilmittel auf dem Rezept. Ob die Kasse das
Heilmittel auf ihre Rechnung übernimmt (Erstattungsfähigkeit), ist ein Parameter; der Preisvergleich
des Abs 2 Satz 2 ist nur ein zusätzlicher Grund, nicht auf Rechnung abzugeben.

## Nicht modelliert

* Die Höhe für andere Jahre als 2026 (Parameter), die Rundung auf fünf Cent (Abs 3 Satz 3), die
  Aufwertungszahl, die Richtlinien des Dachverbands (Schutzbedürftigkeit, Obergrenze 2 Prozent des
  Jahresnettoeinkommens, § 30a Abs 1 Z 15), Datenübermittlung (Abs 2), Rezeptgebühr bei Heilbehelfen.
* Ob eine Krankheit anzeigepflichtig und übertragbar ist, und ob eine besondere soziale
  Schutzbedürftigkeit vorliegt (jeweils Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ASVG.Rezeptgebuehr

/-- Der kundgemachte Betrag für 2025 in Cent (RIS-Text § 136, Anmerkung 1, BGBl. II Nr. 417/2024:
    7,55 Euro). -/
def gebuehr2025 : Nat := 755

/-- Die Rezeptgebühr für 2026 in Cent: Nach § 809 Abs 3 ASVG ist sie für 2026 „nicht zu vervielfachen“, bleibt
    also der Betrag von 2025 (7,55 Euro). -/
def gebuehr2026 : Nat := gebuehr2025

/-- Für 2026 gilt der Betrag von 2025 (§ 809 Abs 3 ASVG): 7,55 Euro. -/
theorem gebuehr2026_gleich_2025 : gebuehr2026 = gebuehr2025 ∧ gebuehr2026 = 755 := ⟨rfl, rfl⟩

/-- Befreiungsgründe (Abs 4 bis 6), jeweils als Parameter. -/
structure Befreiung where
  /-- Anzeigepflichtige übertragbare Krankheit (Abs 4). -/
  uebertragbareKrankheit : Bool := false
  /-- Besondere soziale Schutzbedürftigkeit nach den Richtlinien (Abs 5). -/
  schutzbeduerftig : Bool := false
  /-- Obergrenze nach den Richtlinien erreicht (Abs 6). -/
  obergrenzeErreicht : Bool := false

/-- Ob eine Befreiung vorliegt. -/
def befreit (b : Befreiung) : Bool :=
  b.uebertragbareKrankheit || b.schutzbeduerftig || b.obergrenzeErreicht

/-- Preisvergleich des Abs 2 Satz 2: Eine Abgabe auf Rechnung des Trägers scheidet aus, wenn der
    Kassenverkaufspreis niedriger ist als die Rezeptgebühr; erreicht er sie, ist dies nur die
    Voraussetzung (Umkehrschluss, siehe Dateikopf), nicht schon die Übernahme durch die Kasse. -/
def aufRechnung (kassenverkaufspreis gebuehr : Nat) : Bool := !decide (kassenverkaufspreis < gebuehr)

/-- Einzuhebende Rezeptgebühr in Cent für ein Heilmittel (Abs 3): `gebuehr` für das Jahr
    (Parameter), nur auf Rezept und auf Rechnung des Versicherungsträgers (`kasseUebernimmt`, und
    Kassenverkaufspreis mindestens in Höhe der Gebühr), nicht bei Befreiung. -/
def einzuheben (gebuehr kassenverkaufspreis : Nat) (aufRezept kasseUebernimmt : Bool)
    (b : Befreiung) : Nat :=
  if aufRezept && kasseUebernimmt && aufRechnung kassenverkaufspreis gebuehr && !befreit b
  then gebuehr else 0

/-- Alle Ausgänge: Gebühr, Befreiung, billig, ohne Rezept, ohne Übernahme durch die Kasse. -/
example :
    einzuheben gebuehr2025 1200 true true {} = 755 ∧
    einzuheben gebuehr2025 1200 true true { schutzbeduerftig := true } = 0 ∧
    einzuheben gebuehr2025 500 true true {} = 0 ∧
    einzuheben gebuehr2025 1200 false true {} = 0 ∧
    einzuheben gebuehr2025 1200 true false {} = 0 := by
  decide

/-- Befund (Abs 3): Ohne Rezept wird nichts eingehoben, und nie mehr als die Gebühr. -/
theorem gebuehr_nur_auf_rezept (g p : Nat) (k : Bool) (b : Befreiung) :
    einzuheben g p false k b = 0 ∧ ∀ r, einzuheben g p r k b ≤ g := by
  unfold einzuheben
  refine ⟨by simp, fun r => ?_⟩
  split <;> omega

/-- Befund (Abs 3): Übernimmt die Kasse das Heilmittel nicht auf ihre Rechnung, wird keine
    Rezeptgebühr eingehoben, auch wenn der Preis hoch ist. -/
theorem ohne_kassenuebernahme_keine_gebuehr (g p : Nat) (r : Bool) (b : Befreiung) :
    einzuheben g p r false b = 0 := by
  unfold einzuheben
  simp

/-- Befund (Abs 2): Liegt der Kassenverkaufspreis unter der Gebühr, erfolgt keine Abgabe auf
    Rechnung und es wird keine Gebühr eingehoben. -/
theorem billig_nicht_auf_rechnung (g p : Nat) (r k : Bool) (b : Befreiung) (h : p < g) :
    aufRechnung p g = false ∧ einzuheben g p r k b = 0 := by
  have h1 : aufRechnung p g = false := by
    unfold aufRechnung
    simp [h]
  refine ⟨h1, ?_⟩
  unfold einzuheben
  simp [h1]

/-- Befund (Abs 4 bis 6): Jede zusätzliche Befreiung macht die Gebühr nie höher. -/
theorem befreiung_senkt_nie (g p : Nat) (r k : Bool) (b : Befreiung) :
    einzuheben g p r k { b with obergrenzeErreicht := true } ≤ einzuheben g p r k b := by
  unfold einzuheben befreit
  simp

/-- Jeder der drei Befreiungsgründe führt für sich zu 0. -/
theorem jede_befreiung_null (g p : Nat) (k : Bool) (b : Befreiung)
    (h : b.uebertragbareKrankheit = true ∨ b.schutzbeduerftig = true ∨ b.obergrenzeErreicht = true) :
    einzuheben g p true k b = 0 := by
  unfold einzuheben befreit
  rcases h with h | h | h <;> simp [h]

end AustrianLawLean.ASVG.Rezeptgebuehr
