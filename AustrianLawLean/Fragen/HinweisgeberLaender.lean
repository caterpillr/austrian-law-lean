import AustrianLawLean.KrntHSchG.Hinweisgeber
import AustrianLawLean.OoeHSchG.Hinweisgeber
import AustrianLawLean.StmkHSchG.Hinweisgeber

/-!
# Fragen: Hinweisgeberschutz in Kärnten, Oberösterreich und der Steiermark

Beispielfragen an die Module `KrntHSchG`, `OoeHSchG` und `StmkHSchG`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HinweisgeberLaender

/-! ## Kärnten -/

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Ihre Gemeinde in Kärnten hat 12 000 Einwohner und 40 Dienstnehmer. Muss sie eine interne Meldestelle für Hinweise einrichten?
    **Antwort:** Nein, unter 50 Dienstnehmern ist eine Gemeinde befreit (§ 7 Abs 1 lit b K-HSchG). Melden können Sie dann an die externe Meldestelle. Für private Arbeitgeber und den Bund gilt stattdessen das HSchG des Bundes. -/
theorem frage_krnt_gemeinde_befreit :
    internePflicht (.gemeinde 12000 40) = .nein := by decide +kernel

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Sie haben in Kärnten am 2. März 2026 nicht anonym an die interne Meldestelle gemeldet. Bis wann muss diese den Eingang bestätigen?
    **Antwort:** Bis 9. März 2026, sieben Tage ab dem Einlangen (§ 10 Abs 2 K-HSchG); am 10. März ist es zu spät. Die Rückmeldung folgt spätestens nach drei Monaten. Bleibt sie aus, können Sie sich an die externe Meldestelle wenden. -/
theorem frage_krnt_bestaetigung :
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Muss die Meldestelle in Kärnten Ihre anonyme Meldung bestätigen?
    **Antwort:** Nein, nach diesem Gesetz nicht, denn es gilt nicht für anonyme Meldungen (§ 2 Abs 5 K-HSchG). Schutz haben Sie erst, wenn Ihre Identität ohne Ihr Zutun bekannt wird und die Voraussetzungen des Schutzes erfüllt sind. Wollen Sie Bestätigung und Rückmeldung, melden Sie mit Ihrem Namen. -/
theorem frage_krnt_anonym :
    bestaetigungEnde ⟨⟨2026, 3, 2⟩, true⟩ = none ∧
    schutzberechtigt .ja .ja .ja true false = .nein := by decide +kernel

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Ihr privater Arbeitgeber in Kärnten, ohne Auftrag der Landes- oder Gemeindeverwaltung, kündigt Sie wegen Ihres Hinweises. Gilt das Vergeltungsverbot des Kärntner Gesetzes?
    **Antwort:** Nein, dieses Gesetz bindet nur Land, Gemeinden, Gemeindeverbände und mit Verwaltung Beauftragte (§ 17 Abs 2 K-HSchG). Für private Arbeitgeber und den Bund gilt das HSchG des Bundes. Lassen Sie rasch prüfen, was es verlangt. -/
theorem frage_krnt_vergeltung_privat :
    vergeltungsverbotGilt .sonstige .privatwirtschaft = .nein := by decide

/-! ## Oberösterreich -/

open AustrianLawLean.OoeHSchG.Hinweisgeber in
/-- **Frage:** Die interne Meldestelle in Oberösterreich hat den Eingang Ihrer Meldung vom 2. März 2026 nicht bestätigt. Bis wann muss sie eine Rückmeldung geben?
    **Antwort:** Bis 9. Juni 2026, drei Monate ab dem Ablauf der sieben Tage nach dem Eingang (§ 6 Abs 4 Oö. Hinweis-Schutzgesetz). Bleibt sie aus, können Sie sich an die externe Meldestelle wenden. Für private Arbeitgeber und den Bund gilt das HSchG des Bundes. -/
theorem frage_ooe_rueckmeldung :
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 9⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 10⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeHSchG.Hinweisgeber in
/-- **Frage:** Ein Gemeindeverband in Oberösterreich hat 50 Dienstnehmer, seine Mitgliedsgemeinden zusammen nur 5 000 Einwohner. Muss er eine interne Meldestelle haben?
    **Antwort:** Ja, bei Gemeindeverbänden zählt in Oberösterreich nur die Zahl der Dienstnehmer (§ 5 Abs 2 Z 2 Oö. Hinweis-Schutzgesetz). Unter 50 Dienstnehmern wäre er befreit. Melden Sie an diese Stelle oder an die externe. -/
theorem frage_ooe_gemeindeverband :
    internePflicht (.gemeindeverband 50) = .ja ∧ internePflicht (.gemeindeverband 49) = .nein := by decide +kernel

/-! ## Steiermark -/

open AustrianLawLean.StmkHSchG.Hinweisgeber in
/-- **Frage:** Eine Gemeinde in der Steiermark hat 12 000 Einwohner und 20 Dienstnehmer. Braucht sie ein internes Hinweisgebersystem?
    **Antwort:** Ja, die Steiermark zählt bei Gemeinden nur die Einwohner, ab 10 000 (§ 8 Abs 1 Z 2 StHSchG). Gemeinden dürfen das System auch gemeinsam betreiben. Für private Arbeitgeber und den Bund gilt das HSchG des Bundes. -/
theorem frage_stmk_gemeinde :
    interneSystemPflicht (.gemeinde 12000) = .ja := by decide +kernel

open AustrianLawLean.StmkHSchG.Hinweisgeber in
/-- **Frage:** Sie sind Landesbediensteter in der Steiermark und haben am 2. März 2026 von einer Maßnahme wegen Ihrer Meldung erfahren. Können Sie am 2. Juni 2026 noch geltend machen, dass sie unwirksam ist?
    **Antwort:** Ja, am 2. Juni 2026 ist es noch rechtzeitig, am 3. Juni nicht (§ 20 Abs 1 StHSchG: drei Monate ab Kenntnis). Statt dessen können Sie binnen sechs Monaten Schadenersatz oder Entschädigung verlangen (Abs 2). Beamte wenden sich an die Dienstbehörde. Ob die Maßnahme unwirksam ist, hängt von weiteren Voraussetzungen ab. -/
theorem frage_stmk_unwirksamkeit :
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    schadenersatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.HinweisgeberLaender
