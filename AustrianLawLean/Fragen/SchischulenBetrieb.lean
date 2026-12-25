import AustrianLawLean.SbgSSchG.Befugnis
import AustrianLawLean.SbgSSchG.Betrieb
import AustrianLawLean.SbgSSchG.Erloeschen
import AustrianLawLean.KtnSSchG.Befugnis
import AustrianLawLean.KtnSSchG.Betrieb
import AustrianLawLean.KtnSSchG.Erloeschen

/-!
# Fragen: Schiunterricht und Schischulbetrieb in Salzburg und Kärnten

Beispielfragen an die Module `SbgSSchG.Befugnis`, `SbgSSchG.Betrieb`, `SbgSSchG.Erloeschen`, `KtnSSchG.Befugnis`,
`KtnSSchG.Betrieb` und `KtnSSchG.Erloeschen`. Die Antworten gelten unter den in den Modulköpfen genannten Annahmen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulenBetrieb

/-! ## Schiunterricht und Schischulbetrieb in Salzburg und Kärnten -/

open AustrianLawLean.KtnSSchG.Befugnis in
/-- **Frage:** Ein Freund bringt Ihnen in Kärnten selbständig das Skifahren bei, und Sie geben ihm freiwillig Geld. Braucht er
    eine Schischulbewilligung?
    **Antwort:** Ja, wenn keine gesetzliche Ausnahme greift. Auch freiwillig gegebenes Geld zählt als Entgelt. -/
theorem frage_kaernten_spende : bewilligungNoetig ⟨2026, 12, 25⟩ .geldOderSache .keine = some true := by
  decide

open AustrianLawLean.KtnSSchG.Befugnis in
/-- **Frage:** Ein Freund bringt Ihnen in Kärnten das Skifahren bei, und Sie ersetzen ihm nur seine Liftkarte, nicht den
    Unterricht. Braucht er eine Schischulbewilligung?
    **Antwort:** Nein. Der Ersatz echter Auslagen zählt nicht als Entgelt. Ohne Entgelt ist keine Bewilligung nötig. -/
theorem frage_kaernten_auslagen : bewilligungNoetig ⟨2026, 12, 25⟩ (.aufwandsersatz false) .keine = some false := by
  decide

open AustrianLawLean.KtnSSchG.Betrieb in
/-- **Frage:** Sie führen in Kärnten eine Schischule. Eine Lehrkraft war zuletzt am 10. Jänner 2025 auf Fortbildung, und nichts
    Unabwendbares hat sie am nächsten Kurs gehindert. Darf sie am 11. Jänner 2027 noch unterrichten?
    **Antwort:** Nein. Die letzte Fortbildung liegt dann länger als zwei Jahre zurück. -/
theorem frage_kaernten_fortbildung :
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 11⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.nein =
      some AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.KtnSSchG.Erloeschen in
/-- **Frage:** Sie führen in Kärnten eine Schischule, sind noch keine 65 und körperlich nicht mehr geeignet, können den Betrieb
    aber ohne Nachteile leiten. Behalten Sie deswegen Ihre Bewilligung?
    **Antwort:** Ja. Aus diesem Grund wird sie dann nicht zurückgenommen. -/
theorem frage_kaernten_eignung :
    absehen ⟨1962, 6, 1⟩ ⟨2026, 12, 25⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.ja =
      some AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide +kernel

open AustrianLawLean.SbgSSchG.Befugnis in
/-- **Frage:** Ein Salzburger Jugendverein gibt Ihnen als Mitglied gegen Entgelt Schiunterricht, und Sie werden an diesem Tag 19.
    Gilt dann noch die Ausnahme für Jugendorganisationen, die ohne Schischulbewilligung unterrichten dürfen?
    **Antwort:** Nein. Sie reicht nur „bis zum vollendeten 19. Lebensjahr“, und das ist am
    19. Geburtstag erreicht. Ob eine andere Ausnahme passt, ist damit nicht geklärt. -/
theorem frage_salzburg_jugend :
    ausnahmeErfuellt ⟨2026, 12, 25⟩ (.jugendorganisation true true ⟨2007, 12, 25⟩) =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide +kernel

open AustrianLawLean.SbgSSchG.Betrieb in
/-- **Frage:** Ihr Kind fährt in einer Salzburger Schischule auf markierten Pisten in einer Gruppe mit 13 Schülern, ohne
    besonderen Grund. Ist das erlaubt?
    **Antwort:** Nein. Mehr als zwölf sind nur ausnahmsweise, kurzfristig und aus besonderen Gründen erlaubt. -/
theorem frage_salzburg_gruppe :
    gruppeZulaessig ⟨2026, 12, 25⟩ 13 true .nein .nein .nein = some AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.SbgSSchG.Erloeschen in
/-- **Frage:** Sie haben in Salzburg am 1. September 2026 mit allen Unterlagen um eine Schischulbewilligung angesucht und bis
    2. Dezember 2026 keinen Bescheid bekommen. Gilt die Bewilligung dann als erteilt?
    **Antwort:** Ja, wenn die Behörde in den drei Monaten keinen Bescheid erlassen hat. Die Frist endete hier am Dienstag,
    1. Dezember. Endet sie an einem freien Tag, ist bis zum nächsten Werktag offen, ob die Bewilligung schon gilt. -/
theorem frage_salzburg_fiktion :
    giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ true = some AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide +kernel

end AustrianLawLean.Fragen.SchischulenBetrieb
