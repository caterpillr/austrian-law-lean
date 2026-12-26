import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.SbgWFG.Rueckzahlung
import AustrianLawLean.SbgWFG.Mietwohnung
import AustrianLawLean.SbgWFG.Wohnbeihilfe
import AustrianLawLean.SbgWFG.Vertrag
import AustrianLawLean.SbgWFG.Wohnbedarf
import AustrianLawLean.SbgWFG.Einkommen
import AustrianLawLean.SbgWFG.Einstellung
import AustrianLawLean.SbgWFG.Eigentum

/-!
# Fragen: Wohnbauförderung in Salzburg

Alltagsfragen an die Module zum Salzburger Wohnbauförderungsgesetz 2025. Die Antworten gelten im Modell (siehe die Dateiköpfe):
Sie beschreiben nur die dort modellierten Voraussetzungen, nicht die Verordnungen, Richtlinien und Förderhöhen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungSalzburg

open AustrianLawLean.SbgWFG

/-! ## Haushalt und Wohnfläche -/

/-- **Frage:** Sie sind im vierten Monat schwanger und beantragen in Salzburg eine Wohnbauförderung. Zählt das Kind schon mit?
    **Antwort:** Ja, wenn eine ärztliche Bestätigung vorliegt und Sie selbst den Antrag stellen oder zum Haushalt der Person
    gehören oder gehören werden, die ihn stellt. Die Schwangerschaft muss außerdem seit mehr als drei Monaten bestehen. Genau drei
    Monate nach dem Beginn genügt noch nicht, am Tag danach schon. -/
theorem frage_ungeborenes_kind :
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = false ∧
    Personen.ungeborenesKindZaehlt true true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = true ∧
    Personen.ungeborenesKindZaehlt false true ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = false ∧
    Personen.ungeborenesKindZaehlt true false ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩ = false := by decide

/-- **Frage:** Sie sind ein Ehepaar unter 45 und haben drei Kinder. Kann in Salzburg eine Wohnung mit 100 m² gefördert werden?
    **Antwort:** Ja. Für Paare unter 45 sind 90 m² vorgesehen, ab dem dritten Kind kommen je 10 m² dazu. Mehr als 150 m² werden
    nicht gefördert. -/
theorem frage_wachsende_familie :
    Personen.flaecheWachsendeFamilie 2 0 = 90 ∧ Personen.flaecheWachsendeFamilie 3 0 = 100 ∧
    Personen.flaecheWachsendeFamilie 20 0 = 150 := by decide

/-- **Frage:** Sie erziehen in Salzburg allein zwei Kinder. Werden 90 m² Wohnfläche gefördert?
    **Antwort:** Offen. Sicher sind es 80 m². Ob das zweite Kind 10 m² dazubringt, sagt das Gesetz nicht, denn es nennt nur
    weitere „sonstige“ nahestehende Personen. Angenommen ist, dass sonst niemand im Haushalt lebt. -/
theorem frage_alleinerzieherin : Personen.flaecheAlleinerzieher 2 0 = (80, 90) := by decide

/-! ## Rückzahlung -/

/-- **Frage:** Sie lösen nach zehn Jahren Ihren Förderungsvertrag für eine Eigentumswohnung in Salzburg auf. Der Zuschuss war
    30.000 Euro und war nicht zurückzuzahlen. Müssen Sie alles zurückgeben?
    **Antwort:** Nein, 18.000 Euro. Zurückzuzahlen ist der Teil für die noch offene Zeit, hier 180 von 300 Monaten. Die Förderung
    läuft also 25 Jahre. Voraussetzung ist eine Förderung nach dem Gesetz von 2025 oder 2015. -/
theorem frage_rueckzahlung_eigentum :
    Rueckzahlung.foerderungsdauerMonate false = 300 ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger true false 3000000 300 120 = some (1800000, 1800000) := by decide

/-- **Frage:** Sie haben in Salzburg für eine Mietwohnanlage einen Zuschuss bekommen, den Sie nicht zurückzahlen mussten. Kann
    es sein, dass Sie nun mehr zurückzahlen müssen, als Sie bekommen haben?
    **Antwort:** Ja, wenn Sie den Förderungsvertrag vorzeitig auflösen oder das Land ihn kündigt. Dann ist es das Eineinhalbfache
    des Teils für die noch offene Zeit, ganz am Anfang also 150 %. Übernehmen die Mieter die Wohnung über Mietkauf, entfällt der
    Aufschlag. Zahlen muss, wer die Förderung bekommen hat, nicht die Mieterin oder der Mieter. -/
theorem frage_eineinhalbfach :
    Rueckzahlung.rueckforderung .laeuft .empfaenger false false 3000000 300 0 = none ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    Rueckzahlung.rueckforderung .gekuendigt .empfaenger false false 3000000 300 0 = some (4500000, 4500000) ∧
    Rueckzahlung.rueckforderung .aufgeloest .empfaenger false true 3000000 300 0 = some (3000000, 3000000) ∧
    Rueckzahlung.rueckforderung .gekuendigt .mieter false false 3000000 300 0 = none := by decide

/-! ## Mieten und Beihilfe -/

/-- **Frage:** Sie gründen mit jemandem, der noch nicht zu Ihrer Familie gehört, erstmals einen Haushalt und mieten im August
    2026 eine geförderte Wohnung in Salzburg. Ist Ihr Vertrag auf vier Jahre befristet?
    **Antwort:** Nein, auf fünf Jahre. Das gilt seit dem 16. Juli 2026, auch wenn die Wohnung noch nach einem früheren Gesetz
    zugesichert wurde. -/
theorem frage_hausstand :
    Mietwohnung.hausstandBefristungJahre ⟨2026, 8, 1⟩ false = some 5 ∧
    Mietwohnung.hausstandBefristungJahre ⟨2026, 8, 1⟩ true = some 5 := by decide

/-- **Frage:** Darf Ihr Vermieter in einer geförderten Wohnung in Salzburg vier Bruttomonatsmieten Kaution verlangen?
    **Antwort:** Nein, höchstens drei. Wird zugleich ein Finanzierungsbeitrag (eine Zahlung zu den Bau- oder Grundkosten)
    verlangt, gehen wir davon aus, dass gar keine Kaution erlaubt ist. Das gilt für Wohnungen, die nach dem Gesetz von 2025
    gefördert wurden. -/
theorem swfg_frage_kaution :
    Mietwohnung.kautionZulaessig 240000 60000 false = false ∧ Mietwohnung.kautionZulaessig 180000 60000 false = true ∧
    Mietwohnung.kautionZulaessig 180000 60000 true = false := by decide

/-- **Frage:** Kann Ihnen in Salzburg trotz Wohnbeihilfe mehr als ein Viertel Ihres Einkommens an Wohnkosten bleiben?
    **Antwort:** Ja. Die Grenze von 25 % gilt nur für Teile der Miete (Bau- und Grundkosten, Erhaltung, Rücklage) auf der
    geförderten Fläche, Betriebskosten zählen nicht. Beispiel: 600 Euro dieser Teile, 80 statt 65 m², 1.500 Euro Einkommen. Ist
    Ihnen ein Fünftel des Einkommens zumutbar, bekommen Sie 187,50 Euro und zahlen 412,50 Euro selbst (27,5 %). -/
theorem frage_eigenanteil :
    Wohnbeihilfe.hoehe ⟨2026, 1, 1⟩ Wohnbeihilfe.beispielAufwand 80 65 0 150000 20 none = some 18750 ∧
    150000 * 25 / 100 < 60000 - 18750 := by decide

/-- **Frage:** Sie haben in Salzburg erst spät um Wohnbeihilfe angesucht. Bekommen Sie sie für das ganze letzte Jahr
    nachgezahlt?
    **Antwort:** Nein, höchstens für sechs Monate vor dem Ansuchen. Dafür müssen Sie glaubhaft machen, dass Sie ein
    unvorhergesehenes oder unabwendbares Ereignis ohne Ihr Verschulden gehindert hat. -/
theorem frage_rueckwirkend :
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2025, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .ja = .nein ∧
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .ja = .ja ∧
    Wohnbeihilfe.rueckwirkendZulaessig ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ .nein = .nein := by decide

/-! ## Vertrag und Kündigung -/

/-- **Frage:** Sie haben die Zusage für Ihre Salzburger Förderung vom 2. März 2026 noch nicht unterschrieben. Gilt sie im April
    2027 noch?
    **Antwort:** Nein. Nehmen Sie die Zusage nicht innerhalb von zwölf Monaten schriftlich an, gilt sie als widerrufen. -/
theorem frage_zusicherung : Vertrag.annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩ = .nein := by decide +kernel

/-- **Frage:** Ihre Salzburger Wohnbauförderung stammt aus 2019. Gelten für eine Kündigung die neuen Regeln von 2025?
    **Antwort:** Ja, wenn die Förderung nach dem Gesetz von 2015 beantragt oder zugesagt wurde. Auch dafür, wer begünstigt ist,
    wie das Einkommen zählt und welche Fläche gefördert wird, gelten die neuen Regeln. Die übrigen Voraussetzungen der Förderung
    richten sich weiter nach dem Gesetz von 2015. -/
theorem frage_altfall :
    Vertrag.gilt2025 .kuendigung .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .beguenstigt .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .einkommen .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .wohnnutzflaeche .eigentum ⟨2019, 6, 1⟩ false = .ja ∧
    Vertrag.gilt2025 .foerderungsvoraussetzungen .eigentum ⟨2019, 6, 1⟩ false = .nein := by decide

/-! ## Wohnbedarf, Einkommen, Einstellung und Errichtung -/

/-- **Frage:** Sie wohnen in Salzburg in einer Mietwohnung und wollen eine Eigentumswohnung kaufen. Müssen Sie Ihren Wohnbedarf
    noch begründen? **Antwort:** Nein, beim Wechsel von der Miete ins Eigentum nimmt das Gesetz ihn an (ab 2025). Die übrigen
    Voraussetzungen bleiben. -/
theorem frage_wohnbedarf_miete_eigentum :
    Wohnbedarf.wohnbedarf ⟨2026, 3, 1⟩ Wohnbedarf.beispielLage = some .ja := by decide

/-- **Frage:** Zählt in Salzburg das Ferialgehalt Ihres Kindes zum Einkommen für die Förderung? **Antwort:** Nein. Einkünfte aus
    Ferialbeschäftigung sind kein Einkommen, ebenso wenig die Familienbeihilfe. -/
theorem frage_ferialjob :
    Einkommen.einnahmeZaehlt .ferialbeschaeftigung = false ∧ Einkommen.einnahmeZaehlt .familienbeihilfe = false := by decide

/-- **Frage:** Sie leben getrennt, haben einen Unterhaltsanspruch gegen Ihren Ehemann, fordern ihn aber nicht ein und bekommen
    nichts. Wird Ihnen trotzdem Unterhalt angerechnet? **Antwort:** Ja, grundsätzlich werden 250 € angesetzt (im Modell als
    Monatsbetrag). Das Gesetz macht eine Ausnahme, die auf eine Bestimmung zum Haushaltseinkommen verweist (§ 14 Abs 1 Z 2
    lit a). Ohne Anspruch wird nichts angesetzt. -/
theorem frage_unterhalt_nicht_verfolgt :
    Einkommen.unterhaltEhegatte Einkommen.beispielEhegatte = some 25000 ∧
    Einkommen.unterhaltEhegatte { Einkommen.beispielEhegatte with anspruch := false } = some 0 := by decide

/-- **Frage:** Sie ziehen am 10. März aus Ihrer geförderten Wohnung aus und melden den Hauptwohnsitz ab. Endet die Wohnbeihilfe
    schon am 10. März? **Antwort:** Nein, die Einstellung wirkt erst mit Beginn des Folgemonats, also ab dem 1. April. -/
theorem frage_auszug :
    Einstellung.einstellungAm ⟨2026, 3, 10⟩ { Einstellung.beispielLage with hauptwohnsitzGemeldet := false } =
      some ⟨2026, 4, 1⟩ := by decide

/-- **Frage:** Ihre Pension wird rückwirkend zuerkannt, und dadurch ändert sich das Haushaltseinkommen. Müssen Sie deshalb
    Wohnbeihilfe zurückzahlen? **Antwort:** Nein, die rückwirkende Zuerkennung einer Pension ist ausgenommen. Ja dagegen, wenn die
    Beihilfe aus anderem Grund entgegen den Vorschriften bezogen wurde. -/
theorem frage_pension_rueckwirkend :
    Einstellung.zurueckzuzahlen .nein true true = .nein ∧ Einstellung.zurueckzuzahlen .ja true true = .ja := by decide

/-- **Frage:** Sie wollen ein Haus auf einem eigenen, unbebauten Grundstück mit 700 m² bauen. Kann das in Salzburg gefördert
    werden? **Antwort:** Nein, das Fördergrundstück muss kleiner als 700 m² sein; Aufschließungs- und Nebenflächen für die
    Gesamtanlage zählen dabei nicht mit. Mit 699 m² ist diese Grenze eingehalten. -/
theorem frage_grundstueck_700 :
    Eigentum.ergebnis ⟨2026, 3, 10⟩ { Eigentum.beispielAntrag with grundstueckM2 := 700 } = some .nein ∧
    Eigentum.ergebnis ⟨2026, 3, 10⟩ { Eigentum.beispielAntrag with grundstueckM2 := 699 } = some .ja := by decide +kernel

/-- **Frage:** Die Baubeginnsanzeige war am 10. März 2025. Ist ein Ansuchen am 11. März 2026 noch rechtzeitig?
    **Antwort:** Nein, sie darf höchstens zwölf Monate zurückliegen. -/
theorem frage_zwoelf_monate :
    Eigentum.zwoelfMonate ⟨2026, 3, 11⟩ (some ⟨2025, 3, 10⟩) = .nein := by decide +kernel

/-- **Frage:** Für Ihr Vorhaben haben Sie eine Objektförderung beantragt und Sie haben vor Abschluss des Förderungsvertrags zu bauen
    begonnen. Können Sie die Zustimmung noch nachträglich beantragen? **Antwort:** Ja. Ob sie erteilt wird, steht der
    Landesregierung offen, und ein Anspruch auf Förderung folgt auch aus ihr nicht. Liegt keine Zustimmung vor, war der Beginn
    unzulässig; dass eine spätere Zustimmung das heilt, ist eine Lesart. -/
theorem frage_vorzeitiger_baubeginn :
    Wohnbedarf.baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ true ⟨2026, 5, 1⟩ = some .ja ∧
    Wohnbedarf.baubeginnZulaessig (.objekt ⟨2026, 4, 1⟩) ⟨2026, 1, 1⟩ false ⟨2026, 5, 1⟩ = some .nein := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungSalzburg
