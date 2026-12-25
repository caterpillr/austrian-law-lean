import AustrianLawLean.Wahlen.Waehler

/-!
# NÖ Gemeinderatswahlordnung: Wahlrecht, Periode, Bürgermeister (§§ 17, 20 GRWO; §§ 20, 26 NÖ GO; §§ 20, 40 STROG)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. NÖ Gemeinderatswahlordnung 1994 (Gesetzesnummer `20000057`, Art 1). Dokumentnummern: § 17 `LNO40060847`, § 20 `LNO40023454`; NÖ Gemeindeordnung 1973 (Gesetzesnummer `20000105`) § 20 `LNO40015510`, § 26 `LNO40001695`; NÖ Stadtrechtsorganisationsgesetz (Gesetzesnummer `20000300`) § 20 `LNO40015647`, § 40 `LNO40002502`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 17 Abs 1 NÖ GRWO:** „Wahlberechtigt ist jeder österreichische Staatsbürger und jeder Staatsangehörige eines anderen Mitgliedstaates der Europäischen Union, der spätestens am Wahltag das 16. Lebensjahr vollendet hat, vom Wahlrecht nicht ausgeschlossen ist und in der Gemeinde seinen Hauptwohnsitz gemäß Art. 6 Abs. 3 und 4 B-VG hat.“
* **§ 20 Abs 1 NÖ GRWO:** „Wählbar sind alle gemäß § 17 Wahlberechtigten, die spätestens am Wahltag das 18. Lebensjahr vollendet haben“
* **§ 20 Abs 1 NÖ GO:** „Die Mitglieder des Gemeinderates werden von den Wahlberechtigten in der Gemeinde auf Grund des gleichen, unmittelbaren, freien, geheimen und persönlichen Verhältniswahlrechtes für einen Zeitraum von fünf Jahren gewählt (Wahlperiode).“
* **§ 26 NÖ GO:** „Der Bürgermeister wird aus der Mitte der Gemeinderäte vom Gemeinderat gewählt.“
* **§ 20 Abs 5 STROG:** „Die näheren Bestimmungen über das Wahlrecht und das Wahlverfahren enthält die NÖ Gemeinderatswahlordnung 1994, LGBl. 0350.“
* **§ 40 STROG:** „Der Gemeinderat wählt aus seiner Mitte den Bürgermeister.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚NÖ GRWO 1994 §17‘: VfGH vier Treffer (WII2/2024, WII1/2024, WI9/2020, WIV77/2020 ua), VwGH und LVwG nichts. Gelesen sind die Rechtssätze. VfGH 25. 11. 2024, WII2/2024 (ECLI:AT:VFGH:2024:WII2.2024): Nach der geltenden Fassung setzt die Wählbarkeit zum Gemeinderat unter anderem einen Hauptwohnsitz voraus. WII1/2024 betrifft die frühere Rechtslage (ordentlicher Wohnsitz). WI9/2020 lässt den Ausschluss von EU-Bürgern vom Gemeindevorstand unbeanstandet.

## Befunde

* **Den Bürgermeister wählt der Gemeinderat (`noe_buergermeister_vom_gemeinderat`),** in den Gemeinden wie in den Städten mit eigenem Statut.

## Nicht modelliert

Ausschluss und Verurteilungsfolgen (§§ 17, 20 Abs 1 und 2; Eingabe `ausgeschlossen`), Stichtag, Wahlausschreibung (§ 1 Abs 1 nimmt die Städte mit eigenem Statut von der Ausschreibung durch die Landesregierung aus).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 20 NÖ GRWO, §§ 20, 26 NÖ GO, §§ 20, 40 STROG (Gemeindewahl NÖ) | `noe_buergermeister_vom_gemeinderat`, `noe_eu_buerger_waehlen`

namespace AustrianLawLean.NOeGRWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 20 Abs 1 NÖ GO, § 20 Abs 1 STROG. -/
def wahlperiodeJahre : Nat := 5

/-- § 26 NÖ GO, § 40 STROG. -/
def buergermeisterWahl : Wahlorgan := .gemeinderat

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem noe_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem noe_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (Bürgermeister, § 26 NÖ GO, § 40 STROG).** -/
theorem noe_buergermeister_vom_gemeinderat : buergermeisterWahl = .gemeinderat := rfl

end AustrianLawLean.NOeGRWO.Wahlrecht
