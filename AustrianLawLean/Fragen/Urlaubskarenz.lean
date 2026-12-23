import AustrianLawLean.LAG.UrlaubKarenz

/-!
# Fragen: Karenz und Verjährung des Urlaubs im Landarbeitsgesetz (§ 100 Abs 7 LAG)

Beispielfragen zum Modul `LAG.UrlaubKarenz`: Um wie viel verlängert eine Karenz die Verjährungsfrist für den Urlaub? Die Antworten gelten im
Modell (siehe Dateikopf von `LAG.UrlaubKarenz` und `LAG.Urlaub`). Wie der „Zeitraum der Karenz“ zu rechnen ist, sagt das Gesetz nicht, und eine
Entscheidung dazu ist im RIS nicht gefunden; beide Rechnungen, in ganzen Monaten und in Kalendertagen, sind Lesarten. Ob die Verjährung ohne Hinweis des
Betriebs überhaupt eintritt, sagt das Modell nicht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Urlaubskarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG.UrlaubKarenz

/-- **Frage:** Ich arbeite in einem Landwirtschaftsbetrieb. Mein Urlaubsjahr endete am 31. Dezember 2026, danach war ich vom 6. Mai 2027 bis
    9. Jänner 2029 in Karenz. Ist mein restlicher Urlaub aus diesem Urlaubsjahr am 1. September 2030 schon verjährt?
    **Antwort:** Nein, eine Klage am nächsten Tag wäre jedenfalls noch rechtzeitig. Die Frist von zwei Jahren „verlängert sich bei Inanspruchnahme einer Karenz
    gemäß den §§ 35 bis 39 um den Zeitraum der Karenz“ (§ 100 Abs 7 LAG); wie dieser Zeitraum zu rechnen ist, sagt das Gesetz nicht. In Kalendertagen (615 Tage)
    endet die Frist am 7. September 2030, in ganzen Monaten geht die Karenz nicht auf: mit 20 Monaten endete die Frist am 31. August 2030, mit 21 Monaten am
    30. September. Der 31. August ist ein Samstag, darum genügt selbst nach der kürzesten Rechnung die Klage am Montag, dem 2. September. Vom 3. bis zum
    30. September ist es offen, ab dem 1. Oktober ist der Urlaub nach jeder Rechnung verjährt. Keine Zahl ganzer Monate trifft die Rechnung in Tagen
    (`LAG.UrlaubKarenz.keine_monatszahl_trifft`). Annahmen: Die Karenz ist eine eigene Karenz nach den §§ 35 bis 39 LAG, die zwei Jahre enden am Tag gleicher
    Benennung, und ein freier letzter Tag rückt (Lesarten, `UrlG.Verjaehrung`; ohne diese letzte Lesart wäre es schon am 1. September offen). Ob die Verjährung
    ohne Hinweis des Betriebs eintritt, lässt das Modell offen (Issue #178). -/
theorem frage_karenz_nicht_in_monaten :
    (Karenzteil.mk ⟨2027, 5, 6⟩ ⟨2029, 1, 9⟩).tage = 615 ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 1⟩ (some ⟨20, true, 615⟩) false = .nein ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 2⟩ (some ⟨20, true, 615⟩) false = .nein ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 3⟩ (some ⟨20, true, 615⟩) false = .offen ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 9, 30⟩ (some ⟨20, true, 615⟩) false = .offen ∧
    LAG.Urlaub.verjaehrt (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2030, 10, 1⟩ (some ⟨20, true, 615⟩) false = .ja := by
  decide +kernel

/-- **Frage:** Meine Karenz nach dem LAG dauerte genau zwei Monate. Können die Rechnung in ganzen Monaten und die Rechnung in Kalendertagen beim
    Ende der Verjährungsfrist für meinen Urlaub mehr als drei Tage auseinanderliegen?
    **Antwort:** Nein. Zwei ganze Monate Karenz (vom ersten Tag bis zum Vortag des Tages gleicher Benennung) sind 59 bis 62 Kalendertage, und
    zwei Monate verlängern die Frist in der Rechnung nach Monaten um 59 bis 62 Tage. Für jedes Ende des Urlaubsjahres und jeden Beginn der Karenz
    (ab 2000) enden beide Rechnungen höchstens drei Tage auseinander, in beiden Richtungen; drei Tage kommen vor: Urlaubsjahr bis 31. 12. 2026,
    Karenz 1. 7. bis 31. 8. 2027: nach Monaten ist die Frist am 1. 3. 2029 rechnerisch abgelaufen, nach Tagen erst am 4. 3. 2029 (`LAG.UrlaubKarenz.lesarten_abstand`,
    `LAG.UrlaubKarenz.abstand_scharf_zwei_monate`). Beide Rechnungen sind Lesarten; ein freier letzter Tag kann das Ende bei einer Klage noch hinausschieben. -/
theorem frage_zwei_monate_drei_tage (ende beginn : Datum) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr)
    (hb : beginn.gueltig = true) (hb2 : 2000 ≤ beginn.jahr) :
    (Datum.toTag (fristende ende (Karenzteil.ganzeMonate beginn 2).tage) ≤ Datum.toTag (ende.plusMonate (24 + 2)) + 3 ∧
      Datum.toTag (ende.plusMonate (24 + 2)) ≤ Datum.toTag (fristende ende (Karenzteil.ganzeMonate beginn 2).tage) + 3) ∧
    LAG.Urlaub.rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ 2 = true ∧
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage = false ∧
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 4⟩ (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage = true := by
  have hm := ganzeMonate_tage beginn 2 hb hb2 (by decide)
  have h := lesarten_abstand ende 2 _ he he2 hm.2.1 hm.2.2
  have h3 : Datum.monateObergrenze 2 - Datum.monateUntergrenze 2 = 3 := by decide
  rw [h3] at h
  refine ⟨h, ?_⟩
  have e : (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage = 62 := by decide
  rw [e]
  exact ⟨abstand_scharf_zwei_monate.2.1, abstand_scharf_zwei_monate.2.2.1, abstand_scharf_zwei_monate.2.2.2.1⟩

/-- **Frage:** Ich war 62 Tage in Karenz nach dem LAG. Verlängert sich die Verjährungsfrist für meinen Urlaub um genau 62 Tage?
    **Antwort:** Offen, es hängt an der Rechnung. In Kalendertagen ja (Lesart des „Zeitraums der Karenz“, § 100 Abs 7 LAG): Für jedes Ende des Urlaubsjahres
    liegt das Ende der Frist genau 62 Tage nach dem Ende der zwei Jahre, und jeder Karenztag schiebt um einen Tag
    (`LAG.UrlaubKarenz.toTag_fristende`, `LAG.UrlaubKarenz.jeder_karenztag_zaehlt`). In ganzen Monaten nicht immer: Rechnet man dieselbe Karenz als zwei
    ganze Monate, verlängert sie je nach Ende des Urlaubsjahres um 59 bis 62 Tage (`LAG.UrlaubKarenz.verlaengerung_monate`); bei einem Urlaubsjahr bis 31. 12. 2026 um 59
    (die Frist endet dann am 28. 2. 2029 statt am 3. 3. 2029). Beide Rechnungen sind Lesarten; ob die Verjährung ohne Hinweis des
    Betriebs eintritt, lässt das Modell offen. -/
theorem frage_62_tage (ende : Datum) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr) :
    Datum.toTag (fristende ende 62) = Datum.toTag (ende.plusMonate 24) + 62 ∧
    Datum.toTag (ende.plusMonate 24) + 59 ≤ Datum.toTag (ende.plusMonate (24 + 2)) ∧
    Datum.toTag (ende.plusMonate (24 + 2)) ≤ Datum.toTag (ende.plusMonate 24) + 62 ∧
    Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + 2)) = Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate 24) + 59 ∧
    fristende ⟨2026, 12, 31⟩ 62 = ⟨2029, 3, 3⟩ := by
  have h := verlaengerung_monate ende 2 he he2
  exact ⟨toTag_fristende ende 62, h.1, h.2, by decide, by decide +kernel⟩

end AustrianLawLean.Fragen.Urlaubskarenz
