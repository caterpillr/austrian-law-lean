import AustrianLawLean.UStG.VeranlagungAllaussagen

/-!
# Fragen: Voranmeldung, Fälligkeit und Befreiung bei der Umsatzsteuer (§§ 20, 21 UStG 1994)

Beispielfragen zu `UStG.VeranlagungAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VeranlagungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Veranlagung AustrianLawLean.UStG.VeranlagungAllaussagen

/-- **Frage:** Mein Unternehmen hatte im Vorjahr 100 000 Euro Umsatz und ich habe den Kalendermonat nicht gewählt (Veranlagungszeitraum ist das Kalenderjahr).
    Ist mein Voranmeldungszeitraum das Quartal?
    **Antwort:** Ja. Bis einschließlich 100 000 Euro gilt das Quartal, ein Cent mehr gibt den Monat. Allgemein (`voranmeldungszeitraum_quartal_gdw`): Das Quartal gilt genau dann, wenn der Umsatz
    höchstens 100 000 Euro betrug, der Monat nicht gewählt wurde und der Veranlagungszeitraum nicht abweicht. -/
theorem frage_quartal_grenze :
    voranmeldungszeitraum 10000000 false false = .quartal ∧ voranmeldungszeitraum 10000001 false false = .monat := by decide

/-- **Frage:** Ich habe das Quartal, mein Veranlagungszeitraum weicht aber vom Kalenderjahr ab (abweichendes Wirtschaftsjahr). Kann ich trotz kleinem Umsatz das Quartal haben?
    **Antwort:** Nein, im Modell gilt dann bei jedem Umsatz der Kalendermonat (`abweichung_fuehrt_zum_monat`; § 20 Abs 1 Schlussteil Satz 3: § 21 Abs 2 findet keine Anwendung). -/
theorem frage_abweichendes_wirtschaftsjahr :
    voranmeldungszeitraum 0 false true = .monat ∧ voranmeldungszeitraum 4000000 false true = .monat := by decide

/-- **Frage:** Bis wann ist die Voranmeldung für das Quartal fällig, das Ende Dezember 2026 endet?
    **Antwort:** Im Modell am 15. Februar 2027: der 15. des zweitfolgenden Kalendermonats, auch über den Jahreswechsel (`faelligkeitstag_zwei_monate_spaeter`).
    Das Modell verschiebt den Tag nie auf einen Werktag; ob ein Samstag, Sonntag oder Feiertag die Zahlungsfrist verschiebt, beantwortet es nicht (der 15. Februar 2027 ist ein Montag). -/
theorem frage_faelligkeit_jahreswechsel :
    faelligkeitstag 2026 12 = ⟨2027, 2, 15⟩ ∧ faelligkeitstag 2026 11 = ⟨2027, 1, 15⟩ ∧ faelligkeitstag 2026 10 = ⟨2026, 12, 15⟩ := by decide

/-- **Frage:** Ich bin Kleinunternehmer und hatte 70 000 Euro Umsatz, davon 20 000 Euro aus Hilfsgeschäften (zum Beispiel dem Verkauf von Anlagevermögen); zu entrichtende Steuer
    habe ich keine. Muss ich keine Steuererklärung abgeben (§ 21 Abs 6)?
    **Antwort:** Ja, im Modell: Hilfsgeschäfte bleiben außer Ansatz, es zählen 50 000 Euro, unter der Grenze von 55 000 Euro. Allgemein (`befreit_gdw`): befreit ist, wer Kleinunternehmer ist,
    dessen Veranlagungszeitraum nicht abweicht, wer keine Steuer zu entrichten hat und wessen Umsatz höchstens die Grenze plus die Hilfsgeschäfte beträgt. -/
theorem frage_hilfsgeschaefte :
    kleinunternehmerBefreit true 7000000 2000000 0 false = true ∧ kleinunternehmerBefreit true 7500001 2000000 0 false = false := by decide

end AustrianLawLean.Fragen.VeranlagungAllaussagen
