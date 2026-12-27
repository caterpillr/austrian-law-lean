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

/-- **Frage:** Ihre Firma hat keinen Betriebsrat und vereinbart mit Ihnen schriftlich befristete Sonntagsarbeit für vorübergehenden Mehrbedarf.
    Dürfen Sie dennoch ablehnen?
    **Antwort:** Ja. Sie dürfen ohne Angabe von Gründen ablehnen und deswegen nicht benachteiligt werden. Kündigt man Sie deswegen, klagen Sie
    binnen zwei Wochen ab Zugang. Für Verkaufsarbeit gibt es diese Ausnahme gar nicht. -/
theorem frage_sonntag_ohne_betriebsrat :
    BetriebsvereinbarungAusnahme12b.ablehnungsrecht ⟨2026, 9, 6⟩ (.ohneBetriebsrat true) = .ja ∧
    BetriebsvereinbarungAusnahme12b.benachteiligungVerboten ⟨2026, 9, 6⟩ (.ohneBetriebsrat true) true true = .ja ∧
    BetriebsvereinbarungAusnahme12b.anfechtungRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ = .ja ∧
    BetriebsvereinbarungAusnahme12b.ausnahme { BetriebsvereinbarungAusnahme12b.standard with verkaufstaetigkeit := true } = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind erwachsen und arbeiten im Verkauf. Müssen Sie am Dienstag, dem 8. Dezember 2026, beim gewöhnlichen Verkauf mitarbeiten?
    **Antwort:** Nein. Sie dürfen die Arbeit an diesem Tag ohne Angabe von Gründen ablehnen. Wegen der Weigerung darf man Sie nicht
    benachteiligen. Bei einem Notfall gelten andere Regeln. -/
theorem frage_achter_dezember_ablehnen :
    BetriebsvereinbarungAusnahme12b.achterDezember ⟨2026, 12, 8⟩ true true true = some false ∧
    BetriebsvereinbarungAusnahme12b.dezemberBenachteiligungVerboten true true = true := by
  decide +kernel

/-- **Frage:** Ihr Sonntag wäre eigentlich frei gewesen. Sie haben von 8 bis 14 Uhr gearbeitet und beginnen wieder am Montag um 6 Uhr. Bekommen
    Sie dafür Freizeit?
    **Antwort:** Ja. In der folgenden Arbeitswoche stehen Ihnen sechs Stunden Ersatzruhe zu. Diese Zeit zählt zur Wochenarbeitszeit, und Ihr
    Entgelt dafür bleibt. -/
theorem frage_sonntag_ersatzruhe :
    Wochenruhe.ersatzruheMinuten 3240 [(1920, 2280)] = 6 * 60 ∧
    Wochenruhe.restArbeitszeit (38 * 60) (6 * 60) = 32 * 60 ∧
    SchichtUndErsatzruhe5.ausfallEntgelt false true 10000 = some 10000 := by
  decide

/-- **Frage:** Darf Ihr Chef mit Ihnen Rufbereitschaft an jedem Wochenende vereinbaren?
    **Antwort:** Nein. Außerhalb der Arbeitszeit ist Rufbereitschaft nur während zwei wöchentlicher Ruhezeiten im Monat erlaubt. -/
theorem frage_rufbereitschaft_wochenenden :
    SchichtUndErsatzruhe5.rufbereitschaftOk 4 = false ∧ SchichtUndErsatzruhe5.rufbereitschaftOk 2 = true := by
  decide

/-- **Frage:** Darf der Supermarkt im Bahnhof am Sonntag Leute beschäftigen?
    **Antwort:** Nicht unbedingt. Erlaubt ist es für Lebensmittel, Reiseandenken, notwendigen Reisebedarf und Trafikwaren. Die Fläche dafür darf
    ohne Verordnung 80 Quadratmeter nicht übersteigen. Und das Geschäft darf nur über den Bahnhof zugänglich sein. -/
theorem frage_bahnhof_supermarkt :
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 80 none true = true ∧
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 400 none true = false ∧
    MaerkteMessen16.verkaufOk .bahnhof .lebensmittel 80 none false = false ∧
    MaerkteMessen16.verkaufOk .bahnhof .sonstige 80 none true = false := by
  decide

end AustrianLawLean.Fragen.SonntagsarbeitImAlltag
