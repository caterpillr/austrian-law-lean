import AustrianLawLean.KartG.Schadenersatz
import AustrianLawLean.KartG.Schadensueberwaelzung
import AustrianLawLean.KartG.SchadenVergleichVerjaehrung
import AustrianLawLean.KartG.SchadenBeweismittel
import AustrianLawLean.KartG.Gerichtsverfahren
import AustrianLawLean.KartG.Gerichtsgebuehren

/-!
# Fragen: Schadenersatz nach einem Kartell und Verfahren vor dem Kartellgericht

Beispielfragen zu §§ 37a bis 57 KartG (Schadenersatz, Verjährung, Beweismittel, Akteneinsicht, Rekurs, Kosten). Die Antworten gelten im Modell (siehe Dateikopf der Module). Alle Beträge, Daten und Unternehmen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kartellschaden

/-! ## Schadenersatz -/

open KartG.Schadenersatz KartG.Schadensueberwaelzung ZPO.UebergangRegel in
/-- **Frage:** Hersteller haben ihre Preise abgesprochen. Sie haben die Ware 2024 nicht bei ihnen, sondern bei einem Händler gekauft. Können Sie trotzdem Schadenersatz verlangen?
    **Antwort:** Ja, wenn der Händler den überhöhten Preis an Sie weitergegeben hat. Das wird vermutet, wenn Sie das Kartell, den überhöhten Preis für den Händler und Ihren Kauf nachweisen. Die Vermutung fällt weg, wenn die Hersteller das Gegenteil glaubhaft machen. Sie können jeden gewöhnlichen Beteiligten für den ganzen Schaden in Anspruch nehmen; für Kronzeugen und manche kleinere Unternehmen gelten Ausnahmen. (§ 37c Abs 1, § 37e, § 37f Abs 2 und 3 KartG) -/
theorem frage_kartell_beim_haendler_gekauft :
    haftet .kartell .ja .ja = .besteht ∧ haftet .kartell .ja .nein = .nichtGeregelt ∧ weitergabeAnzunehmen (kt 2024 5 6) .nein .ja .ja .ja .nein = some .ja ∧ weitergabeAnzunehmen (kt 2024 5 6) .nein .ja .ja .ja .ja = some .nein ∧
    Rolle.gewoehnlich.haftetVoll (kt 2024 5 6) .ja .nein = some .besteht ∧ (Rolle.kronzeuge .ja .nein).haftetVoll (kt 2024 5 6) .ja .nein = some .ausgeschlossen ∧ (Rolle.kmu .ja).haftetVoll (kt 2024 5 6) .ja .nein = some .ausgeschlossen := by
  decide

open KartG.Schadenersatz ZPO.UebergangRegel in
/-- **Frage:** Ihr Lieferant hat sich mit seinen Konkurrenten über Preise abgesprochen. Müssen Sie beweisen, dass Ihnen dadurch 2024 ein Schaden entstanden ist?
    **Antwort:** Zum Teil. Dass ein Schaden entstanden ist, wird bei einem Kartell zwischen Wettbewerbern vermutet, bis das Gegenteil bewiesen ist. Wie hoch er ist, sagt die Vermutung nicht. Hat nur ein Hersteller mit seinem Händler etwas abgesprochen, gilt sie nicht. (§ 37c Abs 2 KartG) -/
theorem frage_kartell_schaden_beweisen :
    schadenVermutet (kt 2024 5 6) .ja .ja .nein = some .besteht ∧ schadenVermutet (kt 2024 5 6) .ja .ja .ja = some .nichtGeregelt ∧ schadenVermutet (kt 2024 5 6) .ja .nein .nein = some .nichtGeregelt := by
  decide

open KartG.SchadenVergleichVerjaehrung ZPO.UebergangRegel Grundlagen.Fristende in
/-- **Frage:** Sie haben am 4. Mai 2020 wegen eines Kartells zu viel gezahlt. Das Kartell endete am 30. September 2022, am 10. Februar 2023 haben Sie alles darüber erfahren. Können Sie noch im Jahr 2028 klagen?
    **Antwort:** Ja, sicher bis 10. Februar 2028. Sie haben fünf Jahre ab dem Tag, an dem Sie alles wussten. Lief dazwischen ein Verfahren der Wettbewerbsbehörde bis 26. Mai 2027, können Sie jedenfalls bis 26. Mai 2028 klagen. Ob danach noch Zeit bleibt, ist nicht geklärt. (§ 37h KartG) -/
theorem frage_kartell_verjaehrung :
    let f : Fall := ⟨kt 2020 5 4, some (kt 2023 2 10), some (kt 2022 9 30), false, []⟩
    let v : Fall := { f with hemmungen := [⟨.behoerdenverfahren, kt 2024 6 3, some (kt 2027 5 26)⟩] }
    f.rechtzeitig (argKalender .nein) (kt 2028 2 10) = .ja ∧ f.rechtzeitig (argKalender .nein) (kt 2028 2 11) = .nein ∧ v.rechtzeitig (argKalender .nein) (kt 2028 5 26) = .ja ∧ v.rechtzeitig (argKalender .nein) (kt 2028 5 29) = .offen := by
  decide +kernel

open KartG.SchadenVergleichVerjaehrung ZPO.UebergangRegel in
/-- **Frage:** Im Mai 2024 haben Sie wegen eines Kartells 20.000 Euro Schaden erlitten. Ein Beteiligter, der die Hälfte zu verantworten hat, bietet Ihnen 8.000 Euro als Vergleich. Können Sie die übrigen 12.000 Euro von den anderen verlangen?
    **Antwort:** Nein, nur 10.000 Euro. Nach dem Vergleich zählt nicht, wie viel er zahlt, sondern wie viel er zu verantworten hat. Zahlen die anderen nicht, muss er bis zu diesen 10.000 Euro einspringen, außer der Vergleich schließt das aus. (§ 37g Abs 1 und 2 KartG) -/
theorem frage_kartell_vergleich :
    restanspruchCent (kt 2024 5 6) 2000000 50 = some 1000000 ∧ ausfallCent (kt 2024 5 6) 1000000 1000000 false = some 1000000 ∧ ausfallCent (kt 2024 5 6) 1000000 0 false = some 0 ∧ ausfallCent (kt 2024 5 6) 1000000 1000000 true = some 0 := by
  decide

/-! ## Beweise und Akteneinsicht -/

open KartG.SchadenBeweismittel ZPO.UebergangRegel in
/-- **Frage:** Sie klagen ein Mitglied eines Kartells auf Schadenersatz und kennen seine internen Preislisten nicht. Können Sie sie bekommen?
    **Antwort:** Ja, wenn das Gericht es ihm aufträgt. Dafür brauchen Sie einen begründeten Antrag, der die Unterlagen möglichst genau bezeichnet, und die Offenlegung muss verhältnismäßig sein. Bevor Sie geklagt haben, geht das nicht. Eine Kronzeugenerklärung bekommen Sie auf keinen Fall. (§ 37j Abs 2 und 3, § 37k Abs 4 KartG) -/
theorem frage_kartell_preislisten :
    preislisten.offenlegung (kt 2026 3 2) = some .besteht ∧ { preislisten with abgegrenzt := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ { preislisten with verhaeltnismaessig := .nein }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧
    { preislisten with ersatzprozess := false }.offenlegung (kt 2026 3 2) = some .ausgeschlossen ∧ Unterlage.kronzeugenerklaerung.frei .ja = .nein := by
  decide

open KartG.Gerichtsverfahren ZPO.UebergangRegel in
/-- **Frage:** Das Kartellgericht hat gegen Ihren Lieferanten eine Geldbuße verhängt. Sie waren nicht Partei. Dürfen Sie in den Akt sehen, um Ihre Klage vorzubereiten?
    **Antwort:** Zum Teil. Sie bekommen Einsicht, wenn alle Parteien zustimmen, ohne Zustimmung nur, wenn Sie darlegen, dass Sie sonst praktisch keinen Ersatz bekämen, und Ihre Interessen überwiegen. Daran scheiterten Geschädigte in mehreren Entscheidungen, weil ihnen die veröffentlichte Entscheidung für eine Klage reichte. Kronzeugenerklärungen sehen Sie auch mit Zustimmung nicht. (§ 39 Abs 2 KartG, OGH 16 Ok 1/24v) -/
theorem frage_kartellakt_einsehen :
    akteneinsicht (.aussenstehend false .ja .nein .ja) false (kt 2026 3 2) = .ausgeschlossen ∧ akteneinsicht (.aussenstehend true .ja .nein .ja) false (kt 2026 3 2) = .besteht ∧ akteneinsicht (.aussenstehend false .ja .ja .ja) false (kt 2026 3 2) = .besteht ∧
    akteneinsicht (.aussenstehend false .ja .ja .nein) false (kt 2026 3 2) = .ausgeschlossen ∧ akteneinsicht (.aussenstehend true .ja .ja .ja) true (kt 2026 3 2) = .ausgeschlossen := by
  decide

/-! ## Verfahren vor dem Kartellgericht -/

open KartG.Gerichtsverfahren KartG.Gerichtsgebuehren ZPO.UebergangRegel in
/-- **Frage:** Sie beantragen beim Kartellgericht, dass ein Konkurrent den Missbrauch seiner Marktmacht abstellt, und verlieren. Müssen Sie seinen Anwalt bezahlen?
    **Antwort:** Nein, außer Sie haben das Verfahren mutwillig geführt. Sie zahlen aber die Gerichtsgebühr von höchstens 34.000 Euro; bei einem Teilerfolg nur einen Teil. Auch die Kosten des Gerichts, zum Beispiel für Sachverständige, treffen den Verlierer. (§§ 41, 50, 52 und 55 KartG) -/
theorem frage_kartellgericht_kosten :
    vertretungskosten .abstellung .nein = .ausgeschlossen ∧ vertretungskosten .abstellung .ja = .besteht ∧ Verfahren.verstoss.hoechstgebuehrCent (kt 2026 3 2) = some 3400000 ∧
    Verfahren.verstoss.zahlung (.gebuehr (kt 2026 3 2) 1) 1200000 0 1 false = some ⟨0, 1200000, 0⟩ ∧ Verfahren.verstoss.zahlung (.gebuehr (kt 2026 3 2) 1) 1200000 1 2 false = some ⟨0, 600000, 600000⟩ ∧ Verfahren.verstoss.zahlung .barauslagen 5000000 0 1 false = some ⟨0, 5000000, 0⟩ := by
  decide

open KartG.Gerichtsverfahren ZPO.UebergangRegel Grundlagen.Fristende in
/-- **Frage:** Das Kartellgericht hat Ihren Antrag auf eine einstweilige Verfügung abgewiesen und Ihnen den Beschluss am 7. September 2026 zugestellt. Haben Sie vier Wochen Zeit für den Rekurs?
    **Antwort:** Nein, nur 14 Tage, also bis 21. September 2026. Vier Wochen gelten für den Rekurs gegen eine Endentscheidung. (§ 49 Abs 2 KartG) -/
theorem frage_kartellgericht_rekurs :
    Beschluss.verfuegungAbgelehnt.rechtzeitig (argKalender .nein) (kt 2026 6 1) (kt 2026 9 1) (kt 2026 9 7) (kt 2026 9 21) = .ja ∧ Beschluss.verfuegungAbgelehnt.rechtzeitig (argKalender .nein) (kt 2026 6 1) (kt 2026 9 1) (kt 2026 9 7) (kt 2026 9 22) = .nein ∧
    Beschluss.endentscheidung.rechtzeitig (argKalender .nein) (kt 2026 6 1) (kt 2026 9 1) (kt 2026 9 7) (kt 2026 10 5) = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Kartellschaden
