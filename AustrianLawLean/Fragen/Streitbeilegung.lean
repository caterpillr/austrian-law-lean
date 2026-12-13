import AustrianLawLean.AStG.Informationspflicht
import AustrianLawLean.AStG.Verfahren

/-!
# Fragen: Schlichtung bei Streit mit einem Unternehmer (Alternative-Streitbeilegung-Gesetz)

Beispielfragen an die Module zum Alternative-Streitbeilegung-Gesetz (`AStG/Anwendungsbereich.lean`, `AStG/Verfahren.lean`,
`AStG/Informationspflicht.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Streitbeilegung

open AustrianLawLean.AStG

/-- **Frage:** Ich habe als Privatperson in Wien bei einem Online-Händler mit Sitz in Graz eine Waschmaschine gekauft und streite
    mit ihm über die Gewährleistung. Regelt das Alternative-Streitbeilegung-Gesetz die Schlichtung dafür, und wer ist zuständig,
    wenn keine Fachstelle (wie die Energie-Control oder die Telekom-Schlichtungsstelle) passt?
    **Antwort:** Ja. Verbraucher, in Österreich niedergelassener Unternehmer, Wohnsitz in Österreich und ein entgeltlicher Vertrag
    liegen vor (§ 1 Abs 1 AStG), und keine Ausnahme des Abs 2 greift (angenommen: Z 3 „nichtwirtschaftliche Dienstleistungen von
    allgemeinem Interesse“ ist nicht gegeben). Passt keine der Fachstellen, ist die Schlichtung für Verbrauchergeschäfte als
    Auffangstelle zuständig (§ 4 Abs 2). Beim Kauf einer Wohnung wäre das Gesetz nicht anwendbar (§ 1 Abs 2 Z 4). -/
theorem frage_schlichtung_online_kauf :
    Anwendungsbereich.pruefen Anwendungsbereich.beispielOnlineKauf = .anwendbar ∧
    Anwendungsbereich.zustaendige none = .verbrauchergeschaefte ∧
    Anwendungsbereich.pruefen { Anwendungsbereich.beispielOnlineKauf with kaufUnbeweglicheSache := true } =
      .ausgenommen .immobilienkauf := by decide

/-- **Frage:** Der Händler will an der Schlichtung nicht teilnehmen. Muss er?
    **Antwort:** Nein, grundsätzlich nicht: Die Teilnahme am Verfahren ist freiwillig, und die Parteien können es in jedem Stadium
    abbrechen (§ 12 Abs 2 AStG); für den Unternehmer gilt das aber nur, „sofern nicht vertraglich oder gesetzlich etwas anderes
    vorgesehen ist“ (§ 12 Abs 7). Ist er etwa durch eine Branchenvereinbarung zur Teilnahme verpflichtet, ist er nicht frei. Der
    Verbraucher ist nie verpflichtet. -/
theorem frage_teilnahme_pflicht :
    Verfahren.teilnahmeFrei .unternehmer false = true ∧ Verfahren.teilnahmeFrei .unternehmer true = false ∧
    Verfahren.teilnahmeFrei .verbraucher true = true := by decide

/-- **Frage:** Die Schlichtungsstelle hat meine vollständige Beschwerde am 4. Jänner 2027 erhalten. Bis wann muss sie mir das
    Ergebnis mitteilen?
    **Antwort:** Binnen 90 Tagen nach Eingang (§ 14 Abs 1 AStG); der Eingangstag zählt nicht mit (§ 902 Abs 1 ABGB), die Frist endet
    am 4. April 2027, einem Sonntag; ob sie sich auf den Montag verschiebt, sagt das Modell nicht. Eine Mitteilung am 5. April ist
    ohne Verlängerung verspätet; bei einer „hochkomplexen Streitigkeit“ kann die Stelle verlängern (Abs 2), eine Höchstdauer nennt
    das Gesetz nicht. -/
theorem frage_neunzig_tage :
    Verfahren.ergebnisfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 4, 4⟩ ∧
    Verfahren.ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ false .nein = .rechtzeitig ∧
    Verfahren.ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ false .nein = .verspaetet ∧
    Verfahren.ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ true .ja = .verlaengerungOhneGrenze := by decide +kernel

/-- **Frage:** Ich habe mich am 31. Jänner 2027 beim Händler beschwert und wende mich erst am 31. Jänner 2028 an die
    Schlichtungsstelle. Darf sie meine Beschwerde wegen Fristversäumnis ablehnen?
    **Antwort:** Nein, wenn ihre Verfahrensregeln überhaupt eine Frist vorsehen: Sie muss „zumindest“ ein Jahr ab dem Vorbringen beim
    Unternehmer betragen (§ 6 Abs 6 Z 4 AStG), und die Beschwerde kommt am letzten Tag des Jahres. Einen Tag später (1. Februar 2028)
    dürfte sie eine Frist von zwölf Monaten als versäumt behandeln, eine Frist von dreizehn Monaten nicht. -/
theorem frage_einreichfrist :
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ 12 = false ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 12 = true ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 13 = false := by decide +kernel

/-- **Frage:** Der Händler hat uns nach dem gescheiterten Streit nicht auf die zuständige Schlichtungsstelle hingewiesen und nicht
    gesagt, ob er teilnimmt. Verstößt er gegen das Gesetz?
    **Antwort:** Ja, wenn das Gesetz anwendbar ist: Ohne Einigung hat der Unternehmer den Verbraucher „auf Papier oder einem anderen
    dauerhaften Datenträger“ auf die zuständige AS-Stelle hinzuweisen und anzugeben, ob er teilnimmt (§ 19 Abs 3 AStG). Wer die
    Informationspflichten nicht oder nicht vollständig erfüllt, begeht eine Verwaltungsübertretung mit einer Geldstrafe bis zu
    750 Euro (§ 29); ob sie verhängt wird, hängt von Verschulden und Verfolgung ab, die das Modell nicht prüft. -/
theorem frage_hinweis_fehlt :
    Informationspflicht.verstossW Informationspflicht.beispielNichtEingebunden = .ja ∧
    Informationspflicht.geldstrafeZulaessig 75000 = true ∧ Informationspflicht.geldstrafeZulaessig 75001 = false := by decide

/-- **Frage:** Hemmt meine Beschwerde bei der Schlichtungsstelle die Verjährung meiner Ansprüche?
    **Antwort:** Offen, bis feststeht, dass das Verfahren „gehörig fortgesetzt“ wird: Das Einbringen der Beschwerde bei einer
    zuständigen AS-Stelle und die gehörige Fortsetzung hemmen Anfang und Fortlauf der Verjährung (§ 18 AStG). Bei einer unzuständigen
    Stelle hemmt § 18 nicht. Wie lange noch Verjährungszeit bleibt, rechnet das Modell nicht. -/
theorem frage_hemmung :
    Verfahren.hemmung true true .offen = .offen ∧ Verfahren.hemmung true true .ja = .ja ∧
    Verfahren.hemmung true false .ja = .nein := by decide

end AustrianLawLean.Fragen.Streitbeilegung
