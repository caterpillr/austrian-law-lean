import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.FMGwG.Meldung

/-!
# Gewerbeordnung: Verdachtsmeldung, Durchführung, Schutz der Meldenden, Verbot der Information (§§ 365t bis 365w GewO 1994)

Ein Gewerbetreibender, der zur Geldwäschevorsorge verpflichtet ist, meldet der Geldwäschemeldestelle unverzüglich jeden Verdacht, führt die
Transaktion erst nach der Meldung und den Anweisungen aus und sagt dem Kunden nichts davon. Wer in gutem Glauben meldet, haftet dafür nicht und
darf deswegen nicht benachteiligt werden.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 365t (`NOR40224732`),
§ 365u (`NOR40224733`), § 365v (`NOR40224734`), § 365w (`NOR40224735`), alle seit 22. Juli 2020. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **§ 365t GewO 1994:**
  * § 365t Abs 1 Satz 1: „Der Gewerbetreibende hat mit der Geldwäschemeldestelle in vollem Umfang zusammenzuarbeiten, indem er unverzüglich von sich aus mittels einer Verdachtsmeldung die Geldwäschemeldestelle informiert, wenn er Kenntnis davon erhält, den Verdacht oder berechtigten Grund zu der Annahme hat, dass“
  * § 365t Abs 1 Z 1: „eine versuchte, bevorstehende, laufende oder bereits erfolgte Transaktion im Zusammenhang mit Vermögensbestandteilen, die aus einer in § 165 StGB aufgezählten strafbaren Handlung herrühren (unter Einbeziehung von Vermögensbestandteilen, die aus einer strafbaren Handlung des Täters selbst herrühren), steht,“
  * § 365t Abs 1 Z 2: „ein Vermögensbestandteil aus einer in § 165 StGB aufgezählten strafbaren Handlung herrührt (unter Einbeziehung von Vermögensbestandteilen, die aus einer strafbaren Handlung des Täters selbst herrühren) oder“
  * § 365t Abs 1 Z 3: „die versuchte, bevorstehende, laufende oder bereits erfolgte Transaktion oder der Vermögensbestandteil im Zusammenhang mit einer kriminellen Organisation gemäß § 278a StGB, einer terroristischen Vereinigung gemäß § 278b StGB, einer terroristischen Straftat gemäß § 278c StGB oder der Terrorismusfinanzierung gemäß § 278d StGB steht.“
  * § 365t Abs 1 Schlussteil Satz 1: „Alle verdächtigen Transaktionen einschließlich versuchter Transaktionen müssen gemeldet werden.“
  * § 365t Abs 1 Schlussteil Satz 2: „Die Verdachtsmeldung ist in einem geläufigen elektronischen Format unter Verwendung der durch die Geldwäschemeldestelle festgelegten sicheren Kommunikationskanäle zu übermitteln.“
  * § 365t Abs 1 Schlussteil Satz 3: „Der Gewerbetreibende hat gegebenenfalls sein leitendes Personal und seine Angestellten entsprechend zu verpflichten.“
  * § 365t Abs 1 Schlussteil Satz 4: „Der Gewerbetreibende hat der Geldwäschemeldestelle auf Verlangen unmittelbar alle erforderlichen Auskünfte zur Verfügung zu stellen.“
  * § 365t Abs 1 Schlussteil Satz 5: „Die Person, die gemäß § 365n1 Abs. 4 benannt wurde, hat die genannten Informationen an die Geldwäschemeldestelle weiterzuleiten.“
  * § 365t Abs 2: „Der Gewerbetreibende hat über angemessene Verfahren zu verfügen, über die seine Beschäftigten Verstöße intern über einen speziellen, unabhängigen und anonymen Kanal melden können und die in einem angemessenen Verhältnis zu Art und Größe des betreffenden Gewerbetreibenden stehen.“
  * § 365t Abs 3 Satz 1: „Zur Verhinderung oder zur Verfolgung von Geldwäsche oder von Terrorismusfinanzierung ist die Geldwäschemeldestelle ermächtigt, die erforderlichen Daten von natürlichen und juristischen Personen sowie von sonstigen Einrichtungen mit Rechtspersönlichkeit zu ermitteln und gemeinsam mit Daten, die sie in Vollziehung von Bundes- oder Landesgesetzen verarbeitet hat, in einer Datenanwendung zu verarbeiten, soweit diese den Betroffenenkreisen und Datenarten der Anlage 1, SA037 der Standard und Muster-Verordnung 2004 – StMV, BGBl. II Nr. 312/2004, entsprechen.“
  * § 365t Abs 3 Satz 2: „Die Daten sind zu löschen, sobald sie für die Erfüllung der Aufgaben nicht mehr benötigt werden, längstens jedoch nach fünf Jahren.“
  * § 365t Abs 3 Satz 3: „Übermittlungen sind nach Maßgabe des § 4 Abs. 2 Z 1 und 2 BKA-G zulässig.“
* **§ 365u GewO 1994:**
  * § 365u Abs 1: „Der Gewerbetreibende hat Transaktionen, von denen er weiß oder vermutet, dass sie mit Geldwäsche oder Terrorismusfinanzierung in Verbindung stehen, erst dann durchzuführen, wenn er die nach § 365t Abs. 1 erforderliche Maßnahme abgeschlossen und alle weiteren besonderen Anweisungen der Geldwäschemeldestelle oder der Behörde befolgt hat.“
  * § 365u Abs 2: „Falls ein Verzicht auf die Durchführung der in Abs. 1 genannten Transaktionen nicht möglich ist oder die Unterlassung oder Verzögerung der Durchführung die Verfolgung der Begünstigten einer verdächtigen Transaktion behindern könnte, unterrichtet der Gewerbetreibende die Geldwäschemeldestelle umgehend im Anschluss daran.“
  * § 365u Abs 3 Satz 1: „Die Geldwäschemeldestelle ist ermächtigt anzuordnen, dass eine laufende oder bevorstehende Transaktion, die gemäß § 365t Abs. 1 meldepflichtig ist, unterbleibt oder vorläufig aufgeschoben wird und dass Aufträge des Kunden über Geldausgänge nur mit Zustimmung der Geldwäschemeldestelle durchgeführt werden dürfen.“
  * § 365u Abs 3 Satz 2: „Die Geldwäschemeldestelle hat die Staatsanwaltschaft ohne unnötigen Aufschub von der Anordnung zu verständigen.“
  * § 365u Abs 3 Satz 3: „Der Kunde ist ebenfalls zu verständigen, wobei die Verständigung des Kunden längstens für fünf Werktage aufgeschoben werden kann, wenn diese ansonsten die Verfolgung der Begünstigten einer verdächtigen Transaktion behindern könnte.“
  * § 365u Abs 3 Satz 4: „Der Gewerbetreibende ist über den Aufschub der Verständigung des Kunden zu informieren.“
  * § 365u Abs 3 Satz 5: „Die Verständigung des Kunden hat den Hinweis zu enthalten, dass er oder ein sonst Betroffener berechtigt ist, Beschwerde wegen Verletzung seiner Rechte an das zuständige Verwaltungsgericht zu erheben.“
  * § 365u Abs 4 Satz 1: „Die Geldwäschemeldestelle hat die Anordnung nach Abs. 3 aufzuheben, sobald die Voraussetzungen für die Erlassung weggefallen sind oder die Staatsanwaltschaft erklärt, dass die Voraussetzungen für eine Beschlagnahme gemäß § 109 Z 2 und § 115 Abs. 1 Z 3 StPO nicht bestehen.“
  * § 365u Abs 4 Satz 2: „Die Anordnung tritt im Übrigen außer Kraft,“
  * § 365u Abs 4 Z 1: „wenn seit ihrer Erlassung sechs Monate vergangen sind oder“
  * § 365u Abs 4 Z 2: „sobald das Gericht über einen Antrag auf Beschlagnahme gemäß § 109 Z 2 und § 115 Abs. 1 Z 3 StPO rechtskräftig entschieden hat.“
  * § 365u Abs 5: „Geben der Gewerbetreibende oder dessen Angestellte oder leitendes Personal im guten Glauben Informationen gemäß § 365t weiter, so gilt dies nicht als Verletzung einer vertraglich oder durch Rechts- oder Verwaltungsvorschriften geregelten Beschränkung der Informationsweitergabe und zieht für den Gewerbetreibenden oder dessen Angestellte oder leitendes Personal keinerlei Haftung nach sich, und zwar auch nicht in Fällen, in denen ihnen die zugrunde liegende kriminelle Tätigkeit nicht genau bekannt war, und unabhängig davon, ob tatsächlich eine rechtswidrige Handlung begangen wurde.“
  * § 365u Abs 6 Satz 1: „Der Gewerbetreibende hat Einzelpersonen, einschließlich Angestellte und Vertreter des Gewerbetreibenden, die intern oder der Geldwäschemeldestelle einen Verdacht auf Geldwäsche oder Terrorismusfinanzierung melden, vor Bedrohungen, Vergeltungsmaßnahmen oder Anfeindungen und insbesondere vor nachteiligen oder diskriminierenden Maßnahmen im Beschäftigungsverhältnis zu schützen.“
  * § 365u Abs 6 Satz 2: „Einzelpersonen, die einen Verdacht melden, dürfen deswegen“
  * § 365u Abs 6 Z 1: „weder benachteiligt werden, insbesondere nicht beim Entgelt, beim beruflichen Aufstieg, bei Maßnahmen der Aus- und Weiterbildung, bei der Versetzung oder bei der Beendigung des Arbeitsverhältnisses,“
  * § 365u Abs 6 Z 2: „noch nach strafrechtlichen Vorschriften verantwortlich gemacht werden, es sei denn, die Meldung ist vorsätzlich unwahr abgegeben worden.“
  * § 365u Abs 6 Schlussteil Satz 1: „Dem Arbeitgeber oder einem Dritten steht ein Schadenersatzanspruch nur bei einer offenbar unrichtigen Meldung, die die Einzelperson mit Schädigungsvorsatz erstattet hat, zu.“
  * § 365u Abs 6 Schlussteil Satz 2: „Die Berechtigung zur Abgabe von Meldungen darf vertraglich nicht eingeschränkt werden.“
  * § 365u Abs 6 Schlussteil Satz 3: „Entgegenstehende Vereinbarungen sind unwirksam.“
  * § 365u Abs 6 Schlussteil Satz 4: „Die Behörde hat zu gewährleisten, dass Einzelpersonen, die Bedrohungen, Anfeindungen oder nachteiligen oder diskriminierenden Maßnahmen im Beschäftigungsverhältnis im Sinne dieses Absatzes ausgesetzt sind, weil sie intern oder nach § 365t einen Verdacht auf Geldwäsche oder Terrorismusfinanzierung gemeldet haben, bei der Behörde auf sichere Weise eine Beschwerde einreichen können.“
  * § 365u Abs 7 Satz 1: „Der Gewerbetreibende darf keine anonymen Geschäftsbeziehungen begründen.“
  * § 365u Abs 7 Satz 2: „Versicherungsvermittler dürfen darüber hinaus auch keine anonymen Konten führen.“
* **§ 365v GewO 1994:**
  * § 365v Abs 1 Satz 1: „Die Behörde hat die Geldwäschemeldestelle umgehend zu unterrichten, wenn sie im Rahmen von Kontrollen von Gewerbetreibenden oder bei anderen Gelegenheiten Tatsachen aufdeckt, die mit Geldwäsche oder Terrorismusfinanzierung zusammenhängen könnten.“
  * § 365v Abs 1 Satz 2: „§ 365w gilt sinngemäß.“
  * § 365v Abs 2 Satz 1: „Die Behörde kann Auskunftsersuchen, die auf Belangen im Zusammenhang mit Geldwäsche, damit im Zusammenhang stehenden Vortaten oder Terrorismusfinanzierung beruhen, an die Geldwäschemeldestelle richten.“
  * § 365v Abs 2 Satz 2: „Die Behörde hat der Geldwäschemeldestelle Rückmeldung über die Verwendung der von dieser bereitgestellten Informationen und die Ergebnisse der auf Grundlage derselben durchgeführten Ermittlungen oder Prüfungen zu geben.“
* **§ 365w GewO 1994:**
  * § 365w Abs 1 Satz 1: „Der Gewerbetreibende darf weder den betroffenen Kunden noch Dritte davon in Kenntnis setzen, dass gemäß § 365t eine Übermittlung von Informationen gerade erfolgt, erfolgen wird oder erfolgt ist oder dass eine Analyse wegen Geldwäsche oder Terrorismusfinanzierung gerade stattfindet oder stattfinden könnte.“
  * § 365w Abs 1 Satz 2: „Der Gewerbetreibende hat auch sein leitendes Personal und seine Angestellten entsprechend zu verpflichten.“
  * § 365w Abs 1 Satz 3: „Dieses Verbot bezieht sich nicht auf die Weitergabe von Informationen an die zuständigen Behörden oder auf die Weitergabe von Informationen zu Strafverfolgungszwecken.“
  * § 365w Abs 1 Satz 4: „Zudem hat der Gewerbetreibende, wenn er Kenntnis davon erhält, den Verdacht oder berechtigten Grund zu der Annahme hat, dass ein meldepflichtiger Sachverhalt gemäß § 365t Abs. 1 vorliegt und er vernünftigerweise davon ausgehen kann, dass die Anwendung der Sorgfaltspflichten gegenüber Kunden die Verfolgung der Begünstigten einer verdächtigen Transaktion behindern könnte, die Anwendung der Sorgfaltspflichten gegenüber Kunden auszusetzen und hat stattdessen die Geldwäschemeldestelle umgehend mittels Verdachtsmeldung zu informieren.“
  * § 365w Abs 2 Satz 1: „Das Verbot nach Abs. 1 steht einer Informationsweitergabe zwischen derselben Unternehmensgruppe angehörenden Kreditinstituten und Versicherungsvermittlern (§ 365m1 Abs. 2 Z 4) oder zwischen diesen Instituten und ihren Zweigstellen und mehrheitlich in ihrem Besitz befindlichen Tochterunternehmen in Drittländern nicht entgegen.“
  * § 365w Abs 2 Satz 2: „Dies setzt voraus, dass sich diese Zweigstellen und Tochterunternehmen uneingeschränkt an die gruppenweit anzuwendenden Strategien und Verfahren gemäß § 365z Abs. 1 bis 6, darunter Verfahren für den Informationsaustausch innerhalb der Gruppe, halten und die gruppenweit anzuwendenden Strategien und Verfahren die Anforderungen der Geldwäsche – RL erfüllen.“
  * § 365w Abs 3 Satz 1: „Bei Versicherungsvermittlern (§ 365m1 Abs. 2 Z 4) steht das Verbot nach Abs. 1 in Fällen, die sich auf denselben Kunden und dieselbe Transaktion beziehen und an denen zwei oder mehr Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) beteiligt sind, einer Informationsweitergabe zwischen diesen nicht entgegen.“
  * § 365w Abs 3 Satz 2: „Dies setzt voraus, dass es sich bei diesen um Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) aus einem Mitgliedstaat oder um Einrichtungen in einem Drittland, in dem den Regelungen der Geldwäsche-RL gleichwertige Anforderungen gelten, handelt und sie derselben Berufskategorie angehören und gleichwertigen Verpflichtungen in Bezug auf das Berufsgeheimnis und den Schutz personenbezogener Daten unterliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 365u Abs 3 Satz 3 nennt ‚fünf Werktage‘. Ob der Samstag mitzählt, sagt die Stelle nicht; das Modell rechnet beide Lesarten und gibt dazwischen offen (`verstaendigungEnde`).
* § 365w Abs 2: ‚Diese Zweigstellen und Tochterunternehmen‘ im zweiten Satz meint die Drittland-Einheiten der zweiten Alternative. Die erste Alternative (Weitergabe innerhalb derselben Gruppe) trägt nach dem Satzbau keine Bedingung.
* § 365v Abs 1 Satz 2 wendet § 365w ‚sinngemäß‘ auf die Behörde an; welche Ausnahmen dort passen, sagt das Gesetz nicht. Das Modell wendet die Ausnahmen für Behörden und Strafverfolgung an und antwortet für die Gruppen- und Vermittlerausnahmen offen.

## Befunde

* **Auch ein bloß versuchtes Geschäft ist zu melden (`auch_versuch_meldepflichtig`).**
* **Ein Verdacht reicht, Gewissheit braucht es nicht (`verdacht_reicht`).**
* **Die Anordnung der Meldestelle endet nach sechs Monaten von selbst (`anordnung_sechs_monate`).**
* **Wer in gutem Glauben meldet, haftet auch dann nicht, wenn es keine Straftat gab (`gutglaeubig_ohne_tat`).**
* **Schadenersatz gegen die meldende Person setzt eine offenbar unrichtige Meldung und Schädigungsvorsatz voraus (`schadenersatz_nur_beides`).**

## Annahmen

* Die Kenntnis, der Verdacht und der berechtigte Grund sind Eingaben; der berechtigte Grund ist eine Wertung.
* Die Frist von sechs Monaten rechnet das Modul `FMGwG.Meldung.anordnungWirksam` (derselbe Wortlaut wie bei Banken).
* Für die fünf Werktage zählen Sonntage und gesetzliche Feiertage nicht; die Feiertage gibt `Grundlagen.Fristende.argKalender`.

## Nicht modelliert

* Die Geldwäscherei selbst (§ 165 StGB) und die Straftaten nach §§ 278a bis 278d StGB: Ob der Anlass vorliegt, ist Eingabe.
* Die §§ 365m bis 365s1 (wer verpflichtet ist, Sorgfaltspflichten) sind Sache eines eigenen Pakets.
* @nicht-modelliert 10007517/p365t/abs1/s1/satz2: Verlangt nur das Format und den Kanal, den die Meldestelle festlegt; die Festlegung steht nicht im Gesetz.
* @nicht-modelliert 10007517/p365t/abs3/satz1: Ermächtigung der Meldestelle zur Datenverarbeitung, ohne Voraussetzung für den Gewerbetreibenden.
* @nicht-modelliert 10007517/p365t/abs3/satz3: Verweis auf das BKA-G; die Voraussetzungen der Übermittlung stehen dort.
* @nicht-modelliert 10007517/p365v/abs2/satz3: Anmerkung im Text über die Aufhebung des Abs 3, keine Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365t bis 365w GewO (Verdachtsmeldung, Durchführung, Schutz, Verbot der Information) | `verdacht_reicht`, `anordnung_sechs_monate`, `schadenersatz_nur_beides`, `gutglaeubig_ohne_tat`

namespace AustrianLawLean.GewO.Verdachtsmeldung365t

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender anerkannterFeiertag)
open AustrianLawLean.AVG.Fristen (wtNr Tag)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 365t bis 365w. -/
def fassung365t : Datum := ⟨2020, 7, 22⟩

/-! ## § 365t: die Meldepflicht -/

/-- Wie weit ein Geschäft gediehen ist (§ 365t Abs 1 Z 1 und Z 3). -/
inductive Stand where
  | versucht | bevorstehend | laufend | erfolgt
  deriving DecidableEq, Repr

/-- Worauf sich der Verdacht richtet (§ 365t Abs 1 Z 1 bis 3). -/
inductive Anlass where
  /-- Z 1: ein Geschäft mit Vermögen aus einer in § 165 StGB aufgezählten Tat (auch aus der eigenen Tat). -/
  | transaktionAusVortat (stand : Stand)
  /-- Z 2: ein Vermögensbestandteil aus einer solchen Tat. -/
  | vermoegenAusVortat
  /-- Z 3: Geschäft oder Vermögen im Zusammenhang mit krimineller Organisation, Terrorismus oder dessen Finanzierung. -/
  | organisationOderTerror
  /-- Ein anderer Sachverhalt. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was der Gewerbetreibende weiß oder vermutet (§ 365t Abs 1 Satz 1). -/
structure Wissen where
  kenntnis : Bool
  verdacht : Bool
  /-- Berechtigter Grund zu der Annahme. -/
  berechtigterGrund : Wertung

/-- Die Meldepflicht. -/
inductive Meldepflicht where
  | meldepflichtig
  /-- Nach dieser Stelle nicht: kein Anlass der Z 1 bis 3 oder weder Kenntnis noch Verdacht noch Grund. -/
  | nichtNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- Kenntnis, Verdacht oder berechtigter Grund. -/
def wissenAusreichend (w : Wissen) : Wertung :=
  Wertung.oder (Wertung.ofBool (w.kenntnis || w.verdacht)) w.berechtigterGrund

/-- **§ 365t Abs 1:** Muss gemeldet werden? Auch versuchte Geschäfte (Schlussteil Satz 1).
    * @key 10007517/p365t/abs1/satz1
    * @key 10007517/p365t/abs1/z1
    * @key 10007517/p365t/abs1/z2
    * @key 10007517/p365t/abs1/z3
    * @key 10007517/p365t/abs1/s1/satz1 -/
def meldepflicht (tag : Datum) (w : Wissen) (a : Anlass) : Option Meldepflicht :=
  seit fassung365t tag
    (match a with
     | .anderes => .nichtNachDieserStelle
     | _ =>
       match wissenAusreichend w with
       | .ja => .meldepflichtig
       | .nein => .nichtNachDieserStelle
       | .offen => .offen)

/-- Die weiteren Pflichten nach § 365t. -/
inductive Pflicht where
  /-- Die verlangten Auskünfte unmittelbar geben. -/
  | auskunftGeben
  /-- Die nach § 365n1 Abs 4 benannte Person leitet die Informationen weiter. -/
  | weiterleiten
  /-- Leitendes Personal und Angestellte verpflichten. -/
  | personalVerpflichten
  deriving DecidableEq, Repr

/-- Die Lage des Betriebs für die weiteren Pflichten. -/
structure Lage where
  meldestelleVerlangtAuskunft : Bool
  personBenannt : Bool
  hatPersonal : Bool

/-- **§ 365t Abs 1 Schlussteil Satz 3 bis 5:** Trifft die Pflicht? Die Stelle sagt nichts für den Fall, dass ihr Anlass fehlt.
    * @key 10007517/p365t/abs1/s1/satz3
    * @key 10007517/p365t/abs1/s1/satz4
    * @key 10007517/p365t/abs1/s1/satz5 -/
def trifft (tag : Datum) (p : Pflicht) (l : Lage) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag
    (match p with
     | .auskunftGeben => if l.meldestelleVerlangtAuskunft then .gilt true else .nichtGeregelt
     | .weiterleiten => if l.personBenannt then .gilt true else .nichtGeregelt
     | .personalVerpflichten => if l.hatPersonal then .gilt true else .nichtGeregelt)

/-- **§ 365t Abs 2:** Ein interner, anonymer Meldekanal für Beschäftigte, speziell, unabhängig und im Verhältnis zu Art und Größe.
    * @key 10007517/p365t/abs2 -/
def meldekanalGenuegt (tag : Datum) (vorhanden speziell unabhaengig anonym : Bool) (verhaeltnismaessig : Wertung) : Option Wertung :=
  seit fassung365t tag (Wertung.und (Wertung.ofBool (vorhanden && speziell && unabhaengig && anonym)) verhaeltnismaessig)

/-- **§ 365t Abs 3 Satz 2:** Die Meldestelle löscht Daten, sobald sie nicht mehr gebraucht werden, längstens nach fünf Jahren. Am fünften Jahrestag läuft die Frist noch.
    * @key 10007517/p365t/abs3/satz2 -/
def datenZuLoeschen (tag erfasst : Datum) (nochBenoetigt : Bool) : Option Bool :=
  seit fassung365t tag (!nochBenoetigt || Datum.lt (Datum.plusJahre erfasst 5) tag)

/-! ## § 365u: Durchführung der Transaktion -/

/-- Darf das Geschäft ausgeführt werden? -/
inductive Durchfuehrung where
  /-- Die Meldung ist erledigt und die Anweisungen sind befolgt. -/
  | erlaubt
  /-- Erst nach Meldung und Befolgung der Anweisungen. -/
  | nochVerboten
  /-- Ausnahme: ausführen und die Meldestelle umgehend danach unterrichten. -/
  | mitNachtraeglicherUnterrichtung
  /-- Weder Wissen noch Vermutung: die Stelle gilt nicht. -/
  | nichtNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- Die Lage eines Geschäfts. -/
structure Geschaeft where
  /-- Der Gewerbetreibende weiß oder vermutet den Zusammenhang mit Geldwäsche oder Terrorismusfinanzierung. -/
  weissOderVermutet : Bool
  meldungAbgeschlossen : Bool
  anweisungenBefolgt : Bool
  /-- Ein Verzicht auf die Ausführung ist nicht möglich. -/
  verzichtNichtMoeglich : Bool
  /-- Die Unterlassung oder Verzögerung könnte die Verfolgung der Begünstigten behindern. -/
  behindertVerfolgung : Wertung

/-- **§ 365u Abs 1 und 2:** Ausführung erst nach Meldung und Anweisungen; ist ein Verzicht unmöglich oder behinderte er die Verfolgung, wird nachträglich unterrichtet.
    * @key 10007517/p365u/abs1
    * @key 10007517/p365u/abs2 -/
def durchfuehrung (tag : Datum) (g : Geschaeft) : Option Durchfuehrung :=
  seit fassung365t tag
    (if !g.weissOderVermutet then .nichtNachDieserStelle
     else if g.meldungAbgeschlossen && g.anweisungenBefolgt then .erlaubt
     else
       match Wertung.oder (Wertung.ofBool g.verzichtNichtMoeglich) g.behindertVerfolgung with
       | .ja => .mitNachtraeglicherUnterrichtung
       | .nein => .nochVerboten
       | .offen => .offen)

/-- Was die Meldestelle anordnen darf (§ 365u Abs 3 Satz 1). -/
inductive Anordnung where
  | unterbleiben
  | vorlaeufigAufschieben
  /-- Geldausgänge des Kunden nur mit Zustimmung der Meldestelle. -/
  | geldausgangNurMitZustimmung
  deriving DecidableEq, Repr

/-- **§ 365u Abs 3 Satz 1:** Unterbleiben und Aufschub setzen eine nach § 365t Abs 1 meldepflichtige Transaktion voraus; beim Geldausgang nennt der Satz keine eigene Bedingung.
    * @key 10007517/p365u/abs3/satz1 -/
def anordnungErmaechtigt (tag : Datum) (a : Anordnung) (meldepflichtig : Bool) : Option Wertung :=
  seit fassung365t tag
    (match a with
     | .geldausgangNurMitZustimmung => if meldepflichtig then .ja else .offen
     | _ => if meldepflichtig then .ja else .nein)

/-- Wer von der Anordnung zu verständigen ist. -/
inductive Adressat where
  | staatsanwaltschaft | kunde | gewerbetreibender
  deriving DecidableEq, Repr

/-- **§ 365u Abs 3 Satz 2 bis 4:** Die Staatsanwaltschaft wird ohne unnötigen Aufschub verständigt, der Kunde ebenfalls; wird er später verständigt, ist der Gewerbetreibende über den Aufschub zu informieren.
    * @key 10007517/p365u/abs3/satz2
    * @key 10007517/p365u/abs3/satz4 -/
def zuVerstaendigen (tag : Datum) (a : Adressat) (kundeAufgeschoben : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag
    (match a with
     | .staatsanwaltschaft => .gilt true
     | .kunde => .gilt (!kundeAufgeschoben)
     | .gewerbetreibender => if kundeAufgeschoben then .gilt true else .nichtGeregelt)

/-- Ein Tag, an dem nicht gearbeitet wird: Sonntag oder gesetzlicher Feiertag, je nach Lesart auch der Samstag. -/
def keinWerktag (k : Fristkalender) (samstagFrei : Bool) (t : Tag) : Bool :=
  wtNr t == 6 || anerkannterFeiertag k t || (samstagFrei && wtNr t == 5)

/-- Der `n`-te Werktag nach dem Tag `t`; `schritte` begrenzt die Suche. -/
def nterWerktag (k : Fristkalender) (samstagFrei : Bool) : Nat → Nat → Tag → Tag
  | 0, _, t => t
  | _ + 1, 0, t => t
  | schritte + 1, n + 1, t =>
    if keinWerktag k samstagFrei (t + 1) then nterWerktag k samstagFrei schritte (n + 1) (t + 1)
    else nterWerktag k samstagFrei schritte n (t + 1)

/-- Der letzte Tag, bis zu dem die Verständigung des Kunden aufgeschoben werden darf: fünf Werktage nach der Anordnung, mit und ohne Samstag als Werktag.
    * @key 10007517/p365u/abs3/satz3 -/
def verstaendigungEnde (k : Fristkalender) (anordnung : Tag) : Ende :=
  Ende.aus (nterWerktag k false 40 5 anordnung) (nterWerktag k true 40 5 anordnung)

/-- **§ 365u Abs 3 Satz 3:** Darf der Kunde am Tag `verstaendigtAm` noch erstmals verständigt werden? Ein Aufschub nur, wenn die Verständigung sonst die Verfolgung behindern könnte.
    Vor dem Beginn der gelesenen Fassung keine Antwort.
    * @key 10007517/p365u/abs3/satz3 -/
def aufschubZulaessig (tag : Datum) (k : Fristkalender) (anordnung verstaendigtAm : Tag) (behindertVerfolgung : Wertung) : Option Wertung :=
  seit fassung365t tag
    (if verstaendigtAm ≤ anordnung then .ja
     else Wertung.und behindertVerfolgung ((verstaendigungEnde k anordnung).rechtzeitig verstaendigtAm))

/-- **§ 365u Abs 3 Satz 5:** Die Verständigung muss auf das Beschwerderecht beim Verwaltungsgericht hinweisen; das Recht hat der Kunde oder ein sonst Betroffener.
    * @key 10007517/p365u/abs3/satz5 -/
def beschwerdeHinweisNoetig (tag : Datum) (empfaengerIstKundeOderBetroffener : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if empfaengerIstKundeOderBetroffener then .gilt true else .nichtGeregelt)

/-- **§ 365u Abs 4 Satz 1:** Aufheben, sobald die Voraussetzungen wegfallen oder die Staatsanwaltschaft erklärt, dass keine Beschlagnahme in Frage kommt.
    * @key 10007517/p365u/abs4/satz1 -/
def aufzuheben (tag : Datum) (voraussetzungenWeggefallen staKeineBeschlagnahme : Bool) : Option Bool :=
  seit fassung365t tag (voraussetzungenWeggefallen || staKeineBeschlagnahme)

/-- **§ 365u Abs 4 Satz 2:** Außer Kraft nach sechs Monaten seit der Erlassung oder mit der rechtskräftigen Gerichtsentscheidung über die Beschlagnahme. Die sechs Monate rechnet
    `FMGwG.Meldung.anordnungWirksam`.
    * @key 10007517/p365u/abs4/satz2
    * @key 10007517/p365u/abs4/z1
    * @key 10007517/p365u/abs4/z2 -/
def anordnungAusserKraft (erlassen heute : Datum) (gerichtRechtskraeftig : Bool) : Option Bool :=
  seit fassung365t erlassen (!FMGwG.Meldung.anordnungWirksam erlassen heute || gerichtRechtskraeftig)

/-! ## § 365u Abs 5 und 6: Schutz der meldenden Personen -/

/-- Die Haftungsfreistellung für die Weitergabe. -/
inductive Haftung where
  | keineHaftungKeinVerstoss
  | nichtNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- **§ 365u Abs 5:** Weitergabe in gutem Glauben ist keine Verletzung eines Informationsverbots und löst keine Haftung aus. Ob die Person die Tat genau kannte und ob sie
    wirklich begangen wurde, ist unerheblich (`gutglaeubig_ohne_tat`).
    * @key 10007517/p365u/abs5 -/
def haftungGutglaeubig (tag : Datum) (informationenNach365t : Bool) (guterGlaube : Wertung) (tatGenauBekannt tatBegangen : Bool) : Option Haftung :=
  seit fassung365t tag
    (if !informationenNach365t then .nichtNachDieserStelle
     else match guterGlaube, (tatGenauBekannt, tatBegangen) with
       | .ja, _ => .keineHaftungKeinVerstoss
       | .nein, _ => .nichtNachDieserStelle
       | .offen, _ => .offen)

/-- Der Weg der Verdachtsmeldung einer Einzelperson. -/
inductive Meldeweg where
  | intern | meldestelle | anderer
  deriving DecidableEq, Repr

/-- **§ 365u Abs 6 Satz 1:** Schutz vor Bedrohung, Vergeltung und Nachteilen für die, die intern oder der Meldestelle melden.
    * @key 10007517/p365u/abs6/satz1 -/
def schutzpflicht (tag : Datum) (w : Meldeweg) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (match w with | .anderer => .nichtGeregelt | _ => .gilt true)

/-- **§ 365u Abs 6 Z 1:** Darf die Person wegen der Meldung (Entgelt, Aufstieg, Ausbildung, Versetzung, Beendigung) benachteiligt werden?
    * @key 10007517/p365u/abs6/satz2
    * @key 10007517/p365u/abs6/z1 -/
def benachteiligungVerboten (tag : Datum) (wegenDerMeldung : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if wegenDerMeldung then .gilt true else .nichtGeregelt)

/-- **§ 365u Abs 6 Z 2:** Strafrechtlich nicht verantwortlich wegen der Meldung, außer sie ist vorsätzlich unwahr.
    * @key 10007517/p365u/abs6/z2 -/
def strafrechtlichGeschuetzt (tag : Datum) (vorsaetzlichUnwahr : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if vorsaetzlichUnwahr then .nichtGeregelt else .gilt true)

/-- Ein Schadenersatzanspruch von Arbeitgeber oder Dritten. -/
inductive Schadenersatz where
  | ausgeschlossen
  /-- Die Schranke ist erfüllt; ob der Anspruch besteht, richtet sich nach allgemeinem Recht. -/
  | nichtAusgeschlossen
  deriving DecidableEq, Repr

/-- **§ 365u Abs 6 Schlussteil Satz 1:** Nur bei offenbar unrichtiger Meldung mit Schädigungsvorsatz.
    * @key 10007517/p365u/abs6/s1/satz1 -/
def schadenersatz (tag : Datum) (offenbarUnrichtig schaedigungsvorsatz : Bool) : Option Schadenersatz :=
  seit fassung365t tag (if offenbarUnrichtig && schaedigungsvorsatz then .nichtAusgeschlossen else .ausgeschlossen)

/-- **§ 365u Abs 6 Schlussteil Satz 2 und 3:** Die Berechtigung zur Meldung darf nicht vertraglich eingeschränkt werden; eine solche Vereinbarung ist unwirksam.
    * @key 10007517/p365u/abs6/s1/satz2
    * @key 10007517/p365u/abs6/s1/satz3 -/
def vereinbarungUnwirksam (tag : Datum) (schraenktMeldungEin : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if schraenktMeldungEin then .gilt true else .nichtGeregelt)

/-- **§ 365u Abs 6 Schlussteil Satz 4:** Sichere Beschwerde bei der Behörde, wenn jemand wegen einer Meldung intern oder nach § 365t Nachteile erleidet.
    * @key 10007517/p365u/abs6/s1/satz4 -/
def beschwerdeMoeglich (tag : Datum) (nachteilErlitten : Bool) (w : Meldeweg) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if nachteilErlitten && w != .anderer then .gilt true else .nichtGeregelt)

/-- Was anonym nicht sein darf. -/
inductive Anonymes where
  | geschaeftsbeziehung | konto
  deriving DecidableEq, Repr

/-- **§ 365u Abs 7:** Keine anonymen Geschäftsbeziehungen; Versicherungsvermittler auch keine anonymen Konten.
    * @key 10007517/p365u/abs7/satz1
    * @key 10007517/p365u/abs7/satz2 -/
def anonymVerboten (tag : Datum) (a : Anonymes) (versicherungsvermittler : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag
    (match a with
     | .geschaeftsbeziehung => .gilt true
     | .konto => if versicherungsvermittler then .gilt true else .nichtGeregelt)

/-! ## § 365v: die Behörde -/

/-- **§ 365v Abs 1 Satz 1:** Die Behörde unterrichtet umgehend, wenn sie Tatsachen aufdeckt, die mit Geldwäsche oder Terrorismusfinanzierung zusammenhängen könnten.
    * @key 10007517/p365v/abs1/satz1 -/
def behoerdeUnterrichtet (tag : Datum) (tatsachenAufgedeckt : Bool) (koenntenZusammenhaengen : Wertung) : Option Wertung :=
  seit fassung365t tag (Wertung.und (Wertung.ofBool tatsachenAufgedeckt) koenntenZusammenhaengen)

/-- **§ 365v Abs 2 Satz 1:** Auskunftsersuchen der Behörde zu Geldwäsche, Vortaten oder Terrorismusfinanzierung sind zulässig.
    * @key 10007517/p365v/abs2/satz1 -/
def auskunftsersuchenErlaubt (tag : Datum) (belangGeldwaescheVortatTerror : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if belangGeldwaescheVortatTerror then .gilt true else .nichtGeregelt)

/-- **§ 365v Abs 2 Satz 2:** Rückmeldung über die Verwendung der Informationen und die Ergebnisse.
    * @key 10007517/p365v/abs2/satz2 -/
def rueckmeldungPflicht (tag : Datum) (informationenBereitgestellt : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung365t tag (if informationenBereitgestellt then .gilt true else .nichtGeregelt)

/-! ## § 365w: Verbot der Informationsweitergabe -/

/-- An wen etwas weitergegeben wird. -/
inductive Empfaenger where
  | kunde
  | dritter
  | behoerde
  /-- Weitergabe zu Strafverfolgungszwecken. -/
  | strafverfolgung
  /-- Kreditinstitut oder Versicherungsvermittler derselben Unternehmensgruppe. -/
  | gruppenunternehmen
  /-- Zweigstelle oder Tochter in einem Drittland. -/
  | drittlandEinheit (haeltGruppenStrategien strategienErfuellenRl : Bool)
  /-- Ein weiterer Versicherungsvermittler (§ 365m1 Abs 2 Z 4). -/
  | vermittler (selberKundeUndTransaktion mitgliedstaatOderGleichwertig selbeBerufskategorie gleichwertigeGeheimhaltung : Bool)
  deriving DecidableEq, Repr

/-- Wer weitergeben will. -/
inductive Geber where
  | versicherungsvermittler
  | andererGewerbetreibender
  | behoerde
  deriving DecidableEq, Repr

/-- Ob die Weitergabe verboten ist. -/
inductive Weitergabe where
  | verboten
  | erlaubt
  | offen
  deriving DecidableEq, Repr

/-- **§ 365w Abs 1 bis 3:** Darf über eine Übermittlung oder Analyse informiert werden? Die Gruppen- und Vermittlerausnahmen gelten für Versicherungsvermittler; für die
    Behörde (§ 365v Abs 1 Satz 2) bleiben sie offen. Personal und Angestellte sind gleich zu verpflichten.
    * @key 10007517/p365w/abs1/satz1
    * @key 10007517/p365w/abs1/satz2
    * @key 10007517/p365w/abs1/satz3
    * @key 10007517/p365w/abs2/satz1
    * @key 10007517/p365w/abs2/satz2
    * @key 10007517/p365w/abs3/satz1
    * @key 10007517/p365w/abs3/satz2
    * @key 10007517/p365v/abs1/satz2 -/
def weitergabe (tag : Datum) (geber : Geber) (e : Empfaenger) : Option Weitergabe :=
  seit fassung365t tag
    (match e, geber with
     | .behoerde, _ => .erlaubt
     | .strafverfolgung, _ => .erlaubt
     | .kunde, _ => .verboten
     | .dritter, _ => .verboten
     | .gruppenunternehmen, .versicherungsvermittler => .erlaubt
     | .drittlandEinheit s r, .versicherungsvermittler => if s && r then .erlaubt else .verboten
     | .vermittler k m b g, .versicherungsvermittler => if k && m && b && g then .erlaubt else .verboten
     | _, .behoerde => .offen
     | _, _ => .verboten)

/-- Was der Gewerbetreibende mit den Sorgfaltspflichten tut. -/
inductive Aussetzen where
  | aussetzenUndMelden
  | nichtNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- **§ 365w Abs 1 Satz 4:** Könnte die Sorgfaltsprüfung die Verfolgung behindern, wird sie ausgesetzt und sofort gemeldet. Vorausgesetzt ist ein Anlass wie in § 365t Abs 1.
    * @key 10007517/p365w/abs1/satz4 -/
def sorgfaltAussetzen (tag : Datum) (w : Wissen) (vernuenftigBehindern : Wertung) : Option Aussetzen :=
  seit fassung365t tag
    (match Wertung.und (wissenAusreichend w) vernuenftigBehindern with
     | .ja => .aussetzenUndMelden
     | .nein => .nichtNachDieserStelle
     | .offen => .offen)

/-! ## Sätze -/

/-- Muster: ein Verdacht ohne Kenntnis. -/
def musterVerdacht : Wissen := ⟨false, true, .nein⟩
/-- Muster: weder Kenntnis noch Verdacht, Grund offen. -/
def musterOffen : Wissen := ⟨false, false, .offen⟩
/-- Muster: nichts. -/
def musterNichts : Wissen := ⟨false, false, .nein⟩
/-- Muster: Kenntnis. -/
def musterKenntnis : Wissen := ⟨true, false, .nein⟩

theorem verdacht_reicht :
    meldepflicht ⟨2026, 12, 25⟩ musterVerdacht .vermoegenAusVortat = some .meldepflichtig ∧
    meldepflicht ⟨2026, 12, 25⟩ musterKenntnis .organisationOderTerror = some .meldepflichtig ∧
    meldepflicht ⟨2026, 12, 25⟩ ⟨false, false, .ja⟩ .vermoegenAusVortat = some .meldepflichtig ∧
    meldepflicht ⟨2026, 12, 25⟩ musterNichts .vermoegenAusVortat = some .nichtNachDieserStelle ∧
    meldepflicht ⟨2026, 12, 25⟩ musterOffen .vermoegenAusVortat = some .offen ∧
    meldepflicht ⟨2026, 12, 25⟩ musterKenntnis .anderes = some .nichtNachDieserStelle := by decide

theorem auch_versuch_meldepflichtig :
    meldepflicht ⟨2020, 7, 22⟩ musterVerdacht (.transaktionAusVortat .versucht) = some .meldepflichtig ∧
    meldepflicht ⟨2020, 7, 21⟩ musterVerdacht (.transaktionAusVortat .versucht) = none := by decide

theorem weitere_pflichten :
    trifft ⟨2026, 12, 25⟩ .auskunftGeben ⟨true, false, false⟩ = some (.gilt true) ∧
    trifft ⟨2026, 12, 25⟩ .auskunftGeben ⟨false, true, true⟩ = some .nichtGeregelt ∧
    trifft ⟨2026, 12, 25⟩ .weiterleiten ⟨false, true, false⟩ = some (.gilt true) ∧
    trifft ⟨2026, 12, 25⟩ .weiterleiten ⟨true, false, true⟩ = some .nichtGeregelt ∧
    trifft ⟨2026, 12, 25⟩ .personalVerpflichten ⟨false, false, true⟩ = some (.gilt true) ∧
    trifft ⟨2026, 12, 25⟩ .personalVerpflichten ⟨true, true, false⟩ = some .nichtGeregelt ∧
    trifft ⟨2020, 7, 21⟩ .personalVerpflichten ⟨true, true, true⟩ = none := by decide

theorem kanal_alle_merkmale :
    meldekanalGenuegt ⟨2026, 12, 25⟩ true true true true .ja = some .ja ∧
    meldekanalGenuegt ⟨2026, 12, 25⟩ false true true true .ja = some .nein ∧
    meldekanalGenuegt ⟨2026, 12, 25⟩ true false true true .ja = some .nein ∧
    meldekanalGenuegt ⟨2026, 12, 25⟩ true true false true .ja = some .nein ∧
    meldekanalGenuegt ⟨2026, 12, 25⟩ true true true false .ja = some .nein ∧
    meldekanalGenuegt ⟨2026, 12, 25⟩ true true true true .offen = some .offen := by decide

theorem loeschen_nach_fuenf_jahren :
    datenZuLoeschen ⟨2027, 3, 1⟩ ⟨2022, 3, 1⟩ true = some false ∧
    datenZuLoeschen ⟨2027, 3, 2⟩ ⟨2022, 3, 1⟩ true = some true ∧
    datenZuLoeschen ⟨2026, 12, 25⟩ ⟨2025, 1, 1⟩ false = some true := by decide +kernel

theorem durchfuehrung_erst_nach_meldung :
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, true, true, false, .nein⟩ = some .erlaubt ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, false, true, false, .nein⟩ = some .nochVerboten ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, true, false, false, .nein⟩ = some .nochVerboten ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, false, false, true, .nein⟩ = some .mitNachtraeglicherUnterrichtung ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, false, false, false, .ja⟩ = some .mitNachtraeglicherUnterrichtung ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨true, false, false, false, .offen⟩ = some .offen ∧
    durchfuehrung ⟨2026, 12, 25⟩ ⟨false, false, false, false, .nein⟩ = some .nichtNachDieserStelle := by decide

theorem anordnung_nur_bei_meldepflicht :
    anordnungErmaechtigt ⟨2026, 12, 25⟩ .unterbleiben true = some .ja ∧
    anordnungErmaechtigt ⟨2026, 12, 25⟩ .vorlaeufigAufschieben false = some .nein ∧
    anordnungErmaechtigt ⟨2026, 12, 25⟩ .unterbleiben false = some .nein ∧
    anordnungErmaechtigt ⟨2026, 12, 25⟩ .geldausgangNurMitZustimmung false = some .offen ∧
    anordnungErmaechtigt ⟨2026, 12, 25⟩ .geldausgangNurMitZustimmung true = some .ja := by decide

theorem verstaendigte :
    zuVerstaendigen ⟨2026, 12, 25⟩ .staatsanwaltschaft true = some (.gilt true) ∧
    zuVerstaendigen ⟨2026, 12, 25⟩ .kunde false = some (.gilt true) ∧
    zuVerstaendigen ⟨2026, 12, 25⟩ .kunde true = some (.gilt false) ∧
    zuVerstaendigen ⟨2026, 12, 25⟩ .gewerbetreibender true = some (.gilt true) ∧
    zuVerstaendigen ⟨2026, 12, 25⟩ .gewerbetreibender false = some .nichtGeregelt := by decide

/-- Anordnung am Montag, 7. Juni 2027: ohne Samstag als Werktag endet der Aufschub am Montag, 14. Juni, mit Samstag am Samstag, 12. Juni. -/
theorem fuenf_werktage_beide_lesarten :
    verstaendigungEnde (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) =
      .offen (Datum.toTag ⟨2027, 6, 12⟩) (Datum.toTag ⟨2027, 6, 14⟩) ∧
    aufschubZulaessig ⟨2027, 6, 7⟩ (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) (Datum.toTag ⟨2027, 6, 14⟩) .ja = some .offen ∧
    aufschubZulaessig ⟨2027, 6, 7⟩ (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) (Datum.toTag ⟨2027, 6, 12⟩) .ja = some .ja ∧
    aufschubZulaessig ⟨2027, 6, 7⟩ (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) (Datum.toTag ⟨2027, 6, 15⟩) .ja = some .nein ∧
    aufschubZulaessig ⟨2027, 6, 7⟩ (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) (Datum.toTag ⟨2027, 6, 8⟩) .nein = some .nein ∧
    aufschubZulaessig ⟨2027, 6, 7⟩ (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 7⟩) (Datum.toTag ⟨2027, 6, 7⟩) .nein = some .ja := by decide +kernel

theorem hinweis_und_aufhebung :
    beschwerdeHinweisNoetig ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    beschwerdeHinweisNoetig ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    aufzuheben ⟨2026, 12, 25⟩ false false = some false ∧
    aufzuheben ⟨2026, 12, 25⟩ true false = some true ∧
    aufzuheben ⟨2026, 12, 25⟩ false true = some true := by decide

theorem anordnung_sechs_monate :
    anordnungAusserKraft ⟨2026, 8, 25⟩ ⟨2027, 2, 25⟩ false = some false ∧
    anordnungAusserKraft ⟨2026, 8, 25⟩ ⟨2027, 2, 26⟩ false = some true ∧
    anordnungAusserKraft ⟨2026, 8, 25⟩ ⟨2026, 9, 1⟩ true = some true := by decide +kernel

theorem gutglaeubig_ohne_tat :
    haftungGutglaeubig ⟨2026, 12, 25⟩ true .ja false false = some .keineHaftungKeinVerstoss ∧
    haftungGutglaeubig ⟨2026, 12, 25⟩ true .ja true true = some .keineHaftungKeinVerstoss ∧
    haftungGutglaeubig ⟨2026, 12, 25⟩ true .nein true true = some .nichtNachDieserStelle ∧
    haftungGutglaeubig ⟨2026, 12, 25⟩ true .offen true true = some .offen ∧
    haftungGutglaeubig ⟨2026, 12, 25⟩ false .ja true true = some .nichtNachDieserStelle := by decide

theorem schutz_und_nachteile :
    schutzpflicht ⟨2026, 12, 25⟩ .intern = some (.gilt true) ∧
    schutzpflicht ⟨2026, 12, 25⟩ .meldestelle = some (.gilt true) ∧
    schutzpflicht ⟨2026, 12, 25⟩ .anderer = some .nichtGeregelt ∧
    benachteiligungVerboten ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    benachteiligungVerboten ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    strafrechtlichGeschuetzt ⟨2026, 12, 25⟩ false = some (.gilt true) ∧
    strafrechtlichGeschuetzt ⟨2026, 12, 25⟩ true = some .nichtGeregelt ∧
    beschwerdeMoeglich ⟨2026, 12, 25⟩ true .intern = some (.gilt true) ∧
    beschwerdeMoeglich ⟨2026, 12, 25⟩ true .anderer = some .nichtGeregelt ∧
    beschwerdeMoeglich ⟨2026, 12, 25⟩ false .meldestelle = some .nichtGeregelt := by decide

theorem schadenersatz_nur_beides :
    schadenersatz ⟨2026, 12, 25⟩ true true = some .nichtAusgeschlossen ∧
    schadenersatz ⟨2026, 12, 25⟩ true false = some .ausgeschlossen ∧
    schadenersatz ⟨2026, 12, 25⟩ false true = some .ausgeschlossen ∧
    vereinbarungUnwirksam ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    vereinbarungUnwirksam ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

theorem anonym :
    anonymVerboten ⟨2026, 12, 25⟩ .geschaeftsbeziehung false = some (.gilt true) ∧
    anonymVerboten ⟨2026, 12, 25⟩ .konto true = some (.gilt true) ∧
    anonymVerboten ⟨2026, 12, 25⟩ .konto false = some .nichtGeregelt := by decide

theorem behoerde_meldet :
    behoerdeUnterrichtet ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    behoerdeUnterrichtet ⟨2026, 12, 25⟩ true .offen = some .offen ∧
    behoerdeUnterrichtet ⟨2026, 12, 25⟩ false .ja = some .nein ∧
    auskunftsersuchenErlaubt ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    auskunftsersuchenErlaubt ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    rueckmeldungPflicht ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    rueckmeldungPflicht ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

theorem kunde_erfaehrt_nichts :
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .kunde = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler .dritter = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .behoerde = some .erlaubt ∧
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .strafverfolgung = some .erlaubt ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler .gruppenunternehmen = some .erlaubt ∧
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .gruppenunternehmen = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .behoerde .gruppenunternehmen = some .offen ∧
    weitergabe ⟨2026, 12, 25⟩ .behoerde .kunde = some .verboten := by decide

theorem ausnahmen_kumulativ :
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.drittlandEinheit true true) = some .erlaubt ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.drittlandEinheit false true) = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.drittlandEinheit true false) = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.vermittler true true true true) = some .erlaubt ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.vermittler false true true true) = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.vermittler true false true true) = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.vermittler true true false true) = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .versicherungsvermittler (.vermittler true true true false) = some .verboten := by decide

theorem aussetzen_der_pruefung :
    sorgfaltAussetzen ⟨2026, 12, 25⟩ musterVerdacht .ja = some .aussetzenUndMelden ∧
    sorgfaltAussetzen ⟨2026, 12, 25⟩ musterVerdacht .nein = some .nichtNachDieserStelle ∧
    sorgfaltAussetzen ⟨2026, 12, 25⟩ musterNichts .ja = some .nichtNachDieserStelle ∧
    sorgfaltAussetzen ⟨2026, 12, 25⟩ musterVerdacht .offen = some .offen := by decide

/-- Anordnung am Freitag, 11. Juni 2027: mit Samstag als Werktag endet der Aufschub am Donnerstag, 17. Juni, ohne am Freitag, 18. Juni. -/
theorem fuenf_werktage_ab_freitag :
    verstaendigungEnde (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 11⟩) =
      .offen (Datum.toTag ⟨2027, 6, 17⟩) (Datum.toTag ⟨2027, 6, 18⟩) := by decide +kernel

/-- Anordnung am Dienstag, 8. Juni 2027 (Samstag nach drei Werktagen) und am Montag, 3. Mai 2027 (Christi Himmelfahrt in der Woche). -/
theorem fuenf_werktage_mit_samstag_und_feiertag :
    verstaendigungEnde (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 6, 8⟩) =
      .offen (Datum.toTag ⟨2027, 6, 14⟩) (Datum.toTag ⟨2027, 6, 15⟩) ∧
    verstaendigungEnde (Grundlagen.Fristende.argKalender .offen) (Datum.toTag ⟨2027, 5, 3⟩) =
      .offen (Datum.toTag ⟨2027, 5, 10⟩) (Datum.toTag ⟨2027, 5, 11⟩) := by decide +kernel

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_365t :
    (meldepflicht ⟨2020, 7, 21⟩ musterNichts .anderes).isNone = true ∧
    (meldepflicht ⟨2020, 7, 22⟩ musterNichts .anderes).isSome = true ∧
    (trifft ⟨2020, 7, 21⟩ .weiterleiten ⟨true, true, true⟩).isNone = true ∧
    (trifft ⟨2020, 7, 22⟩ .weiterleiten ⟨true, true, true⟩).isSome = true ∧
    (meldekanalGenuegt ⟨2020, 7, 21⟩ true true true true .ja).isNone = true ∧
    (meldekanalGenuegt ⟨2020, 7, 22⟩ true true true true .ja).isSome = true ∧
    (datenZuLoeschen ⟨2020, 7, 21⟩ ⟨2020, 1, 1⟩ false).isNone = true ∧
    (datenZuLoeschen ⟨2020, 7, 22⟩ ⟨2020, 1, 1⟩ false).isSome = true ∧
    (durchfuehrung ⟨2020, 7, 21⟩ ⟨false, false, false, false, .nein⟩).isNone = true ∧
    (durchfuehrung ⟨2020, 7, 22⟩ ⟨false, false, false, false, .nein⟩).isSome = true ∧
    (anordnungErmaechtigt ⟨2020, 7, 21⟩ .unterbleiben true).isNone = true ∧
    (anordnungErmaechtigt ⟨2020, 7, 22⟩ .unterbleiben true).isSome = true ∧
    (zuVerstaendigen ⟨2020, 7, 21⟩ .kunde false).isNone = true ∧
    (zuVerstaendigen ⟨2020, 7, 22⟩ .kunde false).isSome = true ∧
    (beschwerdeHinweisNoetig ⟨2020, 7, 21⟩ true).isNone = true ∧
    (beschwerdeHinweisNoetig ⟨2020, 7, 22⟩ true).isSome = true ∧
    (aufzuheben ⟨2020, 7, 21⟩ true true).isNone = true ∧
    (aufzuheben ⟨2020, 7, 22⟩ true true).isSome = true ∧
    (haftungGutglaeubig ⟨2020, 7, 21⟩ true .ja true true).isNone = true ∧
    (haftungGutglaeubig ⟨2020, 7, 22⟩ true .ja true true).isSome = true ∧
    (schutzpflicht ⟨2020, 7, 21⟩ .intern).isNone = true ∧
    (schutzpflicht ⟨2020, 7, 22⟩ .intern).isSome = true ∧
    (benachteiligungVerboten ⟨2020, 7, 21⟩ true).isNone = true ∧
    (benachteiligungVerboten ⟨2020, 7, 22⟩ true).isSome = true ∧
    (strafrechtlichGeschuetzt ⟨2020, 7, 21⟩ false).isNone = true ∧
    (strafrechtlichGeschuetzt ⟨2020, 7, 22⟩ false).isSome = true ∧
    (schadenersatz ⟨2020, 7, 21⟩ true true).isNone = true ∧
    (schadenersatz ⟨2020, 7, 22⟩ true true).isSome = true ∧
    (vereinbarungUnwirksam ⟨2020, 7, 21⟩ true).isNone = true ∧
    (vereinbarungUnwirksam ⟨2020, 7, 22⟩ true).isSome = true ∧
    (beschwerdeMoeglich ⟨2020, 7, 21⟩ true .intern).isNone = true ∧
    (beschwerdeMoeglich ⟨2020, 7, 22⟩ true .intern).isSome = true ∧
    (anonymVerboten ⟨2020, 7, 21⟩ .konto true).isNone = true ∧
    (anonymVerboten ⟨2020, 7, 22⟩ .konto true).isSome = true ∧
    (behoerdeUnterrichtet ⟨2020, 7, 21⟩ true .ja).isNone = true ∧
    (behoerdeUnterrichtet ⟨2020, 7, 22⟩ true .ja).isSome = true ∧
    (auskunftsersuchenErlaubt ⟨2020, 7, 21⟩ true).isNone = true ∧
    (auskunftsersuchenErlaubt ⟨2020, 7, 22⟩ true).isSome = true ∧
    (rueckmeldungPflicht ⟨2020, 7, 21⟩ true).isNone = true ∧
    (rueckmeldungPflicht ⟨2020, 7, 22⟩ true).isSome = true ∧
    (weitergabe ⟨2020, 7, 21⟩ .behoerde .kunde).isNone = true ∧
    (weitergabe ⟨2020, 7, 22⟩ .behoerde .kunde).isSome = true ∧
    (sorgfaltAussetzen ⟨2020, 7, 21⟩ musterNichts .ja).isNone = true ∧
    (sorgfaltAussetzen ⟨2020, 7, 22⟩ musterNichts .ja).isSome = true ∧
    (anordnungAusserKraft ⟨2020, 7, 21⟩ ⟨2020, 7, 21⟩ false).isNone = true ∧
    (anordnungAusserKraft ⟨2020, 7, 22⟩ ⟨2020, 7, 22⟩ false).isSome = true ∧
    (aufschubZulaessig ⟨2020, 7, 21⟩ (Grundlagen.Fristende.argKalender .offen) 10 10 .ja).isNone = true ∧
    (aufschubZulaessig ⟨2020, 7, 22⟩ (Grundlagen.Fristende.argKalender .offen) 10 10 .ja).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Verdachtsmeldung365t
