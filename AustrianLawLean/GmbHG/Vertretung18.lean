import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.GmbHG.Organe
import AustrianLawLean.Pruefungen.Gesellschaftsvertrag

/-!
# Vertretung, Zeichnung, Wirkung der Geschäfte und Beschränkungen (§§ 18 bis 20 GmbHG)

Das Modul erfasst die Vertretung der Gesellschaft durch die Geschäftsführer: gesetzliche Gesamtvertretung und abweichende Regeln des Gesellschaftsvertrags samt gemischter Gesamtvertretung mit einem Prokuristen (§ 18 Abs 1 bis 3), die Zeichnung und die Passivvertretung (§ 18 Abs 2 Satz 2, Abs 4), die Urkunde über Insichgeschäfte des Alleingesellschafters (§ 18 Abs 5 und 6), die Bindung der Gesellschaft (§ 19) und die Beschränkungen der Vertretungsbefugnis nach innen und außen (§ 20). Das ältere Modul `GmbHG.Organe` bildet §§ 18 und 20 vereinfacht ab; die Abgleichsätze stehen am Ende.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 18 (`NOR40070212`), § 19 (`NOR12023006`), § 20 (`NOR12023007`).

Zitate:
* **§ 18 GmbHG:**
  * § 18 Abs 1: „Die Gesellschaft wird durch die Geschäftsführer gerichtlich und außergerichtlich vertreten.“
  * § 18 Abs 2 Satz 1: „Zu Willenserklärungen, insbesondere zur Zeichnung der Geschäftsführer für die Gesellschaft bedarf es der Mitwirkung sämtlicher Geschäftsführer, wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist.“
  * § 18 Abs 2 Satz 2: „Die Zeichnung geschieht in der Weise, daß die Zeichnenden zu der Firma der Gesellschaft ihre Unterschrift hinzufügen.“
  * § 18 Abs 3: „Der Gesellschaftsvertrag kann, wenn mehrere Geschäftsführer vorhanden sind, zur Vertretung der Gesellschaft auch einen Geschäftsführer in Gemeinschaft mit einem Prokuristen, der zur Mitzeichnung der Firma berechtigt ist (§ 48 Abs. 2 UGB), berufen.“
  * § 18 Abs 4: „Die Abgabe einer Erklärung und die Behändigung von Vorladungen und anderen Zustellungen an die Gesellschaft geschieht mit rechtlicher Wirkung an jede Person, die zu zeichnen oder mitzuzeichnen befugt ist.“
  * § 18 Abs 5 Satz 1: „Über Rechtsgeschäfte, die der einzige Gesellschafter sowohl im eigenen Namen als auch im Namen der Gesellschaft abschließt, ist unverzüglich eine Urkunde zu errichten.“
  * § 18 Abs 5 Satz 2: „Dabei ist vorzusorgen, daß nachträgliche Änderungen des Inhaltes und Zweifel über den Zeitpunkt des Abschlusses ausgeschlossen sind; die Bestellung eines Kurators ist nicht erforderlich.“
  * § 18 Abs 6: „Eine Urkunde muß nicht errichtet werden, wenn das Geschäft zum gewöhnlichen Geschäftsbetrieb gehört und zu geschäftsüblichen Bedingungen abgeschlossen wird.“
* **§ 19 GmbHG:**
  * § 19: „Die Gesellschaft wird durch die von den Geschäftsführern in ihrem Namen geschlossenen Rechtsgeschäfte berechtigt und verpflichtet; es ist gleichgültig, ob das Geschäft ausdrücklich im Namen der Gesellschaft geschlossen worden ist oder ob die Umstände ergeben, daß es nach dem Willen der Beteiligten für die Gesellschaft geschlossen werden sollte.“
* **§ 20 GmbHG:**
  * § 20 Abs 1: „Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, alle Beschränkungen einzuhalten, die in dem Gesellschaftsvertrage, durch Beschluß der Gesellschafter oder in einer für die Geschäftsführer verbindlichen Anordnung des Aufsichtsrates für den Umfang ihrer Befugnis, die Gesellschaft zu vertreten, festgesetzt sind.“
  * § 20 Abs 2 Satz 1: „Gegen dritte Personen hat eine Beschränkung der Vertretungsbefugnis jedoch keine rechtliche Wirkung.“
  * § 20 Abs 2 Satz 2: „Dies gilt insbesondere für den Fall, daß die Vertretung sich nur auf gewisse Geschäfte oder Arten von Geschäften erstrecken oder nur unter gewissen Umständen oder für eine gewisse Zeit oder an einzelnen Orten stattfinden soll, oder daß die Zustimmung der Gesellschafter, des Aufsichtsrates oder eines anderen Organes der Gesellschaft für einzelne Geschäfte gefordert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 18 (84 Treffer), § 19 (10 Treffer), § 20 (27 Treffer). Bei § 18 und § 20 sind nur die ersten zehn Treffer gelesen, bei § 19 alle zehn. Zusätzlich abgefragt am 19. Dezember 2026: ‚GmbHG §18 Abs5‘ (3 Treffer) und ‚GmbHG §18‘ mit dem Suchwort ‚Urkunde‘ (3 Treffer), alle gelesen; RS0014561 aus dem Zwischenspeicher (zu § 18 Abs 2). Nicht abgefragt: VwGH und VfGH.

Am 25. Dezember 2026 zusätzlich zum Missbrauch der Vertretungsmacht: Entscheidungstexte 6Ob35/19v und 9ObA32/20a (unten) gelesen; Rechtssätze zu 6Ob35/19v (10 Treffer) und mit ‚GmbHG §20‘ (27 Treffer).

Rechtssätze im Wortlaut:
* § 18, OGH **RS0005933** (`ECLI:AT:OGH0002:1979:RS0005933`, 6Ob14/78; 6Ob17/91; 6Ob193/97v; 6Ob330/98t; 6Ob33/20a; 6Ob77/25d; 2026-04-22): »Der Geschäftsführer einer Gesellschaft mbH, der gemäß § 51 GmbHG die Abänderung des Gesellschaftsvertrages zum Handelsregister anmeldet, kann in dieser Eigenschaft auch im eigenen Namen gegen den Beschluß des Registergerichtes Rekurs erheben. Die hiezu von ihm erteilte Vollmacht muß er daher nicht firmenmäßig zeichnen.« Einordnung: Betrifft das Firmenbuchverfahren (Rekurs des anmeldenden Geschäftsführers im eigenen Namen; seine Vollmacht muss er nicht firmenmäßig zeichnen). Nicht modelliert (Verfahren).
* § 18, OGH **RS0009172** (`ECLI:AT:OGH0002:1979:RS0009172`, 5Ob613/79; 3Ob631/79; 5Ob712/81; 3Ob510/82; 6Ob602/87; 6Ob705/87; 9ObA29/91; 3Ob1565/91; 5Ob518/93; 1Ob21/94; 9Ob88/99b; 1Ob64/00v; 5Ob18/01k; 2Ob130/01h; 10Ob22/03p; 10Ob17/04d; 4Ob157/07b; 9Ob23/07h; 2Ob84/09f; 8Ob34/09x; 3Ob200/11z; 2Ob258/12y; 2Ob6/13s; 3Ob23/13y; 6Ob199/13b; 6Ob183/13z; 8Ob51/14d; 3Ob165/14g; 9ObA58/15t; 8Ob98/15t; 7Ob92/16d; 7Ob12/17s; 7Ob44/17x; 7Ob77/17z; 4Ob189/18z; 1Ob51/19k; 5Ob188/20p; 6Ob61/21w; 4Ob114/21z; 17Ob10/22b; 6Ob184/23m; 1Ob200/23b; 3Ob145/25g; 2025-11-26): »Bei einer juristischen Person ist das Wissen gem § 1489 ABGB ihrer zur Vertretung in dem betreffenden Bereich berufenen Organmitgliedern von dem maßgeblichen anspruchsbegründeten Sachverhalt maßgeblich, damit diese Kenntnis der Gesellschaft selbst zugerechnet werden kann, wobei es gleichgültig ist, ob der wissende organschaftliche Vertreter einzelvertretungsberechtigt oder gesamtvertretungsberechtigt ist und ob er mit der diese Kenntnis betreffenden Sache im Einzelfall für die Gesellschaft tatsächlich befasst war oder nicht.« Einordnung: Zurechnung des Wissens der Organmitglieder (§ 1489 ABGB), gleich ob einzel- oder gesamtvertretungsbefugt. Nicht modelliert (Wissenszurechnung, keine Frage der Vertretungsmacht nach § 18).
* § 18, OGH **RS0059910** (`ECLI:AT:OGH0002:1995:RS0059910`, 1Ob538/95; 1Ob10/08i; 5Ob33/25a; 2025-06-03): »In analoger Anwendung von § 125 Abs 2 zweiter Satz, § 150 Abs 2 erster Satz HGB, § 71 Abs 2 zweiter Satz und § 210 Abs 2 dritter Satz AktG kann ein Gesamtgeschäftsführer vorher oder nachträglich, ausdrücklich oder auch bloß konkludent durch den oder die übrigen Geschäftsführer ermächtigt werden, die Erklärung mit Wirkung für alle abzugeben, womit dem Handelnden organschaftliche Einzelvertretungsmacht eingeräumt wird.« Einordnung: Ein Gesamtgeschäftsführer kann von den übrigen zur Abgabe der Erklärung für alle ermächtigt werden (Analogie zu HGB und AktG; Entscheidungen von 1995 bis 2025); geht über den Wortlaut des § 18 Abs 2 Satz 1 hinaus (siehe Spannungen). Modelliert in `wirksamVertretenMitErmaechtigung18`.
* § 18, OGH **RS0052927** (`ECLI:AT:OGH0002:1995:RS0052927`, 1Ob538/95; 8ObA209/02x; 8ObA72/06f; 2Ob170/06y; 5Ob33/25a; 2025-06-03): »Soll die Gesamtvertretung in der Weise ausgeübt werden, dass die Gesamtgeschäftsführer dem Geschäftspartner gegenüber eine gemeinsame Erklärung abgeben, kommt es darauf an, dass sich ihre Erklärung als Gesamtakt aller Kollektivberechtigten darstellt. Wirksame Gesamtvertretungsakte sind rechtstechnisch in verschiedener Weise denkbar. In Betracht kommt zunächst die gemeinschaftliche Abgabe einer Erklärung, etwa durch gemeinsame Zeichnung eines Schriftstücks oder durch gemeinsame Anwesenheit bei einem mündlichen Vertragsabschluss.« Einordnung: Gesamtvertretung als Gesamtakt aller Kollektivberechtigten, etwa durch gemeinsame Zeichnung; bestätigt die Mitwirkung sämtlicher nach § 18 Abs 2 Satz 1 (Quelle für `wirksamVertreten18`). Die Form der Mitwirkung (gleichzeitig oder gestuft) ist nicht modelliert.
* § 18, OGH **RS0059734** (`ECLI:AT:OGH0002:1976:RS0059734`, 4Ob48/76; 6Ob517/84; 1Ob538/95; 2Ob170/06y; 5Ob33/25a; 2025-06-03): »Hat von zwei kollektiv zeichnungsberechtigten Geschäftsführern der eine dem anderen eine Generalvollmacht in bestimmten Angelegenheiten erteilt, so ist in diesen Fällen der andere Geschäftsführer alleinvertretungsbefugt.« Einordnung: Generalvollmacht des einen an den anderen von zwei Kollektivgeschäftsführern macht diesen in diesen Angelegenheiten alleinvertretungsbefugt; Fall der Ermächtigung nach RS0059910, in `wirksamVertretenMitErmaechtigung18` als Wertung der Ermächtigung.
* § 18, OGH **RS0019398** (`ECLI:AT:OGH0002:1984:RS0019398`, 6Ob517/84; 4Ob164/85; 6Ob43/09f; 5Ob33/25a; 2025-06-03): »Können Kollektivvertreter gemeinschaftlich einen Dritten wirksam voll, also zur Einzelvertretung bevollmächtigen, müssen sie erst recht einen aus ihrer Mitte durch Ergänzung seiner Vertretungsmacht zur Alleinvertretung befähigen können (Bydlinski in JBl 1983,627 ff).« Einordnung: Größenschluss: Kollektivvertreter können einen aus ihrer Mitte zur Alleinvertretung befähigen; stützt RS0059910 (`wirksamVertretenMitErmaechtigung18`).
* § 18, OGH **RS0126308** (`ECLI:AT:OGH0002:2010:RS0126308`, 2Ob238/09b; 6Ob11/18p; 12Os42/19x; 17Ob13/24x; 2024-12-18): »Der „faktische Geschäftsführer“ wird zumeist als Person definiert, die das Unternehmen leitet, ohne wirksam zum Geschäftsführer bestellt worden zu sein. Dies ist häufig dann der Fall, wenn die eigentlich bestellten Geschäftsführer als Strohmänner ihre Organfunktionen nicht ausüben und stattdessen ein anderer (meist ein Mehrheitsgesellschafter) die Gesellschaft tatsächlich leitet, wobei zumeist auch ein nach außen erkennbares Gerieren wie ein Geschäftsführer erfolgt.« Einordnung: Begriff des faktischen Geschäftsführers; nicht modelliert (betrifft vor allem die Haftung, nicht die Vertretungsmacht).
* § 18, OGH **RS0059774** (`ECLI:AT:OGH0002:1980:RS0059774`, 1Ob545/80; 8Ob505/80; 3Ob521/84; 11Os158/88; 11Os23/89; 8Ob563/89; 9ObA101/99i; 6Ob99/17b; 6Ob11/18p; 6Ob202/19b; 6Ob98/24s; 2024-11-06): »Zu den Pflichten des Geschäftsführers einer Gesellschaft mit beschränkter Haftung gehört es, das Unternehmen unter Beachtung aller maßgebenden Rechtsvorschriften zu leiten, sich stets ein genaues Bild von der Lage des Unternehmens, insbesonders von seiner Liquidität, zu verschaffen und alle Maßnahmen zu treffen, die geeignet sind, eine Schädigung dritter Personen, insbesondere durch Eingehung neuer Verbindlichkeiten nach Eintritt der Zahlungsfähigkeit, hintanzuhalten. Zu diesem Zweck hat der Geschäftsführer unter Umständen Weisungen an Handlungsbevollmächtigte zu erteilen, sich den Abschluss von Rechtsgeschäften vorzubehalten oder erteilte Handlungsvollmacht zu widerrufen bzw einzuschränken.« Einordnung: Pflichten des Geschäftsführers zur Leitung und zur Hintanhaltung von Schäden Dritter; gehört zu § 25 (Haftung), nicht modelliert.
* § 18, OGH **RS0113250** (`ECLI:AT:OGH0002:2000:RS0113250`, 6Ob188/99m; 6Ob20/17k; 6Ob62/23w; 2024-01-17): »Ein Geschäftsführer einer Gesellschaft mbH, über dessen Vermögen der Konkurs eröffnet wurde, bleibt für die Gesellschaft weiter vertretungsbefugt. Nichts Anderes kann für die Organtätigkeit eines Gesellschafters gelten. Die Bestellung eines Geschäftsführers gehört nicht zu den die Konkursmasse im Konkurs des Gesellschafters betreffenden Rechtshandlungen. Anders verhält es sich höchstens bei Verfügungen über den Geschäftsanteil.« Einordnung: Der Konkurs über das Vermögen des Geschäftsführers lässt seine Vertretungsbefugnis unberührt; das Modell hat keinen Parameter für den Konkurs und bestätigt damit für jeden Geschäftsführer die Vertretung nach § 18 Abs 1 (`organschaftlicheVertretung18`).
* § 18, OGH **RS0017976** (`ECLI:AT:OGH0002:1964:RS0017976`, 8Ob139/64; 7Ob345/64; 7Ob87/68; 5Ob16/69; 1Ob124/70; 4Ob48/76; 1Ob520/79; 1Ob694/78 (1Ob695/78); 1Ob654/81; 4Ob164/85; 9ObA129/87; 1Ob516/88; 9ObA140/89; 3Ob207/88; 1Ob538/95; 8Ob254/98f; 7Ob173/98m; 1Ob188/98y; 9Ob302/99y; 1Ob164/00; 1Ob49/01i; 8ObA209/02x; 9Ob61/03s; 4Ob151/07w; 4Ob199/11k; 8Ob93/12b; 1Ob208/15t; 4Ob97/23b; 2023-10-17): »Der äußere Tatbestand muss im Fall einer kollektiven Vertretung, ob es sich nun um ein positives Tun oder um Unterlassungen handelt, durch die kollektiv Vertretungsbefugten gesetzt werden.« Einordnung: Bei Kollektivvertretung muss der äußere Tatbestand durch die kollektiv Vertretungsbefugten gesetzt werden; bestätigt die Mitwirkung sämtlicher (Quelle für `wirksamVertreten18`).
* § 19, OGH **RS0119188** (`ECLI:AT:OGH0002:2004:RS0119188`, 9ObA19/04s; 10Ob81/11a; 8ObA80/19a; 2020-12-18): »Aus der Regel des §170 HGB iVm §161 Abs2, §§125, 126 HGB ergibt sich, dass die Vertretung einer Kommanditgesellschaft den Komplementären obliegt. Bei der GmbH & Co KG wird die Gesellschaft durch die Komplementär-GmbH, im Ergebnis also durch deren Geschäftsführer (§19 GmbHG) vertreten. Mangels Vorliegens eines Insichgeschäftes bedarf es daher keiner weiteren Einbindung der Gesellschafter, um die Handlungen des Geschäftsführers der Komplementär-GmbH der GmbH & Co KG (hier: als Arbeitgeberin) zurechnen zu können.« Einordnung: Vertretung der GmbH & Co KG durch die Geschäftsführer der Komplementär-GmbH; nicht modelliert (Recht der KG).
* § 19, OGH **RS0028637** (`ECLI:AT:OGH0002:1981:RS0028637`, 7Ob543/81; 5Ob99/19y; 2019-07-31): »Die GmbH haftet für das Verschulden ihres Geschäftsführers in Ausübung dessen Vertretungsmacht (so schon SZ 27/118).« Einordnung: Haftung der GmbH für das Verschulden ihres Geschäftsführers in Ausübung der Vertretungsmacht; nicht modelliert (Schadenersatz, nicht die Bindung aus dem Rechtsgeschäft).
* § 19, OGH **RS0019440** (`ECLI:AT:OGH0002:1981:RS0019440`, 5Ob720/80; 2Ob526/81; 1Ob713/84; 8Ob565/87; 8Ob570/89; 1Ob622/94 (1Ob623/94; 1Ob624/94); 2Ob2354/96g; 4Ob323/00d; 1Ob290/00d; 2Ob105/08t; 3Ob4/16h; 2016-02-17): »Der Offenlegungsgrundsatz, der den Geschäftspartner vor unliebsamen Überraschungen über die Person desjenigen schützen soll, demgegenüber er berechtigt und verpflichtet ist, ist verzichtbar (Geschäft für den, den es angeht: hier eine GesmbH).« Einordnung: Der Offenlegungsgrundsatz ist verzichtbar (Geschäft für den, den es angeht); fällt unter die Umstände des § 19 zweiter Halbsatz und steckt in der Wertung, ob die Umstände den Willen ergeben (`gesellschaftGebunden19`).
* § 19, OGH **RS0059832** (`ECLI:AT:OGH0002:1979:RS0059832`, 3Ob622/78; 8Ob517/81; 8Ob82/83; 1Ob55/06d; 6Ob139/15g; 2015-07-31): »Die Geschäftsführung kann einem Geschäftsführer nicht ganz genommen werden. Sie kann auch nicht so weit reduziert werden, dass der Geschäftsführer mit Vertretung ohne Geschäftsführung, sohin mit Vollmacht ohne Auftrag, dasteht. Eine Vereinbarung, durch die ein Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausgeschlossen würde, ist unwirksam.« Einordnung: Siehe § 20 (`einhaltungspflicht20`).
* § 19, OGH **RS0059690** (`ECLI:AT:OGH0002:1976:RS0059690`, 8Ob564/76; 1Ob257/02d; 2003-08-01): »Die Gesellschaft muß Rechtshandlungen des "Geschäftsführers" solange gegen sich gelten lassen, bis die Löschung des Geschäftsführers im Handelsregister durchgeführt ist.« Einordnung: Die Gesellschaft muss Handlungen des Geschäftsführers bis zur Löschung im Firmenbuch gegen sich gelten lassen; Firmenbuchpublizität (§ 17 und § 15 UGB), nicht modelliert.
* § 19, OGH **RS0020436** (`ECLI:AT:OGH0002:1981:RS0020436`, 6Ob532/81; 3Ob207/88; 9ObA145/91; 1Ob538/95; 8ObA209/02x; 2002-11-07): »Kollektiv vertretungsbefugten Geschäftsführern einer Gesellschaft mit beschränkter Haftung fehlt vor allem die Macht, durch ihr eigenes Verhalten die fehlende Mitwirkung anderer Mitglieder des Kollektivvorganges zu ersetzen. Soweit es um die erforderliche Ergänzung des organschaftlichen Handelns durch eine weitere Person geht, kann das Verhalten des Handelnden allein der Gesellschaft in keiner Weise zugerechnet werden, weil der allgemein erkennbare Zweck einer Kollektivvertretung darin besteht, das alleinige Handeln eines Mitgliedes des Vertretungsorganes der Gesellschaft nicht zuzurechnen und der solcherart Beschränkte seine eigene, zum Schutz der Gesellschaft wirksam normierte Beschränkung nicht zu Lasten der Gesellschaft aufzuheben vermag (hier: Fälschung der Unterschrift des einen Geschäftsführers durch den anderen).« Einordnung: Ein Kollektivgeschäftsführer kann die fehlende Mitwirkung der anderen nicht durch eigenes Verhalten ersetzen; sein Handeln allein wird der Gesellschaft nicht zugerechnet. Bestätigt, dass § 19 eine wirksame Vertretung voraussetzt (`gesellschaftGebunden19`: fehlt sie, `ausgeschlossen`).
* § 19, OGH **RS0059975** (`ECLI:AT:OGH0002:1964:RS0059975`, 5Ob135/64; 8ObA182/97s; 1997-10-30): »Der Geschäftsführer einer GmbH ist als deren Bevollmächtigter anzusehen und haftet nur der Gesellschaft für die Verletzung seiner Obliegenheiten, nicht auch gegenüber einzelnen Gesellschaftern.« Einordnung: Haftung des Geschäftsführers nur gegenüber der Gesellschaft; gehört zu § 25, nicht modelliert.
* § 19, OGH **RS0019612** (`ECLI:AT:OGH0002:1981:RS0019612`, 5Ob720/80; 5Ob673/81; 1981-10-13): »Verzichtet jemand auf die Offenlegung des wahren Vertragspartners und begnügt sich mit jenem Partner, den das Geschäft schließlich tatsächlich mit allen Rechten und Pflichten trifft, "den es also angeht", kann er sich nicht als Vertragspartner ausgerechnet auf eine nicht existierende Gesellschaft mit beschränkter Haftung berufen, unter deren Firma der wahre Vertragspartner auch aufgetreten ist.« Einordnung: Wer auf die Offenlegung verzichtet, kann sich nicht auf eine nicht existierende GmbH als Vertragspartner berufen; nicht modelliert (Vertragspartner bei nicht bestehender Gesellschaft).
* § 19, OGH **RS0019573** (`ECLI:AT:OGH0002:1981:RS0019573`, 5Ob720/80; 1981-01-27): »Vernünftigerweise kann niemand ein schutzwürdiges Interesse daran haben, mit dem zu kontrahieren, den es gar nicht gibt.« Einordnung: Begründung zu RS0019612; nicht modelliert.
* § 19, OGH **RS0059755** (`ECLI:AT:OGH0002:1976:RS0059755`, 4Ob48/76; 1976-06-15): »Haben nach dem Gesellschaftsvertrag Willenserklärungen für die Gesellschaft durch die Geschäftsführer (kollektiv) zu erfolgen, so ist eine auf Vertragsabschluß gerichtete Willenserklärung durch die Generalversammlung mangels Abgabe der Willenserklärung durch ein hiezu befugtes Organ wirkungslos. Hingegen bindet ein vom befugten Vertretungsorgan abgeschlossener Vertrag die Gesellschaft selbst dann, wenn dieses interne Beschränkungen der Vertretungsbefugnis nicht beachtet hätte.« Einordnung: Die Generalversammlung ist kein Vertretungsorgan; ihre auf Vertragsschluss gerichtete Erklärung ist wirkungslos (`organschaftlicheVertretung18`: `ausgeschlossen`). Der zweite Satz bestätigt § 20 Abs 2 (`wirkungGegenDritteWortlaut20`).
* § 20, OGH **RS0060021** (`ECLI:AT:OGH0002:1971:RS0060021`, 1Ob243/71; 6Ob197/24z; 2025-01-17): »Die Vertretungsbefugnis des Geschäftsführers ist unbeschränkt und unbeschränkbar. Sie umfaßt demnach auch Handlungen, die ein Selbstkontrahieren des Geschäftsführers beinhalten. Einem Dritten kann die Gesellschaft ein im Innenverhältnis zum Geschäftsführer unzulässiges Selbstkontrahieren nur bei Arglist des Dritten entgegenhalten.« Einordnung: Die Vertretungsbefugnis ist unbeschränkbar, auch für das Selbstkontrahieren; nur bei Arglist des Dritten kann die Gesellschaft das entgegenhalten. Betrifft das Selbstkontrahieren (`wirkungGegenDritte20` rechnet die Beschränkung nach § 20 Abs 2); das Selbstkontrahieren außerhalb des § 18 Abs 5 ist nicht eigens modelliert.
* § 20, OGH **RS0059720** (`ECLI:AT:OGH0002:1978:RS0059720`, 4Ob348/78; 6Ob197/24z; 2025-01-17): »Die Vertretungsbefugnis der Geschäftsführer ist nach außen hin unbeschränkt und unbeschränkbar.« Einordnung: Bestätigt den Wortlaut des § 20 Abs 2 Satz 1 (Quelle für `wirkungGegenDritteWortlaut20`).
* § 20, OGH **RS0016733** (`ECLI:AT:OGH0002:1990:RS0016733`, 4Ob544/90; 1Ob600/94; 4Ob2078/96h; 2Ob2146/96v; 3Ob117/03g; 9Ob25/08d (9Ob26/08a); 9ObA68/14m; 4Ob159/15h; 9ObA61/16k; 1Ob6/17i; 9ObA32/20a; 2021-02-24): »Die institutionell gesicherte Vertretungsmacht soll nur den redlichen Geschäftsverkehr erleichtern und die redlich an ihm Beteiligten schützen, nicht aber unredliche Geschäfte ermöglichen. Erkennt der Geschäftspartner im einzelnen Fall, dass der Vertreter zum Nachteil des von ihm Vertretenen und damit pflichtwidrig handelt, dann verdient nicht er, sondern der Vertretene Schutz; das gilt insbesondere dann, wenn der Vertreter und der Dritte absichtlich zusammengewirkt haben, um den Vertretenen zu schädigen, also bei Kollusion.« Einordnung: Erkennt der Dritte den pflichtwidrigen Missbrauch, verdient die Gesellschaft Schutz, insbesondere bei Kollusion (Entscheidungen von 1990 bis 2021). Steht neben RS0026587, der nur Kollusion gelten lässt (siehe Spannungen); `wirkungGegenDritte20` folgt bei erkanntem Missbrauch der jüngeren Rechtsprechung (die beiden Entscheidungstexte unten).
* § 20, OGH **RS0130392** (`ECLI:AT:OGH0002:2015:RS0130392`, 11Os52/15d; 11Os126/16p (11Os127/16k); 17Os23/17m; 13Os145/18z; 2019-10-02): »Gesellschafter einer GmbH sind gegenüber deren Geschäftsführern weisungsbefugt. Ist die einzige Gesellschafterin der GmbH eine AG, wird dieses Recht durch deren Vorstand wahrgenommen, dessen Weisungen daher einen Befugnismissbrauch auf Ebene der Tochtergesellschaft ausschließen können. Das aber nur dann, wenn die Weisung überhaupt rechtswirksam, also für den Geschäftsführer der GmbH verbindlich ist. Bei Weisungen (Gesellschafterbeschlüssen), die ‑ etwa wegen Strafgesetzwidrigkeit ‑ (absolut) nichtig (und nicht bloß im Sinn des § 41 GmbHG anfechtbar) sind, ist dies nicht der Fall.« Einordnung: Strafgericht (11Os, 17Os, 13Os): Weisungen in absolut nichtigen Gesellschafterbeschlüssen sind für den Geschäftsführer nicht verbindlich; schränkt die Pflicht des § 20 Abs 1 ein (siehe Spannungen, `einhaltungspflicht20`).
* § 20, OGH **RS0059832** (`ECLI:AT:OGH0002:1979:RS0059832`, 3Ob622/78; 8Ob517/81; 8Ob82/83; 1Ob55/06d; 6Ob139/15g; 2015-07-31): »Die Geschäftsführung kann einem Geschäftsführer nicht ganz genommen werden. Sie kann auch nicht so weit reduziert werden, dass der Geschäftsführer mit Vertretung ohne Geschäftsführung, sohin mit Vollmacht ohne Auftrag, dasteht. Eine Vereinbarung, durch die ein Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausgeschlossen würde, ist unwirksam.« Einordnung: Die Geschäftsführung kann einem Geschäftsführer nicht ganz genommen werden; eine Vereinbarung, die ihn von jeder Mitwirkung ausschließt, ist unwirksam. Schränkt die Beschränkungen nach § 20 Abs 1 ein (siehe Spannungen, `einhaltungspflicht20`).
* § 20, OGH **RS0026587** (`ECLI:AT:OGH0002:1958:RS0026587`, 6Ob127/58; 1Ob243/71; 8Ob505/78; 4Ob544/90; 6Ob1731/95; 8ObA72/99t; 3Ob315/98i; 6Ob135/12i; 2013-02-27): »Da der Gesetzgeber die Unbeschränkbarkeit der Vertretungsmacht des Geschäftsführers nach außenhin ohne Rücksicht auf eine etwaige Kenntnis des Dritten von solchen Beschränkungen angeordnet hat, vermag sich die Gesellschaft zur Abwehr der Rechtswirkungen eines mit dem Geschäftsführer abgeschlossenen Vertrages nur in den Fällen einer absichtlichen Schadenszufügung seitens des Dritten durch arglistiges Zusammenwirken mit dem Geschäftsführer zum Nachteil der Gesellschaft (§ 1295 Abs 2 ABGB) auf intern erteilte Vollmachtsbeschränkungen zu berufen; dem Erfüllungsanspruch des Dritten aus Vertragsabschlüssen mit dem Geschäftsführer stünde dann die Einrede der Arglist entgegen.« Einordnung: Gegen Dritte kann sich die Gesellschaft nur bei Kollusion auf interne Beschränkungen berufen, ohne Rücksicht auf die bloße Kenntnis des Dritten (Entscheidungen von 1958 bis 2013); das ist die ältere Linie (siehe Spannungen).
* § 20, OGH **RS0059405** (`ECLI:AT:OGH0002:1989:RS0059405`, 9ObA292/88; 9ObA110/08d; 2008-08-20): »Der Abschluss des Anstellungsvertrages mit dem Geschäftsführer erfolgt auch im Gründungsstadium durch Beschluss der Gesellschafter, die insoferne mangels anderer Organe der Gesellschaft als Handelnde im Sinne des § 2 Abs 1 GmbHG anzusehen sind.« Einordnung: Anstellungsvertrag im Gründungsstadium durch Beschluss der Gesellschafter; nicht modelliert (Anstellung, § 2).
* § 20, OGH **RS0122187** (`ECLI:AT:OGH0002:2007:RS0122187`, 3Ob59/07h; 2007-05-23): »Vor Maßnahmen iSd § 35 Abs 1 GmbHG hat der Geschäftsführer der GmbH die Zustimmung der Gesellschafter einzuholen. Zu diesen Maßnahmen gehören auch außergewöhnliche Geschäfte.« Einordnung: Vor Maßnahmen nach § 35 Abs 1, auch vor außergewöhnlichen Geschäften, hat der Geschäftsführer die Zustimmung der Gesellschafter einzuholen; eine gesetzliche Schranke im Innenverhältnis, die § 20 Abs 1 nicht nennt. Nicht modelliert (Zuständigkeit der Gesellschafter nach § 35).
* § 20, OGH **RS0023840** (`ECLI:AT:OGH0002:1979:RS0023840`, 3Ob622/78; 2Ob526/93; 10Ob137/00w; 1Ob55/06d; 2006-05-16): »Sind mehrere Geschäftsführer bestellt, können die Aufgaben der Geschäftsführung, unter ihnen verteilt werden. Eine zulässige Geschäftsverteilung wirkt sich jedenfalls im Innenverhältnis auf die Verantwortlichkeit der einzelnen Geschäftsführer aus, denn jeder Geschäftsführer trägt dann zunächst für sein ihm zugewiesenes Arbeitsgebiet die volle Verantwortung. Hinsichtlich der einem anderen Geschäftsführer zugewiesenen Bereiche tritt insofern eine Entlastung ein, als es dem Geschäftsführer auf Grund der Geschäftsverteilung verwehrt ist, in den anderen Geschäftsführern zugewiesenen Tätigkeitsbereich einzugreifen.« Einordnung: Geschäftsverteilung unter mehreren Geschäftsführern und ihre Wirkung auf die Verantwortlichkeit; nicht modelliert (gehört zu §§ 21 und 25).
* § 20, OGH **RS0016736** (`ECLI:AT:OGH0002:1990:RS0016736`, 4Ob544/90; 6Ob1731/95; 4Ob2298/96m; 8ObA72/99t; 8ObA30/01x; 5Ob99/02y; 9ObA125/05f; 2005-08-31): »Bei Kollusion entfällt die Vertretungsmacht, ist also der Vertretungsakt unwirksam. Kollusion macht das Geschäft überdies wegen Sittenwidrigkeit ungültig, auch wenn der Vertreter innerhalb seiner Vertretungsmacht gehandelt hat.« Einordnung: Bei Kollusion entfällt die Vertretungsmacht, das Geschäft ist überdies sittenwidrig (Entscheidungen von 1990 bis 2005); schränkt § 20 Abs 2 ein (siehe Spannungen, `wirkungGegenDritte20`).
* § 20, OGH **6Ob35/19v** (`ECLI:AT:OGH0002:2019:0060OB00035.19V.0425.000`, 25. April 2019; Entscheidungstext, zu einer Privatstiftung mit ausdrücklicher Stellungnahme zu § 20 Abs 2 GmbHG und § 74 Abs 2 AktG): »Zusammenfassend ist ein Vertrag daher schwebend unwirksam, wenn der Vertreter bei dessen Abschluss seine im Innenverhältnis bestehenden Pflichten – wenn auch ohne Schädigungsvorsatz – überschritten hat und dem anderen Teil dieser Umstand bekannt war oder sich geradezu aufdrängen musste.« Einordnung: Wissen oder geradezu Aufdrängen genügt, Schädigungsvorsatz braucht es nicht; eine Nachforschungspflicht sieht die Entscheidung nicht vor (`wirkungGegenDritte20`).
* § 20, OGH **9ObA32/20a** (`ECLI:AT:OGH0002:2021:009OBA00032.20A.0224.000`, 24. Februar 2021; außerordentliche Revision zurückgewiesen, GmbH): »Ein Vertrag ist daher schwebend unwirksam, wenn der Vertreter bei dessen Abschluss seine im Innenverhältnis bestehenden Pflichten – wenn auch ohne Schädigungsvorsatz – überschritten hat und dem anderen Teil dieser Umstand bekannt war oder sich geradezu aufdrängen musste.« Einordnung: Wendet die Formel aus 6Ob35/19v auf den Geschäftsführer einer GmbH an (`wirkungGegenDritte20`).
* § 18, OGH **RS0112611** (`ECLI:AT:OGH0002:1999:RS0112611`, 5Ob213/99f; 5Ob16/02t; 2002-03-12): »Die mit dem EU-GesRÄG neu geschaffenen Vorschriften des § 18 Abs 5 und 6 GmbHG, wonach selbst die Gültigkeit eines vom Alleingesellschafter mit der von ihm vertretenen Gesellschaft abgeschlossenen außergewöhnlichen Insichgeschäfts nicht anzuzweifeln ist, wenn hierüber unverzüglich eine Urkunde errichtet wurde, gelten nicht für den Fall einer Doppelvertretung. Der Gesetzeswortlaut erfaßt nur die vom Gesellschafter im eigenen Namen mit der Gesellschaft abgeschlossenen Geschäfte. An der grundsätzlichen Unzulässigkeit von Insichgeschäften hat sich durch die neue Gesetzeslage nichts geändert (vgl 3 Ob 2325/96z, 6 Ob 175/98y).« Einordnung: Bei unverzüglich errichteter Urkunde ist die Gültigkeit des Insichgeschäfts nicht anzuzweifeln; der Text nennt diese Folge nicht (siehe Spannungen, `gueltigkeitInsichgeschaeft18`). Die Doppelvertretung fällt nicht unter Abs 5 (`abs5Anwendbar18`).
* § 18, OGH **RS0124490** (`ECLI:AT:OGH0002:2008:RS0124490`, 2Ob246/08b; 2008-12-17): »Der Zweck der Dokumentationspflicht des § 18 Abs 5 GmbHG ist primär im Schutz der Interessen der Gläubiger zu sehen; diese sollen davor bewahrt werden, dass nachträglich Änderungen vorgenommen und die Erklärungen einseitig zurückgenommen werden.« Einordnung: Zweck der Urkundenpflicht; nennt keine Rechtsfolge eines Verstoßes. Quelle für `urkundeGenuegt18`.
* § 18, OGH **RS0124489** (`ECLI:AT:OGH0002:2008:RS0124489`, 2Ob246/08b; 7Ob256/08k; 2009-02-11): »Wird die schenkungsweise Abtretung einer Forderung an die Gesellschaft in einem gerichtlichen Protokoll als öffentliche Urkunde dokumentiert, so ist durch diese prozessuale Dokumentation der Zweck des § 18 Abs 5 GmbHG ausreichend erfüllt.« Einordnung: Ein gerichtliches Protokoll genügt als Urkunde; fällt unter die Wertung, ob Änderungen und Zweifel ausgeschlossen sind (`urkundeGenuegt18`).
* § 18, OGH **RS0112369** (`ECLI:AT:OGH0002:1999:RS0112369`, 8Ob24/99h; 6Ob222/09d; 2010-01-14): »Wer nach dem äußeren Bild der Urkunde als Aussteller für ein seinen Namen tragendes Einzelunternehmen gezeichnet hat, kann sich der gutgläubigen Zweiterwerberin des Wechsels gegenüber mangels Offenlegung in der Urkunde nicht darauf berufen, er habe für eine GmbH gleichen Namens im Rahmen eines unternehmensbezogenen Geschäftes gehandelt. Er haftet aufgrund der für die Umlauffähigkeit des Wechsels gebotenen Formstrenge wechselmäßig als Aussteller.« Einordnung: Wechselrecht (Formstrenge bei fehlender Offenlegung); nicht modelliert.
* § 18, OGH **RS0014561** (`ECLI:AT:OGH0002:1978:RS0014561`, 1Ob650/78; 4Ob528/79; 5Ob634/80; 1Ob664/80; 4Ob555/87; 8Ob1/94 (8Ob2/94); 1Ob538/95; 10Ob2119/96g; 8Ob232/97v; 6Ob244/15y; 5Ob147/18f; 1Ob190/20b; 2020-11-27): »Die Vorschrift des § 18 Abs 2 GmbHG über die Zeichnung des Geschäftsführers einer GmbH ist zwar nur eine Ordnungsvorschrift; werden aber nicht dem § 5 Abs 2 GmbHG entsprechende Abkürzungen der Firmenbezeichnung verwendet, muß der persönlich belangte Geschäftsführer beweisen, daß es dem Kläger nach den Umständen bekannt oder zumindest erkennbar war, daß er nur für die GmbH handeln wollte.« Einordnung: § 18 Abs 2 Satz 2 ist eine Ordnungsvorschrift; eine nicht formgerechte Zeichnung macht die Vertretung nicht unwirksam (`zeichnungFormgerecht18` hat keine Folge für `wirksamVertreten18`). Der Verweis auf ‚§ 5 Abs 2‘ betrifft eine frühere Gliederung des § 5. Die Beweislast des persönlich belangten Geschäftsführers ist nicht modelliert.

## Spannungen

### Ermächtigung eines Gesamtgeschäftsführers zur Einzelvertretung
**Art:** Analogie

**Wortlaut:** § 18 Abs 2 Satz 1 GmbHG: „Zu Willenserklärungen, insbesondere zur Zeichnung der Geschäftsführer für die Gesellschaft bedarf es der Mitwirkung sämtlicher Geschäftsführer, wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist.“ (`NOR40070212`)

**Rechtsprechung:** OGH RS0059910, Entscheidungen von 1995 bis 2025: »In analoger Anwendung von § 125 Abs 2 zweiter Satz, § 150 Abs 2 erster Satz HGB, § 71 Abs 2 zweiter Satz und § 210 Abs 2 dritter Satz AktG kann ein Gesamtgeschäftsführer vorher oder nachträglich, ausdrücklich oder auch bloß konkludent durch den oder die übrigen Geschäftsführer ermächtigt werden, die Erklärung mit Wirkung für alle abzugeben, womit dem Handelnden organschaftliche Einzelvertretungsmacht eingeräumt wird.«

**Modell:** `wirksamVertreten18` folgt dem Wortlaut (ohne Mitwirkung sämtlicher `ausgeschlossen`), `wirksamVertretenMitErmaechtigung18` nimmt die Ermächtigung durch die übrigen als Wertung hinzu; `ermaechtigung18_rechtsprechung` zeigt den Unterschied, `ermaechtigung18_nein_wie_wortlaut` die Übereinstimmung ohne Ermächtigung.

### Gültigkeit des Insichgeschäfts bei unverzüglicher Urkunde
**Art:** Ergänzung

**Wortlaut:** § 18 Abs 5 Satz 1 GmbHG: „Über Rechtsgeschäfte, die der einzige Gesellschafter sowohl im eigenen Namen als auch im Namen der Gesellschaft abschließt, ist unverzüglich eine Urkunde zu errichten.“ (`NOR40070212`)

**Rechtsprechung:** OGH RS0112611, Entscheidungen von 1999 bis 2002: »Die mit dem EU-GesRÄG neu geschaffenen Vorschriften des § 18 Abs 5 und 6 GmbHG, wonach selbst die Gültigkeit eines vom Alleingesellschafter mit der von ihm vertretenen Gesellschaft abgeschlossenen außergewöhnlichen Insichgeschäfts nicht anzuzweifeln ist, wenn hierüber unverzüglich eine Urkunde errichtet wurde, gelten nicht für den Fall einer Doppelvertretung.«

**Modell:** Abs 5 ist eine Pflicht ohne genannte Rechtsfolge (`urkundenpflicht18`); nach dem Wortlaut ist die Gültigkeit ‚nicht geregelt‘, mit dem Rechtssatz `besteht` sie bei unverzüglich errichteter Urkunde (`gueltigkeitInsichgeschaeft18`, `gueltigkeit18_wortlaut_und_rechtsprechung`). Eine fehlende oder verspätete Urkunde macht das Geschäft in keiner Sicht ungültig (`gueltigkeit18_nie_ausgeschlossen`, für alle Eingaben).

### Kollusion: die Beschränkung wirkt gegen den Dritten
**Art:** Einschränkung

**Wortlaut:** § 20 Abs 2 Satz 1 GmbHG: „Gegen dritte Personen hat eine Beschränkung der Vertretungsbefugnis jedoch keine rechtliche Wirkung.“ (`NOR12023007`)

**Rechtsprechung:** OGH RS0016736, Entscheidungen von 1990 bis 2005: »Bei Kollusion entfällt die Vertretungsmacht, ist also der Vertretungsakt unwirksam.«

**Modell:** `wirkungGegenDritteWortlaut20` gibt für jede Beschränkung `ausgeschlossen`, `wirkungGegenDritte20` bei Kollusion `besteht` (`wirkung20_missbrauch`); ohne Kollusion und ohne erkannten Missbrauch rechnen beide gleich (`wirkung20_ohne_missbrauch_wie_wortlaut`, für alle Arten).

### Erkannter Missbrauch ohne Kollusion
**Art:** Gerichte

**Wortlaut:** § 20 Abs 2 Satz 1 GmbHG: „Gegen dritte Personen hat eine Beschränkung der Vertretungsbefugnis jedoch keine rechtliche Wirkung.“ (`NOR12023007`)

**Rechtsprechung:** OGH RS0016733, Entscheidungen von 1990 bis 2021: »Erkennt der Geschäftspartner im einzelnen Fall, dass der Vertreter zum Nachteil des von ihm Vertretenen und damit pflichtwidrig handelt, dann verdient nicht er, sondern der Vertretene Schutz; das gilt insbesondere dann, wenn der Vertreter und der Dritte absichtlich zusammengewirkt haben, um den Vertretenen zu schädigen, also bei Kollusion.« Dagegen OGH RS0026587, Entscheidungen von 1958 bis 2013: »Da der Gesetzgeber die Unbeschränkbarkeit der Vertretungsmacht des Geschäftsführers nach außenhin ohne Rücksicht auf eine etwaige Kenntnis des Dritten von solchen Beschränkungen angeordnet hat, vermag sich die Gesellschaft zur Abwehr der Rechtswirkungen eines mit dem Geschäftsführer abgeschlossenen Vertrages nur in den Fällen einer absichtlichen Schadenszufügung seitens des Dritten durch arglistiges Zusammenwirken mit dem Geschäftsführer zum Nachteil der Gesellschaft (§ 1295 Abs 2 ABGB) auf intern erteilte Vollmachtsbeschränkungen zu berufen; dem Erfüllungsanspruch des Dritten aus Vertragsabschlüssen mit dem Geschäftsführer stünde dann die Einrede der Arglist entgegen.«

Die jüngere Rechtsprechung entscheidet für die GmbH im selben Sinn: 6Ob35/19v (2019, ausdrücklich zu § 20 Abs 2 GmbHG) und 9ObA32/20a (2021) halten den Vertrag für schwebend unwirksam, wenn der Dritte die Pflichtverletzung kannte oder sie sich ihm geradezu aufdrängen musste.

**Modell:** `wirkungGegenDritte20` folgt 6Ob35/19v und 9ObA32/20a: Ist der Missbrauch erkannt oder aufgedrängt, `besteht` (`wirkung20_missbrauch`), auch wenn die Kollusion offen ist. RS0026587 ist die ältere, engere Linie; ob sie noch gilt, rechnet das Modell nicht. Wie bei der AG: `AktG.VorstandVertretung.wirkungGegenDritte74`.

### Absolut nichtiger Gesellschafterbeschluss bindet nicht
**Art:** Einschränkung

**Wortlaut:** § 20 Abs 1 GmbHG: „Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, alle Beschränkungen einzuhalten, die in dem Gesellschaftsvertrage, durch Beschluß der Gesellschafter oder in einer für die Geschäftsführer verbindlichen Anordnung des Aufsichtsrates für den Umfang ihrer Befugnis, die Gesellschaft zu vertreten, festgesetzt sind.“ (`NOR12023007`)

**Rechtsprechung:** OGH RS0130392 (Strafsenate), Entscheidungen von 2015 bis 2019: »Bei Weisungen (Gesellschafterbeschlüssen), die ‑ etwa wegen Strafgesetzwidrigkeit ‑ (absolut) nichtig (und nicht bloß im Sinn des § 41 GmbHG anfechtbar) sind, ist dies nicht der Fall.«

**Modell:** `einhaltungspflichtWortlaut20` verpflichtet für jeden Beschluss, `einhaltungspflicht20` gibt für einen absolut nichtigen `ausgeschlossen` (`einhaltung20_rechtsprechung`); sonst rechnen beide gleich (`einhaltung20_wie_wortlaut`, für alle Eingaben).

### Kein Entzug jeder Geschäftsführung
**Art:** Einschränkung

**Wortlaut:** § 20 Abs 1 GmbHG: „Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, alle Beschränkungen einzuhalten, die in dem Gesellschaftsvertrage, durch Beschluß der Gesellschafter oder in einer für die Geschäftsführer verbindlichen Anordnung des Aufsichtsrates für den Umfang ihrer Befugnis, die Gesellschaft zu vertreten, festgesetzt sind.“ (`NOR12023007`)

**Rechtsprechung:** OGH RS0059832, Entscheidungen von 1979 bis 2015: »Die Geschäftsführung kann einem Geschäftsführer nicht ganz genommen werden. Sie kann auch nicht so weit reduziert werden, dass der Geschäftsführer mit Vertretung ohne Geschäftsführung, sohin mit Vollmacht ohne Auftrag, dasteht. Eine Vereinbarung, durch die ein Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausgeschlossen würde, ist unwirksam.«

**Modell:** `einhaltungspflicht20` gibt für eine Beschränkung, die jede Mitwirkung an der Geschäftsführung ausschließt, `ausgeschlossen`, gleich aus welcher Quelle (`einhaltung20_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gemischte Gesamtvertretung (§ 18 Abs 3):** Der Vertrag kann ‚auch‘ einen Geschäftsführer mit einem Prokuristen zur Vertretung berufen. Ob daneben alle Geschäftsführer gemeinsam vertreten können, sagt der Text nicht: `wirksamVertreten18` gibt für die Regel `Vertretungsregel18.mitProkurist`, wenn alle Geschäftsführer ohne Prokuristen handeln, ‚nicht geregelt‘ (`vertragsregel18_beispiele`).
* **Kein Geschäftsführer:** § 18 setzt Geschäftsführer voraus; ohne sie ‚nicht geregelt‘ (`wirksamVertreten18`). Den Notgeschäftsführer rechnet `Geschaeftsfuehrer15`.
* **Vertrag verlangt mehr Geschäftsführer, als es gibt:** Ist für die gemeinsame Vertretung eine größere Zahl verlangt, als Geschäftsführer bestellt sind (oder null), sagt der Text nichts; ‚nicht geregelt‘ (`gesamtvertretung18_grenze`, `vertragsregel18_beispiele`).
* **‚unverzüglich‘ (§ 18 Abs 5 Satz 1):** keine Zahl von Tagen; Wertung in `Urkunde18`.
* **Folge eines Verstoßes gegen Abs 5:** Der Text nennt keine; `urkundenpflicht18` ist eine Pflicht, kein Gültigkeitserfordernis (siehe die Spannung zur Gültigkeit).
* **Form der Zeichnung (§ 18 Abs 2 Satz 2):** Der Text nennt keine Folge der nicht formgerechten Zeichnung; nach OGH RS0014561 ist sie eine Ordnungsvorschrift (bestätigt, keine Spannung). `zeichnungFormgerecht18` wirkt nicht auf `wirksamVertreten18`.
* **Wer ‚zu zeichnen oder mitzuzeichnen befugt‘ ist (§ 18 Abs 4):** Für einen Prokuristen ohne Recht zur Mitzeichnung sagt `zeichnungsbefugt18` `ausgeschlossen`; außerhalb der gemischten Gesamtvertretung regelt § 18 Abs 4 Prokuristen nicht (‚nicht geregelt‘).

## Befunde

Das Modul `Vertretung18` bildet §§ 18 bis 20 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Vertretung (`organschaft18_beispiele`, `gesamtvertretung18_grenze`, `vertragsregel18_beispiele`, `vertretung18_unmoeglich`, `vertretung18_monoton`):** Ohne abweichende Bestimmung braucht es alle Geschäftsführer; der Vertrag kann Einzelvertretung, eine Zahl gemeinsam Handelnder oder einen Geschäftsführer mit einem zur Mitzeichnung berechtigten Prokuristen vorsehen. Mehr Mitwirkende als Geschäftsführer sind eine unmögliche Eingabe (`none`, für alle Regeln). Wer mit mehr Geschäftsführern handelt, verliert keine wirksame Vertretung (für alle Eingaben).
* **Ermächtigung (`ermaechtigung18_rechtsprechung`, `ermaechtigung18_nein_wie_wortlaut`):** Mit der Ermächtigung durch die übrigen vertritt ein Gesamtgeschäftsführer allein; ohne sie rechnet das Modell wie der Wortlaut (für alle Eingaben).
* **Zeichnung und Passivvertretung (`zeichnung18_beispiele`, `passiv18_einer_genuegt`):** Firma und Unterschrift; Erklärungen und Zustellungen an jeden Zeichnungs- oder Mitzeichnungsbefugten wirken, auch bei Gesamtvertretung.
* **Insichgeschäft (`urkunde18_beispiele`, `gueltigkeit18_wortlaut_und_rechtsprechung`, `gueltigkeit18_nie_ausgeschlossen`):** Urkundenpflicht mit der Ausnahme des Abs 6 (beide Merkmale), kein Kurator; die Gültigkeit hängt nach keiner Sicht von der Urkunde ab, die Rechtsprechung bestätigt sie bei unverzüglicher Urkunde.
* **Wirkung (`gebunden19_gleichgueltig`, `gebunden19_beispiele`):** Ausdrücklich im Namen oder nach den Umständen gehandelt: gleiches Ergebnis (für alle Eingaben); ohne wirksame Vertretung wird die Gesellschaft nicht gebunden.
* **Beschränkungen (`einhaltung20_beispiele`, `einhaltung20_wie_wortlaut`, `einhaltung20_rechtsprechung`, `wirkung20_wortlaut`, `wirkung20_ohne_missbrauch_wie_wortlaut`, `wirkung20_missbrauch`):** Nach innen bindend, nach außen ohne Wirkung; Einschränkungen nach der Rechtsprechung bei nichtigem Beschluss, Entzug jeder Geschäftsführung, Kollusion und erkanntem Missbrauch.
* **Abgleich mit `GmbHG.Organe` (`organe_abgleich18_gesamt`, `organe_abgleich18_einzel`, `organe_abweichung18`, `organe_abgleich20`):** Für gesetzliche Gesamtvertretung und Einzelvertretung rechnen `Organe.wirksamVertreten` und `wirksamVertreten18` für alle Eingaben mit mindestens einem Geschäftsführer und nicht mehr Mitwirkenden gleich. Abweichungen: mehr Mitwirkende als Geschäftsführer (`Organe` `true`, hier `none`); kein Geschäftsführer (`false` gegen ‚nicht geregelt‘); gemischte Gesamtvertretung, wenn alle Geschäftsführer ohne Prokuristen handeln (`false` gegen ‚nicht geregelt‘); Prokurist ohne Recht zur Mitzeichnung (`true` gegen `ausgeschlossen`); Ermächtigung nach RS0059910 (`false` gegen `besteht`). Zu § 20 stimmen `Organe.ueberschreitung` und `Organe.aussenWirksam` mit dem Wortlaut überein; `Organe.aussenWirksam` übergeht die Kollusion (RS0016736), und `Organe.ueberschreitung` kennt die Quelle der Beschränkung nicht (Anordnung des Aufsichtsrats mit offener Verbindlichkeit: hier `offen`).
* **Abgleich mit `Pruefungen.Gesellschaftsvertrag` (`pruefung_abgleich20`):** Die Folge ‚nur im Innenverhältnis‘ für eine Vertretungsbeschränkung gegen Dritte stimmt mit § 20 überein.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Wirkung gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss).
* Die Vertretung zählt Geschäftsführer (bestellte, wirksam handelnde) und mitwirkende Geschäftsführer als Zahlen; wer mitwirkt, ist nicht unterschieden (für die gesetzliche Regel und die Einzelvertretung unerheblich, für eine vertragliche Regel mit bestimmten Personen nicht abgebildet).
* Ob ermächtigt wurde, die Umstände den Willen ergeben, das Geschäft zum gewöhnlichen Geschäftsbetrieb gehört und geschäftsüblich ist, die Urkunde unverzüglich und gegen Änderungen gesichert ist, eine Anordnung des Aufsichtsrats verbindlich ist, Kollusion oder erkannter Missbrauch vorliegt: je eine Wertung ohne Voreinstellung.
* Die Gültigkeit nach RS0112611 gilt im Modell für jedes Geschäft im Tatbestand des Abs 5, für das Abs 6 nicht feststehend greift (der Rechtssatz spricht von ‚außergewöhnlichen‘ Geschäften).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, Vorgabe `--ohne muster* beispiel*`, also ohne `beispielZwei18` und `beispielInsich18`, Verzeichnis `~/scratch/mut/gmbhg/Vertretung18`): 75 Mutanten, 61 gültig, 58 getötet, 3 überlebt, 14 ungültig (Fehler in einer Definition).

* **Überlebende (3), alle gleichwertig:** In `urkundenpflicht18`, `urkundeGenuegt18` und `gueltigkeitInsichgeschaeft18` sind die Argumente von `Wertung.und` vertauscht; die Kleene-Verknüpfung ist kommutativ (`Grundlagen.Wertung`).
* **Sätze ohne brechenden Mutanten (3 von 25):** `organschaft18_beispiele` und `einhaltung20_beispiele` prüfen Definitionen ohne gültigen Werkzeug-Mutanten; ihre Handmutanten (unten) brechen sie. `gueltigkeit18_nie_ausgeschlossen` ist ein Allsatz (nie `ausgeschlossen`); die Mutanten von `gueltigkeitInsichgeschaeft18` bricht `gueltigkeit18_wortlaut_und_rechtsprechung`.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `organschaftlicheVertretung18` (zwei Handmutanten: Geschäftsführer und Generalversammlung je ‚nicht geregelt‘), `einhaltungspflichtWortlaut20` (Vertrag und Beschluss ‚nicht geregelt‘; Anordnung des Aufsichtsrats immer `besteht`), `wirkungGegenDritteWortlaut20` (Beschränkung ‚nicht geregelt‘; keine Beschränkung `ausgeschlossen`): alle sechs getötet (`organschaft18_beispiele`, `einhaltung20_beispiele`, `wirkung20_wortlaut`).
* **Definitionen ohne Killer:** keine.
* **Nachlauf nach der Zusammenführung (19. Dezember 2026, `-j 2`, `--def zeichnungsbefugt18`, Verzeichnis `~/scratch/mut/gmbhg/p2final/v18`):** `zeichnungsbefugt18` gibt jetzt einen `Ausgang` (Geschäftsführer `besteht`, mit Prokurist je nach Vertrag `besteht` oder `ausgeschlossen`, sonst ‚nicht geregelt‘). 3 Mutanten, 3 gültig, 3 getötet.

## Nicht modelliert

Nicht abgebildet sind die Wissenszurechnung (RS0009172), der faktische Geschäftsführer (RS0126308), die Pflichten und die Haftung des Geschäftsführers (RS0059774, RS0059975, RS0028637; § 25), die GmbH & Co KG (RS0119188), die Firmenbuchpublizität (RS0059690), das Firmenbuchverfahren (RS0005933), der Vertragspartner bei nicht bestehender Gesellschaft (RS0019612, RS0019573), das Wechselrecht (RS0112369), die Zustimmung der Gesellschafter nach § 35 (RS0122187), die Geschäftsverteilung (RS0023840) und die Anstellung (RS0059405). Die Beweislast bei abgekürzter Firma (RS0014561) ist nicht modelliert. Der Verweis in § 18 Abs 3 auf § 48 Abs 2 UGB ist im Merkmal ‚zur Mitzeichnung berechtigt‘ des Prokuristen abgebildet; die Prokura selbst rechnet das Modul nicht.

Alle Stellen der §§ 18 bis 20 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 20 GmbHG, OGH RS0059910, RS0112611, RS0016736, RS0016733, RS0026587, RS0130392, RS0059832 | `vertretung18_monoton`, `ermaechtigung18_rechtsprechung`, `gueltigkeit18_nie_ausgeschlossen`, `gebunden19_gleichgueltig`, `einhaltung20_rechtsprechung`, `wirkung20_missbrauch`, `organe_abgleich18_gesamt`, `organe_abweichung18`, `organe_abgleich20`

namespace AustrianLawLean.GmbHG.Vertretung18

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vertreter der Gesellschaft (§ 18 Abs 1) -/

/-- Wer eine Erklärung für die Gesellschaft abgibt. -/
inductive Handelnder18 where
  /-- Ein Geschäftsführer (oder die Geschäftsführer gemeinsam). -/
  | geschaeftsfuehrer
  /-- Die Generalversammlung (die Gesellschafter als Organ). -/
  | generalversammlung
  /-- Jemand anderer (Prokurist, Bevollmächtigter, Dritter). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 18 Abs 1:** Die Gesellschaft wird durch die Geschäftsführer gerichtlich und außergerichtlich vertreten: Für einen Geschäftsführer `besteht` die organschaftliche Vertretung (gerichtlich wie außergerichtlich; das Modell unterscheidet die beiden nicht, der Text gibt beiden dieselbe Folge). Für die Generalversammlung ist sie `ausgeschlossen`: Der Text nennt nur die Geschäftsführer, und nach OGH RS0059755 ist eine Willenserklärung der Generalversammlung »mangels Abgabe der Willenserklärung durch ein hiezu befugtes Organ wirkungslos«. Für andere Personen (Prokura, Vollmacht) regelt Abs 1 nichts (‚nicht geregelt‘). Wie viele Geschäftsführer mitwirken müssen, sagt Abs 2 (`wirksamVertreten18`).
    * @key p18/abs1 -/
def organschaftlicheVertretung18 (h : Handelnder18) : Ausgang :=
  match h with
  | .geschaeftsfuehrer => .besteht
  | .generalversammlung => .ausgeschlossen
  | .anderer => .nichtGeregelt

/-! ## Gesamtvertretung und Abweichungen im Gesellschaftsvertrag (§ 18 Abs 2 und 3) -/

/-- Die Vertretungsregel, die der Gesellschaftsvertrag bestimmt (§ 18 Abs 2 Satz 1: ‚wenn im Gesellschaftsvertrage nicht etwas anderes bestimmt ist‘; Abs 3). -/
inductive Vertretungsregel18 where
  /-- Der Vertrag bestimmt nichts anderes: Mitwirkung sämtlicher Geschäftsführer (Abs 2 Satz 1). -/
  | gesetzlich
  /-- Der Vertrag bestimmt, dass jeder Geschäftsführer allein vertritt. -/
  | einzeln
  /-- Der Vertrag bestimmt, dass `n` Geschäftsführer gemeinsam vertreten. -/
  | gemeinsam (n : Nat)
  /-- Abs 3: ein Geschäftsführer in Gemeinschaft mit einem Prokuristen, der zur Mitzeichnung der Firma berechtigt ist. -/
  | mitProkurist
  deriving DecidableEq, Repr

/-- Ein Vertretungsakt: wie viele Geschäftsführer die Gesellschaft hat, wie viele an der Erklärung mitwirken, ob ein Prokurist mitwirkt und ob er zur Mitzeichnung der Firma berechtigt ist (§ 48 Abs 2 UGB). Keine Voreinstellungen. -/
structure Vertretungsakt18 where
  anzahlGeschaeftsfuehrer : Nat
  mitwirkendeGeschaeftsfuehrer : Nat
  prokuristWirktMit : Bool
  prokuristZurMitzeichnungBerechtigt : Bool
  deriving DecidableEq, Repr

/-- **§ 18 Abs 2 Satz 1 und Abs 3 nach dem Wortlaut:** Ist die Gesellschaft durch den Akt wirksam (aktiv) vertreten?
    * Mehr mitwirkende als vorhandene Geschäftsführer ist eine unmögliche Eingabe: `none` (`vertretung18_unmoeglich`).
    * Ohne Geschäftsführer regelt § 18 die Vertretung nicht (‚nicht geregelt‘; Notgeschäftsführer nach § 15a).
    * Gesetzliche Regel: Es bedarf der Mitwirkung sämtlicher Geschäftsführer; fehlt einer, ist die Vertretung `ausgeschlossen`, wirken alle mit, `besteht` sie (Abs 1 mit Abs 2).
    * Vertrag bestimmt Einzelvertretung: ein mitwirkender Geschäftsführer genügt.
    * Vertrag bestimmt `n` gemeinsam: mindestens `n` müssen mitwirken; verlangt der Vertrag keinen oder mehr als vorhanden sind, sagt § 18 nicht, was gilt (‚nicht geregelt‘).
    * Abs 3 (‚kann, wenn mehrere Geschäftsführer vorhanden sind‘): Bei weniger als zwei Geschäftsführern trägt Abs 3 die Regel nicht (‚nicht geregelt‘). Sonst `besteht` die Vertretung, wenn mindestens ein Geschäftsführer mit einem zur Mitzeichnung berechtigten Prokuristen mitwirkt. Wirken alle Geschäftsführer ohne Prokuristen mit, ist ‚nicht geregelt‘, ob der Vertrag daneben die Gesamtvertretung aller lässt (‚auch‘; Auslegung des Vertrags). Sonst `ausgeschlossen`.
    Die Form der Zeichnung (Abs 2 Satz 2, `zeichnungFormgerecht18`) ist keine Voraussetzung (Ordnungsvorschrift, OGH RS0014561).
    * @key p18/abs2/satz1
    * @key p18/abs3 -/
def wirksamVertreten18 (r : Vertretungsregel18) (a : Vertretungsakt18) : Option Ausgang :=
  let n := a.anzahlGeschaeftsfuehrer
  let m := a.mitwirkendeGeschaeftsfuehrer
  if n < m then none
  else if n = 0 then some .nichtGeregelt
  else some <|
    match r with
    | .gesetzlich => if m = n then .besteht else .ausgeschlossen
    | .einzeln => if 0 < m then .besteht else .ausgeschlossen
    | .gemeinsam k => if k = 0 ∨ n < k then .nichtGeregelt else if k ≤ m then .besteht else .ausgeschlossen
    | .mitProkurist =>
      if n < 2 then .nichtGeregelt
      else if 0 < m ∧ a.prokuristWirktMit ∧ a.prokuristZurMitzeichnungBerechtigt then .besteht
      else if m = n then .nichtGeregelt
      else .ausgeschlossen

/-- **§ 18 Abs 2 Satz 1 mit OGH RS0059910, RS0059734 und RS0019398:** Ein Gesamtgeschäftsführer kann von den übrigen (vorher oder nachträglich, ausdrücklich oder konkludent) ermächtigt werden, die Erklärung mit Wirkung für alle abzugeben (RS0059910: »In analoger Anwendung von § 125 Abs 2 zweiter Satz, § 150 Abs 2 erster Satz HGB, § 71 Abs 2 zweiter Satz und § 210 Abs 2 dritter Satz AktG kann ein Gesamtgeschäftsführer vorher oder nachträglich, ausdrücklich oder auch bloß konkludent durch den oder die übrigen Geschäftsführer ermächtigt werden, die Erklärung mit Wirkung für alle abzugeben, womit dem Handelnden organschaftliche Einzelvertretungsmacht eingeräumt wird.«). Wo der Wortlaut (`wirksamVertreten18`) bei gesetzlicher oder vertraglicher Gesamtvertretung `ausgeschlossen` gibt und mindestens ein Geschäftsführer handelt, entscheidet die Wertung, ob die übrigen ermächtigt haben: `ja` `besteht`, `nein` `ausgeschlossen`, `offen` `offen`. Die gemischte Gesamtvertretung mit Prokurist nennen die Rechtssätze nicht; dort bleibt es beim Wortlaut.
    * @key p18/abs2/satz1 -/
def wirksamVertretenMitErmaechtigung18 (r : Vertretungsregel18) (a : Vertretungsakt18) (ermaechtigtDurchDieUebrigen : Wertung) : Option Ausgang :=
  match wirksamVertreten18 r a with
  | some .ausgeschlossen =>
    match r with
    | .gesetzlich | .gemeinsam _ =>
      if 0 < a.mitwirkendeGeschaeftsfuehrer then
        some (match ermaechtigtDurchDieUebrigen with
          | .ja => .besteht
          | .nein => .ausgeschlossen
          | .offen => .offen)
      else some .ausgeschlossen
    | _ => some .ausgeschlossen
  | x => x

/-- **§ 18 Abs 2 Satz 2:** Die Zeichnung geschieht in der Weise, dass die Zeichnenden zu der Firma der Gesellschaft ihre Unterschrift hinzufügen: formgerecht, wenn beides vorliegt. Eine Folge der Abweichung nennt der Text nicht; nach OGH RS0014561 ist die Vorschrift »zwar nur eine Ordnungsvorschrift«. Deshalb ist die Form keine Voraussetzung von `wirksamVertreten18` (keine notwendige Bedingung, kein Ausschlussgrund).
    * @key p18/abs2/satz2 -/
def zeichnungFormgerecht18 (firmaDerGesellschaft unterschriftHinzugefuegt : Bool) : Bool :=
  firmaDerGesellschaft && unterschriftHinzugefuegt

/-! ## Passivvertretung (§ 18 Abs 4) -/

/-- **§ 18 Abs 4:** Die Abgabe einer Erklärung und die Zustellung an die Gesellschaft geschieht mit rechtlicher Wirkung an jede Person, die zu zeichnen oder mitzuzeichnen befugt ist: `besteht` für eine solche Person (auch für jeden einzelnen Gesamtgeschäftsführer und den mitzeichnungsberechtigten Prokuristen des Abs 3), sonst ‚nicht geregelt‘ (der Zugang kann sich aus anderen Regeln ergeben).
    * @key p18/abs4 -/
def passivvertretung18 (zuZeichnenOderMitzuzeichnenBefugt : Bool) : Ausgang :=
  if zuZeichnenOderMitzuzeichnenBefugt then .besteht else .nichtGeregelt

/-- Ob ein Geschäftsführer oder Prokurist nach der Vertretungsregel zu zeichnen oder mitzuzeichnen befugt ist (Abs 2 und 3): jeder Geschäftsführer (bei Gesamtvertretung zur Mitzeichnung); ein Prokurist, wenn die Regel des Abs 3 gilt und er zur Mitzeichnung der Firma berechtigt ist (`besteht`), ohne diese Berechtigung `ausgeschlossen`. Für einen Prokuristen außerhalb von Abs 3 sagt § 18 nichts: ‚nicht geregelt‘.
    * @key p18/abs4 -/
def zeichnungsbefugt18 (r : Vertretungsregel18) (istGeschaeftsfuehrer prokuristZurMitzeichnungBerechtigt : Bool) : Ausgang :=
  if istGeschaeftsfuehrer then .besteht
  else match r with
    | .mitProkurist => if prokuristZurMitzeichnungBerechtigt then .besteht else .ausgeschlossen
    | _ => .nichtGeregelt

/-! ## Insichgeschäfte des Alleingesellschafters (§ 18 Abs 5 und 6) -/

/-- Ein Rechtsgeschäft zwischen einem Gesellschafter und der Gesellschaft, das er zugleich für die Gesellschaft abschließt. Keine Voreinstellungen.
    * `imEigenenNamen`: Der Gesellschafter schließt im eigenen Namen ab (`false`: Doppelvertretung, er handelt auf der anderen Seite für einen Dritten).
    * `gewoehnlicherGeschaeftsbetrieb`, `geschaeftsueblicheBedingungen`: die zwei Merkmale des Abs 6 (Wertungen). -/
structure Insichgeschaeft18 where
  einzigerGesellschafter : Bool
  imEigenenNamen : Bool
  gewoehnlicherGeschaeftsbetrieb : Wertung
  geschaeftsueblicheBedingungen : Wertung
  deriving DecidableEq, Repr

/-- **§ 18 Abs 5 Satz 1 (Tatbestand):** Rechtsgeschäfte, die der einzige Gesellschafter sowohl im eigenen Namen als auch im Namen der Gesellschaft abschließt. Die Doppelvertretung erfasst der Wortlaut nicht (bestätigt durch OGH RS0112611: »Der Gesetzeswortlaut erfaßt nur die vom Gesellschafter im eigenen Namen mit der Gesellschaft abgeschlossenen Geschäfte.«).
    * @key p18/abs5/satz1 -/
def abs5Anwendbar18 (g : Insichgeschaeft18) : Bool :=
  g.einzigerGesellschafter && g.imEigenenNamen

/-- **§ 18 Abs 5 Satz 1 und Abs 6:** Ist über das Geschäft eine Urkunde zu errichten? Außerhalb des Tatbestands ‚nicht geregelt‘. Sonst `besteht` die Pflicht, außer das Geschäft gehört zum gewöhnlichen Geschäftsbetrieb und wird zu geschäftsüblichen Bedingungen abgeschlossen (Abs 6: beides, dann `ausgeschlossen`); steht eines der Merkmale nicht fest und keines ist feststehend verneint, `offen`.
    * @key p18/abs5/satz1
    * @key p18/abs6 -/
def urkundenpflicht18 (g : Insichgeschaeft18) : Ausgang :=
  if !abs5Anwendbar18 g then .nichtGeregelt
  else match Wertung.und g.gewoehnlicherGeschaeftsbetrieb g.geschaeftsueblicheBedingungen with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Die errichtete Urkunde (Abs 5). Keine Voreinstellungen.
    * `unverzueglich`: ob sie unverzüglich errichtet wurde (Wertung; der Text nennt keine Zahl von Tagen);
    * `aenderungenUndZweifelAusgeschlossen`: ob vorgesorgt ist, dass nachträgliche Änderungen des Inhalts und Zweifel über den Zeitpunkt des Abschlusses ausgeschlossen sind (Satz 2, Wertung). -/
structure Urkunde18 where
  errichtet : Bool
  unverzueglich : Wertung
  aenderungenUndZweifelAusgeschlossen : Wertung
  deriving DecidableEq, Repr

/-- **§ 18 Abs 5 Satz 1 und Satz 2 erster Halbsatz:** Genügt die Urkunde der Pflicht? Nicht errichtet: `nein`. Errichtet: unverzüglich und mit Vorsorge gegen Änderungen und Zweifel über den Zeitpunkt (beide Wertungen, Kleene-‚und‘). Ob ein gerichtliches Protokoll genügt, sagt der Text nicht; nach OGH RS0124489 erfüllt es als öffentliche Urkunde den Zweck (im Modell eine errichtete Urkunde).
    * @key p18/abs5/satz1
    * @key p18/abs5/satz2 -/
def urkundeGenuegt18 (u : Urkunde18) : Wertung :=
  if u.errichtet then Wertung.und u.unverzueglich u.aenderungenUndZweifelAusgeschlossen else .nein

/-- **§ 18 Abs 5 Satz 2 zweiter Halbsatz:** Die Bestellung eines Kurators ist nicht erforderlich: Für ein Geschäft im Tatbestand des Abs 5 ist das Erfordernis eines Kurators `ausgeschlossen`; außerhalb ‚nicht geregelt‘.
    * @key p18/abs5/satz2 -/
def kuratorErforderlich18 (g : Insichgeschaeft18) : Ausgang :=
  if abs5Anwendbar18 g then .ausgeschlossen else .nichtGeregelt

/-- **Gültigkeit des Insichgeschäfts (§ 18 Abs 5 und 6, zwei Sichten):** Der Wortlaut nennt keine Folge für die Gültigkeit, weder für die errichtete noch für die fehlende Urkunde: ‚nicht geregelt‘ (`nachRechtsprechung = false`; eine Ordnungsvorschrift ohne genannte Rechtsfolge ist kein Ausschlussgrund). Nach OGH RS0112611 ist die Gültigkeit eines außergewöhnlichen Insichgeschäfts des Alleingesellschafters »nicht anzuzweifeln ist, wenn hierüber unverzüglich eine Urkunde errichtet wurde« (`nachRechtsprechung = true`): `besteht`, wenn die Urkunde errichtet und unverzüglich ist; fehlt sie oder ist sie verspätet, sagt auch der Rechtssatz nichts (‚nicht geregelt‘, kein Umkehrschluss). Gewöhnliche Geschäfte nach Abs 6 nennt der Rechtssatz nicht (‚nicht geregelt‘); ist offen, ob Abs 6 greift, ist ein `besteht` nur `offen`.
    * @key p18/abs5/satz1
    * @key p18/abs6 -/
def gueltigkeitInsichgeschaeft18 (nachRechtsprechung : Bool) (g : Insichgeschaeft18) (u : Urkunde18) : Ausgang :=
  if !nachRechtsprechung || !abs5Anwendbar18 g then .nichtGeregelt
  else
    let rs := folgeWenn (Wertung.und (Wertung.ofBool u.errichtet) u.unverzueglich)
    match urkundenpflicht18 g with
    | .ausgeschlossen => .nichtGeregelt
    | .offen => if rs = .besteht then .offen else rs
    | _ => rs

/-! ## Wirkung der Geschäfte (§ 19) -/

/-- **§ 19:** Die Gesellschaft wird durch die von den Geschäftsführern in ihrem Namen geschlossenen Rechtsgeschäfte berechtigt und verpflichtet; gleichgültig, ob ausdrücklich in ihrem Namen oder ob die Umstände ergeben, dass das Geschäft nach dem Willen der Beteiligten für sie geschlossen werden sollte. Eingaben: `vertretung`, ob die Geschäftsführer die Gesellschaft wirksam vertreten haben (`wirksamVertreten18`), und das Handeln in ihrem Namen (ausdrücklich oder nach den Umständen, Wertung).
    * Vertretung `besteht`: Gebunden, wenn in ihrem Namen gehandelt (`besteht`); feststehend nicht in ihrem Namen: ‚nicht geregelt‘ (§ 19 sagt nicht, wen das Geschäft dann trifft); offen: `offen`.
    * Vertretung `ausgeschlossen` (etwa fehlende Mitwirkung eines Gesamtgeschäftsführers): `ausgeschlossen`; § 19 erfasst nur Geschäfte ‚von den Geschäftsführern‘, und nach OGH RS0020436 kann das Verhalten des allein Handelnden »der Gesellschaft in keiner Weise zugerechnet werden«.
    * Vertretung `offen`: `offen`, außer der Name steht feststehend nicht fest (dann ‚nicht geregelt‘); Vertretung ‚nicht geregelt‘: ‚nicht geregelt‘.
    * @key p19/t1 -/
def gesellschaftGebunden19 (vertretung : Ausgang) (ausdruecklichImNamen : Bool) (umstaendeErgebenWillen : Wertung) : Ausgang :=
  let imNamen : Wertung := if ausdruecklichImNamen then .ja else umstaendeErgebenWillen
  match vertretung with
  | .besteht => folgeWenn imNamen
  | .ausgeschlossen => .ausgeschlossen
  | .offen => if imNamen = .nein then .nichtGeregelt else .offen
  | .nichtGeregelt => .nichtGeregelt

/-- **§ 18 Abs 2 mit § 19:** Wird die Gesellschaft durch den Akt gebunden? `none` bei unmöglicher Eingabe (wie `wirksamVertreten18`).
    * @key p19/t1 -/
def gebundenDurchAkt19 (r : Vertretungsregel18) (a : Vertretungsakt18) (ausdruecklichImNamen : Bool) (umstaendeErgebenWillen : Wertung) : Option Ausgang :=
  (wirksamVertreten18 r a).map (fun v => gesellschaftGebunden19 v ausdruecklichImNamen umstaendeErgebenWillen)

/-! ## Beschränkungen der Vertretungsbefugnis (§ 20) -/

/-- Woher eine Beschränkung des Umfangs der Vertretungsbefugnis stammt (§ 20 Abs 1). -/
inductive Quelle20 where
  | gesellschaftsvertrag
  | gesellschafterbeschluss
  | anordnungDesAufsichtsrats
  | andere
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1 nach dem Wortlaut:** Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, alle Beschränkungen einzuhalten, die im Gesellschaftsvertrag, durch Beschluss der Gesellschafter oder in einer für sie verbindlichen Anordnung des Aufsichtsrats festgesetzt sind: `besteht` für Vertrag und Beschluss; für die Anordnung des Aufsichtsrats nach der Wertung, ob sie für die Geschäftsführer verbindlich ist (`folgeWenn`); für andere Quellen ‚nicht geregelt‘.
    * @key p20/abs1 -/
def einhaltungspflichtWortlaut20 (q : Quelle20) (anordnungVerbindlich : Wertung) : Ausgang :=
  match q with
  | .gesellschaftsvertrag | .gesellschafterbeschluss => .besteht
  | .anordnungDesAufsichtsrats => folgeWenn anordnungVerbindlich
  | .andere => .nichtGeregelt

/-- **§ 20 Abs 1 mit der Rechtsprechung:** wie `einhaltungspflichtWortlaut20`, aber
    * eine Vereinbarung, die den Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausschließt, ist unwirksam (OGH RS0059832: »Eine Vereinbarung, durch die ein Geschäftsführer von jeder Mitwirkung an der Geschäftsführung ausgeschlossen würde, ist unwirksam.«): Pflicht `ausgeschlossen` (für Vertrag, Beschluss und Anordnung);
    * ein absolut nichtiger Gesellschafterbeschluss (etwa wegen Strafgesetzwidrigkeit) ist nicht verbindlich (OGH RS0130392: »Bei Weisungen (Gesellschafterbeschlüssen), die ‑ etwa wegen Strafgesetzwidrigkeit ‑ (absolut) nichtig (und nicht bloß im Sinn des § 41 GmbHG anfechtbar) sind, ist dies nicht der Fall.«): Pflicht `ausgeschlossen`.
    * @key p20/abs1 -/
def einhaltungspflicht20 (q : Quelle20) (anordnungVerbindlich : Wertung) (beschlussAbsolutNichtig entziehtJedeGeschaeftsfuehrung : Bool) : Ausgang :=
  match q with
  | .andere => .nichtGeregelt
  | _ =>
    if entziehtJedeGeschaeftsfuehrung then .ausgeschlossen
    else if beschlussAbsolutNichtig && q == .gesellschafterbeschluss then .ausgeschlossen
    else einhaltungspflichtWortlaut20 q anordnungVerbindlich

/-- Die Art einer Beschränkung (§ 20 Abs 2 Satz 2: ‚insbesondere‘). Die fünf Fälle des Satzes 2 sind Beschränkungen der Vertretungsbefugnis; bei einer sonstigen Abrede ist das eine Wertung.
    * @key p20/abs2/satz2 -/
inductive Beschraenkungsart20 where
  /-- Die Vertretung soll sich nur auf gewisse Geschäfte oder Arten von Geschäften erstrecken. -/
  | gewisseGeschaefte
  /-- Sie soll nur unter gewissen Umständen stattfinden. -/
  | gewisseUmstaende
  /-- Sie soll nur für eine gewisse Zeit stattfinden. -/
  | gewisseZeit
  /-- Sie soll nur an einzelnen Orten stattfinden. -/
  | einzelneOrte
  /-- Für einzelne Geschäfte wird die Zustimmung der Gesellschafter, des Aufsichtsrats oder eines anderen Organs gefordert. -/
  | zustimmungEinesOrgans
  /-- Eine andere Abrede; ob sie eine Beschränkung der Vertretungsbefugnis ist, ist Wertung. -/
  | sonstige (istBeschraenkungDerVertretungsbefugnis : Wertung)
  deriving DecidableEq, Repr

/-- Ist die Abrede eine Beschränkung der Vertretungsbefugnis? Die Fälle des Satzes 2 `ja`, sonst die Wertung.
    * @key p20/abs2/satz2 -/
def istBeschraenkung20 : Beschraenkungsart20 → Wertung
  | .sonstige w => w
  | _ => .ja

/-- **§ 20 Abs 2 nach dem Wortlaut:** Gegen dritte Personen hat eine Beschränkung der Vertretungsbefugnis keine rechtliche Wirkung: Wirkung `ausgeschlossen` für jede Beschränkung (Satz 1), insbesondere für die Fälle des Satzes 2; ist die Abrede keine Beschränkung der Vertretungsbefugnis, sagt Abs 2 nichts (‚nicht geregelt‘); ist das offen, `offen`. Die Kenntnis des Dritten von der Beschränkung spielt keine Rolle (der Text nennt sie nicht; OGH RS0026587: »ohne Rücksicht auf eine etwaige Kenntnis des Dritten«).
    * @key p20/abs2/satz1
    * @key p20/abs2/satz2 -/
def wirkungGegenDritteWortlaut20 (art : Beschraenkungsart20) : Ausgang :=
  match istBeschraenkung20 art with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 20 Abs 2 mit der Rechtsprechung zum Missbrauch der Vertretungsmacht:**
    * Bei Kollusion (absichtliches Zusammenwirken von Geschäftsführer und Drittem zum Nachteil der Gesellschaft) entfällt die Vertretungsmacht (OGH RS0016736: »Bei Kollusion entfällt die Vertretungsmacht, ist also der Vertretungsakt unwirksam.«): Die Beschränkung wirkt gegen den Dritten (`besteht`).
    * Bei erkanntem Missbrauch (`missbrauchErkannt`: der Dritte wusste, dass der Geschäftsführer seine Pflichten im Innenverhältnis überschritt, oder es musste sich ihm geradezu aufdrängen; Schädigungsvorsatz ist nicht nötig) `besteht`: Der Vertrag ist schwebend unwirksam, die Gesellschaft kann ihn genehmigen (OGH 6Ob35/19v, 9ObA32/20a). Das gilt auch, wenn die Kollusion offen ist.
    * Ohne Kollusion und ohne erkannten Missbrauch: wie der Wortlaut (`ausgeschlossen`). Sonst `offen`.
    Keine Beschränkung (`istBeschraenkung20` `nein`): ‚nicht geregelt‘; offen: `offen`.
    * @key p20/abs2/satz1 -/
def wirkungGegenDritte20 (art : Beschraenkungsart20) (kollusion missbrauchErkannt : Wertung) : Ausgang :=
  match istBeschraenkung20 art with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    match kollusion, missbrauchErkannt with
    | .ja, _ => .besteht
    | _, .ja => .besteht
    | .nein, .nein => .ausgeschlossen
    | _, _ => .offen

/-! ## Sätze zu § 18 -/

/-- Zwei Geschäftsführer, `m` wirken mit, ohne Prokuristen. -/
def beispielZwei18 (m : Nat) : Vertretungsakt18 :=
  { anzahlGeschaeftsfuehrer := 2, mitwirkendeGeschaeftsfuehrer := m, prokuristWirktMit := false, prokuristZurMitzeichnungBerechtigt := false }

/-- § 18 Abs 1: Geschäftsführer vertreten, die Generalversammlung nicht (RS0059755), andere regelt Abs 1 nicht. -/
theorem organschaft18_beispiele :
    organschaftlicheVertretung18 .geschaeftsfuehrer = .besteht ∧
    organschaftlicheVertretung18 .generalversammlung = .ausgeschlossen ∧
    organschaftlicheVertretung18 .anderer = .nichtGeregelt := by decide

/-- **Gesamtvertretung ist die gesetzliche Regel (§ 18 Abs 2 Satz 1), Grenze an der Zahl der Mitwirkenden:** Bei drei Geschäftsführern genügen zwei nicht, drei schon; vier sind unmöglich (`none`). Bei einem einzigen Geschäftsführer genügt er allein. Ohne Geschäftsführer ‚nicht geregelt‘. -/
theorem gesamtvertretung18_grenze :
    wirksamVertreten18 .gesetzlich ⟨3, 2, false, false⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 .gesetzlich ⟨3, 3, false, false⟩ = some .besteht ∧
    wirksamVertreten18 .gesetzlich ⟨3, 4, false, false⟩ = none ∧
    wirksamVertreten18 .gesetzlich ⟨1, 1, false, false⟩ = some .besteht ∧
    wirksamVertreten18 .gesetzlich ⟨1, 0, false, false⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 .gesetzlich ⟨0, 0, false, false⟩ = some .nichtGeregelt := by decide

/-- § 18 Abs 2 Satz 1 (anderes im Vertrag) und Abs 3: Einzelvertretung, „zwei gemeinsam“ an der Grenze, gemischte Gesamtvertretung mit Prokurist (nur bei mehreren Geschäftsführern und mit Mitzeichnungsrecht). -/
theorem vertragsregel18_beispiele :
    wirksamVertreten18 .einzeln (beispielZwei18 1) = some .besteht ∧
    wirksamVertreten18 .einzeln (beispielZwei18 0) = some .ausgeschlossen ∧
    wirksamVertreten18 (.gemeinsam 2) ⟨3, 1, false, false⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 (.gemeinsam 2) ⟨3, 2, false, false⟩ = some .besteht ∧
    wirksamVertreten18 (.gemeinsam 3) (beispielZwei18 2) = some .nichtGeregelt ∧
    wirksamVertreten18 (.gemeinsam 0) (beispielZwei18 1) = some .nichtGeregelt ∧
    wirksamVertreten18 .mitProkurist ⟨2, 1, true, true⟩ = some .besteht ∧
    wirksamVertreten18 .mitProkurist ⟨2, 1, true, false⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 .mitProkurist ⟨2, 1, false, true⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 .mitProkurist ⟨2, 0, true, true⟩ = some .ausgeschlossen ∧
    wirksamVertreten18 .mitProkurist ⟨2, 2, false, false⟩ = some .nichtGeregelt ∧
    wirksamVertreten18 .mitProkurist ⟨1, 1, true, true⟩ = some .nichtGeregelt := by decide

/-- **Satz (unmögliche Eingabe):** Wirken mehr Geschäftsführer mit, als es gibt, liefert das Modell kein Ergebnis, für jede Vertretungsregel. -/
theorem vertretung18_unmoeglich (r : Vertretungsregel18) (a : Vertretungsakt18)
    (h : a.anzahlGeschaeftsfuehrer < a.mitwirkendeGeschaeftsfuehrer) : wirksamVertreten18 r a = none := by
  simp [wirksamVertreten18, h]

/-- **Satz (mehr Mitwirkende schaden nie):** Ist die Gesellschaft mit `m` mitwirkenden Geschäftsführern wirksam vertreten, so auch mit `m'` zwischen `m` und der Zahl der Geschäftsführer, bei jeder Regel und sonst gleichem Akt. -/
theorem vertretung18_monoton (r : Vertretungsregel18) (a : Vertretungsakt18) (m' : Nat)
    (h1 : a.mitwirkendeGeschaeftsfuehrer ≤ m') (h2 : m' ≤ a.anzahlGeschaeftsfuehrer)
    (hv : wirksamVertreten18 r a = some .besteht) :
    wirksamVertreten18 r { a with mitwirkendeGeschaeftsfuehrer := m' } = some .besteht := by
  obtain ⟨n, m, p, q⟩ := a
  simp only at h1 h2 ⊢
  have hnm' : ¬ n < m' := by omega
  have hnm : ¬ n < m := by omega
  by_cases hn : n = 0
  · simp [wirksamVertreten18, hn] at hv
  · cases r with
    | gesetzlich =>
      by_cases hm : m = n
      · simp [wirksamVertreten18, hn, show m' = n by omega]
      · simp [wirksamVertreten18, hnm, hn, hm] at hv
    | einzeln =>
      by_cases hm : 0 < m
      · simp [wirksamVertreten18, hnm', hn, show 0 < m' by omega]
      · simp [wirksamVertreten18, hnm, hn, hm] at hv
    | gemeinsam k =>
      by_cases hk : k = 0 ∨ n < k
      · simp [wirksamVertreten18, hnm, hn, hk] at hv
      · by_cases hkm : k ≤ m
        · simp [wirksamVertreten18, hnm', hn, hk, show k ≤ m' by omega]
        · simp [wirksamVertreten18, hnm, hn, hk, hkm] at hv
    | mitProkurist =>
      by_cases h2n : n < 2
      · simp [wirksamVertreten18, hnm, hn, h2n] at hv
      · by_cases hc : 0 < m ∧ p = true ∧ q = true
        · simp [wirksamVertreten18, hnm', hn, h2n, show 0 < m' by omega, hc.2.1, hc.2.2]
        · by_cases hmn : m = n
          · subst hmn
            simp [wirksamVertreten18, hn, h2n] at hv
            exact absurd hv hc
          · simp [wirksamVertreten18, hnm, hn, h2n, hc, hmn] at hv

/-- **Satz (Ohne Ermächtigung wie der Wortlaut):** Steht fest, dass die übrigen Geschäftsführer nicht ermächtigt haben, rechnet die Sicht nach RS0059910 wie der Wortlaut, für alle Eingaben. -/
theorem ermaechtigung18_nein_wie_wortlaut (r : Vertretungsregel18) (a : Vertretungsakt18) :
    wirksamVertretenMitErmaechtigung18 r a .nein = wirksamVertreten18 r a := by
  unfold wirksamVertretenMitErmaechtigung18
  split
  · rename_i h
    rw [h]
    cases r <;> simp
  · rfl

/-- **Wortlaut und Rechtsprechung (§ 18 Abs 2 Satz 1, RS0059910):** Von zwei Gesamtgeschäftsführern handelt einer allein: nach dem Wortlaut `ausgeschlossen`, mit Ermächtigung durch den anderen `besteht`, bei offener Ermächtigung `offen`. Handelt keiner, hilft keine Ermächtigung; bei Einzelvertretung ändert sie nichts. -/
theorem ermaechtigung18_rechtsprechung :
    wirksamVertreten18 .gesetzlich (beispielZwei18 1) = some .ausgeschlossen ∧
    wirksamVertretenMitErmaechtigung18 .gesetzlich (beispielZwei18 1) .ja = some .besteht ∧
    wirksamVertretenMitErmaechtigung18 .gesetzlich (beispielZwei18 1) .offen = some .offen ∧
    wirksamVertretenMitErmaechtigung18 (.gemeinsam 2) ⟨3, 1, false, false⟩ .ja = some .besteht ∧
    wirksamVertretenMitErmaechtigung18 .gesetzlich (beispielZwei18 0) .ja = some .ausgeschlossen ∧
    wirksamVertretenMitErmaechtigung18 .mitProkurist ⟨2, 1, false, false⟩ .ja = some .ausgeschlossen ∧
    wirksamVertretenMitErmaechtigung18 .einzeln (beispielZwei18 1) .offen = some .besteht ∧
    wirksamVertretenMitErmaechtigung18 .gesetzlich (beispielZwei18 3) .ja = none := by decide

/-- § 18 Abs 2 Satz 2: formgerecht nur mit Firma und Unterschrift. -/
theorem zeichnung18_beispiele :
    zeichnungFormgerecht18 true true = true ∧ zeichnungFormgerecht18 true false = false ∧
    zeichnungFormgerecht18 false true = false := by decide

/-- **Passivvertretung genügt einer, aktiv nicht (§ 18 Abs 2 und 4):** Bei zwei Gesamtgeschäftsführern vertritt einer allein die Gesellschaft nicht aktiv, aber eine Erklärung an ihn wirkt gegen die Gesellschaft; ebenso an den mitzeichnungsberechtigten Prokuristen des Abs 3. Für einen Prokuristen außerhalb von Abs 3 sagt § 18 nichts. -/
theorem passiv18_einer_genuegt :
    wirksamVertreten18 .gesetzlich (beispielZwei18 1) = some .ausgeschlossen ∧
    zeichnungsbefugt18 .gesetzlich true false = .besteht ∧
    passivvertretung18 true = .besteht ∧
    zeichnungsbefugt18 .mitProkurist false true = .besteht ∧
    zeichnungsbefugt18 .mitProkurist false false = .ausgeschlossen ∧
    passivvertretung18 false = .nichtGeregelt ∧
    zeichnungsbefugt18 .gesetzlich false true = .nichtGeregelt := by decide

/-- Der Alleingesellschafter schließt im eigenen Namen ein Geschäft mit seiner Gesellschaft ab, Merkmale des Abs 6 nach Eingabe. -/
def beispielInsich18 (gewoehnlich ueblich : Wertung) : Insichgeschaeft18 :=
  { einzigerGesellschafter := true, imEigenenNamen := true, gewoehnlicherGeschaeftsbetrieb := gewoehnlich, geschaeftsueblicheBedingungen := ueblich }

/-- § 18 Abs 5 und 6: Urkundenpflicht, Ausnahme nur bei beiden Merkmalen, Doppelvertretung und Mehrpersonengesellschaft außerhalb; Kurator nicht erforderlich; Anforderungen an die Urkunde. -/
theorem urkunde18_beispiele :
    urkundenpflicht18 (beispielInsich18 .nein .ja) = .besteht ∧
    urkundenpflicht18 (beispielInsich18 .ja .nein) = .besteht ∧
    urkundenpflicht18 (beispielInsich18 .ja .ja) = .ausgeschlossen ∧
    urkundenpflicht18 (beispielInsich18 .ja .offen) = .offen ∧
    urkundenpflicht18 (beispielInsich18 .offen .nein) = .besteht ∧
    urkundenpflicht18 { beispielInsich18 .nein .nein with imEigenenNamen := false } = .nichtGeregelt ∧
    urkundenpflicht18 { beispielInsich18 .nein .nein with einzigerGesellschafter := false } = .nichtGeregelt ∧
    kuratorErforderlich18 (beispielInsich18 .nein .nein) = .ausgeschlossen ∧
    kuratorErforderlich18 { beispielInsich18 .nein .nein with imEigenenNamen := false } = .nichtGeregelt ∧
    urkundeGenuegt18 ⟨true, .ja, .ja⟩ = .ja ∧ urkundeGenuegt18 ⟨true, .nein, .ja⟩ = .nein ∧
    urkundeGenuegt18 ⟨true, .ja, .nein⟩ = .nein ∧ urkundeGenuegt18 ⟨true, .ja, .offen⟩ = .offen ∧
    urkundeGenuegt18 ⟨false, .ja, .ja⟩ = .nein := by decide

/-- **Wortlaut und Rechtsprechung zur Gültigkeit (§ 18 Abs 5, RS0112611):** Nach dem Wortlaut ist die Gültigkeit für jede Urkunde ‚nicht geregelt‘; nach dem Rechtssatz `besteht` sie bei unverzüglich errichteter Urkunde. Ohne Urkunde oder bei verspäteter Urkunde sagt auch der Rechtssatz nichts (kein `ausgeschlossen`). Gewöhnliche Geschäfte (Abs 6) nennt er nicht; ist Abs 6 offen, bleibt die Gültigkeit offen. -/
theorem gueltigkeit18_wortlaut_und_rechtsprechung :
    gueltigkeitInsichgeschaeft18 false (beispielInsich18 .nein .nein) ⟨true, .ja, .ja⟩ = .nichtGeregelt ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .nein .nein) ⟨true, .ja, .ja⟩ = .besteht ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .nein .nein) ⟨true, .ja, .nein⟩ = .besteht ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .nein .nein) ⟨false, .ja, .ja⟩ = .nichtGeregelt ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .nein .nein) ⟨true, .nein, .ja⟩ = .nichtGeregelt ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .nein .nein) ⟨true, .offen, .ja⟩ = .offen ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .ja .ja) ⟨true, .ja, .ja⟩ = .nichtGeregelt ∧
    gueltigkeitInsichgeschaeft18 true (beispielInsich18 .ja .offen) ⟨true, .ja, .ja⟩ = .offen ∧
    gueltigkeitInsichgeschaeft18 true { beispielInsich18 .nein .nein with imEigenenNamen := false } ⟨true, .ja, .ja⟩ = .nichtGeregelt := by decide

/-- **Satz (Fehlende Urkunde macht nie ungültig):** In keiner der beiden Sichten führt das Fehlen der Urkunde zu `ausgeschlossen`; die Pflicht des Abs 5 ist eine Ordnungsvorschrift ohne genannte Rechtsfolge (für alle Eingaben). -/
theorem gueltigkeit18_nie_ausgeschlossen (s : Bool) (g : Insichgeschaeft18) (u : Urkunde18) :
    gueltigkeitInsichgeschaeft18 s g u ≠ .ausgeschlossen := by
  obtain ⟨e, i, gw, gu⟩ := g
  obtain ⟨er, uv, ae⟩ := u
  cases s <;> cases e <;> cases i <;> cases gw <;> cases gu <;> cases er <;> cases uv <;> cases ae <;> decide

/-! ## Sätze zu § 19 -/

/-- **Satz (§ 19: ausdrücklich oder nach den Umständen ist gleichgültig):** Steht fest, dass die Umstände den Willen ergeben, wirkt das Geschäft wie ein ausdrücklich im Namen der Gesellschaft geschlossenes, für jede Vertretungslage. -/
theorem gebunden19_gleichgueltig (v : Ausgang) (w : Wertung) :
    gesellschaftGebunden19 v true w = gesellschaftGebunden19 v false .ja := by
  cases v <;> rfl

/-- § 19 mit § 18: gebunden bei wirksamer Vertretung in ihrem Namen; nicht gebunden, wenn ein Gesamtgeschäftsführer allein handelt (RS0020436); offen bei offenen Umständen; ‚nicht geregelt‘ ohne Handeln in ihrem Namen. -/
theorem gebunden19_beispiele :
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 2) true .nein = some .besteht ∧
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 2) false .ja = some .besteht ∧
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 2) false .offen = some .offen ∧
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 2) false .nein = some .nichtGeregelt ∧
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 1) true .ja = some .ausgeschlossen ∧
    gebundenDurchAkt19 .gesetzlich (beispielZwei18 3) true .ja = none ∧
    gesellschaftGebunden19 .offen false .offen = .offen ∧
    gesellschaftGebunden19 .offen false .nein = .nichtGeregelt ∧
    gesellschaftGebunden19 .nichtGeregelt true .ja = .nichtGeregelt := by decide

/-! ## Sätze zu § 20 -/

/-- § 20 Abs 1: Vertrag und Beschluss binden, die Anordnung des Aufsichtsrats nur, wenn sie verbindlich ist; andere Quellen regelt Abs 1 nicht. -/
theorem einhaltung20_beispiele :
    einhaltungspflichtWortlaut20 .gesellschaftsvertrag .nein = .besteht ∧
    einhaltungspflichtWortlaut20 .gesellschafterbeschluss .nein = .besteht ∧
    einhaltungspflichtWortlaut20 .anordnungDesAufsichtsrats .ja = .besteht ∧
    einhaltungspflichtWortlaut20 .anordnungDesAufsichtsrats .nein = .nichtGeregelt ∧
    einhaltungspflichtWortlaut20 .anordnungDesAufsichtsrats .offen = .offen ∧
    einhaltungspflichtWortlaut20 .andere .ja = .nichtGeregelt := by decide

/-- **Satz (Rechtsprechung schränkt nur ein):** Ohne absolut nichtigen Beschluss und ohne Entzug jeder Geschäftsführung rechnet die Sicht mit der Rechtsprechung wie der Wortlaut, für alle Eingaben. -/
theorem einhaltung20_wie_wortlaut (q : Quelle20) (w : Wertung) :
    einhaltungspflicht20 q w false false = einhaltungspflichtWortlaut20 q w := by
  cases q <;> rfl

/-- **Wortlaut und Rechtsprechung (§ 20 Abs 1, RS0130392 und RS0059832):** Ein absolut nichtiger Gesellschafterbeschluss bindet nach der Rechtsprechung nicht, nach dem Wortlaut schon; die Nichtigkeit eines Beschlusses berührt eine Beschränkung im Vertrag nicht. Eine Beschränkung, die jede Geschäftsführung entzieht, bindet nach der Rechtsprechung nicht. -/
theorem einhaltung20_rechtsprechung :
    einhaltungspflichtWortlaut20 .gesellschafterbeschluss .nein = .besteht ∧
    einhaltungspflicht20 .gesellschafterbeschluss .nein true false = .ausgeschlossen ∧
    einhaltungspflicht20 .gesellschaftsvertrag .nein true false = .besteht ∧
    einhaltungspflicht20 .gesellschaftsvertrag .nein false true = .ausgeschlossen ∧
    einhaltungspflicht20 .anordnungDesAufsichtsrats .ja false true = .ausgeschlossen ∧
    einhaltungspflicht20 .andere .ja true true = .nichtGeregelt := by decide

/-- **Satz (§ 20 Abs 2 Satz 2: jede genannte Art wirkt nicht gegen Dritte):** Für die fünf Fälle des Satzes 2 hat die Beschränkung nach dem Wortlaut gegen Dritte keine Wirkung; eine sonstige Abrede nur, wenn sie eine Beschränkung der Vertretungsbefugnis ist. -/
theorem wirkung20_wortlaut :
    wirkungGegenDritteWortlaut20 .gewisseGeschaefte = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 .gewisseUmstaende = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 .gewisseZeit = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 .einzelneOrte = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 .zustimmungEinesOrgans = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 (.sonstige .ja) = .ausgeschlossen ∧
    wirkungGegenDritteWortlaut20 (.sonstige .nein) = .nichtGeregelt ∧
    wirkungGegenDritteWortlaut20 (.sonstige .offen) = .offen := by decide

/-- **Satz (Ohne Missbrauch wie der Wortlaut):** Steht fest, dass weder Kollusion noch erkannter Missbrauch vorliegt, rechnet die Sicht mit der Rechtsprechung wie der Wortlaut, für jede Art der Beschränkung. -/
theorem wirkung20_ohne_missbrauch_wie_wortlaut (art : Beschraenkungsart20) :
    wirkungGegenDritte20 art .nein .nein = wirkungGegenDritteWortlaut20 art := by
  cases art with
  | sonstige w => cases w <;> rfl
  | _ => rfl

/-- **Wortlaut und Rechtsprechung (§ 20 Abs 2, 6Ob35/19v, 9ObA32/20a, RS0016736):** Bei Kollusion oder erkanntem Missbrauch wirkt die Beschränkung gegen den Dritten (Wortlaut: keine Wirkung); ist beides nicht festgestellt und eines unbekannt, `offen`. -/
theorem wirkung20_missbrauch :
    wirkungGegenDritteWortlaut20 .zustimmungEinesOrgans = .ausgeschlossen ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .ja .nein = .besteht ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .nein .ja = .besteht ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .offen .ja = .besteht ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .nein .offen = .offen ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .offen .nein = .offen ∧
    wirkungGegenDritte20 .zustimmungEinesOrgans .nein .nein = .ausgeschlossen ∧
    wirkungGegenDritte20 (.sonstige .nein) .ja .ja = .nichtGeregelt ∧
    wirkungGegenDritte20 (.sonstige .offen) .ja .nein = .offen := by decide

/-! ## Abgleich mit `GmbHG.Organe` und `Pruefungen.Gesellschaftsvertrag` -/

/-- **Konsistenz mit `Organe.wirksamVertreten` (gesetzliche Gesamtvertretung):** Gibt es mindestens einen Geschäftsführer und wirken nicht mehr mit, als es gibt, rechnen beide Module gleich (`Organe` `true` heißt hier `besteht`, `false` heißt `ausgeschlossen`), für alle Eingaben. -/
theorem organe_abgleich18_gesamt (n m : Nat) (p q : Bool) (h0 : 0 < n) (h : m ≤ n) :
    wirksamVertreten18 .gesetzlich ⟨n, m, p, q⟩ =
      some (if Organe.wirksamVertreten .gesamt n m p then .besteht else .ausgeschlossen) := by
  have h1 : ¬ n < m := by omega
  have h2 : n ≠ 0 := by omega
  by_cases hm : m = n
  · subst hm; simp [wirksamVertreten18, Organe.wirksamVertreten, h0, h2]
  · have : ¬ n ≤ m := by omega
    simp [wirksamVertreten18, Organe.wirksamVertreten, h1, h2, hm, this]

/-- **Konsistenz mit `Organe.wirksamVertreten` (Einzelvertretung):** ebenso für die Einzelvertretung, für alle Eingaben mit `m ≤ n` und `0 < n`. -/
theorem organe_abgleich18_einzel (n m : Nat) (p q : Bool) (h0 : 0 < n) (h : m ≤ n) :
    wirksamVertreten18 .einzeln ⟨n, m, p, q⟩ =
      some (if Organe.wirksamVertreten .einzel n m p then .besteht else .ausgeschlossen) := by
  have h1 : ¬ n < m := by omega
  have h2 : n ≠ 0 := by omega
  by_cases hm : 0 < m <;> simp [wirksamVertreten18, Organe.wirksamVertreten, h1, h2, hm]

/-- **Abweichungen von `Organe.wirksamVertreten`:** (1) Mehr Mitwirkende als Geschäftsführer: `Organe` `true`, hier `none` (unmögliche Eingabe). (2) Ohne Geschäftsführer: `Organe` `false`, hier ‚nicht geregelt‘. (3) Gemischte Gesamtvertretung, beide Geschäftsführer ohne Prokuristen: `Organe` `false`, hier ‚nicht geregelt‘ (Auslegung des Vertrags). (4) Prokurist ohne Recht zur Mitzeichnung: `Organe` kennt das Merkmal nicht und gibt `true`, hier `ausgeschlossen`. (5) Ermächtigung durch den anderen Gesamtgeschäftsführer (RS0059910): `Organe` `false`, hier mit der Rechtsprechung `besteht`. -/
theorem organe_abweichung18 :
    Organe.wirksamVertreten .gesamt 2 3 false = true ∧ wirksamVertreten18 .gesetzlich (beispielZwei18 3) = none ∧
    Organe.wirksamVertreten .einzel 2 3 false = true ∧ wirksamVertreten18 .einzeln (beispielZwei18 3) = none ∧
    Organe.wirksamVertreten .gesamt 0 0 false = false ∧ wirksamVertreten18 .gesetzlich ⟨0, 0, false, false⟩ = some .nichtGeregelt ∧
    Organe.wirksamVertreten .mitProkurist 2 2 false = false ∧ wirksamVertreten18 .mitProkurist (beispielZwei18 2) = some .nichtGeregelt ∧
    Organe.wirksamVertreten .mitProkurist 2 1 true = true ∧ wirksamVertreten18 .mitProkurist ⟨2, 1, true, false⟩ = some .ausgeschlossen ∧
    Organe.wirksamVertreten .gesamt 2 1 false = false ∧ wirksamVertretenMitErmaechtigung18 .gesetzlich (beispielZwei18 1) .ja = some .besteht := by decide

/-- **Konsistenz und Abweichung zu § 20 (`Organe.ueberschreitung`, `Organe.aussenWirksam`, `Organe.beschraenkung_nur_innen`):** Für eine Beschränkung im Gesellschaftsvertrag stimmen beide Module überein: nach innen besteht die Pflicht (in `Organe` die Pflichtverletzung bei Überschreitung), nach außen hat die Beschränkung keine Wirkung (in `Organe` ist das Geschäft immer wirksam). Abweichung: Bei Kollusion wirkt die Beschränkung hier gegen den Dritten (RS0016736), `Organe.aussenWirksam` bleibt `true`; bei einer Anordnung des Aufsichtsrats mit offener Verbindlichkeit ist die Pflicht hier `offen`, `Organe.ueberschreitung` kennt die Quelle nicht. -/
theorem organe_abgleich20 :
    Organe.ueberschreitung true = .aussenWirksamInnenPflichtverletzung ∧
    einhaltungspflichtWortlaut20 .gesellschaftsvertrag .offen = .besteht ∧
    (∀ b, Organe.aussenWirksam b = true) ∧
    wirkungGegenDritteWortlaut20 .gewisseGeschaefte = .ausgeschlossen ∧
    wirkungGegenDritte20 .gewisseGeschaefte .ja .nein = .besteht ∧
    einhaltungspflichtWortlaut20 .anordnungDesAufsichtsrats .offen = .offen := by
  refine ⟨rfl, rfl, fun _ => rfl, rfl, rfl, rfl⟩

/-- **Konsistenz mit `Pruefungen.Gesellschaftsvertrag`:** Die Prüfung ordnet einer Vertretungsbeschränkung, die auch gegen Dritte wirken soll, die Folge ‚nur im Innenverhältnis‘ zu. Hier: nach innen besteht die Pflicht (Abs 1), gegen Dritte hat sie für jede Art des Satzes 2 keine Wirkung (Abs 2, Wortlaut). -/
theorem pruefung_abgleich20 :
    Pruefungen.Gesellschaftsvertrag.Klausel.folge .vertretungsbeschraenkungGegenDritte = .nurImInnenverhaeltnis ∧
    einhaltungspflichtWortlaut20 .gesellschaftsvertrag .nein = .besteht ∧
    wirkungGegenDritteWortlaut20 .gewisseZeit = .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Vertretung18
