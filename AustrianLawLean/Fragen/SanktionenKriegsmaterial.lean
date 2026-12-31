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

/-- **Frage:** Brauche ich in Österreich eine Bewilligung nach § 3 KMG, um Kriegsmaterial aus Deutschland einzuführen, wenn es nicht zu den
besonderen Kategorien gehört und Deutschland die Ausfuhr erlaubt hat?
    **Antwort:** Nein, nach § 3 KMG nicht (§ 5 Abs 2a Z 1 und 2 KMG). Ob Sie das Material nach anderen Gesetzen erwerben und besitzen dürfen, etwa
nach dem Waffengesetz, ist damit nicht gesagt. -/
theorem frage_kmg_einfuhr_eu_ohne_bewilligung :
    befreitNach2a beispielEinfuhrEU true beispielOhne = true := by
  decide

/-- **Frage:** Darf ich in Österreich Anti-Personen-Minen aus Deutschland ohne Bewilligung einführen?
    **Antwort:** Nein. Die Ausnahme des § 5 Abs 2a KMG erfasst Anti-Personen-Minen nicht; damit bleibt es bei der Bewilligungspflicht für die
Einfuhr von Kriegsmaterial (§ 1 Abs 1 KMG), und für Anti-Personen-Minen darf eine Bewilligung nach § 3 Abs 6 KMG nicht erteilt werden. -/
theorem frage_kmg_minen_nicht_befreit :
    befreitNach2a beispielEinfuhrEU true beispielMinen = false := by
  decide

/-- **Frage:** Muss ich in Österreich die Unterlagen zu einer Einfuhr aus dem Jahr 2026 im Jahr 2032 noch nach dem Kriegsmaterialgesetz aufbewahren?
    **Antwort:** Nein, nach § 4 Abs 2 KMG nicht: Die Frist von fünf Jahren ab dem Ende des Kalenderjahres endet am 31. Dezember 2031. Andere
Gesetze können längere Pflichten vorsehen. -/
theorem frage_kmg_aufbewahrung_2032 :
    aufbewahrungBis 2026 = ⟨2031, 12, 31⟩ := by
  decide

/-- **Frage:** Werde ich in Österreich nach § 16 SanktG mit einer Freiheitsstrafe bestraft, wenn ich eine einzelne Transaktion über 90 000 Euro
entgegen einer österreichischen Verordnung nach § 2 SanktG durchführe?
    **Antwort:** Nein, § 16 erfasst die Tat erst ab 100 000 Euro (mehrere Taten werden nach § 29 StGB zusammengerechnet). Nach EU-Sanktionen
(§ 16a) oder als Verwaltungsübertretung (§ 17) kann die Tat trotzdem strafbar sein. -/
theorem frage_sanktg_unter_100000 :
    ({ beispielTransaktion with wertCent := 9000000 } : Verstoss16).rahmen = .nichtVonDieserNorm := by
  decide

/-- **Frage:** Ist in Österreich eine Tat vom 20. Dezember 2026 nach den neuen Strafbestimmungen der §§ 16a bis 16h SanktG strafbar?
    **Antwort:** Das ist offen. Die neuen Bestimmungen gelten ab dem 24. Dezember 2026 (§ 23 Abs 4 SanktG); auf frühere Taten ist neues Recht
nur anzuwenden, wenn es für den Täter günstiger ist (§§ 1, 61 StGB). -/
theorem frage_sanktg_vor_fassung :
    inFassung ⟨2026, 12, 20⟩ .freiheitBisDreiJahre = none := by
  decide

/-- **Frage:** Kann in Österreich eine Geldstrafe über 150 000 Euro verhängt werden, wenn ein Finanzmarktteilnehmer, der eine juristische Person ist, wiederholt Auskunftspflichten verletzt?
    **Antwort:** Ja, wenn die Person eine Führungsstellung hat oder mangelnde Kontrolle die Verletzung ermöglicht hat (§ 18 Abs 7 SanktG), die Finanzmarktaufsicht zuständig ist (sie betrifft nur Finanzmarktteilnehmer), die Tat weder gerichtlich strafbar noch als humanitäre Hilfe straffrei ist und die Verletzung schwerwiegend, wiederholt oder systematisch ist. Dann gilt nach § 18 Abs 8 SanktG als Obergrenze 5 000 000 Euro oder 10 vH des jährlichen Gesamtumsatzes. Welche der beiden Obergrenzen gilt, ist offen; die Umsatzgrenze wird hier nicht ausgerechnet (§ 18 Abs 8 SanktG). -/
theorem frage_sanktg_geldstrafe_schwer :
    (Verstoss.mk .pflichten true true true false .nein).obergrenze = some .bis5000000OderZehnProzentUmsatz := by
  decide

end AustrianLawLean.Fragen.SanktionenKriegsmaterial
