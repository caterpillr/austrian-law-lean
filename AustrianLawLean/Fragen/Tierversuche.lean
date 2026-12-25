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

/-- **Frage:** Darf ein Institut einen Tierversuch an Schimpansen machen, wenn es wichtig für die Medizin ist und die Behörde es begründet
    findet? **Antwort:** Nein. Versuche an Schimpansen, Bonobos, Gorillas, Orang-Utans und Gibbons sind ohne Ausnahme verboten (§ 4 Z 5
    lit a Tierversuchsgesetz 2012). -/
theorem frage_menschenaffen :
    primatenVersuch true false .angewandteForschungKrankheit true .ja .ja .ja = .nein := by decide

/-- **Frage:** Ein Versuchstier leidet nach dem Versuch weiter unter mittelschweren Schmerzen. Muss man es töten? **Antwort:** Ja. Ein Tier ist
    zu töten, wenn davon auszugehen ist, dass es weiter mittlere oder starke Schmerzen, Leiden oder Ängste empfinden oder mittelschwere oder
    schwere dauerhafte Schäden erleiden wird (§ 11 Abs 2 Tierversuchsgesetz 2012). Bei nur leichten Folgen ist das nicht vorgeschrieben. -/
theorem frage_tier_nach_versuch : zuToeten .mittel .keine .keine = true ∧ zuToeten .gering .gering .gering = false := by decide

/-- **Frage:** Darf man einen Hund aus dem Versuch privat bei sich aufnehmen? **Antwort:** Offen. Es geht, wenn sein Gesundheitszustand es
    zulässt, keine Gefahr für Mensch, Tier oder Umwelt besteht und für sein Wohlergehen gesorgt ist (§ 10 Abs 1 Tierversuchsgesetz 2012).
    Ob diese Voraussetzungen vorliegen, ist im Einzelfall zu beurteilen. Züchter, Lieferanten und Versuchseinrichtungen brauchen dafür
    ein Programm, das die Tiere an das private Leben gewöhnt (Abs 2). -/
theorem frage_hund_privat :
    freilassungZulaessig .offen .ja .ja = .offen ∧ privatprogrammErfuellt true true false = some false := by decide

/-- **Frage:** Eine Universität hat drei Mitarbeiter in der Tierhaltung, verwendet aber 60 Mäuse im Jahr für Versuche. Braucht sie ein
    Tierschutzgremium? **Antwort:** Ja. Verwender mit mehr als 50 Tieren im Jahr müssen eines einrichten, unabhängig von der Zahl der
    Arbeitnehmer (§ 21 Abs 1 Z 3 Tierversuchsgesetz 2012). -/
theorem frage_gremium : gremiumPflicht .verwender 3 60 = true := by decide

/-- **Frage:** Wie lange muss ein Züchter die Aufzeichnungen über seine Tiere aufheben? Reicht es, sie nach vier Jahren wegzuwerfen?
    **Antwort:** Nein. Mindestens fünf Jahre (§ 22 Abs 2 Tierversuchsgesetz 2012). -/
theorem frage_aufzeichnungen :
    aufbewahrungJahre .tieraufzeichnungen = 5 ∧ vernichtbarNach 5 ⟨2021, 3, 10⟩ ⟨2025, 3, 10⟩ = .nein := by decide +kernel

/-- **Frage:** Ein Antrag auf Genehmigung eines Tierversuchsprojekts enthält keine allgemein verständliche Zusammenfassung. Ist er vollständig?
    **Antwort:** Nein, im normalen Verfahren nicht. Die nichttechnische Projektzusammenfassung gehört zu den Pflichtangaben (§ 26 Abs 2 Z 5
    Tierversuchsgesetz 2012). Für bestimmte leichtere Projekte verlangt eine Verordnung weniger (§ 26 Abs 3); das ist hier nicht geprüft. -/
theorem frage_antrag_ohne_zusammenfassung :
    antragVollstaendig { musterAntrag with zusammenfassung := false } .nein .nein = .nein := by decide

/-- **Frage:** Kann die Behörde ein Projekt für sieben Jahre genehmigen? **Antwort:** Nein. Eine Genehmigung gilt höchstens fünf Jahre
    (§ 26 Abs 7 Tierversuchsgesetz 2012). -/
theorem frage_sieben_jahre : dauerHoechstensFuenfJahre ⟨2026, 1, 1⟩ ⟨2032, 12, 31⟩ = .nein := by decide +kernel

/-- **Frage:** Ein Labor führt ein Projekt anders durch als genehmigt. Die Behörde setzt eine Frist, das Labor lässt sie verstreichen. Darf die
    Behörde die Genehmigung widerrufen? **Antwort:** Ja (§ 28 Abs 2 Tierversuchsgesetz 2012). Die Tiere dürfen darunter nicht leiden. -/
theorem frage_widerruf : widerrufBefugnis true true false = .darfWiderrufen := by decide

/-- **Frage:** Eine Laborantin, die nie ausdrücklich zugesagt hat, Tierversuche zu machen, weigert sich. Verletzt sie ihren Arbeitsvertrag?
    **Antwort:** Nein. Ohne ausdrückliche Verpflichtung ist die Weigerung keine Pflichtverletzung (§ 40 Tierversuchsgesetz 2012). -/
theorem frage_weigerung : weigerungPflichtverletzung false false = .nein := by decide

/-- **Frage:** Jemand führt vorsätzlich 2026 einen Tierversuch ohne Genehmigung durch. Droht höchstens 10 000 Euro Strafe? **Antwort:** Ja,
    beim ersten Mal; im Wiederholungsfall bis 20 000 Euro (§ 39 Abs 1 Z 15 Tierversuchsgesetz 2012). Ist die Tat zugleich eine gerichtlich
    strafbare Handlung, gibt es keine Verwaltungsstrafe (§ 39 Abs 3). Ob mehrere Verstöße zusammen eigene
    Strafen auslösen, ist hier nicht geprüft. -/
theorem frage_strafe_ohne_genehmigung :
    hoechststrafe .ohneProjektgenehmigung ⟨2026, 6, 1⟩ true false = some 1000000 ∧
    hoechststrafe .ohneProjektgenehmigung ⟨2026, 6, 1⟩ true true = some 2000000 := by decide

end AustrianLawLean.Fragen.Tierversuche
