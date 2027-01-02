import AustrianLawLean.KtnLWKWO.Wahlrecht
import AustrianLawLean.KtnLWKWO.Fristen

/-!
# Fragen: Wahl zur Vollversammlung der Landwirtschaftskammer Kärnten (K-LWKWO 1991)

Beispielfragen an die Module `KtnLWKWO.Wahlrecht` und `KtnLWKWO.Fristen`. Die Antworten gelten im Modell (siehe Dateikopf der Module),
für die Fassungen dort. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WahlkammernKaernten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ihre Partei will zur Wahl der Landwirtschaftskammer Kärnten am 25. April 2027 einen Wahlvorschlag einreichen. Sie möchte ihn am 19. März 2027 um 14 Uhr abgeben. Ist das noch rechtzeitig?
    **Antwort:** Nein. Der Wahlvorschlag muss spätestens am 37. Tag vor dem Wahltag bis 13 Uhr bei der Landeswahlbehörde sein, das ist der 19. März 2027 bis 13 Uhr (§ 34 Abs 1 K-LWKWO 1991). -/
theorem frage_ktn_wahlvorschlag_nach_13_uhr :
    KtnLWKWO.Wahlrecht.wahlvorschlagRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 3, 19⟩ false = some false := by decide

/-- **Frage:** Ihre Partei will in Kärnten eine Liste ergänzen, weil ein Bewerber verzichtet hat. Der Ergänzungsvorschlag kommt am 1. April 2027 bei der Wahlbehörde an, die Wahl ist am 25. April 2027. Ist das rechtzeitig?
    **Antwort:** Ja. Ergänzungsvorschläge müssen spätestens am 24. Tag vor dem Wahltag einlangen, das ist der 1. April 2027 (§ 38 K-LWKWO 1991). -/
theorem frage_ktn_ergaenzung_1_april :
    KtnLWKWO.Wahlrecht.ergaenzungRechtzeitig ⟨2027, 4, 25⟩ ⟨2027, 4, 1⟩ = some true := by decide

/-- **Frage:** In Kärnten legt die Gemeinde das Wählerverzeichnis am 11. Februar 2027 zur Einsicht auf (der Stichtag ist der 10. Jänner 2027). Ihr Berichtigungsantrag langt am 20. Februar 2027 noch während der kundgemachten Einsichtszeit bei der Gemeinde ein. Ist er noch rechtzeitig?
    **Antwort:** Ja. Die zehntägige Einsichtsfrist läuft vom 11. bis zum 20. Februar 2027, der Antrag muss noch innerhalb davon einlangen (§ 24 Abs 1 und § 25 Abs 2 K-LWKWO 1991). Ein Antrag am 21. Februar käme zu spät, ebenso nach dem Landesverwaltungsgericht Kärnten (KLVwG-2091/4/2016) einer, der am 20. Februar erst nach dem Ende der Einsichtszeit einlangt. -/
theorem frage_ktn_berichtigung_20_februar :
    KtnLWKWO.Fristen.berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 20⟩ .ja = some .ja
    ∧ KtnLWKWO.Fristen.berichtigungRechtzeitig ⟨2027, 2, 11⟩ ⟨2027, 2, 20⟩ .nein = some .nein := by decide

/-- **Frage:** Sie haben in Kärnten einen land- und forstwirtschaftlichen Betrieb von genau zwei Hektar gepachtet und führen ihn auf eigene Rechnung. Ihnen gehört keine Fläche, und Sie sind nicht hauptberuflich Landwirt. Dürfen Sie zur Landwirtschaftskammerwahl wählen?
    **Antwort:** Nein, als Pächter allein nicht. Als Pächter auf eigene Rechnung sind Sie wahlberechtigt, wenn der Betrieb zwei Hektar übersteigt; genau zwei Hektar reichen nicht (§ 17 Abs 1 Z 1 lit c K-LWKWO 1991). Anders kann es sein, wenn Sie als Angehöriger, leitender Angestellter oder Übergeber eines Betriebs wahlberechtigt sind (lit e bis g). -/
theorem frage_ktn_paechter_zwei_hektar :
    KtnLWKWO.Wahlrecht.grundlageAmStichtag 0 20000 false = false := by decide

end AustrianLawLean.Fragen.WahlkammernKaernten
