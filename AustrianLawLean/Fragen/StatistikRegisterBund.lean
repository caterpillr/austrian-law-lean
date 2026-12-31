import AustrianLawLean.VermG.Fristen
import AustrianLawLean.BiDokG.Loeschfristen

/-!
# Fragen: Vermessungsgesetz und Bildungsdokumentationsgesetz 2020

Beispielfragen an `VermG/Fristen` (Vermessungsgesetz, § 5 Abs 1, § 51 Abs 3) und `BiDokG/Loeschfristen` (Bildungsdokumentationsgesetz 2020,
§ 4 Abs 7 und 8). Die Antworten gelten im Modell für den 31. Dezember 2026: Die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikRegisterBund

-- Frage: Auf Ihrem Grundstück in Österreich wurde am 15. März 2025 ein Vermessungszeichen auf Dauer errichtet. Sie verlangen am
-- 15. März 2026 Ersatz für den Schaden. Ist das noch rechtzeitig? Antwort: Ja, wenn das Jahr ab der
-- Errichtung läuft (so rechnet das Modell; das Gesetz nennt den Beginn nicht, § 5 Abs 1 VermG).
open AustrianLawLean.VermG.Fristen in
open AustrianLawLean.Grundlagen.Fristende in
theorem frage_schadloshaltung_ein_jahr :
    fallfristRechtzeitig Regel.keine ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja := by decide

-- Frage: Ein Vermessungszeichen wurde am 15. März 2025 auf Ihrem Grundstück in Österreich errichtet. Sie übergeben Ihre Forderung auf
-- Schadenersatz erst am 17. März 2026. Ist das noch rechtzeitig? Antwort: Nein, wenn das Jahr ab der Errichtung läuft (so rechnet
-- das Modell; das Gesetz nennt den Beginn nicht). Das gilt auch, wenn man den Sonntag 15. März auf den Montag verschiebt (§ 5 Abs 1 VermG).
open AustrianLawLean.VermG.Fristen in
open AustrianLawLean.Grundlagen.Fristende in
theorem frage_schadloshaltung_zu_spaet :
    fallfristRechtzeitig Regel.zivilrecht ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = .nein := by decide

-- Frage: Sie haben am 1. Juli 2024 in Österreich ein Vermessungszeichen beschädigt. Es gab weder ein Gerichtsverfahren noch eine
-- Aussetzung noch ein Verfahren vor einem Höchstgericht. Kann am 2. Juli 2029 noch ein Straferkenntnis ergehen? Antwort: Nein. Nach
-- fünf Jahren darf kein Straferkenntnis mehr gefällt werden (§ 51 Abs 3 VermG).
open AustrianLawLean.VermG.Fristen in
theorem frage_straferkenntnis_fuenf_jahre :
    erkenntnisRechtzeitig .nein ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by decide

-- Frage: Sie haben in Österreich am 5. Juni 2026 die Schule verlassen. Bis wann muss die Schule Ihre Sozialversicherungsnummer löschen?
-- Antwort: Das muss spätestens am 5. Juni 2028 geschehen, zwei Jahre nach dem Abgang (§ 4 Abs 7 BiDokG 2020).
open AustrianLawLean.BiDokG.Loeschfristen in
theorem frage_sv_nummer_loeschung :
    loeschfristSvNummer ⟨2026, 6, 5⟩ = some ⟨2028, 6, 5⟩ := by decide

-- Frage: Die letzte Datenmeldung zu Ihnen an die Statistik Austria war am 1. Oktober 2025. Bis wann muss diese den Bezug zu Ihrer Person
-- löschen? Antwort: Das muss spätestens am 1. Oktober 2085 geschehen, nach 60 Jahren. Die Angabe zu einem sonderpädagogischen
-- Förderbedarf verliert den Bezug schon am 1. Oktober 2045 (§ 4 Abs 8 BiDokG 2020).
open AustrianLawLean.BiDokG.Loeschfristen in
theorem frage_personenbezug_statistik :
    personenbezugStatistik ⟨2025, 10, 1⟩ = some ⟨2085, 10, 1⟩ ∧
    personenbezugStatistikLitO ⟨2025, 10, 1⟩ = some ⟨2045, 10, 1⟩ := by decide

end AustrianLawLean.Fragen.StatistikRegisterBund
