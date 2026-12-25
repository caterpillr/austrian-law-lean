import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.RechnungslegungFristen
import AustrianLawLean.UGB.OffenlegungJahresabschluss

/-!
# Überwachung der Übermittlungspflicht, Prüfungspflicht des Firmenbuchgerichts, Zwangsstrafen, Stundung und Nachlass (§§ 281c, 282, 283, 284, 285 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 281c (`NOR40279627`), § 282 (`NOR40275583`), § 283 (`NOR40275584`), § 284 (`NOR40276908`), § 285 (`NOR40167730`).

§ 281c gehört zum Zweiten Titel (‚Offenlegung, Veröffentlichung und Vervielfältigung, Prüfung durch das Firmenbuchgericht‘), §§ 282 bis 285 gehören zum Dritten Titel (‚Prüfungspflicht und Zwangsstrafen‘) des Zweiten Abschnitts im Dritten Buch (‚Rechnungslegung und sonstige Unternehmensberichterstattung‘). Modelliert sind die Aufforderungsfrist nach § 281c, die Prüfung und die Fiktion der unrichtigen Inanspruchnahme von Größenerleichterungen (§ 282), die Zwangsstrafen nach § 283 (Rahmen in Cent, Kleinstkapitalgesellschaften, Strafverfügung und Einspruch, weitere Verfügungen im Zweimonatsrhythmus, Abstand, Faktoren für mittelgroße und große Gesellschaften, Vollstreckung, Adressaten), die Höchstbeträge und die Verjährung nach § 284 und die Stundung und der Nachlass nach § 285. Beträge sind in Cent. Was ein „unvorhergesehenes oder unabwendbares Ereignis“, eine „besondere Härte“ oder ein „geringes Verschulden“ ist, sind Wertungen (Eingaben); die Rechtssätze dazu sind im Modell als eigene Regeln festgehalten.

Zitate:
* **§ 281c UGB:**
  * § 281c Abs 1: „Das Firmenbuchgericht, bei dem die Unterlagen nach § 281a Abs. 1 eingereicht werden müssen, ist zur Überwachung der Übermittlungspflicht nach § 281a zuständig.“
  * § 281c Abs 2 Satz 1: „Ein Zwangsstrafverfahren zur Erzwingung der Einreichung der Unterlagen nach § 283 ist auch zur Erzwingung der Übermittlung nach § 281a zu führen.“
  * § 281c Abs 2 Satz 2: „Soweit Unterlagen nicht den Vorschriften des § 281a Abs. 2 und 3 oder allfälliger delegierter Rechtsakte oder Verordnungen nach § 281a Abs. 6 entsprechen, sind die gesetzlichen Vertreter aufzufordern, die Unterlagen den Vorschriften entsprechend binnen vier Wochen nach Zustellung der Aufforderung zu übermitteln.“
  * § 281c Abs 2 Satz 3: „Wenn die Frist verstrichen ist, ohne dass die Unterlagen den Vorschriften entsprechend übermittelt wurden, hat das Firmenbuchgericht ein Zwangsstrafverfahren nach § 283 zu führen, bis die Unterlagen vorschriftsgemäß übermittelt sind.“
* **§ 282 UGB:**
  * § 282 Abs 1: „Das Gericht hat zu prüfen, ob die gemäß §§ 277 bis 281 offenzulegenden Unterlagen vollzählig zum Firmenbuch eingereicht und ob, soweit Veröffentlichungen vorgeschrieben sind, diese veranlaßt worden sind.“
  * § 282 Abs 2 Satz 1: „Gibt die Prüfung gemäß Abs. 1 Anlaß zu der Annahme, daß von der Größe der Gesellschaft abhängige Vorschriften nicht hätten in Anspruch genommen werden dürfen, so kann das Gericht zu seiner Unterrichtung von der Gesellschaft innerhalb einer angemessenen Frist die Mitteilung der Bilanzsumme, der Umsatzerlöse gemäß § 189a Z 5 und der durchschnittlichen Zahl der Arbeitnehmer gemäß § 221 Abs. 6 verlangen.“
  * § 282 Abs 2 Satz 2: „Unterläßt die Gesellschaft die fristgemäße Mitteilung, so gelten die Vorschriften als zu Unrecht in Anspruch genommen.“
  * § 282 Abs 3 Satz 1: „Ist eine gebotene Veröffentlichung unterblieben, so hat das Gericht diese Tatsache ohne Durchführung eines Verbesserungsverfahrens auf Kosten der Gesellschaft bekanntzumachen, wenn dies ein Gesellschafter, Gläubiger, Betriebsrat (Zentralbetriebsrat) oder eine gesetzliche Interessenvertretung beantragt.“
  * § 282 Abs 3 Satz 2: „Die Antragsberechtigung ist glaubhaft zu machen.“
  * § 282 Abs 3 Satz 3: „Ein späterer Wegfall der Antragsberechtigung ist unschädlich.“
  * § 282 Abs 3 Satz 4: „Der Antrag kann nicht zurückgenommen werden.“
* **§ 283 UGB:**
  * § 283 Abs 1 Satz 1: „Die gesetzlichen Vertreter der Gesellschaft sind, unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften, zur zeitgerechten Befolgung der § 277 Abs. 1 und 6 und § 280 Abs. 1 und 2 vom Gericht durch Zwangsstrafen von 700 Euro bis 3 600 Euro, bei Kleinstkapitalgesellschaften (§ 221 Abs. 1a) von 350 Euro bis 1 800 Euro anzuhalten.“
  * § 283 Abs 1 Satz 2: „Die Zwangsstrafe ist nach Ablauf der Offenlegungsfrist zu verhängen.“
  * § 283 Abs 1 Satz 3: „Sie ist wiederholt zu verhängen, soweit die genannten Organe ihren Pflichten nach je weiteren zwei Monaten noch nicht nachgekommen sind.“
  * § 283 Abs 1 Satz 4: „Eine Gesellschaft ist als Kleinstkapitalgesellschaft im Sinn dieser Bestimmung anzusehen, wenn sie die gesetzlichen Vertreter zuletzt in plausibler Weise als solche eingestuft haben (§ 277 Abs. 4), es sei denn, es liegen Hinweise vor, dass die Schwellenwerte mittlerweile überschritten wurden.“
  * § 283 Abs 1 Satz 5: „Ansonsten wird eine Kleinstkapitalgesellschaft nur über rechtzeitigen Einwand der Partei als solche behandelt, wobei § 282 Abs. 2 anzuwenden ist.“
  * § 283 Abs 2 Satz 1: „Ist die Offenlegung nach Abs. 1 nicht bis zum letzten Tag der Offenlegungsfrist erfolgt, so ist – sofern die Offenlegung nicht bis zum Tag vor Erlassung der Zwangsstrafverfügung bei Gericht eingelangt ist – ohne vorausgehendes Verfahren durch Strafverfügung eine Zwangsstrafe von 700 Euro, bei Kleinstkapitalgesellschaften (§ 221 Abs. 1a) von 350 Euro zu verhängen.“
  * § 283 Abs 2 Satz 2: „Von der Verhängung einer Zwangsstrafverfügung kann abgesehen werden, wenn das in Abs. 1 genannte Organ offenkundig durch ein unvorhergesehenes oder unabwendbares Ereignis an der fristgerechten Offenlegung gehindert war.“
  * § 283 Abs 2 Satz 3: „In diesem Fall kann – soweit bis dahin noch keine Offenlegung erfolgt ist – mit der Verhängung der Zwangsstrafverfügung bis zum Ablauf von vier Wochen nach Wegfall des Hindernisses, welches der Offenlegung entgegenstand, zugewartet werden.“
  * § 283 Abs 2 Satz 4: „Zwangsstrafverfügungen sind wie Klagen zuzustellen.“
  * § 283 Abs 2 Satz 5: „Gegen die Zwangsstrafverfügung kann das jeweilige Organ binnen 14 Tagen Einspruch erheben, andernfalls erwächst die Zwangsstrafverfügung in Rechtskraft.“
  * § 283 Abs 2 Satz 6: „Im Einspruch sind die Gründe für die Nichtbefolgung der in Abs. 1 genannten Pflichten anzuführen.“
  * § 283 Abs 2 Satz 7: „Gegen die Versäumung der Einspruchsfrist kann Wiedereinsetzung in den vorigen Stand bewilligt werden (§ 21 AußStrG).“
  * § 283 Abs 2 Satz 8: „Ist der Einspruch verspätet oder fehlt ihm jegliche Begründung, so ist er mit Beschluss zurückzuweisen.“
  * § 283 Abs 3 Satz 1: „Mit der rechtzeitigen Erhebung des begründeten Einspruchs tritt die Zwangsstrafverfügung außer Kraft.“
  * § 283 Abs 3 Satz 2: „Über die Verhängung der Zwangsstrafe ist im ordentlichen Verfahren mit Beschluss zu entscheiden.“
  * § 283 Abs 3 Satz 3: „Ist nicht mit Einstellung des Zwangsstrafverfahrens vorzugehen, so kann – ohne vorherige Androhung – eine Zwangsstrafe von 700 Euro bis 3 600 Euro, bei Kleinstkapitalgesellschaften (§ 221 Abs. 1a) von 350 Euro bis 1 800 Euro verhängt werden.“
  * § 283 Abs 3 Satz 4: „Gegen die Verhängung einer Zwangsstrafe im ordentlichen Verfahren steht dem jeweiligen Organ ein Rechtsmittel zu (§§ 45 ff. AußStrG).“
  * § 283 Abs 4 Satz 1: „Ist die Offenlegung innerhalb von zwei Monaten nach Ablauf des letzten Tages der Offenlegungsfrist noch immer nicht erfolgt, so ist durch Strafverfügung eine weitere Zwangsstrafe von 700 Euro, bei Kleinstkapitalgesellschaften (§ 221 Abs. 1a) von 350 Euro zu verhängen.“
  * § 283 Abs 4 Satz 2: „Das Gleiche gilt bei Unterbleiben der Offenlegung für jeweils weitere zwei Monate; wird gegen eine solche Zwangsstrafverfügung Einspruch erhoben, so ist der Beschluss über die verhängte Zwangsstrafe zu veröffentlichen.“
  * § 283 Abs 4 Satz 3: „Zwischen dem Tag der Erlassung einer Zwangsstrafverfügung nach diesem Absatz und dem Tag der Erlassung einer vorangegangenen Zwangsstrafverfügung, die denselben Adressaten und denselben Bilanzstichtag betrifft, müssen mindestens sechs Wochen liegen.“
  * § 283 Abs 5 Satz 1: „Richtet sich die Zwangsstrafverfügung gemäß Abs. 4 gegen ein in Abs. 1 genanntes Organ einer mittelgroßen (§ 221 Abs. 2) Kapitalgesellschaft, so erhöhen sich die damit zu verhängenden Zwangsstrafen sowie die in Abs. 1 und 3 angedrohten Zwangsstrafen im ordentlichen Verfahren jeweils auf das Dreifache.“
  * § 283 Abs 5 Satz 2: „Wird das Zwangsstrafenverfahren gegen ein in Abs. 1 genanntes Organ einer großen (§ 221 Abs. 3) Kapitalgesellschaft geführt, so erhöhen sich diese Beträge jeweils auf das Sechsfache.“
  * § 283 Abs 5 Satz 3: „Als Grundlage für die Größenklasse kann der zuletzt vorgelegte Jahresabschluss herangezogen werden.“
  * § 283 Abs 6: „Die Zwangsstrafen sind auch dann zu vollstrecken, wenn die Bestraften ihrer Pflicht nachkommen oder deren Erfüllung unmöglich geworden ist.“
  * § 283 Abs 7 Satz 1: „Die den gesetzlichen Vertretern in den § 277 Abs. 1 und 6 und § 280 Abs. 1 und 2 auferlegten Pflichten treffen auch die Gesellschaft.“
  * § 283 Abs 7 Satz 2: „Kommt die Gesellschaft diesen Pflichten durch ihre Organe nicht nach, so ist gleichzeitig auch mit der Verhängung von Zwangsstrafen unter sinngemäßer Anwendung der Abs. 1 bis 6 auch gegen die Gesellschaft vorzugehen.“
* **§ 284 UGB:**
  * § 284 Abs 1 Satz 1: „Das Gericht hat folgende Personen zur Befolgung nachstehender Bestimmungen durch Zwangsstrafen bis zu 7 000 Euro, bei einer kleinen Kapitalgesellschaft bis zu 3 600 Euro anzuhalten:“
  * § 284 Abs 1 Z 1: „die gesetzlichen Vertreter der Gesellschaft und die Gesellschaft selbst zur Befolgung des § 222 Abs. 1, des § 243b, des § 243c Abs. 2 Z 2a, des § 244 Abs. 1 bis 3, des § 247 Abs. 3, des § 249 Abs. 3, des § 265 Abs. 2, des § 267a, des § 270 Abs. 1 sechster Satz in Verbindung mit dem siebenten Satz und Abs. 4 dritter Satz, des § 272 Abs. 1 bis 3, des § 277 Abs. 4, des § 280 Abs. 3 und des § 281 Abs. 1 bis 3;“
  * § 284 Abs 1 Z 2: „die Aufsichtsratsmitglieder zur Befolgung des § 270 Abs. 1 zweiter und sechster Satz;“
  * § 284 Abs 1 Z 3: „im Fall einer inländischen Zweigniederlassung einer ausländischen Kapitalgesellschaft die für diese im Inland vertretungsbefugten Personen zur Befolgung des § 280a.“
  * § 284 Abs 2: „§ 24 Abs. 2 bis 5 FBG ist mit der Maßgabe anzuwenden, dass sich der Strafrahmen nach Abs. 1 richtet, und im Fall des § 24 Abs. 5 FBG bei einer mittelgroßen (§ 221 Abs. 2) Kapitalgesellschaft bis 20 000 Euro und bei einer großen (§ 221 Abs. 3) Kapitalgesellschaft bis 50 000 Euro reicht.“
  * § 284 Abs 2a: „Abweichend von Abs. 2 ist bei Zwangsstrafen zur Befolgung des § 243c Abs. 2 Z 2a § 24 Abs. 4 FBG nicht anzuwenden.“
  * § 284 Abs 3 Satz 1: „Die Strafbarkeit verjährt fünf Jahre nach dem Zeitpunkt, zu dem gegenüber dem Gericht die Einreichung nach dem Gesetz spätestens hätte vorgenommen oder eine Erklärung hätte abgegeben werden müssen.“
  * § 284 Abs 3 Satz 2: „Die Verjährung wird durch die Einleitung eines Strafverfahrens gegen den mutmaßlichen Verletzer unterbrochen; die Unterbrechungswirkung erstreckt sich auch auf die Gesellschaft.“
  * § 284 Abs 3 Satz 3: „Mit jeder Unterbrechung beginnt die Frist neu zu laufen; sie endet jedoch jedenfalls zehn Jahre nach Beendigung der Rechtsverletzung.“
  * § 284 Abs 3 Satz 4: „Die Dauer des Gerichtsverfahrens wird in die Frist nicht eingerechnet.“
  * § 284 Abs 4 Satz 1: „Den bestraften Personen sind auch allenfalls angefallene Verfahrenskosten, die vorläufig aus Amtsgeldern getragen wurden, zur Zahlung aufzutragen.“
  * § 284 Abs 4 Satz 2: „Gesellschaften mit Sitz im Inland haften für die über ihre Vertreter nach Abs. 1 verhängten Geldstrafen und allfällige Verfahrenskosten zur ungeteilten Hand.“
* **§ 285 UGB:**
  * § 285 Abs 1 Satz 1: „Während der Dauer eines Insolvenzverfahrens mit Ausnahme eines Sanierungsverfahrens mit Eigenverwaltung sind keine Zwangsstrafverfügungen nach § 283 zu erlassen.“
  * § 285 Abs 1 Satz 2: „Rechte von Gesellschaftern und Dritten, die Offenlegung einzufordern, bleiben unberührt.“
  * § 285 Abs 2 Satz 1: „Auf Antrag des Adressaten einer Zwangsstrafe kann das Firmenbuchgericht den Zeitpunkt der Entrichtung einer Zwangsstrafe auch über mehr als sechs Monate hinausschieben (Stundung) oder die Entrichtung in Raten bewilligen, wenn die sofortige oder die sofortige volle Entrichtung der Strafe für den Antragsteller mit besonderer Härte verbunden wäre und die Einbringlichkeit der Zwangsstrafe durch den Aufschub nicht gefährdet wird.“
  * § 285 Abs 2 Satz 2: „Die Entrichtung in Raten darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Zahlungspflichtige mit mindestens zwei Raten in Verzug ist.“
  * § 285 Abs 3 Satz 1: „Auf Antrag des Adressaten einer Zwangsstrafe kann das Firmenbuchgericht bis zur vollständigen Entrichtung eine Zwangsstrafe ganz oder teilweise nachlassen, wenn alle folgenden Voraussetzungen vorliegen:“
  * § 285 Abs 3 Z 1: „die Einbringung ist für den Antragsteller mit besonderer Härte verbunden,“
  * § 285 Abs 3 Z 2: „alle Offenlegungspflichten sind inzwischen erfüllt oder ihre Erfüllung ist für den Antragsteller nicht mehr möglich,“
  * § 285 Abs 3 Z 3: „dem Antragsteller oder seinen vertretungsbefugten Organen ist nur ein geringes Verschulden an dem Verstoß zur Last zu legen, und“
  * § 285 Abs 3 Z 4: „es bedarf der Einbringung nicht oder nicht in voller Höhe, um den Adressaten oder andere Unternehmen zur künftigen zeitgerechten Offenlegung anzuhalten.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 281c (0 Treffer), § 282 (0 Treffer), § 283 (60 Treffer, 10 gespeichert und gelesen, die übrigen 50 nicht abgefragt), § 284 (1 Treffer, gelesen), § 285 (7 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH.
* § 283, OGH **RS0127070** (`ECLI:AT:OGH0002:2011:RS0127070`, 6Ob132/11x; 6Ob134/11s; 6Ob8/12p; 6Ob32/12t; 6Ob66/12t; 6Ob214/15m; 6Ob88/26y; 6Ob134/26p; 2026-10-20): »Eine Betriebsprüfung kann schon begrifflich nicht als „unvorhergesehenes oder unabwendbares Ereignis“ iSd § 283 Abs 2 UGB angesehen werden.« Im Modell `ereignisZaehlt`.
* § 283, OGH **RS0123571** (`ECLI:AT:OGH0002:2008:RS0123571`, 6Ob33/08h; 6Ob130/09z; 6Ob211/09m; 6Ob134/09p; 6Ob184/11v; 6Ob199/11z; 6Ob200/11x; 6Ob133/11v; 6Ob165/11z (6Ob166/11x); 6Ob66/12t; 6Ob214/15m; 6Ob66/17z; 6Ob198/17m; 6Ob259/20m; 6Ob30/21m; 6Ob106/21p; 6Ob9/26f; 6Ob88/26y; 6Ob134/26p; 2026-10-20): »Für die Verhängung von Zwangsstrafen reicht bloße - auch leichte - Fahrlässigkeit aus.« Im Modell `verschuldenGenuegt`.
* § 283, OGH **RS0127330** (`ECLI:AT:OGH0002:2011:RS0127330`, 6Ob235/11v; 6Ob8/12p; 6Ob131/26x; 6Ob134/26p; 2026-10-20): »Es liegt am Einspruchswerber selbst, schon im Einspruch die der Erfüllung seiner Offenlegungspflicht entgegenstehenden Hindernisse darzutun. § 283 Abs 1 UGB setzt für eine zwingende Bestrafung lediglich das Verstreichen der Offenlegungspflicht von neun Monaten voraus.« Im Modell `verschuldenGenuegt` (Verschulden `keines` bleibt `offen`) und `einspruchZurueckweisen`.
* § 283, OGH **RS0127684** (`ECLI:AT:OGH0002:2012:RS0127684`, 6Ob17/12m; 6Ob66/12t; 6Ob152/12i; 6Ob230/24b; 6Ob131/26x; 2026-10-20): »Im Zwangsstrafverfahren gemäß § 283 UGB besteht kein Verbot der reformatio in peius, weil das Verfahren von Amts wegen eingeleitet wird (§ 55 Abs 2 AußStrG). Das Rekursgericht kann daher den angefochtenen Beschluss auch zu Ungunsten der anfechtenden Partei abändern, also innerhalb des Strafrahmens eine höhere Strafe verhängen.« Im Modell `imRahmen` (jeder Betrag im Rahmen ist zulässig, auch ein höherer als der bisherige).
* § 283, OGH **RS0127331** (`ECLI:AT:OGH0002:2011:RS0127331`, 6Ob235/11v; 6Ob17/12m; 6Ob152/12i; 6Ob1/13k; 6Ob136/21z (6Ob137/21x); 6Ob233/21i; 6Ob29/23t; 6Ob230/24b; 6Ob131/26x; 2026-10-20): »Es bestehen keine Bedenken gegen die gleichzeitige Verhängung mehrerer Zwangsstrafverfügungen für verschiedene (jeweils zweimonatige) Bestrafungszeiträume. Im Spruch jeder einzelner Zwangsstrafverfügung ist aber der Bestrafungszeitraum eindeutig auszudrücken.« Der Teil über den Spruch ist nicht modelliert; zum Teil über die gleichzeitige Verhängung siehe die Wortlautfrage unter „Spannungen“.
* § 283, OGH **RS0120357** (`ECLI:AT:OGH0002:2005:RS0120357`, 5Ob235/05b u. a.; 2026-10-20): »Das Rekursgericht muss selbst bei Vorliegen eines (ausdrücklichen) Antrags einer Partei auf Durchführung einer mündlichen Rekursverhandlung diese nicht zwingend vornehmen; auch in diesem Fall fällt die Beurteilung der Notwendigkeit einer solchen mündlichen Rekursverhandlung allein in das pflichtgemäße Ermessen des Rekursgerichts. Das gilt selbst dann, wenn eine mündliche Verhandlung für das Verfahren erster Instanz zwingend vorgeschrieben ist.« Verfahrensrecht vor dem Rekursgericht, nicht modelliert.
* § 283, OGH **RS0113285** (`ECLI:AT:OGH0002:2000:RS0113285`, 6Ob14/00b u. a.; 2026-10-20): »Die detaillierten Regelungen der 1. und 4. gesellschaftsrechtlichen Richtlinien ließen dem nationalen Gesetzgeber einen nur sehr geringen Umsetzungsspielraum; er hat dafür zu sorgen, dass die Einhaltung der Offenlegungsverpflichtungen durch wirksame, verhältnismäßige und abschreckende Sanktionen abgesichert wird. Die Gestaltung dieser Sanktionen überlassen die Richtlinien dem nationalen Gesetzgeber, sodass nur unverhältnismäßige und damit unsachliche Strafen auch nach innerstaatlichem Recht unzulässig wären. Die in Umsetzung der Richtlinie vom österreichischen Gesetzgeber getroffene Regelung ist auch dann nicht unverhältnismäßig, wenn die Zwangsstrafe zufolge fortgesetzter Nichteinhaltung der gesetzlichen Verpflichtungen mehrmals gegen alle Geschäftsführer verhängt wird.« Aussage über die Verhältnismäßigkeit, keine Rechenregel; nicht modelliert.
* § 283, OGH **RS0113089** (`ECLI:AT:OGH0002:1999:RS0113089`, 6Ob307/99m u. a.; 2026-10-20): »Dass die in Österreich umgesetzten Richtlinien nicht gegen Primärrecht verstoßen, ist durch die Entscheidung des Europäischen Gerichtshof vom 4. 12. 1997, C-97/96 ("Daihatsu-Urteil") klargestellt. Gegen die Verfassungsgemäßheit der Umsetzung der Richtlinien bestehen keine Bedenken, und zwar weder im Hinblick auf § 1 DSG noch im Hinblick auf den Gleichheitsgrundsatz.« Aussage über Unionsrecht und Verfassung, nicht modelliert.
* § 283, OGH **RS0115894** (`ECLI:AT:OGH0002:2001:RS0115894`, 6Ob206/01i u. a.; 2026-10-20): »Auf die Frage eines (auch) strafrechtlichen (repressiven) Charakters der Zwangsstrafe braucht nicht eingegangen zu werden, wenn die Gesellschaft ihrer gesetzlichen Verpflichtung der Offenlegung, wenngleich erst nach der Entscheidung des Erstgerichts, ohnehin nachkam und somit ein über den Beugezweck hinausreichender Strafzweck gar nicht zum Tragen kommen konnte.« Aussage über die Begründung einer Entscheidung, nicht modelliert.
* § 283, OGH **RS0115833** (`ECLI:AT:OGH0002:2001:RS0115833`, 6Ob215/01p u. a.; 2026-10-20): »Die Ausmessung der Zwangsstrafe hängt grundsätzlich von den konkreten Umständen des Einzelfalles ab (so schon 6 Ob 306/00v).« Eine Ermessensaussage ohne Zahl, nicht modelliert; das Modell prüft nur den Rahmen (`imRahmen`).
* § 284, OLG **RW0000974** (`ECLI:AT:OLG0009:2020:RW0000974`, 30R116/20d; 2020-05-27): »Der Jahresabschluss muss von allen gesetzlichen Vertretern der Gesellschaft unterschrieben sein; die Einhaltung dieser Vorschrift ist mit Zwangsstrafen durchzusetzen.« Die Unterschriftspflicht ist im Modul `OffenlegungKleineMittelgrosse` (`unterschriftGenuegt`) modelliert.
* § 285, OLG **RW0001003** (`ECLI:AT:OLG0009:2021:RW0001003`, 30R104/21s; 2021-06-29): »Eine rechtskräftig verhängte und noch nicht gezahlte Zwangsstrafe kann bei Vorliegen der Voraussetzungen des § 285 Abs 3 UGB auch dann nachgelassen werden, wenn die Verstöße gegen die Offenlegungspflicht ausschließlich vor dem 19.7.2015 (dem Stichtag des § 906 Abs 37 UGB) begangen worden sind.« Im Modell `nachlassBefugt` (Verstoßdatum ohne Wirkung).
* § 285, OGH **RS0131019** (`ECLI:AT:OGH0002:2016:RS0131019`, 6Ob150/16a; 6Ob221/17v; 2017-11-21): »Bei beharrlicher und lang andauernder Verweigerung der Offenlegung kommt ein Nachlass von Zwangsstrafen nach § 285 Abs 3 UGB nicht in Betracht, da diesfalls nicht bloß ein geringes Verschulden vorliegt.« Im Modell `geringesVerschulden`.
* § 285, OGH **RS0131829** (`ECLI:AT:OGH0002:2017:RS0131829`, 6Ob175/17d; 6Ob221/17v; 6Ob200/17f; 2017-11-21): »Eine Mäßigung der Zwangsstrafe nach § 285 Abs 3 UGB kommt nur dann in Betracht, wenn – neben anderen Voraussetzungen – die „Einbringung“ für den Antragsteller mit besonderer Härte verbunden ist, womit dessen wirtschaftliche Leistungsfähigkeit angesprochen ist. Offenlegungspflichtige, die die Zwangsstrafe ohne besondere Schwierigkeiten bezahlen können, werden daher von § 285 Abs 3 Z 1 UGB nicht erfasst, auch wenn die übrigen Voraussetzungen des § 285 Abs 3 UGB erfüllt sind. Die Voraussetzungen dieser Gesetzesstelle müssen nämlich kumulativ vorliegen. Andere als finanzielle Gesichtspunkte spielen im Rahmen der nach § 285 Abs 3 Z 1 UGB vorzunehmenden Abwägung keine Rolle.« Im Modell `besondereHaerte` und `nachlassBefugt` (alle Voraussetzungen zugleich).
* § 285, OGH **RS0131911** (`ECLI:AT:OGH0002:2017:RS0131911`, 6Ob221/17v; 2017-11-21): »Die Regelung des § 285 Abs 3 UGB idF RÄG 2014 stellt eine lex specialis für die Nachsicht iSd § 9 GEG dar.« Das Verhältnis zu § 9 GEG ist nicht modelliert (das GEG ist nicht gelesen).
* § 285, OGH **RS0131265** (`ECLI:AT:OGH0002:2017:RS0131265`, 6Ob20/17k; 2017-02-27): »Trotz eines Schuldenregulierungsverfahrens eines vertretungsbefugten Organs kann dieses weiterhin durch Zwangsstrafverfügungen zur Vorlage des Jahresabschlusses der Gesellschaft verhalten werden.« Im Modell `zwangsstrafverfuegungZulaessig` (ein Schuldenregulierungsverfahren des Organs ist kein Eingabewert und ändert nichts).
* § 285, OGH **RS0039298** (`ECLI:AT:OGH0002:2001:RS0039298`, 6Ob25/01x u. a.; 2017-02-27): »Während des Konkurses ist nicht der bisherige Geschäftsführer einer GmbH, sondern der Masseverwalter buchführungspflichtig und bilanzierungspflichtig, und zwar auch für einen Zeitraum vor der Konkurseröffnung und unabhängig davon, ob der Betrieb fortgeführt wird. Daher sind gegen den Geschäftsführer keine Zwangsstrafen nach § 283 HGB zu verhängen.« Zu § 283 HGB (vor dem UGB); im Modell nicht eigens abgebildet (Verantwortlicher im Konkurs: `OffenlegungJahresabschluss.verantwortlicher`).
* § 285, OGH **RS0131163** (`ECLI:AT:OGH0002:2016:RS0131163`, 6Ob197/16p; 2016-11-29): »Zwangsstrafverfügungen nach § 283 UGB zu erlassen. Wird das Unternehmen nach Aufhebung des Insolvenzverfahrens fortgeführt, lebt jedoch die Offenlegungspflicht wieder auf, und zwar auch hinsichtlich Zeiträumen während des Insolvenzverfahrens. Dies gilt jedoch nicht, wenn das Insolvenzverfahren zur Abwicklung und letztendlich zur Löschung des Unternehmens führt.« Der Rechtssatz beginnt im RIS-Text ohne Subjekt; nicht modelliert (Wiederaufleben der Pflicht nach Aufhebung des Verfahrens).
* §§ 281c, 282: keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §281c“ und „UGB §282“ ist im RIS nichts verzeichnet).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen und Rechtssätze ohne belegten Widerspruch** (nicht als Spannung geführt):
* RS0127331 (Entscheidungen 2011 bis 2012 genannt) hält die gleichzeitige Verhängung mehrerer Zwangsstrafverfügungen für verschiedene zweimonatige Zeiträume für unbedenklich. § 283 Abs 4 Satz 3 verlangt zwischen den Tagen der Erlassung von Verfügungen nach Abs 4 für denselben Adressaten und Bilanzstichtag mindestens sechs Wochen. Ob der Rechtssatz auf die geltende Fassung mit Satz 3 übertragbar ist, ist nicht geprüft (die Entscheidungen sind nicht gelesen, ebenso nicht, ab wann Satz 3 gilt); das Modell folgt dem Wortlaut (`abstandGewahrt`).
* RS0127330 sagt, § 283 Abs 1 setze für eine zwingende Bestrafung lediglich das Verstreichen der Frist voraus; RS0123571 sagt, es reiche „bloße - auch leichte - Fahrlässigkeit“. Ob auch ohne jedes Verschulden bestraft werden kann, sagt keiner der beiden Rechtssätze. Das Modell lässt es `offen` (`verschuldenGenuegt`).
* § 283 Abs 4 Satz 1: „innerhalb von zwei Monaten nach Ablauf des letzten Tages der Offenlegungsfrist noch immer nicht erfolgt“; das Modell lässt die weitere Verfügung ab dem Tag nach dem Ende der Zweimonatsfrist zu (`weitereVerfuegungAb`, Klemmregel des § 902 ABGB für die Monate), nicht schon am letzten Tag der Frist.
* § 283 Abs 4 Satz 2: „wird gegen eine solche Zwangsstrafverfügung Einspruch erhoben“. Ob „solche“ nur die Verfügungen für „jeweils weitere zwei Monate“ (ab der zweiten weiteren) oder auch die erste weitere nach Satz 1 meint, sagt der Text nicht; das Modell lässt die erste weitere `offen` (`beschlussVeroeffentlichen`).
* § 283 Abs 5 Satz 2: „diese Beträge“ erhöhen sich bei großen Kapitalgesellschaften auf das Sechsfache. Ob das auch den Betrag der ersten Strafverfügung nach Abs 2 meint (Satz 1 nennt für mittelgroße ausdrücklich nur Abs 4, 1 und 3), sagt der Text nicht; das Modell lässt den Betrag der ersten Verfügung bei großen Gesellschaften `none` (offen, `faktor`).
* § 283 Abs 4 Satz 3: „mindestens sechs Wochen liegen“: Das Modell rechnet vom Tag der früheren Erlassung 42 Tage weiter (§ 902 ABGB); ein Abstand von genau 42 Tagen genügt (`abstandGewahrt`).
* § 284 Abs 3 Satz 3: „endet jedoch jedenfalls zehn Jahre nach Beendigung der Rechtsverletzung“. Wann die Rechtsverletzung beendet ist, sagt der Text nicht; ohne Beendigung greift die Zehnjahresgrenze noch nicht (`verjaehrungNochNichtEingetreten`, Eingabe `beendigung = none`).
* § 284 Abs 3 Satz 4: „Die Dauer des Gerichtsverfahrens wird in die Frist nicht eingerechnet.“ Das Modell nimmt die Dauer als Eingabe `verfahrensTage` (Tage des Gerichtsverfahrens in der laufenden Frist) und verlängert die Fünfjahresfrist um sie. „Die Frist“ steht im Satz nach der Zehnjahresgrenze des Satzes 3; ob die Nichteinrechnung auch diese Grenze verschiebt, sagt der Text nicht: Liegt der Tag zwischen der Zehnjahresgrenze und der um `verfahrensTage` verlängerten Grenze, ist das Ergebnis `offen`. Wann und wie die Dauer zu ermitteln ist (Beginn und Ende des Verfahrens, Verfahren gegen mehrere), ist nicht modelliert (Eingabe).

## Befunde

* **§ 281c (`aufforderung_beispiele`):** Die Aufforderung an die gesetzlichen Vertreter setzt eine Frist von vier Wochen (28 Tage) nach Zustellung; wer nach Fristablauf nicht vorschriftsgemäß übermittelt hat, wird im Zwangsstrafverfahren behandelt.
* **§ 282 (`unrichtige_inanspruchnahme_beispiele`, `bekanntmachung_beispiele`):** Unterlässt die Gesellschaft die verlangte Mitteilung fristgemäß, gelten die Größenerleichterungen als zu Unrecht in Anspruch genommen; die Bekanntmachung erfordert einen Antrag eines Berechtigten, dessen späterer Wegfall und dessen Rücknahme keine Wirkung haben.
* **§ 283 (`rahmen_beispiele`, `verfuegung_beispiele`, `faktor_beispiele`, `einspruch_beispiele`, `weitere_verfuegung_beispiele`):** Der Rahmen beträgt 700 bis 3 600 Euro, für Kleinstkapitalgesellschaften 350 bis 1 800 Euro; die erste Verfügung 700 beziehungsweise 350 Euro, nicht mehr bei Offenlegung bis zum Vortag der Erlassung; weitere Verfügungen im Zweimonatsrhythmus mit mindestens 42 Tagen Abstand; mittelgroße Gesellschaften das Dreifache, große das Sechsfache bei weiteren Verfügungen und im ordentlichen Verfahren.
* **§ 284 (`hoechstbetrag_beispiele`, `bestimmungen_wortlaut`, `bewehrt_z1_vollstaendig`, `verjaehrung_beispiele`, `verjaehrung_verfahrensdauer_beispiele`):** Höchstbetrag 7 000 Euro, bei kleinen 3 600 Euro, nach § 24 Abs 5 FBG bei mittelgroßen 20 000 und großen 50 000 Euro; die 20 + 2 + 1 Bestimmungen der Z 1 bis 3 sind wörtlich festgehalten (nicht aufgezählt heißt `none`, nicht „nicht bewehrt“); Verjährung fünf Jahre, mit Unterbrechung neu, jedenfalls zehn Jahre nach Beendigung der Rechtsverletzung; die Dauer des Gerichtsverfahrens wird nicht eingerechnet (Eingabe `verfahrensTage`, bei der Zehnjahresgrenze `offen`).
* **§ 285 (`stundung_beispiele`, `nachlass_beispiele`):** Die Voraussetzungen des Nachlasses müssen kumulativ vorliegen; leistungsfähige Zahlungspflichtige scheiden aus, ebenso Beharrliche.

**Annahmen:**
* Die Größenklasse (`Klasse`) ist die der Behandlung zugrunde gelegte; Kleinstkapitalgesellschaften werden im Rahmen der Größenfaktoren wie kleine behandelt (Faktor 1).
* Fristenden werden wie in `OffenlegungJahresabschluss` gerechnet (neun Monate vorwärts); freie Tage am Fristende werden nur dort berücksichtigt, wo `rechtzeitigBis` verwendet wird.
* Tage, an denen Einreichungen oder Verfügungen erfolgen, sind Kalendertage (`Datum`).

## Nicht modelliert

* @nicht-modelliert p281c/abs1: Zuständigkeitsregel (das Firmenbuchgericht, bei dem die Unterlagen einzureichen sind, überwacht die Übermittlung); das Gericht ist keine Eingabe des Modells, die Bestimmung hat keine Rechenregel.
* @nicht-modelliert p281c/abs2/satz1: Verweis: Das Zwangsstrafverfahren nach § 283 ist auch zur Erzwingung der Übermittlung nach § 281a zu führen; der Satz erweitert den Anwendungsbereich des § 283 um die Übermittlung, die Regeln stehen in § 283 (Modell dort).
* @nicht-modelliert p282/abs2/satz3: Anmerkung des RIS: Abs 2a aufgehoben durch Art 2 Z 58, BGBl I Nr 6/2026; der Text ist kein Gesetzestext mehr.
* @nicht-modelliert p283/abs2/satz4: Verweis auf die Zustellvorschriften für Klagen (Zustellgesetz und ZPO), die nicht gelesen sind; die Zustellung selbst ist eine Eingabe (Zustelldatum).
* @nicht-modelliert p283/abs2/satz7: Wiedereinsetzung in den vorigen Stand nach § 21 AußStrG; das AußStrG ist nicht gelesen, die Voraussetzungen stehen dort.
* @nicht-modelliert p283/abs3/satz4: Rechtsmittel nach §§ 45 ff AußStrG; das AußStrG ist nicht gelesen.
* @nicht-modelliert p283/abs5/satz3: Befugnis des Gerichts, den zuletzt vorgelegten Jahresabschluss für die Größenklasse heranzuziehen; die Größenklasse ist Eingabe des Modells (`klasse`), die Bestimmung hat keine eigene Rechenregel.
* @nicht-modelliert p285/abs1/satz2: Klarstellung, dass die Rechte von Gesellschaftern und Dritten, die Offenlegung einzufordern, unberührt bleiben; der Satz ändert nichts und enthält keine Rechenregel.
* Die Rechtssätze RS0120357 (Rekursverhandlung), RS0113285 und RS0113089 (Unions- und Verfassungsrecht), RS0115894 (Begründung bei nachträglicher Offenlegung), RS0115833 (Ausmessung im Einzelfall), RS0131911 (Verhältnis zu § 9 GEG), RS0131163 (Wiederaufleben der Offenlegungspflicht) und der Teil von RS0127331 über den Spruch; die übrigen 50 Rechtssätze zu § 283, die nicht abgefragt sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 281c bis 285 UGB, OGH RS0127070, RS0123571, RS0127330, RS0127684, RS0127331, RS0131019, RS0131829, RS0131265, OLG RW0001003 (Aufforderungsfrist, Prüfung und Fiktion der Größenklasse, Zwangsstrafen, Höchstbeträge, Verjährung, Stundung und Nachlass) | `aufforderung_beispiele`, `unrichtige_inanspruchnahme_beispiele`, `bekanntmachung_beispiele`, `rahmen_beispiele`, `verfuegung_beispiele`, `faktor_beispiele`, `einspruch_beispiele`, `weitere_verfuegung_beispiele`, `hoechstbetrag_beispiele`, `verjaehrung_beispiele`, `stundung_beispiele`, `nachlass_beispiele`

namespace AustrianLawLean.UGB.UeberwachungUebermittlungspflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)
open AustrianLawLean.UGB.RechnungslegungFristen (rechtzeitigBis)
open AustrianLawLean.UGB.OffenlegungJahresabschluss (einreichungRechtzeitig)

/-! ## § 281c: Überwachung der Übermittlungspflicht -/

/-- § 281c Abs 2 Satz 2: Entsprechen Unterlagen nicht den Vorschriften des § 281a Abs 2 und 3, sind die gesetzlichen Vertreter aufzufordern, die Unterlagen vorschriftsgemäß zu übermitteln; ohne Mangel besteht dazu kein Anlass.
    @key 10001702/p281c/abs2/satz2 -/
def aufzufordern (entsprichtVorschriften : Bool) : Bool := !entsprichtVorschriften

/-- Das Ende der Frist nach § 281c Abs 2 Satz 2: vier Wochen (28 Tage) nach Zustellung der Aufforderung. -/
def aufforderungsfristEnde (zustellung : Datum) : Datum := zustellung.plusTage 28

/-- Ob eine Übermittlung nach Zustellung der Aufforderung noch rechtzeitig ist (`rechtzeitigBis`: am Fristende `ja`; bei freiem Fristende bis zum nächsten Werktag `ja`, danach `nein`; `offen` nur am Karfreitag). -/
def nachAufforderungRechtzeitig (zustellung uebermittlung : Datum) : Wertung := rechtzeitigBis (aufforderungsfristEnde zustellung) uebermittlung

/-- § 281c Abs 2 Satz 3: Ist die Frist verstrichen, ohne dass die Unterlagen vorschriftsgemäß übermittelt wurden, hat das Firmenbuchgericht ein Zwangsstrafverfahren nach § 283 zu führen, bis die Unterlagen vorschriftsgemäß übermittelt sind.
    Das Ergebnis ist `nein`, wenn vorschriftsgemäß übermittelt wurde, sonst das Gegenteil der Rechtzeitigkeit zum betrachteten Tag.
    @key 10001702/p281c/abs2/satz3 -/
def zwangsstrafverfahrenNachAufforderung (zustellung heute : Datum) (vorschriftsgemaessUebermittelt : Bool) : Wertung :=
  if vorschriftsgemaessUebermittelt then .nein else Wertung.nicht (nachAufforderungRechtzeitig zustellung heute)

set_option maxRecDepth 20000 in
theorem aufforderung_beispiele :
    aufzufordern true = false ∧ aufzufordern false = true ∧ aufforderungsfristEnde ⟨2026, 5, 9⟩ = ⟨2026, 6, 6⟩ ∧ aufforderungsfristEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ ∧
    nachAufforderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧ nachAufforderungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    zwangsstrafverfahrenNachAufforderung ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false = .nein ∧ zwangsstrafverfahrenNachAufforderung ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false = .ja ∧
    zwangsstrafverfahrenNachAufforderung ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true = .nein := by decide

/-! ## § 282: Prüfungspflicht des Firmenbuchgerichts -/

/-- § 282 Abs 1: Das Gericht hat zu prüfen, ob die offenzulegenden Unterlagen vollzählig eingereicht und, soweit Veröffentlichungen vorgeschrieben sind, diese veranlasst worden sind. Das Ergebnis ist `ja`, wenn die Unterlagen vollzählig
    sind und eine vorgeschriebene Veröffentlichung veranlasst wurde, sonst `nein`.
    @key 10001702/p282/abs1 -/
def pruefungErgebnis (vollzaehligEingereicht veroeffentlichungVorgeschrieben veroeffentlichungVeranlasst : Bool) : Wertung :=
  Wertung.ofBool (vollzaehligEingereicht && (!veroeffentlichungVorgeschrieben || veroeffentlichungVeranlasst))

/-- § 282 Abs 2 Satz 1: Gibt die Prüfung Anlass zu der Annahme, dass von der Größe abhängige Vorschriften nicht hätten in Anspruch genommen werden dürfen, kann das Gericht von der Gesellschaft innerhalb einer angemessenen Frist die Mitteilung
    von Bilanzsumme, Umsatzerlösen und durchschnittlicher Arbeitnehmerzahl verlangen. Der Anlass ist eine Wertung; das Ergebnis ist die Befugnis.
    @key 10001702/p282/abs2/satz1 -/
def mitteilungVerlangbar (anlassZurAnnahme : Wertung) : Befugnis := befugnis anlassZurAnnahme

/-- § 282 Abs 2 Satz 2: Unterlässt die Gesellschaft die fristgemäße Mitteilung, gelten die Vorschriften als zu Unrecht in Anspruch genommen. Sonst richtet es sich danach, ob die tatsächliche Größenklasse (falls bekannt) größer ist als die beanspruchte
    (`Klasse.rang`); ist sie unbekannt, bleibt es `offen`.
    @key 10001702/p282/abs2/satz2 -/
def zuUnrechtInAnspruch (mitteilungVerlangt mitteilungFristgemaess : Bool) (beanspruchteKlasse : Klasse) (tatsaechlicheKlasse : Option Klasse) : Wertung :=
  if mitteilungVerlangt && !mitteilungFristgemaess then .ja
  else match tatsaechlicheKlasse with
    | none => .offen
    | some t => Wertung.ofBool (beanspruchteKlasse.rang < t.rang)

theorem unrichtige_inanspruchnahme_beispiele :
    pruefungErgebnis true false false = .ja ∧ pruefungErgebnis true true true = .ja ∧ pruefungErgebnis true true false = .nein ∧ pruefungErgebnis false false true = .nein ∧
    mitteilungVerlangbar .ja = .besteht ∧ mitteilungVerlangbar .nein = .ausgeschlossen ∧ mitteilungVerlangbar .offen = .offen ∧
    zuUnrechtInAnspruch true false .klein (some .klein) = .ja ∧ zuUnrechtInAnspruch true true .klein (some .klein) = .nein ∧ zuUnrechtInAnspruch true true .klein (some .mittel) = .ja ∧
    zuUnrechtInAnspruch false false .klein none = .offen ∧ zuUnrechtInAnspruch true true .klein none = .offen ∧ zuUnrechtInAnspruch false false .mittel (some .klein) = .nein ∧
    zuUnrechtInAnspruch false false .klein (some .gross) = .ja := by decide

/-- Wer eine Bekanntmachung unterbliebener Veröffentlichung beantragen kann (§ 282 Abs 3 Satz 1). -/
inductive Antragsteller where
  /-- ein Gesellschafter. -/
  | gesellschafter
  /-- ein Gläubiger. -/
  | glaeubiger
  /-- der Betriebsrat. -/
  | betriebsrat
  /-- der Zentralbetriebsrat. -/
  | zentralbetriebsrat
  /-- eine gesetzliche Interessenvertretung. -/
  | interessenvertretung
  /-- eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 282 Abs 3: Ist eine gebotene Veröffentlichung unterblieben, hat das Gericht diese Tatsache ohne Verbesserungsverfahren auf Kosten der Gesellschaft bekanntzumachen, wenn ein Gesellschafter, Gläubiger, Betriebsrat (Zentralbetriebsrat) oder
    eine gesetzliche Interessenvertretung es beantragt; die Antragsberechtigung ist glaubhaft zu machen (`glaubhaft`). Ein späterer Wegfall der Antragsberechtigung ist unschädlich und der Antrag kann nicht zurückgenommen werden:
    die beiden letzten Eingaben haben keine Wirkung (`bekanntmachung_ohne_wegfall_und_ruecknahme`).
    @key 10001702/p282/abs3 -/
def bekanntmachungPflicht (veroeffentlichungUnterblieben : Bool) (antragsteller : Antragsteller) (glaubhaft : Wertung) (_berechtigungSpaeterWeggefallen _antragZurueckgenommen : Bool) : Wertung :=
  if veroeffentlichungUnterblieben && antragsteller != Antragsteller.andere then glaubhaft else .nein

theorem bekanntmachung_ohne_wegfall_und_ruecknahme (u : Bool) (a : Antragsteller) (g : Wertung) (w₁ w₂ r₁ r₂ : Bool) :
    bekanntmachungPflicht u a g w₁ r₁ = bekanntmachungPflicht u a g w₂ r₂ := rfl

theorem bekanntmachung_beispiele :
    bekanntmachungPflicht true .gesellschafter .ja false false = .ja ∧ bekanntmachungPflicht true .glaeubiger .offen true true = .offen ∧ bekanntmachungPflicht true .betriebsrat .nein false false = .nein ∧
    bekanntmachungPflicht true .zentralbetriebsrat .ja false false = .ja ∧ bekanntmachungPflicht true .interessenvertretung .ja false false = .ja ∧
    bekanntmachungPflicht true .andere .ja false false = .nein ∧ bekanntmachungPflicht false .gesellschafter .ja false false = .nein := by decide

/-! ## § 283: Zwangsstrafen -/

/-- Ein Strafrahmen in Cent: von der Untergrenze bis zur Obergrenze, beide eingeschlossen. -/
structure Rahmen where
  untergrenze : Nat
  obergrenze : Nat
  deriving DecidableEq, Repr

/-- Ob ein Betrag im Rahmen liegt, beide Grenzen eingeschlossen. Nach RS0127684 darf auch das Rekursgericht innerhalb des Rahmens eine höhere Strafe als die bisherige verhängen. -/
def imRahmen (r : Rahmen) (betrag : Nat) : Bool := decide (r.untergrenze ≤ betrag) && decide (betrag ≤ r.obergrenze)

/-- § 283 Abs 1 Satz 1: Die gesetzlichen Vertreter sind zur zeitgerechten Befolgung des § 277 Abs 1 und 6 und des § 280 Abs 1 und 2 durch Zwangsstrafen von 700 bis 3 600 Euro, bei Kleinstkapitalgesellschaften von 350 bis 1 800 Euro anzuhalten (in Cent).
    @key 10001702/p283/abs1/satz1 -/
def grundrahmen (klasse : Klasse) : Rahmen :=
  if klasse == Klasse.kleinst then ⟨35000, 180000⟩ else ⟨70000, 360000⟩

/-- § 283 Abs 1 Satz 2: Die Zwangsstrafe ist nach Ablauf der Offenlegungsfrist zu verhängen: Die Frist ist abgelaufen, wenn eine Einreichung am betrachteten Tag nicht mehr rechtzeitig wäre (`einreichungRechtzeitig`, neun Monate nach dem Stichtag, in der Pandemie länger). Am oder vor dem Bilanzstichtag läuft die Frist noch nicht ab: `nein`.
    @key 10001702/p283/abs1/satz2 -/
def fristAbgelaufen (stichtag heute : Datum) : Wertung :=
  if Datum.le heute stichtag then .nein else Wertung.nicht (einreichungRechtzeitig stichtag heute)

/-- Die Behandlung als Kleinstkapitalgesellschaft nach § 283 Abs 1 Satz 4 und 5: Eine Gesellschaft ist es, wenn die gesetzlichen Vertreter sie zuletzt plausibel so eingestuft haben und keine Hinweise auf ein Überschreiten der Schwellenwerte vorliegen; sonst nur über
    rechtzeitigen Einwand der Partei, wobei § 282 Abs 2 gilt (`zuUnrechtInAnspruch`, hier als `zuUnrechtNachPruefung`): die Behandlung gilt dann, wenn die Inanspruchnahme nicht zu Unrecht erfolgt ist.
    @key 10001702/p283/abs1/satz4, 10001702/p283/abs1/satz5 -/
def alsKleinstBehandelt (plausibelEingestuft hinweiseAufUeberschreitung einwandRechtzeitig : Bool) (zuUnrechtNachPruefung : Wertung) : Wertung :=
  if plausibelEingestuft && !hinweiseAufUeberschreitung then .ja
  else if einwandRechtzeitig then Wertung.nicht zuUnrechtNachPruefung
  else .nein

/-- Der Zweimonatsrhythmus: Die weitere Verfügung nach Abs 4 ist frühestens am Tag nach dem Ende von `2 * n` Monaten nach dem letzten Tag der Offenlegungsfrist zulässig (`n` ab 1; Klemmregel § 902 ABGB). -/
def weitereVerfuegungAb (fristEnde : Datum) (n : Nat) : Datum := (fristEnde.plusMonate (2 * n)).folgetag

/-- § 283 Abs 1 Satz 3 und Abs 4 Satz 1 und 2: Die Zwangsstrafe ist wiederholt zu verhängen, soweit die Pflichten nach je weiteren zwei Monaten noch nicht erfüllt sind; die `n`-te weitere Strafverfügung (ab 1) ist ab dem Tag nach Ablauf von `2 * n` Monaten
    nach dem letzten Tag der Offenlegungsfrist zulässig, wenn die Offenlegung noch nicht erfolgt ist.
    @key 10001702/p283/abs1/satz3, 10001702/p283/abs4/satz1 -/
def weitereVerfuegungErlassbar (fristEnde heute : Datum) (n : Nat) (offenlegungErfolgt : Bool) : Bool :=
  decide (1 ≤ n) && !offenlegungErfolgt && (weitereVerfuegungAb fristEnde n).le heute

/-- § 283 Abs 4 Satz 3: Zwischen den Tagen der Erlassung zweier Verfügungen nach Abs 4 für denselben Adressaten und denselben Bilanzstichtag müssen mindestens sechs Wochen liegen: Die spätere darf frühestens 42 Tage nach der früheren erlassen werden.
    @key 10001702/p283/abs4/satz3 -/
def abstandGewahrt (frueher spaeter : Datum) : Bool := (frueher.plusTage 42).le spaeter

/-- § 283 Abs 4 Satz 2: Wird gegen eine solche Verfügung für „jeweils weitere zwei Monate“ Einspruch erhoben, ist der Beschluss über die verhängte Zwangsstrafe zu veröffentlichen. Ab der zweiten weiteren Verfügung `ja`; bei der ersten weiteren
    (Satz 1) sagt der Text nicht, ob sie „solche“ ist (`offen`); ohne Einspruch `nein`.
    @key 10001702/p283/abs4/satz2 -/
def beschlussVeroeffentlichen (n : Nat) (einspruchErhoben : Bool) : Wertung :=
  if einspruchErhoben then (if 2 ≤ n then .ja else .offen) else .nein

/-- Die Verfahrensstufe, für die die Größenfaktoren des Abs 5 gelten. -/
inductive Verfahrensstufe where
  /-- die erste Zwangsstrafverfügung nach Abs 2. -/
  | erstverfuegung
  /-- die weiteren Zwangsstrafverfügungen nach Abs 4. -/
  | weitereVerfuegung
  /-- die im ordentlichen Verfahren angedrohten oder verhängten Zwangsstrafen (Abs 1 und 3). -/
  | ordentlich
  deriving DecidableEq, Repr

/-- § 283 Abs 5: Der Faktor für die weiteren Verfügungen nach Abs 4 und das ordentliche Verfahren (Abs 1 und 3): 1 für kleine und Kleinstkapitalgesellschaften, 3 für mittelgroße, 6 für große. Er ist nie offen. -/
def faktorAbAbs4 (klasse : Klasse) : Nat :=
  if klasse == Klasse.mittel then 3 else if klasse == Klasse.gross then 6 else 1

/-- § 283 Abs 5: Bei einem Organ einer mittelgroßen Kapitalgesellschaft erhöhen sich die Strafen der Verfügung nach Abs 4 und die in Abs 1 und 3 angedrohten Strafen im ordentlichen Verfahren auf das Dreifache (Satz 1); wird das Verfahren gegen ein Organ einer
    großen Kapitalgesellschaft geführt, erhöhen sich „diese Beträge“ auf das Sechsfache (Satz 2). Der Faktor ist `none` für die erste Verfügung nach Abs 2 bei großen Gesellschaften (der Text sagt nicht, ob „diese Beträge“ auch sie meint).
    @key 10001702/p283/abs5/satz1, 10001702/p283/abs5/satz2 -/
def faktor (klasse : Klasse) : Verfahrensstufe → Option Nat
  | .erstverfuegung => if klasse == Klasse.gross then none else some 1
  | _ => some (faktorAbAbs4 klasse)

/-- § 283 Abs 2 Satz 1 und Abs 4 Satz 1: Der Betrag der Strafverfügung in Cent: 700 Euro, bei Kleinstkapitalgesellschaften 350 Euro, mal dem Faktor. -/
def verfuegungsbetrag (klasse : Klasse) (stufe : Verfahrensstufe) : Option Nat := (faktor klasse stufe).map (· * (grundrahmen klasse).untergrenze)

/-- Der Rahmen im ordentlichen Verfahren (Abs 1 und 3, mit Faktor nach Abs 5). -/
def ordentlichRahmen (klasse : Klasse) : Rahmen :=
  ⟨faktorAbAbs4 klasse * (grundrahmen klasse).untergrenze, faktorAbAbs4 klasse * (grundrahmen klasse).obergrenze⟩

/-- Im ordentlichen Verfahren ist der Faktor nie offen (`none` gibt es nur für die erste Verfügung bei großen Gesellschaften). -/
theorem faktor_ordentlich (k : Klasse) : faktor k .ordentlich = some (faktorAbAbs4 k) := rfl

/-- § 283 Abs 3 Satz 2 und 3: Über die Verhängung ist im ordentlichen Verfahren mit Beschluss zu entscheiden; die Zwangsstrafe kann ohne vorherige Androhung im Rahmen verhängt werden (3 600 Euro, bei Kleinstkapitalgesellschaften 1 800 Euro, mit Faktor).
    Eine vorausgegangene Androhung hat keine Wirkung auf die Zulässigkeit (`ordentlich_ohne_androhung`).
    @key 10001702/p283/abs3/satz2, 10001702/p283/abs3/satz3 -/
def ordentlichZulaessig (klasse : Klasse) (betrag : Nat) (_androhungVorausgegangen : Bool) : Bool :=
  imRahmen (ordentlichRahmen klasse) betrag

theorem ordentlich_ohne_androhung (k : Klasse) (b : Nat) (a₁ a₂ : Bool) : ordentlichZulaessig k b a₁ = ordentlichZulaessig k b a₂ := rfl

/-- § 283 Abs 2 Satz 1: Die erste Strafverfügung ist zu erlassen, wenn die Offenlegung nicht bis zum letzten Tag der Frist erfolgt ist (die Erlassung nach dem Fristende) und, sofern sie nicht bis zum Tag vor der Erlassung bei Gericht eingelangt ist: Die Einreichung am Tag der Erlassung
    selbst verhindert die Verfügung nicht; die Einreichung am Vortag verhindert sie.
    @key 10001702/p283/abs2/satz1 -/
def erstverfuegungErlassbar (fristEnde erlassung : Datum) (offenlegungEingelangt : Option Datum) : Bool :=
  fristEnde.lt erlassung &&
    (match offenlegungEingelangt with
      | none => true
      | some d => fristEnde.lt d && erlassung.vortag.lt d)

/-- Ein Hindernis, das die fristgerechte Offenlegung verhindert hat (§ 283 Abs 2 Satz 2). -/
inductive Hindernis where
  /-- eine Betriebsprüfung (RS0127070). -/
  | betriebspruefung
  /-- ein anderes Ereignis; die Eingabe sagt, ob es unvorhergesehen oder unabwendbar war. -/
  | anderes (unvorhergesehenOderUnabwendbar : Wertung)
  deriving Repr

/-- Ob das Hindernis ein „unvorhergesehenes oder unabwendbares Ereignis“ ist: eine Betriebsprüfung nie (RS0127070), sonst die Wertung der Eingabe. -/
def ereignisZaehlt : Hindernis → Wertung
  | .betriebspruefung => .nein
  | .anderes w => w

/-- § 283 Abs 2 Satz 2: Von der Verhängung der Strafverfügung kann abgesehen werden, wenn das Organ offenkundig durch ein unvorhergesehenes oder unabwendbares Ereignis an der fristgerechten Offenlegung gehindert war.
    @key 10001702/p283/abs2/satz2 -/
def absehenBefugt (offenkundigGehindert : Bool) (hindernis : Hindernis) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool offenkundigGehindert) (ereignisZaehlt hindernis))

/-- § 283 Abs 2 Satz 3: Soweit noch keine Offenlegung erfolgt ist, kann mit der Verhängung bis zum Ablauf von vier Wochen (28 Tage) nach Wegfall des Hindernisses zugewartet werden; am letzten Tag ist es noch zulässig.
    @key 10001702/p283/abs2/satz3 -/
def zuwartenZulaessig (wegfallDesHindernisses heute : Datum) : Bool := heute.le (wegfallDesHindernisses.plusTage 28)

/-- § 283 Abs 2 Satz 5: Der Einspruch ist binnen 14 Tagen nach Zustellung der Verfügung zu erheben (`rechtzeitigBis`). Ohne rechtzeitigen Einspruch erwächst die Verfügung in Rechtskraft (`rechtskraeftig`).
    @key 10001702/p283/abs2/satz5 -/
def einspruchRechtzeitig (zustellung einspruch : Datum) : Wertung := rechtzeitigBis (zustellung.plusTage 14) einspruch

/-- Ohne rechtzeitigen Einspruch erwächst die Zwangsstrafverfügung in Rechtskraft (§ 283 Abs 2 Satz 5, „andernfalls“). -/
def rechtskraeftig (einspruchRechtzeitig : Wertung) : Wertung := Wertung.nicht einspruchRechtzeitig

/-- § 283 Abs 2 Satz 6 und 8: Im Einspruch sind die Gründe für die Nichtbefolgung anzuführen; ist der Einspruch verspätet oder fehlt ihm jegliche Begründung, ist er mit Beschluss zurückzuweisen (nach RS0127330 liegt es am Einspruchswerber, die Hindernisse darzutun).
    @key 10001702/p283/abs2/satz6, 10001702/p283/abs2/satz8 -/
def einspruchZurueckweisen (einspruchRechtzeitig : Wertung) (begruendet : Bool) : Wertung :=
  Wertung.oder (Wertung.nicht einspruchRechtzeitig) (Wertung.ofBool !begruendet)

/-- § 283 Abs 3 Satz 1: Mit der rechtzeitigen Erhebung des begründeten Einspruchs tritt die Zwangsstrafverfügung außer Kraft.
    @key 10001702/p283/abs3/satz1 -/
def verfuegungAusserKraft (einspruchRechtzeitig : Wertung) (begruendet : Bool) : Wertung := Wertung.und einspruchRechtzeitig (Wertung.ofBool begruendet)

/-- Das Verschulden, das für eine Zwangsstrafe nötig ist (RS0123571 und RS0127330). -/
inductive Verschulden where
  /-- kein Verschulden. -/
  | keines
  /-- leichte Fahrlässigkeit. -/
  | leichteFahrlaessigkeit
  /-- grobe Fahrlässigkeit. -/
  | groeberesVerschulden
  deriving DecidableEq, Repr

/-- RS0123571: Für die Verhängung von Zwangsstrafen reicht bloße, auch leichte Fahrlässigkeit aus. Ohne jedes Verschulden sagt der Rechtssatz nichts, RS0127330 spricht nur vom Verstreichen der Frist (`offen`). -/
def verschuldenGenuegt : Verschulden → Wertung
  | .keines => .offen
  | _ => .ja

/-- § 283 Abs 6: Die Zwangsstrafen sind auch dann zu vollstrecken, wenn die Bestraften ihrer Pflicht nachkommen oder deren Erfüllung unmöglich geworden ist; beides ändert die Vollstreckung nicht (`vollstreckung_unabhaengig`).
    @key 10001702/p283/abs6 -/
def vollstrecken (verhaengt : Bool) (_pflichtNachgekommen _erfuellungUnmoeglich : Bool) : Bool := verhaengt

theorem vollstreckung_unabhaengig (v a₁ a₂ b₁ b₂ : Bool) : vollstrecken v a₁ b₁ = vollstrecken v a₂ b₂ := rfl

/-- Gegen wen sich Zwangsstrafen richten (§ 283 Abs 7). -/
inductive Adressat where
  /-- die gesetzlichen Vertreter (Organe). -/
  | vertreter
  /-- die Gesellschaft. -/
  | gesellschaft
  deriving DecidableEq, Repr

/-- § 283 Abs 7: Die den gesetzlichen Vertretern auferlegten Pflichten (§ 277 Abs 1 und 6, § 280 Abs 1 und 2) treffen auch die Gesellschaft; kommt sie ihnen durch ihre Organe nicht nach, ist gleichzeitig mit der Verhängung gegen die Vertreter auch gegen die Gesellschaft vorzugehen.
    @key 10001702/p283/abs7/satz1, 10001702/p283/abs7/satz2 -/
def zwangsstrafAdressaten (pflichtNichtErfuellt : Bool) : List Adressat := if pflichtNichtErfuellt then [.vertreter, .gesellschaft] else []

set_option maxRecDepth 20000 in
theorem rahmen_beispiele :
    grundrahmen .klein = ⟨70000, 360000⟩ ∧ grundrahmen .kleinst = ⟨35000, 180000⟩ ∧ grundrahmen .mittel = ⟨70000, 360000⟩ ∧ grundrahmen .gross = ⟨70000, 360000⟩ ∧
    imRahmen ⟨70000, 360000⟩ 69999 = false ∧ imRahmen ⟨70000, 360000⟩ 70000 = true ∧ imRahmen ⟨70000, 360000⟩ 360000 = true ∧ imRahmen ⟨70000, 360000⟩ 360001 = false ∧
    fristAbgelaufen ⟨2025, 9, 30⟩ ⟨2026, 7, 1⟩ = .ja ∧ fristAbgelaufen ⟨2025, 9, 30⟩ ⟨2026, 6, 30⟩ = .nein ∧
    fristAbgelaufen ⟨2025, 9, 30⟩ ⟨2025, 9, 30⟩ = .nein ∧ fristAbgelaufen ⟨2025, 9, 30⟩ ⟨2025, 1, 1⟩ = .nein ∧
    alsKleinstBehandelt true false false .offen = .ja ∧ alsKleinstBehandelt true true false .nein = .nein ∧ alsKleinstBehandelt true true true .nein = .ja ∧
    alsKleinstBehandelt false false true .ja = .nein ∧ alsKleinstBehandelt false false true .offen = .offen ∧ alsKleinstBehandelt false false false .nein = .nein ∧
    ereignisZaehlt .betriebspruefung = .nein ∧ ereignisZaehlt (.anderes .ja) = .ja ∧ ereignisZaehlt (.anderes .offen) = .offen ∧
    absehenBefugt true .betriebspruefung = .ausgeschlossen ∧ absehenBefugt true (.anderes .ja) = .besteht ∧ absehenBefugt false (.anderes .ja) = .ausgeschlossen ∧ absehenBefugt true (.anderes .offen) = .offen ∧
    verschuldenGenuegt .keines = .offen ∧ verschuldenGenuegt .leichteFahrlaessigkeit = .ja ∧ verschuldenGenuegt .groeberesVerschulden = .ja ∧
    vollstrecken true false true = true ∧ vollstrecken false true false = false ∧
    zwangsstrafAdressaten true = [.vertreter, .gesellschaft] ∧ zwangsstrafAdressaten false = [] := by decide

set_option maxRecDepth 20000 in
theorem verfuegung_beispiele :
    erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ none = true ∧ erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ none = false ∧
    erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 10⟩ (some ⟨2026, 7, 9⟩) = false ∧ erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 10⟩ (some ⟨2026, 7, 10⟩) = true ∧
    erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 10⟩ (some ⟨2026, 7, 11⟩) = true ∧ erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 10⟩ (some ⟨2026, 6, 30⟩) = false ∧
    erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 7, 1⟩) = true ∧ erstverfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 7, 10⟩ (some ⟨2026, 7, 1⟩) = false ∧
    zuwartenZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = true ∧ zuwartenZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = false ∧ zuwartenZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    verfuegungsbetrag .klein .erstverfuegung = some 70000 ∧ verfuegungsbetrag .kleinst .erstverfuegung = some 35000 ∧ verfuegungsbetrag .mittel .erstverfuegung = some 70000 ∧
    verfuegungsbetrag .gross .erstverfuegung = none ∧ verfuegungsbetrag .klein .weitereVerfuegung = some 70000 ∧ verfuegungsbetrag .kleinst .weitereVerfuegung = some 35000 ∧
    verfuegungsbetrag .mittel .weitereVerfuegung = some 210000 ∧ verfuegungsbetrag .gross .weitereVerfuegung = some 420000 := by decide

theorem faktor_beispiele :
    faktor .klein .ordentlich = some 1 ∧ faktor .mittel .ordentlich = some 3 ∧ faktor .gross .ordentlich = some 6 ∧ faktor .kleinst .ordentlich = some 1 ∧
    faktor .mittel .weitereVerfuegung = some 3 ∧ faktor .gross .weitereVerfuegung = some 6 ∧ faktor .klein .weitereVerfuegung = some 1 ∧
    faktor .klein .erstverfuegung = some 1 ∧ faktor .mittel .erstverfuegung = some 1 ∧ faktor .gross .erstverfuegung = none ∧
    ordentlichRahmen .klein = ⟨70000, 360000⟩ ∧ ordentlichRahmen .kleinst = ⟨35000, 180000⟩ ∧ ordentlichRahmen .mittel = ⟨210000, 1080000⟩ ∧ ordentlichRahmen .gross = ⟨420000, 2160000⟩ ∧
    ordentlichZulaessig .mittel 1080000 false = true ∧ ordentlichZulaessig .mittel 1080001 true = false ∧ ordentlichZulaessig .mittel 209999 false = false ∧
    ordentlichZulaessig .kleinst 180000 false = true ∧ ordentlichZulaessig .kleinst 180001 false = false ∧ ordentlichZulaessig .gross 2160000 false = true := by decide

set_option maxRecDepth 20000 in
theorem einspruch_beispiele :
    einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    rechtskraeftig .ja = .nein ∧ rechtskraeftig .nein = .ja ∧ rechtskraeftig .offen = .offen ∧
    einspruchZurueckweisen .ja true = .nein ∧ einspruchZurueckweisen .ja false = .ja ∧ einspruchZurueckweisen .nein true = .ja ∧ einspruchZurueckweisen .nein false = .ja ∧
    einspruchZurueckweisen .offen true = .offen ∧
    verfuegungAusserKraft .ja true = .ja ∧ verfuegungAusserKraft .ja false = .nein ∧ verfuegungAusserKraft .nein true = .nein ∧ verfuegungAusserKraft .offen true = .offen := by decide

set_option maxRecDepth 20000 in
theorem weitere_verfuegung_beispiele :
    weitereVerfuegungAb ⟨2026, 6, 30⟩ 1 = ⟨2026, 8, 31⟩ ∧ weitereVerfuegungAb ⟨2026, 6, 30⟩ 2 = ⟨2026, 10, 31⟩ ∧
    weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 8, 30⟩ 1 false = false ∧ weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 8, 31⟩ 1 false = true ∧
    weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 8, 31⟩ 1 true = false ∧ weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 8, 31⟩ 0 false = false ∧
    weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 10, 30⟩ 2 false = false ∧ weitereVerfuegungErlassbar ⟨2026, 6, 30⟩ ⟨2026, 10, 31⟩ 2 false = true ∧
    abstandGewahrt ⟨2026, 8, 31⟩ ⟨2026, 10, 12⟩ = true ∧ abstandGewahrt ⟨2026, 8, 31⟩ ⟨2026, 10, 11⟩ = false ∧ abstandGewahrt ⟨2026, 8, 31⟩ ⟨2026, 10, 13⟩ = true ∧
    beschlussVeroeffentlichen 2 true = .ja ∧ beschlussVeroeffentlichen 1 true = .offen ∧ beschlussVeroeffentlichen 3 true = .ja ∧ beschlussVeroeffentlichen 2 false = .nein ∧
    beschlussVeroeffentlichen 0 true = .offen := by decide

/-! ## § 284: Zwangsstrafen wegen sonstiger Verstöße -/

/-- Die Personen, die nach § 284 Abs 1 Z 1 bis 3 zur Befolgung angehalten werden. -/
inductive Pflichtiger where
  /-- Z 1: die gesetzlichen Vertreter der Gesellschaft und die Gesellschaft selbst. -/
  | vertreterUndGesellschaft
  /-- Z 2: die Aufsichtsratsmitglieder. -/
  | aufsichtsrat
  /-- Z 3: bei einer inländischen Zweigniederlassung einer ausländischen Kapitalgesellschaft die im Inland vertretungsbefugten Personen. -/
  | zweigniederlassung
  deriving DecidableEq, Repr

/-- § 284 Abs 1 Z 1 bis 3: Die Bestimmungen, zu deren Befolgung die Personen angehalten werden, in der Schreibweise des Gesetzes. -/
def bestimmungen : Pflichtiger → List String
  | .vertreterUndGesellschaft =>
      [ "§ 222 Abs 1", "§ 243b", "§ 243c Abs 2 Z 2a", "§ 244 Abs 1", "§ 244 Abs 2", "§ 244 Abs 3", "§ 247 Abs 3", "§ 249 Abs 3", "§ 265 Abs 2", "§ 267a",
        "§ 270 Abs 1 sechster Satz in Verbindung mit dem siebenten Satz", "§ 270 Abs 4 dritter Satz", "§ 272 Abs 1", "§ 272 Abs 2", "§ 272 Abs 3", "§ 277 Abs 4", "§ 280 Abs 3",
        "§ 281 Abs 1", "§ 281 Abs 2", "§ 281 Abs 3" ]
  | .aufsichtsrat => [ "§ 270 Abs 1 zweiter Satz", "§ 270 Abs 1 sechster Satz" ]
  | .zweigniederlassung => [ "§ 280a" ]

/-- § 284 Abs 1 Z 1 bis 3, Wort für Wort: Z 1 nennt 20 Bestimmungen („§ 244 Abs. 1 bis 3“, „§ 272 Abs. 1 bis 3“ und „§ 281 Abs. 1 bis 3“ je dreifach, „§ 270 Abs. 1 sechster Satz in Verbindung mit dem siebenten Satz und Abs. 4 dritter Satz“ zweifach), Z 2 zwei, Z 3 eine (RIS, geltende Fassung vom 16. Dezember 2026). -/
theorem bestimmungen_wortlaut :
    bestimmungen .vertreterUndGesellschaft =
      [ "§ 222 Abs 1", "§ 243b", "§ 243c Abs 2 Z 2a", "§ 244 Abs 1", "§ 244 Abs 2", "§ 244 Abs 3", "§ 247 Abs 3", "§ 249 Abs 3", "§ 265 Abs 2", "§ 267a",
        "§ 270 Abs 1 sechster Satz in Verbindung mit dem siebenten Satz", "§ 270 Abs 4 dritter Satz", "§ 272 Abs 1", "§ 272 Abs 2", "§ 272 Abs 3", "§ 277 Abs 4", "§ 280 Abs 3",
        "§ 281 Abs 1", "§ 281 Abs 2", "§ 281 Abs 3" ] ∧
    (bestimmungen .vertreterUndGesellschaft).length = 20 ∧
    bestimmungen .aufsichtsrat = [ "§ 270 Abs 1 zweiter Satz", "§ 270 Abs 1 sechster Satz" ] ∧
    bestimmungen .zweigniederlassung = [ "§ 280a" ] := by decide

/-- § 284 Abs 1 Satz 1 und Z 1 bis 3: Ob eine Bestimmung für den Pflichtigen mit Zwangsstrafen durchzusetzen ist: `some true`, wenn sie aufgezählt ist. Sonst sagt § 284 nichts (`none`): ob sie anderswo bewehrt ist
    (etwa § 277 Abs 1 und 6 und § 280 Abs 1 und 2 durch § 283), sagt § 284 nicht, `none` heißt also nicht „nicht bewehrt“.
    @key 10001702/p284/abs1/z1, 10001702/p284/abs1/z2, 10001702/p284/abs1/z3 -/
def bewehrt (p : Pflichtiger) (bestimmung : String) : Option Bool :=
  if (bestimmungen p).contains bestimmung then some true else none

/-- Jede der 20 Bestimmungen der Z 1 ist bewehrt (`some true`); mit Z 2 und Z 3 stehen die einzelnen Einträge im Satz `bestimmungen_wortlaut`. -/
theorem bewehrt_z1_vollstaendig :
    bewehrt .vertreterUndGesellschaft "§ 249 Abs 3" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 281 Abs 2" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 281 Abs 4" = none ∧
    bewehrt .vertreterUndGesellschaft "§ 244 Abs 3" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 270 Abs 4 dritter Satz" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 265 Abs 2" = some true := by decide

/-- § 284 Abs 1 Satz 1 und Abs 2: Der Höchstbetrag der Zwangsstrafe in Cent: 7 000 Euro, bei einer kleinen Kapitalgesellschaft 3 600 Euro; im Fall des § 24 Abs 5 FBG bei einer mittelgroßen Kapitalgesellschaft 20 000 Euro und bei einer großen 50 000 Euro.
    Kleinstkapitalgesellschaften zählen als klein (§ 221 Abs 1a).
    @key 10001702/p284/abs1/satz1, 10001702/p284/abs2 -/
def hoechstbetrag (klasse : Klasse) (nachFBGAbs5 : Bool) : Nat :=
  if nachFBGAbs5 && klasse == Klasse.mittel then 2000000
  else if nachFBGAbs5 && klasse == Klasse.gross then 5000000
  else if klasse == Klasse.kleinst || klasse == Klasse.klein then 360000
  else 700000

/-- § 284 Abs 2a: Abweichend von Abs 2 ist bei Zwangsstrafen zur Befolgung des § 243c Abs 2 Z 2a der § 24 Abs 4 FBG nicht anzuwenden; sonst gilt Abs 2 (Anwendung des § 24 Abs 2 bis 5 FBG).
    @key 10001702/p284/abs2a -/
def fbgAbs4Anwendbar (zwangsstrafeZu243cAbs2Z2a : Bool) : Bool := !zwangsstrafeZu243cAbs2Z2a

/-- Wer von der Unterbrechung der Verjährung betroffen ist (§ 284 Abs 3 Satz 2). -/
inductive Wer where
  /-- der mutmaßliche Verletzer. -/
  | verletzer
  /-- die Gesellschaft. -/
  | gesellschaft
  deriving DecidableEq, Repr

/-- § 284 Abs 3 Satz 2: Die Verjährung wird durch die Einleitung eines Strafverfahrens gegen den mutmaßlichen Verletzer unterbrochen; die Wirkung erstreckt sich auch auf die Gesellschaft. Ein Verfahren gegen die Gesellschaft hat die Wirkung für die Gesellschaft; für den Verletzer
    sagt der Text nichts (`none`).
    @key 10001702/p284/abs3/satz2 -/
def unterbrochen (eingeleitetGegen betroffen : Wer) : Option Bool :=
  match eingeleitetGegen, betroffen with
  | .verletzer, _ => some true
  | .gesellschaft, .gesellschaft => some true
  | .gesellschaft, .verletzer => none

/-- § 284 Abs 3 Satz 1 und 3: Die Strafbarkeit verjährt fünf Jahre nach dem Zeitpunkt, zu dem die Einreichung spätestens hätte vorgenommen werden müssen (`fristEnde`); mit jeder Unterbrechung beginnt die Frist neu zu laufen (ab dem Tag der letzten Unterbrechung); sie endet jedoch jedenfalls zehn Jahre
    nach Beendigung der Rechtsverletzung. Ohne Beendigung greift die Zehnjahresgrenze nicht. Der letzte Tag der Fünf- und der Zehnjahresfrist zählt noch (§ 902 ABGB, `Datum.plusJahre`).
    Die Dauer des Gerichtsverfahrens wird in die Frist nicht eingerechnet (Satz 4): `verfahrensTage` (Tage des Gerichtsverfahrens in der laufenden Frist, Eingabe) verlängern die Fünfjahresfrist.
    Ob das auch für die Zehnjahresgrenze gilt, sagt der Text nicht; liegt `heute` zwischen der Zehnjahresgrenze und der um `verfahrensTage` verlängerten, ist das Ergebnis `offen`.
    `ja` heißt: noch nicht verjährt; `nein` heißt: verjährt; ohne Verfahren (`verfahrensTage = 0`) ist das Ergebnis stets `ja` oder `nein`.
    @key 10001702/p284/abs3/satz1, 10001702/p284/abs3/satz3, 10001702/p284/abs3/satz4 -/
def verjaehrungNochNichtEingetreten (fristEnde heute : Datum) (letzteUnterbrechung beendigung : Option Datum) (verfahrensTage : Nat) : Wertung :=
  let fuenfJahre := Wertung.ofBool (heute.le (((letzteUnterbrechung.getD fristEnde).plusJahre 5).plusTage verfahrensTage))
  let zehnJahre :=
    match beendigung with
    | none => Wertung.ja
    | some b =>
      if heute.le (b.plusJahre 10) then Wertung.ja
      else if heute.le ((b.plusJahre 10).plusTage verfahrensTage) then Wertung.offen
      else Wertung.nein
  Wertung.und fuenfJahre zehnJahre

/-- § 284 Abs 4 Satz 1: Den bestraften Personen sind auch angefallene Verfahrenskosten, die vorläufig aus Amtsgeldern getragen wurden, zur Zahlung aufzutragen. Ohne Bestrafung oder ohne angefallene Kosten sagt der Satz nichts (`none`).
    @key 10001702/p284/abs4/satz1 -/
def kostenAuftrag (bestraft kostenAngefallen : Bool) : Option Bool := if bestraft && kostenAngefallen then some true else none

/-- § 284 Abs 4 Satz 2: Gesellschaften mit Sitz im Inland haften für die über ihre Vertreter nach Abs 1 verhängten Geldstrafen und allfällige Verfahrenskosten zur ungeteilten Hand; für Gesellschaften mit Sitz im Ausland sagt der Text nichts (`none`).
    @key 10001702/p284/abs4/satz1, 10001702/p284/abs4/satz2 -/
def haftungGesellschaft (sitzImInland : Bool) : Option Bool := if sitzImInland then some true else none

theorem hoechstbetrag_beispiele :
    bewehrt .vertreterUndGesellschaft "§ 222 Abs 1" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 280 Abs 3" = some true ∧ bewehrt .vertreterUndGesellschaft "§ 281 Abs 3" = some true ∧
    bewehrt .vertreterUndGesellschaft "§ 277 Abs 1" = none ∧ bewehrt .vertreterUndGesellschaft "§ 280a" = none ∧ bewehrt .aufsichtsrat "§ 270 Abs 1 zweiter Satz" = some true ∧ bewehrt .aufsichtsrat "§ 270 Abs 1 sechster Satz" = some true ∧
    bewehrt .aufsichtsrat "§ 270 Abs 1 dritter Satz" = none ∧ bewehrt .zweigniederlassung "§ 280a" = some true ∧ bewehrt .zweigniederlassung "§ 280" = none ∧
    hoechstbetrag .kleinst false = 360000 ∧ hoechstbetrag .klein false = 360000 ∧ hoechstbetrag .mittel false = 700000 ∧ hoechstbetrag .gross false = 700000 ∧
    hoechstbetrag .klein true = 360000 ∧ hoechstbetrag .mittel true = 2000000 ∧ hoechstbetrag .gross true = 5000000 ∧ hoechstbetrag .kleinst true = 360000 ∧
    fbgAbs4Anwendbar true = false ∧ fbgAbs4Anwendbar false = true ∧ kostenAuftrag true true = some true ∧ kostenAuftrag true false = none ∧ kostenAuftrag false true = none ∧
    haftungGesellschaft true = some true ∧ haftungGesellschaft false = none := by decide

theorem verjaehrung_beispiele :
    unterbrochen .verletzer .verletzer = some true ∧ unterbrochen .verletzer .gesellschaft = some true ∧ unterbrochen .gesellschaft .gesellschaft = some true ∧
    unterbrochen .gesellschaft .verletzer = none ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 6, 30⟩ none none 0 = .ja ∧ verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 7, 1⟩ none none 0 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2032, 6, 30⟩ (some ⟨2027, 6, 30⟩) none 0 = .ja ∧ verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2032, 7, 1⟩ (some ⟨2027, 6, 30⟩) none 0 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 6, 30⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 0 = .ja ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 7, 1⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 0 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2033, 1, 1⟩ (some ⟨2031, 1, 1⟩) (some ⟨2026, 6, 30⟩) 0 = .ja := by decide +kernel

/-- § 284 Abs 3 Satz 4: Die Dauer des Gerichtsverfahrens (hier 100 Tage) wird in die Fünfjahresfrist nicht eingerechnet; sie läuft entsprechend länger. Ohne die Eingabe meldete das Modell „verjährt“. Die Zehnjahresgrenze bleibt offen, wo der Text schweigt. -/
theorem verjaehrung_verfahrensdauer_beispiele :
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 10, 8⟩ none none 100 = .ja ∧ verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 10, 9⟩ none none 100 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 7, 1⟩ none none 100 = .ja ∧ verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2031, 7, 1⟩ none none 0 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 7, 1⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 10 = .offen ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 7, 10⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 10 = .offen ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 7, 11⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 10 = .nein ∧
    verjaehrungNochNichtEingetreten ⟨2026, 6, 30⟩ ⟨2036, 6, 30⟩ (some ⟨2034, 1, 1⟩) (some ⟨2026, 6, 30⟩) 10 = .ja := by decide +kernel

/-! ## § 285: Ausnahmen, Stundung und Nachlass -/

/-- § 285 Abs 1 Satz 1: Während der Dauer eines Insolvenzverfahrens mit Ausnahme eines Sanierungsverfahrens mit Eigenverwaltung sind keine Zwangsstrafverfügungen nach § 283 zu erlassen. Ein Schuldenregulierungsverfahren des Organs ändert daran nichts (RS0131265).
    @key 10001702/p285/abs1/satz1 -/
def zwangsstrafverfuegungZulaessig (insolvenzverfahrenLaeuft sanierungsverfahrenMitEigenverwaltung : Bool) : Bool :=
  !insolvenzverfahrenLaeuft || sanierungsverfahrenMitEigenverwaltung

/-- § 285 Abs 2 Satz 1: Auf Antrag des Adressaten kann das Firmenbuchgericht die Entrichtung hinausschieben (Stundung, auch über sechs Monate) oder in Raten bewilligen, wenn die sofortige oder die sofortige volle Entrichtung mit besonderer Härte verbunden wäre und die Einbringlichkeit
    durch den Aufschub nicht gefährdet wird.
    @key 10001702/p285/abs2/satz1 -/
def stundungBefugt (antrag : Bool) (besondereHaerte einbringlichkeitNichtGefaehrdet : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool antrag) (Wertung.und besondereHaerte einbringlichkeitNichtGefaehrdet))

/-- § 285 Abs 2 Satz 2: Die Entrichtung in Raten darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Zahlungspflichtige mit mindestens zwei Raten in Verzug ist.
    @key 10001702/p285/abs2/satz2 -/
def ratenVerfallen (ratenInVerzug : Nat) : Bool := 2 ≤ ratenInVerzug

/-- RS0131829: Die „besondere Härte“ der Einbringung (§ 285 Abs 3 Z 1) betrifft die wirtschaftliche Leistungsfähigkeit. Wer die Zwangsstrafe ohne besondere Schwierigkeiten bezahlen kann, scheidet aus (`nein`); andere als finanzielle Gesichtspunkte spielen keine Rolle (`_andereGesichtspunkte` ohne Wirkung,
    `besondereHaerte_ohne_andere_gesichtspunkte`); sonst entscheidet die finanzielle Härte.
    @key 10001702/p285/abs3/z1 -/
def besondereHaerte (zahltOhneBesondereSchwierigkeiten : Bool) (finanzielleHaerte : Wertung) (_andereGesichtspunkte : Wertung) : Wertung :=
  if zahltOhneBesondereSchwierigkeiten then .nein else finanzielleHaerte

theorem besondereHaerte_ohne_andere_gesichtspunkte (z : Bool) (h a₁ a₂ : Wertung) : besondereHaerte z h a₁ = besondereHaerte z h a₂ := rfl

/-- § 285 Abs 3 Z 2: Alle Offenlegungspflichten sind inzwischen erfüllt oder ihre Erfüllung ist für den Antragsteller nicht mehr möglich.
    @key 10001702/p285/abs3/z2 -/
def pflichtenErledigt (alleErfuellt erfuellungNichtMehrMoeglich : Bool) : Bool := alleErfuellt || erfuellungNichtMehrMoeglich

/-- § 285 Abs 3 Z 3 und RS0131019: Dem Antragsteller oder seinen Organen ist nur ein geringes Verschulden zur Last zu legen. Bei beharrlicher und lang andauernder Verweigerung der Offenlegung liegt nicht bloß ein geringes Verschulden vor (`nein`); sonst gilt die Wertung.
    @key 10001702/p285/abs3/z3 -/
def geringesVerschulden (beharrlichUndLangeVerweigert : Bool) (geringNachWertung : Wertung) : Wertung :=
  if beharrlichUndLangeVerweigert then .nein else geringNachWertung

/-- § 285 Abs 3 Satz 1 und Z 4: Auf Antrag des Adressaten kann das Firmenbuchgericht bis zur vollständigen Entrichtung eine Zwangsstrafe ganz oder teilweise nachlassen, wenn alle vier Voraussetzungen zugleich vorliegen (RS0131829: kumulativ); die Einbringung darf nicht
    nötig sein, um den Adressaten oder andere Unternehmen zur künftigen zeitgerechten Offenlegung anzuhalten (Z 4). Nach der vollständigen Entrichtung ist kein Nachlass mehr möglich. Das Datum der Verstöße ist ohne Wirkung (RW0001003, `nachlass_ohne_verstossdatum`).
    @key 10001702/p285/abs3/satz1, 10001702/p285/abs3/z4 -/
def nachlassBefugt (antrag vollstaendigEntrichtet : Bool) (haerte erledigt geringesVerschuldenW einbringungNichtNoetig : Wertung) (_verstoesseVorStichtag19Juli2015 : Bool) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool (antrag && !vollstaendigEntrichtet)) (Wertung.und haerte (Wertung.und erledigt (Wertung.und geringesVerschuldenW einbringungNichtNoetig))))

theorem nachlass_ohne_verstossdatum (a v : Bool) (h e g n : Wertung) (d₁ d₂ : Bool) : nachlassBefugt a v h e g n d₁ = nachlassBefugt a v h e g n d₂ := rfl

theorem stundung_beispiele :
    zwangsstrafverfuegungZulaessig false false = true ∧ zwangsstrafverfuegungZulaessig true false = false ∧ zwangsstrafverfuegungZulaessig true true = true ∧ zwangsstrafverfuegungZulaessig false true = true ∧
    stundungBefugt true .ja .ja = .besteht ∧ stundungBefugt false .ja .ja = .ausgeschlossen ∧ stundungBefugt true .nein .ja = .ausgeschlossen ∧ stundungBefugt true .ja .nein = .ausgeschlossen ∧
    stundungBefugt true .ja .offen = .offen ∧ stundungBefugt true .offen .nein = .ausgeschlossen ∧
    ratenVerfallen 1 = false ∧ ratenVerfallen 2 = true ∧ ratenVerfallen 3 = true ∧ ratenVerfallen 0 = false := by decide

theorem nachlass_beispiele :
    besondereHaerte true .ja .ja = .nein ∧ besondereHaerte false .ja .nein = .ja ∧ besondereHaerte false .nein .ja = .nein ∧ besondereHaerte false .offen .ja = .offen ∧
    pflichtenErledigt true false = true ∧ pflichtenErledigt false true = true ∧ pflichtenErledigt false false = false ∧ pflichtenErledigt true true = true ∧
    geringesVerschulden true .ja = .nein ∧ geringesVerschulden false .ja = .ja ∧ geringesVerschulden false .nein = .nein ∧ geringesVerschulden false .offen = .offen ∧
    nachlassBefugt true false .ja .ja .ja .ja false = .besteht ∧ nachlassBefugt true false .ja .ja .ja .ja true = .besteht ∧ nachlassBefugt false false .ja .ja .ja .ja false = .ausgeschlossen ∧
    nachlassBefugt true true .ja .ja .ja .ja false = .ausgeschlossen ∧ nachlassBefugt true false .nein .ja .ja .ja false = .ausgeschlossen ∧ nachlassBefugt true false .ja .nein .ja .ja false = .ausgeschlossen ∧
    nachlassBefugt true false .ja .ja .nein .ja false = .ausgeschlossen ∧ nachlassBefugt true false .ja .ja .ja .nein false = .ausgeschlossen ∧ nachlassBefugt true false .ja .ja .ja .offen false = .offen ∧
    nachlassBefugt true false .nein .offen .ja .ja false = .ausgeschlossen := by decide

end AustrianLawLean.UGB.UeberwachungUebermittlungspflicht
