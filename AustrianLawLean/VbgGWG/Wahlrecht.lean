import AustrianLawLean.Wahlen.Waehler

/-!
# Vorarlberger Gemeindewahlgesetz: Wahlrecht, Periode, Bürgermeister (§§ 2, 7, 8, 9 GWG; § 35 Gemeindegesetz)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Gemeindewahlgesetz (Gesetzesnummer `20000075`). Dokumentnummern: § 2 `LVB40035795`, § 7 `LVB40000973`, § 8 `LVB40035797`, § 9 `LVB40035798`; Gemeindegesetz (Gesetzesnummer `20000047`) § 35 `LVB40000667`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 2 Abs 1 GWG:** „Der Bürgermeister ist von den Wahlberechtigten aufgrund des gleichen, unmittelbaren, geheimen und persönlichen Mehrheitswahlrechtes zu wählen.“
* **§ 7 GWG:** „Wahlberechtigt ist, wer am Stichtag der Wahl (§ 10 Abs. 1) Landesbürger oder ausländischer Unionsbürger ist, in der betreffenden Gemeinde seinen Hauptwohnsitz hat, spätestens am Wahltag das 16. Lebensjahr vollendet hat und nicht vom Wahlrecht ausgeschlossen ist.“
* **§ 8 GWG:** „Vom Wahlrecht sind Personen ausgeschlossen, a) bei denen die Gründe des § 20 des Landtagswahlgesetzes vorliegen oder b) die sich am Stichtag der Wahl (§ 10 Abs. 1) noch nicht ein Jahr in der Gemeinde aufhalten, wenn der Aufenthalt offensichtlich nur vorübergehend ist.“
* **§ 9 Abs 1 GWG:** „In die Gemeindevertretung ist jeder Landesbürger oder ausländische Unionsbürger wählbar, der am Stichtag der Wahl (§ 10 Abs. 1) in der betreffenden Gemeinde seinen Hauptwohnsitz hat“
* **§ 35 Abs 1 Gemeindegesetz:** „Die Funktionsdauer der Gemeindevertretung beträgt fünf Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚Vbg GdWG §7‘, ‚GWG Vbg §7‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

## Befunde

* **Kurzer, nur vorübergehender Aufenthalt (`vbg_kurz_voruebergehend_nicht`):** kein Wahlrecht; § 9 über die Wählbarkeit nennt diesen Ausschluss nicht, das Modell behandelt sie getrennt.

## Nicht modelliert

Wählbarkeit zum Bürgermeister (§ 9 Abs 3), Ausnahmen der direkten Bürgermeisterwahl (§ 2 Abs 1 Satz 2), Ausschluss nach dem Landtagswahlgesetz (Eingabe `ausgeschlossen`), § 9 Abs 2 für Unionsbürger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 7, 8, 9 GWG, § 35 Gemeindegesetz (Gemeindewahl Vorarlberg) | `vbg_kurz_voruebergehend_nicht`, `vbg_eu_buerger_waehlen`

namespace AustrianLawLean.VbgGWG.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz && !w.nurVoruebergehend

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz

/-- § 35 Abs 1 Gemeindegesetz. -/
def wahlperiodeJahre : Nat := 5

/-- § 2 Abs 1 (mit Ausnahmen). -/
def buergermeisterWahl : Wahlorgan := .volk

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem vbg_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem vbg_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (§ 8 lit b):** Unter einem Jahr und offensichtlich nur vorübergehend: kein Wahlrecht. -/
theorem vbg_kurz_voruebergehend_nicht :
    wahlberechtigt { Waehler.mitHauptwohnsitz 30 .oesterreich with nurVoruebergehend := true } = false := by
  decide

end AustrianLawLean.VbgGWG.Wahlrecht
