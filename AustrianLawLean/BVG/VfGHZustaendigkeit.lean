import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BVG.Verfassungsgesetz

/-!
# Zuständigkeiten des Verfassungsgerichtshofes I: Ansprüche, Kompetenzkonflikte, Vereinbarungen, Untersuchungsausschuss, Staatsverträge (Art 137 bis 140a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 137 (`NOR40139699`), Art. 138 (`NOR40139700`), Art. 138a (`NOR40045847`), Art. 138b (`NOR40166551`), Art. 139a (`NOR40139702`), Art. 140a (`NOR40139704`).

Das Modul erfasst die Zuständigkeitsnormen des Verfassungsgerichtshofes (VfGH), soweit sie eine Rechenregel haben: die
Klage auf vermögensrechtliche Ansprüche (Art 137, mit Rechtsprechung des OGH zur Abgrenzung gegen den ordentlichen
Rechtsweg), die Kompetenzkonflikte (Art 138 Abs 1, mit der Unterscheidung positiv und negativ aus der Rechtsprechung) und
die Feststellung der Zuständigkeit (Art 138 Abs 2), die Feststellungsanträge zu Vereinbarungen nach Art 15a
(Art 138a), die Verfahren zum Untersuchungsausschuss des Nationalrates mit dem Quorum eines Viertels der Mitglieder
(Art 138b), die Kundmachungen über die Wiederverlautbarung (Art 139a) und die Staatsverträge (Art 140a, Fristen und
Zeitpunkt des Außerkrafttretens). Die Wahlanfechtung und die Amts- und Mandatsverlustverfahren (Art 141) stehen in
`VfGHWahlen`, Anklage, Völkerrecht und Exekution (Art 142 bis 146) in `VfGHAnklage`, die Zusammensetzung des
Gerichtshofes (Art 147, 148) in `VfGHOrganisation`. Die Gesetzesprüfung (Art 140) behandelt `Individualantrag`; die
Verordnungsprüfung (Art 139) und die Beschwerden (Art 144) sind nicht Teil dieses Pakets. Die Verfahrensregeln des
Verfassungsgerichtshofgesetzes stehen im Gesetz selbst (Gesetz VfGG) und werden hier nur im Text genannt.

Zitate:
* **Art. 137 B-VG:**
  * Art 137: „Der Verfassungsgerichtshof erkennt über vermögensrechtliche Ansprüche gegen den Bund, die Länder, die Gemeinden und die Gemeindeverbände, die weder im ordentlichen Rechtsweg auszutragen noch durch Bescheid einer Verwaltungsbehörde zu erledigen sind.“
* **Art. 138 B-VG:**
  * Art 138 Abs 1 Satz 1: „Der Verfassungsgerichtshof erkennt über Kompetenzkonflikte“
  * Art 138 Abs 1 Z 1: „zwischen Gerichten und Verwaltungsbehörden;“
  * Art 138 Abs 1 Z 2: „zwischen ordentlichen Gerichten und Verwaltungsgerichten oder dem Verwaltungsgerichtshof sowie zwischen dem Verfassungsgerichtshof selbst und allen anderen Gerichten;“
  * Art 138 Abs 1 Z 3: „zwischen dem Bund und einem Land oder zwischen den Ländern untereinander.“
  * Art 138 Abs 2: „Der Verfassungsgerichtshof stellt weiters auf Antrag der Bundesregierung oder einer Landesregierung fest, ob ein Akt der Gesetzgebung oder Vollziehung in die Zuständigkeit des Bundes oder der Länder fällt.“
* **Art. 138a B-VG:**
  * Art 138a Abs 1: „Auf Antrag der Bundesregierung oder einer beteiligten Landesregierung stellt der Verfassungsgerichtshof fest, ob eine Vereinbarung im Sinne des Art. 15a Abs. 1 vorliegt und ob von einem Land oder dem Bund die aus einer solchen Vereinbarung folgenden Verpflichtungen, soweit es sich nicht um vermögensrechtliche Ansprüche handelt, erfüllt worden sind.“
  * Art 138a Abs 2: „Wenn es in einer Vereinbarung im Sinne des Art. 15a Abs. 2 vorgesehen ist, stellt der Verfassungsgerichtshof ferner auf Antrag einer beteiligten Landesregierung fest, ob eine solche Vereinbarung vorliegt und ob die aus einer solchen Vereinbarung folgenden Verpflichtungen, soweit es sich nicht um vermögensrechtliche Ansprüche handelt, erfüllt worden sind.“
* **Art. 138b B-VG:**
  * Art 138b Abs 1 Satz 1: „Der Verfassungsgerichtshof erkennt über“
  * Art 138b Abs 1 Z 1: „die Anfechtung von Beschlüssen des Geschäftsordnungsausschusses des Nationalrates, mit denen ein Verlangen eines Viertels der Mitglieder des Nationalrates, einen Untersuchungsausschuss einzusetzen, für ganz oder teilweise unzulässig erklärt wird, durch ein dieses Verlangen unterstützendes Viertel seiner Mitglieder wegen Rechtswidrigkeit;“
  * Art 138b Abs 1 Z 2: „den hinreichenden Umfang von grundsätzlichen Beweisbeschlüssen des Geschäftsordnungsausschusses des Nationalrates auf Antrag eines Viertels seiner Mitglieder gemäß Z 1;“
  * Art 138b Abs 1 Z 3: „die Rechtmäßigkeit des Beschlusses eines Untersuchungsausschusses des Nationalrates, mit dem das Bestehen eines sachlichen Zusammenhanges eines Verlangens eines Viertels seiner Mitglieder betreffend die Erhebung weiterer Beweise mit dem Untersuchungsgegenstand bestritten wird, auf Antrag des dieses Verlangen unterstützenden Viertels seiner Mitglieder;“
  * Art 138b Abs 1 Z 4: „Meinungsverschiedenheiten zwischen einem Untersuchungsausschuss des Nationalrates, einem Viertel seiner Mitglieder und informationspflichtigen Organen über die Verpflichtung, dem Untersuchungsausschuss Informationen zur Verfügung zu stellen, auf Antrag des Untersuchungsausschusses, eines Viertels seiner Mitglieder oder des informationspflichtigen Organs;“
  * Art 138b Abs 1 Z 5: „die Rechtmäßigkeit des Beschlusses eines Untersuchungsausschusses des Nationalrates, mit dem das Bestehen eines sachlichen Zusammenhanges eines Verlangens eines Viertels seiner Mitglieder betreffend die Ladung einer Auskunftsperson mit dem Untersuchungsgegenstand bestritten wird, auf Antrag des dieses Verlangen unterstützenden Viertels seiner Mitglieder;“
  * Art 138b Abs 1 Z 6: „Meinungsverschiedenheiten zwischen einem Untersuchungsausschuss des Nationalrates und dem Bundesminister für Justiz über das Erfordernis und die Auslegung einer Vereinbarung über die Rücksichtnahme auf die Tätigkeit der Strafverfolgungsbehörden auf Antrag des Untersuchungsausschusses oder des Bundesministers für Justiz;“
  * Art 138b Abs 1 Z 7 Satz 1: „Beschwerden einer Person, die durch ein Verhalten“
  * Art 138b Abs 1 Z 7 lit a: „eines Untersuchungsausschusses des Nationalrates,“
  * Art 138b Abs 1 Z 7 lit b: „eines Mitgliedes eines solchen Ausschusses in Ausübung seines Berufes als Mitglied des Nationalrates oder“
  * Art 138b Abs 1 Z 7 lit c: „gesetzlich zu bestimmender Personen in Ausübung ihrer Funktion im Verfahren vor dem Untersuchungsausschuss“
  * Art 138b Abs 1 Z 7 Schlussteil: „in ihren Persönlichkeitsrechten verletzt zu sein behauptet.“
  * Art 138b Abs 2: „Der Verfassungsgerichtshof erkennt ferner über die Anfechtung von Entscheidungen des Präsidenten des Nationalrates und des Vorsitzenden des Bundesrates betreffend die Klassifizierung von Informationen, die dem Nationalrat beziehungsweise dem Bundesrat zur Verfügung stehen, durch das informationspflichtige Organ wegen Rechtswidrigkeit.“
* **Art. 139a B-VG:**
  * Art 139a: „Der Verfassungsgerichtshof erkennt über Gesetzwidrigkeit von Kundmachungen über die Wiederverlautbarung eines Gesetzes (Staatsvertrages). Art. 139 ist sinngemäß anzuwenden.“
* **Art. 140a B-VG:**
  * Art 140a Satz 1: „Der Verfassungsgerichtshof erkennt über Rechtswidrigkeit von Staatsverträgen.“
  * Art 140a Satz 2: „Auf die politischen, gesetzändernden und gesetzesergänzenden Staatsverträge und auf die Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, ist Art. 140, auf alle anderen Staatsverträge Art. 139 sinngemäß mit folgenden Maßgaben anzuwenden:“
  * Art 140a Z 1: „Ein Staatsvertrag, dessen Verfassungs- oder Gesetzwidrigkeit der Verfassungsgerichtshof feststellt, ist mit Ablauf des Tages der Kundmachung des Erkenntnisses von den zu seiner Vollziehung berufenen Organen nicht mehr anzuwenden, wenn nicht der Verfassungsgerichtshof eine Frist bestimmt, innerhalb der der Staatsvertrag weiterhin anzuwenden ist; diese Frist darf bei den politischen, gesetzändernden und gesetzesergänzenden Staatsverträgen und bei den Staatsverträgen, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, zwei Jahre, bei allen anderen Staatsverträgen ein Jahr nicht überschreiten.“
  * Art 140a Z 2: „Ferner treten mit Ablauf des Tages der Kundmachung des Erkenntnisses eine Anordnung, dass der Staatsvertrag durch die Erlassung von Verordnungen zu erfüllen ist, oder ein Beschluss, dass der Staatsvertrag durch die Erlassung von Gesetzen zu erfüllen ist, außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Artikel; VwGH und VfGH nicht abgefragt): Art 137 (10 Treffer), Art 138 (8 Treffer; RS0131400 und RS0032185 kommen auch bei Art 137 vor), Art 138a, Art 138b und Art 139a (je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet), Art 140a (1 Treffer). Die 19 Treffer sind 17 verschiedene Rechtssätze: 14 sind im Wortlaut übernommen und eingeordnet, drei sind gelesen und gestrichen, weil sie zum geltenden Modell nichts beitragen (RS0036852: Bindung des Amtshaftungsgerichts an die Verordnungsqualifikation, kein Zuständigkeitsmerkmal; RS0032185: Schadenersatz aus Rechtsverletzungen der Besatzungstruppen im Jahr 1952; RS0045582: Verpflegskostenersatz zwischen Krankenanstalten und Sozialversicherung, ein Sonderfall der Rechtswegfrage).

* Art. 137, OGH **RS0018989** (`ECLI:AT:OGH0002:1988:RS0018989`, 3Ob41/88; 2Ob594/91; 8Ob639/92; 4Ob82/93; 6Ob514/95; 9Ob95/01p; 1Ob272/02k; 9Ob71/03m; 3Ob36/14m; 3Ob83/18d; 6Ob162/20x; 5Ob184/22b; 1Ob30/24d; 1Ob94/24s; 10Ob19/24b; 10Ob60/25h; 2025-12-09): »Auf die Gewährung einer Subvention besteht im allgemeinen kein Rechtsanspruch. Wenn aber eine Subvention bescheidmäßig oder durch Abschluss eines privatrechtlichen Rechtsgeschäftes zuerkannt wurde, so entsteht ein Rechtsanspruch, der im Falle der bescheidmäßigen Zuerkennung im Wege einer Klage beim Verfassungsgerichtshof gemäß Art 137 B - VG, sonst im Rechtswege durchgesetzt werden kann.« — Einordnung: Anwendungsfall zur Abgrenzung: Eine bescheidmäßig oder privatrechtlich zuerkannte Subvention begründet einen Anspruch; ist sie bescheidmäßig zuerkannt, wird er durch Klage beim VfGH durchgesetzt. Das Modell prüft die Merkmale des Art 137 (`vfghZustaendigArt137`); ob ein Anspruch bescheidmäßig zuerkannt ist, ist Eingabe, nicht Gegenstand eines eigenen Satzes.
* Art. 137, OGH **RS0119570** (`ECLI:AT:OGH0002:2004:RS0119570`, 1Ob205/04k; 1Ob228/07x; 1Nc47/08i; 1Ob248/08i; 1Ob215/16y; 1Nc2/19p; 1Ob47/24d; 2024-04-23): »Der Verfassungsgerichtshof hat über Staatshaftungsansprüche zu entscheiden, die sich auf "legislatives Unrecht" stützen und unmittelbar dem Gesetzgeber zuzurechnen sind. Nur dann, wenn staatliche Vollzugsorgane tätig wurden, die die allfällige Nichtbeachtung des Gemeinschaftsrechts hätten wirksam aufgreifen können, ist der Amtshaftungsweg zu beschreiten und die Zuständigkeit der (ordentlichen) Amtshaftungsgerichte gegeben.« — Einordnung: Eigener Satz: Staatshaftung wegen legislativen Unrechts gehört vor den VfGH, Staatshaftung wegen wirksam aufgreifbaren Vollzugsunrechts in den Amtshaftungsweg (`ordentlicherRechtsweg`, `staatshaftung_beispiele`). Die Rechtsprechung füllt die Wortlautmerkmale „im ordentlichen Rechtsweg auszutragen“; sie widerspricht dem Wortlaut nicht.
* Art. 137, OGH **RS0131400** (`ECLI:AT:OGH0002:2017:RS0131400`, 1Ob215/16y; 5Ob117/22z; 2022-07-14): »Der Verfassungsgerichtshof und die ordentlichen Gerichte können und dürfen nur innerhalb ihrer jeweiligen vom Gesetz angeordneten, aber auch begrenzten Zuständigkeit entscheiden. An die Abgrenzung der Zuständigkeit zwischen den ordentlichen Gerichten und dem Verfassungsgerichtshof knüpft die Frage nach der Zulässigkeit des Rechtswegs an.« — Einordnung: Allgemeiner Satz: Jedes der beiden Gerichte entscheidet nur innerhalb seiner Zuständigkeit; die Abgrenzung entscheidet über die Zulässigkeit des Rechtswegs. Das Modell prüft keine Gerichtszuständigkeit außerhalb des Art 137; der Satz geht über den Wortlaut nicht hinaus.
* Art. 137, OGH **RS0131401** (`ECLI:AT:OGH0002:2017:RS0131401`, 1Ob215/16y; 2017-03-16): »Bei einem auf Verstöße verschiedener Staatsgewalten, Behörden und/oder Gerichte gegründeten Staatshaftungsanspruch muss nach den geltenden Bestimmungen über die Zuständigkeit abgegrenzt werden, welcher Staatsgewalt das behauptete einzelne Fehlverhalten zuzurechnen ist; bei Zuordnung zum „Vollzug“ muss unterschieden werden, ob es sich um gegen Höchstgerichte gerichtete Vorwürfe oder um das Verhalten der Unterinstanzen handelt. Erst dann lässt sich beurteilen, ob das angerufene Gericht zur Beurteilung aller geltend gemachten Vorwürfe zuständig ist. Soweit seine Zuständigkeit – sei es auch nur für einzelne der behaupteten Verstöße, weil daraus abgeleitete Ansprüche eben in die Beurteilung eines anderen Gerichts fallen – überschritten ist, ist die Klage zurückzuweisen.« — Einordnung: Verfahrensregel zur Zurechnung mehrerer Vorwürfe auf verschiedene Staatsgewalten; nicht modelliert (die einzelne Zurechnung ist Tatfrage des Haftungsprozesses). Siehe `Haftungsgrund`.
* Art. 137, OGH **RS0110641** (`ECLI:AT:OGH0002:1998:RS0110641`, 1Ob213/98z; 7Ob110/08i; 2Ob92/11k; 2012-08-30): »Es handelt sich bei Art 137 B-VG um eine suppletorische Zuständigkeit, die dann nicht zum Tragen kommt, wenn die Entscheidung über einen vermögensrechtlichen Anspruch einem Gericht oder einer Verwaltungsbehörde obliegt. Nicht unter Art 137 B-VG fallen vermögensrechtliche Ansprüche, die im Bereich der Privatwirtschaftsverwaltung begründet wurden.« — Einordnung: Eigener Satz: Art 137 ist eine nachrangige („suppletorische“) Zuständigkeit; Ansprüche der Privatwirtschaftsverwaltung gehören nicht dazu (`vfghZustaendigMitRechtsprechung`, `privatwirtschaft_nicht_art137`). Das ergibt sich auch aus dem Wortlaut, denn solche Ansprüche sind im ordentlichen Rechtsweg auszutragen; die Rechtsprechung entscheidet damit die Wertung, die der Wortlaut offen lässt.
* Art. 137, OGH **RS0045583** (`ECLI:AT:OGH0002:1987:RS0045583`, 9ObA99/87; 4Ob8/09v; 2009-02-24): »Die Klage auf Liquidierung bereits bemessener öffentlich - rechtlicher Dienstbezüge gehört vor den VfGH. (Art 137 B-VG). Ein Landeslehrer hat sie gegen das die Diensthoheit ausübende Bundesland zu richten, mag auch die liquidierende Stelle (Zentralbesoldungsamt) namens des Bundes die Zahlung verweigert haben. VfGH vom 17.10.1957, A 2/57; Veröff: JBl 1958,69« — Einordnung: Anwendungsfall: Die Klage auf Auszahlung bereits bemessener öffentlich-rechtlicher Dienstbezüge ist eine Klage nach Art 137; nicht als eigene Regel modelliert (ein Beispiel für `imOrdentlichenRechtsweg = nein` und `durchBescheid = nein`).
* Art. 137, OGH **RS0123179** (`ECLI:AT:OGH0002:2008:RS0123179`, 1Ob228/07x; 2008-01-29): »Wird ein Staatshaftungsanspruch damit begründet, dass ein Bundesminister einen gemeinschaftsrechtswidrigen Gesetzesentwurf erstellt habe, der jedoch nicht Gesetz geworden sei, so sind dafür die ordentlichen Gerichte zuständig.« — Einordnung: Eigener Satz: Wird die Staatshaftung auf einen Gesetzesentwurf gestützt, der nicht Gesetz geworden ist, sind die ordentlichen Gerichte zuständig (`Haftungsgrund.gesetzesentwurfNichtGesetz`).
* Art. 137, OGH **RS0053861** (`ECLI:AT:OGH0002:1990:RS0053861`, 8Ob724/89; 1990-01-18): »Eine Klage nach Art 137 B-VG ist nur möglich, wenn nicht bereits ein rechtskräftiger Anspruch über den vermögensrechtlichen Anspruch vorliegt (VfSlg 2001).« — Einordnung: Eigener Satz: Die Klage nach Art 137 ist nur möglich, wenn der Anspruch noch nicht rechtskräftig entschieden ist (`vfghZustaendigMitRechtsprechung`, `rechtskraft_schliesst_klage_aus`). Der Wortlaut sagt das nicht; die Rechtsprechung ergänzt ihn um diese Schranke.
* Art. 138, OGH **RS0053672** (`ECLI:AT:OGH0002:1978:RS0053672`, 8Ob504/78; 6Ob99/25i; 2025-08-13): »Ein positiver Kompetenzkonflikt zwischen Gericht und Verwaltungsbehörde liegt dann vor, wenn beide Behörden die Entscheidung der gleichen Sache für sich in Anspruch nehmen.« — Einordnung: Eigener Satz: Ein positiver Kompetenzkonflikt liegt vor, wenn beide Stellen die Entscheidung der gleichen Sache für sich beanspruchen (`konfliktart`, `Konfliktart.positiv`). Der Wortlaut des Art 138 Abs 1 nennt den Begriff nicht.
* Art. 138, OGH **RS0036896** (`ECLI:AT:OGH0002:1955:RS0036896`, 1Ob100/55; 4Ob519/89; 1989-04-04): »Deklarativer Beschluß auf Unterbrechung des Verfahrens bei Antragstellung an den VfGH zur Lösung eines Kompetenzkonfliktes.« — Einordnung: Verfahrensfolge: Beschluss auf Unterbrechung des gerichtlichen Verfahrens bei Antragstellung an den VfGH ist deklarativ (`verfahrenUnterbrochen`).
* Art. 138, OGH **RS0045658** (`ECLI:AT:OGH0002:1984:RS0045658`, 6Ob791/83; 1984-01-19): »Die Verneinung der Zuständigkeit durch die Agrarbehörde hat auf die Frage der Zulässigkeit des Rechtsweges keinen Einfluß, sondern hat allenfalls einen negativen Kompetenzkonflikt zur Folge, über den über Parteienantrag der VfGH zu entscheiden hat.« — Einordnung: Eigener Satz: Verneinen beide Stellen ihre Zuständigkeit, liegt ein negativer Kompetenzkonflikt vor, über den der VfGH auf Parteienantrag entscheidet (`Konfliktart.negativ`, `konfliktart_beispiele`). Die Verneinung allein berührt die Zulässigkeit des Rechtsweges nicht.
* Art. 138, OGH **RS0053665** (`ECLI:AT:OGH0002:1980:RS0053665`, 1Ob645/80; 1980-08-27): »Das Einlangen der Mitteilung einer Partei über einen von ihr an den VfGH gestellten Antrag auf Entscheidung eines von ihr behaupteten Kompetenzkonflikts unterbricht das anhängige gerichtliche Verfahren. Die Prüfung der Frage, ob überhaupt ein Kompetenzkonflikt vorliegt und ob die Voraussetzungen für die Anrufung des VfGH gegeben sind, hat dem VfGH vorbehalten zu bleiben.« — Einordnung: Eigener Satz: Das Einlangen der Mitteilung über den Antrag an den VfGH unterbricht das gerichtliche Verfahren; ob ein Kompetenzkonflikt vorliegt, prüft allein der VfGH (`verfahrenUnterbrochen`, `unterbrechung_beispiele`).
* Art. 138, OGH **RS0053669** (`ECLI:AT:OGH0002:1978:RS0053669`, 8Ob504/78; 1978-05-17): »Ob ein Kompetenzkonflikt vorliegt, muß nach dem Parteienbegehren beurteilt werden. Dazu ist nicht nur der Wortlaut des Sachantrages, sondern auch der vorgebrachte Tatbestand zu berücksichtigen und es muß geprüft werden, ob der geltend gemachte Anspruch derselbe ist. Das kann nur dann angenommen werden, wenn das Begehren auf den gleichen Gegenstand gerichtet ist und in beiden Fällen aus dem selben Sachverhalt abgeleitet wird. Für die Beurteilung der Identität der Sache sind also die behaupteten Tatsachen und daraus abgeleitete Begehren entscheidend.« — Einordnung: Eigener Satz: Ob ein Kompetenzkonflikt vorliegt, richtet sich nach dem Parteienbegehren; dieselbe Sache liegt vor, wenn das Begehren auf den gleichen Gegenstand gerichtet ist und in beiden Fällen aus demselben Sachverhalt abgeleitet wird (`identischeSache`, `identitaet_beide_noetig`).
* Art. 140a, OGH **RS0134325** (`ECLI:AT:OGH0002:2023:RS0134325`, 8Ob8/23v; 2023-02-23): »Ein beim Verfassungsgerichtshof eingeleitetes Normprüfungsverfahren schließt eine weitere Entscheidung im Verfahren aus, wenn der Normprüfantrag für die Entscheidung präjudiziell sein könnte, nicht aber wenn sich die Entscheidung auf eine nicht vom Normprüfungsverfahren betroffene Rechtsgrundlage stützt.« — Einordnung: Eigener Satz zum Normprüfungsverfahren: Ein beim VfGH eingeleitetes Normprüfungsverfahren schließt eine weitere Entscheidung aus, wenn der Normprüfantrag präjudiziell sein könnte, nicht aber, wenn sich die Entscheidung auf eine nicht betroffene Rechtsgrundlage stützt (`weitereEntscheidungAusgeschlossen`). Das RIS verzeichnet den Satz unter Art 140a; er betrifft das Normprüfungsverfahren allgemein, nicht eine Besonderheit der Staatsverträge.

## Spannungen

Keine belegten Spannungen: Die gelesenen Rechtssätze füllen Wortlautmerkmale (Rechtsweg, Kompetenzkonflikt) oder nennen Schranken (Rechtskraft, Privatwirtschaftsverwaltung), die der Wortlaut nicht ausschließt; ein belegtes Auseinandergehen von Wortlaut und Rechtsprechung liegt nicht vor.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob „Gerichte“ in Art 138 Abs 1 Z 1 die Verwaltungsgerichte und den VfGH einschließt, sagt der Text nicht ausdrücklich; Z 2 nennt sie gesondert. Das Modell liest Z 1 weit (jedes Gericht gegen eine Verwaltungsbehörde); für Paarungen, die keine Ziffer nennt (zwei ordentliche Gerichte, zwei Verwaltungsbehörden, Bund gegen Gemeinde), liefert `kompetenzkonfliktZustaendig` `offen`, nie `nein` (`kompetenzkonflikt_beispiele`).
* Ob „ein Viertel“ eine Mindestzahl ist, sagt der Text nicht; das Modell nimmt die kleinste ganze Zahl, die ein Viertel erreicht (bei 183 Mitgliedern 46, `viertel_grenzen`). Wessen Mitglieder in Art 138b Abs 1 Z 3, 4 und 5 („seiner Mitglieder“; bei Z 1 und 2 sind es die des Nationalrates) gemeint sind, die des Untersuchungsausschusses oder des Nationalrates, sagt der Text nicht: `antragsberechtigt138b` rechnet dort das Viertel des Ausschusses (nach dem Satzbau, in dem „seiner“ auf den Untersuchungsausschuss zurückgeht) und lässt das Viertel des Nationalrates `offen` (`z4_lesarten`).
* Wann die Frist nach Art 140a Z 1 beginnt (am Tag der Kundmachung oder mit Ablauf dieses Tages), sagt der Text nicht; am Tag, der genau zwei beziehungsweise ein Jahr nach der Kundmachung liegt, gehen die Lesarten verschieden aus, und `fristHoechstdauer` liefert dort `offen` (`frist_grenzen`).
* Ob der letzte Tag der gesetzten Frist noch zur Anwendung berechtigt, ist als Eingabe festgelegt (`letzterTag` der Frist ist der letzte Anwendungstag); das Gesetz sagt nur, dass der VfGH eine „Frist“ bestimmt.

**Befunde zu den Rechenregeln:**
* **Feststehend schlägt offen bei der Klage (`art137_ausschluss_schlaegt_offen`):** Steht fest, dass der Anspruch im ordentlichen Rechtsweg auszutragen ist (`ja`), ist die Klage nach Art 137 unzulässig, auch wenn der Gegner oder das Bescheidmerkmal offen sind.
* **Die Rechtsprechung schließt, was der Wortlaut offen lässt (`privatwirtschaft_nicht_art137`):** Bei offenem Rechtsweg liefert der Wortlaut `offen`; ist der Anspruch der Privatwirtschaftsverwaltung zuzuordnen, ist die Klage unzulässig (RS0110641).
* **Rechtskraft sperrt die Klage (`rechtskraft_schliesst_klage_aus`):** ein rechtskräftig entschiedener Anspruch kann nicht Gegenstand einer Klage nach Art 137 sein (RS0053861).
* **Zwei Konfliktarten (`konfliktart_beispiele`):** beanspruchen beide Stellen die Sache: positiv; verneinen beide: negativ; nur eine: kein Kompetenzkonflikt; ohne Identität der Sache: keiner (RS0053672, RS0045658, RS0053669).
* **Das Viertel ist beidseitig geprüft (`viertel_grenzen`):** 46 von 183 sind ein Viertel, 45 nicht.
* **Der Staatsvertrag ist nach zwei Jahren oder einem Jahr nicht mehr anzuwenden (`frist_grenzen`):** Höchstdauer zwei Jahre bei politischen, gesetzändernden und gesetzesergänzenden Verträgen und bei Verträgen zur Änderung der Unionsgrundlagen, sonst ein Jahr.
* **Die Außerkraftsetzung der Erfüllungsanordnung ist nicht fristfähig (`erfuellungsanordnung_nicht_verlaengert`):** Z 1 lässt eine Frist für die Anwendung des Staatsvertrages zu, Z 2 nicht; die Anordnung der Erfüllung durch Verordnung oder Gesetz tritt mit Ablauf des Kundmachungstages außer Kraft.

**Annahmen:** (1) Die Zahl der Mitglieder des Nationalrates ist 183 (`Verfassungsgesetz.mitglieder`). (2) Rechtsweg, Bescheidzuständigkeit und Privatwirtschaftsverwaltung sind Wertungen (Eingabe, `offen` als Voreinstellung des Aufrufers); der Gegner „anderer“ als die genannten Gebietskörperschaften ist `offen`. (3) „Ein Viertel“ ist die kleinste ganze Zahl `n` mit `gesamt ≤ 4 * n`. (4) Die Fristen nach Art 140a Z 1 laufen vom Tag der Kundmachung (`Datum.plusJahre`, Klemmregel für den 29. Februar). (5) Die Unterbrechung nach RS0053665 nehmen wir als Folge der Mitteilung; Tatsachen des Einzelfalls (Zeitpunkt) sind nicht modelliert.

**Mutationstest** (`tools/mutiere.py`): 148 Mutanten, 145 gültig, 141 getötet, 4 überlebt, 3 ungültig. Überlebt haben ein Operandentausch in der symmetrischen Verknüpfung `Wertung.und` bei `vfghZustaendigArt137` und drei Argumenttausche in `kompetenzkonfliktZustaendig`; alle vier sind gleichwertig (`Wertung.und` ist vertauschbar, die Ziffern 1 bis 3 sind in beide Richtungen gleich, bewiesen durch `kompetenzkonflikt_symmetrisch`). Die Sätze `anwendung_grenzen` und `erfuellungsanordnung_nicht_verlaengert` brach kein Werkzeugmutant, weil das Werkzeug an `nochAnzuwenden` und `erfuellungsanordnungWirksam` keinen gültigen Mutanten erzeugt; die eigenen Mutanten `heute.lt kundmachung` in beiden Definitionen brechen sie (Übersetzungsfehler im Beweis).

## Nicht modelliert

* @nicht-modelliert art139a/t1: Verweis „Art. 139 ist sinngemäß anzuwenden“; der Inhalt steht in Art 139 (Verordnungsprüfung), der nicht Teil dieses Pakets ist; es gibt hier keine eigene Zahl, Frist oder Ausnahme
* @nicht-modelliert art140a/t1/satz2: Verweis auf Art 140 und Art 139 „sinngemäß“ mit den Maßgaben der Z 1 und Z 2; die Unterscheidung, welcher Artikel für welche Staatsvertragsart gilt, ist in `anwendbareArt` modelliert, die Maßgaben in `fristHoechstdauer` und `nochAnzuwenden`; der Satz selbst ist nur Einleitung der beiden Ziffern

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 137, 138, 138a, 138b, 139a, 140a B-VG: Zuständigkeit des VfGH für vermögensrechtliche Ansprüche, Kompetenzkonflikte, Feststellungen, Viertelanträge, Fristen und Wirkung von Erkenntnissen | `vfghZustaendigArt137`, `kompetenzkonflikt_symmetrisch`, `antragsberechtigt138b`, `fristHoechstdauer`

namespace AustrianLawLean.BVG.VfGHZustaendigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Klage auf vermögensrechtliche Ansprüche (Art 137) -/

/-- Gegner des Anspruchs (Art 137: Bund, Länder, Gemeinden, Gemeindeverbände). -/
inductive Anspruchsgegner where
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Eine Gemeinde. -/
  | gemeinde
  /-- Ein Gemeindeverband. -/
  | gemeindeverband
  /-- Ein anderer Rechtsträger; Art 137 nennt ihn nicht. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ist der Gegner einer der genannten Gebietskörperschaften? Ein anderer Rechtsträger ist `offen`: der Text nennt ihn nicht. -/
def gegnerGenannt : Anspruchsgegner → Wertung
  | .anderer => .offen
  | _ => .ja

/-- Art 137: Der VfGH erkennt über vermögensrechtliche Ansprüche gegen Bund, Länder, Gemeinden und Gemeindeverbände, die
    weder im ordentlichen Rechtsweg auszutragen noch durch Bescheid einer Verwaltungsbehörde zu erledigen sind. Kleene-
    Verknüpfung: Ein feststehender Ausschluss (kein vermögensrechtlicher Anspruch, Rechtsweg oder Bescheid steht fest)
    schlägt offene Merkmale.
    @key art137/t1 -/
def vfghZustaendigArt137 (gegner : Anspruchsgegner) (vermoegensrechtlich : Bool)
    (imOrdentlichenRechtsweg durchBescheid : Wertung) : Wertung :=
  Wertung.und (gegnerGenannt gegner)
    (Wertung.und (Wertung.ofBool vermoegensrechtlich)
      (Wertung.und (Wertung.nicht imOrdentlichenRechtsweg) (Wertung.nicht durchBescheid)))

/-- Beide Seiten und der Offen-Ausgang: Zuständig, wenn alle Merkmale erfüllt sind; unzuständig bei Rechtsweg, Bescheid oder
    fehlender Vermögensrechtlichkeit; offen, wenn ein Merkmal offen und keines ausschließend ist. -/
theorem art137_beispiele :
    vfghZustaendigArt137 .bund true .nein .nein = .ja ∧
    vfghZustaendigArt137 .gemeindeverband true .nein .nein = .ja ∧
    vfghZustaendigArt137 .land true .ja .nein = .nein ∧
    vfghZustaendigArt137 .gemeinde true .nein .ja = .nein ∧
    vfghZustaendigArt137 .bund false .nein .nein = .nein ∧
    vfghZustaendigArt137 .bund true .offen .nein = .offen ∧
    vfghZustaendigArt137 .bund true .nein .offen = .offen ∧
    vfghZustaendigArt137 .anderer true .nein .nein = .offen := by
  decide

/-- Feststehend schlägt offen: Ein feststehender Ausschluss macht die Klage unzulässig, auch wenn der Gegner (ein anderer
    Rechtsträger) offen ist. -/
theorem art137_ausschluss_schlaegt_offen (bescheid : Wertung) :
    vfghZustaendigArt137 .anderer true .ja bescheid = .nein ∧
    vfghZustaendigArt137 .anderer true .offen .ja = .nein ∧
    vfghZustaendigArt137 .anderer false .offen .offen = .nein := by
  refine ⟨?_, ?_, ?_⟩ <;> cases bescheid <;> decide

/-- Grund der Staatshaftung (Rechtsprechung zu Art 137: RS0119570, RS0123179). -/
inductive Haftungsgrund where
  /-- Legislatives Unrecht, das unmittelbar dem Gesetzgeber zuzurechnen ist (RS0119570). -/
  | legislativesUnrecht
  /-- Staatliche Vollzugsorgane wurden tätig und hätten die allfällige Nichtbeachtung des Gemeinschaftsrechts wirksam
      aufgreifen können (RS0119570). -/
  | vollzugWirksamAufgreifbar
  /-- Der Anspruch wird auf einen Gesetzesentwurf gestützt, der nicht Gesetz geworden ist (RS0123179). -/
  | gesetzesentwurfNichtGesetz
  deriving DecidableEq, Repr

/-- Ist der Staatshaftungsanspruch im ordentlichen Rechtsweg auszutragen? Nach RS0119570 entscheidet über legislatives
    Unrecht der VfGH (`nein`), über wirksam aufgreifbares Vollzugsunrecht der Amtshaftungsweg (`ja`); nach RS0123179
    sind für Gesetzesentwürfe die ordentlichen Gerichte zuständig (`ja`). Das ist Rechtsprechung, nicht Wortlaut.
    @key art137/t1 -/
def ordentlicherRechtsweg : Haftungsgrund → Wertung
  | .legislativesUnrecht => .nein
  | .vollzugWirksamAufgreifbar => .ja
  | .gesetzesentwurfNichtGesetz => .ja

/-- Zuständigkeit des VfGH für einen Staatshaftungsanspruch gegen die genannten Gebietskörperschaften: Art 137 mit dem
    Rechtsweg nach der Rechtsprechung (Bescheid ist hier nicht im Spiel).
    @key art137/t1 -/
def staatshaftungVfGH (gegner : Anspruchsgegner) (grund : Haftungsgrund) : Wertung :=
  vfghZustaendigArt137 gegner true (ordentlicherRechtsweg grund) .nein

/-- Alle drei Haftungsgründe: nur das legislative Unrecht gehört vor den VfGH (RS0119570, RS0123179). -/
theorem staatshaftung_beispiele :
    staatshaftungVfGH .bund .legislativesUnrecht = .ja ∧
    staatshaftungVfGH .land .legislativesUnrecht = .ja ∧
    staatshaftungVfGH .bund .vollzugWirksamAufgreifbar = .nein ∧
    staatshaftungVfGH .bund .gesetzesentwurfNichtGesetz = .nein := by
  decide

/-- Art 137 mit den Schranken der Rechtsprechung: Ansprüche der Privatwirtschaftsverwaltung gehören nicht zu Art 137
    (RS0110641), und ein bereits rechtskräftig entschiedener Anspruch kann nicht mehr geklagt werden (RS0053861).
    Beides sind feststehende Ausschlüsse, die offene Wortlautmerkmale schlagen.
    @key art137/t1 -/
def vfghZustaendigMitRechtsprechung (gegner : Anspruchsgegner) (vermoegensrechtlich : Bool)
    (privatwirtschaftsverwaltung imOrdentlichenRechtsweg durchBescheid : Wertung) (rechtskraeftigEntschieden : Bool) :
    Wertung :=
  Wertung.und (Wertung.nicht privatwirtschaftsverwaltung)
    (Wertung.und (Wertung.nicht (Wertung.ofBool rechtskraeftigEntschieden))
      (vfghZustaendigArt137 gegner vermoegensrechtlich imOrdentlichenRechtsweg durchBescheid))

/-- RS0110641: Bei offenem Rechtsweg liefert der Wortlaut allein `offen`; gehört der Anspruch zur Privatwirtschafts-
    verwaltung, ist die Klage unzulässig. Ist er es feststehend nicht (`nein`), bleibt das Ergebnis des Wortlauts. -/
theorem privatwirtschaft_nicht_art137 :
    vfghZustaendigArt137 .bund true .offen .nein = .offen ∧
    vfghZustaendigMitRechtsprechung .bund true .ja .offen .nein false = .nein ∧
    vfghZustaendigMitRechtsprechung .bund true .nein .nein .nein false = .ja ∧
    vfghZustaendigMitRechtsprechung .bund true .offen .offen .nein false = .offen := by
  decide

/-- RS0053861: Ein rechtskräftig entschiedener Anspruch schließt die Klage aus, auch wenn alle Wortlautmerkmale erfüllt sind. -/
theorem rechtskraft_schliesst_klage_aus :
    vfghZustaendigMitRechtsprechung .bund true .nein .nein .nein true = .nein ∧
    vfghZustaendigMitRechtsprechung .bund true .nein .nein .nein false = .ja := by
  decide

/-! ## Kompetenzkonflikte (Art 138 Abs 1) -/

/-- Die Beteiligten eines Kompetenzkonflikts (Art 138 Abs 1). Die Länder sind durch eine Kennung unterschieden. -/
inductive Konfliktpartei where
  /-- Ein ordentliches Gericht. -/
  | ordentlichesGericht
  /-- Ein Verwaltungsgericht. -/
  | verwaltungsgericht
  /-- Der Verwaltungsgerichtshof. -/
  | verwaltungsgerichtshof
  /-- Der Verfassungsgerichtshof selbst. -/
  | verfassungsgerichtshof
  /-- Eine Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  /-- Der Bund. -/
  | bund
  /-- Ein Land (Kennung unterscheidet die Länder). -/
  | land (kennung : Nat)
  deriving DecidableEq, Repr

/-- Ist die Partei ein Gericht? -/
def istGericht : Konfliktpartei → Bool
  | .ordentlichesGericht => true
  | .verwaltungsgericht => true
  | .verwaltungsgerichtshof => true
  | .verfassungsgerichtshof => true
  | _ => false

/-- Art 138 Abs 1 Z 1: Kompetenzkonflikt „zwischen Gerichten und Verwaltungsbehörden“.
    @key art138/abs1/z1 -/
def konfliktZ1 (a b : Konfliktpartei) : Bool :=
  (istGericht a && b == .verwaltungsbehoerde) || (a == .verwaltungsbehoerde && istGericht b)

/-- Art 138 Abs 1 Z 2: „zwischen ordentlichen Gerichten und Verwaltungsgerichten oder dem Verwaltungsgerichtshof sowie
    zwischen dem Verfassungsgerichtshof selbst und allen anderen Gerichten“.
    @key art138/abs1/z2 -/
def konfliktZ2 (a b : Konfliktpartei) : Bool :=
  (a == .ordentlichesGericht && (b == .verwaltungsgericht || b == .verwaltungsgerichtshof)) ||
  (b == .ordentlichesGericht && (a == .verwaltungsgericht || a == .verwaltungsgerichtshof)) ||
  (a == .verfassungsgerichtshof && istGericht b && b != .verfassungsgerichtshof) ||
  (b == .verfassungsgerichtshof && istGericht a && a != .verfassungsgerichtshof)

/-- Art 138 Abs 1 Z 3: „zwischen dem Bund und einem Land oder zwischen den Ländern untereinander“; zwei verschiedene
    Länder (dasselbe Land mit sich selbst ist kein Konflikt zwischen Ländern).
    @key art138/abs1/z3 -/
def konfliktZ3 (a b : Konfliktpartei) : Bool :=
  match a, b with
  | .bund, .land _ => true
  | .land _, .bund => true
  | .land n, .land m => n != m
  | _, _ => false

/-- Art 138 Abs 1 Satz 1: Der VfGH erkennt über Kompetenzkonflikte, die eine der Ziffern 1 bis 3 nennt. Ist keine Ziffer
    einschlägig, sagt der Text nichts (`offen`, nie `nein`); die Ziffern sind keine ausdrücklich abschließende
    Aufzählung.
    @key art138/abs1/satz1 -/
def kompetenzkonfliktZustaendig (a b : Konfliktpartei) : Wertung :=
  if konfliktZ1 a b || konfliktZ2 a b || konfliktZ3 a b then .ja else .offen

/-- Alle Ziffern in beiden Richtungen, die Ausnahme des gleichen Landes und die ungenannten Paarungen. -/
theorem kompetenzkonflikt_beispiele :
    kompetenzkonfliktZustaendig .ordentlichesGericht .verwaltungsbehoerde = .ja ∧
    kompetenzkonfliktZustaendig .verfassungsgerichtshof .verwaltungsbehoerde = .ja ∧
    kompetenzkonfliktZustaendig .verwaltungsbehoerde .verfassungsgerichtshof = .ja ∧
    kompetenzkonfliktZustaendig .verwaltungsbehoerde .verwaltungsgericht = .ja ∧
    kompetenzkonfliktZustaendig .ordentlichesGericht .verwaltungsgericht = .ja ∧
    kompetenzkonfliktZustaendig .verwaltungsgerichtshof .ordentlichesGericht = .ja ∧
    kompetenzkonfliktZustaendig .verfassungsgerichtshof .verwaltungsgerichtshof = .ja ∧
    kompetenzkonfliktZustaendig .ordentlichesGericht .verfassungsgerichtshof = .ja ∧
    kompetenzkonfliktZustaendig .bund (.land 1) = .ja ∧
    kompetenzkonfliktZustaendig (.land 2) .bund = .ja ∧
    kompetenzkonfliktZustaendig (.land 1) (.land 2) = .ja ∧
    kompetenzkonfliktZustaendig (.land 1) (.land 1) = .offen ∧
    kompetenzkonfliktZustaendig .ordentlichesGericht .ordentlichesGericht = .offen ∧
    kompetenzkonfliktZustaendig .verwaltungsbehoerde .verwaltungsbehoerde = .offen ∧
    kompetenzkonfliktZustaendig .verwaltungsgericht .verwaltungsgerichtshof = .offen ∧
    kompetenzkonfliktZustaendig .verfassungsgerichtshof .verfassungsgerichtshof = .offen := by
  decide

/-- Der Kompetenzkonflikt ist symmetrisch: Die Reihenfolge der Beteiligten spielt keine Rolle. -/
theorem kompetenzkonflikt_symmetrisch (a b : Konfliktpartei) :
    kompetenzkonfliktZustaendig a b = kompetenzkonfliktZustaendig b a := by
  cases a <;> cases b <;> try rfl
  rename_i n m
  unfold kompetenzkonfliktZustaendig konfliktZ1 konfliktZ2 konfliktZ3
  by_cases h : n = m
  · simp [h, istGericht]
  · simp [h, istGericht, Ne.symm h]

/-- Art der Konfliktlage nach der Rechtsprechung. -/
inductive Konfliktart where
  /-- Beide Stellen beanspruchen die Entscheidung der gleichen Sache (RS0053672). -/
  | positiv
  /-- Beide Stellen verneinen ihre Zuständigkeit (RS0045658). -/
  | negativ
  /-- Kein Kompetenzkonflikt: nur eine Stelle beansprucht die Sache oder die Sachen sind nicht identisch. -/
  | keiner
  deriving DecidableEq, Repr

/-- RS0053669: Dieselbe Sache liegt vor, wenn das Begehren auf den gleichen Gegenstand gerichtet ist und in beiden
    Fällen aus demselben Sachverhalt abgeleitet wird. Beides ist nötig. -/
def identischeSache (gleicherGegenstand gleicherSachverhalt : Bool) : Bool := gleicherGegenstand && gleicherSachverhalt

/-- Beides nötig: ohne gleichen Gegenstand oder ohne gleichen Sachverhalt keine identische Sache. -/
theorem identitaet_beide_noetig :
    identischeSache true true = true ∧ identischeSache true false = false ∧ identischeSache false true = false ∧
    identischeSache false false = false := by
  decide

/-- RS0053672 und RS0045658: Bei identischer Sache ist der Konflikt positiv, wenn beide die Sache beanspruchen, negativ,
    wenn beide ihre Zuständigkeit verneinen; beansprucht nur eine Stelle die Sache, gibt es keinen Kompetenzkonflikt.
    @key art138/abs1/satz1 -/
def konfliktart (identisch : Bool) (aBeansprucht bBeansprucht : Bool) : Konfliktart :=
  if !identisch then .keiner
  else if aBeansprucht && bBeansprucht then .positiv
  else if !aBeansprucht && !bBeansprucht then .negativ
  else .keiner

/-- Alle Ausgänge in beiden Richtungen. -/
theorem konfliktart_beispiele :
    konfliktart true true true = .positiv ∧ konfliktart true false false = .negativ ∧
    konfliktart true true false = .keiner ∧ konfliktart true false true = .keiner ∧
    konfliktart false true true = .keiner ∧ konfliktart false false false = .keiner := by
  decide

/-- RS0053665 und RS0036896: Das Einlangen der Mitteilung über den Antrag an den VfGH unterbricht das gerichtliche
    Verfahren. Ohne Mitteilung sagt die Rechtsprechung nichts (`offen`, nicht `nein`).
    @key art138/abs1/satz1 -/
def verfahrenUnterbrochen (mitteilungEingelangt : Bool) : Wertung :=
  if mitteilungEingelangt then .ja else .offen

/-- Beide Seiten. -/
theorem unterbrechung_beispiele : verfahrenUnterbrochen true = .ja ∧ verfahrenUnterbrochen false = .offen := by
  decide

/-! ## Feststellung der Zuständigkeit (Art 138 Abs 2) -/

/-- Wer stellt den Antrag (Art 138 Abs 2, Art 138a)? -/
inductive Antragsteller where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Eine Landesregierung. -/
  | landesregierung
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Gegenstand der Feststellung nach Art 138 Abs 2: Akt der Gesetzgebung oder Vollziehung. -/
inductive Akt where
  /-- Ein Akt der Gesetzgebung. -/
  | gesetzgebung
  /-- Ein Akt der Vollziehung. -/
  | vollziehung
  /-- Ein anderer Akt (etwa der Gerichtsbarkeit); Art 138 Abs 2 nennt ihn nicht. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 138 Abs 2: Der VfGH stellt auf Antrag der Bundesregierung oder einer Landesregierung fest, ob ein Akt der
    Gesetzgebung oder Vollziehung in die Zuständigkeit des Bundes oder der Länder fällt. Andere Antragsteller oder
    andere Akte nennt der Text nicht: `offen`.
    @key art138/abs2 -/
def feststellungZustaendigkeit : Antragsteller → Akt → Wertung
  | .andere, _ => .offen
  | _, .anderer => .offen
  | _, _ => .ja

/-- Beide Antragsteller, beide Akte und die ungenannten Fälle. -/
theorem feststellung_beispiele :
    feststellungZustaendigkeit .bundesregierung .gesetzgebung = .ja ∧
    feststellungZustaendigkeit .landesregierung .vollziehung = .ja ∧
    feststellungZustaendigkeit .andere .gesetzgebung = .offen ∧
    feststellungZustaendigkeit .bundesregierung .anderer = .offen := by
  decide

/-! ## Vereinbarungen nach Art 15a (Art 138a) -/

/-- Art der Vereinbarung nach Art 15a: Bund und Länder (Abs 1) oder Länder untereinander (Abs 2). -/
inductive Vereinbarungsart where
  /-- Vereinbarung zwischen Bund und Ländern (Art 15a Abs 1). -/
  | bundLand
  /-- Vereinbarung der Länder untereinander (Art 15a Abs 2). -/
  | landLand
  deriving DecidableEq, Repr

/-- Antragsteller nach Art 138a. -/
inductive Antragsteller138a where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Eine Landesregierung; `beteiligt` sagt, ob das Land an der Vereinbarung beteiligt ist. -/
  | landesregierung (beteiligt : Bool)
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Was festgestellt werden soll. -/
inductive Gegenstand138a where
  /-- Das Vorliegen einer Vereinbarung nach Art 15a. -/
  | vorliegen
  /-- Die Erfüllung der Verpflichtungen, soweit es sich nicht um vermögensrechtliche Ansprüche handelt. -/
  | erfuellungNichtVermoegensrechtlich
  /-- Die Erfüllung vermögensrechtlicher Ansprüche (Klage nach Art 137, nicht Art 138a). -/
  | erfuellungVermoegensrechtlich
  deriving DecidableEq, Repr

/-- Ist der Antragsteller in Art 138a genannt? Abs 1 (Bund-Land): Bundesregierung oder beteiligte Landesregierung;
    Abs 2 (Land-Land): nur eine beteiligte Landesregierung. Eine nicht beteiligte Landesregierung erfüllt das Merkmal
    „beteiligt“ nicht (`nein`); die Bundesregierung bei Abs 2 und andere Stellen nennt der Text nicht (`offen`).
    @key art138a/abs1
    @key art138a/abs2 -/
def antragstellerGenannt : Vereinbarungsart → Antragsteller138a → Wertung
  | .bundLand, .bundesregierung => .ja
  | .bundLand, .landesregierung b => Wertung.ofBool b
  | .landLand, .landesregierung b => Wertung.ofBool b
  | _, _ => .offen

/-- Art 138a: Feststellung auf Antrag. Bei Abs 2 nur, wenn die Vereinbarung die Feststellung vorsieht
    (`imVertragVorgesehen`); bei Abs 1 entfällt dieses Merkmal. Die Erfüllung vermögensrechtlicher Ansprüche gehört nicht
    hierher (`nein`; dort gilt Art 137).
    @key art138a/abs1
    @key art138a/abs2 -/
def feststellung138a (v : Vereinbarungsart) (a : Antragsteller138a) (imVertragVorgesehen : Bool)
    (g : Gegenstand138a) : Wertung :=
  Wertung.und (antragstellerGenannt v a)
    (Wertung.und (match v with | .bundLand => .ja | .landLand => Wertung.ofBool imVertragVorgesehen)
      (match g with
        | .vorliegen => .ja
        | .erfuellungNichtVermoegensrechtlich => .ja
        | .erfuellungVermoegensrechtlich => .nein))

/-- Abs 1 beidseitig (Bundesregierung, beteiligte und unbeteiligte Landesregierung), Abs 2 mit und ohne Vorsehen in der
    Vereinbarung, die vermögensrechtliche Erfüllung und die ungenannten Antragsteller. -/
theorem feststellung138a_beispiele :
    feststellung138a .bundLand .bundesregierung false .vorliegen = .ja ∧
    feststellung138a .bundLand (.landesregierung true) false .erfuellungNichtVermoegensrechtlich = .ja ∧
    feststellung138a .bundLand (.landesregierung false) false .vorliegen = .nein ∧
    feststellung138a .landLand (.landesregierung true) true .vorliegen = .ja ∧
    feststellung138a .landLand (.landesregierung true) false .vorliegen = .nein ∧
    feststellung138a .landLand (.landesregierung false) true .vorliegen = .nein ∧
    feststellung138a .landLand .bundesregierung true .vorliegen = .offen ∧
    feststellung138a .landLand .bundesregierung false .vorliegen = .nein ∧
    feststellung138a .bundLand .bundesregierung false .erfuellungVermoegensrechtlich = .nein ∧
    feststellung138a .bundLand .andere false .vorliegen = .offen := by
  decide

/-! ## Untersuchungsausschuss des Nationalrates (Art 138b) -/

/-- Ein Viertel der Mitglieder: `n` Mitglieder von `gesamt` sind ein Viertel, wenn `gesamt ≤ 4 * n`. -/
def viertelErreicht (gesamt n : Nat) : Bool := decide (gesamt ≤ 4 * n)

/-- Ein Viertel der Mitglieder des Nationalrates: 46 von 183 (Art 138b Abs 1 Z 1 und 2). -/
def viertelNationalrat (n : Nat) : Bool := viertelErreicht Verfassungsgesetz.mitglieder n

/-- Beidseitig: 46 Mitglieder sind ein Viertel von 183, 45 nicht; 4 von 15 sind eins, 3 nicht; null nie (bei
    mindestens einem Mitglied). -/
theorem viertel_grenzen :
    viertelNationalrat 46 = true ∧ viertelNationalrat 45 = false ∧ viertelNationalrat 183 = true ∧
    viertelNationalrat 0 = false ∧ viertelErreicht 15 4 = true ∧ viertelErreicht 15 3 = false ∧
    viertelErreicht 4 1 = true ∧ viertelErreicht 4 0 = false := by
  decide

/-- Das Verfahren nach Art 138b Abs 1 Z 1 bis 6 (Z 7 ist die Beschwerde, `beschwerdeZ7`). -/
inductive Verfahren138b where
  /-- Z 1: Anfechtung von Beschlüssen des Geschäftsordnungsausschusses über die Unzulässigkeit eines Verlangens. -/
  | z1
  /-- Z 2: hinreichender Umfang grundsätzlicher Beweisbeschlüsse. -/
  | z2
  /-- Z 3: Rechtmäßigkeit des Beschlusses zum sachlichen Zusammenhang weiterer Beweise. -/
  | z3
  /-- Z 4: Meinungsverschiedenheiten über die Informationspflicht. -/
  | z4
  /-- Z 5: Rechtmäßigkeit des Beschlusses zum sachlichen Zusammenhang einer Ladung. -/
  | z5
  /-- Z 6: Meinungsverschiedenheiten mit dem Bundesminister für Justiz über eine Vereinbarung. -/
  | z6
  deriving DecidableEq, Repr

/-- Antragsteller in Art 138b Abs 1 Z 1 bis 6. -/
inductive Antragsteller138b where
  /-- `n` Mitglieder des Nationalrates (unterstützen das Verlangen). -/
  | mitgliederNationalrat (n : Nat)
  /-- Der Untersuchungsausschuss selbst. -/
  | untersuchungsausschuss
  /-- `n` von `gesamt` Mitgliedern des Untersuchungsausschusses. -/
  | mitgliederAusschuss (n gesamt : Nat)
  /-- Das informationspflichtige Organ. -/
  | informationspflichtigesOrgan
  /-- Der Bundesminister für Justiz. -/
  | justizminister
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 138b Abs 1 Z 1 bis 6: Wer darf den Antrag stellen? Z 1 und 2: ein Viertel der Mitglieder des Nationalrates
    (Z 2 verweist auf Z 1). Z 3 und 5: das Verlangen stützende Viertel „seiner Mitglieder“, nach dem Satzbau („Beschlusses
    eines Untersuchungsausschusses … Verlangens eines Viertels seiner Mitglieder“) die Mitglieder des Ausschusses (Lesart;
    ein Viertel des Nationalrates ist dort `offen`). Z 4: der Untersuchungsausschuss, ein Viertel „seiner Mitglieder“
    (Lesart wie Z 3: des Ausschusses; ein Viertel des Nationalrates ist hier `offen`) oder das informationspflichtige Organ. Z 6: der Untersuchungsausschuss oder der Bundesminister für Justiz. Wer nicht genannt
    ist, ist `offen`; wer genannt ist, aber das Quorum verfehlt, `nein`.
    @key art138b/abs1/z1
    @key art138b/abs1/z2
    @key art138b/abs1/z3
    @key art138b/abs1/z4
    @key art138b/abs1/z5
    @key art138b/abs1/z6
    @key art138b/abs1/satz1 -/
def antragsberechtigt138b : Verfahren138b → Antragsteller138b → Wertung
  | .z1, .mitgliederNationalrat n => Wertung.ofBool (viertelNationalrat n)
  | .z2, .mitgliederNationalrat n => Wertung.ofBool (viertelNationalrat n)
  | .z3, .mitgliederAusschuss n gesamt => Wertung.ofBool (viertelErreicht gesamt n)
  | .z5, .mitgliederAusschuss n gesamt => Wertung.ofBool (viertelErreicht gesamt n)
  | .z4, .untersuchungsausschuss => .ja
  | .z4, .mitgliederAusschuss n gesamt => Wertung.ofBool (viertelErreicht gesamt n)
  | .z4, .informationspflichtigesOrgan => .ja
  | .z6, .untersuchungsausschuss => .ja
  | .z6, .justizminister => .ja
  | _, _ => .offen

/-- Alle Ziffern: das Quorum beidseitig (46 und 45), die Lesarten in Z 4 und die ungenannten Antragsteller. -/
theorem antragsberechtigt138b_beispiele :
    antragsberechtigt138b .z1 (.mitgliederNationalrat 46) = .ja ∧
    antragsberechtigt138b .z1 (.mitgliederNationalrat 45) = .nein ∧
    antragsberechtigt138b .z2 (.mitgliederNationalrat 46) = .ja ∧
    antragsberechtigt138b .z3 (.mitgliederAusschuss 3 11) = .ja ∧
    antragsberechtigt138b .z5 (.mitgliederAusschuss 2 11) = .nein ∧
    antragsberechtigt138b .z4 .untersuchungsausschuss = .ja ∧
    antragsberechtigt138b .z4 .informationspflichtigesOrgan = .ja ∧
    antragsberechtigt138b .z6 .untersuchungsausschuss = .ja ∧
    antragsberechtigt138b .z6 .justizminister = .ja ∧
    antragsberechtigt138b .z1 .justizminister = .offen ∧
    antragsberechtigt138b .z6 .informationspflichtigesOrgan = .offen ∧
    antragsberechtigt138b .z1 .untersuchungsausschuss = .offen := by
  decide

/-- Die Lesarten von „seiner Mitglieder“ in Z 3, 4 und 5: Ein Viertel des Ausschusses wird gerechnet (3 von 11 sind ein
    Viertel, 2 nicht); ein Viertel des Nationalrates lässt das Modell offen. -/
theorem z4_lesarten :
    antragsberechtigt138b .z4 (.mitgliederAusschuss 3 11) = .ja ∧
    antragsberechtigt138b .z4 (.mitgliederAusschuss 2 11) = .nein ∧
    antragsberechtigt138b .z4 (.mitgliederNationalrat 46) = .offen ∧
    antragsberechtigt138b .z3 (.mitgliederAusschuss 3 11) = .ja ∧ antragsberechtigt138b .z3 (.mitgliederAusschuss 2 11) = .nein ∧
    antragsberechtigt138b .z5 (.mitgliederAusschuss 3 11) = .ja ∧ antragsberechtigt138b .z5 (.mitgliederAusschuss 2 11) = .nein ∧
    antragsberechtigt138b .z3 (.mitgliederNationalrat 183) = .offen ∧ antragsberechtigt138b .z5 (.mitgliederNationalrat 183) = .offen ∧
    -- genau ein Viertel reicht, knapp darunter nicht (je Ziffer)
    antragsberechtigt138b .z3 (.mitgliederAusschuss 4 16) = .ja ∧ antragsberechtigt138b .z3 (.mitgliederAusschuss 3 16) = .nein ∧
    antragsberechtigt138b .z4 (.mitgliederAusschuss 4 16) = .ja ∧ antragsberechtigt138b .z4 (.mitgliederAusschuss 3 16) = .nein ∧
    antragsberechtigt138b .z5 (.mitgliederAusschuss 4 16) = .ja ∧ antragsberechtigt138b .z5 (.mitgliederAusschuss 3 16) = .nein := by
  decide

/-- Wessen Verhalten wird mit der Beschwerde nach Z 7 angegriffen? -/
inductive Verhalten138b where
  /-- Ein Untersuchungsausschuss des Nationalrates (lit a). -/
  | untersuchungsausschuss
  /-- Ein Mitglied eines solchen Ausschusses in Ausübung seines Berufes als Mitglied des Nationalrates (lit b). -/
  | mitgliedInAusuebungDesBerufs
  /-- Eine gesetzlich zu bestimmende Person in Ausübung ihrer Funktion im Verfahren (lit c); ob das Gesetz sie bestimmt,
      ist Wertung. -/
  | gesetzlichBestimmtePerson (gesetzlichBestimmt : Wertung)
  /-- Anderes Verhalten. -/
  | anderes
  deriving DecidableEq, Repr

/-- Art 138b Abs 1 Z 7: Beschwerden einer Person, die durch ein Verhalten nach lit a bis c in ihren Persönlichkeitsrechten
    verletzt zu sein behauptet. Die Verletzung muss nur behauptet sein (`verletztBehauptet`); anderes Verhalten nennt der
    Text nicht (`offen`).
    @key art138b/abs1/z7/satz1
    @key art138b/abs1/z7/lita
    @key art138b/abs1/z7/litb
    @key art138b/abs1/z7/litc
    @key art138b/abs1/z7/s1 -/
def beschwerdeZ7 (v : Verhalten138b) (verletztBehauptet : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool verletztBehauptet)
    (match v with
      | .untersuchungsausschuss => .ja
      | .mitgliedInAusuebungDesBerufs => .ja
      | .gesetzlichBestimmtePerson g => g
      | .anderes => .offen)

/-- Alle Verhaltensarten und beide Seiten der Behauptung. -/
theorem beschwerde_z7_beispiele :
    beschwerdeZ7 .untersuchungsausschuss true = .ja ∧ beschwerdeZ7 .mitgliedInAusuebungDesBerufs true = .ja ∧
    beschwerdeZ7 (.gesetzlichBestimmtePerson .ja) true = .ja ∧
    beschwerdeZ7 (.gesetzlichBestimmtePerson .offen) true = .offen ∧
    beschwerdeZ7 (.gesetzlichBestimmtePerson .nein) true = .nein ∧
    beschwerdeZ7 .untersuchungsausschuss false = .nein ∧ beschwerdeZ7 .anderes true = .offen ∧
    beschwerdeZ7 .anderes false = .nein := by
  decide

/-- Wer hat die Entscheidung über die Klassifizierung von Informationen getroffen (Art 138b Abs 2)? -/
inductive Entscheider where
  /-- Der Präsident des Nationalrates. -/
  | praesidentNationalrat
  /-- Der Vorsitzende des Bundesrates. -/
  | vorsitzenderBundesrat
  /-- Ein anderes Organ. -/
  | anderes
  deriving DecidableEq, Repr

/-- Art 138b Abs 2: Der VfGH erkennt über die Anfechtung von Entscheidungen des Präsidenten des Nationalrates und des
    Vorsitzenden des Bundesrates über die Klassifizierung von Informationen wegen Rechtswidrigkeit. Wird nicht
    Rechtswidrigkeit geltend gemacht, ist der Gegenstand verfehlt (`nein`); andere Entscheider nennt der Text nicht.
    @key art138b/abs2 -/
def anfechtungKlassifizierung (e : Entscheider) (rechtswidrigkeitGeltendGemacht : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool rechtswidrigkeitGeltendGemacht)
    (match e with
      | .praesidentNationalrat => .ja
      | .vorsitzenderBundesrat => .ja
      | .anderes => .offen)

/-- Beide Entscheider, beide Seiten der Rechtswidrigkeit, das ungenannte Organ. -/
theorem klassifizierung_beispiele :
    anfechtungKlassifizierung .praesidentNationalrat true = .ja ∧
    anfechtungKlassifizierung .vorsitzenderBundesrat true = .ja ∧
    anfechtungKlassifizierung .praesidentNationalrat false = .nein ∧
    anfechtungKlassifizierung .anderes true = .offen ∧ anfechtungKlassifizierung .anderes false = .nein := by
  decide

/-! ## Wiederverlautbarung (Art 139a) -/

/-- Gegenstand einer Kundmachung (Art 139a). -/
inductive Kundmachung where
  /-- Kundmachung über die Wiederverlautbarung eines Gesetzes. -/
  | wiederverlautbarungGesetz
  /-- Kundmachung über die Wiederverlautbarung eines Staatsvertrages. -/
  | wiederverlautbarungStaatsvertrag
  /-- Eine andere Kundmachung. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 139a Satz 1: Der VfGH erkennt über Gesetzwidrigkeit von Kundmachungen über die Wiederverlautbarung eines Gesetzes
    (Staatsvertrages). Für eine andere Kundmachung sagt der Satz nichts (`offen`, es gilt die allgemeine Verordnungsprüfung
    nach Art 139, die dieses Paket nicht erfasst).
    @key art139a/t1/satz1 -/
def vfghErkenntKundmachung : Kundmachung → Wertung
  | .wiederverlautbarungGesetz => .ja
  | .wiederverlautbarungStaatsvertrag => .ja
  | .andere => .offen

/-- Beide Wiederverlautbarungen und eine andere Kundmachung. -/
theorem kundmachung_beispiele :
    vfghErkenntKundmachung .wiederverlautbarungGesetz = .ja ∧
    vfghErkenntKundmachung .wiederverlautbarungStaatsvertrag = .ja ∧ vfghErkenntKundmachung .andere = .offen := by
  decide

/-! ## Staatsverträge (Art 140a) -/

/-- Art des Staatsvertrages (Art 140a Satz 2). -/
inductive Staatsvertragsart where
  /-- Politischer Staatsvertrag. -/
  | politisch
  /-- Gesetzändernder Staatsvertrag. -/
  | gesetzaendernd
  /-- Gesetzesergänzender Staatsvertrag. -/
  | gesetzesergaenzend
  /-- Staatsvertrag, durch den die vertraglichen Grundlagen der Europäischen Union geändert werden. -/
  | unionsgrundlagen
  /-- Alle anderen Staatsverträge. -/
  | andere
  deriving DecidableEq, Repr

/-- Die für die Prüfung sinngemäß anzuwendende Bestimmung. -/
inductive Pruefregel where
  /-- Art 140 (Gesetzesprüfung). -/
  | art140
  /-- Art 139 (Verordnungsprüfung). -/
  | art139
  deriving DecidableEq, Repr

/-- Art 140a Satz 2: Auf politische, gesetzändernde und gesetzesergänzende Staatsverträge und auf Verträge zur Änderung
    der Unionsgrundlagen ist Art 140, auf alle anderen Art 139 sinngemäß anzuwenden.
    @key art140a/t1/satz2 -/
def anwendbareArt : Staatsvertragsart → Pruefregel
  | .politisch => .art140
  | .gesetzaendernd => .art140
  | .gesetzesergaenzend => .art140
  | .unionsgrundlagen => .art140
  | .andere => .art139

/-- Alle fünf Arten: die vier genannten nach Art 140, alle anderen nach Art 139. -/
theorem anwendbareArt_beispiele :
    anwendbareArt .politisch = .art140 ∧ anwendbareArt .gesetzaendernd = .art140 ∧
    anwendbareArt .gesetzesergaenzend = .art140 ∧ anwendbareArt .unionsgrundlagen = .art140 ∧
    anwendbareArt .andere = .art139 := by
  decide

/-- Höchstdauer der vom VfGH gesetzten Frist in Jahren: zwei bei den vier genannten Arten, sonst eines
    (Art 140a Z 1).
    @key art140a/z1 -/
def hoechstJahre : Staatsvertragsart → Nat
  | .andere => 1
  | _ => 2

/-- Darf der VfGH die Frist, innerhalb der der Staatsvertrag weiterhin anzuwenden ist, so setzen? `letzterTag` ist der letzte
    Tag der Anwendung. Liegt er vor dem Tag, der um die Höchstdauer nach der Kundmachung liegt, ist die Frist zulässig
    (`ja`); danach nicht (`nein`); am Tag selbst gehen die Lesarten (Fristbeginn am Tag der Kundmachung oder mit Ablauf
    dieses Tages) verschieden aus (`offen`).
    @key art140a/z1 -/
def fristHoechstdauer (art : Staatsvertragsart) (kundmachung letzterTag : Datum) : Wertung :=
  let grenze := kundmachung.plusJahre (hoechstJahre art)
  if letzterTag.lt grenze then .ja else if letzterTag = grenze then .offen else .nein

/-- Beide Höchstdauern und beide Seiten der Grenze: ein Tag vor, am Tag selbst, ein Tag nach dem Ende. -/
theorem frist_grenzen :
    fristHoechstdauer .politisch ⟨2026, 3, 1⟩ ⟨2028, 2, 28⟩ = .ja ∧
    fristHoechstdauer .politisch ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = .offen ∧
    fristHoechstdauer .politisch ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧
    fristHoechstdauer .unionsgrundlagen ⟨2026, 3, 1⟩ ⟨2028, 2, 28⟩ = .ja ∧
    fristHoechstdauer .andere ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧
    fristHoechstdauer .andere ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    fristHoechstdauer .andere ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    fristHoechstdauer .andere ⟨2026, 3, 1⟩ ⟨2028, 2, 28⟩ = .nein := by
  decide +kernel

/-- Ist der Staatsvertrag am Tag `heute` noch anzuwenden, nachdem der VfGH seine Verfassungs- oder Gesetzwidrigkeit festgestellt
    hat? Ohne Frist ist er mit Ablauf des Kundmachungstages nicht mehr anzuwenden (am Kundmachungstag selbst noch, danach
    nicht); mit Frist bis zu deren letztem Tag.
    @key art140a/z1 -/
def nochAnzuwenden (kundmachung : Datum) (frist : Option Datum) (heute : Datum) : Bool :=
  match frist with
  | none => heute.le kundmachung
  | some letzterTag => heute.le letzterTag

/-- Ohne Frist am Kundmachungstag noch, am Folgetag nicht mehr; mit Frist bis zum letzten Tag, am Tag danach nicht mehr. -/
theorem anwendung_grenzen :
    nochAnzuwenden ⟨2026, 5, 10⟩ none ⟨2026, 5, 10⟩ = true ∧
    nochAnzuwenden ⟨2026, 5, 10⟩ none ⟨2026, 5, 11⟩ = false ∧
    nochAnzuwenden ⟨2026, 5, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 10⟩ = true ∧
    nochAnzuwenden ⟨2026, 5, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = false := by
  decide +kernel

/-- Art 140a Z 2: Eine Anordnung, dass der Staatsvertrag durch Verordnungen zu erfüllen ist, oder ein Beschluss, dass er
    durch Gesetze zu erfüllen ist, tritt mit Ablauf des Tages der Kundmachung des Erkenntnisses außer Kraft; eine Frist
    nach Z 1 verlängert das nicht.
    @key art140a/z2 -/
def erfuellungsanordnungWirksam (kundmachung heute : Datum) : Bool := heute.le kundmachung

/-- Die Frist nach Z 1 verlängert die Erfüllungsanordnung nicht: Am Tag nach der Kundmachung gilt der Staatsvertrag mit Frist
    weiter, die Anordnung nicht. -/
theorem erfuellungsanordnung_nicht_verlaengert :
    nochAnzuwenden ⟨2026, 5, 10⟩ (some ⟨2027, 5, 10⟩) ⟨2026, 5, 11⟩ = true ∧
    erfuellungsanordnungWirksam ⟨2026, 5, 10⟩ ⟨2026, 5, 11⟩ = false ∧
    erfuellungsanordnungWirksam ⟨2026, 5, 10⟩ ⟨2026, 5, 10⟩ = true := by
  decide +kernel

/-- Art 140a Satz 1 und RS0134325: Ein eingeleitetes Normprüfungsverfahren schließt eine weitere Entscheidung aus, wenn der
    Normprüfantrag präjudiziell sein könnte, nicht aber, wenn sich die Entscheidung auf eine vom Normprüfungsverfahren
    nicht betroffene Rechtsgrundlage stützt.
    @key art140a/t1/satz1 -/
def weitereEntscheidungAusgeschlossen (normpruefantragKoenntePraejudiziellSein stuetztSichAufNichtBetroffeneGrundlage : Bool) :
    Bool :=
  normpruefantragKoenntePraejudiziellSein && !stuetztSichAufNichtBetroffeneGrundlage

/-- Alle vier Eingaben: nur wenn der Antrag präjudiziell sein könnte und die Entscheidung nicht auf einer nicht betroffenen
    Rechtsgrundlage ruht, ist die weitere Entscheidung ausgeschlossen. -/
theorem normpruefung_beispiele :
    weitereEntscheidungAusgeschlossen true false = true ∧ weitereEntscheidungAusgeschlossen true true = false ∧
    weitereEntscheidungAusgeschlossen false false = false ∧ weitereEntscheidungAusgeschlossen false true = false := by
  decide

end AustrianLawLean.BVG.VfGHZustaendigkeit
