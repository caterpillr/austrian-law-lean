import AustrianLawLean.NOeWLAG.Anschlusszwang
import AustrianLawLean.NOeWLAG.WCSpuelung
import AustrianLawLean.NOeWLAG.Strafen
import AustrianLawLean.OoeWVG.Anschluss
import AustrianLawLean.OoeWVG.Ausnahmen
import AustrianLawLean.VbgWVG.Anschluss

/-!
# Fragen: Anschluss an die Wasserleitung (Niederösterreich, Oberösterreich, Vorarlberg)

Beispielfragen an die Module von NÖ Wasserleitungsanschlussgesetz, Oö. Wasserversorgungsgesetz 2015 und Vorarlberger
Wasserversorgungsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Annahmen
(keine Ausnahme liegt vor, außer wo die Frage es sagt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserAnschluss

/-! ## Niederösterreich: Anschluss und Strafe -/

open AustrianLawLean.NOeWLAG.Anschlusszwang in
/-- **Frage:** Ich wohne in Niederösterreich in einem Haus mit Aufenthaltsräumen im Versorgungsbereich eines gemeinnützigen öffentlichen
    Wasserversorgers, meine Grundstücksgrenze liegt 30 m vom nächsten Hauptrohr, und keine Ausnahme passt. Muss ich mein
    Trinkwasser von dort beziehen?
    **Antwort:** Ja, Sie müssen sich anschließen, weil 30 m nicht mehr als 50 m sind (§ 1 Abs 1 und § 2 Abs 1 Z 3 NÖ WLAG). -/
theorem frage_noe_anschluss_30m :
    anschlusszwang (Liegenschaft.muster 3000) = .besteht := by
  decide

open AustrianLawLean.NOeWLAG.Anschlusszwang in
/-- **Frage:** Meine Grundstücksgrenze in Niederösterreich liegt 60 m vom nächsten Hauptrohr, und ich habe einen eigenen Brunnen. Muss ich
    mich trotzdem anschließen?
    **Antwort:** Nein, bei mehr als 50 m bis zum Hauptrohr sind Sie vom Anschlusszwang befreit (§ 2 Abs 1 Z 3 NÖ WLAG). Ob die
    anderen Ausnahmen auch passen, ist dann gleichgültig. -/
theorem frage_noe_anschluss_60m :
    anschlusszwang { Liegenschaft.muster 6000 with z1 := none, z2 := none } = .nichtBesteht := by
  decide

open AustrianLawLean.NOeWLAG.Strafen in
/-- **Frage:** Ich habe in Niederösterreich die Anzeige nach § 4 Abs 1 NÖ WLAG nicht erstattet. Kann die Bezirksverwaltungsbehörde mehr
    als 730 Euro Strafe verhängen?
    **Antwort:** Nein, höchstens 730 Euro, ersatzweise höchstens 10 Tage Freiheitsstrafe (§ 12 NÖ WLAG). -/
theorem frage_noe_strafe_anzeige :
    hoechstbetrag (gruppe .z3) = 730 ∧ ersatzstrafeTage (gruppe .z3) = 10 := by
  decide

open AustrianLawLean.NOeWLAG.WCSpuelung in
/-- **Frage:** Darf ich in meinem Haus in Niederösterreich die WC-Spülungen mit Wasser aus meinem eigenen Brunnen betreiben, wenn alle vier
    Voraussetzungen des § 2a Abs 1 NÖ WLAG erfüllt sind?
    **Antwort:** Ja, aber Sie brauchen die Genehmigung der Behörde. Vor der Inbetriebnahme müssen Sie ihr außerdem bestätigen, dass
    keine Verbindung zur öffentlichen Leitung besteht (§ 2a Abs 2). -/
theorem frage_noe_wc_brunnen :
    voraussetzungen (some true) (some true) (some true) (some true) = some true := by
  decide

/-! ## Oberösterreich: Anschluss, Frist und Erlöschen -/

open AustrianLawLean.OoeWVG.Anschluss in
/-- **Frage:** Ich wohne in Oberösterreich 45 m von der Versorgungsleitung der Gemeinde, und mein Bedarf kann voll aus dem Gemeindenetz
    gedeckt werden. Bin ich anschlusspflichtig?
    **Antwort:** Ja, weil die Luftlinie nicht mehr als 50 m beträgt (§ 5 Abs 1 Oö. Wasserversorgungsgesetz 2015). -/
theorem frage_ooe_anschluss_45m :
    anschlusspflicht (muster 4500) = .besteht := by
  decide

open AustrianLawLean.OoeWVG.Anschluss in
/-- **Frage:** In Oberösterreich versorgt mich schon eine Wassergenossenschaft. Muss ich zusätzlich an die Gemeindeleitung anschließen?
    **Antwort:** Nein, Objekte, die eine Wassergenossenschaft tatsächlich versorgt, sind ausgenommen (§ 6 Abs 1 Oö.
    Wasserversorgungsgesetz 2015). -/
theorem frage_ooe_genossenschaft :
    anschlusspflicht { muster 3000 with genossenschaft := true } = .keine := by
  decide

open AustrianLawLean.OoeWVG.Ausnahmen in
/-- **Frage:** Im Bescheid meiner oberösterreichischen Gemeinde stand kein Hinweis auf die Ausnahme von der Anschlusspflicht. Ist mein
    Antrag nach einem Jahr noch rechtzeitig?
    **Antwort:** Ja, ohne diesen Hinweis läuft für Sie keine Antragsfrist (§ 5 Abs 5 Oö. Wasserversorgungsgesetz 2015). -/
theorem frage_ooe_antrag_ohne_hinweis :
    antragRechtzeitig false ⟨2026, 1, 5⟩ none ⟨2027, 1, 5⟩ = some true := by
  decide

open AustrianLawLean.OoeWVG.Ausnahmen in
/-- **Frage:** Mein oberösterreichischer Bescheid mit Hinweis wurde am 1. Juni 2027 zugestellt. Ist mein Antrag auf Ausnahme noch
    rechtzeitig, wenn er am 30. Juni 2027 bei der Behörde einlangt und ich ihn am 29. Juni zur Post gegeben habe?
    **Antwort:** Das ist offen. Die vier Wochen endeten am Dienstag, 29. Juni. Ob für diese Frist die Postaufgabe genügt, ist nicht
    geklärt (§ 6 Abs 2 Oö. Wasserversorgungsgesetz 2015). Sorgen Sie deshalb dafür, dass Ihr Antrag innerhalb der Frist
    einlangt. -/
theorem frage_ooe_antrag_29_tag :
    antragRechtzeitig true ⟨2027, 6, 1⟩ (some ⟨2027, 6, 29⟩) ⟨2027, 6, 30⟩ = none ∧
    antragRechtzeitig true ⟨2027, 6, 1⟩ none ⟨2027, 6, 29⟩ = some true := by
  decide +kernel

/-! ## Vorarlberg: Anschlussrecht und Strafe -/

open AustrianLawLean.VbgWVG.Anschluss in
/-- **Frage:** Mein Wohnhaus in Vorarlberg liegt im Versorgungsbereich und hat eine eigene Quelle, deren Wasser die Gesundheit nicht
    gefährdet. Muss ich an die Gemeindeleitung anschließen?
    **Antwort:** Nein, der Anschlusszwang entfällt (§ 4 Abs 2 Vorarlberger Wasserversorgungsgesetz). Sie dürfen aber anschließen,
    wenn der Ausbau nicht dagegen spricht, die Leistungsfähigkeit nicht überschritten wird und keine Rechte an fremden
    Grundstücken nötig sind (§ 4 Abs 4). -/
theorem frage_vbg_eigene_quelle :
    zwang { muster with eigeneAnlageUnbedenklich := some true } = .keinZwang ∧
    anspruch { muster with eigeneAnlageUnbedenklich := some true } = .recht := by
  decide

open AustrianLawLean.VbgWVG.Anschluss in
/-- **Frage:** Kann ich in Vorarlberg für einen Verstoß gegen die Wasserleitungsordnung mehr als 7 000 Euro Strafe bekommen?
    **Antwort:** Nein, höchstens 7 000 Euro (§ 11 Abs 3 Vorarlberger Wasserversorgungsgesetz). Die Strafe verhängt die
    Bezirkshauptmannschaft. -/
theorem frage_vbg_strafe_wasser :
    hoechststrafeEuro = 7000 := by
  decide

end AustrianLawLean.Fragen.WasserAnschluss
