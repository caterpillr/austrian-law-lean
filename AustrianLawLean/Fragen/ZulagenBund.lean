import AustrianLawLean.EZulG.Einsatzzulage
import AustrianLawLean.PrTaxG.Entschaedigung

/-!
# Fragen: Einsatzzulage im Bundesheer und Prüfungstaxen des Bundes

Beispielfragen an die Module `EZulG.Einsatzzulage` und `PrTaxG.Entschaedigung`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026; Geltungsbeginn 1. Jänner 2026 für die Einsatzzulage). Beträge in Cent, der Referenzbetrag
ist Eingabe (3.522,35 Euro ab 1. Juli 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZulagenBund

open AustrianLawLean.EZulG.Einsatzzulage AustrianLawLean.PrTaxG.Entschaedigung

/-- **Frage:** Sie sind im Februar 2026 in Österreich im Einsatz nach § 2 Abs 1 lit a WG 2001 als Bedienstete des Bundesheeres. Ihr Monatsbezug ohne Kinderzulage beträgt 3.000 Euro. Wie hoch ist die Einsatzzulage für einen vollen Kalendermonat?
    **Antwort:** Ja: 9.000 Euro im Monat (Annahme: voller Kalendermonat, ohne Kürzung), das Dreifache des Monatsbezugs (§ 2 Abs 1 Z 1 des Einsatzzulagengesetzes). Der Deckel von 14.089,40 Euro (das Vierfache des Referenzbetrags) wird nicht erreicht. -/
theorem frage_einsatz_litA :
    ergebnis ⟨true, .einsatz .litA, false, ⟨2026, 2, 1⟩, 300000, 352235⟩ = .betrag 900000 := by
  decide

/-- **Frage:** Sie werden in Österreich am 10. März 2026 alarmiert, um die Bereitschaft der Truppe für einen Einsatz nach lit b WG 2001 herzustellen (unmittelbare Vorbereitung). Ihr Monatsbezug ohne Kinderzulage beträgt 3.000 Euro. Bekommen Sie die volle Einsatzzulage schon jetzt?
    **Antwort:** Nein, nur die halbe Zulage: 3.000 Euro im Monat für einen vollen Monat der Vorbereitung (§ 3 Abs 1). Für lit b und c beträgt die volle Zulage das Zweifache, also 6.000 Euro; die Vorbereitung zahlt davon die Hälfte. Die Alarmierung ist der Beginn der Vorbereitung (§ 3 Abs 2). -/
theorem frage_vorbereitung_litBC :
    ergebnis ⟨true, .vorbereitung .litBC, false, ⟨2026, 3, 10⟩, 300000, 352235⟩ = .betrag 300000 := by
  decide

/-- **Frage:** Ihr Einsatz in Österreich nach lit b WG 2001 könnte eine außergewöhnliche Gefährdung für Leib und Leben mit sich bringen; ob das so ist, ist nicht geklärt. Wie hoch ist der Gefahrenzuschlag, wenn der Referenzbetrag 3.522,35 Euro ist?
    **Antwort:** Das ist offen, weil das Gesetz die außergewöhnliche Gefährdung nicht berechnet (§ 2a Abs 1). Wird sie bejaht, beträgt der Zuschlag 40 % des Referenzbetrags, also 1.408,94 Euro (§ 2a Abs 2). Für einen Einsatz nach lit a regelt § 2a nichts; das Modell gibt dort „nicht geregelt“ aus. -/
theorem frage_gefahrenzuschlag :
    gefahrenzuschlag .litBC .offen 352235 = .offen ∧ gefahrenzuschlag .litBC .ja 352235 = .gebuehrt 140894 ∧
    gefahrenzuschlag .litA .ja 352235 = .nichtGeregelt := by
  decide

/-- **Frage:** Sie sind in Österreich bei einer Schulpflicht-Prüfung (§ 11 Abs 4 Schulpflichtgesetz) Prüferin. Bekommen Sie bei einer mündlichen Prüfung mit einer Taxe von 120 Euro und zwei Prüferinnen je 60 Euro?
    **Antwort:** Ja, wenn die Anlage I keine Sonderregel enthält: Die Taxe wird nach der Anzahl der Prüfer geteilt (§ 3 Abs 1 Satz 2). Der Zuschlag nach § 3 Abs 7 kommt dazu: 1,30 Euro für die Prüferin oder den Prüfer, 0,20 Euro für Vorsitz und Schriftführung, Stand 1. 11. 2022; ob er seither angepasst wurde, ist offen. -/
theorem frage_pruefung_teilung :
    teilen 12000 2 = some 6000 ∧ zuschlagCent ⟨2026, 3, 1⟩ true .pruefer = some 130 := by
  decide

/-- **Frage:** Eine mündliche Bundesprüfung in Österreich mit drei Prüfern hat eine Taxe von 10 Euro. Wie viel bekommt jeder?
    **Antwort:** Das ist offen. Die Taxe ist durch drei nicht in ganze Cent teilbar, und das Gesetz sagt nicht, wie zu runden ist (§ 3 Abs 1). Das Modell gibt darum keinen Betrag aus. -/
theorem frage_pruefung_drei_pruefer :
    teilen 1000 3 = none := by
  decide

end AustrianLawLean.Fragen.ZulagenBund
