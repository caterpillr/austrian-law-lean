import AustrianLawLean.ARG.BetriebsvereinbarungAusnahme12b
import AustrianLawLean.ARG.SchichtUndErsatzruhe5
import AustrianLawLean.ARG.MaerkteMessen16

/-!
# Fragen: Sonntagsarbeit im Alltag

Beispielfragen zu den Modulen über das Arbeitsruhegesetz (`ARG`). Die Antworten gelten im Modell. Kollektivvertrag, Betriebsvereinbarung,
Verordnungen und das Dienstrecht können anderes vorsehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SonntagsarbeitImAlltag

open AustrianLawLean.ARG
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihre Firma hat keinen Betriebsrat und vereinbart mit Ihnen schriftlich Sonntagsarbeit für vorübergehenden Mehrbedarf. Dürfen Sie
    dennoch ablehnen?
    **Antwort:** Ja, ohne Angabe von Gründen, und Sie dürfen deswegen nicht benachteiligt werden. Werden Sie deswegen gekündigt, klagen Sie
    binnen zwei Wochen ab Zugang. Für Verkaufstätigkeiten gilt diese Ausnahme gar nicht (§ 12b ARG). -/
theorem frage_sonntag_ohne_betriebsrat :
    BetriebsvereinbarungAusnahme12b.ablehnungsrecht (.ohneBetriebsrat true) = .ja ∧
    BetriebsvereinbarungAusnahme12b.benachteiligungVerboten (.ohneBetriebsrat true) true true = .ja ∧
    BetriebsvereinbarungAusnahme12b.anfechtungRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ = .ja ∧
    BetriebsvereinbarungAusnahme12b.ausnahme { BetriebsvereinbarungAusnahme12b.standard with verkaufstaetigkeit := true } = some .nein := by
  decide +kernel

/-- **Frage:** Sie arbeiten in einem Geschäft. Müssen Sie am Dienstag, dem 8. Dezember 2026, arbeiten?
    **Antwort:** Nein. Sie dürfen die Arbeit an diesem Tag ohne Angabe von Gründen ablehnen. Wegen der Weigerung darf man Sie nicht
    benachteiligen (§ 13a ARG). -/
theorem frage_achter_dezember_ablehnen :
    BetriebsvereinbarungAusnahme12b.achterDezember ⟨2026, 12, 8⟩ true true true = some false ∧
    BetriebsvereinbarungAusnahme12b.dezemberBenachteiligungVerboten true true = true := by
  decide +kernel

/-- **Frage:** Sie haben am Sonntag von 8 bis 14 Uhr gearbeitet und beginnen wieder am Montag um 6 Uhr. Bekommen Sie dafür Freizeit?
    **Antwort:** Ja. In der folgenden Arbeitswoche stehen Ihnen sechs Stunden Ersatzruhe zu, die auf die Arbeitszeit zählen. Das Entgelt für
    diese ausgefallene Zeit bleibt (§§ 6 und 9 ARG). -/
theorem frage_sonntag_ersatzruhe :
    Wochenruhe.ersatzruheMinuten 3240 [(1920, 2280)] = 6 * 60 ∧
    SchichtUndErsatzruhe5.ausfallEntgelt false true 10000 = some 10000 := by
  decide

/-- **Frage:** Darf Ihr Chef mit Ihnen Rufbereitschaft an jedem Wochenende vereinbaren?
    **Antwort:** Nein. Rufbereitschaft außerhalb der Arbeitszeit darf nur während zwei wöchentlicher Ruhezeiten im Monat vereinbart werden
    (§ 6a ARG). -/
theorem frage_rufbereitschaft_wochenenden :
    SchichtUndErsatzruhe5.rufbereitschaftOk 4 = false ∧ SchichtUndErsatzruhe5.rufbereitschaftOk 2 = true := by
  decide

/-- **Frage:** Darf der Supermarkt im Bahnhof am Sonntag Leute beschäftigen?
    **Antwort:** Nicht unbedingt. Erlaubt ist es für Lebensmittel, Reiseandenken, notwendigen Reisebedarf und Trafikwaren. Die Fläche dafür darf
    ohne Verordnung 80 Quadratmeter nicht übersteigen, und das Geschäft darf nur über den Bahnhof zugänglich sein (§ 18 ARG). -/
theorem frage_bahnhof_supermarkt :
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 80 none true = true ∧
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 400 none true = false ∧
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 80 none false = false ∧
    MaerkteMessen16.verkaufOk .bahnhof .sonstige 80 none true = false := by
  decide

end AustrianLawLean.Fragen.SonntagsarbeitImAlltag
