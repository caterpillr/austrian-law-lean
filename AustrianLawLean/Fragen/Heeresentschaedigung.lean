import AustrianLawLean.HEG.Dienstbeschaedigung
import AustrianLawLean.HEG.Ueberleitung

/-!
# Fragen: Heeresentschädigungsgesetz (Unfall beim Bundesheer, Überleitung alter Renten)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heeresentschaedigung

open AustrianLawLean.HEG.Dienstbeschaedigung AustrianLawLean.HEG.Ueberleitung

/-- **Frage:** Sie leisten in Österreich den Präsenzdienst und verunglücken während eines Ausgangs auf dem Weg nach Hause. Kann das als
    Dienstbeschädigung zählen?
    **Antwort:** Ja. Der Weg zwischen der Wohnung und dem Ort der militärischen Dienstleistung beim Ausgang ist erfasst, auch in einer
    Fahrgemeinschaft, wenn die Regeln über Arbeitsunfälle erfüllt sind (§ 1 Abs 3 Z 6 und 12 Heeresentschädigungsgesetz). -/
theorem frage_ausgang :
    anerkennung ⟨2024, 5, 10⟩ .wehrpflichtiger (.weg ⟨.ausgang, true, false⟩) .ja = some .ja := by
  decide

/-- **Frage:** Sie sind in Österreich Zeitsoldat mit Krankenversicherung und fahren vom Dienst zum Arzt, ohne das Ihrer
    Dienststelle vorher zu sagen. Ist der Weg deshalb sicher als Dienstbeschädigung geschützt?
    **Antwort:** Das ist offen. Die Sonderregel für Arztwege gilt nur, wenn der Arztbesuch der Dienststelle vorher bekanntgegeben wurde;
    ob eine andere Vorschrift den Weg erfasst, ist gesondert zu prüfen (§ 1 Abs 3 Z 9 lit a Heeresentschädigungsgesetz). -/
theorem frage_arztweg :
    anerkennung ⟨2024, 5, 10⟩ .wehrpflichtiger (.weg ⟨.arzt false, false, true⟩) .ja = some .offen := by
  decide

/-- **Frage:** Reicht es in Österreich, wenn Sie Ihren Anspruch nach einem Unfall beim Bundesheer beim Gemeindeamt anmelden?
    **Antwort:** Ja. Die Anmeldung beim Gemeindeamt gilt als richtig eingebracht und wird an die Allgemeine
    Unfallversicherungsanstalt weitergeleitet (§ 2 Abs 2 Heeresentschädigungsgesetz). -/
theorem frage_heeresentschaedigung_gemeindeamt : anmeldungWirksam .gemeindeamt = .ja := by
  decide

/-- **Frage:** Sie beziehen in Österreich eine einkommensabhängige Leistung, die aus dem früheren Heeresversorgungsgesetz übergeleitet
    wurde (etwa den Erhöhungsbetrag), und haben das Regelpensionsalter erreicht. Wird Ihr Einkommen noch geprüft?
    **Antwort:** Nein. Von der Einkommensprüfung ist abzusehen (§ 25 Abs 5 Heeresentschädigungsgesetz). -/
theorem frage_einkommen_pension :
    einstellungAbMonat (List.replicate 6 ⟨200000, 100000, true⟩) 24204 = none := by
  decide

/-- **Frage:** Sie beziehen in Österreich eine Waisenrente nach dem früheren Heeresversorgungsgesetz, die in das neue Gesetz übergeleitet
    wurde, sind 23 Jahre alt und haben Ihr ordentliches Studium an einer Universität erst nach dem 30. Juni 2016 begonnen. Bekommen Sie die Waisenrente weiter?
    **Antwort:** Das ist offen. Die Sonderregel des § 22 Heeresentschädigungsgesetz nennt nur Studien, die vor dem 1. Juli 2016
    begonnen wurden. Ob für Sie stattdessen die allgemeine Regel für Studierende gilt (§ 252 Abs 2 Z 1 ASVG), sagt der Text nicht.
    Nächster Schritt: Fragen Sie bei der Allgemeinen Unfallversicherungsanstalt nach. Annahme: Sie studieren ernsthaft. -/
theorem frage_heeresentschaedigung_waise_studium :
    waisenrenteStudium ⟨1998, 3, 10⟩ ⟨2022, 1, 10⟩ true true true ⟨2016, 10, 1⟩ .ja = some .offen := by
  decide

/-- **Frage:** Bekommen Sie in Österreich als Bezieher eines Erhöhungsbetrages nach dem Heeresentschädigungsgesetz die
    Rezeptgebühr für eine anerkannte Dienstbeschädigung ersetzt?
    **Antwort:** Ja, wenn Sie den Erhöhungsbetrag am 30. Juni 2016 bezogen haben und weiter beziehen (§ 39
    Heeresentschädigungsgesetz). Nächster Schritt: Den Ersatz bekommen Sie vom Bundesamt für Soziales und Behindertenwesen (nicht von
    der Allgemeinen Unfallversicherungsanstalt). -/
theorem frage_rezeptgebuehr :
    rezeptgebuehrErsatz ⟨2024, 1, 1⟩ true true true false false false = some .ja := by
  decide

end AustrianLawLean.Fragen.Heeresentschaedigung
