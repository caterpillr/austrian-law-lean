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
/-- **Frage:** Muss meine Gemeinde in Kärnten mit 12 000 Einwohnern und 40 Dienstnehmern eine interne Meldestelle für Hinweise einrichten?
    **Antwort:** Nein. Unter 50 Dienstnehmern ist eine Gemeinde nach § 7 Abs 1 lit b K-HSchG befreit. -/
theorem frage_krnt_gemeinde_befreit :
    internePflicht (.gemeinde 12000 40) = .nein := by decide +kernel

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Muss die interne Meldestelle in Kärnten meine nicht anonyme Meldung vom 2. März 2026 bis zum 9. März 2026 bestätigen?
    **Antwort:** Ja, binnen sieben Tagen ab dem Einlangen (§ 10 Abs 2 K-HSchG). Am 10. März wäre es zu spät. -/
theorem frage_krnt_bestaetigung :
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel

open AustrianLawLean.KrntHSchG.Hinweisgeber in
/-- **Frage:** Muss die Meldestelle in Kärnten meine anonyme Meldung bestätigen?
    **Antwort:** Nein, nach diesem Gesetz nicht: Das Gesetz gilt nicht für anonyme Meldungen (§ 2 Abs 5 K-HSchG). -/
theorem frage_krnt_anonym :
    bestaetigungEnde ⟨⟨2026, 3, 2⟩, true⟩ = none := by decide +kernel

/-! ## Oberösterreich -/

open AustrianLawLean.OoeHSchG.Hinweisgeber in
/-- **Frage:** Muss die interne Meldestelle in Oberösterreich die Rückmeldung zu meiner Meldung vom 2. März 2026, die nicht bestätigt wurde, bis zum 9. Juni 2026 geben?
    **Antwort:** Ja, bis 9. Juni 2026. Die Frist läuft drei Monate ab dem Ablauf der sieben Tage nach dem Eingang (§ 6 Abs 4 Oö. Hinweis-Schutzgesetz). -/
theorem frage_ooe_rueckmeldung :
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 9⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 10⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeHSchG.Hinweisgeber in
/-- **Frage:** Muss ein Gemeindeverband in Oberösterreich mit 50 Dienstnehmern eine interne Meldestelle haben, auch wenn seine Mitgliedsgemeinden
    zusammen nur 5 000 Einwohner haben?
    **Antwort:** Ja. In Oberösterreich zählt bei Gemeindeverbänden nur die Zahl der Dienstnehmer (§ 5 Abs 2 Z 2 Oö. Hinweis-Schutzgesetz). -/
theorem frage_ooe_gemeindeverband :
    internePflicht (.gemeindeverband 50) = .ja := by decide +kernel

/-! ## Steiermark -/

open AustrianLawLean.StmkHSchG.Hinweisgeber in
/-- **Frage:** Muss eine Gemeinde in der Steiermark mit 12 000 Einwohnern und 20 Dienstnehmern ein internes Hinweisgebersystem haben?
    **Antwort:** Ja. Die Steiermark zählt bei Gemeinden nur die Einwohner (§ 8 Abs 1 Z 2 StHSchG). -/
theorem frage_stmk_gemeinde :
    interneSystemPflicht (.gemeinde 12000) = .ja := by decide +kernel

open AustrianLawLean.StmkHSchG.Hinweisgeber in
/-- **Frage:** Ich bin Landesbediensteter in der Steiermark. Kann ich am 2. Juni 2026 noch geltend machen, dass eine Maßnahme wegen meiner Meldung
    unwirksam ist, wenn ich sie am 2. März 2026 erfahren habe?
    **Antwort:** Ja, am 2. Juni 2026 ist es noch rechtzeitig, am 3. Juni nicht (§ 20 Abs 1 StHSchG: drei Monate ab Kenntnis). Ob die Maßnahme wirklich unwirksam ist, hängt von weiteren Voraussetzungen ab. -/
theorem frage_stmk_unwirksamkeit :
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.HinweisgeberLaender
