import AustrianLawLean.KrntKJHKV.Kraefte
import AustrianLawLean.SbgKJHWV.Wohnformen

/-!
# Fragen: Kinder- und Jugendhilfe-Verordnungen in Kärnten und Salzburg

Beispielfragen an die Module `KrntKJHKV/Kraefte` (K-KJHKV, Kärnten) und `SbgKJHWV/Wohnformen` (Salzburg). Die Antworten
gelten im Modell, für die genannten Angaben und für die am 31. Dezember 2026 geltende Fassung der Verordnungen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KjhVerordnungenRest

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.KrntKJHKV
open AustrianLawLean.SbgKJHWV

/-- **Frage:** Ich habe in Kärnten eine Ausbildung zur Elementarpädagogin und möchte in einer Einrichtung der Kinder- und
Jugendhilfe als Fachkraft arbeiten. Reicht das?
**Antwort:** Nein, nicht allgemein. Elementar- und Hortpädagogik zählt nach der K-KJHKV nicht als Ausbildungsrichtung
(§ 3 Abs 5). In Einrichtungen, die auch Kinder bis zum Ende der Volksschule betreuen, gilt sie nach § 8 Abs 1, dort aber
nur für einen Teil der Fachkräfte (§ 8 Abs 2). -/
theorem frage_elementarpaedagogik_kaernten :
    allgemeineAusbildung .hochschule .elementarHort false none .offen = .nein := by decide

/-- **Frage:** Ich arbeite in Kärnten seit zwei Jahren in einer Einrichtung der Kinder- und Jugendhilfe, ohne Ausbildung und
ohne Erfahrung in diesem Bereich. Muss ich einen Einführungslehrgang besuchen?
**Antwort:** Ja. Sie haben drei Jahre ab Aufnahme der Tätigkeit Zeit für 100 Einheiten zu je 50 Minuten (§ 4 Abs 1). Die Frist
läuft noch; wer die Einheiten bis zum dritten Jahrestag nicht hat, hat die Pflicht nicht rechtzeitig erfüllt. -/
theorem frage_einfuehrung_kaernten :
    einfuehrungslehrgang true false ⟨2024, 1, 31⟩ ⟨2026, 1, 31⟩ 0 = .fristLaeuft := by decide

/-- **Frage:** Wie oft muss die Strafregisterbescheinigung für eine Fachkraft in Kärnten erneuert werden?
**Antwort:** Alle vier Jahre (§ 2 Abs 6). Am Jahrestag der letzten Einholung ist die Erneuerung fällig; das ist eine Lesart,
die der Text nicht ausdrücklich bestätigt. -/
theorem frage_strafregister_kaernten :
    strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 4, 30⟩ = some false ∧ strafregisterFaellig ⟨2022, 5, 1⟩ ⟨2026, 5, 1⟩ = some true := by
  decide

/-- **Frage:** Darf eine Wohngemeinschaft in Salzburg mit sieben Betreuungsplätzen betrieben werden?
**Antwort:** Das ist offen. Die Regel sind acht Plätze; unterschritten werden kann die Zahl nur in ländlichen Gebieten mit
örtlichem und fachlichem Bedarf (§ 4 Abs 3 lit a). Mit acht Plätzen ist es zulässig. -/
theorem frage_wg_plaetze_salzburg :
    plaetzeWohngemeinschaft ⟨2026, 6, 1⟩ 7 .offen = some .offen ∧
    plaetzeWohngemeinschaft ⟨2026, 6, 1⟩ 8 .offen = some .ja := by
  decide

/-- **Frage:** Bis wann muss eine Salzburger Wohneinrichtung die Bilanz und den Bericht bei der Landesregierung einreichen?
**Antwort:** Bis spätestens 30. Juni jeden Jahres (§ 17 Abs 2). Ein Eingang am 30. Juni ist rechtzeitig; am 1. und 2. Juli
ist das offen, weil die Verordnung über Wochenenden nichts sagt; am 3. Juli ist es zu spät. -/
theorem frage_abgabe_salzburg :
    abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ 2027 = some .ja ∧
    abgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 7, 3⟩ 2027 = some .nein := by
  decide

/-- **Frage:** Wann tritt die Salzburger Kinder- und Jugendhilfe-Wohnformen-Verordnung in Kraft, wenn sie am 15. Juli
kundgemacht wird?
**Antwort:** Am 1. August, am ersten Tag des Monats nach der Kundmachung (§ 21 Abs 1). -/
theorem frage_inkraft_salzburg :
    inKraftAb ⟨2025, 7, 15⟩ = ⟨2025, 8, 1⟩ := by
  decide

end AustrianLawLean.Fragen.KjhVerordnungenRest
