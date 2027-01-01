import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.BDG.Karenzurlaub
import AustrianLawLean.BDG.Freistellung
import AustrianLawLean.BDG.Leistungsfeststellung

/-!
# Fragen: Urlaub, Freistellungen und Leistungsfeststellung der Bundesbeamten

Beispielfragen an die Module `BDG/UrlaubVerbrauch.lean`, `BDG/Karenzurlaub.lean`, `BDG/Freistellung.lean` und `BDG/Leistungsfeststellung.lean`
(§§ 67 bis 90 BDG 1979). Sie gelten für Beamtinnen und Beamte des Bundes, nicht für Vertragsbedienstete, Landes- und Gemeindebeamte und
Richterinnen und Richter. Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Beamtenurlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG

/-- **Frage:** Ich bin Bundesbeamter in Österreich, habe am 1. Juli 2027 einen Bescheid nach dem Behinderteneinstellungsgesetz und eine Minderung der Erwerbsfähigkeit von 45 vH. Wie viel Zusatzurlaub bekomme ich?
    **Antwort:** 32 Stunden zusätzlich zum Erholungsurlaub. Bei mindestens 40 vH sind es 32 Stunden, ab 50 vH 40 Stunden. Maßgeblich ist die Lage am 1. Juli des Kalenderjahres (§ 72 BDG). -/
theorem frage_zusatzurlaub_45 : UrlaubVerbrauch.zusatzurlaub true false 45 = 32 := by decide

/-- **Frage:** Ich bin Bundesbeamtin in Österreich und habe meinen Urlaub 2027 nicht verbraucht. Dienstliche Gründe, Krankheit oder Mutterschutz haben mich nicht daran gehindert, und meine Vorgesetzte hat mich rechtzeitig und nachweislich zum Verbrauch angehalten. Ist der Urlaub am 1. Jänner 2029 weg?
    **Antwort:** Ja. Ohne diese Hinderungsgründe verfällt er, wenn er nicht bis 31. Dezember 2028 verbraucht wurde (§ 69 Abs 1 BDG). War der Verbrauch aus solchen Gründen nicht möglich, verfällt er erst ein Jahr später; eine Karenz schiebt den Termin hinaus. -/
theorem frage_beamten_urlaub_verfall : UrlaubVerbrauch.verfallen 2027 .nein .ja 0 ⟨2029, 1, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Ich bin Bundesbeamter in Österreich, meine Tochter ist 8 Jahre alt, lebt bei mir und ist krank. Die erste Woche Pflegefreistellung in diesem Jahr ist verbraucht. Bekomme ich noch eine?
    **Antwort:** Ja, bis zu einer weiteren Woche. Voraussetzung ist, dass Sie die Verhinderung nachweisen, die Pflege notwendig ist und Sie die erste Woche verbraucht haben (§ 76 Abs 4 BDG). -/
theorem frage_zweite_pflegewoche :
    Freistellung.reststunden 40 40 (Freistellung.zweiteWocheKind true true 8 false) = 40 := by decide

/-- **Frage:** Unser Kind wurde am 10. Jänner 2027 geboren. Ich bin Bundesbeamter in Österreich und lebe mit der Mutter und dem Kind im gemeinsamen Haushalt. Das Beschäftigungsverbot der Mutter endet am 7. März 2027. Kann ich vom 11. März bis 10. April 2027 Frühkarenz nehmen?
    **Antwort:** Nein. Wer mit der Mutter lebt, kann die Frühkarenz nur bis zum Ende ihres Beschäftigungsverbotes nehmen, höchstens 31 Tage, also hier etwa vom 5. Februar bis 7. März 2027 (§ 75d Abs 1 BDG). Bis zur Vollendung des dritten Lebensmonats reicht das Fenster nur für Beamte, die mit einem Partner statt mit der Mutter leben (§ 75d Abs 2 BDG). -/
theorem frage_fruehkarenz_partner :
    Karenzurlaub.fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 3, 11⟩ ⟨2027, 4, 10⟩ 31 = .ausgeschlossen ∧
    Karenzurlaub.fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 2, 5⟩ ⟨2027, 3, 7⟩ 31 = .anspruch := by decide +kernel

/-- **Frage:** Ich bin seit vier Jahren im Bundesdienst in Österreich und möchte ein Sabbatical von sechs Monaten beantragen. Geht das schon?
    **Antwort:** Nein. Das Gesetz verlangt mindestens fünf Jahre im Bundesdienst (§ 78e Abs 1 BDG). Ab dann kann die Dienstbehörde es bewilligen, wenn keine wichtigen dienstlichen Gründe entgegenstehen; ein Recht darauf gibt es nicht. -/
theorem frage_sabbatical_vier_jahre : Freistellung.sabbatical true 6 3 4 .nein = .ausgeschlossen := by decide

/-- **Frage:** Meine Dienstbehörde in Österreich hat mir am 1. März 2027 die Mitteilung über das Ergebnis meiner Leistungsfeststellung zugestellt. Bis wann muss ich die Leistungsfeststellungskommission anrufen, wenn ich nicht einverstanden bin?
    **Antwort:** Bis 15. März 2027, binnen zwei Wochen nach Zustellung der Mitteilung (§ 87 Abs 3 BDG). Rufen weder Sie noch die Dienstbehörde die Kommission an, gilt das mitgeteilte Ergebnis als Leistungsfeststellung. -/
theorem frage_kommission_frist : Leistungsfeststellung.antragKommissionBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Fragen.Beamtenurlaub
