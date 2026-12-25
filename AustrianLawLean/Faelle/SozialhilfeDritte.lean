import AustrianLawLean.NOeSHAG.Ansprueche
import AustrianLawLean.BgldSHG.Ansprueche

/-!
# Fall 7.40: Notaufnahme und Anzeige in der Sozialhilfe (NÖ und Burgenland)

Keine Rechtsauskunft. Siehe README.

Ausgedachter Fall. Eine Krankenanstalt in Niederösterreich nimmt am 2. März 2026 eine hilfsbedürftige Person auf, ohne die Behörde
rechtzeitig erreichen zu können. Die Versicherung lehnt am 1. Juli 2026 ab, die Anstalt beantragt am 10. Juli die Kosten von 9 000 €;
Sozialhilfe hätte 7 000 € gekostet. Die Person bezieht danach Sozialhilfe, verschweigt eine Arbeitsaufnahme am 3. August 2026 und
meldet sie am 1. September. Im Burgenland versorgt dieselbe Anstalt eine zweite Person am 1. April 2026. Diese Person beantragt am
20. April 2026 Sozialhilfe, die Anstalt ihre Kosten erst am 15. Juli 2026.
-/

namespace AustrianLawLean.Faelle.SozialhilfeDritte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 38 Abs 1 und 2 NÖ SAG: Dringlichkeit und fehlende anderweitige Deckung sind festgestellt; die Frist ist die verlängerte. -/
theorem anstalt_noe :
    NOeSHAG.Ansprueche.anspruchDritter ⟨2026, 3, 2⟩
      (NOeSHAG.Ansprueche.antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩) ⟨2026, 7, 10⟩ .ja .ja = some .ja := by
  decide +kernel

/-- § 38 Abs 3: ersetzt wird höchstens, was die Sozialhilfe gekostet hätte. -/
theorem betrag_noe : NOeSHAG.Ansprueche.kostenDritter ⟨2026, 3, 2⟩ 900000 700000 = some 700000 := by decide

/-- § 29 Abs 1 und 2: Die Anzeige vom 1. September ist zu spät; die zu Unrecht bezogenen Leistungen sind zurückzuzahlen. -/
theorem sozialhilfe_anzeige_zu_spaet :
    NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩ .offen = some .nein ∧
      NOeSHAG.Ansprueche.rueckerstattung ⟨2026, 8, 3⟩ true true false false = some .ja := by
  decide +kernel

/-- § 45 Abs 1 Z 3 und Abs 3: Verwaltungsübertretung mit dem Rahmen seit 2026, wenn kein gerichtlicher Tatbestand vorliegt. -/
theorem strafe_noe :
    NOeSHAG.Ansprueche.uebertretung ⟨2026, 8, 18⟩ .anzeige29 false .nein = some .ja ∧
      NOeSHAG.Ansprueche.strafrahmen ⟨2026, 8, 18⟩ = some ⟨20000, 500000, some 6⟩ := by
  decide

/-- § 26 Abs 2 Bgld. SHG 2024: Maßgeblich ist der Antrag auf Sozialhilfe vom 20. April, nicht der Kostenantrag vom 15. Juli. Die
    Kosten vom 1. April liegen innerhalb von drei Monaten davor. -/
theorem anstalt_bgld :
    BgldSHG.Ansprueche.kostentagErsatzfaehig (some ⟨2026, 4, 20⟩) none ⟨2026, 4, 1⟩ = some .ja := by decide

end AustrianLawLean.Faelle.SozialhilfeDritte
