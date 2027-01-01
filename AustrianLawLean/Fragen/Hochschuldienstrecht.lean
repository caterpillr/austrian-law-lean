import AustrianLawLean.BDG.ExekutivMilitaer
import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.BDG.Hochschullehrpersonen

/-!
# Fragen: Dienstrecht an Universitäten und Pädagogischen Hochschulen, bei der Polizei und beim Heer

Beispielfragen zum Besonderen Teil des Beamten-Dienstrechtsgesetzes 1979 (Bundesbeamtinnen und Bundesbeamte, nicht Vertragsbedienstete, Landes- und
Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hochschuldienstrecht

/-! ## Universitäten -/

open BDG.UniversitaetsLehrer in
/-- **Frage:** Ich bin in Österreich beamtete Universitätsprofessorin und wurde am 15. Mai 1962 geboren. Gehe ich Ende Mai 2027 in den Ruhestand? **Antwort:** Nein.
    Beamtete Professorinnen und Professoren treten erst mit Ende des Studienjahres in den Ruhestand, in dem sie 65 werden, bei Ihnen mit 30. September 2027.
    Einen Aufschub des Ruhestands wie bei anderen Bundesbeamten gibt es für Professorinnen und Professoren nicht, nur die rechtzeitig verfügte
    Emeritierung mit 66, 67 oder 68. -/
theorem frage_bdg_uni_ruhestand : uebertrittstag ⟨1962, 5, 15⟩ = ⟨2027, 9, 30⟩ ∧ aufschubRuhestand .professor = .nein := by
  decide +kernel

open BDG.UniversitaetsLehrer in
/-- **Frage:** Ich war in Österreich als beamteter Universitätslehrer eine volle Funktionsperiode lang Studiendekan. Steht mir ein Forschungssemester zu? **Antwort:** Ja,
    ein Semester unter Beibehaltung des Monatsbezugs. Nach zwei vollen Perioden sind es zwei Semester. Sie müssen den Anspruch bis zum dritten Studienjahr nach
    dem Ende der Funktion geltend machen. -/
theorem frage_bdg_forschungssemester : forschungssemester .einSemester 1 = 1 ∧ forschungssemester .einSemester 2 = 2 := by decide

/-! ## Pädagogische Hochschulen -/

open BDG.Hochschullehrpersonen in
/-- **Frage:** Ich bin in Österreich seit 2012 ununterbrochen als beamtete Hochschullehrperson an einer Pädagogischen Hochschule und wurde 2000 geboren. Habe ich 240 Stunden
    Urlaub, obwohl ich noch jung bin? **Antwort:** Ja. Wer vor dem 1. September 2013 aufgenommen wurde und seither ununterbrochen dort ist, hat jedes Jahr 240 Stunden.
    Wer später kam, hat das Ausmaß nach dem Alter, in Ihrem Alter 200 Stunden. -/
theorem frage_bdg_ph_urlaub : urlaubStundenPh ⟨2012, 10, 1⟩ true ⟨2000, 1, 1⟩ 2027 = 240 ∧
    urlaubStundenPh ⟨2014, 10, 1⟩ true ⟨2000, 1, 1⟩ 2027 = 200 := by decide +kernel

open BDG.Hochschullehrpersonen in
/-- **Frage:** Ich bin in Österreich beamtete Hochschullehrperson der Gruppe PH 2 in Vollzeit. Muss ich immer mindestens 320 Lehrveranstaltungsstunden im Jahr halten?
    **Antwort:** Nein, nicht immer. Regel sind 320 Stunden vom 1. September bis 31. August. Besteht mehr als die Hälfte Ihrer Aufgaben aus Forschung,
    darf die Zahl um bis zu 160 Stunden sinken, auch Fortbildung und Schulentwicklung können sie senken. -/
theorem frage_bdg_ph_untergrenze : untergrenze .ph2 .keine = 320 ∧ untergrenze .ph2 .forschungMehrAlsHalb = 160 := by decide

/-! ## Polizei und Heer -/

open BDG.ExekutivMilitaer in
/-- **Frage:** Ich bin Polizist in Österreich und wegen einer Wahrnehmung im Dienst um 9 Uhr als Zeuge geladen. Die Einvernahme endet um 9:20 Uhr. Zählt die Zeit
    als Dienstzeit? **Antwort:** Ja, und zwar von 8:00 bis 10:20 Uhr. Die Dienstzeit beginnt 60 Minuten vor dem Ladungstermin und endet 60 Minuten nach der
    Einvernahme. -/
theorem frage_bdg_zeugenzeit : zeugenzeit 540 560 = (480, 620) := by decide

open BDG.ExekutivMilitaer in
/-- **Frage:** Ich bin in Österreich Militärperson auf Zeit und wurde am 10. März 1987 geboren. Endet mein Dienstverhältnis spätestens mit Ende des Jahres 2027? **Antwort:** Ja,
    im Regelfall, weil Sie in diesem Jahr 40 werden. Eine schon begonnene Kaderanwärterausbildung darf man noch fertig machen. Wer wegen Dienstunfähigkeit im
    Ruhestand ist, ist davon nicht erfasst. -/
theorem frage_bdg_heer_vierzig : hoechstalterEnde ⟨1987, 3, 10⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

end AustrianLawLean.Fragen.Hochschuldienstrecht
