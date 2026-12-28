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
/-- **Frage:** Ein steirischer Kindergarten geht regelmäßig mit einer Gruppe zum Spielplatz in der Nachbarschaft, ohne
    Verkehrsgefahr. Reichen für 20 Kinder zwei Betreuungspersonen (§ 23 Abs 3 StKBBG 2019)?
    **Antwort:** Ja, wenn keine Gefährdung der Kinder zu erwarten ist. Zwei Personen aus dem Betreuungspersonal je Gruppe genügen
    dann statt des Schlüssels von einer Person je sechs Kinder. -/
theorem frage_spielplatz :
    aufsichtReicht ⟨2027, 3, 1⟩ ⟨0, 20, 0, 0⟩ 2 (musterSpaziergang .ja) = some .reicht := by
  decide

open AustrianLawLean.StmkKBBG.Aufsicht in
/-- **Frage:** Die Kindergartengruppe in der Steiermark fährt mit dem Bus in ein Museum, sieben Kinder zwischen drei und sechs
    Jahren. Reicht eine Aufsichtsperson (§ 23 Abs 3 StKBBG 2019)?
    **Antwort:** Nein. Je sechs Kinder ist eine Aufsichtsperson nötig, für sieben also zwei. -/
theorem frage_museum :
    aufsichtReicht ⟨2027, 3, 1⟩ ⟨0, 7, 0, 0⟩ 1 { musterOhneAusnahme with kindergarten := true, personal := 1 } = some .zuWenig := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Ihr Kind war bis 1. März 2027 in einem steirischen Kindergarten und soll nach einer Pause am 3. Juni 2027 wieder
    hin. Müssen Sie es neu im Kinderportal vormerken, wenn die Vormerkung für Kindergärten im Echtbetrieb ist (§ 27a StKBBG
    2019)?
    **Antwort:** Ja. Die Unterbrechung dauert mehr als drei Monate. -/
theorem frage_vormerken :
    vormerkung ⟨2027, 5, 1⟩ true true false false ⟨2027, 3, 1⟩ ⟨2027, 6, 3⟩ = some .noetig := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Zwei Kinder aus dem Einzugsgebiet, eines fünf und eines vier Jahre alt, wollen in denselben steirischen Kindergarten,
    der nur noch einen Platz hat und kein Betriebskindergarten ist. Bekommt das fünfjährige Kind Vorrang (§ 28 Abs 2 StKBBG 2019)?
    **Antwort:** Ja. Es steht dem Schuleintritt näher und ist noch nicht schulpflichtig. -/
theorem frage_vorrang :
    reihung ⟨true, false, ⟨2022, 3, 1⟩⟩ ⟨true, false, ⟨2023, 3, 1⟩⟩ = .ersteVor := by
  decide

open AustrianLawLean.StmkKBBG.Aufnahme in
/-- **Frage:** Der steirische Kindergarten sperrt in den Sommerferien ganz zu. Zahlen Sie den Beitrag zwölfmal im Jahr (§ 33
    StKBBG 2019)?
    **Antwort:** Nein. Er ist in zehn Teilbeträgen einzuheben. -/
theorem frage_teilbetraege :
    teilbetraege ⟨2027, 3, 1⟩ true .stillgelegt = some (10, 0) := by
  decide

open AustrianLawLean.StmkKBBG.Tageseltern in
/-- **Frage:** Eine Tagesmutter in der Steiermark betreut im Regelfall vier Tageskinder und hat zwei eigene Kinder über drei
    Jahre. Darf sie (§ 51 Abs 2 StKBBG 2019)?
    **Antwort:** Ja. Vier Tageskinder und insgesamt sechs Kinder sind erlaubt, solange weder ein Kind unter drei noch eines mit
    besonderen Erziehungsansprüchen dabei ist und die Landesregierung die Zahl nicht mit Bescheid eingeschränkt hat. -/
theorem frage_tagesmutter :
    belegungZulaessig ⟨2027, 3, 1⟩ beispielNeu .regel .offen none false ⟨4, 2, 0, 0, false, 6, 0⟩ = some .ja := by
  decide

open AustrianLawLean.StmkKBBG.Tageseltern in
/-- **Frage:** Die Strafregisterbescheinigung der Tagesmutter in der Steiermark wurde am 15. Jänner 2027 ausgestellt. Taugt sie
    am 16. April 2027 noch (§ 52 Abs 5 StKBBG 2019)?
    **Antwort:** Nein. Sie darf nicht älter als drei Monate sein. -/
theorem frage_strafregister :
    bewilligungZuErteilen ⟨2027, 4, 16⟩ musterAntrag = some .nein := by
  decide

open AustrianLawLean.StmkKBBG.Errichtung in
/-- **Frage:** Eine Gemeinde in der Steiermark will einen Kindergarten in einem Raum von 59 Quadratmetern je Gruppe einrichten.
    Entspricht das den Mindestflächen (§ 42 Abs 1 StKBBG 2019)?
    **Antwort:** Nein. Der Gruppenraum muss mindestens 60 Quadratmeter haben; ein Abgehen ist nur in begründeten Fällen
    möglich. -/
theorem frage_gruppenraum :
    raeumeEingehalten ⟨2027, 3, 1⟩ .kindergarten 59 0 0 = some false := by
  decide

open AustrianLawLean.StmkKBBG.Errichtung in
/-- **Frage:** Ein Verein hat seit 2025 eine Errichtungsbewilligung für eine Kinderkrippe in der Steiermark, aber nie geöffnet. Ist das
    Betriebsrecht am 2. März 2027 erloschen, wenn die zwei Jahre am 1. März 2025 begannen (§ 44 Abs 2 StKBBG 2019)?
    **Antwort:** Ja. Zwei Jahre ohne Aufnahme des Betriebs sind vorbei. -/
theorem frage_erloschen :
    erloschen ⟨2027, 3, 2⟩ (.ruhtSeit ⟨2025, 3, 1⟩) = some true := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungSteiermark
