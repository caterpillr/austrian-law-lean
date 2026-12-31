import AustrianLawLean.KrMatG.Bewilligung
import AustrianLawLean.SanktG.Strafbarkeit
import AustrianLawLean.SanktG.Verwaltungsstrafen

/-!
# Fragen: Kriegsmaterial und Sanktionen

Beispielfragen zum Kriegsmaterialgesetz (§ 5 KMG) und zum Sanktionengesetz 2024 (§§ 16, 16a, 17, 18 SanktG).
Die Antworten gelten im Modell, mit den Annahmen, die im Dateikopf der Module stehen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SanktionenKriegsmaterial

open AustrianLawLean.KrMatG.Bewilligung
open AustrianLawLean.SanktG.Strafbarkeit
open AustrianLawLean.SanktG.Verwaltungsstrafen (Verstoss)
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie wollen Kriegsmaterial aus Deutschland nach Österreich einführen. Deutschland hat die Ausfuhr erlaubt, und es gehört zu
keiner der besonderen Kategorien wie Anti-Personen-Minen oder Streumunition. Brauchen Sie eine Bewilligung nach dem Kriegsmaterialgesetz?
    **Antwort:** Nein, nach § 3 KMG nicht (§ 5 Abs 2a Z 1 und 2 KMG). Das Sicherheitsexport-Gesetz gilt für Vorgänge nach dem
Kriegsmaterialgesetz nicht (§ 91 Abs 2 Z 1). Ob Sie das Material erwerben und besitzen dürfen, etwa nach dem Waffengesetz, ist damit
nicht gesagt. -/
theorem frage_kmg_einfuhr_eu_ohne_bewilligung :
    befreitNach2a beispielEinfuhrEU true beispielOhne = true := by
  decide

/-- **Frage:** Sie führen in Österreich eine einzelne Transaktion über 90 000 Euro durch, die gegen eine österreichische Verordnung nach § 2
SanktG verstößt. Werden Sie dafür nach § 16 SanktG mit Freiheitsstrafe bestraft?
    **Antwort:** Nein, § 16 erfasst die Tat erst ab 100 000 Euro (mehrere Taten werden nach § 29 StGB zusammengerechnet). Als
Verwaltungsübertretung (§ 17) kann sie trotzdem bestraft werden. Verstößt sie auch gegen EU-Sanktionen, gilt § 16a, bei Gütern auch das
Sicherheitsexport-Gesetz (§§ 79 und 80). -/
theorem frage_sanktg_unter_100000 :
    ({ beispielTransaktion with wertCent := 9000000 } : Verstoss16).rahmen = .nichtVonDieserNorm := by
  decide

/-- **Frage:** Sie haben am 23. Dezember 2026 vorsätzlich eine Transaktion über 150 000 Euro gegen EU-Sanktionen durchgeführt. War das in
Österreich schon gerichtlich strafbar?
    **Antwort:** Ja, nach § 16 SanktG in der früheren Fassung mit sechs Monaten bis fünf Jahren, wenn keine strengere Strafe vorgeht. Die
neuen §§ 16a bis 16h gelten ab dem 24. Dezember 2026 (§ 23 Abs 4 SanktG). Auf Ihre frühere Tat ist das neue Recht anzuwenden, wenn das
alte für Sie nicht günstiger war (§§ 1 und 61 StGB). -/
theorem frage_sanktg_vor_fassung :
    rahmenVorNovelle beispielTransaktion = .freiheitSechsMonateBisFuenfJahre ∧
    inFassung ⟨2026, 12, 23⟩ .freiheitSechsMonateBisFuenfJahre = none ∧
    inFassung ⟨2026, 12, 24⟩ .freiheitSechsMonateBisFuenfJahre = some .freiheitSechsMonateBisFuenfJahre := by
  decide

/-- **Frage:** Ihr Unternehmen ist eine juristische Person am Finanzmarkt und verletzt wiederholt Auskunftspflichten. Kann die
Finanzmarktaufsicht mehr als 150 000 Euro Strafe verhängen?
    **Antwort:** Ja, wenn eine Führungsperson die Pflicht verletzt oder durch mangelnde Kontrolle ermöglicht hat (§ 18 Abs 7 SanktG). Die Tat
darf weder gerichtlich strafbar noch als humanitäre Hilfe straffrei sein. Sie muss schwerwiegend, wiederholt oder systematisch sein. Die
Höchststrafe ist dann 5 000 000 Euro oder 10 vH des Jahresumsatzes (§ 18 Abs 8 SanktG). Welche der beiden gilt, ist offen. -/
theorem frage_sanktg_geldstrafe_schwer :
    (Verstoss.mk .pflichten true true true false .nein).obergrenze = some .bis5000000OderZehnProzentUmsatz := by
  decide

end AustrianLawLean.Fragen.SanktionenKriegsmaterial
