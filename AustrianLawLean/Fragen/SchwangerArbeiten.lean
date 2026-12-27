import AustrianLawLean.MSchG.VerboteneArbeiten4
import AustrianLawLean.MSchG.ArbeitszeitStillen6
import AustrianLawLean.MSchG.BefristungEntgelt10

/-!
# Fragen: Arbeiten in der Schwangerschaft und beim Stillen

Beispielfragen an die Module zu den §§ 4, 6, 9, 10a, 14 und 22a MSchG. Die Antworten gelten im Modell (siehe Dateikopf der
Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchwangerArbeiten

open AustrianLawLean.MSchG

open VerboteneArbeiten4 in
/-- **Frage:** Darf ich in der Schwangerschaft noch regelmäßig Kisten mit 8 Kilogramm heben?
    **Antwort:** Nein. Ohne mechanische Hilfsmittel dürfen Sie regelmäßig nicht mehr als 5 kg und ab und zu nicht mehr als
    10 kg heben. Beim Tragen oder Schieben sind es 8 und 15 kg. Auch andere schwere körperliche Arbeit ist verboten. -/
theorem frage_heben :
    faellt 12 (.lasten true true 8000 false .offen) = .ja ∧ faellt 12 (.lasten true true 5000 false .offen) = .nein ∧
    faellt 12 (.lasten true false 10000 false .offen) = .nein ∧ faellt 12 (.lasten false true 8000 false .offen) = .nein ∧
    verbotWerdende 12 [] .ja .nein none = .ja := by
  decide

open ArbeitszeitStillen6 in
/-- **Frage:** Muss ich als schwangere Kellnerin noch bis Mitternacht arbeiten?
    **Antwort:** Nein. Grundsätzlich ist um 20 Uhr Schluss. Mit Bewilligung des Arbeitsinspektorats ist im Gastgewerbe
    höchstens 22 Uhr möglich. Die Bewilligung braucht einen Antrag des Betriebs und elf Stunden Ruhe danach. -/
theorem frage_kellnern_bis_mitternacht :
    einsatzErlaubt (schlussStunde .gastgewerbe true false false) 1080 360 = some false ∧
    einsatzErlaubt (schlussStunde .gastgewerbe true true false) 1080 240 = some true ∧
    einsatzErlaubt (schlussStunde .gastgewerbe true true false) 1080 360 = some false := by
  decide

open BefristungEntgelt10 in
/-- **Frage:** Mein befristeter Vertrag läuft am 31. März 2027 aus, das Kind soll am 1. August 2027 kommen. Endet er
    trotzdem?
    **Antwort:** Nicht unbedingt. Haben Sie die Schwangerschaft vor dem Ablauf gemeldet, läuft er bis zum Beginn des
    Beschäftigungsverbots weiter, das ist der 6. Juni 2027. Das gilt nicht, wenn die Befristung sachlich gerechtfertigt oder
    gesetzlich vorgesehen ist, etwa als Vertretung oder Saisonarbeit. Die Rechtfertigung muss der Arbeitgeber beweisen. -/
theorem frage_befristung :
    ablaufBeiTermin .keiner ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .gehemmtBis ⟨2027, 6, 6⟩ ∧
    ablaufBeiTermin .saison ⟨2027, 3, 31⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 1⟩ .nein = .vereinbart := by
  decide +kernel

open BefristungEntgelt10 in
/-- **Frage:** Ich darf meine Arbeit nicht mehr machen, und es gibt im Betrieb keine andere für mich. Bekomme ich trotzdem
    Lohn?
    **Antwort:** Nicht unbedingt. Ja, wenn der Grund eine verbotene oder gefährliche Arbeit, die Nachtarbeit oder eine
    Freistellung mit Zeugnis ist: Sie bekommen den Durchschnitt Ihrer letzten 13 Wochen, ohne Überstunden. Für weggefallene
    Sonntagsarbeit oder Überstunden gibt es diesen Lohn nicht. Er ruht auch, solange Sie Wochengeld oder Krankengeld
    beziehen können. Als Beamtin oder Vertragsbedienstete kann bei der Freistellung stattdessen eine andere Zahlung gelten. -/
theorem frage_lohn_ohne_ersatz :
    entgeltAnspruch ⟨2026, 12, 27⟩ .verbot4 .keineMoeglichkeit false false = some .schnittVorAenderung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .verbot4 .keineMoeglichkeit true false = some .ruhtSozialleistung ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .anderer .keineMoeglichkeit false false = some .nichtVonParagraph14 ∧
    entgeltAnspruch ⟨2026, 12, 27⟩ .freistellung3Abs3 .keineMoeglichkeit false true = some .ruhtDienstrecht := by
  decide

open ArbeitszeitStillen6 in
/-- **Frage:** Ich stille noch und arbeite acht Stunden. Bekomme ich dafür Zeit?
    **Antwort:** Ja. Auf Ihr Verlangen gibt es zweimal 45 Minuten, oder einmal 90 Minuten, wenn in der Nähe keine
    Stillgelegenheit ist. Lohn verlieren Sie dadurch nicht, und Sie müssen die Zeit nicht nacharbeiten. -/
theorem frage_stillzeit :
    stillzeit true 480 true = some .zweimal45 ∧ stillzeit true 480 false = some .einmal90 ∧
    stillzeitBehandlungZulaessig false false false = true := by
  decide

end AustrianLawLean.Fragen.SchwangerArbeiten
