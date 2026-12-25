import AustrianLawLean.BSG.Spender
import AustrianLawLean.BSG.Dokumentation
import AustrianLawLean.GSG.Dokumentation

/-!
# Fragen: Blutspendeeinrichtungen und Gewebebanken (BSG 1999 und GSG)

Beispielfragen an `BSG/Einrichtung.lean`, `BSG/Spender.lean`, `BSG/Dokumentation.lean`, `GSG/Einrichtung.lean` und
`GSG/Dokumentation.lean`. Die Antworten gelten im Modell und nach der Fassung vom 25. Dezember 2026. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.BlutEinrichtungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open BSG.Einrichtung in
/-- **Frage:** Sie sind diplomierte Pflegeperson und nehmen im Blutspendebus eine Vollblutspende ab, ohne dass ein Arzt da ist. Dürfen Sie das?
**Antwort:** Ja, wenn Sie dafür qualifiziert sind, ein qualifizierter Arzt Vorgaben gemacht hat und sofort ein ausgebildeter Arzt befragt werden kann. Das erlaubt das Blutsicherheitsgesetz mobilen Stellen seit dem 1. August 2019. -/
theorem frage_bus_ohne_arzt :
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, true⟩ = some true ∧
    pflegeGewinnungGedeckt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, true⟩ = some true := by decide

open BSG.Einrichtung in
/-- **Frage:** Sie wollen in der Blutspendestelle eines österreichischen Krankenhauses Plasma spenden, ohne dass ein Arzt anwesend ist. Ist das erlaubt?
**Antwort:** Nein, ohne anwesenden Arzt darf nur eine mobile Stelle arbeiten, und nur für Vollblut. -/
theorem frage_plasma_ohne_arzt :
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, false, false, true, true, true⟩ = some false := by decide

open BSG.Dokumentation in
/-- **Frage:** Sie haben 2026 in Österreich Blut gespendet. Darf die Spendeeinrichtung Ihre Unterlagen nach zwölf Jahren vernichten?
**Antwort:** Nein, frühestens nach fünfzehn Jahren. Teile, die für die Rückverfolgung bei Transfusionen nötig sind, müssen dreißig Jahre aufbewahrt werden. Im Beispiel beginnt die Frist am Tag der Dokumentation, denn das Blutsicherheitsgesetz nennt keinen Beginn. -/
theorem frage_blut_unterlagen :
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2038, 1, 15⟩ false = some .ja ∧
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2056, 1, 15⟩ true = some .ja := by decide

open BSG.Spender in
/-- **Frage:** Sie spenden in Österreich regelmäßig Blut, und Ihre letzte Aufklärung ist 13 Monate her. Müssen Sie vor dieser Spende neu aufgeklärt werden?
**Antwort:** Offen. Die Aufklärung ist einmal jährlich zu wiederholen. Ob damit zwölf Monate oder das Kalenderjahr gemeint sind, sagt das Blutsicherheitsgesetz nicht. -/
theorem frage_aufklaerung_13_monate :
    wiederholungGewahrt ⟨2026, 4, 1⟩ ⟨2025, 3, 1⟩ = some .offen := by decide

open BSG.Dokumentation in
/-- **Frage:** Sie sind Spenderin oder Spender und haben eine Mitarbeiterin der Blutspendestelle davon entbunden, Geheimnisse über Sie zu wahren. Bindet die Verschwiegenheit nach dem Blutsicherheitsgesetz sie noch?
**Antwort:** Nein, wenn Sie die Person sind, die durch das Offenbaren bedroht wäre. Andere Vorschriften können trotzdem eine Verschwiegenheit verlangen. -/
theorem frage_entbunden :
    verschwiegen ⟨2026, 12, 25⟩ true true .offen = some .nein := by decide

open GSG.Einrichtung in
/-- **Frage:** Sie sind Chirurgin eines österreichischen Spitals, das nicht als Entnahmeeinrichtung gemeldet ist, und während einer Operation ergibt sich unvorhergesehen, dass Sie Knochen für später aufheben wollen. Dürfen Sie ihn entnehmen?
**Antwort:** Ja, an der fehlenden Meldung scheitert es dann nicht. Wird der Knochen noch im selben Eingriff wieder eingesetzt, gilt das Gewebesicherheitsgesetz dafür gar nicht. -/
theorem frage_knochen_unerwartet :
    meldungGedeckt ⟨2026, 12, 25⟩ .autologAusserhalb false false false .ja = some .ja ∧
    meldungGedeckt ⟨2026, 12, 25⟩ .autologInEingriff false false false .ja = none := by decide

open GSG.Einrichtung in
/-- **Frage:** Sie betreiben in Österreich eine bewilligte Gewebebank und wollen einen zweiten, räumlich getrennten Standort eröffnen. Reicht dafür Ihre Bewilligung?
**Antwort:** Nein, für den zweiten Standort brauchen Sie eine eigene Bewilligung. Das hat der Verwaltungsgerichtshof entschieden. -/
theorem frage_zweiter_standort :
    erfordernis false true .nein = .betriebsbewilligung := by decide

open GSG.Dokumentation in
/-- **Frage:** Sie führen in Österreich eine Gewebebank. Dürfen Sie Ihre Unterlagen nach zehn Jahren vernichten?
**Antwort:** Nein, nicht alle. Teile, die für die Rückverfolgbarkeit nötig sind, müssen Sie mindestens dreißig Jahre aufbewahren. -/
theorem frage_gewebe_unterlagen :
    aufzubewahren ⟨2016, 1, 1⟩ ⟨2027, 1, 1⟩ true = some true ∧
    aufzubewahren ⟨2016, 1, 1⟩ ⟨2027, 1, 1⟩ false = some false := by decide

end AustrianLawLean.Fragen.BlutEinrichtungen
