import AustrianLawLean.HGG.Sachleistungen
import AustrianLawLean.HGG.Gesundheit
import AustrianLawLean.HGG.Pflichten

/-!
# Fragen: Heeresgebühren, Leistungen und Pflichten

Beispielfragen zu `HGG/Sachleistungen.lean`, `HGG/Gesundheit.lean` und `HGG/Pflichten.lean` (Heeresgebührengesetz 2001). Die
Antworten gelten im Modell (siehe Dateikopf der Module) für Tage im Jahr 2026 und später. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeeresgebuehrenLeistungen

open Grundlagen
open Grundlagen.Wertung.Wertung (ja nein offen)

open HGG.Sachleistungen in
/-- **Frage:** Sie haben vom Bundesheer eine österreichweite Netzkarte. Können Sie daneben noch die übliche Fahrtkostenvergütung verlangen?
    **Antwort:** Nein, mit der Netzkarte sind die üblichen Fahrtansprüche abgegolten. Zwei Sonderfälle bleiben. Dazu gehört die Fahrt bei Dienstfreistellungen, wenn Sie in einem schlecht versorgten Gebiet dienen oder wohnen. -/
theorem frage_netzkarte :
    abgegolten ⟨2026, 7, 1⟩ true .verguetungP7 = some true ∧ abgegolten ⟨2026, 7, 1⟩ true .verguetungP7Abs1Z2 = some false ∧ abgegolten ⟨2026, 7, 1⟩ true .freifahrtP8 = some true ∧
    abgegolten ⟨2026, 7, 1⟩ true .freifahrtP8Abs5 = some false := by
  decide

open HGG.Sachleistungen in
/-- **Frage:** Sie haben schon einmal Grundwehrdienst geleistet und treten ihn erneut an. Bekommen Sie wieder die Sachen zur Pflege Ihrer Kleidung?
    **Antwort:** Nein, die gibt es nur beim erstmaligen Antritt des Grundwehr- oder Ausbildungsdienstes. Die Gegenstände für Ihren sonstigen persönlichen Bedarf können Sie weiterhin bekommen, soweit es das Militär für nötig hält. -/
theorem frage_pflegemittel_zweimal :
    pflegegegenstaende ⟨2026, 7, 1⟩ true false ja = some nein ∧ bedarfsgegenstaende ⟨2026, 7, 1⟩ ja = some ja := by decide

open HGG.Sachleistungen in
/-- **Frage:** Sie wurden wegen einer Handlung im Dienst angezeigt und im August 2026 freigesprochen. Zahlt der Bund Ihre notwendigen Anwaltskosten von 20 000 Euro ganz?
    **Antwort:** Nein, höchstens 10 567,05 Euro. Das Gesetz deckelt den Ersatz mit dem Dreifachen eines festgelegten Bezugswerts. Sie müssen den Ersatz beantragen und die Kosten belegen. -/
theorem frage_verteidigungskosten :
    verteidigungskosten ⟨2026, 7, 1⟩ true true .freispruch 2000000 HGG.Bezuege.feststellung2026.bezugsansatz = some 1056705 := by
  decide

open HGG.Gesundheit in
/-- **Frage:** Sie gehen während des Grundwehrdienstes in Ihrer Freizeit zu Ihrem Privatarzt, ohne schriftliche Zustimmung Ihrer Dienststelle. Zahlt das der Bund?
    **Antwort:** Nein, diese Kosten tragen Sie selbst. Die Behandlung müssen Sie trotzdem Ihrer militärischen Dienststelle melden. -/
theorem frage_privatarzt_freizeit :
    extern ⟨2026, 7, 1⟩ none true false = some true ∧ bundErsetztAbs2 ⟨2026, 7, 1⟩ none true false (some 3000) 5000 = some 0 ∧ meldepflicht ⟨2026, 7, 1⟩ none true = some true := by
  decide

open HGG.Gesundheit in
/-- **Frage:** Der Militärarzt hat im Grundwehrdienst festgestellt, dass Sie Zahnersatz brauchen. Sie wurden am 30. November 2026 entlassen. Können Sie den Anspruch noch im Juli 2027 geltend machen?
    **Antwort:** Nein, die Frist von sechs Monaten ist spätestens am 31. Mai 2027 abgelaufen. -/
theorem frage_zahnersatz :
    zahnersatzRechtzeitig none true ⟨2026, 11, 30⟩ ⟨2027, 7, 1⟩ = some nein := by decide +kernel

open HGG.Pflichten in
/-- **Frage:** Sie haben keinen Antrag gestellt, und die Behörde erfährt erst vier Monate nach Ihrem Einrücken von selbst, dass Ihnen Familienunterhalt zusteht. Bekommen Sie ihn ab dem Einrücken?
    **Antwort:** Nein, erst ab dem Monatsersten nach ihrer Kenntnis. Rücken Sie am 7. September 2026 ein und erfährt die Behörde am 8. Jänner 2027 davon, beginnt er mit 1. Februar 2027. -/
theorem frage_kenntnis_spaet :
    beginnVonAmtsWegen ⟨2026, 9, 7⟩ ⟨2027, 1, 8⟩ .familienunterhalt = some ⟨2027, 2, 1⟩ := by decide +kernel

open HGG.Pflichten in
/-- **Frage:** Eine Änderung betrifft Ihre Wohnkostenbeihilfe, und Sie melden sie erst drei Wochen, nachdem Sie davon erfahren haben. Ist das noch rechtzeitig?
    **Antwort:** Nein, spätestens zwei Wochen nach Kenntnis war zu melden. Für die verspätete Meldung droht eine Geldstrafe bis zu 700 Euro, außer die Tat ist gerichtlich strafbar. -/
theorem frage_meldung_zu_spaet :
    mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 6, 22⟩ = some nein ∧ hoechststrafe ⟨2027, 6, 22⟩ .mitteilung nein = some 70000 := by
  decide +kernel

open HGG.Pflichten in
/-- **Frage:** Sie sind seit 14 Monaten im Ausbildungsdienst. Zahlt der Bund für Sie in eine Betriebliche Vorsorgekasse ein?
    **Antwort:** Ja, ab dem 13. Monat mit 1,53 Prozent der im Gesetz genannten Bezüge. Bei 1 000 Euro Bezügen im Monat sind das 15,30 Euro. -/
theorem frage_vorsorgekasse :
    vorsorgebeitrag ⟨2027, 5, 2⟩ (some ⟨2026, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 1530 := by decide +kernel

end AustrianLawLean.Fragen.HeeresgebuehrenLeistungen
