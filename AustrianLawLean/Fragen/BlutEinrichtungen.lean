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
/-- **Frage:** Kann im Blutspendebus eine diplomierte Pflegeperson die Spende abnehmen, obwohl kein Arzt da ist?
**Antwort:** Ja, für Vollblut, wenn die Pflegeperson dafür qualifiziert ist, ein qualifizierter Arzt Vorgaben gemacht hat und sofort ein entsprechend
ausgebildeter Arzt befragt werden kann. Seit 1. August 2019 darf der Bus dann ohne Arzt vor Ort betrieben werden (§ 7 Abs 6 und 7 BSG 1999). -/
theorem frage_bus_ohne_arzt :
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, true⟩ = some true ∧
    pflegeGewinnungGedeckt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, true⟩ = some true := by decide

open BSG.Einrichtung in
/-- **Frage:** Kann eine Blutspendestelle im Krankenhaus eine Plasmaspende ohne anwesenden Arzt durchführen?
**Antwort:** Nein. Die Ausnahme gilt nur für mobile Einrichtungen und nur für Vollblut (§ 7 Abs 6 BSG 1999). -/
theorem frage_plasma_ohne_arzt :
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, false, false, true, true, true⟩ = some false := by decide

open BSG.Dokumentation in
/-- **Frage:** Kann die Spendeeinrichtung die Unterlagen zu meiner Spende von 2026 nach zwölf Jahren vernichten?
**Antwort:** Nein, nicht vor fünfzehn Jahren, und Teile, die für die Nachverfolgung der Transfusionskette nötig sind, erst nach dreißig
Jahren (§ 11 Abs 5 BSG 1999). Im Beispiel beginnt die Frist mit dem Tag der Dokumentation; das Gesetz sagt den Beginn nicht. -/
theorem frage_blut_unterlagen :
    aufzubewahren ⟨2026, 1, 15⟩ ⟨2038, 1, 15⟩ false = some .ja := by decide

open BSG.Spender in
/-- **Frage:** Ich spende regelmäßig, die letzte Aufklärung ist 13 Monate her. Muss ich schon vor dieser Spende neu aufgeklärt
werden?
**Antwort:** Offen. Die Aufklärung ist einmal jährlich zu wiederholen; ob damit zwölf Monate oder das Kalenderjahr gemeint sind, sagt
das Gesetz nicht (§ 8 Abs 2 BSG 1999). -/
theorem frage_aufklaerung_13_monate :
    wiederholungGewahrt ⟨2026, 4, 1⟩ ⟨2025, 3, 1⟩ = some .offen := by decide

open BSG.Dokumentation in
/-- **Frage:** Bindet die Verschwiegenheit nach dem Blutsicherheitsgesetz eine Mitarbeiterin der Blutspendestelle noch, wenn ich sie
davon entbunden habe?
**Antwort:** Nein (§ 13 Abs 2 Z 1 BSG 1999). Andere Vorschriften können trotzdem eine Verschwiegenheit verlangen. -/
theorem frage_entbunden :
    verschwiegen ⟨2026, 12, 25⟩ true true .offen = some .nein := by decide

open GSG.Einrichtung in
/-- **Frage:** Kann ein Spital bei einer Operation Knochen entnehmen, um ihn dem Patienten später wieder einzusetzen, obwohl es nicht als
Entnahmeeinrichtung gemeldet ist?
**Antwort:** Ja, an der fehlenden Meldung scheitert es nicht, wenn sich der Bedarf dafür beim Eingriff unvorhergesehen ergibt
(§ 3 Abs 1a GSG); andere Voraussetzungen wie die Einwilligung sind hier nicht geprüft. Wird er noch im selben Eingriff
wieder eingesetzt, gilt das Gesetz dafür gar nicht (§ 1 Abs 3 Z 1 GSG). -/
theorem frage_knochen_unerwartet :
    meldungGedeckt ⟨2026, 12, 25⟩ .autologAusserhalb false false false .ja = some .ja := by decide

open GSG.Einrichtung in
/-- **Frage:** Kann eine bewilligte Gewebebank einfach einen zweiten Standort eröffnen?
**Antwort:** Nein. Der zweite Standort braucht eine eigene Bewilligung (§ 22 Abs 1 GSG; VwGH Ro 2016/11/0002). -/
theorem frage_zweiter_standort :
    erfordernis false true .nein = .betriebsbewilligung := by decide

open GSG.Dokumentation in
/-- **Frage:** Kann eine Gewebebank ihre Unterlagen nach zehn Jahren vernichten?
**Antwort:** Nein, nicht alle: Teile, die für die Rückverfolgbarkeit nötig sind, müssen mindestens dreißig Jahre aufbewahrt werden
(§ 16 Abs 5 GSG). -/
theorem frage_gewebe_unterlagen :
    aufzubewahren ⟨2016, 1, 1⟩ ⟨2027, 1, 1⟩ true = some true := by decide

end AustrianLawLean.Fragen.BlutEinrichtungen
