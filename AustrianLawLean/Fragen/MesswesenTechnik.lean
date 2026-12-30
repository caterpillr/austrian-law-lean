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

/-- **Frage:** Ich habe die Reife- und Diplomprüfung an einer höheren technischen Lehranstalt in Österreich abgelegt und danach 36 Monate
    fachbezogen gearbeitet, im Schnitt 20 Wochenstunden. Kann ich das Zertifizierungsverfahren für den Titel „Ingenieur“ beginnen?
    **Antwort:** Ja. Ob der Titel verliehen wird, entscheidet erst das Fachgespräch (§ 2 Z 1 lit a und b, § 5 Abs 5 IngG 2017). -/
theorem frage_antrag_ja :
    zulassung (.reifeDiplom .ja) ⟨36, 20, .ja, 0⟩ = .ja := by
  decide

/-- **Frage:** Ich habe ein Jahr vor der Reife- und Diplomprüfung und zwei Jahre danach fachbezogen gearbeitet. Reicht das in Österreich für das
    Zertifizierungsverfahren?
    **Antwort:** Offen. Das Gesetz spricht von einer „nachfolgenden“ Praxis von mindestens drei Jahren. Nach dem VwGH zum früheren Ingenieurgesetz 2006 kann
    auch Praxis vor der Prüfung zählen, wenn die gehobenen Kenntnisse schon vorhanden waren; das Modell entscheidet das nicht. Reicht die
    Zeit nach der Prüfung allein, schadet die Praxis davor nicht (§ 2 Z 1 lit b IngG 2017). -/
theorem frage_praxis_vor_pruefung_offen :
    zulassung (.reifeDiplom .ja) ⟨24, 20, .ja, 12⟩ = .offen ∧
    zulassung (.reifeDiplom .ja) ⟨60, 20, .ja, 12⟩ = .ja := by
  decide

/-- **Frage:** Ich habe nach der Reife- und Diplomprüfung 35 Monate fachbezogen gearbeitet, davor nicht. Kann ich in Österreich schon das
    Zertifizierungsverfahren für den Titel „Ingenieur“ beginnen?
    **Antwort:** Nein. Nötig sind mindestens drei Jahre, also 36 Monate (§ 2 Z 1 lit b IngG 2017). -/
theorem frage_zu_kurze_praxis_nein :
    zulassung (.reifeDiplom .ja) ⟨35, 20, .ja, 0⟩ = .nein := by
  decide

/-! ## Bekomme ich den Funktionsanteil der Taxe zurück, wenn ich nicht zum Fachgespräch komme? (§ 9 Abs 2 IngG 2017) -/

/-- **Frage:** Ich habe meinen Termin für das Fachgespräch zum Ingenieurtitel in Österreich erst drei Tage vorher abgesagt, obwohl ich hätte
    kommen können. Bekomme ich den Teil der Taxe zurück, der auf das Fachgespräch entfällt?
    **Antwort:** Nein, er verfällt. Die Absage muss mindestens eine Woche vor dem Termin mitgeteilt sein (§ 9 Abs 2 Satz 3 IngG 2017). -/
theorem frage_taxe_verfaellt_nein :
    rueckzahlung 50000 false true 3 .nein = .verfallen := by
  decide

/-- **Frage:** Ich konnte ohne mein Verschulden nicht zum Fachgespräch für den Ingenieurtitel in Österreich kommen und habe erst drei Tage
    vorher abgesagt. Bekomme ich den Teil der Taxe zurück, der auf das Fachgespräch entfällt?
    **Antwort:** Ja (§ 9 Abs 2 Satz 3 IngG 2017). Im land- und forstwirtschaftlichen Verfahren nach § 6 ist das die Hälfte der Taxe (§ 3 IngG-DV
    2018): bei 1 000 Euro Taxe also 500 Euro. -/
theorem frage_taxe_ohne_verschulden_ja :
    rueckzahlung 50000 false true 3 .ja = .betrag 50000 := by
  decide

/-! ## Darf ich mich „Ing.“ nennen, ohne den Titel zu haben? (§ 12 IngG 2017) -/

/-- **Frage:** Darf ich mich in Österreich „Ingenieur“ nennen, ohne dazu berechtigt zu sein?
    **Antwort:** Nein. Das ist eine Verwaltungsübertretung mit einer Geldstrafe von 200 Euro bis zu 15 000 Euro (§ 12 Z 1 IngG 2017). -/
theorem frage_ing_ohne_titel_strafbar :
    verstossWertung .fuehrenOhneBerechtigung .nein .nein false = .ja ∧
    strafrahmenCent = (20000, 1500000) := by
  decide

/-! ## Wie hoch ist die Zertifizierungstaxe, und wohin geht sie? (§ 3 IngG-DV 2018, Verfahren nach § 6 IngG 2017) -/

/-- **Frage:** Der Referenzbetrag des Gehaltsgesetzes wäre 10 000,01 Euro. Zahle ich in Österreich für das land- und forstwirtschaftliche
    Zertifizierungsverfahren dann 1 010 Euro?
    **Antwort:** Ja. Die Taxe ist ein Zehntel des Referenzbetrags, aufgerundet auf den nächsthöheren Zehnerbetrag (§ 3 Satz 1 IngG-DV 2018). Der
    Betrag ist nur ein Rechenbeispiel; den geltenden Referenzbetrag nennt das Modell nicht. -/
theorem frage_taxe_hoehe :
    AustrianLawLean.IngG.Durchfuehrung2018.taxe 1000001 = 101000 := by
  decide

/-- **Frage:** Ich zahle in Österreich 1 000 Euro Taxe für das land- und forstwirtschaftliche Zertifizierungsverfahren zum Ingenieurtitel.
    Bekommen die beiden Mitglieder der Kommission davon zusammen die Hälfte?
    **Antwort:** Ja, je 250 Euro. 450 Euro gehen an die Hochschule für Agrar- und Umweltpädagogik, 50 Euro in eine Rückstellung (§ 3 Satz 2 bis 4
    IngG-DV 2018). -/
theorem frage_taxe_aufteilung :
    AustrianLawLean.IngG.Durchfuehrung2018.funktionsanteil 100000 = 50000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.funktion_je_mitglied 100000 = 25000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.hochschulanteil 100000 = 45000 ∧
    AustrianLawLean.IngG.Durchfuehrung2018.rueckstellung 100000 = 5000 := by
  decide

end AustrianLawLean.Fragen.MesswesenTechnik
