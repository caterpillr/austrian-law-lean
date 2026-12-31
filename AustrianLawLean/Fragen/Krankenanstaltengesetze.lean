import AustrianLawLean.KKAO.Aufenthaltskostenbeitrag
import AustrianLawLean.VlbgSpitalG.Kostenbeitrag

/-!
# Fragen: Zahle ich im Spital einen Tagesbeitrag, und wie lange?

Fragen von Patientinnen und Patienten in Kärnten und Vorarlberg zu den täglichen Beiträgen bei einem Spitalsaufenthalt. Die
Antworten gelten im Modell; Einzelheiten und Vorbehalte stehen in `KKAO/Aufenthaltskostenbeitrag.lean` (K-KAO § 57) und
`VlbgSpitalG/Kostenbeitrag.lean` (Spitalgesetz Vorarlberg § 85). Die Beträge der Textfassung sind Ausgangsbeträge; die
jährlich angepassten Beträge stehen in den Kundmachungen und sind nicht im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krankenanstaltengesetze

open AustrianLawLean.KKAO.Aufenthaltskostenbeitrag in
/-- **Frage:** Muss ich in Kärnten für meinen Spitalaufenthalt einen täglichen Beitrag zahlen, wenn ich sozialversichert bin, in
der allgemeinen Gebührenklasse liege und die Kasse die Behandlung zur Gänze bezahlt? **Antwort:** Ja, außer Sie sind unter 18
Jahre alt oder fallen unter eine Ausnahme nach § 57 Abs 2 (Mutterschaft, Organspende, Rezeptgebührbefreiung, schon geleisteter Kostenbeitrag nach anderem Bundesrecht). Dann zahlen Sie
höchstens an 28 Kalendertagen im Jahr den Aufenthaltskostenbeitrag, dazu 1,45 Euro und 0,73 Euro je Tag. Im Beispiel mit
5 Tagen sind es beim Ausgangsbetrag 18,15 Euro für den Aufenthaltskostenbeitrag und 7,25 Euro für den Beitrag von 1,45 Euro
(K-KAO § 57 Abs 1, 4, 5 und 7). -/
theorem frage_kaernten_tagesbeitrag :
    aufenthaltskostenbeitrag (some satzGesetz) (musterSvAllgemein 5 0) = .cent 1815 ∧
      beitragAbs4 (musterSvAllgemein 5 0) = .cent 725 := by decide

open AustrianLawLean.KKAO.Aufenthaltskostenbeitrag in
/-- **Frage:** Muss ich in Kärnten Beiträge für meinen Spitalaufenthalt zahlen, wenn ich wegen einer Mutterschaft oder der Geburt
meines Kindes im Spital bin? **Antwort:** Nein. Wer wegen einer Mutterschaft, im Krankheitsfall im Zusammenhang damit oder als
Folge der Niederkunft aufgenommen wird, ist von den drei Beiträgen ausgenommen (K-KAO § 57 Abs 2). -/
theorem frage_kaernten_geburt_frei :
    aufenthaltskostenbeitrag (some satzGesetz) { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 ∧
      beitragAbs4 { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 ∧
      beitragAbs5 { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 := by decide

open AustrianLawLean.VlbgSpitalG.Kostenbeitrag in
/-- **Frage:** Muss ich in Vorarlberg für meinen Spitalaufenthalt einen Kostenbeitrag zahlen, wenn ich sozialversichert bin, in
der allgemeinen Pflegeklasse liege und die Kasse oder der Landesgesundheitsfonds die Behandlung bezahlt? **Antwort:** Ja, außer
Sie sind unter 18 Jahre alt oder fallen unter eine Ausnahme nach § 85 Abs 5. Dann zahlen Sie je Pflegetag 7,82 Euro, dazu
1,45 Euro und 0,73 Euro, höchstens an 28 Kalendertagen im Jahr. Die 7,82 Euro sind der Ausgangsbetrag, der sich zum 1. Jänner
mit dem Preisindex ändert; ob
eine soziale Härte vorliegt und der niedrigere Betrag gilt, bestimmt eine Verordnung, die hier nicht geprüft ist; insoweit
bleibt die Antwort offen (Spitalgesetz § 85 Abs 1, 2, 3, 5, 6 und 7). Im Beispiel mit 5 Tagen sind es ohne soziale Härte
39,10 Euro für den Kostenbeitrag und 7,25 Euro für den Finanzierungsbeitrag. -/
theorem frage_vorarlberg_kostenbeitrag :
    kostenbeitrag (some satzVoll) (some satzVerringert) .nein (musterSv 5 0) = .cent 3910 ∧
      finanzierungsbeitrag (some satzAbs2) (musterSv 5 0) = .cent 725 := by decide

open AustrianLawLean.VlbgSpitalG.Kostenbeitrag in
/-- **Frage:** Zahle ich in Vorarlberg als Sonderklassepatient denselben Betrag wie in der allgemeinen Klasse? **Antwort:** Nein.
In der Sonderklasse zahlt man nicht den Kostenbeitrag und den Finanzierungsbeitrag des § 85 Abs 1 und 2, sondern den Beitrag
von 73 Cent je Pflegetag, höchstens 28 Tage im Jahr (§ 85 Abs 3), außer Sie fallen unter eine Ausnahme nach § 85 Abs 5
(etwa unter 18 Jahren). Die Pflegegebühren selbst regelt das Gesetz an anderer Stelle
und sind hier nicht gerechnet. -/
theorem frage_vorarlberg_sonderklasse :
    beitragAbs3 (some satzAbs3) { musterSv 10 0 with allgemeineKlasse := false, gebuehrenersatz := false } = .cent 730 ∧
      kostenbeitrag (some satzVoll) (some satzVerringert) .nein
        { musterSv 10 0 with allgemeineKlasse := false, gebuehrenersatz := false } = .cent 0 ∧
      finanzierungsbeitrag (some satzAbs2) { musterSv 10 0 with allgemeineKlasse := false, gebuehrenersatz := false } = .cent 0 := by
  decide

open AustrianLawLean.VlbgSpitalG.Kostenbeitrag in
/-- **Frage:** Muss ich in Vorarlberg zahlen, wenn ich unter 18 Jahre alt bin und im Spital liege? **Antwort:** Nein. Patientinnen
und Patienten unter 18 Jahren sind von allen drei Beiträgen ausgenommen (Spitalgesetz § 85 Abs 5 lit a). -/
theorem frage_vorarlberg_unter_18 :
    kostenbeitrag (some satzVoll) (some satzVerringert) .nein { musterSv 10 0 with minderjaehrig := true } = .cent 0 ∧
      finanzierungsbeitrag (some satzAbs2) { musterSv 10 0 with minderjaehrig := true } = .cent 0 ∧
      beitragAbs3 (some satzAbs3) { musterSv 10 0 with minderjaehrig := true } = .cent 0 := by
  decide

end AustrianLawLean.Fragen.Krankenanstaltengesetze
