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

/-- **Frage:** Sie sind in Wien Stellvertreter eines Lehrervertreters in der Leistungsfeststellungskommission, und gegen einen
    anderen Vertreter aus Ihrem Senat läuft ein Verfahren. Sind Sie deshalb verhindert?
    **Antwort:** Nein. Dieser Grund trifft nur die Vertreter, nicht die Stellvertreter (§ 17 Abs 2 Z 3 und Abs 3 Wiener
    Landeslehrer-Diensthoheitsgesetz). Andere Gründe, etwa eine Zuweisung an eine Dienststelle von mehr als drei Monaten, bleiben
    möglich. -/
theorem frage_wien_stellvertreter_verfahren :
    WrLDHG.stellvertreterVerhindertFestgestellt ⟨false, false, true⟩ = false := rfl

/-- **Frage:** Sie sind im Zentralausschuss und schicken die Nominierung der Vertreterin für die Funktionsperiode ab 2024/25 so,
    dass sie am 10. September 2024 bei der Bildungsdirektion für Wien einlangt. Ist das rechtzeitig?
    **Antwort:** Nein, sie muss vor Ablauf der laufenden Periode, also vor Ende August 2024, da sein. Danach bestellt die
    Bildungsdirektion selbst (§ 14 Abs 1 und 2 Wiener Landeslehrer-Diensthoheitsgesetz). -/
theorem frage_wien_nominierung_zu_spaet :
    WrLDHG.nominierungRechtzeitig 2024 ⟨2024, 9, 10⟩ = .nein := by decide

/-! ## Burgenland -/

/-- **Frage:** Sie sitzen im Burgenland in einer Leistungsfeststellungskommission mit vier Lehrervertretern; zwei davon fehlen,
    alle anderen Mitglieder sind da. Kann die Kommission trotzdem beschließen?
    **Antwort:** Ja. Bei vier Lehrervertretern bleibt sie beschlussfähig, auch wenn ein oder zwei von ihnen fehlen (§ 16 Abs 8
    Burgenländisches Landeslehrer-Diensthoheitsgesetz). -/
theorem frage_bgld_beschlussfaehig :
    BgldLDHG.beschlussfaehigWertung 4 2 false = .ja := by decide

/-- **Frage:** Der Landtag im Burgenland wurde am 15. März 2029 gewählt, und der Zentralausschuss hat bis 16. Mai 2029 keine
    Kommissionsmitglieder vorgeschlagen. Ist die Landesregierung bei der Bestellung noch an einen Vorschlag gebunden?
    **Antwort:** Nein. Die zwei Monate endeten am 15. Mai 2029, seither bestellt sie ohne Bindung an einen Vorschlag (§ 16 Abs 4
    Burgenländisches Landeslehrer-Diensthoheitsgesetz). -/
theorem frage_bgld_vorschlag_frist :
    BgldLDHG.bindungAnVorschlag ⟨2029, 3, 15⟩ none ⟨2029, 5, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.LehrerDiensthoheit
