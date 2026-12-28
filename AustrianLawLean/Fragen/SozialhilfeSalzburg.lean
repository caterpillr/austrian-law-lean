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

/-- **Frage:** Ich habe in Salzburg Anspruch auf Sozialunterstützung. Bekomme ich zusätzlich Sozialhilfe für den Lebensunterhalt?
    **Antwort:** Nein. Wer Anspruch auf Sozialunterstützung nach dem Salzburger Sozialunterstützungsgesetz hat, hat keinen Anspruch auf
    die Hilfe zur Sicherung des Lebensbedarfes (§ 6 Abs 1a Salzburger Sozialhilfegesetz). -/
theorem sozialunterstuetzung_geht_vor :
    Leistungsanspruch.anspruch ⟨2026, 12, 1⟩ { Leistungsanspruch.musterLage with sugAnspruch := true } = .sozialunterstuetzung := by
  decide

/-- **Frage:** Ich bin EU-Bürger, seit zwei Monaten in Österreich, jetzt in Salzburg, und nicht erwerbstätig. Bekomme ich Sozialhilfe?
    **Antwort:** Nein. In den ersten drei Monaten haben nicht erwerbstätige EWR- und Schweizer Bürger und ihre Angehörigen keinen Anspruch
    (§ 6 Abs 4 Z 1). Angenommen ist, dass Sie nicht unter die Gleichstellung Minderjähriger fallen. -/
theorem eu_erste_drei_monate :
    Leistungsanspruch.anspruch ⟨2026, 12, 1⟩
      { Leistungsanspruch.musterLage with status := .unionsrecht, rechtmaessig := true, euNeuNichtErwerbstaetig := true } =
      .ausgeschlossen := by decide

/-- **Frage:** Ich wohne allein in Salzburg und erhielt seit Juli 2011 laufende Hilfe zum Lebensunterhalt. Galt für mich der Richtsatz für
    Alleinunterstützte von 464,50 Euro?
    **Antwort:** Offen nach dem Wortlaut: Die seit Juni 2011 geltende Z 1 verlangt Ehegatten oder eingetragene Partner und erfasst allein
    Lebende nicht. Nach dem Zweck ja (§ 12 Abs 1 und 2), und die Sonderzahlung im Dezember 2011 wären 232,25 Euro, wenn nichts
    anzurechnen ist. -/
theorem sonderzahlung_alleinstehend :
    Richtsatz.gruppenNachWortlaut false false false = [] ∧
      Richtsatz.richtsatz 2011 (Richtsatz.kategorie false false false false false false) = some 46450 ∧
      Richtsatz.sonderzahlung true 12 46450 5 0 = 23225 := by decide

/-- **Frage:** Wir sind zu viert und haben in Salzburg Anspruch auf Sozialhilfe (nicht auf Sozialunterstützung). Werden für unsere Miete 80 Quadratmeter berücksichtigt?
    **Antwort:** Ja, 40 für die erste Person, je 15 für die zweite und dritte, 10 für die vierte (§ 12a Abs 3). Mit Anspruch ist höchstens
    diese Fläche mal dem Satz je Quadratmeter aus der Verordnung zu bekommen. -/
theorem vier_personen_flaeche : Richtsatz.flaeche 4 = some 80 := by decide

/-- **Frage:** Meine Mutter lebt in einem Salzburger Pflegeheim und ist 40 Nächte im Jahr auf Besuch bei uns. Zahlt das Land die Heimentgelte weiter?
    **Antwort:** Nein, nicht für alle. Ab der 36. Nacht im Kalenderjahr leistet der Sozialhilfeträger keine Entgelte mehr (§ 17 Abs 4a).
    Gelesen wird, dass die ersten 35 Nächte bezahlt bleiben. -/
theorem vierzig_naechte_weg : Heim.bezahlteNaechte 40 = 35 := by decide

/-- **Frage:** Ich habe bei der Salzburger Sozialhilfe nichts verschwiegen, aber hätte merken müssen, dass zu viel gezahlt wird. Muss ich das zurückzahlen?
    **Antwort:** Ja, wenn feststeht, dass Sie es erkennen mussten (§ 50 Abs 2 Satz 2). Eine Absicht braucht es nicht. Raten oder eine Nachsicht sind
    unter den Voraussetzungen des Abs 3 möglich. -/
theorem frage_erkennen_muessen_sbgshg :
    Rueckerstattung.rueckerstattung true ⟨false, false, false, .ja⟩ = .ja := by decide

/-- **Frage:** Kann jemand meinen Anspruch auf Sozialhilfe in Salzburg pfänden?
    **Antwort:** Den Anspruch nicht: Ansprüche auf Leistungen der Sozialhilfe können nicht übertragen, gepfändet oder verpfändet werden
    (§ 49). Für Geld, das schon auf Ihrem Konto liegt, sagt § 49 nichts; dafür gilt das Exekutionsrecht. -/
theorem nicht_pfaendbar_sbgshg : Rueckerstattung.wirksam true .pfaendung = .nein := by decide

/-- **Frage:** Droht mir für erschlichene Sozialhilfe in Salzburg eine Haftstrafe?
    **Antwort:** Nein, nicht als Hauptstrafe nach diesem Gesetz für Taten ab dem 18. Juli 2020: § 50 Abs 5 droht nur eine Geldstrafe bis
    2 200 Euro an. Eine Ersatzfreiheitsstrafe nach dem Verwaltungsstrafgesetz und eine gerichtliche Strafbarkeit sind damit nicht
    ausgeschlossen. -/
theorem keine_haft : Rueckerstattung.strafrahmen ⟨2026, 3, 1⟩ = some ⟨220000, .nein⟩ := by decide

/-- **Frage:** Wir sind eine Salzburger Gemeinde. Müssen wir die Vorschüsse auf unseren Sozialhilfebeitrag von selbst überweisen?
    **Antwort:** Nein, nur auf Verlangen des Landes. Dann sind je 22,5 vH zum 15. Februar, Mai, August und November fällig (§ 41). -/
theorem vorschuss_nur_auf_verlangen_sbgshg :
    Kostentragung.vorschussFaellig false ⟨2026, 5, 15⟩ = false ∧ Kostentragung.vorschussFaellig true ⟨2026, 5, 15⟩ = true := by decide

end AustrianLawLean.Fragen.SozialhilfeSalzburg
