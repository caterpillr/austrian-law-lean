import AustrianLawLean.SbgLVBG.Urlaub
import AustrianLawLean.SbgLVBG.Dienstverhinderung
import AustrianLawLean.SbgLVBG.Abfertigung
import AustrianLawLean.SbgLVBG.Freistellung

/-!
# Fragen: Vertragsbedienstete des Landes Salzburg (Urlaub, Krankenstand, Abfertigung, Pflegefreistellung)

Beispielfragen an die Module unter `SbgLVBG`. Die Antworten gelten im Modell, mit den genannten Annahmen und für die am
26. Dezember 2026 gelesene Fassung; ab dem 1. Juli 2027 entfallen diese Bestimmungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgLandesbedienstete

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie sind seit 2016 im Vertragsdienst des Landes Salzburg, Vollzeit, und werden am 10. August 2026 43 Jahre alt. Haben Sie 2026 schon 240 Stunden Urlaub?
**Antwort:** Nein, in Salzburg sind es 2026 bei einem Geburtstag nach dem 30. Juni 220 Stunden. -/
theorem frage_urlaub_43 : grundausmass 2026 ⟨1983, 8, 10⟩ ⟨2016, 1, 1⟩ = some 440 := by decide

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Salzburg und haben Urlaub aus 2024, den Sie nicht verbraucht haben. Ohne Karenz und ohne Hindernis, und der Dienstgeber hat Sie zum Verbrauch aufgefordert und auf den Verfall hingewiesen: Ist er am 2. Jänner 2026 verfallen?
**Antwort:** Ja, in Salzburg verfällt er, wenn er nicht bis 31. Dezember des Folgejahres verbraucht ist. Konnten Sie ihn aus dienstlichen Gründen oder wegen einer ärztlich bescheinigten Krankheit nicht verbrauchen, gibt es ein Jahr mehr. Ohne die Aufforderung ist der Verfall für die ersten vier Wochen nach Unionsrecht offen. -/
theorem frage_urlaub_verfall : verfallen 2024 0 .nein true .ja ⟨2026, 1, 2⟩ = some .ja := by decide +kernel

open AustrianLawLean.SbgLVBG.Urlaub in
/-- **Frage:** Sie werden im März 2025 aus Ihrem eigenen Verschulden entlassen und haben noch 40 Stunden Urlaub, der nicht verfallen ist. Bekommt man dafür im Salzburger Landesdienst eine Urlaubsentschädigung?
**Antwort:** Ja, der Anspruch auf die Entschädigung bleibt, auch wenn der Anspruch auf den Urlaub selbst verloren geht. -/
theorem frage_entschaedigung_entlassung :
    gebuehrtEntschaedigung ⟨2025, 3, 31⟩ .verschuldeteEntlassung 80 false = some true := by decide

open AustrianLawLean.SbgLVBG.Dienstverhinderung in
/-- **Frage:** Sie sind seit sechs Jahren im Vertragsdienst des Landes Salzburg und am 60. Tag ohne eigenes Verschulden krank. Frühere Krankenstände gibt es nicht. Bekommen Sie noch den vollen Bezug?
**Antwort:** Ja, ab fünf Dienstjahren sind es bis zu 91 Kalendertage voll; danach für die gleiche Zeit die Hälfte. -/
theorem frage_krank_voll : bezugAmTag .keine 72 60 = .voll := by decide

open AustrianLawLean.SbgLVBG.Dienstverhinderung in
/-- **Frage:** Sie beginnen am 1. März 2025 im Salzburger Landesdienst und werden am 10. März ohne eigenes Verschulden krank.
Müssen Sie erst 14 Tage im Dienst gewesen sein, damit das Land weiterzahlt?
**Antwort:** Nein, bei einem Beginn ab 2016 gilt das Salzburger Landesbediensteten-Gehaltsgesetz, das keine Wartezeit kennt. Die
14 Tage stehen nur im älteren Recht für früher begründete Dienstverhältnisse. -/
theorem frage_krank_wartezeit :
    stufe ⟨2025, 3, 10⟩ ⟨2025, 3, 1⟩ none false .nein .keine 0 1 = some (some .voll) := by decide +kernel

open AustrianLawLean.SbgLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis zum Land Salzburg begann 1998. Sie kündigen 2025 selbst, ohne einen der gesetzlichen Ausnahmegründe. Bekommen Sie eine Abfertigung?
**Antwort:** Nein, bei eigener Kündigung entfällt sie, außer es liegt eine Ausnahme vor, etwa nach der Geburt eines Kindes oder bei bestimmten Pensionen. -/
theorem frage_selbstkuendigung :
    anspruch ⟨1998, 1, 1⟩ ⟨2025, 6, 30⟩ (.eigeneKuendigung false false) 329 = some .keiner := by decide

open AustrianLawLean.SbgLVBG.Abfertigung in
/-- **Frage:** Ihr Dienstverhältnis zum Land Salzburg begann erst 2005. Richtet sich Ihre Abfertigung nach der Staffel dieses Gesetzes?
**Antwort:** Nein, bei Beginn ab 2003 gilt die betriebliche Mitarbeitervorsorge. -/
theorem frage_neue_abfertigung :
    anspruch ⟨2005, 1, 1⟩ ⟨2025, 6, 30⟩ .dienstgeberKuendigung 246 = some .mitarbeitervorsorge := by decide

open AustrianLawLean.SbgLVBG.Freistellung in
/-- **Frage:** Ihre erste Woche Pflegefreistellung ist verbraucht (40 Stunden bei Vollzeit). Ihr Kind, das bei Ihnen wohnt und 12 Jahre alt ist, ist wieder krank. Haben Sie in Salzburg noch eine Woche?
**Antwort:** Ja, bis zum Ausmaß einer weiteren Woche im Kalenderjahr. -/
theorem frage_zweite_woche : pflegeRest ⟨2025, 3, 1⟩ 40 80 true 12 false = some 80 := by decide

open AustrianLawLean.SbgLVBG.Freistellung in
/-- **Frage:** Eine Leistung nach dem Gesetz wurde am 1. März 2023 erbracht. Sie machen den Anspruch am 2. März 2026 geltend. Ist er verjährt?
**Antwort:** Offen. Die drei Jahre enden an einem Sonntag; ob sich das Ende auf den Montag verschiebt, lässt das Modell offen. -/
theorem frage_verjaehrung_sonntag :
    rechtzeitigGeltend ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false = some .offen := by decide +kernel

end AustrianLawLean.Fragen.SbgLandesbedienstete
