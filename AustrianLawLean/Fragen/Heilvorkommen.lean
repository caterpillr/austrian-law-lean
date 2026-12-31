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
/-- **Frage:** Kärnten: Ein Nachweis für ein Heilvorkommen ist am 1. März 2026 datiert. Genügt er noch für einen Antrag am
2. März 2027?
    **Antwort:** Nein, der Nachweis ist dann älter als ein Jahr (§ 8 Abs 2a K-HKG; der Jahrestag selbst ist noch in Ordnung). -/
theorem frage_kaernten_nachweis : nachweisAktuell ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false := by decide

open AustrianLawLean.KHKG.Heilvorkommen in
/-- **Frage:** Kärnten: Ein Kurort mit 1000 Kurgästen im Jahr: Kann ein Gebiet nur dann zum Kurort erklärt werden, wenn dort dauernd ein Arzt anwesend ist?
    **Antwort:** Ja, ab 1000 Kurgästen im Jahr ist das eine Voraussetzung der Erklärung zum Kurort (§ 23 Abs 1 Z 3 lit d K-HKG). -/
theorem frage_kaernten_arzt : arztRegel 1000 = .arztImKurort := by decide

open AustrianLawLean.NoeHKG.Heilvorkommen in
/-- **Frage:** Niederösterreich: Mein Nachweis für die Nutzungsbewilligung ist am 15. März 2026 datiert. Darf ich am 16. Juni 2026
noch damit beantragen?
    **Antwort:** Nein, mehr als drei Monate nach der Datierung ist der Nachweis nicht mehr aktuell (§ 6 Abs 3 NÖ HKG). -/
theorem frage_noe_nachweis : nachweisDreiMonate ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some false := by decide

open AustrianLawLean.NoeHKG.Heilvorkommen in
/-- **Frage:** Niederösterreich: Reicht mir ein Zertifikat über 13 Tage Ausbildung für die Kenntnisse des Arztes in der Kuranstalt?
    **Antwort:** Das ist offen. Das Zertifikat über zwei Wochen ist im Gesetz nur ein Beispiel für den Nachweis (§ 11 Abs 2
    lit e NÖ HKG). Ein Zertifikat über 13 Tage reicht dafür allein nicht sicher, andere Nachweise sind aber möglich. -/
theorem frage_noe_kenntnis : kenntnisArzt 13 = none := by decide

open AustrianLawLean.OoeHKG.Heilvorkommen in
/-- **Frage:** Oberösterreich: Darf ich für ein anerkanntes Heilvorkommen werben und dabei fälschlich den Eindruck erwecken, dass regelmäßig ein Erfolg zu erwarten ist?
    **Antwort:** Nein, diese Irreführung ist nach § 16 Abs 2 Z 2 Oö. HKG nicht zulässig. -/
theorem frage_ooe_werbung : werbungStand true false true false true false = .unzulaessig := by decide

open AustrianLawLean.OoeHKG.Heilvorkommen in
/-- **Frage:** Oberösterreich: Muss eine nach dem Oö. HKG erteilte Anerkennung zurückgenommen werden, wenn ein schwerer Mangel, der die erwartete Heilwirkung beeinträchtigen kann, trotz Aufforderung nicht in der gesetzten
Frist behoben wird?
    **Antwort:** Ja, die Zurücknahme ist dann Pflicht (§ 18 Z 4 Oö. HKG). Für vor dem Gesetz anerkannte Vorkommen gibt es nur die Befugnis (§ 21 Abs 2). -/
theorem frage_ooe_zuruecknahme : zuruecknahme false false false true = .pflicht := by decide

open AustrianLawLean.SbgHKG.Heilvorkommen in
/-- **Frage:** Salzburg: Gilt eine Nutzungsbewilligung als erteilt, wenn drei Monate lang kein Bescheid kommt?
    **Antwort:** Ja, wenn Ihr Antrag samt den verlangten Gutachten vollständig war (§ 6 Abs 4a Sbg. HKG). Bei einem Antrag vom
    31. März 2026 ist das ab dem 1. Juli 2026. Bei unvollständigen Unterlagen ist es offen. Ob die Bewilligung auch ohne die
    anderen Voraussetzungen als erteilt gilt, sagt das Gesetz nicht. -/
theorem frage_sbg_fiktion_hkg :
    fiktionStand ⟨2026, 3, 31⟩ none ⟨2026, 7, 1⟩ .ja = some .fiktion := by decide +kernel

open AustrianLawLean.SbgHKG.Heilvorkommen in
/-- **Frage:** Salzburg: Muss ein heilklimatischer Kurort alle zehn Jahre ein Klimagutachten vorlegen?
    **Antwort:** Ja (§ 16 Abs 1 Sbg. HKG). Ab wann die zehn Jahre laufen, sagt der Text nicht. -/
theorem frage_sbg_klima : klimagutachtenPflicht .heilklimatisch = some true := by decide

open AustrianLawLean.TirHKG.Heilvorkommen in
/-- **Frage:** Tirol: Muss die Behörde eine Kuranstalt sperren, die ohne die nötige Betriebsbewilligung betrieben wird?
    **Antwort:** Ja. Die Bezirksverwaltungsbehörde hat die teilweise oder gänzliche Sperre zu verfügen (§ 17 Abs 1 Tir. HKG). -/
theorem frage_tirol_sperre : sperre true false false false = .pflicht := by decide

open AustrianLawLean.TirHKG.Heilvorkommen in
/-- **Frage:** Tirol: Kann eine ortsgebundene Nutzung eines Heilvorkommens bewilligt werden, wenn der Betrieb nicht behindertengerecht ist?
    **Antwort:** Nein, eine Nutzungsbewilligung darf nach § 6 Abs 5 lit d Tir. HKG dann nicht erteilt werden. -/
theorem frage_tirol_behindertengerecht : nutzungAbs5 true true true true false = .nichtErteilbar := by decide

open AustrianLawLean.NoeHKG.Heilvorkommen in
/-- **Frage:** Niederösterreich: Muss die Anerkennung eines schon vor dem Gesetz anerkannten Heilvorkommens zurückgenommen
werden, wenn es versiegt ist?
    **Antwort:** Nein, für diesen Altbestand gibt § 28 Abs 2 NÖ HKG nur eine Befugnis („kann“). -/
theorem frage_noe_altbestand : zuruecknahmeAltbestand true false false = .kann := by decide

open AustrianLawLean.OoeHKG.Heilvorkommen in
/-- **Frage:** Oberösterreich: Darf für ein schon vor dem Gesetz anerkanntes Heilvorkommen ohne neue Anerkennung sachlich
geworben werden?
    **Antwort:** Offen. Nach § 21 Abs 1 Oö. HKG braucht es keine neue Anerkennung, § 16 Abs 1 verlangt aber eine
    Anerkennung „gemäß § 2 Abs. 1“. -/
theorem frage_ooe_altbestand_werbung : werbungStand false true true false false false = .offen := by decide

open AustrianLawLean.TirHKG.Heilvorkommen in
/-- **Frage:** Tirol: Gilt der Betrieb einer Kuranstalt durch einen neuen Rechtsträger als genehmigt, wenn die Behörde
zwei Monate lang schweigt?
    **Antwort:** Ja, wenn Ihre Anzeige vollständig war (§ 18 Abs 2 Tir. HKG). Bei einer Anzeige vom 2. März 2026 ist das
    jedenfalls am 5. Mai 2026 so. War die Anzeige unvollständig, ist es offen. -/
theorem frage_tirol_uebergang : uebergangGenehmigt ⟨2026, 3, 2⟩ none false ⟨2026, 5, 5⟩ .ja = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Heilvorkommen
