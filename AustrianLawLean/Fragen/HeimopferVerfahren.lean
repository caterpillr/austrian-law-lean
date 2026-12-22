import AustrianLawLean.HOG.Verfahren

/-!
# Fragen: Heimopferrente, Antrag und Verfahren

Beispielfragen zu `HOG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeimopferVerfahren

open AustrianLawLean.HOG.Verfahren

/-- **Frage:** Eine Person, deren Voraussetzungen schon am 1. Juli 2017 zutrafen, hat den Antrag am 29. Juni 2018 beim
Gemeindeamt abgegeben; beim Entscheidungsträger lag er erst am 9. Juli 2018. Gebührt die Rente ab Juli 2017?
**Antwort:** Ja. Der beim Gemeindeamt eingebrachte Antrag gilt als ursprünglich beim Träger eingebracht (§ 5 Abs 2 HOG),
und der 29. Juni 2018 liegt im ersten Jahr (§ 5 Abs 1 Satz 2). -/
theorem frage_gemeindeamt :
    (antragstag .gemeindeamt ⟨2018, 6, 29⟩ ⟨2018, 7, 9⟩).map (beginn inkrafttreten inkrafttreten)
      = some (.am ⟨2017, 7, 1⟩) := gemeindeamt_wahrt_frist.1

/-- **Frage:** Dieselbe Person hat erst am 2. Juli 2018 beim Entscheidungsträger beantragt. Gebührt die Rente noch ab
Juli 2017, wenn ihr Anspruch nicht erst auf der neuen Rechtslage (§ 19b Abs 1) beruht?
**Antwort:** Offen. Der 1. Juli 2018 war ein Sonntag; ob das Jahr am 30. Juni oder erst am verschobenen Jahrestag endet,
entscheidet das Modell nicht. Sonst gebührt sie ab August 2018. -/
theorem frage_zweiter_juli :
    beginn inkrafttreten inkrafttreten ⟨2018, 7, 2⟩ = .offen ⟨2017, 7, 1⟩ ⟨2018, 8, 1⟩ := by decide +kernel

/-- **Frage:** Eine Person weigert sich ohne triftigen Grund, unerlässliche Angaben zu machen, wurde aber auf die Folgen
nicht hingewiesen. Kann die Leistung mit Bescheid abgelehnt werden?
**Antwort:** Nein, solange der nachweisliche Hinweis fehlt (§ 5 Abs 5 HOG). -/
theorem frage_ohne_hinweis : ablehnung true .ja .nein false = .hinweisFehlt := by decide

/-- **Frage:** Am 1. Dezember 2026 beginnt für eine Person mit Heimopferrente eine Freiheitsstrafe. Ist die Anzeige am
30. Dezember 2026 noch rechtzeitig?
**Antwort:** Nein, wenn die vier Wochen ab dem Tag der Änderung laufen (Lesart des Modells, nicht ab der Kenntnis). Sie enden dann am Dienstag, dem 29. Dezember 2026 (§ 8 HOG). -/
theorem frage_anzeige : anzeigeRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .nein := by decide +kernel

/-- **Frage:** Eine Person hat eine Leistung zu Unrecht bezogen. Weder sie noch ein Vertreter hat bewusst Falsches
angegeben oder Wesentliches verschwiegen, und weder sie noch ein Vertreter musste den Fehler erkennen. Muss sie nach
§ 9 HOG ersetzen?
**Antwort:** Nein, nicht nach § 9 Satz 1; weitere Regeln des Entscheidungsträgers zum Ersatz und den Abzug von Übergenüssen nach § 2 Abs 1 bildet das Modell nicht ab. -/
theorem frage_gutglaeubig : ersatz true false .nein = some .nein := ersatz_nur_erkennen .nein

/-- **Frage:** Ein Antrag wurde wegen eines Rechtsirrtums zu Unrecht abgelehnt. Muss nach § 7 Abs 3 HOG rückwirkend der
gesetzliche Zustand hergestellt werden?
**Antwort:** Offen. Ja, wenn der Rechtsirrtum ein offenkundiges Versehen ist. Das ist er nach dem VwGH zum gleich
formulierten § 101 ASVG (Analogie) nur, wenn eine klare und eindeutige Bestimmung unrichtig ausgelegt wurde und das
redlicherweise nicht bestritten werden kann. -/
theorem frage_rechtsirrtum : herstellen .nein .offen ⟨2020, 3, 1⟩ = .offen ∧
    herstellen .nein .ja ⟨2020, 3, 1⟩ = .abTag ⟨2020, 3, 1⟩ := by decide

/-- **Frage:** Wie hoch war die Heimopferrente im Jahr 2022?
**Antwort:** Im Modell 347,40 € im Monat (vor einer Anrechnung nach § 2 Abs 1): 300 €, jährlich mit den Faktoren der
§§ 19a und 19c bis 19f angepasst und jeweils gerundet. -/
theorem frage_betrag_2022 : betragCent 2022 = some 34740 := betraege_2018_bis_2022.2.2.2.2.2.1

end AustrianLawLean.Fragen.HeimopferVerfahren
