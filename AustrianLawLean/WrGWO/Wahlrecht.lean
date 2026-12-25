import AustrianLawLean.Wahlen.Waehler

/-!
# Wiener Gemeindewahlordnung und Stadtverfassung: Wahlrecht, Bezirksvertretung, Bürgermeister (§§ 16, 42 GWO 1996; §§ 13, 31 WStV)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Wiener Gemeindewahlordnung 1996 (Gesetzesnummer `20000320`). Dokumentnummern: § 16 `LWI40005972`, § 42 `LWI40017253`; Wiener Stadtverfassung (Gesetzesnummer `20000308`) § 13 `LWI40005607`, § 31 `LWI40005625`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 16 Abs 1 GWO 1996:** „Wahlberechtigt sind alle Männer und Frauen, die am Wahltag (§ 3 Abs. 2) das 16. Lebensjahr vollendet haben und am Stichtag (§ 3 Abs. 4) 1. die österreichische Staatsbürgerschaft besitzen, 2. vom Wahlrecht nicht ausgeschlossen sind und 3. im Gemeindegebiet von Wien ihren Hauptwohnsitz haben.“
* **§ 16 Abs 2 GWO 1996:** „Wahlberechtigt zu den Bezirksvertretungswahlen sind auch Unionsbürger, die abgesehen von der österreichischen Staatsbürgerschaft die Bedingungen des Abs. 1 erfüllen.“
* **§ 42 Abs 1 GWO 1996:** „Wählbar sind alle Männer und Frauen, die am Tag der Wahl (§ 3 Abs. 2) das 18. Lebensjahr vollendet haben und am Stichtag (§ 3 Abs. 4) die österreichische Staatsbürgerschaft und im Gemeindegebiet von Wien einen Hauptwohnsitz besitzen.“
* **§ 13 Abs 1 WStV:** „Die Mitglieder des Gemeinderates werden auf fünf Jahre gewählt.“
* **§ 31 Abs 1 WStV:** „Der Gemeinderat wählt den Bürgermeister auf die Dauer der Wahlperiode des Gemeinderates.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Wr GWO 1996 §16‘ (nichts) und ‚Wr GdWO 1996 §16‘ (VwGH 2001/01/0194 vom 24. 6. 2003; LVwG Wien VGW-108/088/10320/2020 und zwei weitere Entscheidungen vom August 2020, je zu Hauptwohnsitz und Wählerverzeichnis; VfGH nichts). Von diesen Entscheidungen sind nur die Kopfangaben gesehen.

## Befunde

* **EU-Bürger wählen nur die Bezirksvertretung (`eu_nur_bezirk`):** Der Gemeinderat ist zugleich Landtag.
* **Den Bürgermeister wählt der Gemeinderat (`buergermeister_vom_gemeinderat`).**

## Nicht modelliert

Wählerverzeichnis, Ausschluss und Verurteilungsfolgen (§ 42 Abs 1 und 2; Eingabe `ausgeschlossen`), Stichtag (§ 3), Wählbarkeit zum Bürgermeister (§ 31 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 42 GWO 1996, §§ 13, 31 WStV (Wahlrecht Wien) | `eu_nur_bezirk`, `buergermeister_vom_gemeinderat`

namespace AustrianLawLean.WrGWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- § 16 Abs 1: Wahl zum Gemeinderat (zugleich Landtag). -/
def wahlberechtigtGemeinderat (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 16 Abs 2: Wahl zur Bezirksvertretung, auch Unionsbürger. -/
def wahlberechtigtBezirk (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 42 Abs 1: in den Gemeinderat wählbar. -/
def waehlbarGemeinderat (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 13 Abs 1 WStV. -/
def wahlperiodeJahre : Nat := 5

/-- § 31 Abs 1 WStV. -/
def buergermeisterWahl : Wahlorgan := .gemeinderat

/-! ## Sätze -/

/-- **Satz (Unionsbürger, § 16 Abs 2):** Bezirksvertretung ja, Gemeinderat nein. -/
theorem eu_nur_bezirk :
    wahlberechtigtBezirk (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigtGemeinderat (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = false ∧
      waehlbarGemeinderat (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = false := by
  decide

/-- **Satz (Bezirksvertretung, § 16):** ab 16, nicht für Drittstaatsangehörige, nicht für Ausgeschlossene. -/
theorem bezirk_grenzen :
    wahlberechtigtBezirk (Waehler.mitHauptwohnsitz 16 .oesterreich) = true ∧
      wahlberechtigtBezirk (Waehler.mitHauptwohnsitz 15 .oesterreich) = false ∧
      wahlberechtigtBezirk (Waehler.mitHauptwohnsitz 30 .andere) = false ∧
      wahlberechtigtBezirk { Waehler.mitHauptwohnsitz 30 .oesterreich with ausgeschlossen := true } = false := by
  decide

/-- **Satz (Bürgermeister, § 31 Abs 1 WStV).** -/
theorem buergermeister_vom_gemeinderat : buergermeisterWahl = .gemeinderat := rfl

example : wahlberechtigtGemeinderat (Waehler.mitHauptwohnsitz 16 .oesterreich) = true := by decide

end AustrianLawLean.WrGWO.Wahlrecht
