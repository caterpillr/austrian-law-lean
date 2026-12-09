import AustrianLawLean.EAG.Gemeinschaft
import AustrianLawLean.EAG.Marktpraemie
import AustrianLawLean.EAG.Foerdermittel
import AustrianLawLean.EAG.Herkunftsnachweis
import AustrianLawLean.EAG.Steuerfolgen

/-!
# Fragen: Energiegemeinschaften, Marktprämie, Förderbeitrag, Herkunftsnachweis und Photovoltaik-Steuer

Beispielfragen an die Module von AP 151 (Erneuerbaren-Ausbau-Gesetz, EAG). Die Antworten gelten im Modell (siehe Dateikopf der Module); Zahlen und Personen sind angenommen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Energiegemeinschaften

open AustrianLawLean.Grundlagen

open EAG.Gemeinschaft AustrianLawLean.ElWG.Eigenerzeugung in
/-- **Frage:** Unsere Erneuerbare-Energie-Gemeinschaft ist ein Verein ohne Gewinnzweck mit einer Familie, der Gemeinde und einem Großunternehmen als Mitglied. Ist das nach § 79 Abs 2 EAG zulässig?
    **Antwort:** Nein, ein Großunternehmen kann im Modell nie Mitglied oder Gesellschafter sein: Die Prüfung ergibt „unzulässiges Mitglied“. Ein kleines oder mittleres Unternehmen, dessen Teilnahme nicht die Haupttätigkeit ist, wäre zulässig (§ 79 Abs 2 Satz 1 und 5 EAG; die Mitgliedergruppen stehen im Wortlaut des § 79 Abs 2, das Modell verwendet dafür die Prüfung im Modul ElWG.Eigenerzeugung). -/
theorem frage_grossunternehmen_mitglied :
    pruefe { mitglieder := [.natuerlichePerson, .gemeinde, .grossunternehmen], form := .verein, hauptzweckGewinn := false,
             formSchliesstGewinnAus := true, satzungHaeltFest := false } = .unzulaessigesMitglied ∧
    pruefe { mitglieder := [.natuerlichePerson, .gemeinde, .kmu false], form := .verein, hauptzweckGewinn := false,
             formSchliesstGewinnAus := true, satzungHaeltFest := false } = .zulaessig := by
  decide

open EAG.Marktpraemie in
/-- **Frage:** Meine Photovoltaikanlage mit 100 kW hat eine Marktprämie, die mit 8 Cent je kWh anzulegen ist. Der Referenzmarktwert im Monat war 9 Cent je kWh. Muss ich die Differenz zurückzahlen?
    **Antwort:** Nein, bei einer kleinen Anlage (Photovoltaik unter 5 MW) wird die Marktprämie in diesem Fall mit null festgesetzt (§ 11 Abs 5 EAG); eine Rückvergütung gibt es nur bei großen Anlagen (§ 11 Abs 6 EAG, im Modell ab 5 MW bei Photovoltaik). Werte in Hundertstel Cent je kWh: 800 und 900. -/
theorem frage_marktpraemie_negativ :
    ergebnis .photovoltaik 100000 800 900 = .nullGesetzt ∧ auszahlung (ergebnis .photovoltaik 100000 800 900) = 0 := by
  decide

open EAG.Foerdermittel in
/-- **Frage:** Der Erneuerbaren-Förderbeitrag und die Pauschale kosten mich als Haushalt zusammen 79,02 Euro im Jahr, ich bin nicht befreit und die Deckelung gilt für mich. Muss ich mehr als 75 Euro zahlen?
    **Antwort:** Nein, der Haushalt zahlt höchstens 75 Euro; die 4,02 Euro darüber tragen nach dem Modell die übrigen Verbraucher an der Netzebene 7 (§ 72a Abs 1 und 4 EAG). Ob die Aufteilung der Mehrkosten genau so gemeint ist, ist eine Lesart. -/
theorem frage_haushalt_deckel :
    zuEntrichtenCent false true 7902 = 7500 ∧ (verteilung 7902).verbraucherNetzebene7 = 402 := by
  decide

open EAG.Steuerfolgen in
/-- **Frage:** Ich kaufe am 15. Jänner 2026 Photovoltaikmodule für mein Wohnhaus (10 kWp auf dem Dach, Vertrag und Lieferung 2026). Zahle ich 0 Prozent Umsatzsteuer?
    **Antwort:** Nein, der Nullsteuersatz nach § 28 Abs 62 UStG galt nur für Leistungen vor dem 1. April 2025, bei Vertragsabschluss vor dem 7. März 2025 vor dem 1. Jänner 2026. Ab 1. Jänner 2026 gilt § 10 UStG, im Regelfall 20 Prozent: Bei 2 000 Euro Entgelt sind das 400 Euro. -/
theorem frage_nullsteuersatz_2026 :
    satz { ausfuehrung := ⟨2026, 1, 15⟩, vertrag := ⟨2026, 1, 15⟩, anBetreiber := true, engpassWp := 10000, nutzung := .wohnzwecke,
           standort := .aufGebaeude, zuschussAntragBis2023 := false, vor2024InBetrieb := false } = .paragraf10 ∧
    steuerCent { ausfuehrung := ⟨2026, 1, 15⟩, vertrag := ⟨2026, 1, 15⟩, anBetreiber := true, engpassWp := 10000,
                 nutzung := .wohnzwecke, standort := .aufGebaeude, zuschussAntragBis2023 := false, vor2024InBetrieb := false } 200000 = 40000 := by
  decide

open EAG.Herkunftsnachweis in
/-- **Frage:** Mein Herkunftsnachweis betrifft Strom, den meine Anlage am 10. März 2025 erzeugt hat. Kann ich ihn am 10. März 2026 noch verwenden?
    **Antwort:** Nein, im Modell endet die Gültigkeit zwölf Monate nach der Erzeugung (§ 83 Abs 2 EAG): am 9. März 2026 war er noch gültig, am 10. März 2026 nicht mehr. Das ist eine Lesart (der Erzeugungstag zählt mit); nach der Fristenregel des § 902 Abs 2 ABGB wäre der 10. März 2026 noch der letzte Tag, der Wortlaut sagt es nicht. -/
theorem frage_herkunftsnachweis_gueltig :
    gueltigAm ⟨2025, 3, 10⟩ ⟨2026, 3, 9⟩ = true ∧ gueltigAm ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = false := by
  decide

end AustrianLawLean.Fragen.Energiegemeinschaften
