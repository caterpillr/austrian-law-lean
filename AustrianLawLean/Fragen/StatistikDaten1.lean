import AustrianLawLean.StmkDWG.Verfahren
import AustrianLawLean.StmkDWG.Entgelt

/-!
# Fragen: Weiterverwendung von Daten des Landes Steiermark

Beispielfragen an die Module `StmkDWG`. Die Antworten gelten im Modell (Fassung am 30. Dezember 2026, Geltungsbeginn je
Bestimmung im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikDaten1

open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ja oder nein: Haben Sie in der Steiermark am 3. Dezember 2026 einen Antrag auf Weiterverwendung von Daten des Landes gestellt, muss
    die Behörde dann bis zum 31. Dezember 2026 entscheiden? (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 10 Abs 1)
    **Antwort:** Ja, wenn keine besondere Frist der Zugangsregelungen gilt: Die Behörde muss spätestens innerhalb von vier Wochen entscheiden, also bis
    zum 31. Dezember 2026, einem Donnerstag. Eine Verlängerung um vier Wochen (§ 10 Abs 2) ist darin nicht berechnet. -/
theorem frage_stmk_bearbeitungsfrist :
    StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 3) none = .am (tagNr 2026 12 31) := by
  decide

/-- **Frage:** Ist eine Entscheidung am Montag, 4. Jänner 2027, noch rechtzeitig, wenn der Antrag in der Steiermark am 6. Dezember 2026 eingelangt
    ist? (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 10 Abs 1)
    **Antwort:** Das ist offen. Der 3. Jänner 2027 ist ein Sonntag; das Gesetz sagt nicht, ob das Fristende auf den nächsten Werktag rückt. Am
    3. Jänner 2027 ist die Entscheidung auf jeden Fall rechtzeitig, am 4. Jänner nur, wenn das Ende verschoben wird. -/
theorem frage_stmk_sonntag :
    (StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 6) none).rechtzeitig (tagNr 2027 1 3) = .ja ∧
    (StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 6) none).rechtzeitig (tagNr 2027 1 4) = .offen := by
  decide

/-- **Frage:** Ja oder nein: Darf eine steirische Behörde einem Unternehmen das alleinige Recht geben, Landesdaten weiterzuverwenden, wenn der Dienst
    im öffentlichen Interesse liegt und ein Kündigungsrecht vereinbart ist? (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 8 Abs 1 und 2)
    **Antwort:** Nur ausnahmsweise. Ist es erforderlich, um einen Dienst im öffentlichen Interesse bereitzustellen, und ist das Kündigungsrecht
    vereinbart, ist es zulässig. Fehlt die Erforderlichkeit, ist es nicht zulässig. Für Kulturbestände gilt eine eigene Dauerregel (Abs 3). -/
theorem frage_stmk_ausschliesslich :
    StmkDWG.ausnahmeAusschliesslichkeit false .ja .ja = some .ja ∧
    StmkDWG.ausnahmeAusschliesslichkeit false .nein .ja = some .nein := by
  decide

end AustrianLawLean.Fragen.StatistikDaten1
