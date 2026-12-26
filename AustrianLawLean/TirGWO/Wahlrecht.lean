import AustrianLawLean.Wahlen.Waehler

/-!
# Tiroler und Innsbrucker Wahlordnung: Wahlrecht, Periode, Bürgermeister (§§ 1, 7, 8 TGWO; §§ 1, 3, 5, 6 IWO; § 27 TGO)

Fassung: RIS, Fassung vom 25. Dezember 2026, CC BY 4.0. Tiroler Gemeindewahlordnung 1994 (Gesetzesnummer `20000186`). Dokumentnummern: § 1 `LTI40055530`, § 7 `LTI40040064`, § 8 `LTI40033487`; Innsbrucker Wahlordnung 2011 (Gesetzesnummer `20000498`) § 1 `LTI40049607`, § 3 `LTI40055585`, § 5 `LTI40049275`, § 6 `LTI40049276`; Tiroler Gemeindeordnung 2001 (Gesetzesnummer `20000101`) § 27 `LTI40016992`.

Das Modell fragt das geltende Recht ab; frühere Fassungen und Wahltage davor sind nicht erfasst.

Zitate:
* **§ 7 Abs 1 TGWO:** „Zur Wahl des Gemeinderates und zur Wahl des Bürgermeisters wahlberechtigt ist jeder Unionsbürger, der a) in der Gemeinde seinen Hauptwohnsitz hat, es sei denn, dass er sich noch nicht ein Jahr in der Gemeinde aufhält und sein Aufenthalt offensichtlich nur vorübergehend ist, b) vom Wahlrecht nicht ausgeschlossen ist und c) spätestens am Tag der Wahl das 16. Lebensjahr vollendet hat.“
* **§ 8 Abs 1 TGWO:** „In den Gemeinderat wählbar ist jeder Unionsbürger, der a) in der Gemeinde seinen Hauptwohnsitz hat, es sei denn, dass er sich noch nicht ein Jahr in der Gemeinde aufhält und sein Aufenthalt offensichtlich nur vorübergehend ist, b) von der Wählbarkeit nicht ausgeschlossen ist und c) spätestens am Tag der Wahl das 18. Lebensjahr vollendet hat.“
* **§ 5 Abs 1 IWO:** „Zur Wahl des Gemeinderates und zur Wahl des Bürgermeisters wahlberechtigt ist jeder Unionsbürger, der a) in der Stadt seinen Hauptwohnsitz hat, es sei denn, dass er sich noch nicht ein Jahr in der Stadt aufhält und sein Aufenthalt offensichtlich nur vorübergehend ist“
* **§ 27 Abs 1 TGO:** „Die Funktionsperiode des Gemeinderates, des Gemeindevorstandes und des Bürgermeisters beträgt sechs Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 25. Dezember 2026 im RIS beim VfGH, VwGH und bei den Landesverwaltungsgerichten abgefragt: ‚TGWO 1994 §7‘, ‚Tir GdWO 1994 §7‘, ‚Innsbrucker WahlO 2011 §5‘. Gefunden: nichts. Andere Schreibweisen der Norm sind damit nicht ausgeschlossen.

VfGH 18. 9. 2024, W I 1/2024 (ECLI:AT:VFGH:2024:WI1.2024), Leitsatz gelesen: Die Anfechtung der Innsbrucker Gemeinderats- und Bürgermeisterwahl 2024 blieb ohne Erfolg; die direkte Wahl des Bürgermeisters ist durch eine Verfassungsbestimmung der Wahlordnung verfassungskonform angeordnet.

## Befunde

* **Kurzer, nur vorübergehender Aufenthalt (`tir_kurz_voruebergehend_nicht`):** Trotz Hauptwohnsitz kein Wahlrecht, in Tirol und in Innsbruck.
* **Unionsbürger ohne österreichische Staatsbürgerschaft wählen mit (`tir_eu_buerger_waehlen`).**

## Nicht modelliert

Die zusätzliche Voraussetzung für Unionsbürger, die noch keine fünf Jahre in Österreich sind (§ 8 Abs 1 letzter Satz), die Wählbarkeit zum Bürgermeister (§ 8 Abs 2), Ausschluss und Verurteilungsfolgen (Eingabe `ausgeschlossen`), Ausnahmen der direkten Bürgermeisterwahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 TGWO, §§ 5, 6 IWO, § 27 TGO (Gemeindewahl Tirol und Innsbruck) | `tir_kurz_voruebergehend_nicht`, `tir_innsbruck_gleich`

namespace AustrianLawLean.TirGWO.Wahlrecht

open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit staatsbuergerOderEu)
open AustrianLawLean.Wahlen

/-- Wahlberechtigt zum Gemeinderat. -/
def wahlberechtigt (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz && !w.nurVoruebergehend

/-- In den Gemeinderat wählbar. -/
def waehlbar (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz && !w.nurVoruebergehend

/-- § 5 Abs 1 IWO: wahlberechtigt in Innsbruck. -/
def wahlberechtigtInnsbruck (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (16 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz &&
    !w.nurVoruebergehend

/-- § 6 Abs 1 IWO: in den Gemeinderat von Innsbruck wählbar. -/
def waehlbarInnsbruck (w : Waehler) : Bool :=
  staatsbuergerOderEu w.staatsangehoerigkeit && decide (18 ≤ w.alter) && !w.ausgeschlossen && w.hauptwohnsitz &&
    !w.nurVoruebergehend

/-- § 27 Abs 1 TGO, § 3 Abs 1 IWO: sechs Jahre. -/
def wahlperiodeJahre : Nat := 6

/-- § 1 Abs 3 TGWO und IWO (mit Ausnahmen). -/
def buergermeisterWahl : Wahlorgan := .volk

/-! ## Sätze -/

/-- **Satz (ohne Hauptwohnsitz):** Ein weiterer Wohnsitz reicht weder zum Wählen noch zum Gewähltwerden. -/
theorem tir_weiterer_wohnsitz_reicht_nicht (w : Waehler) (h : w.hauptwohnsitz = false) :
    wahlberechtigt w = false ∧ waehlbar w = false := by
  simp [wahlberechtigt, waehlbar, h]

/-- **Satz (Unionsbürger):** Wie Österreicher, Drittstaatsangehörige nicht. -/
theorem tir_eu_buerger_waehlen :
    wahlberechtigt (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      waehlbar (Waehler.mitHauptwohnsitz 30 .euMitgliedstaat) = true ∧
      wahlberechtigt (Waehler.mitHauptwohnsitz 30 .andere) = false := by
  decide

/-- **Satz (§ 7 Abs 1 lit a):** Hauptwohnsitz, aber unter einem Jahr und offensichtlich nur vorübergehend: kein Wahlrecht. -/
theorem tir_kurz_voruebergehend_nicht :
    wahlberechtigt { Waehler.mitHauptwohnsitz 30 .oesterreich with nurVoruebergehend := true } = false ∧
      wahlberechtigtInnsbruck { Waehler.mitHauptwohnsitz 30 .oesterreich with nurVoruebergehend := true } = false := by
  decide

/-- **Satz (Innsbruck):** Dieselben Voraussetzungen wie im übrigen Tirol. -/
theorem tir_innsbruck_gleich (w : Waehler) :
    wahlberechtigtInnsbruck w = wahlberechtigt w ∧ waehlbarInnsbruck w = waehlbar w := ⟨rfl, rfl⟩

end AustrianLawLean.TirGWO.Wahlrecht
