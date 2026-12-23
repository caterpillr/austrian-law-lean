import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.ABGB.Erbantritt

/-!
# Verlassenschaftskurator, Aufforderung zum Erbantritt und Erbantrittserklärung (§§ 156 bis 160a AußStrG)

Kurator, Aufforderung mit Bedenkzeit, unbekannte Erben, Inhalt der Erbantrittserklärung und widersprechende Erklärungen.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 156 (`NOR40204946`), § 157 (`NOR40204947`), § 158 (`NOR40173157`), § 159 (`NOR40046787`), § 160 (`NOR40046788`), § 160a (`NOR40173167`). Gilt ab: § 156 Abs 3 und § 157 Abs 3 seit 1. August 2018 (vertreterDurchPflegschaftsgericht und saeumnis157 ohne frühere Fassung), die übrigen Absätze je nach `AussStrG.Geltung`; § 160a für Todesfälle ab 17. August 2015; § 158 Abs 1 und 2 für Verfahren, die nach dem 31. Dezember 2016 anhängig wurden (davor nur andere Bezeichnungen).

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

* RS0125147 lässt die Nachholung der Erklärung zu, »solange keine Endentscheidung über das Erbrecht erfolgt ist«; § 164 lässt eine Erklärung auch nach der Feststellung bis zur Bindung an den Einantwortungsbeschluss zu. Das Modell folgt § 164.
* RS0153197 (2026: abstrakt ungeeignete Erklärungen werden ohne Verfahren abgewiesen) und RS0122476 (2007: auch bei unschlüssigen Erklärungen ist ein Verfahren durchzuführen) stehen nebeneinander. Modelliert ist keine Seite.

## Befunde

* § 157 Abs 3 ist keine Präklusion: Die Person wird nur so lange nicht beigezogen, als sie die Erklärung nicht nachholt (RS0125147); § 164 erlaubt die Nachholung bis zur Bindung an die Einantwortung.
* § 159 verlangt „ausdrücklich unbedingt oder bedingt“; welche Art eine Erklärung ohne Angabe hat, regelt das Modell nicht (auch `ABGB.Erbantritt` enthält keine Zweifelsregel).

## Annahmen

* Ob eine Frist angemessen und ein Grund erheblich ist, sind Wertungen.
* Bei 366 Tagen Bedenkzeit ist offen, ob ein Jahr überschritten ist (Schaltjahr).

## Nicht modelliert

* **§ 156 Abs 2** nur die Bestellung der benannten Person, nicht die Eignung.
* **§ 158 Abs 2** die Übergabe und Erblos-Erklärung selbst (§§ 184 bis 185).
* Die Belehrung im Einzelnen (§ 157 Abs 1) und die Erklärung beim Gericht oder Gerichtskommissär.
* Die Unwiderruflichkeit der Erklärung (§ 806 ABGB, dort).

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

/-- **§ 156 Abs 1 Satz 2:** Hat das Verlassenschaftsgericht einen Kurator zu bestellen, weil der Aufenthalt bekannter Erben oder Pflichtteilsberechtigter unbekannt ist? Ja. Über die übrigen Bestellungen
    (Satz 1: die Fälle des § 5 Abs 2 und die Verlassenschaft) entscheidet das Gericht; welche Voraussetzungen sie haben, sagt Satz 1 nicht.
    * @key 20003047/p156/abs1/satz1
    * @key 20003047/p156/abs1/satz2 -/
def kurator156 (aufenthaltBekannterErbenUnbekannt : Bool) : Ausgang := if aufenthaltBekannterErbenUnbekannt then .besteht else .nichtGeregelt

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
  /-- Hinweis, dass sonst die Erklärung nicht berücksichtigt wird und die Rechte dem Vorbehalt erhalten bleiben. -/
  hinweisFolgen : Bool
  /-- Die nötige Belehrung über die Rechtsfolgen. -/
  belehrt : Bool
  deriving DecidableEq, Repr

/-- **§ 157 Abs 1:** Ist die Aufforderung wirksam ergangen? Nachweislich und mit Hinweis. Die Belehrung ist nur nötig, wenn der Aufgeforderte nicht durch einen Rechtsanwalt oder Notar vertreten ist.
    * @key 20003047/p157/abs1/satz1
    * @key 20003047/p157/abs1/satz2 -/
def aufforderungWirksam (a : Aufforderung) (durchRechtsanwaltOderNotarVertreten : Bool) : Bool :=
  a.nachweislich && a.hinweisFolgen && (a.belehrt || durchRechtsanwaltOderNotarVertreten)

/-- **§ 157 Abs 2 Satz 1:** Ist die gesetzte Frist zulässig? Mindestens vier Wochen (28 Tage) und angemessen (Wertung).
    * @key 20003047/p157/abs2/satz1 -/
def fristZulaessig (tage : Nat) (angemessen : Wertung) : Wertung := Wertung.und (Wertung.ofBool (decide (28 ≤ tage))) angemessen

/-- **§ 157 Abs 2 Satz 2:** Ist eine gesamte Bedenkzeit von `tageGesamt` Tagen zulässig? Sie darf wegen erheblicher Gründe verlängert werden, insgesamt aber höchstens ein Jahr.
    Bei 366 Tagen ist es eine Frage der Kalenderlage, daher offen. `verlaengert`: die Frist geht über die ursprüngliche hinaus.
    * @key 20003047/p157/abs2/satz2 -/
def bedenkzeitZulaessig (tageGesamt : Nat) (verlaengert : Bool) (erheblicheGruende : Wertung) : Wertung :=
  let dauer : Wertung := if tageGesamt ≤ 365 then .ja else if tageGesamt = 366 then .offen else .nein
  if verlaengert then Wertung.und dauer erheblicheGruende else dauer

/-- Was die Säumnis nach § 157 Abs 3 auslöst. -/
structure Saeumnisfolge where
  /-- Die Person ist dem weiteren Verfahren nicht beizuziehen, solange sie die Erklärung nicht nachholt. -/
  nichtZugezogen : Bool
  /-- Das Pflegschaftsgericht ist zu verständigen. -/
  pflegschaftsgerichtVerstaendigen : Ausgang
  deriving DecidableEq, Repr

/-- **§ 157 Abs 3:** Folge, wenn sich die aufgeforderte Person nicht erklärt. `wirksam`: Aufforderung nach Abs 1; `fristAbgelaufen`: die Frist samt Verlängerung ist abgelaufen (Ende nach § 23 AußStrG
    mit §§ 125, 126 ZPO, `AussStrG.Fristen`); `schutzberechtigt`: es handelt sich um die Säumnis des gesetzlichen Vertreters einer schutzberechtigten Person. Dann ist außerdem das Pflegschaftsgericht zu
    verständigen. Die Erklärung kann nachgeholt werden (§ 164).
    * @key 20003047/p157/abs3/satz1
    * @key 20003047/p157/abs3/satz2 -/
def saeumnis157 (wirksam fristAbgelaufen erklaert schutzberechtigt : Bool) : Saeumnisfolge :=
  if wirksam && fristAbgelaufen && !erklaert then
    { nichtZugezogen := true
      pflegschaftsgerichtVerstaendigen := if schutzberechtigt then .besteht else .nichtGeregelt }
  else { nichtZugezogen := false, pflegschaftsgerichtVerstaendigen := .nichtGeregelt }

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

/-- **§ 158 Abs 1:** Letzter Tag der Frist: sechs Monate ab der Bekanntmachung; ein Ende an einem freien Tag rückt nach § 23 AußStrG auf den nächsten Werktag.
    * @key 20003047/p158/abs1 -/
def fristEnde158 (k : Fristkalender) (bekanntgemacht : Datum) : Nat := Fristen.monatsfrist23 k bekanntgemacht 6

/-- **§ 158 Abs 2:** Darf die Verlassenschaft nach Ablauf der Frist übergeben oder für erblos erklärt werden („kann“)? Nur, wenn die Bekanntmachung auf diese Folge hingewiesen hat und die Frist abgelaufen ist.
    * @key 20003047/p158/abs2 -/
def nachFristUebergebbar (hinweisInBekanntmachung fristAbgelaufen : Bool) : Ausgang :=
  if hinweisInBekanntmachung && fristAbgelaufen then .besteht else .ausgeschlossen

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

/-- **§ 160a:** Sind die §§ 161 bis 163 anzuwenden? Bei Einwänden gegen die Erbberechtigung bei ausländischem Erbrecht oder gegen den Berufungsgrund bei Ausstellung eines Europäischen Nachlasszeugnisses
    (Art. 59 Abs. 3 EuErbVO). Todesfälle ab dem 17. August 2015; nach OGH RS0133963 auch, wenn bei ausländischem Recht Streit daraus entsteht, dass einem Verwalter weitgehende Befugnisse übertragen wurden (diese Fallgruppe ist keine eigene Eingabe).
    * @key 20003047/p160a/t1 -/
def verfahren160a (todestag : Datum) (einwandNachArt59Abs3 einwandTitelBeiFremdemStatut : Bool) : Option Ausgang :=
  Geltung.nurAb Geltung.fassungAb160a todestag (if einwandNachArt59Abs3 || einwandTitelBeiFremdemStatut then .besteht else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 156:** Kurator bei unbekanntem Aufenthalt; die im letzten Willen bestimmte Person „tunlichst“, sonst keine Vorgabe; Vertreter durch das Pflegschaftsgericht. -/
theorem ausstr_kurator156 :
    kurator156 true = .besteht ∧ kurator156 false = .nichtGeregelt ∧ benanntePersonBestellen true true .ja = .besteht ∧ benanntePersonBestellen true true .offen = .offen ∧
    benanntePersonBestellen true true .nein = .nichtGeregelt ∧ benanntePersonBestellen false true .ja = .nichtGeregelt ∧ benanntePersonBestellen true false .ja = .nichtGeregelt ∧
    vertreterDurchPflegschaftsgericht ⟨2018, 8, 1⟩ true = some .besteht ∧ vertreterDurchPflegschaftsgericht ⟨2018, 8, 1⟩ false = some .nichtGeregelt ∧
    vertreterDurchPflegschaftsgericht ⟨2018, 7, 31⟩ true = none := by decide

/-- **§ 157 Abs 1:** Zustellnachweis und Hinweis sind Voraussetzung; die Belehrung ersetzt ein Rechtsanwalt oder Notar. -/
theorem ausstr_aufforderung :
    aufforderungWirksam ⟨true, true, true⟩ false = true ∧ aufforderungWirksam ⟨true, true, false⟩ false = false ∧ aufforderungWirksam ⟨true, true, false⟩ true = true ∧
    aufforderungWirksam ⟨false, true, true⟩ true = false ∧ aufforderungWirksam ⟨true, false, true⟩ true = false := by decide

/-- **§ 157 Abs 2:** vier Wochen Untergrenze, ein Jahr Obergrenze; Verlängerung nur mit erheblichen Gründen. -/
theorem ausstr_frist_und_bedenkzeit :
    fristZulaessig 28 .ja = .ja ∧ fristZulaessig 27 .ja = .nein ∧ fristZulaessig 60 .nein = .nein ∧ fristZulaessig 28 .offen = .offen ∧
    bedenkzeitZulaessig 365 false .nein = .ja ∧ bedenkzeitZulaessig 366 false .ja = .offen ∧ bedenkzeitZulaessig 367 false .ja = .nein ∧
    bedenkzeitZulaessig 100 true .ja = .ja ∧ bedenkzeitZulaessig 100 true .nein = .nein ∧ bedenkzeitZulaessig 100 true .offen = .offen ∧
    bedenkzeitZulaessig 367 true .ja = .nein := by decide

/-- **§ 157 Abs 3:** Die Folge erst bei wirksamer Aufforderung, Fristablauf und ohne Erklärung; bei Schutzberechtigten zusätzlich Verständigung des Pflegschaftsgerichtes. -/
theorem ausstr_saeumnis157 :
    saeumnis157 true true false false = ⟨true, .nichtGeregelt⟩ ∧ saeumnis157 true true false true = ⟨true, .besteht⟩ ∧ saeumnis157 false true false false = ⟨false, .nichtGeregelt⟩ ∧
    saeumnis157 true false false false = ⟨false, .nichtGeregelt⟩ ∧ saeumnis157 true true true true = ⟨false, .nichtGeregelt⟩ := by decide

/-- **§ 157 Abs 4:** alle drei Voraussetzungen. -/
theorem ausstr_kurator_nach_fristablauf :
    kuratorNachFristablauf false true false = .besteht ∧ kuratorNachFristablauf true true false = .nichtGeregelt ∧
    kuratorNachFristablauf false false false = .nichtGeregelt ∧ kuratorNachFristablauf false true true = .nichtGeregelt := by decide

/-- **§ 158:** unbekannte Erben oder Anhaltspunkte; „kann“ nur mit Hinweis und nach der Frist. -/
theorem ausstr_unbekannte_erben :
    bekanntmachung158 false .nein = .besteht ∧ bekanntmachung158 true .ja = .besteht ∧ bekanntmachung158 true .nein = .nichtGeregelt ∧ bekanntmachung158 true .offen = .offen ∧
    nachFristUebergebbar true true = .besteht ∧ nachFristUebergebbar false true = .ausgeschlossen ∧ nachFristUebergebbar true false = .ausgeschlossen := by decide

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

end AustrianLawLean.AussStrG.Erbantrittsverfahren
