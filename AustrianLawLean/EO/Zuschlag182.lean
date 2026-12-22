import AustrianLawLean.EO.Verwaltung188
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Edikt167
import AustrianLawLean.EO.Fristart78

/-!
# Widerspruch, Erteilung, Versagung, Rekurs und Aufhebung des Zuschlags (§§ 182, 183, 184, 185, 186, 187, 187a EO)

Das Modul erfasst die Belehrung und Befragung nach dem Schluss der Versteigerung und die Erklärungen, auf die Bedacht zu nehmen ist (§ 182); die Erteilung des Zuschlags, die Zustellung binnen acht Tagen (über `Saeumnis55a.fristEnde56`), den Vorbehalt nach den Grundverkehrsgesetzen (als `Verwaltung188.Zuschlag190`, wie § 190 Abs 2), die Ausfertigung, die Bekanntmachung mit dem Verweis auf §§ 168 und 170 Abs 3 (über `Edikt167.pflicht168` und `Edikt167.beilage170`) und die Anmerkung (§ 183); die abschließenden Widerspruchsgründe mit der Monatsfrist der Z 1 (§ 184); die Entscheidung über den Widerspruch und die Bindung an die Anbote (über `Termin177.meistbot177`, § 185); die Versagung, ihre Heilung und ihre Anmerkung mit der Rückbeziehung (über `GBG.Rangordnung`, § 186); den Rekurs gegen Erteilung und Versagung, die Frist von 14 Tagen für den Abwesenden und die Frist des Anwesenden nach § 521 ZPO (über `Rekurs65.rekursRechtzeitig65`, § 187); und die Aufhebung des Zuschlags auf Antrag des Verpflichteten mit ihren Fristen (über `Saeumnis55a.fristEnde56` und `Fristart78.ende78`) neben § 189 Abs 1 (`Verwaltung188.anfechtung189`, § 187a). Was nur die Liegenschaft nennt, gilt für Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 182 (`NOR40237089`), § 183 (`NOR40237090`), § 184 (`NOR40234075`), § 185 (`NOR40237091`), § 186 (`NOR40237092`), § 187 (`NOR40237093`), § 187a (`NOR40163864`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet; gleiche Gesetzesnummer): § 168 EO (`NOR40233720`) und § 170 EO (`NOR40233722`, abgebildet in `EO.Edikt167`), § 180 EO (`NOR40233699`, abgebildet in `EO.Termin177`; frühere Fassung vom 30. Juni 2021 `NOR40009551`, gelesen, nur für den Verweis des § 186 Abs 2 Satz 2), § 189 EO (`NOR40234080`) und § 190 EO (`NOR40233715`, abgebildet in `EO.Verwaltung188`), § 238 EO (`NOR40233749`); § 521 ZPO über `Rekurs65.rekursRechtzeitig65` (abgebildet in `ZPO.Rekursverfahren521`).

Zitate:
* **§ 182 EO:**
  * § 182 Abs 1 Satz 1: „Nach Schluss der Versteigerung sind die Personen, die mitgeboten haben, die öffentlichen Organe, welche zur Vorschreibung und Eintreibung der von der Liegenschaft zu entrichtenden Steuern, Zuschläge und sonstigen öffentlichen Abgaben berufen sind, sowie alle Anwesenden, die gemäß §§ 171 bis 173 vom Versteigerungstermin zu verständigen waren, vom Richter über die Gründe, aus welchen gegen die Erteilung des Zuschlags Widerspruch erhoben werden kann, zu belehren und sodann zu befragen, ob und aus welchen Gründen sie Widerspruch erheben.“
  * § 182 Abs 1 Satz 2: „Ein Widerspruch gegen die Erteilung des Zuschlages wird nur berücksichtigt, wenn er im Versteigerungstermin selbst erhoben wird.“
  * § 182 Abs 1 Satz 3: „Dasselbe gilt für das Vorbringen von Tatsachen, durch welche ein erhobener Widerspruch entkräftet werden soll.“
  * § 182 Abs 2: „Auf Erklärungen, welche nach Schluss des Versteigerungsprotokolles erfolgen, auf Vorbehalte und unbestimmte Erklärungen, sowie auf einen Widerspruch, der sich auf Umstände stützt, durch welche das Recht des Widersprechenden nicht berührt wird, ist bei der Entscheidung über die Erteilung des Zuschlages kein Bedacht zu nehmen.“
* **§ 183 EO:**
  * § 183 Abs 1 Satz 1: „Wird kein Widerspruch erhoben, so ist dem Meistbietenden, dessen Anbot der Richter für zulässig befunden hat, der Zuschlag gleich im Versteigerungstermin mittels Beschlusses zu erteilen und dieser Beschluss zu verkünden.“
  * § 183 Abs 1 Satz 2: „Der Beschluss ist überdies dem Verpflichteten, dem betreibenden Gläubiger und dem Meistbietenden innerhalb acht Tagen nach dem Versteigerungstermin in schriftlicher Ausfertigung zuzustellen.“
  * § 183 Abs 1 Satz 3: „Bei Superädifikaten ist vom Zuschlag auch der Eigentümer der Liegenschaft, auf dem sich das Superädifikat befindet, zu verständigen.“
  * § 183 Abs 1 Satz 4: „Unterliegt die Übertragung des Eigentums landesgesetzlichen Grundverkehrsgesetzen, so ist der Zuschlag unter Vorbehalt zu erteilen und bei Vorliegen der von dem jeweiligen Grundverkehrsgesetz festgelegten Voraussetzung für rechtswirksam zu erklären.“
  * § 183 Abs 2 Satz 1: „In dieser Ausfertigung sind die versteigerte Liegenschaft, das auf den Ersteher übergehende Zubehör, der Ersteher, das Gebot, für welches, und die Bedingungen, unter welchen der Zuschlag erteilt wurde, zu bezeichnen.“
  * § 183 Abs 2 Satz 2: „Die Angabe des Zubehörs kann durch Bezugnahme auf das Schätzungsgutachten, die Angabe der Bedingungen des Zuschlags durch Bezugnahme auf die Versteigerungsbedingungen geschehen.“
  * § 183 Abs 3 Satz 1: „Die Erteilung des Zuschlags ist innerhalb von acht Tagen nach dem Versteigerungstermin öffentlich bekannt zu machen und im Grundbuch anzumerken.“
  * § 183 Abs 3 Satz 2: „In der Bekanntmachung der Zuschlagserteilung ist die Höhe des erzielten Meistbots anzugeben.“
  * § 183 Abs 3 Satz 3: „Ist ein Überbot zulässig, so ist die für die Überreichung von Überboten offenstehende Frist und der Mindestbetrag des zulässigen Überbots öffentlich bekannt zu machen.“
  * § 183 Abs 3 Satz 4: „§§ 168 und 170 Abs 3 sind anzuwenden.“
  * § 183 Abs 4: „Wer vom Versteigerungstermin zu verständigen war, kann beantragen, dass diese Verlautbarung auf seine Kosten in die für amtliche Kundmachungen im Lande bestimmte Zeitung eingeschaltet werde.“
  * § 183 Abs 5: „Die Bestimmungen der Abs. 3 und 4 kommen auch dann zur Anwendung, wenn der Zuschlag unter Abweisung eines erhobenen Widerspruches erteilt wird.“
* **§ 184 EO:**
  * § 184 Abs 1 Satz 1: „Ein Widerspruch gegen die Erteilung des Zuschlages an den Meistbietenden kann nur darauf gestützt werden, dass:“
  * § 184 Abs 1 Z 1: „die Frist zwischen der Aufnahme des Versteigerungsedikts in die Ediktsdatei und dem Versteigerungstermin nicht einmal einen Monat betragen hat;“
  * § 184 Abs 1 Z 2: „die Bekanntmachung des Versteigerungstermines nicht den vorgeschriebenen Inhalt hatte oder nicht in der gesetzlich bestimmten Art veröffentlicht wurde;“
  * § 184 Abs 1 Z 3: „nicht alle vom Versteigerungstermin zu verständigenden Personen verständigt wurden;“
  * § 184 Abs 1 Z 4: „das Versteigerungsverfahren ohne Rücksicht auf einen etwa gefassten Einstellungsbeschluss fortgesetzt wurde;“
  * § 184 Abs 1 Z 5: „bei der Versteigerung die Bestimmungen der §§ 180 und 181 nicht beachtet oder ein Bieter mit Unrecht zurückgewiesen wurde;“
  * § 184 Abs 1 Z 6: „die Bedingungen, unter denen das höchste Anbot abgegeben wurde, von den Versteigerungsbedingungen abweichen, oder das Anbot, für das der Zuschlag verlangt wird, nach diesen Versteigerungsbedingungen nicht zugelassen werden durfte;“
  * § 184 Abs 1 Z 7 Satz 1: „dem Meistbietenden die Fähigkeit zum Vertragsabschlusse oder zum Erwerbe der zu versteigernden Liegenschaft fehlt oder das höchste Anbot durch einen nicht gehörig ausgewiesenen Vertreter abgegeben wurde.“
  * § 184 Abs 2: „Die für den Widerspruch angeführten Gründe sind von amtswegen festzustellen.“
* **§ 185 EO:**
  * § 185 Abs 1: „Über einen erhobenen Widerspruch ist in der Regel gleich im Versteigerungstermin mittels Beschlusses zu entscheiden.“
  * § 185 Abs 2 Satz 1: „Versagt der Richter infolge des Widerspruches den Zuschlag, so ist nach Anhörung derjenigen Anwesenden, die vom Versteigerungstermin zu verständigen waren, mit Rücksicht auf die Beschaffenheit des geltend gemachten Mangels darüber zu entscheiden, ob die Versteigerung, nötigenfalls nach vorheriger Behebung des Mangels, sogleich wieder aufgenommen und fortgesetzt werde, oder ob zur Durchführung der Versteigerung ein neuer Termin anzuordnen sei.“
  * § 185 Abs 2 Satz 2: „Ersterenfalls sind, soweit nicht die Gründe des für berechtigt erkannten Widerspruches entgegenstehen, die Bieter, die bei der geschlossenen Versteigerung mitgewirkt haben, an ihre früher abgegebenen, nicht durch ein höheres Anbot entkräfteten Anbote gebunden.“
  * § 185 Abs 3: „Wenn über einen erhobenen Widerspruch nicht gleich im Versteigerungstermin entschieden werden kann, so ist der Beschluss, mittels dessen über den Widerspruch entschieden wird, innerhalb acht Tagen nach dem Versteigerungstermin dem Meistbietenden, dem betreibenden Gläubiger, dem Verpflichteten sowie allen sonst jeweils zum Rekurs berechtigten Personen in schriftlicher Ausfertigung (§ 183 Abs. 2) zuzustellen.“
* **§ 186 EO:**
  * § 186 Abs 1: „Der Zuschlag ist zu versagen, wenn ein begründeter Widerspruch erhoben wurde oder wenn das Vorhandensein der im § 184 Abs. 1 Z 2, 3, 4, 6 und 7 angegebenen Mängel auf eine andere Weise offenbar wurde.“
  * § 186 Abs 2 Satz 1: „Wegen des im § 184 Abs. 1 Z 3 angeführten Umstandes ist der Zuschlag nicht zu versagen, wenn die nicht geladenen Personen dessenungeachtet im Versteigerungstermin erschienen sind oder zu demselben einen Vertreter entsendet haben.“
  * § 186 Abs 2 Satz 2: „Auf den Mangel eines gesetzmäßigen Vadiums, sowie auf das Fehlen des Nachweises der Vertretungsbefugnis oder Bevollmächtigung ist trotz Widerspruches nicht Rücksicht zu nehmen, wenn diese Mängel vor Entscheidung über den Zuschlag durch nachträglichen Erlag oder Ergänzung der Sicherheit oder durch nachträgliche Beibringung der im § 180 bezeichneten Urkunden beseitigt werden.“
  * § 186 Abs 3 Satz 1: „Die Versagung des Zuschlages ist im öffentlichen Buch anzumerken.“
  * § 186 Abs 3 Satz 2: „Diese Anmerkung hat die Folge, dass im Falle der Aufhebung des Beschlusses in höherer Instanz die Rechtswirkungen der Anmerkung der Erteilung des Zuschlages (§ 72 GBG) auf den Zeitpunkt der Anmerkung der Zuschlagsversagung zurückbezogen werden.“
* **§ 187 EO:**
  * § 187 Abs 1 Satz 1: „Der Beschluss, durch welchen der Zuschlag erteilt wird, kann nur von denjenigen Personen mittels Rekurs angefochten werden, welche im Versteigerungstermin anwesend und wegen Erhebung des Widerspruchs zu befragen waren.“
  * § 187 Abs 1 Satz 2: „Die Anfechtung kann auf einen der im § 184 angeführten Umstände oder darauf gegründet werden, dass der Zuschlag mit dem Inhalt des über den Versteigerungstermin aufgenommenen Protokolles oder anderer nach Vorschrift dieses Gesetzes bei der Entscheidung über den Zuschlag zu berücksichtigender Akten nicht übereinstimmt, oder dass sich das Meistbot auf ein anderes Grundstück bezieht.“
  * § 187 Abs 1 Satz 3: „Wegen der im § 184 angeführten Mängel Rekurs einzulegen, sind nur jene Personen befugt, welche wegen dieser Mängel im Versteigerungstermin erfolglos Widerspruch erhoben haben.“
  * § 187 Abs 1 Satz 4: „Der in § 184 Abs. 1 Z 3, angeführte Mangel kann innerhalb einer Frist von 14 Tagen nach dem Versteigerungstermin von den gemäß § 171 erster Satz von der Versteigerung zu verständigenden Personen auch dann mit Rekurs geltend gemacht werden, wenn sie im Versteigerungstermin nicht anwesend waren.“
  * § 187 Abs 2: „Die vom Gericht als Ersteher bezeichnete Person kann die Erteilung des Zuschlages auch dann anfechten, wenn ihr der Zuschlag nicht, oder unter anderen als den in der Ausfertigung des Zuschlagsbeschlusses angegebenen Bedingungen zu erteilen gewesen wäre.“
  * § 187 Abs 3 Satz 1: „Der Rekurs gegen die Versagung des Zuschlages kann nur darauf gestützt werden, dass die Versagung mit dem Inhalt des über den Versteigerungstermin aufgenommenen Protokolles oder anderer nach Vorschrift dieses Gesetzes bei der Entscheidung über den Zuschlag zu berücksichtigender Akten nicht übereinstimmt oder dass keiner der in diesem Gesetz angegebenen Versagungsgründe vorliegt.“
  * § 187 Abs 3 Satz 2: „Zur Anbringung eines solchen Rekurses ist nicht berechtigt, wer im Versteigerungstermin gegen die Erteilung des Zuschlages Widerspruch erhoben hat.“
  * § 187 Abs 4: „Von der Erledigung des Rekurses sind der Meistbietende, der betreibende Gläubiger und der Verpflichtete in Kenntnis zu setzen, wenngleich sie nicht Beschwerdeführer sind.“
  * § 187 Abs 5: „Die nach der Rekursentscheidung erforderlichen weiteren Verfügungen hat das Gericht erster Instanz von amtswegen zu treffen.“
* **§ 187a EO:**
  * § 187a Abs 1 Satz 1: „Auf Antrag der verpflichteten Partei ist der Zuschlag einer Liegenschaft aufzuheben und bis zur Entscheidung darüber das Exekutionsverfahren aufzuschieben, wenn sie“
  * § 187a Abs 1 Z 1: „während des Exekutionsverfahrens einer gesetzlichen Vertretung bedurfte, nicht gesetzlich vertreten war und die Verfahrensführung auch nicht nachträglich genehmigt wurde,“
  * § 187a Abs 1 Z 2: „bescheinigt, dass die versteigerte Liegenschaft der Befriedigung ihres dringenden Wohnbedürfnisses dient, und“
  * § 187a Abs 1 Z 3: „bescheinigt, dass sie die hereinzubringende Forderung erfüllt hat.“
  * § 187a Abs 2 Satz 1: „Der Zuschlag ist bei Vorliegen der Voraussetzungen des Abs. 1 Z 1 und 2 auch dann aufzuheben, wenn die verpflichtete Partei die Nichtigkeit nach Abs. 1 Z 1 des dem Exekutionsverfahren zugrunde liegenden Exekutionstitels gerichtlich geltend gemacht hat und bescheinigt, dass“
  * § 187a Abs 2 Z 1: „sie in diesem Verfahren einer gesetzlichen Vertretung bedurfte und nicht gesetzlich vertreten war und“
  * § 187a Abs 2 Z 2: „die der Zwangsversteigerung zugrunde liegende Forderung nicht besteht.“
  * § 187a Abs 3: „Der Zuschlag ist nicht aufzuheben, wenn der Umstand, dass die verpflichtete Partei einer gesetzlichen Vertretung bedurfte und nicht gesetzlich vertreten war, bereits im Verfahren hätte geltend gemacht werden können oder ohne Erfolg geltend gemacht wurde.“
  * § 187a Abs 4 Satz 1: „Der Aufhebungsantrag ist binnen vier Wochen ab dem Tag anzubringen, an dem der Beschluss über die Erteilung des Zuschlags der verpflichteten Partei wirksam zugestellt wurde.“
  * § 187a Abs 4 Satz 2: „Die Frist beginnt jedenfalls nicht vor Rechtskraft des Zuschlags.“
  * § 187a Abs 4 Satz 3: „Der Antrag kann längstens binnen drei Monaten nach dem Versteigerungstermin gestellt werden.“
  * § 187a Abs 4 Satz 4: „Vor der Entscheidung über die Aufhebung des Zuschlags sind der betreibende Gläubiger und der Ersteher einzuvernehmen (§ 55 Abs. 1).“
  * § 187a Abs 5: „Vor Eintritt der Rechtskraft des Beschlusses über die Aufhebung des Zuschlags findet keine Rückabwicklung statt.“
* **Verwiesene Normen (§ 183 Abs 3 Satz 4, § 186 Abs 2 Satz 2):**
  * § 168 Satz 1 EO: „Das Versteigerungsedikt muss enthalten:“
  * § 170 Abs 3 EO: „Bei der Bekanntmachung in der Ediktsdatei ist dem Versteigerungsedikt das vom Sachverständigen übermittelte Schätzungsgutachten, wenn es nicht von außergewöhnlichem Umfang ist, sowie dessen Kurzfassung samt Lageplan und bei Gebäuden auch ein Grundriss sowie zumindest ein Bild anzuschließen.“
  * § 180 Abs 2 Satz 1 EO in der Fassung vom 30. Juni 2021 (`NOR40009551`): „Anbote eines Vertreters dürfen nur zugelassen werden, wenn dessen Vertretungsbefugnis durch öffentliche Urkunden oder durch öffentlich beglaubigte Vollmacht nachgewiesen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, unter der geltenden Nummer, erste 10 Treffer: § 182 (2 Treffer), § 183 (29 Treffer), § 184 (25 Treffer), § 185 (2 Treffer), § 186 (14 Treffer), § 187 (43 Treffer), § 187a (2 Treffer); bei mehr als zehn Treffern sind nur die ersten zehn gelesen, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (je Abfrage; ein Rechtssatz unter mehreren Paragraphen steht mehrfach):

* § 182, OGH **RS0003116** (`ECLI:AT:OGH0002:1986:RS0003116`, 3Ob125/85; 1986-02-12): »Das Vorliegen der Rechtsmittelbefugnis nach § 187 Abs 1 EO, nämlich, ob die Rekurswerberin überhaupt wegen der behaupteten Mängel im Versteigerungstermin erfolglos Widerspruch erhoben hat, ist von Amts wegen festzustellen.« Einordnung: Bestätigt: Die Befugnis nach § 187 Abs 1 Satz 3 hängt am erfolglosen Widerspruch im Termin (Tatsache in `Rekurrent187`, `rekursNach187`); die amtswegige Feststellung ist nicht abgebildet.
* § 182, OGH **RS0002212** (`ECLI:AT:OGH0002:1985:RS0002212`, 3Ob65/85; 1985-06-12): »Der Eigentümer von Liegenschaften, auf denen zu Gunsten des jeweiligen Eigentümers der zu versteigernden Liegenschaft Grunddienstbarkeiten einverleibt sind, zählen nicht zum Kreis der nach den §§ 171 bis 173 EO vom Versteigerungstermin durch Zustellung eines Ediktes zu verständigenden Personen und ist daher auch nicht Partei (Beteiligter) des Exekutionsverfahrens.« Einordnung: Quelle, nicht abgebildet: Kreis der nach §§ 171 bis 173 zu Verständigenden (Eingabe in `Person182`).
* § 183, OGH **RS0000019** (`ECLI:AT:OGH0002:1935:RS0000019`, 2Ob353/35; 1Ob457/55; 3Ob151/68; 3Ob101/69; 3Ob39/70; 3Ob124/71; 3Ob33/72; 3Ob23/76; 3Ob72/76; 3Ob98/78; 3Ob146/78; 3Ob22/79; 3Ob22/82; 3Ob200/82; 3Ob94/83; 3Ob85/86; 3Ob93/86; 3Ob75/90; 3Ob83/90; 3Ob28/91; 3Ob46/95; 3Ob118/95; 3Ob170/03a; 3Ob229/03b; 3Ob162/06d; 3Ob168/06m; 3Ob56/07t; 3Ob18/07d; 3Ob140/10z; 3Ob182/12d; 3Ob178/13t; 3Ob234/24v; 2025-01-22): »Für die Beurteilung des Exekutionsansuchens ist der Zeitpunkt der Beschlussfassung maßgebend.« Einordnung: Quelle, nicht einschlägig: maßgebender Zeitpunkt für das Exekutionsansuchen.
* § 183, OGH **RS0099943** (`ECLI:AT:OGH0002:1996:RS0099943`, 5Ob2107/96f; 5Ob78/99b; 3Ob282/01v; 5Ob195/02s; 5Ob204/03s; 5Ob138/04m; 5Ob54/05k; 5Ob105/06m; 3Ob56/07t; 5Ob58/07a; 5Ob289/07x; 5Ob56/08h; 5Ob118/08a; 5Ob206/08t; 5Ob204/08y; 5Ob234/08k; 5Ob94/09y; 5Ob222/09x; 5Ob115/10p; 5Ob60/11a; 5Ob32/12k; 5Ob13/15w; 5Ob221/15h; 5Ob179/16h; 5Ob134/16s; 5Ob112/18h; 5Ob65/21a; 5Ob172/22p; 5Ob173/22k; 2022-11-08): »Genehmigungen von Verwaltungsbehörden, die Voraussetzung einer bücherlichen Eintragung sind, müssen mit der Bestätigung der Rechtskraft versehen sein. Gleiches gilt für Bescheide, mit denen dem Grundbuchsgericht nachzuweisen ist, dass ein zu verbüchernder Erwerbsvorgang keiner behördlichen Genehmigung - etwa einer Genehmigung der Grundverkehrsbehörde oder der Ausländergrundverkehrskommission - bedarf. Eine solche Rechtskraftbestätigung entzieht sich, einer Nachprüfung durch das Grundbuchsgericht (so schon 5 Ob 1134/94); umgekehrt hat aber auch das Grundbuchsgericht bei Fehlen einer Rechtskraftbestätigung von sich aus keine Erwägungen über die Anfechtbarkeit eines verwaltungsbehördlichen Genehmigungsbescheides anzustellen, weil das Grundbuchsverfahren keine Möglichkeit für diesbezügliche Erhebungen bietet; das Grundbuchsgericht hat sich weiters nicht auf Spekulationen darüber einzulassen, ob ein Bescheid noch durch ein ordentliches Rechtsmittel angefochten werden kann, sondern muss eine eigene Erklärung der Behörde über die Rechtskraft verlangen; eine den Entscheidungsgründen angefügte Rechtsbelehrung über die gesetzlichen Anfechtungsmöglichkeiten reicht nicht aus.« Einordnung: Quelle, nicht abgebildet: Rechtskraftbestätigung grundverkehrsbehördlicher Bescheide im Grundbuchsverfahren.
* § 183, OGH **RS0112770** (`ECLI:AT:OGH0002:1999:RS0112770`, 3Ob266/99k; 3Ob224/01i; 3Ob121/01t; 3Ob134/02f; 3Ob52/20y; 2020-10-06): »1. Es bedarf keiner besonderen beschlussmäßigen Erledigung der gegen eine Zuschlagserteilung erhobenen Widersprüche. Vielmehr ist der Zuschlag entweder zu erteilen oder zu versagen, je nachdem, ob nach der Überzeugung des Exekutionsgerichts keiner oder zumindest einer der Widerspruchsgründe erfüllt ist. 2. Ohne eine besondere Beschlussfassung kann sich die Frage nach einer gesonderten Anfechtung der Entscheidung über erhobene Widersprüche nicht mehr stellen. Wird über Widerspruchsgründe überflüssigerweise mit besonderem Beschluss abgesprochen, so ist eine solche Entscheidung dennoch nicht gesondert anfechtbar, weil eine unlösbare Komplementärbeziehung zwischen der Bejahung beziehungsweise Verneinung geltend gemachter Widerspruchsgründe einerseits und der Versagung beziehungsweise Erteilung des Zuschlags andererseits besteht, setzt doch eine solche Entscheidung entweder die Bejahung zumindest eines Widerspruchsgrunds oder die Verneinung aller solchen Gründe voraus, was im Rechtsmittelverfahren gegen die Versagung beziehungsweise Erteilung des Zuschlags jeweils überprüfbar ist. 3. Der Beschluss über die Abweisung des Widerspruchs der erstbetreibenden Partei ist aufgrund deren erfolgreichen Rekurses gegen die Zuschlagserteilung ersatzlos aufheben und das gegen die Abweisung des Widerspruchs gesondert erhobene Rechtsmittel zurückzuweisen.« Einordnung: Spannung ‚Kein besonderer Beschluss über den Widerspruch‘ (Ergänzung, `beschlussNach185`, `beschluss185_wortlaut_und_rechtsprechung`).
* § 183, OGH **RS0003152** (`ECLI:AT:OGH0002:1974:RS0003152`, 3Ob145/74; 3Ob92/80 (3Ob93/80); 1Ob222/13y; 2014-02-27): »Der Zuschlag begründet nicht bloß aus den Versteigerungsbedingungen sich ergebende Rechte des Erstehers, sondern auch Verpflichtungen, insbesondere zur Zahlung des Meistbots. Wie der Ersteher durch den Zuschlag bedingt Eigentum erwirbt, erwerben auch die auf das Meistbot Gewiesenen einen bedingten Anspruch auf ihren Zuweisungsbetrag, dessen Bestimmung und Auszahlung im Verteilungsverfahren durch das Exekutionsgericht vorgenommen werden. Ein solcher bereits durch den Zuschlag zunächst aufschiebend bedingt entstandener Anspruch kann gegen das Exekutionsgericht als öffentlich-rechtlicher Anspruch geltend gemacht werden und zwar bereits ab dem Tag der Zuschlagserteilung.« Einordnung: Quelle, nicht abgebildet: Rechte und Pflichten aus dem Zuschlag.
* § 183, OGH **RS0129067** (`ECLI:AT:OGH0002:2013:RS0129067`, 3Ob180/13m; 2013-10-08): »Nach rechtskräftiger Erklärung der Wirksamkeit des Zuschlags im Zwangsversteigerungsverfahren nach Ablauf der Frist für die Grundverkehrsbehörde, mit Wirkung für das Exekutionsverfahren die grundverkehrsbehördliche Genehmigung der Zuschlagserteilung zu versagen, ist der Eigentumserwerb der Ersteher aus Gründen des Grundverkehrs nicht mehr angreifbar, weshalb auch die Anmerkung eines diesbezüglichen Verfahrens zu unterbleiben hat.« Einordnung: Quelle, nicht abgebildet: Wirksamerklärung nach dem NÖ GVG 2007 (Landesrecht; `wirksamerklaerung183` nimmt die Voraussetzung als Wertung).
* § 183, OGH **RS0108245** (`ECLI:AT:OGH0002:1997:RS0108245`, 3Ob2194/96k (3Ob2195/96g); 3Ob135/98v; 3Ob56/07t; 3Ob180/13m; 2013-10-08): »Ist innerhalb der Frist von vier Monaten der Bescheid der Grundverkehrsbehörde 1.Instanz dem Exekutionsgericht nicht zugekommen, ist der Schwebezustand beendet.« Einordnung: Quelle, nicht abgebildet: Ende des Schwebezustands nach Landesgrundverkehrsrecht (Wertung in `wirksamerklaerung183`).
* § 183, OGH **RS0003128** (`ECLI:AT:OGH0002:1960:RS0003128`, 3Ob203/60; 3Ob29/65 (3Ob30/65); 3Ob33/65; 3Ob45/65; 5Ob125/65; 5Ob230/69; 3Ob52/70; 3Ob47/71 (3Ob48/71); 3Ob18/87; 3Ob152/06h; 8Ob47/08g; 3Ob162/10k; 2010-11-11): »Einer allfälligen Nichtigkeit des Zuschlages steht die Rechtskraft des Zuschlagsbeschlusses entgegen (Vgl E d OGH GlUNF 2828, RSpr 1930 Nr 62).« Einordnung: Quelle, nicht abgebildet: Rechtskraft des Zuschlags gegen Nichtigkeit; zu § 187a siehe `aufhebung187a_neben_189`.
* § 183, OGH **RS0121587** (`ECLI:AT:OGH0002:2006:RS0121587`, 3Ob258/06x; 6Ob27/10d; 2010-03-19): »§ 5 Wiener Ausländergrunderwerbsgesetz ordnet eine dem Grunderwerb vorangehende, materielle Kontrolle an, die vom EuGH als nicht gemeinschaftsrechtskonform angesehen wird, wenn die Möglichkeit des gelinderen Mittels einer Nachprüfung besteht. Daraus folgt die Unanwendbarkeit der gesetzlichen Bestimmung über die Vorlagepflicht einer Negativbestätigung in der Versteigerungstagsatzung.« Einordnung: Quelle, nicht abgebildet: Unionsrecht und Ausländergrunderwerb (Landesrecht).
* § 183, OGH **RS0002856** (`ECLI:AT:OGH0002:1951:RS0002856`, 2Ob302/51; 1Ob74/64; 6Ob79/70; 4Ob527/73; 3Ob612/78; 5Ob626/78; 3Ob41/83; 6Ob886/82 (6Ob887/82); 3Ob85/83; 7Ob667/84; 5Ob599/84; 6Ob556/86; 1Ob643/87; 3Ob131/87 (3Ob132/87, 3Ob133/87); 7Ob529/89; 8Ob8/93; 1Ob187/98a; 9Ob288/99i; 7Ob37/08d; 3Ob25/09m; 3Ob102/09k; 2009-06-23): »Der gutgläubige Ersteher erwirbt bei der Zwangsversteigerung alles, was im Schätzungsprotokoll, in den Versteigerungsbedingungen und im Versteigerungsedikt als Zubehör angeführt ist, mögen auch einzelne Sachen einem Dritten gehören.« Einordnung: Quelle, nicht abgebildet: gutgläubiger Erwerb des Zubehörs.
* § 183, OGH **RS0003123** (`ECLI:AT:OGH0002:1986:RS0003123`, 3Ob56/86; 3Ob162/06d; 3Ob50/09p; 2009-06-23): »Die erforderliche Genehmigung des Meistbotes durch die Grundverkehrsbehörde ist Rechtsbedingung für seine Wirksamkeit; ein genehmigungsbedürftiges, aber noch nicht genehmigtes Meistbot ist daher als notwendige Voraussetzung für den rechtsbegründenden gerichtlichen Akt des Zuschlages noch nicht wirksam, insoweit also nicht auflösend, sondern aufschiebend bedingt, und zwar auch dann, wenn dies im Beschluß über die Zuschlagserteilung nicht zum Ausdruck gebracht wird.« Einordnung: Bestätigt: Der Zuschlag unter Vorbehalt ist aufschiebend bedingt (`art183`, `wirksamerklaerung183`).
* § 184, OGH **RS0003174** (`ECLI:AT:OGH0002:1983:RS0003174`, 3Ob56/83; 3Ob179/88; 3Ob80/02i; 3Ob240/15p; 2015-12-16): »Das in § 187 Abs 1 letzer Satz EO normierte Rekursrecht steht nur demjenigen zu, der einerseits zum Versteigerungstermin nicht erschienen ist (bei einem Erscheinen wäre ein Verständigungsmangel geheilt), und der andererseits vom Versteigerungstermin nicht verständigt wurde. Nur der Nichtverständigte kann also den ihn selbst betreffenden Mangel des § 184 Abs 1 Z 3 EO mit Rekurs gem § 187 Abs 1 letzter Satz EO geltend machen.« Einordnung: Spannung ‚Rekurs des Abwesenden nur wegen eigener Nichtverständigung‘ (Einschränkung, `rekursNach187`, `rekurs187_wortlaut_und_rechtsprechung`).
* § 184, OGH **RS0113511** (`ECLI:AT:OGH0002:2000:RS0113511`, 3Ob338/99y; 3Ob185/11v; 2011-12-14): »Der Beginn der Rekursfrist gegen den Zuschlag richtet sich für den bei der Versteigerung Anwesenden, aber nicht zum Bieten Zugelassenen nach der allgemeinen Regelung des § 521 Abs 1 ZPO (14 Tage) und nicht nach der Sonderregelung und der absoluten Frist des § 187 Abs 1 letzter Satz EO.« Einordnung: Bestätigt und abgebildet: Frist des Anwesenden nach § 521 Abs 1 ZPO (`rechtzeitig187`).
* § 184, OGH **RS0122251** (`ECLI:AT:OGH0002:2007:RS0122251`, 3Ob113/07z; 2007-06-28): »Auf eine unterbliebene Zustellung kann ein Widerspruch gegen die Zuschlagserteilung (§184 Abs1 Z3 EO) nur bei Verletzung eines Rechtschutzinteresses gegründet werden.« Einordnung: Spannung ‚Z 3 nur bei Beeinträchtigung‘ (Einschränkung, `versagungNach186`, mit RS0003177).
* § 184, OGH **RS0003177** (`ECLI:AT:OGH0002:1968:RS0003177`, 3Ob133/67; 3Ob56/83; 3Ob37/98g; 3Ob113/07z; 2007-06-28): »Wurde ein bücherlich Berechtigter vom Versteigerungstermin nicht verständigt, so ist der Zuschlag zu versagen, wenn durch die Erteilung seine Rechte beeinträchtigt werden könnten.« Einordnung: Spannung ‚Z 3 nur bei Beeinträchtigung‘ (Einschränkung, `versagungNach186`, `versagung186_wortlaut_und_rechtsprechung`).
* § 184, OGH **RS0003269** (`ECLI:AT:OGH0002:1987:RS0003269`, 3Ob89/87; 3Ob252/05p; 2006-02-15): »Der Zuschlag kann (ohne vorherige Erhebung eines Widerspruchs) nicht mit Rekurs angefochten werden, weil das Flächenausmaß des versteigerten Grundstücks größer als jenes ist, das der Bestimmung des Schätzwerts zugrundegelegt wurde.« Einordnung: Bestätigt: ohne Widerspruch kein Rekurs aus einem anderen Umstand (`rekursNach187`, mit RS0003206).
* § 184, OGH **RS0118351** (`ECLI:AT:OGH0002:2003:RS0118351`, 3Ob211/03f; 2003-11-26): »Die - wenn auch gesetzwidrige - Annahme von Bargeld als Vadium und die darauffolgende Erteilung des Zuschlags an den Meistbietenden berechtigen einen anderen Bieter nicht zum Widerspruch.« Einordnung: Quelle, nicht abgebildet: Widerspruchsbefugnis eines anderen Bieters beim gesetzwidrigen Vadium (Wertung ‚eigenes Recht‘ in `bedacht182`).
* § 184, OGH **RS0116459** (`ECLI:AT:OGH0002:2002:RS0116459`, 3Ob312/01f; 2002-04-24): »Das Exekutionsgericht hat nach § 21 Abs 5 VbgGVG nur zu prüfen, ob ein Antrag oder eine Erklärung innerhalb der nach § 21 Abs 1 leg cit zu setzenden Frist abgegeben wurde. Im Fall der fristgerechten Vorlage einer inhaltlich unzureichenden, wenngleich bestätigenden Erklärung nach § 7 leg cit ist das Exekutionsgericht nicht zur Duchführung eines Verbesserungsverfahrens verpflichtet. Liegen durch eine solche (nicht dem Gesetz entsprechende) Erklärung die Voraussetzungen des § 21 Abs 3 lit c leg cit nicht vor, so darf der Zuschlag erst nach Ablauf der durch die Abgabe der Erklärung bei der Behörde in Gang gesetzten Viermonatsfrist des § 21 Abs 3 lit d leg cit für rechtswirksam erklärt werden.« Einordnung: Quelle, nicht abgebildet: Vorarlberger Grundverkehrsgesetz (Landesrecht).
* § 184, OGH **RS0113510** (`ECLI:AT:OGH0002:2000:RS0113510`, 3Ob338/99y; 2000-03-22): »Dass nicht zugelassenen Bietern ein Rekursrecht zusteht, ist aus § 187 Abs 1 in Verbindung mit § 182 Abs 1 EO und § 184 Abs 1 Z 5 EO abzuleiten. Unter den in § 182 Abs 1 EO genannten Personen, die mitgeboten haben, sind richtigerweise auch die schon von vornherein zum Bieten nicht zugelassenen Bietinteressenten zu verstehen, weil sich diese sonst gegen den Zuschlag verteidigen könnten. Wenn über einen von nicht zugelassenen Bietinteressenten erhobenen Widerspruch entschieden wurde, ist ihnen der Zuschlagsbeschluss zuzustellen (§ 78 EO in Verbindung mit § 426 Satz 2 ZPO). Für die Rekursfrist gilt die allgemeine Regelung des § 521 Abs 1 ZPO (vierzehntägige Rekursfrist).« Einordnung: Spannung ‚Nicht zugelassene Bietinteressenten sind zu befragen‘ (Ergänzung, `befragungNach182`, `befragung182_beispiele`); die Rekursfrist nach § 521 ZPO in `rechtzeitig187`.
* § 184, OGH **RS0110130** (`ECLI:AT:OGH0002:1998:RS0110130`, 3Ob37/98g; 1998-04-15): »Wird der Zuschlag versagt, weil das Versteigerungsedikt an Stelle der (offenbar nicht prozeßfähigen) Partei einem noch nicht bestellten einstweiligen Sachwalter zugestellt wurde, ist es Sache des Erstgerichtes, andere im Exekutionsverfahren unwirksam gebliebene Zustellungen nachzuholen.« Einordnung: Quelle, nicht abgebildet: Nachholen unwirksamer Zustellungen nach der Versagung (§ 187 Abs 5, `verfuegung187` als Wertung).
* § 184, OGH **RS0105478** (`ECLI:AT:OGH0002:1996:RS0105478`, 3Ob2186/96h; 1996-10-09): »Die zu amtlichen Kundmachungen bestimmte Zeitung ist ausschließlich die Wiener Zeitung.« Einordnung: Quelle, nicht als lebende Sicht verwendet: Stand 1996; die Verlautbarung hat sich seither geändert, das Modul nennt keine Zeitung (`zeitung183`).
* § 185, OGH **RS0112770** (`ECLI:AT:OGH0002:1999:RS0112770`, 3Ob266/99k; 3Ob224/01i; 3Ob121/01t; 3Ob134/02f; 3Ob52/20y; 2020-10-06): »1. Es bedarf keiner besonderen beschlussmäßigen Erledigung der gegen eine Zuschlagserteilung erhobenen Widersprüche. Vielmehr ist der Zuschlag entweder zu erteilen oder zu versagen, je nachdem, ob nach der Überzeugung des Exekutionsgerichts keiner oder zumindest einer der Widerspruchsgründe erfüllt ist. 2. Ohne eine besondere Beschlussfassung kann sich die Frage nach einer gesonderten Anfechtung der Entscheidung über erhobene Widersprüche nicht mehr stellen. Wird über Widerspruchsgründe überflüssigerweise mit besonderem Beschluss abgesprochen, so ist eine solche Entscheidung dennoch nicht gesondert anfechtbar, weil eine unlösbare Komplementärbeziehung zwischen der Bejahung beziehungsweise Verneinung geltend gemachter Widerspruchsgründe einerseits und der Versagung beziehungsweise Erteilung des Zuschlags andererseits besteht, setzt doch eine solche Entscheidung entweder die Bejahung zumindest eines Widerspruchsgrunds oder die Verneinung aller solchen Gründe voraus, was im Rechtsmittelverfahren gegen die Versagung beziehungsweise Erteilung des Zuschlags jeweils überprüfbar ist. 3. Der Beschluss über die Abweisung des Widerspruchs der erstbetreibenden Partei ist aufgrund deren erfolgreichen Rekurses gegen die Zuschlagserteilung ersatzlos aufheben und das gegen die Abweisung des Widerspruchs gesondert erhobene Rechtsmittel zurückzuweisen.« Einordnung: Spannung ‚Kein besonderer Beschluss über den Widerspruch‘ (Ergänzung, `beschlussNach185`, `beschluss185_wortlaut_und_rechtsprechung`).
* § 185, OGH **RS0003143** (`ECLI:AT:OGH0002:1983:RS0003143`, 3Ob144/82; 1983-06-15): »Hat das Rekursgericht den dem säumigen Ersteher im Wiederversteigerungsverfahren zu Unrecht erteilten Zuschlag aufgehoben, darf es nicht sofort den Zuschlag an den Bieter erteilen, der im Versteigerungstermin des Wiederversteigerungsverfahren das nach dem säumigen Ersteher soweit höchste Anbot gestellt hat. Ein neuerlicher Zuschlag kann vielmehr nach dem Ergebnis des Versteigerungstermines nur auf Grund eines neuen Termins erteilt werden.« Einordnung: Quelle für § 188 Abs 2 im Modul `Verwaltung188` (Spannung dort).
* § 186, OGH **RS0003128** (`ECLI:AT:OGH0002:1960:RS0003128`, 3Ob203/60; 3Ob29/65 (3Ob30/65); 3Ob33/65; 3Ob45/65; 5Ob125/65; 5Ob230/69; 3Ob52/70; 3Ob47/71 (3Ob48/71); 3Ob18/87; 3Ob152/06h; 8Ob47/08g; 3Ob162/10k; 2010-11-11): »Einer allfälligen Nichtigkeit des Zuschlages steht die Rechtskraft des Zuschlagsbeschlusses entgegen (Vgl E d OGH GlUNF 2828, RSpr 1930 Nr 62).« Einordnung: Quelle, nicht abgebildet: Rechtskraft des Zuschlags gegen Nichtigkeit; zu § 187a siehe `aufhebung187a_neben_189`.
* § 186, OGH **RS0003177** (`ECLI:AT:OGH0002:1968:RS0003177`, 3Ob133/67; 3Ob56/83; 3Ob37/98g; 3Ob113/07z; 2007-06-28): »Wurde ein bücherlich Berechtigter vom Versteigerungstermin nicht verständigt, so ist der Zuschlag zu versagen, wenn durch die Erteilung seine Rechte beeinträchtigt werden könnten.« Einordnung: Spannung ‚Z 3 nur bei Beeinträchtigung‘ (Einschränkung, `versagungNach186`, `versagung186_wortlaut_und_rechtsprechung`).
* § 186, OGH **RS0118351** (`ECLI:AT:OGH0002:2003:RS0118351`, 3Ob211/03f; 2003-11-26): »Die - wenn auch gesetzwidrige - Annahme von Bargeld als Vadium und die darauffolgende Erteilung des Zuschlags an den Meistbietenden berechtigen einen anderen Bieter nicht zum Widerspruch.« Einordnung: Quelle, nicht abgebildet: Widerspruchsbefugnis eines anderen Bieters beim gesetzwidrigen Vadium (Wertung ‚eigenes Recht‘ in `bedacht182`).
* § 186, OGH **RS0110130** (`ECLI:AT:OGH0002:1998:RS0110130`, 3Ob37/98g; 1998-04-15): »Wird der Zuschlag versagt, weil das Versteigerungsedikt an Stelle der (offenbar nicht prozeßfähigen) Partei einem noch nicht bestellten einstweiligen Sachwalter zugestellt wurde, ist es Sache des Erstgerichtes, andere im Exekutionsverfahren unwirksam gebliebene Zustellungen nachzuholen.« Einordnung: Quelle, nicht abgebildet: Nachholen unwirksamer Zustellungen nach der Versagung (§ 187 Abs 5, `verfuegung187` als Wertung).
* § 186, OGH **RS0008669** (`ECLI:AT:OGH0002:1993:RS0008669`, 3Ob50/93; 1993-03-31): »Ein Zustellungsmangel ist auch dann saniert und damit die Legitimation zur Erhebung eines Rekurses gegen den Zuschlag weggefallen, wenn der nicht verständigte Hypothekargläubiger einen mündlich bevollmächtigten Vertreter zur Versteigerungstagsatzung entsendet, dieser dort auch anwesend ist, sich aber nicht als Vertreter deklariert, wenn seine Zulassung nach § 38 ZPO zu erwarten gewesen wäre.« Einordnung: Bestätigt: Erscheinen eines Vertreters heilt den Mangel der Z 3 (`versagungNach186`, Feld ‚erschienen‘).
* § 186, OGH **RS0003100** (`ECLI:AT:OGH0002:1970:RS0003100`, 3Ob140/69 (3Ob141/69); 3Ob13/84; 3Ob36/85; 1985-04-24): »Die Bestimmung des § 186 Abs 2 EO ändert nichts an dem grundsätzlichen Gebot des § 180 Abs 2 EO, dass Anbote eines Vertreters ohne urkundlichen Nachweis seiner Vertretungsbefugnis nicht zugelassen werden dürfen.« Einordnung: Bestätigt: § 186 Abs 2 heilt nur den beseitigten Mangel. Das Gebot stand in § 180 Abs 2 der Fassung vom 30. Juni 2021 (`NOR40009551`); der geltende § 180 nennt es nicht mehr (siehe Wortlautfragen, `Lesart186`).
* § 186, OGH **RS0003079** (`ECLI:AT:OGH0002:1985:RS0003079`, 3Ob36/85; 1985-04-24): »Eine bedingte Zulassung des nicht gehörig ausgewiesenen Vertreters kann zu erheblichen Schwierigkeitne und Gefahren für alle Beteiligten führen, wenn der Nachweis der Vertretungsbefugnis vom Meistbietenden nicht rechtzeitig nachgetragen werden sollte. Nur wenn einem Meistbietenden, der ohne die Voraussetzung des Vollmachtsnachweises zum Bieten zugelassen wurde, zuzuschlagen wäre, will der Gesetzgeber es dann, wenn der Vollmachtsnachweis erbracht ist, nicht an der verfehlten Zulassung scheitern lassen, weil kein Grund mehr besteht, an der Förmlichkeit festzuhalten, wenn keine Nachteile mehr eintreten können.« Einordnung: Quelle zur Heilung nach § 186 Abs 2 Satz 2 (Z 7 zweiter Fall, `versagungNach186`).
* § 186, OGH **RS0003281** (`ECLI:AT:OGH0002:1985:RS0003281`, 3Ob36/85; 1985-04-24): »Erteilt das Erstgericht den Zuschlag, nachdem die erforderliche Genehmigung nach § 1 Abs 2 des WrAuslGEG erteilt und der Bescheid darüber vorgelegt ist, dann ist der Widerspruch nicht mehr zu beachten. Den Anliegen der Beschränkung des Ausländergrunderwerbs ist damit Rechnung getragen. Nach Behebung des Mangels soll nicht der Verpflichtete - ohne daß sonst seine Interessen berührt würden - das Verfahren verzögern können. Die Sachlage ist dem im § 186 Abs 2 EO geregelten Fall der Sanierung so ähnlich, daß sie gleich zu behandeln ist.« Einordnung: Spannung ‚Nachträglich erworbene Fähigkeit‘ (Ergänzung, Analogie zu § 186 Abs 2, `versagungNach186`).
* § 186, OGH **RS0003191** (`ECLI:AT:OGH0002:1985:RS0003191`, 3Ob36/85; 1985-04-24): »Der Bundesgesetzgeber konnte aber bei der Regelung des § 186 Abs 2 EO auf die erst viel später aktuell gewordenen Beschränkungen des Grundverkehrs für Ausländer noch nicht Bedacht nehmen.« Einordnung: Begründung zu RS0003281 (Lücke des § 186 Abs 2); keine eigene Regel.
* § 186, OGH **RS0003288** (`ECLI:AT:OGH0002:1985:RS0003288`, 3Ob36/85; 1985-04-24): »§ 1 Abs 2 des WrAuslGEG will sichtlich nur verhindern, daß jemand, dem die erforderliche Genehmigung nicht erteilt ist, durch den Zuschlag Eigentum an einer Liegenschaft erwirbt; der Widerspruchsgrund des § 184 Abs 1 Z 7 EO liegt daher nur vor, solange dem Meistbietenden die Fähigkeit zum Erwerb fehlt. Daß der Zuschlag im Falle des § 186 Abs 2 EO trotz Widerspruches zu erteilen ist, wenn der Mangel vor Entscheidung über den Zuschlag saniert wurde, findet seinen Grund in dem Postulat, das Schicksal des Versteigerungsaktes nicht unpräjudizierlichen Formmängeln zu opfern.« Einordnung: Spannung ‚Nachträglich erworbene Fähigkeit‘ (Ergänzung, `versagung186_wortlaut_und_rechtsprechung`).
* § 187, OGH **RS0003206** (`ECLI:AT:OGH0002:1983:RS0003206`, 3Ob71/83; 3Ob56/83; 3Ob38/87; 3Ob83/87 (3Ob84/87); 3Ob89/87; 3Ob48/88; 3Ob85/88; 3Ob198/88; 3Ob319/04i; 3Ob321/05k; 3Ob162/06d; 3Ob85/07g; 3Ob222/10h; 3Ob185/11v; 3Ob171/19x; 3Ob70/24a; 3Ob9/26h; 3Ob126/26i; 2026-09-29): »Ein Rekurs gegen den Beschluss, durch welchen der Zuschlag erteilt wird, kann, vereinfacht gesagt, nur in folgenden drei Fällen erhoben werden: 1. Der Rechtsmittelwerber war im Versteigerungstermin anwesend, gehört zu den Personen, welche gemäß § 182 Abs 1 EO wegen Erhebung des Widerspruches zu befragen waren, und macht eine Aktenwidrigkeit nach § 187 Abs 1 Satz 2 EO geltend. 2. Der Rechtsmittelwerber war anwesend und wegen Erhebung des Widerspruchs zu befragen (wie oben 1.) und macht einen der im § 184 EO angeführten Umstände geltend, wegen dem er im Versteigerungstermin erfolglos Widerspruch erhoben hatte. 3. Der Rechtsmittelwerber war im Versteigerungstermin nicht anwesend und macht binnen 14 Tagen nach dem Versteigerungstermin iSd § 187 Abs 1 EO letzter Satz den im § 184 Abs 1 Z 3 EO angeführten Mangel geltend.« Einordnung: Spannung ‚Rekursgründe abschließend‘ (Einschränkung, `rekursNach187`, `rekurs187_beispiele`); 2026 bestätigt.
* § 187, OGH **RS0003220** (`ECLI:AT:OGH0002:1968:RS0003220`, 3Ob52/68; 3Ob28/69; 3Ob116/81; 3Ob56/83; 3Ob114/83; 3Ob59/87 (3Ob60/87); 3Ob112/05z; 3Ob146/07b; 3Ob262/08p; 3Ob162/10k; 3Ob183/11z; 3Ob9/26h; 2026-02-23): »Die im § 187 Abs 1 EO festgelegte Rekursfrist von 14 Tagen gilt absolut, also auch gegenüber dem vom Versteigerungstermin aus einem Versehen des Gerichtes nicht verständigten Beteiligten.« Einordnung: Bestätigt: Die Frist des Satz 4 gilt absolut (`fristEnde187`, nach dem Ende `ausgeschlossen`); 2026 bestätigt.
* § 187, OGH **RS0112770** (`ECLI:AT:OGH0002:1999:RS0112770`, 3Ob266/99k; 3Ob224/01i; 3Ob121/01t; 3Ob134/02f; 3Ob52/20y; 2020-10-06): »1. Es bedarf keiner besonderen beschlussmäßigen Erledigung der gegen eine Zuschlagserteilung erhobenen Widersprüche. Vielmehr ist der Zuschlag entweder zu erteilen oder zu versagen, je nachdem, ob nach der Überzeugung des Exekutionsgerichts keiner oder zumindest einer der Widerspruchsgründe erfüllt ist. 2. Ohne eine besondere Beschlussfassung kann sich die Frage nach einer gesonderten Anfechtung der Entscheidung über erhobene Widersprüche nicht mehr stellen. Wird über Widerspruchsgründe überflüssigerweise mit besonderem Beschluss abgesprochen, so ist eine solche Entscheidung dennoch nicht gesondert anfechtbar, weil eine unlösbare Komplementärbeziehung zwischen der Bejahung beziehungsweise Verneinung geltend gemachter Widerspruchsgründe einerseits und der Versagung beziehungsweise Erteilung des Zuschlags andererseits besteht, setzt doch eine solche Entscheidung entweder die Bejahung zumindest eines Widerspruchsgrunds oder die Verneinung aller solchen Gründe voraus, was im Rechtsmittelverfahren gegen die Versagung beziehungsweise Erteilung des Zuschlags jeweils überprüfbar ist. 3. Der Beschluss über die Abweisung des Widerspruchs der erstbetreibenden Partei ist aufgrund deren erfolgreichen Rekurses gegen die Zuschlagserteilung ersatzlos aufheben und das gegen die Abweisung des Widerspruchs gesondert erhobene Rechtsmittel zurückzuweisen.« Einordnung: Spannung ‚Kein besonderer Beschluss über den Widerspruch‘ (Ergänzung, `beschlussNach185`, `beschluss185_wortlaut_und_rechtsprechung`).
* § 187, OGH **RS0003200** (`ECLI:AT:OGH0002:1928:RS0003200`, 1Ob376/28; 3Ob29/65 (3Ob30/65); 3Ob45/65; 3Ob28/69; 3Ob133/77; 3Ob29/78 (3Ob30/78, 3Ob31/78); 3Ob116/81; 3Ob56/83; 3Ob96/84 (3Ob97/84); 3Ob179/88; 3Ob321/05k; 3Ob171/19x; 2019-11-04): »Der die Erteilung des Zuschlages aufrecht erhaltende Beschluß des Rekursgerichtes kann vom Verpflichteten nicht angefochten werden, wenn er zum Versteigerungstermin nicht erschienen ist.« Einordnung: Quelle, nicht abgebildet: Revisionsrekurs des abwesenden Verpflichteten.
* § 187, OGH **RS0003253** (`ECLI:AT:OGH0002:1965:RS0003253`, 3Ob29/65 (3Ob30/65); 3Ob116/81; 3Ob119/82; 3Ob56/83; 3Ob80/02i; 3Ob321/05k; 3Ob162/06d; 3Ob222/10h; 3Ob171/19x; 2019-11-04): »Gemäß § 187 Abs 1 EO können unter den dort weiter angegebenen Voraussetzungen nur jene Personen den Zuschlagserteilungsbeschluss mit Rekurs anfechten, die im Versteigerungstermin anwesend und wegen Erhebung des Widerspruches zu befragen waren. Eine Ausnahme besteht nur in dem Fall, als der im § 184 Z 3 EO angeführte Mangel, dass nicht alle vom Versteigerungstermin zu verständigenden Personen verständigt wurden, geltend gemacht werden kann.« Einordnung: Bestätigt: Satz 1 ‚nur‘, Ausnahme Z 3 (`rekursNach187`, `rekurs187_nur`).
* § 187, OGH **RS0003174** (`ECLI:AT:OGH0002:1983:RS0003174`, 3Ob56/83; 3Ob179/88; 3Ob80/02i; 3Ob240/15p; 2015-12-16): »Das in § 187 Abs 1 letzer Satz EO normierte Rekursrecht steht nur demjenigen zu, der einerseits zum Versteigerungstermin nicht erschienen ist (bei einem Erscheinen wäre ein Verständigungsmangel geheilt), und der andererseits vom Versteigerungstermin nicht verständigt wurde. Nur der Nichtverständigte kann also den ihn selbst betreffenden Mangel des § 184 Abs 1 Z 3 EO mit Rekurs gem § 187 Abs 1 letzter Satz EO geltend machen.« Einordnung: Spannung ‚Rekurs des Abwesenden nur wegen eigener Nichtverständigung‘ (Einschränkung, `rekursNach187`, `rekurs187_wortlaut_und_rechtsprechung`).
* § 187, OGH **RS0112553** (`ECLI:AT:OGH0002:1999:RS0112553`, 3Ob94/99s; 3Ob256/99i; 3Ob180/13m; 2013-10-08): »Die sich aus Art 15 Abs 9 B-VG ergebende Kompetenz der Länder, im Bereich ihrer Gesetzgebung die zur Regelung des Gegenstandes erforderlichen Bestimmungen des Strafrechtes und Zivilrechtes zu treffen, reicht nach der Judikatur des Verfassungsgerichtshofes nur so weit, als derartige Bestimmungen mit der Hauptmaterie in unerläßlichem Zusammenhang stehen bzw für diese erforderlich sind. Unter diese Annexkompetenz fällt auch die Erlassung exekutionsrechtlicher Bestimmungen.« Einordnung: Quelle, nicht abgebildet: Kompetenz der Länder (Grundverkehr).
* § 187, OGH **RS0113511** (`ECLI:AT:OGH0002:2000:RS0113511`, 3Ob338/99y; 3Ob185/11v; 2011-12-14): »Der Beginn der Rekursfrist gegen den Zuschlag richtet sich für den bei der Versteigerung Anwesenden, aber nicht zum Bieten Zugelassenen nach der allgemeinen Regelung des § 521 Abs 1 ZPO (14 Tage) und nicht nach der Sonderregelung und der absoluten Frist des § 187 Abs 1 letzter Satz EO.« Einordnung: Bestätigt und abgebildet: Frist des Anwesenden nach § 521 Abs 1 ZPO (`rechtzeitig187`).
* § 187, OGH **RS0003227** (`ECLI:AT:OGH0002:1981:RS0003227`, 3Ob116/81; 3Ob112/05z; 3Ob162/10k; 3Ob183/11z; 2011-10-12): »Es bestehen keine Bedenken, dass § 187 Abs 1 letzter Satz EO, eingeführt durch die 1. GEN, nicht verfassungsmäßig wäre.« Einordnung: Quelle, nicht abgebildet: Verfassungsmäßigkeit des Satz 4.
* § 187, OGH **RS0113506** (`ECLI:AT:OGH0002:2000:RS0113506`, 3Ob256/99i; 3Ob112/05z; 3Ob162/10k; 3Ob183/11z; 2011-10-12): »Geht es bloß um den Beginn einer speziellen Rechtsmittelfrist, die in keinem erkennbaren Zusammenhang mit dem Zweck des Grundverkehrsrechtes (Kontrolle des Verkehrs mit bestimmten Liegenschaften) steht, wird diese Regelung (§ 187 Abs 1 letzter Satz EO) durch § 23 SbgGVG nicht berührt, weshalb auch im Geltungsbereich dieses Gesetzes die im § 187 Abs 1 letzter Satz EO festgelegte Rekursfrist ab dem Tag der Versteigerung zu laufen beginnt, wenn der Zuschlag schon im Versteigerungstermin erteilt wird.« Einordnung: Bestätigt: Die Frist des Satz 4 beginnt mit dem Tag der Versteigerung (`fristEnde187`).
* § 187a, OGH **RS0002772** (`ECLI:AT:OGH0002:1976:RS0002772`, 3Ob156/76; 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Zum Anspruch des Erstehers aus einer zwischen Schätzung und Zuschlagserteilung eingetretenen Verschlechterung wegen Fehlens von Zubehörgegenständen (Vergütungsanspruch allenfalls aus § 156 Abs 1 EO, keinesfalls aber ableitbar aus den Bestimmungen der §§ 209 ff EO).« Einordnung: Quelle, nicht abgebildet: Vergütungsanspruch wegen fehlenden Zubehörs.
* § 187a, OGH **RS0002805** (`ECLI:AT:OGH0002:1988:RS0002805`, 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Auch bei erheblichen Verschlechterungen des Wertes der Liegenschaft vor dem Übergang der Gefahr hat der Ersteher nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren; er kann hingegen keine Minderung seines Meistbots verlangen.« Einordnung: Quelle: Aufhebung wegen Verschlechterung (Spannung zu § 189 im Modul `Verwaltung188`); § 187a regelt die Aufhebung auf Antrag des Verpflichteten, nicht des Erstehers.

## Spannungen

### Nicht zugelassene Bietinteressenten sind zu befragen
**Art:** Ergänzung

**Wortlaut:** § 182 Abs 1 Satz 1 EO: „Nach Schluss der Versteigerung sind die Personen, die mitgeboten haben, die öffentlichen Organe, welche zur Vorschreibung und Eintreibung der von der Liegenschaft zu entrichtenden Steuern, Zuschläge und sonstigen öffentlichen Abgaben berufen sind, sowie alle Anwesenden, die gemäß §§ 171 bis 173 vom Versteigerungstermin zu verständigen waren, vom Richter über die Gründe, aus welchen gegen die Erteilung des Zuschlags Widerspruch erhoben werden kann, zu belehren und sodann zu befragen, ob und aus welchen Gründen sie Widerspruch erheben.“

**Rechtsprechung:** OGH RS0113510, 3Ob338/99y, 2000-03-22: »Unter den in § 182 Abs 1 EO genannten Personen, die mitgeboten haben, sind richtigerweise auch die schon von vornherein zum Bieten nicht zugelassenen Bietinteressenten zu verstehen, weil sich diese sonst gegen den Zuschlag verteidigen könnten.«

**Modell:** `befragungNach182` gibt für den nicht zugelassenen Bietinteressenten nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` (`befragung182_beispiele`).

### Kein besonderer Beschluss über den Widerspruch
**Art:** Ergänzung

**Wortlaut:** § 185 Abs 1 EO: „Über einen erhobenen Widerspruch ist in der Regel gleich im Versteigerungstermin mittels Beschlusses zu entscheiden.“

**Rechtsprechung:** OGH RS0112770, 3Ob266/99k, zuletzt 3Ob52/20y, 2020-10-06: »1. Es bedarf keiner besonderen beschlussmäßigen Erledigung der gegen eine Zuschlagserteilung erhobenen Widersprüche. Vielmehr ist der Zuschlag entweder zu erteilen oder zu versagen, je nachdem, ob nach der Überzeugung des Exekutionsgerichts keiner oder zumindest einer der Widerspruchsgründe erfüllt ist.«

**Modell:** `beschlussNach185` gibt nach dem Wortlaut `besteht`, nach der Rechtsprechung ‚nicht geregelt‘ (`beschluss185_wortlaut_und_rechtsprechung`).

### Versagung wegen Z 3 nur bei möglicher Beeinträchtigung
**Art:** Einschränkung

**Wortlaut:** § 186 Abs 1 EO: „Der Zuschlag ist zu versagen, wenn ein begründeter Widerspruch erhoben wurde oder wenn das Vorhandensein der im § 184 Abs. 1 Z 2, 3, 4, 6 und 7 angegebenen Mängel auf eine andere Weise offenbar wurde.“

**Rechtsprechung:** OGH RS0003177, 3Ob133/67, zuletzt 3Ob113/07z, 2007-06-28: »Wurde ein bücherlich Berechtigter vom Versteigerungstermin nicht verständigt, so ist der Zuschlag zu versagen, wenn durch die Erteilung seine Rechte beeinträchtigt werden könnten.« Ebenso OGH RS0122251, 3Ob113/07z, 2007-06-28: »Auf eine unterbliebene Zustellung kann ein Widerspruch gegen die Zuschlagserteilung (§184 Abs1 Z3 EO) nur bei Verletzung eines Rechtschutzinteresses gegründet werden.«

**Modell:** `versagungNach186` nimmt die Beeinträchtigung nach der Rechtsprechung als notwendige Bedingung (Wertung); nach dem Wortlaut liest es sie nicht (`versagung186_wortlaut_und_rechtsprechung`).

### Nachträglich erworbene Fähigkeit zum Erwerb
**Art:** Ergänzung

**Wortlaut:** § 186 Abs 2 Satz 2 EO: „Auf den Mangel eines gesetzmäßigen Vadiums, sowie auf das Fehlen des Nachweises der Vertretungsbefugnis oder Bevollmächtigung ist trotz Widerspruches nicht Rücksicht zu nehmen, wenn diese Mängel vor Entscheidung über den Zuschlag durch nachträglichen Erlag oder Ergänzung der Sicherheit oder durch nachträgliche Beibringung der im § 180 bezeichneten Urkunden beseitigt werden.“

**Rechtsprechung:** OGH RS0003288, 3Ob36/85, 1985-04-24: »der Widerspruchsgrund des § 184 Abs 1 Z 7 EO liegt daher nur vor, solange dem Meistbietenden die Fähigkeit zum Erwerb fehlt.« Ebenso OGH RS0003281, 3Ob36/85, 1985-04-24: »Die Sachlage ist dem im § 186 Abs 2 EO geregelten Fall der Sanierung so ähnlich, daß sie gleich zu behandeln ist.«

**Modell:** `versagungNach186` behandelt nach der Rechtsprechung die vor der Entscheidung erworbene Fähigkeit (Z 7 erster Fall) wie die Fälle des Abs 2 Satz 2 (`ausgeschlossen`), nach dem Wortlaut nicht (`versagung186_wortlaut_und_rechtsprechung`). Die Rechtssätze betreffen das Wiener Ausländergrunderwerbsgesetz; die Übertragung auf jeden Fall der Z 7 erster Fall ist **Folgerung**.

### Rekursgründe gegen den Zuschlag abschließend
**Art:** Einschränkung

**Wortlaut:** § 187 Abs 1 Satz 2 EO: „Die Anfechtung kann auf einen der im § 184 angeführten Umstände oder darauf gegründet werden, dass der Zuschlag mit dem Inhalt des über den Versteigerungstermin aufgenommenen Protokolles oder anderer nach Vorschrift dieses Gesetzes bei der Entscheidung über den Zuschlag zu berücksichtigender Akten nicht übereinstimmt, oder dass sich das Meistbot auf ein anderes Grundstück bezieht.“

**Rechtsprechung:** OGH RS0003206, 3Ob71/83, zuletzt 3Ob126/26i, 2026-09-29: »Ein Rekurs gegen den Beschluss, durch welchen der Zuschlag erteilt wird, kann, vereinfacht gesagt, nur in folgenden drei Fällen erhoben werden« Ebenso OGH RS0003269, 3Ob89/87, 3Ob252/05p, 2006-02-15.

**Modell:** `rekursNach187` gibt für einen anderen Grund nach dem Wortlaut ‚nicht geregelt‘ (Satz 2 ohne ‚nur‘), nach der Rechtsprechung `ausgeschlossen` (`rekurs187_beispiele`).

### Rekurs des Abwesenden nur wegen der eigenen Nichtverständigung
**Art:** Einschränkung

**Wortlaut:** § 187 Abs 1 Satz 4 EO: „Der in § 184 Abs. 1 Z 3, angeführte Mangel kann innerhalb einer Frist von 14 Tagen nach dem Versteigerungstermin von den gemäß § 171 erster Satz von der Versteigerung zu verständigenden Personen auch dann mit Rekurs geltend gemacht werden, wenn sie im Versteigerungstermin nicht anwesend waren.“

**Rechtsprechung:** OGH RS0003174, 3Ob56/83, zuletzt 3Ob240/15p, 2015-12-16: »Nur der Nichtverständigte kann also den ihn selbst betreffenden Mangel des § 184 Abs 1 Z 3 EO mit Rekurs gem § 187 Abs 1 letzter Satz EO geltend machen.«

**Modell:** `rekursNach187` verlangt nach der Rechtsprechung, dass der Rekurrent selbst nicht verständigt wurde (Tatsache), nach dem Wortlaut nicht (`rekurs187_wortlaut_und_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nicht einmal einen Monat‘ (§ 184 Abs 1 Z 1):** Am Tag, der dem Tag der Aufnahme im Folgemonat entspricht, sagt der Text nicht, ob der Monat voll ist: `offen` (`z1Mangel184_grenze`). Die Monatsfrist ist ein Abstand zwischen zwei Ereignissen, keine Handlungsfrist; sie verschiebt sich nicht.
* **Acht Tage (§ 183 Abs 1 Satz 2, Abs 3 Satz 1, § 185 Abs 3):** Ordnungsfristen des Gerichts; ob ein Ende an einem freien Tag rückt, bleibt offen (`Fristart78`, ungeklärte Art); das Modell nennt keine Folge der Überschreitung (`achtTage183`).
* **Aufschiebung nach § 187a Abs 1:** ‚aufzuheben und bis zur Entscheidung darüber das Exekutionsverfahren aufzuschieben, wenn‘: das Modell knüpft beides an dieselben Voraussetzungen (`aufhebung187a`).
* **Vier Wochen (§ 187a Abs 4):** als 28 Tage ab dem späteren der Tage von Zustellung und Rechtskraft; beide Fristen müssen gewahrt sein (`frist187a_feiertag`).
* **‚die im § 180 bezeichneten Urkunden‘ (§ 186 Abs 2 Satz 2, Verweis ins Leere):** Der geltende § 180 (`NOR40233699`) nennt seit BGBl. I Nr. 86/2021 keine Urkunden; den Nachweis der Vertretungsbefugnis durch öffentliche Urkunden oder öffentlich beglaubigte Vollmacht regelte § 180 Abs 2 Satz 1 der Fassung vom 30. Juni 2021 (`NOR40009551`). Lesart als Eingabe (`Lesart186`: Verweis auf die früheren Urkunden oder ins Leere), beide gerechnet (`versagung186_beispiele`); der Mangel des Vadiums bleibt nach beiden heilbar (`versagung186_vadium_beseitigt`).
* **‚anzuwenden‘ (§ 183 Abs 3 Satz 4):** Der Verweis ist nicht als ‚sinngemäß‘ bezeichnet; das Modell rechnet die Angaben des § 168 und die Beilagen des § 170 Abs 3 unverändert für die Bekanntmachung des Zuschlags (`verweis183_wie_168_170`), auch die für den Zuschlag kaum passenden (etwa Z 6 Zeit und Ort). § 169 nennt Satz 4 nicht; die Lesart `Edikt167.Lesart169z3` wird daher nicht gebraucht.
* **Gesetzliche Vertretung (§ 187a):** Die Voraussetzungen werden als Wertungen über die Bescheinigung eingegeben; das Modell prüft die Bescheinigung nicht.

## Befunde

Das Modul `Zuschlag182` bildet §§ 182 bis 187a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 183 Abs 3 Satz 3 mit § 195 Abs 1 (`zuschlag183_beispiele`, `Ueberbot195.zulaessig195_wie_183`):** ‚Ist ein Überbot zulässig‘ rechnet `schritt183` aus Meistbot und Schätzwert mit der Schwelle `unterDreiViertel195` (nachgezogen mit EO Paket 12; vorher war die Zulässigkeit eine Tatsache, und `EO.Ueberbot195` rechnete dieselbe Schwelle getrennt).

* **§ 182 Abs 1 Satz 2 (`bedacht182_nur_im_termin`):** Für alle Erklärungen außer den sonstigen: was nicht im Termin vorgebracht wird, ist nicht zu berücksichtigen.
* **§ 183 Abs 1 Satz 4 und § 190 Abs 2 (`art183_wie_190`):** Für alle Eingaben erlaubt der unter Vorbehalt erteilte Zuschlag die einstweilige Verwaltung wie der erteilte.
* **§ 183 Abs 3 Satz 4 mit §§ 168 und 170 Abs 3 (`verweis183_wie_168_170`):** Für alle gemeinsamen Eingaben rechnet die Bekanntmachung der Zuschlagserteilung jede Angabe wie `Edikt167.pflicht168` und jede Beilage wie `Edikt167.beilage170`; ohne Erteilung nichts.
* **Acht Tage, Feiertag (`erteilung183_beispiele`):** Termin am 30. 11. 2026, Ende am Feiertag 8. 12., offen bis 9. 12.
* **§ 185 Abs 2 (`fortgang185_nie_beide`):** Wiederaufnahme und neuer Termin bestehen nie zugleich; gebunden ist nur das nicht entkräftete Anbot (`fortgang185_beispiele`).
* **§ 186 Abs 2 Satz 2 (`versagung186_vadium_beseitigt`):** Für alle Mängel, Lesarten und Sichten führt ein vor der Entscheidung beseitigter Vadiummangel nie zur Versagung.
* **§ 187 Abs 1 Satz 1 (`rekurs187_nur`):** Für alle Gründe und Sichten: wer nicht anwesend, nicht nach § 171 zu verständigen und nicht Ersteher ist, kann den Zuschlag nicht anfechten.
* **§ 187 Abs 1 Satz 4, Feiertag (`rekurs187_beispiele`):** Termin am 24. 11. 2026, 14 Tage bis zum Feiertag 8. 12., verschoben auf den 9. 12.; danach absolut ausgeschlossen (RS0003220).
* **§ 187a Abs 4, Feiertag (`frist187a_feiertag`):** Termin am 8. 9. 2026; die drei Monate enden am Feiertag 8. 12., verschoben auf den 9. 12., und begrenzen die später beginnenden vier Wochen.
* **§ 187a neben § 189 Abs 1 (`aufhebung187a_neben_189`):** § 189 Abs 1 schließt die Anfechtung des rechtskräftigen Zuschlags wegen Aufhebung des Titels aus; § 187a Abs 2 erlaubt die Aufhebung schon bei geltend gemachter Nichtigkeit des Titels (besondere Regel). § 187a Abs 3 schließt für alle Eingaben aus (`aufhebung187a_abs3`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚nur‘, ‚kein Bedacht‘, ‚nicht zu versagen‘, ‚nicht berechtigt‘, ‚nicht aufzuheben‘ und ‚keine Rückabwicklung‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Anwesenheit, Widerspruch, Termin, Zustellung, Rechtskraft, Erscheinen, Beseitigung, Grundverkehr, Antrag, Aufhebung und Zeitpunkte des Einlangens sind Tatsachen; Begründetheit, Zulässigkeit des Anbots, eigenes Recht, Beeinträchtigung, Wirksamkeitsvoraussetzung, die Voraussetzungen des § 187a und die Erforderlichkeit weiterer Verfügungen sind Wertungen.
* Tage als `KalenderTag`. Fristberechnung: der Tag des Termins bzw. des Fristbeginns zählt nicht; ein Ende an einem freien Tag rückt bei den Verfahrensfristen (§§ 187 und 187a) nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (`Fristart78.ende78`), bei den acht Tagen des Gerichts bleibt das offen; die Frist des anwesenden Rekurrenten über `Rekurs65.rekursRechtzeitig65` (Rechtsprechungs-Sicht, ohne Antrag auf Beigebung eines Rechtsanwalts).
* Unmögliche Eingaben ergeben `none`: Termin vor der Aufnahme des Edikts (`z1Mangel184`), Tag vor dem Termin (`achtTage183`), ungültige Folge von Geboten (`bindung185`), Zustellung oder Rechtskraft vor dem Termin (`frist187a`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Zuschlag182`, in zwei Läufen über alle Definitionen außer den Beispieldaten (`mangel186`, `rekurrent187`, `abwesend187`, `aufhebungBsp187a`). Erster Lauf (§§ 182 bis 185): 72 Mutanten, 62 gültig, 55 getötet, 7 überlebt, 10 ungültig. Zweiter Lauf (§§ 186 bis 187a, nach ersten neuen Fällen in `rekurs187_beispiele`, `frist187a_feiertag` und `aufhebung187a_beispiele`): 81 Mutanten, 62 gültig, 53 getötet, 9 überlebt, 19 ungültig. Ungültig heißt jeweils Typfehler im Mutanten (kein paralleler Build). Danach neue Fälle in `z1Mangel184_grenze` (Termin am Tag der Aufnahme), `erteilung183_beispiele` (am Tag des Termins), `zuschlag183_beispiele` (Meistbot), `versagung186_wortlaut_und_rechtsprechung` (Beeinträchtigung offen) und `rekurs187_beispiele` (anderer Anwesender rügt die Erteilung); Nachlauf `--def versagungNach186 --def rekursNach187 --def z1Mangel184 --def achtTage183 --def schritt183`: 59 Mutanten, 48 gültig, 48 getötet, 0 überlebt, 11 ungültig. Die verbleibenden zehn Überlebenden sind gleichwertig:

Nachlauf 21. Dezember 2026 nach der Umstellung von `schritt183` auf Meistbot und Schätzwert (`--def schritt183 --def unterDreiViertel195`, `-j 1`): 17 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 0 ungültig.

* `befragung182`, `beschluss185`, `versagung186` und `rekurs187` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `beschluss185` mit verneintem Widerspruch in der Rechtsprechungs-Sicht: diese Sicht gibt in beiden Fällen ‚nicht geregelt‘.
* `rueckbeziehung186` mit vertauschten Argumenten von `GBG.Rangordnung.gleicherRang`: symmetrisch.
* `frist187a` mit vertauschter Zustellung und Rechtskraft in `wochenEnde187a`: der spätere Tag ist symmetrisch.
* `aufhebung187a` mit vertauschten Gliedern von `Wertung.und` und `Wertung.oder` (drei Mutanten): kommutativ.

Nach der Lesart zu § 186 Abs 2 Satz 2 und dem Verweis in § 183 Abs 3 Satz 4 Nachlauf `--def verweis183 --def versagungNach186 --def versagung186 --def bezugnahme183 --def kenntnis187 --def einvernahme187a`: 22 Mutanten, 20 gültig, 14 getötet, 6 überlebt, 2 ungültig. Die sechs Überlebenden in `versagung186` sind gleichwertig: zwei vertauschen Sichten (`beide5b` ist symmetrisch), vier ersetzen eine Lesart durch die andere, wobei beide Lesarten noch vorkommen; die Lesart wirkt nur beim Vertretungsmangel mit nachgewiesener Vollmacht, und dort hängt das Ergebnis nicht von der Sicht ab.

Ohne gültigen Werkzeug-Mutanten: `grund184`, `bezeichnung183`, `bezugnahme183`, `rechtzeitig187`, `kenntnis187`, `verfuegung187`, `wochenEnde187a`, `einvernahme187a`. Zwölf Handmutanten unter `~/scratch/eo/tmp-Zuschlag182/hand/`, alle getötet: `grund184` mit ‚nicht geregelt‘ für den anderen Grund und mit ‚nicht geregelt‘ für Z 1 bis 7 (`z1Mangel184_grenze`); `bezeichnung183` mit ‚nicht geregelt‘ und `bezugnahme183` ohne die Bedingungen (`zuschlag183_beispiele`); `rechtzeitig187` mit vertauschter Zustellung und Einbringung und mit Endbeschluss statt anderem Beschluss (`rechtzeitig187_beispiele`); `kenntnis187` ohne den Verpflichteten und `verfuegung187` mit verneinter Erforderlichkeit (`versagungsrekurs187_beispiele`); `wochenEnde187a` mit 27 Tagen und ohne Rechtskraft (`frist187a_feiertag`); `einvernahme187a` mit Einvernahme des sonstigen Beteiligten und ohne den betreibenden Gläubiger (`aufhebung187a_beispiele`).

## Nicht modelliert

Alle Stellen der §§ 182 bis 187a sind mit `@key` abgebildet, außer:

* @nicht-modelliert p184/abs1/z7/satz2: Kein Normtext, nur der Vermerk der Aufhebung der Z 8 durch BGBl. I Nr. 59/2000.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 182, 183, 184, 185, 186, 187, 187a EO, OGH RS0113510, RS0112770, RS0003177, RS0003288, RS0003206, RS0003174 | `befragung182_beispiele`, `art183_wie_190`, `verweis183_wie_168_170`, `z1Mangel184_grenze`, `versagung186_wortlaut_und_rechtsprechung`, `rekurs187_nur`, `rekurs187_beispiele`, `frist187a_feiertag`, `aufhebung187a_neben_189`

namespace AustrianLawLean.EO.Zuschlag182

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Termin177 (steigend177 meistbot177)
open AustrianLawLean.EO.Verwaltung188 (Zuschlag190)

/-! ## Belehrung, Befragung und Widerspruch (§ 182) -/

/-- Wer nach dem Schluss der Versteigerung belehrt und befragt werden könnte (§ 182 Abs 1 Satz 1, OGH RS0113510). -/
inductive Person182 where
  /-- Ein Bietinteressent; das Feld sagt, ob er zum Bieten zugelassen war und mitgeboten hat. -/
  | bieter (mitgeboten : Bool)
  /-- Ein öffentliches Organ, das zur Vorschreibung und Eintreibung der Abgaben von der Liegenschaft berufen ist. -/
  | abgabenorgan
  /-- Eine Person, die nach §§ 171 bis 173 vom Versteigerungstermin zu verständigen war; das Feld sagt, ob sie anwesend ist. -/
  | zuVerstaendigen (anwesend : Bool)
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 182 Abs 1 Satz 1 (je Sicht):** Ist die Person vom Richter über die Widerspruchsgründe zu belehren und zu befragen, ob und aus welchen Gründen sie Widerspruch erhebt? Wer mitgeboten hat, die Abgabenorgane und die anwesenden nach §§ 171 bis 173 zu Verständigenden: Pflicht (`besteht`); andere nennt Satz 1 nicht. Den nicht zum Bieten zugelassenen Bietinteressenten nennt der **Wortlaut** nicht (er hat nicht ‚mitgeboten‘; ‚nicht geregelt‘); nach der **Rechtsprechung** zählt er zu den Personen, die mitgeboten haben (OGH RS0113510: `besteht`).
    * @key p182/abs1/satz1 -/
def befragungNach182 (s : Sicht5b) : Person182 → Ausgang
  | .bieter true => .besteht
  | .bieter false => if s = .rechtsprechung then .besteht else .nichtGeregelt
  | .abgabenorgan => .besteht
  | .zuVerstaendigen anwesend => if anwesend then .besteht else .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-- **§ 182 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p182/abs1/satz1 -/
def befragung182 (p : Person182) : Ausgang :=
  beide5b (befragungNach182 .wortlaut p) (befragungNach182 .rechtsprechung p)

/-- Eine Erklärung im Zusammenhang mit dem Zuschlag (§ 182 Abs 1 Satz 2 und 3, Abs 2). -/
inductive Erklaerung182 where
  /-- Ein Widerspruch gegen die Erteilung des Zuschlags; das Feld sagt, ob er sich auf Umstände stützt, die das Recht des Widersprechenden berühren (Wertung). -/
  | widerspruch (eigenesRecht : Wertung)
  /-- Das Vorbringen von Tatsachen, durch die ein erhobener Widerspruch entkräftet werden soll. -/
  | entkraeftung
  /-- Ein Vorbehalt. -/
  | vorbehalt
  /-- Eine unbestimmte Erklärung. -/
  | unbestimmt
  /-- Eine andere Erklärung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 182 Abs 1 Satz 2 und 3, Abs 2:** Ist auf die Erklärung bei der Entscheidung über die Erteilung des Zuschlags Bedacht zu nehmen? Widerspruch und Vorbringen zu seiner Entkräftung ‚nur …, wenn er im Versteigerungstermin selbst erhoben wird‘ (Tatsache): sonst `ausgeschlossen`. Eine Erklärung nach Schluss des Versteigerungsprotokolls (Tatsache), ein Vorbehalt, eine unbestimmte Erklärung und ein Widerspruch, der sich auf Umstände stützt, die das Recht des Widersprechenden nicht berühren (Wertung, Kleene): ‚kein Bedacht‘ (`ausgeschlossen`). Sonst sagt § 182 nichts (ob der Widerspruch begründet ist, entscheidet § 186).
    * @key p182/abs1/satz2
    * @key p182/abs1/satz3
    * @key p182/abs2 -/
def bedacht182 (imTermin nachSchluss : Bool) : Erklaerung182 → Ausgang
  | .widerspruch eigenesRecht =>
    if !imTermin || nachSchluss then .ausgeschlossen else ausschlussWenn (Wertung.nicht eigenesRecht)
  | .entkraeftung => if !imTermin || nachSchluss then .ausgeschlossen else .nichtGeregelt
  | .vorbehalt => .ausgeschlossen
  | .unbestimmt => .ausgeschlossen
  | .sonstige => if nachSchluss then .ausgeschlossen else .nichtGeregelt

/-! ## Widerspruchsgründe (§ 184) -/

/-- Ein Umstand, auf den ein Widerspruch gestützt werden könnte (§ 184 Abs 1). -/
inductive Grund184 where
  /-- Z 1: weniger als ein Monat zwischen der Aufnahme des Edikts in die Ediktsdatei und dem Termin. -/
  | z1
  /-- Z 2: Bekanntmachung ohne den vorgeschriebenen Inhalt oder nicht in der gesetzlichen Art. -/
  | z2
  /-- Z 3: nicht alle zu verständigenden Personen verständigt. -/
  | z3
  /-- Z 4: Fortsetzung ohne Rücksicht auf einen Einstellungsbeschluss. -/
  | z4
  /-- Z 5: §§ 180 und 181 nicht beachtet oder ein Bieter zu Unrecht zurückgewiesen; das Feld sagt, ob der Mangel das Vadium betrifft (§ 186 Abs 2 Satz 2). -/
  | z5 (vadium : Bool)
  /-- Z 6: Bedingungen des höchsten Anbots abweichend oder das Anbot nicht zulässig. -/
  | z6
  /-- Z 7: dem Meistbietenden fehlt die Fähigkeit zum Vertragsabschluss oder zum Erwerb (Feld `false`), oder das höchste Anbot gab ein nicht gehörig ausgewiesener Vertreter ab (Feld `true`). -/
  | z7 (vertreter : Bool)
  /-- Ein anderer Umstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 184 Abs 1 Satz 1 und Abs 2:** Kann ein Widerspruch auf den Umstand gestützt werden, und sind die angeführten Gründe von Amts wegen festzustellen? ‚kann nur darauf gestützt werden‘: die Gründe der Z 1 bis 7 `besteht` (und sind nach Abs 2 von Amts wegen festzustellen), ein anderer `ausgeschlossen`.
    * @key p184/abs1/satz1
    * @key p184/abs1/z1
    * @key p184/abs1/z2
    * @key p184/abs1/z3
    * @key p184/abs1/z4
    * @key p184/abs1/z5
    * @key p184/abs1/z6
    * @key p184/abs1/z7/satz1
    * @key p184/abs2 -/
def grund184 : Grund184 → Ausgang
  | .anderer => .ausgeschlossen
  | _ => .besteht

/-- **§ 184 Abs 1 Z 1:** Hat die Frist zwischen der Aufnahme des Versteigerungsedikts in die Ediktsdatei und dem Termin ‚nicht einmal einen Monat betragen‘? Termin vor dem Tag, der dem Tag der Aufnahme im Folgemonat entspricht (`Datum.plusMonate`): `ja`; danach: `nein`; an diesem Tag selbst sagt der Text nicht, ob der Monat voll ist (der Tag der Aufnahme mitzählt): `offen`. Ein Termin vor der Aufnahme ist unmöglich: `none`.
    * @key p184/abs1/z1 -/
def z1Mangel184 (aufnahme termin : KalenderTag) : Option Wertung :=
  let m := (Datum.plusMonate aufnahme.val 1).toTag
  if termin.val.toTag < aufnahme.val.toTag then none
  else if termin.val.toTag < m then some .ja
  else if termin.val.toTag = m then some .offen
  else some .nein

/-! ## Erteilung des Zuschlags (§ 183) -/

/-- **§ 183 Abs 1 Satz 1:** Ist dem Meistbietenden der Zuschlag gleich im Versteigerungstermin mittels Beschlusses zu erteilen und der Beschluss zu verkünden? ‚Wird kein Widerspruch erhoben‘ (Tatsache) und hat der Richter das Anbot für zulässig befunden (Wertung): Pflicht (`besteht`); mit Widerspruch sagt Satz 1 nichts (dann §§ 185 und 186).
    * @key p183/abs1/satz1 -/
def erteilung183 (widerspruch : Bool) (zulaessig : Wertung) : Ausgang :=
  if widerspruch then .nichtGeregelt else folgeWenn zulaessig

/-- Wem der Beschluss über den Zuschlag oder über den Widerspruch zuzustellen ist oder wer vom Zuschlag zu verständigen ist (§ 183 Abs 1 Satz 2 und 3, § 185 Abs 3, § 187 Abs 4). -/
inductive Empfaenger183 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Meistbietende. -/
  | meistbietender
  /-- Der Eigentümer der Liegenschaft, auf der sich das Superädifikat befindet. -/
  | grundeigentuemer
  /-- Eine andere zum Rekurs berechtigte Person. -/
  | rekursberechtigt
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 183 Abs 1 Satz 2 und 3:** Ist der Beschluss über den Zuschlag dem Empfänger in schriftlicher Ausfertigung zuzustellen (beim Grundeigentümer: ist er vom Zuschlag zu verständigen)? Verpflichteter, betreibender Gläubiger und Meistbietender: `besteht`; der Grundeigentümer ‚bei Superädifikaten‘: `besteht`, sonst nicht genannt; andere nennt Satz 2 nicht. Die Frist von acht Tagen prüft `achtTage183`.
    * @key p183/abs1/satz2
    * @key p183/abs1/satz3 -/
def zustellung183 (g : Gegenstand97) : Empfaenger183 → Ausgang
  | .verpflichteter => .besteht
  | .betreibenderGlaeubiger => .besteht
  | .meistbietender => .besteht
  | .grundeigentuemer => if g = .superaedifikat then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- **§ 183 Abs 1 Satz 2, Abs 3 Satz 1, § 185 Abs 3 (Fristende, offener Rahmen):** ‚innerhalb acht Tagen nach dem Versteigerungstermin‘: der Tag des Termins zählt nicht (§ 125 ZPO über § 78 EO); ein Ende an einem freien Tag zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`).
    * @key p183/abs1/satz2 -/
def achtTageEnde183 (k : Fristkalender) (termin : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .ungeklaert k termin 8

/-- **§ 183 Abs 1 Satz 2, Abs 3 Satz 1, § 185 Abs 3:** Ist die Handlung des Gerichts (Zustellung, Bekanntmachung) am Tag innerhalb der acht Tage? Bis zum Fristende `ja`, im offenen Rahmen `offen`, danach `nein`. Ein Tag vor dem Termin ist unmöglich: `none`.
    * @key p183/abs1/satz2 -/
def achtTage183 (k : Fristkalender) (termin tag : KalenderTag) : Option Wertung :=
  if tag.val.toTag < termin.val.toTag then none
  else some ((achtTageEnde183 k termin).rechtzeitig tag.val.toTag)

/-- **§ 183 Abs 1 Satz 4:** Wie ist der Zuschlag zu erteilen? ‚Unterliegt die Übertragung des Eigentums landesgesetzlichen Grundverkehrsgesetzen‘ (Tatsache): ‚unter Vorbehalt‘; sonst ohne Vorbehalt (`Verwaltung188.Zuschlag190`).
    * @key p183/abs1/satz4 -/
def art183 (grundverkehr : Bool) : Zuschlag190 :=
  if grundverkehr then .vorbehalten else .erteilt

/-- **§ 183 Abs 1 Satz 4:** Ist der unter Vorbehalt erteilte Zuschlag für rechtswirksam zu erklären? ‚bei Vorliegen der von dem jeweiligen Grundverkehrsgesetz festgelegten Voraussetzung‘ (Wertung): Pflicht (`besteht`); beim Zuschlag ohne Vorbehalt sagt Satz 4 nichts.
    * @key p183/abs1/satz4 -/
def wirksamerklaerung183 (z : Zuschlag190) (voraussetzung : Wertung) : Ausgang :=
  if z = .vorbehalten then folgeWenn voraussetzung else .nichtGeregelt

/-- Eine Angabe in der Ausfertigung des Zuschlagsbeschlusses (§ 183 Abs 2). -/
inductive Angabe183 where
  /-- Die versteigerte Liegenschaft. -/
  | liegenschaft
  /-- Das auf den Ersteher übergehende Zubehör. -/
  | zubehoer
  /-- Der Ersteher. -/
  | ersteher
  /-- Das Gebot, für das der Zuschlag erteilt wurde. -/
  | gebot
  /-- Die Bedingungen des Zuschlags. -/
  | bedingungen
  deriving DecidableEq, Repr

/-- **§ 183 Abs 2 Satz 1:** Ist die Angabe in der Ausfertigung zu bezeichnen? Alle fünf: Pflicht (`besteht`).
    * @key p183/abs2/satz1 -/
def bezeichnung183 (_a : Angabe183) : Ausgang := .besteht

/-- **§ 183 Abs 2 Satz 2:** Kann die Angabe durch Bezugnahme geschehen? Das Zubehör auf das Schätzungsgutachten, die Bedingungen auf die Versteigerungsbedingungen: Befugnis (`besteht`); für die anderen Angaben sagt Satz 2 nichts.
    * @key p183/abs2/satz2 -/
def bezugnahme183 : Angabe183 → Ausgang
  | .zubehoer => .besteht
  | .bedingungen => .besteht
  | _ => .nichtGeregelt

/-- Ein Schritt nach der Erteilung des Zuschlags (§ 183 Abs 3). -/
inductive Schritt183 where
  /-- Öffentliche Bekanntmachung der Erteilung (innerhalb von acht Tagen). -/
  | bekanntmachung
  /-- Anmerkung im Grundbuch. -/
  | anmerkung
  /-- Angabe der Höhe des Meistbots in der Bekanntmachung. -/
  | meistbot
  /-- Bekanntmachung der Frist für Überbote und des Mindestbetrags. -/
  | ueberbot
  deriving DecidableEq, Repr

/-- **Schwelle des § 195 Abs 1:** Erreicht das Meistbot (Cent), für das der Zuschlag erteilt wurde, drei Viertel des Schätzungswertes der Liegenschaft und des Zubehörs (Cent) nicht? Genau dann, wenn das Vierfache des Meistbots kleiner ist als das Dreifache des Schätzwerts (ohne Rundung). Steht hier, damit § 183 Abs 3 Satz 3 (‚Ist ein Überbot zulässig‘) die Schwelle rechnet; die Zulässigkeit des Überbots selbst bildet `Ueberbot195.zulaessigNach195` ab. -/
def unterDreiViertel195 (meistbot schaetzwert : Nat) : Bool :=
  decide (4 * meistbot < 3 * schaetzwert)

/-- **§ 183 Abs 3 Satz 1 bis 3 und Abs 5:** Ist der Schritt nach der Erteilung des Zuschlags (Tatsache) zu setzen? Bekanntmachung und Angabe des Meistbots: Pflicht (`besteht`); die Anmerkung ‚im Grundbuch‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`); Frist und Mindestbetrag des Überbots, ‚Ist ein Überbot zulässig‘: gerechnet mit der Schwelle des § 195 Abs 1 aus Meistbot und Schätzwert (`unterDreiViertel195`); darunter `besteht`, sonst nicht genannt. Ohne Erteilung sagt Abs 3 nichts. Abs 5: gleich, ob der Zuschlag unter Abweisung eines Widerspruchs erteilt wurde (der Widerspruch ist keine Eingabe).
    * @key p183/abs3/satz1
    * @key p183/abs3/satz2
    * @key p183/abs3/satz3
    * @key p183/abs5 -/
def schritt183 (g : Gegenstand97) (erteilt : Bool) (meistbot schaetzwert : Nat) : Schritt183 → Ausgang
  | .bekanntmachung => if erteilt then .besteht else .nichtGeregelt
  | .anmerkung => if erteilt then liegenschaft238 g .besteht else .nichtGeregelt
  | .meistbot => if erteilt then .besteht else .nichtGeregelt
  | .ueberbot => if erteilt && unterDreiViertel195 meistbot schaetzwert then .besteht else .nichtGeregelt

/-- Worauf § 183 Abs 3 Satz 4 für die Bekanntmachung der Zuschlagserteilung verweist. -/
inductive Verweis183 where
  /-- Eine Angabe nach § 168 (`Edikt167.Inhalt168`). -/
  | inhalt (i : Edikt167.Inhalt168)
  /-- Eine Beilage in der Ediktsdatei nach § 170 Abs 3 (`Edikt167.Beilage170`). -/
  | beilage (b : Edikt167.Beilage170)
  deriving DecidableEq, Repr

/-- **§ 183 Abs 3 Satz 4 und Abs 5:** Muss die Bekanntmachung der Zuschlagserteilung (Tatsache: erteilt) die Angabe enthalten oder die Beilage angeschlossen haben? ‚§§ 168 und 170 Abs. 3 sind anzuwenden‘: die Angaben wie im Versteigerungsedikt (`Edikt167.pflicht168` mit dem Gegenstand und dem Anlass `Edikt167.Anlass168`), die Beilagen in der Ediktsdatei wie dort (`Edikt167.beilage170`, Gebäude als Tatsache, außergewöhnlicher Umfang als Wertung, beide Lesarten des § 141). Ohne Erteilung sagt Satz 4 nichts. Abs 5: auch beim Zuschlag unter Abweisung eines Widerspruchs.
    * @key p183/abs3/satz4
    * @key p183/abs5 -/
def verweis183 (g : Gegenstand97) (a : Edikt167.Anlass168) (gebaeude : Bool) (aussergewoehnlich : Wertung) (erteilt : Bool) :
    Verweis183 → Ausgang
  | .inhalt i => if erteilt then Edikt167.pflicht168 g a i else .nichtGeregelt
  | .beilage b => if erteilt then Edikt167.beilage170 gebaeude aussergewoehnlich b else .nichtGeregelt

/-- **§ 183 Abs 4 und 5:** Kann die Person beantragen, dass die Verlautbarung auf ihre Kosten in die Zeitung für amtliche Kundmachungen eingeschaltet wird? ‚Wer vom Versteigerungstermin zu verständigen war‘ (Tatsache): Befugnis (`besteht`); andere nennt Abs 4 nicht. Abs 5: auch beim Zuschlag unter Abweisung eines Widerspruchs.
    * @key p183/abs4
    * @key p183/abs5 -/
def zeitung183 (zuVerstaendigen : Bool) : Ausgang :=
  if zuVerstaendigen then .besteht else .nichtGeregelt

/-! ## Entscheidung über den Widerspruch (§ 185) -/

/-- **§ 185 Abs 1 (je Sicht):** Ist über den erhobenen Widerspruch mittels (eigenen) Beschlusses zu entscheiden? Nach dem **Wortlaut** ‚mittels Beschlusses zu entscheiden‘: Pflicht (`besteht`), ‚in der Regel gleich im Versteigerungstermin‘. Nach der **Rechtsprechung** ‚bedarf [es] keiner besonderen beschlussmäßigen Erledigung‘; der Zuschlag ist zu erteilen oder zu versagen (OGH RS0112770: ‚nicht geregelt‘). Ohne Widerspruch sagt Abs 1 nichts.
    * @key p185/abs1 -/
def beschlussNach185 (s : Sicht5b) (widerspruch : Bool) : Ausgang :=
  if !widerspruch then .nichtGeregelt
  else if s = .wortlaut then .besteht else .nichtGeregelt

/-- **§ 185 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p185/abs1 -/
def beschluss185 (widerspruch : Bool) : Ausgang :=
  beide5b (beschlussNach185 .wortlaut widerspruch) (beschlussNach185 .rechtsprechung widerspruch)

/-- Wie es nach der Versagung des Zuschlags infolge des Widerspruchs weitergeht (§ 185 Abs 2 Satz 1). -/
inductive Fortgang185 where
  /-- Die Versteigerung wird, nötigenfalls nach Behebung des Mangels, sogleich wieder aufgenommen und fortgesetzt. -/
  | wiederaufnahme
  /-- Ein neuer Termin wird angeordnet. -/
  | neuerTermin
  /-- Die Anwesenden, die vom Versteigerungstermin zu verständigen waren, sind vorher anzuhören. -/
  | anhoerung
  deriving DecidableEq, Repr

/-- **§ 185 Abs 2 Satz 1:** Was ist nach der Versagung des Zuschlags infolge des Widerspruchs (Tatsache) zu tun? Die zu verständigenden Anwesenden anzuhören: Pflicht (`besteht`). Ob die Versteigerung sogleich wieder aufgenommen werden kann, ‚mit Rücksicht auf die Beschaffenheit des geltend gemachten Mangels‘ (Wertung): dann Wiederaufnahme, sonst neuer Termin (je `besteht`). Ohne solche Versagung sagt Satz 1 nichts.
    * @key p185/abs2/satz1 -/
def fortgang185 (versagt : Bool) (sogleich : Wertung) : Fortgang185 → Ausgang
  | .anhoerung => if versagt then .besteht else .nichtGeregelt
  | .wiederaufnahme => if versagt then folgeWenn sogleich else .nichtGeregelt
  | .neuerTermin => if versagt then folgeWenn (Wertung.nicht sogleich) else .nichtGeregelt

/-- **§ 185 Abs 2 Satz 2:** Ist der Bieter bei der sogleich wieder aufgenommenen Versteigerung an sein Anbot (Cent) gebunden? Die Gebote der geschlossenen Versteigerung in der Reihenfolge ihrer Abgabe; ‚nicht durch ein höheres Anbot entkräftet‘ ist nur das letzte (`Termin177.meistbot177`): `besteht`, ‚soweit nicht die Gründe des für berechtigt erkannten Widerspruches entgegenstehen‘ (Wertung); ein entkräftetes Anbot und eines, das nicht abgegeben wurde: Satz 2 sagt nichts. Ohne Wiederaufnahme sagt Satz 2 nichts. Eine ungültige Folge von Geboten (`Termin177.steigend177`): `none`.
    * @key p185/abs2/satz2 -/
def bindung185 (wiederaufnahme : Bool) (entgegen : Wertung) (gebote : List Nat) (anbot : Nat) : Option Ausgang :=
  if !steigend177 gebote then none
  else if !wiederaufnahme then some .nichtGeregelt
  else if meistbot177 gebote = some anbot then some (folgeWenn (Wertung.nicht entgegen))
  else some .nichtGeregelt

/-- **§ 185 Abs 3:** Ist der Beschluss über den Widerspruch dem Empfänger in schriftlicher Ausfertigung zuzustellen? Kann ‚nicht gleich im Versteigerungstermin entschieden werden‘ (Tatsache): dem Meistbietenden, dem betreibenden Gläubiger, dem Verpflichteten und den anderen zum Rekurs Berechtigten `besteht`, innerhalb acht Tagen (`achtTage183`); sonst sagt Abs 3 nichts.
    * @key p185/abs3 -/
def zustellung185 (nichtImTermin : Bool) : Empfaenger183 → Ausgang
  | .meistbietender | .betreibenderGlaeubiger | .verpflichteter | .rekursberechtigt =>
    if nichtImTermin then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-! ## Versagung des Zuschlags (§ 186) -/

/-- Ein Mangel nach § 184 Abs 1 im Verfahren (Tatsachen und Wertungen, keine Voreinstellungen). -/
structure Mangel186 where
  /-- Der Grund nach § 184 Abs 1. -/
  grund : Grund184
  /-- Wurde deswegen im Termin ein Widerspruch erhoben, auf den Bedacht zu nehmen ist (`bedacht182`)? -/
  widerspruch : Bool
  /-- Ist der Widerspruch begründet (liegt der Mangel vor)? -/
  begruendet : Wertung
  /-- Wurde der Mangel ohne Widerspruch auf andere Weise offenbar? -/
  offenbar : Bool
  /-- Z 3: Sind die nicht geladenen Personen dennoch erschienen oder haben sie einen Vertreter entsendet? -/
  erschienen : Bool
  /-- Z 5 (Vadium) und Z 7: Wurde der Mangel vor der Entscheidung über den Zuschlag beseitigt (nachträglicher Erlag, Ergänzung, Urkunden; bei der Fähigkeit: nachträglich erworben)? -/
  beseitigt : Bool
  /-- Z 3: Könnten durch die Erteilung die Rechte des nicht Verständigten beeinträchtigt werden (OGH RS0003177, RS0122251)? -/
  beeintraechtigt : Wertung
  deriving DecidableEq, Repr

/-- Worauf ‚die im § 180 bezeichneten Urkunden‘ in § 186 Abs 2 Satz 2 verweisen (Lesart, keine Voreinstellung). Der geltende § 180 (`NOR40233699`) regelt Vadium, Verwahrung und Verbot und nennt keine Urkunden; die Urkunden zum Nachweis der Vertretungsbefugnis nannte § 180 Abs 2 Satz 1 der Fassung vom 30. Juni 2021 (`NOR40009551`, Neugliederung durch BGBl. I Nr. 86/2021). -/
inductive Lesart186 where
  /-- Der Verweis meint die Urkunden der früheren Fassung (öffentliche Urkunden oder öffentlich beglaubigte Vollmacht): der nachträglich beigebrachte Vertretungsnachweis heilt. -/
  | fruehereUrkunden
  /-- Der Verweis geht ins Leere: Abs 2 Satz 2 heilt das Fehlen des Vertretungsnachweises nicht (der Mangel des Vadiums bleibt heilbar). -/
  | insLeere
  deriving DecidableEq, Repr

/-- **§ 186 Abs 1 und 2 (je Lesart und Sicht):** Ist der Zuschlag wegen des Mangels zu versagen? Abs 1: ‚wenn ein begründeter Widerspruch erhoben wurde‘ (`besteht` nach der Wertung) ‚oder wenn das Vorhandensein der im § 184 Abs. 1 Z 2, 3, 4, 6 und 7 angegebenen Mängel auf eine andere Weise offenbar wurde‘ (`besteht`); sonst sagt Abs 1 nichts. Abs 2 Satz 1: wegen Z 3 nicht, wenn die nicht Geladenen erschienen sind oder einen Vertreter entsendet haben (`ausgeschlossen`). Abs 2 Satz 2: auf den Mangel des Vadiums (Z 5) und das Fehlen des Vertretungsnachweises (Z 7 zweiter Fall) ist trotz Widerspruchs nicht Rücksicht zu nehmen, wenn sie vor der Entscheidung beseitigt wurden (`ausgeschlossen`); den Vertretungsnachweis nur nach der Lesart `Lesart186.fruehereUrkunden`. Nach der **Rechtsprechung** zudem: Z 3 nur, wenn durch die Erteilung die Rechte des nicht Verständigten beeinträchtigt werden könnten (OGH RS0003177, RS0122251; Wertung als notwendige Bedingung); und die nachträglich erworbene Fähigkeit zum Erwerb (Z 7 erster Fall) wird wie die Fälle des Abs 2 behandelt (OGH RS0003281, RS0003288: `ausgeschlossen`). Ein anderer Grund: Abs 1 sagt nichts.
    * @key p186/abs1
    * @key p186/abs2/satz1
    * @key p186/abs2/satz2 -/
def versagungNach186 (l : Lesart186) (s : Sicht5b) (m : Mangel186) : Ausgang :=
  let heilung : Bool := match m.grund with
    | .z3 => m.erschienen
    | .z5 true => m.beseitigt
    | .z7 true => l = .fruehereUrkunden && m.beseitigt
    | .z7 false => s = .rechtsprechung && m.beseitigt
    | _ => false
  let abs1 : Ausgang :=
    if m.grund = .anderer then .nichtGeregelt
    else if m.widerspruch then folgeWenn m.begruendet
    else match m.grund with
      | .z2 | .z3 | .z4 | .z6 | .z7 _ => if m.offenbar then .besteht else .nichtGeregelt
      | _ => .nichtGeregelt
  if heilung then .ausgeschlossen
  else if s = .rechtsprechung && m.grund = .z3 then
    match notwendigeBedingung m.beeintraechtigt with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => if abs1 = .nichtGeregelt then .nichtGeregelt else .offen
    | _ => abs1
  else abs1

/-- **§ 186 Abs 1 und 2 (beide Lesarten und Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p186/abs1 -/
def versagung186 (m : Mangel186) : Ausgang :=
  beide5b (beide5b (versagungNach186 .fruehereUrkunden .wortlaut m) (versagungNach186 .fruehereUrkunden .rechtsprechung m))
    (beide5b (versagungNach186 .insLeere .wortlaut m) (versagungNach186 .insLeere .rechtsprechung m))

/-- **§ 186 Abs 3 Satz 1:** Ist die Versagung des Zuschlags (Tatsache) im öffentlichen Buch anzumerken? Pflicht (`besteht`); beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Ohne Versagung sagt Satz 1 nichts.
    * @key p186/abs3/satz1 -/
def anmerkung186 (g : Gegenstand97) (versagt : Bool) : Ausgang :=
  if versagt then liegenschaft238 g .besteht else .nichtGeregelt

/-- **§ 186 Abs 3 Satz 2:** Wird der Versagungsbeschluss in höherer Instanz aufgehoben (Tatsache), werden die Rechtswirkungen der Anmerkung der Erteilung des Zuschlags ‚auf den Zeitpunkt der Anmerkung der Zuschlagsversagung zurückbezogen‘. Geht die so wirkende Zuschlagsanmerkung einer Eintragung (Zeitpunkt des Einlangens wie `GBG.Rangordnung`) vor? Versagung früher angemerkt: `besteht`; im selben Zeitpunkt: `offen`; später: Satz 2 sagt nichts. Ohne Aufhebung sagt Satz 2 nichts.
    * @key p186/abs3/satz2 -/
def rueckbeziehung186 (aufgehoben : Bool) (anmerkungVersagung eintragung : Nat) : Ausgang :=
  if !aufgehoben then .nichtGeregelt
  else if GBG.Rangordnung.geht_vor anmerkungVersagung eintragung then .besteht
  else if GBG.Rangordnung.gleicherRang anmerkungVersagung eintragung then .offen
  else .nichtGeregelt

/-! ## Rekurs gegen Erteilung und Versagung (§ 187) -/

/-- Der Rekurswerber gegen den Zuschlag (§ 187 Abs 1 und 2; Tatsachen). -/
structure Rekurrent187 where
  /-- Im Versteigerungstermin anwesend. -/
  anwesend : Bool
  /-- Wegen Erhebung des Widerspruchs zu befragen (`befragung182`). -/
  zuBefragen : Bool
  /-- Die Gründe, aus denen er im Termin erfolglos Widerspruch erhoben hat. -/
  widersprochen : List Grund184
  /-- Nach § 171 Satz 1 von der Versteigerung zu verständigen. -/
  zuVerstaendigen171 : Bool
  /-- Selbst nicht verständigt worden. -/
  nichtVerstaendigt : Bool
  /-- Vom Gericht als Ersteher bezeichnet. -/
  ersteher : Bool
  deriving DecidableEq, Repr

/-- Worauf der Rekurs gegen die Erteilung des Zuschlags gestützt wird (§ 187 Abs 1 und 2). -/
inductive Rekursgrund187 where
  /-- Ein Umstand nach § 184. -/
  | mangel (g : Grund184)
  /-- Der Zuschlag stimmt mit dem Protokoll oder den zu berücksichtigenden Akten nicht überein. -/
  | aktenwidrig
  /-- Das Meistbot bezieht sich auf ein anderes Grundstück. -/
  | anderesGrundstueck
  /-- Dem Ersteher war der Zuschlag nicht oder nicht unter diesen Bedingungen zu erteilen (Abs 2). -/
  | nichtZuErteilen
  /-- Ein anderer Umstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 187 Abs 1 Satz 4 (Fristende):** ‚innerhalb einer Frist von 14 Tagen nach dem Versteigerungstermin‘: der Tag des Termins zählt nicht; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Saeumnis55a.fristEnde56`).
    * @key p187/abs1/satz4 -/
def fristEnde187 (k : Fristkalender) (termin : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k termin 14

/-- **§ 187 Abs 1 und 2 (je Sicht):** Kann der Rekurrent den Zuschlagsbeschluss mit dem Rekurs aus dem Grund anfechten (Befugnis, nicht die Frist des § 65)?
Abs 2: der als Ersteher Bezeichnete, wenn ihm der Zuschlag nicht oder nicht so zu erteilen war: `besteht`.
Satz 4: ein nach § 171 Satz 1 zu Verständigender, der nicht anwesend war, kann den Mangel der Z 3 binnen 14 Tagen nach dem Termin (`fristEnde187`, am Tag der Einbringung) geltend machen: bis zum Fristende `besteht`, danach `ausgeschlossen` (die Frist gilt ‚absolut‘, OGH RS0003220). Nach der **Rechtsprechung** nur, wer selbst nicht verständigt wurde (OGH RS0003174: sonst `ausgeschlossen`).
Satz 1: sonst ‚nur‘, wer anwesend und zu befragen war (sonst `ausgeschlossen`). Satz 3: einen Mangel nach § 184 ‚nur‘, wenn er deswegen erfolglos widersprochen hat (sonst `ausgeschlossen`). Satz 2: aus einem Mangel nach § 184, der Aktenwidrigkeit und dem anderen Grundstück `besteht`; einen anderen Grund nennt der **Wortlaut** nicht (‚nicht geregelt‘), nach der **Rechtsprechung** kann der Rekurs ‚nur in folgenden drei Fällen erhoben werden‘ (OGH RS0003206, RS0003269: `ausgeschlossen`).
    * @key p187/abs1/satz1
    * @key p187/abs1/satz2
    * @key p187/abs1/satz3
    * @key p187/abs1/satz4
    * @key p187/abs2 -/
def rekursNach187 (s : Sicht5b) (k : Fristkalender) (termin einbringung : KalenderTag) (r : Rekurrent187) : Rekursgrund187 → Ausgang
  | .nichtZuErteilen =>
    if r.ersteher then .besteht
    else if !(r.anwesend && r.zuBefragen) then .ausgeschlossen
    else if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | .mangel .z3 =>
    if !r.anwesend && r.zuVerstaendigen171 then
      if s = .rechtsprechung && !r.nichtVerstaendigt then .ausgeschlossen
      else match (fristEnde187 k termin).rechtzeitig einbringung.val.toTag with
        | .ja => .besteht
        | .offen => .offen
        | .nein => .ausgeschlossen
    else if !(r.anwesend && r.zuBefragen) then .ausgeschlossen
    else if r.widersprochen.contains .z3 then .besteht else .ausgeschlossen
  | .mangel g =>
    if !(r.anwesend && r.zuBefragen) then .ausgeschlossen
    else if g = .anderer then (if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt)
    else if r.widersprochen.contains g then .besteht else .ausgeschlossen
  | .aktenwidrig | .anderesGrundstueck =>
    if r.anwesend && r.zuBefragen then .besteht else .ausgeschlossen
  | .anderer =>
    if !(r.anwesend && r.zuBefragen) then .ausgeschlossen
    else if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 187 Abs 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p187/abs1/satz1 -/
def rekurs187 (k : Fristkalender) (termin einbringung : KalenderTag) (r : Rekurrent187) (g : Rekursgrund187) : Ausgang :=
  beide5b (rekursNach187 .wortlaut k termin einbringung r g) (rekursNach187 .rechtsprechung k termin einbringung r g)

/-- **§ 187 Abs 1 mit § 65 und § 521 ZPO (Rechtsprechung):** Ist der Rekurs des anwesenden Rekurrenten am Tag der Einbringung rechtzeitig? Die Frist richtet sich nach § 521 Abs 1 ZPO (14 Tage ab der Zustellung, OGH RS0113511, RS0113510), gerechnet über `Rekurs65.rekursRechtzeitig65` ohne Antrag auf Beigebung eines Rechtsanwalts; die Frist des Satz 4 gilt nur für den Abwesenden (`rekursNach187`).
    * @key p187/abs1/satz1 -/
def rechtzeitig187 (k : Fristkalender) (zustellung einbringung : KalenderTag) : Ausgang :=
  Rekurs65.rekursRechtzeitig65 .rechtsprechung k .anderer zustellung einbringung .keiner

/-- Worauf der Rekurs gegen die Versagung des Zuschlags gestützt wird (§ 187 Abs 3). -/
inductive Versagungsgrund187 where
  /-- Die Versagung stimmt mit dem Protokoll oder den zu berücksichtigenden Akten nicht überein. -/
  | aktenwidrig
  /-- Keiner der gesetzlichen Versagungsgründe liegt vor. -/
  | keinGrund
  /-- Ein anderer Umstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 187 Abs 3:** Kann der Rekurs gegen die Versagung des Zuschlags darauf gestützt werden? ‚nur‘ Aktenwidrigkeit oder kein gesetzlicher Versagungsgrund: `besteht`, ein anderer Grund `ausgeschlossen`. Satz 2: Wer im Termin gegen die Erteilung Widerspruch erhoben hat (Tatsache), ist ‚nicht berechtigt‘: `ausgeschlossen`. `besteht` heißt nur, dass der Rekursgrund trägt; wer zum Rekurs berechtigt ist, regelt Satz 1 nicht, ohne Widerspruch ist die Befugnis zum Rekurs damit nicht festgestellt.
    * @key p187/abs3/satz1
    * @key p187/abs3/satz2 -/
def versagungsrekurs187 (widersprochen : Bool) : Versagungsgrund187 → Ausgang
  | .anderer => .ausgeschlossen
  | _ => if widersprochen then .ausgeschlossen else .besteht

/-- **§ 187 Abs 4:** Ist der Empfänger von der Erledigung des Rekurses in Kenntnis zu setzen? Meistbietender, betreibender Gläubiger und Verpflichteter, ‚wenngleich sie nicht Beschwerdeführer sind‘: `besteht`; andere nennt Abs 4 nicht.
    * @key p187/abs4 -/
def kenntnis187 : Empfaenger183 → Ausgang
  | .meistbietender | .betreibenderGlaeubiger | .verpflichteter => .besteht
  | _ => .nichtGeregelt

/-- **§ 187 Abs 5:** Hat das Gericht erster Instanz die nach der Rekursentscheidung erforderlichen weiteren Verfügungen von Amts wegen zu treffen? Ist eine Verfügung erforderlich (Wertung): Pflicht (`besteht`), ohne Antrag.
    * @key p187/abs5 -/
def verfuegung187 (erforderlich : Wertung) : Ausgang :=
  folgeWenn erforderlich

/-! ## Aufhebung des Zuschlags (§ 187a) -/

/-- Die Voraussetzungen der Aufhebung nach § 187a Abs 1 bis 3 (Wertungen, über die Bescheinigung; keine Voreinstellungen). -/
structure Aufhebung187a where
  /-- Abs 1 Z 1: bedurfte im Exekutionsverfahren einer gesetzlichen Vertretung, war nicht vertreten, keine nachträgliche Genehmigung. -/
  z1 : Wertung
  /-- Abs 1 Z 2: die Liegenschaft dient der Befriedigung ihres dringenden Wohnbedürfnisses. -/
  z2 : Wertung
  /-- Abs 1 Z 3: sie hat die hereinzubringende Forderung erfüllt. -/
  z3 : Wertung
  /-- Abs 2: Nichtigkeit des Exekutionstitels nach Abs 1 Z 1 gerichtlich geltend gemacht (Tatsache). -/
  nichtigkeitGeltend : Bool
  /-- Abs 2 Z 1: bedurfte im Titelverfahren einer gesetzlichen Vertretung und war nicht vertreten. -/
  titelZ1 : Wertung
  /-- Abs 2 Z 2: die zugrunde liegende Forderung besteht nicht. -/
  titelZ2 : Wertung
  /-- Abs 3: der Vertretungsmangel hätte bereits im Verfahren geltend gemacht werden können oder wurde erfolglos geltend gemacht. -/
  schonGeltend : Wertung
  deriving DecidableEq, Repr

/-- **§ 187a Abs 4 Satz 1 und 2 (Fristende):** ‚binnen vier Wochen ab dem Tag, an dem der Beschluss über die Erteilung des Zuschlags der verpflichteten Partei wirksam zugestellt wurde‘, ‚jedenfalls nicht vor Rechtskraft des Zuschlags‘: Beginn am späteren der beiden Tage, vier Wochen als 28 Tage, der Tag des Beginns zählt nicht (`Saeumnis55a.fristEnde56`).
    * @key p187a/abs4/satz1
    * @key p187a/abs4/satz2 -/
def wochenEnde187a (k : Fristkalender) (zustellung rechtskraft : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k (if zustellung.val.toTag < rechtskraft.val.toTag then rechtskraft else zustellung) 28

/-- **§ 187a Abs 4 Satz 3 (Fristende):** ‚längstens binnen drei Monaten nach dem Versteigerungstermin‘ (`Datum.plusMonate`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (`Fristart78.ende78`, Verfahrensfrist).
    * @key p187a/abs4/satz3 -/
def monateEnde187a (k : Fristkalender) (termin : KalenderTag) : Ende :=
  Fristart78.ende78 .verfahren k (Datum.plusMonate termin.val 3).toTag

/-- **§ 187a Abs 4 Satz 1 bis 3:** Ist der Aufhebungsantrag am Tag der Einbringung rechtzeitig? Beide Fristen (`wochenEnde187a`, `monateEnde187a`) müssen gewahrt sein (Kleene-‚und‘). Eine Zustellung oder eine Rechtskraft vor dem Termin ist unmöglich: `none`.
    * @key p187a/abs4/satz1
    * @key p187a/abs4/satz3 -/
def frist187a (k : Fristkalender) (termin zustellung rechtskraft einbringung : KalenderTag) : Option Wertung :=
  if zustellung.val.toTag < termin.val.toTag || rechtskraft.val.toTag < termin.val.toTag then none
  else some (Wertung.und ((wochenEnde187a k zustellung rechtskraft).rechtzeitig einbringung.val.toTag)
    ((monateEnde187a k termin).rechtzeitig einbringung.val.toTag))

/-- **§ 187a Abs 1 bis 4:** Ist der Zuschlag aufzuheben (und bis zur Entscheidung das Exekutionsverfahren aufzuschieben)? ‚Auf Antrag der verpflichteten Partei‘ (Tatsache), rechtzeitig nach Abs 4 (Wertung aus `frist187a`). Abs 1: Z 1, Z 2 und Z 3 (Kleene-‚und‘). Abs 2: ‚auch dann‘ bei Z 1 und Z 2 mit geltend gemachter Nichtigkeit und den Bescheinigungen nach Abs 2 Z 1 und 2. Abs 1 oder Abs 2 (Kleene-‚oder‘): Pflicht (`besteht`). Abs 3: ‚nicht aufzuheben‘, wenn der Vertretungsmangel schon im Verfahren geltend gemacht werden konnte oder erfolglos geltend gemacht wurde (`ausgeschlossen`, vorrangig). Verspätet: `ausgeschlossen`. ‚Zuschlag einer Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Ohne Antrag sagt § 187a nichts.
    * @key p187a/abs1/satz1
    * @key p187a/abs1/z1
    * @key p187a/abs1/z2
    * @key p187a/abs1/z3
    * @key p187a/abs2/satz1
    * @key p187a/abs2/z1
    * @key p187a/abs2/z2
    * @key p187a/abs3 -/
def aufhebung187a (g : Gegenstand97) (antrag : Bool) (rechtzeitig : Wertung) (a : Aufhebung187a) : Ausgang :=
  if !antrag then .nichtGeregelt
  else
    let abs1 := Wertung.und a.z1 (Wertung.und a.z2 a.z3)
    let abs2 := Wertung.und a.z1 (Wertung.und a.z2
      (Wertung.und (Wertung.ofBool a.nichtigkeitGeltend) (Wertung.und a.titelZ1 a.titelZ2)))
    let grund := Wertung.oder abs1 abs2
    let x : Ausgang :=
      match ausschlussWenn a.schonGeltend, notwendigeBedingung rechtzeitig with
      | .ausgeschlossen, _ => .ausgeschlossen
      | _, .ausgeschlossen => .ausgeschlossen
      | .offen, _ => if grund = .nein then .nichtGeregelt else .offen
      | _, .offen => if grund = .nein then .nichtGeregelt else .offen
      | _, _ => folgeWenn grund
    liegenschaft238 g x

/-- Wer vor der Entscheidung über die Aufhebung einzuvernehmen ist (§ 187a Abs 4 Satz 4). -/
inductive Person187a where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Ersteher. -/
  | ersteher
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 187a Abs 4 Satz 4:** Ist die Person vor der Entscheidung einzuvernehmen (‚§ 55 Abs. 1‘)? Betreibender Gläubiger und Ersteher: Pflicht (`besteht`); andere nennt Satz 4 nicht.
    * @key p187a/abs4/satz4 -/
def einvernahme187a : Person187a → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 187a Abs 5:** Findet eine Rückabwicklung statt? ‚Vor Eintritt der Rechtskraft des Beschlusses über die Aufhebung des Zuschlags findet keine Rückabwicklung statt‘: vor der Rechtskraft (Tatsache) `ausgeschlossen`; danach sagt Abs 5 nichts.
    * @key p187a/abs5 -/
def rueckabwicklung187a (rechtskraeftig : Bool) : Ausgang :=
  if rechtskraeftig then .nichtGeregelt else .ausgeschlossen

/-! ## Sätze -/

/-- **Spannung (OGH RS0113510):** Wer mitgeboten hat, Abgabenorgane und anwesende zu Verständigende sind zu befragen; der nicht zugelassene Bietinteressent nach dem Wortlaut nicht, nach der Rechtsprechung schon (beide zusammen `offen`); abwesende zu Verständigende und andere: Satz 1 sagt nichts. -/
theorem befragung182_beispiele :
    befragung182 (.bieter true) = .besteht ∧ befragung182 .abgabenorgan = .besteht ∧
    befragung182 (.zuVerstaendigen true) = .besteht ∧ befragung182 (.zuVerstaendigen false) = .nichtGeregelt ∧
    befragungNach182 .wortlaut (.bieter false) = .nichtGeregelt ∧ befragungNach182 .rechtsprechung (.bieter false) = .besteht ∧
    befragung182 (.bieter false) = .offen ∧ befragung182 .sonstiger = .nichtGeregelt := by decide

/-- **§ 182:** Widerspruch im Termin, eigenes Recht berührt: ‚nicht geregelt‘ (Bedacht nach § 186); nicht berührt: kein Bedacht, offen `offen`. Nach dem Termin oder nach Schluss des Protokolls: kein Bedacht; Vorbehalt und unbestimmte Erklärung nie. -/
theorem bedacht182_beispiele :
    bedacht182 true false (.widerspruch .ja) = .nichtGeregelt ∧
    bedacht182 true false (.widerspruch .nein) = .ausgeschlossen ∧
    bedacht182 true false (.widerspruch .offen) = .offen ∧
    bedacht182 false false (.widerspruch .ja) = .ausgeschlossen ∧
    bedacht182 true true (.widerspruch .ja) = .ausgeschlossen ∧
    bedacht182 true false .entkraeftung = .nichtGeregelt ∧ bedacht182 false false .entkraeftung = .ausgeschlossen ∧
    bedacht182 true false .vorbehalt = .ausgeschlossen ∧ bedacht182 true false .unbestimmt = .ausgeschlossen ∧
    bedacht182 true false .sonstige = .nichtGeregelt ∧ bedacht182 true true .sonstige = .ausgeschlossen := by decide

/-- **§ 182 Abs 1 Satz 2 (‚nur …, wenn … im Versteigerungstermin‘, für alle Erklärungen):** Was nicht im Termin vorgebracht wird, ist nie zu berücksichtigen. -/
theorem bedacht182_nur_im_termin (n : Bool) (e : Erklaerung182) (h : e ≠ .sonstige) : bedacht182 false n e = .ausgeschlossen := by
  cases e <;> simp_all [bedacht182]

/-- **§ 184 Abs 1 Z 1, Grenze:** Edikt aufgenommen am 8. 11. 2026. Termin am 8. 11. oder am 7. 12.: weniger als ein Monat; am 8. 12.: `offen`; am 9. 12.: ein Monat; am 7. 11. (vor der Aufnahme): `none`. Ein anderer Grund als Z 1 bis 7 trägt keinen Widerspruch. -/
theorem z1Mangel184_grenze :
    z1Mangel184 (kt 2026 11 8) (kt 2026 12 7) = some .ja ∧
    z1Mangel184 (kt 2026 11 8) (kt 2026 12 8) = some .offen ∧
    z1Mangel184 (kt 2026 11 8) (kt 2026 12 9) = some .nein ∧
    z1Mangel184 (kt 2026 11 8) (kt 2026 11 8) = some .ja ∧
    z1Mangel184 (kt 2026 11 8) (kt 2026 11 7) = none ∧
    grund184 .anderer = .ausgeschlossen ∧ grund184 (.z7 true) = .besteht := by decide +kernel

/-- **§ 183 Abs 1:** Ohne Widerspruch, Anbot zulässig: zu erteilen; mit Widerspruch: Satz 1 sagt nichts. Zustellung an Verpflichteten und Meistbietenden; der Grundeigentümer nur beim Superädifikat. Termin am Montag, 30. 11. 2026: die acht Tage enden am Feiertag 8. 12., offen bis 9. 12.; am Tag des Termins rechtzeitig. -/
theorem erteilung183_beispiele :
    erteilung183 false .ja = .besteht ∧ erteilung183 false .offen = .offen ∧ erteilung183 true .ja = .nichtGeregelt ∧
    zustellung183 .liegenschaft .verpflichteter = .besteht ∧
    zustellung183 .superaedifikat .grundeigentuemer = .besteht ∧ zustellung183 .liegenschaft .grundeigentuemer = .nichtGeregelt ∧
    zustellung183 .liegenschaft .sonstiger = .nichtGeregelt ∧
    achtTage183 kalender2026 (kt 2026 11 30) (kt 2026 11 30) = some .ja ∧
    achtTage183 kalender2026 (kt 2026 11 30) (kt 2026 12 8) = some .ja ∧
    achtTage183 kalender2026 (kt 2026 11 30) (kt 2026 12 9) = some .offen ∧
    achtTage183 kalender2026 (kt 2026 11 30) (kt 2026 12 10) = some .nein ∧
    achtTage183 kalender2026 (kt 2026 11 30) (kt 2026 11 29) = none := by decide +kernel

/-- **§ 183 Abs 1 Satz 4 mit § 190 Abs 2 (für alle Eingaben):** Der nach den Grundverkehrsgesetzen unter Vorbehalt erteilte Zuschlag (`art183`) erlaubt die einstweilige Verwaltung wie der erteilte (`Verwaltung188.antragNach190`). -/
theorem art183_wie_190 (s : Sicht5b) (g : Gegenstand97) (u : Bool) (a : Verwaltung188.Antragsteller190) (gv : Bool) :
    Verwaltung188.antragNach190 s g (art183 gv) u a = Verwaltung188.antragNach190 s g .erteilt u a := by
  cases gv
  · rfl
  · exact Verwaltung188.antrag190_vorbehalten_wie_erteilt s g u a

/-- **§ 183 Abs 1 Satz 4 bis Abs 4:** Unter Vorbehalt bei Voraussetzung wirksam zu erklären, ohne Vorbehalt nichts. Bezugnahme beim Zubehör, nicht beim Ersteher. Nach der Erteilung: Bekanntmachung, Anmerkung (beim Anteil `offen`), Überbot nur, wenn zulässig. Zeitung auf Antrag eines zu Verständigenden. -/
theorem zuschlag183_beispiele :
    art183 true = .vorbehalten ∧ art183 false = .erteilt ∧
    wirksamerklaerung183 .vorbehalten .ja = .besteht ∧ wirksamerklaerung183 .vorbehalten .offen = .offen ∧
    wirksamerklaerung183 .erteilt .ja = .nichtGeregelt ∧
    bezeichnung183 .ersteher = .besteht ∧ bezugnahme183 .zubehoer = .besteht ∧ bezugnahme183 .bedingungen = .besteht ∧ bezugnahme183 .ersteher = .nichtGeregelt ∧
    schritt183 .liegenschaft true 0 0 .anmerkung = .besteht ∧ schritt183 (.anteil false) true 0 0 .anmerkung = .offen ∧
    schritt183 .liegenschaft true 30000000 40000000 .ueberbot = .nichtGeregelt ∧ schritt183 .liegenschaft true 29999999 40000000 .ueberbot = .besteht ∧
    schritt183 .liegenschaft false 29999999 40000000 .bekanntmachung = .nichtGeregelt ∧ schritt183 .liegenschaft false 29999999 40000000 .ueberbot = .nichtGeregelt ∧
    schritt183 .liegenschaft true 0 0 .meistbot = .besteht ∧ schritt183 .liegenschaft false 0 0 .meistbot = .nichtGeregelt ∧
    zeitung183 true = .besteht ∧ zeitung183 false = .nichtGeregelt := by decide

/-- **§ 183 Abs 3 Satz 4 (Umfang des Verweises, für alle gemeinsamen Eingaben):** Nach der Erteilung rechnet die Bekanntmachung des Zuschlags jede Angabe wie § 168 für das Edikt und jede Beilage wie § 170 Abs 3; ohne Erteilung sagt Satz 4 nichts. -/
theorem verweis183_wie_168_170 (g : Gegenstand97) (a : Edikt167.Anlass168) (geb : Bool) (w : Wertung) (i : Edikt167.Inhalt168)
    (b : Edikt167.Beilage170) :
    verweis183 g a geb w true (.inhalt i) = Edikt167.pflicht168 g a i ∧
    verweis183 g a geb w true (.beilage b) = Edikt167.beilage170 geb w b ∧
    verweis183 g a geb w false (.inhalt i) = .nichtGeregelt ∧ verweis183 g a geb w false (.beilage b) = .nichtGeregelt := by
  simp [verweis183]

/-- **§ 183 Abs 3 Satz 4:** Zuschlag einer Liegenschaft ohne Zubehör: Zeit und Ort (Z 6) anzugeben, Zubehör (Z 2) nicht geregelt; beim Anteil die Bezeichnung (Z 1) `offen` (§ 238). Kurzfassung immer, Gutachten bei außergewöhnlichem Umfang nicht; vor der Erteilung nichts. -/
theorem verweis183_beispiele :
    verweis183 .liegenschaft Edikt167.musterAnlass168 false .nein true (.inhalt .z6) = .besteht ∧
    verweis183 .liegenschaft { Edikt167.musterAnlass168 with zubehoer := false } false .nein true (.inhalt .z2) = .nichtGeregelt ∧
    verweis183 (.anteil false) Edikt167.musterAnlass168 false .nein true (.inhalt .z1) = .offen ∧
    verweis183 .liegenschaft Edikt167.musterAnlass168 false .nein true (.beilage .kurzfassung) = .besteht ∧
    verweis183 .liegenschaft Edikt167.musterAnlass168 false .ja true (.beilage .gutachten) = .nichtGeregelt ∧
    verweis183 .liegenschaft Edikt167.musterAnlass168 true .nein true (.beilage .grundriss) = .besteht ∧
    verweis183 .liegenschaft Edikt167.musterAnlass168 false .nein false (.inhalt .z6) = .nichtGeregelt := by decide

/-- **Spannung (OGH RS0112770):** Über den Widerspruch nach dem Wortlaut mittels Beschlusses zu entscheiden, nach der Rechtsprechung bedarf es keines besonderen Beschlusses (beide zusammen `offen`); ohne Widerspruch sagen beide nichts. -/
theorem beschluss185_wortlaut_und_rechtsprechung :
    beschlussNach185 .wortlaut true = .besteht ∧ beschlussNach185 .rechtsprechung true = .nichtGeregelt ∧
    beschluss185 true = .offen ∧ beschluss185 false = .nichtGeregelt := by decide

/-- **§ 185 Abs 2 Satz 1 (für alle Eingaben):** Wiederaufnahme und neuer Termin bestehen nie zugleich. -/
theorem fortgang185_nie_beide (v : Bool) (w : Wertung) :
    ¬ (fortgang185 v w .wiederaufnahme = .besteht ∧ fortgang185 v w .neuerTermin = .besteht) := by
  cases v <;> cases w <;> simp [fortgang185, folgeWenn, Wertung.nicht]

/-- **§ 185 Abs 2 und 3:** Nach Versagung anzuhören; sogleich möglich: Wiederaufnahme; Gebote 90 000 und 100 000 Euro: an 100 000 Euro gebunden, an das entkräftete Gebot nicht; stehen die Gründe entgegen: nicht gebunden (Satz 2 sagt nichts); fallende Gebote `none`. Zustellung des späteren Beschlusses an die Rekursberechtigten, nicht an andere. -/
theorem fortgang185_beispiele :
    fortgang185 true .ja .anhoerung = .besteht ∧ fortgang185 true .ja .wiederaufnahme = .besteht ∧
    fortgang185 true .nein .neuerTermin = .besteht ∧ fortgang185 false .ja .wiederaufnahme = .nichtGeregelt ∧
    bindung185 true .nein [9000000, 10000000] 10000000 = some .besteht ∧
    bindung185 true .nein [9000000, 10000000] 9000000 = some .nichtGeregelt ∧
    bindung185 true .ja [9000000, 10000000] 10000000 = some .nichtGeregelt ∧
    bindung185 false .nein [9000000, 10000000] 10000000 = some .nichtGeregelt ∧
    bindung185 true .nein [10000000, 9000000] 9000000 = none ∧
    zustellung185 true .rekursberechtigt = .besteht ∧ zustellung185 false .meistbietender = .nichtGeregelt ∧
    zustellung185 true .sonstiger = .nichtGeregelt := by decide

/-- Mangel im Beispiel: Grund, im Termin widersprochen, Widerspruch begründet, nicht anders offenbar, niemand erschienen, nicht beseitigt, Rechte beeinträchtigt. -/
def mangel186 (g : Grund184) : Mangel186 :=
  { grund := g, widerspruch := true, begruendet := .ja, offenbar := false, erschienen := false, beseitigt := false, beeintraechtigt := .ja }

/-- **§ 186 Abs 1 und 2:** Begründeter Widerspruch: zu versagen; offen `offen`. Ohne Widerspruch offenbar: Z 2 zu versagen, Z 1 und Z 5 nicht nach Abs 1. Z 3, die nicht Geladenen erschienen: nicht zu versagen. Vadium vor der Entscheidung ergänzt: nicht zu versagen (nach beiden Lesarten). Vertretungsnachweis nachgebracht: nach der Lesart der früheren Urkunden nicht zu versagen, wenn der Verweis ins Leere geht, zu versagen (zusammen `offen`). Ein anderer Grund: nichts. -/
theorem versagung186_beispiele :
    versagung186 (mangel186 .z4) = .besteht ∧
    versagung186 { mangel186 .z4 with begruendet := .offen } = .offen ∧
    versagung186 { mangel186 .z2 with widerspruch := false, offenbar := true } = .besteht ∧
    versagung186 { mangel186 .z1 with widerspruch := false, offenbar := true } = .nichtGeregelt ∧
    versagung186 { mangel186 (.z5 false) with widerspruch := false, offenbar := true } = .nichtGeregelt ∧
    versagung186 { mangel186 .z3 with erschienen := true } = .ausgeschlossen ∧
    versagung186 { mangel186 (.z5 true) with beseitigt := true } = .ausgeschlossen ∧
    versagung186 { mangel186 (.z7 true) with beseitigt := true } = .offen ∧
    versagungNach186 .fruehereUrkunden .wortlaut { mangel186 (.z7 true) with beseitigt := true } = .ausgeschlossen ∧
    versagungNach186 .insLeere .wortlaut { mangel186 (.z7 true) with beseitigt := true } = .besteht ∧
    versagungNach186 .insLeere .wortlaut { mangel186 (.z5 true) with beseitigt := true } = .ausgeschlossen ∧
    versagung186 (mangel186 .anderer) = .nichtGeregelt := by decide

/-- **Spannungen (OGH RS0003177, RS0122251, RS0003281, RS0003288):** Z 3, nicht Verständigter in seinen Rechten nicht beeinträchtigt: nach dem Wortlaut zu versagen, nach der Rechtsprechung ausgeschlossen (beide `offen`); beeinträchtigt: nach beiden zu versagen; Beeinträchtigung offen: nach der Rechtsprechung `offen`, ohne Widerspruch und ohne Offenbarwerden ‚nicht geregelt‘. Fähigkeit zum Erwerb vor der Entscheidung erworben (Z 7 erster Fall): nach dem Wortlaut zu versagen, nach der Rechtsprechung nicht. -/
theorem versagung186_wortlaut_und_rechtsprechung :
    versagungNach186 .fruehereUrkunden .wortlaut { mangel186 .z3 with beeintraechtigt := .nein } = .besteht ∧
    versagungNach186 .fruehereUrkunden .rechtsprechung { mangel186 .z3 with beeintraechtigt := .nein } = .ausgeschlossen ∧
    versagung186 { mangel186 .z3 with beeintraechtigt := .nein } = .offen ∧
    versagung186 { mangel186 .z3 with beeintraechtigt := .offen } = .offen ∧
    versagung186 (mangel186 .z3) = .besteht ∧
    versagungNach186 .fruehereUrkunden .rechtsprechung { mangel186 .z3 with beeintraechtigt := .offen } = .offen ∧
    versagungNach186 .fruehereUrkunden .rechtsprechung { mangel186 .z3 with widerspruch := false, beeintraechtigt := .offen } = .nichtGeregelt ∧
    versagungNach186 .fruehereUrkunden .wortlaut { mangel186 (.z7 false) with beseitigt := true } = .besteht ∧
    versagungNach186 .fruehereUrkunden .rechtsprechung { mangel186 (.z7 false) with beseitigt := true } = .ausgeschlossen := by decide

/-- **§ 186 Abs 2 Satz 2 (für alle Mängel und Sichten):** Ein vor der Entscheidung beseitigter Mangel des Vadiums führt nie zur Versagung, gleich ob widersprochen wurde und ob der Widerspruch begründet ist. -/
theorem versagung186_vadium_beseitigt (l : Lesart186) (s : Sicht5b) (m : Mangel186) (hg : m.grund = .z5 true) (hb : m.beseitigt = true) :
    versagungNach186 l s m = .ausgeschlossen := by
  simp [versagungNach186, hg, hb]

/-- **§ 186 Abs 3:** Versagung anzumerken (beim Baurecht `offen`). Nach Aufhebung in höherer Instanz geht die Zuschlagsanmerkung einer später eingelangten Eintragung vor, bei gleichem Zeitpunkt `offen`, einer früheren nicht nach Satz 2. -/
theorem anmerkung186_beispiele :
    anmerkung186 .liegenschaft true = .besteht ∧ anmerkung186 .baurecht true = .offen ∧ anmerkung186 .liegenschaft false = .nichtGeregelt ∧
    rueckbeziehung186 true 100 120 = .besteht ∧ rueckbeziehung186 true 100 100 = .offen ∧
    rueckbeziehung186 true 100 90 = .nichtGeregelt ∧ rueckbeziehung186 false 100 120 = .nichtGeregelt := by decide

/-- Rekurrent im Beispiel: anwesend, zu befragen, hat wegen Z 4 erfolglos widersprochen, nicht nach § 171 zu verständigen, verständigt, nicht Ersteher. -/
def rekurrent187 : Rekurrent187 :=
  { anwesend := true, zuBefragen := true, widersprochen := [.z4], zuVerstaendigen171 := false, nichtVerstaendigt := false, ersteher := false }

/-- Abwesender, nach § 171 zu verständigender und nicht verständigter Rekurrent im Beispiel. -/
def abwesend187 : Rekurrent187 :=
  { anwesend := false, zuBefragen := false, widersprochen := [], zuVerstaendigen171 := true, nichtVerstaendigt := true, ersteher := false }

/-- **§ 187 Abs 1 und 2:** Wegen Z 4 widersprochen: Rekurs aus Z 4, nicht aus Z 6; Aktenwidrigkeit: ja; ein anderer Grund oder ein Umstand außerhalb des § 184: nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (`offen`); Z 1 ohne Widerspruch: ausgeschlossen. Nicht anwesend: nur Z 3. Termin am 24. 11. 2026: 14 Tage bis zum Feiertag 8. 12., verschoben auf den 9. 12., am 10. 12. ausgeschlossen. Der Ersteher kann rügen, dass ihm nicht zuzuschlagen war; ein anderer Anwesender nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nicht. -/
theorem rekurs187_beispiele :
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .z4) = .besteht ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .z6) = .ausgeschlossen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 .aktenwidrig = .besteht ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 .anderer = .offen ∧
    rekursNach187 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 .anderer = .nichtGeregelt ∧
    rekursNach187 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 .nichtZuErteilen = .nichtGeregelt ∧
    rekursNach187 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 .nichtZuErteilen = .ausgeschlossen ∧
    rekursNach187 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .anderer) = .nichtGeregelt ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .anderer) = .offen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .z1) = .ausgeschlossen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) abwesend187 .aktenwidrig = .ausgeschlossen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 8) abwesend187 (.mangel .z3) = .besteht ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 9) abwesend187 (.mangel .z3) = .besteht ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 10) abwesend187 (.mangel .z3) = .ausgeschlossen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) { abwesend187 with ersteher := true } .nichtZuErteilen = .besteht ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) rekurrent187 (.mangel .z3) = .ausgeschlossen := by
  decide +kernel

/-- **Spannung (OGH RS0003174):** Ein abwesender, nach § 171 zu verständigender Rekurrent, der selbst verständigt wurde, rügt die Nichtverständigung eines anderen: nach dem Wortlaut befugt, nach der Rechtsprechung nicht. -/
theorem rekurs187_wortlaut_und_rechtsprechung :
    rekursNach187 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) { abwesend187 with nichtVerstaendigt := false } (.mangel .z3) = .besteht ∧
    rekursNach187 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 1) { abwesend187 with nichtVerstaendigt := false } (.mangel .z3) = .ausgeschlossen ∧
    rekurs187 kalender2026 (kt 2026 11 24) (kt 2026 12 1) { abwesend187 with nichtVerstaendigt := false } (.mangel .z3) = .offen := by
  decide +kernel

/-- **§ 187 Abs 1 Satz 1 (‚nur‘, für alle Gründe und Sichten):** Wer weder anwesend und zu befragen noch abwesender zu Verständigender noch Ersteher ist, kann den Zuschlag nicht anfechten. -/
theorem rekurs187_nur (s : Sicht5b) (k : Fristkalender) (t e : KalenderTag) (r : Rekurrent187) (g : Rekursgrund187)
    (h1 : r.anwesend = false) (h2 : r.zuVerstaendigen171 = false) (h3 : r.ersteher = false) :
    rekursNach187 s k t e r g = .ausgeschlossen := by
  cases g with
  | mangel g => cases g <;> simp [rekursNach187, h1, h2]
  | _ => simp [rekursNach187, h1, h3]

/-- **§ 187 Abs 1 mit § 521 ZPO:** Zuschlagsbeschluss zugestellt am 24. 11. 2026: Rekurs am 7. 12. rechtzeitig, am 10. 12. nicht. -/
theorem rechtzeitig187_beispiele :
    rechtzeitig187 kalender2026 (kt 2026 11 24) (kt 2026 12 7) = .besteht ∧
    rechtzeitig187 kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen := by
  decide +kernel

/-- **§ 187 Abs 3 bis 5:** Gegen die Versagung nur Aktenwidrigkeit oder kein Versagungsgrund, nicht wer widersprochen hat. Verständigung des Meistbietenden, nicht anderer; weitere Verfügungen von Amts wegen. -/
theorem versagungsrekurs187_beispiele :
    versagungsrekurs187 false .keinGrund = .besteht ∧ versagungsrekurs187 false .anderer = .ausgeschlossen ∧
    versagungsrekurs187 true .aktenwidrig = .ausgeschlossen ∧
    kenntnis187 .meistbietender = .besteht ∧ kenntnis187 .betreibenderGlaeubiger = .besteht ∧ kenntnis187 .verpflichteter = .besteht ∧
    kenntnis187 .rekursberechtigt = .nichtGeregelt ∧ kenntnis187 .sonstiger = .nichtGeregelt ∧
    verfuegung187 .ja = .besteht ∧ verfuegung187 .nein = .nichtGeregelt := by decide

/-- **§ 187a Abs 4, Fristende auf einem Feiertag:** Termin am Dienstag, 8. 9. 2026; Zustellung am 15. 9., Rechtskraft am 1. 10.: vier Wochen ab 1. 10. bis 29. 10. Rechtskraft erst am 20. 11.: die vier Wochen liefen bis 18. 12., aber drei Monate nach dem Termin enden am Feiertag 8. 12., verschoben auf den 9. 12.: am 8. und 9. 12. rechtzeitig, am 10. 12. verspätet. Zustellung und Rechtskraft am Tag des Termins (rechnerisch): vier Wochen bis 6. 10. Zustellung vor dem Termin `none`. -/
theorem frist187a_feiertag :
    monateEnde187a kalender2026 (kt 2026 9 8) = .am (kt 2026 12 9).val.toTag ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 15) (kt 2026 10 1) (kt 2026 10 29) = some .ja ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 15) (kt 2026 10 1) (kt 2026 10 30) = some .nein ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 15) (kt 2026 11 20) (kt 2026 12 8) = some .ja ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 15) (kt 2026 11 20) (kt 2026 12 9) = some .ja ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 15) (kt 2026 11 20) (kt 2026 12 10) = some .nein ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 8) (kt 2026 9 8) (kt 2026 10 6) = some .ja ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 8) (kt 2026 9 8) (kt 2026 10 7) = some .nein ∧
    frist187a kalender2026 (kt 2026 9 8) (kt 2026 9 7) (kt 2026 10 1) (kt 2026 10 2) = none := by
  decide +kernel

/-- **§ 187 Abs 1 Satz 4 und § 187a Abs 4 (Fristende):** Termin am Mittwoch, 25. 11. 2026: vierzehn Tage enden am Mittwoch, 9. 12. Zustellung und Rechtskraft am 10. 11.: vier Wochen enden rechnerisch am Feiertag 8. 12. und rücken auf den 9. 12. -/
theorem fristen187_187a_grenze :
    fristEnde187 kalender2026 (kt 2026 11 25) = .am (kt 2026 12 9).val.toTag ∧
    wochenEnde187a kalender2026 (kt 2026 11 10) (kt 2026 11 10) = .am (kt 2026 12 9).val.toTag := by
  decide +kernel

/-- **§ 187 Abs 1 Satz 4 und § 187a Abs 4, Ende am Karfreitag:** Termin am 20. 3. 2026 (14 Tage), Zustellung und Rechtskraft am 6. 3. 2026 (vier Wochen) oder Termin am 3. 1. 2026 (drei Monate): rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem fristen187_187a_karfreitag :
    fristEnde187 kalender2026 (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag ∧
    wochenEnde187a kalender2026 (kt 2026 3 6) (kt 2026 3 6) = .am (kt 2026 4 7).val.toTag ∧
    monateEnde187a kalender2026 (kt 2026 1 3) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- Voraussetzungen im Beispiel: Vertretungsmangel und Wohnbedürfnis gegeben, Forderung erfüllt (Wertung), keine Nichtigkeitsklage, Vertretungsmangel nicht schon geltend zu machen. -/
def aufhebungBsp187a (z3 : Wertung) : Aufhebung187a :=
  { z1 := .ja, z2 := .ja, z3 := z3, nichtigkeitGeltend := false, titelZ1 := .nein, titelZ2 := .nein, schonGeltend := .nein }

/-- **§ 187a Abs 1 bis 3:** Alle Voraussetzungen, rechtzeitig: aufzuheben; Forderung nicht erfüllt: nichts; offen `offen`. Verspätet oder schon geltend zu machen: ausgeschlossen. Ohne Antrag nichts; beim Anteil `offen`. Titelmängel ohne geltend gemachte Nichtigkeit oder nur einer von beiden: nichts. Abs 3 oder Rechtzeitigkeit offen: `offen`, außer kein Grund liegt vor. Einvernahme des Erstehers; keine Rückabwicklung vor Rechtskraft. -/
theorem aufhebung187a_beispiele :
    aufhebung187a .liegenschaft true .ja (aufhebungBsp187a .ja) = .besteht ∧
    aufhebung187a .liegenschaft true .ja (aufhebungBsp187a .nein) = .nichtGeregelt ∧
    aufhebung187a .liegenschaft true .ja (aufhebungBsp187a .offen) = .offen ∧
    aufhebung187a .liegenschaft true .nein (aufhebungBsp187a .ja) = .ausgeschlossen ∧
    aufhebung187a .liegenschaft true .offen (aufhebungBsp187a .ja) = .offen ∧
    aufhebung187a .liegenschaft true .ja { aufhebungBsp187a .ja with schonGeltend := .ja } = .ausgeschlossen ∧
    aufhebung187a .liegenschaft false .ja (aufhebungBsp187a .ja) = .nichtGeregelt ∧
    aufhebung187a .liegenschaft true .ja { aufhebungBsp187a .nein with titelZ1 := .ja, titelZ2 := .ja } = .nichtGeregelt ∧
    aufhebung187a .liegenschaft true .ja { aufhebungBsp187a .nein with nichtigkeitGeltend := true, titelZ1 := .ja } = .nichtGeregelt ∧
    aufhebung187a .liegenschaft true .ja { aufhebungBsp187a .nein with schonGeltend := .offen } = .nichtGeregelt ∧
    aufhebung187a .liegenschaft true .ja { aufhebungBsp187a .offen with schonGeltend := .offen } = .offen ∧
    aufhebung187a .liegenschaft true .offen (aufhebungBsp187a .nein) = .nichtGeregelt ∧
    aufhebung187a (.anteil true) true .ja (aufhebungBsp187a .ja) = .offen ∧
    einvernahme187a .ersteher = .besteht ∧ einvernahme187a .betreibenderGlaeubiger = .besteht ∧ einvernahme187a .sonstiger = .nichtGeregelt ∧
    rueckabwicklung187a false = .ausgeschlossen ∧ rueckabwicklung187a true = .nichtGeregelt := by decide

/-- **§ 187a Abs 2 neben § 189 Abs 1:** Die Forderung ist nicht erfüllt, aber die Nichtigkeit des Titels ist geltend gemacht und die Forderung besteht nicht: der Zuschlag ist nach § 187a Abs 2 aufzuheben, obwohl § 189 Abs 1 die Anfechtung des rechtskräftigen Zuschlags wegen Aufhebung des Titels ausschließt (`Verwaltung188.anfechtung189`); § 187a geht als besondere Regel vor (die Frist beginnt nicht vor Rechtskraft). -/
theorem aufhebung187a_neben_189 :
    Verwaltung188.anfechtung189 true true = .ausgeschlossen ∧
    aufhebung187a .liegenschaft true .ja
      { aufhebungBsp187a .nein with nichtigkeitGeltend := true, titelZ1 := .ja, titelZ2 := .ja } = .besteht := by decide

/-- **§ 187a Abs 3 (für alle Eingaben):** Konnte der Vertretungsmangel schon im Verfahren geltend gemacht werden, ist der Zuschlag nie aufzuheben (bei der Liegenschaft). -/
theorem aufhebung187a_abs3 (r : Wertung) (a : Aufhebung187a) (h : a.schonGeltend = .ja) :
    aufhebung187a .liegenschaft true r a = .ausgeschlossen := by
  simp [aufhebung187a, h, ausschlussWenn, liegenschaft238, Zwangsverwaltung97.liegenschaft131]

end AustrianLawLean.EO.Zuschlag182
