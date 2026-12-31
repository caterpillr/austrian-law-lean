import AustrianLawLean.KKAO.Aufenthaltskostenbeitrag
import AustrianLawLean.VlbgSpitalG.Kostenbeitrag

/-!
# Fragen: Zahle ich im Spital einen Tagesbeitrag, und wie lange?

Fragen von Patientinnen und Patienten in Kärnten und Vorarlberg zu den täglichen Beiträgen bei einem Spitalsaufenthalt. Die
Antworten gelten im Modell; Einzelheiten und Vorbehalte stehen in `KKAO/Aufenthaltskostenbeitrag.lean` (K-KAO § 57) und
`VlbgSpitalG/Kostenbeitrag.lean` (Spitalgesetz Vorarlberg § 85). Die Beträge 2027 stehen in den Kundmachungen
*LGBl. Nr. 92/2026* (Kärnten) und *LGBl. Nr. 65/2026* (Vorarlberg).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krankenanstaltengesetze

open AustrianLawLean.KKAO.Aufenthaltskostenbeitrag in
/-- **Frage:** Was zahle ich in Kärnten 2027 je Spitalstag, wenn ich sozialversichert bin, in der allgemeinen Gebührenklasse
liege und die Kasse die Behandlung zur Gänze bezahlt? **Antwort:** 11,50 Euro Aufenthaltskostenbeitrag, dazu 1,45 und
0,73 Euro, höchstens an 28 Kalendertagen im Jahr (5 Tage: 68,40 Euro). Nichts zahlen Sie unter 18 Jahren, bei Spitalspflege
wegen Mutterschaft oder Niederkunft, bei Organspende, mit Befreiung von der Rezeptgebühr oder wenn schon nach anderem
Bundesrecht ein Kostenbeitrag geleistet wird. Aufnahme- und Entlassungstag zählen mit. -/
theorem frage_kaernten_tagesbeitrag :
    aufenthaltskostenbeitragKundgemacht { jahr := 2027, monat := 1, tag := 15 } (musterSvAllgemein 5 0) = .cent 5750 ∧
      beitragAbs4 (musterSvAllgemein 5 0) = .cent 725 ∧ beitragAbs5 (musterSvAllgemein 5 0) = .cent 365 ∧
      aufenthaltskostenbeitragKundgemacht { jahr := 2027, monat := 1, tag := 15 } (musterSvAllgemein 40 0) =
        .cent (1150 * 28) := by decide

open AustrianLawLean.KKAO.Aufenthaltskostenbeitrag in
/-- **Frage:** Muss ich in Kärnten Beiträge für meinen Spitalaufenthalt zahlen, wenn ich wegen einer Mutterschaft oder der Geburt
meines Kindes im Spital bin? **Antwort:** Nein. Wer wegen einer Mutterschaft, im Krankheitsfall im Zusammenhang damit oder als
Folge der Niederkunft aufgenommen wird, ist von den drei Beiträgen ausgenommen (K-KAO § 57 Abs 2). -/
theorem frage_kaernten_geburt_frei :
    aufenthaltskostenbeitrag (some satzGesetz) { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 ∧
      beitragAbs4 { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 ∧
      beitragAbs5 { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 := by decide

open AustrianLawLean.VlbgSpitalG.Kostenbeitrag in
/-- **Frage:** Was zahle ich in Vorarlberg 2027 je Spitalstag, wenn ich sozialversichert bin, in der allgemeinen Klasse liege
und die Kasse oder der Landesgesundheitsfonds die Behandlung bezahlt? **Antwort:** 13,83 Euro Kostenbeitrag, dazu 1,45 und
0,73 Euro, höchstens an 28 Kalendertagen im Jahr (5 Tage: 80,05 Euro). Nichts zahlen Sie unter 18 Jahren, bei Spitalspflege
wegen Mutterschaft oder Niederkunft, bei Organspende, mit Befreiung von der Rezeptgebühr, bei schon geleistetem Kostenbeitrag
nach § 447f ASVG oder wenn das Spital Sie aus organisatorischen Gründen vor dem geplanten Eingriff entlässt. Liegt das
monatliche Nettoeinkommen Ihres Haushalts unter dem 1,5-fachen Richtsatz (§ 293 ASVG), können Sie 9,58 statt 13,83 Euro
beantragen; ob Sie das bekommen, entscheidet die Stelle. -/
theorem frage_vorarlberg_kostenbeitrag :
    kostenbeitragVerordnet { jahr := 2027, monat := 1, tag := 15 } .nein (musterSv 5 0) = .cent 6915 ∧
      finanzierungsbeitrag (some satzAbs2) (musterSv 5 0) = .cent 725 ∧ beitragAbs3 (some satzAbs3) (musterSv 5 0) = .cent 365 ∧
      kostenbeitragVerordnet { jahr := 2027, monat := 1, tag := 15 } (haerteVerordnung true (some true) none) (musterSv 5 0) =
        .offen ∧
      kostenbeitragVerordnet { jahr := 2027, monat := 1, tag := 15 } (haerteVerordnung true (some true) (some true))
        (musterSv 5 0) = .cent 4790 := by decide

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
