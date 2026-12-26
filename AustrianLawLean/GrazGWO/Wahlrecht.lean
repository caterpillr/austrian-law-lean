import AustrianLawLean.Wahlen.Waehler

/-!
# Gemeindewahlordnung Graz: Wahlrecht, Periode, Bürgermeister (§§ 1, 17, 38 GWO Graz; § 21 Statut)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Gemeindewahlordnung Graz 2012 (Gesetzesnummer `20000539`). Dokumentnummern: § 1 `LST40008763`, § 17 `LST40031894`, § 38 `LST40031912`; Statut der Landeshauptstadt Graz 1967 (Gesetzesnummer `20000217`) § 21 `LST40024995`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 1 Abs 2 GWO Graz:** „Die Wahl erfolgt auf die Dauer von fünf Jahren (Wahlperiode).“
* **§ 17 GWO Graz:** „Wahlberechtigt sind alle Personen, die am Wahltag das 16. Lebensjahr vollendet haben und am Stichtag die österreichische Staatsbürgerschaft oder die Staatsangehörigkeit eines anderen Mitgliedsstaates der Europäischen Union besitzen, vom Wahlrecht nicht ausgeschlossen sind und in Graz den Hauptwohnsitz haben.“
* **§ 38 Abs 1 GWO Graz:** „Wählbar sind alle Personen, die am Tag der Wahl das 18. Lebensjahr vollendet haben, am Stichtag die Staatsangehörigkeit eines Mitgliedstaates der Europäischen Union besitzen, in Graz ihren Hauptwohnsitz haben und von der Wählbarkeit nicht ausgeschlossen sind.“
* **§ 21 Abs 1 Statut:** „Der Bürgermeister wird vom Gemeinderat auf Grund von Wahlvorschlägen gewählt“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Grazer GdWO 2012 §17‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Den Bürgermeister wählt der Gemeinderat (`graz_buergermeister_vom_gemeinderat`).**

## Nicht modelliert

Die Erklärung für Unionsbürger (§ 38 Abs 3), Ausschluss und Verurteilungsfolgen (Eingabe `ausgeschlossen`), Stichtag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 17, 38 GWO Graz, § 21 Statut (Gemeindewahl Graz) | `graz_buergermeister_vom_gemeinderat`, `graz_eu_buerger_waehlen`

namespace AustrianLawLean.GrazGWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 1 Abs 2. -/
def wahlperiodeJahre : Nat := 5

/-- § 21 Abs 1 Statut. -/
def buergermeisterWahl : Wahlorgan := .gemeinderat

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem graz_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem graz_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (Alter):** Gewählt werden kann man genau ab 18. -/
theorem graz_waehlbar_alter :
    waehlbar (Waehler.mitHauptwohnsitz 18 .oesterreich) = true ∧ waehlbar (Waehler.mitHauptwohnsitz 17 .oesterreich) = false := by
  decide

/-- **Satz (Bürgermeister, § 21 Abs 1 Statut).** -/
theorem graz_buergermeister_vom_gemeinderat : buergermeisterWahl = .gemeinderat := rfl

end AustrianLawLean.GrazGWO.Wahlrecht
