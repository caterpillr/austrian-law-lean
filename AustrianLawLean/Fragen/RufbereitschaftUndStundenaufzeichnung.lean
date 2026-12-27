import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.AZG.Rufbereitschaft20a
import AustrianLawLean.AZG.Aufzeichnungen25
import AustrianLawLean.AZG.Strafen28

/-!
# Fragen: Rufbereitschaft, Dienstreise, Stundenaufzeichnung und Strafen

Beispielfragen zu §§ 20a, 20b, 26 und 28 AZG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.RufbereitschaftUndStundenaufzeichnung

open AZG.Rufbereitschaft20a in
/-- **Frage:** Kann mit Ihnen für 15 Tage in einem Monat Rufbereitschaft vereinbart werden?
    **Antwort:** Nein, ohne Kollektivvertrag nicht. Rufbereitschaft muss mit Ihnen vereinbart sein, ohne Kollektivvertrag höchstens an zehn
    Tagen im Monat. Lässt der Kollektivvertrag es zu, sind es bis zu 30 Tage in drei Monaten. Außerdem darf sie nur in zwei Wochenruhen je
    Monat liegen, das ist die längere freie Zeit jeder Woche, meist am Wochenende. -/
theorem fuenfzehn_tage_rufbereitschaft :
    vereinbarungZulaessig [15] false 2 = .nein ∧ vereinbarungZulaessig [15, 15, 0] true 2 = .ja ∧
    vereinbarungZulaessig [16, 16, 16] true 2 = .nein ∧ vereinbarungZulaessig [10] false 3 = .nein := by
  decide +kernel

open AZG.Rufbereitschaft20a in
open Grundlagen.Fristende (argKalender) in
/-- **Frage:** Sie haben Rufbereitschaft und werden nachts zum Einsatz gerufen. Darf Ihre Ruhezeit so unterbrochen werden?
    **Antwort:** Ja, unter zwei Bedingungen. Ein Teil der Ruhezeit muss mindestens acht Stunden lang sein, und innerhalb von zwei Wochen muss
    eine andere tägliche Ruhezeit um vier Stunden länger werden. -/
theorem nachteinsatz_in_rufbereitschaft :
    unterbrechungZulaessig argKalender ⟨2027, 3, 1⟩ [480, 120] (some ⟨2027, 3, 8⟩) 240 = .ja ∧
    unterbrechungZulaessig argKalender ⟨2027, 3, 1⟩ [420, 180] (some ⟨2027, 3, 8⟩) 240 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2027, 3, 1⟩ [480, 120] none 240 = .nein := by
  decide +kernel

open AZG.Rufbereitschaft20a in
/-- **Frage:** Sie sitzen auf Dienstreise im Zug und müssen dabei nichts arbeiten. Darf Ihr Tag dadurch länger als zwölf Stunden werden?
    **Antwort:** Ja. Reisezeit darf die Höchstgrenzen überschreiten und zählt trotzdem als Arbeitszeit. Die Arbeit ohne Reise darf die Grenze
    nicht überschreiten. Arbeiten Sie nach der Reise weiter und kommen erst dadurch über die Grenze, ist offen, ob das erlaubt ist. Wer
    angeordnet selbst mit dem Auto fährt, arbeitet; dann gilt das nicht. -/
theorem zugfahrt_auf_dienstreise :
    reisezeitLiegtVor true true true false = true ∧ reisezeitLiegtVor true true true true = false ∧
    tagMitReise 600 300 720 false = ⟨900, .nein⟩ ∧ tagMitReise 600 300 720 true = ⟨900, .offen⟩ ∧
    tagMitReise 721 0 720 false = ⟨721, .ja⟩ := by
  decide +kernel

open AZG.Aufzeichnungen25 in
open AZG.Geltungsbereich1 (azgGilt) in
/-- **Frage:** Muss Ihr Arbeitgeber Ihnen Ihre Stundenaufzeichnungen geben?
    **Antwort:** Ja, wenn das Arbeitszeitgesetz für Sie gilt. Sie bekommen sie einmal im Monat kostenlos, wenn Sie das nachweislich verlangen,
    am besten schriftlich. Für leitende Angestellte, die ihre Zeit selbst einteilen, gilt das Gesetz nicht. -/
theorem stundenliste_verlangen :
    uebermittlungGeschuldet ⟨2027, 1, 1⟩ true false = some true ∧ uebermittlungGeschuldet ⟨2027, 1, 1⟩ false false = some false ∧
    uebermittlungGeschuldet ⟨2027, 1, 1⟩ true true = some false ∧ azgGilt ⟨2027, 1, 1⟩ 40 [.z8 .ja .ja .nein .ja] = .nein := by
  decide +kernel

open AZG.Aufzeichnungen25 in
/-- **Frage:** Ihr Betrieb führt keine Stundenaufzeichnungen. Können Ihre Überstunden trotzdem verfallen?
    **Antwort:** Ja, das kann sein. Die Verfallsfrist steht wegen fehlender Aufzeichnungen nur still, wenn sich Ihre Stunden ohne die
    Aufzeichnungen nur mit unzumutbarem Aufwand feststellen lassen, oder solange man Ihnen die verlangten Aufzeichnungen nicht gibt. Machen
    Sie Ihre Stunden daher rasch und schriftlich geltend. -/
theorem verfallshemmung_ohne_stundenliste :
    hemmungZ2 ⟨2027, 1, 1⟩ true .nein = .nein ∧ hemmungZ2 ⟨2027, 1, 1⟩ true .ja = .ja := by
  decide +kernel

open AZG.Strafen28 in
/-- **Frage:** Kann Ihr Arbeitgeber bestraft werden, wenn er Sie länger arbeiten lässt als erlaubt?
    **Antwort:** Ja, in der Regel. Beim ersten Mal sind es 72 bis 1 815 Euro, im Wiederholungsfall 145 bis 1 815 Euro, und wird die Grenze dann
    um mehr als 20 Prozent überschritten, 218 bis 3 600 Euro. Für manche Personen gilt das Gesetz nicht, etwa für leitende Angestellte, die ihre
    Zeit selbst einteilen, und für viele Beschäftigte von Ländern und Gemeinden. Handelt eine Stelle von Bund, Land oder Gemeinde, gibt es statt
    der Strafe eine Anzeige. -/
theorem zu_lange_arbeit_strafe :
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [] .keinOrgan (.abs2 1) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [] .keinOrgan (.abs2 1) true false false false false = some ⟨14500, 181500⟩ ∧
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [] .keinOrgan (.abs2 1) true true false false false = some ⟨21800, 360000⟩ ∧
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [.z8 .ja .ja .nein .ja] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [.z1 .gebietskoerperschaft false false] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2027, 1, 1⟩ 40 [] .bundOderLand (.abs2 1) false false false false false = none := by
  decide +kernel

end AustrianLawLean.Fragen.RufbereitschaftUndStundenaufzeichnung
