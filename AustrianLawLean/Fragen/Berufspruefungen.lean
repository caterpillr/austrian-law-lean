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
    **Antwort:** Nein. Die erste Teilprüfung darf nur einmal wiederholt werden (§ 25 Abs 2 NPG); bei der zweiten Teilprüfung wären es zwei
    Wiederholungen. -/
theorem frage_erste_teilpruefung :
    NotPG.Pruefung.weitererAntritt ⟨2027, 1, 1⟩ .erste [.beurteilt, .beurteilt] = some false ∧
      NotPG.Pruefung.weitererAntritt ⟨2027, 1, 1⟩ .zweite [.beurteilt, .beurteilt] = some true := by decide

/-- **Frage:** Bei der Notariatsprüfung steht es im Senat zwei zu zwei, beide Notare sind dagegen, der Vorsitz dafür. Habe ich bestanden?
    **Antwort:** Nein. Gegen die Stimme beider Notare kann das Gesamtergebnis nicht auf ‚bestanden‘ lauten (§ 24 NPG), auch wenn sonst bei
    Stimmengleichheit die Stimme des Vorsitzes den Ausschlag gibt. -/
theorem frage_gegen_beide_notare : NotPG.Pruefung.senatBesteht ⟨true, true, false, false⟩ = false := by decide

/-- **Frage:** Ich habe die Rechtsanwaltsprüfung bestanden und will Notarin oder Notar werden. Muss ich die ganze Notariatsprüfung ablegen?
    **Antwort:** Nein, wenn ich es im Antrag auf Zulassung verlange: dann ist nur noch eine mündliche Ergänzungsprüfung abzulegen (§ 10 Abs 1
    ABAG). Sie darf nur einmal wiederholt werden (§ 14 Abs 2). Angenommen ist, dass ich die Notariatsprüfung nicht schon ausgeschöpft habe. -/
theorem frage_anrechnung :
    ABAG.Anrechnung.anrechnung true true false false = .muendlicheErgaenzung ∧
      ABAG.Anrechnung.weitererAntrittNachAnrechnung ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt] = some false := by decide

/-- **Frage:** Ich habe im Ausland Recht studiert. Gibt es für die Gebühren meiner Ergänzungsprüfung eine neue Höhe, sobald der Verbraucherpreisindex um genau zehn Prozent gestiegen ist?
    **Antwort:** Nein. Erst bei einer Änderung um mehr als zehn vom Hundert ist neu festzusetzen (§ 8 Abs 3 ABAG). Die neuen Beträge gelten ab
    dem übernächsten Monatsersten, nachdem Statistik Austria die Indexänderung verlautbart hat. Die Ergänzungsprüfung nach einer anderen
    Berufsprüfung (§ 10) richtet sich dagegen nach den Gebühren dieser Prüfung (§ 14 Abs 2). -/
theorem frage_zehn_prozent :
    ABAG.Anrechnung.anpassungNoetig 1000 1100 = false ∧ ABAG.Anrechnung.anpassungNoetig 1000 1101 = true ∧
      ABAG.Anrechnung.giltAb ⟨2027, 3, 31⟩ = some ⟨2027, 5, 1⟩ := by decide

end AustrianLawLean.Fragen.Berufspruefungen
