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

/-- **Frage:** In einem Verfahren zur Ablösung eines Weiderechts in Vorarlberg ist kein Übereinkommen zustande gekommen, und der Plan
ist seit dem 2. März 2026 im Internet veröffentlicht. Fällt Ihre Einwendung am 17. März 2026 noch in diese Veröffentlichung?
    **Antwort:** Nein. Die Veröffentlichung dauert 14 Tage, also längstens bis 16. März 2026. Ob eine spätere Einwendung noch berücksichtigt
wird, sagt das Gesetz nicht. Nächster Schritt: Reichen Sie sie trotzdem sofort ein (§ 43 Abs 4 Servituten-Ablösungsgesetz). -/
theorem frage_vlbg_einwendung :
    AustrianLawLean.VlbgSAG.Verfahren.einwendungInVeroeffentlichung ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ein Verfahren zur Ablösung eines Weiderechts in Vorarlberg wurde am 1. September 2025 eingeleitet. Kann sich die Behörde
mit ihrem Plan beliebig viel Zeit lassen?
    **Antwort:** Nein, er muss ohne unnötigen Aufschub und spätestens bis 1. September 2028 ergehen (§ 43 Abs 1
Servituten-Ablösungsgesetz). -/
theorem frage_vlbg_plan_drei_jahre :
    AustrianLawLean.VlbgSAG.Verfahren.planEnde ⟨2025, 9, 1⟩ = some (.am (AustrianLawLean.Grundlagen.Datum.toTag ⟨2028, 9, 1⟩)) := by
  decide +kernel

end AustrianLawLean.Fragen.ServitutenTirVlbg
