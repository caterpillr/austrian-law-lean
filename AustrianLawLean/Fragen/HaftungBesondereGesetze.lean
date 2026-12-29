import AustrianLawLean.OrgHG.Haftung
import AustrianLawLean.RHPG.Haftung
import AustrianLawLean.LuftEG.Entschaedigung

/-!
# Fragen: Haftung nach besonderen Gesetzen (Organhaftpflicht, Reichshaftpflicht, Luftfahrt-Entschädigung)

Beispielfragen zu Verjährung, Aufrechnung und Klage nach dem Organhaftpflichtgesetz, zu Höchstbeträgen und
Verjährung nach dem Reichshaftpflichtgesetz und zur Höchstgrenze nach dem Luftfahrt-Entschädigungsgesetz. Die
Antworten gelten für die am 29. Dezember 2026 geltende Fassung, mit den in den Modulen genannten Lesarten. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HaftungBesondereGesetze

/-! ## Organhaftpflichtgesetz -/

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Ein Organ des Bundes hat am 1. Juni 2019 einen Schaden verursacht, die Republik Österreich erfuhr davon am 10. Jänner
    2020. Ist ihr Ersatzanspruch gegen das Organ am 10. Jänner 2023 verjährt?
    **Antwort:** Nein, an diesem Tag noch nicht. Die drei Jahre enden mit dem Jahrestag (§ 5 Organhaftpflichtgesetz). Ab dem 11.
    Jänner 2023 ist die Antwort offen, weil eine Unterbrechung oder Hemmung nicht geprüft ist. -/
theorem frage_verjaehrung_jahrestag :
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) ⟨2019, 6, 1⟩ ⟨2023, 1, 10⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) ⟨2019, 6, 1⟩ ⟨2023, 1, 11⟩ = .offen := by
  decide

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Der Bund will seinen Ersatzanspruch mit Geld aufrechnen, das Ihnen als Organ in Österreich zusteht. Sie widersprechen
    innerhalb von zwei Wochen, und ein rechtskräftiges Urteil gibt es nicht. Darf er trotzdem aufrechnen?
    **Antwort:** Nein. Nach dem fristgerechten Widerspruch ist die Aufrechnung nicht zulässig (§ 6 Abs 1 Organhaftpflichtgesetz).
    Widersprechen Sie erst später, ist damit noch nicht gesagt, dass sie zulässig ist. -/
theorem frage_aufrechnung_widerspruch :
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 15⟩)) = .nein ∧
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 16⟩)) = .offen := by
  decide

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Der Bund hat Sie in Österreich schriftlich aufgefordert, den Ersatzanspruch anzuerkennen, und Sie haben nicht
    geantwortet. Darf er Sie nach zwei Monaten verklagen?
    **Antwort:** Nein. Er muss drei Monate ab der Zustellung abwarten (§ 7 Organhaftpflichtgesetz). -/
theorem frage_klage_zwei_monate :
    klageWertung AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2024, 3, 1⟩ ⟨2024, 5, 1⟩ .keineErklaerung = .nein := by
  decide

/-! ## Reichshaftpflichtgesetz -/

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Durch einen Vorfall an einer Stromleitung in Österreich sind 2023 zwei Sachen im Wert von je einer Million Euro
    beschädigt worden. Muss der Betreiber nach dem Reichshaftpflichtgesetz mehr als 1 340 000 Euro ersetzen?
    **Antwort:** Nein. Beide Ansprüche werden im selben Verhältnis auf je 670 000 Euro gekürzt (§ 7b). Eine weitergehende Haftung nach
    dem bürgerlichen Recht bleibt möglich. -/
theorem frage_sachschaden_zwei :
    sachschadenDeckel .anlageninhaber ⟨2023, 5, 1⟩ [(100000000, false), (100000000, false)] =
      some [(67000000, false), (67000000, false)] := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Nach einem tödlichen Stromunfall 2023 in Österreich verlangen zwei Personen Unterhalt. Bekommt jede nach dem
    Reichshaftpflichtgesetz bis zu 140 000 Euro Rente im Jahr?
    **Antwort:** Nein. Die 140 000 Euro gelten für den Getöteten insgesamt, die beiden teilen sie sich (§ 7a, Rechtsprechung des
    Obersten Gerichtshofs). -/
theorem frage_rente_je_getoetetem :
    jahresrenteDeckel .anlageninhaber ⟨2023, 5, 1⟩ [10000000, 10000000] = some 14000000 := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Gilt die Haftungsgrenze von 1 340 000 Euro nach dem Reichshaftpflichtgesetz in Österreich auch für Schäden an einem
    Grundstück?
    **Antwort:** Nein. Die Grenze gilt für Grundstücke nicht (§ 7b Abs 3). -/
theorem frage_grundstueck_ohne_hoechstbetrag :
    sachschadenDeckel .anlageninhaber ⟨2023, 5, 1⟩ [(500000000, true)] = some [(500000000, true)] := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Gilt die Rentengrenze von 140 000 Euro nach dem Reichshaftpflichtgesetz in Österreich auch für einen Unfall am 31. März
    2022?
    **Antwort:** Nein, sie gilt erst für Ereignisse ab dem 1. April 2022 (§ 9g). Welcher Betrag davor galt, ist hier offen. -/
theorem frage_renten_stichtag :
    jahresrenteDeckel .anlageninhaber ⟨2022, 3, 31⟩ [20000000] = none := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Ihr Vater kam am 1. Juni 2021 bei einem Stromunfall in Österreich ums Leben, er musste Ihnen Unterhalt zahlen. Von
    der Person des Ersatzpflichtigen erfuhren Sie erst 2024. Ab wann läuft die Verjährung nach dem Reichshaftpflichtgesetz?
    **Antwort:** Ab dem Tod, nicht erst ab Ihrer Kenntnis (§ 8). Nach drei Jahren kann der Anspruch verjährt sein, also sollten Sie
    früh handeln. -/
theorem frage_unterhalt_ab_tod :
    verjaehrungsWertung AustrianLawLean.Grundlagen.Fristende.argKalender (.todUnterhaltsberechtigt ⟨2021, 6, 1⟩) ⟨2021, 6, 1⟩ ⟨2025, 7, 1⟩ = .offen ∧
    verjaehrungsWertung AustrianLawLean.Grundlagen.Fristende.argKalender (.kenntnis ⟨2024, 1, 10⟩) ⟨2021, 6, 1⟩ ⟨2025, 7, 1⟩ = .nein := by
  decide +kernel

/-! ## Luftfahrt-Entschädigungsgesetz -/

open AustrianLawLean.LuftEG.Entschaedigung in
/-- **Frage:** Ihr Luftfahrtunternehmen in Österreich hatte im letzten Geschäftsjahr vor dem 11. September 2001 365 Millionen Euro
    Umsatz. Kann es mehr als 4 Millionen Euro Entschädigung bekommen?
    **Antwort:** Nein. Die Obergrenze sind 4/365 des Umsatzes, also 4 Millionen Euro (§ 3 Luftfahrt-Entschädigungsgesetz). -/
theorem frage_luftfahrt_obergrenze :
    obergrenzeCent 36500000000 = 400000000 := by
  decide

open AustrianLawLean.LuftEG.Entschaedigung in
/-- **Frage:** Kann die Entschädigung für Ihr Luftfahrtunternehmen in Österreich höher sein als der festgestellte Einnahmenausfall?
    **Antwort:** Nein. Sie ist durch den festgestellten Ausfall begrenzt (§ 3 Luftfahrt-Entschädigungsgesetz). -/
theorem frage_luftfahrt_ausfall (a u : Nat) : hoechstbetrag a u ≤ a :=
  hoechstbetrag_hoechstens_ausfall a u

end AustrianLawLean.Fragen.HaftungBesondereGesetze
