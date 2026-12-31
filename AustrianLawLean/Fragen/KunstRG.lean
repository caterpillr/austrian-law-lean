import AustrianLawLean.KunstRG.Rueckgabe

/-!
# Fragen: Kunstrückgabegesetz (Bund)

Beispielfragen an das Modul zum Kunstrückgabegesetz (§§ 1, 3, 4). Die Antworten gelten im Modell und für den Stand der Texte
vom 30. Dezember 2026 (Fassung seit 24. November 2009, siehe Modulkopf).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KunstRG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie haben im Juni 2010 einen Gegenstand nach dem Kunstrückgabegesetz vom Bund übereignet bekommen. Dürfen Sie ihn
im Dezember 2026 in Österreich ohne Bewilligung nach dem Denkmalschutzgesetz verkaufen?
**Antwort:** Ja. Die Befreiung gilt 25 Jahre ab der Übereignung; bis 14. Juni 2035 gilt sie jedenfalls, der 15. Juni 2035 selbst ist offen (§ 4 Abs 1). -/
theorem frage_befreiung_laeuft :
    KunstRG.Rueckgabe.befreiung .ja ⟨2010, 6, 15⟩ ⟨2026, 12, 30⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ein Gemälde kam nach 1945 aus einem Rückstellungsverfahren, in dem es nicht zurückgegeben werden konnte, als
herrenloses Gut unentgeltlich in das Eigentum des Bundes und ist noch dort. Kann der Bund es in Österreich den Erben übereignen?
**Antwort:** Ja, das Gemälde fällt unter § 1 Abs 1 Z 3. Das gibt dem Bund die Befugnis zur Übereignung, nicht den Erben einen
Anspruch (§ 2 Abs 2). Im Verfahren dazu haben Sie nach dem Verwaltungsgerichtshof keine Parteistellung und kein Recht auf Akteneinsicht. -/
theorem frage_rueckgabe_herrenlos :
    KunstRG.Rueckgabe.rueckgabefaehig ⟨2026, 1, 1⟩ .ja .ja .nein .nein .nein
      (KunstRG.Rueckgabe.ziffer3 .ja .ja .ja) = .ja := by
  decide +kernel

/-- **Frage:** Der Beirat für Kunstrückgabe in Österreich hat acht Mitglieder (fünf Ressortvertretungen, die Finanzprokuratur mit beratender Stimme und zwei Fachleute). Am Sitzungstag sind drei davon anwesend, und alle drei stimmen für die Rückgabe.
Kommt ein Beschluss zustande?
**Antwort:** Nein. Die Hälfte der Mitglieder muss anwesend sein (§ 3 Abs 7); drei von acht reichen nicht. -/
theorem frage_beirat_beschlussfaehig :
    KunstRG.Rueckgabe.beschlossen ⟨2026, 3, 1⟩ 8 3 3 0 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.KunstRG
