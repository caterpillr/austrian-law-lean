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

/-- **Frage:** Wir sind zu zweit und wohnen in Hallein im Land Salzburg. Die Miete mit Betriebskosten beträgt 520 Euro. Die Wohnung ist für
    uns notwendig, wir beziehen Hilfe nach dem Sozialunterstützungsgesetz, und die Kaution ist angemessen. Der Mietvertrag wurde erst nach der
    Zusage der Bezirksverwaltungsbehörde geschlossen, eine positive Prognose liegt vor. Kann das Land die Haftung für unsere Kaution übernehmen?
    **Antwort:** Ja. Die Miete liegt unter der Grenze von 559 Euro für zwei Personen in Hallein (§ 5 Abs 4 Z 2 Sozialunterstützungsverordnung-Sonderbedarfe
    Salzburg). Ob das Land tatsächlich haftet, bleibt Ermessen (§ 5 Abs 4 „können“, § 1 Abs 1: kein Rechtsanspruch). -/
theorem frage_sbg_haftung_hallein_zwei_personen :
    haftungUebernehmbar ⟨2026, 3, 1⟩ .hallein 2 52000 false ja ja ja ja = some ja := by
  decide

/-- **Frage:** Wir sind zu zweit und wohnen in der Stadt Salzburg im Land Salzburg. Die Miete mit Betriebskosten beträgt 600 Euro. Kann das Land die
    Kaution übernehmen?
    **Antwort:** Nein. Die Grenze für zwei Personen in der Stadt Salzburg sind 585 Euro, und die Miete übersteigt sie (§ 5 Abs 4 Z 2
    Sozialunterstützungsverordnung-Sonderbedarfe Salzburg). -/
theorem frage_sbg_haftung_stadt_zu_teuer :
    haftungUebernehmbar ⟨2026, 3, 1⟩ .stadtSalzburg 2 60000 false ja ja ja ja = some nein := by
  decide

/-- **Frage:** Wir wohnen in Salzburg. Unser Kind kam am 15. März 2026 zur Welt. Wir stellen den Antrag auf die Geburtsleistung am 1. Mai 2026. Ist das noch
    rechtzeitig?
    **Antwort:** Nein. Der Antrag ist nur im Monat der Geburt und im folgenden Monat möglich, hier also bis 30. April 2026 (§ 3 Satz 2
    Sozialunterstützungsverordnung-Sonderbedarfe Salzburg). -/
theorem frage_sbg_geburt_antrag_zu_spaet :
    geburtAntragFrist ⟨2026, 3, 15⟩ ⟨2026, 5, 1⟩ = some nein := by
  decide

/-- **Frage:** Ich wohne in Niederösterreich allein und habe 600 Euro Haushaltseinkommen im Monat. Wie viel Wohnaufwand ist mir
    zumutbar?
    **Antwort:** 29,98 Euro im Monat (Anlage 1 der NÖ Wohnbeihilfenverordnung 1990, Zeile für eine Person, Einkommensspanne
    599,62 bis 639,58 Euro; § 3 Abs 1). -/
theorem frage_noe1990_zumutbar_allein_600 :
    zumutbar 60000 1 .keine = some (.betrag 2998) := by
  decide

/-- **Frage:** Ich bin 30 Jahre alt, lebe in Niederösterreich mit meinem Kind allein und habe 1.200 Euro Haushaltseinkommen im Monat.
    Wird mein zumutbarer Wohnaufwand um 30 Prozent gekürzt?
    **Antwort:** Ja, als Jungfamilie (Einzelperson unter 35 mit versorgungsberechtigtem Kind; diese Einstufung ist Eingabe). Der
    Tabellenwert von 143,90 Euro für zwei Personen wird um 30 Prozent auf 100,73 Euro gekürzt
    (§ 3 Abs 2 lit a NÖ Wohnbeihilfenverordnung 1990; Jungfamilie, Einzelperson unter 35 mit einem Kind). -/
theorem frage_noe1990_kuerzung_jungfamilie_ja :
    zumutbar 120000 2 .um30 = some (.betrag 10073) := by
  decide

/-- **Frage:** Meine Wohnbeihilfe in Niederösterreich ändert sich um genau 20 Euro im Monat. Wird die Beihilfe geändert?
    **Antwort:** Nein. Eine Änderung wirkt nur, wenn sie mehr als 20 Euro beträgt (§ 5 NÖ Wohnbeihilfenverordnung 1990). -/
theorem frage_noe1990_aenderung_zwanzig_euro :
    aenderungWirksam 10000 8000 = false := by
  decide

end AustrianLawLean.Fragen.Sozialunterstuetzung2Rest
