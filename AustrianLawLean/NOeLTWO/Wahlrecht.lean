import AustrianLawLean.Wahlen.Waehler

/-!
# NÖ Landtagswahlordnung: Wahlrecht und Wählbarkeit (§§ 21, 41; § 3 NÖ Landesbürgerevidenzengesetz)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. NÖ Landtagswahlordnung 1992 (Gesetzesnummer `20000067`, Art 1). Dokumentnummern: § 21 `LNO40060718`, § 41 `LNO40023342`; § 3 NÖ Landesbürgerevidenzengesetz 2019 (Gesetzesnummer `20001225`) `LNO40060915`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 21 Abs 1 NÖ LWO:** „Wahlberechtigt ist jeder österreichische Staatsbürger, der spätestens am Tag der Wahl das 16. Lebensjahr vollendet hat, vom Wahlrecht nicht ausgeschlossen ist und in einer Gemeinde des Landes Niederösterreich seinen Hauptwohnsitz gemäß Art. 6 Abs. 3 und 4 B-VG hat beziehungsweise gemäß § 3 Abs. 1 NÖ Landesbürgerevidenzengesetz 2019, LGBl. Nr. 27/2019 in der geltenden Fassung, als Auslandsniederösterreicher in die Landes-Wählerevidenz eingetragen ist.“
* **§ 41 Abs 1 NÖ LWO:** „Wählbar sind alle gemäß § 21 wahlberechtigten Männer und Frauen, die am Tag der Wahl das 18. Lebensjahr vollendet haben“
* **§ 3 Abs 1 NÖ LEvG:** „werden auf Antrag für die Dauer ihres Auslandsaufenthaltes, längstens jedoch für einen Zeitraum von 10 Jahren ab Verlegung ihres Hauptwohnsitzes gemäß Art. 6 Abs. 3 und 4 B-VG, in die Landes-Wählerevidenz der Gemeinde eingetragen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚NÖ LWO §21‘ und ‚NÖ LWO 1992 §21‘: LVwG Niederösterreich LVwG-W-1/001-2017 vom 27. 12. 2017 (ECLI:AT:LVWGNI:2017:LVwG.W.1.001.2017), VfGH und VwGH nichts. Gelesen sind die Rechtssätze; sie betreffen den früheren Begriff des ordentlichen Wohnsitzes und die Mitwirkung im Verfahren auf Streichung aus dem Wählerverzeichnis, nicht die modellierte Fassung.

## Befunde

* **Auslandsniederösterreicher wählen und können gewählt werden (`ausland_mit_eintragung`):** Nach dem Wortlaut von § 41 sind alle nach § 21 Wahlberechtigten wählbar, also auch die eingetragenen.
* **Ohne Antrag nicht (`ausland_ohne_eintragung_nicht`).**

## Nicht modelliert

Die Voraussetzungen der Eintragung über die Zehnjahresfrist hinaus (etwa die Verlegung von Niederösterreich aus) sind Eingabe (`eingetragen`, `jahreImAusland`), Ausschluss und Verurteilungsfolgen (§§ 22 bis 24, 41 Abs 1 und 2) ebenfalls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 41 NÖ LWO, § 3 NÖ LEvG (Wahlrecht, Auslandsniederösterreicher) | `ausland_mit_eintragung`, `ausland_ohne_eintragung_nicht`

namespace AustrianLawLean.NOeLTWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- § 3 Abs 1 LEvG: höchstens zehn Jahre ab Verlegung. -/
def auslandszeitOffen : Option Nat → Bool
  | some j => decide (j ≤ 10)
  | none => false

/-- § 21 Abs 1: wahlberechtigt zum Landtag. -/
def wahlberechtigt (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (16 ≤ w.alter) && !w.ausgeschlossen &&
    (w.hauptwohnsitz || (w.eingetragen && auslandszeitOffen w.jahreImAusland))

/-- § 41 Abs 1: wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  wahlberechtigt w && decide (18 ≤ w.alter)

/-! ## Sätze -/

/-- **Satz (Auslandsniederösterreicher, § 21 Abs 1, § 3 LEvG):** Eingetragen wählen sie bis zum zehnten Jahr. -/
theorem ausland_mit_eintragung :
    wahlberechtigt (Waehler.imAusland 30 10 true) = true ∧ wahlberechtigt (Waehler.imAusland 30 11 true) = false ∧
      waehlbar (Waehler.imAusland 30 10 true) = true := by
  decide

/-- **Satz (Antrag nötig):** Ohne Eintragung wählt niemand aus dem Ausland. -/
theorem ausland_ohne_eintragung_nicht : wahlberechtigt (Waehler.imAusland 30 1 false) = false := by
  decide

/-- **Satz (nie ausgezogen):** Ohne Hauptwohnsitz und ohne Verlegung ins Ausland hilft die Eintragung nicht. -/
theorem eintragung_allein_nicht :
    wahlberechtigt ⟨30, .oesterreich, .ohneHaupt false none, true, false, false⟩ = false := by
  decide

example : waehlbar (Waehler.mitHauptwohnsitz 17 .oesterreich) = false := by decide

end AustrianLawLean.NOeLTWO.Wahlrecht
