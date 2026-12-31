import AustrianLawLean.UG.Pruefungsverfahren
import AustrianLawLean.UG.Pruefungen
import AustrianLawLean.UG.Beurteilung
import AustrianLawLean.UG.Anerkennung
import AustrianLawLean.UG.Arbeiten
import AustrianLawLean.UG.Grade
import AustrianLawLean.UG.StudienbeitragVerfahren

/-!
# Fragen: Prüfungen und Studienabschluss an der Universität

Beispielfragen zu den §§ 72 bis 92 des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe Dateikopf der
Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PruefungenUndStudienabschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Prüfungen -/

open UG.Pruefungsverfahren in
/-- **Frage:** Kann ich eine negativ beurteilte Prüfung an einer österreichischen Universität anfechten?
    **Antwort:** Ja, aber nur wegen eines schweren Mangels bei der Durchführung; die Note selbst können Sie nicht
    bekämpfen. Sie müssen den Antrag innerhalb von vier Wochen ab Bekanntgabe der Beurteilung stellen und den Mangel
    glaubhaft machen. Wird die Prüfung aufgehoben, zählt der Antritt nicht. Für Diplom-, Master- und Doktorarbeiten
    gibt es diesen Weg nicht. -/
theorem frage_pruefung_anfechten :
    aufhebung true true true .ja .ja .ja = .aufzuheben ∧ aufhebung true false true .ja .ja .ja = .keinWeg ∧
    aufhebung true true true .nein .ja .ja = .unzulaessig ∧ aufhebung false true true .ja .ja .ja = .keinWeg ∧
    antrittZaehlt .aufgehoben = false := by
  decide

open UG.Pruefungsverfahren in
/-- **Frage:** Darf ich an einer österreichischen Universität meine korrigierte Klausur nach fünf Monaten noch ansehen und abfotografieren?
    **Antwort:** Ja, wenn Sie die Einsicht innerhalb von sechs Monaten ab Bekanntgabe der Beurteilung verlangen. Sie dürfen die Unterlagen vervielfältigen. Ausgenommen davon sind
    Multiple-Choice-Fragen und Fragen strukturierter mündlicher Prüfungen samt Antwortmöglichkeiten. -/
theorem frage_einsicht_und_kopie :
    einsicht ⟨2027, 1, 12⟩ ⟨2027, 6, 11⟩ = .ja ∧ einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = .nein ∧
    darfVervielfaeltigen .gewoehnlich = true ∧ darfVervielfaeltigen .multipleChoice = false ∧
    darfVervielfaeltigen .strukturiertMuendlich = false := by
  decide +kernel

open UG.Beurteilung in
/-- **Frage:** Muss eine österreichische Universität mein Zeugnis innerhalb von vier Wochen ausstellen?
    **Antwort:** Ja. Das Zeugnis ist unverzüglich, längstens innerhalb von vier Wochen nach der beurteilten Leistung
    auszustellen. Fällt das Ende auf ein Wochenende oder einen Feiertag, ist offen, ob der nächste Werktag noch genügt. -/
theorem frage_zeugnis_frist :
    zeugnisHoechstfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ zeugnisHoechstfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    zeugnisHoechstfrist ⟨2027, 1, 3⟩ ⟨2027, 2, 1⟩ = .offen := by
  decide +kernel

/-! ## Anerkennung -/

open UG.Anerkennung in
/-- **Frage:** Kann mir eine österreichische Universität aus meiner HTL mehr als 60 ECTS anrechnen?
    **Antwort:** Nein. Aus berufsbildenden und allgemeinbildenden höheren Schulen können höchstens 60 ECTS anerkannt
    werden, mit beruflichen Kompetenzen zusammen höchstens 90. Für Prüfungen an Universitäten und anderen anerkannten
    postsekundären Einrichtungen nennt das Gesetz keine solche Grenze. -/
theorem frage_hoechstausmass_schule :
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .bhs .nein 61 0 0 = .nein ∧
    imHoechstausmass 30 60 31 0 = false ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .postsekundaer .nein 120 0 0 = .ja := by
  decide

/-! ## Arbeit und Titel -/

open UG.Arbeiten in
/-- **Frage:** Kann ich verhindern, dass meine Masterarbeit in der Bibliothek einer österreichischen Universität benützt wird?
    **Antwort:** Ja, für längstens fünf Jahre. Den Antrag stellen Sie anlässlich der Übergabe der Arbeit und machen
    glaubhaft, dass wichtige rechtliche oder wirtschaftliche Interessen gefährdet sind. Dann ist dem Antrag
    stattzugeben. Länger als fünf Jahre lässt das Gesetz nicht zu. -/
theorem frage_masterarbeit_sperren :
    sperre true 5 .ja = .stattzugeben ∧ sperre true 6 .ja = .nichtFuerDieseDauer ∧
    sperre true 5 .nein = .keinAnspruch := by
  decide

open UG.Grade in
/-- **Frage:** Kann mir mein österreichischer Mastertitel nach mehr als zehn Jahren noch wegen eines Plagiats in der Masterarbeit entzogen werden?
    **Antwort:** Nein, wegen eines Plagiats in Bachelor-, Diplom- oder Masterarbeit geht das nur binnen zehn Jahren ab
    der Beurteilung der Arbeit. Gefälschte Zeugnisse oder Urkunden und anderes schweres Fehlverhalten wie Ghostwriting
    sind von dieser Grenze nicht erfasst. Für Dissertationen gibt es keine Grenze. -/
theorem frage_titel_nach_plagiat :
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2040, 1, 7⟩ = .unzulaessig ∧
    widerruf { nurPlagiat with anderesFehlverhalten := .ja } .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩
      ⟨2040, 1, 7⟩ = .aufzuheben ∧
    widerruf nurPlagiat .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2040, 1, 7⟩ = .aufzuheben := by
  decide +kernel

/-! ## Studienbeitrag -/

open UG.StudienbeitragVerfahren in
/-- **Frage:** Bekomme ich den Studienbeitrag an einer österreichischen Universität zurück, wenn ich mich während des Semesters beurlauben lassen muss?
    **Antwort:** Ja, wenn der Grund unvorhergesehen und unabwendbar war und die Beurlaubung mehr als die Hälfte des
    Semesters ohne lehrveranstaltungsfreie Zeit umfasst. Sie muss dafür im Wintersemester bis 30. November und im
    Sommersemester bis 30. April erfolgen. Den Antrag stellen Sie bis Ende Februar beziehungsweise bis 30. September. -/
theorem frage_rueckerstattung_beurlaubung :
    rueckerstattungNachBeurlaubung true true .ja true true = .ja ∧
    rueckerstattungNachBeurlaubung true true .ja false true = .nein ∧
    beurlaubungBisFuerRueckerstattung .winter = ⟨11, 30⟩ ∧ beurlaubungBisFuerRueckerstattung .sommer = ⟨4, 30⟩ ∧
    antragRueckerstattungBeurlaubungBis .winter = ⟨2, 28⟩ ∧ antragRueckerstattungBeurlaubungBis .sommer = ⟨9, 30⟩ := by
  decide

end AustrianLawLean.Fragen.PruefungenUndStudienabschluss
