import AustrianLawLean.StmkKBBG.Aufnahme
import AustrianLawLean.StmkKBBG.Aufsicht
import AustrianLawLean.StmkKBBG.Errichtung
import AustrianLawLean.StmkKBBG.Tageseltern

/-!
# Fragen: Kinderbetreuung in der Steiermark (Aufsicht, Aufnahme, Beitrag, Tageseltern, Einrichtungen)

Beispielfragen an die Module zum Steiermärkischen Kinderbildungs- und -betreuungsgesetz 2019. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungSteiermark

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkKBBG

open AustrianLawLean.StmkKBBG.Aufsicht in
/-- **Frage:** Sie leiten einen Kindergarten in der Steiermark und gehen mit 20 Kindern regelmäßig auf den Spielplatz nebenan, ohne
Verkehrsgefahr. Reichen zwei Betreuungspersonen?
**Antwort:** Ja, wenn für die Kinder keine Gefahr zu erwarten ist. Dann genügen zwei Personen aus dem Betreuungspersonal je Gruppe
statt einer für je sechs Kinder (§ 23 Abs 3 Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_spielplatz :
    aufsichtReicht ⟨2027, 3, 1⟩ ⟨0, 20, 0, 0⟩ 2 (musterSpaziergang .ja) = some .reicht := by
  decide

open AustrianLawLean.StmkKBBG.Aufsicht in
/-- **Frage:** Sie fahren in der Steiermark mit sieben Kindergartenkindern mit dem Bus ins Museum. Reicht eine Aufsichtsperson?
**Antwort:** Nein. Für je sechs Kinder braucht es eine Person, für sieben also zwei (§ 23 Abs 3 Steiermärkisches Kinderbildungs- und
-betreuungsgesetz 2019). -/
theorem frage_museum :
    aufsichtReicht ⟨2027, 3, 1⟩ ⟨0, 7, 0, 0⟩ 1 { musterOhneAusnahme with kindergarten := true, personal := 1 } = some .zuWenig := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Ihr Kind war bis 1. März 2027 in einem Kindergarten in der Steiermark und soll nach einer Pause am 3. Juni 2027 wieder
hin. Müssen Sie es neu im Kinderportal vormerken, wenn die Vormerkung dort schon läuft?
**Antwort:** Ja. Die Pause dauert mehr als drei Monate (§ 27a Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_vormerken :
    vormerkung ⟨2027, 5, 1⟩ true true false false ⟨2027, 3, 1⟩ ⟨2027, 6, 3⟩ = some .noetig := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Ihr fünfjähriges und ein vierjähriges Kind aus dem Einzugsgebiet wollen in denselben Kindergarten in der Steiermark, der
nur noch einen Platz hat und kein Betriebskindergarten ist. Geht Ihr Kind vor?
**Antwort:** Ja. Unter den Kindern aus dem Gebiet muss jenes vorgehen, das dem Schuleintritt am nächsten ist und noch nicht
schulpflichtig ist (§ 28 Abs 2 Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_stmk_vorrang :
    reihung ⟨true, false, ⟨2022, 3, 1⟩⟩ ⟨true, false, ⟨2023, 3, 1⟩⟩ = .ersteVor := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Der Kindergarten Ihres Kindes in der Steiermark sperrt in den Sommerferien ganz zu. Zahlen Sie den Beitrag zwölfmal im
Jahr?
**Antwort:** Nein, er wird in zehn Teilbeträgen eingehoben (§ 33 Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_teilbetraege :
    teilbetraege ⟨2027, 3, 1⟩ true .stillgelegt = some (10, 0) := by
  decide

open AustrianLawLean.StmkKBBG.Tageseltern in
/-- **Frage:** Sie sind Tagesmutter in der Steiermark und haben zwei eigene Kinder über drei Jahre. Dürfen Sie vier Tageskinder
betreuen?
**Antwort:** Ja, insgesamt sechs Kinder sind erlaubt, solange weder ein Kind unter drei noch eines mit besonderem Förderbedarf dabei
ist und kein Bescheid die Zahl einschränkt (§ 51 Abs 2 Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_stmk_tagesmutter :
    belegungZulaessig ⟨2027, 3, 1⟩ beispielNeu .regel .offen none false ⟨4, 2, 0, 0, false, 6, 0⟩ = some .ja := by
  decide

open AustrianLawLean.StmkKBBG.Tageseltern in
/-- **Frage:** Ihre Strafregisterbescheinigung für die Tagesmutter-Bewilligung in der Steiermark ist vom 15. Jänner 2027. Gilt sie am
16. April 2027 noch?
**Antwort:** Nein, sie darf nicht älter als drei Monate sein (§ 52 Abs 5 Steiermärkisches Kinderbildungs- und -betreuungsgesetz
2019). -/
theorem frage_strafregister :
    bewilligungZuErteilen ⟨2027, 4, 16⟩ musterAntrag = some .nein := by
  decide

open AustrianLawLean.StmkKBBG.Errichtung in
/-- **Frage:** Sie planen in der Steiermark einen Kindergarten mit Gruppenräumen von 59 Quadratmetern. Reicht das?
**Antwort:** Nein, der Gruppenraum muss mindestens 60 Quadratmeter haben. Davon abgewichen werden kann nur in begründeten Fällen
(§ 42 Abs 1 Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019). -/
theorem frage_gruppenraum :
    raeumeEingehalten ⟨2027, 3, 1⟩ .kindergarten 59 0 0 = some false := by
  decide

open AustrianLawLean.StmkKBBG.Errichtung in
/-- **Frage:** Ihr Verein hat seit März 2025 eine Errichtungsbewilligung für eine Kinderkrippe in der Steiermark und nie geöffnet. Ist das
Recht auf Betrieb am 2. März 2027 erloschen?
**Antwort:** Ja, zwei Jahre ohne Betriebsaufnahme sind vorbei (§ 44 Abs 2 Steiermärkisches Kinderbildungs- und -betreuungsgesetz
2019). -/
theorem frage_erloschen :
    erloschen ⟨2027, 3, 2⟩ (.ruhtSeit ⟨2025, 3, 1⟩) = some true := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungSteiermark
