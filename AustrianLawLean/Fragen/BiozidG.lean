import AustrianLawLean.BiozidG.Strafen

/-!
# Fragen: Strafen nach dem Biozidproduktegesetz

Beispielfragen an das Modul `BiozidG.Strafen` (§ 21 Biozidproduktegesetz in der Fassung ab 18. Juli 2020). Die Antworten gelten im Modell;
die Tatfragen (ob ein Tatbestand erfüllt ist) sind hier als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BiozidG

open AustrianLawLean.BiozidG.Strafen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich habe am 1. Juni 2021 ein Biozidprodukt ohne Zulassung verkauft. Welche Geldstrafe droht mir in Österreich?
    **Antwort:** Ja, eine Geldstrafe von 500 bis 20 180 Euro (§ 21 Abs 1 Z 1 Biozidproduktegesetz), sofern es kein Wiederholungsfall ist. -/
theorem frage_verkauf_ohne_zulassung :
    strafrahmen ⟨⟨2021, 6, 1⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by
  decide

/-- **Frage:** Ich habe am 1. Juni 2019 ein Biozidprodukt ohne Zulassung verkauft. Welche Strafe droht mir in Österreich?
    **Antwort:** Das ist im Modell nicht geregelt: Für Taten vor dem 18. Juli 2020 gilt eine frühere Fassung von § 21, die hier nicht geprüft ist. -/
theorem frage_verkauf_2019 :
    strafrahmen ⟨⟨2019, 6, 1⟩, .ja, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- **Frage:** Ich habe nach dem 18. Juli 2020 eine Auflage aus dem Zulassungsbescheid nicht eingehalten. Muss ich in Österreich eine Mindeststrafe zahlen?
    **Antwort:** Nein, für Verstöße nach § 21 Abs 2 gibt es keine Untergrenze. Die Geldstrafe ist bis zu 5 090 Euro (§ 21 Abs 2 Biozidproduktegesetz). -/
theorem frage_auflage_keine_untergrenze :
    strafrahmen ⟨⟨2021, 1, 15⟩, .nein, .ja, .nein⟩ = .strafbar ⟨none, 509000⟩ := by
  decide

/-- **Frage:** Verdoppelt sich die Strafe in Österreich, wenn ich zum zweiten Mal gegen § 21 verstoße?
    **Antwort:** Offen. Das Gesetz sagt nur „im Wiederholungsfall“ und bestimmt nicht, wann ein solcher Fall vorliegt. Ist er gegeben, wären die Obergrenzen 40 360 Euro (Abs 1) und 10 180 Euro (Abs 2). -/
theorem frage_wiederholung_offen :
    strafrahmen ⟨⟨2021, 1, 15⟩, .ja, .nein, .offen⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.BiozidG
