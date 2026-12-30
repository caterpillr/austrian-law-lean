import AustrianLawLean.BiozidG.Strafen

/-!
# Fragen: Strafen nach dem Biozidproduktegesetz

Beispielfragen an das Modul `BiozidG.Strafen` (§ 21 Biozidproduktegesetz in der Fassung ab 18. Juli 2020). Die Antworten gelten im Modell;
die Tatfragen (ob ein Tatbestand erfüllt ist) sind hier als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BiozidG

open AustrianLawLean.BiozidG.Strafen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie haben am 1. Dezember 2026 in Österreich ein Biozidprodukt ohne Zulassung verkauft, zum ersten Mal. Welcher
    Strafrahmen gilt?
    **Antwort:** Ja, es droht eine Geldstrafe: von 500 bis 20 180 Euro, wenn die Tat nicht gerichtlich strafbar ist. Die
    Mindeststrafe kann in Ausnahmefällen unterschritten werden, und ohne rechtzeitige Verfolgung verjährt die Tat nach einem
    Jahr (§ 21 Abs 1 Z 1 Biozidproduktegesetz). -/
theorem frage_verkauf_ohne_zulassung :
    strafrahmen ⟨⟨2026, 12, 1⟩, .ja, .nein, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by
  decide

/-- **Frage:** Sie haben am 1. Juni 2019 in Österreich ein Biozidprodukt ohne Zulassung verkauft. Kann man hier die heutige
    Strafdrohung anwenden?
    **Antwort:** Das ist offen: Damals galt eine frühere Fassung, und eine so alte Tat ist in der Regel verjährt (§ 21
    Biozidproduktegesetz). -/
theorem frage_verkauf_2019 :
    strafrahmen ⟨⟨2019, 6, 1⟩, .ja, .nein, .nein, .nein⟩ = .nichtModelliert := by
  decide

/-- **Frage:** Sie haben im Dezember 2026 in Österreich ein Biozidprodukt entgegen den Auflagen seiner Zulassung in Verkehr
    gebracht. Droht eine Mindeststrafe?
    **Antwort:** Ja, der Rahmen beginnt beim ersten Verstoß bei 500 Euro und reicht bis 20 180 Euro; in Ausnahmefällen darf die
    Mindeststrafe unterschritten werden (§ 21 Abs 1 Z 4 Biozidproduktegesetz). -/
theorem frage_auflage_inverkehrbringen :
    strafrahmen ⟨⟨2026, 12, 15⟩, .ja, .nein, .nein, .nein⟩ = .strafbar ⟨some 50000, 2018000⟩ := by
  decide

/-- **Frage:** Sie haben in Österreich eine behördliche Anordnung zu einem Biozidprodukt verletzt, und der Verstoß fällt unter
    keinen der besonders aufgezählten Fälle. Gibt es eine Mindeststrafe?
    **Antwort:** Nein. Dann droht eine Geldstrafe bis zu 5 090 Euro ohne Untergrenze (§ 21 Abs 2 Biozidproduktegesetz). -/
theorem frage_anordnung_keine_untergrenze :
    strafrahmen ⟨⟨2026, 12, 15⟩, .nein, .ja, .nein, .nein⟩ = .strafbar ⟨none, 509000⟩ := by
  decide

/-- **Frage:** Kann die Höchststrafe in Österreich höher sein, wenn Sie zum wiederholten Mal ein Biozidprodukt ohne Zulassung
    verkaufen?
    **Antwort:** Ja, im Wiederholungsfall steigt sie von 20 180 auf 40 360 Euro. Wann genau ein Wiederholungsfall vorliegt,
    sagt das Gesetz nicht (§ 21 Abs 1 Biozidproduktegesetz). -/
theorem frage_wiederholung_offen :
    strafrahmen ⟨⟨2026, 12, 15⟩, .ja, .nein, .ja, .nein⟩ = .strafbar ⟨some 50000, 4036000⟩ ∧
    strafrahmen ⟨⟨2026, 12, 15⟩, .ja, .nein, .offen, .nein⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.BiozidG
