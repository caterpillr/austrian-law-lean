import AustrianLawLean.IngG.Ingenieurgesetz2017
import AustrianLawLean.IngG.Durchfuehrung2018

/-!
# Fragen: Ingenieurtitel und Zertifizierung (Ingenieurgesetz 2017 und seine Durchführungsverordnung)

Beispielfragen an die Module zum Ingenieurgesetz 2017 und zur Durchführungsverordnung 2018. Die Antworten gelten
im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MesswesenTechnik

open AustrianLawLean.IngG.Ingenieurgesetz2017
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Darf ich das Zertifizierungsverfahren für den Titel „Ingenieur“ beginnen? (§ 2 IngG 2017) -/

/-- Ja. Ich habe eine Reifeprüfung an einer höheren technischen Lehranstalt in Österreich abgelegt und danach 36 Monate fachbezogene Praxis mit durchschnittlich 20 Wochenstunden gemacht. Dann dürfen Sie das Verfahren beginnen; ob der Titel verliehen wird, entscheidet erst das Fachgespräch (§ 2 Z 1 lit a und b, § 5 Abs 5). -/
theorem frage_antrag_ja :
    zulassung (.reifeDiplom .ja) ⟨36, 20, .ja, 0⟩ = .ja := by
  decide

/-- Offen. Ich habe ein Jahr vor der Reifeprüfung und zwei Jahre danach Praxis gemacht. Der Wortlaut sagt „nachfolgenden“; nach dem VwGH (zum Ingenieurgesetz 2006) kann auch Praxis vor der Prüfung zählen, wenn die gehobenen Kenntnisse schon vorhanden waren. Das Modell entscheidet das nicht (§ 2 Z 1 lit b). Reicht die Zeit nach der Prüfung allein, schadet die Praxis davor nicht. -/
theorem frage_praxis_vor_pruefung_offen :
    zulassung (.reifeDiplom .ja) ⟨24, 20, .ja, 12⟩ = .offen ∧
    zulassung (.reifeDiplom .ja) ⟨60, 20, .ja, 12⟩ = .ja := by
  decide

/-- Nein. Ich habe nur 35 Monate Praxis, also keine drei Jahre (§ 2 Z 1 lit b). -/
theorem frage_zu_kurze_praxis_nein :
    zulassung (.reifeDiplom .ja) ⟨35, 20, .ja, 0⟩ = .nein := by
  decide

/-! ## Bekomme ich den Funktionsanteil der Taxe zurück, wenn ich nicht zum Fachgespräch komme? (§ 9 Abs 2 IngG 2017) -/

/-- Nein, der Betrag verfällt. Ich habe den Termin des Fachgesprächs versäumt und drei Tage vorher abgesagt, und die Teilnahme war für mich möglich (§ 9 Abs 2 Satz 3: mindestens eine Woche vorher). -/
theorem frage_taxe_verfaellt_nein :
    rueckzahlung 50000 false true 3 .nein = .verfallen := by
  decide

/-- Ja, den Funktionsanteil. Ich habe den Termin versäumt, aber ohne mein Verschulden nicht teilnehmen können (§ 9 Abs 2 Satz 3). Im Verfahren nach § 6 ist der Anteil die Hälfte der Taxe (§ 3 IngG-DV 2018): bei 1 000 Euro Taxe bekomme ich 500 Euro zurück. -/
theorem frage_taxe_ohne_verschulden_ja :
    rueckzahlung 50000 false true 3 .ja = .betrag 50000 := by
  decide

/-! ## Darf ich mich „Ing.“ nennen, ohne den Titel zu haben? (§ 12 IngG 2017) -/

/-- Nein. Wer die Bezeichnung „Ingenieur“ ohne Berechtigung führt, begeht eine Verwaltungsübertretung und wird von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 200 Euro bis zu 15 000 Euro bestraft (§ 12 Z 1). -/
theorem frage_ing_ohne_titel_strafbar :
    verstossWertung .fuehrenOhneBerechtigung .nein .nein false = .ja ∧
    strafrahmenCent = (20000, 1500000) := by
  decide

/-! ## Wie hoch ist die Zertifizierungstaxe, und wohin geht sie? (§ 3 IngG-DV 2018, Verfahren nach § 6 IngG 2017) -/

/-- Ein Zehntel des Referenzbetrags, aufgerundet auf den nächsthöheren Zehnerbetrag (§ 3 Satz 1 IngG-DV 2018). Ja, bei einem Referenzbetrag von 10 000,01 Euro sind es 1 010 Euro; der Referenzbetrag steht nicht im Modell. -/
theorem frage_taxe_hoehe :
    AustrianLawLean.IngG.Durchfuehrung2018.taxe 1000001 = 101000 := by
  decide

/-- Ja, bei 1 000 Euro Taxe gehen 500 Euro als Funktionsentschädigung an die Kommission (je Mitglied 250 Euro), 450 Euro an die Hochschule und 50 Euro in die Rückstellung (§ 3 Satz 2 bis 4 IngG-DV 2018). -/
theorem frage_taxe_aufteilung :
    AustrianLawLean.IngG.Durchfuehrung2018.funktionsanteil 100000 = 50000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.funktion_je_mitglied 100000 = 25000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.hochschulanteil 100000 = 45000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.rueckstellung 100000 = 5000 := by
  decide

end AustrianLawLean.Fragen.MesswesenTechnik
