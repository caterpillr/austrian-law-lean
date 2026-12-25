import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.ZPO.Beweisaufnahme276
import AustrianLawLean.ZPO.ZeugnisVerweigerung320
import AustrianLawLean.ZPO.Parteienvortraege176
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Folgen des Ausbleibens, Fristen zur Vernehmung und Beeidigung des Zeugen (§§ 333 bis 338 ZPO)

Das Modul erfasst die Folgen des Ausbleibens eines ordnungsmäßig geladenen Zeugen: Kostenersatz, neuerliche Ladung mit Ordnungsstrafe, Verdoppelung und Vorführung bei wiederholtem Ausbleiben, Aufhebung bei nachträglicher Entschuldigung und die Schadenshaftung (§ 333), die Frist von vierzehn Tagen für die Feststellung der Kosten (§ 334), die Frist zur Wiederholung einer vergeblichen Vernehmung samt Präklusion (§ 335), die Fälle, in denen der Zeuge nicht beeidet werden darf, und den Verzicht auf die Beeidigung (§ 336), die Beeidigung vor der Abhörung samt Vorbehalt des Nacheides (§ 337) und die Erinnerung an die Wahrheitspflicht sowie das Unterbleiben und die nachträgliche Anordnung der Beeidigung (§ 338). Wo der Text einen unbestimmten Begriff nennt (ordnungsmäßig, genügende Entschuldigung, zu besorgen, mangelnde Verstandesreife), steht eine **Wertung** mit offenem Ausgang; wo er schweigt, antwortet das Modell `nichtGeregelt`. Die Vierzehn-Tage-Frist des § 334 rechnet mit dem Kalender der Grundlagen (`tagesfristEnde`, § 125 Abs 1, § 126 Abs 2); Beträge sind in Cent gerechnet; das vierzehnte Lebensjahr (§ 336 Abs 1) wird in beiden Lesarten des Wortes „zurückgelegt“ gerechnet, am Geburtstag bleibt es offen.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 333 (`NOR12020469`), § 334 (`NOR12020470`), § 335 (`NOR12020471`), § 336 (`NOR12020472`), § 337 (`NOR12020473`), § 338 (`NOR12020474`).

Zitate:
* **§ 333 ZPO:**
  * § 333 Abs 1 Satz 1: „Gegen einen ordnungsmäßig geladenen Zeugen, welcher bei der zur Vernehmung bestimmten Tagsatzung ohne genügende Entschuldigung nicht erscheint, ist durch das erkennende Gericht oder durch den beauftragen oder ersuchten Richter die Verpflichtung zum Ersatze aller durch sein Ausbleiben verursachten Kosten durch Beschluss auszusprechen; außerdem ist der Zeuge unter gleichzeitiger Verhängung einer Ordnungsstrafe neuerlich zu laden.“
  * § 333 Abs 1 Satz 2: „Im Falle wiederholten Ausbleibens ist die Ordnungsstrafe innerhalb des gesetzlichen Ausmaßes zu verdoppeln und die zwangsweise Vorführung des Zeugen anzuordnen.“
  * § 333 Abs 2: „Erfolgt nachträglich eine genügende Entschuldigung des Nichterscheinens, so sind die wider den Zeugen verhängten Ordnungsstrafen wieder aufzuheben; außerdem können dem Zeugen die zum Ersatze auferlegten Kosten ganz oder theilweise erlassen werden.“
  * § 333 Abs 3: „Der ungehorsame Zeuge haftet überdies für allen den Parteien durch die ihm zur Last fallende Vereitlung oder Verzögerung der Beweisführung verursachten Schaden.“
* **§ 334 ZPO:**
  * § 334 Satz 1: „Die Feststellung der vom Zeugen in den Fällen der §§.“
  * § 334 Satz 2: „326 und 333 zu ersetzenden Kosten muss unter Vorlage des Kostenverzeichnisses bei sonstigem Ausschlusse binnen vierzehn Tagen nach Rechtskraft des Beschlusses angesucht werden, durch welchen der Zeuge zum Kostenersatze verpflichtet wurde.“
  * § 334 Satz 3: „Dem beauftragten oder ersuchten Richter obliegt die Feststellung des Kostenbetrages nur dann, wenn er nach den Bestimmungen dieses Gesetzes die Verpflichtung zum Kostenersatze auszusprechen berufen war.“
* **§ 335 ZPO:**
  * § 335 Abs 1 Satz 1: „Wenn die Vernehmung eines Zeugen vergeblich versucht wurde und zu besorgen ist, dass Wiederholungen des Versuches zu neuer Verzögerung des Processes führen würden, so hat das erkennende Gericht auf Antrag für diese Beweisaufnahme eine Frist zu bestimmen, nach deren fruchtlosem Ablaufe die Verhandlung auf Antrag einer der Parteien ohne Rücksicht auf den mittels dieses Zeugen angebotenen Beweis fortzusetzen ist.“
  * § 335 Abs 1 Satz 2: „Die Bestimmung der Frist steht auch dann dem erkennenden Gerichte zu, wenn die Vernehmung des Zeugen durch einen beauftragten oder ersuchten Richter stattfinden soll.“
  * § 335 Abs 1 Satz 3: „Vor der Entscheidung über den Antrag ist der Gegner des Antragstellers zu hören.“
  * § 335 Abs 2 Satz 1: „In Betreff der nachträglichen Vernehmung des Zeugen hat die Vorschrift des §.“
  * § 335 Abs 2 Satz 2: „279 Absatz 2, zu gelten.“
* **§ 336 ZPO:**
  * § 336 Abs 1: „Zeugen, welche wegen einer falschen Beweisaussage verurtheilt worden sind, oder welche zur Zeit ihrer Abhörung das vierzehnte Lebensjahr noch nicht zurückgelegt haben, endlich Personen, welche wegen mangelnder Verstandesreife oder wegen Verstandesschwäche von dem Wesen und der Bedeutung des Eides keine genügende Vorstellung haben, dürfen nicht beeidet werden.“
  * § 336 Abs 2: „Das Gericht kann die Beeidigung eines Zeugen unterlassen, wenn keine der Parteien vor der Beendigung der Vernehmung des Zeugen die Beeidigung beantragt.“
  * § 336 Abs 3: „Die unrechtmäßige Verweigerung des Eides zieht dieselben Folgen wie die ungerechtfertigte Verweigerung der Aussage nach sich.“
* **§ 337 ZPO:**
  * § 337 Abs 1 Satz 1: „Der Zeuge ist vor seiner Abhörung zu beeiden.“
  * § 337 Abs 1 Satz 2: „Zur Aufklärung über die persönlichen Verhältnisse des Zeugen, über die Zulässigkeit seiner Abhörung oder Beeidigung und über den Umstand, ob er eine für die Ermittlung des Sachverhaltes dienliche Aussage abzulegen vermöge, kann jedoch vor der Beeidigung des Zeugen eine Befragung desselben vorgenommen werden.“
  * § 337 Abs 2 Satz 1: „Auf Grund dieser Befragung kann das Gericht nach Anhörung der Parteien beschließen, dass die Abhörung des Zeugen zu unterbleiben habe, oder es kann sich vorbehalten, über die Beeidigung des Zeugen erst nach erfolgter Abhörung desselben Beschluss zu fassen.“
  * § 337 Abs 2 Satz 2: „Der beauftragte oder ersuchte Richter muß in jedem Falle die Abhörung des Zeugen vornehmen; er kann jedoch die Entscheidung über die Beeidigung des Zeugen bis nach erfolgter Abhörung aufschieben oder dieselbe dem erkennenden Gerichte vorbehalten.“
  * § 337 Abs 3 Satz 1: „Wenn sich ein Zeuge der Beantwortung von Fragen nicht entschlägt, hinsichtlich deren er die Aussage gemäß §.“
  * § 337 Abs 3 Satz 2: „321, Z 1 und 2, zu verweigern berechtigt wäre, kann sich das erkennende Gericht oder der die Vernehmung leitende beauftragte oder ersuchte Richter gleichfalls vorbehalten, über die Ablegung des Eides erst nach erfolgter Abhörung des Zeugen zu entscheiden.“
* **§ 338 ZPO:**
  * § 338 Abs 1: „In allen Fällen, in welchen erst nach Abhörung der Zeugen über die Beeidigung entschieden werden soll, ist der Zeuge vor der Abhörung an die Pflicht zur Angabe der Wahrheit, an die Heiligkeit und Bedeutung des vorbehaltenen Eides, sowie an die strafrechtlichen Folgen einer falschen Beweisaussage zu erinnern.“
  * § 338 Abs 2: „Nach Ablegung der Aussage kann mit Rücksicht auf die Unerheblichkeit derselben oder auf das ihr zukommende geringe Maß von Glaubwürdigkeit vom erkennenden Gerichte oder von dem die Vernehmung leitenden beauftragten oder ersuchten Richter ausgesprochen werden, dass die Beeidigung unterbleibe.“
  * § 338 Abs 3: „Wenn die Vernehmung durch einen beauftragten oder ersuchten Richter geschah, kann das erkennende Gericht nach Einlangen einer unbeeideten Zeugenaussage die nachträgliche Beeidigung derselben verfügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 333 (13 Treffer, 3 nicht abgefragt), § 334 (0 Treffer), § 335 (6 Treffer), § 336 (2), § 337 (3), § 338 (0). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 333, OGH **RS0036405** (`ECLI:AT:OGH0002:1989:RS0036405`, 5Ob541/89; 5Ob84/08a; 9Ob54/26w; 2026-06-25): »Die Prüfung und Ermittlung der von Amts wegen festzustellenden Tatsachen ist (wiewohl das Gericht auch hier nicht an die strengen Formen des Beweisverfahrens und an bestimmte Erkenntnisquellen gebunden ist und kraft der Inquisitionsmaxime die Möglichkeit und die Pflicht hat, ohne oder gegen allfällige Parteienanträge die erforderlichen Tatbestände festzustellen) von der Bescheinigung (Glaubhaftmachung) zu unterscheiden, die nur in den vom Gesetz ausdrücklich erwähnten Fällen zulässig ist.« Einordnung: Die von Amts wegen festzustellenden Tatsachen sind von der Bescheinigung zu unterscheiden, die nur in den ausdrücklich genannten Fällen zulässig ist; das Modell kennt die Entschuldigung als Wertung der Eingabe und modelliert die Art der Ermittlung nicht.
* § 333, OGH **RS0036270** (`ECLI:AT:OGH0002:1958:RS0036270`, 6Ob276/58; 2Ob564/58; 2Ob665/53; 3Ob2/56; 3Ob625/56; 1Ob491/49; 2Ob218/54; 2Ob628/57; 5Os413/57; 8Ob345/62; 5Ob340/62; 8Ob11/64; 5Ob82/64; 5Ob343/64; 4Ob70/64; 5Ob204/65; 5Ob324/65; 5Ob269/66; 5Ob53/67; 1Ob124/67; 6Ob155/67; 5Ob107/69; 2Ob185/69; 5Ob70/70; 5Ob71/70; 5Ob146/70; 6Ob332/71; 1Ob93/72; 5Ob215/72; 3Ob107/73; 1Ob195/73; 3Ob84/75; 7Ob140/75; 6Ob126/75; 4Ob609/75 (4Ob610/75); 1Ob507/76; 1Ob22/76; 8Ob148/76; 5Ob17/76; 8Ob120/77; 2Ob231/77; 6Ob545/78; 6Ob645/78; 1Ob685/79; 3Ob602/79; 2Ob176/80 (2Ob177/80); 2Ob121/81; 6Ob602/81; 4Ob101/81 (4Ob102/81); 1Ob14/83; 8Ob197/83; 6Ob564/84; 4Ob87/84; 5Ob353/87; 3Ob43/88; 1Ob636/89; 8Ob51/89; 3Ob520/91; 7Ob557/92; 5Ob118/92; 5Ob129/92; 7Ob513/93; 2Ob2256/96w; 4Ob2323/96p; 1Ob114/97i; 1Ob235/97h; 7Ob217/97f; 1Ob181/98v; 5Ob252/98i; 1Ob291/98w; 6Ob154/00s; 1Ob207/00y; 10Ob89/00m; 2Ob29/02g; 6Ob263/02y; 5Ob12/04g; 3Ob96/05x; 10Ob20/06y; 9Ob136/06z; 4Ob214/07k; 10Ob110/07k; 8Ob2/08i; 1Ob69/12x; 5Ob37/14y; 1Ob86/14z; 9Ob4/17d; 1Ob30/20y; 1Ob20/24h; 1Ob68/24t; 2024-05-27): »Gegen die Verhängung einer Ordnungsstrafe durch das Berufungsgericht oder Rekursgericht ist der Rekurs zulässig; die Wertgrenze des § 528 ZPO ist hier bedeutungslos.« Einordnung: Gegen die Verhängung einer Ordnungsstrafe durch das Berufungs- oder Rekursgericht ist der Rekurs zulässig, ohne Wertgrenze; Rechtsmittelfrage, modelliert in `Strafen220.rekursGegenStrafe` (dort allgemeiner gefasst).
* § 333, OGH **RS0038794** (`ECLI:AT:OGH0002:1981:RS0038794`, 5Ob680/81; 9Ob104/00k; 6Ob238/12m; 4Ob197/13v; 2014-02-27): »Die die Erscheinenspflicht und Aussagepflicht der Zeugen normierenden Vorschriften des zivilgerichtlichen und strafgerichtlichen Verfahrens sowie der Verfahren vor den Verwaltungsbehörden sind, wenn und insoweit es in diesen Verfahren (auch) um die Feststellung und Durchsetzung der Rechte einzelner geht, Schutzgesetze im Sinne des § 1311 ABGB. Daher zivilrechtlicher Haftung eines Zeugen, der in einem derartigen Verfahren ungerechtfertigt sein Erscheinen oder die Aussage verweigert, für den dadurch schuldhaft verursachten Schaden.« Einordnung: Die Vorschriften über Erscheinens- und Aussagepflicht sind Schutzgesetze im Sinne des § 1311 ABGB; ergänzt die Haftung nach Abs 3 um eine zivilrechtliche Grundlage; nicht modelliert (ABGB-Haftung, anderer Regelungsbereich).
* § 333, OLG Wien **RW0000759** (`ECLI:AT:OLG0009:2014:RW0000759`, 16R22/14v; 2014-02-21): »Die Verpflichtung des Zeugen zum Ersatz der durch sein unentschuldigtes Ausbleiben verursachten Kosten ist neben einer Ordnungsstrafe dann auszusprechen, wenn die Tagsatzung durch dieses Fernbleiben zur Gänze frustriert wurde oder die nächste Tagsatzung nur seiner Einvernahme diente. Wird eine nachträgliche Entschuldigung als ausreichend erachtet, kann ein auferlegter Kostenersatz ganz oder teilweise erlassen werden; verhängte Ordnungsstrafen sind aufzuheben. Es sind also unterschiedliche nachträgliche Entscheidungen zur Ordnungsstrafe und zum Kostenersatz möglich! Bezüglich der einem Zeugen gemäß § 333 ZPO auferlegten Kosten ist die unterlegene Partei solidarisch mit diesem Zeugen zum Kostenersatz verpflichtet.« Einordnung: Kostenersatz ist neben der Ordnungsstrafe auszusprechen, wenn die Tagsatzung durch das Fernbleiben zur Gänze frustriert wurde oder die nächste nur der Einvernahme diente (Verursachung als Wertung in `kostenersatzNachAusbleiben`); nachträglich sind die Entscheidungen zur Ordnungsstrafe und zum Kostenersatz getrennt möglich (`ordnungsstrafenAufzuheben`, `kostenerlassBefugt`). Die solidarische Haftung der unterlegenen Partei mit dem Zeugen für die Kosten ist Kostenersatzrecht zwischen den Parteien und nicht modelliert.
* § 333, OLG Linz **RL0000147** (`ECLI:AT:OLG0459:2013:RL0000147`, 3R145/13h; 2013-09-05): »Ein im Ausland aufhältiger Zeuge, der nicht österreichischer Staatsbürger ist, unterliegt wegen des Territorialitätsprinzips nicht der inländischen Gerichtsbarkeit. Das Gericht darf ihn zwar zu seiner Einvernahme laden; mangels einer (öffentlich-rechtlichen) Zeugenpflicht muss er aber nicht vor dem inländischen Gericht erscheinen. Das Nichtbefolgen der Ladung kann daher nach der inländischen Prozessordnung gegenüber dem Zeugen nicht sanktioniert werden. Das Gericht hat keine Möglichkeit, gemäß § 333 ZPO gegen den Zeugen ein Zwangsmittel, wozu auch der in § 333 Abs 1 ZPO geregelte Kostenersatz zählt, zu verhängen.« Einordnung: Ein im Ausland aufhältiger Zeuge, der nicht österreichischer Staatsbürger ist, unterliegt nicht der inländischen Gerichtsbarkeit; keine Zwangsmittel nach § 333 einschließlich des Kostenersatzes; modelliert in `zwangsmittelGegenZeugen`.
* § 333, LG für Zivilrechtssachen Wien **RWZ0000100** (`ECLI:AT:LG00003:2006:RWZ0000100`, 40R253/06m; 2006-12-13): »Der Vorname des Zeugen ist im Beweisanbot zwingend bekanntzugeben, zumal die Zwangsfolgen für das Ausbleiben eines ordnungsgemäß geladenen Zeugen nur dann anwendbar sind. Die Nichtladung jenes Zeugen stellt keine Mangelhaftigkeit des Verfahrens dar.« Einordnung: Der Vorname des Zeugen ist im Beweisanbot zwingend bekanntzugeben, weil die Zwangsfolgen nur bei ordnungsmäßiger Ladung anwendbar sind; die Frage ist in `ZeugenLadung327.untauglichkeitWegenFehlendemVornamen` modelliert (dort als Spannung zu RS0104144 geführt); hier fließt sie über die Wertung der ordnungsmäßigen Ladung ein (`ordnungsmaessigGeladen`).
* § 333, OGH **RS0111663** (`ECLI:AT:OGH0002:1999:RS0111663`, 1Ob4/99s; 6Ob125/00a; 2000-06-28): »Im Bescheinigungsverfahren bedarf es nicht der Androhung und Verhängung von Ordnungsstrafen zur Aussageerzwingung, weil ein Bescheinigungsmittel gemäß § 274 Abs 1 ZPO parat sein muß.« Einordnung: Im Bescheinigungsverfahren bedarf es nicht der Androhung und Verhängung von Ordnungsstrafen zur Aussageerzwingung, weil ein Bescheinigungsmittel nach § 274 Abs 1 ZPO parat sein muss; Frage des Bescheinigungsverfahrens (§ 274), nicht modelliert.
* § 333, OLG Wien **RW0000259** (`ECLI:AT:OLG0009:1998:RW0000259`, 7Rs161/98t; 1998-05-27): »Die zum Zeitpunkt der gegenständlichen Zeugenladung bestandene Immunität des Rekurswerbers als Abgeordneter zum Nationalrat steht weder einer Zeugenladung noch der Verhängung einer Ordnungsstrafe gemäß § 333 ZPO entgegen. Die Immunität der Mitglieder öffentlicher Vertretungskörper (AbgzNR, BR und Landtage) befreit, weil keine diesbezügliche Sondervorschrift besteht, weder von der Zeugnispflicht noch vom Zeugniszwang (vgl. JBl. 1984, 679 mit Anm. von Liebscher = EvBl 1985/31= RZ 1985,43; Kopetzki, ZÖR 1986,101; Gutachten des OGH JMVBl 1896, 130; Fasching III, 407; Fasching, ZPR**2, RZ 976).« Einordnung: Die Immunität eines Abgeordneten zum Nationalrat steht weder der Zeugenladung noch der Ordnungsstrafe nach § 333 entgegen; modelliert in `neuladungMitOrdnungsstrafe` (Satz `immunitaet_unerheblich_fuer_ordnungsstrafe`).
* § 333, OLG Wien **RW0000214** (`ECLI:AT:OLG0009:1997:RW0000214`, 7Rs305/97t; 1997-10-15): »Gemäß § 333 Abs. 1 ZPO ist über die Verhängung der Ordnungsstrafe [samt allfälligem Kostenersatz des säumigen Zeugen] vom erkennenden Gericht mittels Beschlusses zu entscheiden. Dieses ist in sozialrechtlichen Angelegenheiten gemäß § 11 Abs. 1 ASGG aus einem Berufsrichter als Vorsitzenden und zwei fachkundigen Laienrichtern senatsmäßig zusammengesetzt. Daran hat sich auch durch § 11 a Abs. 1 Z 4 lit.i ASGG, eingefügt durch BGBl 1994/624, nichts geändert, weil die dem Vorsitzenden dort genannten - ihm allein zukommenden - Befugnisse außerhalb einer Tagsatzung zur mündlichen Streitverhandlung zu handhaben sind. Auch § 37 GOG bietet keine Kompetenz des Vorsitzenden allein in der mündlichen Streitverhandlung über Ordnungsstrafen zu entscheiden, sodaß auf Grund des Protokollinhaltes, der mangels ausdrücklichen Widerspruches über den Verlauf und den Inhalt der Verhandlung vollen Beweis erbringt (§§ 2 ASGG; 215 Abs. 1 ZPO), die Beschlußfassung nur durch den Vorsitzenden allein, ohne Beiziehung der Laienrichter, erfolgte. Noch dazu war damals nach dem Protokollinhalt nur ein [!!] fachkundiger Laienrichter allein anwesend, und ist daher gemäß § 477 Abs. 1 Z 2 ZPO wegen nicht vorschriftsmäßiger Besetzung des Gerichtes die angefochtene Entscheidung nichtig (vgl. diesbezüglich auch OGH vom 20.5.1987, 9 ObA 7/87 = REDOK 11.833). Eine Heilung gemäß den §§ 11 b Abs. 1 bzw. 37 Abs. 1 ASGG (hins. des Zeugen) ist nicht eingetreten.« Einordnung: Über die Ordnungsstrafe entscheidet das erkennende Gericht in seiner senatsmäßigen Besetzung, nicht der Vorsitzende allein (sozialrechtliche Angelegenheiten nach dem ASGG); Besetzung des Gerichts und Nichtigkeit nach § 477, nicht modelliert.
* § 333, OLG Wien **RW0000113** (`ECLI:AT:OLG0009:1996:RW0000113`, 7Rs163/96h; 1996-05-31): »Die Ladung eines informierten Vertreters einer Gesellschaft mit beschränkter Haftung stellt keine ordnungsgemäße Ladung eines Zeugen im Sinn des § 333 Abs.1 ZPO dar, sodaß bei Ausbleiben des informierten Vertreters keine Ordnungsstrafe verhängt und kein Kostenersatz ausgesprochen werden kann.« Einordnung: Die Ladung eines informierten Vertreters einer Gesellschaft mit beschränkter Haftung ist keine ordnungsmäßige Zeugenladung; deshalb keine Ordnungsstrafe und kein Kostenersatz; modelliert in `ordnungsmaessigGeladen`.
* § 335, OGH **RS0134595** (`ECLI:AT:OGH0002:2023:RS0134595`, 6Ob106/23s; 2023-11-20): »§ 335 Abs 1 ZPO regelt als lex specialis die Befristung der Wiederholung des Versuchs einer Zeugeneinvernahme nach einem vergeblichen ersten Versuch als Sonderfall der Beweisbefristung nach § 279 ZPO. Wurde daher eine Vernehmung des Zeugen vergeblich versucht, ist § 335 ZPO anzuwenden. Dabei ist es für die Anordnung der Beweisbefristung und den Eintritt der Präklusion grundsätzlich gleichgültig, ob der Zeuge entschuldigt oder unentschuldigt fernbleibt. Nur im Fall des unentschuldigten Nichterscheinens des ordnungsgemäß geladenen Zeugen ist für den Eintritt der Präklusion nach § 335 Abs 1 ZPO weitere Voraussetzung, dass zuvor die in § 333 Abs 1 ZPO festgelegten Zwangsmittel erfolglos ausgeschöpft wurden.« Einordnung: § 335 Abs 1 ist die besondere Regel für die Befristung nach einem vergeblichen ersten Versuch; ob der Zeuge entschuldigt oder unentschuldigt ferngeblieben ist, ist für die Anordnung der Befristung und den Eintritt der Präklusion grundsätzlich gleichgültig; nur beim unentschuldigten Nichterscheinen müssen vorher die Zwangsmittel des § 333 Abs 1 erfolglos ausgeschöpft sein; modelliert in `praeklusionTritEin` (Sätze `praeklusion_entschuldigt_unabhaengig_von_zwangsmitteln`, `praeklusion_335_beispiele`).
* § 335, LG für Zivilrechtssachen Wien **RWZ0000132** (`ECLI:AT:LG00003:2007:RWZ0000132`, 40R293/07w; 2007-12-11): »Nach Ausschöpfung der Zwangsmittel staatlicher Macht gegen einen ausgebliebenen Zeugen, das ist die zweimalige Ladung, Verhängung einer Ordnungsstrafe und schließlich die Anordnung der zwangsweisen Vorführung macht es keinen Unterschied, ob sich dem noch ein Präklusionsbeschluss anschließt. Wünscht der Beweisführer nach der Mitteilung, dass der Zeuge nicht neuerlich geladen wird, aus guten Gründen die neuerliche Anordnung der zwangsweisen Vorführung, so hat er diese Gründe darzulegen. Verneinung der Mangelhaftigkeit des Verfahrens.« Einordnung: Nach Ausschöpfung der Zwangsmittel (zweimalige Ladung, Ordnungsstrafe, Vorführung) macht es keinen Unterschied, ob sich ein Präklusionsbeschluss anschließt; wünscht der Beweisführer die neuerliche Vorführung, hat er Gründe darzulegen; Mangelhaftigkeit verneint; Darlegungslast und Verfahrensmangel, nicht modelliert; die Ausschöpfung der Zwangsmittel steht als Tatsache in `praeklusionTritEin`.
* § 335, OGH **RS0040594** (`ECLI:AT:OGH0002:1981:RS0040594`, 3Ob623/80; 2Ob514/84; 8Ob670/89; 1989-10-27): »Auch im Verfahren zur Feststellung der Vaterschaft zu einem unehelichen Kind ist das Prozeßgericht nicht verpflichtet, die wegen ständiger Aufenthaltsänderung, Abwesenheit und Nichtbefolgung von Ladungen erfolglosen Versuche, einen Zeugen zu vernehmen, ad infinitum fortzusetzen. Kann der Aufenthalt der Kindesmutter nicht ermittelt werden, kann von ihrer Vernehmung Abstand genommen werden.« Einordnung: Das Gericht ist nicht verpflichtet, erfolglose Versuche, einen Zeugen zu vernehmen, ad infinitum fortzusetzen (Vaterschaftsverfahren, Aufenthalt nicht ermittelbar); kein eigener Rechensatz, gehört zur Wertung „zu besorgen“ in `fristZuBestimmen335`.
* § 335, OGH **RS0040413** (`ECLI:AT:OGH0002:1978:RS0040413`, 1Ob613/78; 1978-06-14): »Nach Fristsetzung kann der Fortsetzungsantrag auch schon in der gleichen Tagsatzung (vor Fristablauf) gestellt werden (gegen Fasching III 444,450).« Einordnung: Nach der Fristsetzung kann der Fortsetzungsantrag auch schon in derselben Tagsatzung vor Fristablauf gestellt werden; modelliert in `fortsetzungsantragZulaessig` (Satz `fortsetzungsantrag_gleiche_tagsatzung_unerheblich`).
* § 335, OGH **RS0040418** (`ECLI:AT:OGH0002:1956:RS0040418`, 2Ob490/56; 3Ob412/60; 4Ob69/62; 8Ob132/64; 2Ob167/64; 2Ob256/64; 4Ob110/64; 6Ob111/67; 1Ob132/71; 1971-05-27): »Der säumigen Partei ist es versagt, einen Antrag auf Fortsetzung des Verfahrens zu stellen. Nur ihr Gegner ist zu einem solchen Antrag befugt.« Einordnung: Der säumigen Partei ist es versagt, einen Antrag auf Fortsetzung zu stellen, nur ihr Gegner ist dazu befugt; modelliert in `fortsetzungsantragZulaessig` (Wertung der Eingabe: ob die Partei säumig ist).
* § 335, OGH **RS0040379** (`ECLI:AT:OGH0002:1960:RS0040379`, 6Ob44/60; 1960-03-02): »Der Ansicht, daß die Unmöglichkeit einer Beweisaufnahme dem Beweisführer nicht zum Nachteil gereichen könne, kann schon im Hinblick auf die Vorschrift der §§ 279, 335 ZPO nicht beigetreten werden. Diese Ansicht würde dazu führen, daß es jede Partei in der Hand hätte, einen Rechtsstreit durch das Anbieten undurchführbarer Beweise zu verschleppen.« Einordnung: Der Beweisführer kann sich nicht darauf berufen, die Unmöglichkeit einer Beweisaufnahme dürfe ihm nicht zum Nachteil gereichen, weil das auf Verschleppung durch undurchführbare Beweise hinausliefe (Verweis auf §§ 279, 335); Begründung der Präklusion, die Rechtsfolge steht in `praeklusionTritEin`; kein eigener Rechensatz.
* § 336, OGH **RS0040601** (`ECLI:AT:OGH0002:1986:RS0040601`, 3Ob584/86; 1986-10-22): »Eine getilgte Verurteilung selbst wegen einer falschen Beweisaussage ist kein Eideshindernis.« Einordnung: Eine getilgte Verurteilung, selbst wegen falscher Beweisaussage, ist kein Eideshindernis; modelliert in `eidesverbot` (Satz `getilgte_verurteilung_kein_hindernis`).
* § 336, OGH **RS0040599** (`ECLI:AT:OGH0002:1986:RS0040599`, 14Ob163/86; 1986-09-30): »Hat sich das Berufungsgericht mit der für die Beweiswürdigung wesentlichen Frage, ob dem Zeugen infolge angeblicher Verurteilung wegen versuchter falscher Beweisaussage die Glaubwürdigkeit zu versagen ist, trotz eines ausdrücklichen Vorbringens der Berufungsgegnerin überhaupt nicht befaßt, leidet das Verfahren zweiter Instanz an einem wesentlichen Mangel, der eine erschöpfende Erörterung und gründliche Beurteilung der Streitsache verhindert.« Einordnung: Befasst sich das Berufungsgericht mit der für die Beweiswürdigung wesentlichen Frage, ob dem Zeugen wegen angeblicher Verurteilung wegen versuchter falscher Beweisaussage die Glaubwürdigkeit zu versagen ist, trotz ausdrücklichen Vorbringens nicht, ist das Berufungsverfahren wesentlich mangelhaft; Beweiswürdigung und Berufungsverfahren, nicht modelliert.
* § 337, OGH **RS0040526** (`ECLI:AT:OGH0002:1957:RS0040526`, 7Ob507/56; 4Ob90/81 (4Ob91/81); 10Ob72/00m; 3Ob35/18w; 2018-05-23): »Die Lösung der Frage, ob ein Zeuge oder eine Partei eidlich zu vernehmen ist, kann vom OGH nicht überprüft werden.« Einordnung: Ob ein Zeuge oder eine Partei eidlich zu vernehmen ist, kann der OGH nicht überprüfen; modelliert in `eidlicheVernehmungOghPruefbar`.
* § 337, OGH **RS0040523** (`ECLI:AT:OGH0002:1981:RS0040523`, 11Os59/81; 1981-05-26): »Ein Verstoß gegen die prozessualen Förmlichkeiten des § 337 Abs 2 ZPO (Vorbehalt und ausdrückliche Beschlußfassung bezüglich des Nacheids) bildet bloß einen unerheblichen Verfahrensmangel, der weder die Gültigkeit und Wirksamkeit noch die Strafbarkeit des falsch geschworenen (Nacheides) Eides berührt.« Einordnung: Ein Verstoß gegen die Förmlichkeiten des § 337 Abs 2 (Vorbehalt und ausdrückliche Beschlussfassung zum Nacheid) ist ein unerheblicher Verfahrensmangel, der weder Gültigkeit und Wirksamkeit noch Strafbarkeit des Nacheides berührt; modelliert in `ungueltigkeitDurchFormverstoss`.
* § 337, OGH **RS0037251** (`ECLI:AT:OGH0002:1953:RS0037251`, 1Ob488/53; 6Ob180/65; 6Ob125/66; 6Ob186/70; 1970-09-16): »Hat das (Berufungs)gericht die Beeidigung eines Zeugen unterlassen, obwohl auf seine Beeidigung nicht verzichtet wurde, so kann dies nur dann als Mangelhaftigkeit des Berufungsverfahrens geltend gemacht werden, wenn eine Rüge im Sinne des § 196 Abs 1 ZPO erfolgte.« Einordnung: Unterlässt das (Berufungs-)Gericht die Beeidigung, obwohl nicht auf sie verzichtet wurde, kann das nur bei einer Rüge im Sinne des § 196 Abs 1 als Mangelhaftigkeit geltend gemacht werden; modelliert in `unterlassungAlsMangel`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Zurückgelegt“ (§ 336 Abs 1):** Das Gesetz sagt „zur Zeit ihrer Abhörung das vierzehnte Lebensjahr noch nicht zurückgelegt haben“. Ob das Lebensjahr am 14. Geburtstag selbst schon zurückgelegt ist (Anfang des Geburtstags, VwGH 95/08/0240) oder erst mit dessen Ablauf (VwGH 84/03/0354, OGH RS0103987 zum Jugendstrafrecht), sagt der Text nicht. Das Modell rechnet beide Lesarten (`vierzehntesLebensjahrNochNichtZurueckgelegt`) und lässt den 14. Geburtstag offen.
* **Verdoppelung „innerhalb des gesetzlichen Ausmaßes“ (§ 333 Abs 1 Satz 2):** Ob die Verdoppelung bei Überschreiten des Höchstbetrags auf den Höchstbetrag gekappt wird oder dann unzulässig ist, sagt der Text nicht; das Modell lässt es offen (`verdoppelteOrdnungsstrafe`).
* **Kostenverzeichnis (§ 334 Satz 2):** Die Frist von vierzehn Tagen gilt „unter Vorlage des Kostenverzeichnisses“; was bei rechtzeitigem Antrag ohne Verzeichnis gilt, sagt der Text nicht (`kostenfeststellungAntrag`: offen).
* **Beauftragter oder ersuchter Richter (§ 334 Satz 3):** Dem Richter obliegt die Feststellung „nur dann, wenn er nach den Bestimmungen dieses Gesetzes die Verpflichtung zum Kostenersatze auszusprechen berufen war“. Das ist eine notwendige Bedingung: War er berufen, folgt daraus noch nicht, dass ihm die Feststellung obliegt; das Modell antwortet dann ‚nicht geregelt‘ (`kostenfeststellungZustaendig`, Baustein `nurWenn` aus `Parteienvortraege176`). Nach § 333 Abs 1 Satz 1 ist er beim Ausbleiben berufen; nach § 326 Abs 3 Satz 2 sagt das Gesetz es für die Weigerung nicht (`ZeugnisVerweigerung320.beschlussBerechtigt`: ‚nicht geregelt‘), das Modell lässt dort offen, ob er berufen war, und damit die Feststellung offen. Für das erkennende Gericht sagt Satz 3 nichts.
* **Frist durch den Richter (§ 335 Abs 1 Satz 2):** Der Satz sagt nur, dass die Frist auch bei Vernehmung durch den beauftragten oder ersuchten Richter dem erkennenden Gericht zusteht; ob der Richter sie nicht bestimmen darf, sagt er nicht (`fristbestimmungZustaendig`: ‚nicht geregelt‘).
* **Säumige Partei (OGH RS0040418):** Der Rechtssatz nennt nicht, wer „säumig“ ist; das Modell verlangt eine Wertung der Eingabe saeumigePartei von `fortsetzungsantragZulaessig`.

## Befunde

* **Kostenersatz und Ordnungsstrafe (`kostenersatz_333_beispiele`):** Beides setzt voraus, dass der Zeuge ordnungsmäßig geladen ist, nicht erschienen ist und nicht genügend entschuldigt ist; ein `nein` bei einer der drei Voraussetzungen schlägt ein `offen` bei den anderen (`feststehend_vor_offen_333`); der Kostenersatz verlangt außerdem verursachte Kosten.
* **Immunität (`immunitaet_unerheblich_fuer_ordnungsstrafe`):** Die Immunität eines Abgeordneten ist für die Ordnungsstrafe ohne Wirkung.
* **Fristen (`kostenfeststellung_334_beispiele`, `praeklusion_335_beispiele`):** Die Vierzehn-Tage-Frist rückt nach § 126 Abs 2 auf den nächsten Werktag (Weihnachten 2026: Ende Montag, 28. 12.); die Präklusion tritt bei entschuldigtem Fernbleiben nach fruchtlosem Fristablauf ein, bei unentschuldigtem erst nach Ausschöpfung der Zwangsmittel.
* **Eid (`eidesverbot_336_beispiele`, `eid_337_beispiele`, `eid_338_beispiele`):** Jeder der drei Gründe des § 336 Abs 1 genügt allein; am 14. Geburtstag bleibt das Verbot offen; die Beeidigung vor der Abhörung ist die Regel, der Nacheid ist ein Vorbehalt nach Anhörung der Parteien (erkennendes Gericht) oder in der Hand des Richters.

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 334 Satz 1“, „Satz 2“ und ebenso in „§ 335 Abs 2 Satz 1“ und „Satz 2“, „§ 337 Abs 3 Satz 1“ und „Satz 2“ beruht auf dem Abkürzungspunkt von „§.“ und zerlegt keinen eigenen Rechtssatz: Beide Teile gehören zu einem Satz und sind gemeinsam zugeordnet.
* Kodierung wie in `ZeugnisVerweigerung320`: Pflicht erfüllt = `besteht`, Pflicht verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`; bei Verboten (§ 336 Abs 1) heißt `besteht`: Das Verbot gilt.
* **Lesart ‚kann … wenn‘ (Befugnis; § 333 Abs 2, § 338 Abs 2, ebenso § 336 Abs 2, § 337 Abs 3, § 338 Abs 3):** Ist die Voraussetzung erfüllt, besteht die Befugnis; fehlt sie, regelt der Satz nichts (‚nicht geregelt‘), kein Umkehrschluss auf ‚ausgeschlossen‘; ist sie offen, ist das Ergebnis offen (Satz `lesart_kann_wenn_333`). Die Verfahrensvoraussetzung „nach Anhörung der Parteien“ (§ 337 Abs 2 Satz 1) ist als Pflicht gerechnet (verfehlt: ‚ausgeschlossen‘, `beschlussNachBefragung`). Eine Ausnahme ist § 335 Abs 1 Satz 1 mit OGH RS0040418: Der säumigen Partei ist der Antrag „versagt“, das ist ausdrücklich (`befugnis`, ‚ausgeschlossen‘).
* **Lesart ‚steht dem Gericht zu‘ (Zuständigkeit; § 335 Abs 1 Satz 2):** Für andere Organe regelt der Satz nichts (‚nicht geregelt‘), nicht ‚ausgeschlossen‘; ausdrückliche Gebote (Gesetzeswortlaut: „muß in jedem Falle die Abhörung des Zeugen vornehmen“, § 337 Abs 2 Satz 2) bleiben ‚ausgeschlossen‘.
* **Lesart ‚nur dann, wenn‘ (§ 334 Satz 3):** notwendige Bedingung; ihre Erfüllung führt noch nicht zur Rechtsfolge (Satz `kostenfeststellung_zustaendig_nie_besteht`).
* „Unrechtmäßig“ bei der Eidverweigerung (§ 336 Abs 3) und die Voraussetzungen der Vorführung (§ 333 Abs 1 Satz 2) sind Wertungen der Eingabe, keine Tatsachen.
* Die Frist des § 334 beginnt mit der Rechtskraft des Beschlusses; der Tag der Rechtskraft zählt nicht mit (§ 125 Abs 1), ein Ende auf Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 126 Abs 2).
* Der Nacheid-Vorbehalt des erkennenden Gerichts setzt eine Befragung und die Anhörung der Parteien voraus (Abs 2 Satz 1); ohne Befragung regelt der Absatz nichts.
* Rechtsmittelzug und Revisionsgründe sind nur an den Rechtssätzen RS0040526, RS0040523 und RS0037251 modelliert.

## Nicht modelliert

Nicht abgebildet sind die Höhe der Kosten und ihre Feststellung im Einzelnen (Kostenverzeichnis, Zeugengebühren, andere Vorschriften), die Rechtsmittel gegen die Beschlüsse des § 333 (siehe `ZeugenRechtsmittel345`), die Eidesformel und das Strafrecht der falschen Beweisaussage (StGB) sowie die Beweiswürdigung.

## Mutationstest

`tools/mutiere.py` (`-j 2`): 109 Mutanten, 97 gültig, 89 getötet, 8 überlebt, 12 ungültig. Alle überlebenden Mutanten vertauschen die Operanden von `Wertung.und` oder `Wertung.oder` oder die Argumente einer symmetrischen Funktion; sie sind gleichwertig und daher nicht zu brechen (Sätze `wertung_und_komm` und `wertung_oder_komm` in `BeweisaufnahmeAkten286`). Weitere Überlebende sind gleichwertig: Der Tausch der Argumente von `tagesfristEnde` (Tag und Zahl, beide `Nat`) ändert die Summe nicht; der Tausch der Bool-Argumente von `verhandlungFortgesetzt` ändert die Konjunktion nicht; in `eidverweigerungFolgen` ersetzen die Mutanten das unerhebliche Argument `false` durch `true` (die Sätze `beugestrafe_unerheblich_fuer_kostenersatz` und `beugestrafe_unerheblich_fuer_mutwillensstrafe` in `ZeugnisVerweigerung320` beweisen, dass es unerheblich ist). Sätze ohne brechenden Mutanten (3 von 11): `immunitaet_unerheblich_fuer_ordnungsstrafe`, `praeklusion_entschuldigt_unabhaengig_von_zwangsmitteln`, `fortsetzungsantrag_gleiche_tagsatzung_unerheblich`. Ohne gültigen Mutanten des Werkzeugs: `ordnungsstrafenAufzuheben`, `kostenerlassBefugt`, `kostenfeststellungZustaendig`, `fristbestimmungZustaendig`, `vorbefragungZulaessig`. Von Hand mutiert (das Modul neu übersetzt, alle getötet): `ordnungsstrafenAufzuheben` mit `befugnis` bricht `kostenersatz_333_beispiele`; `kostenfeststellungZustaendig` bricht `kostenfeststellung_334_beispiele`; `fristbestimmungZustaendig` und die Präklusion (entschuldigt abhängig von den Zwangsmitteln, unentschuldigt ohne Ausschluss) brechen `praeklusion_335_beispiele`, die Präklusion außerdem `praeklusion_entschuldigt_unabhaengig_von_zwangsmitteln`; `vorbefragungZulaessig` bricht `eid_337_beispiele`; `neuladungMitOrdnungsstrafe` mit Abhängigkeit von der Immunität bricht `immunitaet_unerheblich_fuer_ordnungsstrafe`; `fortsetzungsantragZulaessig` mit Abhängigkeit von der Tagsatzung bricht `fortsetzungsantrag_gleiche_tagsatzung_unerheblich`.

Nach den Review-Fixes (17. 12. 2026; nur die geänderten Definitionen `kostenerlassBefugt`, `vorfuehrungAnzuordnen`, `kostenfeststellungZustaendig`, `beeidigungUnterbleibtNachAussage`, `eidverweigerungFolgen`, `nacheidVorbehaltBeiVerweigerungsrecht`; `-j 2`): 13 Mutanten, 13 gültig, 9 getötet, 4 überlebt. Die Überlebenden sind gleichwertig: Vertauschen der Operanden von `Wertung.und`, `Wertung.oder` und der Argumente von `schadenshaftung` (beide `Wertung`, `und` ist kommutativ), und `false` → `true` für die unerhebliche Beugestrafe (Satz `beugestrafe_unerheblich_fuer_kostenersatz`). Von Hand mutiert (Kopie übersetzt, alle getötet): `kostenerlassBefugt` mit `befugnis` bricht `kostenersatz_333_beispiele` und `lesart_kann_wenn_333`; `kostenfeststellungZustaendig` mit `besteht` statt `nurWenn .ja` bricht `kostenfeststellung_334_beispiele` und `kostenfeststellung_zustaendig_nie_besteht`; `nacheidVorbehaltBeiVerweigerungsrecht` ohne die Wertung bricht `eid_337_beispiele`; `vorfuehrungAnzuordnen` ohne die Entschuldigung bricht `kostenersatz_333_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 333, 334, 335, 336, 337, 338 ZPO, OGH RS0134595, RS0040418, RS0040413, RS0040601, RS0040526, RS0040523, RS0037251 | `kostenersatz_333_beispiele`, `kostenfeststellung_334_beispiele`, `praeklusion_335_beispiele`, `eidesverbot_336_beispiele`, `immunitaet_unerheblich_fuer_ordnungsstrafe`

namespace AustrianLawLean.ZPO.ZeugenAusbleiben333

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Parteienvortraege176 (nurWenn)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Organ Weigerung zwangsmittelVonAmtswegen kostenersatzpflicht schadenshaftung mutwillensstrafe326)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Strafen220 (ordnungsstrafeHoechstbetragCent ordnungsstrafeZulaessig)
open AustrianLawLean.ZPO.Beweisaufnahme276 (verhandlungFortgesetzt beweisBenuetzbar)

/-! ## Ausbleiben des Zeugen (§ 333) -/

/-- Ist der Zeuge ordnungsmäßig geladen? Wird statt des Zeugen ein informierter Vertreter einer Gesellschaft mit beschränkter Haftung geladen, ist die Ladung keine ordnungsmäßige Zeugenladung (OLG Wien RW0000113: `nein`, auch bei offener Wertung der Ladung); sonst gilt die Wertung der Ladung selbst (zur Ladung des Zeugen ohne Vornamen siehe `ZeugenLadung327.untauglichkeitWegenFehlendemVornamen`). -/
def ordnungsmaessigGeladen (alsInformierterVertreterGeladen : Bool) (ladungOrdnungsmaessig : Wertung) : Wertung :=
  if alsInformierterVertreterGeladen then .nein else ladungOrdnungsmaessig

/-- Die Voraussetzungen des Ausbleibens in § 333 Abs 1: ordnungsmäßig geladen, nicht erschienen, nicht genügend entschuldigt. Ein `nein` schlägt ein `offen` (Wertung `und`). -/
def ausbleibenOhneEntschuldigung (geladen : Wertung) (erschienen : Bool) (entschuldigt : Wertung) : Wertung :=
  Wertung.und geladen (Wertung.und (Wertung.ofBool (!erschienen)) (Wertung.nicht entschuldigt))

/-- Ist dem ausgebliebenen Zeugen die Pflicht zum Ersatz der durch sein Ausbleiben verursachten Kosten durch Beschluss aufzuerlegen? Ja (`besteht`), wenn der ordnungsmäßig geladene Zeuge nicht erschienen und nicht genügend entschuldigt ist und durch das Ausbleiben Kosten verursacht wurden (OLG Wien RW0000759: die Tagsatzung wurde ganz vereitelt oder die nächste diente nur seiner Einvernahme; Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen). Der Beschluss steht dem erkennenden Gericht, dem beauftragten und dem ersuchten Richter zu (kein Organ-Parameter, weil alle drei berufen sind).
    * @key p333/abs1/satz1 -/
def kostenersatzNachAusbleiben (geladen : Wertung) (erschienen : Bool) (entschuldigt kostenVerursacht : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.und (ausbleibenOhneEntschuldigung geladen erschienen entschuldigt) kostenVerursacht)

/-- Ist der Zeuge unter gleichzeitiger Verhängung einer Ordnungsstrafe neuerlich zu laden? Ja (`besteht`) unter denselben Voraussetzungen des Ausbleibens; die Immunität eines Abgeordneten ist ohne Wirkung (OLG Wien RW0000259; Satz `immunitaet_unerheblich_fuer_ordnungsstrafe`). Der Betrag der Strafe unterliegt dem Höchstbetrag des § 220 Abs 1 (`Strafen220.ordnungsstrafeZulaessig`).
    * @key p333/abs1/satz1 -/
def neuladungMitOrdnungsstrafe (geladen : Wertung) (erschienen : Bool) (entschuldigt : Wertung) (_immunitaetDesZeugen : Bool) : Ausgang :=
  Ausgang.ausWertung (ausbleibenOhneEntschuldigung geladen erschienen entschuldigt)

/-- Sind Kostenersatz und Ordnungsstrafe gegen den Zeugen überhaupt möglich? Nein (`ausgeschlossen`), wenn er sich im Ausland aufhält und nicht österreichischer Staatsbürger ist (Territorialitätsprinzip; OLG-Rechtssatz RL0000147); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def zwangsmittelGegenZeugen (imAuslandAufhaeltig nichtOesterreichischerStaatsbuerger : Bool) : Ausgang :=
  if imAuslandAufhaeltig && nichtOesterreichischerStaatsbuerger then .ausgeschlossen else .nichtGeregelt

/-- Ist die Verdoppelung der Ordnungsstrafe innerhalb des gesetzlichen Ausmaßes möglich? Ja (`besteht`), wenn das Doppelte den Höchstbetrag des § 220 Abs 1 nicht übersteigt; sonst offen: Ob die Strafe dann auf den Höchstbetrag gekappt wird oder die Verdoppelung unzulässig ist, sagt der Text nicht (siehe Spannungen).
    * @key p333/abs1/satz2 -/
def verdoppelteOrdnungsstrafe (vorherigeStrafeCent : Nat) : Ausgang :=
  if 2 * vorherigeStrafeCent ≤ ordnungsstrafeHoechstbetragCent then .besteht else .offen

/-- Ist die zwangsweise Vorführung anzuordnen? Ja (`besteht`) bei wiederholtem Ausbleiben unter den Voraussetzungen des Ausbleibens: ordnungsmäßige Ladung, Nichterscheinen und fehlende genügende Entschuldigung (je eine Wertung beziehungsweise Tatsache, wie in `ausbleibenOhneEntschuldigung`; `ja` besteht, `nein` nicht geregelt, `offen` offen; ein feststehendes `nein` schlägt ein `offen`); beim ersten Ausbleiben regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p333/abs1/satz2 -/
def vorfuehrungAnzuordnen (wiederholtesAusbleiben : Bool) (geladen : Wertung) (erschienen : Bool) (entschuldigt : Wertung) : Ausgang :=
  if wiederholtesAusbleiben then Ausgang.ausWertung (ausbleibenOhneEntschuldigung geladen erschienen entschuldigt) else .nichtGeregelt

/-- Sind die verhängten Ordnungsstrafen aufzuheben? Ja (`besteht`), wenn sich der Zeuge nachträglich genügend entschuldigt (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen). Die Entscheidung über den Kostenersatz ist davon getrennt möglich (OLG Wien RW0000759, siehe `kostenerlassBefugt`).
    * @key p333/abs2 -/
def ordnungsstrafenAufzuheben (nachtraeglichGenuegendEntschuldigt : Wertung) : Ausgang :=
  Ausgang.ausWertung nachtraeglichGenuegendEntschuldigt

/-- Können die zum Ersatz auferlegten Kosten ganz oder teilweise erlassen werden? Befugt (`besteht`) bei nachträglicher genügender Entschuldigung; fehlt sie, regelt Abs 2 nichts (`nichtGeregelt`, Lesart ‚kann … wenn‘ im Modulkopf); sonst offen; ob das Gericht erlässt, ist Ermessen.
    * @key p333/abs2 -/
def kostenerlassBefugt (nachtraeglichGenuegendEntschuldigt : Wertung) : Ausgang :=
  Ausgang.ausWertung nachtraeglichGenuegendEntschuldigt

/-- Haftet der ungehorsame Zeuge den Parteien für den Schaden aus der Vereitlung oder Verzögerung der Beweisführung? Ja (`besteht`), wenn er ungehorsam (Ausbleiben ohne Entschuldigung), die Vereitlung oder Verzögerung ihm zur Last zu legen und der Schaden dadurch verursacht ist (Wertungen: `ja` besteht, `nein` nicht geregelt, `offen` offen).
    * @key p333/abs3 -/
def schadenshaftungAusbleiben (ungehorsamerZeuge zurLastVereitlungOderVerzoegerung schadenDadurchVerursacht : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.und ungehorsamerZeuge (Wertung.und zurLastVereitlungOderVerzoegerung schadenDadurchVerursacht))

/-! ## Feststellung der Kosten (§ 334) -/

/-- Der Anlass des Kostenersatzes. -/
inductive Kostenanlass where
  /-- Ungerechtfertigte Weigerung des Zeugen (§ 326). -/
  | weigerung326
  /-- Ausbleiben des Zeugen (§ 333). -/
  | ausbleiben333
  /-- Ein anderer Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Das Ende der Frist für den Antrag auf Feststellung der Kosten: vierzehn Tage nach Rechtskraft des Beschlusses, mit der Verschiebung nach § 126 Abs 2 (`tagesfristEnde`). War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def kostenfeststellungFristEnde (k : Fristkalender) (rechtskraftDesBeschlusses : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 14) rechtskraftDesBeschlusses

/-- Ist der Antrag auf Feststellung der Kosten zulässig? Nein (`ausgeschlossen`, „bei sonstigem Ausschlusse“), wenn er nach Ablauf der vierzehn Tage gestellt wird; rechtzeitig und mit dem Kostenverzeichnis ja (`besteht`); rechtzeitig ohne Kostenverzeichnis offen (der Text sagt nicht, was dann gilt). Nur für die Fälle der §§ 326 und 333; sonst regelt § 334 nichts (`nichtGeregelt`).
    * @key p334/t1/satz1
    * @key p334/t1/satz2 -/
def kostenfeststellungAntrag (a : Kostenanlass) (k : Fristkalender) (rechtskraftDesBeschlusses antragstag : Tag) (kostenverzeichnisVorgelegt : Bool) : Ausgang :=
  match a with
  | .sonstiger => .nichtGeregelt
  | _ =>
    if antragstag ≤ kostenfeststellungFristEnde k rechtskraftDesBeschlusses then
      (if kostenverzeichnisVorgelegt then .besteht else .offen)
    else .ausgeschlossen

/-- Obliegt dem beauftragten oder ersuchten Richter die Feststellung des Kostenbetrags? „Nur dann, wenn“ er zum Ausspruch der Kostenersatzpflicht berufen war: eine notwendige Bedingung (`Parteienvortraege176.nurWenn`). War er berufen (Ausbleiben: § 333 Abs 1 Satz 1 nennt neben dem erkennenden Gericht den beauftragten und den ersuchten Richter), folgt daraus noch nicht, dass ihm die Feststellung obliegt (`nichtGeregelt`, kein Umkehrschluss); ist offen, ob er berufen war (Weigerung: § 326 Abs 3 Satz 2 nennt nur das erkennende Gericht und schweigt zu den Richtern), ist es offen; stünde fest, dass er nicht berufen war, wäre es ausgeschlossen (`nurWenn .nein`). Für das erkennende Gericht und sonstige Anlässe regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p334/t1/satz3 -/
def kostenfeststellungZustaendig (a : Kostenanlass) (o : Organ) : Ausgang :=
  match a, o with
  | .sonstiger, _ => .nichtGeregelt
  | _, .erkennendesGericht => .nichtGeregelt
  | .ausbleiben333, _ => nurWenn .ja
  | .weigerung326, _ => nurWenn .offen

/-! ## Frist zur Vernehmung und Präklusion (§ 335) -/

/-- Hat das erkennende Gericht für die Beweisaufnahme eine Frist zu bestimmen? Ja (`besteht`) auf Antrag, wenn die Vernehmung vergeblich versucht wurde und zu besorgen ist, dass Wiederholungen den Prozess neuerlich verzögern würden (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen); ohne Antrag oder ohne vergeblichen Versuch regelt Satz 1 nichts (`nichtGeregelt`). Die Frist setzt das Gericht; es gibt keinen Rechenwert.
    * @key p335/abs1/satz1 -/
def fristZuBestimmen335 (antragGestellt vergeblichVersucht : Bool) (verzoegerungZuBesorgen : Wertung) : Ausgang :=
  if antragGestellt && vergeblichVersucht then Ausgang.ausWertung verzoegerungZuBesorgen else .nichtGeregelt

/-- Wem steht die Bestimmung der Frist zu? Dem erkennenden Gericht (`besteht`), auch wenn die Vernehmung durch einen beauftragten oder ersuchten Richter stattfinden soll; für diese Richter sagt der Satz nichts (`nichtGeregelt`).
    * @key p335/abs1/satz2 -/
def fristbestimmungZustaendig (o : Organ) : Ausgang :=
  match o with
  | .erkennendesGericht => .besteht
  | .beauftragterRichter | .ersuchterRichter => .nichtGeregelt

/-- Ist der Gegner des Antragstellers vor der Entscheidung gehört worden? Pflicht erfüllt (`besteht`), wenn ja; sonst verfehlt (`ausgeschlossen`; die Folge eines Verstoßes sagt der Satz nicht).
    * @key p335/abs1/satz3 -/
def anhoerungDesGegners335 (gehoert : Bool) : Ausgang :=
  if gehoert then .besteht else .ausgeschlossen

/-- Ob der Zeuge entschuldigt oder unentschuldigt ferngeblieben ist. -/
inductive Fernbleiben where
  /-- Der Zeuge ist entschuldigt ferngeblieben. -/
  | entschuldigt
  /-- Der Zeuge ist unentschuldigt ferngeblieben. -/
  | unentschuldigt
  deriving DecidableEq, Repr

/-- Ist die Verhandlung ohne Rücksicht auf den mittels des Zeugen angebotenen Beweis fortzusetzen (Präklusion)? Ja (`besteht`), wenn die Frist fruchtlos abgelaufen ist und eine Partei es beantragt (Satz 1, `Beweisaufnahme276.verhandlungFortgesetzt`); dabei ist es grundsätzlich gleichgültig, ob der Zeuge entschuldigt oder unentschuldigt ferngeblieben ist, bei unentschuldigtem Nichterscheinen müssen aber zuvor die Zwangsmittel des § 333 Abs 1 erfolglos ausgeschöpft worden sein (OGH RS0134595; sonst `ausgeschlossen`); vor Fristablauf oder ohne Antrag regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p335/abs1/satz1 -/
def praeklusionTritEin (fristFruchtlosAbgelaufen begehrenEinerPartei : Bool) (f : Fernbleiben) (zwangsmittelAusgeschoepft : Bool) : Ausgang :=
  if verhandlungFortgesetzt fristFruchtlosAbgelaufen begehrenEinerPartei = .besteht then
    (match f with
     | .entschuldigt => .besteht
     | .unentschuldigt => if zwangsmittelAusgeschoepft then .besteht else .ausgeschlossen)
  else .nichtGeregelt

/-- Kann die Partei den Antrag auf Fortsetzung der Verhandlung stellen? Nur ihr Gegner, nicht die säumige Partei (OGH RS0040418; Wertung: ob die Partei säumig ist; säumig `ja` ausgeschlossen, `nein` besteht, `offen` offen); nach der Fristsetzung kann der Antrag auch schon in derselben Tagsatzung vor Fristablauf gestellt werden (OGH RS0040413; Satz `fortsetzungsantrag_gleiche_tagsatzung_unerheblich`); ohne Fristsetzung regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p335/abs1/satz1 -/
def fortsetzungsantragZulaessig (fristGesetzt : Bool) (_inDerselbenTagsatzung : Bool) (saeumigePartei : Wertung) : Ausgang :=
  if fristGesetzt then befugnis (Wertung.nicht saeumigePartei) else .nichtGeregelt

/-- Ist der nachträglich vernommene Zeuge bei der fortgesetzten Verhandlung benützbar? Nach § 279 Abs 2: nur wenn dadurch das Verfahren nicht verzögert wird (`Beweisaufnahme276.beweisBenuetzbar`); vor der Fortsetzung nach fruchtlosem Fristablauf regelt die Verweisung nichts (`nichtGeregelt`).
    * @key p335/abs2/satz1
    * @key p335/abs2/satz2 -/
def nachtraeglicheVernehmungBenuetzbar (fortgesetztNachFruchtlosemFristablauf : Bool) (verzoegertDasVerfahren : Wertung) : Ausgang :=
  beweisBenuetzbar fortgesetztNachFruchtlosemFristablauf verzoegertDasVerfahren

/-! ## Beeidigung des Zeugen (§§ 336 bis 338) -/

/-- Ist das vierzehnte Lebensjahr zur Zeit der Abhörung „noch nicht zurückgelegt“? Beide Lesarten von „zurückgelegt“ (am Anfang des 14. Geburtstags nach VwGH 95/08/0240, erst mit dessen Ablauf nach VwGH 84/03/0354 und OGH RS0103987) rechnen gleich vor und nach dem Geburtstag: vorher `ja`, danach `nein`; am Geburtstag selbst unterscheiden sie sich, das Ergebnis ist `offen`. -/
def vierzehntesLebensjahrNochNichtZurueckgelegt (geburt stichtag : Datum) : Wertung :=
  let amAnfang := Datum.vollendetAmAnfang geburt stichtag 14
  let nachAblauf := Datum.vollendetNachAblauf geburt stichtag 14
  if amAnfang == nachAblauf then Wertung.ofBool (!amAnfang) else .offen

/-- Besteht das Verbot, den Zeugen zu beeiden? Ja (`besteht`: das Verbot gilt), wenn er wegen einer falschen Beweisaussage verurteilt wurde und die Verurteilung nicht getilgt ist (OGH RS0040601: eine getilgte Verurteilung ist kein Eideshindernis), wenn er zur Zeit der Abhörung das vierzehnte Lebensjahr noch nicht zurückgelegt hat oder wenn er wegen mangelnder Verstandesreife oder Verstandesschwäche von Wesen und Bedeutung des Eides keine genügende Vorstellung hat; jeder Grund genügt allein (Wertungen: `ja` besteht, `nein` nicht geregelt, `offen` offen).
    * @key p336/abs1 -/
def eidesverbot (wegenFalscherBeweisaussageVerurteilt verurteilungGetilgt : Bool) (unterVierzehn mangelndeVerstandesreife : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder (Wertung.ofBool (wegenFalscherBeweisaussageVerurteilt && !verurteilungGetilgt)) (Wertung.oder unterVierzehn mangelndeVerstandesreife))

/-- Kann das Gericht die Beeidigung unterlassen? Befugt (`besteht`), wenn keine der Parteien vor der Beendigung der Vernehmung die Beeidigung beantragt; mit einem Antrag regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p336/abs2 -/
def beeidigungUnterlassbar (parteiantragVorEndeDerVernehmung : Bool) : Ausgang :=
  if parteiantragVorEndeDerVernehmung then .nichtGeregelt else .besteht

/-- Welche Folgen hat die unrechtmäßige Verweigerung des Eides? Dieselben wie die ungerechtfertigte Verweigerung der Aussage (§§ 325, 326). -/
structure FolgenEidverweigerung where
  /-- Zwangsmittel von Amts wegen (§ 325). -/
  zwangsmittel : Ausgang
  /-- Pflicht zum Ersatz der verursachten Kosten (§ 326 Abs 2). -/
  kostenersatz : Ausgang
  /-- Haftung für den Schaden (§ 326 Abs 2). -/
  schaden : Ausgang
  /-- Mutwillensstrafe (§ 326 Abs 3). -/
  mutwillensstrafe : Ausgang
  deriving DecidableEq, Repr

/-- Die Folgen der Eidverweigerung: bei unrechtmäßiger Verweigerung dieselben wie bei der ungerechtfertigten Verweigerung der Aussage (`ZeugnisVerweigerung320.zwangsmittelVonAmtswegen`, `kostenersatzpflicht`, `schadenshaftung`, `mutwillensstrafe326`); sonst regelt Abs 3 nichts (`nichtGeregelt`). Ob die Verweigerung „unrechtmäßig“ ist, ist eine Wertung (Rechtsurteil, im Verfahren durch Beschluss nach § 324 entschieden; Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen; ein feststehendes `nein` schlägt ein `offen`).
    * @key p336/abs3 -/
def eidverweigerungFolgen (unrechtmaessig : Wertung) (kostenVerursacht schadenVerursacht muthwillig : Wertung) : FolgenEidverweigerung :=
  { zwangsmittel := match Ausgang.ausWertung unrechtmaessig with
      | .besteht => zwangsmittelVonAmtswegen .eidVerweigert
      | a => a
    kostenersatz := kostenersatzpflicht unrechtmaessig false kostenVerursacht
    schaden := schadenshaftung unrechtmaessig schadenVerursacht
    mutwillensstrafe := Ausgang.ausWertung (Wertung.und unrechtmaessig muthwillig) }

/-- Ist der Zeuge vor seiner Abhörung zu beeiden? Ja (`besteht`) als Regel; wird die Beeidigung nach einer anderen Vorschrift vorbehalten oder unterlassen (Abs 2 und 3, § 336, § 338), regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p337/abs1/satz1 -/
def beeidigungVorAbhoerung (andereVorschriftWeichtAb : Bool) : Ausgang :=
  if andereVorschriftWeichtAb then .nichtGeregelt else .besteht

/-- Der Zweck einer Befragung des Zeugen vor der Beeidigung. -/
inductive Befragungszweck where
  /-- Aufklärung über die persönlichen Verhältnisse des Zeugen. -/
  | persoenlicheVerhaeltnisse
  /-- Aufklärung über die Zulässigkeit seiner Abhörung oder Beeidigung. -/
  | zulaessigkeitAbhoerungOderBeeidigung
  /-- Aufklärung, ob er eine für die Ermittlung des Sachverhaltes dienliche Aussage abzulegen vermag. -/
  | dienlichkeitDerAussage
  /-- Ein anderer Zweck. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Kann der Zeuge vor der Beeidigung befragt werden? Befugt (`besteht`) zu den drei genannten Zwecken; zu anderen Zwecken regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p337/abs1/satz2 -/
def vorbefragungZulaessig (z : Befragungszweck) : Ausgang :=
  match z with
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- Die Befugnis des erkennenden Gerichts nach der Befragung: befugt (`besteht`) nach Befragung und Anhörung der Parteien; ohne Anhörung `ausgeschlossen`; ohne Befragung regelt Abs 2 Satz 1 nichts (`nichtGeregelt`). -/
def beschlussNachBefragung (befragtVorBeeidigung parteienGehoert : Bool) : Ausgang :=
  if !befragtVorBeeidigung then .nichtGeregelt else if parteienGehoert then .besteht else .ausgeschlossen

/-- Kann beschlossen werden, dass die Abhörung des Zeugen zu unterbleiben hat? Das erkennende Gericht kann es nach der Befragung und Anhörung der Parteien (`besteht`); der beauftragte oder ersuchte Richter muss in jedem Falle die Abhörung vornehmen (`ausgeschlossen`).
    * @key p337/abs2/satz1
    * @key p337/abs2/satz2 -/
def abhoerungKannUnterbleiben (o : Organ) (befragtVorBeeidigung parteienGehoert : Bool) : Ausgang :=
  match o with
  | .erkennendesGericht => beschlussNachBefragung befragtVorBeeidigung parteienGehoert
  | .beauftragterRichter | .ersuchterRichter => .ausgeschlossen

/-- Kann die Entscheidung über die Beeidigung bis nach der Abhörung vorbehalten werden (Nacheid)? Das erkennende Gericht kann es nach der Befragung und Anhörung der Parteien; der beauftragte oder ersuchte Richter kann die Entscheidung aufschieben oder dem erkennenden Gericht vorbehalten, ohne weitere Voraussetzung (`besteht`).
    * @key p337/abs2/satz1
    * @key p337/abs2/satz2 -/
def nacheidVorbehaltMoeglich (o : Organ) (befragtVorBeeidigung parteienGehoert : Bool) : Ausgang :=
  match o with
  | .erkennendesGericht => beschlussNachBefragung befragtVorBeeidigung parteienGehoert
  | .beauftragterRichter | .ersuchterRichter => .besteht

/-- Kann das Gericht (oder der die Vernehmung leitende Richter) die Entscheidung über den Eid bis nach der Abhörung vorbehalten, wenn sich der Zeuge der Beantwortung von Fragen nicht entschlägt, hinsichtlich deren er die Aussage nach § 321 Z 1 und 2 verweigern dürfte? Befugt (`besteht`) in diesem Fall (ob er zur Verweigerung berechtigt wäre, ist ein Rechtsurteil und eine Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen); sonst regelt der Absatz nichts (`nichtGeregelt`).
    * @key p337/abs3/satz1
    * @key p337/abs3/satz2 -/
def nacheidVorbehaltBeiVerweigerungsrecht (sichNichtEntschlagen : Bool) (frageMitVerweigerungsrecht : Wertung) : Ausgang :=
  if sichNichtEntschlagen then Ausgang.ausWertung frageMitVerweigerungsrecht else .nichtGeregelt

/-- Der Inhalt der Erinnerung an die Pflichten des Zeugen vor der Abhörung bei vorbehaltenem Eid. -/
structure Erinnerung where
  /-- An die Pflicht zur Angabe der Wahrheit. -/
  wahrheitspflicht : Bool
  /-- An die Heiligkeit und Bedeutung des vorbehaltenen Eides. -/
  bedeutungDesEides : Bool
  /-- An die strafrechtlichen Folgen einer falschen Beweisaussage. -/
  strafrechtlicheFolgen : Bool
  deriving DecidableEq, Repr

/-- Ist der Zeuge vor der Abhörung ordnungsgemäß erinnert worden? Pflicht erfüllt (`besteht`), wenn alle drei Punkte erinnert wurden; sonst verfehlt (`ausgeschlossen`; die Folge sagt der Absatz nicht); wird die Entscheidung über die Beeidigung nicht vorbehalten, regelt Abs 1 nichts (`nichtGeregelt`).
    * @key p338/abs1 -/
def erinnerungVorAbhoerung (beeidigungVorbehalten : Bool) (e : Erinnerung) : Ausgang :=
  if !beeidigungVorbehalten then .nichtGeregelt
  else if e.wahrheitspflicht && e.bedeutungDesEides && e.strafrechtlicheFolgen then .besteht else .ausgeschlossen

/-- Kann nach Ablegung der Aussage ausgesprochen werden, dass die Beeidigung unterbleibt? Befugt (`besteht`) mit Rücksicht auf die Unerheblichkeit der Aussage oder auf das ihr zukommende geringe Maß von Glaubwürdigkeit (Wertungen: eine genügt; fehlen beide, regelt Abs 2 nichts (`nichtGeregelt`, Lesart ‚kann … wenn‘ im Modulkopf); sonst `offen`); zuständig ist das erkennende Gericht oder der die Vernehmung leitende Richter.
    * @key p338/abs2 -/
def beeidigungUnterbleibtNachAussage (unerheblich geringeGlaubwuerdigkeit : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder unerheblich geringeGlaubwuerdigkeit)

/-- Kann das erkennende Gericht die nachträgliche Beeidigung verfügen? Befugt (`besteht`), wenn die Vernehmung durch einen beauftragten oder ersuchten Richter geschah und eine unbeeidete Aussage eingelangt ist; sonst regelt Abs 3 nichts (`nichtGeregelt`).
    * @key p338/abs3 -/
def nachtraeglicheBeeidigung (durchBeauftragtenOderErsuchtenVernommen unbeeideteAussageEingelangt : Bool) : Ausgang :=
  if durchBeauftragtenOderErsuchtenVernommen && unbeeideteAussageEingelangt then .besteht else .nichtGeregelt

/-- Kann der OGH überprüfen, ob ein Zeuge oder eine Partei eidlich zu vernehmen ist? Nein (`ausgeschlossen`; OGH RS0040526); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def eidlicheVernehmungOghPruefbar (betrifftFrageDerEidlichenVernehmung : Bool) : Ausgang :=
  if betrifftFrageDerEidlichenVernehmung then .ausgeschlossen else .nichtGeregelt

/-- Berührt ein Verstoß gegen die Förmlichkeiten des § 337 Abs 2 (Vorbehalt und Beschlussfassung zum Nacheid) die Gültigkeit des Nacheides? Nein (`ausgeschlossen`; OGH RS0040523); ohne Verstoß regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def ungueltigkeitDurchFormverstoss (verstossGegenFoermlichkeiten : Bool) : Ausgang :=
  if verstossGegenFoermlichkeiten then .ausgeschlossen else .nichtGeregelt

/-- Kann die unterlassene Beeidigung als Mangelhaftigkeit des Berufungsverfahrens geltend gemacht werden? Nur bei einer Rüge im Sinne des § 196 Abs 1; ohne Rüge nein (`ausgeschlossen`; OGH RS0037251); mit Rüge oder bei einem Verzicht auf die Beeidigung regelt der Rechtssatz nichts weiter (`nichtGeregelt`). -/
def unterlassungAlsMangel (aufBeeidigungVerzichtet geruegt : Bool) : Ausgang :=
  if aufBeeidigungVerzichtet || geruegt then .nichtGeregelt else .ausgeschlossen

/-! ## Beispiele und Sätze -/

/-- § 333 Abs 1 bis 3: Kostenersatz, Neuladung mit Ordnungsstrafe, Verdoppelung bis zum Höchstbetrag (200 000 Cent, doppelt 400 000 offen), Vorführung bei Wiederholung, Aufhebung und Erlass bei nachträglicher Entschuldigung, Schadenshaftung. -/
theorem kostenersatz_333_beispiele :
    kostenersatzNachAusbleiben .ja false .nein .ja = .besteht ∧
    kostenersatzNachAusbleiben .ja false .nein .nein = .nichtGeregelt ∧
    kostenersatzNachAusbleiben .ja true .nein .ja = .nichtGeregelt ∧
    kostenersatzNachAusbleiben .ja false .ja .ja = .nichtGeregelt ∧
    kostenersatzNachAusbleiben .offen false .nein .ja = .offen ∧
    neuladungMitOrdnungsstrafe .ja false .nein false = .besteht ∧
    neuladungMitOrdnungsstrafe .offen false .nein false = .offen ∧
    neuladungMitOrdnungsstrafe .nein false .nein false = .nichtGeregelt ∧
    verdoppelteOrdnungsstrafe 100000 = .besteht ∧ verdoppelteOrdnungsstrafe 100001 = .offen ∧
    ordnungsstrafeZulaessig 200000 = .besteht ∧ ordnungsstrafeZulaessig 200001 = .ausgeschlossen ∧
    vorfuehrungAnzuordnen true .ja false .nein = .besteht ∧ vorfuehrungAnzuordnen false .ja false .nein = .nichtGeregelt ∧
    vorfuehrungAnzuordnen true .offen false .nein = .offen ∧ vorfuehrungAnzuordnen true .ja false .offen = .offen ∧
    vorfuehrungAnzuordnen true .nein false .nein = .nichtGeregelt ∧ vorfuehrungAnzuordnen true .offen true .offen = .nichtGeregelt ∧
    ordnungsstrafenAufzuheben .ja = .besteht ∧ ordnungsstrafenAufzuheben .nein = .nichtGeregelt ∧
    kostenerlassBefugt .ja = .besteht ∧ kostenerlassBefugt .nein = .nichtGeregelt ∧ kostenerlassBefugt .offen = .offen ∧
    schadenshaftungAusbleiben .ja .ja .ja = .besteht ∧ schadenshaftungAusbleiben .ja .nein .ja = .nichtGeregelt ∧
    schadenshaftungAusbleiben .ja .offen .ja = .offen ∧
    zwangsmittelGegenZeugen true true = .ausgeschlossen ∧ zwangsmittelGegenZeugen true false = .nichtGeregelt ∧
    zwangsmittelGegenZeugen false true = .nichtGeregelt ∧
    ordnungsmaessigGeladen true .ja = .nein ∧ ordnungsmaessigGeladen true .offen = .nein ∧ ordnungsmaessigGeladen false .offen = .offen := by decide

/-- Lesart ‚kann … wenn‘: Fehlt die Voraussetzung der Befugnis (keine nachträgliche Entschuldigung, weder Unerheblichkeit noch geringe Glaubwürdigkeit), regelt der Satz nichts; ‚ausgeschlossen‘ folgt daraus nicht. -/
theorem lesart_kann_wenn_333 :
    kostenerlassBefugt .nein = .nichtGeregelt ∧ kostenerlassBefugt .nein ≠ .ausgeschlossen ∧
    beeidigungUnterbleibtNachAussage .nein .nein = .nichtGeregelt ∧ beeidigungUnterbleibtNachAussage .nein .nein ≠ .ausgeschlossen := by decide

/-- Feststehend vor offen: Steht eine Voraussetzung des Ausbleibens als nicht gegeben fest, bleibt das Ergebnis `nichtGeregelt`, auch wenn eine andere offen ist. -/
theorem feststehend_vor_offen_333 :
    neuladungMitOrdnungsstrafe .offen true .offen false = .nichtGeregelt ∧
    neuladungMitOrdnungsstrafe .nein false .offen false = .nichtGeregelt ∧
    kostenersatzNachAusbleiben .offen false .offen .nein = .nichtGeregelt := by decide

/-- OLG Wien RW0000259: Die Immunität des Zeugen ist für die Neuladung mit Ordnungsstrafe unerheblich. -/
theorem immunitaet_unerheblich_fuer_ordnungsstrafe (g : Wertung) (e : Bool) (w : Wertung) :
    neuladungMitOrdnungsstrafe g e w true = neuladungMitOrdnungsstrafe g e w false := rfl

/-- § 334: Der Beschluss wird am Freitag, 11. 12. 2026 rechtskräftig; die vierzehn Tage enden am Freitag, 25. 12. (Weihnachten) und rücken auf Montag, 28. 12.; am 28. 12. ist der Antrag mit Kostenverzeichnis zulässig, am 29. 12. ausgeschlossen, ohne Verzeichnis rechtzeitig offen; ohne Feiertag (Rechtskraft Dienstag, 1. 12.) endet die Frist am Dienstag, 15. 12.; für andere Anlässe regelt § 334 nichts. -/
theorem kostenfeststellung_334_beispiele :
    kostenfeststellungFristEnde kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    kostenfeststellungFristEnde kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 15 ∧
    kostenfeststellungAntrag .ausbleiben333 kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) true = .besteht ∧
    kostenfeststellungAntrag .ausbleiben333 kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) true = .ausgeschlossen ∧
    kostenfeststellungAntrag .weigerung326 kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) false = .offen ∧
    kostenfeststellungAntrag .weigerung326 kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 16) true = .ausgeschlossen ∧
    kostenfeststellungAntrag .sonstiger kalender2026 (tagNr 2026 12 1) (tagNr 2026 12 31) true = .nichtGeregelt ∧
    kostenfeststellungZustaendig .ausbleiben333 .ersuchterRichter = .nichtGeregelt ∧
    kostenfeststellungZustaendig .ausbleiben333 .beauftragterRichter = .nichtGeregelt ∧
    kostenfeststellungZustaendig .weigerung326 .ersuchterRichter = .offen ∧
    kostenfeststellungZustaendig .weigerung326 .beauftragterRichter = .offen ∧
    kostenfeststellungZustaendig .ausbleiben333 .erkennendesGericht = .nichtGeregelt ∧
    kostenfeststellungZustaendig .sonstiger .ersuchterRichter = .nichtGeregelt := by decide

/-- „Nur dann, wenn“ (§ 334 Satz 3) ist eine notwendige Bedingung: Dass der Richter zum Ausspruch berufen war, macht die Feststellung nie schon zu seiner Pflicht (`besteht`); fehlt die Bedingung feststehend, ist sie ausgeschlossen (`nurWenn .nein`). -/
theorem kostenfeststellung_zustaendig_nie_besteht (a : Kostenanlass) (o : Organ) :
    kostenfeststellungZustaendig a o ≠ .besteht ∧ nurWenn .nein = .ausgeschlossen := by
  refine ⟨?_, by decide⟩
  cases a <;> cases o <;> decide

/-- § 335: Fristbestimmung auf Antrag, Zuständigkeit, Anhörung des Gegners, Präklusion nach Fristablauf (entschuldigt: immer; unentschuldigt: nur nach Ausschöpfung der Zwangsmittel), Fortsetzungsantrag (nur der Gegner der säumigen Partei) und die Benützung des nachträglich vernommenen Zeugen. -/
theorem praeklusion_335_beispiele :
    fristZuBestimmen335 true true .ja = .besteht ∧ fristZuBestimmen335 true true .nein = .nichtGeregelt ∧
    fristZuBestimmen335 true true .offen = .offen ∧ fristZuBestimmen335 false true .ja = .nichtGeregelt ∧
    fristZuBestimmen335 true false .ja = .nichtGeregelt ∧
    fristbestimmungZustaendig .erkennendesGericht = .besteht ∧ fristbestimmungZustaendig .ersuchterRichter = .nichtGeregelt ∧
    anhoerungDesGegners335 true = .besteht ∧ anhoerungDesGegners335 false = .ausgeschlossen ∧
    praeklusionTritEin true true .entschuldigt false = .besteht ∧
    praeklusionTritEin true true .unentschuldigt false = .ausgeschlossen ∧
    praeklusionTritEin true true .unentschuldigt true = .besteht ∧
    praeklusionTritEin false true .entschuldigt true = .nichtGeregelt ∧
    praeklusionTritEin true false .unentschuldigt true = .nichtGeregelt ∧
    fortsetzungsantragZulaessig true false .nein = .besteht ∧ fortsetzungsantragZulaessig true false .ja = .ausgeschlossen ∧
    fortsetzungsantragZulaessig true false .offen = .offen ∧ fortsetzungsantragZulaessig false true .nein = .nichtGeregelt ∧
    nachtraeglicheVernehmungBenuetzbar true .nein = .besteht ∧ nachtraeglicheVernehmungBenuetzbar true .ja = .ausgeschlossen ∧
    nachtraeglicheVernehmungBenuetzbar false .nein = .nichtGeregelt := by decide

/-- OGH RS0134595: Bei entschuldigtem Fernbleiben ist die Ausschöpfung der Zwangsmittel für die Präklusion unerheblich. -/
theorem praeklusion_entschuldigt_unabhaengig_von_zwangsmitteln (a b : Bool) :
    praeklusionTritEin a b .entschuldigt true = praeklusionTritEin a b .entschuldigt false := by
  unfold praeklusionTritEin; split <;> rfl

/-- OGH RS0040413: Ob der Fortsetzungsantrag in derselben Tagsatzung gestellt wird, ist unerheblich. -/
theorem fortsetzungsantrag_gleiche_tagsatzung_unerheblich (f : Bool) (w : Wertung) :
    fortsetzungsantragZulaessig f true w = fortsetzungsantragZulaessig f false w := rfl

/-- § 336 Abs 1 bis 3: Das vierzehnte Lebensjahr (Geburtstag 15. 5. 2012: am 14. 5. 2026 noch nicht, am 15. 5. offen, am 16. 5. zurückgelegt), jeder Grund allein, feststehend vor offen, getilgte Verurteilung kein Hindernis, Unterlassen der Beeidigung ohne Antrag, Eidverweigerung wie Aussageverweigerung. -/
theorem eidesverbot_336_beispiele :
    vierzehntesLebensjahrNochNichtZurueckgelegt ⟨2012, 5, 15⟩ ⟨2026, 5, 14⟩ = .ja ∧
    vierzehntesLebensjahrNochNichtZurueckgelegt ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = .offen ∧
    vierzehntesLebensjahrNochNichtZurueckgelegt ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ = .nein ∧
    eidesverbot false false .nein .nein = .nichtGeregelt ∧
    eidesverbot true false .nein .nein = .besteht ∧
    eidesverbot false false .ja .nein = .besteht ∧
    eidesverbot false false .nein .ja = .besteht ∧
    eidesverbot false false .offen .nein = .offen ∧
    eidesverbot false false .offen .ja = .besteht ∧
    eidesverbot true true .nein .nein = .nichtGeregelt ∧
    beeidigungUnterlassbar false = .besteht ∧ beeidigungUnterlassbar true = .nichtGeregelt ∧
    (eidverweigerungFolgen .ja .ja .ja .ja).zwangsmittel = .besteht ∧
    (eidverweigerungFolgen .ja .ja .ja .ja).kostenersatz = .besteht ∧
    (eidverweigerungFolgen .ja .ja .ja .ja).schaden = .besteht ∧
    (eidverweigerungFolgen .ja .ja .ja .ja).mutwillensstrafe = .besteht ∧
    (eidverweigerungFolgen .ja .nein .offen .nein).kostenersatz = .nichtGeregelt ∧
    (eidverweigerungFolgen .ja .nein .offen .nein).schaden = .offen ∧
    (eidverweigerungFolgen .nein .ja .ja .ja).zwangsmittel = .nichtGeregelt ∧
    (eidverweigerungFolgen .nein .ja .ja .ja).mutwillensstrafe = .nichtGeregelt ∧
    (eidverweigerungFolgen .offen .ja .ja .ja).zwangsmittel = .offen ∧
    (eidverweigerungFolgen .offen .ja .ja .ja).kostenersatz = .offen ∧
    (eidverweigerungFolgen .offen .nein .ja .ja).kostenersatz = .nichtGeregelt ∧
    (eidverweigerungFolgen .offen .ja .ja .nein).mutwillensstrafe = .nichtGeregelt := by decide

/-- OGH RS0040601: Eine getilgte Verurteilung ist kein Eideshindernis. -/
theorem getilgte_verurteilung_kein_hindernis (a b : Wertung) :
    eidesverbot true true a b = eidesverbot false false a b := rfl

/-- § 337 Abs 1 bis 3: Voreid als Regel, Vorbefragung zu den drei Zwecken, Beschluss des erkennenden Gerichts nur nach Befragung und Anhörung, der beauftragte oder ersuchte Richter muss abhören und kann den Eid vorbehalten, Vorbehalt bei Fragen mit Verweigerungsrecht. -/
theorem eid_337_beispiele :
    beeidigungVorAbhoerung false = .besteht ∧ beeidigungVorAbhoerung true = .nichtGeregelt ∧
    vorbefragungZulaessig .persoenlicheVerhaeltnisse = .besteht ∧
    vorbefragungZulaessig .zulaessigkeitAbhoerungOderBeeidigung = .besteht ∧
    vorbefragungZulaessig .dienlichkeitDerAussage = .besteht ∧ vorbefragungZulaessig .sonstiger = .nichtGeregelt ∧
    abhoerungKannUnterbleiben .erkennendesGericht true true = .besteht ∧
    abhoerungKannUnterbleiben .erkennendesGericht true false = .ausgeschlossen ∧
    abhoerungKannUnterbleiben .erkennendesGericht false true = .nichtGeregelt ∧
    abhoerungKannUnterbleiben .beauftragterRichter true true = .ausgeschlossen ∧
    abhoerungKannUnterbleiben .ersuchterRichter false false = .ausgeschlossen ∧
    nacheidVorbehaltMoeglich .erkennendesGericht true true = .besteht ∧
    nacheidVorbehaltMoeglich .erkennendesGericht true false = .ausgeschlossen ∧
    nacheidVorbehaltMoeglich .beauftragterRichter false false = .besteht ∧
    nacheidVorbehaltMoeglich .ersuchterRichter false true = .besteht ∧
    nacheidVorbehaltBeiVerweigerungsrecht true .ja = .besteht ∧ nacheidVorbehaltBeiVerweigerungsrecht false .ja = .nichtGeregelt ∧
    nacheidVorbehaltBeiVerweigerungsrecht true .nein = .nichtGeregelt ∧ nacheidVorbehaltBeiVerweigerungsrecht true .offen = .offen := by decide

/-- § 338 Abs 1 bis 3 und die Rechtssätze zum Eid: Erinnerung vor der Abhörung, Unterbleiben der Beeidigung nach der Aussage, nachträgliche Beeidigung, Überprüfung durch den OGH, Formverstoß beim Nacheid, Mangel nur bei Rüge. -/
theorem eid_338_beispiele :
    erinnerungVorAbhoerung true ⟨true, true, true⟩ = .besteht ∧ erinnerungVorAbhoerung true ⟨true, false, true⟩ = .ausgeschlossen ∧
    erinnerungVorAbhoerung false ⟨false, false, false⟩ = .nichtGeregelt ∧
    beeidigungUnterbleibtNachAussage .ja .nein = .besteht ∧ beeidigungUnterbleibtNachAussage .nein .ja = .besteht ∧
    beeidigungUnterbleibtNachAussage .nein .nein = .nichtGeregelt ∧ beeidigungUnterbleibtNachAussage .offen .nein = .offen ∧
    nachtraeglicheBeeidigung true true = .besteht ∧ nachtraeglicheBeeidigung true false = .nichtGeregelt ∧
    nachtraeglicheBeeidigung false true = .nichtGeregelt ∧
    eidlicheVernehmungOghPruefbar true = .ausgeschlossen ∧ eidlicheVernehmungOghPruefbar false = .nichtGeregelt ∧
    ungueltigkeitDurchFormverstoss true = .ausgeschlossen ∧ ungueltigkeitDurchFormverstoss false = .nichtGeregelt ∧
    unterlassungAlsMangel false false = .ausgeschlossen ∧ unterlassungAlsMangel false true = .nichtGeregelt ∧
    unterlassungAlsMangel true false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.ZeugenAusbleiben333
