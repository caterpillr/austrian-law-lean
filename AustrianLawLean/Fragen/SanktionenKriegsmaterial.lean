import AustrianLawLean.KrMatG.Bewilligung
import AustrianLawLean.KrMatG.Strafen
import AustrianLawLean.SanktG.Strafbarkeit
import AustrianLawLean.SanktG.Verwaltungsstrafen

/-!
# Fragen: Kriegsmaterial und Sanktionen

Beispielfragen zum Kriegsmaterialgesetz (§§ 1, 4, 5, 7, 8 KMG) und zum Sanktionengesetz 2024 (§§ 16, 16a, 17, 18 SanktG).
Die Antworten gelten im Modell, mit den Annahmen, die im Dateikopf der Module stehen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SanktionenKriegsmaterial

open AustrianLawLean.KrMatG.Bewilligung
open AustrianLawLean.SanktG.Strafbarkeit
open AustrianLawLean.SanktG.Verwaltungsstrafen (Verstoss)
open AustrianLawLean.Grundlagen

/-- **Frage:** Darf ich in Österreich Kriegsmaterial aus Deutschland einführen, ohne eine Bewilligung nach § 3 KMG zu haben?
Das Material gehört nicht zu den besonderen Kategorien, und Deutschland hat die Ausfuhr erlaubt.
    **Antwort:** Ja, dann braucht es keine Bewilligung nach § 3 (§ 5 Abs 2a Z 1 und 2 KMG). Nur die Ein- und Durchfuhr aus einem anderen EU-Staat fällt darunter. -/
theorem frage_kmg_einfuhr_eu_ohne_bewilligung :
    befreitNach2a beispielEinfuhrEU true beispielOhne = true := by
  decide

/-- **Frage:** Darf ich in Österreich Anti-Personen-Minen aus Deutschland einführen, ohne Bewilligung?
    **Antwort:** Nein. Die Ausnahme des § 5 Abs 2a Z 2 lit b KMG erfasst Anti-Personen-Minen nicht. Ob dann eine Bewilligung nach § 3 nötig ist,
beantwortet dieser Satz nicht. -/
theorem frage_kmg_minen_nicht_befreit :
    befreitNach2a beispielEinfuhrEU true beispielMinen = false := by
  decide

/-- **Frage:** Muss ich in Österreich eine Einfuhr aus dem Jahr 2026 im Jahr 2032 noch aufbewahren?
    **Antwort:** Nein. Nach der Lesart des Moduls endet die Aufbewahrung nach § 4 Abs 2 KMG am 31. Dezember 2031 (fünf Jahre ab dem Ende des Kalenderjahres). -/
theorem frage_kmg_aufbewahrung_2032 :
    aufbewahrungBis 2026 = ⟨2031, 12, 31⟩ := by
  decide

/-- **Frage:** Werde ich in Österreich nach § 16 SanktG mit einer Freiheitsstrafe bestraft, wenn ich eine Transaktion über 90 000 Euro entgegen einer
Verordnung durchführe?
    **Antwort:** Nein. § 16 erfasst die Tat erst ab 100 000 Euro. Eine Verwaltungsübertretung nach § 17 SanktG bleibt möglich. -/
theorem frage_sanktg_unter_100000 :
    ({ beispielTransaktion with wertCent := 9000000 } : Verstoss16).rahmen = .nichtVonDieserNorm := by
  decide

/-- **Frage:** Ist in Österreich eine Tat vom 20. Dezember 2026 nach den neuen Strafbestimmungen der §§ 16a bis 16h SanktG strafbar?
    **Antwort:** Offen. Für Taten vor dem 24. Dezember 2026 gilt der frühere Text (§ 23 Abs 4 SanktG), den dieses Modul nicht hat. -/
theorem frage_sanktg_vor_fassung :
    inFassung ⟨2026, 12, 20⟩ .freiheitBisDreiJahre = none := by
  decide

/-- **Frage:** Kann in Österreich eine Geldstrafe über 150 000 Euro verhängt werden, wenn ein Finanzmarktteilnehmer, der eine juristische Person ist, wiederholt Auskunftspflichten verletzt?
    **Antwort:** Ja, wenn die Person eine Führungsstellung hat oder mangelnde Kontrolle die Verletzung ermöglicht hat (§ 17 Abs 7 SanktG), die Finanzmarktaufsicht zuständig ist (sie betrifft nur Finanzmarktteilnehmer) und die Verletzung schwerwiegend, wiederholt oder systematisch ist. Dann gilt nach § 17 Abs 8 SanktG als Obergrenze 5 000 000 Euro oder 10 vH des jährlichen Gesamtumsatzes. Welche der beiden Obergrenzen gilt, ist offen; die Umsatzgrenze ist hier nicht gerechnet. -/
theorem frage_sanktg_geldstrafe_schwer :
    (Verstoss.mk .pflichten true true true).obergrenze = some .bis5000000OderZehnProzentUmsatz := by
  decide

end AustrianLawLean.Fragen.SanktionenKriegsmaterial
