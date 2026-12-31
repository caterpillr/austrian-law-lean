import AustrianLawLean.UG.Pruefungsverfahren
import AustrianLawLean.UG.Pruefungen
import AustrianLawLean.UG.Beurteilung
import AustrianLawLean.UG.Anerkennung
import AustrianLawLean.UG.Arbeiten
import AustrianLawLean.UG.Grade
import AustrianLawLean.UG.Nostrifizierung
import AustrianLawLean.UG.StudienbeitragVerfahren

/-!
# Fragen: Prüfungen und Studienabschluss an der Universität

Beispielfragen zu den §§ 46 und 72 bis 92 des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe Dateikopf der
Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PruefungenUndStudienabschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Prüfungen -/

open UG.Pruefungsverfahren in
/-- **Frage:** Kann ich eine negativ beurteilte Prüfung an einer österreichischen Universität anfechten?
    **Antwort:** Ja, aber nur wegen eines schweren Mangels bei der Durchführung; die Note selbst können Sie nicht
    bekämpfen. Ihr Antrag muss innerhalb von vier Wochen ab Bekanntgabe bei der Universität einlangen, und Sie müssen
    den Mangel glaubhaft machen. Die Gründe für die negative Note bekommen Sie auf Antrag schriftlich. Wird die Prüfung
    mit Bescheid aufgehoben, zählt der Antritt nicht; eine Beschwerde gegen den Bescheid bringen Sie bei der Stelle ein,
    die ihn erlassen hat. Für Diplom-, Master- und Doktorarbeiten gibt es diesen Weg nicht. -/
theorem frage_pruefung_anfechten :
    aufhebung true true true .ja .ja .ja = .aufzuheben ∧ aufhebung true false true .ja .ja .ja = .keinWeg ∧
    aufhebung true true true .nein .ja .ja = .unzulaessig ∧ aufhebung false true true .ja .ja .ja = .keinWeg ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    gruendeSchriftlich true true = .ja ∧ beschwerdeBeimBescheidorgan true = .ja ∧
    antrittZaehlt .aufgehoben = false := by
  decide +kernel

open UG.Pruefungsverfahren in
/-- **Frage:** Darf ich an einer österreichischen Universität meine korrigierte Klausur nach fünf Monaten noch ansehen und abfotografieren?
    **Antwort:** Ja, wenn Sie die Einsicht innerhalb von sechs Monaten ab Bekanntgabe der Beurteilung verlangen. Sie
    dürfen die Unterlagen vervielfältigen. Vom Vervielfältigen und von der elektronischen Einsicht ausgenommen sind
    Multiple-Choice-Fragen und Fragen strukturierter mündlicher Prüfungen samt Antwortmöglichkeiten. Ansehen dürfen Sie
    auch diese, nur nicht elektronisch. -/
theorem frage_einsicht_und_kopie :
    einsicht ⟨2027, 1, 12⟩ ⟨2027, 6, 11⟩ = .ja ∧ einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = .nein ∧
    darfVervielfaeltigen ⟨2027, 6, 11⟩ .gewoehnlich = .ja ∧ darfVervielfaeltigen ⟨2027, 6, 11⟩ .multipleChoice = .nein ∧
    darfVervielfaeltigen ⟨2027, 6, 11⟩ .strukturiertMuendlich = .nein ∧
    elektronischeEinsicht ⟨2027, 6, 11⟩ .multipleChoice = .nein ∧
    elektronischeEinsicht ⟨2027, 6, 11⟩ .strukturiertMuendlich = .nein := by
  decide +kernel

open UG.Pruefungen UG.Beurteilung in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Darf ich an einer österreichischen Universität eine bestandene Prüfung wiederholen, um die Note zu verbessern?
    **Antwort:** Ja, einmal, bis zwölf Monate nach der Ablegung und längstens bis zum Abschluss des
    Studienabschnittes oder Studiums. Mit dem Antreten zur Wiederholung wird die bestandene Prüfung nichtig. Die alte
    Note bleibt Ihnen also nicht. -/
theorem frage_positive_pruefung_wiederholen :
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ false false = .ja ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ false false = .nein ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ true false = .nein ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2027, 4, 1⟩ false true = .nein ∧
    erstePruefungNichtig true = .ja := by
  decide +kernel

open UG.Pruefungsverfahren UG.Beurteilung in
/-- **Frage:** Zählt an einer österreichischen Universität eine Prüfung als Antritt, die wegen Schummelns für nichtig erklärt wurde?
    **Antwort:** Ja, wenn die Beurteilung als erschlichen für nichtig erklärt wurde. Die Prüfung wird dann auf die Zahl
    der Wiederholungen angerechnet. -/
theorem frage_schummeln_antritt :
    nichtigkeit .pruefung true .nein .ja = .mitBescheid ∧ antrittsart .mitBescheid = some .nichtigErschlichen ∧
    antrittZaehlt .nichtigErschlichen = true := by
  decide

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

open UG.Grade UG.Beurteilung in
/-- **Frage:** Kann mir mein österreichischer Mastertitel nach mehr als zehn Jahren noch wegen eines Plagiats in der Masterarbeit entzogen werden?
    **Antwort:** Nein, wegen eines Plagiats in Bachelor-, Diplom- oder Masterarbeit geht das nur binnen zehn Jahren ab
    der Beurteilung der Arbeit. Gefälschte Zeugnisse oder Urkunden und anderes schweres Fehlverhalten wie Ghostwriting
    sind von dieser Grenze nicht erfasst. Für Dissertationen gibt es keine Grenze. Davon getrennt kann die Beurteilung
    einer erschlichenen Arbeit selbst für nichtig erklärt werden; dafür nennt das Gesetz keine Frist. -/
theorem frage_titel_nach_plagiat :
    widerruf nurPlagiat .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩ ⟨2040, 1, 7⟩ = .unzulaessig ∧
    widerruf { nurPlagiat with anderesFehlverhalten := .ja } .bachelorDiplomOderMasterarbeit false ⟨2025, 6, 2⟩
      ⟨2040, 1, 7⟩ = .aufzuheben ∧
    widerruf nurPlagiat .dissertationOderAnderes false ⟨2025, 6, 2⟩ ⟨2040, 1, 7⟩ = .aufzuheben ∧
    nichtigkeit .arbeit true .nein .ja = .mitBescheid := by
  decide +kernel

open UG.Grade in
/-- **Frage:** Muss mir eine österreichische Universität den akademischen Grad innerhalb eines Monats verleihen, wenn ich alles erledigt habe?
    **Antwort:** Ja, unverzüglich und längstens innerhalb eines Monats, nachdem Sie alle Voraussetzungen erfüllt haben.
    Bei Diplom-, Master- und Doktoratsstudien gehört dazu auch, dass die positiv beurteilte Arbeit abgeliefert ist. -/
theorem frage_grad_verleihung :
    verleihungsfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = .ja ∧ verleihungsfrist ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = .nein ∧
    voraussetzungenErfuellt .master true false = false ∧ voraussetzungenErfuellt .master true true = true := by
  decide +kernel

open UG.Grade in
/-- **Frage:** Steht mein österreichischer Magister- oder Doktortitel vor dem Namen?
    **Antwort:** Ja. „Mag.“, „Dr.“ und „Dipl.-Ing.“ stehen vor dem Namen. Die übrigen Grade, etwa BSc, MSc oder PhD,
    stehen nach dem Namen. -/
theorem frage_titel_vor_dem_namen :
    vorDemNamen .mag = true ∧ vorDemNamen .dr = true ∧ vorDemNamen .dipIng = true ∧ vorDemNamen .andere = false := by
  decide

open UG.Grade in
/-- **Frage:** Darf ich einen ausländischen akademischen Grad in Österreich führen?
    **Antwort:** Ja, wenn ihn eine anerkannte postsekundäre Einrichtung verliehen hat. Die Eintragung in öffentliche
    Urkunden können Sie verlangen, wenn die anerkannte Einrichtung aus einem (auch ehemaligen) EU- oder EWR-Staat
    stammt. Für Einrichtungen aus anderen Staaten gibt das Gesetz dieses Recht auf Eintragung nicht. -/
theorem frage_auslaendischer_grad :
    darfFuehren true = .ja ∧ eintragungVerlangbar .euOderEwr true = true ∧
    eintragungVerlangbar .euOderEwr false = false ∧ eintragungVerlangbar .drittstaat true = false := by
  decide

open UG.Nostrifizierung in
/-- **Frage:** Kann ich meinen ausländischen Studienabschluss nach einer Abweisung an einer zweiten österreichischen Universität nostrifizieren lassen?
    **Antwort:** Nein, denselben Antrag können Sie nicht bei einer weiteren Universität einbringen, wenn er abgewiesen
    oder zurückgezogen wurde oder noch anhängig ist. Nach einer bloßen Zurückweisung ist es offen. -/
theorem frage_nostrifizierung_zweite_universitaet :
    antragZulaessig .ja true .abgewiesen = .nein ∧ antragZulaessig .ja true .zurueckgezogen = .nein ∧
    antragZulaessig .ja true .anhaengig = .nein ∧ antragZulaessig .ja true .zurueckgewiesen = .offen := by
  decide

/-! ## Studienbeitrag -/

open UG.StudienbeitragVerfahren in
/-- **Frage:** Bekomme ich den Studienbeitrag an einer österreichischen Universität zurück, wenn ich mich während des Semesters beurlauben lassen muss?
    **Antwort:** Ja, wenn der Grund unvorhergesehen und unabwendbar war und die Beurlaubung mehr als die Hälfte des
    Semesters ohne lehrveranstaltungsfreie Zeit umfasst. Sicher ist das bei Beurlaubung bis 30. November im
    Wintersemester und bis 30. April im Sommersemester. Bei späterer Beurlaubung ist es nicht sicher. Den Antrag stellen
    Sie bis Ende Februar beziehungsweise bis 30. September; danach gibt es nichts mehr zurück. -/
theorem frage_rueckerstattung_beurlaubung :
    rueckerstattungNachBeurlaubung true true .ja true true .ja = .ja ∧
    rueckerstattungNachBeurlaubung true true .ja false true .ja = .nein ∧
    rueckerstattungNachBeurlaubung true true .ja true false .ja = .offen ∧
    rueckerstattungNachBeurlaubung true true .ja true true .nein = .nein ∧
    beurlaubungBisFuerRueckerstattung .winter = ⟨11, 30⟩ ∧ beurlaubungBisFuerRueckerstattung .sommer = ⟨4, 30⟩ ∧
    antragBeurlaubungRechtzeitig .winter 2027 ⟨2028, 2, 29⟩ = .ja ∧
    antragBeurlaubungRechtzeitig .winter 2027 ⟨2028, 3, 1⟩ = .nein ∧
    antragBeurlaubungRechtzeitig .winter 2028 ⟨2029, 2, 28⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.PruefungenUndStudienabschluss
