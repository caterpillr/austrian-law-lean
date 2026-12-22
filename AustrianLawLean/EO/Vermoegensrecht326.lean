import AustrianLawLean.EO.Verwalter308
import AustrianLawLean.EO.Zusammenrechnung292
import AustrianLawLean.EO.Pfaendung294

/-!
# Exekution auf Vermögensrechte: Begriff, Verwalter, Pfändung und Verwertung (§§ 326 bis 331 EO)

Was ein Vermögensrecht im Sinn der Dritten Abteilung ist und welche Rechte unpfändbar sind, wann ein wiederkehrender Anspruch auf Sachleistungen nur mit der Gehaltsforderung zusammen gepfändet werden darf (§ 326); welche Rechte die Exekution erfasst, dass ein Verwalter zu bestellen ist und welche Gebote und Verbote das Gericht erlässt (§ 327); wann die Pfändung bewirkt ist, wer die Verbote zustellt, wann der Verwalter beschreibt, was das Pfandrecht erfasst und wer dem Drittschuldner eine Erklärung auftragen darf (§ 328); wozu der Verwalter befugt und verpflichtet ist und welche Rechtshandlungen des Verpflichteten unwirksam sind (§ 329); wann ohne Verwalter verwertet, wann eingestellt wird, wer ohne Verwalter ermächtigt wird oder verwertet und wann jedenfalls ein Verwalter zu bestellen ist (§ 330); auf welche Arten verwertet wird und welche Verwertung der Genehmigung bedarf (§ 331). Das Modul legt die gemeinsamen Typen der §§ 326 bis 345 an (`Verwertungsart331`, `Gegenstand331`, `Massnahme329`, `Verwerter330`). Die Pfändung rechnet es über `Pfaendung294.stand294` und `Pfaendung294.gepfaendet294`, die Zusammenrechnung über `Zusammenrechnung292.zusammenrechnungAbs1_292`, die Drittschuldnererklärung über `Drittschuldnererklaerung300a` (Frist, Haftung, Kosten, Übersendung), die Befugnisse des Verwalters über `Verwalter308.befugnis308` und `Verwalter308.ueberweisung308`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 326 (`NOR40233846`), § 327 (`NOR40233847`), § 328 (`NOR40233848`), § 329 (`NOR40233849`), § 330 (`NOR40233850`), § 331 (`NOR40233851`).

Zitierte Normen außerhalb der Fassung: EO § 292 Abs 1 (`NOR40187912`, in `Zusammenrechnung292`, über `Zusammenrechnung292.zusammenrechnungAbs1_292`), § 294 Abs 2 und 3 (`NOR40233800`, in `Pfaendung294`, über `Pfaendung294.stand294`, `Pfaendung294.gepfaendet294` und `Pfaendung294.verwalter294`), § 297 (`NOR40233802`, nur im Docstring von `gepfaendet328`), § 301 (`NOR40233823`, in `Drittschuldnererklaerung300a`, über `Drittschuldnererklaerung300a.auftragNach301`, `Drittschuldnererklaerung300a.uebersendung301`, `Drittschuldnererklaerung300a.haftung301` und `Drittschuldnererklaerung300a.kosten301`), § 308 (`NOR40233830`, in `Verwalter308`, über `Verwalter308.befugnis308` und `Verwalter308.ueberweisung308`), §§ 332 bis 335 (`NOR40233852`, `NOR40233853`, `NOR40233854`, `NOR40233855`, in `Zwangsverwaltung332` und `Freihandverkauf335`, hier nur in den Docstrings der gemeinsamen Typen).

Zitate:
* **§ 326 EO:**
  * § 326 Abs 1 Satz 1: „Vermögensrechte des Verpflichteten im Sinn dieser Abteilung sind alle vermögenswerten Rechte, die nicht von §§ 88 bis 325 erfasst sind.“
  * § 326 Abs 1 Satz 2: „Zu den Vermögensrechten gehören auch Miteigentumsanteile von Liegenschaften, die durch deren Teilung verwertet werden sollen, und Rechte aus virtuellen Währungen.“
  * § 326 Abs 2 Satz 1: „Unpfändbar sind:“
  * § 326 Abs 2 Z 1: „das Recht, die Aufteilung des ehelichen Gebrauchsvermögens und der ehelichen Ersparnisse sowie des partnerschaftlichen Gebrauchsvermögens und der partnerschaftlichen Ersparnisse zu verlangen, solange ein Aufteilungsverfahren nicht eingeleitet wurde oder nicht durch Vertrag, Vergleich oder rechtskräftige Entscheidung Einzelrechte begründet wurden,“
  * § 326 Abs 2 Z 2: „höchstpersönliche oder sonst unübertragbare Rechte,“
  * § 326 Abs 2 Z 3: „die nach den Sozialversicherungsgesetzen gewährten Sachleistungen,“
  * § 326 Abs 2 Z 4 Satz 1: „Unternehmen, die derart durch die Person des Unternehmers geprägt sind, dass eine Verwaltung oder Verpachtung des Unternehmens ohne die persönliche Arbeitskraft des Unternehmers nicht möglich ist.“
  * § 326 Abs 2 Z 4 Satz 2: „Dies wird bei einem Kleinunternehmen vermutet, das vom Unternehmer allein oder mit höchstens vier Arbeitnehmern betrieben wird.“
  * § 326 Abs 3: „Der neben einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen bestehenden beschränkt pfändbaren Forderung gegenüber einem Drittschuldner bestehende wiederkehrende Anspruch auf Herausgabe und Leistung beweglicher Sachen darf nur durch Zusammenrechnung mit der Forderung selbst in Exekution gezogen werden.“
* **§ 327 EO:**
  * § 327 Abs 1 Satz 1: „Wenn das Gericht nicht auf Antrag des betreibenden Gläubigers anderes bestimmt, erfasst die Exekution auf Vermögensrechte alle Vermögensrechte des Verpflichteten.“
  * § 327 Abs 1 Satz 2: „Das Gericht hat einen Verwalter zu bestellen, der, wenn möglich unter Zuziehung des Verpflichteten, unverzüglich pfändbare Vermögensrechte zu ermitteln hat.“
  * § 327 Abs 2 Satz 1: „Das Gericht hat bei Bewilligung der Exekution an den Verpflichteten das Gebot zu erlassen, sich jeder Verfügung über die vom Verwalter bestimmten Rechte zu enthalten.“
  * § 327 Abs 2 Satz 2: „Dritten, die kraft eines Vermögensrechts zu Leistungen an die verpflichtete Partei verpflichtet sind, ist zu verbieten, an diese zu leisten.“
* **§ 328 EO:**
  * § 328 Abs 1 Satz 1: „Mit Zustellung des gerichtlichen Gebots an den Verpflichteten, sich jeder Verfügung über das Recht zu enthalten, wird die Pfändung bewirkt.“
  * § 328 Abs 1 Satz 2: „Ist kraft eines Vermögensrechtes eine bestimmte Person zu Leistungen verpflichtet, so ist die Pfändung dann als bewirkt anzusehen, wenn dieser dritten Person das gerichtliche Verbot, an den Verpflichteten zu leisten, zugestellt wurde.“
  * § 328 Abs 1 Satz 3: „Bei verbücherten Rechten erfolgt die Pfändung durch Eintragung des Pfandrechts im öffentlichen Buch oder Register.“
  * § 328 Abs 2: „Bestimmt der Verwalter die zu pfändenden Vermögensrechte, so obliegt es ihm, die Verbote bezüglich der von ihm ermittelten und genau zu bezeichnenden Vermögensrechte mitzuteilen und das Gericht sowie den betreibenden Gläubiger von der vorgenommenen Pfändung zu verständigen; sonst obliegt die Zustellung dem Gericht.“
  * § 328 Abs 3: „Der Verwalter hat das in Exekution gezogene Recht pfandweise zu beschreiben, wenn dies zur Bestimmung des Rechts erforderlich ist.“
  * § 328 Abs 4 Satz 1: „Das Pfandrecht erfasst auch die durch Ausübung der Befugnisse nach § 329 Abs. 1 entstehenden Forderungen und Ansprüche oder daraus erlangte Sachen.“
  * § 328 Abs 4 Satz 2: „Es hat den Rang des gepfändeten Rechts.“
  * § 328 Abs 5 Satz 1: „Ist ein Dritter kraft eines Vermögensrechtes zu Leistungen an die verpflichtete Partei verpflichtet, so kann das Gericht oder der Verwalter dem Drittschuldner gleichzeitig mit dem Zahlungsverbot eine Drittschuldnererklärung auftragen; § 301 gilt dabei sinngemäß.“
  * § 328 Abs 5 Satz 2: „Der Drittschuldner hat seine Erklärung dem Gericht sowie eine Abschrift davon dem Verwalter – ist keiner bestellt, dem betreibenden Gläubiger – zu übersenden.“
* **§ 329 EO:**
  * § 329 Abs 1: „Der Verwalter ist zur Geltendmachung und Einklagung des gepfändeten Rechtes (§ 308), zur Geltendmachung einer Teilung, Einleitung des Auseinandersetzungsverfahrens und Kündigung sowie zur Abgabe der sonst zur Ausübung und Nutzbarmachung des gepfändeten Rechtes erforderlichen Erklärungen für den Verpflichteten befugt.“
  * § 329 Abs 2: „Der Verwalter hat die aus der Ausübung seiner Befugnisse nach Abs. 1 hervorgehenden Ansprüche durchzusetzen und die sich ergebenden Vermögenswerte zu verwerten.“
  * § 329 Abs 3: „Rechtshandlungen des Verpflichteten, die das gepfändete Vermögensrecht betreffen, insbesondere dessen Kündigung, sind dem betreibenden Gläubiger gegenüber unwirksam und ohne Einfluss auf die Befugnisse des Verwalters.“
* **§ 330 EO:**
  * § 330 Abs 1: „Wird im Exekutionsantrag das Vermögensrecht bestimmt bezeichnet und zugleich die Verwertung begehrt, hat das Gericht auf Antrag des betreibenden Gläubigers von der Bestellung eines Verwalters abzusehen.“
  * § 330 Abs 2 Satz 1: „Die Exekution ist auf Antrag des Verpflichteten unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte einzustellen, wenn der aus der beabsichtigten Art der Verwertung des Vermögensrechts oder der daraus entstehenden Forderungen und Ansprüche oder der daraus erlangten Sachen voraussichtlich erzielbare Erlös nicht“
  * § 330 Abs 2 Z 1: „die umfassendste und schnellste Befriedigung des betreibenden Gläubigers bringt, wobei auf die Wahrung der Interessen des Verpflichteten Bedacht zu nehmen ist, oder“
  * § 330 Abs 2 Z 2: „unter Berücksichtigung der Kosten höher ist als der voraussichtliche Erlös, der durch Bestellung eines Verwalters erzielt werden kann.“
  * § 330 Abs 3 Satz 1: „Wird kein Verwalter bestellt, so hat das Exekutionsgericht den betreibenden Gläubiger zur Geltendmachung und Einklagung des gepfändeten Rechtes (§ 308), zur Geltendmachung einer Teilung, Einleitung des Auseinandersetzungsverfahrens und Kündigung sowie zur Abgabe der sonst zur Ausübung und Nutzbarmachung des gepfändeten Rechtes erforderlichen Erklärungen für den Verpflichteten ermächtigen.“
  * § 330 Abs 3 Satz 2: „In den übrigen Fällen obliegt die Verwertung dem Gericht.“
  * § 330 Abs 4 Satz 1: „Geschieht die Verwertung durch“
  * § 330 Abs 4 Z 1: „die Verpachtung eines Unternehmens,“
  * § 330 Abs 4 Z 2: „den Verkauf, die Verpachtung oder Vermietung einer Liegenschaft,“
  * § 330 Abs 4 Z 3: „den Verkauf eines Gesellschaftsanteils oder“
  * § 330 Abs 4 Z 4: „die Kündigung eines Gesellschaftsverhältnisses,“
  * § 330 Abs 4 Schlussteil: „so ist jedenfalls ein Verwalter zu bestellen.“
* **§ 331 EO:**
  * § 331 Abs 1: „Die Verwertung geschieht insbesondere durch Verkauf, Versteigerung, Zwangsverwaltung, Verpachtung oder Vermietung.“
  * § 331 Abs 2 Satz 1: „Der Genehmigung des Gerichts bedürfen:“
  * § 331 Abs 2 Z 1: „die Verpachtung eines Unternehmens,“
  * § 331 Abs 2 Z 2: „der Verkauf, die Vermietung und die Verpachtung einer Liegenschaft,“
  * § 331 Abs 2 Z 3: „die Zwangsverwaltung,“
  * § 331 Abs 2 Z 4: „der Verkauf eines Gesellschaftsanteils und“
  * § 331 Abs 2 Z 5: „die Kündigung eines Gesellschaftsverhältnisses.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 326 (9 Treffer), § 327 (3 Treffer), § 328 (25 Treffer), § 329 (0 Treffer), § 330 (2 Treffer), § 331 (188 Treffer); zu § 328 und § 331 sind nur die ersten zehn gelesen. Die Treffer zu §§ 327 bis 331 betreffen überwiegend die Gliederung vor der Gesamtreform des Exekutionsrechts 2021 (§ 328 alt: Herausgabe unbeweglicher Sachen, § 330 alt: Aufteilung, § 331 alt: andere Vermögensrechte). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 326, OGH **RS0134903** (`ECLI:AT:OGH0002:2024:RS0134903`, 1Ob157/23d; 1Ob167/25b; 2025-12-16): »Nach wirksamer Antragstellung gemäß §§ 81 ff EheG durch den Insolvenzschuldner ist diesem – wie auch im Fall der Insolvenzeröffnung nach Antragstellung – die Befugnis zur weiteren Verfahrensführung entzogen. Das Verfahren kann nur vom Insolvenzverwalter fortgeführt werden.« Einordnung: Verfahrensführung über den Aufteilungsanspruch in der Insolvenz; betrifft nicht die Pfändbarkeit nach § 326 Abs 2 Z 1: nicht modelliert.
* § 326, OGH **RS0134902** (`ECLI:AT:OGH0002:2024:RS0134902`, 1Ob157/23d; 2024-04-08): »Der insolvente Ehegatte kann einen nach Insolvenzeröffnung entstandenen Aufteilungsanspruch wirksam geltend machen und das Aufteilungsverfahren einleiten, weil der Anspruch vor gerichtlicher Geltendmachung noch nicht der Exekution unterworfen ist und daher nicht die Insolvenzmasse betrifft.« Einordnung: Vor der gerichtlichen Geltendmachung ist der Aufteilungsanspruch nicht der Exekution unterworfen: bestätigt `aufteilung326` (ohne eingeleitetes Verfahren unpfändbar). Dass schon die Einleitung allein die Unpfändbarkeit beendet, sagt er nur nebenbei und im Zusammenhang der Insolvenzmasse; das Modell führt ‚nicht … oder nicht‘ weiter als Wortlautfrage (`Lesart326`, siehe Spannungen).
* § 326, OGH **RS0134397** (`ECLI:AT:OGH0002:2023:RS0134397`, 3Ob95/23a; 2023-06-21): »Das mit 1. 7. 2021 in Kraft getretene Bundesgesetz über die Gesamtreform des Exekutionsrechts (GREx), BGBl I 2021/86, hat einen einheitlichen Abschnitt „Exekution auf Vermögensrechte“ geschaffen und die bis dahin bestehende Aufteilung in die Abschnitte „Exekution auf Ansprüche auf Herausgabe und Leistung körperlicher Sachen“ und „Exekution auf sonstige Vermögensrechte“ aufgegeben. § 327 EO ordnet nunmehr die Bestellung eines Verwalters als Grundsatz an, von dem - vom betreibenden Gläubiger ausdrücklich zu beantragende - Ausnahmen gemäß § 330 EO bestehen. In der Exekution nach § 326 EO kann der Verwertungsantrag sowohl mit dem Exekutionsantrag verbunden als auch erst nachträglich gestellt werden. Wird die Exekution ohne Verwalter beantragt, so hat der Exekutionsantrag gemäß § 330 Abs 1 EO aber zwingend einen Verwertungsantrag zu enthalten. Wird kein Verwalter bestellt, so ist dem betreibenden Gläubiger nach § 330 Abs 3 EO die für die Verwertung des konkreten Vermögensrechts notwendige Ermächtigung zu erteilen. Dabei ist das Gericht an die Anträge des betreibenden Gläubigers gebunden.« Einordnung: **Ergänzung** (siehe Spannungen): Verwalter als Grundsatz (`bestellung327`), Absehen nur auf Antrag (§ 330 Abs 1, `bestellung327_ohneAntrag`), Bindung an die Anträge bei der Ermächtigung (`ermaechtigungNach330`).
* § 326, OGH **RS0120626** (`ECLI:AT:OGH0002:2006:RS0120626`, 1Ob151/05w; 2006-03-07): »Die Exekution auf einen Anspruch des Verpflichteten auf Herausgabe oder Leistung einer unbeweglichen Sache vollzieht sich in mehreren Etappen. Zunächst erfolgt gem den §§ 325 Abs 1, 294 ff EO die Pfändung des Herausgabeanspruchs, sodann wird gem §§ 325 Abs 2, 326, 303 ff EO der gepfändete Anspruch zur Einziehung überwiesen, und schließlich kommt es gem § 328 Abs 1 EO nach Eintritt der Fälligkeit des überwiesenen Anspruchs zur Übergabe der vom Drittschuldner zu leistenden unbeweglichen Sache an einen vom Gericht aus der Verwalterliste zu bestellenden Verwalter. Bei dieser […] handelt es sich jedoch nicht um eine Zwangsverwaltung im Sinn der §§ 97 ff EO. Das Gesetz regelt diese Verwaltung nicht, sodass auf die Tätigkeit dieses Verwalters die Vorschriften der §§ 158 ff EO über die vorläufige Verwaltung sinngemäß anzuwenden sind. Sodann beantragt der betreibende Gläubiger entweder eine Zwangsverwaltung, bei der er oder der Verwalter, dem die Liegenschaft iSd § 328 Abs 1 EO übergeben wurde, die bücherliche Eintragung des Eigentumsrechts des Verpflichteten erwirkt, oder er beantragt die Zwangsversteigerung der dem Verwalter übergebenen Liegenschaft, wobei es einer bücherlichen Eintragung des Verpflichteten nicht bedarf.« Einordnung: Rechtssatz zu einer früheren Fassung (§§ 325 und 328 Abs 1 der Fassung vor der Gesamtreform 2021: Übergabe einer unbeweglichen Sache an einen Verwalter); heute regelt § 335 die Liegenschaft, die dem Verwalter übergeben wird (`Freihandverkauf335`). Hier nicht modelliert.
* § 326, OGH **RS0003925** (`ECLI:AT:OGH0002:1977:RS0003925`, 3Ob24/77; 3Ob133/85; 2Ob563/87; 3Ob1072/92; 3Ob129/03x; 2004-03-25): »Für die unmittelbare Exekutionsführung auf ein Spareinlagebuch gelten die Sonderbestimmungen des § 296 EO. Diese Bestimmung gilt auch dann, wenn sich das Sparbuch in der Gewahrsame eines Dritten befindet. Der betreibende Gläubiger kann aber auch die Exekution durch Pfändung und Verwertung des Anspruches auf Herausgabe des Sparbuches führen. Dies wird insbesondere dann erforderlich sein, wenn der Dritte zur Herausgabe nicht bereit ist. Die Verwertung des gepfändeten Anspruches auf Herausgabe des Sparbuches geschieht gem § 325 Abs 2 und 326 Abs 2 EO durch Überweisung zur Einziehung.« Einordnung: Rechtssatz zu einer früheren Fassung (Herausgabeanspruch auf ein Sparbuch nach § 325 Abs 2 und § 326 Abs 2 alt, Überweisung zur Einziehung); nicht modelliert.
* § 326, OGH **RS0004234** (`ECLI:AT:OGH0002:1984:RS0004234`, 3Ob33/84; 1984-05-30): »Liegt ein typischer Schrankfachvertrag vor, müßte ein Antrag auf Überweisung des "Herausgabeanspruches" abgewiesen werden. Nur wenn zwischen den verpflichteten Parteien und der Bank vereinbart worden wäre, daß die Bank gewisse Gegenstände der verpflichteten Parteien für sie in Verwahrung nimmt, dann könnte es im Rahmen einer Herausgabeexekution zur Erlassung eines Überweisungsbeschlusses nach §§ 325 Abs 2, 326, 327 EO iS eines Überweisungsantrages der betreibenden Partei kommen.« Einordnung: Rechtssatz zu einer früheren Fassung (Überweisung eines Herausgabeanspruchs beim Schrankfach nach §§ 325 bis 327 alt); das Schrankfach regelt heute § 337. Nicht modelliert.
* § 326, OGH **RS0004220** (`ECLI:AT:OGH0002:1979:RS0004220`, 3Ob13/79; 1979-01-31): »Die Überlassung des Exekutionsobjektes an Zahlungsstatt ist zwar eine in der Exekutionsordnung vorkommende Verwertungsart; sie ist aber lediglich bei der Forderungsexekution zugelassen. Es handelt sich hierbei aber um einen Ausnahmefall, der damit zu begründen ist, daß es sich bei der Forderungexekution (§§ 290 ff EO) beim vollstreckbaren Anspruch und beim Exekutionsobjekt um wesensgleiche Rechte (Geldforderungen) handelt, die unmittelbar aufgerechnet werden können. In allen übrigen Fällen, bei denen das Exekutionsobjekt erst im Zuge des Verwertungsverfahrens realisiert, also zu Geld gemacht werden muß, ist die Überlassung des Exekutionsobjektes an den betreibenden Gläubiger an Zahlungsstatt grundsätzlich ausgeschlossen, auch bei der Exekution auf andere Vermögensrechte.« Einordnung: **Ergänzung** (siehe Spannungen), Rechtssatz zu einer früheren Fassung: `artNach331` (Überlassung an Zahlungs statt).
* § 326, OGH **RS0003909** (`ECLI:AT:OGH0002:1977:RS0003909`, 3Ob24/77; 1977-03-15): »Nach § 325 Abs 2 und 326 Abs 2 EO leg cit ist auch vorzugehen, wenn dem Verpflichteten nur ein Anspruch auf einen Teil der auf dem herauszugebenden Sparbuch befindlichen Spareinlage zustehen sollte, weil nur dadurch das eigentliche Exekutionsobjekt, nämlich der Teilanspruch des Verpflichteten auf den Sparbetrag sofort und mit Wirkung gegenüber dem Verwahrer des Sparbuches oder andere Personen in Beschlag genommen werden kann.« Einordnung: Rechtssatz zu einer früheren Fassung (Teilanspruch auf eine Spareinlage über den Herausgabeanspruch); nicht modelliert.
* § 326, OGH **RS0003895** (`ECLI:AT:OGH0002:1977:RS0003895`, 3Ob24/77; 1977-03-15): »Der betreibende Gläubiger kann im Falle, daß dem Verpflichteten nur ein Teil der Spareinlage zusteht, die Pfändung des Anspruches auf Herausgabe des Sparbuches ohne Beschränkung auf eine Quote begehren. Die Anspruchsexekution kann dann auf die Teilforderung fortgeführt werden; der Anspruch auf Herausgabe besteht in diesem Fall als gewöhnliche Geldforderung des Verpflichteten bezüglich seines Anteiles am Sparguthaben.« Einordnung: Rechtssatz zu einer früheren Fassung (Pfändung des Herausgabeanspruchs auf ein Sparbuch ohne Quote); nicht modelliert.
* § 327, OGH **RS0004234** (`ECLI:AT:OGH0002:1984:RS0004234`, 3Ob33/84; 1984-05-30): »Liegt ein typischer Schrankfachvertrag vor, müßte ein Antrag auf Überweisung des "Herausgabeanspruches" abgewiesen werden. Nur wenn zwischen den verpflichteten Parteien und der Bank vereinbart worden wäre, daß die Bank gewisse Gegenstände der verpflichteten Parteien für sie in Verwahrung nimmt, dann könnte es im Rahmen einer Herausgabeexekution zur Erlassung eines Überweisungsbeschlusses nach §§ 325 Abs 2, 326, 327 EO iS eines Überweisungsantrages der betreibenden Partei kommen.« Einordnung: Rechtssatz zu einer früheren Fassung, wie zu § 326; nicht modelliert.
* § 327, OGH **RS0003915** (`ECLI:AT:OGH0002:1972:RS0003915`, 8Ob45/72; 1972-03-21): »Das Begehren auf Herausgabe von Wertpapieren (Aktien), die sich in der Gewahrsame eines zu ihrer Herausgabe nicht bereiten Dritten befinden, im Wege der Drittschuldnerklage an den Überweisungsgläubiger selbst, ist zwar verfehlt; als bloße "minus" kann jedoch auf Ausfolgung an das Vollstreckungsorgan erkannt werden.« Einordnung: Rechtssatz zu einer früheren Fassung (Klage auf Herausgabe von Wertpapieren an den Überweisungsgläubiger); nicht modelliert.
* § 327, OGH **RS0004117** (`ECLI:AT:OGH0002:1965:RS0004117`, 8Ob22/65; 1965-02-09): »Vor der Überweisung zur Einziehung ist der betreibende Gläubiger nicht legitimiert, hinsichtlich der vom Drittschuldner zu Gericht erlegten Sache einen anderen Erlagsgegner auf Zustimmung zur Ausfolgung zu belangen.« Einordnung: Rechtssatz zu einer früheren Fassung (Legitimation des Gläubigers vor der Überweisung bei einer erlegten Sache); nicht modelliert.
* § 328, OGH **RS0004248** (`ECLI:AT:OGH0002:1984:RS0004248`, 3Ob17/84; 3Ob44/84; 3Ob88/86; 3Ob129/87; 3Ob59/90; 3Ob22/06s; 2006-03-29): »Der dem Verpflichteten aus einem Kaufvertrag zustehende materiellrechtliche Anspruch kann nach den §§ 331 ff in Exekution gezogen werden, wenn wegen der Übergabe der unbeweglichen Sache die Exekution nach §§ 325, 328 Abs 1 EO versagt wird, mangels Einverleibung des Eigentumsrechtes der Verpflichteten aber nach den Bestimmungen für die Exekution auf unbewegliches Vermögen ein Zugriff auf die Liegenschaft verhindert ist. Das an die Verkäuferin gerichtete Verbot, das Eigentumsrecht bücherlich der Verpflichteten zu übertragen, ist berechtigt.« Einordnung: Rechtssatz zu einer früheren Fassung (§§ 325, 328 Abs 1 und 331 ff alt); das Verbot an die Verkäuferin, das Eigentum zu übertragen, entspricht dem Leistungsverbot an den kraft eines Vermögensrechts verpflichteten Dritten: im Ergebnis wie `anordnung327`.
* § 328, OGH **RS0120626** (`ECLI:AT:OGH0002:2006:RS0120626`, 1Ob151/05w; 2006-03-07): »Die Exekution auf einen Anspruch des Verpflichteten auf Herausgabe oder Leistung einer unbeweglichen Sache vollzieht sich in mehreren Etappen. Zunächst erfolgt gem den §§ 325 Abs 1, 294 ff EO die Pfändung des Herausgabeanspruchs, sodann wird gem §§ 325 Abs 2, 326, 303 ff EO der gepfändete Anspruch zur Einziehung überwiesen, und schließlich kommt es gem § 328 Abs 1 EO nach Eintritt der Fälligkeit des überwiesenen Anspruchs zur Übergabe der vom Drittschuldner zu leistenden unbeweglichen Sache an einen vom Gericht aus der Verwalterliste zu bestellenden Verwalter. Bei dieser […] handelt es sich jedoch nicht um eine Zwangsverwaltung im Sinn der §§ 97 ff EO. Das Gesetz regelt diese Verwaltung nicht, sodass auf die Tätigkeit dieses Verwalters die Vorschriften der §§ 158 ff EO über die vorläufige Verwaltung sinngemäß anzuwenden sind. Sodann beantragt der betreibende Gläubiger entweder eine Zwangsverwaltung, bei der er oder der Verwalter, dem die Liegenschaft iSd § 328 Abs 1 EO übergeben wurde, die bücherliche Eintragung des Eigentumsrechts des Verpflichteten erwirkt, oder er beantragt die Zwangsversteigerung der dem Verwalter übergebenen Liegenschaft, wobei es einer bücherlichen Eintragung des Verpflichteten nicht bedarf.« Einordnung: Rechtssatz zu einer früheren Fassung, wie zu § 326; nicht modelliert.
* § 328, OGH **RS0004306** (`ECLI:AT:OGH0002:1988:RS0004306`, 3Ob129/87; 8Ob128/02k; 2002-08-08): »Die Rangordnung, in der mehrere betreibende Parteien, denen die Exekution auf einen Anspruch auf Herausgabe und Leistung einer körperlichen unbeweglichen Sache nach § 328 EO bewilligt ist, bei der Verteilung des im Zuge der Verwertung des Anspruches durch die Zwangsversteigerung der unbeweglichen Sache erzielten Meistbots zum Zug kommen, richtet sich nicht nach dem Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens im Grundbuch, sondern nach dem Zeitpunkt der Anspruchspfändung.« Einordnung: Rechtssatz zu einer früheren Fassung (Rang mehrerer Gläubiger nach dem Zeitpunkt der Anspruchspfändung); heute hat das Pfandrecht den Rang des gepfändeten Rechts (§ 328 Abs 4 Satz 2, `vorrang328`) und die Anmerkung nach § 335 Abs 1 einen eigenen Rang (`Freihandverkauf335.rang335`). Nicht als Sicht geführt.
* § 328, OGH **RS0004343** (`ECLI:AT:OGH0002:1988:RS0004343`, 3Ob129/87; 1988-03-23): »Die Frist zur Antragstellung nach § 328 Abs 3 EO läuft für jeden Gläubiger gesondert.« Einordnung: Rechtssatz zu einer früheren Fassung (Antragsfrist nach § 328 Abs 3 alt); nicht modelliert.
* § 328, OGH **RS0004304** (`ECLI:AT:OGH0002:1981:RS0004304`, 3Ob7/81; 3Ob129/87; 1988-03-23): »Bei einer Zwangsversteigerung nach § 328 Abs 2 EO bedarf es zwar nicht einer bücherlichen Eintragung des Eigentumsrechtes des Verpflichteten, aber es müssen entsprechende Urkunden vorliegen, die sein Eigentumsrecht beweisen.« Einordnung: Rechtssatz zu einer früheren Fassung (Zwangsversteigerung nach § 328 Abs 2 alt: Urkunden über das Eigentum); heute § 335 Abs 1 und § 135a. Nicht modelliert.
* § 328, OGH **RS0004329** (`ECLI:AT:OGH0002:1953:RS0004329`, 1Ob317/53; 3Ob57/87 (3Ob58/87); 1987-06-17): »Die Übergabe einer Liegenschaft an Mitberechtigte kann nur einheitlich erfolgen. Eine Übergabe nach Bruchteilen ist nicht möglich. Bei Pfändung des Anspruches eines Teilhabers können die Mitberechtigten nicht die Übergabe gemäß einem Räumungstitel an alle Berechtigten verlangen.« Einordnung: Rechtssatz zu einer früheren Fassung (einheitliche Übergabe einer Liegenschaft an Mitberechtigte); nicht modelliert.
* § 328, OGH **RS0001020** (`ECLI:AT:OGH0002:1952:RS0001020`, 3Ob158/52; 3Ob17/84; 3Ob88/86; 1986-12-17): »Eine Exekution nach § 328 EO ist auch dann zulässig, wenn der Verpflichtete schon bücherlicher Eigentümer der unbeweglichen Sache ist, da diese Exekution nicht nur einen Anspruch der verpflichteten Partei auf Übertragung des Eigentums sondern auch auf Übergabe einer Liegenschaft betreffen kann. War der Anspruch der verpflichtetn Partei auf Übergabe im Zeitpunkt der Exekutionsbewilligung bereits erfüllt, so ist die Exekution - ohne daß es einer besonderen Einstellung bedürfe - wirkungslos, wie dei Pfändung und Überweisung einer nicht bestehenden Geldforderung.« Einordnung: Rechtssatz zu einer früheren Fassung (Exekution nach § 328 alt bei bücherlichem Eigentum); nicht modelliert.
* § 328, OGH **RS0004237** (`ECLI:AT:OGH0002:1984:RS0004237`, 3Ob17/84; 3Ob88/86; 1986-12-17): »Die Exekutionsführung nach §§ 325, 328 Abs 1 EO setzt voraus, daß die Übergabe der Liegenschaft an den Verpflichteten noch nicht erfolgt ist. Daß der Überweisungsgläubiger vom Drittschuldner im Rahmen einer Exekution nach § 328 EO auch nur die Erklärung der Aufsandung verlangen kann (Holzhammer 2. Auflage, 252), findet im Gesetz, das die Übergabe der Liegenschaft vom Drittschuldner an den bestellten Verwalter als einzigen Fall der Einziehung des Anspruches des Verpflichteten vorsieht, nicht Deckung.« Einordnung: Rechtssatz zu einer früheren Fassung (Exekution nach §§ 325, 328 Abs 1 alt vor der Übergabe); nicht modelliert.
* § 328, OGH **RS0004314** (`ECLI:AT:OGH0002:1986:RS0004314`, 3Ob88/86; 1986-12-17): »In dem besonderen Falle, daß betreibende Partei und Drittschuldner in einer Person zutreffen, kann auf die Einschaltung eines von der betreibenden Partei unabhängigen Verwalters nicht verzichtet werden. Die Bestellung des Verwalters ist daher auch dann geboten, wenn er nicht mehr die Übergabe des Liegenschaftsanteils vom Drittschuldner erwirken kann, sondern nur die zur vertragsgemäßen Erfüllung des Anspruches auf Einverleibung des Eigentums erforderlichen Schritte zu setzen hat.« Einordnung: Rechtssatz zu einer früheren Fassung (Verwalter, wenn Gläubiger und Drittschuldner eine Person sind); im Ergebnis wie der Grundsatz der Bestellung (`bestellung327`). Nicht als Sicht geführt.
* § 328, OGH **RS0004326** (`ECLI:AT:OGH0002:1986:RS0004326`, 3Ob88/86; 1986-12-17): »Es ist unnötig und unzulässig, den Anspruch auf Herausgabe einer unbeweglichen Sache zu pfänden und nach Herausgabe an den Verwalter Zwangsversteigerung zur Hereinbringung einer vollstreckbaren Geldforderung des betreibenden Gläubigers zu führen, wenn der Verpflichtete ohnehin bücherlicher Eigentümer ist.« Einordnung: Rechtssatz zu einer früheren Fassung (Herausgabeanspruch, wenn der Verpflichtete schon bücherlicher Eigentümer ist); nicht modelliert.
* § 330, OGH **RS0003990** (`ECLI:AT:OGH0002:1984:RS0003990`, 3Ob37/84; 1Ob692/84; 3Ob517/85; 5Ob549/85; 6Ob677/87; 1Ob655/89; 4Ob552/91; 6Ob61/09b; 1Ob241/13t; 1Ob244/14k; 1Ob120/17d; 1Ob133/17s; 1Ob58/18p; 1Ob44/18d; 1Ob180/23m; 2024-02-09): »Unter den in § 91 Abs 1 EheG genannten Voraussetzungen ist der Wert des Fehlenden in die Aufteilung einzubeziehen, also zu fingieren das Fehlende sei dem Verpflichteten schon durch Aufteilung zugekommen. Es steht daher keinem der beiden Ehegatten ein Herausgabeanspruch gegen den Dritten zu, ein solcher kann daher auch nicht gepfändet werden.« Einordnung: Rechtssatz zu einer früheren Fassung (Exekutionsbeschränkung nach § 330 alt bei Aufteilung nach dem EheG); heute § 326 Abs 2 Z 1. Nicht modelliert.
* § 330, OGH **RS0003995** (`ECLI:AT:OGH0002:1988:RS0003995`, 3Ob151/88; 1988-12-14): »Die Exekutionsbeschränkung nach § 330 EO kommt erst nach der Ehescheidung zum Tragen.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 330 alt erst nach der Scheidung); heute § 326 Abs 2 Z 1. Nicht modelliert.
* § 331, OGH **RS0004168** (`ECLI:AT:OGH0002:1984:RS0004168`, 3Ob151/83; 1Ob533/90; 1Ob524/92; 3Ob108/95; 3Ob249/00i; 3Ob238/02z; 3Ob255/02z; 9Ob138/06v; 3Ob83/08i; 6Ob244/12v; 6Ob180/25a; 2026-06-30): »Der Geschäftsanteil des Gesellschafters einer Gesellschaft mit beschränkter Haftung ist der "Inbegriff der Rechte und Pflichten" oder die "Gesamtheit der Rechte", die dem GmbH-Gesellschafter zukommen. Zwischen dem "Geschäftsanteil" dem "Gesellschaftsanteil" oder den "Ansprüchen ...... als Gesellschafter" besteht daher kein Unterschied.« Einordnung: Geschäftsanteil und Gesellschaftsanteil sind dasselbe: bestätigt `Gegenstand331.gesellschaftsanteil` (§ 330 Abs 4 Z 3, § 331 Abs 2 Z 4).
* § 331, OGH **RS0120752** (`ECLI:AT:OGH0002:2006:RS0120752`, 3Ob217/05s; 3Ob16/06h; 6Ob18/07a; 6Ob235/08i; 6Ob136/09g; 3Ob177/10s; 3Ob166/11z; 6Ob228/17y; 17Ob19/25f; 2026-02-25): »Die dem Stifter gegenüber einer Privatstiftung zustehenden Gesamtrechte unterliegen ungeachtet der Bestimmung des § 3 Abs 3 PSG der Exekution nach §§ 331 ff EO, wenn er sich das Recht auf Widerruf vorbehielt und nach der Stiftungserklärung oder nach § 36 Abs 4 PSG zumindest zum Teil Letztbegünstigter ist, und/oder sich ein Änderungsrecht vorbehielt.« Einordnung: Gesamtrechte des Stifters als Vermögensrecht (§§ 331 ff der früheren Gliederung, heute § 326): ob ein Recht vermögenswert ist, ist in `vermoegensrecht326` eine Wertung als Eingabe. Nicht eigens modelliert.
* § 331, OGH **RS0124636** (`ECLI:AT:OGH0002:2009:RS0124636`, 3Ob287/08i; 3Ob13/25w; 3Ob32/25i; 2025-06-24): »Nicht die Internet-Domain als solche stellt ein pfändbares Vermögensrecht im Sinn des § 331 EO dar, sondern die Gesamtheit der schuldrechtlichen Ansprüche, die dem Inhaber der Domain gegenüber der Registrierungsstelle aus dem der Domain-Registrierung zugrunde liegenden Vertragsverhältnis zustehen, ist Gegenstand der Pfändung.« Einordnung: Gegenstand der Pfändung bei einer Domain (§ 331 der früheren Gliederung): Wertung in `vermoegensrecht326`, nicht eigens modelliert.
* § 331, OGH **RS0119486** (`ECLI:AT:OGH0002:2004:RS0119486`, 3Ob101/04f; 3Ob13/25w; 2025-05-28): »Das der verpflichteten Partei gegenüber Dritten zustehende Recht auf Naturalrestitution wegen mangelhafter Erfüllung eines Werkvertrages ist kein iSd § 331 EO verwertbares "anderes Vermögensrecht". (Hier: Der Betreibende (= Bauherr), dem gegen die verpflichtete Partei (= Generalunternehmer) ein Anspruch auf die Behebung von Bauschäden an einer ihm gehörenden Liegenschaft zusteht, beantragte die Exekution gemäß § 331 EO durch Pfändung des der verpflichteten Partei gegenüber ihren Subunternehmern (= Drittschuldner) zustehenden Rechts auf Naturalrestitution und Verwertung in der Form, dass die Drittschuldner die Schadensbehebungen durchführen, zu denen die verpflichtete Partei gegenüber dem Betreibenden durch Versäumungsurteil rechtskräftig verhalten wurden.)« Einordnung: Recht auf Naturalrestitution kein verwertbares Vermögensrecht (§ 331 der früheren Gliederung): Wertung in `vermoegensrecht326` (‚vermögenswert‘), nicht eigens modelliert.
* § 331, OGH **RS0120349** (`ECLI:AT:OGH0002:2005:RS0120349`, 3Ob148/05v; 3Ob217/05s; 3Ob16/06h; 3Ob75/07m; 3Ob217/10y; 3Ob177/10s; 5Ob84/12g; 3Ob223/23z; 3Ob13/25w; 2025-05-28): »Zweck der §§ 330 ff EO ist, die Exekutionsmöglichkeiten zu erweitern und sämtliche von anderen Exekutionsarten nicht erfassten, aber als Exekutionsobjekte in Betracht kommenden Vermögensrechte des Verpflichteten zu erfassen, weshalb bei der Beurteilung, ob ein Vermögensrecht diesen Bestimmungen unterfällt und gepfändet werden darf, großzügig vorzugehen und im Zweifel die Exekutionsunterworfenheit anzunehmen ist.« Einordnung: Großzügige Auslegung, im Zweifel exekutionsunterworfen (§§ 330 ff der früheren Gliederung): eine Regel für die Wertung ‚vermögenswert‘; das Modell setzt keine Voreinstellung und gibt bei offener Wertung offen (`vermoegensrecht326`). Nicht als Sicht geführt.
* § 331, OGH **RS0001249** (`ECLI:AT:OGH0002:1983:RS0001249`, 3Ob99/83; 3Ob52/86; 3Ob180/88; 3Ob41/94; 3Ob14/95; 3Ob188/97m; 3Ob28/99k; 3Ob88/04v; 3Ob101/04f; 3Ob148/05v; 3Ob217/05s; 3Ob16/06h; 3Ob225/07w; 3Ob95/23a; 3Ob13/25w; 2025-05-28): »Dass das gepfändete Recht verwertbar ist, muss im Exekutionsantrag weder bewiesen noch bescheinigt werden. Nur wenn sich schon aus dem Exekutionsantrag ergibt, dass es sich um ein nicht pfändbares Recht handelt, ist der Exekutionsantrag abzuweisen. Stellt sich erst im Laufe des Verfahrens heraus, dass eine Verwertung des gepfändeten Rechtes aus rechtlichen oder tatsächlichen Gründen nicht möglich ist, so ist das Verfahren je nach der Lage nach § 39 Abs 1 Z 2 und Z 8 EO einzustellen.« Einordnung: Bescheinigung der Verwertbarkeit im Antrag und Einstellung nach § 39 (§ 331 der früheren Gliederung): Verfahren, nicht modelliert.
* § 331, OGH **RS0004099** (`ECLI:AT:OGH0002:1958:RS0004099`, 7Ob44/58; 7Ob77/62; 3Ob42/72; 7Ob65/78; 2Ob26/80; 2Ob60/80; 7Ob125/98b; 8Ob26/03m; 7Ob108/11z; 7Ob130/17v; 7Ob175/18p; 7Ob139/18v; 7Ob94/24k; 2024-08-28): »Der geschädigte Haftpflichtgläubiger muss, um die dem Versicherungsnehmer vom Versicherer geschuldete Leistung zu erlangen, den dem Versicherungsnehmer zustehenden Befreiungsanspruch auf Grund eines gegen ihn erwirkten Exekutionstitel pfänden und sich überweisen lassen; diese Pfändung wandelt ebenso wie die Konkurseröffnung den Befreiungsanspruch des Versicherungsnehmers in einen Leistungsanspruch um. Der dem Versicherungsnehmer gegen den Versicherer zustehende Anspruch ist ein Bestandteil des Vermögens des Gemeinschuldners, das der Exekution unterliegt und daher in die Konkursmasse fällt.« Einordnung: Befreiungsanspruch gegen den Haftpflichtversicherer als Exekutionsobjekt: nicht modelliert.
* § 331, OGH **RS0000085** (`ECLI:AT:OGH0002:1955:RS0000085`, 1Ob454/55; 7Ob18/57 (7Ob202/57); 3Ob180/55; 3Ob29/74; 3Ob120/80; 3Ob58/82; 3Ob23/84; 3Ob53/88; 3Ob74/92; 3Ob63/95; 3Ob2021/96v; 3Ob28/99k; 3Ob133/99a; 3Ob149/02m; 3Ob21/03i; 3Ob170/03a; 3Ob226/03m; 3Ob309/04v; 3Ob113/05x; 3Ob22/06s; 3Ob217/05s; 3Ob16/06h; 3Ob102/06f; 9Ob83/06f; 3Ob26/08g; 3Ob264/09h; 3Ob217/10y; 3Ob86/11k; 3Ob223/12h; 3Ob136/13s; 3Ob180/14p; 3Ob223/23z; 2024-04-03): »In die Prüfung der Frage, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt besteht, hat sich das zur Bewilligung der Exekution berufene Gericht nicht einzulassen.« Einordnung: Das Bewilligungsgericht prüft das Bestehen der Forderung nicht: Verfahren, nicht modelliert.
* § 331, OGH **RS0053189** (`ECLI:AT:OGH0002:1995:RS0053189`, 3Ob14/95; 3Ob188/97m; 3Ob75/07m; 3Ob225/07w; 3Ob126/09i; 5Ob84/12g; 6Ob63/20p; 5Ob220/20v; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Voraussetzung der Zulässigkeit der Exekution bei den Rechten im Sinn des § 331 EO ist ua, dass das zu pfändende Recht zur Zeit der Exekutionsführung dem Verpflichteten zusteht.« Einordnung: Das Recht muss dem Verpflichteten zur Zeit der Exekution zustehen: in `vermoegensrecht326` Teil der Eingabe, nicht eigens modelliert.
* § 331, OGH **RS0004046** (`ECLI:AT:OGH0002:1980:RS0004046`, 3Ob55/80; 3Ob218/99a; 3Ob217/05s; 3Ob16/06h; 3Ob126/17a; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Die Verwertung von Vermögensrechten im Sinne der §§ 331 ff EO kann aus rechtlichen Gründen unmöglich sein, zum Beispiel weil sie höchstpersönlich sind und daher auf einen anderen nicht übertragen werden können. Aber auch wenn das Recht als solches nicht übertragen werden kann, ist die Pfändung zulässig, wenn es wenigstens seiner Ausübung nach übertragen werden kann (Zwangsverwaltung durch hiezu fachlich befähigten Zwangsverwalter).« Einordnung: **Einschränkung** (siehe Spannungen): `uebertragbarkeitNach326` (Pfändung zulässig, wenn die Ausübung übertragbar ist).

## Spannungen

### Unübertragbare Rechte, deren Ausübung übertragbar ist
**Art:** Einschränkung

**Wortlaut:** § 326 Abs 2 Z 2 EO (`NOR40233846`): „höchstpersönliche oder sonst unübertragbare Rechte,“

**Rechtsprechung:** OGH RS0004046, 3Ob223/23z, 2024-04-03: »Die Verwertung von Vermögensrechten im Sinne der §§ 331 ff EO kann aus rechtlichen Gründen unmöglich sein, zum Beispiel weil sie höchstpersönlich sind und daher auf einen anderen nicht übertragen werden können. Aber auch wenn das Recht als solches nicht übertragen werden kann, ist die Pfändung zulässig, wenn es wenigstens seiner Ausübung nach übertragen werden kann (Zwangsverwaltung durch hiezu fachlich befähigten Zwangsverwalter).«

**Modell:** `uebertragbarkeitNach326` gibt nach dem Wortlaut bei einem unübertragbaren Recht ‚ausgeschlossen‘, nach der Rechtsprechung nur, wenn auch die Ausübung nicht übertragbar ist; `uebertragbarkeit326` gibt offen, wo die Sichten abweichen (`unpfaendbar326_beispiele`).

### Ermächtigung nur im Rahmen der Anträge
**Art:** Ergänzung

**Wortlaut:** § 330 Abs 3 Satz 1 EO (`NOR40233850`): „Wird kein Verwalter bestellt, so hat das Exekutionsgericht den betreibenden Gläubiger zur Geltendmachung und Einklagung des gepfändeten Rechtes (§ 308), zur Geltendmachung einer Teilung, Einleitung des Auseinandersetzungsverfahrens und Kündigung sowie zur Abgabe der sonst zur Ausübung und Nutzbarmachung des gepfändeten Rechtes erforderlichen Erklärungen für den Verpflichteten ermächtigen.“

**Rechtsprechung:** OGH RS0134397, 3Ob95/23a, 2023-06-21: »Das mit 1. 7. 2021 in Kraft getretene Bundesgesetz über die Gesamtreform des Exekutionsrechts (GREx), BGBl I 2021/86, hat einen einheitlichen Abschnitt „Exekution auf Vermögensrechte“ geschaffen und die bis dahin bestehende Aufteilung in die Abschnitte „Exekution auf Ansprüche auf Herausgabe und Leistung körperlicher Sachen“ und „Exekution auf sonstige Vermögensrechte“ aufgegeben. § 327 EO ordnet nunmehr die Bestellung eines Verwalters als Grundsatz an, von dem - vom betreibenden Gläubiger ausdrücklich zu beantragende - Ausnahmen gemäß § 330 EO bestehen. In der Exekution nach § 326 EO kann der Verwertungsantrag sowohl mit dem Exekutionsantrag verbunden als auch erst nachträglich gestellt werden. Wird die Exekution ohne Verwalter beantragt, so hat der Exekutionsantrag gemäß § 330 Abs 1 EO aber zwingend einen Verwertungsantrag zu enthalten. Wird kein Verwalter bestellt, so ist dem betreibenden Gläubiger nach § 330 Abs 3 EO die für die Verwertung des konkreten Vermögensrechts notwendige Ermächtigung zu erteilen. Dabei ist das Gericht an die Anträge des betreibenden Gläubigers gebunden.«

**Modell:** `ermaechtigungNach330` gibt nach dem Wortlaut ohne Verwalter für jede Maßnahme des Satzes 1 ‚besteht‘, nach der Rechtsprechung ohne Antrag auf die Maßnahme ‚ausgeschlossen‘; `ermaechtigung330` gibt dort offen (`zustaendig330_beispiele`). Den Grundsatz der Bestellung und das Absehen nur auf Antrag rechnet `bestellung327` schon nach dem Wortlaut.

### Kein Leistungsverbot an den Bestandgeber eines Unternehmens
**Art:** Einschränkung

**Wortlaut:** § 327 Abs 2 Satz 2 EO (`NOR40233847`): „Dritten, die kraft eines Vermögensrechts zu Leistungen an die verpflichtete Partei verpflichtet sind, ist zu verbieten, an diese zu leisten.“

**Rechtsprechung:** OGH RS0123425, 3Ob260/07t, 2008-04-10 (zu § 331 Abs 1 Satz 2 der Fassung vor der Gesamtreform 2021, gleichlautend): »Die Pfändung eines Unternehmens samt damit verbundener Bestand- und Nutzungsrechte wird durch das an den Verpflichteten gerichtete Verfügungsverbot bewirkt. Einem Bestandgeber des Verpflichteten ist kein Leistungsverbot zu erteilen, weil er nicht Dritter iSd §331 Abs1 zweiter Satz EO ist und ein solches Verbot der exekutiven Verwertung des Unternehmens durch Zwangsverwaltung oder Zwangsverpachtung im Wege stünde.«

**Modell:** `anordnungNach327` gibt nach dem Wortlaut das Leistungsverbot an jeden verpflichteten Dritten, nach der Rechtsprechung beim Bestandgeber eines gepfändeten Unternehmens ‚ausgeschlossen‘; `anordnung327` gibt dort offen (`pflicht327_beispiele`).

### Überlassung an Zahlungs statt
**Art:** Ergänzung

**Wortlaut:** § 331 Abs 1 EO (`NOR40233851`): „Die Verwertung geschieht insbesondere durch Verkauf, Versteigerung, Zwangsverwaltung, Verpachtung oder Vermietung.“

**Rechtsprechung:** OGH RS0004220, 3Ob13/79, 1979-01-31 (frühere Fassung): »Die Überlassung des Exekutionsobjektes an Zahlungsstatt ist zwar eine in der Exekutionsordnung vorkommende Verwertungsart; sie ist aber lediglich bei der Forderungsexekution zugelassen. Es handelt sich hierbei aber um einen Ausnahmefall, der damit zu begründen ist, daß es sich bei der Forderungexekution (§§ 290 ff EO) beim vollstreckbaren Anspruch und beim Exekutionsobjekt um wesensgleiche Rechte (Geldforderungen) handelt, die unmittelbar aufgerechnet werden können. In allen übrigen Fällen, bei denen das Exekutionsobjekt erst im Zuge des Verwertungsverfahrens realisiert, also zu Geld gemacht werden muß, ist die Überlassung des Exekutionsobjektes an den betreibenden Gläubiger an Zahlungsstatt grundsätzlich ausgeschlossen, auch bei der Exekution auf andere Vermögensrechte.«

**Modell:** Die Liste des § 331 Abs 1 ist offen (‚insbesondere‘): nach dem Wortlaut sagt sie zur Überlassung an Zahlungs statt nichts, nach der Rechtsprechung ist sie ‚ausgeschlossen‘; `art331` gibt offen (`art331_beispiele`). Für ein Unternehmen entscheidet § 341 Abs 1 über jede Art außer Zwangsverwaltung und Verpachtung (`vorbehalt341`); dort sagt `art331` nichts, die Antwort gibt `Unternehmen341.art341` (`Unternehmen341.art341_wie331`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚solange ein Aufteilungsverfahren nicht eingeleitet wurde oder nicht … Einzelrechte begründet wurden‘ (§ 326 Abs 2 Z 1):** unpfändbar, bis eines von beiden geschehen ist, oder bis beides geschehen ist. `Lesart326`; `aufteilung326` gibt offen, wo die Lesarten abweichen (`unpfaendbar326_beispiele`). OGH RS0134902 spricht nebenbei für die erste Lesart (siehe Rechtsprechung).
* **‚nicht (Z 1) …, oder (Z 2) …‘ (§ 330 Abs 2):** Einstellung, wenn eines von beiden fehlt, oder erst, wenn beides fehlt. `Lesart330`; `einstellung330` gibt offen, wo die Lesarten abweichen (`einstellung330_beispiele`).
* **Miteigentumsanteile, die nicht durch Teilung verwertet werden sollen (§ 326 Abs 1 Satz 2):** als Liegenschaftsanteile von §§ 88 ff erfasst (`vermoegensrecht326`: ‚nein‘, **Folgerung** aus Satz 1).
* **Wer die Drittschuldnererklärung aufträgt (§ 328 Abs 5 Satz 1):** wer nach Abs 2 das Zahlungsverbot zustellt (‚gleichzeitig mit dem Zahlungsverbot‘), oder wahlweise Gericht und Verwalter. `Lesart328`; `auftrag328` gibt offen, wo sie abweichen; nie dürfen beide zugleich (`auftrag328_nie_beide`).
* **Pflicht des Gerichts nach § 301 Abs 1 Satz 1 neben dem ‚kann‘ (§ 328 Abs 5 Satz 1):** `verweis328` gibt für diesen Teil des Verweises offen.
* **‚(§ 308)‘ in § 329 Abs 1:** nur der Umfang der Befugnis oder der ganze § 308 samt Abs 4 (Überweisung an den Gläubiger trotz Verwalter). `LesartVerweis329`; `zustaendig330` gibt für den Gläubiger mit Verwalter offen, wo die Lesarten abweichen.
* **Kündigung als Verwertung (§ 331 Abs 1):** Abs 1 nennt sie nicht, § 330 Abs 4 Z 4 und § 331 Abs 2 Z 5 setzen sie als Verwertung voraus: `artNach331` gibt ‚besteht‘ (**Folgerung**).
* **‚In den übrigen Fällen‘ (§ 330 Abs 3 Satz 2):** ohne Verwalter für die Verwertung selbst; die Maßnahmen des Satzes 1 bleiben beim ermächtigten Gläubiger (`gericht330`, `zustaendig330_genau_einer`).

## Befunde

* **§ 327 Abs 1 Satz 2, § 330 Abs 1 und 4 (`bestellung327_abs4`, `bestellung327_ohneAntrag`):** Bei einer Verwertung nach § 330 Abs 4 ist für alle Eingaben ein Verwalter zu bestellen; ohne Antrag des Gläubigers wird nie von der Bestellung abgesehen.
* **§ 330 Abs 4 und § 331 Abs 2 (`bestellpflicht330_genehmigung331`):** Jede Verwertung mit Bestellpflicht bedarf der Genehmigung; umgekehrt nicht (die Zwangsverwaltung bedarf der Genehmigung, eine Bestellpflicht nennt § 330 Abs 4 für sie nicht).
* **§ 326 Abs 3 und § 292 Abs 1 (`zusammenrechnung326_292`):** ‚ausgeschlossen‘ nur, wenn § 292 Abs 1 die Zusammenrechnung bejaht und sie unterbleibt.
* **§ 328 Abs 1 und 2 und § 294 (`gepfaendet328_wie294`, `zustellung328_wie294`):** Pfändungstag und Zuständigkeit für die Zustellung rechnen wie bei der Geldforderung.
* **§ 328 Abs 5 und § 301 (`auftrag328_wie301`, `auftrag328_nie_beide`, `haftung328_feiertag`):** Der Auftrag folgt in der ersten Lesart § 301 Abs 1; Haftung und Kosten lesen die Frist von vier Wochen: Zustellung am 10. 11. 2026, rechnerisches Ende am Feiertag 8. 12., verschoben auf den 9. 12., ab 10. 12. Haftung.
* **§ 329 Abs 1 und § 308 Abs 1 (`befugnis329_wie308`):** Ist der Verwalter zur Geltendmachung befugt, so auch zum Empfang der Zahlung nach § 308.
* **§ 329 und § 330 Abs 3 (`zustaendig330_nie_zwei`, `zustaendig330_genau_einer`, `zustaendig330_beispiele`):** Für alle Eingaben sind nie zwei zugleich zuständig; ohne Verwalter und ohne offene Sicht genau einer. Jede Rolle entscheidet in einem Beispiel, auch Verwalter bestellt und Antrag des Gläubigers zugleich.
* **§ 326 Abs 2 Z 4 (`unternehmen326_grenzen`, `unternehmen326_feststellung`):** Ist nichts bewiesen, wird die Prägung mit vier Arbeitnehmern vermutet, mit fünf nicht; eine Feststellung in die eine oder andere Richtung geht der Vermutung für alle Eingaben vor.
* **§ 328 Abs 4 Satz 2 und § 336 Abs 1 Satz 2 (`rangfolge328`):** Beide Sätze bestimmen den Rang mit denselben Worten und rechnen dieselbe Rangfolge (`Eigentumsvorbehalt336.vorrang336_wie328`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Befugnis, Pflicht oder Zuständigkeit = ‚besteht‘; ‚unpfändbar‘, ‚unwirksam‘, ‚darf nur‘ nicht erfüllt = ‚ausgeschlossen‘; ‚auf Antrag‘ (§ 327 Abs 1, § 330 Abs 1 und 2) und ‚bedürfen der Genehmigung‘ als notwendige Bedingung; ‚insbesondere‘ = Beispiele einer offenen Liste; Schweigen = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Beträge in Cent. Antrag, Bestellung, Bewilligung, Zustellungen, Arbeitnehmerzahl, Art und Gegenstand der Verwertung sind Tatsachen; vermögenswert, unübertragbar, erforderlich, Befriedigung und höherer Erlös (§ 330 Abs 2) sind Wertungen ohne Voreinstellung; zur Prägung (§ 326 Abs 2 Z 4) nimmt das Modell den Stand der Feststellung (`Praegung326`).
* Unmögliche Eingaben ergeben none (Haftung und Kosten vor der Zustellung des Auftrags).
* Gesetzliche Feiertage nach dem Kalender (`Grundlagen.Fristende.anerkannterFeiertag`); das Ende der vier Wochen rückt an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag, am Karfreitag bleibt das offen (materielle Frist, wie `Drittschuldnererklaerung300a.erklaerungsfristEnde301`).

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review: 197 Mutanten, 182 gültig, 165 getötet, 17 überlebt, 15 ungültig. Gleichwertige Überlebende:
* Tausch der Argumente von `Wertung.und`, `Wertung.oder` und `Zustaendigkeit5b.beide5b` (in `vermoegensrecht326`, `aufteilung326`, `uebertragbarkeitNach326`, `anordnung327`, `auftrag328`, `einstellungNach330` (zweimal), `einstellung330`, `ermaechtigung330`, `zustaendig330`, `art331`): symmetrisch.
* Verneinung einer Tatsache im Aufruf einer Lesart oder Sicht, die sie nicht liest (`auftrag328`: ermittelt in `Lesart328.wahlweise`; `ermaechtigung330`: Antrag im Wortlaut; `zustaendig330`: Antrag in `LesartVerweis329.umfang`).
* `zustaendig330`: Verneinung des Antrags in `LesartVerweis329.ganz`; die andere Lesart gibt ‚nicht geregelt‘, beide zusammen also offen, gleich ob der Antrag gestellt ist.
* `haftung328`, `kosten328`: `Teil328.verstaendigung` statt `Teil328.folgen`; `verweis328` gibt für beide ‚besteht‘.

Ohne gültigen Mutanten des Werkzeugs: `uebertragbarkeit326`, `unternehmen326`, `gepfaendet328`, `verweis328`, `artNach331`. Handmutanten (Kopien unter `~/scratch/eo/tmp-A18/hm`): `uebertragbarkeit326` mit zweimal der Wortlautsicht, `unternehmen326` mit `folgeWenn` statt `ausschlussWenn`, `gepfaendet328` mit ‚nein‘ beim verbücherten Recht und mit offen ohne Dritten, `verweis328` mit ‚besteht‘ für die Auftragspflicht, `artNach331` mit ‚nicht geregelt‘ für die Rechtsprechung zur Überlassung an Zahlungs statt und mit ‚besteht‘ für sonstige Arten: alle sieben getötet. Bei `art331` ist der einzige gültige Mutant die genannte Vertauschung; ein Handmutant ohne die Prüfung von `vorbehalt341` bricht `art331_beispiele`.

## Nicht modelliert

* ‚unverzüglich‘ (§ 327 Abs 1 Satz 2): kein Zeitpunkt, die Pflicht zur Ermittlung ist ein Ausgang ohne Frist.
* Die Aufhebung der vollzogenen Exekutionsakte im Einzelnen (§ 330 Abs 2 Satz 1) und das Verfahren der Bewilligung, Genehmigung und Ermächtigung (Beschluss, Rekurs).
* Form und Inhalt der pfandweisen Beschreibung (§ 328 Abs 3) und der Drittschuldnererklärung (über `Drittschuldnererklaerung300a`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 326–331 EO, OGH RS0004046, RS0134397, RS0123425, RS0004220 | `zustaendig330_genau_einer`, `auftrag328_wie301`, `haftung328_feiertag`, `bestellung327_abs4`, `zusammenrechnung326_292`, `unternehmen326_grenzen`

namespace AustrianLawLean.EO.Vermoegensrecht326

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Ueberweisung303 (Einzieher303)
open AustrianLawLean.EO.Pfaendung294 (Zugang294 stand294 gepfaendet294)
open AustrianLawLean.EO.Zusammenrechnung292 (Bezug292 zusammenrechnungAbs1_292)
open AustrianLawLean.EO.Drittschuldnererklaerung300a (Erklaerung301 Empfaenger301 uebersendung301)

/-! ## Gemeinsame Typen der §§ 326 bis 345 -/

/-- Wie ein Vermögensrecht verwertet wird (§ 331 Abs 1: ‚insbesondere‘, die Liste ist offen). Gemeinsamer Typ für §§ 326 bis 345. -/
inductive Verwertungsart331 where
  /-- Verkauf (§ 331 Abs 1; Freihandverkauf, §§ 334, 335). -/
  | verkauf
  /-- Öffentliche Versteigerung (§ 331 Abs 1, § 334). -/
  | versteigerung
  /-- Zwangsverwaltung (§ 331 Abs 1, § 332). -/
  | zwangsverwaltung
  /-- Verpachtung (§ 331 Abs 1, § 333). -/
  | verpachtung
  /-- Vermietung (§ 331 Abs 1, § 333). -/
  | vermietung
  /-- Kündigung (eines Gesellschaftsverhältnisses, § 330 Abs 4 Z 4, § 331 Abs 2 Z 5; in Abs 1 nicht genannt). -/
  | kuendigung
  /-- Überlassung an den Gläubiger an Zahlungs statt (in den §§ 326 ff nicht genannt; OGH RS0004220). -/
  | anZahlungsStatt
  /-- Eine andere Verwertungsart. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was verwertet wird, soweit §§ 330 Abs 4 und 331 Abs 2 danach unterscheiden. Gemeinsamer Typ für §§ 326 bis 345. -/
inductive Gegenstand331 where
  /-- Ein Unternehmen. -/
  | unternehmen
  /-- Eine Liegenschaft. -/
  | liegenschaft
  /-- Ein Gesellschaftsanteil. -/
  | gesellschaftsanteil
  /-- Ein Gesellschaftsverhältnis. -/
  | gesellschaftsverhaeltnis
  /-- Ein anderes Vermögensrecht oder eine daraus erlangte Sache. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Was zur Ausübung und Verwertung des gepfändeten Rechts geschieht (§ 329 Abs 1 und 2, § 330 Abs 3). Gemeinsamer Typ für §§ 326 bis 345. -/
inductive Massnahme329 where
  /-- Geltendmachung und Einklagung des gepfändeten Rechts (§ 308). -/
  | geltendmachung
  /-- Geltendmachung einer Teilung. -/
  | teilung
  /-- Einleitung des Auseinandersetzungsverfahrens. -/
  | auseinandersetzung
  /-- Kündigung. -/
  | kuendigung
  /-- Abgabe der sonst zur Ausübung und Nutzbarmachung erforderlichen Erklärungen. -/
  | erklaerung
  /-- Verwertung des Rechts oder der sich ergebenden Vermögenswerte (§ 329 Abs 2, § 330 Abs 3 Satz 2). -/
  | verwertung
  deriving DecidableEq, Repr

/-- Wer ein Recht geltend macht, verwertet oder ein Verbot zustellt (§ 328 Abs 2 und 5, § 329, § 330 Abs 3). Gemeinsamer Typ für §§ 326 bis 345. -/
inductive Verwerter330 where
  /-- Der Verwalter (§ 327 Abs 1 Satz 2, § 329). -/
  | verwalter
  /-- Der betreibende Gläubiger (§ 330 Abs 3 Satz 1). -/
  | glaeubiger
  /-- Das Exekutionsgericht (§ 330 Abs 3 Satz 2). -/
  | gericht
  deriving DecidableEq, Repr

/-- **§ 331 Abs 2 Z 1 bis 5:** Bedarf die Verwertung der Genehmigung des Gerichts? Verpachtung eines Unternehmens (Z 1); Verkauf, Vermietung und Verpachtung einer Liegenschaft (Z 2); jede Zwangsverwaltung (Z 3); Verkauf eines Gesellschaftsanteils (Z 4); Kündigung eines Gesellschaftsverhältnisses (Z 5). Einteilung nach Art und Gegenstand (Tatsachen).
    * @key p331/abs2/satz1
    * @key p331/abs2/z1
    * @key p331/abs2/z2
    * @key p331/abs2/z3
    * @key p331/abs2/z4
    * @key p331/abs2/z5 -/
def genehmigungspflichtig331 : Verwertungsart331 → Gegenstand331 → Bool
  | .verpachtung, .unternehmen => true
  | .verkauf, .liegenschaft => true
  | .vermietung, .liegenschaft => true
  | .verpachtung, .liegenschaft => true
  | .zwangsverwaltung, _ => true
  | .verkauf, .gesellschaftsanteil => true
  | .kuendigung, .gesellschaftsverhaeltnis => true
  | _, _ => false

/-- **§ 330 Abs 4 Z 1 bis 4 und Schlussteil:** Ist für diese Verwertung ‚jedenfalls ein Verwalter zu bestellen‘? Verpachtung eines Unternehmens (Z 1); Verkauf, Verpachtung oder Vermietung einer Liegenschaft (Z 2); Verkauf eines Gesellschaftsanteils (Z 3); Kündigung eines Gesellschaftsverhältnisses (Z 4). Die Zwangsverwaltung steht anders als in § 331 Abs 2 Z 3 nicht in der Liste.
    * @key p330/abs4/satz1
    * @key p330/abs4/z1
    * @key p330/abs4/z2
    * @key p330/abs4/z3
    * @key p330/abs4/z4
    * @key p330/abs4/s1 -/
def bestellpflicht330 : Verwertungsart331 → Gegenstand331 → Bool
  | .verpachtung, .unternehmen => true
  | .verkauf, .liegenschaft => true
  | .verpachtung, .liegenschaft => true
  | .vermietung, .liegenschaft => true
  | .verkauf, .gesellschaftsanteil => true
  | .kuendigung, .gesellschaftsverhaeltnis => true
  | _, _ => false

/-! ## Begriff und Unpfändbarkeit (§ 326) -/

/-- Welches Recht nach § 326 Abs 1 zu beurteilen ist. -/
inductive Recht326 where
  /-- Ein Recht allgemein: ob es vermögenswert ist und ob es von §§ 88 bis 325 erfasst ist (Wertungen). -/
  | allgemein (vermoegenswert erfasst : Wertung)
  /-- Ein Miteigentumsanteil an einer Liegenschaft; ob er durch Teilung verwertet werden soll (Tatsache). Sonst ist er als Liegenschaftsanteil Exekutionsobjekt der §§ 88 ff (`Zwangsverwaltung97.Gegenstand97`). -/
  | miteigentumsanteil (durchTeilung : Bool)
  /-- Ein Recht aus virtuellen Währungen. -/
  | virtuelleWaehrung
  deriving DecidableEq, Repr

/-- **§ 326 Abs 1:** Ist das Recht ein Vermögensrecht im Sinn der Dritten Abteilung? Satz 1 (Begriff, beide Richtungen): vermögenswert und nicht von §§ 88 bis 325 erfasst. Satz 2: ‚auch‘ Miteigentumsanteile, die durch Teilung verwertet werden sollen, und Rechte aus virtuellen Währungen (`ja`). Ein Miteigentumsanteil, der nicht durch Teilung verwertet werden soll, ist als Liegenschaftsanteil von §§ 88 ff erfasst: `nein` nach Satz 1.
    * @key p326/abs1/satz1
    * @key p326/abs1/satz2 -/
def vermoegensrecht326 : Recht326 → Wertung
  | .allgemein v e => Wertung.und v (Wertung.nicht e)
  | .miteigentumsanteil t => Wertung.ofBool t
  | .virtuelleWaehrung => .ja

/-- Wie ‚solange ein Aufteilungsverfahren nicht eingeleitet wurde oder nicht … Einzelrechte begründet wurden‘ (§ 326 Abs 2 Z 1) zu lesen ist (Wortlautfrage). -/
inductive Lesart326 where
  /-- Unpfändbar, solange keines von beiden geschehen ist (das eine oder das andere beendet die Unpfändbarkeit). -/
  | keinesVonBeiden
  /-- Unpfändbar, solange nicht beides geschehen ist (wörtlich ‚nicht … oder nicht …‘). -/
  | nichtBeides
  deriving DecidableEq, Repr

/-- **§ 326 Abs 2 Satz 1 und Z 1 (eine Lesart):** Ist das Recht, die Aufteilung des ehelichen oder partnerschaftlichen Gebrauchsvermögens und der Ersparnisse zu verlangen, unpfändbar? Ob ein Aufteilungsverfahren eingeleitet ist und ob Einzelrechte durch Vertrag, Vergleich oder rechtskräftige Entscheidung begründet sind (Tatsachen). Unpfändbar: `ausgeschlossen` (die Pfändung); sonst sagt Z 1 nichts.
    * @key p326/abs2/satz1
    * @key p326/abs2/z1 -/
def aufteilungNach326 (l : Lesart326) (eingeleitet einzelrechte : Bool) : Ausgang :=
  let unpfaendbar := match l with
    | .keinesVonBeiden => !eingeleitet && !einzelrechte
    | .nichtBeides => !eingeleitet || !einzelrechte
  if unpfaendbar then .ausgeschlossen else .nichtGeregelt

/-- **§ 326 Abs 2 Z 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p326/abs2/z1 -/
def aufteilung326 (eingeleitet einzelrechte : Bool) : Ausgang :=
  beide5b (aufteilungNach326 .keinesVonBeiden eingeleitet einzelrechte) (aufteilungNach326 .nichtBeides eingeleitet einzelrechte)

/-- **§ 326 Abs 2 Z 2 (je Sicht):** Ist das höchstpersönliche oder sonst unübertragbare Recht unpfändbar? Nach dem **Wortlaut**: unübertragbar (Wertung, höchstpersönliche Rechte eingeschlossen): `ausgeschlossen`. Nach der **Rechtsprechung** ist die Pfändung zulässig, wenn das Recht wenigstens seiner Ausübung nach übertragen werden kann (OGH RS0004046, Wertung): dann ‚nicht geregelt‘ (die Pfändung schließt Z 2 nicht aus).
    * @key p326/abs2/z2 -/
def uebertragbarkeitNach326 (s : Sicht5b) (unuebertragbar ausuebungUebertragbar : Wertung) : Ausgang :=
  match s with
  | .wortlaut => ausschlussWenn unuebertragbar
  | .rechtsprechung => ausschlussWenn (Wertung.und unuebertragbar (Wertung.nicht ausuebungUebertragbar))

/-- **§ 326 Abs 2 Z 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p326/abs2/z2 -/
def uebertragbarkeit326 (unuebertragbar ausuebungUebertragbar : Wertung) : Ausgang :=
  beide5b (uebertragbarkeitNach326 .wortlaut unuebertragbar ausuebungUebertragbar)
    (uebertragbarkeitNach326 .rechtsprechung unuebertragbar ausuebungUebertragbar)

/-- **§ 326 Abs 2 Z 3:** Sind die Sachleistungen unpfändbar? Nach den Sozialversicherungsgesetzen gewährt (Tatsache): `ausgeschlossen`; sonst sagt Z 3 nichts.
    * @key p326/abs2/z3 -/
def sachleistung326 (nachSV : Bool) : Ausgang :=
  if nachSV then .ausgeschlossen else .nichtGeregelt

/-- Was über die Prägung des Unternehmens durch die Person des Unternehmers feststeht (§ 326 Abs 2 Z 4). Eine einzige Eingabe: Der Gegenbeweis gegen die Vermutung des Satzes 2 ist nichts anderes als die Feststellung, dass das Unternehmen nicht geprägt ist; Prägung und Widerlegung können sich darum nicht widersprechen. -/
inductive Praegung326 where
  /-- Die Prägung steht fest. -/
  | festgestellt
  /-- Es steht fest, dass das Unternehmen nicht geprägt ist (eine Vermutung ist damit widerlegt). -/
  | widerlegt
  /-- Weder das eine noch das andere ist bewiesen. -/
  | unbewiesen
  /-- Die Wertung ist noch nicht getroffen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 326 Abs 2 Z 4 Satz 1 und 2 (Prägung):** Ist das Unternehmen derart durch die Person des Unternehmers geprägt, dass Verwaltung oder Verpachtung ohne seine Arbeitskraft nicht möglich ist? Eine Feststellung (`Praegung326`) entscheidet in beide Richtungen, gleich ob vermutet wird. Ist nichts bewiesen, wird die Prägung nach Satz 2 bei einem Kleinunternehmen (Wertung) vermutet, das vom Unternehmer allein oder mit höchstens vier Arbeitnehmern betrieben wird (Zahl, Tatsache): ja; greift die Vermutung nicht oder ist das offen, bleibt es offen (wer dann den Nachteil trägt, sagt Z 4 nicht). Eine noch nicht getroffene Wertung bleibt offen.
    * @key p326/abs2/z4/satz1
    * @key p326/abs2/z4/satz2 -/
def gepraegt326 (p : Praegung326) (kleinunternehmen : Wertung) (arbeitnehmer : Nat) : Wertung :=
  match p with
  | .festgestellt => .ja
  | .widerlegt => .nein
  | .unbewiesen =>
    if Wertung.und kleinunternehmen (Wertung.ofBool (decide (arbeitnehmer ≤ 4))) = .ja then .ja else .offen
  | .offen => .offen

/-- **§ 326 Abs 2 Satz 1 und Z 4:** Ist das Unternehmen unpfändbar? Geprägt (`gepraegt326`): ausgeschlossen (die Pfändung); nicht geprägt: Z 4 sagt nichts.
    * @key p326/abs2/z4/satz1 -/
def unternehmen326 (p : Praegung326) (kleinunternehmen : Wertung) (arbeitnehmer : Nat) : Ausgang :=
  ausschlussWenn (gepraegt326 p kleinunternehmen arbeitnehmer)

/-- **§ 326 Abs 3:** Darf der wiederkehrende Anspruch auf Herausgabe und Leistung beweglicher Sachen gegen den Drittschuldner (Nummer) auf diesem Weg in Exekution gezogen werden? Der Tatbestand: ein wiederkehrender Anspruch (Tatsache) auf eine Sachleistung gegen den Drittschuldner (unter den Bezügen), daneben eine Geldforderung in fortlaufenden Bezügen (Tatsache), die beschränkt pfändbar ist; ob Geldforderung und Sachleistung zusammenzurechnen sind, rechnet § 292 Abs 1 (`Zusammenrechnung292.zusammenrechnungAbs1_292`, mit dessen Sichten). ‚darf nur durch Zusammenrechnung‘: notwendige Bedingung; ohne Zusammenrechnung `ausgeschlossen`, mit ihr ‚nicht geregelt‘. Ist die Zusammenrechnung nach § 292 Abs 1 offen, ohne Zusammenrechnung `offen`. Fehlt der Tatbestand, sagt Abs 3 nichts.
    * @key p326/abs3 -/
def zusammenrechnung326 (d : Nat) (bs : List Bezug292) (wiederkehrend fortlaufend durchZusammenrechnung : Bool) : Ausgang :=
  if !(wiederkehrend && fortlaufend && bs.any (fun b => decide (b.drittschuldner = d) && decide (b.art = .sach))) then
    .nichtGeregelt
  else match zusammenrechnungAbs1_292 d bs with
    | .besteht => notwendigeBedingung (Wertung.ofBool durchZusammenrechnung)
    | .offen => if durchZusammenrechnung then .nichtGeregelt else .offen
    | _ => .nichtGeregelt

/-! ## Grundsatz: Umfang, Verwalter, Gebot und Verbot (§ 327, § 330 Abs 1 und 4) -/

/-- **§ 327 Abs 1 Satz 1:** Erfasst die Exekution alle Vermögensrechte des Verpflichteten? Ja (`besteht`), wenn das Gericht nicht auf Antrag des Gläubigers anderes bestimmt hat (Tatsachen: anderes bestimmt, Antrag). Hat es auf Antrag anderes bestimmt, sagt Satz 1 nichts über den Umfang (er folgt der Bestimmung).
    * @key p327/abs1/satz1 -/
def umfang327 (anderesBestimmt antrag : Bool) : Ausgang :=
  if anderesBestimmt && antrag then .nichtGeregelt else .besteht

/-- **§ 327 Abs 1 Satz 1:** Darf das Gericht den Umfang anders bestimmen? ‚auf Antrag des betreibenden Gläubigers‘: notwendige Bedingung (ohne Antrag `ausgeschlossen`, mit Antrag ‚nicht geregelt‘).
    * @key p327/abs1/satz1 -/
def anderes327 (antrag : Bool) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool antrag)

/-- **§ 327 Abs 1 Satz 2, § 330 Abs 1 und Abs 4:** Ist ein Verwalter zu bestellen (`besteht`) oder ist von der Bestellung abzusehen (`ausgeschlossen`)? Grundsatz: bestellen (§ 327 Abs 1 Satz 2). Das Gericht hat davon abzusehen, wenn im Exekutionsantrag das Vermögensrecht bestimmt bezeichnet (Tatsache) und zugleich die Verwertung begehrt ist (die begehrte Art und der Gegenstand; keine begehrt: `none`) und der Gläubiger es beantragt (§ 330 Abs 1; ‚auf Antrag‘). Geschieht die Verwertung auf eine Art nach § 330 Abs 4 (`bestellpflicht330`), ist ‚jedenfalls‘ ein Verwalter zu bestellen, auch gegen den Antrag (`bestellung327_abs4`).
    * @key p327/abs1/satz2
    * @key p330/abs1
    * @key p330/abs4/s1 -/
def bestellung327 (antrag bestimmt : Bool) (verwertung : Option (Verwertungsart331 × Gegenstand331)) : Ausgang :=
  match verwertung with
  | some (a, g) => if bestellpflicht330 a g then .besteht else if antrag && bestimmt then .ausgeschlossen else .besteht
  | none => .besteht

/-- Die Pflichten des Verwalters nach § 327 Abs 1 Satz 2. -/
inductive Pflicht327 where
  /-- Unverzüglich pfändbare Vermögensrechte ermitteln. -/
  | ermittlung
  /-- Dabei den Verpflichteten zuziehen; ob das möglich ist (Wertung). -/
  | zuziehung (moeglich : Wertung)
  deriving DecidableEq, Repr

/-- **§ 327 Abs 1 Satz 2:** Trifft den Verwalter die Pflicht? Ist ein Verwalter bestellt (Tatsache): Ermittlung `besteht`; Zuziehung des Verpflichteten ‚wenn möglich‘ (Wertung). Ohne Verwalter ‚nicht geregelt‘. Wie rasch ‚unverzüglich‘ ist, ist nicht in Tagen bestimmt (nicht modelliert).
    * @key p327/abs1/satz2 -/
def pflicht327 (bestellt : Bool) : Pflicht327 → Ausgang
  | .ermittlung => if bestellt then .besteht else .nichtGeregelt
  | .zuziehung m => if bestellt then folgeWenn m else .nichtGeregelt

/-- Was das Gericht nach § 327 Abs 2 bei Bewilligung erlässt. -/
inductive Anordnung327 where
  /-- Das Gebot an den Verpflichteten, sich jeder Verfügung über die vom Verwalter bestimmten Rechte zu enthalten (Satz 1). -/
  | gebot
  /-- Das Verbot an einen Dritten, an den Verpflichteten zu leisten (Satz 2): ob der Dritte kraft eines Vermögensrechts zu Leistungen an den Verpflichteten verpflichtet ist und ob er Bestandgeber des Verpflichteten bei Pfändung eines Unternehmens samt Bestandrechten ist (Tatsachen). -/
  | leistungsverbot (verpflichtet bestandgeberBeiUnternehmen : Bool)
  deriving DecidableEq, Repr

/-- **§ 327 Abs 2 Satz 1 und 2 (je Sicht):** Hat das Gericht bei Bewilligung (Tatsache) die Anordnung zu erlassen? Das Gebot an den Verpflichteten: `besteht`. Das Leistungsverbot an einen Dritten, der kraft eines Vermögensrechts zu Leistungen verpflichtet ist: nach dem **Wortlaut** `besteht`; nach der **Rechtsprechung** (OGH RS0123425, zu § 331 Abs 1 Satz 2 der früheren Fassung) ist dem Bestandgeber bei Pfändung eines Unternehmens kein Leistungsverbot zu erteilen (`ausgeschlossen`). Ohne Bewilligung oder bei einem nicht verpflichteten Dritten ‚nicht geregelt‘.
    * @key p327/abs2/satz1
    * @key p327/abs2/satz2 -/
def anordnungNach327 (s : Sicht5b) (bewilligt : Bool) : Anordnung327 → Ausgang
  | .gebot => if bewilligt then .besteht else .nichtGeregelt
  | .leistungsverbot v b =>
    if !(bewilligt && v) then .nichtGeregelt
    else match s with
      | .wortlaut => .besteht
      | .rechtsprechung => if b then .ausgeschlossen else .besteht

/-- **§ 327 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p327/abs2/satz1
    * @key p327/abs2/satz2 -/
def anordnung327 (bewilligt : Bool) (a : Anordnung327) : Ausgang :=
  beide5b (anordnungNach327 .wortlaut bewilligt a) (anordnungNach327 .rechtsprechung bewilligt a)

/-! ## Pfändung (§ 328) -/

/-- Wie das Recht gepfändet wird (§ 328 Abs 1), mit den Tagen, die dafür zählen. -/
inductive Recht328 where
  /-- Ohne leistungspflichtigen Dritten: Tag der Zustellung des Gebots an den Verpflichteten (noch nicht: `none`; Satz 1). -/
  | ohneDritten (zustellung : Option KalenderTag)
  /-- Mit einer bestimmten Person, die kraft des Rechts zu Leistungen verpflichtet ist: die Zugänge des Verbots (Satz 2). -/
  | mitDrittem (zugaenge : List Zugang294)
  /-- Ein verbüchertes Recht: Tag der Eintragung des Pfandrechts im öffentlichen Buch oder Register (noch nicht: `none`; Satz 3). -/
  | verbuechert (eintragung : Option KalenderTag)


/-- **§ 328 Abs 1 Satz 1 bis 3:** Ist das Recht am Tag gepfändet? Satz 1: ab der Zustellung des Gebots an den Verpflichteten (`Pfaendung294.stand294`). Satz 2: ‚dann als bewirkt anzusehen, wenn dieser dritten Person das gerichtliche Verbot … zugestellt wurde‘: gerechnet wie die Pfändung einer Geldforderung nach § 294 Abs 3 Satz 1 (`Pfaendung294.gepfaendet294` mit einem Drittschuldner, dem selbst zugeht; dessen Lesarten zur Weiterleitung eingeschlossen, § 297 ist für Vermögensrechte nicht angeordnet). Satz 3: ab der Eintragung des Pfandrechts.
    * @key p328/abs1/satz1
    * @key p328/abs1/satz2
    * @key p328/abs1/satz3 -/
def gepfaendet328 : Recht328 → KalenderTag → Wertung
  | .ohneDritten z, t => stand294 z t
  | .mitDrittem zs, t => gepfaendet294 .privat zs t
  | .verbuechert e, t => stand294 e t

/-- **§ 328 Abs 2:** Obliegt der Person die Mitteilung der Verbote (samt Verständigung von Gericht und Gläubiger) bzw. die Zustellung? Bestimmt der Verwalter die zu pfändenden Rechte (Tatsache): dem Verwalter (`besteht`); ‚sonst‘ dem Gericht. Dem Gläubiger obliegt nach Abs 2 nichts. Wie § 294 Abs 2 Satz 1 und 3 (`zustellung328_wie294`).
    * @key p328/abs2 -/
def zustellung328 (verwalterBestimmt : Bool) : Verwerter330 → Ausgang
  | .verwalter => if verwalterBestimmt then .besteht else .nichtGeregelt
  | .gericht => if verwalterBestimmt then .nichtGeregelt else .besteht
  | .glaeubiger => .nichtGeregelt

/-- **§ 328 Abs 3:** Hat der Verwalter das Recht pfandweise zu beschreiben? Ist ein Verwalter bestellt (Tatsache), wenn es zur Bestimmung des Rechts erforderlich ist (Wertung); sonst ‚nicht geregelt‘.
    * @key p328/abs3 -/
def beschreibung328 (bestellt : Bool) (erforderlich : Wertung) : Ausgang :=
  if bestellt then folgeWenn erforderlich else .nichtGeregelt

/-- **§ 328 Abs 4 Satz 2 (‚hat den Rang des gepfändeten Rechts‘):** Geht ein Pfandrecht mit diesem Rang (Zeitpunkt) dem anderen Recht vor? Früher: besteht; später: ausgeschlossen (das andere geht vor); im selben Zeitpunkt sagt der Satz nichts über die Reihenfolge: offen. Dieselbe Rechnung benützt § 336 Abs 1 Satz 2 (`Eigentumsvorbehalt336.vorrang336`), der den Rang mit den gleichen Worten bestimmt.
    * @key p328/abs4/satz2 -/
def rangfolge328 (rang anderer : Nat) : Ausgang :=
  if rang < anderer then .besteht else if anderer < rang then .ausgeschlossen else .offen

/-- **§ 328 Abs 4 Satz 1 und 2:** Geht das Pfandrecht an einer Forderung, einem Anspruch oder einer Sache, die durch die Maßnahme entstanden ist, einem anderen Recht (Rang als Zeitpunkt) vor? Das Pfandrecht erfasst, was durch Ausübung der Befugnisse nach § 329 Abs 1 entsteht (Maßnahme außer der Verwertung, Tatsache der Entstehung), und hat den Rang des gepfändeten Rechts: `rangfolge328`. Ohne Erfassung sagt Abs 4 nichts.
    * @key p328/abs4/satz1
    * @key p328/abs4/satz2 -/
def vorrang328 (m : Massnahme329) (entstanden : Bool) (rangRecht anderer : Nat) : Ausgang :=
  if entstanden && m != .verwertung then rangfolge328 rangRecht anderer else .nichtGeregelt

/-- Wer die Drittschuldnererklärung nach § 328 Abs 5 Satz 1 auftragen darf (‚das Gericht oder der Verwalter‘, Wortlautfrage). -/
inductive Lesart328 where
  /-- Wer das Zahlungsverbot zustellt (‚gleichzeitig mit dem Zahlungsverbot‘, Abs 2): der Verwalter für die von ihm bestimmten Rechte, sonst das Gericht. -/
  | mitZahlungsverbot
  /-- Wahlweise das Gericht oder ein bestellter Verwalter. -/
  | wahlweise
  deriving DecidableEq, Repr

/-- **§ 328 Abs 5 Satz 1 (Befugnis, eine Lesart):** Darf die Person dem Drittschuldner gleichzeitig mit dem Zahlungsverbot eine Drittschuldnererklärung auftragen? Nach `Lesart328.mitZahlungsverbot` wer nach Abs 2 zustellt (`zustellung328`; der Verwalter bestimmt die Rechte, wenn er bestellt ist und sie ermittelt hat); nach `Lesart328.wahlweise` das Gericht und ein bestellter Verwalter. Der Gläubiger nie (‚nicht geregelt‘).
    * @key p328/abs5/satz1 -/
def auftragNach328 (l : Lesart328) (bestellt ermittelt : Bool) (v : Verwerter330) : Ausgang :=
  match l with
  | .mitZahlungsverbot => zustellung328 (bestellt && ermittelt) v
  | .wahlweise => match v with
    | .gericht => .besteht
    | .verwalter => if bestellt then .besteht else .nichtGeregelt
    | .glaeubiger => .nichtGeregelt

/-- **§ 328 Abs 5 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. Nie dürfen beide zugleich (`auftrag328_nie_beide`).
    * @key p328/abs5/satz1 -/
def auftrag328 (bestellt ermittelt : Bool) (v : Verwerter330) : Ausgang :=
  beide5b (auftragNach328 .mitZahlungsverbot bestellt ermittelt v) (auftragNach328 .wahlweise bestellt ermittelt v)

/-- Teile des § 301, auf den § 328 Abs 5 Satz 1 verweist (‚§ 301 gilt dabei sinngemäß‘). -/
inductive Teil328 where
  /-- Abs 1 Satz 1: die Pflicht des Gerichts, den Auftrag zu erteilen. -/
  | auftragspflicht
  /-- Abs 1 Satz 1: die Frist von vier Wochen (`Drittschuldnererklaerung300a.erklaerungsfristEnde301`). -/
  | frist
  /-- Abs 1 Z 1 bis 6: der Inhalt der Erklärung. -/
  | inhalt
  /-- Abs 2: an wen die Erklärung geht. -/
  | uebersendung
  /-- Abs 3: Kosten, Haftung und Bekanntgabe der Folgen. -/
  | folgen
  /-- Abs 4: die Verständigung bei wiederkehrenden Leistungen. -/
  | verstaendigung
  /-- Abs 5: der Auftrag durch den Verwalter, der davon absehen kann. -/
  | verwalter
  deriving DecidableEq, Repr

/-- **§ 328 Abs 5 Satz 1 und 2 (Umfang des Verweises):** Gilt der Teil des § 301 sinngemäß? Frist, Inhalt, Folgen, Verständigung und Verwalter: `besteht`. Die Übersendung regelt Abs 5 Satz 2 selbst mit gleichem Wortlaut wie § 301 Abs 2 (‚nicht geregelt‘ durch den Verweis; gerechnet mit `Drittschuldnererklaerung300a.uebersendung301`). Ob die Pflicht des Gerichts nach § 301 Abs 1 Satz 1 neben dem ‚kann‘ des § 328 Abs 5 Satz 1 gilt, ist eine Wortlautfrage: `offen`. Umfangssatz zur Verweisfunktion.
    * @key p328/abs5/satz1
    * @key p328/abs5/satz2 -/
def verweis328 : Teil328 → Ausgang
  | .auftragspflicht => .offen
  | .uebersendung => .nichtGeregelt
  | _ => .besteht

/-- **§ 328 Abs 5 Satz 1 mit § 301 Abs 1 und 3 (Haftung):** Haftet der Drittschuldner, dem nach Abs 5 eine Drittschuldnererklärung aufgetragen wurde (Tatsache), dem Gläubiger für den Schaden? Soweit die Folgen des § 301 Abs 3 sinngemäß gelten (`verweis328`): wie `Drittschuldnererklaerung300a.haftung301`, mit der Erklärungsfrist von vier Wochen (offener Rahmen am freien Tag) und `none` für unmögliche Tage. Ohne Auftrag ‚nicht geregelt‘.
    * @key p328/abs5/satz1 -/
def haftung328 (k : Fristkalender) (aufgetragen : Bool) (x : Erklaerung301) (stichtag : KalenderTag) (dadurch : Wertung) :
    Option Ausgang :=
  if aufgetragen && verweis328 .folgen == .besteht then Drittschuldnererklaerung300a.haftung301 k x stichtag dadurch
  else some .nichtGeregelt

/-- **§ 328 Abs 5 Satz 1 mit § 301 Abs 1 und 3 (Kosten):** Sind dem obsiegenden Drittschuldner, dem nach Abs 5 eine Erklärung aufgetragen wurde, die Kosten aufzuerlegen? Soweit die Folgen sinngemäß gelten: wie `Drittschuldnererklaerung300a.kosten301`; ohne Auftrag ‚nicht geregelt‘.
    * @key p328/abs5/satz1 -/
def kosten328 (k : Fristkalender) (aufgetragen : Bool) (x : Erklaerung301) (stichtag : KalenderTag) (obsiegt : Bool)
    (klagebetrag gerechtfertigt : Nat) (abs2 : Wertung) : Option Ausgang :=
  if aufgetragen && verweis328 .folgen == .besteht then
    Drittschuldnererklaerung300a.kosten301 k x stichtag obsiegt klagebetrag gerechtfertigt abs2
  else some .nichtGeregelt

/-! ## Befugnisse des Verwalters (§ 329) -/

/-- **§ 329 Abs 1:** Ist der Verwalter zur Maßnahme für den Verpflichteten befugt? Ist ein Verwalter bestellt (Tatsache): Geltendmachung und Einklagung (im Umfang des § 308, `Verwalter308.befugnis308`), Teilung, Auseinandersetzungsverfahren, Kündigung und sonstige erforderliche Erklärungen `besteht`. Die Verwertung ist keine Befugnis nach Abs 1 (Pflicht nach Abs 2, `pflicht329`). Ohne Verwalter ‚nicht geregelt‘.
    * @key p329/abs1 -/
def befugnis329 (bestellt : Bool) (m : Massnahme329) : Ausgang :=
  if bestellt && m != .verwertung then .besteht else .nichtGeregelt

/-- **§ 329 Abs 2:** Hat der Verwalter die Ansprüche durchzusetzen und die Vermögenswerte zu verwerten? Ist ein Verwalter bestellt und sind Ansprüche oder Werte aus der Ausübung seiner Befugnisse nach Abs 1 hervorgegangen (Tatsachen): `besteht` (Pflicht); sonst ‚nicht geregelt‘.
    * @key p329/abs2 -/
def pflicht329 (bestellt hervorgegangen : Bool) : Ausgang :=
  if bestellt && hervorgegangen then .besteht else .nichtGeregelt

/-- **§ 329 Abs 3:** Ist die Rechtshandlung des Verpflichteten (etwa eine Kündigung) dem Gläubiger gegenüber unwirksam und ohne Einfluss auf die Befugnisse des Verwalters? Betrifft sie das Recht (Tatsache) und ist es gepfändet (Wertung am Tag der Handlung, etwa `gepfaendet328`): `besteht`; sonst ‚nicht geregelt‘.
    * @key p329/abs3 -/
def unwirksam329 (betrifftRecht : Bool) (gepfaendet : Wertung) : Ausgang :=
  if betrifftRecht then folgeWenn gepfaendet else .nichtGeregelt

/-! ## Exekution ohne Verwalter (§ 330 Abs 2 und 3) -/

/-- Wie ‚wenn der … Erlös nicht (Z 1) …, oder (Z 2) …‘ in § 330 Abs 2 zu lesen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart330 where
  /-- Es genügt, dass eines von beiden fehlt: der Erlös bringt nicht die umfassendste und schnellste Befriedigung, oder er ist nicht höher. -/
  | einesFehlt
  /-- Beides muss fehlen: der Erlös erfüllt weder Z 1 noch Z 2. -/
  | keinesVonBeiden
  deriving DecidableEq, Repr

/-- **§ 330 Abs 2 (eine Lesart):** Ist die Exekution unter Aufhebung aller vollzogenen Exekutionsakte einzustellen? ‚auf Antrag des Verpflichteten‘ (notwendige Bedingung: ohne Antrag ausgeschlossen). Mit Antrag, wenn der voraussichtlich erzielbare Erlös der beabsichtigten Verwertung nicht die umfassendste und schnellste Befriedigung bringt, mit Bedacht auf die Interessen des Verpflichteten (Z 1, Wertung, ob er sie bringt), oder nicht unter Berücksichtigung der Kosten höher ist als der mit einem Verwalter erzielbare (Z 2, Wertung, ob er höher ist): nach `Lesart330.einesFehlt` genügt eines, nach `Lesart330.keinesVonBeiden` muss beides fehlen. Dann besteht, sonst sagt Abs 2 nichts.
    * @key p330/abs2/satz1
    * @key p330/abs2/z1
    * @key p330/abs2/z2 -/
def einstellungNach330 (l : Lesart330) (antrag : Bool) (befriedigung hoeher : Wertung) : Ausgang :=
  if antrag then folgeWenn (match l with
    | .einesFehlt => Wertung.oder (Wertung.nicht befriedigung) (Wertung.nicht hoeher)
    | .keinesVonBeiden => Wertung.und (Wertung.nicht befriedigung) (Wertung.nicht hoeher))
  else .ausgeschlossen

/-- **§ 330 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p330/abs2/satz1
    * @key p330/abs2/z1
    * @key p330/abs2/z2 -/
def einstellung330 (antrag : Bool) (befriedigung hoeher : Wertung) : Ausgang :=
  beide5b (einstellungNach330 .einesFehlt antrag befriedigung hoeher) (einstellungNach330 .keinesVonBeiden antrag befriedigung hoeher)

/-- **§ 330 Abs 3 Satz 1 (je Sicht):** Hat das Exekutionsgericht den Gläubiger zur Maßnahme zu ermächtigen? Nur wenn kein Verwalter bestellt ist (Tatsache; sonst ‚nicht geregelt‘) und für die Maßnahmen des Satzes 1 (die Verwertung obliegt nach Satz 2 dem Gericht: ‚nicht geregelt‘). Nach dem **Wortlaut** `besteht`. Nach der **Rechtsprechung** ist das Gericht an die Anträge des Gläubigers gebunden (OGH RS0134397): ohne Antrag auf die Maßnahme (Tatsache) `ausgeschlossen`.
    * @key p330/abs3/satz1 -/
def ermaechtigungNach330 (s : Sicht5b) (bestellt antrag : Bool) (m : Massnahme329) : Ausgang :=
  if bestellt || m == .verwertung then .nichtGeregelt
  else match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if antrag then .besteht else .ausgeschlossen

/-- **§ 330 Abs 3 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p330/abs3/satz1 -/
def ermaechtigung330 (bestellt antrag : Bool) (m : Massnahme329) : Ausgang :=
  beide5b (ermaechtigungNach330 .wortlaut bestellt antrag m) (ermaechtigungNach330 .rechtsprechung bestellt antrag m)

/-- **§ 330 Abs 3 Satz 2:** Obliegt die Verwertung dem Gericht? ‚In den übrigen Fällen‘, also ohne Verwalter (Tatsache) und für die Verwertung (nicht die Maßnahmen des Satzes 1, zu denen der Gläubiger ermächtigt wird): `besteht`; sonst ‚nicht geregelt‘ (mit Verwalter verwertet er, § 329 Abs 2).
    * @key p330/abs3/satz2 -/
def gericht330 (bestellt : Bool) (m : Massnahme329) : Ausgang :=
  if !bestellt && m == .verwertung then .besteht else .nichtGeregelt

/-- Was der Verweis ‚(§ 308)‘ in § 329 Abs 1 umfasst, wenn ein Verwalter bestellt ist (Wortlautfrage). -/
inductive LesartVerweis329 where
  /-- Nur den Umfang der Befugnis zur Geltendmachung und Einklagung (§ 308 Abs 1). -/
  | umfang
  /-- Den ganzen § 308, auch Abs 4: auf Antrag kann das Gericht trotz Verwalter dem Gläubiger überweisen (`Verwalter308.ueberweisung308`). -/
  | ganz
  deriving DecidableEq, Repr

/-- **§ 329 Abs 1 mit § 308 Abs 4 (eine Lesart):** Darf, wenn ein Verwalter bestellt ist, auch der Gläubiger die Maßnahme setzen? Nach `LesartVerweis329.umfang` sagt § 329 dazu nichts. Nach `LesartVerweis329.ganz` für die Geltendmachung wie § 308 Abs 4 (`Verwalter308.ueberweisung308` mit Verwalter: mit Antrag `besteht`, ohne `ausgeschlossen`); für andere Maßnahmen nichts.
    * @key p329/abs1 -/
def glaeubigerNach329 (l : LesartVerweis329) (antrag : Bool) (m : Massnahme329) : Ausgang :=
  match l with
  | .umfang => .nichtGeregelt
  | .ganz => if m == .geltendmachung then Verwalter308.ueberweisung308 true antrag else .nichtGeregelt

/-- **§ 329, § 330 Abs 3 (wer zuständig ist):** Ist die Person zur Maßnahme zuständig? Mit Verwalter (Tatsache): der Verwalter (§ 329 Abs 1 und 2, `besteht`), der Gläubiger nach `glaeubigerNach329` (beide Lesarten, gleich dann dieser Ausgang, sonst `offen`), das Gericht nicht (‚nicht geregelt‘). Ohne Verwalter: der Gläubiger nach `ermaechtigung330` (Antrag als Tatsache), das Gericht für die Verwertung (`gericht330`). Nie sind zwei zugleich zuständig (`zustaendig330_nie_zwei`).
    * @key p329/abs1
    * @key p329/abs2
    * @key p330/abs3/satz1
    * @key p330/abs3/satz2 -/
def zustaendig330 (bestellt antrag : Bool) (m : Massnahme329) : Verwerter330 → Ausgang
  | .verwalter => if bestellt then .besteht else .nichtGeregelt
  | .glaeubiger =>
    if bestellt then beide5b (glaeubigerNach329 .umfang antrag m) (glaeubigerNach329 .ganz antrag m)
    else ermaechtigung330 bestellt antrag m
  | .gericht => gericht330 bestellt m

/-! ## Verwertung (§ 331) -/

/-- **§ 331 Abs 1 neben § 341 Abs 1:** Entscheidet § 341 Abs 1 über diese Art für diesen Gegenstand? Bei einem Unternehmen jede Art außer Zwangsverwaltung und Verpachtung (‚nur durch Zwangsverwaltung oder Verpachtung‘). Dort sagt § 331 Abs 1 allein nichts (`art331`: ‚nicht geregelt‘), die Antwort gibt `Unternehmen341.art341` (`Unternehmen341.art341_wie331`). -/
def vorbehalt341 (a : Verwertungsart331) (g : Gegenstand331) : Bool :=
  g == .unternehmen && !(a == .zwangsverwaltung || a == .verpachtung)

/-- **§ 331 Abs 1 (je Sicht):** Geschieht die Verwertung auf diese Art? ‚insbesondere durch Verkauf, Versteigerung, Zwangsverwaltung, Verpachtung oder Vermietung‘ (`besteht`); die Kündigung eines Gesellschaftsverhältnisses setzen § 330 Abs 4 Z 4 und § 331 Abs 2 Z 5 als Verwertung voraus (`besteht`, **Folgerung**). Andere Arten: ‚nicht geregelt‘ (die Liste ist offen). Die Überlassung an Zahlungs statt: nach dem **Wortlaut** ‚nicht geregelt‘; nach der **Rechtsprechung** grundsätzlich ausgeschlossen, auch bei der Exekution auf andere Vermögensrechte (OGH RS0004220, frühere Fassung).
    * @key p331/abs1 -/
def artNach331 (s : Sicht5b) : Verwertungsart331 → Ausgang
  | .anZahlungsStatt => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | .sonstige => .nichtGeregelt
  | _ => .besteht

/-- **§ 331 Abs 1 (beide Sichten, mit Gegenstand):** Geschieht die Verwertung dieses Gegenstands auf diese Art? Entscheidet § 341 Abs 1 (`vorbehalt341`, Unternehmen), ‚nicht geregelt‘; sonst beide Sichten gleich, dann dieser Ausgang, sonst `offen`.
    * @key p331/abs1 -/
def art331 (a : Verwertungsart331) (g : Gegenstand331) : Ausgang :=
  if vorbehalt341 a g then .nichtGeregelt
  else beide5b (artNach331 .wortlaut a) (artNach331 .rechtsprechung a)

/-- **§ 331 Abs 2:** Ist die Verwertung ohne die Genehmigung des Gerichts zulässig? ‚bedürfen der Genehmigung‘ (`genehmigungspflichtig331`): notwendige Bedingung; ohne Genehmigung (Tatsache) `ausgeschlossen`, mit ihr ‚nicht geregelt‘; Verwertungen außerhalb der Liste: ‚nicht geregelt‘.
    * @key p331/abs2/satz1 -/
def genehmigung331 (a : Verwertungsart331) (g : Gegenstand331) (genehmigt : Bool) : Ausgang :=
  if genehmigungspflichtig331 a g && !genehmigt then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 330 Abs 4 und § 331 Abs 2 (für alle Verwertungen):** Jede Verwertung, für die jedenfalls ein Verwalter zu bestellen ist, bedarf auch der Genehmigung des Gerichts. Umgekehrt nicht: die Zwangsverwaltung bedarf der Genehmigung, ein Verwalter ist für sie nach Abs 4 nicht jedenfalls zu bestellen. -/
theorem bestellpflicht330_genehmigung331 :
    (∀ a g, bestellpflicht330 a g = true → genehmigungspflichtig331 a g = true) ∧
    genehmigungspflichtig331 .zwangsverwaltung .sonstiges = true ∧ bestellpflicht330 .zwangsverwaltung .sonstiges = false := by
  refine ⟨?_, by decide, by decide⟩
  intro a g; cases a <;> cases g <;> decide

/-- **§ 330 Abs 4 Z 1 bis 4 und § 331 Abs 2 Z 1 bis 5 (Beispiele):** jede Ziffer mit einem Fall innerhalb und einem benachbarten außerhalb. -/
theorem genehmigung331_beispiele :
    genehmigungspflichtig331 .verpachtung .unternehmen = true ∧ genehmigungspflichtig331 .vermietung .unternehmen = false ∧
    genehmigungspflichtig331 .verkauf .liegenschaft = true ∧ genehmigungspflichtig331 .vermietung .liegenschaft = true ∧
    genehmigungspflichtig331 .verpachtung .liegenschaft = true ∧ genehmigungspflichtig331 .versteigerung .liegenschaft = false ∧
    genehmigungspflichtig331 .zwangsverwaltung .unternehmen = true ∧ genehmigungspflichtig331 .verkauf .gesellschaftsanteil = true ∧
    genehmigungspflichtig331 .verkauf .unternehmen = false ∧
    genehmigungspflichtig331 .kuendigung .gesellschaftsverhaeltnis = true ∧ genehmigungspflichtig331 .kuendigung .sonstiges = false ∧
    bestellpflicht330 .verpachtung .unternehmen = true ∧ bestellpflicht330 .verkauf .liegenschaft = true ∧
    bestellpflicht330 .verpachtung .liegenschaft = true ∧ bestellpflicht330 .vermietung .liegenschaft = true ∧
    bestellpflicht330 .verkauf .gesellschaftsanteil = true ∧ bestellpflicht330 .kuendigung .gesellschaftsverhaeltnis = true ∧
    bestellpflicht330 .vermietung .unternehmen = false ∧ bestellpflicht330 .versteigerung .gesellschaftsanteil = false ∧
    genehmigung331 .verkauf .liegenschaft false = .ausgeschlossen ∧ genehmigung331 .verkauf .liegenschaft true = .nichtGeregelt ∧
    genehmigung331 .verkauf .sonstiges false = .nichtGeregelt ∧
    genehmigung331 .zwangsverwaltung .sonstiges false = .ausgeschlossen := by decide

/-- **§ 327 Abs 1 Satz 2 und § 330 Abs 4 (für alle Eingaben):** Geschieht die Verwertung auf eine Art nach § 330 Abs 4, ist ein Verwalter zu bestellen, gleich ob der Gläubiger das Absehen beantragt und das Recht bestimmt bezeichnet hat. -/
theorem bestellung327_abs4 (antrag bestimmt : Bool) (a : Verwertungsart331) (g : Gegenstand331) (h : bestellpflicht330 a g = true) :
    bestellung327 antrag bestimmt (some (a, g)) = .besteht := by
  simp [bestellung327, h]

/-- **§ 330 Abs 1 (für alle Eingaben):** Ohne Antrag des Gläubigers ist nie von der Bestellung abzusehen. -/
theorem bestellung327_ohneAntrag (bestimmt : Bool) (v : Option (Verwertungsart331 × Gegenstand331)) :
    bestellung327 false bestimmt v = .besteht := by
  cases v with
  | none => rfl
  | some p => obtain ⟨a, g⟩ := p; simp [bestellung327]

/-- **§ 327 Abs 1 Satz 2, § 330 Abs 1 und 4 (Beispiele):** Antrag, bestimmt bezeichnet, Verkauf eines sonstigen Rechts begehrt: kein Verwalter. Nicht bestimmt bezeichnet oder ohne begehrte Verwertung: Verwalter (RS0134397: der Antrag muss zwingend einen Verwertungsantrag enthalten). Verkauf einer Liegenschaft: Verwalter trotz Antrag. -/
theorem bestellung327_beispiele :
    bestellung327 true true (some (.verkauf, .sonstiges)) = .ausgeschlossen ∧
    bestellung327 true false (some (.verkauf, .sonstiges)) = .besteht ∧
    bestellung327 true true none = .besteht ∧
    bestellung327 true true (some (.verkauf, .liegenschaft)) = .besteht ∧
    bestellung327 true true (some (.zwangsverwaltung, .liegenschaft)) = .ausgeschlossen := by decide

/-- **§ 327 (Beispiele):** Umfang alle Rechte, außer das Gericht bestimmt auf Antrag anderes; ohne Antrag darf es nicht anders bestimmen. Ermittlung und Zuziehung nur mit Verwalter. Gebot bei Bewilligung; Leistungsverbot an den verpflichteten Dritten; an den Bestandgeber bei Unternehmenspfändung weichen Wortlaut und Rechtsprechung ab. -/
theorem pflicht327_beispiele :
    umfang327 false false = .besteht ∧ umfang327 true true = .nichtGeregelt ∧ umfang327 true false = .besteht ∧
    anderes327 false = .ausgeschlossen ∧ anderes327 true = .nichtGeregelt ∧
    pflicht327 true .ermittlung = .besteht ∧ pflicht327 false .ermittlung = .nichtGeregelt ∧
    pflicht327 true (.zuziehung .offen) = .offen ∧ pflicht327 true (.zuziehung .nein) = .nichtGeregelt ∧
    pflicht327 false (.zuziehung .ja) = .nichtGeregelt ∧
    anordnung327 true .gebot = .besteht ∧ anordnung327 false .gebot = .nichtGeregelt ∧
    anordnung327 true (.leistungsverbot true false) = .besteht ∧
    anordnung327 true (.leistungsverbot true true) = .offen ∧
    anordnungNach327 .rechtsprechung true (.leistungsverbot true true) = .ausgeschlossen ∧
    anordnung327 true (.leistungsverbot false false) = .nichtGeregelt ∧
    anordnung327 false (.leistungsverbot true false) = .nichtGeregelt := by decide

/-- **§ 326 Abs 1 (Beispiele):** Vermögenswert und nicht von §§ 88 bis 325 erfasst: Vermögensrecht; erfasst: nicht; offen bleibt offen. Miteigentumsanteil zur Teilung: ja, sonst nein; virtuelle Währung: ja. -/
theorem vermoegensrecht326_beispiele :
    vermoegensrecht326 (.allgemein .ja .nein) = .ja ∧ vermoegensrecht326 (.allgemein .ja .ja) = .nein ∧
    vermoegensrecht326 (.allgemein .nein .nein) = .nein ∧ vermoegensrecht326 (.allgemein .ja .offen) = .offen ∧
    vermoegensrecht326 (.miteigentumsanteil true) = .ja ∧ vermoegensrecht326 (.miteigentumsanteil false) = .nein ∧
    vermoegensrecht326 .virtuelleWaehrung = .ja := by decide

/-- **§ 326 Abs 2 Z 1 bis 3 (Beispiele):** Weder Verfahren noch Einzelrechte: unpfändbar; nur Verfahren eingeleitet: die Lesarten weichen ab (`offen`); beides: Z 1 sagt nichts. Unübertragbar, aber der Ausübung nach übertragbar: Wortlaut und Rechtsprechung (RS0004046) weichen ab; auch der Ausübung nach unübertragbar: unpfändbar. Sachleistungen der Sozialversicherung unpfändbar. -/
theorem unpfaendbar326_beispiele :
    aufteilung326 false false = .ausgeschlossen ∧ aufteilung326 true false = .offen ∧ aufteilung326 false true = .offen ∧
    aufteilung326 true true = .nichtGeregelt ∧
    aufteilungNach326 .keinesVonBeiden true false = .nichtGeregelt ∧ aufteilungNach326 .nichtBeides true false = .ausgeschlossen ∧
    uebertragbarkeit326 .ja .ja = .offen ∧ uebertragbarkeit326 .ja .nein = .ausgeschlossen ∧
    uebertragbarkeit326 .nein .ja = .nichtGeregelt ∧ uebertragbarkeitNach326 .rechtsprechung .ja .ja = .nichtGeregelt ∧
    uebertragbarkeit326 .offen .nein = .offen ∧
    sachleistung326 true = .ausgeschlossen ∧ sachleistung326 false = .nichtGeregelt := by decide

/-- **§ 326 Abs 2 Z 4 (Grenze der Vermutung):** Nichts bewiesen: Kleinunternehmen mit vier Arbeitnehmern oder ohne (‚allein‘) vermutet geprägt (unpfändbar); mit fünf, ohne Kleinunternehmen oder wenn das offen ist, offen. Steht die Prägung fest, unpfändbar auch mit fünf; ist sie widerlegt, sagt Z 4 auch bei vier nichts. Ist die Wertung noch nicht getroffen, offen. -/
theorem unternehmen326_grenzen :
    unternehmen326 .unbewiesen .ja 4 = .ausgeschlossen ∧ unternehmen326 .unbewiesen .ja 5 = .offen ∧
    unternehmen326 .unbewiesen .ja 0 = .ausgeschlossen ∧ unternehmen326 .unbewiesen .nein 0 = .offen ∧
    unternehmen326 .unbewiesen .offen 2 = .offen ∧
    unternehmen326 .festgestellt .ja 5 = .ausgeschlossen ∧ unternehmen326 .widerlegt .ja 4 = .nichtGeregelt ∧
    unternehmen326 .offen .ja 3 = .offen := by decide

/-- **§ 326 Abs 2 Z 4 (für alle Eingaben):** Eine Feststellung geht der Vermutung vor: Steht die Prägung fest, ist das Unternehmen unpfändbar, steht ihr Fehlen fest, sagt Z 4 nichts, gleich ob ein Kleinunternehmen vorliegt und wie viele Arbeitnehmer es hat. -/
theorem unternehmen326_feststellung (k : Wertung) (n : Nat) :
    unternehmen326 .festgestellt k n = .ausgeschlossen ∧ unternehmen326 .widerlegt k n = .nichtGeregelt := ⟨rfl, rfl⟩

/-- **§ 326 Abs 3 und § 292 Abs 1 (für alle Eingaben):** Schließt Abs 3 einen Exekutionsweg aus, so sind Geldforderung und Sachleistung beim Drittschuldner nach § 292 Abs 1 zusammenzurechnen: der Weg, den Abs 3 verlangt, steht offen. -/
theorem zusammenrechnung326_292 (d : Nat) (bs : List Bezug292) (w f z : Bool) (h : zusammenrechnung326 d bs w f z = .ausgeschlossen) :
    zusammenrechnungAbs1_292 d bs = .besteht ∧ z = false := by
  unfold zusammenrechnung326 at h
  split at h
  · cases h
  · split at h
    · rename_i hb; cases z <;> simp_all [notwendigeBedingung, Wertung.ofBool]
    · split at h <;> cases h
    · cases h

/-- **§ 326 Abs 3 (Beispiele):** Gehalt von 2 000 Euro (beschränkt pfändbar) und Deputat im Wert von 100 Euro beim Drittschuldner 1: nur durch Zusammenrechnung; mit ihr ‚nicht geregelt‘. Ist offen, ob das Gehalt beschränkt pfändbar ist: ohne Zusammenrechnung `offen`. Nicht wiederkehrend oder keine Sachleistung beim Drittschuldner (auch wenn dort zwei Gehälter zusammenzurechnen sind): Abs 3 sagt nichts. -/
theorem zusammenrechnung326_beispiele :
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true true false = .ausgeschlossen ∧
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true true true = .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .offen, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true true false = .offen ∧
    zusammenrechnung326 1 [⟨1, .geld, .offen, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true true true = .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] false true false = .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true false false = .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨2, .sach, .ja, false, 10000⟩] true true false = .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .ja, false, 200000⟩, ⟨1, .geld, .ja, false, 50000⟩, ⟨2, .sach, .ja, false, 10000⟩] true true false =
      .nichtGeregelt ∧
    zusammenrechnung326 1 [⟨1, .geld, .nein, false, 200000⟩, ⟨1, .sach, .ja, false, 10000⟩] true true false = .nichtGeregelt := by
  decide

/-- **§ 328 Abs 1 Satz 1 und 2 mit § 294 Abs 3 (für alle Tage):** Wird das Gebot dem Verpflichteten am selben Tag zugestellt wie das Verbot dem Dritten, ist das Recht nach Satz 1 und nach Satz 2 an denselben Tagen gepfändet; Satz 2 rechnet dabei wie die Pfändung einer Geldforderung (`Pfaendung294.gepfaendet294`). -/
theorem gepfaendet328_wie294 (t tag : KalenderTag) :
    gepfaendet328 (.ohneDritten (some t)) tag = gepfaendet328 (.mitDrittem [⟨.drittschuldner, .zustellung, t⟩]) tag := by
  simp [gepfaendet328, gepfaendet294, Pfaendung294.bewirktAm294, Pfaendung294.frueheste294, Pfaendung294.zaehlt294,
    Pfaendung294.massgeblich294]

/-- **§ 328 Abs 1 (Beispiele):** Gebot am 8. Dezember 2026 zugestellt: am 7. nicht, am 8. gepfändet; ohne Zustellung nicht. Verbot an den Dritten nur weitergeleitet: die Lesarten des § 294 weichen ab (`offen`). Verbüchertes Recht ab der Eintragung. -/
theorem gepfaendet328_beispiele :
    gepfaendet328 (.ohneDritten (some (kt 2026 12 8))) (kt 2026 12 7) = .nein ∧
    gepfaendet328 (.ohneDritten (some (kt 2026 12 8))) (kt 2026 12 8) = .ja ∧
    gepfaendet328 (.ohneDritten none) (kt 2026 12 8) = .nein ∧
    gepfaendet328 (.mitDrittem [⟨.drittschuldner, .zustellung, kt 2026 12 8⟩]) (kt 2026 12 8) = .ja ∧
    gepfaendet328 (.mitDrittem [⟨.drittschuldner, .weiterleitung, kt 2026 12 8⟩]) (kt 2026 12 9) = .offen ∧
    gepfaendet328 (.verbuechert (some (kt 2026 12 10))) (kt 2026 12 9) = .nein ∧
    gepfaendet328 (.verbuechert (some (kt 2026 12 10))) (kt 2026 12 10) = .ja := by decide +kernel

/-- **§ 328 Abs 2 und § 294 Abs 2 (für alle Eingaben):** Der Verwalter, der die Rechte bestimmt, hat dieselbe Pflicht wie der Verwalter, der die Forderung ermittelt hat (`Pfaendung294.verwalter294`, Mitteilung und Verständigung). -/
theorem zustellung328_wie294 (b : Bool) :
    zustellung328 b .verwalter = Pfaendung294.verwalter294 true (.mitteilung b) ∧
    zustellung328 b .verwalter = Pfaendung294.verwalter294 true (.verstaendigung b) := by
  cases b <;> decide

/-- **§ 328 Abs 2 bis 4 (Beispiele):** Zustellung durch den Verwalter, sonst das Gericht, nie der Gläubiger; Beschreibung, wenn erforderlich; das Pfandrecht an einer durch Kündigung entstandenen Forderung im Rang des gepfändeten Rechts vor einem späteren Recht, nach einem früheren, bei gleichem Zeitpunkt offen; aus der Verwertung entsteht nichts nach Abs 4. -/
theorem pfaendung328_beispiele :
    zustellung328 true .verwalter = .besteht ∧ zustellung328 true .gericht = .nichtGeregelt ∧
    zustellung328 false .gericht = .besteht ∧ zustellung328 false .verwalter = .nichtGeregelt ∧
    zustellung328 true .glaeubiger = .nichtGeregelt ∧
    beschreibung328 true .ja = .besteht ∧ beschreibung328 true .offen = .offen ∧ beschreibung328 false .ja = .nichtGeregelt ∧
    vorrang328 .kuendigung true 5 6 = .besteht ∧ vorrang328 .kuendigung true 5 5 = .offen ∧
    vorrang328 .kuendigung true 5 4 = .ausgeschlossen ∧
    vorrang328 .kuendigung false 5 6 = .nichtGeregelt ∧ vorrang328 .verwertung true 5 6 = .nichtGeregelt := by decide

/-- **§ 328 Abs 5 und § 301 Abs 1 (für alle Eingaben):** Nach `Lesart328.mitZahlungsverbot` erteilt das Gericht den Auftrag genau dann, wenn es ihn nach § 301 Abs 1 mit `Drittschuldnererklaerung300a.Lesart301.abs1` zu erteilen hat (ohne anderen Antrag des Gläubigers). Beide Vorschriften verteilen die Rollen gleich. -/
theorem auftrag328_wie301 (b e : Bool) :
    auftragNach328 .mitZahlungsverbot b e .gericht = .besteht ↔
      Drittschuldnererklaerung300a.auftragNach301 .abs1 false b e = .besteht := by
  cases b <;> cases e <;> decide

/-- **§ 328 Abs 5 Satz 1 (für alle Eingaben):** Gericht und Verwalter dürfen den Auftrag nie beide zugleich erteilen (`auftrag328`); der Gläubiger nie. -/
theorem auftrag328_nie_beide (b e : Bool) :
    ¬ (auftrag328 b e .gericht = .besteht ∧ auftrag328 b e .verwalter = .besteht) ∧ auftrag328 b e .glaeubiger = .nichtGeregelt := by
  cases b <;> cases e <;> decide

/-- **§ 328 Abs 5 (Beispiele):** Verwalter bestellt, Recht von ihm ermittelt: er darf, das Gericht nach den Lesarten offen; nicht ermittelt: das Gericht darf, der Verwalter offen; ohne Verwalter das Gericht. Verweis: Frist und Folgen gelten, die Übersendung regelt Satz 2 (wie § 301 Abs 2: Abschrift an den Verwalter, sonst an den Gläubiger), die Pflicht des Gerichts ist offen.
    * @key p328/abs5/satz2 -/
theorem auftrag328_beispiele :
    auftrag328 true true .verwalter = .besteht ∧ auftrag328 true true .gericht = .offen ∧
    auftrag328 true false .gericht = .besteht ∧ auftrag328 true false .verwalter = .offen ∧
    auftrag328 false false .gericht = .besteht ∧ auftrag328 false false .verwalter = .nichtGeregelt ∧
    verweis328 .frist = .besteht ∧ verweis328 .inhalt = .besteht ∧ verweis328 .verstaendigung = .besteht ∧
    verweis328 .verwalter = .besteht ∧ verweis328 .uebersendung = .nichtGeregelt ∧ verweis328 .auftragspflicht = .offen ∧
    uebersendung301 true (.abschrift .verwalter) = .besteht ∧ uebersendung301 false (.abschrift .glaeubiger) = .besteht ∧
    uebersendung301 true .gericht = .besteht := by decide

/-- **§ 328 Abs 5 mit § 301 Abs 1 und 3 (Frist mit Feiertag):** Auftrag am 10. November 2026 zugestellt, keine Erklärung: die vier Wochen fallen auf den 8. Dezember (Feiertag) und enden am 9. Dezember. Haftung am 8. und 9. Dezember ‚nicht geregelt‘ (die Frist läuft), am 10. besteht; ohne Auftrag ‚nicht geregelt‘; Kosten ebenso. -/
theorem haftung328_feiertag :
    haftung328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 8) .ja = some .nichtGeregelt ∧
    haftung328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 9) .ja = some .nichtGeregelt ∧
    haftung328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) .ja = some .besteht ∧
    haftung328 argKalender false ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    haftung328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 11 9) .ja = none ∧
    kosten328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) true 100000 100000 .nein = some .besteht ∧
    kosten328 argKalender true ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 9) true 100000 100000 .nein = some .nichtGeregelt ∧
    kosten328 argKalender false ⟨kt 2026 11 10, none, .richtig, .ja, .nein⟩ (kt 2026 12 10) true 100000 100000 .nein =
      some .nichtGeregelt := by decide +kernel

/-- **§ 329 Abs 1 und § 308 Abs 1 (für alle Eingaben):** Ist der Verwalter zur Geltendmachung befugt, so ist er es nach § 308 Abs 1 auch zum Empfang der Zahlung (`Verwalter308.befugnis308` in der Rolle des Verwalters). -/
theorem befugnis329_wie308 (b u : Bool) (h en : Nat) (hb : befugnis329 b .geltendmachung = .besteht) :
    Verwalter308.befugnis308 b u .verwalter h en .empfang = .besteht := by
  cases b
  · simp [befugnis329] at hb
  · rfl

/-- **§ 329 (Beispiele):** Befugnisse nur mit Verwalter, die Verwertung ist Pflicht nach Abs 2; eine Kündigung durch den Verpflichteten nach der Pfändung unwirksam, offen, wenn offen ist, ob gepfändet. -/
theorem befugnis329_beispiele :
    befugnis329 true .kuendigung = .besteht ∧ befugnis329 true .teilung = .besteht ∧ befugnis329 false .kuendigung = .nichtGeregelt ∧
    befugnis329 true .verwertung = .nichtGeregelt ∧
    pflicht329 true true = .besteht ∧ pflicht329 true false = .nichtGeregelt ∧ pflicht329 false true = .nichtGeregelt ∧
    unwirksam329 true (gepfaendet328 (.ohneDritten (some (kt 2026 12 8))) (kt 2026 12 9)) = .besteht ∧
    unwirksam329 true (gepfaendet328 (.ohneDritten (some (kt 2026 12 8))) (kt 2026 12 7)) = .nichtGeregelt ∧
    unwirksam329 true .offen = .offen ∧ unwirksam329 false .ja = .nichtGeregelt := by decide +kernel

/-- **§ 329 und § 330 Abs 3 (für alle Eingaben):** Nie sind zwei Personen zugleich zur Maßnahme zuständig. -/
theorem zustaendig330_nie_zwei (b a : Bool) (m : Massnahme329) (v w : Verwerter330)
    (hv : zustaendig330 b a m v = .besteht) (hw : zustaendig330 b a m w = .besteht) : v = w := by
  cases b <;> cases a <;> cases m <;> cases v <;> cases w <;> simp_all [zustaendig330, glaeubigerNach329, ermaechtigung330,
    ermaechtigungNach330, gericht330, beide5b, Verwalter308.ueberweisung308]

/-- **§ 329 und § 330 Abs 3 (für alle Eingaben):** Mit Verwalter, ohne Verwalter für die Verwertung, und ohne Verwalter mit Antrag des Gläubigers ist genau eine Person zuständig: der Verwalter, das Gericht, der Gläubiger. -/
theorem zustaendig330_genau_einer (b a : Bool) (m : Massnahme329) :
    (b = true → zustaendig330 b a m .verwalter = .besteht) ∧
    (b = false → m = .verwertung → zustaendig330 b a m .gericht = .besteht) ∧
    (b = false → a = true → m ≠ .verwertung → zustaendig330 b a m .glaeubiger = .besteht) := by
  cases b <;> cases a <;> cases m <;> decide

/-- **§ 329 und § 330 Abs 3 (jede Rolle entscheidet):** Mit Verwalter ist er zuständig, der Gläubiger mit Antrag offen (§ 308 Abs 4 nach `LesartVerweis329.ganz`), ohne Antrag ebenso offen; das Gericht nicht. Ohne Verwalter: der Gläubiger mit Antrag; ohne Antrag offen (RS0134397); die Verwertung beim Gericht, der Gläubiger dafür nicht. Kündigung mit Verwalter und Antrag: nur der Verwalter, der Gläubiger ‚nicht geregelt‘. -/
theorem zustaendig330_beispiele :
    zustaendig330 true true .geltendmachung .verwalter = .besteht ∧
    zustaendig330 true true .geltendmachung .glaeubiger = .offen ∧ zustaendig330 true false .geltendmachung .glaeubiger = .offen ∧
    glaeubigerNach329 .ganz true .geltendmachung = .besteht ∧ glaeubigerNach329 .ganz false .geltendmachung = .ausgeschlossen ∧
    zustaendig330 true true .geltendmachung .gericht = .nichtGeregelt ∧
    zustaendig330 true true .kuendigung .glaeubiger = .nichtGeregelt ∧
    zustaendig330 true false .verwertung .verwalter = .besteht ∧
    zustaendig330 false true .kuendigung .glaeubiger = .besteht ∧
    zustaendig330 false false .kuendigung .glaeubiger = .offen ∧
    ermaechtigungNach330 .rechtsprechung false false .kuendigung = .ausgeschlossen ∧
    zustaendig330 false true .kuendigung .verwalter = .nichtGeregelt ∧
    zustaendig330 false true .verwertung .gericht = .besteht ∧
    zustaendig330 false true .verwertung .glaeubiger = .nichtGeregelt ∧
    zustaendig330 false true .kuendigung .gericht = .nichtGeregelt := by decide

/-- **§ 330 Abs 2 (Beispiele, Lesarten):** Ohne Antrag des Verpflichteten keine Einstellung. Mit Antrag: Bringt der Erlös nicht die umfassendste und schnellste Befriedigung und ist er auch nicht höher als mit Verwalter, ist nach beiden Lesarten einzustellen; fehlt nur eines, weichen die Lesarten ab (offen); fehlt keines, sagt Abs 2 nichts. -/
theorem einstellung330_beispiele :
    einstellung330 false .nein .nein = .ausgeschlossen ∧ einstellung330 true .nein .nein = .besteht ∧
    einstellung330 true .nein .ja = .offen ∧ einstellung330 true .ja .nein = .offen ∧
    einstellungNach330 .einesFehlt true .nein .ja = .besteht ∧ einstellungNach330 .einesFehlt true .ja .nein = .besteht ∧
    einstellungNach330 .keinesVonBeiden true .nein .ja = .nichtGeregelt ∧
    einstellungNach330 .keinesVonBeiden true .ja .nein = .nichtGeregelt ∧
    einstellung330 true .ja .ja = .nichtGeregelt ∧ einstellung330 true .offen .ja = .offen ∧
    einstellung330 true .offen .nein = .offen := by decide

/-- **§ 331 Abs 1 (Beispiele):** Die genannten Arten und die Kündigung: Verwertung; sonstige: ‚nicht geregelt‘; Überlassung an Zahlungs statt: Wortlaut und Rechtsprechung (RS0004220) weichen ab. Beim Unternehmen sagt § 331 Abs 1 zu Verkauf und Vermietung nichts (§ 341 Abs 1 entscheidet), Zwangsverwaltung und Verpachtung wie sonst. -/
theorem art331_beispiele :
    art331 .verkauf .sonstiges = .besteht ∧ art331 .versteigerung .liegenschaft = .besteht ∧ art331 .zwangsverwaltung .sonstiges = .besteht ∧
    art331 .verpachtung .sonstiges = .besteht ∧ art331 .vermietung .liegenschaft = .besteht ∧ art331 .kuendigung .gesellschaftsverhaeltnis = .besteht ∧
    art331 .sonstige .sonstiges = .nichtGeregelt ∧ art331 .anZahlungsStatt .sonstiges = .offen ∧
    art331 .verkauf .unternehmen = .nichtGeregelt ∧ art331 .vermietung .unternehmen = .nichtGeregelt ∧
    art331 .zwangsverwaltung .unternehmen = .besteht ∧ art331 .verpachtung .unternehmen = .besteht ∧
    artNach331 .rechtsprechung .anZahlungsStatt = .ausgeschlossen := by decide

end AustrianLawLean.EO.Vermoegensrecht326
