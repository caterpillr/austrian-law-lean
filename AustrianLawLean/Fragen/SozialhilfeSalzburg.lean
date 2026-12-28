import AustrianLawLean.SbgSHG.Leistungsanspruch
import AustrianLawLean.SbgSHG.Richtsatz
import AustrianLawLean.SbgSHG.Heim
import AustrianLawLean.SbgSHG.Rueckerstattung
import AustrianLawLean.SbgSHG.Kostentragung

/-!
# Fragen: Salzburger Sozialhilfegesetz

Beispielfragen an die Module `SbgSHG.Leistungsanspruch`, `SbgSHG.Richtsatz`, `SbgSHG.Heim`, `SbgSHG.Rueckerstattung` und
`SbgSHG.Kostentragung`. Die Antworten gelten im Modell (siehe Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeSalzburg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgSHG

/-- **Frage:** Sie haben in Salzburg Anspruch auf Sozialunterstützung. Bekommen Sie zusätzlich Sozialhilfe für den Lebensunterhalt?
    **Antwort:** Nein. Wer Anspruch auf Sozialunterstützung nach dem Salzburger Sozialunterstützungsgesetz hat, hat keinen Anspruch auf
    die Hilfe zum Lebensunterhalt (§ 6 Abs 1a Salzburger Sozialhilfegesetz). -/
theorem sozialunterstuetzung_geht_vor :
    Leistungsanspruch.anspruch ⟨2026, 12, 1⟩ { Leistungsanspruch.musterLage with sugAnspruch := true } = .sozialunterstuetzung := by
  decide

/-- **Frage:** Sie sind EU-Bürger, seit zwei Monaten in Österreich, jetzt in Salzburg, und nicht erwerbstätig. Bekommen Sie
    Sozialhilfe?
    **Antwort:** Nein. In den ersten drei Monaten haben nicht erwerbstätige EWR- und Schweizer Bürger und ihre Angehörigen keinen
    Anspruch (§ 6 Abs 4 Z 1). Angenommen ist, dass Sie nicht unter die Gleichstellung Minderjähriger fallen. -/
theorem eu_erste_drei_monate :
    Leistungsanspruch.anspruch ⟨2026, 12, 1⟩
      { Leistungsanspruch.musterLage with status := .unionsrecht, rechtmaessig := true, euNeuNichtErwerbstaetig := true } =
      .ausgeschlossen := by decide

/-- **Frage:** Sie wohnen allein in Salzburg und erhielten seit Juli 2011 laufende Hilfe zum Lebensunterhalt. Galt für Sie der Richtsatz
    für Alleinunterstützte von 464,50 Euro?
    **Antwort:** Ja. Wer allein lebt, ist alleinunterstützt (§ 12 Abs 2 Z 1 in der Fassung des Landesgesetzblattes). Die Sonderzahlung im
    Dezember 2011 wären 232,25 Euro, wenn nichts anzurechnen ist. -/
theorem sonderzahlung_alleinstehend :
    Richtsatz.richtsatz 2011 (Richtsatz.kategorie false false false false false false) = some 46450 ∧
      Richtsatz.sonderzahlung true 12 46450 5 0 = 23225 := by decide

/-- **Frage:** Rechnet das Salzburger Sozialhilfegesetz bei vier Personen mit 80 Quadratmetern Wohnfläche?
    **Antwort:** Ja. Das ist nur eine Rechengröße und noch kein Geld. Den Lebensunterhalt und das Wohnen regelt für die meisten heute das
    Salzburger Sozialunterstützungsgesetz. Dieses Gesetz hilft dabei nur, wer dort keinen Anspruch hat. -/
theorem vier_personen_flaeche :
    Richtsatz.flaeche 4 = some 80 ∧ Richtsatz.wohnaufwandHoechstensMitAnspruch false 40000 44000 = 40000 ∧
      Leistungsanspruch.anspruch ⟨2026, 12, 1⟩ { Leistungsanspruch.musterLage with sugAnspruch := true } = .sozialunterstuetzung := by
  decide

/-- **Frage:** Ihre Mutter lebt in einem Salzburger Pflegeheim und ist 40 Nächte im Jahr bei Ihnen zu Besuch. Zahlt das Land die
    Heimentgelte für alle Nächte weiter?
    **Antwort:** Nein. Ab der 36. Nacht im Kalenderjahr zahlt der Sozialhilfeträger keine Entgelte mehr (§ 17 Abs 4a). Wir verstehen das
    so, dass die ersten 35 Nächte bezahlt bleiben. -/
theorem vierzig_naechte_weg : Heim.bezahlteNaechte 40 = 35 := by decide

/-- **Frage:** Sie haben bei der Salzburger Sozialhilfe nichts verschwiegen, hätten aber merken müssen, dass zu viel gezahlt wird. Müssen
    Sie das zurückzahlen?
    **Antwort:** Ja. Es reicht, wenn feststeht, dass Sie es erkennen mussten (§ 50 Abs 2 Satz 2). Eine Absicht braucht es nicht. Raten
    oder eine Nachsicht sind unter den Voraussetzungen des Abs 3 möglich. -/
theorem frage_erkennen_muessen_sbgshg :
    Rueckerstattung.rueckerstattung true ⟨false, false, false, .ja⟩ = .ja := by decide

/-- **Frage:** Kann jemand Ihren Anspruch auf Sozialhilfe in Salzburg pfänden?
    **Antwort:** Nein. Ansprüche auf Leistungen der Sozialhilfe können nicht übertragen, gepfändet oder verpfändet werden (§ 49). Für
    Geld, das schon auf Ihrem Konto liegt, sagt § 49 nichts. -/
theorem nicht_pfaendbar_sbgshg : Rueckerstattung.wirksam true .pfaendung = .nein := by decide

/-- **Frage:** Droht Ihnen für erschlichene Sozialhilfe in Salzburg eine Haftstrafe?
    **Antwort:** Nein. Für Taten ab dem 18. Juli 2020 droht dieses Gesetz nur eine Geldstrafe bis 2 200 Euro an (§ 50 Abs 5). Eine
    Ersatzfreiheitsstrafe und eine gerichtliche Strafe sind damit nicht ausgeschlossen. -/
theorem keine_haft : Rueckerstattung.strafrahmen ⟨2026, 3, 1⟩ = some ⟨220000, .nein⟩ := by decide

/-- **Frage:** Sie sind eine Salzburger Gemeinde. Müssen Sie die Vorschüsse auf Ihren Sozialhilfebeitrag von selbst überweisen?
    **Antwort:** Nein. Sie sind nur auf Verlangen des Landes zu zahlen. Dann sind je 22,5 vH zum 15. Februar, Mai, August und November
    fällig (§ 41). -/
theorem vorschuss_nur_auf_verlangen_sbgshg :
    Kostentragung.vorschussFaellig false ⟨2026, 5, 15⟩ = false ∧ Kostentragung.vorschussFaellig true ⟨2026, 5, 15⟩ = true := by decide

end AustrianLawLean.Fragen.SozialhilfeSalzburg
