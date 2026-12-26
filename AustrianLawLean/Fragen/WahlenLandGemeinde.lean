import AustrianLawLean.Wahlen.Uebersicht

/-!
# Fragen: Wählen in Land und Gemeinde

Beispielfragen zum Wahlrecht in Gemeinde und Land. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WahlenLandGemeinde

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Wahlen
open AustrianLawLean.Wahlen.Uebersicht

/-! ## Gemeinde -/

/-- **Frage:** Sie sind 30, haben die österreichische Staatsbürgerschaft und in einer Kärntner Gemeinde nur einen Zweitwohnsitz.
Dürfen Sie dort den Gemeinderat wählen, und wäre das im Burgenland anders?
    **Antwort:** In Kärnten nicht, dort zählt nur der Hauptwohnsitz. Im Burgenland reicht ein Zweitwohnsitz, wenn er ein
Mittelpunkt Ihres Lebens ist und Sie dort gemeldet sind; eine Ferienwohnung genügt nicht. -/
theorem zweitwohnsitz_kaernten_burgenland :
    gemeindeWaehlt .kaernten (.nurWeitererWohnsitz 30 .oesterreich) = false ∧
      gemeindeWaehlt .burgenland (.nurWeitererWohnsitz 30 .oesterreich) = true := by
  decide +kernel

/-- **Frage:** Sie sind 25, haben die deutsche Staatsbürgerschaft und den Hauptwohnsitz in Wien. Dürfen Sie den Gemeinderat wählen?
    **Antwort:** Nein, dafür braucht es die österreichische Staatsbürgerschaft, denn der Gemeinderat ist in Wien zugleich der
Landtag. Die Bezirksvertretung dürfen Sie wählen. -/
theorem unionsbuerger_in_wien :
    WrGWO.Wahlrecht.wahlberechtigtGemeinderat (.mitHauptwohnsitz 25 .euMitgliedstaat) = false ∧
      WrGWO.Wahlrecht.wahlberechtigtBezirk (.mitHauptwohnsitz 25 .euMitgliedstaat) = true := by
  decide +kernel

/-- **Frage:** Wählen Sie in Niederösterreich den Bürgermeister selbst?
    **Antwort:** Nein. Sie wählen den Gemeinderat, und der wählt den Bürgermeister. -/
theorem noe_buergermeister : buergermeister .niederoesterreich = .gemeinderat := by
  decide +kernel

/-! ## Landtag -/

/-- **Frage:** Sie haben die österreichische Staatsbürgerschaft und sind vor drei Jahren von Vorarlberg nach Deutschland gezogen.
Dürfen Sie den Vorarlberger Landtag wählen oder selbst kandidieren?
    **Antwort:** Wählen ja, aber nur auf Antrag: Ihre letzte Gemeinde muss Sie in die Wählerkartei eintragen. Das geht bis
zehn Jahre nach dem Wegzug. Kandidieren können Sie nicht, dafür müssten Sie im Land wohnen. -/
theorem vorarlberg_aus_dem_ausland :
    landtagWaehlt .vorarlberg (.imAusland 30 3 true) = true ∧ landtagWaehlt .vorarlberg (.imAusland 30 3 false) = false ∧
      landtagWaehlt .vorarlberg (.imAusland 30 11 true) = false ∧
      landtagWaehlbar .vorarlberg (.imAusland 30 3 true) = false := by
  decide +kernel

end AustrianLawLean.Fragen.WahlenLandGemeinde
