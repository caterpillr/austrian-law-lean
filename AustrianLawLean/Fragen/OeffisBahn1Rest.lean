import AustrianLawLean.UUG.Sicherheitsuntersuchung
import AustrianLawLean.EisbuchG.Verfahren

/-!
# Fragen: Unfalluntersuchung im Bereich Schiene und Eisenbahnbuch

Beispielfragen an die Module des Unfalluntersuchungsgesetzes (§§ 5, 9, 18, 27) und des Eisenbahnbuchanlegungsgesetzes (§§ 22, 25, 43).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OeffisBahn1Rest

open AustrianLawLean.UUG.Sicherheitsuntersuchung
open AustrianLawLean.EisbuchG.Verfahren

/-! ## Unfalluntersuchungsgesetz -/

/-- **Frage:** Muss die Sicherheitsuntersuchungsstelle in Österreich eine Zugkollision untersuchen, bei der eine Person innerhalb von 30 Tagen an
ihren Verletzungen stirbt?
**Antwort:** Ja. Ein schwerer Unfall im Bereich Schiene ist jedenfalls zu untersuchen (§ 9 Abs 2 und § 5 Abs 3 Unfalluntersuchungsgesetz). -/
theorem frage_bahn_zugunglueck_untersuchung :
    untersuchungPflicht (schwererUnfall beispielZugUnglueck) .nein .nein = .ja := by
  decide +kernel

/-- **Frage:** Ist in Österreich ein sonstiger Unfall auf der Schiene mit fünf Schwerverletzten ein schwerer Unfall, wenn er weder die Sicherheit des Betriebes
noch das Sicherheitsmanagement offensichtlich berührt?
**Antwort:** Nein. Bei einem sonstigen Unfall verlangt das Gesetz zusätzlich offensichtliche Auswirkungen auf die Regelung der Sicherheit
des Betriebes oder auf das Sicherheitsmanagement (§ 5 Abs 3 Unfalluntersuchungsgesetz). -/
theorem frage_bahn_sonstiger_unfall :
    schwererUnfall beispielSonstigerUnfall = .nein := by
  decide +kernel

/-- **Frage:** Müssen in Österreich die Akten einer Sicherheitsuntersuchung nach einem Unfall mit einem Todesopfer, der im März 2024 abgeschlossen wurde,
bis März 2044 aufbewahrt werden?
**Antwort:** Ja. Bei Unfällen mit Todesopfern sind die Akten 20 Jahre aufzubewahren, ab Abschluss des Verfahrens (§ 18 Abs 2
Unfalluntersuchungsgesetz). -/
theorem frage_bahn_akten_todesopfer :
    aufbewahrungBis ⟨2024, 3, 1⟩ true = some ⟨2044, 3, 1⟩ := by
  decide +kernel

/-- **Frage:** Droht Ihnen in Österreich eine Geldstrafe bis 20 000 Euro, wenn Sie im Dezember 2026 geschützte Informationen über einen Vorfall weitergeben
und dabei keine gerichtlich strafbare Handlung begehen?
**Antwort:** Ja, wenn die Information nach dem Gesetz geschützt ist. Das ist dann eine Verwaltungsübertretung, die die
Bezirksverwaltungsbehörde mit bis zu 20 000 Euro ahndet (§ 27 Abs 1 Unfalluntersuchungsgesetz). Ob die Information geschützt ist, prüft
das Modell nicht; es nimmt es als Eingabe. -/
theorem frage_bahn_weitergabe_strafe :
    verwaltungsuebertretung .ja .nein ⟨2026, 12, 1⟩ = some .ja ∧ geldstrafeHoechstEuro = 20000 := by
  decide +kernel

/-! ## Eisenbahnbuchanlegungsgesetz -/

/-- **Frage:** Können Sie als Grundstückseigentümer in Österreich Ihre Ansprüche noch anmelden, wenn Sie am Endpunkt des Edicts, dem 13. April 2026,
einlangen?
**Antwort:** Ja. Die Anmeldung ist am Endpunkt selbst rechtzeitig (§ 22 Abs 2 Eisenbahnbuchanlegungsgesetz). Der 13. April 2026 ist
ein Montag, dort wird nichts verschoben; ein Tag später ist die Anmeldung nicht mehr rechtzeitig (§ 25 Abs 1 und 3). -/
theorem frage_bahn_anmeldung_endpunkt :
    anmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ ⟨2026, 4, 13⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ist in Österreich eine Anmeldung Ihrer Ansprüche noch zulässig, wenn Sie sie am 20. April 2026 einbringen, das Edict aber am 15. April 2026
endet?
**Antwort:** Nein. Eine verspätete Anmeldung ist zurückzuweisen; eine Erstreckung oder Wiedereinsetzung gibt es nicht (§ 25 Abs 1 und 3
Eisenbahnbuchanlegungsgesetz). -/
theorem frage_bahn_anmeldung_verspaetet :
    anmeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 15⟩ ⟨2026, 4, 20⟩ = .nein := by
  decide +kernel

/-- **Frage:** Gilt in Österreich Ihr Schweigen als Widerspruch gegen die Anlegung eines Eisenbahnbuchs für eine Bahn, die noch nicht im Betrieb ist, wenn
Sie nur zwölf Tage vor dem Endpunkt verständigt wurden und nicht zugestimmt haben?
**Antwort:** Ja. Wer nach § 22 Abs 6 zu verständigen war, nicht mindestens 14 Tage vor Ablauf der Edictalfrist verständigt wurde und nicht
zugestimmt hat, gilt so, als habe er Widerspruch angemeldet (§ 25 Abs 4 Eisenbahnbuchanlegungsgesetz). Für Bahnen im Betrieb gilt das
nach dem Wortlaut des § 37 nicht. -/
theorem frage_bahn_widerspruch_fiktiv :
    widerspruchFiktiv ⟨2026, 4, 13⟩ ⟨2026, 4, 1⟩ .nein .ja = .ja := by
  decide +kernel

/-- **Frage:** Kann in Österreich das Handelsministerium die Frist eines Edicts zur Anmeldung Ihrer Ansprüche verlängern, wenn Sie den Termin ohne Ihr Verschulden
nicht halten können?
**Antwort:** Nein. Die Verlängerung nach § 42 Abs 1 betrifft nur die Gesuchsfristen der §§ 19 und 35; die Anmeldefrist kann nicht erstreckt
werden (§ 25 Abs 1). -/
theorem frage_bahn_anmeldung_verlaengerung :
    verlaengerbar .anmeldung22 .ja = .nein := rfl

end AustrianLawLean.Fragen.OeffisBahn1Rest
