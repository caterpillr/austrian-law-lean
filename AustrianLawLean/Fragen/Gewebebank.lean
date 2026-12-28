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
/-- **Frage:** Sie sind Ärztin in Österreich und haben schon vor dem Studienabschluss zwei Jahre in einer Gewebebank
mitgearbeitet. Können Sie deshalb dort die verantwortliche Person werden?
**Antwort:** Nein. Die zwei Jahre müssen nach Ihrem Studienabschluss liegen (§ 9 Abs 2 GSG). -/
theorem frage_praxis_vor_abschluss :
    qualifiziert ⟨true, false, ⟨2022, 7, 1⟩⟩ ⟨⟨2020, 1, 1⟩, ⟨2021, 12, 31⟩, true⟩ = false := by decide +kernel

open GSG.Gewebebank in
/-- **Frage:** Sie führen in Österreich eine Klinik ohne Bewilligung als Gewebebank. Dürfen Sie menschliche Zellen lagern?
**Antwort:** Nein, das darf nur eine bewilligte Gewebebank. Eine Ausnahme gibt es für eine gemeldete Entnahmeeinrichtung und
Zellen, die eine Verordnung zur direkten Verwendung nennt. Eine solche Verordnung haben wir nicht gefunden (§§ 8 Abs 1, 31 Abs 2
GSG). -/
theorem frage_lagern_ohne_bewilligung :
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .lagern false false = some false ∧
    bewilligungStehtNichtEntgegen ⟨2026, 1, 1⟩ .entnahmeeinrichtung .lagern true false = some true := by decide

open GSG.Vereinbarungen in
/-- **Frage:** Sie brauchen in Österreich für ein Kind sofort Gewebe aus einem Drittstaat, haben mit dem Lieferanten aber
keinen Vertrag. Darf Ihre Gewebebank es trotzdem einführen?
**Antwort:** Der fehlende Vertrag hindert die Einfuhr nicht, wenn das Gewebe unvorhergesehen und dringend zur Lebensrettung oder gegen
eine schwere Gesundheitsgefahr nötig ist. Sie müssen die Gründe aufschreiben. Dasselbe gilt bei einmaligen Einfuhren und bei
Blutstammzellen für lebensbedrohliche Erkrankungen (§ 11 Abs 7 und 9 GSG). Alle anderen Voraussetzungen der Einfuhr gelten weiter. -/
theorem frage_notfall_import :
    ohneVereinbarungZulaessig ⟨2026, 3, 1⟩ ⟨false, false, .ja⟩ = some .ja ∧ notfallDokumentationFeststehend ⟨false, false, .ja⟩ = true := by
  decide

open GSG.Aufsicht in
/-- **Frage:** Die Behörde hat Ihre Gewebebank in Österreich am 2. März 2026 an Ort und Stelle gesperrt und bis 17. März keinen
Bescheid geschickt. Gilt die Sperre noch?
**Antwort:** Nein. Bei einer Sperre wegen Gefahr braucht es binnen zwei Wochen einen schriftlichen Bescheid, sonst tritt sie
außer Kraft (§ 27 Abs 2 GSG). Für eine Sperre wegen offenkundig fehlender Bewilligung gilt das nicht (Abs 3). -/
theorem frage_sperre_ohne_bescheid :
    sperreWirkt ⟨2026, 3, 2⟩ none none ⟨2026, 3, 17⟩ = some .nein := by decide +kernel

open GSG.Aufsicht in
/-- **Frage:** Sie haben für Ihre Gewebebank in Österreich zweimal eine Geldstrafe nach dem Gewebesicherheitsgesetz bekommen.
Muss die Bewilligung entzogen werden?
**Antwort:** Ja, wenn beide Strafen rechtskräftig sind, gegen Sie als Bewilligungsinhaberin nach § 35 Abs 2 ergingen und in den
letzten fünf Jahren verhängt wurden (§ 28 Abs 1 Z 4 GSG). Ist eine Strafe älter, bleibt es offen, weil sie getilgt sein kann. -/
theorem frage_gewebebank_zwei_strafen :
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2025, 1, 1⟩, 100⟩, ⟨⟨2025, 6, 1⟩, 100⟩]⟩ = some .ja ∧
    entziehungPflicht ⟨2026, 1, 1⟩ ⟨.nein, .nein, 0, [], [⟨⟨2015, 1, 1⟩, 100⟩, ⟨⟨2025, 6, 1⟩, 100⟩]⟩ = some .offen := by
  decide +kernel

open GSG.Anwender in
/-- **Frage:** Sie haben in Österreich als Ärztin Gewebe direkt aus der Entnahmeeinrichtung transplantiert, und es gibt eine
schwere Reaktion. Müssen Sie nur die Entnahmeeinrichtung informieren?
**Antwort:** Nein. Sie melden unverzüglich der Entnahmeeinrichtung, wenn die Reaktion mit dem Gewebe zusammenhängen könnte.
Außerdem muss der Anwender das Bundesamt für Sicherheit im Gesundheitswesen informieren. Das sind Sie, wenn Sie freiberuflich
für die Verwendung verantwortlich sind, sonst die Krankenanstalt (§ 32 Abs 2 GSG). -/
theorem frage_meldung_direktverwendung :
    meldung ⟨2026, 1, 1⟩ true true true .ja = some [.entnahmeeinrichtung, .bundesamt] ∧
    meldung ⟨2026, 1, 1⟩ true false true .ja = some [.entnahmeeinrichtung] := by decide

open GSG.Anwender in
/-- **Frage:** Müssen Sie in Österreich die Unterlagen über eine Gewebetransplantation von 2020 heute noch aufheben?
**Antwort:** Ja, wenn Sie der Anwender sind, also die Krankenanstalt oder die freiberuflich verantwortliche Ärztin oder
Zahnärztin. Die Unterlagen sind mindestens 30 Jahre ab der Verwendung aufzubewahren (§ 32 Abs 1 GSG). -/
theorem frage_dreissig_jahre : aufzubewahren ⟨2020, 6, 30⟩ ⟨2026, 12, 28⟩ = some true := by decide

end AustrianLawLean.Fragen.Gewebebank
