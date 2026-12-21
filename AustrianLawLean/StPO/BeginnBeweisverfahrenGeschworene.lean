import AustrianLawLean.StPO.BeginnHauptverhandlung
import AustrianLawLean.StPO.AusbleibenZeugenHauptverhandlung
import AustrianLawLean.StPO.VernehmungAngeklagterHauptverhandlung
import AustrianLawLean.StPO.ZeugenvernehmungHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Geschworenengericht: Beginn der Hauptverhandlung, Beeidigung der Geschworenen, Beweisverfahren (§§ 304, 305, 306, 308, 309 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 304 (`NOR12036947`), § 305 (`NOR40093294`), § 306 (`NOR12036949`), § 308 (`NOR12036950`), § 309 (`NOR40093296`).

Das Modul rechnet, **wie die Hauptverhandlung vor dem Geschworenengericht beginnt** (§ 304: Sitzordnung der Geschworenen alphabetisch, Ersatzgeschworene nach den übrigen; Beginn mit dem Aufruf der Sache nach § 239; Befragung und Ermahnung des Angeklagten nach § 240), **wann und wie die Geschworenen beeidigt werden** (§ 305: einmal je Kalenderjahr bei sonstiger Nichtigkeit, Erinnerung der schon Beeidigten, Eid oder Handschlag, Geltung für das Kalenderjahr, Beurkundung), **wie Zeugen und Sachverständige aufgerufen werden** (§ 306 mit §§ 241 bis 243), **wer den Angeklagten vernimmt und wem das Fragerecht zusteht** (§ 308 mit §§ 245 bis 254 und § 249) und **welche Beweisbegehren die Geschworenen stellen können und wer darüber entscheidet** (§ 309). Brücken: `StPO.BeginnHauptverhandlung` (Beginn, Befragung, Beeidigung der Schöffen, Aufruf der Beweispersonen), `StPO.AusbleibenZeugenHauptverhandlung` (Verfahren gegen Ungehorsame), `StPO.VernehmungAngeklagterHauptverhandlung` (Vernehmung über die Anklage), `StPO.ZeugenvernehmungHauptverhandlung` (Fragerecht).

* **§ 304 StPO:**
  * § 304 Satz 1: „Sobald die Geschworenen ihre Sitze in der alphabetischen Reihenfolge ihrer Namen, Ersatzgeschworene nach den übrigen Geschworenen, eingenommen haben, beginnt die Hauptverhandlung mit dem Aufrufe der Sache durch den Schriftführer.“
  * § 304 Satz 2: „Der Vorsitzende stellt an den Angeklagten die im § 240 vorgeschriebenen Fragen und ermahnt ihn zur Aufmerksamkeit auf die vorzutragende Anklage und auf den Gang der Verhandlung.“
* **§ 305 StPO:**
  * § 305 Abs 1 Satz 1: „Hierauf beeidigt der Vorsitzende bei sonstiger Nichtigkeit die Geschworenen, die in demselben Jahre noch nicht beeidigt worden sind.“
  * § 305 Abs 1 Satz 2: „Er gibt die Namen der schon beeidigten Geschworenen bekannt und erinnert diese an die Bedeutung des von ihnen abgelegten Eides.“
  * § 305 Abs 1 Satz 3: „Sodann fordert er die Geschworenen auf, sich von den Sitzen zu erheben, und hält an sie folgende Anrede: … Sie schwören und geloben vor Gott, die Beweise, die gegen und für den Angeklagten werden vorgebracht werden, mit der gewissenhaftesten Aufmerksamkeit zu prüfen, nichts unerwogen zu lassen, was zum Vorteil oder zum Nachteil des Angeklagten gereichen kann, das Gesetz, dem Sie Geltung verschaffen sollen, treu zu beobachten, vor Ihrem Ausspruch über den Gegenstand der Verhandlung mit niemand außer mit den Mitgliedern des Schwurgerichtshofes und Ihren Mitgeschworenen Rücksprache zu nehmen, der Stimme der Zu- oder Abneigung, der Furcht oder der Schadenfreude kein Gehör zu geben, sondern sich mit Unparteilichkeit und Festigkeit nur nach den für und wider den Angeklagten vorgeführten Beweismitteln und Ihrer darauf gegründeten Überzeugung so zu entscheiden, wie Sie es vor Gott und Ihrem Gewissen verantworten können.“
  * § 305 Abs 2 Satz 1: „Sodann wird jeder noch nicht beeidigte Geschworene einzeln vom Vorsitzenden aufgerufen und antwortet: … Ich schwöre, so wahr mir Gott helfe. … Das Religionsbekenntnis der Geschworenen macht dabei keinen Unterschied.“
  * § 305 Abs 2 Satz 2: „Nur Geschworene, die keinem Religionsbekenntnis angehören oder deren Bekenntnis die Eidesleistung untersagt, werden durch Handschlag verpflichtet.“
  * § 305 Abs 3 Satz 1: „Die Beeidigung gilt für die Dauer des Kalenderjahres.“
  * § 305 Abs 3 Satz 2: „Sie ist im Verhandlungsprotokoll und fortlaufend in einem besonderen Abschnitte des Buches über die Beeidigung der Schöffen (§ 240a Abs. 3) zu beurkunden.“
* **§ 306 StPO:**
  * § 306 Satz 1: „Nach der Beeidigung der Geschworenen läßt der Vorsitzende durch den Schriftführer die Zeugen und Sachverständigen aufrufen und trifft die im § 241 angeführten Verfügungen.“
  * § 306 Satz 2: „Das Verfahren gegen ungehorsame Zeugen oder Sachverständige richtet sich nach den Vorschriften der §§ 242 und 243.“
* **§ 308 StPO:**
  * § 308 Abs 1: „Der Vorsitzende vernimmt hierauf den Angeklagten und leitet die Vorführung der Beweismittel unter Beobachtung der in den §§ 245 bis 254 enthaltenen Anordnungen.“
  * § 308 Abs 2: „Das Recht der Fragestellung (§ 249) steht auch dem Ersatzrichter und den Geschworenen mit Einschluß der Ersatzgeschworenen zu.“
* **§ 309 StPO:**
  * § 309 Abs 1: „Auch Geschworene einschließlich der Ersatzgeschworenen können Beweisaufnahmen zur Aufklärung von erheblichen Tatsachen, die Gegenüberstellung von Zeugen, deren Aussagen voneinander abweichen, und die nochmalige Vernehmung bereits abgehörter Zeugen (§ 251) begehren.“
  * § 309 Abs 2: „Über ein solches Begehren entscheidet der Schwurgerichtshof.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 304: 2 Treffer, § 305: 6 Treffer, § 306: 0 Treffer, § 308: 2 Treffer, § 309: 2 Treffer; alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100331** (`ECLI:AT:OGH0002:1991:RS0100331`, 11Os141/90; 1991-01-16; zu § 304): »Die alphabetische Reihenfolge der Familiennamen der Geschwornen ist ausschließlich für die Sitzordnung der Hauptgeschwornen einerseits und jene der Ersatzgeschwornen andrerseits von Bedeutung (§ 304 StPO), nicht aber für die - bereits vor Beginn der Hauptverhandlung zu verfügende - Beiziehung von Ersatzgeschwornen (§ 300 Abs 3 StPO).« Gerechnet in `sitzordnung` (die alphabetische Folge gilt je Gruppe, für die Sitzordnung der Hauptgeschworenen einerseits und der Ersatzgeschworenen andererseits; die Beiziehung der Ersatzgeschworenen nach § 300 Abs 3 steht nicht in diesem Paket).
* **OGH RS0075397** (`ECLI:AT:OGH0002:1978:RS0075397`, 10Os187/77; Bsw42837/06 (Bsw3237/07; Bsw3269/07; Bsw35793/07; Bsw6099/08); 11Os72/22f; 15Os42/24a; 2024-06-26; zu § 305): »Unterlassung der Befragung, ob bei einzelnen Geschworenen der Leistung des (abverlangten) religiösen Eides aus Gründen ihres religiösen Bekenntnisses oder im Hinblick auf Art 9 Abs 1 MRK Hindernisse entgegenstehen, ist kein Nichtigkeitsgrund.« Rechtssatz von 1978, zuletzt 2024 bestätigt. Gerechnet in `nichtigkeitWegenUnterlassenerBefragung` (die Unterlassung der Befragung ist kein Nichtigkeitsgrund: ausgeschlossen).
* **OGH RS0100349** (`ECLI:AT:OGH0002:1975:RS0100349`, 10Os32/75; 13Os85/97 (13Os86/97); 1997-07-09; zu § 309): »Der Schwurgerichtshof muß nicht alle Beweise zulassen, aus denen nur überhaupt auf irgend eine Art eine Schlußfolgerung in Ansehung der von den Geschwornen zu beantwortenden Fragen gezogen werden könnte. Das Gesetz verlangt vielmehr eine Beweisaufnahme nur dann, wenn auf Grund einer gewissenhaften Würdigung der gegebenen Sachlage ein in tatsächlicher oder rechtlicher Hinsicht ins Gewicht fallendes Ergebnis zu erwarten ist.« Der Rechtssatz steht im RIS unter § 308 und § 309. Gerechnet in `beweisaufnahmeGeboten` (notwendige Bedingung: ‚nur dann‘, wenn ein ins Gewicht fallendes Ergebnis zu erwarten ist).

Gelesen und nicht übernommen:
* RS0059283 (OGH, zu § 304): ‚Die österreichische StPO sieht eine Befragung der Geschworenen durch die Verfahrensparteien … nicht vor‘; das ist eine Feststellung über den Inhalt des Gesetzes ohne Voraussetzung und Rechtsfolge, ein Ergebnis wäre eine Konstante (‚nicht geregelt‘).
* RS0100621 (OGH, zu § 305): ‚Zur Frage der Formverletzung beziehungsweise Nichtigkeit, wenn … der Handschlag unterlassen wurde‘; der Rechtssatz stellt nur die Frage, er beantwortet sie nicht.
* RS0113617 (OGH, zu § 305): Die StPO kennt keinen Auftrag an die Geschworenen, ein ordnungsgemäß vorgekommenes Beweismittel nicht zu verwerten; der Rechtssatz sagt, was das Gesetz nicht kennt, und stützt sich auf § 305 Abs 1 Satz 3 (Eidesformel, nicht modelliert) und § 325 Abs 1 (nicht in diesem Paket).
* RS0110500 (OGH, zu § 305): Die substratlose Behauptung der ‚Stimmungsmache‘ widerspricht dem Eid; das ist eine Beweisregel für die Beschwerde ohne Rechenregel.
* RS0098508 (OGH, zu § 305 und § 321): Die Rechtsbelehrung hat keine Beweisgrundsätze zu enthalten; gerechnet in `StPO.RechtsbelehrungGeschworene` (`beweisgrundsatzInBelehrung`).
* RS0098345 (OGH, zu § 305 und § 302): Gerechnet in `StPO.SchwurgerichtshofBesetzung` (`beschraenkungDerBeweiswuerdigung`).
* RS0100359 (OGH, zu § 308 und § 309): ‚Zur Frage der Unterlassung einer Beweisaufnahme durch das Geschwornengericht‘; der Rechtssatz enthält keine Aussage.

## Spannungen

### Beweisaufnahme auf Begehren der Geschworenen nur bei ins Gewicht fallendem Ergebnis
**Art:** Ergänzung

**Wortlaut:** § 309 Abs 2: „Über ein solches Begehren entscheidet der Schwurgerichtshof.“ (NOR40093296)

**Rechtsprechung:** OGH RS0100349 (`ECLI:AT:OGH0002:1975:RS0100349`), zuletzt 1997-07-09: »Der Schwurgerichtshof muß nicht alle Beweise zulassen, aus denen nur überhaupt auf irgend eine Art eine Schlußfolgerung in Ansehung der von den Geschwornen zu beantwortenden Fragen gezogen werden könnte. Das Gesetz verlangt vielmehr eine Beweisaufnahme nur dann, wenn auf Grund einer gewissenhaften Würdigung der gegebenen Sachlage ein in tatsächlicher oder rechtlicher Hinsicht ins Gewicht fallendes Ergebnis zu erwarten ist.«

**Modell:** Der Text nennt für die Entscheidung des Schwurgerichtshofs keinen Maßstab; der Rechtssatz fügt eine notwendige Bedingung hinzu. Das Modell rechnet sie in `beweisaufnahmeGeboten`: Ist kein ins Gewicht fallendes Ergebnis zu erwarten, ist die Beweisaufnahme nicht geboten (`beweisbegehren_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sobald … beginnt die Hauptverhandlung mit dem Aufrufe‘ (§ 304 Satz 1):** Der Satz bindet den Beginn an den Aufruf der Sache wie § 239 Satz 1. Das Modell rechnet den Beginn nur, wenn die Geschworenen ihre Sitze in der Reihenfolge eingenommen haben (`beginnNachSitzordnung`); vorher sagt der Satz nichts (‚nicht geregelt‘).
* **‚Ersatzgeschworene nach den übrigen Geschworenen‘ (§ 304 Satz 1):** Das Modell liest: erst alle Hauptgeschworenen alphabetisch, dann die Ersatzgeschworenen alphabetisch (RS0100331).
* **‚Nur Geschworene, die keinem Religionsbekenntnis angehören oder deren Bekenntnis die Eidesleistung untersagt, werden durch Handschlag verpflichtet‘ (§ 305 Abs 2 Satz 2):** ‚Nur‘ nennt die Gruppe, die durch Handschlag verpflichtet wird; das Modell liest das wie `StPO.BeginnHauptverhandlung.handschlagStattEid` (§ 240a Abs 2 Satz 2): Gehört der Geschworene zur Gruppe, wird er durch Handschlag verpflichtet, sonst nicht (`handschlagStattEid_wie_240a`). Dass die Gruppe zum Handschlag verpflichtet ist und nicht nur ihn wählen darf, steht nicht ausdrücklich im Text (Lesart des § 240a-Moduls).
* **‚Parteien‘ und ‚Ankläger‘ (§ 309):** § 309 nennt nur die Geschworenen als Antragsteller; wer sonst Beweisaufnahmen verlangen kann, steht in § 55 und den §§ 238 ff und ist hier nicht gerechnet.

## Befunde

* **Sitzordnung und Beginn (`sitzordnung_beispiele`):** Die Hauptgeschworenen sitzen alphabetisch, die Ersatzgeschworenen dahinter, ebenfalls alphabetisch; erst dann beginnt die Hauptverhandlung mit dem Aufruf der Sache.
* **Beeidigung (`beeidigung_geschworene_beispiele`):** Je Kalenderjahr einmal; die Beeidigung gilt bis zum Jahresende; wie bei den Schöffen (`beeidigungGilt_wie_schoeffen`, `beeidigungErforderlich_wie_schoeffen`); ohne Beeidigung Nichtigkeit; Eid oder, bei fehlendem Bekenntnis oder Eidesverbot, Handschlag.
* **Beweisverfahren (`beweisbegehren_beispiele`):** Geschworene und Ersatzgeschworene können Beweisaufnahmen, Gegenüberstellungen und nochmalige Vernehmungen begehren; darüber entscheidet der Schwurgerichtshof.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die alphabetische Folge der Namen ist durch einen Rang gegeben (kleiner heißt früher), wie in `StPO.SenatAbstimmung`. Die Jahreszahlen der Beeidigung werden verglichen, das Kalenderjahr ist keine Frist nach § 84.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 39 Mutanten, 33 gültig, 30 getötet, 3 überlebt, 6 ungültig. Alle drei Überlebenden sind gleichwertig: `einfuegenRang` mit `<` statt `≤` vertauscht bei gleichem Rang nur gleiche Werte; `beeidigungGilt` mit `≤` statt `<` im Zweig nach der Gleichheit ändert nichts, weil der Fall dort schon ausgeschieden ist; `fragerecht308` ändert die Eingabe, die `StPO.ZeugenvernehmungHauptverhandlung.fragerecht` für ein übriges Mitglied nicht auswertet. Der Satz `handschlagStattEid_wie_240a` hat keinen brechenden Mutanten des Werkzeugs, weil `verpflichtungDurchHandschlag` (ein `match`) für das Werkzeug keinen gültigen Mutanten hat; von Hand geprüft (drei Zweigwechsel): Jeder bricht sowohl `beeidigung_geschworene_beispiele` als auch `handschlagStattEid_wie_240a`. Weitere Definitionen ohne gültigen Mutanten: `sortiereRang`, `sitzordnung`, `fragenDesParagraph240`, `verfahrenGegenUngehorsame`, `beweisaufnahmeGeboten`.

## Nicht modelliert

* @nicht-modelliert p305/abs1/satz3: Wortlaut der Anrede mit der Eidesformel und der Ablauf des Aufstehens; Verhaltensanweisung an den Vorsitzenden ohne Voraussetzung, Zahl, Frist oder Ausnahme (ebenso § 240a Abs 1 Satz 2 in `StPO.BeginnHauptverhandlung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 304, 305, 306, 308, 309 StPO, OGH RS0100331, RS0075397, RS0100349 | `sitzordnung_beispiele`, `beeidigung_geschworene_beispiele`, `beeidigungGilt_wie_schoeffen`, `beeidigungErforderlich_wie_schoeffen`, `handschlagStattEid_wie_240a`, `aufruf_306_beispiele`, `beweisbegehren_beispiele`

namespace AustrianLawLean.StPO.BeginnBeweisverfahrenGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.BeginnHauptverhandlung (hauptverhandlungBegonnen befragungUeber Personaldatum handschlagStattEid aufrufDerBeweispersonen
  vorkehrungenGegenVerabredung verbleibenImSitzungssaal)

/-! ## § 304: Beginn der Hauptverhandlung -/

/-- Einfügen eines Rangs in eine aufsteigend geordnete Liste (kleiner heißt in der alphabetischen Reihenfolge der Namen früher). -/
def einfuegenRang (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: einfuegenRang x ys

/-- Aufsteigende Ordnung nach dem Rang (Einfügesortierung). -/
def sortiereRang : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegenRang x (sortiereRang xs)

/-- § 304 Satz 1, erster Teil: Die Geschworenen nehmen ihre Sitze in der alphabetischen Reihenfolge ihrer Namen ein, die Ersatzgeschworenen nach den übrigen Geschworenen. Gerechnet wird die Sitzfolge aus den Rängen der Namen: erst die Hauptgeschworenen, dann die Ersatzgeschworenen, je Gruppe alphabetisch (RS0100331: die Reihenfolge der Familiennamen gilt je Gruppe).
    * @key p304/t1/satz1 -/
def sitzordnung (hauptgeschworene ersatzgeschworene : List Nat) : List Nat :=
  sortiereRang hauptgeschworene ++ sortiereRang ersatzgeschworene

/-- § 304 Satz 1, zweiter Teil (Brücke zu § 239 Satz 1, `StPO.BeginnHauptverhandlung.hauptverhandlungBegonnen`): Sobald die Geschworenen ihre Sitze in dieser Reihenfolge eingenommen haben, beginnt die Hauptverhandlung mit dem Aufruf der Sache durch den Schriftführer. Haben sie die Sitze in der Folge der Sitzordnung eingenommen, richtet sich der Beginn nach § 239 (Aufruf in Anwesenheit des erkennenden Gerichts und der Parteien); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p304/t1/satz1 -/
def beginnNachSitzordnung (tatsaechlicheSitzfolge hauptgeschworene ersatzgeschworene : List Nat)
    (sacheDurchSchriftfuehrerAufgerufen erkennendesGerichtAnwesend parteienEinschliesslichVerteidigerAnwesend : Bool) : Ausgang :=
  if decide (tatsaechlicheSitzfolge = sitzordnung hauptgeschworene ersatzgeschworene) then
    hauptverhandlungBegonnen sacheDurchSchriftfuehrerAufgerufen erkennendesGerichtAnwesend parteienEinschliesslichVerteidigerAnwesend
  else .nichtGeregelt

/-- § 304 Satz 2, erster Teil (Brücke zu § 240, `StPO.BeginnHauptverhandlung.befragungUeber`): Der Vorsitzende stellt an den Angeklagten die im § 240 vorgeschriebenen Fragen: Die Befragung besteht für den Angeklagten über die Personaldaten des § 240 (andere persönliche Verhältnisse nur erforderlichenfalls); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p304/t1/satz2 -/
def fragenDesParagraph240 (befragter : Rolle) (d : Personaldatum) (erforderlich : Wertung) : Ausgang :=
  befragungUeber befragter d erforderlich

/-- § 304 Satz 2, zweiter Teil: Der Vorsitzende ermahnt den Angeklagten zur Aufmerksamkeit auf die vorzutragende Anklage und auf den Gang der Verhandlung: Die Pflicht besteht gegenüber dem Angeklagten (`besteht`); gegenüber anderen Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p304/t1/satz2 -/
def ermahnungZurAufmerksamkeit (adressat : Rolle) : Ausgang :=
  if adressat = .angeklagter then .besteht else .nichtGeregelt

/-- Beispiele zu § 304: Sitzfolge je Gruppe alphabetisch (die Ersatzgeschworenen haben hier kleinere Ränge als die Hauptgeschworenen und sitzen trotzdem dahinter); der Beginn nur bei dieser Sitzfolge; Befragung und Ermahnung nur des Angeklagten. -/
theorem sitzordnung_beispiele :
    sitzordnung [5, 7, 6] [2, 1] = [5, 6, 7, 1, 2] ∧ sitzordnung [] [] = [] ∧ sitzordnung [3] [] = [3] ∧
    beginnNachSitzordnung [5, 6, 7, 1, 2] [5, 7, 6] [2, 1] true true true = .besteht ∧
    beginnNachSitzordnung [5, 6, 7, 1, 2] [5, 7, 6] [2, 1] false true true = .nichtGeregelt ∧
    beginnNachSitzordnung [1, 2, 5, 6, 7] [5, 7, 6] [2, 1] true true true = .nichtGeregelt ∧
    fragenDesParagraph240 .angeklagter .beruf .nein = .besteht ∧ fragenDesParagraph240 .angeklagter .anderePersoenlicheVerhaeltnisse .nein = .nichtGeregelt ∧
    fragenDesParagraph240 .zeuge .beruf .ja = .nichtGeregelt ∧
    ermahnungZurAufmerksamkeit .angeklagter = .besteht ∧ ermahnungZurAufmerksamkeit .zeuge = .nichtGeregelt := by
  decide

/-! ## § 305: Beeidigung der Geschworenen -/

/-- § 305 Abs 3 Satz 1: Die Beeidigung gilt für die Dauer des Kalenderjahres (das Kalenderjahr ist keine Frist nach § 84, verglichen werden die Jahreszahlen): Im Jahr der Beeidigung gilt sie (`besteht`), in einem späteren Jahr nicht mehr (`ausgeschlossen`); eine Verhandlung vor dem Jahr der Beeidigung ist unmöglich (`nichtGeregelt`).
    * @key p305/abs3/satz1 -/
def beeidigungGilt (jahrDerBeeidigung jahrDerVerhandlung : Nat) : Ausgang :=
  if jahrDerVerhandlung = jahrDerBeeidigung then .besteht
  else if jahrDerBeeidigung < jahrDerVerhandlung then .ausgeschlossen else .nichtGeregelt

/-- § 305 Abs 1 Satz 1 mit Abs 3 Satz 1: Hierauf beeidigt der Vorsitzende bei sonstiger Nichtigkeit die Geschworenen, die in demselben Jahre noch nicht beeidigt worden sind: Die Beeidigung ist erforderlich (`besteht`), wenn der Geschworene noch nie oder in einem früheren Kalenderjahr beeidigt wurde; in demselben Kalenderjahr ist sie nicht erforderlich (`ausgeschlossen`); bei einer Beeidigung in einem späteren Jahr ist die Lage unmöglich (`nichtGeregelt`).
    * @key p305/abs1/satz1 -/
def beeidigungErforderlich (jahrDerLetztenBeeidigung : Option Nat) (jahrDerVerhandlung : Nat) : Ausgang :=
  match jahrDerLetztenBeeidigung with
  | none => .besteht
  | some j =>
    match beeidigungGilt j jahrDerVerhandlung with
    | .besteht => .ausgeschlossen
    | .ausgeschlossen => .besteht
    | a => a

/-- § 305 Abs 1 Satz 1, ‚bei sonstiger Nichtigkeit‘: Unterbleibt die Beeidigung eines Geschworenen, der in diesem Jahr noch nicht beeidigt war, tritt die angedrohte Nichtigkeit ein (`besteht`); war er im Kalenderjahr beeidigt, sagt der Text nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p305/abs1/satz1 -/
def nichtigkeitWegenUnterbliebenerBeeidigung (geschworenerImKalenderjahrBeeidigt : Bool) : Ausgang :=
  if geschworenerImKalenderjahrBeeidigt then .nichtGeregelt else .besteht

/-- § 305 Abs 1 Satz 2: Der Vorsitzende gibt die Namen der schon beeidigten Geschworenen bekannt und erinnert diese an die Bedeutung des von ihnen abgelegten Eides: Gibt es schon beeidigte Geschworene, besteht die Pflicht (`besteht`); sonst `nichtGeregelt`.
    * @key p305/abs1/satz2 -/
def erinnerungAnDenEid (schonBeeidigteGeschworeneVorhanden : Bool) : Ausgang :=
  if schonBeeidigteGeschworeneVorhanden then .besteht else .nichtGeregelt

/-- § 305 Abs 2 Satz 1: Jeder noch nicht beeidigte Geschworene wird einzeln vom Vorsitzenden aufgerufen und antwortet: ‚Ich schwöre, so wahr mir Gott helfe.‘; das Religionsbekenntnis macht dabei keinen Unterschied. Die Eidesleistung besteht (`besteht`) für den noch nicht Beeidigten, der nicht zur Gruppe des Satzes 2 gehört (das Bekenntnis ändert die Antwort nicht, es gibt keine Eingabe dafür); gehört er zur Gruppe des Satzes 2, tritt der Handschlag an ihre Stelle (`nichtGeregelt` für den Eid); bei offener Gruppenzugehörigkeit `offen`.
    * @key p305/abs2/satz1 -/
def eidesleistung (nochNichtBeeidigt : Bool) (gehoertZurGruppeDesHandschlags : Wertung) : Ausgang :=
  if nochNichtBeeidigt then
    match gehoertZurGruppeDesHandschlags with
    | .nein => .besteht
    | .ja => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- § 305 Abs 2 Satz 2 (Brücke zu § 240a Abs 2 Satz 2): Nur Geschworene, die keinem Religionsbekenntnis angehören oder deren Bekenntnis die Eidesleistung untersagt, werden durch Handschlag verpflichtet: Gehört der Geschworene zu einer der beiden Gruppen, wird er durch Handschlag verpflichtet (`besteht`), sonst nicht (`ausgeschlossen`), bei offener Zugehörigkeit `offen` (Lesart wie im Modul zu § 240a, siehe Spannungen).
    * @key p305/abs2/satz2 -/
def verpflichtungDurchHandschlag (keinReligionsbekenntnis bekenntnisUntersagtEid : Wertung) : Ausgang :=
  match keinReligionsbekenntnis, bekenntnisUntersagtEid with
  | .ja, _ | _, .ja => .besteht
  | .nein, .nein => .ausgeschlossen
  | _, _ => .offen

/-- § 305 Abs 3 Satz 2: Die Beeidigung ist im Verhandlungsprotokoll und fortlaufend in einem besonderen Abschnitt des Buches über die Beeidigung der Schöffen (§ 240a Abs 3) zu beurkunden (Ordnungsvorschrift ohne genannte Rechtsfolge): Ist beides geschehen, ist die Vorschrift erfüllt (`besteht`), sonst sagt der Text nichts (`nichtGeregelt`).
    * @key p305/abs3/satz2 -/
def beurkundungErfuellt (imVerhandlungsprotokoll imBesonderenAbschnittDesBuches : Bool) : Ausgang :=
  if imVerhandlungsprotokoll && imBesonderenAbschnittDesBuches then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0075397) zu § 305: Die Unterlassung der Befragung, ob bei einzelnen Geschworenen der Leistung des abverlangten religiösen Eides Hindernisse aus Gründen ihres Bekenntnisses oder im Hinblick auf Art 9 Abs 1 MRK entgegenstehen, ist kein Nichtigkeitsgrund: Wurde die Befragung unterlassen, ist die Nichtigkeit ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 305. -/
def nichtigkeitWegenUnterlassenerBefragung (befragungNachHindernissenUnterlassen : Bool) : Ausgang :=
  if befragungNachHindernissenUnterlassen then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 305: Beeidigung einmal je Kalenderjahr (Grenzfälle beidseitig), Nichtigkeit nur ohne Beeidigung im Jahr, Eid oder Handschlag, Erinnerung und Beurkundung. -/
theorem beeidigung_geschworene_beispiele :
    beeidigungGilt 2026 2026 = .besteht ∧ beeidigungGilt 2025 2026 = .ausgeschlossen ∧ beeidigungGilt 2026 2025 = .nichtGeregelt ∧
    beeidigungErforderlich none 2026 = .besteht ∧ beeidigungErforderlich (some 2026) 2026 = .ausgeschlossen ∧
    beeidigungErforderlich (some 2025) 2026 = .besteht ∧ beeidigungErforderlich (some 2027) 2026 = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerBeeidigung false = .besteht ∧ nichtigkeitWegenUnterbliebenerBeeidigung true = .nichtGeregelt ∧
    erinnerungAnDenEid true = .besteht ∧ erinnerungAnDenEid false = .nichtGeregelt ∧
    eidesleistung true .nein = .besteht ∧ eidesleistung true .ja = .nichtGeregelt ∧ eidesleistung true .offen = .offen ∧
    eidesleistung false .nein = .nichtGeregelt ∧
    verpflichtungDurchHandschlag .ja .nein = .besteht ∧ verpflichtungDurchHandschlag .nein .ja = .besteht ∧
    verpflichtungDurchHandschlag .nein .nein = .ausgeschlossen ∧ verpflichtungDurchHandschlag .nein .offen = .offen ∧
    beurkundungErfuellt true true = .besteht ∧ beurkundungErfuellt true false = .nichtGeregelt ∧ beurkundungErfuellt false true = .nichtGeregelt ∧
    nichtigkeitWegenUnterlassenerBefragung true = .ausgeschlossen ∧ nichtigkeitWegenUnterlassenerBefragung false = .nichtGeregelt := by
  decide

/-- **Brücke zu § 240a:** Für die Geschworenen gilt dieselbe Jahresregel wie für die Schöffen: Die Geltung der Beeidigung stimmt mit `StPO.BeginnHauptverhandlung.beeidigungGilt` für alle Jahre überein. -/
theorem beeidigungGilt_wie_schoeffen (j v : Nat) :
    beeidigungGilt j v = AustrianLawLean.StPO.BeginnHauptverhandlung.beeidigungGilt j v := by
  unfold beeidigungGilt AustrianLawLean.StPO.BeginnHauptverhandlung.beeidigungGilt
  by_cases h1 : v = j
  · simp [h1]
  · by_cases h2 : j < v
    · have h3 : ¬ v < j := by omega
      simp [h1, h2, h3]
    · have h3 : v < j := by omega
      simp [h1, h2, h3]

/-- **Brücke zu § 240a:** Auch das Erfordernis der Beeidigung stimmt mit `StPO.BeginnHauptverhandlung.beeidigungErforderlich` für alle Jahre überein. -/
theorem beeidigungErforderlich_wie_schoeffen (l : Option Nat) (v : Nat) :
    beeidigungErforderlich l v = AustrianLawLean.StPO.BeginnHauptverhandlung.beeidigungErforderlich l v := by
  unfold beeidigungErforderlich AustrianLawLean.StPO.BeginnHauptverhandlung.beeidigungErforderlich
  cases l with
  | none => rfl
  | some j => simp only [beeidigungGilt_wie_schoeffen j v]; rfl

/-- **Brücke zu § 240a Abs 2 Satz 2:** Die Verpflichtung durch Handschlag der Geschworenen ist dieselbe Rechenregel wie die der Schöffen. -/
theorem handschlagStattEid_wie_240a (a b : Wertung) : verpflichtungDurchHandschlag a b = handschlagStattEid a b := by
  cases a <;> cases b <;> rfl

/-! ## § 306: Aufruf der Zeugen und Sachverständigen -/

/-- § 306 Satz 1, erster Teil (Brücke zu § 241 Abs 1 Satz 1): Nach der Beeidigung der Geschworenen lässt der Vorsitzende durch den Schriftführer die Zeugen und Sachverständigen aufrufen. Ist die Beeidigung abgeschlossen, gilt § 241 Abs 1 Satz 1 (Zeugen und Sachverständige, soweit sie nicht erst für einen späteren Zeitpunkt vorgeladen sind); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p306/t1/satz1 -/
def aufrufNachBeeidigung (beeidigungDerGeschworenenAbgeschlossen : Bool) (r : Rolle) (erstFuerSpaeterenZeitpunktVorgeladen : Bool) : Ausgang :=
  if beeidigungDerGeschworenenAbgeschlossen then aufrufDerBeweispersonen r erstFuerSpaeterenZeitpunktVorgeladen else .nichtGeregelt

/-- § 306 Satz 1, zweiter Teil (Brücke zu § 241 Abs 1 Satz 2 und Abs 2): Der Vorsitzende trifft die im § 241 angeführten Verfügungen: die erforderlichen Vorkehrungen gegen Verabredungen der Zeugen (hinreichend: wenn sie nach den Umständen erforderlich sind) und, bei Sachverständigen, die Anordnung des Verbleibens im Sitzungssaal (wenn es zur Erforschung der Wahrheit zweckdienlich ist), jeweils nach der Beeidigung; vorher `nichtGeregelt`.
    * @key p306/t1/satz1 -/
def verfuegungenNach241 (beeidigungDerGeschworenenAbgeschlossen : Bool) (r : Rolle) (erforderlichNachDenUmstaenden zweckdienlich : Wertung) : Ausgang :=
  if beeidigungDerGeschworenenAbgeschlossen then
    match r with
    | .zeuge => vorkehrungenGegenVerabredung erforderlichNachDenUmstaenden
    | .sachverstaendiger => verbleibenImSitzungssaal .sachverstaendiger zweckdienlich
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-- § 306 Satz 2 (Brücke zu §§ 242 und 243): Das Verfahren gegen ungehorsame Zeugen oder Sachverständige richtet sich nach den Vorschriften der §§ 242 und 243: Für Zeugen und Sachverständige gilt die Geldstrafe bei Ausbleiben trotz Ladung wie dort (`StPO.AusbleibenZeugenHauptverhandlung.geldstrafeZuVerhaengen`); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p306/t1/satz2 -/
def verfahrenGegenUngehorsame (r : Rolle) (ausgebliebenTrotzLadung : Wertung) : Ausgang :=
  match r with
  | .zeuge => AustrianLawLean.StPO.AusbleibenZeugenHauptverhandlung.geldstrafeZuVerhaengen .zeuge ausgebliebenTrotzLadung
  | .sachverstaendiger => AustrianLawLean.StPO.AusbleibenZeugenHauptverhandlung.geldstrafeZuVerhaengen .sachverstaendiger ausgebliebenTrotzLadung
  | _ => .nichtGeregelt

/-- Beispiele zu § 306 (die Ergebnisse stammen aus den verwiesenen Vorschriften): Aufruf und Verfügungen erst nach der Beeidigung; die Geldstrafe für ausgebliebene Zeugen und Sachverständige; für andere Rollen nichts. -/
theorem aufruf_306_beispiele :
    aufrufNachBeeidigung true .zeuge false = .besteht ∧ aufrufNachBeeidigung true .zeuge true = .ausgeschlossen ∧
    aufrufNachBeeidigung false .zeuge false = .nichtGeregelt ∧ aufrufNachBeeidigung true .angeklagter false = .nichtGeregelt ∧
    verfuegungenNach241 true .zeuge .ja .nein = .besteht ∧ verfuegungenNach241 true .zeuge .nein .ja = .nichtGeregelt ∧
    verfuegungenNach241 true .sachverstaendiger .nein .ja = .besteht ∧ verfuegungenNach241 true .angeklagter .ja .ja = .nichtGeregelt ∧
    verfuegungenNach241 false .zeuge .ja .ja = .nichtGeregelt ∧
    verfahrenGegenUngehorsame .zeuge .ja = .besteht ∧ verfahrenGegenUngehorsame .sachverstaendiger .ja = .besteht ∧
    verfahrenGegenUngehorsame .zeuge .nein = .nichtGeregelt ∧ verfahrenGegenUngehorsame .angeklagter .ja = .nichtGeregelt := by
  decide

/-! ## §§ 308, 309: Vernehmung, Fragerecht, Beweisbegehren -/

/-- Wer in der Hauptverhandlung vor dem Geschworenengericht mitwirkt (soweit § 308 und § 309 ihn nennen). -/
inductive GeschworenengerichtMitwirkender where
  | vorsitzender
  | uebrigesMitgliedDesSchwurgerichtshofs
  | ersatzrichter
  | geschworener
  | ersatzgeschworener
  deriving DecidableEq, Repr

/-- § 308 Abs 1, erster Teil (Brücke zu § 245 Abs 1 Satz 1): Der Vorsitzende vernimmt den Angeklagten: Die Vernehmung über die Anklage nach dem Vortrag der Anklage besteht für den Vorsitzenden (`besteht`, § 245); für andere Mitwirkende sagt der Satz nichts (`nichtGeregelt`).
    * @key p308/abs1 -/
def vernimmtDenAngeklagten (m : GeschworenengerichtMitwirkender) (anklagevortragErfolgt : Bool) : Ausgang :=
  match m with
  | .vorsitzender => AustrianLawLean.StPO.VernehmungAngeklagterHauptverhandlung.vernehmungUeberDieAnklage anklagevortragErfolgt
  | _ => .nichtGeregelt

/-- § 308 Abs 1, zweiter Teil: Der Vorsitzende leitet die Vorführung der Beweismittel unter Beobachtung der in den §§ 245 bis 254 enthaltenen Anordnungen: Die Leitung obliegt dem Vorsitzenden (`besteht`); für andere Mitwirkende sagt der Satz nichts (`nichtGeregelt`).
    * @key p308/abs1 -/
def leitetVorfuehrungDerBeweismittel (m : GeschworenengerichtMitwirkender) : Ausgang :=
  if m = .vorsitzender then .besteht else .nichtGeregelt

/-- § 308 Abs 2 (Brücke zu § 249 Abs 1 Satz 1 und § 302 Abs 1 Satz 2): Das Recht der Fragestellung steht auch dem Ersatzrichter und den Geschworenen mit Einschluss der Ersatzgeschworenen zu. Wie bei den übrigen Mitgliedern des Gerichts setzt es voraus, dass sie das Wort vom Vorsitzenden erhalten haben (`besteht` mit Wort, sonst `ausgeschlossen`, wie in `StPO.ZeugenvernehmungHauptverhandlung.fragerecht`); für den Vorsitzenden selbst sagt § 249 nichts (`nichtGeregelt`).
    * @key p308/abs2 -/
def fragerecht308 (m : GeschworenengerichtMitwirkender) (wortVomVorsitzendenErteilt : Bool) : Ausgang :=
  match m with
  | .vorsitzender => .nichtGeregelt
  | _ => AustrianLawLean.StPO.ZeugenvernehmungHauptverhandlung.fragerecht .uebrigesMitgliedDesSchoeffengerichts wortVomVorsitzendenErteilt .nein

/-- Die Beweisbegehren der Geschworenen nach § 309 Abs 1, mit der Voraussetzung, die der Text je GeschworenenBegehren nennt. -/
inductive GeschworenenBegehren where
  /-- Beweisaufnahme zur Aufklärung von erheblichen Tatsachen (Wertung: ob die Tatsachen erheblich sind). -/
  | beweisaufnahme (erheblicheTatsachen : Wertung)
  /-- Gegenüberstellung von Zeugen, deren Aussagen voneinander abweichen. -/
  | gegenueberstellung (aussagenWeichenVoneinanderAb : Bool)
  /-- Nochmalige Vernehmung bereits abgehörter Zeugen (§ 251). -/
  | nochmaligeVernehmung (zeugeBereitsAbgehoert : Bool)
  deriving DecidableEq, Repr

/-- § 309 Abs 1: Auch Geschworene einschließlich der Ersatzgeschworenen können Beweisaufnahmen zur Aufklärung von erheblichen Tatsachen, die Gegenüberstellung von Zeugen, deren Aussagen voneinander abweichen, und die nochmalige Vernehmung bereits abgehörter Zeugen (§ 251) begehren. Das GeschworenenBegehren ist zulässig (`besteht`), wenn ein Geschworener oder Ersatzgeschworener es stellt und die Voraussetzung des jeweiligen Begehrens vorliegt (hinreichend: bei der Beweisaufnahme die Erheblichkeit der Tatsachen, bei der Gegenüberstellung abweichende Aussagen, bei der nochmaligen Vernehmung ein bereits abgehörter Zeuge); sonst `nichtGeregelt`, bei offener Erheblichkeit `offen`. Für andere Mitwirkende sagt der Satz nichts.
    * @key p309/abs1 -/
def begehrenMoeglich (m : GeschworenengerichtMitwirkender) (b : GeschworenenBegehren) : Ausgang :=
  match m with
  | .geschworener | .ersatzgeschworener =>
    match b with
    | .beweisaufnahme erheblich => vonWertungHinreichend erheblich
    | .gegenueberstellung abweichend => if abweichend then .besteht else .nichtGeregelt
    | .nochmaligeVernehmung abgehoert => if abgehoert then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Wer über das GeschworenenBegehren entscheidet. -/
inductive EntscheidungsorganBegehren where
  | schwurgerichtshof
  | vorsitzenderAllein
  | geschworenenbank
  deriving DecidableEq, Repr

/-- § 309 Abs 2: Über ein solches GeschworenenBegehren entscheidet der Schwurgerichtshof (`besteht`); ob der Vorsitzende allein oder die Geschworenenbank entscheiden könnten, sagt der Text nicht (`nichtGeregelt`, wie in `StPO.VerhandlungsleitungOrdnung.entscheidungUeberEntfernung`).
    * @key p309/abs2 -/
def entscheidetUeberBegehren (o : EntscheidungsorganBegehren) : Ausgang :=
  if o = .schwurgerichtshof then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100349) zu § 309: Der Schwurgerichtshof muss nicht alle Beweise zulassen, aus denen irgendwie eine Schlussfolgerung gezogen werden könnte; das Gesetz verlangt eine Beweisaufnahme nur dann, wenn auf Grund einer gewissenhaften Würdigung der Sachlage ein in tatsächlicher oder rechtlicher Hinsicht ins Gewicht fallendes Ergebnis zu erwarten ist (notwendige Bedingung): Ist ein solches Ergebnis nicht zu erwarten, ist die Beweisaufnahme nicht geboten (`ausgeschlossen`); ist es zu erwarten, folgt daraus allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 309. -/
def beweisaufnahmeGeboten (ergebnisInTatsaechlicherOderRechtlicherHinsichtGewichtigZuErwarten : Wertung) : Ausgang :=
  vonWertungNotwendig ergebnisInTatsaechlicherOderRechtlicherHinsichtGewichtigZuErwarten

/-- Beispiele zu §§ 308 und 309. -/
theorem beweisbegehren_beispiele :
    vernimmtDenAngeklagten .vorsitzender true = .besteht ∧ vernimmtDenAngeklagten .vorsitzender false = .nichtGeregelt ∧
    vernimmtDenAngeklagten .geschworener true = .nichtGeregelt ∧
    leitetVorfuehrungDerBeweismittel .vorsitzender = .besteht ∧ leitetVorfuehrungDerBeweismittel .geschworener = .nichtGeregelt ∧
    fragerecht308 .geschworener true = .besteht ∧ fragerecht308 .ersatzgeschworener true = .besteht ∧ fragerecht308 .ersatzrichter true = .besteht ∧
    fragerecht308 .geschworener false = .ausgeschlossen ∧ fragerecht308 .vorsitzender true = .nichtGeregelt ∧
    begehrenMoeglich .geschworener (.beweisaufnahme .ja) = .besteht ∧ begehrenMoeglich .geschworener (.beweisaufnahme .nein) = .nichtGeregelt ∧
    begehrenMoeglich .ersatzgeschworener (.beweisaufnahme .offen) = .offen ∧
    begehrenMoeglich .geschworener (.gegenueberstellung true) = .besteht ∧ begehrenMoeglich .geschworener (.gegenueberstellung false) = .nichtGeregelt ∧
    begehrenMoeglich .ersatzgeschworener (.nochmaligeVernehmung true) = .besteht ∧ begehrenMoeglich .geschworener (.nochmaligeVernehmung false) = .nichtGeregelt ∧
    begehrenMoeglich .vorsitzender (.beweisaufnahme .ja) = .nichtGeregelt ∧
    entscheidetUeberBegehren .schwurgerichtshof = .besteht ∧ entscheidetUeberBegehren .vorsitzenderAllein = .nichtGeregelt ∧
    entscheidetUeberBegehren .geschworenenbank = .nichtGeregelt ∧
    beweisaufnahmeGeboten .nein = .ausgeschlossen ∧ beweisaufnahmeGeboten .ja = .nichtGeregelt ∧ beweisaufnahmeGeboten .offen = .offen := by
  decide

end AustrianLawLean.StPO.BeginnBeweisverfahrenGeschworene
