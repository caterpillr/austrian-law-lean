import AustrianLawLean.StBSpGDVO.Ausbildung
import AustrianLawLean.StBSpGDVO.Nachweise

/-!
# Fragen: Steiermärkische Bergsportgesetz-Durchführungsverordnung (StBSpG-DVO)

Beispielfragen an die Module von `AustrianLawLean.StBSpGDVO.Ausbildung` und `AustrianLawLean.StBSpGDVO.Nachweise`. Fassung und
Lesarten: siehe Dateikopf der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StBSpGDVO

open AustrianLawLean.StBSpGDVO.Ausbildung
open AustrianLawLean.StBSpGDVO.Nachweise

/-- **Frage:** Sie absolvieren in der Steiermark die Ausbildung zum Berg- und Schiführer mit 60 Tagen für die Anwärterausbildung und
30 Tagen für die weiterführende Ausbildung. Reicht das?
**Antwort:** Ja. Die Gesamtdauer beträgt 90 Tage (§ 7 StBSpG-DVO). -/
theorem frage_ausbildung_90 : dauerOk 60 30 = true := by
  decide

/-- **Frage:** Sie haben bei der Prüfung zwei Gegenstände mit „nicht genügend“ beurteilt. Müssen Sie nur diese beiden wiederholen?
**Antwort:** Nein. Bei mehr als einem Gegenstand ist die gesamte Prüfung zu wiederholen (§ 12 Abs 4 StBSpG-DVO). -/
theorem frage_zwei_faecher : folge [(Note.nichtGenuegend, 0), (Note.nichtGenuegend, 0)] = .ganzeWiederholen := by
  decide

/-- **Frage:** Sie haben einen Gegenstand schon zweimal wiederholt und fallen darin wieder mit „nicht genügend“ durch. Dürfen Sie
noch einmal antreten?
**Antwort:** Nein. Ein Gegenstand darf höchstens zweimal wiederholt werden (§ 12 Abs 4 Satz 1 StBSpG-DVO). Ob eine Gesamtwiederholung
der Prüfung diese Zählung zurücksetzt, sagt der Text nicht: das ist offen. -/
theorem frage_dritte_wiederholung : folge [(Note.nichtGenuegend, 2)] = .keineWiederholungMehr := by
  decide

/-- **Frage:** Sie wollen in der Steiermark als Bergführer tätig sein und haben eine Haftpflicht mit 5 Millionen Euro je Schadensfall.
Reicht das?
**Antwort:** Nein. Die Mindestversicherungssumme beträgt 10 Millionen Euro je Schadensfall (§ 2 StBSpG-DVO). -/
theorem frage_haftpflicht_5 : summeAusreichend 500000000 = false := by
  decide

end AustrianLawLean.Fragen.StBSpGDVO
