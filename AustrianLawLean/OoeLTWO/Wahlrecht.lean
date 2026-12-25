import AustrianLawLean.Wahlen.Waehler

/-!
# Oö. Landtagswahlordnung: Wahlrecht und Wählbarkeit (§§ 1, 20, 27 LWO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Oö. Landtagswahlordnung (Gesetzesnummer `10000538`). Dokumentnummern: § 1 `LOO40016372`, § 20 `LOO40021887`, § 27 `LOO40026966`; Art 3 Oö. L-VG (Gesetzesnummer `10000595`).

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 1 Abs 2 Oö. LWO:** „Der Stichtag darf nicht vor dem Tag der Wahlausschreibung und muss am 82. Tag vor dem Wahltag liegen.“
* **§ 20 Abs 1 Oö. LWO:** „Wahlberechtigt sind alle Männer und Frauen, die spätestens am Tag der Wahl das 16. Lebensjahr vollenden und am Stichtag (§ 1 Abs. 2) 1. die österreichische Staatsbürgerschaft besitzen, 2. im Land Oberösterreich ihren Hauptwohnsitz (Art. 6 Abs. 3 und 4 B-VG) im Sinn der melderechtlichen Vorschriften haben und 3. vom Wahlrecht nicht ausgeschlossen sind.“
* **§ 27 Abs 1 Oö. LWO:** „Wählbar sind alle Männer und Frauen, die spätestens am Tag der Wahl das 18. Lebensjahr vollenden und am Stichtag (§ 1 Abs. 2) 1. die österreichische Staatsbürgerschaft besitzen, 2. im Land Oberösterreich ihren Hauptwohnsitz (Art. 6 Abs. 3 und 4 B-VG) im Sinn der melderechtlichen Vorschriften haben und 3. von der Wählbarkeit nicht ausgeschlossen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚OÖ LWO §20‘, ‚Oö. LWO §20‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Kein Wahlrecht aus dem Ausland (`ooe_lt_ohne_hauptwohnsitz_nichts`):** Das Gesetz verlangt den Hauptwohnsitz im Land.

## Nicht modelliert

Wahlausschreibung, Wählerverzeichnis, Ausschluss und Verurteilungsfolgen (Eingabe `ausgeschlossen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 20, 27 Oö. LWO (Wahlrecht, Stichtag) | `ooe_lt_ohne_hauptwohnsitz_nichts`

namespace AustrianLawLean.OoeLTWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- § 1 Abs 2: Tage vor dem Wahltag, an denen der Stichtag liegen muss. -/
def stichtagTageVorWahl : Nat := 82

/-- § 20 Abs 1: wahlberechtigt zum Landtag. -/
def wahlberechtigt (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 27 Abs 1: wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz im Land, § 20 Abs 1 Z 2):** Weder wahlberechtigt noch wählbar. -/
theorem ooe_lt_ohne_hauptwohnsitz_nichts (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

example : wahlberechtigt (Waehler.mitHauptwohnsitz 16 .oesterreich) = true := by decide
example : waehlbar (Waehler.mitHauptwohnsitz 18 .oesterreich) = true := by decide

end AustrianLawLean.OoeLTWO.Wahlrecht
