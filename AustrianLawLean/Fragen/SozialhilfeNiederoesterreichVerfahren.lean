import AustrianLawLean.NOeSHAG.Zusatzleistungen
import AustrianLawLean.NOeSHAG.Verfahren
import AustrianLawLean.NOeSHAG.Kostentragung

/-!
# Fragen: Sozialhilfe in Niederösterreich (Krankheit, Härtefälle, Bestattung, Verfahren)

Beispielfragen an die Module `NOeSHAG.Zusatzleistungen`, `NOeSHAG.Verfahren` und `NOeSHAG.Kostentragung`. Die Antworten gelten im
Modell (siehe Dateiköpfe), für Vorgänge im Jahr 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeNiederoesterreichVerfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NOeSHAG

/-- **Frage:** Sie bekommen in Niederösterreich Sozialhilfe und werden dafür in die Krankenversicherung einbezogen. Zahlt das Land die Beiträge?
    **Antwort:** Ja. In Niederösterreich zahlt das Land die Beiträge, solange Sie die Sozialhilfe beziehen. -/
theorem krankenbeitraege :
    Zusatzleistungen.krankenschutz ⟨2026, 3, 1⟩ ⟨true, true⟩ = some .beitraege ∧
      Zusatzleistungen.beitragGeschuldet ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ true = some true := by decide +kernel

/-- **Frage:** Sie brauchen in Niederösterreich dringend ein neues Heizgerät und weisen das nach. Haben Sie einen Anspruch auf die Zusatzleistung?
    **Antwort:** Nein. In Niederösterreich kann die Behörde in Härtefällen eine zusätzliche Sachleistung für den Lebensunterhalt oder die Übernahme außerordentlicher Wohnkosten gewähren, wenn der Bedarf unbedingt nötig und nicht schon durch die laufende Leistung gedeckt ist. Sie muss es nicht. -/
theorem heizgeraet_kann :
    Zusatzleistungen.zusatzleistung ⟨2026, 1, 1⟩ Zusatzleistungen.musterHeizgeraet = some .moeglich := by decide +kernel

/-- **Frage:** Ein Angehöriger ist gestorben. Sein Vermögen deckt 1 000 Euro der einfachen Bestattung von 3 000 Euro, niemand sonst ist zur Zahlung verpflichtet. Übernimmt das Land Niederösterreich den Rest?
    **Antwort:** Ja. In Niederösterreich trägt das Land dann 2 000 Euro der erforderlichen Kosten einer einfachen Bestattung. -/
theorem bestattung_rest :
    Zusatzleistungen.bestattungAnteilLand ⟨2026, 1, 1⟩ 300000 100000 0 = some 200000 := by decide +kernel

/-- **Frage:** Sie sind 17 und wollen in Niederösterreich selbst Sozialhilfe beantragen. Geht das?
    **Antwort:** Nein. In Niederösterreich kann nur eine volljährige und entscheidungsfähige Person selbst beantragen. Für Sie kann zum Beispiel Ihre gesetzliche Vertretung den Antrag stellen. -/
theorem minderjaehrig :
    Verfahren.antragsrecht ⟨2026, 1, 1⟩ (.selbst false .ja) = some .nein ∧
      Verfahren.antragsrecht ⟨2026, 1, 1⟩ (.vertretung true) = some .ja := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich Sozialhilfe beantragt, der Antrag ist am 15. Jänner 2026 bei der Behörde eingelangt. Muss der Bescheid bis 15. April da sein?
    **Antwort:** Ja. In Niederösterreich muss die Behörde ohne unnötigen Aufschub, spätestens aber drei Monate nach dem Einlangen Ihres Antrags schriftlich entscheiden. -/
theorem bescheid_bis_april :
    Verfahren.bescheidInFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧
      Verfahren.bescheidInFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihr Lebensunterhalt in Niederösterreich ist gefährdet. Muss die Behörde schon vor dem Ende des Verfahrens helfen?
    **Antwort:** Ja. In Niederösterreich muss sie die unmittelbar nötige Soforthilfe mit einem raschen Bescheid (Mandatsbescheid) gewähren. -/
theorem soforthilfe_bei_gefahr :
    Verfahren.soforthilfe ⟨2026, 1, 1⟩ .ja .nein = some .ja := by decide +kernel

/-- **Frage:** Eine Verordnung zum NÖ Sozialhilfe-Ausführungsgesetz ändert die Sätze Ihrer laufenden Sozialhilfe. Muss die Behörde dafür einen Bescheid schicken?
    **Antwort:** Nein. In Niederösterreich besteht diese Pflicht bei Dauerleistungen nicht, wenn sie wegen einer Änderung des NÖ Sozialhilfe-Ausführungsgesetzes oder seiner Verordnungen neu bemessen werden (ebenso bei
    der Anpassung einer anderen regelmäßigen gesetzlichen Leistung, die als Ihr Einkommen zählt). -/
theorem kein_bescheid_bei_verordnung :
    Verfahren.bescheidPflicht ⟨2026, 1, 1⟩ .rechtsaenderung .geaendert true = some false := by decide +kernel

/-- **Frage:** Ihre Sozialhilfe in Niederösterreich fällt weg, weil eine Voraussetzung nicht mehr erfüllt ist. Wird sie rückwirkend eingestellt?
    **Antwort:** Ja. In Niederösterreich ist sie dann von Amts wegen mit schriftlichem Bescheid rückwirkend einzustellen. -/
theorem einstellung_rueckwirkend :
    Verfahren.folge ⟨2026, 1, 1⟩ .weggefallen = some .einstellen ∧
      Verfahren.bescheidPflicht ⟨2026, 1, 1⟩ .sonstige .weggefallen true = some true := by decide +kernel

/-- **Frage:** Sie wollen in Niederösterreich im Zuerkennungsverfahren auf die Beschwerde verzichten. Sind Sie daran gebunden?
    **Antwort:** Nein. In Niederösterreich ist ein solcher Verzicht im Verfahren über die Zuerkennung unwirksam. -/
theorem verzicht_unwirksam : Verfahren.beschwerdeverzichtWirksam true = .nein := by decide

/-- **Frage:** Zahlt in Niederösterreich Ihre Wohnsitzgemeinde die Hälfte Ihrer laufenden Sozialhilfe an das Land, wenn Sie nur wegen eines Heimaufenthalts dort gemeldet sind?
    **Antwort:** Nein. In Niederösterreich begründet der Aufenthalt in einer stationären Einrichtung diese Pflicht nicht (so liest das Modell den Satz). -/
theorem heim_kein_beitrag :
    Kostentragung.beitragHauptwohnsitzgemeinde ⟨2026, 1, 1⟩ ⟨false, false, true⟩ 100000 = some 0 := by decide +kernel

end AustrianLawLean.Fragen.SozialhilfeNiederoesterreichVerfahren
