import AustrianLawLean.NotPG.Pruefung
import AustrianLawLean.ABAG.Anrechnung

/-!
# Fragen: Notariatsprüfung und Anrechnung von Prüfungen der Rechtsberufe

Beispielfragen an die Module `NotPG.Pruefung` und `ABAG.Anrechnung` (Fassungen am 29. Dezember 2026). Die Antworten gelten im Modell.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Berufspruefungen

open AustrianLawLean.Grundlagen

/-- **Frage:** Ich habe die erste Teilprüfung der Notariatsprüfung zweimal nicht bestanden. Darf ich noch einmal antreten?
    **Antwort:** Nein. Die erste Teilprüfung dürfen Sie nur einmal wiederholen, die zweite zweimal (§ 25 Abs 2 NPG). -/
theorem frage_erste_teilpruefung :
    NotPG.Pruefung.weitererAntritt ⟨2027, 1, 1⟩ .erste [.beurteilt, .beurteilt] = some false ∧
      NotPG.Pruefung.weitererAntritt ⟨2027, 1, 1⟩ .zweite [.beurteilt, .beurteilt] = some true := by decide

/-- **Frage:** Bei meiner Notariatsprüfung steht es im Senat zwei zu zwei, beide Notare sind dagegen, der Vorsitz ist dafür. Habe ich
    bestanden?
    **Antwort:** Nein. Gegen die Stimmen beider Notare kann die Prüfung nicht als bestanden gelten, auch wenn sonst bei Gleichstand
    die Stimme des Vorsitzes entscheidet (§ 24 NPG). -/
theorem frage_gegen_beide_notare : NotPG.Pruefung.senatBesteht ⟨true, true, false, false⟩ = false := by decide

/-- **Frage:** Ich habe die Rechtsanwaltsprüfung bestanden und will ins Notariat. Muss ich die ganze Notariatsprüfung ablegen?
    **Antwort:** Nein, wenn Sie es im Antrag auf Zulassung verlangen und Ihre Antritte zur Notariatsprüfung noch nicht
    ausgeschöpft sind. Dann legen Sie nur eine mündliche Ergänzungsprüfung ab (§ 10 Abs 1 ABAG), die Sie einmal wiederholen dürfen
    (§ 14 Abs 2). -/
theorem frage_anrechnung_berufspruefung :
    ABAG.Anrechnung.anrechnung true true false false = .muendlicheErgaenzung ∧
      ABAG.Anrechnung.weitererAntrittNachAnrechnung ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt] = some false := by decide

/-- **Frage:** Ich habe im Ausland Recht studiert. Werden die Gebühren meiner Ergänzungsprüfung neu festgesetzt, wenn der
    Verbraucherpreisindex um genau zehn Prozent gestiegen ist?
    **Antwort:** Nein, dafür muss er sich um mehr als zehn Prozent ändern (§ 8 Abs 3 ABAG). Neue Beträge gelten für Sie erst ab dem
    übernächsten Monatsersten nach der Verlautbarung der Statistik Austria. -/
theorem frage_zehn_prozent :
    ABAG.Anrechnung.anpassungNoetig 1000 1100 = false ∧ ABAG.Anrechnung.anpassungNoetig 1000 1101 = true ∧
      ABAG.Anrechnung.giltAb ⟨2027, 3, 31⟩ = some ⟨2027, 5, 1⟩ := by decide

end AustrianLawLean.Fragen.Berufspruefungen
