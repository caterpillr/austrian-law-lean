import AustrianLawLean.EStG.WegzugBetrieb
import AustrianLawLean.EStG.WegzugFolgen

/-!
# Fragen: Wegzug ins Ausland

Beispielfragen an die Module von AP 88. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wegzug

/-! ## Wegzug mit Aktien, Bitcoin und Betrieb -/

open EStG.WegzugFolgen EStG.WegzugBetrieb in
/-- **Frage:** Ich ziehe nach Deutschland und habe Aktien und Bitcoin mit 80 000 Euro Wertzuwachs. Muss ich
    sofort Steuer zahlen?
    **Antwort:** Nein, wenn du es beantragst: Beim Wegzug in einen EU/EWR-Staat wird die Abgabenschuld auf
    Antrag nicht festgesetzt, bis du tatsächlich verkaufst (§ 27 Abs 6 Z 1 lit a EStG). Zieht du in die
    Schweiz oder nach Dubai, ist die Steuer (27,5 %, hier 22 000 Euro) sofort fällig. -/
theorem frage_sofort_zahlen :
    abgabenschuld true (.wegzug .euEwr) true = .nichtFestgesetzt ∧
      abgabenschuld true (.wegzug .drittstaat) true = .sofortFaellig ∧
      steuerAufBemessung 8000000 = 2200000 := by
  decide

open EStG.WegzugFolgen in
/-- **Frage:** Muss ich dem Finanzamt nach dem Wegzug etwas nachweisen, wenn die Steuer nicht festgesetzt wurde?
    **Antwort:** Ja, aber nur, wenn die Einkünfte aus dem Wegzug in einem Veranlagungsjahr über 100 000 Euro
    liegen: Dann ist jährlich nachzuweisen, dass noch nichts verkauft wurde, jeweils bis zum Ende des Folgejahres
    (§ 27 Abs 6 Z 1 lit f EStG; im Beispiel mit Nachweisjahr 2027 bis zum 31. Dezember 2028; maßgebend ist nach
    den Materialien das Jahr des Bescheids, der die Schuld nicht festsetzt, nicht das Wegzugsjahr). Bei genau 100 000 Euro nicht. -/
theorem frage_nachweis :
    nachweispflicht 10700000 = true ∧ nachweispflicht 10000000 = false ∧
      nachweisFrist 2027 = ⟨2028, 12, 31⟩ := by
  decide

open EStG.WegzugFolgen in
/-- **Frage:** Ich verkaufe meinen Bitcoin zwei Jahre nach dem Wegzug für 70 000 Euro, beim Wegzug war er
    100 000 Euro wert, gekauft habe ich ihn für 20 000 Euro. Wie viel Steuer wird festgesetzt?
    **Antwort:** 13 750 Euro: Die Wertminderung von 30 000 Euro nach dem Wegzug wird berücksichtigt, die
    Bemessung sinkt von 80 000 auf 50 000 Euro (§ 27a Abs 3 Z 2 lit b EStG), 27,5 % davon sind 13 750
    Euro. Verkaufst du unter den Kosten von 20 000 Euro, bleibt es bei null, einen Verlust gibt es daraus
    nicht. -/
theorem frage_verkauf_unter_wegzugswert :
    bemessungNachVeraeusserung 10000000 2000000 7000000 false = 5000000 ∧
      steuerAufBemessung 5000000 = 1375000 ∧
      bemessungNachVeraeusserung 10000000 2000000 1500000 false = 0 := by
  decide

open EStG.WegzugFolgen in
/-- **Frage:** Ich kehre nach drei Jahren nach Österreich zurück. Wird die Wegzugssteuer dann festgesetzt?
    **Antwort:** Nein, die Rückkehr gehört nicht zu den Ereignissen, die die Schuld festsetzen; das sind die
    Veräußerung, ein späterer Wegzug in einen Drittstaat und ein verletzter Nachweis (§ 27 Abs 6 Z 1 lit b
    und e EStG). Es bleiben die ursprünglichen Anschaffungskosten, höchstens der gemeine Wert bei der
    Rückkehr. -/
theorem frage_rueckkehr :
    loestFestsetzungAus .wiedereintritt = false ∧ loestFestsetzungAus .veraeusserung = true ∧
      akNachRueckkehr true 5000000 7000000 = 5000000 ∧ akNachRueckkehr true 5000000 3000000 = 3000000 := by
  decide

open EStG.WegzugBetrieb in
/-- **Frage:** Ich verlege mein Einzelunternehmen nach Deutschland. Kann ich die Steuer auf die stillen Reserven
    in Raten zahlen?
    **Antwort:** Ja, auf Antrag, weil Deutschland ein EU/EWR-Staat ist: für das Anlagevermögen in fünf, für
    das Umlaufvermögen in zwei Jahren (§ 6 Z 6 lit c bis e EStG). Bei Verlegung nach Dubai ist alles
    sofort fällig, und bleibt die Betriebsstätte in Österreich, gibt es im Modell keinen Anlass. -/
theorem frage_betrieb_raten :
    ratenMoeglich (.ueberfuehrt .euEwr) true = true ∧ ratenAnzahl true = 5 ∧ ratenAnzahl false = 2 ∧
      ratenMoeglich (.ueberfuehrt .drittstaat) true = false ∧ tatbestand .bleibtImInland = false := by
  decide

end AustrianLawLean.Fragen.Wegzug
