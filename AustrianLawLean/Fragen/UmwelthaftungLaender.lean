import AustrianLawLean.Umwelthaftung.Anwendung
import AustrianLawLean.BgldUHG.Anwendung
import AustrianLawLean.StmkUHG.Anwendung

/-!
# Fragen: Umwelthaftung in Burgenland und Steiermark

Beispielfragen an die Module von AP umwelthaftung-laender-uhg. Die Antworten gelten im Modell (siehe Dateikopf
der Module), mit Stand der Fassungen aus dem Dateikopf. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UmwelthaftungLaender

/-! ## Umwelthaftung in den Ländern -/

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Umwelthaftung

/-- **Frage:** Müssen Sie im Burgenland nach dem Umwelthaftungsgesetz einen Schaden sanieren, den Sie 2005 durch eine Emission verursacht haben?
    **Antwort:** Nach diesem Gesetz nicht. Es gilt nicht für Schäden aus Emissionen vor dem 12. Jänner 2010 (§ 16 Abs 2 Z 1 Bgld. UHG).
Andere Vorschriften können trotzdem gelten. -/
theorem frage_bgld_altschaden :
    AustrianLawLean.BgldUHG.Anwendung.anwendung ⟨⟨2005, 6, 1⟩, none, .offen, ⟨2026, 12, 29⟩⟩ = .nichtVorInkraft := by
  decide

/-- **Frage:** Ihr Betrieb in der Steiermark wurde im Dezember 2009 unzweifelhaft stillgelegt, und im März 2010 tritt aus ihm Schadstoff aus. Gilt das
Umwelthaftungsgesetz für Sie?
    **Antwort:** Nein. Das Gesetz gilt nicht, wenn die Tätigkeit schon vor dem 11. Februar 2010 unzweifelhaft beendet war (§ 17 Z 2 Stmk. UHG). -/
theorem frage_stmk_stilllegung :
    AustrianLawLean.StmkUHG.Anwendung.anwendung ⟨⟨2010, 3, 1⟩, some ⟨2009, 12, 31⟩, .ja, ⟨2026, 12, 29⟩⟩ =
      .nichtTaetigkeitVorInkraftBeendet := by
  decide

/-- **Frage:** Ihr Betrieb in der Steiermark endete 2009, aber es ist nicht sicher, ob er wirklich beendet war, und 2015 tritt Schadstoff aus. Gilt das
Umwelthaftungsgesetz für Sie?
    **Antwort:** Das ist nicht geklärt. Nur wenn die Tätigkeit unzweifelhaft vor dem 11. Februar 2010 beendet war, fällt der Schaden heraus
(§ 17 Z 2 Stmk. UHG). -/
theorem frage_stmk_offen :
    AustrianLawLean.StmkUHG.Anwendung.anwendung ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .offen, ⟨2026, 12, 29⟩⟩ = .offen := by
  decide

/-- **Frage:** Sie verweigern in der Steiermark der Behörde eine Auskunft zu einem Umweltschaden, und die Tat ist zugleich gerichtlich strafbar. Droht
Ihnen zusätzlich eine Verwaltungsstrafe nach dem Umwelthaftungsgesetz?
    **Antwort:** Nein. Ist die Tat gerichtlich strafbar, gibt es keine Verwaltungsstrafe (§ 22 Abs 1 VStG). Das gilt seit 2014, auch wenn das
Steiermärkische Gesetz selbst diesen Satz nicht mehr enthält. -/
theorem frage_stmk_auskunft_gerichtlich :
    AustrianLawLean.StmkUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .ja =
      .keineGerichtsvorbehalt := by
  decide

/-- **Frage:** Sie verweigern in der Steiermark der Behörde eine Auskunft zu einem Umweltschaden. Wie hoch kann die Strafe sein?
    **Antwort:** Bis zu 15 000 Euro, wenn das Umwelthaftungsgesetz für Ihren Fall gilt und die Tat nicht gerichtlich strafbar ist (§ 15 Abs 2
Stmk. UHG). Für Schäden aus der Zeit vor dem 11. Februar 2010 gilt es nicht. -/
theorem frage_stmk_auskunft_strafe :
    AustrianLawLean.StmkUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .nein =
      .rahmenBisZu 15000 := by
  decide

/-- **Frage:** Sie verweigern im Burgenland der Behörde eine Auskunft zu einem Umweltschaden, und die Tat ist zugleich gerichtlich strafbar. Droht Ihnen
zusätzlich eine Verwaltungsstrafe nach dem Umwelthaftungsgesetz?
    **Antwort:** Nein. Das Burgenländische Gesetz sieht in diesem Fall ausdrücklich keine Verwaltungsstrafe vor (§ 14 Abs 4 Bgld. UHG). -/
theorem frage_bgld_gerichtsvorbehalt :
    AustrianLawLean.BgldUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .ja =
      .keineGerichtsvorbehalt := by
  decide

end AustrianLawLean.Fragen.UmwelthaftungLaender
