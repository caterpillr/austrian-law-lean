import AustrianLawLean.KFG.AlteFahrzeuge
import AustrianLawLean.KFG.Beiraete
import AustrianLawLean.KFG.Strafrahmen

/-!
# Fragen: Alte Autos, alte Kennzeichen und Strafen nach dem Kraftfahrgesetz

Alltagsfragen dazu, was in Österreich für alte Autos und Kennzeichen gilt, wohin das Geld für Wunschkennzeichen fließt und was bei Verstößen gegen das KFG droht (§§ 131a, 131b, 132 und 134 KFG). Die Antworten gelten im Modell (siehe Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OldtimerUndAutostrafen

open AustrianLawLean.KFG

open AlteFahrzeuge in
/-- **Frage:** Mein Auto wurde 1965 zum ersten Mal zugelassen und hat keine Gurte. Muss ich in Österreich welche einbauen?
    **Antwort:** Nein. Autos mit erster Zulassung vor 1968 sind davon ausgenommen (§ 132 Abs 2 KFG). Auch eine Scheibenwaschanlage und ein Tacho sind für sie nicht vorgeschrieben, ein Blinker schon. Ob Kinder ohne Gurt mitfahren dürfen, ist eine andere Frage. -/
theorem frage_auto_1965_ohne_gurte :
    ausgenommen ⟨1965, 5, 1⟩ .anderes .sicherheitsgurte = true ∧ ausgenommen ⟨1965, 5, 1⟩ .anderes .scheibenwaschanlage = true ∧ ausgenommen ⟨1965, 5, 1⟩ .anderes .tacho = true ∧ ausgenommen ⟨1965, 5, 1⟩ .anderes .blinker = false ∧ ausgenommen ⟨1968, 1, 1⟩ .anderes .sicherheitsgurte = false := by decide

open AlteFahrzeuge in
/-- **Frage:** Ist mein altes Kennzeichen ohne blaues EU-Feld in Österreich noch gültig?
    **Antwort:** Ja, Sie müssen es nicht tauschen (§ 132 Abs 15 KFG). Ungültig sind seit 2003 nur die alten weißen Tafeln an Mopedautos. Im Ausland kann zusätzlich ein A-Aufkleber nötig sein. -/
theorem frage_kennzeichen_ohne_eu_feld :
    tafelGueltig .ohneEuZeichen ⟨2026, 12, 28⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2002, 12, 31⟩ = true ∧ tafelGueltig .weissAmMopedauto ⟨2003, 1, 1⟩ = false := by decide

open Beiraete in
/-- **Frage:** Wohin fließt in Österreich das Geld für Wunschkennzeichen?
    **Antwort:** In den Verkehrssicherheitsfonds (§ 131a KFG). Von 100 Euro bekommt der Bund 40, die Länder teilen sich 60. Die Länder dürfen damit nur Projekte, Forschung und Planung zur Verkehrssicherheit bezahlen, zum Beispiel keine Straßensanierung. -/
theorem frage_geld_wunschkennzeichen :
    anteilBundCent 10000 = 4000 ∧ anteilLandCent 10000 1 1 = 6000 ∧ zweckErlaubt true .projekte = true ∧ zweckErlaubt true .forschung = true ∧ zweckErlaubt true .planung = true ∧ zweckErlaubt true .fondsverwaltung = false ∧ zweckErlaubt true .anderes = false := by decide

open Beiraete in
/-- **Frage:** Mein altes Auto steht nicht auf der österreichischen Liste der historischen Fahrzeuge. An wen wende ich mich?
    **Antwort:** Direkt an den Beirat für historische Fahrzeuge beim Verkehrsministerium (§ 131b KFG). Er kann ein Gutachten von Ihnen verlangen. Genehmigt wird das Auto danach vom Landeshauptmann. -/
theorem frage_oldtimer_liste : antrag .aufListe = (.beirat, true) ∧ antrag .empfehlung = (.beirat, true) ∧ antrag .genehmigung = (.landeshauptmann, false) := by decide

open Strafen in
/-- **Frage:** Ich habe mit abgefahrenen Reifen einen Blechschaden verursacht. Der andere und ich haben die Ausweise gezeigt. Bekomme ich in Österreich trotzdem eine Strafe wegen der Reifen?
    **Antwort:** Nach dem Kraftfahrgesetz nein (§ 134 Abs 2 KFG). Es genügt auch, sofort die Polizei zu verständigen. Bei Verletzten gilt das nicht. Strafen nach der Straßenverkehrsordnung sind eine andere Frage. -/
theorem frage_blechschaden_reifen :
    keineVerwaltungsuebertretung true false true false = true ∧ keineVerwaltungsuebertretung true true false false = true ∧ keineVerwaltungsuebertretung true false false false = false ∧ keineVerwaltungsuebertretung false true true false = false := by decide

open Strafen Strafrahmen in
/-- **Frage:** Darf mich die Polizei in Österreich nach einer Autokontrolle festhalten lassen, bis ich Geld hinterlege?
    **Antwort:** Ihr Auto ja, solange die verlangte Sicherheit nicht bezahlt ist (§ 134 Abs 4 und 4a KFG). Sie darf höchstens 6.500 Euro betragen. Dauert das länger als 72 Stunden, darf die Behörde das Auto beschlagnahmen. Ob die Polizei Sie selbst festnehmen darf, steht nicht im KFG. -/
theorem frage_sicherheit_autokontrolle :
    sicherheitZulaessig 6500 = true ∧ sicherheitZulaessig 6501 = false ∧ fortsetzungVerhindern true false = true ∧ fortsetzungVerhindern true true = false ∧ beschlagnahmeMoeglich 72 true = false ∧ beschlagnahmeMoeglich 73 true = true := by decide

open Strafrahmen in
/-- **Frage:** Was kostet es in Österreich, den Auspuff absichtlich knallen zu lassen?
    **Antwort:** Mindestens 300 Euro und höchstens 10.000 Euro, wenn der Lärm ungebührlich ist (§ 134 Abs 3 KFG). Die Polizei kann 300 Euro gleich an Ort und Stelle kassieren. -/
theorem frage_auspuff_knallen : rahmen .fehlzuendung = (300, 10000) ∧ sofortkassaMoeglich .fehlzuendung 300 = true ∧ sofortkassaMoeglich .fehlzuendung 299 = false := by decide

open Strafrahmen in
/-- **Frage:** Ich fahre einen Lkw und habe in Deutschland zu kurz geschlafen. Kann mich die Polizei in Österreich dafür bestrafen lassen?
    **Antwort:** Ja, auch für Verstöße gegen die Ruhezeit im Ausland (§ 134 Abs 1a KFG). Nicht, wenn der Verstoß vorbei ist und Sie nachweisen, dass Sie dafür schon im Ausland bestraft wurden. Bei einem schweren Verstoß sind es mindestens 200 Euro. -/
theorem frage_ruhezeit_ausland :
    auslandstatBestraft true true false false = true ∧ auslandstatBestraft true true false true = false ∧ auslandstatBestraft true true true true = true ∧ mindeststrafeEuro .schwer = 200 := by decide

end AustrianLawLean.Fragen.OldtimerUndAutostrafen
