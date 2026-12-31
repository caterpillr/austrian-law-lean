import AustrianLawLean.GebAG.TarifAerzte
import AustrianLawLean.GebAG.TarifTier
import AustrianLawLean.GebAG.TarifKfz
import AustrianLawLean.GebAG.TarifSchaetzung

/-!
# Fragen: Tarife der gerichtlichen Sachverständigen

Beispielfragen an die Module `GebAG.TarifUntersuchung`, `GebAG.TarifAerzte`, `GebAG.TarifTier`, `GebAG.TarifKfz` und
`GebAG.TarifSchaetzung` (§§ 43 bis 51 GebAG, Beträge für Tätigkeiten ab 2024). Die Antworten gelten unter den Annahmen der Dateiköpfe.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SachverstaendigenTarife

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.GebAG.Sachverstaendige (beispielZivil)

open AustrianLawLean.GebAG.TarifKfz in
/-- **Frage:** Sie begutachten 2026 in Österreich im Auftrag eines Strafgerichts einen Unfall mit zwei Beteiligten, bei dem die Geschwindigkeit
    aus den Schäden berechnet werden muss. Bekommen Sie das Doppelte?
    **Antwort:** Ja, statt 135,60 Euro sind es 271,20 Euro für die Mühewaltung (§ 48 Z 5 lit d GebAG). -/
theorem frage_unfall_geschwindigkeit :
    unfall (tagNr 2026 3 1) 2 .nein = .betrag 13560 ∧ unfall (tagNr 2026 3 1) 2 .ja = .betrag 27120 := by decide

open AustrianLawLean.GebAG.TarifKfz in
/-- **Frage:** Sie schätzen 2026 in Österreich in einem Strafverfahren für das Gericht den Wert eines Autos, das 5 000 Euro wert ist. Bekommen Sie dafür weniger als
    200 Euro Tarifgebühr?
    **Antwort:** Ja, der Tarif für einen Wert über 3 630 bis 7 270 Euro ist 162,80 Euro (§ 48 Z 3 GebAG). -/
theorem frage_autowert :
    wertGutachten (tagNr 2026 3 1) 500000 = some 16280 := by decide

open AustrianLawLean.GebAG.TarifSchaetzung in
/-- **Frage:** Sie schätzen 2026 in Österreich in einem Strafverfahren für das Gericht zwei Anteile an einem Baugrund. Kann die Gebühr höher sein als für den ganzen
    Grund?
    **Antwort:** Nein, bei mehreren Anteilen ist sie mit der Gebühr für die ganze Liegenschaft begrenzt (§ 51 Abs 2 GebAG). -/
theorem frage_anteile_grenze (t : AustrianLawLean.AVG.Fristen.Tag) (w x v g : Nat) (r : List Nat)
    (h : anteile t .baugrund true (w :: x :: r) v = some g) : g ≤ tabelle .baugrund v :=
  mehrere_anteile_gedeckelt t .baugrund w x r v g h

open AustrianLawLean.GebAG.TarifSchaetzung in
/-- **Frage:** Sie schätzen 2026 in Österreich in einem Strafverfahren für das Gericht ein Haus, das 100 000 Euro wert ist. Beträgt die Tarifgebühr mehr als 1 000 Euro?
    **Antwort:** Ja, 1 233,40 Euro: 1 056,90 Euro bis 72 670 Euro Wert und 176,50 Euro für die angefangene weitere Stufe (§ 51 Abs 1 Z 1 GebAG). -/
theorem frage_hausschaetzung :
    ganz (tagNr 2026 3 1) .haus true 10000000 = some 123340 := by decide

open AustrianLawLean.GebAG.TarifAerzte in
/-- **Frage:** Sie nehmen 2026 in Österreich auf Auftrag eines Strafgerichts einem Erwachsenen nachts um 23 Uhr Blut aus einer Vene ab. Bekommen Sie
    dafür das Doppelte?
    **Antwort:** Ja, 24,40 statt 12,20 Euro, weil zwischen 20 und 6 Uhr doppelt gezahlt wird (§ 43 Abs 1 Z 7 GebAG). -/
theorem frage_blutabnahme_nachts :
    blutentnahme (tagNr 2026 3 1) .entnahmeVene true = some 2440 := by decide

open AustrianLawLean.GebAG.TarifAerzte in
/-- **Frage:** Sie erstellen 2026 in Österreich für ein Strafgericht ein psychiatrisches Gutachten, das eine Unterbringung beurteilt, und
    brauchen dafür fünf Stunden. Dürfen Sie nach Stunden abrechnen?
    **Antwort:** Ja, je begonnene Stunde 121 Euro, außer in Arbeits- und Sozialrechtssachen (§ 43 Abs 1a GebAG). -/
theorem frage_psychiatrie_nach_stunden :
    nachZeit (tagNr 2026 3 1) { beispielZivil with strafsache := true } .offen true 300 = .betrag 60500 ∧
    nachZeit (tagNr 2026 3 1) { beispielZivil with sozialrechtssache := true } .offen true 300 = .keinPosten := by decide

open AustrianLawLean.GebAG.TarifTier in
/-- **Frage:** Sie untersuchen 2026 in Österreich als Tierarzt auf Auftrag eines Strafgerichts in einem einfachen Fall 1 500 Schweine eines Betriebs.
    Bekommen Sie die Gebühr für jedes einzelne Tier?
    **Antwort:** Nein, es gibt eine Pauschale nach dem Bestand, hier 1 328,10 Euro (§ 46 Abs 1 Z 2 GebAG). -/
theorem frage_massentier :
    massentier (tagNr 2026 3 1) false .einfach 1500 = some 132810 := by decide

open AustrianLawLean.GebAG.TarifUntersuchung in
/-- **Frage:** Sie sind in Österreich zum Sachverständigen bestellt, für eine Leistung nach den Tarifen der §§ 43 bis 48, und nehmen nur den
    Befund auf; ein anderer schreibt das Gutachten. Bekommen Sie die volle Tarifgebühr?
    **Antwort:** Nein, drei Viertel der Gebühr für Befund und Gutachten (§ 49 Abs 3 Z 1 GebAG). Der Satz entfaltet nur die Definition. -/
theorem frage_nur_befund :
    befundViertelcent 5760 = 3 * 5760 ∧ befundViertelcent 5760 < 4 * 5760 := by decide

end AustrianLawLean.Fragen.SachverstaendigenTarife
