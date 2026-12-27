import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.BesondereBeitraege7
import AustrianLawLean.BMSVG.AuszahlungFaellig15

/-!
# Fragen: Abfertigung neu

Beispielfragen an die Module zum BMSVG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Ob Sie nach einer Selbstkündigung Geld bekommen, steht im Modul `Fragen.Krankenstand`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AbfertigungNeu

open AustrianLawLean.BMSVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- **Frage:** Zahlt meine Firma für die Abfertigung neu weiter ein, wenn ich im Krankenstand oder in
    Elternkarenz bin?
    **Antwort:** Nicht unbedingt. Beim Krankengeld zahlt der Arbeitgeber aus dem halben Entgelt des
    Vormonats ohne Sonderzahlungen. Beim Kinderbetreuungsgeld zahlt der Familienlastenausgleichsfonds,
    wenn Ihr letztes Arbeitsverhältnis beim Beginn höchstens drei Jahre zurückliegt oder noch besteht.
    Ohne Kinderbetreuungsgeld gibt es für die Elternkarenz keinen Beitrag. Bei einer Pflegekarenz zahlt
    der Bund. -/
theorem frage_abfertigung_beitrag_in_auszeit :
    BesondereBeitraege7.krankengeldBeitrag true 300000 = some 2295 ∧
    BesondereBeitraege7.kbgBeitragAnspruch ⟨2026, 6, 1⟩ .aufrecht ⟨2026, 7, 1⟩ = .ja ∧
    BesondereBeitraege7.kbgBeitragAnspruch ⟨2026, 6, 1⟩ (.beendet ⟨2023, 6, 30⟩) ⟨2026, 7, 1⟩ = .nein ∧
    BesondereBeitraege7.freistellungBeitragCent ⟨2026, 7, 1⟩ 30 = some 1220 := by decide

/-- **Frage:** Bekomme ich die Abfertigung neu gleich am letzten Arbeitstag ausbezahlt?
    **Antwort:** Nein. Fällig ist sie erst am Ende des zweitfolgenden Monats, nachdem Sie die
    Auszahlung bei der Vorsorgekasse verlangt haben, frühestens gezählt ab dem Ende des Jobs. Danach hat
    die Kasse fünf Bankarbeitstage zur Zahlung. -/
theorem frage_abfertigung_wann_am_konto :
    AuszahlungFaellig15.faelligAm ⟨2026, 6, 30⟩ ⟨2026, 6, 10⟩ ⟨2026, 6, 30⟩ = some ⟨2026, 8, 31⟩ ∧
    AuszahlungFaellig15.zahlungBis ⟨2026, 6, 30⟩ [] ⟨2026, 8, 31⟩ = some ⟨2026, 9, 7⟩ := by decide +kernel

/-- **Frage:** Ich habe die sechs Monate für meine Erklärung versäumt. Ist das Geld jetzt weg?
    **Antwort:** Nein. Ohne Erklärung bleibt der Betrag in der Vorsorgekasse weiter veranlagt. Anders
    bei einer Pension: Dann zahlt die Kasse von selbst aus, wenn Sie nichts anderes verlangen. -/
theorem frage_abfertigung_frist_versaeumt :
    Abfertigung.weiterveranlagtWeilFristVersaeumt argKalender ⟨2025, 1, 31⟩ ⟨2026, 1, 15⟩ none = .ja ∧
    AuszahlungFaellig15.pensionsAuszahlung ⟨2026, 3, 10⟩ false = some ⟨2026, 7, 31⟩ := by decide +kernel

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
    **Antwort:** Nein. Direkt verlangen können das nur Ehegatten, eingetragene Partner und Kinder, für
    die beim Tod Familienbeihilfe bezogen wurde, binnen drei Monaten. Meldet sich keiner von ihnen,
    fällt das Geld in die Verlassenschaft. -/
theorem frage_abfertigung_tod_lebensgefaehrte :
    AuszahlungFaellig15.direktBerechtigt ⟨2026, 3, 1⟩ .lebensgefaehrte false = .nein ∧
    AuszahlungFaellig15.direktBerechtigt ⟨2026, 3, 1⟩ .ehegatte false = .ja ∧
    AuszahlungFaellig15.nachTod ⟨2026, 3, 1⟩ false = .verlassenschaft := by decide

end AustrianLawLean.Fragen.AbfertigungNeu
