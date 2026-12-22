import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7

/-!
# Beginn des Vollzugs, Befugnisse des Exekutionsgerichts, Ruhen und Fortsetzung (§§ 16, 17, 18 EO)

Das Modul erfasst den Vollzug einer bewilligten Exekution von Amts wegen, soweit die EO nichts anderes bestimmt (§ 16 Abs 1), die Organe des Vollzugs, von denen Vollstreckungsorgane und Verwalter im Auftrag und unter Leitung des Gerichts handeln (Abs 2), den Beginn des Vollzugs mit dem Auftrag zur ersten Exekutionshandlung oder, wenn ein anderes Gericht vollzieht, mit dem Einlangen des Ersuchens (Abs 3); die Zuständigkeit des Exekutionsgerichts für die Streitigkeiten während und aus Anlass des Verfahrens und für die Durchsetzung von Mitwirkungspflichten (§ 17); die Fortsetzung einer Exekution ohne angeführte Vermögensobjekte von Amts wegen, das Ruhen, die Fortsetzung auf Antrag nach sechs Monaten oder bei glaubhaft gemachtem Vermögen und die Fortsetzung zugunsten aller betreibenden Gläubiger nur bei schon begründetem Pfandrecht (§ 18). Das Ersuchen um den Vollzug rechnet `Zustaendigkeit5b.ersuchen6a`, die offene Verschiebung des Fristendes `Bewilligung7.rahmen7` und `Bewilligung7.fristAbgelaufen7`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 16 (`NOR40233530`), § 17 (`NOR40233531`), § 18 (`NOR40233532`).

Zitate:
* **§ 16 EO:**
  * § 16 Abs 1: „Der Vollzug einer bewilligten Exekution erfolgt, sofern in diesem Gesetz nichts anderes bestimmt ist, vom amtswegen.“
  * § 16 Abs 2: „Der Vollzug der Exekution wird entweder unmittelbar durch die Zivilgerichte oder durch Vollstreckungsorgane oder durch einen Verwalter bewirkt; welche dabei im Auftrage und unter Leitung des Gerichtes handeln.“
  * § 16 Abs 3: „Der Vollzug der Exekution ist als begonnen anzusehen, sobald der Auftrag zur Vornahme der ersten Exekutionshandlung erteilt worden ist; wenn aber der Vollzug der bewilligten Exekution nicht dem Gericht obliegt, das die Exekution bewilligt hat, sobald das Ersuchen um den Exekutionsvollzug beim Vollzugsgericht eingelangt ist.“
* **§ 17 EO:**
  * § 17 Abs 1: „Dem Exekutionsgericht steht die Verhandlung und Entscheidung über alle während eines Exekutionsverfahrens und aus Anlass desselben sich ergebenden Streitigkeiten zu, sofern nicht in diesem Gesetz ein anderes Gericht dazu für zuständig erklärt wird.“
  * § 17 Abs 2: „Über die Durchsetzung einer in diesem Gesetz dem Verpflichteten oder dritten Personen auferlegten Mitwirkungspflicht hat das Exekutionsgericht im Exekutionsverfahren zu entscheiden.“
* **§ 18 EO:**
  * § 18 Abs 1: „Wird die Exekution zur Hereinbringung einer Geldforderung bewilligt, ohne dass Vermögensobjekte angeführt werden, so ist die Exekution so lange von Amts wegen fortzusetzen, bis die Forderung hereingebracht ist oder das Exekutionsverfahren eingestellt wird.“
  * § 18 Abs 2 Satz 1: „Das Exekutionsverfahren ruht, wenn“
  * § 18 Abs 2 Z 1: „keine Vermögensobjekte ermittelt oder vorgefunden wurden oder“
  * § 18 Abs 2 Z 2: „alle gepfändeten Vermögensobjekte verwertet wurden und der Erlös verteilt wurde.“
  * § 18 Abs 3 Satz 1: „Ein ruhendes Exekutionsverfahren ist auf Antrag des Gläubigers, soweit das Gesetz nichts anderes vorsieht, nach Ablauf von sechs Monaten fortzusetzen.“
  * § 18 Abs 3 Satz 2: „Das Verfahren ist vor Ablauf dieser Frist fortzusetzen, wenn glaubhaft gemacht wird, dass beim Verpflichteten zwischenzeitig pfändbare Vermögenswerte vorhanden sind.“
  * § 18 Abs 4 Satz 1: „Ein ruhendes Exekutionsverfahren ist nur dann auf Antrag eines Gläubigers zugunsten aller betreibender Gläubiger fortzusetzen, wenn bereits ein Pfandrecht begründet worden ist.“
  * § 18 Abs 4 Satz 2: „Der Beschluss über die Fortsetzung ist den betreibenden Gläubigern, deren Verfahren fortgesetzt werden, und dem Verpflichteten zuzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 16 (18 Treffer), § 17 (27 Treffer), § 18 (23 Treffer); je Paragraph sind nur die ersten zehn Treffer gelesen, die übrigen (8, 17 und 13) nicht gelesen. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 16, OGH **RS0000595** (`ECLI:AT:OGH0002:1977:RS0000595`, 3Ob118/77; 3Ob182/82; 4Ob394/85; 3Ob41/86; 3Ob102/90; 3Ob64/90 (3Ob65/90; 3Ob66/90; 3Ob67/90); 4Ob74/91; 3Ob46/92; 4Ob1045/92; 4Ob1002/93; 3Ob37/93; 3Ob93/94; 3Ob43/95; 3Ob93/95 (3Ob1094/95; 3Ob1095/95); 3Ob2392/96b; 3Ob164/98h; 3Ob243/02k; 3Ob177/03f; 3Ob97/04t; 3Ob109/04g; 3Ob162/05b; 3Ob79/05x; 3Ob166/05s (3Ob167/05p); 3Ob159/06p; 3Ob273/06b; 9Ob35/08z; 3Ob280/08k; 3Ob26/10k; 3Ob149/10y; 3Ob8/11i; 3Ob82/11x; 3Ob123/11a; 4Ob130/11p; 3Ob220/11s; 3Ob242/11a; 3Ob7/12v; 3Ob11/12g; 3Ob65/12y; 3Ob133/12y; 3Ob68/13s; 3Ob256/15s; 3Ob3/17p; 3Ob135/19b; 4Ob5/20v; 3Ob42/26m; 2026-05-12): »Nur ein Verhalten des Verpflichteten, welches eindeutig gegen das im Exekutionstitel ausgesprochene Unterlassungsgebot verstößt, rechtfertigt Exekutionsschritte gemäß § 355 EO.« Einordnung: Unterlassungsexekution (§ 355 EO), nicht der Vollzug nach § 16; nicht modelliert.
* § 16, OGH **RS0000006** (`ECLI:AT:OGH0002:1960:RS0000006`, 3Ob60/65; 3Ob210/10v; 3Ob85/16w; 3Ob215/16p; 3Ob180/21y; 3Ob210/23p; 3Ob208/25x; 2026-01-27): »Die Anordnungen der Exekutionsordnung, soweit sie eine bestimmte Exekutionsart vorschreiben, sind zwingendes Recht, unterliegen nicht der Parteiverfügung und müssen daher in jeder Instanz von Amts wegen beachtet werden.« Einordnung: Allgemeiner Grundsatz über die Exekutionsart; nicht modelliert.
* § 16, OGH **RS0000614** (`ECLI:AT:OGH0002:1966:RS0000614`, 3Ob74/66; 3Ob21/77; 3Ob80/77; 3Ob130/77; 3Ob76/79; 3Ob14/80; 3Ob147/79; 3Ob147/80; 3Ob136/81; 3Ob178/82; 3Ob70/89 (3Ob71/89); 3Ob68/89 (3Ob69/89); 3Ob22/91 (3Ob1032/91); 3Ob65/93; 3Ob59/94 (3Ob60/94-3Ob80/94); 3Ob215/02t (3Ob321/02f); 3Ob162/03z (3Ob163/03x); 3Ob125/11w; 3Ob41/15y; 3Ob223/16i; 3Ob191/16h; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 3Ob197/20x; 2020-12-10): »Anders als im Antrag auf Exekutionsbewilligung müssen im Vollzugsantrag nach § 355 EO konkrete Behauptungen über die angeblichen Zuwiderhandlungen des Verpflichteten aufgestellt werden. Das Exekutionsgericht hat dann zu prüfen, ob die behaupteten Zuwiderhandlungen unter die in der Exekutionsbewilligung angeführten Verbote fallen.« Einordnung: Vollzugsantrag bei der Unterlassungsexekution, eine andere Bestimmung im Sinn des § 16 Abs 1 (Vollzug auf Antrag statt von Amts wegen); im Modell nur als Wertung ‚andere Bestimmung‘ in `vonAmtsWegen16`.
* § 16, LG Eisenstadt **RES0000147** (`ECLI:AT:LG00309:2008:RES0000147`, 13R114/07y; 2008-01-04; Gericht zweiter Instanz): »1. Der Begriff „Vollzug von Exekutionshandlungen" nach TP 7 Abs 2 RATG entspricht dem Begriff des „Vollzugs der Exekution" nach § 16 EO. 2. Bei einer Befundaufnahme zur Schätzung im Rahmen der Zwangsversteigerung ohne Beteiligung des Gerichtsvollziehers handelt es sich nicht um einen „Vollzug von Exekutionshandlungen" nach TP 7 Abs 2 RATG. 3. Bei der Befundaufnahme zur Schätzung eines Einfamilienhauses ist in der Regel nicht mit Schwierigkeiten rechtlicher Art zu rechnen, sodass für eine Intervention grundsätzlich nicht die höheren Kosten nach TP 7 Abs 1 letzter Satz RATG zustehen. 4. Für den Schätztermin ist eine Substitution durch einen ansässigen Rechtsanwalt grundsätzlich sachgerecht.« Einordnung: Rechtsanwaltstarif; nicht modelliert.
* § 16, OGH **RS0009013** (`ECLI:AT:OGH0002:1993:RS0009013`, 3Ob1/93; 1993-05-12): »Die Vollstreckung, d.i. die zwangsweise Durchsetzung von individuell festgesetzten Verpflichtungen, verwaltungsbehördlicher Bescheide durch das Gericht ist immer nach den gerichtlichen Verfahrensvorschriften zu vollziehen. Die Vollstreckung individueller Akte ist eine eigenständige Aufgabe der Vollziehung, die von der Kompetenz zur Sachentscheidung verschieden ist. Das Exekutionsverfahren setzt zwar eine Sachentscheidung voraus, ist aber nicht Fortsetzung des der Sachentscheidung vorangegangenen Verfahrens.« Einordnung: Vollstreckung von Bescheiden; nicht modelliert.
* § 16, OGH **RS0002001** (`ECLI:AT:OGH0002:1992:RS0002001`, 3Ob99/92; 1992-09-16): »Nicht nur die Exekutionsbewilligung, sondern auch die Einleitung des Vollzuges, also etwa die Pfändung und Verwahrung beweglicher Sachen bei der Exekution zur Sicherstellung ist vom Nachweis der Bewirkung oder Sicherstellung der Zug um Zug zu erbringenden Gegenleistung grundsätzlich unabhängig, weil die Rechte des Verpflichteten durch die Möglichkeit der Exekutionsaufschiebung gewahrt sind und der betreibende Gläubiger, der zur Gegenleistung bereit ist, nicht durch verspäteten Vollzug, also etwa die Erlangung eines späteren Pfandranges, geschädigt werden darf.« Einordnung: Zug um Zug bei der Exekution zur Sicherstellung (§ 8 EO); nicht modelliert.
* § 16, OGH **RS0000599** (`ECLI:AT:OGH0002:1976:RS0000599`, 3Ob74/76; 3Ob143/84 (3Ob144/84-3Ob165/84); 3Ob131/88; 3Ob149/89 (3Ob150/89); 1990-02-28): »Ein neuerlicher Fahrnisexekutionsantrag, dem ein rechtskräftige Exekutionsbewilligungsbeschluss entgegensteht, kann nur dann als Antrag auf neuerlichen Vollzug der Vorexekution behandelt werden, wenn im neuerlichen Exekutionsantrag ausdrücklich auf die Vorexekution Bezug genommen und zum Ausdruck gebracht wird, dass das neuerliche Begehren nur zum Zweck der Fortsetzung (neuerlichen Vollzug) gestellt wird.« Einordnung: Gerechnet als Rechtsprechung in `neuerlicherVollzug16` (notwendige Bedingung).
* § 16, OGH **RS0000606** (`ECLI:AT:OGH0002:1973:RS0000606`, 3Ob15/73; 3Ob148/83; 1983-10-12): »In allen Fällen, in denen eine Frist zum Erlag der Sicherheit gesetzt wurde, kann von einer aufgeschobenen Exekution iS des § 44 Abs 4 EO erst nach Erlag der Sicherheit gesprochen werden. Bei nicht rechtzeitigem Erlag der Sicherheit hat das Exekutionsgericht die Fortsetzung des Exekutionsverfahrens nach § 16 Abs 2 EO von Amts wegen zu verfügen.« Einordnung: Nennt § 16 Abs 2 einer früheren Gliederung; die Fortsetzung von Amts wegen steht heute in Abs 1. Gerechnet als Rechtsprechung in `fortsetzungOhneSicherheit16` (Analogie zum geltenden Abs 1).
* § 16, OGH **RS0000577** (`ECLI:AT:OGH0002:1976:RS0000577`, 3Ob132/76; 1976-10-29): »Bei Exekutionen, die bei verschiedenen Gerichten zur Hereinbringung derselben vollstreckbaren Forderung gegen denselben Verpflichteten durch Anwendung gleicher oder verschiedenartiger Exekutionsmittel geführt werden, ist es nicht Aufgabe der mit den Exekutionen befaßten Gerichte, gegenseitig Kontakte vor Entscheidungen aufzunehmen. In Fällen, in denen eine solche Bedachtnahme auf die beim anderen Gericht anhängige Exekution geboten ist, ist es vielmehr Sache des Verpflichteten, geeignete Anträge zu stellen.« Einordnung: Abstimmung mehrerer Gerichte; nicht modelliert (zur Verbindung siehe `EO.Verbindung23`).
* § 16, OGH **RS0000602** (`ECLI:AT:OGH0002:1975:RS0000602`, 3Ob163/75; 1975-09-16): »Der in die Exekutionsbewilligung rechtswidrig aufgenommene Zusatz "Vollzug auf Anmeldung" ist für den Vollzug nicht bindend.« Einordnung: Bestätigt § 16 Abs 1 (Vollzug von Amts wegen ohne Anmeldung); Quelle zu `vonAmtsWegen16`, kein eigener Rechtsprechungssatz.
* § 17, OGH **RS0087044** (`ECLI:AT:OGH0002:1995:RS0087044`, 3Ob186/94; 3Ob50/19b; 2019-05-23): »Die zulässige Veräußerung eines gepfändeten Geschäftsanteiles einer Gesellschaft mit beschränkter Haftung belastet auch den gutgläubigen Erwerber; ihm gegenüber bleiben wirksam ausgesprochene Verbote aufrecht, sodaß er - ohne als Verpflichteter in das Exekutionsverfahren einbezogen zu werden - auch ohne Klage nach § 17 Abs 2 EO den exekutiven Zugriff auf den Anteil zu dulden hat. Ihm stehen - etwa wegen eines anderen Zeitablaufes - nur die Möglichkeiten nach § 37 EO offen.« Einordnung: Nennt eine Klage nach § 17 Abs 2 einer früheren Fassung; der geltende Abs 2 regelt die Durchsetzung von Mitwirkungspflichten im Exekutionsverfahren. Nicht modelliert.
* § 17, OGH **RS0000622** (`ECLI:AT:OGH0002:1975:RS0000622`, 3Ob14/75; 3Ob126/79; 5Ob790/80; 3Ob16/12t; 2012-06-14): »Wurde bei der Exekutionsbewilligung ein bestimmter Sachverhalt bereits in einer bestimmten Richtung geprüft und darnach die Entscheidung über die Art des anzuwendenden Exekutionsmittels getroffen, so bindet diese Entscheidund im Falle ihrer Rechtskraft bei gleichbleibendem Sachverhalt für das weitere Verfahren sowohl das Gericht als auch die Parteien.« Einordnung: Bindung an die Bewilligung; im Modell enthalten in der Wertung ‚Übersehen oder Unkenntnis‘ von `vollzugVerweigern17` (Folgerung).
* § 17, OGH **RS0000638** (`ECLI:AT:OGH0002:1976:RS0000638`, 3Ob17/76; 3Ob114/98f; 1998-05-06): »1.) Zur Entscheidung über einen im Sicherungsexekutionsverfahren gestellten Antrag auf Zwangsverwaltung eines gepfändeten Vermögensrechtes ist iVm § 51 EO nur das Exekutionsgericht (§§ 9 17 EO). 2.) Wird ein Antrag auf Bewilligung der Zwangsverwaltung zugleich mit dem Antrag auf Bewilligung der Pfändung eines Vermögensrechtes beim Titel- (als Bewilligungs-)Gericht gestellt, so hat letzteres die Entscheidung über den Antrag auf Bewilligung der Zwangsverwaltung nach ständiger Spruchpraxis dem Exekutionsgericht "vorzubehalten". 3.) Einer formellen Überweisung iS des § 44 Abs 1 JN bedarf es selbst dann nicht, wenn der betreibende Gläubiger ausdrücklich eine Entscheidung des Titelsgerichtes begehren sollte.« Einordnung: Anwendung des § 17 Abs 1 (Entscheidung beim Exekutionsgericht); Quelle zu `streitigkeit17`, die Zwangsverwaltung ist nicht modelliert.
* § 17, OGH **RS0109000** (`ECLI:AT:OGH0002:1997:RS0109000`, 7Ob300/97m; 1997-11-11): »Der Umstand, daß das Urteil im Feststellungsprozeß über das Nichtbestehen eines in einem Notariatsakt verbrieften vollstreckbaren Anspruches zur Einstellung eines allenfalls geführten Exekutionsverfahren führen kann, macht die Feststellungsklage noch nicht zu einer exekutionsrechtlichen Klage.« Einordnung: Abgrenzung der exekutionsrechtlichen Klagen; im Modell nur die Wertung ‚aus Anlass des Exekutionsverfahrens‘ in `streitigkeit17`.
* § 17, OGH **RS0000620** (`ECLI:AT:OGH0002:1974:RS0000620`, 3Ob1/74; 3Ob19/90; 3Ob15/94; 1994-11-09): »Die Bezeichnung des Exekutionsgerichtes iS des § 63 Z 5 EO stellt keinen förmlichen Beschluß über die Zuständigkeit dar, dessen Rechtskraft - für sämtliche Exekutionshandlungen - in jeder Lage des Verfahrens zu beachten wäre. Das derart als Exekutionsgericht bezeichnete Gericht ist vielmehr als (zum Vollzug) "angerufenes" Gericht im Sinne des § 44 JN anzusehen.« Einordnung: Bezeichnung des Exekutionsgerichts im Antrag (§ 63 EO); nicht modelliert.
* § 17, OGH **RS0000017** (`ECLI:AT:OGH0002:1992:RS0000017`, 3Ob40/92; 1992-04-29): »Vermag die in einem Aufhebungsbeschluss des Rekursgerichtes geäußerte Rechtsansicht das Erstgericht nur in seiner Eigenschaft als Vollzugsgericht, nicht aber auch als Bewilligungsgericht zu binden und schließt sich das Erstgericht in seiner erstmaligen Eigenschaft als Bewilligungsgericht der Ansicht des Rekursgerichts an, dann geschieht dies nicht auf Grund einer bestehenden Bindung an eine von der zweiten Instanz vorgenommenen rechtlichen Beurteilung, weshalb ein Revisionsrekurs gegen den diesbezüglich bestätigenden Beschluss der zweiten Instanz unzulässig ist.« Einordnung: Revisionsrekurs; nicht modelliert.
* § 17, OGH **RS0000624** (`ECLI:AT:OGH0002:1934:RS0000624`, 2Ob74/34; 3Ob14/67; 3Ob13/68; 3Ob36/69; 3Ob1/74; 3Ob14/75; 3Ob2/84; 1984-02-22): »Das Exekutionsgericht darf die Voraussetzungen und die Gesetzmäßigkeit der Exekutionsbewilligung nicht prüfen, außer es kommt eine Exekution in Frage, die der Exekutionsordnung überhaupt fremd oder durch sie geradezu verboten ist; es darf den Vollzug der Exekution nur dann verweigern, wenn die Unrichtigkeit des Bewilligungsbeschlusses in einem Übersehen oder einer Unkenntnis des Bewilligungsrichters ihren Grund hatte.« Einordnung: Über den Wortlaut des § 17 hinaus; gerechnet in `pruefungDerBewilligung17` und `vollzugVerweigern17`.
* § 17, OGH **RS0000016** (`ECLI:AT:OGH0002:1984:RS0000016`, 3Ob2/84; 1984-02-22): »Das Exekutionsgericht darf den Vollzug ablehnen, wenn das bewilligende Gericht eine Exekution bewilligt hat, deren Durchführung tatsächliche oder rechtliche Hindernisse entgegenstehen (SZ 3/41, SZ 8/131) und es zur Annahme berechtigt ist, daß die Unrichtigkeit des Bewilligungsbeschlusses in einem Übersehen oder einer Unkenntnis des Bewilligungsgerichtes ihren Grund hatte, nicht, wenn der Bewilligungbeschluß eindeutig die Anzeichen der Rechtsanschauung des Titelgerichtes trägt, daß das nach Ansicht des Exekutionsgerichtes der Exekutionsführung entgegenstehende rechtliche Hindernis in Wahrheit nicht besteht (hier: Bewilligung einer zwangsweisen Pfandrechtsbegründung ohne Bezeichnung einer ziffernmäßig bestimmten Geldsumme).« Einordnung: Gerechnet in `vollzugVerweigern17` (Befugnis bei Hindernis und Übersehen).
* § 17, OGH **RS0000138** (`ECLI:AT:OGH0002:1965:RS0000138`, 3Ob134/65; 3Ob6/73; 3Ob261/75; 3Ob113/81; 1981-11-11): »Für das Begehren der betreibenden Gläubigerin auf Androhung einer Geldstrafe nach § 355 Abs 1 EO, auf Ermächtigung einer Ersatzvornahme und Bestimmung der Kosten derselben gemäß § 356 Abs 1 EO und auf Bestimmung einer Sicherheit für den durch ferneres Zuwiderhandeln entstehenden Schaden nach § 355 Abs 2 EO ist nicht das Bewilligungs-(Titel-)gericht, als welches das Erstgericht einschreitet, sondern das Exekutionsgericht zuständig.« Einordnung: Anwendung des § 17 Abs 1 auf Anträge im Lauf der Exekution nach §§ 355 und 356; Quelle zu `streitigkeit17`.
* § 17, OGH **RS0000637** (`ECLI:AT:OGH0002:1979:RS0000637`, 3Ob149/79; 1979-11-07): »Der Grundsatz, daß mehrere Ansprüche, die in tatsächlichem oder rechtlichem Zusammenhang stehen, stets verbunden werden können, kann hinsichtlich des Exekutionsgerichtes Wien, welches als Spezialgericht neben Exekutionssachen ausschließlich zur Entscheidung über Ansprüche aus exekutionsrechtlichen Klagen berufen ist, nicht angewendet werden.« Einordnung: Verbindung von Klagen beim früheren Exekutionsgericht Wien; nicht modelliert.
* § 18, OGH **RS0053178** (`ECLI:AT:OGH0002:1995:RS0053178`, 3Ob113/94 (3Ob114/94-3Ob148/94); 3Nc104/02b; 3Nc4/04z; 3Nc33/04i; 4Nc7/06a; 3Nc22/06z; 3Nc4/08f; 3Nc66/08y; 3Nc50/08w; 3Nc67/08w; 3Nc9/10v; 3Nc8/10x; 3Nc20/10m; 17Ob13/10a; 3Nc5/11g; 3Nc8/11y; 3Nc10/11t; 3Nc13/11h; 3Nc16/11z; 3Nc5/12h; 4Ob2/12s; 3Nc11/12s; 3Nc32/12d; 3Nc6/13g; 3Nc15/14g; 3Nc23/14h; 2Ob222/14g; 3Nc11/15w; 3Nc19/15x; 3Nc10/16z; 4Nc4/17a; 3Nc16/17h; 3Nc21/17v; 3Nc22/17s; 3Nc25/17g; 3Nc3/18y; 3Nc5/18t; 3Nc13/18v; 3Nc23/19s; 3Nc29/19y; 3Nc13/20x; 3Nc5/21x; 3Nc12/23d; 3Nc10/24m; 3Nc12/24f; 3Nc39/24a; 3Nc38/24d; 3Nc35/24p; 3Nc36/24k; 3Nc37/24g; 3Nc43/24i; 3Nc41/24w; 3Nc40/24y; 3Nc44/24m; 3Nc77/24i; 3Nc12/25g; 3Nc29/25g; 3Nc28/25k; 3Nc27/25p; 3Nc21/25f; 3Nc23/25z; 3Nc76/25v; 3Nc88/25h; 3Nc89/25f; 3Nc86/25i; 3Nc87/25m; 3Ob32/25i; 3Nc97/25g; 7Nc25/25y; 2025-11-26): »Bei einer Exekution nach § 355 EO bestimmt sich das Exekutionsgericht nach dem Wohnsitz (Sitz) der verpflichteten Partei, weil dort die Exekutionsbewilligung zugestellt werden kann. Ist ein österreichisches Titelgericht vorhanden, fehlt aber ein Wohnsitz (Sitz) der verpflichteten Partei im Inland, ist von Amts wegen der Akt dem OGH vorzulegen, der gemäß § 28 JN ein Exekutionsgericht zu ordinieren hat. Strafanträge dürfen aus diesem Grund nicht zurückgewiesen werden.« Einordnung: Örtliche Zuständigkeit nach § 18 einer früheren Gliederung (heute §§ 4 bis 5c); betrifft nicht den geltenden § 18; nicht modelliert.
* § 18, OGH **RS0110127** (`ECLI:AT:OGH0002:1998:RS0110127`, 3Ob393/97h (3Ob394/97f); 8Ob139/22g; 2022-11-21): »Ist der handelsrechtliche Sitz einer Gesellschaft eine "reine Briefkastenadresse", tritt an die Stelle dieses Sitzes als Abgabestelle jener Ort, an dem deren Hauptverwaltung geführt wird.« Einordnung: Abgabestelle (frühere Gliederung, Zuständigkeit); nicht modelliert.
* § 18, OGH **RS0121995** (`ECLI:AT:OGH0002:2007:RS0121995`, 3Ob282/06a; 3Nc4/08f; 3Nc8/10x; 3Nc13/18v; 2018-06-27): »Die Exekution zur Erwirkung von anderen (vertretbaren) Handlungen nach § 353 EO wird nach dem Inhalt des Anspruchs nicht auf eine Sache iSd § 18 Z 4 EO geführt. Auch wenn die vertretbare Handlung an einer Sache vorgenommen werden soll, ist diese nicht unmittelbar Gegenstand der Vollzugshandlung des Gerichts. Die örtliche Zuständigkeit bestimmt sich daher bei einer Exekution nach § 353 EO nach § 18 Z 4 zweiter Fall EO (Bezirksgericht, in dessen Sprengel die erste Exekutionshandlung tatsächlich vorzunehmen ist).« Einordnung: Nennt § 18 Z 4, den es in der geltenden Gliederung nicht gibt (frühere Fassung, Zuständigkeit); nicht modelliert.
* § 18, OGH **RS0000197** (`ECLI:AT:OGH0002:1974:RS0000197`, 3Ob34/74; 3Ob19/90; 3Ob13/11z; 3Ob158/14b; 2014-10-22): »Gem § 6 EO hat der betreibende Gläubiger bei gleichzeitigem Antrag auf Bewilligung mehrerer Exekutionsarten, für welche an sich verschiedene Gerichte zuständig wären, die Wahl, bei welchem der zum Einschreiten als Exekutionsgericht zuständigen Gerichte er um die Exekutionsbewilligung ansuchen will. An dieser Zuständigkeit zur Exekutionsbewilligung vermag auch nichts zu ändern, dass zum Exekutionsvollzug ein anderes Gericht so zufolge § 18 Z 3 EO - in Verbindung mit BGBl 1954/200 das Exekutionsgericht Wien - zuständig ist (ebenso Heller-Berger-Stix, 311, SZ 6/18 ua).« Einordnung: Nennt § 18 Z 3 einer früheren Fassung (Zuständigkeit); zur Wahl siehe `EO.Zustaendigkeit5b`; hier nicht modelliert.
* § 18, OGH **RS0128861** (`ECLI:AT:OGH0002:2013:RS0128861`, 1Ob58/13f; 2013-05-21): »Wird die (sicherungsweise) Simultanpfandrechtsvormerkung vom Titelgericht bewilligt, hat dieses das Buchgericht der Haupteinlage [hier war die Rechtslage vor der GB‑Nov 2008 maßgebend] als Exekutionsgericht unter Übersendung von Ausfertigungen des Bewilligungsbeschlusses um den Exekutionsvollzug zu ersuchen. Dieses hat den Vollzug anzuordnen und den übrigen Vollzugsgerichten (Buchgerichten der Nebeneinlagen) gleichzeitig die Ausfertigungen zum Vollzug zu übersenden.« Einordnung: Ersuchen um den Vollzug (frühere Fassung); betrifft nicht den geltenden § 18; nicht modelliert.
* § 18, OGH **RS0000652** (`ECLI:AT:OGH0002:1978:RS0000652`, 3Ob56/78; 3Ob76/79; 3Ob143/84 (3Ob144/84-3Ob165/84); 6Nd503/89; 3Ob125/89; 3Ob113/94 (3Ob114/94-3Ob148/94); 3Ob393/97h (3Ob394/97f); 3Nc104/02b; 3Nc15/03s; 3Nc4/04z; 17Ob13/10a; 4Ob2/12s; 3Nc6/13g; 2013-03-20): »Die Zuständigkeit für die Exekution zur Erwirkung von Unterlassungen richtet sich nach dem Ort der Zustellung des Exekutionsbewilligungsbeschlusses an den Verpflichteten.« Einordnung: Zuständigkeit (frühere Gliederung); nicht modelliert.
* § 18, OGH **RS0128010** (`ECLI:AT:OGH0002:2012:RS0128010`, 3Ob18/12m; 2012-07-11): »Für die Begründung der örtlichen Zuständigkeit gemäß § 18 Z 4 EO und § 82 Z 2 EO reicht es aus, dass sich Gegenstände, auf die Exekution geführt werden soll, bei Beginn des Exekutionsvollzugs im Sprengel des Gerichts befinden. Ob hingegen die konkret beantragte Exekution erfolgreich sein wird, hat auf die örtliche Zuständigkeit keinen Einfluss.« Einordnung: Zuständigkeit nach § 18 Z 4 einer früheren Fassung; der dort maßgebliche ‚Beginn des Exekutionsvollzugs‘ ist der des § 16 Abs 3 (`beginn16`, Folgerung); sonst nicht modelliert.
* § 18, LG Salzburg **RSA0000037** (`ECLI:AT:LG00569:2005:RSA0000037`, 53R359/05h; 2005-09-29; Gericht zweiter Instanz): »Zur Bewilligung der Fahrnisexekution ist dasjenige Gericht zuständig, in dessen Sprengel sich nach den Angaben des betreibenden Gläubigers die Sachen befinden, auf die Exekution geführt wird.« Einordnung: Zuständigkeit (frühere Gliederung); nicht modelliert.
* § 18, OGH **RS0053186** (`ECLI:AT:OGH0002:1995:RS0053186`, 3Ob113/94 (3Ob114/94 -3Ob148/94); 3Ob44/98m; 3Ob258/98g; 1998-11-11): »Inländische Gerichtsbarkeit ist Exekutionsvoraussetzung; ihr Fehlen ist bis zur Beendigung des Exekutionsverfahrens in jeder Lage des Verfahrens von Amts wegen wahrzunehmen; ein dennoch gestellter Exekutionsantrag ist zurückzuweisen, eine schon bewilligte Exekution ist einzustellen.« Einordnung: Inländische Gerichtsbarkeit; nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vor Ablauf der sechs Monate ohne Glaubhaftmachung (§ 18 Abs 3):** Satz 1 ordnet die Fortsetzung ‚nach Ablauf von sechs Monaten‘ an, Satz 2 vor Ablauf, wenn Vermögen glaubhaft gemacht ist. Ob die Fortsetzung vorher ohne Glaubhaftmachung ausgeschlossen ist (Wartefrist, Satz 2 als einzige Ausnahme) oder ob der Text dazu nur schweigt, sagt er nicht ausdrücklich (kein ‚erst‘ oder ‚nur‘). Beide Lesarten sind Eingabe (`LesartFrist18`); zusammen `offen` (`fortsetzung18`, `lesartenFrist18_abweichung`).
* **Wofür das Ruhen gilt (§ 18 Abs 2):** ‚Das Exekutionsverfahren ruht‘ steht nach Abs 1 (Exekution ohne angeführte Vermögensobjekte). Ob Abs 2 nur diese Exekution meint oder jede Exekution zur Hereinbringung einer Geldforderung, sagt der Text nicht (`LesartBezug18`, `ruht18`).
* **Ende der sechs Monate an einem freien Tag (§ 18 Abs 3):** ‚nach Ablauf‘ ist eine Wartefrist; ob ein Ende an einem Samstag, Sonntag oder Feiertag nach § 126 Abs 2 ZPO (über § 78 EO) verschoben wird, sagt der Text nicht: offener Rahmen zwischen keiner Verschiebung und § 126 ZPO (`ruhensfristEnde18`).
* **Ende der Fortsetzung von Amts wegen (§ 18 Abs 1):** ‚so lange … bis‘ begrenzt die Pflicht; dass danach eine Fortsetzung ausgeschlossen wäre, sagt der Text nicht (‚nicht geregelt‘, `vonAmtsWegen18`).
* **Ruhen und Fortsetzung von Amts wegen (§ 18 Abs 1 und 3):** Abs 1 sagt nicht, dass ein ruhendes Verfahren nicht von Amts wegen fortzusetzen ist; Abs 3 ordnet die Fortsetzung ‚auf Antrag‘ an. Ein Ausschluss der Fortsetzung von Amts wegen wäre ein Umkehrschluss aus Abs 3; das Modell gibt für das ruhende Verfahren nach Abs 1 ‚nicht geregelt‘ (`vonAmtsWegen18`) und rechnet die Fortsetzung auf Antrag nach Abs 3 (`fortsetzung18`).
* **Organe des Vollzugs (§ 16 Abs 2):** Der Relativsatz ‚welche dabei im Auftrage und unter Leitung des Gerichtes handeln‘ bezieht sich im Modell auf Vollstreckungsorgane und Verwalter; für das Gericht, das unmittelbar vollzieht, sagt er nichts (`imAuftragDesGerichts16`).

## Befunde

Das Modul `Vollzug16` bildet §§ 16 bis 18 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `EO.Zustaendigkeit5b` (`beginn16_gericht_6a`, `beginn16_beispiele`):** Für alle Gerichte und Tage beginnt der Vollzug beim Bewilligungsgericht selbst mit dem Auftrag zur ersten Exekutionshandlung, bei einem anderen Gericht (Ersuchen nach § 6a Abs 1) mit dem Einlangen des Ersuchens. Am Tag des Beginns ist der Vollzug begonnen, am Tag davor nicht.
* **Vorrang der anderen Bestimmung (`vonAmtsWegen16_andere`):** Bestimmt die EO anderes (etwa einen Vollzugsantrag), regelt § 16 Abs 1 den Vollzug für alle Ergebnisse der Bewilligung nicht.
* **Fortsetzung von Amts wegen (`vonAmtsWegen18_beispiele`):** Forderung 1 000 Euro: bei 999,99 Euro eingebracht von Amts wegen fortzusetzen, bei 1 000 Euro nicht mehr; ruht das Verfahren, sagt Abs 1 nichts.
* **Sechs Monate mit Feiertag (`fortsetzung18_feiertag`, `fortsetzung18_samstag`):** Ruhen seit Montag, 8. 6. 2026: Die sechs Monate enden rechnerisch am Feiertag 8. 12. 2026, mit Verschiebung nach § 126 ZPO am 9. 12. Fortsetzung auf Antrag am 8. 12. nach der Lesart der Wartefrist ausgeschlossen, am 9. 12. `offen`, am 10. 12. fortzusetzen. Ruhen seit 5. 6.: Ende am Samstag, 5. 12., spätestens am Montag, 7. 12.; am 8. 12. fortzusetzen.
* **Glaubhaftmachung (`fortsetzung18_glaubhaft`):** Mit glaubhaft gemachtem Vermögen ist schon am ersten Tag des Ruhens fortzusetzen; eine Entscheidung vor dem Ruhen ist unmögliche Eingabe (`none`).
* **Fortsetzung zugunsten aller (`zugunstenAller18_beispiele`):** Ohne schon begründetes Pfandrecht `ausgeschlossen`, mit Pfandrecht wie die Fortsetzung nach Abs 3.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Zuständigkeit oder Befugnis = `besteht`; ‚nur dann … wenn‘ nicht erfüllt und eine Rechtsprechung mit ‚nur dann‘ = `ausgeschlossen`; der Text schweigt = ‚nicht geregelt‘ (auch für die Fortsetzung eines ruhenden Verfahrens von Amts wegen). Ob die EO anderes bestimmt (§ 16 Abs 1, § 17 Abs 1, § 18 Abs 3), ist eine Wertung.
* Die sechs Monate rechnen mit `Datum.plusMonate` ab dem Tag, an dem das Verfahren zu ruhen beginnt (Klemmregel am Monatsende wie § 125 Abs 2 ZPO). Maßgeblich ist der Tag der Entscheidung über die Fortsetzung; ‚nach Ablauf‘ heißt ab dem Tag nach dem letzten Tag der Frist.
* Gerichte sind Nummern ihres Sprengels wie in `EO.Zustaendigkeit5b`; Beträge in Cent.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 71 Mutanten, 53 gültig, 50 getötet, 3 überlebt, 18 ungültig. Alle drei Überlebenden sind gleichwertig:
* `neuerlicherVollzug16` mit vertauschten Argumenten von `Wertung.und`: Das Kleene-‚und‘ ist kommutativ.
* `ruht18` mit verneintem ersten Argument in der Lesart `LesartBezug18.jedeGeldexekution`: Diese Lesart liest das Argument nicht, die andere schon.
* `fortsetzung18` mit vertauschten Argumenten von `Zustaendigkeit5b.beide5b`: `beide5b` ist symmetrisch.

Handmutanten für `fortsetzungOhneSicherheit16`, `imAuftragDesGerichts16`, `pruefungDerBewilligung17`, `vollzugVerweigern17` und `zustellung18`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Vollzug16/hm/`): 14, alle getötet (Wertung nicht verneint oder Ausschluss statt Folge, je ein Zweig auf einen anderen Ausgang; `vonAmtsWegen16_beispiele`, `organ16_beispiele`, `befugnisse17_beispiele`, `zugunstenAller18_beispiele`).

Nachlauf nach dem Review (`-j 1 --def vonAmtsWegen18 --def beginn16 --def begonnen16`): 14 Mutanten, 11 gültig, 11 getötet, 0 überlebt, 3 ungültig.

## Nicht modelliert

Nicht abgebildet sind die Bestimmungen der EO, die anderes bestimmen (§ 16 Abs 1, § 17 Abs 1, § 18 Abs 3; als Wertung), die einzelnen Mitwirkungspflichten (§ 17 Abs 2; als Eingabe), die Einstellung (§§ 39 ff EO) und die gelesenen Rechtssätze zu früheren Gliederungen des § 18 (Zuständigkeit).

Alle Stellen der §§ 16 bis 18 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 18 EO, OGH RS0000624, RS0000016, RS0000599, RS0000606 | `beginn16_gericht_6a`, `vonAmtsWegen16_andere`, `fortsetzung18_feiertag`, `lesartenFrist18_abweichung`, `zugunstenAller18_beispiele`

namespace AustrianLawLean.EO.Vollzug16

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Vollzug von Amts wegen (§ 16 Abs 1) -/

/-- **§ 16 Abs 1:** Erfolgt der Vollzug von Amts wegen? `bewilligt` ist das Ergebnis der Bewilligung (etwa aus `EO.Bewilligung7`). ‚sofern in diesem Gesetz nichts anderes bestimmt ist‘ geht vor (Wertung `andereBestimmung`): Bestimmt die EO anderes, ‚nicht geregelt‘ (es gilt die andere Bestimmung). Sonst bei bewilligter Exekution `besteht`; ist sie nicht bewilligt, sagt § 16 nichts. Steht fest, dass nicht bewilligt ist, bleibt es bei ‚nicht geregelt‘, auch wenn die andere Bestimmung offen ist.
    * @key p16/abs1 -/
def vonAmtsWegen16 (bewilligt : Ausgang) (andereBestimmung : Wertung) : Ausgang :=
  let grund : Ausgang := match bewilligt with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  match andereBestimmung with
  | .ja => .nichtGeregelt
  | .nein => grund
  | .offen => if grund = .nichtGeregelt then .nichtGeregelt else .offen

/-- **OGH RS0000606 (zu § 16 einer früheren Gliederung, Analogie zum geltenden Abs 1):** Ist bei nicht rechtzeitigem Erlag einer Sicherheit, an den eine Aufschiebung geknüpft war, die Fortsetzung des Verfahrens von Amts wegen zu verfügen? Nicht rechtzeitig erlegt: `besteht`; rechtzeitig erlegt: ‚nicht geregelt‘ (die Aufschiebung wirkt). -/
def fortsetzungOhneSicherheit16 (rechtzeitigErlegt : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht rechtzeitigErlegt)

/-- **OGH RS0000599 (zu § 16):** Kann ein neuerlicher Fahrnisexekutionsantrag, dem eine rechtskräftige Bewilligung entgegensteht, als Antrag auf neuerlichen Vollzug der Vorexekution behandelt werden? ‚nur dann‘: wenn er ausdrücklich auf die Vorexekution Bezug nimmt und nur zum Zweck der Fortsetzung gestellt wird (beide Merkmale, notwendige Bedingung). Sonst `ausgeschlossen`; sind beide erfüllt, folgt aus dem Rechtssatz allein nichts (‚nicht geregelt‘). -/
def neuerlicherVollzug16 (bezugAufVorexekution nurZurFortsetzung : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und bezugAufVorexekution nurZurFortsetzung)

/-! ## Organe des Vollzugs (§ 16 Abs 2) -/

/-- Wer den Vollzug bewirkt (§ 16 Abs 2). -/
inductive Organ16 where
  /-- Unmittelbar das Zivilgericht. -/
  | gericht
  /-- Ein Vollstreckungsorgan (§ 24: die Gerichtsvollzieher). -/
  | vollstreckungsorgan
  /-- Ein Verwalter (etwa beim erweiterten Exekutionspaket, § 20 Abs 1 Satz 2). -/
  | verwalter
  deriving DecidableEq, Repr

/-- **§ 16 Abs 2:** Handelt das Organ beim Vollzug im Auftrag und unter Leitung des Gerichts? Für Vollstreckungsorgane und Verwalter `besteht`; für das Gericht, das unmittelbar vollzieht, sagt der Relativsatz nichts (‚nicht geregelt‘, Wortlautfrage im Kopf).
    * @key p16/abs2 -/
def imAuftragDesGerichts16 : Organ16 → Ausgang
  | .gericht => .nichtGeregelt
  | .vollstreckungsorgan => .besteht
  | .verwalter => .besteht

/-! ## Beginn des Vollzugs (§ 16 Abs 3) -/

/-- **§ 16 Abs 3:** Der Tag, an dem der Vollzug als begonnen anzusehen ist. Obliegt der Vollzug dem Gericht, das bewilligt hat, der Tag, an dem der Auftrag zur ersten Exekutionshandlung erteilt worden ist (`auftrag`). Obliegt er einem anderen Gericht (das Bewilligungsgericht hat nach § 6a Abs 1 um den Vollzug zu ersuchen, `Zustaendigkeit5b.ersuchen6a`), der Tag, an dem das Ersuchen beim Vollzugsgericht eingelangt ist (`einlangen`).
    * @key p16/abs3 -/
def beginn16 (bewilligungsgericht vollzugsgericht : Nat) (auftrag einlangen : KalenderTag) : KalenderTag :=
  if Zustaendigkeit5b.ersuchen6a bewilligungsgericht vollzugsgericht = .besteht then einlangen else auftrag

/-- **§ 16 Abs 3:** Ist der Vollzug am Tag `tag` als begonnen anzusehen? `true` ab dem Tag `beginn16` (an diesem Tag schon), `false` an den Tagen davor.
    * @key p16/abs3 -/
def begonnen16 (bewilligungsgericht vollzugsgericht : Nat) (auftrag einlangen tag : KalenderTag) : Bool :=
  decide ((beginn16 bewilligungsgericht vollzugsgericht auftrag einlangen).val.toTag ≤ tag.val.toTag)

/-! ## Befugnisse des Exekutionsgerichts (§ 17) -/

/-- **§ 17 Abs 1:** Steht dem Exekutionsgericht die Verhandlung und Entscheidung über die Streitigkeit zu? Wertungen: ob sie sich während des Exekutionsverfahrens und aus Anlass desselben ergibt, und ob die EO ein anderes Gericht dafür für zuständig erklärt. Erklärt sie ein anderes Gericht für zuständig, ‚nicht geregelt‘ (es gilt diese Bestimmung); sonst `besteht` für eine solche Streitigkeit. Für eine andere Streitigkeit sagt § 17 nichts.
    * @key p17/abs1 -/
def streitigkeit17 (imUndAusAnlassDesVerfahrens anderesGerichtZustaendig : Wertung) : Ausgang :=
  match anderesGerichtZustaendig with
  | .ja => .nichtGeregelt
  | .nein => folgeWenn imUndAusAnlassDesVerfahrens
  | .offen => if imUndAusAnlassDesVerfahrens = .nein then .nichtGeregelt else .offen

/-- Wem die Mitwirkungspflicht auferlegt ist (§ 17 Abs 2). -/
inductive Person17 where
  | verpflichteter
  | dritter
  | betreibenderGlaeubiger
  deriving DecidableEq, Repr

/-- **§ 17 Abs 2:** Hat das Exekutionsgericht im Exekutionsverfahren über die Durchsetzung der Mitwirkungspflicht zu entscheiden? Bei einer in der EO auferlegten Pflicht des Verpflichteten oder einer dritten Person `besteht`; eine Pflicht des betreibenden Gläubigers oder eine Pflicht, die nicht die EO auferlegt, nennt Abs 2 nicht (‚nicht geregelt‘).
    * @key p17/abs2 -/
def mitwirkung17 (p : Person17) (inDiesemGesetzAuferlegt : Bool) : Ausgang :=
  match p with
  | .betreibenderGlaeubiger => .nichtGeregelt
  | _ => if inDiesemGesetzAuferlegt then .besteht else .nichtGeregelt

/-- **OGH RS0000624 (zu § 17, erster Teil):** Darf das Exekutionsgericht die Voraussetzungen und die Gesetzmäßigkeit der Bewilligung prüfen? Nein (`ausgeschlossen`), außer es kommt eine Exekution in Frage, die der EO überhaupt fremd oder durch sie geradezu verboten ist (dann `besteht`). -/
def pruefungDerBewilligung17 (fremdOderVerboten : Wertung) : Ausgang :=
  match fremdOderVerboten with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **OGH RS0000624 (zweiter Teil) und RS0000016 (zu § 17):** Darf das Exekutionsgericht den Vollzug ablehnen? ‚nur dann‘, wenn die Unrichtigkeit der Bewilligung in einem Übersehen oder einer Unkenntnis des Bewilligungsgerichts ihren Grund hatte (RS0000624, notwendige Bedingung: sonst `ausgeschlossen`, auch wenn der Bewilligungsbeschluss erkennbar eine Rechtsansicht trägt, RS0000016). Liegt das vor und stehen der Durchführung tatsächliche oder rechtliche Hindernisse entgegen, darf es ablehnen (RS0000016, `besteht`); ohne Hindernis sagen die Rechtssätze nichts. -/
def vollzugVerweigern17 (hindernis uebersehenOderUnkenntnis : Wertung) : Ausgang :=
  match uebersehenOderUnkenntnis with
  | .nein => .ausgeschlossen
  | .ja => folgeWenn hindernis
  | .offen => .offen

/-! ## Fortsetzung von Amts wegen und Ruhen (§ 18 Abs 1 und 2) -/

/-- Lesart des Bezugs von § 18 Abs 2 (keine Voreinstellung). -/
inductive LesartBezug18 where
  /-- Abs 2 gilt für jede Exekution zur Hereinbringung einer Geldforderung. -/
  | jedeGeldexekution
  /-- Abs 2 gilt nur für die Exekution des Abs 1 (ohne angeführte Vermögensobjekte). -/
  | nurOhneVermoegensobjekte
  deriving DecidableEq, Repr

/-- **§ 18 Abs 2 (eine Lesart):** Ruht das Exekutionsverfahren? Wenn keine Vermögensobjekte ermittelt oder vorgefunden wurden (Z 1) oder alle gepfändeten Vermögensobjekte verwertet wurden und der Erlös verteilt wurde (Z 2): `besteht`, soweit die Exekution nach der Lesart erfasst ist; sonst ‚nicht geregelt‘.
    * @key p18/abs2/satz1
    * @key p18/abs2/z1
    * @key p18/abs2/z2 -/
def ruhtNach18 (l : LesartBezug18) (vermoegensobjekteAngefuehrt keineErmitteltOderVorgefunden alleVerwertet erloesVerteilt : Bool) : Ausgang :=
  let erfasst := match l with
    | .jedeGeldexekution => true
    | .nurOhneVermoegensobjekte => !vermoegensobjekteAngefuehrt
  if erfasst && (keineErmitteltOderVorgefunden || (alleVerwertet && erloesVerteilt)) then .besteht else .nichtGeregelt

/-- **§ 18 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p18/abs2 -/
def ruht18 (vermoegensobjekteAngefuehrt keineErmitteltOderVorgefunden alleVerwertet erloesVerteilt : Bool) : Ausgang :=
  Zustaendigkeit5b.beide5b
    (ruhtNach18 .jedeGeldexekution vermoegensobjekteAngefuehrt keineErmitteltOderVorgefunden alleVerwertet erloesVerteilt)
    (ruhtNach18 .nurOhneVermoegensobjekte vermoegensobjekteAngefuehrt keineErmitteltOderVorgefunden alleVerwertet erloesVerteilt)

/-- **§ 18 Abs 1 mit Abs 2:** Ist die Exekution von Amts wegen fortzusetzen? Bewilligt ohne angeführte Vermögensobjekte: so lange, bis die Forderung hereingebracht (eingebracht mindestens die Forderung, Cent) oder das Verfahren eingestellt ist (`besteht`); danach endet die Pflicht (‚nicht geregelt‘). Ruht das Verfahren (`ruht`, etwa aus `ruht18`), sagt Abs 1 nichts (‚nicht geregelt‘); dass es dann auf Antrag fortzusetzen ist, rechnet Abs 3 (`fortsetzung18`), einen Ausschluss der Fortsetzung von Amts wegen sagt Abs 1 nicht. Ruhen offen: `offen`. Mit angeführten Vermögensobjekten sagt Abs 1 nichts. Forderung null: `none`.
    * @key p18/abs1 -/
def vonAmtsWegen18 (vermoegensobjekteAngefuehrt : Bool) (forderung eingebracht : Nat) (eingestellt : Bool) (ruht : Ausgang) : Option Ausgang :=
  if forderung = 0 then none
  else if vermoegensobjekteAngefuehrt then some .nichtGeregelt
  else if forderung ≤ eingebracht || eingestellt then some .nichtGeregelt
  else some (match ruht with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht)

/-! ## Fortsetzung auf Antrag (§ 18 Abs 3 und 4) -/

/-- **§ 18 Abs 3 (Ende der sechs Monate, offener Rahmen):** Sechs Monate ab dem Beginn des Ruhens (`Datum.plusMonate`); ein Ende an einem freien Tag liegt zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p18/abs3/satz1 -/
def ruhensfristEnde18 (k : Fristkalender) (ruhenSeit : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate ruhenSeit.val 6).toTag

/-- Lesart der Zeit vor Ablauf der sechs Monate ohne Glaubhaftmachung (§ 18 Abs 3; keine Voreinstellung). -/
inductive LesartFrist18 where
  /-- Wartefrist: vorher ist die Fortsetzung ohne Glaubhaftmachung ausgeschlossen (Satz 2 als einzige Ausnahme). -/
  | wartefrist
  /-- Wortlaut ohne ‚erst‘: vorher sagt Satz 1 nichts. -/
  | schweigen
  deriving DecidableEq, Repr

/-- Ein Ausgang als Wertung: `besteht` = `ja`, `offen` = `offen`, sonst `nein`.
    * Keine Stelle des Gesetzes; Baustein. -/
def alsWertung18 : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- Gilt eine Bestimmung nur unter einer Voraussetzung (Wertung): `ja` ihr Ergebnis, `nein` ‚nicht geregelt‘, `offen` ‚nicht geregelt‘ nur, wenn auch das Ergebnis ‚nicht geregelt‘ ist, sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def unter18 (voraussetzung : Wertung) (x : Ausgang) : Ausgang :=
  match voraussetzung with
  | .ja => x
  | .nein => .nichtGeregelt
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 18 Abs 3 (eine Lesart):** Ist das ruhende Verfahren auf Antrag des Gläubigers am Tag `tag` fortzusetzen? Nach Ablauf der sechs Monate (Satz 1, `ruhensfristEnde18`) oder vorher bei glaubhaft gemachtem pfändbarem Vermögen (Satz 2): `besteht`. Vorher ohne Glaubhaftmachung nach der Lesart `LesartFrist18.wartefrist` `ausgeschlossen`, nach `LesartFrist18.schweigen` ‚nicht geregelt‘. ‚soweit das Gesetz nichts anderes vorsieht‘ (Wertung): sieht es anderes vor, ‚nicht geregelt‘. Ruht das Verfahren nicht (`ruht`), gilt Abs 3 nicht. Tag vor dem Beginn des Ruhens: `none`.
    * @key p18/abs3/satz1
    * @key p18/abs3/satz2 -/
def fortsetzungNach18 (l : LesartFrist18) (k : Fristkalender) (ruht : Ausgang) (andereBestimmung glaubhaft : Wertung)
    (ruhenSeit tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < ruhenSeit.val.toTag then none
  else
    let abgelaufen := Bewilligung7.fristAbgelaufen7 (ruhensfristEnde18 k ruhenSeit) tag.val.toTag
    let kern : Ausgang := match Wertung.oder abgelaufen glaubhaft with
      | .ja => .besteht
      | .offen => .offen
      | .nein => match l with
        | .wartefrist => .ausgeschlossen
        | .schweigen => .nichtGeregelt
    some (unter18 (alsWertung18 ruht) (unter18 (Wertung.nicht andereBestimmung) kern))

/-- **§ 18 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p18/abs3 -/
def fortsetzung18 (k : Fristkalender) (ruht : Ausgang) (andereBestimmung glaubhaft : Wertung) (ruhenSeit tag : KalenderTag) : Option Ausgang :=
  match fortsetzungNach18 .wartefrist k ruht andereBestimmung glaubhaft ruhenSeit tag,
      fortsetzungNach18 .schweigen k ruht andereBestimmung glaubhaft ruhenSeit tag with
  | some a, some b => some (Zustaendigkeit5b.beide5b a b)
  | _, _ => none

/-- **§ 18 Abs 4 Satz 1:** Ist das ruhende Verfahren auf Antrag eines Gläubigers zugunsten aller betreibenden Gläubiger fortzusetzen? ‚nur dann …, wenn bereits ein Pfandrecht begründet worden ist‘ (notwendige Bedingung): ohne Pfandrecht `ausgeschlossen`. Mit Pfandrecht gilt die Fortsetzung auf Antrag nach Abs 3 (`fortsetzung`, etwa aus `fortsetzung18`); dort steht die Pflicht.
    * @key p18/abs4/satz1 -/
def zugunstenAller18 (fortsetzung : Ausgang) (pfandrechtBegruendet : Wertung) : Ausgang :=
  match pfandrechtBegruendet with
  | .nein => .ausgeschlossen
  | .ja => fortsetzung
  | .offen => if fortsetzung = .ausgeschlossen then .ausgeschlossen else .offen

/-- Wem der Beschluss über die Fortsetzung zuzustellen sein könnte (§ 18 Abs 4 Satz 2). -/
inductive Empfaenger18 where
  /-- Ein betreibender Gläubiger, dessen Verfahren fortgesetzt wird. -/
  | glaeubigerFortgesetzt
  /-- Ein betreibender Gläubiger, dessen Verfahren nicht fortgesetzt wird. -/
  | glaeubigerNichtFortgesetzt
  /-- Der Verpflichtete. -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 18 Abs 4 Satz 2:** Ist der Beschluss über die Fortsetzung zuzustellen? Den betreibenden Gläubigern, deren Verfahren fortgesetzt werden, und dem Verpflichteten: `besteht`; anderen Gläubigern ‚nicht geregelt‘.
    * @key p18/abs4/satz2 -/
def zustellung18 : Empfaenger18 → Ausgang
  | .glaeubigerFortgesetzt => .besteht
  | .glaeubigerNichtFortgesetzt => .nichtGeregelt
  | .verpflichteter => .besteht

/-! ## Sätze -/

/-- **§ 16 Abs 1:** Bewilligt ohne andere Bestimmung von Amts wegen; nicht bewilligt ‚nicht geregelt‘; offene Bewilligung oder offene andere Bestimmung `offen`; feststehend nicht bewilligt bleibt ‚nicht geregelt‘. RS0000606 und RS0000599 als Rechtsprechung. -/
theorem vonAmtsWegen16_beispiele :
    vonAmtsWegen16 .besteht .nein = .besteht ∧ vonAmtsWegen16 .ausgeschlossen .nein = .nichtGeregelt ∧
    vonAmtsWegen16 .nichtGeregelt .nein = .nichtGeregelt ∧
    vonAmtsWegen16 .offen .nein = .offen ∧ vonAmtsWegen16 .besteht .offen = .offen ∧
    vonAmtsWegen16 .ausgeschlossen .offen = .nichtGeregelt ∧
    fortsetzungOhneSicherheit16 .nein = .besteht ∧ fortsetzungOhneSicherheit16 .ja = .nichtGeregelt ∧
    fortsetzungOhneSicherheit16 .offen = .offen ∧
    neuerlicherVollzug16 .ja .nein = .ausgeschlossen ∧ neuerlicherVollzug16 .nein .ja = .ausgeschlossen ∧
    neuerlicherVollzug16 .ja .ja = .nichtGeregelt ∧ neuerlicherVollzug16 .ja .offen = .offen := by decide

/-- **Satz (§ 16 Abs 1, für alle Ergebnisse der Bewilligung):** Bestimmt die EO anderes, regelt § 16 Abs 1 den Vollzug nicht. -/
theorem vonAmtsWegen16_andere (b : Ausgang) : vonAmtsWegen16 b .ja = .nichtGeregelt := by
  cases b <;> rfl

/-- **§ 16 Abs 2:** Vollstreckungsorgane und Verwalter handeln im Auftrag des Gerichts; für das Gericht selbst sagt der Text nichts. -/
theorem organ16_beispiele :
    imAuftragDesGerichts16 .vollstreckungsorgan = .besteht ∧ imAuftragDesGerichts16 .verwalter = .besteht ∧
    imAuftragDesGerichts16 .gericht = .nichtGeregelt := by decide

/-- **Abgleich mit `EO.Zustaendigkeit5b` (§ 16 Abs 3 und § 6a Abs 1, für alle Gerichte und Tage):** Vollzieht das Bewilligungsgericht selbst, beginnt der Vollzug mit dem Auftrag; vollzieht ein anderes Gericht (dann ist nach § 6a um den Vollzug zu ersuchen), mit dem Einlangen des Ersuchens. -/
theorem beginn16_gericht_6a (b v : Nat) (a e : KalenderTag) :
    (b = v → beginn16 b v a e = a) ∧ (b ≠ v → beginn16 b v a e = e) := by
  refine ⟨?_, ?_⟩
  · intro h; subst h; simp [beginn16, Zustaendigkeit5b.ersuchen6a]
  · intro h
    have h' : ¬ (v = b) := fun hv => h hv.symm
    simp [beginn16, Zustaendigkeit5b.ersuchen6a, h']

/-- **§ 16 Abs 3, Grenze:** Bewilligungsgericht 3. Vollzug in 3: Auftrag am 9. 12. 2026, begonnen am 9. 12., am 8. 12. nicht. Vollzug in 5: Ersuchen eingelangt am 14. 12. (Auftrag schon am 9. 12.): am 13. 12. nicht begonnen, am 14. 12. begonnen. -/
theorem beginn16_beispiele :
    begonnen16 3 3 (kt 2026 12 9) (kt 2026 12 14) (kt 2026 12 9) = true ∧
    begonnen16 3 3 (kt 2026 12 9) (kt 2026 12 14) (kt 2026 12 8) = false ∧
    begonnen16 3 5 (kt 2026 12 9) (kt 2026 12 14) (kt 2026 12 13) = false ∧
    begonnen16 3 5 (kt 2026 12 9) (kt 2026 12 14) (kt 2026 12 14) = true := by decide

/-- **§ 17:** Streitigkeit im und aus Anlass des Verfahrens beim Exekutionsgericht, außer ein anderes Gericht ist zuständig erklärt; Mitwirkungspflichten des Verpflichteten und Dritter; RS0000624 und RS0000016 zum Vollzug einer unrichtigen Bewilligung. -/
theorem befugnisse17_beispiele :
    streitigkeit17 .ja .nein = .besteht ∧ streitigkeit17 .ja .ja = .nichtGeregelt ∧ streitigkeit17 .nein .nein = .nichtGeregelt ∧
    streitigkeit17 .ja .offen = .offen ∧ streitigkeit17 .nein .offen = .nichtGeregelt ∧ streitigkeit17 .offen .nein = .offen ∧
    mitwirkung17 .verpflichteter true = .besteht ∧ mitwirkung17 .dritter true = .besteht ∧
    mitwirkung17 .dritter false = .nichtGeregelt ∧ mitwirkung17 .betreibenderGlaeubiger true = .nichtGeregelt ∧
    pruefungDerBewilligung17 .nein = .ausgeschlossen ∧ pruefungDerBewilligung17 .ja = .besteht ∧
    pruefungDerBewilligung17 .offen = .offen ∧
    vollzugVerweigern17 .ja .nein = .ausgeschlossen ∧ vollzugVerweigern17 .ja .ja = .besteht ∧
    vollzugVerweigern17 .nein .ja = .nichtGeregelt ∧ vollzugVerweigern17 .ja .offen = .offen := by decide

/-- **§ 18 Abs 2:** Keine Vermögensobjekte vorgefunden oder alles verwertet und verteilt: ruht. Verwertet, aber nicht verteilt: ‚nicht geregelt‘. Bei angeführten Vermögensobjekten weichen die Lesarten ab (`offen`). -/
theorem ruht18_beispiele :
    ruht18 false true false false = .besteht ∧ ruht18 false false true true = .besteht ∧
    ruht18 false false true false = .nichtGeregelt ∧ ruht18 false false false true = .nichtGeregelt ∧
    ruht18 true true false false = .offen ∧
    ruhtNach18 .jedeGeldexekution true true false false = .besteht ∧
    ruhtNach18 .nurOhneVermoegensobjekte true true false false = .nichtGeregelt ∧
    ruht18 true false false false = .nichtGeregelt := by decide

/-- **Grenze (§ 18 Abs 1):** Forderung 1 000 Euro, ohne angeführte Vermögensobjekte: bei 999,99 Euro eingebracht von Amts wegen fortzusetzen, bei 1 000 Euro nicht mehr; eingestellt ‚nicht geregelt‘; ruhend ‚nicht geregelt‘, offen `offen`; angeführte Vermögensobjekte ‚nicht geregelt‘; Forderung null `none`. -/
theorem vonAmtsWegen18_beispiele :
    vonAmtsWegen18 false 100000 99999 false .nichtGeregelt = some .besteht ∧
    vonAmtsWegen18 false 100000 100000 false .nichtGeregelt = some .nichtGeregelt ∧
    vonAmtsWegen18 false 100000 0 true .nichtGeregelt = some .nichtGeregelt ∧
    vonAmtsWegen18 false 100000 0 false .besteht = some .nichtGeregelt ∧
    vonAmtsWegen18 false 100000 0 false .ausgeschlossen = some .besteht ∧
    vonAmtsWegen18 false 100000 0 false .offen = some .offen ∧
    vonAmtsWegen18 true 100000 0 false .nichtGeregelt = some .nichtGeregelt ∧
    vonAmtsWegen18 false 0 0 false .nichtGeregelt = none := by decide

/-- **§ 18 Abs 3, Fristende auf einem Feiertag:** Ruhen seit Montag, 8. 6. 2026; die sechs Monate enden rechnerisch am Feiertag 8. 12. 2026, nach § 126 ZPO am 9. 12. Ohne Glaubhaftmachung: am 8. 12. nach der Wartefrist ausgeschlossen, nach dem Schweigen ‚nicht geregelt‘ (beide zusammen `offen`); am 9. 12. `offen`; am 10. 12. fortzusetzen. -/
theorem fortsetzung18_feiertag :
    ruhensfristEnde18 (argKalender .offen) (kt 2026 6 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 8) (kt 2026 12 8) = some .ausgeschlossen ∧
    fortsetzungNach18 .schweigen (argKalender .offen) .besteht .nein .nein (kt 2026 6 8) (kt 2026 12 8) = some .nichtGeregelt ∧
    fortsetzung18 (argKalender .offen) .besteht .nein .nein (kt 2026 6 8) (kt 2026 12 8) = some .offen ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 8) (kt 2026 12 9) = some .offen ∧
    fortsetzung18 (argKalender .offen) .besteht .nein .nein (kt 2026 6 8) (kt 2026 12 10) = some .besteht := by
  decide +kernel

/-- **§ 18 Abs 3, Samstag:** Ruhen seit Freitag, 5. 6. 2026; Ende rechnerisch am Samstag, 5. 12. 2026, nach § 126 ZPO am Montag, 7. 12.: am 5. 12. nach der Wartefrist ausgeschlossen, am 6. und 7. 12. `offen`, am 8. 12. fortzusetzen. -/
theorem fortsetzung18_samstag :
    ruhensfristEnde18 (argKalender .offen) (kt 2026 6 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 5) (kt 2026 12 5) = some .ausgeschlossen ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 5) (kt 2026 12 6) = some .offen ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 5) (kt 2026 12 7) = some .offen ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .nein (kt 2026 6 5) (kt 2026 12 8) = some .besteht := by
  decide +kernel

/-- **§ 18 Abs 3 Satz 2 und Vorbehalt:** Mit glaubhaft gemachtem Vermögen schon am ersten Tag des Ruhens fortzusetzen, offene Glaubhaftmachung `offen`; vor dem Ruhen `none`; sieht das Gesetz anderes vor, ‚nicht geregelt‘, offen `offen`; ruht das Verfahren nicht, ‚nicht geregelt‘. -/
theorem fortsetzung18_glaubhaft :
    fortsetzung18 (argKalender .offen) .besteht .nein .ja (kt 2026 6 8) (kt 2026 6 8) = some .besteht ∧
    fortsetzungNach18 .wartefrist (argKalender .offen) .besteht .nein .offen (kt 2026 6 8) (kt 2026 6 8) = some .offen ∧
    fortsetzung18 (argKalender .offen) .besteht .nein .ja (kt 2026 6 8) (kt 2026 6 7) = none ∧
    fortsetzung18 (argKalender .offen) .besteht .ja .ja (kt 2026 6 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    fortsetzung18 (argKalender .offen) .besteht .offen .ja (kt 2026 6 8) (kt 2026 12 10) = some .offen ∧
    fortsetzung18 (argKalender .offen) .nichtGeregelt .nein .ja (kt 2026 6 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    fortsetzung18 (argKalender .offen) .offen .nein .ja (kt 2026 6 8) (kt 2026 12 10) = some .offen := by
  decide +kernel

/-- **§ 18 Abs 3, Lesarten (für alle Wertungen und Tage):** Weichen die Lesarten ab, gibt das Schweigen ‚nicht geregelt‘ und die Wartefrist `ausgeschlossen` (oder `offen`, wenn der Vorbehalt einer anderen Bestimmung oder das Ruhen offen ist). -/
theorem lesartenFrist18_abweichung (k : Fristkalender) (r : Ausgang) (a g : Wertung) (s t : KalenderTag) :
    fortsetzungNach18 .wartefrist k r a g s t ≠ fortsetzungNach18 .schweigen k r a g s t →
    (fortsetzungNach18 .wartefrist k r a g s t = some .ausgeschlossen ∨
      fortsetzungNach18 .wartefrist k r a g s t = some .offen) ∧
    fortsetzungNach18 .schweigen k r a g s t = some .nichtGeregelt := by
  unfold fortsetzungNach18
  by_cases h : t.val.toTag < s.val.toTag
  · simp [h]
  · simp only [h, ite_false]
    generalize Wertung.oder (Bewilligung7.fristAbgelaufen7 (ruhensfristEnde18 k s) t.val.toTag) g = w
    cases w <;> cases r <;> cases a <;> simp [unter18, alsWertung18, Wertung.nicht]

/-- **§ 18 Abs 4:** Ohne begründetes Pfandrecht `ausgeschlossen`, mit Pfandrecht wie die Fortsetzung nach Abs 3, offenes Pfandrecht `offen` (außer die Fortsetzung ist ohnehin ausgeschlossen). Zustellung an die fortgesetzten Gläubiger und den Verpflichteten. -/
theorem zugunstenAller18_beispiele :
    zugunstenAller18 .besteht .nein = .ausgeschlossen ∧ zugunstenAller18 .besteht .ja = .besteht ∧
    zugunstenAller18 .nichtGeregelt .ja = .nichtGeregelt ∧ zugunstenAller18 .besteht .offen = .offen ∧
    zugunstenAller18 .ausgeschlossen .offen = .ausgeschlossen ∧
    zustellung18 .glaeubigerFortgesetzt = .besteht ∧ zustellung18 .verpflichteter = .besteht ∧
    zustellung18 .glaeubigerNichtFortgesetzt = .nichtGeregelt := by decide

end AustrianLawLean.EO.Vollzug16
