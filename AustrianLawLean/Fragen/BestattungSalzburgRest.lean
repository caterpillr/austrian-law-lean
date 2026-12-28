import AustrianLawLean.SbgLBG.Totenbeschau
import AustrianLawLean.SbgLBG.Ueberfuehrung
import AustrianLawLean.SbgLBG.Anlagen

/-!
# Fragen: Totenbeschau, Überführung und Friedhöfe in Salzburg

Beispielfragen an die Module `Totenbeschau`, `Ueberfuehrung` und `Anlagen` des Salzburger Leichen- und Bestattungsgesetzes 1986. Die
Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungSalzburgRest

open AustrianLawLean.SbgLBG.Totenbeschau AustrianLawLean.SbgLBG.Ueberfuehrung AustrianLawLean.SbgLBG.Anlagen
open AustrianLawLean.Grundlagen.Wertung Wertung

/-- **Frage:** Ihr Angehöriger ist in Salzburg zu Hause gestorben. Darf ein Bestatter den Verstorbenen noch vor der Totenbeschau
abholen, wenn ein Arzt schriftlich den Tod und eine zweifellos natürliche Ursache bestätigt, aber nichts zu meldepflichtigen
Krankheiten schreibt?
**Antwort:** Nein. Die Bestätigung muss auch erklären, dass der Tod nicht auf einer meldepflichtigen Erkrankung beruht. Auch mit
vollständiger Bestätigung kommt nur die nächstgelegene geeignete Leichenhalle in Frage; nach einem plötzlichen oder gewaltsamen Tod
oder bei Verdacht fremden Verschuldens muss zusätzlich ein wichtiger Grund das Verändern der Lage gebieten (§ 5 Salzburger Leichen- und Bestattungsgesetz). -/
theorem frage_transport_vor_beschau :
    transportVorBeschau ⟨2026, 5, 4⟩ ⟨true, true, true, false⟩ true false .nein = some .nein ∧
    transportVorBeschau ⟨2026, 5, 4⟩ ⟨true, true, true, true⟩ true false .nein = some .offen ∧
    transportVorBeschau ⟨2026, 5, 4⟩ ⟨true, true, true, true⟩ false false .nein = some .nein ∧
    transportVorBeschau ⟨2026, 5, 4⟩ ⟨true, true, true, true⟩ true true .nein = some .nein := by decide

/-- **Frage:** Ein Angehöriger ist in Salzburg in Ihrer gemeinsamen Wohnung gestorben. Muss der Vermieter den Tod dem Totenbeschauer melden,
obwohl Sie als Angehörige dort wohnen?
**Antwort:** Nein. Die Pflicht trifft zuerst die Angehörigen im gemeinsamen Haushalt; Wohnungsinhaber und Hausbesitzer kommen erst
dran, wenn keine früher genannte Person da ist (§ 3 Abs 1 lit a). -/
theorem frage_todesanzeige_salzburg :
    anzeigepflichtig ⟨2026, 5, 4⟩ false .wohnung (fun _ => true) = some (.trifft .angehoerigeImHaushalt) :=
  anzeige_reihenfolge _ _ (by decide) rfl

/-- **Frage:** Sie möchten einen verstorbenen Angehörigen in Salzburg bis zum Begräbnis zu Hause aufbahren. Darf der Totenbeschauer die
Zustimmung verweigern, nur weil er das unpassend findet?
**Antwort:** Nein. Er darf nur bei sanitätspolizeilichen Bedenken ablehnen. Ohne seine Zustimmung geht es aber nicht (§ 18). -/
theorem frage_aufbahrung :
    versagungZulaessig ⟨2026, 5, 4⟩ .nein = some .nein ∧ aufbahrungAusserhalb ⟨2026, 5, 4⟩ true false = some false := by decide

/-- **Frage:** Ist die Bewilligung für einen neuen Urnenhain in Salzburg nach drei Monaten ohne Bescheid erteilt, wenn der Antrag am
2. März 2026 vollständig eingebracht wurde?
**Antwort:** Ja, ab dem 3. Juni 2026: Ergeht bis dahin kein Bescheid, gilt die Bewilligung als erteilt. Am 2. Juni ist sie es noch
nicht (§ 25 Abs 3a). Was andere Gesetze verlangen, etwa das Baurecht, bleibt daneben nötig (§ 25 Abs 4). -/
theorem frage_friedhofsfiktion :
    fiktion ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ none = some .ja ∧ fiktion ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ none = some .nein := by decide +kernel

/-- **Frage:** Muss eine Salzburger Gemeinde bei der Benutzung der Leichenhalle auch die Tage verrechnen, an denen eine Leiche wegen
einer behördlichen Anordnung länger aufgebahrt bleiben musste?
**Antwort:** Nein. Diese Tage zählen nicht. Bei sieben Tagen, davon drei behördlich verlängert, sind vier gebührenpflichtig (§ 41). -/
theorem frage_hallengebuehr : hallenTage ⟨2026, 5, 4⟩ 7 3 = some 4 := by decide

/-- **Frage:** Braucht man in Salzburg eine Bewilligung, um eine enterdigte Leiche von einem Friedhof in eine weiter entfernte
Gemeinde zu überführen?
**Antwort:** Offen. Innerhalb der eigenen und der angrenzenden Gemeinden verlangt das Gesetz die Bewilligung ausdrücklich. Für
weitere Strecken verweist es auf eine Regel, die seit 2004 selbst keine Bewilligung mehr vorsieht. Das Ausgraben selbst braucht
immer eine Bewilligung, außer eine Behörde hat es angeordnet (§§ 22, 23). -/
theorem frage_ueberfuehrung_enterdigt :
    bewilligungNachEnterdigung ⟨2026, 5, 4⟩ true = some .ja ∧ bewilligungNachEnterdigung ⟨2026, 5, 4⟩ false = some .offen := by decide

/-- **Frage:** Darf man auf einem Salzburger Friedhof als Besucher rauchen?
**Antwort:** Nein. Das Rauchverbot gilt für Friedhofsbesucher (§ 45 lit g); die Friedhofsordnung kann weitere Regeln aufstellen. -/
theorem frage_rauchen : verboten ⟨2026, 5, 4⟩ (.rauchen true) = some true := by decide

end AustrianLawLean.Fragen.BestattungSalzburgRest
