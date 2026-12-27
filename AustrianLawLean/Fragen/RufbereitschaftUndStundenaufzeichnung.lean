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
/-- **Frage:** Darf Ihr Chef Sie in einem Monat an 15 Tagen zur Rufbereitschaft einteilen?
    **Antwort:** Nicht unbedingt. Ohne Kollektivvertrag sind höchstens zehn Tage im Monat erlaubt. Lässt der Kollektivvertrag es zu,
    dürfen es in drei Monaten zusammen 30 Tage sein, dann kann ein Monat mehr haben. -/
theorem fuenfzehn_tage_rufbereitschaft :
    vereinbarungZulaessig [15] false = .nein ∧ vereinbarungZulaessig [15, 15, 0] true = .ja ∧
    vereinbarungZulaessig [15, 15, 1] true = .nein := by
  decide +kernel

open AZG.Rufbereitschaft20a in
/-- **Frage:** Sie haben Rufbereitschaft und werden nachts zum Einsatz gerufen. Darf Ihre Ruhezeit so unterbrochen werden?
    **Antwort:** Ja, unter zwei Bedingungen. Ein Teil der Ruhezeit muss mindestens acht Stunden lang sein, und innerhalb von zwei Wochen muss
    eine andere tägliche Ruhezeit um vier Stunden länger werden. -/
theorem nachteinsatz_in_rufbereitschaft :
    unterbrechungZulaessig ⟨2027, 3, 1⟩ [480, 120] (some ⟨2027, 3, 8⟩) 240 = .ja ∧
    unterbrechungZulaessig ⟨2027, 3, 1⟩ [420, 180] (some ⟨2027, 3, 8⟩) 240 = .nein ∧
    unterbrechungZulaessig ⟨2027, 3, 1⟩ [480, 120] none 240 = .nein := by
  decide +kernel

open AZG.Rufbereitschaft20a in
/-- **Frage:** Sie sitzen auf Dienstreise im Zug und müssen dabei nichts arbeiten. Darf Ihr Tag dadurch länger als zwölf Stunden werden?
    **Antwort:** Ja. Reisezeit darf die Höchstgrenzen überschreiten und zählt trotzdem als Arbeitszeit. Die Arbeit ohne Reise muss aber
    innerhalb der Grenze bleiben. Wer angeordnet selbst mit dem Auto fährt, arbeitet; dann gilt das nicht. -/
theorem zugfahrt_auf_dienstreise :
    reisezeitLiegtVor true true true false = true ∧ reisezeitLiegtVor true true true true = false ∧
    tagMitReise 600 300 720 = ⟨900, false⟩ ∧ tagMitReise 721 0 720 = ⟨721, true⟩ := by
  decide +kernel

open AZG.Aufzeichnungen25 in
/-- **Frage:** Muss Ihr Arbeitgeber Ihnen Ihre Stundenaufzeichnungen geben?
    **Antwort:** Ja, einmal im Monat kostenlos, wenn Sie das nachweislich verlangen. Verlangen Sie es daher am besten schriftlich. -/
theorem stundenliste_verlangen :
    uebermittlungGeschuldet true false = true ∧ uebermittlungGeschuldet false false = false ∧ uebermittlungGeschuldet true true = false := by
  decide

open AZG.Aufzeichnungen25 in
/-- **Frage:** Ihr Betrieb führt keine Stundenaufzeichnungen. Können Ihre Überstunden trotzdem verfallen?
    **Antwort:** Ja, das kann sein. Die Verfallsfrist steht wegen fehlender Aufzeichnungen nur still, wenn man die wirkliche Arbeitszeit sonst
    nicht zumutbar feststellen kann. Machen Sie Ihre Stunden daher rasch und schriftlich geltend. -/
theorem verfallshemmung_ohne_stundenliste :
    hemmungZ2 true .nein = .nein ∧ hemmungZ2 true .ja = .ja := by
  decide

open AZG.Strafen28 in
/-- **Frage:** Kann Ihr Arbeitgeber bestraft werden, wenn er Sie länger arbeiten lässt als erlaubt?
    **Antwort:** Ja. Beim ersten Mal sind es 72 bis 1 815 Euro. Im Wiederholungsfall sind es 145 bis 1 815 Euro, bei mehr als 20 Prozent
    Überschreitung 218 bis 3 600 Euro. Gilt eine andere Vorschrift mit strengerer Strafe, geht diese vor. -/
theorem zu_lange_arbeit_strafe :
    strafrahmen ⟨2027, 1, 1⟩ (.abs2 1) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ (.abs2 1) true false false false false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ (.abs2 1) true true false false false = some ⟨21800, 360000⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ (.abs2 1) false false false false true = none := by
  decide +kernel

end AustrianLawLean.Fragen.RufbereitschaftUndStundenaufzeichnung
