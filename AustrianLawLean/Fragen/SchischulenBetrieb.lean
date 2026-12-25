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
/-- **Frage:** Ein Freund bringt mir in Kärnten das Schifahren bei, und ich gebe ihm dafür freiwillig Geld. Braucht er eine
    Schischulbewilligung, wenn er das selbständig macht und keine Ausnahme greift?
    **Antwort:** Ja. Als Entgelt gilt jede Geld- und Sachleistung, auch eine freiwillige (§ 1 Abs 1b K-SSchG). -/
theorem frage_kaernten_spende : bewilligungNoetig ⟨2026, 12, 25⟩ .geldOderSache .keine = some true := by
  decide

open AustrianLawLean.KtnSSchG.Befugnis in
/-- **Frage:** In Kärnten bekommt mein Freund nur seine Liftkarte ersetzt, die nicht die Unterweisung abgilt. Ist das auch Entgelt?
    **Antwort:** Nein, der Ersatz tatsächlicher Aufwendungen gilt nicht als Entgelt; dann ist keine Bewilligung nötig
    (§ 1 Abs 1b K-SSchG). -/
theorem frage_kaernten_auslagen : bewilligungNoetig ⟨2026, 12, 25⟩ (.aufwandsersatz false) .keine = some false := by
  decide

open AustrianLawLean.KtnSSchG.Betrieb in
/-- **Frage:** Die letzte Fortbildung meiner Kärntner Schilehrerin war am 10. Jänner 2025. Darf sie am 11. Jänner 2027 noch
    unterrichten, wenn nichts Unabwendbares sie am Kurs gehindert hat?
    **Antwort:** Nein. Die Teilnahme liegt länger als zwei Jahre zurück (§ 10 Abs 3 K-SSchG). -/
theorem frage_kaernten_fortbildung :
    unterweisungErlaubt ⟨2025, 1, 10⟩ ⟨2027, 1, 11⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.nein =
      some AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.KtnSSchG.Erloeschen in
/-- **Frage:** Eine Schischulinhaberin in Kärnten ist körperlich nicht mehr geeignet, kann den Betrieb aber ohne Nachteile
    leiten. Sie ist noch keine 65. Ist von der Zurücknahme abzusehen?
    **Antwort:** Ja (§ 13 Abs 2 K-SSchG). -/
theorem frage_kaernten_eignung :
    absehen ⟨1962, 6, 1⟩ ⟨2026, 12, 25⟩ AustrianLawLean.Grundlagen.Wertung.Wertung.ja =
      some AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide +kernel

open AustrianLawLean.SbgSSchG.Befugnis in
/-- **Frage:** Ein Salzburger Jugendverein unterrichtet gegen Entgelt eines seiner Mitglieder, das an diesem Tag 19 wird. Ist
    das noch als Jugendorganisation ausgenommen?
    **Antwort:** Nein. Ausgenommen ist der Unterricht für Mitglieder bis zum vollendeten 19. Lebensjahr (§ 3 Abs 2 lit d
    SSchG); am 19. Geburtstag ist es vollendet. Andere Ausnahmen sind damit nicht geprüft. -/
theorem frage_salzburg_jugend :
    ausnahmeErfuellt ⟨2026, 12, 25⟩ (.jugendorganisation true true ⟨2007, 12, 25⟩) =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide +kernel

open AustrianLawLean.SbgSSchG.Betrieb in
/-- **Frage:** Eine Salzburger Lehrkraft unterrichtet eine Gruppe von 13 Schülern im Bereich markierter Pisten,
    ohne besondere Gründe. Ist das zulässig?
    **Antwort:** Nein. Mehr als zwölf nur bei besonderen Gründen und kurzfristig (§ 13 Abs 3 SSchG). -/
theorem frage_salzburg_gruppe :
    gruppeZulaessig ⟨2026, 12, 25⟩ 13 true .nein .nein .nein = some AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

open AustrianLawLean.SbgSSchG.Erloeschen in
/-- **Frage:** Jemand hat in Salzburg um die Schischulbewilligung angesucht und nach drei Monaten noch keinen Bescheid. Gilt
    die Bewilligung am nächsten Tag als erteilt?
    **Antwort:** Ja, wenn ein vollständiger Antrag am 1. September 2026 eingelangt ist und am 2. Dezember 2026 kein Bescheid erlassen ist
    (§ 9 Abs 2a SSchG). -/
theorem frage_salzburg_fiktion :
    giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ true = some AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by
  decide +kernel

end AustrianLawLean.Fragen.SchischulenBetrieb
