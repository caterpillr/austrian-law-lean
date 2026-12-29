import AustrianLawLean.ASVG.Unfallleistungen173
import AustrianLawLean.ASVG.Rentenaenderung183
import AustrianLawLean.ASVG.RehabilitationUnfall198

/-!
# Fragen: Unfallrente ändern oder abfinden, Umschulung und Hilfsmittel (§§ 174 bis 202 ASVG)

Beispielfragen zu den Modulen über Leistungen der Unfallversicherung. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RehabilitationUnfall

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG

/-- **Frage:** Kann meine Unfallrente in Österreich später gekürzt werden?
    **Antwort:** Ja. Eine vorläufige Rente in den ersten zwei Jahren kann bei der ersten Dauerrente
    ganz neu bemessen werden, auch ohne dass sich Ihr Zustand geändert hat. Eine Dauerrente wird nur
    bei einer wesentlichen Änderung neu festgestellt, die länger als drei Monate anhält, etwa bei einer
    Besserung um mindestens 10 Prozentpunkte. Es genügt auch, dass dadurch der Rentenanspruch oder
    die Schwerversehrtheit wegfällt. Ein bloß anderes Gutachten zum gleichen Zustand genügt dann
    nicht. -/
theorem frage_unfallrente_kuerzung :
    Rentenaenderung183.neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .vorlaeufig .dauerrente
      { Rentenaenderung183.muster 40 40 ⟨2026, 12, 31⟩ with tatsaechlich := .nein } = some .ja ∧
    Rentenaenderung183.neuBemessung ⟨2026, 6, 1⟩ ⟨2020, 3, 1⟩ .dauerrente .dauerrente
      (Rentenaenderung183.muster 40 30 ⟨2026, 12, 31⟩) = some .ja ∧
    Rentenaenderung183.neuBemessung ⟨2026, 6, 1⟩ ⟨2020, 3, 1⟩ .dauerrente .dauerrente
      (Rentenaenderung183.muster 40 31 ⟨2026, 12, 31⟩) = some .nein := by
  decide

/-- **Frage:** Mein Zustand hat sich nach dem Arbeitsunfall in Österreich verschlechtert. Bekomme ich
    mehr Rente?
    **Antwort:** Ja, bei einer Dauerrente, wenn die Verschlechterung mit dem Unfall zusammenhängt,
    länger als drei Monate anhält und mindestens 10 Prozentpunkte ausmacht. Bei der ersten Dauerrente
    nach einer vorläufigen Rente wird ohnehin neu bemessen. Sie können die Neufeststellung
    beantragen. Zwei Jahre nach dem Unfall oder nach der Dauerrente geht das meist nur, wenn seit der
    letzten Feststellung ein Jahr vergangen ist. -/
theorem frage_unfallrente_erhoehung :
    Rentenaenderung183.neuBemessung ⟨2026, 6, 1⟩ ⟨2020, 3, 1⟩ .dauerrente .dauerrente
      (Rentenaenderung183.muster 30 40 ⟨2026, 12, 31⟩) = some .ja ∧
    Rentenaenderung183.neuBemessung ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ .vorlaeufig .dauerrente
      (Rentenaenderung183.muster 30 35 ⟨2026, 12, 31⟩) = some .ja ∧
    Rentenaenderung183.zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ none false false = .nein := by
  decide

/-- **Frage:** Kann ich mir meine Unfallrente in Österreich auf einmal auszahlen lassen?
    **Antwort:** Möglich ist es. Eine Rente bis 25 Prozent der Vollrente kann mit Ihrer Zustimmung
    abgefunden werden. Eine höhere nur auf Ihren Antrag und wenn gesichert ist, dass Sie das Geld
    zweckmäßig verwenden. Ein Anspruch darauf besteht nicht. -/
theorem frage_unfallrente_abfindung :
    Rentenaenderung183.abfindung ⟨2026, 1, 1⟩ 20 true false = .kann ∧
    Rentenaenderung183.abfindung ⟨2026, 1, 1⟩ 30 true false = .ausgeschlossen ∧
    Rentenaenderung183.abfindung ⟨2026, 1, 1⟩ 30 false true .ja = .kann := by
  decide

/-- **Frage:** Bekomme ich in Österreich Geld, während ich nach dem Arbeitsunfall umschule?
    **Antwort:** Ja, für die Dauer der Ausbildung als Maßnahme der Unfallversicherung gibt es
    Übergangsgeld. Es beträgt 60 Prozent der Bemessungsgrundlage, mit Zuschlägen für Ehegatten oder
    Partner und Angehörige, höchstens 100 Prozent. Einkommen und bestimmte andere Leistungen werden
    abgezogen. -/
theorem frage_uebergangsgeld :
    RehabilitationUnfall198.monatlich ⟨2026, 1, 1⟩ true false 0 3600000 = some 180000 ∧
    RehabilitationUnfall198.prozent true 1 = 75 := by
  decide

/-- **Frage:** Wer zahlt in Österreich Prothese oder Rollstuhl nach einem Arbeitsunfall?
    **Antwort:** Die Unfallversicherung. Sie haben Anspruch auf die Versorgung, die nötig ist, um den
    Erfolg der Behandlung zu sichern oder die Unfallfolgen zu erleichtern. Ein bestimmtes Modell
    können Sie nicht verlangen. Wählen Sie ohne Grund ein teureres, zahlen Sie die Mehrkosten. -/
theorem frage_prothese :
    RehabilitationUnfall198.versorgungErforderlich .nein .ja = .ja ∧
    RehabilitationUnfall198.mehrkosten 500000 400000 = 100000 := by
  decide

/-- **Frage:** Wann gilt eine Berufskrankheit in Österreich als eingetreten?
    **Antwort:** Mit dem Beginn der Krankheit. Ist es für Sie günstiger, zählt stattdessen der Beginn
    der Minderung der Erwerbsfähigkeit, ab der eine Rente möglich ist. Günstiger heißt vor allem
    wirtschaftlich besser, etwa bei der Berechnungsgrundlage der Rente. -/
theorem frage_berufskrankheit_beginn :
    Unfallleistungen173.eintritt
      (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .nein) = some ⟨2024, 1, 10⟩ ∧
    Unfallleistungen173.eintritt
      (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .ja) = some ⟨2025, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.RehabilitationUnfall
