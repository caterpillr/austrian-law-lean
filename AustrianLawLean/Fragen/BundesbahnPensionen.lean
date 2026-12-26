import AustrianLawLean.BBPG.Ruhegenuss

/-!
# Fragen: Ruhegenuss der Bundesbahnbeamten

Beispielfragen an das Modul `AustrianLawLean.BBPG.Ruhegenuss`. Sie gelten für Beamte im Sinne des § 1 Abs 1 BB-PG, ohne
zugerechnete Zeiten (§ 9), ohne angerechnete Vordienstzeiten (§ 6 Abs 1 lit b), ohne Fall des § 10 und ohne Dienstunfähigkeit oder Dienstunfall nach § 3a Abs 3 oder 4. Die Prozentsätze sind das
Ausmaß, nicht der Betrag in Euro; Vergleichsberechnungen (§§ 53b bis 53d, § 64 Abs 2 und 3) können den Betrag erhöhen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BundesbahnPensionen

open AustrianLawLean.BBPG.Ruhegenuss

/-! ## Ruhegenuss der Bundesbahnbeamten -/

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamter in Österreich, im Dezember 1960 geboren, seit Jänner 1989 im Dienst und gehen am
    1. Jänner 2026 in den Ruhestand. Beträgt das Ausmaß Ihres Ruhegenusses 75,54 Prozent?
    **Antwort:** Ja. In Österreich zählen Ihre Jahre vor 2004 ab dem elften mit 1,7 Prozent, die späteren mit 1,229 Prozent. Von
    diesem Ruhebezug wird Ihnen nach der Parallelrechnung aber nur ein Teil ausbezahlt. -/
theorem frage_ausmass : ruhegenuss ⟨2026, 1, 1⟩ ⟨1960, 12, 10⟩ false ⟨180, 264⟩ = .prozent 75540 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamtin in Österreich, im Dezember 1960 geboren und waren seit 1989 und auch Ende 2004 im Dienst.
    Bekommen Sie den Ruhebezug nach dem Bundesbahn-Pensionsgesetz in voller Höhe?
    **Antwort:** Nein. In Österreich gebührt er nur zu dem Prozentsatz, der sich aus Ihrer Dienstzeit bis Ende 2004 ergibt, hier
    49,73 Prozent. Für den Rest gibt es eine Pension nach dem Allgemeinen Pensionsgesetz. -/
theorem frage_parallelrechnung :
    anteil66 ⟨2026, 1, 1⟩ ⟨1960, 12, 10⟩ true 180 12 = .prozent 49730 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamter in Österreich, im November 1961 geboren, seit Jänner 1989 im Dienst und gehen am
    1. Dezember 2026 in den Ruhestand. Steht Ihr Ruhegenuss auf zwei Kommastellen eindeutig fest?
    **Antwort:** Nein. In Österreich ist nicht geklärt, wie die elf Monate seit 2004 zählen, die über volle Jahre hinausgehen. Je
    nach Rechenweise sind es 76,66 oder 76,77 Prozent. -/
theorem frage_angebrochenes_jahr :
    ruhegenuss ⟨2026, 12, 1⟩ ⟨1961, 11, 10⟩ false ⟨180, 275⟩ = .offen 76660 76770 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamtin in Österreich, 1962 geboren, mit 23 Dienstjahren vor 2004 und 22 danach. Ist beim
    Ruhegenuss der Höchstsatz erreicht?
    **Antwort:** Ja. In Österreich ist der Ruhegenuss für Bundesbahnbeamte bei 83 Prozent gedeckelt, und Ihre 45 Jahre ergäben
    mehr. -/
theorem frage_hoechstsatz : ruhegenuss ⟨2026, 9, 1⟩ ⟨1962, 5, 5⟩ false ⟨276, 264⟩ = .prozent 83000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamter in Österreich, 1964 geboren, und werden wegen Dienstunfähigkeit 43 Monate vor dem
    frühesten regulären Zeitpunkt in den Ruhestand versetzt. Wird Ihr Ruhebezug um mehr als 15 Prozent gekürzt?
    **Antwort:** Nein. In Österreich ist diese Kürzung bei 15 Prozent gedeckelt, obwohl die Monate rechnerisch 15,05 Prozent
    ergäben. -/
theorem frage_43_monate :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .allgemein 43 = .prozent 15000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamtin in Österreich, im Mai 1964 geboren, und gehen am 1. November 2026 auf Antrag vorzeitig in
    den Ruhestand, 29 Monate vor dem frühesten regulären Zeitpunkt. Wird Ihr Ruhebezug um mehr als 15 Prozent gekürzt?
    **Antwort:** Offen. In Österreich beträgt die Kürzung hier 0,525 Prozent je Monat, zusammen 15,225 Prozent. Ob die Obergrenze
    von 15 Prozent auch in diesem Fall gilt, sagt das Gesetz nicht. -/
theorem frage_vorzeitig_29_monate :
    kuerzung ⟨2026, 11, 1⟩ ⟨1964, 5, 5⟩ .vorzeitig 29 = .offen := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Sie sind Bundesbahnbeamter in Österreich und 1976 geboren. Richtet sich die Höhe Ihrer Pension direkt nach dem
    Ruhegenuss-Prozentsatz des Bundesbahn-Pensionsgesetzes?
    **Antwort:** Nein. In Österreich gelten für nach 1975 Geborene das ASVG und das Allgemeine Pensionsgesetz. Frühere
    Dienstzeiten wirken nur über eine Gutschrift auf dem Pensionskonto. -/
theorem frage_jahrgang_1976 :
    apgJahrgang ⟨1976, 3, 1⟩ = true ∧ ruhegenuss ⟨2026, 9, 1⟩ ⟨1976, 3, 1⟩ false ⟨0, 270⟩ = .nichtGeregelt := by decide

end AustrianLawLean.Fragen.BundesbahnPensionen
