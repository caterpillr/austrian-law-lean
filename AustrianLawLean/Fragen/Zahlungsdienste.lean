import AustrianLawLean.ZaDiG.NichtAutorisiert

/-!
# Fragen: Zahlungsdienste und Phishing

Beispielfragen an die Module von AP 77 (Zahlungsdienstegesetz 2018). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zahlungsdienste

/-! ## Nicht autorisierte Zahlungen -/

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Von meinem Konto wurden 3 000 Euro abgebucht, die ich nicht freigegeben habe; die Bank
    erfuhr am Montag (Geschäftstag 10) davon. Muss sie mir den Betrag bis zum Ende des folgenden
    Geschäftstags erstatten, auch wenn sie mir grobe Fahrlässigkeit vorwirft? **Antwort:** Ja, nach
    § 67 Abs 1 ZaDiG 2018 bis zum Ende des folgenden Geschäftstags (Geschäftstag 11); ob ich selbst
    haften muss, klärt sich danach nach § 68 und ändert die Erstattungspflicht nicht. Nur bei berechtigtem
    Betrugsverdacht entfällt sie (§ 67 Abs 2). -/
theorem frage_erstattung_folgender_geschaeftstag :
    erstattungFuer { schadenCent := 300000, verletzung63 := .grob } false 10 = .erstattenBis 11 := by
  decide

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Ich habe auf einer gefälschten Bankseite meine Daten eingegeben, war dabei aber nur
    leicht fahrlässig. Hafte ich der Bank dann für den vollen Schaden von 5 000 Euro? **Antwort:** Nein,
    bei leichter Fahrlässigkeit höchstens bis 50 Euro (§ 68 Abs 1 ZaDiG 2018); bei grober Fahrlässigkeit
    wäre es der gesamte Schaden, der aber nach den Umständen geteilt werden kann (§ 68 Abs 3 und 4).
    Angenommen ist, dass die Zahlungen auf einem missbräuchlich verwendeten Zahlungsinstrument beruhen
    (Wertung `instrumentMissbraucht := .ja`); bleibt das offen, ist die Haftung bei leichter Fahrlässigkeit
    `.selbstbehaltOffen`. -/
theorem frage_leichte_fahrlaessigkeit_50_euro :
    haftung { schadenCent := 500000, verletzung63 := .leicht, instrumentMissbraucht := .ja } = .bis 5000 := by
  decide

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Meine Bank hat die Zahlung allein mit Kartennummer und Prüfziffer ausgeführt, ohne
    zweiten Faktor. Hafte ich dafür, auch wenn ich meine Kartendaten grob fahrlässig weitergegeben
    habe? **Antwort:** Nein, verlangt der Zahlungsdienstleister keine starke Kundenauthentifizierung,
    ist der Zahler nicht zum Schadenersatz verpflichtet (§ 68 Abs 5 ZaDiG 2018); nur bei betrügerischer
    Absicht des Zahlers wäre es anders. -/
theorem frage_ohne_starke_kundenauthentifizierung :
    haftung { schadenCent := 100000, verletzung63 := .grob,
              starkeKundenauthentifizierungVerlangt := false,
              nachweis := { unterstuetzendeBeweismittel := true } } = .keine := by
  decide

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Ich habe meine Karte sofort gesperrt, trotzdem wurde danach noch einmal abgebucht.
    Hafte ich für diese spätere Abbuchung? **Antwort:** Nein, für Schäden aus der Nutzung nach der
    Anzeige haftet der Zahler nicht, wenn er nicht in betrügerischer Absicht gehandelt hat (§ 68 Abs 6
    ZaDiG 2018). -/
theorem frage_abbuchung_nach_sperre :
    haftung { schadenCent := 20000, verletzung63 := .grob, nachAnzeige := true,
              nachweis := { unterstuetzendeBeweismittel := true } } = .keine := by
  decide

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Ich bemerke erst nach 14 Monaten, dass vor 14 Monaten ein Betrag zu Unrecht abgebucht
    wurde; die Bank hat mir die Kontoauszüge laufend zur Verfügung gestellt. Kann ich noch eine
    Berichtigung verlangen? **Antwort:** Nein, hat der Zahlungsdienstleister die Angaben mitgeteilt oder
    zugänglich gemacht, endet die Frist spätestens 13 Monate nach dem Tag der Belastung (§ 65 Abs 1
    ZaDiG 2018); für Verbraucher darf nichts anderes vereinbart werden. -/
theorem frage_berichtigung_nach_14_monaten :
    ruegeVersaeumt true (ruegefristMonate true none) ⟨2027, 1, 4⟩ ⟨2028, 3, 4⟩ = .ja := by
  decide +kernel

open ZaDiG.NichtAutorisiert in
/-- **Frage:** Ein angeblicher Bankmitarbeiter hat mich angerufen, und ich habe die Überweisungen
    selbst in meiner Banking-App freigegeben. Kann ich die Erstattung nach § 67 ZaDiG 2018 verlangen?
    **Antwort:** Offen. Nach § 58 Abs 1 ZaDiG 2018 gilt ein Zahlungsvorgang „nur dann als autorisiert, wenn“
    der Zahler zugestimmt hat; ob jede Zustimmung genügt, auch die durch Täuschung veranlasste, sagt das
    Gesetz nicht. Das Modell setzt Zustimmung und Autorisierung gleich (`autorisiert`): Hat der Zahler
    zugestimmt, greifen weder § 67 noch § 68, und das Ergebnis lautet `autorisiert`. Das ist eine
    Modellannahme, keine Rechtsprechung: In OGH 7 Ob 95/24g (28. 8. 2024, Rz 10) ging der Kläger selbst von
    autorisierten Zahlungen aus, weshalb eine Haftung nach §§ 67, 68 „keinesfalls in Betracht“ kam; ob die
    Zustimmung bei Täuschung gilt, ist damit nicht entschieden, und ob grobe Fahrlässigkeit vorlag,
    entscheidet das Modell nicht. -/
theorem frage_phishing_eigene_freigabe :
    haftung { schadenCent := 2765000, verletzung63 := .grob, zustimmung := true,
              nachweis := { unterstuetzendeBeweismittel := true } } = .autorisiert ∧
    erstattungFuer { schadenCent := 2765000, zustimmung := true } false 10 = .autorisiert := by
  decide

end AustrianLawLean.Fragen.Zahlungsdienste
