import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ABGB.SachenBeweglichkeit
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.EO.Vollzugsort25b
import AustrianLawLean.EO.Pfaendung253

/-!
# Zwangsversteigerung: Schätzung, Bekanntgabe des Schätzwerts, Versteigerungsbedingungen und Zubehör (§§ 140 bis 147 EO)

Das Modul erfasst die Schätzung der zu versteigernden Liegenschaft: ihre Anordnung und die Sollfrist von drei Wochen, die Unterlagen und das Zubehör (§ 140); die besonderen Sachverständigen, die Beteiligten der Befundaufnahme, das Öffnen der Türen, den Inhalt des Gutachtens und die Haftung des Sachverständigen (§ 141); das Unterbleiben der Schätzung binnen zwei Jahren (§ 142); den Umfang der Schätzung (§ 143); die Bekanntgabe des Schätzwerts, die Einwendungen und die Erklärung des Energieversorgers (§ 144); die Ergänzung des Gutachtens (§ 145); die Änderung der gesetzlichen Versteigerungsbedingungen und die Fristen der Anträge (§ 146); die Feststellung der Zubehöreigenschaft gepfändeter Sachen (§ 147).

Der Grundtyp der Zwangsversteigerung und der Verweis des § 238 kommen aus `EO.Versteigerung133` (`Versteigerung133.Einleitung133`, `Versteigerung133.liegenschaft238`), das Exekutionsobjekt aus `Zwangsverwaltung97` (`Zwangsverwaltung97.Gegenstand97`). Das Zubehör rechnet über `ABGB.SachenBeweglichkeit.istZugehoer294` und `ABGB.SachenBeweglichkeit.keinZugehoer297a`, die Fristen der Einwendungen, der Erklärung und der Anträge über `Saeumnis55a.fristEnde56` und `Saeumnis55a.fristVersaeumt56`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 140 (`NOR40233695`), § 141 (`NOR40234065`), § 142 (`NOR40234066`), § 143 (`NOR40233696`), § 144 (`NOR40096451`), § 145 (`NOR40009515`), § 146 (`NOR40163859`), § 147 (`NOR40233697`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet): § 136 EO (gleiche Gesetzesnummer, `NOR40009505`, abgebildet in `EO.Versteigerung133`), § 26 EO (gleiche Gesetzesnummer, `NOR40233541`, abgebildet in `EO.Vollzugsort25b`), § 26a EO (gleiche Gesetzesnummer, `NOR40096247`, abgebildet in `EO.Vollzugsort25b`), § 56 EO (gleiche Gesetzesnummer, `NOR40237076`, abgebildet in `EO.Saeumnis55a`), § 238 EO (gleiche Gesetzesnummer, `NOR40233749`); §§ 294 und 297a ABGB (Gesetzesnummer 10001622, `NOR12018019`, `NOR40120163`, abgebildet in `ABGB.SachenBeweglichkeit`), § 1299 ABGB (Gesetzesnummer 10001622, `NOR12019041`), das Liegenschaftsbewertungsgesetz (nicht abgebildet).

Zitate:
* **§ 140 EO:**
  * § 140 Abs 1: „Das Exekutionsgericht hat die Schätzung der zu versteigernden Liegenschaft anzuordnen; die Schätzung soll nicht vor Ablauf von drei Wochen seit der Bewilligung der Versteigerung vorgenommen werden.“
  * § 140 Abs 2 Satz 1: „Der Sachverständige hat die für die Schätzung benötigten Unterlagen anderer Behörden, die sich auf die zu versteigernde Liegenschaft beziehen, insbesondere über den Einheitswert, den Grundsteuermessbetrag und (Abgaben)bescheide mit dinglicher Wirkung sowie einen Baubescheid beizuschaffen.“
  * § 140 Abs 2 Satz 2: „Der Verpflichtete hat dem Sachverständigen alle dazu nötigen Unterlagen zu übergeben und alle erforderlichen Aufklärungen zu erteilen.“
  * § 140 Abs 2 Satz 3: „Die Behörden sind zur Überlassung der Unterlagen verpflichtet.“
  * § 140 Abs 3 Satz 1: „Zugleich mit der Schätzung ist das auf der Liegenschaft befindliche Zubehör derselben (§§ 294 bis 297a ABGB) zu Gunsten der vollstreckbaren Forderung des betreibenden Gläubigers zu beschreiben und zu schätzen.“
  * § 140 Abs 3 Satz 2: „Für die Beschreibung des Liegenschaftszubehörs haben das Gericht § 257 und der Sachverständige §§ 253 und 254 Abs. 2 sinngemäß anzuwenden.“
* **§ 141 EO:**
  * § 141 Abs 1 Satz 1: „Die Schätzung ist nach dem Liegenschaftsbewertungsgesetz vorzunehmen, soweit im Folgenden nicht anderes bestimmt wird.“
  * § 141 Abs 1 Satz 2: „Der für die Schätzung maßgebliche Stichtag ist der Tag der Befundaufnahme.“
  * § 141 Abs 2: „Sind Grundstücke verschiedener Kulturgattung, Flächenwidmung oder Nutzung zu schätzen, so sind für die einzelnen Arten von Grundstücken besondere Sachverständige beizuziehen, wenn dies zur richtigen Ermittlung des Wertes unerlässlich erscheint.“
  * § 141 Abs 3: „Zur Befundaufnahme und Beschreibung der Liegenschaft sind der Verpflichtete, der betreibende Gläubiger sowie unter gleichzeitiger Verständigung von der Bewilligung der Versteigerung alle Personen zu laden, für die nach dem Inhalt der dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft dingliche Rechte und Lasten begründet sind.“
  * § 141 Abs 3a Satz 1: „Verschlossene Haus- und Wohnungstüren dürfen auch dann geöffnet werden, wenn die Liegenschaft von einem Dritten bewohnt wird und die Türen zum Zeitpunkt der Schätzung, der dem Dritten bekannt gegebenen wurde, verschlossen sind.“
  * § 141 Abs 3a Satz 2: „§ 26 und § 26a Abs. 2 und 3 sind sinngemäß anzuwenden.“
  * § 141 Abs 4 Satz 1: „Der Sachverständige hat in das Gutachten auch einen Lageplan und bei Gebäuden auch einen Grundriss sowie zumindest ein Bild aufzunehmen.“
  * § 141 Abs 4 Satz 2: „Er hat dem Gericht das Gutachten sowie eine Kurzfassung hievon auch in elektronischer Form zur Verfügung zu stellen.“
  * § 141 Abs 5: „Der Sachverständige haftet nach § 1299 ABGB dem Ersteher und allen Beteiligten für Vermögensnachteile, die er ihnen durch pflichtwidrige Führung seines Amtes verursacht.“
* **§ 142 EO:**
  * § 142 Abs 1 Satz 1: „Die Anordnung der Schätzung der Liegenschaft kann unterbleiben, wenn die Liegenschaft aus Anlass eines früheren gerichtlichen Verfahrens geschätzt wurde, seither nicht mehr als zwei Jahre verstrichen sind und eine wesentliche Veränderung der Beschaffenheit der Liegenschaft inzwischen nicht stattgefunden hat.“
  * § 142 Abs 1 Satz 2: „Unter der gleichen Voraussetzung kann von der neuerlichen Beschreibung und Schätzung des Zubehörs einer Liegenschaft abgesehen werden, wenn sich seither weder Beschaffenheit noch Umfang dieses Zubehörs wesentlich geändert haben.“
  * § 142 Abs 2: „In einem solchen Falle wird das Ergebnis der früheren Beschreibung und Schätzung dem Versteigerungsverfahren zugrunde gelegt und die Beschreibung des Zubehörs durch Anmerkung auf dem bei der früheren Beschreibung aufgenommenen Protokolle vollzogen.“
  * § 142 Abs 3: „Der Beschlussfassung hat eine Einvernehmung beider Teile oder, wenn ein Antrag vorliegt, des Gegners des Antragstellers vorherzugehen.“
* **§ 143 EO:**
  * § 143 Abs 1 Satz 1: „Bei der Schätzung ist zu ermitteln, welchen Wert die Liegenschaft bei Aufrechterhaltung der Belastungen und welchen Wert sie ohne diese Belastungen hat.“
  * § 143 Abs 1 Satz 2: „Außerdem sind die auf der Liegenschaft lastenden Dienstbarkeiten, Ausgedinge, anderen Reallasten, auf der Liegenschaft eingetragenen Bestandrechte und das Baurecht für sich zu schätzen und die ihnen entsprechenden Kapitalbeträge zu ermitteln.“
  * § 143 Abs 1 Satz 3: „Bei der Schätzung sind auch die auf Grund von (Abgaben)bescheiden mit dinglicher Wirkung auf der Liegenschaft lastenden Beträge zu berücksichtigen, soweit der Gläubiger für diese Belastung kein Vorzugspfandrecht genießt.“
  * § 143 Abs 2 Satz 1: „Wenn auf der Liegenschaft Lasten haften, die auf den Ersteher von Rechts wegen übergehen, ist nur der Wert zu ermitteln, den die Liegenschaft bei Aufrechterhaltung der Last hat.“
  * § 143 Abs 2 Satz 2: „Eine abgesonderte Schätzung des aus der Last entspringenden Rechtes entfällt.“
  * § 143 Abs 3: „Bilden mehrere Grundbuchskörper eine wirtschaftliche Einheit, so ist zu ermitteln, welchen Wert jeder Grundbuchskörper für sich allein und welchen alle zusammen als wirtschaftliche Einheit haben.“
  * § 143 Abs 4: „Ist offenkundig, dass ein höherer Erlös erzielt werden wird, wenn mehrere Grundstücke eines Grundbuchskörpers einzeln oder in Gruppen versteigert werden oder bei gemeinsamer Versteigerung mehrerer Eigentumswohnungen oder Anteile verschiedener Verpflichteter an einer Liegenschaft, einem Superädifikat oder einem Baurecht, so hat der Sachverständige auch zu ermitteln, welchen Wert die einzelnen Grundstücke eines Grundbuchskörpers oder die Gruppen von Grundstücken oder die gemeinsam zu versteigernden Eigentumswohnungen oder Anteile verschiedener Verpflichteter an einer Liegenschaft, einem Superädifikat oder einem Baurecht haben.“
* **§ 144 EO:**
  * § 144 Abs 1 Satz 1: „Dem Verpflichteten, dem betreibenden Gläubiger sowie allen Personen, für die nach dem Inhalt der dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft dingliche Rechte und Lasten begründet sind, ist der Schätzwert bekannt zu geben.“
  * § 144 Abs 1 Satz 2: „Sie sind gleichzeitig aufzufordern, ihre Einwendungen binnen einer festzusetzenden Frist geltend zu machen.“
  * § 144 Abs 2: „Ist auf der Liegenschaft eine Dienstbarkeit begründet, die der leitungsgebundenen Energieversorgung dient, so kann der aus der Dienstbarkeit Berechtigte binnen 14 Tagen ab Zustellung des Schätzgutachtens unwiderruflich erklären, dass er die Übernahme der Dienstbarkeit ohne Anrechnung auf das Meistbot wünscht und bereit ist, den vom Sachverständigen ermittelten Wert der Dienstbarkeit zu zahlen.“
* **§ 145 EO:**
  * § 145: „Spätestens nach Ablauf der Frist zur Erstattung von Einwendungen gegen den Schätzwert hat das Exekutionsgericht alle nötigen Ergänzungen, Richtigstellungen und Verbesserungen des Schätzungsgutachtens von Amts wegen zu veranlassen.“
* **§ 146 EO:**
  * § 146 Abs 1 Satz 1: „Das Gericht hat, wenn dadurch voraussichtlich ein höherer Erlös zu erzielen sein wird, auf Antrag oder, wenn dies in den Fällen der Z 1 bis 3a offenkundig ist, auch von Amts wegen nach Einvernahme des Verpflichteten, des betreibenden Gläubigers und aller Personen, für die nach Inhalt der dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft oder dem Superädifikat dingliche Rechte begründet sind, festzulegen, dass“
  * § 146 Abs 1 Z 1: „mehrere Grundstücke eines Grundbuchskörpers einzeln oder in Gruppen zu versteigern sind und dass der Grundbuchskörper vor der Erteilung des Zuschlags zweimal, und zwar einmal als Ganzes und dann die einzelnen Grundstücke, ausgeboten werden soll;“
  * § 146 Abs 1 Z 2: „mehrere ein wirtschaftliches Ganzes bildende Grundbuchskörper gemeinsam ausgeboten werden sollen;“
  * § 146 Abs 1 Z 3: „wenn mit den Miteigentumsanteilen des Verpflichteten Wohnungseigentum an mehr als einer Wohnung verbunden ist, eine gemeinsame Versteigerung der einzelnen Eigentumswohnungen erfolgen soll;“
  * § 146 Abs 1 Z 3a: „Anteile einer Liegenschaft, eines Superädifikates oder eines Baurechts gemeinsam mit Anteilen, die einem anderen Verpflichteten aus einem verbundenen Verfahren zustehen, versteigert werden,“
  * § 146 Abs 1 Z 4: „Dienstbarkeiten, Ausgedinge und andere Reallasten, denen der Vorrang vor dem Befriedigungsrecht des betreibenden Gläubigers oder einem eingetragenen Pfandrecht eines Gläubigers zukommt, vom Ersteher nicht oder nur unter Anrechnung auf das Meistbot zu übernehmen sind; hiezu ist auch die Zustimmung des Berechtigten erforderlich;“
  * § 146 Abs 1 Z 5: „ein höherer Betrag als geringstes Gebot der Versteigerung zugrunde gelegt wird; hiezu ist die Zustimmung des betreibenden Gläubigers erforderlich.“
  * § 146 Abs 1 Schlussteil: „Die Zustellung des Beschlusses kann unterbleiben, wenn das Versteigerungsedikt unverzüglich zugestellt wird.“
  * § 146 Abs 2: „Der Antrag nach Abs. 1 Z 1, 3 und 3a ist spätestens innerhalb der zum Erlag des Kostenvorschusses für die Schätzung der Liegenschaft offen stehenden Frist, der Antrag nach Abs. 1 Z 2, 4 und 5 längstens bis 14 Tage nach Bekanntgabe des Schätzwerts zu stellen.“
* **§ 147 EO:**
  * § 147 Abs 1 Satz 1: „Wenn Gegenstände des Zubehörs im Rahmen einer Exekution auf bewegliche körperliche Sachen gepfändet wurden, hat das für die Zwangsversteigerung zuständige Exekutionsgericht von Amts wegen oder auf Antrag mit Beschluss die Zubehöreigenschaft festzustellen.“
  * § 147 Abs 1 Satz 2: „Mit Eintritt der Rechtskraft dieses Beschlusses erlischt das Pfandrecht an jenen beweglichen körperlichen Sachen, die Zubehör sind.“
  * § 147 Abs 1 Satz 3: „Vor der Entscheidung sind der betreibende Gläubiger des Exekutionsverfahrens auf bewegliche körperliche Sachen und der betreibende Gläubiger des Zwangsversteigerungsverfahrens einzuvernehmen.“
  * § 147 Abs 2: „Wurden die Sachen von einer Abgabenbehörde, vom Amt für Betrugsbekämpfung oder von der Verwaltungsbehörde gepfändet, so ist vor der Entscheidung die Behörde um Stellungnahme zu ersuchen.“
  * § 147 Abs 3: „Das Gericht oder die Behörde, welche die Exekution auf bewegliche Sachen geführt hat, ist auch vom Eintritt der Rechtskraft des Beschlusses nach Abs. 1 zu verständigen.“
* **Zitierte Normen:**
  * § 26 Abs 1 Satz 3 EO (`NOR40233541`): „Wenn jedoch weder der Verpflichtete noch eine zu seiner Familie gehörende oder von ihm zur Obsorge bestellte volljährige Person anwesend ist, sind den vorerwähnten Exekutionshandlungen zwei vertrauenswürdige, volljährige Personen als Zeugen beizuziehen.“
  * § 26a Abs 2 Satz 1 EO (`NOR40096247`): „Das Vollstreckungsorgan hat den betreibenden Gläubiger zum Erlag eines Kostenvorschusses aufzufordern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 140 (28 Treffer; nur die ersten zehn gelesen, die übrigen 18 nicht gelesen), § 141 (10 Treffer, alle gelesen), § 142 (11 Treffer; nur die ersten zehn gelesen, der übrige nicht gelesen), § 143 (9 Treffer, alle gelesen), § 144 (34 Treffer; nur die ersten zehn gelesen, die übrigen 24 nicht gelesen), § 145 (21 Treffer; nur die ersten zehn gelesen, die übrigen elf nicht gelesen), § 146 (46 Treffer; nur die ersten zehn gelesen, die übrigen 36 nicht gelesen), § 147 (4 Treffer, alle gelesen). VwGH und VfGH: nicht abgefragt. Rechtssätze zu § 145 und § 147, die eine Einstellung oder das Vadium betreffen, nennen eine frühere Fassung oder Gliederung; ihre Zuordnung ist aus dem Inhalt erschlossen (**Folgerung**, Fassungsgeschichte nicht gelesen). Rechtssätze im Wortlaut:
* § 140, OGH **RS0002844** (`ECLI:AT:OGH0002:1934:RS0002844`, 1Ob225/34; 2Ob419/54; 3Ob114/85; 3Ob135/88; 3Ob167/26v; 2026-10-28): »Das Exekutionsgericht kann den betreibenden Gläubiger zum Erlage eines Vorschusses auf die Kosten der Liegenschaftsschätzung mit der Androhung auffordern, es werde im Falle des Nichterlages angenommen werden, daß der betreibende Gläubiger mit der Einstellung der Exekution gemäß § 200 Z 3 EO einverstanden sei.« Einordnung: Der Vorschuss auf die Kosten der Schätzung und die Folge seines Nichterlags (§ 200 Z 3) sind nicht modelliert; die Frist des Vorschusses rechnet `rechtzeitig146` mit.
* § 140, OGH **RS0002863** (`ECLI:AT:OGH0002:1979:RS0002863`, 1Ob757/78; 1Ob771/82; 5Ob683/83; 1Ob679/86; 3Ob131/87 (3Ob132/87, 3Ob133/87); 8Ob2114/96g; 3Ob30/00h; 2Ob72/00b; 8Ob271/00m; 8Ob248/01f; 5Ob303/02y; 3Ob178/03b; 8ObS6/05y; 5Ob230/06v; 3Ob183/07v; 3Ob14/08t; 2Ob142/07g; 3Ob25/09m; 5Ob95/09w; 3Ob50/09p; 3Ob177/11t; 1Ob253/11d; 3Ob188/12m; 1Ob244/14k; 1Ob261/15m; 3Ob89/20i; 4Ob69/21g; 2021-07-27): »Durch den rechtsbegründenden gerichtlichen Akt des Zuschlages wird im Zwangsversteigerungsverfahren das Eigentum der in Exekution gezogenen Liegenschaft an den Ersteher übertragen. Als ursprüngliche Erwerbsart überträgt der Zuschlag Eigentum selbst dann, wenn der Verpflichtete nicht Eigentümer war, sofern der Ersteher nur gutgläubig war.« Einordnung: Betrifft den Zuschlag (§ 237), nicht die Schätzung; nicht modelliert.
* § 140, OGH **RS0002860** (`ECLI:AT:OGH0002:1936:RS0002860`, 3Ob4/36; 3Ob217/16g; 2017-03-29): »Die von einem Handelsgärtner in Töpfen und anderen Behältnissen gezogenen Pflanzen sind kein Zubehör der Liegenschaft. Die in Grund und Boden verwurzelten Pflanzen sind als Zuwachs ein Bestandteil der Liegenschaft.« Einordnung: Einzelfall zu § 294 ABGB (Pflanzen in Töpfen kein Zubehör, verwurzelte Pflanzen Bestandteil); im Modell Eingabe der Verbindung in `zubehoer140`.
* § 140, OGH **RS0003780** (`ECLI:AT:OGH0002:1966:RS0003780`, 3Ob124/66; 3Ob12/80; 7Ob508/82; 6Ob127/17w; 2017-08-29): »Als Zubehör einer Liegenschaft widmen kann der Eigentümer der Fahrnisse, auch wenn er nicht Alleineigentümer der Liegenschaft ist; es bedarf hiebei keiner Übergabe der Fahrnisse an den Liegenschaftsmiteigentümer.« Einordnung: Gerechnet in `zubehoer140` über `ABGB.SachenBeweglichkeit.istZugehoerMit294` (Miteigentümer der Liegenschaft, nachgezogen mit EO Paket 13).
* §§ 140, 141 und 143, OGH **RS0002841** (`ECLI:AT:OGH0002:1984:RS0002841`, 6Ob601/82; 8Ob25/97b; 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Den im Liegenschaftszwangsversteigerungsverfahren gerichtlich bestellten Schätzungsgutachter trifft gegenüber dem späteren Ersteher in Ansehung der gutächtlichen Äußerung zur Schätzwertermittlung keine besondere Sorgfaltspflicht. Selbst auf Fahrlässigkeit beruhende Abweichungen des vom Sachverständigen im Liegenschaftszwangsversteigerungsverfahren ermittelten Schätzwertes von dem unter Beachtung der Schätzungsgrundsätze und dem Wissen und den Erfahrungen der Branchenkundigen zu erwartenden Näherungswert einschließlich einer Toleranzgrenze begründeten mangels Rechtswidrigkeitszusammenhanges keinen Schadenersatzanspruch des späteren Erstehers für Nachteile, die diesem im Vertrauen auf eine weitgehende Annäherung des Schätzwertes an den Verkehrswert der versteigerten Liegenschaft erwachsen sein mögen.« Einordnung: Grenzt den Umfang der Haftung gegenüber dem Ersteher ein (siehe Spannungen); im Modell gehört eine Abweichung innerhalb der Toleranz zur Wertung der Pflichtwidrigkeit in `haftung141`.
* §§ 140 und 146, OGH **RS0002856** (`ECLI:AT:OGH0002:1951:RS0002856`, 2Ob302/51; 1Ob74/64; 6Ob79/70; 4Ob527/73; 3Ob612/78; 5Ob626/78; 3Ob41/83; 6Ob886/82 (6Ob887/82); 3Ob85/83; 7Ob667/84; 5Ob599/84; 6Ob556/86; 1Ob643/87; 3Ob131/87 (3Ob132/87, 3Ob133/87); 7Ob529/89; 8Ob8/93; 1Ob187/98a; 9Ob288/99i; 7Ob37/08d; 3Ob25/09m; 3Ob102/09k; 2009-06-23): »Der gutgläubige Ersteher erwirbt bei der Zwangsversteigerung alles, was im Schätzungsprotokoll, in den Versteigerungsbedingungen und im Versteigerungsedikt als Zubehör angeführt ist, mögen auch einzelne Sachen einem Dritten gehören.« Einordnung: Betrifft den Erwerb des Erstehers (Zuschlag), nicht die Schätzung; nicht modelliert.
* § 140, OGH **RS0002816** (`ECLI:AT:OGH0002:1960:RS0002816`, 3Ob467/60; 6Ob79/70; 8Ob8/93; 3Ob33/08m; 2008-04-10): »Festhalten an der Rechtsprechung, dass nach der Beschreibung und Schätzung des Zubehörs im Zwangsversteigerungsverfahren eine Veräußerung von Zubehörstücken grundsätzlich unzulässig ist; ebenso auch Exekution nach § 346 EO.« Einordnung: Folge der Beschreibung des Zubehörs (Veräußerungsverbot), zu § 138 Abs 2; nicht eigens modelliert.
* § 140, OGH **RS0119285** (`ECLI:AT:OGH0002:2004:RS0119285`, 3Ob64/04i; 2004-07-21): »Bei der Exekution auf die Gesamtrechte des verpflichteten Gesellschafters/Geschäftsführers aus seinem Geschäftsanteil an einer Gesellschaft mbH, somit auf andere Vermögenswerte iSd §§ 331 ff EO, und der Weigerung des Verpflichteten, die vor Verwertung durch Verkauf für die Schätzung der gepfändeten Geschäftsanteile erforderlichen Unterlagen zur Bewertung der Geschäftsanteile herauszugeben, ist entgegen der Lehre (Oberhammer in Angst, EO, § 332 Rz 2; Höllwerth in Burgstaller/Deixler-Hübner, EO, § 346 Rz 8) die Erzwingung der Herausgabe der notwendigen Urkunden nicht analog §§ 306, 346 f EO über Antrag, sondern nach vorangehender Beschlussfassung über die Herausgabepflicht von Amts wegen vorzunehmen, ohne dass es einer entsprechenden Antragstellung des Betreibenden bedürfte.« Einordnung: Betrifft die Exekution auf andere Vermögensrechte (§§ 331 ff), nicht die Liegenschaft; nicht modelliert.
* §§ 140 und 142, OGH **RS0002830** (`ECLI:AT:OGH0002:1974:RS0002830`, 1Ob208/74; 3Ob158/88 (3Ob159/88 - 3Ob162/88); 3Ob300/01s; 2002-04-24): »1.) Eine wesentliche und dauernde Änderung der Liegenschaft macht eine neuerliche Schätzung nötig (Neumann-Lichtblau 4. Aufl II 1159 f). 2.) Änderung in den wirtschaftlichen Verhältnissen und in der Marktlage können eine neuerliche Schätzung rechtfertigen.« Einordnung: Bestätigt die Voraussetzung ‚wesentliche Veränderung‘ des § 142 Abs 1 (Wertung in `unterbleiben142`); die Neuschätzung wegen geänderter Marktlage ist nicht modelliert.
* § 140, OGH **RS0002802** (`ECLI:AT:OGH0002:1927:RS0002802`, 1Ob43/27; 3Ob21/70; 7Ob586/78; 8Ob8/93; 1994-04-28): »(Zum AHGB) Durch die Beschreibung und Schätzung des Zubehörs der zu versteigernden Liegenschaft erlangt der betreibende Gläubiger an dem Zubehör konstitutiv ein Befriedigungsrecht. Das Zubehör kann von diesem Zeitpunkt an pfandfrei von einem Dritten nur bei Zutreffen der Voraussetzungen des § 367 ABGB oder des Art 306 AHGB in das Eigentum erworben werden.« Einordnung: Konstitutives Befriedigungsrecht am Zubehör durch die Beschreibung (zum AHGB, Fassung vor dem UGB); entspricht ‚zu Gunsten der vollstreckbaren Forderung‘ in `beschreibung140`, die Wirkung gegen Dritte ist nicht modelliert.
* § 140, OGH **RS0002836** (`ECLI:AT:OGH0002:1972:RS0002836`, 3Ob69/72 (3Ob70/72); 3Ob38/87; 3Ob18/91; 3Ob115/91 (3Ob116/91, 3Ob117/91); 1991-11-27): »Auch rechtskräftig ermittelter Schätzwert kann bei Vorliegen bestimmter Voraussetzungen geändert werden (Neumann-Lichtblau 4. Aufl, 1159 f).« Einordnung: Änderung des rechtskräftigen Schätzwerts; nicht modelliert.
* § 141, OGH **RS0026645** (`ECLI:AT:OGH0002:1927:RS0026645`, 2Ob226/27; 6Ob313/64 (6Ob314/64); 6Ob47/65; 5Ob164/67; 8Ob281/70; 2Ob515/78; 1Ob530/79; 6Ob601/82; 3Ob547/84; 8Ob542/85; 4Ob75/92; 7Ob513/96; 1Ob79/00z; 5Ob18/00h; 7Ob273/00y; 6Ob81/01g; 6Ob39/06p; 1Ob78/07p; 3Ob79/10d; 3Ob230/12p; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 4Ob165/12m; 7Ob38/17i; 3Ob16/19b; 6Ob205/19v; 7Ob60/21f; 10Ob34/21d; 10Ob59/22g; 10Ob17/25k; 6Ob196/24b; 6Ob23/25p; 7Ob69/25k; 4Ob34/25s; 8Ob50/25y; 1Ob170/25v; 8Ob99/25d; 2026-04-22): »Eine vertragsmäßige Haftung des Sachverständigen gemäß den §§ 1299 und 1300 ABGB besteht nur gegenüber demjenigen, der das Gutachten bestellte, nicht aber auch gegenüber einem Dritten, der dieses Gutachten verwendete.« Einordnung: Vertragliche Haftung des Sachverständigen nach §§ 1299 und 1300 ABGB allgemein; § 141 Abs 5 ordnet die Haftung gegenüber Ersteher und Beteiligten selbst an (`haftung141`).
* § 141, OGH **RS0026316** (`ECLI:AT:OGH0002:1934:RS0026316`, 4Ob111/34; 6Ob475/60; 5Ob164/67; 1Ob11/78; 7Ob104/99s; 1Ob79/00z; 5Ob18/00h; 7Ob247/02b; 1Ob67/12b; 1Ob171/12x; 8Ob36/14y; 7Ob40/15f; 8Ob120/16d; 10Ob4/18p; 7Ob151/22i; 8Ob35/23i; 10Ob29/23x; 3Ob165/25y; 3Ob178/25k; 2026-01-27): »Ein Sachverständiger haftet für den durch sein Verschulden verursachten Schaden nach dem § 1299 ABGB dritten Personen gegenüber insbesondere dann, wenn er ein Gutachten in seiner Eigenschaft als Hilfsorgan einer öffentlichen Behörde abgegeben hat.« Einordnung: Haftung des Sachverständigen als Hilfsorgan einer Behörde; bestätigt die Richtung von § 141 Abs 5 (`haftung141`).
* § 141, OGH **RS0017178** (`ECLI:AT:OGH0002:1970:RS0017178`, 8Ob281/70; 2Ob515/78; 2Ob513/79; 8Ob542/85; 1Ob679/86; 7Ob544/92; 8Ob614/93; 1Ob637/94; 7Ob513/96; 1Ob79/00z; 5Ob18/00h; 7Ob273/00y; 6Ob81/01g; 9Ob67/03y; 3Ob67/05g; 6Ob39/06p; 2Ob191/06m; 1Ob78/07p; 2Ob128/09a; 3Ob79/10d; 7Ob77/11s; 9Ob20/12z; 9Ob56/11t; 1Ob67/12b; 1Ob91/12g; 1Ob171/12x; 6Ob141/16b; 4Ob245/18k; 8Ob96/19d; 6Ob239/20w; 10Ob17/25k; 7Ob69/25k; 4Ob34/25s; 8Ob50/25y; 2025-09-30): »Der Sachverständige ist einem Dritten gegenüber haftbar, wenn der Besteller für den Sachverständigen erkennbar gerade die Interessen des Dritten mitverfolgte.« Einordnung: Haftung gegenüber Dritten, deren Interessen der Besteller mitverfolgt; allgemein zu § 1299 ABGB, nicht eigens modelliert.
* § 141, OGH **RS0112312** (`ECLI:AT:OGH0002:1999:RS0112312`, 6Ob151/99w; 6Ob184/99y; 6Ob37/02p; 9Ob100/03a; 6Ob94/04y; 2Ob68/09b; 2Ob10/11a; 9Ob56/11t; 1Ob6/18s; 2018-03-21): »Die Belastung der Liegenschaft ist bei der Ermittlung des Verkehrswertes, also auf der Aktivseite des Inventars zu berücksichtigen. Rechte und Lasten, die mit der zu bewertenden Sache verbunden sind und deren Wert beeinflussen, sind bei der Bewertung zu berücksichtigen. Voraussetzung für eine Berücksichtigung ist, dass die Rechte für den Wert der Liegenschaft von Einfluss sind, was auch bei obligatorischen Rechten der Fall sein kann, wie eben gerade im Fall von Miet- oder Wohnrechten. Dieser Einfluss ist bei Wohnhäusern geradezu evident, deren Wert ausschließlich oder zumindest auch nach dem Ertragswertverfahren (§ 5 LBG) zu ermitteln ist. Dann spielt aber eine bestehende Belastung mit obligatorischen Wohnrechten, die eine andere (bessere) Bewirtschaftung auf längere Zeit verhindert, für die Höhe des Verkehrswerts eine maßgebliche Rolle. Bei der Bewertung von lebenslänglichen Wohnrechten ist dann im Regelfall von einer durchschnittlichen Lebenserwartung des Berechtigten auszugehen.« Einordnung: Bewertung von Lasten bei der Ermittlung des Verkehrswerts (Verlassenschaft); zum Liegenschaftsbewertungsgesetz, nicht modelliert.
* § 141, OGH **RS0127857** (`ECLI:AT:OGH0002:2012:RS0127857`, 9Ob56/11t; 3Ob170/17x; 2017-12-20): »Der Sachverständige, der nach § 141 Abs 1 EO, § 2 LBG die Schätzung eines Exekutionsobjekts vornimmt, hat den Verkehrswert der Sache korrekt zu ermitteln. Erfolgt der Zuschlag an den Ersteher zu einem Meistbot, das wegen eines vom Sachverständigen hervorgerufenen Irrtums zwar unter dem überhöhten, jedoch über dem richtigen Verkehrswert liegt, so hat der Sachverständige dem Ersteher gemäß § 141 Abs 5 EO für die Differenz zum richtigen Verkehrswert einzustehen. Die Differenz zwischen dem tatsächlichen und einem verhältnismäßig geringeren aufgrund des richtigen Verkehrswerts angenommenen fiktiven Meistbot steht dagegen nicht mehr im Rechtswidrigkeitszusammenhang mit der Pflicht des Sachverständigen zur korrekten Verkehrswertermittlung.« Einordnung: Bestätigt die Haftung gegenüber dem Ersteher nach § 141 Abs 5 und bestimmt ihren Umfang (siehe Spannungen); der Umfang ist nicht modelliert.
* § 141, OGH **RS0113778** (`ECLI:AT:OGH0002:2000:RS0113778`, 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Die Vermögensinteressen des Erstehers im Zwangsversteigerungsverfahren werden vom Schutzzweck der Normen, die der zur Bewertung des Exekutionsobjekts gerichtlich bestellte Sachverständige zu beachten hat, erfasst.« Einordnung: Die Vermögensinteressen des Erstehers liegen im Schutzzweck; bestätigt `haftung141` für den Ersteher.
* §§ 141 und 144, OGH **RS0002721** (`ECLI:AT:OGH0002:1992:RS0002721`, 7Ob544/92; 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Der spätere Ersteher hat als Kauflustiger keinen Anspruch auf die in Zwangsversteigerung gezogene Liegenschaft, er hat nur einen im Verfahrensrecht begründeten Anspruch, nicht ungünstiger behandelt zu werden als andere Kauflustige. Den Schätzungsgutachter trifft gegenüber dem späteren Ersteher in Ansehung der gutächtlichen Äußerung zur Schätzwertermittlung keine besondere Sorgfaltspflicht.« Einordnung: Wie RS0002841 (siehe Spannungen); der verfahrensrechtliche Anspruch des Kauflustigen ist nicht modelliert.
* § 141, LG Feldkirch (Gericht zweiter Instanz, nicht OGH) **RFE0000161** (`ECLI:AT:LG00929:2006:RFE0000161`, 3R221/06g; 2006-10-03): »Eine gesetzlich vorgeschriebene Ladung (Beiziehung) zur Teilnahme an einer Befundaufnahme, wie etwa in § 141 Abs 3 EO angeordnet, begründet einen Entlohnungsanspruch nach TP 3A III RAT, der nicht als Pauschale zu verstehen ist.« Einordnung: Entlohnung des Rechtsanwalts für die Teilnahme an der Befundaufnahme (§ 141 Abs 3); Kosten nicht modelliert.
* § 141, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000016** (`ECLI:AT:LG00309:2003:RES0000016`, 13R277/03p; 2003-12-09): »Der Sorgfaltsmaßstab eines im Zwangsversteigerungsverfahrens tätigen Sachverständigen kann nicht so weit gehen, das Vorliegen einer allfälligen Abschreibung ins öffentliche Gut auch dann zu erheben, wenn keine konkreten Hinweise dafür vorliegen. Hätte der Ersteher bei einem fehlerfreien Gutachten die Liegenschaft nicht erworben, mangelt es an der Kausalität für einen allfälligen Schaden, der durch den Erwerb eines kleineren Grundstücks als vom Sachverständigen behauptet wird. Kein Schadenseintritt, wenn die Liegenschaft unter dem Verkehrswert erworben wurde und der Ersteher das Grundstück im Fall einer fiktiven Versteigerung bei einem anderen Schätzwert nicht erworben hätte.« Einordnung: Sorgfaltsmaßstab, Kausalität und Schaden bei der Haftung (§ 141 Abs 5); im Modell Wertung der Pflichtwidrigkeit und Tatsache des Nachteils in `haftung141`.
* § 142, OGH **RS0002693** (`ECLI:AT:OGH0002:1976:RS0002693`, 3Ob56/76; 3Ob180/82; 3Ob110/06g; 3Ob91/11w; 2011-08-24): »Die Rechtsmittelbeschränkung des § 239 Abs 1 Z 3 EO gilt nicht für Fälle, in welchen die Zugrundelegung einer anderen Schätzung gegen § 142 EO verstößt.« Einordnung: Rechtsmittel gegen eine Entscheidung nach § 142 (§ 239 Abs 1 Z 3); gerechnet in `Ausfolgung235.rekursNach239` (siehe Spannungen dort).
* § 142, OGH **RS0121000** (`ECLI:AT:OGH0002:2006:RS0121000`, 3Ob110/06g; 2006-06-27): »Die nur nach Durchführung von Erhebungen (Bescheinigungen) zu beantwortende Frage des Eintritts von wertbestimmenden Veränderungen der Beschaffenheit der Liegenschaft seit der Gutachtenserstattung in einem gerichtlichen Vorverfahren, also die Frage nach der weiterhin bestehenden materiellen Richtigkeit des schon vorliegenden Schätzungsgutachtens, unterliegt dem Anfechtungsausschluss nach § 239 Abs 1 Z 3 EO, wenn darüber in einem Beschluss des Exekutionsgerichts gemäß § 142 Abs 1 EO entschieden wurde.« Einordnung: Rechtsmittel gegen die Entscheidung über Veränderungen (§ 239 Abs 1 Z 3); nicht modelliert; die Veränderung ist Wertung in `unterbleiben142`.
* § 142, OGH **RS0002709** (`ECLI:AT:OGH0002:1983:RS0002709`, 3Ob180/82; 1983-01-26): »Für die Einhaltung der Jahresfrist des § 142 EO kommt es nur auf den Tag der Entscheidung des (Erst-) Gerichtes an.« Einordnung: Maßgebend ist der Tag der Entscheidung des Erstgerichts (zur früheren Jahresfrist, siehe Spannungen); `zweiJahre142` rechnet bis zu diesem Tag.
* § 142, OGH **RS0002707** (`ECLI:AT:OGH0002:1976:RS0002707`, 3Ob56/76; 1976-05-18): »Die im Rahmen der Durchführung einer kridamäßigen Versteigerung einer Liegenschaft vorgenommene Schätzung ist als Schätzung aus Anlaß eines "Versteigerungsverfahren" zu qualifizieren.« Einordnung: Auch die Schätzung in einer kridamäßigen Versteigerung ist eine aus Anlass eines früheren gerichtlichen Verfahrens; im Modell Eingabe der früheren Schätzung in `unterbleiben142`.
* § 142, OGH **RS0002826** (`ECLI:AT:OGH0002:1974:RS0002826`, 3Ob235/74; 1974-12-17): »Eine Neuschätzung der zu versteigernden Liegenschaft ist zulässig, wenn sich die für die Bewertung maßgeblichen Umstände nachträglich wesentlich ändern. Diese Umstände sind im Antrag glaubhaft zu machen.« Einordnung: Neuschätzung bei nachträglicher wesentlicher Änderung, glaubhaft zu machen; nicht modelliert.
* § 142, OGH **RS0002699** (`ECLI:AT:OGH0002:1974:RS0002699`, 1Ob208/74; 1974-12-04): »Ein Antrag auf neuerliche Schätzung kann nicht auf Umstände gestützt werden, die im Zeitpunkt der Schätzung bereits vorhanden waren und deren Nichtberücksichtigung im Schätzungsgutachten gem § 31 Abs 2 RSchO durch Einwendungen gegen den Schätzwert geltend zu machen gewesen wären (RZ 1937,424).« Einordnung: Kein Antrag auf neuerliche Schätzung wegen schon vorhandener Umstände (nennt § 31 Abs 2 RSchO, frühere Rechtslage); nicht modelliert.
* § 142, OGH **RS0002834** (`ECLI:AT:OGH0002:1974:RS0002834`, 1Ob208/74; 1974-12-04): »Ein Antrag auf neuerliche Schätzung kann nicht auf Umstände gestützt werden, die im Zeitpunkt der Schätzung bereits vorhanden waren und deren Nichtberücksichtigung im Schätzungsgutachten gemäß § 31 Abs 2 RSchO durch Einwendungen gegen den Schätzwert geltend zu machen gewesen wären (RZ 1937,424).« Einordnung: Wie RS0002699; nicht modelliert.
* § 142, OGH **RS0002710** (`ECLI:AT:OGH0002:1972:RS0002710`, 3Ob137/72; 1972-12-07): »Zur Überprüfbarkeit eines Übernahmsantrages bedarf es einer Ermittlung und Feststellung des Schätzwertes.« Einordnung: Der Übernahmsantrag setzt einen ermittelten Schätzwert voraus; nicht modelliert.
* § 142, OGH **RS0002703** (`ECLI:AT:OGH0002:1971:RS0002703`, 5Ob72/71 (5Ob73/71); 1971-04-07): »Die Entscheidung, ob trotz Vorliegens einer Schätzung im Konkursverfahren eine neuerliche Schätzung im Versteigerungsverfahren zulässig und notwendig ist, steht nicht dem Konkursgericht, sondern dem um Durchführung der Versteigerung ersuchten Bezirksgericht zu.« Einordnung: Zuständigkeit des Versteigerungsgerichts für die Frage der neuerlichen Schätzung nach einem Konkurs; im Modell entscheidet das Exekutionsgericht, nicht eigens modelliert.
* §§ 143 und 144, OGH **RS0061785** (`ECLI:AT:OGH0002:1995:RS0061785`, 3Ob170/94; 3Ob136/95; 3Ob25/00y; 3Ob300/01s; 9Ob31/11s; 5Ob197/12z; 2012-10-23): »Die hier zwischen betreibender Gläubigerin und Verpflichtetem strittige Frage, ob ein Bestandverhältnis gültig zustandegekommen ist und vom Ersteher der Liegenschaft zu übernehmen sein wird, stellt eine Vorfrage für die Festsetzung des Schätzwertes durch das Gericht dar. Ein Ersteher kann - ohne Bindung an die Festsetzung des Schätzwertes gemäß § 144 EO - mit der Begründung, das Bestandobjekt werde ohne Rechtstitel benützt, auf Räumung klagen.« Einordnung: Bestandverhältnis als Vorfrage der Schätzwertfestsetzung (§§ 143 und 144); nicht modelliert.
* §§ 143 und 144, OGH **RS0002717** (`ECLI:AT:OGH0002:1987:RS0002717`, 1Ob679/86; 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Die Beschreibung der zu versteigernden Liegenschaft und damit die Prüfung der Übereinstimmung der Mappengrenze mit dem tatsächlichen Besitzstand fällt nicht in den Aufgabenbereich des Sachverständigen, sondern in den des Vollstreckungsorganes. Fehler der Beschreibung können daher selbst dann nicht eine privatrechtliche Schadenersatzpflicht des Sachverständigen begründen, wenn ihm die Beschreibung vom Gerichtsorgan überlassen wurde (ausdrückliche Ablehnung der SZ 57/105).« Einordnung: Die Beschreibung der Grenzen ist Sache des Vollstreckungsorgans, nicht des Sachverständigen; nicht modelliert.
* §§ 143 und 144, OGH **RS0002715** (`ECLI:AT:OGH0002:1987:RS0002715`, 1Ob679/86; 7Ob544/92; 8Ob25/97b; 1Ob79/00z; 9Ob56/11t; 2012-05-29): »Kein Rechtswidrigkeitszusammenhang zwischen einer unrichtigen Wertermittlung durch den im Exekutionsverfahren beigezogenen Sachverständigen und einem dadurch bedingten Schaden des Erstehers (so schon SZ 57/105).« Einordnung: Wie RS0002841 (siehe Spannungen).
* § 143, OGH **RS0110421** (`ECLI:AT:OGH0002:1998:RS0110421`, 3Ob154/98p; 1998-07-15): »Eine Wohnungsberechtigte, deren Recht in Anrechnung auf das Meistbot vom Ersteher zu übernehmen ist, ist nicht dadurch beschwert, wenn der Wert ihres Rechtes im Beschluß über den Schätzwert nicht angegeben ist.« Einordnung: Keine Beschwer, wenn der Wert eines übernommenen Wohnungsrechts nicht angegeben ist; Rechtsmittel nicht modelliert.
* § 143, OGH **RS0016499** (`ECLI:AT:OGH0002:1994:RS0016499`, 3Ob21/94; 3Ob88/94; 3Ob17/96; 3Ob132/98b; 1998-07-15): »Die gemeinsame Versteigerung mehrerer, ein wirtschaftlich Ganzes bildender Grundbuchskörper bildet eine zulässige Abweichung von den gesetzlichen Normativbedingungen. Sie ist selbst gegen den Widerspruch eines Beteiligten zu genehmigen, wenn dies am besten den Interessen aller dient (Ablehnung von RZ 1936,99).« Einordnung: Gemeinsame Versteigerung wirtschaftlich zusammengehöriger Grundbuchskörper auch gegen Widerspruch; bestätigt § 146 Abs 1 Z 2 (`festlegungNach146`).
* § 143, OGH **RS0109240** (`ECLI:AT:OGH0002:1997:RS0109240`, 3Ob370/97a; 1997-12-17): »Ungeachtet der Vorschrift des § 144 EO hat das Rekursgericht die zwingende Vorschrift des § 143 Abs 1 EO über die dreifache Bewertung einer auf das Meistbot anzurechnenden Belastung von Amts wegen aufzugreifen.« Einordnung: Die dreifache Bewertung einer anzurechnenden Last ist zwingend; bestätigt `ermitteln143` (mit, ohne und für sich).
* § 143, OGH **RS0029499** (`ECLI:AT:OGH0002:1994:RS0029499`, 3Ob88/94; 1994-11-30): »Die Frage, ob Grundstücke getrennt oder gemeinsam versteigert werden sollen, hat mit der Beschreibung und Schätzung der Liegenschaft nichts zu tun. Wurde daher eine Einzelbewertung mehrerer Grundbuchskörper unterlassen und ein gemeinsamer Schätzwert festgesetzt, so folgt daraus noch nicht, daß eine gesonderte Versteigerung der einzelnen Grundbuchskörper nicht möglich wäre; für eine solche wäre dann allerdings die Bewertung der einzelnen Grundbuchskörper als Voraussetzung für die Entscheidung nachzuholen, ob eine in den Versteigerungsbedingungen vorgesehene, von den Normativbedingungen abweichende Art der Versteigerung genehmigt wird.« Einordnung: Die Einzelbewertung ist für eine gesonderte Versteigerung nachzuholen; bestätigt § 143 Abs 3 und 4 (`ermitteln143`).
* § 143, OGH **RS0029521** (`ECLI:AT:OGH0002:1994:RS0029521`, 3Ob88/94; 1994-11-30): »Unter Liegenschaft im Sinn des § 178 Abs 2 EO ist ein Grundbuchskörper im Sinn des § 5 Abs 1 AllgGAG zu verstehen. Bilden mehrere Grundbuchskörper den Gegenstand der Zwangsversteigerung, so sind sie nach dem Gesetz getrennt zu versteigern, auch wenn die Zwangsversteigerung in einem einheitlichen Beschluß bewilligt wurde. Dies gilt auch für Grundbuchskörper, die eine wirtschaftliche Einheit bilden.« Einordnung: Mehrere Grundbuchskörper sind getrennt zu versteigern (§ 178 Abs 2); nicht modelliert.
* §§ 144 und 145, OGH **RS0116953** (`ECLI:AT:OGH0002:2002:RS0116953`, 3Ob236/02f; 3Ob214/02w; 3Ob14/03k; 3Ob8/03b; 3Ob208/03i; 3Ob215/05x; 3Ob57/06p; 3Ob36/09d; 3Ob187/09k; 3Ob196/09h; 3Ob91/11w; 3Ob61/12k; 3Ob130/15m; 3Ob228/16z; 3Ob95/18v; 3Ob230/21a; 2022-01-26): »Im Liegenschaftsexekutionsverfahren erfolgt nach neuer Rechtslage (EO-Novelle 2000) die Bekanntgabe des Schätzwertes zwar gemäß § 62 letzter Halbsatz EO in Form eines Beschlusses, die Parteien des Exekutionsverfahrens und die in § 144 EO genannten Buchberechtigten haben jedoch kein Rekursrecht, sondern nur die Möglichkeit, gegen den ihnen bekannt gegebenen Schätzwert Einwendungen zu erheben. In einem solchen Fall hat der Exekutionsrichter nach § 145 EO vorzugehen. Selbst wenn Einwendungen gemäß § 144 EO erhoben wurden, ist die beschlussmäßige Festsetzung des Schätzwertes nicht vorgesehen; es ist über die Einwendungen auch dann nicht beschlussmäßig zu entscheiden, wenn sie der Richter als unzulässig oder unberechtigt ansieht.« Einordnung: Bekanntgabe des Schätzwerts als Beschluss, kein Rekurs, nur Einwendungen, dann § 145; bestätigt `beteiligt141` (Aufforderung) und `ergaenzung145`.
* §§ 144 und 145, OGH **RS0118674** (`ECLI:AT:OGH0002:2004:RS0118674`, 3Ob208/03i; 3Ob102/09k; 3Ob162/10k; 3Ob91/11w; 3Ob61/12k; 3Ob228/16z; 3Ob95/18v; 2018-05-23): »Wenn auch die Höhe des Schätzwerts mit einem Rekurs gegen das Versteigerungsedikt grundsätzlich nicht bekämpft werden kann, so kann doch mit einen solchen Rekurs insb die Verletzung des rechtlichen Gehörs durch Unterlassung der Aufforderung zur Geltendmachung von Einwendungen gegen den Schätzwert gemäß § 144 EO geltend gemacht werden.« Einordnung: Verletzung des Gehörs durch fehlende Aufforderung nach § 144; Rechtsmittel nicht modelliert.
* § 144, OGH **RS0002552** (`ECLI:AT:OGH0002:1987:RS0002552`, 3Ob76/87; 3Ob30/89; 3Ob11/94; 3Ob162/16v; 2016-09-22): »Richtet sich ein Rekurs, der nicht von der betreibenden Partei erhoben wird, gegen die Bestimmung des Schätzwertes, so ist Beschwerdegegenstand nicht der Betrag der betriebenen Forderung, sondern der Betrag, um den der Schätzwert nach dem Antrag des Rekurswerbers geändert werden soll.« Einordnung: Beschwerdegegenstand eines Rekurses gegen den Schätzwert; nicht modelliert.
* § 144, OGH **RS0002757** (`ECLI:AT:OGH0002:1955:RS0002757`, 1Ob587/55; 3Ob153/62; 3Ob41/83; 3Ob35/86; 3Ob63/06w; 3Ob177/11t; 2011-10-12): »Die Ausscheidung einer Sache mangels Zubehöreigenschaft ist spätestens bis zur Rechtskraft des Versteigerungsediktes möglich, weil von da an der Schätzwert der Liegenschaft endgültig festgestellt ist und jene Personen, die mit ihren Forderungen auf das Meistbot gewiesen sind, das Recht erlangen, daß der Befriedigungsfonds nicht geschmälert wird.« Einordnung: Ausscheidung einer Sache mangels Zubehöreigenschaft bis zur Rechtskraft des Edikts; nicht modelliert.
* § 144, OGH **RS0002776** (`ECLI:AT:OGH0002:1985:RS0002776`, 3Ob43/85; 3Ob89/89; 3Ob83/04h; 2004-06-29): »Wenn die Reallast der Wartung und Pflege vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen sein wird, kommt es bei der Ermittlung des der Versteigerung zugrunde zu legenden Schätzwertes der Liegenschaft nur darauf an, welchen Verkehrswert diese hat, wenn die Belastung aufrecht bleibt.« Einordnung: Bei einer ohne Anrechnung übernommenen Reallast zählt nur der Wert mit der Last; bestätigt § 143 Abs 2 (`ermitteln143`, übergehende Last).
* § 144, OGH **RS0002783** (`ECLI:AT:OGH0002:1983:RS0002783`, 6Ob602/82; 3Ob587/87; 1Ob20/91; 2Ob334/98a; 1999-11-25): »Der Wert einer Grunddienstbarkeit ist die Differenz zwischen dem Wert des herrschenden Grundstückes bei aufrechtem Bestand des Dienstbarkeitsrechtes und dem Wert des herrschenden Grundstückes ohne diese Dienstbarkeit.« Einordnung: Wert einer Grunddienstbarkeit als Differenz; Bewertung nicht modelliert.
* § 145, OGH **RS0002793** (`ECLI:AT:OGH0002:1979:RS0002793`, 1Ob757/78; 1Ob772/83; 8Ob618/84; 2Ob558/90; 3Ob4/05t; 2005-04-27): »Die Versteigerungsbedingungen legen jene Bedingungen fest, unter denen der Verkauf des Versteigerungsobjektes erfolgt. Sie entsprechen den Punkten eines Kaufvertrages bei der freiwilligen Veräußerung und legen den Inhalt des vom Gericht abzuschließenden publizistischen Verkaufsgeschäftes fest, denen sich der Ersteher gemäß § 194 Abs 3 EO unterwirft.« Einordnung: Inhalt der Versteigerungsbedingungen allgemein; nicht modelliert.
* § 145, OGH **RS0002821** (`ECLI:AT:OGH0002:1979:RS0002821`, 1Ob757/78; 3Ob30/00h; 2000-02-28): »Der Vorschrift des § 562 Geo über die Bezeichnung sonstiger Merkmale der zu versteigernden Liegenschaft im Versteigerungsedikt kann nicht die Bedeutung beigemessen werden, daß bei Unterbleiben oder Unvollständigkeit dieser Angaben die Liegenschaft nicht deutlich bezeichnet wäre. Ersichtlich sollen damit nur die Kauflustigen über die nähere Beschaffenheit der Liegenschaft unterrichtet werden.« Einordnung: Angaben im Versteigerungsedikt (§ 562 Geo); nicht modelliert.
* § 145, OGH **RS0002300** (`ECLI:AT:OGH0002:1962:RS0002300`, 3Ob81/62; 3Ob161/62; 3Ob43/65; 3Ob38/91; 1991-07-10): »Gegen die 1. Schätzwertbestimmung ist Rekurs unzulässig.« Einordnung: Gegen die erste Schätzwertbestimmung kein Rekurs; Rechtsmittel nicht modelliert.
* § 145, OGH **RS0002835** (`ECLI:AT:OGH0002:1937:RS0002835`, 1Ob1100/37; 1Ob945/53; 3Ob135/88; 1989-01-25): »Die Einstellung des Versteigerungsverfahrens nach § 145 Abs 1 EO ist ein Sonderfall der Einstellung des Versteigerungsverfahrens nach § 200 Z 3 EO. Eine neue Versteigerung kann daher vor Ablauf eines halben Jahres seit Einstellung nicht beantragt werden.« Einordnung: Nennt einen § 145 Abs 1 mit Einstellung, den der geltende § 145 (Ergänzung des Gutachtens, ein Satz) nicht hat: frühere Fassung (**Folgerung**; nach RS0002812 ging es um die Vorlage der Versteigerungsbedingungen); nicht modelliert.
* § 145, OGH **RS0002812** (`ECLI:AT:OGH0002:1989:RS0002812`, 3Ob135/88; 1989-01-25): »Das Versteigerungsverfahren ist nicht einzustellen, wenn die Versteigerungsbedingungen zwar nach Ablauf der gesetzten Frist, jedoch noch vor der Verfügung der Einstellung vorgelegt oder zu Protokoll erklärt werden.« Einordnung: Wie RS0002835 (frühere Fassung); nicht modelliert.
* § 145, OGH **RS0002806** (`ECLI:AT:OGH0002:1984:RS0002806`, 6Ob601/82; 8Ob618/84; 1985-01-25): »Der spätere Ersteher tritt erst durch die in seinem Ermessen gelegene Beteiligung am Bietvorgang in einer verpflichtenden Weise in den Verfahrensgang ein. Für ihn sind die Versteigerungsbedingungen eine dem Anbot des Verkäufers beim bürgerlich-rechtlichen Kauf vergleichbare Grundlage für die von ihm für seine Leistung zu erwartende Gegenleistung.« Einordnung: Stellung des späteren Erstehers zu den Versteigerungsbedingungen; nicht modelliert.
* § 145, OGH **RS0002838** (`ECLI:AT:OGH0002:1980:RS0002838`, 3Ob148/79; 1980-01-16): »Die Entscheidung über die Einstellung des Versteigerungsverfahrens gemäß § 145 Abs 1 EO ist keine bloß verfahrensleitende, jederzeit abänderbare Verfügung. Sie ist vielmehr eine der Rechtskraft fähige, mit den im § 200 Z 3 EO angeführten Rechtswirkungen verbundene Entscheidung, die im Rechtsmittelweg, nicht aber vom Erstgericht selbst wieder beseitigt werden kann.« Einordnung: Wie RS0002835 (frühere Fassung); nicht modelliert.
* § 145, OGH **RS0002819** (`ECLI:AT:OGH0002:1979:RS0002819`, 1Ob757/78; 1979-01-31): »Gegen die Erteilung des Zuschlages kann Widerspruch nicht deshalb erhoben werden, weil das Edikt die im § 562 Geo vorgeschriebenen näheren Angaben (zB den Hinweis, daß die Liegenschaft für einen bestimmten Gewerbebetrieb eingerichtet ist, bei landwirtschaftlichen Betrieben über die Größe der Stallungen, bei städtischen Liegenschaften über die Verwertungsart) nicht enthält.« Einordnung: Angaben im Edikt nach § 562 Geo; nicht modelliert.
* § 146, OGH **RS0002893** (`ECLI:AT:OGH0002:1984:RS0002893`, 5Ob683/83; 2Ob527/86; 3Ob139/90 (3Ob1104/90); 8Ob547/93; 1Ob221/99b; 7Ob125/00h; 5Ob191/03d; 5Ob209/10m; 5Ob48/19y; 2019-06-13): »Der Umfang der vom Ersteher zu übernehmenden persönlichen Dienstbarkeiten wird ausschließlich durch die Versteigerungsbedingungen bestimmt. Auf die Kenntnis des Erstehers vom Bestehen eines bloß obligatorischen Rechtes kann es dann nicht ankommen, wenn die Versteigerungsbedingungen dazu schweigen und die Last auch im Schätzwert keinen Niederschlag gefunden hat.« Einordnung: Umfang der übernommenen Dienstbarkeiten nach den Versteigerungsbedingungen; nicht modelliert.
* § 146, OGH **RS0116368** (`ECLI:AT:OGH0002:2002:RS0116368`, 3Ob318/01p; 3Ob267/02i; 3Ob83/04h; 5Ob138/08t; 5Ob281/08x; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Auch im Geltungsbereich der EO-Novelle 2000 ist an der bisherigen Rechtsprechung zu § 150 Abs 1 EO festzuhalten, dass eine im Grundbuch eingetragene Dienstbarkeit nur dann ohne Anrechnung auf das Meistbot zu übernehmen ist, wenn sie allen einverleibten Pfandrechten im Rang vorangeht. Dieser Grundsatz gilt auch dann, wenn das verbücherte Wohnungsrecht nur auf dem in Liegenschaftsexekution gezogenen Miteigentumsanteil einem Pfandrecht nachgeht, hingegen auf dem nicht in Liegenschaftsexekution gezogenen Miteigentumsanteil erstrangig ist.« Einordnung: Übernahme einer Dienstbarkeit ohne Anrechnung nur bei Vorrang vor allen Pfandrechten (§ 150); nicht modelliert.
* § 146, OGH **RS0101998** (`ECLI:AT:OGH0002:1996:RS0101998`, 3Ob17/96; 3Ob185/01d; 3Ob20/08z; 2008-02-27): »Ein Zwangsversteigerungsverfahren kann durch verfahrensleitende richterliche Verfügung derart getrennt werden, dass es für einzelne in Exekution gezogene Liegenschaften gesondert geführt wird. Die Einheit des Exekutionsverfahrens wird aber dadurch nicht beseitigt, sodass etwa ein berechtigter Antrag des Verpflichteten auf gemeinsame Versteigerung der Liegenschaften zur Aufhebung der Trennung führen musste. Der Trennungsbeschluss selbst ist unanfechtbar.« Einordnung: Trennung und gemeinsame Versteigerung mehrerer Liegenschaften; berührt § 146 Abs 1 Z 2, nicht eigens modelliert.
* § 146, OGH **RS0123421** (`ECLI:AT:OGH0002:2008:RS0123421`, 3Ob20/08z; 2008-02-27): »Ist ein rechtzeitiger Antrag nach § 146 Abs 1 Z 1 EO nach inhaltlicher Prüfung abgewiesen worden, steht dagegen der Rekurs offen. Ist der Antrag jedoch verspätet erfolgt und deswegen zurückgewiesen worden, kann ein verspäteter Antrag als Anregung verwertet und zum Anlass für ein amtswegiges Vorgehen genommen werden. Wird diese Anregung nicht aufgegriffen bzw erachtet das Gericht die Voraussetzungen für eine amtswegige Abänderung der Versteigerungsbedingungen als nicht gegeben, bleibt es bei den gesetzlichen Versteigerungsbedingungen, ohne dass darüber eine gesonderte Beschlussfassung zu erfolgen hat.« Einordnung: Verspäteter Antrag nach § 146 Abs 1 Z 1 als Anregung für amtswegiges Vorgehen; im Modell bleibt bei verspätetem Antrag (`rechtzeitig146`) die Festlegung von Amts wegen bei Offenkundigkeit möglich (`festlegungNach146`).
* § 146, OGH **RS0002903** (`ECLI:AT:OGH0002:1956:RS0002903`, 1Ob433/56; 3Ob61/77; 3Ob60/77; 3Ob18/88; 3Ob85/07g; 2007-08-16): »Werden Versteigerungsbedingungen, die eine abweichende Regelung enthalten, ohne Anordnung einer Tagsatzung der Beteiligten gerichtlich genehmigt und erwächst die Genehmigung in Rechtskraft, so sind die Versteigerungsbedingungen (trotz Verstoßes gemäß § 162 EO) für das weitere Verfahren verbindlich und unanfechtbar.« Einordnung: Rechtskräftig genehmigte abweichende Versteigerungsbedingungen sind verbindlich; nicht modelliert.
* § 146, OGH **RS0002872** (`ECLI:AT:OGH0002:1984:RS0002872`, 3Ob102/84; 3Ob89/89; 3Ob81/92 (3Ob82/92, 3Ob83/92); 1Ob13/94; 3Ob518/95; 3Ob318/01p; 3Ob267/02i; 3Ob85/07g; 2007-08-16): »Dienstbarkeiten und Reallasten, denen der Vorrang vor dem Befriedigungspfandrecht des in bester Priorität stehenden betreibenden Gläubigers zukommt, sind vom Ersteher nur dann ohne Anrechnung auf das Meistbot zu übernehmen (falls kein Antrag eines Berechtigten auf Abweichung von den Normativbedingungen gestellt und bewilligt wird), wenn sie zugleich allen anderen Pfandrechten vorgehen, oder wenn sie zwar anderen Pfandrechten nachstehen, aber durch die Überweisung derartiger Lasten an den Ersteher ohne Anrechnung auf das Meistbot nach Lage des Falles eine Benachteiligung der vorangehenden Gläubiger nicht bewirkt wird.« Einordnung: Übernahme vorrangiger Dienstbarkeiten und Reallasten ohne Anrechnung (§ 150); berührt § 146 Abs 1 Z 4, nicht eigens modelliert.
* § 146, OGH **RS0117235** (`ECLI:AT:OGH0002:2002:RS0117235`, 3Ob267/02i; 3Ob85/07g; 2007-08-16): »Die in § 146 Abs 1 EO idF EO-Novelle 2000 enthaltene Aufzählung der zulässigen Änderungen der gesetzlichen Versteigerungsbedingungen ist taxativ. Wurde keine der dort genannten Änderungen bewilligt oder angeordnet, sind der Zwangsversteigerung ohne weiters die gesetzlichen Versteigerungsbedingungen zugrunde zu legen (so bereits 3 Ob 318/01p).« Einordnung: Die Aufzählung des § 146 Abs 1 ist taxativ (siehe Spannungen, `festlegungNach146`).
* § 146, OGH **RS0002851** (`ECLI:AT:OGH0002:1983:RS0002851`, 3Ob85/83; 7Ob667/84; 3Ob162/97p; 3Ob30/00h; 3Ob85/07g; 2007-08-16): »Der Gegenstand der Versteigerung wird durch den Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes festgelegt.« Einordnung: Gegenstand der Versteigerung nach Bedingungen und Edikt; nicht modelliert.
* § 146, OGH **RS0005054** (`ECLI:AT:OGH0002:1992:RS0005054`, 3Ob98/92; 3Ob60/07f; 2007-05-23): »Versteigerungsbedingungen, wonach die Versteigerungskosten auf den Ersteher überwälzt werden sollen, sind unzulässig.« Einordnung: Überwälzung der Versteigerungskosten auf den Ersteher unzulässig; nach RS0117235 eine nicht genannte Änderung (`festlegungNach146`, `andere`).
* § 147, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Betrifft das Vadium, nicht den geltenden § 147 (Zubehör): frühere Gliederung (**Folgerung**); nicht modelliert.
* § 147, OGH **RS0121593** (`ECLI:AT:OGH0002:2006:RS0121593`, 3Ob175/06s; 2006-11-30): »Eine ganz geringfügige Unterschreitung des für das Vadium festgesetzten Mindestbetrags (hier: 0,30EUR) steht seiner Annahme durch das Exekutionsgericht nicht entgegen.« Einordnung: Betrifft das Vadium, nicht den geltenden § 147 (Zubehör): frühere Gliederung (**Folgerung**); nicht modelliert.
* § 147, OGH **RS0118351** (`ECLI:AT:OGH0002:2003:RS0118351`, 3Ob211/03f; 2003-11-26): »Die - wenn auch gesetzwidrige - Annahme von Bargeld als Vadium und die darauffolgende Erteilung des Zuschlags an den Meistbietenden berechtigen einen anderen Bieter nicht zum Widerspruch.« Einordnung: Betrifft das Vadium, nicht den geltenden § 147 (Zubehör): frühere Gliederung (**Folgerung**); nicht modelliert.
* § 147, OGH **RS0002933** (`ECLI:AT:OGH0002:1935:RS0002933`, 4Ob452/34; 1935-03-29): »Auch die als Vadium dienende Hypothek haftet für die Erfüllung aller vom Ersteher nach den Versteigerungsbedingungen übernommenen Verpflichtungen.« Einordnung: Betrifft das Vadium (Entscheidung von 1935), nicht den geltenden § 147: frühere Gliederung (**Folgerung**); nicht modelliert.

## Spannungen

### Die Aufzählung der Änderungen ist taxativ
**Art:** Ergänzung

**Wortlaut:** § 146 Abs 1 Satz 1 EO: „Das Gericht hat, wenn dadurch voraussichtlich ein höherer Erlös zu erzielen sein wird, auf Antrag oder, wenn dies in den Fällen der Z 1 bis 3a offenkundig ist, auch von Amts wegen nach Einvernahme des Verpflichteten, des betreibenden Gläubigers und aller Personen, für die nach Inhalt der dem Gericht darüber vorliegenden Urkunden auf der Liegenschaft oder dem Superädifikat dingliche Rechte begründet sind, festzulegen, dass“

**Rechtsprechung:** OGH RS0117235, 3 Ob 267/02i (zuletzt 3 Ob 85/07g, 16. 8. 2007): »Die in § 146 Abs 1 EO idF EO-Novelle 2000 enthaltene Aufzählung der zulässigen Änderungen der gesetzlichen Versteigerungsbedingungen ist taxativ.«

**Modell:** Der Text sagt, wann das Gericht festzulegen hat, nicht dass andere Änderungen unzulässig sind (kein ‚nur‘). `festlegungNach146` rechnet beide Sichten: eine nicht genannte Änderung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; `festlegung146` gibt dann `offen` (`festlegung146_taxativ`).

### Die zwei Jahre laufen bis zur Entscheidung des Erstgerichts
**Art:** Ergänzung

**Wortlaut:** § 142 Abs 1 Satz 1 EO: „Die Anordnung der Schätzung der Liegenschaft kann unterbleiben, wenn die Liegenschaft aus Anlass eines früheren gerichtlichen Verfahrens geschätzt wurde, seither nicht mehr als zwei Jahre verstrichen sind und eine wesentliche Veränderung der Beschaffenheit der Liegenschaft inzwischen nicht stattgefunden hat.“

**Rechtsprechung:** OGH RS0002709, 3 Ob 180/82, 26. 1. 1983 (zur früheren Jahresfrist): »Für die Einhaltung der Jahresfrist des § 142 EO kommt es nur auf den Tag der Entscheidung des (Erst-) Gerichtes an.«

**Modell:** Der Rechtssatz betrifft eine frühere Fassung mit einem Jahr; das Modell übernimmt nur den Endpunkt (**Folgerung**: der Wortlaut ‚seither‘ ist gleich geblieben). `zweiJahre142` rechnet vom Stichtag der früheren Schätzung (§ 141 Abs 1 Satz 2) bis zum Tag der Entscheidung des Erstgerichts (`unterbleiben142_grenzen`).

### Umfang der Haftung gegenüber dem Ersteher
**Art:** Einschränkung

**Wortlaut:** § 141 Abs 5 EO: „Der Sachverständige haftet nach § 1299 ABGB dem Ersteher und allen Beteiligten für Vermögensnachteile, die er ihnen durch pflichtwidrige Führung seines Amtes verursacht.“

**Rechtsprechung:** OGH RS0127857, 9 Ob 56/11t (zuletzt 3 Ob 170/17x, 20. 12. 2017): »Erfolgt der Zuschlag an den Ersteher zu einem Meistbot, das wegen eines vom Sachverständigen hervorgerufenen Irrtums zwar unter dem überhöhten, jedoch über dem richtigen Verkehrswert liegt, so hat der Sachverständige dem Ersteher gemäß § 141 Abs 5 EO für die Differenz zum richtigen Verkehrswert einzustehen.« Älter OGH RS0002841, 6 Ob 601/82 (zuletzt 9 Ob 56/11t, 29. 5. 2012): »Den im Liegenschaftszwangsversteigerungsverfahren gerichtlich bestellten Schätzungsgutachter trifft gegenüber dem späteren Ersteher in Ansehung der gutächtlichen Äußerung zur Schätzwertermittlung keine besondere Sorgfaltspflicht.«

**Modell:** Die Haftung dem Grunde nach rechnet `haftung141` nach dem Wortlaut: pflichtwidrige Führung ist eine Wertung, in die eine Abweichung innerhalb der Toleranzgrenze fällt (RS0002841, **Folgerung**). Der Umfang (die Differenz zum richtigen Verkehrswert) ist nicht modelliert. Die ältere Linie (RS0002841, RS0002715, RS0002721) verneint den Rechtswidrigkeitszusammenhang für Vertrauensschäden; dieselbe Entscheidung 9 Ob 56/11t stützt die Haftung auf Abs 5. Sie ist keine eigene Sicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Liegenschaft‘ und § 238:** Wie in `EO.Versteigerung133` behandelt das Modell das Wort überall gleich (`Versteigerung133.liegenschaft238`): beim Anteil, beim Baurecht und beim Superädifikat `offen`, wo die Liegenschaft eine Folge hat, außer der Satz nennt den Gegenstand selbst (§ 143 Abs 4: Liegenschaft, Superädifikat, Baurecht; § 146 Abs 1 Satz 1: Superädifikat). Darum sind beim Superädifikat die dinglich Berechtigten vor der Änderung der Versteigerungsbedingungen einzuvernehmen, zur Befundaufnahme aber `offen` (`beteiligt141_superaedifikat`).
* **Sollfrist (§ 140 Abs 1):** ‚soll nicht vor Ablauf von drei Wochen‘ ist eine Sollvorschrift für das Gericht: das Modell rechnet nur ihr Ende (21 Tage nach dem Tag der Bewilligung, ohne Verschiebung auf einen Werktag) und ob ein Tag davor liegt (`vorAblauf140`), ohne Rechtsfolge.
* **Bild (§ 141 Abs 4 Satz 1):** ‚bei Gebäuden auch einen Grundriss sowie zumindest ein Bild‘: ob ‚bei Gebäuden‘ auch das Bild betrifft, sagt der Text nicht: `Lesart141`, beide gerechnet (`gutachten141`).
* **‚seither‘ (§ 142 Abs 1 Satz 1):** Das Modell rechnet ab dem Stichtag der früheren Schätzung, dem Tag ihrer Befundaufnahme (§ 141 Abs 1 Satz 2); zwei Jahre nach `Grundlagen.Datum.plusMonate` (24 Monate, gleicher Monatstag, sonst Monatsende). Am Tag mit derselben Zahl sind ‚nicht mehr als zwei Jahre‘ verstrichen.
* **Verspätete Erklärung (§ 144 Abs 2):** ‚kann binnen 14 Tagen‘ sagt nicht, dass eine spätere Erklärung unwirksam ist (kein ‚nur‘): verspätet ‚nicht geregelt‘ (`erklaerung144`).
* **Vor dem Ablauf der Einwendungsfrist (§ 145):** ‚spätestens nach Ablauf‘ verpflichtet erst nach dem Ablauf; davor darf das Gericht schon handeln (‚nicht geregelt‘, `ergaenzung145`).
* **Zustimmung (§ 146 Abs 1 Z 4 und 5):** ‚erforderlich‘ ist eine notwendige Bedingung: ohne Zustimmung `ausgeschlossen`, auch auf Antrag; ohne höheren Erlös folgt aus der Zustimmung allein nichts.

## Befunde

* **Anordnung und Sollfrist (`anordnung140_beispiele`, `vorAblauf140_grenzen`, `unterlagen140_beispiele`):** Bewilligung am 1. 12. 2026: eine Schätzung bis zum 22. 12. läge vor dem Ablauf der drei Wochen.
* **Zubehör (`zubehoer140_beispiele`, `beschreibung140_beispiele`, `zubehoer147_beispiele`):** Zubehör nach § 294 ABGB in beiden Lesarten; eine Nebensache eines anderen Eigentümers ist nach dem Wortlaut des § 294 Zugehör, nach der Rechtsprechung kein Zubehör (`offen`); eine nach § 297a ABGB angemerkte Maschine ist kein Zubehör. Dieselbe Wertung entscheidet, ob das Pfandrecht nach § 147 Abs 1 Satz 2 erlischt. Nachgezogen mit EO Paket 13: Ist der Eigentümer der Nebensache Miteigentümer der Liegenschaft (Eingabe), ist sie nach RS0003780 auch nach der Rechtsprechung Zubehör (`ABGB.SachenBeweglichkeit.istZugehoerMit294`); `zubehoer140` rechnet damit für alle Eingaben wie `Unpfaendbar250.zubehoer252` (§ 252 EO, Satz dort).
* **Beteiligte (`beteiligt141_beispiele`, `beteiligt141_wie_146`, `beteiligt141_superaedifikat`, `einvernahme146_beispiele`):** Außer beim Superädifikat sind zur Befundaufnahme, zur Bekanntgabe und zur Aufforderung dieselben Personen beteiligt wie bei der Einvernahme nach § 146 (für alle Personen).
* **Gutachten und Haftung (`sachverstaendige141_beispiele`, `oeffnen141_beispiele`, `gutachten141_beispiele`, `haftung141_beispiele`):** Ohne Gebäude ist das Bild nach den beiden Lesarten `offen`.
* **Öffnen mit § 26 und § 26a (`zeugen141_beispiele`):** Beim erlaubten Öffnen ohne Anwesende sind zwei Zeugen beizuziehen und ist der Gläubiger zum Kostenvorschuss aufzufordern; gerechnet sind von dem sinngemäßen Verweis § 26 Abs 1 Satz 3 und § 26a Abs 2 Satz 1, bei der Besichtigung nach § 176 Abs 3 Satz 2 rechnet `EO.Edikt167` mit denselben Funktionen (`Edikt167.zeugen176`, `Edikt167.vorschuss176`).
* **Zwei Jahre (`unterbleiben142_grenzen`, `zubehoer142_beispiele`, `folge142_beispiele`):** Stichtag 15. 12. 2024: Entscheidung am 15. 12. 2026 innerhalb, am 16. 12. nicht; Stichtag 29. 2. 2024: bis 28. 2. 2026.
* **Umfang (`ermitteln143_beispiele`):** Geht eine Last von Rechts wegen über, ist nur der Wert mit der Last zu ermitteln.
* **Fristen (`erklaerung144_feiertag`, `ergaenzung145_grenzen`, `rechtzeitig146_feiertag`):** Rechnerisches Ende am Feiertag 8. 12. 2026: am 9. 12. noch rechtzeitig (§ 126 Abs 2 ZPO), ab 10. 12. abgelaufen.
* **Beschreibung des Zubehörs, nachgezogen mit EO Paket 13 (`schritt140_beispiele`, `schritt140_wie_253`, `schritt140_wie_254_257`):** § 140 Abs 3 Satz 2 rechnet über `Pfaendung253` (§ 253 `NOR40237113`, § 254 `NOR12038132`, § 257 `NOR40237115`): Ist das Zubehör sicher zu beschreiben, macht der Sachverständige für alle Angaben dieselben Angaben wie im Pfändungsprotokoll und legt es vor; das Gericht merkt nur bereits gepfändetes Zubehör an. Ist die Zubehöreigenschaft offen, werden die Pflichten `offen`. Nicht gerechnet sind § 253 Abs 1 Satz 3 (Pfändungsmarken), Abs 3 (Rechte Dritter) und Abs 4 (Verständigung, Ablichtung): ob sie bei der Beschreibung durch den Sachverständigen ‚sinngemäß‘ passen, lässt der Text offen.
* **Versteigerungsbedingungen (`festlegung146_taxativ`, `festlegung146_beispiele`):** Bei offenkundigem höherem Erlös in den Fällen der Z 1 bis 3a auch ohne Antrag; Z 4 und 5 nie von Amts wegen und nie ohne Zustimmung.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Versteigerung133`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚nur‘, ‚entfällt‘, ‚erforderlich‘ fehlt) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`; die Fristen des § 144 und des § 146 Abs 2 wie § 56 (Tag der Zustellung oder Bekanntgabe zählt nicht, ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO, `Fristart78.ende78`).

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, `-j 1`): 114 Mutanten, 96 gültig, 91 getötet, 5 überlebt, 18 ungültig (Fehler in einer Definition). Ein Überlebender war echt (`zweiJahre142`: ‚≤‘ statt ‚<‘ bei der Entscheidung am Stichtag); seither prüft `unterbleiben142_grenzen` diesen Tag, Nachlauf `--def zweiJahre142`: 7 Mutanten, 6 gültig, 6 getötet. Die übrigen 4 sind gleichwertig: sie vertauschen symmetrische Argumente (`beide5b` in `gutachten141`, `Wertung.und` in `ergaenzung145` und `festlegungNach146`, `Wertung.oder` in `festlegungNach146`). Nachlauf 21. Dezember 2026 für § 141 Abs 3a Satz 2 (`--def zeugen141 --def vorschuss141`): 12 Mutanten, 10 gültig, 9 getötet, 1 überlebt, 2 ungültig; der Überlebende vertauscht die Argumente von `Vollzugsort25b.zeugenPflicht26` (‚oder‘, gleichwertig). Der Satz ist `zeugen141_beispiele`; `EO.Edikt167` ruft die beiden Funktionen für § 176 Abs 3 Satz 2 auf. Nachlauf mit EO Paket 13 für § 140 Abs 3 Satz 2 (`--def schritt140`, Verzeichnis `~/scratch/mut/eo/Schaetzung140-p13`): 8 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 3 ungültig; nach dem Review mit den allquantifizierten Sätzen `schritt140_wie_253` und `schritt140_wie_254_257` erneut 8, 5, 5, 0, 3. Nachlauf mit EO Paket 13 für `zubehoer140` (Option `--def`, Verzeichnis `~/scratch/mut/eo/Schaetzung140z`): 8 Mutanten, 8 gültig, 7 getötet, 1 überlebt; der Überlebende ist gleichwertig (negiertes Miteigentum in der Lesart des Wortlauts, die es nicht liest).

## Nicht modelliert

Nicht abgebildet sind die Bewertung selbst (Verfahren, Werte und Beträge), die Rechtsmittel gegen den Schätzwert und die Neuschätzung (RS0116953, RS0002300, RS0002826, RS0002836) (die Rechtsmittelbeschränkung des § 239 Abs 1 Z 3 und ihre Grenze nach RS0002693 rechnet `Ausfolgung235.rekursNach239`), die Folge eines nicht erlegten Kostenvorschusses (RS0002844), der Umfang der Haftung des Sachverständigen (RS0127857), der Inhalt der Versteigerungsbedingungen und des Edikts (RS0002793, RS0002851) und die Wirkung der Beschreibung des Zubehörs gegen Dritte (RS0002802, RS0002816) und vom sinngemäßen Verweis in § 141 Abs 3a Satz 2 alles außer den Zeugen (§ 26 Abs 1 Satz 3) und dem Kostenvorschuss (§ 26a Abs 2 Satz 1), etwa die Arbeitskräfte und Kosten (§ 26a Abs 2 Satz 2 und Abs 3); welche weiteren Teile ‚sinngemäß‘ passen, lässt der Text offen. Vom sinngemäßen Verweis in § 140 Abs 3 Satz 2 sind § 253 Abs 1 Satz 3, Abs 3 und Abs 4 nicht gerechnet (nachgezogen mit EO Paket 13, `schritt140`).

* @nicht-modelliert p141/abs1/satz1: Die Schätzung nach dem Liegenschaftsbewertungsgesetz ist eine Bewertung, keine Rechtsfolge; das Gesetz ist nicht abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140, 141, 142, 143, 144, 145, 146, 147 EO, OGH RS0117235, RS0002709, RS0127857 | `festlegung146_taxativ`, `unterbleiben142_grenzen`, `rechtzeitig146_feiertag`, `erklaerung144_feiertag`, `beteiligt141_wie_146`, `zubehoer140_beispiele`, `zeugen141_beispiele`

namespace AustrianLawLean.EO.Schaetzung140

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (Einleitung133 liegenschaft238)

/-! ## Anordnung und Vorbereitung der Schätzung (§ 140) -/

/-- **§ 140 Abs 1 erster Halbsatz:** Hat das Exekutionsgericht die Schätzung anzuordnen? Bei der Liegenschaft `besteht`; beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`: `offen`). Ob die Anordnung nach § 142 unterbleiben kann, rechnet `unterbleiben142`.
    * @key p140/abs1 -/
def anordnung140 (g : Gegenstand97) : Ausgang :=
  liegenschaft238 g .besteht

/-- **§ 140 Abs 1 zweiter Halbsatz (Sollfrist):** Der letzte Tag der drei Wochen seit der Bewilligung der Versteigerung (`Versteigerung133.Einleitung133`); der Tag der Bewilligung zählt nicht. Sollvorschrift für das Gericht, keine Frist für eine Parteihandlung: ohne Verschiebung auf einen Werktag (wie `ZPO.Ehesachen460`).
    * @key p140/abs1 -/
def sollfristEnde140 (e : Einleitung133) : Ende :=
  .am (e.bewilligung.val.toTag + 21)

/-- **§ 140 Abs 1 zweiter Halbsatz:** Läge eine Schätzung am Tag vor dem Ablauf der drei Wochen (`sollfristEnde140`), entgegen ‚soll nicht‘? `ja` bis zum letzten Tag der Frist, danach `nein`. Eine Rechtsfolge der Überschreitung nennt der Text nicht.
    * @key p140/abs1 -/
def vorAblauf140 (e : Einleitung133) (tag : KalenderTag) : Wertung :=
  (sollfristEnde140 e).rechtzeitig tag.val.toTag

/-- Wen § 140 Abs 2 zu den Unterlagen verpflichtet. -/
inductive Pflichtiger140 where
  /-- Der Sachverständige: die Unterlagen beizuschaffen (Satz 1). -/
  | sachverstaendiger
  /-- Der Verpflichtete: die Unterlagen zu übergeben und Aufklärungen zu erteilen (Satz 2). -/
  | verpflichteter
  /-- Die Behörden: die Unterlagen zu überlassen (Satz 3). -/
  | behoerde
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 140 Abs 2 Satz 1 bis 3:** Ist die Person zu den Unterlagen für die Schätzung der Liegenschaft verpflichtet? Sachverständiger, Verpflichteter und Behörden: `besteht`, beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`); andere: Abs 2 sagt nichts.
    * @key p140/abs2/satz1
    * @key p140/abs2/satz2
    * @key p140/abs2/satz3 -/
def unterlagen140 (g : Gegenstand97) : Pflichtiger140 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => liegenschaft238 g .besteht

/-- **§ 140 Abs 3 Satz 1 mit §§ 294 bis 297a ABGB:** Ist die Sache Zubehör der Liegenschaft? Eine Maschine mit wirksamer Anmerkung nach § 297a ABGB gilt nicht als Zugehör (`ABGB.SachenBeweglichkeit.keinZugehoer297a`): `nein`. Sonst nach § 294 ABGB (`ABGB.SachenBeweglichkeit.istZugehoerMit294`) in beiden Lesarten (Wortlaut: Zuwachs oder bestimmte Nebensache; Rechtsprechung: Nebensache, kein Bestandteil, räumlich zugeordnet, gleicher Eigentümer oder Eigentümer, der Miteigentümer der Liegenschaft ist, Tatsache, RS0003780): stimmen sie überein, deren Ergebnis, sonst `offen`.
    * @key p140/abs3/satz1 -/
def zubehoer140 (v : ABGB.SachenBeweglichkeit.Verbindung294) (miteigentuemer maschineAngemerkt : Bool) : Wertung :=
  if ABGB.SachenBeweglichkeit.keinZugehoer297a maschineAngemerkt = .ja then .nein
  else
    match ABGB.SachenBeweglichkeit.istZugehoerMit294 .wortlaut v miteigentuemer,
      ABGB.SachenBeweglichkeit.istZugehoerMit294 .zubehoerNachRechtsprechung v miteigentuemer with
    | true, true => .ja
    | false, false => .nein
    | _, _ => .offen

/-- **§ 140 Abs 3 Satz 1:** Ist die Sache zugleich mit der Schätzung zugunsten der vollstreckbaren Forderung zu beschreiben und zu schätzen? Befindet sie sich auf der Liegenschaft (Tatsache) und ist sie Zubehör (Wertung, etwa `zubehoer140`): `besteht`, offen `offen`; kein Zubehör oder nicht auf der Liegenschaft: Satz 1 sagt nichts. Beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`).
    * @key p140/abs3/satz1 -/
def beschreibung140 (g : Gegenstand97) (aufLiegenschaft : Bool) (zubehoer : Wertung) : Ausgang :=
  if aufLiegenschaft then liegenschaft238 g (folgeWenn zubehoer) else .nichtGeregelt

/-- Ein Schritt der Beschreibung des Liegenschaftszubehörs, auf den § 140 Abs 3 Satz 2 verweist. -/
inductive Schritt140 where
  /-- Das Gericht: Anmerkung auf dem vorhandenen Pfändungsprotokoll (§ 257 Abs 1 Satz 1). -/
  | anmerkung
  /-- Das Gericht: eine Angabe in dieser Anmerkung (§ 257 Abs 1 Satz 2). -/
  | angabeAnmerkung (a : Pfaendung253.Angabe257)
  /-- Der Sachverständige: eine Angabe des Protokolls (§ 253 Abs 1 Satz 2 und Abs 2). -/
  | angabe (a : Pfaendung253.Angabe253)
  /-- Der Sachverständige: Vorlage des Protokolls an das Exekutionsgericht (§ 254 Abs 2). -/
  | vorlage
  deriving DecidableEq, Repr

/-- **§ 140 Abs 3 Satz 2:** Ist dieser Schritt bei der Beschreibung des Zubehörs zu setzen? Nur wenn das Zubehör nach Satz 1 zu beschreiben ist (`beschreibung140`); dann rechnen die Schritte sinngemäß über `Pfaendung253`: das Gericht merkt bereits gepfändetes Zubehör (Tatsache) auf dem vorhandenen Pfändungsprotokoll an (`Pfaendung253.weg257`, Angaben `Pfaendung253.anmerkung257`), der Sachverständige macht die Angaben des § 253 (`Pfaendung253.pflicht253`) und legt das Protokoll vor (`Pfaendung253.vorlage254`). Ist die Beschreibung `offen`, wird eine Pflicht `offen`; sagt Satz 1 nichts, sagt auch Satz 2 nichts. Nicht gerechnet sind § 253 Abs 1 Satz 3, Abs 3 und Abs 4: ob sie ‚sinngemäß‘ passen, lässt der Text offen.
    * @key p140/abs3/satz2 -/
def schritt140 (g : Gegenstand97) (aufLiegenschaft : Bool) (zubehoer : Wertung) (bereitsGepfaendet : Bool) (s : Schritt140) : Ausgang :=
  let r : Ausgang := match s with
    | .anmerkung => Pfaendung253.weg257 bereitsGepfaendet .anmerkung
    | .angabeAnmerkung a => if bereitsGepfaendet then Pfaendung253.anmerkung257 a else .nichtGeregelt
    | .angabe a => Pfaendung253.pflicht253 a
    | .vorlage => Pfaendung253.vorlage254 true
  match beschreibung140 g aufLiegenschaft zubehoer, r with
  | .besteht, x => x
  | .offen, .besteht => .offen
  | .offen, x => x
  | _, _ => .nichtGeregelt

/-! ## Vornahme der Schätzung (§ 141) -/

/-- **§ 141 Abs 2:** Sind besondere Sachverständige beizuziehen? Sind Grundstücke verschiedener Kulturgattung, Flächenwidmung oder Nutzung zu schätzen (Tatsache), wenn es zur richtigen Ermittlung des Wertes unerlässlich erscheint (Wertung): `besteht`; sonst sagt Abs 2 nichts.
    * @key p141/abs2 -/
def sachverstaendige141 (verschiedeneArten : Bool) (unerlaesslich : Wertung) : Ausgang :=
  if verschiedeneArten then folgeWenn unerlaesslich else .nichtGeregelt

/-- Wen §§ 141, 144 und 146 beteiligen. -/
inductive Person141 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Wer nach den dem Gericht vorliegenden Urkunden dingliche Rechte und Lasten am Objekt hat. -/
  | dinglichBerechtigter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was das Gericht der Person gegenüber tun könnte (§ 141 Abs 3, § 144 Abs 1). -/
inductive Handlung141 where
  /-- Laden zur Befundaufnahme und Beschreibung (§ 141 Abs 3). -/
  | ladung
  /-- Zugleich von der Bewilligung der Versteigerung verständigen (§ 141 Abs 3). -/
  | verstaendigung
  /-- Den Schätzwert bekanntgeben (§ 144 Abs 1 Satz 1). -/
  | bekanntgabe
  /-- Auffordern, Einwendungen binnen einer festzusetzenden Frist geltend zu machen (§ 144 Abs 1 Satz 2). -/
  | aufforderung
  deriving DecidableEq, Repr

/-- **§ 141 Abs 3 und § 144 Abs 1 Satz 1 und 2:** Ist die Handlung der Person gegenüber geboten? Laden, Bekanntgabe und Aufforderung: Verpflichteter und betreibender Gläubiger `besteht`; wer nach den vorliegenden Urkunden dingliche Rechte und Lasten ‚auf der Liegenschaft‘ hat, `besteht`, beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Die gleichzeitige Verständigung von der Bewilligung nennt Abs 3 nur für die dinglich Berechtigten (den Parteien ist die Bewilligung nach § 136 Abs 1 Satz 1 zugestellt). Andere: nicht geregelt. Die Länge der Einwendungsfrist ist ‚festzusetzen‘ (Eingabe von `ergaenzung145`).
    * @key p141/abs3
    * @key p144/abs1/satz1
    * @key p144/abs1/satz2 -/
def beteiligt141 (g : Gegenstand97) (h : Handlung141) : Person141 → Ausgang
  | .sonstiger => .nichtGeregelt
  | .dinglichBerechtigter => liegenschaft238 g .besteht
  | _ => if h = .verstaendigung then .nichtGeregelt else .besteht

/-- **§ 141 Abs 3a Satz 1:** Dürfen verschlossene Haus- und Wohnungstüren geöffnet werden, auch wenn ein Dritter die Liegenschaft bewohnt? Bewohnt ein Dritter (Tatsache), ist ihm der Zeitpunkt der Schätzung bekannt gegeben worden und sind die Türen zu diesem Zeitpunkt verschlossen: `besteht`. Sonst sagt Satz 1 nichts (‚auch dann‘: ohne Dritten gilt § 26 unmittelbar, `Vollzugsort25b.oeffnen26`).
    * @key p141/abs3a/satz1 -/
def oeffnen141 (drittBewohnt bekanntgegeben verschlossen : Bool) : Ausgang :=
  if drittBewohnt && bekanntgegeben && verschlossen then .besteht else .nichtGeregelt

/-- **§ 141 Abs 3a Satz 2 mit § 26 Abs 1 Satz 3 (sinngemäß):** Sind beim Öffnen zwei Zeugen beizuziehen? Ist das Öffnen erlaubt (Ausgang, etwa `oeffnen141`), wie `Vollzugsort25b.zeugenPflicht26`; ist es `offen`, dann `offen`, außer jemand der Genannten ist anwesend; sonst ‚nicht geregelt‘.
    * @key p141/abs3a/satz2 -/
def zeugen141 (oeffnung : Ausgang) (verpflichteterAnwesend angehoerigerAnwesend : Bool) : Ausgang :=
  match oeffnung with
  | .besteht => Vollzugsort25b.zeugenPflicht26 verpflichteterAnwesend angehoerigerAnwesend
  | .offen => if verpflichteterAnwesend || angehoerigerAnwesend then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- **§ 141 Abs 3a Satz 2 mit § 26a Abs 2 Satz 1 (sinngemäß):** Ist der betreibende Gläubiger zum Erlag eines Kostenvorschusses für das Öffnen aufzufordern? Wie `Vollzugsort25b.vorschuss26a` mit dem Öffnen nach `oeffnen141`.
    * @key p141/abs3a/satz2 -/
def vorschuss141 (drittBewohnt bekanntgegeben verschlossen : Bool) : Ausgang :=
  Vollzugsort25b.vorschuss26a (oeffnen141 drittBewohnt bekanntgegeben verschlossen)

/-- Was das Gutachten enthalten und wie es übermittelt werden muss (§ 141 Abs 4). -/
inductive Teil141 where
  /-- Ein Lageplan (Satz 1). -/
  | lageplan
  /-- Bei Gebäuden ein Grundriss (Satz 1). -/
  | grundriss
  /-- Zumindest ein Bild (Satz 1). -/
  | bild
  /-- Das Gutachten auch in elektronischer Form (Satz 2). -/
  | elektronischesGutachten
  /-- Eine Kurzfassung, auch in elektronischer Form (Satz 2). -/
  | kurzfassung
  deriving DecidableEq, Repr

/-- Worauf sich ‚bei Gebäuden‘ in § 141 Abs 4 Satz 1 bezieht (Lesart, keine Voreinstellung). -/
inductive Lesart141 where
  /-- Nur auf den Grundriss; ein Bild ist immer aufzunehmen. -/
  | nurGrundriss
  /-- Auf den Grundriss und das Bild. -/
  | grundrissUndBild
  deriving DecidableEq, Repr

/-- **§ 141 Abs 4 Satz 1 und 2 (je Lesart):** Muss der Sachverständige den Teil aufnehmen oder übermitteln? Lageplan, elektronisches Gutachten und Kurzfassung: `besteht`; Grundriss bei Gebäuden (Tatsache) `besteht`, sonst nicht geregelt; das Bild immer (`nurGrundriss`) oder nur bei Gebäuden (`grundrissUndBild`).
    * @key p141/abs4/satz1
    * @key p141/abs4/satz2 -/
def gutachtenNach141 (l : Lesart141) (gebaeude : Bool) : Teil141 → Ausgang
  | .grundriss => if gebaeude then .besteht else .nichtGeregelt
  | .bild => if gebaeude || l = .nurGrundriss then .besteht else .nichtGeregelt
  | _ => .besteht

/-- **§ 141 Abs 4 Satz 1 und 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p141/abs4/satz1
    * @key p141/abs4/satz2 -/
def gutachten141 (gebaeude : Bool) (t : Teil141) : Ausgang :=
  beide5b (gutachtenNach141 .nurGrundriss gebaeude t) (gutachtenNach141 .grundrissUndBild gebaeude t)

/-- Wem der Sachverständige haften könnte (§ 141 Abs 5). -/
inductive Geschaedigter141 where
  /-- Der Ersteher. -/
  | ersteher
  /-- Ein Beteiligter des Versteigerungsverfahrens. -/
  | beteiligter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 141 Abs 5:** Haftet der Sachverständige der Person nach § 1299 ABGB? Dem Ersteher und allen Beteiligten für Vermögensnachteile (Tatsache), die er ihnen durch pflichtwidrige Führung seines Amtes (Wertung) verursacht: `besteht`. Ohne Nachteil und anderen gegenüber sagt Abs 5 nichts. Der Umfang (OGH RS0127857: die Differenz zum richtigen Verkehrswert) ist nicht modelliert.
    * @key p141/abs5 -/
def haftung141 (p : Geschaedigter141) (nachteil : Bool) (pflichtwidrig : Wertung) : Ausgang :=
  if p = .sonstiger || !nachteil then .nichtGeregelt else folgeWenn pflichtwidrig

/-! ## Unterbleiben der Schätzung (§ 142) -/

/-- **§ 142 Abs 1 Satz 1 (zwei Jahre):** Sind seit der früheren Schätzung (ihr Stichtag, der Tag der Befundaufnahme nach § 141 Abs 1 Satz 2) bis zum Tag der Entscheidung des Erstgerichts (OGH RS0002709) ‚nicht mehr als zwei Jahre verstrichen‘? Bis zum Tag mit derselben Zahl zwei Jahre später (`Grundlagen.Datum.plusMonate`, 24 Monate) `true`, danach `false`. Entscheidung vor der Schätzung: `none`.
    * @key p142/abs1/satz1
    * @key p141/abs1/satz2 -/
def zweiJahre142 (stichtag entscheidung : KalenderTag) : Option Bool :=
  if entscheidung.val.toTag < stichtag.val.toTag then none
  else some (decide (entscheidung.val.toTag ≤ (Datum.plusMonate stichtag.val 24).toTag))

/-- **§ 142 Abs 1 Satz 1:** Kann die Anordnung der Schätzung unterbleiben? Wurde die Liegenschaft aus Anlass eines früheren gerichtlichen Verfahrens geschätzt (Stichtag; keine solche Schätzung: `none`), sind seither nicht mehr als zwei Jahre verstrichen (`zweiJahre142`) und hat eine wesentliche Veränderung der Beschaffenheit nicht stattgefunden (Wertung): `besteht` (Befugnis). Fehlt eine Voraussetzung, sagt Satz 1 nichts; dann bleibt § 140 Abs 1. Beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Entscheidung vor der Schätzung: `none`.
    * @key p142/abs1/satz1
    * @key p141/abs1/satz2 -/
def unterbleiben142 (g : Gegenstand97) (frueher : Option KalenderTag) (entscheidung : KalenderTag) (veraendert : Wertung) :
    Option Ausgang :=
  match frueher with
  | none => some .nichtGeregelt
  | some s =>
    (zweiJahre142 s entscheidung).map fun innerhalb =>
      if innerhalb then liegenschaft238 g (folgeWenn (Wertung.nicht veraendert)) else .nichtGeregelt

/-- **§ 142 Abs 1 Satz 2:** Kann von der neuerlichen Beschreibung und Schätzung des Zubehörs abgesehen werden? ‚Unter der gleichen Voraussetzung‘ (`unterbleiben142`), wenn sich Beschaffenheit und Umfang des Zubehörs nicht wesentlich geändert haben (Wertung): `besteht`; ist eine der beiden offen, `offen`; sonst nicht geregelt.
    * @key p142/abs1/satz2 -/
def zubehoer142 (g : Gegenstand97) (frueher : Option KalenderTag) (entscheidung : KalenderTag) (veraendert zubehoerVeraendert : Wertung) :
    Option Ausgang :=
  (unterbleiben142 g frueher entscheidung veraendert).map fun x =>
    match x with
    | .besteht => folgeWenn (Wertung.nicht zubehoerVeraendert)
    | .offen => if zubehoerVeraendert = .ja then .nichtGeregelt else .offen
    | _ => .nichtGeregelt

/-- Was § 142 Abs 2 in einem solchen Fall anordnet. -/
inductive Folge142 where
  /-- Das Ergebnis der früheren Beschreibung und Schätzung wird zugrunde gelegt. -/
  | zugrundelegen
  /-- Die Beschreibung des Zubehörs wird durch Anmerkung auf dem früheren Protokoll vollzogen. -/
  | anmerkungProtokoll
  deriving DecidableEq, Repr

/-- **§ 142 Abs 2:** Gilt die Folge? Ist die Schätzung unterblieben (Tatsache), wird das frühere Ergebnis zugrunde gelegt; ist von der Beschreibung des Zubehörs abgesehen worden (Tatsache), wird sie durch Anmerkung auf dem früheren Protokoll vollzogen: je `besteht`, sonst nicht geregelt.
    * @key p142/abs2 -/
def folge142 (unterblieben zubehoerAbgesehen : Bool) : Folge142 → Ausgang
  | .zugrundelegen => if unterblieben then .besteht else .nichtGeregelt
  | .anmerkungProtokoll => if zubehoerAbgesehen then .besteht else .nichtGeregelt

/-- Die Teile des Verfahrens (§ 142 Abs 3). -/
inductive Teil142 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 142 Abs 3:** Ist der Teil vor der Beschlussfassung einzuvernehmen? Ohne Antrag (`none`) beide Teile; liegt ein Antrag eines Teils vor, dessen Gegner: `besteht`. Den Antragsteller nennt Abs 3 nicht.
    * @key p142/abs3 -/
def einvernahme142 (antragVon : Option Teil142) (t : Teil142) : Ausgang :=
  match antragVon with
  | none => .besteht
  | some a => if a = t then .nichtGeregelt else .besteht

/-! ## Umfang der Schätzung (§ 143) -/

/-- Welcher Wert ermittelt werden könnte (§ 143). -/
inductive Wert143 where
  /-- Der Wert der Liegenschaft bei Aufrechterhaltung der Belastungen (Abs 1 Satz 1, Abs 2 Satz 1). -/
  | mitLasten
  /-- Der Wert ohne die Belastungen (Abs 1 Satz 1). -/
  | ohneLasten
  /-- Der Kapitalbetrag einer Dienstbarkeit, eines Ausgedinges, einer Reallast, eines eingetragenen Bestandrechts oder des Baurechts für sich (Abs 1 Satz 2, Abs 2 Satz 2). -/
  | lastFuerSich
  /-- Die auf Grund von (Abgaben)bescheiden mit dinglicher Wirkung lastenden Beträge (Abs 1 Satz 3). -/
  | abgaben
  /-- Der Wert jedes Grundbuchskörpers für sich und aller zusammen als wirtschaftliche Einheit (Abs 3). -/
  | einheit
  /-- Der Wert einzelner Grundstücke, Gruppen, gemeinsam zu versteigernder Eigentumswohnungen oder Anteile (Abs 4). -/
  | einzeln
  deriving DecidableEq, Repr

/-- **§ 143 Abs 1 bis 4:** Ist der Wert zu ermitteln? Abs 1: mit und ohne Belastungen, die Lasten für sich, die Abgabenbeträge (‚soweit‘ der Gläubiger kein Vorzugspfandrecht genießt, Tatsache; mit Vorzugspfandrecht sagt Satz 3 nichts). Abs 2: Haften Lasten, die von Rechts wegen auf den Ersteher übergehen (Tatsache), ist ‚nur‘ der Wert mit der Last zu ermitteln, der ohne Last und die abgesonderte Schätzung des Rechts entfallen (`ausgeschlossen`). Abs 3: bei mehreren Grundbuchskörpern, die eine wirtschaftliche Einheit bilden (Tatsache), `besteht`. Abs 4: wenn offenkundig ein höherer Erlös erzielt wird (Wertung), `besteht`; Abs 4 nennt Liegenschaft, Superädifikat und Baurecht selbst. Die übrigen Werte beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`).
    * @key p143/abs1/satz1
    * @key p143/abs1/satz2
    * @key p143/abs1/satz3
    * @key p143/abs2/satz1
    * @key p143/abs2/satz2
    * @key p143/abs3
    * @key p143/abs4 -/
def ermitteln143 (g : Gegenstand97) (uebergehend vorzugspfandrecht wirtschaftlicheEinheit : Bool) (hoehererErloes : Wertung) :
    Wert143 → Ausgang
  | .mitLasten => liegenschaft238 g .besteht
  | .ohneLasten => liegenschaft238 g (if uebergehend then .ausgeschlossen else .besteht)
  | .lastFuerSich => liegenschaft238 g (if uebergehend then .ausgeschlossen else .besteht)
  | .abgaben => liegenschaft238 g (if vorzugspfandrecht then .nichtGeregelt else .besteht)
  | .einheit => liegenschaft238 g (if wirtschaftlicheEinheit then .besteht else .nichtGeregelt)
  | .einzeln => folgeWenn hoehererErloes

/-! ## Bekanntgabe des Schätzwerts und Ergänzung (§§ 144 und 145) -/

/-- **§ 144 Abs 2:** Ist die Erklärung des aus einer Dienstbarkeit der leitungsgebundenen Energieversorgung Berechtigten wirksam abgegeben? ‚binnen 14 Tagen ab Zustellung des Schätzgutachtens‘: Ende und Säumnis wie `Saeumnis55a.fristVersaeumt56` (Tag der Zustellung zählt nicht, Verschiebung nach § 126 Abs 2 ZPO); rechtzeitig `besteht`. Eine verspätete Erklärung: Abs 2 sagt nichts (kein ‚nur‘). Ohne eine solche Dienstbarkeit sagt Abs 2 nichts; beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Erklärung vor der Zustellung: `none`.
    * @key p144/abs2 -/
def erklaerung144 (g : Gegenstand97) (energiedienstbarkeit : Bool) (k : Fristkalender) (zustellung erklaert : KalenderTag) :
    Option Ausgang :=
  if !energiedienstbarkeit then some .nichtGeregelt
  else (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung 14 (some erklaert) erklaert).map fun versaeumt =>
    liegenschaft238 g (folgeWenn (Wertung.nicht versaeumt))

/-- **§ 145:** Hat das Exekutionsgericht am Tag die nötigen Ergänzungen, Richtigstellungen und Verbesserungen des Gutachtens von Amts wegen zu veranlassen? ‚Spätestens nach Ablauf der Frist zur Erstattung von Einwendungen‘ (§ 144 Abs 1 Satz 2; Zustellung der Aufforderung und festgesetzte Länge in Tagen; Ablauf wie `Saeumnis55a.fristVersaeumt56`): ist die Frist abgelaufen und sind Ergänzungen nötig (Wertung), `besteht`; vorher darf das Gericht schon handeln, muss es aber nicht (nicht geregelt). Frist von null Tagen: `none`.
    * @key p145/t1 -/
def ergaenzung145 (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) (tag : KalenderTag) (noetig : Wertung) : Option Ausgang :=
  (Saeumnis55a.fristVersaeumt56 .verfahren k zustellung tage none tag).map fun abgelaufen => folgeWenn (Wertung.und abgelaufen noetig)

/-! ## Änderung der Versteigerungsbedingungen (§ 146) -/

/-- Welche Änderung der gesetzlichen Versteigerungsbedingungen gefragt ist (§ 146 Abs 1). -/
inductive Z146 where
  /-- Z 1: mehrere Grundstücke eines Grundbuchskörpers einzeln oder in Gruppen, zweimaliges Ausbieten. -/
  | z1
  /-- Z 2: mehrere ein wirtschaftliches Ganzes bildende Grundbuchskörper gemeinsam. -/
  | z2
  /-- Z 3: gemeinsame Versteigerung mehrerer Eigentumswohnungen des Verpflichteten. -/
  | z3
  /-- Z 3a: Anteile gemeinsam mit Anteilen eines anderen Verpflichteten aus einem verbundenen Verfahren. -/
  | z3a
  /-- Z 4: vorrangige Dienstbarkeiten, Ausgedinge und Reallasten nicht oder nur unter Anrechnung auf das Meistbot zu übernehmen. -/
  | z4
  /-- Z 5: ein höheres geringstes Gebot. -/
  | z5
  /-- Eine andere Änderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Änderung von Amts wegen möglich (§ 146 Abs 1 Satz 1: ‚in den Fällen der Z 1 bis 3a‘)? -/
def Z146.vonAmtsWegen : Z146 → Bool
  | .z1 | .z2 | .z3 | .z3a => true
  | _ => false

/-- **§ 146 Abs 1 Satz 1 und Z 1 bis 5 (je Sicht):** Hat das Gericht die Änderung festzulegen? Wenn dadurch voraussichtlich ein höherer Erlös zu erzielen sein wird (Wertung), auf (rechtzeitigen, `rechtzeitig146`) Antrag (Wertung) oder in den Fällen der Z 1 bis 3a, wenn es offenkundig ist (Wertung), von Amts wegen: `besteht`. Z 4 verlangt auch die Zustimmung des Berechtigten, Z 5 die des betreibenden Gläubigers (‚erforderlich‘: fehlt sie, `ausgeschlossen`; offen und sonst bestehend: `offen`). Eine andere Änderung: nach dem **Wortlaut** nicht geregelt; nach der **Rechtsprechung** ist die Aufzählung taxativ (OGH RS0117235): `ausgeschlossen`.
    * @key p146/abs1/satz1
    * @key p146/abs1/z1
    * @key p146/abs1/z2
    * @key p146/abs1/z3
    * @key p146/abs1/z3a
    * @key p146/abs1/z4
    * @key p146/abs1/z5 -/
def festlegungNach146 (s : Sicht5b) (z : Z146) (antrag offenkundig hoehererErloes zustimmung : Wertung) : Ausgang :=
  match z with
  | .andere => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | _ =>
    let anlass := if z.vonAmtsWegen then Wertung.oder antrag offenkundig else antrag
    let x := folgeWenn (Wertung.und anlass hoehererErloes)
    if z = .z4 ∨ z = .z5 then
      match notwendigeBedingung zustimmung with
      | .ausgeschlossen => .ausgeschlossen
      | .offen => if x = .besteht then .offen else x
      | _ => x
    else x

/-- **§ 146 Abs 1 Satz 1 und Z 1 bis 5 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p146/abs1/satz1 -/
def festlegung146 (z : Z146) (antrag offenkundig hoehererErloes zustimmung : Wertung) : Ausgang :=
  beide5b (festlegungNach146 .wortlaut z antrag offenkundig hoehererErloes zustimmung)
    (festlegungNach146 .rechtsprechung z antrag offenkundig hoehererErloes zustimmung)

/-- **§ 146 Abs 1 Satz 1 (Einvernahme):** Ist die Person vor der Festlegung einzuvernehmen? Verpflichteter und betreibender Gläubiger `besteht`; wer nach den vorliegenden Urkunden dingliche Rechte ‚auf der Liegenschaft oder dem Superädifikat‘ hat, `besteht`, beim Anteil und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`); andere: nicht geregelt.
    * @key p146/abs1/satz1 -/
def einvernahme146 (g : Gegenstand97) : Person141 → Ausgang
  | .sonstiger => .nichtGeregelt
  | .dinglichBerechtigter => if g = .superaedifikat then .besteht else liegenschaft238 g .besteht
  | _ => .besteht

/-- **§ 146 Abs 1 Schlussteil:** Kann die Zustellung des Beschlusses unterbleiben? Wenn das Versteigerungsedikt unverzüglich zugestellt wird (Wertung): `besteht` (Befugnis); sonst sagt der Schlussteil nichts.
    * @key p146/abs1/s1 -/
def zustellung146 (ediktUnverzueglich : Wertung) : Ausgang :=
  folgeWenn ediktUnverzueglich

/-- **§ 146 Abs 2:** Ist der Antrag am Tag seiner Stellung rechtzeitig? Z 1, 3 und 3a: ‚spätestens innerhalb der zum Erlag des Kostenvorschusses für die Schätzung offen stehenden Frist‘ (§ 136 Abs 2 Satz 1: Zustellung des Auftrags, Länge in Tagen; Ende wie `Saeumnis55a.fristEnde56`). Z 2, 4 und 5: ‚längstens bis 14 Tage nach Bekanntgabe des Schätzwerts‘ (Ende ebenso, ab der Bekanntgabe). `ja` bis zum Ende, danach `nein`. Andere Änderung oder Frist von null Tagen: `none`.
    * @key p146/abs2 -/
def rechtzeitig146 (z : Z146) (k : Fristkalender) (vorschussauftrag : KalenderTag) (vorschussTage : Nat) (bekanntgabe antrag : KalenderTag) :
    Option Wertung :=
  match z with
  | .z1 | .z3 | .z3a =>
    if vorschussTage = 0 then none
    else some ((Saeumnis55a.fristEnde56 .verfahren k vorschussauftrag vorschussTage).rechtzeitig antrag.val.toTag)
  | .z2 | .z4 | .z5 => some ((Saeumnis55a.fristEnde56 .verfahren k bekanntgabe 14).rechtzeitig antrag.val.toTag)
  | .andere => none

/-! ## Zubehör (§ 147) -/

/-- **§ 147 Abs 1 Satz 1:** Hat das Exekutionsgericht der Zwangsversteigerung die Zubehöreigenschaft mit Beschluss festzustellen? Wurden Gegenstände, deren Zubehöreigenschaft in Frage steht, im Rahmen einer Exekution auf bewegliche körperliche Sachen gepfändet (Tatsache): `besteht` (von Amts wegen oder auf Antrag); sonst sagt Satz 1 nichts.
    * @key p147/abs1/satz1 -/
def feststellung147 (gepfaendet : Bool) : Ausgang :=
  if gepfaendet then .besteht else .nichtGeregelt

/-- **§ 147 Abs 1 Satz 2:** Erlischt das Pfandrecht an der gepfändeten Sache? Mit Eintritt der Rechtskraft des Beschlusses (Tatsache) an den Sachen, die Zubehör sind (Wertung, etwa `zubehoer140`): `besteht`; vor der Rechtskraft und an anderen Sachen sagt Satz 2 nichts.
    * @key p147/abs1/satz2 -/
def erloeschen147 (rechtskraeftig : Bool) (zubehoer : Wertung) : Ausgang :=
  if rechtskraeftig then folgeWenn zubehoer else .nichtGeregelt

/-- Wer die Sachen gepfändet hat (§ 147 Abs 2 und 3). -/
inductive Pfaender147 where
  /-- Ein Gericht. -/
  | gericht
  /-- Eine Abgabenbehörde. -/
  | abgabenbehoerde
  /-- Das Amt für Betrugsbekämpfung. -/
  | betrugsbekaempfung
  /-- Eine Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  deriving DecidableEq, Repr

/-- Was vor oder nach der Entscheidung zu geschehen hat (§ 147 Abs 1 Satz 3, Abs 2 und 3). -/
inductive Schritt147 where
  /-- Den betreibenden Gläubiger der Exekution auf bewegliche Sachen einvernehmen (Abs 1 Satz 3). -/
  | einvernahmeFahrnisglaeubiger
  /-- Den betreibenden Gläubiger der Zwangsversteigerung einvernehmen (Abs 1 Satz 3). -/
  | einvernahmeVersteigerungsglaeubiger
  /-- Die pfändende Behörde um Stellungnahme ersuchen (Abs 2). -/
  | stellungnahme
  /-- Das Gericht oder die Behörde der Exekution auf bewegliche Sachen vom Eintritt der Rechtskraft verständigen (Abs 3). -/
  | verstaendigung
  deriving DecidableEq, Repr

/-- **§ 147 Abs 1 Satz 3, Abs 2 und 3:** Ist der Schritt geboten? Ist eine Entscheidung nach Abs 1 zu treffen (`feststellung147`, Tatsache): beide betreibenden Gläubiger einvernehmen `besteht`; um Stellungnahme ersuchen, wenn eine Abgabenbehörde, das Amt für Betrugsbekämpfung oder eine Verwaltungsbehörde gepfändet hat, `besteht`, bei einem Gericht nicht geregelt; die Verständigung, wenn der Beschluss rechtskräftig ist (Tatsache), `besteht`. Ohne Entscheidung nach Abs 1 sagt § 147 nichts.
    * @key p147/abs1/satz3
    * @key p147/abs2
    * @key p147/abs3 -/
def schritt147 (entscheidung : Bool) (p : Pfaender147) (rechtskraeftig : Bool) : Schritt147 → Ausgang
  | .einvernahmeFahrnisglaeubiger => if entscheidung then .besteht else .nichtGeregelt
  | .einvernahmeVersteigerungsglaeubiger => if entscheidung then .besteht else .nichtGeregelt
  | .stellungnahme => if entscheidung && p != .gericht then .besteht else .nichtGeregelt
  | .verstaendigung => if entscheidung && rechtskraeftig then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

open AustrianLawLean.EO.Versteigerung133 (musterEinleitung133)

/-- **§ 140 Abs 1:** Die Schätzung der Liegenschaft ist anzuordnen; beim Baurecht und beim Anteil `offen` (§ 238). -/
theorem anordnung140_beispiele :
    anordnung140 .liegenschaft = .besteht ∧ anordnung140 .baurecht = .offen ∧ anordnung140 (.anteil true) = .offen := by decide

/-- **§ 140 Abs 1, Sollfrist:** Bewilligung am Dienstag, 1. 12. 2026: die drei Wochen enden am 22. 12. 2026. Eine Schätzung am 22. 12. läge vor dem Ablauf, eine am 23. 12. nicht. -/
theorem vorAblauf140_grenzen :
    sollfristEnde140 musterEinleitung133 = .am (AVG.Fristen.tagNr 2026 12 22) ∧
    vorAblauf140 musterEinleitung133 (kt 2026 12 1) = .ja ∧ vorAblauf140 musterEinleitung133 (kt 2026 12 22) = .ja ∧
    vorAblauf140 musterEinleitung133 (kt 2026 12 23) = .nein := by decide +kernel

/-- **§ 140 Abs 2:** Sachverständiger, Verpflichteter und Behörden sind verpflichtet, beim Superädifikat `offen` (§ 238); andere nicht geregelt. -/
theorem unterlagen140_beispiele :
    unterlagen140 .liegenschaft .sachverstaendiger = .besteht ∧ unterlagen140 .liegenschaft .verpflichteter = .besteht ∧
    unterlagen140 .liegenschaft .behoerde = .besteht ∧ unterlagen140 .liegenschaft .sonstiger = .nichtGeregelt ∧
    unterlagen140 .superaedifikat .behoerde = .offen := by decide

/-- **§ 140 Abs 3 mit §§ 294 und 297a ABGB:** Eine zum fortdauernden Gebrauch bestimmte, räumlich zugeordnete Nebensache desselben Eigentümers ist Zubehör; gehört sie einem anderen, nach dem Wortlaut des § 294 Zugehör, nach der Rechtsprechung nicht (`offen`), außer ihr Eigentümer ist Miteigentümer der Liegenschaft (RS0003780: `ja`); ein Zuwachs, der Bestandteil ist, ebenso `offen`; keine Beziehung: `nein`; eine angemerkte Maschine: `nein`. -/
theorem zubehoer140_beispiele :
    zubehoer140 ⟨false, true, false, true, true⟩ false false = .ja ∧ zubehoer140 ⟨false, true, false, true, false⟩ false false = .offen ∧
    zubehoer140 ⟨true, false, true, true, true⟩ false false = .offen ∧ zubehoer140 ⟨false, false, false, false, false⟩ false false = .nein ∧
    zubehoer140 ⟨false, true, false, true, true⟩ false true = .nein ∧
    zubehoer140 ⟨false, true, false, true, false⟩ true false = .ja := by decide

/-- **§ 140 Abs 3 Satz 1:** Zubehör auf der Liegenschaft ist zu beschreiben und zu schätzen, offenes Zubehör `offen`, kein Zubehör und Sachen außerhalb nicht geregelt; beim Baurecht `offen` (§ 238). -/
theorem beschreibung140_beispiele :
    beschreibung140 .liegenschaft true .ja = .besteht ∧ beschreibung140 .liegenschaft true .offen = .offen ∧
    beschreibung140 .liegenschaft true .nein = .nichtGeregelt ∧ beschreibung140 .liegenschaft false .ja = .nichtGeregelt ∧
    beschreibung140 .baurecht true .ja = .offen ∧
    beschreibung140 .liegenschaft true (zubehoer140 ⟨false, true, false, true, true⟩ false false) = .besteht := by decide

/-- **§ 140 Abs 3 Satz 2 (Beispiele):** Zubehör auf der Liegenschaft: der Sachverständige gibt Erlös und Forderung an, die ziffermäßigen Nebengebühren nicht, und legt das Protokoll vor; das Gericht merkt nur bereits gepfändetes Zubehör an, mit Name und Forderung. Zubehöreigenschaft offen: die Pflichten `offen`. Nicht auf der Liegenschaft: nichts. -/
theorem schritt140_beispiele :
    schritt140 .liegenschaft true .ja false (.angabe .erloes) = .besteht ∧
    schritt140 .liegenschaft true .ja false (.angabe .nebengebuehrenZiffermaessig) = .ausgeschlossen ∧
    schritt140 .liegenschaft true .ja false .vorlage = .besteht ∧
    schritt140 .liegenschaft true .ja false .anmerkung = .nichtGeregelt ∧
    schritt140 .liegenschaft true .ja true .anmerkung = .besteht ∧
    schritt140 .liegenschaft true .ja true (.angabeAnmerkung .name) = .besteht ∧
    schritt140 .liegenschaft true .ja false (.angabeAnmerkung .name) = .nichtGeregelt ∧
    schritt140 .liegenschaft true .offen true .anmerkung = .offen ∧
    schritt140 .liegenschaft true .offen false (.angabe .nebengebuehrenZiffermaessig) = .ausgeschlossen ∧
    schritt140 .liegenschaft true .offen false .anmerkung = .nichtGeregelt ∧
    schritt140 .liegenschaft false .ja true .vorlage = .nichtGeregelt ∧
    schritt140 .liegenschaft true .nein true .vorlage = .nichtGeregelt ∧
    schritt140 .baurecht true .ja false .vorlage = .offen := by decide

/-- **§ 140 Abs 3 Satz 2 mit § 253 (für alle Eingaben):** Für jeden Gegenstand, jede Lage, jede Wertung des Zubehörs, jede Vorpfändung und jede Angabe: Ist das Zubehör nach Satz 1 zu beschreiben (`beschreibung140` `besteht`), rechnet die Angabe des Sachverständigen wie das Pfändungsprotokoll nach § 253 (`Pfaendung253.pflicht253`); ist die Beschreibung `offen`, wird eine Pflicht `offen`, der Ausschluss bleibt; sonst sagt Satz 2 nichts. -/
theorem schritt140_wie_253 (g : Gegenstand97) (aufLiegenschaft : Bool) (zubehoer : Wertung) (bereitsGepfaendet : Bool)
    (a : Pfaendung253.Angabe253) :
    (beschreibung140 g aufLiegenschaft zubehoer = .besteht →
      schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet (.angabe a) = Pfaendung253.pflicht253 a) ∧
    (beschreibung140 g aufLiegenschaft zubehoer = .offen →
      schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet (.angabe a) =
        (if Pfaendung253.pflicht253 a = .besteht then .offen else Pfaendung253.pflicht253 a)) ∧
    (beschreibung140 g aufLiegenschaft zubehoer ≠ .besteht → beschreibung140 g aufLiegenschaft zubehoer ≠ .offen →
      schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet (.angabe a) = .nichtGeregelt) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h1 h2 => ?_⟩
  · simp only [schritt140, h]
  · simp only [schritt140, h]; cases a <;> rfl
  · simp only [schritt140]
    cases hb : beschreibung140 g aufLiegenschaft zubehoer <;> simp_all <;> cases a <;> rfl

/-- **§ 140 Abs 3 Satz 2 mit §§ 254 und 257 (für alle Eingaben):** Ist das Zubehör nach Satz 1 zu beschreiben, legt der Sachverständige das Protokoll vor (`Pfaendung253.vorlage254`) und merkt das Gericht genau das bereits gepfändete Zubehör an (`Pfaendung253.weg257`); sagt Satz 1 nichts, sagt auch Satz 2 nichts. -/
theorem schritt140_wie_254_257 (g : Gegenstand97) (aufLiegenschaft : Bool) (zubehoer : Wertung) (bereitsGepfaendet : Bool) :
    (beschreibung140 g aufLiegenschaft zubehoer = .besteht →
      schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet .vorlage = Pfaendung253.vorlage254 true ∧
      schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet .anmerkung = Pfaendung253.weg257 bereitsGepfaendet .anmerkung) ∧
    (beschreibung140 g aufLiegenschaft zubehoer = .nichtGeregelt →
      ∀ s, schritt140 g aufLiegenschaft zubehoer bereitsGepfaendet s = .nichtGeregelt) := by
  refine ⟨fun h => ?_, fun h s => ?_⟩
  · refine ⟨?_, ?_⟩ <;> simp [schritt140, h]
  · simp only [schritt140, h]

/-- **§ 141 Abs 2:** Verschiedene Arten von Grundstücken und Beiziehung unerlässlich: besondere Sachverständige; offen `offen`; nicht unerlässlich oder nur eine Art: nicht geregelt. -/
theorem sachverstaendige141_beispiele :
    sachverstaendige141 true .ja = .besteht ∧ sachverstaendige141 true .offen = .offen ∧
    sachverstaendige141 true .nein = .nichtGeregelt ∧ sachverstaendige141 false .ja = .nichtGeregelt := by decide

/-- **§ 141 Abs 3 und § 144 Abs 1:** Verpflichteter, Gläubiger und dinglich Berechtigte sind zu laden, ihnen ist der Schätzwert bekanntzugeben und sie sind aufzufordern; von der Bewilligung verständigt werden nur die dinglich Berechtigten; beim Anteil sind die dinglich Berechtigten `offen` (§ 238); andere nicht geregelt. -/
theorem beteiligt141_beispiele :
    beteiligt141 .liegenschaft .ladung .verpflichteter = .besteht ∧ beteiligt141 .liegenschaft .ladung .glaeubiger = .besteht ∧
    beteiligt141 .liegenschaft .ladung .dinglichBerechtigter = .besteht ∧
    beteiligt141 .liegenschaft .verstaendigung .dinglichBerechtigter = .besteht ∧
    beteiligt141 .liegenschaft .verstaendigung .glaeubiger = .nichtGeregelt ∧
    beteiligt141 .liegenschaft .bekanntgabe .verpflichteter = .besteht ∧
    beteiligt141 .liegenschaft .aufforderung .dinglichBerechtigter = .besteht ∧
    beteiligt141 (.anteil false) .bekanntgabe .dinglichBerechtigter = .offen ∧
    beteiligt141 .liegenschaft .ladung .sonstiger = .nichtGeregelt := by decide

/-- **Satz (§ 141 Abs 3, § 144 Abs 1 und § 146 Abs 1, für alle Personen):** Außer beim Superädifikat sind zur Befundaufnahme, zur Bekanntgabe und zur Aufforderung dieselben Personen beteiligt wie bei der Einvernahme vor der Änderung der Versteigerungsbedingungen. Beim Superädifikat nennt § 146 die dinglich Berechtigten selbst (`besteht`), § 141 und § 144 über § 238 `offen`. -/
theorem beteiligt141_wie_146 (g : Gegenstand97) (hg : g ≠ .superaedifikat) (h : Handlung141) (hh : h ≠ .verstaendigung)
    (p : Person141) :
    beteiligt141 g h p = einvernahme146 g p := by
  cases p <;> simp [beteiligt141, einvernahme146, hg, hh]

/-- **Abweichung beim Superädifikat (§ 141 Abs 3 und § 146 Abs 1):** dinglich Berechtigte `offen` zur Ladung, aber einzuvernehmen. -/
theorem beteiligt141_superaedifikat :
    beteiligt141 .superaedifikat .ladung .dinglichBerechtigter = .offen ∧
    einvernahme146 .superaedifikat .dinglichBerechtigter = .besteht := by decide

/-- **§ 141 Abs 3a Satz 1:** Bewohnt ein Dritter, dem der Zeitpunkt bekannt gegeben wurde, und sind die Türen verschlossen: Öffnen erlaubt; ohne Bekanntgabe oder ohne Dritten nicht geregelt. -/
theorem oeffnen141_beispiele :
    oeffnen141 true true true = .besteht ∧ oeffnen141 true false true = .nichtGeregelt ∧
    oeffnen141 false true true = .nichtGeregelt ∧ oeffnen141 true true false = .nichtGeregelt := by decide

/-- **§ 141 Abs 3a Satz 2:** Öffnen erlaubt, niemand anwesend: Zeugen `besteht`; Verpflichteter oder Angehöriger anwesend: ‚nicht geregelt‘; Öffnen offen: `offen`; Vorschuss bei erlaubtem Öffnen `besteht`, sonst ‚nicht geregelt‘. -/
theorem zeugen141_beispiele :
    zeugen141 (oeffnen141 true true true) false false = .besteht ∧
    zeugen141 (oeffnen141 true true true) true false = .nichtGeregelt ∧
    zeugen141 (oeffnen141 true true true) false true = .nichtGeregelt ∧
    zeugen141 .offen false false = .offen ∧
    zeugen141 .offen false true = .nichtGeregelt ∧
    zeugen141 (oeffnen141 true false true) false false = .nichtGeregelt ∧
    vorschuss141 true true true = .besteht ∧
    vorschuss141 false true true = .nichtGeregelt := by decide

/-- **§ 141 Abs 4 (Lesarten):** Lageplan, elektronisches Gutachten und Kurzfassung immer; bei Gebäuden Grundriss und Bild; ohne Gebäude kein Grundriss und das Bild nach einer Lesart immer, nach der anderen nicht (`offen`). -/
theorem gutachten141_beispiele :
    gutachten141 true .lageplan = .besteht ∧ gutachten141 false .lageplan = .besteht ∧
    gutachten141 true .grundriss = .besteht ∧ gutachten141 false .grundriss = .nichtGeregelt ∧
    gutachten141 true .bild = .besteht ∧ gutachtenNach141 .nurGrundriss false .bild = .besteht ∧
    gutachtenNach141 .grundrissUndBild false .bild = .nichtGeregelt ∧ gutachten141 false .bild = .offen ∧
    gutachten141 false .elektronischesGutachten = .besteht ∧ gutachten141 false .kurzfassung = .besteht := by decide

/-- **§ 141 Abs 5:** Pflichtwidrig verursachter Nachteil: Haftung gegenüber Ersteher und Beteiligten, offen `offen`; nicht pflichtwidrig, ohne Nachteil oder gegenüber anderen nicht geregelt. -/
theorem haftung141_beispiele :
    haftung141 .ersteher true .ja = .besteht ∧ haftung141 .beteiligter true .ja = .besteht ∧
    haftung141 .ersteher true .offen = .offen ∧ haftung141 .ersteher true .nein = .nichtGeregelt ∧
    haftung141 .ersteher false .ja = .nichtGeregelt ∧ haftung141 .sonstiger true .ja = .nichtGeregelt := by decide

/-- **§ 142 Abs 1 Satz 1, zwei Jahre:** Frühere Schätzung mit Stichtag 15. 12. 2024: Entscheidung am 15. 12. 2026 innerhalb (nicht mehr als zwei Jahre), am 16. 12. 2026 nicht. Entscheidung am Stichtag: innerhalb. Stichtag 29. 2. 2024: zwei Jahre bis 28. 2. 2026. Ohne Veränderung kann die Anordnung unterbleiben, Veränderung offen `offen`, wesentliche Veränderung nicht geregelt; ohne frühere Schätzung nicht geregelt; beim Baurecht `offen`; Entscheidung vor der Schätzung `none`. -/
theorem unterbleiben142_grenzen :
    zweiJahre142 (kt 2024 12 15) (kt 2026 12 15) = some true ∧ zweiJahre142 (kt 2024 12 15) (kt 2026 12 16) = some false ∧
    zweiJahre142 (kt 2024 12 15) (kt 2024 12 15) = some true ∧ zweiJahre142 (kt 2024 2 29) (kt 2026 2 28) = some true ∧ zweiJahre142 (kt 2024 2 29) (kt 2026 3 1) = some false ∧
    unterbleiben142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .nein = some .besteht ∧
    unterbleiben142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 16) .nein = some .nichtGeregelt ∧
    unterbleiben142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .offen = some .offen ∧
    unterbleiben142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .ja = some .nichtGeregelt ∧
    unterbleiben142 .liegenschaft none (kt 2026 12 15) .nein = some .nichtGeregelt ∧
    unterbleiben142 .baurecht (some (kt 2024 12 15)) (kt 2026 12 15) .nein = some .offen ∧
    unterbleiben142 .liegenschaft (some (kt 2026 12 15)) (kt 2026 12 14) .nein = none := by decide +kernel

/-- **§ 142 Abs 1 Satz 2:** Unter der Voraussetzung des Satzes 1 und ohne Änderung des Zubehörs kann von der Beschreibung abgesehen werden; Zubehör geändert: nicht geregelt; Voraussetzung offen: `offen`, außer das Zubehör ist geändert; Voraussetzung fehlt: nicht geregelt. -/
theorem zubehoer142_beispiele :
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .nein .nein = some .besteht ∧
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .nein .ja = some .nichtGeregelt ∧
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .nein .offen = some .offen ∧
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .offen .nein = some .offen ∧
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 15) .offen .ja = some .nichtGeregelt ∧
    zubehoer142 .liegenschaft (some (kt 2024 12 15)) (kt 2026 12 16) .nein .nein = some .nichtGeregelt ∧
    zubehoer142 .liegenschaft (some (kt 2026 12 15)) (kt 2026 12 14) .nein .nein = none := by decide +kernel

/-- **§ 142 Abs 2 und 3:** Folgen nur bei unterbliebener Schätzung und abgesehener Zubehörbeschreibung; einzuvernehmen sind ohne Antrag beide Teile, auf Antrag des Gläubigers nur der Verpflichtete. -/
theorem folge142_beispiele :
    folge142 true false .zugrundelegen = .besteht ∧ folge142 false true .zugrundelegen = .nichtGeregelt ∧
    folge142 false true .anmerkungProtokoll = .besteht ∧ folge142 true false .anmerkungProtokoll = .nichtGeregelt ∧
    einvernahme142 none .verpflichteter = .besteht ∧ einvernahme142 none .glaeubiger = .besteht ∧
    einvernahme142 (some .glaeubiger) .verpflichteter = .besteht ∧ einvernahme142 (some .glaeubiger) .glaeubiger = .nichtGeregelt ∧
    einvernahme142 (some .verpflichteter) .glaeubiger = .besteht := by decide

/-- **§ 143:** Ohne übergehende Last sind die Werte mit und ohne Lasten und die Lasten für sich zu ermitteln; geht eine Last von Rechts wegen über, nur der Wert mit der Last. Abgabenbeträge außer bei Vorzugspfandrecht; wirtschaftliche Einheit; Einzelwerte bei offenkundig höherem Erlös (auch beim Superädifikat), sonst beim Superädifikat `offen` (§ 238). -/
theorem ermitteln143_beispiele :
    ermitteln143 .liegenschaft false false false .nein .mitLasten = .besteht ∧
    ermitteln143 .liegenschaft false false false .nein .ohneLasten = .besteht ∧
    ermitteln143 .liegenschaft false false false .nein .lastFuerSich = .besteht ∧
    ermitteln143 .liegenschaft true false false .nein .mitLasten = .besteht ∧
    ermitteln143 .liegenschaft true false false .nein .ohneLasten = .ausgeschlossen ∧
    ermitteln143 .liegenschaft true false false .nein .lastFuerSich = .ausgeschlossen ∧
    ermitteln143 .liegenschaft false false false .nein .abgaben = .besteht ∧
    ermitteln143 .liegenschaft false true false .nein .abgaben = .nichtGeregelt ∧
    ermitteln143 .liegenschaft false false true .nein .einheit = .besteht ∧
    ermitteln143 .liegenschaft false false false .nein .einheit = .nichtGeregelt ∧
    ermitteln143 .superaedifikat false false false .ja .einzeln = .besteht ∧
    ermitteln143 .liegenschaft false false false .offen .einzeln = .offen ∧
    ermitteln143 .liegenschaft false false false .nein .einzeln = .nichtGeregelt ∧
    ermitteln143 .superaedifikat false false false .nein .mitLasten = .offen ∧
    ermitteln143 .superaedifikat true false false .nein .ohneLasten = .offen := by decide

/-- **§ 144 Abs 2, Fristende auf einem Feiertag:** Schätzgutachten zugestellt am Dienstag, 24. 11. 2026: die 14 Tage enden rechnerisch am Feiertag 8. 12., nach § 126 Abs 2 ZPO am 9. 12. Erklärung am 8. und 9. 12. wirksam, am 10. 12. sagt Abs 2 nichts; vor der Zustellung `none`; ohne Energiedienstbarkeit nicht geregelt; beim Baurecht `offen` (§ 238). -/
theorem erklaerung144_feiertag :
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) = some .besteht ∧
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 24) (kt 2026 12 9) = some .besteht ∧
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) = some .nichtGeregelt ∧
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 24) (kt 2026 11 23) = none ∧
    erklaerung144 .liegenschaft false (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) = some .nichtGeregelt ∧
    erklaerung144 .baurecht true (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) = some .offen := by decide +kernel

/-- **§ 144 Abs 2, Ende an einem Werktag:** Schätzgutachten zugestellt am Mittwoch, 25. 11. 2026: Erklärung am 9. 12. wirksam, am 10. 12. sagt Abs 2 nichts. Bindet die Länge der Frist. -/
theorem erklaerung144_werktag :
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 25) (kt 2026 12 9) = some .besteht ∧
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 11 25) (kt 2026 12 10) = some .nichtGeregelt := by decide +kernel

/-- **§ 145:** Aufforderung zugestellt am 24. 11. 2026, Einwendungsfrist 14 Tage (Feiertag 8. 12., verschoben auf den 9. 12.): Ergänzung nötig, am 8. und 9. 12. noch keine Pflicht, ab 10. 12. Pflicht; nicht nötig: nicht geregelt; Frist von null Tagen `none`. -/
theorem ergaenzung145_grenzen :
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 8) .ja = some .nichtGeregelt ∧
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 9) .ja = some .nichtGeregelt ∧
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 10) .ja = some .besteht ∧
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 10) .offen = some .offen ∧
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 14 (kt 2026 12 10) .nein = some .nichtGeregelt ∧
    ergaenzung145 (argKalender .offen) (kt 2026 11 24) 0 (kt 2026 12 10) .ja = none := by decide +kernel

/-- **Spannung (RS0117235):** Eine in § 146 Abs 1 nicht genannte Änderung: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung ausgeschlossen (taxative Aufzählung), beide zusammen `offen`. Bei den genannten Änderungen sind beide Sichten gleich. -/
theorem festlegung146_taxativ :
    festlegungNach146 .wortlaut .andere .ja .ja .ja .ja = .nichtGeregelt ∧
    festlegungNach146 .rechtsprechung .andere .ja .ja .ja .ja = .ausgeschlossen ∧
    festlegung146 .andere .ja .ja .ja .ja = .offen ∧ festlegung146 .z1 .ja .nein .ja .nein = .besteht := by decide

/-- **§ 146 Abs 1:** Z 1 bis 3a auf Antrag oder bei Offenkundigkeit von Amts wegen, wenn ein höherer Erlös zu erwarten ist; Z 4 und 5 nur auf Antrag und mit Zustimmung (fehlt sie: ausgeschlossen, offen: `offen`); ohne höheren Erlös nicht geregelt, auch bei offener Zustimmung; fehlt die Zustimmung, ausgeschlossen. -/
theorem festlegung146_beispiele :
    festlegung146 .z1 .nein .ja .ja .nein = .besteht ∧ festlegung146 .z3a .nein .offen .ja .nein = .offen ∧
    festlegung146 .z2 .ja .nein .nein .ja = .nichtGeregelt ∧ festlegung146 .z3 .nein .nein .ja .ja = .nichtGeregelt ∧
    festlegung146 .z4 .nein .ja .ja .ja = .nichtGeregelt ∧ festlegung146 .z4 .ja .nein .ja .ja = .besteht ∧
    festlegung146 .z4 .ja .nein .ja .nein = .ausgeschlossen ∧ festlegung146 .z5 .ja .nein .ja .offen = .offen ∧
    festlegung146 .z5 .ja .nein .nein .nein = .ausgeschlossen ∧ festlegung146 .z5 .ja .nein .nein .offen = .nichtGeregelt ∧
    festlegung146 .z5 .ja .nein .nein .ja = .nichtGeregelt := by decide

/-- **§ 146 Abs 2, Fristende auf einem Feiertag:** Auftrag zum Kostenvorschuss zugestellt am 10. 11. 2026, Frist 28 Tage (Feiertag 8. 12., verschoben auf den 9. 12.): Antrag nach Z 1 am 8. und 9. 12. rechtzeitig, am 10. 12. verspätet. Schätzwert bekannt gegeben am 24. 11.: Antrag nach Z 5 am 7. und 9. 12. rechtzeitig. Auftrag am 1. 11., Ende am Sonntag, 29. 11., verschoben auf den 30. 11.: Antrag nach Z 3 am 30. 11. rechtzeitig, am 1. 12. verspätet. Ein rechtzeitiger Antrag nach Z 1 mit höherem Erlös führt zur Festlegung. Andere Änderung und Frist von null Tagen: `none`. -/
theorem rechtzeitig146_feiertag :
    rechtzeitig146 .z1 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 8) = some .ja ∧
    rechtzeitig146 .z1 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 9) = some .ja ∧
    rechtzeitig146 .z3a (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 10) = some .nein ∧
    rechtzeitig146 .z5 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 9) = some .ja ∧
    rechtzeitig146 .z2 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 7) = some .ja ∧
    rechtzeitig146 .z4 (argKalender .offen) (kt 2026 11 1) 28 (kt 2026 11 24) (kt 2026 12 10) = some .nein ∧
    rechtzeitig146 .z3 (argKalender .offen) (kt 2026 11 1) 28 (kt 2026 11 24) (kt 2026 11 30) = some .ja ∧
    rechtzeitig146 .z3 (argKalender .offen) (kt 2026 11 1) 28 (kt 2026 11 24) (kt 2026 12 1) = some .nein ∧
    ((rechtzeitig146 .z1 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 8)).map
      fun r => festlegung146 .z1 r .nein .ja .nein) = some .besteht ∧
    rechtzeitig146 .andere (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 24) (kt 2026 12 8) = none ∧
    rechtzeitig146 .z1 (argKalender .offen) (kt 2026 11 10) 0 (kt 2026 11 24) (kt 2026 12 8) = none := by decide +kernel

/-- **§ 146 Abs 2, Ende an einem Werktag:** Schätzwert bekannt gegeben am Mittwoch, 25. 11. 2026: Antrag nach Z 5 am 9. 12. rechtzeitig, am 10. 12. verspätet. Bindet die Länge der Frist. -/
theorem rechtzeitig146_werktag :
    rechtzeitig146 .z5 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 25) (kt 2026 12 9) = some .ja ∧
    rechtzeitig146 .z5 (argKalender .offen) (kt 2026 11 10) 28 (kt 2026 11 25) (kt 2026 12 10) = some .nein := by decide +kernel

/-- **§§ 144 Abs 2, 145 und 146 Abs 2, Ende am Karfreitag:** Beginn am 20. 3. 2026 (14 Tage), Vorschussauftrag am 6. 3. 2026 (28 Tage): rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem fristen144_146_karfreitag :
    erklaerung144 .liegenschaft true (argKalender .offen) (kt 2026 3 20) (kt 2026 4 7) = some .besteht ∧
    ergaenzung145 (argKalender .offen) (kt 2026 3 20) 14 (kt 2026 4 7) .ja = some .nichtGeregelt ∧
    rechtzeitig146 .z1 (argKalender .offen) (kt 2026 3 6) 28 (kt 2026 3 10) (kt 2026 4 7) = some .ja ∧
    rechtzeitig146 .z5 (argKalender .offen) (kt 2026 3 2) 28 (kt 2026 3 20) (kt 2026 4 7) = some .ja := by
  decide +kernel

/-- **§ 146 Abs 1 Satz 1 und Schlussteil:** Einvernahme von Verpflichtetem, Gläubiger und dinglich Berechtigten (beim Anteil `offen`); die Zustellung des Beschlusses kann bei unverzüglicher Zustellung des Edikts unterbleiben. -/
theorem einvernahme146_beispiele :
    einvernahme146 .liegenschaft .verpflichteter = .besteht ∧ einvernahme146 .liegenschaft .glaeubiger = .besteht ∧
    einvernahme146 .liegenschaft .dinglichBerechtigter = .besteht ∧ einvernahme146 (.anteil false) .dinglichBerechtigter = .offen ∧
    einvernahme146 .liegenschaft .sonstiger = .nichtGeregelt ∧
    zustellung146 .ja = .besteht ∧ zustellung146 .offen = .offen ∧ zustellung146 .nein = .nichtGeregelt := by decide

/-- **§ 147:** Gepfändete Zubehörstücke: Feststellung mit Beschluss; mit Rechtskraft erlischt das Pfandrecht an Zubehör (offenes Zubehör `offen`), sonst nicht geregelt. Einvernahme beider Gläubiger; Stellungnahme bei Pfändung durch eine Behörde, nicht durch ein Gericht; Verständigung nach Rechtskraft. Ohne Entscheidung nichts. -/
theorem zubehoer147_beispiele :
    feststellung147 true = .besteht ∧ feststellung147 false = .nichtGeregelt ∧
    erloeschen147 true .ja = .besteht ∧ erloeschen147 true .offen = .offen ∧ erloeschen147 true .nein = .nichtGeregelt ∧
    erloeschen147 false .ja = .nichtGeregelt ∧
    erloeschen147 true (zubehoer140 ⟨false, true, false, true, false⟩ false false) = .offen ∧
    schritt147 true .gericht false .einvernahmeFahrnisglaeubiger = .besteht ∧
    schritt147 true .gericht false .einvernahmeVersteigerungsglaeubiger = .besteht ∧
    schritt147 true .gericht false .stellungnahme = .nichtGeregelt ∧
    schritt147 true .abgabenbehoerde false .stellungnahme = .besteht ∧
    schritt147 true .betrugsbekaempfung false .stellungnahme = .besteht ∧
    schritt147 true .verwaltungsbehoerde false .stellungnahme = .besteht ∧
    schritt147 true .gericht true .verstaendigung = .besteht ∧ schritt147 true .gericht false .verstaendigung = .nichtGeregelt ∧
    schritt147 false .abgabenbehoerde true .stellungnahme = .nichtGeregelt ∧
    schritt147 false .gericht true .verstaendigung = .nichtGeregelt ∧
    schritt147 false .gericht true .einvernahmeFahrnisglaeubiger = .nichtGeregelt ∧
    schritt147 false .gericht true .einvernahmeVersteigerungsglaeubiger = .nichtGeregelt := by decide

end AustrianLawLean.EO.Schaetzung140
