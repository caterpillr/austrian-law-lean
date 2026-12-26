import AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
import AustrianLawLean.ArbVG.MitbestimmungsRechte247
import AustrianLawLean.ArbVG.SeStrafbestimmungen252
import AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254
import AustrianLawLean.ArbVG.MitbestimmungUmgruendung258

/-!
# Fragen: Mitbestimmung im Konzern über die Grenze

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ArbVG: Mitbestimmung bei Europäischer Gesellschaft, Genossenschaft und grenzüberschreitenden Umgründungen | `frage_se_verschmelzung_dreissig`, `frage_holding_vierzig`, `frage_verschmelzung_drittel`, `frage_achtzig_prozent`, `frage_vier_jahre_weiter`, `frage_verschwiegen_nach_mandat`, `frage_genossenschaft_antrag`, `frage_strafantrag_sechs_wochen`

namespace AustrianLawLean.Fragen.MitbestimmungImKonzern

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244
open AustrianLawLean.ArbVG.MitbestimmungsRechte247
open AustrianLawLean.ArbVG.SeStrafbestimmungen252
open AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254
open AustrianLawLean.ArbVG.MitbestimmungUmgruendung258
open AustrianLawLean.AVG.Fristen (kalender2026)

/-- **Frage:** Zwei Firmen verschmelzen zu einer Europäischen Gesellschaft. Bisher hatten 30 % der Beschäftigten Vertreter im Aufsichtsrat. Keine Vereinbarung kam zustande. Gilt die Mitbestimmung kraft Gesetzes?
**Antwort:** Ja. Bei der Verschmelzung genügt ein Viertel. Voraussetzung ist, dass die Frist abgelaufen ist, keine Vereinbarung besteht und das Verhandlungsgremium die Verhandlungen nicht abgebrochen hat. -/
theorem frage_se_verschmelzung_dreissig :
    arbvgMbAnwendung244 .verschmelzung (.ohne true false false false) true 30 100 false = .angewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne true false true false) true 30 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne false false false false) true 30 100 false = .nichtAngewendet := by decide

/-- **Frage:** Eine Europäische Gesellschaft wird als Holding gegründet, 40 % der Beschäftigten hatten Mitbestimmung. Gilt sie kraft Gesetzes?
**Antwort:** Nein, nicht von selbst. Bei Holding und Tochter braucht es die Hälfte. Beschließt das Verhandlungsgremium die Anwendung, gilt sie trotzdem. -/
theorem frage_holding_vierzig :
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 40 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 40 100 true = .angewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 50 100 false = .angewendet := by decide

/-- **Frage:** Eine österreichische und eine deutsche Kapitalgesellschaft verschmelzen grenzüberschreitend, 30 % hatten Mitbestimmung. Gilt die gesetzliche Regel?
**Antwort:** Nein, nicht ohne Beschluss. Anders als bei der Europäischen Gesellschaft braucht es hier ein Drittel. -/
theorem frage_verschmelzung_drittel :
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 30 100 false = .nichtAngewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 30 100 true = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false .vereinbart true 34 100 false = .angewendet := by decide

/-- **Frage:** Die übertragende Firma hat im Schnitt 400 Beschäftigte, die Schwelle liegt bei 500. Greifen die Mitbestimmungsregeln der grenzüberschreitenden Umgründung?
**Antwort:** Ja. 400 sind genau 80 % der Schwelle. Bei 401 bleibt es offen, weil das Gesetz ‚entspricht‘ sagt. Bei 399 genügt diese Zahl nicht. -/
theorem frage_achtzig_prozent :
    arbvgMbSchwelle80 ⟨400 * 6, 6, 500⟩ = ja ∧ arbvgMbSchwelle80 ⟨401 * 6, 6, 500⟩ = offen ∧
    arbvgMbSchwelle80 ⟨399 * 6, 6, 500⟩ = nein := by decide

/-- **Frage:** Nach einer grenzüberschreitenden Verschmelzung wird die Firma innerstaatlich neuerlich umgegründet, die Mitbestimmung würde sinken. Bleiben die alten Regeln?
**Antwort:** Ja, vier Jahre ab Wirksamwerden. Wurde die Verschmelzung am 1. März 2026 wirksam, gilt das bis einschließlich 1. März 2030. -/
theorem frage_vier_jahre_weiter :
    arbvgMbNachfolge false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ = .bisherige ∧
    arbvgMbNachfolge false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 2⟩ = .p110 := by decide +kernel

/-- **Frage:** Darf ein Mitglied des SE-Betriebsrats nach dem Ende seines Amtes erzählen, was ihm als Geschäftsgeheimnis anvertraut wurde?
**Antwort:** Nein. Die Pflicht zur Verschwiegenheit gilt auch nach dem Ausscheiden. -/
theorem frage_verschwiegen_nach_mandat :
    arbvgMbVerschwiegen250 .seBetriebsrat true = some true ∧
    arbvgMbVerschwiegen250 .seBetriebsrat false = some true := by decide

/-- **Frage:** Eine Europäische Genossenschaft wird von natürlichen Personen gegründet und hat 33 Beschäftigte. Kommt man mit einem Antrag zur Mitbestimmung?
**Antwort:** Ja, wenn mindestens ein Drittel der Beschäftigten aus zwei Mitgliedstaaten ihn stellt. Bei 30 und 3 Beschäftigten genügen 11 Anträge. Stellt nur 10 jemand, gilt der Teil noch nicht. -/
theorem frage_genossenschaft_antrag :
    arbvgMbSceGeltung254 (.natuerliche 1 5) ⟨2026, 1, 1⟩ true true [30, 3] [10, 1] = .gilt ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true [30, 3] [9, 1] = .nochNicht := by decide +kernel

/-- **Frage:** Das Leitungsorgan erfährt am 9. März 2026, dass jemand Betriebsgeheimnisse verraten hat, und wer es war. Bis wann muss der Strafantrag bei der Behörde sein?
**Antwort:** Bis 20. April 2026. Es sind sechs Wochen ab Kenntnis, bei Postaufgabe zählt der Aufgabetag. Das Strafverfahren hängt von diesem Antrag ab, die Strafe folgt daraus noch nicht. -/
theorem frage_strafantrag_sechs_wochen :
    arbvgMbFristEnde253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ = ⟨2026, 4, 20⟩ ∧
    arbvgMbAntragErfuellt253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ .p250abs1 .leitungsorgan (some ⟨2026, 4, 24⟩)
      (some ⟨2026, 4, 20⟩) = some true ∧
    arbvgMbAntragErfuellt253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ .p250abs1 .leitungsorgan (some ⟨2026, 4, 24⟩)
      (some ⟨2026, 4, 21⟩) = some false := by decide +kernel

end AustrianLawLean.Fragen.MitbestimmungImKonzern
