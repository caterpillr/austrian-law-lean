import AustrianLawLean.Tierzucht.Vergleich

/-!
# Fragen: Strafen nach den Landes-Tierzuchtgesetzen

Beispielfragen an die Strafparagraphen von sieben Landes-Tierzuchtgesetzen (ohne Burgenland und Steiermark; Module `KTZG`, `NOeTZG`, `OoeTZG`,
`SlbgTZG`, `TirTZG`, `VlbgTZG`, `WrTZG`, Vergleich in `Tierzucht.Vergleich`). Fassung: RIS, geltende Fassungen am
29. Dezember 2026. Die Antworten betreffen den Strafrahmen für eine Tat unter der geltenden Fassung, nicht, ob ein
Tatbestand erfüllt ist. Wo der Paragraph schweigt, gelten die §§ 8, 16 und 22 VStG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tierzucht

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht

/-- **Frage:** Sie haben in Kärnten gegen das Tierzuchtgesetz verstoßen. Kann die Strafe für eine Übertretung 7 301 Euro betragen?
    **Antwort:** Nein, höchstens 7 300 Euro (§ 19 Abs 1 K-TZG 2020). -/
theorem frage_kaernten_geldstrafe : pruefeGeldstrafe KTZG.strafparagraph fassungsstand 7301 = .ueberschritten := by
  decide

/-- **Frage:** Sie können in Kärnten eine Strafe nach dem Tierzuchtgesetz nicht zahlen. Droht Ihnen als erwachsener Person mehr als zwei Wochen Ersatzfreiheitsstrafe?
    **Antwort:** Nein, höchstens zwei Wochen. Das Kärntner Gesetz nennt keine eigene Dauer, deshalb gilt das Verwaltungsstrafgesetz (§ 16 Abs 2 VStG). -/
theorem frage_kaernten_ersatz : pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand .erwachsen 15 = .ueberschritten ∧
    pruefeErsatzfreiheit KTZG.strafparagraph fassungsstand .erwachsen 14 = .innerhalbGrenze := by
  decide

/-- **Frage:** Sie können in Niederösterreich eine Strafe nach dem Tierzuchtgesetz nicht zahlen. Drohen Ihnen vier Wochen Ersatzfreiheitsstrafe?
    **Antwort:** Nein, höchstens drei Wochen (§ 22 Abs 2 NÖ TZG 2020); bei Jugendlichen ab 16 höchstens zwei (§ 58 Abs 2 VStG). -/
theorem frage_noe_ersatz : pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .erwachsen 28 = .ueberschritten ∧
    pruefeErsatzfreiheit NOeTZG.strafparagraph fassungsstand .ab16 15 = .ueberschritten := by
  decide

/-- **Frage:** Ihr Verstoß gegen das Tierzuchtgesetz in Niederösterreich ist zugleich gerichtlich strafbar. Bekommen Sie zusätzlich eine Verwaltungsstrafe?
    **Antwort:** Nein, dann gibt es nach diesem Gesetz keine Verwaltungsstrafe (§ 22 Abs 1 NÖ TZG 2020). -/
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

/-- **Frage:** Sie versuchen in Salzburg vorsätzlich, gegen das Tierzuchtgesetz zu verstoßen, und hören nicht freiwillig auf. Ist schon das strafbar?
    **Antwort:** Ja (§ 25 Abs 3 Sbg. TZG 2021, § 8 VStG). -/
theorem frage_sbg_versuch : versuchErfasst SlbgTZG.strafparagraph fassungsstand true true false = some true := by
  decide

/-- **Frage:** Ist in Salzburg für Strafen nach dem Tierzuchtgesetz die Bezirksverwaltungsbehörde zuständig?
    **Antwort:** Das ist offen. Die Strafbestimmung nennt keine Behörde (§ 25 Sbg. TZG 2021). In Frage kommen die Bezirksverwaltungsbehörde (§ 26 Abs 1 VStG) und ein Organ der Landwirtschaftskammer (§ 19 Abs 1). -/
theorem frage_sbg_behoerde : nenntWert SlbgTZG.strafparagraph.behoerde = false := by
  decide

/-- **Frage:** Kann Ihnen die Behörde in Tirol Samen mit Erbfehlern wegnehmen (Verfall), auch wenn Sie ihn nicht vorschriftswidrig verwenden?
    **Antwort:** Ja, die Bezirksverwaltungsbehörde kann das, muss es aber nicht (§ 19 Abs 2 Tir. TZG 2019). -/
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

/-- **Frage:** Kann Ihnen in Vorarlberg vorschriftswidrig verwendeter Samen nach der Strafbestimmung des Tierzuchtgesetzes weggenommen werden (Verfall)?
    **Antwort:** Nein. § 26 Vlbg. TZG sieht keinen Verfall vor. -/
theorem frage_vlbg_verfall : pruefeVerfall VlbgTZG.strafparagraph fassungsstand .samen true false = .nichtVorgesehen := by
  decide

/-- **Frage:** Sie haben in Wien gegen das Tierzuchtgesetz verstoßen. Kann die Strafe für eine Übertretung 8 000 Euro betragen?
    **Antwort:** Nein, höchstens 7 300 Euro (§ 19 Abs 1 Wr. TZG 2021). -/
theorem frage_wien_geldstrafe : pruefeGeldstrafe WrTZG.strafparagraph fassungsstand 8000 = .ueberschritten := by
  decide

/-- **Frage:** Sie können in Wien eine Strafe nach dem Tierzuchtgesetz nicht zahlen. Können Ihnen als erwachsener Person zwei Wochen Ersatzfreiheitsstrafe drohen?
    **Antwort:** Ja, das ist das Höchstmaß nach dem Verwaltungsstrafgesetz (§ 16 Abs 2 VStG). Das Wiener Gesetz nennt keine eigene Dauer. -/
theorem frage_wien_ersatz : pruefeErsatzfreiheit WrTZG.strafparagraph fassungsstand .erwachsen 14 = .innerhalbGrenze := by
  decide

end AustrianLawLean.Fragen.Tierzucht
