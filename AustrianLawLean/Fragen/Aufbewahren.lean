import AustrianLawLean.Aufbewahrung.Uebersicht

/-!
# Fragen: Aufheben und Löschen

Beispielfragen zu `Aufbewahrung.Uebersicht` und den Fachmodulen. Die Antworten gelten im Modell. Verträge und Sonderregeln können mehr verlangen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufbewahren

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Ihre Waschmaschine wurde am 10. April 2026 geliefert. Wie lange heben Sie die Rechnung wegen der Gewährleistung auf?
    **Antwort:** Heben Sie sie bis 10. Juli 2028 auf. Zwei Jahre haben Sie Gewährleistung, danach noch drei Monate zum Geltendmachen. Verlangt
    ist das Aufheben nicht, ohne Rechnung stehen Sie im Streit aber schlecht da. Nach einer Reparatur durch den Händler verlängert sich die Zeit um ein Jahr. -/
theorem frage_rechnung_geraet :
    VGG.Frist.verjaehrungEnde ⟨2026, 4, 10⟩ 24 = .am (tagNr 2028 7 10) ∧
    Aufbewahrung.Uebersicht.art .ware = .klug ∧
    VGG.Frist.fristMonate .ab1Oktober2026 false 1 = 36 := by decide +kernel

/-- **Frage:** Ihr Verein hat in zwei Jahren hintereinander jeweils mehr als 1 Million Euro Einnahmen oder Ausgaben. Wie lange müssen Sie die Unterlagen aufheben?
    **Antwort:** Sieben Jahre, gerechnet ab dem Ende des Kalenderjahres. Das Vereinsgesetz verlangt dann für den Verein das Rechnungswesen wie im Unternehmensrecht. -/
theorem frage_grosser_verein :
    VerG.Aufbewahrung.aufbewahrungsjahre (VerG.Aufbewahrung.grosserVerein 100000001 0 100000001 0) = some 7 ∧
    BAO.AufzeichnungenUndKasse.fristjahr (.ugbBuch 2026) = some 2033 := by decide

/-- **Frage:** Sie haben am 10. März 2026 eine Bewerbung abgelehnt. Wie lange heben Sie die Unterlagen auf?
    **Antwort:** Wer sich diskriminiert fühlt, muss binnen sechs Monaten ab der Ablehnung klagen, hier bis 10. September 2026. Heben Sie die
    Unterlagen so lange auf und warten Sie noch ein paar Wochen auf eine Klage. Danach löschen Sie sie, wenn Sie keinen anderen Grund haben. -/
theorem frage_bewerbung :
    GlBG.Bewerbung.klagefristEnde ⟨2026, 3, 10⟩ = .am (tagNr 2026 9 10) := by decide +kernel

/-- **Frage:** Sie sind Psychotherapeutin, die Behandlung endete am 30. Juni 2026. Wann müssen Sie die Dokumentation vernichten?
    **Antwort:** Heben Sie sie bis 30. Juni 2036 auf. Danach müssen Sie sie umgehend, unwiederbringlich und nachweislich vernichten. -/
theorem frage_psychotherapie :
    PsychThG.Pflichten.aufbewahren ⟨2026, 6, 30⟩ ⟨2036, 6, 30⟩ = some true ∧
    PsychThG.Pflichten.aufbewahren ⟨2026, 6, 30⟩ ⟨2036, 7, 1⟩ = some false := by decide +kernel

end AustrianLawLean.Fragen.Aufbewahren
