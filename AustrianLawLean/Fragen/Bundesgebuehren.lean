import AustrianLawLean.VfGG.Eingabengebuehr
import AustrianLawLean.VwGG.Eingabengebuehr
import AustrianLawLean.GebG.Eingaben
import AustrianLawLean.BVwAbgV.Tarif
import AustrianLawLean.BAO.Verwaltungskostenbeitrag
import AustrianLawLean.FSchStG.Steuer

/-!
# Fragen: Bundesgebühren und Bundesabgaben

Beispielfragen an die Module von AP 124 (Eingabengebühren bei VfGH und VwGH, Eingaben und Beilagen nach dem Gebührengesetz, Bundesverwaltungsabgaben, Verwaltungskostenbeitrag für den Auskunftsbescheid, Feuerschutzsteuer).
Die Antworten gelten im Modell (siehe Dateikopf der Module; die Wirkung einer verspäteten Verfahrenshilfe und die Rundung der Feuerschutzsteuer sind Lesarten), Stand 7.12.2026. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: fünf Fragen zu Bundesgebühren (Revision beim VwGH, verspätete Verfahrenshilfe beim VfGH, Eingabe und Verwaltungsabgabe, Auskunftsbescheid, Feuerschutzsteuer) | `frage_revision_vwgh`, `frage_verfahrenshilfe_spaet`, `frage_eingabe_und_verwaltungsabgabe`, `frage_auskunftsbescheid`, `frage_feuerschutzsteuer`

namespace AustrianLawLean.Fragen.Bundesgebuehren

/-! ## Eine Revision beim Verwaltungsgerichtshof -/

open VwGG.Eingabengebuehr in
/-- **Frage:** Ich bin eine Privatperson und erhebe am 4. Mai 2026 eine Revision an den Verwaltungsgerichtshof. Muss ich eine Eingabengebühr zahlen?
    **Antwort:** Ja: Für Revisionen beträgt die Gebühr nach § 24a VwGG seit 1. Juli 2025 340 Euro (bis 30. Juni 2025 waren es 240 Euro). Eine Gebietskörperschaft wäre befreit. -/
theorem frage_revision_vwgh :
    gebuehr .revision .privat .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision .gebietskoerperschaft .keine ⟨2026, 5, 4⟩ = .befreit .gebietskoerperschaft := by
  decide

/-! ## Verfahrenshilfe beim Verfassungsgerichtshof -/

open VfGG.Eingabengebuehr in
/-- **Frage:** Ich habe am 4. Mai 2026 einen Antrag nach § 15 VfGG beim Verfassungsgerichtshof überreicht und erst am 5. Mai 2026 Verfahrenshilfe beantragt, die bewilligt wurde. Bin ich von der Eingabengebühr befreit?
    **Antwort:** Nein: Nach dem Modell (Lesart; VfGH G274/2016: die Verfahrenshilfe ist spätestens mit der Überreichung zu beantragen) zahlt, wer sie erst nach der Überreichung beantragt, 340 Euro. Wer sie am 4. Mai beantragt hätte, wäre einstweilen befreit. -/
theorem frage_verfahrenshilfe_spaet :
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 5, 5⟩ true) ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .antragNachParagraf15 .privat (.bewilligt ⟨2026, 5, 4⟩ true) ⟨2026, 5, 4⟩ = .einstweilenBefreit 340 := by
  decide

/-! ## Ein Ansuchen bei einer Bundesbehörde: Eingabengebühr und Verwaltungsabgabe -/

/-- **Frage:** Ich beantrage bei einer Bundesbehörde eine Bewilligung in meinem eigenen Interesse, ohne Beilagen. Muss ich neben der Eingabengebühr nach dem Gebührengesetz auch eine Bundesverwaltungsabgabe zahlen?
    **Antwort:** Ja: Die Eingabengebühr beträgt 21 Euro (Tarifpost 6 Abs 1 GebG), die Verwaltungsabgabe für den Bewilligungsbescheid 6,50 Euro (Tarifpost 1 BVwAbgV); die Eingabengebühr ist keine Bundesverwaltungsabgabe (VwGH Ra 2017/16/0122), beide fallen nebeneinander an. -/
theorem frage_eingabe_und_verwaltungsabgabe :
    GebG.Eingaben.gebuehr ⟨.einfach, true, none, 1⟩ [] = .gebuehr 21 0 ∧
    BVwAbgV.Tarif.abgabe (BVwAbgV.Tarif.gewoehnlich ⟨.bewilligung, 1⟩) = .abgabe 650 := by
  decide

/-! ## Der Verwaltungskostenbeitrag für einen Auskunftsbescheid -/

open BAO.Verwaltungskostenbeitrag in
/-- **Frage:** Mein Unternehmen hat 600 000 Euro Umsatz in den zwölf Monaten vor dem letzten Abschlussstichtag und ist nicht Teil eines Konzerns. Ich beantrage einen Auskunftsbescheid nach § 118 BAO. Muss ich 3 000 Euro Verwaltungskostenbeitrag zahlen?
    **Antwort:** Ja: Über 400 000 Euro Umsatz sind es 3 000 Euro (§ 118 Abs 10 lit b BAO); 500 Euro nur, wenn der Antrag zurückgewiesen, als zurückgenommen erklärt oder vor Beginn der Bearbeitung zurückgenommen wird (Abs 11). Ein mangelhafter Bescheid ändert den Beitrag nicht (VwGH Ro 2024/15/0020). -/
theorem frage_auskunftsbescheid :
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich false) [⟨60000000, false⟩] = 300000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL .zurueckgewiesen [⟨60000000, false⟩] = 50000 ∧
    verwaltungskostenbeitrag SCHWELLEN_AKTUELL (.sachlich true) [⟨60000000, false⟩] = 300000 := by
  decide

/-! ## Die Feuerschutzsteuer einer Versicherung -/

open FSchStG.Steuer in
/-- **Frage:** Ich bin Versicherer und habe im Dezember 2026 für eine Feuerversicherung eines Hauses im Inland 1 000 Euro Prämie entgegengenommen. Schulde ich 80 Euro Feuerschutzsteuer?
    **Antwort:** Ja: Die Steuer beträgt 8 vH des Versicherungsentgelts (§ 4 FSchStG), in der Fassung bis 2026 wie 2027 und ab 2028. Liegen die versicherten Gegenstände nicht im Inland, unterliegt die Entgegennahme der Steuer nicht. -/
theorem frage_feuerschutzsteuer :
    steuer (fassung ⟨2026, 12, 15⟩) true false (.ganz 100000) = .steuer 8000 ∧
    steuer (fassung ⟨2027, 1, 15⟩) true false (.ganz 100000) = .steuer 8000 ∧
    steuer (fassung ⟨2026, 12, 15⟩) false false (.ganz 100000) = .nichtSteuerbar .nichtImInland := by
  decide

end AustrianLawLean.Fragen.Bundesgebuehren
