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
    **Antwort:** Eine Geldstrafe von 500 bis 20 180 Euro (§ 21 Abs 1 Z 1 Biozidproduktegesetz), beim ersten Verstoß. -/
theorem frage_verkauf_ohne_zulassung :
    strafrahmen ⟨⟨2021, 6, 1⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by
  decide

/-- **Frage:** Ich habe am 1. Juni 2019 ein Biozidprodukt ohne Zulassung verkauft. Welche Strafe droht mir in Österreich?
    **Antwort:** Das ist im Modell nicht erfasst: Für Taten vor dem 18. Juli 2020 gilt eine frühere Fassung von § 21, die hier nicht geprüft ist. -/
theorem frage_verkauf_2019 :
    strafrahmen ⟨⟨2019, 6, 1⟩, .ja, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- **Frage:** Ich habe nach dem 18. Juli 2020 gegen eine Auflage aus dem Zulassungsbescheid verstoßen, indem ich das Produkt in Verkehr gebracht habe. Welche Strafe droht mir in Österreich?
    **Antwort:** Eine Geldstrafe von 500 bis 20 180 Euro (§ 21 Abs 1 Z 4 Biozidproduktegesetz), beim ersten Verstoß. -/
theorem frage_auflage_inverkehrbringen :
    strafrahmen ⟨⟨2021, 1, 15⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by
  decide

/-- **Frage:** Ich habe nach dem 18. Juli 2020 eine Anordnung der Behörde verletzt, die nicht das Inverkehrbringen betrifft. Muss ich in Österreich eine Mindeststrafe zahlen?
    **Antwort:** Nein. Ein solcher Verstoß nach § 21 Abs 2 wird mit einer Geldstrafe bis zu 5 090 Euro geahndet, ohne Untergrenze. -/
theorem frage_anordnung_keine_untergrenze :
    strafrahmen ⟨⟨2021, 1, 15⟩, .nein, .ja, .nein⟩ = .strafbar ⟨none, 509000⟩ := by
  decide

/-- **Frage:** Verdoppelt sich die Strafe in Österreich, wenn ich zum zweiten Mal gegen § 21 verstoße?
    **Antwort:** Die Höchststrafe verdoppelt sich, die Untergrenze nicht. Ob ein Wiederholungsfall vorliegt, ist offen, weil das Gesetz ihn nicht bestimmt. Die Höchststrafe wäre dann 40 360 Euro (Abs 1) bzw. 10 180 Euro (Abs 2). -/
theorem frage_wiederholung_offen :
    strafrahmen ⟨⟨2021, 1, 15⟩, .ja, .nein, .offen⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.BiozidG
