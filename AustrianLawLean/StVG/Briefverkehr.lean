import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.FreizeitGegenstaende

/-!
# Briefverkehr, Telefongespräche und Besuche: Verbote und Schriftverkehr (§§ 86, 87, 89, 90 bis 90b, 92 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 86 (`NOR40281213`), § 87 (`NOR12037117`), § 89 (`NOR12037118`), § 90 (`NOR40114283`), § 90a (`NOR12037120`), § 90b (`NOR40281214`), § 92 (`NOR12028253`).
§ 86 ist mit der Videotelefonie ab 1. November 2026 in Kraft (§ 181 Abs 34); gelesener Stand davor `NOR12037116`. § 90b Abs 6 hat zum selben Tag die Verordnungsermächtigung erhalten, davor `NOR40033873`; vor dem 1. Oktober 2002 `NOR12037121` (§ 181 Abs 11).
**Ab wann:** `verkehrErlaubt`, `zuUntersagen` und `gruppe` antworten ab 1. Jänner 1994 (§ 181 Abs 4). Die Regeln ohne Stichtag folgen dem gelesenen heutigen Wortlaut: §§ 87, 89 Abs 2 und 90 bis 90b in der Fassung seit 1. Jänner 1994 (§ 181 Abs 4), § 90 Abs 1 und 2 in der Fassung seit 1. Jänner 2010 (§ 181 Abs 19); ältere Fassungen sind nicht modelliert.

Zitate:
* **§ 86 StVG:**
  * § 86 Abs 1 Satz 1: „Die Strafgefangenen dürfen nach Maßgabe der Bestimmungen dieses Bundesgesetzes mit anderen Personen und Stellen schriftlich oder unter Verwendung technischer Einrichtungen zur gleichzeitigen Wort‐ und Bildübertragung (Videotelefonie) verkehren und Telefongespräche führen sowie Besuche empfangen.“
  * § 86 Abs 1 Satz 2: „Die §§ 103 Abs. 3, 112 Abs. 2 und 114 Abs. 2 bleiben unberührt.“
  * § 86 Abs 2 Satz 1: „Briefverkehr, Sprach- und Videotelefonie und Besuche sind jedoch zu untersagen, soweit davon eine Gefährdung der Sicherheit und Ordnung in der Anstalt oder ein ungünstiger Einfluß auf den Strafgefangenen zu befürchten ist.“
  * § 86 Abs 2 Satz 2: „§ 96 bleibt unberührt.“
* **§ 87 StVG:**
  * § 87 Abs 1 Satz 1: „Soweit dieses Bundesgesetz nichts anderes bestimmt, sind Strafgefangene berechtigt, Briefe, Karten und Telegramme ohne Beschränkungen und unter Wahrung des Briefgeheimnisses abzusenden und zu empfangen.“
  * § 87 Abs 1 Satz 2: „Gehen solche Schreiben für einen Strafgefangenen ein, so dürfen sie ihm nur durch den Anstaltsleiter oder durch einen von diesem hiezu bestimmten Strafvollzugsbediensteten ausgehändigt werden.“
  * § 87 Abs 1 Satz 3: „Eingehende Telegramme sind ohne Verzug auszuhändigen.“
  * § 87 Abs 2 Satz 1: „Wird durch den außerordentlichen Umfang des Briefverkehrs eines Strafgefangenen die Überwachung (§ 90) beeinträchtigt, so hat der Anstaltsleiter diejenigen Beschränkungen anzuordnen, die für eine einwandfreie Überwachung notwendig sind.“
  * § 87 Abs 2 Satz 2: „Eine solche Anordnung darf sich nicht auf den Schriftverkehr eines Strafgefangenen in persönlichen Angelegenheiten von besonderer Bedeutung, in wichtigen Rechts- oder Geschäftsangelegenheiten und zu ernstlichen Fragen des späteren Fortkommens des Strafgefangenen beziehen.“
  * § 87 Abs 3 Satz 1: „Die Briefe müssen leserlich, verständlich, im allgemeinen in deutscher Sprache abgefaßt und in Vollschrift geschrieben sein.“
  * § 87 Abs 3 Satz 2: „Angehörige einer inländischen sprachlichen Minderheit sind zum Gebrauch ihrer Sprache berechtigt.“
  * § 87 Abs 3 Satz 3: „Ist der Strafgefangene der deutschen Sprache nicht hinreichend mächtig, so ist der Gebrauch einer Fremdsprache zulässig; dies gilt, soweit keine Bedenken bestehen, auch dann, wenn der Empfänger des Schreibens der deutschen Sprache nicht hinreichend mächtig ist.“
  * § 87 Abs 4 Satz 1: „Briefe, die Strafgefangenen eingehändigt worden sind, sind ihnen eine Woche hindurch zu belassen, sodann wieder abzunehmen und je nach dem Verlangen des Strafgefangenen entweder zu vernichten oder für ihn aufzubewahren.“
  * § 87 Abs 4 Satz 2: „Auf Verlangen des Strafgefangenen sind ihm Briefe auch zu belassen, soweit kein Mißbrauch zu befürchten ist und die Ordnung im Haftraum nicht leidet.“
* **§ 89 StVG:**
  * § 89 Abs 1 Satz 1: „Die Strafgefangenen dürfen Briefe im allgemeinen nur in der Freizeit schreiben.“
  * § 89 Abs 1 Satz 2: „In dringenden Fällen ist den Strafgefangenen aber auch zu gestatten, während der Arbeitszeit zu schreiben.“
  * § 89 Abs 2: „Den Strafgefangenen sind für ihre Briefe und Eingaben das nötige Schreibzeug und, soweit sie darüber auch unter Heranziehung von Geldern, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen, nicht verfügen, in angemessenem Umfang Briefpapier zur Verfügung zu stellen.“
  * § 89 Abs 3: „Strafgefangenen, die nicht lesen und schreiben können, ist durch einen Strafvollzugsbediensteten Hilfe zu leisten.“
* **§ 90 StVG:**
  * § 90 Abs 1 Satz 1: „Von Strafgefangenen verfaßte Schreiben sind vor ihrer Absendung und für Strafgefangene eingehende Schreiben vor ihrer Aushändigung im allgemeinen nur zu überwachen, soweit dies notwendig ist, um allenfalls darin enthaltene unerlaubte Sendungen von Geld und anderen Gegenständen zurückzuhalten.“
  * § 90 Abs 1 Satz 2: „Außerdem sind sie vom Anstaltsleiter oder einem von diesem hiezu bestimmten Strafvollzugsbediensteten stichprobenweise und ansonsten insoweit zu lesen, als dies mit Rücksicht auf die psychiatrische, psychotherapeutische oder psychologische Betreuung des Strafgefangenen oder deswegen erforderlich ist, weil der Verdacht besteht, daß ein Schreiben nach § 90a zurückzuhalten sein werde.“
  * § 90 Abs 2 Satz 1: „Wird ein Schreiben eines Strafgefangenen gelesen, so ist dafür zu sorgen, daß der Inhalt anderen Personen nicht bekannt wird, es sei denn, daß der Brief nach § 90a zurückzuhalten oder die Kenntnisnahme durch andere Personen für die psychiatrische, psychotherapeutische oder psychologische Betreuung des Strafgefangenen erforderlich ist.“
  * § 90 Abs 2 Satz 2: „Vor dem Lesen eines Briefes oder einer Eingabe ist erforderlichenfalls die Herstellung einer Übersetzung zu veranlassen.“
* **§ 90a StVG:**
  * § 90a Abs 1: „Dürfen Schreiben nach den Vorschriften dieses Bundesgesetzes nicht abgesendet oder nicht ausgefolgt werden, verstoßen sie aus anderen Gründen gegen die Zwecke des Strafvollzuges, wird durch sie der Tatbestand einer gerichtlich strafbaren Handlung verwirklicht oder dienen sie der Vorbereitung einer solchen Handlung, so sind sie zurückzuhalten.“
  * § 90a Abs 2 Satz 1: „Wird ein Schreiben zurückgehalten, so ist dies dem Strafgefangenen unverzüglich mitzuteilen, im Falle eines Schreibens an eine der im § 90b Abs. 4 bis 6 genannten Personen oder Stellen oder eines Schreibens einer dieser Personen oder Stellen auch der Person oder Stelle.“
  * § 90a Abs 2 Satz 2: „Die Mitteilung kann unterbleiben, solange sie den Zweck des Zurückhaltens beeinträchtigen würde oder wenn das Schreiben – außer in den Fällen des § 90b Abs. 1 – auf eine Art und Weise befördert werden sollte, die es einer Überwachung nach § 90 Abs. 1 entzogen hätte.“
  * § 90a Abs 2 Satz 3: „Einwandfreie Teile eines wegen seines Inhalts angehaltenen Schreibens, das für einen Strafgefangenen eingegangen ist, sind ihm bekanntzugeben oder auszuhändigen.“
  * § 90a Abs 3: „Die zurückgehaltenen Schreiben sind zu den Personalakten zu nehmen und dem Strafgefangenen bei seiner Entlassung auszuhändigen, soweit nicht zu befürchten ist, daß der Entlassene davon zum Zwecke der Begehung einer gerichtlich strafbaren Handlung Gebrauch machen werde.“
* **§ 90b StVG:**
  * § 90b Abs 1: „Schreiben, die ein Strafgefangener unter zutreffender Angabe des Absenders an öffentliche Stellen (Abs. 4), Rechtsbeistände (Abs. 5) oder Betreuungsstellen (Abs. 6) richtet, dürfen in einem verschlossenen Umschlag zur Absendung gegeben werden.“
  * § 90b Abs 2: „Sind solche Schreiben an öffentliche Stellen (Abs. 4) gerichtet, so dürfen sie nur im Falle eines begründeten und nicht auf andere Weise überprüfbaren Verdachts einer unerlaubten Sendung von Geld oder Gegenständen und nur in Gegenwart des Strafgefangenen geöffnet werden.“
  * § 90b Abs 3 Satz 1: „Sind solche Schreiben an Rechtsbeistände (Abs. 5) oder Betreuungsstellen (Abs. 6) gerichtet oder handelt es sich um Schreiben dieser Personen und Stellen oder um Schreiben öffentlicher Stellen (Abs. 4) an einen Strafgefangenen, so dürfen sie nur in dessen Gegenwart und nur“
  * § 90b Abs 3 Z 1: „aus dem Grunde des Abs. 2 oder“
  * § 90b Abs 3 Z 2 Satz 1: „im Falle eines begründeten Verdachts, daß“
  * § 90b Abs 3 Z 2 lit a: „auf dem Schreiben ein falscher Absender angegeben ist,“
  * § 90b Abs 3 Z 2 lit b: „der Inhalt des Schreibens eine Gefahr für die Sicherheit der Anstalt darstellt oder“
  * § 90b Abs 3 Z 2 lit c: „der Inhalt des Schreibens den Tatbestand einer gerichtlich strafbaren Handlung verwirklicht oder der Vorbereitung einer solchen Handlung dient,“
  * § 90b Abs 3 Schlussteil Satz 1: „geöffnet werden.“
  * § 90b Abs 3 Schlussteil Satz 2: „Gelesen werden dürfen solche Schreiben nur in den Fällen der Z 2 lit. b und c; soweit sich dabei der Verdacht bestätigt, sind die Schreiben zurückzuhalten.“
  * § 90b Abs 4 Satz 1: „Als öffentliche Stellen gelten“
  * § 90b Abs 4 Z 1: „der Bundespräsident, die Mitglieder der Bundesregierung, inländische allgemeine Vertretungskörper, Gerichte und andere Behörden, die Volksanwaltschaft sowie Angehörige einer dieser Stellen;“
  * § 90b Abs 4 Z 1a: „das Europäische Parlament, der Rat der Europäischen Union sowie die Kommission und der Gerichtshof der Europäischen Gemeinschaften;“
  * § 90b Abs 4 Z 2: „der Europäische Gerichtshof für Menschenrechte sowie der nach dem Europäischen Übereinkommen zur Verhütung der Folter eingerichtete Ausschuß;“
  * § 90b Abs 4 Z 2a: „die Internationalen Gerichte (§ 1 des Bundesgesetzes BGBl. Nr. 263/1996) und der Internationale Strafgerichtshof;“
  * § 90b Abs 4 Z 3: „bei ausländischen Strafgefangenen auch die konsularische Vertretung ihres Heimatstaates.“
  * § 90b Abs 5: „Als Rechtsbeistände gelten Rechtsanwälte, Notare, Verteidiger und Wirtschaftstreuhänder.“
  * § 90b Abs 6 Satz 1: „Als Betreuungsstellen gelten“
  * § 90b Abs 6 Z 1: „der Bewährungshelfer des Strafgefangenen, Dienst- und Geschäftsstellen für Bewährungshilfe sowie Vereinigungen, die mit Aufgaben der Bewährungshilfe betraut sind;“
  * § 90b Abs 6 Z 2: „allgemein anerkannte Vereinigungen und Einrichtungen, die sich mit der Beratung und Unterstützung von Angehörigen der Strafgefangenen und mit der Entlassenenbetreuung befassen.“
  * § 90b Abs 6 Schlussteil: „Darüber hinaus ist die Bundesministerin für Justiz ermächtigt, durch Verordnung weitere Einrichtungen zu Betreuungsstellen zu erklären, wenn die Betreuung der Strafgefangenen durch eine solche Einrichtung geeignet ist, die gesundheitliche, berufliche oder persönliche Entwicklung der Strafgefangenen zu fördern.“
* **§ 92 StVG:**
  * § 92 Abs 1 Satz 1: „Postsendungen der Strafgefangenen dürfen nur abgesendet werden, wenn die Beförderungsgebühr hiefür entrichtet worden ist.“
  * § 92 Abs 1 Satz 2: „Die Postgebühren tragen die Strafgefangenen.“
  * § 92 Abs 2: „Eingehende Postsendungen, die mit Gebühren belastet sind, sind nur anzunehmen, wenn der Strafgefangene für die Gebühr aufkommt.“
  * § 92 Abs 3 Satz 1: „Zur Bestreitung der Postgebühren dürfen die Strafgefangenen auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzuge nicht zur Verfügung stehen.“
  * § 92 Abs 3 Satz 2: „Ist ein Strafgefangener ohne sein Verschulden nicht imstande, die Gebühren zu bestreiten, so sind sie vom Bunde zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung: § 90 1 Treffer, sonst 0), VwGH (nur Rechtssätze: § 86 13, § 87 4, § 89 1, § 90 10, § 90a 0, § 90b 9, § 92 2) und VfGH (§ 86 1, § 87 0, § 90 8, § 90a und § 90b 0).
* **§ 86 Abs 2, VwGH 2000/20/0035:** Ein Besuch kann vorweg untersagt werden, wenn ein ungünstiger Einfluss zu befürchten ist; § 95 ersetzt das nicht.
* **§ 86 Abs 2, VwGH 97/20/0396:** Die Behörde muss die Tatsachen feststellen, aus denen die Befürchtung folgt.
* **§ 87, VwGH 97/20/0633:** Das Recht auf Briefverkehr ist durch organisatorische Gesichtspunkte beschränkt; kein Anspruch, dass Schreiben jederzeit entgegengenommen werden.
* **§ 87, VwGH 85/01/0243:** Die §§ 86 f geben Rechte nur dem Gefangenen.
* **§ 89 Abs 2, VwGH 1963/75:** zu einer älteren Fassung: für Briefpapier nur Hausgeld; der heutige Wortlaut nennt auch andere Gelder.
* **§ 90b Abs 3, VwGH 2006/06/0298:** betrifft die Kontrolle eines eigenen PC als Vergünstigung (§ 24); für Schreiben auf dem PC war zugesichert, nach § 90b Abs 3 vorzugehen.
* **§ 90b Abs 5, VwGH 2005/06/0031:** Rechtsanwälte schließen europäische Rechtsanwälte im Sinn des EuRAG ein.
* **§ 90b Abs 4 Z 3, VwGH 2003/20/0004:** Die Botschaft eines anderen EU-Staates ist kein österreichischer allgemeiner Vertretungskörper und für Österreicher auch keine Betreuungsstelle.
* **§ 90 (frühere Fassung), VfGH G134/93:** Das routinemäßige Lesen der Verteidigerpost nach dem damaligen § 90 Abs 1 Satz 4 widersprach Art 8 EMRK und wurde aufgehoben. VfGH B258/71, B150/71, B49/70 und B450/70 hielten den früheren § 90 mit Art 10 StGG und Art 8 EMRK vereinbar.
* **§ 90b, OLG Wien RW0000234 (19Bs472/97):** Schreiben öffentlicher Stellen an Untersuchungshäftlinge dürfen nur bei begründetem Verdacht und in Gegenwart geöffnet werden; routinemäßiges Öffnen ist unzulässig.

## Spannungen

**Wortlautfragen:**
* § 90b Abs 2 und 3, Lesen ausgehender Schreiben an öffentliche Stellen: Lesart A: Abs 2 erlaubt das Öffnen nur wegen einer unerlaubten Sendung, gelesen wird dann nicht. Lesart B: § 90b sagt zum Lesen nichts (Abs 3 Schlussteil betrifft die Schreiben des Abs 3), also gilt § 90 Abs 1 Satz 2. Wo § 90 das Lesen nicht zuließe, stimmen beide überein (‚ausgeschlossen‘), sonst antwortet `lesen` ‚offen‘.
* §§ 89 Abs 1, 90 Abs 1 und 87 Abs 3: ‚im allgemeinen‘ lässt Ausnahmen offen; das Modell rechnet die Regel (etwa ‚ausgeschlossen‘ für das Schreiben außerhalb der Freizeit ohne dringenden Fall), Lesart.
* § 90b Abs 3 Schlussteil: ‚Gelesen werden dürfen solche Schreiben nur in den Fällen der Z 2 lit. b und c‘ nennt die Gegenwart beim Lesen nicht; das Modell verlangt sie beim Öffnen.

## Befunde

* **Ausgehende und eingehende Behördenpost haben verschiedene Regeln (`stvgBriefOeffnenTabelle`):** Ein ausgehendes Schreiben an eine öffentliche Stelle darf nur beim Verdacht einer Geld- oder Sachsendung geöffnet werden, ein eingehendes auch bei falschem Absender oder gefährlichem oder strafbarem Inhalt.

**Annahmen:** ‚Begründeter Verdacht‘ und die Gefährdungen sind Wertungen. Die Einordnung der Stelle ist Eingabe.

## Nicht modelliert

* § 87 Abs 2: Welche Beschränkungen bei außerordentlichem Umfang anzuordnen sind.
* § 86 Abs 1 Satz 2: die unberührten §§ 103 Abs 3, 112 Abs 2 und 114 Abs 2 (spätere Pakete).
* @nicht-modelliert p89/abs3: Hilfe für Gefangene, die nicht lesen und schreiben können; einzige Voraussetzung, nichts zu berechnen
* @nicht-modelliert p90/abs2/satz2: Übersetzung ‚erforderlichenfalls‘ veranlassen; einzige Voraussetzung, nichts zu berechnen
* § 90b Abs 6: welche Einrichtungen die Verordnung nennt.
* @nicht-modelliert p86/abs1/satz2: Vorbehalt für Bestimmungen späterer Pakete
* @nicht-modelliert p86/abs2/satz2: § 96 bleibt unberührt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86, 87, 89, 90 bis 90b, 92 StVG (Verbote, Schriftverkehr, Überwachung, Zurückhalten, verschlossene Schreiben, Postgebühren), VfGH G134/93, OLG Wien RW0000234 | `stvgBriefOeffnenTabelle`, `stvgBriefUeberwachungGrenzen`, `stvgBriefZurueckhaltenGrenzen`, `stvgPostGrenzen`

namespace AustrianLawLean.StVG.Briefverkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-! ## § 86: Verkehr und Verbot -/

/-- Art des Verkehrs. -/
inductive Verkehrsart where
  | schriftlich
  | videotelefonie
  | telefongespraech
  | besuch
  deriving DecidableEq, Repr

/-- Ältester gelesener Stand der §§ 86 und 90b (§ 181 Abs 4). -/
def standP86 : Datum := ⟨1994, 1, 1⟩
def standP90b : Datum := ⟨1994, 1, 1⟩

/-- § 86 Abs 1 Satz 1: Gefangene dürfen nach Maßgabe des Gesetzes schriftlich, per Videotelefonie (ab 1. November 2026) und telefonisch verkehren und Besuche empfangen. Vor 1994 keine Antwort.
@key p86/abs1/satz1 -/
def verkehrErlaubt (tag : Datum) (art : Verkehrsart) : Option Folge :=
  (AustrianLawLean.StVG.Geltung.fassung standP86 tag).map (fun f =>
    match art, f with
    | .videotelefonie, .alt => .nichtGeregelt
    | _, _ => .besteht)

/-- § 86 Abs 2 Satz 1: Brief, Telefon, Videotelefonie (ab 1. November 2026) und Besuche sind zu untersagen, soweit eine Gefährdung der Sicherheit und Ordnung in der Anstalt oder ein ungünstiger Einfluss auf den Gefangenen zu befürchten ist; die Folge betrifft nur diesen Teil. Vor 1994 keine Antwort.
@key p86/abs2/satz1 -/
def zuUntersagen (tag : Datum) (art : Verkehrsart) (gefaehrdungSicherheitOderOrdnung unguenstigerEinfluss : Wertung) : Option Folge :=
  (verkehrErlaubt tag art).map (fun f =>
    if f = .besteht then Folge.wenn (Wertung.oder gefaehrdungSicherheitOderOrdnung unguenstigerEinfluss) else f)

/-! ## § 87: Briefe -/

/-- § 87 Abs 1 Satz 1: Briefe, Karten und Telegramme ohne Beschränkungen und unter Wahrung des Briefgeheimnisses, soweit das Gesetz nichts anderes bestimmt.
@key p87/abs1/satz1 -/
def briefrechtOhneBeschraenkung (andereBestimmungDesGesetzes : Wertung) : Folge := Folge.wenn (Wertung.nicht andereBestimmungDesGesetzes)

/-- § 87 Abs 1 Satz 2 und 3: Eingehende Schreiben händigt nur der Anstaltsleiter oder ein bestimmter Vollzugsbediensteter aus; Telegramme ohne Verzug.
@key p87/abs1/satz2 -/
def aushaendigungDurch (anstaltsleiter bestimmterBediensteter : Bool) : Folge :=
  Folge.nurWenn (Wertung.ofBool (anstaltsleiter || bestimmterBediensteter))

/-- § 87 Abs 1 Satz 3: Eingehende Telegramme sind ohne Verzug auszuhändigen.
@key p87/abs1/satz3 -/
def ohneVerzugAuszuhaendigen (istTelegramm eingehend : Bool) : Folge := Folge.wenn (Wertung.ofBool (istTelegramm && eingehend))

/-- § 87 Abs 2: Beeinträchtigt der außerordentliche Umfang die Überwachung, sind Beschränkungen anzuordnen, aber nicht für persönliche Angelegenheiten von besonderer Bedeutung, wichtige Rechts- oder Geschäftsangelegenheiten und ernstliche Fragen des Fortkommens.
@key p87/abs2/satz1
@key p87/abs2/satz2 -/
def umfangsbeschraenkung (ueberwachungBeeintraechtigt persoenlichVonBesondererBedeutung wichtigRechtOderGeschaeft ernsteFortkommensfrage : Wertung) : Folge :=
  Folge.wenn (Wertung.und ueberwachungBeeintraechtigt
    (Wertung.nicht (Wertung.oder persoenlichVonBesondererBedeutung (Wertung.oder wichtigRechtOderGeschaeft ernsteFortkommensfrage))))

/-- § 87 Abs 3 Satz 1: Briefe müssen leserlich, verständlich und in Vollschrift geschrieben sein; die Sprache regelt `spracheZulaessig`.
@key p87/abs3/satz1 -/
def formErfuellt (leserlich verstaendlich inVollschrift : Wertung) : Folge :=
  Folge.nurWenn (Wertung.und leserlich (Wertung.und verstaendlich inVollschrift))

/-- § 87 Abs 3 Satz 1 und 2: Im allgemeinen deutsch; Angehörige einer inländischen sprachlichen Minderheit dürfen ihre Sprache verwenden.
@key p87/abs3/satz2 -/
def spracheZulaessig (deutsch angehoerigerInlaendischerMinderheitInSeinerSprache : Bool) : Folge :=
  if deutsch || angehoerigerInlaendischerMinderheitInSeinerSprache then .nichtAusgeschlossen else .nichtGeregelt

/-- § 87 Abs 3 Satz 3 (und § 94 Abs 4 Satz 3): Fremdsprache, wenn der Gefangene Deutsch nicht hinreichend kann oder, soweit keine Bedenken bestehen, das Gegenüber.
@key p87/abs3/satz3 -/
def fremdspracheZulaessig (gefangenerKannNichtHinreichendDeutsch gegenueberKannNichtHinreichendDeutsch keineBedenken : Wertung) : Folge :=
  Folge.wenn (Wertung.oder gefangenerKannNichtHinreichendDeutsch (Wertung.und gegenueberKannNichtHinreichendDeutsch keineBedenken))

/-- Was mit eingehändigten Briefen geschieht. -/
inductive Briefverbleib where
  | belassen
  | vernichten
  | aufbewahren
  | offen
  deriving DecidableEq, Repr

/-- § 87 Abs 4: Eine Woche belassen, dann abnehmen und je nach Verlangen vernichten oder aufbewahren; auf Verlangen auch belassen, soweit kein Mißbrauch zu befürchten ist und die Ordnung im Haftraum nicht leidet. Am siebten Tag offen.
@key p87/abs4/satz1
@key p87/abs4/satz2 -/
def briefNachEinerWoche (tageSeitEinhaendigung : Nat) (verlangtBelassen verlangtVernichtung : Bool)
    (missbrauchZuBefuerchten ordnungImHaftraumLeidet : Wertung) : Briefverbleib :=
  if tageSeitEinhaendigung < 7 then .belassen else if tageSeitEinhaendigung = 7 then .offen
  else
    match Wertung.und (Wertung.ofBool verlangtBelassen)
        (Wertung.und (Wertung.nicht missbrauchZuBefuerchten) (Wertung.nicht ordnungImHaftraumLeidet)) with
    | .ja => .belassen
    | .nein => if verlangtVernichtung then .vernichten else .aufbewahren
    | .offen => .offen

/-! ## § 89: Schreiben -/

/-- § 89 Abs 1: Schreiben im allgemeinen nur in der Freizeit; in dringenden Fällen auch während der Arbeitszeit.
@key p89/abs1/satz1
@key p89/abs1/satz2 -/
def schreibenErlaubt (inDerFreizeit : Bool) (dringenderFall : Wertung) : Folge :=
  if inDerFreizeit then .besteht else Folge.wenn dringenderFall

/-- § 89 Abs 2: Schreibzeug ist zur Verfügung zu stellen. Briefpapier nur, soweit der Gefangene auch unter Heranziehung der sonst nicht verfügbaren Gelder keines hat, in angemessenem Umfang.
@key p89/abs2 -/
def briefpapierZurVerfuegungStellen (verfuegtAuchMitSonstNichtVerfuegbarenGeldern : Wertung) : Folge :=
  Folge.wenn (Wertung.nicht verfuegtAuchMitSonstNichtVerfuegbarenGeldern)

/-- § 89 Abs 2: Schreibzeug für Briefe und Eingaben. -/
def schreibzeugZurVerfuegungStellen (fuerBriefeOderEingaben : Bool) : Folge := Folge.wenn (Wertung.ofBool fuerBriefeOderEingaben)

/-! ## § 90b: Stellen, verschlossene Schreiben -/

/-- Adressat oder Absender. -/
inductive Stelle where
  /-- Bundespräsident, Mitglied der Bundesregierung, inländischer allgemeiner Vertretungskörper, Gericht oder Behörde, Volksanwaltschaft oder ein Angehöriger einer dieser Stellen. -/
  | inlaendischeOeffentlicheStelle
  /-- Europäisches Parlament, Rat der Europäischen Union oder Gerichtshof (im Wortlaut der ‚Europäischen Gemeinschaften‘); öffentliche Stelle erst ab 1. Oktober 2002. -/
  | organDerEuropaeischenUnion
  /-- Europäische Kommission: schon vor dem 1. Oktober 2002 genannt. -/
  | europaeischeKommission
  /-- EGMR oder Ausschuss gegen Folter. -/
  | egmrOderFolterausschuss
  /-- Internationales Gericht oder Internationaler Strafgerichtshof. -/
  | internationalesGericht
  /-- Konsularische Vertretung; `heimatstaat`: die des Heimatstaates des Gefangenen. -/
  | konsulat (heimatstaat : Bool)
  /-- Rechtsanwalt, Notar, Verteidiger oder Wirtschaftstreuhänder. -/
  | rechtsbeistand
  /-- Bewährungshelfer des Gefangenen, Dienst- oder Geschäftsstelle für Bewährungshilfe oder eine mit ihr betraute Vereinigung. -/
  | bewaehrungshilfe
  /-- Allgemein anerkannte Vereinigung zur Beratung von Angehörigen und Entlassenenbetreuung. -/
  | anerkannteBeratungsstelle
  /-- Durch Verordnung zur Betreuungsstelle erklärte Einrichtung. -/
  | verordnungsstelle
  | sonstige
  deriving DecidableEq, Repr

/-- Gruppen nach § 90b Abs 4 bis 6. -/
inductive Gruppe where
  | oeffentlicheStelle
  | rechtsbeistand
  | betreuungsstelle
  | sonstige
  deriving DecidableEq, Repr

/-- § 90b Abs 4 bis 6: Einordnung; die konsularische Vertretung zählt nur bei ausländischen Gefangenen und für ihren Heimatstaat. EU-Organe außer der Kommission und internationale Gerichte erst ab 1. Oktober 2002 (§ 181 Abs 11), die Verordnungsstellen erst ab 1. November 2026; vor 1994 keine Antwort.
@key p90b/abs4/satz1
@key p90b/abs4/z1
@key p90b/abs4/z1a
@key p90b/abs4/z2
@key p90b/abs4/z2a
@key p90b/abs4/z3
@key p90b/abs5
@key p90b/abs6/satz1
@key p90b/abs6/z1
@key p90b/abs6/z2
@key p90b/abs6/s1 -/
def gruppe (tag : Datum) (auslaendischerGefangener : Bool) (s : Stelle) : Option Gruppe :=
  (AustrianLawLean.StVG.Geltung.fassung standP90b tag).map (fun f =>
    match s with
    | .inlaendischeOeffentlicheStelle | .europaeischeKommission | .egmrOderFolterausschuss => .oeffentlicheStelle
    | .organDerEuropaeischenUnion | .internationalesGericht =>
      if Datum.lt tag ⟨2002, 10, 1⟩ then .sonstige else .oeffentlicheStelle
    | .konsulat h => if auslaendischerGefangener && h then .oeffentlicheStelle else .sonstige
    | .rechtsbeistand => .rechtsbeistand
    | .bewaehrungshilfe | .anerkannteBeratungsstelle => .betreuungsstelle
    | .verordnungsstelle => if f = .alt then .sonstige else .betreuungsstelle
    | .sonstige => .sonstige)

/-- Richtung des Schreibens. -/
inductive Richtung where
  | ausgehend
  | eingehend
  deriving DecidableEq, Repr

/-- Die Verdachtsgründe. -/
structure Verdacht where
  /-- Begründeter und nicht auf andere Weise überprüfbarer Verdacht einer unerlaubten Sendung von Geld oder Gegenständen (Abs 2). -/
  unerlaubteSendung : Wertung
  /-- Abs 3 Z 2 lit a: falscher Absender. -/
  falscherAbsender : Wertung
  /-- lit b: Gefahr für die Sicherheit der Anstalt. -/
  gefahrFuerDieAnstalt : Wertung
  /-- lit c: gerichtlich strafbare Handlung oder Vorbereitung. -/
  strafbarerInhalt : Wertung
  deriving DecidableEq, Repr

/-- § 90b Abs 1: Darf verschlossen zur Absendung gegeben werden? Nur an die drei Gruppen und mit zutreffender Angabe des Absenders.
@key p90b/abs1 -/
def verschlossenAbsenden (g : Gruppe) (absenderZutreffendAngegeben : Bool) : Folge :=
  if g = .sonstige then .ausgeschlossen else Folge.wenn (Wertung.ofBool absenderZutreffendAngegeben)

/-- Ob § 90b überhaupt gilt: eingehende Schreiben der drei Gruppen und ausgehende mit zutreffendem Absender an sie. -/
def nachParagraph90b (g : Gruppe) (r : Richtung) (absenderZutreffend : Bool) : Bool :=
  g != .sonstige && (r == .eingehend || absenderZutreffend)

/-- § 90b Abs 2 und 3: Darf das Schreiben geöffnet werden? Sonst gilt § 90 und § 90b antwortet nicht.
@key p90b/abs2
@key p90b/abs3/satz1
@key p90b/abs3/z1
@key p90b/abs3/z2/satz1
@key p90b/abs3/z2/lita
@key p90b/abs3/z2/litb
@key p90b/abs3/z2/litc
@key p90b/abs3/s1/satz1 -/
def oeffnen (g : Gruppe) (r : Richtung) (absenderZutreffend inGegenwartDesGefangenen : Bool) (v : Verdacht) : Folge :=
  if !nachParagraph90b g r absenderZutreffend then .nichtGeregelt
  else
    let gruende : Wertung :=
      if g == .oeffentlicheStelle && r == .ausgehend then v.unerlaubteSendung
      else Wertung.oder v.unerlaubteSendung (Wertung.oder v.falscherAbsender (Wertung.oder v.gefahrFuerDieAnstalt v.strafbarerInhalt))
    Folge.nurWenn (Wertung.und (Wertung.ofBool inGegenwartDesGefangenen) gruende)

/-- Darf das Schreiben gelesen werden? Für die Schreiben des § 90b Abs 3 nach dessen Schlussteil Satz 2 (nur bei Gefahr für die Anstalt oder strafbarem Inhalt); für ausgehende Schreiben an öffentliche Stellen nach beiden Lesarten (Dateikopf, `offen`, wo sie sich trennen); sonst nach § 90 (`nachParagraph90`, etwa `lesenNachParagraph90Abs1`).
@key p90b/abs3/s1/satz2 -/
def lesen (g : Gruppe) (r : Richtung) (absenderZutreffend : Bool) (v : Verdacht) (nachParagraph90 : Folge) : Folge :=
  if !nachParagraph90b g r absenderZutreffend then nachParagraph90
  else if g == .oeffentlicheStelle && r == .ausgehend then
    (match nachParagraph90 with | .ausgeschlossen => .ausgeschlossen | _ => .offen)
  else Folge.nurWenn (Wertung.oder v.gefahrFuerDieAnstalt v.strafbarerInhalt)

/-- § 90b Abs 3 Schlussteil Satz 2 zweiter Halbsatz: Bestätigt sich beim Lesen der Verdacht, ist das Schreiben zurückzuhalten. -/
def nachLesenZurueckhalten (gelesen : Bool) (verdachtBestaetigt : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool gelesen) verdachtBestaetigt)

/-! ## § 90: Überwachung der übrigen Schreiben -/

/-- § 90 Abs 1 Satz 1: Überwacht wird im allgemeinen nur, soweit es nötig ist, unerlaubte Sendungen von Geld oder Gegenständen zurückzuhalten.
@key p90/abs1/satz1 -/
def ueberwachenZulaessig (noetigFuerGeldUndGegenstaende : Wertung) : Folge := Folge.nurWenn noetigFuerGeldUndGegenstaende

/-- § 90 Abs 1 Satz 2: Lesen durch den Anstaltsleiter oder einen bestimmten Bediensteten: stichprobenweise, wegen psychiatrischer, psychotherapeutischer oder psychologischer Betreuung oder wegen Verdachts eines Falls des § 90a.
@key p90/abs1/satz2 -/
def lesenNachParagraph90Abs1 (anstaltsleiterOderBestimmt stichprobe : Bool) (betreuungErfordertEs verdachtNachParagraph90a : Wertung) : Folge :=
  Folge.wenn (Wertung.und (Wertung.ofBool anstaltsleiterOderBestimmt)
    (Wertung.oder (Wertung.ofBool stichprobe) (Wertung.oder betreuungErfordertEs verdachtNachParagraph90a)))

/-- Lesen eines bestimmten Schreibens nach § 90 Abs 1 Satz 2, soweit § 90b nichts anderes bestimmt: dieselbe Antwort wie `lesen`. -/
def lesenNachParagraph90 (g : Gruppe) (r : Richtung) (absenderZutreffend : Bool) (v : Verdacht) (anstaltsleiterOderBestimmt stichprobe : Bool)
    (betreuungErfordertEs verdachtNachParagraph90a : Wertung) : Folge :=
  lesen g r absenderZutreffend v (lesenNachParagraph90Abs1 anstaltsleiterOderBestimmt stichprobe betreuungErfordertEs verdachtNachParagraph90a)

/-- **Eine Antwort je Schreiben:** `lesenNachParagraph90` rechnet für jedes Schreiben dasselbe wie `lesen` mit dem Ergebnis des § 90 Abs 1 Satz 2 (entfaltet die Definition). -/
theorem stvgLesenEineAntwort (g : Gruppe) (r : Richtung) (a : Bool) (v : Verdacht) (l s : Bool) (b d : Wertung) :
    lesenNachParagraph90 g r a v l s b d = lesen g r a v (lesenNachParagraph90Abs1 l s b d) := rfl

/-- Für alle Schreiben des § 90b Abs 3 (Rechtsbeistände, Betreuungsstellen, eingehende Behördenpost) zählen nur Gefahr und strafbarer Inhalt, nicht Stichprobe oder Betreuung. -/
theorem stvgLesenEinheitlich (g : Gruppe) (r : Richtung) (a : Bool) (v : Verdacht) (l s : Bool) (b d : Wertung)
    (h : nachParagraph90b g r a = true) (hg : ¬(g = .oeffentlicheStelle ∧ r = .ausgehend)) :
    lesenNachParagraph90 g r a v l s b d = Folge.nurWenn (Wertung.oder v.gefahrFuerDieAnstalt v.strafbarerInhalt) := by
  cases g <;> cases r <;> simp_all [lesenNachParagraph90, lesen, nachParagraph90b]

/-- Ausgehende Schreiben an öffentliche Stellen: ohne Grund nach § 90 gelesen wird nicht, sonst ist es offen. -/
theorem stvgLesenBehoerdenpost (v : Verdacht) (l s : Bool) (b d : Wertung) :
    lesenNachParagraph90 .oeffentlicheStelle .ausgehend true v l s b d
      = (match lesenNachParagraph90Abs1 l s b d with | .ausgeschlossen => .ausgeschlossen | _ => .offen) := by
  simp [lesenNachParagraph90, lesen, nachParagraph90b]

/-- § 90 Abs 2 Satz 1: Der Inhalt eines gelesenen Schreibens darf anderen nicht bekannt werden, außer er ist zurückzuhalten oder die Betreuung erfordert es.
@key p90/abs2/satz1 -/
def inhaltGeheimZuHalten (zurueckzuhaltenNachParagraph90a betreuungErfordertKenntnis : Wertung) : Folge :=
  Folge.wenn (Wertung.nicht (Wertung.oder zurueckzuhaltenNachParagraph90a betreuungErfordertKenntnis))

/-! ## § 90a: Zurückhalten -/

/-- § 90a Abs 1: Gründe des Zurückhaltens.
@key p90a/abs1 -/
def zurueckhalten (nichtAbsendbarOderNichtAusfolgbar gegenZweckeDesVollzugs strafbarerTatbestand vorbereitungEinerStraftat : Wertung) : Folge :=
  Folge.wenn (Wertung.oder nichtAbsendbarOderNichtAusfolgbar (Wertung.oder gegenZweckeDesVollzugs (Wertung.oder strafbarerTatbestand vorbereitungEinerStraftat)))

/-- § 90a Abs 2 Satz 1: Das Zurückhalten ist dem Gefangenen unverzüglich mitzuteilen.
@key p90a/abs2/satz1 -/
def mitteilungAnGefangenen (zurueckgehalten : Bool) : Folge := Folge.wenn (Wertung.ofBool zurueckgehalten)

/-- § 90a Abs 2 Satz 1: Bei Schreiben an oder von den Stellen des § 90b Abs 4 bis 6 auch der Stelle. -/
def mitteilungAnDieStelle (zurueckgehalten : Bool) (g : Gruppe) : Folge := Folge.wenn (Wertung.ofBool (zurueckgehalten && g != .sonstige))

/-- § 90a Abs 2 Satz 2: Die Mitteilung darf unterbleiben, solange sie den Zweck beeinträchtigen würde, oder wenn das Schreiben der Überwachung entzogen werden sollte (nicht in den Fällen des § 90b Abs 1).
@key p90a/abs2/satz2 -/
def mitteilungDarfUnterbleiben (zweckWuerdeBeeintraechtigt ueberwachungSollteUmgangenWerden : Wertung) (verschlossenNachParagraph90bAbs1 : Bool) : Folge :=
  Folge.wenn (Wertung.oder zweckWuerdeBeeintraechtigt (Wertung.und ueberwachungSollteUmgangenWerden (Wertung.ofBool (!verschlossenNachParagraph90bAbs1))))

/-- § 90a Abs 2 Satz 3: Einwandfreie Teile eines eingegangenen, wegen seines Inhalts angehaltenen Schreibens sind bekanntzugeben oder auszuhändigen.
@key p90a/abs2/satz3 -/
def einwandfreieTeileAushaendigen (eingegangen wegenInhaltsAngehalten einwandfreierTeil : Bool) : Folge :=
  Folge.wenn (Wertung.ofBool (eingegangen && wegenInhaltsAngehalten && einwandfreierTeil))

/-- § 90a Abs 3: Bei der Entlassung auszuhändigen, soweit nicht ein Gebrauch zu einer gerichtlich strafbaren Handlung zu befürchten ist.
@key p90a/abs3 -/
def beiEntlassungAushaendigen (zurueckgehalten : Bool) (strafbarerGebrauchZuBefuerchten : Wertung) : Folge :=
  if zurueckgehalten then Folge.wenn (Wertung.nicht strafbarerGebrauchZuBefuerchten) else .nichtGeregelt

/-! ## § 92: Postgebühren -/

/-- § 92 Abs 1 Satz 1: Abgesendet wird nur bei entrichteter Gebühr.
@key p92/abs1/satz1 -/
def absendenNurBeiEntrichteterGebuehr (entrichtet : Bool) : Folge := Folge.nurWenn (Wertung.ofBool entrichtet)

/-- Wer die Postgebühren trägt. -/
inductive Gebuehrentraeger where
  | gefangener
  | bund
  | offen
  deriving DecidableEq, Repr

/-- § 92 Abs 1 Satz 2 mit Abs 3 Satz 2: Die Gebühren trägt der Gefangene, außer er ist ohne sein Verschulden nicht imstande, sie zu bestreiten; dann der Bund.
@key p92/abs1/satz2 -/
def postgebuehrenTraeger (ohneVerschuldenNichtImstande : Wertung) : Gebuehrentraeger :=
  match ohneVerschuldenNichtImstande with
  | .ja => .bund
  | .nein => .gefangener
  | .offen => .offen

/-- § 92 Abs 2: Eingehende Sendungen mit Gebühren nur, wenn der Gefangene aufkommt.
@key p92/abs2 -/
def annahmeGebuehrenpflichtigerSendung (gefangenerKommtAuf : Bool) : Folge := Folge.nurWenn (Wertung.ofBool gefangenerKommtAuf)

/-- § 92 Abs 3 Satz 2: Wer ohne sein Verschulden nicht zahlen kann, für den trägt der Bund; die erlaubten Gelder stehen in Abs 3 Satz 1 (`StVG.FreizeitGegenstaende.darfGelderVerwenden`).
@key p92/abs3/satz2 -/
def bundTraegtPostgebuehren (ohneVerschuldenNichtImstande : Wertung) : Folge := Folge.wenn ohneVerschuldenNichtImstande

/-! ## Grenzfälle -/

/-- § 90b: alle Gruppen und Richtungen: wann darf geöffnet und gelesen werden. -/
theorem stvgBriefOeffnenTabelle :
    let nur : Verdacht := ⟨.nein, .ja, .nein, .nein⟩
    let sendung : Verdacht := ⟨.ja, .nein, .nein, .nein⟩
    let gefahr : Verdacht := ⟨.nein, .nein, .ja, .nein⟩
    let straftat : Verdacht := ⟨.nein, .nein, .nein, .ja⟩
    let keiner : Verdacht := ⟨.nein, .nein, .nein, .nein⟩
    oeffnen .oeffentlicheStelle .ausgehend true true sendung = .nichtAusgeschlossen
      ∧ oeffnen .oeffentlicheStelle .ausgehend true true nur = .ausgeschlossen ∧ oeffnen .oeffentlicheStelle .ausgehend true true gefahr = .ausgeschlossen
      ∧ oeffnen .oeffentlicheStelle .eingehend true true nur = .nichtAusgeschlossen ∧ oeffnen .oeffentlicheStelle .eingehend true true gefahr = .nichtAusgeschlossen
      ∧ oeffnen .rechtsbeistand .ausgehend true true nur = .nichtAusgeschlossen ∧ oeffnen .rechtsbeistand .eingehend true true straftat = .nichtAusgeschlossen
      ∧ oeffnen .betreuungsstelle .ausgehend true true sendung = .nichtAusgeschlossen ∧ oeffnen .betreuungsstelle .eingehend true true keiner = .ausgeschlossen
      ∧ oeffnen .rechtsbeistand .eingehend true false straftat = .ausgeschlossen
      ∧ oeffnen .rechtsbeistand .ausgehend false true straftat = .nichtGeregelt ∧ oeffnen .sonstige .eingehend true true straftat = .nichtGeregelt
      ∧ lesen .oeffentlicheStelle .ausgehend true gefahr .besteht = .offen ∧ lesen .oeffentlicheStelle .ausgehend true gefahr .ausgeschlossen = .ausgeschlossen
      ∧ lesen .oeffentlicheStelle .eingehend true gefahr .ausgeschlossen = .nichtAusgeschlossen
      ∧ lesen .rechtsbeistand .ausgehend true straftat .ausgeschlossen = .nichtAusgeschlossen ∧ lesen .rechtsbeistand .eingehend true sendung .besteht = .ausgeschlossen
      ∧ lesen .betreuungsstelle .eingehend true nur .besteht = .ausgeschlossen ∧ lesen .sonstige .eingehend true gefahr .besteht = .besteht
      ∧ lesen .rechtsbeistand .ausgehend false keiner .besteht = .besteht
      ∧ lesenNachParagraph90 .rechtsbeistand .eingehend true keiner true true .nein .nein = .ausgeschlossen
      ∧ lesenNachParagraph90 .sonstige .eingehend true keiner true true .nein .nein = .besteht
      ∧ verschlossenAbsenden .oeffentlicheStelle true = .besteht ∧ verschlossenAbsenden .rechtsbeistand false = .ausgeschlossen
      ∧ verschlossenAbsenden .betreuungsstelle true = .besteht ∧ verschlossenAbsenden .sonstige true = .ausgeschlossen
      ∧ nachLesenZurueckhalten true .ja = .besteht ∧ nachLesenZurueckhalten true .nein = .ausgeschlossen ∧ nachLesenZurueckhalten false .ja = .ausgeschlossen
      ∧ gruppe ⟨2026, 12, 1⟩ true (.konsulat true) = some .oeffentlicheStelle ∧ gruppe ⟨2026, 12, 1⟩ false (.konsulat true) = some .sonstige
      ∧ gruppe ⟨2026, 12, 1⟩ true (.konsulat false) = some .sonstige ∧ gruppe ⟨2026, 12, 1⟩ false .organDerEuropaeischenUnion = some .oeffentlicheStelle
      ∧ gruppe ⟨2002, 9, 30⟩ false .organDerEuropaeischenUnion = some .sonstige ∧ gruppe ⟨2002, 10, 1⟩ false .organDerEuropaeischenUnion = some .oeffentlicheStelle
      ∧ gruppe ⟨2002, 9, 30⟩ false .internationalesGericht = some .sonstige ∧ gruppe ⟨2002, 10, 1⟩ false .internationalesGericht = some .oeffentlicheStelle
      ∧ gruppe ⟨2002, 9, 30⟩ false .europaeischeKommission = some .oeffentlicheStelle
      ∧ gruppe ⟨1993, 12, 31⟩ false .rechtsbeistand = none ∧ gruppe ⟨1994, 1, 1⟩ false .rechtsbeistand = some .rechtsbeistand
      ∧ gruppe ⟨2026, 12, 1⟩ false .anerkannteBeratungsstelle = some .betreuungsstelle
      ∧ gruppe ⟨2026, 10, 31⟩ false .verordnungsstelle = some .sonstige ∧ gruppe ⟨2026, 11, 1⟩ false .verordnungsstelle = some .betreuungsstelle := by decide +kernel

/-- § 86, § 87 und § 89: Verbote, Videotelefonie, Umfang, Sprache, Verbleib. -/
theorem stvgBriefUeberwachungGrenzen :
    verkehrErlaubt ⟨2026, 10, 31⟩ .videotelefonie = some .nichtGeregelt ∧ verkehrErlaubt ⟨2026, 11, 1⟩ .videotelefonie = some .besteht
      ∧ verkehrErlaubt ⟨2026, 10, 31⟩ .besuch = some .besteht
      ∧ verkehrErlaubt ⟨1993, 12, 31⟩ .schriftlich = none ∧ verkehrErlaubt ⟨1994, 1, 1⟩ .schriftlich = some .besteht
      ∧ zuUntersagen ⟨2026, 12, 1⟩ .besuch .ja .nein = some .besteht ∧ zuUntersagen ⟨2026, 12, 1⟩ .besuch .nein .ja = some .besteht
      ∧ zuUntersagen ⟨2026, 12, 1⟩ .schriftlich .nein .nein = some .ausgeschlossen ∧ zuUntersagen ⟨2026, 10, 31⟩ .videotelefonie .ja .nein = some .nichtGeregelt
      ∧ zuUntersagen ⟨1993, 12, 31⟩ .besuch .ja .nein = none
      ∧ formErfuellt .ja .ja .ja = .nichtAusgeschlossen ∧ formErfuellt .nein .ja .ja = .ausgeschlossen ∧ formErfuellt .ja .nein .ja = .ausgeschlossen
      ∧ formErfuellt .ja .ja .nein = .ausgeschlossen
      ∧ briefrechtOhneBeschraenkung .nein = .besteht ∧ briefrechtOhneBeschraenkung .ja = .ausgeschlossen
      ∧ aushaendigungDurch true false = .nichtAusgeschlossen ∧ aushaendigungDurch false false = .ausgeschlossen
      ∧ ohneVerzugAuszuhaendigen true true = .besteht ∧ ohneVerzugAuszuhaendigen false true = .ausgeschlossen
      ∧ umfangsbeschraenkung .ja .nein .nein .nein = .besteht ∧ umfangsbeschraenkung .ja .ja .nein .nein = .ausgeschlossen
      ∧ umfangsbeschraenkung .ja .nein .ja .nein = .ausgeschlossen ∧ umfangsbeschraenkung .ja .nein .nein .ja = .ausgeschlossen
      ∧ umfangsbeschraenkung .nein .nein .nein .nein = .ausgeschlossen
      ∧ spracheZulaessig true false = .nichtAusgeschlossen ∧ spracheZulaessig false true = .nichtAusgeschlossen ∧ spracheZulaessig false false = .nichtGeregelt
      ∧ fremdspracheZulaessig .ja .nein .nein = .besteht ∧ fremdspracheZulaessig .nein .ja .ja = .besteht ∧ fremdspracheZulaessig .nein .ja .nein = .ausgeschlossen
      ∧ briefNachEinerWoche 6 false true .ja .ja = .belassen ∧ briefNachEinerWoche 7 false true .ja .ja = .offen
      ∧ briefNachEinerWoche 8 true true .nein .nein = .belassen ∧ briefNachEinerWoche 8 true true .ja .nein = .vernichten
      ∧ briefNachEinerWoche 8 false false .nein .nein = .aufbewahren
      ∧ schreibenErlaubt true .nein = .besteht ∧ schreibenErlaubt false .ja = .besteht ∧ schreibenErlaubt false .nein = .ausgeschlossen
      ∧ briefpapierZurVerfuegungStellen .nein = .besteht ∧ briefpapierZurVerfuegungStellen .ja = .ausgeschlossen
      ∧ schreibzeugZurVerfuegungStellen true = .besteht ∧ schreibzeugZurVerfuegungStellen false = .ausgeschlossen := by decide +kernel

/-- §§ 90, 90a: Lesen, Geheimhaltung, Zurückhalten, Mitteilung. -/
theorem stvgBriefZurueckhaltenGrenzen :
    ueberwachenZulaessig .nein = .ausgeschlossen ∧ ueberwachenZulaessig .ja = .nichtAusgeschlossen
      ∧ lesenNachParagraph90Abs1 true true .nein .nein = .besteht ∧ lesenNachParagraph90Abs1 false true .nein .nein = .ausgeschlossen
      ∧ lesenNachParagraph90Abs1 true false .ja .nein = .besteht ∧ lesenNachParagraph90Abs1 true false .nein .ja = .besteht
      ∧ lesenNachParagraph90Abs1 true false .nein .nein = .ausgeschlossen
      ∧ inhaltGeheimZuHalten .nein .nein = .besteht ∧ inhaltGeheimZuHalten .ja .nein = .ausgeschlossen ∧ inhaltGeheimZuHalten .nein .ja = .ausgeschlossen
      ∧ zurueckhalten .ja .nein .nein .nein = .besteht ∧ zurueckhalten .nein .ja .nein .nein = .besteht ∧ zurueckhalten .nein .nein .ja .nein = .besteht
      ∧ zurueckhalten .nein .nein .nein .ja = .besteht ∧ zurueckhalten .nein .nein .nein .nein = .ausgeschlossen
      ∧ mitteilungAnGefangenen true = .besteht ∧ mitteilungAnGefangenen false = .ausgeschlossen
      ∧ mitteilungAnDieStelle true .rechtsbeistand = .besteht ∧ mitteilungAnDieStelle true .sonstige = .ausgeschlossen
      ∧ mitteilungAnDieStelle false .rechtsbeistand = .ausgeschlossen
      ∧ mitteilungDarfUnterbleiben .ja .nein false = .besteht ∧ mitteilungDarfUnterbleiben .nein .ja false = .besteht
      ∧ mitteilungDarfUnterbleiben .nein .ja true = .ausgeschlossen ∧ mitteilungDarfUnterbleiben .nein .nein false = .ausgeschlossen
      ∧ einwandfreieTeileAushaendigen true true true = .besteht ∧ einwandfreieTeileAushaendigen false true true = .ausgeschlossen
      ∧ beiEntlassungAushaendigen true .nein = .besteht ∧ beiEntlassungAushaendigen true .ja = .ausgeschlossen
      ∧ beiEntlassungAushaendigen false .nein = .nichtGeregelt := by decide

/-- § 92: Gebühren. -/
theorem stvgPostGrenzen :
    absendenNurBeiEntrichteterGebuehr true = .nichtAusgeschlossen ∧ absendenNurBeiEntrichteterGebuehr false = .ausgeschlossen
      ∧ annahmeGebuehrenpflichtigerSendung true = .nichtAusgeschlossen ∧ annahmeGebuehrenpflichtigerSendung false = .ausgeschlossen
      ∧ bundTraegtPostgebuehren .ja = .besteht ∧ bundTraegtPostgebuehren .nein = .ausgeschlossen
      ∧ postgebuehrenTraeger .ja = .bund ∧ postgebuehrenTraeger .nein = .gefangener ∧ postgebuehrenTraeger .offen = .offen := by decide

end AustrianLawLean.StVG.Briefverkehr
