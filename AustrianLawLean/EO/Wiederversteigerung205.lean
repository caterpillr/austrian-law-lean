import AustrianLawLean.EO.Lasten200

/-!
# Wiederversteigerung, Haftung des säumigen Erstehers, Übergang und Rückerstattung (§§ 205 bis 208 EO)

Berichtigt der Ersteher das Meistbot nicht rechtzeitig und ordnungsgemäß, wird die Liegenschaft auf seine Kosten und Gefahr wieder versteigert (§ 205). Er haftet für den Ausfall, die Kosten und die entgangenen Zinsen (§ 206). Gefahr, Früchte und Lasten gehen mit dem Zuschlag über; Übergabe und Eintragung erst nach Erfüllung der Versteigerungsbedingungen (§ 207). Fällt der Zuschlag weg, sind die Früchte zurückzuerstatten (§ 208). Das Modul baut auf `Lasten200` (Frist und Zinsen des § 201, Exekution nach § 202), `Verwaltung188` (Wegfall des Zuschlags, § 191 Z 4), `Termin177` (Sicherheit) und `Edikt167` (§ 171) auf.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 205 (`NOR40237096`), § 206 (`NOR40233712`), § 207 (`NOR40233713`), § 208 (`NOR40233714`).

Frühere Gliederung (vor BGBl. I Nr. 86/2021), nur zum Wortlautvergleich gelesen, nicht modelliert: § 154 Fassung vom 30. 6. 2021 (`NOR40009526`) und vom 1. 1. 1995 (`NOR12021077`), § 155 (`NOR40009527`), § 156 (`NOR40009528`), § 157 (`NOR40009529`), je Fassung vom 30. 6. 2021.

Zitate:
* **§ 205 EO:**
  * § 205 Abs 1: „Wenn das Meistbot vom Ersteher nicht rechtzeitig und ordnungsgemäß berichtigt wird, findet auf Antrag oder von Amts wegen die Wiederversteigerung der Liegenschaft auf Kosten und Gefahr des säumigen Erstehers statt.“
  * § 205 Abs 2 Satz 1: „Die Wiederversteigerung unterbleibt, wenn der säumige Ersteher vor Ablauf der Frist zum Rekurs gegen die Anordnung der Wiederversteigerung den noch offenen Betrag des Meistbots samt Zinsen bei Gericht erlegt.“
  * § 205 Abs 2 Satz 2: „Mit Rechtskraft der Anordnung der Wiederversteigerung verliert die erste Versteigerung ihre Wirksamkeit.“
  * § 205 Abs 3 Satz 1: „Die Wiederversteigerung ist unter entsprechender Anwendung der für die erste Versteigerung geltenden Vorschriften durchzuführen.“
  * § 205 Abs 3 Satz 2: „Der säumige Ersteher ist vom Bieten nicht ausgeschlossen; er hat jedoch eine Sicherheitsleistung in der Höhe des geringsten Gebots vor dem Beginn des Bietens zu erlegen.“
  * § 205 Abs 4: „Von dem neuerlichen Versteigerungstermin sind auch jene Personen in Kenntnis zu setzen, für welche erst nach Anberaumung der ersten Versteigerung dingliche Rechte und Lasten begründet, oder Wiederkaufs- und Vorkaufsrechte eingetragen wurden.“
* **§ 206 EO:**
  * § 206 Abs 1: „Der säumige Ersteher haftet für den Ausfall am Meistbot, der sich bei der Wiederversteigerung ergibt, für die Kosten der Wiederversteigerung, die entgangenen Zinsen nach § 201 Abs. 3 und für alle sonst durch seine Saumsal verursachten Schäden sowohl mit dem Vadium und dem erlegten Betrag des Meistbots wie mit seinem übrigen Vermögen.“
  * § 206 Abs 2 Satz 1: „Der Ausfall am Meistbot, die Kosten der Wiederversteigerung und die entgangenen Zinsen gemäß § 201 Abs. 3 sind von Amts wegen durch Beschluss des Exekutionsgerichtes festzustellen.“
  * § 206 Abs 2 Satz 2: „Der festgestellte Betrag ist mit 4% zu verzinsen.“
  * § 206 Abs 2 Satz 3: „Soweit diese Beträge nicht aus dem Vadium und dem erlegten Betrag des Meistbots berichtigt werden können, findet zu ihrer Hereinbringung nach Rechtskraft des Beschlusses Exekution statt.“
  * § 206 Abs 2 Satz 4: „Diese kann vom betreibenden Gläubiger sowie von jeder der übrigen auf das Meistbot gewiesenen Personen beim Exekutionsgericht beantragt und zu Gunsten der Verteilungsmasse durchgeführt werden.“
  * § 206 Abs 3: „Auf den Betrag, um welchen das bei der Wiederversteigerung erzielte Meistbot das Meistbot der ersten Versteigerung überschreitet, hat der säumige Ersteher keinen Anspruch.“
  * § 206 Abs 4: „Bleibt die Wiederversteigerung erfolglos, so gilt als Ausfall am Meistbot der Unterschiedsbetrag zwischen dem geringsten Gebot (§ 85 Abs. 2) und dem Meistbot des säumigen Erstehers.“
* **§ 207 EO:**
  * § 207 Abs 1 Satz 1: „Die Gefahr der zur Versteigerung gelangten Liegenschaft geht mit dem Tage der Erteilung des Zuschlages auf den Ersteher über.“
  * § 207 Abs 1 Satz 2: „Dies gilt auch dann, wenn die Übertragung des Eigentums landesgesetzlichen Grundverkehrsgesetzen unterliegt.“
  * § 207 Abs 1 Satz 3: „Von diesem Tage an gebühren ihm alle Früchte und Einkünfte der Liegenschaft.“
  * § 207 Abs 1 Satz 4: „Dagegen hat er von da an die mit dem Eigentum der Liegenschaft verbundenen Lasten, soweit sie nicht durch das Versteigerungsverfahren erlöschen, sowie die Steuern und öffentlichen Abgaben zu tragen, welche von der Liegenschaft zu entrichten sind, und die in Anrechnung auf das Meistbot übernommenen Schuldbeträge zu verzinsen.“
  * § 207 Abs 2 Satz 1: „Die Übergabe der Liegenschaft sowie des veräußerten Zubehörs an den Ersteher und die bücherliche Eintragung seines Eigentumsrechtes hat erst nach Erfüllung aller Versteigerungsbedingungen zu erfolgen.“
  * § 207 Abs 2 Satz 2: „Die Übergabe der Liegenschaft ist nach den Bestimmungen des § 349 zu vollziehen.“
  * § 207 Abs 2 Satz 3: „Die Kosten einer zwangsweisen Räumung sind durch Beschluss des Exekutionsgerichtes festzusetzen; dem Verpflichteten ist die Zahlung an den Ersteher aufzutragen.“
* **§ 208 EO:**
  * § 208 Abs 1 Satz 1: „Wenn der Zuschlag rechtskräftig aufgehoben wird oder wenn er infolge der Anordnung der Wiederversteigerung oder der gerichtlichen Annahme eines Überbots seine Wirksamkeit verliert, hat der Ersteher die bezogenen Früchte und Einkünfte zurückzuerstatten.“
  * § 208 Abs 1 Satz 2: „Er darf jedoch, wenn nicht wegen seiner Saumsal Wiederversteigerung stattfindet, die von ihm in der Zwischenzeit entrichteten Steuern und öffentlichen Abgaben, die auf Erzielung der Früchte und Einkünfte verwendeten Kosten und die Zinsen des gerichtlich erlegten Betrags des Meistbots vom jeweiligen Erlagstag an in Abrechnung bringen.“
  * § 208 Abs 2 Satz 1: „Die Rückerstattung der bezogenen Früchte und Einkünfte ist vom Exekutionsgericht durch Beschluss aufzutragen; hiebei sind die wegen Verwertung der Früchte nötigen Anordnungen zu treffen.“
  * § 208 Abs 2 Satz 2: „Vor Erlassung des Beschlusses ist der frühere Ersteher einzuvernehmen.“
  * § 208 Abs 2 Satz 3: „Nach Rechtskraft des Beschlusses kann vom betreibenden Gläubiger sowie von jeder der übrigen auf das Meistbot gewiesenen Personen beim Exekutionsgericht die Exekution auf das Vermögen des früheren Erstehers beantragt und zu Gunsten der Verteilungsmasse durchgeführt werden.“
  * § 208 Abs 3: „Die erstatteten Beträge oder der für erstattete Früchte erzielte Erlös sind in gerichtliche Verwahrung zu nehmen.“
  * § 208 Abs 4: „Wird der auf Grund landesgesetzlicher Grundverkehrsgesetze unter Vorbehalt erteilte Zuschlag nicht rechtswirksam, so sind für die Wiederversteigerung die entsprechenden landesgesetzlichen Sondervorschriften zu beachten.“

**Wortlautvergleich mit der früheren Gliederung:** Der heutige § 205 lautet wie § 154 in der Fassung vom 30. 6. 2021 (`NOR40009526`; dort ‚Versteigerungstermine‘). § 154 in der Fassung vom 1. 1. 1995 (`NOR12021077`) war anders: Wiederversteigerung nur ‚auf Antrag‘ mit einer Liste der Antragsteller, die den Verpflichteten einschloss; Abs 3 Satz 2 legte die Versteigerungsbedingungen der ersten Versteigerung zugrunde, das geringste Gebot ‚stets die Hälfte des Schätzungswertes‘; eine Regel zum Bieten des säumigen Erstehers fehlte. § 206 lautet wie § 155 (`NOR40009527`) mit ‚§ 152 Abs. 3‘ statt § 201 Abs. 3 und ‚§ 151‘ statt § 85 Abs. 2. § 207 lautet wie § 156 (`NOR40009528`; ‚§. 349‘, alte Rechtschreibung). § 208 lautet wie § 157 (`NOR40009529`) bis auf Abs 2 Satz 1: früher ‚auf Antrag einer der im §. 154 Absatz 1, genannten Personen‘, heute ohne Antrag.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 205 (1 Treffer), § 206 (3 Treffer), § 207 (5 Treffer), § 208 (17 Treffer, 10 gespeichert). Alle Treffer zu den heutigen Nummern betreffen die frühere Gliederung mit anderem Inhalt (heute §§ 149 bis 152, siehe `Einstellung148`). Zum heutigen Inhalt unter den früheren Nummern, abgefragt am 20. Dezember 2026 (Paket 9): § 154 (24 Treffer, 10 gespeichert), § 155 (13 Treffer, 10 gespeichert), § 156 (82 Treffer, 10 gespeichert), § 157 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

**Heutiger Inhalt unter der früheren Nummer (§§ 154 bis 157):**
* früher § 154 (heute § 205), OGH **RS0105088** (`ECLI:AT:OGH0002:1996:RS0105088`, 3Ob105/94; 1996-06-19): »Für das gesamte Wiederversteigerungsverfahren - und nicht nur für die Haftung des Erstehers für den Ausfall am Meistbot - gilt Erfolgshaftung.« Einordnung: Wortlaut gleich (`NOR40009526`). Bestätigt, dass `saeumig205` kein Verschulden liest (`wiederversteigerung205_nicht_nach_erlag`).
* früher § 154 (heute § 205), OGH **RS0105087** (`ECLI:AT:OGH0002:1996:RS0105087`, 3Ob105/94; 1996-06-19): »Nach § 154 Abs 1 EO kann der Antrag auf Wiederversteigerung auch vom Verpflichteten ohne Rücksicht darauf gestellt werden, ob auf ihn ein Rest im Sinn des § 217 Abs 2 EO entfallen wird.« Einordnung: Zur Fassung vom 1. 1. 1995 (`NOR12021077`, Liste der Antragsteller); heute ‚auf Antrag oder von Amts wegen‘, der Antrag ist keine Eingabe; nicht eigens modelliert.
* früher § 154 (heute § 205), OGH **RS0002843** (`ECLI:AT:OGH0002:1988:RS0002843`, 3Ob100/86; 1988-02-10): »Sehen die Versteigerungsbedingungen eine Wiederversteigerung nur für bestimmte Fälle vor, so kann auch der Rücktritt nur aus diesen Gründen erfolgen; neben den Vereinbarungen über die Wiederversteigerung gibt es kein von den Versteigerungsbedingungen unabhängiges Rücktrittsrecht.« Einordnung: Betrifft Versteigerungsbedingungen und Rücktritt; nicht modelliert.
* früher § 154 (heute § 205), OGH **RS0003178** (`ECLI:AT:OGH0002:1986:RS0003178`, 3Ob47/85; 3Ob77/86; 1986-07-30): »Auch dann, wenn man sich der von einem Teil der Lehre vertretenen Ansicht anschließt, daß der Wiederversteigerung ausnahmsweise ein anderer Schätzwert der Liegenschaft und ihres Zubehörs zugrundegelegt werden dürfe als der ersten Versteigerung« Einordnung: Zum früheren Abs 3 Satz 2 (`NOR12021077`, geringstes Gebot ‚stets die Hälfte‘); heute ‚unter entsprechender Anwendung‘ ohne diese Regel; nicht einschlägig.
* früher § 154 (heute § 205), OGH **RS0003175** (`ECLI:AT:OGH0002:1986:RS0003175`, 3Ob77/86; 1986-07-30): »§ 154 Abs 3 EO dient erkennbar nicht allein dem Schutz des säumigen Erstehers« Einordnung: Zum früheren Abs 3 Satz 2 wie RS0003178; nicht einschlägig.
* früher § 154 (heute § 205), OGH **RS0003173** (`ECLI:AT:OGH0002:1986:RS0003173`, 3Ob56/86; 1986-06-18): »Vor der grundverkehrsbehördlichen Genehmigung des Meistbotes kann die im § 154 Abs 1 EO genannte Voraussetzung der Wiederversteigerung, "daß das Meistbot vom Ersteher nicht rechtzeitig und ordnungsgemäß berichtigt wurde", der Ersteher also diesbezüglich säumig wurde, nicht eintreten.« Einordnung: Wortlaut von Abs 1 gleich. Heute ausdrücklich in § 201 Abs 1 Satz 2 (Frist ab Rechtskraft der Wirksamerklärung, `Lasten200.beginn201`); `saeumig205_wie_201` rechnet die Säumnis über diese Frist.
* früher § 154 (heute § 205), OGH **RS0002758** (`ECLI:AT:OGH0002:1984:RS0002758`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Ein Beitritt ist auch nach Bewilligung der Wiederversteigerung zulässig« Einordnung: Betrifft den Beitritt (§ 139 Abs 2 aF); nicht modelliert.
* früher § 154 (heute § 205), OGH **RS0003143** (`ECLI:AT:OGH0002:1983:RS0003143`, 3Ob144/82; 1983-06-15): »Ein neuerlicher Zuschlag kann vielmehr nach dem Ergebnis des Versteigerungstermines nur auf Grund eines neuen Termins erteilt werden.« Einordnung: Gerechnet in `Verwaltung188.folgeNach188`; hier nicht eigens.
* früher § 154 (heute § 205), OGH **RS0003140** (`ECLI:AT:OGH0002:1983:RS0003140`, 3Ob144/82; 1983-06-15): »Der säumige Ersteher ist bei einer Wiederversteigerung grundsätzlich vom Bieten in sinngemäßer Anwendung des § 180 Abs 1 EO ausgeschlossen.« Einordnung: Zur Fassung ohne Regel über das Bieten; durch den heutigen Abs 3 Satz 2 überholt (siehe Spannungen).
* früher § 154 (heute § 205), OGH **RS0001693** (`ECLI:AT:OGH0002:1983:RS0001693`, 3Ob57/83; 1983-05-11): »Die Möglichkeit einer Wiederversteigerung bildet keinen Grund die Verteilung des Meistbotes aufzuschieben.« Einordnung: Betrifft die Verteilung (§§ 209 ff); hier nicht modelliert.
* früher § 155 (heute § 206), OGH **RS0003209** (`ECLI:AT:OGH0002:1967:RS0003209`, 3Ob21/67; 3Ob18/16t; 2016-03-16): »Der Revisionsrekurs gegen einen Beschluß des Rekursgerichtes, mit dem die Feststellung einer Kostenforderung als Kosten der Wiederversteigerung iSd § 155 Abs 2 EO verneint wird, ist unzulässig.« Einordnung: Wortlaut gleich bis auf Verweise (`NOR40009527`); betrifft das Rechtsmittel; nicht modelliert.
* früher § 155 (heute § 206), OGH **RS0003182** (`ECLI:AT:OGH0002:1932:RS0003182`, 2Ob741/32; 3Ob107/64; 3Ob21/67; 3Ob47/85; 3Ob161/10p; 2010-11-11): »Im Falle der Wiederversteigerung der Liegenschaft sind nur der Ausfall am Meistbot und die Kosten der Wiederversteigerung vom Exekutionsgerichte festzustellen, während die Geltendmachung der sonstigen den Gläubigern durch die Saumsal des Erstehers verursachten Schäden dem ordentlichen Rechtswege vorbehalten bleibt.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `feststellungNach206`; die entgangenen Zinsen nennt der heutige Abs 2 Satz 1 ausdrücklich.
* früher § 155 (heute § 206), OGH **RS0126409** (`ECLI:AT:OGH0002:2010:RS0126409`, 3Ob161/10p; 2010-11-11): »War das Meistbot des zweiten säumigen Erstehers höher als das des ersten, haftet dieser nur für die Differenz des eigenen Meistbots zum letztlich erzielten Betrag, und zwar solidarisch mit dem zweiten säumigen Ersteher.« Einordnung: Beispiel in `ausfall206_kette` (Ausfall gegen den letztlich erzielten Betrag).
* früher § 155 (heute § 206), OGH **RS0003193** (`ECLI:AT:OGH0002:1967:RS0003193`, 3Ob21/67; 3Ob161/10p; 2010-11-11): »Mehrere säumige Ersteher haften nur für jenen Ausfall solidarisch, den ihre Säumigkeit gemeinsam verursacht hat.« Einordnung: Beispiel in `ausfall206_kette`; die Solidarhaftung selbst ist nicht modelliert.
* früher § 155 (heute § 206), OGH **RS0003190** (`ECLI:AT:OGH0002:1926:RS0003190`, 3Ob747/26; 3Ob161/10p; 2010-11-11): »Der Schaden, der durch Vergrößerung der Steuer- und Zinsenrückstände in der Zeit von der Versteigerung bis zur Wiederversteigerung verursacht wird, ist gegen den säumigen Ersteher im ordentlichen Rechtswege geltend zu machen.« Einordnung: Wie RS0003182 (siehe Spannungen).
* früher § 155 (heute § 206), OGH **RS0117427** (`ECLI:AT:OGH0002:2003:RS0117427`, 3Ob112/02w; 2003-01-29): »Zufolge der Regelung des § 155 Abs 1 EO besteht im Falle der Wiederversteigerung ein gesetzliches Pfandrecht am erlegten Vadium.« Einordnung: Betrifft Pfandrecht und Insolvenz; die Reihenfolge Vadium vor übrigem Vermögen rechnet `deckung206`; das Pfandrecht ist nicht modelliert.
* früher § 155 (heute § 206), OGH **RS0002881** (`ECLI:AT:OGH0002:1970:RS0002881`, 3Ob12/70; 3Ob13/70; 3Ob573/81 (3Ob574/81); 4Ob5/97g; 1997-01-28): »Eine Mehrheit von Personen ist nur dann als Bieter und Ersteher zuzulassen, falls sie sich dem Gericht gegenüber solidarisch zur Erfüllung der Versteigerungsbedingungen verpflichten.« Einordnung: Betrifft mehrere Bieter; nicht modelliert.
* früher § 155 (heute § 206), OGH **RS0003202** (`ECLI:AT:OGH0002:1967:RS0003202`, 3Ob71/67; 3Ob47/85; 3Ob77/86; 1986-07-30): »Die Haftung trifft den säumigen Ersteher nur im Falle einer Wiederversteigerung im technischen Sinn, nicht aber bei einer späteren neuerlichen Versteigerung nach Einstellung des erfolglosen Versteigerungsverfahrens.« Einordnung: Bestätigt den Anwendungsbereich (`haftung206` setzt die Wiederversteigerung voraus); keine eigene Rechnung.
* früher § 155 (heute § 206), OGH **RS0003197** (`ECLI:AT:OGH0002:1937:RS0003197`, 1Ob510/37; 3Ob47/85; 1986-04-02): »Die Brandschadenvergütung des säumigen Erstehers gehört in die Verteilungsmasse und ist auf den Ausfall am Meistbot anzurechnen.« Einordnung: Anrechnung auf den Ausfall; nicht modelliert.
* früher § 156 (heute § 207), OGH **RS0002772** (`ECLI:AT:OGH0002:1976:RS0002772`, 3Ob156/76; 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Zum Anspruch des Erstehers aus einer zwischen Schätzung und Zuschlagserteilung eingetretenen Verschlechterung wegen Fehlens von Zubehörgegenständen (Vergütungsanspruch allenfalls aus § 156 Abs 1 EO, keinesfalls aber ableitbar aus den Bestimmungen der §§ 209 ff EO).« Einordnung: Wortlaut gleich (`NOR40009528`); Vergütungsanspruch nicht modelliert.
* früher § 156 (heute § 207), OGH **RS0002805** (`ECLI:AT:OGH0002:1988:RS0002805`, 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Auch bei erheblichen Verschlechterungen des Wertes der Liegenschaft vor dem Übergang der Gefahr hat der Ersteher nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren; er kann hingegen keine Minderung seines Meistbots verlangen.« Einordnung: Gerechnet in `Verwaltung188.anspruchNach189`; der Gefahrübergang hier in `uebergang207`.
* früher § 156 (heute § 207), OGH **RS0115386** (`ECLI:AT:OGH0002:2001:RS0115386`, 5Ob207/00b; 5Ob252/03z; 5Ob242/07k; 5Ob91/13p; 5Ob150/15t; 5Ob103/23t; 5Ob161/25z; 2026-06-16): »Ohne eine Durchbrechung des § 21 GBG, der das bücherliche Eigentum oder doch die gleichzeitige Einverleibung oder Vormerkung des Eigentums für Eintragungen voraussetzt, könnte der durch § 13c Abs 3 WEG beabsichtigte Gesetzeszweck nicht erfüllt werden.« Einordnung: Betrifft WEG und GBG; nicht einschlägig.
* früher § 156 (heute § 207), OGH **RS0012242** (`ECLI:AT:OGH0002:1993:RS0012242`, 3Ob152/93; 3Ob159/93; 9Ob1554/94; 1Ob90/13m; 4Ob180/15x; 6Ob1/24a; 2024-04-26): »Zur Geltendmachung des Räumungsanspruchs ist der Ersteher einer Liegenschaft auch dann noch legitimiert, wenn er die Liegenschaft bereits an einen Dritten verkauft und übergeben hat.« Einordnung: Betrifft die Räumungsklage; nicht modelliert.
* früher § 156 (heute § 207), OGH **RS0002863** (`ECLI:AT:OGH0002:1979:RS0002863`, 1Ob757/78; 3Ob89/20i; 4Ob69/21g; 2021-07-27): »Durch den rechtsbegründenden gerichtlichen Akt des Zuschlages wird im Zwangsversteigerungsverfahren das Eigentum der in Exekution gezogenen Liegenschaft an den Ersteher übertragen.« Einordnung: Eigentumserwerb durch Zuschlag; hier nicht eigens modelliert (Geschäftszahlen gekürzt, 27 Entscheidungen).
* früher § 156 (heute § 207), OGH **RS0105725** (`ECLI:AT:OGH0002:1996:RS0105725`, 2Ob2344/96m; 8Ob76/20i; 9Ob28/21i; 2021-05-27): »Der Erwerber der Bestandsache tritt mit deren Übergabe in das an ihr bestehende, durch Rechtsbesitz geschützte Bestandverhältnis ex lege ein.« Einordnung: Betrifft § 1121 ABGB; nicht modelliert (Geschäftszahlen gekürzt).
* früher § 156 (heute § 207), OGH **RS0002739** (`ECLI:AT:OGH0002:1987:RS0002739`, 1Ob679/86; 3Ob89/20i; 2020-09-23): »Für den Umfang des Eigentumserwerbes durch Zuschlag ist in erster Linie der Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes maßgebend.« Einordnung: Umfang des Erwerbs; nicht modelliert (Geschäftszahlen gekürzt).
* früher § 156 (heute § 207), OGH **RS0123680** (`ECLI:AT:OGH0002:2008:RS0123680`, 7Ob37/08d; 5Ob115/18z; 2018-07-18): »Der Ersteher erwirbt die vollen Eigentumsbefugnisse mit Rechtskraft der Erteilung des Zuschlags und Erfüllung der Versteigerungsbedingungen.« Einordnung: Stützt die Sicht der Rechtsprechung in `vollzugNach207` (Rechtskraft neben der Erfüllung; Geschäftszahlen gekürzt).
* früher § 156 (heute § 207), OGH **RS0130887** (`ECLI:AT:OGH0002:2016:RS0130887`, 1Ob261/15m; 2016-06-21): »Maßgeblicher Zeitpunkt für den guten Glauben beim Eigentumserwerb an einer nicht dem Verpflichteten gehörenden Liegenschaft in der Zwangsversteigerung ist für den Überbieter jener der Abgabe des Überbots.« Einordnung: Guter Glaube beim Überbot; nicht modelliert.
* früher § 156 (heute § 207), OGH **RS0008292** (`ECLI:AT:OGH0002:1993:RS0008292`, 5Ob7/93; 5Ob63/94; 5Ob74/94; 5Ob2407/96y; 5Ob95/09w; 5Ob97/11t; 5Ob142/13p; 5Ob62/15a; 2015-03-24): »Erst die Erfüllung dieser Eintragungsvoraussetzungen würde dem Ersteher gemäß §§ 156 Abs 2, 237 Abs 1 EO die Verbücherung seines unbedingten Eigentumsrechtes ermöglichen.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `vollzugNach207`.
* früher § 157 (heute § 208), OGH **RS0002878** (`ECLI:AT:OGH0002:1984:RS0002878`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Aus den Bestimmungen der §§ 157 Abs 2, 159 Z 4 EO kann nicht abgeleitet werden, daß die Liegenschaft selbst nicht mehr dem Vermögen des Verpflichteten zugerechnet werden kann« Einordnung: Wortlaut von Abs 2 früher mit Antrag (`NOR40009529`); betrifft die Zurechnung der Liegenschaft; nicht modelliert.
* früher § 157 (heute § 208), OGH **RS0002882** (`ECLI:AT:OGH0002:1929:RS0002882`, 1Ob299/28; 1929-03-28): »§ 157 EO gestattet den Auftrag gegen jeden Ersteher, der die Liegenschaft in Besitz genommen hat.« Einordnung: Bestätigt, dass `schritt208` nicht nach der Person des Erstehers unterscheidet.

**Heutige Nummer, frühere Gliederung, anderer Inhalt** (heute §§ 149 bis 152; Einordnung wie in `Einstellung148`; nicht einschlägig):
* § 205 und § 207 (früher, heute §§ 149, 151), OGH **RS0003007** (`ECLI:AT:OGH0002:1974:RS0003007`, 3Ob70/74; 1974-04-24): »Das Unterbleiben der im § 205 Abs 1 EO zwingend vorgeschriebenen Verständigung der betreibenden Gläubigerin von den ihr nach § 208 Abs 1 EO zustehenden Befugnissen hemmt nicht den Beginn der Frist des § 207 Abs 1 EO, da das Gesetz eine solche Sanktion nicht enthält.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 206 (früher, heute § 150), OGH **RS0002957** (`ECLI:AT:OGH0002:1976:RS0002957`, 3Ob14/76; 1976-04-27): »Bei einer Mehrheit von Verpflichteten kann im Regelfall nur jeder Verpflichtete die Einstellung, Einschränkung oder Aufschiebung der gegen ihn gerichteten Exekution beantragen« Einordnung: frühere Gliederung, anderer Inhalt.
* § 206 (früher, heute § 150), OGH **RS0002983** (`ECLI:AT:OGH0002:1976:RS0002983`, 3Ob14/76; 1976-04-27): »Das Versteigerungsverfahren ist dann gegen die übrigen Verpflichteten fortzusetzen.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 206 (früher, heute § 150), OGH **RS0001692** (`ECLI:AT:OGH0002:1972:RS0001692`, 3Ob56/72; 1972-06-08): »Der Umstand, daß die Aufschiebung der Exekution nicht gegen sämtliche betreibende Gläubiger beantragt wurde, schließt grundsätzlich nicht die Bewilligung der Aufschiebung nur gegen einen einzelnen Gläubiger aus.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 207 (früher, heute § 151), OGH **RS0001570** (`ECLI:AT:OGH0002:2005:RS0001570`, 5Ob281/04s; 3Ob153/09k; 2009-09-30): »§ 137 Abs 1 Satz 3 EO (idF der EO-Novelle 2000) eröffnet dem betreibenden Gläubiger die Möglichkeit, auf ein Pfandrecht im besseren Rang hinzuweisen.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 207 (früher, heute § 151), OGH **RS0002987** (`ECLI:AT:OGH0002:1974:RS0002987`, 3Ob70/74; 1974-04-24): »so beginnt die Frist des § 208 Abs 1 EO mit der Rechtskraft des diesen einzelnen Gläubiger betreffenden Einstellungsbeschlusses.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 207 (früher, heute § 151), OGH **RS0002985** (`ECLI:AT:OGH0002:1953:RS0002985`, 1Ob444/53; 3Ob22/61; 1961-02-01): »Die Frist des § 207 Abs 1 EO ist eine Präklusivfrist.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 207 (früher, heute § 151), OGH **RS0002694** (`ECLI:AT:OGH0002:1955:RS0002694`, 7Ob384/55; 1955-09-14): »Bei einer Einstellung der Zwangsversteigerung nach § 12 AO ist die im Grundbuch haftende Anmerkung der Einleitung des Versteigerungsverfahrens nicht zu löschen.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0002034** (`ECLI:AT:OGH0002:1971:RS0002034`, 3Ob52/71; 5Ob4/91; 5Ob122/92; 3Ob64/93; 5Ob281/00k; 3Ob191/10z; 3Ob239/11k; 5Ob165/25p; 2026-06-16): »Wird erst nach Ablauf der 14-tägigen Frist (§ 207 EO) eine Pfandrechtseinverleibung nach § 208 EO beantragt, so stellt die Bewilligung der Pfandrechtseinverleibung gemäß den §§ 87 ff EO im laufenden Rang ein zulässiges Minus dar.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0002516** (`ECLI:AT:OGH0002:1979:RS0002516`, 3Ob82/79; 3Ob2320/96i; 3Ob223/19v; 2020-02-26): »Im Falle eines Antrages nach § 208 EO sind die Voraussetzungen für diese Pfandrechtseinverleibung ohne Rücksicht darauf, ob die Anmerkung der Einleitung des Versteigerungsverfahrens zulässig war, selbständig zu prüfen« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), LG Wels (Gericht zweiter Instanz, nicht OGH) **RWE0000079** (`ECLI:AT:LG00519:2013:RWE0000079`, 22R76/13b; 2013-03-06): »Für kurz aufeinanderfolgende Anträge auf zwangsweise Pfandrechtsbegründung und auf Zwangsversteigerung sind nur dann Kosten zuzusprechen, wenn die Notwendigkeit dieser Vorgangsweise ausreichend dargetan wird« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), LG für ZRS Graz (Gericht zweiter Instanz, nicht OGH) **RGZ0000027** (`ECLI:AT:LG00638:2008:RGZ0000027`, 4R237/08i; 2008-08-13): »Beim Antrag auf Einverleibung des Pfandrechtes im Rang der Anmerkung der Einleitung des Versteigerungsverfahrens gemäß §208 EO handelt es sich nicht um einen "einleitenden Antrag" iSd §23 Abs8 RATG.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0121345** (`ECLI:AT:OGH0002:2006:RS0121345`, 5Ob163/06s; 2006-10-03): »Der betreibende Gläubiger erlangt durch den aus den §§ 137 f, 208 EO ableitbaren Schutz- und Sicherungszweck insoweit eine dem einverleibten Pfandgläubiger ähnliche Stellung« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), LG Krems an der Donau (Gericht zweiter Instanz, nicht OGH) **RKR0000210** (`ECLI:AT:LG00129:2005:RKR0000015`, 1R80/05b; 2005-07-25): »Bei offenkundigen hohen vorrangigen Pfandrechten hat die betreibende Partei« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0117665** (`ECLI:AT:OGH0002:2003:RS0117665`, 3Ob10/03x; 2003-05-28): »Auch ein gemäß § 208 Abs 1 EO einverleibtes Pfandrecht ermöglicht es, gemäß § 88 Abs 3 EO gegenüber späteren Erwerbern der Liegenschaft unmittelbar Exekution zu führen.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0002991** (`ECLI:AT:OGH0002:1967:RS0002991`, 3Ob42/67; 3Ob35/85; 7Ob572/90; 3Ob89/91; 3Ob1003/96; 1998-04-15): »Das Recht, im Range eines vom Konkurs nicht berührten Pfandrechtes Befriedigung zu suchen, wird dem betreibenden Gläubiger durch die Konkurseröffnung nicht genommen« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0003000** (`ECLI:AT:OGH0002:1979:RS0003000`, 3Ob82/79; 1979-09-12): »Der Pfandrechtseinverleibung im Range der Anmerkung der Einleitung des Versteigerungsverfahrens steht das rangmäßig vor dieser einverleibte Belastungs- und Veräußerungsverbot zugunsten einer anderen Person entgegen.« Einordnung: frühere Gliederung, anderer Inhalt.
* § 208 (früher, heute § 152), OGH **RS0002994** (`ECLI:AT:OGH0002:1979:RS0002994`, 3Ob82/79; 1979-09-12): »Die Entscheidung über die Einverleibung des Pfandrechtes gemäß § 208 EO ist dem aus einem Veräußerungs- und Belastungsverbot Berechtigten zuzustellen.« Einordnung: frühere Gliederung, anderer Inhalt.

## Spannungen

### Sonstige Schäden nicht im Feststellungsbeschluss
**Art:** Einschränkung

**Wortlaut:** § 206 Abs 2 Satz 1 EO (`NOR40233712`): „Der Ausfall am Meistbot, die Kosten der Wiederversteigerung und die entgangenen Zinsen gemäß § 201 Abs. 3 sind von Amts wegen durch Beschluss des Exekutionsgerichtes festzustellen.“

**Rechtsprechung:** OGH RS0003182, 2Ob741/32, zuletzt 3Ob161/10p, 2010-11-11 (zum früheren § 155): »Im Falle der Wiederversteigerung der Liegenschaft sind nur der Ausfall am Meistbot und die Kosten der Wiederversteigerung vom Exekutionsgerichte festzustellen, während die Geltendmachung der sonstigen den Gläubigern durch die Saumsal des Erstehers verursachten Schäden dem ordentlichen Rechtswege vorbehalten bleibt.« Ebenso OGH RS0003190.

**Modell:** `feststellungNach206` gibt für sonstige Schäden nach dem Wortlaut ‚nicht geregelt‘ (Satz 1 nennt sie nur nicht, kein ‚nur‘), nach der Rechtsprechung `ausgeschlossen`; beide zusammen `offen` (`haftung206_beispiele`). Die Haftung selbst (Abs 1) bleibt in beiden Sichten.

### Verbücherung erst nach Rechtskraft des Zuschlags
**Art:** Ergänzung

**Wortlaut:** § 207 Abs 2 Satz 1 EO (`NOR40233713`): „Die Übergabe der Liegenschaft sowie des veräußerten Zubehörs an den Ersteher und die bücherliche Eintragung seines Eigentumsrechtes hat erst nach Erfüllung aller Versteigerungsbedingungen zu erfolgen.“

**Rechtsprechung:** OGH RS0008292, 5Ob7/93, zuletzt 5Ob62/15a, 2015-03-24 (zum gleich lautenden früheren § 156 Abs 2 mit § 237 Abs 1): »Erst die Erfüllung dieser Eintragungsvoraussetzungen würde dem Ersteher gemäß §§ 156 Abs 2, 237 Abs 1 EO die Verbücherung seines unbedingten Eigentumsrechtes ermöglichen.« (gemeint: Erfüllung aller Versteigerungsbedingungen und Rechtskraft der Zuschlagserteilung); ähnlich OGH RS0123680.

**Modell:** `vollzugNach207` schließt die Eintragung nach der Rechtsprechung ohne Rechtskraft aus, nach dem Wortlaut sagt Satz 1 dazu nichts; beide zusammen `offen` (`vollzug207_wortlaut_und_rechtsprechung`). Die Übergabe bleibt in beiden Sichten gleich.

### Der säumige Ersteher darf mitbieten
**Art:** Novelle

**Wortlaut:** § 205 Abs 3 Satz 2 EO (`NOR40237096`): „Der säumige Ersteher ist vom Bieten nicht ausgeschlossen; er hat jedoch eine Sicherheitsleistung in der Höhe des geringsten Gebots vor dem Beginn des Bietens zu erlegen.“

**Rechtsprechung:** OGH RS0003140, 3Ob144/82, 1983-06-15 (zum früheren § 154 ohne diese Regel, `NOR12021077`): »Der säumige Ersteher ist bei einer Wiederversteigerung grundsätzlich vom Bieten in sinngemäßer Anwendung des § 180 Abs 1 EO ausgeschlossen.«

**Modell:** Der Rechtssatz ist durch den späteren Abs 3 Satz 2 überholt (schon im früheren § 154 in der Fassung vom 30. 6. 2021, `NOR40009526`); keine eigene Sicht. `bieten205` rechnet nur den Wortlaut, mit der Lesart des ‚jedoch‘ als Eingabe (`bieten205_grenze`, `bieten205_lesarten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚jedoch‘ (§ 205 Abs 3 Satz 2):** Ob ein säumiger Ersteher ohne die Sicherheitsleistung mitbieten darf, sagt der Satz nicht ausdrücklich; `bieten205` nimmt die Lesart als Eingabe (`Lesart205`: Erlag als Bedingung der Zulassung oder nur als Pflicht), `bieten205_lesarten` zeigt, wo sie abweichen. Die Art der Sicherheit folgt § 179 Abs 1 über die entsprechende Anwendung (Wertung, ob eine Abweichung geboten ist).
* **Säumnis ohne Erlag (§ 205 Abs 1):** Ohne Erlag ist der Ersteher mit dem Ablauf der Frist säumig (`saeumig205`). ‚ordnungsgemäß‘ ist eine Wertung.
* **Rekursfrist (§ 205 Abs 2 Satz 1):** 14 Tage nach § 65 mit § 521 Abs 1 ZPO, Verschiebung nach § 126 Abs 2 ZPO wie `Rekurs65.rekursfristEnde65`; ein Antrag auf Beigebung eines Rechtsanwalts ist nicht berücksichtigt.
* **Vorbehaltener Zuschlag (§ 207 Abs 1 Satz 2 bis 4):** Satz 2 nennt nur die Gefahr; das Modell lässt auch Früchte, Lasten, Abgaben und Verzinsung mit dem vorbehaltenen Zuschlag übergehen (‚Von diesem Tage an‘ verweist auf den Tag des Satzes 1; `uebergang207_vorbehalten_wie_erteilt`).
* **Zinsen (§ 206 Abs 2 Satz 2):** Beginn der Verzinsung offen (Zahl der Tage als Eingabe); Jahr zu 365 Tagen und Rundung als Lesart wie `Lasten200.zinsen201`.
* **Ausfall über dem geringsten Gebot (§ 206 Abs 4 mit § 85 Abs 2):** Ein Meistbot der ersten Versteigerung unter dem geringsten Gebot ist unmöglich (`none`).
* **Überschuss der Abzüge (§ 208 Abs 1 Satz 2):** Übersteigen Abgaben, Kosten und Zinsen die Früchte, ist nichts zurückzuerstatten; ob der Ersteher den Überschuss verlangen kann, sagt der Satz nicht (`betrag208`).
* **Ohne Antrag (§ 208 Abs 2 Satz 1):** Der frühere § 157 Abs 2 verlangte einen Antrag; der heutige Text nennt keinen, das Modell rechnet ohne Antrag (`schritt208`).
* **Mehrere säumige Ersteher (§ 206 Abs 1):** Gegen welches Meistbot der Ausfall des ersten Erstehers zu rechnen ist, sagt der Text nicht; das Beispiel folgt RS0126409 (`ausfall206_kette`).

## Befunde

Das Modul `Wiederversteigerung205` bildet §§ 205 bis 208 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 205 Abs 1, Feiertag (`wiederversteigerung205_feiertag`):** Frist des § 201 ab Rechtskraft des Zuschlags am 8. 10. 2026 bis zum Feiertag 8. 12., verschoben auf den 9. 12.; ohne Erlag am 10. 12. Wiederversteigerung.
* **§ 205 Abs 1 mit § 201 (`saeumig205_wie_201`):** Für alle Kalender, Tage und Grundverkehrsfälle ist ein ordnungsgemäßer Erlag genau dann säumig, wenn er nach `Lasten200.rechtzeitig201` nicht rechtzeitig ist.
* **§ 205 Abs 1, Erfolgshaftung (`wiederversteigerung205_nicht_nach_erlag`):** Für alle Fristen: rechtzeitiger und ordnungsgemäßer Erlag schließt die Wiederversteigerung aus; ein Verschulden wird nicht gelesen.
* **§ 205 Abs 2 Satz 1, Feiertag (`unterbleiben205_feiertag`):** Zustellung am 24. 11. 2026, Rekursfrist bis 9. 12. (8. 12. Feiertag).
* **§ 205 Abs 2 Satz 2 mit §§ 191, 192 und 208 (`wegfall205_folgen`, `wegfall205_vor_rechtskraft`):** Für alle Tage: ab Rechtskraft Fortdauer der Verwaltung, Erträgnisse in die Verteilungsmasse, Rückerstattung der ganzen Früchte.
* **§ 205 Abs 3 Satz 2 mit §§ 85 und 179 (`bieten205_deckt_vadium`):** Für alle Beträge deckt die zulässige Sicherheitsleistung des säumigen Erstehers (Lesart Bedingung) auch das Vadium nach § 179.
* **§ 205 Abs 3 Satz 2, Lesarten (`bieten205_lesarten`):** Für alle Eingaben: als Pflicht gelesen darf er immer mitbieten; als Bedingung gelesen gleich, sobald er vor dem Beginn eine Sparurkunde über mindestens das geringste Gebot erlegt; ohne Erlag weichen die Lesarten ab.
* **§ 206 (`ausfall206_nie_mit_mehrbetrag`, `deckung206_summe`, `exekution206_ohne_rest`):** Für alle Beträge schließen Ausfall und Mehrbetrag einander aus; Berichtigtes und Rest ergeben den Betrag; ohne Rest keine Exekution. Die Exekution rechnet `Lasten200.exekution202` (gleicher Wortlaut wie § 202 Abs 2 Satz 3 und 4), die Zinsen `Lasten200.zinsen201`.
* **§ 207 (`uebergang207_vorbehalten_wie_erteilt`, `fruechte207_mit_191`):** Für alle Tage wirkt der vorbehaltene Zuschlag wie der erteilte; die Früchte bei einstweiliger Verwaltung über `Verwaltung188.verwendung191`.
* **§ 208 (`betrag208_hoechstens`, `rueckerstattung208_und_187a`):** Für alle Eingaben nie mehr als die Früchte; die Rückerstattung nach Aufhebung setzt die Rechtskraft voraus, vor der § 187a Abs 5 die Rückabwicklung ausschließt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚keinen Anspruch‘ = `ausgeschlossen`; ‚erst nach‘ = vorher `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘. ‚auf Antrag oder von Amts wegen‘: der Antrag ist keine Eingabe.
* Beträge in Cent. Erlag, Rechtskraft, Grundverkehr, Erfüllung der Versteigerungsbedingungen, Saumsal als Grund der Wiederversteigerung, Wegfall des Zuschlags und Räumungskosten sind Tatsachen; Ordnungsmäßigkeit, Verursachung sonstiger Schäden, Nötigkeit der Verwertung und Abweichung bei entsprechender Anwendung sind Wertungen.
* Tage als `KalenderTag`. Die Frist des § 201 (zwei Monate, `Datum.plusMonate`, Klemmregel am Monatsende, Verschiebung nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb, am Karfreitag offen) aus `Lasten200.fristEnde201`; die Rekursfrist über `Rekurs65.rekursfristEnde65`.
* Unmögliche Eingaben ergeben `none`: geringstes Gebot null (`bieten205`), Meistbot null und ein erstes Meistbot unter dem geringsten Gebot (`ausfall206`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Wiederversteigerung205`. Erster Lauf: 92 Mutanten, 72 gültig, 65 getötet, 7 überlebt, 20 ungültig (Typfehler im Mutanten). Danach neue Fälle in `ausfall206_grenze` (geringstes Gebot ein Cent und null) und `unterbleiben205_feiertag` (Zustellung am 1. 12.). Zweiter, voller Lauf: 92 Mutanten, 72 gültig, 66 getötet, 6 überlebt, 20 ungültig. Die sechs Überlebenden sind gleichwertig:

* `feststellung206` und `vollzug207` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `saeumig205` mit vertauschten Argumenten von `Wertung.und`: symmetrisch.
* `zinsen206` mit vertauschtem Betrag und Tagen: `Lasten200.zinsen201` multipliziert beide.
* `fruechte207` mit der Wirkung ‚Abgaben‘ statt ‚Früchte‘: `uebergang207` behandelt beide gleich.
* `vollzug207` mit verneinter Rechtskraft in der Wortlaut-Sicht: der Wortlaut liest sie nicht.

Ohne gültigen Werkzeug-Mutanten waren `wiederversteigerung205`, `rekursfristEnde205` und `haftung206`; Handmutanten (je eigene Datei unter `~/scratch/eo/tmp-B/`): verneinte Säumnis, Endbeschluss statt ‚anderer‘ Beschluss, fester Zustelltag, sonstiger Schaden stets `besteht`, übrige Posten ‚nicht geregelt‘: alle fünf getötet.

Nachlauf nach dem Review (Lesart des ‚jedoch‘ in § 205 Abs 3 Satz 2 als Eingabe), nur `--def bieten205`: 11 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 4 ungültig.

## Nicht modelliert

* @nicht-modelliert p207/abs2/satz2: Satz 2 verweist nur auf das Verfahren nach § 349 (Räumungsexekution); dieses rechnet `Raeumung349.vollzug349`, das Modul hier ruft es nicht auf.
* @nicht-modelliert p208/abs4: Die landesgesetzlichen Sondervorschriften der Grundverkehrsgesetze sind nicht modelliert; Abs 4 verweist nur auf sie.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 205, 206, 207, 208 EO, OGH RS0003182, RS0008292, RS0003140, RS0105088, RS0126409 | `wiederversteigerung205_feiertag`, `saeumig205_wie_201`, `unterbleiben205_feiertag`, `wegfall205_folgen`, `bieten205_deckt_vadium`, `haftung206_beispiele`, `ausfall206_nie_mit_mehrbetrag`, `deckung206_summe`, `fruechte207_mit_191`, `vollzug207_wortlaut_und_rechtsprechung`, `betrag208_hoechstens`

namespace AustrianLawLean.EO.Wiederversteigerung205

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Termin177 (Sicherheit179)
open AustrianLawLean.EO.Verwaltung188 (Zuschlag190 Wegfall192)
open AustrianLawLean.EO.Lasten200 (Rundung201 Antragsteller202)

/-! ## Wiederversteigerung (§ 205) -/

/-- **§ 205 Abs 1 (Säumnis):** Ist das Meistbot am Tag nicht ‚rechtzeitig und ordnungsgemäß berichtigt‘? Eingaben: das Ende der Frist für den Erlag (ein `Ende`, etwa die zwei Monate des § 201 Abs 1), der Tag des vollständigen Erlags (keiner: noch nicht erlegt) und die Wertung, ob der Erlag ordnungsgemäß ist. Bis zum Tag erlegt: säumig, wenn der Erlag nicht rechtzeitig (`Ende.rechtzeitig` am Tag des Erlags) oder nicht ordnungsgemäß ist (Kleene-‚und‘, verneint). Am Tag noch nicht erlegt: säumig, sobald die Frist am Tag abgelaufen ist (bei einem offenen Ende dazwischen `offen`); die Ordnungsmäßigkeit liest dieser Zweig nicht. Ein Verschulden liest die Rechnung nicht (OGH RS0105088: ‚Erfolgshaftung‘).
    * @key p205/abs1 -/
def saeumig205 (frist : Ende) (erlag : Option KalenderTag) (ordnungsgemaess : Wertung) (tag : KalenderTag) : Wertung :=
  match erlag with
  | some e =>
    if e.val.toTag ≤ tag.val.toTag then Wertung.nicht (Wertung.und (frist.rechtzeitig e.val.toTag) ordnungsgemaess)
    else Wertung.nicht (frist.rechtzeitig tag.val.toTag)
  | none => Wertung.nicht (frist.rechtzeitig tag.val.toTag)

/-- **§ 205 Abs 1:** Findet am Tag die Wiederversteigerung statt (ist sie anzuordnen)? Ist der Ersteher säumig (`saeumig205`), ‚findet … die Wiederversteigerung der Liegenschaft auf Kosten und Gefahr des säumigen Erstehers statt‘ (`besteht`); offen `offen`; sonst sagt Abs 1 nichts. ‚auf Antrag oder von Amts wegen‘: Der Antrag ist unerheblich und daher keine Eingabe.
    * @key p205/abs1 -/
def wiederversteigerung205 (frist : Ende) (erlag : Option KalenderTag) (ordnungsgemaess : Wertung) (tag : KalenderTag) : Ausgang :=
  folgeWenn (saeumig205 frist erlag ordnungsgemaess tag)

/-- **§ 205 Abs 2 Satz 1 (Fristende):** Das Ende der ‚Frist zum Rekurs gegen die Anordnung der Wiederversteigerung‘ ab der Zustellung der Anordnung an den Ersteher: die Rekursfrist des § 65 (`Rekurs65.rekursfristEnde65`, Beschluss der Art ‚anderer‘, 14 Tage nach § 521 Abs 1 ZPO; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO auf den nächsten Werktag).
    * @key p205/abs2/satz1 -/
def rekursfristEnde205 (k : Fristkalender) (zustellung : KalenderTag) : Nat :=
  Rekurs65.rekursfristEnde65 .wortlaut k .anderer zustellung

/-- **§ 205 Abs 2 Satz 1:** Unterbleibt die Wiederversteigerung? Erlegt der säumige Ersteher ‚vor Ablauf der Frist zum Rekurs gegen die Anordnung der Wiederversteigerung‘ (am Tag des Erlags höchstens `rekursfristEnde205`; auch ein Erlag vor der Zustellung ist vor Ablauf) ‚den noch offenen Betrag des Meistbots samt Zinsen‘ (Beträge in Cent: erlegt mindestens der offene Betrag und die Zinsen): `besteht`. Sonst sagt Satz 1 nichts (kein ‚nur‘).
    * @key p205/abs2/satz1 -/
def unterbleiben205 (k : Fristkalender) (zustellung erlag : KalenderTag) (offen zinsen erlegt : Nat) : Ausgang :=
  if offen + zinsen ≤ erlegt && erlag.val.toTag ≤ rekursfristEnde205 k zustellung then .besteht else .nichtGeregelt

/-- **§ 205 Abs 2 Satz 2:** Hat der Zuschlag der ersten Versteigerung am Tag seine Wirksamkeit verloren? ‚Mit Rechtskraft der Anordnung der Wiederversteigerung‘ (Tag der Rechtskraft; keiner: nicht rechtskräftig): ab diesem Tag der Wegfall `Verwaltung188.Wegfall192.wiederversteigerung` (den §§ 191 Z 4, 192 und 208 Abs 1 lesen); vorher kein Wegfall nach Satz 2 (`none`, ‚nicht geregelt‘).
    * @key p205/abs2/satz2 -/
def wegfall205 (rechtskraft : Option KalenderTag) (tag : KalenderTag) : Option Wegfall192 :=
  match rechtskraft with
  | some r => if r.val.toTag ≤ tag.val.toTag then some .wiederversteigerung else none
  | none => none

/-- Wie ‚er hat jedoch eine Sicherheitsleistung … zu erlegen‘ (§ 205 Abs 3 Satz 2) zu lesen ist; der Satz sagt nicht, was ohne Erlag folgt. -/
inductive Lesart205 where
  /-- Der Erlag ist Voraussetzung des Bietens: ohne ihn ist der säumige Ersteher ausgeschlossen. -/
  | bedingung
  /-- Der Erlag ist nur eine Pflicht: ‚nicht ausgeschlossen‘ gilt auch ohne ihn. -/
  | pflicht
  deriving DecidableEq, Repr

/-- **§ 205 Abs 3 Satz 2 mit Satz 1 (je Lesart):** Darf der säumige Ersteher bei der Wiederversteigerung mitbieten? ‚Der säumige Ersteher ist vom Bieten nicht ausgeschlossen; er hat jedoch eine Sicherheitsleistung in der Höhe des geringsten Gebots vor dem Beginn des Bietens zu erlegen‘. Ob der Erlag Voraussetzung ist, sagt der Satz nicht (Lesart, Kopf, Wortlautfragen). Liest man ihn als **Pflicht**, `besteht` (‚nicht ausgeschlossen‘). Liest man ihn als **Bedingung**: Erlegt er nicht vor dem Beginn des Bietens (Tatsache) mindestens das geringste Gebot (Cent), `ausgeschlossen`. Sonst entscheidet die Art der Sicherheit: § 179 Abs 1 (nur Sparurkunden, `Termin177.geeignet179`) gilt nach Satz 1 ‚unter entsprechender Anwendung‘ (`Verwaltung188.entsprechend188` mit der Wertung, ob eine Abweichung geboten ist): geeignet oder Abweichung geboten `besteht` (nicht ausgeschlossen), ungeeignet `ausgeschlossen`, offen `offen`. Ein geringstes Gebot null ist unmöglich: `none`.
    * @key p205/abs3/satz1
    * @key p205/abs3/satz2 -/
def bieten205 (l : Lesart205) (geringstesGebot : Nat) (vorBeginn : Bool) (abweichungGeboten : Wertung) (s : Sicherheit179) : Option Ausgang :=
  let betrag := match s with
    | .sparurkunde _ b => b
    | .andere b => b
  if geringstesGebot = 0 then none
  else if l = .pflicht then some .besteht
  else if !vorBeginn || betrag < geringstesGebot then some .ausgeschlossen
  else some (match Verwaltung188.entsprechend188 abweichungGeboten (Termin177.geeignet179 s) with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht)

/-- Ein Recht, dessen Inhaber nach § 205 Abs 4 vom neuerlichen Versteigerungstermin in Kenntnis zu setzen sein kann. -/
inductive Recht205 where
  /-- Ein dingliches Recht oder eine dingliche Last (begründet). -/
  | dinglich
  /-- Ein Wiederkaufsrecht (eingetragen). -/
  | wiederkauf
  /-- Ein Vorkaufsrecht (eingetragen). -/
  | vorkauf
  deriving DecidableEq, Repr

/-- **§ 205 Abs 4 mit Abs 3 Satz 1 und § 171:** Ist der Inhaber des Rechts vom neuerlichen Versteigerungstermin in Kenntnis zu setzen? Wurde das Recht ‚erst nach Anberaumung der ersten Versteigerung‘ begründet oder eingetragen (Tage; am Tag der Anberaumung selbst ist die Reihenfolge offen: `offen`): `besteht` (‚auch jene Personen‘), die Liegenschaft über § 238 (`Versteigerung133.liegenschaft238`). Früher begründete Rechte nennt Abs 4 nicht; für sie gilt § 171 nach Abs 3 Satz 1 entsprechend (`Verwaltung188.entsprechend188` über `Edikt167.zustellung171`: dinglich Berechtigte und Vorkaufsberechtigte); das Wiederkaufsrecht nennt § 171 nicht (‚nicht geregelt‘).
    * @key p205/abs4
    * @key p205/abs3/satz1 -/
def kenntnis205 (g : Gegenstand97) (r : Recht205) (anberaumungErste begruendet : KalenderTag) (abweichungGeboten : Wertung) : Ausgang :=
  if anberaumungErste.val.toTag < begruendet.val.toTag then liegenschaft238 g .besteht
  else if anberaumungErste.val.toTag = begruendet.val.toTag then .offen
  else match r with
    | .dinglich => Verwaltung188.entsprechend188 abweichungGeboten (Edikt167.zustellung171 g .dinglichBerechtigter)
    | .vorkauf => Verwaltung188.entsprechend188 abweichungGeboten (Edikt167.zustellung171 g .vorkaufsberechtigter)
    | .wiederkauf => .nichtGeregelt

/-! ## Haftung des säumigen Erstehers (§ 206) -/

/-- Wofür der säumige Ersteher nach § 206 Abs 1 haften kann. -/
inductive Posten206 where
  /-- Der Ausfall am Meistbot (`ausfall206`). -/
  | ausfall
  /-- Die Kosten der Wiederversteigerung. -/
  | kosten
  /-- Die entgangenen Zinsen nach § 201 Abs 3. -/
  | zinsen201
  /-- Ein sonstiger Schaden; das Feld ist die Wertung, ob er durch die Saumsal verursacht ist. -/
  | sonstigerSchaden (durchSaumsal : Wertung)
  deriving DecidableEq, Repr

/-- **§ 206 Abs 1:** Haftet der säumige Ersteher für den Posten? Für den Ausfall am Meistbot, die Kosten der Wiederversteigerung und die entgangenen Zinsen nach § 201 Abs 3: `besteht`; für ‚alle sonst durch seine Saumsal verursachten Schäden‘ nach der Wertung (verursacht `besteht`, offen `offen`, sonst sagt Abs 1 nichts). Er haftet ‚sowohl mit dem Vadium und dem erlegten Betrag des Meistbots wie mit seinem übrigen Vermögen‘: die Reihenfolge der Berichtigung rechnet `deckung206`.
    * @key p206/abs1 -/
def haftung206 : Posten206 → Ausgang
  | .sonstigerSchaden w => folgeWenn w
  | _ => .besteht

/-- **§ 206 Abs 2 Satz 1 (je Sicht):** Ist der Posten von Amts wegen durch Beschluss des Exekutionsgerichts festzustellen? Ausfall, Kosten der Wiederversteigerung und entgangene Zinsen nach § 201 Abs 3: `besteht`. Sonstige Schäden nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** sind sie im ordentlichen Rechtsweg geltend zu machen (OGH RS0003182, RS0003190, zum früheren § 155: `ausgeschlossen`).
    * @key p206/abs2/satz1 -/
def feststellungNach206 (s : Sicht5b) : Posten206 → Ausgang
  | .sonstigerSchaden _ => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | _ => .besteht

/-- **§ 206 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p206/abs2/satz1 -/
def feststellung206 (p : Posten206) : Ausgang :=
  beide5b (feststellungNach206 .wortlaut p) (feststellungNach206 .rechtsprechung p)

/-- Wie die Wiederversteigerung ausgeht (§ 206 Abs 1, 3 und 4; Beträge in Cent). -/
inductive Ergebnis206 where
  /-- Sie erbringt ein Meistbot. -/
  | meistbot (betrag : Nat)
  /-- Sie bleibt erfolglos; das Feld ist das geringste Gebot (§ 85 Abs 2). -/
  | erfolglos (geringstesGebot : Nat)
  deriving DecidableEq, Repr

/-- **§ 206 Abs 1, 3 und 4:** Der Ausfall am Meistbot in Cent, ‚der sich bei der Wiederversteigerung ergibt‘ (Meistbot der ersten Versteigerung in Cent). Erbringt sie ein Meistbot, der Unterschied zum Meistbot der ersten Versteigerung; ist das neue Meistbot höher, ist der Ausfall null, und auf den Mehrbetrag hat der säumige Ersteher keinen Anspruch (Abs 3, `mehrbetrag206`). ‚Bleibt die Wiederversteigerung erfolglos, so gilt als Ausfall am Meistbot der Unterschiedsbetrag zwischen dem geringsten Gebot (§ 85 Abs. 2) und dem Meistbot des säumigen Erstehers‘ (Abs 4). Unmöglich (`none`): ein Meistbot oder geringstes Gebot null und ein Meistbot der ersten Versteigerung unter dem geringsten Gebot (§ 85 Abs 2 Satz 3: solche Gebote dürfen nicht berücksichtigt werden).
    * @key p206/abs1
    * @key p206/abs4 -/
def ausfall206 (erstes : Nat) : Ergebnis206 → Option Nat
  | .meistbot n => if n = 0 || erstes = 0 then none else some (erstes - n)
  | .erfolglos g => if g = 0 || erstes < g then none else some (erstes - g)

/-- **§ 206 Abs 3:** Hat der säumige Ersteher Anspruch auf den Betrag, um den das Meistbot der Wiederversteigerung das der ersten überschreitet (Cent)? Überschreitet es: ‚keinen Anspruch‘ (`ausgeschlossen`); sonst gibt es keinen Mehrbetrag und Abs 3 sagt nichts.
    * @key p206/abs3 -/
def mehrbetrag206 (erstes neues : Nat) : Ausgang :=
  if erstes < neues then .ausgeschlossen else .nichtGeregelt

/-- **§ 206 Abs 2 Satz 2 (je Rundung):** Wie hoch sind die Zinsen des festgestellten Betrags (Cent) für eine Zahl von Tagen? ‚mit 4% zu verzinsen‘ lautet wie § 201 Abs 3 Satz 1 und § 202 Abs 2 Satz 2: gerechnet über `Lasten200.zinsen201` (Jahr zu 365 Tagen als Annahme, Rundung auf Cent als Lesart `Lasten200.Rundung201`, Rahmen in `Lasten200.zinsen201_rundung`). Ab welchem Tag verzinst wird, sagt der Text nicht; die Zahl der Tage ist Eingabe.
    * @key p206/abs2/satz2 -/
def zinsen206 (r : Rundung201) (betrag tage : Nat) : Nat :=
  Lasten200.zinsen201 r betrag tage

/-- **§ 206 Abs 1 und Abs 2 Satz 3:** Wie viel des Betrags (Cent) wird aus dem Vadium und dem erlegten Betrag des Meistbots berichtigt, und wie viel bleibt für die Exekution in das übrige Vermögen? ‚Soweit diese Beträge nicht aus dem Vadium und dem erlegten Betrag des Meistbots berichtigt werden können‘: zuerst aus Vadium und Erlag, höchstens bis zu deren Summe; der Rest (null, wenn sie reichen) ist nach Rechtskraft im Weg der Exekution hereinzubringen (`exekution206`).
    * @key p206/abs1
    * @key p206/abs2/satz3 -/
def deckung206 (betrag vadium erlegt : Nat) : Nat × Nat :=
  let aus := min betrag (vadium + erlegt)
  (aus, betrag - aus)

/-- **§ 206 Abs 2 Satz 3 und 4, § 208 Abs 2 Satz 3:** Kann der Antragsteller beim Exekutionsgericht die Exekution zugunsten der Verteilungsmasse beantragen? Die Sätze lauten wie § 202 Abs 2 Satz 3 und 4 (‚nach Rechtskraft des Beschlusses‘, ‚der betreibende Gläubiger und jede der übrigen auf das Meistbot gewiesenen Personen‘): gerechnet über `Lasten200.exekution202`. Hinzu kommt bei § 206, dass ein Rest bleibt (`deckung206`, Rest in Cent; bei § 208 der zurückzuerstattende Betrag): ohne Rest sagen die Sätze nichts (kein ‚nur‘, kein ‚erst‘).
    * @key p206/abs2/satz3
    * @key p206/abs2/satz4
    * @key p208/abs2/satz3 -/
def exekution206 (rechtskraeftig : Bool) (rest : Nat) (p : Antragsteller202) : Ausgang :=
  if rest = 0 then .nichtGeregelt else Lasten200.exekution202 rechtskraeftig p

/-! ## Gefahr, Nutzungen, Lasten und Übergabe (§ 207) -/

/-- Was nach § 207 Abs 1 mit dem Tag der Zuschlagserteilung auf den Ersteher übergeht. -/
inductive Wirkung207 where
  /-- Die Gefahr der Liegenschaft (Satz 1 und 2). -/
  | gefahr
  /-- Die Früchte und Einkünfte (Satz 3). -/
  | fruechte
  /-- Eine mit dem Eigentum verbundene Last; das Feld sagt, ob sie durch das Versteigerungsverfahren erlischt (Satz 4). -/
  | last (erlischt : Bool)
  /-- Die Steuern und öffentlichen Abgaben, die von der Liegenschaft zu entrichten sind (Satz 4). -/
  | abgaben
  /-- Die Verzinsung der in Anrechnung auf das Meistbot übernommenen Schuldbeträge (Satz 4). -/
  | verzinsung
  deriving DecidableEq, Repr

/-- **§ 207 Abs 1:** Trifft die Wirkung den Ersteher am Tag? Erst ein erteilter Zuschlag (`Verwaltung188.Zuschlag190`, Tag der Erteilung) lässt etwas übergehen; ohne Zuschlag sagt Abs 1 nichts. ‚mit dem Tage der Erteilung des Zuschlages‘ bzw. ‚Von diesem Tage an‘: ab diesem Tag `besteht`, vorher sagt Abs 1 nichts. Satz 2: Die Gefahr geht ‚auch dann‘ über, wenn die Übertragung landesgesetzlichen Grundverkehrsgesetzen unterliegt (der unter Vorbehalt erteilte Zuschlag wie der erteilte; das Modell liest auch Satz 3 und 4 so, siehe Kopf). Satz 4: eine Last, die durch das Versteigerungsverfahren erlischt, trägt er nicht (‚soweit sie nicht … erlöschen‘: ‚nicht geregelt‘).
    * @key p207/abs1/satz1
    * @key p207/abs1/satz2
    * @key p207/abs1/satz3
    * @key p207/abs1/satz4 -/
def uebergang207 (z : Zuschlag190) (zuschlag tag : KalenderTag) (w : Wirkung207) : Ausgang :=
  if z = .nichtErteilt || tag.val.toTag < zuschlag.val.toTag then .nichtGeregelt
  else match w with
    | .last true => .nichtGeregelt
    | _ => .besteht

/-- **§ 207 Abs 1 Satz 3 mit § 191 Z 4:** Gebühren dem Ersteher am Tag die Früchte und Einkünfte? Nach `uebergang207`; ist eine einstweilige Verwaltung nach § 190 angeordnet (Eingabe: Tag des Erlags des ganzen Meistbots und Wegfall des Zuschlags, wie in `Verwaltung188.verwendung191`; keine Verwaltung: `none`), werden die gerichtlich erlegten Erträgnisse dem Ersteher erst nach dem Erlag des gesamten Meistbots ausgefolgt (§ 191 Z 4 als besondere Regel): dann der Ausgang von `Verwaltung188.verwendung191` für den Ersteher.
    * @key p207/abs1/satz3 -/
def fruechte207 (z : Zuschlag190) (zuschlag tag : KalenderTag)
    (verwaltung : Option (Option KalenderTag × Option (Wegfall192 × KalenderTag))) : Ausgang :=
  match uebergang207 z zuschlag tag .fruechte, verwaltung with
  | .besteht, some (erlag, wegfall) => Verwaltung188.verwendung191 erlag wegfall .ersteher
  | a, _ => a

/-- Was nach § 207 Abs 2 Satz 1 erst nach Erfüllung aller Versteigerungsbedingungen geschehen darf. -/
inductive Handlung207 where
  /-- Die Übergabe der Liegenschaft und des veräußerten Zubehörs an den Ersteher. -/
  | uebergabe
  /-- Die bücherliche Eintragung seines Eigentumsrechts. -/
  | eintragung
  deriving DecidableEq, Repr

/-- **§ 207 Abs 2 Satz 1 (je Sicht):** Darf die Handlung erfolgen? ‚erst nach Erfüllung aller Versteigerungsbedingungen‘ (Tatsache): notwendige Bedingung, fehlt sie `ausgeschlossen`, ist sie erfüllt ‚nicht geregelt‘. Nach der **Rechtsprechung** verlangt die Verbücherung zudem die Rechtskraft der Zuschlagserteilung (OGH RS0008292, zum früheren § 156 Abs 2 mit § 237 Abs 1: ohne sie `ausgeschlossen`); der **Wortlaut** nennt sie nicht.
    * @key p207/abs2/satz1 -/
def vollzugNach207 (s : Sicht5b) (h : Handlung207) (erfuellt rechtskraeftig : Bool) : Ausgang :=
  if !erfuellt then .ausgeschlossen
  else if s = .rechtsprechung && h = .eintragung && !rechtskraeftig then .ausgeschlossen
  else .nichtGeregelt

/-- **§ 207 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p207/abs2/satz1 -/
def vollzug207 (h : Handlung207) (erfuellt rechtskraeftig : Bool) : Ausgang :=
  beide5b (vollzugNach207 .wortlaut h erfuellt rechtskraeftig) (vollzugNach207 .rechtsprechung h erfuellt rechtskraeftig)

/-- **§ 207 Abs 2 Satz 3:** Sind die Kosten einer zwangsweisen Räumung (Cent) durch Beschluss des Exekutionsgerichts festzusetzen und ist dem Verpflichteten die Zahlung an den Ersteher aufzutragen? Bei Räumungskosten über null beides `besteht` (dieselbe Voraussetzung); ohne Räumungskosten sagt Satz 3 nichts.
    * @key p207/abs2/satz3 -/
def raeumung207 (kosten : Nat) : Ausgang :=
  if 0 < kosten then .besteht else .nichtGeregelt

/-! ## Rückerstattung (§ 208) -/

/-- **§ 208 Abs 1 Satz 1:** Hat der Ersteher die bezogenen Früchte und Einkünfte zurückzuerstatten? Wird der Zuschlag rechtskräftig aufgehoben oder verliert er infolge der Anordnung der Wiederversteigerung (`wegfall205`) oder der gerichtlichen Annahme eines Überbots seine Wirksamkeit (`Verwaltung188.Wegfall192`): `besteht`; ohne Wegfall sagt Satz 1 nichts.
    * @key p208/abs1/satz1 -/
def rueckerstattung208 (wegfall : Option Wegfall192) : Ausgang :=
  if wegfall.isSome then .besteht else .nichtGeregelt

/-- Die Beträge der Abrechnung nach § 208 Abs 1 (Cent). -/
structure Abrechnung208 where
  /-- Die bezogenen Früchte und Einkünfte. -/
  fruechte : Nat
  /-- Die in der Zwischenzeit entrichteten Steuern und öffentlichen Abgaben. -/
  abgaben : Nat
  /-- Die auf Erzielung der Früchte und Einkünfte verwendeten Kosten. -/
  kosten : Nat
  /-- Die Zinsen des gerichtlich erlegten Betrags des Meistbots vom jeweiligen Erlagstag an. -/
  zinsen : Nat
  deriving DecidableEq, Repr

/-- **§ 208 Abs 1 Satz 2:** Der zurückzuerstattende Betrag (Cent), wenn der Ersteher alles in Abrechnung bringt, was er darf. Er ‚darf jedoch, wenn nicht wegen seiner Saumsal Wiederversteigerung stattfindet‘, Steuern und Abgaben, Kosten und Zinsen des erlegten Meistbots abziehen: bei Aufhebung und Überbot immer, bei der Wiederversteigerung nur, wenn sie nicht wegen seiner Saumsal stattfindet (Tatsache; nach § 205 stets, anders etwa nach § 208 Abs 4). Übersteigt der Abzug die Früchte, ist nichts zurückzuerstatten; ob der Ersteher den Überschuss verlangen kann, sagt Satz 2 nicht. Ohne Abzug die ganzen Früchte.
    * @key p208/abs1/satz2 -/
def betrag208 (w : Wegfall192) (wegenSaumsal : Bool) (a : Abrechnung208) : Nat :=
  if w = .wiederversteigerung && wegenSaumsal then a.fruechte
  else a.fruechte - min a.fruechte (a.abgaben + a.kosten + a.zinsen)

/-- Was das Exekutionsgericht nach § 208 Abs 2 und 3 zu tun hat. -/
inductive Schritt208 where
  /-- Die Rückerstattung durch Beschluss auftragen (Abs 2 Satz 1). -/
  | beschluss
  /-- Die wegen Verwertung der Früchte nötigen Anordnungen treffen; das Feld ist die Wertung, ob eine Anordnung nötig ist (Abs 2 Satz 1). -/
  | verwertung (noetig : Wertung)
  /-- Den früheren Ersteher vor der Erlassung des Beschlusses einvernehmen (Abs 2 Satz 2). -/
  | einvernahme
  /-- Die erstatteten Beträge oder den Erlös in gerichtliche Verwahrung nehmen; das Feld sagt, ob etwas erstattet oder erlöst ist (Abs 3). -/
  | verwahrung (erstattet : Bool)
  deriving DecidableEq, Repr

/-- **§ 208 Abs 2 Satz 1 und 2, Abs 3:** Ist der Schritt zu setzen? Nur wenn eine Rückerstattung nach Abs 1 besteht (`rueckerstattung208`; sonst sagen die Sätze nichts): Beschluss und Einvernahme `besteht`, Verwertung nach der Wertung, Verwahrung, wenn etwas erstattet oder erlöst ist.
    * @key p208/abs2/satz1
    * @key p208/abs2/satz2
    * @key p208/abs3 -/
def schritt208 (wegfall : Option Wegfall192) : Schritt208 → Ausgang
  | .beschluss => rueckerstattung208 wegfall
  | .einvernahme => rueckerstattung208 wegfall
  | .verwertung n => if wegfall.isSome then folgeWenn n else .nichtGeregelt
  | .verwahrung e => if wegfall.isSome && e then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Musterfrist für den Erlag: die zwei Monate des § 201 Abs 1 ab der Rechtskraft des Zuschlags am 8. 10. 2026 (`Lasten200.fristEnde201`), rechnerisches Ende am Dienstag, 8. 12. 2026 (Feiertag), verschoben auf den 9. 12. -/
def frist205 : Ende :=
  Lasten200.fristEnde201 kalender2026 (kt 2026 10 8)

/-- **§ 205 Abs 1, Fristende auf einem Feiertag:** Frist bis 8. 12. 2026 (Feiertag), verschoben auf den 9. 12. Nicht erlegt: am 8. und 9. 12. nicht säumig (Abs 1 sagt nichts), am 10. 12. Wiederversteigerung. Am 7. 12. ordnungsgemäß erlegt: nicht säumig, auch später; nicht ordnungsgemäß: säumig; Ordnungsmäßigkeit offen: `offen`. Erlegt am 9. 12.: nicht säumig; am 10. 12.: säumig. Ein Erlag nach dem Tag zählt am Tag noch nicht. -/
theorem wiederversteigerung205_feiertag :
    frist205 = .am (kt 2026 12 9).val.toTag ∧
    wiederversteigerung205 frist205 none .ja (kt 2026 12 8) = .nichtGeregelt ∧
    wiederversteigerung205 frist205 none .ja (kt 2026 12 9) = .nichtGeregelt ∧
    wiederversteigerung205 frist205 none .ja (kt 2026 12 10) = .besteht ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 7)) .ja (kt 2026 12 20) = .nichtGeregelt ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 7)) .nein (kt 2026 12 20) = .besteht ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 7)) .offen (kt 2026 12 20) = .offen ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 9)) .ja (kt 2026 12 20) = .nichtGeregelt ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 10)) .ja (kt 2026 12 20) = .besteht ∧
    wiederversteigerung205 frist205 (some (kt 2026 12 20)) .ja (kt 2026 12 8) = .nichtGeregelt := by
  decide +kernel

/-- **§ 205 Abs 1, Fristende am Karfreitag:** Rechtskraft des Zuschlags am 3. 2. 2026, Frist des § 201 rechnerisch bis Karfreitag, 3. 4. 2026. Ohne Erlag ist die Wiederversteigerung am 7. 4. `offen`, am 8. 4. `besteht`; am 3. 4. sagt Abs 1 nichts. -/
theorem wiederversteigerung205_karfreitag :
    wiederversteigerung205 (Lasten200.fristEnde201 kalender2026 (kt 2026 2 3)) none .ja (kt 2026 4 3) = .nichtGeregelt ∧
    wiederversteigerung205 (Lasten200.fristEnde201 kalender2026 (kt 2026 2 3)) none .ja (kt 2026 4 7) = .offen ∧
    wiederversteigerung205 (Lasten200.fristEnde201 kalender2026 (kt 2026 2 3)) none .ja (kt 2026 4 8) = .besteht := by
  decide +kernel

/-- **§ 205 Abs 1 (für alle Fristen, Erlagstage und Tage):** Ist das Meistbot bis zum Tag rechtzeitig und ordnungsgemäß erlegt, findet keine Wiederversteigerung statt (Abs 1 sagt nichts); die Rechnung liest kein Verschulden (OGH RS0105088). -/
theorem wiederversteigerung205_nicht_nach_erlag (frist : Ende) (e t : KalenderTag) (he : e.val.toTag ≤ t.val.toTag)
    (hr : frist.rechtzeitig e.val.toTag = .ja) :
    wiederversteigerung205 frist (some e) .ja t = .nichtGeregelt := by
  simp [wiederversteigerung205, saeumig205, he, hr, Wertung.und, Wertung.nicht, folgeWenn]

/-- **§ 205 Abs 1 mit § 201 Abs 1 (für alle Eingaben):** Mit der Frist des § 201 (`Lasten200.fristEnde201` ab `Lasten200.beginn201`) ist ein bis zum Tag erfolgter, ordnungsgemäßer Erlag genau dann säumig, wenn er nach `Lasten200.rechtzeitig201` nicht rechtzeitig ist. -/
theorem saeumig205_wie_201 (k : Fristkalender) (gv : Bool) (r b e t : KalenderTag) (w : Option KalenderTag)
    (hb : Lasten200.beginn201 gv r w = some b) (he : e.val.toTag ≤ t.val.toTag) :
    saeumig205 (Lasten200.fristEnde201 k b) (some e) .ja t = Wertung.nicht (Lasten200.rechtzeitig201 k gv r w e) := by
  simp only [saeumig205, he, Lasten200.rechtzeitig201, hb, ↓reduceIte]
  cases (Lasten200.fristEnde201 k b).rechtzeitig e.val.toTag <;> rfl

/-- **§ 205 Abs 2 Satz 1, Fristende auf einem Feiertag:** Anordnung zugestellt am 24. 11. 2026; die 14 Tage enden am Feiertag 8. 12. und rücken auf Mittwoch, 9. 12. Offener Betrag 10 000 Euro, Zinsen 100 Euro. Ganz erlegt am 9. 12.: die Wiederversteigerung unterbleibt; am 10. 12.: Satz 1 sagt nichts. Ein Cent zu wenig: nichts. Erlegt schon vor der Zustellung: unterbleibt. Zustellung am 1. 12.: Ende am Dienstag, 15. 12. -/
theorem unterbleiben205_feiertag :
    rekursfristEnde205 kalender2026 (kt 2026 11 24) = (kt 2026 12 9).val.toTag ∧
    rekursfristEnde205 kalender2026 (kt 2026 12 1) = (kt 2026 12 15).val.toTag ∧
    unterbleiben205 kalender2026 (kt 2026 11 24) (kt 2026 12 9) 1000000 10000 1010000 = .besteht ∧
    unterbleiben205 kalender2026 (kt 2026 11 24) (kt 2026 12 10) 1000000 10000 1010000 = .nichtGeregelt ∧
    unterbleiben205 kalender2026 (kt 2026 11 24) (kt 2026 12 9) 1000000 10000 1009999 = .nichtGeregelt ∧
    unterbleiben205 kalender2026 (kt 2026 11 24) (kt 2026 11 20) 1000000 10000 1010000 = .besteht := by
  decide +kernel

/-- **§ 205 Abs 2 Satz 2 mit §§ 191 Z 4, 192 und 208 Abs 1 (für alle Tage):** Ab der Rechtskraft der Anordnung verliert der Zuschlag seine Wirksamkeit: Die einstweilige Verwaltung dauert bis zur Übergabe an den neuen Ersteher fort (`Verwaltung188.fortdauer192`), die gerichtlich erlegten Erträgnisse fallen in die Verteilungsmasse, wenn das Meistbot noch nicht ganz erlegt war (`Verwaltung188.verwendung191`), und der Ersteher hat die Früchte zurückzuerstatten, ohne Abzug, weil die Wiederversteigerung wegen seiner Saumsal stattfindet (`betrag208`). Vor der Rechtskraft kein Wegfall nach Satz 2. -/
theorem wegfall205_folgen (r t : KalenderTag) (a : Abrechnung208) (hr : r.val.toTag ≤ t.val.toTag) :
    wegfall205 (some r) t = some .wiederversteigerung ∧
    Verwaltung188.fortdauer192 (wegfall205 (some r) t) false = .besteht ∧
    Verwaltung188.verwendung191 none ((wegfall205 (some r) t).map (·, r)) .verteilungsmasse = .besteht ∧
    rueckerstattung208 (wegfall205 (some r) t) = .besteht ∧
    betrag208 .wiederversteigerung true a = a.fruechte := by
  simp [wegfall205, hr, Verwaltung188.fortdauer192, Verwaltung188.verwendung191, rueckerstattung208, betrag208]

/-- **§ 205 Abs 2 Satz 2 (für alle Tage):** Vor der Rechtskraft der Anordnung (oder ohne sie) kein Wegfall: § 208 Abs 1 Satz 1 sagt nichts. -/
theorem wegfall205_vor_rechtskraft (r t : KalenderTag) (h : t.val.toTag < r.val.toTag) :
    wegfall205 (some r) t = none ∧ wegfall205 none t = none ∧ rueckerstattung208 (wegfall205 (some r) t) = .nichtGeregelt := by
  have : ¬ r.val.toTag ≤ t.val.toTag := Nat.not_le.mpr h
  simp [wegfall205, this, rueckerstattung208]

/-- **§ 205 Abs 3 Satz 2, Grenze (Lesart Bedingung):** Geringstes Gebot 100 000 Euro. Sparurkunde über 100 000 Euro vor dem Beginn des Bietens: darf mitbieten; ein Cent weniger oder erst nach dem Beginn: ausgeschlossen. Bargeld: nach § 179 Abs 1 entsprechend ungeeignet (ohne gebotene Abweichung `ausgeschlossen`, mit Abweichung zugelassen, offen `offen`). Geringstes Gebot null: `none`. Gegen OGH RS0003140 (zur früheren Fassung) ist er nicht schon als säumiger Ersteher ausgeschlossen. -/
theorem bieten205_grenze :
    bieten205 .bedingung 10000000 true .nein (.sparurkunde .einfach 10000000) = some .besteht ∧
    bieten205 .bedingung 10000000 true .nein (.sparurkunde .einfach 9999999) = some .ausgeschlossen ∧
    bieten205 .bedingung 10000000 false .nein (.sparurkunde .einfach 10000000) = some .ausgeschlossen ∧
    bieten205 .bedingung 10000000 true .nein (.andere 10000000) = some .ausgeschlossen ∧
    bieten205 .bedingung 10000000 true .ja (.andere 10000000) = some .besteht ∧
    bieten205 .bedingung 10000000 true .offen (.andere 10000000) = some .offen ∧
    bieten205 .bedingung 0 true .nein (.sparurkunde .einfach 10000000) = none := by
  decide

/-- **§ 205 Abs 3 Satz 2 (beide Lesarten, für alle Eingaben):** Als Pflicht gelesen darf der säumige Ersteher immer mitbieten; als Bedingung gelesen ebenso, wenn er vor dem Beginn des Bietens eine Sparurkunde über mindestens das geringste Gebot erlegt. Die Lesarten weichen also nur ab, wenn der Erlag fehlt, zu spät kommt, zu gering ist oder die Art der Sicherheit nicht passt. -/
theorem bieten205_lesarten (g b : Nat) (v : Bool) (w : Wertung) (a : Termin177.Sparurkunde179) (s : Sicherheit179) (hg : g ≠ 0) :
    bieten205 .pflicht g v w s = some .besteht ∧
    (g ≤ b → bieten205 .bedingung g true .nein (.sparurkunde a b) = bieten205 .pflicht g v w s) ∧
    bieten205 .pflicht 10000000 false .nein (.andere 0) = some .besteht ∧
    bieten205 .bedingung 10000000 false .nein (.andere 0) = some .ausgeschlossen := by
  have hp : bieten205 .pflicht g v w s = some .besteht := by simp [bieten205, hg]
  refine ⟨hp, fun hb => ?_, by decide, by decide⟩
  have : ¬ b < g := Nat.not_lt.mpr hb
  rw [hp]
  simp [bieten205, hg, this, Verwaltung188.entsprechend188, Termin177.geeignet179]

/-- **§ 205 Abs 3 Satz 2 mit § 179 Abs 1 und § 85 Abs 2 (für alle Beträge):** Ist das geringste Gebot der halbe Schätzwert oder mehr (`Versteigerung84a.geringstesHoechstens85`) und der Schätzwert mindestens 2 000 Euro, deckt die Sicherheitsleistung, mit der der säumige Ersteher mitbieten darf, stets auch das Vadium eines anderen Bieters (`Termin177.reicht179`). -/
theorem bieten205_deckt_vadium (w g b : Nat) (a : Termin177.Sparurkunde179) (hg : Versteigerung84a.geringstesHoechstens85 .sonstige w g = true)
    (hw : 200000 ≤ w) (hb : bieten205 .bedingung g true .nein (.sparurkunde a b) = some .besteht) : Termin177.reicht179 w b = true := by
  simp [Versteigerung84a.geringstesHoechstens85] at hg
  have hgb : g ≤ b := by
    unfold bieten205 at hb
    by_cases h0 : g = 0
    · simp [h0] at hb
    · by_cases hl : b < g
      · simp [h0, hl] at hb
      · omega
  simp [Termin177.reicht179]
  omega

/-- **§ 205 Abs 4 und § 171 (Beispiele):** Erste Versteigerung anberaumt am 1. 9. 2026. Ein am 2. 9. begründetes Pfandrecht und ein danach eingetragenes Wiederkaufsrecht: zu verständigen (beim Anteil über § 238 `offen`); am 1. 9. selbst `offen`. Früher begründete dingliche Rechte und Vorkaufsrechte nach § 171 entsprechend: ohne gebotene Abweichung zu verständigen; das früher eingetragene Wiederkaufsrecht nennen weder Abs 4 noch § 171. -/
theorem kenntnis205_beispiele :
    kenntnis205 .liegenschaft .dinglich (kt 2026 9 1) (kt 2026 9 2) .nein = .besteht ∧
    kenntnis205 .liegenschaft .wiederkauf (kt 2026 9 1) (kt 2026 9 2) .nein = .besteht ∧
    kenntnis205 (.anteil false) .dinglich (kt 2026 9 1) (kt 2026 9 2) .nein = .offen ∧
    kenntnis205 .liegenschaft .dinglich (kt 2026 9 1) (kt 2026 9 1) .nein = .offen ∧
    kenntnis205 .liegenschaft .dinglich (kt 2026 9 1) (kt 2026 8 31) .nein = .besteht ∧
    kenntnis205 .liegenschaft .vorkauf (kt 2026 9 1) (kt 2026 8 31) .nein = .besteht ∧
    kenntnis205 .liegenschaft .vorkauf (kt 2026 9 1) (kt 2026 8 31) .ja = .nichtGeregelt ∧
    kenntnis205 .liegenschaft .wiederkauf (kt 2026 9 1) (kt 2026 8 31) .nein = .nichtGeregelt := by
  decide +kernel

/-- **§ 206 Abs 1 und Abs 2 Satz 1:** Für Ausfall, Kosten und entgangene Zinsen haftet der säumige Ersteher, und sie sind von Amts wegen festzustellen; für sonstige Schäden haftet er, wenn die Saumsal sie verursacht hat (offen `offen`). Ihre Feststellung im Beschluss regelt der Wortlaut nicht; nach OGH RS0003182 gehören sie auf den Rechtsweg (beide zusammen `offen`). -/
theorem haftung206_beispiele :
    haftung206 .ausfall = .besteht ∧ haftung206 .zinsen201 = .besteht ∧
    haftung206 (.sonstigerSchaden .ja) = .besteht ∧ haftung206 (.sonstigerSchaden .offen) = .offen ∧
    haftung206 (.sonstigerSchaden .nein) = .nichtGeregelt ∧
    feststellung206 .kosten = .besteht ∧
    feststellungNach206 .wortlaut (.sonstigerSchaden .ja) = .nichtGeregelt ∧
    feststellungNach206 .rechtsprechung (.sonstigerSchaden .ja) = .ausgeschlossen ∧
    feststellung206 (.sonstigerSchaden .ja) = .offen := by
  decide

/-- **§ 206 Abs 1, 3 und 4, Grenze:** Erstes Meistbot 200 000 Euro. Neues Meistbot 150 000 Euro: Ausfall 50 000 Euro; 200 000 Euro: kein Ausfall; 200 000,01 Euro: kein Ausfall und kein Anspruch auf den Cent (Abs 3). Erfolglos bei geringstem Gebot 100 000 Euro: Ausfall 100 000 Euro (Abs 4); geringstes Gebot 200 000 Euro: null; 200 000,01 Euro: unmöglich (`none`); ein Cent: Ausfall 199 999,99 Euro; null: unmöglich. -/
theorem ausfall206_grenze :
    ausfall206 20000000 (.meistbot 15000000) = some 5000000 ∧
    ausfall206 20000000 (.meistbot 20000000) = some 0 ∧
    ausfall206 20000000 (.meistbot 20000001) = some 0 ∧
    mehrbetrag206 20000000 20000001 = .ausgeschlossen ∧
    mehrbetrag206 20000000 20000000 = .nichtGeregelt ∧
    ausfall206 20000000 (.erfolglos 10000000) = some 10000000 ∧
    ausfall206 20000000 (.erfolglos 20000000) = some 0 ∧
    ausfall206 20000000 (.erfolglos 20000001) = none ∧
    ausfall206 20000000 (.erfolglos 1) = some 19999999 ∧
    ausfall206 20000000 (.erfolglos 0) = none ∧
    ausfall206 20000000 (.meistbot 0) = none := by
  decide

/-- **§ 206 Abs 1 und 3 (für alle Beträge):** Ausfall und Mehrbetrag schließen einander aus: Gibt es einen Ausfall über null, sagt Abs 3 nichts; gibt es einen Mehrbetrag, ist der Ausfall null. -/
theorem ausfall206_nie_mit_mehrbetrag (erstes neues x : Nat) (h : ausfall206 erstes (.meistbot neues) = some x) :
    (0 < x → mehrbetrag206 erstes neues = .nichtGeregelt) ∧ (mehrbetrag206 erstes neues = .ausgeschlossen → x = 0) := by
  unfold ausfall206 at h
  by_cases h0 : (neues = 0 || erstes = 0) = true
  · simp [h0] at h
  · simp only [h0] at h
    simp at h
    subst h
    unfold mehrbetrag206
    constructor
    · intro hx; have : ¬ erstes < neues := by omega
      simp [this]
    · intro hm; by_cases hl : erstes < neues
      · omega
      · simp [hl] at hm

/-- **Mehrere säumige Ersteher (OGH RS0126409, RS0003193, zum früheren § 155):** Erstes Meistbot 100 000 Euro, das des zweiten (ebenfalls säumigen) Erstehers 120 000 Euro, letztlich erzielt 80 000 Euro. Gerechnet mit `ausfall206` gegen den letztlich erzielten Betrag (Folgerung aus RS0126409): der erste haftet für 20 000 Euro, der zweite für 40 000 Euro; solidarisch für den gemeinsam verursachten Ausfall von 20 000 Euro. Gegen das Meistbot der zweiten Versteigerung gerechnet hätte der erste keinen Ausfall. -/
theorem ausfall206_kette :
    ausfall206 10000000 (.meistbot 8000000) = some 2000000 ∧
    ausfall206 12000000 (.meistbot 8000000) = some 4000000 ∧
    min 2000000 4000000 = 2000000 ∧
    ausfall206 10000000 (.meistbot 12000000) = some 0 := by
  decide

/-- **§ 206 Abs 2 Satz 2 (Beispiele):** Festgestellter Ausfall 50 000 Euro, 73 Tage: 400 Euro (beide Rundungen); 10 Euro einen Tag: 0 oder 1 Cent. -/
theorem zinsen206_beispiele :
    zinsen206 .ab 5000000 73 = 40000 ∧ zinsen206 .auf 5000000 73 = 40000 ∧
    zinsen206 .ab 1000 1 = 0 ∧ zinsen206 .auf 1000 1 = 1 := by decide

/-- **§ 206 Abs 1 und Abs 2 Satz 3 (für alle Beträge):** Aus Vadium und Erlag wird nie mehr berichtigt als der Betrag oder als Vadium und Erlag zusammen; Berichtigtes und Rest ergeben den Betrag; ein Rest bleibt genau dann, wenn Vadium und Erlag nicht reichen. -/
theorem deckung206_summe (b v e : Nat) :
    (deckung206 b v e).1 ≤ b ∧ (deckung206 b v e).1 ≤ v + e ∧ (deckung206 b v e).1 + (deckung206 b v e).2 = b ∧
    ((deckung206 b v e).2 = 0 ↔ b ≤ v + e) := by
  simp only [deckung206]
  omega

/-- **§ 206 Abs 2 Satz 3 und 4, Grenze:** Festgestellt 30 000 Euro, Vadium 20 000 Euro, erlegt 10 000 Euro: kein Rest, keine Exekution nach Satz 3; bei 30 000,01 Euro ein Cent Rest: nach Rechtskraft können der betreibende Gläubiger und jede auf das Meistbot gewiesene Person die Exekution beantragen, vor der Rechtskraft sagt Satz 3 nichts. -/
theorem exekution206_grenze :
    deckung206 3000000 2000000 1000000 = (3000000, 0) ∧
    exekution206 true (deckung206 3000000 2000000 1000000).2 .betreibenderGlaeubiger = .nichtGeregelt ∧
    deckung206 3000001 2000000 1000000 = (3000000, 1) ∧
    exekution206 true (deckung206 3000001 2000000 1000000).2 .gewiesen = .besteht ∧
    exekution206 true (deckung206 3000001 2000000 1000000).2 .betreibenderGlaeubiger = .besteht ∧
    exekution206 true (deckung206 3000001 2000000 1000000).2 .sonstiger = .nichtGeregelt ∧
    exekution206 false (deckung206 3000001 2000000 1000000).2 .gewiesen = .nichtGeregelt := by
  decide

/-- **§ 206 Abs 2 Satz 3 (für alle Beträge und Personen):** Reichen Vadium und Erlag, gibt es keine Exekution nach Satz 3. -/
theorem exekution206_ohne_rest (b v e : Nat) (r : Bool) (p : Antragsteller202) (h : b ≤ v + e) :
    exekution206 r (deckung206 b v e).2 p = .nichtGeregelt := by
  have : (deckung206 b v e).2 = 0 := ((deckung206_summe b v e).2.2.2).mpr h
  simp [exekution206, this]

/-- **§ 207 Abs 1, Grenze:** Zuschlag am 14. 12. 2026. Am 13. 12. sagt Abs 1 nichts, am 14. 12. tragen Gefahr, Lasten, Abgaben und Verzinsung den Ersteher, und die Früchte gebühren ihm; eine erlöschende Last nicht. Ohne Zuschlag nichts. -/
theorem uebergang207_grenze :
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 13) .gefahr = .nichtGeregelt ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) .gefahr = .besteht ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) (.last false) = .besteht ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) (.last true) = .nichtGeregelt ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) .abgaben = .besteht ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) .verzinsung = .besteht ∧
    uebergang207 .erteilt (kt 2026 12 14) (kt 2026 12 14) .fruechte = .besteht ∧
    uebergang207 .nichtErteilt (kt 2026 12 14) (kt 2026 12 20) .gefahr = .nichtGeregelt := by
  decide +kernel

/-- **§ 207 Abs 1 Satz 2 (für alle Tage und Wirkungen):** Der unter Vorbehalt der Grundverkehrsgesetze erteilte Zuschlag wirkt wie der erteilte. -/
theorem uebergang207_vorbehalten_wie_erteilt (z t : KalenderTag) (w : Wirkung207) :
    uebergang207 .vorbehalten z t w = uebergang207 .erteilt z t w := by
  simp [uebergang207]

/-- **§ 207 Abs 1 Satz 3 mit § 191 Z 4:** Zuschlag am 14. 12. 2026. Ohne einstweilige Verwaltung gebühren dem Ersteher die Früchte ab diesem Tag; mit Verwaltung erst nach dem Erlag des ganzen Meistbots (vorher `ausgeschlossen`); verliert der Zuschlag vorher seine Wirksamkeit (`wegfall205`), nie. -/
theorem fruechte207_mit_191 :
    fruechte207 .erteilt (kt 2026 12 14) (kt 2026 12 20) none = .besteht ∧
    fruechte207 .erteilt (kt 2026 12 14) (kt 2026 12 20) (some (none, none)) = .ausgeschlossen ∧
    fruechte207 .erteilt (kt 2026 12 14) (kt 2026 12 20) (some (some (kt 2027 1 15), none)) = .besteht ∧
    fruechte207 .erteilt (kt 2026 12 14) (kt 2026 12 20)
      (some (none, (wegfall205 (some (kt 2027 2 1)) (kt 2027 2 1)).map (·, kt 2027 2 1))) = .ausgeschlossen ∧
    fruechte207 .erteilt (kt 2026 12 14) (kt 2026 12 13) (some (none, none)) = .nichtGeregelt := by
  decide +kernel

/-- **Spannung (OGH RS0008292):** Übergabe und Eintragung sind vor der Erfüllung der Versteigerungsbedingungen ausgeschlossen; nach der Erfüllung sagt Satz 1 nichts. Die Eintragung ohne Rechtskraft des Zuschlags: nach dem Wortlaut nichts, nach der Rechtsprechung ausgeschlossen (beide zusammen `offen`); die Übergabe nicht. -/
theorem vollzug207_wortlaut_und_rechtsprechung :
    vollzug207 .uebergabe false true = .ausgeschlossen ∧
    vollzug207 .eintragung false true = .ausgeschlossen ∧
    vollzug207 .eintragung true true = .nichtGeregelt ∧
    vollzugNach207 .wortlaut .eintragung true false = .nichtGeregelt ∧
    vollzugNach207 .rechtsprechung .eintragung true false = .ausgeschlossen ∧
    vollzug207 .eintragung true false = .offen ∧
    vollzug207 .uebergabe true false = .nichtGeregelt := by
  decide

/-- **§ 207 Abs 2 Satz 3, Grenze:** Räumungskosten von einem Cent: festzusetzen und aufzutragen; ohne Kosten nichts. -/
theorem raeumung207_grenze : raeumung207 1 = .besteht ∧ raeumung207 0 = .nichtGeregelt := by decide

/-- **§ 208 Abs 1 Satz 2 (für alle Wegfälle und Beträge):** Zurückzuerstatten ist nie mehr als die bezogenen Früchte und Einkünfte; bei der Wiederversteigerung wegen Saumsal genau sie. -/
theorem betrag208_hoechstens (w : Wegfall192) (s : Bool) (a : Abrechnung208) :
    betrag208 w s a ≤ a.fruechte ∧ betrag208 .wiederversteigerung true a = a.fruechte := by
  constructor
  · unfold betrag208; split <;> omega
  · simp [betrag208]

/-- **§ 208 Abs 1 Satz 2 (Beispiele):** Früchte 5 000 Euro, Abgaben 1 000, Kosten 500, Zinsen 200 Euro. Nach Überbot oder Aufhebung: 3 300 Euro zurückzuerstatten; nach Wiederversteigerung wegen Saumsal: 5 000 Euro; nach Wiederversteigerung aus anderem Grund (§ 208 Abs 4): 3 300 Euro. Abzüge über den Früchten: nichts zurückzuerstatten. -/
theorem betrag208_beispiele :
    betrag208 .ueberbot false ⟨500000, 100000, 50000, 20000⟩ = 330000 ∧
    betrag208 .aufhebung true ⟨500000, 100000, 50000, 20000⟩ = 330000 ∧
    betrag208 .wiederversteigerung true ⟨500000, 100000, 50000, 20000⟩ = 500000 ∧
    betrag208 .wiederversteigerung false ⟨500000, 100000, 50000, 20000⟩ = 330000 ∧
    betrag208 .ueberbot false ⟨500000, 400000, 100000, 1⟩ = 0 := by
  decide

/-- **§ 208 Abs 1 Satz 1 und § 187a Abs 5 (für alle Fälle):** Die Rückerstattung nach § 208 setzt die rechtskräftige Aufhebung voraus; § 187a Abs 5 schließt die Rückabwicklung nur vor der Rechtskraft aus. Besteht die Rückerstattungspflicht wegen Aufhebung, ist die Rückabwicklung nach § 187a Abs 5 nicht ausgeschlossen. -/
theorem rueckerstattung208_und_187a (rechtskraeftig : Bool)
    (h : rueckerstattung208 (if rechtskraeftig then some .aufhebung else none) = .besteht) :
    Zuschlag182.rueckabwicklung187a rechtskraeftig = .nichtGeregelt := by
  cases rechtskraeftig
  · simp [rueckerstattung208] at h
  · rfl

/-- **§ 208 Abs 2 und 3 (Beispiele):** Nach dem Überbot: Beschluss und Einvernahme, nötige Verwertung und Verwahrung des Erstatteten; ohne Wegfall sagt § 208 nichts. Die Exekution nach Abs 2 Satz 3 rechnet `exekution206` (der betreibende Gläubiger nach Rechtskraft). -/
theorem schritt208_beispiele :
    schritt208 (some .ueberbot) .beschluss = .besteht ∧ schritt208 (some .ueberbot) .einvernahme = .besteht ∧
    schritt208 (some .ueberbot) (.verwertung .offen) = .offen ∧ schritt208 (some .ueberbot) (.verwahrung true) = .besteht ∧
    schritt208 (some .ueberbot) (.verwahrung false) = .nichtGeregelt ∧
    schritt208 none .beschluss = .nichtGeregelt ∧ schritt208 none (.verwertung .ja) = .nichtGeregelt ∧
    exekution206 true (betrag208 .ueberbot false ⟨500000, 100000, 50000, 20000⟩) .betreibenderGlaeubiger = .besteht := by
  decide

end AustrianLawLean.EO.Wiederversteigerung205
