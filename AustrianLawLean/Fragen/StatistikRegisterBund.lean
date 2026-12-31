import AustrianLawLean.VermG.Fristen
import AustrianLawLean.BiDokG.Loeschfristen

/-!
# Fragen: Vermessungsgesetz und Bildungsdokumentationsgesetz 2020

Beispielfragen an `VermG/Fristen` (Vermessungsgesetz, § 5 Abs 1, § 51 Abs 3) und `BiDokG/Loeschfristen` (Bildungsdokumentationsgesetz 2020,
§ 4 Abs 7 und 8, § 6 Abs 2), Stand 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikRegisterBund

/-! ## Vermessungsgesetz -/

/-- **Frage:** Auf Ihrem Grundstück in Österreich wurde am 15. März 2025 ein Vermessungszeichen auf Dauer errichtet. Sie verlangen am
15. März 2026 Ersatz für den Schaden. Ist das noch rechtzeitig? **Antwort:** Ja, wenn das Jahr ab der Errichtung läuft. Das Gesetz
nennt den Beginn nicht; verlangen Sie den Ersatz deshalb besser früher (§ 5 Abs 1 Vermessungsgesetz). -/
theorem frage_schadloshaltung_ein_jahr :
    AustrianLawLean.VermG.Fristen.fallfristRechtzeitig AustrianLawLean.Grundlagen.Fristende.Regel.keine ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = .ja := by
  decide

/-- **Frage:** Ein Vermessungszeichen wurde am 15. März 2025 auf Ihrem Grundstück in Österreich errichtet. Sie verlangen Ersatz erst am
17. März 2026. Ist das noch rechtzeitig? **Antwort:** Nein, wenn das Jahr ab der Errichtung läuft. Das gilt auch, wenn man den
Sonntag, 15. März, auf den Montag verschiebt. Die Fallfrist ist dann versäumt; das Gesetz nennt den Beginn aber nicht
(§ 5 Abs 1 Vermessungsgesetz). -/
theorem frage_schadloshaltung_zu_spaet :
    AustrianLawLean.VermG.Fristen.fallfristRechtzeitig AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht ⟨2025, 3, 15⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide

/-- **Frage:** Sie haben am 1. Juli 2024 in Österreich ein Vermessungszeichen beschädigt. Es gab weder ein Gerichtsverfahren noch eine Aussetzung
noch ein Verfahren vor einem Höchstgericht. Kann am 2. Juli 2029 noch ein Straferkenntnis ergehen? **Antwort:** Nein, wenn die Frist
mit dem Tag der Tat beginnt. Nach fünf Jahren darf kein Straferkenntnis mehr gefällt werden (§ 51 Abs 3 Vermessungsgesetz). -/
theorem frage_straferkenntnis_fuenf_jahre :
    AustrianLawLean.VermG.Fristen.erkenntnisRechtzeitig .nein ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein := by
  decide

/-! ## Daten aus Schule und Studium -/

/-- **Frage:** Sie haben am 5. Juni 2026 eine Schule in Österreich verlassen. Muss die Schule Ihre Sozialversicherungsnummer spätestens am 5. Juni
2028 gelöscht haben? **Antwort:** Ja. Spätestens zwei Jahre nach dem Abgang sind Sozialversicherungsnummer oder Ersatzkennzeichen zu
löschen; danach können Sie bei der Schule nachfragen (§ 4 Abs 7 Bildungsdokumentationsgesetz 2020). -/
theorem frage_sv_nummer_loeschung :
    AustrianLawLean.BiDokG.Loeschfristen.loeschfristSvNummer ⟨2026, 6, 5⟩ = some ⟨2028, 6, 5⟩ := by
  decide

/-- **Frage:** Die letzte Datenmeldung zu Ihnen an die Statistik Austria in Österreich war am 1. Oktober 2025. Muss diese den Bezug zu Ihrer
Person spätestens am 1. Oktober 2085 löschen? **Antwort:** Ja, nach 60 Jahren. Die Angabe zu einem sonderpädagogischen
Förderbedarf verliert den Bezug schon am 1. Oktober 2045 (§ 4 Abs 8 Bildungsdokumentationsgesetz 2020). -/
theorem frage_personenbezug_statistik :
    AustrianLawLean.BiDokG.Loeschfristen.personenbezugStatistik ⟨2025, 10, 1⟩ = some ⟨2085, 10, 1⟩ ∧
    AustrianLawLean.BiDokG.Loeschfristen.personenbezugStatistikLitO ⟨2025, 10, 1⟩ = some ⟨2045, 10, 1⟩ := by
  decide

/-- **Frage:** Sie haben am 4. Juli 2025 Ihre Schule in Österreich beendet. Am 5. Juli 2026 beantragen Sie, Ihre Daten im Datenverbund der
Schulen zu löschen. Muss das geschehen? **Antwort:** Ja, weil seit dem Schulende mehr als ein Jahr vergangen ist. Vorher besteht
dieser Anspruch nicht; am Jahrestag selbst ist es offen. Er betrifft nur den Datenverbund, nicht die Unterlagen Ihrer Schule
(§ 6 Abs 2 Bildungsdokumentationsgesetz 2020). -/
theorem frage_datenverbund_loeschung :
    AustrianLawLean.BiDokG.Loeschfristen.loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 5⟩ = .ja ∧
    AustrianLawLean.BiDokG.Loeschfristen.loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 3⟩ = .nein ∧
    AustrianLawLean.BiDokG.Loeschfristen.loeschungAufAntrag ⟨2025, 7, 4⟩ ⟨2026, 7, 4⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.StatistikRegisterBund
