import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Verlassenschaftskurator, Aufforderung zum Erbantritt und Erbantrittserklärung (§§ 156 bis 160a AußStrG)

Kurator, Aufforderung mit Bedenkzeit, unbekannte Erben, Inhalt der Erbantrittserklärung und widersprechende Erklärungen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 156 (`NOR40204946`), § 157 (`NOR40204947`), § 158 (`NOR40173157`), § 159 (`NOR40046787`), § 160 (`NOR40046788`), § 160a (`NOR40173167`). Gilt ab: § 156 Abs 3 und § 157 Abs 3 im heutigen Wortlaut seit 1. August 2018. `vertreterDurchPflegschaftsgericht` antwortet davor nicht, obwohl die Vorfassung nur anders formuliert war (‚sonst Pflegebefohlener‘ statt ‚sonst schutzberechtigte Person‘); `saeumnis157` führt kein Datum und rechnet die heutige Rechtslage; die übrigen Absätze je nach `AussStrG.Geltung`; § 160a für Todesfälle ab 17. August 2015; § 158 Abs 1 und 2 für Verfahren, die nach dem 31. Dezember 2016 anhängig wurden (davor nur andere Bezeichnungen).

Vorfassungen, mit denen verglichen wurde: § 156 (`NOR40046784`), § 156 (`NOR40173156`), § 157 (`NOR40046785`), § 158 (`NOR40046786`).

Zitate:
* **§ 156 AußStrG:**
  * § 156 Abs 1 Satz 1: „Zur Durchführung der Abhandlung hat das Verlassenschaftsgericht über die Bestellung von Kuratoren in den Fällen des § 5 Abs. 2 Z 1 lit. a und Z 2 lit. a sowie für die Verlassenschaft von Amts wegen oder auf Antrag zu entscheiden.“
  * § 156 Abs 1 Satz 2: „Ist der Aufenthalt bekannter Erben oder Pflichtteilsberechtigter unbekannt, so hat das Verlassenschaftsgericht für sie einen Kurator im Sinne des § 5 Abs. 2 Z 2 lit. b zu bestellen.“
  * § 156 Abs 2: „Ist die Bestellung eines Verlassenschaftskurators erforderlich und hat der Verstorbene in seinem letzten Willen eine Person zur Vertretung der Verlassenschaft bestimmt, so ist diese tunlichst zum Verlassenschaftskurator zu bestellen.“
  * § 156 Abs 3: „Bedarf ein Minderjähriger oder eine sonst schutzberechtigte Person eines gesetzlichen Vertreters, so ist für dessen Bestellung durch das Pflegschaftsgericht zu sorgen.“
* **§ 157 AußStrG:**
  * § 157 Abs 1 Satz 1: „Der Gerichtskommissär hat die nach der Aktenlage als Erben in Frage kommenden Personen nachweislich aufzufordern, zu erklären, ob und wie sie die Erbschaft antreten oder ob sie diese ausschlagen wollen.“
  * § 157 Abs 1 Satz 2: „Die Aufforderung hat einen Hinweis auf die Rechtsfolgen des Abs. 3 und - soweit diese Personen nicht von einem Rechtsanwalt oder Notar vertreten sind - eine Belehrung über die Rechtsfolgen der Abgabe der unbedingten und bedingten Erbantrittserklärung sowie über die Möglichkeit der Antragstellung nach § 184 Abs. 3 zu enthalten.“
  * § 157 Abs 2 Satz 1: „Zur Abgabe der Erbantrittserklärung ist den als Erben in Frage kommenden Personen eine angemessene Frist von mindestens vier Wochen zu setzen.“
  * § 157 Abs 2 Satz 2: „Aus erheblichen Gründen kann ihnen auch eine Bedenkzeit eingeräumt werden, die insgesamt ein Jahr nicht überschreiten darf.“
  * § 157 Abs 3 Satz 1: „Versäumt eine solche Person die Frist, so ist sie dem weiteren Verfahren nicht mehr beizuziehen, solange sie die Erklärung nicht nachholt.“
  * § 157 Abs 3 Satz 2: „Versäumt der gesetzliche Vertreter einer schutzberechtigten Person die Frist, so ist das Pflegschaftsgericht zu verständigen.“
  * § 157 Abs 4: „Wird keine Erbantrittserklärung abgegeben, so ist - sofern dies nicht schon geschehen ist - zur Vorbereitung des Verfahrens nach § 184 ein Verlassenschaftskurator zu bestellen.“
* **§ 158 AußStrG:**
  * § 158 Abs 1: „Sind keine Erben bekannt oder bestehen nach der Aktenlage Anhaltspunkte dafür, dass neben den bekannten Personen noch andere als Erben oder Pflichtteilsberechtigte in Betracht kommen, so hat sie der Gerichtskommissär durch öffentliche Bekanntmachung aufzufordern, ihre Ansprüche binnen sechs Monaten geltend zu machen.“
  * § 158 Abs 2 Satz 1: „Wird diese Frist versäumt, so kann die Verlassenschaft ohne Rücksicht auf die Ansprüche der unbekannten Erben oder Pflichtteilsberechtigten den bekannten Erben eingeantwortet oder für erblos erklärt werden.“
  * § 158 Abs 2 Satz 2: „Auf diese Rechtsfolge ist in der Bekanntmachung hinzuweisen.“
* **§ 159 AußStrG:**
  * § 159 Abs 1 Satz 1: „Die Erbantrittserklärung hat zu enthalten:“
  * § 159 Abs 1 Z 1: „Vor- und Familiennamen, Tag der Geburt und Anschrift des Erbansprechers;“
  * § 159 Abs 1 Z 2: „die Berufung auf einen Erbrechtstitel;“
  * § 159 Abs 1 Z 3: „die ausdrückliche Erklärung, die Erbschaft anzutreten;“
  * § 159 Abs 1 Z 4: „die ausdrückliche Erklärung, ob dies unbedingt oder mit dem Vorbehalt der Rechtswohltat des Inventars (bedingte Erbantrittserklärung) geschehe.“
  * § 159 Abs 2: „Ist dies im Zeitpunkt der Abgabe der Erklärung möglich, so ist auch die Erbquote anzugeben.“
  * § 159 Abs 3: „Die Erklärung ist vom Erbansprecher oder seinem ausgewiesenen Vertreter eigenhändig zu unterschreiben.“
* **§ 160 AußStrG:**
  * § 160: „Stehen Erbantrittserklärungen im Widerspruch zu einander oder zu einer Erklärung der Finanzprokuratur (§ 184), so hat der Gerichtskommissär darauf hinzuwirken, dass das Erbrecht zwischen den Parteien anerkannt wird; gelingt dies nicht, so hat er den Akt dem Gericht vorzulegen.“
* **§ 160a AußStrG:**
  * § 160a: „Für das Verfahren zur Entscheidung über Einwände mit Bezug auf die in einer öffentlichen Urkunde beurkundeten Rechtsgeschäfte oder Rechtsverhältnisse nach Art. 59 Abs. 3 EuErbVO sowie über Einwände gegen den Erbrechtstitel, wenn das Erbstatut fremdes Recht ist, sind die §§ 161 bis 163 entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze, alle Treffer): § 156 (4), § 157 (16), § 158 (39), § 159 (18), § 160 (26), § 160a (1). VfGH zu §§ 157, 158 und 159: keine Treffer. VwGH nicht abgefragt.

* § 156, OGH **RS0127587** (`ECLI:AT:OGH0002:2011:RS0127587`, 2Ob153/11f; 2015-04-23): »Die bloße Tatsache, dass Eltern und Kinder als präsumtive Erben in Betracht kommen können, begründet vorerst nur eine formelle Kollision. Ein konkreter Interessenkonflikt würde etwa auftreten, wenn tatsächlich widerstreitende Erbantrittserklärungen vorliegen sollten.« Einordnung: Interessenkonflikt bei Eltern und Kindern; nicht modelliert.
* § 156, OGH **RS0125522** (`ECLI:AT:OGH0002:2010:RS0125522`, 6Nc26/09i; 2010-01-14): »Das Verfahren über die Bestellung des Kurators für einen bekannten Erben mit unbekanntem Aufenthalt nach § 156 Abs 1 AußStrG ist Teil des Verlassenschaftsverfahrens und richtigerweise nicht eines Pflegschaftsverfahrens, weshalb eine Anwendung der Zuständigkeitsregeln des § 109 Abs 2 JN ausscheidet.« Einordnung: Teil des Verlassenschaftsverfahrens; nicht modelliert.
* § 158, OGH **RS0122820** (`ECLI:AT:OGH0002:2007:RS0122820`, 3Ob184/07s; 2007-10-23): »§158 AußStrG stellt auf den unbekannten Erben oder Noterben ab und nicht auf den bekannten Noterben, der unbekannten Aufenthalts ist und für den gemäß § 156 AußStrG ein Abwesenheitskurator bestellt wurde.« Einordnung: § 158 betrifft unbekannte, nicht unbekannt aufhältige Erben; entspricht der Trennung der Funktionen.
* § 157, OGH **RS0125388** (`ECLI:AT:OGH0002:2009:RS0125388`, 2Ob53/09x; 2Ob165/24i; 2024-11-19): »Die Parteien sind zur Erbantrittserklärung mit Zustellnachweis aufzufordern.« Einordnung: Zustellnachweis; in `aufforderungWirksam`.
* § 157, OGH **RS0125147** (`ECLI:AT:OGH0002:2009:RS0125147`, 6Ob3/09y; 5Ob167/14s; 2Ob45/15d; 2Ob184/25k; 2Ob77/26a; 2026-07-28): »Die Versäumung der Frist des § 157 Abs 2 AußStrG führt lediglich dazu, dass der potenzielle Erbe dem weiteren Verfahren nicht mehr beizuziehen ist, „solange [er] die Erklärung nicht nachholt". Eine endgültige Präklusion des Erben sieht § 157 Abs 3 AußStrG somit nicht vor, er verliert also sein Erbrecht nicht. Das Unterbleiben einer Erbantrittserklärung binnen gesetzter Frist hat vielmehr die Wirkung einer Erbsentschlagung, die aber jederzeit durch Nachholung der Erbantrittserklärung aufgehoben werden kann, solange keine Endentscheidung über das Erbrecht erfolgt ist.« Einordnung: keine Ausschlusswirkung; nur Nichtzuziehung, in `saeumnis157`.
* § 157, OGH **RS0133192** (`ECLI:AT:OGH0002:2020:RS0133192`, 2Ob46/20h; 2020-05-26): »Bei der in § 157 Abs 4 AußStrG vorgesehenen Bestellung eines Verlassenschaftskurators handelt es sich nicht um eine materielle Voraussetzung für die Übergabe der Verlassenschaft an den Bund.« Einordnung: Kurator nach Abs 4 ist keine Voraussetzung der Übergabe an den Bund; nicht modelliert.
* § 157, OGH **RS0135465** (`ECLI:AT:OGH0002:2025:RS0135465`, 2Ob84/25d; 2025-06-03): »Die Entscheidung über die Wirksamkeit einer im Verfahren abgegebenen Erbantrittserklärung ist ein verfahrensleitender Beschluss, der nach § 45 Satz 2 AußStrG nicht selbständig anfechtbar ist. Es war daher die Entscheidung des Rekursgerichts, das den Rekurs zurückgewiesen hat, zu bestätigen.« Einordnung: Entscheidung über die Wirksamkeit ist verfahrensleitend; nicht modelliert.
* § 159, OGH **RS0005936** (`ECLI:AT:OGH0002:1981:RS0005936`, 5Ob628/81; 2014-11-18): »Die im Verlassenschaftsverfahren vor dem Abhandlungsgericht oder vor dem Gerichtskommissär mündlich abgegebene Erbsentschlagungserklärung wird - ebenso wie die Erbserklärung - erst mit der eigenhändigen Unterfertigung des hierüber aufgenommenen Protokolls durch den Erben oder dessen ausgewiesenen Vertreter rechtswirksam.« Einordnung: die eigenhändige Unterschrift; in `erklaerungVollstaendig`.
* § 159, OGH **RS0125389** (`ECLI:AT:OGH0002:2009:RS0125389`, 2Ob53/09x; 2021-03-25): »Eine - wenn auch schriftlich - anderwärtig abgegebene, grundsätzlich widerrufliche, von einem „konkurrierenden" Erben und nicht vom Ausschlagenden selbst vorgelegte Erklärung sowohl auf das Erbrecht, als auch auf die Verfahrensteilnahme zu verzichten, erfüllt die gesetzlichen Voraussetzungen für eine wirksame Erbsentschlagung nicht. Den eigenen Erbverzicht (durch Bewirkung des Zugangs bei Gericht bzw Gerichtskommissär) unwiderruflich zu machen, ist allein Sache des jeweiligen Erben und nicht die eines anderen.« Einordnung: anderweitige Erklärung; nicht modelliert.
* § 160, OGH **RS0130172** (`ECLI:AT:OGH0002:2015:RS0130172`, 2Ob194/14i; 2019-11-28): »Werden (aber) in einem Verlassenschaftsverfahren einander widersprechende Erbantrittserklärungen abgegeben, ohne dass ein Einigungsversuch durch den Gerichtskommissär gemäß § 160 AußStrG gelingt, und ist daher das Verfahren in das Stadium der Entscheidung über das Erbrecht eingetreten, erscheint es auch unter dem Gesichtspunkt des Zwecks des Sachwalterschaftsverfahrens sinnvoll, in bestimmt und einzeln oder zumindest nach Gattungsmerkmalen zu bezeichnende (zB den Gesundheitszustand des Erblassers betreffende), relevante Teile des Sachwalterschaftsakts Einsicht zu gewähren. Um dem besonderen Schutzgedanken des Sachwalterschaftsverfahrens Rechnung zu tragen, ist aber zu verlangen, dass jeweils konkret dargelegt wird, warum die jeweiligen Aktenteile geeignet sind, die Erforschung des wahren letzten Willens des Erblassers substantiell zu verbessern. Damit soll letztlich sichergestellt werden, dass bei der Entscheidung über das Erbrecht sämtliche relevanten Erkenntnisquellen genutzt werden, die den wahren Willen des Erblassers zutage fördern können.« Einordnung: Einigungsversuch; nicht modelliert.
* § 160, OGH **RS0153197** (`ECLI:AT:OGH0002:2026:RS0153197`, 2Ob98/26i; 2026-07-28): »Erbantrittserklärungen, die schon aufgrund des dazu erstatteten Vorbringens abstrakt – ohne materielle Prüfung strittiger Tatumstände – nicht geeignet sind, zu einer Einantwortung zu führen (Unschlüssigkeit im engeren Sinn), sind ohne Einleitung eines Verfahrens nach §§ 160 ff AußStrG abzuweisen.« Einordnung: abstrakt ungeeignete Erklärungen; nicht modelliert.
* § 160, OGH **RS0122476** (`ECLI:AT:OGH0002:2007:RS0122476`, 1Ob117/07y; 2018-10-30): »Das neue Außerstreitgesetz kennt keine der bisherigen Annahme der Erbserklärung entsprechende Vorgehensweise mehr. Es muss auch bei unschlüssigen Erbantrittserklärungen ein Verfahren über die Feststellung des Erbrechts mit mündlicher Verhandlung unter Beteiligung aller Übrigen geführt werden.« Einordnung: unschlüssige Erklärungen; nicht modelliert.
* § 160a, OGH **RS0133963** (`ECLI:AT:OGH0002:2022:RS0133963`, 2Ob214/21s; 2022-03-16): »§ 160a AußStrG 2005 deckt auch den Fall, dass bei Anwendbarkeit einer Rechtsordnung, die die Einweisung des Erben in seine Rechtsstellung durch einen Verwalter vorsieht, dadurch Streitigkeiten über die Gesamtrechtsnachfolge entstehen, dass dem Verwalter weitgehende Verwaltungs- und Verfügungsbefugnisse übertragen wurden.« Einordnung: Fallgruppe des ausländischen Verwalters; im Text zu `verfahren160a`, keine eigene Eingabe.

Nicht übernommen: die Treffer zum früheren Recht (Testamentsvollstreckung, Legate, Substitution, Nacherbschaft, Pflichtteilsausweis) und zu § 807 ABGB.

## Spannungen

* RS0153197 (2026: abstrakt ungeeignete Erklärungen werden ohne Verfahren abgewiesen) und RS0122476 (2007: auch bei unschlüssigen Erklärungen ist ein Verfahren durchzuführen) stehen nebeneinander. Modelliert ist keine Seite.

## Befunde

* § 157 Abs 3 ist keine Präklusion: Die Person wird nur so lange nicht beigezogen, als sie die Erklärung nicht nachholt (RS0125147). Die dort genannte Endentscheidung über das Erbrecht ist nach der Entscheidung dahinter (6 Ob 3/09y, Verweis auf die Ausführungen zu § 164) erst die Bindung an den Einantwortungsbeschluss.
* **Lesart:** Die Jahresgrenze des § 157 Abs 2 Satz 2 gilt für die Bedenkzeit (‚die insgesamt ein Jahr nicht überschreiten darf‘), die Frist nach Satz 1 zählt dann nicht mit. Gegenlesart: ‚insgesamt‘ rechnet die erste Frist ein. Wo beide auseinandergehen, ist das Ergebnis offen.
* **Lesart:** Fehlt der Hinweis (§ 157 Abs 1, § 158 Abs 2) oder die Belehrung, ordnet das Gesetz keine Folge an; ob die Säumnisfolge dennoch eintritt, ist offen.
* **§ 157 Abs 3 Satz 2:** Ob Satz 1 neben der Verständigung des Pflegschaftsgerichtes auch für schutzberechtigte Personen gilt, sagt der Text nicht; ihre Nichtzuziehung ist offen.
* § 159 verlangt „ausdrücklich unbedingt oder bedingt“; welche Art eine Erklärung ohne Angabe hat, regelt das Modell nicht (auch `ABGB.Erbantritt` enthält keine Zweifelsregel).

## Annahmen

* Ob eine Frist angemessen und ein Grund erheblich ist, sind Wertungen.
* Ein Jahr wird nach dem Kalender gerechnet (§ 902 ABGB, § 125 Abs 2 ZPO); endet es an einem freien Tag, ist ein Ende bis zum nächsten Werktag offen.
* § 205 AußStrG (`AussStrG.Geltung.anwendbar205`) prüfen die Funktionen nicht; die Datumsgrenzen setzen voraus, dass er erfüllt ist.

## Nicht modelliert

* **§ 156 Abs 2** nur die Bestellung der benannten Person, nicht die Eignung.
* **§ 158 Abs 2** die Übergabe und Erblos-Erklärung selbst (§§ 184 bis 185).
* Die Belehrung im Einzelnen (§ 157 Abs 1) und die Erklärung beim Gericht oder Gerichtskommissär.
* Die Unwiderruflichkeit der Erklärung (§ 806 ABGB, dort).

**Frühjahr 2020:** Die Frist des Edikts ist für die Zeit vom 22. März bis 30. April 2020 nicht gerechnet (§§ 1 und 2 1. COVID-19-JuBG, nicht geklärt, welche); für Fälle aus dieser Zeit ist die Antwort nicht verlässlich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 156 bis 160a AußStrG, OGH RS0125147, RS0133963 (Kurator, Erbantritt) | `ausstr_saeumnis157`, `ausstr_frist_und_bedenkzeit`

namespace AustrianLawLean.AussStrG.Erbantrittsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ABGB.Erbantritt (Art)

/-! ## Verlassenschaftskurator (§ 156) -/

/-- Wofür nach § 156 Abs 1 Satz 1 ein Kurator in Betracht kommt. -/
inductive Kuratorfall where
  /-- § 5 Abs 2 Z 1 lit a: Dem gesetzlichen Vertreter ist die Vertretung wegen eines Interessenwiderspruchs untersagt. -/
  | interessenwiderspruch
  /-- § 5 Abs 2 Z 2 lit a: Eine Partei ist noch nicht geboren. -/
  | nochNichtGeboren
  /-- Die Verlassenschaft selbst. -/
  | verlassenschaft
  /-- Ein anderer Fall. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 156 Abs 1 Satz 1:** Hat das Verlassenschaftsgericht über die Bestellung eines Kurators zu entscheiden? In den drei Fällen ja, „von Amts wegen oder auf Antrag“, ein Antrag ist also nicht nötig. Ob der Kurator
    bestellt wird, sagt der Satz nicht.
    * @key 20003047/p156/abs1/satz1 -/
def kuratorEntscheidung156 : Kuratorfall → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 156 Abs 1 Satz 2:** Hat das Gericht einen Kurator (§ 5 Abs 2 Z 2 lit b) zu bestellen? Wenn Erben oder Pflichtteilsberechtigte bekannt sind, ihr Aufenthalt aber unbekannt ist. Unbekannte Erben fallen unter § 158 (OGH RS0122820).
    * @key 20003047/p156/abs1/satz2 -/
def kurator156 (alsErbeOderPflichtteilsberechtigterBekannt aufenthaltUnbekannt : Bool) : Ausgang :=
  if alsErbeOderPflichtteilsberechtigterBekannt && aufenthaltUnbekannt then .besteht else .nichtGeregelt

/-- **§ 156 Abs 2:** Ist die im letzten Willen zur Vertretung der Verlassenschaft bestimmte Person zum Verlassenschaftskurator zu bestellen? Wenn die Bestellung erforderlich ist und der Verstorbene
    eine Person bestimmt hat, „tunlichst“ sie (`tunlich`: Wertung, ob nichts dagegen spricht). Sonst trifft Abs 2 keine Vorgabe.
    * @key 20003047/p156/abs2 -/
def benanntePersonBestellen (kuratorErforderlich imLetztenWillenBestimmt : Bool) (tunlich : Wertung) : Ausgang :=
  if kuratorErforderlich && imLetztenWillenBestimmt then
    (match tunlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)
  else .nichtGeregelt

/-- **§ 156 Abs 3:** Ist für die Bestellung eines gesetzlichen Vertreters durch das Pflegschaftsgericht zu sorgen? Wenn ein Minderjähriger oder eine sonst schutzberechtigte Person eines bedarf.
    Ohne Ergebnis vor dem 1. August 2018 (§ 207o; die frühere Fassung ist nicht modelliert).
    * @key 20003047/p156/abs3 -/
def vertreterDurchPflegschaftsgericht (tag : Datum) (schutzberechtigtePersonBrauchtVertreter : Bool) : Option Ausgang :=
  Geltung.nurGeltend 156 3 tag (if schutzberechtigtePersonBrauchtVertreter then .besteht else .nichtGeregelt)

/-! ## Aufforderung und Bedenkzeit (§ 157) -/

/-- Der Inhalt der Aufforderung zum Erbantritt (§ 157 Abs 1). -/
structure Aufforderung where
  /-- Die Aufforderung ergeht nachweislich (RS0125388: Zustellnachweis). -/
  nachweislich : Bool
  /-- Hinweis auf die Rechtsfolgen des Abs 3 (die Person wird nicht beigezogen, solange sie die Erklärung nicht nachholt). -/
  hinweisFolgen : Bool
  /-- Die nötige Belehrung über die Rechtsfolgen. -/
  belehrt : Bool
  deriving DecidableEq, Repr

/-- **§ 157 Abs 1:** Ist die Aufforderung wirksam ergangen? Ohne Nachweis nein (RS0125388: Zustellnachweis). Die Belehrung ist nur nötig, wenn der Aufgeforderte nicht durch einen Rechtsanwalt oder Notar vertreten ist.
    Fehlt der Hinweis oder die nötige Belehrung, ist offen, ob die Folgen dennoch eintreten: Abs 1 nennt dafür keine Rechtsfolge.
    * @key 20003047/p157/abs1/satz1
    * @key 20003047/p157/abs1/satz2 -/
def aufforderungWirksam (a : Aufforderung) (durchRechtsanwaltOderNotarVertreten : Bool) : Wertung :=
  if !a.nachweislich then .nein
  else if a.hinweisFolgen && (a.belehrt || durchRechtsanwaltOderNotarVertreten) then .ja
  else .offen

/-- **§ 157 Abs 2 Satz 1:** Ist die gesetzte Frist zulässig? Mindestens vier Wochen (28 Tage) und angemessen (Wertung).
    * @key 20003047/p157/abs2/satz1 -/
def fristZulaessig (tage : Nat) (angemessen : Wertung) : Wertung := Wertung.und (Wertung.ofBool (decide (28 ≤ tage))) angemessen

/-- Überschreitet ein Zeitraum vom Tag `beginn` bis zum letzten Tag `ende` ein Jahr? Das Jahr endet am Tag mit gleicher Zahl im Folgejahr (§ 902 ABGB, § 125 Abs 2 ZPO); ist das ein freier Tag, ist ein Ende bis zum
    nächsten Werktag offen. -/
def innerhalbJahr (k : Fristkalender) (beginn ende : Datum) : Wertung :=
  if ende.toTag ≤ (beginn.plusJahre 1).toTag then .ja else if ende.toTag ≤ Fristen.monatsfrist23 k beginn 12 then .offen else .nein

/-- **§ 157 Abs 2 Satz 2:** Ist eine Bedenkzeit von `bedenkzeitBeginn` bis `ende` (bei mehreren Verlängerungen: alle zusammen) zulässig? Nur aus erheblichen Gründen und insgesamt höchstens ein Jahr. `fristBeginn` ist der
    Beginn der ersten Frist nach Satz 1: Rechnet man sie ein (Gegenlesart) und geht das Ergebnis auseinander, ist es offen.
    * @key 20003047/p157/abs2/satz2 -/
def bedenkzeitZulaessig (k : Fristkalender) (fristBeginn bedenkzeitBeginn ende : Datum) (erheblicheGruende : Wertung) : Wertung :=
  let ohne := innerhalbJahr k bedenkzeitBeginn ende
  let mit' := innerhalbJahr k fristBeginn ende
  Wertung.und (if ohne = mit' then ohne else .offen) erheblicheGruende

/-- Was die Säumnis nach § 157 Abs 3 auslöst. -/
structure Saeumnisfolge where
  /-- Die Person ist dem weiteren Verfahren nicht beizuziehen, solange sie die Erklärung nicht nachholt. -/
  nichtZugezogen : Wertung
  /-- Das Pflegschaftsgericht ist zu verständigen. -/
  pflegschaftsgerichtVerstaendigen : Ausgang
  deriving DecidableEq, Repr

/-- **§ 157 Abs 3:** Folge, wenn sich die aufgeforderte Person nicht erklärt. `wirksam`: Aufforderung nach Abs 1 (`aufforderungWirksam`); `fristAbgelaufen`: die Frist samt Verlängerung ist abgelaufen (Ende nach § 23 AußStrG
    mit §§ 125, 126 ZPO, `AussStrG.Fristen`); `schutzberechtigt`: es handelt sich um die Säumnis des gesetzlichen Vertreters einer schutzberechtigten Person. Dann ist das Pflegschaftsgericht zu
    verständigen; ob die Person auch nicht beigezogen wird, ist offen. Die Erklärung kann nachgeholt werden (§ 164).
    * @key 20003047/p157/abs3/satz1
    * @key 20003047/p157/abs3/satz2 -/
def saeumnis157 (wirksam : Wertung) (fristAbgelaufen erklaert schutzberechtigt : Bool) : Saeumnisfolge :=
  if fristAbgelaufen && !erklaert && wirksam != .nein then
    { nichtZugezogen := if schutzberechtigt then .offen else wirksam
      pflegschaftsgerichtVerstaendigen := if schutzberechtigt then Ausgang.ausWertung wirksam else .nichtGeregelt }
  else { nichtZugezogen := .nein, pflegschaftsgerichtVerstaendigen := .nichtGeregelt }

/-- **§ 157 Abs 4:** Ist ein Verlassenschaftskurator zu bestellen? Wenn keine Erbantrittserklärung vorliegt, die Fristen aller Aufgeforderten abgelaufen sind und noch keiner bestellt ist.
    * @key 20003047/p157/abs4 -/
def kuratorNachFristablauf (erklaerungVorhanden alleFristenAbgelaufen kuratorBestellt : Bool) : Ausgang :=
  if !erklaerungVorhanden && alleFristenAbgelaufen && !kuratorBestellt then .besteht else .nichtGeregelt

/-! ## Unbekannte Erben (§ 158) -/

/-- **§ 158 Abs 1:** Ist mit öffentlicher Bekanntmachung aufzufordern? Wenn keine Erben bekannt sind oder sich Anhaltspunkte dafür ergeben, dass außer den bekannten weitere in Betracht kommen (Wertung).
    * @key 20003047/p158/abs1 -/
def bekanntmachung158 (erbenBekannt : Bool) (anhaltspunkteFuerWeitere : Wertung) : Ausgang :=
  if !erbenBekannt then .besteht
  else match anhaltspunkteFuerWeitere with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 158 Abs 1:** Letzter Tag der Frist: sechs Monate ab der Bekanntmachung; ein Ende an einem freien Tag rückt nach § 23 AußStrG auf den nächsten Werktag. Frühjahr 2020: Das ist die
    spätere Lesart (§ 1 Abs 1 1. COVID-19-JuBG: War die Frist am 22. März noch offen, begann sie am 1. Mai neu); die frühere rechnet `fristEnde158Gehemmt`.
    * @key 20003047/p158/abs1
    * @key 20011087/p1/abs1 -/
def fristEnde158 (k : Fristkalender) (bekanntgemacht : Datum) : Nat :=
  let e := Fristen.monatsfrist23 k bekanntgemacht 6
  if Datum.le bekanntgemacht ⟨2020, 4, 30⟩ && decide (AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.inKraft ≤ e) then Fristen.monatsfrist23 k ⟨2020, 5, 1⟩ 6 else e

/-- **§ 2 1. COVID-19-JuBG:** die frühere Lesart: Die Zeit vom 22. März bis zum 30. April 2020 wird nicht eingerechnet.
    * @key 20011087/p2/t1 -/
def fristEnde158Gehemmt (k : Fristkalender) (bekanntgemacht : Datum) : Grundlagen.Fristende.Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zpo126 k bekanntgemacht (fun d => d.plusMonate 6)

/-- **§ 158 Abs 1:** Ist die Frist am Tag `tag` abgelaufen? Bis zum Ende nach § 2 1. COVID-19-JuBG `nein`, nach dem Ende `fristEnde158` `ja`, dazwischen `offen`.
    * @key 20003047/p158/abs1 -/
def fristAbgelaufen158 (k : Fristkalender) (bekanntgemacht tag : Datum) : Wertung :=
  if fristEnde158 k bekanntgemacht < tag.toTag then .ja
  else match (fristEnde158Gehemmt k bekanntgemacht).rechtzeitig tag.toTag with
    | .ja => .nein
    | _ => .offen

/-- **§ 158 Abs 2:** Darf die Verlassenschaft ohne Rücksicht auf die Ansprüche unbekannter Erben oder Pflichtteilsberechtigter den bekannten Erben eingeantwortet oder für erblos erklärt werden („kann“)? Wenn die Frist
    versäumt wurde (`fristVersaeumt`: abgelaufen, ohne dass ein Anspruch geltend gemacht wurde). Fehlt in der Bekanntmachung der Hinweis, ist es offen: Satz 2 ordnet ihn an, nennt aber keine Folge seines Fehlens.
    * @key 20003047/p158/abs2 -/
def nachFristUebergebbar (hinweisInBekanntmachung fristVersaeumt : Bool) : Ausgang :=
  if !fristVersaeumt then .ausgeschlossen else if hinweisInBekanntmachung then .besteht else .offen

/-! ## Erbantrittserklärung (§ 159) -/

/-- Die Angaben einer Erbantrittserklärung. -/
structure Erklaerung where
  /-- Z 1: Name, Geburtstag, Anschrift. -/
  personalien : Bool
  /-- Z 2: Berufung auf einen Erbrechtstitel. -/
  erbrechtstitel : Bool
  /-- Z 3: ausdrückliche Erklärung, die Erbschaft anzutreten. -/
  antrittAusdruecklich : Bool
  /-- Z 4: ausdrücklich unbedingt oder bedingt; `none`, wenn sie weder das eine noch das andere ausdrücklich sagt. -/
  art : Option Art
  /-- Abs 2: die Erbquote ist angegeben. -/
  quoteAngegeben : Bool
  /-- Abs 3: eigenhändig unterschrieben. -/
  eigenhaendigUnterschrieben : Bool
  /-- Abs 3: vom Erbansprecher oder seinem ausgewiesenen Vertreter. -/
  durchErbenOderAusgewiesenenVertreter : Bool
  deriving DecidableEq, Repr

/-- **§ 159:** Sind die zwingenden Angaben vollständig? Die Quote nur, wenn sie bei Abgabe der Erklärung angegeben werden kann. Ohne ausdrückliche Art ist die Erklärung nicht vollständig; welche Art
    dann gilt, regelt § 159 nicht.
    * @key 20003047/p159/abs1/satz1
    * @key 20003047/p159/abs1/z1
    * @key 20003047/p159/abs1/z2
    * @key 20003047/p159/abs1/z3
    * @key 20003047/p159/abs1/z4
    * @key 20003047/p159/abs2
    * @key 20003047/p159/abs3 -/
def erklaerungVollstaendig (e : Erklaerung) (quoteMoeglich : Bool) : Bool :=
  e.personalien && e.erbrechtstitel && e.antrittAusdruecklich && e.art.isSome && (!quoteMoeglich || e.quoteAngegeben) &&
    e.eigenhaendigUnterschrieben && e.durchErbenOderAusgewiesenenVertreter

/-! ## Widersprüche (§§ 160, 160a) -/

/-- Wie das Verfahren bei widersprechenden Erklärungen weitergeht. -/
inductive Widerspruchsstand where
  /-- Der Gerichtskommissär hat auf Anerkennung des Erbrechts hinzuwirken. -/
  | hinwirken
  /-- Die Einigung ist gescheitert: der Akt geht an das Gericht. -/
  | aktAnGericht
  /-- Kein Widerspruch: § 160 sagt nichts. -/
  | keinWiderspruch
  deriving DecidableEq, Repr

/-- **§ 160:** Widersprechen Erbantrittserklärungen einander, auch solche der Finanzprokuratur (§ 184), hat der Gerichtskommissär auf die Anerkennung des Erbrechts hinzuwirken und bei Scheitern den Akt vorzulegen.
    * @key 20003047/p160/t1 -/
def widerspruch160 (widersprechend einigungGescheitert : Bool) : Widerspruchsstand :=
  if !widersprechend then .keinWiderspruch else if einigungGescheitert then .aktAnGericht else .hinwirken

/-- **§ 160a:** Sind die §§ 161 bis 163 entsprechend anzuwenden? Bei Einwänden mit Bezug auf die in einer öffentlichen Urkunde beurkundeten Rechtsgeschäfte oder Rechtsverhältnisse nach Art. 59 Abs. 3 EuErbVO
    und bei Einwänden gegen den Erbrechtstitel, wenn das Erbstatut fremdes Recht ist. Todesfälle ab dem 17. August 2015; nach OGH RS0133963 auch, wenn bei ausländischem Recht Streit daraus entsteht, dass einem Verwalter weitgehende Befugnisse übertragen wurden (diese Fallgruppe ist keine eigene Eingabe).
    * @key 20003047/p160a/t1 -/
def verfahren160a (todestag : Datum) (einwandNachArt59Abs3 einwandTitelBeiFremdemStatut : Bool) : Option Ausgang :=
  Geltung.nurAb Geltung.fassungAb160a todestag (if einwandNachArt59Abs3 || einwandTitelBeiFremdemStatut then .besteht else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 156:** Entscheidung über Kuratoren, Kurator bei unbekanntem Aufenthalt bekannter Erben; die im letzten Willen bestimmte Person „tunlichst“, sonst keine Vorgabe; Vertreter durch das Pflegschaftsgericht. -/
theorem ausstr_kurator156 :
    kurator156 true true = .besteht ∧ kurator156 false true = .nichtGeregelt ∧ kurator156 true false = .nichtGeregelt ∧
    kuratorEntscheidung156 .interessenwiderspruch = .besteht ∧ kuratorEntscheidung156 .nochNichtGeboren = .besteht ∧ kuratorEntscheidung156 .verlassenschaft = .besteht ∧
    kuratorEntscheidung156 .anderer = .nichtGeregelt ∧ benanntePersonBestellen true true .ja = .besteht ∧ benanntePersonBestellen true true .offen = .offen ∧
    benanntePersonBestellen true true .nein = .nichtGeregelt ∧ benanntePersonBestellen false true .ja = .nichtGeregelt ∧ benanntePersonBestellen true false .ja = .nichtGeregelt ∧
    vertreterDurchPflegschaftsgericht ⟨2018, 8, 1⟩ true = some .besteht ∧ vertreterDurchPflegschaftsgericht ⟨2018, 8, 1⟩ false = some .nichtGeregelt ∧
    vertreterDurchPflegschaftsgericht ⟨2018, 7, 31⟩ true = none := by decide

/-- **§ 157 Abs 1:** Ohne Zustellnachweis nein; ohne Hinweis oder nötige Belehrung offen; die Belehrung ersetzt ein Rechtsanwalt oder Notar. -/
theorem ausstr_aufforderung :
    aufforderungWirksam ⟨true, true, true⟩ false = .ja ∧ aufforderungWirksam ⟨true, true, false⟩ false = .offen ∧ aufforderungWirksam ⟨true, true, false⟩ true = .ja ∧
    aufforderungWirksam ⟨false, true, true⟩ true = .nein ∧ aufforderungWirksam ⟨true, false, true⟩ true = .offen := by decide

/-- **§ 157 Abs 2:** vier Wochen Untergrenze; Bedenkzeit nur aus erheblichen Gründen und höchstens ein Jahr nach dem Kalender (1. März 2026 bis 1. März 2027, ein Tag mehr nicht; 29. Februar 2028 bis 28. Februar 2029);
    zählt die erste Frist mit, geht es auseinander und ist offen; ein Jahresende am Sonntag, 1. März 2026, lässt bis Montag, 2. März, offen. -/
theorem ausstr_frist_und_bedenkzeit :
    fristZulaessig 28 .ja = .ja ∧ fristZulaessig 27 .ja = .nein ∧ fristZulaessig 60 .nein = .nein ∧ fristZulaessig 28 .offen = .offen ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = .ja ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = .nein ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = .offen ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ .ja = .offen ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2025, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 3⟩ .ja = .nein ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ .ja = .ja ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ ⟨2029, 3, 3⟩ .ja = .nein ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .nein = .nein ∧
    bedenkzeitZulaessig Grundlagen.Fristende.kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .offen = .offen := by decide

/-- **§ 157 Abs 3:** Die Folge erst bei wirksamer Aufforderung, Fristablauf und ohne Erklärung; bei Schutzberechtigten Verständigung des Pflegschaftsgerichtes, die Nichtzuziehung offen; bei offener Wirksamkeit offen. -/
theorem ausstr_saeumnis157 :
    saeumnis157 .ja true false false = ⟨.ja, .nichtGeregelt⟩ ∧ saeumnis157 .ja true false true = ⟨.offen, .besteht⟩ ∧ saeumnis157 .nein true false false = ⟨.nein, .nichtGeregelt⟩ ∧
    saeumnis157 .nein true false true = ⟨.nein, .nichtGeregelt⟩ ∧ saeumnis157 .offen true false false = ⟨.offen, .nichtGeregelt⟩ ∧ saeumnis157 .offen true false true = ⟨.offen, .offen⟩ ∧
    saeumnis157 .ja false false false = ⟨.nein, .nichtGeregelt⟩ ∧ saeumnis157 .ja true true true = ⟨.nein, .nichtGeregelt⟩ := by decide

/-- **§ 157 Abs 4:** alle drei Voraussetzungen. -/
theorem ausstr_kurator_nach_fristablauf :
    kuratorNachFristablauf false true false = .besteht ∧ kuratorNachFristablauf true true false = .nichtGeregelt ∧
    kuratorNachFristablauf false false false = .nichtGeregelt ∧ kuratorNachFristablauf false true true = .nichtGeregelt := by decide

/-- **§ 158:** unbekannte Erben oder Anhaltspunkte; „kann“ erst nach versäumter Frist, ohne Hinweis offen. -/
theorem ausstr_unbekannte_erben :
    bekanntmachung158 false .nein = .besteht ∧ bekanntmachung158 true .ja = .besteht ∧ bekanntmachung158 true .nein = .nichtGeregelt ∧ bekanntmachung158 true .offen = .offen ∧
    nachFristUebergebbar true true = .besteht ∧ nachFristUebergebbar false true = .offen ∧ nachFristUebergebbar true false = .ausgeschlossen ∧ nachFristUebergebbar false false = .ausgeschlossen := by decide

/-- **§ 158 Abs 1:** Die Sechsmonatsfrist: Bekanntmachung am 1. Jänner 2026 endet am 1. Juli 2026; am 4. April 2026 fällt das Ende auf Sonntag, den 4. Oktober, und rückt auf Montag, den 5. Oktober. -/
theorem ausstr_frist158_beispiel :
    fristEnde158 Grundlagen.Fristende.kalender2026 ⟨2026, 1, 1⟩ = AVG.Fristen.tagNr 2026 7 1 ∧
    fristEnde158 Grundlagen.Fristende.kalender2026 ⟨2026, 4, 4⟩ = AVG.Fristen.tagNr 2026 10 5 := by decide

/-- **§ 159:** ohne ausdrückliche Art, Unterschrift oder ausgewiesene Vertretung unvollständig; die Quote nur, wenn möglich. -/
theorem ausstr_erklaerung_vollstaendig :
    erklaerungVollstaendig ⟨true, true, true, some .bedingt, false, true, true⟩ false = true ∧ erklaerungVollstaendig ⟨true, true, true, some .bedingt, false, true, true⟩ true = false ∧
    erklaerungVollstaendig ⟨true, true, true, some .unbedingt, true, true, true⟩ true = true ∧ erklaerungVollstaendig ⟨true, true, true, none, true, true, true⟩ true = false ∧
    erklaerungVollstaendig ⟨true, true, true, some .bedingt, true, false, true⟩ true = false ∧ erklaerungVollstaendig ⟨true, true, true, some .bedingt, true, true, false⟩ true = false ∧
    erklaerungVollstaendig ⟨false, true, true, some .bedingt, true, true, true⟩ true = false ∧ erklaerungVollstaendig ⟨true, false, true, some .bedingt, true, true, true⟩ true = false ∧
    erklaerungVollstaendig ⟨true, true, false, some .bedingt, true, true, true⟩ true = false := by decide

/-- **§§ 160, 160a:** Hinwirken, Vorlage, Anwendung bei Einwänden. -/
theorem ausstr_widerspruch160 :
    widerspruch160 true false = .hinwirken ∧ widerspruch160 true true = .aktAnGericht ∧ widerspruch160 false true = .keinWiderspruch ∧
    verfahren160a ⟨2015, 8, 17⟩ true false = some .besteht ∧ verfahren160a ⟨2015, 8, 17⟩ false true = some .besteht ∧ verfahren160a ⟨2015, 8, 17⟩ false false = some .nichtGeregelt ∧
    verfahren160a ⟨2015, 8, 16⟩ true true = none := by decide

/-- Frühjahr 2020: Bekanntmachung am 2. März. Nach § 2 1. COVID-19-JuBG endet die Frist am 12. Oktober, nach § 1 (neu ab 1. Mai) am 2. November; dazwischen `offen`. -/
example :
    fristAbgelaufen158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 10, 12⟩ = .nein ∧ fristAbgelaufen158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 10, 13⟩ = .offen ∧
    fristAbgelaufen158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 11, 2⟩ = .offen ∧ fristAbgelaufen158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 11, 3⟩ = .ja := by decide +kernel

/-- Frühjahr 2020, § 1: War die Frist am 22. März noch offen und die Bekanntmachung spätestens am 30. April, läuft sie ab dem 1. Mai neu (2. November); sonst nicht. -/
example :
    fristEnde158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2019, 9, 20⟩ = AustrianLawLean.AVG.Fristen.tagNr 2020 3 20 ∧
    fristEnde158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2019, 9, 23⟩ = AustrianLawLean.AVG.Fristen.tagNr 2020 11 2 ∧
    fristEnde158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 4, 30⟩ = AustrianLawLean.AVG.Fristen.tagNr 2020 11 2 ∧
    fristEnde158 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2021, 3, 1⟩ = AustrianLawLean.AVG.Fristen.tagNr 2021 9 1 := by decide +kernel

end AustrianLawLean.AussStrG.Erbantrittsverfahren
