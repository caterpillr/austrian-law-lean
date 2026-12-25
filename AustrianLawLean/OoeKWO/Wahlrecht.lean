import AustrianLawLean.Wahlen.Waehler

/-!
# Oö. Kommunalwahlordnung: Wahlrecht, Periode, Bürgermeister (§§ 1, 2, 17, 24 KWO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Oö. Kommunalwahlordnung (Gesetzesnummer `10000481`). Dokumentnummern: § 1 `LOO40021607`, § 2 `LOO12006822`, § 17 `LOO40021611`, § 24 `LOO40026965`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 1 Abs 1 Oö. KWO:** „Die Mitglieder des Gemeinderates werden alle sechs Jahre (Wahlperiode) auf Grund des gleichen, unmittelbaren, geheimen und persönlichen Verhältniswahlrechts von der Gesamtheit der Wahlberechtigten der Gemeinde gewählt.“
* **§ 2 Abs 1 Oö. KWO:** „Der Bürgermeister wird auf Grund des gleichen, unmittelbaren, geheimen und persönlichen Mehrheitswahlrechts von der Gesamtheit der Wahlberechtigten der Gemeinde gewählt, sofern im Abs. 3 nichts anderes vorgesehen ist.“
* **§ 17 Abs 1 Oö. KWO:** „Wahlberechtigt sind alle Männer und Frauen, die spätestens am Tag der Wahl das 16. Lebensjahr vollenden und am Stichtag (§ 4 Abs. 2) 1. die österreichische Staatsbürgerschaft oder die Staatsangehörigkeit eines anderen Mitgliedstaates der Europäischen Union besitzen, 2. in der betreffenden Gemeinde ihren Hauptwohnsitz (Art. 6 Abs. 3 und 4 B-VG) im Sinn der melderechtlichen Vorschriften haben und 3. vom Wahlrecht nicht ausgeschlossen sind.“
* **§ 24 Abs 1 Oö. KWO:** „In den Gemeinderat wählbar sind alle Männer und Frauen, die spätestens am Tag der Wahl das 18. Lebensjahr vollenden und am Stichtag (§ 4 Abs. 2) 1. die österreichische Staatsbürgerschaft oder die Staatsangehörigkeit eines anderen Mitgliedstaates der Europäischen Union besitzen, 2. in der betreffenden Gemeinde ihren Hauptwohnsitz (Art. 6 Abs. 3 und 4 B-VG) im Sinn der melderechtlichen Vorschriften haben und 3. von der Wählbarkeit nicht ausgeschlossen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚OÖ KWO §17‘, ‚Oö. KWO §17‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Sechs Jahre (`ooe_sechs_jahre`) und direkte Bürgermeisterwahl.**

## Nicht modelliert

Ausnahmen der Bürgermeisterwahl (§ 2 Abs 3), Ausschluss und Verurteilungsfolgen (§§ 17 Abs 2, 24 Abs 2; Eingabe `ausgeschlossen`), Stichtag (§ 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 17, 24 Oö. KWO (Gemeindewahl OÖ) | `ooe_sechs_jahre`, `ooe_eu_buerger_waehlen`

namespace AustrianLawLean.OoeKWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 1 Abs 1: alle sechs Jahre. -/
def wahlperiodeJahre : Nat := 6

/-- § 2 Abs 1. -/
def buergermeisterWahl : Wahlorgan := .volk

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem ooe_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem ooe_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (Periode, § 1 Abs 1).** -/
theorem ooe_sechs_jahre : wahlperiodeJahre = 6 ∧ buergermeisterWahl = .volk := ⟨rfl, rfl⟩

end AustrianLawLean.OoeKWO.Wahlrecht
