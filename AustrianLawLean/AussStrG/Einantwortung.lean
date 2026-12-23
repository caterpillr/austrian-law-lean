import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ABGB.TestamentsvollstreckerEinantwortung
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Abaenderungsantrag
import AustrianLawLean.AussStrG.Inventar

/-!
# Einantwortung (§§ 176 bis 180 AußStrG)

Was vor der Einantwortung geschehen muss (Verständigung, Sicherheit), wann das Gericht einantwortet, was im Beschluss steht, wem er zuzustellen ist, wozu die
rechtskräftige Ausfertigung reicht, und Rechtsmittelverzicht und Rechtskraft. Die Einantwortung als Erwerbsgrund steht in §§ 797, 819 ABGB
(`ABGB.TestamentsvollstreckerEinantwortung`); hier rechnet `einantwortung177`. Die beiden antworten verschieden: Fehlt eine Voraussetzung, sagt § 177 ‚nein‘, § 819 Satz 1
‚offen‘ (`ausstr_einantwortung_abgb`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 176 (`NOR40204949`), § 177 (`NOR40046805`), § 178 (`NOR40263294`), § 179 (`NOR40046807`), § 180 (`NOR40046808`).

Vorfassungen, mit denen verglichen wurde: § 176 (`NOR40046804`), § 178 (`NOR40046806`), § 178 (`NOR40173162`), § 178 (`NOR40204950`).

Gilt ab: §§ 176 bis 180 für Verfahren, die erstmals nach dem 31. Dezember 2004 anhängig wurden (§ 205, `AussStrG.Geltung.anwendbar205`). Geändert ist datiert nur § 178 Abs 4 Satz 2 (gesonderte Ausfertigung von Amts wegen, ab 1. September 2024, § 207r). Die übrigen Änderungen (schutzberechtigte Person statt Pflegebefohlene, Verstorbener statt Erblasser, Nacherbschaften statt fideikommissarischer Substitutionen) sind Wortwahl und werden gleich gerechnet.

Zitate:
* **§ 176 AußStrG:**
  * § 176 Abs 1: „Alle Personen, denen an der Verlassenschaft andere erbrechtliche Ansprüche zustehen als die eines Erben, sind vor der Einantwortung nachweislich von diesen zu verständigen.“
  * § 176 Abs 2 Satz 1: „Stehen schutzberechtigten Personen Ansprüche nach Abs. 1 zu, die noch nicht erfüllt sind, so ist vor Einantwortung Sicherheit zu leisten (§ 56 ZPO).“
  * § 176 Abs 2 Satz 2: „Diese kann auch beim Gerichtskommissär hinterlegt werden.“
  * § 176 Abs 2 Satz 3: „Wird die Sicherheit trotz fristgebundener Aufforderung nicht erlegt, so hat das Verlassenschaftsgericht den Erlag mit Beschluss aufzutragen.“
  * § 176 Abs 3: „Die Sicherheit kann auch aus dem Verlassenschaftsvermögen gestellt werden.“
* **§ 177 AußStrG:**
  * § 177: „Stehen die Erben und ihre Quoten fest und ist die Erfüllung der übrigen Voraussetzungen nachgewiesen, so hat das Gericht den Erben die Verlassenschaft einzuantworten (§ 797 ABGB).“
* **§ 178 AußStrG:**
  * § 178 Abs 1 Satz 1: „Der Beschluss über die Einantwortung hat zu enthalten:“
  * § 178 Abs 1 Z 1: „die Bezeichnung der Verlassenschaft durch Vor- und Familiennamen des Verstorbenen, den Tag seiner Geburt und seines Todes und seinen letzten Wohnsitz;“
  * § 178 Abs 1 Z 2: „die Bezeichnung der Erben durch Vor- und Familiennamen, Tag der Geburt und Anschrift;“
  * § 178 Abs 1 Z 3: „den Erbrechtstitel, die Erbquoten und den Hinweis auf ein allfälliges Erbteilungsübereinkommen;“
  * § 178 Abs 1 Z 4: „die Art der abgegebenen Erbantrittserklärung (§ 800 ABGB).“
  * § 178 Abs 2 Satz 1: „Weiters ist gegebenenfalls aufzunehmen:“
  * § 178 Abs 2 Z 1: „jede Beschränkung der Rechte der Erben durch Nacherbschaften oder gleichgestellte Anordnungen (§§ 707 bis 709 ABGB);“
  * § 178 Abs 2 Z 2: „jeder Grundbuchskörper, auf dem auf Grund der Einantwortung die Grundbuchsordnung herzustellen sein wird; dabei ist anzugeben, ob diejenigen, denen eingeantwortet wird, zum Kreis der gesetzlichen Erben zählen.“
  * § 178 Abs 3: „Gleichzeitig mit der Einantwortung sollen auch alle übrigen noch offenen Verfahrenshandlungen, insbesondere die Aufhebung von Sperren, Sicherstellungen (§ 176 Abs. 2) und die Bestimmung von Gebühren, vorgenommen werden.“
  * § 178 Abs 4 Satz 1: „Wer glaubhaft macht, dass es sonst zu einer Beeinträchtigung der Privatsphäre des Verstorbenen oder der Parteien käme, kann die gesonderte Ausfertigung der Anordnungen verlangen.“
  * § 178 Abs 4 Satz 2: „Über eine Anordnung nach Abs. 2 Z 2 ist von Amts wegen eine gesonderte Ausfertigung herzustellen.“
  * § 178 Abs 5: „Der Einantwortungsbeschluss ist den Parteien, bei schutzberechtigten Erben, Pflichtteilsberechtigten oder Vermächtnisnehmern auch dem Pflegschaftsgericht und auf Antrag auch anderen Personen, die ein rechtliches Interesse daran dartun, insbesondere Gläubigern, zuzustellen.“
  * § 178 Abs 6: „Enthält der Einantwortungsbeschluss eine Begründung zur Erbrechtsfeststellung, so hat die für Personen, die nicht Partei des Feststellungsverfahrens waren, bestimmte Ausfertigung insoweit keine Begründung zu enthalten.“
  * § 178 Abs 7: „Auf Antrag ist den Parteien auch eine Amtsbestätigung (§ 186 Abs. 1) mit den Angaben nach Abs. 1 auszustellen.“
* **§ 179 AußStrG:**
  * § 179: „Eine mit der Bestätigung der Rechtskraft versehene Ausfertigung des Einantwortungsbeschlusses reicht zur Überwindung einer Sperre (§ 149) aus.“
* **§ 180 AußStrG:**
  * § 180 Abs 1: „Die Parteien können bereits vor Erlassung des Einantwortungsbeschlusses auf Rechtsmittel gegen einen ihren Anträgen entsprechenden Beschluss verzichten; die ihren Anträgen entsprechenden Anordnungen können dann sogleich in Vollzug gesetzt werden.“
  * § 180 Abs 2: „Nach Rechtskraft der Einantwortung findet kein Abänderungsverfahren statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (§ 176: 13, § 177: 29, § 178: 74 Treffer, davon die ersten 50 geladen, § 179: 38, § 180: 11 Treffer). VfGH: zu §§ 176, 181 bis 185 keine Treffer; zu § 178 zwei Treffer zum AußStrG 1854 (B517/93, B724/92, Grundverkehr), ohne Beitrag. VwGH nicht abgefragt.

* § 176, OGH **RS0131313** (`ECLI:AT:OGH0002:2017:RS0131313`, 2Ob128/16m; 2017-03-28), Wortlaut nicht zitiert. Einordnung: im Modell: der Übergang der Unterhaltsschuld ist ein erbrechtlicher Anspruch (`verstaendigen176`).
* § 176, OGH **RS0133509** (`ECLI:AT:OGH0002:2021:RS0133509`, 2Ob123/20g; 2021-02-25): »Auflagenbegünstigte müssen vor der Einantwortung nicht nach § 176 Abs 1 AußStrG verständigt werden.« Einordnung: im Modell: Auflagenbegünstigte sind nicht zu verständigen (`verstaendigen176`).
* § 176, OGH **RS0128163** (`ECLI:AT:OGH0002:2012:RS0128163`, 6Ob74/12v; 2012-09-13), Wortlaut nicht zitiert. Einordnung: voll geschäftsfähige Vermächtnisnehmer sind nur zu verständigen, ohne Anspruch auf Sicherstellung; folgt aus der Bedingung „schutzberechtigt“ (`sicherheitErforderlich176`).
* § 176, OGH **RS0133511** (`ECLI:AT:OGH0002:2021:RS0133511`, 2Ob123/20g; 2Ob104/22s; 2Ob165/24i; 2024-11-19): »Vermächtnisse sind zugunsten von schutzberechtigten Personen nach § 176 Abs 2 AußStrG sicherzustellen.« Einordnung: im Modell: Vermächtnisse sind zugunsten Schutzberechtigter sicherzustellen (`sicherheitErforderlich176`).
* § 176, OGH **RS0135286** (`ECLI:AT:OGH0002:2024:RS0135286`, 2Ob108/24g; 2024-12-12): »Die Sicherstellung nach § 176 Abs 2 AußStrG erfasst Pflichtteilsansprüche auch insoweit, als sie sich aus der Hinzu- und Anrechnung von Schenkungen nach § 781 ABGB errechnen und sie im Nachlass Deckung finden. Über den Wert der Verlassenschaft hinausgehende Ansprüche sind aber jedenfalls nicht sicherzustellen.« Einordnung: im Modell: nicht über den Wert der Verlassenschaft hinaus (`hoechstbetrag176`).
* § 176, OGH **RS0135267** (`ECLI:AT:OGH0002:2024:RS0135267`, 2Ob165/24i; 2024-11-19): »Mangels expliziter Kompetenzzuweisung in § 176 Abs 2 AußStrG und Vorliegens eines Ausnahmetatbestands des § 1 Abs 2 GKG kann die fristgebundene Aufforderung gemäß § 1 Abs 1 Z 1 lit b GKG (auch) durch den Gerichtskommissär erfolgen.« Einordnung: die fristgebundene Aufforderung kann auch der Gerichtskommissär erlassen; im Modell Eingabe ohne Unterschied, wer auffordert.
* § 176, OGH **RS0134705** (`ECLI:AT:OGH0002:2023:RS0134705`, 2Ob170/23y (2Ob171/23w); 2023-11-21): »Die Sicherstellung von Ansprüchen schutzberechtigter Personen kann auch durch eine Nachlassabsonderung bewirkt werden.« Einordnung: im Modell: auch eine Nachlassabsonderung kann die Sicherheit bewirken (`Einantwortungslage.sicherheitBewirkt`).
* § 176, OGH **RS0135287** (`ECLI:AT:OGH0002:2024:RS0135287`, 2Ob108/24g; 2024-12-12): »Die Sicherstellung der sich aus der Hinzu- und Anrechnung nach § 781 ABGB ergebenden Pflichtteilsansprüche nach § 176 Abs 2 AußStrG hat auf Grundlage eines summarischen Bescheinigungsverfahrens zu erfolgen.« Einordnung: die Hinzu- und Anrechnung ist im Bescheinigungsverfahren zu klären; nicht modelliert.
* § 177, OGH **RS0130972** (`ECLI:AT:OGH0002:2016:RS0130972`, 2Ob183/15y; 2Ob81/18b; 2Ob99/19a; 2Ob46/20h; 2Ob104/22s; 2Ob42/25b; 2Ob127/26d; 2026-09-15): »Zu den übrigen Voraussetzungen der Einantwortung gemäß § 177 AußStrG zählt auch die Errichtung des Inventars, sofern diese geboten ist.« Einordnung: im Modell: das gebotene Inventar ist eine übrige Voraussetzung (`einantwortung177`).
* § 177, OGH **RS0135438** (`ECLI:AT:OGH0002:2025:RS0135438`, 2Ob42/25b; 2025-04-29): »Das Unterbleiben der Zustellung des Inventars hindert die Einantwortung.« Einordnung: im Modell: ohne Zustellung des Inventars keine Einantwortung (`Einantwortungslage.inventarErrichtetUndZugestellt`).
* § 177, OGH **RS0142767** (`ECLI:AT:OGH0002:2025:RS0142767`, 2Ob137/25y; 2025-11-18): »Eine Teileinantwortung ist unzulässig, was auch eine Teilrechtskraft des Einantwortungsbeschlusses ausschließt. Hingegen kann die Abweisung einzelner Erbantrittserklärungen in Teilrechtskraft erwachsen.« Einordnung: im Modell: keine Teileinantwortung (`Einantwortungslage.teileinantwortung`).
* § 177, OGH **RS0135455** (`ECLI:AT:OGH0002:2025:RS0135455`, 2Ob209/24k; 2025-04-29): »Eine Einantwortung, aufgrund derer mehr als zwei Personen Miteigentümer einer Eigentumswohnung würden, ist unzulässig. Mangels einvernehmlicher Regelung hat das Verlassenschaftsgericht daher eine Versteigerung nach § 12 Abs 2 WEG vorzunehmen. Ist die Wohnung Gegenstand eines Legats, ist dem Legatar zuvor unter Fristsetzung Gelegenheit zur Legatsklage zu geben.« Einordnung: im Modell: keine Einantwortung, durch die mehr als zwei Personen Miteigentümer einer Eigentumswohnung würden (`Einantwortungslage.mehrAlsZweiMiteigentuemerEinerWohnung`).
* § 177, OGH **RS0008316** (`ECLI:AT:OGH0002:1978:RS0008316`, 5Ob635/78 (5Ob636/78; 5Ob637/78); 5Ob633/80; 1Ob507/94; 1Ob108/13h; 2Ob170/23y (2Ob171/23w); 2023-11-21): »Die Einantwortung kann auch erfolgen, ohne dass die Beendigung einer Absonderung des Nachlasses abgewartet werden müsste.« Einordnung: eine noch aufrechte Absonderung hindert nicht; keine Eingabe.
* § 177, OGH **RS0008145** (`ECLI:AT:OGH0002:1932:RS0008145`, 2Ob774/32; 8Ob215/65; 6Ob120/67; 1Ob623/93; 5Ob127/94; 3Ob168/13x; 2Ob41/15s; 2Ob100/22b; 2Ob107/24k; 2Ob219/24f; 2025-01-21): »Streitig gebliebene Fragen der Erbteilung, insbesondere die der Anrechnung von Vorempfängen eigenberechtigter Erben, hindern die Einantwortung nicht und sind im Rechtswege auszutragen.« Einordnung: strittige Erbteilungsfragen hindern nicht; keine Eingabe.
* § 177, OGH **RS0130873** (`ECLI:AT:OGH0002:2016:RS0130873`, 2Ob218/15w; 2Ob38/19f; 2019-09-19): »Mögliche Ansprüche der Verlassenschaft, die allenfalls in einem Streitverfahren durchgesetzt werden müssen, stehen der Einantwortung nicht entgegen.« Einordnung: mögliche Ansprüche der Verlassenschaft hindern nicht; keine Eingabe.
* § 178, OGH **RS0127060** (`ECLI:AT:OGH0002:2011:RS0127060`, 5Ob107/11p; 5Ob234/18z; 5Ob148/22h; 2Ob104/22s; 5Ob122/23m; 2Ob134/26h; 2026-10-21): »Die in § 178 Abs 2 AußStrG angeführten Bestandteile eines Einantwortungsbeschlusses sind zwingend in den Beschluss aufzunehmen, wenn die darin genannten Voraussetzungen vorliegen. Hiebei kann es auch nicht Aufgabe des Grundbuchsgerichts sein, aus einem nach dem Vorgesagten nicht dem Gesetz (§ 178 Abs 2 Z 2 AußStrG) entsprechenden Einantwortungsbeschluss (nur auf der Basis des Grundbuchsstandes) allfällige Schlüsse über die Rechtsnachfolge eines verstorbenen Liegenschaftseigentümers zu ziehen.« Einordnung: im Modell: die Angaben nach Abs 2 sind zwingend, wenn ihre Voraussetzungen vorliegen (`inhalt178`).
* § 178, OGH **RS0132780** (`ECLI:AT:OGH0002:2019:RS0132780`, 2Ob52/19i; 5Ob122/23m; 2Ob134/26h; 2026-10-21): »Unterbleibt im Einantwortungsbeschluss der Ausspruch nach § 178 Abs 2 Z 2 AußStrG, kann er auch noch nach Rechtskraft des Einantwortungsbeschlusses nachgeholt werden, um dem Erben die Antragstellung nach § 136 GBG zu ermöglichen.« Einordnung: der Ausspruch nach Abs 2 Z 2 kann nach Rechtskraft nachgeholt werden; nicht modelliert.
* § 178, OGH **RS0153242** (`ECLI:AT:OGH0002:2026:RS0153242`, 2Ob134/26h; 2026-10-21): »Hat der auf den Todesfall Beschenkte bereits vor der Einantwortung des Nachlasses die Einverleibung seines Eigentumsrechts im Grundbuch erwirkt, so ist keine auf diese Liegenschaft bezogene Verbücherungsanordnung in den Einantwortungsbeschluss aufzunehmen.« Einordnung: keine Verbücherungsanordnung für eine schon einverleibte Schenkung auf den Todesfall; nicht modelliert.
* § 178, OGH **RS0153241** (`ECLI:AT:OGH0002:2026:RS0153241`, 2Ob127/26d; 2026-09-15): »Der Einantwortungsbeschluss ist dem Pflichtteilsberechtigten zuzustellen.« Einordnung: der Einantwortungsbeschluss ist dem Pflichtteilsberechtigten als Partei zuzustellen; im Modell `Empfaenger178.partei`.
* § 178, OGH **RS0133655** (`ECLI:AT:OGH0002:2021:RS0133655`, 2Ob165/20h; 2Ob136/24z; 2024-10-15): »Wurde in einer letztwilligen Verfügung eine Nacherbschaft angeordnet, so hat der Nacherbe in der Verlassenschaftsabhandlung nach dem Tod des Erblassers (vor dem Nacherbfall) Parteistellung, soweit dies zur Wahrung und Sicherung seiner Rechte erforderlich ist. Er ist insoweit Partei iSd § 2 Abs 1 Z 3 AußStrG, daher von der Nacherbschaft zu verständigen und der Einantwortungsbeschluss ist ihm zuzustellen. Er hat ein Rekursrecht dagegen, wenn die Einantwortung an den Vorerben ohne Beschränkung durch die Nacherbschaft erfolgt. Diese Rechte stehen ihm unabhängig davon zu, ob er eine Erbantrittserklärung abgegeben hat.« Einordnung: der Nacherbe ist zur Wahrung seiner Rechte Partei und bekommt den Beschluss zugestellt; nicht eigens modelliert.
* § 178, OGH **RS0132523** (`ECLI:AT:OGH0002:2019:RS0132523`, 2Ob7/19x; 2Ob14/21d; 2021-03-25): »Die ausdrückliche Aufhebung einer Kontensperre (§ 178 Abs 3 AußStrG) durch Einräumen einer Verfügungsberechtigung an eine bestimmte Person ist nur dann erforderlich, wenn und soweit nach den Ergebnissen des Verlassenschaftsverfahrens – etwa aufgrund eines Erb-, Pflichtteils- oder Legatsübereinkommens – nicht der Alleinerbe oder alle Miterben gemeinsam über das Konto verfügungsberechtigt sein sollen. Sonst genügt nach § 179 AußStrG die mit Bestätigung der Rechtskraft versehene Ausfertigung des Einantwortungsbeschlusses zur Überwindung der Sperre.« Einordnung: zur ausdrücklichen Aufhebung einer Kontensperre; nicht modelliert.
* § 180, OGH **RS0124995** (`ECLI:AT:OGH0002:2009:RS0124995`, 5Ob74/09g; 2Ob235/23g; 2023-12-14): »1. Zufolge der Bestimmung des §180 AußStrG können Parteien bereits vor Erlassung des Einantwortungsbeschlusses auf Rechtsmittel gegen einen ihren Anträgen entsprechenden Beschluss verzichten. Die ihren Anträgen entsprechenden Anordnungen können dann sogleich in Vollzug gesetzt werden. Das bedeutet, dass die Einantwortungsurkunde kraft ausdrücklicher gesetzlicher Anordnung sofort mit ihrer Erlassung formell rechtskräftig wird, die materielle Rechtskraft aber mit Zustellung an alle materiell Berechtigten bewirkt wird. 2. Der Umstand, dass die Rechtskraft infolge eines Rechtsmittelvorausverzichts der aktenkundigen Parteien sofort eingetreten ist, vermag am Ablauf der einer nicht aktenkundigen Partei offenstehenden Frist des § 46 Abs 2 AußStrG nichts zu ändern. § 46 Abs2 AußStrG differenziert nicht nach Gründen.« Einordnung: zum Verzicht und sofortigen Vollzug; im Modell `sofortVollziehbar180`.

Zu § 178 sind 74 Treffer gemeldet; die ersten 50 sind geladen und gesichtet. Sie betreffen überwiegend die Verbücherung und das alte Recht.

@nicht-modelliert 20003047/p178/abs3: Soll-Vorschrift über die gleichzeitig vorzunehmenden Verfahrenshandlungen.

## Annahmen

* Ohne Berechtigte mit anderen erbrechtlichen Ansprüchen sind die Verständigungen ohne Weiteres nachgewiesen.
* Die übrigen Voraussetzungen des § 177 sind eine Wertung; die im Gesetz und in den Rechtssätzen benannten werden eigens geprüft.
* § 178 Abs 3 ist eine Soll-Vorschrift und wird nicht gerechnet.

## Nicht modelliert

* § 178 Abs 3 (Sperren, Gebühren), die Art der Sicherheit (`ZPO.Sicherheitsleistung56.zulaessig56`), der Rekurs gegen die Einantwortung (§§ 45 ff, `AussStrG.Rekurs`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 176 bis 180 AußStrG, OGH RS0131313, RS0142767, RS0127060 (Verständigung, Sicherheit, Einantwortungsbeschluss, Rechtskraft) | `ausstr_einantwortung177`, `ausstr_inhalt178`, `ausstr_sicherheit176`

namespace AustrianLawLean.AussStrG.Einantwortung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 176: Verständigung und Sicherheit -/

/-- Art eines erbrechtlichen Anspruchs gegen die Verlassenschaft. -/
inductive Anspruch176 where
  /-- Der Anspruch eines Erben (von § 176 ausgenommen). -/
  | erbteil
  | pflichtteil
  | vermaechtnis
  /-- Der auf die Erben übergehende Unterhaltsanspruch (RS0131313). -/
  | unterhalt
  /-- Ein Auflagenbegünstigter (RS0133509). -/
  | auflage
  deriving DecidableEq, Repr

/-- **§ 176 Abs 1:** Muss diese Person vor der Einantwortung nachweislich verständigt werden?
    * @key 20003047/p176/abs1 -/
def verstaendigen176 : Anspruch176 → Ausgang
  | .erbteil => .nichtGeregelt
  | .auflage => .ausgeschlossen
  | .pflichtteil | .vermaechtnis | .unterhalt => .besteht

/-- **§ 176 Abs 2 Satz 1:** Ist vor der Einantwortung Sicherheit zu leisten? Für schutzberechtigte Personen, deren Anspruch nach Abs 1 noch nicht erfüllt ist
    (RS0133511 auch bei Vermächtnissen; voll Geschäftsfähige werden nur verständigt, RS0128163).
    * @key 20003047/p176/abs2/satz1 -/
def sicherheitErforderlich176 (schutzberechtigt : Bool) (a : Anspruch176) (erfuellt : Bool) : Ausgang :=
  if schutzberechtigt && verstaendigen176 a = .besteht && !erfuellt then .besteht else .nichtGeregelt

/-- Höchstbetrag der Sicherstellung in Cent nach RS0135286: nicht über den Wert der Verlassenschaft hinaus. -/
def hoechstbetrag176 (anspruchCent wertDerVerlassenschaftCent : Nat) : Nat := min anspruchCent wertDerVerlassenschaftCent

/-- **§ 176 Abs 2 Satz 2:** Kann die Sicherheit auch beim Gerichtskommissär hinterlegt werden? Wenn eine zu leisten ist.
    * @key 20003047/p176/abs2/satz2 -/
def hinterlegbarBeimGerichtskommissaer176 (sicherheit : Ausgang) : Ausgang := if sicherheit = .besteht then .besteht else .nichtGeregelt

/-- **§ 176 Abs 2 Satz 3:** Muss das Gericht den Erlag mit Beschluss auftragen? Wenn trotz fristgebundener Aufforderung nicht erlegt wurde: erst nach Ablauf der Frist
    (`fristEnde`; `none`: keine fristgebundene Aufforderung).
    * @key 20003047/p176/abs2/satz3 -/
def erlagAufzutragen176 (fristEnde : Option Datum) (tag : Datum) (erlegt : Bool) : Ausgang :=
  match fristEnde with
  | none => .nichtGeregelt
  | some ende => if ende.lt tag && !erlegt then .besteht else .nichtGeregelt

/-- Woraus die Sicherheit gestellt wird. -/
inductive Quelle176 where
  | verlassenschaftsvermoegen
  | eigenesVermoegen
  deriving DecidableEq, Repr

/-- **§ 176 Abs 3:** Die Sicherheit kann auch aus dem Verlassenschaftsvermögen gestellt werden; zu anderen Quellen sagt der Absatz nichts.
    * @key 20003047/p176/abs3 -/
def sicherheitAusQuelle176 : Quelle176 → Ausgang
  | .verlassenschaftsvermoegen => .besteht
  | .eigenesVermoegen => .nichtGeregelt

/-! ## § 177: Einantwortung -/

/-- Die Lage vor der Einantwortung. -/
structure Einantwortungslage where
  /-- Die Erben und ihre Quoten stehen fest. -/
  erbenUndQuotenStehenFest : Bool
  /-- Eingeantwortet werden soll nur ein Teil (RS0142767). -/
  teileinantwortung : Bool
  /-- Ist ein Inventar zu errichten (`Inventar.inventarErforderlich`)? -/
  inventarErforderlich : Wertung
  /-- Ein Inventar ist errichtet und zugestellt (RS0130972, RS0135438). -/
  inventarErrichtetUndZugestellt : Bool
  /-- Alle nach § 176 Abs 1 zu Verständigenden sind nachweislich verständigt. -/
  verstaendigungenNachgewiesen : Bool
  /-- Ist nach § 176 Abs 2 Sicherheit zu leisten? -/
  sicherheitErforderlich : Bool
  /-- Die Sicherheit ist geleistet oder durch Absonderung bewirkt (RS0134705). -/
  sicherheitBewirkt : Bool
  /-- Durch die Einantwortung würden mehr als zwei Personen Miteigentümer einer Eigentumswohnung (RS0135455). -/
  mehrAlsZweiMiteigentuemerEinerWohnung : Bool
  /-- Ist die Erfüllung der sonstigen Voraussetzungen nachgewiesen? -/
  uebrigeVoraussetzungen : Wertung
  deriving DecidableEq, Repr

/-- **§ 177:** Ist den Erben die Verlassenschaft einzuantworten? Ja, wenn die Erben und Quoten feststehen und die übrigen Voraussetzungen nachgewiesen sind; fehlt eine,
    nein; bleibt eine offen, offen.
    * @key 20003047/p177/t1 -/
def einantwortung177 (l : Einantwortungslage) : Wertung :=
  if !l.erbenUndQuotenStehenFest || l.teileinantwortung || l.mehrAlsZweiMiteigentuemerEinerWohnung then .nein
  else
    Wertung.und (Wertung.ofBool (l.verstaendigungenNachgewiesen && (!l.sicherheitErforderlich || l.sicherheitBewirkt)))
      (Wertung.und (Wertung.oder (Wertung.nicht l.inventarErforderlich) (Wertung.ofBool l.inventarErrichtetUndZugestellt)) l.uebrigeVoraussetzungen)

/-! ## § 178: Inhalt, Ausfertigung, Zustellung -/

/-- Was im Einantwortungsbeschluss stehen kann. -/
inductive Inhalt178 where
  | verlassenschaftName
  | geburtstag
  | todestag
  | letzterWohnsitz
  | erbenName
  | erbenGeburtstag
  | erbenAnschrift
  | erbrechtstitel
  | erbquoten
  | hinweisErbteilungsuebereinkommen
  | artDerErbantrittserklaerung
  | nacherbschaftsBeschraenkung
  | grundbuchskoerper
  | gesetzlicheErbenAngabe
  deriving DecidableEq, Repr

/-- Welche Angaben je nach Lage hinzukommen. -/
structure Beschlusslage178 where
  /-- Es gibt ein Erbteilungsübereinkommen. -/
  erbteilungsuebereinkommen : Bool
  /-- Die Rechte der Erben sind durch Nacherbschaften oder gleichgestellte Anordnungen beschränkt. -/
  nacherbschaftsBeschraenkung : Bool
  /-- Auf Grund der Einantwortung ist die Grundbuchsordnung herzustellen. -/
  grundbuchsordnungHerzustellen : Bool
  deriving DecidableEq, Repr

/-- **§ 178 Abs 1 und Abs 2:** Der zwingende Inhalt. Abs 2 kommt hinzu, wenn seine Voraussetzungen vorliegen (RS0127060).
    * @key 20003047/p178/abs1/satz1
    * @key 20003047/p178/abs1/z1
    * @key 20003047/p178/abs1/z2
    * @key 20003047/p178/abs1/z3
    * @key 20003047/p178/abs1/z4
    * @key 20003047/p178/abs2/satz1
    * @key 20003047/p178/abs2/z1
    * @key 20003047/p178/abs2/z2 -/
def inhalt178 (l : Beschlusslage178) : List Inhalt178 :=
  [.verlassenschaftName, .geburtstag, .todestag, .letzterWohnsitz, .erbenName, .erbenGeburtstag, .erbenAnschrift, .erbrechtstitel, .erbquoten]
    ++ (if l.erbteilungsuebereinkommen then [.hinweisErbteilungsuebereinkommen] else [])
    ++ [.artDerErbantrittserklaerung]
    ++ (if l.nacherbschaftsBeschraenkung then [.nacherbschaftsBeschraenkung] else [])
    ++ (if l.grundbuchsordnungHerzustellen then [.grundbuchskoerper, .gesetzlicheErbenAngabe] else [])

/-- Ob und wie eine gesonderte Ausfertigung einer Anordnung herzustellen ist. -/
inductive Ausfertigung178 where
  | vonAmtsWegen
  | aufVerlangen
  | keineRegel
  deriving DecidableEq, Repr

/-- **§ 178 Abs 4:** Eine Anordnung nach Abs 2 Z 2 (Grundbuch) wird bei Beschlüssen ab dem 1. September 2024 von Amts wegen gesondert ausgefertigt; sonst auf Verlangen
    dessen, der eine Beeinträchtigung der Privatsphäre glaubhaft macht. Ohne Ergebnis vor 2005.
    * @key 20003047/p178/abs4/satz1
    * @key 20003047/p178/abs4/satz2 -/
def ausfertigung178 (beschlusstag : Datum) (grundbuchsanordnung privatsphaereGlaubhaft : Bool) : Option Ausfertigung178 :=
  if beschlusstag.lt Geltung.inkrafttreten then none
  else some (
    if grundbuchsanordnung && Geltung.standAb Geltung.fassungAb178Amtswegig beschlusstag = .geltendeFassung then .vonAmtsWegen
    else if privatsphaereGlaubhaft then .aufVerlangen else .keineRegel)

/-- Wem der Einantwortungsbeschluss zuzustellen sein kann. -/
inductive Empfaenger178 where
  | partei
  /-- Das Pflegschaftsgericht; der Schalter sagt, ob ein Erbe, Pflichtteilsberechtigter oder Vermächtnisnehmer schutzberechtigt ist. -/
  | pflegschaftsgericht (schutzberechtigterBeteiligt : Bool)
  /-- Eine andere Person, etwa ein Gläubiger. -/
  | andere (antrag : Bool) (rechtlichesInteresseDargetan : Wertung)
  deriving DecidableEq, Repr

/-- **§ 178 Abs 5:** Zustellung des Einantwortungsbeschlusses.
    * @key 20003047/p178/abs5 -/
def zustellen178 : Empfaenger178 → Ausgang
  | .partei => .besteht
  | .pflegschaftsgericht s => if s then .besteht else .nichtGeregelt
  | .andere antrag interesse => if !antrag then .nichtGeregelt else Ausgang.ausWertung interesse

/-- **§ 178 Abs 6:** Hat die Ausfertigung insoweit keine Begründung zu enthalten? Wenn der Beschluss eine Begründung zur Erbrechtsfeststellung enthält und der Empfänger
    nicht Partei des Feststellungsverfahrens war.
    * @key 20003047/p178/abs6 -/
def ohneBegruendungZurErbrechtsfeststellung178 (begruendungEnthalten warParteiDesFeststellungsverfahrens : Bool) : Ausgang :=
  if begruendungEnthalten && !warParteiDesFeststellungsverfahrens then .besteht else .nichtGeregelt

/-- **§ 178 Abs 7:** Ist den Parteien eine Amtsbestätigung auszustellen? Auf Antrag.
    * @key 20003047/p178/abs7 -/
def amtsbestaetigung178 (antrag partei : Bool) : Ausgang := if antrag && partei then .besteht else .nichtGeregelt

/-! ## §§ 179 und 180: Sperre, Verzicht, Rechtskraft -/

/-- **§ 179:** Reicht die Ausfertigung zur Überwindung einer Sperre (§ 149)? Mit bestätigter Rechtskraft; ohne sie sagt der Satz nichts.
    * @key 20003047/p179/t1 -/
def ueberwindetSperre179 (ausfertigung rechtskraftBestaetigt : Bool) : Ausgang :=
  if ausfertigung && rechtskraftBestaetigt then .besteht else .nichtGeregelt

/-- **§ 180 Abs 1 erster Halbsatz:** Können die Parteien schon vor Erlassung des Einantwortungsbeschlusses auf Rechtsmittel gegen einen ihren Anträgen entsprechenden
    Beschluss verzichten? Für andere Fälle (nach Erlassung, Beschluss nicht den Anträgen entsprechend) regelt der Satz nichts; er hat kein ‚nur‘.
    * @key 20003047/p180/abs1 -/
def verzichtVorErlassungMoeglich180 (vorErlassung entsprichtDenAntraegen : Bool) : Ausgang :=
  if vorErlassung && entsprichtDenAntraegen then .besteht else .nichtGeregelt

/-- **§ 180 Abs 1 zweiter Halbsatz:** Dürfen die den Anträgen entsprechenden Anordnungen sogleich in Vollzug gesetzt werden? Wenn die Parteien verzichtet haben
    (RS0124995).
    * @key 20003047/p180/abs1 -/
def sofortVollziehbar180 (verzichtet entsprichtDenAntraegen : Bool) : Ausgang :=
  if verzichtet && entsprichtDenAntraegen then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 180 Abs 2:** Nach Rechtskraft der Einantwortung gibt es kein Abänderungsverfahren; dasselbe Ergebnis wie `AussStrG.Abaenderungsantrag`, was auch immer
    der Antrag betrifft.
    * @key 20003047/p180/abs2 -/
theorem ausstr_keine_abaenderung (sachbeschluss rechtskraeftig : Bool) (anderes : Wertung) :
    Abaenderungsantrag.abaenderungStatthaft72 (.verlassenschaft true) sachbeschluss rechtskraeftig anderes = .ausgeschlossen := by
  simp [Abaenderungsantrag.abaenderungStatthaft72, Abaenderungsantrag.abaenderungAusgeschlossen]

def musterLage : Einantwortungslage :=
  { erbenUndQuotenStehenFest := true, teileinantwortung := false, inventarErforderlich := .nein, inventarErrichtetUndZugestellt := false,
    verstaendigungenNachgewiesen := true, sicherheitErforderlich := false, sicherheitBewirkt := false,
    mehrAlsZweiMiteigentuemerEinerWohnung := false, uebrigeVoraussetzungen := .ja }

/-- **§ 177:** Jede Voraussetzung einzeln. -/
theorem ausstr_einantwortung177 :
    einantwortung177 musterLage = .ja ∧ einantwortung177 { musterLage with erbenUndQuotenStehenFest := false } = .nein ∧
    einantwortung177 { musterLage with teileinantwortung := true } = .nein ∧
    einantwortung177 { musterLage with mehrAlsZweiMiteigentuemerEinerWohnung := true } = .nein ∧
    einantwortung177 { musterLage with verstaendigungenNachgewiesen := false } = .nein ∧
    einantwortung177 { musterLage with sicherheitErforderlich := true } = .nein ∧
    einantwortung177 { musterLage with sicherheitErforderlich := true, sicherheitBewirkt := true } = .ja ∧
    einantwortung177 { musterLage with inventarErforderlich := .ja } = .nein ∧
    einantwortung177 { musterLage with inventarErforderlich := .ja, inventarErrichtetUndZugestellt := true } = .ja ∧
    einantwortung177 { musterLage with inventarErforderlich := .offen } = .offen ∧
    einantwortung177 { musterLage with inventarErforderlich := .offen, inventarErrichtetUndZugestellt := true } = .ja ∧
    einantwortung177 { musterLage with uebrigeVoraussetzungen := .nein } = .nein ∧
    einantwortung177 { musterLage with uebrigeVoraussetzungen := .offen } = .offen := by decide

/-- **§ 177 AußStrG und § 819 ABGB:** Bei nicht feststehenden Quoten sagt § 177 ‚nein‘, § 819 Satz 1 (das Modell liest ihn nur als Fall der Erfüllung) ‚offen‘. Und § 819
    nennt die besonderen Voraussetzungen nicht: Ohne die Verständigungen antwortet § 177 ‚nein‘, § 819 mit den ‚übrigen Voraussetzungen‘ als Eingabe ‚ja‘. -/
theorem ausstr_einantwortung_abgb :
    einantwortung177 { musterLage with erbenUndQuotenStehenFest := false } = .nein ∧
    ABGB.TestamentsvollstreckerEinantwortung.einantwortung819 true false .ja = .offen ∧
    einantwortung177 { musterLage with verstaendigungenNachgewiesen := false } = .nein ∧
    ABGB.TestamentsvollstreckerEinantwortung.einantwortung819 true true musterLage.uebrigeVoraussetzungen = .ja := by decide

/-- **§ 176:** Wer zu verständigen ist, wann Sicherheit, Höchstbetrag, Hinterlegung, Auftrag, Quelle. -/
theorem ausstr_sicherheit176 :
    verstaendigen176 .pflichtteil = .besteht ∧ verstaendigen176 .vermaechtnis = .besteht ∧ verstaendigen176 .unterhalt = .besteht ∧
    verstaendigen176 .erbteil = .nichtGeregelt ∧ verstaendigen176 .auflage = .ausgeschlossen ∧
    sicherheitErforderlich176 true .pflichtteil false = .besteht ∧ sicherheitErforderlich176 true .vermaechtnis false = .besteht ∧
    sicherheitErforderlich176 false .vermaechtnis false = .nichtGeregelt ∧ sicherheitErforderlich176 true .pflichtteil true = .nichtGeregelt ∧
    sicherheitErforderlich176 true .auflage false = .nichtGeregelt ∧ hoechstbetrag176 500000 300000 = 300000 ∧ hoechstbetrag176 200000 300000 = 200000 ∧
    hinterlegbarBeimGerichtskommissaer176 .besteht = .besteht ∧ hinterlegbarBeimGerichtskommissaer176 .nichtGeregelt = .nichtGeregelt ∧
    sicherheitAusQuelle176 .verlassenschaftsvermoegen = .besteht ∧ sicherheitAusQuelle176 .eigenesVermoegen = .nichtGeregelt := by decide

/-- **§ 176 Abs 2 Satz 3:** Erst nach Ablauf der Frist und ohne Erlag (Randtag). -/
theorem ausstr_erlag176 :
    erlagAufzutragen176 (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ false = .besteht ∧ erlagAufzutragen176 (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ false = .nichtGeregelt ∧
    erlagAufzutragen176 (some ⟨2026, 3, 10⟩) ⟨2026, 3, 11⟩ true = .nichtGeregelt ∧ erlagAufzutragen176 none ⟨2026, 3, 11⟩ false = .nichtGeregelt := by decide

/-- **§ 178 Abs 1 und 2:** Mindestinhalt; jede bedingte Angabe nur bei ihrer Voraussetzung. -/
theorem ausstr_inhalt178 :
    inhalt178 ⟨false, false, false⟩ = [.verlassenschaftName, .geburtstag, .todestag, .letzterWohnsitz, .erbenName, .erbenGeburtstag, .erbenAnschrift, .erbrechtstitel, .erbquoten, .artDerErbantrittserklaerung] ∧
    inhalt178 ⟨true, false, false⟩ = [.verlassenschaftName, .geburtstag, .todestag, .letzterWohnsitz, .erbenName, .erbenGeburtstag, .erbenAnschrift, .erbrechtstitel, .erbquoten, .hinweisErbteilungsuebereinkommen, .artDerErbantrittserklaerung] ∧
    Inhalt178.nacherbschaftsBeschraenkung ∈ inhalt178 ⟨false, true, false⟩ ∧ Inhalt178.nacherbschaftsBeschraenkung ∉ inhalt178 ⟨false, false, true⟩ ∧
    Inhalt178.grundbuchskoerper ∈ inhalt178 ⟨false, false, true⟩ ∧ Inhalt178.gesetzlicheErbenAngabe ∈ inhalt178 ⟨false, false, true⟩ ∧
    Inhalt178.grundbuchskoerper ∉ inhalt178 ⟨false, true, false⟩ := by decide

/-- **§ 178 Abs 4:** Randtag 1. September 2024; vor 2005 ohne Antwort. -/
theorem ausstr_ausfertigung178 :
    ausfertigung178 ⟨2024, 9, 1⟩ true false = some .vonAmtsWegen ∧ ausfertigung178 ⟨2024, 8, 31⟩ true false = some .keineRegel ∧
    ausfertigung178 ⟨2024, 8, 31⟩ true true = some .aufVerlangen ∧ ausfertigung178 ⟨2024, 9, 1⟩ false true = some .aufVerlangen ∧
    ausfertigung178 ⟨2024, 9, 1⟩ false false = some .keineRegel ∧ ausfertigung178 ⟨2004, 12, 31⟩ true true = none := by decide

/-- **§ 178 Abs 5 bis 7:** Zustellung je Empfänger, Begründung, Amtsbestätigung. -/
theorem ausstr_zustellung178 :
    zustellen178 .partei = .besteht ∧ zustellen178 (.pflegschaftsgericht true) = .besteht ∧ zustellen178 (.pflegschaftsgericht false) = .nichtGeregelt ∧
    zustellen178 (.andere true .ja) = .besteht ∧ zustellen178 (.andere true .nein) = .nichtGeregelt ∧ zustellen178 (.andere true .offen) = .offen ∧
    zustellen178 (.andere false .ja) = .nichtGeregelt ∧ ohneBegruendungZurErbrechtsfeststellung178 true false = .besteht ∧
    ohneBegruendungZurErbrechtsfeststellung178 true true = .nichtGeregelt ∧ ohneBegruendungZurErbrechtsfeststellung178 false false = .nichtGeregelt ∧
    amtsbestaetigung178 true true = .besteht ∧ amtsbestaetigung178 false true = .nichtGeregelt ∧ amtsbestaetigung178 true false = .nichtGeregelt := by decide

/-- **§§ 179 und 180 Abs 1:** Rechtskraftbestätigung; Verzicht vor Erlassung; sofortiger Vollzug. -/
theorem ausstr_verzicht180 :
    ueberwindetSperre179 true true = .besteht ∧ ueberwindetSperre179 true false = .nichtGeregelt ∧ ueberwindetSperre179 false true = .nichtGeregelt ∧
    verzichtVorErlassungMoeglich180 true true = .besteht ∧ verzichtVorErlassungMoeglich180 true false = .nichtGeregelt ∧
    verzichtVorErlassungMoeglich180 false true = .nichtGeregelt ∧ sofortVollziehbar180 true true = .besteht ∧ sofortVollziehbar180 false true = .nichtGeregelt ∧
    sofortVollziehbar180 true false = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Einantwortung
