import AustrianLawLean.EStG.Lohnsteuer

/-!
# Fragen: Lohnsteuer und Arbeitnehmerveranlagung

Beispielfragen an die Module von AP 35. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lohnsteuer

/-! ## Pendeln -/

open EStG.Werbungskosten in
/-- **Frage:** Ich fahre 35 Kilometer einfach zur Arbeit, an 20 Tagen im Monat. Ein Bus fährt, die
    Benützung ist mir zumutbar. Bekomme ich 1 476 Euro Pendlerpauschale im Jahr?
    **Antwort:** Nein, bei zumutbarem Massenverkehrsmittel gilt das kleine Pendlerpauschale: für 35 km
    sind es 696 Euro im Jahr (§ 16 Abs 1 Z 6 lit c EStG). Die 1 476 Euro bekommt, wem das
    Massenverkehrsmittel zumindest hinsichtlich der halben Entfernung nicht zumutbar ist (lit d). Dazu
    kommt der Pendlereuro (6 Euro je Kilometer, 210 Euro im Jahr). -/
theorem pendler_kleines_pauschale :
    jahrespauschaleCent false .klein 35000 zwoelfMalVoll 0 = 69600 ∧
    jahrespauschaleCent false .gross 35000 zwoelfMalVoll 0 = 147600 := by
  decide

open EStG.Werbungskosten in
/-- **Frage:** Mein Arbeitgeber stellt mir ein Firmenauto auch für die Fahrt zur Arbeit zur
    Verfügung. Bekomme ich trotzdem Pendlerpauschale und Pendlereuro?
    **Antwort:** Nein, bei einem arbeitgebereigenen Kraftfahrzeug für Fahrten zwischen Wohnung und
    Arbeitsstätte steht kein Pendlerpauschale zu (§ 16 Abs 1 Z 6 lit b EStG), und für den Pendlereuro
    gilt lit b entsprechend (§ 33 Abs 5 Z 4). Bei einem Firmenfahrrad ist es anders. -/
theorem pendler_dienstwagen :
    jahrespauschaleCent true .gross 35000 zwoelfMalVoll 0 = 0 ∧
    pendlereuroJahrCent true .gross 35000 zwoelfMalVoll = 0 := by
  decide

/-! ## Steuererklärung und Antrag -/

open EStG.Veranlagung in
/-- **Frage:** Ich habe für das Jahr 2021 nie eine Arbeitnehmerveranlagung beantragt. Kann ich im
    Dezember 2026 noch eine Steuergutschrift beantragen, und für 2020?
    **Antwort:** Ja für 2021, nein für 2020: Der Antrag muss innerhalb von fünf Jahren ab dem Ende des
    Veranlagungszeitraums gestellt werden (§ 41 Abs 2 EStG). Für 2021 läuft die Frist am 31. Dezember
    2026 ab, für 2020 ist sie am 31. Dezember 2025 abgelaufen. -/
theorem antrag_2021_noch_moeglich :
    antragRechtzeitig 2021 2026 = true ∧ antragRechtzeitig 2020 2026 = false := by
  decide

open EStG.Veranlagung in
/-- **Frage:** Ich hatte 2026 zwei Arbeitgeber gleichzeitig und im ganzen Jahr nur 14 000 Euro Einkommen.
    Muss ich eine Steuererklärung abgeben?
    **Antwort:** Nein, aber veranlagt wird trotzdem: Zwei gleichzeitige, gesondert versteuerte
    lohnsteuerpflichtige Einkünfte führen zur Pflichtveranlagung (§ 41 Abs 1 Z 2 EStG). Die
    Erklärungspflicht besteht dann erst bei einem Einkommen über 14 769 Euro (§ 42 Abs 1 Z 3), außer das
    Finanzamt fordert zur Abgabe auf. -/
theorem zwei_jobs_14000 :
    pflichtveranlagung { gleichzeitigGesondert := true } = true ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1400000 } = false := by
  decide

/-! ## Absetzen -/

open EStG.Sonderausgaben in
/-- **Frage:** Ich zahle 750 Euro Kirchenbeitrag im Jahr und spende 4 000 Euro, bei 30 000 Euro Einkünften.
    Kann ich beides voll absetzen?
    **Antwort:** Nein: Kirchenbeiträge zählen höchstens mit 600 Euro (§ 18 Abs 1 Z 5 EStG), Spenden nur
    bis zu 10 % des Gesamtbetrags der Einkünfte, hier 3 000 Euro (Z 7). Einen Pauschbetrag (Abs 2) gibt es
    seit 2021 nicht mehr (§ 124b Z 285 und 286), also insgesamt 3 600 Euro abzugsfähig. -/
theorem kirche_und_spenden :
    kirchenbeitragAbzugCent 75000 = 60000 ∧ spendenAbzugCent 400000 3000000 = 300000 ∧
    abzugCent { kirchenbeitragCent := 75000, spendenCent := 400000 } 3000000 = 360000 := by
  decide

open EStG.Belastung in
/-- **Frage:** Ich bin ledig, kinderlos und verdiene 30 000 Euro. Kann ich eine Zahnarztrechnung von
    1 500 Euro als außergewöhnliche Belastung absetzen?
    **Antwort:** Nein, der Selbstbehalt beträgt bei 30 000 Euro Einkommen 10 %, also 3 000 Euro
    (§ 34 Abs 4 EStG). Erst was darüber liegt, mindert das Einkommen; bei einer Rechnung von 5 000 Euro
    wären 2 000 Euro absetzbar. -/
theorem zahnarzt_unter_selbstbehalt :
    abzugCent {} 3000000 150000 = 0 ∧ abzugCent {} 3000000 500000 = 200000 := by
  decide

end AustrianLawLean.Fragen.Lohnsteuer
