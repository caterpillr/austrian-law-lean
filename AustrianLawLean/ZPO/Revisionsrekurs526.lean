import AustrianLawLean.ZPO.Rekursverfahren521

/-!
# Revisionsrekurs: Entscheidung über den Rekurs, Zulässigkeit des Revisionsrekurses, Parteiantrag (§§ 526 bis 528b ZPO)

Das Modul erfasst die Entscheidung über den Rekurs ohne Verhandlung und die Verwerfung unzulässiger und verspäteter Rekurse (§ 526), die Übertragung weiterer Anordnungen und die Anfechtung von Aufhebungsbeschlüssen des Rekursgerichts (§ 527), die Zulässigkeit des Revisionsrekurses mit den Ausschlüssen des Abs 2, dem Abänderungsantrag, dem außerordentlichen Revisionsrekurs, den Besitzstörungsverfahren und der Mutwillensstrafe (§ 528), die Begründung von Entscheidungen des Obersten Gerichtshofs über Rekurse (§ 528a) und den Parteiantrag auf Normenkontrolle beim Verfassungsgerichtshof (§ 528b). Die Wertgrenzen und die Streitigkeiten des § 502 Abs 4 und 5 kommen aus `Revisionszulaessigkeit502`, der Abänderungsantrag aus `Revisionsverfahren508`, die außerordentliche Revision aus `Revisionserhebung505`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 526 (`NOR12020671`), § 527 (`NOR12039832`), § 528 (`NOR40273753`), § 528a (`NOR12020674`), § 528b (`NOR40166283`).

Zitate:
* **§ 526 ZPO:**
  * § 526 Abs 1 Satz 1: „Über den Recurs ist ohne vorhergehende mündliche Verhandlung in nicht öffentlicher Sitzung durch Beschluss zu entscheiden.“
  * § 526 Abs 1 Satz 2: „Vor der Entscheidung kann das Recursgericht die ihm nothwendig scheinenden Erhebungen veranlassen.“
  * § 526 Abs 2 Satz 1: „Ein unzulässiger oder verspäteter Rekurs ist sofort zu verwerfen.“
  * § 526 Abs 2 Satz 2: „Der Oberste Gerichtshof ist bei der Prüfung der Zulässigkeit des Rekurses an die Beurteilung des Gerichtes zweiter Instanz über das Vorliegen einer erheblichen Rechtsfrage nicht gebunden (§ 519 Abs. 2, § 527 Abs. 2, § 528 Abs. 1).“
  * § 526 Abs 3: „Auf Rekursentscheidungen sind die §§ 500 und 500a sinngemäß anzuwenden.“
* **§ 527 ZPO:**
  * § 527 Abs 1: „Wird dem Recurse stattgegeben, so kann das Recursgericht die infolge seines Anspruches etwa erforderlichen weiteren Anordnungen demjenigen Gerichte oder Richter übertragen, von welchem der angefochtene Beschluss erlassen war.“
  * § 527 Abs 2 Satz 1: „Wird der angefochtene Beschluß in zweiter Instanz aufgehoben und dem Gericht erster Instanz eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen, so ist ein Rekurs dagegen nur zulässig, wenn das Rekursgericht dies ausgesprochen hat.“
  * § 527 Abs 2 Satz 2: „Das Rekursgericht darf dies nur aussprechen, wenn es die Voraussetzungen für die Zulässigkeit des Revisionsrekurses nach § 528 für gegeben erachtet; § 528 Abs. 2 Z 1a, Abs. 2a und 3 gilt nicht.“
* **§ 528 ZPO:**
  * § 528 Abs 1: „Gegen den Beschluß des Rekursgerichts ist der Revisionsrekurs nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt, etwa weil das Rekursgericht von der Rechtsprechung des Obersten Gerichtshofs abweicht oder eine solche Rechtsprechung fehlt oder uneinheitlich ist.“
  * § 528 Abs 2 Satz 1: „Der Revisionsrekurs ist jedoch jedenfalls unzulässig,“
  * § 528 Abs 2 Z 1: „wenn der Entscheidungsgegenstand an Geld oder Geldeswert insgesamt 5 000 Euro nicht übersteigt, es sei denn, es handelt sich um Streitigkeiten nach § 502 Abs. 4 oder 5,“
  * § 528 Abs 2 Z 1a: „vorbehaltlich des Abs. 2a - in Streitigkeiten, in denen der Entscheidungsgegenstand zwar 5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt (§ 502 Abs. 3), und in familienrechtlichen Streitigkeiten nach § 49 Abs. 2 Z 1 und 2 JN, in denen der Entscheidungsgegenstand insgesamt 30 000 Euro nicht übersteigt (§ 502 Abs. 4), wenn das Gericht zweiter Instanz ausgesprochen hat, daß der Revisionsrekurs nicht zulässig ist,“
  * § 528 Abs 2 Z 2: „wenn der angefochtene erstrichterliche Beschluß zur Gänze bestätigt worden ist, es sei denn, daß die Klage ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden ist,“
  * § 528 Abs 2 Z 3: „über den Kostenpunkt,“
  * § 528 Abs 2 Z 4: „über die Verfahrenshilfe,“
  * § 528 Abs 2 Z 5: „über die Gebühren der Sachverständigen sowie“
  * § 528 Abs 2 Z 6: „in Streitigkeiten wegen Besitzstörung (§ 49 Abs. 2 Z 4 JN).“
  * § 528 Abs 2a: „Die Bestimmungen über einen Antrag auf Abänderung des Ausspruchs nach § 500 Abs. 2 Z 3 verbunden mit einer ordentlichen Revision (§ 508) sind sinngemäß anzuwenden.“
  * § 528 Abs 3 Satz 1: „Hat das Rekursgericht ausgesprochen, daß der ordentliche Revisionsrekurs nicht nach Abs. 1 zulässig ist (§ 526 Abs. 3 in Verbindung mit § 500 Abs. 2 Z 3), so kann nur in den Fällen des § 505 Abs. 4 ein außerordentlicher Revisionsrekurs erhoben werden.“
  * § 528 Abs 3 Satz 2: „Für diesen gelten die Bestimmungen über die außerordentliche Revision sinngemäß.“
  * § 528 Abs 3a Satz 1: „In Verfahren über Streitigkeiten wegen Besitzstörung (§ 49 Abs. 2 Z 4 JN), in denen die Besitzstörungsklage nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht wurde, ist ein Revisionsrekurs nur in den Fällen des Abs. 2 Z 3, 4 und 5 jedenfalls unzulässig. Abs. 2a und 3 sind nicht anzuwenden.“
  * § 528 Abs 3a Satz 2: „Hat das Rekursgericht ausgesprochen, dass der ordentliche Revisionsrekurs nicht nach Abs. 1 zulässig ist (§ 526 Abs. 3 in Verbindung mit § 500 Abs. 2 Z 3), kann ein Revisionsrekurs (außerordentlicher Revisionsrekurs) erhoben werden.“
  * § 528 Abs 3a Satz 3: „Für den außerordentlichen Revisionsrekurs gelten die Bestimmungen über die außerordentliche Revision sinngemäß.“
  * § 528 Abs 4: „Findet das Rekursgericht, daß ein gegen den Beschluß eines Gerichts zweiter Instanz erhobener Rekurs mutwillig oder nur zur Verzögerung der Sache angebracht wurde, so ist gegen den Beschwerdeführer auf eine Mutwillensstrafe zu erkennen.“
* **§ 528a ZPO:**
  * § 528a: „Auf die Entscheidungen des Obersten Gerichtshofs über Rekurse ist auch der § 510 Abs. 1 letzter Satz und Abs. 3 sinngemäß anzuwenden.“
* **§ 528b ZPO:**
  * § 528b Abs 1 Satz 1: „Die Voraussetzungen und die Wirkung des Antrages einer Partei nach Art. 139 Abs. 1 Z 4, Art. 139a, Art. 140 Abs. 1 Z 1 lit. d und Art. 140a B-VG richten sich nach den Bestimmungen des Verfassungsgerichtshofgesetzes 1953 – VfGG, BGBl. Nr. 85/1953.“
  * § 528b Abs 1 Satz 2: „Die Verständigung des Verfassungsgerichtshofes von der Antragstellung ist zum Prozessakt zu nehmen und dem Gegner zur Kenntnis zu bringen.“
  * § 528b Abs 2 Satz 1: „Die Prüfung der und die Entscheidung über die Rechtzeitigkeit und Zulässigkeit des mit dem Antrag erhobenen Rechtsmittels wird durch die Antragstellung nicht berührt.“
  * § 528b Abs 2 Satz 2: „Von einer rechtskräftigen Zurückweisung des Rechtsmittels als verspätet oder sonst unzulässig sowie von einer wirksamen Zurücknahme des Rechtsmittels hat das Gericht den Verfassungsgerichtshof unverzüglich in Kenntnis zu setzen.“
  * § 528b Abs 2 Satz 3: „Handlungen, Anordnungen oder Entscheidungen, die die vorläufige Verbindlichkeit, Rechtsgestaltungswirkung oder Vollstreckbarkeit einer Entscheidung betreffen, können ungeachtet der Antragstellung vorgenommen oder getroffen werden.“
  * § 528b Abs 3: „Nach Einlangen des Erkenntnisses des Verfassungsgerichtshofes ist das Verfahren unverzüglich von Amts wegen vor dem Rechtsmittelgericht fortzusetzen; dieses ist bei seiner Entscheidung über das Rechtsmittel an den Spruch des Verfassungsgerichtshofes gebunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 526 (134 Treffer), § 527 (118 Treffer), § 528 (744 Treffer), § 528a (1 Treffer), § 528b (5 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei §§ 526 bis 528 sind die zehn gelesenen nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH; die Vorschriften des Verfassungsgerichtshofgesetzes zum Parteiantrag (VfGG) sind nicht Teil dieses Moduls. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: keiner. Mehrere Rechtssätze sind sehr alt (letzte Entscheidung vor 2000) oder nennen Schillingbeträge; sie sind in den Einordnungen gekennzeichnet. Rechtssätze im Wortlaut:
* § 526, OGH **RS0007416** (`ECLI:AT:OGH0002:1975:RS0007416`, 1Ob23/75; 3Ob673/80; 6Ob823/83; 2026-10-28): »Die Überprüfung einer unterinstanzlichen Entscheidung hat nur im Rahmen der Anfechtung stattzufinden. Es ist also nicht zulässig, eine dem Hauptverfahren anhaftende Nichtigkeit, die auf die Erledigung der angefochtenen Entscheidung (hier: über die Bewilligung der Verfahrenshilfe) ohne Einfluss ist, im Rekursverfahren von Amts wegen wahrzunehmen (ausdrückliche Ablehnung der gegenteiligen Ansicht Faschings Komm IV 434).« Einordnung: Die Überprüfung einer Entscheidung geschieht nur im Rahmen der Anfechtung; eine dem Hauptverfahren anhaftende Nichtigkeit ohne Einfluss auf die angefochtene Entscheidung ist im Rekursverfahren nicht von Amts wegen wahrzunehmen; modelliert in `nichtigkeitImRekursverfahren526`.
* § 526, OGH **RS0042438** (`ECLI:AT:OGH0002:1983:RS0042438`, 1Ob752/83; 4Ob392/83; 3Ob156/83; 2026-10-22): »Auch wenn das Rekursgericht einen Rekurs als unzulässig zurückweist, hat es, wenn der Streitgegenstand nicht in einem Geldbetrag besteht, auszusprechen, ob der davon betroffene Wert des Streitgegenstandes fünfzehntausend Schilling bejahendenfalls ob er den Betrag von dreißigtausend Schilling übersteigt. Wird letzteres verneint, ist auszusprechen, ob der Revisionsrekurs in sinngemäßer Anwendung des § 502 Abs 4 Z 1 ZPO zulässig ist.« Einordnung: Auch bei Zurückweisung des Rekurses als unzulässig ist bei nicht in Geld bestehendem Streitgegenstand ein Wertausspruch zu treffen; die Schillingbeträge sind überholt und nicht übernommen; modelliert in `wertausspruchBeiZurueckweisung526` (ohne Beträge).
* § 526, OGH **RS0041371** (`ECLI:AT:OGH0002:1983:RS0041371`, 6Ob742/83; 6Ob1511/83; 6Ob803/83; 2026-10-22): »In den Fällen in denen ein für die Beurteilung der Anfechtungszulässigkeit notwendiger Ausspruch in der anzufechtenden oder angefochtenen Entscheidung fehlt, hat das Gericht zweiter Instanz in sinngemäßer Anwendung des § 423 ZPO diesen nachzutragen.« Einordnung: Fehlt ein für die Anfechtbarkeit notwendiger Ausspruch, ist er in sinngemäßer Anwendung des § 423 nachzutragen; modelliert in `fehlenderAusspruchNachtragen526`.
* § 526, OGH **RS0126302** (`ECLI:AT:OGH0002:2010:RS0126302`, 2Ob170/10d; 1Ob108/18s; 10Ob25/19b; 2026-09-29): »Im Verfahren über einen Wiedereinsetzungsantrag bedarf es keiner selbständigen Bewertung des Streitgegenstands durch das Rechtsmittelgericht, weil der Entscheidungsgegenstand im Verfahren über den materiellen Anspruch und im Wiedereinsetzungsverfahren zwingend identisch ist und daher auch die Anfechtbarkeit in beiden Verfahren nach den gleichen Grundsätzen beurteilt werden muss. Dasselbe gilt für das Verfahren über die Aufhebung der Vollstreckbarkeitsbestätigung.« Einordnung: Im Wiedereinsetzungsverfahren bedarf es keiner selbständigen Bewertung des Streitgegenstands; modelliert in `bewertungImWiedereinsetzungsverfahren526`.
* § 526, OGH **RS0043919** (`ECLI:AT:OGH0002:1969:RS0043919`, 7Ob140/69; 4Ob343/78; 5Ob47/83; 2026-09-29): »Ein angeblicher Mangel des erstgerichtlichen Verfahrens, der vom Rekursgericht nicht als solcher erkannt wurde, kann nach dem Grundsatz, dass jeder Verfahrensmangel immer nur einmal und zwar in der nächsthöheren Instanz wahrgenommen werden kann, im Revisionsrekursverfahren nicht abermals geltend gemacht werden.« Einordnung: Ein vom Rekursgericht nicht erkannter Mangel des erstgerichtlichen Verfahrens kann im Revisionsrekurs nicht abermals geltend gemacht werden; modelliert in `mangelErsterInstanzImRevisionsrekurs526`.
* § 526, OGH **RS0007060** (`ECLI:AT:OGH0002:1972:RS0007060`, 1Ob187/72; 7Ob37/74; 5Ob75/75 (5Ob76/75); 2026-08-12): »Voraussetzung dafür, dass der OGH in Stattgebung eines Revisionsrekurses sogleich die richtige Entscheidung in der Sache selbst treffen kann, ist es, dass das Rekursgericht die Sache in merito behandelte und die Zurückverweisung der Sache an die Zweite Instanz nur überflüssige Formalität wäre. Der OGH darf aber nicht sachlich über eine Frage entscheiden, über die er unter Umständen gar nicht zu entscheiden hätte; der gesetzliche Instanzenzug darf nicht verändert werden.« Einordnung: Der Oberste Gerichtshof kann nur sogleich in der Sache selbst entscheiden, wenn das Rekursgericht die Sache in merito behandelt hat; modelliert in `sachentscheidungDurchObersteGerichtshof526` (notwendige Bedingung).
* § 526, OGH **RS0107971** (`ECLI:AT:OGH0002:1997:RS0107971`, 5Ob244/97m; 1Ob232/97t; 9ObA231/00m; 2026-07-31): »Ein rekursgerichtlicher Aufhebungsbeschluss, in dem die Zulässigkeit des Rekurses an den Obersten Gerichtshof ausgesprochen wurde, ist nur anfechtbar, wenn die Entscheidung von der Lösung einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt (hier: keine erhebliche Rechtsfrage, wenn Rekurswerber im wesentlichen ohnehin die Rechtsansicht des Rekursgerichtes vertritt und seine Rechtsausführungen zu keiner Korrektur der rechtlichen Beurteilung des Rekursgerichtes führen sollen).« Einordnung: Ein Aufhebungsbeschluss mit Zulässigkeitsausspruch ist nur bei erheblicher Rechtsfrage anfechtbar; modelliert in `rekursGegenAufhebungMitAusspruch527`, im Modul bei § 527 behandelt.
* § 526, OGH **RS0002445** (`ECLI:AT:OGH0002:1966:RS0002445`, 8Ob81/66; 5Ob226/68; 6Ob71/67; 2026-07-31): »Das Neuerungsverbot gilt auch im Rechtsmittelverfahren gegen eine einstweilige Verfügung.« Einordnung: Das Neuerungsverbot gilt auch im Rechtsmittelverfahren gegen eine einstweilige Verfügung; Anwendungsfall von `neuerungImRevisionsrekurs526`.
* § 526, OGH **RS0036430** (`ECLI:AT:OGH0002:1978:RS0036430`, 4Ob14/78; 6Ob711/78; 6Ob286/06m; 2026-07-30): »Zur Prüfung der Rechtzeitigkeit eines Rechtsmittels kann der OGH selbst Erhebungen durchführen.« Einordnung: Zur Prüfung der Rechtzeitigkeit kann der Oberste Gerichtshof selbst Erhebungen durchführen; modelliert in `erhebungZurRechtzeitigkeit526`.
* § 526, OGH **RS0108589** (`ECLI:AT:OGH0002:1995:RS0108589`, 5Ob523/95; 3Ob285/97a; 3Ob221/00x; 2026-06-25): »Das Neuerungsverbot gemäß § 482 ZPO, das auch grundsätzlich im Rekursverfahren gilt, bezieht sich nur auf von den Parteien vorgebrachte Ansprüche, Einreden, Tatumstände und Beweise, nicht aber auch von Amts wegen zu beachtende Umstände, zu denen auch die Rechtswegzulässigkeit gehört.« Einordnung: Das Neuerungsverbot erfasst nur das Vorbringen der Parteien, nicht von Amts wegen zu beachtende Umstände (Rechtswegzulässigkeit); modelliert in `neuerungImRevisionsrekurs526`.
* § 527, OGH **RS0044098** (`ECLI:AT:OGH0002:1925:RS0044098`, 1Ob627/25; 3Ob92/65; 6Ob245/66; 2026-10-28): »Wurde vom Rekursgerichte der ersten Instanz eine Ergänzung des Verfahrens aufgetragen, so ist dagegen ein Revisionsrekurs unzulässig, gleichviel ob die Ergänzung wegen ungenügender Klärung des Sachverhaltes in tatsächlicher Beziehung oder ob sie infolge der abweichenden Rechtsansicht des Rekursgerichtes verfügt wurde.« Einordnung: Gegen einen Ergänzungsauftrag ist der Revisionsrekurs unzulässig, gleichviel aus welchem Grund ergänzt werden soll; modelliert in `rekursGegenAufhebung527` (die Gründe sind kein Eingabewert).
* § 527, OGH **RS0007218** (`ECLI:AT:OGH0002:1991:RS0007218`, 4Ob530/91; 4Ob543/95; 6Ob44/99k; 2026-09-29): »Diese Regelung gilt nur für "echte" Aufhebungsbeschlüsse, nicht aber für solche Beschlüsse, die zwar nach dem Wortlaut ihres Spruches aufheben, ihrem Sinn und ihrer Funktion nach aber eine Abänderung bedeuten. Diese liegt vor, wenn in der Kassation des erstgerichtlichen Beschlusses zugleich auch schon die abschließende Entscheidung über die Unzulässigkeit oder Unrichtigkeit der Entscheidung des Untergerichtes liegt, so dass über den bisherigen Entscheidungsgegenstand nicht mehr abzusprechen ist, weil dies inhaltlich schon durch den Beschluss des Rekursgerichts geschah.« Einordnung: Die Regelung gilt nur für „echte“ Aufhebungsbeschlüsse, nicht für solche, die nach Sinn und Funktion eine Abänderung bedeuten; modelliert in `rekursGegenAufhebung527` (Lesart Rechtsprechung, Spannung „Einschränkung“).
* § 527, OGH **RS0107971** (`ECLI:AT:OGH0002:1997:RS0107971`, 5Ob244/97m; 1Ob232/97t; 9ObA231/00m; 2026-07-31): »Ein rekursgerichtlicher Aufhebungsbeschluss, in dem die Zulässigkeit des Rekurses an den Obersten Gerichtshof ausgesprochen wurde, ist nur anfechtbar, wenn die Entscheidung von der Lösung einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt (hier: keine erhebliche Rechtsfrage, wenn Rekurswerber im wesentlichen ohnehin die Rechtsansicht des Rekursgerichtes vertritt und seine Rechtsausführungen zu keiner Korrektur der rechtlichen Beurteilung des Rekursgerichtes führen sollen).« Einordnung: Ein Aufhebungsbeschluss, in dem die Zulässigkeit ausgesprochen wurde, ist nur bei erheblicher Rechtsfrage anfechtbar; modelliert in `rekursGegenAufhebungMitAusspruch527`.
* § 527, OGH **RS0044016** (`ECLI:AT:OGH0002:1994:RS0044016`, 5Ob67/94; 6Ob613/95; 3Ob380/97x; 2026-06-23): »Das Revisionsrekursverfahren ist einseitig, wenn der Zurückweisungsbeschluss vor Zustellung des Sachantrags an die Antragsgegner erfolgte.« Einordnung: Das Revisionsrekursverfahren ist einseitig, wenn der Zurückweisungsbeschluss vor der Zustellung des Sachantrags erging; betrifft das Außerstreitverfahren, nicht modelliert.
* § 527, OGH **RS0043986** (`ECLI:AT:OGH0002:1975:RS0043986`, 1Ob145/75 (1Ob230/75; 1Ob231/75); 5Ob893/76; 2026-04-15): »Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt sind unanfechtbar. Sie können daher auch nicht mit verbundenem Rekurs (§ 515 ZPO) bekämpft werden.« Einordnung: Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt sind unanfechtbar und auch nicht mit verbundenem Rekurs nach § 515 zu bekämpfen; modelliert in `rekursGegenAufhebung527` (ohne Ausspruch `ausgeschlossen`), die Verbindung nach § 515 in `Rekurs514.beschwerdeMitNaechstemRechtsmittel515`.
* § 527, OGH **RS0044033** (`ECLI:AT:OGH0002:1988:RS0044033`, 9ObA208/87; 1Ob504/90; 3Ob27/99z; 2026-02-09): »Bei einem "aufhebenden" Beschluss des Rekursgerichts, mit dem ein Zurückweisungsbeschluss des Erstgerichtes, der wegen des Fehlens von Prozessvoraussetzungen oder des Vorliegens eines Prozesshindernisses (hier: Vollmachtsmangel) ergangen ist, beseitigt wird, handelt es sich in Wahrheit um eine abändernde Entscheidung.« Einordnung: Hebt das Rekursgericht eine Zurückweisung wegen fehlender Prozessvoraussetzung auf, ist das in Wahrheit eine abändernde Entscheidung; Anwendungsfall des „unechten“ Aufhebungsbeschlusses in `rekursGegenAufhebung527` (Lesart Rechtsprechung).
* § 527, OGH **RS0044035** (`ECLI:AT:OGH0002:1970:RS0044035`, 6Ob132/70; 4Ob501/73; 6Ob205/74; 2025-11-26): »Eine in Wahrheit abändernde Entscheidung des Rekursgerichts liegt auch dann vor, wenn in der Aufhebung des erstinstanzlichen Beschlusses zugleich auch die abschließende Entscheidung über die Unzulässigkeit oder die Unrichtigkeit der Entscheidung der ersten Instanz oder über eine in dieser Entscheidung aufgeworfene und für diese Entscheidung ausschlaggebende Frage liegt.« Einordnung: Eine in Wahrheit abändernde Entscheidung liegt auch vor, wenn in der Aufhebung zugleich die abschließende Entscheidung über die Unzulässigkeit oder Unrichtigkeit liegt; Anwendungsfall des „unechten“ Aufhebungsbeschlusses in `rekursGegenAufhebung527` (Lesart Rechtsprechung).
* § 527, OGH **RS0044102** (`ECLI:AT:OGH0002:1972:RS0044102`, 5Ob161/72; 6Ob554/78; 3Ob68/78; 2025-07-10): »Auf die Gründe der Aufhebung kommt es nicht an. Wesentlich für die Anwendung dieser Gesetzesstelle ist nach der überwiegenden Judikatur lediglich, dass eine neuerliche, dieselbe Frage betreffende Entscheidung aufgetragen wird, das Rekursgericht also selbst nicht sachlich entscheidet. Dabei kommt es nicht darauf an, ob die neuerliche Entscheidung von jenem Gericht zu fällen ist, dessen Beschluss aufgehoben wurde, oder ob die neue Entscheidung infolge Überweisung der Rechtssache an ein anderes Gericht nunmehr diesem obliegt (hier: Entscheidung über Antrag auf Bewilligung des Armenrechtes).« Einordnung: Auf die Gründe der Aufhebung kommt es nicht an, wesentlich ist die neuerliche, dieselbe Frage betreffende Entscheidung (auch durch ein anderes Gericht); modelliert in `rekursGegenAufhebung527`.
* § 527, OGH **RS0044037** (`ECLI:AT:OGH0002:1955:RS0044037`, 1Ob469/55; 1Ob333/59; 3Ob94/63; 2025-04-30): »Abgrenzung zwischen echtem Aufhebungsbeschluss und Aufhebungsbeschluss, der in Wahrheit abändernder Natur ist.« Einordnung: Abgrenzung zwischen echtem Aufhebungsbeschluss und abändernder Natur; Verweis auf die Abgrenzung, in `rekursGegenAufhebung527` als Eingabe `echterAufhebungsbeschluss`.
* § 527, OGH **RS0043939** (`ECLI:AT:OGH0002:1949:RS0043939`, 1Ob547/49; 2Ob396/53; 1Ob116/55; 2025-04-29): »Im Rekursverfahren gegen einen Aufhebungsbeschluss des Berufungsgerichtes gilt der Grundsatz der Unzulässigkeit der reformatio in peius nicht.« Einordnung: Im Rekursverfahren gegen einen Aufhebungsbeschluss des Berufungsgerichts gilt das Verbot der Schlechterstellung nicht; Verfahrensgrundsatz, nicht modelliert.
* § 528, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren. Auch wenn man aus § 65 EO ableiten könnte, dass die Frage, ob wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse das Rechtsmittel des Rekurses zulässig ist oder nicht, nur in der EO selbst und nicht gemäß § 78 EO, § 514 f ZPO auch in der ZPO geregelt sein kann, kommt man zum Ergebnis der Geltung des § 528 ZPO; denn durch die Bestimmungen der §§ 83 Abs 3, 239 Abs 3 EO ist klargestellt, dass die EO selbst von der Geltung des § 528 ZPO auch ohne Heranziehung des § 78 EO ausgeht.« Einordnung: § 528 gilt über § 78 EO auch im Exekutionsverfahren; betrifft die Exekution, nicht modelliert.
* § 528, OGH **RS0132903** (`ECLI:AT:OGH0002:2019:RS0132903`, 3Ob174/19p; 3Ob41/20f (3Ob42/20b); 3Ob65/20k; 2026-10-28): »Von § 528 Abs 2 Z 2 ZPO iVm § 78 EO macht die EO nur in den Fällen des § 402 Abs 1 letzter Satz (Entscheidung im Provisorialverfahren), § 411 Abs 4 EO (Erteilung oder Versagung der Vollstreckbarerklärung eines ausländischen Exekutionstitels) und § 418 Abs 4 EO (Entscheidungen über den Antrag auf Versagung der Vollstreckung) eine Ausnahme. Wegen des generellen Verweises in § 88 Abs 2 EO auf das GBG gilt das nach der Rechtsprechung auch für die zwangsweise Pfandrechtsbegründung (so schon 3 Ob 43/18x).« Einordnung: Die EO nimmt vom Abs 2 Z 2 nur einzelne Fälle aus (einschließlich Pfandrechtsbegründung über das GBG); betrifft die Exekution, nicht modelliert.
* § 528, OGH **RS0012387** (`ECLI:AT:OGH0002:1993:RS0012387`, 3Ob176/93; 3Ob128/93 (3Ob129/93); 3Ob200/93; 2026-10-28): »Von der Regelung des § 528 Abs 2 Z 2 ZPO nimmt die EO nur in den Fällen des § 83 Abs 3 EO, § 239 Abs 3 EO und § 402 Abs 1 letzter Satz EO Abstand. In allen anderen Fällen ist im Exekutionsverfahren ein weiterer Rechtszug gegen die zur Gänze bestätigende Rekursentscheidung unzulässig, daher auch im Verfahren zur Entscheidung über den Antrag auf Aufschiebung der Exekution nach § 34a MRG.« Einordnung: Im Exekutionsverfahren ist ein weiterer Rechtszug gegen die zur Gänze bestätigende Entscheidung unzulässig, außer in den Ausnahmen der EO; betrifft die Exekution, nicht modelliert.
* § 528, OGH **RS0044101** (`ECLI:AT:OGH0002:1952:RS0044101`, 1Ob678/52; 2Ob23/53 (2Ob26/53); 7Ob156/57; 2026-10-22): »Revisionsrekurse gegen konforme Beschlüsse sind auch im Konkursverfahren unzulässig (vergleiche 2 Ob 483/52).« Einordnung: Revisionsrekurse gegen konforme Beschlüsse sind auch im Konkursverfahren unzulässig; betrifft die Insolvenz, nicht modelliert.
* § 528, OGH **RS0042438** (`ECLI:AT:OGH0002:1983:RS0042438`, 1Ob752/83; 4Ob392/83; 3Ob156/83; 2026-10-22): »Auch wenn das Rekursgericht einen Rekurs als unzulässig zurückweist, hat es, wenn der Streitgegenstand nicht in einem Geldbetrag besteht, auszusprechen, ob der davon betroffene Wert des Streitgegenstandes fünfzehntausend Schilling bejahendenfalls ob er den Betrag von dreißigtausend Schilling übersteigt. Wird letzteres verneint, ist auszusprechen, ob der Revisionsrekurs in sinngemäßer Anwendung des § 502 Abs 4 Z 1 ZPO zulässig ist.« Einordnung: Wertausspruch auch bei Zurückweisung des Rekurses als unzulässig (Schillingbeträge überholt); modelliert in `wertausspruchBeiZurueckweisung526`.
* § 528, OGH **RS0111093** (`ECLI:AT:OGH0002:1998:RS0111093`, 2Ob292/98z; 8Ob251/99s; 1Ob335/99t; 2026-10-22): »Hat das Rekursgericht den Beschluss der ersten Instanz mit einer "Maßgabe" bestätigt, dann kann darin eine Abänderung des angefochtenen Beschlusses liegen; dient aber die Neufassung des Spruches nur der Verdeutlichung der Entscheidung des Erstgerichtes, ohne dessen Rechtskraftwirkung zu berühren, dann liegt eine echte Bestätigung vor.« Einordnung: Eine Bestätigung „mit Maßgabe“ kann eine Abänderung sein; dient die Neufassung nur der Verdeutlichung, liegt eine echte Bestätigung vor; modelliert in `bestaetigungMitMassgabe528` (Spannung „Ergänzung“).
* § 528, OGH **RS0044323** (`ECLI:AT:OGH0002:1985:RS0044323`, 3Ob119/84 (3Ob120/84); 1Ob659/88; 4Ob33/89; 2026-10-22): »Die frühere Bestimmung des § 502 Abs 5 ZPO, jetzt in die endgültig neue Fassung des § 502 Abs 3 ZPO übergegangen, ist nunmehr auch beim Revisionsrekurs anzuwenden; es sind also jetzt auch gegen solche bestätigenden Beschlüsse der zweiten Instanz ein Revisionsrekurs zulässig, die nur deshalb bestätigend ausfielen, weil das Gericht zweiter Instanz einen Beschluss des Erstgerichtes ohne Rechtskraftvorbehalt aufgehoben hatte und das Erstgericht im zweiten Rechtsgang, an die Rechtsansicht der zweiten Instanz gebunden, anders als im ersten Rechtsgang entschied.« Einordnung: Nach der Rechtslage vor 1989 war der Revisionsrekurs gegen Beschlüsse zulässig, die nur wegen eines Aufhebungsbeschlusses ohne Rechtskraftvorbehalt bestätigend ausfielen; überholt (letzte Entscheidung 1984), nicht modelliert.
* § 528, OGH **RS0074300** (`ECLI:AT:OGH0002:1972:RS0074300`, 3Ob31/72; 3Ob119/72; 6Ob233/72; 2026-10-22): »Auch eine "Maßgabebestätigung" ist ein Konformatsbeschluss, sofern dieser Beisatz nur einer Verdeutlichung der Entscheidung des Erstgerichtes dient, wenn damit also keine Änderung des Inhaltes der erstgerichtlichen Entscheidung und ihrer Rechtskraftwirkung gegenüber den Parteien und Beteiligten vorgenommen werden soll (JBl 1949,431, 4 Ob 315/70).« Einordnung: Auch eine „Maßgabebestätigung“ ist ein Konformatsbeschluss, wenn der Beisatz nur der Verdeutlichung dient; modelliert in `bestaetigungMitMassgabe528` (Spannung „Ergänzung“).
* § 528, OGH **RS0044191** (`ECLI:AT:OGH0002:1966:RS0044191`, 4Ob311/66; 4Ob348/70; 4Ob313/71; 2026-10-22): »Wenn ein Beschluss über mehrere Begehren, die innerlich zusammengehören, nur teilweise bestätigt wurde, kann auch der bestätigende Teil der Rekursentscheidung mit Revisionsrekurs bekämpft werden.« Einordnung: Bei teilweiser Bestätigung über mehrere innerlich zusammengehörende Begehren kann auch der bestätigende Teil bekämpft werden (letzte Entscheidung 1966); modelliert in `bestaetigenderTeilAnfechtbar528` (Spannung „Höchstgericht“).
* § 528, OGH **RS0044238** (`ECLI:AT:OGH0002:1991:RS0044238`, 4Ob72/91; 4Ob76/91; 4Ob84/91; 2026-10-22): »Der Gesetzgeber wollte mit der Neufassung des § 528 Abs 2 Z 2 ZPO durch die WGN 1989 in Abkehr von der vor der WGN 1989 in Geltung gestandenen Bestimmung des § 528 Abs 1 Z 1 ZPO in der Fassung der ZVN 1983 zur Rechtslage vor der ZVN 1983 zurückkehren. Danach konnte ein Beschluss des Rekursgerichtes, mit dem der Beschluss des Erstgerichtes teilweise bestätigt worden war, nur dann zur Gänze angefochten werden, wenn der bestätigende und der abändernde Teil der Rekursentscheidung in einem so engen, unlösbaren sachlichen Zusammenhang standen, dass sie nicht auseinandergerissen werden konnten, so dass auch die Zulässigkeit ihrer Anfechtung nur einheitlich zu beurteilen war. Nach der nunmehrigen Rechtslage kann kein Zweifel daran bestehen, dass ein Beschluss (oder ein Urteil), der (das) über mehrere Ansprüche abspricht, für die Beurteilung der Rechtsmittelzulässigkeit jedenfalls nur dann als Einheit behandelt werden kann, wenn die einzelnen Ansprüche nach § 55 Abs 1 JN zusammenzurechnen sind. Nach denselben Grundsätzen ist in der Regel auch die Frage zu beurteilen, ob ein Beschluss des Erstgerichtes "zur Gänze bestätigt" worden ist.« Einordnung: Ein Beschluss über mehrere Ansprüche gilt für die Zulässigkeit nur dann als Einheit, wenn die Ansprüche nach § 55 Abs 1 JN zusammenzurechnen sind; modelliert in `bestaetigenderTeilAnfechtbar528` (Spannung „Höchstgericht“).
* § 528a, OGH **RS0043691** (`ECLI:AT:OGH0002:1991:RS0043691`, 1Ob637/90; 8Ob585/92; 1Ob519/94; 2025-10-23): »Die Regelung des letzten Satzes des § 510 Abs 3 ZPO gilt kraft Größenschlusses auch für die Zurückweisung eines von der zweiten Instanz wegen einer - in Wahrheit nicht vorliegenden - erheblichen Rechtsfrage zugelassenen Rekurses gegen einen Aufhebungsbeschluss im Berufungsverfahren nach § 519 Abs 2 ZPO.« Einordnung: § 510 Abs 3 letzter Satz gilt kraft Größenschlusses auch für die Zurückweisung eines vom Berufungsgericht zugelassenen Rekurses gegen einen Aufhebungsbeschluss nach § 519 Abs 2; modelliert in `Revisionsverfahren508.begruendung510` (Lesart Rechtsprechung) und hier über `begruendungBeiRekursentscheidung528a`.
* § 528b, OGH **RS0131361** (`ECLI:AT:OGH0002:2017:RS0131361`, 8ObA76/16h; 9Ob68/25b; 4Ob96/25h; 2025-09-11): »Bei vernünftiger Betrachtungsweise muss dem Gesetzgeber zugesonnen werden, dass er mit den Regelungen zur Gesetzesbeschwerde ein funktionierendes und von gegenseitigem Respekt getragenes System des Zusammenwirkens vom Verfassungsgerichtshof und den ordentlichen Gerichten schaffen wollte. Es ist daher zu unterstellen, dass normaufhebende Entscheidungen des Verfassungsgerichtshofs im gerichtlichen Ausgangsverfahren nach Tunlichkeit Berücksichtigung finden sollen. Bei vernünftiger Auslegung des Regelungswerks zur Gesetzesbeschwerde, das der Gesetzgeber auf verfassungs‑ und einfachgesetzlicher Ebene in engem zeitlichen Zusammenhang geschaffen hat, ist daher davon auszugehen, dass bei einer aus Sicht des Rechtsmittelgerichts verspäteten Mitteilung iSd § 62a Abs 5 VfGG bei Vorliegen der Voraussetzungen des § 62a Abs 6 VfGG der Oberste Gerichtshof den Ausgang eines (präjudiziellen) Verfahrens vor dem Verfassungsgerichtshof abwarten kann, um eine allenfalls normaufhebende Entscheidung des Verfassungsgerichtshofs über die Gesetzesbeschwerde bei seiner Entscheidung berücksichtigen zu können. In einem solchen Fall kann der Oberste Gerichtshof das Revisions‑ oder Revisionsrekursverfahren unterbrechen.« Einordnung: Bei aus Sicht des Rechtsmittelgerichts verspäteter Mitteilung kann der Oberste Gerichtshof das Verfahren unterbrechen, um eine normaufhebende Entscheidung zu berücksichtigen; modelliert in `unterbrechungsbefugnis528b` (Lesart Rechtsprechung, Spannung „Ergänzung“).
* § 528b, OGH **RS0142753** (`ECLI:AT:OGH0002:2025:RS0142753`, 9Ob68/25b; 4Ob96/25h; 2025-09-11): »Wenn eine Partei aus Anlass eines rechtzeitigen und zulässigen Rechtsmittels eine Gesetzesbeschwerde erhebt und das Rechtsmittelgericht durch eine entsprechende Mitteilung des Verfassungsgerichtshofs Kenntnis davon hat, hat dieses das Rechtsmittelverfahren – funktionell als Erstgericht – zu unterbrechen.« Einordnung: Bei rechtzeitigem und zulässigem Rechtsmittel und Kenntnis durch Mitteilung ist das Rechtsmittelverfahren zu unterbrechen; modelliert in `unterbrechungspflicht528b` (Lesart Rechtsprechung, Spannung „Ergänzung“).
* § 528b, OLG **RI0100209** (`ECLI:AT:OLG0819:2024:RI0100209`, 23Rs37/23x; 2024-01-25): »Kosten für den Parteiantrag an den Verfassungsgerichtshof sind grundsätzlich (außer bei einem Kostenvorbehalt nach § 52 Abs 1 ZPO) vom Rechtsmittelgericht zu bestimmen. Auch der Verfassungsgerichtshof geht davon aus, dass die zuständigen ordentlichen Gerichte über allfällige Kostenersatzansprüche nach den für ihr Verfahren geltenden Vorschriften zu erkennen haben. Gegen die Annahme eines vom Ausgang des Rechtsmittelverfahrens unabhängigen Zwischenstreits spricht, dass die Beseitigung einer Norm auch aus Sicht der anfechtenden Partei nicht Selbstzweck ist, sondern nur dem Prozesserfolg in der Hauptsache dient. Für die Frage des Kostenersatzes für einen solchen Antrag ist daher der Erfolg in der Hauptsache maßgebend.« Einordnung: Die Kosten des Parteiantrags bestimmt das Rechtsmittelgericht nach dem Erfolg in der Hauptsache; Einzelfall einer Instanzentscheidung zu Kosten, nicht modelliert.
* § 528b, OGH **RS0131360** (`ECLI:AT:OGH0002:2017:RS0131360`, 8ObA76/16h; 8ObA76/16h; 14Os39/22z; 2022-05-31): »Kann eine normaufhebende Entscheidung des Verfassungsgerichtshofs im gerichtlichen Verfahren vor dessen rechtskräftigem Abschluss noch nicht berücksichtigt werden, so begründet eine inhaltliche Entscheidung des Berufungs‑ oder Rekursgerichts über das Rechtsmittel auch bei Verstoß gegen die Innehaltungsverpflichtung des § 62a Abs 6 bzw § 57a Abs 6 VfGG weder Nichtigkeit noch einen Verfahrensmangel; ein solcher Verstoß führt damit nicht zur Aufhebung der Entscheidung des Rechtsmittelgerichts.« Einordnung: Ein Verstoß gegen die Innehaltungspflicht begründet weder Nichtigkeit noch einen Verfahrensmangel; modelliert in `nichtigkeitDurchVerstossGegenInnehalten528b`.
* § 528b, OGH **RS0131020** (`ECLI:AT:OGH0002:2016:RS0131020`, 6Ob150/16a; 1Ob169/18m; 2018-12-20): »Wird ein Antrag an den Verfassungsgerichtshof erst gleichzeitig mit einem Rechtsmittel gegen eine Entscheidung eines ordentlichen Gerichts zweiter Instanz gestellt, dann liegt gar kein Anwendungsfall des § 62a VfGG vor. Aus diesem Grund ist der OGH auch nicht verpflichtet, mit dem bei ihm anhängigen Rechtsmittelverfahren innezuhalten.« Einordnung: Wird der Antrag erst gleichzeitig mit dem Rechtsmittel gestellt, besteht keine Pflicht zum Innehalten; modelliert in `unterbrechungspflicht528b`.

## Spannungen

### Teilweise bestätigter Beschluss über mehrere Begehren (§ 528 Abs 2 Z 2)
**Art:** Höchstgericht

**Wortlaut:** § 528 Abs 2 Z 2 ZPO (`NOR40273753`): „wenn der angefochtene erstrichterliche Beschluß zur Gänze bestätigt worden ist, es sei denn, daß die Klage ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden ist,“

**Rechtsprechung:** OGH RS0044191 (letzte Entscheidung 1966): »Wenn ein Beschluss über mehrere Begehren, die innerlich zusammengehören, nur teilweise bestätigt wurde, kann auch der bestätigende Teil der Rekursentscheidung mit Revisionsrekurs bekämpft werden.« OGH RS0044238: »Nach der nunmehrigen Rechtslage kann kein Zweifel daran bestehen, dass ein Beschluss (oder ein Urteil), der (das) über mehrere Ansprüche abspricht, für die Beurteilung der Rechtsmittelzulässigkeit jedenfalls nur dann als Einheit behandelt werden kann, wenn die einzelnen Ansprüche nach § 55 Abs 1 JN zusammenzurechnen sind.«

**Modell:** Beide Rechtssätze beantworten, wann der bestätigende Teil eines teilweise bestätigten Beschlusses mit angefochten werden kann; sie führen nicht zu demselben Ergebnis, wenn die Begehren innerlich zusammengehören, aber nicht nach § 55 Abs 1 JN zusammenzurechnen sind. RS0044191 ist sehr alt, RS0044238 ist jünger und nennt § 55 Abs 1 JN als notwendige Bedingung. Welcher Rechtssatz gilt, ist offen: `bestaetigenderTeilAnfechtbar528` nimmt die Lesart als Eingabe (`LesartTeilbestaetigung528.zusammenrechnungNachJn55` oder `.innerlichZusammengehoerig`); der Satz `teilbestaetigung528_lesarten` zeigt den Unterschied.

### „Bestätigung mit Maßgabe“ (§ 528 Abs 2 Z 2)
**Art:** Ergänzung

**Wortlaut:** § 528 Abs 2 Z 2 ZPO (`NOR40273753`): „wenn der angefochtene erstrichterliche Beschluß zur Gänze bestätigt worden ist, es sei denn, daß die Klage ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden ist,“

**Rechtsprechung:** OGH RS0111093: »Hat das Rekursgericht den Beschluss der ersten Instanz mit einer "Maßgabe" bestätigt, dann kann darin eine Abänderung des angefochtenen Beschlusses liegen; dient aber die Neufassung des Spruches nur der Verdeutlichung der Entscheidung des Erstgerichtes, ohne dessen Rechtskraftwirkung zu berühren, dann liegt eine echte Bestätigung vor.«

**Modell:** Der Wortlaut sagt nicht, ob eine Bestätigung mit Maßgabe ‚zur Gänze bestätigt‘ ist. `bestaetigungMitMassgabe528` mit `Revisionsverfahren508.Lesart.wortlaut` lässt das offen; mit `Revisionsverfahren508.Lesart.rechtsprechung` entscheidet die Wertung, ob die Maßgabe nur der Verdeutlichung dient (dann liegt eine Bestätigung vor). Der Satz `massgabe528_lesarten` zeigt den Unterschied. Das Ergebnis ist die Eingabe `zurGaenzeBestaetigt` der Lage des Revisionsrekurses.

### Aufhebungsbeschluss des Rekursgerichts: „echte“ Aufhebung (§ 527 Abs 2 Satz 1)
**Art:** Einschränkung

**Wortlaut:** § 527 Abs 2 Satz 1 ZPO (`NOR12039832`): „Wird der angefochtene Beschluß in zweiter Instanz aufgehoben und dem Gericht erster Instanz eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen, so ist ein Rekurs dagegen nur zulässig, wenn das Rekursgericht dies ausgesprochen hat.“

**Rechtsprechung:** OGH RS0007218: »Diese Regelung gilt nur für "echte" Aufhebungsbeschlüsse, nicht aber für solche Beschlüsse, die zwar nach dem Wortlaut ihres Spruches aufheben, ihrem Sinn und ihrer Funktion nach aber eine Abänderung bedeuten.«

**Modell:** `rekursGegenAufhebung527` mit `Revisionsverfahren508.Lesart.wortlaut` wendet die Regel auf jede Aufhebung mit Auftrag zur neuerlichen Entscheidung an; mit `Revisionsverfahren508.Lesart.rechtsprechung` nur auf „echte“ Aufhebungsbeschlüsse (Eingabe `echterAufhebungsbeschluss`), bei einer in Wahrheit abändernden Entscheidung gilt Satz 1 nicht. Der Satz `aufhebung527_lesarten` zeigt den Unterschied.

### Unterbrechung des Rechtsmittelverfahrens bei Parteiantrag (§ 528b Abs 2)
**Art:** Ergänzung

**Wortlaut:** § 528b Abs 2 Satz 1 ZPO (`NOR40166283`): „Die Prüfung der und die Entscheidung über die Rechtzeitigkeit und Zulässigkeit des mit dem Antrag erhobenen Rechtsmittels wird durch die Antragstellung nicht berührt.“

**Rechtsprechung:** OGH RS0142753: »Wenn eine Partei aus Anlass eines rechtzeitigen und zulässigen Rechtsmittels eine Gesetzesbeschwerde erhebt und das Rechtsmittelgericht durch eine entsprechende Mitteilung des Verfassungsgerichtshofs Kenntnis davon hat, hat dieses das Rechtsmittelverfahren – funktionell als Erstgericht – zu unterbrechen.« OGH RS0131361 (Ausschnitt): »In einem solchen Fall kann der Oberste Gerichtshof das Revisions‑ oder Revisionsrekursverfahren unterbrechen.«

**Modell:** § 528b sagt über eine Unterbrechung des Rechtsmittelverfahrens nichts; die Rechtssätze stützen sie auf das VfGG, dessen Text dieses Modul nicht abbildet. `unterbrechungspflicht528b` und `unterbrechungsbefugnis528b` ergeben mit `Revisionsverfahren508.Lesart.wortlaut` ‚nicht geregelt‘ und mit `Revisionsverfahren508.Lesart.rechtsprechung` die Pflicht (RS0142753, außer bei gleichzeitigem Antrag nach RS0131020) und die Befugnis bei verspäteter Mitteilung (RS0131361). Der Satz `unterbrechung528b_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nothwendig scheinende Erhebungen‘ (§ 526 Abs 1 Satz 2):** Was dem Gericht notwendig scheint, ist eine Wertung der Eingabe.
* **‚Sofort‘ (§ 526 Abs 2 Satz 1) und ‚unverzüglich‘ (§ 528b Abs 2 Satz 2, Abs 3):** Der Text nennt keine Frist; das Modell bildet nur die Pflicht, nicht den Zeitpunkt ab.
* **‚Mutwillig oder nur zur Verzögerung‘ (§ 528 Abs 4):** Beides sind Wertungen der Eingabe (`Revisionsverfahren508.mutwillensstrafeZuVerhaengen`).
* **‚Abs 2a sinngemäß‘ (§ 528 Abs 2a):** Der Antrag folgt § 508; was ‚sinngemäß‘ bei einem Revisionsrekurs ändert, sagt der Text nicht; das Modell übernimmt die Regel von `Revisionsverfahren508.antragNach508Moeglich` (Annahme), einschließlich der offenen Lesart des Verweises auf § 502 Abs 3 und 5 (Eingabe `verweisSchliesstAbs5Aus` von `antragNachAbs2a528`, ohne Voreinstellung; Satz `antrag528_lesarten_abs5` und in Modul 508 `antrag508_lesarten_abs5`).

## Befunde

Das Modul `Revisionsrekurs526` bildet §§ 526 bis 528b in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Entscheidung über den Rekurs (`entscheidung526_beispiele`, `verwerfung526_beispiele`, `bindung526_unerheblich`, `bindung526_beispiele`, `verweisung526_beispiele`, `ausspruch526_beispiele`, `mangel526_beispiele`, `sachentscheidung526_beispiele`, `neuerung526_beispiele`):** Der Rekurs wird ohne Verhandlung und nicht öffentlich durch Beschluss entschieden, unzulässige und verspätete Rekurse sind sofort zu verwerfen, der Oberste Gerichtshof ist an die Beurteilung der erheblichen Rechtsfrage durch die zweite Instanz nicht gebunden (bewiesen); die §§ 500 und 500a gelten sinngemäß.
* **Aufhebungsbeschluss (`anordnungen527_beispiele`, `aufhebung527_lesarten`, `ausspruch527_beispiele`, `aufhebungMitAusspruch527_beispiele`):** Ein Rekurs gegen einen Aufhebungsbeschluss mit Auftrag zur neuerlichen Entscheidung ist nur mit Ausspruch des Rekursgerichts zulässig (notwendige Bedingung), der Ausspruch nur bei gegebenen Voraussetzungen des § 528 (ohne Z 1a, Abs 2a und 3); nach der Rechtsprechung nur bei „echter“ Aufhebung.
* **Zulässigkeit des Revisionsrekurses (`abs1_528_beispiele`, `grenzen528_beispiele`, `konform528_beispiele`, `massgabe528_lesarten`, `teilbestaetigung528_lesarten`, `gegenstand528_beispiele`, `besitzstoerung528_beispiele`, `antrag528_beispiele`, `ausserordentlich528_beispiele`, `mutwille528_beispiele`):** Die Ausschlüsse des Abs 2 sind je Ziffer notwendige Folgen; ‚jedenfalls unzulässig‘ ist `ausgeschlossen`, sonst folgt nichts. Für Besitzstörungsklagen, die nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht wurden, gilt nur Abs 2 Z 3 bis 5; Abs 2a und 3 entfallen, der außerordentliche Revisionsrekurs steht nach Abs 3a offen.
* **Begründung und Berechnungen (`begruendung528a_lesarten`, `berechnungen528a_beispiele`):** Für Entscheidungen des Obersten Gerichtshofs über Rekurse gelten § 510 Abs 1 letzter Satz und Abs 3 sinngemäß.
* **Parteiantrag (`antrag528b_beispiele`, `unterbrechung528b_lesarten`, `verstoss528b_beispiele`, `handlung528b_beispiele`, `fortsetzung528b_beispiele`):** Der Antrag lässt die Prüfung der Zulässigkeit des Rechtsmittels unberührt und die vorläufige Verbindlichkeit, Rechtsgestaltungswirkung und Vollstreckbarkeit wirken; nach dem Erkenntnis ist das Verfahren fortzusetzen, das Gericht ist an den Spruch gebunden.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Nur‘ nennt eine notwendige Bedingung: Fehlt sie, ist die Folge `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts. ‚Jedenfalls unzulässig‘ ist `ausgeschlossen`, wenn der Tatbestand vorliegt, sonst folgt aus der Ziffer nichts.
* Wertgrenzen: 5 000 Euro (500 000 Cent) und 30 000 Euro (3 000 000 Cent) wie bei der Revision (`Revisionszulaessigkeit502.grenzeRevisionZulassung`); die Ausnahmen des § 502 Abs 4 und 5 sind Eingaben der Lage (`Revisionszulaessigkeit502.Streitigkeit502`). Rechtsprechung zum Entscheidungsgegenstand bei nicht in Geld bestehendem Streitgegenstand (RS0042438) ist ohne Schillingbeträge nur als Pflicht zum Ausspruch abgebildet.
* Abs 3a: Das Fenster für Besitzstörungsklagen reicht vom 1. Jänner 2026 bis zum 31. Dezember 2030 (‚nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031‘); die Besitzstörung selbst (§ 49 Abs 2 Z 4 JN) ist eine Wertung der Eingabe.
* Abs 2 Z 1a ‚vorbehaltlich des Abs 2a‘: Der Fall des Abänderungsantrags ist in der Lage als `abgeaendertNachAbs2a` erfasst und verhält sich wie der Fall des § 508 Abs 3 bei § 502 Abs 3 und 4.
* Der Parteiantrag nach § 528b verweist auf das VfGG; dessen Text ist nicht abgefragt und nicht modelliert. Die Rechtssätze zur Unterbrechung (RS0142753, RS0131361, RS0131360, RS0131020) sind OGH-Rechtssätze; ob sie sich auf Rekurse und Revisionsrekurse gleichermaßen erstrecken, ist nur für den Revisionsrekurs der Text von RS0131361.

## Mutationstest

`tools/mutiere.py AustrianLawLean/ZPO/Revisionsrekurs526.lean --mut … -j 2` (ohne die Musterlagen und Beispiele): 107 Mutanten, 89 gültig, 77 getötet, 12 überlebt, 18 ungültig (Fehler in einer Definition). Alle 12 Überlebenden sind gleichwertig: Sie vertauschen die Operanden kommutativer Verknüpfungen (`Wertung.und`, `Wertung.oder`, `kombiniere`, die Summanden in `Bevollmaechtigte34.tagesfristEnde`).

Das Werkzeug fand keinen Mutanten für `bindungAnErheblicheRechtsfrage526` (konstanter Wert); die Handmutante `.nichtGeregelt` überlebte den ersten Stand, der Satz `bindung526_beispiele` tötet sie. Zwei weitere Handmutanten überlebten (Abs 4 durch Abs 3 in `revisionsrekursZ1a_528` ersetzt, `fuerNichtZulaessigErklaert` in `ausserordentlicherRevisionsrekurs528` auf `true` gesetzt); die Fälle ‚familienrechtliche Streitigkeit bis 5 000 Euro‘ und ‚Revisionsrekurs ohne Ausspruch‘ stehen jetzt in `grenzen528_beispiele` und `ausserordentlich528_beispiele`.

Sätze ohne brechenden Mutanten (bindung526_unerheblich, bindung526_beispiele, sachentscheidung526_beispiele, abs1_528_beispiele, teilbestaetigung528_lesarten, gegenstand528_beispiele, aufhebungMitAusspruch527_beispiele, begruendung528a_lesarten, berechnungen528a_beispiele): Sie prüfen die Zweige von Definitionen, für die das Werkzeug keinen gültigen Mutanten fand (reine Wertetabellen, Weiterleitungen, konstante Werte), oder die Unerheblichkeit einer Eingabe (`rfl`). Definitionen ohne gültigen Mutanten: erhebungenVeranlassen526, bindungAnErheblicheRechtsfrage526, nichtigkeitImRekursverfahren526, sachentscheidungDurchObersteGerichtshof526, revisionsrekursZ1_528, revisionsrekursZ1a_528, bestaetigenderTeilAnfechtbar528, revisionsrekursZ3bis5_528, antragNachAbs2a528, ausserordentlicherRevisionsrekurs528, begruendungBeiRekursentscheidung528a, aufhebungWegenBerechnungen528a, unterbrechungspflicht528b. Dafür 29 Handmutanten (Ausgang-Literale, Hilfsfunktionen, bei den Weiterleitungen an § 502, § 505, § 508 und § 510 das Argument: die Wertgrenze, den Ausspruch oder die Lesart ersetzt): alle gültig und nach den zwei Nachträgen getötet.

Definitionen ohne Killer: `revisionsrekursNachAbs1_528` und `rekursGegenAufhebungMitAusspruch527`: Der einzige Mutant vertauscht die Operanden von `Wertung.und` in der Weiterleitung an `Revisionszulaessigkeit502.revisionNachAbs1`, gleichwertig; die Hilfsfunktion selbst ist in `Revisionszulaessigkeit502` mutiert und von `abs1_528_beispiele` mit geprüft.
**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def antragNachAbs2a528`, `-j 2`):** Die Definition hat die Eingabe `verweisSchliesstAbs5Aus` bekommen (Lesart des Verweises auf § 502 Abs 3 und 5, wie in Modul 508): 2 Mutanten des Werkzeugs, beide ungültig (Typfehler der Argumentvertauschung), also keine gültigen Mutanten. Handmutanten (alle gültig und getötet): die Lesart durch `.ja`, `.nein` und `.offen` ersetzt, der Entscheidungsgegenstand durch 0, der Ausspruch durch `true` und die Besitzstörung durch `.nein`; der neue Satz `antrag528_lesarten_abs5` unterscheidet die Lesarten in einer Arbeitsrechtssache.

## Nicht modelliert

Nicht abgebildet sind das Exekutions- und Insolvenzverfahren (RS0002321, RS0132903, RS0012387, RS0044101), das Außerstreitverfahren (RS0044016), das Verbot der Schlechterstellung (RS0043939), die überholte Rechtslage vor 1989 (RS0044323), die Kosten des Parteiantrags (RI0100209), der Text des VfGG und die Beträge der Schillingzeit in RS0042438. Die Besetzung des Senats und die Form der Beschlussausfertigung sind nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 526 bis 528b ZPO, OGH RS0044191, RS0044238, RS0111093, RS0007218, RS0142753, RS0131361 | `teilbestaetigung528_lesarten`, `massgabe528_lesarten`, `aufhebung527_lesarten`, `unterbrechung528b_lesarten`, `grenzen528_beispiele`, `besitzstoerung528_beispiele`

namespace AustrianLawLean.ZPO.Revisionsrekurs526

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrensgang (Datum)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (Streitigkeit502 keineAusnahme keineWertgrenzen ausschlussWenn notwendigeBedingung
  kombiniere revisionNachAbs1 revisionUnzulaessigAbs2 revisionUnzulaessigAbs3 revisionUnzulaessigAbs4)
open AustrianLawLean.ZPO.Revisionserhebung505 (ausserordentlicheRevisionErhebbar)
open AustrianLawLean.ZPO.Revisionsverfahren508 (Lesart antragNach508Moeglich mutwillensstrafeZuVerhaengen begruendung510
  aufhebungWegenBerechnungen510 Erledigung510 Begruendung510 Gegenstand510 Lage510)

/-! ## Entscheidung über den Rekurs (§ 526) -/

/-- **§ 526 Abs 1 Satz 1:** Über den Rekurs ist ohne vorhergehende mündliche Verhandlung in nicht öffentlicher Sitzung durch Beschluss zu entscheiden: `besteht`, wenn weder mündlich verhandelt noch öffentlich getagt wird; sonst `ausgeschlossen`.
    * @key p526/abs1/satz1 -/
def entscheidungsweise526 (muendlicheVerhandlung oeffentlicheSitzung : Bool) : Ausgang :=
  if muendlicheVerhandlung || oeffentlicheSitzung then .ausgeschlossen else .besteht

/-- **§ 526 Abs 1 Satz 2:** Vor der Entscheidung kann das Rekursgericht die ihm nothwendig scheinenden Erhebungen veranlassen: Befugnis (`besteht`), wenn dem Gericht Erhebungen notwendig scheinen (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * @key p526/abs1/satz2 -/
def erhebungenVeranlassen526 (erhebungenNotwendigScheinend : Wertung) : Ausgang :=
  Ausgang.ausWertung erhebungenNotwendigScheinend

/-- Der Oberste Gerichtshof kann zur Prüfung der Rechtzeitigkeit eines Rechtsmittels selbst Erhebungen durchführen (OGH RS0036430): `besteht`, wenn er die Rechtzeitigkeit zu prüfen hat; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526 Abs 1. -/
def erhebungZurRechtzeitigkeit526 (durchObersteGerichtshof rechtzeitigkeitZuPruefen : Bool) : Ausgang :=
  if durchObersteGerichtshof && rechtzeitigkeitZuPruefen then .besteht else .nichtGeregelt

/-- **§ 526 Abs 2 Satz 1:** Ein unzulässiger oder verspäteter Rekurs ist sofort zu verwerfen: `besteht` (Pflicht), wenn der Rekurs unzulässig oder verspätet ist (`ja`); sonst ‚nicht geregelt‘; `offen`, wenn es offen ist. Den Zeitpunkt (‚sofort‘) bildet das Modell nicht ab.
    * @key p526/abs2/satz1 -/
def verwerfung526 (unzulaessig verspaetet : Wertung) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder unzulaessig verspaetet)

/-- **§ 526 Abs 2 Satz 2:** Der Oberste Gerichtshof ist bei der Prüfung der Zulässigkeit des Rekurses an die Beurteilung des Gerichts zweiter Instanz über das Vorliegen einer erheblichen Rechtsfrage nicht gebunden: Die Bindung ist `ausgeschlossen`, wie auch immer die zweite Instanz entschieden hat (die Eingabe `_beurteilungDerZweitenInstanz` ist unerheblich, Satz `bindung526_unerheblich`).
    * @key p526/abs2/satz2 -/
def bindungAnErheblicheRechtsfrage526 (_beurteilungDerZweitenInstanz : Wertung) : Ausgang := .ausgeschlossen

/-- **§ 526 Abs 3:** Auf Rekursentscheidungen sind die §§ 500 und 500a sinngemäß anzuwenden: `besteht`, wenn es sich um eine Rekursentscheidung handelt; sonst regelt Abs 3 nichts.
    * @key p526/abs3 -/
def entscheidungsvorschriften526 (rekursentscheidung : Bool) : Ausgang :=
  if rekursentscheidung then .besteht else .nichtGeregelt

/-- Eine dem Hauptverfahren anhaftende Nichtigkeit ist im Rekursverfahren nur wahrzunehmen, wenn sie auf die Erledigung der angefochtenen Entscheidung Einfluss hat (OGH RS0007416, ‚nur im Rahmen der Anfechtung‘, notwendige Bedingung): Fehlt der Einfluss (`nein`), ist die amtswegige Wahrnehmung `ausgeschlossen`; besteht er, folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526. -/
def nichtigkeitImRekursverfahren526 (einflussAufDieErledigung : Wertung) : Ausgang :=
  notwendigeBedingung einflussAufDieErledigung

/-- Auch bei Zurückweisung des Rekurses als unzulässig hat das Rekursgericht bei nicht in Geld bestehendem Streitgegenstand einen Wertausspruch zu treffen (OGH RS0042438; die Schillingbeträge der Entscheidung sind überholt): `besteht`, wenn der Streitgegenstand nicht in Geld besteht; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526 und § 528. -/
def wertausspruchBeiZurueckweisung526 (streitgegenstandInGeld : Bool) : Ausgang :=
  if streitgegenstandInGeld then .nichtGeregelt else .besteht

/-- Fehlt ein für die Anfechtbarkeit notwendiger Ausspruch in der angefochtenen Entscheidung, hat ihn das Gericht zweiter Instanz in sinngemäßer Anwendung des § 420 (bis 23. Dezember 2026 § 423) nachzutragen (OGH RS0041371): `besteht`, wenn er fehlt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526. -/
def fehlenderAusspruchNachtragen526 (ausspruchFehlt : Bool) : Ausgang :=
  if ausspruchFehlt then .besteht else .nichtGeregelt

/-- Im Verfahren über einen Wiedereinsetzungsantrag und über die Aufhebung der Vollstreckbarkeitsbestätigung bedarf es keiner selbständigen Bewertung des Streitgegenstands durch das Rechtsmittelgericht (OGH RS0126302): Die selbständige Bewertung ist dort `ausgeschlossen`; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526. -/
def bewertungImWiedereinsetzungsverfahren526 (wiedereinsetzungOderAufhebungDerVollstreckbarkeitsbestaetigung : Bool) : Ausgang :=
  if wiedereinsetzungOderAufhebungDerVollstreckbarkeitsbestaetigung then .ausgeschlossen else .nichtGeregelt

/-- Ein Mangel des erstgerichtlichen Verfahrens, den das Rekursgericht nicht als solchen erkannt hat, kann im Revisionsrekursverfahren nicht abermals geltend gemacht werden (OGH RS0043919): `ausgeschlossen`, wenn das Rekursgericht ihn nicht als Mangel erkannt hat; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526. -/
def mangelErsterInstanzImRevisionsrekurs526 (vomRekursgerichtNichtAlsMangelErkannt : Bool) : Ausgang :=
  if vomRekursgerichtNichtAlsMangelErkannt then .ausgeschlossen else .nichtGeregelt

/-- Der Oberste Gerichtshof kann in Stattgebung eines Revisionsrekurses nur dann sogleich in der Sache selbst entscheiden, wenn das Rekursgericht die Sache in merito behandelt hat (OGH RS0007060, ‚Voraussetzung dafür‘: notwendige Bedingung): Fehlt das (`nein`), ist die Sachentscheidung `ausgeschlossen`; ist es erfüllt, folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526. -/
def sachentscheidungDurchObersteGerichtshof526 (rekursgerichtInMeritoBehandelt : Wertung) : Ausgang :=
  notwendigeBedingung rekursgerichtInMeritoBehandelt

/-- Das Neuerungsverbot gilt im Rekursverfahren und im Verfahren gegen eine einstweilige Verfügung (OGH RS0002445), erfasst aber nur das Vorbringen der Parteien, nicht von Amts wegen zu beachtende Umstände wie die Rechtswegzulässigkeit (OGH RS0108589): Neues Vorbringen ist `ausgeschlossen`, wenn es nicht von Amts wegen zu beachten ist (`nein`); ist es von Amts wegen zu beachten (`ja`), regelt der Rechtssatz nichts (‚nicht geregelt‘); ohne neues Vorbringen ‚nicht geregelt‘; `offen`, wenn es offen ist.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 526 (mit § 482). -/
def neuerungImRevisionsrekurs526 (neuesVorbringen : Bool) (vonAmtsWegenZuBeachten : Wertung) : Ausgang :=
  if neuesVorbringen then ausschlussWenn (Wertung.nicht vonAmtsWegenZuBeachten) else .nichtGeregelt

/-! ## Zulässigkeit des Revisionsrekurses (§ 528) -/

/-- Die Gegenstände des Abs 2 Z 3 bis 5, bei denen der Revisionsrekurs jedenfalls unzulässig ist. -/
inductive Gegenstand528 where
  /-- Der Kostenpunkt (Z 3). -/
  | kostenpunkt
  /-- Die Verfahrenshilfe (Z 4). -/
  | verfahrenshilfe
  /-- Die Gebühren der Sachverständigen (Z 5). -/
  | gebuehrenDerSachverstaendigen
  /-- Ein anderer Gegenstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Lesart zum teilweise bestätigten Beschluss über mehrere Begehren: OGH RS0044238 (`zusammenrechnungNachJn55`: Einheit nur bei Zusammenrechnung nach § 55 Abs 1 JN) oder RS0044191 (`innerlichZusammengehoerig`: Begehren, die innerlich zusammengehören). -/
inductive LesartTeilbestaetigung528 where
  | zusammenrechnungNachJn55
  | innerlichZusammengehoerig
  deriving DecidableEq, Repr

/-- Die Lage eines Revisionsrekurses für § 528: Entscheidungsgegenstand in Cent, die Streitigkeit nach § 502 Abs 4 und 5, die Aussprüche des Rekursgerichts, die Bestätigung, der Gegenstand, die Besitzstörung mit dem Datum der Klage und die Rechtsfrage. Jedes Merkmal ist eine Eingabe ohne Voreinstellung. -/
structure Revisionsrekurslage528 where
  /-- Entscheidungsgegenstand in Cent. -/
  entscheidungsgegenstand : Nat
  /-- Welche Streitigkeit des § 502 Abs 4 oder 5 vorliegt. -/
  streit : Streitigkeit502
  /-- Das Rekursgericht hat ausgesprochen, dass der Revisionsrekurs nicht zulässig ist. -/
  fuerNichtZulaessigErklaert : Bool
  /-- Der Ausspruch ist nach Abs 2a (Antrag nach § 508) abgeändert worden. -/
  abgeaendertNachAbs2a : Bool
  /-- Der erstrichterliche Beschluss ist zur Gänze bestätigt worden. -/
  zurGaenzeBestaetigt : Wertung
  /-- Die Klage ist ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden. -/
  klageAusFormellenGruendenZurueckgewiesen : Wertung
  /-- Der Gegenstand des Revisionsrekurses (Z 3 bis 5). -/
  gegenstand : Gegenstand528
  /-- Es handelt sich um eine Streitigkeit wegen Besitzstörung (§ 49 Abs 2 Z 4 JN). -/
  besitzstoerung : Wertung
  /-- Das Datum, an dem die Besitzstörungsklage eingebracht wurde. -/
  klageEingebracht : Datum
  /-- Die Entscheidung hängt von einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts ab. -/
  rechtsfrageHaengtAb : Wertung
  /-- Der Rechtsfrage kommt erhebliche Bedeutung zu. -/
  erheblicheBedeutung : Wertung

/-- Ein Muster für die Beispiele (keine Voreinstellung der Eingabe): 10 000 Euro, keine Ausnahme-Streitigkeit, Ausspruch ‚nicht zulässig‘, keine Bestätigung, kein Besitzstörungsverfahren, Rechtsfrage von erheblicher Bedeutung.
    * Keine Stelle des Gesetzes; Muster. -/
def lage528Muster : Revisionsrekurslage528 :=
  { entscheidungsgegenstand := 1000000, streit := keineAusnahme, fuerNichtZulaessigErklaert := true, abgeaendertNachAbs2a := false,
    zurGaenzeBestaetigt := .nein, klageAusFormellenGruendenZurueckgewiesen := .nein, gegenstand := .sonstiger,
    besitzstoerung := .nein, klageEingebracht := ⟨2024, 1, 1⟩, rechtsfrageHaengtAb := .ja, erheblicheBedeutung := .ja }

/-- **§ 528 Abs 1:** Der Revisionsrekurs ist nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage abhängt, der erhebliche Bedeutung zukommt (wie `Revisionszulaessigkeit502.revisionNachAbs1`, ‚nur‘: notwendige Bedingung): Fehlt eines von beiden, ist der Revisionsrekurs nach Abs 1 `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts (‚nicht geregelt‘).
    * @key p528/abs1 -/
def revisionsrekursNachAbs1_528 (rechtsfrageHaengtAb erheblicheBedeutung : Wertung) : Ausgang :=
  revisionNachAbs1 rechtsfrageHaengtAb erheblicheBedeutung

/-- Das Fenster des Abs 3a für Besitzstörungsklagen: eingebracht nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031.
    * @key p528/abs3a/satz1 -/
def klageImBesitzstoerungsfenster528 (klageEingebracht : Datum) : Bool :=
  Grundlagen.Datum.le ⟨2026, 1, 1⟩ klageEingebracht && Grundlagen.Datum.le klageEingebracht ⟨2030, 12, 31⟩

/-- **§ 528 Abs 3a Satz 1 (Geltung):** Abs 3a gilt für Streitigkeiten wegen Besitzstörung, deren Klage im Fenster eingebracht wurde (`ja`), sonst nicht (`nein`); `offen`, wenn die Besitzstörung offen ist.
    * @key p528/abs3a/satz1 -/
def abs3aGilt528 (besitzstoerung : Wertung) (klageEingebracht : Datum) : Wertung :=
  Wertung.und besitzstoerung (if klageImBesitzstoerungsfenster528 klageEingebracht then .ja else .nein)

/-- Eine Regel, die bei Geltung des Abs 3a nicht anzuwenden ist: Gilt Abs 3a (`ja`), ist das Ergebnis ‚nicht geregelt‘; gilt er nicht (`nein`), bleibt das Ergebnis; ist es offen, wird ein positives Ergebnis `offen`.
    * Keine eigene Stelle; Baustein zu `p528/abs3a/satz1`. -/
def entfaelltBeiAbs3a (gilt : Wertung) (a : Ausgang) : Ausgang :=
  match gilt with
  | .ja => .nichtGeregelt
  | .nein => a
  | .offen => if a = .nichtGeregelt then a else .offen

/-- **§ 528 Abs 2 Z 1:** Der Revisionsrekurs ist jedenfalls unzulässig, wenn der Entscheidungsgegenstand insgesamt 5 000 Euro nicht übersteigt, es sei denn, es handelt sich um Streitigkeiten nach § 502 Abs 4 oder 5 (wie `Revisionszulaessigkeit502.revisionUnzulaessigAbs2`): `ausgeschlossen`; bei Besitzstörung nach Abs 3a nicht anzuwenden.
    * @key p528/abs2/satz1
    * @key p528/abs2/z1 -/
def revisionsrekursZ1_528 (l : Revisionsrekurslage528) : Ausgang :=
  entfaelltBeiAbs3a (abs3aGilt528 l.besitzstoerung l.klageEingebracht) (revisionUnzulaessigAbs2 l.entscheidungsgegenstand l.streit)

/-- **§ 528 Abs 2 Z 1a:** Vorbehaltlich des Abs 2a ist der Revisionsrekurs jedenfalls unzulässig, wenn der Entscheidungsgegenstand 5 000, aber nicht insgesamt 30 000 Euro übersteigt (§ 502 Abs 3) und in familienrechtlichen Streitigkeiten nach § 49 Abs 2 Z 1 und 2 JN bis 30 000 Euro (§ 502 Abs 4), wenn das Gericht zweiter Instanz ausgesprochen hat, dass der Revisionsrekurs nicht zulässig ist: wie `Revisionszulaessigkeit502.revisionUnzulaessigAbs3` und `revisionUnzulaessigAbs4` (der Fall des Abs 2a ersetzt dort den Fall des § 508 Abs 3); bei Besitzstörung nach Abs 3a nicht anzuwenden.
    * @key p528/abs2/z1a -/
def revisionsrekursZ1a_528 (l : Revisionsrekurslage528) : Ausgang :=
  entfaelltBeiAbs3a (abs3aGilt528 l.besitzstoerung l.klageEingebracht)
    (kombiniere
      (revisionUnzulaessigAbs3 l.entscheidungsgegenstand l.fuerNichtZulaessigErklaert l.abgeaendertNachAbs2a l.streit)
      (revisionUnzulaessigAbs4 l.entscheidungsgegenstand l.fuerNichtZulaessigErklaert l.abgeaendertNachAbs2a l.streit))

/-- Ob eine Bestätigung ‚mit Maßgabe‘ den Beschluss zur Gänze bestätigt (OGH RS0111093, RS0074300): Nach dem Wortlaut offen (`Lesart.wortlaut`); nach der Rechtsprechung entscheidet, ob die Neufassung nur der Verdeutlichung dient, ohne die Rechtskraftwirkung zu berühren (`ja`: Bestätigung, `nein`: Abänderung).
    * Keine eigene Stelle; Rechtsprechung zu § 528 Abs 2 Z 2. -/
def bestaetigungMitMassgabe528 (l : Lesart) (nurVerdeutlichung : Wertung) : Wertung :=
  match l with
  | .wortlaut => .offen
  | .rechtsprechung => nurVerdeutlichung

/-- **§ 528 Abs 2 Z 2:** Der Revisionsrekurs ist jedenfalls unzulässig, wenn der angefochtene erstrichterliche Beschluss zur Gänze bestätigt worden ist, es sei denn, die Klage ist ohne Sachentscheidung aus formellen Gründen zurückgewiesen worden: `ausgeschlossen`, wenn beides zutrifft (Bestätigung ja, Zurückweisung nein); sonst ‚nicht geregelt‘; bei Besitzstörung nach Abs 3a nicht anzuwenden.
    * @key p528/abs2/z2 -/
def revisionsrekursZ2_528 (l : Revisionsrekurslage528) : Ausgang :=
  entfaelltBeiAbs3a (abs3aGilt528 l.besitzstoerung l.klageEingebracht)
    (ausschlussWenn (Wertung.und l.zurGaenzeBestaetigt (Wertung.nicht l.klageAusFormellenGruendenZurueckgewiesen)))

/-- Ob der bestätigende Teil eines teilweise bestätigten Beschlusses über mehrere Begehren mitangefochten werden kann: nach RS0044238 (`zusammenrechnungNachJn55`) nur, wenn die Ansprüche nach § 55 Abs 1 JN zusammenzurechnen sind (notwendige Bedingung: sonst `ausgeschlossen`, wenn erfüllt ‚nicht geregelt‘); nach RS0044191 (`innerlichZusammengehoerig`), wenn die Begehren innerlich zusammengehören (`besteht`, sonst ‚nicht geregelt‘).
    * Keine eigene Stelle; Rechtsprechung zu § 528 Abs 2 Z 2. -/
def bestaetigenderTeilAnfechtbar528 (l : LesartTeilbestaetigung528) (zusammenzurechnenNachJn55 innerlichZusammengehoerig : Wertung) : Ausgang :=
  match l with
  | .zusammenrechnungNachJn55 => notwendigeBedingung zusammenzurechnenNachJn55
  | .innerlichZusammengehoerig => Ausgang.ausWertung innerlichZusammengehoerig

/-- **§ 528 Abs 2 Z 3 bis 5:** Der Revisionsrekurs ist jedenfalls unzulässig über den Kostenpunkt, über die Verfahrenshilfe und über die Gebühren der Sachverständigen: `ausgeschlossen`; für andere Gegenstände regeln Z 3 bis 5 nichts.
    * @key p528/abs2/z3
    * @key p528/abs2/z4
    * @key p528/abs2/z5 -/
def revisionsrekursZ3bis5_528 : Gegenstand528 → Ausgang
  | .kostenpunkt => .ausgeschlossen
  | .verfahrenshilfe => .ausgeschlossen
  | .gebuehrenDerSachverstaendigen => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- **§ 528 Abs 2 Z 6 (mit Abs 3a Satz 1):** Der Revisionsrekurs ist jedenfalls unzulässig in Streitigkeiten wegen Besitzstörung (§ 49 Abs 2 Z 4 JN): `ausgeschlossen`, wenn die Klage nicht im Fenster des Abs 3a eingebracht wurde; für Klagen im Fenster gilt Z 6 nicht (‚nicht geregelt‘); `offen`, wenn die Besitzstörung offen ist.
    * @key p528/abs2/z6
    * @key p528/abs3a/satz1 -/
def revisionsrekursZ6_528 (besitzstoerung : Wertung) (klageEingebracht : Datum) : Ausgang :=
  if klageImBesitzstoerungsfenster528 klageEingebracht then .nichtGeregelt else ausschlussWenn besitzstoerung

/-- Die Ausschlüsse des Abs 2 zusammen, ohne Z 1a (die Voraussetzungen, auf die § 527 Abs 2 Satz 2 verweist): Z 1, Z 2, Z 3 bis 5 und Z 6.
    * Keine eigene Stelle; Baustein zu `p527/abs2/satz2`. -/
def ausschluesseOhneZ1a528 (l : Revisionsrekurslage528) : Ausgang :=
  kombiniere (kombiniere (revisionsrekursZ1_528 l) (revisionsrekursZ2_528 l))
    (kombiniere (revisionsrekursZ3bis5_528 l.gegenstand) (revisionsrekursZ6_528 l.besitzstoerung l.klageEingebracht))

/-- **§ 528 Abs 1, Abs 2, Abs 3a Satz 1 zusammen:** Ist der Revisionsrekurs nach den Voraussetzungen dieser Stellen ausgeschlossen? `ausgeschlossen`, wenn Abs 2 Z 1 bis 6 ihn jedenfalls ausschließen oder die Rechtsfrage (Abs 1) fehlt; `offen`, wenn das von einer offenen Wertung abhängt; sonst ‚nicht geregelt‘ (zulässig im vollen Sinn ist der Revisionsrekurs damit nicht schon).
    * @key p528/abs1
    * @key p528/abs2/satz1
    * @key p528/abs2/z1
    * @key p528/abs2/z1a
    * @key p528/abs2/z2
    * @key p528/abs2/z3
    * @key p528/abs2/z4
    * @key p528/abs2/z5
    * @key p528/abs2/z6
    * @key p528/abs3a/satz1 -/
def revisionsrekurs528 (l : Revisionsrekurslage528) : Ausgang :=
  kombiniere
    (kombiniere (ausschluesseOhneZ1a528 l) (revisionsrekursZ1a_528 l))
    (revisionsrekursNachAbs1_528 l.rechtsfrageHaengtAb l.erheblicheBedeutung)

/-- **§ 528 Abs 2a:** Die Bestimmungen über einen Antrag auf Abänderung des Ausspruchs nach § 500 Abs 2 Z 3 verbunden mit einer ordentlichen Revision (§ 508) sind sinngemäß anzuwenden: wie `Revisionsverfahren508.antragNach508Moeglich` (Annahme: ‚sinngemäß‘ ändert an den Wertgrenzen nichts); bei Besitzstörung nach Abs 3a nicht anzuwenden.
    * @key p528/abs2a -/
def antragNachAbs2a528 (l : Revisionsrekurslage528) (verweisSchliesstAbs5Aus : Wertung) : Ausgang :=
  entfaelltBeiAbs3a (abs3aGilt528 l.besitzstoerung l.klageEingebracht)
    (antragNach508Moeglich l.fuerNichtZulaessigErklaert l.entscheidungsgegenstand l.streit verweisSchliesstAbs5Aus)

/-- **§ 528 Abs 3 Satz 1:** Hat das Rekursgericht ausgesprochen, dass der ordentliche Revisionsrekurs nicht nach Abs 1 zulässig ist, so kann nur in den Fällen des § 505 Abs 4 ein außerordentlicher Revisionsrekurs erhoben werden (wie `Revisionserhebung505.ausserordentlicheRevisionErhebbar`, ‚nur‘: notwendige Bedingung): sonst `ausgeschlossen`; bei Besitzstörung nach Abs 3a nicht anzuwenden.
    * @key p528/abs3/satz1 -/
def ausserordentlicherRevisionsrekurs528 (l : Revisionsrekurslage528) : Ausgang :=
  entfaelltBeiAbs3a (abs3aGilt528 l.besitzstoerung l.klageEingebracht)
    (ausserordentlicheRevisionErhebbar l.fuerNichtZulaessigErklaert l.entscheidungsgegenstand l.streit)

/-- **§ 528 Abs 3 Satz 2 und Abs 3a Satz 3:** Für den außerordentlichen Revisionsrekurs gelten die Bestimmungen über die außerordentliche Revision sinngemäß: `besteht`, wenn es sich um einen solchen handelt; sonst regeln die Sätze nichts.
    * @key p528/abs3/satz2
    * @key p528/abs3a/satz3 -/
def verweisAufAusserordentlicheRevision528 (ausserordentlicherRevisionsrekurs : Bool) : Ausgang :=
  if ausserordentlicherRevisionsrekurs then .besteht else .nichtGeregelt

/-- **§ 528 Abs 3a Satz 2:** Hat das Rekursgericht in einem Besitzstörungsverfahren im Fenster des Abs 3a ausgesprochen, dass der ordentliche Revisionsrekurs nicht nach Abs 1 zulässig ist, kann ein außerordentlicher Revisionsrekurs erhoben werden: `besteht`, wenn Abs 3a gilt und der Ausspruch ergangen ist; sonst ‚nicht geregelt‘; `offen`, wenn die Geltung offen ist.
    * @key p528/abs3a/satz2 -/
def ausserordentlicherRevisionsrekursBesitzstoerung528 (fuerNichtZulaessigErklaert : Bool) (besitzstoerung : Wertung) (klageEingebracht : Datum) : Ausgang :=
  if fuerNichtZulaessigErklaert then Ausgang.ausWertung (abs3aGilt528 besitzstoerung klageEingebracht) else .nichtGeregelt

/-- **§ 528 Abs 4:** Findet das Rekursgericht, dass ein gegen den Beschluss eines Gerichts zweiter Instanz erhobener Rekurs mutwillig oder nur zur Verzögerung der Sache angebracht wurde, ist gegen den Beschwerdeführer auf eine Mutwillensstrafe zu erkennen (wie `Revisionsverfahren508.mutwillensstrafeZuVerhaengen`): `besteht` (Pflicht), wenn der Rekurs gegen einen Beschluss der zweiten Instanz gerichtet ist und eines der Merkmale vorliegt; sonst ‚nicht geregelt‘.
    * @key p528/abs4 -/
def mutwillensstrafe528 (gegenBeschlussDerZweitenInstanz : Bool) (mutwillig nurZurVerzoegerung : Wertung) : Ausgang :=
  if gegenBeschlussDerZweitenInstanz then mutwillensstrafeZuVerhaengen mutwillig nurZurVerzoegerung else .nichtGeregelt

/-! ## Weitere Anordnungen und Aufhebungsbeschlüsse (§ 527) -/

/-- **§ 527 Abs 1:** Wird dem Rekurs stattgegeben, kann das Rekursgericht die infolge seines Anspruchs etwa erforderlichen weiteren Anordnungen demjenigen Gericht oder Richter übertragen, von dem der angefochtene Beschluss erlassen war: Befugnis (`besteht`), wenn dem Rekurs stattgegeben wird; sonst ‚nicht geregelt‘.
    * @key p527/abs1 -/
def weitereAnordnungenUebertragbar527 (rekursStattgegeben : Bool) : Ausgang :=
  if rekursStattgegeben then .besteht else .nichtGeregelt

/-- Der Aufhebungsbeschluss des Rekursgerichts: ob aufgehoben wurde, ob eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen wurde, ob es sich um eine „echte“ Aufhebung handelt und ob das Rekursgericht den Rekurs für zulässig erklärt hat. Die Gründe der Aufhebung sind kein Eingabewert (OGH RS0044098, RS0044102). -/
structure Aufhebung527 where
  /-- Der angefochtene Beschluss ist in zweiter Instanz aufgehoben worden. -/
  aufgehoben : Bool
  /-- Dem Gericht erster Instanz ist eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen worden. -/
  neuerlicheEntscheidungAufgetragen : Wertung
  /-- Es ist ein „echter“ Aufhebungsbeschluss, kein in Wahrheit abändernder. -/
  echterAufhebungsbeschluss : Wertung
  /-- Das Rekursgericht hat den Rekurs dagegen für zulässig erklärt. -/
  zulaessigkeitAusgesprochen : Bool

/-- **§ 527 Abs 2 Satz 1:** Wird der angefochtene Beschluss in zweiter Instanz aufgehoben und dem Gericht erster Instanz eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen, so ist ein Rekurs dagegen nur zulässig, wenn das Rekursgericht dies ausgesprochen hat (‚nur‘: notwendige Bedingung): Ohne Ausspruch ist der Rekurs `ausgeschlossen`; mit Ausspruch folgt daraus allein nichts (‚nicht geregelt‘); gilt die Regel nicht (keine Aufhebung, kein Ergänzungsauftrag, nach der Rechtsprechung kein „echter“ Aufhebungsbeschluss), regelt Satz 1 nichts. Nach dem Wortlaut gilt die Regel für jede Aufhebung mit Auftrag; nach der Rechtsprechung nur für „echte“ Aufhebungsbeschlüsse (OGH RS0007218, RS0044033, RS0044035).
    * @key p527/abs2/satz1 -/
def rekursGegenAufhebung527 (l : Lesart) (a : Aufhebung527) : Ausgang :=
  if a.aufgehoben then
    match (match l with
      | .wortlaut => a.neuerlicheEntscheidungAufgetragen
      | .rechtsprechung => Wertung.und a.neuerlicheEntscheidungAufgetragen a.echterAufhebungsbeschluss) with
    | .ja => notwendigeBedingung (if a.zulaessigkeitAusgesprochen then .ja else .nein)
    | .nein => .nichtGeregelt
    | .offen => if a.zulaessigkeitAusgesprochen then .nichtGeregelt else .offen
  else .nichtGeregelt

/-- Ob die Voraussetzungen nicht ausgeschlossen sind (Baustein): `ausgeschlossen` ist `nein`, `offen` ist `offen`, sonst `ja`.
    * Keine eigene Stelle; Baustein zu `p527/abs2/satz2`. -/
def nichtAusgeschlossen527 : Ausgang → Wertung
  | .ausgeschlossen => .nein
  | .offen => .offen
  | _ => .ja

/-- **§ 527 Abs 2 Satz 2:** Das Rekursgericht darf den Ausspruch nur treffen, wenn es die Voraussetzungen für die Zulässigkeit des Revisionsrekurses nach § 528 für gegeben erachtet; § 528 Abs 2 Z 1a, Abs 2a und 3 gilt nicht (‚nur‘: notwendige Bedingung): Sind die Voraussetzungen (Abs 1 und Abs 2 Z 1, 2 bis 6, ohne Z 1a) nicht gegeben, ist der Ausspruch `ausgeschlossen`; sind sie gegeben, folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn es offen ist.
    * @key p527/abs2/satz2 -/
def ausspruchDarfGetroffenWerden527 (l : Revisionsrekurslage528) : Ausgang :=
  notwendigeBedingung
    (nichtAusgeschlossen527
      (kombiniere (ausschluesseOhneZ1a528 l) (revisionsrekursNachAbs1_528 l.rechtsfrageHaengtAb l.erheblicheBedeutung)))

/-- Ein Aufhebungsbeschluss, in dem die Zulässigkeit des Rekurses an den Obersten Gerichtshof ausgesprochen wurde, ist nur anfechtbar, wenn die Entscheidung von einer Rechtsfrage abhängt, der erhebliche Bedeutung zukommt (OGH RS0107971; wie `revisionsrekursNachAbs1_528`, notwendige Bedingung).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 527 Abs 2. -/
def rekursGegenAufhebungMitAusspruch527 (rechtsfrageHaengtAb erheblicheBedeutung : Wertung) : Ausgang :=
  revisionsrekursNachAbs1_528 rechtsfrageHaengtAb erheblicheBedeutung

/-! ## Begründung und Aufhebung bei Entscheidungen über Rekurse (§ 528a) -/

/-- **§ 528a (§ 510 Abs 3):** Auf die Entscheidungen des Obersten Gerichtshofs über Rekurse ist § 510 Abs 3 sinngemäß anzuwenden; wie `Revisionsverfahren508.begruendung510`, auch mit der Lesart Rechtsprechung zum Rekurs gegen den Aufhebungsbeschluss nach § 519 Abs 2 (OGH RS0043691).
    * @key p528a/t1 -/
def begruendungBeiRekursentscheidung528a (l : Lesart) (e : Erledigung510) : Begruendung510 :=
  begruendung510 l e

/-- **§ 528a (§ 510 Abs 1 letzter Satz):** Auf die Entscheidungen des Obersten Gerichtshofs über Rekurse ist § 510 Abs 1 letzter Satz sinngemäß anzuwenden: Der Oberste Gerichtshof kann überdies aufheben und zur neuerlichen Entscheidung zurückverweisen, wenn sich aus der Lösung einer erheblichen Rechtsfrage zur abschließenden Entscheidung die Notwendigkeit näherer Prüfung oder eingehender Berechnungen ergibt: wie `Revisionsverfahren508.aufhebungWegenBerechnungen510`.
    * @key p528a/t1 -/
def aufhebungWegenBerechnungen528a (l : Lesart) (g : Gegenstand510) (lage : Lage510) : Ausgang :=
  aufhebungWegenBerechnungen510 l g lage

/-! ## Parteiantrag auf Normenkontrolle (§ 528b) -/

/-- **§ 528b Abs 1 Satz 1:** Die Voraussetzungen und die Wirkung des Antrags einer Partei nach Art 139 Abs 1 Z 4, Art 139a, Art 140 Abs 1 Z 1 lit d und Art 140a B-VG richten sich nach dem Verfassungsgerichtshofgesetz 1953: Verweis (`besteht`), wenn ein solcher Antrag gestellt ist; sonst regelt Satz 1 nichts. Das VfGG selbst ist nicht abgebildet.
    * @key p528b/abs1/satz1 -/
def voraussetzungenNachVfGG528b (parteiantragAnVerfassungsgerichtshof : Bool) : Ausgang :=
  if parteiantragAnVerfassungsgerichtshof then .besteht else .nichtGeregelt

/-- **§ 528b Abs 1 Satz 2:** Die Verständigung des Verfassungsgerichtshofs von der Antragstellung ist zum Prozessakt zu nehmen und dem Gegner zur Kenntnis zu bringen: `besteht` (Pflicht), wenn die Verständigung eingelangt ist; sonst ‚nicht geregelt‘.
    * @key p528b/abs1/satz2 -/
def verstaendigungZumAkt528b (verstaendigungEingelangt : Bool) : Ausgang :=
  if verstaendigungEingelangt then .besteht else .nichtGeregelt

/-- **§ 528b Abs 2 Satz 1:** Die Prüfung der und die Entscheidung über die Rechtzeitigkeit und Zulässigkeit des mit dem Antrag erhobenen Rechtsmittels wird durch die Antragstellung nicht berührt: Die Prüfung bleibt (`besteht`), wenn der Antrag gestellt ist; sonst regelt Satz 1 nichts.
    * @key p528b/abs2/satz1 -/
def pruefungDesRechtsmittelsBleibt528b (parteiantragGestellt : Bool) : Ausgang :=
  if parteiantragGestellt then .besteht else .nichtGeregelt

/-- **§ 528b Abs 2 Satz 2:** Von einer rechtskräftigen Zurückweisung des Rechtsmittels als verspätet oder sonst unzulässig sowie von einer wirksamen Zurücknahme des Rechtsmittels hat das Gericht den Verfassungsgerichtshof unverzüglich in Kenntnis zu setzen: `besteht` (Pflicht), wenn eines von beiden eingetreten ist; sonst ‚nicht geregelt‘. Den Zeitpunkt (‚unverzüglich‘) bildet das Modell nicht ab.
    * @key p528b/abs2/satz2 -/
def inKenntnisSetzenDesVerfassungsgerichtshofs528b (zurueckweisungRechtskraeftig zuruecknahmeWirksam : Bool) : Ausgang :=
  if zurueckweisungRechtskraeftig || zuruecknahmeWirksam then .besteht else .nichtGeregelt

/-- Die Handlungen, Anordnungen und Entscheidungen des § 528b Abs 2 Satz 3 und andere. -/
inductive Handlung528b where
  /-- Betrifft die vorläufige Verbindlichkeit einer Entscheidung. -/
  | vorlaeufigeVerbindlichkeit
  /-- Betrifft die Rechtsgestaltungswirkung einer Entscheidung. -/
  | rechtsgestaltungswirkung
  /-- Betrifft die Vollstreckbarkeit einer Entscheidung. -/
  | vollstreckbarkeit
  /-- Eine andere Handlung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 528b Abs 2 Satz 3:** Handlungen, Anordnungen oder Entscheidungen, die die vorläufige Verbindlichkeit, Rechtsgestaltungswirkung oder Vollstreckbarkeit einer Entscheidung betreffen, können ungeachtet der Antragstellung vorgenommen oder getroffen werden: Befugnis (`besteht`) für diese drei Arten bei gestelltem Antrag; für andere Handlungen und ohne Antrag regelt Satz 3 nichts.
    * @key p528b/abs2/satz3 -/
def vornahmeTrotzAntrag528b (parteiantragGestellt : Bool) (h : Handlung528b) : Ausgang :=
  if parteiantragGestellt then
    match h with
    | .vorlaeufigeVerbindlichkeit => .besteht
    | .rechtsgestaltungswirkung => .besteht
    | .vollstreckbarkeit => .besteht
    | .sonstige => .nichtGeregelt
  else .nichtGeregelt

/-- **§ 528b Abs 3 Satz 1:** Nach Einlangen des Erkenntnisses des Verfassungsgerichtshofs ist das Verfahren unverzüglich von Amts wegen vor dem Rechtsmittelgericht fortzusetzen: `besteht` (Pflicht), wenn das Erkenntnis eingelangt ist; sonst ‚nicht geregelt‘. Den Zeitpunkt (‚unverzüglich‘) bildet das Modell nicht ab.
    * @key p528b/abs3 -/
def fortsetzungNachErkenntnis528b (erkenntnisEingelangt : Bool) : Ausgang :=
  if erkenntnisEingelangt then .besteht else .nichtGeregelt

/-- **§ 528b Abs 3 Satz 2 (Halbsatz nach dem Strichpunkt):** Das Rechtsmittelgericht ist bei seiner Entscheidung über das Rechtsmittel an den Spruch des Verfassungsgerichtshofs gebunden: Die Bindung besteht (`besteht`), wenn das Erkenntnis eingelangt ist; sonst ‚nicht geregelt‘.
    * @key p528b/abs3 -/
def bindungAnSpruchDesVerfassungsgerichtshofs528b (erkenntnisEingelangt : Bool) : Ausgang :=
  if erkenntnisEingelangt then .besteht else .nichtGeregelt

/-- Die Lage der Unterbrechung des Rechtsmittelverfahrens bei einem Parteiantrag (OGH RS0142753, RS0131361, RS0131020): Wertungen und Tatsachen ohne Voreinstellung. -/
structure Antragslage528b where
  /-- Der Antrag wurde erst gleichzeitig mit dem Rechtsmittel gestellt (RS0131020). -/
  antragGleichzeitigMitRechtsmittel : Bool
  /-- Das Rechtsmittelgericht hat durch eine Mitteilung des Verfassungsgerichtshofs Kenntnis vom Antrag. -/
  kenntnisDurchMitteilung : Bool
  /-- Das Rechtsmittel ist rechtzeitig und zulässig. -/
  rechtsmittelRechtzeitigUndZulaessig : Wertung
  /-- Die Mitteilung kam aus Sicht des Rechtsmittelgerichts verspätet (RS0131361). -/
  mitteilungVerspaetet : Bool
  /-- Die Voraussetzungen der Innehaltung nach dem VfGG liegen vor. -/
  voraussetzungenDerInnehaltungVorliegen : Wertung

/-- Die Pflicht, das Rechtsmittelverfahren zu unterbrechen (`Lesart.rechtsprechung`, OGH RS0142753): `besteht`, wenn das Rechtsmittelgericht durch Mitteilung Kenntnis hat und das Rechtsmittel rechtzeitig und zulässig ist; bei gleichzeitig mit dem Rechtsmittel gestelltem Antrag ist die Pflicht `ausgeschlossen` (RS0131020). Nach dem Wortlaut ist die Unterbrechung nicht geregelt.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 528b Abs 2. -/
def unterbrechungspflicht528b (l : Lesart) (a : Antragslage528b) : Ausgang :=
  match l with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
      if a.antragGleichzeitigMitRechtsmittel then .ausgeschlossen
      else if a.kenntnisDurchMitteilung then Ausgang.ausWertung a.rechtsmittelRechtzeitigUndZulaessig
      else .nichtGeregelt

/-- Die Befugnis, das Rechtsmittelverfahren bei aus Sicht des Rechtsmittelgerichts verspäteter Mitteilung zu unterbrechen (`Lesart.rechtsprechung`, OGH RS0131361): `besteht`, wenn die Mitteilung verspätet ist und die Voraussetzungen der Innehaltung nach dem VfGG vorliegen; sonst ‚nicht geregelt‘; `offen`, wenn die Voraussetzungen offen sind. Nach dem Wortlaut ist die Unterbrechung nicht geregelt.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 528b Abs 2. -/
def unterbrechungsbefugnis528b (l : Lesart) (a : Antragslage528b) : Ausgang :=
  match l with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
      if a.mitteilungVerspaetet then Ausgang.ausWertung a.voraussetzungenDerInnehaltungVorliegen else .nichtGeregelt

/-- Ein Verstoß gegen die Innehaltungspflicht begründet weder Nichtigkeit noch einen Verfahrensmangel (OGH RS0131360): `ausgeschlossen` für beides, wenn ein Verstoß vorliegt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 528b. -/
def nichtigkeitDurchVerstossGegenInnehalten528b (verstossGegenInnehalten : Bool) : Ausgang :=
  if verstossGegenInnehalten then .ausgeschlossen else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- Entscheidungsweise, Erhebungen, Verwerfung und Verweisung (§ 526). -/
theorem entscheidung526_beispiele :
    entscheidungsweise526 false false = .besteht ∧ entscheidungsweise526 true false = .ausgeschlossen ∧
    entscheidungsweise526 false true = .ausgeschlossen ∧
    erhebungenVeranlassen526 .ja = .besteht ∧ erhebungenVeranlassen526 .nein = .nichtGeregelt ∧ erhebungenVeranlassen526 .offen = .offen ∧
    erhebungZurRechtzeitigkeit526 true true = .besteht ∧ erhebungZurRechtzeitigkeit526 false true = .nichtGeregelt ∧
    erhebungZurRechtzeitigkeit526 true false = .nichtGeregelt := by decide

theorem verwerfung526_beispiele :
    verwerfung526 .ja .nein = .besteht ∧ verwerfung526 .nein .ja = .besteht ∧ verwerfung526 .nein .nein = .nichtGeregelt ∧
    verwerfung526 .offen .nein = .offen ∧ verwerfung526 .nein .offen = .offen ∧ verwerfung526 .offen .ja = .besteht := by decide

/-- Die Bindung an die Beurteilung der zweiten Instanz ist ausgeschlossen, gleichgültig wie diese entschieden hat. -/
theorem bindung526_unerheblich (a b : Wertung) :
    bindungAnErheblicheRechtsfrage526 a = bindungAnErheblicheRechtsfrage526 b := rfl

theorem bindung526_beispiele :
    bindungAnErheblicheRechtsfrage526 .ja = .ausgeschlossen ∧ bindungAnErheblicheRechtsfrage526 .nein = .ausgeschlossen ∧
    bindungAnErheblicheRechtsfrage526 .offen = .ausgeschlossen := by decide

theorem verweisung526_beispiele :
    entscheidungsvorschriften526 true = .besteht ∧ entscheidungsvorschriften526 false = .nichtGeregelt := by decide

theorem ausspruch526_beispiele :
    nichtigkeitImRekursverfahren526 .nein = .ausgeschlossen ∧ nichtigkeitImRekursverfahren526 .ja = .nichtGeregelt ∧
    nichtigkeitImRekursverfahren526 .offen = .offen ∧
    wertausspruchBeiZurueckweisung526 false = .besteht ∧ wertausspruchBeiZurueckweisung526 true = .nichtGeregelt ∧
    fehlenderAusspruchNachtragen526 true = .besteht ∧ fehlenderAusspruchNachtragen526 false = .nichtGeregelt ∧
    bewertungImWiedereinsetzungsverfahren526 true = .ausgeschlossen ∧ bewertungImWiedereinsetzungsverfahren526 false = .nichtGeregelt := by decide

theorem mangel526_beispiele :
    mangelErsterInstanzImRevisionsrekurs526 true = .ausgeschlossen ∧ mangelErsterInstanzImRevisionsrekurs526 false = .nichtGeregelt := by decide

theorem sachentscheidung526_beispiele :
    sachentscheidungDurchObersteGerichtshof526 .nein = .ausgeschlossen ∧ sachentscheidungDurchObersteGerichtshof526 .ja = .nichtGeregelt ∧
    sachentscheidungDurchObersteGerichtshof526 .offen = .offen := by decide

theorem neuerung526_beispiele :
    neuerungImRevisionsrekurs526 true .nein = .ausgeschlossen ∧ neuerungImRevisionsrekurs526 true .ja = .nichtGeregelt ∧
    neuerungImRevisionsrekurs526 true .offen = .offen ∧ neuerungImRevisionsrekurs526 false .nein = .nichtGeregelt := by decide

/-- Die Zulässigkeit nach Abs 1: Fehlt eines von beiden, ausgeschlossen; sind beide erfüllt, folgt daraus allein nichts. -/
theorem abs1_528_beispiele :
    revisionsrekursNachAbs1_528 .ja .ja = .nichtGeregelt ∧ revisionsrekursNachAbs1_528 .nein .ja = .ausgeschlossen ∧
    revisionsrekursNachAbs1_528 .ja .nein = .ausgeschlossen ∧ revisionsrekursNachAbs1_528 .offen .ja = .offen := by decide

/-- Wertgrenzen: Das Muster (10 000 Euro, Ausspruch ‚nicht zulässig‘) ist nach Z 1a ausgeschlossen; ohne den Ausspruch folgt nichts; bis 5 000 Euro ist Z 1 ausgeschlossen, bei einer Ausnahme-Streitigkeit nicht; über 30 000 Euro ist die Grenze überschritten. -/
theorem grenzen528_beispiele :
    revisionsrekurs528 lage528Muster = .ausgeschlossen ∧
    revisionsrekursZ1a_528 lage528Muster = .ausgeschlossen ∧
    revisionsrekursZ1_528 lage528Muster = .nichtGeregelt ∧
    revisionsrekurs528 { lage528Muster with fuerNichtZulaessigErklaert := false } = .nichtGeregelt ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 500000 } = .ausgeschlossen ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 500001 } = .nichtGeregelt ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 400000, streit := { keineAusnahme with familienrechtlichZ1Z2 := .ja } } = .nichtGeregelt ∧
    revisionsrekursZ1a_528 { lage528Muster with entscheidungsgegenstand := 3000000 } = .ausgeschlossen ∧
    revisionsrekursZ1a_528 { lage528Muster with entscheidungsgegenstand := 3000001 } = .nichtGeregelt ∧
    revisionsrekursZ1a_528 { lage528Muster with abgeaendertNachAbs2a := true } = .nichtGeregelt ∧
    revisionsrekursZ1a_528 { lage528Muster with streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } = .nichtGeregelt ∧
    revisionsrekursZ1a_528 { lage528Muster with entscheidungsgegenstand := 400000 } = .nichtGeregelt ∧
    revisionsrekursZ1a_528 { lage528Muster with entscheidungsgegenstand := 400000, streit := { keineAusnahme with familienrechtlichZ1Z2 := .ja } } = .ausgeschlossen := by decide

/-- Konforme Beschlüsse (Z 2): zur Gänze bestätigt ist ausgeschlossen, außer bei Zurückweisung aus formellen Gründen. -/
theorem konform528_beispiele :
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .ja } = .ausgeschlossen ∧
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .ja, klageAusFormellenGruendenZurueckgewiesen := .ja } = .nichtGeregelt ∧
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .nein } = .nichtGeregelt ∧
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .offen } = .offen ∧
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .ja, klageAusFormellenGruendenZurueckgewiesen := .offen } = .offen := by decide

/-- Bestätigung mit Maßgabe: Der Wortlaut lässt es offen; nach der Rechtsprechung entscheidet die Verdeutlichung. -/
theorem massgabe528_lesarten :
    bestaetigungMitMassgabe528 .wortlaut .ja = .offen ∧ bestaetigungMitMassgabe528 .wortlaut .nein = .offen ∧
    bestaetigungMitMassgabe528 .rechtsprechung .ja = .ja ∧ bestaetigungMitMassgabe528 .rechtsprechung .nein = .nein ∧
    bestaetigungMitMassgabe528 .rechtsprechung .offen = .offen := by decide

/-- Teilbestätigung: Sind die Begehren innerlich zusammengehörig, aber nicht nach § 55 Abs 1 JN zusammenzurechnen, kommt RS0044238 zu `ausgeschlossen`, RS0044191 zu `besteht`. -/
theorem teilbestaetigung528_lesarten :
    bestaetigenderTeilAnfechtbar528 .zusammenrechnungNachJn55 .nein .ja = .ausgeschlossen ∧
    bestaetigenderTeilAnfechtbar528 .innerlichZusammengehoerig .nein .ja = .besteht ∧
    bestaetigenderTeilAnfechtbar528 .zusammenrechnungNachJn55 .ja .nein = .nichtGeregelt ∧
    bestaetigenderTeilAnfechtbar528 .innerlichZusammengehoerig .ja .nein = .nichtGeregelt ∧
    bestaetigenderTeilAnfechtbar528 .zusammenrechnungNachJn55 .offen .ja = .offen ∧
    bestaetigenderTeilAnfechtbar528 .innerlichZusammengehoerig .ja .offen = .offen := by decide

theorem gegenstand528_beispiele :
    revisionsrekursZ3bis5_528 .kostenpunkt = .ausgeschlossen ∧ revisionsrekursZ3bis5_528 .verfahrenshilfe = .ausgeschlossen ∧
    revisionsrekursZ3bis5_528 .gebuehrenDerSachverstaendigen = .ausgeschlossen ∧ revisionsrekursZ3bis5_528 .sonstiger = .nichtGeregelt := by decide

/-- Besitzstörung: Klage vor dem Fenster, Z 6 gilt (ausgeschlossen); Klage im Fenster (2026 bis 2030), Z 1, 1a, 2 und 6 entfallen, Z 3 bis 5 bleiben; Fensterränder 1. 1. 2026 und 31. 12. 2030 liegen drin, 31. 12. 2025 und 1. 1. 2031 nicht. -/
theorem besitzstoerung528_beispiele :
    revisionsrekursZ6_528 .ja ⟨2025, 12, 31⟩ = .ausgeschlossen ∧
    revisionsrekursZ6_528 .ja ⟨2026, 1, 1⟩ = .nichtGeregelt ∧
    revisionsrekursZ6_528 .ja ⟨2030, 12, 31⟩ = .nichtGeregelt ∧
    revisionsrekursZ6_528 .ja ⟨2031, 1, 1⟩ = .ausgeschlossen ∧
    revisionsrekursZ6_528 .nein ⟨2025, 12, 31⟩ = .nichtGeregelt ∧
    revisionsrekursZ6_528 .offen ⟨2025, 12, 31⟩ = .offen ∧
    revisionsrekursZ6_528 .offen ⟨2027, 6, 1⟩ = .nichtGeregelt ∧
    abs3aGilt528 .ja ⟨2027, 6, 1⟩ = .ja ∧ abs3aGilt528 .ja ⟨2024, 6, 1⟩ = .nein ∧ abs3aGilt528 .offen ⟨2027, 6, 1⟩ = .offen ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 400000, besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } = .nichtGeregelt ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 400000, besitzstoerung := .ja, klageEingebracht := ⟨2024, 6, 1⟩ } = .ausgeschlossen ∧
    revisionsrekursZ1_528 { lage528Muster with entscheidungsgegenstand := 400000, besitzstoerung := .offen, klageEingebracht := ⟨2027, 6, 1⟩ } = .offen ∧
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := .ja, besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } = .nichtGeregelt ∧
    revisionsrekurs528 { lage528Muster with gegenstand := .kostenpunkt, besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } = .ausgeschlossen ∧
    revisionsrekurs528 { lage528Muster with besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } = .nichtGeregelt := by decide

/-- Abänderungsantrag (Abs 2a), außerordentlicher Revisionsrekurs (Abs 3, 3a) und Mutwillensstrafe (Abs 4). -/
theorem antrag528_beispiele :
    antragNachAbs2a528 lage528Muster .ja = .besteht ∧
    antragNachAbs2a528 { lage528Muster with fuerNichtZulaessigErklaert := false } .ja = .nichtGeregelt ∧
    antragNachAbs2a528 { lage528Muster with besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } .ja = .nichtGeregelt ∧
    antragNachAbs2a528 { lage528Muster with besitzstoerung := .offen, klageEingebracht := ⟨2027, 6, 1⟩ } .ja = .offen := by decide

/-- Die Lesarten des Verweises auf § 502 Abs 3 und 5 (Eingabe `verweisSchliesstAbs5Aus`) gehen beim Revisionsrekurs in einer Arbeitsrechtssache (Abs 5 Z 4, 10 000 Euro) verschieden aus: Schließt der Verweis Abs 5 aus (`ja`), ist beim Antrag nichts geregelt; sonst (`nein`) besteht er nach dem Betrag; unentschieden bleibt er offen. Bei Besitzstörung im Fenster des Abs 3a entfällt der Antrag in jeder Lesart. -/
theorem antrag528_lesarten_abs5 :
    antragNachAbs2a528 { lage528Muster with streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } .ja = .nichtGeregelt ∧
    antragNachAbs2a528 { lage528Muster with streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } .nein = .besteht ∧
    antragNachAbs2a528 { lage528Muster with streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } .offen = .offen ∧
    antragNachAbs2a528 lage528Muster .nein = .besteht ∧ antragNachAbs2a528 lage528Muster .offen = .besteht ∧
    antragNachAbs2a528 { lage528Muster with besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩, streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } .nein = .nichtGeregelt := by decide

theorem ausserordentlich528_beispiele :
    ausserordentlicherRevisionsrekurs528 lage528Muster = .ausgeschlossen ∧
    ausserordentlicherRevisionsrekurs528 { lage528Muster with fuerNichtZulaessigErklaert := false } = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekurs528 { lage528Muster with entscheidungsgegenstand := 3000001 } = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekurs528 { lage528Muster with streit := { keineAusnahme with z4ArbeitsOderSozialrechtssache := .ja } } = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekurs528 { lage528Muster with besitzstoerung := .ja, klageEingebracht := ⟨2027, 6, 1⟩ } = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekursBesitzstoerung528 true .ja ⟨2027, 6, 1⟩ = .besteht ∧
    ausserordentlicherRevisionsrekursBesitzstoerung528 true .ja ⟨2024, 6, 1⟩ = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekursBesitzstoerung528 false .ja ⟨2027, 6, 1⟩ = .nichtGeregelt ∧
    ausserordentlicherRevisionsrekursBesitzstoerung528 true .offen ⟨2027, 6, 1⟩ = .offen ∧
    verweisAufAusserordentlicheRevision528 true = .besteht ∧ verweisAufAusserordentlicheRevision528 false = .nichtGeregelt := by decide

theorem mutwille528_beispiele :
    mutwillensstrafe528 true .ja .nein = .besteht ∧ mutwillensstrafe528 true .nein .ja = .besteht ∧
    mutwillensstrafe528 true .nein .nein = .nichtGeregelt ∧ mutwillensstrafe528 false .ja .ja = .nichtGeregelt ∧
    mutwillensstrafe528 true .offen .nein = .offen := by decide

/-- Aufhebungsbeschluss (§ 527 Abs 1 und Abs 2 Satz 1). Mit Ergänzungsauftrag und ohne Ausspruch ist der Rekurs nach dem Wortlaut ausgeschlossen; nach der Rechtsprechung nur, wenn die Aufhebung „echt“ ist. -/
theorem aufhebung527_lesarten :
    rekursGegenAufhebung527 .wortlaut ⟨true, .ja, .nein, false⟩ = .ausgeschlossen ∧
    rekursGegenAufhebung527 .rechtsprechung ⟨true, .ja, .nein, false⟩ = .nichtGeregelt ∧
    rekursGegenAufhebung527 .wortlaut ⟨true, .ja, .ja, false⟩ = .ausgeschlossen ∧
    rekursGegenAufhebung527 .rechtsprechung ⟨true, .ja, .ja, false⟩ = .ausgeschlossen ∧
    rekursGegenAufhebung527 .wortlaut ⟨true, .ja, .ja, true⟩ = .nichtGeregelt ∧
    rekursGegenAufhebung527 .rechtsprechung ⟨true, .ja, .ja, true⟩ = .nichtGeregelt ∧
    rekursGegenAufhebung527 .wortlaut ⟨true, .nein, .ja, false⟩ = .nichtGeregelt ∧
    rekursGegenAufhebung527 .wortlaut ⟨true, .offen, .ja, false⟩ = .offen ∧
    rekursGegenAufhebung527 .wortlaut ⟨true, .offen, .ja, true⟩ = .nichtGeregelt ∧
    rekursGegenAufhebung527 .rechtsprechung ⟨true, .ja, .offen, false⟩ = .offen ∧
    rekursGegenAufhebung527 .wortlaut ⟨false, .ja, .ja, false⟩ = .nichtGeregelt := by decide

theorem anordnungen527_beispiele :
    weitereAnordnungenUebertragbar527 true = .besteht ∧ weitereAnordnungenUebertragbar527 false = .nichtGeregelt := by decide

/-- Der Ausspruch nach § 527 Abs 2 Satz 2 braucht die Voraussetzungen des § 528 (ohne Z 1a): Das Muster erfüllt sie (bei 10 000 Euro und erheblicher Rechtsfrage ist Z 1a nicht Voraussetzung), bis 5 000 Euro, bei zur Gänze bestätigtem Beschluss oder ohne Rechtsfrage fehlen sie. -/
theorem ausspruch527_beispiele :
    ausspruchDarfGetroffenWerden527 lage528Muster = .nichtGeregelt ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with entscheidungsgegenstand := 400000 } = .ausgeschlossen ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with zurGaenzeBestaetigt := .ja } = .ausgeschlossen ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with rechtsfrageHaengtAb := .nein } = .ausgeschlossen ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with gegenstand := .kostenpunkt } = .ausgeschlossen ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with erheblicheBedeutung := .offen } = .offen ∧
    ausspruchDarfGetroffenWerden527 { lage528Muster with fuerNichtZulaessigErklaert := false } = .nichtGeregelt := by decide

theorem aufhebungMitAusspruch527_beispiele :
    rekursGegenAufhebungMitAusspruch527 .ja .ja = .nichtGeregelt ∧ rekursGegenAufhebungMitAusspruch527 .ja .nein = .ausgeschlossen ∧
    rekursGegenAufhebungMitAusspruch527 .nein .ja = .ausgeschlossen := by decide

/-- Begründung (§ 528a): wie bei § 510 Abs 3; beim Rekurs gegen den Aufhebungsbeschluss nach § 519 Abs 2 gilt nach der Rechtsprechung der Hinweis auf die Zurückweisungsgründe. -/
theorem begruendung528a_lesarten :
    begruendungBeiRekursentscheidung528a .wortlaut .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage = .wiedergabeBeschraenkbar ∧
    begruendungBeiRekursentscheidung528a .rechtsprechung .zurueckweisungRekursGegenAufhebungsbeschlussOhneRechtsfrage = .nurZurueckweisungsgruende ∧
    begruendungBeiRekursentscheidung528a .wortlaut .zurueckweisungAusserordentlicheRevision = .keineBegruendungNoetig := by decide

/-- Aufhebung wegen Berechnungen (§ 528a): Die Befugnis besteht beim Anspruch nur, wenn die Rechtsfrage gelöst und die Prüfung notwendig ist. -/
theorem berechnungen528a_beispiele :
    aufhebungWegenBerechnungen528a .wortlaut .anspruchBeiRevision
      ⟨.nein, .nein, .nein, .nein, .ja, .ja⟩ = .besteht ∧
    aufhebungWegenBerechnungen528a .wortlaut .anspruchBeiRevision
      ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩ = .nichtGeregelt ∧
    aufhebungWegenBerechnungen528a .wortlaut .kostenentscheidungNachAenderungDerHauptsache
      ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩ = .nichtGeregelt ∧
    aufhebungWegenBerechnungen528a .rechtsprechung .kostenentscheidungNachAenderungDerHauptsache
      ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩ = .besteht := by decide

/-- Parteiantrag (§ 528b Abs 1 und 2). -/
theorem antrag528b_beispiele :
    voraussetzungenNachVfGG528b true = .besteht ∧ voraussetzungenNachVfGG528b false = .nichtGeregelt ∧
    verstaendigungZumAkt528b true = .besteht ∧ verstaendigungZumAkt528b false = .nichtGeregelt ∧
    pruefungDesRechtsmittelsBleibt528b true = .besteht ∧ pruefungDesRechtsmittelsBleibt528b false = .nichtGeregelt ∧
    inKenntnisSetzenDesVerfassungsgerichtshofs528b true false = .besteht ∧
    inKenntnisSetzenDesVerfassungsgerichtshofs528b false true = .besteht ∧
    inKenntnisSetzenDesVerfassungsgerichtshofs528b false false = .nichtGeregelt := by decide

theorem handlung528b_beispiele :
    vornahmeTrotzAntrag528b true .vorlaeufigeVerbindlichkeit = .besteht ∧ vornahmeTrotzAntrag528b true .rechtsgestaltungswirkung = .besteht ∧
    vornahmeTrotzAntrag528b true .vollstreckbarkeit = .besteht ∧ vornahmeTrotzAntrag528b true .sonstige = .nichtGeregelt ∧
    vornahmeTrotzAntrag528b false .vollstreckbarkeit = .nichtGeregelt := by decide

theorem fortsetzung528b_beispiele :
    fortsetzungNachErkenntnis528b true = .besteht ∧ fortsetzungNachErkenntnis528b false = .nichtGeregelt ∧
    bindungAnSpruchDesVerfassungsgerichtshofs528b true = .besteht ∧ bindungAnSpruchDesVerfassungsgerichtshofs528b false = .nichtGeregelt := by decide

/-- Unterbrechung: Der Wortlaut regelt sie nicht; nach der Rechtsprechung besteht die Pflicht bei Kenntnis durch Mitteilung und rechtzeitigem, zulässigem Rechtsmittel, nicht bei gleichzeitig gestelltem Antrag; die Befugnis bei verspäteter Mitteilung. -/
theorem unterbrechung528b_lesarten :
    unterbrechungspflicht528b .wortlaut ⟨false, true, .ja, false, .ja⟩ = .nichtGeregelt ∧
    unterbrechungspflicht528b .rechtsprechung ⟨false, true, .ja, false, .ja⟩ = .besteht ∧
    unterbrechungspflicht528b .rechtsprechung ⟨true, true, .ja, false, .ja⟩ = .ausgeschlossen ∧
    unterbrechungspflicht528b .rechtsprechung ⟨false, false, .ja, false, .ja⟩ = .nichtGeregelt ∧
    unterbrechungspflicht528b .rechtsprechung ⟨false, true, .nein, false, .ja⟩ = .nichtGeregelt ∧
    unterbrechungspflicht528b .rechtsprechung ⟨false, true, .offen, false, .ja⟩ = .offen ∧
    unterbrechungsbefugnis528b .wortlaut ⟨false, true, .ja, true, .ja⟩ = .nichtGeregelt ∧
    unterbrechungsbefugnis528b .rechtsprechung ⟨false, true, .ja, true, .ja⟩ = .besteht ∧
    unterbrechungsbefugnis528b .rechtsprechung ⟨false, true, .ja, false, .ja⟩ = .nichtGeregelt ∧
    unterbrechungsbefugnis528b .rechtsprechung ⟨false, true, .ja, true, .nein⟩ = .nichtGeregelt ∧
    unterbrechungsbefugnis528b .rechtsprechung ⟨false, true, .ja, true, .offen⟩ = .offen := by decide

theorem verstoss528b_beispiele :
    nichtigkeitDurchVerstossGegenInnehalten528b true = .ausgeschlossen ∧ nichtigkeitDurchVerstossGegenInnehalten528b false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Revisionsrekurs526
