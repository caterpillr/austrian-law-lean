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
**Antwort:** Offen. Sie brauchen dafür die Bewilligung des Bürgermeisters. Voraussetzung ist, dass Sie ein Interesse an der
Umbettung glaubhaft machen und eine Gesundheitsgefahr ausgeschlossen ist. Das Gesetz sagt aber nicht, dass dann bewilligt
werden muss. -/
theorem frage_ktn_umbettung :
    AustrianLawLean.KtnBStG.Grab.exhumierung ⟨2026, 3, 1⟩ false .ja .umbettung .ja = some .moeglich := by decide

/-- **Frage:** Ihr Grab in Kärnten läuft am 1. März 2027 ab. Muss Ihnen der Friedhof das schon im Herbst 2026 sagen?
**Antwort:** Ja. Die Mitteilung muss mindestens sechs Monate vorher kommen, also spätestens am 1. September 2026. Bis dahin
reicht der Herbstanfang; eine Mitteilung ab 3. September 2026 ist zu spät. -/
theorem frage_ktn_mitteilung :
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    AustrianLawLean.KtnBStG.Grab.mitteilungRechtzeitig ⟨2026, 9, 3⟩ ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Werden Sie in Kärnten nach dem Bestattungsgesetz bestraft, wenn Sie die Asche Ihrer Eltern vermischen?
**Antwort:** Offen. Das Vermischen ist verboten (außer bei einem tot- oder neugeborenen Kind mit der Mutter und beim
Verstreuen), das Verbot selbst steht aber nicht im Strafkatalog. Strafbar kann es trotzdem sein, etwa wenn eine Urne nicht mehr
erkennen lässt, von wem die Asche stammt, oder wenn ein Bescheid oder eine Verordnung verletzt wird. -/
theorem frage_ktn_vermischen :
    AustrianLawLean.KtnBStG.Strafen.folge ⟨2026, 3, 1⟩ .ascheVermischen false false = some .nichtImKatalog := by decide

/-- **Frage:** Dürfen Sie in Kärnten eine kleine Menge Asche Ihres verstorbenen Vaters für ein Schmuckstück bekommen?
**Antwort:** Ja, wenn er sich nicht dagegen erklärt hat, kein in der Reihenfolge vorgehender Verwandter Widersprechendes
verlangt, Sie es verlangen, es eine kleine Menge unter der Hälfte ist und sie
beim Füllen der Urne entnommen wird. Aus einer schon verschlossenen oder beigesetzten Urne erlaubt das Gesetz es nicht. -/
theorem frage_ktn_schmuckstueck :
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true true .ja 5 100 false = some .ja ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ false true false .ja 5 100 false = some .nein ∧
    AustrianLawLean.KtnBStG.Totenbeschau.entnahmeZulaessig ⟨2026, 3, 1⟩ true true true .ja 5 100 false = some .nein := by decide

/-- **Frage:** Darf die Aufbahrung in Kärnten in Ihrer Kirche stattfinden, ohne dass Sie jemanden fragen?
**Antwort:** Nein. Außerhalb der Aufbahrungshalle braucht es die Bewilligung des Bürgermeisters. Hat die Gemeinde eine Halle,
darf er sie erteilen, wenn Hausaufbahrungen ortsüblich sind und keine sanitären Bedenken bestehen; ob er sie sonst erteilen
darf, sagt das Gesetz nicht deutlich. -/
theorem frage_ktn_kirche :
    AustrianLawLean.KtnBStG.Totenbeschau.aufbahrungAusserhalb ⟨2026, 3, 1⟩ true .ja .nein = some .offen ∧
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
theorem frage_stmk_urnenfiktion :
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 2⟩ ⟨2026, 3, 2⟩ false true none = some .nein ∧
    AustrianLawLean.StmkLBG.Grab.genehmigt .urneAusserhalb ⟨2026, 6, 3⟩ ⟨2026, 3, 2⟩ false true none = some .ja := by
  decide +kernel

/-- **Frage:** Ihre Mutter ist in einem Haus in einem geschlossenen Siedlungsgebiet in der Steiermark gestorben. Dürfen Sie sie dort
aufbahren?
**Antwort:** Nein. Sie dürfen sie aber bis zu zwölf Stunden zur Verabschiedung im Sterbehaus lassen, wenn der Totenbeschauer
zustimmt. -/
theorem frage_stmk_aufbahrung :
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.haus true) true true .ja .ja .ja = some .nein ∧
    AustrianLawLean.StmkLBG.Totenbeschau.aufbahrungZulaessig ⟨2026, 3, 1⟩ (.sterbehausAbschied 12 true) true true .ja .ja .ja =
      some .ja := by
  decide

/-- **Frage:** Wird in der Steiermark bestraft, wer ohne die nötige Bewilligung eine Enterdigung vornimmt?
**Antwort:** Ja, mit bis zu 5.000 Euro, bei Uneinbringlichkeit bis zu vier Wochen Ersatzfreiheitsstrafe, sofern die Tat nicht
schon gerichtlich strafbar ist. Behördlich angeordnete Enterdigungen brauchen keine Bewilligung. -/
theorem frage_stmk_enterdigung :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung false = some (.uebertretung 500000 4) ∧
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .enterdigungOhneBewilligung true = some .subsidiaer := by decide

/-- **Frage:** Werden Sie in der Steiermark nach dem Bestattungsgesetz bestraft, wenn Sie einen Leichnam ohne Bewilligung auf dem
eigenen Grundstück begraben?
**Antwort:** Offen. Die Bewilligung braucht man. Die Strafbestimmung nennt aber den Absatz, der die Auflassung privater
Grabstätten regelt, nicht den über die Beisetzung außerhalb des Friedhofs. Wer dagegen eine Urne ohne die nötige Bewilligung
zu Hause beisetzt oder verwahrt, begeht eine Übertretung, sofern die Tat nicht gerichtlich strafbar ist. -/
theorem frage_stmk_eigengrund :
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .bestattungAusserhalbOhneBewilligung false = some .offen ∧
    AustrianLawLean.StmkLBG.Strafen.folge ⟨2026, 3, 1⟩ .aschenwidrig false = some (.uebertretung 500000 4) := by decide

end AustrianLawLean.Fragen.BestattungGrabStmkKtn
