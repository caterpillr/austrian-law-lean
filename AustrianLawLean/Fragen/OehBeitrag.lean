import AustrianLawLean.HSG.Beitrag

/-!
# Fragen: ÖH-Beitrag und seine jährliche Anpassung

Beispielfragen zu `AustrianLawLean.HSG.Beitrag` (§ 38 Abs 3 HSG 2014). Die Antworten gelten im Modell (siehe Dateikopf des
Moduls, insbesondere die Lesarten zur Anpassung und die Indexwerte von Statistik Austria). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.OehBeitrag

/-! ## ÖH-Beitrag -/

open HSG.Beitrag in
/-- **Frage:** Der ÖH-Beitrag beträgt ab dem Wintersemester 2026/27 26,20 Euro. Ergibt sich dieser Betrag aus
    18 Euro mal der Veränderung des Verbraucherpreisindex 2010 von Juni 2014 (110,1) bis Juni 2025 (153,5),
    aufgerundet auf halbe Euro, zuzüglich der 70 Cent für die Versicherung?
    **Antwort:** Ja, unter zwei Annahmen des Modells: Gerechnet wird in der Lesart „vom Ausgangswert“ (§ 38 Abs 3
    HSG 2014), und die 70 Cent kommen zum Betrag nach Abs 3 hinzu (so die Seite der ÖH-Bundesvertretung; § 38 nennt
    sie nicht ausdrücklich). 18 Euro mal 153,5 durch 110,1 sind rund 25,10 Euro, aufgerundet 25,50 Euro; mit 70 Cent
    26,20 Euro. Wären die ganzen 26,20 Euro der Betrag nach Abs 3, passte keine der beiden Lesarten. -/
theorem frage_beitrag_2026 :
    beitragAusgangswert 2026 = some 2550 ∧
    veroeffentlicht 2026 = (beitragAusgangswert 2026).map (· + versicherungCent) := by
  decide

open HSG.Beitrag in
/-- **Frage:** Wenn man den Beitrag jedes Jahr vom aufgerundeten Vorjahresbetrag aus weiterrechnet, statt
    immer vom Ausgangswert Juni 2014 aus, kommt dann für 2026/27 mehr heraus?
    **Antwort:** Ja, 28,00 statt 25,50 Euro (ohne Versicherung). Weil jedes Jahr aufgerundet wird, ergibt
    die Kettenrechnung für jede Reihe von Indexwerten nie weniger als die Rechnung vom Ausgangswert
    (`kette_nie_unter_ausgangswert`). -/
theorem frage_kette_mehr :
    beitragKette 2026 = some 2800 ∧ beitragAusgangswert 2026 = some 2550 := by
  decide

open HSG.Beitrag in
/-- **Frage:** Ergibt die Rechnung 24,00 Euro genau, wird dann trotzdem auf 24,50 Euro aufgerundet?
    **Antwort:** Nein. Aufgerundet wird nur, was über einem Vielfachen von 50 Cent liegt: 24,00 Euro
    bleiben 24,00, schon ein Tausendstel Cent darüber ergibt 24,50 Euro (§ 38 Abs 3 Satz 3 HSG 2014). -/
theorem frage_aufrunden :
    aufHalbeEuro 2400000 1000 = 2400 ∧ aufHalbeEuro 2400001 1000 = 2450 := by
  decide

open HSG.Beitrag in
/-- **Frage:** Kann der ÖH-Beitrag nach der Rechnung vom Ausgangswert sinken, obwohl der Verbraucherpreisindex
    für Juni gestiegen ist?
    **Antwort:** Nein. Ein höherer Index ergibt nie einen niedrigeren Beitrag (`ausgangswert_monoton`); von
    148,6 (Juni 2024) auf 153,5 (Juni 2025) steigt er von 24,50 auf 25,50 Euro. -/
theorem frage_nie_sinken (v w : Nat) (h : v ≤ w) :
    ausgangswertLesart vpiJuni2014 v ≤ ausgangswertLesart vpiJuni2014 w ∧
    beitragAusgangswert 2025 = some 2450 ∧ beitragAusgangswert 2026 = some 2550 := by
  exact ⟨ausgangswert_monoton _ _ _ (by decide) h, by decide, by decide⟩

end AustrianLawLean.Fragen.OehBeitrag
