import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.GmbHG.Pflichten21
import AustrianLawLean.ZPO.Sicherheitsleistung56
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Niederschrift, Anfechtung von Gesellschafterbeschlüssen, Verfahren und Löschung (§§ 40, 41, 42, 44 GmbHG)

Die Gesellschafter fassen Beschlüsse in der Generalversammlung oder schriftlich. § 40 regelt Niederschrift, Aufbewahrung, Einsicht und die Zusendung einer Kopie mit eingeschriebenem Brief; mit dem Tag der Absendung beginnt die Monatsfrist für die Klage auf Nichtigerklärung (§ 41 Abs 4). § 41 nennt die Gründe (Abs 1), wer klagen darf (Abs 2 und 3) und die Frist; § 42 das Verfahren (Beklagter, Vertretung, Zuständigkeit, Sicherheit, einstweilige Verfügung, Nebenintervention, Wirkung des Urteils, Haftung des Klägers); § 44 die Löschung eines eingetragenen Beschlusses und die Einreichung des Wortlauts des Gesellschaftsvertrags. Das Modul rechnet Wortlaut und Rechtsprechung getrennt, wo sie auseinandergehen (`Sicht41`), und verbindet die Anfechtung mit `GmbHG.Gesellschafter` (Mehrheiten), `GmbHG.Pflichten21` (Anfechtung des Feststellungsbeschlusses), `ZPO.Sicherheitsleistung56` (§ 60 ZPO) und `GmbHG.Haftung25` (ungeteilte Hand).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 40 (`NOR12038610`), § 41 (`NOR12038611`), § 42 (`NOR12023041`), § 44 (`NOR40013463`).

Zitate:
* **§ 40 GmbHG:**
  * § 40 Abs 1 Satz 1: „Die Beschlüsse der Generalversammlung sind unverzüglich nach der Beschlußfassung in eine Niederschrift aufzunehmen.“
  * § 40 Abs 1 Satz 2: „Diese Niederschriften sowie die auf schriftlichem Weg gefaßten Beschlüsse der Gesellschafter sind geordnet aufzubewahren.“
  * § 40 Abs 1 Satz 3: „Jeder Gesellschafter kann darin während der Geschäftsstunden Einsicht nehmen.“
  * § 40 Abs 2: „Jedem Gesellschafter ist ohne Verzug nach Abhaltung der Generalversammlung oder nach einer auf schriftlichem Wege erfolgten Abstimmung eine Kopie der gefaßten Beschlüsse unter Angabe des Tages der Aufnahme derselben in die Niederschrift mittels eingeschriebenen Briefes zuzusenden.“
* **§ 41 GmbHG:**
  * § 41 Abs 1 Satz 1: „Die Nichtigerklärung eines Beschlusses der Gesellschafter kann mittels Klage verlangt werden:“
  * § 41 Abs 1 Z 1: „wenn der Beschluß nach diesem Gesetze oder dem Gesellschaftsvertrage als nicht zu stande gekommen anzusehen ist;“
  * § 41 Abs 1 Z 2: „wenn der Beschluß durch seinen Inhalt zwingende Vorschriften des Gesetzes verletzt oder, ohne daß bei der Beschlußfassung die Vorschriften über die Abänderung des Gesellschaftsvertrages eingehalten worden wären, mit letzterem in Widerspruch steht.“
  * § 41 Abs 2 Satz 1: „Klageberechtigt ist jeder Gesellschafter, der in der Versammlung der Gesellschafter erschienen ist und gegen den Beschluß Widerspruch zu Protokoll gegeben hat, sowie jeder nicht erschienene Gesellschafter, der zu der Versammlung unberechtigterweise nicht zugelassen oder durch Mängel in der Berufung der Versammlung am Erscheinen gehindert worden ist.“
  * § 41 Abs 2 Satz 2: „Wurde ein Beschluß durch Abstimmung im schriftlichen Wege gefaßt, so ist jeder Gesellschafter klageberechtigt, der seine Stimme gegen den Beschluß abgegeben hat oder bei dieser Abstimmung übergangen worden ist.“
  * § 41 Abs 3: „Außerdem sind die Geschäftsführer, der Aufsichtsrat und, wenn der Beschluß eine Maßregel zum Gegenstande hat, durch deren Ausführung die Geschäftsführer oder die Mitglieder des Aufsichtsrates ersatzpflichtig oder strafbar würden, auch jeder einzelne Geschäftsführer und jedes Mitglied des Aufsichtsrates klageberechtigt.“
  * § 41 Abs 4: „Die Klage muß binnen einem Monat vom Tag der Absendung der Kopie gemäß § 40 Abs. 2 erhoben werden.“
* **§ 42 GmbHG:**
  * § 42 Abs 1 Satz 1: „Die Klage auf Nichtigerklärung eines Beschlusses der Gesellschafter ist gegen die Gesellschaft zu richten.“
  * § 42 Abs 1 Satz 2: „Die Gesellschaft wird durch die Geschäftsführer, wenn jedoch Geschäftsführer selbst klagen, durch den Aufsichtsrat vertreten.“
  * § 42 Abs 1 Satz 3: „Wenn sowohl Geschäftsführer als auch Mitglieder des Aufsichtsrates klagen oder wenn kein Aufsichtsrat besteht und ein anderer Vertreter der Gesellschaft nicht vorhanden ist, hat das Gericht einen Kurator zu ernennen.“
  * § 42 Abs 2: „Zuständig für die Klage ist ausschließlich der zur Ausübung der Handelsgerichtsbarkeit zuständige Gerichtshof des Sitzes der Gesellschaft.“
  * § 42 Abs 3 Satz 1: „Das Gericht kann auf Antrag anordnen, daß der Kläger wegen des der Gesellschaft drohenden Nachteiles eine von dem Gerichte nach freiem Ermessen zu bestimmende Sicherheit zu leisten habe.“
  * § 42 Abs 3 Satz 2: „Hiebei finden hinsichtlich der Festsetzung einer Frist zum Erlage, der eidlichen Bekräftigung der Unfähigkeit zum Erlage und der Folgen des Nichterlages die Vorschriften der Zivilprozeßordnung über die Sicherheitsleistung für Prozeßkosten Anwendung.“
  * § 42 Abs 4: „Das Gericht kann die Ausführung des angefochtenen Beschlusses durch einstweilige Verfügung (§ 384 u. f. der Exekutionsordnung) aufschieben, wenn ein der Gesellschaft drohender unwiderbringlicher Nachteil glaubhaft gemacht wird.“
  * § 42 Abs 5: „Jeder Gesellschafter kann dem Rechtsstreite auf seine Kosten als Nebenintervenient beitreten.“
  * § 42 Abs 6: „Das die Nichtigkeit erklärende Urteil wirkt für und gegen sämtliche Gesellschafter.“
  * § 42 Abs 7: „Für einen durch ungegründete Anfechtung des Beschlusses der Gesellschaft entstehenden Schaden haften ihr die Kläger, denen böse Absicht oder grobe Fahrlässigkeit zur Last fallen, persönlich zur ungeteilten Hand.“
* **§ 44 GmbHG:**
  * § 44 Abs 1: „Ist die Nichtigkeit eines in das Firmenbuch eingetragenen Beschlusses der Gesellschaft durch Urteil oder Beschluß rechtskräftig ausgesprochen, so hat das Gericht die für nichtig erklärte Eintragung von Amts wegen zu löschen und seinen Ausspruch zu veröffentlichen.“
  * § 44 Abs 2: „Hatte der Beschluß eine Abänderung des Gesellschaftsvertrages zum Inhalt, so ist mit dem Urteil der vollständige Wortlaut des Gesellschaftsvertrags, wie er sich unter Berücksichtigung des Urteils und aller bisherigen Gesellschaftsvertragsänderungen ergibt, mit der Beurkundung eines Notars über diese Tatsache zum Firmenbuch einzureichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 40 (11 Treffer), § 41 (111 Treffer), § 42 (30 Treffer), § 44 (2 Treffer); dazu gezielt „GmbHG §41 Abs4“ (7 Treffer, alle gelesen). Bei §§ 40, 41 und 42 sind nur die ersten zehn Treffer gelesen, die übrigen (§ 40: 1, § 41: 101, § 42: 20) nicht gelesen; bei § 44 beide. RS0123028 erscheint bei § 41 und § 42 und steht einmal; RS0108031, RS0108032, RS0060020 und RS0060011 erscheinen auch bei der gezielten Abfrage. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 40, OGH **RS0060018** (`ECLI:AT:OGH0002:1985:RS0060018`, 1Ob573/85; 6Ob99/11v; 6Ob23/13w; 6Ob111/24b; 6Ob112/25a; 2026-06-30): »Generalversammlungsbeschlüsse sind auch ohne Eintragung in das Protokollbuch gültig.« Einordnung: Zur früheren Fassung (Protokollbuch); `gueltigOhneNiederschrift40` überträgt ihn als Analogie auf die Niederschrift.
* § 40, OGH **RS0135459** (`ECLI:AT:OGH0002:2025:RS0135459`, 6Ob111/24b; 2025-06-04): »Hat die GmbH nur einen Gesellschafter, erfolgt die Beschlussfassung durch Entschließung des alleinigen Gesellschafters.« Einordnung: Einpersonengesellschaft; nicht modelliert (§ 35 Abs 1 Satz 2 gehört nicht zu diesem Modul).
* § 40, OGH **RS0108031** (`ECLI:AT:OGH0002:1997:RS0108031`, 4Ob188/97v; 1997-06-26): »Nunmehr beginnt die Frist mit dem Tag zu laufen, an dem die Abschrift der entsprechenden Niederschrift abgesendet wird.« Einordnung: Fristbeginn mit der Absendung; `fristbeginn41`.
* § 40, OGH **RS0108030** (`ECLI:AT:OGH0002:1997:RS0108030`, 4Ob188/97v; 1997-06-26): »Diesem Erfordernis muß auch die Niederschrift nach § 40 GmbH gerecht werden« Einordnung: Inhalt der Niederschrift (der Beschlussinhalt muss sich ergeben); nicht modelliert (Inhalt, keine Rechnung).
* § 40, OGH **RS0108032** (`ECLI:AT:OGH0002:1997:RS0108032`, 4Ob188/97v; 1997-06-26): »wird der Brief nicht eingeschrieben geschickt, so schadet dies nicht, wenn der Adressat den Brief erhalten hat und dies auch nicht bestreitet.« Einordnung: Siehe Spannung; `fristbeginn41`.
* § 40, OGH **RS0060031** (`ECLI:AT:OGH0002:1980:RS0060031`, 6Ob585/80; 8Ob546/81; 7Ob610/85; 1Ob617/91; 6Ob1039/95; 1995-12-21): »Die Geschäftsführer haften für die Verletzung ihrer Obliegenheiten in der Regel … lediglich der Gesellschaft gegenüber.« Einordnung: Haftung der Geschäftsführer (§ 25), nicht § 40; nicht modelliert hier.
* § 40, OGH **RS0060020** (`ECLI:AT:OGH0002:1966:RS0060020`, 6Ob218/66; 7Ob538/86; 1986-06-19): »Die Klage muß innerhalb der Frist bei Gericht eingelangt sein.« Einordnung: Frühere Fassung (Beginn mit der Eintragung in das Protokollbuch, überholt durch RS0108031); übernommen nur der Tag des Einlangens als Klagetag (Annahme in `klageRechtzeitig41`).
* § 40, OGH **RS0060014** (`ECLI:AT:OGH0002:1985:RS0060014`, 1Ob573/85; 1985-05-22): »dem Protokollbuch kommt nur die Beweiskraft einer Privaturkunde zu.« Einordnung: Frühere Fassung (Protokollbuch); Beweisfrage, nicht modelliert.
* § 40, OGH **RS0060029** (`ECLI:AT:OGH0002:1980:RS0060029`, 6Ob585/80; 1980-04-30): »Für ein Klagebegehren im Sinne dieser Gesetzesstelle sind nicht die Geschäftsführer, sondern ist die Gesellschaft selbst passiv legitimiert.« Einordnung: Bestätigt § 42 Abs 1 Satz 1; `richtigerBeklagter42`.
* § 40, OGH **RS0060011** (`ECLI:AT:OGH0002:1950:RS0060011`, 3Ob161/50; 7Ob37/66; 1966-02-23): »Die Frist des § 41 Abs 4 GmbHG beginnt nicht bereits mit der notariellen Beurkundung des Widerspruches, sondern erst mit der Eintragung in das Protokollbuch.« Einordnung: Frühere Fassung (Protokollbuch), überholt durch RS0108031; nicht modelliert.
* §§ 41, 42, OGH **RS0123028** (`ECLI:AT:OGH0002:2007:RS0123028`, 6Ob186/07g; 2Ob171/08y; 8Ob83/09b; 8Ob120/09v; 5Ob238/09z; 10Ob15/11w; 16Ok3/11; 4Ob119/11w; 6Ob42/12p; 10Ob16/12v; 6Ob143/12s; 6Ob98/14a; 2Ob114/14z; 6Ob89/15d; 2Ob71/15b; 7Ob149/15k; 16Ok9/16h; 1Ob47/18w; 6Ob18/19v; 6Ob130/19i; 2Ob73/19b; 6Ob100/22g; 2Ob74/23f; 6Ob118/23f; 2Ob106/24p; 3Ob156/24y; 16Ok4/26p; 6Ob161/25g; 2026-08-12): »Reflexwirkungen allein reichen nicht aus, eine materielle Parteistellung zu begründen.« Einordnung: Parteistellung im Außerstreitverfahren; für §§ 41, 42 ohne Bedeutung, nicht modelliert.
* § 41, OGH **RS0060167** (`ECLI:AT:OGH0002:1985:RS0060167`, 1Ob573/85; 6Ob515/88; 7Ob284/98k; 6Ob290/98k; 8Ob233/99v; 4Ob241/03z; 8ObA32/08a; 9ObA71/09w; 7Ob143/10w; 6Ob59/13i; 6Ob65/15z; 6Ob212/16v; 6Ob191/18h; 6Ob210/19d; 6Ob13/25t; 2026-04-22): »Die Anfechtung fehlerhafter Beschlüsse mittels Klage nach § 41 GmbHG ist nur dort entbehrlich, wo ein Beschluss mit solch gravierenden Mängeln behaftet ist, dass von einer rechtlich unbeachtlichen Willensäußerung gesprochen werden muss.« Einordnung: Siehe Spannung zum Scheinbeschluss; `feststellungOhneFrist41`.
* § 41, OGH **RS0060255** (`ECLI:AT:OGH0002:1985:RS0060255`, 1Ob573/85; 9Ob64/03g; 6Ob13/25t; 2026-04-22): »Dieses Verhalten muß der klagende Gesellschafter nach der Beschlußfassung nur vor Schluß der Generalversammlung gesetzt haben.« Einordnung: Siehe Spannung zum Zeitpunkt des Widerspruchs; `klageberechtigt41`.
* § 41, OGH **RS0106227** (`ECLI:AT:OGH0002:1996:RS0106227`, 2Ob2146/96v; 6Ob290/98k; 8Ob233/99v; 6Ob37/08x; 6Ob49/09p; 6Ob99/11v; 6Ob202/10i; 6Ob100/12t; 6Ob59/13i; 6Ob90/19g; 6Ob155/20t; 6Ob192/21k; 6Ob64/24s; 6Ob65/24p; 6Ob146/24z; 6Ob13/25t; 2026-04-22): »Ein Stimmrechtsmissbrauch führt nicht zur Nichtigkeit eines Generalversammlungsbeschlusses, sondern bewirkt dessen Anfechtbarkeit.« Einordnung: Stimmrechtsmissbrauch als Inhaltsmangel (Z 2), eine Wertung in `anfechtungsgrund41`.
* § 41, OGH **RS0060183** (`ECLI:AT:OGH0002:1982:RS0060183`, 3Ob637/82; 4Ob241/03z; 6Ob13/25t; 2026-04-22): »Nur dann, wenn sich aus einer vor der Beschlußfassung abgegebenen Erklärung oder einem sonstigen Verhalten der zwingende Schluß ableiten läßt, daß der Widerspruch auch nach Beschlußfassung erhoben werde, kann dies allenfalls berücksichtigt werden« Einordnung: Siehe Spannung zum Zeitpunkt des Widerspruchs; `klageberechtigt41` gibt dann `offen` (‚allenfalls‘).
* § 41, OGH **RS0120599** (`ECLI:AT:OGH0002:2006:RS0120599`, 6Ob130/05v; 6Ob139/06v; 6Ob37/08x; 6Ob49/09p; 6Ob100/12t; 6Ob90/19g; 6Ob192/21k; 6Ob92/22f; 6Ob64/24s; 6Ob65/24p; 6Ob13/25t; 2026-04-22): »Neben Verstößen gegen § 1295 Abs 2 ABGB ist auch die treuwidrige Stimmabgabe anfechtbar.« Einordnung: Inhaltsmangel (Z 2), eine Wertung in `anfechtungsgrund41`.
* § 41, OGH **RS0111765** (`ECLI:AT:OGH0002:1999:RS0111765`, 6Ob290/98k; 1Ob165/03a; 6Ob130/05v; 6Ob139/06v; 1Ob32/10b; 6Ob100/12t; 6Ob65/15z; 6Ob19/19s; 6Ob210/19d; 6Ob168/20d; 6Ob167/20g; 6Ob166/20k; 6Ob13/25t; 2026-04-22): »Der weite Wortlaut des § 41 GmbHG spricht für die Ansicht, dass sowohl Einberufungsmängel und Ankündigungsmängel als auch Inhaltsmängel den Gesellschafterbeschluss nur anfechtbar, nicht aber von Anfang an unwirksam und damit nicht sanierbar machen.« Einordnung: Einberufungs- und Ankündigungsmängel sind Gründe nach Abs 1; `anfechtungsgrund41`, und ohne Urteil bleibt der Beschluss wirksam (`unwirksam42`).
* § 41, OGH **RS0059771** (`ECLI:AT:OGH0002:1974:RS0059771`, 6Ob8/74; 2Ob600/82; 4Ob375/97v; 1Ob165/03a; 6Ob91/08p; 6Ob31/11v; 6Ob210/12v; 6Ob65/15z; 6Ob209/18f; 6Ob119/19x; 6Ob69/24a; 6Ob13/25t; 2026-04-22): »Auch der nicht sanierte Formverstoß ist kein Anfechtungsgrund, wenn es am Kausalzusammenhang zwischen diesem und einem Rechtsnachteil fehlt« Einordnung: Siehe Spannung zur Kausalität; `anfechtungsgrund41`.
* § 41, OGH **RS0111607** (`ECLI:AT:OGH0002:1999:RS0111607`, 7Ob179/98v; 6Ob191/18h; 6Ob210/19d; 6Ob13/25t; 2026-04-22): »für die die einmonatige Frist des § 41 GmbHG nicht gilt« Einordnung: Siehe Spannung zum Scheinbeschluss; `feststellungOhneFrist41`.
* § 41, OGH **RS0060260** (`ECLI:AT:OGH0002:1968:RS0060260`, 8Ob240/68; 3Ob637/82; 4Ob241/03z; 6Ob13/25t; 2026-04-22): »Widerspruch nach § 41 Abs 2 GmbHG kann nicht schon vor der Beschlußfassung erhoben oder durch eine Stellungnahme gegen den Antrag ersetzt werden.« Einordnung: Siehe Spannung zum Zeitpunkt des Widerspruchs; `klageberechtigt41`.
* § 41 Abs 4, OGH **RS0060253** (`ECLI:AT:OGH0002:1976:RS0060253`, 1Ob539/76; 1Ob509/96; 6Ob213/21y; 2022-02-02): »In Prozessen über Gesellschaftsbeschlüsse ist immer die Gesellschaft Partei.« Einordnung: Bestätigt § 42 Abs 1 Satz 1; `richtigerBeklagter42`.
* § 41 Abs 4, OGH **RS0133921** (`ECLI:AT:OGH0002:2022:RS0133921`, 6Ob213/21y; 2022-02-02): »steht die befristete Klage nach §§ 41 f GmbHG zur Verfügung.« Einordnung: Leistungs- und Feststellungsbegehren über künftiges Stimmverhalten sind unzulässig; die befristete Klage ist der Weg. Nicht eigens modelliert (die Klage selbst rechnet `nichtigerklaerung41`).
* § 41 Abs 4, OGH **RS0060301** (`ECLI:AT:OGH0002:1958:RS0060301`, 2Ob49/58; 6Ob213/16s; 2016-11-29): »Die Klage auf Nichtigerklärung kann erhoben werden, bevor noch der bekämpfte Gesellschafterbeschluß in das Protokollbuch oder in das Handelsregister eingetragen wurde.« Einordnung: Frühere Fassung (Protokollbuch); siehe Spannung zur Klage vor dem Fristbeginn; `fristGewahrt41` (Analogie).
* § 42, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Form der Sicherheit; nicht modelliert.
* § 42, OGH **RS0060124** (`ECLI:AT:OGH0002:1957:RS0060124`, 7Ob559/57; 3Ob62/58; 2Ob92/60; 1Ob775/81; 6Ob786/82; 2Ob2146/96v; 6Ob191/08v; 6Ob88/13d; 6Ob39/21k; 6Ob38/21p; 6Ob9/25d; 2026-02-24): »Wird die Frist zur Erhebung der Klage versäumt, dann kann der Generalversammlungsbeschluss nicht mehr umgestoßen werden« Einordnung: Gestaltungsklage; versäumte Frist schließt aus (`nichtigerklaerung41`, `verspaetet41_ausgeschlossen`), ohne Urteil bleibt der Beschluss wirksam (`unwirksam42`).
* § 42, OGH **RS0045318** (`ECLI:AT:OGH0002:1950:RS0045318`, 2Ob276/50; 7Ob221/98w; 4Ob37/01x; 6Ob145/06a; 6Ob42/12p; 6Ob43/13m; 6Ob84/14t; 18OCg3/22y; 2024-04-03): »Auch zur Entscheidung über eine Nichtigkeitsklage nach §§ 41 ff GmbHG kann die Zuständigkeit eines Schiedsgerichtes vereinbart werden.« Einordnung: Siehe Spannung zur ausschließlichen Zuständigkeit; `zustaendig42`.
* § 42, OGH **RS0133051** (`ECLI:AT:OGH0002:2019:RS0133051`, 6Ob105/19p; 2019-12-19): »Das Feststellungsurteil wirkt für und gegen sämtliche Gesellschafter. Ob die Klage fristgebunden ist, bleibt offen.« Einordnung: Siehe Spannung zur Bindung; `gebunden42`. Die Frist der Feststellungsklage bleibt offen und ist nicht gerechnet.
* § 42, OGH **RS0060326** (`ECLI:AT:OGH0002:1960:RS0060326`, 3Ob215/60; 6Ob38/18h; 6Ob90/19g; 6Ob119/19x; 6Ob149/19h; 2019-08-29): »Zu den Voraussetzungen einer einstweiligen Verfügung nach § 42 Abs 4 GmbHG.« Einordnung: Ohne Inhalt im Rechtssatz; `aufschiebung42` rechnet nur den Wortlaut.
* § 42, OGH **RS0132065** (`ECLI:AT:OGH0002:2018:RS0132065`, 6Ob38/18h; 6Ob119/19x; 2019-07-24): »ist die Verhängung eines entsprechenden Verbots auch gegen den Geschäftsführer nach der zitierten Gesetzesstelle nicht ausgeschlossen.« Einordnung: Gegner der einstweiligen Verfügung; nicht modelliert (EO).
* § 42, OGH **RS0060333** (`ECLI:AT:OGH0002:1989:RS0060333`, 7Ob681/89; 6Ob12/19m; 2019-06-27): »Daher gilt § 42 Abs 6 GmbHG auch für die Nebenintervenienten (§ 20 ZPO) die diesem Verfahren.« Einordnung: Siehe Spannung zur Bindung; `gebunden42`.
* § 42, OGH **RS0059942** (`ECLI:AT:OGH0002:1977:RS0059942`, 6Ob575/77; 6Ob576/78; 6Ob7/82; 6Ob38/18h; 2018-04-26): »das Gesetz räumt ihm nicht das Recht ein, selbständig auf andere Weise, etwa durch Klagsführung, die Einhaltung der gesetzlichen und statutarischen Pflichten von der Gesellschaft zu erzwingen« Einordnung: Keine allgemeine Gesellschafterklage; im Modell ‚nicht geregelt‘ außerhalb der Klage nach § 41.
* § 42, OGH **RS0036021** (`ECLI:AT:OGH0002:1989:RS0036021`, 7Ob681/89; 2Ob83/98i; 9Ob64/03g; 2Ob97/06p; 6Ob186/08h; 6Ob99/11v; 6Ob98/16d; 2016-06-27): »Ein von ihm eingebrachtes Rechtsmittel darf die Gesellschaft nicht gegen seinen Willen zurückziehen.« Einordnung: Stellung des Nebenintervenienten (§ 20 ZPO); nicht modelliert über `nebenintervention42` hinaus.
* § 44, OGH **RS0060077** (`ECLI:AT:OGH0002:1975:RS0060077`, 3Ob182/75; 5Ob313/79; 1Ob612/80; 6Ob786/82; 8Ob574/83; 1Ob573/85; 1Ob695/89; 6Ob1013/92; 8Ob13/92; 5Ob556/94; 11Os114/95; 8Ob233/99v; 6Ob14/07p; 6Ob12/19m; 6Ob39/21k; 6Ob38/21p; 6Ob9/25d; 2026-02-24): »Eine Unwirksamkeit des mit Nichtigkeitsklage angefochtenen Generalversammlungsbeschlusses bewirkt erst das stattgebende rechtskräftige Urteil und zwar ex tunc.« Einordnung: Siehe Spannung zur Rückwirkung; `unwirksam42`, `ex_tunc42`.
* § 44, OGH **RS0060346** (`ECLI:AT:OGH0002:1979:RS0060346`, 6Ob12/79; 5Ob313/79; 1979-11-20): »Die Erwähnung des Beschlusses im § 44 GmbHG erklärt sich daraus, daß der durch Art 13 Abs 2 Nr 6 der 4.EVHGB aufgehobene und durch § 144 Abs 2 FGG ersetzte § 43 GmbHG eine solche Möglichkeit vorgesehen hatte.« Einordnung: Erklärt ‚durch Urteil oder Beschluß‘ in § 44 Abs 1; `loeschung44` behandelt beide gleich (der Ausspruch ist dort keine Eingabe), `einreichungPflicht44` nennt nur das Urteil.

## Spannungen

### Nicht eingeschriebener Brief setzt die Frist in Lauf
**Art:** Ergänzung

**Wortlaut:** § 41 Abs 4 GmbHG: „Die Klage muß binnen einem Monat vom Tag der Absendung der Kopie gemäß § 40 Abs. 2 erhoben werden.“ (`NOR12038611`); § 40 Abs 2 verlangt den eingeschriebenen Brief (`NOR12038610`).

**Rechtsprechung:** OGH RS0108032, Entscheidung von 1997: »wird der Brief nicht eingeschrieben geschickt, so schadet dies nicht, wenn der Adressat den Brief erhalten hat und dies auch nicht bestreitet.«

**Modell:** `fristbeginn41` gibt nach dem Wortlaut ohne eingeschriebenen Brief keinen Beginn (`none`), nach der Rechtsprechung den Absendetag, wenn der Brief erhalten und das nicht bestritten wurde (`fristbeginn41_beispiele`).

### Widerspruch erst nach der Beschlussfassung und vor dem Schluss
**Art:** Einschränkung

**Wortlaut:** § 41 Abs 2 Satz 1 GmbHG: „Klageberechtigt ist jeder Gesellschafter, der in der Versammlung der Gesellschafter erschienen ist und gegen den Beschluß Widerspruch zu Protokoll gegeben hat“ (`NOR12038611`)

**Rechtsprechung:** OGH RS0060260, Entscheidungen von 1968 bis 2026: »Widerspruch nach § 41 Abs 2 GmbHG kann nicht schon vor der Beschlußfassung erhoben oder durch eine Stellungnahme gegen den Antrag ersetzt werden.« OGH RS0060183, Entscheidungen von 1982 bis 2026: »kann dies allenfalls berücksichtigt werden« OGH RS0060255, Entscheidungen von 1985 bis 2026: »Dieses Verhalten muß der klagende Gesellschafter nach der Beschlußfassung nur vor Schluß der Generalversammlung gesetzt haben.«

**Modell:** `Widerspruch41` unterscheidet vor der Beschlussfassung (mit Wertung des zwingenden Schlusses), danach und nach dem Schluss. `klageberechtigt41` gibt nach dem Wortlaut für jeden Widerspruch `besteht`, nach der Rechtsprechung vor der Beschlussfassung ‚nicht geregelt‘ (bei zwingendem oder offenem Schluss `offen`) und nach dem Schluss ‚nicht geregelt‘ (`widerspruch41_zeitpunkt`).

### Scheinbeschluss: Feststellungsklage ohne Frist
**Art:** Ergänzung

**Wortlaut:** § 41 Abs 1 Satz 1 GmbHG: „Die Nichtigerklärung eines Beschlusses der Gesellschafter kann mittels Klage verlangt werden:“; Abs 4: „Die Klage muß binnen einem Monat vom Tag der Absendung der Kopie gemäß § 40 Abs. 2 erhoben werden.“ (`NOR12038611`)

**Rechtsprechung:** OGH RS0111607, Entscheidungen von 1999 bis 2026: »für die die einmonatige Frist des § 41 GmbHG nicht gilt« OGH RS0060167, Entscheidungen von 1985 bis 2026: »dass von einer rechtlich unbeachtlichen Willensäußerung gesprochen werden muss.«

**Modell:** `feststellungOhneFrist41` gibt nach dem Wortlaut ‚nicht geregelt‘ (der Text kennt nur die befristete Klage), nach der Rechtsprechung `besteht`, wenn eine unbeachtliche Willensäußerung vorliegt und § 228 ZPO erfüllt ist (beides Wertungen; `feststellung41_beispiele`).

### Formverstoß ohne Kausalität ist kein Grund
**Art:** Einschränkung

**Wortlaut:** § 41 Abs 1 Z 1 GmbHG: „wenn der Beschluß nach diesem Gesetze oder dem Gesellschaftsvertrage als nicht zu stande gekommen anzusehen ist;“ (`NOR12038611`)

**Rechtsprechung:** OGH RS0059771, Entscheidungen von 1974 bis 2026: »Auch der nicht sanierte Formverstoß ist kein Anfechtungsgrund, wenn es am Kausalzusammenhang zwischen diesem und einem Rechtsnachteil fehlt«

**Modell:** `anfechtungsgrund41` verlangt nach der Rechtsprechung für einen anderen Grund nach Z 1, der ein Formverstoß ist, die Kausalität (Wertung); nach dem Wortlaut nicht (`grund41_kausalitaet`).

### Schiedsgericht trotz ‚ausschließlich‘
**Art:** Höchstgericht

**Wortlaut:** § 42 Abs 2 GmbHG: „Zuständig für die Klage ist ausschließlich der zur Ausübung der Handelsgerichtsbarkeit zuständige Gerichtshof des Sitzes der Gesellschaft.“ (`NOR12023041`)

**Rechtsprechung:** OGH RS0045318, Entscheidungen von 1950 bis 2024: »Auch zur Entscheidung über eine Nichtigkeitsklage nach §§ 41 ff GmbHG kann die Zuständigkeit eines Schiedsgerichtes vereinbart werden.«

**Modell:** `zustaendig42` schließt ein Schiedsgericht nach dem Wortlaut aus, nach der Rechtsprechung `besteht` es bei wirksamer Schiedsvereinbarung (Wertung; `zustaendig42_sichten`).

### Das Urteil wirkt zurück
**Art:** Ergänzung

**Wortlaut:** § 42 Abs 6 GmbHG: „Das die Nichtigkeit erklärende Urteil wirkt für und gegen sämtliche Gesellschafter.“ (`NOR12023041`); der Text sagt nicht, ab wann.

**Rechtsprechung:** OGH RS0060077, Entscheidungen von 1975 bis 2026: »Eine Unwirksamkeit des mit Nichtigkeitsklage angefochtenen Generalversammlungsbeschlusses bewirkt erst das stattgebende rechtskräftige Urteil und zwar ex tunc.«

**Modell:** `unwirksam42` gibt nach dem Wortlaut ab der Rechtskraft `besteht` und davor ‚nicht geregelt‘, nach der Rechtsprechung ab dem Beschluss `besteht` und ohne Urteil `ausgeschlossen` (`unwirksam42_beispiele`, `ex_tunc42`).

### Bindung des Nebenintervenienten und des Feststellungsurteils
**Art:** Ergänzung

**Wortlaut:** § 42 Abs 6 GmbHG: „Das die Nichtigkeit erklärende Urteil wirkt für und gegen sämtliche Gesellschafter.“ (`NOR12023041`)

**Rechtsprechung:** OGH RS0060333, Entscheidungen von 1989 bis 2019: »Daher gilt § 42 Abs 6 GmbHG auch für die Nebenintervenienten (§ 20 ZPO) die diesem Verfahren.« OGH RS0133051, Entscheidung von 2019: »Das Feststellungsurteil wirkt für und gegen sämtliche Gesellschafter.«

**Modell:** `gebunden42` bindet nach dem Wortlaut nur sämtliche Gesellschafter an das nichtigerklärende Urteil; nach der Rechtsprechung auch Nebenintervenienten und, beim Feststellungsurteil über das Beschlussergebnis, sämtliche Gesellschafter (`urteil42_sichten`). Die Erstreckung auf Nebenintervenienten, die keine Gesellschafter sind, ist Auslegung des Rechtssatzes.

### Klage vor dem Fristbeginn
**Art:** Ergänzung

**Wortlaut:** § 41 Abs 4 GmbHG: „Die Klage muß binnen einem Monat vom Tag der Absendung der Kopie gemäß § 40 Abs. 2 erhoben werden.“ (`NOR12038611`)

**Rechtsprechung:** OGH RS0060301, Entscheidungen von 1958 bis 2016 (zur früheren Fassung mit Protokollbuch): »Die Klage auf Nichtigerklärung kann erhoben werden, bevor noch der bekämpfte Gesellschafterbeschluß in das Protokollbuch oder in das Handelsregister eingetragen wurde.«

**Modell:** `klageRechtzeitig41` rechnet für eine Klage vor dem Beginn nichts (`none`); `fristGewahrt41` gibt dann nach dem Wortlaut `offen`, nach der Rechtsprechung `ja` (Analogie: der Rechtssatz betrifft die Eintragung, nicht die Absendung der Kopie; `fristGewahrt41_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rahmen der Monatsfrist (§ 41 Abs 4):** Ob ein Ende auf einem Samstag nach § 903 Satz 3 ABGB bleibt oder nach Art 5 EuFrÜb auf den Montag rückt, sagt der Text nicht; `fristende41` rechnet beide Rahmen und gibt dazwischen `offen` (`frist41_freie_tage`), wie `Haftung25.fuenfJahreAb25`. Sonntage und Feiertage verschieben beide Rahmen (`frist41_feiertag`).
* **Aufzählung ohne ‚nur‘ (§ 41 Abs 2 und 3):** Der Text sagt nicht, dass nur die Genannten klagen dürfen; andere Personen sind ‚nicht geregelt‘, nicht ausgeschlossen.
* **Tag der Aufnahme bei schriftlichen Beschlüssen (§ 40 Abs 2):** Schriftliche Beschlüsse kommen in keine Niederschrift; `fehlendeAngaben40` verlangt den Tag der Aufnahme nur bei Beschlüssen der Generalversammlung (Lesart).
* **‚ein anderer Vertreter‘ (§ 42 Abs 1 Satz 3):** Wer das ist, sagt der Text nicht; `vertreter42` nimmt an, dass er vertritt, wenn er vorhanden ist.
* **‚Urteil oder Beschluß‘ (§ 44):** Abs 1 nennt beide, Abs 2 nur das Urteil; `einreichungPflicht44` folgt dem Text (beim Beschluss ‚nicht geregelt‘), RS0060346 erklärt den Beschluss historisch.
* **Leichte Fahrlässigkeit (§ 42 Abs 7):** Der Text regelt sie nicht; `haftungUngegruendet42` gibt ‚nicht geregelt‘, nicht ausgeschlossen.

## Befunde

Das Modul `Beschlussanfechtung41` bildet §§ 40, 41, 42 und 44 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Pflichten nach § 40 (`pflichten40_beispiele`, `pflichten40_wege`):** Aufbewahrung und Kopie bei beiden Wegen, die Niederschrift genau bei der Generalversammlung.
* **Abgleich mit `GmbHG.Gesellschafter` (`mehrheit41_wie_gesellschafter`, `schriftlich41_wie_gesellschafter`, `mehrheit41_grenzen`):** Für alle gültigen Stimmenzahlen fehlt die Mehrheit in der Generalversammlung genau dann, wenn `Gesellschafter.angenommen` nicht annimmt, und bei schriftlicher einfacher Mehrheit genau dann, wenn `Gesellschafter.schriftlichEinfach` nicht erfüllt ist. Keine Abweichung. `Gesellschafter` führt §§ 41 und 42 als nicht modelliert; das Modul ergänzt es, ohne es zu ändern.
* **Vertragswidriger Beschluss (`vertragswidrig41_grenze`):** 75 zu 25 Stimmen mit eingehaltenen übrigen Vorschriften ist keine Vertragswidrigkeit nach Z 2, 74 zu 26 schon.
* **Klagebefugnis (`befugnis41_beispiele`, `widerspruch41_zeitpunkt`, `organe41_immer`):** Organe sind bei jedem Weg und in jeder Sicht klageberechtigt; einzelne Geschäftsführer und Aufsichtsratsmitglieder nur bei der Maßregel; unmögliche Verbindungen von Kläger und Weg geben `none`.
* **Frist (`fristbeginn41_beispiele`, `frist41_feiertag`, `frist41_freie_tage`, `fristGewahrt41_sichten`, `verspaetet41_ausgeschlossen`):** Absendung am 8. 11. 2026: Ende am Feiertag 8. 12., verschoben auf den 9. 12.; Klage am Absendetag rechtzeitig, am Tag davor `none`. Absendung am 1. 12. 2026 und am 5. 11. 2026: Ende auf Neujahr bzw. einem Samstag, `offen` bis Montag. Eine feststehend verspätete Klage ist in jeder Sicht ausgeschlossen.
* **Verbindung mit `GmbHG.Pflichten21` (`pflichten21_mit_frist41`):** Die Anfechtbarkeit des Feststellungsbeschlusses nach `Pflichten21.feststellungsbeschlussAnfechtbar22` wird als Grund nach § 41 eingesetzt; die Klage gelingt am letzten Tag der Frist und ist einen Tag später ausgeschlossen.
* **Verfahren (`verfahren42_beispiele`, `zustaendig42_sichten`, `sicherheit42_beispiele`, `urteil42_sichten`):** Die Folgen des Nichterlags rechnet `ZPO.Sicherheitsleistung56.folge60` (Klage gilt als zurückgenommen, Erlag am letzten Tag erfüllt).
* **Wirkung des Urteils (`unwirksam42_beispiele`, `ex_tunc42`):** Nach der Rechtsprechung ist der Beschluss für alle Tage ab dem Beschluss unwirksam, sobald ein rechtskräftiges Urteil ergangen ist.
* **Haftung und Löschung (`haftung42_beispiele`, `paragraph44_beispiele`):** Die ungeteilte Hand rechnet `Haftung25.restschuld25`; Urteil und Beschluss löschen gleich.
* **Ältere Module:** Kein Modul rechnet §§ 40 bis 44. Nur im Text erwähnt: `Gesellschafter` (§§ 41, 42 nicht modelliert), `Pflichten21` (RS0142784, verbunden), `FlexKapGG.Anteile` (kein Anfechtungsrecht der Unternehmenswert-Anteile, ohne Funktion), `Ausschuesse30g` (keine Analogie der §§ 41 ff auf Beschlüsse des Aufsichtsrats), `Vertretung18` (absolut nichtiger Beschluss). Nichts davon rechnet anders als dieses Modul.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Folge gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). Ob ein Grund, ein zwingender Schluss, ein Nachteil, Kausalität oder Verschulden vorliegt, ist je Merkmal eine Wertung ohne Voreinstellung. Die Sicht (`Sicht41`) ist Eingabe ohne Voreinstellung.
* Zählweise der Monatsfrist: der Tag, der der Zahl nach dem Tag der Absendung entspricht, einen Monat später (§ 902 ABGB; `Datum.plusMonate`, fehlt der Tag, der letzte Tag des Monats). Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`. Klagetag ist der Tag des Einlangens bei Gericht (RS0060020, zur früheren Fassung). Eine Klage vor dem Beginn rechnet die Frist nicht (`none`).
* Stimmen werden gezählt wie in `GmbHG.Gesellschafter`; bei schriftlicher Abstimmung zählen nicht abgegebene Stimmen gegen den Beschluss (§ 34 Abs 2).
* Beträge in Cent, Tage als Tagnummer (`AVG.Fristen.tagNr`).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterStand42`, Verzeichnis `~/scratch/mut/gmbhg/Beschlussanfechtung41`): 174 Mutanten, 130 gültig, 124 getötet, 6 überlebt, 44 ungültig (Fehler in einer Definition). Ein erster Lauf ließ einen weiteren Mutanten überleben (`nichtigerklaerungBeide41` mit der Sicht des Wortlauts statt der Rechtsprechung); ihn tötet jetzt der letzte Fall in `nichtigerklaerung41_beispiele`.

* **Nachlauf nach dem Review (`-j 2`, `~/scratch/mut/gmbhg-p3/review`):** `--def loeschung44`: 4 Mutanten, 4 gültig, alle getötet.

* **Überlebende, gleichwertig (6):** Vertauschte Argumente von `Wertung.und` bzw. `Wertung.oder` in `anfechtungsgrund41` (zweimal, einmal mit umgestellter Klammerung), `feststellungOhneFrist41`, `klageberechtigt41`, `nichtigerklaerung41` und `haftungUngegruendet42`; gleichwertig nach `und_oder_symmetrisch41` (Symmetrie und Assoziativität).
* **Definitionen ohne gültigen Werkzeug-Mutanten (5), Hand-Mutanten:** In Kopien unter `~/scratch/gmbhg/tmp-Beschlussanfechtung41/` je ein Zweig verändert: `richtigerBeklagter42` (2), `zustaendig42` (3), `folgeNichterlag42` (Antrag des Beklagten gestrichen), `gebunden42` (3), `restschuld42` (Leistungen übergangen); alle 10 getötet.
* **Sätze ohne brechenden Mutanten:** `zustaendig42_sichten` (die Hand-Mutanten von `zustaendig42` töten ihn), `und_oder_symmetrisch41` (Allsatz über `Wertung`). Der frühere Satz ‚ausspruch44_unerheblich‘ (ein `rfl` über den ungelesenen Ausspruch) ist nach dem Review mit dem Parameter gestrichen.

## Nicht modelliert

Alle Stellen der §§ 40, 41, 42 und 44 sind modelliert. Nicht gerechnet sind: die Höhe der Sicherheit (freies Ermessen) und ihre Form (RS0107697); die Voraussetzungen und der Gegner der einstweiligen Verfügung nach §§ 384 ff EO über den Wortlaut des § 42 Abs 4 hinaus (RS0060326, RS0132065); die Kosten der Nebenintervention und die Stellung des Nebenintervenienten nach § 20 ZPO (RS0036021); der Inhalt der Niederschrift (RS0108030); die Frist der Feststellungsklage über das Beschlussergebnis (RS0133051 lässt sie offen); die Veröffentlichung nach § 44 Abs 1 über die Pflicht hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41, 42, 44 GmbHG, OGH RS0108032, RS0060260, RS0111607, RS0059771, RS0045318, RS0060077 | `frist41_freie_tage`, `widerspruch41_zeitpunkt`, `ex_tunc42`

namespace AustrianLawLean.GmbHG.Beschlussanfechtung41

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)

/-! ## Niederschrift, Aufbewahrung, Einsicht und Zusendung (§ 40) -/

/-- Auf welchem Weg ein Beschluss der Gesellschafter gefasst wurde. -/
inductive Weg40 where
  /-- In der Generalversammlung. -/
  | generalversammlung
  /-- Durch Abstimmung im schriftlichen Weg (§ 34 Abs 1). -/
  | schriftlich
  deriving DecidableEq, Repr

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht41 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Pflichten der Gesellschaft nach § 40 zu einem gefassten Beschluss. -/
inductive Pflicht40 where
  /-- Abs 1 Satz 1: unverzüglich in eine Niederschrift aufnehmen. -/
  | niederschrift
  /-- Abs 1 Satz 2: geordnet aufbewahren. -/
  | aufbewahrung
  /-- Abs 2: jedem Gesellschafter ohne Verzug eine Kopie mittels eingeschriebenen Briefes zusenden. -/
  | kopieZusenden
  deriving DecidableEq, Repr

/-- **§ 40 Abs 1 Satz 1 und 2, Abs 2:** Welche Pflichten bestehen zu einem Beschluss? Beschlüsse der Generalversammlung sind in eine Niederschrift aufzunehmen (Satz 1 nennt nur sie); die Niederschriften ‚sowie die auf schriftlichem Weg gefaßten Beschlüsse‘ sind geordnet aufzubewahren (Satz 2: beide Wege); die Kopie ist ‚nach Abhaltung der Generalversammlung oder nach einer auf schriftlichem Wege erfolgten Abstimmung‘ zuzusenden (Abs 2: beide Wege). ‚Unverzüglich‘ und ‚ohne Verzug‘ sind keine Zahlen und nicht gerechnet. Eine Folge der Verletzung nennt § 40 nicht (Ordnungsvorschrift; zur Gültigkeit siehe `gueltigOhneNiederschrift40`).
    * @key p40/abs1/satz1
    * @key p40/abs1/satz2
    * @key p40/abs2 -/
def pflichten40 : Weg40 → List Pflicht40
  | .generalversammlung => [.niederschrift, .aufbewahrung, .kopieZusenden]
  | .schriftlich => [.aufbewahrung, .kopieZusenden]

/-- **§ 40 Abs 1 Satz 3:** Jeder Gesellschafter kann in die Niederschriften und die schriftlich gefassten Beschlüsse während der Geschäftsstunden Einsicht nehmen: `besteht` für einen Gesellschafter während der Geschäftsstunden; außerhalb der Geschäftsstunden oder für andere Personen regelt der Satz nichts (‚nicht geregelt‘, kein Umkehrschluss).
    * @key p40/abs1/satz3 -/
def einsichtsrecht40 (istGesellschafter waehrendDerGeschaeftsstunden : Bool) : Ausgang :=
  if istGesellschafter && waehrendDerGeschaeftsstunden then .besteht else .nichtGeregelt

/-- **§ 40 Abs 1 Satz 1, Gültigkeit ohne Niederschrift (zwei Sichten):** Ist ein Beschluss der Generalversammlung gültig, der nicht in die Niederschrift aufgenommen wurde? Der Text nennt keine Folge (‚nicht geregelt‘). OGH RS0060018 (zum Protokollbuch der früheren Fassung): »Generalversammlungsbeschlüsse sind auch ohne Eintragung in das Protokollbuch gültig.« Nach dieser Sicht `besteht` die Gültigkeit insoweit; die Übertragung vom Protokollbuch auf die Niederschrift ist **Analogie** (die Entscheidungen bis 2026 führen den Rechtssatz weiter). Ist der Beschluss aufgenommen, stellt sich die Frage nicht (‚nicht geregelt‘).
    * @key p40/abs1/satz1 -/
def gueltigOhneNiederschrift40 (s : Sicht41) (inNiederschriftAufgenommen : Bool) : Ausgang :=
  if inNiederschriftAufgenommen then .nichtGeregelt
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht

/-- Was die Zusendung nach § 40 Abs 2 enthalten muss. -/
inductive Angabe40 where
  /-- Eine Kopie der gefassten Beschlüsse. -/
  | kopie
  /-- Die Angabe des Tages der Aufnahme in die Niederschrift. -/
  | tagDerAufnahme
  /-- Die Zusendung mittels eingeschriebenen Briefes. -/
  | eingeschriebenerBrief
  deriving DecidableEq, Repr

/-- Die Zusendung an einen Gesellschafter (Tatsachen ohne Voreinstellung). -/
structure Zusendung40 where
  kopieDerBeschluesse : Bool
  tagDerAufnahmeAngegeben : Bool
  eingeschrieben : Bool
  deriving DecidableEq, Repr

/-- **§ 40 Abs 2:** Was an der Zusendung fehlt. Die Angabe des Tages der Aufnahme in die Niederschrift wird nur bei Beschlüssen der Generalversammlung verlangt: Schriftlich gefasste Beschlüsse kommen nach Abs 1 Satz 1 in keine Niederschrift (Lesart, siehe Spannungen). Eine Ordnungsvorschrift ohne eigene Folge; die Folge für die Klagefrist rechnet `fristbeginn41`.
    * @key p40/abs2 -/
def fehlendeAngaben40 (w : Weg40) (z : Zusendung40) : List Angabe40 :=
  (if z.kopieDerBeschluesse then [] else [.kopie]) ++
  (if w = .generalversammlung && !z.tagDerAufnahmeAngegeben then [.tagDerAufnahme] else []) ++
  (if z.eingeschrieben then [] else [.eingeschriebenerBrief])

/-! ## Anfechtungsgründe (§ 41 Abs 1) -/

/-- **§ 41 Abs 1 Z 1 mit § 34 Abs 2, § 39 Abs 1 und § 50 Abs 1 (`GmbHG.Gesellschafter`):** Fehlt dem Beschluss die nach Gesetz oder Gesellschaftsvertrag erforderliche Mehrheit, ist er ‚nach diesem Gesetze oder dem Gesellschaftsvertrage als nicht zu stande gekommen anzusehen‘ (`ja`). In der Generalversammlung zählt die Mehrheit der abgegebenen Stimmen (`Gesellschafter.angenommen`), bei schriftlicher Abstimmung die Gesamtzahl aller Stimmen (§ 34 Abs 2: jede nicht abgegebene Ja-Stimme zählt wie eine Nein-Stimme). Mit der Mehrheit ist dieser Grund `nein`; andere Gründe der Z 1 bleiben eigene Eingaben (`anfechtungsgrund41`). Mehr Ja- und Nein-Stimmen als Stimmen insgesamt: unmögliche Eingabe, `none`.
    * @key p41/abs1/z1 -/
def mehrheitFehlt41 (w : Weg40) (m : Gesellschafter.Mehrheit) (ja nein gesamt : Nat) : Option Wertung :=
  if gesamt < ja + nein then none
  else match w with
    | .generalversammlung => some (Wertung.ofBool (!Gesellschafter.angenommen m ja nein))
    | .schriftlich => some (Wertung.ofBool (!Gesellschafter.angenommen m ja (gesamt - ja)))

/-- **§ 41 Abs 1 Z 2 zweiter Fall mit § 50 Abs 1 (`GmbHG.Gesellschafter`):** Steht der Beschluss mit dem Gesellschaftsvertrag in Widerspruch, ‚ohne daß bei der Beschlußfassung die Vorschriften über die Abänderung des Gesellschaftsvertrages eingehalten worden wären‘? Die Mehrheit von drei Vierteln der abgegebenen Stimmen rechnet `Gesellschafter.angenommen` mit `Gesellschafter.Mehrheit.dreiViertel`; die übrigen Vorschriften über die Abänderung (weitere Erfordernisse des Vertrags, Form) sind eine Wertung. `ja`, wenn der Widerspruch besteht und die Vorschriften nicht eingehalten sind.
    * @key p41/abs1/z2 -/
def vertragswidrig41 (widerspruchZumVertrag : Wertung) (ja nein : Nat) (uebrigeAenderungsvorschriftenEingehalten : Wertung) : Wertung :=
  Wertung.und widerspruchZumVertrag
    (Wertung.nicht (Wertung.und (Wertung.ofBool (Gesellschafter.angenommen .dreiViertel ja nein)) uebrigeAenderungsvorschriftenEingehalten))

/-- **§ 41 Abs 1 Satz 1, Z 1 und Z 2:** Liegt ein Grund vor, aus dem die Nichtigerklärung verlangt werden kann? Z 1: die fehlende Mehrheit (`mehrheitFehlt41`) oder ein anderer Grund, aus dem der Beschluss als nicht zustande gekommen anzusehen ist (Wertung, etwa Einberufungs- oder Ankündigungsmängel, die nach OGH RS0111765 nur anfechtbar machen); Z 2: Verletzung zwingender Vorschriften des Gesetzes durch den Inhalt (Wertung; nach OGH RS0120599 auch die treuwidrige Stimmabgabe, nach RS0106227 der Stimmrechtsmissbrauch) oder Widerspruch zum Gesellschaftsvertrag ohne Einhaltung der Abänderungsvorschriften (`vertragswidrig41`). Nach OGH RS0059771 ist ein Formverstoß ohne Kausalzusammenhang mit einem Rechtsnachteil kein Anfechtungsgrund: In der Sicht der Rechtsprechung braucht ein anderer Grund der Z 1, der ein Formverstoß ist, zusätzlich die Wertung der Kausalität; der Wortlaut kennt sie nicht (siehe Spannungen). Kleene-‚oder‘ über alle Gründe.
    * @key p41/abs1/satz1
    * @key p41/abs1/z1
    * @key p41/abs1/z2 -/
def anfechtungsgrund41 (s : Sicht41) (mehrheitFehlt andererGrundZ1 : Wertung) (andererGrundIstFormverstoss : Bool) (kausal : Wertung)
    (inhaltVerletztZwingendesGesetz vertragswidrig : Wertung) : Wertung :=
  let anderer : Wertung := match s with
    | .wortlaut => andererGrundZ1
    | .rechtsprechung => if andererGrundIstFormverstoss then Wertung.und andererGrundZ1 kausal else andererGrundZ1
  Wertung.oder mehrheitFehlt (Wertung.oder anderer (Wertung.oder inhaltVerletztZwingendesGesetz vertragswidrig))

/-- Ein Ausgang eines anderen Moduls als ein einzelner Anfechtungsgrund: `besteht` ist `ja`, `offen` ist `offen`; sonst ist dieser eine Grund nicht dargetan (`nein` nur für diesen Grund; andere Gründe sind eigene Eingaben von `anfechtungsgrund41`).
    * Keine Stelle des Gesetzes; Baustein für die Verbindung mit `GmbHG.Pflichten21`. -/
def grundAusAusgang41 : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nein

/-- **OGH RS0111607 und RS0060167 (Scheinbeschluss):** Kann die Nichtigkeit eines Beschlusses mit Feststellungsklage ohne die Monatsfrist geltend gemacht werden? Der Wortlaut kennt nur die Klage nach § 41 mit der Frist des Abs 4 (‚nicht geregelt‘). Nach RS0111607 kann bei einem Scheinbeschluss die Nichtigkeit, »wenn die Voraussetzungen des § 228 ZPO gegeben sind, mit Feststellungsklage geltend gemacht werden«, für die die einmonatige Frist nicht gilt; nach RS0060167 ist die Anfechtung nur dort entbehrlich, wo eine rechtlich unbeachtliche Willensäußerung vorliegt. Beide Merkmale sind Wertungen (`besteht` nur, wenn beide `ja` sind).
    * @key p41/abs1/z1
    * @key p41/abs4 -/
def feststellungOhneFrist41 (s : Sicht41) (unbeachtlicheWillensaeusserung voraussetzungenParagraph228 : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => folgeWenn (Wertung.und unbeachtlicheWillensaeusserung voraussetzungenParagraph228)

/-! ## Klagebefugnis (§ 41 Abs 2 und 3) -/

/-- Wann ein erschienener Gesellschafter Widerspruch zu Protokoll gegeben hat. -/
inductive Widerspruch41 where
  | keiner
  /-- Vor der Beschlussfassung; `zwingenderSchluss`: ob sich aus der Erklärung oder dem Verhalten zwingend ergibt, dass der Widerspruch auch nach der Beschlussfassung erhoben werde (Wertung, OGH RS0060183). -/
  | vorDerBeschlussfassung (zwingenderSchluss : Wertung)
  /-- Nach der Beschlussfassung und vor dem Schluss der Versammlung. -/
  | nachDerBeschlussfassung
  /-- Erst nach dem Schluss der Versammlung. -/
  | nachDemSchluss
  deriving DecidableEq, Repr

/-- Wer klagt (§ 41 Abs 2 und 3). -/
inductive Klaeger41 where
  /-- Abs 2 Satz 1: ein Gesellschafter, der in der Versammlung erschienen ist. -/
  | erschienenerGesellschafter (w : Widerspruch41)
  /-- Abs 2 Satz 1: ein nicht erschienener Gesellschafter; ob er unberechtigterweise nicht zugelassen oder durch Mängel in der Berufung am Erscheinen gehindert wurde, ist je eine Wertung. -/
  | nichtErschienenerGesellschafter (unberechtigtNichtZugelassen durchBerufungsmaengelGehindert : Wertung)
  /-- Abs 2 Satz 2: ein Gesellschafter bei schriftlicher Abstimmung. -/
  | gesellschafterSchriftlich (stimmeDagegen uebergangen : Bool)
  /-- Abs 3: die Geschäftsführer (als Organ). -/
  | geschaeftsfuehrerAlsOrgan
  /-- Abs 3: der Aufsichtsrat (als Organ). -/
  | aufsichtsrat
  /-- Abs 3: ein einzelner Geschäftsführer; ob der Beschluss eine Maßregel zum Gegenstand hat, durch deren Ausführung die Geschäftsführer oder Aufsichtsratsmitglieder ersatzpflichtig oder strafbar würden, ist eine Wertung. -/
  | einzelnerGeschaeftsfuehrer (massregelErsatzpflichtigOderStrafbar : Wertung)
  /-- Abs 3: ein einzelnes Mitglied des Aufsichtsrats; Wertung wie beim einzelnen Geschäftsführer. -/
  | aufsichtsratsmitglied (massregelErsatzpflichtigOderStrafbar : Wertung)
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 41 Abs 2 und 3:** Ist der Kläger klageberechtigt? Abs 2 Satz 1: der erschienene Gesellschafter mit Widerspruch zu Protokoll; der nicht erschienene, der unberechtigterweise nicht zugelassen oder durch Mängel der Berufung am Erscheinen gehindert wurde (Kleene-‚oder‘). Abs 2 Satz 2: bei schriftlicher Abstimmung, wer dagegen gestimmt hat oder übergangen wurde. Abs 3: die Geschäftsführer und der Aufsichtsrat, einzelne Geschäftsführer und Aufsichtsratsmitglieder nur bei einer Maßregel, die sie ersatzpflichtig oder strafbar machen würde (Wertung). Die Aufzählung enthält kein ‚nur‘: Wer nicht darunter fällt, für den regelt § 41 nichts (‚nicht geregelt‘).
    Zeitpunkt des Widerspruchs: Der Wortlaut nennt keinen (jeder Widerspruch zu Protokoll genügt). Nach OGH RS0060260 kann der Widerspruch »nicht schon vor der Beschlußfassung erhoben« werden (dann ‚nicht geregelt‘), nach RS0060183 kann ein früherer bei zwingendem Schluss »allenfalls berücksichtigt werden« (`offen`, wenn der Schluss zwingend oder offen ist), nach RS0060255 muss er »nach der Beschlußfassung nur vor Schluß der Generalversammlung« gesetzt sein (danach ‚nicht geregelt‘). Ein erschienener oder nicht erschienener Gesellschafter bei schriftlicher Abstimmung und ein schriftlich Abstimmender bei einer Generalversammlung sind unmögliche Eingaben: `none`.
    * @key p41/abs2/satz1
    * @key p41/abs2/satz2
    * @key p41/abs3 -/
def klageberechtigt41 (s : Sicht41) (w : Weg40) (k : Klaeger41) : Option Ausgang :=
  match k, w with
  | .erschienenerGesellschafter _, .schriftlich => none
  | .nichtErschienenerGesellschafter _ _, .schriftlich => none
  | .gesellschafterSchriftlich _ _, .generalversammlung => none
  | .erschienenerGesellschafter wi, .generalversammlung =>
      match wi, s with
      | .keiner, _ => some .nichtGeregelt
      | .nachDerBeschlussfassung, _ => some .besteht
      | _, .wortlaut => some .besteht
      | .vorDerBeschlussfassung z, .rechtsprechung => some (if z = .nein then .nichtGeregelt else .offen)
      | .nachDemSchluss, .rechtsprechung => some .nichtGeregelt
  | .nichtErschienenerGesellschafter a b, .generalversammlung => some (folgeWenn (Wertung.oder a b))
  | .gesellschafterSchriftlich d u, .schriftlich => some (if d || u then .besteht else .nichtGeregelt)
  | .geschaeftsfuehrerAlsOrgan, _ => some .besteht
  | .aufsichtsrat, _ => some .besteht
  | .einzelnerGeschaeftsfuehrer m, _ => some (folgeWenn m)
  | .aufsichtsratsmitglied m, _ => some (folgeWenn m)
  | .andere, _ => some .nichtGeregelt

/-! ## Klagefrist (§ 41 Abs 4 mit § 40 Abs 2) -/

/-- **§ 41 Abs 4 mit § 40 Abs 2 (Beginn):** Der Tag, an dem die Monatsfrist beginnt: der Tag der Absendung der Kopie gemäß § 40 Abs 2. Nach dem Wortlaut nur eine Kopie mittels eingeschriebenen Briefes (sonst ist es keine Kopie ‚gemäß § 40 Abs. 2‘, die Frist beginnt nicht: `none`). Nach OGH RS0108032 beginnt die Frist mit der Absendung des eingeschriebenen Briefes; »wird der Brief nicht eingeschrieben geschickt, so schadet dies nicht, wenn der Adressat den Brief erhalten hat und dies auch nicht bestreitet« (siehe Spannungen). Ohne Absendung: `none`.
    * @key p41/abs4
    * @key p40/abs2 -/
def fristbeginn41 (s : Sicht41) (absendung : Option Datum) (eingeschrieben erhaltenUndNichtBestritten : Bool) : Option Datum :=
  match absendung with
  | none => none
  | some d =>
      if eingeschrieben then some d
      else match s with
        | .wortlaut => none
        | .rechtsprechung => if erhaltenUndNichtBestritten then some d else none

/-- **§ 41 Abs 4 (Ende, ein Rahmen):** Das rechnerische Ende ist der Tag, der der Zahl nach dem Tag der Absendung entspricht, einen Monat später (`Datum.plusMonate`, Klemmregel: fehlt der Tag, der letzte Tag des Monats; Annahme nach der Zählweise des § 902 ABGB); fällt er auf einen freien Tag, verschiebt ihn der Rahmen `r`.
    * @key p41/abs4 -/
def fristendeNach41 (r : Regel) (k : Fristkalender) (beginn : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k beginn (fun d => Datum.plusMonate d 1)

/-- **§ 41 Abs 4 (Ende, offener Rahmen):** Ein Ende am Sonntag oder Feiertag rückt nach beiden Rahmen auf den nächsten Werktag (§ 903 Satz 3 ABGB: `Regel.abgb903`; Art 5 EuFrÜb: `Regel.art5`); ob auch ein Samstag (und der notifizierte Karfreitag) verschiebt, entscheiden weder der Text noch ein gelesener Rechtssatz zu dieser Frist. `Ende.aus` des frühesten und des spätesten Endes, `offen` dazwischen; dieselbe Linie wie `Haftung25.fuenfJahreAb25`.
    * @key p41/abs4 -/
def fristende41 (k : Fristkalender) (beginn : Datum) : Ende :=
  let a := fristendeNach41 .abgb903 k beginn
  let z := fristendeNach41 .art5 k beginn
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 41 Abs 4 (Rechtzeitigkeit):** Ist die Klage am Tag `klage` (Tag des Einlangens bei Gericht, Annahme nach OGH RS0060020) binnen der Frist erhoben? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen. Hat die Frist nicht begonnen (`none` als Beginn) oder liegt die Klage vor dem Beginn, rechnet die Frist nichts: `none` (dieselbe Linie wie die Fristen der §§ 24 bis 33); ob eine solche Klage zulässig ist, sagt `fristGewahrt41`.
    * @key p41/abs4 -/
def klageRechtzeitig41 (k : Fristkalender) (beginn : Option Datum) (klage : Datum) : Option Wertung :=
  match beginn with
  | none => none
  | some b => if klage.toTag < b.toTag then none else some ((fristende41 k b).rechtzeitig klage.toTag)

/-- **§ 41 Abs 4 (Frist gewahrt, zwei Sichten):** Ist die Frist gewahrt? Ist sie gerechnet (`some`), deren Ergebnis. Läuft sie (noch) nicht, weil keine Kopie abgesendet ist oder die Klage vor der Absendung liegt: Der Wortlaut (‚binnen einem Monat vom Tag der Absendung‘) entscheidet nicht, ob eine frühere Klage genügt (`offen`); nach OGH RS0060301 (zur früheren Fassung mit Protokollbuch und Handelsregister) »kann erhoben werden, bevor noch der bekämpfte Gesellschafterbeschluß … eingetragen wurde« (`ja`; die Übertragung auf die Absendung der Kopie ist **Analogie**).
    * @key p41/abs4 -/
def fristGewahrt41 (s : Sicht41) (rechtzeitig : Option Wertung) : Wertung :=
  match rechtzeitig, s with
  | some w, _ => w
  | none, .wortlaut => .offen
  | none, .rechtsprechung => .ja

/-! ## Die Klage auf Nichtigerklärung (§ 41) -/

/-- **§ 41 Abs 1 bis 4 zusammen:** Kann die Nichtigerklärung mittels Klage verlangt werden? Die Frist ist eine notwendige Bedingung (‚muß binnen einem Monat … erhoben werden‘): Ist sie feststehend versäumt, ist die Klage `ausgeschlossen`, gleich wie Grund und Befugnis gewertet sind (nach OGH RS0060124 bleibt der Beschluss dann wirksam). Sonst braucht es die Klagebefugnis (Abs 2 und 3; ausgeschlossen oder ‚nicht geregelt‘ schlägt durch) und einen Grund (Abs 1: ohne Grund ‚nicht geregelt‘); `besteht`, wenn Befugnis, Grund und Frist feststehen.
    * @key p41/abs1/satz1
    * @key p41/abs4 -/
def nichtigerklaerung41 (s : Sicht41) (grund : Wertung) (befugnis : Ausgang) (rechtzeitig : Option Wertung) : Ausgang :=
  let f := fristGewahrt41 s rechtzeitig
  if f = .nein then .ausgeschlossen
  else match befugnis with
    | .ausgeschlossen => .ausgeschlossen
    | .nichtGeregelt => .nichtGeregelt
    | .offen => if grund = .nein then .nichtGeregelt else .offen
    | .besteht => folgeWenn (Wertung.und grund f)

/-- **§ 41, Wortlaut und Rechtsprechung zusammen:** Gehen beide Sichten gleich aus, deren Ergebnis; sonst `offen` (die Rechtsprechung zu Fristbeginn und Zeitpunkt des Widerspruchs erging zum Teil zu früheren Fassungen).
    * @key p41/abs1/satz1
    * @key p41/abs4 -/
def nichtigerklaerungBeide41 (grundW grundR : Wertung) (befugnisW befugnisR : Ausgang) (rechtzeitigW rechtzeitigR : Option Wertung) : Ausgang :=
  let a := nichtigerklaerung41 .wortlaut grundW befugnisW rechtzeitigW
  let b := nichtigerklaerung41 .rechtsprechung grundR befugnisR rechtzeitigR
  if a = b then a else .offen

/-! ## Verfahren (§ 42) -/

/-- Gegen wen die Klage gerichtet ist. -/
inductive Beklagter42 where
  | gesellschaft
  | geschaeftsfuehrer
  | gesellschafter
  | andere
  deriving DecidableEq, Repr

/-- **§ 42 Abs 1 Satz 1:** Die Klage ‚ist gegen die Gesellschaft zu richten‘: gegen die Gesellschaft `besteht` (richtiger Beklagter), gegen jeden anderen `ausgeschlossen` (der Satz bestimmt den Beklagten zwingend; OGH RS0060029 und RS0060253 bestätigen das).
    * @key p42/abs1/satz1 -/
def richtigerBeklagter42 : Beklagter42 → Ausgang
  | .gesellschaft => .besteht
  | _ => .ausgeschlossen

/-- Wer die Gesellschaft im Rechtsstreit vertritt. -/
inductive Vertreter42 where
  | geschaeftsfuehrer
  | aufsichtsrat
  /-- Ein anderer vorhandener Vertreter der Gesellschaft (Satz 3 setzt ihn voraus). -/
  | andererVertreter
  /-- Ein vom Gericht ernannter Kurator. -/
  | kurator
  deriving DecidableEq, Repr

/-- **§ 42 Abs 1 Satz 2 und 3:** Wer vertritt die Gesellschaft? Die Geschäftsführer; klagen Geschäftsführer selbst, der Aufsichtsrat. Klagen Geschäftsführer und Aufsichtsratsmitglieder, ernennt das Gericht einen Kurator; ebenso, wenn Geschäftsführer klagen, kein Aufsichtsrat besteht und kein anderer Vertreter vorhanden ist. Ist ein anderer Vertreter vorhanden, vertritt er (Annahme: Satz 3 setzt das voraus). Klagende Aufsichtsratsmitglieder ohne Aufsichtsrat: unmögliche Eingabe, `none`.
    * @key p42/abs1/satz2
    * @key p42/abs1/satz3 -/
def vertreter42 (geschaeftsfuehrerKlagen aufsichtsratsmitgliederKlagen aufsichtsratBesteht andererVertreterVorhanden : Bool) : Option Vertreter42 :=
  if aufsichtsratsmitgliederKlagen && !aufsichtsratBesteht then none
  else if geschaeftsfuehrerKlagen && aufsichtsratsmitgliederKlagen then some .kurator
  else if !geschaeftsfuehrerKlagen then some .geschaeftsfuehrer
  else if aufsichtsratBesteht then some .aufsichtsrat
  else if andererVertreterVorhanden then some .andererVertreter
  else some .kurator

/-- Wo die Klage erhoben wird. -/
inductive Gericht42 where
  /-- Der zur Ausübung der Handelsgerichtsbarkeit zuständige Gerichtshof des Sitzes der Gesellschaft. -/
  | gerichtshofAmSitz
  | anderesGericht
  | schiedsgericht
  deriving DecidableEq, Repr

/-- **§ 42 Abs 2:** Ist das Gericht zuständig? ‚Ausschließlich‘ der Gerichtshof des Sitzes (Handelsgerichtsbarkeit): dort `besteht`, jedes andere staatliche Gericht `ausgeschlossen`. Ein Schiedsgericht ist nach dem Wortlaut ebenso ausgeschlossen; nach OGH RS0045318 »kann die Zuständigkeit eines Schiedsgerichtes vereinbart werden« (`besteht`, wenn die Schiedsvereinbarung wirksam ist; Wertung). Siehe Spannungen.
    * @key p42/abs2 -/
def zustaendig42 (s : Sicht41) (g : Gericht42) (schiedsvereinbarungWirksam : Wertung) : Ausgang :=
  match g, s with
  | .gerichtshofAmSitz, _ => .besteht
  | .anderesGericht, _ => .ausgeschlossen
  | .schiedsgericht, .wortlaut => .ausgeschlossen
  | .schiedsgericht, .rechtsprechung => folgeWenn schiedsvereinbarungWirksam

/-- **§ 42 Abs 3 Satz 1:** Das Gericht ‚kann auf Antrag anordnen‘, dass der Kläger wegen des der Gesellschaft drohenden Nachteils eine Sicherheit leistet, deren Höhe es nach freiem Ermessen bestimmt (die Höhe ist nicht gerechnet): Befugnis `besteht` bei Antrag und drohendem Nachteil (Wertung); ohne Antrag ‚nicht geregelt‘.
    * @key p42/abs3/satz1 -/
def sicherheitAnordenbar42 (antrag : Bool) (drohenderNachteil : Wertung) : Ausgang :=
  if antrag then folgeWenn drohenderNachteil else .nichtGeregelt

/-- **§ 42 Abs 3 Satz 2:** Für die Frist zum Erlag, die eidliche Bekräftigung der Unfähigkeit zum Erlag und die Folgen des Nichterlags gelten die Vorschriften der ZPO über die Sicherheitsleistung für Prozesskosten: gerechnet mit `ZPO.Sicherheitsleistung56.folge60` (§ 60 ZPO, mit der Spannung zu RS0036088 dort). Der Verweis ist ganz übernommen; `Sicherheitsleistung56.Stand60` trägt Zustellung, Frist, Erlag, Eid, Einvernehmung und Antrag.
    * @key p42/abs3/satz2 -/
def folgeNichterlag42 (k : Fristkalender) (st : ZPO.Sicherheitsleistung56.Stand60) : ZPO.Sicherheitsleistung56.Folge60 :=
  ZPO.Sicherheitsleistung56.folge60 k st

/-- **§ 42 Abs 4:** Das Gericht ‚kann‘ die Ausführung des angefochtenen Beschlusses durch einstweilige Verfügung aufschieben, wenn ein der Gesellschaft drohender unwiederbringlicher Nachteil glaubhaft gemacht wird: Befugnis `besteht` bei angefochtenem Beschluss und glaubhaft gemachtem Nachteil (Wertung); ohne Anfechtung ‚nicht geregelt‘. Die Voraussetzungen der §§ 384 ff EO sind nicht modelliert.
    * @key p42/abs4 -/
def aufschiebung42 (beschlussAngefochten : Bool) (unwiederbringlicherNachteilGlaubhaft : Wertung) : Ausgang :=
  if beschlussAngefochten then folgeWenn unwiederbringlicherNachteilGlaubhaft else .nichtGeregelt

/-- **§ 42 Abs 5:** Jeder Gesellschafter kann dem Rechtsstreit auf seine Kosten als Nebenintervenient beitreten: `besteht` für Gesellschafter; für andere regelt der Absatz nichts. Die Kosten trägt er selbst (keine Rechenregel).
    * @key p42/abs5 -/
def nebenintervention42 (istGesellschafter : Bool) : Ausgang :=
  if istGesellschafter then .besteht else .nichtGeregelt

/-- Welches Urteil ergangen ist. -/
inductive Urteil42 where
  /-- Das die Nichtigkeit erklärende Urteil. -/
  | nichtigerklaerend
  | abweisend
  /-- Ein Urteil auf Feststellung des Ergebnisses einer Beschlussfassung (OGH RS0133051). -/
  | feststellendBeschlussergebnis
  deriving DecidableEq, Repr

/-- Wen das Urteil betreffen soll. -/
inductive Person42 where
  | gesellschafter
  /-- Ein Nebenintervenient (§ 20 ZPO), der nicht Gesellschafter ist. -/
  | nebenintervenient
  | dritter
  deriving DecidableEq, Repr

/-- **§ 42 Abs 6:** Wirkt das Urteil für und gegen die Person? Das die Nichtigkeit erklärende Urteil wirkt für und gegen sämtliche Gesellschafter (`besteht`). Nach OGH RS0060333 gilt Abs 6 »auch für die Nebenintervenienten (§ 20 ZPO)«, nach RS0133051 wirkt auch das Urteil auf Feststellung des Beschlussergebnisses »für und gegen sämtliche Gesellschafter«; der Wortlaut regelt beides nicht. Das abweisende Urteil und Dritte regelt Abs 6 nicht.
    * @key p42/abs6 -/
def gebunden42 (s : Sicht41) (u : Urteil42) (p : Person42) : Ausgang :=
  match u, p, s with
  | .nichtigerklaerend, .gesellschafter, _ => .besteht
  | .nichtigerklaerend, .nebenintervenient, .rechtsprechung => .besteht
  | .feststellendBeschlussergebnis, .gesellschafter, .rechtsprechung => .besteht
  | _, _, _ => .nichtGeregelt

/-- **§ 42 Abs 6 und § 44 Abs 1 mit OGH RS0060077 und RS0060124:** Ist der Beschluss am Tag `tag` unwirksam? Ab dem Tag des rechtskräftigen, die Nichtigkeit erklärenden Urteils ist er es nach beiden Sichten (`besteht`; der Text spricht vom ‚für nichtig erklärten‘ Beschluss). Für die Zeit davor sagt der Wortlaut nichts (‚nicht geregelt‘); nach RS0060077 »bewirkt erst das stattgebende rechtskräftige Urteil und zwar ex tunc« die Unwirksamkeit: ohne Urteil `ausgeschlossen` (nach RS0060124 bleibt der Beschluss bei versäumter Frist wirksam), mit Urteil auch für die Tage ab dem Beschluss `besteht`. Ein Tag vor dem Beschluss oder ein Urteil vor dem Beschluss: unmögliche Eingabe, `none`.
    * @key p42/abs6
    * @key p44/abs1 -/
def unwirksam42 (s : Sicht41) (beschluss : Datum) (rechtskraeftigesUrteil : Option Datum) (tag : Datum) : Option Ausgang :=
  if tag.toTag < beschluss.toTag then none
  else match rechtskraeftigesUrteil with
    | none => some (match s with | .wortlaut => .nichtGeregelt | .rechtsprechung => .ausgeschlossen)
    | some u =>
        if u.toTag < beschluss.toTag then none
        else if u.toTag ≤ tag.toTag then some .besteht
        else some (match s with | .wortlaut => .nichtGeregelt | .rechtsprechung => .besteht)

/-- **§ 42 Abs 7:** Haften Kläger der Gesellschaft für den Schaden aus einer ungegründeten Anfechtung? `besteht` für einen Kläger, dem böse Absicht oder grobe Fahrlässigkeit zur Last fällt (Kleene-‚oder‘), wenn der Schaden durch die Anfechtung entstanden ist (Wertung). Ohne ungegründete Anfechtung, ohne Schaden oder bei feststehend weder böser Absicht noch grober Fahrlässigkeit regelt der Absatz nichts (‚nicht geregelt‘: kein ‚nur‘). Derselbe Baustein dient § 47 Abs 5 und § 48 Abs 5 (`GmbHG.Minderheitsrechte45`).
    * @key p42/abs7 -/
def haftungUngegruendet42 (ungegruendet : Bool) (boeseAbsicht grobeFahrlaessigkeit schaden : Wertung) : Ausgang :=
  if ungegruendet then folgeWenn (Wertung.und (Wertung.oder boeseAbsicht grobeFahrlaessigkeit) schaden) else .nichtGeregelt

/-- **§ 42 Abs 7 (‚persönlich zur ungeteilten Hand‘):** Was die Gesellschaft von jedem haftenden Kläger noch verlangen kann: der Schaden abzüglich aller Leistungen der Kläger, gerechnet mit `Haftung25.restschuld25` (dieselbe Rechnung wie § 10 Abs 4 und § 25 Abs 2); mehr geleistet als der Schaden: `none`.
    * @key p42/abs7 -/
def restschuld42 (schaden : Nat) (geleistet : List Nat) : Option Nat :=
  Haftung25.restschuld25 schaden geleistet

/-! ## Löschung und Einreichung (§ 44) -/

/-- Wodurch die Nichtigkeit ausgesprochen ist (§ 44 Abs 1). -/
inductive Ausspruch44 where
  | urteil
  | beschluss
  deriving DecidableEq, Repr

/-- **§ 44 Abs 1:** Ist die Nichtigkeit eines in das Firmenbuch eingetragenen Beschlusses durch Urteil oder Beschluss rechtskräftig ausgesprochen, hat das Gericht die Eintragung von Amts wegen zu löschen und seinen Ausspruch zu veröffentlichen: Pflicht `besteht`, wenn eingetragen und rechtskräftig ausgesprochen; sonst ‚nicht geregelt‘. Ob durch Urteil oder Beschluss, ist für die Löschung gleich (Abs 1 nennt beide); der Ausspruch ist deshalb keine Eingabe (anders bei `einreichungPflicht44`).
    * @key p44/abs1 -/
def loeschung44 (eingetragen rechtskraeftigAusgesprochen : Bool) : Ausgang :=
  if eingetragen && rechtskraeftigAusgesprochen then .besteht else .nichtGeregelt

/-- **§ 44 Abs 2:** Hatte der Beschluss eine Abänderung des Gesellschaftsvertrages zum Inhalt, ist ‚mit dem Urteil‘ der vollständige Wortlaut mit Beurkundung eines Notars zum Firmenbuch einzureichen: Pflicht `besteht` bei Abänderung und Urteil; ist die Nichtigkeit durch Beschluss ausgesprochen, nennt Abs 2 keine Einreichung (‚nicht geregelt‘; Wortlautfrage). Wer einreicht, sagt der Text nicht.
    * @key p44/abs2 -/
def einreichungPflicht44 (a : Ausspruch44) (abaenderungDesVertrags rechtskraeftigAusgesprochen : Bool) : Ausgang :=
  if abaenderungDesVertrags && rechtskraeftigAusgesprochen && a = .urteil then .besteht else .nichtGeregelt

/-- Was zur Einreichung nach § 44 Abs 2 gehört. -/
inductive Teil44 where
  | urteil
  | vollstaendigerWortlaut
  | beurkundungEinesNotars
  deriving DecidableEq, Repr

/-- Die Einreichung (Tatsachen ohne Voreinstellung). -/
structure Einreichung44 where
  urteil : Bool
  vollstaendigerWortlaut : Bool
  beurkundungEinesNotars : Bool
  deriving DecidableEq, Repr

/-- **§ 44 Abs 2:** Was an der Einreichung fehlt: das Urteil, der vollständige Wortlaut des Vertrags unter Berücksichtigung des Urteils und aller bisherigen Änderungen, die Beurkundung eines Notars über diese Tatsache. Eine Liste, kein Ausschluss (der Text nennt keine Folge).
    * @key p44/abs2 -/
def fehlendeTeile44 (e : Einreichung44) : List Teil44 :=
  (if e.urteil then [] else [.urteil]) ++
  (if e.vollstaendigerWortlaut then [] else [.vollstaendigerWortlaut]) ++
  (if e.beurkundungEinesNotars then [] else [.beurkundungEinesNotars])

/-! ## Sätze -/

/-- **§ 40:** Niederschrift nur bei Beschlüssen der Generalversammlung; Aufbewahrung und Kopie bei beiden Wegen; Einsicht für Gesellschafter während der Geschäftsstunden; Gültigkeit ohne Niederschrift nach RS0060018. Zusendung: bei schriftlichen Beschlüssen fehlt die Angabe des Tages nicht. -/
theorem pflichten40_beispiele :
    pflichten40 .generalversammlung = [.niederschrift, .aufbewahrung, .kopieZusenden] ∧
    pflichten40 .schriftlich = [.aufbewahrung, .kopieZusenden] ∧
    einsichtsrecht40 true true = .besteht ∧ einsichtsrecht40 true false = .nichtGeregelt ∧ einsichtsrecht40 false true = .nichtGeregelt ∧
    gueltigOhneNiederschrift40 .wortlaut false = .nichtGeregelt ∧ gueltigOhneNiederschrift40 .rechtsprechung false = .besteht ∧
    gueltigOhneNiederschrift40 .rechtsprechung true = .nichtGeregelt ∧
    fehlendeAngaben40 .generalversammlung ⟨true, false, false⟩ = [.tagDerAufnahme, .eingeschriebenerBrief] ∧
    fehlendeAngaben40 .schriftlich ⟨true, false, true⟩ = [] ∧
    fehlendeAngaben40 .generalversammlung ⟨false, true, true⟩ = [.kopie] := by decide

/-- **Satz (§ 40 Abs 1 und 2, für beide Wege):** Aufbewahrung und Zusendung der Kopie gelten für jeden Beschluss, die Niederschrift genau für die Beschlüsse der Generalversammlung. -/
theorem pflichten40_wege (w : Weg40) :
    Pflicht40.aufbewahrung ∈ pflichten40 w ∧ Pflicht40.kopieZusenden ∈ pflichten40 w ∧
    (Pflicht40.niederschrift ∈ pflichten40 w ↔ w = .generalversammlung) := by
  cases w <;> decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 41 Abs 1 Z 1, Generalversammlung, für alle Eingaben):** Mit gültigen Stimmenzahlen fehlt die Mehrheit genau dann, wenn `Gesellschafter.angenommen` den Beschluss nicht als angenommen rechnet. Ausgewiesen: folgt aus der Definition. -/
theorem mehrheit41_wie_gesellschafter (m : Gesellschafter.Mehrheit) (ja nein gesamt : Nat) (h : ja + nein ≤ gesamt) :
    mehrheitFehlt41 .generalversammlung m ja nein gesamt = some (Wertung.ofBool (!Gesellschafter.angenommen m ja nein)) := by
  unfold mehrheitFehlt41
  have : ¬ gesamt < ja + nein := by omega
  simp [this]

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 41 Abs 1 Z 1 mit § 34 Abs 2, schriftlich, einfache Mehrheit, für alle Eingaben):** Bei schriftlicher Abstimmung fehlt die einfache Mehrheit genau dann, wenn `Gesellschafter.schriftlichEinfach` (mehr als die Hälfte aller Stimmen) nicht erfüllt ist. Die Rechnung hier zählt die nicht abgegebenen Stimmen als Nein-Stimmen; beide Rechnungen stimmen für alle gültigen Zahlen überein. -/
theorem schriftlich41_wie_gesellschafter (ja nein gesamt : Nat) (h : ja + nein ≤ gesamt) :
    mehrheitFehlt41 .schriftlich .einfach ja nein gesamt = some (Wertung.ofBool (!Gesellschafter.schriftlichEinfach gesamt ja)) := by
  unfold mehrheitFehlt41 Gesellschafter.angenommen Gesellschafter.schriftlichEinfach
  have h1 : ¬ gesamt < ja + nein := by omega
  have h2 : (decide (gesamt - ja < ja)) = decide (gesamt < 2 * ja) := by
    by_cases h3 : gesamt < 2 * ja
    · have : gesamt - ja < ja := by omega
      simp [h3, this]
    · have : ¬ gesamt - ja < ja := by omega
      simp [h3, this]
  simp [h1, h2]

/-- **Grenze (§ 41 Abs 1 Z 1, Mehrheit):** In der Generalversammlung 51 zu 49 angenommen, 50 zu 50 nicht. Schriftlich bei 100 Stimmen: 51 Ja-Stimmen genügen, 50 nicht, auch wenn nur 10 Nein-Stimmen abgegeben sind (§ 34 Abs 2). Drei Viertel: 75 zu 25 genügt, 74 zu 26 nicht. Mehr Stimmen als insgesamt: `none`. -/
theorem mehrheit41_grenzen :
    mehrheitFehlt41 .generalversammlung .einfach 51 49 100 = some .nein ∧ mehrheitFehlt41 .generalversammlung .einfach 50 50 100 = some .ja ∧
    mehrheitFehlt41 .schriftlich .einfach 51 0 100 = some .nein ∧ mehrheitFehlt41 .schriftlich .einfach 50 10 100 = some .ja ∧
    mehrheitFehlt41 .generalversammlung .einfach 50 10 100 = some .nein ∧
    mehrheitFehlt41 .generalversammlung .dreiViertel 75 25 100 = some .nein ∧ mehrheitFehlt41 .generalversammlung .dreiViertel 74 26 100 = some .ja ∧
    mehrheitFehlt41 .schriftlich .dreiViertel 75 0 100 = some .nein ∧ mehrheitFehlt41 .schriftlich .dreiViertel 74 0 100 = some .ja ∧
    mehrheitFehlt41 .schriftlich .einstimmig 100 0 100 = some .nein ∧ mehrheitFehlt41 .schriftlich .einstimmig 99 0 100 = some .ja ∧
    mehrheitFehlt41 .generalversammlung .einfach 60 41 100 = none := by decide

/-- **Grenze (§ 41 Abs 1 Z 2 zweiter Fall mit § 50 Abs 1):** Ein vertragswidriger Beschluss mit 75 zu 25 Stimmen und eingehaltenen übrigen Vorschriften ist kein Grund, mit 74 zu 26 schon; sind die übrigen Vorschriften offen, bleibt es offen; ohne Widerspruch zum Vertrag nie. -/
theorem vertragswidrig41_grenze :
    vertragswidrig41 .ja 75 25 .ja = .nein ∧ vertragswidrig41 .ja 74 26 .ja = .ja ∧ vertragswidrig41 .ja 75 25 .offen = .offen ∧
    vertragswidrig41 .ja 75 25 .nein = .ja ∧ vertragswidrig41 .nein 10 90 .nein = .nein ∧ vertragswidrig41 .offen 74 26 .ja = .offen := by decide

/-- **Wortlaut und Rechtsprechung (§ 41 Abs 1 Z 1, RS0059771):** Ein Formverstoß ohne Kausalität ist nach der Rechtsprechung kein Grund, nach dem Wortlaut schon; ein anderer Grund, der kein Formverstoß ist, braucht die Kausalität nicht; jeder einzelne Grund genügt. -/
theorem grund41_kausalitaet :
    anfechtungsgrund41 .wortlaut .nein .ja true .nein .nein .nein = .ja ∧
    anfechtungsgrund41 .rechtsprechung .nein .ja true .nein .nein .nein = .nein ∧
    anfechtungsgrund41 .rechtsprechung .nein .ja true .offen .nein .nein = .offen ∧
    anfechtungsgrund41 .rechtsprechung .nein .ja false .nein .nein .nein = .ja ∧
    anfechtungsgrund41 .rechtsprechung .ja .nein true .nein .nein .nein = .ja ∧
    anfechtungsgrund41 .rechtsprechung .nein .nein false .nein .ja .nein = .ja ∧
    anfechtungsgrund41 .wortlaut .nein .nein false .nein .nein .ja = .ja ∧
    anfechtungsgrund41 .wortlaut .nein .nein false .ja .nein .nein = .nein := by decide

/-- **Wortlaut und Rechtsprechung (Scheinbeschluss, RS0111607, RS0060167):** Nach dem Wortlaut gibt es nur die befristete Klage; nach der Rechtsprechung die Feststellungsklage ohne Frist, wenn eine unbeachtliche Willensäußerung vorliegt und § 228 ZPO erfüllt ist. -/
theorem feststellung41_beispiele :
    feststellungOhneFrist41 .wortlaut .ja .ja = .nichtGeregelt ∧ feststellungOhneFrist41 .rechtsprechung .ja .ja = .besteht ∧
    feststellungOhneFrist41 .rechtsprechung .ja .offen = .offen ∧ feststellungOhneFrist41 .rechtsprechung .nein .ja = .nichtGeregelt := by decide

/-- **§ 41 Abs 2 und 3, Klagebefugnis:** Widerspruch nach der Beschlussfassung genügt; ohne Widerspruch ‚nicht geregelt‘; der nicht Zugelassene und der durch Berufungsmängel Gehinderte; bei schriftlicher Abstimmung Gegenstimme oder Übergehen; Organe immer, Einzelne nur bei der Maßregel; unmögliche Verbindungen `none`. -/
theorem befugnis41_beispiele :
    klageberechtigt41 .wortlaut .generalversammlung (.erschienenerGesellschafter .nachDerBeschlussfassung) = some .besteht ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter .nachDerBeschlussfassung) = some .besteht ∧
    klageberechtigt41 .wortlaut .generalversammlung (.erschienenerGesellschafter .keiner) = some .nichtGeregelt ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.nichtErschienenerGesellschafter .ja .nein) = some .besteht ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.nichtErschienenerGesellschafter .nein .offen) = some .offen ∧
    klageberechtigt41 .wortlaut .generalversammlung (.nichtErschienenerGesellschafter .nein .nein) = some .nichtGeregelt ∧
    klageberechtigt41 .wortlaut .schriftlich (.gesellschafterSchriftlich true false) = some .besteht ∧
    klageberechtigt41 .wortlaut .schriftlich (.gesellschafterSchriftlich false true) = some .besteht ∧
    klageberechtigt41 .wortlaut .schriftlich (.gesellschafterSchriftlich false false) = some .nichtGeregelt ∧
    klageberechtigt41 .wortlaut .schriftlich .geschaeftsfuehrerAlsOrgan = some .besteht ∧
    klageberechtigt41 .wortlaut .generalversammlung .aufsichtsrat = some .besteht ∧
    klageberechtigt41 .wortlaut .generalversammlung (.einzelnerGeschaeftsfuehrer .nein) = some .nichtGeregelt ∧
    klageberechtigt41 .wortlaut .generalversammlung (.aufsichtsratsmitglied .ja) = some .besteht ∧
    klageberechtigt41 .wortlaut .generalversammlung (.einzelnerGeschaeftsfuehrer .ja) = some .besteht ∧
    klageberechtigt41 .wortlaut .generalversammlung .andere = some .nichtGeregelt ∧
    klageberechtigt41 .wortlaut .schriftlich (.erschienenerGesellschafter .nachDerBeschlussfassung) = none ∧
    klageberechtigt41 .wortlaut .schriftlich (.nichtErschienenerGesellschafter .ja .ja) = none ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.gesellschafterSchriftlich true true) = none := by decide

/-- **Wortlaut und Rechtsprechung (§ 41 Abs 2 Satz 1, Zeitpunkt des Widerspruchs, RS0060260, RS0060183, RS0060255):** Ein Widerspruch vor der Beschlussfassung genügt nach dem Wortlaut; nach der Rechtsprechung nicht, außer bei zwingendem Schluss (dann `offen`). Ein Widerspruch nach dem Schluss der Versammlung genügt nach dem Wortlaut, nach der Rechtsprechung nicht. -/
theorem widerspruch41_zeitpunkt :
    klageberechtigt41 .wortlaut .generalversammlung (.erschienenerGesellschafter (.vorDerBeschlussfassung .nein)) = some .besteht ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter (.vorDerBeschlussfassung .nein)) = some .nichtGeregelt ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter (.vorDerBeschlussfassung .ja)) = some .offen ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter (.vorDerBeschlussfassung .offen)) = some .offen ∧
    klageberechtigt41 .wortlaut .generalversammlung (.erschienenerGesellschafter .nachDemSchluss) = some .besteht ∧
    klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter .nachDemSchluss) = some .nichtGeregelt := by decide

/-- **Satz (§ 41 Abs 3, Organe, für alle Eingaben):** Die Geschäftsführer als Organ und der Aufsichtsrat sind bei jedem Weg und in jeder Sicht klageberechtigt; für die Klagebefugnis der Organe ist die Maßregel unerheblich, für die Einzelnen entscheidet sie. -/
theorem organe41_immer (s : Sicht41) (w : Weg40) (m : Wertung) :
    klageberechtigt41 s w .geschaeftsfuehrerAlsOrgan = some .besteht ∧ klageberechtigt41 s w .aufsichtsrat = some .besteht ∧
    klageberechtigt41 s w (.einzelnerGeschaeftsfuehrer m) = some (folgeWenn m) ∧
    klageberechtigt41 s w (.aufsichtsratsmitglied m) = some (folgeWenn m) := by
  cases s <;> cases w <;> cases m <;> decide

/-- **Wortlaut und Rechtsprechung (§ 41 Abs 4 mit § 40 Abs 2, RS0108032):** Eingeschrieben abgesendet: Beginn am Absendetag in beiden Sichten. Nicht eingeschrieben: nach dem Wortlaut kein Beginn, nach der Rechtsprechung Beginn am Absendetag, wenn der Brief erhalten und das nicht bestritten wurde. Ohne Absendung kein Beginn. -/
theorem fristbeginn41_beispiele :
    fristbeginn41 .wortlaut (some ⟨2026, 11, 8⟩) true false = some ⟨2026, 11, 8⟩ ∧
    fristbeginn41 .rechtsprechung (some ⟨2026, 11, 8⟩) true false = some ⟨2026, 11, 8⟩ ∧
    fristbeginn41 .wortlaut (some ⟨2026, 11, 8⟩) false true = none ∧
    fristbeginn41 .rechtsprechung (some ⟨2026, 11, 8⟩) false true = some ⟨2026, 11, 8⟩ ∧
    fristbeginn41 .rechtsprechung (some ⟨2026, 11, 8⟩) false false = none ∧
    fristbeginn41 .rechtsprechung none true true = none := by decide

/-- **§ 41 Abs 4, Fristende auf einem Feiertag (8. Dezember):** Absendung am 8. 11. 2026; rechnerisches Ende Dienstag, 8. 12. 2026 (Feiertag); beide Rahmen verschieben auf Mittwoch, 9. 12. Klage am 9. 12. rechtzeitig, am 10. 12. nicht mehr. Klage am Tag der Absendung rechtzeitig, am Tag davor rechnet die Frist nichts (`none`). Ohne Fristbeginn `none`. -/
theorem frist41_feiertag :
    fristende41 kalender2026 ⟨2026, 11, 8⟩ = .am (tagNr 2026 12 9) ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 12, 9⟩ = some .ja ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 12, 10⟩ = some .nein ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 11, 8⟩ = some .ja ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 11, 7⟩ = none ∧
    klageRechtzeitig41 kalender2026 none ⟨2026, 11, 7⟩ = none := by decide

/-- **§ 41 Abs 4, Weihnachten, Neujahr und Samstag (offener Rahmen):** Absendung am 25. 11. 2026: Ende Freitag, 25. 12. (Feiertag), Samstag, 26. 12. ist ebenfalls Feiertag, Sonntag, 27. 12.: Ende Montag, 28. 12. 2026 nach beiden Rahmen. Absendung am 1. 12. 2026: Ende Freitag, 1. 1. 2027 (Feiertag); nach § 903 Satz 3 ABGB Samstag, 2. 1., nach Art 5 EuFrÜb Montag, 4. 1.: `offen` dazwischen. Absendung am 5. 11. 2026: Ende Samstag, 5. 12.; `offen` bis Montag, 7. 12.: Klage am 5. 12. `ja`, am 7. 12. `offen`, am 8. 12. `nein`. Absendung am 31. 1. 2027: Ende 28. 2. 2027 (Klemmregel, Sonntag), verschoben auf Montag, 1. 3. 2027. -/
theorem frist41_freie_tage :
    fristende41 kalender2026 ⟨2026, 11, 25⟩ = .am (tagNr 2026 12 28) ∧
    fristendeNach41 .abgb903 kalender2026 ⟨2026, 12, 1⟩ = .am (tagNr 2027 1 2) ∧
    fristendeNach41 .art5 kalender2026 ⟨2026, 12, 1⟩ = .am (tagNr 2027 1 4) ∧
    fristende41 kalender2026 ⟨2026, 12, 1⟩ = .offen (tagNr 2027 1 2) (tagNr 2027 1 4) ∧
    fristende41 kalender2026 ⟨2026, 11, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 5⟩) ⟨2026, 12, 5⟩ = some .ja ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 5⟩) ⟨2026, 12, 7⟩ = some .offen ∧
    klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 5⟩) ⟨2026, 12, 8⟩ = some .nein ∧
    fristende41 kalender2026 ⟨2027, 1, 31⟩ = .am (tagNr 2027 3 1) := by decide

/-- **Wortlaut und Rechtsprechung (§ 41 Abs 4, Klage vor dem Fristbeginn, RS0060301):** Rechnet die Frist nichts, ist sie nach dem Wortlaut `offen`, nach der Rechtsprechung (frühere Fassung, Analogie) gewahrt; sonst das gerechnete Ergebnis in beiden Sichten. -/
theorem fristGewahrt41_sichten (s : Sicht41) (w : Wertung) :
    fristGewahrt41 s (some w) = w ∧ fristGewahrt41 .wortlaut none = .offen ∧ fristGewahrt41 .rechtsprechung none = .ja := by
  cases s <;> cases w <;> decide

/-- **Satz (§ 41 Abs 4 ist eine notwendige Bedingung, für alle Eingaben):** Ist die Klage feststehend verspätet, ist sie ausgeschlossen, gleich wie Grund und Befugnis gewertet sind und in welcher Sicht. -/
theorem verspaetet41_ausgeschlossen (s : Sicht41) (g : Wertung) (b : Ausgang) :
    nichtigerklaerung41 s g b (some .nein) = .ausgeschlossen := by
  cases s <;> cases g <;> cases b <;> decide

/-- **§ 41 zusammen:** Befugnis, Grund und Frist feststehend: `besteht`; ohne Grund oder Befugnis ‚nicht geregelt‘; offene Frist `offen`; Klage vor dem Fristbeginn nach dem Wortlaut `offen`, nach der Rechtsprechung `besteht`; beide Sichten zusammen `offen`, wo sie abweichen. -/
theorem nichtigerklaerung41_beispiele :
    nichtigerklaerung41 .wortlaut .ja .besteht (some .ja) = .besteht ∧
    nichtigerklaerung41 .wortlaut .nein .besteht (some .ja) = .nichtGeregelt ∧
    nichtigerklaerung41 .wortlaut .ja .nichtGeregelt (some .ja) = .nichtGeregelt ∧
    nichtigerklaerung41 .wortlaut .ja .ausgeschlossen (some .ja) = .ausgeschlossen ∧
    nichtigerklaerung41 .wortlaut .ja .offen (some .ja) = .offen ∧
    nichtigerklaerung41 .wortlaut .nein .offen (some .ja) = .nichtGeregelt ∧
    nichtigerklaerung41 .wortlaut .ja .besteht (some .offen) = .offen ∧
    nichtigerklaerung41 .wortlaut .ja .besteht none = .offen ∧
    nichtigerklaerung41 .rechtsprechung .ja .besteht none = .besteht ∧
    nichtigerklaerungBeide41 .ja .ja .besteht .besteht none none = .offen ∧
    nichtigerklaerungBeide41 .ja .ja .besteht .besteht (some .ja) (some .ja) = .besteht ∧
    nichtigerklaerungBeide41 .ja .ja .besteht .nichtGeregelt (some .ja) (some .ja) = .offen ∧
    nichtigerklaerungBeide41 .ja .ja .besteht .besteht (some .ja) none = .besteht := by decide

/-- **Satz (Reihenfolge der Merkmale ist unerheblich, für alle Wertungen):** `Wertung.und` und `Wertung.oder` sind symmetrisch, `Wertung.oder` ist assoziativ; die Reihenfolge der Merkmale in `anfechtungsgrund41`, `feststellungOhneFrist41`, `klageberechtigt41`, `nichtigerklaerung41` und `haftungUngegruendet42` ändert kein Ergebnis. -/
theorem und_oder_symmetrisch41 (a b c : Wertung) :
    Wertung.und a b = Wertung.und b a ∧ Wertung.oder a b = Wertung.oder b a ∧
    Wertung.oder a (Wertung.oder b c) = Wertung.oder (Wertung.oder a b) c := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Verbindung mit `GmbHG.Pflichten21` (§ 22 Abs 2 Satz 2, RS0142784):** Rechtfertigt die verweigerte Einsicht nach der Rechtsprechung die Anfechtung des Feststellungsbeschlusses, ist die Klage nach § 41 erfolgreich, wenn der Kläger klageberechtigt ist (Widerspruch nach der Beschlussfassung) und die Klage am letzten Tag der Frist einlangt; einen Tag später ist sie ausgeschlossen; ohne Widerspruch ‚nicht geregelt‘. -/
theorem pflichten21_mit_frist41 :
    let g := anfechtungsgrund41 .rechtsprechung .nein (grundAusAusgang41 (Pflichten21.feststellungsbeschlussAnfechtbar22 true .besteht true)) false .nein .nein .nein
    let b := (klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter .nachDerBeschlussfassung)).getD .nichtGeregelt
    let b0 := (klageberechtigt41 .rechtsprechung .generalversammlung (.erschienenerGesellschafter .keiner)).getD .nichtGeregelt
    nichtigerklaerung41 .rechtsprechung g b (klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 12, 9⟩) = .besteht ∧
    nichtigerklaerung41 .rechtsprechung g b (klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 12, 10⟩) = .ausgeschlossen ∧
    nichtigerklaerung41 .rechtsprechung g b0 (klageRechtzeitig41 kalender2026 (some ⟨2026, 11, 8⟩) ⟨2026, 12, 9⟩) = .nichtGeregelt ∧
    grundAusAusgang41 (Pflichten21.feststellungsbeschlussAnfechtbar22 false .besteht true) = .nein ∧
    grundAusAusgang41 .offen = .offen := by decide

/-- **§ 42 Abs 1:** Beklagt ist die Gesellschaft; vertreten durch die Geschäftsführer, bei ihrer Klage durch den Aufsichtsrat, bei Klage beider durch einen Kurator; ohne Aufsichtsrat ein anderer Vertreter oder ein Kurator; klagende Aufsichtsratsmitglieder ohne Aufsichtsrat unmöglich. -/
theorem verfahren42_beispiele :
    richtigerBeklagter42 .gesellschaft = .besteht ∧ richtigerBeklagter42 .geschaeftsfuehrer = .ausgeschlossen ∧
    richtigerBeklagter42 .gesellschafter = .ausgeschlossen ∧ richtigerBeklagter42 .andere = .ausgeschlossen ∧
    vertreter42 false false true false = some .geschaeftsfuehrer ∧ vertreter42 false true true false = some .geschaeftsfuehrer ∧
    vertreter42 true false true false = some .aufsichtsrat ∧ vertreter42 true true true true = some .kurator ∧
    vertreter42 true false false true = some .andererVertreter ∧ vertreter42 true false false false = some .kurator ∧
    vertreter42 false true false false = none ∧ vertreter42 false false false false = some .geschaeftsfuehrer := by decide

/-- **Wortlaut und Rechtsprechung (§ 42 Abs 2, RS0045318):** Der Gerichtshof des Sitzes ist zuständig, ein anderes Gericht nie; ein Schiedsgericht nach dem Wortlaut nicht, nach der Rechtsprechung bei wirksamer Schiedsvereinbarung. -/
theorem zustaendig42_sichten :
    zustaendig42 .wortlaut .gerichtshofAmSitz .nein = .besteht ∧ zustaendig42 .rechtsprechung .anderesGericht .ja = .ausgeschlossen ∧
    zustaendig42 .wortlaut .schiedsgericht .ja = .ausgeschlossen ∧ zustaendig42 .rechtsprechung .schiedsgericht .ja = .besteht ∧
    zustaendig42 .rechtsprechung .schiedsgericht .offen = .offen ∧ zustaendig42 .rechtsprechung .schiedsgericht .nein = .nichtGeregelt := by decide

/-- Ein Stand nach § 60 ZPO für § 42 Abs 3: Beschluss über die Sicherheit zugestellt am 8. 12. 2026, Frist 14 Tage (Ende 22. 12.), heute 23. 12., nicht erlegt, Kläger einvernommen, Antrag der Gesellschaft gestellt. -/
def musterStand42 : ZPO.Sicherheitsleistung56.Stand60 :=
  ⟨tagNr 2026 12 8, 14, tagNr 2026 12 23, none, none, true, true, false, none⟩

/-- **§ 42 Abs 3 und 4:** Sicherheit auf Antrag bei drohendem Nachteil; ohne Erlag gilt die Anfechtungsklage nach § 60 ZPO auf Antrag als zurückgenommen, mit Erlag am letzten Tag ist die Sicherheit erfüllt; Aufschiebung bei glaubhaftem unwiederbringlichem Nachteil; ohne Anfechtung nicht geregelt. -/
theorem sicherheit42_beispiele :
    sicherheitAnordenbar42 true .ja = .besteht ∧ sicherheitAnordenbar42 true .offen = .offen ∧
    sicherheitAnordenbar42 false .ja = .nichtGeregelt ∧ sicherheitAnordenbar42 true .nein = .nichtGeregelt ∧
    folgeNichterlag42 kalender2026 musterStand42 = .klageGiltAlsZurueckgenommen ∧
    folgeNichterlag42 kalender2026 { musterStand42 with erlag := some (tagNr 2026 12 22) } = .erfuellt ∧
    folgeNichterlag42 kalender2026 { musterStand42 with heute := tagNr 2026 12 22 } = .fristLaeuft ∧
    aufschiebung42 true .ja = .besteht ∧ aufschiebung42 true .offen = .offen ∧ aufschiebung42 false .ja = .nichtGeregelt ∧
    aufschiebung42 true .nein = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 42 Abs 5 und 6, RS0060333, RS0133051):** Nebenintervention für Gesellschafter; das Nichtigkeitsurteil bindet alle Gesellschafter, nach der Rechtsprechung auch den Nebenintervenienten; das Feststellungsurteil bindet nach der Rechtsprechung alle Gesellschafter; das abweisende Urteil und Dritte regelt Abs 6 nicht. -/
theorem urteil42_sichten :
    nebenintervention42 true = .besteht ∧ nebenintervention42 false = .nichtGeregelt ∧
    gebunden42 .wortlaut .nichtigerklaerend .gesellschafter = .besteht ∧
    gebunden42 .wortlaut .nichtigerklaerend .nebenintervenient = .nichtGeregelt ∧
    gebunden42 .rechtsprechung .nichtigerklaerend .nebenintervenient = .besteht ∧
    gebunden42 .wortlaut .feststellendBeschlussergebnis .gesellschafter = .nichtGeregelt ∧
    gebunden42 .rechtsprechung .feststellendBeschlussergebnis .gesellschafter = .besteht ∧
    gebunden42 .rechtsprechung .abweisend .gesellschafter = .nichtGeregelt ∧
    gebunden42 .rechtsprechung .nichtigerklaerend .dritter = .nichtGeregelt ∧
    gebunden42 .rechtsprechung .feststellendBeschlussergebnis .nebenintervenient = .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (Wirkung des Urteils, RS0060077):** Beschluss am 10. 3. 2026, rechtskräftiges Urteil am 15. 9. 2026. Am 15. 9. und danach unwirksam in beiden Sichten; am 14. 9. und am 10. 3. nach dem Wortlaut nicht geregelt, nach der Rechtsprechung unwirksam (ex tunc). Ohne Urteil nach der Rechtsprechung wirksam (Unwirksamkeit ausgeschlossen). Ein Tag vor dem Beschluss oder ein Urteil vor dem Beschluss: `none`. -/
theorem unwirksam42_beispiele :
    unwirksam42 .wortlaut ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 9, 15⟩ = some .besteht ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 12, 1⟩ = some .besteht ∧
    unwirksam42 .wortlaut ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 9, 14⟩ = some .nichtGeregelt ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 9, 14⟩ = some .besteht ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 3, 10⟩ = some .besteht ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ none ⟨2026, 9, 14⟩ = some .ausgeschlossen ∧
    unwirksam42 .wortlaut ⟨2026, 3, 10⟩ none ⟨2026, 9, 14⟩ = some .nichtGeregelt ∧
    unwirksam42 .wortlaut ⟨2026, 3, 10⟩ (some ⟨2026, 9, 15⟩) ⟨2026, 3, 9⟩ = none ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 9, 14⟩ = none ∧
    unwirksam42 .rechtsprechung ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 3, 10⟩ = some .besteht := by decide

/-- **Satz (Rückwirkung nach der Rechtsprechung, für alle Tage):** Ist ein rechtskräftiges Urteil ergangen, ist der Beschluss nach der Rechtsprechung an jedem Tag ab dem Beschluss unwirksam, gleich ob vor oder nach dem Urteil. -/
theorem ex_tunc42 (b u t : Datum) (hu : b.toTag ≤ u.toTag) (ht : b.toTag ≤ t.toTag) :
    unwirksam42 .rechtsprechung b (some u) t = some .besteht := by
  unfold unwirksam42
  have h1 : ¬ t.toTag < b.toTag := by omega
  have h2 : ¬ u.toTag < b.toTag := by omega
  by_cases h3 : u.toTag ≤ t.toTag <;> simp [h1, h2, h3]

/-- **§ 42 Abs 7:** Böse Absicht oder grobe Fahrlässigkeit und Schaden: Haftung; leichte Fahrlässigkeit regelt der Absatz nicht; ohne ungegründete Anfechtung nichts. Ungeteilte Hand: Schaden 1 000 Euro, geleistet 600 Euro, offen 400 Euro; mehr als der Schaden `none`. -/
theorem haftung42_beispiele :
    haftungUngegruendet42 true .ja .nein .ja = .besteht ∧ haftungUngegruendet42 true .nein .ja .ja = .besteht ∧
    haftungUngegruendet42 true .nein .nein .ja = .nichtGeregelt ∧ haftungUngegruendet42 true .offen .nein .ja = .offen ∧
    haftungUngegruendet42 true .ja .nein .nein = .nichtGeregelt ∧ haftungUngegruendet42 false .ja .ja .ja = .nichtGeregelt ∧
    restschuld42 100000 [60000] = some 40000 ∧ restschuld42 100000 [60000, 40000] = some 0 ∧
    restschuld42 100000 [60000, 40001] = none := by decide

/-- **§ 44:** Löschung und Veröffentlichung nur bei eingetragenem Beschluss und rechtskräftigem Ausspruch, durch Urteil wie durch Beschluss; Einreichung des Wortlauts bei Abänderung des Vertrags mit dem Urteil (beim Beschluss nicht geregelt); fehlende Teile der Einreichung. -/
theorem paragraph44_beispiele :
    loeschung44 true true = .besteht ∧
    loeschung44 false true = .nichtGeregelt ∧ loeschung44 true false = .nichtGeregelt ∧
    einreichungPflicht44 .urteil true true = .besteht ∧ einreichungPflicht44 .urteil false true = .nichtGeregelt ∧
    einreichungPflicht44 .beschluss true true = .nichtGeregelt ∧ einreichungPflicht44 .urteil true false = .nichtGeregelt ∧
    fehlendeTeile44 ⟨true, true, true⟩ = [] ∧ fehlendeTeile44 ⟨true, false, false⟩ = [.vollstaendigerWortlaut, .beurkundungEinesNotars] ∧
    fehlendeTeile44 ⟨false, true, true⟩ = [.urteil] := by decide


/-- Frühjahr 2020: Die Monatsfrist ab dem 10. Februar endet am 10. März. Ab dem 24. Februar: 40 Tage länger, Sonntag, 3. Mai, also 4. Mai. -/
example :
    fristendeNach41 AustrianLawLean.Grundlagen.Fristende.Regel.art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 2, 10⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 10) ∧
    fristendeNach41 AustrianLawLean.Grundlagen.Fristende.Regel.art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 2, 24⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.GmbHG.Beschlussanfechtung41
