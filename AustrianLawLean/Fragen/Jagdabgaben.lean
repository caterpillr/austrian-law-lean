import AustrianLawLean.LandesAbg.JagdFischereiAllaussagen

/-!
# Fragen: Jagdabgaben (Kärnten, Oberösterreich, Vorarlberg)

Beispielfragen an `LandesAbg.JagdFischereiAllaussagen` und `LandesAbg.JagdFischerei`. Die Antworten gelten im Modell (siehe Dateikopf der Module; die Schuldnergruppen
sind dort verkürzt, Annahme 4, und die Beträge auf ganze Cent abgerundet, Annahme 1). Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jagdabgaben

open LandesAbg.JagdFischerei
open LandesAbg.JagdFischereiAllaussagen

/-- **Frage:** Ich habe in Kärnten eine Jagd um 2 000 Euro im Jahr gepachtet (500 Hektar; der Durchschnittspachtzins aller verpachteten Gemeindejagden im Land liegt bei 8 Euro je Hektar).
    Ich bin österreichischer Staatsbürger. Zahle ich 22 vH von 2 000 Euro?
    **Antwort:** Nein: Der Jagdwert ist mindestens 75 vH des Durchschnittspachtzinses mal Hektar (§ 6a Abs 1 K-JAG), das sind hier 3 000 Euro. Die Abgabe beträgt 22 vH davon, also 660 Euro
    statt 440 Euro. Hätte der Pachtzins genau 3 000 Euro betragen, wäre er selbst der Jagdwert (`ktnJagdwert_eq_pachtzins_iff`); die Abgabe wäre dieselbe. Dass der Mindestjagdwert
    abzurunden ist, ist eine Lesart des Modells. -/
theorem frage_kaernten_niedriger_pachtzins :
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 200000 800 500) = some 66000 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ 200000 = some 44000 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 300000 800 500) = some 66000 := by
  decide

/-- **Frage:** In Oberösterreich stieg der Jagdwert meiner Jagd vom 1. Juni (20 000 Euro) bis zum 31. März auf 20 075 Euro. Wird die Jagdabgabe für das abgelaufene Jagdjahr neu bemessen?
    Und wenn er auf 20 075,01 Euro gestiegen wäre?
    **Antwort:** Nein bei 20 075 Euro: Die Abgabe wird nur neu bemessen, wenn sich der Jagdwert um **mehr als** 75 Euro ändert (§ 4 Abs 2 Oö. Jagdabgabegesetz); die Abgabe bleibt bei 30 vH von
    20 000 Euro, 6 000 Euro. Ja bei 20 075,01 Euro: Dann gilt der Wert vom 31. März. Gleich wie es ausgeht, weicht der maßgebliche Jagdwert nie um mehr als 75 Euro vom Wert am 31. März ab
    (`ooeMassgeblich_abweichung`). Dass das Gesetz die Änderung nach oben und unten meint, ist eine Lesart des Modells. -/
theorem frage_ooe_neubemessung :
    ooeNeubemessung 2000000 2007500 = false ∧ ooeNeubemessung 2000000 2007501 = true ∧
    jagdabgabe .oberoesterreich ⟨true, true, false⟩ (ooeMassgeblicherJagdwert 2000000 2007500) = some 600000 := by
  decide

/-- **Frage:** Ich bin deutscher Staatsbürger, wohne in Deutschland und habe in Vorarlberg eine Jagd um 4 000 Euro gepachtet. Zahle ich 35 vH?
    **Antwort:** Nein, im Modell 15 vH, also 600 Euro: Der niedrigere Satz gilt auch für Unionsbürger, nicht nur für Personen mit Hauptwohnsitz im Inland (§ 4 Jagdabgabegesetz Vorarlberg, Annahme 4
    der Module: Gruppen verkürzt). Wer weder Unionsbürger ist noch den Hauptwohnsitz im Inland hat, zahlt 35 vH, hier 1 400 Euro (`vbg_andere_nie_weniger`). -/
theorem frage_vorarlberg_unionsbuerger :
    jagdabgabe .vorarlberg ⟨true, false, false⟩ 400000 = some 60000 ∧
    jagdabgabe .vorarlberg ⟨false, false, false⟩ 400000 = some 140000 := by
  decide

end AustrianLawLean.Fragen.Jagdabgaben
