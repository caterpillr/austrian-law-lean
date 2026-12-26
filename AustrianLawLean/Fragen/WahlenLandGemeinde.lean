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

/-- **Frage:** Ich bin 30, Österreicher und habe in einer Kärntner Gemeinde nur einen Zweitwohnsitz. Darf ich dort den
Gemeinderat wählen? Wäre das im Burgenland anders?
    **Antwort:** In Kärnten nicht: Es braucht den Hauptwohnsitz (§ 17 Abs 1 K-GBWO). Im Burgenland reicht ein weiterer Wohnsitz,
wenn er die Voraussetzungen erfüllt (§ 17 GemWO). -/
theorem zweitwohnsitz_kaernten_burgenland :
    gemeindeWaehlt .kaernten (.nurWeitererWohnsitz 30 .oesterreich) = false ∧
      gemeindeWaehlt .burgenland (.nurWeitererWohnsitz 30 .oesterreich) = true := by
  decide +kernel

/-- **Frage:** Ich bin Deutsche mit Hauptwohnsitz in Wien und 25. Darf ich den Gemeinderat wählen?
    **Antwort:** Den Gemeinderat nicht: Er ist zugleich der Landtag, dort wählen nur Österreicher (§ 16 Abs 1 GWO). Die
Bezirksvertretung dürfen Sie als Unionsbürgerin wählen (§ 16 Abs 2 GWO). -/
theorem unionsbuerger_in_wien :
    WrGWO.Wahlrecht.wahlberechtigtGemeinderat (.mitHauptwohnsitz 25 .euMitgliedstaat) = false ∧
      WrGWO.Wahlrecht.wahlberechtigtBezirk (.mitHauptwohnsitz 25 .euMitgliedstaat) = true := by
  decide +kernel

/-- **Frage:** Wählen in Niederösterreich die Bürger den Bürgermeister?
    **Antwort:** Nein, der Gemeinderat wählt ihn aus seiner Mitte (§ 26 NÖ GO, § 40 STROG). -/
theorem noe_buergermeister : buergermeister .niederoesterreich = .gemeinderat := by
  decide +kernel

/-! ## Landtag -/

/-- **Frage:** Ich bin vor drei Jahren von Vorarlberg nach Deutschland gezogen und Österreicherin. Darf ich den Landtag wählen
oder selbst kandidieren?
    **Antwort:** Wählen ja, wenn die Verlegung des Hauptwohnsitzes nicht mehr als zehn Jahre zurückliegt (§ 19 Abs 2 LTWG) und
Sie sich bei Ihrer letzten Gemeinde auf Antrag in die Wählerkartei eintragen lassen (§§ 3 Abs 2, 4 Wählerkarteigesetz).
Ohne Eintragung nicht. Gewählt werden nein: Wählbar sind nur Landesbürger (§ 21 Abs 1 LTWG). -/
theorem vorarlberg_aus_dem_ausland :
    landtagWaehlt .vorarlberg (.imAusland 30 3 true) = true ∧ landtagWaehlt .vorarlberg (.imAusland 30 3 false) = false ∧
      landtagWaehlt .vorarlberg (.imAusland 30 11 true) = false ∧
      landtagWaehlbar .vorarlberg (.imAusland 30 3 true) = false := by
  decide +kernel

end AustrianLawLean.Fragen.WahlenLandGemeinde
