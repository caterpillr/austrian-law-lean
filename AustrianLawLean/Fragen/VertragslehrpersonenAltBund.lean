import AustrianLawLean.VBG.LehramtAltEntgelt
import AustrianLawLean.VBG.LehramtAltSchemaZwei
import AustrianLawLean.VBG.LehramtAltDienst
import AustrianLawLean.VBG.LehramtAltEinreihung

/-!
# Fragen: Vertragslehrpersonen des Bundes im alten Lehramtsrecht

Beispielfragen an die Module `VBG.LehramtAltEntgelt`, `VBG.LehramtAltEinreihung`, `VBG.LehramtAltSchemaZwei` und `VBG.LehramtAltDienst`. Die Antworten
gelten im Modell (siehe Dateikopf der Module). Sie betreffen Vertragslehrer des Bundes nach dem alten Lehramtsrecht, nicht Beamtinnen und
Beamte, nicht Landeslehrpersonen und nicht den Pädagogischen Dienst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragslehrpersonenAltBund

/-! ## Entgelt -/

open AustrianLawLean.VBG.LehramtAltEntgelt in
/-- **Frage:** Was verdiene ich 2027 als vollbeschäftigte Vertragslehrerin beim Bund in Österreich im alten Lehramtsrecht, Gruppe l 1, Stufe 1?
**Antwort:** 3 475,60 € im Monat. Das gilt für das Schema I L; Zulagen kommen dazu. -/
theorem frage_vbg_lalt_entgelt : entgelt .l1 1 = some 347560 := by decide

/-! ## Vertrag und Dauer -/

open AustrianLawLean.VBG.LehramtAltSchemaZwei in
/-- **Frage:** Wie lange darf ich in Österreich als Vertragslehrerin des Bundes im Schema II L arbeiten?
**Antwort:** Beim selben Dienstgeber an Schulen, Universitäten und Hochschulen insgesamt höchstens fünf Jahre. Frühere Zeiten im Schema I L oder
als Beamtin an solchen Einrichtungen zählen mit. Zeiten von Mutterschutz, Karenz oder Präsenz- und Zivildienst können bis zu zwei Jahre
angerechnet werden, wenn Sie im letzten Unterrichtsjahr mindestens ein Semester unterrichtet haben. -/
theorem frage_vbg_lalt_fuenf_jahre : gesamtdauerZulaessig 59 1 0 0 = true ∧ gesamtdauerZulaessig 59 2 0 0 = false := by decide

open AustrianLawLean.VBG.LehramtAltEinreihung in
/-- **Frage:** Kann der Bund in Österreich mir als Vertragslehrer im Schema I L die nicht gesicherten Stunden ohne mein Einverständnis streichen?
**Antwort:** Ja, wenn Sie insgesamt weniger als fünf Jahre als Lehrer an Schulen oder Hochschulen gearbeitet haben. Dann ändert sich auch das
Monatsentgelt. Ausgenommen sind Personen, die schon vor 1996 im Schema I L waren und seither durchgehend im Dienst einer Gebietskörperschaft
sind. -/
theorem frage_vbg_lalt_stunden_streichen : nichtGesicherteStundenStreichbar 59 false = .ja ∧ nichtGesicherteStundenStreichbar 59 true = .offen := by decide

/-! ## Krankheit und Kündigung -/

open AustrianLawLean.VBG.LehramtAltDienst in
/-- **Frage:** Ich bin Vertragslehrerin im Schema II L beim Bund in Österreich und länger krank. Wie lange bekomme ich Entgelt?
**Antwort:** Nach Dienstantritt und ohne Vorsatz oder grobe Fahrlässigkeit 42 Kalendertage voll und dann 42 Tage zur Hälfte. In Ausnahmefällen
kann beides verlängert werden. Danach endet das Dienstverhältnis, wenn nicht vorher die Fortsetzung vereinbart wurde. -/
theorem frage_vbg_lalt_krankheit : entgeltProzent true true .nein 42 0 0 false = some 100 ∧ entgeltProzent true true .nein 43 0 0 false = some 50 ∧
    dienstverhaeltnisEndetNachEntlohnung 84 85 false = .ja := by decide

open AustrianLawLean.VBG.LehramtAltDienst in
/-- **Frage:** Welche Kündigungsfrist habe ich als Vertragslehrer im Schema II L beim Bund in Österreich?
**Antwort:** Einen Monat, und die Frist endet immer mit einem Monatsende. Das gilt für Sie und den Dienstgeber gleich. -/
theorem frage_vbg_lalt_frist : kuendigungsendeIIL ⟨2027, 3, 15⟩ = ⟨2027, 4, 30⟩ := by decide

open AustrianLawLean.VBG.LehramtAltDienst in
/-- **Frage:** Bekomme ich in Österreich als Vertragslehrer des Bundes eine Abfertigung, wenn meine Verträge für Schuljahre befristet waren?
**Antwort:** Der Ausschluss wegen Zeitablaufs gilt nicht, wenn Verträge für Unterrichtszeiten ohne Unterbrechung verlängert wurden;
Schulferien unterbrechen nicht. Die übrigen Voraussetzungen der Abfertigung müssen trotzdem erfüllt sein, und sie gebührt erst am Ende der
ganzen Kette. Nach § 84 VBG trifft das nur das alte Abfertigungsrecht. -/
theorem frage_vbg_lalt_abfertigung : abfertigungAusgeschlossen (.zeitablaufBefristet false) true true = false ∧
    abfertigungAusgeschlossen (.zeitablaufBefristet false) true false = true := by decide

end AustrianLawLean.Fragen.VertragslehrpersonenAltBund
