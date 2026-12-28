import AustrianLawLean.GSG.Anwender
import AustrianLawLean.GSG.Aufsicht
import AustrianLawLean.GSG.Vereinbarungen

/-!
# Fragen: Gewebebanken (GSG)

Beispielfragen an die Module `GSG/Gewebebank.lean`, `GSG/Vereinbarungen.lean`, `GSG/Aufsicht.lean` und `GSG/Anwender.lean`. Die
Antworten gelten im Modell und für den Stand am 28. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gewebebank

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open GSG.Gewebebank in
/-- **Frage:** Ich bin Ärztin, habe Medizin studiert und vor dem Abschluss zwei Jahre in einer Gewebebank mitgearbeitet. Reicht das,
um dort die verantwortliche Person zu sein?
**Antwort:** Nein. Die zwei Jahre müssen nach dem Studienabschluss liegen (§ 9 Abs 2 GSG). -/
theorem frage_praxis_vor_abschluss :
    qualifiziert ⟨true, false, ⟨2022, 7, 1⟩⟩ ⟨⟨2020, 1, 1⟩, ⟨2021, 12, 31⟩, true⟩ = false := by decide +kernel

open GSG.Gewebebank in
/-- **Frage:** Darf eine Klinik ohne Bewilligung als Gewebebank Zellen lagern?
**Antwort:** Nein, außer die Zellen fallen unter eine Verordnung zur Direktverwendung und die Klinik ist als Entnahmeeinrichtung
gemeldet (§§ 8 Abs 1, 31 Abs 2 Z 1 GSG). Für am 20. März 2008 bestehende Gewebebanken vor der Entscheidung über ihren Antrag galt
§ 37 Abs 2. -/
theorem frage_lagern_ohne_bewilligung :
    taetigkeitGedeckt ⟨2026, 1, 1⟩ .entnahmeeinrichtung .lagern false false = some false ∧
    taetigkeitGedeckt ⟨2026, 1, 1⟩ .entnahmeeinrichtung .lagern true false = some true := by decide

open GSG.Vereinbarungen in
/-- **Frage:** Ein Kind braucht sofort Gewebe aus einem Drittstaat, mit dem Lieferanten gibt es keinen Vertrag. Darf die
Gewebebank trotzdem einführen?
**Antwort:** Ja, wenn die Einfuhr unvorhergesehen und dringend zur Lebensrettung oder gegen eine schwere Gesundheitsgefahr nötig
ist. Die Gewebebank muss die Gründe aufschreiben (§ 11 Abs 9 GSG). Keine Vereinbarung braucht sie außerdem bei einmaligen Einfuhren
und bei hämatopoetischen Stammzellen für lebensbedrohliche Erkrankungen (§ 11 Abs 7). Die anderen Voraussetzungen der Einfuhr gelten weiter
(§ 12 GSG). -/
theorem frage_notfall_import :
    ohneVereinbarungZulaessig ⟨2026, 3, 1⟩ ⟨false, false, .ja⟩ = some .ja ∧ notfallDokumentationFeststehend ⟨false, false, .ja⟩ = true := by
  decide

open GSG.Aufsicht in
/-- **Frage:** Die Behörde hat unsere Gewebebank am 2. März 2026 an Ort und Stelle gesperrt und bis 17. März keinen Bescheid
geschickt. Gilt die Sperre noch?
**Antwort:** Nein. Wird nicht binnen zwei Wochen ein schriftlicher Bescheid erlassen, tritt die Sperre wegen Gefahr außer Kraft
(§ 27 Abs 2 GSG). Das gilt nicht für eine Sperre wegen offenkundig fehlender Bewilligung (Abs 3). -/
theorem frage_sperre_ohne_bescheid :
    sperreWirkt ⟨2026, 3, 2⟩ none none ⟨2026, 3, 17⟩ = some .nein := by decide +kernel

open GSG.Aufsicht in
/-- **Frage:** Unsere Gewebebank wurde zweimal mit Geldstrafen nach § 35 Abs 2 GSG bestraft. Muss die Bewilligung entzogen werden?
**Antwort:** Ja, wenn beide Strafen rechtskräftig sind, gegen die Inhaberin der Bewilligung ergingen und in den letzten fünf Jahren
verhängt wurden (§ 28 Abs 1 Z 4 GSG). Ist eine Strafe älter,
bleibt es offen, weil sie getilgt sein kann. -/
theorem frage_zwei_strafen :
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2025, 1, 1⟩, 100⟩, ⟨⟨2025, 6, 1⟩, 100⟩]⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2015, 1, 1⟩, 100⟩, ⟨⟨2025, 6, 1⟩, 100⟩]⟩ = some .offen := by
  decide +kernel

open GSG.Anwender in
/-- **Frage:** Ich habe als Ärztin Gewebe transplantiert, das direkt aus der Entnahmeeinrichtung kam, und es gibt eine schwere
Reaktion. Muss ich nur die Entnahmeeinrichtung informieren?
**Antwort:** Nein, wenn die Reaktion mit der Qualität und Sicherheit des Gewebes zusammenhängen könnte und Sie für die Verwendung
verantwortlich und freiberuflich tätig sind (sonst trifft die zweite Meldung die Krankenanstalt). Die Entnahmeeinrichtung ist
unverzüglich zu informieren, bei Direktverwendung zusätzlich das Bundesamt für Sicherheit im Gesundheitswesen; für diese zweite
Meldung nennt das Gesetz keine Frist (§ 32 Abs 2 GSG). -/
theorem frage_meldung_direktverwendung :
    meldung ⟨2026, 1, 1⟩ true true true .ja = some [.entnahmeeinrichtung, .bundesamt] ∧
    meldung ⟨2026, 1, 1⟩ true false true .ja = some [.entnahmeeinrichtung] := by decide

open GSG.Anwender in
/-- **Frage:** Muss ich die Unterlagen über eine Gewebetransplantation von 2020 heute noch aufheben?
**Antwort:** Ja, wenn Sie der Anwender sind (Krankenanstalt oder freiberuflich verantwortliche Ärztin oder Zahnärztin, § 2 Z 18):
mindestens 30 Jahre ab der Verwendung (§ 32 Abs 1 GSG). -/
theorem frage_dreissig_jahre : aufzubewahren ⟨2020, 6, 30⟩ ⟨2026, 12, 28⟩ = some true := by decide

end AustrianLawLean.Fragen.Gewebebank
