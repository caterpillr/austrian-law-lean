import AustrianLawLean.Tierzucht.Vergleich

/-!
# Fragen: Strafen nach den Landes-Tierzuchtgesetzen

Beispielfragen an die Strafparagraphen der sieben Landes-Tierzuchtgesetze (Module `KTZG`, `NOeTZG`, `OoeTZG`,
`SlbgTZG`, `TirTZG`, `VlbgTZG`, `WrTZG`, Vergleich in `Tierzucht.Vergleich`). Fassung: RIS, geltende Fassungen am
29. Dezember 2026. Die Antworten gelten nur für die Strafparagraphen selbst; das Landes-Verwaltungsstrafrecht ist
nicht gelesen. Wo der Paragraph schweigt, ist die Antwort „offen“.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tierzucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- **Frage:** Darf die Bezirksverwaltungsbehörde in Kärnten eine Geldstrafe von 7.300 Euro verhängen, aber nicht 7.301 Euro?
    **Antwort:** Ja, bis 7.300 Euro (§ 19 Abs 1 K-TZG 2020); darüber nein. -/
theorem frage_kaernten_geldstrafe :
    pruefeGeldstrafe KTZG.strafparagraph fassungsstand 7300 = .zulaessig ∧ pruefeGeldstrafe KTZG.strafparagraph fassungsstand 7301 = .ueberschritten := by
  decide

/-- **Frage:** Kann in Kärnten eine Ersatzfreiheitsstrafe verhängt werden, wenn die Geldstrafe nicht eingebracht werden kann?
    **Antwort:** Offen im Modell. § 19 nennt keine Ersatzfreiheitsstrafe. Nach § 16 Abs 2 VStG (Bund) wären es höchstens zwei Wochen; ob das Landes-Verwaltungsstrafgesetz gleich lautet, ist nicht gelesen. -/
theorem frage_kaernten_ersatz :
    pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand 1 = .nichtGeregelt := by
  decide

/-- **Frage:** Darf in Niederösterreich bei Uneinbringlichkeit eine Ersatzfreiheitsstrafe von vier Wochen verhängt werden?
    **Antwort:** Nein. Höchstens 3 Wochen (§ 22 Abs 2 NÖ TZG 2020). -/
theorem frage_noe_ersatz :
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand 4 = .ueberschritten ∧ pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand 3 = .zulaessig := by
  decide

/-- **Frage:** Ist in Niederösterreich eine Verwaltungsübertretung strafbar, wenn die Tat zugleich einen gerichtlich strafbaren Tatbestand erfüllt?
    **Antwort:** Nein, soweit die Tat den Tatbestand einer gerichtlich strafbaren Handlung erfüllt (§ 22 Abs 1 NÖ TZG 2020). -/
theorem frage_noe_subsidiaer : NOeTZG.strafparagraph.subsidiaer = .wert true := by
  decide

/-- **Frage:** Wer verhängt in Oberösterreich die Geldstrafe?
    **Antwort:** Die Bezirksverwaltungsbehörde (§ 20 Oö. TZG 2019). Außerhalb der Statutarstädte ist das die Bezirkshauptmannschaft, in Statutarstädten der Magistrat. -/
theorem frage_ooe_behoerde : OoeTZG.strafparagraph.behoerde = .wert .bezirksverwaltungsbehoerde := by
  decide

/-- **Frage:** Ist in Oberösterreich der Versuch strafbar?
    **Antwort:** Offen im Modell. § 20 sagt nichts zum Versuch. Nach § 8 VStG (Bund) ist der Versuch nur strafbar, wenn die Verwaltungsvorschrift ihn ausdrücklich für strafbar erklärt; das Landes-Verwaltungsstrafgesetz ist nicht gelesen. -/
theorem frage_ooe_versuch : OoeTZG.strafparagraph.versuchStrafbar = .schweigt "§ 20 sagt nichts zum Versuch" := by
  decide

/-- **Frage:** Darf in Salzburg auch ein Versuch bestraft werden?
    **Antwort:** Ja (§ 25 Abs 3 Sbg. TZG 2021). -/
theorem frage_sbg_versuch : SlbgTZG.strafparagraph.versuchStrafbar = .wert true := by
  decide

/-- **Frage:** Darf in Salzburg bei Uneinbringlichkeit eine Ersatzfreiheitsstrafe von drei Wochen verhängt werden?
    **Antwort:** Nein. Höchstens zwei Wochen (§ 25 Abs 2 Sbg. TZG 2021). -/
theorem frage_sbg_ersatz :
    pruefeErsatzfreiheit SlbgTZG.strafparagraph fassungsstand 3 = .ueberschritten ∧ pruefeErsatzfreiheit SlbgTZG.strafparagraph fassungsstand 2 = .zulaessig := by
  decide

/-- **Frage:** Kann in Tirol der Verfall von Samen angeordnet werden, der mit Erbfehlern behaftet ist?
    **Antwort:** Ja, als Befugnis der Bezirksverwaltungsbehörde (§ 19 Abs 2 Tir. TZG 2019). -/
theorem frage_tirol_verfall : TirTZG.strafparagraph.verfall = .wert true := by
  decide

/-- **Frage:** Ist in Tirol der Versuch strafbar?
    **Antwort:** Offen im Modell. § 19 sagt nichts zum Versuch. Nach § 8 VStG (Bund) wäre er nicht strafbar; das Landes-Verwaltungsstrafgesetz ist nicht gelesen. -/
theorem frage_tirol_versuch : TirTZG.strafparagraph.versuchStrafbar = .schweigt "§ 19 sagt nichts zum Versuch" := by
  decide

/-- **Frage:** Wer verhängt in Vorarlberg die Geldstrafe?
    **Antwort:** Die Bezirkshauptmannschaft (§ 26 Abs 2 Vlbg. TZG). -/
theorem frage_vlbg_behoerde : VlbgTZG.strafparagraph.behoerde = .wert .bezirkshauptmannschaft := by
  decide

/-- **Frage:** Ist in Vorarlberg der Versuch strafbar?
    **Antwort:** Ja (§ 26 Abs 3 Vlbg. TZG). -/
theorem frage_vlbg_versuch : VlbgTZG.strafparagraph.versuchStrafbar = .wert true := by
  decide

/-- **Frage:** Darf der Magistrat in Wien eine Geldstrafe von 8.000 Euro verhängen?
    **Antwort:** Nein. Höchstens 7.300 Euro (§ 19 Abs 1 Wr. TZG 2021). -/
theorem frage_wien_geldstrafe : pruefeGeldstrafe WrTZG.strafparagraph fassungsstand 8000 = .ueberschritten := by
  decide

/-- **Frage:** Kann in Wien eine Ersatzfreiheitsstrafe verhängt werden?
    **Antwort:** Offen im Modell. § 19 nennt keine Ersatzfreiheitsstrafe. Nach § 16 Abs 2 VStG (Bund) wären es höchstens zwei Wochen; das Landes-Verwaltungsstrafgesetz ist nicht gelesen. -/
theorem frage_wien_ersatz : pruefeErsatzfreiheit WrTZG.strafparagraph fassungsstand 1 = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.Tierzucht
