import AustrianLawLean.StPO.BerufungBezirksgericht
import AustrianLawLean.StPO.GerichtstagOgh
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung

/-!
# Berufungsverfahren vor dem Landesgericht: Beratung, Gerichtstag, Entscheidung (§§ 469 bis 471, 473 bis 476 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 469 (`NOR40093574`), § 470 (`NOR40166310`), § 471 (`NOR40221599`), § 473 (`NOR40093577`), § 474 (`NOR40093578`), § 475 (`NOR40093944`), § 476 (`NOR12030809`).

Das Modul rechnet, **wann das Landesgericht in nichtöffentlicher Sitzung über die Berufung berät** (§ 469) und **welche Beschlüsse es dort fassen kann** (§ 470: Zurückweisung, Aufklärungen und Abtretung, Aufhebung und Zurückverweisung), **welche Vorschriften sinngemäß für den Gerichtstag gelten** (§ 471), **wie die Berufungsverhandlung abläuft** (§ 473: Vernehmung nach den Regeln des Schöffengerichts, nochmalige Vernehmung bei Bedenken, Reihenfolge der Vorträge, letzte Äußerung), **wann das Landesgericht in der Sache selbst erkennt** (§ 474) und **was bei der Aufhebung wegen Nichtigkeit folgt** (§ 475: Verweisung an das Bezirksgericht je Nichtigkeitsgrund, der Auftrag zur Verhandlung, die Diversion; § 476: das Erkenntnis in der Sache selbst statt der Verweisung). Brücken: Die Katalogstellen des § 468 und die Berufungspunkte stammen aus `BerufungBezirksgericht` (`undeutlichkeit_wahl`, `z3_nur_bei_beweisbedarf`, `zurueckweisung_ohne_berufungsrecht` mit `BerufungBezirksgericht.berufungErgreifbar`, `beweisaufnahme_ohne_neuerungsverbot` mit `BerufungBezirksgericht.neuerungsverbotGilt`); die Vorbereitungszeit des Gerichtstags rechnet über die Fristbausteine `VorbereitungHauptverhandlung.mindestfristEnde` und `VorbereitungHauptverhandlung.mindestfristGewahrt` mit den Lesarten drei oder acht Tage (`vorbereitungszeitBleibt`, `lesarten_der_vorbereitungszeit_gehen_auseinander`), die unzustellbare Ladung stützt sich auf `GerichtstagOgh.gerichtstagBeiEntziehungVonDerZustellung`, das weitere Verfahren nach der Aufhebung wegen Unzuständigkeit auf `UnzustaendigkeitAusdehnung.dreimonatsfristEnde` (§ 263 Abs 4, `frist_wie_263_abs4`).

Zitate:
* **§ 469 StPO:**
  * § 469: „Das Landesgericht berät über die Berufung nur dann in nichtöffentlicher Sitzung, wenn der Berichterstatter oder die Staatsanwaltschaft einen der im § 470 angeführten Beschlüsse beantragt.“
* **§ 470 StPO:**
  * § 470 Satz 1: „Bei der nichtöffentlichen Beratung kann das Landesgericht:“
  * § 470 Z 1: „die Berufung als unzulässig zurückweisen, wenn sie zu spät angemeldet oder von einer Person ergriffen worden ist, der das Berufungsrecht überhaupt nicht oder nicht in der Richtung zusteht, in der es in Anspruch genommen wird, oder die darauf verzichtet hat; ferner, wenn der Berufungswerber bei der Anmeldung der Berufung oder in ihrer Ausführung die Punkte des Erkenntnisses, durch die er sich beschwert findet, oder die Nichtigkeitsgründe, derentwegen allein die Berufung ergriffen worden ist, nicht deutlich und bestimmt bezeichnet hat, in welchen Fällen es gegebenenfalls diesen Beschluss dem Verfassungsgerichtshof zu übermitteln hat;“
  * § 470 Z 2: „beschließen, Aufklärungen über behauptete Formverletzungen einzuholen, oder seine eigene Unzuständigkeit aussprechen und die Strafsache an das zuständige Landesgericht abtreten;“
  * § 470 Z 3: „wenn schon vor der öffentlichen Verhandlung über die Berufung feststeht, daß das Urteil aufzuheben und die Verhandlung in erster Instanz zu wiederholen oder nach dem 11. Hauptstück oder § 37 SMG vorzugehen ist, der Berufung stattgeben, das Urteil, soweit es angefochten wird, aufheben und die Sache an das Bezirksgericht, das das Urteil gefällt hat, oder an ein anderes Bezirksgericht seines Sprengels, wenn aber das Urteil wegen örtlicher Unzuständigkeit des Gerichtes aufgehoben wird, an das örtlich zuständige Bezirksgericht zurückweisen.“
* **§ 471 StPO:**
  * § 471 Satz 1: „Für die Anberaumung und Durchführung des Gerichtstags zur öffentlichen Verhandlung sowie für die Entscheidung über die Berufung gelten §§ 233 bis 237, 286 Abs. 1 und 1a … , 287, 288 Abs. 2 Z 3 erster Satz, 289, 290, 293 Abs. 4, 294, 295 sowie 296a sinngemäß, soweit im Folgenden nicht anderes bestimmt wird.“
  * § 471 Satz 2: „(___________ Anm. 1: Art. 1 Z 75 der Novelle BGBl. I Nr. 157/2024 lautet: … In § 471 wird das Zitat … § 286 Abs. 1 und 1a … durch das Zitat … § 286 Abs. 1 und 2 zweiter Satz … ersetzt … . … .“
  * § 471 Satz 3: „Die Anweisung konnte nicht durchgeführt werden.)“
* **§ 473 StPO:**
  * § 473 Abs 1 Satz 1: „Für die Vernehmung des Angeklagten, von Zeugen und Sachverständigen sind die für die Hauptverhandlung vor dem Landesgericht als Schöffengericht geltenden Bestimmungen anzuwenden.“
  * § 473 Abs 1 Satz 2: „Das Protokoll der Hauptverhandlung kann ebenso verlesen werden wie das Urteil samt den Entscheidungsgründen.“
  * § 473 Abs 2 Satz 1: „Zeugen und Sachverständige, die bereits in der Hauptverhandlung vor dem Bezirksgerichte vernommen worden sind, sind nochmals abzuhören, wenn das Landesgericht gegen die Richtigkeit der auf ihre Aussagen gegründeten, im Urteil erster Instanz enthaltenen Feststellungen Bedenken hegt oder die Vernehmung neuer Zeugen oder Sachverständiger über dieselben Tatsachen notwendig findet.“
  * § 473 Abs 2 Satz 2: „Außer diesem Falle hat das Landesgericht die in erster Instanz aufgenommenen Protokolle seiner Entscheidung zugrunde zu legen.“
  * § 473 Abs 3: „Sodann wird der, der die Berufung einlegte, zu ihrer Begründung und sodann der Gegner zur Erwiderung aufgefordert.“
  * § 473 Abs 4: „Dem Angeklagten oder seinem Verteidiger gebührt jedenfalls das Recht der letzten Äußerung.“
  * § 473 Abs 5: „Hierauf zieht sich das Landesgericht zur Beratung und Beschlußfassung zurück.“
* **§ 474 StPO:**
  * § 474: „Nach Maßgabe der folgenden Bestimmungen erkennt das Landesgericht in der Sache selbst nach den für das Landesgericht als Schöffengericht geltenden Bestimmungen, es sei denn, dass die Berufung als unzulässig oder unbegründet zurückgewiesen wird oder sich das angerufene Landesgericht für unzuständig erklärt.“
* **§ 475 StPO:**
  * § 475 Abs 1: „Wird das Urteil des Bezirksgerichtes wegen eines der im § 468 Abs. 1 unter Z. 1 und 3 angeführten Nichtigkeitsgründe aufgehoben, so verweist das Landesgericht die Sache zu neuer Verhandlung an das Bezirksgericht, das das Urteil gefällt hat, oder an ein anderes Bezirksgericht seines Sprengels, wenn aber das Urteil wegen örtlicher Unzuständigkeit des Bezirksgerichtes aufgehoben wird, an das örtlich zuständige Bezirksgericht.“
  * § 475 Abs 2 Satz 1: „Wird das Urteil des Bezirksgerichtes wegen des im § 468 Abs. 1 unter Z. 2 angeführten Nichtigkeitsgrundes aufgehoben, so ist die Sache nicht an das zuständige Gericht zu verweisen.“
  * § 475 Abs 2 Satz 2: „Für das weitere Verfahren gilt § 263 Abs. 4 sinngemäß.“
  * § 475 Abs 3: „Hat das Bezirksgericht bezüglich einer Tatsache, auf die sich die Anklage bezieht, mit Unrecht seine Nichtzuständigkeit ausgesprochen oder die Anklage nicht vollständig erledigt (§ 281 Abs. 1 Z. 6 und 7), so trägt ihm das Landesgericht auf, sich der Verhandlung und Urteilsfällung zu unterziehen, die sich in letztem Fall auf die unerledigt gebliebenen Anklagepunkte zu beschränken hat.“
  * § 475 Abs 4: „Hat das Bezirksgericht das Vorliegen der Voraussetzungen für eine Einstellung des Strafverfahrens nach dem 11. Hauptstück (§ 199) oder § 37 SMG zu Unrecht nicht angenommen, so verweist das Landesgericht die Sache an dasselbe oder an ein anderes Bezirksgericht mit dem Auftrag, nach den entsprechenden Bestimmungen vorzugehen.“
* **§ 476 StPO:**
  * § 476: „In den im § 475 Abs. 1 und 3 erwähnten Fällen steht es jedoch der Berufungsbehörde frei, sofort oder in einer späteren Sitzung, nötigenfalls unter Wiederholung oder Ergänzung der in erster Instanz gepflogenen Verhandlung und unter Verbesserung der mangelhaft befundenen Prozeßhandlung, in der Sache selbst zu erkennen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 469: 4, § 470: 21 (gelesen: 10), § 471: 17 (gelesen: 10), § 473: 38 (gelesen: 10), § 474: 14 (gelesen: 10), § 475: 25 (gelesen: 10), § 476: 6. **Die weiteren Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 469, OGH **RS0100576** (`ECLI:AT:OGH0002:1954:RS0100576`, 5Os495/54; 12Os295/63; 16Bkd1/00; 2000-05-08): »Eine seit der Fällung des Urteils erster Instanz eingetretene Änderung der Gesetzeslage ist nur dann für die Entscheidung der Rechtsmittelinstanz unbeachtlich, wenn diese über ein rein kassatorisches Rechtsmittel zu entscheiden hat.« Gerechnet in `gesetzesaenderungBeachtlich` (eine Gesetzesänderung seit dem Urteil erster Instanz ist nur bei einem rein kassatorischen Rechtsmittel unbeachtlich, sonst beachtlich).
* § 469, OGH **RS0101724** (`ECLI:AT:OGH0002:1950:RS0101724`, 3Os312/50; 1950-12-04): »Wurde gegen ein Urteil im vereinfachten Verfahren Berufung wegen Schuld und Strafe angemeldet, beziehen sich aber die Berufungsausführungen ausschließlich auf die Strafe, so darf sich das Berufungsgericht nicht auf die Entscheidung über die Strafberufung beschränken, sondern muss einen Gerichtstag zur öffentlichen Verhandlung über die Berufung, und zwar auch, soweit sie gegen den Ausspruch über die Strafe gerichtet war, anordnen.« Rechtssatz zu einer früheren Fassung (1950, „vereinfachtes Verfahren“, das der geltende Text der §§ 469 bis 476 nicht nennt). Gerechnet in `gerichtstagAuchFuerDieStrafe` als Lesart (Geltung als Eingabe, Voreinstellung offen: bei angemeldeter Berufung wegen Schuld und Strafe im vereinfachten Verfahren und Ausführungen nur zur Strafe ist ein Gerichtstag auch über die Strafberufung anzuordnen, siehe Spannungen).
* § 470, OGH **RS0101730** (`ECLI:AT:OGH0002:1957:RS0101730`, 6Os267/57; 12Os19/23w; 2023-03-23): »Ausschließlich das Berufungsgericht hat zu entscheiden, ob der Angeklagte Rechtsmittelverzicht abgegeben hat.« Gerechnet in `entscheidungUeberRechtsmittelverzicht` (ausschließlich das Berufungsgericht entscheidet über den Rechtsmittelverzicht des Angeklagten).
* §§ 470 und 475, OGH **RS0101736** (`ECLI:AT:OGH0002:1926:RS0101736`, Os747/25; 13Os117/86; 12Os55/02; 13Os166/03; 12Os30/08s; 11Os48/09g (11Os49/09d); 11Os41/11f; 2011-04-14): »Unanwendbarkeit dieser Bestimmungen in der Berufungsverhandlung. Die Bestimmungen des § 470 Z 3 StPO sind nur bei der nicht öffentlichen Vorberatung anwendbar. Bei der Berufungsverhandlung ist der Auftrag auf Wiederholung der Verhandlung vor dem Erstrichter nur im Falle des § 475 erster Absatz StPO, wenn einer der im § 468 Z 1 und 2 StPO angeführten Nichtigkeitsgründe vorliegt, zulässig. Ein solcher Auftrag ohne gleichzeitige Aufhebung des angefochtenen Urteiles ist rechtlich undenkbar. Die Aufhebung hat in Urteilsform zu geschehen.« Gerechnet in `auftragInDerBerufungsverhandlung` (in der Berufungsverhandlung ist der Auftrag auf Wiederholung der Verhandlung nur im Fall des § 475 Abs 1 zulässig, sonst ausgeschlossen; den Fall liefert die Katalogstelle über `verweisungAnBezirksgericht`; der Rechtssatz nennt noch die „Z 1 und 2“ des § 468, der geltende § 475 Abs 1 die Z 1 und 3: die Rechnung folgt dem geltenden Wortlaut).
* §§ 470 und 474, OGH **RS0101741** (`ECLI:AT:OGH0002:1972:RS0101741`, 9Os62/72; 12Os30/08s; 11Os41/11f; 15Os40/13s; 15Os37/23i (15Os38/23m); 14Os95/24p (14Os96/24k); 2024-11-05): »Von der Bestimmung des § 470 Z 3 StPO darf nach den Grundsätzen verfahrensrechtlicher Zweckmäßigkeit jedenfalls nur dann Gebrauch gemacht werden, wenn sich die Notwendigkeit weiterer Beweisaufnahmen ergibt.« Gerechnet in `aufhebungInNichtoeffentlicherBeratung` (§ 470 Z 3 darf nur gehandhabt werden, wenn sich die Notwendigkeit weiterer Beweisaufnahmen ergibt, notwendige Bedingung, ohne sie ausgeschlossen).
* § 470, OGH **RS0101914** (`ECLI:AT:OGH0002:1961:RS0101914`, 9Os276/61; 12Os42/82; 20Ds3/18y; 2018-05-22): »Ein dem Urteil anhaftender prozessualer Mangel kann vom Berufungsgericht nur dann beachtet werden, wenn die Mangelhaftigkeit von einer hiezu berechtigten Partei aufgegriffen wurde (vgl SSt XXII/86, EvBl 1959/417).« Gerechnet in `prozessualenMangelBeachten` (ein prozessualer Mangel kann nur beachtet werden, wenn eine berechtigte Partei ihn aufgegriffen hat, notwendige Bedingung).
* §§ 470 und 474, OGH **RS0120535** (`ECLI:AT:OGH0002:2006:RS0120535`, 15Os129/05t; 12Os30/08s; 13Os140/09a; 11Os128/11z (11Os129/11x, 11Os130/11v, 11Os131/11s); 28Ds6/21b; 2021-11-10): »Das über eine Strafberufung im Gerichtstag erkennende Berufungsgericht hat stets in der Sache selbst und nicht bloß kassatorisch zu entscheiden.« Gerechnet in `strafberufungImGerichtstag` (das über eine Strafberufung im Gerichtstag erkennende Gericht entscheidet stets in der Sache selbst und nicht bloß kassatorisch).
* § 470, OGH **RS0123355** (`ECLI:AT:OGH0002:2008:RS0123355`, 12Os30/08s; 13Os140/09a; 2010-04-08): »Die Ausnahmebestimmung des § 470 Z 3 StPO ist auf Berufungen wegen des Ausspruchs über die Strafe nicht anwendbar. Diese müssen in einem Gerichtstag zur öffentlichen Verhandlung erledigt werden.« Gerechnet in `aufhebungInNichtoeffentlicherBeratung` (die Ausnahme des § 470 Z 3 gilt nicht für Berufungen wegen des Ausspruchs über die Strafe, ausgeschlossen).
* §§ 470 und 471, OGH **RS0125533** (`ECLI:AT:OGH0002:2009:RS0125533`, 13Os143/09t; 13Os128/18z; 14Os12/21b; 2021-06-01): »Das Rechtsmittelgericht hat stets nur aufgrund der Urteilsausfertigung (§§ 270, 342 StPO) zu entscheiden. Weicht diese vom verkündeten Urteil ab oder ist sie undeutlich (§ 281 Abs 1 Z 3 und 5 StPO), darf das Rechtsmittelgericht bei seiner Entscheidung amtswegig darauf keine Rücksicht nehmen (WK-StPO § 285f Rz 5).« Gerechnet in `abweichungDerAusfertigungBeruecksichtigen` (das Rechtsmittelgericht entscheidet nur auf Grund der Urteilsausfertigung und darf deren Abweichung vom verkündeten Urteil oder Undeutlichkeit nicht von Amts wegen berücksichtigen).
* §§ 470 und 474 und 476, OGH **RS0128871** (`ECLI:AT:OGH0002:2013:RS0128871`, 15Os40/13s; 2013-05-22): »Wenn das Berufungsgericht aufgrund der erstinstanzlichen Feststellungen Verjährung der Strafbarkeit annimmt, hat es aufgrund materieller Nichtigkeit in der Sache selbst mit Freispruch vorzugehen, nicht aber die Sache an das Erstgericht zurückzuweisen.« Gerechnet in `freispruchBeiVerjaehrung` und `zurueckweisungBeiVerjaehrung` (bei Verjährung auf Grund der erstinstanzlichen Feststellungen Freispruch in der Sache selbst, keine Zurückverweisung).
* § 471, OGH **RS0074885** (`ECLI:AT:OGH0002:1970:RS0074885`, 9Os134/69 (9Os135/69 - 9Os139/69); 10Os236/71 (10Os237/71 - 10Os238/71); 12Os197/71; 10Os57/77; 13Os63/03; 2003-05-14): »1./ Die Vorladung zum Gerichtstag ist dem Angeklagten nicht zur eigenen Hand zuzustellen. 2./ Es ist Sache des Angeklagten, Vorsorge zu treffen, daß er von der zu erwartenden Anberaumung des Gerichtstages rechtzeitig verständigt werden kann; entzieht er sich der Zustellung der Vorladung, so ist dies ein schlüssiger Verzicht auf sein Recht der Beteiligung am Gerichtstag und hindert dessen Abführung trotz Unmöglichkeit der Ladungszustellung nicht.« Gerechnet in `berufungsverhandlungBeiUnzustellbarerLadung` (wer sich der Zustellung der Ladung zum Gerichtstag entzieht, verzichtet schlüssig auf die Beteiligung, und der Gerichtstag ist nicht gehindert, Brücke zu `GerichtstagOgh.gerichtstagBeiEntziehungVonDerZustellung`).
* § 471, OGH **RS0097338** (`ECLI:AT:OGH0002:1971:RS0097338`, 10Os236/71 (10Os237/71, 10Os238/71); 12Os177/73 (12Os178/73, 12 Os179/73); 12Os107/78; 12Os44/88; 11Os136/89 (11Os137/89); 13Os128/90; 11Os169/93; 15Os103/00 (15Os104/00, 15Os105/00, 15Os106/00, 15Os107/00, 15Os108/00, 15Os109/00); 13Os63/03; 2003-05-14): »Keine Berufungsverhandlung, wenn der anwaltlich nicht vertretene Angeklagte ohne sein Zutun außerstande war, die an seine frühere Adresse gerichtete Ladung zur Kenntnis zu nehmen. Ist dieser von einem anderen Gericht zu einer neuen Strafsache in Untersuchungshaft genommen, so ist er nicht verpflichtet, dem ersten Gericht von diesem Umstand Mitteilung zu machen.« Gerechnet in `berufungsverhandlungBeiUnzustellbarerLadung` (keine Berufungsverhandlung, wenn der anwaltlich nicht vertretene Angeklagte ohne sein Zutun außerstande war, die Ladung zur Kenntnis zu nehmen).
* § 471, OGH **RS0113427** (`ECLI:AT:OGH0002:2000:RS0113427`, 13Os36/00; 13Os63/03; 2003-05-14): »Die nicht gesetzmäßige Vorladung des auf freiem Fuß befindlichen Angeklagten zum Gerichtstag zur öffentlichen Verhandlung über die Berufung, nämlich so, dass ihm wenigstens drei Tage zur Vorbereitung seiner Verteidigung frei bleiben, verletzt den Grundsatz des rechtlichen Gehörs. Die in der Äußerung zur Nichtigkeitsbeschwerde von der Verteidigerin mehrmals herausgestrichene Machthabervollmacht des Verteidigers (§ 41 Abs 4 MedienG, § 455 Abs 2 StPO) ändert daran nichts, weil sie nur zur Vertretung in der Hauptverhandlung, nicht aber zur Entgegennahme einer Vorladung zur Berufungsverhandlung berechtigt.« Rechtssatz zu einer früheren Fassung des § 286 Abs 1. Gerechnet in `vorbereitungszeitBleibt` (die Geltung des Rechtssatzes ist Eingabe: nach dem Rechtssatz drei Tage, nach § 286 Abs 1 Satz 2 acht, bei Divergenz offen, siehe Spannungen; die Machthabervollmacht zur Entgegennahme der Ladung ist in `HauptverfahrenBezirksgericht.machthaberBefugnis` gerechnet).
* §§ 473 und 475 und 476, OGH **RS0096159** (`ECLI:AT:OGH0002:1992:RS0096159`, 11Os37/92; 13Os83/92; 12Os97/93; 14Os167/94; 13Os168/96; 13Os126/96; 11Os93/03; 15Os156/17f; 2018-01-17): »Das Berufungsgericht darf nach Aufhebung eines freisprechenden Urteils - aus welchen Gründen immer - nur dann in der Sache selbst entscheiden, wenn es im Urteil die Tatsachen, die bei richtiger Anwendung des Gesetzes dem Erkenntnis zugrunde zu legen wären, nach einem mängelfreien Verfahren mit unbedenklicher Begründung festgestellt findet. Andernfalls muß es - von dem im § 470 Z 3 StPO geregelten Fall abgesehen - in der Berufungsverhandlung, die den Charakter einer neuen, mit erhöhten Garantien für die Ermittlung der Wahrheit und des Rechts ausgestatteten Hauptverhandlung hat, den Grundsätzen der Mündlichkeit und Unmittelbarkeit gemäß, das vom Erstgericht durchgeführte Beweisverfahren wiederholen und ergänzen. Dies ergibt sich schon aus der Erwägung, daß eine Prozeßpartei, die durch die Entscheidung erster Instanz nicht beschwert wurde und daher kein Anfechtungsrecht hatte, nicht schlechter gestellt werden darf als jene Prozeßpartei, gegen die schon in erster Instanz ein (schuldigsprechendes) Urteil ergangen ist und die daher in der Lage war, eine Verfahrensrüge und Mängelrüge zu erheben. Nur so kommt das Gericht seiner im § 3 StPO niedergelegten Verpflichtung zur Erforschung der materiellen Wahrheit nach.« Gerechnet in `inDerSacheNachAufhebungDesFreispruchs` (nach Aufhebung eines Freispruchs darf das Berufungsgericht nur bei mängelfrei festgestellten Tatsachen in der Sache selbst entscheiden, notwendige Bedingung).
* § 473, OGH **RS0098111** (`ECLI:AT:OGH0002:1981:RS0098111`, 10Os118/80; 11Os161/10a (11Os15/11g, 11Os16/11d, 11Os17/11a); 15Os96/11y; 11Os82/18w; 2018-10-16): »Die Bestimmungen des § 238 StPO gehören nicht zu den auch im Rechtsmittelverfahren gegen Urteile der Bezirksgerichte und Einzelrichter des Gerichtshofs zu beachtenden Vorschriften.« Gerechnet in `hauptverhandlungsvorschriftAnwendbar` (§ 238 gehört nicht zu den im Rechtsmittelverfahren gegen Urteile der Bezirksgerichte zu beachtenden Vorschriften, ausgeschlossen, auch bei offener Subsumtion der anderen Vorschrift).
* § 473, OGH **RS0117418** (`ECLI:AT:OGH0002:2003:RS0117418`, 13Os7/03 (13Os8/03); 14Os64/03; 11Os131/06h; 11Os119/25x; 2025-12-16): »§ 473 Abs 1 und Abs 2 StPO beziehen sich ausschließlich auf Erkenntnisse über eine Berufung wegen des Ausspruches über die Schuld (§ 464 Z 2 erster Fall StPO) und solche, die aufgrund erfolgreicher Nichtigkeitsberufung oder amtswegiger Wahrnehmung einer Nichtigkeit nach § 477 Abs 1 zweiter Satz (§ 468 Abs 1 Z 4 iVm § 281 Abs 1 Z 9 und 10) StPO - mithin dem Erkenntnis über das Vorliegen von Nichtigkeitsgründen logisch nachgeordnet - in der Sache selbst getroffen werden. Wird aus § 468 Abs 1 Z 4 iVm § 281 Abs 1 Z 10a StPO mit Berufung (§ 464 Z 1 StPO) geltend gemacht, dass "nach dem IXa. Hauptstück vorzugehen gewesen wäre" oder dieser Nichtigkeitsgrund von Amts wegen wahrgenommen, gilt nichts anderes. Nur ist hier nach § 288 Abs 2 Z 2a StPO auch der Oberste Gerichtshof befugt, die notwendigen Feststellungen zu treffen, weil es sich dabei um sog prozessuale Tatsachen handelt. Auch Feststellungen des Rechtsmittelgerichtes über die aus § 281 Abs 1 Z 10a StPO entscheidenden Tatsachen setzen den Erfolg einer Diversionsrüge oder amtswegige Wahrnehmung dieses Nichtigkeitsgrundes logisch voraus.« Gerechnet in `anwendungsbereichAbs1Und2` (§ 473 Abs 1 und 2 beziehen sich ausschließlich auf Erkenntnisse über die Schuldberufung und die Nichtigkeitsberufung wegen Z 9 und 10; für Strafe und privatrechtliche Ansprüche sind sie ausgeschlossen).
* § 473, OGH **RS0117419** (`ECLI:AT:OGH0002:2003:RS0117419`, 13Os7/03 (13Os8/03); 11Os96/10t; 11Os41/11f; 15Os156/17f; 2018-01-17): »Für die Berufung wegen des Ausspruches über die Schuld, die Strafe und die privatrechtlichen Ansprüche gilt kein Neuerungsverbot. Daher ist bei deren Behandlung eine Beweisaufnahme des Berufungsgerichtes zur Gewinnung der Entscheidungsgrundlagen zulässig und erforderlichenfalls geboten. In Erledigung einer Berufung wegen vorliegender Nichtigkeitsgründe oder in amtswegiger Wahrnehmung von Nichtigkeitsgründen (§ 477 Abs 1 zweiter Satz StPO) findet eine Beweisaufnahme demgegenüber nur unter der vorläufigen Annahme statt, dass sich die Berufung als begründet erweist oder Anlass zu amtswegigem Vorgehen besteht. Sie dient dann nur dem Ziel, statt einer Rückverweisung eine Entscheidung des Berufungsgerichtes in der Sache selbst zu ermöglichen.« Gerechnet in `beweisaufnahmeDesBerufungsgerichts` (für die Berufung wegen Schuld, Strafe und privatrechtlicher Ansprüche gilt kein Neuerungsverbot, die Beweisaufnahme ist zulässig; bei der Nichtigkeit nur unter der vorläufigen Annahme der Begründetheit).
* § 473, OGH **RS0131763** (`ECLI:AT:OGH0002:2017:RS0131763`, 17Os18/17a; 14Os83/21v; 12Os117/21d; 15Os133/21d; 24Ds8/21t; 2022-07-06): »§ 473 Abs 2 StPO verpflichtet zu nochmaliger Vernehmung von Zeugen nur für den Fall, dass das Berufungsgericht gegen die Feststellungen im angefochtenen Urteil Bedenken hegt, nicht aber wenn es die Feststellungen samt den korrespondierenden beweiswürdigenden Erwägungen als zutreffend übernimmt. Aus der Rechtsprechung des EGMR (5. 7. 2016, 46182/08, Lazu/Moldau) ergibt sich nichts anderes. Eine Verletzung von Art 6 Abs 1 MRK erblickt der EGMR nur dann, wenn das Berufungsgericht (bei voller Kognitionsbefugnis in der Schuldfrage) von der Beweiswürdigung des Erstgerichts zum Nachteil des Angeklagten ohne unmittelbare Beweisaufnahme abweicht.« Gerechnet in `nochmaligeVernehmung` (die nochmalige Vernehmung ist nur bei Bedenken gegen die Feststellungen Pflicht, nicht bei deren Übernahme als zutreffend, kein Verbot).
* § 473, OGH **RS0132297** (`ECLI:AT:OGH0002:2018:RS0132297`, 11Os82/18w; 2018-10-16): »Auch im Berufungsverfahren gestellte Beweisanträge müssen gemäß § 473 Abs 1 erster Satz iVm § 222 Abs 1 StPO die Erfordernisse des § 55 Abs 1 StPO erfüllen, um im Fall ihrer Ablehnung eine aus Art 6 MRK ableitbare Begründungspflicht des Berufungsgerichts (zwar nicht in Form einer Entscheidung im Rahmen der Berufungsverhandlung, jedoch) im Berufungsurteil auszulösen. Ein Antrag ist ein deutlich und bestimmt formuliertes Begehren.« Gerechnet in `auseinandersetzungMitBeweismittel` (Beweisanträge müssen die Erfordernisse des § 55 Abs 1 erfüllen, um eine Begründungspflicht auszulösen).
* § 473, OGH **RS0132298** (`ECLI:AT:OGH0002:2018:RS0132298`, 11Os82/18w; 2018-10-16): »Es besteht keine Verpflichtung des Berufungsgerichts, sich in der Berufungsentscheidung mit (bloß) vorgelegten – in der Berufungsverhandlung mangels Verlesung nicht prozessförmig vorgekommenen – Urkunden auseinanderzusetzen. Nicht prozessförmig vorgekommene Beweise (§§ 12 Abs 2, 258 Abs 1, 489 Abs 1 zweiter Satz, 474 StPO) dürfen im Berufungsurteil gar nicht berücksichtigt werden. Vielmehr hat sich ein Berufungsgericht, wenn es im Rahmen seines Beweiswürdigungsermessens die erstgerichtlichen Feststellungen für unbedenklich und die Vernehmung neuer Zeugen nicht für notwendig befindet (§ 473 Abs 2 erster Satz StPO), bei seiner Entscheidung auf die in erster Instanz aufgenommenen Protokolle zu beschränken (§§ 489 Abs 1 zweiter Satz, 473 Abs 2 zweiter Satz StPO).« Gerechnet in `beweisBeruecksichtigbar` und `protokolleZugrundeLegen` (nicht prozessförmig vorgekommene Beweise dürfen im Berufungsurteil nicht berücksichtigt werden; bei unbedenklichen Feststellungen sind die Protokolle zugrunde zu legen).
* § 474, OGH **RS0101850** (`ECLI:AT:OGH0002:1992:RS0101850`, 14Os142/92; 11Os152/00; 2001-01-16): »Nach Aufhebung des erstgerichtlichen Freispruchs in Stattgebung der Berufung der Staatsanwaltschaft hat das Berufungsgericht bei der Entscheidung in der Sache selbst über die (für strafwürdig erkannte) angeklagte Tat nach seiner eigenen rechtlichen Überzeugung vorzugehen, ohne an die Meinung des öffentlichen Anklägers über die gebotene Subsumtion gebunden zu sein. Insoweit handelt es sich nicht um vorgebrachte rechtliche Beschwerdepunkte, auf welche die Entscheidung des Berufungsgerichtes beschränkt bleiben muß (§ 477 Abs 1 StPO), sondern um die Sachverhaltsbeurteilung nach Aufhebung des Ersturteils wegen eines zutreffend geltend gemachten Nichtigkeitsgrundes.« Gerechnet in `bindungAnSubsumtionDesAnklaegers` (nach Aufhebung des Freispruchs auf Berufung der Staatsanwaltschaft ist das Gericht an deren Subsumtion nicht gebunden).
* § 474, OGH **RS0120232** (`ECLI:AT:OGH0002:2005:RS0120232`, 14Os100/05w; 12Os134/06g; 11Os28/07t; 15Os72/07p; 13Os73/08x; 13Os1/21b (13Os2/21z); 13Os109/22m (13Os13/23w); 12Os118/23d; 11Os5/25g; 12Os22/25i; 2025-04-02): »Das Rechtsmittel der Berufung im kollegialgerichtlichen Verfahren zielt - ebenso wie die Berufung wegen des Ausspruches über die Schuld, die Strafe und die privatrechtlichen Ansprüche gegen Urteile eines Einzelrichters - auf einen eigenständigen Ausspruch des Berufungsgerichtes an Stelle des von einem Berufungspunkt betroffenen Ausspruchs ohne Einschränkung durch das sogenannte Neuerungsverbot ab. Hat das Berufungsgericht die Tatfrage des bei der Strafbemessung zugrunde zu legenden Nettoeinkommens willkürlich gelöst, liegt ein Rechtsfehler vor, der mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes beim Obersten Gerichtshof geltend gemacht werden kann. Unterhalb der Willkürgrenze kann in analoger Anwendung des § 362 StPO vorgegangen werden. Ein solches Vorgehen steht dem Obersten Gerichtshof auch anlässlich einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes offen.« Gerechnet in `BerufungBezirksgericht.neuerungsverbotGilt` (kein Neuerungsverbot bei Schuld, Strafe und privatrechtlichen Ansprüchen: das Neuerungsverbot ist dort gerechnet, `beweisaufnahme_ohne_neuerungsverbot` verknüpft es mit der Beweisaufnahme).
* § 474, OGH **RS0120536** (`ECLI:AT:OGH0002:2006:RS0120536`, 15Os129/05t; 2006-01-19): »Dem in der Sache selbst entscheidenden Berufungsgericht obliegt die Aufnahme des angebotenen Wahrheitsbeweises, wenn es der Ansicht ist, dass einzelne im Rahmen einer tatbestandlichen Handlungseinheit getätigte Äußerungen als straferschwerend in Betracht kommen.« Gerechnet in `wahrheitsbeweisAufnehmen` (das in der Sache selbst entscheidende Berufungsgericht hat den angebotenen Wahrheitsbeweis aufzunehmen, wenn es Äußerungen als straferschwerend ansieht).
* § 474, OGH **RS0124362** (`ECLI:AT:OGH0002:2008:RS0124362`, 15Os15/08g (15Os148/08s, 15Os149/08p); 15Os175/08m; 15Os125/08h (15Os126/08f, 15Os127/08b); 15Os130/16f (15Os131/16b); 15Os28/18h; 11Os82/18w; 2018-10-16): »In erster Instanz unterlassene - nicht anders als erfolgreich wegen eines Verfahrens- oder Begründungsmangels angefochtene - Feststellungen können vom Berufungsgericht nur nach Maßgabe des vierten und fünften Abschnitts des XVII. (seit 1. Jänner 2008: 14.) Hauptstücks der StPO nachgeholt werden. Hat das Berufungsgericht seine Feststellungen ohne jedes Beweisverfahren getroffen, so hat es seinerseits § 474 StPO verletzt.« Gerechnet in `feststellungenNachholen` (unterlassene Feststellungen kann das Berufungsgericht nur nach einem Beweisverfahren nachholen, sonst verletzt es § 474, ausgeschlossen).
* § 475, OGH **RS0098094** (`ECLI:AT:OGH0002:1977:RS0098094`, 9Os33/77; 14Os95/87 (14Os96/87); 14Os64/89; 1989-06-21): »Die Rechtskraft eines Unzuständigkeitsausspruches bindet den Gerichtshof erster Instanz.« Gerechnet in `bindungAnUnzustaendigkeitsausspruch` (die Rechtskraft eines Unzuständigkeitsausspruchs bindet den Gerichtshof erster Instanz).
* § 475, OGH **RS0101722** (`ECLI:AT:OGH0002:1987:RS0101722`, 14Os95/87 (14Os96/87); 1987-12-16): »Die sachliche Unzuständigkeit eines Bezirksgerichtes begründet seit der Neufassung der §§ 363, 468 und 475 StPO durch Art I Z 105, 135 und 136 StPAG (BGBl 1974/423) keine materielle, von Amts wegen wahrzunehmende Nichtigkeit, sondern kann vom Berufungsgericht nur im Fall der Geltendmachung des Nichtigkeitsgrundes nach § 468 Abs 1 Z 2 StPO wahrgenommen werden. Mangels einer solchen Rüge hat sich der im Instanzenzug zuständige Berufungssenat der (Sachentscheidung) Entscheidung über ein (vom Privatankläger) erhobenes Rechtsmittel zu unterziehen.« Gerechnet in `BerufungBezirksgericht.z2Wahrnehmung` (die sachliche Unzuständigkeit des Bezirksgerichts wird nur auf Geltendmachung der Z 2 wahrgenommen: gerechnet in `BerufungBezirksgericht`).
* § 475, OGH **RS0101731** (`ECLI:AT:OGH0002:1933:RS0101731`, 5Os139/33 (5Os140/33, 5Os141/33, 5Os142/33, 5Os143/33, 5Os144/33, 5Os145/33, 5Os146/33, 5Os147/33, 5Os148/33, 5Os149/33, 5Os150/33, 5Os151/33, 5Os152/33, 5Os153/33, 5Os154/33, 5Os155/33, 5Os156/33, 5Os157/33, 5Os158/33, 5Os159/33, 5Os160/33, 5Os161/33, 5Os162/33); 9Os62/72; 11Os8/82; 12Os30/08s; 2008-03-13): »Ergibt sich infolge einer gegen ein bezirksgerichtliches Urteil erhobenen Schuldberufung die Notwendigkeit der Aufnahme weiterer Beweise, a) bei der nicht öffentlichen Beratung, so kann das Berufungsgericht das Urteil aufheben und dem Erstgericht die Wiederholung der Verhandlung und Entscheidung auch auftragen, wenn das Urteil nur mittels Berufung wegen des Ausspruches über die Schuld oder mittels anderer als der im § 475 Abs 1 und 3 StPO erwähnten Nichtigkeitsgründe angefochten wird, b) ergibt sich diese Notwendigkeit erst bei der Berufungsverhandlung, so hat das Berufungsgericht die Beweisaufnahme selbst zu ergänzen. Die den Berufungsgerichten in der Z 3 des § 470 StPO erteilte Ermächtigung ist nach den Grundsätzen verfahrensrechtlicher Zweckmäßigkeit zu handhaben.« Gerechnet in `aufhebungInNichtoeffentlicherBeratung` und `beweisergaenzungInDerBerufungsverhandlung` (bei der Schuldberufung kann das Landesgericht in der nichtöffentlichen Beratung aufheben und die Wiederholung auftragen, entsteht die Notwendigkeit erst in der Berufungsverhandlung, hat es die Beweisaufnahme selbst zu ergänzen).
* §§ 475 und 476, OGH **RS0101755** (`ECLI:AT:OGH0002:1991:RS0101755`, 12Os122/90; 12Os75/92; 1992-10-15): »Eine Undeutlichkeit des erstgerichtlichen Ausspruchs über eine entscheidende Tatsache (§ 281 Abs 1 Z 5 StPO) stellt das Rechtsmittelgericht regelmäßig vor die Wahl, entweder die Sache zu neuer Verhandlung an die erste Instanz zurückzuverweisen oder - diesfalls aber unter Ausschöpfung der nach Lage des Falles offenen Beweismöglichkeiten - nach entsprechender Wiederholung bzw Ergänzung des Beweisverfahrens in der Sache selbst zu erkennen.« Gerechnet in `erkenntnisStattVerweisung` und `undeutlichkeit_wahl` (bei Undeutlichkeit des Ausspruchs über eine entscheidende Tatsache hat das Rechtsmittelgericht die Wahl zwischen Zurückverweisung und Erkenntnis in der Sache selbst).
* § 475, OGH **RS0101867** (`ECLI:AT:OGH0002:1979:RS0101867`, 12Os53/79 (12Os54/79); 13Os10/91 (13Os11/91); 11Os152/23x (11Os153/23v); 12Os122/24v (12Os156/24v); 2025-01-29): »Im Rahmen einer Schuldberufung dürfen neue Tatsachen und Beweismittel vorgebracht werden. Dabei ist die Berufungsschrift nach ihrem gesamten Inhalt zu beurteilen, sodaß die in der Nichtigkeitsberufung gemachten Ausführungen (zur Schuldfrage; hier: unter dem Gesichtspunkt des § 281 Abs 1 Z 5 StPO) als zulässiger Antrag im Rahmen der Schuldberufung auf Erneuerung bzw Ergänzung des Beweisverfahrens aufgefaßt werden müssen.« Gerechnet in `BerufungBezirksgericht.neuerungsverbotGilt` (im Rahmen einer Schuldberufung dürfen neue Tatsachen und Beweismittel vorgebracht werden, kein Neuerungsverbot, `ausgeschlossen`).
* § 475, OGH **RS0101916** (`ECLI:AT:OGH0002:1989:RS0101916`, 13Os24/89 (13Os25/89); 1989-03-30): »Der Berufungswerber (Privatankläger) ist zu einer konkreten Antragstellung, welche Entscheidung das Berufungsgericht zu fällen habe, nicht verpflichtet. Es ist vielmehr Aufgabe des Berufungsgerichts, aus einer materiell richtigen Beurteilung (Nichtigkeit nach §§ 468 Abs 1 Z 4, 281 Abs 1 Z 10 StPO wegen Verneinung der Qualifikation nach § 111 Abs 2 StGB) die prozessualen Konsequenzen zu ziehen (§§ 468 Abs 1 Z 2, 475 Abs 2 StPO wegen Gerichtshofzuständigkeit).« Gerechnet in `konkreterAntragErforderlich` (der Privatankläger als Berufungswerber ist zu einem konkreten Antrag, welche Entscheidung das Berufungsgericht zu fällen habe, nicht verpflichtet).
* § 476, OGH **RS0101884** (`ECLI:AT:OGH0002:1969:RS0101884`, 9Os150/69 (9Os151/69, 9Os152/69); 10Os64/70; 1970-04-14): »Eine im Berufungsverfahren verfügte Teilaufhebung des erstgerichtlichen Schuldspruchs zieht die Aufhebung des zugehörigen Ausspruches über die Strafe zwingend nach sich. Das Berufungsgericht hat die Strafe für die im aufrecht bleibenden Teil des bezirksgerichtlichen Schuldspruchs bezeichnete strafbare Handlung neu zu bemessen.« Gerechnet in `aufhebungDesStrafausspruchs` (die Teilaufhebung des Schuldspruchs zieht die Aufhebung des zugehörigen Strafausspruchs zwingend nach sich).
* § 476, OGH **RS0121617** (`ECLI:AT:OGH0002:2007:RS0121617`, 15Os138/06t; 2007-01-22): »Der Gerichtshof I. Instanz als Berufungsgericht ist bei einer in Erledigung einer Rechtsrüge (hier: § 468 Abs 1 Z 4 iVm § 281 Abs 1 Z 9 lit a StPO) erfolgenden Entscheidung in der Sache selbst an den vom Erstgericht festgestellten Sachverhalt gebunden.« Gerechnet in `bindungAnDenFestgestelltenSachverhalt` (bei der Entscheidung in der Sache selbst auf eine Rechtsrüge ist das Gericht an die erstgerichtlichen Feststellungen gebunden).
* § 476, OGH **RS0135298** (`ECLI:AT:OGH0002:2025:RS0135298`, 12Os122/24v (12Os156/24v); 2025-01-29): »Eine Pflicht zur Auseinandersetzung mit (potentiellen) Beweismitteln durch das Berufungsgericht besteht – soweit es nicht von sich aus Bedenken gegen die Feststellungen des Erstgerichts zu entscheidenden Tatsachen hegt – ohne einen die Erfordernisse des § 55 Abs 1 StPO erfüllenden Antrag nicht.« Gerechnet in `auseinandersetzungMitBeweismittel` (keine Pflicht zur Auseinandersetzung mit Beweismitteln ohne Antrag nach § 55 Abs 1, soweit das Gericht nicht von sich aus Bedenken hegt).

Gelesen und nicht übernommen:
* **§ 469:** RS0096215 (zur obligatorischen Berichterstattung durch ein vom Vorsitzenden verschiedenes Senatsmitglied (§§ 13, 19 Abs 2 StPO): Besetzung des Senats, nicht im Paket); RS0101725 (der Rechtssatz nennt nur das Schlagwort „Form der Entscheidung nach § 469“ ohne Aussage).
* **§ 470:** RS0130814 (zur Befangenheit von Richtern des Rechtsmittelgerichts nach § 43 Abs 1 Z 3: Ausschließung und Befangenheit, nicht im Paket); RS0067923 (zu Medieninhaltsdelikten und dem Tod des Privatanklägers: nicht Gegenstand, die Wahl zwischen § 470 und § 474 folgt aus `nichtoeffentlicheBeratung`).
* **§ 471:** RS0124584 (zum vorsorglich erhobenen Rechtsmittel: allgemeine Rechtsmittellehre); RS0123623 (zur Überprüfungspflicht nach § 290 Abs 1 zweiter Satz (Verweis des § 471): gerechnet im Modul `EntscheidungOgh`); RS0114636 (zur Ersatzzustellung und zu Rechten in eigener Person: Einzelfall, das Zustellrecht ist nicht Gegenstand); RS0096439 (der Rechtssatz nennt nur die Abwesenheit des öffentlichen Anklägers und eine Verschreibung des Termins: keine Aussage).
* **§ 473:** RS0101780 (zum Charakter der Berufungsverhandlung als neuer Hauptverhandlung: Charakterisierung ohne Rechtsfolge); RS0132299 (zu den Anforderungen an das „Bedenken hegen“: keine Begründungserwägungen über § 270 Abs 2 Z 5 hinaus, ohne eigene Bedingung); RS0102123 (zur Unbefangenheit der an der Beweiswiederholung beteiligten Richter (§ 43): nicht im Paket).
* **§ 474:** RS0123668 (zur außerordentlichen Wiederaufnahme und zur Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bei Willkür: gehört zu §§ 362 und 292); RS0100661 (zur Entscheidung des Obersten Gerichtshofs bei Nichtigkeitsbeschwerde zur Wahrung des Gesetzes: nicht Gegenstand).
* **§ 475:** RS0113272 (zur Ausgeschlossenheit des vorbefassten Richters nach § 68 Abs 2: nicht im Paket); RS0053593 (Einzelfall zur Zuständigkeit bei abweichender rechtlicher Beurteilung).

## Spannungen

**RS0113427 gegen § 286 Abs 1 Satz 2 (über § 471):** § 471 verweist sinngemäß auf § 286 Abs 1, dessen Satz 2 acht Tage Vorbereitungszeit verlangt. RS0113427 nennt drei Tage („wenigstens drei Tage zur Vorbereitung“, frei bleiben); der Rechtssatz stammt aus der Zeit vor der Änderung des § 286 Abs 1. Ob er noch gilt, sagt der Text nicht. Das Modell führt die Geltung des Rechtssatzes als Eingabe mit der Voreinstellung offen und rechnet die Frist über die Fristbausteine (Ende ohne und mit Verschiebung, Zählweise als Eingabe): Gehen die Lesarten für den Fall verschieden aus, ist das Ergebnis offen (`vorbereitungszeitBleibt`; Beispiel: Ladung sieben Tage vor dem Gerichtstag, `lesarten_der_vorbereitungszeit_gehen_auseinander`). Auch die Zählweise der acht Tage (ob der Tag der Ladung oder der Zustellung zählt, ob der Gerichtstag am Fristende liegen darf) ist offen und Eingabe; der Text nennt keinen Beginn.

**RS0101736 gegen § 475 Abs 1:** Der Rechtssatz nennt die Nichtigkeitsgründe „im § 468 Z 1 und 2“; der geltende § 475 Abs 1 nennt die Z 1 und 3, Z 2 behandelt Abs 2 (keine Verweisung). Das Modell rechnet nach dem geltenden Wortlaut und leitet den Fall des § 475 Abs 1 aus der Katalogstelle ab (`auftragInDerBerufungsverhandlung` mit `verweisungAnBezirksgericht`): Für die Z 2 ist der Auftrag in der Berufungsverhandlung danach ausgeschlossen, nach dem Wortlaut des Rechtssatzes wäre er zulässig (Satz `auftrag_folgt_katalogstelle`).

**RS0101724 (Rechtssatz von 1950, „vereinfachtes Verfahren“):** Der Rechtssatz stammt aus einer früheren Fassung; der geltende Text der §§ 469 bis 476 kennt kein vereinfachtes Verfahren. Das Modell führt seine Geltung als Eingabe mit der Voreinstellung offen (`gerichtstagAuchFuerDieStrafe`); nicht am Gesetzestext der früheren Fassung geprüft.

**§ 471 Satz 1 gegen BGBl I 157/2024:** Das Zitat „§ 286 Abs 1 und 1a“ nennt einen aufgehobenen Absatz; die Anmerkung (Art 1 Z 75 der Novelle) wollte „§ 286 Abs 1 und 2 zweiter Satz“ einsetzen, „die Anweisung konnte nicht durchgeführt werden“. Der Text von § 471 nennt Abs 1a ausdrücklich, und die Absicht des Gesetzgebers (§ 286 Abs 2 zweiter Satz) ist erkennbar: zwei Lesarten (der Verweis gilt, wie er gemeint war, oder er geht ins Leere). Das Modell führt § 286 Abs 1 (`sinngemaessGeltendeVorschriften`); für § 286 Abs 1a und Abs 2 zweiter Satz gibt es ‚offen‘ (`umstritteneVerweise`, `verweis_471_beispiele`), solange nicht feststeht, dass das Folgende anderes bestimmt.

**RS0107446 gegen RS0125533:** siehe `BerufungBezirksgericht`: Die amtswegige Berücksichtigung der Abweichung der Ausfertigung ist ausgeschlossen (`abweichungDerAusfertigungBeruecksichtigen`), die geltend gemachte Nichtigkeit besteht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur dann‘ (§ 469):** notwendige Bedingung: ohne den Antrag auf einen Beschluss nach § 470 ist die nichtöffentliche Beratung ausgeschlossen, mit ihm ist sie damit allein nicht angeordnet.
* **‚kann‘ in § 470:** Ermächtigungen mit hinreichenden Bedingungen (Vorliegen: besteht, sonst nichts geregelt); die Gründe sind Wertungen.
* **‚soweit im Folgenden nicht anderes bestimmt wird‘ (§ 471):** Die Wertung wirkt in jedem Zweig (`sinngemaessAnwendbar`).
* **‚in der Sache selbst‘ (§ 474):** Der Vorbehalt „nach Maßgabe der folgenden Bestimmungen“ ist als Wertung geführt (`erkenntnisInDerSacheSelbst`).
* **Fristbeginn des § 475 Abs 2 Satz 2:** § 263 Abs 4 gilt sinngemäß; wie dort nennt der Text keinen Beginn der Dreimonatsfrist, das Modell nimmt den vom Aufrufer gemeldeten Tag.
* **‚Das Landesgericht‘ (§ 473 Abs 2):** gemeint ist das Berufungsgericht.

## Befunde

* **Nichtöffentliche Beratung (`beratung_469_beispiele`, `beschluesse_470_beispiele`, `z3_nur_bei_beweisbedarf`, `zurueckweisung_ohne_berufungsrecht`):** nur auf Antrag eines Beschlusses nach § 470; Z 3 nie bei der Strafberufung und nur bei Beweisbedarf; ohne Berufungsrecht (Brücke) ist die Zurückweisung zulässig.
* **Gerichtstag (`verweis_471_beispiele`, `gerichtstag_471_beispiele`, `lesarten_der_vorbereitungszeit_gehen_auseinander`):** sinngemäße Verweise samt Vorbehalt (die umstrittenen Verweise offen); Vorbereitungszeit über die Fristbausteine, bei verschiedenem Ausgang der Lesarten offen; unzustellbare Ladung.
* **Berufungsverhandlung (`berufungsverhandlung_473_beispiele`, `vernehmung_oder_protokolle`, `beweisaufnahme_ohne_neuerungsverbot`):** Vernehmung bei Bedenken, sonst Protokolle; Reihenfolge der Vorträge; letzte Äußerung.
* **Entscheidung (`sache_474_beispiele`, `aufhebung_475_beispiele`, `auftrag_folgt_katalogstelle`, `frist_wie_263_abs4`, `keine_frist_ohne_z2`, `erkenntnis_476_beispiele`, `undeutlichkeit_wahl`):** Erkenntnis in der Sache selbst; Verweisung je Katalogstelle; der Auftrag in der Berufungsverhandlung folgt der Katalogstelle; Auftrag zur Verhandlung und zur Diversion; § 476.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders. Die verwiesenen Paragraphen des § 471 sind in `sinngemaessGeltendeVorschriften` als Liste geführt, ihr Inhalt steht in den Modulen `VerhandlungsleitungOrdnung`, `GerichtstagOgh`, `EntscheidungOgh`, `BerufungOberlandesgericht` und `VerstaendigungVorsitzenderHaft`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 96 Mutanten, 93 gültig, 87 getötet, 6 überlebt, 3 ungültig. Alle sechs Überlebenden sind gleichwertig: die Operanden von `Wertung.oder` vertauscht in `nichtoeffentlicheBeratung`, `aufklaerungOderAbtretung`, `nochmaligeVernehmung`, `protokolleZugrundeLegen`, `auseinandersetzungMitBeweismittel` und `auftragZurVerhandlung`. Drei Sätze ohne brechenden Mutanten des Werkzeugs: `z3_nur_bei_beweisbedarf`, `beweisaufnahme_ohne_neuerungsverbot`, `undeutlichkeit_wahl` (Allsätze und Brücke); sechs Mutanten von Hand an den Definitionen, über die sie sprechen (`aufhebungInNichtoeffentlicherBeratung`, `beweisaufnahmeDesBerufungsgerichts`, `erkenntnisStattVerweisung`, `verweisungAnBezirksgericht`), wurden getötet. Für 16 Definitionen hat das Werkzeug keinen gültigen Mutanten (`gesetzesaenderungBeachtlich`, `zurueckweisungWegenUnbestimmterBezeichnung`, `prozessualenMangelBeachten`, `aufhebungInNichtoeffentlicherBeratung`, `verlesungZulaessig`, `beweisaufnahmeDesBerufungsgerichts`, `recht_letzteAeusserung`, `strafberufungImGerichtstag`, `wahrheitsbeweisAufnehmen`, `inDerSacheNachAufhebungDesFreispruchs`, `beweisergaenzungInDerBerufungsverhandlung`, `verweisungAnBezirksgericht`, `verweisungMitAuftragZurDiversion`, `konkreterAntragErforderlich`, `erkenntnisStattVerweisung`, `bindungAnDenFestgestelltenSachverhalt`); je ein Mutant von Hand (Ergebnis oder Art der Bedingung getauscht) wurde getötet. Die 14 Einträge von `sinngemaessGeltendeVorschriften` und alle Paare der Reihenfolge in `reihenfolgeEingehalten` sind einzeln durch Beispiele gebunden. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

Nach dem Fix der Review-Befunde (21. Dezember 2026, gezielter Lauf der geänderten Funktionen, `-j 2`): 26 Mutanten, 25 gültig, 25 getötet, 0 überlebt, 1 ungültig. Für `vorbereitungszeitNachLesart` bildet das Werkzeug keinen gültigen Mutanten; drei Mutanten von Hand (feste Zahl acht statt der Tage der Lesart, die Zählweise am Fristende statt der gewählten, drei Tage durch vier ersetzt) wurden getötet.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten als nicht modelliert genannt. Nicht gerechnet: der Inhalt der sinngemäß geltenden Vorschriften (in den genannten Modulen) und die Besetzung des Senats mit der Berichterstattung (§§ 13, 19).

* @nicht-modelliert p471/t1/satz2: Anmerkung des Gesetzgebers zur gescheiterten Zitatänderung der Novelle BGBl I 157/2024; ihr Inhalt (gemeint war § 286 Abs 2 zweiter Satz statt Abs 1a) wird in den Spannungen behandelt und als offener Verweis gerechnet (`umstritteneVerweise`), der Satz selbst ordnet nichts an (§ 471 Satz 2: „(___________ Anm. 1: Art. 1 Z 75 der Novelle BGBl. I Nr. …“)
* @nicht-modelliert p471/t1/satz3: Vermerk, dass die Anweisung der Novelle nicht durchgeführt werden konnte; der Inhalt (der Verweis auf § 286 Abs 1a bleibt im Text stehen) wird in den Spannungen behandelt und als offener Verweis gerechnet (`umstritteneVerweise`), der Satz selbst ordnet nichts an (§ 471 Satz 3: „Die Anweisung konnte nicht durchgeführt werden.)“)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 469 bis 471 StPO, §§ 473 bis 476 StPO, § 286 StPO, § 263 Abs 4 StPO, OGH RS0101741, RS0123355, RS0117418, RS0117419, RS0131763, RS0101736 | `beratung_469_beispiele`, `beschluesse_470_beispiele`, `z3_nur_bei_beweisbedarf`, `verweis_471_beispiele`, `berufungsverhandlung_473_beispiele`, `vernehmung_oder_protokolle`, `sache_474_beispiele`, `aufhebung_475_beispiele`, `erkenntnis_476_beispiele`

namespace AustrianLawLean.StPO.BerufungsverfahrenLandesgericht

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BerufungBezirksgericht (Berufungspunkt Katalogstelle berufungErgreifbar ausgangLesarten)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund Richtung)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Zaehlung mindestfristEnde mindestfristGewahrt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 469: Beratung in nichtöffentlicher Sitzung -/

/-- § 469: Das Landesgericht berät über die Berufung „nur dann“ in nichtöffentlicher Sitzung, wenn der Berichterstatter oder die Staatsanwaltschaft einen der im § 470 angeführten Beschlüsse beantragt. Fehlt der Antrag, ist die nichtöffentliche Beratung ausgeschlossen (es gibt dann den Gerichtstag nach § 471); liegt er vor, ist sie damit noch nicht angeordnet (`nichtGeregelt`).
    * @key p469/t1 -/
def nichtoeffentlicheBeratung (berichterstatterBeantragtBeschluss staatsanwaltschaftBeantragtBeschluss : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.oder (Wertung.ofBool berichterstatterBeantragtBeschluss) (Wertung.ofBool staatsanwaltschaftBeantragtBeschluss))

/-- Rechtsprechung (RS0101724) zu § 469, ein Rechtssatz zu einer früheren Fassung (1950): Wurde gegen ein Urteil im „vereinfachten Verfahren“ Berufung wegen Schuld und Strafe angemeldet und beziehen sich die Ausführungen ausschließlich auf die Strafe, muss das Berufungsgericht einen Gerichtstag zur öffentlichen Verhandlung auch über die Strafberufung anordnen. Der geltende Text der §§ 469 bis 476 nennt kein vereinfachtes Verfahren; ob der Rechtssatz heute noch gilt, ist eine Eingabe (Voreinstellung offen). Gilt er und liegen die drei Voraussetzungen vor, besteht die Pflicht (`besteht`); gilt er nicht oder fehlt eine Voraussetzung, sagt er nichts (`nichtGeregelt`); ist die Geltung offen, bleibt das Ergebnis offen.
    * Rechtsprechung zu § 469. -/
def gerichtstagAuchFuerDieStrafe (rechtssatzGilt : Wertung) (imVereinfachtenVerfahren schuldUndStrafeAngemeldet nurStrafeAusgefuehrt : Bool) : Ausgang :=
  if imVereinfachtenVerfahren && schuldUndStrafeAngemeldet && nurStrafeAusgefuehrt then vonWertungHinreichend rechtssatzGilt else .nichtGeregelt

/-- Rechtsprechung (RS0100576) zu § 469: Eine seit der Fällung des Urteils erster Instanz eingetretene Änderung der Gesetzeslage ist „nur dann“ für die Entscheidung der Rechtsmittelinstanz unbeachtlich, wenn diese über ein rein kassatorisches Rechtsmittel zu entscheiden hat. Ist das Rechtsmittel nicht rein kassatorisch, ist die Änderung beachtlich (`besteht`); bei einem rein kassatorischen Rechtsmittel sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 469. -/
def gesetzesaenderungBeachtlich (reinKassatorischesRechtsmittel : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht reinKassatorischesRechtsmittel)

/-- Beispiele zu § 469: Die nichtöffentliche Beratung setzt den Antrag voraus (ohne ihn ausgeschlossen); die Strafberufung im vereinfachten Verfahren (Rechtssatz zu früherer Fassung: Geltung als Eingabe, ohne Geltung nicht geregelt, bei offener Geltung offen); die Gesetzesänderung. -/
theorem beratung_469_beispiele :
    nichtoeffentlicheBeratung false false = .ausgeschlossen ∧ nichtoeffentlicheBeratung true false = .nichtGeregelt ∧
    nichtoeffentlicheBeratung false true = .nichtGeregelt ∧
    gerichtstagAuchFuerDieStrafe .ja true true true = .besteht ∧ gerichtstagAuchFuerDieStrafe .ja false true true = .nichtGeregelt ∧
    gerichtstagAuchFuerDieStrafe .ja true true false = .nichtGeregelt ∧ gerichtstagAuchFuerDieStrafe .nein true true true = .nichtGeregelt ∧
    gerichtstagAuchFuerDieStrafe .offen true true true = .offen ∧
    gesetzesaenderungBeachtlich .nein = .besteht ∧ gesetzesaenderungBeachtlich .ja = .nichtGeregelt ∧
    gesetzesaenderungBeachtlich .offen = .offen := by decide

/-! ## § 470: Beschlüsse in der nichtöffentlichen Beratung -/

/-- Wann die Berufung als unzulässig zurückzuweisen ist, hängt vom Berufungsrecht ab: Das Berufungsrecht fehlt, wenn die Person die Berufung in dieser Richtung nicht ergreifen kann (das Ergebnis von `BerufungBezirksgericht.berufungErgreifbar` ist `ausgeschlossen`). Ist das Ergebnis `besteht`, fehlt es nicht; ist es `offen` oder `nichtGeregelt`, bleibt die Frage offen. -/
def berufungsrechtFehlt (e : Ausgang) : Wertung :=
  match e with
  | .ausgeschlossen => .ja
  | .besteht => .nein
  | .offen | .nichtGeregelt => .offen

/-- § 470 Z 1 erster Teil: Das Landesgericht kann die Berufung als unzulässig zurückweisen, wenn sie zu spät angemeldet oder von einer Person ergriffen worden ist, der das Berufungsrecht überhaupt nicht oder nicht in der Richtung zusteht, in der es in Anspruch genommen wird, oder die darauf verzichtet hat. „Kann“ ist eine Ermächtigung: Liegt einer der Gründe vor, ist die Zurückweisung zulässig (`besteht`), sonst sagt die Vorschrift nichts (`nichtGeregelt`). Das fehlende Berufungsrecht ergibt sich aus `berufungsrechtFehlt` (Brücke zu `BerufungBezirksgericht.berufungErgreifbar`).
    * @key p470/t1/satz1
    * @key p470/z1 -/
def zurueckweisungWegenMangelsDerBerufung (zuSpaetAngemeldet berufungsrechtFehltOderVerzicht : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder zuSpaetAngemeldet berufungsrechtFehltOderVerzicht)

/-- § 470 Z 1 zweiter Teil: Ferner kann das Landesgericht die Berufung zurückweisen, wenn der Berufungswerber bei der Anmeldung der Berufung oder in ihrer Ausführung die Punkte des Erkenntnisses, durch die er sich beschwert findet, oder die Nichtigkeitsgründe, derentwegen allein die Berufung ergriffen worden ist, nicht deutlich und bestimmt bezeichnet hat. Die Bezeichnung ist eine Wertung (deutlich und bestimmt).
    * @key p470/z1 -/
def zurueckweisungWegenUnbestimmterBezeichnung (punkteOderGruendeNichtDeutlichUndBestimmt : Wertung) : Ausgang :=
  vonWertungHinreichend punkteOderGruendeNichtDeutlichUndBestimmt

/-- Rechtsprechung (RS0101730) zu § 470 Z 1: Ausschließlich das Berufungsgericht hat zu entscheiden, ob der Angeklagte Rechtsmittelverzicht abgegeben hat. Entscheidet ein anderes Gericht (das Erstgericht), ist das ausgeschlossen; entscheidet das Berufungsgericht, sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 470. -/
def entscheidungUeberRechtsmittelverzicht (entscheidetDasBerufungsgericht : Bool) : Ausgang :=
  if entscheidetDasBerufungsgericht then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0101914) zu § 470: Ein dem Urteil anhaftender prozessualer Mangel kann vom Berufungsgericht „nur dann“ beachtet werden, wenn die Mangelhaftigkeit von einer hierzu berechtigten Partei aufgegriffen wurde. Fehlt das, ist die Beachtung ausgeschlossen; liegt es vor, sagt der Rechtssatz sonst nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 470. -/
def prozessualenMangelBeachten (vonBerechtigterParteiAufgegriffen : Wertung) : Ausgang :=
  vonWertungNotwendig vonBerechtigterParteiAufgegriffen

/-- § 470 Z 2: Das Landesgericht kann beschließen, Aufklärungen über behauptete Formverletzungen einzuholen, oder seine eigene Unzuständigkeit aussprechen und die Strafsache an das zuständige Landesgericht abtreten. Beides sind Ermächtigungen; die Voraussetzung nennt der Text nur zum Teil: Die Aufklärung setzt behauptete Formverletzungen voraus, die Abtretung die eigene Unzuständigkeit (beides Wertungen, Eingaben). Liegt eine vor, besteht die Befugnis (`besteht`), sonst sagt die Vorschrift nichts.
    * @key p470/z2 -/
def aufklaerungOderAbtretung (formverletzungBehauptet eigeneUnzustaendigkeit : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder formverletzungBehauptet eigeneUnzustaendigkeit)

/-- Der Abschnitt des Berufungsverfahrens, in dem das Landesgericht entscheidet (nichtöffentliche Beratung vor dem Gerichtstag oder die Berufungsverhandlung). -/
inductive Abschnitt where
  /-- Die nichtöffentliche Beratung (§§ 469, 470). -/
  | nichtoeffentlicheBeratung
  /-- Der Gerichtstag zur öffentlichen Verhandlung (§§ 471, 473). -/
  | berufungsverhandlung
  deriving DecidableEq, Repr

/-- Das Gericht, an das die Sache zurückverwiesen wird (§ 470 Z 3, § 475 Abs 1). -/
inductive Zielgericht where
  /-- Das Bezirksgericht, das das Urteil gefällt hat. -/
  | dasselbeBezirksgericht
  /-- Ein anderes Bezirksgericht seines Sprengels. -/
  | anderesBezirksgerichtDesSprengels
  /-- Das örtlich zuständige Bezirksgericht. -/
  | oertlichZustaendigesBezirksgericht
  deriving DecidableEq, Repr

/-- Das Ziel der Zurückverweisung in § 470 Z 3 und § 475 Abs 1: das Bezirksgericht, das das Urteil gefällt hat, oder ein anderes Bezirksgericht seines Sprengels; „wenn aber das Urteil wegen örtlicher Unzuständigkeit des Gerichtes aufgehoben wird“, das örtlich zuständige Bezirksgericht. Im Fall der örtlichen Unzuständigkeit ist nur das örtlich zuständige Gericht Ziel (die beiden anderen sind ausgeschlossen), sonst die beiden ersten (`besteht`); das örtlich zuständige ist dann nicht geregelt. Ist das örtlich zuständige Bezirksgericht eines des Sprengels, gilt dort die dritte Alternative.
    * @key p470/z3 -/
def zurueckverweisungsziel (wegenOertlicherUnzustaendigkeit : Bool) (z : Zielgericht) : Ausgang :=
  match z, wegenOertlicherUnzustaendigkeit with
  | .oertlichZustaendigesBezirksgericht, true => .besteht
  | .oertlichZustaendigesBezirksgericht, false => .nichtGeregelt
  | _, true => .ausgeschlossen
  | _, false => .besteht

/-- § 470 Z 3 mit RS0101741, RS0101736 und RS0123355: Steht schon vor der öffentlichen Verhandlung fest, dass das Urteil aufzuheben und die Verhandlung in erster Instanz zu wiederholen oder nach dem 11. Hauptstück oder § 37 SMG vorzugehen ist, kann das Landesgericht der Berufung stattgeben, das Urteil aufheben und die Sache zurückverweisen. Das ist eine Ermächtigung (`besteht`, wenn das Feststehen vorliegt). Sie gilt nur in der nichtöffentlichen Beratung (RS0101736: in der Berufungsverhandlung ist der Auftrag nur im Fall des § 475 Abs 1 zulässig, sonst ausgeschlossen: dazu `auftragInDerBerufungsverhandlung`); nicht für die Strafberufung (RS0123355: diese müssen im Gerichtstag erledigt werden, ausgeschlossen); und nur, wenn sich die Notwendigkeit weiterer Beweisaufnahmen ergibt (RS0101741, „nur dann“).
    * @key p470/z3 -/
def aufhebungInNichtoeffentlicherBeratung (p : Berufungspunkt) (feststehtAufhebungUndWiederholungOderDiversion weitereBeweisaufnahmeNotwendig : Wertung) : Ausgang :=
  match p with
  | .strafe => .ausgeschlossen
  | _ =>
    match vonWertungNotwendig weitereBeweisaufnahmeNotwendig with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen
    | _ => vonWertungHinreichend feststehtAufhebungUndWiederholungOderDiversion

/-- Rechtsprechung (RS0125533) zu §§ 470 und 471: Das Rechtsmittelgericht hat stets nur auf Grund der Urteilsausfertigung zu entscheiden; weicht diese vom verkündeten Urteil ab oder ist sie undeutlich, darf es bei seiner Entscheidung amtswegig darauf keine Rücksicht nehmen (ausgeschlossen).
    * Rechtsprechung zu § 470. -/
def abweichungDerAusfertigungBeruecksichtigen (ausfertigungWeichtAbOderUndeutlich : Bool) : Ausgang :=
  if ausfertigungWeichtAbOderUndeutlich then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 470: Zurückweisung bei Verspätung, fehlendem Berufungsrecht (Brücke: `berufungsrechtFehlt` mit dem Ergebnis von `BerufungBezirksgericht.berufungErgreifbar`: der Privatbeteiligte ist wegen der Strafe nicht berufungsberechtigt), Unbestimmtheit; Z 3: Ziel der Zurückverweisung; die Strafberufung ist ausgeschlossen (die Berufungsverhandlung: `aufhebung_475_beispiele`). -/
theorem beschluesse_470_beispiele :
    zurueckweisungWegenMangelsDerBerufung .ja .nein = .besteht ∧ zurueckweisungWegenMangelsDerBerufung .nein .nein = .nichtGeregelt ∧
    zurueckweisungWegenMangelsDerBerufung .nein .offen = .offen ∧
    berufungsrechtFehlt .ausgeschlossen = .ja ∧ berufungsrechtFehlt .besteht = .nein ∧ berufungsrechtFehlt .nichtGeregelt = .offen ∧
    zurueckweisungWegenUnbestimmterBezeichnung .ja = .besteht ∧ zurueckweisungWegenUnbestimmterBezeichnung .nein = .nichtGeregelt ∧
    entscheidungUeberRechtsmittelverzicht false = .ausgeschlossen ∧ entscheidungUeberRechtsmittelverzicht true = .nichtGeregelt ∧
    prozessualenMangelBeachten .nein = .ausgeschlossen ∧ prozessualenMangelBeachten .ja = .nichtGeregelt ∧
    aufklaerungOderAbtretung .ja .nein = .besteht ∧ aufklaerungOderAbtretung .nein .nein = .nichtGeregelt ∧
    zurueckverweisungsziel false .dasselbeBezirksgericht = .besteht ∧ zurueckverweisungsziel false .anderesBezirksgerichtDesSprengels = .besteht ∧
    zurueckverweisungsziel true .oertlichZustaendigesBezirksgericht = .besteht ∧ zurueckverweisungsziel true .dasselbeBezirksgericht = .ausgeschlossen ∧
    zurueckverweisungsziel false .oertlichZustaendigesBezirksgericht = .nichtGeregelt ∧
    aufhebungInNichtoeffentlicherBeratung .schuld .ja .ja = .besteht ∧ aufhebungInNichtoeffentlicherBeratung .strafe .ja .ja = .ausgeschlossen ∧
    aufhebungInNichtoeffentlicherBeratung .schuld .ja .nein = .ausgeschlossen ∧ aufhebungInNichtoeffentlicherBeratung .schuld .nein .ja = .nichtGeregelt ∧
    aufhebungInNichtoeffentlicherBeratung .schuld .ja .offen = .offen ∧
    abweichungDerAusfertigungBeruecksichtigen true = .ausgeschlossen ∧ abweichungDerAusfertigungBeruecksichtigen false = .nichtGeregelt := by decide

/-- Die Brücke von § 470 Z 1 zu § 464 ff.: Fehlt das Berufungsrecht nach dem Ergebnis von `BerufungBezirksgericht.berufungErgreifbar`, ist die Zurückweisung zulässig. Der Privatbeteiligte hat wegen der Strafe kein Berufungsrecht, seine Berufung wegen der Strafe kann deshalb zurückgewiesen werden. -/
theorem zurueckweisung_ohne_berufungsrecht (zuSpaet : Wertung) (u : AustrianLawLean.StPO.BeweiswuerdigungFreispruch.Urteilsart) (g : Nichtigkeitsgrund)
    (r : Richtung) (a e erbe : Wertung) (nurAnr zugleich : Bool)
    (h : berufungErgreifbar .privatbeteiligter r .strafe u g a e erbe nurAnr zugleich = .ausgeschlossen) :
    zurueckweisungWegenMangelsDerBerufung zuSpaet (berufungsrechtFehlt (berufungErgreifbar .privatbeteiligter r .strafe u g a e erbe nurAnr zugleich)) = .besteht := by
  rw [h]; simp [zurueckweisungWegenMangelsDerBerufung, berufungsrechtFehlt, vonWertungHinreichend, Wertung.oder]
  cases zuSpaet <;> rfl

/-- Der Beschluss nach § 470 Z 3 gilt für die Strafberufung nie (RS0123355), für jeden anderen Punkt nur bei Notwendigkeit weiterer Beweisaufnahmen (RS0101741): Ohne diese Notwendigkeit ist er ausgeschlossen. -/
theorem z3_nur_bei_beweisbedarf (p : Berufungspunkt) (f : Wertung) (h : p ≠ .strafe) :
    aufhebungInNichtoeffentlicherBeratung p f .nein = .ausgeschlossen := by
  cases p <;> simp_all [aufhebungInNichtoeffentlicherBeratung, vonWertungNotwendig]

/-! ## § 471: Gerichtstag zur öffentlichen Verhandlung -/

/-- Die Vorschriften, die § 471 Satz 1 sinngemäß für die Anberaumung und Durchführung des Gerichtstags und die Entscheidung über die Berufung gelten lässt: §§ 233 bis 237, § 286 Abs 1, § 287, § 288 Abs 2 Z 3 erster Satz, § 289, § 290, § 293 Abs 4, § 294, § 295 und § 296a. Jeder Eintrag ist ein Tripel aus Paragraph (Nummer), Buchstabenzusatz des Paragraphen („a“ bei § 296a) und Absatz (leer: die ganze Vorschrift). Der im Text genannte § 286 Abs 1a ist durch BGBl I 157/2024 aufgehoben und steht nicht in der Liste (`umstritteneVerweise`, Spannung im Modulkopf). -/
def sinngemaessGeltendeVorschriften : List (Nat × String × String) :=
  [(233, "", ""), (234, "", ""), (235, "", ""), (236, "", ""), (237, "", ""), (286, "", "1"), (287, "", ""), (288, "", "2 Z 3 erster Satz"), (289, "", ""),
   (290, "", ""), (293, "", "4"), (294, "", ""), (295, "", ""), (296, "a", "")]

/-- Die Verweise des § 471 Satz 1, deren Geltung offen ist: § 286 Abs 1a (im Text genannt, aufgehoben) und § 286 Abs 2 zweiter Satz (von der Novelle BGBl I 157/2024 gemeint, „die Anweisung konnte nicht durchgeführt werden“). Zwei Lesarten: Der Verweis gilt, wie er gemeint war, oder er geht ins Leere. -/
def umstritteneVerweise : List (Nat × String × String) :=
  [(286, "", "1a"), (286, "", "2 zweiter Satz")]

/-- § 471 Satz 1: Für die Anberaumung und Durchführung des Gerichtstags und für die Entscheidung über die Berufung gelten die genannten Vorschriften sinngemäß, „soweit im Folgenden nicht anderes bestimmt wird“. Die Vorschrift gilt (`besteht`), wenn sie in der Liste steht und das Folgende nichts anderes bestimmt; bestimmt es anderes, bleibt sie nicht geregelt; steht sie nicht in der Liste, sagt § 471 nichts. Bei den umstrittenen Verweisen (§ 286 Abs 1a und Abs 2 zweiter Satz) geht die Rechnung nach beiden Lesarten (gemeint oder ins Leere) und gibt bei verschiedenem Ergebnis ‚offen‘.
    * @key p471/t1/satz1 -/
def sinngemaessAnwendbar (paragraph : Nat) (zusatz absatz : String) (folgendesBestimmtAnderes : Wertung) : Ausgang :=
  let gilt := vonWertungHinreichend (Wertung.nicht folgendesBestimmtAnderes)
  if (paragraph, zusatz, absatz) ∈ sinngemaessGeltendeVorschriften then gilt
  else if (paragraph, zusatz, absatz) ∈ umstritteneVerweise then ausgangLesarten gilt .nichtGeregelt
  else .nichtGeregelt

/-- Beispiele zu § 471: Alle 14 Vorschriften der Liste gelten, soweit das Folgende nichts anderes bestimmt; die umstrittenen Verweise (§ 286 Abs 1a und Abs 2 zweiter Satz) sind offen, solange nicht feststeht, dass das Folgende anderes bestimmt; andere Vorschriften sind nicht erfasst. -/
theorem verweis_471_beispiele :
    sinngemaessAnwendbar 233 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 237 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 238 "" "" .nein = .nichtGeregelt ∧
    sinngemaessAnwendbar 286 "" "1" .nein = .besteht ∧ sinngemaessAnwendbar 286 "" "1a" .nein = .offen ∧
    sinngemaessAnwendbar 286 "" "1a" .ja = .nichtGeregelt ∧ sinngemaessAnwendbar 286 "" "1a" .offen = .offen ∧
    sinngemaessAnwendbar 286 "" "2 zweiter Satz" .nein = .offen ∧ sinngemaessAnwendbar 286 "" "2 zweiter Satz" .ja = .nichtGeregelt ∧
    sinngemaessAnwendbar 286 "" "2" .nein = .nichtGeregelt ∧
    sinngemaessAnwendbar 234 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 235 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 236 "" "" .nein = .besteht ∧
    sinngemaessAnwendbar 287 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 288 "" "2 Z 3 erster Satz" .nein = .besteht ∧
    sinngemaessAnwendbar 289 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 290 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 293 "" "4" .nein = .besteht ∧
    sinngemaessAnwendbar 294 "" "" .nein = .besteht ∧ sinngemaessAnwendbar 295 "" "" .nein = .besteht ∧
    sinngemaessAnwendbar 296 "a" "" .nein = .besteht ∧ sinngemaessAnwendbar 296 "" "" .nein = .nichtGeregelt ∧ sinngemaessAnwendbar 293 "" "4" .ja = .nichtGeregelt ∧
    sinngemaessAnwendbar 293 "" "4" .offen = .offen ∧ sinngemaessAnwendbar 293 "" "3" .nein = .nichtGeregelt := by decide

/-- Die zwei Lesarten der Zahl der Vorbereitungstage vor dem Gerichtstag über die Berufung (§ 471 Satz 1 mit § 286 Abs 1 Satz 2). -/
inductive LesartVorbereitung where
  /-- § 286 Abs 1 Satz 2: acht Tage. -/
  | achtTage
  /-- RS0113427 (Rechtssatz zu früherer Fassung): wenigstens drei Tage bleiben frei. -/
  | dreiTage
  deriving DecidableEq, Repr

/-- Die Zahl der Tage der Lesart. -/
def LesartVorbereitung.tage : LesartVorbereitung → Nat
  | .achtTage => 8
  | .dreiTage => 3

/-- § 471 Satz 1 mit § 286 Abs 1 Satz 2, eine Lesart: Ob dem Angeklagten von der Ladung bis zum Gerichtstag die Vorbereitungszeit bleibt. Die Frist rechnet `VorbereitungHauptverhandlung.mindestfristEnde` (Ende ohne und mit Verschiebung nach § 84 Abs 1 Z 5) und `VorbereitungHauptverhandlung.mindestfristGewahrt` mit der Zählweise als Eingabe (ob der Gerichtstag nach dem Fristende liegen muss oder am Fristende liegen darf). Der Beginn ist der Tag der Ladung (der Text nennt keinen; Annahme wie in § 221 Abs 2). -/
def vorbereitungszeitNachLesart (l : LesartVorbereitung) (k : Fristkalender) (z : Zaehlung) (ladung gerichtstag : Tag) : Wertung :=
  mindestfristGewahrt z (mindestfristEnde k ladung l.tage) gerichtstag

/-- § 471 Satz 1 mit § 286 Abs 1 Satz 2 und RS0113427: Die Vorbereitungszeit vor dem Gerichtstag über die Berufung. Nach dem Wortlaut sind es acht Tage, nach dem Rechtssatz zu früherer Fassung wenigstens drei freie Tage (Spannung im Modulkopf). Ob der Rechtssatz gilt, ist eine Eingabe (Voreinstellung offen): `ja` rechnet mit drei Tagen, `nein` mit acht; bei `offen` gehen beide Lesarten in die Rechnung ein, und ein Unterschied bleibt offen. Das Ergebnis ist eine Wertung (`ja`: die Zeit bleibt).
    * @key p471/t1/satz1 -/
def vorbereitungszeitBleibt (rechtssatzDreiTageGilt : Wertung) (k : Fristkalender) (z : Zaehlung) (ladung gerichtstag : Tag) : Wertung :=
  match rechtssatzDreiTageGilt with
  | .ja => vorbereitungszeitNachLesart .dreiTage k z ladung gerichtstag
  | .nein => vorbereitungszeitNachLesart .achtTage k z ladung gerichtstag
  | .offen =>
    let a := vorbereitungszeitNachLesart .achtTage k z ladung gerichtstag
    let d := vorbereitungszeitNachLesart .dreiTage k z ladung gerichtstag
    if a = d then a else .offen

/-- Ladung am 7. Dezember 2026 (Montag), Gerichtstag am 14. Dezember (sieben Tage später): Nach acht Tagen bleibt die Zeit nicht (das Ende ist der 15. Dezember), nach drei Tagen bleibt sie (das Ende ist der 10. Dezember); die Lesarten gehen auseinander, das Ergebnis ist offen. Eine Ladung am Tag 1 und ein Gerichtstag am Tag 4 genügen auch bei drei freien Tagen nicht. -/
theorem lesarten_der_vorbereitungszeit_gehen_auseinander :
    vorbereitungszeitBleibt .nein (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 14) = .nein ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 14) = .ja ∧
    vorbereitungszeitBleibt .offen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 14) = .offen ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende 1 4 = .nein := by
  decide +kernel

/-- Warum die Ladung zum Gerichtstag unzustellbar war. -/
inductive Unzustellbarkeit where
  /-- Der Angeklagte war ohne sein Zutun außerstande, die an seine frühere Adresse gerichtete Ladung zur Kenntnis zu nehmen (zum Beispiel wegen Untersuchungshaft in anderer Sache). -/
  | ohneZutunDesAngeklagten
  /-- Der Angeklagte entzieht sich der Zustellung. -/
  | entziehung
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097338, RS0074885) zu § 471: Keine Berufungsverhandlung, wenn der anwaltlich nicht vertretene Angeklagte ohne sein Zutun außerstande war, die an seine frühere Adresse gerichtete Ladung zur Kenntnis zu nehmen (ausgeschlossen). Entzieht er sich der Zustellung der Ladung, ist das ein schlüssiger Verzicht auf die Beteiligung, und der Gerichtstag ist trotz Unzustellbarkeit nicht gehindert (`besteht`, Brücke zu `GerichtstagOgh.gerichtstagBeiEntziehungVonDerZustellung`). Sonst sagen die Rechtssätze nichts.
    * Rechtsprechung zu § 471. -/
def berufungsverhandlungBeiUnzustellbarerLadung (anwaltlichVertreten : Bool) (u : Unzustellbarkeit) : Ausgang :=
  match u with
  | .ohneZutunDesAngeklagten => if anwaltlichVertreten then .nichtGeregelt else .ausgeschlossen
  | .entziehung => AustrianLawLean.StPO.GerichtstagOgh.gerichtstagBeiEntziehungVonDerZustellung true true
  | .andererGrund => .nichtGeregelt

/-- Beispiele zu § 471: Vorbereitungszeit (Ladung Montag, 7. Dezember 2026; acht Tage enden Dienstag, 15. Dezember, drei Tage Donnerstag, 10. Dezember; der Gerichtstag muss nach dem Fristende liegen): acht Tage: ab dem 16. Dezember ja, am 15. Dezember nein; drei Tage: ab dem 11. Dezember ja, am 10. Dezember nein; beide Lesarten ja am 16. Dezember; die Zählweise am Fristende (Gerichtstag am 10. Dezember bei drei Tagen ja); fällt das Ende auf einen Sonntag (Ladung 24. Dezember, drei Tage enden am 27. Dezember, verschoben auf Montag, 28. Dezember), bleibt es für den 28. Dezember offen; und die unzustellbare Ladung. -/
theorem gerichtstag_471_beispiele :
    vorbereitungszeitBleibt .nein (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 16) = .ja ∧
    vorbereitungszeitBleibt .nein (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 15) = .nein ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 11) = .ja ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 10) = .nein ∧
    vorbereitungszeitBleibt .offen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 16) = .ja ∧
    vorbereitungszeitBleibt .offen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 7) (tagNr 2026 12 10) = .nein ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungAmFristendeZulaessig (tagNr 2026 12 7) (tagNr 2026 12 10) = .ja ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 24) (tagNr 2026 12 28) = .offen ∧
    vorbereitungszeitBleibt .ja (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende (tagNr 2026 12 24) (tagNr 2026 12 29) = .ja ∧
    berufungsverhandlungBeiUnzustellbarerLadung false .ohneZutunDesAngeklagten = .ausgeschlossen ∧
    berufungsverhandlungBeiUnzustellbarerLadung true .ohneZutunDesAngeklagten = .nichtGeregelt ∧
    berufungsverhandlungBeiUnzustellbarerLadung false .entziehung = .besteht ∧
    berufungsverhandlungBeiUnzustellbarerLadung true .andererGrund = .nichtGeregelt := by decide +kernel

/-! ## § 473: Berufungsverhandlung -/

/-- § 473 Abs 1 Satz 1 mit RS0098111: Für die Vernehmung des Angeklagten, von Zeugen und Sachverständigen sind die für die Hauptverhandlung vor dem Landesgericht als Schöffengericht geltenden Bestimmungen anzuwenden. Eine Vorschrift ist anzuwenden (`besteht`), wenn sie die Vernehmung in der Hauptverhandlung vor dem Schöffengericht betrifft (Wertung: ob eine Vorschrift dazu gehört, ist Subsumtion); sonst sagt der Satz nichts. § 238 gehört nicht zu den im Rechtsmittelverfahren zu beachtenden Vorschriften (RS0098111, ausgeschlossen); das schlägt eine offene oder bejahte Subsumtion.
    * @key p473/abs1/satz1 -/
def hauptverhandlungsvorschriftAnwendbar (paragraph : Nat) (betrifftVernehmungImSchoeffenverfahren : Wertung) : Ausgang :=
  if paragraph = 238 then .ausgeschlossen else vonWertungHinreichend betrifftVernehmungImSchoeffenverfahren

/-- Das, was im Berufungsverfahren verlesen werden kann. -/
inductive Verlesbares where
  /-- Das Protokoll der Hauptverhandlung. -/
  | hauptverhandlungsprotokoll
  /-- Das Urteil samt den Entscheidungsgründen. -/
  | urteilMitGruenden
  /-- Eine vorgelegte, sonst nicht verlesene Urkunde. -/
  | sonstigeUrkunde
  deriving DecidableEq, Repr

/-- § 473 Abs 1 Satz 2: Das Protokoll der Hauptverhandlung kann ebenso verlesen werden wie das Urteil samt den Entscheidungsgründen. „Kann“: Die Verlesung ist zulässig (`besteht`); für anderes sagt der Satz nichts.
    * @key p473/abs1/satz2 -/
def verlesungZulaessig (v : Verlesbares) : Ausgang :=
  match v with
  | .hauptverhandlungsprotokoll | .urteilMitGruenden => .besteht
  | .sonstigeUrkunde => .nichtGeregelt

/-- Rechtsprechung (RS0132298) zu § 473: Nicht prozessförmig vorgekommene Beweise (zum Beispiel bloß vorgelegte, mangels Verlesung nicht vorgekommene Urkunden) dürfen im Berufungsurteil gar nicht berücksichtigt werden (ausgeschlossen). Prozessförmig Vorgekommenes sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 473. -/
def beweisBeruecksichtigbar (prozessfoermigVorgekommen : Bool) : Ausgang :=
  if prozessfoermigVorgekommen then .nichtGeregelt else .ausgeschlossen

/-- § 473 Abs 2 Satz 1 mit RS0131763: Zeugen und Sachverständige, die bereits vor dem Bezirksgericht vernommen worden sind, sind nochmals abzuhören, wenn das Landesgericht gegen die Richtigkeit der auf ihre Aussagen gegründeten Feststellungen Bedenken hegt oder die Vernehmung neuer Zeugen oder Sachverständiger über dieselben Tatsachen notwendig findet. Liegt einer der Fälle vor, besteht die Pflicht (`besteht`); übernimmt das Gericht die Feststellungen als zutreffend, besteht keine Verpflichtung (RS0131763: `nichtGeregelt`, kein Verbot).
    * @key p473/abs2/satz1 -/
def nochmaligeVernehmung (bedenkenGegenFeststellungen neueVernehmungNotwendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder bedenkenGegenFeststellungen neueVernehmungNotwendig)

/-- § 473 Abs 2 Satz 2: Außer diesem Falle hat das Landesgericht die in erster Instanz aufgenommenen Protokolle seiner Entscheidung zugrunde zu legen (`besteht`, wenn weder Bedenken noch notwendige neue Vernehmung vorliegen).
    * @key p473/abs2/satz2 -/
def protokolleZugrundeLegen (bedenkenGegenFeststellungen neueVernehmungNotwendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht (Wertung.oder bedenkenGegenFeststellungen neueVernehmungNotwendig))

/-- Die nochmalige Vernehmung und die Zugrundelegung der Protokolle schließen einander aus: Besteht die eine Pflicht, besteht die andere nicht. -/
theorem vernehmung_oder_protokolle (b n : Wertung) :
    nochmaligeVernehmung b n = .besteht → protokolleZugrundeLegen b n ≠ .besteht := by
  cases b <;> cases n <;> decide

/-- Rechtsprechung (RS0132297, RS0135298) zu § 473: Eine aus Art 6 MRK ableitbare Begründungspflicht des Berufungsgerichts bei Ablehnung eines Beweisantrags (und eine Pflicht zur Auseinandersetzung mit Beweismitteln) besteht nur, wenn der Antrag die Erfordernisse des § 55 Abs 1 erfüllt, es sei denn, das Berufungsgericht hegt von sich aus Bedenken gegen die Feststellungen zu entscheidenden Tatsachen. Fehlt beides, ist die Pflicht ausgeschlossen; sonst sagen die Rechtssätze nichts.
    * Rechtsprechung zu § 473. -/
def auseinandersetzungMitBeweismittel (antragErfuelltErfordernisseDes55 bedenkenVonSichAus : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.oder antragErfuelltErfordernisseDes55 bedenkenVonSichAus)

/-- Rechtsprechung (RS0117418, RS0117419) zu § 473: Abs 1 und 2 beziehen sich ausschließlich auf Erkenntnisse über eine Berufung wegen des Ausspruchs über die Schuld und auf solche, die auf Grund erfolgreicher Nichtigkeitsberufung wegen Z 9 und 10 des § 281 (oder amtswegiger Wahrnehmung) in der Sache selbst getroffen werden. Für die Berufung wegen der Strafe und der privatrechtlichen Ansprüche gelten Abs 1 und 2 nach dem Rechtssatz nicht (ausgeschlossen); für die Nichtigkeitsberufung mit anderen Gründen auch nicht.
    * Rechtsprechung zu § 473. -/
def anwendungsbereichAbs1Und2 (p : Berufungspunkt) (grundIstZ9OderZ10 : Bool) : Ausgang :=
  match p with
  | .schuld => .besteht
  | .nichtigkeit => if grundIstZ9OderZ10 then .besteht else .ausgeschlossen
  | .strafe | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- Rechtsprechung (RS0117419) zu § 473: Für die Berufung wegen des Ausspruchs über die Schuld, die Strafe und die privatrechtlichen Ansprüche gilt kein Neuerungsverbot; eine Beweisaufnahme des Berufungsgerichts ist zulässig und erforderlichenfalls geboten (`besteht`). In Erledigung einer Berufung wegen Nichtigkeitsgründen findet eine Beweisaufnahme „nur“ unter der vorläufigen Annahme statt, dass sich die Berufung als begründet erweist (sonst ausgeschlossen). Die Brücke zum Neuerungsverbot ist `BerufungBezirksgericht.neuerungsverbotGilt`.
    * Rechtsprechung zu § 473. -/
def beweisaufnahmeDesBerufungsgerichts (p : Berufungspunkt) (vorlaeufigAngenommenBegruendet : Wertung) : Ausgang :=
  match p with
  | .schuld | .strafe | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .besteht
  | .nichtigkeit => vonWertungNotwendig vorlaeufigAngenommenBegruendet
  | .sonstiger => .nichtGeregelt

/-- Die Beweisaufnahme ist zulässig, wo das Neuerungsverbot nicht gilt: Gilt das Neuerungsverbot für den Punkt nicht (ausgeschlossen), ist die Beweisaufnahme zulässig. -/
theorem beweisaufnahme_ohne_neuerungsverbot (p : Berufungspunkt) (w : Wertung)
    (h : AustrianLawLean.StPO.BerufungBezirksgericht.neuerungsverbotGilt p = .ausgeschlossen) :
    beweisaufnahmeDesBerufungsgerichts p w = .besteht := by
  cases p <;> simp_all [AustrianLawLean.StPO.BerufungBezirksgericht.neuerungsverbotGilt, beweisaufnahmeDesBerufungsgerichts]

/-- Der Ablauf des Gerichtstags nach § 473 Abs 3 bis 5. -/
inductive Schritt where
  /-- Abs 3: Begründung durch den, der die Berufung einlegte. -/
  | begruendung
  /-- Abs 3: Erwiderung des Gegners. -/
  | erwiderung
  /-- Abs 4: die letzte Äußerung des Angeklagten oder seines Verteidigers. -/
  | letzteAeusserung
  /-- Abs 5: der Rückzug zur Beratung und Beschlussfassung. -/
  | beratung
  deriving DecidableEq, Repr, Ord

/-- § 473 Abs 3: Sodann wird der, der die Berufung einlegte, zu ihrer Begründung und sodann der Gegner zur Erwiderung aufgefordert. § 473 Abs 5: Hierauf zieht sich das Landesgericht zur Beratung und Beschlussfassung zurück. Die Reihenfolge ist die Reihenfolge der Konstruktoren von `Schritt` („sodann“, „hierauf“); ein Schritt darf nur nach den früheren stattfinden.
    * @key p473/abs3
    * @key p473/abs5 -/
def reihenfolgeEingehalten (davor danach : Schritt) : Bool := decide (compare davor danach = .lt)

/-- § 473 Abs 4: Dem Angeklagten oder seinem Verteidiger gebührt jedenfalls das Recht der letzten Äußerung (`besteht`); für andere Beteiligte sagt der Absatz nichts.
    * @key p473/abs4 -/
def recht_letzteAeusserung (b : AustrianLawLean.StPO.GerichtstagOgh.Beteiligter) : Ausgang :=
  match b with
  | .angeklagter | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zu § 473: Die Verweisung auf die Hauptverhandlung (aber nicht auf § 238), die Verlesung, die Vernehmung, der Anwendungsbereich und die Beweisaufnahme (Brücke zum Neuerungsverbot der Berufung), die Reihenfolge und die letzte Äußerung. -/
theorem berufungsverhandlung_473_beispiele :
    hauptverhandlungsvorschriftAnwendbar 238 .ja = .ausgeschlossen ∧ hauptverhandlungsvorschriftAnwendbar 238 .offen = .ausgeschlossen ∧
    hauptverhandlungsvorschriftAnwendbar 240 .ja = .besteht ∧ hauptverhandlungsvorschriftAnwendbar 240 .nein = .nichtGeregelt ∧
    hauptverhandlungsvorschriftAnwendbar 240 .offen = .offen ∧
    verlesungZulaessig .hauptverhandlungsprotokoll = .besteht ∧ verlesungZulaessig .urteilMitGruenden = .besteht ∧
    verlesungZulaessig .sonstigeUrkunde = .nichtGeregelt ∧
    beweisBeruecksichtigbar false = .ausgeschlossen ∧ beweisBeruecksichtigbar true = .nichtGeregelt ∧
    nochmaligeVernehmung .ja .nein = .besteht ∧ nochmaligeVernehmung .nein .ja = .besteht ∧
    nochmaligeVernehmung .nein .nein = .nichtGeregelt ∧ nochmaligeVernehmung .nein .offen = .offen ∧
    protokolleZugrundeLegen .nein .nein = .besteht ∧ protokolleZugrundeLegen .ja .nein = .nichtGeregelt ∧
    protokolleZugrundeLegen .offen .nein = .offen ∧
    auseinandersetzungMitBeweismittel .nein .nein = .ausgeschlossen ∧ auseinandersetzungMitBeweismittel .ja .nein = .nichtGeregelt ∧
    auseinandersetzungMitBeweismittel .nein .ja = .nichtGeregelt ∧
    anwendungsbereichAbs1Und2 .schuld false = .besteht ∧ anwendungsbereichAbs1Und2 .nichtigkeit true = .besteht ∧
    anwendungsbereichAbs1Und2 .nichtigkeit false = .ausgeschlossen ∧ anwendungsbereichAbs1Und2 .strafe true = .ausgeschlossen ∧
    beweisaufnahmeDesBerufungsgerichts .schuld .nein = .besteht ∧ beweisaufnahmeDesBerufungsgerichts .strafe .nein = .besteht ∧
    beweisaufnahmeDesBerufungsgerichts .nichtigkeit .nein = .ausgeschlossen ∧ beweisaufnahmeDesBerufungsgerichts .nichtigkeit .ja = .nichtGeregelt ∧
    reihenfolgeEingehalten .begruendung .erwiderung = true ∧ reihenfolgeEingehalten .erwiderung .begruendung = false ∧
    reihenfolgeEingehalten .erwiderung .letzteAeusserung = true ∧ reihenfolgeEingehalten .letzteAeusserung .erwiderung = false ∧
    reihenfolgeEingehalten .letzteAeusserung .beratung = true ∧ reihenfolgeEingehalten .beratung .letzteAeusserung = false ∧
    reihenfolgeEingehalten .beratung .beratung = false ∧ reihenfolgeEingehalten .begruendung .begruendung = false ∧
    recht_letzteAeusserung .angeklagter = .besteht ∧ recht_letzteAeusserung .verteidiger = .besteht ∧
    recht_letzteAeusserung .staatsanwaltschaft = .nichtGeregelt := by decide

/-! ## § 474: Entscheidung in der Sache selbst -/

/-- § 474: Nach Maßgabe der folgenden Bestimmungen erkennt das Landesgericht in der Sache selbst nach den für das Landesgericht als Schöffengericht geltenden Bestimmungen, es sei denn, dass die Berufung als unzulässig oder unbegründet zurückgewiesen wird oder sich das angerufene Landesgericht für unzuständig erklärt. Im Ausnahmefall erkennt das Gericht nicht in der Sache selbst (ausgeschlossen); sonst erkennt es in der Sache selbst, soweit nicht die folgenden Bestimmungen (§§ 475, 476) anderes vorsehen (`besteht` wenn nicht anders; sonst `nichtGeregelt`).
    * @key p474/t1 -/
def erkenntnisInDerSacheSelbst (zurueckgewiesenUnzulaessigOderUnbegruendet unzustaendigErklaert : Bool) (folgendeBestimmungenSehenAnderesVor : Wertung) : Ausgang :=
  if zurueckgewiesenUnzulaessigOderUnbegruendet || unzustaendigErklaert then .ausgeschlossen
  else vonWertungHinreichend (Wertung.nicht folgendeBestimmungenSehenAnderesVor)

/-- Rechtsprechung (RS0120535) zu § 474: Das über eine Strafberufung im Gerichtstag erkennende Berufungsgericht hat stets in der Sache selbst und nicht bloß kassatorisch zu entscheiden (`besteht`).
    * Rechtsprechung zu § 474. -/
def strafberufungImGerichtstag (p : Berufungspunkt) (a : Abschnitt) : Ausgang :=
  match p, a with
  | .strafe, .berufungsverhandlung => .besteht
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0128871) zu §§ 470 und 474, erste Frage: Nimmt das Berufungsgericht auf Grund der erstinstanzlichen Feststellungen Verjährung der Strafbarkeit an, hat es auf Grund materieller Nichtigkeit in der Sache selbst mit Freispruch vorzugehen (`besteht`). Sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 474. -/
def freispruchBeiVerjaehrung (verjaehrungAufGrundDerErstinstanzlichenFeststellungen : Bool) : Ausgang :=
  if verjaehrungAufGrundDerErstinstanzlichenFeststellungen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0128871) zu §§ 470 und 474, zweite Frage: Bei Verjährung auf Grund der erstinstanzlichen Feststellungen ist die Zurückweisung der Sache an das Erstgericht ausgeschlossen. Sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 474. -/
def zurueckweisungBeiVerjaehrung (verjaehrungAufGrundDerErstinstanzlichenFeststellungen : Bool) : Ausgang :=
  if verjaehrungAufGrundDerErstinstanzlichenFeststellungen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0124362) zu § 474: In erster Instanz unterlassene Feststellungen können vom Berufungsgericht nur nach Maßgabe der Bestimmungen über das Verfahren in der Sache selbst nachgeholt werden. Hat es seine Feststellungen ohne jedes Beweisverfahren getroffen, hat es § 474 verletzt (ausgeschlossen).
    * Rechtsprechung zu § 474. -/
def feststellungenNachholen (beweisverfahrenDurchgefuehrt : Bool) : Ausgang :=
  if beweisverfahrenDurchgefuehrt then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0120536) zu § 474: Dem in der Sache selbst entscheidenden Berufungsgericht obliegt die Aufnahme des angebotenen Wahrheitsbeweises, wenn es der Ansicht ist, dass einzelne im Rahmen einer tatbestandlichen Handlungseinheit getätigte Äußerungen als straferschwerend in Betracht kommen. Die Ansicht ist eine Wertung.
    * Rechtsprechung zu § 474. -/
def wahrheitsbeweisAufnehmen (aeusserungenStraferschwerend : Wertung) : Ausgang :=
  vonWertungHinreichend aeusserungenStraferschwerend

/-- Rechtsprechung (RS0101850) zu § 474: Nach Aufhebung des erstgerichtlichen Freispruchs in Stattgebung der Berufung der Staatsanwaltschaft hat das Berufungsgericht über die angeklagte Tat nach seiner eigenen rechtlichen Überzeugung vorzugehen, ohne an die Meinung des öffentlichen Anklägers über die Subsumtion gebunden zu sein (ausgeschlossen).
    * Rechtsprechung zu § 474. -/
def bindungAnSubsumtionDesAnklaegers (freispruchAufBerufungDerStaatsanwaltschaftAufgehoben : Bool) : Ausgang :=
  if freispruchAufBerufungDerStaatsanwaltschaftAufgehoben then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0096159) zu §§ 473 und 474: Das Berufungsgericht darf nach Aufhebung eines freisprechenden Urteils „nur dann“ in der Sache selbst entscheiden, wenn es im Urteil die Tatsachen nach einem mängelfreien Verfahren mit unbedenklicher Begründung festgestellt findet. Andernfalls muss es in der Berufungsverhandlung das Beweisverfahren wiederholen und ergänzen. Fehlt die mängelfreie Feststellung, ist die Entscheidung in der Sache selbst ausgeschlossen.
    * Rechtsprechung zu § 474. -/
def inDerSacheNachAufhebungDesFreispruchs (feststellungenMaengelfreiUndUnbedenklich : Wertung) : Ausgang :=
  vonWertungNotwendig feststellungenMaengelfreiUndUnbedenklich

/-- Rechtsprechung (RS0101731) zu §§ 470 und 475: Ergibt sich die Notwendigkeit weiterer Beweise bei einer Schuldberufung gegen ein bezirksgerichtliches Urteil erst bei der Berufungsverhandlung, hat das Berufungsgericht die Beweisaufnahme selbst zu ergänzen (`besteht`); für die nichtöffentliche Beratung gilt `aufhebungInNichtoeffentlicherBeratung`. Das erst in der Verhandlung Erkannte ist eine Wertung.
    * Rechtsprechung zu § 475. -/
def beweisergaenzungInDerBerufungsverhandlung (notwendigkeitErstInDerBerufungsverhandlung : Wertung) : Ausgang :=
  vonWertungHinreichend notwendigkeitErstInDerBerufungsverhandlung

/-- Beispiele zu § 474: Die Entscheidung in der Sache selbst und ihre Ausnahmen, die Strafberufung, die Verjährung, die Feststellungen, der Wahrheitsbeweis, die Bindung an den Ankläger und die Feststellungen nach Aufhebung des Freispruchs. -/
theorem sache_474_beispiele :
    erkenntnisInDerSacheSelbst false false .nein = .besteht ∧ erkenntnisInDerSacheSelbst true false .nein = .ausgeschlossen ∧
    erkenntnisInDerSacheSelbst false true .nein = .ausgeschlossen ∧ erkenntnisInDerSacheSelbst false false .ja = .nichtGeregelt ∧
    erkenntnisInDerSacheSelbst false false .offen = .offen ∧
    strafberufungImGerichtstag .strafe .berufungsverhandlung = .besteht ∧ strafberufungImGerichtstag .strafe .nichtoeffentlicheBeratung = .nichtGeregelt ∧
    strafberufungImGerichtstag .schuld .berufungsverhandlung = .nichtGeregelt ∧
    freispruchBeiVerjaehrung true = .besteht ∧ freispruchBeiVerjaehrung false = .nichtGeregelt ∧
    zurueckweisungBeiVerjaehrung true = .ausgeschlossen ∧ zurueckweisungBeiVerjaehrung false = .nichtGeregelt ∧
    feststellungenNachholen false = .ausgeschlossen ∧ feststellungenNachholen true = .nichtGeregelt ∧
    wahrheitsbeweisAufnehmen .ja = .besteht ∧ wahrheitsbeweisAufnehmen .nein = .nichtGeregelt ∧
    bindungAnSubsumtionDesAnklaegers true = .ausgeschlossen ∧ bindungAnSubsumtionDesAnklaegers false = .nichtGeregelt ∧
    inDerSacheNachAufhebungDesFreispruchs .nein = .ausgeschlossen ∧ inDerSacheNachAufhebungDesFreispruchs .ja = .nichtGeregelt ∧
    beweisergaenzungInDerBerufungsverhandlung .ja = .besteht ∧ beweisergaenzungInDerBerufungsverhandlung .nein = .nichtGeregelt := by decide

/-! ## § 475: Aufhebung wegen Nichtigkeit -/

/-- § 475 Abs 1 und Abs 2 Satz 1: Wird das Urteil wegen eines der im § 468 Abs 1 unter Z 1 und 3 angeführten Nichtigkeitsgründe aufgehoben, verweist das Landesgericht die Sache zu neuer Verhandlung an ein Bezirksgericht (Abs 1, `besteht`); bei dem Grund der Z 2 ist die Sache nicht an das zuständige Gericht zu verweisen (Abs 2 Satz 1, ausgeschlossen); für Z 2a und Z 4 sagen die Absätze nichts. Das Ziel der Verweisung bestimmt `zurueckverweisungsziel`.
    * @key p475/abs1
    * @key p475/abs2/satz1 -/
def verweisungAnBezirksgericht (k : Katalogstelle) : Ausgang :=
  match k with
  | .z1 | .z3 => .besteht
  | .z2 => .ausgeschlossen
  | .z2a | .z4 => .nichtGeregelt

/-- § 470 Z 3 in der Berufungsverhandlung (RS0101736, ein Rechtssatz zu früherer Fassung der Zählung): Der Auftrag auf Wiederholung der Verhandlung vor dem Erstrichter ist in der Berufungsverhandlung „nur“ im Fall des § 475 Abs 1 zulässig, also notwendige Bedingung. Den Fall des § 475 Abs 1 liefert die Katalogstelle (`verweisungAnBezirksgericht` ist `besteht` für die Z 1 und 3 des § 468 Abs 1); liegt er nicht vor, ist der Auftrag ausgeschlossen, liegt er vor, sagt der Rechtssatz sonst nichts (`nichtGeregelt`). Der Rechtssatz nennt die Nichtigkeitsgründe „Z 1 und 2“ des § 468, der geltende § 475 Abs 1 die Z 1 und 3: Das Modell rechnet nach dem geltenden Wortlaut (Spannung im Modulkopf); für die Z 2 ist der Auftrag danach ausgeschlossen. In der nichtöffentlichen Beratung gilt `aufhebungInNichtoeffentlicherBeratung`.
    * Rechtsprechung zu § 470. -/
def auftragInDerBerufungsverhandlung (a : Abschnitt) (k : Katalogstelle) : Ausgang :=
  match a with
  | .nichtoeffentlicheBeratung => .nichtGeregelt
  | .berufungsverhandlung => if verweisungAnBezirksgericht k = .besteht then .nichtGeregelt else .ausgeschlossen

/-- Der Auftrag in der Berufungsverhandlung folgt der Katalogstelle: Wo § 475 Abs 1 nicht zur Verweisung führt (Z 2, Z 2a, Z 4), ist er ausgeschlossen; wo er dazu führt (Z 1, Z 3), sagt der Rechtssatz sonst nichts. -/
theorem auftrag_folgt_katalogstelle (k : Katalogstelle) :
    (verweisungAnBezirksgericht k ≠ .besteht → auftragInDerBerufungsverhandlung .berufungsverhandlung k = .ausgeschlossen) ∧
    (verweisungAnBezirksgericht k = .besteht → auftragInDerBerufungsverhandlung .berufungsverhandlung k = .nichtGeregelt) := by
  cases k <;> decide

/-- § 475 Abs 2 Satz 2: Für das weitere Verfahren nach der Aufhebung wegen des Grundes der Z 2 gilt § 263 Abs 4 sinngemäß: Der Ankläger muss binnen dreier Monate von der Verfolgung zurücktreten, die Anklage einbringen oder das Ermittlungsverfahren fortführen. Das Ende der Frist ist das Ende der Dreimonatsfrist in `UnzustaendigkeitAusdehnung.dreimonatsfristEnde` ab dem Tag, den der Aufrufer als Beginn meldet (der Text nennt keinen Beginn, Lesart wie bei § 263 Abs 4); bei einer Aufhebung aus anderen Gründen gibt es sie nicht.
    * @key p475/abs2/satz2 -/
def weiteresVerfahrenNach263Abs4 (aufhebungWegenZ2 : Bool) (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) : Option Ende :=
  if aufhebungWegenZ2 then some (AustrianLawLean.StPO.UnzustaendigkeitAusdehnung.dreimonatsfristEnde k beginn) else none

/-- Nach der Aufhebung wegen Z 2 ist die Frist die des § 263 Abs 4. -/
theorem frist_wie_263_abs4 (k : Fristkalender) (b : { d : Datum // d.gueltig = true }) :
    weiteresVerfahrenNach263Abs4 true k b = some (AustrianLawLean.StPO.UnzustaendigkeitAusdehnung.dreimonatsfristEnde k b) := rfl

/-- § 475 Abs 3: Hat das Bezirksgericht bezüglich einer Tatsache, auf die sich die Anklage bezieht, mit Unrecht seine Nichtzuständigkeit ausgesprochen oder die Anklage nicht vollständig erledigt (§ 281 Abs 1 Z 6 und 7), trägt ihm das Landesgericht auf, sich der Verhandlung und Urteilsfällung zu unterziehen (`besteht`); das Urteil beschränkt sich im letzten Fall auf die unerledigt gebliebenen Anklagepunkte. Die Voraussetzungen sind Wertungen.
    * @key p475/abs3 -/
def auftragZurVerhandlung (zuUnrechtNichtzustaendig anklageNichtVollstaendigErledigt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder zuUnrechtNichtzustaendig anklageNichtVollstaendigErledigt)

/-- § 475 Abs 3 letzter Halbsatz: Hat das Bezirksgericht die Anklage nicht vollständig erledigt, hat sich die neue Verhandlung und Urteilsfällung auf die unerledigt gebliebenen Anklagepunkte zu beschränken (`besteht`); bei der zu Unrecht ausgesprochenen Nichtzuständigkeit nennt der Absatz keine Beschränkung (`nichtGeregelt`).
    * @key p475/abs3 -/
def beschraenkungAufUnerledigtePunkte (anklageNichtVollstaendigErledigt : Bool) : Ausgang :=
  if anklageNichtVollstaendigErledigt then .besteht else .nichtGeregelt

/-- § 475 Abs 4: Hat das Bezirksgericht das Vorliegen der Voraussetzungen für eine Einstellung nach dem 11. Hauptstück (§ 199) oder § 37 SMG zu Unrecht nicht angenommen, verweist das Landesgericht die Sache an dasselbe oder ein anderes Bezirksgericht mit dem Auftrag, nach den entsprechenden Bestimmungen vorzugehen (`besteht`). Die Voraussetzung ist eine Wertung.
    * @key p475/abs4 -/
def verweisungMitAuftragZurDiversion (voraussetzungenZuUnrechtNichtAngenommen : Wertung) : Ausgang :=
  vonWertungHinreichend voraussetzungenZuUnrechtNichtAngenommen

/-- Rechtsprechung (RS0101916) zu § 475: Der Berufungswerber (Privatankläger) ist zu einer konkreten Antragstellung, welche Entscheidung das Berufungsgericht zu fällen habe, nicht verpflichtet (ausgeschlossen); es ist Aufgabe des Berufungsgerichts, aus einer materiell richtigen Beurteilung die prozessualen Konsequenzen zu ziehen.
    * Rechtsprechung zu § 475. -/
def konkreterAntragErforderlich (b : Rechtsmittelwerber) : Ausgang :=
  match b with
  | .privatanklaeger => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0098094) zu § 475: Die Rechtskraft eines Unzuständigkeitsausspruchs bindet den Gerichtshof erster Instanz (`besteht`).
    * Rechtsprechung zu § 475. -/
def bindungAnUnzustaendigkeitsausspruch (rechtskraeftig : Bool) : Ausgang :=
  if rechtskraeftig then .besteht else .nichtGeregelt

/-- Beispiele zu § 475: Die Folgen je Stelle des Katalogs (der Auftrag in der Berufungsverhandlung nur im Fall des § 475 Abs 1, abgeleitet aus der Katalogstelle) (Brücke: `BerufungBezirksgericht.katalogstelleVon281` ordnet die Z 4 und 5 des § 281 der Z 3 zu, die Z 6 bis 11 der Z 4: Undeutlichkeit führt zur Verweisung, die Rechtsrüge nicht), der Auftrag, die Diversion, der Antrag des Privatanklägers und die Bindung. -/
theorem aufhebung_475_beispiele :
    verweisungAnBezirksgericht .z1 = .besteht ∧ verweisungAnBezirksgericht .z3 = .besteht ∧ verweisungAnBezirksgericht .z2 = .ausgeschlossen ∧
    verweisungAnBezirksgericht .z2a = .nichtGeregelt ∧ verweisungAnBezirksgericht .z4 = .nichtGeregelt ∧
    auftragInDerBerufungsverhandlung .berufungsverhandlung .z1 = .nichtGeregelt ∧ auftragInDerBerufungsverhandlung .berufungsverhandlung .z3 = .nichtGeregelt ∧
    auftragInDerBerufungsverhandlung .berufungsverhandlung .z2 = .ausgeschlossen ∧ auftragInDerBerufungsverhandlung .berufungsverhandlung .z4 = .ausgeschlossen ∧
    auftragInDerBerufungsverhandlung .nichtoeffentlicheBeratung .z2 = .nichtGeregelt ∧
    (match (AustrianLawLean.StPO.BerufungBezirksgericht.katalogstelleVon281 .z5).2 with
      | some k => verweisungAnBezirksgericht k | none => .offen) = .besteht ∧
    (match (AustrianLawLean.StPO.BerufungBezirksgericht.katalogstelleVon281 .z9a).2 with
      | some k => verweisungAnBezirksgericht k | none => .offen) = .nichtGeregelt ∧
    auftragZurVerhandlung .ja .nein = .besteht ∧ auftragZurVerhandlung .nein .ja = .besteht ∧ auftragZurVerhandlung .nein .nein = .nichtGeregelt ∧
    beschraenkungAufUnerledigtePunkte true = .besteht ∧ beschraenkungAufUnerledigtePunkte false = .nichtGeregelt ∧
    verweisungMitAuftragZurDiversion .ja = .besteht ∧ verweisungMitAuftragZurDiversion .nein = .nichtGeregelt ∧
    konkreterAntragErforderlich .privatanklaeger = .ausgeschlossen ∧ konkreterAntragErforderlich .angeklagter = .nichtGeregelt ∧
    bindungAnUnzustaendigkeitsausspruch true = .besteht ∧ bindungAnUnzustaendigkeitsausspruch false = .nichtGeregelt := by decide

/-- Ohne Aufhebung wegen Z 2 gibt es keine Frist nach § 475 Abs 2 Satz 2. -/
theorem keine_frist_ohne_z2 (k : Fristkalender) (b : { d : Datum // d.gueltig = true }) : weiteresVerfahrenNach263Abs4 false k b = none := rfl

/-! ## § 476: Erkenntnis in der Sache selbst statt Verweisung -/

/-- Die Fälle des § 475, auf die § 476 verweist. -/
inductive Fall475 where
  /-- Abs 1: Aufhebung wegen der Nichtigkeitsgründe der Z 1 und 3 des § 468 Abs 1. -/
  | abs1
  /-- Abs 2: Aufhebung wegen der sachlichen Unzuständigkeit (Z 2). -/
  | abs2
  /-- Abs 3: Auftrag zur Verhandlung wegen zu Unrecht ausgesprochener Nichtzuständigkeit oder nicht vollständiger Erledigung der Anklage. -/
  | abs3
  /-- Abs 4: Verweisung mit dem Auftrag zur Diversion. -/
  | abs4
  deriving DecidableEq, Repr

/-- § 476: In den im § 475 Abs 1 und 3 erwähnten Fällen steht es jedoch der Berufungsbehörde frei, sofort oder in einer späteren Sitzung, nötigenfalls unter Wiederholung oder Ergänzung der in erster Instanz gepflogenen Verhandlung und unter Verbesserung der mangelhaft befundenen Prozesshandlung, in der Sache selbst zu erkennen. „Steht frei“ ist eine Ermächtigung: In den Fällen des Abs 1 und 3 besteht die Befugnis (`besteht`); für Abs 2 und 4 sagt § 476 nichts.
    * @key p476/t1 -/
def erkenntnisStattVerweisung (f : Fall475) : Ausgang :=
  match f with
  | .abs1 | .abs3 => .besteht
  | .abs2 | .abs4 => .nichtGeregelt

/-- Rechtsprechung (RS0121617) zu § 476: Das Berufungsgericht ist bei einer in Erledigung einer Rechtsrüge (hier: § 468 Abs 1 Z 4 in Verbindung mit § 281 Abs 1 Z 9 lit a) erfolgenden Entscheidung in der Sache selbst an den vom Erstgericht festgestellten Sachverhalt gebunden (`besteht`). Als Rechtsrüge rechnet das Modell die materiellen Nichtigkeitsgründe Z 9 und Z 10 (Lesart: der Rechtssatz nennt ein Beispiel, Z 10a und Z 11 sind nicht geregelt).
    * Rechtsprechung zu § 476. -/
def bindungAnDenFestgestelltenSachverhalt (g : Nichtigkeitsgrund) : Ausgang :=
  match g with
  | .z9a | .z9b | .z9c | .z10 => .besteht
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0101884) zu § 476: Eine im Berufungsverfahren verfügte Teilaufhebung des erstgerichtlichen Schuldspruchs zieht die Aufhebung des zugehörigen Ausspruchs über die Strafe zwingend nach sich (`besteht`); das Berufungsgericht hat die Strafe für die im aufrecht bleibenden Teil bezeichnete strafbare Handlung neu zu bemessen.
    * Rechtsprechung zu § 476. -/
def aufhebungDesStrafausspruchs (schuldspruchTeilweiseAufgehoben : Bool) : Ausgang :=
  if schuldspruchTeilweiseAufgehoben then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101755) zu §§ 475 und 476: Eine Undeutlichkeit des erstgerichtlichen Ausspruchs über eine entscheidende Tatsache (§ 281 Abs 1 Z 5) stellt das Rechtsmittelgericht regelmäßig vor die Wahl, die Sache zu neuer Verhandlung zurückzuverweisen oder nach Wiederholung und Ergänzung des Beweisverfahrens in der Sache selbst zu erkennen. Brücke: Z 5 des § 281 gehört unter die Z 3 des § 468 Abs 1 (`BerufungBezirksgericht.katalogstelleVon281`), deren Aufhebung nach § 475 Abs 1 zur Verweisung führt und für die § 476 das Erkenntnis in der Sache zulässt: beides `besteht`. -/
theorem undeutlichkeit_wahl :
    (match (AustrianLawLean.StPO.BerufungBezirksgericht.katalogstelleVon281 .z5).2 with
      | some k => verweisungAnBezirksgericht k | none => .offen) = .besteht ∧
    erkenntnisStattVerweisung .abs1 = .besteht := by decide

/-- Beispiele zu § 476 und den Rechtssätzen dazu: Die Ermächtigung in den Fällen des § 475 Abs 1 und 3, die Bindung an den Sachverhalt bei der Rechtsrüge, die Teilaufhebung. -/
theorem erkenntnis_476_beispiele :
    erkenntnisStattVerweisung .abs1 = .besteht ∧ erkenntnisStattVerweisung .abs3 = .besteht ∧
    erkenntnisStattVerweisung .abs2 = .nichtGeregelt ∧ erkenntnisStattVerweisung .abs4 = .nichtGeregelt ∧
    bindungAnDenFestgestelltenSachverhalt .z9a = .besteht ∧ bindungAnDenFestgestelltenSachverhalt .z10 = .besteht ∧
    bindungAnDenFestgestelltenSachverhalt .z5 = .nichtGeregelt ∧ bindungAnDenFestgestelltenSachverhalt .z11 = .nichtGeregelt ∧
    aufhebungDesStrafausspruchs true = .besteht ∧ aufhebungDesStrafausspruchs false = .nichtGeregelt := by decide

end AustrianLawLean.StPO.BerufungsverfahrenLandesgericht
