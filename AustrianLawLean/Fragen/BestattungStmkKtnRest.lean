import AustrianLawLean.StmkLBG.Anzeige
import AustrianLawLean.StmkLBG.Ueberfuehrung
import AustrianLawLean.StmkLBG.Friedhof
import AustrianLawLean.KtnBStG.Anzeige
import AustrianLawLean.KtnBStG.Anlagen

/-!
# Fragen: Todesfallsanzeige, Sarg, Überführung und Friedhof in der Steiermark und in Kärnten

Beispielfragen an die Module `Anzeige`, `Ueberfuehrung`, `Friedhof` und `Anlagen` zum Steiermärkischen
Leichenbestattungsgesetz 2010 und zum Kärntner Bestattungsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der
Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungStmkKtnRest

/-- **Frage:** Bei einer Totgeburt in der Steiermark hat schon jemand anderer angezeigt. Muss die beigezogene Hebamme trotzdem
anzeigen?
**Antwort:** Ja, in der Steiermark muss die beigezogene Ärztin, der Arzt oder die Hebamme anzeigen. Andere Anzeigen ändern daran nichts. -/
theorem frage_stmk_totgeburt :
    AustrianLawLean.StmkLBG.Anzeige.beigezogenePflichtig ⟨2026, 3, 1⟩ true true true = some true := by decide

/-- **Frage:** Darf ein Verstorbener in der Steiermark in einem Metallsarg in ein Erdgrab?
**Antwort:** Nein, in der Steiermark sind für die Beerdigung dicht schließende Särge aus Holz oder gleichwertigem verrottbarem Material
vorgesehen. In der Gruft ist der Metallsarg dagegen richtig. -/
theorem frage_stmk_metallsarg :
    AustrianLawLean.StmkLBG.Ueberfuehrung.sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .metall true true .ja .ja .ja = some .nein ∧
    AustrianLawLean.StmkLBG.Ueberfuehrung.sargZulaessig ⟨2026, 3, 1⟩ .gruft .metall true true .ja .ja .ja = some .ja := by
  decide

/-- **Frage:** Und in Kärnten: Darf der Metallsarg in ein Erdgrab?
**Antwort:** Ja, in Kärnten darf er das, wenn er dicht schließt, den Zerfall nicht behindert und ungefährlich ist. Dort sind für Erdgräber
Särge aus Holz, Metall oder gleichwertigem verrottbarem Material vorgesehen. -/
theorem frage_ktn_metallsarg :
    AustrianLawLean.KtnBStG.Anlagen.sargZulaessig ⟨2026, 3, 1⟩ .erdgrab .metall true true .offen .ja = some .ja := by decide

/-- **Frage:** Ihre Familie will in Kärnten einen Angehörigen in der eigenen Familiengruft bestatten. Gehört eine Cousine
ersten Grades zum Kreis der Familie?
**Antwort:** Ja, in Kärnten gehört sie dazu. Sie ist im vierten Grad der Seitenlinie verwandt, und so weit reicht die Aufzählung. Ein
Verwandter fünften Grades ist nicht genannt; ob er trotzdem zählt, ist offen. Für die Bestattung brauchen Sie außerdem die
Bewilligung der Beisetzung und den in der Bewilligung der Gruft genannten Personenkreis. -/
theorem frage_ktn_familie :
    AustrianLawLean.KtnBStG.Anlagen.familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 4) = some .ja ∧
    AustrianLawLean.KtnBStG.Anlagen.familie ⟨2026, 3, 1⟩ (.verwandtSeitenlinie 5) = some .offen := by decide

/-- **Frage:** Darf man in Kärnten eine Urne bei Ihnen zu Hause abgeben?
**Antwort:** Nein. In Kärnten darf die Urne nur an den Rechtsträger einer Bestattungsanlage, an ein
befugtes Bestattungsunternehmen oder, bei einer Beisetzung außerhalb Kärntens, an eine Person mit vergleichbarer
behördlicher Bewilligung ausgefolgt werden. -/
theorem frage_ktn_urne :
    AustrianLawLean.KtnBStG.Anlagen.urneAusfolgen ⟨2026, 3, 1⟩ .sonst = some false := by decide

/-- **Frage:** Ein Friedhof in Kärnten wurde 2019 noch vor dem 1. August aufgelassen, die letzte Erdbestattung war 2010. Musste
der Bürgermeister die Umbettung anordnen?
**Antwort:** Ja, das musste er nach dem damaligen Kärntner Recht. Bei Auflassungen seit dem 1. August 2019 muss in Kärnten zuerst der
Betreiber selbst Leichenreste und Urnen in eine andere Anlage bringen; tut er das nicht, trägt es ihm der Bürgermeister auf. -/
theorem frage_ktn_umbettung_alt :
    AustrianLawLean.KtnBStG.Anlagen.umbettungAnordnungAlt ⟨2019, 7, 31⟩ ⟨2010, 5, 5⟩ = some true ∧
    AustrianLawLean.KtnBStG.Anlagen.sorgeFuerReste ⟨2019, 8, 1⟩ true false = some .rechtstraeger ∧
    AustrianLawLean.KtnBStG.Anlagen.sorgeFuerReste ⟨2019, 8, 1⟩ false true = some .bescheidAnRechtstraeger := by decide +kernel

/-- **Frage:** Ein kirchlicher Friedhof in der Steiermark will Sie nicht aufnehmen, weil Sie einen anderen Glauben haben. Am
Sterbeort gibt es weder einen Friedhof Ihrer Religionsgemeinschaft noch einen Gemeindefriedhof. Darf er das?
**Antwort:** Nein, in der Steiermark darf seine Friedhofsordnung Sie dann nicht ausschließen, auch ohne Familiengrab. -/
theorem frage_stmk_ausschluss :
    AustrianLawLean.StmkLBG.Friedhof.ausschlussVerboten ⟨2026, 3, 1⟩ true true false false false = some true := by decide

/-- **Frage:** Ein Behandlungsbericht kommt in Kärnten erst nach dem Totenbeschauschein. Ist das rechtzeitig?
**Antwort:** Nein, in Kärnten muss er spätestens vor der Ausstellung des Scheins beim Totenbeschauer sein. -/
theorem frage_ktn_bericht :
    AustrianLawLean.KtnBStG.Anzeige.berichtRechtzeitig ⟨2026, 3, 1⟩ 20 (some 10) = some false := by decide

end AustrianLawLean.Fragen.BestattungStmkKtnRest
