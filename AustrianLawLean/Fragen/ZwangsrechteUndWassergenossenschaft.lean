import AustrianLawLean.WRG.Zwangsrechte60
import AustrianLawLean.WRG.ErloeschenBetreten70
import AustrianLawLean.WRG.Mitgliedschaft80

/-!
# Fragen: Zwangsrechte am Grundstück und Wassergenossenschaft (§§ 60 bis 86 WRG)

Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZwangsrechteUndWassergenossenschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Zwangsrechte60
open AustrianLawLean.WRG.ErloeschenBetreten70
open AustrianLawLean.WRG.Mitgliedschaft80
open AustrianLawLean.WRG.Wassergenossenschaft73

/-- **Frage:** Ich habe ein Haus gekauft, dessen Grundstück in eine Wassergenossenschaft einbezogen ist. Bin ich Mitglied, und zahle ich auch alte Rückstände?
    **Antwort:** Ja, Sie werden mit dem Erwerb automatisch Mitglied und zahlen die Beiträge ab dann. Die Verpflichtung ist eine Grundlast am Grundstück, mit Vorrang bis zum Betrag dreijähriger Rückstände. Ob Sie für davor fällige Beiträge auch persönlich haften, sagt das Gesetz nicht. -/
theorem frage_hauskauf_wassergenossenschaft :
    wrg_erwerberWirdMitglied .genossenschaft true false = true ∧ wrg_erwerberSchuldetPersoenlich ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    wrg_erwerberSchuldetPersoenlich ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ wrg_bevorrechteterBetrag 500 300 = 300 := by decide

/-- **Frage:** Kann ich aus der Wassergenossenschaft austreten, wenn ich nichts davon habe?
    **Antwort:** Nicht unbedingt. Einvernehmlich geht es immer, bei Zwangsgenossenschaften mit Zustimmung der Behörde. Verlangen können Sie es nur, wenn nach genügender Zeit kein wesentlicher Vorteil entstanden ist und der Genossenschaft durch Ihr Ausscheiden kein überwiegender Nachteil entsteht. -/
theorem frage_austritt_aus_genossenschaft :
    wrg_einvernehmlichesAusscheiden true false false = true ∧ wrg_einvernehmlichesAusscheiden true true false = false ∧
    wrg_anspruchAufAusscheiden true .ja .nein .nein = .ja ∧ wrg_anspruchAufAusscheiden true .ja .nein .ja = .nein ∧ wrg_anspruchAufAusscheiden true .ja .ja .nein = .nein := by decide

/-- **Frage:** Jemand will für eine Wasseranlage eine Leitung durch mein Grundstück legen. Muss ich das dulden?
    **Antwort:** Nicht unbedingt. Vorübergehend dürfen Ihr Grund zum Bauen betreten und benutzt werden, aber nur soweit das unbedingt notwendig ist. Eine dauernde Leitung braucht Ihre Zustimmung oder ein Zwangsrecht der Behörde. Ein Zwangsrecht gibt es nur ohne gütliche Einigung, gegen Entschädigung und bei überwiegenden Vorteilen im allgemeinen Interesse. -/
theorem frage_leitung_ueber_mein_grundstueck :
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja false false .nein = .ja ∧
    wrg_duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja true false .ja = .nein ∧
    wrg_massnahmeNach63 .ja .b wrg_beispielLage63 = .ja ∧ wrg_massnahmeNach63 (wrg_nach60Erfuellt .ja true false false) .b wrg_beispielLage63 = .nein := by decide

/-- **Frage:** Nach Bauarbeiten auf meinem Grundstück ist ein Schaden geblieben. Bekomme ich Ersatz, und bis wann muss ich mich melden?
    **Antwort:** Ja, Vermögensschäden durch das Dulden nach § 72 sind zu ersetzen, außer Sie müssten die Nutzung ohnehin unentgeltlich gestatten. Machen Sie den Anspruch binnen drei Monaten ab Kenntnis vom Schaden bei der Wasserrechtsbehörde geltend, sonst verlieren Sie ihn. -/
theorem frage_ersatz_nach_betreten :
    wrg_ersatz72 true false = true ∧ wrg_ersatz72 true true = false ∧ wrg_ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 11⟩ none = .ja ∧
    wrg_ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 12⟩ none = .nein := by decide

/-- **Frage:** Die Feuerwehr hat für einen Brand Wasser aus meinem Teich gepumpt. Durfte sie das?
    **Antwort:** Ja, wenn der Bürgermeister den Kommandanten ermächtigt hat und man die Weisung der Bezirksverwaltungsbehörde wegen Gefahr im Verzug nicht abwarten konnte. Eine Entschädigung gibt es nur bei erheblichem Schaden, von der begünstigten Gemeinde oder Ortschaft. Melden Sie den Anspruch binnen drei Monaten nach dem Schaden bei der Bezirksverwaltungsbehörde. -/
theorem frage_feuerwehr_pumpt_teich :
    wrg_notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true false .keineAusnahme .ja = .ja ∧
    wrg_notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true true .keineAusnahme .ja = .nein ∧
    wrg_anspruchNotnutzung true .ja = .ja ∧ wrg_anspruchNotnutzung true .nein = .nein ∧ wrg_notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ none = .ja := by decide

end AustrianLawLean.Fragen.ZwangsrechteUndWassergenossenschaft
