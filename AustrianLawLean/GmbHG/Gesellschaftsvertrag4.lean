import AustrianLawLean.GmbHG.Errichtung1
import AustrianLawLean.GmbHG.Gruendung

/-!
# Gesellschaftsvertrag: Mindestinhalt, Form, Firma und Sitz, Stammkapital, Bareinlagen, Gründungskosten, Nebenleistungen (§§ 4 bis 8 GmbHG)

Das Modul erfasst den Mindestinhalt des Gesellschaftsvertrags, die Unwirksamkeit gesetzwidriger Bestimmungen, die Form des Notariatsakts und die
Vollmacht (§ 4), den Rechtsformzusatz der Firma und die Bestimmung des Sitzes (§ 5), Stammkapital und Stammeinlagen in Euro mit den Mindestbeträgen,
verschiedenen Beträgen, dem Verbot mehrerer Stammeinlagen und der Festsetzung von Sachübernahmen und Begünstigungen (§ 6), den Bareinlageanteil mit
den Ausnahmen der Abs 2 bis 4 und dem Verweis auf das Aktiengesetz (§ 6a), Gründerlohn und Gründungskosten (§ 7) sowie Nebenleistungspflichten und die
Vinkulierung (§ 8). Für die Errichtungserklärung der Einpersonengründung gelten die Vorschriften sinngemäß (§ 3 Abs 2, Modul `Errichtung1`). Die
vereinfachte Fassung der §§ 6 und 6a in `GmbHG.Gruendung` bleibt unverändert; Konsistenzsätze vergleichen beide. Bausteine: `ausschlussWenn` und
`notwendigeBedingung` (`Revisionszulaessigkeit502`), `Datum.plusJahre` (`Grundlagen.Datum`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 4 (`NOR40208405`), § 5 (`NOR40070209`), § 6 (`NOR40258368`), § 6a (`NOR40098230`), § 7 (`NOR12022993`), § 8 (`NOR12022994`).

Zitate:
* **§ 4 GmbHG:**
  * § 4 Abs 1 Satz 1: „Der Gesellschaftsvertrag muß bestimmen:“
  * § 4 Abs 1 Z 1: „die Firma und den Sitz der Gesellschaft,“
  * § 4 Abs 1 Z 2: „den Gegenstand des Unternehmens,“
  * § 4 Abs 1 Z 3: „die Höhe des Stammkapitals,“
  * § 4 Abs 1 Z 4: „den Betrag der von jedem Gesellschafter auf das Stammkapital zu leistenden Einlage (Stammeinlage).“
  * § 4 Abs 2: „Bestimmungen, die den Vorschriften dieses Gesetzes widersprechen, dürfen im Gesellschaftsvertrage nicht getroffen werden und haben keine rechtliche Wirkung.“
  * § 4 Abs 3 Satz 1: „Der Gesellschaftsvertrag bedarf der Form eines Notariatsakts, wobei dieser auch elektronisch unter Nutzung einer elektronischen Kommunikationsmöglichkeit (§ 69b NO) errichtet werden kann.“
  * § 4 Abs 3 Satz 2: „Die Unterzeichnung durch Bevollmächtigte setzt eine besondere, auf dieses einzelne Geschäft ausgestellte beglaubigte Vollmacht voraus, die dem Vertrage anzuschließen ist.“
* **§ 5 GmbHG:**
  * § 5 Abs 1: „Die Firma der Gesellschaft muss, auch wenn sie nach § 22 UGB oder nach anderen gesetzlichen Vorschriften fortgeführt wird, die Bezeichnung … Gesellschaft mit beschränkter Haftung … enthalten; die Bezeichnung kann abgekürzt werden.“
  * § 5 Abs 2 Satz 1: „Als Sitz der Gesellschaft ist der Ort zu bestimmen, an dem die Gesellschaft einen Betrieb hat, an dem sich die Geschäftsleitung befindet oder an dem die Verwaltung geführt wird.“
  * § 5 Abs 2 Satz 2: „Von dieser Vorschrift darf aus wichtigem Grund abgewichen werden.“
  * § 5 Abs 3 und 4: aufgehoben durch BGBl. I Nr. 120/2005.
* **§ 6 GmbHG:**
  * § 6 Abs 1 Satz 1: „Stammkapital und Stammeinlage müssen auf einen in Euro bestimmten Nennbetrag lauten.“
  * § 6 Abs 1 Satz 2: „Das Stammkapital muß mindestens 10 000 Euro erreichen und besteht aus den Stammeinlagen der einzelnen Gesellschafter, deren jede mindestens 70 Euro betragen muß.“
  * § 6 Abs 2: „Der Betrag der Stammeinlage kann für die einzelnen Gesellschafter verschieden bestimmt werden.“
  * § 6 Abs 3: „Kein Gesellschafter darf bei Errichtung der Gesellschaft mehrere Stammeinlagen übernehmen.“
  * § 6 Abs 4: „Soll einem Gesellschafter die Vergütung für Vermögensgegenstände, die von der Gesellschaft übernommen werden, auf die Stammeinlage angerechnet oder sollen einem Gesellschafter besondere Begünstigungen eingeräumt werden, so sind die Person des Gesellschafters, der Gegenstand der Übernahme, der Geldwert, wofür die Vermögensgegenstände übernommen werden, und die besonders eingeräumten Begünstigungen im Gesellschaftsvertrage im einzelnen genau und vollständig festzusetzen.“
* **§ 6a GmbHG:**
  * § 6a Abs 1: „Mindestens die Hälfte des Stammkapitals muß durch bar zu leistende Stammeinlagen voll aufgebracht werden, sofern diese nicht gemäß Abs. 2 bis 4 niedriger sind.“
  * § 6a Abs 2 Satz 1: „Wird eine Gesellschaft zum ausschließlichen Zwecke der Fortführung eines seit mindestens fünf Jahren bestehenden Unternehmens errichtet und sollen ihr nur der letzte Inhaber (Mitinhaber) des Unternehmens, dessen Ehegatte und Kinder (Stief-, Wahl- und Schwiegerkinder) als Gesellschafter angehören, so findet die Bestimmung des Absatzes 1 nur für denjenigen Teil des Stammkapitals Anwendung, der in anderer Weise als durch die Anrechnung des Unternehmens auf die Stammeinlagen der bezeichneten Gesellschafter aufgebracht wird.“
  * § 6a Abs 2 Satz 2: „Wird die Gesellschaft zu dem angeführten Zwecke erst nach dem Tode des Inhabers (Mitinhabers) errichtet, so stehen den bezeichneten nahen Angehörigen sonstige zum Nachlaß des bisherigen Inhabers (Mitinhabers) berufene Personen gleich.“
  * § 6a Abs 3: „Die Bestimmungen des Absatzes 2 finden unter den dort angegebenen Voraussetzungen sinngemäß Anwendung, wenn eine Gesellschaft zum ausschließlichen Zwecke der Fortführung zweier oder mehrerer Unternehmen errichtet wird.“
  * § 6a Abs 4: „Soweit nach dem Gesellschaftsvertrag Stammeinlagen nicht bar zu leisten sind und den aktienrechtlichen Vorschriften über die Gründung mit Sacheinlagen entsprochen wird, ist Abs. 1 nicht anzuwenden; in diesem Fall sind die §§ 20, 24 bis 27, 29 Abs. 2 und 4, §§ 39 bis 44 sowie § 25 Abs. 4 und 5 Aktiengesetz 1965 sinngemäß anzuwenden.“
* **§ 7 GmbHG:**
  * § 7 Abs 1: „Eine Belohnung für die Gründung der Gesellschaft oder deren Vorbereitung darf einem Gesellschafter aus dem Stammkapitale nicht gewährt werden; insbesondere ist deren Anrechnung auf die Stammeinlage unzulässig.“
  * § 7 Abs 2: „Ersatz der Kosten der Errichtung der Gesellschaft kann nur innerhalb des für die Gründungskosten im Gesellschaftsvertrage festgesetzten Höchstbetrages begehrt werden.“
* **§ 8 GmbHG:**
  * § 8 Abs 1: „Wenn ein oder mehrere Gesellschafter sich neben den Stammeinlagen zu wiederkehrenden, nicht in Geld bestehenden, aber einen Vermögenswert darstellenden Leistungen verpflichten, so sind Umfang und Voraussetzung dieser Leistung sowie für den Fall des Verzuges allenfalls festgesetzte Konventionalstrafen, dann die Grundlagen für die Bemessung einer von der Gesellschaft für die Leistungen zu gewährenden Vergütung im Gesellschaftsvertrage genau zu bestimmen.“
  * § 8 Abs 2: „Daselbst ist auch festzusetzen, daß die Übertragung von Geschäftsanteilen der Zustimmung der Gesellschaft bedarf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026 (`tools/ris.py judikatur`, Justiz, mit Text): § 4 (34 Treffer), § 5 (49 Treffer), § 6 (24 Treffer), § 6a (16 Treffer),
§ 7 (1 Treffer), § 8 (1 Treffer). Bei §§ 4, 5, 6 und 6a sind nur die ersten zehn Treffer gelesen, die übrigen (24, 39, 14 und 6) sind nicht gelesen; bei
§§ 7 und 8 ist der eine Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 4, OGH **RS0108891** (`ECLI:AT:OGH0002:1997:RS0108891`, 1Ob61/97w; 6Ob335/97a; 7Ob38/98h; 6Ob241/98d; 6Ob214/99k; 6Ob116/01d; 6Ob221/01w; 4Ob216/01w; 6Ob106/03m; 6Ob231/05x; 10Ob3/06y; 9ObA18/06x; 2Ob220/06a; 10Ob32/07i; 3Ob59/07h; 4Ob229/07s; 2Ob138/08w; 6Ob48/09s; 6Ob136/09g; 5Ob130/09t; 6Ob99/11v; 3Ob177/10s; 6Ob202/10i; 6Ob221/11k; 2Ob209/10i; 6Ob233/12a; 6Ob135/12i; 6Ob164/12d; 3Ob73/14b; 6Ob198/13f; 6Ob169/16w; 6Ob251/16d; 6Ob122/16h; 6Ob180/17i; 6Ob104/17p; 5Ob28/17d; 6Ob57/19d; 6Ob145/19w; 6Ob96/20s; 6Ob24/21d; 6Ob155/20t; 18OCg1/21b; 6Ob62/21t; 6Ob125/21g; 6Ob202/21f; 6Ob11/23w; 6Ob102/23b; 6Ob56/24i; 8ObA6/25b; 2025-04-25): »Korporative Regelungen des Gesellschaftsvertrags sind jedenfalls solche, die nicht nur für derzeitige, sondern auch für künftige Gesellschafter und Dritte von Bedeutung sind, also der Komplex der Gesellschaftsorganisation als Verbandsverfassung. Derartige als Satzung im materiellen Sinn zu qualifizierende korporative Regelungen sind nach deren Wortlaut und Zweck in ihrem systematischen Zusammenhang objektiv (normativ) auszulegen. Wird ein Kernbereich der gewillkürten korporativen Gesamtverfassung der Gesellschaft, der einen sachlich abgrenzbaren Bereich des Gesellschaftsvertrages vollständig regelt, durch eine spätere lex generalis umfassend und daher auch abschließend neu geordnet, ist eine dieser Änderung inhaltlich widersprechende lex specialis im Zweifel nicht mehr weiter anwendbar (hier bezogen auf die Mehrheitserfordernisse für Beschlüsse der Generalversammlung).« Einordnung: Korporative Regelungen des Gesellschaftsvertrags sind objektiv auszulegen; eine spätere umfassende Neuregelung verdrängt eine widersprechende ältere Sonderregel im Zweifel (Entscheidungen von 1997 bis 2025); Auslegung des Vertrags, nicht modelliert (ob der Vertrag einen Bestandteil bestimmt, ist in `mindestinhaltErfuellt4` Wertung).
* § 4, OGH **RS0019385** (`ECLI:AT:OGH0002:1978:RS0019385`, 3Ob542/77; 6Ob119/09g; 4Ob92/22s; 6Ob162/23a; 2024-09-20): »Wenn auch § 1008 ABGB verhindern will, dass sich der Machtgeber dem Machthaber im Vertrauen auf dessen Redlichkeit völlig ausliefert, folgt daraus nicht, dass das, was nach den Umständen des Falles selbstverständlich ist, jedes Mal ausdrücklich gesagt werden muss.« Einordnung: Zu § 1008 ABGB: Was nach den Umständen selbstverständlich ist, muss in der Vollmacht nicht jedes Mal ausdrücklich gesagt werden (Entscheidungen von 1978 bis 2024); betrifft die Spezialvollmacht allgemein, nicht § 4 Abs 3 ausdrücklich; Anwendung auf die besondere Vollmacht des § 4 Abs 3 Satz 2 nur als **Analogie**, dort Wertung in `vollmacht4`.
* § 4, OGH **RS0019351** (`ECLI:AT:OGH0002:1979:RS0019351`, 7Ob655/79; 6Ob119/09g; 4Ob92/22s; 6Ob162/23a; 2024-09-20): »Der Geschäftsherr soll dadurch, dass er in der Vollmacht die Geschäftsgattung oder das einzelne Geschäft angeben muss, darauf besonders hingewiesen werden, dass derart wichtige, ungewöhnliche oder gefährliche Geschäfte mit inbegriffen sind.« Einordnung: Zu § 1008 ABGB: Die Angabe der Geschäftsgattung oder des einzelnen Geschäfts in der Vollmacht soll den Geschäftsherrn warnen (Entscheidungen von 1979 bis 2024); Zweck der Spezialvollmacht, als **Analogie** zu § 4 Abs 3 Satz 2 genannt; keine eigene Rechenregel.
* § 4, OGH **RS0059777** (`ECLI:AT:OGH0002:1958:RS0059777`, 3Ob402/58; 6Ob192/21k; 2022-04-06): »Bei vollständiger Einzahlung der Stammeinlagen durch den Gesellschafter muß in der Neufassung des Gesellschaftsvertrages lediglich die Höhe des Stammkapitals aufgenommen werden, nicht aber die Namen der Gesellschafter und der von ihnen geleisteten Stammeinlagen.« Einordnung: Bei vollständiger Einzahlung der Stammeinlagen muss in der Neufassung des Gesellschaftsvertrags nur die Höhe des Stammkapitals aufgenommen werden, nicht Namen und Stammeinlagen (Entscheidungen von 1958 und 2022). Schränkt § 4 Abs 1 Z 4 ein: Lesart `LesartNeufassung4.rechtssatzRS0059777` in `mindestinhaltErfuellt4` (siehe Spannungen).
* § 4, OGH **RS0059756** (`ECLI:AT:OGH0002:1952:RS0059756`, 1Ob795/52; 4Ob115/78; 5Ob615/79; 8Ob624/84 (8Ob625/84); 1Ob518/86; 8Ob565/87; 1Ob510/95; 9Ob42/98m; 7Ob208/00i; 7Ob182/01t; 8Ob259/02z; 7Ob287/03m; 7Ob110/04h; 6Ob121/05w; 7Ob203/06p; 6Ob214/16p; 6Ob180/17i; 6Ob59/20z; 6Ob63/20p; 6Ob198/20s; 6Ob240/20t; 6Ob62/21t; 6Ob122/21s; 2022-02-02): »Der Abschluss eines Vorvertrages, der den künftigen Abschluss eines GmbH - Gesellschaftsvertrages zum Gegenstand hat, oder die Vereinbarung über die künftige Abtretung von Gesellschaftsanteilen einer GmbH bedarf der Notariatsform.« Einordnung: Ein Vorvertrag über den künftigen Abschluss eines Gesellschaftsvertrags oder die Vereinbarung über die künftige Abtretung von Geschäftsanteilen bedarf der Notariatsform (Entscheidungen von 1952 bis 2022). Erweitert § 4 Abs 3 Satz 1 auf den Vorvertrag: Lesart `LesartVorvertrag4.rechtssatzRS0059756` in `formErfordernis4` (siehe Spannungen); die Abtretung (§ 76) ist nicht modelliert.
* § 4, OGH **RS0059745** (`ECLI:AT:OGH0002:1974:RS0059745`, 4Ob596/73; 6Ob657/95; 4Ob216/01w; 1Ob135/06v; 6Ob80/11z; 6Ob62/21t; 2021-04-15): »Da eine Kündigung nicht die Auflösung der Gesellschaft bewirken muß, kann zB ein Aufgriffsrecht der verbleibenden Gesellschafter vorgesehen sein; unzulässig hingegen ist der Ausschluß eines Gesellschafters, da § 66 GmbHG den einzigen Fall des zwangsweisen Ausschlusses des Gesellschafters unter gleichzeitigem Verlust aller Rechte aus dem Geschäftsanteil (für den Fall der Säumigkeit bei der Einzahlung der Stammeinlage) festlegt, in allen anderen Fällen aber eine solche einer Enteignung des Gesellschafters gleichkommende Zwangsmaßnahme unzulässig ist (Gellis, Kommentar zum GmbHG 223, 248, EvBl 1958/322)« Einordnung: Ein Aufgriffsrecht kann vorgesehen werden, der Ausschluss eines Gesellschafters ist neben § 66 unzulässig (Entscheidungen von 1974 bis 2021). Beispiel einer Bestimmung, die dem GmbHG widerspricht; die Wertung des Widerspruchs ist Eingabe von `bestimmungWiderDasGesetz4`.
* § 4, OGH **RS0008816** (`ECLI:AT:OGH0002:1974:RS0008816`, 7Ob109/74; 3Ob551/80; 5Ob507/81; 5Ob664/83; 6Ob647/85; 1Ob586/94 (1Ob595/95); 4Ob334/98s; 6Ob178/99s; 2Ob196/01i; 3Ob152/02b; 2Ob51/05x; 7Ob54/05z; 10Ob3/06y; 7Ob274/07f; 10Ob36/07b; 2Ob138/08w; 6Ob280/08g; 6Ob194/09m; 1Ob125/09b; 5Ob130/09t; 6Ob180/17i; 5Ob28/17d; 5Ob94/18m; 8Ob77/20m; 2020-09-28): »Unklare oder eine mehrfache Deutung zulassende Satzungsbestimmungen sind nach ihrem billigen und vernünftigen Sinn so auszulegen, dass bei ihrer Anwendung im konkreten Fall brauchbare Ergebnisse erzielt werden.« Einordnung: Unklare Satzungsbestimmungen sind nach ihrem billigen und vernünftigen Sinn auszulegen (Entscheidungen von 1974 bis 2020); Auslegung, nicht modelliert.
* § 4, OGH **RS0046570** (`ECLI:AT:OGH0002:1979:RS0046570`, 6Ob771/79; 4Ob52/81; 6Ob586/91; 8Ob240/99y; 13Os46/00; 1Ob146/18d; 2018-11-21): »Der gesellschaftsvertraglich bestimmte - und in diesem Sinn registrierte - Sitz einer GmbH ist auch, soweit nach der JN der Sitz einer GmbH Zuständigkeitsmerkmal ist, ausschließlich bestimmend; unerheblich ist dabei, daß die tatsächliche Verwaltung an einem anderen Ort geführt wird.« Einordnung: Der gesellschaftsvertraglich bestimmte und registrierte Sitz ist für die Zuständigkeit nach der JN allein maßgebend, auch wenn die Verwaltung anderswo geführt wird (Entscheidungen von 1979 bis 2018); Zuständigkeit, nicht modelliert; zur Bestimmung des Sitzes siehe `sitzbestimmungGenuegt5`.
* § 4, OGH **RS0059754** (`ECLI:AT:OGH0002:1979:RS0059754`, 5Ob560/79; 7Ob598/82; 4Ob532/89; 7Ob110/04h; 6Ob180/17i; 2017-10-25): »Die Heilung des Formmangels bei Übertragung von Geschäftsanteilen beseitigt die wegen dieses Mangels bestandene Ungültigkeit des gesamten Übernahmevertrages in der Fassung im Zeitpunkt der Errichtung des Notariatsaktes.« Einordnung: Die Heilung des Formmangels bei der Übertragung von Geschäftsanteilen beseitigt die Ungültigkeit des ganzen Übernahmevertrags (Entscheidungen von 1979 bis 2017); Übertragung von Geschäftsanteilen (§ 76), nicht modelliert.
* § 4, OGH **RS0059750** (`ECLI:AT:OGH0002:1993:RS0059750`, 6Ob1013/92; 6Ob63/10y; 2010-12-17): »Obwohl Geschäftsanteile übertragbar und vererblich sind (§ 76 Abs 1 GmbHG), können Aufgriffsrechte, etwa für den Todesfall, im Gesellschaftsvertrag vorgesehen werden.« Einordnung: Aufgriffsrechte, etwa für den Todesfall, können im Gesellschaftsvertrag vorgesehen werden (Entscheidungen von 1993 und 2010); Inhalt des Vertrags über den Mindestinhalt hinaus, nicht modelliert.
* § 5, OGH **RS0059354** (`ECLI:AT:OGH0002:1977:RS0059354`, 6Ob575/77; 5Ob526/79; 2Ob596/79; 5Ob521/84; 3Ob549/86; 7Ob539/90; 1Ob617/91; 6Ob1039/95; 3Ob217/11z; 9ObA53/15g; 11Os56/22b; 2022-11-15): »Die Parteien des Geschäftsführungsvertrages sind die Gesellschaft und der Geschäftsführer, nicht der Gesellschafter und der Geschäftsführer.« Einordnung: Die Parteien des Geschäftsführungsvertrags sind die Gesellschaft und der Geschäftsführer (Entscheidungen von 1977 bis 2022); keine Aussage zu § 5, nicht einschlägig.
* § 5, OGH **RS0059807** (`ECLI:AT:OGH0002:1979:RS0059807`, 6Ob1/79; 6Ob2/85; 6Ob15/85; 6Ob3/86; 6Ob25/95; 6Ob2040/96k; 6Ob214/98h; 6Ob232/99g; 6Ob47/00f; 6Ob271/00x; 6Ob29/04i; 6Ob46/09x; 6Ob128/21y; 2021-11-15): »§ 18 Abs 2 HGB ist auch auf die Firma einer GmbH anzuwenden, und zwar nicht nur in bezug auf Zusätze sondern auch auf den Firmenkern. Es ist auch jene Firma einer GmbH auf ihre Täuschungsfähigkeit zu prüfen, welche durch Aufnahme des Namens eines Gesellschafters gebildet wird.« Einordnung: § 18 Abs 2 HGB (Täuschungsverbot) gilt auch für die Firma einer GmbH, für Zusätze und den Firmenkern (Entscheidungen von 1979 bis 2021); ergänzt § 5 um das allgemeine Firmenrecht; nicht modelliert (`rechtsformzusatz5` prüft nur den Rechtsformzusatz).
* § 5, OGH **RS0014561** (`ECLI:AT:OGH0002:1978:RS0014561`, 1Ob650/78; 4Ob528/79; 5Ob634/80; 1Ob664/80; 4Ob555/87; 8Ob1/94 (8Ob2/94); 1Ob538/95; 10Ob2119/96g; 8Ob232/97v; 6Ob244/15y; 5Ob147/18f; 1Ob190/20b; 2020-11-27): »Die Vorschrift des § 18 Abs 2 GmbHG über die Zeichnung des Geschäftsführers einer GmbH ist zwar nur eine Ordnungsvorschrift; werden aber nicht dem § 5 Abs 2 GmbHG entsprechende Abkürzungen der Firmenbezeichnung verwendet, muß der persönlich belangte Geschäftsführer beweisen, daß es dem Kläger nach den Umständen bekannt oder zumindest erkennbar war, daß er nur für die GmbH handeln wollte.« Einordnung: Rechtssatz zu früherer Gliederung (geltender Text anders): Er nennt Abkürzungen, die nicht ‚§ 5 Abs 2 GmbHG‘ entsprechen; die Bezeichnung und ihre Abkürzung stehen heute in § 5 Abs 1. Aussage: Dann muss der persönlich belangte Geschäftsführer beweisen, dass der Kläger wusste oder erkennen konnte, dass er für die GmbH handelte (Entscheidungen von 1978 bis 2020); Beweislast, nicht modelliert.
* § 5, OGH **RS0039550** (`ECLI:AT:OGH0002:1973:RS0039550`, 7Ob109/73; 5Ob595/77; 4Ob581/78; 7Ob556/82; 3Ob636/82; 9ObA358/93; 4Ob2340/96p; 4Ob125/06w; 1Ob102/20m; 2020-09-23): »Die bloße Änderung des Firmenwortlautes einer Handelsgesellschaft (hier GmbH) stellt einen typischen Fall zulässiger Berichtigung der Parteibezeichnung dar.« Einordnung: Die Änderung des Firmenwortlauts ist ein Fall zulässiger Berichtigung der Parteibezeichnung (Entscheidungen von 1973 bis 2020); Prozessrecht, nicht modelliert.
* § 5, OGH **RS0019427** (`ECLI:AT:OGH0002:1981:RS0019427`, 5Ob673/81; 5Ob600/82; 6Ob674/83; 6Ob779/83; 4Ob555/87; 8Ob570/89; 4Ob1526/96; 2Ob2354/96g; 10Ob2119/96g; 6Ob195/05b; 6Ob69/04x; 7Ob24/06i; 8Ob22/11k; 1Ob257/11t; 5Ob14/13i; 2Ob236/14s; 7Ob106/17i; 7Ob196/17z; 2018-11-21): »Das Stellvertretungsrecht wird vom Offenlegungsgrundsatz beherrscht. Die Beachtung dieses Grundsatzes ist geboten, um den Geschäftspartner vor unliebsamen Überraschungen über die Person desjenigen zu schützen, dem gegenüber er berechtigt und verpflichtet ist. Dieses Gebot gilt insbesondere für alle Personen, die als organschaftliche oder gewillkürte Vertreter einer Gesellschaft mit beschränkter Haftung im rechtsgeschäftlichen Verkehr mit Dritten handelnd auftreten (§ 17 HGB in Verbindung mit § 5 GmbHG).« Einordnung: Offenlegungsgrundsatz im Stellvertretungsrecht, auch für Vertreter einer GmbH (§ 17 HGB in Verbindung mit § 5 GmbHG; Entscheidungen von 1981 bis 2018); Vertretung, nicht modelliert.
* § 5, OGH **RS0120671** (`ECLI:AT:OGH0002:2006:RS0120671`, Bkv12/05; 19Ob1/16k; 2016-12-07): »Die unabdingbare Forderung der RAO, dass die Firma den Namen eines Rechtsanwaltes enthalten müsse, trägt einer sowohl der Rechtsanwaltschaft als auch der rechtsuchenden Bevölkerung dienenden speziellen Interessenslage Rechnung und stellt damit eine sachlich begründete Sonderreglung dar, die aus funktionsspezifisch gerechtfertigten Gründen die Aufnahme des Namens eines Rechtsanwaltes in die Firma fordert und auch eine spezielle Judikatur zum Problemfeld der Namensabkürzung rechtfertigt. Verfassungsrechtliche Bedenken zum diesbezüglichen Regelungsunterschied zwischen § 1 b Abs 1 RAO und § 5 Abs 1 und 2 GmbHG bestehen daher nicht.« Einordnung: Die besondere Regel der RAO für die Firma einer Rechtsanwaltsgesellschaft ist sachlich gerechtfertigt; keine Bedenken gegen den Unterschied zu § 5 Abs 1 und 2 (Entscheidungen von 2006 und 2016); Sonderrecht, nicht modelliert.
* § 5, OGH **RS0059876** (`ECLI:AT:OGH0002:1970:RS0059876`, 1Ob174/70; 5Ob204/71; 5Ob251/71; 6Ob17/76; 6Ob5/78; 6Ob9/78; 6Ob15/85; 6Ob35/85; 6Ob218/07p; 6Ob30/13z; 2013-06-06): »Abgesehen von § 5 GmbHG, sind auch auf die Firma einer GmbH die firmenrechtlichen Vorschriften des HGB anzuwenden.« Einordnung: Abgesehen von § 5 sind auf die Firma einer GmbH die firmenrechtlichen Vorschriften des HGB anzuwenden (Entscheidungen von 1970 bis 2013); ergänzt § 5, nicht modelliert (siehe `rechtsformzusatz5`: ‚nicht geregelt‘ bei erfülltem Zusatz).
* § 5, OGH **RS0113061** (`ECLI:AT:OGH0002:2000:RS0113061`, 6Ob98/99a; 6Ob46/09x; 6Ob69/09d; 2009-12-17): »Der Zweck der Regelung, dass die Firma einer AG die Rechtsform zu enthalten hat, liegt darin, dass der Geschäftsverkehr eindeutig über die Haftungsverhältnisse der Gesellschaft informiert wird. Dieser Zweck wäre etwa dann nicht erreicht, würde der Rechtsformzusatz den sachlichen und den persönlichen Bestandteil einer Firma trennen. Trennt der Rechtsformzusatz bloß den sachlichen Bezug vom geographischen Zusatz, kann kein Zweifel an der Rechtsform der Gesellschaft aufkommen. Nur aus dem Umstand, dass die geographische Bezeichnung am Schluss steht, lässt sich auch kein Hinweis auf eine wirtschaftliche oder rechtliche Verflechtung mit anderen Unternehmen etwa in dem Sinn ableiten, dass es sich um ein Tochterunternehmen einer tatsächlich existierenden anderen Gesellschaft oder eine Zweigniederlassung handelt.« Einordnung: Zweck des Rechtsformzusatzes bei der AG: Information über die Haftungsverhältnisse; ein Zusatz zwischen sachlichem Bezug und geografischem Zusatz schadet nicht (Entscheidungen von 2000 bis 2009); zur AG ergangen, für § 5 Abs 1 nur **Analogie**; Stellung des Zusatzes nicht modelliert.
* § 5, OGH **RS0059919** (`ECLI:AT:OGH0002:1978:RS0059919`, 6Ob9/78; 6Ob35/85; 6Ob46/09x; 2009-03-26): »Der Firma einer Gesellschaft mit beschränkter Haftung darf kein Zusatz beigefügt werden, der geeignet ist, eine Täuschung über die Art und über den Umfang des Geschäftes herbeizuführen (§ 18 Abs HGB). Auch jede neue Firma einer Gesellschaft mit beschränkter Haftung muß sich demnach von allen an demselben Ort oder in derselben Gemeinde bereits bestehenden und in das Handelsregister eingetragenen Firmen deutlich unterscheiden. (Hier: WEGES WohnungseigentumsgmbH & Co KG HandelsgmbH - "WEGES HandelsgmbH").« Einordnung: Kein täuschender Zusatz, deutliche Unterscheidbarkeit von anderen Firmen am selben Ort (Entscheidungen von 1978 bis 2009); allgemeines Firmenrecht, nicht modelliert.
* § 5, OGH **RS0049246** (`ECLI:AT:OGH0002:1978:RS0049246`, 5Ob564/78; 6Ob16/82; 6Ob10/86; 6Ob5/87; 6Ob2288/96f; 6Ob232/99g; 6Ob47/00f; 6Ob45/00m; 6Ob10/00i; 6Ob67/01y; 6Ob132/07s; 2007-09-13): »Bei der abgeleiteten Firma einer GmbH & Co im engeren Sinn (GmbH ist der einzige Koplementär) ist eine Einschränkung des Prinzips der Firmenkontinuität (§§ 22 und 24 HGB) durch die analoge Anwendung des § 5 Abs 2 GmbHG geboten. Es muss bei Firmenfortführung zum Ausdruck gebracht werden, dass als einziger Komplementär eine GmbH vorhanden ist (unter ausdrücklicher Ablehnung der älteren Meinung).« Einordnung: Rechtssatz zu früherer Gliederung (geltender Text anders): Er wendet ‚§ 5 Abs 2 GmbHG‘ (heute Abs 1, Rechtsformzusatz) analog auf die abgeleitete Firma einer GmbH & Co an (Entscheidungen von 1978 bis 2007); GmbH & Co KG, nicht modelliert.
* § 6, OGH **RS0133093** (`ECLI:AT:OGH0002:2020:RS0133093`, 6Ob54/20i; 2020-03-25): »Bei einer im Sinne von § 10b GmbHG gründungsprivilegierten GmbH kann das Stammkapital auch höher als das Mindeststammkapital von 35.000 EUR (§ 6 Abs 1 GmbHG) sein.« Einordnung: Rechtssatz zu früherer Fassung (geltender Text anders): Er nennt ein Mindeststammkapital von 35.000 EUR nach § 6 Abs 1; der geltende Text nennt 10 000 Euro. Aussage: Bei einer gründungsprivilegierten GmbH (§ 10b) kann das Stammkapital höher sein (eine Entscheidung von 2020); § 10b ist außer Kraft (siehe `GmbHG.Gruendung`), nicht modelliert (siehe Spannungen).
* § 6, OGH **RS0131908** (`ECLI:AT:OGH0002:2017:RS0131908`, 6Ob104/17p; 2017-12-21): »Die Einführung einer Schiedsklausel in den Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung bedarf der Zustimmung aller Gesellschafter.« Einordnung: Die Einführung einer Schiedsklausel in den Gesellschaftsvertrag bedarf der Zustimmung aller Gesellschafter (eine Entscheidung von 2017); Vertragsänderung, nicht modelliert.
* § 6, OGH **RS0114160** (`ECLI:AT:OGH0002:2000:RS0114160`, 6Ob132/00f; 8Ob24/01i; 6Ob81/02h; 6Ob196/03x; 6Ob219/03d; 6Ob162/09f; 9Ob68/13k; 6Ob165/16g; 2017-07-07): »Unter dem Begriff "verdeckte (verschleierte) Sacheinlage" werden Bareinlagen verstanden, die mit einem Rechtsgeschäft zwischen der Kapitalgesellschaft und dem einlegenden Gesellschafter in zeitlicher und sachlicher Hinsicht derart gekoppelt sind, dass - unter Umgehung der Sachgründungsvorschriften - wirtschaftlich der Erfolg einer Sacheinlage erreicht wird, etwa weil die Barmittel umgehend als Entgelt für eine Leistung des Gesellschafters an diesen zurückfließen. Dies hat zur Folge, dass die außerhalb des Gesellschaftsvertrages (und ohne Einhaltung der Sacheinlagevorschriften) getroffene Sacheinlagevereinbarung der Gesellschaft gegenüber unwirksam ist und der Gesellschafter nicht von seiner (Bar-)Einlagepflicht befreit wird. Er haftet daher weiter für die Erfüllung seiner Bareinlageverpflichtung. Er muss auch noch nach Jahren damit rechnen, im Fall eines Konkurses der GmbH zur Erfüllung der übernommenen Bareinzahlung herangezogen zu werden.« Einordnung: Verdeckte Sacheinlage: Die außerhalb des Gesellschaftsvertrags getroffene Sacheinlagevereinbarung ist der Gesellschaft gegenüber unwirksam, der Gesellschafter bleibt zur Bareinlage verpflichtet (Entscheidungen von 2000 bis 2017); ergänzt § 6 Abs 4 um eine Rechtsfolge, nicht modelliert (siehe Spannungen).
* § 6, OGH **RS0130284** (`ECLI:AT:OGH0002:2015:RS0130284`, 6Ob147/15h; 6Ob74/16z; 6Ob65/17b; 2017-04-19): »GmbHG; § 54 Abs 3 GmbHG; § 10b GmbHG; § 127 GmbHG: Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag, a) in § 6 Abs 1 zweiter Satz GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) die Wortfolge „muss mindestens 35.000 Euro erreichen und“, b) § 10 Abs 1 zweiter Satz und § 54 Abs 3 erster Satz GmbHG jeweils in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13), c) § 10b GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) und d) § 127 Abs 13 bis Abs 16 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) als verfassungswidrig aufzuheben.« Einordnung: Antrag des OGH an den VfGH zur Fassung des AbgÄG 2014 (Mindeststammkapital 35 000 Euro, § 10b; Entscheidungen von 2015 bis 2017); betrifft eine frühere Fassung, keine Aussage zur geltenden; nicht modelliert.
* § 6, OGH **RS0131364** (`ECLI:AT:OGH0002:2017:RS0131364`, 6Ob65/17b; 2017-04-19): »§ 6 Abs 1 und § 10 Abs 1 GmbHG idF des Abgabenänderungsgesetzes 2014, BGBl I 2014/13 sind nicht verfassungswidrig.« Einordnung: § 6 Abs 1 und § 10 Abs 1 idF des AbgÄG 2014 sind nicht verfassungswidrig (eine Entscheidung von 2017); frühere Fassung, nicht modelliert.
* § 6, OGH **RS0060052** (`ECLI:AT:OGH0002:1989:RS0060052`, 1Ob529/89; 4Ob229/07s; 6Ob143/16x; 2016-08-30): »Sonderrechte sind Vorrechte einzelner Gesellschafter vor den übrigen, die ihnen ohne ihre Zustimmung nicht entzogen werden können.« Einordnung: Sonderrechte sind Vorrechte einzelner Gesellschafter, die ihnen ohne Zustimmung nicht entzogen werden können (Entscheidungen von 1989 bis 2016); berührt die ‚besonderen Begünstigungen‘ des § 6 Abs 4 nur mittelbar; nicht modelliert.
* § 6, OGH **RS0049501** (`ECLI:AT:OGH0002:1976:RS0049501`, 8Ob7/76; 1Ob535/76; 5Ob578/77; 1Ob575/78 (1Ob576/78); 7Ob672/78; 3Ob110/79 (3Ob111/79); 4Ob532/81 (4Ob533/81); 1Ob749/81; 7Ob622/81; 2Ob539/83; 5Ob524/83; 5Ob559/87; 9ObA185/90 (9ObA186/90 -9ObA189/90); 4Ob8/91; 1Ob685/90; 3Ob2416/96g; 7Ob2385/96b; 7Ob256/08k; 2Ob164/12z; 5Ob47/15w; 2015-04-28): »Bei der Einbringung des Betriebes eines Einzelkaufmannes als Sacheinlage in eine Kapitalgesellschaft gegen Gewährung von neuen Gesellschaftsanteilen im Sinne des § 8 StruktVG handelt es sich nicht um die Fortführung des bisherigen Unternehmens in einer anderen Gesellschaftsform wie bei der Umwandlung einer Aktiengesellschaft in eine GmbH gemäß § 241 AktG 1965 (vgl EvBl 1965/240). Bei einer solchen Einbringung tritt keine Gesamtrechtsnachfolge ein, sondern die einzelnen Vermögensgegenstände und Rechte des Einzelkaufmannes gehen nur durch Einzelübertragung (Einzelrechtsnachfolge) auf die Kapitalgesellschaft über.« Einordnung: Die Einbringung des Betriebs eines Einzelkaufmanns als Sacheinlage ist Einzelrechtsnachfolge, keine Gesamtrechtsnachfolge (Entscheidungen von 1976 bis 2015); Übertragungsart, nicht modelliert.
* § 6, OGH **RS0129708** (`ECLI:AT:OGH0002:2014:RS0129708`, 6Ob111/14p; 2014-10-09): »Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag, a) in § 6 Abs 1 und in § 54 Abs 3 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) jeweils den Betrag „35.000“, b) in § 10 Abs 1 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) den Betrag „17.500“ und c) § 10b GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) als verfassungswidrig aufzuheben. An Stelle der unter a) und b) genannten Beträge mögen wieder die davor geltenden Beträge laut der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2013 (GesRÄG 2013, BGBl I 2013/109), nämlich in § 6 Abs 1 und § 54 Abs 3 GmbHG „10.000“ und in § 10 Abs 1 GmbHG „5.000“ in Geltung gesetzt werden.« Einordnung: Antrag des OGH an den VfGH zur Fassung des AbgÄG 2014, mit dem Ziel, die früheren Beträge 10 000 und 5 000 Euro wieder in Geltung zu setzen (eine Entscheidung von 2014); frühere Fassung, nicht modelliert; der geltende Text nennt 10 000 Euro (`mindestStammkapital6`).
* § 6, OGH **RS0126313** (`ECLI:AT:OGH0002:2010:RS0126313`, 3Ob86/10h; 2010-10-13): »Sind bei Erhöhung des Stammkapitals einer GmbH aus Gesellschaftsmitteln (nominelle Kapitalerhöhung) die in der Bilanz ausgewiesenen, in Stammkapital umgewandelten Rücklagen nicht ausreichend werthaltig, besteht für die Gesellschafter gegenüber der GmbH dennoch keine Einlagenverpflichtung (zur realen Kapitalaufbringung) durch Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (§§ 6a, 10, 10a GmbHG).« Einordnung: Keine Einlagenverpflichtung analog den Sacheinlagevorschriften (§§ 6a, 10, 10a) bei nicht werthaltigen Rücklagen in der nominellen Kapitalerhöhung (eine Entscheidung von 2010); Kapitalerhöhung, nicht modelliert.
* § 6, OGH **RS0114159** (`ECLI:AT:OGH0002:2000:RS0114159`, 6Ob132/00f; 6Ob219/03d; 6Ob162/09f; 2010-04-15): »1. Werden in Erfüllung der gesellschaftsvertraglich eingegangenen Bareinlageverpflichtungen Sacheinlagen ohne die erforderliche gesellschaftsvertragliche Grundlage und ohne Einhaltung der entsprechenden Sacheinlagevorschriften in die Gesellschaft mit beschränkter Haftung eingebracht, ("verdeckte Sacheinlage") befreit dies den Gesellschafter nicht von seiner Bareinzahlungsverpflichtung. 2. Die nachträgliche Durchführung einer Nachgründungsprüfung hat keinen Einfluss auf die Bareinzahlungsverpflichtung des Gesellschafters, vermag daher eine "verdeckte Sacheinlage" nicht zu heilen.« Einordnung: Verdeckte Sacheinlage befreit nicht von der Bareinzahlungspflicht; eine nachträgliche Nachgründungsprüfung heilt sie nicht (Entscheidungen von 2000 bis 2010); wie RS0114160, nicht modelliert (siehe Spannungen).
* § 6a, OGH **RS0135503** (`ECLI:AT:OGH0002:2025:RS0135503`, 6Ob196/24b; 6Ob23/25p; 2025-06-04): »Der Sacheinlageprüfer, der die gebotene Sorgfalt vernachlässigt und deshalb einen unrichtigen Prüfbericht verfasst, wird einem Dritten, der im Vertrauen auf die Verlässlichkeit des Sacheinlageprüfberichts disponiert hat und dadurch einen Schaden erleidet, ersatzpflichtig.« Einordnung: Haftung des Sacheinlageprüfers gegenüber Dritten (Entscheidungen von 2025); Haftung, nicht modelliert.
* § 6a, OGH **RS0135426** (`ECLI:AT:OGH0002:2025:RS0135426`, 6Ob214/24z; 2025-04-30): »Der Sacheinlageprüfer haftet der Gesellschaft für die Differenz zwischen zu hoch bestätigtem und tatsächlichem Wert der Sacheinlage.« Einordnung: Haftung des Sacheinlageprüfers gegenüber der Gesellschaft für die Wertdifferenz (eine Entscheidung von 2025); Haftung, nicht modelliert.
* § 6a, OGH **RS0115150** (`ECLI:AT:OGH0002:2001:RS0115150`, 6Ob5/01f; 6Ob4/01h; 6Ob81/02h; 6Ob132/08t; 17Ob13/21t; 2022-07-12): »Bei der Einbringung eines Betriebes als Sacheinlage in eine neu gegründete Gesellschaft mbH gegen Gewährung von Gesellschaftsanteilen sind die zwingenden Vorschriften über die Sachgründung (§ 6a GmbHG), das Verbot der Einlagenrückgewähr (§ 82 Abs 1 GmbHG) und das Verbot des Erwerbs eigener Geschäftsanteile (§ 81 GmbHG) zu prüfen. Die Einbringung ohne Gegenleistung nach § 19 Abs 2 Z 5 UmgrStG ist keine Sacheinlage. Da die Zuwendung unentgeltlich erfolgt, ist die Einbringung schon deshalb unproblematisch, weil die übertragende Gesellschaft auf Grund ihrer unmittelbaren oder mittelbaren Beteiligung an der übernehmenden Gesellschaft keine Vermögenseinbußen erleidet, wie dies bei der "Down-Stream-Einbringung" der Fall ist. Die Aufgabe des Eigentums am eingebrachten Betrieb wird durch die Erhöhung des Werts der Beteiligung an der übernehmenden Gesellschaft ausgeglichen. Eine Einlagenrückgewähr erfolgt nicht. Den Gläubigern wird weder Haftungsvermögen noch der Schuldner entzogen.« Einordnung: Bei der Einbringung eines Betriebs als Sacheinlage sind die Vorschriften über die Sachgründung (§ 6a), das Verbot der Einlagenrückgewähr und des Erwerbs eigener Anteile zu prüfen; die Einbringung ohne Gegenleistung ist keine Sacheinlage (Entscheidungen von 2001 bis 2022); Bestätigung der Sachgründungsvorschriften, Einlagenrückgewähr nicht modelliert.
* § 6a, OGH **RS0126313** (`ECLI:AT:OGH0002:2010:RS0126313`, 3Ob86/10h; 2010-10-13): »Sind bei Erhöhung des Stammkapitals einer GmbH aus Gesellschaftsmitteln (nominelle Kapitalerhöhung) die in der Bilanz ausgewiesenen, in Stammkapital umgewandelten Rücklagen nicht ausreichend werthaltig, besteht für die Gesellschafter gegenüber der GmbH dennoch keine Einlagenverpflichtung (zur realen Kapitalaufbringung) durch Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (§§ 6a, 10, 10a GmbHG).« Einordnung: Wie zu § 6 (derselbe Rechtssatz); nicht modelliert.
* § 6a, OLG Graz (zweite Instanz, Kennung RG…; nicht OGH) **RG0000056** (`ECLI:AT:OLG0639:2008:RG0000056`, 4R60/08p; 2008-05-15): »Die nachträgliche Änderung der Bareinlage in eine Sacheinlage im Wege einer Satzungsänderung ist zulässig, wenn - mangels Erfordernis einer Gründungsprüfung - die Sacheinlage der Werthaltigkeitsprüfung des Firmenbuchgerichtes standhält.« Einordnung: Die nachträgliche Änderung einer Bareinlage in eine Sacheinlage durch Satzungsänderung ist zulässig, wenn die Sacheinlage der Werthaltigkeitsprüfung des Firmenbuchgerichts standhält (eine Entscheidung von 2008); Satzungsänderung, nicht modelliert.
* § 6a, OGH **RS0122646** (`ECLI:AT:OGH0002:2007:RS0122646`, 7Ob129/07g; 2007-09-26): »Die Sacheinlage ist auch dann ausreichend genau und vollständig im Gesellschaftsvertrag im Sinne der §52 Abs1 und 6 iVm § 6 Abs 4, §6a Abs 4 GmbHG und § 20 Abs 3 AktG festgesetzt, wenn im Gesellschaftsvertrag festgehalten wird, dass die Sacheinlage eingebracht wurde und ausdrücklich auf die gleichzeitig zum Firmenbuch eingebrachten Urkunden verwiesen wird, aus denen sich die Person des Einbringenden, die genaue und vollständige Bezeichnung der Sacheinlage samt ihrem Wert und die Höhe der übernommenen Stammeinlage ergibt.« Einordnung: Die Sacheinlage ist ausreichend genau und vollständig festgesetzt (§ 52 iVm § 6 Abs 4, § 6a Abs 4, § 20 Abs 3 AktG), wenn der Vertrag die Einbringung festhält und auf die zum Firmenbuch eingereichten Urkunden verweist (eine Entscheidung von 2007); Auslegung von ‚genau und vollständig‘ (Wertung in `festsetzung6`); ergangen zur Kapitalerhöhung (§ 52), für die Gründung **Analogie**.
* § 6a, OGH **RS0121193** (`ECLI:AT:OGH0002:2006:RS0121193`, 6Ob123/06s; 2006-08-31): »Bei der Einbringung eines bilanzierenden Unternehmens, das schon fünf Jahre besteht, ist eine gewisse Gewähr für die Vollwertigkeit der Sacheinlage gegeben. Es ist aber auch dabei unzulässig, eine Gesellschaft mbH mit einem Haftungsfonds so geringen Umfangs auszustatten, dass er unter Berücksichtigung der voraussichtlichen Einnahmen zur Befriedigung der künftigen Gläubiger offensichtlich nicht ausreicht (qualifizierte Unterkapitalisierung). Eine qualifiziert unterkapitalisierte Gesellschaft mbH darf nicht im Firmenbuch eingetragen werden; jedenfalls bei Vorliegen eindeutiger Verdachtsgründe ist das Firmenbuchgericht deshalb verpflichtet, weitere Erhebungen anzustellen. Das Firmenbuchgericht ist aber bei Vorliegen von Verdachtsmomenten nicht verpflichtet, diese durch eigene Erhebungen zu beseitigen.« Einordnung: Bei Einbringung eines fünf Jahre bestehenden Unternehmens gibt es eine gewisse Gewähr der Vollwertigkeit; eine qualifiziert unterkapitalisierte GmbH darf aber nicht eingetragen werden (eine Entscheidung von 2006); ergänzt § 6a Abs 2 um eine Grenze, nicht modelliert (siehe Spannungen).
* § 6a, OGH **RS0121194** (`ECLI:AT:OGH0002:2006:RS0121194`, 6Ob123/06s; 2006-08-31): »Bei Einbringung eines Betriebes in eine GmbH richtet sich die Methode der Unternehmensbewertung nach dem Ertragswertverfahren. Nach § 202 Abs 1 HGB sind unter anderem Einlagen mit dem Wert anzusetzen, der ihnen im Zeitpunkt ihrer Leistung beizulegen ist, soweit sich nicht aus der Nutzungsmöglichkeit im Unternehmen ein geringerer Wert ergibt. Funktion dieses Bewertungsmaßstabs ist es, die möglicherweise überhöhten Anschaffungswerte im Hinblick auf die konkrete Nutzungsmöglichkeit im Unternehmen zu modifizieren. Eine Neubewertung nach § 202 Abs 1 HGB ist nur für das übergegangene Vermögen insgesamt und nicht bloß hinsichtlich einzelner Vermögensgegenstände (hier: Liegenschaft) zulässig.« Einordnung: Bewertung eines eingebrachten Betriebs nach dem Ertragswertverfahren; Neubewertung nach § 202 Abs 1 HGB nur für das ganze Vermögen (eine Entscheidung von 2006); Bewertung, nicht modelliert.
* § 6a, OGH **RS0113658** (`ECLI:AT:OGH0002:2000:RS0113658`, 6Ob8/00w; 6Ob7/00y; 6Ob103/03w; 6Ob123/06s; 2006-08-31): »Die Gründungsprüfung von Sacheinlagen gemäß § 6a Abs 4 GmbHG ist nicht auf die im Abs 2 leg cit geregelte Sacheinlage eines Unternehmens anzuwenden. Der Gesetzgeber fördert mit dem UmgrStG Umgründungen steuerlich und unterstützte dies auch handelsrechtlich unter anderem mit der Neufassung des § 202 HGB, der die Buchwertfortführung wahlweise gestattet. Bei der Einbringung eines bilanzierenden Unternehmens, das schon fünf Jahre besteht, ist eine gewisse Gewähr für die Vollwertigkeit der Sacheinlage gegeben. Dieser liegt auch dann vor, wenn - wie hier - nicht ein Unternehmen selbst, sondern die Geschäftsanteile der Mitunternehmer eingebracht werden. Auch Beteiligungen sind zulässige Sacheinlagen. Bei Anteilen an Personengesellschaften muss aber wegen des Erfordernisses der Übertragbarkeit die Zustimmung der Mitgesellschafter vorliegen.« Einordnung: Die Gründungsprüfung des § 6a Abs 4 ist auf die Sacheinlage eines Unternehmens nach Abs 2 nicht anzuwenden; auch Geschäftsanteile von Mitunternehmern und Beteiligungen sind zulässige Sacheinlagen (Entscheidungen von 2000 bis 2006). Entspricht dem Modell: Abs 2 wirkt in `barAnteilErfuellt6a` ohne die aktienrechtliche Prüfung; die Art der Sacheinlage ist nicht modelliert.
* § 6a, OGH **RS0113659** (`ECLI:AT:OGH0002:2000:RS0113659`, 6Ob8/00w; 6Ob7/00y; 6Ob81/02h; 6Ob123/06s; 2006-08-31): »Die Einbringung einer atypischen stillen Beteiligung ist als Sacheinlage zu beurteilen. Es gilt der Grundsatz der realen Kapitalaufbringung, insbesondere auch bei Kapitalerhöhungen. Bei unzulässigen wertlosen Sacheinlagen ist das Eintragungsgesuch abzuweisen. Die Gesellschaft ist an die Bilanzansätze des Einbringers nicht gebunden. Es besteht keine sichere Gewähr, dass die Schlussbilanz des einbringenden Unternehmens den wahren Wert zum Ausdruck bringt. Die Prüfpflicht des Firmenbuchgerichts besteht immer dann, wenn Zweifel an der korrekten Bewertung von Sacheinlagen auftreten.« Einordnung: Die atypische stille Beteiligung ist Sacheinlage; Grundsatz der realen Kapitalaufbringung; Prüfpflicht des Firmenbuchgerichts bei Zweifeln an der Bewertung (Entscheidungen von 2000 bis 2006); Prüfung durch das Gericht, nicht modelliert.
* § 7, OGH **RS0118045** (`ECLI:AT:OGH0002:2003:RS0118045`, 6Ob103/03w; 2003-09-11): »1. Wenn die Sachgründung einer Gesellschaft mit beschränkter Haftung (§ 6a GmbHG) durch Einbringung eines Einzelunternehmens als Sacheinlage gemäß der Einbringungsbilanz unter Fortführung der Buchwerte erfolgt (§ 202 Abs 2 Z 1 HGB) gilt für die durch die Umgründung entstandene Kapitalrücklage die Ausschüttungssperre des § 235 Z 3 HGB. Es ist dann für die Beurteilung der Zulässigkeit der Überwälzung der Gründungskosten auf die Gesellschaft (§ 7 Abs 2 GmbHG) das gesamte, aus dem Stammkapital und der Rücklage bestehende Eigenkapital maßgeblich. 2. Der Gesetzesverweis auf §202 Abs2 Z1 HGB im §235 Z3 HGB ist ein Redaktionsversehen des Gesetzgebers, der bei der Gesetzesauslegung wegzudenken ist.« Einordnung: Bei einer Sachgründung (§ 6a) mit Buchwertfortführung ist für die Zulässigkeit der Überwälzung der Gründungskosten (§ 7 Abs 2) das gesamte Eigenkapital aus Stammkapital und Rücklage maßgeblich (eine Entscheidung von 2003); Kapitalerhaltung neben dem Höchstbetrag, nicht modelliert (`gruendungskostenersatz7` rechnet nur den Höchstbetrag).
* § 8, OGH **RS0059339** (`ECLI:AT:OGH0002:1953:RS0059339`, 3Ob37/53; 1953-02-18): »Die Übertragung einer Vertretung ist keine wiederkehrende Leistung; die Verpflichtung, eine Vertretung namens oder für Rechnung eines Dritten auszuüben, ist eine Dauerleistung; beides fällt nicht unter die Bestimmung des § 8 Abs 1 GmbHG.« Einordnung: Die Übertragung einer Vertretung ist keine wiederkehrende Leistung, die Pflicht, eine Vertretung auszuüben, eine Dauerleistung; beides fällt nicht unter § 8 Abs 1 (eine Entscheidung von 1953). Auslegung des Merkmals ‚wiederkehrend‘: Wertung in `Nebenleistung8` (Satz `nebenleistung8_beispiele`, wiederkehrend nein).

## Spannungen

### Neufassung nach voller Einzahlung: Die Stammeinlagen müssen nicht mehr im Vertrag stehen
**Art:** Einschränkung

**Wortlaut:** § 4 Abs 1 Z 4 GmbHG: „den Betrag der von jedem Gesellschafter auf das Stammkapital zu leistenden Einlage (Stammeinlage).“ (`NOR40208405`)

**Rechtsprechung:** OGH RS0059777, Entscheidungen von 1958 und 2022: »Bei vollständiger Einzahlung der Stammeinlagen durch den Gesellschafter muß in der Neufassung des Gesellschaftsvertrages lediglich die Höhe des Stammkapitals aufgenommen werden, nicht aber die Namen der Gesellschafter und der von ihnen geleisteten Stammeinlagen.«

**Modell:** Die Lesart ist Eingabe (`LesartNeufassung4`); `mindestinhaltErfuellt4` verlangt Z 4 nach dem Wortlaut immer, nach dem Rechtssatz nicht bei einer Neufassung nach voller Einzahlung. Satz `mindestinhalt4_beispiele`.

### Auch der Vorvertrag bedarf der Notariatsform
**Art:** Ergänzung

**Wortlaut:** § 4 Abs 3 Satz 1 GmbHG: „Der Gesellschaftsvertrag bedarf der Form eines Notariatsakts, wobei dieser auch elektronisch unter Nutzung einer elektronischen Kommunikationsmöglichkeit (§ 69b NO) errichtet werden kann.“

**Rechtsprechung:** OGH RS0059756, Entscheidungen von 1952 bis 2022: »Der Abschluss eines Vorvertrages, der den künftigen Abschluss eines GmbH - Gesellschaftsvertrages zum Gegenstand hat, oder die Vereinbarung über die künftige Abtretung von Gesellschaftsanteilen einer GmbH bedarf der Notariatsform.«

**Modell:** Die Lesart ist Eingabe (`LesartVorvertrag4`); `formErfordernis4` gibt für den Vorvertrag nach dem Wortlaut ‚nicht geregelt‘, nach dem Rechtssatz dasselbe wie für den Vertrag. Satz `form4_beispiele`.

### Verdeckte Sacheinlage: Die Bareinlagepflicht bleibt
**Art:** Ergänzung

**Wortlaut:** § 6 Abs 4 GmbHG: „so sind die Person des Gesellschafters, der Gegenstand der Übernahme, der Geldwert, wofür die Vermögensgegenstände übernommen werden, und die besonders eingeräumten Begünstigungen im Gesellschaftsvertrage im einzelnen genau und vollständig festzusetzen.“ (`NOR40258368`)

**Rechtsprechung:** OGH RS0114160, Entscheidungen von 2000 bis 2017: »Dies hat zur Folge, dass die außerhalb des Gesellschaftsvertrages (und ohne Einhaltung der Sacheinlagevorschriften) getroffene Sacheinlagevereinbarung der Gesellschaft gegenüber unwirksam ist und der Gesellschafter nicht von seiner (Bar-)Einlagepflicht befreit wird.« Ebenso OGH RS0114159 (2000 bis 2010).

**Modell:** Der Text nennt keine Folge der fehlenden Festsetzung; `festsetzung6` rechnet nur, ob die Festsetzung genügt (fehlt sie, ist die Anrechnung `ausgeschlossen`). Die Fortdauer der Bareinlagepflicht ist nicht modelliert.

### Qualifizierte Unterkapitalisierung trotz fünf Jahre bestehenden Unternehmens
**Art:** Ergänzung

**Wortlaut:** § 6a Abs 2 Satz 1 GmbHG: „so findet die Bestimmung des Absatzes 1 nur für denjenigen Teil des Stammkapitals Anwendung, der in anderer Weise als durch die Anrechnung des Unternehmens auf die Stammeinlagen der bezeichneten Gesellschafter aufgebracht wird.“ (`NOR40098230`)

**Rechtsprechung:** OGH RS0121193, 6Ob123/06s vom 31. 8. 2006: »Eine qualifiziert unterkapitalisierte Gesellschaft mbH darf nicht im Firmenbuch eingetragen werden; jedenfalls bei Vorliegen eindeutiger Verdachtsgründe ist das Firmenbuchgericht deshalb verpflichtet, weitere Erhebungen anzustellen.«

**Modell:** `barAnteil6a` rechnet nur den Bareinlageanteil nach Abs 1 bis 4; die Grenze der qualifizierten Unterkapitalisierung ist nicht modelliert.

### Mindeststammkapital 35 000 Euro (Rechtssatz zu einer früheren Fassung)
**Art:** Novelle

**Wortlaut:** § 6 Abs 1 Satz 2 GmbHG: „Das Stammkapital muß mindestens 10 000 Euro erreichen und besteht aus den Stammeinlagen der einzelnen Gesellschafter, deren jede mindestens 70 Euro betragen muß.“

**Rechtsprechung:** OGH RS0133093, 6Ob54/20i vom 25. 3. 2020: »Bei einer im Sinne von § 10b GmbHG gründungsprivilegierten GmbH kann das Stammkapital auch höher als das Mindeststammkapital von 35.000 EUR (§ 6 Abs 1 GmbHG) sein.«

**Modell:** Wortlaut und Rechtssatz nennen verschiedene Beträge; der Rechtssatz erging zu einer früheren Fassung (die Fassungsgeschichte ist hier nicht geprüft; zu § 10b siehe `GmbHG.Gruendung`). Das Modell folgt dem geltenden Wortlaut: `mindestStammkapital6` ist 10 000 Euro (Satz `kapital6_grenzen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit‘ in § 6a Abs 4:** Das Modell liest ‚soweit … nicht bar zu leisten‘ als Ausnahme nur für die nicht bar zu leistenden Stammeinlagen (`barAnteilErfuellt6a`). Sind alle nicht bar zu leistenden Stammeinlagen nach Aktienrecht gegründet, fällt das mit der Lesart ‚Abs 1 ganz nicht anzuwenden‘ zusammen (Satz `barAnteil6a_abs4_immer`); einen Unterschied gäbe es nur, wenn ein Teil der Sacheinlagen den aktienrechtlichen Vorschriften entspricht und ein anderer nicht, was das Modell mit einer einzigen Wertung nicht abbildet.
* **‚Unter den dort angegebenen Voraussetzungen‘ (§ 6a Abs 3):** Das Modell verlangt sinngemäß, dass jedes fortgeführte Unternehmen seit mindestens fünf Jahren besteht und die Gesellschafter zu den bezeichneten Personen eines der Unternehmen gehören (Annahme in `voraussetzungenAbs2_6a`).
* **Eingetragene Partner (§ 6a Abs 2):** Der Text nennt den Ehegatten; ob eine Vorschrift außerhalb des GmbHG den eingetragenen Partner gleichstellt, ist nicht geprüft: `rolleZugelassen6a` gibt `offen` (kein Umkehrschluss).
* **Vergütung (§ 8 Abs 1):** Ob die Grundlagen der Bemessung ‚einer … zu gewährenden Vergütung‘ nur zu bestimmen sind, wenn eine Vergütung vorgesehen ist, sagt der Text nicht eindeutig: `nebenleistungsbestimmung8` rechnet beide Lesarten (`LesartVerguetung8`) und gibt `offen`, wo sie auseinandergehen.
* **‚Daselbst‘ (§ 8 Abs 2):** Das Modell liest den Satz als Anforderung an den Gesellschaftsvertrag im Fall des Abs 1 (`vinkulierung8`); die Lesart, Abs 2 gelte für jede GmbH, ist nicht gerechnet.
* **Kein Höchstbetrag festgesetzt (§ 7 Abs 2):** ‚Nur innerhalb des … festgesetzten Höchstbetrages‘: Ohne Festsetzung gibt es kein ‚innerhalb‘; das Modell gibt `ausgeschlossen` (`gruendungskostenersatz7`).

## Befunde

Das Modul `Gesellschaftsvertrag4` bildet §§ 4 bis 8 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Mindestinhalt und Errichtungserklärung (`mindestinhalt4_beispiele`, `mindestinhalt4_sinngemaess`):** Fehlt ein Bestandteil feststehend, ist der Mindestinhalt nicht erfüllt. Für alle Eingaben verlangt die Errichtungserklärung mit einer Stammeinlage dasselbe wie ein Vertrag zweier Gesellschafter (§ 3 Abs 2 Satz 2, sinngemäß).
* **Widerspruch, Form, Vollmacht (`widerspruch4_beispiele`, `form4_beispiele`):** Eine dem GmbHG widersprechende Bestimmung ist ohne rechtliche Wirkung; der Notariatsakt (auch elektronisch) ist notwendige Bedingung; die Vollmacht muss besonders und beglaubigt sein; dass sie dem Vertrag anzuschließen ist, ist eine Ordnungsvorschrift ohne genannte Rechtsfolge und kein Ausschlussgrund.
* **Firma und Sitz (`firma5_beispiele`, `firma5_fortfuehrung_unerheblich`, `sitz5_beispiele`):** Ohne Rechtsformzusatz ist die Firma unzulässig, die Fortführung ändert daran nichts (für alle Firmen); der Sitz braucht eine der drei Anknüpfungen oder einen wichtigen Grund.
* **Stammkapital (`kapital6_grenzen`, `verschiedeneBetraege6`, `mehrere6_beispiele`, `kapital6_wie_gruendung`):** Grenzen auf den Cent genau (10 000 und 70 Euro); verschiedene Beträge sind kein Mangel; mehrere Stammeinlagen nur bei der Errichtung verboten. Für alle Einlagenlisten meldet die Prüfung dieses Moduls dieselben Mängel wie `Gruendung.stammkapitalOk` und `Gruendung.stammeinlagenOk` (Konsistenz).
* **Bareinlagen (`barAnteil6a_beispiele`, `barAnteil6a_wie_gruendung`, `barAnteil6a_abs4_immer`, `barAnteil6a_abs2_wie_gruendung`, `barAnteil6a_abs4_wie_gruendung`, `abs2_6a_gruendung_beispiel`, `fuenfJahre6a_grenze`, `abs2_6a_beispiele`, `aktg6a_grenzen`):** Ohne Ausnahme stimmt die Rechnung für alle Einlagenlisten mit `Gruendung.barAnteilOk` überein; mit Abs 4 ist Abs 1 für alle Beträge erfüllt, wie in `GmbHG.Gruendung`. Im Fall des Abs 2 rechnet `GmbHG.Gruendung` jetzt ebenfalls nur die Anrechnung des Unternehmens aus (`anrechnungUnternehmen6a`) und stimmt für alle Einlagenlisten und Beträge mit diesem Modul überein (`barAnteil6a_abs2_wie_gruendung`); vorher befreite die Ausnahme dort ganz (Befund aus dem ersten Stand dieses Pakets, im Review bestätigt und in `GmbHG.Gruendung` behoben).
* **Gründungskosten, Nebenleistungen (`gruenderlohn7_beispiele`, `gruendungskosten7_grenze`, `nebenleistung8_beispiele`):** Gründerlohn aus dem Stammkapital ist ausgeschlossen; der Ersatz der Gründungskosten ist auf den Cent an den Höchstbetrag gebunden; Nebenleistungspflichten verlangen genaue Bestimmungen und die Vinkulierung.

**Annahmen:**

* Kodierung: Anforderungen (‚muss‘, ‚ist zu‘, ‚bedarf‘, ‚setzt voraus‘, ‚nur innerhalb‘) sind notwendige Bedingungen: feststehend verletzt `ausgeschlossen` (so nicht zulässig), erfüllt ‚nicht geregelt‘ (daraus allein folgt nichts), `offen`, wo eine Wertung offen ist. Ob ein Mindestinhalt oder eine Sitzbestimmung genügt, ist eine `Wertung` (`ja` = genügt). ‚Dürfen nicht‘ und ‚unzulässig‘ sind Ausschlüsse (`ausschlussWenn`); ‚kann‘ (§ 5 Abs 1, § 6 Abs 2) ist eine Befugnis, kein Gebot.
* Unbestimmte Begriffe sind Wertungen ohne Voreinstellung, je Merkmal eine: Bestimmtheit jedes Bestandteils (§ 4 Abs 1), Widerspruch zum GmbHG (§ 4 Abs 2), besondere Vollmacht (§ 4 Abs 3), Abkürzung der Bezeichnung (§ 5 Abs 1), Betrieb, Geschäftsleitung, Verwaltung und wichtiger Grund (§ 5 Abs 2), ‚genau und vollständig‘ (§ 6 Abs 4), ausschließlicher Zweck und Entsprechung mit dem Aktienrecht (§ 6a), Belohnung für die Gründung (§ 7 Abs 1), wiederkehrend, Vermögenswert und ‚genau‘ (§ 8 Abs 1).
* Beträge in Cent. Das Stammkapital in `barAnteilErfuellt6a` ist die Summe aus Bareinlagen, Anrechnung des Unternehmens und übrigen Sacheinlagen. Die fünf Jahre des § 6a Abs 2 zählen bis zum Jahrestag (`Datum.plusJahre`, Klemmregel am 29. Februar), maßgeblich ist der Tag der Errichtung.
* Die Ausnahme des § 9a Abs 4 (vereinfachte Gründung ohne Notariatsakt) gehört nicht zu diesem Modul. Die übrigen Vorschriften über die Firma (UGB, OGH RS0059876) sind nicht gerechnet.
* Rechtssätze RS0014561 und RS0049246 nennen ‚§ 5 Abs 2‘ für den Rechtsformzusatz (frühere Gliederung), RS0133093 und RS0129708 Beträge früherer Fassungen; die Fassungsgeschichte ist nicht geprüft.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, `~/scratch/mut/gmbhg/Gesellschaftsvertrag4`): 154 Mutanten, 150 gültig, 143 getötet, 7 überlebt, 4 ungültig (Fehler in einer Definition). Nicht mutiert (Vorgabe `--ohne`): `beispielInhalt4`, `beispielNebenleistung8`.

* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `bestimmungWiderDasGesetz4`; zwei Handmutanten (`ausschlussWenn` durch `folgeWenn` und durch `notwendigeBedingung` ersetzt, Kopien außerhalb des Repos), beide von `widerspruch4_beispiele` getötet.
* **Sätze ohne brechenden Mutanten (5/27):** `mindestinhalt4_sinngemaess` (Gleichheit zweier Aufrufe derselben Definition, ein Mutant ändert beide Seiten gleich; die Werte prüft `mindestinhalt4_beispiele`), `firma5_fortfuehrung_unerheblich` (die Fortführung wird nicht gelesen; das ist die Aussage), `widerspruch4_beispiele` (bricht unter den Handmutanten), `einzeln6_ausGruendung` und `stammkapital_bar_sach6a` (Hilfssätze über `GmbHG.Gruendung`, das nicht mutiert wird).
* **Überlebende (7), alle gleichwertig:** Sechsmal sind Argumente von `Wertung.und` oder `Wertung.oder` vertauscht oder umgeklammert (`alleW4`, `mindestinhaltErfuellt4`, `sitzbestimmungGenuegt5`, `festsetzung6`, `nebenleistungspflicht8`, `nebenleistungsbestimmungNach8`); beide Verknüpfungen sind kommutativ und assoziativ (in Lean für alle Wertungen durch Fallunterscheidung bewiesen, Hilfsdatei außerhalb des Repos). Einmal `0` gegen `1` in `barAnteilErfuellt6a` (Zweig Abs 2 und Abs 4 zugleich): Mit Abs 4 bleibt nach Abzug höchstens `bar` übrig, die Bedingung ist für jeden Abzugsbetrag erfüllt (Natürliche-Zahlen-Subtraktion; in Lean mit `omega` für alle Beträge bewiesen, Hilfsdatei außerhalb des Repos; vgl. `barAnteil6a_abs4_immer`).

**Nachlauf nach dem Review** (`--def vollmacht4`, `-j 2`, `~/scratch/mut/gmbhg/fix1/gv4`): 4 Mutanten, 4 gültig, 3 getötet, 1 überlebt; der Überlebende vertauscht die Argumente der kommutativen `Wertung.und` und ist gleichwertig.

## Nicht modelliert

Nicht abgebildet sind das allgemeine Firmenrecht (Täuschungsverbot, Unterscheidbarkeit, RS0059807, RS0059876, RS0059919), die Beweislast des Geschäftsführers bei abgekürzter Firma (RS0014561), die Zuständigkeit nach dem Sitz (RS0046570), die Folgen verdeckter Sacheinlagen (RS0114160, RS0114159), die Haftung und Prüfung bei Sacheinlagen (RS0135503, RS0135426, RS0113659, RG0000056), die qualifizierte Unterkapitalisierung (RS0121193), die Bewertung eingebrachter Unternehmen (RS0121194), die Kapitalerhaltung bei der Überwälzung der Gründungskosten (RS0118045), die Auslegung des Vertrags (RS0108891, RS0008816) und die Übertragung von Geschäftsanteilen (RS0059754, RS0059750). **Verweis des § 6a Abs 4 auf das AktG 1965:** Gerechnet ist, welche Bestimmungen sinngemäß gelten (`aktgSinngemaess6a`: §§ 20, 24 bis 27, 29 Abs 2 und 4, §§ 39 bis 44, § 25 Abs 4 und 5). Was diese Bestimmungen verlangen (Festsetzung der Sacheinlagen, Gründungsbericht und Gründungsprüfung, Anmeldung, Verantwortlichkeit), ist hier nicht nachgerechnet: Die §§ 20, 24 bis 27 und 29 AktG sind für die Aktiengesellschaft modelliert (`AktG.Satzung`, `AktG.PruefungAnmeldung`), die §§ 39 bis 44 nicht, und eine sinngemäße Anwendung auf die GmbH ist damit noch nicht geprüft. Ob ihnen entsprochen wird, geht deshalb als eine Wertung in die Rechnung des Abs 4 ein (`aktienrechtlichenVorschriftenEntsprochen` in `barAnteil6a`); das ist eine Sammelwertung für mehrere Merkmale, die noch nicht aus den AktG-Funktionen gebildet wird.
* @nicht-modelliert p5/abs3: aufgehoben durch BGBl. I Nr. 120/2005; kein geltender Text.
* @nicht-modelliert p5/abs4: aufgehoben durch BGBl. I Nr. 120/2005; kein geltender Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 8 GmbHG, OGH RS0059777, RS0059756, RS0114160, RS0121193, RS0133093, RS0059339, RS0113658 | `mindestinhalt4_sinngemaess`, `form4_beispiele`, `firma5_fortfuehrung_unerheblich`, `kapital6_grenzen`, `kapital6_wie_gruendung`, `barAnteil6a_wie_gruendung`, `barAnteil6a_abs2_wie_gruendung`, `barAnteil6a_beispiele`, `gruendungskosten7_grenze`, `nebenleistung8_beispiele`

namespace AustrianLawLean.GmbHG.Gesellschaftsvertrag4

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung)
open AustrianLawLean.GmbHG.Errichtung1 (Grundlage3 passtZurGrundlage3)

/-- Alle Wertungen einer Liste zugleich (Kleene-„und“, leere Liste `ja`).
    * Keine Stelle des Gesetzes; Baustein. -/
def alleW4 : List Wertung → Wertung
  | [] => .ja
  | w :: ws => Wertung.und w (alleW4 ws)

/-! ## Mindestinhalt, Widerspruch zum Gesetz, Form (§ 4) -/

/-- Was der Gesellschaftsvertrag nach § 4 Abs 1 bestimmt; je Bestandteil eine Wertung ohne Voreinstellung (ob der Vertrag ihn bestimmt, ist
    Auslegung des Vertrags). Die Stammeinlagen stehen je Gesellschafter in einer Liste (eine Wertung je Gesellschafter). -/
structure Inhalt4 where
  /-- Z 1: die Firma. -/
  firmaBestimmt : Wertung
  /-- Z 1: der Sitz. -/
  sitzBestimmt : Wertung
  /-- Z 2: der Gegenstand des Unternehmens. -/
  gegenstandBestimmt : Wertung
  /-- Z 3: die Höhe des Stammkapitals. -/
  stammkapitalBestimmt : Wertung
  /-- Z 4: der Betrag der Stammeinlage, je Gesellschafter. -/
  stammeinlagenBestimmt : List Wertung
  deriving DecidableEq, Repr

/-- Lesart zu Z 4 bei einer Neufassung des Vertrags nach vollständiger Einzahlung: der Wortlaut (die Stammeinlage jedes Gesellschafters ist immer
    zu bestimmen) oder der Rechtssatz OGH RS0059777 (dann muss nur die Höhe des Stammkapitals aufgenommen werden). -/
inductive LesartNeufassung4 where
  | wortlaut
  | rechtssatzRS0059777
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1 (mit § 3 Abs 2):** Der Gesellschaftsvertrag muss bestimmen: die Firma und den Sitz (Z 1), den Gegenstand des Unternehmens (Z 2), die
    Höhe des Stammkapitals (Z 3) und den Betrag der von jedem Gesellschafter zu leistenden Stammeinlage (Z 4). Ergebnis: ob der Mindestinhalt erfüllt
    ist (`ja`), feststehend nicht (`nein`) oder offen. ‚Jeder Gesellschafter‘: Die Zahl der Stammeinlagen muss zur Grundlage passen (§ 3 Abs 2
    Satz 1 und 2, `passtZurGrundlage3`: bei der Errichtungserklärung genau eine, sinngemäß; beim Vertrag mindestens zwei). In der Lesart
    `LesartNeufassung4.rechtssatzRS0059777` entfällt Z 4 bei einer Neufassung nach vollständiger Einzahlung.
    * @key p4/abs1 -/
def mindestinhaltErfuellt4 (l : LesartNeufassung4) (g : Grundlage3) (neufassungNachVollerEinzahlung : Bool) (i : Inhalt4) : Wertung :=
  let z4 : Wertung :=
    if l = .rechtssatzRS0059777 ∧ neufassungNachVollerEinzahlung then .ja
    else Wertung.und (Wertung.ofBool (passtZurGrundlage3 g i.stammeinlagenBestimmt.length)) (alleW4 i.stammeinlagenBestimmt)
  Wertung.und i.firmaBestimmt (Wertung.und i.sitzBestimmt (Wertung.und i.gegenstandBestimmt (Wertung.und i.stammkapitalBestimmt z4)))

/-- **§ 4 Abs 2:** Bestimmungen, die den Vorschriften des GmbHG widersprechen, dürfen im Gesellschaftsvertrag nicht getroffen werden und haben keine
    rechtliche Wirkung: `ausgeschlossen` (unzulässig und ohne rechtliche Wirkung), wenn die Bestimmung feststehend dem GmbHG widerspricht; sonst sagt
    Abs 2 nichts (‚nicht geregelt‘: ob die Bestimmung wirkt, folgt aus anderem Recht); `offen`, wenn der Widerspruch offen ist. Der Widerspruch ist
    eine Wertung ohne Voreinstellung (etwa der Ausschluss eines Gesellschafters gegen § 66, OGH RS0059745); die übrigen Bestimmungen berührt Abs 2 nicht.
    * @key p4/abs2 -/
def bestimmungWiderDasGesetz4 (widersprichtDenVorschriftenDesGmbHG : Wertung) : Ausgang :=
  ausschlussWenn widersprichtDenVorschriftenDesGmbHG

/-- Die Form, in der ein Vertrag errichtet ist. -/
inductive Form4 where
  /-- Notariatsakt. -/
  | notariatsakt
  /-- Notariatsakt, elektronisch unter Nutzung einer elektronischen Kommunikationsmöglichkeit (§ 69b NO). -/
  | elektronischerNotariatsakt
  /-- Jede andere Form (schriftlich, mündlich, Anwaltsurkunde). -/
  | andereForm
  deriving DecidableEq, Repr

/-- Das Geschäft, dessen Form geprüft wird. -/
inductive Geschaeft4 where
  /-- Der Gesellschaftsvertrag (oder sinngemäß die Errichtungserklärung, § 3 Abs 2 Satz 2). -/
  | gesellschaftsvertrag
  /-- Ein Vorvertrag über den künftigen Abschluss eines Gesellschaftsvertrags (OGH RS0059756). -/
  | vorvertrag
  deriving DecidableEq, Repr

/-- Lesart zur Form des Vorvertrags: der Wortlaut (§ 4 Abs 3 nennt nur den Gesellschaftsvertrag) oder der Rechtssatz OGH RS0059756 (auch der
    Vorvertrag bedarf der Notariatsform). -/
inductive LesartVorvertrag4 where
  | wortlaut
  | rechtssatzRS0059756
  deriving DecidableEq, Repr

/-- **§ 4 Abs 3 Satz 1:** Der Gesellschaftsvertrag bedarf der Form eines Notariatsakts, der auch elektronisch (§ 69b NO) errichtet werden kann.
    ‚Bedarf‘ ist eine notwendige Bedingung: andere Form `ausgeschlossen` (Formerfordernis verletzt), Notariatsakt (auch elektronisch) ‚nicht
    geregelt‘ (das Formerfordernis ist erfüllt, daraus folgt allein nichts). Für die Errichtungserklärung gilt dasselbe sinngemäß (§ 3 Abs 2 Satz 2;
    die Ausnahme des § 9a Abs 4 für die vereinfachte Gründung steht nicht in diesem Modul). Ein Vorvertrag: nach dem Wortlaut ‚nicht geregelt‘, nach
    der Lesart `LesartVorvertrag4.rechtssatzRS0059756` wie der Vertrag.
    * @key p4/abs3/satz1 -/
def formErfordernis4 (l : LesartVorvertrag4) (geschaeft : Geschaeft4) (f : Form4) : Ausgang :=
  let erfuellt : Wertung :=
    match f with
    | .notariatsakt | .elektronischerNotariatsakt => .ja
    | .andereForm => .nein
  match geschaeft, l with
  | .gesellschaftsvertrag, _ => notwendigeBedingung erfuellt
  | .vorvertrag, .rechtssatzRS0059756 => notwendigeBedingung erfuellt
  | .vorvertrag, .wortlaut => .nichtGeregelt

/-- **§ 4 Abs 3 Satz 2:** Die Unterzeichnung durch Bevollmächtigte setzt eine besondere, auf dieses einzelne Geschäft ausgestellte beglaubigte
    Vollmacht voraus, die dem Vertrag anzuschließen ist. Notwendige Bedingung (‚setzt … voraus‘) sind nur die beiden Merkmale der Vollmacht: Ohne
    Unterzeichnung durch Bevollmächtigte ‚nicht geregelt‘; fehlt eines feststehend, ist die Unterzeichnung durch den Bevollmächtigten
    `ausgeschlossen`; sind beide erfüllt, ‚nicht geregelt‘; `offen`, wenn offen ist, ob die Vollmacht eine besondere, auf dieses Geschäft
    ausgestellte ist (Wertung; vgl. OGH RS0019351, RS0019385 zu § 1008 ABGB). ‚Die dem Vertrage anzuschließen ist‘ ist eine Ordnungsvorschrift, für
    die der Text keine Rechtsfolge nennt (kein Ausschlussgrund); ob die Vollmacht angeschlossen ist, ist deshalb keine Eingabe der Funktion.
    * @key p4/abs3/satz2 -/
def vollmacht4 (unterzeichnungDurchBevollmaechtigte : Bool) (besondereVollmachtFuerDiesesGeschaeft : Wertung)
    (vollmachtBeglaubigt : Bool) : Ausgang :=
  if !unterzeichnungDurchBevollmaechtigte then .nichtGeregelt
  else notwendigeBedingung (Wertung.und besondereVollmachtFuerDiesesGeschaeft (Wertung.ofBool vollmachtBeglaubigt))

/-! ## Firma und Sitz (§ 5) -/

/-- Welcher Rechtsformzusatz in der Firma steht. -/
inductive Rechtsformzusatz5 where
  /-- Die Bezeichnung ‚Gesellschaft mit beschränkter Haftung‘ ausgeschrieben. -/
  | ausgeschrieben
  /-- Eine Abkürzung. -/
  | abgekuerzt
  /-- Kein Zusatz. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Firma einer GmbH, soweit § 5 Abs 1 sie prüft. -/
structure Firma5 where
  /-- Der Rechtsformzusatz. -/
  zusatz : Rechtsformzusatz5
  /-- Wertung: Ist die Abkürzung eine Abkürzung der Bezeichnung ‚Gesellschaft mit beschränkter Haftung‘ (gelesen nur bei `abgekuerzt`)? -/
  abkuerzungDerBezeichnung : Wertung
  /-- Wird die Firma nach § 22 UGB oder anderen gesetzlichen Vorschriften fortgeführt? Für § 5 Abs 1 unerheblich (Satz `firma5_fortfuehrung_unerheblich`). -/
  fortgefuehrt : Bool
  deriving DecidableEq, Repr

/-- **§ 5 Abs 1:** Die Firma muss, auch wenn sie nach § 22 UGB oder nach anderen Vorschriften fortgeführt wird, die Bezeichnung ‚Gesellschaft mit
    beschränkter Haftung‘ enthalten; die Bezeichnung kann abgekürzt werden. Notwendige Bedingung: ohne Zusatz `ausgeschlossen`; ausgeschrieben ‚nicht
    geregelt‘ (die übrigen Vorschriften über die Firma, OGH RS0059876, rechnet das Modul nicht); abgekürzt nach der Wertung, ob es eine Abkürzung der
    Bezeichnung ist. Die Fortführung ändert nichts.
    * @key p5/abs1 -/
def rechtsformzusatz5 (f : Firma5) : Ausgang :=
  match f.zusatz with
  | .ausgeschrieben => notwendigeBedingung .ja
  | .abgekuerzt => notwendigeBedingung f.abkuerzungDerBezeichnung
  | .keiner => notwendigeBedingung .nein

/-- **§ 5 Abs 2:** Als Sitz ist der Ort zu bestimmen, an dem die Gesellschaft einen Betrieb hat, an dem sich die Geschäftsleitung befindet oder an dem
    die Verwaltung geführt wird (Satz 1); davon darf aus wichtigem Grund abgewichen werden (Satz 2). Ergebnis: Genügt die Sitzbestimmung dem § 5 Abs 2
    (`ja`), feststehend nicht (`nein`), oder `offen`. Jede Anknüpfung und der wichtige Grund ist eine Wertung ohne Voreinstellung (unbestimmter Begriff
    ‚wichtiger Grund‘).
    * @key p5/abs2/satz1
    * @key p5/abs2/satz2 -/
def sitzbestimmungGenuegt5 (betriebAmOrt geschaeftsleitungAmOrt verwaltungAmOrt wichtigerGrundZurAbweichung : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder betriebAmOrt (Wertung.oder geschaeftsleitungAmOrt verwaltungAmOrt)) wichtigerGrundZurAbweichung

/-! ## Stammkapital und Stammeinlagen (§ 6) -/

/-- **§ 6 Abs 1 Satz 2:** Mindeststammkapital 10 000 Euro, in Cent.
    * @key p6/abs1/satz2 -/
def mindestStammkapital6 : Nat := 1000000

/-- **§ 6 Abs 1 Satz 2:** Mindestbetrag jeder Stammeinlage 70 Euro, in Cent.
    * @key p6/abs1/satz2 -/
def mindestStammeinlage6 : Nat := 7000

/-- Die Währung, auf die ein Nennbetrag lautet. -/
inductive Waehrung6 where
  | euro
  | andereWaehrung
  deriving DecidableEq, Repr

/-- Stammkapital und Stammeinlagen, wie der Vertrag sie bestimmt (Beträge in Cent). `stammeinlagen` hat je Gesellschafter die Liste der von ihm
    übernommenen Stammeinlagen (mehr als eine verbietet § 6 Abs 3 bei der Errichtung). -/
structure Kapital6 where
  /-- Die Währung der Nennbeträge. -/
  waehrung : Waehrung6
  /-- Das Stammkapital in Cent. -/
  stammkapital : Nat
  /-- Je Gesellschafter seine Stammeinlagen in Cent. -/
  stammeinlagen : List (List Nat)
  deriving DecidableEq, Repr

/-- Mängel nach § 6 Abs 1 und 3. -/
inductive Mangel6 where
  /-- Abs 1 Satz 1: nicht auf Euro. -/
  | nichtInEuro
  /-- Abs 1 Satz 2: Stammkapital unter 10 000 Euro. -/
  | stammkapitalUnterMindestbetrag
  /-- Abs 1 Satz 2: Das Stammkapital ist nicht die Summe der Stammeinlagen. -/
  | stammkapitalNichtSummeDerStammeinlagen
  /-- Abs 1 Satz 2: eine Stammeinlage unter 70 Euro. -/
  | stammeinlageUnterMindestbetrag
  /-- Abs 3: ein Gesellschafter übernimmt bei der Errichtung mehrere Stammeinlagen. -/
  | mehrereStammeinlagenBeiErrichtung
  deriving DecidableEq, Repr

/-- Summe einer Liste von Beträgen.
    * Keine Stelle des Gesetzes; Baustein. -/
def summe6 : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe6 xs

/-- **§ 6 Abs 1 und 3:** Die Mängel von Stammkapital und Stammeinlagen: nicht auf Euro (Abs 1 Satz 1), Stammkapital unter 10 000 Euro, Stammkapital
    nicht die Summe der Stammeinlagen (‚besteht aus den Stammeinlagen der einzelnen Gesellschafter‘), eine Stammeinlage unter 70 Euro (Abs 1 Satz 2),
    bei der Errichtung mehrere Stammeinlagen eines Gesellschafters (Abs 3; nach der Errichtung sagt Abs 3 nichts). Verschiedene Beträge sind kein
    Mangel (Abs 2, Satz `verschiedeneBetraege6`).
    * @key p6/abs1/satz1
    * @key p6/abs1/satz2
    * @key p6/abs3 -/
def maengel6 (beiErrichtung : Bool) (k : Kapital6) : List Mangel6 :=
  let alle := k.stammeinlagen.flatten
  (if k.waehrung = .euro then [] else [.nichtInEuro]) ++
  (if mindestStammkapital6 ≤ k.stammkapital then [] else [.stammkapitalUnterMindestbetrag]) ++
  (if k.stammkapital = summe6 alle then [] else [.stammkapitalNichtSummeDerStammeinlagen]) ++
  (if alle.all (fun e => mindestStammeinlage6 ≤ e) then [] else [.stammeinlageUnterMindestbetrag]) ++
  (if beiErrichtung && k.stammeinlagen.any (fun es => 1 < es.length) then [.mehrereStammeinlagenBeiErrichtung] else [])

/-- **§ 6 Abs 4:** Soll einem Gesellschafter die Vergütung für Vermögensgegenstände, die die Gesellschaft übernimmt, auf die Stammeinlage angerechnet
    oder sollen ihm besondere Begünstigungen eingeräumt werden, so sind die Person, der Gegenstand der Übernahme, der Geldwert und die Begünstigungen
    im Vertrag im einzelnen genau und vollständig festzusetzen. Notwendige Bedingung: ohne Anrechnung und Begünstigung ‚nicht geregelt‘; fehlt eine
    nötige Angabe feststehend (Person immer; Gegenstand und Geldwert bei der Anrechnung; die Begünstigungen bei einer Begünstigung), ist die Anrechnung
    bzw. Begünstigung `ausgeschlossen`; sind alle Angaben da, entscheidet die Wertung ‚genau und vollständig‘ (ohne Voreinstellung; OGH RS0122646:
    ein Verweis auf die zum Firmenbuch eingereichten Urkunden kann genügen).
    * @key p6/abs4 -/
def festsetzung6 (anrechnungDerVerguetung besondereBeguenstigung : Bool)
    (personFestgesetzt gegenstandFestgesetzt geldwertFestgesetzt beguenstigungenFestgesetzt : Bool) (genauUndVollstaendig : Wertung) : Ausgang :=
  if !(anrechnungDerVerguetung || besondereBeguenstigung) then .nichtGeregelt
  else
    let angaben := personFestgesetzt && (!anrechnungDerVerguetung || (gegenstandFestgesetzt && geldwertFestgesetzt)) &&
      (!besondereBeguenstigung || beguenstigungenFestgesetzt)
    notwendigeBedingung (Wertung.und (Wertung.ofBool angaben) genauUndVollstaendig)

/-! ## Bareinlagen und die Ausnahmen (§ 6a) -/

/-- Rolle eines Gesellschafters bei der Gründung zur Fortführung eines Unternehmens (§ 6a Abs 2). -/
inductive Rolle6a where
  /-- Der letzte Inhaber (Mitinhaber) des Unternehmens. -/
  | letzterInhaber
  /-- Dessen Ehegatte. -/
  | ehegatte
  /-- Ein eingetragener Partner des Inhabers (vom Text nicht genannt; ob er gleichsteht, ist nicht geprüft). -/
  | eingetragenerPartner
  /-- Ein Kind. -/
  | kind
  /-- Ein Stiefkind. -/
  | stiefkind
  /-- Ein Wahlkind. -/
  | wahlkind
  /-- Ein Schwiegerkind. -/
  | schwiegerkind
  /-- Eine sonstige zum Nachlass des bisherigen Inhabers berufene Person (Abs 2 Satz 2). -/
  | sonstigerNachlassberufener
  /-- Jeder andere Gesellschafter. -/
  | andererGesellschafter
  deriving DecidableEq, Repr

/-- **§ 6a Abs 2 Satz 1 und 2:** Darf ein Gesellschafter dieser Rolle der Gesellschaft angehören? Der letzte Inhaber (Mitinhaber), sein Ehegatte und
    Kinder (Stief-, Wahl- und Schwiegerkinder) `ja`; sonstige zum Nachlass berufene Personen nur, wenn die Gesellschaft erst nach dem Tod des Inhabers
    errichtet wird (Satz 2), sonst `nein`; andere `nein` (‚nur‘). Der eingetragene Partner ist nicht genannt: `offen` (nicht geprüft, ob eine Vorschrift
    außerhalb des GmbHG ihn gleichstellt; kein Umkehrschluss).
    * @key p6a/abs2/satz1
    * @key p6a/abs2/satz2 -/
def rolleZugelassen6a (nachDemTodErrichtet : Bool) (r : Rolle6a) : Wertung :=
  match r with
  | .letzterInhaber | .ehegatte | .kind | .stiefkind | .wahlkind | .schwiegerkind => .ja
  | .sonstigerNachlassberufener => Wertung.ofBool nachDemTodErrichtet
  | .eingetragenerPartner => .offen
  | .andererGesellschafter => .nein

/-- **§ 6a Abs 2 Satz 1 (fünf Jahre):** Besteht das Unternehmen am Tag der Errichtung seit mindestens fünf Jahren? Zählweise: der Jahrestag des Beginns
    (`Datum.plusJahre`, der 29. Februar wird zum 28. Februar; Annahme), an ihm `true`, am Tag davor `false`.
    * @key p6a/abs2/satz1 -/
def fuenfJahre6a (bestehtSeit errichtung : Datum) : Bool :=
  Datum.le (bestehtSeit.plusJahre 5) errichtung

/-- **§ 6a Abs 2 und 3 (Voraussetzungen):** Die Gesellschaft wird zum ausschließlichen Zweck der Fortführung eines seit mindestens fünf Jahren
    bestehenden Unternehmens errichtet (Abs 2), oder zweier oder mehrerer Unternehmen unter denselben Voraussetzungen (Abs 3, sinngemäß: jedes
    Unternehmen seit mindestens fünf Jahren, Annahme), und ihr sollen nur die in Abs 2 bezeichneten Personen als Gesellschafter angehören
    (`rolleZugelassen6a`). Ohne Unternehmen oder ohne Gesellschafter `nein`. Der ausschließliche Zweck ist eine Wertung ohne Voreinstellung.
    * @key p6a/abs2/satz1
    * @key p6a/abs2/satz2
    * @key p6a/abs3 -/
def voraussetzungenAbs2_6a (zweckAusschliesslichFortfuehrung : Wertung) (unternehmenBestehenSeit : List Datum) (errichtung : Datum)
    (gesellschafter : List Rolle6a) (nachDemTodErrichtet : Bool) : Wertung :=
  Wertung.und zweckAusschliesslichFortfuehrung
    (Wertung.und (Wertung.ofBool (!unternehmenBestehenSeit.isEmpty && unternehmenBestehenSeit.all (fun b => fuenfJahre6a b errichtung)
        && !gesellschafter.isEmpty))
      (alleW4 (gesellschafter.map (rolleZugelassen6a nachDemTodErrichtet))))

/-- **§ 6a Abs 1, 2 und 4 (Rechnung):** Ist mindestens die Hälfte des Stammkapitals durch bar zu leistende Stammeinlagen aufgebracht, soweit Abs 1
    anzuwenden ist? Das Stammkapital ist die Summe aus den Bareinlagen `bar`, dem Betrag der Anrechnung des Unternehmens auf die Stammeinlagen der
    bezeichneten Gesellschafter `anrechnungUnternehmen` und den übrigen nicht bar zu leistenden Stammeinlagen `sacheinlagen` (Cent). Greift Abs 2
    (`abs2`), gilt Abs 1 nur für den Teil, der nicht durch die Anrechnung des Unternehmens aufgebracht wird; greift Abs 4 (`abs4`: den aktienrechtlichen
    Vorschriften über die Gründung mit Sacheinlagen entsprochen), ist Abs 1 nicht anzuwenden, ‚soweit‘ Stammeinlagen nicht bar zu leisten sind (Lesart:
    nur für diesen Teil; greift Abs 2 nicht, gehört die Anrechnung des Unternehmens zu diesen Sacheinlagen).
    * @key p6a/abs1
    * @key p6a/abs4 -/
def barAnteilErfuellt6a (abs2 abs4 : Bool) (bar anrechnungUnternehmen sacheinlagen : Nat) : Bool :=
  let stammkapital := bar + anrechnungUnternehmen + sacheinlagen
  let ausgenommenAbs2 := if abs2 then anrechnungUnternehmen else 0
  let ausgenommenAbs4 := if abs4 then sacheinlagen + (if abs2 then 0 else anrechnungUnternehmen) else 0
  decide (stammkapital - ausgenommenAbs2 - ausgenommenAbs4 ≤ 2 * bar)

/-- Die möglichen Werte einer Wertung: `ja` nur `true`, `nein` nur `false`, `offen` beide.
    * Keine Stelle des Gesetzes; Baustein. -/
def kandidaten6a (w : Wertung) : List Bool :=
  match w with
  | .ja => [true]
  | .nein => [false]
  | .offen => [false, true]

/-- **§ 6a Abs 1, 2 bis 4:** Mindestens die Hälfte des Stammkapitals muss durch bar zu leistende Stammeinlagen voll aufgebracht werden, sofern diese
    nicht nach Abs 2 bis 4 niedriger sind. Notwendige Bedingung: erfüllt ‚nicht geregelt‘, feststehend verfehlt `ausgeschlossen`, `offen`, wenn das
    Ergebnis an einer offenen Wertung hängt (die Voraussetzungen des Abs 2 und 3, `voraussetzungenAbs2_6a`, und ob den aktienrechtlichen Vorschriften
    entsprochen wird, Abs 4). Gerechnet über `barAnteilErfuellt6a` für jeden möglichen Wert der offenen Wertungen.
    * @key p6a/abs1
    * @key p6a/abs2/satz1
    * @key p6a/abs3
    * @key p6a/abs4 -/
def barAnteil6a (voraussetzungenAbs2 aktienrechtlichenVorschriftenEntsprochen : Wertung) (bar anrechnungUnternehmen sacheinlagen : Nat) : Ausgang :=
  let rs := (kandidaten6a voraussetzungenAbs2).flatMap fun a =>
    (kandidaten6a aktienrechtlichenVorschriftenEntsprochen).map fun b => barAnteilErfuellt6a a b bar anrechnungUnternehmen sacheinlagen
  if rs.all (· == true) then .nichtGeregelt
  else if rs.all (· == false) then .ausgeschlossen
  else .offen

/-- **§ 6a Abs 4, zweiter Halbsatz:** Im Fall des Abs 4 sind die §§ 20, 24 bis 27, 29 Abs 2 und 4, §§ 39 bis 44 sowie § 25 Abs 4 und 5 AktG 1965
    sinngemäß anzuwenden: `besteht` (sinngemäß anzuwenden) für diese Bestimmungen, wenn der Fall des Abs 4 vorliegt; § 29 nur mit Abs 2 und 4 (ohne
    Absatzangabe oder mit einem anderen Absatz ‚nicht geregelt‘); jede andere Bestimmung und außerhalb des Falls ‚nicht geregelt‘. § 25 Abs 4 und 5
    liegt schon in ‚24 bis 27‘.
    * @key p6a/abs4 -/
def aktgSinngemaess6a (fallDesAbs4 : Bool) (paragraph : Nat) (absatz : Option Nat) : Ausgang :=
  if !fallDesAbs4 then .nichtGeregelt
  else if paragraph = 20 ∨ (24 ≤ paragraph ∧ paragraph ≤ 27) ∨ (39 ≤ paragraph ∧ paragraph ≤ 44) then .besteht
  else if paragraph = 29 ∧ (absatz = some 2 ∨ absatz = some 4) then .besteht
  else .nichtGeregelt

/-! ## Gründerlohn und Gründungskosten (§ 7) -/

/-- Wie eine Belohnung gewährt wird. -/
inductive Gewaehrung7 where
  /-- Aus dem Stammkapital. -/
  | ausDemStammkapital
  /-- Durch Anrechnung auf die Stammeinlage (‚insbesondere‘, ein Fall der Gewährung aus dem Stammkapital). -/
  | anrechnungAufDieStammeinlage
  /-- Auf andere Weise (etwa aus Gewinn oder von Dritten). -/
  | andereWeise
  deriving DecidableEq, Repr

/-- **§ 7 Abs 1:** Eine Belohnung für die Gründung der Gesellschaft oder deren Vorbereitung darf einem Gesellschafter aus dem Stammkapital nicht gewährt
    werden; insbesondere ist ihre Anrechnung auf die Stammeinlage unzulässig. `ausgeschlossen` bei einem Gesellschafter, aus dem Stammkapital oder durch
    Anrechnung, wenn es eine Belohnung für die Gründung oder Vorbereitung ist (Wertung ohne Voreinstellung); auf andere Weise oder an Nichtgesellschafter
    sagt Abs 1 nichts (‚nicht geregelt‘).
    * @key p7/abs1 -/
def gruenderlohn7 (empfaengerIstGesellschafter : Bool) (g : Gewaehrung7) (belohnungFuerGruendungOderVorbereitung : Wertung) : Ausgang :=
  if !empfaengerIstGesellschafter then .nichtGeregelt
  else
    match g with
    | .ausDemStammkapital | .anrechnungAufDieStammeinlage => ausschlussWenn belohnungFuerGruendungOderVorbereitung
    | .andereWeise => .nichtGeregelt

/-- **§ 7 Abs 2:** Ersatz der Kosten der Errichtung kann nur innerhalb des für die Gründungskosten im Vertrag festgesetzten Höchstbetrags begehrt
    werden. Notwendige Bedingung: Ein Ersatz über dem Höchstbetrag ist `ausgeschlossen`, ebenso jeder Ersatz ohne festgesetzten Höchstbetrag (`none`:
    es gibt kein ‚innerhalb‘); innerhalb ‚nicht geregelt‘ (ob die Kosten zu ersetzen sind, sagt Abs 2 nicht).
    * @key p7/abs2 -/
def gruendungskostenersatz7 (hoechstbetrag : Option Nat) (begehrterErsatz : Nat) : Ausgang :=
  match hoechstbetrag with
  | none => .ausgeschlossen
  | some h => if begehrterErsatz ≤ h then .nichtGeregelt else .ausgeschlossen

/-! ## Nebenleistungspflichten und Vinkulierung (§ 8) -/

/-- Die Nebenleistungspflicht eines oder mehrerer Gesellschafter und was der Vertrag über sie bestimmt. -/
structure Nebenleistung8 where
  /-- Wertung: wiederkehrende Leistung (OGH RS0059339: die Übertragung einer Vertretung nicht, eine Dauerleistung nicht). -/
  wiederkehrend : Wertung
  /-- Die Leistung besteht nicht in Geld. -/
  nichtInGeld : Bool
  /-- Wertung: Die Leistung stellt einen Vermögenswert dar. -/
  vermoegenswert : Wertung
  /-- Umfang und Voraussetzung der Leistung sind im Vertrag bestimmt. -/
  umfangUndVoraussetzungBestimmt : Bool
  /-- Für den Verzug ist eine Konventionalstrafe festgesetzt. -/
  konventionalstrafeFestgesetzt : Bool
  /-- Die Konventionalstrafe ist im Vertrag bestimmt (gelesen nur, wenn eine festgesetzt ist). -/
  konventionalstrafeImVertragBestimmt : Bool
  /-- Eine Vergütung durch die Gesellschaft ist vorgesehen. -/
  verguetungVorgesehen : Bool
  /-- Die Grundlagen der Bemessung der Vergütung sind im Vertrag bestimmt. -/
  bemessungsgrundlagenBestimmt : Bool
  /-- Wertung: Die Bestimmungen sind ‚genau‘. -/
  genauBestimmt : Wertung
  /-- Der Vertrag setzt fest, dass die Übertragung von Geschäftsanteilen der Zustimmung der Gesellschaft bedarf (Abs 2). -/
  zustimmungserfordernisFestgesetzt : Bool
  deriving DecidableEq, Repr

/-- Lesart zur Vergütung (§ 8 Abs 1, Wortlautfrage ohne Rechtssatz): Die Grundlagen der Bemessung ‚einer … zu gewährenden Vergütung‘ sind nur zu
    bestimmen, wenn eine Vergütung vorgesehen ist, oder immer (jede Nebenleistung ist zu vergüten). -/
inductive LesartVerguetung8 where
  | nurWennVorgesehen
  | stets
  deriving DecidableEq, Repr

/-- **§ 8 Abs 1 (Tatbestand):** Verpflichten sich Gesellschafter neben den Stammeinlagen zu wiederkehrenden, nicht in Geld bestehenden, aber einen
    Vermögenswert darstellenden Leistungen? Kleene-„und“ der drei Merkmale.
    * @key p8/abs1 -/
def nebenleistungspflicht8 (n : Nebenleistung8) : Wertung :=
  Wertung.und n.wiederkehrend (Wertung.und (Wertung.ofBool n.nichtInGeld) n.vermoegenswert)

/-- Eine Anforderung, die nur gilt, wenn der Tatbestand `t` vorliegt: `nein` ‚nicht geregelt‘, `ja` notwendige Bedingung, bei offenem Tatbestand
    ‚nicht geregelt‘, wenn die Anforderung feststehend erfüllt ist, sonst `offen` (feststehend schlägt offen).
    * Keine Stelle des Gesetzes; Baustein für § 8. -/
def anforderungBeiTatbestand8 (t erfuellt : Wertung) : Ausgang :=
  match t with
  | .nein => .nichtGeregelt
  | .ja => notwendigeBedingung erfuellt
  | .offen => if erfuellt = .ja then .nichtGeregelt else .offen

/-- **§ 8 Abs 1 (eine Lesart der Vergütung):** Liegt der Tatbestand vor, sind Umfang und Voraussetzung der Leistung, für den Verzug allenfalls
    festgesetzte Konventionalstrafen und die Grundlagen der Bemessung einer Vergütung im Vertrag genau zu bestimmen. Notwendige Bedingung über
    `anforderungBeiTatbestand8`; ‚genau‘ ist eine Wertung ohne Voreinstellung.
    * @key p8/abs1 -/
def nebenleistungsbestimmungNach8 (l : LesartVerguetung8) (n : Nebenleistung8) : Ausgang :=
  let verguetung :=
    match l with
    | .nurWennVorgesehen => !n.verguetungVorgesehen || n.bemessungsgrundlagenBestimmt
    | .stets => n.bemessungsgrundlagenBestimmt
  let angaben := n.umfangUndVoraussetzungBestimmt && (!n.konventionalstrafeFestgesetzt || n.konventionalstrafeImVertragBestimmt) && verguetung
  anforderungBeiTatbestand8 (nebenleistungspflicht8 n) (Wertung.und (Wertung.ofBool angaben) n.genauBestimmt)

/-- **§ 8 Abs 1 (offene Lesart der Vergütung):** Stimmen beide Lesarten (`LesartVerguetung8`) überein, ihr Ergebnis, sonst `offen` (nur wenn keine
    Vergütung vorgesehen ist und keine Bemessungsgrundlagen bestimmt sind).
    * @key p8/abs1 -/
def nebenleistungsbestimmung8 (n : Nebenleistung8) : Ausgang :=
  let a := nebenleistungsbestimmungNach8 .nurWennVorgesehen n
  let b := nebenleistungsbestimmungNach8 .stets n
  if a = b then a else .offen

/-- **§ 8 Abs 2:** Daselbst (im Vertrag, im Fall des Abs 1; Annahme zum Bezug von ‚daselbst‘) ist auch festzusetzen, dass die Übertragung von
    Geschäftsanteilen der Zustimmung der Gesellschaft bedarf. Notwendige Bedingung, nur wenn der Tatbestand des Abs 1 vorliegt
    (`anforderungBeiTatbestand8`).
    * @key p8/abs2 -/
def vinkulierung8 (n : Nebenleistung8) : Ausgang :=
  anforderungBeiTatbestand8 (nebenleistungspflicht8 n) (Wertung.ofBool n.zustimmungserfordernisFestgesetzt)

/-! ## Sätze: § 4 -/

/-- Ein Vertrag zweier Gesellschafter mit allem Mindestinhalt.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def beispielInhalt4 : Inhalt4 :=
  { firmaBestimmt := .ja, sitzBestimmt := .ja, gegenstandBestimmt := .ja, stammkapitalBestimmt := .ja, stammeinlagenBestimmt := [.ja, .ja] }

/-- § 4 Abs 1: Der Beispielvertrag erfüllt den Mindestinhalt; fehlt der Gegenstand, nicht; bleibt der Sitz offen, offen. Mit nur einem Gesellschafter
    passt der Vertrag nicht zur Grundlage (§ 3 Abs 2: dann die Errichtungserklärung), die Erklärung mit einer Stammeinlage schon. Fehlt eine
    Stammeinlage, nicht erfüllt, nach dem Wortlaut auch bei einer Neufassung nach voller Einzahlung; nach RS0059777 dann erfüllt. -/
theorem mindestinhalt4_beispiele :
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false beispielInhalt4 = .ja ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with gegenstandBestimmt := .nein } = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with firmaBestimmt := .nein } = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with stammkapitalBestimmt := .nein } = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with sitzBestimmt := .offen } = .offen ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with stammeinlagenBestimmt := [.ja] } = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .errichtungserklaerung false { beispielInhalt4 with stammeinlagenBestimmt := [.ja] } = .ja ∧
    mindestinhaltErfuellt4 .wortlaut .errichtungserklaerung false beispielInhalt4 = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with stammeinlagenBestimmt := [.ja, .nein] } = .nein ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag false { beispielInhalt4 with stammeinlagenBestimmt := [.ja, .offen] } = .offen ∧
    mindestinhaltErfuellt4 .wortlaut .gesellschaftsvertrag true { beispielInhalt4 with stammeinlagenBestimmt := [.ja, .nein] } = .nein ∧
    mindestinhaltErfuellt4 .rechtssatzRS0059777 .gesellschaftsvertrag true { beispielInhalt4 with stammeinlagenBestimmt := [.ja, .nein] } = .ja ∧
    mindestinhaltErfuellt4 .rechtssatzRS0059777 .gesellschaftsvertrag false { beispielInhalt4 with stammeinlagenBestimmt := [.ja, .nein] } = .nein ∧
    mindestinhaltErfuellt4 .rechtssatzRS0059777 .gesellschaftsvertrag true { beispielInhalt4 with gegenstandBestimmt := .nein } = .nein := by decide

/-- § 3 Abs 2 Satz 2 mit § 4 Abs 1, für alle Eingaben: Sinngemäß angewandt verlangt die Errichtungserklärung mit einer Stammeinlage dasselbe wie ein
    Vertrag zweier Gesellschafter mit gleich bestimmten Stammeinlagen; ‚jeder Gesellschafter‘ ist bei der Erklärung der eine. -/
theorem mindestinhalt4_sinngemaess (l : LesartNeufassung4) (b : Bool) (f s g k w : Wertung) :
    mindestinhaltErfuellt4 l .errichtungserklaerung b ⟨f, s, g, k, [w]⟩ = mindestinhaltErfuellt4 l .gesellschaftsvertrag b ⟨f, s, g, k, [w, w]⟩ := by
  cases l <;> cases b <;> cases w <;> rfl

/-- § 4 Abs 2: Eine dem GmbHG widersprechende Bestimmung ist unzulässig und ohne rechtliche Wirkung; sonst sagt Abs 2 nichts; offen bleibt offen. -/
theorem widerspruch4_beispiele :
    bestimmungWiderDasGesetz4 .ja = .ausgeschlossen ∧ bestimmungWiderDasGesetz4 .nein = .nichtGeregelt ∧
    bestimmungWiderDasGesetz4 .offen = .offen := by decide

/-- § 4 Abs 3: Notariatsakt (auch elektronisch) erfüllt das Formerfordernis, eine andere Form nicht. Der Vorvertrag: nach dem Wortlaut ‚nicht
    geregelt‘, nach RS0059756 wie der Vertrag. Bevollmächtigte: besondere, beglaubigte Vollmacht nötig (der Anschluss ist Ordnungsvorschrift); fehlt eines, ist die
    Unterzeichnung durch sie ausgeschlossen; offen bleibt offen. -/
theorem form4_beispiele :
    formErfordernis4 .wortlaut .gesellschaftsvertrag .notariatsakt = .nichtGeregelt ∧
    formErfordernis4 .wortlaut .gesellschaftsvertrag .elektronischerNotariatsakt = .nichtGeregelt ∧
    formErfordernis4 .wortlaut .gesellschaftsvertrag .andereForm = .ausgeschlossen ∧
    formErfordernis4 .rechtssatzRS0059756 .gesellschaftsvertrag .andereForm = .ausgeschlossen ∧
    formErfordernis4 .wortlaut .vorvertrag .andereForm = .nichtGeregelt ∧
    formErfordernis4 .rechtssatzRS0059756 .vorvertrag .andereForm = .ausgeschlossen ∧
    formErfordernis4 .rechtssatzRS0059756 .vorvertrag .notariatsakt = .nichtGeregelt ∧
    vollmacht4 true .ja true = .nichtGeregelt ∧ vollmacht4 true .nein true = .ausgeschlossen ∧
    vollmacht4 true .ja false = .ausgeschlossen ∧ vollmacht4 true .offen true = .offen ∧
    vollmacht4 true .offen false = .ausgeschlossen ∧ vollmacht4 false .nein false = .nichtGeregelt := by decide

/-! ## Sätze: § 5 -/

/-- § 5 Abs 1: ausgeschrieben genügt, kein Zusatz nicht, eine Abkürzung nach der Wertung. -/
theorem firma5_beispiele :
    rechtsformzusatz5 ⟨.ausgeschrieben, .nein, false⟩ = .nichtGeregelt ∧ rechtsformzusatz5 ⟨.keiner, .ja, false⟩ = .ausgeschlossen ∧
    rechtsformzusatz5 ⟨.abgekuerzt, .ja, false⟩ = .nichtGeregelt ∧ rechtsformzusatz5 ⟨.abgekuerzt, .nein, false⟩ = .ausgeschlossen ∧
    rechtsformzusatz5 ⟨.abgekuerzt, .offen, false⟩ = .offen := by decide

/-- § 5 Abs 1 für alle Firmen: Die Fortführung nach § 22 UGB oder anderen Vorschriften ändert nichts („auch wenn sie … fortgeführt wird“). -/
theorem firma5_fortfuehrung_unerheblich (f : Firma5) :
    rechtsformzusatz5 { f with fortgefuehrt := true } = rechtsformzusatz5 { f with fortgefuehrt := false } := rfl

/-- § 5 Abs 2: Eine Anknüpfung genügt (Betrieb, Geschäftsleitung oder Verwaltung); ohne sie genügt ein wichtiger Grund; ohne beides nicht; offen bleibt
    offen. -/
theorem sitz5_beispiele :
    sitzbestimmungGenuegt5 .ja .nein .nein .nein = .ja ∧ sitzbestimmungGenuegt5 .nein .ja .nein .nein = .ja ∧
    sitzbestimmungGenuegt5 .nein .nein .ja .nein = .ja ∧ sitzbestimmungGenuegt5 .nein .nein .nein .ja = .ja ∧
    sitzbestimmungGenuegt5 .nein .nein .nein .nein = .nein ∧ sitzbestimmungGenuegt5 .nein .nein .nein .offen = .offen ∧
    sitzbestimmungGenuegt5 .offen .nein .nein .nein = .offen ∧ sitzbestimmungGenuegt5 .offen .nein .nein .ja = .ja := by decide

/-! ## Sätze: § 6 -/

/-- § 6 Abs 1 Satz 2, Grenzen: 10 000 Euro Stammkapital genügen, ein Cent weniger nicht; 70 Euro Stammeinlage genügen, ein Cent weniger nicht. -/
theorem kapital6_grenzen :
    maengel6 true ⟨.euro, 1000000, [[993000], [7000]]⟩ = [] ∧
    maengel6 true ⟨.euro, 999999, [[992999], [7000]]⟩ = [.stammkapitalUnterMindestbetrag] ∧
    maengel6 true ⟨.euro, 1000000, [[993001], [6999]]⟩ = [.stammeinlageUnterMindestbetrag] ∧
    maengel6 true ⟨.andereWaehrung, 1000000, [[1000000]]⟩ = [.nichtInEuro] ∧
    maengel6 true ⟨.euro, 1000000, [[500000], [400000]]⟩ = [.stammkapitalNichtSummeDerStammeinlagen] := by decide

/-- § 6 Abs 2: Der Betrag der Stammeinlage kann für die einzelnen Gesellschafter verschieden bestimmt werden; verschiedene Beträge (9 930 und 70 Euro)
    ergeben keinen Mangel.
    * @key p6/abs2 -/
theorem verschiedeneBetraege6 : maengel6 true ⟨.euro, 1000000, [[993000], [7000]]⟩ = [] := by decide

/-- § 6 Abs 3: Bei der Errichtung darf kein Gesellschafter mehrere Stammeinlagen übernehmen; nach der Errichtung sagt Abs 3 nichts. -/
theorem mehrere6_beispiele :
    maengel6 true ⟨.euro, 1000000, [[500000, 250000], [250000]]⟩ = [.mehrereStammeinlagenBeiErrichtung] ∧
    maengel6 false ⟨.euro, 1000000, [[500000, 250000], [250000]]⟩ = [] := by decide

/-- § 6 Abs 1 und `GmbHG.Gruendung`: Die Mindestbeträge sind dieselben (ausgewiesen: beide Definitionen nennen dieselbe Zahl). -/
theorem mindestbetraege6_wie_gruendung :
    mindestStammkapital6 = Gruendung.mindestStammkapital ∧ mindestStammeinlage6 = Gruendung.mindestStammeinlage := ⟨rfl, rfl⟩

/-- Die Einlagen aus `GmbHG.Gruendung` als `Kapital6`: Euro, Stammkapital die Summe, je Gesellschafter eine Stammeinlage.
    * Keine Stelle des Gesetzes; Baustein für den Vergleich mit `GmbHG.Gruendung`. -/
def ausGruendung6 (es : List Gruendung.Einlage) : Kapital6 :=
  ⟨.euro, Gruendung.stammkapital es, es.map fun e => [e.stammeinlage]⟩

theorem summe6_ausGruendung (es : List Gruendung.Einlage) :
    summe6 (es.map fun e => [e.stammeinlage]).flatten = Gruendung.stammkapital es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [List.map_cons, List.flatten_cons, List.singleton_append, summe6]
    simp only [Gruendung.stammkapital, Gruendung.summe] at ih ⊢
    omega

theorem stammeinlagen6_ausGruendung (es : List Gruendung.Einlage) :
    ((es.map fun e => [e.stammeinlage]).flatten.all fun e => mindestStammeinlage6 ≤ e) =
      Gruendung.stammeinlagenOk Gruendung.mindestStammeinlage es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [List.map_cons, List.flatten_cons, List.singleton_append, List.all_cons, Gruendung.stammeinlagenOk] at ih ⊢
    rw [ih]
    rfl

theorem einzeln6_ausGruendung (es : List Gruendung.Einlage) :
    ((es.map fun e => [e.stammeinlage]).any fun l => 1 < l.length) = false := by
  induction es with
  | nil => rfl
  | cons e es ih => simp only [List.map_cons, List.any_cons, List.length_singleton]; simp at ih ⊢

/-- § 6 Abs 1 Satz 2 und `GmbHG.Gruendung`, für alle Einlagenlisten: Die Prüfung dieses Moduls meldet genau dann keinen Mangel des Stammkapitals und
    der Stammeinlagen, wenn `Gruendung.stammkapitalOk` und `Gruendung.stammeinlagenOk` mit 70 Euro zutreffen (Konsistenz der beiden Modelle). -/
theorem kapital6_wie_gruendung (es : List Gruendung.Einlage) :
    maengel6 true (ausGruendung6 es) =
      (if Gruendung.stammkapitalOk es then [] else [.stammkapitalUnterMindestbetrag]) ++
      (if Gruendung.stammeinlagenOk Gruendung.mindestStammeinlage es then [] else [.stammeinlageUnterMindestbetrag]) := by
  simp only [maengel6, ausGruendung6, summe6_ausGruendung, stammeinlagen6_ausGruendung, einzeln6_ausGruendung,
    Gruendung.stammkapitalOk, mindestStammkapital6, Gruendung.mindestStammkapital]
  by_cases h : 1000000 ≤ Gruendung.stammkapital es <;> simp [h]

/-- § 6 Abs 4: Ohne Anrechnung und Begünstigung ‚nicht geregelt‘; mit allen Angaben und genau und vollständig erfüllt; fehlt der Geldwert, ist die
    Anrechnung ausgeschlossen; bei einer Begünstigung sind Gegenstand und Geldwert nicht verlangt, wohl die Begünstigungen; offen bleibt offen. -/
theorem festsetzung6_beispiele :
    festsetzung6 false false false false false false .nein = .nichtGeregelt ∧
    festsetzung6 true false true true true false .ja = .nichtGeregelt ∧
    festsetzung6 true false true true false false .ja = .ausgeschlossen ∧
    festsetzung6 true false true false true false .ja = .ausgeschlossen ∧
    festsetzung6 true false false true true false .ja = .ausgeschlossen ∧
    festsetzung6 false true true false false true .ja = .nichtGeregelt ∧
    festsetzung6 false true true false false false .ja = .ausgeschlossen ∧
    festsetzung6 true true true true true false .ja = .ausgeschlossen ∧
    festsetzung6 true false true true true false .nein = .ausgeschlossen ∧
    festsetzung6 true false true true true false .offen = .offen ∧
    festsetzung6 true false true true false false .offen = .ausgeschlossen := by decide

/-! ## Sätze: § 6a -/

/-- § 6a Abs 2, fünf Jahre an der Grenze: Beginn 1. 3. 2021, Errichtung am 1. 3. 2026 `true`, am 28. 2. 2026 `false`; Beginn 29. 2. 2020: Jahrestag
    28. 2. 2025 (Klemmregel), am 27. 2. 2025 `false`. -/
theorem fuenfJahre6a_grenze :
    fuenfJahre6a ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ fuenfJahre6a ⟨2021, 3, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    fuenfJahre6a ⟨2020, 2, 29⟩ ⟨2025, 2, 28⟩ = true ∧ fuenfJahre6a ⟨2020, 2, 29⟩ ⟨2025, 2, 27⟩ = false := by decide

/-- § 6a Abs 2 und 3: Inhaber, Ehegatte und Kinder: ja; ein anderer Gesellschafter: nein; sonstige Nachlassberufene nur bei Errichtung nach dem Tod;
    der eingetragene Partner offen. Zwei Unternehmen (Abs 3): beide müssen fünf Jahre bestehen. Ohne ausschließlichen Zweck nein. -/
theorem abs2_6a_beispiele :
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber, .ehegatte, .kind, .stiefkind, .wahlkind, .schwiegerkind] false = .ja ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber, .andererGesellschafter] false = .nein ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.ehegatte, .sonstigerNachlassberufener] true = .ja ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.ehegatte, .sonstigerNachlassberufener] false = .nein ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber, .eingetragenerPartner] false = .offen ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.eingetragenerPartner, .andererGesellschafter] false = .nein ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩, ⟨2021, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber] false = .ja ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩, ⟨2021, 1, 2⟩] ⟨2026, 1, 1⟩ [.letzterInhaber] false = .nein ∧
    voraussetzungenAbs2_6a .ja [] ⟨2026, 1, 1⟩ [.letzterInhaber] false = .nein ∧
    voraussetzungenAbs2_6a .ja [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [] false = .nein ∧
    voraussetzungenAbs2_6a .nein [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber] false = .nein ∧
    voraussetzungenAbs2_6a .offen [⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ [.letzterInhaber] false = .offen := by decide

/-- § 6a Abs 1, 2 und 4 an der Grenze (Cent): Ohne Ausnahme genügen 5 000 Euro bar bei 10 000 Euro Stammkapital, ein Cent weniger nicht. Mit Abs 2
    (Unternehmen 6 000 Euro angerechnet) gilt Abs 1 nur für die übrigen 4 000 Euro: 2 000 Euro bar genügen, ein Cent weniger nicht; ohne Abs 2 wären
    5 000 Euro nötig. Mit Abs 4 sind die Sacheinlagen ausgenommen: auch 1 Euro bar genügt. Offene Voraussetzungen: offen, außer das Ergebnis steht in
    jedem Fall fest. -/
theorem barAnteil6a_beispiele :
    barAnteil6a .nein .nein 500000 0 500000 = .nichtGeregelt ∧ barAnteil6a .nein .nein 499999 0 500001 = .ausgeschlossen ∧
    barAnteil6a .ja .nein 200000 600000 200000 = .nichtGeregelt ∧ barAnteil6a .ja .nein 199999 600000 200001 = .ausgeschlossen ∧
    barAnteil6a .nein .nein 200000 600000 200000 = .ausgeschlossen ∧
    barAnteil6a .nein .ja 100 0 999900 = .nichtGeregelt ∧ barAnteil6a .nein .nein 100 0 999900 = .ausgeschlossen ∧
    barAnteil6a .nein .ja 100 600000 399900 = .nichtGeregelt ∧
    barAnteil6a .ja .ja 0 600000 400000 = .nichtGeregelt ∧ barAnteil6a .ja .nein 0 600000 400000 = .ausgeschlossen ∧
    barAnteil6a .offen .nein 200000 600000 200000 = .offen ∧ barAnteil6a .nein .offen 100 0 999900 = .offen ∧
    barAnteil6a .offen .offen 500000 0 500000 = .nichtGeregelt ∧ barAnteil6a .offen .nein 100 600000 399900 = .ausgeschlossen := by decide

/-- § 6a Abs 4 für alle Beträge: Gelten Abs 2 und Abs 4 (alle nicht bar zu leistenden Stammeinlagen ausgenommen), ist die Rechnung des Abs 1 immer
    erfüllt; ebenso mit Abs 4 allein. Das ist die Wirkung, die `GmbHG.Gruendung` der Ausnahme `ausnahme6a` im Fall des Abs 4 (`anrechnungUnternehmen6a = none`) gibt. -/
theorem barAnteil6a_abs4_immer (bar anr sach : Nat) :
    barAnteilErfuellt6a true true bar anr sach = true ∧ barAnteilErfuellt6a false true bar anr sach = true := by
  simp only [barAnteilErfuellt6a, ↓reduceIte, Bool.false_eq_true, decide_eq_true_eq]
  constructor <;> omega

theorem stammkapital_bar_sach6a (es : List Gruendung.Einlage) :
    Gruendung.stammkapital es = Gruendung.summe Gruendung.Einlage.bar es + Gruendung.summe Gruendung.Einlage.sach es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [Gruendung.stammkapital, Gruendung.summe, Gruendung.Einlage.stammeinlage] at ih ⊢
    omega

/-- § 6a Abs 1 und `GmbHG.Gruendung`, für alle Einlagenlisten: Ohne Ausnahme stimmt die Rechnung dieses Moduls mit `Gruendung.barAnteilOk` überein
    (Konsistenz: Stammkapital mindestens zur Hälfte bar). -/
theorem barAnteil6a_wie_gruendung (es : List Gruendung.Einlage) :
    Gruendung.barAnteilOk false es =
      barAnteilErfuellt6a false false (Gruendung.summe Gruendung.Einlage.bar es) 0 (Gruendung.summe Gruendung.Einlage.sach es) := by
  simp only [Gruendung.barAnteilOk, barAnteilErfuellt6a, stammkapital_bar_sach6a, Bool.false_eq_true, ↓reduceIte,
    Nat.sub_zero, Nat.add_zero]

/-- § 6a Abs 2 und `GmbHG.Gruendung`, für alle Einlagenlisten und jeden Betrag der Anrechnung des Unternehmens, der in den nicht bar zu leistenden
    Stammeinlagen liegt: Die Rechnung dieses Moduls (Abs 2, ohne Abs 4) und `Gruendung.barAnteilOk` mit `some a` stimmen überein. -/
theorem barAnteil6a_abs2_wie_gruendung (es : List Gruendung.Einlage) (a : Nat) (h : a ≤ Gruendung.summe Gruendung.Einlage.sach es) :
    Gruendung.barAnteilOk true es (some a) =
      barAnteilErfuellt6a true false (Gruendung.summe Gruendung.Einlage.bar es) a (Gruendung.summe Gruendung.Einlage.sach es - a) := by
  simp only [Gruendung.barAnteilOk, barAnteilErfuellt6a, stammkapital_bar_sach6a, ↓reduceIte, Bool.false_eq_true]
  rw [Bool.eq_iff_iff]
  simp only [decide_eq_true_eq]
  omega

/-- § 6a Abs 4 und `GmbHG.Gruendung`, für alle Einlagenlisten: Im Fall des Abs 4 (`none`) ist Abs 1 in beiden Modulen erfüllt. -/
theorem barAnteil6a_abs4_wie_gruendung (es : List Gruendung.Einlage) :
    Gruendung.barAnteilOk true es none =
      barAnteilErfuellt6a false true (Gruendung.summe Gruendung.Einlage.bar es) 0 (Gruendung.summe Gruendung.Einlage.sach es) := by
  rw [(barAnteil6a_abs4_immer _ _ _).2]
  rfl

/-- § 6a Abs 2 am Beispiel, in beiden Modulen: Ein Unternehmen von 5 000 Euro nach Abs 2 und eine weitere Sacheinlage von 5 000 Euro ohne Gründung
    nach Aktienrecht, nichts bar: Abs 1 gilt für die übrigen 5 000 Euro, die Hälfte davon fehlt bar (`Gruendung`: Mangel, hier `ausgeschlossen`). -/
theorem abs2_6a_gruendung_beispiel :
    Gruendung.barAnteilOk true [{ bar := 0, sach := 1000000 }] (some 500000) = false ∧
    barAnteil6a .ja .nein 0 500000 500000 = .ausgeschlossen := by decide

/-- § 6a Abs 4, Verweis auf das AktG an den Grenzen: § 20, §§ 24 bis 27, § 29 Abs 2 und 4, §§ 39 bis 44 sinngemäß; § 19, § 21, § 23, § 28, § 38, § 45
    und § 29 Abs 1, 3, 5 oder ohne Absatz nicht; außerhalb des Falls des Abs 4 nichts. -/
theorem aktg6a_grenzen :
    aktgSinngemaess6a true 20 none = .besteht ∧ aktgSinngemaess6a true 19 none = .nichtGeregelt ∧ aktgSinngemaess6a true 21 none = .nichtGeregelt ∧
    aktgSinngemaess6a true 23 none = .nichtGeregelt ∧ aktgSinngemaess6a true 24 none = .besteht ∧ aktgSinngemaess6a true 25 (some 4) = .besteht ∧
    aktgSinngemaess6a true 27 none = .besteht ∧ aktgSinngemaess6a true 28 none = .nichtGeregelt ∧
    aktgSinngemaess6a true 29 (some 2) = .besteht ∧ aktgSinngemaess6a true 29 (some 4) = .besteht ∧
    aktgSinngemaess6a true 29 (some 1) = .nichtGeregelt ∧ aktgSinngemaess6a true 29 (some 3) = .nichtGeregelt ∧
    aktgSinngemaess6a true 29 (some 5) = .nichtGeregelt ∧ aktgSinngemaess6a true 29 none = .nichtGeregelt ∧
    aktgSinngemaess6a true 38 none = .nichtGeregelt ∧ aktgSinngemaess6a true 39 none = .besteht ∧
    aktgSinngemaess6a true 44 none = .besteht ∧ aktgSinngemaess6a true 45 none = .nichtGeregelt ∧
    aktgSinngemaess6a false 20 none = .nichtGeregelt := by decide

/-! ## Sätze: §§ 7 und 8 -/

/-- § 7 Abs 1: Belohnung aus dem Stammkapital oder durch Anrechnung an einen Gesellschafter ausgeschlossen; auf andere Weise oder an einen
    Nichtgesellschafter ‚nicht geregelt‘; keine Belohnung ‚nicht geregelt‘; offen bleibt offen. -/
theorem gruenderlohn7_beispiele :
    gruenderlohn7 true .ausDemStammkapital .ja = .ausgeschlossen ∧ gruenderlohn7 true .anrechnungAufDieStammeinlage .ja = .ausgeschlossen ∧
    gruenderlohn7 true .andereWeise .ja = .nichtGeregelt ∧ gruenderlohn7 false .ausDemStammkapital .ja = .nichtGeregelt ∧
    gruenderlohn7 true .ausDemStammkapital .nein = .nichtGeregelt ∧ gruenderlohn7 true .anrechnungAufDieStammeinlage .offen = .offen := by decide

/-- § 7 Abs 2 an der Grenze: Höchstbetrag 2 000 Euro: 2 000 Euro Ersatz ‚nicht geregelt‘ (innerhalb), ein Cent mehr ausgeschlossen; ohne festgesetzten
    Höchstbetrag ist jeder Ersatz ausgeschlossen. -/
theorem gruendungskosten7_grenze :
    gruendungskostenersatz7 (some 200000) 200000 = .nichtGeregelt ∧ gruendungskostenersatz7 (some 200000) 200001 = .ausgeschlossen ∧
    gruendungskostenersatz7 none 1 = .ausgeschlossen ∧ gruendungskostenersatz7 (some 0) 0 = .nichtGeregelt := by decide

/-- Eine Nebenleistungspflicht mit allen Bestimmungen.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def beispielNebenleistung8 : Nebenleistung8 :=
  { wiederkehrend := .ja, nichtInGeld := true, vermoegenswert := .ja, umfangUndVoraussetzungBestimmt := true,
    konventionalstrafeFestgesetzt := true, konventionalstrafeImVertragBestimmt := true, verguetungVorgesehen := true,
    bemessungsgrundlagenBestimmt := true, genauBestimmt := .ja, zustimmungserfordernisFestgesetzt := true }

/-- § 8: Alles bestimmt: erfüllt; fehlt der Umfang oder die bestimmte Konventionalstrafe, ausgeschlossen; ohne Konventionalstrafe keine
    Bestimmung nötig; eine Geldleistung oder eine nicht wiederkehrende Leistung (RS0059339) fällt nicht unter Abs 1. Ohne Vergütung und ohne
    Bemessungsgrundlagen gehen die Lesarten auseinander (offen). Abs 2: Fehlt das Zustimmungserfordernis bei einer Nebenleistungspflicht,
    ausgeschlossen; ohne Nebenleistungspflicht ‚nicht geregelt‘; bei offenem Tatbestand offen, außer das Erfordernis ist festgesetzt. -/
theorem nebenleistung8_beispiele :
    nebenleistungsbestimmung8 beispielNebenleistung8 = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with umfangUndVoraussetzungBestimmt := false } = .ausgeschlossen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with konventionalstrafeImVertragBestimmt := false } = .ausgeschlossen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with konventionalstrafeFestgesetzt := false, konventionalstrafeImVertragBestimmt := false } = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with nichtInGeld := false, umfangUndVoraussetzungBestimmt := false } = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with wiederkehrend := .nein, umfangUndVoraussetzungBestimmt := false } = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with vermoegenswert := .nein, umfangUndVoraussetzungBestimmt := false } = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with wiederkehrend := .offen, umfangUndVoraussetzungBestimmt := false } = .offen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with wiederkehrend := .offen } = .nichtGeregelt ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with genauBestimmt := .offen } = .offen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with genauBestimmt := .nein } = .ausgeschlossen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with bemessungsgrundlagenBestimmt := false } = .ausgeschlossen ∧
    nebenleistungsbestimmungNach8 .nurWennVorgesehen
      { beispielNebenleistung8 with verguetungVorgesehen := false, bemessungsgrundlagenBestimmt := false } = .nichtGeregelt ∧
    nebenleistungsbestimmungNach8 .stets
      { beispielNebenleistung8 with verguetungVorgesehen := false, bemessungsgrundlagenBestimmt := false } = .ausgeschlossen ∧
    nebenleistungsbestimmung8 { beispielNebenleistung8 with verguetungVorgesehen := false, bemessungsgrundlagenBestimmt := false } = .offen ∧
    vinkulierung8 beispielNebenleistung8 = .nichtGeregelt ∧
    vinkulierung8 { beispielNebenleistung8 with zustimmungserfordernisFestgesetzt := false } = .ausgeschlossen ∧
    vinkulierung8 { beispielNebenleistung8 with zustimmungserfordernisFestgesetzt := false, nichtInGeld := false } = .nichtGeregelt ∧
    vinkulierung8 { beispielNebenleistung8 with zustimmungserfordernisFestgesetzt := false, wiederkehrend := .offen } = .offen ∧
    vinkulierung8 { beispielNebenleistung8 with wiederkehrend := .offen } = .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.Gesellschaftsvertrag4
