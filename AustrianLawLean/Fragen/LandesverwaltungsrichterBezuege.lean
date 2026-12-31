import AustrianLawLean.BgldLVwG.Bezugsanpassung
import AustrianLawLean.KtnLVwG.Bezuege

/-!
# Fragen: Bezüge der Landesverwaltungsrichter (Burgenland, Kärnten)

Beispielfragen an die Module `BgldLVwG.Bezugsanpassung` und `KtnLVwG.Bezuege`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026; Geltungsbeginn und Übergangsrecht im Kopf der Module; Beträge in Cent, hier in Euro
geschrieben). Die Kärntner Antworten gelten nur für neu ernannte Richter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesverwaltungsrichterBezuege

open BgldLVwG.Bezugsanpassung KtnLVwG.Bezuege

/-- **Frage:** Sie sind Landesverwaltungsrichterin im Burgenland und bekommen Ihr Gehalt nach der Tabelle des Gesetzes. Steigt
    es ab 1. August 2027?
    **Antwort:** Ja. Ein Gehalt bis 3 010 Euro steigt um 58,30 Euro, über 3 010 bis 6 163 Euro um 40,40 Euro und darüber um
    20,60 Euro, gerundet auf zehn Cent (§ 37a Abs 1 und 3 Burgenländisches Landesverwaltungsgerichtsgesetz). Wer am 1. Jänner 2014
    als Landesbeamter übernommen wurde und keine Erklärung abgegeben hat, bekommt stattdessen das Beamtengehalt (§ 25 Abs 1). -/
theorem frage_bgld_erhoehung_2027 :
    gehalt2027 587250 = 591290 ∧ gehalt2027 301000 = 306830 ∧ gehalt2027 630190 = 632250 := by
  decide

/-- **Frage:** Sie wurden in Kärnten neu zur Landesverwaltungsrichterin ernannt, Ihr Vorrückungsstichtag ist der 15. Juni 2019.
    Haben Sie schon am 15. Juni 2026 die zweite Gehaltsstufe?
    **Antwort:** Nein. Die sieben Jahre sind dann zwar um, vorgerückt wird aber erst am 1. Juli 2026, sofern nichts die Vorrückung
    aufschiebt oder hemmt (§ 24 Abs 4 Kärntner Landesverwaltungsgerichtsgesetz, § 143 Abs 2 K-DRG 1994). -/
theorem frage_ktn_vorrueckung :
    stufeAm ⟨2019, 6, 15⟩ ⟨2026, 6, 15⟩ = some 1 ∧ stufeAm ⟨2019, 6, 15⟩ ⟨2026, 7, 1⟩ = some 2 := by
  decide +kernel

end AustrianLawLean.Fragen.LandesverwaltungsrichterBezuege
