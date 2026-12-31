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

/-- **Frage:** Sie arbeiten in Salzburg seit 1. Juni 2024 im anerkannten Jagdbetrieb, und Ihr Dienstgeber stimmt einem früheren Antritt zu.
    Dürfen Sie am 1. Dezember 2026 zur Berufsjägerprüfung antreten?
    **Antwort:** Ja, wenn die übrigen Voraussetzungen erfüllt sind. Der frühere Antritt ist frühestens sechs Monate vor dem Ende der
    dreijährigen Verwendung zulässig (§ 2 Abs 1 lit h Satz 2 Berufsjägergesetz Salzburg). Am 30. November 2026 wäre es noch nicht zulässig. Die Rechnung kommt ohne Kurs- und Forstzeit aus; angerechnete Zeiten verkürzen die Frist.
    Ohne Zustimmung und ohne Ende des Dienstverhältnisses gilt die volle Dreijahresfrist. -/
theorem frage_salzburg_frueher_antritt :
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, kursMonate := 0, forstMonate := 0, vorzeitig := true, zulassungstag := ⟨2026, 12, 1⟩ } = true ∧
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, kursMonate := 0, forstMonate := 0, vorzeitig := true, zulassungstag := ⟨2026, 11, 30⟩ } = false ∧
    zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, kursMonate := 0, forstMonate := 0, vorzeitig := false, zulassungstag := ⟨2026, 12, 1⟩ } = false := by
  decide

/-- **Frage:** Sie haben in Salzburg die Berufsjägerprüfung nicht bestanden. Wann dürfen Sie wiederholen, und wie oft?
    **Antwort:** Nein, frühestens einen Monat nach dem Prüfungstag, und nur einmal (§ 6 Abs 6 Berufsjägergesetz Salzburg). Vor Ablauf
    des Monats oder bei einer zweiten Wiederholung gibt es nach dem Wortlaut keine Wiederholung. -/
theorem frage_salzburg_wiederholung :
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja ∧
    wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    wiederholungFruehestens 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein := by
  decide

end Salzburg

end AustrianLawLean.Fragen.Berufsjaeger
