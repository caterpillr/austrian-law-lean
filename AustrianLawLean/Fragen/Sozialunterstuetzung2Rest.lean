import AustrianLawLean.SbgSUVSB.Sonderbedarfe
import AustrianLawLean.NOeWBV1990.Wohnbeihilfe

/-!
# Fragen: Sonderbedarfe in Salzburg und Wohnbeihilfe in Niederösterreich (Rest der Familie Sozialunterstützung)

Beispielfragen an die Module `SbgSUVSB.Sonderbedarfe` (Sozialunterstützungsverordnung-Sonderbedarfe, Salzburg) und
`NOeWBV1990.Wohnbeihilfe` (NÖ Wohnbeihilfenverordnung 1990). Die Antworten gelten im Modell nach dem Stand des RIS vom 31. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialunterstuetzung2Rest

open AustrianLawLean.SbgSUVSB AustrianLawLean.NOeWBV1990
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie sind zu zweit, wohnen in Hallein im Land Salzburg und zahlen 520 Euro Miete mit Betriebskosten. Die Wohnung ist
    notwendig, Sie beziehen Sozialunterstützung, die Kaution ist angemessen und die Prognose positiv. Den Mietvertrag schließen Sie erst nach
    der Zusage, und Sie können die Kaution nicht aus Einkommen, Vermögen oder Hilfe anderer bezahlen. Kann das Land für die Kaution haften?
    **Antwort:** Ja, das kann es, weil die Miete unter der Grenze von 559 Euro liegt (§ 5 Abs 4 Sonderbedarfe-Verordnung). Ein Anspruch
    darauf besteht nicht (§ 1 Abs 1). -/
theorem frage_sbg_haftung_hallein_zwei_personen :
    haftungUebernehmbar ⟨2026, 3, 1⟩ .hallein 2 52000 false ja ja ja ja ja = some ja := by
  decide

/-- **Frage:** Sie sind zu zweit, wohnen in der Stadt Salzburg und zahlen 600 Euro Miete mit Betriebskosten. Kann das Land Salzburg für
    Ihre Kaution haften?
    **Antwort:** Nein. Die Grenze für zwei Personen in der Stadt Salzburg sind 585 Euro, und Ihre Miete liegt darüber (§ 5 Abs 4
    Sonderbedarfe-Verordnung). -/
theorem frage_sbg_haftung_stadt_zu_teuer :
    haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 60000 false ja ja ja ja ja = some nein := by
  decide

/-- **Frage:** Ihr Kind kam in Salzburg am 15. März 2026 zur Welt, und Sie stellen den Antrag auf die Geburtsleistung am 1. Mai 2026. Ist das
    noch rechtzeitig?
    **Antwort:** Nein. Der Antrag ist nur im Monat der Geburt und im folgenden Monat möglich, hier also bis 30. April 2026 (§ 3
    Sonderbedarfe-Verordnung). -/
theorem frage_sbg_geburt_antrag_zu_spaet :
    geburtAntragFrist ⟨2026, 3, 15⟩ ⟨2026, 5, 1⟩ = some nein := by
  decide

/-- **Frage:** Ihre Wohnung in Niederösterreich wird noch nach dem früheren NÖ Wohnungsförderungsgesetz gefördert (Ansuchen bis 31. Mai
    2005). Sie sind 30, leben mit Ihrem Kind allein und haben 1.200 Euro Haushaltseinkommen im Monat. Wird Ihr zumutbarer Wohnaufwand
    für die Wohnbeihilfe um 30 Prozent gekürzt?
    **Antwort:** Ja, als Jungfamilie: statt 143,90 Euro sind es 100,73 Euro (§ 3 Abs 2 lit a Wohnbeihilfenverordnung 1990). Ohne eine
    solche alte Förderung gilt diese Verordnung nicht; dann richtet sich die Wohnbeihilfe nach dem NÖ Wohnungsförderungsgesetz 2005. Ob
    heute noch ein neuer Jahresantrag möglich ist, ist offen. -/
theorem frage_noe1990_kuerzung_jungfamilie_ja :
    zumutbar 120000 2 .um30 = some (.betrag 10073) ∧ bewilligt false true 50000 120000 2 1 60 .um30 = some false := by
  decide

/-- **Frage:** Ihre Wohnbeihilfe aus einer alten Förderung in Niederösterreich (Ansuchen bis 31. Mai 2005) ändert sich um genau 20 Euro im
    Monat. Wird die Beihilfe geändert?
    **Antwort:** Nein. Eine Änderung wirkt nur, wenn sie mehr als 20 Euro beträgt (§ 5 Wohnbeihilfenverordnung 1990). -/
theorem frage_noe1990_aenderung_zwanzig_euro :
    aenderungWirksam 10000 8000 = false := by
  decide

end AustrianLawLean.Fragen.Sozialunterstuetzung2Rest
