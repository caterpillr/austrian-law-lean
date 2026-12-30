import AustrianLawLean.SanG.Zulassung
import AustrianLawLean.SanG.Umfang
import AustrianLawLean.SanG.Kompetenzen
import AustrianLawLean.SanG.Ruhen
import AustrianLawLean.SanG.Pflichten
import AustrianLawLean.SanG.Uebergang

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
    taetigkeit ⟨2027, 1, 1⟩ rettungssanitaeter ⟨false, true, false⟩ .sofortmassnahme = some .nichtGedeckt := by decide

open AustrianLawLean.SanG.Kompetenzen in
/-- **Frage:** Sie sind in Österreich Notfallsanitäterin mit der Berechtigung zum Venenzugang. Ein Arzt ist anwesend, gibt Ihnen aber keine
Anweisung. Dürfen Sie den Zugang legen?
**Antwort:** Nein. Ist ein Arzt anwesend, braucht es seine Anweisung (§ 11 Abs 2 SanG). -/
theorem frage_venenzugang_ohne_anweisung :
    allgemeine notfallsanitaeter .venenzugang ⟨.ja, .ja, true, false, true, true⟩ = .nichtGedeckt := by decide

open AustrianLawLean.SanG.Ruhen in
/-- **Frage:** Sie sind in Österreich Sanitäter und haben in einem Zweijahreszeitraum nur 10 Stunden Fortbildung besucht. Reicht das?
**Antwort:** Nein. Es braucht mindestens 16 Stunden, sonst ruht die Berechtigung (§§ 26 und 50 SanG). -/
theorem frage_fortbildung_16_stunden :
    fortbildungErfuellt 10 = false ∧ ruht ⟨2027, 1, 1⟩ false ⟨true, false, .nein⟩ = some .ja := by decide

open AustrianLawLean.SanG.Ruhen in
/-- **Frage:** Ihre Berechtigung als Sanitäterin in Österreich ruht, weil Ihnen 16 Fortbildungsstunden fehlen. Sie holen die Stunden nach,
aber die Einrichtung hat noch keine Erfolgskontrolle durchgeführt. Lebt die Berechtigung schon wieder auf?
**Antwort:** Nein. Dafür braucht es auch die Erfolgskontrolle durch die Einrichtung (§ 26 Abs 2 SanG). -/
theorem frage_wiederaufleben_ohne_kontrolle : lebtWiederAuf 16 16 false true .ja = .nein := by decide

open AustrianLawLean.SanG.Pflichten in
/-- **Frage:** Sie sind in Österreich Sanitäter und haben im Einsatz den begründeten Verdacht, dass ein Kind misshandelt wird. Müssen Sie
Anzeige erstatten?
**Antwort:** Ja, wenn keine Ausnahme greift. Die Anzeige geht an Kriminalpolizei oder Staatsanwaltschaft (§ 5a SanG). -/
theorem frage_anzeige_kind :
    anzeigepflicht ⟨2027, 1, 1⟩ ⟨.kinderJugendliche, .ja, false, false, .nein, .nein, false, false, false, .nein, false⟩ =
      some .pflicht := by decide

open AustrianLawLean.SanG.Pflichten in
/-- **Frage:** Eine erwachsene, entscheidungsfähige Patientin in Österreich will ausdrücklich nicht, dass Sie als Sanitäter eine schwere
Körperverletzung anzeigen, und es droht niemandem unmittelbare Gefahr. Müssen Sie trotzdem anzeigen?
**Antwort:** Nein. Gegen ihren ausdrücklichen Willen besteht dann keine Anzeigepflicht (§ 5a Abs 2 SanG). -/
theorem frage_anzeige_wille :
    anzeigepflicht ⟨2027, 1, 1⟩ ⟨.schwereFolge, .ja, true, true, .nein, .nein, false, false, false, .nein, false⟩ =
      some .keinePflicht := by decide

open AustrianLawLean.SanG.Uebergang in
/-- **Frage:** Sie waren in Österreich Sanitätsgehilfe ohne Berechtigung zur Defibrillation. Sie haben die nötige Ausbildung in der
Defibrillation aber nicht rechtzeitig gemacht. Bleibt Ihre Berufsberechtigung bestehen?
**Antwort:** Nein, sie erlischt. Verlangt waren mindestens acht Stunden im Rahmen der Fortbildungspflicht (§ 55 Abs 2 SanG). -/
theorem frage_gehilfe_defi_versaeumt : nachAchtStunden .ohneDefibrillation 8 false = none := by decide

end AustrianLawLean.Fragen.Sanitaeter
