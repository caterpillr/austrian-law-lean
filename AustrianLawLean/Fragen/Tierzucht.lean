import AustrianLawLean.Tierzucht.Vergleich

/-!
# Fragen: Strafen nach den Landes-Tierzuchtgesetzen

Beispielfragen an die Strafparagraphen der sieben Landes-Tierzuchtgesetze (Module `KTZG`, `NOeTZG`, `OoeTZG`,
`SlbgTZG`, `TirTZG`, `VlbgTZG`, `WrTZG`, Vergleich in `Tierzucht.Vergleich`). Fassung: RIS, geltende Fassungen am
29. Dezember 2026. Die Antworten betreffen den Strafrahmen für eine Tat unter der geltenden Fassung, nicht, ob ein
Tatbestand erfüllt ist. Wo der Paragraph schweigt, gelten die §§ 8, 16 und 22 VStG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tierzucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- **Frage:** Liegt in Kärnten eine Tierzucht-Geldstrafe von 7.301 Euro noch im Strafrahmen?
    **Antwort:** Nein, höchstens 7.300 Euro (§ 19 Abs 1 K-TZG 2020). -/
theorem frage_kaernten_geldstrafe : pruefeGeldstrafe KTZG.strafparagraph fassungsstand 7301 = .ueberschritten := by
  decide

/-- **Frage:** Darf in Kärnten über eine erwachsene Person nach dem Tierzuchtgesetz eine Ersatzfreiheitsstrafe von mehr als zwei Wochen verhängt werden?
    **Antwort:** Nein. § 19 K-TZG 2020 nennt keine, also höchstens zwei Wochen (§ 16 Abs 2 VStG). -/
theorem frage_kaernten_ersatz : pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand .erwachsen 15 = .ueberschritten ∧
    pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand .erwachsen 14 = .innerhalbGrenze := by
  decide

/-- **Frage:** Darf in Niederösterreich bei Uneinbringlichkeit eine Ersatzfreiheitsstrafe von vier Wochen nach dem Tierzuchtgesetz verhängt werden?
    **Antwort:** Nein, höchstens drei Wochen (§ 22 Abs 2 NÖ TZG 2020); bei Jugendlichen ab 16 höchstens zwei (§ 58 Abs 2 VStG). -/
theorem frage_noe_ersatz : pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .erwachsen 28 = .ueberschritten := by
  decide

/-- **Frage:** Wird in Niederösterreich eine Tat nach dem Tierzuchtgesetz auch verwaltungsrechtlich bestraft, wenn sie den Tatbestand einer gerichtlich strafbaren Handlung erfüllt?
    **Antwort:** Nein (§ 22 Abs 1 NÖ TZG 2020). -/
theorem frage_noe_subsidiaer : entfaelltWegenGericht NOeTZG.strafparagraph fassungsstand true = some true := by
  decide

/-- **Frage:** Verhängt in Oberösterreich die Bezirksverwaltungsbehörde die Geldstrafe nach dem Tierzuchtgesetz?
    **Antwort:** Ja (§ 20 Oö. TZG 2019). -/
theorem frage_ooe_behoerde : OoeTZG.strafparagraph.behoerde = .wert .bezirksverwaltungsbehoerde := by
  decide

/-- **Frage:** Ist in Oberösterreich der Versuch einer Übertretung nach dem Tierzuchtgesetz strafbar?
    **Antwort:** Nein. § 20 Oö. TZG 2019 erklärt ihn nicht für strafbar (§ 8 Abs 1 VStG). -/
theorem frage_ooe_versuch : versuchErfasst OoeTZG.strafparagraph fassungsstand true true false = some false := by
  decide

/-- **Frage:** Ist in Salzburg ein vorsätzlicher Versuch einer Übertretung nach dem Tierzuchtgesetz strafbar, von dem der Täter nicht freiwillig absteht?
    **Antwort:** Ja (§ 25 Abs 3 Sbg. TZG 2021, § 8 VStG). -/
theorem frage_sbg_versuch : versuchErfasst SlbgTZG.strafparagraph fassungsstand true true false = some true := by
  decide

/-- **Frage:** Ist in Salzburg für Strafen nach dem Tierzuchtgesetz die Bezirksverwaltungsbehörde zuständig?
    **Antwort:** Offen. § 25 Sbg. TZG 2021 nennt keine Behörde; § 19 Abs 1 (Organ der Landwirtschaftskammer) und § 26 Abs 1 VStG (Bezirksverwaltungsbehörde) lassen beide Lesarten zu. -/
theorem frage_sbg_behoerde : SlbgTZG.strafparagraph.behoerde = .schweigt "§ 25 nennt keine Behörde; § 19 Abs 1 Sbg. TZG 2021 und § 26 Abs 1 VStG: offen" := by
  decide

/-- **Frage:** Kann in Tirol Samen mit Erbfehlern für verfallen erklärt werden, auch wenn er nicht vorschriftswidrig verwendet wird?
    **Antwort:** Ja, nach Ermessen der Bezirksverwaltungsbehörde (§ 19 Abs 2 Tir. TZG 2019). -/
theorem frage_tirol_verfall : pruefeVerfall TirTZG.strafparagraph fassungsstand .samen false true = .imErmessen := by
  decide

/-- **Frage:** Ist in Tirol der Versuch einer Übertretung nach dem Tierzuchtgesetz strafbar?
    **Antwort:** Nein. § 19 Tir. TZG 2019 erklärt ihn nicht für strafbar (§ 8 Abs 1 VStG). -/
theorem frage_tirol_versuch : versuchErfasst TirTZG.strafparagraph fassungsstand true true false = some false := by
  decide

/-- **Frage:** Verhängt in Vorarlberg die Bezirkshauptmannschaft die Geldstrafe nach dem Tierzuchtgesetz?
    **Antwort:** Ja (§ 26 Abs 2 Vlbg. TZG). -/
theorem frage_vlbg_behoerde : VlbgTZG.strafparagraph.behoerde = .wert .bezirkshauptmannschaft := by
  decide

/-- **Frage:** Sieht in Vorarlberg der Strafparagraph des Tierzuchtgesetzes den Verfall von vorschriftswidrig verwendetem Samen vor?
    **Antwort:** Offen. § 26 Vlbg. TZG nennt keinen Verfall; ob eine andere Vorschrift etwas anordnet, ist nicht modelliert. -/
theorem frage_vlbg_verfall : pruefeVerfall VlbgTZG.strafparagraph fassungsstand .samen true false = .nichtGeregelt := by
  decide

/-- **Frage:** Liegt in Wien eine Geldstrafe von 8.000 Euro nach dem Tierzuchtgesetz im Strafrahmen?
    **Antwort:** Nein, höchstens 7.300 Euro (§ 19 Abs 1 Wr. TZG 2021). -/
theorem frage_wien_geldstrafe : pruefeGeldstrafe WrTZG.strafparagraph fassungsstand 8000 = .ueberschritten := by
  decide

/-- **Frage:** Darf in Wien über eine erwachsene Person nach dem Tierzuchtgesetz eine Ersatzfreiheitsstrafe von zwei Wochen verhängt werden?
    **Antwort:** Ja, das liegt im Rahmen (§ 16 Abs 2 VStG); § 19 Wr. TZG 2021 selbst nennt keine. -/
theorem frage_wien_ersatz : pruefeErsatzfreiheit WrTZG.strafparagraph fassungsstand .erwachsen 14 = .innerhalbGrenze := by
  decide

end AustrianLawLean.Fragen.Tierzucht
