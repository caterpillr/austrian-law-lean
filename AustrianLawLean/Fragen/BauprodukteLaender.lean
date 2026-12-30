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
/-- **Frage:** Sie bringen in Burgenland ein Bauprodukt ohne die erforderliche CE-Kennzeichnung in Verkehr. Welche Geldstrafe
droht Ihnen?
**Antwort:** Mindestens 2 500 und höchstens 50 000 Euro, verhängt von der Bezirksverwaltungsbehörde. Die Tat war am
1. März 2026 begangen Die Tat ist keine gerichtlich strafbare Handlung (§ 26 Abs 1 Z 4 und Abs 3 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016). -/
theorem frage_bgld_ohne_ce :
    ergebnis ⟨2026, 3, 1⟩ 4 .nein = .rahmen ⟨some 2500, 50000⟩ := by
  decide

open AustrianLawLean.BgldBauprodG.Strafen in
/-- **Frage:** In Burgenland hat die Behörde Ihr Bauprodukt ohne CE-Kennzeichnung gefunden. Kann sie es für verfallen erklären,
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
Österreichischen Institut für Bautechnik zu (§ 24 Abs 1 Z 1, Abs 3 und Abs 4 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013). Die
Tat war am 1. März 2026 begangen und ist keine gerichtlich strafbare Handlung. -/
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
/-- **Frage:** Die Tat in der Steiermark hat am 14. Juli 2023 begonnen. Gilt schon die heutige Strafnorm?
**Antwort:** Offen. Die modellierte Fassung gilt erst seit 15. Juli 2023. Welche Strafe die Vorfassung vorsah, ist hier nicht
gelesen und wird nicht angegeben (§ 23 in der Fassung LGBl. Nr. 74/2023). -/
theorem frage_stmk_vor_2023 :
    ergebnis ⟨2023, 7, 14⟩ 1 .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.BauprodukteLaender
