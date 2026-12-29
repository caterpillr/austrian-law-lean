import AustrianLawLean.KHKG.Heilvorkommen
import AustrianLawLean.NoeHKG.Heilvorkommen
import AustrianLawLean.OoeHKG.Heilvorkommen
import AustrianLawLean.SbgHKG.Heilvorkommen
import AustrianLawLean.TirHKG.Heilvorkommen

/-!
# Fragen: Heilvorkommen und Kurorte in fünf Ländern

Beispielfragen an die Module von Kärnten (K-HKG), Niederösterreich (NÖ HKG), Oberösterreich (Oö. HKG), Salzburg (Sbg. HKG)
und Tirol (Tir. HKG). Die Antworten gelten im Modell (siehe Dateikopf der Module), nicht für jeden Fall im Land.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heilvorkommen

/-! ## Heilvorkommen und Kurorte in Kärnten, Niederösterreich, Oberösterreich, Salzburg und Tirol -/

open AustrianLawLean.KHKG.Heilvorkommen in
/-- **Frage:** Kärnten: Ein Nachweis für ein Heilvorkommen ist am 1. März 2026 datiert. Darf der Antrag am 2. März 2027 noch
mit diesem Nachweis gestellt werden?
    **Antwort:** Nein, der Nachweis ist dann älter als ein Jahr (§ 8 Abs 2a K-HKG; der Jahrestag selbst ist noch in Ordnung). -/
theorem frage_kaernten_nachweis : nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by decide

open AustrianLawLean.KHKG.Heilvorkommen in
/-- **Frage:** Kärnten: Ein Kurort mit 1000 Kurgästen im Jahr: Muss ein Arzt dort anwesend sein?
    **Antwort:** Ja, ab 1000 Kurgästen im Jahr muss ein Arzt dauernd im Kurort sein (§ 23 Abs 1 lit d K-HKG). -/
theorem frage_kaernten_arzt : arztRegel 1000 = .arztImKurort := by decide

open AustrianLawLean.NoeHKG.Heilvorkommen in
/-- **Frage:** Niederösterreich: Mein Nachweis für die Nutzungsbewilligung ist am 15. März 2026 datiert. Darf ich am 16. Juni 2026
noch damit beantragen?
    **Antwort:** Nein, drei Monate nach der Datierung ist der Nachweis nicht mehr aktuell (§ 6 Abs 3 NÖ HKG). -/
theorem frage_noe_nachweis : nachweisDreiMonate ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some false := by decide

open AustrianLawLean.NoeHKG.Heilvorkommen in
/-- **Frage:** Niederösterreich: Reicht mir ein Zertifikat über 13 Tage Ausbildung für die Kenntnisse des Arztes in der Kuranstalt?
    **Antwort:** Offen. Ein Zertifikat von zwei Wochen ist nur ein Beispiel für den Nachweis (§ 11 Abs 2 lit e NÖ HKG); 13 Tage belegen
    die Kenntnis im Modell nicht, und andere Nachweise sind nicht ausgeschlossen. -/
theorem frage_noe_kenntnis : kenntnisArzt 13 = none := by decide

open AustrianLawLean.OoeHKG.Heilvorkommen in
/-- **Frage:** Oberösterreich: Darf ich für ein anerkanntes Heilvorkommen werben, dass regelmäßig ein Erfolg zu erwarten ist?
    **Antwort:** Nein, diese Aussage ist nach § 16 Abs 2 Z 2 Oö. HKG nicht zulässig. -/
theorem frage_ooe_werbung : werbungStand true false true false = .unzulaessig := by decide

open AustrianLawLean.OoeHKG.Heilvorkommen in
/-- **Frage:** Oberösterreich: Muss die Anerkennung zurückgenommen werden, wenn ein schwerer Mangel trotz Aufforderung nicht behoben wird?
    **Antwort:** Ja, in Oberösterreich ist die Zurücknahme dann Pflicht (§ 18 Z 4 Oö. HKG). -/
theorem frage_ooe_zuruecknahme : zuruecknahme false false false true = .pflicht := by decide

open AustrianLawLean.SbgHKG.Heilvorkommen in
/-- **Frage:** Salzburg: Gilt eine Nutzungsbewilligung als erteilt, wenn drei Monate lang kein Bescheid kommt?
    **Antwort:** Offen. Die Fiktion des § 6 Abs 4a Sbg. HKG gibt es, ihr Verhältnis zu den Voraussetzungen des Abs 4 regelt der Text
    nicht. Frühestens am 30. Juni 2026 wäre sie für einen Antrag vom 31. März 2026 denkbar. -/
theorem frage_sbg_fiktion : fiktionFrueheste ⟨2026, 3, 31⟩ = ⟨2026, 6, 30⟩ := by decide

open AustrianLawLean.SbgHKG.Heilvorkommen in
/-- **Frage:** Salzburg: Muss ein Heilklima-Kurort alle zehn Jahre ein Klimagutachten vorlegen?
    **Antwort:** Ja, alle zehn Jahre nach § 16 Abs 1 Sbg. HKG; wann die Frist zu laufen beginnt, sagt der Text nicht, das Beispiel rechnet ab dem 29. Februar 2016 zum 28. Februar 2026. -/
theorem frage_sbg_klima : klimagutachtenFaellig ⟨2016, 2, 29⟩ = ⟨2026, 2, 28⟩ := by decide

open AustrianLawLean.TirHKG.Heilvorkommen in
/-- **Frage:** Tirol: Darf ich eine Kuranstalt ohne Betriebsbewilligung weiterbetreiben, bis die Sperre verfügt wird?
    **Antwort:** Nein, die Bezirksverwaltungsbehörde muss in diesem Fall die Sperre verfügen (§ 17 Abs 1 Tir. HKG). -/
theorem frage_tirol_sperre : sperre true false false false = .pflicht := by decide

open AustrianLawLean.TirHKG.Heilvorkommen in
/-- **Frage:** Tirol: Kann eine ortsgebundene Nutzung eines Heilvorkommens bewilligt werden, wenn der Betrieb nicht behindertengerecht ist?
    **Antwort:** Nein, eine Nutzungsbewilligung darf nach § 6 Abs 5 lit d Tir. HKG dann nicht erteilt werden. -/
theorem frage_tirol_behindertengerecht : nutzungAbs5 true true true true false = .nichtErteilbar := by decide

end AustrianLawLean.Fragen.Heilvorkommen
