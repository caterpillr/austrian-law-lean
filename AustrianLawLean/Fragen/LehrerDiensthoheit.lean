import AustrianLawLean.WrLDHG.Kommissionen
import AustrianLawLean.BgldLDHG.Kommissionen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Diensthoheit über Landeslehrpersonen in Wien und im Burgenland

Beispielfragen an die Module `WrLDHG` (Wiener Landeslehrer-Diensthoheitsgesetz 1978) und `BgldLDHG` (Burgenländisches Landeslehrerinnen- und
-lehrer-Diensthoheitsgesetz 1995). Die Antworten gelten im Modell, siehe die Dateiköpfe der Module (Lesarten, Geltungsbeginn). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.LehrerDiensthoheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wien -/

/-- **Frage:** Ich bin Ersatzvertreter der Landeslehrer in Wien in einer Leistungsfeststellungskommission. Gegen einen anderen Vertreter aus
    meinem Senat läuft ein Verfahren. Werde ich deshalb automatisch verhindert? **Antwort:** Nein. Dieser Grund trifft nur die Vertreter
    (§ 17 Abs 2 Z 3); für Stellvertreter gilt er nach § 17 Abs 3 nicht. Andere Gründe, etwa eine Zuweisung von mehr als drei Monaten
    (§ 17 Abs 2 Z 2), sind damit nicht ausgeschlossen, und die Gruppenbedingung der Z 4 ist hier nicht geprüft. -/
theorem frage_wien_stellvertreter_verfahren :
    WrLDHG.stellvertreterVerhindertFestgestellt ⟨false, false, true⟩ = false := rfl

/-- **Frage:** Die Bildungsdirektion für Wien erhält am 1. September 2024 die Nominierung meiner Vertreterin für die Funktionsperiode ab dem
    Schuljahr 2019/20. Ist sie rechtzeitig? **Antwort:** Nein. Die Nominierung muss vor Ablauf des fünften Schuljahres kommen, das am
    31. August 2024 endet; dann bestellt die Bildungsdirektion selbst (§ 14 Abs 1 und 2). -/
theorem frage_wien_nominierung_zu_spaet :
    WrLDHG.nominierungRechtzeitig 2019 ⟨2024, 9, 1⟩ = .nein := by decide

/-! ## Burgenland -/

/-- **Frage:** Ich sitze in einer Leistungsfeststellungskommission im Burgenland mit vier Lehrervertretern. Zwei davon sind heute nicht da, die
    anderen Mitglieder sind anwesend. Kann die Kommission trotzdem beschließen? **Antwort:** Ja. Bei vier Lehrervertretern bleibt die
    Beschlussfähigkeit auch dann, wenn ein oder zwei Vertreter fehlen (§ 16 Abs 8). -/
theorem frage_bgld_beschlussfaehig :
    BgldLDHG.beschlussfaehigWertung 4 2 false = .ja := by decide

/-- **Frage:** Im Burgenland hat der Zentralausschuss nach der Landtagswahl am 15. März 2029 innerhalb von zwei Monaten keinen Vorschlag für die
    neuen Kommissionsmitglieder gemacht. Ist die Landesregierung bei der Bestellung an einen Vorschlag gebunden, wenn eine Woche nach dem Ende
    der Frist (15. Mai 2029) noch nichts eingegangen ist? **Antwort:** Nein. Die Landesregierung ist dann nicht an einen Vorschlag gebunden
    (§ 16 Abs 4 Satz 2); vor dem Ablauf dieser Woche bleibt es offen. -/
theorem frage_bgld_vorschlag_frist :
    BgldLDHG.bindungAnVorschlag ⟨2029, 3, 15⟩ none ⟨2029, 5, 23⟩ = .nein := by decide

end AustrianLawLean.Fragen.LehrerDiensthoheit
