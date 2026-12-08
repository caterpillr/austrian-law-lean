import AustrianLawLean.Faelle.Abgabenjahr

/-!
# Fragen: Abschluss Ring 11, Teil 2 (Welche Abgaben treffen mich?)

Beispielfragen an `Abgaben.Lebenslage` und den Fall `Faelle.Abgabenjahr` (AP 129b). Die Antworten gelten im Modell
(siehe Dateikopf von `Abgaben.Lebenslage`): Die Liste führt, wo ein Satz oder eine Eingabe fehlt, `nichtBerechenbar`
statt einer Null, und die Lebenslage der Familie ist frei erfunden.
Stand 7.12.2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abschluss2

open AustrianLawLean.Abgaben.Lebenslage AustrianLawLean.Faelle.Abgabenjahr

/-! ## Abgaben ohne Pkw -/

/-- **Frage:** Treffen einen Haushalt ohne Pkw Mineralölsteuer, CO2-Bepreisung, motorbezogene Versicherungssteuer,
    NoVA, Parkabgabe oder Vignette?
    **Antwort:** Im Modell nein (Modellfolge, keine Rechtsaussage): Tankfüllung, Kauf, Parken und Vignette hängen am Pkw des Haushalts;
    ohne Pkw steht keine dieser sechs Abgaben in der Liste. Ein Mietwagen, ein Carsharing-Fahrzeug oder ein fremder Pkw sind nicht
    modelliert, dafür könnten dieselben Abgaben anfallen. Die Familie des Falls (erfundene Zahlen) hat ohne Pkw 6.045,47 Euro
    berechenbare Abgaben statt 6.690,01 Euro, und ihre Versicherungssteuer sinkt von 112 Euro auf 46 Euro (die Haftpflicht fällt weg). -/
theorem frage_ohne_pkw :
    (∀ n ∈ kfzAbgaben, n ∉ namen familieOhnePkw) ∧
    summeBekannt (abgaben familie) = 669001 ∧
    summeBekannt (abgaben familieOhnePkw) = 604547 ∧
    betrag .versicherungssteuer familie = .cent 11200 ∧
    betrag .versicherungssteuer familieOhnePkw = .cent 4600 := by
  refine ⟨ohne_pkw_keine_kfz_abgaben _ rfl, ?_⟩
  decide

/-! ## Die Jahresvignette 2027 -/

/-- **Frage:** Kostet die Jahresvignette 2027 (erster Gültigkeitstag 1. Dezember 2026) so viel wie die für 2026?
    **Antwort:** Das sagt das Modell nicht: Die Jahresvignette 2027 hat im Modell keinen Preis, weil die Vignettenpreisverordnung für 2026
    im RIS (Stand 7. 12. 2026) nicht kundgemacht ist; die Liste sagt `nichtBerechenbar` (nicht gelesen), nicht den Vorjahrespreis.
    Die Jahresvignette 2026 kostet im Modell 106,80 Euro (Vignettenpreisverordnung 2025). Ob der Preis 2027 höher, gleich oder
    niedriger ist, ist offen. -/
theorem frage_vignette_2027 :
    betrag .vignette familie = .cent 10680 ∧
    betrag .vignette familie2027 = .nichtBerechenbar .satzNichtGelesen := by
  decide

/-! ## Die Summe aller Abgaben einer Mieterfamilie -/

/-- **Frage:** Kann das Modell die Summe aller Abgaben einer Familie berechnen, die zur Miete wohnt?
    **Antwort:** Nein: Die Grundsteuer des Hauses steht in der Liste des Mieters (er trägt sie im Modell über die Betriebskosten), aber
    Einheitswert und Hebesatz des Hauses sind keine Eingaben der Lebenslage; ihr Betrag ist `nichtBerechenbar`. Die Summe der
    berechenbaren Posten (6.690,01 Euro im Fall) ist nur eine untere Schranke. -/
theorem frage_mieter_summe :
    vollstaendig (abgaben familie) = false ∧
    summeBetrag ((abgaben familie).map (·.betrag)) = .nichtBerechenbar .eingabeFehlt ∧
    summeBekannt (abgaben familie) = 669001 := by
  decide

/-! ## Die Umsatzsteuer auf Mineralölsteuer und CO2-Kosten -/

/-- **Frage:** Fällt beim Tanken die Umsatzsteuer nur auf den Produktpreis an?
    **Antwort:** Im Modell nein: Es nimmt an, dass Mineralölsteuer und CO2-Kosten im Literpreis weitergegeben werden und der Umsatzsteuer
    unterliegen (Annahme 1 im Dateikopf von `NEHG.Literpreis`; Entgelt ist nach § 4 Abs 1 UStG alles, was der
    Leistungsempfänger aufwendet). Bei 40 Litern Benzin zu 30 Euro Produktpreis sind es 10,71 Euro Umsatzsteuer statt 6 Euro, wenn die
    Verordnung nach § 5aa Preisgesetz erlassen ist (`fuellung`). -/
theorem frage_ust_beim_tanken :
    UStG.Steuersatz.steuer .normal fuellung.produktCent = 600 ∧
    NEHG.Literpreis.ustCent fuellung = 1071 := by
  decide

/-! ## Die Einkommensteuer 2028 -/

/-- **Frage:** Berechnet das Modell die Jahressteuer einer Arbeitnehmerin für das Kalenderjahr 2028?
    **Antwort:** Nein: Tarif und Absetzbeträge liegen im Modell nur für 2026 und 2027 vor; für ein anderes Kalenderjahr steht in der Liste
    `nichtBerechenbar` (nicht gelesen), nicht null und nicht der Wert von 2027. -/
theorem frage_lohnsteuer_2028 :
    betrag .lohnsteuerJahresrechnung familie = .cent 487700 ∧
    betrag .lohnsteuerJahresrechnung familie2027 = .cent 475400 ∧
    betrag .lohnsteuerJahresrechnung { familie with jahr := 2028 } = .nichtBerechenbar .satzNichtGelesen := by
  decide

end AustrianLawLean.Fragen.Abschluss2
