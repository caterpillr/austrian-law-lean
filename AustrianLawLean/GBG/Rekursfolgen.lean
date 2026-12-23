import AustrianLawLean.AussStrG.Revisionsrekurs
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.GBG.Grundbuchsbeschluss
import AustrianLawLean.GBG.Rekursverfahren
import AustrianLawLean.GBG.Uebergangsartikel

/-!
# Wirkungen der Rekurse und Revisionsrekurse (GBG §§ 125 bis 129)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 125 (`NOR40047452`), § 126 (`NOR40047039`), § 128 (`NOR12035047`), § 129 (`NOR40047453`).

Zitate:
* **§ 125 GBG:**
  * § 125 Abs 1: „Ist der Rekurs gegen die Bewilligung einer Einverleibung oder Vormerkung gerichtet, so ist er im Grundbuch anzumerken und diese Anmerkung nach der Erledigung des Rekurses zu löschen, wenn ein Revisionsrekurs nach § 62 Abs. 3 AußStrG auch unter Bedachtnahme auf § 63 AußStrG unzulässig ist.“
  * § 125 Abs 2: „Diese Anmerkung sowie die Löschung haben von Amts wegen zu erfolgen.“
* **§ 126 GBG:**
  * § 126 Abs 1: „Für die Entscheidung des Rekursgerichts gilt § 59 AußStrG.“
  * § 126 Abs 2 Satz 1: „Der Beschluß des Rekursgerichts kann nach Maßgabe der §§ 62, 63 und 66 AußStrG angefochten werden, wobei die Bestimmungen der §§ 122 bis 125 - hinsichtlich des § 63 Abs. 2 AußStrG sinngemäß - zu beachten sind.“
  * § 126 Abs 2 Satz 2: „Ein Revisionsrekurs, der aus einem anderen Grund als wegen des Fehlens der Voraussetzungen nach § 62 Abs. 1 AußStrG unzulässig ist, ist vom Gericht erster Instanz, allenfalls vom Gericht zweiter Instanz zurückzuweisen; dies gilt auch für einen Antrag nach § 63 Abs. 1 AußStrG, mit dem ein ordentlicher Revisionsrekurs verbunden ist.“
  * § 126 Abs 2 Satz 3: „Eine Beantwortung des Revisionsrekurses ist nicht zulässig.“
  * § 126 Abs 3: „Der Erledigung des Rekurses sind, wenn der Beschluß, gegen den er gerichtet war, abgeändert oder aus wesentlich abweichenden Gründen bestätigt wird, die Entscheidungsgründe beizufügen.“
* **§ 128 GBG:**
  * § 128 Satz 1: „Ist einem der im § 99 angeführten Gesuche, das in erster Instanz abgewiesen worden ist, von der höheren Instanz stattgegeben worden, so ist diese Bewilligung im Grundbuch einzutragen.“
  * § 128 Satz 2: „Die Wirkung dieser Eintragung ist so zu beurteilen, als ob sie in dem Zeitpunkt der Überreichung des ersten Gesuches erfolgt wäre.“
* **§ 129 GBG:**
  * § 129 Abs 1: „Wird eine von der ersten Instanz bewilligte Löschung von der zweiten Instanz aufgehoben, so muß die gelöschte Einverleibung oder Vormerkung wiederhergestellt werden.“
  * § 129 Abs 2 Satz 1: „Wird aber ein anderes der im § 99 angeführten Gesuche, das in erster Instanz bewilligt worden ist, von der zweiten Instanz abgewiesen, so ist diese Verfügung im Grundbuch anzumerken, das eingetragene Recht aber nicht zu löschen, solange nicht entweder die Entscheidung des Obersten Gerichtshofs ergangen oder die Frist zur Ergreifung eines Revisionsrekurses gegen die Anordnung der zweiten Instanz oder zur Einbringung eines Antrags verbunden mit einem Revisionsrekurs (§ 63 AußStrG) verstrichen ist; dies gilt nicht, wenn der Revisionsrekurs nach § 62 Abs. 3 AußStrG auch unter Bedachtnahme auf § 63 AußStrG unzulässig ist.“
  * § 129 Abs 2 Satz 2: „Bestätigt die dritte Instanz den Beschluß der ersten Instanz, so ist die durch den Rekurs veranlaßte Anmerkung zu löschen.“
  * § 129 Abs 2 Satz 3: „Wird die abändernde Verfügung der zweiten Instanz von der dritten bestätigt oder in gehöriger Zeit kein Rekurs dagegen ergriffen, so ist das einverleibte oder vorgemerkte Recht zu löschen.“

Frühere Fassungen (am RIS gelesen): §§ 125, 126 und 129 verwiesen von 1998 bis 31. Dezember 2004 (`NOR12039845`, `NOR12039846`, `NOR12039847`) auf die §§ 14, 14a (und 13, 15)
AußStrG, von 1990 bis 1997 (`NOR12035044`, `NOR12035045`, `NOR12035048`) auf die §§ 14 und 15 AußStrG. Vor 1990 (`NOR12025640`, `NOR12025641`, `NOR12025644`) war die
Rekursanmerkung nur bei abweislicher Erledigung zu löschen, gegen die Abweisung des Rekurses gab es keinen weiteren, und § 129 Abs 2 kannte den Ausschluss beim
unzulässigen Revisionsrekurs nicht. §§ 128 und 129 Abs 1 lauten in den gelesenen Fassungen in der Sache gleich.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 125 ein Treffer, § 126 58 (zehn gelesen), § 128 drei, § 129 zwei. VwGH (Rechtssätze): § 128 fünf Treffer, §§ 125, 126, 129 keine; VfGH keine.

* § 126, OGH **RS0117829** (`ECLI:AT:OGH0002:2003:RS0117829`): Vermögensrechtlicher Entscheidungsgegenstand als Grundsatz (Eingabe `reinVermoegensrechtlich`). »Der Entscheidungsgegenstand in Grundbuchssachen ist grundsätzlich vermögensrechtlicher Natur. Es gilt daher die vom Wert des Entscheidungsgegenstandes abhängige Rechtsmittelbeschränkung des § 14 Abs 3 AußStrG iVm § 126 Abs 2 GBG. Hier: Anmerkung der Änderung des Firmenwortlauts des Berechtigten bei bücherlich eingetragenen Vorkaufsrechten.«
* § 126, OGH **RS0007030** (`ECLI:AT:OGH0002:1979:RS0007030`): Funktionelle Zuständigkeit, nur zitiert. »Dem Obersten Gerichtshof ist es verwehrt, nach Aufhebung des Zurückweisungsbeschlusses eine Sachentscheidung über den Rekurs gegen den erstgerichtlichen Beschluss zu setzen, weil dies gerade im Hinblick auf § 126 Abs 1 GBG gegen die zwingenden Vorschriften über die funktionelle Zuständigkeit verstieße.«
* § 126, OGH **RS0117692** (`ECLI:AT:OGH0002:2003:RS0117692`): Kurze Begründung nach § 126 Abs 3, nur zitiert. »In Anwendung der in § 126 Abs 3 GBG vorgesehenen Begründungserleichterung kann sich die Erledigung eines Revisionsrekurses in Grundbuchssachen auf kurze Zusatzbemerkungen beschränken, wenn der erkennende Senat die rechtliche Beurteilung des Rekursgerichtes teilt und im Revisionsrekurs keine stichhältigen Gegenargumente zu erkennen vermag.«
* § 126, OGH **RS0029353** (`ECLI:AT:OGH0002:1994:RS0029353`): Alle Abweisungsgründe, nur zitiert (§ 95 Abs 3). »In einem Grundbuchsbeschluss sind gemäß § 95 Abs 3 GBG alle Gründe anzugeben, die der Bewilligung entgegenstehen, weshalb eine erhebliche Rechtsfrage iSd § 14 Abs 1 AußStrG bei einem von mehreren Abweisungsgründen auch dann vorliegen kann, wenn das Gesuch wegen anderer Abweisungsgründe, bei denen keine erhebliche Rechtsfrage zu lösen ist, abgewiesen werden muss.«
* § 126, OGH **RS0046507** (`ECLI:AT:OGH0002:1994:RS0046507`): Bewertung bei Pfandrechten, nur zitiert. »Nicht die Höhe der zu löschenden Pfandrechte, sondern der Einheitswert der Liegenschaftsanteile ist für die Bewertung des Rekursgerichtes gemäß § 57 JN in Verbindung mit § 60 Abs 2 JN maßgebend, wenn dieser niedriger ist als die sichergestellten Forderungen.«
* § 126, OGH **RS0116902** (`ECLI:AT:OGH0002:2002:RS0116902`): Einseitiges Verfahren (keine Beantwortung). »Das Rechtsmittelverfahren in Grundbuchssachen ist einseitig.«
* § 125, OGH **RS0007027** (`ECLI:AT:OGH0002:1958:RS0007027`): Sonderfall (amtswegige Verbücherung nach § 29 LiegTeilG): dort vierzehntägige Frist; das Sonderverfahren ist nicht modelliert. »14-tägige Rekursfrist gem § 14 AußStrG nicht 30 - tägige Frist nach § 123 GBG 1955 -, wenn im Verfahren zur amtswegigen Verbücherung von Abhandlungsergebnissen (§ 29 LiegTeilG) die Beschlüsse der Untergerichte über die Löschung einer Rekursanmerkung (§ 125 GBG 1955) angefochten werden (ohne Begründung).«
* § 129, OGH **RS0127879** (`ECLI:AT:OGH0002:2012:RS0127879`): Wiederherstellung und amtswegige Löschung gegenstandsloser Anmerkungen, auch abhängige Folgeeintragungen (diese sind nicht modelliert). »Ordnet der Oberste Gerichtshof in seiner Entscheidung über einen Antrag auf Bewilligung einer Exekution bloß die Vormerkung des Eigentums und nicht ‑ entgegen dem Beschluss des Exekutionsgerichts ‑ die Eintragung des Vollrechts an, ist das Eigentumsrecht des bisher eingetragenen Eigentümers wieder herzustellen. Die Notwendigkeit dieser ‑ amtswegig vorzunehmenden ‑ Vollzugsmaßnahme folgt bereits aus § 129 Abs 2 GBG und erfasst auch abhängige Folgeeintragungen. Aus letztgenannter Bestimmung folgt auch die Notwendigkeit amtswegiger Löschung inzwischen gegenstandslos gewordenen Anmerkungen.«
* § 128, OGH **RS0121902** (`ECLI:AT:OGH0002:2007:RS0121902`): Rechtskraft der Abweisung des Vorgesuchs abwarten, nur zitiert. »Bei Abweisung eines Vorgesuchs, dessen Bewilligung Voraussetzung für eine Folgegesuch ist, welches auch nicht aus anderen Gründen abgewiesen werden muss, ist die Rechtskraft der abweislichen Vorentscheidung abzuwarten, bevor - gestützt auf diese Abweisung des Vorgesuchs - auch das Folgegesuch abweislich entschieden wird (in diesem Sinn bereits 5 Ob 216/03f).«
* § 128, OGH **RS0122018** (`ECLI:AT:OGH0002:2007:RS0122018`): Zeitpunkt des Ansuchens bei Vorfragen, nur zitiert. »Ist der Bestand des Eigentumsrechts in einem Grundbuchsverfahren zu einem Zeitpunkt Vorfrage, zu dem um die Verbücherung bereits angesucht, diese aber noch nicht bewilligt ist, ist in richtigem Verständnis des § 29 GBG auf den Zustand der begehrten Erledigung abzustellen. Der Erwerber hat bereits durch die Präsentation seines die Eintragung rechtfertigenden Gesuchs beim Buchgericht das Grundbuch für sich in Anspruch genommen, wobei die dabei zu setzende Plombe den Beginn des Eintragungsakts anzeigt. Mit der Erledigung eines später eingelangten Gesuchs auf Klagsanmerkung und Anmerkung des gesetzlichen Vorzugspfandrechts nach § 27 WEG 2002 muss zugewartet werden, bis der zuvor beantragte Eintragungsakt der bücherlichen Einverleibung des Eigentumsrechts abgeschlossen ist (vergleiche jüngst 5 Ob 291/06i). Ein Zuwarten ist - wie im Anlassfall - dann nicht mehr notwendig, wenn der Eigentumserwerb (des neuen Eigentümers) bereits rechtskräftig abgeschlossen ist. Aus dem Grundbuchsstand ergibt sich dann ein Hindernis gegen die begehrte Eintragung im Sinn des § 94 Abs 1 Z 1 GBG.«

Nicht übernommen: RS0112921, RS0112769, RS0006677, RS0042767, RS0119202, RS0004782 (Zurückweisungsfragen, Konkurs, Exekution).

* § 128, VwGH 97/07/0148 (`ECLI:AT:VWGH:1998:1997070148.X03`, und 2002/16/0206, `ECLI:AT:VWGH:2002:2002160206.X01`): Zur Wirkung der nachträglichen Bewilligung; nur zitiert.

## Spannungen

**Wortlautfragen und Rechtsprechung** (nicht als Spannung geführt):
* § 128 Satz 2 bezieht die Wirkung auf die Überreichung „des ersten Gesuches“. Die beiden Erkenntnisse des VwGH setzen dabei verschiedene Schwerpunkte (nur der Rang
  oder alle Wirkungen); gerechnet wird hier nur der Rang (`vorrang128`).
* § 129 Abs 2 Satz 1 Halbsatz 2 („dies gilt nicht“) kann auch die Anmerkung meinen; das bleibt `offen`.

## Befunde

* **Anmerkung nach der Erledigung (`rekursanmerkung125_beispiele`):** § 125 Abs 1 ordnet die Löschung der Rekursanmerkung nach der Erledigung an, wenn ein
  Revisionsrekurs nach § 62 Abs 3 AußStrG unzulässig ist; für die übrigen Fälle sagt er nichts (`offen`). Nach Bestätigung durch die dritte Instanz ist die Anmerkung
  nach § 129 Abs 2 Satz 2 zu löschen (`massnahme129`).
* **Revisionsrekursfrist wie Rekursfrist:** §§ 122 bis 125 sind auch für den Revisionsrekurs zu beachten (§ 126 Abs 2); seine Frist ist die des § 123 (30, 60 oder 90
  Tage), nicht die vierzehn Tage des AußStrG.

## Annahmen

* `revisionsrekursUnzulaessig62Abs3` nimmt beide Daten: Die §§ 62, 63 AußStrG gelten, wenn die Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt
  (§ 203 Abs 7 AußStrG; vorher offen). Die Schwelle von 30 000 Euro gilt, wenn die Entscheidung zweiter Instanz nach dem 30. Juni 2009 liegt, davor
  20 000 Euro (BGBl. I Nr. 52/2009, Art. 16 Abs 4).
* Übergang 2005 für die eigenen Änderungen des GBG: BGBl. I Nr. 112/2003, Art. XXXII § 1 (in Kraft am 1. Jänner 2005, keine eigene Regel für das GBG).
* Für die §§ 125 bis 129 entscheidet der Tag der Entscheidung der zweiten Instanz (Art. 41 Z 5 und Art. 32 Z 14). Die Neufassung 1997 ändert die hier gerechneten
  Ergebnisse gegenüber 1989 nicht, sondern nur die Verweise.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen: 56 Mutanten, 56 gültig, 52 getötet, 4 überlebt.
Die vier Überlebenden vertauschen die Paragraphennummer im Aufruf von `aenderungAnzuwenden125` innerhalb der §§ 125 bis 129; Art 41 Z 5 gibt dort für alle dasselbe
(gleichwertig).

## Nicht modelliert

Die Aussprüche nach § 59 AußStrG, die Zulassungsvorstellung selbst und die §§ 62, 63, 66 AußStrG im Übrigen.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125 bis 129 GBG, OGH RS0117829, RS0127879, VwGH 97/07/0148 | `rekursanmerkung125_beispiele`, `massnahme129_beispiele`, `nachtraeglicheBewilligung128`

namespace AustrianLawLean.GBG.Rekursfolgen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (neuesRecht)
open AustrianLawLean.GBG.Grundbuchsbeschluss (Gesuchsart anmerkungspflichtig)
open AustrianLawLean.GBG.Rekursverfahren (Fristlauf123 rekursRechtzeitig123)
open AustrianLawLean.GBG.Uebergangsartikel (aenderungAnzuwenden125)

/-! ## § 62 Abs 3 AußStrG, soweit die §§ 125 und 129 daran anknüpfen -/

/-- Unzulässigkeit des Revisionsrekurses nach § 62 Abs 3 AußStrG auch unter Bedachtnahme auf § 63: rein vermögensrechtlich, Wert (Cent) nicht über der Schwelle,
    ordentlicher Revisionsrekurs nicht zugelassen und keine Zulassungsvorstellung mehr offen. Die §§ 62, 63 gelten nach dem Tag der Entscheidung erster Instanz (ab
    2005), die Schwelle richtet sich nach dem der zweiten (ab 1. Juli 2009: 30 000 Euro). Die Regel selbst rechnet `AussStrG.Revisionsrekurs.unzulaessigNachAbs3` mit `AussStrG.Revisionsrekurs.wertgrenze62`.
    @key 10001941/p125/abs1 -/
def revisionsrekursUnzulaessig62Abs3 (ersteInstanz zweiteInstanz : Datum) (reinVermoegensrechtlich : Bool) (wertCent : Nat)
    (ordentlichZugelassen zulassungsvorstellungNochOffen : Bool) : Wertung :=
  if !neuesRecht .jaenner2005 ersteInstanz then .offen
  else if !AustrianLawLean.AussStrG.Revisionsrekurs.unzulaessigNachAbs3 ((AustrianLawLean.AussStrG.Revisionsrekurs.wertgrenze62 zweiteInstanz).getD 2000000)
      reinVermoegensrechtlich wertCent ordentlichZugelassen then .nein
  else if zulassungsvorstellungNochOffen then .offen
  else .ja

/-! ## § 125 -/

/-- § 125 Abs 1: Ist der Rekurs anzumerken? Wenn er sich gegen die Bewilligung einer Einverleibung oder Vormerkung richtet; sonst sagt Abs 1 nichts. Die Anmerkung
    geschieht von Amts wegen (Abs 2).
    @key 10001941/p125/abs1
    @key 10001941/p125/abs2 -/
def rekursAnmerken125 (gegenBewilligungEinverleibungOderVormerkung : Bool) : Wertung :=
  if gegenBewilligungEinverleibungOderVormerkung then .ja else .offen

/-- Die Erledigung des Rekurses: noch nicht erfolgt, oder von der zweiten Instanz an einem Tag, abgewiesen oder nicht. -/
inductive Erledigung125 where
  | nichtErledigt
  | erledigt (zweiteInstanz : Datum) (abgewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 125 Abs 1 und 2: Ist die Rekursanmerkung (von Amts wegen) zu löschen? Vor der Erledigung des Rekurses nein. Bei Entscheidungen der zweiten Instanz bis 31. Dezember
    1989 (Art. 41 Z 5) bei abweislicher Erledigung, sonst sagt die alte Fassung nichts; danach, wenn der Revisionsrekurs nach § 62 Abs 3 AußStrG unzulässig ist;
    ist er es nicht, sagt Abs 1 nichts.
    @key 10001941/p125/abs1
    @key 10001941/p125/abs2 -/
def rekursanmerkungLoeschen125 (erledigung : Erledigung125) (revisionsrekursUnzulaessig : Wertung) : Wertung :=
  match erledigung with
  | .nichtErledigt => .nein
  | .erledigt zweiteInstanz abgewiesen =>
    if aenderungAnzuwenden125 .artikel41von1989 125 zweiteInstanz = .ja then
      (match revisionsrekursUnzulaessig with
      | .ja => .ja
      | _ => .offen)
    else if abgewiesen then .ja else .offen

/-! ## § 126 -/

/-- Woran der Revisionsrekurs scheitert. -/
inductive Unzulaessigkeit126 where
  /-- Es fehlen die Voraussetzungen des § 62 Abs 1 AußStrG. -/
  | fehlendeVoraussetzungen62Abs1
  | andererGrund
  | keine
  deriving DecidableEq, Repr

/-- § 126 Abs 2 Satz 2: Weisen die Vorinstanzen den Revisionsrekurs (oder den Antrag nach § 63 Abs 1, mit dem ein ordentlicher verbunden ist) zurück? Bei einem anderen
    Grund als dem Fehlen der Voraussetzungen des § 62 Abs 1; bei diesem nicht; sonst nicht. Für Entscheidungen der zweiten Instanz bis 31. Dezember 1989 (Art. 41 Z 5)
    gab es diesen Satz nicht (`offen`).
    @key 10001941/p126/abs2/satz2 -/
def zurueckweisungDurchVorinstanz126 (unzulaessigkeit : Unzulaessigkeit126) (zweiteInstanz : Datum) : Wertung :=
  if aenderungAnzuwenden125 .artikel41von1989 126 zweiteInstanz = .ja then
    (match unzulaessigkeit with
    | .andererGrund => .ja
    | .fehlendeVoraussetzungen62Abs1 => .nein
    | .keine => .nein)
  else .offen

/-- § 126 Abs 2 Satz 1 und 3: Ist eine Beantwortung des Revisionsrekurses zulässig? Nein; seine Form und Frist richten sich nach §§ 122 bis 125.
    @key 10001941/p126/abs2/satz1
    @key 10001941/p126/abs2/satz3
    @nicht-modelliert 10001941/p126/abs1: Verweisung auf § 59 AußStrG (Aussprüche des Rekursgerichts), nicht nachgebildet. -/
def revisionsrekursbeantwortung126 (tag : Datum) : Wertung := if neuesRecht .jaenner2005 tag then .nein else .offen

/-- § 126 Abs 3: Sind der Erledigung die Entscheidungsgründe beizufügen? Wenn der angefochtene Beschluss abgeändert oder aus wesentlich abweichenden Gründen bestätigt
    wird; sonst nicht geregelt.
    @key 10001941/p126/abs3 -/
def gruendeBeizufuegen126 (abgeaendert : Bool) (bestaetigtAusWesentlichAbweichendenGruenden : Wertung) : Wertung :=
  if abgeaendert then .ja else match bestaetigtAusWesentlichAbweichendenGruenden with
    | .ja => .ja
    | _ => .offen

/-! ## § 128 -/

/-- § 128 Satz 1: Ist eine Bewilligung der höheren Instanz einzutragen? Bei einem Gesuch des § 99, das die erste Instanz abgewiesen hat.
    @key 10001941/p128/t1/satz1 -/
def eintragungNachHoeherer128 (art : Gesuchsart) (inErsterInstanzAbgewiesen vonHoehererStattgegeben : Bool) : Wertung :=
  if anmerkungspflichtig art && inErsterInstanzAbgewiesen && vonHoehererStattgegeben then .ja else .offen

/-- § 128 Satz 2: Rang der nachträglich bewilligten Eintragung gegenüber einem anderen Gesuch: nach der Überreichung des ersten Gesuches (laufende Nummern der
    Einlagestellen); der Zeitpunkt der Bewilligung zählt nicht. Bei gleichem Zeitpunkt gleich.
    @key 10001941/p128/t1/satz2 -/
def vorrang128 (ersteUeberreichung anderesGesuch : Nat) : Ordering := compare ersteUeberreichung anderesGesuch

/-! ## § 129 -/

/-- § 129 Abs 1: Ist die gelöschte Einverleibung oder Vormerkung wiederherzustellen? Wenn die erste Instanz die Löschung bewilligt und die zweite sie aufgehoben hat.
    @key 10001941/p129/abs1 -/
def wiederherstellen129 (ersteInstanzLoeschungBewilligt zweiteInstanzAufgehoben : Bool) : Wertung :=
  if ersteInstanzLoeschungBewilligt && zweiteInstanzAufgehoben then .ja else .offen

/-- Der Stand, nachdem die zweite Instanz ein anderes in erster Instanz bewilligtes Gesuch des § 99 abgewiesen hat. -/
inductive Stand129 where
  /-- Die Frist für den Revisionsrekurs läuft oder er ist noch nicht entschieden. -/
  | offenesRechtsmittel
  | dritteBestaetigtErste
  | dritteBestaetigtZweite
  | keinRekursInGehoerigerZeit
  | revisionsrekursUnzulaessig
  deriving DecidableEq, Repr

/-- Was mit Recht und Anmerkung geschieht. -/
structure Massnahme129 where
  verfuegungAnmerken : Wertung
  rechtLoeschen : Wertung
  anmerkungLoeschen : Wertung
  deriving DecidableEq, Repr

/-- § 129 Abs 2: Die abändernde Verfügung wird angemerkt und das Recht vorerst nicht gelöscht; bestätigt die dritte Instanz die erste, ist die Anmerkung zu löschen;
    bestätigt sie die zweite oder wird nicht rechtzeitig rekurriert, ist das Recht zu löschen; ist der Revisionsrekurs nach § 62 Abs 3 AußStrG unzulässig, wird nicht
    zugewartet (ob dann noch anzumerken ist, bleibt offen). Diesen Ausschluss gibt es erst für Entscheidungen der zweiten Instanz ab 1. Jänner 1990 (Art. 41 Z 5),
    davor sagt die Bestimmung dazu nichts.
    @key 10001941/p129/abs2/satz1
    @key 10001941/p129/abs2/satz2
    @key 10001941/p129/abs2/satz3 -/
def massnahme129 (stand : Stand129) (zweiteInstanz : Datum) : Massnahme129 :=
  match stand with
  | .offenesRechtsmittel => ⟨.ja, .nein, .offen⟩
  | .dritteBestaetigtErste => ⟨.offen, .nein, .ja⟩
  | .dritteBestaetigtZweite => ⟨.offen, .ja, .offen⟩
  | .keinRekursInGehoerigerZeit => ⟨.offen, .ja, .offen⟩
  | .revisionsrekursUnzulaessig =>
    if aenderungAnzuwenden125 .artikel41von1989 129 zweiteInstanz = .ja then ⟨.offen, .ja, .offen⟩ else ⟨.offen, .offen, .offen⟩

/-- § 129 Abs 2 Satz 1 mit § 126 Abs 2 und § 123: Ist die Frist für den Revisionsrekurs am `tag` ohne Rekurs verstrichen? Wenn ein an diesem Tag eingebrachter verspätet wäre.
    Die Eingaben zu Verfahrenshilfe und Dritterwerb sind die von `rekursRechtzeitig123`.
    @key 10001941/p129/abs2/satz1 -/
def revisionsfristVerstrichen129 (lauf : Fristlauf123) (tag : Datum) (verfahrenshilfeBeantragt gutglaeubigerDritterwerbGegenVorkaufsberechtigten : Bool) : Wertung :=
  (rekursRechtzeitig123 lauf tag verfahrenshilfeBeantragt gutglaeubigerDritterwerbGegenVorkaufsberechtigten).nicht

/-! ## Sätze -/

/-- § 62 Abs 3 AußStrG: Die Schwelle, beide Seiten, alt und neu; § 203 Abs 7 AußStrG knüpft an die erste, BGBl. I Nr. 52/2009 Art. 16 Abs 4 an die zweite Instanz
    (auch gemischt: Beschluss 15. Dezember 2004, Rekursentscheidung 1. März 2005). -/
theorem revisionsrekurs62_beispiele :
    revisionsrekursUnzulaessig62Abs3 ⟨2009, 1, 1⟩ ⟨2009, 7, 1⟩ true 3000000 false false = .ja ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2009, 1, 1⟩ ⟨2009, 7, 1⟩ true 3000001 false false = .nein ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2009, 1, 1⟩ ⟨2009, 6, 30⟩ true 2000000 false false = .ja ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2009, 1, 1⟩ ⟨2009, 6, 30⟩ true 2000001 false false = .nein ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2004, 12, 31⟩ ⟨2005, 3, 1⟩ true 1 false false = .offen ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2004, 12, 15⟩ ⟨2005, 3, 1⟩ true 1 false false = .offen ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2005, 1, 1⟩ ⟨2005, 3, 1⟩ true 1 false false = .ja ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2024, 1, 1⟩ ⟨2024, 3, 1⟩ false 1 false false = .nein ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2024, 1, 1⟩ ⟨2024, 3, 1⟩ true 1 true false = .nein ∧
      revisionsrekursUnzulaessig62Abs3 ⟨2024, 1, 1⟩ ⟨2024, 3, 1⟩ true 1 false true = .offen := by decide

/-- § 125: beide Seiten des Stichtags 1. Jänner 1990. -/
theorem rekursanmerkung125_beispiele :
    rekursAnmerken125 true = .ja ∧ rekursAnmerken125 false = .offen ∧ rekursanmerkungLoeschen125 .nichtErledigt .ja = .nein ∧
      rekursanmerkungLoeschen125 (.erledigt ⟨1990, 1, 1⟩ false) .ja = .ja ∧ rekursanmerkungLoeschen125 (.erledigt ⟨1990, 1, 1⟩ true) .nein = .offen ∧
      rekursanmerkungLoeschen125 (.erledigt ⟨1990, 1, 1⟩ true) .offen = .offen ∧ rekursanmerkungLoeschen125 (.erledigt ⟨1989, 12, 31⟩ true) .nein = .ja ∧
      rekursanmerkungLoeschen125 (.erledigt ⟨1989, 12, 31⟩ false) .ja = .offen := by decide

/-- § 126 Abs 2 und 3. -/
theorem revisionsrekurs126_beispiele :
    zurueckweisungDurchVorinstanz126 .andererGrund ⟨1990, 1, 1⟩ = .ja ∧ zurueckweisungDurchVorinstanz126 .andererGrund ⟨1989, 12, 31⟩ = .offen ∧
      zurueckweisungDurchVorinstanz126 .fehlendeVoraussetzungen62Abs1 ⟨2024, 1, 1⟩ = .nein ∧
      zurueckweisungDurchVorinstanz126 .keine ⟨2024, 1, 1⟩ = .nein ∧ revisionsrekursbeantwortung126 ⟨2005, 1, 1⟩ = .nein ∧
      revisionsrekursbeantwortung126 ⟨2004, 12, 31⟩ = .offen ∧ gruendeBeizufuegen126 true .nein = .ja ∧ gruendeBeizufuegen126 false .ja = .ja ∧
      gruendeBeizufuegen126 false .nein = .offen ∧ gruendeBeizufuegen126 false .offen = .offen := by decide

/-- § 128: Die Bewilligung der höheren Instanz behält den Rang des ersten Gesuches. -/
theorem nachtraeglicheBewilligung128 :
    eintragungNachHoeherer128 .einverleibung true true = .ja ∧ eintragungNachHoeherer128 .anderes true true = .offen ∧
      eintragungNachHoeherer128 .vormerkung false true = .offen ∧ eintragungNachHoeherer128 .vormerkung true false = .offen ∧
      vorrang128 3 7 = .lt ∧ vorrang128 7 3 = .gt ∧ vorrang128 4 4 = .eq := by decide

/-- § 129: Jede Lage, dazu die Lage beim unzulässigen Revisionsrekurs vor 1990. -/
theorem massnahme129_beispiele :
    wiederherstellen129 true true = .ja ∧ wiederherstellen129 true false = .offen ∧ wiederherstellen129 false true = .offen ∧
      massnahme129 .offenesRechtsmittel ⟨2024, 1, 1⟩ = ⟨.ja, .nein, .offen⟩ ∧ massnahme129 .dritteBestaetigtErste ⟨2024, 1, 1⟩ = ⟨.offen, .nein, .ja⟩ ∧
      massnahme129 .dritteBestaetigtZweite ⟨2024, 1, 1⟩ = ⟨.offen, .ja, .offen⟩ ∧
      massnahme129 .keinRekursInGehoerigerZeit ⟨2024, 1, 1⟩ = ⟨.offen, .ja, .offen⟩ ∧
      massnahme129 .revisionsrekursUnzulaessig ⟨1990, 1, 1⟩ = ⟨.offen, .ja, .offen⟩ ∧
      massnahme129 .revisionsrekursUnzulaessig ⟨1989, 12, 31⟩ = ⟨.offen, .offen, .offen⟩ := by decide

/-- § 129 Abs 2 mit § 123: Die Frist des Revisionsrekurses ist die Rekursfrist; ohne Zustellung verstreicht sie nicht. -/
theorem revisionsfrist129_beispiele :
    revisionsfristVerstrichen129 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 4⟩ false false = .nein ∧
      revisionsfristVerstrichen129 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 5⟩ false false = .ja ∧
      revisionsfristVerstrichen129 (.eigeneZustellung .inland (some ⟨2024, 2, 1⟩)) ⟨2024, 3, 5⟩ true false = .offen ∧
      revisionsfristVerstrichen129 (.eigeneZustellung .inland none) ⟨2024, 3, 5⟩ false false = .nein ∧
      revisionsfristVerstrichen129 (.eigeneZustellung .inland none) ⟨2024, 3, 5⟩ false true = .offen := by decide

/-- § 129 Abs 2 Satz 1 und § 123: ‚Frist verstrichen‘ und ‚Rekurs rechtzeitig‘ widersprechen einander nie, für dieselben Eingaben: verstrichen genau bei verspätet,
    offen genau bei offen. -/
theorem revisionsfrist_und_rekursfrist_einig (lauf : Fristlauf123) (tag : Datum) (verfahrenshilfe dritterwerb : Bool) :
    (revisionsfristVerstrichen129 lauf tag verfahrenshilfe dritterwerb = .ja ↔ rekursRechtzeitig123 lauf tag verfahrenshilfe dritterwerb = .nein) ∧
      (revisionsfristVerstrichen129 lauf tag verfahrenshilfe dritterwerb = .nein ↔ rekursRechtzeitig123 lauf tag verfahrenshilfe dritterwerb = .ja) ∧
      (revisionsfristVerstrichen129 lauf tag verfahrenshilfe dritterwerb = .offen ↔ rekursRechtzeitig123 lauf tag verfahrenshilfe dritterwerb = .offen) := by
  cases h : rekursRechtzeitig123 lauf tag verfahrenshilfe dritterwerb <;> simp [revisionsfristVerstrichen129, h, Wertung.nicht]

/-- § 126 Abs 2 Satz 2 GBG wiederholt § 67 AußStrG: Bei derselben Eingabe (unzulässig, und nur wegen § 62 Abs 1) weisen beide Funktionen in genau denselben Fällen zurück. -/
theorem gbg_zurueckweisung126_wie_67 (g : Unzulaessigkeit126) (d : Datum) (h : aenderungAnzuwenden125 .artikel41von1989 126 d = .ja) :
    zurueckweisungDurchVorinstanz126 g d = .ja ↔
      AustrianLawLean.AussStrG.Revisionsrekurs.zurueckweisungDurchVorinstanz67
        (match g with | .keine => false | _ => true) (match g with | .fehlendeVoraussetzungen62Abs1 => true | _ => false) = .besteht := by
  cases g <;> simp [zurueckweisungDurchVorinstanz126, h, AustrianLawLean.AussStrG.Revisionsrekurs.zurueckweisungDurchVorinstanz67]

end AustrianLawLean.GBG.Rekursfolgen
