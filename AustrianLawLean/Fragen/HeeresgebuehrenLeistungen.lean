import AustrianLawLean.HGG.Sachleistungen
import AustrianLawLean.HGG.Gesundheit
import AustrianLawLean.HGG.Pflichten

/-!
# Fragen: Heeresgebühren, Leistungen und Pflichten

Beispielfragen zu `HGG/Sachleistungen.lean`, `HGG/Gesundheit.lean` und `HGG/Pflichten.lean` (Heeresgebührengesetz 2001). Die
Antworten gelten im Modell (siehe Dateikopf der Module) für Tage im Jahr 2026 und später. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeeresgebuehrenLeistungen

open Grundlagen
open Grundlagen.Wertung.Wertung (ja nein offen)

open HGG.Sachleistungen in
/-- **Frage:** Ich habe eine bundesweite Netzkarte vom Bundesheer. Kann ich daneben noch die übliche Fahrtkostenvergütung nach § 7 für meine Heimfahrten verlangen (nicht der Sonderfall nach § 7 Abs 1 Z 2)?
    **Antwort:** Nein, mit der Netzkarte gelten die Fahrtansprüche nach §§ 7 und 8 als abgegolten; ausgenommen sind nur die Ansprüche nach § 7 Abs 1 Z 2 und § 8 Abs 5 (§ 8a HGG 2001). -/
theorem frage_netzkarte :
    abgegolten ⟨2026, 7, 1⟩ true .verguetungP7 = some true ∧ abgegolten ⟨2026, 7, 1⟩ true .verguetungP7Abs1Z2 = some false ∧ abgegolten ⟨2026, 7, 1⟩ true .freifahrtP8 = some true ∧
    abgegolten ⟨2026, 7, 1⟩ true .freifahrtP8Abs5 = some false := by
  decide

open HGG.Sachleistungen in
/-- **Frage:** Ich habe früher schon Grundwehrdienst geleistet und trete ihn erneut an. Bekomme ich wieder die Sachen zur Pflege der Kleidung?
    **Antwort:** Nein, die gibt es nur beim erstmaligen Antritt des Grundwehrdienstes oder Ausbildungsdienstes (§ 12 Abs 2 letzter Satz HGG 2001). Gegenstände für den sonstigen persönlichen Bedarf können nach militärischem Interesse weiter ausgegeben werden. -/
theorem frage_pflegemittel_zweimal :
    pflegegegenstaende ⟨2026, 7, 1⟩ true false ja = some nein ∧ bedarfsgegenstaende ⟨2026, 7, 1⟩ ja = some ja := by decide

open HGG.Sachleistungen in
/-- **Frage:** Gegen mich wurde wegen einer Handlung im Dienst Anzeige erstattet, und ich wurde im August 2026 freigesprochen. Zahlt der Bund meine notwendigen Anwaltskosten von 20 000 Euro ganz, wenn für die Grenze der seit 1. Juli 2026 geltende Bezugsansatz maßgeblich ist?
    **Antwort:** Nein, nur bis zum Dreifachen des Bezugsansatzes, 2026 also 10 567,05 Euro, soweit die Kosten notwendig und nachgewiesen sind und ein Antrag gestellt wird (§ 17 Abs 4 HGG 2001). -/
theorem frage_verteidigungskosten :
    verteidigungskosten ⟨2026, 7, 1⟩ true true .freispruch 2000000 HGG.Bezuege.feststellung2026.bezugsansatz = some 1056705 := by
  decide

open HGG.Gesundheit in
/-- **Frage:** Ich gehe während des Grundwehrdienstes in meiner Freizeit zu meinem Privatarzt. Die Militärärzte könnten mich auch behandeln, und ich habe keine schriftliche Zustimmung. Bekomme ich das bezahlt?
    **Antwort:** Nein, diese Kosten sind selbst zu tragen, wenn keine schriftliche Zustimmung der militärischen Dienststelle vorliegt (§ 19 Abs 2 Z 1 und Abs 4 HGG 2001). Die Behandlung ist trotzdem zu melden. -/
theorem frage_privatarzt_freizeit :
    extern ⟨2026, 7, 1⟩ none true false = some true ∧ bundErsetztAbs2 ⟨2026, 7, 1⟩ none true false (some 3000) 5000 = some 0 ∧ meldepflicht ⟨2026, 7, 1⟩ none true = some true := by
  decide

open HGG.Gesundheit in
/-- **Frage:** Der Militärarzt hat im Grundwehrdienst einen Zahnersatz festgestellt. Ich wurde am 30. November 2026 entlassen. Kann ich ihn im Juli 2027 noch geltend machen?
    **Antwort:** Nein, die sechs Monate sind spätestens am 31. Mai 2027 abgelaufen (§ 18 Abs 4 HGG 2001). -/
theorem frage_zahnersatz :
    zahnersatzRechtzeitig none true ⟨2026, 11, 30⟩ ⟨2027, 7, 1⟩ = some nein := by decide +kernel

open HGG.Pflichten in
/-- **Frage:** Ich habe keinen Antrag gestellt; die Behörde erfährt erst vier Monate nach meinem Einrücken von selbst, dass mir Familienunterhalt zusteht. Bekomme ich ihn rückwirkend ab dem Einrücken?
    **Antwort:** Nein, erst ab dem Monatsersten nach ihrer Kenntnis (§ 33 Abs 2 HGG 2001); bei einem Antritt am 7. September 2026 und Kenntnis am 8. Jänner 2027 ab 1. Februar 2027. -/
theorem frage_kenntnis_spaet :
    beginnVonAmtsWegen ⟨2026, 9, 7⟩ ⟨2027, 1, 8⟩ .familienunterhalt = some ⟨2027, 2, 1⟩ := by decide +kernel

open HGG.Pflichten in
/-- **Frage:** Ich habe eine Änderung, die meine Wohnkostenbeihilfe betrifft, erst drei Wochen, nachdem ich davon erfahren habe, gemeldet. Ist das noch rechtzeitig?
    **Antwort:** Nein, spätestens binnen zwei Wochen nach Kenntnis (§ 34 Abs 1 HGG 2001); bei Verletzung dieser Pflicht droht eine Geldstrafe bis zu 700 Euro, wenn die Tat nicht gerichtlich strafbar ist (§ 50). -/
theorem frage_meldung_zu_spaet :
    mitteilungInHoechstfrist ⟨2027, 6, 1⟩ ⟨2027, 6, 22⟩ = some nein ∧ hoechststrafe ⟨2027, 6, 22⟩ .mitteilung nein = some 70000 := by
  decide +kernel

open HGG.Pflichten in
/-- **Frage:** Ich bin seit 14 Monaten im Ausbildungsdienst. Zahlt der Bund für mich in eine Betriebliche Vorsorgekasse ein?
    **Antwort:** Ja, ab dem 13. Monat 1,53 vH der in § 49b HGG 2001 genannten Bezüge; bei 1 000 Euro Bemessungsbetrag sind das 15,30 Euro im Monat. -/
theorem frage_vorsorgekasse :
    vorsorgebeitrag ⟨2027, 5, 2⟩ (some ⟨2026, 3, 2⟩) ⟨100000, 0, 0, 0, 0, 0, 0, 0⟩ = some 1530 := by decide +kernel

end AustrianLawLean.Fragen.HeeresgebuehrenLeistungen
