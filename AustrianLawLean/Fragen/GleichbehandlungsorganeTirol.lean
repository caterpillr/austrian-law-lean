import AustrianLawLean.TirGlBG.Kommissionen

/-!
# Fragen: Gleichbehandlungsorgane in Tirol

Beispielfragen an das Modul `TirGlBG.Kommissionen`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GleichbehandlungsorganeTirol

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage (Tirol):** Die Antidiskriminierungsbeauftragte hat einer Tiroler Gemeinde einen Vorschlag zur Gleichbehandlung
übermittelt, die Gemeinde hat nach vier Monaten geantwortet. War das rechtzeitig?
    **Antwort:** Nein. Die Antwort muss in angemessener Frist kommen, längstens aber binnen drei Monaten
    (§ 78 Abs 1 lit d Tir. GlBG). -/
theorem frage_tir_antwort :
    AustrianLawLean.TirGlBG.antwortRechtzeitigTir ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ .ja = some .nein := by
  decide +kernel

/-- **Frage (Tirol):** Die Gleichbehandlungskommission der Stadt Innsbruck hat unter Mitgliedern und Ersatzmitgliedern nur eine
Frau (stimmberechtigt). Reicht das?
    **Antwort:** Nein. In Innsbruck sind mindestens zwei Frauen vorgeschrieben, beim Land vier und in den übrigen Gemeinden drei
    (§§ 39 Abs 5, 57 Abs 3 und 58 Abs 3 Tir. GlBG). -/
theorem frage_tir_kommission :
    AustrianLawLean.TirGlBG.kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 1 1 = some [.zuWenigFrauen] ∧
    AustrianLawLean.TirGlBG.kommissionMaengelTir ⟨2027, 1, 4⟩ .innsbruck 2 1 = some [] ∧
    AustrianLawLean.TirGlBG.mindestFrauenTir .land = 4 ∧ AustrianLawLean.TirGlBG.mindestFrauenTir .gemeinden = 3 := by
  decide

end AustrianLawLean.Fragen.GleichbehandlungsorganeTirol
