import AustrianLawLean.UG.Befristung
import AustrianLawLean.UG.Arbeitszeit
import AustrianLawLean.UG.Strafbestimmungen
import AustrianLawLean.UG.BehoerdenVerfahren

/-!
# Fragen: Arbeiten an der Universität, Beschwerden, Ghostwriting und Titel

Beispielfragen zu den §§ 46, 109, 110 und 116 bis 116a des Universitätsgesetzes 2002. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetPersonalUndStrafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Befristung und Arbeitszeit -/

open UG.Befristung in
/-- **Frage:** Wie oft darf eine österreichische Universität meinen Vertrag befristen, wenn ich wissenschaftlich arbeite?
    **Antwort:** Offen, das hängt vom Vertrag ab. Bei wissenschaftlichem Personal sind in der Regel drei befristete Verträge möglich, zusammen höchstens acht Jahre. Drittmittelverträge zählen nicht für die Zahl, wohl aber für die Jahre. Teilzeit zählt genauso wie Vollzeit. Für Verträge vor Oktober 2021 und Verlängerungen ohne neue Aufgabe gilt noch die alte Regel. -/
theorem frage_wie_oft_befristen :
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12] 0 false = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [zeit 12, zeit 12, zeit 12] 0 false = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 13) [zeit 72, zeit 12] 0 false = .nein ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich { zeit 12 with drittmittel := true } [zeit 12, zeit 12, zeit 12] 0 false = .ja ∧
    befristungImRahmen ⟨2027, 1, 1⟩ .wissenschaftlich (zeit 12) [] 0 true = .offen := by decide

open UG.Befristung in
/-- **Frage:** Was gilt, wenn mein befristeter Vertrag an einer österreichischen Universität länger dauert oder öfter verlängert wurde als erlaubt?
    **Antwort:** Offen. Nach der Rechtsprechung ist das Arbeitsverhältnis dann unbefristet. Das setzt voraus, dass Sie es ohne Aufschub geltend machen, eine feste Frist gibt es nicht. Lassen Sie sich dafür rasch beraten, etwa bei der Arbeiterkammer. -/
theorem frage_zu_lange_befristet :
    unbefristetDurchsetzbar .nein .ja = .ja ∧ unbefristetDurchsetzbar .nein .nein = .nein ∧ unbefristetDurchsetzbar .nein .offen = .offen ∧
    unbefristetDurchsetzbar .ja .ja = .nein := by decide

open UG.Arbeitszeit in
/-- **Frage:** Darf eine österreichische Universität mich als Assistentin länger als 12 Stunden am Tag arbeiten lassen?
    **Antwort:** Ja, bis zu 13 Stunden. Das gilt für wissenschaftliches Personal ohne Krankenanstalten-Arbeitszeitgesetz. In der einzelnen Woche sind höchstens 60 Stunden erlaubt, im Schnitt von bis zu 17 Wochen 48 Stunden. Ein Kollektivvertrag kann den Zeitraum auf zwölf Monate dehnen. Für allgemeines Personal gilt stattdessen das Arbeitszeitgesetz. -/
theorem frage_arbeitszeit_assistenz :
    gilt110 ⟨2027, 1, 1⟩ .wissenschaftlich = .ja ∧ gilt110 ⟨2027, 1, 1⟩ .allgemein = .nein ∧
    tagEingehalten 780 = true ∧ tagEingehalten 781 = false ∧
    wochenEingehalten [3600, 2160] false false = .ja ∧ wochenEingehalten [3601] false false = .nein ∧
    wochenEingehalten (List.replicate 52 2400) true true = .ja := by decide

/-! ## Beschwerde -/

open UG.BehoerdenVerfahren in
/-- **Frage:** Wo lege ich Beschwerde gegen einen Bescheid meiner österreichischen Universität in Studienangelegenheiten ein, und wie lange hat die Universität Zeit?
    **Antwort:** Bei dem Organ, das den Bescheid erlassen hat. Es hat vier Monate für eine Beschwerdevorentscheidung, nicht nur zwei. Ist die Beschwerde weder unzulässig noch verspätet, legt es sie mit dem Akt dem Senat vor, der ein Gutachten erstellen kann. Die Frist für Ihre Beschwerde steht in der Rechtsmittelbelehrung des Bescheids. -/
theorem frage_beschwerde_studium :
    richtigEingebracht true = .ja ∧ vorentscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    vorentscheidungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧ senatVorlegen .nein .nein = .ja := by decide +kernel

open UG.BehoerdenVerfahren in
/-- **Frage:** Kann ich mit 16 Jahren selbst einen Antrag an einer österreichischen Universität stellen?
    **Antwort:** Ja, wenn es um ein studienrechtliches Verfahren geht und Sie studieren oder sich für ein Studium bewerben. Ab 16 sind Sie dort selbst verfahrensfähig. Für jüngere und für andere Verfahren regelt das Universitätsgesetz es nicht. -/
theorem frage_uni_mit_sechzehn :
    verfahrensfaehig ⟨2027, 1, 1⟩ true true 16 = .ja ∧ verfahrensfaehig ⟨2027, 1, 1⟩ true true 15 = .offen ∧
    verfahrensfaehig ⟨2027, 1, 1⟩ false true 17 = .offen := by decide

/-! ## Ghostwriting und Titel -/

open UG.Strafbestimmungen in
/-- **Frage:** Was droht in Österreich, wenn ich jemandem die Bachelorarbeit schreibe?
    **Antwort:** Eine Verwaltungsstrafe bis 25.000 Euro, wenn Sie wissen oder annehmen können, dass die Arbeit als eigene Leistung abgegeben wird. Das gilt auch, wenn Sie kein Geld nehmen. Unschädlich ist nur unentgeltliche Hilfe, die die Eigenständigkeit nicht beeinträchtigt. Wer damit laufend Einkünfte erzielen will, riskiert bis 60.000 Euro. Ist die Tat auch gerichtlich strafbar, gilt stattdessen das Strafrecht. -/
theorem frage_bachelorarbeit_schreiben :
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .ja .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .nein .nein = .nein ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .ja = .nein ∧
    hoechststrafe116a false = 2500000 ∧ hoechststrafe116a true = 6000000 := by decide

open UG.Strafbestimmungen in
/-- **Frage:** Was droht in Österreich, wenn ich einen Doktortitel führe, den ich nicht durch eigene Leistungen erworben habe?
    **Antwort:** Offen nach dem Titel und den Umständen. Wer vorsätzlich unberechtigt einen akademischen Grad führt, riskiert bis 15.000 Euro. Unberechtigt ist er zum Beispiel, wenn er durch ein Plagiat erlangt wurde oder von einer Einrichtung stammt, die vom Sitzstaat nicht anerkannt ist. Ohne Vorsatz gibt es nach dieser Bestimmung keine Strafe. -/
theorem frage_falscher_doktortitel :
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with plagiat := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with nichtAnerkannt := true } = .ja ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .inlaendischerGrad .ja .nein = .ja ∧
    uebertretung116 ⟨2027, 1, 1⟩ .nein .inlaendischerGrad .ja .nein = .nein ∧
    hoechststrafe116 = 1500000 := by decide

end AustrianLawLean.Fragen.UniversitaetPersonalUndStrafen
