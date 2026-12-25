import AustrianLawLean.TVG.Tierversuch
import AustrianLawLean.TVG.Betriebe
import AustrianLawLean.TVG.Projekt
import AustrianLawLean.TVG.Uebergang

/-!
# Fragen: Tierversuche des Bundes (Haltung, Tötung, Projekte, Aufzeichnungen, Strafen)

Beispielfragen an die Module `TVG/Tierversuch.lean`, `TVG/Betriebe.lean`, `TVG/Projekt.lean` und `TVG/Uebergang.lean` zum
Tierversuchsgesetz 2012, einem Bundesgesetz. Die Antworten gelten im Modell (siehe Dateiköpfe, besonders die Lesarten). Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Tierversuche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TVG

/-- **Frage:** Sie forschen an einem Institut. Dürfen Sie an Schimpansen experimentieren, wenn der Versuch für die Medizin
    wichtig ist? **Antwort:** Nein. Versuche an Schimpansen, Bonobos, Gorillas, Orang-Utans und Gibbons sind ohne Ausnahme
    verboten. -/
theorem frage_menschenaffen :
    primatenVersuch true false .angewandteForschungKrankheit true .ja .ja .ja = .nein := by decide

/-- **Frage:** Ein Tier in Ihrem Versuch wird danach weiter mittelschwere Schmerzen haben. Müssen Sie es töten?
    **Antwort:** Ja. Das gilt, wenn weiter mittlere oder starke Schmerzen, Leiden, Ängste oder dauerhafte Schäden zu erwarten
    sind. Bei nur geringen Folgen schreibt das Gesetz das nicht vor. -/
theorem frage_tier_nach_versuch : zuToeten .mittel .keine .keine = true ∧ zuToeten .gering .gering .gering = false := by decide

/-- **Frage:** Sie möchten einen Hund aus einem Versuch bei sich zu Hause aufnehmen. Ist das erlaubt? **Antwort:** Offen. Es geht,
    wenn seine Gesundheit es zulässt, niemand gefährdet wird und für sein Wohlergehen gesorgt ist. Ob das zutrifft, ist im
    Einzelfall zu prüfen. Züchter, Lieferanten und Versuchseinrichtungen brauchen dafür ein Programm, das die Tiere an das
    private Leben gewöhnt. -/
theorem frage_hund_privat :
    freilassungZulaessig .offen .ja .ja = .offen ∧ privatprogrammErfuellt true true false = some false := by decide

/-- **Frage:** Ihr Labor hat nur drei Angestellte, verwendet aber 2026 60 Mäuse für Versuche. Braucht es ein
    Tierschutzgremium? **Antwort:** Ja. Wer im Jahr mehr als 50 Tiere für Versuche verwendet, braucht eines, auch mit wenigen
    Angestellten. -/
theorem frage_gremium : gremiumPflicht ⟨2026, 1, 1⟩ .verwender 3 60 = some true := by decide

/-- **Frage:** Sie züchten Versuchstiere. Dürfen Sie Ihre Aufzeichnungen über die Tiere nach vier Jahren wegwerfen?
    **Antwort:** Nein. Sie müssen sie mindestens fünf Jahre aufheben. -/
theorem frage_aufzeichnungen :
    aufbewahrungJahre .tieraufzeichnungen = 5 ∧ vernichtbarNach .tieraufzeichnungen ⟨2021, 3, 10⟩ ⟨2025, 3, 10⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie beantragen ein Tierversuchsprojekt, aber die allgemein verständliche Zusammenfassung fehlt. Ist der Antrag
    vollständig? **Antwort:** Nein. Im normalen Verfahren muss die Zusammenfassung dabei sein. Für manche Projekte verlangt eine
    Verordnung weniger, dann ist das offen. -/
theorem frage_antrag_ohne_zusammenfassung :
    antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .nein = .nein ∧
    antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .ja = .offen := by decide

/-- **Frage:** Sie beantragen ein Projekt für sieben Jahre. Kann die Behörde es so lange genehmigen? **Antwort:** Nein. Eine
    Genehmigung gilt höchstens fünf Jahre. -/
theorem frage_sieben_jahre : dauerHoechstensFuenfJahre ⟨2026, 1, 1⟩ ⟨2032, 12, 31⟩ = .nein := by decide +kernel

/-- **Frage:** Sie führen ein Projekt anders durch als genehmigt und beheben das nicht in der gesetzten Frist. Darf die Behörde
    die Genehmigung widerrufen? **Antwort:** Ja. Werden Abweichungen nicht fristgerecht behoben, darf sie das. -/
theorem frage_widerruf : widerrufBefugnis true true false = .darfWiderrufen := by decide

/-- **Frage:** Sie arbeiten in einem Labor, haben nie ausdrücklich zugesagt, Tierversuche zu machen, und weigern sich. Verletzen
    Sie Ihren Arbeitsvertrag? **Antwort:** Nein. Ohne ausdrückliche Zusage ist die Weigerung keine Pflichtverletzung. -/
theorem frage_weigerung : weigerungPflichtverletzung false false = .nein := by decide

/-- **Frage:** Sie führen 2026 vorsätzlich einen Tierversuch ohne Genehmigung durch. Ist die Strafe beim ersten Mal auf 10 000 €
    begrenzt? **Antwort:** Ja. Die Höchststrafe ist 10 000 €, im Wiederholungsfall 20 000 € (2026). Ist die Tat zugleich eine
    Straftat vor Gericht, gibt es keine Verwaltungsstrafe. -/
theorem frage_strafe_ohne_genehmigung :
    hoechststrafe .ohneProjektgenehmigung ⟨2026, 6, 1⟩ true false = some 1000000 ∧
    hoechststrafe .ohneProjektgenehmigung ⟨2026, 6, 1⟩ true true = some 2000000 ∧
    verwaltungsuebertretungNachAbs3 true = .nein := by decide

end AustrianLawLean.Fragen.Tierversuche
