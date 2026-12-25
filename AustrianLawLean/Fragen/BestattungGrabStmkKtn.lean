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

/-- **Frage:** Sie wollen in Kärnten eine verstorbene Person vom Friedhof in eine andere Gemeinde umbetten lassen. Genügt es,
dass Ihnen das wichtig ist und keine Gefahr für die Gesundheit besteht?
**Antwort:** Offen. Sie brauchen die Bewilligung des Bürgermeisters. Umbettung ist ein zulässiger Zweck, wenn Sie ein Interesse
glaubhaft machen und eine Gefahr ausgeschlossen ist. Das Gesetz sagt aber nicht, dass dann bewilligt werden muss. -/
theorem frage_ktn_umbettung :
    AustrianLawLean.KtnBStG.Grab.exhumierung ⟨2026, 3, 1⟩ false .ja .umbettung .ja = some .moeglich := by decide

/-- **Frage:** Ihr Grab in Kärnten läuft am 1. März 2027 ab. Muss Ihnen der Friedhof das schon im Herbst 2026 sagen?
**Antwort:** Ja. Die Mitteilung muss mindestens sechs Monate vorher kommen, also spätestens am 1. September 2026. Eine
Mitteilung vom 3. September 2026 ist zu spät. -/
theorem frage_ktn_mitteilung :
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 3⟩ ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Werden Sie in Kärnten nach dem Bestattungsgesetz bestraft, wenn Sie die Asche Ihrer Eltern vermischen?
**Antwort:** Nein. Das Vermischen ist zwar verboten (außer bei einem tot- oder neugeborenen Kind mit der Mutter und beim
Verstreuen), steht aber nicht im Strafkatalog. Andere Verstöße stehen darin, etwa eine Beisetzung außerhalb einer
Bestattungsanlage; andere Vorschriften sind damit nicht geprüft. -/
theorem frage_ktn_vermischen :
    AustrianLawLean.KtnBStG.Strafen.folge ⟨2026, 3, 1⟩ .ascheVermischen false false = some .nichtImKatalog := by decide

/-- **Frage:** Dürfen Sie in Kärnten eine kleine Menge Asche Ihres verstorbenen Vaters für ein Schmuckstück bekommen?
**Antwort:** Ja, wenn er sich nicht dagegen erklärt hat, Sie es verlangen, es eine kleine Menge unter der Hälfte ist und sie
beim Füllen der Urne entnommen wird. Aus einer schon verschlossenen oder beigesetzten Urne erlaubt das Gesetz es nicht. -/
theorem frage_ktn_schmuckstueck :
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true true .ja 5 100 = some .ja ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true false .ja 5 100 = some .nein ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ true true true .ja 5 100 = some .nein := by decide

/-- **Frage:** Darf die Aufbahrung in Kärnten in Ihrer Kirche stattfinden, ohne dass Sie jemanden fragen?
**Antwort:** Nein. Außerhalb der Aufbahrungshalle braucht es die Bewilligung des Bürgermeisters. Hat die Gemeinde eine Halle,
darf er sie nur erteilen, wenn Hausaufbahrungen ortsüblich sind und keine sanitären Bedenken bestehen. -/
theorem frage_ktn_kirche :
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ true .ja .nein = some .nichtZuErteilen ∧
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ true .ja .ja = some .darfErteiltWerden := by decide

/-- **Frage:** Sie wollen in der Steiermark die Urne zu Hause aufbewahren. Geht das?
**Antwort:** Ja, mit Bewilligung der Gemeinde, und die ist zu erteilen, wenn mit Sicherheit kein Missbrauch zu erwarten ist,
es nicht gegen Anstand und gute Sitten verstößt und es dem Willen der verstorbenen Person (sonst der Berechtigten)
entspricht. -/
theorem frage_stmk_urne :
    AustrianLawLean.StmkLBG.Grab.urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .ja = some .zuErteilen ∧
    AustrianLawLean.StmkLBG.Grab.urneAusserhalb ⟨2026, 3, 1⟩ .ja .ja .nein = some .keinAnspruch := by decide

/-- **Frage:** Sie haben in der Steiermark eine Urne außerhalb eines Friedhofs beantragt und seit drei Monaten nichts gehört.
Gilt der Antrag als bewilligt?
**Antwort:** Ja, nach Ablauf von drei Monaten ab Einlangen eines mängelfreien schriftlichen Antrags, wenn die Behörde die Frist nicht
verlängert hat und Sie im Inland zustellbar sind oder eine der Alternativen erfüllen. -/
theorem frage_stmk_fiktion :
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false true none = some .nein ∧
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true none = some .ja := by
  decide +kernel

/-- **Frage:** Darf man in der Steiermark in einem geschlossenen Siedlungsgebiet die verstorbene Mutter zu Hause aufbahren?
**Antwort:** Nein. Sie dürfen sie aber bis zu zwölf Stunden zur Verabschiedung im Sterbehaus lassen, wenn der Totenbeschauer
zustimmt. -/
theorem frage_stmk_aufbahrung :
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus true) true true .ja .ja = some .nein ∧
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 12 true) true true .ja .ja =
      some .ja := by
  decide

/-- **Frage:** Wird in der Steiermark bestraft, wer ohne die nötige Bewilligung eine Enterdigung vornimmt?
**Antwort:** Ja, mit bis zu 5.000 Euro, bei Uneinbringlichkeit bis zu vier Wochen Ersatzfreiheitsstrafe, sofern die Tat nicht
schon gerichtlich strafbar ist. Behördlich angeordnete Enterdigungen brauchen keine Bewilligung. -/
theorem frage_stmk_enterdigung :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung false = some (.uebertretung 500000 4) ∧
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung true = some .subsidiaer := by decide

/-- **Frage:** Ist in der Steiermark klar, dass ein Begräbnis eines Leichnams auf dem eigenen Grundstück ohne Bewilligung nach
dem Bestattungsgesetz strafbar ist?
**Antwort:** Offen. Die Bewilligung braucht man. Die Strafbestimmung nennt aber den Absatz, der die Auflassung privater
Grabstätten regelt, nicht den über die Beisetzung außerhalb des Friedhofs. Wer dagegen eine Urne ohne die nötige Bewilligung
zu Hause beisetzt oder verwahrt, begeht eine Übertretung. -/
theorem frage_stmk_eigengrund :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .bestattungAusserhalbOhneBewilligung false = some .offen ∧
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .aschenwidrig false = some (.uebertretung 500000 4) := by decide

end AustrianLawLean.Fragen.BestattungGrabStmkKtn
