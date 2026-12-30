import AustrianLawLean.SanG.Zulassung
import AustrianLawLean.SanG.Umfang
import AustrianLawLean.SanG.Kompetenzen
import AustrianLawLean.SanG.Ruhen
import AustrianLawLean.SanG.Pflichten
import AustrianLawLean.SanG.Berufsberechtigung

/-!
# Fragen: Sanitäterinnen und Sanitäter

Beispielfragen zum Sanitätergesetz (SanG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sanitaeter

open AustrianLawLean.Grundlagen

open AustrianLawLean.SanG.Zulassung in
/-- **Frage:** Sie sind in Österreich und werden am 1. März 2027 17 Jahre alt. Sie sind gesund, vertrauenswürdig und haben die Schulpflicht
erfüllt. Erfüllen Sie an diesem Tag die Voraussetzungen für die Ausbildung zum Rettungssanitäter?
**Antwort:** Ja, ab diesem Tag. Ob Sie aufgenommen werden, entscheidet die Ausbildungsleitung (§ 27 SanG). -/
theorem frage_ausbildung_ab_17 :
    aufnahme ⟨⟨2010, 3, 1⟩, ⟨2027, 3, 1⟩, .ja, .ja, true, .offen⟩ = some .erfuellt ∧
      aufnahme ⟨⟨2010, 3, 1⟩, ⟨2027, 2, 28⟩, .ja, .ja, true, .offen⟩ = some .fehlt := by decide

open AustrianLawLean.SanG.Zulassung in
/-- **Frage:** Sie sind in Österreich Rettungssanitäterin und haben erst 150 Stunden im Rettungs- und Krankentransport gearbeitet. Den
Eingangstest haben Sie bestanden. Können Sie sich für die Ausbildung zum Notfallsanitäter bewerben?
**Antwort:** Nein. Es braucht mindestens 160 Stunden (§ 36 SanG). -/
theorem frage_notfall_160_stunden : nfsNachweise ⟨⟨2027, 1, 1⟩, true, 150, true⟩ = some false := by decide

open AustrianLawLean.SanG.Kompetenzen in
/-- **Frage:** Sie sind in Österreich Rettungssanitäter. Ein Arzt ist vor Ort und verfügbar. Dürfen Sie von sich aus als lebensrettende
Sofortmaßnahme mit dem halbautomatischen Gerät defibrillieren?
**Antwort:** Nein. Die lebensrettenden Sofortmaßnahmen sind nur gedeckt, solange und soweit kein Arzt zur Verfügung steht (§ 9 Abs 2 SanG). -/
theorem frage_defi_mit_arzt :
    taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, true, false⟩ .defibrillation = some .nichtGedeckt := by decide

open AustrianLawLean.SanG.Kompetenzen in
/-- **Frage:** Sie sind in Österreich Notfallsanitäterin mit der Berechtigung zum Venenzugang. Ein Arzt ist anwesend, gibt Ihnen aber keine
Anweisung. Dürfen Sie den Zugang legen?
**Antwort:** Nein. Ist ein Arzt anwesend, braucht es seine Anweisung (§ 11 Abs 2 SanG). -/
theorem frage_venenzugang_ohne_anweisung :
    allgemeine notfallsanitaeter .venenzugang ⟨.ja, .ja, true, false, true, true⟩ = .nichtGedeckt := by decide

open AustrianLawLean.SanG.Ruhen in
/-- **Frage:** Sie sind in Österreich Sanitäter und haben in einem Zweijahreszeitraum nur 10 Stunden Fortbildung besucht. Reicht das?
**Antwort:** Nein. Es braucht mindestens 16 Stunden (§ 50 SanG). Nachholen können Sie sie noch bis zum Ablauf des zwölften Kalendermonats nach dem Stichtag;
wie weit das genau reicht, ist nicht eindeutig (§ 15 Abs 2 SanG). Sonst ruht die Berechtigung (§ 26 SanG). Holen Sie die Stunden bald nach und lassen Sie die Erfolgskontrolle durchführen. -/
theorem frage_fortbildung_16_stunden :
    fortbildungErfuellt 10 = false ∧ ruht ⟨2027, 1, 1⟩ false ⟨true, false, .nein⟩ = some .ja ∧
    AustrianLawLean.SanG.Berufsberechtigung.toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2027, 12, 31⟩ = .ja ∧
    AustrianLawLean.SanG.Berufsberechtigung.toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2028, 1, 1⟩ = .offen := by decide

open AustrianLawLean.SanG.Ruhen in
/-- **Frage:** Ihre Berechtigung als Sanitäterin in Österreich ruht, weil Ihnen 16 Fortbildungsstunden fehlen. Sie holen die Stunden nach,
aber die Einrichtung hat noch keine Erfolgskontrolle durchgeführt. Lebt die Berechtigung schon wieder auf?
**Antwort:** Nein. Dafür braucht es auch die Erfolgskontrolle durch die Einrichtung (§ 26 Abs 2 SanG). -/
theorem frage_wiederaufleben_ohne_kontrolle : lebtWiederAuf 16 16 false true .ja = .nein := by decide

open AustrianLawLean.SanG.Pflichten in
/-- **Frage:** Sie sind in Österreich Sanitäter von Beruf und haben im Einsatz den begründeten Verdacht, dass ein Kind misshandelt wird. Müssen Sie
Anzeige erstatten?
**Antwort:** Ja, wenn keine Ausnahme greift. Die Anzeige geht an Kriminalpolizei oder Staatsanwaltschaft. Ausnahmen gibt es, wenn die Anzeige
ein nötiges Vertrauensverhältnis beeinträchtigt (nicht bei unmittelbarer Gefahr), wenn die Einrichtung nach Ihrer Meldung schon angezeigt hat,
und unter Bedingungen, wenn der Verdacht einen Angehörigen trifft (§ 5a SanG). -/
theorem frage_anzeige_kind :
    anzeigepflicht ⟨2027, 1, 1⟩ beispielKind = some .pflicht := by decide

open AustrianLawLean.SanG.Pflichten in
/-- **Frage:** Eine erwachsene, entscheidungsfähige Patientin in Österreich will ausdrücklich nicht, dass Sie als Sanitäter eine schwere
Körperverletzung anzeigen, und es droht niemandem unmittelbare Gefahr. Müssen Sie trotzdem anzeigen?
**Antwort:** Nein. Gegen ihren ausdrücklichen Willen besteht dann keine Anzeigepflicht (§ 5a Abs 2 SanG). -/
theorem frage_anzeige_wille :
    anzeigepflicht ⟨2027, 1, 1⟩
      { beispielKind with schwereFolge := true, kinderJugendliche := false, patientVolljaehrigFaehig := true,
                          anzeigeGegenAusdruecklichenWillen := true } = some .keinePflicht := by decide

end AustrianLawLean.Fragen.Sanitaeter
