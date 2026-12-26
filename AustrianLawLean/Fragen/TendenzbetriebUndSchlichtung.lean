import AustrianLawLean.ArbVG.Tendenzbetriebe132
import AustrianLawLean.ArbVG.Sonderbetriebe133
import AustrianLawLean.ArbVG.Einigungsamt141
import AustrianLawLean.ArbVG.Schlichtungsstelle144
import AustrianLawLean.ArbVG.Strafbestimmungen160
import AustrianLawLean.ArbVG.EuropaGeltung171

/-!
# Fragen: Tendenzbetrieb, Theater und Schlichtungsstelle

Beispielfragen zur Betriebsverfassung. Die Antworten gelten im Modell (siehe die importierten Module) und für die am 26. Dezember 2026 geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TendenzbetriebUndSchlichtung

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG
open AustrianLawLean.AVG.Fristen (kalender2026)

/-- **Frage:** Ich arbeite in einem privaten Forschungsinstitut. Sitzt unser Betriebsrat im Aufsichtsrat mit?
    **Antwort:** Nein, wenn die Arbeit unmittelbar der Forschung dient. Dann sind die §§ 110 bis 112 nicht anzuwenden (§ 132 Abs 1 ArbVG). Die übrigen Rechte,
    etwa beim Kündigungsschutz, bleiben. -/
theorem frage_forschungsinstitut_aufsichtsrat :
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p110 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p111 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p112 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .uebrige = .gilt := by
  decide

/-- **Frage:** Unser Verein versorgt Menschen, weil ihn das Land gesetzlich damit beauftragt hat. Ist er deshalb ein karitativer Tendenzbetrieb?
    **Antwort:** Nein. Wer eine gesetzliche Pflicht erfüllt, verfolgt nach dem OGH keinen karitativen Zweck im Sinn des § 132. Die Rechte des Betriebsrates gelten
    dann auch dort, wo ein karitativer Betrieb sie ausschließen würde. -/
theorem frage_auftrag_des_landes :
    Tendenzbetriebe132.anwendung
      { Tendenzbetriebe132.beispielBetrieb with zweck := some .karitativ, unmittelbar := ja, gesetzlichVerpflichtet := true }
      Tendenzbetriebe132.beispielSache .p110 = .gilt ∧
    Tendenzbetriebe132.anwendung { Tendenzbetriebe132.beispielBetrieb with zweck := some .karitativ, unmittelbar := ja }
      Tendenzbetriebe132.beispielSache .p110 = .giltNicht := by
  decide

/-- **Frage:** Ich arbeite bei einer Zeitung. Muss die Geschäftsführung den Betriebsrat informieren, wenn sie neue Arbeitsmethoden einführt?
    **Antwort:** Ja. Für neue Arbeitsmethoden gilt § 109 im Medienbetrieb jedenfalls (§ 132 Abs 2 ArbVG). Bei einer Verlegung kann die Information
    dagegen ausgeschlossen sein, wenn sie die politische Richtung der Zeitung beeinflusst. -/
theorem frage_zeitung_neue_methoden :
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielZeitung
      { Tendenzbetriebe132.beispielSache with aenderung := some .neueArbeitsmethoden } .p109 = .gilt ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielZeitung
      { Tendenzbetriebe132.beispielSache with aenderung := some .verlegung } .p109 = .giltNicht := by
  decide

/-- **Frage:** Mein Bühnenvertrag wird nicht verlängert. Der Betriebsrat erfuhr davon am 2. März 2026, das Schreiben ging am 9. März weg, der Betriebsrat hat
    sich noch nicht geäußert. Ist die Nichtverlängerung wirksam?
    **Antwort:** Nein. Vor Ablauf der Woche zur Stellungnahme ist sie rechtsunwirksam, und der 9. März zählt noch zur Frist (§ 133 Abs 4 ArbVG). Ein Schreiben vom
    10. März wäre wegen dieser Frist nicht unwirksam. -/
theorem frage_buehnenvertrag :
    Sonderbetriebe133.arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, false⟩ = nein ∧
    Sonderbetriebe133.arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 10⟩, false⟩ = ja := by
  decide +kernel

/-- **Frage:** Wir einigen uns seit zwei Wochen nicht auf den Vorsitzenden der Schlichtungsstelle. Muss jemand von uns beim Gericht einen Antrag stellen?
    **Antwort:** Ja. Ohne Einigung bestellt der Präsident des Gerichtshofes den Vorsitzenden nur auf Antrag eines der Streitteile (§ 144 Abs 2 ArbVG). -/
theorem frage_vorsitz_schlichtungsstelle :
    Schlichtungsstelle144.arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none false = .antragNoetig ∧
    Schlichtungsstelle144.arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none true = .durchPraesidentAufAntrag := by
  decide +kernel

/-- **Frage:** Kann das Bundeseinigungsamt unseren Streit über den Kollektivvertrag durch einen Schiedsspruch entscheiden, obwohl wir dem vorher nicht schriftlich
    zugestimmt haben?
    **Antwort:** Nein. Einen Schiedsspruch gibt es nur, wenn sich beide Streitteile vorher schriftlich unterwerfen (§ 155 ArbVG). -/
theorem frage_schiedsspruch :
    Einigungsamt141.arbvgSchiedsspruchZulaessig 0 = false ∧ Einigungsamt141.arbvgSchiedsspruchZulaessig 1 = false ∧
    Einigungsamt141.arbvgSchiedsspruchZulaessig 2 = true := by
  decide

/-- **Frage:** Die Geschäftsführung hat den Betriebsrat bei einer Einstellung übergangen (§ 99 Abs 4), und er weiß seit 2. März 2026, wer es war. Kann er am
    4. Mai noch einen Strafantrag stellen?
    **Antwort:** Nein. Der Antrag ist binnen sechs Wochen ab Kenntnis von Übertretung und Täter zu stellen (§ 160 Abs 2 ArbVG), hier also bis 13. April. -/
theorem frage_strafantrag_verspaetet :
    Strafbestimmungen160.arbvgStrafantragFristEnde kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩⟩ = ⟨2026, 4, 13⟩ ∧
    Strafbestimmungen160.arbvgVerfolgbar kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩⟩ .p99Abs3bis5 .betriebsrat (some ⟨2026, 5, 4⟩) = false := by
  decide +kernel

/-- **Frage:** Unsere Zentrale ist in Österreich, wir haben 900 Leute hier und 150 in Italien. Gilt für uns das Recht des Europäischen Betriebsrates?
    **Antwort:** Ja, wenn das Unternehmen unter den II. Teil des ArbVG fällt. Zusammen sind es mindestens 1 000 Arbeitnehmer, und in zwei Mitgliedstaaten sind es je
    mindestens 150 (§ 171 Abs 1 ArbVG). -/
theorem frage_europaeischer_betriebsrat :
    EuropaGeltung171.arbvgUnternehmenSchwellen [900, 150] = true ∧
    EuropaGeltung171.arbvgGeltung ja ja (EuropaGeltung171.arbvgUnternehmenSchwellen [900, 150]) = ja ∧
    EuropaGeltung171.arbvgUnternehmenSchwellen [900, 149] = false := by
  decide +kernel

end AustrianLawLean.Fragen.TendenzbetriebUndSchlichtung
