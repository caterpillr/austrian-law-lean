import AustrianLawLean.EKEG.Sicherheiten

/-!
# Fragen: Darlehen und Bürgschaften für die eigene Firma

Beispielfragen an die Module zum Eigenkapitalersatz-Gesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesellschafterdarlehen

open AustrianLawLean.EKEG.Gesellschafter
open AustrianLawLean.EKEG.Sicherheiten (regress vonDerGesellschaft dritterWusste)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Meine zwei Geschwister und ich haben je 10 Prozent an einer GmbH. Wir leihen ihr gemeinsam Geld, obwohl sie zahlungsunfähig ist. Können wir es jederzeit zurückverlangen? **Antwort:** Nein, erst wenn die GmbH saniert ist (§§ 6, 14 EKEG).
    Einzeln hätte keiner von Ihnen genug Anteile. Bei nahen Angehörigen wird aber vermutet, dass sie sich abgesprochen haben, und dann zählen die 30 Prozent zusammen. Anders ist es nur, wenn feststeht, dass es keine Absprache gab, oder bei Krediten bis 60 Tage. -/
theorem frage_ekeg_geschwister :
    durchAbsprache true .offen true [10, 10, 10] 100 .nein = some .ja ∧ viertel 10 100 = some false ∧ durchAbsprache true .nein true [10, 10, 10] 100 .nein = some .nein ∧
    ersetztEigenkapital .kapitalgesellschaft .ja (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .ja ∧ ersetztEigenkapital .kapitalgesellschaft .ja (.geld 60) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .nein ∧
    EKEG.Eigenkapitalersatz.rueckforderbar true false none 1000000 = 0 ∧ EKEG.Eigenkapitalersatz.rueckforderbar true true none 1000000 = 1000000 := by
  decide

/-- **Frage:** Ich bin Mehrheitsgesellschafter und habe in der Krise für den Bankkredit meiner GmbH gebürgt. Jetzt musste ich zahlen. Bekomme ich das Geld von der GmbH zurück? **Antwort:** Nein, solange die GmbH nicht saniert ist (§ 15 EKEG).
    Gab es einen bestätigten Sanierungsplan, bekommen Sie auch danach höchstens die Quote. Von 100.000 Euro sind das bei 30 Prozent 30.000 Euro. -/
theorem frage_ekeg_buerge :
    regress true false none 100000 = 0 ∧ regress true true (some 300) 100000 = 30000 ∧ EKEG.Sicherheiten.ersetzendeSicherheit .kapitalgesellschaft .ja ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .ja := by
  decide

/-- **Frage:** Ich halte 40 Prozent an einer GmbH nur als Treuhänder für einen Freund und leihe ihr in der Krise Geld. Gelte ich als Gesellschafter? **Antwort:** Ja, außer Sie haben die Treuhand schriftlich im Kreditvertrag mit der GmbH offengelegt (§ 7 EKEG).
    Ihr Freund gilt in jedem Fall als Gesellschafter. Später nachreichen lässt sich die Offenlegung nicht, sie muss im Kreditvertrag stehen. -/
theorem frage_ekeg_treuhaender :
    giltAlsGesellschafter .treuhaender false = true ∧ giltAlsGesellschafter .treuhaender true = false ∧ giltAlsGesellschafter .treugeber true = true ∧ giltAlsGesellschafter .treugeber false = true := by
  decide

/-- **Frage:** Ich steige bei einer GmbH in der Krise ein, um sie zu retten, und gebe ihr dabei einen Kredit. Ist mein Geld gesperrt? **Antwort:** Nein, wenn es ein Sanierungskonzept gibt, das von Anfang an tauglich war, und der Kredit dazugehört (§ 13 EKEG).
    Fehlt so ein Konzept, ist der Kredit ab einem Viertel der Anteile gesperrt, bis die GmbH saniert ist. Waren Sie schon vorher mit einem Viertel beteiligt, ist der Schutz unsicher. -/
theorem frage_ekeg_einstieg (s : Sicht13) :
    sanierungsprivileg s false .ja .ja .ja .ja = .ja ∧ sanierungsprivileg s false .ja .ja .nein .ja = .nein ∧ sanierungsprivileg .wortlaut true .ja .ja .ja .ja ≠ sanierungsprivileg .materialien true .ja .ja .ja .ja ∧
    ersetztEigenkapital .kapitalgesellschaft (erfasst .nein true .nein) (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ .nein = .ja ∧ ersetztEigenkapital .kapitalgesellschaft (erfasst .nein true .nein) (.geld 730) false ⟨true, false, false, false⟩ ⟨false, false, false⟩ .ja = .nein := by
  cases s <;> decide

end AustrianLawLean.Fragen.Gesellschafterdarlehen
