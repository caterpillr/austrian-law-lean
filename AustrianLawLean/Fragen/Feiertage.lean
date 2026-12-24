import AustrianLawLean.FeiertagsruheG.Vergleich

/-!
# Fragen: Feiertage

Beispielfragen zu `FeiertagsruheG.Feiertage` und `FeiertagsruheG.Vergleich`. Die Antworten gelten im Modell. Kollektivverträge,
Betriebsvereinbarungen und das Dienstrecht der Länder können mehr vorsehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Feiertage

open AustrianLawLean.FeiertagsruheG.Vergleich
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Ist der Karfreitag für Sie ein Feiertag, an dem Sie frei haben?
    **Antwort:** Nein, er steht nicht in der Liste der Feiertage (§ 7 Abs 2 ARG). Sie können aber einmal im Urlaubsjahr einen
    Urlaubstag selbst festlegen, etwa diesen (§ 7a ARG). Sagen Sie das spätestens drei Monate vorher schriftlich. Schulfrei ist
    der Karfreitag trotzdem. -/
theorem frage_karfreitag_frei :
    zaehlt .arbeit .karfreitag = some false ∧ zaehlt .schule .karfreitag = some true ∧
    AustrianLawLean.FeiertagsruheG.Feiertage.bekanntgabe ⟨2027, 3, 26⟩ true ⟨2026, 12, 23⟩ = .ja := by decide +kernel

/-- **Frage:** Haben Sie in der Steiermark am 19. März, dem Tag des Landespatrons, frei?
    **Antwort:** Die Pflichtschulen sind schulfrei. Ein Feiertag nach dem Arbeitsruhegesetz ist der Tag nicht. In der
    Landwirtschaft und im öffentlichen Dienst können eigene Regeln gelten. -/
theorem frage_landespatron :
    schulfreiLandestag .steiermark ⟨2027, 3, 19⟩ = true ∧
    AustrianLawLean.ARG.Feiertage.istFeiertag ⟨2027, 3, 19⟩ = false := by decide +kernel

/-- **Frage:** Ihre Frist endet am Donnerstag, 24. Dezember 2026. Haben Sie länger Zeit?
    **Antwort:** Das hängt vom Verfahren ab. Bei einer Behörde nach dem Verwaltungsverfahrensgesetz reicht Montag, der
    28. Dezember. Im Zivilprozess endet die Frist am 24. Dezember. -/
theorem frage_frist_heiligabend :
    Regel.avg33.ende (argKalender .offen) (tagNr 2026 12 24) = .am (tagNr 2026 12 28) ∧
    Regel.zpo126.ende (argKalender .offen) (tagNr 2026 12 24) = .am (tagNr 2026 12 24) := by decide +kernel

/-- **Frage:** Der 15. August 2027 ist ein Sonntag. Bekommen Sie einen anderen Tag frei?
    **Antwort:** Nach dem Gesetz nicht. Für diesen Tag gelten die Regeln der Wochenendruhe (§ 7 Abs 7 ARG). Der Montag danach ist
    kein Feiertag. -/
theorem frage_feiertag_am_sonntag :
    AustrianLawLean.ARG.Feiertage.ruhe ⟨2027, 8, 15⟩ = .wochenendruhe ∧
    AustrianLawLean.ARG.Feiertage.istFeiertag ⟨2027, 8, 16⟩ = false := by decide +kernel

end AustrianLawLean.Fragen.Feiertage
