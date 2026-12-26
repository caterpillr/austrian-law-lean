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
    **Antwort:** Nein, wenn die Arbeit in Österreich unmittelbar der Forschung dient. Auch bei Auskünften und Beratungen über die Wirtschaftslage hat Ihr
    Betriebsrat weniger Rechte, soweit es um den Forschungszweck geht. Andere Rechte, etwa bei Kündigungen, bleiben. -/
theorem frage_forschungsinstitut_aufsichtsrat :
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p110 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p111 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p112 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .p108 = .giltNicht ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielForschung Tendenzbetriebe132.beispielSache .uebrige = .gilt := by
  decide

/-- **Frage:** Unser Verein versorgt Menschen, weil ihn das Land gesetzlich damit beauftragt hat. Gilt er deshalb als karitativer Betrieb mit weniger Mitsprache?
    **Antwort:** Nein. Wer nur eine gesetzliche Pflicht erfüllt, handelt nach der Rechtsprechung in Österreich nicht karitativ. Deshalb gilt die Mitsprache Ihres
    Betriebsrates auch dort, wo ein karitativer Betrieb sie ausschließen dürfte. Für Betriebe einer anerkannten Kirche kann trotzdem anderes gelten. -/
theorem frage_auftrag_des_landes :
    Tendenzbetriebe132.anwendung
      { Tendenzbetriebe132.beispielBetrieb with zweck := some .karitativ, unmittelbar := ja, gesetzlichVerpflichtet := true }
      Tendenzbetriebe132.beispielSache .p110 = .gilt ∧
    Tendenzbetriebe132.anwendung { Tendenzbetriebe132.beispielBetrieb with zweck := some .karitativ, unmittelbar := ja }
      Tendenzbetriebe132.beispielSache .p110 = .giltNicht ∧
    Tendenzbetriebe132.anwendung { Tendenzbetriebe132.beispielPfarre with zweck := some .karitativ, gesetzlichVerpflichtet := true }
      Tendenzbetriebe132.beispielSache .uebrige = .giltNicht := by
  decide

/-- **Frage:** Ich arbeite bei einer Zeitung. Muss die Geschäftsführung den Betriebsrat informieren, wenn sie neue Arbeitsmethoden einführt?
    **Antwort:** Ja. Bei neuen Arbeitsmethoden gilt die Information in Österreich auch in Medienbetrieben. Bei einer Verlegung des Betriebs kann sie entfallen,
    wenn sie die politische Richtung der Zeitung berührt. -/
theorem frage_zeitung_neue_methoden :
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielZeitung
      { Tendenzbetriebe132.beispielSache with aenderung := some .neueArbeitsmethoden } .p109 = .gilt ∧
    Tendenzbetriebe132.anwendung Tendenzbetriebe132.beispielZeitung
      { Tendenzbetriebe132.beispielSache with aenderung := some .verlegung } .p109 = .giltNicht := by
  decide

/-- **Frage:** Mein Bühnenvertrag wird nicht verlängert. Der Betriebsrat erfuhr davon am 2. März 2026, das Schreiben ging am 9. März weg, der Betriebsrat hat
    sich noch nicht geäußert. Ist die Nichtverlängerung wirksam?
    **Antwort:** Nein. Ihr Theater in Österreich muss dem Betriebsrat erst Zeit für eine Stellungnahme lassen, wohl eine Woche, und der 9. März
    zählt noch dazu. Ein Schreiben vom 10. März wäre aus diesem Grund nicht unwirksam. -/
theorem frage_buehnenvertrag :
    Sonderbetriebe133.arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, false⟩ = nein ∧
    Sonderbetriebe133.arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 10⟩, false⟩ = ja := by
  decide +kernel

/-- **Frage:** Wir einigen uns seit zwei Wochen nicht auf den Vorsitzenden der Schlichtungsstelle. Muss jemand von uns beim Gericht einen Antrag stellen?
    **Antwort:** Ja. Sind zwei Wochen ab dem Antrag auf die Schlichtungsstelle vorbei, bestellt der Präsident des Gerichts den Vorsitzenden nur, wenn eine Seite
    das verlangt. Vorher läuft in Österreich noch die Frist für die Einigung. -/
theorem frage_vorsitz_schlichtungsstelle :
    Schlichtungsstelle144.arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none false = .antragNoetig ∧
    Schlichtungsstelle144.arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none true = .durchPraesidentAufAntrag ∧
    Schlichtungsstelle144.arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ none false = .fristLaeuft := by
  decide +kernel

/-- **Frage:** Kann das Bundeseinigungsamt unseren Streit über den Kollektivvertrag durch einen Schiedsspruch entscheiden, obwohl wir dem vorher nicht schriftlich
    zugestimmt haben?
    **Antwort:** Nein. In Österreich gibt es den Schiedsspruch nur, wenn sich alle Streitparteien vorher schriftlich unterworfen haben. Haben nur Sie oder nur die
    andere Seite unterschrieben, genügt das nicht. -/
theorem frage_schiedsspruch :
    Einigungsamt141.arbvgSchiedsspruchZulaessig [false, false] = false ∧ Einigungsamt141.arbvgSchiedsspruchZulaessig [true, false] = false ∧
    Einigungsamt141.arbvgSchiedsspruchZulaessig [true, true] = true := by
  decide

/-- **Frage:** Die Geschäftsführung hat den Betriebsrat bei einer Einstellung übergangen, und er weiß seit 2. März 2026, wer es war. Kann er am 4. Mai noch einen
    Strafantrag stellen?
    **Antwort:** Nein. Der Antrag muss in Österreich binnen sechs Wochen ab Kenntnis von Verstoß und Täter gestellt sein, hier also bis 13. April. Es genügt, ihn
    an diesem Tag zur Post zu geben. -/
theorem frage_strafantrag_verspaetet :
    Strafbestimmungen160.arbvgStrafantragFristEnde kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩⟩ = ⟨2026, 4, 13⟩ ∧
    Strafbestimmungen160.arbvgAntragsErfordernisErfuellt kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩⟩ .p99Abs3bis5 .betriebsrat (some ⟨2026, 5, 4⟩) none = false ∧
    Strafbestimmungen160.arbvgAntragsErfordernisErfuellt kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 2⟩⟩ .p99Abs3bis5 .betriebsrat (some ⟨2026, 4, 16⟩) (some ⟨2026, 4, 13⟩) =
      true := by
  decide +kernel

/-- **Frage:** Unsere Zentrale ist in Österreich, wir haben 900 Leute hier und 150 in Italien. Gilt für uns das Recht des Europäischen Betriebsrates?
    **Antwort:** Ja, wenn Ihr Unternehmen in Österreich unter die Regeln für Betriebsräte fällt. Gezählt werden die Beschäftigten im Schnitt der letzten zwei
    Jahre. Zusammen müssen es mindestens 1 000 sein, und in zwei EU-Staaten oder Staaten des Europäischen Wirtschaftsraums je mindestens 150. -/
theorem frage_europaeischer_betriebsrat :
    EuropaGeltung171.arbvgUnternehmenSchwellen [900, 150] = true ∧
    EuropaGeltung171.arbvgGeltung ja ja (EuropaGeltung171.arbvgUnternehmenSchwellen [900, 150]) = ja ∧
    EuropaGeltung171.arbvgUnternehmenSchwellen [900, 149] = false := by
  decide +kernel

end AustrianLawLean.Fragen.TendenzbetriebUndSchlichtung
