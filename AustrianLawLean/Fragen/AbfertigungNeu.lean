import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.BesondereBeitraege7
import AustrianLawLean.BMSVG.AuszahlungFaellig15

/-!
# Fragen: Abfertigung neu

Beispielfragen an die Module zum BMSVG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Ob Sie nach einer Selbstkündigung Geld bekommen, steht bei den Fragen zum Krankenstand.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AbfertigungNeu

open AustrianLawLean.BMSVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- **Frage:** Zahlt meine Firma für die Abfertigung neu weiter ein, wenn ich im Krankenstand oder in
    Karenz bin?
    **Antwort:** Nicht unbedingt. Beim Krankengeld zahlt der Arbeitgeber aus dem halben Entgelt des
    Vormonats ohne Sonderzahlungen. Beim Kinderbetreuungsgeld zahlt der Familienlastenausgleichsfonds,
    wenn Ihr letztes Arbeitsverhältnis beim Beginn höchstens drei Jahre zurückliegt oder noch besteht.
    Ohne Kinderbetreuungsgeld sieht § 7 BMSVG für die Karenz keinen Beitrag vor. -/
theorem frage_abfertigung_beitrag_in_auszeit :
    BesondereBeitraege7.krankengeldBeitrag true 300000 = some 2295 ∧
    BesondereBeitraege7.kbgBeitragAnspruch .aufrecht ⟨2026, 7, 1⟩ = .ja ∧
    BesondereBeitraege7.kbgBeitragAnspruch (.beendet ⟨2023, 6, 30⟩) ⟨2026, 7, 1⟩ = .nein := by decide

/-- **Frage:** Bekomme ich die Abfertigung neu gleich am letzten Arbeitstag ausbezahlt?
    **Antwort:** Nein. Fällig ist sie erst am Ende des zweitfolgenden Monats, nachdem Sie die
    Auszahlung bei der Vorsorgekasse verlangt haben, frühestens gezählt ab dem Ende des Jobs. Danach hat
    die Kasse fünf Bankarbeitstage zur Zahlung. -/
theorem frage_abfertigung_wann_am_konto :
    AuszahlungFaellig15.faelligAm ⟨2026, 6, 10⟩ ⟨2026, 6, 30⟩ = ⟨2026, 8, 31⟩ ∧
    AuszahlungFaellig15.zahlungBis [] ⟨2026, 8, 31⟩ = ⟨2026, 9, 7⟩ := by decide +kernel

/-- **Frage:** Ich habe die sechs Monate für meine Erklärung versäumt. Ist das Geld jetzt weg?
    **Antwort:** Nein. Ohne Erklärung bleibt der Betrag in der Vorsorgekasse weiter veranlagt. Er ist
    nicht verloren, aber auch nicht ausgezahlt. -/
theorem frage_abfertigung_frist_versaeumt :
    Abfertigung.weiterveranlagtWeilFristVersaeumt argKalender ⟨2025, 1, 31⟩ ⟨2026, 1, 15⟩ none = .ja ∧
    AuszahlungFaellig15.hoeheCent .weiterveranlagung 100000 90000 = 100000 := by decide +kernel

/-- **Frage:** Bekomme ich aus der Vorsorgekasse immer mindestens das zurück, was eingezahlt wurde?
    **Antwort:** Nicht unbedingt. Die Garantie gilt, wenn Sie auszahlen, übertragen oder an eine
    Pensionsvorsorge überweisen, nach drei beitragsfreien Jahren, bei Pension und im Todesfall. Wer nur
    weiter veranlagen lässt, hat in diesem Moment keine Garantie. Verwaltungskosten sind in der
    Garantiesumme nicht abgezogen. -/
theorem frage_abfertigung_garantie :
    AuszahlungFaellig15.hoeheCent .auszahlung 9000 (AuszahlungFaellig15.mindestanspruchCent 10000 0 0) = 10000 ∧
    AuszahlungFaellig15.hoeheCent .weiterveranlagung 9000 (AuszahlungFaellig15.mindestanspruchCent 10000 0 0) = 9000 := by
  decide

/-- **Frage:** Mein Lebensgefährte ist gestorben. Kann ich seine Abfertigung aus der Vorsorgekasse
    selbst verlangen?
    **Antwort:** Nein. Direkt verlangen können sie nur Ehegatten, eingetragene Partner und Kinder, für
    die beim Tod Familienbeihilfe bezogen wurde, binnen drei Monaten. Meldet sich keiner von ihnen,
    fällt das Geld in die Verlassenschaft. -/
theorem frage_abfertigung_tod_lebensgefaehrte :
    AuszahlungFaellig15.direktBerechtigt .lebensgefaehrte false = false ∧
    AuszahlungFaellig15.direktBerechtigt .ehegatte false = true ∧
    AuszahlungFaellig15.nachTod false = .verlassenschaft := by decide

end AustrianLawLean.Fragen.AbfertigungNeu
