import AustrianLawLean.PartG.SpendenAllaussagen

/-!
# Fragen: Grenzen für Parteispenden

Beispielfragen zu `AustrianLawLean.PartG.SpendenAllaussagen`. Die Antworten gelten im Modell mit den Beträgen des Jahres 2026 aus der Verlautbarung von Statistik Austria
(siehe `AustrianLawLean.PartG.Spenden`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienSpendenGrenzen

open PartG.Spenden PartG.Valorisierung PartG.SpendenAllaussagen

/-- **Frage:** Ein Spender (kein Verbotsgrund nach Abs 6, Partei in Regellage mit 100 000 Euro Spenden im Jahr) hat einer Partei im Jahr 2026 schon 9 800 Euro gespendet und gibt noch 100 Euro. Darf die Partei das annehmen, und was gilt bei 100,01 Euro?
    **Antwort:** Ja, bei genau 9 900 Euro Jahressumme ist die Grenze des § 6 Abs 5 PartG erreicht, aber nicht überschritten („nur in der Höhe von insgesamt“); mit einem Cent mehr ist sie überschritten
    und die Spende rückzuerstatten oder an den Rechnungshof weiterzuleiten (Abs 7). Das gilt nach `abwicklung_keine_gdw` für jede Summe, nicht nur für dieses Beispiel. -/
theorem frage_spender_an_der_grenze :
    abwicklung (pruefe betraege2026 {} false { betrag := 10000 } 990000 10000000) = .keine ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 10001 } 990001 10000000) = .rueckerstattenSonstRechnungshof := by
  decide

/-- **Frage:** Eine Bekannte will einer Partei 580,01 Euro bar geben, eine andere genau 580 Euro. Wer darf?
    **Antwort:** Genau 580 Euro (Schwelle 2026) sind nicht verboten, 580,01 Euro schon: Das Verbot des § 6 Abs 6 Z 7 PartG gilt für Barspenden, die „im Einzelfall den Betrag von € 500,-“ (valorisiert 580 Euro)
    **übersteigen**; mehr Betrag macht ein Verbot nie rückgängig (`verbot_mono_betrag`). -/
theorem frage_barspende_schwelle :
    verbotsgruende betraege2026 { betrag := 58000, bar := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 58001, bar := true } = [.z7Bar] := by
  decide

/-- **Frage:** Bis wann muss eine Partei eine Spende zurückerstatten, die nach Abs 1a oder 5 unzulässig ist (Grenze überschritten) und die sie am 31. Oktober 2026 erhalten hat?
    **Antwort:** Die Berechnung der Frist ist im Gesetz offen, im Modell bis zum 28. Februar 2027: § 6 Abs 7 PartG sagt „spätestens vier Monate nach Erhalt“ und regelt die Berechnung nicht; das Modell rechnet eine Monatsfrist mit Klemmregel
    (Lesart). In dieser Lesart sind solche Fristen nach `rueckerstattung_laenge` für gültige Daten ab 2000 immer 120 bis 123 Tage lang; hier sind es genau 120 Tage. -/
theorem frage_rueckerstattung_frist :
    rueckerstattungBis ⟨2026, 10, 31⟩ = ⟨2027, 2, 28⟩ ∧
    Grundlagen.Datum.toTag (rueckerstattungBis ⟨2026, 10, 31⟩) = Grundlagen.Datum.toTag ⟨2026, 10, 31⟩ + 120 := by
  decide +kernel

end AustrianLawLean.Fragen.ParteienSpendenGrenzen
