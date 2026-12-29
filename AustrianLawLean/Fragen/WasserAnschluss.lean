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
/-- **Frage:** Ich wohne in Niederösterreich in einem Haus mit Aufenthaltsräumen im Versorgungsbereich eines gemeinnützigen
    öffentlichen Wasserversorgungsunternehmens. Die Grenze meines Grundstücks liegt 30 m vom nächsten Wasserhauptrohr, und es
    gibt keine Ausnahme. Muss ich mein Trinkwasser von dort beziehen?
    **Antwort:** Ja, der Anschlusszwang besteht nach § 1 Abs 1 NÖ WLAG, weil 30 m nicht mehr als 50 m sind (§ 2 Abs 1 Z 3). -/
theorem frage_noe_anschluss_30m :
    anschlusszwang (Liegenschaft.muster 3000) = .besteht := by
  decide

open AustrianLawLean.NOeWLAG.Anschlusszwang in
/-- **Frage:** Die Grenze meines Grundstücks in Niederösterreich liegt 60 m vom nächsten Wasserhauptrohr entfernt, und ich habe
    einen eigenen Brunnen. Muss ich mich trotzdem anschließen?
    **Antwort:** Nein, eine Grundstücksgrenze mehr als 50 m vom Hauptrohr befreit vom Anschlusszwang (§ 2 Abs 1 Z 3 NÖ WLAG), zum Beispiel auch dann, wenn die Ausnahmen
    Z 1 und Z 2 noch ungeklärt sind. -/
theorem frage_noe_anschluss_60m :
    anschlusszwang { Liegenschaft.muster 6000 with z1 := none, z2 := none } = .nichtBesteht := by
  decide

open AustrianLawLean.NOeWLAG.Strafen in
/-- **Frage:** Ich habe in Niederösterreich die Anzeige nach § 4 Abs 1 NÖ WLAG nicht erstattet. Kann die Bezirksverwaltungsbehörde mehr als 730 Euro Strafe verhängen?
    **Antwort:** Nein, bei § 12 Abs 1 Z 3 ist der Höchstbetrag 730 Euro (Gruppe a), die Ersatzfreiheitsstrafe höchstens
    10 Tage. -/
theorem frage_noe_strafe_anzeige :
    hoechstbetrag (gruppe .z3) = 730 ∧ ersatzstrafeTage (gruppe .z3) = 10 := by
  decide

open AustrianLawLean.NOeWLAG.WCSpuelung in
/-- **Frage:** Darf ich in meinem Haus in Niederösterreich die WC-Spülungen mit Wasser aus meinem eigenen Brunnen betreiben, wenn alle vier
    Voraussetzungen des § 2a Abs 1 NÖ WLAG erfüllt sind?
    **Antwort:** Ja, aber nur mit Genehmigung der Behörde, und vor der Inbetriebnahme ist der Behörde zu bestätigen, dass keine
    Verbindung zur öffentlichen Anlage besteht (§ 2a Abs 2); die vier Voraussetzungen sind hier als erfüllt angenommen. -/
theorem frage_noe_wc_brunnen :
    voraussetzungen (some true) (some true) (some true) (some true) = some true := by
  decide

/-! ## Oberösterreich: Anschluss, Frist und Erlöschen -/

open AustrianLawLean.OoeWVG.Anschluss in
/-- **Frage:** Ich wohne in Oberösterreich 45 m von der Versorgungsleitung der Gemeinde entfernt, und mein Bedarf kann voll aus
    dem Gemeindenetz gedeckt werden. Bin ich anschlusspflichtig?
    **Antwort:** Ja, die Luftliniendistanz ist nicht mehr als 50 m (§ 5 Abs 1 Z 2 Oö. WVG 2015). -/
theorem frage_ooe_anschluss_45m :
    anschlusspflicht (muster 4500) = .besteht := by
  decide

open AustrianLawLean.OoeWVG.Anschluss in
/-- **Frage:** Ich bin in Oberösterreich Mitglied einer Wassergenossenschaft, die mein Haus schon versorgt. Muss ich zusätzlich an die Gemeinde
    anschließen?
    **Antwort:** Nein, Objekte, die bereits tatsächlich durch eine Wassergenossenschaft versorgt werden, sind ausgenommen
    (§ 6 Abs 1 Z 2 Oö. WVG 2015). -/
theorem frage_ooe_genossenschaft :
    anschlusspflicht { muster 3000 with genossenschaft := true } = .keine := by
  decide

open AustrianLawLean.OoeWVG.Ausnahmen in
/-- **Frage:** Im Bescheid meiner oberösterreichischen Gemeinde stand kein Hinweis auf die Ausnahme nach § 6 Oö. WVG 2015. Ist ein Antrag nach einem Jahr
    noch rechtzeitig?
    **Antwort:** Ja, ohne Hinweis im Bescheid läuft die Antragsfrist nicht ab (§ 5 Abs 5 letzter Satz). -/
theorem frage_ooe_antrag_ohne_hinweis :
    antragRechtzeitig false 365 = some true := by
  decide

open AustrianLawLean.OoeWVG.Ausnahmen in
/-- **Frage:** Ich habe in Oberösterreich den Antrag auf Ausnahme von der Anschlusspflicht am 29. Tag nach Zustellung des
    Bescheids mit Hinweis gestellt. Ist er noch rechtzeitig?
    **Antwort:** Offen. Am 28. Tag ist er rechtzeitig, am 29. Tag hängt es davon ab, ob sich das Fristende auf einen Werktag
    verschiebt (§ 33 Abs 2 AVG); der Wochentag ist im Modell nicht erfasst. -/
theorem frage_ooe_antrag_29_tag :
    antragRechtzeitig true 28 = some true ∧ antragRechtzeitig true 29 = none := by
  decide

/-! ## Vorarlberg: Anschlussrecht und Strafe -/

open AustrianLawLean.VbgWVG.Anschluss in
/-- **Frage:** Ich habe in Vorarlberg ein Wohnhaus im Versorgungsbereich mit einer schon bestehenden eigenen Quelle, deren Wasser die Gesundheit
    nicht gefährdet. Muss ich an die Gemeindeleitung anschließen?
    **Antwort:** Nein, der Anschlusszwang entfällt nach § 4 Abs 2 lit c Vlbg. WVG; Sie haben aber ein Anschlussrecht nach
    § 4 Abs 4, wenn der Ausbau nicht widerspricht, die Leistungsfähigkeit nicht überstiegen wird und keine Rechte nach § 9
    eingeräumt werden müssen. -/
theorem frage_vbg_eigene_quelle :
    zwang { muster with eigeneAnlageUnbedenklich := some true } = .keinZwang ∧
    anspruch { muster with eigeneAnlageUnbedenklich := some true } = .recht := by
  decide

open AustrianLawLean.VbgWVG.Anschluss in
/-- **Frage:** Kann in Vorarlberg für einen Verstoß gegen die Wasserleitungsordnung eine Geldstrafe von mehr als 7 000 Euro
    verhängt werden?
    **Antwort:** Nein, höchstens 7 000 Euro; verhängt wird die Strafe von der Bezirkshauptmannschaft (§ 11 Abs 3 Vlbg. WVG). Ausgewiesen: Der Satz nennt nur den Betrag; die Behörde steht nicht im Modell. -/
theorem frage_vbg_strafe :
    hoechststrafeEuro = 7000 := by
  decide

end AustrianLawLean.Fragen.WasserAnschluss
