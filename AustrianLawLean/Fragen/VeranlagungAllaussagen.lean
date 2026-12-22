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
    **Antwort:** Ja, im Modell. Bis einschließlich 100 000 Euro gilt das Quartal, ein Cent mehr gibt den Monat. Allgemein (`voranmeldungszeitraum_quartal_gdw`): Das Quartal gilt genau dann, wenn der Umsatz
    höchstens 100 000 Euro betrug, der Monat nicht gewählt wurde und der Veranlagungszeitraum nicht abweicht. Fassung des § 21 bis 31. 12. 2026. -/
theorem frage_quartal_grenze :
    voranmeldungszeitraum 10000000 false false = .quartal ∧ voranmeldungszeitraum 10000001 false false = .monat := by decide

/-- **Frage:** Mein Vorjahresumsatz war klein, ich habe aber ein vom Kalenderjahr abweichendes Wirtschaftsjahr als Veranlagungszeitraum. Gilt für mich das Quartal?
    **Antwort:** Nein, im Modell: § 21 Abs 2 findet bei abweichendem Veranlagungszeitraum keine Anwendung (so das Modul `Veranlagung`), es bleibt die Grundregel des Kalendermonats
    (§ 21 Abs 1 Satz 1), bei jedem Umsatz (`abweichung_fuehrt_zum_monat`). Fassung des § 21 bis 31. 12. 2026. -/
theorem frage_abweichendes_wirtschaftsjahr :
    voranmeldungszeitraum 0 false true = .monat ∧ voranmeldungszeitraum 4000000 false true = .monat := by decide

/-- **Frage:** Bis wann ist die Voranmeldung für das Quartal fällig, das Ende Dezember 2026 endet?
    **Antwort:** Im Modell am 15. Februar 2027: der 15. des zweitfolgenden Kalendermonats, auch über den Jahreswechsel (`faelligkeitstag_zwei_monate_spaeter`).
    Beim Quartal gilt der letzte Monat des Zeitraums als Ende (Lesart des Moduls `Veranlagung`). Hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO verschiebt sich eine Fälligkeit an einem freien Tag auf den nächsten anderen Tag (der 15. Februar 2027 ist ein Montag). Die Fassung des § 21 (`NOR40265464`) ist im RIS mit 31. 12. 2026 befristet; eine Nachfolgefassung wurde nicht geprüft. -/
theorem frage_faelligkeit_jahreswechsel :
    faelligkeitstag 2026 12 = ⟨2027, 2, 15⟩ ∧ faelligkeitstag 2026 11 = ⟨2027, 1, 15⟩ ∧ faelligkeitstag 2026 10 = ⟨2026, 12, 15⟩ := by decide

/-- **Frage:** Ich bin Kleinunternehmer und hatte 70 000 Euro Umsatz, davon 20 000 Euro aus Hilfsgeschäften (zum Beispiel dem Verkauf von Anlagevermögen); zu entrichtende Steuer
    habe ich keine. Muss ich keine Steuererklärung abgeben (§ 21 Abs 6)?
    **Antwort:** Ja, im Modell: Hilfsgeschäfte bleiben außer Ansatz, es zählen 50 000 Euro, unter der Grenze von 55 000 Euro (bei 75 000,01 Euro Gesamtumsatz mit denselben Hilfsgeschäften nicht mehr). Allgemein (`befreit_gdw`): befreit ist, wer Kleinunternehmer ist,
    dessen Veranlagungszeitraum nicht abweicht, wer keine Steuer zu entrichten hat und wessen Umsatz höchstens die Grenze plus die Hilfsgeschäfte beträgt. Fassung des § 21 bis 31. 12. 2026. -/
theorem frage_hilfsgeschaefte :
    kleinunternehmerBefreit true 7000000 2000000 0 false = true ∧ kleinunternehmerBefreit true 7500001 2000000 0 false = false := by decide

end AustrianLawLean.Fragen.VeranlagungAllaussagen
