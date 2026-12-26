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
/-- **Frage:** Ich bin im Dezember 1960 geboren, seit 1. Jänner 1989 bei den Österreichischen Bundesbahnen und gehe am
    1. Jänner 2026 mit 65 in den Ruhestand. Beträgt das Ausmaß meines Ruhegenusses 75,54 Prozent?
    **Antwort:** Ja. Die 15 Jahre vor 2004 zählen ab dem elften mit 1,7 Prozent (§ 64 Abs 1), die 22 Jahre seit 2004 mit
    1,229 Prozent (§ 8 Abs 1). Ausbezahlt wird davon nur ein Teil nach diesem Gesetz, siehe die nächste Frage. -/
theorem frage_ausmass : ruhegenuss ⟨2026, 1, 1⟩ ⟨1960, 12, 10⟩ false ⟨180, 264⟩ = .prozent 75540 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin im Dezember 1960 geboren, war seit 1989 und auch am 31. Dezember 2004 im Dienst. Bekomme ich den
    Ruhebezug nach dem Bundesbahn-Pensionsgesetz in voller Höhe?
    **Antwort:** Nein. Nach § 66 Abs 2 gebührt er nur zu dem Prozentsatz, der sich aus der Dienstzeit bis Ende 2004
    ergibt, hier 49,73 Prozent. Für den Rest auf 100 Prozent gibt es eine Pension nach dem Allgemeinen Pensionsgesetz, APG (§ 66 Abs 3). -/
theorem frage_parallelrechnung :
    anteil66 ⟨2026, 1, 1⟩ ⟨1960, 12, 10⟩ true 180 12 = .prozent 49730 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin im November 1961 geboren, seit 1. Jänner 1989 im Dienst und gehe am 1. Dezember 2026 in den
    Ruhestand. Kann man mein Ausmaß auf zwei Kommastellen angeben?
    **Antwort:** Offen. Seit 2004 sind es 22 Jahre und 11 Monate. Rechnet man volle Jahre (§ 6 Abs 2), sind es
    76,77 Prozent; rechnet man die elf Monate mit dem Monatssatz des § 8 Abs 1, sind es 76,66 Prozent. -/
theorem frage_angebrochenes_jahr :
    ruhegenuss ⟨2026, 12, 1⟩ ⟨1961, 11, 10⟩ false ⟨180, 275⟩ = .offen 76660 76770 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin 1962 geboren und habe 23 Jahre vor 2004 und 22 Jahre danach. Ist der Höchstsatz von 83 Prozent erreicht?
    **Antwort:** Ja. § 8 Abs 2 deckelt bei 83 Prozent, und die 45 Jahre ergäben mehr. -/
theorem frage_hoechstsatz : ruhegenuss ⟨2026, 9, 1⟩ ⟨1962, 5, 5⟩ false ⟨276, 264⟩ = .prozent 83000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin 1964 geboren und werde wegen Dienstunfähigkeit (nicht durch Krankheit oder Dienstunfall nach § 3a
    Abs 3 oder 4) in den Ruhestand versetzt, 43 Monate vor dem
    frühesten Zeitpunkt nach § 2 Abs 1 Z 1 oder 3. Wird mein Ruhebezug um mehr als 15 Prozent gekürzt?
    **Antwort:** Nein. 0,35 Prozent je Monat ergäben 15,05 Prozent, § 5 Abs 2 deckelt bei 15 Prozent. -/
theorem frage_43_monate :
    kuerzung ⟨2026, 9, 1⟩ ⟨1964, 5, 5⟩ .allgemein 43 = .prozent 15000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin im Mai 1964 geboren, habe zwei Kinder und gehe am 1. November 2026 nach § 2b vorzeitig auf Antrag; Zeiten der
    Kindererziehung verkürzen die nötige Dienstzeit (§ 2b Abs 3). Bis zum frühesten Zeitpunkt nach § 2 fehlen 29 Monate.
    Wird mehr als 15 Prozent gekürzt?
    **Antwort:** Offen. § 5 Abs 3 nennt für § 2b nur 0,525 Prozent je Monat (hier 15,225 Prozent). Ob der Deckel des
    § 5 Abs 2 mitgilt, sagt der Text nicht. -/
theorem frage_vorzeitig_29_monate :
    kuerzung ⟨2026, 11, 1⟩ ⟨1964, 5, 5⟩ .vorzeitig 29 = .offen := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich wurde 1976 geboren. Richtet sich meine Pensionshöhe unmittelbar nach § 8 BB-PG?
    **Antwort:** Nein. Nach § 1 Abs 12 gelten für nach dem 31. Dezember 1975 Geborene ASVG und APG. Mittelbar wirkt § 8
    aber über die Kontoerstgutschrift, die Startgutschrift am Pensionskonto, zum 1. Jänner 2014 (§ 72 Abs 2); das Modell rechnet sie nicht. -/
theorem frage_jahrgang_1976 :
    apgJahrgang ⟨1976, 3, 1⟩ = true ∧ ruhegenuss ⟨2026, 9, 1⟩ ⟨1976, 3, 1⟩ false ⟨0, 270⟩ = .nichtGeregelt := by decide

end AustrianLawLean.Fragen.BundesbahnPensionen
