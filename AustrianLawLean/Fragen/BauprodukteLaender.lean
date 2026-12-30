import AustrianLawLean.BgldBauprodG.Strafen
import AustrianLawLean.NOeBauprodG.Strafen
import AustrianLawLean.StmkBauprodG.Strafen

/-!
# Fragen: Strafen nach den Bauprodukte-Gesetzen von Burgenland, Niederösterreich und Steiermark

Beispielfragen an die Module `BgldBauprodG.Strafen`, `NOeBauprodG.Strafen` und `StmkBauprodG.Strafen`. Die Antworten gelten im
Modell (siehe Dateiköpfe). Tatsachen (ob die Tat die Ziffer erfüllt, Tatzeit, Sicherung) und die gerichtliche Strafbarkeit
gibt der Aufrufer an; hier jeweils so, wie die Frage es beschreibt. Stand: Landesrecht laut RIS am 30. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BauprodukteLaender

open AustrianLawLean.BgldBauprodG.Strafen in
/-- **Frage:** Sie bringen im Burgenland ein Bauprodukt ohne die erforderliche CE-Kennzeichnung in Verkehr. Welche Geldstrafe
droht Ihnen?
**Antwort:** Mindestens 2 500 und höchstens 50 000 Euro, verhängt von der Bezirksverwaltungsbehörde. Das gilt für
eine Tat vom 1. März 2026, die nicht gerichtlich strafbar ist (§ 26 Abs 1 Z 4 und Abs 3 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016). -/
theorem frage_bgld_ohne_ce :
    ergebnis ⟨2026, 3, 1⟩ 4 .nein = .rahmen ⟨some 2500, 50000⟩ := by
  decide

open AustrianLawLean.BgldBauprodG.Strafen in
/-- **Frage:** Im Burgenland hat die Behörde Ihr Bauprodukt ohne CE-Kennzeichnung gefunden. Kann sie es für verfallen erklären,
wenn Sie sicherstellen, dass es nicht auf den Markt kommt?
**Antwort:** Nein. Stellen Sie das sicher, ist der Verfall ausgeschlossen. Ohne diese Sicherung kann die Behörde das Produkt für
verfallen erklären; das ist eine Befugnis, keine Pflicht (§ 26 Abs 6 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz
2016, bei der Ziffer 4). -/
theorem frage_bgld_verfall_gesichert :
    verfall 4 .ja = .nein ∧ verfall 4 .nein = .ja := by
  decide

open AustrianLawLean.NOeBauprodG.Strafen in
/-- **Frage:** Sie stellen in Niederösterreich ein Bauprodukt ohne CE-Kennzeichnung auf den Markt. Gibt es einen Mindestbetrag?
**Antwort:** Nein, das Gesetz nennt keinen Mindestbetrag. Die Geldstrafe reicht bis zu 50 000 Euro. Sie fließt dem
Österreichischen Institut für Bautechnik zu. Das gilt für eine Tat vom 1. März 2026, die nicht gerichtlich strafbar ist (§ 24 Abs 1
Z 1, Abs 3 und Abs 4 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_noe_ohne_ce :
    ergebnis ⟨2026, 3, 1⟩ (.n 1) .nein = .rahmen ⟨none, 50000⟩ ∧ zufluss (.n 1) = some .institut := by
  decide

open AustrianLawLean.NOeBauprodG.Strafen in
/-- **Frage:** Ihre Tat in Niederösterreich erfüllt zugleich den Tatbestand einer gerichtlich strafbaren Handlung. Bleibt es bei
einer Verwaltungsstrafe nach diesem Gesetz?
**Antwort:** Nein. Eine Tat, die den Tatbestand einer gerichtlich strafbaren Handlung erfüllt, ist keine
Verwaltungsübertretung nach diesem Gesetz (§ 24 Abs 1 Eingang). -/
theorem frage_noe_gerichtlich :
    ergebnis ⟨2026, 3, 1⟩ (.n 1) .ja = .gerichtlichStrafbar := by
  decide

open AustrianLawLean.StmkBauprodG.Strafen in
/-- **Frage:** Sie haben in der Steiermark die Benutzer nicht nach den Verpflichtungen des § 13e unterrichtet (Ziffer 24 des
Gesetzes). Wie hoch kann die Strafe sein?
**Antwort:** Bis zu 14 000 Euro, verhängt von der Bezirksverwaltungsbehörde, ohne Mindestbetrag. Für die übrigen Ziffern sind
es bis zu 50 000 Euro (§ 23 Abs 1 Z 24 und Abs 3 Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_stmk_unterrichtung :
    ergebnis ⟨2026, 3, 1⟩ 24 .nein = .rahmen ⟨none, 14000⟩ ∧ ergebnis ⟨2026, 3, 1⟩ 1 .nein = .rahmen ⟨none, 50000⟩ := by
  decide

open AustrianLawLean.StmkBauprodG.Strafen in
/-- **Frage:** Sie haben in der Steiermark ein Bauprodukt ohne CE-Kennzeichnung angeboten und damit am 14. Juli 2023 aufgehört. Gilt
dafür die heutige Strafbestimmung?
**Antwort:** Das ist offen. Die heutige Fassung gilt erst seit 15. Juli 2023; welche Strafe davor vorgesehen war, ist hier nicht
geprüft. Hätten Sie das Produkt noch an diesem Tag angeboten, gälte sie schon, denn es kommt auf das Ende der Tat an (§ 23 Abs 1
Z 1, Abs 3 und 4 Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013, § 1 Abs 2 VStG). -/
theorem frage_stmk_vor_2023 :
    ergebnis ⟨2023, 7, 14⟩ 1 .nein = .nichtGeregelt ∧
    ergebnis ⟨2023, 7, 15⟩ 1 .nein = .rahmen ⟨none, 50000⟩ := by
  decide

end AustrianLawLean.Fragen.BauprodukteLaender
