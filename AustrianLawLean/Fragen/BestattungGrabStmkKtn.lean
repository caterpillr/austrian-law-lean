import AustrianLawLean.StmkLBG.Grab
import AustrianLawLean.StmkLBG.Strafen
import AustrianLawLean.StmkLBG.Totenbeschau
import AustrianLawLean.KtnBStG.Grab
import AustrianLawLean.KtnBStG.Strafen
import AustrianLawLean.KtnBStG.Totenbeschau

/-!
# Fragen: Gräber, Urnen, Überführung und Strafen in den Bestattungsgesetzen Steiermark und Kärnten

Beispielfragen an die Module `Grab`, `Totenbeschau` und `Strafen` des Steiermärkischen Leichenbestattungsgesetzes 2010 und des
Kärntner Bestattungsgesetzes. Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungGrabStmkKtn

/-- **Frage:** Genügt es in Kärnten für eine Umbettung, dass sie Ihnen wichtig ist und die Gesundheit nicht gefährdet?
**Antwort:** Offen, auch in Kärnten. Sie brauchen die Bewilligung des Bürgermeisters. Dafür müssen Sie Ihr Interesse glaubhaft machen, und
eine Gefahr für die Gesundheit muss ausgeschlossen sein. Dass dann bewilligt werden muss, steht im Gesetz nicht. -/
theorem frage_ktn_umbettung :
    AustrianLawLean.KtnBStG.Grab.exhumierung ⟨2026, 3, 1⟩ false .ja .umbettung .ja = some .moeglich := by decide

/-- **Frage:** Ihr Grab in Kärnten läuft am 1. März 2027 ab. Muss Ihnen das bis Anfang September 2026 mitgeteilt werden?
**Antwort:** Ja, in Kärnten muss die Mitteilung mindestens sechs Monate vorher kommen. Sie müssen sie also spätestens am 1. September 2026
bekommen. Am 2. September 2026 ist es zu spät. -/
theorem frage_ktn_mitteilung :
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Werden Sie in Kärnten nach dem Bestattungsgesetz bestraft, wenn Sie die Asche Ihrer Eltern vermischen?
**Antwort:** Offen, denn das Vermischen ist in Kärnten verboten, steht aber nicht bei den Strafen. Erlaubt ist es nur beim Verstreuen bei
einer Naturbestattung in einer Bestattungsanlage und bei einem tot- oder neugeborenen Kind mit seiner Mutter. Strafbar kann es
trotzdem sein, etwa wenn an der Urne nicht mehr erkennbar ist, von wem die Asche stammt. -/
theorem frage_ktn_vermischen :
    AustrianLawLean.KtnBStG.Strafen.folge ⟨2026, 3, 1⟩ .ascheVermischen false false = some .nichtImKatalog := by decide

/-- **Frage:** Dürfen Sie in Kärnten etwas Asche Ihres verstorbenen Vaters für ein Schmuckstück bekommen?
**Antwort:** Ja, in Kärnten, wenn es eine kleine Menge unter der Hälfte ist und Sie sie verlangen. Ihr Vater darf sich nicht dagegen erklärt
haben. Kein Angehöriger, der vor Ihnen kommt, darf etwas anderes verlangen. Die Asche wird nur beim Füllen der Urne entnommen,
später nicht mehr. -/
theorem frage_ktn_schmuckstueck :
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true true .ja 5 100 false = some .ja ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true false .ja 5 100 false = some .nein ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ true true true .ja 5 100 false = some .nein := by decide

/-- **Frage:** Dürfen Sie in Kärnten eine Aufbahrung in Ihrer Kirche abhalten, ohne jemanden zu fragen?
**Antwort:** Nein, in Kärnten brauchen Sie dafür die Bewilligung des Bürgermeisters. Gibt es in der Gemeinde keine Aufbahrungshalle und
spricht nichts Gesundheitliches dagegen, muss er sie erteilen. Gibt es eine Halle, darf er ohne solche Bedenken bewilligen, wenn
Aufbahrungen zu Hause ortsüblich sind. Ob er es sonst darf, sagt das Gesetz nicht. -/
theorem frage_ktn_kirche :
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ false .ja .nein = some .zuErteilen ∧
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ true .ja .ja = some .darfErteiltWerden ∧
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ true .ja .nein = some .offen := by decide

/-- **Frage:** Dürfen Sie in der Steiermark die Urne Ihres Angehörigen zu Hause aufbewahren?
**Antwort:** Ja, in der Steiermark mit Bewilligung der Gemeinde. Sie muss bewilligen, wenn sicher kein Missbrauch zu erwarten ist und
Anstand und gute Sitten gewahrt bleiben. Steht der Wille der verstorbenen Person dagegen, haben Sie diesen Anspruch nach unserer Lesart nicht. -/
theorem frage_stmk_urne :
    AustrianLawLean.StmkLBG.Grab.urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .ja = some .zuErteilen ∧
    AustrianLawLean.StmkLBG.Grab.urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .nein = some .keinAnspruch := by decide

/-- **Frage:** Sie haben in der Steiermark eine Urne zu Hause beantragt und drei Monate nichts gehört. Ist sie bewilligt?
**Antwort:** Ja, in der Steiermark gilt der Antrag nach Ablauf der drei Monate als bewilligt. Die Zeit läuft erst, wenn Ihr schriftlicher
Antrag vollständig ist, und die Behörde darf sie einmal verlängern. Haben Sie keine Zustelladresse in Österreich, gilt das nur,
wenn die Behörde Ihnen auf einem der gesetzlichen Wege zustellen kann. -/
theorem frage_stmk_urnenfiktion :
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false true none = some .nein ∧
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true none = some .ja := by
  decide +kernel

/-- **Frage:** Dürfen Sie in der Steiermark Ihre Mutter im Haus in einem geschlossenen Siedlungsgebiet aufbahren?
**Antwort:** Nein, in der Steiermark ist das dort nicht erlaubt. Bis zu zwölf Stunden dürfen Sie sie zum Abschiednehmen im Sterbehaus
lassen, wenn die Totenbeschauerin oder der Totenbeschauer zustimmt. -/
theorem frage_stmk_aufbahrung :
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus true) true true .ja .ja .ja = some .nein ∧
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 12 true) true true .ja .ja .ja =
      some .ja := by
  decide

/-- **Frage:** Werden Sie in der Steiermark bestraft, wenn Sie ohne die nötige Bewilligung eine Enterdigung vornehmen?
**Antwort:** Ja, in der Steiermark mit bis zu 5.000 Euro, sonst ersatzweise bis zu vier Wochen Haft. Ist die Tat schon gerichtlich strafbar,
wird nicht noch einmal nach diesem Gesetz bestraft. Für behördlich angeordnete Enterdigungen braucht man keine Bewilligung. -/
theorem frage_stmk_enterdigung :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung false = some (.uebertretung 500000 4) ∧
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung true = some .subsidiaer := by decide

/-- **Frage:** Werden Sie in der Steiermark bestraft, wenn Sie jemanden ohne Bewilligung auf Ihrem eigenen Grundstück begraben?
**Antwort:** Offen, ob das Bestattungsgesetz der Steiermark dafür eine Strafe vorsieht. Ohne Bewilligung dürfen Sie es jedenfalls nicht, und
ein eigenes Grab wird nur ausnahmsweise bewilligt. Die Strafbestimmung nennt nämlich die Regel über das Auflassen privater
Gräber und nicht die Regel über das Begraben außerhalb eines Friedhofs. -/
theorem frage_stmk_eigengrund :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .bestattungAusserhalbOhneBewilligung false = some .offen := by decide

/-- **Frage:** Werden Sie in der Steiermark bestraft, wenn Sie eine Urne ohne die nötige Bewilligung zu Hause aufbewahren?
**Antwort:** Ja, in der Steiermark ist das eine Verwaltungsübertretung mit bis zu 5.000 Euro Strafe. Ist die Tat schon gerichtlich
strafbar, wird nicht noch einmal nach diesem Gesetz bestraft. -/
theorem frage_stmk_urne_strafe :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .aschenwidrig false = some (.uebertretung 500000 4) := by decide

end AustrianLawLean.Fragen.BestattungGrabStmkKtn
