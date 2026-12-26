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
**Antwort:** Ja. Bei einer Verschmelzung genügt in Österreich ein Viertel der Beschäftigten. Voraussetzung ist, dass die Verhandlungsfrist abgelaufen ist und keine Vereinbarung zustande kam. Außerdem darf das Verhandlungsgremium nicht beschlossen haben, keine Verhandlungen zu eröffnen oder sie abzubrechen. -/
theorem frage_se_verschmelzung_dreissig :
    arbvgMbAnwendung244 .verschmelzung (.ohne true false false false) true 30 100 false = .angewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne true false true false) true 30 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne true true false false) true 30 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .verschmelzung (.ohne false false false false) true 30 100 false = .nichtAngewendet := by decide

/-- **Frage:** Eine Europäische Gesellschaft wird als Holding gegründet, 40 % der Beschäftigten hatten Mitbestimmung. Die Verhandlungsfrist ist ohne Vereinbarung abgelaufen. Gilt die Mitbestimmung kraft Gesetzes?
**Antwort:** Nein. Bei einer Holding oder Tochter braucht es in Österreich die Hälfte der Beschäftigten. Beschließt das Verhandlungsgremium die Anwendung, gilt sie trotzdem. Hat es die Verhandlungen abgebrochen, gilt sie nicht. -/
theorem frage_holding_vierzig :
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 40 100 false = .nichtAngewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 40 100 true = .angewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false true false) true 40 100 true = .nichtAngewendet ∧
    arbvgMbAnwendung244 .holding (.ohne true false false false) true 50 100 false = .angewendet := by decide

/-- **Frage:** Eine österreichische und eine deutsche Kapitalgesellschaft verschmelzen grenzüberschreitend zu einer Firma mit Sitz in Österreich, für die die Sonderregeln der Verschmelzung gelten. Bisher hatten 30 % der Beschäftigten Mitbestimmung. Gilt die gesetzliche Mitbestimmung?
**Antwort:** Nicht unbedingt. Haben die Leitungsorgane ohne Verhandlungen die gesetzliche Regel gewählt, gilt sie in Österreich auch bei 30 %. Sonst braucht es ein Drittel oder einen Beschluss des Verhandlungsgremiums. Das setzt voraus, dass die Verhandlungsfrist ohne Vereinbarung abgelaufen ist und das Gremium die Verhandlungen nicht abgebrochen hat. -/
theorem frage_verschmelzung_drittel :
    arbvgMbKraftGesetzes .verschmelzung false (.ohne true false false false) true 30 100 false = .nichtAngewendet ∧
    arbvgMbKraftGesetzes .verschmelzung true (.ohne false false false false) true 30 100 false = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false (.ohne true false false false) true 30 100 true = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false (.ohne true false false false) true 34 100 false = .angewendet ∧
    arbvgMbKraftGesetzes .verschmelzung false (.ohne true false true false) true 34 100 false = .nichtAngewendet := by decide

/-- **Frage:** Eine an einer grenzüberschreitenden Verschmelzung beteiligte Firma hatte in den letzten sechs Monaten im Schnitt 400 Beschäftigte, die Schwelle für Mitbestimmung liegt in ihrem Staat bei 500. Die neue Firma hat ihren Sitz in Österreich und ist keine Europäische Gesellschaft. Gelten die Sonderregeln zur Mitbestimmung?
**Antwort:** Ja. 400 sind genau 80 % der Schwelle, und auch mehr zählt. Bei 399 reicht diese Zahl allein nicht. Das gilt für Unternehmen, für die in Österreich das Betriebsverfassungsrecht gilt, und für Verschmelzungen seit August 2023. -/
theorem frage_achtzig_prozent :
    arbvgMbSchwelle80 ⟨400 * 6, 6, 500⟩ = ja ∧ arbvgMbSchwelle80 ⟨401 * 6, 6, 500⟩ = ja ∧
    arbvgMbSchwelle80 ⟨399 * 6, 6, 500⟩ = nein ∧
    arbvgMbRegime .verschmelzung false
      { zweiterTeil := true, grenzueberschreitend := true, sitz := .inlandHeute, gesellschaften := [⟨400 * 6, 6, 500⟩],
        geringererUmfang := nein, keinGleicherAnspruchAusland := nein } ⟨2026, 1, 1⟩ = .hauptstueck := by decide +kernel

/-- **Frage:** Nach einer grenzüberschreitenden Verschmelzung wird die Firma innerstaatlich neuerlich verschmolzen, und die Mitbestimmung würde sinken. Bleiben die alten Regeln?
**Antwort:** Ja. Die bisherigen Regeln gelten in Österreich weiter, aber nur bis vier Jahre nach Wirksamwerden der grenzüberschreitenden Verschmelzung; danach endet der Schutz. Wurde diese am 1. März 2026 wirksam, ist der letzte Tag der 1. März 2030. Das gilt nicht, wenn bei der ersten Verschmelzung eine Europäische Gesellschaft die andere Firma aufgenommen hat. Für Verschmelzungen vor August 2023 ist im fünften Jahr offen, ob der Schutz noch besteht. -/
theorem frage_vier_jahre_weiter :
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ = .bisherige ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2026, 3, 1⟩ ⟨2030, 3, 2⟩ = .p110 ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung true false ja ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .nichtGeregelt ∧
    arbvgMbNachfolge .verschmelzung .verschmelzung false false ja ⟨2019, 9, 1⟩ ⟨2024, 3, 1⟩ = .offen := by decide +kernel

/-- **Frage:** Darf ein Mitglied des SE-Betriebsrats nach dem Ende seines Amtes erzählen, was ihm als Geschäftsgeheimnis anvertraut wurde?
**Antwort:** Nein. Die Schweigepflicht gilt in Österreich auch nach dem Ende des Amtes. Gegenüber den örtlichen Arbeitnehmervertretern gilt sie nicht, wenn diese nach Vereinbarung oder Gesetz ohnehin zu unterrichten sind. -/
theorem frage_verschwiegen_nach_mandat :
    arbvgMbVerschwiegen250 .seBetriebsrat = some true ∧
    arbvgMbSchweigtGegenueberOertlichen250 true false = false ∧
    arbvgMbSchweigtGegenueberOertlichen250 false false = true := by decide

/-- **Frage:** Eine Europäische Genossenschaft mit Sitz in Österreich wird nur von natürlichen Personen gegründet, ist eingetragen und hat 33 Beschäftigte. Kommt man mit einem Antrag der Beschäftigten zur Mitbestimmung?
**Antwort:** Nicht unbedingt. Mit dem Antrag nach der Eintragung gelten in Österreich die Regeln über die Beteiligung der Arbeitnehmer. Nötig ist mindestens ein Drittel aller Beschäftigten aus mindestens zwei Mitgliedstaaten, bei 33 also 11. Ein Sitz im Aufsichtsrat folgt daraus allein noch nicht. -/
theorem frage_genossenschaft_antrag :
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 3] [10, 1] = .gilt ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true true [30, 3] [9, 1] = .nochNicht ∧
    arbvgMbSceGeltung254 (.natuerliche 0 5) ⟨2026, 1, 1⟩ true true false [30, 3] [10, 1] = .nochNicht ∧
    arbvgMbSceMitbestimmung257 (.natuerliche 0 5) .vereinbart false 0 33 false = .nichtAngewendet := by decide +kernel

/-- **Frage:** Ein Mitglied des SE-Betriebsrats hat ein Geschäftsgeheimnis verraten. Das Leitungsorgan erfährt am 9. März 2026 davon und von der Person. Genügt ein Strafantrag, der am 20. April 2026 zur Post gegeben wird?
**Antwort:** Ja. Die Frist beträgt sechs Wochen ab Kenntnis und bei Postaufgabe zählt der Aufgabetag; der Antrag geht an die Bezirksverwaltungsbehörde. Stellen muss ihn das Leitungs- oder Verwaltungsorgan. Ist die Tat gerichtlich strafbar oder anderswo strenger bedroht, ist dieser Weg nicht der richtige. Ob bestraft wird, entscheidet erst das Verfahren. -/
theorem frage_strafantrag_sechs_wochen :
    arbvgMbFristEnde253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ = ⟨2026, 4, 20⟩ ∧
    arbvgMbAntragErfuellt253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ .p250abs1 .leitungsorgan (some ⟨2026, 4, 24⟩)
      (some ⟨2026, 4, 20⟩) = some true ∧
    arbvgMbAntragErfuellt253 kalender2026 ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ .p250abs1 .leitungsorgan (some ⟨2026, 4, 24⟩)
      (some ⟨2026, 4, 21⟩) = some false ∧
    arbvgMbStrafbarkeit253 ja nein = .nicht := by decide +kernel

end AustrianLawLean.Fragen.MitbestimmungImKonzern
