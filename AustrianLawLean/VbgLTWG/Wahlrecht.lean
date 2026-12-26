import AustrianLawLean.Wahlen.Waehler

/-!
# Vorarlberger Landtagswahlgesetz: Wahlrecht und Wählbarkeit (§§ 19, 21 LTWG)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Landtagswahlgesetz (Gesetzesnummer `20000072`). Dokumentnummern: § 19 `LVB40000881`, § 21 `LVB40044098`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 19 Abs 1 LTWG:** „Wahlberechtigt ist, wer am Stichtag der Wahl (§ 22 Abs. 1) Landesbürger ist, spätestens am Wahltag das 16. Lebensjahr vollendet hat und nicht vom Wahlrecht ausgeschlossen ist.“
* **§ 19 Abs 2 LTWG:** „Neben Landesbürgern sind auch jene Staatsbürger wahlberechtigt, die unmittelbar vor Verlegung ihres Hauptwohnsitzes ins Ausland Landesbürger waren, sofern am Stichtag a) der Hauptwohnsitz nach wie vor im Ausland begründet ist und b) die Verlegung des Hauptwohnsitzes ins Ausland nicht mehr als zehn Jahre zurückliegt.“
* **§ 21 Abs 1 LTWG:** „Wählbar ist, wer am Stichtag der Wahl (§ 22 Abs. 1) Landesbürger ist, spätestens am Wahltag das 18. Lebensjahr vollendet hat“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Vbg LWG §19‘, ‚LTWG Vbg §19‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Aus dem Ausland wählen, aber nicht gewählt werden (`ausland_waehlt_nicht_waehlbar`):** § 21 Abs 1 verlangt Landesbürger, § 19 Abs 2 erweitert nur das Wahlrecht.

## Nicht modelliert

Wählerverzeichnis, Ausschluss und Verurteilungsfolgen (Eingabe `ausgeschlossen`), Stichtag (§ 22). Wer im Ausland lebt, wählt nur mit Eintragung in die Wählerkartei; das prüft erst `Wahlen.Uebersicht.eintragungErfuellt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 21 LTWG Vorarlberg (Wahlrecht, Auslandsregel) | `ausland_waehlt_nicht_waehlbar`

namespace AustrianLawLean.VbgLTWG.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Landesbürger: Österreicher mit Hauptwohnsitz in Vorarlberg. -/
def landesbuerger (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && w.hauptwohnsitz

/-- § 19 Abs 2: Zehnjahresfrist ab Verlegung. -/
def auslandszeitOffen : Option Nat → Bool
  | some j => decide (j ≤ 10)
  | none => false

/-- § 19: wahlberechtigt zum Landtag. -/
def wahlberechtigt (w : Waehler) : Bool :=
  (landesbuerger w || (w.staatsangehoerigkeit == .oesterreich && auslandszeitOffen w.jahreImAusland)) &&
    decide (16 ≤ w.alter) && !w.ausgeschlossen

/-- § 21 Abs 1: wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  landesbuerger w && decide (18 ≤ w.alter) && !w.ausgeschlossen

/-! ## Sätze -/

/-- **Satz (Auslandsregel, § 19 Abs 2):** Bis zum zehnten Jahr wahlberechtigt, aber nicht wählbar. -/
theorem ausland_waehlt_nicht_waehlbar :
    wahlberechtigt (Waehler.imAusland 30 10 false) = true ∧ wahlberechtigt (Waehler.imAusland 30 11 false) = false ∧
      waehlbar (Waehler.imAusland 30 1 false) = false := by
  decide

example : waehlbar (Waehler.mitHauptwohnsitz 18 .oesterreich) = true := by decide

end AustrianLawLean.VbgLTWG.Wahlrecht
