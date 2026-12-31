import AustrianLawLean.KrntBJPG.Zulassung
import AustrianLawLean.SlbgBJG.Zulassung

/-!
# Fragen: Berufsjägerprüfung in Kärnten und Salzburg

Beispielfragen an die Module `KrntBJPG.Zulassung` (Fassung am 31. Dezember 2026) und `SlbgBJG.Zulassung`
(Fassung am 31. Dezember 2026). Die Antworten gelten im Modell; Sie finden die Vorschriften in den Klammern.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Berufsjaeger

open AustrianLawLean.Grundlagen

section Kaernten
open AustrianLawLean.KrntBJPG.Zulassung

/-- **Frage:** Sie sind in Kärnten 18 Jahre alt, waren drei Jahre Jagdpraktikant in einem anerkannten Betrieb, hatten zwei Jahre
    Jagdkarten, führen ein Tagebuch, haben zwei Fachkurse besucht und die Schulpflicht erfüllt. Dürfen Sie zur Berufsjägerprüfung zugelassen werden?
    **Antwort:** Ja, wenn die Behörde Ihre Eignung, die Voraussetzungen für eine Jagdkarte und die Voraussetzungen für ein Forstschutzorgan bejaht
    (§ 7 Abs 1 lit c, d und g K-BJPG). Die Verwendung, die Fachkurse und die Schulpflicht erfüllen Sie. -/
theorem frage_kaernten_zulassung :
    zulassung beispielBewerber ⟨.ja, .ja, .ja, .offen⟩ = .zugelassen ∧
    zulassung beispielBewerber ⟨.ja, .nein, .ja, .offen⟩ = .nichtZugelassen := by
  decide

/-- **Frage:** In Kärnten haben Sie nur 20 Monate Praxiszeit, aber zwölf Jahre Jagdschutzdienst. Dürfen Sie trotzdem zugelassen werden?
    **Antwort:** Offen. Bei mindestens zehn Jahren Jagdschutzdienst ist die Praxiszeit nachzusehen, wenn Ihre Befähigung hinreichend ist
    (§ 7 Abs 3 K-BJPG). Ob sie das ist, entscheidet der Landesjägermeister; hier ist es nicht festgestellt. Ist sie nicht gegeben, bleibt
    es bei nein. -/
theorem frage_kaernten_nachsicht :
    zulassung beispielNachsicht ⟨.ja, .ja, .ja, .ja⟩ = .zugelassen ∧
    zulassung beispielNachsicht ⟨.ja, .ja, .ja, .offen⟩ = .offen ∧
    zulassung beispielNachsicht ⟨.ja, .ja, .ja, .nein⟩ = .nichtZugelassen := by
  decide

end Kaernten

section Salzburg
open AustrianLawLean.SlbgBJG.Zulassung

/-- **Frage:** Sie arbeiten in Salzburg seit 1. Juni 2024 im anerkannten Jagdbetrieb, haben den dreimonatigen Berufsjägerkurs besucht, und
    Ihr Dienstgeber stimmt einem früheren Antritt zu. Dürfen Sie die Berufsjägerprüfung am 1. September 2026 ablegen?
    **Antwort:** Ja, wenn die übrigen Voraussetzungen erfüllt sind. Mit drei Monaten Kurs endet die Ausbildungszeit am 1. März 2027, und
    der frühere Antritt ist ab sechs Monaten davor zulässig (§ 2 Abs 1 lit h Berufsjägergesetz Salzburg). Am 31. August 2026 oder ohne
    Zustimmung und ohne Ende des Dienstverhältnisses geht es noch nicht. Dabei ist nur der Kurs angerechnet: Auch die Zeit Ihrer
    forstlichen Ausbildung zählt, höchstens mit zwölf Monaten; dann geht es entsprechend früher (§ 2 Abs 1 Schlussteil). -/
theorem frage_salzburg_frueher_antritt :
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := true, pruefungstag := ⟨2026, 9, 1⟩ } = true ∧
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := true, pruefungstag := ⟨2026, 8, 31⟩ } = false ∧
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := false, pruefungstag := ⟨2026, 9, 1⟩ } = false := by
  decide

/-- **Frage:** Sie haben in Salzburg die Berufsjägerprüfung nicht bestanden. Wann dürfen Sie wiederholen, und wie oft?
    **Antwort:** Einmal, und frühestens nach einem Monat (§ 6 Abs 6 Berufsjägergesetz Salzburg).
    Ob schon der Tag genau einen Monat nach der Prüfung zählt, ist offen. -/
theorem frage_salzburg_wiederholung :
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja ∧
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    wiederholungFruehestens 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by
  decide

/-- **Frage:** Was kostet die Berufsjägerprüfung in Salzburg, und wann ist zu zahlen?
    **Antwort:** Zahlen müssen Sie bis zum Beginn der Prüfung. Wie viel, legt heute die Salzburger Jägerschaft fest (§ 3 Abs 5
Berufsjägergesetz Salzburg); fragen Sie dort nach. Im Rechtsinformationssystem steht noch eine Verordnung zum alten Gesetz von
1964 mit 25,44 Euro; ob sie noch gilt, ist offen. -/
theorem frage_salzburg_gebuehr :
    gebuehrEntrichtet none 2544 true = .offen ∧ gebuehrEntrichtet (some pruefungsgebuehrAltCent) 2544 false = .nein := by
  decide

end Salzburg

end AustrianLawLean.Fragen.Berufsjaeger
