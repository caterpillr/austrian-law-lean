import AustrianLawLean.OrgHG.Haftung
import AustrianLawLean.RHPG.Haftung
import AustrianLawLean.LuftEG.Entschaedigung

/-!
# Fragen: Haftung nach besonderen Gesetzen (Organhaftpflicht, Reichshaftpflicht, Luftfahrt-Entschädigung)

Beispielfragen zu Verjährung, Aufrechnung und Klage nach dem Organhaftpflichtgesetz, zu Höchstbeträgen und
Verjährung nach dem Reichshaftpflichtgesetz und zur Höchstgrenze nach dem Luftfahrt-Entschädigungsgesetz. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die am 29. Dezember 2026 geltende Fassung. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HaftungBesondereGesetze

/-! ## Organhaftpflichtgesetz -/

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Ist der Ersatzanspruch des Bundes am 10. Jänner 2023 verjährt, wenn ein Schaden durch ein Organ am
    1. Juni 2019 entstanden und am 10. Jänner 2020 bekannt geworden ist (Rechtskraft der rechtsverletzenden
    Entscheidung am 1. Juni 2019, keine Straftat)? **Antwort:** Nein, am 10. Jänner 2023 ist er noch
    nicht verjährt. Die Frist endet mit dem Jahrestag der Kenntnis (Lesart). Ab dem 11. Jänner 2023 ist die Antwort offen,
    weil Hemmung und Unterbrechung nicht modelliert sind (und bei einem Ende am Wochenende auch die Verschiebung). -/
theorem frage_verjaehrung_jahrestag :
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2023, 1, 10⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2023, 1, 11⟩ = .offen := by
  decide

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Kann der Bund mit einem Ersatzanspruch nach dem Organhaftpflichtgesetz gegen Geldleistungen aufrechnen, die
    dem Organ aus seiner Organstellung zustehen, wenn es innerhalb von zwei Wochen nach der Zustellung widerspricht und keine
    rechtskräftige Gerichtsentscheidung vorliegt (§ 6 Abs 2)?
    **Antwort:** Nein, dann ist die Aufrechnung nicht zulässig. Widerspricht es erst nach den
    zwei Wochen, bleibt die Antwort offen: dann steht nicht fest, dass die Aufrechnung
    unzulässig ist. -/
theorem frage_aufrechnung_widerspruch :
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 15⟩)) = .nein ∧
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 16⟩)) = .offen := by
  decide

open AustrianLawLean.OrgHG.Haftung in
/-- **Frage:** Darf der Bund das Organ nach zwei Monaten verklagen, wenn es auf die Aufforderung zur Anerkennung nicht
    geantwortet hat? **Antwort:** Nein. Die Klage ist erst nach Ablauf von drei Monaten ab Zustellung möglich. -/
theorem frage_klage_zwei_monate :
    klageWertung ⟨2024, 3, 1⟩ ⟨2024, 5, 1⟩ .keineErklaerung = .nein := by
  decide

/-! ## Reichshaftpflichtgesetz -/

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Verursacht ein Stromanlagen-Inhaber am 1. Mai 2023 durch ein Ereignis zwei Schäden an beweglichen Sachen von je einer
    Million Euro, muss er dann nach diesem Gesetz mehr als 1 340 000 Euro ersetzen? **Antwort:** Nein. Jeder Schaden wird
    im Verhältnis auf 670 000 Euro gekürzt (Lesart: Rundung nach unten). § 9a lässt eine weitergehende Haftung nach dem
    ABGB unberührt; diese Antwort gilt nur für das Reichshaftpflichtgesetz. -/
theorem frage_sachschaden_zwei :
    sachschadenDeckel .anlageninhaber ⟨2023, 5, 1⟩ [(100000000, false), (100000000, false)] =
      some [(67000000, false), (67000000, false)] := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Bekommt nach einem tödlichen Stromunfall 2023 jede von zwei unterhaltsberechtigten Personen für sich bis
    zu 140 000 Euro Jahresrente nach diesem Gesetz (§ 7a RHPG)? **Antwort:** Nein. Der Höchstbetrag gilt je Getötetem;
    die Unterhaltsberechtigten teilen ihn sich (OGH, RS0072317). -/
theorem frage_rente_je_getoetetem :
    jahresrenteDeckel .anlageninhaber ⟨2023, 5, 1⟩ [10000000, 10000000] = some 14000000 := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Gilt der Höchstbetrag von 1 340 000 Euro auch für Schäden an einem Grundstück? **Antwort:** Nein. Die
    Begrenzung nach § 7b Abs 1 und 2 gilt nicht für Grundstücke (§ 7b Abs 3). -/
theorem frage_grundstueck_ohne_hoechstbetrag :
    sachschadenDeckel .anlageninhaber ⟨2023, 5, 1⟩ [(500000000, true)] = some [(500000000, true)] := by
  decide

open AustrianLawLean.RHPG.Haftung in
/-- **Frage:** Gilt die Jahresrente von 140 000 Euro (§ 7a) auch für einen Unfall am 31. März 2022? **Antwort:** Offen.
    Die Fassung gilt erst für Ereignisse nach dem 31. März 2022 (§ 9g); für den früheren Unfall nennt das Modell
    keinen Betrag. -/
theorem frage_renten_stichtag :
    jahresrenteDeckel .anlageninhaber ⟨2022, 3, 31⟩ [20000000] = none := by
  decide

/-! ## Luftfahrt-Entschädigungsgesetz -/

open AustrianLawLean.LuftEG.Entschaedigung in
/-- **Frage:** Kann ein Luftfahrtunternehmen mit 365 Millionen Euro Umsatz im letzten Geschäftsjahr vor dem 11.
    September 2001 mehr als 4 Millionen Euro Entschädigung bekommen? **Antwort:** Nein. Die Obergrenze nach § 3 Satz 2
    sind 4/365 des Umsatzes, also 4 Millionen Euro. -/
theorem frage_luftfahrt_obergrenze :
    obergrenzeCent 36500000000 = 400000000 := by
  decide

open AustrianLawLean.LuftEG.Entschaedigung in
/-- **Frage:** Kann die Entschädigung höher sein als der festgestellte Einnahmenausfall? **Antwort:** Nein. Die
    Höchstgrenze überschreitet den festgestellten Ausfall nie (§ 3 Satz 1). -/
theorem frage_luftfahrt_ausfall (a u : Nat) : hoechstbetrag a u ≤ a :=
  hoechstbetrag_hoechstens_ausfall a u

end AustrianLawLean.Fragen.HaftungBesondereGesetze
