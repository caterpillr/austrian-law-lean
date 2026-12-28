import AustrianLawLean.NWG.Notweg

/-!
# Fragen: Notweg und Frist für die Entschädigung

Beispielfragen an das Modul `NWG.Notweg` (Notwegegesetz, Gesetzesnummer 10001701), Fassung am 28. Dezember 2026. Die Antworten gelten im Modell; sie sind keine Auskunft über
einen konkreten Fall. Die Wertungen (überwiegender Vorteil, besondere Härte, Sorglosigkeit) sind im Beispiel gesetzt und im Antwortsatz genannt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HoefeNotwege

open AustrianLawLean.NWG.Notweg
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Mein Grundstück hat keine Zufahrt zur Straße. Kann ich über das Grundstück meines Nachbarn einen Notweg verlangen?
    **Antwort:** Ja, unter diesen Annahmen steht §§ 1, 2 und 4 dem Begehren nicht entgegen: Die Zufahrt fehlt gänzlich, ich bin Eigentümer, weder eine Enteignung
    noch eine unentgeltliche Gestattung geht vor, ich kann mir nicht selbst helfen, die Nutzung entspricht der Widmung, es geht nicht nur um eine Abkürzung,
    der Vorteil überwiegt die Nachteile, mir ist keine auffallende Sorglosigkeit vorzuwerfen, der Weg führt durch kein Gebäude, keinen geschlossenen Hof und
    keinen eingefriedeten Hausgarten, er beeinträchtigt das Nachbargrundstück nicht erheblich und öffentliche Rücksichten stehen nicht entgegen. Ob und wie
    das Gericht den Notweg einräumt, ist damit nicht gesagt. -/
theorem frage_zufahrt :
    begehrbarW ⟨true, .offen, .nein, .nein, .ja⟩ ⟨false, .ja, false, .nein⟩ ⟨false, false, false, .nein, .nein⟩ = .ja := by
  decide

/-- **Frage:** Die Entschädigung ist rechtskräftig festgesetzt. Die Rechtskraft ist am Samstag, dem 28. Februar 2026. Habe ich bis Montag, den 30. März 2026, Zeit zu zahlen?
    **Antwort:** Ja. Die Leistungsfrist beträgt vier Wochen ab Rechtskraft (§ 14 Satz 1); der 28. März ist ein Samstag und rückt nach Art 5 EuFrÜb auf den
    nächsten Werktag. Die Zählweise (der Tag der Rechtskraft zählt nicht mit) und diese Verschiebung sind Lesarten des Modells; der Antrag auf den Notweg
    wurde 2025 eingebracht. -/
theorem frage_leistungsfrist :
    leistungsfristEndeFuer (tagDatum 2025 3 1) (tagDatum 2026 2 28) = some (.am (tagDatum 2026 3 30).toTag) := by
  decide

/-- **Frage:** Fällt das Ende der Leistungsfrist auf Karfreitag 2026 (3. April), bis wann muss ich zahlen?
    **Antwort:** Offen, zwischen dem 3. April und dem 7. April 2026. Ob der Karfreitag als gesetzlicher Feiertag gilt, ist im Modell eine offene
    Wertung (`Fristkalender`); gilt er nicht, endet die Frist am 3. April, sonst am Dienstag, dem 7. April (Ostermontag ist ein Feiertag). -/
theorem frage_karfreitag :
    leistungsfristEndeFuer (tagDatum 2026 3 1) (tagDatum 2026 3 6) =
      some (.offen (tagDatum 2026 4 3).toTag (tagDatum 2026 4 7).toTag) := by
  decide

/-- **Frage:** Kann das Gericht die Leistungsfrist verlängern, wenn ich eine besondere Härte geltend mache?
    **Antwort:** Ja, möglich, aber nur auf Antrag und bei besonderer Härte, und höchstens bis drei Jahre ab Rechtskraft (§ 14 Satz 2). Ob die Härte
    vorliegt, ist im Modell offen. Eine Verlängerung über den 1. März 2029 hinaus (Rechtskraft am 1. März 2026) ist ausgeschlossen. -/
theorem frage_verlaengerung :
    verlaengerungFuer (tagDatum 2026 3 1) true .offen (tagDatum 2026 3 1) (tagDatum 2029 3 1) = .offen ∧
      verlaengerungFuer (tagDatum 2026 3 1) true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 2) = .nein := by
  decide

end AustrianLawLean.Fragen.HoefeNotwege
