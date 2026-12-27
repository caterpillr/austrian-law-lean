import AustrianLawLean.NRWO.Stimmzettel
import AustrianLawLean.NRWO.Waehlerverzeichnis
import AustrianLawLean.NRWO.Ausschluss
import AustrianLawLean.NRWO.Wahlhandlung

/-!
# Fragen: Nationalratswahl, Wählerverzeichnis und Wahltag

Beispielfragen an die Module zum Ausschluss vom Wahlrecht, zum Wählerverzeichnis, zur Wahlhandlung und zum Stimmzettel
nach der Nationalrats-Wahlordnung 1992. Die Antworten gelten im Modell (siehe Dateikopf der Module) für die heutige Fassung;
die Wahl liegt am 29. September 2024. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NationalratswahlVorgang

open NRWO.Stimmzettel in
/-- **Frage:** Sie machen bei der Nationalratswahl ein Kreuz bei einer Partei und schreiben darunter einen Namen, den man
    kaum lesen kann. Zählt Ihre Stimme? **Antwort:** Ja. Die Stimme zählt für die Partei; eine Vorzugsstimme entsteht aus
    dem unlesbaren Schriftzug nicht. -/
theorem frage_unleserlich :
    pruefe { musterKreuz with eintraege := [⟨1, .land, 1, 0, false⟩] } = .gueltig 1 ∧
    vorzugsstimme { musterKreuz with eintraege := [⟨1, .land, 1, 0, false⟩] } .land = none :=
  kreuz_mit_unleserlichem_namen

open NRWO.Stimmzettel in
/-- **Frage:** Sie machen kein Kreuz, sondern schreiben nur den Namen einer Bewerberin ihrer Landesliste in das passende Feld
    der Spalte ihrer Partei. Zählt das als Stimme für die Partei? **Antwort:** Ja, wenn die Bewerberin auf dieser Liste
    veröffentlicht ist und der Wille eindeutig ist. -/
theorem nrw_frage_nur_name : pruefe musterName = .gueltig 1 := by decide

open NRWO.Stimmzettel in
/-- **Frage:** Sie kreuzen zwei Parteien an und schreiben einen Namen dazu. Zählt Ihre Stimme? **Antwort:** Nein. -/
theorem nrw_frage_zwei_kreuze :
    pruefe { musterName with angezeichnet := [1, 2] } = .ungueltig 4 := by decide

open NRWO.Waehlerverzeichnis in
/-- **Frage:** Ihre Berichtigung des Wählerverzeichnisses wurde abgelehnt, die Entscheidung wurde Ihnen zugestellt. Können
    Sie sich am dritten Tag danach noch beschweren? **Antwort:** Nein. Die Beschwerde ist binnen zwei Tagen bei der Gemeinde
    schriftlich einzubringen. Bei der Europawahl wären es vier Tage. -/
theorem nrw_frage_beschwerde (z : Nat) :
    beschwerdeZulaessig true true z (z + 3) = false ∧
    EuWO.Waehlerverzeichnis.beschwerdeZulaessig true true z (z + 3) = true :=
  ⟨(beschwerde_kuerzer_als_europawahl z 3 (Or.inl rfl)).2, (beschwerde_kuerzer_als_europawahl z 3 (Or.inl rfl)).1⟩

open NRWO.Waehlerverzeichnis in
/-- **Frage:** Der Stichtag ist der 9. Juli 2024, in Ihrer Gemeinde mit 20 000 Einwohnern wird die Einsicht auf eine Woche
    verkürzt. Liegt das Wählerverzeichnis bis zum 8. August auf? **Antwort:** Ja. Die Woche beginnt am 24. Tag nach dem
    Stichtag (2. August) und endet am 30. Tag (8. August); Sonn- und Feiertage verschieben das Ende nicht. -/
theorem nrw_frage_einsicht :
    kundmachungPflicht 20000 = true ∧ einsichtszeitraum (AVG.Fristen.tagNr 2024 7 9) true true =
      some ⟨AVG.Fristen.tagNr 2024 8 2, AVG.Fristen.tagNr 2024 8 8⟩ ∧
    einsichtszeitraum (AVG.Fristen.tagNr 2024 7 5) true true =
      some ⟨AVG.Fristen.tagNr 2024 7 29, AVG.Fristen.tagNr 2024 8 4⟩ := by decide

open NRWO.Ausschluss in
/-- **Frage:** Sie wurden 2023 wegen einer vorsätzlichen Körperverletzung zu drei Jahren unbedingt verurteilt und sitzen die
    Strafe noch ab. Dürfen Sie trotzdem wählen? **Antwort:** Ja, diese Strafe nimmt Ihnen das Wahlrecht nicht. Bei Taten
    außerhalb der Liste des § 22 braucht es dafür mehr als fünf Jahre. -/
theorem frage_haft_drei_jahre :
    ausschluss true (AVG.Fristen.tagNr 2023 3 1) true (.stgb 1 true) ⟨36, 36⟩ = .nein := by decide

open NRWO.Ausschluss in
/-- **Frage:** Sie wurden 2023 nach dem Verbotsgesetz zu zwei Jahren unbedingt verurteilt, im Urteil steht zum Wahlrecht
    nichts. Dürfen Sie trotzdem wählen? **Antwort:** Ja. Seit Oktober 2011 nimmt Ihnen nur das Gericht das Wahlrecht, und
    das muss es im Urteil aussprechen. -/
theorem frage_ohne_ausspruch :
    ausschluss true (AVG.Fristen.tagNr 2023 3 1) false .verbotsgesetz ⟨24, 24⟩ = .nein := by decide

open NRWO.Wahlhandlung in
/-- **Frage:** Sie haben keine Wahlkarte beantragt und am Wahltag keinen Ausweis dabei, aber die Mehrheit der Wahlbehörde
    kennt Sie. Dürfen Sie in Ihrem Wahllokal wählen? **Antwort:** Offen, wenn Sie Ihren Ausweis nur vergessen haben. Bei
    Zweifeln entscheidet die Wahlbehörde, nehmen Sie also einen Ausweis oder eine amtliche Bescheinigung mit. Ja, wenn Sie
    keinen solchen Ausweis besitzen und niemand Einspruch erhebt. Mit Wahlkarte müssen Sie sich immer ausweisen. -/
theorem nrw_frage_ohne_ausweis :
    identitaetZugelassen .nichtDabei true false = .offen ∧ identitaetZugelassen .besitztKeine true false = .ja ∧
    identitaetZugelassen .besitztKeine true true = .nein ∧
    wahlkartenwaehlerZugelassen (AVG.Fristen.tagNr 2024 9 29) true false .ja = some .nein := by decide

open NRWO.Wahlhandlung in
/-- **Frage:** Ihre Großmutter liegt in einem Pflegeheim und kann nicht aufstehen. Kann die Wahlbehörde zu ihr ans Bett
    kommen? **Antwort:** Ja, wenn die Gemeinde für das Heim einen eigenen Wahlsprengel errichtet hat. Die Gemeinde muss
    das nicht tun. Mit Wahlkarte kann auch eine besondere Wahlbehörde zu ihr kommen. Am Bett muss sie unbeobachtet
    ankreuzen können. -/
theorem frage_pflegeheim :
    liegeraumZulaessig (AVG.Fristen.tagNr 2024 9 29) true true true = some true ∧
    liegeraumZulaessig (AVG.Fristen.tagNr 2024 9 29) true true false = some false ∧
    liegeraumZulaessig (AVG.Fristen.tagNr 2024 9 29) false true true = none := by decide

open NRWO.Wahlhandlung in
/-- **Frage:** Dürfen Sie jemanden mit in die Wahlzelle nehmen, weil Sie den Stimmzettel wegen einer Behinderung nicht
    selbst ausfüllen können? **Antwort:** Ja, eine Person Ihrer Wahl, die Sie gegenüber dem Wahlleiter bestätigen. Ohne
    Ihre Wahl und Bestätigung darf auch ein Erwachsenenvertreter nicht helfen. -/
theorem frage_begleitperson :
    hilfeZulaessig (AVG.Fristen.tagNr 2024 9 29) .ja true true = some .ja ∧
    hilfeZulaessig (AVG.Fristen.tagNr 2024 9 29) .ja false false = some .nein := by decide

end AustrianLawLean.Fragen.NationalratswahlVorgang
