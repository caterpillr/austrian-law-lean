import AustrianLawLean.GmbHG.Beschlussanfechtung41
import AustrianLawLean.GmbHG.Aufsichtsrat30a
import AustrianLawLean.GmbHG.Aufsichtsrat30k
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Sonderprüfung und Geltendmachung von Ansprüchen durch die Minderheit (§§ 45 bis 48 GmbHG)

Eine Minderheit, deren Stammeinlagen den zehnten Teil des Stammkapitals oder 700 000 Euro erreichen, kann nach § 45 bei Gericht Revisoren zur Prüfung des letzten Jahresabschlusses beantragen, wenn die Gesellschafter den Antrag abgelehnt haben und Unredlichkeiten oder grobe Verletzungen glaubhaft gemacht sind. § 46 regelt die Rechte und die Entlohnung der Revisoren, § 47 Bericht, Versammlung, Kosten und Haftung der Antragsteller. Nach § 48 kann dieselbe Minderheit (oder eine im Vertrag bestimmte geringere) Ansprüche der Gesellschaft gegen Gesellschafter, Geschäftsführer und Aufsichtsratsmitglieder binnen eines Jahres selbst einklagen. Das Modul verbindet § 48 mit den Ansprüchen aus `GmbHG.Haftung25` (§ 25) und `GmbHG.Aufsichtsrat30k` (§ 33) samt deren Verjährung, nimmt die Bausteine der Anfechtungsklage aus `GmbHG.Beschlussanfechtung41` (§ 42 Abs 3 und 7) und gleicht die Zehntel-Grenze mit `GmbHG.Aufsichtsrat30a` ab.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 45 (`NOR12040501`), § 46 (`NOR12023045`), § 47 (`NOR12023046`), § 48 (`NOR12040502`).

Zitate:
* **§ 45 GmbHG:**
  * § 45 Abs 1 Satz 1: „Ist durch Beschluß der Gesellschafter ein Antrag auf Bestellung von sachverständigen Revisoren zur Prüfung des letzten Jahresabschlusses abgelehnt worden, so kann auf Antrag von Gesellschaftern, deren Stammeinlagen den zehnten Teil des Stammkapitals oder den Nennbetrag von 700 000 Euro erreichen, das Handelsgericht des Sitzes der Gesellschaft einen oder mehrere Revisoren bestellen.“
  * § 45 Abs 1 Satz 2: „Dem Antrage ist nur stattzugeben, wenn glaubhaft gemacht wird, daß Unredlichkeiten oder grobe Verletzungen des Gesetzes oder des Gesellschaftsvertrages stattgefunden haben.“
  * § 45 Abs 2: „Die betreffenden Gesellschafter können während der Dauer der Revision ihre Geschäftsanteile ohne Zustimmung der Gesellschaft nicht veräußern.“
  * § 45 Abs 3 Satz 1: „Das in Absatz 1 erwähnte Gericht hat je nach Lage des Falles einen oder mehrere Revisoren zu bestellen.“
  * § 45 Abs 3 Satz 2: „Sie sind aus Listen zu wählen, deren Feststellung dem Verordnungswege vorbehalten bleibt.“
  * § 45 Abs 4: „Die Geschäftsführer und der Aufsichtsrat sind vor der Bestellung der Revisoren zu hören.“
  * § 45 Abs 5: „Die Bestellung der Revisoren kann auf Verlangen von einer nach freiem Ermessen des Gerichtes zu bestimmenden Sicherheitsleistung abhängig gemacht werden (§ 42, Absatz 3).“
  * § 45 Abs 6: „Die Revisoren haben vor Antritt ihres Amtes den Eid zu leisten, daß sie die ihnen obliegenden Pflichten getreu erfüllen und insbesondere die bei der Revision etwa zu ihrer Kenntnis gelangten Geschäfts- und Betriebsverhältnisse gegenüber jedermann geheimhalten wollen.“
* **§ 46 GmbHG:**
  * § 46 Abs 1 Satz 1: „Die Revisoren haben das Recht, in die Bücher, Schriften, Rechnungsbelege und Inventare einzusehen, von den Geschäftsführern, den Mitgliedern des Aufsichtsrates und jedem mit der Rechnungsführung betrauten Angestellten der Gesellschaft Auskünfte und Erläuterungen zur Feststellung der Richtigkeit des letzten Jahresabschlusses abzuverlangen und den Bestand der Gesellschaftskassa sowie die Bestände an Effekten, Schulddokumenten und Waren zu untersuchen.“
  * § 46 Abs 1 Satz 2: „Die verlangten Aufklärungen und Auskünfte müssen von den dazu Aufgeforderten ohne Verzug genau und wahrheitsgemäß gegeben werden.“
  * § 46 Abs 1 Satz 3: „Der Aufsichtsrat ist der Revision beizuziehen.“
  * § 46 Abs 1 Satz 4: „Das Gericht kann nach seinem Ermessen die Zuziehung eines oder mehrerer der Gesuchsteller zur Vornahme der Revision gestatten.“
  * § 46 Abs 2: „Die Entlohnung der Revisoren wird von dem Handelsgerichte bestimmt; sie dürfen keine andere wie immer geartete Vergütung annehmen.“
* **§ 47 GmbHG:**
  * § 47 Abs 1: „Der Bericht über das Ergebnis der Prüfung, in dem angegeben ist, ob alle Wünsche der Revisoren in Beziehung auf die Vornahme der Revision erfüllt worden sind, und ob der letzte Jahresabschluß ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Unternehmens vermittelt, ist von den Revisoren unverzüglich den Geschäftsführern und dem Aufsichtsrat vorzulegen.“
  * § 47 Abs 2: „Die Antragsteller haben das Recht, im Geschäftslokale in den Bericht der Revisoren Einsicht zu nehmen.“
  * § 47 Abs 3 Satz 1: „Die Geschäftsführer und der Aufsichtsrat sind verpflichtet, bei der Berufung der nächsten Generalversammlung den Bericht der Revisoren zur Beschlußfassung anzumelden.“
  * § 47 Abs 3 Satz 2: „In der Versammlung muß der Revisionsbericht vollinhaltlich verlesen werden.“
  * § 47 Abs 3 Satz 3: „Die Geschäftsführer und der Aufsichtsrat müssen sich über das Resultat der Revision und über die zur Abstellung der etwa entdeckten Gesetzwidrigkeiten oder Übelstände eingeleiteten Schritte erklären.“
  * § 47 Abs 3 Satz 4: „Außerdem liegt es dem Aufsichtsrate ob, der Generalversammlung über die der Gesellschaft etwa zustehenden Ersatzansprüche Bericht zu erstatten.“
  * § 47 Abs 3 Satz 5: „Ergibt sich aus dem Berichte der Revisoren, daß eine grobe Verletzung des Gesetzes oder des Gesellschaftsvertrages stattgefunden habe, so muß die Generalversammlung unverzüglich einberufen werden.“
  * § 47 Abs 4: „Das Gericht entscheidet, wenn eine andere Einigung unter den Beteiligten nicht erfolgt, je nach den Ergebnissen der Revision, ob die Kosten der Untersuchung von dem Gesuchsteller oder von der Gesellschaft zu tragen oder verhältnismäßig zu verteilen sind.“
  * § 47 Abs 5: „Erweist sich der Antrag auf Revision nach dem Ergebnisse der Revision als unbegründet, so sind die Antragsteller, denen eine böse Absicht oder grobe Fahrlässigkeit zur Last fällt, für den der Gesellschaft durch den Antrag entstandenen Schaden persönlich zur ungeteilten Hand verhaftet.“
* **§ 48 GmbHG:**
  * § 48 Abs 1: „Die der Gesellschaft gegen die Gesellschafter, Geschäftsführer und Mitglieder des Aufsichtsrats zustehenden Ansprüche können auch von Gesellschaftern, deren Stammeinlagen den zehnten Teil des Stammkapitals oder den Nennbetrag von 700 000 Euro oder den im Gesellschaftsvertrag festgesetzten geringeren Betrag erreichen, geltend gemacht werden, wenn die Verfolgung dieser Ansprüche für die Gesellschaft durch Beschluß der Gesellschafter abgelehnt oder wenn ein darauf abzielender Antrag, obwohl er rechtzeitig (§ 38 Abs. 3) bei den Geschäftsführern angemeldet war, nicht zur Beschlußfassung gebracht worden ist.“
  * § 48 Abs 2: „Die Klage muß binnen eines Jahres von dem Tag der erfolgten oder vereitelten Beschlußfassung erhoben werden.“
  * § 48 Abs 3: „Während der Dauer des Rechtsstreites ist eine Veräußerung der den Klägern gehörigen Geschäftsanteile ohne Zustimmung der Gesellschaft unstatthaft.“
  * § 48 Abs 4: „Dem Beklagten ist auf Antrag wegen der ihm drohenden Nachteile von den Klägern eine nach freiem Ermessen des Gerichtes zu bestimmende Sicherheit zu leisten (§ 42, Absatz 3).“
  * § 48 Abs 5 Satz 1: „Erweist sich die Klage als unbegründet und fällt dem Kläger bei Anstellung der Klage eine böse Absicht oder grobe Fahrlässigkeit zur Last, so hat er dem Beklagten den Schaden zu ersetzen.“
  * § 48 Abs 5 Satz 2: „Mehrere Kläger haften zur ungeteilten Hand.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 45 (17 Treffer), § 46 (2 Treffer), § 47 (0 Treffer), § 48 (6 Treffer). Bei § 45 sind nur die ersten zehn Treffer gelesen, die übrigen sieben nicht gelesen; bei §§ 46 und 48 alle. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 45, OGH **RS0111745** (`ECLI:AT:OGH0002:1999:RS0111745`, 6Ob272/98p; 3Ob116/00f; 6Ob229/02y; 6Ob210/25p; 6Ob195/25g; 2026-08-12): »Die Bestimmungen der § 483 Abs 3 ZPO über die Klagerücknahme sind analog auch auf die Antragsrücknahme im Firmenbuchverfahren anzuwenden.« Einordnung: Verfahren (Antragsrücknahme); nicht modelliert.
* § 45, OGH **RS0060376** (`ECLI:AT:OGH0002:1988:RS0060376`, 6Ob3/88; 6Ob1011/92; 6Ob223/04v; 6Ob28/08y; 6Ob86/11g; 6Ob31/11v; 6Ob209/12x; 6Ob93/20z; 2020-11-25): »Grundsätzlich können auch bestimmte Geschäftsführungsvorgänge in die Sonderprüfung einbezogen werden, sofern sie nur die finanzielle Lage der Gesellschaft oder ihre Schilderung in der Bilanz zu beeinflussen vermochten.« Einordnung: Siehe Spannung zum Gegenstand; `gegenstand45`.
* § 45, OGH **RS0060372** (`ECLI:AT:OGH0002:1988:RS0060372`, 6Ob3/88; 6Ob28/08y; 6Ob209/12x; 6Ob93/20z; 2020-11-25): »Sonderprüfer dürfen nicht generell mit der Kontrolle der Geschäftsführung beauftragt werden, sondern es muss sich um Vorgänge bestimmter Art handeln« Einordnung: Siehe Spannung zum Gegenstand; `gegenstand45`.
* § 45, OGH **RS0014295** (`ECLI:AT:OGH0002:1994:RS0014295`, 6Ob16/93; 6Ob1023/95; 1Ob2014/96z; 6Ob39/97x; 6Ob27/99k; 6Ob226/09t; 6Ob154/18t; 2018-08-31): »Für die Übergangszeit bis zur Umstellung des Firmenbuches muss ein die Sonderprüfung nach § 45 GmbHG beantragender, nicht (mehr) in der Urkundensammlung des Firmenbuches (Gesellschafterliste) aufscheinender Gesellschafter nicht nur die Unwirksamkeit der Kaduzierung und seine aufrechte Gesellschafterstellung behaupten« Einordnung: Nachweis der Gesellschafterstellung im Firmenbuchverfahren (Übergangszeit); nicht modelliert.
* § 45, OGH **RS0131908** (`ECLI:AT:OGH0002:2017:RS0131908`, 6Ob104/17p; 2017-12-21): »Die Einführung einer Schiedsklausel in den Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung bedarf der Zustimmung aller Gesellschafter.« Einordnung: Schiedsklausel; für § 45 ohne Rechnung, nicht modelliert.
* § 45, OGH **RS0006929** (`ECLI:AT:OGH0002:1983:RS0006929`, 6Ob10/82; 6Ob234/09v; 2010-01-14): »Im Verfahren zur gerichtlichen Bestellung von Revisoren nach § 45 GmbHG kommt nur der Gesellschaft und dem antragstellenden Gesellschafter Beteiligtenstellung und Rechtsmittelbefugnis zu, nicht aber etwa sonstigen Gesellschaftern und auch nicht dem Geschäftsführer.« Einordnung: Siehe Spannung zur Rechtsmittelbefugnis; `rechtsmittelbefugt45`, `anzuhoeren45`.
* § 45, OGH **RS0060380** (`ECLI:AT:OGH0002:1988:RS0060380`, 6Ob3/88; 6Ob1011/92; 1992-08-27): »In die gesetzliche Sonderprüfung können nur Geschäftsführungsvorgänge aus dem abgelaufenen Geschäftsjahr einbezogen werden.« Einordnung: Siehe Spannung zum Gegenstand; `gegenstand45`.
* § 45, OGH **RS0060361** (`ECLI:AT:OGH0002:1983:RS0060361`, 6Ob10/82; 6Ob3/88; 1988-02-11): »Dies ist als außergerichtliche Bereinigung einer sonst im gerichtlichen Verfahren nach § 45 GmbHG zu erledigenden Auseinandersetzung anzusehen« Einordnung: Zustimmung des Geschäftsführers als außergerichtliche Bereinigung; nicht modelliert (Auslegung einer Erklärung).
* § 45, OGH **RS0049401** (`ECLI:AT:OGH0002:1988:RS0049401`, 6Ob3/88; 1988-02-11): »In analoger Anwendung des § 118 Abs 3 AktG müssen bei der Bestellung eines Revisors durch Generalversammlungsbeschluß begründete Bedenken gegen die Auswahl des Prüfers bestehen« Einordnung: Siehe Spannung zur Ablehnung; `abgelehnt45`.
* § 45, OGH **RS0060367** (`ECLI:AT:OGH0002:1988:RS0060367`, 6Ob3/88; 1988-02-11): »Ein bloßer Prüfungsbeschluß der Generalversammlung ohne gleichzeitige Bestellung von bestimmten Revisionen gilt als Ablehnung des Antrages auf Sonderprüfung.« Einordnung: Siehe Spannung zur Ablehnung; `abgelehnt45`.
* § 46, OGH **RS0007246** (`ECLI:AT:OGH0002:1983:RS0007246`, 6Ob10/82; 1983-02-03): »Verpflichtungen nach § 46 Abs 1 GmbHG sind nach § 19 AußStrG durchsetzbar.« Einordnung: Durchsetzung (Verfahren); nicht modelliert.
* § 46, OGH **RS0007298** (`ECLI:AT:OGH0002:1983:RS0007298`, 6Ob10/82; 1983-02-03): »Dem im Sinne eines Generalversammlungsbeschlusses oder einer Vereinbarung zwischen Geschäftsführer und Minderheit zur Vermeidung der gerichtlichen Bestellung eines Revisors gem § 45 GmbHG bestellten Prüfer sind grundsätzlich die dem Revisor gem § 46 Abs 1 GmbHG zustehenden Rechte einzuräumen.« Einordnung: Siehe Spannung zum vereinbarten Prüfer; `rechtDesPruefers46`.
* § 48, OLG Wien (zweite Instanz) **RW0001050** (`ECLI:AT:OLG0009:2023:RW0001050`, 33R77/23w; 2023-09-22): »§ 35 Abs 1 Z 6 zweiter Fall GmbHG bildet keine Grundlage für Streitigkeiten zwischen (Minderheits- und Mehrheits-)Gesellschaftern, wenn die Möglichkeiten des § 48 GmbHG offenstehen.« Einordnung: Zweite Instanz; Verhältnis zu § 35 Abs 1 Z 6, nicht modelliert.
* § 48, OGH **RS0060387** (`ECLI:AT:OGH0002:1923:RS0060387`, 3Ob136/23; 6Ob575/77; 8Ob505/80; 1Ob775/81; 7Ob621/92; 6Ob122/14f; 2014-11-19): »Zur Anwendung des § 48 GmbHG.« Einordnung: Ohne Inhalt im Rechtssatz (nur Fundstellen); nicht modelliert.
* § 48, OGH **RS0125154** (`ECLI:AT:OGH0002:2009:RS0125154`, 3Ob72/09y; 2009-07-22): »Dem Minderheitengesellschafter steht ein Klagerecht gemäß § 48 Abs 1 GmbHG gegen einen weiteren Gesellschafter auch in Ansehung eines Schadenersatzanspruchs aus einer behaupteten vertraglichen Pflichtverletzung des Gesellschafters gegen die Gesellschaft zu.« Einordnung: Bestätigt den Gegner ‚Gesellschafter‘ in `befugnis48`; der Anspruch selbst ist Eingabe.
* § 48, OGH **RS0060395** (`ECLI:AT:OGH0002:1992:RS0060395`, 7Ob621/92; 1992-11-12): »Die in § 48 GmbHG erwähnte Minderheit ist in Prozessen betreffend Anspruch der dort genannten Art Partei« Einordnung: Parteistellung der Minderheit; nicht eigens modelliert (`befugnis48` rechnet die Befugnis).
* § 48, OGH **RS0060400** (`ECLI:AT:OGH0002:1992:RS0060400`, 7Ob621/92; 1992-11-12): »Für die Klage gemäß § 48 Abs 1 GmbHG ist die Bestellung von Notgeschäftsführern oder Kuratoren für die Gesellschaft im Gesetz nicht vorgesehen« Einordnung: Kein Kurator für die Gesellschaft; nicht modelliert (anders als § 42 Abs 1 Satz 3 in `Beschlussanfechtung41.vertreter42`).
* § 48, OGH **RS0059633** (`ECLI:AT:OGH0002:1982:RS0059633`, 1Ob775/81; 1982-01-13): »Im Verfahren über eine Klage der Gesellschafterminderheit gegen einen Geschäftsführer nach § 48 Abs 1 GmbHG kann sich dieser nicht auf eine erst nach der Anmeldung des Anspruches (§ 38 Abs 3 GmbHG) erfolgte Entlastung durch die Mehrheit berufen.« Einordnung: Siehe Spannung zur Entlastung; `entlastungEinwand48`.

## Spannungen

### Prüfungsbeschluss ohne Bestellung und Scheinrevision gelten als Ablehnung
**Art:** Ergänzung

**Wortlaut:** § 45 Abs 1 Satz 1 GmbHG: „Ist durch Beschluß der Gesellschafter ein Antrag auf Bestellung von sachverständigen Revisoren zur Prüfung des letzten Jahresabschlusses abgelehnt worden“ (`NOR12040501`)

**Rechtsprechung:** OGH RS0060367, Entscheidung von 1988: »Ein bloßer Prüfungsbeschluß der Generalversammlung ohne gleichzeitige Bestellung von bestimmten Revisionen gilt als Ablehnung des Antrages auf Sonderprüfung.« OGH RS0049401, Entscheidung von 1988: »In analoger Anwendung des § 118 Abs 3 AktG müssen bei der Bestellung eines Revisors durch Generalversammlungsbeschluß begründete Bedenken gegen die Auswahl des Prüfers bestehen«

**Modell:** `abgelehnt45` gibt für den Prüfungsbeschluss ohne Bestellung nach dem Wortlaut `offen`, nach der Rechtsprechung `ja`; für die Bestellung eines befangenen Revisors nach der Rechtsprechung die Wertung der Bedenken (`sonderpruefung45_sichten`). Die Begründung über § 118 Abs 3 AktG ist im Rechtssatz selbst eine Analogie.

### Geschäftsführungsvorgänge, aber keine allgemeine Kontrolle
**Art:** Ergänzung

**Wortlaut:** § 45 Abs 1 Satz 1 GmbHG: „zur Prüfung des letzten Jahresabschlusses“ (`NOR12040501`)

**Rechtsprechung:** OGH RS0060376, Entscheidungen von 1988 bis 2020: »In die gesetzliche Sonderprüfung können nur Geschäftsführungsvorgänge aus dem abgelaufenen Geschäftsjahr einbezogen werden.« OGH RS0060372, Entscheidungen von 1988 bis 2020: »Sonderprüfer dürfen nicht generell mit der Kontrolle der Geschäftsführung beauftragt werden«

**Modell:** `gegenstand45` lässt nach dem Wortlaut nur den letzten Jahresabschluss zu (anderes ‚nicht geregelt‘); nach der Rechtsprechung auch Geschäftsführungsvorgänge aus dem abgelaufenen Geschäftsjahr, bestimmter Art und mit Einfluss auf die finanzielle Lage, und schließt frühere Jahre und die allgemeine Kontrolle aus (`sonderpruefung45_sichten`, `bestellung45_beispiele`).

### Rechtsmittel nur für Gesellschaft und Antragsteller
**Art:** Ergänzung

**Wortlaut:** § 45 Abs 4 GmbHG: „Die Geschäftsführer und der Aufsichtsrat sind vor der Bestellung der Revisoren zu hören.“ (`NOR12040501`)

**Rechtsprechung:** OGH RS0006929, Entscheidungen von 1983 bis 2010: »kommt nur der Gesellschaft und dem antragstellenden Gesellschafter Beteiligtenstellung und Rechtsmittelbefugnis zu, nicht aber etwa sonstigen Gesellschaftern und auch nicht dem Geschäftsführer.«

**Modell:** `rechtsmittelbefugt45` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` für Gesellschaft und Antragsteller und `ausgeschlossen` für andere (`verfahren45_beispiele`). Die Anhörung bleibt eine Liste ohne Folge (`nichtGehoert45`).

### Der vereinbarte Prüfer hat die Rechte des Revisors
**Art:** Ergänzung

**Wortlaut:** § 46 Abs 1 Satz 1 GmbHG: „Die Revisoren haben das Recht, in die Bücher, Schriften, Rechnungsbelege und Inventare einzusehen“ (`NOR12023045`)

**Rechtsprechung:** OGH RS0007298, Entscheidung von 1983: »bestellten Prüfer sind grundsätzlich die dem Revisor gem § 46 Abs 1 GmbHG zustehenden Rechte einzuräumen.«

**Modell:** `rechtDesPruefers46` gibt dem durch Beschluss oder Vereinbarung bestellten Prüfer nach der Rechtsprechung dieselben Rechte wie dem gerichtlich bestellten Revisor, nach dem Wortlaut ‚nicht geregelt‘ (`revisoren46_beispiele`).

### Entlastung nach der Anmeldung hilft nicht
**Art:** Ergänzung

**Wortlaut:** § 48 Abs 1 GmbHG: „wenn ein darauf abzielender Antrag, obwohl er rechtzeitig (§ 38 Abs. 3) bei den Geschäftsführern angemeldet war, nicht zur Beschlußfassung gebracht worden ist.“ (`NOR12040502`)

**Rechtsprechung:** OGH RS0059633, Entscheidung von 1982: »kann sich dieser nicht auf eine erst nach der Anmeldung des Anspruches (§ 38 Abs 3 GmbHG) erfolgte Entlastung durch die Mehrheit berufen.«

**Modell:** `entlastungEinwand48` gibt nach der Rechtsprechung für eine Entlastung nach dem Tag der Anmeldung `ausgeschlossen`, am selben Tag `offen`, davor ‚nicht geregelt‘; nach dem Wortlaut ‚nicht geregelt‘ (`entlastung48_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verweis ‚(§ 42, Absatz 3)‘ (§ 45 Abs 5):** Ob er nur das Verfahren (Frist, Eid, Folgen des Nichterlags) oder auch den ‚der Gesellschaft drohenden Nachteil‘ übernimmt, sagt der Text nicht; `sicherheitNach45` rechnet beide Lesarten (`Verweis45`), `sicherheit45` gibt bei Abweichung `offen` (`sicherheit45_lesarten`).
* **Dauer der Revision und des Rechtsstreits (§ 45 Abs 2, § 48 Abs 3):** Beginn und Ende sind Eingaben; an den Randtagen ist die Veräußerung `offen` (`veraeusserung45_beispiele`).
* **Rahmen der Jahresfrist (§ 48 Abs 2):** Ein Ende auf einem Samstag ist zwischen `Regel.abgb903` und `Regel.art5` `offen` (`frist48_beispiele`), wie in `Beschlussanfechtung41.fristende41`.
* **‚rechtzeitig (§ 38 Abs. 3)‘ (§ 48 Abs 1):** Die Rechtzeitigkeit der Anmeldung ist im Anlass eine Wertung; aus dem Ausgangstag nach § 38 Abs 1 und dem Tag der Anmeldung rechnet sie `anlassNachAnmeldung48` mit der Frist des § 38 Abs 3 aus `Generalversammlung34` (`anmeldung48_feiertag`). Dass die Frist des § 38 Abs 3 (Aufnahme in die Tagesordnung) auch für die Anmeldung nach § 48 gilt, ist die Lesart des Verweises.
* **Folgen fehlender Anhörung, fehlenden Eides und fehlender Schritte (§ 45 Abs 4 und 6, § 47 Abs 1 und 3):** Der Text nennt keine Folge; die Funktionen geben Listen bzw. eine Wertung, keinen Ausschluss.
* **‚geringerer Betrag‘ (§ 48 Abs 1):** Ein höherer Vertragsbetrag ändert nichts (`hoeherer_betrag_unerheblich48`).
* **Klage vor der Beschlussfassung (§ 48 Abs 2):** Die Frist rechnet nichts (`none`); `minderheitsklage48` gibt dann ‚nicht geregelt‘.

## Befunde

Das Modul `Minderheitsrechte45` bildet §§ 45 bis 48 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Minderheit (`minderheit45_grenzen`, `minderheit48_vertrag`, `minderheit48_ohne_vertrag`, `hoeherer_betrag_unerheblich48`):** Ein Zehntel und 700 000 Euro sind auf den Cent gesichert (Kreuzmultiplikation ohne Rundung); ohne Vertragsbetrag rechnet § 48 Abs 1 für alle Eingaben wie § 45 Abs 1, ein nicht geringerer Vertragsbetrag ändert für alle Eingaben nichts.
* **Abgleich mit `GmbHG.Aufsichtsrat30a` (`zehntel45_wie_30b`, `nennbetrag45_abweichung_30b`):** Unter 700 000 Euro erreichen Stammeinlagen den zehnten Teil nach § 45 genau dann, wenn dieselben Anteile nach `Aufsichtsrat30a.gerichtlicheAbberufung30b` zur Abberufung genügen. Abweichung: ab 700 000 Euro genügen sie nach § 45 auch unter einem Zehntel, nach § 30b Abs 5 nicht (der Text des § 30b kennt den Nennbetrag nicht).
* **Bestellung (`bestellung45_beispiele`, `nicht_glaubhaft45`):** Ohne Glaubhaftmachung ist die Bestellung bei jeder gültigen Eingabe ausgeschlossen (Satz 2 ‚nur‘).
* **Veräußerung, Verfahren, Revisoren, Bericht (`veraeusserung45_beispiele`, `verfahren45_beispiele`, `sicherheit45_lesarten`, `revisoren46_beispiele`, `bericht47_beispiele`, `anmeldung47_naechste`):** Die ‚nächste‘ Generalversammlung des § 47 Abs 3 rechnet `Aufsichtsrat30k.berichtRechtzeitig32`; die Folgen des Nichterlags `Beschlussanfechtung41.folgeNichterlag42`.
* **Haftung (`haftung47_48_wie_42`, `haftung47_48_beispiele`, `sicherheit48_wie_42`, `sicherheit48_beispiele`):** § 47 Abs 5 und § 48 Abs 5 rechnen für alle Eingaben wie § 42 Abs 7; § 48 Abs 4 wie § 42 Abs 3 Satz 1 (dort Befugnis, hier Pflicht).
* **Jahresfrist (`frist48_beispiele`, `frist48_schaltjahr`, `jahresfrist48_ausgeschlossen`):** Beschlussfassung am 8. 12. 2025: Ende am Feiertag 8. 12. 2026, verschoben auf den 9. 12.; am 5. 12. 2025: Ende Samstag, `offen` bis Montag; Klage am Tag der Beschlussfassung rechtzeitig, davor `none`. Eine feststehend versäumte Jahresfrist schließt die Klage für alle Eingaben aus.
* **Verbindung mit `GmbHG.Haftung25` und `GmbHG.Aufsichtsrat30k` (`minderheitsklage48_geschaeftsfuehrer`, `minderheitsklage48_aufsichtsrat`):** Mit `Haftung25.ersatzpflicht25` und `Haftung25.klageRechtzeitig25` gelingt die Klage am letzten Tag der Jahresfrist und ist einen Tag später ausgeschlossen, obwohl die fünf Jahre des § 25 Abs 6 noch laufen. Mit `Aufsichtsrat30k.ersatzpflicht33` bleibt sie beim fakultativen Aufsichtsrat `offen`; eine Verjährung schließt aus.
* **Ältere Module:** Kein Modul rechnet §§ 45 bis 48; `AktG.Grundzuege` erwähnt die Sonderprüfung nur als nicht modelliert.

**Annahmen:**

* Kodierung wie in `Beschlussanfechtung41`: `besteht`, `ausgeschlossen`, ‚nicht geregelt‘ (kein Umkehrschluss), ‚nur‘ als notwendige Bedingung; Glaubhaftmachung, Bedenken, Einfluss auf die finanzielle Lage, Nachteil, Verschulden und Schaden sind Wertungen ohne Voreinstellung; die Sicht (`Beschlussanfechtung41.Sicht41`) und die Lesart des Verweises (`Verweis45`) sind Eingaben ohne Voreinstellung.
* Beträge in Cent; ‚erreichen‘ heißt mindestens gleich viel; der zehnte Teil als `stammkapital ≤ 10 · stammeinlagen`.
* Zählweise der Jahresfrist: der Tag, der der Zahl nach dem Tag der Beschlussfassung entspricht, ein Jahr später (`Datum.plusJahre`, vom 29. Februar auf den 28. Februar); Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`; Klagetag wie bei § 41 der Tag des Einlangens.
* Die Klage der Minderheit hat Erfolg, wenn Befugnis und Anspruch bestehen und Jahresfrist und Verjährung gewahrt sind (`minderheitsklage48`); andere Einwendungen sind nicht gerechnet.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg/Minderheitsrechte45`): 198 Mutanten, 161 gültig, 158 getötet, 3 überlebt, 37 ungültig (Fehler in einer Definition). Ein erster Lauf ließ einen weiteren Mutanten überleben (`waehrend45` mit `≤` statt `<` beim Vergleich von Ende und Beginn); ihn tötet jetzt der letzte Fall in `veraeusserung45_beispiele` (Revision an einem einzigen Tag).

* **Nachlauf nach dem Review (`-j 2`, `~/scratch/mut/gmbhg-p3/review`):** `--def minderheitErreicht48`: 10 Mutanten, 10 gültig, alle getötet.

* **Überlebende, gleichwertig (3):** Vertauschte Argumente von `Wertung.und` in `gegenstand45` (`Beschlussanfechtung41.und_oder_symmetrisch41`) und zweimal von `Aufsichtsrat30k.beide33` in `minderheitsklage48` (`Aufsichtsrat30k.beide33_symmetrisch`).
* **Definitionen ohne gültigen Werkzeug-Mutanten (7), Hand-Mutanten:** In Kopien unter `~/scratch/gmbhg/tmp-Minderheitsrechte45/`: `rechtsmittelbefugt45` (4), `folgeNichterlag45`, `verguetung46` (2), `anmeldungRechtzeitig47` (2), `einberufungspflicht47`, `folgeNichterlag48`, `restschuld48`; 12 Hand-Mutanten, 11 getötet. Überlebt hat die umgekehrte Liste der Berufungen in `anmeldungRechtzeitig47`; gleichwertig, weil `Aufsichtsrat30k.berichtRechtzeitig32` nur das Minimum der Tage nimmt. Der zweite Mutant (Tag der Anmeldung statt der Vorlage) ist getötet.
* **Nachlauf nach der Zusammenführung (`-j 2`, `--def anlassNachAnmeldung48`, `~/scratch/mut/gmbhg-p3/m45b`):** 1 Mutant, ungültig (die Definition reicht nur weiter). Drei Handmutanten (`~/scratch/mut/gmbhg-p3/hand45b`), alle von `anmeldung48_feiertag` getötet: Ausgangstag statt Anmeldung verglichen; Frist ab der Anmeldung statt ab dem Ausgangstag; Rechtzeitigkeit verneint. `minderheit48_wie_37` ist ein Allsatz über `minderheitErreicht48` und `Generalversammlung34.minderheit37`; der ganze Lauf oben lief vor diesen beiden Sätzen.
* **Sätze ohne brechenden Mutanten:** `anmeldung47_naechste` (die Hand-Mutanten töten ihn) und `jahresfrist48_ausgeschlossen` (Allsatz; die Mutanten von `minderheitsklage48` töten die Beispielsätze).

## Nicht modelliert

Alle Stellen der §§ 45 bis 48 sind modelliert. Nicht gerechnet sind: der Inhalt des Eides und die Verschwiegenheit (§ 45 Abs 6), die Listen nach Abs 3 Satz 2 (ob eine Verordnung besteht), die Höhe der Entlohnung und der Sicherheit (Ermessen), die Verteilung der Kosten nach den Ergebnissen der Revision (§ 47 Abs 4, Ermessen), die Durchsetzung nach § 19 AußStrG (RS0007246), die Parteistellung der Minderheit (RS0060395) und das Fehlen eines Kurators (RS0060400), die Rechtzeitigkeit nach § 38 Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46, 47, 48 GmbHG, OGH RS0060367, RS0060376, RS0006929, RS0007298, RS0059633 | `zehntel45_wie_30b`, `minderheitsklage48_geschaeftsfuehrer`, `frist48_beispiele`

namespace AustrianLawLean.GmbHG.Minderheitsrechte45

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.GmbHG.Beschlussanfechtung41 (Sicht41 sicherheitAnordenbar42 folgeNichterlag42 haftungUngegruendet42 restschuld42)

/-! ## Die Minderheit (§ 45 Abs 1, § 48 Abs 1) -/

/-- Der Nennbetrag von 700 000 Euro in Cent (§ 45 Abs 1 Satz 1, § 48 Abs 1). -/
def nennbetrag45 : Nat := 70000000

/-- **§ 45 Abs 1 Satz 1:** Erreichen die Stammeinlagen der Antragsteller (zusammen, in Cent) den zehnten Teil des Stammkapitals oder den Nennbetrag von 700 000 Euro? ‚erreichen‘ heißt: gleich viel genügt; der zehnte Teil als Kreuzmultiplikation (`stammkapital ≤ 10 · stammeinlagen`, ohne Rundung). Kein Stammkapital oder Stammeinlagen über dem Stammkapital: unmögliche Eingabe, `none`.
    * @key p45/abs1/satz1 -/
def minderheitErreicht45 (stammeinlagen stammkapital : Nat) : Option Bool :=
  if stammkapital = 0 || stammkapital < stammeinlagen then none
  else some (decide (stammkapital ≤ 10 * stammeinlagen) || decide (nennbetrag45 ≤ stammeinlagen))

/-- **§ 48 Abs 1 (Minderheit):** Wie § 45 Abs 1, dazu ‚den im Gesellschaftsvertrag festgesetzten geringeren Betrag‘ (`none`: der Vertrag setzt keinen fest). Ein Vertragsbetrag, der nicht geringer ist, ändert nichts (`hoeherer_betrag_unerheblich48`). `none` wie dort; ebenso ein Vertragsbetrag von null Euro (kein ‚Betrag‘ einer Minderheit; sonst erreichten auch Einlagen von null Euro die Minderheit, `minderheit48_vertrag_null`).
    * @key p48/abs1 -/
def minderheitErreicht48 (stammeinlagen stammkapital : Nat) (betragImVertrag : Option Nat) : Option Bool :=
  match minderheitErreicht45 stammeinlagen stammkapital with
  | none => none
  | some m =>
    if betragImVertrag = some 0 then none else some (m || match betragImVertrag with
      | some b => decide (b ≤ stammeinlagen)
      | none => false)

/-! ## Sonderprüfung (§ 45) -/

/-- Wie die Gesellschafter über den Antrag auf Bestellung von Revisoren beschlossen haben. -/
inductive Beschluss45 where
  /-- Der Antrag wurde abgelehnt. -/
  | abgelehnt
  /-- Eine Prüfung wurde beschlossen, aber kein bestimmter Revisor bestellt (OGH RS0060367). -/
  | pruefungOhneBestellung
  /-- Ein Revisor wurde bestellt; `befangenOderBedenken`: ob Gründe der Befangenheit oder begründete Bedenken gegen die Auswahl bestehen (Wertung, OGH RS0060367, RS0049401). -/
  | bestelltMitBedenken (befangenOderBedenken : Wertung)
  /-- Ein Revisor wurde bestellt, Bedenken sind nicht geltend gemacht. -/
  | bestellt
  /-- Es gibt keinen Beschluss über den Antrag. -/
  | keinBeschluss
  deriving DecidableEq, Repr

/-- **§ 45 Abs 1 Satz 1 (‚abgelehnt‘, zwei Sichten):** Ist der Antrag durch Beschluss der Gesellschafter abgelehnt worden? Nach dem Wortlaut nur die Ablehnung; ob ein Prüfungsbeschluss ohne Bestellung eine Ablehnung ist, entscheidet er nicht (`offen`). Nach OGH RS0060367 »gilt als Ablehnung« der bloße Prüfungsbeschluss ohne Bestellung, ebenso die Bestellung einer befangenen Person (Scheinrevision; nach RS0049401 begründete Bedenken gegen die Auswahl): `ja` bzw. die Wertung. Eine Bestellung ohne Bedenken und kein Beschluss sind keine Ablehnung (`nein`, Tatsache).
    * @key p45/abs1/satz1 -/
def abgelehnt45 (s : Sicht41) : Beschluss45 → Wertung
  | .abgelehnt => .ja
  | .pruefungOhneBestellung => match s with | .wortlaut => .offen | .rechtsprechung => .ja
  | .bestelltMitBedenken w => match s with | .wortlaut => .nein | .rechtsprechung => w
  | .bestellt => .nein
  | .keinBeschluss => .nein

/-- Was geprüft werden soll. -/
inductive Pruefgegenstand45 where
  /-- Der letzte Jahresabschluss (Wortlaut). -/
  | letzterJahresabschluss
  /-- Ein Geschäftsführungsvorgang; ob er aus dem abgelaufenen Geschäftsjahr stammt (Tatsache), von bestimmter Art ist und die finanzielle Lage oder ihre Schilderung in der Bilanz beeinflussen konnte (Wertungen). -/
  | geschaeftsfuehrungsvorgang (ausDemAbgelaufenenGeschaeftsjahr : Bool) (bestimmteArt finanzielleLageBeeinflusst : Wertung)
  /-- Die Kontrolle der Geschäftsführung im Allgemeinen. -/
  | allgemeineKontrolle
  deriving DecidableEq, Repr

/-- **§ 45 Abs 1 Satz 1 (Gegenstand, zwei Sichten):** Ist der Gegenstand der Prüfung zulässig (`besteht`)? Der Wortlaut nennt nur die ‚Prüfung des letzten Jahresabschlusses‘; anderes regelt er nicht. Nach OGH RS0060376 können »auch bestimmte Geschäftsführungsvorgänge in die Sonderprüfung einbezogen werden, sofern sie nur die finanzielle Lage der Gesellschaft oder ihre Schilderung in der Bilanz zu beeinflussen vermochten«, aber »nur Geschäftsführungsvorgänge aus dem abgelaufenen Geschäftsjahr« (ebenso RS0060380); nach RS0060372 dürfen Sonderprüfer »nicht generell mit der Kontrolle der Geschäftsführung beauftragt werden« (`ausgeschlossen`). Bestimmte Art und Einfluss auf die finanzielle Lage sind notwendig: fehlt eines, `ausgeschlossen`.
    * @key p45/abs1/satz1 -/
def gegenstand45 (s : Sicht41) : Pruefgegenstand45 → Ausgang
  | .letzterJahresabschluss => .besteht
  | .geschaeftsfuehrungsvorgang j a f =>
      match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung =>
          if !j then .ausgeschlossen
          else match Wertung.und a f with
            | .ja => .besteht
            | .nein => .ausgeschlossen
            | .offen => .offen
  | .allgemeineKontrolle => match s with | .wortlaut => .nichtGeregelt | .rechtsprechung => .ausgeschlossen

/-- **§ 45 Abs 1 Satz 1 und 2:** Kann das Handelsgericht des Sitzes Revisoren bestellen? Satz 1 gibt die Befugnis (‚kann … bestellen‘) auf Antrag der Minderheit (`minderheitErreicht45`), wenn der Antrag durch Beschluss abgelehnt worden ist (`abgelehnt45`) und der Gegenstand zulässig ist (`gegenstand45`). Satz 2: ‚nur …, wenn glaubhaft gemacht wird‘, dass Unredlichkeiten oder grobe Verletzungen des Gesetzes oder des Gesellschaftsvertrages stattgefunden haben: notwendige Bedingung, fehlt sie feststehend, `ausgeschlossen` (ebenso ein ausgeschlossener Gegenstand), auch wenn anderes offen ist. Fehlt feststehend die Minderheit, die Ablehnung oder ein geregelter Gegenstand, ‚nicht geregelt‘. Sind alle Voraussetzungen erfüllt, `besteht` (die Befugnis gibt Satz 1 ausdrücklich); sonst `offen`. `none` wie in `minderheitErreicht45`.
    * @key p45/abs1/satz1
    * @key p45/abs1/satz2 -/
def bestellung45 (s : Sicht41) (b : Beschluss45) (g : Pruefgegenstand45) (stammeinlagen stammkapital : Nat) (glaubhaftGemacht : Wertung) : Option Ausgang :=
  match minderheitErreicht45 stammeinlagen stammkapital with
  | none => none
  | some m =>
      let ab := abgelehnt45 s b
      let ge := gegenstand45 s g
      if glaubhaftGemacht = .nein || ge = .ausgeschlossen then some .ausgeschlossen
      else if !m || ab = .nein || ge = .nichtGeregelt then some .nichtGeregelt
      else if glaubhaftGemacht = .ja && ab = .ja && ge = .besteht then some .besteht
      else some .offen

/-- Liegt der Tag `tag` in einem Zeitraum vom Tag `beginn` bis zum Tag `ende` (`none`: dauert an)? Vor dem Beginn und nach dem Ende `nein`, dazwischen `ja`; am Tag des Beginns und am Tag des Endes `offen` (ob eine Handlung an diesem Tag davor oder danach liegt, ist nicht bekannt). Ein Ende vor dem Beginn ist eine unmögliche Eingabe: `none`.
    * Keine Stelle des Gesetzes; Baustein für § 45 Abs 2 und § 48 Abs 3. -/
def waehrend45 (beginn : Datum) (ende : Option Datum) (tag : Datum) : Option Wertung :=
  let b := beginn.toTag
  let t := tag.toTag
  match ende with
  | some e =>
      if e.toTag < b then none
      else if t < b || e.toTag < t then some .nein
      else if t = b || t = e.toTag then some .offen
      else some .ja
  | none => if t < b then some .nein else if t = b then some .offen else some .ja

/-- **§ 45 Abs 2:** Die betreffenden Gesellschafter (die Antragsteller) können während der Dauer der Revision ihre Geschäftsanteile ohne Zustimmung der Gesellschaft nicht veräußern: Veräußerung `ausgeschlossen` während der Revision (`waehrend45`); mit Zustimmung, außerhalb der Revision oder für andere Gesellschafter regelt der Absatz nichts. Beginn und Ende der Revision sind Eingaben (der Text sagt nicht, ob die Bestellung oder der Eid beginnt und ob die Vorlage des Berichts endet). `none` wie in `waehrend45`.
    * @key p45/abs2 -/
def veraeusserung45 (betroffen : Bool) (beginn : Datum) (ende : Option Datum) (tag : Datum) (zustimmungDerGesellschaft : Bool) : Option Ausgang :=
  match waehrend45 beginn ende tag with
  | none => none
  | some w => if !betroffen || zustimmungDerGesellschaft then some .nichtGeregelt else some (ausschlussWenn w)

/-- **§ 45 Abs 3 Satz 1 und 2:** Entspricht die Auswahl dem Text? Das Gericht bestellt je nach Lage des Falles einen oder mehrere Revisoren (mindestens einer; die Zahl ist Ermessen); sie sind aus Listen zu wählen, die eine Verordnung feststellt (ob eine solche Verordnung erlassen ist, ist hier nicht geprüft; Eingabe). Eine Tatfrage, keine Rechtsfolge.
    * @key p45/abs3/satz1
    * @key p45/abs3/satz2 -/
def auswahlEntspricht45 (anzahl : Nat) (alleAusDenListen : Bool) : Bool :=
  decide (1 ≤ anzahl) && alleAusDenListen

/-- Ein Organ, das vor der Bestellung zu hören ist. -/
inductive Organ45 where
  | geschaeftsfuehrer
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 45 Abs 4:** Wer vor der Bestellung zu hören ist: die Geschäftsführer und, wenn einer besteht, der Aufsichtsrat. Eine Ordnungsvorschrift; nach OGH RS0006929 ist das Recht auf Anhörung des Geschäftsführers »ausschließlich im Interesse der Gesellschaft normiert«.
    * @key p45/abs4 -/
def anzuhoeren45 (aufsichtsratBesteht : Bool) : List Organ45 :=
  if aufsichtsratBesteht then [.geschaeftsfuehrer, .aufsichtsrat] else [.geschaeftsfuehrer]

/-- **§ 45 Abs 4:** Wer nicht gehört wurde (eine Liste, kein Ausschluss: der Text nennt keine Folge).
    * @key p45/abs4 -/
def nichtGehoert45 (aufsichtsratBesteht : Bool) (gehoert : List Organ45) : List Organ45 :=
  (anzuhoeren45 aufsichtsratBesteht).filter (fun o => !gehoert.contains o)

/-- Wer im Verfahren über die Bestellung beteiligt sein will. -/
inductive Beteiligter45 where
  | gesellschaft
  | antragsteller
  | andererGesellschafter
  | geschaeftsfuehrer
  deriving DecidableEq, Repr

/-- **OGH RS0006929 (Rechtsmittel im Verfahren nach § 45):** »nur der Gesellschaft und dem antragstellenden Gesellschafter« kommt Beteiligtenstellung und Rechtsmittelbefugnis zu, »nicht aber etwa sonstigen Gesellschaftern und auch nicht dem Geschäftsführer«. Der Wortlaut regelt das nicht (‚nicht geregelt‘).
    * @key p45/abs4 -/
def rechtsmittelbefugt45 (s : Sicht41) (b : Beteiligter45) : Ausgang :=
  match s, b with
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .gesellschaft => .besteht
  | .rechtsprechung, .antragsteller => .besteht
  | .rechtsprechung, _ => .ausgeschlossen

/-- Wie der Verweis ‚(§ 42, Absatz 3)‘ in § 45 Abs 5 gelesen wird (Lesart, keine Voreinstellung). -/
inductive Verweis45 where
  /-- Nur Satz 2 (Frist zum Erlag, Eid, Folgen des Nichterlags). -/
  | nurVerfahren
  /-- Der ganze Absatz, auch der ‚der Gesellschaft drohende Nachteil‘ des Satzes 1. -/
  | ganzerAbsatz
  deriving DecidableEq, Repr

/-- **§ 45 Abs 5 (eine Lesart):** Kann das Gericht die Bestellung von einer Sicherheitsleistung abhängig machen? ‚Auf Verlangen‘ nach freiem Ermessen (Befugnis `besteht`); ohne Verlangen ‚nicht geregelt‘. Liest man den Verweis auf § 42 Abs 3 als ganzen Absatz, kommt der drohende Nachteil dazu (`Beschlussanfechtung41.sicherheitAnordenbar42`).
    * @key p45/abs5 -/
def sicherheitNach45 (v : Verweis45) (verlangt : Bool) (drohenderNachteil : Wertung) : Ausgang :=
  match v with
  | .nurVerfahren => if verlangt then .besteht else .nichtGeregelt
  | .ganzerAbsatz => sicherheitAnordenbar42 verlangt drohenderNachteil

/-- **§ 45 Abs 5 (offene Lesart):** Gehen beide Lesarten gleich aus, deren Ergebnis; sonst `offen` (nur wenn der Nachteil nicht feststeht).
    * @key p45/abs5 -/
def sicherheit45 (verlangt : Bool) (drohenderNachteil : Wertung) : Ausgang :=
  let a := sicherheitNach45 .nurVerfahren verlangt drohenderNachteil
  let b := sicherheitNach45 .ganzerAbsatz verlangt drohenderNachteil
  if a = b then a else .offen

/-- **§ 45 Abs 5 mit § 42 Abs 3 Satz 2:** Die Folgen des Nichterlags nach den Vorschriften der ZPO über die Sicherheitsleistung für Prozesskosten, wie für die Anfechtungsklage (`Beschlussanfechtung41.folgeNichterlag42`, § 60 ZPO; die ‚Klage‘ dort ist hier sinngemäß der Antrag).
    * @key p45/abs5 -/
def folgeNichterlag45 (k : Fristkalender) (st : ZPO.Sicherheitsleistung56.Stand60) : ZPO.Sicherheitsleistung56.Folge60 :=
  folgeNichterlag42 k st

/-- **§ 45 Abs 6:** Haben die Revisoren den Eid vor Antritt ihres Amtes geleistet? Vor dem Tag des Amtsantritts `ja`, am selben Tag `offen` (Reihenfolge unbekannt), danach oder ohne Eid `nein`. Ohne Amtsantritt stellt sich die Frage nicht (`none`). Eine Tatfrage: Der Text nennt keine Folge des fehlenden Eides.
    * @key p45/abs6 -/
def eidVorAmtsantritt45 (eid amtsantritt : Option Datum) : Option Wertung :=
  match amtsantritt, eid with
  | none, _ => none
  | some _, none => some .nein
  | some a, some e =>
      if e.toTag < a.toTag then some .ja else if e.toTag = a.toTag then some .offen else some .nein

/-! ## Rechte der Revisoren (§ 46) -/

/-- Von wem Auskünfte verlangt werden. -/
inductive Auskunftsperson46 where
  | geschaeftsfuehrer
  | aufsichtsratsmitglied
  | angestellterMitDerRechnungsfuehrung
  | andererAngestellter
  | dritter
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Satz 1:** Die Personen, von denen die Revisoren Auskünfte und Erläuterungen verlangen können: die Geschäftsführer, die Mitglieder des Aufsichtsrates und jeder mit der Rechnungsführung betraute Angestellte.
    * @key p46/abs1/satz1 -/
def auskunftsperson46 : Auskunftsperson46 → Bool
  | .geschaeftsfuehrer | .aufsichtsratsmitglied | .angestellterMitDerRechnungsfuehrung => true
  | .andererAngestellter | .dritter => false

/-- Was der Prüfer tun will. -/
inductive Befugnis46 where
  /-- Einsicht in die Bücher, Schriften, Rechnungsbelege und Inventare. -/
  | einsicht
  /-- Auskünfte und Erläuterungen zur Feststellung der Richtigkeit des letzten Jahresabschlusses. -/
  | auskunft (p : Auskunftsperson46)
  /-- Untersuchung der Gesellschaftskassa und der Bestände an Effekten, Schulddokumenten und Waren. -/
  | untersuchung
  | andere
  deriving DecidableEq, Repr

/-- Wer prüft. -/
inductive Pruefer46 where
  /-- Ein vom Gericht nach § 45 bestellter Revisor. -/
  | gerichtlichBestellt
  /-- Ein durch Gesellschafterbeschluss oder Vereinbarung zur Vermeidung der gerichtlichen Bestellung bestellter Prüfer (OGH RS0007298). -/
  | durchBeschlussOderVereinbarung
  | anderer
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Satz 1 (zwei Sichten):** Hat der Prüfer das Recht? Der gerichtlich bestellte Revisor: Einsicht, Auskunft von den genannten Personen und Untersuchung `besteht`; anderes regelt der Satz nicht. Nach OGH RS0007298 sind einem durch Beschluss oder Vereinbarung bestellten Prüfer »grundsätzlich die dem Revisor gem § 46 Abs 1 GmbHG zustehenden Rechte einzuräumen«; nach dem Wortlaut regelt § 46 ihn nicht.
    * @key p46/abs1/satz1 -/
def rechtDesPruefers46 (s : Sicht41) (p : Pruefer46) (b : Befugnis46) : Ausgang :=
  let r : Ausgang := match b with
    | .einsicht | .untersuchung => .besteht
    | .auskunft q => if auskunftsperson46 q then .besteht else .nichtGeregelt
    | .andere => .nichtGeregelt
  match p, s with
  | .gerichtlichBestellt, _ => r
  | .durchBeschlussOderVereinbarung, .rechtsprechung => r
  | _, _ => .nichtGeregelt

/-- **§ 46 Abs 1 Satz 2:** Die verlangten Aufklärungen und Auskünfte müssen von den dazu Aufgeforderten ohne Verzug genau und wahrheitsgemäß gegeben werden: Pflicht `besteht` für eine aufgeforderte Person, von der nach Satz 1 Auskunft verlangt werden kann; sonst ‚nicht geregelt‘. ‚Ohne Verzug‘ ist keine Zahl.
    * @key p46/abs1/satz2 -/
def auskunftspflicht46 (p : Auskunftsperson46) (aufgefordert : Bool) : Ausgang :=
  if aufgefordert && auskunftsperson46 p then .besteht else .nichtGeregelt

/-- **§ 46 Abs 1 Satz 3:** Der Aufsichtsrat ist der Revision beizuziehen: Pflicht `besteht`, wenn einer besteht; sonst ‚nicht geregelt‘.
    * @key p46/abs1/satz3 -/
def beiziehung46 (aufsichtsratBesteht : Bool) : Ausgang :=
  if aufsichtsratBesteht then .besteht else .nichtGeregelt

/-- **§ 46 Abs 1 Satz 4:** Das Gericht ‚kann nach seinem Ermessen‘ die Zuziehung eines oder mehrerer der Gesuchsteller gestatten: Befugnis `besteht` für mindestens einen und höchstens alle Gesuchsteller; ohne Zuziehung ‚nicht geregelt‘. Mehr Zugezogene als Gesuchsteller: `none`.
    * @key p46/abs1/satz4 -/
def zuziehung46 (gesuchsteller zugezogene : Nat) : Option Ausgang :=
  if gesuchsteller < zugezogene then none
  else if zugezogene = 0 then some .nichtGeregelt
  else some .besteht

/-- Woher eine Vergütung kommt. -/
inductive Verguetung46 where
  /-- Die vom Handelsgericht bestimmte Entlohnung. -/
  | vomHandelsgerichtBestimmt
  /-- Jede andere Vergütung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 46 Abs 2:** Die Entlohnung bestimmt das Handelsgericht (`besteht`); die Revisoren ‚dürfen keine andere wie immer geartete Vergütung annehmen‘ (`ausgeschlossen`).
    * @key p46/abs2 -/
def verguetung46 : Verguetung46 → Ausgang
  | .vomHandelsgerichtBestimmt => .besteht
  | .andere => .ausgeschlossen

/-! ## Bericht und Folgen (§ 47) -/

/-- Was der Bericht angeben muss. -/
inductive Angabe47 where
  /-- Ob alle Wünsche der Revisoren in Beziehung auf die Vornahme der Revision erfüllt worden sind. -/
  | wuensche
  /-- Ob der letzte Jahresabschluss ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage vermittelt. -/
  | getreuesBild
  deriving DecidableEq, Repr

/-- Der Bericht der Revisoren (Tatsachen ohne Voreinstellung). -/
structure Bericht47 where
  wuenscheAngegeben : Bool
  getreuesBildAngegeben : Bool
  deriving DecidableEq, Repr

/-- **§ 47 Abs 1:** Was im Bericht fehlt (eine Liste; der Text nennt keine Folge).
    * @key p47/abs1 -/
def fehlendeAngaben47 (b : Bericht47) : List Angabe47 :=
  (if b.wuenscheAngegeben then [] else [.wuensche]) ++ (if b.getreuesBildAngegeben then [] else [.getreuesBild])

/-- **§ 47 Abs 1:** Wem der Bericht unverzüglich vorzulegen ist: den Geschäftsführern und dem Aufsichtsrat, wenn einer besteht (‚unverzüglich‘ ist keine Zahl).
    * @key p47/abs1 -/
def vorzulegenAn47 (aufsichtsratBesteht : Bool) : List Organ45 :=
  anzuhoeren45 aufsichtsratBesteht

/-- **§ 47 Abs 2:** Die Antragsteller haben das Recht, im Geschäftslokal in den Bericht Einsicht zu nehmen: `besteht` für Antragsteller im Geschäftslokal; sonst ‚nicht geregelt‘.
    * @key p47/abs2 -/
def einsicht47 (istAntragsteller imGeschaeftslokal : Bool) : Ausgang :=
  if istAntragsteller && imGeschaeftslokal then .besteht else .nichtGeregelt

/-- **§ 47 Abs 3 Satz 1:** Ist der Bericht bei der Berufung der ‚nächsten‘ Generalversammlung zur Beschlussfassung angemeldet? `berufungen`: die Tage der Berufungen. Dieselbe Frage wie beim Bericht des § 32 an die nächste Generalversammlung, gerechnet mit `Aufsichtsrat30k.berichtRechtzeitig32`: die erste Berufung ab dem Tag der Vorlage `ja`; gab es am Tag der Vorlage eine Berufung, ist die nächste danach `offen`; später `nein`; eine Anmeldung an einem Tag ohne Berufung oder vor der Vorlage ist unmöglich (`none`).
    * @key p47/abs3/satz1 -/
def anmeldungRechtzeitig47 (vorlage anmeldung : Datum) (berufungen : List Datum) : Option Wertung :=
  Aufsichtsrat30k.berichtRechtzeitig32 vorlage anmeldung berufungen

/-- Was in der Versammlung zu geschehen hat (§ 47 Abs 3 Satz 2 bis 4). -/
inductive Schritt47 where
  /-- Satz 2: vollinhaltliches Verlesen des Revisionsberichts. -/
  | verlesen
  /-- Satz 3: Erklärung der Geschäftsführer und des Aufsichtsrats über das Resultat und die eingeleiteten Schritte. -/
  | erklaerungDerOrgane
  /-- Satz 4: Bericht des Aufsichtsrats über die der Gesellschaft etwa zustehenden Ersatzansprüche. -/
  | berichtUeberErsatzansprueche
  deriving DecidableEq, Repr

/-- Die Versammlung (Tatsachen ohne Voreinstellung). -/
structure Versammlung47 where
  vollinhaltlichVerlesen : Bool
  organeHabenSichErklaert : Bool
  aufsichtsratHatUeberErsatzanspruecheBerichtet : Bool
  deriving DecidableEq, Repr

/-- **§ 47 Abs 3 Satz 2 bis 4:** Welche Schritte fehlen: das Verlesen, die Erklärungen der Organe und, wenn ein Aufsichtsrat besteht, sein Bericht über die Ersatzansprüche (Satz 4 ‚liegt es dem Aufsichtsrate ob‘). Eine Liste; der Text nennt keine Folge (die Ersatzansprüche selbst rechnen `Haftung25.ersatzpflicht25` und `Aufsichtsrat30k.ersatzpflicht33`).
    * @key p47/abs3/satz2
    * @key p47/abs3/satz3
    * @key p47/abs3/satz4 -/
def fehlendeSchritte47 (aufsichtsratBesteht : Bool) (v : Versammlung47) : List Schritt47 :=
  (if v.vollinhaltlichVerlesen then [] else [.verlesen]) ++
  (if v.organeHabenSichErklaert then [] else [.erklaerungDerOrgane]) ++
  (if aufsichtsratBesteht && !v.aufsichtsratHatUeberErsatzanspruecheBerichtet then [.berichtUeberErsatzansprueche] else [])

/-- **§ 47 Abs 3 Satz 5:** Ergibt sich aus dem Bericht eine grobe Verletzung des Gesetzes oder des Gesellschaftsvertrages, muss die Generalversammlung unverzüglich einberufen werden: Pflicht `besteht` (Wertung); sonst ‚nicht geregelt‘.
    * @key p47/abs3/satz5 -/
def einberufungspflicht47 (grobeVerletzungErgibtSich : Wertung) : Ausgang :=
  folgeWenn grobeVerletzungErgibtSich

/-- **§ 47 Abs 4 (wer entscheidet):** Das Gericht entscheidet über die Kosten, ‚wenn eine andere Einigung unter den Beteiligten nicht erfolgt‘: `besteht` ohne Einigung; mit Einigung entscheidet es nicht (‚nicht geregelt‘).
    * @key p47/abs4 -/
def kostenentscheidung47 (andereEinigung : Bool) : Ausgang :=
  if andereEinigung then .nichtGeregelt else .besteht

/-- Wie die Kosten getragen werden (§ 47 Abs 4). -/
inductive Kostentragung47 where
  | gesuchsteller
  | gesellschaft
  | verhaeltnismaessigVerteilt
  deriving DecidableEq, Repr

/-- **§ 47 Abs 4 (die drei Möglichkeiten):** Die Kosten trägt der Gesuchsteller, die Gesellschaft, oder sie werden verhältnismäßig verteilt (Beträge in Cent; welche Möglichkeit, entscheidet das Gericht je nach den Ergebnissen, Ermessen). Die beiden Anteile müssen die Kosten genau ergeben, sonst (oder bei Kosten null) `none`.
    * @key p47/abs4 -/
def kostentragung47 (kosten gesuchsteller gesellschaft : Nat) : Option Kostentragung47 :=
  if kosten = 0 || gesuchsteller + gesellschaft != kosten then none
  else if gesellschaft = 0 then some .gesuchsteller
  else if gesuchsteller = 0 then some .gesellschaft
  else some .verhaeltnismaessigVerteilt

/-- **§ 47 Abs 5:** Erweist sich der Antrag nach dem Ergebnis der Revision als unbegründet, haften die Antragsteller, denen böse Absicht oder grobe Fahrlässigkeit zur Last fällt, für den Schaden der Gesellschaft persönlich zur ungeteilten Hand: derselbe Baustein wie § 42 Abs 7 (`Beschlussanfechtung41.haftungUngegruendet42`); die ungeteilte Hand rechnet `Beschlussanfechtung41.restschuld42`.
    * @key p47/abs5 -/
def haftungAntragsteller47 (unbegruendet : Bool) (boeseAbsicht grobeFahrlaessigkeit schaden : Wertung) : Ausgang :=
  haftungUngegruendet42 unbegruendet boeseAbsicht grobeFahrlaessigkeit schaden

/-! ## Geltendmachung durch die Minderheit (§ 48) -/

/-- Gegen wen der Anspruch der Gesellschaft geht. -/
inductive Gegner48 where
  | gesellschafter
  | geschaeftsfuehrer
  | aufsichtsratsmitglied
  | andere
  deriving DecidableEq, Repr

/-- Was der Anlass ist (§ 48 Abs 1). -/
inductive Verfolgungsanlass48 where
  /-- Die Verfolgung wurde durch Beschluss der Gesellschafter abgelehnt. -/
  | abgelehnt
  /-- Ein darauf abzielender Antrag wurde nicht zur Beschlussfassung gebracht; ob er rechtzeitig (§ 38 Abs 3) bei den Geschäftsführern angemeldet war, ist eine Wertung; aus den Tagen rechnet sie `anlassNachAnmeldung48` mit `Generalversammlung34.ergaenzungsfrist38`. -/
  | nichtZurBeschlussfassungGebracht (rechtzeitigAngemeldet : Wertung)
  | keiner
  deriving DecidableEq, Repr

/-- **§ 48 Abs 1:** Können die Gesellschafter den Anspruch der Gesellschaft geltend machen? Gegen Gesellschafter, Geschäftsführer und Mitglieder des Aufsichtsrats, durch die Minderheit (`minderheitErreicht48`), wenn die Verfolgung durch Beschluss abgelehnt oder ein rechtzeitig angemeldeter Antrag nicht zur Beschlussfassung gebracht wurde: Befugnis `besteht` (‚können … geltend gemacht werden‘). Gegen andere, ohne Minderheit oder ohne Anlass ‚nicht geregelt‘. Ob der Anspruch besteht, rechnet `minderheitsklage48`. `none` wie in `minderheitErreicht45`.
    * @key p48/abs1 -/
def befugnis48 (g : Gegner48) (stammeinlagen stammkapital : Nat) (betragImVertrag : Option Nat) (a : Verfolgungsanlass48) : Option Ausgang :=
  match minderheitErreicht48 stammeinlagen stammkapital betragImVertrag with
  | none => none
  | some m =>
      if g = .andere || !m then some .nichtGeregelt
      else match a with
        | .abgelehnt => some .besteht
        | .nichtZurBeschlussfassungGebracht r => some (folgeWenn r)
        | .keiner => some .nichtGeregelt

/-- **§ 48 Abs 1 mit § 38 Abs 3:** Der Anlass ‚Antrag nicht zur Beschlussfassung gebracht‘, mit der Rechtzeitigkeit der Anmeldung aus den Tagen: spätestens am dritten Tag nach dem Ausgangstag des § 38 Abs 1 (`Generalversammlung34.ergaenzungsfrist38`, Rahmen offen). Eine Anmeldung vor dem Ausgangstag ist rechtzeitig (der Text nennt nur das späteste Ende).
    * @key p48/abs1 -/
def anlassNachAnmeldung48 (k : Fristkalender) (ausgangstag anmeldung : Datum) : Verfolgungsanlass48 :=
  .nichtZurBeschlussfassungGebracht ((Generalversammlung34.ergaenzungsfrist38 k ausgangstag).rechtzeitig anmeldung.toTag)

/-- **§ 48 Abs 2 (Ende, ein Rahmen):** Ein Jahr ab dem Tag der erfolgten oder vereitelten Beschlussfassung: der Tag, der der Zahl nach dem Beginn entspricht, ein Jahr später (`Datum.plusJahre`, vom 29. Februar auf den 28. Februar; Annahme); fällt er auf einen freien Tag, verschiebt ihn der Rahmen `r`.
    * @key p48/abs2 -/
def fristendeNach48 (r : Regel) (k : Fristkalender) (beschlussfassung : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k beschlussfassung (fun d => Datum.plusJahre d 1)

/-- **§ 48 Abs 2 (Ende, offener Rahmen):** Wie bei § 41 Abs 4 (`Beschlussanfechtung41.fristende41`): Sonntag und Feiertag verschieben nach beiden Rahmen, der Samstag ist zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb `offen`.
    * @key p48/abs2 -/
def fristende48 (k : Fristkalender) (beschlussfassung : Datum) : Ende :=
  let a := fristendeNach48 .abgb903 k beschlussfassung
  let z := fristendeNach48 .art5 k beschlussfassung
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 48 Abs 2:** Ist die Klage am Tag `klage` binnen eines Jahres erhoben? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen. Eine Klage vor der Beschlussfassung: die Frist rechnet nichts (`none`; vor der Beschlussfassung fehlt der Anlass des Abs 1).
    * @key p48/abs2 -/
def klageRechtzeitig48 (k : Fristkalender) (beschlussfassung klage : Datum) : Option Wertung :=
  if klage.toTag < beschlussfassung.toTag then none else some ((fristende48 k beschlussfassung).rechtzeitig klage.toTag)

/-- **§ 48 Abs 1 und 2 mit dem Anspruch (§ 25 bzw. § 33):** Hat die Klage der Minderheit Erfolg? Die Jahresfrist ist notwendig (‚muß binnen eines Jahres … erhoben werden‘): feststehend versäumt `ausgeschlossen`; ebenso, wenn der Anspruch feststehend verjährt ist (für Geschäftsführer `Haftung25.klageRechtzeitig25`, für Aufsichtsratsmitglieder `Aufsichtsrat30k.klageRechtzeitig33`). Rechnet eine der Fristen nichts (Klage vor ihrem Beginn), ‚nicht geregelt‘. Sonst müssen Befugnis (`befugnis48`) und Anspruch (etwa `Haftung25.ersatzpflicht25`, `Aufsichtsrat30k.ersatzpflicht33`) beide bestehen (`Aufsichtsrat30k.beide33`).
    * @key p48/abs1
    * @key p48/abs2 -/
def minderheitsklage48 (befugnis anspruch : Ausgang) (frist verjaehrung : Option Wertung) : Ausgang :=
  match frist, verjaehrung with
  | some .nein, _ => .ausgeschlossen
  | _, some .nein => .ausgeschlossen
  | none, _ => .nichtGeregelt
  | _, none => .nichtGeregelt
  | some f, some v => Aufsichtsrat30k.beide33 (Aufsichtsrat30k.beide33 befugnis anspruch) (folgeWenn (Wertung.und f v))

/-- **OGH RS0059633 (Entlastung):** Kann sich der beklagte Geschäftsführer auf eine Entlastung durch die Mehrheit berufen? Nach dem Rechtssatz nicht auf eine »erst nach der Anmeldung des Anspruches (§ 38 Abs 3 GmbHG) erfolgte Entlastung« (`ausgeschlossen`); Entlastung am Tag der Anmeldung `offen`; zu einer früheren Entlastung sagt der Rechtssatz nichts. Der Wortlaut regelt die Entlastung nicht (‚nicht geregelt‘).
    * @key p48/abs1 -/
def entlastungEinwand48 (s : Sicht41) (anmeldung entlastung : Datum) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
      if anmeldung.toTag < entlastung.toTag then .ausgeschlossen
      else if anmeldung.toTag = entlastung.toTag then .offen
      else .nichtGeregelt

/-- **§ 48 Abs 3:** Während der Dauer des Rechtsstreites ist eine Veräußerung der den Klägern gehörigen Geschäftsanteile ohne Zustimmung der Gesellschaft unstatthaft: dieselbe Rechnung wie § 45 Abs 2 (`veraeusserung45`), mit Beginn und Ende des Rechtsstreits (Eingaben).
    * @key p48/abs3 -/
def veraeusserung48 (klaeger : Bool) (beginnDesRechtsstreits : Datum) (ende : Option Datum) (tag : Datum) (zustimmungDerGesellschaft : Bool) : Option Ausgang :=
  veraeusserung45 klaeger beginnDesRechtsstreits ende tag zustimmungDerGesellschaft

/-- **§ 48 Abs 4:** Dem Beklagten ‚ist auf Antrag wegen der ihm drohenden Nachteile von den Klägern eine … Sicherheit zu leisten‘: Pflicht der Kläger `besteht` bei Antrag und drohenden Nachteilen (Wertung); die Höhe bestimmt das Gericht nach freiem Ermessen. Anders als § 42 Abs 3 (‚kann‘) eine Pflicht; die Rechnung ist dieselbe (`sicherheit48_wie_42`). Frist, Eid und Folgen des Nichterlags nach § 42 Abs 3 Satz 2 (`folgeNichterlag48`).
    * @key p48/abs4 -/
def sicherheitPflicht48 (antrag : Bool) (drohendeNachteile : Wertung) : Ausgang :=
  if antrag then folgeWenn drohendeNachteile else .nichtGeregelt

/-- **§ 48 Abs 4 mit § 42 Abs 3 Satz 2:** Folgen des Nichterlags (`Beschlussanfechtung41.folgeNichterlag42`, § 60 ZPO).
    * @key p48/abs4 -/
def folgeNichterlag48 (k : Fristkalender) (st : ZPO.Sicherheitsleistung56.Stand60) : ZPO.Sicherheitsleistung56.Folge60 :=
  folgeNichterlag42 k st

/-- **§ 48 Abs 5 Satz 1:** Erweist sich die Klage als unbegründet und fällt dem Kläger bei Anstellung der Klage böse Absicht oder grobe Fahrlässigkeit zur Last (Wertungen zum Zeitpunkt der Klage), hat er dem Beklagten den Schaden zu ersetzen: derselbe Baustein wie § 42 Abs 7.
    * @key p48/abs5/satz1 -/
def haftungKlaeger48 (unbegruendet : Bool) (boeseAbsicht grobeFahrlaessigkeit schaden : Wertung) : Ausgang :=
  haftungUngegruendet42 unbegruendet boeseAbsicht grobeFahrlaessigkeit schaden

/-- **§ 48 Abs 5 Satz 2:** Mehrere Kläger haften zur ungeteilten Hand: was der Beklagte von jedem noch verlangen kann (`Beschlussanfechtung41.restschuld42`).
    * @key p48/abs5/satz2 -/
def restschuld48 (schaden : Nat) (geleistet : List Nat) : Option Nat :=
  restschuld42 schaden geleistet

/-! ## Sätze -/

/-- **Grenze ein Zehntel und 700 000 Euro (§ 45 Abs 1 Satz 1):** Stammkapital 35 000 Euro: 3 500 Euro erreichen den zehnten Teil, 3 499,99 Euro nicht. Stammkapital 10 Mio. Euro: 700 000 Euro erreichen den Nennbetrag (unter dem Zehntel von 1 Mio. Euro), 699 999,99 Euro nicht; 1 Mio. Euro erreichen das Zehntel. Unmögliche Eingaben `none`. -/
theorem minderheit45_grenzen :
    minderheitErreicht45 350000 3500000 = some true ∧ minderheitErreicht45 349999 3500000 = some false ∧
    minderheitErreicht45 70000000 1000000000 = some true ∧ minderheitErreicht45 69999999 1000000000 = some false ∧
    minderheitErreicht45 100000000 1000000000 = some true ∧
    minderheitErreicht45 3500001 3500000 = none ∧ minderheitErreicht45 0 0 = none := by decide

/-- **Abgleich mit `GmbHG.Aufsichtsrat30a` (der zehnte Teil, für alle Eingaben unter dem Nennbetrag):** Unter 700 000 Euro erreichen die Stammeinlagen den zehnten Teil nach § 45 Abs 1 genau dann, wenn dieselben Anteile nach § 30b Abs 5 (`Aufsichtsrat30a.gerichtlicheAbberufung30b`, mit wichtigem Grund) zur Abberufung genügen. -/
theorem zehntel45_wie_30b (e k : Nat) (hk : 0 < k) (he : e ≤ k) (hn : e < nennbetrag45) :
    minderheitErreicht45 e k = some true ↔ Aufsichtsrat30a.gerichtlicheAbberufung30b e k .ja = some .besteht := by
  unfold minderheitErreicht45 Aufsichtsrat30a.gerichtlicheAbberufung30b nennbetrag45 at *
  have h1 : (k = 0 || decide (k < e)) = false := by
    have : ¬ k = 0 := by omega
    have : ¬ k < e := by omega
    simp [*]
  have h2 : decide (70000000 ≤ e) = false := by simp; omega
  by_cases h : k ≤ 10 * e
  · simp [h1, h2, h]; rfl
  · simp [h1, h2, h]

/-- **Abweichung von `GmbHG.Aufsichtsrat30a` (der Nennbetrag):** § 30b Abs 5 kennt den Nennbetrag von 700 000 Euro nicht. Stammkapital 10 Mio. Euro: 700 000 Euro genügen nach § 45 Abs 1, nach § 30b Abs 5 nicht (dort ‚nicht geregelt‘); 1 Mio. Euro genügen nach beiden. Die Abweichung folgt aus den verschiedenen Texten. -/
theorem nennbetrag45_abweichung_30b :
    minderheitErreicht45 70000000 1000000000 = some true ∧
    Aufsichtsrat30a.gerichtlicheAbberufung30b 70000000 1000000000 .ja = some .nichtGeregelt ∧
    minderheitErreicht45 100000000 1000000000 = some true ∧
    Aufsichtsrat30a.gerichtlicheAbberufung30b 100000000 1000000000 .ja = some .besteht := by decide

/-- **Satz (§ 48 Abs 1, ohne Vertragsbetrag wie § 45 Abs 1, für alle Eingaben).** -/
theorem minderheit48_ohne_vertrag (e k : Nat) : minderheitErreicht48 e k none = minderheitErreicht45 e k := by
  unfold minderheitErreicht48
  cases minderheitErreicht45 e k with
  | none => rfl
  | some m => simp

/-- **Satz (§ 48 Abs 1, nur ein geringerer Vertragsbetrag zählt, für alle Eingaben):** Ist der Betrag im Gesellschaftsvertrag nicht geringer als der zehnte Teil oder als 700 000 Euro, ändert er nichts. -/
theorem hoeherer_betrag_unerheblich48 (e k b : Nat) (hb : k ≤ 10 * b ∨ nennbetrag45 ≤ b) :
    minderheitErreicht48 e k (some b) = minderheitErreicht45 e k := by
  unfold minderheitErreicht48
  cases h : minderheitErreicht45 e k with
  | none => rfl
  | some m =>
    simp only [Option.some.injEq]
    unfold minderheitErreicht45 at h
    by_cases hv : k = 0 || decide (k < e)
    · simp [hv] at h
    · simp [hv] at h
      subst h
      have hk : k ≠ 0 := by intro hk; simp [hk] at hv
      have hb0 : b ≠ 0 := by unfold nennbetrag45 at hb; omega
      by_cases hbe : b ≤ e
      · unfold nennbetrag45 at hb
        have : k ≤ 10 * e ∨ 70000000 ≤ e := by omega
        rcases this with h3 | h3 <;> simp [h3, hbe, hb0, nennbetrag45]
      · simp [hbe, hb0]

/-- **Grenze (§ 48 Abs 1, geringerer Betrag im Vertrag):** Stammkapital 35 000 Euro, Vertrag 1 000 Euro: 1 000 Euro genügen, 999,99 Euro nicht; ohne Vertragsbetrag genügen 1 000 Euro nicht. -/
theorem minderheit48_vertrag :
    minderheitErreicht48 100000 3500000 (some 100000) = some true ∧ minderheitErreicht48 99999 3500000 (some 100000) = some false ∧
    minderheitErreicht48 100000 3500000 none = some false ∧ minderheitErreicht48 350000 3500000 none = some true := by decide

/-- **Wortlaut und Rechtsprechung (§ 45 Abs 1, ‚abgelehnt‘ und Gegenstand, RS0060367, RS0060376, RS0060372):** Ein Prüfungsbeschluss ohne Bestellung ist nach dem Wortlaut offen, nach der Rechtsprechung eine Ablehnung; ein befangener Revisor nach der Rechtsprechung ebenso. Geschäftsführungsvorgänge aus dem abgelaufenen Geschäftsjahr, bestimmter Art und mit Einfluss auf die finanzielle Lage: nach der Rechtsprechung zulässig, aus einem früheren Jahr ausgeschlossen; die allgemeine Kontrolle ausgeschlossen; der Wortlaut regelt beides nicht. -/
theorem sonderpruefung45_sichten :
    abgelehnt45 .wortlaut .pruefungOhneBestellung = .offen ∧ abgelehnt45 .rechtsprechung .pruefungOhneBestellung = .ja ∧
    abgelehnt45 .wortlaut (.bestelltMitBedenken .ja) = .nein ∧ abgelehnt45 .rechtsprechung (.bestelltMitBedenken .ja) = .ja ∧
    abgelehnt45 .rechtsprechung (.bestelltMitBedenken .offen) = .offen ∧ abgelehnt45 .rechtsprechung .bestellt = .nein ∧
    abgelehnt45 .wortlaut .abgelehnt = .ja ∧ abgelehnt45 .rechtsprechung .keinBeschluss = .nein ∧
    gegenstand45 .wortlaut .letzterJahresabschluss = .besteht ∧
    gegenstand45 .wortlaut (.geschaeftsfuehrungsvorgang true .ja .ja) = .nichtGeregelt ∧
    gegenstand45 .rechtsprechung (.geschaeftsfuehrungsvorgang true .ja .ja) = .besteht ∧
    gegenstand45 .rechtsprechung (.geschaeftsfuehrungsvorgang false .ja .ja) = .ausgeschlossen ∧
    gegenstand45 .rechtsprechung (.geschaeftsfuehrungsvorgang true .nein .ja) = .ausgeschlossen ∧
    gegenstand45 .rechtsprechung (.geschaeftsfuehrungsvorgang true .ja .offen) = .offen ∧
    gegenstand45 .wortlaut .allgemeineKontrolle = .nichtGeregelt ∧
    gegenstand45 .rechtsprechung .allgemeineKontrolle = .ausgeschlossen := by decide

/-- **§ 45 Abs 1 Satz 1 und 2, Bestellung:** Alles erfüllt: `besteht`; nicht glaubhaft gemacht: `ausgeschlossen`, auch wenn die Minderheit fehlt; Minderheit verfehlt um einen Cent: ‚nicht geregelt‘; Glaubhaftmachung offen: `offen`; Prüfungsbeschluss ohne Bestellung: nach dem Wortlaut `offen`, nach der Rechtsprechung `besteht`; Gegenstand aus einem früheren Jahr nach der Rechtsprechung `ausgeschlossen`. -/
theorem bestellung45_beispiele :
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 350000 3500000 .ja = some .besteht ∧
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 350000 3500000 .nein = some .ausgeschlossen ∧
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 349999 3500000 .nein = some .ausgeschlossen ∧
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 349999 3500000 .ja = some .nichtGeregelt ∧
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 350000 3500000 .offen = some .offen ∧
    bestellung45 .wortlaut .pruefungOhneBestellung .letzterJahresabschluss 350000 3500000 .ja = some .offen ∧
    bestellung45 .rechtsprechung .pruefungOhneBestellung .letzterJahresabschluss 350000 3500000 .ja = some .besteht ∧
    bestellung45 .wortlaut .bestellt .letzterJahresabschluss 350000 3500000 .ja = some .nichtGeregelt ∧
    bestellung45 .rechtsprechung .abgelehnt (.geschaeftsfuehrungsvorgang false .ja .ja) 350000 3500000 .ja = some .ausgeschlossen ∧
    bestellung45 .wortlaut .abgelehnt (.geschaeftsfuehrungsvorgang true .ja .ja) 350000 3500000 .ja = some .nichtGeregelt ∧
    bestellung45 .rechtsprechung .abgelehnt .allgemeineKontrolle 350000 3500000 .offen = some .ausgeschlossen ∧
    bestellung45 .wortlaut .abgelehnt .letzterJahresabschluss 350001 350000 .ja = none := by decide

/-- **Satz (§ 45 Abs 1 Satz 2 ist eine notwendige Bedingung, für alle Eingaben):** Ist feststehend nicht glaubhaft gemacht, dass Unredlichkeiten oder grobe Verletzungen stattgefunden haben, ist die Bestellung bei jeder gültigen Eingabe ausgeschlossen. -/
theorem nicht_glaubhaft45 (s : Sicht41) (b : Beschluss45) (g : Pruefgegenstand45) (e k : Nat) (h : minderheitErreicht45 e k ≠ none) :
    bestellung45 s b g e k .nein = some .ausgeschlossen := by
  unfold bestellung45
  cases hm : minderheitErreicht45 e k with
  | none => exact absurd hm h
  | some m => simp

/-- **§ 45 Abs 2 und § 48 Abs 3, Veräußerungssperre:** Revision vom 1. 3. bis 30. 6. 2026: Veräußerung ohne Zustimmung am 15. 4. `ausgeschlossen`, am 1. 3. und am 30. 6. `offen`, am 1. 7. nicht geregelt; mit Zustimmung oder für einen anderen Gesellschafter nicht geregelt; dauert der Rechtsstreit an, ausgeschlossen; Ende vor Beginn unmöglich. -/
theorem veraeusserung45_beispiele :
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 4, 15⟩ false = some .ausgeschlossen ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 3, 1⟩ false = some .offen ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 6, 30⟩ false = some .offen ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 7, 1⟩ false = some .nichtGeregelt ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 2, 28⟩ false = some .nichtGeregelt ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 4, 15⟩ true = some .nichtGeregelt ∧
    veraeusserung45 false ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 4, 15⟩ false = some .nichtGeregelt ∧
    veraeusserung48 true ⟨2026, 3, 1⟩ none ⟨2027, 4, 15⟩ false = some .ausgeschlossen ∧
    veraeusserung48 true ⟨2026, 3, 1⟩ none ⟨2026, 3, 1⟩ false = some .offen ∧
    veraeusserung48 true ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ false = some .nichtGeregelt ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩) ⟨2026, 4, 15⟩ false = none ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ false = some .offen ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 3, 3⟩) ⟨2026, 3, 2⟩ false = some .ausgeschlossen ∧
    veraeusserung45 true ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ false = some .offen := by decide

/-- **§ 45 Abs 3 bis 6:** Auswahl (mindestens ein Revisor aus den Listen); Anhörung der Geschäftsführer und des Aufsichtsrats; Rechtsmittel nach RS0006929; Sicherheit nach beiden Lesarten des Verweises; Eid vor dem Amtsantritt. -/
theorem verfahren45_beispiele :
    auswahlEntspricht45 1 true = true ∧ auswahlEntspricht45 0 true = false ∧ auswahlEntspricht45 2 false = false ∧
    anzuhoeren45 true = [.geschaeftsfuehrer, .aufsichtsrat] ∧ anzuhoeren45 false = [.geschaeftsfuehrer] ∧
    nichtGehoert45 true [.geschaeftsfuehrer] = [.aufsichtsrat] ∧ nichtGehoert45 false [] = [.geschaeftsfuehrer] ∧
    nichtGehoert45 true [.aufsichtsrat, .geschaeftsfuehrer] = [] ∧
    rechtsmittelbefugt45 .rechtsprechung .gesellschaft = .besteht ∧ rechtsmittelbefugt45 .rechtsprechung .antragsteller = .besteht ∧
    rechtsmittelbefugt45 .rechtsprechung .geschaeftsfuehrer = .ausgeschlossen ∧
    rechtsmittelbefugt45 .rechtsprechung .andererGesellschafter = .ausgeschlossen ∧
    rechtsmittelbefugt45 .wortlaut .antragsteller = .nichtGeregelt ∧
    eidVorAmtsantritt45 (some ⟨2026, 5, 3⟩) (some ⟨2026, 5, 4⟩) = some .ja ∧
    eidVorAmtsantritt45 (some ⟨2026, 5, 4⟩) (some ⟨2026, 5, 4⟩) = some .offen ∧
    eidVorAmtsantritt45 (some ⟨2026, 5, 5⟩) (some ⟨2026, 5, 4⟩) = some .nein ∧
    eidVorAmtsantritt45 none (some ⟨2026, 5, 4⟩) = some .nein ∧ eidVorAmtsantritt45 (some ⟨2026, 5, 3⟩) none = none := by decide

/-- **Lesarten (§ 45 Abs 5, Verweis auf § 42 Abs 3):** Mit Verlangen und feststehendem Nachteil: beide `besteht`; ohne Nachteil: nur Verfahren `besteht`, ganzer Absatz ‚nicht geregelt‘, zusammen `offen`; ohne Verlangen nach beiden ‚nicht geregelt‘. Die Folgen des Nichterlags wie bei der Anfechtungsklage. -/
theorem sicherheit45_lesarten :
    sicherheitNach45 .nurVerfahren true .nein = .besteht ∧ sicherheitNach45 .ganzerAbsatz true .nein = .nichtGeregelt ∧
    sicherheit45 true .nein = .offen ∧ sicherheit45 true .ja = .besteht ∧ sicherheit45 true .offen = .offen ∧
    sicherheit45 false .ja = .nichtGeregelt ∧ sicherheitNach45 .ganzerAbsatz true .offen = .offen ∧
    folgeNichterlag45 kalender2026 Beschlussanfechtung41.musterStand42 = .klageGiltAlsZurueckgenommen := by decide

/-- **§ 46:** Rechte des gerichtlich bestellten Revisors; Auskunft nur von den genannten Personen; nach RS0007298 auch für den durch Beschluss bestellten Prüfer; Auskunftspflicht, Beiziehung, Zuziehung (höchstens alle Gesuchsteller), Vergütung. -/
theorem revisoren46_beispiele :
    rechtDesPruefers46 .wortlaut .gerichtlichBestellt .einsicht = .besteht ∧
    rechtDesPruefers46 .wortlaut .gerichtlichBestellt (.auskunft .angestellterMitDerRechnungsfuehrung) = .besteht ∧
    rechtDesPruefers46 .wortlaut .gerichtlichBestellt (.auskunft .andererAngestellter) = .nichtGeregelt ∧
    rechtDesPruefers46 .wortlaut .gerichtlichBestellt .untersuchung = .besteht ∧
    rechtDesPruefers46 .wortlaut .gerichtlichBestellt .andere = .nichtGeregelt ∧
    rechtDesPruefers46 .wortlaut .durchBeschlussOderVereinbarung .einsicht = .nichtGeregelt ∧
    rechtDesPruefers46 .rechtsprechung .durchBeschlussOderVereinbarung .einsicht = .besteht ∧
    rechtDesPruefers46 .rechtsprechung .anderer .einsicht = .nichtGeregelt ∧
    auskunftspflicht46 .geschaeftsfuehrer true = .besteht ∧ auskunftspflicht46 .geschaeftsfuehrer false = .nichtGeregelt ∧
    auskunftspflicht46 .aufsichtsratsmitglied true = .besteht ∧ auskunftspflicht46 .dritter true = .nichtGeregelt ∧
    beiziehung46 true = .besteht ∧ beiziehung46 false = .nichtGeregelt ∧
    zuziehung46 3 3 = some .besteht ∧ zuziehung46 3 4 = none ∧ zuziehung46 3 0 = some .nichtGeregelt ∧ zuziehung46 3 1 = some .besteht ∧
    verguetung46 .vomHandelsgerichtBestimmt = .besteht ∧ verguetung46 .andere = .ausgeschlossen := by decide

/-- **§ 47:** Fehlende Angaben im Bericht; Vorlage an Geschäftsführer und Aufsichtsrat; Einsicht im Geschäftslokal; fehlende Schritte in der Versammlung (der Bericht über Ersatzansprüche nur mit Aufsichtsrat); Einberufung bei grober Verletzung; Kosten. -/
theorem bericht47_beispiele :
    fehlendeAngaben47 ⟨true, false⟩ = [.getreuesBild] ∧ fehlendeAngaben47 ⟨false, true⟩ = [.wuensche] ∧
    fehlendeAngaben47 ⟨true, true⟩ = [] ∧
    vorzulegenAn47 true = [.geschaeftsfuehrer, .aufsichtsrat] ∧ vorzulegenAn47 false = [.geschaeftsfuehrer] ∧
    einsicht47 true true = .besteht ∧ einsicht47 true false = .nichtGeregelt ∧ einsicht47 false true = .nichtGeregelt ∧
    fehlendeSchritte47 true ⟨true, true, false⟩ = [.berichtUeberErsatzansprueche] ∧
    fehlendeSchritte47 false ⟨true, true, false⟩ = [] ∧
    fehlendeSchritte47 true ⟨false, false, true⟩ = [.verlesen, .erklaerungDerOrgane] ∧
    einberufungspflicht47 .ja = .besteht ∧ einberufungspflicht47 .offen = .offen ∧ einberufungspflicht47 .nein = .nichtGeregelt ∧
    kostenentscheidung47 false = .besteht ∧ kostenentscheidung47 true = .nichtGeregelt ∧
    kostentragung47 100000 100000 0 = some .gesuchsteller ∧ kostentragung47 100000 0 100000 = some .gesellschaft ∧
    kostentragung47 100000 30000 70000 = some .verhaeltnismaessigVerteilt ∧ kostentragung47 100000 30000 69999 = none ∧
    kostentragung47 0 0 0 = none := by decide

/-- **§ 47 Abs 3 Satz 1, die nächste Berufung:** Vorlage am 10. 3. 2027, Berufungen am 2. 4. und 1. 10. 2027: Anmeldung im April `ja`, im Oktober `nein`; gab es am 10. 3. eine Berufung, ist sie `ja` und die im April `offen`; an einem Tag ohne Berufung `none`. -/
theorem anmeldung47_naechste :
    anmeldungRechtzeitig47 ⟨2027, 3, 10⟩ ⟨2027, 4, 2⟩ [⟨2027, 4, 2⟩, ⟨2027, 10, 1⟩] = some .ja ∧
    anmeldungRechtzeitig47 ⟨2027, 3, 10⟩ ⟨2027, 10, 1⟩ [⟨2027, 4, 2⟩, ⟨2027, 10, 1⟩] = some .nein ∧
    anmeldungRechtzeitig47 ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ [⟨2027, 3, 10⟩, ⟨2027, 4, 2⟩] = some .ja ∧
    anmeldungRechtzeitig47 ⟨2027, 3, 10⟩ ⟨2027, 4, 2⟩ [⟨2027, 3, 10⟩, ⟨2027, 4, 2⟩] = some .offen ∧
    anmeldungRechtzeitig47 ⟨2027, 3, 10⟩ ⟨2027, 4, 3⟩ [⟨2027, 4, 2⟩] = none := by decide

/-- **Satz (§ 47 Abs 5 und § 48 Abs 5 rechnen wie § 42 Abs 7, für alle Eingaben):** Ausgewiesen: dieselbe Rechnung; die Unterschiede liegen im Geschädigten (Gesellschaft bzw. Beklagter) und im Zeitpunkt der Wertungen (§ 48 Abs 5: bei Anstellung der Klage). -/
theorem haftung47_48_wie_42 (u : Bool) (a b c : Wertung) :
    haftungAntragsteller47 u a b c = haftungUngegruendet42 u a b c ∧ haftungKlaeger48 u a b c = haftungUngegruendet42 u a b c := ⟨rfl, rfl⟩

/-- **§ 47 Abs 5, § 48 Abs 5:** Unbegründet mit grober Fahrlässigkeit und Schaden: Haftung; leichte Fahrlässigkeit nicht geregelt; begründet nichts; ungeteilte Hand bei mehreren Klägern. -/
theorem haftung47_48_beispiele :
    haftungAntragsteller47 true .nein .ja .ja = .besteht ∧ haftungAntragsteller47 true .nein .nein .ja = .nichtGeregelt ∧
    haftungAntragsteller47 false .ja .ja .ja = .nichtGeregelt ∧ haftungKlaeger48 true .ja .nein .offen = .offen ∧
    haftungKlaeger48 true .nein .nein .ja = .nichtGeregelt ∧
    restschuld48 50000 [20000, 10000] = some 20000 ∧ restschuld48 50000 [50001] = none := by decide

/-- **§ 48 Abs 1, Befugnis:** Gegen Geschäftsführer, Gesellschafter und Aufsichtsratsmitglieder nach Ablehnung `besteht`; nicht zur Beschlussfassung gebracht: nach der Wertung der rechtzeitigen Anmeldung; gegen andere, ohne Minderheit oder ohne Anlass nicht geregelt; unmögliche Zahlen `none`. -/
theorem befugnis48_beispiele :
    befugnis48 .geschaeftsfuehrer 350000 3500000 none .abgelehnt = some .besteht ∧
    befugnis48 .gesellschafter 350000 3500000 none .abgelehnt = some .besteht ∧
    befugnis48 .aufsichtsratsmitglied 350000 3500000 none (.nichtZurBeschlussfassungGebracht .ja) = some .besteht ∧
    befugnis48 .aufsichtsratsmitglied 350000 3500000 none (.nichtZurBeschlussfassungGebracht .offen) = some .offen ∧
    befugnis48 .geschaeftsfuehrer 350000 3500000 none (.nichtZurBeschlussfassungGebracht .nein) = some .nichtGeregelt ∧
    befugnis48 .geschaeftsfuehrer 350000 3500000 none .keiner = some .nichtGeregelt ∧
    befugnis48 .andere 350000 3500000 none .abgelehnt = some .nichtGeregelt ∧
    befugnis48 .geschaeftsfuehrer 349999 3500000 none .abgelehnt = some .nichtGeregelt ∧
    befugnis48 .geschaeftsfuehrer 349999 3500000 (some 349999) .abgelehnt = some .besteht ∧
    befugnis48 .geschaeftsfuehrer 3500001 3500000 none .abgelehnt = none := by decide

/-- **§ 48 Abs 2, Jahresfrist auf einem Feiertag und einem Samstag:** Beschlussfassung am 8. 12. 2025: Ende am Feiertag, Dienstag, 8. 12. 2026, verschoben auf Mittwoch, 9. 12.; Klage am 9. 12. rechtzeitig, am 10. 12. nicht. Beschlussfassung am 5. 12. 2025: Ende Samstag, 5. 12. 2026, `offen` bis Montag, 7. 12. Beschlussfassung am 1. 1. 2026: Ende Freitag, 1. 1. 2027 (Feiertag), `offen` zwischen Samstag, 2. 1. und Montag, 4. 1. Klage am Tag der Beschlussfassung rechtzeitig, davor `none`. -/
theorem frist48_beispiele :
    fristende48 kalender2026 ⟨2025, 12, 8⟩ = .am (tagNr 2026 12 9) ∧
    klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    fristendeNach48 .abgb903 kalender2026 ⟨2025, 12, 5⟩ = .am (tagNr 2026 12 5) ∧
    fristendeNach48 .art5 kalender2026 ⟨2025, 12, 5⟩ = .am (tagNr 2026 12 7) ∧
    fristende48 kalender2026 ⟨2025, 12, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    klageRechtzeitig48 kalender2026 ⟨2025, 12, 5⟩ ⟨2026, 12, 7⟩ = some .offen ∧
    fristende48 kalender2026 ⟨2026, 1, 1⟩ = .offen (tagNr 2027 1 2) (tagNr 2027 1 4) ∧
    klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2025, 12, 8⟩ = some .ja ∧
    klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2025, 12, 7⟩ = none := by decide

/-- **§ 48 Abs 2, Klemmregel (29. Februar):** Beschlussfassung am 29. 2. 2028: Ende Mittwoch, 28. 2. 2029 (ein Werktag). -/
theorem frist48_schaltjahr :
    fristende48 (argKalender .offen) ⟨2028, 2, 29⟩ = .am (tagNr 2029 2 28) := by decide +kernel

/-- **Verbindung mit `GmbHG.Haftung25` (§ 48 mit § 25 Abs 2 und 6):** Ablehnung der Verfolgung am 8. 12. 2025, Kenntnis am 1. 6. 2025, Obliegenheitsverletzung und Schaden feststehend. Klage am 9. 12. 2026: Erfolg. Klage am 10. 12. 2026: die Jahresfrist ist versäumt, obwohl die fünf Jahre des § 25 Abs 6 laufen (`ausgeschlossen`). Ohne Obliegenheitsverletzung: nicht geregelt. Klage vor der Ablehnung: nicht geregelt. -/
theorem minderheitsklage48_geschaeftsfuehrer :
    let b := (befugnis48 .geschaeftsfuehrer 350000 3500000 none .abgelehnt).getD .nichtGeregelt
    minderheitsklage48 b (Haftung25.ersatzpflicht25 .geschaeftsfuehrer .ja .ja)
      (klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩) (Haftung25.klageRechtzeitig25 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 9⟩ .nein) = .besteht ∧
    minderheitsklage48 b (Haftung25.ersatzpflicht25 .geschaeftsfuehrer .ja .ja)
      (klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2026, 12, 10⟩) (Haftung25.klageRechtzeitig25 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 10⟩ .nein) = .ausgeschlossen ∧
    Haftung25.klageRechtzeitig25 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 10⟩ .nein = some .ja ∧
    minderheitsklage48 b (Haftung25.ersatzpflicht25 .geschaeftsfuehrer .nein .ja)
      (klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩) (Haftung25.klageRechtzeitig25 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 9⟩ .nein) = .nichtGeregelt ∧
    minderheitsklage48 b (Haftung25.ersatzpflicht25 .geschaeftsfuehrer .ja .ja)
      (klageRechtzeitig48 kalender2026 ⟨2025, 12, 8⟩ ⟨2025, 12, 1⟩) (Haftung25.klageRechtzeitig25 kalender2026 ⟨2025, 6, 1⟩ ⟨2025, 12, 1⟩ .nein) = .nichtGeregelt := by
  decide

/-- **Verbindung mit `GmbHG.Aufsichtsrat30k` (§ 48 mit § 33):** Gegen ein Mitglied des obligatorischen Aufsichtsrats mit feststehender Verletzung und Schaden: Erfolg bei rechtzeitiger Klage; beim fakultativen Aufsichtsrat bleibt die Anwendbarkeit des § 33 offen, also `offen`; ist der Anspruch verjährt, `ausgeschlossen`. -/
theorem minderheitsklage48_aufsichtsrat :
    let b := (befugnis48 .aufsichtsratsmitglied 350000 3500000 none .abgelehnt).getD .nichtGeregelt
    minderheitsklage48 b (Aufsichtsrat30k.ersatzpflicht33 (.mitglied .obligatorisch) .ja .ja)
      (some .ja) (Aufsichtsrat30k.klageRechtzeitig33 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 9⟩ .nein) = .besteht ∧
    minderheitsklage48 b (Aufsichtsrat30k.ersatzpflicht33 (.mitglied .fakultativ) .ja .ja)
      (some .ja) (Aufsichtsrat30k.klageRechtzeitig33 kalender2026 ⟨2025, 6, 1⟩ ⟨2026, 12, 9⟩ .nein) = .offen ∧
    minderheitsklage48 b (Aufsichtsrat30k.ersatzpflicht33 (.mitglied .obligatorisch) .ja .ja)
      (some .ja) (some .nein) = .ausgeschlossen ∧
    minderheitsklage48 b (Aufsichtsrat30k.ersatzpflicht33 (.mitglied .obligatorisch) .ja .ja)
      (some .offen) (some .ja) = .offen := by decide

/-- **Satz (§ 48 Abs 2 ist eine notwendige Bedingung, für alle Eingaben):** Ist die Jahresfrist feststehend versäumt, hat die Klage keinen Erfolg, gleich wie Befugnis, Anspruch und Verjährung stehen. -/
theorem jahresfrist48_ausgeschlossen (b a : Ausgang) (v : Option Wertung) :
    minderheitsklage48 b a (some .nein) v = .ausgeschlossen := by
  cases v <;> rfl

/-- **Wortlaut und Rechtsprechung (Entlastung, `entlastungEinwand48`):** Anmeldung am 10. 3. 2026: Entlastung am 11. 3. kann der Geschäftsführer nach der Rechtsprechung nicht einwenden, am 10. 3. `offen`, am 9. 3. sagt der Rechtssatz nichts; der Wortlaut regelt nichts. -/
theorem entlastung48_sichten :
    entlastungEinwand48 .rechtsprechung ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .ausgeschlossen ∧
    entlastungEinwand48 .rechtsprechung ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .offen ∧
    entlastungEinwand48 .rechtsprechung ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .nichtGeregelt ∧
    entlastungEinwand48 .wortlaut ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = .nichtGeregelt := by decide

/-- **§ 48 Abs 4 (ausgewiesen: dieselbe Rechnung wie § 42 Abs 3 Satz 1; dort eine Befugnis des Gerichts, hier eine Pflicht der Kläger).** -/
theorem sicherheit48_wie_42 (a : Bool) (w : Wertung) : sicherheitPflicht48 a w = sicherheitAnordenbar42 a w := by
  cases a <;> rfl

/-- § 48 Abs 4: Pflicht bei Antrag und Nachteil, sonst nicht geregelt; Folgen des Nichterlags wie bei der Anfechtungsklage. -/
theorem sicherheit48_beispiele :
    sicherheitPflicht48 true .ja = .besteht ∧ sicherheitPflicht48 true .nein = .nichtGeregelt ∧
    sicherheitPflicht48 false .ja = .nichtGeregelt ∧ sicherheitPflicht48 true .offen = .offen ∧
    folgeNichterlag48 kalender2026 { Beschlussanfechtung41.musterStand42 with erlag := some (tagNr 2026 12 22) } = .erfuellt := by decide

/-- **§ 48 Abs 1 mit § 38 Abs 3, Feiertag:** Ausgangstag Samstag, 5. 12. 2026; das Ende am dritten Tag danach ist der Feiertag Dienstag, 8. 12., in beiden Rahmen verschoben auf Mittwoch, 9. 12. Eine Minderheit, deren rechtzeitig angemeldeter Antrag nicht zur Beschlussfassung kam, ist befugt (Anmeldung am 9. 12.); bei Anmeldung am 10. 12. nicht. Ausgangstag Mittwoch, 2. 12.: Ende Samstag, 5. 12., nach Art 5 EuFrÜb Montag, 7. 12.: Anmeldung am 7. 12. `offen`. -/
theorem anmeldung48_feiertag :
    befugnis48 .geschaeftsfuehrer 350000 3500000 none (anlassNachAnmeldung48 kalender2026 ⟨2026, 12, 5⟩ ⟨2026, 12, 9⟩) = some .besteht ∧
    befugnis48 .geschaeftsfuehrer 350000 3500000 none (anlassNachAnmeldung48 kalender2026 ⟨2026, 12, 5⟩ ⟨2026, 12, 10⟩) = some .nichtGeregelt ∧
    befugnis48 .geschaeftsfuehrer 350000 3500000 none (anlassNachAnmeldung48 kalender2026 ⟨2026, 12, 2⟩ ⟨2026, 12, 7⟩) = some .offen ∧
    befugnis48 .geschaeftsfuehrer 349999 3500000 none (anlassNachAnmeldung48 kalender2026 ⟨2026, 12, 5⟩ ⟨2026, 12, 9⟩) = some .nichtGeregelt := by decide

/-- **Abgleich der Minderheiten (§ 48 Abs 1 und § 37 Abs 1, ohne Vertragsbestimmung, für alle Eingaben):** Wer die Minderheit des § 37 Abs 1 (`Generalversammlung34.minderheit37`, der zehnte Teil) erreicht, erreicht auch die des § 48 Abs 1; unter dem Nennbetrag von 700 000 Euro rechnen beide gleich. Der Nennbetrag ist der einzige Unterschied (§ 48 verweist auf § 45 Abs 1, § 37 kennt ihn nicht). -/
theorem minderheit48_wie_37 (e s : Nat) :
    (Generalversammlung34.minderheit37 s e none = some true → minderheitErreicht48 e s none = some true) ∧
    (e < nennbetrag45 → minderheitErreicht48 e s none = Generalversammlung34.minderheit37 s e none) := by
  unfold minderheitErreicht48 minderheitErreicht45 Generalversammlung34.minderheit37 nennbetrag45
  constructor
  · intro h
    by_cases h1 : s = 0 ∨ s < e
    · simp [h1] at h
    · have h2 : ¬ (s = 0 || decide (s < e)) = true := by simpa using h1
      simp [h1] at h
      simp [h2, h]
  · intro he
    by_cases h1 : s = 0 ∨ s < e
    · have h2 : (s = 0 || decide (s < e)) = true := by simpa using h1
      simp [h1, h2]
    · have h2 : ¬ (s = 0 || decide (s < e)) = true := by simpa using h1
      have h3 : ¬ 70000000 ≤ e := by omega
      simp [h1, h2, h3]

/-- **§ 48 Abs 1, unmögliche Eingabe (nach dem Review):** Ein Vertragsbetrag von null Euro gibt `none`; vorher erreichten damit Einlagen von null Euro die Minderheit. Ein Vertragsbetrag von einem Cent ist möglich. -/
theorem minderheit48_vertrag_null :
    minderheitErreicht48 0 3500000 (some 0) = none ∧
    minderheitErreicht48 100000 3500000 (some 0) = none ∧
    minderheitErreicht48 0 3500000 none = some false ∧
    minderheitErreicht48 1 3500000 (some 1) = some true := by decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG), beide Grenztage. -/
example :
    fristendeNach48 .abgb903 (argKalender .offen) ⟨2019, 4, 1⟩ = .am (tagNr 2020 5 11) := by decide +kernel

end AustrianLawLean.GmbHG.Minderheitsrechte45
