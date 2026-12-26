import AustrianLawLean.BgldGWO.Wahlrecht
import AustrianLawLean.Wahlen.Waehler

/-!
# Landtagswahlordnung Burgenland: Wahlrecht und Wählbarkeit (§§ 20, 22, 24 LTWO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Landtagswahlordnung 1995 des Burgenlandes (Gesetzesnummer `10000427`). Dokumentnummern: § 20 `LBG40024369`, § 22 `LBG40024371`, § 24 `LBG40005517`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 20 Abs 1 LTWO:** „Wahlberechtigt sind alle Personen, die die österreichische Staatsbürgerschaft besitzen, die am Wahltag das 16. Lebensjahr vollendet haben, vom Wahlrecht nicht ausgeschlossen sind und in einer Gemeinde des Burgenlandes den Wohnsitz (§ 24) haben.“
* **§ 22 LTWO:** „Wählbar sind alle Personen, die die österreichische Staatsbürgerschaft besitzen, am Wahltag das 18. Lebensjahr vollendet haben, vom Wahlrecht (§ 21) oder von der Wählbarkeit nicht ausgeschlossen sind (§ 22a) und in einer Gemeinde des Burgenlandes ihren Wohnsitz (§ 24) haben.“
* **§ 24 Abs 2 LTWO:** „Der Wohnsitz einer Person im Sinne dieses Gesetzes ist jedenfalls an dem Ort begründet, an dem sie ihren Hauptwohnsitz hat.“
* **§ 24 Abs 3 LTWO:** „Liegt ein Hauptwohnsitz im Burgenland nicht vor, so ist der Wohnsitz einer Person im Sinne dieses Gesetzes auch an dem Ort begründet, an dem sie sich in der erweislichen oder aus den Umständen hervorgehenden Absicht niedergelassen hat, diesen zu einem Mittelpunkt ihrer wirtschaftlichen, beruflichen, familiären oder gesellschaftlichen Lebensverhältnisse zu machen, wobei zumindest zwei dieser Kriterien erfüllt sein müssen.“ (Satz 2: Es genügt, dass der Ort nur bis auf weiteres zu diesem Mittelpunkt frei gewählt worden ist.)
* **§ 24 Abs 4 LTWO:** „Ein Wohnsitz gilt jedenfalls dann nicht als begründet, wenn 1. der Aufenthalt a) bloß der Erholung oder Wiederherstellung der Gesundheit dient oder b) lediglich zu Urlaubszwecken gewählt wurde oder c) aus anderen Gründen offensichtlich nur vorübergehend ist oder 2. die Person in der Gemeinde nach melderechtlichen Vorschriften nicht gemeldet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Bgld LTWO §20‘ (nichts) und ‚Bgld LTWO §24‘ (LVwG drei Treffer, VfGH und VwGH nichts). Gelesen sind die beiden Rechtssätze des LVwG Burgenland vom 11. 10. 2021 (ECLI:AT:LVWGBU:2021:E.G17.09.2021.002.008), zum Wohnsitz nach § 17 Abs 2 GemWO und § 24 Abs 3 LTWO: Er verlangt qualitative Beziehungen, nicht bloß die Dauer der Anwesenheit, und kann an mehreren Orten bestehen.

VfGH 17. 6. 2025, W IV 1/2025 (ECLI:AT:VFGH:2025:WIV1.2025), Volltext gelesen, zu § 24 Abs 3 LTWO: Dem Landesverwaltungsgericht Burgenland war nicht entgegenzutreten, das bei einem Nebenwohnsitz beim Vater »lediglich familiäre, nicht aber wirtschaftliche, berufliche oder gesellschaftliche Anknüpfungspunkte« und damit keine zwei Kriterien annahm (`nur_familie_reicht_nicht`).

## Befunde

* **Ein weiterer Wohnsitz reicht (`weiterer_wohnsitz_reicht`):** Ohne Hauptwohnsitz im Land genügt ein Wohnsitz nach § 24 Abs 3.
* **Nur Familie genügt nicht (`nur_familie_reicht_nicht`):** Ein Nebenwohnsitz beim Vater ohne Arbeit, Geschäft oder Vereinsleben dort gibt kein Wahlrecht.
* **Ferienwohnung reicht nicht (`ferienwohnung_reicht_nicht`):** Erholung oder Urlaub schließt den Wohnsitz aus (§ 24 Abs 4).

## Nicht modelliert

Die Eintragung in das Wählerverzeichnis (§ 24 Abs 1, 5 und 6), Beginn und Ende des Ausschlusses (§§ 21, 22a) und der Stichtag (§ 1 Abs 3); ob eine Person ausgeschlossen ist, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22, 24 LTWO Burgenland (Wahlrecht, Wohnsitz) | `weiterer_wohnsitz_reicht`, `ferienwohnung_reicht_nicht`

namespace AustrianLawLean.BgldLTWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 24 Abs 3 und 4: Zählt ein weiterer Wohnsitz (kein Hauptwohnsitz im Burgenland)? Die Regel ist wortgleich mit § 17 Abs 2
    und 3 GemWO; gerechnet wird sie in `BgldGWO.Wahlrecht.wohnsitzBegruendet`. -/
def weitererWohnsitzZaehlt (a : BgldGWO.Wahlrecht.Wohnsitzangaben) : Wertung :=
  BgldGWO.Wahlrecht.wohnsitzBegruendet { a with hauptwohnsitz := false }

/-- § 20 Abs 1: wahlberechtigt zum Landtag. -/
def wahlberechtigt (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (16 ≤ w.alter) && !w.ausgeschlossen &&
    (w.hauptwohnsitz || w.weitererWohnsitz)

/-- § 22: wählbar zum Landtag. -/
def waehlbar (w : Waehler) : Bool :=
  w.staatsangehoerigkeit == .oesterreich && decide (18 ≤ w.alter) && !w.ausgeschlossen &&
    (w.hauptwohnsitz || w.weitererWohnsitz)

/-! ## Sätze -/

/-- **Satz (weiterer Wohnsitz, § 24 Abs 3):** Er reicht zum Wählen und Gewähltwerden. -/
theorem weiterer_wohnsitz_reicht :
    wahlberechtigt (Waehler.nurWeitererWohnsitz 16 .oesterreich) = true ∧
      waehlbar (Waehler.nurWeitererWohnsitz 18 .oesterreich) = true ∧
      weitererWohnsitzZaehlt ⟨false, true, .ja, 2, false, .nein, true⟩ = .ja := by
  decide

/-- **Satz (nur Familie, § 24 Abs 3; VfGH W IV 1/2025):** Ein einziger Lebensbereich genügt nicht. -/
theorem nur_familie_reicht_nicht : weitererWohnsitzZaehlt ⟨false, true, .ja, 1, false, .nein, true⟩ = .nein := by
  decide

/-- **Satz (Ferienwohnung, § 24 Abs 4):** Ein Aufenthalt zu Erholung oder Urlaub oder ohne Meldung zählt nicht. -/
theorem ferienwohnung_reicht_nicht :
    weitererWohnsitzZaehlt ⟨false, true, .ja, 4, true, .nein, true⟩ = .nein ∧
      weitererWohnsitzZaehlt ⟨false, true, .ja, 4, false, .nein, false⟩ = .nein := by
  decide

example : wahlberechtigt (Waehler.mitHauptwohnsitz 15 .oesterreich) = false := by decide

end AustrianLawLean.BgldLTWO.Wahlrecht
