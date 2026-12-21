import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.RechtsbelehrungGeschworene
import AustrianLawLean.StPO.GerichtstagOgh
import AustrianLawLean.StPO.Schuldspruch
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Rechtsmittel gegen Urteile der Geschworenengerichte (§§ 344, 345, 346, 348 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 344 (`NOR12036902`), § 345 (`NOR40267196`), § 346 (`NOR12039113`), § 348 (`NOR12030670`).

Das Modul rechnet, **welche Rechtsmittel gegen ein Urteil des Geschworenengerichts offenstehen und aus welchen Gründen die Nichtigkeitsbeschwerde ergriffen werden kann** (§ 344: Nichtigkeitsbeschwerde und Berufung, die Vorschriften für das Schöffengericht dem Sinne nach, die Gründe des § 345 Abs 1 in den §§ 285a und 285d; § 345 Abs 1: der Katalog der Z 1 bis 13 samt Z 10a, 11 lit a und b und 12a; Abs 2: die Sperre für die Gründe der Z 1; Abs 3 und 4: die Gründe zum Vorteil und zum Nachteil des Angeklagten; § 346: die Berufung gegen den Ausspruch über die Strafe; § 348: der Verteidiger für den Gerichtstag). Der Katalog ist nach dem des § 281 gebaut; die Rechnung der Gründe, die mit dem des § 281 übereinstimmen, wird nicht kopiert, sondern über Brücken zu `Nichtigkeitsgruende`, `RechtsmittelBerechtigte`, `RechtsbelehrungGeschworene`, `Schuldspruch`, `GerichtstagOgh` und `NichtoeffentlicheBeratungOgh` geführt (`entsprechungParagraph281` ordnet die Gründe zu). Die Voraussetzungen der Gründe, die an die späteren Paragraphen anknüpfen (Z 4 mit §§ 329 und 340, Z 9 und Z 10 mit §§ 331 und 332, Z 6 mit §§ 312 bis 317), rechnen die Module zu diesen Paragraphen; hier steht der Grund selbst. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 344 StPO:**
  * § 344 Satz 1: „Gegen die Urteile der Geschworenengerichte stehen die Rechtsmittel der Nichtigkeitsbeschwerde und der Berufung offen.“
  * § 344 Satz 2: „Die für Rechtsmittel gegen Urteile der Schöffengerichte und für das Verfahren über solche Rechtsmittel geltenden Vorschriften (§§ 280 bis 296a) sind auf Rechtsmittel gegen Urteile der Geschworenengerichte dem Sinne nach anzuwenden, soweit im folgenden nichts anderes bestimmt ist.“
  * § 344 Satz 3: „An die Stelle der in den §§ 285a und 285d bezeichneten Nichtigkeitsgründe treten die folgenden Nichtigkeitsgründe des § 345 Abs. 1, und zwar im § 285a die der Z. 1 bis 13 und im § 285d die der Z. 1 bis 5, 10a und 13.“
* **§ 345 StPO:**
  * § 345 Abs 1 Satz 1: „Die Nichtigkeitsbeschwerde kann, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist, nur wegen eines der folgenden Nichtigkeitsgründe ergriffen werden:“
  * § 345 Abs 1 Z 1: „wenn der Schwurgerichtshof oder die Geschworenenbank nicht gehörig besetzt war, wenn nicht alle Richter und Geschworenen der ganzen Verhandlung beigewohnt haben oder wenn sich ein ausgeschlossener Richter oder Geschworener (§§ 43 und 46) an der Verhandlung beteiligt hat; als nicht gehörig besetzt gilt die Geschworenenbank auch dann, wenn in einer Jugendstrafsache nicht Geschworene für Jugendstrafsachen oder nicht mindestens zwei im Lehrberufe tätige oder tätig gewesene Personen der Geschworenenbank angehört haben;“
  * § 345 Abs 1 Z 2: „wenn die Hauptverhandlung ohne Beiziehung eines Verteidigers geführt worden ist;“
  * § 345 Abs 1 Z 3: „wenn ein Protokoll oder ein anderes amtliches Schriftstück über eine nichtige Erkundigung oder Beweisaufnahme im Ermittlungsverfahren trotz Widerspruchs des Beschwerdeführers in der Hauptverhandlung verlesen wurde;“
  * § 345 Abs 1 Z 4: „wenn in der Hauptverhandlung eine Bestimmung verletzt oder missachtet worden ist, deren Einhaltung das Gesetz bei sonstiger Nichtigkeit anordnet (§§ 115j Abs. 1, 126 Abs. 4, 140 Abs. 1, 144 Abs. 1, 155 Abs. 1, 157 Abs. 2 und 159 Abs. 3, 221 Abs. 2, 228, 250, 252, 260, 271, 305, 310, 329, 340, 427, 434d Abs. 1 und 2 sowie 439 Abs. 1 und 2);“
  * § 345 Abs 1 Z 5: „wenn in der Hauptverhandlung über einen Antrag des Beschwerdeführers nicht erkannt worden ist oder wenn durch einen gegen seinen Antrag oder Widerspruch gefassten Beschluss Gesetze oder Grundsätze des Verfahrens hintangesetzt oder unrichtig angewendet worden sind, deren Beobachtung durch grundrechtliche Vorschriften, insbesondere durch Art. 6 der Europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, oder sonst durch das Wesen eines die Strafverfolgung und die Verteidigung sichernden, fairen Verfahrens geboten ist;“
  * § 345 Abs 1 Z 6: „wenn eine der in den §§ 312 bis 317 enthaltenen Vorschriften verletzt worden ist;“
  * § 345 Abs 1 Z 7: „wenn an die Geschworenen eine Frage mit Verletzung der Vorschrift des § 267 gestellt und diese Frage bejaht worden ist;“
  * § 345 Abs 1 Z 8: „wenn der Vorsitzende den Geschworenen eine unrichtige Rechtsbelehrung erteilt hat (§§ 321, 323, 327);“
  * § 345 Abs 1 Z 9: „wenn die Antwort der Geschworenen auf die gestellten Fragen undeutlich, unvollständig oder in sich widersprechend ist;“
  * § 345 Abs 1 Z 10: „wenn der Schwurgerichtshof den Geschworenen die Verbesserung des Wahrspruches gegen den Widerspruch des Beschwerdeführers mit Unrecht aufgetragen oder, obgleich ein oder mehrere Geschworene ein bei der Abstimmung unterlaufenes Mißverständnis behauptet haben, mit Unrecht nicht aufgetragen hat (§ 332 Abs. 4);“
  * § 345 Abs 1 Z 10a: „wenn sich aus den Akten erhebliche Bedenken gegen die Richtigkeit der im Wahrspruch der Geschworenen festgestellten entscheidenden Tatsachen ergeben;“
  * § 345 Abs 1 Z 11 Satz 1: „wenn durch die Entscheidung über die Frage,“
  * § 345 Abs 1 Z 11 lit a: „ob die dem Angeklagten zur Last fallende Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründet oder“
  * § 345 Abs 1 Z 11 lit b: „ob die Verfolgung der Tat aus Gründen des Prozeßrechtes ausgeschlossen ist,“
  * § 345 Abs 1 Z 11 Schlussteil: „ein Gesetz verletzt oder unrichtig angewendet worden ist;“
  * § 345 Abs 1 Z 12: „wenn die der Entscheidung zugrunde liegende Tat durch unrichtige Gesetzesauslegung einem Strafgesetz unterzogen worden ist, das darauf nicht anzuwenden ist;“
  * § 345 Abs 1 Z 12a: „wenn nach der Bestimmung des § 199 über die Einstellung des Verfahrens, anderen auf sie verweisenden Vorschriften oder nach § 37 SMG vorzugehen gewesen wäre;“
  * § 345 Abs 1 Z 13: „wenn das Geschworenengericht seine Strafbefugnis überschritten oder bei dem Ausspruch über die Strafe für die Strafbemessung maßgebende entscheidende Tatsachen offenbar unrichtig beurteilt oder in unvertretbarer Weise gegen Bestimmungen über die Strafbemessung verstoßen hat.“
  * § 345 Abs 2: „Die in der Z. 1 des Abs. 1 angeführten Nichtigkeitsgründe können nur dann geltend gemacht werden, wenn der Beschwerdeführer den die Nichtigkeit begründenden Umstand gleich bei Beginn der Verhandlung oder, wenn er ihm erst später bekanntgeworden ist, sogleich, nachdem er ihm zur Kenntnis gekommen war, geltend gemacht hat.“
  * § 345 Abs 3: „Die unter Abs. 1 Z. 3 bis 6 und 10 erwähnten Nichtigkeitsgründe können zum Vorteile des Angeklagten nicht geltend gemacht werden, wenn unzweifelhaft erkennbar ist, daß die Formverletzung auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluß üben konnte.“
  * § 345 Abs 4 Satz 1: „Zum Nachteile des Angeklagten können die unter Abs. 1 Z. 2, 7 und 10a erwähnten Nichtigkeitsgründe niemals, die unter Abs. 1 Z. 3 bis 6 und 10 erwähnten aber nur dann geltend gemacht werden, wenn erkennbar ist, daß die Formverletzung einen die Anklage beeinträchtigenden Einfluß auf die Entscheidung üben konnte, wenn sich außerdem der Ankläger widersetzt, die Entscheidung des Schwurgerichtshofes begehrt und sich sofort nach der Verweigerung oder Verkündung dieser Entscheidung die Nichtigkeitsbeschwerde vorbehalten hat.“
  * § 345 Abs 4 Satz 2: „§ 282 Abs. 2 gilt sinngemäß.“
* **§ 346 StPO:**
  * § 346: „Der Ausspruch über die Strafe kann in den im § 283 angeführten Fällen mit Berufung angefochten werden.“
* **§ 348 StPO:**
  * § 348 Satz 1: „Für den Gerichtstag beim Obersten Gerichtshof ist dem Angeklagten, wenn er keinen Verteidiger hat, ohne Rücksicht auf Art und Höhe der für die strafbare Handlung, die dem Angeklagten in der Anklageschrift oder im Urteil erster Instanz zur Last gelegt wird, angedrohten Strafe, ein Rechtsanwalt als Verteidiger beizugeben (§ 286 Abs. 4).“
  * § 348 Satz 2: „(BGBl. Nr. 569/1973, Art. III Z. 7)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, jeweils die ersten 10 Treffer): § 344: 30 Treffer, davon die ersten 10 gespeichert und gelesen, die übrigen 20 nicht gelesen; § 345: 768 Treffer, davon die ersten 10 (und einzelne weitere aus dem Zwischenspeicher früherer Abfragen) gelesen, die übrigen nicht gelesen; § 346: 1 Treffer, gelesen; § 348: 2 Treffer, gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100945** (`ECLI:AT:OGH0002:1951:RS0100945`, 5Os324/51; 9Os134/58; 5Os1295/54; 5Os767/55; 7Os272/58; 7Os277/59; 8Os102/61; 9Os464/60; 7Os250/61; 10Os3/62; 10Os86/66; 9Os55/67; 12Os295/69; 11Os92/70; 12Os154/71; 9Os65/72; 9Os46/72; 9Os100/72; 9Os40/73; 13Os84/73; 10Os41/74; 10Os78/74; 11Os102/74; 13Os144/74; 9Os7/75; 9Os175/75; 11Os156/76; 10Os120/77; 9Os203/77; 10Os1/80; 9Os54/80; 11Os96/81; 12Os26/81; 9Os112/81; 9Os188/80; 11Os151/81; 9Os48/82; 10Os3/82; 12Os124/82; 13Os106/83; 11Os144/83; 12Os59/83; 9Os29/84; 9Os78/84; 10Os111/85; 11Os170/85; 12Os189/85; 12Os192/85; 11Os207/85; 11Os23/86; 9Os46/86; 9Os132/85; 13Os187/86; 9Os30/87; 15Os163/87; 14Os169/89; 13Os153/90 (13Os154/90); 13Os143/90; 14Os23/91; 12Os23/91; 11Os75/91; 15Os28/93; 12Os31/93; 14Os41/93; 14Os40/93; 13Os73/93; 15Os75/93 (15Os76/93); 11Os99/93; 15Os168/93; 11Os165/93; 11Os161/94; 14Os45/95; 11Os61/95; 11Os87/95; 15Os101/95; 11Os168/95; 15Os52/99; 11Os34/00; 15Os46/03; 11Os79/03; 12Os89/03; 15Os45/04; 11Os99/05a; 13Os61/09h; 14Os79/09p; 11Os24/11f; 12Os12/15d; 13Os37/16i; 15Os100/17w; 13Os22/18m; 12Os70/18p; 14Os85/20m; 12Os56/20g (12Os107/20g); 12Os62/21s; 11Os151/24a; 11Os120/25v; 2026-01-13; zu § 331): »Der Nichtigkeitsgrund nach § 345 Abs 1 Z 9 StPO kann ausschließlich aus dem Wahrspruch der Geschwornen selbst abgeleitet werden, niemals aber aus der von dem Obmann der Geschwornen gemäß § 331 Abs 3 StPO zu verfassenden Niederschrift. Definition des Begriffes "Wahrspruch der Geschwornen".« Gerechnet in `z9Nichtigkeit345`.
* **OGH RS0101195** (`ECLI:AT:OGH0002:1971:RS0101195`, 12Os16/71; 12Os128/72; 13Os84/73; 13Os115/73; 12Os8/76; 13Os31/77; 12Os65/78; 13Os106/83; 11Os105/89; 14Os94/93; 12Os73/97; 13Os67/91; 13Os80/13h; 12Os112/14h; 13Os34/16y (13Os35/16w); 13Os16/16a; 12Os109/17x; 13Os14/23t; 15Os75/24d; 2024-09-04; zu § 332): »Ein Mangel des Wahrspruchs im Sinne des Nichtigkeitsgrundes des § 345 Abs 1 Z 9 StPO liegt nur dann vor, wenn der Wahrspruch zufolge seiner Undeutlichkeit, seiner Unvollständigkeit oder seines inneren Widerspruchs überhaupt kein verläßliches Bild von der Meinung der Geschwornen abgibt und damit als Basis für ein Urteil unbrauchbar ist.« Gerechnet in `z9Nichtigkeit345`.
* **OGH RS0101251** (`ECLI:AT:OGH0002:1952:RS0101251`, 5Os580/52; 15Os108/99; 15Os30/06k; 11Os68/24w; 2024-08-27; zu § 334): »In dem nach Aussetzung der Entscheidung durchgeführten neuerlichen Verfahren ist der Schwurgerichtshof bei der Fragestellung nur insofern gebunden, als die Hauptfrage darauf gerichtet sein muß, ob der Angeklagte schuldig ist, die der Anklage zugrunde gelegten strafbaren Handlungen begangen zu haben. Der Nichtigkeitsgrund nach § 345 Z 7 StPO liegt nur vor, wenn sich die Frage auf eine andere Tat als die angeklagte bezieht.« Gerechnet in `z7Nichtigkeit345`.
* **OGH RS0100197** (`ECLI:AT:OGH0002:1980:RS0100197`, 10Os169/80; 11Os174/85; 15Os103/94; 14Os41/02; 12Os4/15b; 12Os85/17t; 12Os50/25g (12Os75/25h); 2025-07-01; zu § 344): »§ 345 Abs 1 Z 11 lit b StPO erfaßt allein prozessuale Verfolgungshindernisse; ein materiellrechtlicher Strafaufhebungsgrund (hier § 65 Abs 4 Z 3 StGB) kann damit nicht geltendgemacht werden. Daher Zurückweisung der Nichtigkeitsbeschwerde schon bei einer nichtöffentlichen Beratung (§§ 344, 285 d Abs 1 Z 1, 285 a Z 2 StPO).« Gerechnet in `z11bErfasstHindernis`.
* **OGH RS0100250** (`ECLI:AT:OGH0002:1970:RS0100250`, 9Os192/69; 12Os208/71; 13Os168/76; 13Os184/76; 11Os17/77; 10Os26/81; 11Os130/86; 13Os20/94; 17Os30/13k; 2014-03-06; zu § 344): »Wenn sich der OGH anläßlich der Zurückweisung einer Nichtigkeitsbeschwerde in nicht öffentlicher Sitzung davon überzeugt, daß zum Nachteil des Angeklagten das Strafgesetz unrichtig angewendet worden ist, ist gemäß den §§ 285 d Abs 2, 290 Abs 1, 344 StPO ein Gerichtstag zur öffentlichen Verhandlung anzuordnen (vgl SSt XXI 58 und 12 Os 107/68).« Gerechnet in `gerichtstagAnzuordnen`.
* **OGH RS0134775** (`ECLI:AT:OGH0002:2024:RS0134775`, 13Os10/24f; 12Os76/25f; 15Os99/26m; 2026-10-19; zu § 344): »Urteilsanfechtung mit Nichtigkeitsbeschwerde zum Vorteil des Angeklagten gegen dessen Willen ist der Staatsanwaltschaft im kollegialgerichtlichen Verfahren verwehrt.« Gerechnet in `zumVorteilImGeschworenenverfahren`.
* **OGH RS0053859** (`ECLI:AT:OGH0002:1980:RS0053859`, 10Os5/80; 9Os181/79; 13Os115/81; 9Os144/81; 9Os143/84; 10Os75/85; 9Os38/86; 9Os132/85; 14Os14/90; 13Os100/90; 14Os59/91; 16Os60/91; 16Os62/91; 15Os87/94; 15Os106/94; 11Os68/97; 13Os87/97; 14Bkd2/01; 12Os4/02; 14Os1/02; 14Os15/09a; 11Os146/09v; 15Os181/09w; 12Os48/11t; 15Os100/11m (15Os105/11x); 13Os56/14f; 15Os6/16w; 11Os151/16i; 14Os6/17i; 14Os130/16y; 14Os30/17v; 24Os7/16h; 12Os85/17t; 13Os22/18m; 13Os128/18z; 14Os50/20i; 13Os19/21z; 13Os25/21g; 13Os74/21p; 24Ds1/21p; 14Os130/21f; 28Ds2/20p; 23Ds1/21f; 13Os33/22k; 12Os30/23p; 14Os61/23m; 15Os131/25s; 14Os12/26k; 13Os63/26b; 2026-10-21; zu § 345): »Der Einwand, durch die Entscheidung über die Frage, ob die dem Angeklagten zur Last fallende Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründe, sei ein Gesetz verletzt oder unrichtig angewendet worden, kann niemals auf die Behauptung der Verfassungswidrigkeit der zur Anwendung gelangten Tatbestandsnormen gestützt werden, dadurch gelangt jedenfalls keine Nichtigkeit zur Darstellung.« Gerechnet in `z11aMitVerfassungswidrigkeitDerTatbestandsnorm`.
* **OGH RS0097402** (`ECLI:AT:OGH0002:1971:RS0097402`, 9Os11/71; 13Os155/83; 13Os64/96; 13Os117/09v; 13Os146/15t; 2016-03-09; zu § 345): »Ausgeschlossen sind im wiederholten Rechtsgang nur diejenigen Richter, die an der dem aufgehobenen Urteil unmittelbar vorangegangenen Hauptverhandlung teilgenommen haben. - Der Kenntnis des Angeklagten von dem die Nichtigkeit bewirkenden Umstand steht die Kenntnis seines Verteidigers gleich.« Gerechnet in `z1Abs2Sperre`.
* **OGH RS0097452** (`ECLI:AT:OGH0002:1977:RS0097452`, 12Os56/77 (12Os79/77); 10Os124/78; 12Os50/85; 10Os8/85; 10Os70/85; 13Os148/85; 11Os107/85 (11Os108/85); 13Os139/85; 11Os178/85; 11Os41/86; 12Os94/87; 12Os123/88; 14Os54/89; 12Os63/89; 13Os86/89; 11Os23/89; 14Os76/90; 14Os19/94; 14Os146/93; 15Os4/94; 15Os13/95; 13Os48/95 (13Os49/95); 15Os57/96; 13Os64/96; 15Os102/00; 12Os104/07x; 13Os151/08t; 13Os153/09p; 12Os42/10h; 15Os110/12h (15Os144/12h); 12Os107/16a; 15Os18/17m (15Os19/17h); 11Os25/17m (11Os26/17h); 11Os134/17s; 17Os15/17k; 14Os98/19x; 12Os39/18d; 15Os62/20m; 14Os51/23s; 15Os59/23z; 21Ds14/22d; 12Os82/24m; 14Os36/24m (14Os82/24a; 14Os83/24y); 11Os122/24m; 14Os72/24f; 14Os61/23m; 12Os56/26s (12Os57/26p); 14Os64/26g; 2026-09-22; zu § 345): »Nach § 345 Abs 2 StPO ist prozessuale Voraussetzung für die Geltendmachung des Nichtigkeitsgrundes des § 345 Abs 1 Z 1 StPO, dass der Beschwerdeführer den die Nichtigkeit begründenden Umstand gleich bei Beginn der Verhandlung oder wenn er ihm erst später bekanntgeworden ist, sogleich nach dem er ihm zur Kenntnis gekommen war, geltend gemacht hat.« Gerechnet in `z1Abs2Sperre`.
* **OGH RS0099257** (`ECLI:AT:OGH0002:1991:RS0099257`, 15Os5/91; 11Os55/94; 11Os127/95; 11Os104/04; 14Os80/10m; 11Os101/13g (11Os139/13wq); 11Os51/13d; 14Os111/14a (14Os112/14y); 11Os102/15g; 12Os46/15d; 11Os65/16t; 15Os141/16y; 14Os61/23m; 2025-03-25; zu § 345): »Ein Angeklagter ist nicht zur Geltendmachung des behaupteten Beschwerdegrundes einer mangelnden Vertretung eines Mitangeklagten legitimiert, denn Rechtsmittel setzen grundsätzlich eine Beeinträchtigung der Rechte dessen voraus, zu dessen Gunsten sie ergriffen werden (Mayerhofer-Rieder StPO 3.Auflage E 1 zu § 282).« Gerechnet in `z2Nichtigkeit345`.
* **OGH RS0100109** (`ECLI:AT:OGH0002:1956:RS0100109`, 5Os380/56; 13Os116/02; 2003-01-29; zu § 345): »Der Vorbehalt der Nichtigkeitsbeschwerde durch den Staatsanwalt vor der Verweigerung oder Verkündung der Entscheidung ist wirkungslos.« Gerechnet in `vorbehaltWirksam`.
* **OGH RS0100417** (`ECLI:AT:OGH0002:1973:RS0100417`, 13Os115/73; 10Os3/87; 15Os80/03; 14Os103/06p; 14Os148/21b; 2022-03-29; zu § 345): »Erachtet der Staatsanwalt eine Frage für verfehlt, steht es ihm frei, deren Änderung (§ 310 StPO) zu beantragen und sich im Ablehnungsfalle die Nichtigkeitsbeschwerde vorzubehalten (§ 345 Abs 4 StPO). Hat er dies versäumt, so kann er die Fragestellung weder mit dem Nichtigkeitsgrund des § 345 Abs 1 Z 6 StPO noch indirekt, unter Umgehung des Nichtigkeitsausschlusses des § 345 Abs 4 StPO, mit dem Nichtigkeitsgrund des § 345 Abs 1 Z 9 StPO anfechten.« Gerechnet in `anfechtungDurchStaatsanwaltMitFragenmangel` (auch in `FragenFestsetzung.anfechtungDerFragestellung` mit Lesart-Eingabe für Z 6 und Z 9 gerechnet; hier die Gründe Z 9 und Z 12 über den Vorbehalt des Abs 4).
* **OGH RS0100558** (`ECLI:AT:OGH0002:1973:RS0100558`, 13Os115/73; 9Os39/78; 12Os143/78; 10Os170/79; 10Os61/80; 12Os66/80; 11Os27/81; 11Os143/81; 13Os185/81; 11Os101/84; 11Os179/85; 13Os186/85; 9Os24/86; 15Os69/87; 11Os4/88; 11Os170/87; 12Os165/88 (12Os166/88); 15Os80/89; 13Os53/90; 11Os11/92; 12Os31/93; 11Os171/94; 12Os171/95; 13Os109/96; 12Os23/03; 15Os64/14x; 14Os116/19v; 14Os128/20k; 13Os37/21x; 12Os125/22g; 11Os55/25k; 2025-07-01; zu § 345): »Verantwortet sich ein Angeklagter mit Volltrunkenheit, dann ist eine dem Dreifragenschema entsprechende Fragestellung (Zusatzfrage in Richtung des § 11 StGB und Eventualfrage nach § 287 StGB) geboten.« Gerechnet in `dreifragenschemaGeboten`.
* **OGH RS0100949** (`ECLI:AT:OGH0002:1993:RS0100949`, 14Os40/93; 15Os48/05f; 11Os102/07w; 14Os89/08g; 12Os39/08i; 12Os82/13w; 12Os12/16f; 12Os85/17t; 11Os35/17g; 12Os91/17z; 11Os116/17v; 15Os88/18g; 14Os1/20h; 15Os57/22d; 11Os132/25h; 14Os114/26k; 2026-10-20; zu § 345): »Ein Nichtigkeit begründender Mangel der schriftlichen Rechtsbelehrung gemäß § 345 Abs 1 Z 8 StPO liegt nur dann vor, wenn sie eine erhebliche sachliche Unrichtigkeit enthält oder hinsichtlich wesentlicher rechtlicher Begriffe unvollständig oder so undeutlich und widerspruchsvoll ist, dass die Geschwornen bei Lösung wesentlicher Rechtsbegriffe irregeleitet werden konnten. Die Erörterung überflüssiger Rechtsfragen wird dagegen in der Regel selbst dann keine Nichtigkeit begründen, wenn sie unrichtig ist.« Gerechnet in `z8Nichtigkeit345` und `ueberfluessigerTeilDerBelehrung`.
* **OGH RS0100954** (`ECLI:AT:OGH0002:1972:RS0100954`, 12Os195/71; 12Os63/72; 10Os62/72; 10Os120/72; 13Os87/74; 13Os149/81; 11Os90/82; 11Os104/82; 12Os74/84; 12Os79/84; 11Os4/85; 11Os146/86; 11Os157/86; 13Os102/91; 13Os108/94; 13Os114/96; 1996-09-18; zu § 345): »Der § 345 Z 8 StPO umschreibt zwar einen absoluten Nichtigkeitsgrund, für den die Einschränkungen des § 345 Abs 3 und 4 StPO keine Geltung haben; aber nicht jeder wie immer geartete Mangel der Rechtsbelehrung begründet schon als solcher eine Nichtigkeit im Sinne der eingangs genannten Gesetzesstelle, sondern grundsätzlich nur eine sachlich erhebliche Unrichtigkeit oder eine solche Unvollständigkeit, durch die die Geschworenen ohne die nach den Umständen des Falles erforderliche Belehrung über für ihren Wahrspruch wesentliche Rechtsbegriffe gelassen wurden, oder schließlich eine so undeutliche oder so widerspruchsvolle Rechtsbelehrung, daß durch sie die Geschworenen bei Auslegung für die Richtigkeit ihres Wahrspruches wesentlicher Rechtsbegriffe irregeleitet werden konnten.« Gerechnet in `z8Nichtigkeit345` und `zumVorteilGesperrt345`. Altersvermerk: Rechtssatz aus Entscheidungen von 1972 bis 1996; der Wortlaut von § 345 Abs 1 Z 8 und Abs 3 und 4 ist in den RIS-Fassungen vom 1. Jänner 1990 und vom 18. September 1996 mit dem geltenden gleich (nur die Schreibweise „Geschwornen“ ist geändert); frühere Fassungen sind im RIS nicht abrufbar, für die Entscheidungen vor 1990 ist die Gleichheit des Wortlauts Annahme.
* **OGH RS0100974** (`ECLI:AT:OGH0002:1973:RS0100974`, 13Os84/73; 1973-09-28; zu § 345): »Bei Unterlassung des Vorbehaltes nach § 345 Abs 4 StPO ist dem öffentlichen Ankläger die Anfechtung des Urteiles nach § 345 Abs 1 Z 9 StPO versagt, insoferne er zur Begründung dieser Rüge auf Mängel der Fragestellung zurückgreift.« Gerechnet in `anfechtungDurchStaatsanwaltMitFragenmangel`. Altersvermerk: Entscheidung von 1973; Abs 4 und Z 9 sind in den RIS-Fassungen seit 1. Jänner 1990 wörtlich gleich (Annahme für die Zeit davor).
* **OGH RS0101068** (`ECLI:AT:OGH0002:1974:RS0101068`, 13Os87/74; 11Os66/81; 14Os99/89; 1989-10-11; zu § 345): »Enthält die Rechtsbelehrung Ausführungen über einen Gegenstand, der nicht zu dem im Gesetz erforderten Inhalt der Rechtsbelehrung gehört, so ist der Teil der Belehrung, der diese überflüssigen Ausführungen enthält, einer Anfechtung nach § 345 Abs 1 Z 8 StPO entzogen.« Gerechnet in `ueberfluessigerTeilDerBelehrung`.
* **OGH RS0101445** (`ECLI:AT:OGH0002:1987:RS0101445`, 13Os187/86; 10Os3/87; 11Os31/87; 1987-05-05; zu § 345): »Hat sich der Staatsanwalt einer Eventualfrage, obwohl sie nach richtiger Rechtsauffassung gar nicht indiziert war, nicht im Sinn des § 345 Abs 4 widersetzt, so kann auch eine im Ergebnis fehlerhafte Subsumtion (unter § 76 StGB statt unter § 75 StGB) im Rechtsmittelverfahren (in der Regel) nicht mehr geändert werden, zumal bei der Ausführung eines materiellen Nichtigkeitsgrundes wie jenem des § 345 Abs 1 Z 12 StPO vom Wahrspruch der Geschwornen auszugehen ist.« Gerechnet in `anfechtungDurchStaatsanwaltMitFragenmangel`. Der Rechtssatz sagt „in der Regel“ (Wertung, nicht hart gerechnet). Altersvermerk: Entscheidung von 1987; Abs 4 und Z 12 sind seit 1. Jänner 1990 wörtlich gleich (Annahme für die Zeit davor).
* **OGH RS0101626** (`ECLI:AT:OGH0002:1983:RS0101626`, 11Os32/83; 14Os78/16a; 20Ds7/20i; 2020-09-03; zu § 345): »Wenn die (hier frühestens nach Verkündung des Wahrspruches mögliche) Rüge zu keiner Behebung des Mangels führen kann, daraus also für die Prozessökonomie nichts mehr zu gewinnen ist, verliert die Vorschrift des § 345 Abs 2 StPO ihre Bedeutung.« Gerechnet in `z1Abs2Sperre`.
* **OGH RS0114837** (`ECLI:AT:OGH0002:2001:RS0114837`, 15Os139/00 (15Os140/00); 15Os121/06t; 15Os160/07d; 11Os200/08h; 2009-02-17; zu § 345): »Dem Angeklagten erwächst kein (Nichtigkeit bewirkender) Nachteil, wenn er nach Beendigung der in seiner Abwesenheit durchgeführten Zeugenvernehmung nicht wieder vorgeführt wird, um ihm noch am selben Verhandlungstag das Ergebnis der Aussage mitzuteilen. Es genügt, wenn er in der fortgesetzten Hauptverhandlung - spätestens vor Schluss des Beweisverfahrens - davon in Kenntnis gesetzt wird. Das Unterbleiben einer Mitteilung über die in seiner Abwesenheit vom Gerichtshof beschlossene Abweisung eines vom Verteidiger gestellten Enthaftungsantrages gereicht ihm gleichfalls nicht zum Nachteil, weil es sich dabei um keine Beweisaufnahme handelt.« Gerechnet in `nachteilDurchUnterbliebeneMitteilung`.
* **OGH RS0117318** (`ECLI:AT:OGH0002:2003:RS0117318`, 13Os116/02; 2003-01-29; zu § 345): »Ein Vorbehalt der Nichtigkeitsbeschwerde durch den Staatsanwalt vor der Verweigerung oder Verkündung der Entscheidung des Gerichtes über den Antrag ist wirkungslos. Denn er kann nicht fundiert erklärt werden, solange der Beschwerdeführer die für die Entscheidung des Schwurgerichtshofes maßgeblichen Gründe, die erst mit der Verkündung bekannt gegeben werden, nicht kennt.« Gerechnet in `vorbehaltWirksam`.
* **OGH RS0119826** (`ECLI:AT:OGH0002:2005:RS0119826`, 11Os143/04; 2005-03-08; zu § 345): »Das Unterbleiben einer Zusatzfrage zu einer der Eventualfragen zur Hauptfrage kann zum Vorteil des Angeklagten nicht geltend gemacht werden (§ 345 Abs 3 StPO), wenn die Beantwortung der Eventualfragen infolge Bejahung der Hauptfrage unterblieben ist.« Gerechnet in `unterlasseneZusatzfrageZumVorteil`.
* **OGH RS0099883** (`ECLI:AT:OGH0002:1985:RS0099883`, 9Os158/85; 1985-10-23; zu § 346): »Das Unterbleiben einer Frage nach einem (weiteren) strafsatzändernden Erschwerungsumstand (hier: § 143 zweiter Satz StGB) kann vom Angeklagten mangels Nachteil nicht angefochten werden. Der Umstand hinwiederum, daß das Geschwornengericht bei der Strafbemessung die nämliche Tatfolge dennoch als erschwerend gewertet hat, kann als Strafbemessungstatsache ausschließlich mit Berufung bekämpft werden.« Gerechnet in `unterbliebeneErschwerungsfrageAnfechtbar` und `erschwerendeWertungBekaempfbar`.

Gelesen und nicht übernommen:
* RS0100054 (OGH, zu § 345): Der Rechtssatz besteht nur aus dem Stichwort „Rechtsunwirksamkeit der Anmeldung einer Nichtigkeitsbeschwerde vor der Urteilsfällung“ ohne Satz mit Voraussetzung und Rechtsfolge; eine Regel (Voraussetzung, Rechtsfolge, Reichweite) lässt sich aus dem Stichwort nicht ableiten und wäre erfunden; die Anmeldung nach § 284 ist nicht Gegenstand dieses Moduls.
* RS0100829 (OGH, zu § 345): Der Rechtssatz besteht nur aus dem Stichwort „Nichtbeiziehung von Geschwornen für Jugendstrafsachen - Zulässigkeit der Nichtigkeitsbeschwerde, wenn der Verteidiger davon erst nach Zustellung des Urteils und Erhalt des Hauptverhandlungsprotokolls Kenntnis erlangte“; ob die Sperre des Abs 2 bei Kenntnis erst nach der Zustellung nicht eingreift, folgt schon aus Abs 2, der Kenntnis voraussetzt (`z1Abs2Sperre`), und braucht keine Rechtsprechung.
* RS0122944 (OGH, zu § 330): Wie RS0116961: Anforderung an die Ausführung der Fragenrüge zur Hauptfrage nach schwerem Raub ohne uneigentliche Zusatzfrage; im Paket 12 behandelt, keine Voraussetzung eines Grundes.
* RS0099046 (OGH, zu § 344): Das rechtliche Interesse als Voraussetzung jedes Rechtsmittels rechnet schon `RechtsmittelBerechtigte.beschwerVoraussetzung`; der Rechtssatz sagt für das Geschworenenverfahren nichts anderes.
* RS0099963 (OGH, zu § 344): Betrifft die Anmeldungsfrist der Berufung des Privatbeteiligten ab der Verkündung (Fristberechnung, Paket 10); die Frist rechnet `Fristberechnung84`, der Rechtssatz sagt für das Geschworenenverfahren nichts anderes.
* RS0100190 (OGH, zu § 344): Betrifft die gesetzmäßige Ausführung einer Instruktionsrüge (Behauptung muss einen Gegenstand der Fragestellung betreffen); die Ausführung der Rüge ist kein Zustand des Verfahrens und nicht Gegenstand des Moduls zu § 323 (Paket 12, Rechtssätze zur Ausführung).
* RS0109958 (OGH, zu § 344): Betrifft die Bestimmtheit der Rüge (bloße Spekulationen über einen Ausschlussgrund genügen nicht) und die Würdigung einer Vorbereitung eines Zeugen im Einzelfall; keine abstrakte Voraussetzung oder Rechtsfolge.
* RS0114427 (OGH, zu § 344): Betrifft die Wahrnehmung der Nichtigkeit aus Z 11 zweiter Fall durch das Oberlandesgericht nach Zurückweisung in nichtöffentlicher Sitzung; gerechnet in `NichtoeffentlicheBeratungOgh` (Paket 8).
* RS0116961 (OGH, zu § 344): Die Fragenrüge zur unterlassenen uneigentlichen Zusatzfrage trotz § 330 Abs 2 ist in `FragenArtenGeschworene` (Paket 12) als nicht übernommen geführt (Anforderung an die Ausführung der Rüge, keine Voraussetzung eines Grundes).
* RS0098426 (OGH, zu § 345): Der Rechtssatz sagt, bei einem Verfolgungshindernis aus dem internationalen Strafrecht oder dem Auslieferungsverkehr sei „insbesondere“ dann sofort mit Freispruch vorzugehen, wenn kein Auslieferungsverfahren anhängig ist; das ist ein Beispiel ohne feste Voraussetzung (nicht „nur dann“), und die Art der Entscheidung des Obersten Gerichtshofs im Einzelfall ist keine Rechnung dieses Moduls.
* RS0099920 (OGH, zu § 345): Der Rechtssatz sagt nur, dass ein bestimmter Umstand (Nichtberücksichtigung oder Gewichtung von Milderungsgründen) den Grund der Z 13 „nicht herstellt“; ob der Grund der Z 13 vorliegt, ist eine Wertung der Strafbemessung (Eingabe in `Nichtigkeitsgruende.z11Nichtigkeit`), und der Umstand ist keine Eingabe eines Moduls.
* RS0100860 (OGH, zu § 345): Betrifft die gesetzmäßige Ausführung der Rüge einer unterlassenen Fragestellung (Substantiierung durch konkrete Tatsachen nach § 314 Abs 1); eine Anforderung an die Ausführung und kein Merkmal eines Nichtigkeitsgrundes.
* RS0111311 (OGH, zu § 345): Betrifft die gesetzmäßige Ausführung einer Instruktionsrüge zu einer unbeantwortet gebliebenen Eventualfrage (Darlegung der Auswirkung auf die Hauptfrage); eine Anforderung an die Ausführung der Rüge, schon als nicht übernommen geführt in `AusfuehrungNichtigkeitsbeschwerde`; die Unterlassung selbst rechnet `unterlasseneZusatzfrageZumVorteil` (RS0119826).
* RS0117048 (OGH, zu § 345): Der Rechtssatz sagt, ein nichtigkeitsbegründender Ausschluss der Öffentlichkeit könne auch durch faktische Hinderung Interessierter verwirklicht werden; das ist eine Wertung zur Öffentlichkeit der Hauptverhandlung (§§ 228, 229, `Nichtigkeitsgruende.z3Nichtigkeit` mit der Vorschrift des § 228) und keine Eigenheit des Geschworenenverfahrens.
* RS0117961 (OGH, zu § 345): Betrifft die Anforderungen an die Tatsachenrüge (Bezug zu aktenkundigem Beweismaterial); die Rüge rechnet `Nichtigkeitsgruende.z5aTatsachenruege` über die Wertung der erheblichen Bedenken, die Eingabe ist.
* RS0119071 (OGH, zu § 345): Betrifft die gesetzmäßige Ausführung der Instruktionsrüge (Auseinandersetzung mit der schriftlichen Rechtsbelehrung); eine Anforderung an die Ausführung, keine Voraussetzung eines Grundes.
* RS0119082 (OGH, zu § 345): Betrifft die Fassung der Hauptfrage nach § 312 (Merkmale und Konkretisierung der Tat) und ihre Überprüfbarkeit; in `FragenArtenGeschworene` (Paket 12) gerechnet, hier ohne eigene Aussage zum Katalog.
* RS0097890 (OGH, zu § 348): Der Rechtssatz zum ex-offo-Verteidiger für den Gerichtstag ist in `GerichtstagOgh` (Paket 8) gerechnet; § 348 verweist dorthin (`verteidigerFuerGerichtstag`).
* RS0112230 (OGH, zu § 348): Betrifft die notwendige Verteidigung nach § 41 und die Rechtsprechung zur früheren Fassung für den Gerichtstag; gerechnet in `GerichtstagOgh` (Paket 8), das Modul zu § 348 verweist darauf.

## Spannungen

### Z 11 lit b: nur prozessuale Verfolgungshindernisse nach RS0100197, anders als § 281 Abs 1 Z 9 lit b
**Art:** Einschränkung

**Wortlaut:** § 345 Abs 1 Z 11 lit b: „ob die Verfolgung der Tat aus Gründen des Prozeßrechtes ausgeschlossen ist,“ (NOR40267196)

**Rechtsprechung:** OGH RS0100197 (`ECLI:AT:OGH0002:1980:RS0100197`), zuletzt 2025-07-01: »§ 345 Abs 1 Z 11 lit b StPO erfaßt allein prozessuale Verfolgungshindernisse; ein materiellrechtlicher Strafaufhebungsgrund (hier § 65 Abs 4 Z 3 StGB) kann damit nicht geltendgemacht werden.«

**Modell:** Der Wortlaut nennt Gründe des Prozessrechts; der Rechtssatz schließt materiellrechtliche Strafaufhebungsgründe aus. Das Modell rechnet `z11bErfasstHindernis`: Bei einem materiellrechtlichen Strafaufhebungsgrund ist der Grund ausgeschlossen, bei einem prozessualen Verfolgungshindernis sagt die Regel nichts (nichtGeregelt, notwendige Bedingung).

### Nichtigkeitsbeschwerde der Staatsanwaltschaft zum Vorteil des Angeklagten im Geschworenenverfahren (RS0134775)
**Art:** Ergänzung

**Wortlaut:** § 344 Satz 2: „sind auf Rechtsmittel gegen Urteile der Geschworenengerichte dem Sinne nach anzuwenden“ (NOR12036902)

**Rechtsprechung:** OGH RS0134775 (`ECLI:AT:OGH0002:2024:RS0134775`), zuletzt 2026-10-19: »Urteilsanfechtung mit Nichtigkeitsbeschwerde zum Vorteil des Angeklagten gegen dessen Willen ist der Staatsanwaltschaft im kollegialgerichtlichen Verfahren verwehrt.«

**Modell:** Der Rechtssatz stellt klar, dass § 282 Abs 1 Satz 1 im Geschworenenverfahren als Kollegialverfahren gilt. Das Modell rechnet `zumVorteilImGeschworenenverfahren` über die Brücke zu `RechtsmittelBerechtigte.zumVorteilBerechtigt`, wobei das Kollegialgericht aus der Besetzung des Schwurgerichts folgt; gegen den Willen des Angeklagten ist die Beschwerde der Staatsanwaltschaft ausgeschlossen.

### Vorbehalt nach Abs 4: sofort nach der Entscheidung, nicht vorher (RS0100109, RS0117318)
**Art:** Einschränkung

**Wortlaut:** § 345 Abs 4 Satz 1: „und sich sofort nach der Verweigerung oder Verkündung dieser Entscheidung die Nichtigkeitsbeschwerde vorbehalten hat“ (NOR40267196)

**Rechtsprechung:** OGH RS0117318 (`ECLI:AT:OGH0002:2003:RS0117318`), 2003-01-29: »Ein Vorbehalt der Nichtigkeitsbeschwerde durch den Staatsanwalt vor der Verweigerung oder Verkündung der Entscheidung des Gerichtes über den Antrag ist wirkungslos. Denn er kann nicht fundiert erklärt werden, solange der Beschwerdeführer die für die Entscheidung des Schwurgerichtshofes maßgeblichen Gründe, die erst mit der Verkündung bekannt gegeben werden, nicht kennt.«

**Modell:** Der Wortlaut verlangt den Vorbehalt „sofort nach“ der Verweigerung oder Verkündung; der Rechtssatz folgert, dass ein früher erklärter Vorbehalt wirkungslos ist. Das Modell rechnet `vorbehaltWirksam`: Ein vor der Entscheidung erklärter Vorbehalt gilt als nicht erfolgt, ein nachher erklärter hängt von der Eingabe ab, ob er sofort erfolgt.

### Staatsanwalt ohne Vorbehalt: kein Rückgriff auf Mängel der Fragestellung über Z 9, und über Z 12 „in der Regel“ (RS0100974, RS0100417, RS0101445)
**Art:** Einschränkung

**Wortlaut:** § 345 Abs 4 Satz 1: „Zum Nachteile des Angeklagten können die unter Abs. 1 Z. 2, 7 und 10a erwähnten Nichtigkeitsgründe niemals, die unter Abs. 1 Z. 3 bis 6 und 10 erwähnten aber nur dann geltend gemacht werden“ (NOR40267196)

**Rechtsprechung:** OGH RS0100974 (`ECLI:AT:OGH0002:1973:RS0100974`), 1973-09-28: »Bei Unterlassung des Vorbehaltes nach § 345 Abs 4 StPO ist dem öffentlichen Ankläger die Anfechtung des Urteiles nach § 345 Abs 1 Z 9 StPO versagt, insoferne er zur Begründung dieser Rüge auf Mängel der Fragestellung zurückgreift.«

**Modell:** Der Wortlaut des Abs 4 nennt die Gründe Z 3 bis 6 und 10, nicht die Z 9 und Z 12. Die Rechtssätze verhindern, dass der Staatsanwalt über diese Gründe den Ausschluss des Abs 4 umgeht. Das Modell rechnet `anfechtungDurchStaatsanwaltMitFragenmangel`: Greift er auf Mängel der Fragestellung zurück und fehlt der Vorbehalt, ist die Anfechtung über Z 9 ausgeschlossen (RS0100974 und RS0100417 ohne Einschränkung). Für die Z 12 sagt RS0101445 „in der Regel“; ob ein Fall der Regel vorliegt, ist Eingabe (`ja` ausgeschlossen, `nein` nichtGeregelt, `offen` offen).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Z 8 und Abs 3 und 4:** Die Z 8 steht weder unter den Gründen „Z. 3 bis 6 und 10“ des Abs 3 noch in den Gründen des Abs 4; die Einschränkungen gelten für sie nicht (RS0100954). Das Modell rechnet `zumVorteilGesperrt345` für Z 8 mit nichtGeregelt.
* **Z 1 bis 13 und die eingeschobenen Gründe:** Ob die Z 10a und die Z 12a in einer Bereichsangabe („Z. 1 bis 13“, „Z. 11 bis 13“) mitgemeint sind, sagt der Wortlaut nicht; das Modell nimmt die Lesart als Eingabe (`Nichtigkeitsgrund345.imBereichLesart`); in § 285d nennt der Text die Z 10a ausdrücklich, die Z 12a nicht.
* **Privatbeteiligter in Abs 4 Satz 2:** § 282 Abs 2 gilt „sinngemäß“; das Modell überträgt den Fall des § 282 Abs 2 über `fallDes282Abs2Nach345` auf die Gründe mit Entsprechung im Katalog des § 281 (Z 5 statt Z 4) und rechnet für die übrigen Gründe, dass der Fall nicht vorliegt.

## Befunde

* **Katalog und Rechtsmittel (`katalog_344_beispiele`):** Die Stellung der Gründe (Z 10a und Z 12a eingeschoben), die Bereichsangaben mit Lesart, die Aufzählung des § 285d, die Entsprechungen zum Katalog des § 281, Nichtigkeitsbeschwerde und Berufung gegen Urteile der Geschworenengerichte, kein anderes Rechtsmittel; Z 11 lit b nur bei prozessualen Hindernissen; der Einwand der Verfassungswidrigkeit der Tatbestandsnorm begründet nie Nichtigkeit nach Z 11 lit a.
* **Unterschied der Kataloge (`eingeschoben_im_katalog_281_gegen_345`):** Z 1 bis 5 des § 345 enthält die Z 2 (entspricht der eingeschobenen Z 1a des § 281) sicher, der Bereich Z 1 bis 4 des § 281 nur nach der Lesart.
* **Z 1 und Abs 2 (`z1_345_beispiele`):** Die drei Fälle der Z 1 samt der Jugendstrafsache (keine Geschworenen für Jugendstrafsachen, weniger als zwei Lehrberufler); die Sperre des Abs 2 bei Kenntnis des Angeklagten oder des Verteidigers ohne rechtzeitige Rüge, nicht ohne Kenntnis (das folgt aus Abs 2) und nicht, wenn die Rüge den Mangel nicht mehr beheben kann (RS0101626).
* **Z 4 bis Z 10 (`z4_bis_z10_345_beispiele`, `entsprechungen_und_klammerliste_beispiele`, `z6_z10_wie_281_abs3`, `niemals_zum_nachteil_aus_281`):** Die Klammerliste der Z 4 (gemeinsam mit § 281 Abs 1 Z 3 und die vier nur im § 345 genannten Vorschriften), die Z 6 bis Z 10 mit ihren Rechnungen; Z 6 und Z 10 stimmen in den Absätzen 3 und 4 mit § 281 Abs 3 überein, Z 2, 7 und 10a niemals zum Nachteil.
* **Abs 3 und 4 (`abs3_abs4_345_beispiele`):** Die Gründe zum Vorteil (Sperre bei unzweifelhaft fehlendem Nachteil) und zum Nachteil (vier notwendige Bedingungen, Vorbehalt, Privatbeteiligter), Anfechtung durch den Staatsanwalt mit Fragenmangel (Z 9 hart, Z 12 mit der Wertung zur Regel).
* **Berufung und Gerichtstag (`berufung_gerichtstag_345_beispiele`):** Berufung gegen den Strafausspruch nach § 346, Erschwerungsfrage und erschwerende Wertung, Verteidiger für den Gerichtstag.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Gründe der Z 3, 5, 11 lit a, 12, 12a und 13 sind wortgleich mit denen des § 281 und werden über die Rechnung des Moduls `Nichtigkeitsgruende` gerechnet; das Modell nimmt an, dass „Geschworenengericht“ statt „Gericht“ keinen Unterschied macht. Die Voraussetzungen der Gründe Z 4, Z 6, Z 9 und Z 10 stehen in den Modulen zu den jeweiligen Paragraphen; hier steht nur der Grund. Z 12a ist nur über die Lesart zu den eingeschobenen Gründen in den Bereich „Z 11 bis 13“ einbezogen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 228 Mutanten, 187 gültig, 180 getötet, 7 überlebt, 41 ungültig. Alle sieben Überlebenden sind gleichwertig: drei ändern in `zumVorteilImGeschworenenverfahren` nur die Schwelle der Mitgliederzahl (1 durch 0 oder 2 ersetzt, ‚<‘ durch ‚≤‘; das Schwurgericht hat elf Mitglieder, die Schwelle ist nie verschieden); vier vertauschen nur Operanden von `Wertung.oder` oder `Wertung.und` (in `z9Nichtigkeit345`, `z10Grund345` und zweimal in `zumNachteilGesperrt345`; kommutativ, auch mit ‚offen‘, und `z234ZumNachteil` behandelt die Eingaben ‚Ankläger begehrt Entscheidung‘ und ‚sofort vorbehalten‘ symmetrisch). Sätze ohne brechenden Mutanten: `niemals_zum_nachteil_aus_281` (allgemein über alle Gründe mit einer Voraussetzung über die Zuordnung, die Zuordnung ist durch `entsprechungen_und_klammerliste_beispiele` gebunden) und `z4_nicht_genannte_vorschrift_ausgeschlossen` (∀-Satz zu `z4Nichtigkeit345 none`; die Definition ist durch `z4_bis_z10_345_beispiele` gebunden). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `rechtsmittelGegenGeschworenenurteil`, `z6Nichtigkeit345`, `zumVorteilGesperrt345`, `berufungGegenStrafausspruch`, `erschwerendeWertungBekaempfbar`.

## Nicht modelliert

* @nicht-modelliert p348/t1/satz2: Anmerkung der Redaktion (Vermerk BGBl. Nr. 569/1973, Art. III Z. 7), keine Rechtsnorm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 344, 345, 346, 348 StPO, OGH RS0100945, RS0101195, RS0101251, RS0100197, RS0100250, RS0134775, RS0053859, RS0097402, RS0097452, RS0099257, RS0100109, RS0100417, RS0100558, RS0100949, RS0100954, RS0100974, RS0101068, RS0101445, RS0101626, RS0114837, RS0117318, RS0119826, RS0099883 | `katalog_344_beispiele`, `grund_im_katalog_wie_281`, `eingeschoben_im_katalog_281_gegen_345`, `z1_345_beispiele`, `z4_bis_z10_345_beispiele`, `z4_nicht_genannte_vorschrift_ausgeschlossen`, `entsprechungen_und_klammerliste_beispiele`, `z6_z10_wie_281_abs3`, `niemals_zum_nachteil_aus_281`, `abs3_abs4_345_beispiele`, `berufung_gerichtstag_345_beispiele`

namespace AustrianLawLean.StPO.RechtsmittelGeschworenengericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund Richtung Z3Vorschrift)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelform Rechtsmittelwerber)
open AustrianLawLean.StPO.RechtsbelehrungGeschworene (Belehrungsteil)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Die Nichtigkeitsgründe des § 345 Abs 1 -/

/-- Die Nichtigkeitsgründe des § 345 Abs 1 (Z 11 in zwei Fällen: Buchstaben a und b; Z 10a und Z 12a sind eingeschoben). -/
inductive Nichtigkeitsgrund345 where
  /-- Z 1: Schwurgerichtshof oder Geschworenenbank nicht gehörig besetzt, nicht alle Richter und Geschworenen beigewohnt oder ausgeschlossener Richter oder Geschworener beteiligt. -/
  | z1
  /-- Z 2: Hauptverhandlung ohne Beiziehung eines Verteidigers geführt. -/
  | z2
  /-- Z 3: Verlesung eines Protokolls oder amtlichen Schriftstücks über eine nichtige Erkundigung oder Beweisaufnahme trotz Widerspruchs. -/
  | z3
  /-- Z 4: Verletzung einer bei sonstiger Nichtigkeit angeordneten Bestimmung in der Hauptverhandlung. -/
  | z4
  /-- Z 5: Unterlassene Erkenntnis über einen Antrag oder gesetzwidriger Beschluss gegen Antrag oder Widerspruch. -/
  | z5
  /-- Z 6: Verletzung einer der Vorschriften der §§ 312 bis 317 (Fragestellung). -/
  | z6
  /-- Z 7: Frage mit Verletzung des § 267 gestellt und bejaht. -/
  | z7
  /-- Z 8: Unrichtige Rechtsbelehrung der Geschworenen. -/
  | z8
  /-- Z 9: Antwort der Geschworenen undeutlich, unvollständig oder in sich widersprechend. -/
  | z9
  /-- Z 10: Verbesserung des Wahrspruchs mit Unrecht aufgetragen oder mit Unrecht nicht aufgetragen. -/
  | z10
  /-- Z 10a: Erhebliche Bedenken gegen die Richtigkeit der im Wahrspruch festgestellten entscheidenden Tatsachen. -/
  | z10a
  /-- Z 11 lit a: Entscheidung über die Frage, ob die Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründet. -/
  | z11a
  /-- Z 11 lit b: Entscheidung über die Frage, ob die Verfolgung aus Gründen des Prozessrechts ausgeschlossen ist. -/
  | z11b
  /-- Z 12: Tat durch unrichtige Gesetzesauslegung einem darauf nicht anzuwendenden Strafgesetz unterzogen. -/
  | z12
  /-- Z 12a: Es wäre nach § 199, verweisenden Vorschriften oder § 37 SMG vorzugehen gewesen. -/
  | z12a
  /-- Z 13: Überschreitung der Strafbefugnis oder offenbar unrichtige Beurteilung maßgebender Strafbemessungstatsachen. -/
  | z13
  deriving DecidableEq, Repr

/-- Die Stellung des Grundes in der Aufzählung des Abs 1 (für Bereichsangaben wie ‚Z 1 bis 13‘; die beiden Fälle der Z 11 teilen eine Stelle). -/
def Nichtigkeitsgrund345.reihenfolge : Nichtigkeitsgrund345 → Nat
  | .z1 => 1 | .z2 => 2 | .z3 => 3 | .z4 => 4 | .z5 => 5 | .z6 => 6 | .z7 => 7 | .z8 => 8 | .z9 => 9 | .z10 => 10
  | .z10a => 11 | .z11a | .z11b => 12 | .z12 => 13 | .z12a => 14 | .z13 => 15

/-- Die in die Aufzählung eingeschobenen Gründe mit Buchstabenzusatz (Z 10a, Z 12a). -/
def Nichtigkeitsgrund345.eingeschoben : Nichtigkeitsgrund345 → Bool
  | .z10a | .z12a => true
  | _ => false

/-- Der Grund liegt im Bereich von einem bis zu einem anderen Grund der Aufzählung (einschließlich beider Enden). Ein eingeschobener Grund (Z 10a, Z 12a) zwischen den genannten Enden gehört nur nach der Lesart (Eingabe) dazu, wie bei `Nichtigkeitsgrund.imBereichLesart` für den Katalog des § 281; ein Grund außerhalb der Reihenfolge liegt nicht im Bereich (`nein`), ein genannter Endpunkt liegt darin (`ja`).
    Die Lesart betrifft den Wortlaut des § 344 Satz 3 („Z 1 bis 13“); Rechtsprechung dazu enthält das Modul nicht. -/
def Nichtigkeitsgrund345.imBereichLesart (g von bis : Nichtigkeitsgrund345) (eingeschobeneGruendeGehoeren : Wertung) : Wertung :=
  if !(von.reihenfolge ≤ g.reihenfolge && g.reihenfolge ≤ bis.reihenfolge) then .nein
  else if g.eingeschoben && g != von && g != bis then eingeschobeneGruendeGehoeren
  else .ja

/-- § 345 Abs 1 (Brücke zu `Nichtigkeitsgruende`, § 281 Abs 1): Der Katalog des § 345 ist nach dem Vorbild des § 281 gebaut; ein Grund hat einen entsprechenden Grund des § 281, wenn die Vorschriften nach Inhalt und Aufbau zusammengehören: Z 1 zu Z 1, Z 2 (Hauptverhandlung ohne Verteidiger) zu Z 1a, Z 3 zu Z 2 (Verlesung nichtiger Erkundigungen), Z 4 zu Z 3 (Klammerliste), Z 5 zu Z 4 (Antrag und Beschluss), Z 7 (Frage unter Verletzung des § 267) zu Z 8 (Anklageüberschreitung), Z 10a zu Z 5a (Tatsachenrüge), Z 11 lit a zu Z 9 lit a, Z 11 lit b zu Z 9 lit b, Z 12 zu Z 10, Z 12a zu Z 10a (Diversion) und Z 13 zu Z 11 (Strafbemessung). Z 6, Z 8, Z 9 und Z 10 betreffen Fragestellung, Rechtsbelehrung, Wahrspruch und Verbesserung und haben keinen Entsprechungsgrund (`none`). Die Zuordnung bestimmt in den Absätzen 3 und 4 die Rechnung nach § 281 Abs 2 und 3. Wortgleich mit dem entsprechenden Grund sind Z 3, Z 5, Z 11 lit a, Z 12, Z 12a und Z 13 (nur das Gericht heißt Geschworenengericht); deren Rechnung ist die des Moduls `Nichtigkeitsgruende` und wird hier nicht kopiert.
    * @key p345/abs1/z3
    * @key p345/abs1/z5
    * @key p345/abs1/z10a
    * @key p345/abs1/z11/satz1
    * @key p345/abs1/z11/lita
    * @key p345/abs1/z11/s1
    * @key p345/abs1/z12
    * @key p345/abs1/z12a
    * @key p345/abs1/z13 -/
def entsprechungParagraph281 : Nichtigkeitsgrund345 → Option Nichtigkeitsgrund
  | .z1 => some .z1
  | .z2 => some .z1a
  | .z3 => some .z2
  | .z4 => some .z3
  | .z5 => some .z4
  | .z7 => some .z8
  | .z10a => some .z5a
  | .z11a => some .z9a
  | .z11b => some .z9b
  | .z12 => some .z10
  | .z12a => some .z10a
  | .z13 => some .z11
  | .z6 | .z8 | .z9 | .z10 => none

/-! ## § 344: Rechtsmittel gegen Urteile der Geschworenengerichte -/

/-- § 344 Satz 1 und 2 (Brücke zu § 280, `RechtsmittelBerechtigte.rechtsmittelOffen`): Gegen die Urteile der Geschworenengerichte stehen die Rechtsmittel der Nichtigkeitsbeschwerde und der Berufung offen (`besteht`); die Vorschriften für Rechtsmittel gegen Urteile der Schöffengerichte (§§ 280 bis 296a) sind dem Sinne nach anzuwenden, also auch § 280 Satz 1, das für das Urteil des Schöffengerichts jedes andere Rechtsmittel `ausgeschlossen` hat. Für ein anderes Rechtsmittel ergibt sich deshalb in sinngemäßer Anwendung dasselbe Ergebnis wie für das Schöffengericht.
    * @key p344/t1/satz1
    * @key p344/t1/satz2 -/
def rechtsmittelGegenGeschworenenurteil (f : Rechtsmittelform) : Ausgang :=
  match f with
  | .nichtigkeitsbeschwerde | .berufung => .besteht
  | .anderes => AustrianLawLean.StPO.RechtsmittelBerechtigte.rechtsmittelOffen .schoeffengericht .anderes

/-- Rechtsprechung (RS0134775) zu § 344 (Brücke zu § 282 Abs 1 Satz 1, `RechtsmittelBerechtigte.zumVorteilBerechtigt`): Die Staatsanwaltschaft kann die Nichtigkeitsbeschwerde zum Vorteil des Angeklagten im kollegialgerichtlichen Verfahren nicht gegen dessen Willen ergreifen. Das Geschworenengericht ist ein Kollegialgericht; das ist aus der Besetzung gerechnet (`Gerichtsbesetzung.richter` und `Gerichtsbesetzung.laien` des Schwurgerichts ergeben mehr als ein Mitglied). Gegen den Willen des Angeklagten ist die Beschwerde der Staatsanwaltschaft `ausgeschlossen`, bei offenem Willen `offen`.
    * Rechtsprechung zu § 344. -/
def zumVorteilImGeschworenenverfahren (b : Rechtsmittelwerber) (gegenDenWillenDesAngeklagten : Wertung) : Ausgang :=
  AustrianLawLean.StPO.RechtsmittelBerechtigte.zumVorteilBerechtigt b
    (decide (1 < Gerichtsbesetzung.schwurgericht.richter + Gerichtsbesetzung.schwurgericht.laien)) gegenDenWillenDesAngeklagten

/-- § 344 Satz 3, erster Teil: Im § 285a (Zurückweisung der Nichtigkeitsbeschwerde bei nichtöffentlicher Beratung) treten an die Stelle der Gründe des § 281 die der Z 1 bis 13 des § 345 Abs 1. Ob ein Grund zu dem Bereich gehört, ist für die beiden eingeschobenen Gründe (Z 10a, Z 12a) die Lesart (Eingabe, wie bei Bereichsangaben des § 281); alle Gründe von Z 1 bis Z 13 und die Buchstaben der Z 11 liegen darin, außer den eingeschobenen nach der Lesart. Der Bereich reicht von Z 1 bis Z 13 und nicht über Z 13 hinaus.
    * @key p344/t1/satz3 -/
def imParagraph285a (g : Nichtigkeitsgrund345) (eingeschobeneGruendeGehoeren : Wertung) : Wertung :=
  g.imBereichLesart .z1 .z13 eingeschobeneGruendeGehoeren

/-- § 344 Satz 3, zweiter Teil: Im § 285d (Zurückweisung bei einfacher Beratung) treten die Gründe der Z 1 bis 5, 10a und 13 des § 345 Abs 1 an die Stelle der in § 285d bezeichneten Gründe. Die Aufzählung ist einzeln (‚Z 1 bis 5, 10a und 13‘): Z 1 bis 5, Z 10a und Z 13 sind erfasst, alle anderen nicht; die Z 12a ist nicht genannt (keine Lesart nötig, weil der Text den Grund 10a ausdrücklich nennt und die Z 12a nicht).
    * @key p344/t1/satz3 -/
def imParagraph285d : Nichtigkeitsgrund345 → Bool
  | .z1 | .z2 | .z3 | .z4 | .z5 | .z10a | .z13 => true
  | _ => false

/-- § 345 Abs 1 Z 11 lit b mit RS0100197 (im Gegensatz zu § 281 Abs 1 Z 9 lit b): Der Nichtigkeitsgrund der Z 11 lit b erfasst allein Fälle, in denen die Verfolgung der Tat aus Gründen des Prozessrechts ausgeschlossen ist, nicht einen materiellrechtlichen Strafaufhebungsgrund („allein“: notwendige Bedingung). Bei einem materiellrechtlichen Strafaufhebungsgrund ist der Grund `ausgeschlossen`; liegt ein prozessuales Verfolgungshindernis vor, sagt der Text nichts weiter (`nichtGeregelt`). Beim § 281 Abs 1 Z 9 lit b gehören beide Arten zum Grund.
    * @key p345/abs1/z11/litb -/
def z11bErfasstHindernis (prozessualesVerfolgungshindernis : Bool) : Ausgang :=
  if prozessualesVerfolgungshindernis then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0053859) zu § 345 Abs 1 Z 11 lit a: Der Einwand, durch die Entscheidung über die Frage, ob die dem Angeklagten zur Last fallende Tat eine zur Zuständigkeit der Gerichte gehörige strafbare Handlung begründe, sei ein Gesetz verletzt oder unrichtig angewendet worden, kann „niemals“ auf die Behauptung der Verfassungswidrigkeit der angewendeten Tatbestandsnormen gestützt werden; dadurch gelangt jedenfalls keine Nichtigkeit zur Darstellung. Stützt sich der Einwand darauf, ist die Nichtigkeit `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def z11aMitVerfassungswidrigkeitDerTatbestandsnorm (stuetztSichAufVerfassungswidrigkeit : Bool) : Ausgang :=
  if stuetztSichAufVerfassungswidrigkeit then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100250) zu § 344: Überzeugt sich der Oberste Gerichtshof anlässlich der Zurückweisung einer Nichtigkeitsbeschwerde in nichtöffentlicher Sitzung davon, dass zum Nachteil des Angeklagten das Strafgesetz unrichtig angewendet worden ist, ist ein Gerichtstag zur öffentlichen Verhandlung anzuordnen (§§ 285d Abs 2, 290 Abs 1, 344). Sind beide Voraussetzungen erfüllt, `besteht` die Anordnung; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 344. -/
def gerichtstagAnzuordnen (inNichtoeffentlicherSitzungZurueckgewiesen zumNachteilUnrichtigAngewendet : Bool) : Ausgang :=
  if inNichtoeffentlicherSitzungZurueckgewiesen && zumNachteilUnrichtigAngewendet then .besteht else .nichtGeregelt

/-! ## § 345 Abs 1: Der Katalog -/

/-- § 345 Abs 1 Satz 1 (Brücke zu § 281 Abs 1 Satz 1, `Nichtigkeitsgruende.grundImKatalog`): Die Nichtigkeitsbeschwerde kann, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist, nur wegen eines der Gründe des Katalogs ergriffen werden. Ein Grund außerhalb des Katalogs (`none`) ist ohne besondere Vorschrift `ausgeschlossen`, mit besonderer Vorschrift sagt der Satz nichts (`nichtGeregelt`); jeder Konstruktor von `Nichtigkeitsgrund345` ist ein Grund des Katalogs (Z 1 bis 13 samt Z 10a und Z 12a) und erfüllt die notwendige Bedingung (`nichtGeregelt`; die Voraussetzungen der Geltendmachung stehen bei den einzelnen Gründen). Außerhalb des Katalogs stimmt das Ergebnis mit dem des § 281 überein (`grund_im_katalog_wie_281`).
    * @key p345/abs1/satz1 -/
def grundImKatalog345 (g : Option Nichtigkeitsgrund345) (besondereVorschriftLaesstAndereGruendeZu : Bool) : Ausgang :=
  match g with
  | some _ => .nichtGeregelt
  | none => if besondereVorschriftLaesstAndereGruendeZu then .nichtGeregelt else .ausgeschlossen

/-- Brücke zu § 281 Abs 1 Satz 1: Außerhalb des Katalogs rechnet `grundImKatalog345` für jede Eingabe wie `Nichtigkeitsgruende.grundImKatalog`; jeder Grund des Katalogs des § 345 (also auch die ohne Entsprechung im § 281: Z 6, 8, 9, 10) erfüllt die notwendige Bedingung (`nichtGeregelt`), für jede Eingabe zur besonderen Vorschrift. -/
theorem grund_im_katalog_wie_281 (g : Nichtigkeitsgrund345) (b : Bool) :
    grundImKatalog345 none b = AustrianLawLean.StPO.Nichtigkeitsgruende.grundImKatalog none b ∧
    grundImKatalog345 (some g) b = .nichtGeregelt := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- § 345 Abs 1 Z 1, erster Teil (der Grund, Brücke zu § 281 Abs 1 Z 1, `Nichtigkeitsgruende.z1GrundLiegtVor`): Der Schwurgerichtshof oder die Geschworenenbank war nicht gehörig besetzt, nicht alle Richter und Geschworenen wohnten der ganzen Verhandlung bei, oder ein ausgeschlossener Richter oder Geschworener (§§ 43 und 46) beteiligte sich. Als nicht gehörig besetzt gilt die Geschworenenbank auch dann, wenn in einer Jugendstrafsache nicht Geschworene für Jugendstrafsachen oder nicht mindestens zwei im Lehrberufe tätige oder tätig gewesene Personen der Geschworenenbank angehört haben (Zahlenvergleich: weniger als zwei Lehrberufler). Jeder Fall ist für sich hinreichend (`besteht`), ein verneinter sagt nichts (`nichtGeregelt`), ein offener bleibt `offen`; die drei Fälle sind die der Z 1 des § 281.
    * @key p345/abs1/z1 -/
def z1GrundLiegtVor345 (nichtGehoerigBesetzt nichtAlleBeigewohnt ausgeschlossenerBeteiligt : Wertung)
    (jugendstrafsache geschworeneFuerJugendstrafsachen : Bool) (anzahlLehrberufler : Nat) : Ausgang :=
  AustrianLawLean.StPO.Nichtigkeitsgruende.z1GrundLiegtVor
    (Wertung.oder nichtGehoerigBesetzt
      (Wertung.ofBool (jugendstrafsache && (!geschworeneFuerJugendstrafsachen || decide (anzahlLehrberufler < 2)))))
    nichtAlleBeigewohnt ausgeschlossenerBeteiligt

/-- § 345 Abs 2 mit RS0097452, RS0097402, RS0101626 (Brücke zu § 281 Abs 1 Z 1, `Nichtigkeitsgruende.z1AusnahmeGesperrt`): Die in der Z 1 angeführten Gründe können nur dann geltend gemacht werden, wenn der Beschwerdeführer den Umstand gleich bei Beginn der Verhandlung oder, wenn er ihm erst später bekannt wurde, sogleich nach Kenntnis geltend gemacht hat (prozessuale Voraussetzung, RS0097452). Der Kenntnis des Angeklagten steht die seines Verteidigers gleich (RS0097402). Wer den Umstand erst nach der Urteilsfällung kannte, wird nicht gesperrt, weil die Sperre Kenntnis voraussetzt (folgt aus dem Text des Abs 2 und aus der Eingabe zur Kenntnis; ohne Rechtssatz, RS0100829 ist als Stichwort nicht übernommen). Kann die Rüge den Mangel nicht mehr beheben (frühestens nach der Verkündung des Wahrspruchs möglich), verliert die Vorschrift ihre Bedeutung (RS0101626). Die Sperre ist `ausgeschlossen`, wenn der Umstand dem Angeklagten oder seinem Verteidiger vor oder während der Hauptverhandlung bekannt war und nicht rechtzeitig geltend gemacht wurde, und die Rüge den Mangel noch beheben könnte; sonst sagt Abs 2 nichts (`nichtGeregelt`); offene Wertungen bleiben `offen`, soweit nicht ohnehin nichts gesperrt ist.
    * @key p345/abs2 -/
def z1Abs2Sperre (kenntnisDesAngeklagten kenntnisDesVerteidigers rechtzeitigGeltendGemacht ruegeKoenntenMangelBeheben : Wertung) : Ausgang :=
  let sperre := AustrianLawLean.StPO.Nichtigkeitsgruende.z1AusnahmeGesperrt (Wertung.oder kenntnisDesAngeklagten kenntnisDesVerteidigers) rechtzeitigGeltendGemacht
  match ruegeKoenntenMangelBeheben with
  | .nein => .nichtGeregelt
  | .ja => sperre
  | .offen => if sperre = .nichtGeregelt then .nichtGeregelt else .offen

/-- § 345 Abs 1 Z 2 (Brücke zu § 281 Abs 1 Z 1a, `Nichtigkeitsgruende.z1aLegitimiert`): Die Hauptverhandlung ist ohne Beiziehung eines Verteidigers geführt worden. Der Grund ist hinreichend (`besteht` bei `ja`, sonst `nichtGeregelt`); wer selbst vertreten war, ist nicht legitimiert (RS0099257 zu § 281, über `z1aLegitimiert`: `ausgeschlossen`). Der Grund besteht für die Geltendmachung nur ohne diese Sperre.
    * @key p345/abs1/z2 -/
def z2Nichtigkeit345 (hauptverhandlungOhneVerteidigerGefuehrt : Wertung) (eigeneVertretungFehlte : Bool) : Ausgang :=
  AustrianLawLean.StPO.Nichtigkeitsgruende.geltendmachungMoeglich
    (AustrianLawLean.StPO.Nichtigkeitsgruende.z1aLegitimiert eigeneVertretungFehlte) (vonWertungHinreichend hauptverhandlungOhneVerteidigerGefuehrt)

/-- Eine Bestimmung der Klammerliste der Z 4 (§ 345 Abs 1 Z 4): die Vorschriften, deren Einhaltung das Gesetz bei sonstiger Nichtigkeit anordnet. Gegenüber der Klammerliste des § 281 Abs 1 Z 3 fehlt § 240a und kommen die §§ 305, 310, 329 und 340 hinzu. -/
inductive Z4Vorschrift345 where
  | p115jAbs1
  | p126Abs4
  | p140Abs1
  | p144Abs1
  | p155Abs1
  | p157Abs2
  | p159Abs3
  | p221Abs2
  | p228
  | p250
  | p252
  | p260
  | p271
  | p305
  | p310
  | p329
  | p340
  | p427
  | p434dAbs1
  | p434dAbs2
  | p439Abs1
  | p439Abs2
  deriving DecidableEq, Repr

/-- Die gemeinsame Vorschrift der Klammerlisten der Z 4 des § 345 und der Z 3 des § 281; für die vier Bestimmungen nur des § 345 (§§ 305, 310, 329, 340) gibt es keine (`none`). -/
def Z4Vorschrift345.alsZ3Vorschrift : Z4Vorschrift345 → Option Z3Vorschrift
  | .p115jAbs1 => some .p115jAbs1 | .p126Abs4 => some .p126Abs4 | .p140Abs1 => some .p140Abs1 | .p144Abs1 => some .p144Abs1
  | .p155Abs1 => some .p155Abs1 | .p157Abs2 => some .p157Abs2 | .p159Abs3 => some .p159Abs3 | .p221Abs2 => some .p221Abs2
  | .p228 => some .p228 | .p250 => some .p250 | .p252 => some .p252 | .p260 => some .p260 | .p271 => some .p271
  | .p427 => some .p427 | .p434dAbs1 => some .p434dAbs1 | .p434dAbs2 => some .p434dAbs2
  | .p439Abs1 => some .p439Abs1 | .p439Abs2 => some .p439Abs2
  | .p305 | .p310 | .p329 | .p340 => none

/-- § 345 Abs 1 Z 4 (Brücke zu § 281 Abs 1 Z 3, `Nichtigkeitsgruende.z3Nichtigkeit`): Nichtig ist die Verletzung einer Bestimmung, deren Einhaltung das Gesetz bei sonstiger Nichtigkeit anordnet; die Klammerliste ist abschließend. Ein Verstoß gegen eine nicht genannte Vorschrift (`none`) ist `ausgeschlossen`, ohne Rücksicht auf die Wertung (`z4_nicht_genannte_vorschrift_ausgeschlossen`). Bei den achtzehn gemeinsamen Vorschriften gilt die Rechnung der Z 3 des § 281 (verletzt: `besteht`, nicht verletzt: `nichtGeregelt`, offen: `offen`); bei den vier nur in § 345 genannten (§§ 305, 310, 329, 340) bestimmt der Wortlaut „bei sonstiger Nichtigkeit“ in denselben Ausgängen (hinreichende Bedingung des Verstoßes).
    * @key p345/abs1/z4 -/
def z4Nichtigkeit345 (v : Option Z4Vorschrift345) (verletzt : Wertung) : Ausgang :=
  match v with
  | none => .ausgeschlossen
  | some w =>
    match w.alsZ3Vorschrift with
    | some z => AustrianLawLean.StPO.Nichtigkeitsgruende.z3Nichtigkeit (some z) verletzt
    | none => vonWertungHinreichend verletzt

/-- Für eine in der Klammerliste der Z 4 nicht genannte Vorschrift ist die Nichtigkeit für jede Wertung `ausgeschlossen`; das ist dieselbe Rechnung wie die der Z 3 des § 281 für eine nicht genannte Vorschrift (Brücke, nicht nur ein Beispiel). -/
theorem z4_nicht_genannte_vorschrift_ausgeschlossen (w : Wertung) :
    z4Nichtigkeit345 none w = .ausgeschlossen ∧
    z4Nichtigkeit345 none w = AustrianLawLean.StPO.Nichtigkeitsgruende.z3Nichtigkeit none w := by
  cases w <;> decide

/-- § 345 Abs 1 Z 6: Der Grund liegt vor, wenn eine der in den §§ 312 bis 317 enthaltenen Vorschriften über die Fragestellung verletzt worden ist (hinreichende Bedingung: `ja` ist `besteht`, `nein` sagt nichts, `offen` bleibt `offen`). Die Folgen für den Staatsanwalt, der Antrag und Vorbehalt versäumt hat, stehen in Abs 4.
    * @key p345/abs1/z6 -/
def z6Nichtigkeit345 (verletzungDerParagraphen312Bis317 : Wertung) : Ausgang :=
  vonWertungHinreichend verletzungDerParagraphen312Bis317

/-- § 345 Abs 1 Z 7 mit RS0101251 (Brücke zu § 267, `Schuldspruch.schuldspruchWegenTatMoeglich`): Der Grund liegt vor, wenn an die Geschworenen eine Frage mit Verletzung des § 267 gestellt und diese Frage bejaht worden ist. Die Frage verletzt § 267, wenn sie sich auf eine andere als die angeklagte (und nicht während der Hauptverhandlung ausgedehnte) Tat bezieht; das rechnet `schuldspruchWegenTatMoeglich` (ausgeschlossen: Verstoß). Wurde die Frage nicht bejaht, sagt Z 7 nichts (`nichtGeregelt`); verstößt sie gegen § 267 (`ausgeschlossen`), liegt der Grund vor (`besteht`); bei offener Beurteilung bleibt es `offen`.
    * @key p345/abs1/z7 -/
def z7Nichtigkeit345 (frageBejaht : Bool) (dieselbeTatWieDieAnklage : Wertung) (anklageAusgedehnt : Bool) : Ausgang :=
  if !frageBejaht then .nichtGeregelt
  else
    match AustrianLawLean.StPO.Schuldspruch.schuldspruchWegenTatMoeglich dieselbeTatWieDieAnklage anklageAusgedehnt with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- § 345 Abs 1 Z 8 mit RS0100949 und RS0100954 (Brücke zu § 323, `RechtsbelehrungGeschworene.anfechtbarNachZ8`): Der Grund liegt vor, wenn der Vorsitzende den Geschworenen eine unrichtige Rechtsbelehrung erteilt hat (§§ 321, 323, 327). Nicht jeder Mangel der Belehrung begründet Nichtigkeit, sondern „nur“ eine erhebliche sachliche Unrichtigkeit oder eine hinsichtlich wesentlicher Rechtsbegriffe unvollständige, undeutliche oder widerspruchsvolle Belehrung (notwendige Bedingung der Erheblichkeit). Ist der Teil der Belehrung nicht anfechtbar (`anfechtbarNachZ8` gibt `ausgeschlossen`), ist der Grund `ausgeschlossen`; fehlt die Erheblichkeit, ebenso; sagt `anfechtbarNachZ8` nichts (Lesart des Rechtssatzes zur früheren Fassung), sagt auch die Rechnung nichts (`nichtGeregelt`); sind die Bedingungen erfüllt, `besteht` der Grund, wenn die Belehrung unrichtig ist (hinreichend), sonst `nichtGeregelt`.
    * @key p345/abs1/z8 -/
def z8Nichtigkeit345 (t : Belehrungsteil) (abweichungOrdnungsgemaessProtokolliert : Bool) (fruehereFassungRs100711Massgeblich : Wertung)
    (unrichtigeBelehrung erheblicherMangel : Wertung) : Ausgang :=
  let anfechtbar := AustrianLawLean.StPO.RechtsbelehrungGeschworene.anfechtbarNachZ8 t abweichungOrdnungsgemaessProtokolliert fruehereFassungRs100711Massgeblich
  AustrianLawLean.StPO.Nichtigkeitsgruende.geltendmachungMoeglich
    (AustrianLawLean.StPO.Nichtigkeitsgruende.sperrenVerbinden
      (match anfechtbar with
        | .ausgeschlossen => .ausgeschlossen
        | .offen => .offen
        | _ => .nichtGeregelt)
      (vonWertungNotwendig erheblicherMangel))
    (if anfechtbar = .nichtGeregelt then .nichtGeregelt else vonWertungHinreichend unrichtigeBelehrung)

/-- Rechtsprechung (RS0101068, RS0100949) zu § 345: Enthält die Rechtsbelehrung Ausführungen über einen Gegenstand, der nicht zum erforderlichen Inhalt der Rechtsbelehrung gehört, so ist dieser Teil der Anfechtung nach Z 8 entzogen; die Erörterung überflüssiger Rechtsfragen begründet in der Regel keine Nichtigkeit, selbst wenn sie unrichtig ist. Gehört der Teil nicht zum erforderlichen Inhalt, ist die Anfechtung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def ueberfluessigerTeilDerBelehrung (gehoertZumErforderlichenInhalt : Bool) : Ausgang :=
  if gehoertZumErforderlichenInhalt then .nichtGeregelt else .ausgeschlossen

/-- § 345 Abs 1 Z 9 mit RS0101195 und RS0100945: Die Antwort der Geschworenen auf die gestellten Fragen ist undeutlich, unvollständig oder in sich widersprechend (jeder der drei Fälle für sich hinreichend, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`); ein Mangel des Wahrspruchs liegt aber „nur dann“ vor, wenn der Wahrspruch dadurch überhaupt kein verlässliches Bild von der Meinung der Geschworenen abgibt und als Basis für ein Urteil unbrauchbar ist (notwendige Bedingung, RS0101195). Der Grund kann nur aus dem Wahrspruch selbst abgeleitet werden (RS0100945); die Niederschrift nach § 331 Abs 3 gehört nicht zum Wahrspruch (steht beim § 331).
    * @key p345/abs1/z9 -/
def z9Nichtigkeit345 (undeutlich unvollstaendig widersprechend verlaesslichesBildFehlt : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Nichtigkeitsgruende.geltendmachungMoeglich (vonWertungNotwendig verlaesslichesBildFehlt)
    (vonWertungHinreichend (Wertung.oder (Wertung.oder undeutlich unvollstaendig) widersprechend))

/-- § 345 Abs 1 Z 10, erster Teil (Brücke zu § 332 Abs 4): Der Schwurgerichtshof hat den Geschworenen die Verbesserung des Wahrspruchs gegen den Widerspruch des Beschwerdeführers mit Unrecht aufgetragen oder, obgleich ein oder mehrere Geschworene ein bei der Abstimmung unterlaufenes Missverständnis behauptet haben, mit Unrecht nicht aufgetragen. Die beiden Fälle sind für sich hinreichend (`besteht`, sonst `nichtGeregelt`, offen bleibt `offen`). Das Modul zu § 332 rechnet die Voraussetzungen der beiden Fälle (Widerspruch, behauptetes Missverständnis).
    * @key p345/abs1/z10 -/
def z10Grund345 (verbesserungMitUnrechtAufgetragenGegenWiderspruch verbesserungMitUnrechtNichtAufgetragenTrotzMissverstaendnis : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder verbesserungMitUnrechtAufgetragenGegenWiderspruch verbesserungMitUnrechtNichtAufgetragenTrotzMissverstaendnis)


/-- Rechtsprechung (RS0100558) zu § 345: Verantwortet sich ein Angeklagter mit Volltrunkenheit, ist eine dem Dreifragenschema entsprechende Fragestellung (Zusatzfrage in Richtung des § 11 StGB und Eventualfrage nach § 287 StGB) geboten: Bei dieser Verantwortung `besteht` das Gebot; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def dreifragenschemaGeboten (verantwortetSichMitVolltrunkenheit : Bool) : Ausgang :=
  if verantwortetSichMitVolltrunkenheit then .besteht else .nichtGeregelt

/-! ## § 345 Abs 3 und 4: Richtung und Voraussetzungen -/

/-- § 345 Abs 3 (Brücke zu § 281 Abs 3 Satz 1, `Nichtigkeitsgruende.z234ZumVorteil`): Die Gründe der Z 3 bis 6 und 10 können zum Vorteil des Angeklagten nicht geltend gemacht werden, wenn unzweifelhaft erkennbar ist, dass die Formverletzung auf die Entscheidung keinen dem Angeklagten nachteiligen Einfluss üben konnte (hinreichende Bedingung des Verbots: `ja` ist `ausgeschlossen`, `nein` sagt nichts, `offen` bleibt `offen`). Für Z 3, Z 4 und Z 5 (die Entsprechungen der Z 2, 3 und 4 des § 281) ist das die Rechnung des § 281 Abs 3 Satz 1; für Z 6 und Z 10 gilt dieselbe hinreichende Bedingung nach dem Wortlaut des Abs 3. Andere Gründe, auch die Z 8 (RS0100954: absoluter Grund, Abs 3 und 4 gelten nicht), sind nicht betroffen (`nichtGeregelt`).
    * @key p345/abs3 -/
def zumVorteilGesperrt345 (g : Nichtigkeitsgrund345) (unzweifelhaftKeinNachteiligerEinfluss : Wertung) : Ausgang :=
  match g with
  | .z3 | .z4 | .z5 =>
    match entsprechungParagraph281 g with
    | some e => AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumVorteil e .zumVorteil unzweifelhaftKeinNachteiligerEinfluss
    | none => .nichtGeregelt
  | .z6 | .z10 => vonWertungVerbot unzweifelhaftKeinNachteiligerEinfluss
  | _ => .nichtGeregelt

/-- Der in § 282 Abs 2 geregelte Fall des Privatbeteiligten für einen Grund des § 345 (Abs 4 Satz 2: § 282 Abs 2 gilt sinngemäß): Er besteht bei den Gründen mit Entsprechung im Katalog des § 281, nach der Rechnung `RechtsmittelBerechtigte.istFallDes282Abs2` (Privatbeteiligter, Freispruch, Grund Z 4 des § 281, im Katalog des § 345 also Z 5); bei den Gründen ohne Entsprechung liegt er nicht vor. -/
def fallDes282Abs2Nach345 (b : Rechtsmittelwerber) (u : Urteilsart) (g : Nichtigkeitsgrund345) : Bool :=
  match entsprechungParagraph281 g with
  | some e => AustrianLawLean.StPO.RechtsmittelBerechtigte.istFallDes282Abs2 b u e
  | none => false

/-- § 345 Abs 4 Satz 1 und 2 (Brücke zu § 281 Abs 2 und Abs 3 Satz 2, `Nichtigkeitsgruende.abs2Sperre` und `z234ZumNachteil`): Zum Nachteil des Angeklagten können die Gründe der Z 2, 7 und 10a niemals geltend gemacht werden (`ausgeschlossen`; für Z 2 und Z 10a ist das die Sperre des § 281 Abs 2 für Z 1a und 5a), die der Z 3 bis 6 und 10 aber „nur“ dann, wenn erkennbar ist, dass die Formverletzung einen die Anklage beeinträchtigenden Einfluss auf die Entscheidung üben konnte, wenn sich außerdem der Ankläger widersetzt, die Entscheidung des Schwurgerichtshofes begehrt und sich sofort nach der Verweigerung oder Verkündung dieser Entscheidung die Nichtigkeitsbeschwerde vorbehalten hat: vier notwendige Bedingungen (eine verneinte macht die Geltendmachung `ausgeschlossen`, alle erfüllt `nichtGeregelt`, sonst `offen`). Für Z 3, 4 und 5 ist das die Rechnung des § 281 Abs 3 Satz 2; für Z 6 und 10 gilt derselbe Wortlaut. Abs 4 Satz 2 (§ 282 Abs 2 gilt sinngemäß): im Fall des Privatbeteiligten sagt Satz 1 nichts (`nichtGeregelt`). Alle anderen Gründe sind nicht betroffen (`nichtGeregelt`).
    * @key p345/abs4/satz1
    * @key p345/abs4/satz2 -/
def zumNachteilGesperrt345 (g : Nichtigkeitsgrund345) (fallDes282Abs2 : Bool)
    (einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort : Wertung) : Ausgang :=
  match g with
  | .z2 | .z10a =>
    match entsprechungParagraph281 g with
    | some e => AustrianLawLean.StPO.Nichtigkeitsgruende.abs2Sperre e .zumNachteil
    | none => .nichtGeregelt
  | .z7 => .ausgeschlossen
  | .z3 | .z4 | .z5 =>
    match entsprechungParagraph281 g with
    | some e => AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil e .zumNachteil fallDes282Abs2 einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort
    | none => .nichtGeregelt
  | .z6 | .z10 =>
    if fallDes282Abs2 then .nichtGeregelt
    else vonWertungNotwendig (Wertung.und (Wertung.und einflussErkennbar widersetzt) (Wertung.und entscheidungBegehrt vorbehaltSofort))
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0117318, RS0100109) zu § 345: Ein Vorbehalt der Nichtigkeitsbeschwerde durch den Staatsanwalt vor der Verweigerung oder Verkündung der Entscheidung des Gerichts über den Antrag ist wirkungslos, weil er nicht fundiert erklärt werden kann, solange der Beschwerdeführer die maßgeblichen Gründe nicht kennt. Ein vor der Entscheidung erklärter Vorbehalt gilt als nicht erfolgt (`nein`); ein nachher erklärter hängt davon ab, ob er sofort erfolgt (Eingabe).
    * Rechtsprechung zu § 345. -/
def vorbehaltWirksam (nachVerweigerungOderVerkuendungErklaert : Bool) (sofortErklaert : Wertung) : Wertung :=
  if nachVerweigerungOderVerkuendungErklaert then sofortErklaert else .nein

/-- Rechtsprechung (RS0100974, RS0101445, RS0100417) zu § 345: Bei Unterlassung des Vorbehalts nach Abs 4 ist dem öffentlichen Ankläger die Anfechtung des Urteils nach Z 9 versagt, soweit er zur Begründung auf Mängel der Fragestellung zurückgreift (RS0100974), ebenso kann er die Fragestellung nicht indirekt, unter Umgehung des Nichtigkeitsausschlusses des Abs 4, mit der Z 9 anfechten (RS0100417); hat er sich einer Eventualfrage nicht widersetzt, kann auch eine im Ergebnis fehlerhafte Subsumtion (Z 12) „in der Regel“ nicht mehr geändert werden (RS0101445). Für die Z 9 tragen RS0100974 und RS0100417 das Verbot ohne Einschränkung: Greift der Staatsanwalt auf Mängel der Fragestellung zurück und fehlt der Vorbehalt, ist die Anfechtung `ausgeschlossen`. Für die Z 12 sagt RS0101445 „in der Regel“; ob der Fall ein Fall der Regel ist (und nicht eine Ausnahme), ist die Wertung ‚Fall der Regel‘ (Eingabe): `ja` ist `ausgeschlossen`, `nein` und fehlende Voraussetzungen `nichtGeregelt`, `offen` bleibt `offen`. Für alle anderen Gründe sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def anfechtungDurchStaatsanwaltMitFragenmangel (g : Nichtigkeitsgrund345) (stuetztSichAufMangelDerFragestellung vorbehaltErklaert : Bool)
    (fallDerRegelRs0101445 : Wertung) : Ausgang :=
  match g with
  | .z9 => if stuetztSichAufMangelDerFragestellung && !vorbehaltErklaert then .ausgeschlossen else .nichtGeregelt
  | .z12 => if stuetztSichAufMangelDerFragestellung && !vorbehaltErklaert then vonWertungVerbot fallDerRegelRs0101445 else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0119826) zu § 345 Abs 3: Das Unterbleiben einer Zusatzfrage zu einer der Eventualfragen zur Hauptfrage kann zum Vorteil des Angeklagten nicht geltend gemacht werden (Abs 3), wenn die Beantwortung der Eventualfragen infolge Bejahung der Hauptfrage unterblieben ist: In diesem Fall ist die Rüge `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def unterlasseneZusatzfrageZumVorteil (eventualfrageUnbeantwortetWegenBejahungDerHauptfrage : Bool) : Ausgang :=
  if eventualfrageUnbeantwortetWegenBejahungDerHauptfrage then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0114837) zu § 345 Abs 3: Dem Angeklagten erwächst kein Nichtigkeit bewirkender Nachteil, wenn er nach Beendigung der in seiner Abwesenheit durchgeführten Zeugenvernehmung nicht wieder vorgeführt wird, um ihm noch am selben Verhandlungstag das Ergebnis mitzuteilen; es genügt, wenn er in der fortgesetzten Hauptverhandlung, spätestens vor Schluss des Beweisverfahrens, davon in Kenntnis gesetzt wird. Sind beide Voraussetzungen erfüllt, ist ein Nachteil `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 345. -/
def nachteilDurchUnterbliebeneMitteilung (nachDerVernehmungNichtWiederVorgefuehrt spaetestensVorSchlussDesBeweisverfahrensInKenntnisGesetzt : Bool) : Ausgang :=
  if nachDerVernehmungNichtWiederVorgefuehrt && spaetestensVorSchlussDesBeweisverfahrensInKenntnisGesetzt then .ausgeschlossen else .nichtGeregelt

/-! ## § 346 und § 348 -/

/-- § 346 (Brücke zu § 283, `RechtsmittelBerechtigte.berufungsausspruch` und `berufungWegenStrafe`): Der Ausspruch über die Strafe kann in den im § 283 angeführten Fällen mit Berufung angefochten werden. Das Ergebnis folgt aus den beiden Rechnungen des § 283: Besteht die Berufung gegen den Strafausspruch bei dieser Urteilsart (nicht gegen einen Freispruch) und ist der Berufungswerber berechtigt (nicht der Privatbeteiligte), `besteht` sie; ist eine der beiden Rechnungen `ausgeschlossen`, ist die Berufung `ausgeschlossen`; sonst sagt § 346 nichts (`nichtGeregelt`).
    * @key p346/t1 -/
def berufungGegenStrafausspruch (b : Rechtsmittelwerber) (u : Urteilsart) : Ausgang :=
  match AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungsausspruch .strafe u, AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungWegenStrafe b with
  | .besteht, .besteht => .besteht
  | .ausgeschlossen, _ | _, .ausgeschlossen => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0099883) zu § 346, erster Teil: Das Unterbleiben einer Frage nach einem weiteren strafsatzändernden Erschwerungsumstand kann vom Angeklagten mangels Nachteil nicht angefochten werden: Für den Angeklagten ist die Anfechtung `ausgeschlossen`; für andere Rechtsmittelwerber sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 346. -/
def unterbliebeneErschwerungsfrageAnfechtbar (b : Rechtsmittelwerber) : Ausgang :=
  if b = .angeklagter then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0099883) zu § 346, zweiter Teil: Dass das Geschworenengericht bei der Strafbemessung dieselbe Tatfolge dennoch als erschwerend gewertet hat, kann als Strafbemessungstatsache ausschließlich mit Berufung bekämpft werden: Die Nichtigkeitsbeschwerde ist `ausgeschlossen`, die Berufung `besteht`, ein anderes Rechtsmittel sagt der Rechtssatz nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 346. -/
def erschwerendeWertungBekaempfbar (f : Rechtsmittelform) : Ausgang :=
  match f with
  | .nichtigkeitsbeschwerde => .ausgeschlossen
  | .berufung => .besteht
  | .anderes => .nichtGeregelt

/-- § 348 Satz 1 (Brücke zu § 286 Abs 4 Satz 1, `GerichtstagOgh.verteidigerBeigeben`): Für den Gerichtstag beim Obersten Gerichtshof ist dem Angeklagten, wenn er keinen Verteidiger hat, ohne Rücksicht auf Art und Höhe der angedrohten Strafe ein Rechtsanwalt als Verteidiger beizugeben (§ 286 Abs 4). Die Pflicht `besteht`, wenn er keinen hat, sonst sagt der Satz nichts (`nichtGeregelt`); anders als nach § 286 Abs 4 Satz 2 hängt sie nicht von den Voraussetzungen des § 61 Abs 2 ab (die Strafdrohung ist keine Eingabe).
    * @key p348/t1/satz1 -/
def verteidigerFuerGerichtstag (hatVerteidiger : Bool) : Ausgang :=
  AustrianLawLean.StPO.GerichtstagOgh.verteidigerBeigeben hatVerteidiger false

/-! ## Beispiele und Brücken -/

open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)

/-- Beispiele zum Katalog und zu § 344: die Stellung der Gründe (Z 10a und Z 12a eingeschoben, die Fälle der Z 11 teilen eine Stelle), die Bereichsangabe ‚Z 1 bis 13‘ mit der Lesart für eingeschobene Gründe, die Aufzählung des § 285d (‚Z 1 bis 5, 10a und 13‘), die Entsprechungen zum Katalog des § 281, der Katalog als Voraussetzung und die Rechtsmittel gegen Urteile der Geschworenengerichte; Z 11 lit b nur bei prozessualen Hindernissen. -/
theorem katalog_344_beispiele :
    [Nichtigkeitsgrund345.z1, .z2, .z3, .z4, .z5, .z6, .z7, .z8, .z9, .z10, .z10a, .z11a, .z11b, .z12, .z12a, .z13].map Nichtigkeitsgrund345.reihenfolge =
      [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 12, 13, 14, 15] ∧
    Nichtigkeitsgrund345.z10a.eingeschoben = true ∧ Nichtigkeitsgrund345.z12a.eingeschoben = true ∧ Nichtigkeitsgrund345.z10.eingeschoben = false ∧
    imParagraph285a .z1 .ja = .ja ∧ imParagraph285a .z13 .nein = .ja ∧ imParagraph285a .z11b .nein = .ja ∧ imParagraph285a .z6 .nein = .ja ∧
    imParagraph285a .z10a .ja = .ja ∧ imParagraph285a .z10a .nein = .nein ∧ imParagraph285a .z10a .offen = .offen ∧
    imParagraph285a .z12a .ja = .ja ∧ imParagraph285a .z12a .nein = .nein ∧
    Nichtigkeitsgrund345.z10a.imBereichLesart .z1 .z5 .ja = .nein ∧ Nichtigkeitsgrund345.z5.imBereichLesart .z1 .z5 .nein = .ja ∧
    Nichtigkeitsgrund345.z6.imBereichLesart .z1 .z5 .ja = .nein ∧ Nichtigkeitsgrund345.z2.imBereichLesart .z2 .z4 .nein = .ja ∧
    Nichtigkeitsgrund345.z10a.imBereichLesart .z10a .z12 .nein = .ja ∧ Nichtigkeitsgrund345.z12a.imBereichLesart .z12 .z13 .nein = .nein ∧
    imParagraph285d .z1 = true ∧ imParagraph285d .z5 = true ∧ imParagraph285d .z6 = false ∧ imParagraph285d .z10a = true ∧
    imParagraph285d .z10 = false ∧ imParagraph285d .z12a = false ∧ imParagraph285d .z13 = true ∧ imParagraph285d .z11a = false ∧
    entsprechungParagraph281 .z2 = some .z1a ∧ entsprechungParagraph281 .z10a = some .z5a ∧ entsprechungParagraph281 .z13 = some .z11 ∧
    entsprechungParagraph281 .z11b = some .z9b ∧ entsprechungParagraph281 .z6 = none ∧ entsprechungParagraph281 .z8 = none ∧
    entsprechungParagraph281 .z9 = none ∧ entsprechungParagraph281 .z10 = none ∧
    grundImKatalog345 none false = .ausgeschlossen ∧ grundImKatalog345 none true = .nichtGeregelt ∧
    grundImKatalog345 (some .z6) false = .nichtGeregelt ∧ grundImKatalog345 (some .z13) false = .nichtGeregelt ∧
    rechtsmittelGegenGeschworenenurteil .nichtigkeitsbeschwerde = .besteht ∧ rechtsmittelGegenGeschworenenurteil .berufung = .besteht ∧
    rechtsmittelGegenGeschworenenurteil .anderes = .ausgeschlossen ∧
    zumVorteilImGeschworenenverfahren .staatsanwaltschaft .ja = .ausgeschlossen ∧ zumVorteilImGeschworenenverfahren .staatsanwaltschaft .nein = .besteht ∧
    zumVorteilImGeschworenenverfahren .staatsanwaltschaft .offen = .offen ∧ zumVorteilImGeschworenenverfahren .angeklagter .ja = .besteht ∧
    zumVorteilImGeschworenenverfahren .privatanklaeger .ja = .nichtGeregelt ∧
    z11bErfasstHindernis true = .nichtGeregelt ∧ z11bErfasstHindernis false = .ausgeschlossen ∧
    gerichtstagAnzuordnen true true = .besteht ∧ gerichtstagAnzuordnen true false = .nichtGeregelt ∧
    gerichtstagAnzuordnen false true = .nichtGeregelt ∧
    z11aMitVerfassungswidrigkeitDerTatbestandsnorm true = .ausgeschlossen ∧ z11aMitVerfassungswidrigkeitDerTatbestandsnorm false = .nichtGeregelt := by
  decide

/-- Der Unterschied des Katalogs: In ‚Z 1 bis 5‘ des § 345 liegt Z 2 (Hauptverhandlung ohne Verteidiger) sicher, im ‚Z 1 bis 4‘ des § 281 gehört die eingeschobene Z 1a, die ihr entspricht, nur nach der Lesart dazu. -/
theorem eingeschoben_im_katalog_281_gegen_345 :
    Nichtigkeitsgrund345.z2.imBereichLesart .z1 .z5 .nein = .ja ∧
    AustrianLawLean.StPO.Nichtigkeitsgruende.Nichtigkeitsgrund.imBereichLesart .z1a .z1 .z4 .nein = .nein ∧
    (entsprechungParagraph281 .z2).map (fun e => AustrianLawLean.StPO.Nichtigkeitsgruende.Nichtigkeitsgrund.imBereichLesart e .z1 .z4 .ja) = some .ja := by
  decide

/-- Beispiele zu Z 1 und Abs 2: die drei Fälle und die Jugendstrafsache (keine Geschworenen für Jugendstrafsachen, nur eine oder zwei im Lehrberufe tätige Personen); die Sperre des Abs 2 bei Kenntnis des Angeklagten oder des Verteidigers ohne rechtzeitige Rüge, ohne Kenntnis, bei rechtzeitiger Rüge und bei fehlender Behebungsmöglichkeit (RS0101626); im Ganzen sperrt die Kenntnis den vorliegenden Grund. -/
theorem z1_345_beispiele :
    z1GrundLiegtVor345 .nein .nein .nein true false 3 = .besteht ∧ z1GrundLiegtVor345 .nein .nein .nein true true 1 = .besteht ∧
    z1GrundLiegtVor345 .nein .nein .nein true true 2 = .nichtGeregelt ∧ z1GrundLiegtVor345 .nein .nein .nein false false 0 = .nichtGeregelt ∧
    z1GrundLiegtVor345 .ja .nein .nein false true 5 = .besteht ∧ z1GrundLiegtVor345 .nein .ja .nein false true 5 = .besteht ∧
    z1GrundLiegtVor345 .nein .nein .ja false true 5 = .besteht ∧ z1GrundLiegtVor345 .offen .nein .nein false true 5 = .offen ∧
    z1Abs2Sperre .ja .nein .nein .ja = .ausgeschlossen ∧ z1Abs2Sperre .nein .ja .nein .ja = .ausgeschlossen ∧
    z1Abs2Sperre .nein .nein .nein .ja = .nichtGeregelt ∧ z1Abs2Sperre .ja .ja .ja .ja = .nichtGeregelt ∧
    z1Abs2Sperre .ja .nein .nein .nein = .nichtGeregelt ∧ z1Abs2Sperre .ja .nein .nein .offen = .offen ∧
    z1Abs2Sperre .nein .nein .nein .offen = .nichtGeregelt ∧ z1Abs2Sperre .offen .nein .nein .ja = .offen ∧
    geltendmachungMoeglich (z1Abs2Sperre .ja .nein .nein .ja) (z1GrundLiegtVor345 .ja .nein .nein false true 5) = .ausgeschlossen ∧
    geltendmachungMoeglich (z1Abs2Sperre .nein .nein .nein .ja) (z1GrundLiegtVor345 .ja .nein .nein false true 5) = .besteht ∧
    z2Nichtigkeit345 .ja true = .besteht ∧ z2Nichtigkeit345 .ja false = .ausgeschlossen ∧
    z2Nichtigkeit345 .nein true = .nichtGeregelt ∧ z2Nichtigkeit345 .offen true = .offen := by
  decide

/-- Alle Bestimmungen der Klammerliste der Z 4. -/
def alleZ4Vorschriften : List Z4Vorschrift345 :=
  [.p115jAbs1, .p126Abs4, .p140Abs1, .p144Abs1, .p155Abs1, .p157Abs2, .p159Abs3, .p221Abs2, .p228, .p250, .p252, .p260, .p271,
    .p305, .p310, .p329, .p340, .p427, .p434dAbs1, .p434dAbs2, .p439Abs1, .p439Abs2]

/-- Beispiele zu Z 4, Z 6, Z 7, Z 8, Z 9 und Z 10 und die Brücke der Klammerlisten: Die Klammerliste ist abschließend; die vier nur im § 345 genannten Vorschriften (§§ 305, 310, 329, 340) bewirken bei Verletzung Nichtigkeit; für alle achtzehn gemeinsamen Vorschriften stimmt die Rechnung der Z 4 mit der der Z 3 des § 281 überein, die Liste des § 345 hat vier Vorschriften mehr und es fehlt § 240a; Z 7 nur bei bejahter Frage und Verstoß gegen § 267; Z 8 mit Erheblichkeit; Z 9 nur bei fehlendem verlässlichem Bild. -/
theorem z4_bis_z10_345_beispiele :
    alleZ4Vorschriften.length = 22 ∧ (alleZ4Vorschriften.filter fun v => v.alsZ3Vorschrift.isSome).length = 18 ∧
    (alleZ4Vorschriften.filter fun v => v.alsZ3Vorschrift.isSome).all (fun v =>
      [Wertung.ja, .nein, .offen].all fun w =>
        z4Nichtigkeit345 (some v) w == AustrianLawLean.StPO.Nichtigkeitsgruende.z3Nichtigkeit v.alsZ3Vorschrift w) = true ∧
    z4Nichtigkeit345 none .ja = .ausgeschlossen ∧ z4Nichtigkeit345 (some .p329) .ja = .besteht ∧ z4Nichtigkeit345 (some .p329) .nein = .nichtGeregelt ∧
    z4Nichtigkeit345 (some .p340) .offen = .offen ∧ z4Nichtigkeit345 (some .p305) .ja = .besteht ∧ z4Nichtigkeit345 (some .p310) .ja = .besteht ∧
    z4Nichtigkeit345 (some .p271) .ja = .besteht ∧ z4Nichtigkeit345 (some .p228) .nein = .nichtGeregelt ∧
    z6Nichtigkeit345 .ja = .besteht ∧ z6Nichtigkeit345 .nein = .nichtGeregelt ∧ z6Nichtigkeit345 .offen = .offen ∧
    z7Nichtigkeit345 false .nein false = .nichtGeregelt ∧ z7Nichtigkeit345 true .nein false = .besteht ∧
    z7Nichtigkeit345 true .nein true = .nichtGeregelt ∧ z7Nichtigkeit345 true .ja false = .nichtGeregelt ∧
    z7Nichtigkeit345 true .offen false = .offen ∧
    z8Nichtigkeit345 .schriftlicheRechtsbelehrung false .nein .ja .ja = .besteht ∧ z8Nichtigkeit345 .schriftlicheRechtsbelehrung false .nein .ja .nein = .ausgeschlossen ∧
    z8Nichtigkeit345 .schriftlicheRechtsbelehrung false .nein .nein .ja = .nichtGeregelt ∧ z8Nichtigkeit345 .besprechung false .nein .ja .ja = .ausgeschlossen ∧
    z8Nichtigkeit345 .muendlicheRechtsbelehrung true .ja .ja .ja = .besteht ∧ z8Nichtigkeit345 .muendlicheRechtsbelehrung false .ja .ja .ja = .nichtGeregelt ∧
    z8Nichtigkeit345 .muendlicheRechtsbelehrung false .offen .ja .ja = .offen ∧
    ueberfluessigerTeilDerBelehrung false = .ausgeschlossen ∧ ueberfluessigerTeilDerBelehrung true = .nichtGeregelt ∧
    z9Nichtigkeit345 .ja .nein .nein .ja = .besteht ∧ z9Nichtigkeit345 .nein .ja .nein .ja = .besteht ∧ z9Nichtigkeit345 .nein .nein .ja .ja = .besteht ∧
    z9Nichtigkeit345 .ja .nein .nein .nein = .ausgeschlossen ∧ z9Nichtigkeit345 .nein .nein .nein .ja = .nichtGeregelt ∧
    z9Nichtigkeit345 .offen .nein .nein .ja = .offen ∧
    z10Grund345 .ja .nein = .besteht ∧ z10Grund345 .nein .ja = .besteht ∧ z10Grund345 .nein .nein = .nichtGeregelt ∧ z10Grund345 .nein .offen = .offen ∧
    dreifragenschemaGeboten true = .besteht ∧ dreifragenschemaGeboten false = .nichtGeregelt := by
  decide

/-- Die Zuordnung der Gründe des § 345 zu denen des § 281 (Z 1 zu Z 1, Z 2 zu Z 1a, Z 3 zu Z 2, Z 4 zu Z 3, Z 5 zu Z 4, Z 7 zu Z 8, Z 10a zu Z 5a, Z 11 lit a zu Z 9 lit a, lit b zu Z 9 lit b, Z 12 zu Z 10, Z 12a zu Z 10a, Z 13 zu Z 11; Z 6, 8, 9, 10 ohne Entsprechung) und die der Klammerliste der Z 4 (22 verschiedene Vorschriften, auf 18 verschiedene Vorschriften der Z 3 des § 281 abgebildet, die vier nur im § 345 genannten ohne Entsprechung, § 240a nicht abgebildet). -/
theorem entsprechungen_und_klammerliste_beispiele :
    entsprechungParagraph281 .z1 = some .z1 ∧ entsprechungParagraph281 .z2 = some .z1a ∧ entsprechungParagraph281 .z3 = some .z2 ∧
    entsprechungParagraph281 .z4 = some .z3 ∧ entsprechungParagraph281 .z5 = some .z4 ∧ entsprechungParagraph281 .z7 = some .z8 ∧
    entsprechungParagraph281 .z10a = some .z5a ∧ entsprechungParagraph281 .z11a = some .z9a ∧ entsprechungParagraph281 .z11b = some .z9b ∧
    entsprechungParagraph281 .z12 = some .z10 ∧ entsprechungParagraph281 .z12a = some .z10a ∧ entsprechungParagraph281 .z13 = some .z11 ∧
    entsprechungParagraph281 .z6 = none ∧ entsprechungParagraph281 .z8 = none ∧ entsprechungParagraph281 .z9 = none ∧
    entsprechungParagraph281 .z10 = none ∧
    alleZ4Vorschriften.Nodup ∧ (alleZ4Vorschriften.filterMap Z4Vorschrift345.alsZ3Vorschrift).Nodup ∧
    AustrianLawLean.StPO.Nichtigkeitsgruende.Z3Vorschrift.p240a ∉ alleZ4Vorschriften.filterMap Z4Vorschrift345.alsZ3Vorschrift ∧
    [Z4Vorschrift345.p305, .p310, .p329, .p340].all (fun v => v.alsZ3Vorschrift.isNone) = true := by
  decide

/-- Brücke zu § 281 Abs 3: Für die Gründe Z 6 und Z 10, die keinen Entsprechungsgrund haben, ist die Rechnung der Abs 3 und 4 eigens geschrieben; sie stimmt für alle Eingaben mit der Rechnung des § 281 Abs 3 überein, die für Z 3 bis 5 aufgerufen wird (Z 4 des § 281 als Stellvertreter). -/
theorem z6_z10_wie_281_abs3 (f : Bool) (a b c d : Wertung) :
    zumVorteilGesperrt345 .z6 a = AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumVorteil .z4 .zumVorteil a ∧
    zumVorteilGesperrt345 .z10 a = AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumVorteil .z4 .zumVorteil a ∧
    zumNachteilGesperrt345 .z6 f a b c d = AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil .z4 .zumNachteil f a b c d ∧
    zumNachteilGesperrt345 .z10 f a b c d = AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil .z4 .zumNachteil f a b c d := by
  cases f <;> cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Brücke zu § 281 Abs 2: Ein Grund, dessen Entsprechungsgrund nach § 281 Abs 2 nicht zum Nachteil des Angeklagten geltend gemacht werden kann (Z 1a, 5a), kann auch nach § 345 Abs 4 nicht zum Nachteil geltend gemacht werden; das gilt für Z 2 und Z 10a. Z 7 (ohne Entsprechung zu Abs 2) ist zusätzlich ausgeschlossen. -/
theorem niemals_zum_nachteil_aus_281 (g : Nichtigkeitsgrund345)
    (h : (match entsprechungParagraph281 g with
      | some e => AustrianLawLean.StPO.Nichtigkeitsgruende.abs2Sperre e .zumNachteil
      | none => Ausgang.nichtGeregelt) = .ausgeschlossen) (f : Bool) (a b c d : Wertung) :
    zumNachteilGesperrt345 g f a b c d = .ausgeschlossen := by
  revert h
  cases g <;> simp [entsprechungParagraph281, AustrianLawLean.StPO.Nichtigkeitsgruende.abs2Sperre, zumNachteilGesperrt345]

/-- Beispiele zu Abs 3 und Abs 4: zum Vorteil nicht bei unzweifelhaft fehlendem Einfluss (Z 3 bis 6 und 10, nicht Z 8: RS0100954); zum Nachteil Z 2, 7 und 10a niemals, Z 3 bis 6 und 10 nur bei allen vier Bedingungen (eine fehlende sperrt, offene bleiben offen); im Fall des Privatbeteiligten (Freispruch, Z 5) sagt Abs 4 nichts; die Rechtssätze zu Vorbehalt, Anmeldung, Mängeln der Fragestellung und Zusatzfragen. -/
theorem abs3_abs4_345_beispiele :
    zumVorteilGesperrt345 .z3 .ja = .ausgeschlossen ∧ zumVorteilGesperrt345 .z4 .ja = .ausgeschlossen ∧ zumVorteilGesperrt345 .z5 .ja = .ausgeschlossen ∧
    zumVorteilGesperrt345 .z6 .ja = .ausgeschlossen ∧ zumVorteilGesperrt345 .z10 .ja = .ausgeschlossen ∧
    zumVorteilGesperrt345 .z6 .nein = .nichtGeregelt ∧ zumVorteilGesperrt345 .z10 .offen = .offen ∧ zumVorteilGesperrt345 .z4 .offen = .offen ∧
    zumVorteilGesperrt345 .z8 .ja = .nichtGeregelt ∧ zumVorteilGesperrt345 .z2 .ja = .nichtGeregelt ∧ zumVorteilGesperrt345 .z9 .ja = .nichtGeregelt ∧
    zumNachteilGesperrt345 .z2 false .ja .ja .ja .ja = .ausgeschlossen ∧ zumNachteilGesperrt345 .z7 false .ja .ja .ja .ja = .ausgeschlossen ∧
    zumNachteilGesperrt345 .z10a false .ja .ja .ja .ja = .ausgeschlossen ∧
    zumNachteilGesperrt345 .z3 false .ja .ja .ja .ja = .nichtGeregelt ∧ zumNachteilGesperrt345 .z6 false .ja .ja .ja .ja = .nichtGeregelt ∧
    zumNachteilGesperrt345 .z6 false .ja .nein .ja .ja = .ausgeschlossen ∧ zumNachteilGesperrt345 .z6 false .nein .ja .ja .ja = .ausgeschlossen ∧
    zumNachteilGesperrt345 .z10 false .ja .ja .nein .ja = .ausgeschlossen ∧ zumNachteilGesperrt345 .z10 false .ja .ja .ja .nein = .ausgeschlossen ∧
    zumNachteilGesperrt345 .z10 false .ja .ja .ja .offen = .offen ∧ zumNachteilGesperrt345 .z5 false .ja .ja .ja .offen = .offen ∧
    zumNachteilGesperrt345 .z5 true .nein .nein .nein .nein = .nichtGeregelt ∧ zumNachteilGesperrt345 .z8 false .nein .nein .nein .nein = .nichtGeregelt ∧
    zumNachteilGesperrt345 .z9 false .nein .nein .nein .nein = .nichtGeregelt ∧ zumNachteilGesperrt345 .z13 false .nein .nein .nein .nein = .nichtGeregelt ∧
    fallDes282Abs2Nach345 .privatbeteiligter .freispruch .z5 = true ∧ fallDes282Abs2Nach345 .privatbeteiligter .freispruch .z4 = false ∧
    fallDes282Abs2Nach345 .privatbeteiligter .schuldspruch .z5 = false ∧ fallDes282Abs2Nach345 .staatsanwaltschaft .freispruch .z5 = false ∧
    fallDes282Abs2Nach345 .privatbeteiligter .freispruch .z6 = false ∧
    vorbehaltWirksam false .ja = .nein ∧ vorbehaltWirksam true .ja = .ja ∧ vorbehaltWirksam true .nein = .nein ∧ vorbehaltWirksam true .offen = .offen ∧
    zumNachteilGesperrt345 .z6 false .ja .ja .ja (vorbehaltWirksam false .ja) = .ausgeschlossen ∧
    zumNachteilGesperrt345 .z6 false .ja .ja .ja (vorbehaltWirksam true .ja) = .nichtGeregelt ∧
    anfechtungDurchStaatsanwaltMitFragenmangel .z9 true false .nein = .ausgeschlossen ∧ anfechtungDurchStaatsanwaltMitFragenmangel .z9 true true .ja = .nichtGeregelt ∧
    anfechtungDurchStaatsanwaltMitFragenmangel .z12 true false .ja = .ausgeschlossen ∧ anfechtungDurchStaatsanwaltMitFragenmangel .z12 true false .nein = .nichtGeregelt ∧
    anfechtungDurchStaatsanwaltMitFragenmangel .z12 true false .offen = .offen ∧ anfechtungDurchStaatsanwaltMitFragenmangel .z12 false false .ja = .nichtGeregelt ∧
    anfechtungDurchStaatsanwaltMitFragenmangel .z12 true true .ja = .nichtGeregelt ∧
    anfechtungDurchStaatsanwaltMitFragenmangel .z6 true false .ja = .nichtGeregelt ∧
    unterlasseneZusatzfrageZumVorteil true = .ausgeschlossen ∧ unterlasseneZusatzfrageZumVorteil false = .nichtGeregelt ∧
    nachteilDurchUnterbliebeneMitteilung true true = .ausgeschlossen ∧ nachteilDurchUnterbliebeneMitteilung true false = .nichtGeregelt ∧
    nachteilDurchUnterbliebeneMitteilung false true = .nichtGeregelt := by
  decide

/-- Beispiele zu §§ 346 und 348: Berufung gegen den Strafausspruch nach § 283 (nicht für den Privatbeteiligten, nicht gegen den Freispruch, sonst nicht geregelt für andere Personen); der Angeklagte kann die unterbliebene Frage nach dem Erschwerungsumstand nicht rügen, die erschwerende Wertung nur mit Berufung; für den Gerichtstag ist ohne Rücksicht auf die Strafdrohung ein Verteidiger beizugeben, auch dort, wo § 286 Abs 4 Satz 2 nur bei den Voraussetzungen des § 61 Abs 2 gilt. -/
theorem berufung_gerichtstag_345_beispiele :
    berufungGegenStrafausspruch .angeklagter .schuldspruch = .besteht ∧ berufungGegenStrafausspruch .staatsanwaltschaft .schuldspruch = .besteht ∧
    berufungGegenStrafausspruch .privatanklaeger .schuldspruch = .besteht ∧ berufungGegenStrafausspruch .privatbeteiligter .schuldspruch = .ausgeschlossen ∧
    berufungGegenStrafausspruch .angeklagter .freispruch = .ausgeschlossen ∧ berufungGegenStrafausspruch .andere .schuldspruch = .nichtGeregelt ∧
    unterbliebeneErschwerungsfrageAnfechtbar .angeklagter = .ausgeschlossen ∧ unterbliebeneErschwerungsfrageAnfechtbar .staatsanwaltschaft = .nichtGeregelt ∧
    erschwerendeWertungBekaempfbar .nichtigkeitsbeschwerde = .ausgeschlossen ∧ erschwerendeWertungBekaempfbar .berufung = .besteht ∧
    erschwerendeWertungBekaempfbar .anderes = .nichtGeregelt ∧
    verteidigerFuerGerichtstag false = .besteht ∧ verteidigerFuerGerichtstag true = .nichtGeregelt ∧
    AustrianLawLean.StPO.GerichtstagOgh.verteidigerNach61Abs2 .nein = .nichtGeregelt ∧
    AustrianLawLean.StPO.GerichtstagOgh.gerichtstagDurchfuehrbar true false = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.RechtsmittelGeschworenengericht
