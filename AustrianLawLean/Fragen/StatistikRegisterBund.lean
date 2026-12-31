import AustrianLawLean.VermG.Fristen
import AustrianLawLean.BiDokG.Loeschfristen

/-!
# Fragen: Vermessungsgesetz und Bildungsdokumentationsgesetz 2020

Beispielfragen an `VermG/Fristen` (Vermessungsgesetz, § 5 Abs 1, § 51 Abs 3) und `BiDokG/Loeschfristen` (Bildungsdokumentationsgesetz 2020,
§ 4 Abs 7 und 8). Die Antworten gelten im Modell für den 31. Dezember 2026: Die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikRegisterBund

-- Frage: Auf meinem Grundstück wurde am 15. März 2025 ein Vermessungszeichen auf Dauer errichtet, und ich möchte am 15. März 2026
-- Schadloshaltung verlangen. Ist das noch rechtzeitig? Antwort: Ja. Die Frist beträgt ein Jahr ab der Maßnahme (§ 5 Abs 1 VermG; der
-- Tag der Maßnahme zählt nicht mit, Lesart). Der Tatbestand des Satzes 1 ist vorausgesetzt.
open AustrianLawLean.VermG.Fristen in
open AustrianLawLean.Grundlagen.Fristende in
theorem frage_schadloshaltung_ein_jahr :
    fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja := by decide

-- Frage: Dieselbe Maßnahme, aber mein Antrag kommt erst am 17. März 2026. Antwort: Nein, die Frist ist abgelaufen. Der 15. März 2026 ist
-- ein Sonntag; auch mit der Verschiebung auf den Montag (Regel des Zivilrechts) endet die Frist am 16. März (§ 5 Abs 1 VermG).
open AustrianLawLean.VermG.Fristen in
open AustrianLawLean.Grundlagen.Fristende in
theorem frage_schadloshaltung_zu_spaet :
    fallfristRechtzeitig Regel.zivilrecht ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = .nein := by decide

-- Frage: Ein Straferkenntnis wegen Beschädigung eines Vermessungszeichens, Tat am 1. Juli 2024. Kann es am 2. Juli 2029 noch ergehen?
-- Antwort: Nein. Nach § 51 Abs 3 VermG darf ein Straferkenntnis nach fünf Jahren nicht mehr gefällt werden (Lesart: der Tag der Tat ist der
-- Beginn). Ob es früher nach § 31 VStG verjährt ist, ist nicht gerechnet.
open AustrianLawLean.VermG.Fristen in
theorem frage_straferkenntnis_fuenf_jahre :
    erkenntnisRechtzeitig ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by decide

-- Frage: Ich habe die Schule am 5. Juni 2026 verlassen. Muss die Schule meine Sozialversicherungsnummer löschen, und bis wann?
-- Antwort: Ja, spätestens am 5. Juni 2028, zwei Jahre nach dem Abgang (§ 4 Abs 7 Satz 1 BiDokG 2020).
open AustrianLawLean.BiDokG.Loeschfristen in
theorem frage_sv_nummer_loeschung :
    loeschfristSvNummer ⟨2026, 6, 5⟩ = some ⟨2028, 6, 5⟩ := by decide

-- Frage: Meine letzte Meldung an die Statistik Austria war am 1. Oktober 2025. Muss sie den Personenbezug löschen, und wann?
-- Antwort: Ja, spätestens am 1. Oktober 2085 (§ 4 Abs 8 Satz 1 BiDokG 2020). Für das Datum nach § 18 Abs 2 Z 1 lit o schon am 1. Oktober 2045
-- (Satz 2).
open AustrianLawLean.BiDokG.Loeschfristen in
theorem frage_personenbezug_statistik :
    personenbezugStatistik ⟨2025, 10, 1⟩ = some ⟨2085, 10, 1⟩ ∧
    personenbezugStatistikLitO ⟨2025, 10, 1⟩ = some ⟨2045, 10, 1⟩ := by decide

end AustrianLawLean.Fragen.StatistikRegisterBund
