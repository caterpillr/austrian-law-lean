import AustrianLawLean.Wahlen.Waehler

/-!
# Steiermärkische Landtags-Wahlordnung: Wahlrecht und Wählbarkeit (§§ 20, 37 LTWO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Landtags-Wahlordnung 2004 (Gesetzesnummer `20000768`). Dokumentnummern: § 20 `LST40024623`, § 37 `LST40031769`; Art 3 L-VG 2010 (Gesetzesnummer `20000229`).

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 20 Abs 1 LTWO:** „Wahlberechtigt sind alle Landesbürger, die spätestens am Wahltag das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind.“
* **§ 37 Abs 1 LTWO:** „Wählbar sind alle Landesbürger, die spätestens am Wahltag das 18. Lebensjahr vollendet haben, in der Gemeinde den Hauptwohnsitz haben und von der Wählbarkeit nicht ausgeschlossen sind.“
* **Art 3 L-VG:** „Österreichische Staatsbürgerinnen und Staatsbürger, die in der Steiermark ihren Hauptwohnsitz haben, sind Landesbürgerinnen und Landesbürger.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Stmk LWO §20‘, ‚LTWO Stmk §20‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Landesbürger heißt Hauptwohnsitz (`stmk_lt_ohne_hauptwohnsitz_nichts`):** Wer keinen Hauptwohnsitz in der Steiermark hat, ist kein Landesbürger.

## Nicht modelliert

Wählerverzeichnis, Ausschluss und Verurteilungsfolgen (§§ 21, 37 Abs 2 bis 4; Eingabe `ausgeschlossen`), Stichtag (§ 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 37 LTWO Steiermark, Art 3 L-VG (Wahlrecht) | `stmk_lt_ohne_hauptwohnsitz_nichts`

namespace AustrianLawLean.StmkLTWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Art 3 L-VG: Landesbürger sind Österreicher mit Hauptwohnsitz in der Steiermark. -/
def landesbuerger (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && w.hauptwohnsitz

/-- § 20 Abs 1: wahlberechtigt zum Landtag. -/
def wahlberechtigt (w : Waehler) : Bool :=
  landesbuerger w && decide (16 ≤ w.alter) && !w.ausgeschlossen

/-- § 37 Abs 1: wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  landesbuerger w && decide (18 ≤ w.alter) && !w.ausgeschlossen

/-! ## Sätze -/

/-- **Satz (Landesbürger, § 20 Abs 1, Art 3 L-VG):** Ohne Hauptwohnsitz im Land weder wahlberechtigt noch wählbar. -/
theorem stmk_lt_ohne_hauptwohnsitz_nichts (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, landesbuerger, h]

example : wahlberechtigt (Waehler.mitHauptwohnsitz 16 .oesterreich) = true := by decide
example : waehlbar (Waehler.mitHauptwohnsitz 18 .oesterreich) = true := by decide

end AustrianLawLean.StmkLTWO.Wahlrecht
