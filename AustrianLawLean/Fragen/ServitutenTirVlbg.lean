import AustrianLawLean.TirWWSG.Verfahren
import AustrianLawLean.TirWWSG.Holzbezug
import AustrianLawLean.VlbgSAG.Verfahren

/-!
# Fragen: Holzbezugsrechte und Trennung von Wald und Weide in Tirol und Vorarlberg

Beispielfragen an die Module `TirWWSG.Holzbezug`, `TirWWSG.Verfahren` und `VlbgSAG.Verfahren` (Wald- und Weideservitutengesetz Tirol,
Servituten-Ablösungsgesetz Vorarlberg). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ServitutenTirVlbg

/-- **Frage:** Sie haben in Tirol ein Recht auf Holz für den Wiederaufbau nach einem Brand und melden den Schaden dem Verpflichteten
erst Monate später. Ist Ihr Holzanspruch dann verloren?
    **Antwort:** Nein, der Gesetzestext nimmt Ihnen den Anspruch nicht. Sie müssen dann aber beweisen, welche Schäden vom Brand
stammen, und im Zweifel einen Abzug für spätere Schäden hinnehmen. Melden sollten Sie innerhalb von vier Wochen ab Kenntnis (§ 35
Abs 1 Wald- und Weideservitutengesetz). Haben Sie den Bau inzwischen ohne das Holzrecht wiederhergestellt, können Sie das verbaute
oder ersparte Holz nicht mehr nachfordern (§ 36). -/
theorem frage_tir_spaete_meldung :
    AustrianLawLean.TirWWSG.Holzbezug.meldeFolge ⟨2026, 6, 1⟩ ⟨2026, 10, 1⟩ = some .beweislastUndAbzug := by
  decide +kernel

/-- **Frage:** Sie kaufen in Tirol ein Gut mit Holzbezugsrecht. Der Vorgänger hat Holz für 30 Jahre im Voraus bezogen, mehr
als die Urkunde erlaubt, und im Grundbuch steht davon nichts. Kann man Ihnen alle 30 Jahre entgegenhalten?
    **Antwort:** Nein, ohne Eintrag im Grundbuch höchstens 20 Jahre (§ 33 Abs 1 Wald- und Weideservitutengesetz). -/
theorem frage_tir_vorausbezug :
    AustrianLawLean.TirWWSG.Holzbezug.entgegenhaltbarJahre ⟨2026, 6, 1⟩ true false 30 = some 20 := by
  decide

/-- **Frage:** Ein Verfahren wurde in Tirol im Juni 2026 eingeleitet. Geplant ist eine Rodung von genau 20 Hektar zusammenhängendem Wald, um reine Weide zu schaffen. Braucht die
Trennung von Wald und Weide deshalb eine Umweltverträglichkeitsprüfung?
    **Antwort:** Nein, erst bei mehr als 20 Hektar zusammenhängender Fläche (§ 38a Abs 3 Wald- und Weideservitutengesetz). -/
theorem frage_tir_uvp_20ha :
    AustrianLawLean.TirWWSG.Verfahren.uvpPflichtig ⟨2026, 6, 1⟩ true 200000 = some false := by
  decide

/-- **Frage:** Ihnen wurde in Vorarlberg am 2. März 2026 mitgeteilt, dass eine Trennung von Wald und Weide geplant ist, und Sie sind der
Naturschutzanwalt. Können Sie noch am 13. April 2026 die Feststellung beantragen, ob eine Umweltverträglichkeitsprüfung nötig ist?
    **Antwort:** Ja, die sechs Wochen ab Zustellung enden an diesem Tag (§ 43b Abs 2 Servituten-Ablösungsgesetz). -/
theorem frage_vlbg_antrag :
    AustrianLawLean.VlbgSAG.Verfahren.antragEnde ⟨2026, 3, 2⟩ = some ⟨2026, 4, 13⟩ := by
  decide +kernel

/-- **Frage:** Ihre Standortgemeinde in Vorarlberg ist mit der Feststellung nicht einverstanden, dass keine Umweltverträglichkeitsprüfung
nötig ist. Kann die Gemeinde dagegen nach diesem Gesetz Beschwerde erheben?
    **Antwort:** Das ist offen: Das Gesetz nennt dafür nur den Naturschutzanwalt und anerkannte Umweltorganisationen als
beschwerdeberechtigt. Ist die Gemeinde selbst Eigentümerin oder Nutzungsberechtigte der Liegenschaften, bleiben ihre Rechte als Partei
davon unberührt (§ 43b Abs 3 und § 43g Abs 1 Servituten-Ablösungsgesetz). -/
theorem frage_vlbg_gemeinde :
    AustrianLawLean.VlbgSAG.Verfahren.beschwerde ⟨2026, 6, 1⟩ .uvpFeststellung .standortgemeinde ⟨.ja, .ja, .ja, .ja⟩ = none := by
  decide

/-- **Frage:** Ein Verfahren zur Ablösung eines Weiderechts in Vorarlberg wurde am 1. September 2025 eingeleitet. Kann sich die Behörde
mit ihrem Plan beliebig viel Zeit lassen?
    **Antwort:** Nein, er muss ohne unnötigen Aufschub und spätestens bis 1. September 2028 ergehen (§ 43 Abs 1
Servituten-Ablösungsgesetz). -/
theorem frage_vlbg_plan_drei_jahre :
    AustrianLawLean.VlbgSAG.Verfahren.planEnde ⟨2025, 9, 1⟩ = some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2028, 9, 1⟩)) := by
  decide +kernel

end AustrianLawLean.Fragen.ServitutenTirVlbg
