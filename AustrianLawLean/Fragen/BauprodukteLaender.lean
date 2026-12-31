import AustrianLawLean.BgldBauprodG.Strafen
import AustrianLawLean.NOeBauprodG.Strafen

/-!
# Fragen: Strafen nach den Bauprodukte-Gesetzen von Burgenland und Niederösterreich

Beispielfragen an die Module `BgldBauprodG.Strafen` und `NOeBauprodG.Strafen`. Die Antworten gelten im
Modell (siehe Dateiköpfe). Tatsachen (ob die Tat die Ziffer erfüllt, Tatzeit, Sicherung) und die gerichtliche Strafbarkeit
gibt der Aufrufer an; hier jeweils so, wie die Frage es beschreibt. Stand: Landesrecht laut RIS am 30. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BauprodukteLaender

open AustrianLawLean.BgldBauprodG.Strafen in
/-- **Frage:** Sie bringen im Burgenland ein Bauprodukt ohne die erforderliche CE-Kennzeichnung in Verkehr. Welche Geldstrafe
droht Ihnen?
**Antwort:** Von 2 500 bis 50 000 Euro, verhängt von der Bezirksverwaltungsbehörde, für eine Tat vom 1. März 2026, die nicht
gerichtlich strafbar ist. Überwiegen die Milderungsgründe beträchtlich oder sind Sie jugendlich, kann die Behörde bis 1 250 Euro
herabgehen. Prüfen Sie die Kennzeichnung, bevor Sie das Produkt verkaufen (§ 26 Abs 1 Z 4 und Abs 3 Burgenländisches Bauprodukte-
und Marktüberwachungsgesetz 2016, § 20 VStG). -/
theorem frage_bgld_ohne_ce :
    ergebnis ⟨2026, 3, 1⟩ 4 .nein = .rahmen ⟨some 2500, 50000⟩ ∧ untergrenze .ja false = some 1250 ∧
    untergrenze .nein true = some 1250 := by
  decide

open AustrianLawLean.NOeBauprodG.Strafen in
/-- **Frage:** Sie stellen in Niederösterreich ein Bauprodukt ohne CE-Kennzeichnung auf den Markt. Gibt es einen Mindestbetrag?
**Antwort:** Nein, das Gesetz nennt keinen. Die Geldstrafe reicht bis zu 50 000 Euro und fließt dem Österreichischen Institut für
Bautechnik zu, für eine Tat vom 1. März 2026, die nicht gerichtlich strafbar ist. Prüfen Sie die Kennzeichnung vor dem Verkauf
(§ 24 Abs 1 Z 1, Abs 3 und 4 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013). -/
theorem frage_noe_ohne_ce :
    ergebnis ⟨2026, 3, 1⟩ (.n 1) .nein = .rahmen ⟨none, 50000⟩ ∧ zufluss (.n 1) = some .institut := by
  decide

end AustrianLawLean.Fragen.BauprodukteLaender
