import AustrianLawLean.Wahlen.Waehler

/-!
# Kärntner Gemeinderats- und Bürgermeisterwahlordnung: Wahlrecht, Periode, Bürgermeister (§§ 17, 39 K-GBWO; §§ 19, 23 K-AGO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Gemeinderats- und Bürgermeisterwahlordnung 2002 (Gesetzesnummer `20000047`). Dokumentnummern: § 17 `LKT40014970`, § 39 `LKT40018450`; Kärntner Allgemeine Gemeindeordnung (Gesetzesnummer `10000276`) § 19 `LKT40015002`, § 23 `LKT40015004`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 17 Abs 1 K-GBWO:** „Wahlberechtigt sind alle österreichischen Staatsbürger und alle Staatsangehörigen anderer Mitgliedstaaten der Europäischen Union, die am Tag der Wahl das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in der Gemeinde den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
* **§ 39 Abs 1 K-GBWO:** „Wählbar sind alle Personen, die am Stichtag die österreichische Staatsbürgerschaft besitzen oder Staatsangehörige eines anderen Mitgliedstaates der Europäischen Union sind, am Tag der Wahl das 18. Lebensjahr vollendet haben und in der Gemeinde den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 und 4 B-VG haben.“
* **§ 19 Abs 2 K-AGO:** „Der Wahlabschnitt beträgt sechs Jahre, gerechnet vom letzten Wahltag der allgemeinen Gemeinderatswahlen.“
* **§ 23 Abs 1 K-AGO:** „Die Wahl des Bürgermeisters erfolgt nach der Kärntner Gemeinderats- und Bürgermeisterwahlordnung 2002 durch die Gemeindebürger.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚K-GBWO §17‘, ‚Ktn GdWO 2002 §17‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Direkte Wahl des Bürgermeisters (`ktn_buergermeister_vom_volk`):** durch die Gemeindebürger; ohne Wahlvorschlag wählt der Gemeinderat (§ 23 Abs 1a).

## Nicht modelliert

Ausschluss und Verurteilungsfolgen (§§ 18, 39 Abs 1 und 3; Eingabe `ausgeschlossen`), Stichtag (§ 1), Wählbarkeit zum Bürgermeister (§ 39 Abs 4), Städte mit eigenem Statut.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 39 K-GBWO, §§ 19, 23 K-AGO (Gemeindewahl Kärnten) | `ktn_buergermeister_vom_volk`, `ktn_eu_buerger_waehlen`

namespace AustrianLawLean.KtnGBWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 19 Abs 2 K-AGO: Wahlabschnitt. -/
def wahlperiodeJahre : Nat := 6

/-- § 23 Abs 1 K-AGO. -/
def buergermeisterWahl : Wahlorgan := .volk

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem ktn_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem ktn_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (Bürgermeister, § 23 Abs 1 K-AGO).** -/
theorem ktn_buergermeister_vom_volk : buergermeisterWahl = .volk := rfl

end AustrianLawLean.KtnGBWO.Wahlrecht
