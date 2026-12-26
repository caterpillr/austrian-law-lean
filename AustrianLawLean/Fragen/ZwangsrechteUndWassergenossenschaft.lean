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

/-- **Frage:** Ich habe ein Haus gekauft, dessen Grundstück in eine Wassergenossenschaft einbezogen ist. Bin ich Mitglied?
    **Antwort:** Ja, Sie werden mit dem Erwerb automatisch Mitglied und zahlen die Beiträge ab dann. Die Verpflichtung ist eine Grundlast am Grundstück, mit Vorrang bis zum Betrag dreijähriger Rückstände. -/
theorem frage_hauskauf_wassergenossenschaft :
    erwerberWirdMitglied .genossenschaft true false = true ∧ erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    bevorrechteterBetrag 500 300 = 300 := by decide

/-- **Frage:** Muss ich nach dem Kauf auch die alten Rückstände des Verkäufers selbst zahlen?
    **Antwort:** Offen. Das Gesetz sagt nur, dass die Beitragspflicht am Grundstück lastet, nicht, ob Sie dafür auch persönlich haften. Ein früher ausgeschiedenes Grundstück haftet übrigens für uneinbringliche Schulden der Genossenschaft weiter, auch wenn der Eigentümer wechselt. -/
theorem frage_hauskauf_alte_rueckstaende :
    erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    haftungNachEigentuemerwechsel true 1000 25 100 = some 250 := by decide

/-- **Frage:** Kann ich aus der Wassergenossenschaft austreten, wenn ich nichts davon habe?
    **Antwort:** Nicht unbedingt. Einvernehmlich ist es möglich, bei Zwangsgenossenschaften nur mit Zustimmung der Behörde. Gegen den Willen der Genossenschaft geht es nur, wenn Sie trotz genügender Zeit keinen wesentlichen Vorteil hatten und Ihr Ausscheiden ihr nicht überwiegend schadet. -/
theorem frage_austritt_aus_genossenschaft :
    einvernehmlichesAusscheiden true false false = true ∧ einvernehmlichesAusscheiden true true false = false ∧
    anspruchAufAusscheiden true .ja .nein .nein = .ja ∧ anspruchAufAusscheiden true .ja .nein .ja = .nein ∧ anspruchAufAusscheiden true .ja .ja .nein = .nein := by decide

/-- **Frage:** Jemand will für eine Wasseranlage eine Leitung durch mein Grundstück legen. Muss ich das dulden?
    **Antwort:** Nicht unbedingt. Zum Bauen darf man Ihr Grundstück vorübergehend benutzen, soweit das unbedingt nötig ist. Eine dauernde Leitung braucht Ihre Zustimmung oder ein Recht, das die Behörde gegen Entschädigung und nur ohne gütliche Einigung einräumen kann. Aber Vorsicht: Nimmt die Anlage Ihren Grund nur unerheblich in Anspruch und erheben Sie im Bewilligungsverfahren keine Einwendung, gilt dieses Recht mit der Bewilligung als eingeräumt, wenn auch sonst niemand einen Antrag gestellt oder etwas vereinbart hat. Eine Entschädigung dafür müssen Sie dann selbst verlangen. -/
theorem frage_leitung_ueber_mein_grundstueck :
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja false false .nein = .ja ∧
    duldung72 .wasserbauten .grundeigentuemer .betretenBenutzen .ja true false .ja = .nein ∧
    massnahmeNach63 .ja .b beispielLage63 = .ja ∧ massnahmeNach63 (nach60Erfuellt .ja true false false) .b beispielLage63 = .nein := by decide

/-- **Frage:** Nach Bauarbeiten auf meinem Grundstück ist ein Schaden geblieben. Bekomme ich Ersatz, und bis wann muss ich mich melden?
    **Antwort:** Ja, Vermögensschäden, die Ihnen durch das Dulden entstehen, sind zu ersetzen, außer Sie müssten die Nutzung ohnehin unentgeltlich gestatten. Machen Sie den Anspruch binnen drei Monaten ab Kenntnis vom Schaden bei der Wasserrechtsbehörde geltend, sonst verlieren Sie ihn. -/
theorem frage_ersatz_nach_betreten :
    ersatz72 true false = true ∧ ersatz72 true true = false ∧ ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 11⟩ none = some .ja ∧
    ersatz72Frist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 12⟩ none = some .nein := by decide +kernel

/-- **Frage:** Die Feuerwehr hat für einen Brand Wasser aus meinem Teich gepumpt. Durfte sie das?
    **Antwort:** Ja, wenn die Benutzung im öffentlichen Interesse geboten war, der Bürgermeister den Kommandanten ermächtigt hatte und man nicht auf die Bezirksverwaltungsbehörde warten konnte. Eine Entschädigung gibt es nur bei erheblichem Schaden, von der begünstigten Gemeinde oder Ortschaft. Melden Sie den Anspruch binnen drei Monaten nach dem Schaden bei der Bezirksverwaltungsbehörde. -/
theorem frage_feuerwehr_pumpt_teich :
    notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true false .keineAusnahme .ja = .ja ∧
    notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true false .keineAusnahme .nein = .nein ∧
    notverfuegungErlaubt .ermaechtigterFeuerwehrkommandant true true .keineAusnahme .ja = .nein ∧
    anspruchNotnutzung true .ja = .ja ∧ anspruchNotnutzung true .nein = .nein ∧ notnutzungFrist ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ none = .ja := by decide

end AustrianLawLean.Fragen.ZwangsrechteUndWassergenossenschaft
