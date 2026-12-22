import AustrianLawLean.PartG.SpendenAllaussagen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Fragen: Grenzen für Parteispenden

Beispielfragen zu `AustrianLawLean.PartG.SpendenAllaussagen`. Die Antworten gelten im Modell mit den Beträgen des Jahres 2026 aus der Verlautbarung von Statistik Austria
(siehe `AustrianLawLean.PartG.Spenden`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienSpendenGrenzen

open PartG.Spenden PartG.Valorisierung PartG.SpendenAllaussagen

/-- **Frage:** Ein Spender (kein Verbotsgrund nach Abs 6, Partei in Regellage mit 100 000 Euro Spenden im Jahr) hat einer Partei im Jahr 2026 schon 9 700 Euro gespendet und gibt noch 200 Euro. Darf die Partei das annehmen, und was gilt bei 200,01 Euro? (Annahme: alle Zuwendungen sind Spenden im Sinn des § 2 Z 5 und 5b, die Einzelbeträge liegen über den 150 Euro der lit h; das Modell prüft hier nur die Grenzen der Summen.)
    **Antwort:** Ja, bei genau 9 900 Euro Jahressumme ist die Grenze des § 6 Abs 5 PartG erreicht, aber nicht überschritten („nur in der Höhe von insgesamt“); mit einem Cent mehr ist sie überschritten
    und die Spende rückzuerstatten oder an den Rechnungshof weiterzuleiten (Abs 7). Nach `abwicklung_keine_gdw` ist ‚keine Abwicklung‘ für jede Summe genau dann der Fall, wenn die Summen höchstens an der Grenze liegen (die Art der Abwicklung darüber zeigt das Beispiel). -/
theorem frage_spender_an_der_grenze :
    abwicklung (pruefe betraege2026 {} false { betrag := 20000 } 990000 10000000) = .keine ∧
    abwicklung (pruefe betraege2026 {} false { betrag := 20001 } 990001 10000000) = .rueckerstattenSonstRechnungshof := by
  decide

/-- **Frage:** Eine Bekannte will einer Partei 580,01 Euro bar geben, eine andere genau 580 Euro. Wer darf? (Annahme: Beträge 2026, sonst keine Verbotsgründe.)
    **Antwort:** Genau 580 Euro (Schwelle 2026) sind nicht verboten, 580,01 Euro schon: Das Verbot des § 6 Abs 6 Z 7 PartG gilt für Barspenden, die „im Einzelfall den Betrag von € 500,-“ (valorisiert 580 Euro)
    **übersteigen**; mehr Betrag macht ein Verbot nie rückgängig (`verbot_mono_betrag`). -/
theorem frage_barspende_schwelle :
    verbotsgruende betraege2026 { betrag := 58000, bar := true } = [] ∧
    verbotsgruende betraege2026 { betrag := 58001, bar := true } = [.z7Bar] := by
  decide

/-- **Frage:** Bis wann muss eine Partei eine Spende zurückerstatten, die nach Abs 1a oder 5 unzulässig ist (Grenze überschritten) und die sie am 31. Oktober 2026 erhalten hat?
    **Antwort:** Offen, zwischen Sonntag, dem 28. Februar 2027, und Montag, dem 1. März 2027: § 6 Abs 7 PartG sagt „spätestens vier Monate nach Erhalt“ und regelt die Berechnung nicht. Rechnet man die Monatsfrist mit Klemmregel
    (Lesart von `rueckerstattungBis`), ist das rechnerische Ende der 28. Februar 2027, ein Sonntag. Ob Art 5 EuFrÜb oder § 903 Satz 3 ABGB die Frist auf den 1. März verlängert, ist mit keiner dazu gefundenen Entscheidung belegt (für Zahlungsfristen anderer Gesetze verschiebt die Rechtsprechung ein Sonntagsende, was dafür spricht);
    am 28. Februar ist die Rückerstattung rechtzeitig, am 1. März `offen`, am 2. März verspätet (`spendenRueckgabeRechtzeitig`).
    Für das rechnerische Ende gilt nach `rueckerstattung_laenge` für gültige Daten ab 2000: 120 bis 123 Tage; hier sind es genau 120 Tage. -/
theorem frage_rueckerstattung_frist :
    rueckerstattungBis ⟨2026, 10, 31⟩ = ⟨2027, 2, 28⟩ ∧
    Grundlagen.Datum.toTag (rueckerstattungBis ⟨2026, 10, 31⟩) = Grundlagen.Datum.toTag ⟨2026, 10, 31⟩ + 120 ∧
    spendenRueckgabeRechtzeitig ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    spendenRueckgabeRechtzeitig ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = .offen ∧
    spendenRueckgabeRechtzeitig ⟨2026, 10, 31⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.ParteienSpendenGrenzen
