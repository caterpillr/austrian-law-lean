import AustrianLawLean.VbgVolksabstG.Stimmrecht
import AustrianLawLean.VbgVolksabstG.Volksbegehren
import AustrianLawLean.VbgVolksabstG.Ermittlung
import AustrianLawLean.VbgVolksabstG.Strafen

/-!
# Fragen: Stimmrecht, Volksbegehren von Gemeinden und Stimmkarte in Vorarlberg

Beispielfragen an die Module `VbgVolksabstG.Stimmrecht`, `VbgVolksabstG.Volksbegehren`, `VbgVolksabstG.Ermittlung` und
`VbgVolksabstG.Strafen` (Landes-Volksabstimmungsgesetz Vorarlberg, Gesetzesnummer 20000076, Fassung in Kraft am 29. Dezember 2026). Die Antworten
gelten für die genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksabstimmungVorarlbergStimmrecht

open AustrianLawLean.VbgVolksabstG
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie sind Deutsche oder Deutscher ohne österreichische Staatsbürgerschaft mit Hauptwohnsitz in einer Vorarlberger Gemeinde. Dürfen Sie 2027 bei einer Volksabstimmung in der
Gemeinde mitstimmen, und auch bei einer Volksabstimmung des Landes?
**Antwort:** Ja bei der Gemeinde, nein beim Land, wenn Sie nicht auch die österreichische Staatsbürgerschaft haben. Bei Abstimmungen nach dem Gemeindegesetz zählen auch ausländische Unionsbürger, bei Abstimmungen
nach der Landesverfassung nur Landesbürger und bestimmte ehemalige Landesbürger. Vorausgesetzt ist, dass Sie 16 Jahre alt und nicht vom Wahlrecht
ausgeschlossen sind (§ 2 Abs 1 und 3 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_unionsbuerger :
    stimmrechtGemeinde musterUnionsbuerger ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .ja ∧
      stimmrechtLand musterUnionsbuerger ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie waren Vorarlberger Landesbürger und sind am 15. Juni 2017 ins Ausland gezogen, wo Sie noch wohnen. Dürfen Sie bei einer
Volksabstimmung des Landes Vorarlberg mit Stichtag 16. Juni 2027 noch mitstimmen?
**Antwort:** Nein, die Verlegung des Hauptwohnsitzes liegt am Stichtag mehr als zehn Jahre zurück. Mit Stichtag 15. Juni 2027 wäre es noch
möglich gewesen, wenn Sie österreichische Staatsbürgerschaft haben und nicht vom Wahlrecht ausgeschlossen sind (§ 2 Abs 1 des
Landes-Volksabstimmungsgesetzes). -/
theorem frage_ausland_zehn_jahre :
    stimmrechtLand musterAusland ⟨2027, 6, 16⟩ ⟨2027, 8, 1⟩ = some .nein ∧
      stimmrechtLand musterAusland ⟨2027, 6, 15⟩ ⟨2027, 8, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie werden am 7. März 2027 sechzehn. Eine Volksabstimmung in Vorarlberg findet am 6. März 2027 statt. Dürfen Sie mitstimmen?
**Antwort:** Das ist offen. Nach einer Entscheidung des Verwaltungsgerichtshofs (95/08/0240) ist das Lebensjahr schon mit Ablauf des Tages vor dem
Geburtstag vollendet, nach einer älteren (84/03/0354) erst am Geburtstag. Ab dem 7. März 2027 wäre es ein Ja, am 5. März 2027 ein Nein, jeweils wenn
Sie auch die übrigen Voraussetzungen erfüllen (§ 2 Abs 1 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_volksabstimmungvorarlbergstimmrecht_alter :
    stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 6⟩ = some .offen ∧
      stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 7⟩ = some .ja ∧
      stimmrechtLand musterLandesbuerger ⟨2027, 1, 1⟩ ⟨2027, 3, 5⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie schicken Ihre Stimmkarte für eine Volksabstimmung in Vorarlberg am 7. Februar 2027 per Post. Das Gemeindeamt erhält sie erst am
Montag, 8. Februar. Wird Ihre Stimme gezählt?
**Antwort:** Nein, wenn die Abstimmung nicht wegen eines Hindernisses verlängert oder auf den nächsten Tag verschoben wurde (§ 53). Die Stimmkarte muss
spätestens bis zum Schließen des letzten Abstimmungslokals der Gemeinde beim Gemeindeamt sein. Der Tag der
Aufgabe bei der Post zählt nicht (§ 50 Abs 4 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_stimmkarte_post :
    stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 8⟩ 480 780 = some .nein ∧
      stimmkarteEinbezogen ⟨2027, 2, 7⟩ .nein musterStimmkarte = some .nein := by decide +kernel

/-- **Frage:** Sie haben bei der Briefwahl in Vorarlberg 2027 die eidesstattliche Erklärung auf der Stimmkarte nicht unterschrieben. Wird Ihre
Stimme trotzdem gezählt?
**Antwort:** Nein, die Stimmkarte wird ausgeschieden, wenn die Erklärung nicht von Ihnen oder Ihrer Vertrauensperson unter Angabe des Namens
abgegeben wurde (§ 54 Abs 1a des Landes-Volksabstimmungsgesetzes). -/
theorem frage_stimmkarte_ohne_erklaerung :
    stimmkarteEinbezogen ⟨2027, 2, 7⟩ .ja { musterStimmkarte with erklaerungAbgegeben := .nein } = some .nein := by decide

/-- **Frage:** Neun Vorarlberger Gemeinden haben ein Volksbegehren mit demselben Inhalt beantragt, und allen wurde stattgegeben. Liegt damit ein
Volksbegehren vor?
**Antwort:** Nein, es muss den Anträgen von mindestens zehn Gemeinden innerhalb von sechs Monaten stattgegeben werden (§ 21 Abs 1 des
Landes-Volksabstimmungsgesetzes). -/
theorem frage_zehn_gemeinden :
    zehnAntraegeBegehren 9 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
      zehnAntraegeBegehren 10 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie haben sich in Vorarlberg 2027 absichtlich zweimal für dasselbe Volksbegehren eingetragen, und die Tat ist kein Delikt, für das die
Gerichte zuständig sind. Ist das strafbar?
**Antwort:** Ja, das ist eine Verwaltungsübertretung: Die Bezirkshauptmannschaft kann eine Geldstrafe bis zu 700 Euro verhängen. Auch der Versuch ist
strafbar (§ 95 Abs 1, 2 und 4 des Landes-Volksabstimmungsgesetzes). -/
theorem frage_doppelt_eingetragen :
    strafbar .mehrfachEintragungOderFaelschung ⟨2027, 1, 1⟩ .ja .ja .nein .nein false = some .ja ∧
      strafbar .mehrfachEintragungOderFaelschung ⟨2027, 1, 1⟩ .ja .ja .nein .nein true = some .ja ∧ hoechststrafeCent = 70000 := by decide

end AustrianLawLean.Fragen.VolksabstimmungVorarlbergStimmrecht
