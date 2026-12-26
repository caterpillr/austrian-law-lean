import AustrianLawLean.StudHG.Entgelt
import AustrianLawLean.StudHG.Statut
import AustrianLawLean.StudHG.Schlichtung

/-!
# Fragen: Studentenheim – Entgelt, Kaution, Heimstatut, Schlichtung

Beispielfragen an die Module `StudHG/Entgelt.lean`, `StudHG/Statut.lean` und `StudHG/Schlichtung.lean` (Studentenheimgesetz).
Fassungen (StudHG): § 5 `NOR40212075`, § 9 `NOR40212080`, § 10 `NOR40212081`, § 11 `NOR40212082`, § 13 `NOR40212084`,
§ 14 `NOR40212085`, § 15 `NOR40212086`, § 18 `NOR40212090`, § 20 `NOR40212091`. Die Antworten gelten für Handlungen ab dem
1. September 2019 und im Modell (siehe Abschnitt „Lesarten“ der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StudentenheimEntgelt

open AustrianLawLean.Grundlagen

open StudHG.Entgelt in
/-- **Frage:** Darf Ihr Heimbetreiber das Entgelt mitten im Studienjahr erhöhen, weil er die Zimmer neu eingerichtet hat?
    **Antwort:** Nein, dafür nicht. Während des Studienjahres darf das Entgelt nur steigen, um höhere Tarife, Steuern oder Gebühren
    auszugleichen. Eine neue Einrichtung zählt nicht dazu. -/
theorem frage_erhoehung_einrichtung : erhoehungVereinbar true .anderer 3000 5000 = false := by decide

open StudHG.Entgelt in
/-- **Frage:** Eine Gebühr für Ihren Heimplatz steigt um 4 € im Monat. Darf Ihr Vertrag deswegen 6 € Erhöhung vorsehen?
    **Antwort:** Nein, nach unserer Lesart nicht mehr als die 4 €. Eine Erhöhung um 4 € kann vereinbart werden. Ohne Vereinbarung darf der
    Betreiber das Entgelt nicht von sich aus erhöhen. -/
theorem frage_erhoehung_gebuehr :
    erhoehungVereinbar true .gebuehren 600 400 = false ∧ erhoehungVereinbar true .gebuehren 400 400 = true := by decide

open StudHG.Entgelt in
/-- **Frage:** Sie wohnen in einem Heim ohne Heimvertretung, und das Heimstatut gibt die Kautionszinsen an sie. Bekommen Sie die Zinsen?
    **Antwort:** Ja. Die Zinsen gehen nur dann an die Heimvertretung, wenn es eine gibt. Sonst bekommen Sie Kaution und Zinsen nach dem
    Ende des Vertrags zurück, soweit sie nicht für berechtigte Forderungen verbraucht werden. -/
theorem frage_kautionszinsen : zustehendeZinsen [⟨1800, false, true⟩] = 1800 := by decide

open StudHG.Entgelt in
/-- **Frage:** Sie haben 700 € Kaution bezahlt, 12 € Zinsen sind angefallen, und 90 € werden zu Recht abgezogen. Wie viel bekommen Sie zurück?
    **Antwort:** Offen, solange nicht feststeht, ob die Zinsen an die Heimvertretung gehen. Ohne Heimvertretung oder ohne Regel dazu im
    Heimstatut sind es 622 €. Mit beidem sind es 610 €. Zurückzahlen muss der Betreiber unverzüglich. -/
theorem frage_kaution_rueckgabe :
    rueckzahlung 70000 [⟨1200, false, false⟩] 9000 = 62200 ∧ rueckzahlung 70000 [⟨1200, true, true⟩] 9000 = 61000 := by
  decide

open StudHG.Statut in
/-- **Frage:** In Ihrem Benützungsvertrag steht nichts zu den Kautionszinsen. Fehlt damit eine Pflichtangabe?
    **Antwort:** Ja, die Kautionszinsen müssen im Vertrag stehen. Ob der Vertrag deshalb ungültig ist, sagt das Gesetz nicht. -/
theorem frage_kautionszinsen_fehlen :
    fehlendeAngaben (alleVertragsangaben.filter (· != .kautionszinsen)) = [.kautionszinsen] := by decide

open StudHG.Statut in
/-- **Frage:** Ihre Heimvertretung lehnt das neue Heimstatut ab. Darf der Betreiber es trotzdem gleich erlassen?
    **Antwort:** Nein, zuerst muss der Schlichter befasst werden. Erst wenn auch mit seiner Vermittlung keine Einigung gelingt, darf der
    Betreiber das Statut allein erlassen. -/
theorem frage_statut_gleich : statutErlassung true false false .offen = .schlichterZuBefassen := by decide

open StudHG.Statut in
/-- **Frage:** Das Heimstatut Ihres Heims wird im Studienjahr ab 1. September 2026 geändert. Gilt die Änderung schon ab 1. September 2027?
    **Antwort:** Nein, ohne frühere Vereinbarung nicht. Die Änderung wirkt erst mit Beginn des übernächsten Studentenheimjahres, in diesem
    Beispiel also am 1. September 2028. -/
theorem frage_statut_aenderung : aenderungWirksamAb ⟨2026, 9, 1⟩ none = some ⟨2028, 9, 1⟩ := by decide

open StudHG.Statut in
/-- **Frage:** Sie beziehen Studienbeihilfe. Haben Sie in jedem Studentenheim Vorrang vor anderen?
    **Antwort:** Nein, nicht in jedem Heim. Sicher ist der Vorrang nur in Heimen, die der Bund zu sozialen Zwecken fördert. Auch dort gilt
    er nur, wenn Ihre Aufnahme zum Widmungszweck passt und Sie wegen der Entfernung vom Heimatort einen Platz brauchen. -/
theorem frage_vorrang : vorzuziehen true true ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .ja ∧
    vorzuziehen true false ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .offen := by decide

open StudHG.Schlichtung in
/-- **Frage:** Sie haben eine Heimvertretung und streiten mit dem Betreiber über eine Nachzahlung. Können Sie gleich zum Schlichter?
    **Antwort:** Nein, noch nicht. Vorher muss die Einigung mit dem Betreiber auch mit Hilfe der Heimvertretung gescheitert sein. -/
theorem frage_schlichter_sofort : anrufungZulaessig true false true = false := by decide

open StudHG.Schlichtung in
/-- **Frage:** Kostet Sie das Schlichtungsverfahren im Studentenheim etwas?
    **Antwort:** Nein, für Heimbewohner ist es kostenlos. Ob der Betreiber etwas zahlen muss, sagt das Gesetz nicht. -/
theorem frage_schlichtung_kosten : kostenlos .heimbewohner = some true ∧ kostenlos .betreiber = none := by decide

open StudHG.Schlichtung in
/-- **Frage:** Ihre Klagefrist endet am 30. April 2027, Sie ersuchen am 1. März den Schlichter, und er bestätigt das Ende am 31. März. Läuft die Frist länger?
    **Antwort:** Ja, sie ist während des Verfahrens gehemmt, wenn Sie den Schlichter anrufen durften und das Verfahren ordentlich fortführen.
    Sie endet frühestens am 30. und spätestens am 31. Mai 2027. Verlassen Sie sich auf den 30. Mai. -/
theorem frage_hemmung_studhg :
    gehemmtesEnde { karfreitagNotifiziert := .nein } ⟨2024, 4, 30⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ true
      = some (⟨2027, 5, 30⟩, ⟨2027, 5, 31⟩) := by decide +kernel

open StudHG.Entgelt in
/-- **Frage:** Ihr Heim wird im Sommer als Beherbergungsbetrieb geführt und nichts ist dazu vereinbart. Müssen Sie trotzdem zahlen?
    **Antwort:** Offen. Allein wegen des Sommerbetriebs ruht Ihre Zahlung nicht, weil das im Vertrag vereinbart sein müsste. Sie kann aber
    aus einem anderen Grund wegfallen, etwa wenn Sie Ihren Platz nicht benützen können. -/
theorem frage_sommer : ruhenDerHauptpflichten false true = false := by decide

end AustrianLawLean.Fragen.StudentenheimEntgelt
