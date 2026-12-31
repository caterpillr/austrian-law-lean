import AustrianLawLean.StBSpGDVO.Ausbildung
import AustrianLawLean.StBSpGDVO.Nachweise
import AustrianLawLean.StBSpGDVO.Lehrgang
import AustrianLawLean.StBSpGDVO.Pruefung
import AustrianLawLean.StBSpGDVO.Eignungstest
import AustrianLawLean.StBSpGDVO.Anerkennung

/-!
# Fragen: Steiermärkische Bergsportgesetz-Durchführungsverordnung (StBSpG-DVO)

Beispielfragen an die Module von `AustrianLawLean.StBSpGDVO.Ausbildung`, `Nachweise`, `Lehrgang`, `Pruefung`, `Eignungstest` und `Anerkennung`. Fassung und
Lesarten: siehe Dateikopf der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StBSpGDVO

open AustrianLawLean.StBSpGDVO.Ausbildung
open AustrianLawLean.StBSpGDVO.Nachweise

/-- **Frage:** Sie absolvieren in der Steiermark die Ausbildung zum Berg- und Schiführer mit 60 Tagen für die Anwärterausbildung und
30 Tagen für die weiterführende Ausbildung. Reicht das?
**Antwort:** Nein. § 7 nennt zwar mindestens 30 Tage, die Kurse der weiterführenden Ausbildung (§ 6 Abs 1 StBSpG-DVO) ergeben aber
mindestens 33 Tage (die Angaben „im Ausmaß von“ als Mindestmaß gelesen); dazu kommt eine 14-tägige Praxis (§ 6 Abs 2). -/
theorem frage_ausbildung_90 : dauerOk 60 30 = false := by
  decide

/-- **Frage:** Sie haben bei einer Prüfung der steirischen Berg- und Schiführerausbildung zwei Gegenstände mit „nicht genügend“ beurteilt. Müssen Sie nur diese beiden wiederholen?
**Antwort:** Nein. Bei mehr als einem Gegenstand ist die gesamte Prüfung zu wiederholen (§ 12 Abs 4 StBSpG-DVO). -/
theorem frage_zwei_faecher : folge [(Note.nichtGenuegend, 0), (Note.nichtGenuegend, 0)] = .ganzeWiederholen := by
  decide

/-- **Frage:** Sie haben bei der steirischen Berg- und Schiführerausbildung einen Gegenstand schon zweimal wiederholt und fallen darin wieder mit „nicht genügend“ durch. Dürfen Sie
noch einmal antreten?
**Antwort:** Nein. Ein Gegenstand darf höchstens zweimal wiederholt werden (§ 12 Abs 4 Satz 1 StBSpG-DVO). Nach einer Wiederholung der
gesamten Prüfung darf ein einzelner nicht bestandener Gegenstand noch einmal wiederholt werden (Satz 3 Z 1). -/
theorem frage_dritte_wiederholung : folge [(Note.nichtGenuegend, 2)] = .keineWiederholungMehr := by
  decide

/-- **Frage:** Sie wollen in der Steiermark als Bergführer tätig sein und haben eine Haftpflicht mit 5 Millionen Euro je Schadensfall.
Reicht das?
**Antwort:** Nein. Die Mindestversicherungssumme beträgt 10 Millionen Euro je Schadensfall (§ 2 StBSpG-DVO). -/
theorem frage_haftpflicht_5 : summeAusreichend 500000000 = false := by
  decide

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StBSpGDVO.Lehrgang
open AustrianLawLean.StBSpGDVO.Pruefung
open AustrianLawLean.StBSpGDVO.Eignungstest
open AustrianLawLean.StBSpGDVO.Anerkennung

/-- **Frage:** Sie machen in der Steiermark die Praxis für die Berg- und Schiführerausbildung und haben 8 Tage im Sommer und 7 Tage im Winter geleistet. Reicht das?
**Antwort:** Das ist offen. Verlangt sind mindestens 14 Tage, zur Hälfte im Sommer und im Winter; ob ungleiche Teile genügen, sagt die Verordnung nicht. Dafür spricht, dass 8 und 7 Tage auch je 7 enthalten (§ 6 Abs 2 StBSpG-DVO). -/
theorem frage_stmk_praxis_ungleich : bergfuehrerPraxis 8 7 true true true = .offen := by
  decide

/-- **Frage:** Sie haben in der Steiermark 39 Unterrichtseinheiten zu je 50 Minuten als Praxis für die Sportkletterlehrerausbildung gehalten, beaufsichtigt. Genügt das?
**Antwort:** Nein. Nachzuweisen sind mindestens 40 Einheiten zu je 50 Minuten (§ 22 Abs 3 StBSpG-DVO). -/
theorem frage_stmk_sportklettern_praxis : sportkletterPraxisOk (List.replicate 39 50) true = false := by
  decide

/-- **Frage:** Die Steiermark kündigt eine Canyoningführerprüfung für den 15. Juni 2024 an und macht sie am 16. Mai 2024 kund. Ist das rechtzeitig?
**Antwort:** Nein. Die Ausschreibung ist spätestens einen Monat vor dem Termin kundzumachen, hier also bis 15. Mai 2024 (§ 16 StBSpG-DVO). -/
theorem frage_stmk_ausschreibung_spaet :
    kundmachungRechtzeitig .canyoning ⟨2024, 6, 15⟩ ⟨2024, 5, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind bei der steirischen Sportkletterlehrerprüfung nur bei einer praktischen Teilprüfung durchgefallen. Müssen Sie nur diese wiederholen?
**Antwort:** Nein. Die gesamte Prüfung ist zu wiederholen (§ 26 Abs 5 StBSpG-DVO). -/
theorem frage_stmk_sportklettern_praktisch : folgeSportklettern [] true = .ganzeWiederholen := by
  decide

/-- **Frage:** Sie bewerben sich in der Steiermark zur Berg- und Schiführerausbildung mit 14 anspruchsvollen Felstouren im Tourenbericht. Reicht das?
**Antwort:** Nein. Verlangt sind 15 alpine Felstouren mit mindestens 300 m Wandhöhe im Grad 5 oder höher (§ 8 Abs 3 Z 5 StBSpG-DVO). -/
theorem frage_stmk_tourenbericht_14 : felstourenErfuellt (List.replicate 14 musterTour) = .nein := by
  decide

/-- **Frage:** Sie haben die Berg- und Schiführer-Abschlussprüfung an der Bundessportakademie nach einem Lehrplan von vor Oktober 2018 abgelegt. Ersetzt sie in der Steiermark die Sportkletterlehrerprüfung ohne Weiteres?
**Antwort:** Nein. Es braucht eine eintägige Ergänzungsprüfung zum Kletterniveau mit Lehrauftritt; der Lehrauftritt entfällt, wenn Sie die Abschlussprüfung als Instruktor oder Trainer für Sportklettern nachweisen (§ 39 Abs 1 StBSpG-DVO). -/
theorem frage_stmk_alter_lehrplan : skPruefung (.bspaBergfuehrer false) false false = .mitErgaenzungspruefung true := by
  decide

/-- **Frage:** Sie haben die Wanderführerausbildung des Verbandes alpiner Vereine Österreichs ohne die Wintermodule und wollen in der Steiermark Bergwanderführer werden. Ersetzt das den Ausbildungskurs?
**Antwort:** Nein. Ersetzt wird er nur bei allen Sommer- und Winterausbildungsmodulen (§ 40 Abs 2 StBSpG-DVO). -/
theorem frage_stmk_vavoe_ohne_winter : wanderAusbildungErsetzt (.vavoe false false) = false := by
  decide

end AustrianLawLean.Fragen.StBSpGDVO
