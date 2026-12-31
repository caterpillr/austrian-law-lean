import AustrianLawLean.SbgHeizV.Grenzwerte

/-!
# Fragen: Abgaswerte von Heizungen in Salzburg

Beispielfragen zu den Emissionsgrenzwerten der Salzburger Heizungsanlagen-Verordnung 2010 (Modul `SbgHeizV.Grenzwerte`). Die Antworten gelten im Modell
(siehe Dateikopf des Moduls).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeizungSalzburgGrenzwerte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgHeizV.Grenzwerte
open AustrianLawLean.SbgHeizV.Ueberpruefungen (abgasInnerhalb sanierungsfrist musterMangel)

/-- **Frage:** Bei Ihrem Gaskessel in Salzburg (20 kW) werden 2027 gerundet 11 % Abgasverlust gemessen. Ist das noch in Ordnung?
    **Antwort:** Nein. Erlaubt sind bei Gas höchstens 10 %. Sie müssen die Anlage innerhalb von längstens acht Wochen ab der
    Feststellung sanieren; ist die Behebung nur durch Erneuerung möglich und wird niemand unzumutbar belästigt, gibt es bei Anlagen
    unter 100 kW eine längere Frist (§§ 18 Z 3 und 29 Abs 3 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_gas_abgasverlust :
    eingehalten (feuerungsGrenze ⟨2027, 2, 1⟩ 20000 .gas .abgasverlust) 11 = .nein ∧
    eingehalten (feuerungsGrenze ⟨2027, 2, 1⟩ 20000 .gas .abgasverlust) 10 = .ja := by
  decide

/-- **Frage:** Ihr automatisch beschickter Pelletskessel in Salzburg (30 kW) hat 2027 als Mittelwert 1700 mg/m³ Kohlenmonoxid. Ist das erlaubt?
    **Antwort:** Ja, beim Kohlenmonoxid. Für automatisch beschickte Kessel mit Holz gilt höchstens 1800 mg/m³, bezogen auf 6 % Sauerstoff; der Abgasverlust darf außerdem 19 % nicht übersteigen (§ 18 Z 1 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_pellets_co :
    eingehalten (feuerungsGrenze ⟨2027, 2, 1⟩ 30000 (.fest true true) .co) 1700 = .ja ∧
    eingehalten (feuerungsGrenze ⟨2027, 2, 1⟩ 30000 (.fest true true) .co) 1801 = .nein := by
  decide

/-- **Frage:** Gilt für Ihr Öl-Brennwertgerät (20 kW) in Salzburg eine Höchstgrenze für die Rußzahl?
    **Antwort:** Nein, bei Ölbrennwertgeräten gilt sie nicht. Bei anderen Ölheizungen unter 100 kW ist die Rußzahl höchstens 1 (§ 18 Z 2 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_russzahl_brennwert :
    feuerungsGrenze ⟨2027, 2, 1⟩ 20000 (.fluessig true) .russzahl = .keinWert ∧
    feuerungsGrenze ⟨2027, 2, 1⟩ 20000 (.fluessig false) .russzahl = .hoechstens 1 := by
  decide

/-- **Frage:** Sie betreiben in Salzburg ein kleines Blockheizkraftwerk unter 1 MW, das Anfang 2010 errichtet wurde. Muss es die Abgasgrenzwerte der Heizungsverordnung einhalten?
    **Antwort:** Nein, für Werke unter 1 MW, die vor dem 1. Juli 2010 errichtet wurden, gelten diese Grenzwerte nicht. Andere Vorschriften, etwa zur Anlagengenehmigung, bleiben davon unberührt (§ 38 Abs 4 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_altes_bhkw :
    bhkwRegel ⟨2027, 2, 1⟩ ⟨2010, 2, 1⟩ ⟨2010, 3, 1⟩ 200000 = .keineGrenzwerte := by
  decide

/-- **Frage:** Ihr Gaskessel in Salzburg (40 kW) hat gerundet 13 % Abgasverlust und muss zur Sanierung erneuert werden; die anderen Abgaswerte sind eingehalten und er belästigt niemanden unzumutbar. Haben Sie dafür drei Jahre Zeit?
    **Antwort:** Das ist offen. Drei Jahre gibt es nur, wenn der Abgasverlust um höchstens 20 % zu hoch ist. 13 statt 10 sind 30 % mehr, aber nur 3 Prozentpunkte, und die Verordnung sagt nicht, wie zu rechnen ist (§ 29 Abs 3 Z 2 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_heizungsalzburggrenzwerte_drei_jahre :
    abgasInnerhalb (mitAbgasverlust musterMangel 10 130) = .offen ∧
    sanierungsfrist (mitAbgasverlust musterMangel 10 130) ⟨2027, 2, 1⟩ = .offen := by
  refine ⟨by simp [abgas_oel_gas], by decide⟩

/-- **Frage:** Ihr Blockheizkraftwerk in Salzburg (Erdgas, 200 kW) wurde 2015 errichtet und in Betrieb genommen. Gelten für das Kohlenmonoxid die heutigen 120 mg/m³?
    **Antwort:** Nein, für ein so kleines Werk aus dieser Zeit gilt noch die Fassung von 2015: höchstens 200 mg/m³, gemessen bei 5 % Sauerstoff statt 15 %. Dient das Werk nur als Ausfallreserve oder läuft es nachweislich höchstens 250 Stunden im Jahr, gilt gar kein Wert (§ 39 Abs 4 Salzburger Heizungsanlagen-Verordnung 2010). -/
theorem frage_bhkw_2015 :
    bhkwRegel ⟨2027, 2, 1⟩ ⟨2015, 2, 1⟩ ⟨2015, 3, 1⟩ 200000 = .fassung2015 ∧
    bhkwGrenze .fassung2015 200000 musterOhneBefreiung .erdgasFluessiggas .co = .hoechstens 200 ∧
    bhkwGrenze .fassung2015 200000 ⟨false, .nein, true⟩ .erdgasFluessiggas .co = .keinWert := by
  decide

end AustrianLawLean.Fragen.HeizungSalzburgGrenzwerte
