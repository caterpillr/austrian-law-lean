import AustrianLawLean.VwGG.AufwandersatzAllaussagen

/-!
# Fragen: Aufwandersatz im Revisionsverfahren vor dem Verwaltungsgerichtshof

Beispielfragen an `AustrianLawLean.VwGG.AufwandersatzAllaussagen` und `AustrianLawLean.VwGG.Aufwandersatz` (§§ 47 bis 51 VwGG). Die Antworten gelten im Modell
(Dateiköpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VwGGAufwandersatzAllaussagen

open AustrianLawLean.VwGG.Aufwandersatz AustrianLawLean.VwGG.AufwandersatzAllaussagen

/-- **Frage:** Der Verwaltungsgerichtshof hebt das angefochtene Erkenntnis nur zum Teil auf. Hat der Revisionswerber trotzdem einen Anspruch auf Aufwandersatz?
    **Antwort:** Ja (§ 50 VwGG: wie bei gänzlicher Aufhebung), sofern nicht einer der Fälle des Art 133 Abs 6 Z 2 und 3 oder Abs 8 B-VG vorliegt (§ 47 Abs 4). Das gilt im Modell für
    jede Eingabe (`revisionswerber_anspruch_gdw`). Annahme: Die Art-133-Eingabe ist falsch. -/
theorem frage_teilaufhebung :
    anspruchNach47bis51 .revisionswerber .teilaufhebung false false false false = .besteht := by decide

/-- **Frage:** Der Revisionswerber zieht seine ordentliche Revision nach der Vorlage an den Verwaltungsgerichtshof zurück. Kann er dann Aufwandersatz verlangen, und kann ihn die Gegenseite verlangen?
    **Antwort:** Nein für den Revisionswerber (nach den §§ 47 bis 51), Ja für die Gegenseite (Rechtsträger, gelesen als Partei nach § 21 Abs 1 Z 2, und Mitbeteiligte; diese Gleichsetzung ist eine Lesart, siehe `VwGG.Aufwandersatz`): Nach § 51 VwGG wird beurteilt, als wäre die Revision abgewiesen worden. Im Modell hat nie zugleich der
    Revisionswerber und die Gegenseite einen Anspruch (`revisionswerber_und_traeger_nie_beide`, `revisionswerber_und_mitbeteiligter_nie_beide`). Annahme: kein Fall des Art 133 B-VG und keine Klaglosstellung (§ 55 VwGG, hier nicht herangezogen). -/
theorem frage_zurueckziehung_nach_vorlage :
    anspruchNach47bis51 .revisionswerber .zurueckziehung true false false false ≠ .besteht ∧
    anspruchNach47bis51 .parteiNachParagraph21 .zurueckziehung true false false false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckziehung true false false false = .besteht := by decide

/-- **Frage:** Die Revision wird zurückgezogen, bevor sie dem Verwaltungsgerichtshof vorgelegt ist (keine außerordentliche Revision). Haben die Mitbeteiligten dann einen Anspruch?
    **Antwort:** Offen. Die §§ 47 bis 51 sagen dazu nichts: Das Modell nimmt keinen Anspruch aus diesen Paragraphen an (`nichtBegruendet`), das ist kein Nein des Gesetzes; § 51 gilt nur für die Revision
    nach der Vorlage und für die außerordentliche Revision nach Einleitung des Vorverfahrens. Andere Bestimmungen sind in diesem Modul nicht gelesen. -/
theorem frage_zurueckziehung_vor_vorlage :
    anspruchNach47bis51 .mitbeteiligter .zurueckziehung false false false false = .nichtBegruendet := by decide

/-- **Frage:** Drei Mitbeteiligte bilden eine Partei und haben 1000 Cent Schriftsatzaufwand zu bekommen (Annahme: Einbringung der Revisionsbeantwortung durch einen Berufsvertreter, § 48 Abs 3 Z 2). Wie viel erhält jeder, und was geschieht mit dem Rest?
    **Antwort:** Im Modell je 333 Cent; ein Cent ist nicht zugeteilt. Wer ihn erhält, sagt § 49 Abs 6 Satz 2 VwGG nicht (zu gleichen Teilen); das Modell weist ihn aus und entscheidet nicht darüber. Der Rest ist im Modell immer
    kleiner als die Zahl der Mitbeteiligten (`gleicheTeile_zerlegung`). -/
theorem frage_drei_mitbeteiligte :
    gleicheTeile 1000 3 = some (333, 1) := by decide

end AustrianLawLean.Fragen.VwGGAufwandersatzAllaussagen
