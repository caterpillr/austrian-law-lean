import AustrianLawLean.KLTGO.Anfragen
import AustrianLawLean.SLTGOG.Anfragen

/-!
# Fragen: Anfragen und Fristen in Landtagen (Kärnten, Salzburg)

Beispielfragen an die Module `KLTGO.Anfragen` und `SLTGOG.Anfragen` (Geschäftsordnungen laut RIS-Text vom
30. 12. 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagAnfragen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie fragen als Mitglied des Kärntner Landtages schriftlich beim Landesrat nach, und die Anfrage wird ihm am 2. März
    2026 schriftlich mitgeteilt. Seine Antwort kommt am 3. April: Ist sie noch rechtzeitig?
    **Antwort:** Nein. Der Landesrat muss innerhalb eines Monats ab der schriftlichen Mitteilung schriftlich antworten, hier also bis
    2. April. Haben Sie eine mündliche Antwort verlangt und findet in diesem Monat eine Sitzung statt, antwortet er stattdessen
    dort mündlich, wenn er nicht verhindert ist (§ 22 Abs 6 K-LTGO). Fragen Sie nach Fristablauf beim Präsidenten des Landtages
    nach. -/
theorem frage_kaernten_anfrage_antwortfrist :
    KLTGO.Anfragen.schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    KLTGO.Anfragen.schriftlichRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie richten als Mitglied des Salzburger Landtages eine schriftliche Anfrage an die Landesregierung, und der Landeshauptmann
    überträgt die Beantwortung an ein anderes Regierungsmitglied; sie wird am 2. März 2026 zugestellt. Kommt die Antwort am 20. April noch rechtzeitig?
    **Antwort:** Ja. Die Frist beträgt sechs Wochen und verlängert sich bei einer solchen Übertragung um eine Woche; ab dem 21. April
    ist sie versäumt (§ 77 Abs 1 LTGOG). Warten Sie bis dahin auf die Antwort. -/
theorem frage_salzburg_uebertragene_anfrage :
    SLTGOG.Anfragen.antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .ja ∧
    SLTGOG.Anfragen.antwortRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandtagAnfragen
