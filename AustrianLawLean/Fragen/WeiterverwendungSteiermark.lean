import AustrianLawLean.StmkDWG.Verfahren
import AustrianLawLean.StmkDWG.Entgelt

/-!
# Fragen: Weiterverwendung von Daten des Landes Steiermark

Beispielfragen an die Module `StmkDWG`. Vorausgesetzt ist, dass die Daten unter das Gesetz fallen (§§ 1 und 2). Die Antworten gelten im Modell (Fassung am 30. Dezember 2026, Geltungsbeginn je
Bestimmung im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WeiterverwendungSteiermark

open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Antrag auf Weiterverwendung von Daten des Landes ist am 3. Dezember 2026 bei der steirischen Behörde eingelangt. Muss sie in
    jedem Fall bis zum 31. Dezember 2026 entscheiden? (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 10)
    **Antwort:** Nein, nicht in jedem Fall. Grundsätzlich hat sie höchstens vier Wochen, also bis Donnerstag, 31. Dezember 2026. Bei einem
    umfangreichen oder komplexen Antrag kann sie um vier Wochen verlängern, wenn sie das rechtzeitig mitteilt. Musste der Antrag verbessert
    werden, läuft die Frist erst ab dem Einlangen der Verbesserung. Andere Zugangsregelungen können eigene Fristen haben. -/
theorem frage_stmk_bearbeitungsfrist :
    StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 3) none = .am (tagNr 2026 12 31) := by
  decide

/-- **Frage:** Ist eine Entscheidung am Montag, 4. Jänner 2027, noch rechtzeitig, wenn der Antrag in der Steiermark am 6. Dezember 2026 eingelangt
    ist und die Frist nicht verlängert wurde? (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 10 Abs 1)
    **Antwort:** Das ist offen. Der 3. Jänner 2027 ist ein Sonntag; § 10 sagt nicht, ob das Fristende auf den nächsten Werktag rückt. Am
    3. Jänner 2027 ist die Entscheidung rechtzeitig, am 4. Jänner nur, wenn das Ende auf diesen Tag rückt. -/
theorem frage_stmk_sonntag :
    (StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 6) none).rechtzeitig (tagNr 2027 1 3) = .ja ∧
    (StmkDWG.bearbeitungsfrist kalender2026 (tagNr 2026 12 6) none).rechtzeitig (tagNr 2027 1 4) = .offen := by
  decide

/-- **Frage:** Darf eine steirische Behörde einem Unternehmen das alleinige Recht geben, Landesdaten weiterzuverwenden?
    (Steiermärkisches Dokumenten-Weiterverwendungsgesetz, § 8 Abs 1 und 2)
    **Antwort:** Nein, grundsätzlich nicht; ausnahmsweise ja. Die Ausnahme verlangt, dass das Recht erforderlich ist, um einen Dienst im
    öffentlichen Interesse bereitzustellen; in die Vereinbarung gehört ein besonderes Kündigungsrecht für den Fall, dass dieser Grund wegfällt.
    Was gilt, wenn diese Klausel fehlt, sagt das Gesetz nicht. Für die Digitalisierung von Kulturbeständen gilt eine eigene Regel (Abs 3). -/
theorem frage_stmk_ausschliesslich :
    StmkDWG.ausnahmeAusschliesslichkeit false .ja .ja = some .ja ∧
    StmkDWG.ausnahmeAusschliesslichkeit false .nein .ja = some .nein ∧
    StmkDWG.ausnahmeAusschliesslichkeit false .ja .nein = some .offen := by
  decide

/-- **Frage:** Kostet es etwas, Daten oder Dokumente des Landes Steiermark weiterzuverwenden?
    **Antwort:** Grundsätzlich nein; die Stelle darf aber die Grenzkosten für Anonymisieren, Kopieren, Bereitstellen und Verbreiten
    verlangen (§ 6 Abs 1 Steiermärkisches Dokumenten-Weiterverwendungsgesetz). Forschungsdaten und hochwertige Datensätze sind
    kostenlos, letztere außer bei einer befristeten Befreiung (§ 12a Abs 2 und 3). Stellen, die Einnahmen erzielen müssen, sowie
    Bibliotheken, Museen und Archive dürfen mehr verlangen, höchstens ihre Kosten samt angemessener Gewinnspanne (§ 6 Abs 3 und 4).
    Fragen Sie vorab, wie das Entgelt berechnet wird. -/
theorem frage_stmk_entgelt :
    StmkDWG.entgeltrahmen false false false false false = .hoechstensGrenzkosten ∧
    StmkDWG.entgeltrahmen false true false false false = .unentgeltlich ∧
    StmkDWG.entgeltrahmen true false false false false = .unentgeltlich ∧
    StmkDWG.entgeltrahmen false false false true false = .kostenZuzueglichGewinnspanne := by
  decide

end AustrianLawLean.Fragen.WeiterverwendungSteiermark
