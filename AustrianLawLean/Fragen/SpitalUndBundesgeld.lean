import AustrianLawLean.KAKuG.Bundesgesundheitsagentur

/-!
# Fragen: Wer bezahlt die Spitäler, und wie viel bekommt mein Land?

Fragen von Patienten, Steuerzahlern und Gemeinden in Österreich zum Geld des Bundes für die Spitäler (§§ 55 bis 59k KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in `KAKuG/Bundesgeld.lean` und `KAKuG/Bundesgesundheitsagentur.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalUndBundesgeld

open KAKuG.Bundesgeld in
/-- **Frage:** Wie viel zusätzliches Geld gibt der Bund in Österreich für Spitalsambulanzen und Arztpraxen? **Antwort:** Von 2024 bis 2028 zusammen gut 4,5 Milliarden Euro (§ 57 Abs 1a KAKuG). Davon gehen rund drei Milliarden an Spitalsambulanzen und Reformen und 1,5 Milliarden an den Bereich außerhalb der Spitäler. Im Jahr 2026 sind es 603,5 Millionen für Ambulanzen und Reformen und 300 Millionen für Praxen. Weitere drei Millionen im Jahr sind für die Prüfung und Bewertung neuer Medikamente gedacht. -/
theorem frage_zusaetzliches_geld :
    (laufzeit.map (fun j => zusatzgeld .ambulanzen j + zusatzgeld .niedergelassen j)).sum = 4516900000 ∧ zusatzgeld .ambulanzen 2026 = 603500000 ∧ zusatzgeld .niedergelassen 2026 = 300000000 ∧ zusatzgeld .medikamente 2026 = 3000000 := by decide

open KAKuG.Bundesgeld in
/-- **Frage:** Wie viel vom zusätzlichen Geld für Spitalsambulanzen bekommt mein Bundesland in Österreich? **Antwort:** Das legt ein fester Schlüssel fest (§ 59 Abs 12 KAKuG). Im Jahr 2026 sind es in Millionen Euro rund 156,8 für Wien, 102,3 für Oberösterreich, 87,5 für Niederösterreich, 86,5 für die Steiermark, 48,1 für Tirol, 44,1 für Kärnten, 38,9 für Salzburg, 24,4 für Vorarlberg und 14,9 für das Burgenland. Das Geld geht an den Landesgesundheitsfonds, nicht direkt an ein Spital. -/
theorem frage_geld_fuer_mein_land :
    laender.map (ambulanzgeld 2026) = [14852135, 44133955, 87507500, 102329460, 38853330, 86457410, 48104985, 24423645, 156837580] := by decide

open KAKuG.Bundesgesundheitsagentur in
/-- **Frage:** Dürfen die Länder in Österreich das zusätzliche Geld des Bundes einfach für den laufenden Betrieb der Spitäler verwenden? **Antwort:** Nur zum Teil, denn ab 2025 ist jedes Jahr ein Mindestbetrag für Reformen und Ambulanzen reserviert (§ 59f Abs 3 KAKuG). Im Jahr 2026 sind das österreichweit 300 von 603,5 Millionen Euro. Bis zu 300 Millionen dürfen in den laufenden Betrieb und in Verluste fließen. Ob auch die restlichen 3,5 Millionen und erspartes Geld aus früheren Jahren dafür erlaubt sind, ist offen, weil das Gesetz hier ungenau ist. Jedes Land hat dabei seine eigene Grenze, in Wien sind 2026 rund 78 Millionen sicher erlaubt. -/
theorem frage_geld_fuer_laufenden_betrieb :
    mindestensFuerReformen 2026 = some 300000000 ∧ fuerBetriebErlaubt 2026 300000000 0 = .ja ∧ fuerBetriebErlaubt 2026 303500000 0 = .offen ∧ fuerBetriebErlaubt 2026 303500001 0 = .nein ∧ fuerBetriebErlaubt 2026 303500001 1 = .offen ∧
    fuerBetriebImLandErlaubt 2026 .wien 77964000 0 = .ja ∧ fuerBetriebImLandErlaubt 2026 .wien 77964001 0 = .offen := by decide

open KAKuG.Bundesgeld in
/-- **Frage:** Was passiert in Österreich, wenn sich ein Land nicht an die Pläne für die Spitäler hält? **Antwort:** Bei einem maßgeblichen Verstoß muss die Bundesgesundheitsagentur dem Land einen Teil des Geldes vorenthalten (§ 59c KAKuG). Das gilt auch bei Verstößen gegen Vorgaben zu Qualität und Dokumentation. Sie zahlt wieder, sobald das Land oder sein Gesundheitsfonds nachweislich das Nötige getan hat. Betroffen ist nur einer von mehreren Töpfen. -/
theorem frage_land_haelt_plaene_nicht_ein :
    zurueckhalten .ja .nein = .ja ∧ zurueckhalten .ja .ja = .nein ∧ zurueckhalten .nein .nein = .nein ∧ topfanteil .z5 = 4914 := by decide

open KAKuG.Bundesgeld in
/-- **Frage:** Wer zahlt in Österreich, wenn mich eine Uniklinik nur für den Unterricht aufnimmt? **Antwort:** Der Bund ersetzt dem Spital die Pflegegebühr der allgemeinen Klasse oder die tatsächlichen Kosten der Unterbringung (§ 55 KAKuG). Das gilt in öffentlichen Spitälern, die dem Unterricht einer medizinischen Universität oder Fakultät dienen. Ob das Spital trotzdem etwas von Ihnen verlangen darf, sagt dieser Paragraf nicht. Fragen Sie das vor der Aufnahme. Ob der Bund auch zahlt, wenn Sie nur für die Forschung aufgenommen sind, ist offen. -/
theorem frage_aufnahme_nur_fuer_unterricht :
    bundErsetzt true .personFuerUnterricht .lehre .ja = .ja ∧ bundErsetzt false .personFuerUnterricht .lehre .ja = .nein ∧ bundErsetzt true .personFuerUnterricht .forschung .ja = .offen := by decide

end AustrianLawLean.Fragen.SpitalUndBundesgeld
