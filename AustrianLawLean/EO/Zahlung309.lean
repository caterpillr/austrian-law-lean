import AustrianLawLean.EO.Ueberweisung303
import AustrianLawLean.EO.Papiere320
import AustrianLawLean.EO.Verwertung317
import AustrianLawLean.EO.Erloes282b
import AustrianLawLean.EO.Freibetrag291a
import AustrianLawLean.EO.Zahlungsvereinbarung45a

/-!
# Gegenleistung, Drittschuldnerprozess, Verzicht, Zahlung und Kurator (§§ 309–315 EO)

Was der Verpflichtete herausgibt, wenn die Leistung des Drittschuldners von einer Gegenleistung abhängt, und wann das Gericht das anordnet (§ 309); Streitverkündung, Nebenintervention, Wirkung der Entscheidung, Haftung des säumigen Gläubigers und Kurator (§ 310); Verzicht auf die Rechte aus der Überweisung (§ 311); Aufhebung bei Aufschiebung nach § 45a (§ 311a); Tilgung und Einstellung nach Zahlung des Drittschuldners (§ 312); Befreiung des Drittschuldners und Zahlungsbestätigungen (§ 313); Kurator zur Einziehung (§ 314); Verteilung der an Verwalter oder Kurator gezahlten Beträge und Zahlung bei Unterhaltsexekution (§ 315). Art der Überweisung und Einziehender kommen aus `Ueberweisung303` (`Art303`, `Einzieher303`), die Frist der drei Tage aus `Ueberweisung303.zahlungRechtzeitig303` (gleicher Wortlaut wie § 303 Abs 2 Satz 2), die Verteilung aus `Erloes282b.verteilung286`, die Tilgung im Vergleich aus `Erloes282b.tilgung283`, die Forderungen nach § 291b Abs 1 aus `Freibetrag291a.gilt291b`, die Aufschiebung aus `Zahlungsvereinbarung45a.aufschiebungBeide45a`, die Sicherheit nach § 323 Abs 2 aus `Papiere320.zulaessig323`. Brücken zu `Verwertung317` (§ 317 Abs 1 Z 1 und 3) und `Papiere320` (§ 320 Abs 6).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 309 (`NOR40233831`), § 310 (`NOR40233832`), § 311 (`NOR40237130`), § 311a (`NOR40041597`), § 312 (`NOR40233833`), § 313 (`NOR40233834`), § 314 (`NOR40233835`), § 315 (`NOR40233836`).

Zitierte Normen außerhalb der Fassung: EO § 303 Abs 2 Satz 2 (`NOR40233824`, in `Ueberweisung303`, über `Ueberweisung303.zahlungRechtzeitig303`), § 45a Abs 1 Satz 1 (`NOR40233558`, in `Zahlungsvereinbarung45a`, über `Zahlungsvereinbarung45a.aufschiebungBeide45a`), § 291b Abs 1 (`NOR40234151`, in `Freibetrag291a`, über `Freibetrag291a.gilt291b`), § 283 Abs 3 (`NOR40237124`) und § 286 Abs 2 (`NOR40233789`, beide in `Erloes282b`, über `Erloes282b.tilgung283` und `Erloes282b.verteilung286`), § 317 Abs 1 (`NOR40233837`, in `Verwertung317`), § 320 Abs 6 (`NOR40233840`) und § 323 Abs 2 (`NOR40233843`, beide in `Papiere320`), § 39 Abs 1 Z 8 (`NOR40237069`, nur im Docstring von `bewilligungNach309`).

Zitate:
* **§ 309 EO:**
  * § 309 Abs 1 Satz 1: „Wenn die Verpflichtung des Drittschuldners zur Leistung von der als Gegenleistung zu bewirkenden Übergabe von Sachen abhängig ist und sich diese im Vermögen des Verpflichteten vorfinden, so hat sie letzterer dem Verwalter oder dem betreibenden Gläubiger, dem die Forderung zur Einziehung überwiesen wurde, zum Zwecke ihrer Übergabe an den Drittschuldner herauszugeben.“
  * § 309 Abs 1 Satz 2: „Dies hat das Gericht auf Antrag des Verwalters oder des betreibenden Gläubigers, dem die Forderung zur Einziehung überwiesen wurde, anzuordnen.“
  * § 309 Abs 2: „Die Herausgabe ist nach den §§ 346 bis 348 zu bewirken, wenn die Verpflichtung zur Gegenleistung durch ein gegen den Drittschuldner erlangtes oder gegen den Verpflichteten ergangenes Urteil festgestellt ist oder durch beweiskräftige Urkunden dem Gericht dargetan werden kann.“
  * § 309 Abs 3: „Vor Entscheidung über den Antrag ist der Verpflichtete einzuvernehmen.“
* **§ 310 EO:**
  * § 310 Abs 1: „Der Verwalter oder der betreibende Gläubiger, der die überwiesene Forderung einklagt, hat dem Verpflichteten, wenn dessen Wohnort bekannt und im Inland liegt, gerichtlich den Streit zu verkünden.“
  * § 310 Abs 2 Satz 1: „Der Verwalter und jeder Gläubiger, für welchen die eingeklagte Forderung gleichfalls gepfändet ist, kann dem Rechtsstreit auf seine Kosten als Nebenintervenient beitreten.“
  * § 310 Abs 2 Satz 2: „Die Entscheidung, welche in diesem Rechtsstreit über die in der Klage geltend gemachte Forderung gefällt wird, ist für und gegen sämtliche Gläubiger wirksam, zu deren Gunsten die Pfändung der Forderung erfolgt.“
  * § 310 Abs 3: „Die Verzögerung der Betreibung einer zur Einziehung überwiesenen Forderung sowie die Unterlassung der Streitverkündung machen den betreibenden Gläubiger, dem die Forderung überwiesen wurde, für allen dem Verpflichteten, sowie den übrigen auf dieselbe Forderung Exekution führenden Gläubigern dadurch verursachten Schaden haftbar.“
  * § 310 Abs 4 Satz 1: „Im Fall der Verzögerung der Betreibung ist auf Antrag des Verwalters, jedes nachrangigen Gläubigers, der auf dieselbe Forderung Exekution führt, oder der verpflichteten Partei die Überweisung der Forderung an den säumigen Gläubiger aufzuheben und zur Einziehung der gepfändeten Forderung vom Exekutionsgericht ein Kurator zu bestellen; ist ein Verwalter bestellt, so ist er zum Kurator zu bestellen.“
  * § 310 Abs 4 Satz 2: „Vor der Entscheidung über einen solchen Antrag ist der betreibende Gläubiger einzuvernehmen, dem die Forderung überwiesen wurde.“
* **§ 311 EO:**
  * § 311 Abs 1: „Der Gläubiger kann auf die durch Überweisung zur Einziehung erworbenen Rechte, unbeschadet seines vollstreckbaren Anspruches und des zu Gunsten desselben an der Forderung des Verpflichteten erworbenen Pfandrechtes, verzichten.“
  * § 311 Abs 2 Satz 1: „Die Verzichtleistung erfolgt durch eine bezügliche Mitteilung an das Exekutionsgericht, welches hievon den Verpflichteten, den Drittschuldner und die übrigen Pfandgläubiger zu verständigen hat.“
  * § 311 Abs 2 Satz 2: „Der Verzicht ist auf den vom Gläubiger zurückzustellenden Urkunden anzumerken.“
  * § 311 Abs 3: „Die gesamten durch die Überweisung und insbesondere die durch die Einklagung der überwiesenen Forderung entstandenen Kosten sind vom verzichtleistenden Gläubiger zu tragen.“
* **§ 311a EO:**
  * § 311a: „Bei Aufschiebung einer Exekution zur Hereinbringung einer Forderung auf wiederkehrende Leistungen wegen einer Zahlungsvereinbarung nach § 45a werden bereits vollzogene Exekutionsakte aufgehoben; der Pfandrang bleibt erhalten.“
* **§ 312 EO:**
  * § 312 Abs 1: „Durch die Zahlung des Drittschuldners wird die Forderung des betreibenden Gläubigers bis zur Höhe des ihm nach Maßgabe seines Pfandrechtes gebührenden Betrages getilgt.“
  * § 312 Abs 2: „Hat der Drittschuldner sämtliche Forderungen samt Nebengebühren getilgt, so ist auf Antrag der verpflichteten Partei oder des Drittschuldners das Exekutionsverfahren einzustellen.“
* **§ 313 EO:**
  * § 313 Abs 1: „Der Drittschuldner wird nach Verhältnis der von ihm an den Verwalter oder betreibenden Gläubiger, welchem die Forderung zur Einziehung überwiesen wurde, geleisteten Zahlung von seiner Verbindlichkeit befreit.“
  * § 313 Abs 2: „Die vom Verwalter oder betreibenden Gläubiger dem Drittschuldner erteilten Zahlungsbestätigungen haben dieselbe Wirkung wie eine vom Verpflichteten ausgestellte Bestätigung.“
* **§ 314 EO:**
  * § 314 Abs 1: „Wenn die Überweisung zur Einziehung nicht stattfinden kann, weil keiner der betreibenden Gläubiger die nach § 323 Abs. 2 geforderte Sicherheit leistet, oder wenn die Überweisung wegen Verweigerung der im § 306 bestimmten Sicherheit wieder aufgehoben werden muss, ist vom Exekutionsgericht auf Antrag zur Einziehung der gepfändeten Forderung ein Kurator zu bestellen.“
  * § 314 Abs 2: „Von amtswegen oder auf Antrag kann ferner zur Einziehung der Forderung ein Kurator bestellt werden, wenn dieselbe Forderung nach Teilbeträgen verschiedenen Gläubigern zur Einziehung überwiesen wird und sich diese über die Bestellung eines gemeinsamen Bevollmächtigten nicht einigen.“
  * § 314 Abs 3: „Auf den Kurator sind die Bestimmungen über den Verwalter anzuwenden.“
* **§ 315 EO:**
  * § 315 Abs 1: „Die vom Drittschuldner dem Verwalter oder Kurator gezahlten Beträge sind nach den §§ 285 bis 287 zu verteilen; die dem Verwalter oder Kurator im Prozess gegen den Drittschuldner zugesprochenen Kosten gehören zur Verteilungsmasse; die durch die Bestellung und Tätigkeit des Verwalters oder Kurators erwachsenden Kosten sind gleich den Kosten des Versteigerungsverfahrens vor allen anderen Forderungen zu berichtigen.“
  * § 315 Abs 2: „Abs. 1 ist auf die Exekution zur Hereinbringung von Unterhalt nicht anzuwenden; der Verwalter hat den betreibenden Gläubigern, die Exekution wegen einer Forderung nach § 291b Abs. 1 führen, den pfändbaren Betrag jeweils unverzüglich, längstens innerhalb von drei Tagen ab Einlangen des Betrags, zu zahlen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 309 (2 Treffer), § 310 (5 Treffer), § 311 (3 Treffer), § 311a (0 Treffer), § 312 (3 Treffer), § 313 (5 Treffer), § 314 (1 Treffer), § 315 (1 Treffer), alle gelesen. 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine. Rechtssätze im Wortlaut:
* § 309, OGH **RS0001551** (`ECLI:AT:OGH0002:1988:RS0001551`, 3Ob41/88; 3Ob377/97f; 1998-02-23): »Ist die Leistung des Drittschuldners von einer Gegenleistung des Verpflichteten abhängig, die nicht iS d § 309 EO erwingbar ist, so darf die Exekution in Anwendung der Grundsätze des § 39 Abs 1 Z 8 EO mangels jeder Aussicht auf Erfolg nicht bewilligt werden.« Einordnung: Sicht ‚Rechtsprechung‘ in `bewilligungNach309` (siehe Spannungen); im Zusammenspiel mit § 317 Abs 1 Z 1 siehe `z1_317_gegen_309`.
* § 309, OGH **RS0004189** (`ECLI:AT:OGH0002:1963:RS0004189`, 3Ob136/63; 1963-10-09): »Das Exekutionsgericht darf dann, wenn die Gegenleistung in Geld besteht, nicht der betreibenden Partei die Ermächtigung zur Zahlung erteilen und dem Verpflichteten die Zahlung auftragen.« Einordnung: Sicht ‚Rechtsprechung‘ in `anordnungNach309` (siehe Spannungen).
* § 310, OGH **RS0003931** (`ECLI:AT:OGH0002:1962:RS0003931`, 4Ob141/62; 3Ob295/03h; 7Ob102/18b; 2019-03-20): »Keine Unterbrechung der Verjährung durch die Pfändung und Überweisung der Forderung.« Einordnung: Verjährung der gepfändeten Forderung; nicht modelliert.
* § 310, OGH **RS0095168** (`ECLI:AT:OGH0002:1996:RS0095168`, 9ObA202/95; 8ObA208/02z; 9ObA120/03t; 8Ob97/12s (8Ob98/12p); 2013-03-04): »Bestand und Höhe des geschuldeten Entgelts ist allenfalls erst im Drittschuldnerprozeß festzulegen.« Einordnung: Bestand und Höhe werden im Drittschuldnerprozess geklärt; nicht modelliert.
* § 310, OGH **RS0004205** (`ECLI:AT:OGH0002:1985:RS0004205`, 8Ob528/85; 1985-12-11): »Das Urteil im Drittschuldnerprozeß hat Rechtskraftwirkung auch gegen den Verpflichteten.« Einordnung: Sicht ‚Rechtsprechung‘ in `wirkungNach310` (siehe Spannungen).
* § 310, OGH **RS0004204** (`ECLI:AT:OGH0002:1968:RS0004204`, 4Ob41/68 (4Ob42/68); 2Ob595/84 (2Ob596/84); 1984-10-30): »Das Interventionsinteresse wird gem § 310 EO von Gesetzes wegen angenommen.« Einordnung: Stimmt mit dem Wortlaut überein: `beitritt310` verlangt keinen Nachweis eines Interesses.
* § 310, OGH **RS0004198** (`ECLI:AT:OGH0002:1938:RS0004198`, 1Ob277/38; 1938-05-04): »Auch der Verpflichtete ist berechtigt, den Antrag auf Bestellung eines Kurators zum Zwecke der Einziehung der gepfändeten Forderung zu stellen.« Einordnung: Zur früheren Fassung (1938); der heutige Abs 4 Satz 1 nennt die verpflichtete Partei selbst (`aufhebung310`).
* § 311, OGH **RS0061776** (`ECLI:AT:OGH0002:1994:RS0061776`, 3Ob191/94; 3Ob311/04p (3Ob312/04k); 2005-07-27): »Ein Exekutionsantrag auf Pfändung einer Geldforderung ist nicht deshalb abzuweisen, weil ein Überweisungsantrag nicht gestellt wurde.« Einordnung: Bewilligung der Pfändung ohne Überweisungsantrag; nicht modelliert.
* § 311, OGH **RS0115022** (`ECLI:AT:OGH0002:2001:RS0115022`, 8ObA40/01t; 8ObA80/03b; 2003-11-25): »Nach Ablauf der Dreimonatsfrist erlangt der Verpflichtete die Aktivlegitimation zur Geltendmachung der gepfändeten und überwiesenen Forderung zurück. Dies gilt auch für einen Prüfungsprozess nach § 110 KO. Die vom Kläger zurück erlangte Aktivlegitimation ändert jedoch auch im Falle einer Prüfungsklage nichts daran, dass die Geltendmachung der Forderung durch den Verpflichteten gemäß § 308a EO nur zu Gunsten des betreibenden Gläubigers erfolgen kann, solange dieser nicht im Sinne des § 311 Abs 1 EO auf seine erworbenen Rechte zweifelsfrei verzichtet hat.« Einordnung: Betrifft § 308a; dass der Verzicht zweifelsfrei sein muss, liegt in der Tatsache des Verzichts; nicht als eigene Sicht modelliert.
* § 311, OGH **RS0001065** (`ECLI:AT:OGH0002:1976:RS0001065`, 7Ob675/76; 14ObA14/87; 9ObA22/87; 8ObA40/01t; 2001-03-29): »§ 311 Abs 2 EO ist keine bloße Ordnungvorschrift. Die Verzichtserklärung des betreibenden Gläubigers ist als Abstehen von der Fortsetzung des Verkaufsverfahrens zu werten. Die Wirkung des Verzichtes auf das Pfandrecht kommt in der Exekution erst mit der Bekanngabe an das Gericht zustande. Solange die Überweisung aufrecht ist, bleibt sie im Verhältnis des Überweisungsgläubigers zum Drittschuldner bindend. Erst wenn die Wirkung der gerichtlichen Überweisung zweifelsfrei beseitigt ist, besteht für den Drittschuldner Klarheit dahin, daß er nicht mehr an den Überweisungsgläubiger zu leisten hat. Eine für ihn zweifelsfreie Beseitigung des gerichtlichen Gebotes, kann aber nur durch eine gerichtliche Verständigung erfolgen.« Einordnung: Sicht ‚Rechtsprechung‘ in `wirksamNach311` (siehe Spannungen).
* § 312, OGH **RS0003833** (`ECLI:AT:OGH0002:1992:RS0003833`, 2Ob38/92; 3Ob204/05d; 2006-06-27): »Bevor eine Einstellung der Exekution erfolgt, gelten die Pfändung und die Überweisung für den Drittschuldner als aufrecht. Solange Zahlungsverbot und Überweisungsbeschluss wirksam bestehen, muss der Drittschuldner dem Überweisungsgläubiger zahlen.« Einordnung: Bis zur Einstellung (§ 312 Abs 2) bleiben Pfändung und Überweisung für den Drittschuldner aufrecht; stimmt mit `einstellung312` überein, die Wirkung bis dahin ist nicht modelliert.
* § 312, OGH **RS0004215** (`ECLI:AT:OGH0002:1975:RS0004215`, 3Ob141/75; 1975-09-30): »In der Erklärung des Drittschuldners an den Überweisungsgläubier, sich persönlich zu verpflichten die Haftung für die noch offenen Kosten zu tragen, liegt eine Übernahme der Haftung für die Forderung des Überweisungsgläubigers bis zur Höhe des diesem an Prozeß- und Exekutionskosten zugesprochenen Betrages, vor.« Einordnung: Haftungsübernahme durch den Drittschuldner; nicht modelliert.
* § 312, OGH **RS0004210** (`ECLI:AT:OGH0002:1975:RS0004210`, 3Ob141/75; 1975-09-30): »Auf welchen Teil der Forderung des Überweisungsgläubigers eine zur vollständigen Befriedigung der betriebenen Forderung nicht ausreichende Zahlung anzurechnen ist, hängt nicht vom Willen des Drittschuldners ab, sondern ist nach den Vorschriften der EO zu beurteilen. Für den Drittschuldner ist nur der Gesamtbetrag der Forderung des Überweisungsgläubigers einerseits und die Höhe seiner Verbindlichkeit gegenüber dem Überweisungsschuldner andererseits maßgebend.« Einordnung: Stimmt mit `rest312` überein (Tilgung nach dem gebührenden Betrag, nicht nach dem Willen des Drittschuldners).
* § 313, OGH **RS0123739** (`ECLI:AT:OGH0002:2008:RS0123739`, 2Ob142/07g; 3Ob208/10z; 2011-02-23): »Auch im Falle des Übergangs einer Mietzinsforderung auf den Ersteher ist von der (sinngemäßen) Anwendbarkeit des §1395 Satz 2 ABGB zugunsten des Bestandnehmers auszugehen. Der Ersteher kann daher den vertraglich vereinbarten Zins ab Zuschlag nur dann vom Bestandnehmer fordern, wenn dieser nicht gemäß § 1395 Satz 2 ABGB auf Grund der in Unkenntnis der Zuschlagserteilung erfolgten Zahlung an den Verpflichteten oder an dessen Überweisungsgläubiger von (nochmaliger) Zinszahlung befreit ist. Hat der Verpflichtete oder der Überweisungsgläubiger durch eine solche Zahlung Mieteinnahmen erzielt, sind sie dem Ersteher auszufolgen (§ 1041 ABGB).« Einordnung: § 1395 ABGB beim Übergang einer Mietzinsforderung auf den Ersteher; nicht modelliert.
* § 313, OGH **RS0012261** (`ECLI:AT:OGH0002:1993:RS0012261`, 9ObA243/93; 1993-09-22): »Vereinbart der Drittschuldner mit dem Überweisungsgläubiger, daß er gegen Zahlung eines geringeren Betrages, als er ihn zu zahlen hätte, befreit sein soll, so wirkt diese Vereinbarung nur inter partes und hat, was den Differenzbetrag betrifft, gegenüber dem Verpflichteten keine schuldbefreiende Wirkung. Wird von mehreren Gläubigern die Pfändung derselben Forderung zu verschiedenen Zeiten erwirkt, sind Vorpfandrechte bei der Berechnung des für den nachrangigen Gläubiger pfändbaren Betrages daher nur in dem Umfang zu berücksichtigen, als sie der vorgehende Überweisungsgläubiger und Drittschuldner also nur im Umfang der ( gegenüber dem Exekutionsbewilligungsbeschluß ) geringeren verglichenen Forderung. Die verglichenen Kosten können den pfändbaren Betrag der nachrangigen Überweisungsgläubiger nicht schmälern ( § 48 ASGG ).« Einordnung: Stimmt mit `rest313` überein (Befreiung nur nach Verhältnis der Zahlung).
* § 313, OGH **RS0003875** (`ECLI:AT:OGH0002:1991:RS0003875`, 3Ob83/91; 2Ob38/92; 1992-09-09): »Hat der Drittschuldner auf Grund des Überweisungsbeschlußes den betreibenden Gläubiger befriedigt, kann der Verpflichtete den Betrag von ihm nicht noch einmal verlangen, weil die Exekution unstatthaft sei.« Einordnung: Stimmt mit `befreit313` überein; die Einwendung des Verpflichteten ist nicht modelliert.
* § 313, OGH **RS0004218** (`ECLI:AT:OGH0002:1926:RS0004218`, 1Ob184/26; 8Ob503/80 (8Ob504/80); 6Ob692/80; 1981-01-21): »Der Drittschuldner, der auf eine zur Einziehung überwiesene, aber schon vorher vom Verpflichteten einem Vierten zedierte Forderung dem betreibenden Gläubiger Zahlung geleistet hat, kann diese nach § 1431 ABGB zurückfordern.« Einordnung: Rückforderung nach § 1431 ABGB bei vorheriger Zession; nicht modelliert.
* § 313, OGH **RS0001382** (`ECLI:AT:OGH0002:1966:RS0001382`, 3Ob11/66; 1966-01-26): »Wird die Forderung des betreibenden Gläubigers einem anderen zur Einziehung überwiesen, so kann aus diesem Grund die Exekution nicht gem § 39 Abs 1 Z 5 oder § 40 Abs 1 EO eingestellt werden. Dabei macht es keinen Unterschied, ob die Überweisung vor oder nach Einleitung der Exekution erfolgt ist. Zahlt aber der Drittschuldner und Verpflichtete dem Überweisungsgläubiger, so ist die Exekution in beiden Fällen auf Antrag des im zweiten Exekutionsverfahren Verpflichteten gem § 40 Abs 1 EO einzustellen.« Einordnung: Einstellung nach § 40 bei Zahlung an den Überweisungsgläubiger eines Gläubigers; nicht modelliert.
* § 314, OGH **RS0001483** (`ECLI:AT:OGH0002:1987:RS0001483`, 3Ob33/87; 1987-06-17): »Wurde eine Forderung aus einer Lebensversicherungspolizze gepfändet, kann die Exekution nach § 39 Abs 1 Z 6 EO bei Nichterlag der Sicherheit nach § 304 Abs 1 EO nur eingestellt werden, wenn der betreibende Gläubiger auch dem Auftrag, die Bestellung eines Einziehungskurators nach § 314 Abs 1 EO zu beantragen, nicht nachgekommen ist.« Einordnung: Nennt die Sicherheit nach ‚§ 304 Abs 1‘ in früherer Gliederung; Einstellung nach § 39 Abs 1 Z 6; nicht modelliert. Der Antrag auf den Kurator nach § 314 Abs 1 ist in `kurator314` notwendige Bedingung.
* § 315, OGH **RS0004047** (`ECLI:AT:OGH0002:1937:RS0004047`, 1Ob229/37; 1937-03-10): »Wurde eine Forderung des Verpflichteten gegen den Drittschuldner entgegen der Vorschrift des § 305 Abs 3 EO mehreren betreibenden Gläubigern zur Einziehung überwiesen - sei es infolge eines Versehens des bewilligenden Gerichtes, sei es infolge der Verschiedenheit der bewilligenden Gerichte - so ist eine solche Überweisung weder nichtig noch unwirksam. Wird nicht das Verfahren nach § 304 Abs 2 EO eingeleitet und kein Antrag nach § 307 Abs 1 EO gestellt, so kann jeder Überweisungsgläubiger die überwiesene Forderung gegen den Drittschuldner einklagen (§ 308 EO). Reicht die überwiesene Forderung nicht zur Befriedigung aller Überweisungsgläubiger, so ist der beklagte Drittschuldner trotz des Begehrens auf Zahlung zum gerichtlichen Erlage zu verurteilen, welchem Urteil die Bestimmung des § 405 ZPO nicht entgegensteht.« Einordnung: Mehrfache Überweisung, nennt §§ 304, 305 und 307 in früherer Gliederung; nicht modelliert.

## Spannungen

### Gegenleistung in Geld
**Art:** Ergänzung

**Wortlaut:** § 309 Abs 1 Satz 1 EO (`NOR40233831`): „Wenn die Verpflichtung des Drittschuldners zur Leistung von der als Gegenleistung zu bewirkenden Übergabe von Sachen abhängig ist“

**Rechtsprechung:** OGH RS0004189, 3Ob136/63, 1963-10-09: »Das Exekutionsgericht darf dann, wenn die Gegenleistung in Geld besteht, nicht der betreibenden Partei die Ermächtigung zur Zahlung erteilen und dem Verpflichteten die Zahlung auftragen.«

**Modell:** `anordnungNach309` gibt bei einer Gegenleistung in Geld nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen; `anordnung309` gibt offen (`anordnung309_beispiele`).

### Bewilligung bei nicht erzwingbarer Gegenleistung
**Art:** Analogie

**Wortlaut:** § 309 Abs 1 Satz 2 EO (`NOR40233831`): „Dies hat das Gericht auf Antrag des Verwalters oder des betreibenden Gläubigers, dem die Forderung zur Einziehung überwiesen wurde, anzuordnen.“

**Rechtsprechung:** OGH RS0001551, 3Ob377/97f, 1998-02-23: »Ist die Leistung des Drittschuldners von einer Gegenleistung des Verpflichteten abhängig, die nicht iS d § 309 EO erwingbar ist, so darf die Exekution in Anwendung der Grundsätze des § 39 Abs 1 Z 8 EO mangels jeder Aussicht auf Erfolg nicht bewilligt werden.«

**Modell:** `bewilligungNach309` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung bei Abhängigkeit von einer nicht erzwingbaren Gegenleistung (`erzwingbar309`) ausgeschlossen; `bewilligung309` gibt dort offen (`bewilligung309_beispiele`). Für denselben Fall gibt § 317 Abs 1 Z 1 dem Verwalter die anderweitige Verwertung (`z1_317_gegen_309`): Nach dem Wortlaut ist die Exekution zu führen und die Forderung anders zu verwerten, nach der Rechtsprechung wird sie schon nicht bewilligt.

### Wirkung des Urteils gegen den Verpflichteten
**Art:** Ergänzung

**Wortlaut:** § 310 Abs 2 Satz 2 EO (`NOR40233832`): „Die Entscheidung, welche in diesem Rechtsstreit über die in der Klage geltend gemachte Forderung gefällt wird, ist für und gegen sämtliche Gläubiger wirksam, zu deren Gunsten die Pfändung der Forderung erfolgt.“

**Rechtsprechung:** OGH RS0004205, 8Ob528/85, 1985-12-11: »Das Urteil im Drittschuldnerprozeß hat Rechtskraftwirkung auch gegen den Verpflichteten.«

**Modell:** `wirkungNach310` gibt für den Verpflichteten nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung besteht; `wirkung310` gibt offen (`prozess310_beispiele`).

### Wirksamwerden des Verzichts
**Art:** Ergänzung

**Wortlaut:** § 311 Abs 2 Satz 1 EO (`NOR40237130`): „Die Verzichtleistung erfolgt durch eine bezügliche Mitteilung an das Exekutionsgericht, welches hievon den Verpflichteten, den Drittschuldner und die übrigen Pfandgläubiger zu verständigen hat.“

**Rechtsprechung:** OGH RS0001065, 8ObA40/01t, 2001-03-29: »Die Wirkung des Verzichtes auf das Pfandrecht kommt in der Exekution erst mit der Bekanngabe an das Gericht zustande. Solange die Überweisung aufrecht ist, bleibt sie im Verhältnis des Überweisungsgläubigers zum Drittschuldner bindend.« und »Eine für ihn zweifelsfreie Beseitigung des gerichtlichen Gebotes, kann aber nur durch eine gerichtliche Verständigung erfolgen.«

**Modell:** `wirksamNach311` gibt nach dem Wortlaut ab der Mitteilung besteht und davor ‚nicht geregelt‘; nach der Rechtsprechung vor der Mitteilung ausgeschlossen und gegenüber dem Drittschuldner bis zur Verständigung ausgeschlossen. `wirksam311` gibt vor der Mitteilung und gegenüber dem Drittschuldner zwischen Mitteilung und Verständigung offen (`verzicht311_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Exekution zur Hereinbringung von Unterhalt‘ (§ 315 Abs 2 erster Halbsatz):** nur gesetzlicher Unterhalt oder jede Forderung nach § 291b Abs 1 wie im zweiten Halbsatz: `Lesart315`; `anwendbar315` gibt offen, wo die Lesarten abweichen (`anwendbar315_lesarten`).
* **‚längstens innerhalb von drei Tagen ab Einlangen des Betrags‘ (§ 315 Abs 2):** Zählweise und Verschiebung wie bei § 303 Abs 2 Satz 2 über `Ueberweisung303.zahlungRechtzeitig303` (`zahlung315_feiertag`).
* **‚ist er zum Kurator zu bestellen‘ (§ 310 Abs 4 Satz 1):** Da ein Kurator bestellt wird und das der Verwalter zu sein hat, ist ein anderer ausgeschlossen (`kurator310`).

## Befunde

* **§ 309 mit § 317 Abs 1 Z 1 (`z1_317_gegen_309`):** Für jede nicht erzwingbare Gegenleistung ist bei Schwierigkeiten die anderweitige Verwertung durch den Verwalter erlaubt, die Bewilligung nach OGH RS0001551 aber ausgeschlossen.
* **§ 310 Abs 3 (`haftung310_ohne_schaden`):** Für alle Eingaben haftet der Gläubiger ohne Schaden nie.
* **§ 311 mit § 320 Abs 6 (`verzicht311_loeschung320`):** Für jede bücherlich sichergestellte Forderung ohne Verwalter führt der Verzicht auf die Rechte aus der Überweisung zur Löschung der Anmerkung.
* **§ 312 Abs 1 (`rest312_grenzen`, `rest312_wie283`):** Für alle Beträge tilgt die Zahlung höchstens den gebührenden Betrag; zahlt der Drittschuldner nicht mehr als diesen, rechnet § 312 Abs 1 wie § 283 Abs 3.
* **§ 315 Abs 1 (`verteilung315_hoechstens`):** Für alle Eingaben übersteigen Zuweisungen und Rest nie die Summe aus Zahlungen und Prozesskosten.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = ‚besteht‘; ‚auf Antrag‘ = notwendige Bedingung (auch beim Kurator nach § 314 Abs 1); ‚unbeschadet‘ und ‚nicht anzuwenden‘ = ausgeschlossen; ‚kann‘ und ‚Ist … so‘ ohne ‚nur‘ = ‚nicht geregelt‘ außerhalb. Bei `beitritt310`, `verzicht311` und `kurator314abs2` heißt ‚besteht‘ Befugnis, sonst Pflicht oder Wirkung.
* Gegenleistung, Antrag, Art der Überweisung, Klage, Wohnort, Pfändung, Streitverkündung, Tage, Mitteilung, Verständigung, Verzicht, Urkunden, Kosten, wiederkehrende Leistungen, Tilgung, Beträge in Cent, Empfänger, Bestätigung, Verwalterbestellung, Aufhebung nach § 306, Zahl der Gläubiger, Einigung und Art der Forderung sind Tatsachen; Beweiskraft der Urkunden, Verzögerung, Schaden, Zustimmung und Zahlungsvereinbarung nach § 45a, Sicherheit und ‚unverzüglich‘ sind Wertungen.
* Unmögliche Eingaben ergeben none: eine Verständigung vor der Mitteilung des Verzichts; eine Forderung oder Verbindlichkeit von null Cent; ein gebührender Betrag über der Forderung; mehr gezahlt als geschuldet; Zahlung vor dem Einlangen; unmögliche Beträge des § 323 Abs 2.
* Die Herausgabe nach §§ 346 bis 348 (§ 309 Abs 2) und die Einstellung selbst (§ 312 Abs 2 mit §§ 39 f) sind nur als Folge modelliert.

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Voller Lauf: 140 Mutanten, 110 gültig, 103 getötet, 7 überlebt, 30 ungültig. Kein Überlebender verlangte einen neuen Satz; ein zweiter Lauf entfiel, weil sich die Datei danach nicht mehr geändert hat. Die sieben Überlebenden sind gleichwertig:
* `anordnung309`, `bewilligung309`, `wirkung310`, `wirksam311`, `anwendbar315`: vertauschte Argumente von `Zustaendigkeit5b.beide5b`; `haftung310`: vertauschte Argumente von `Wertung.oder`: symmetrisch. Darum haben `anordnung309` und `wirkung310` keinen tötenden Werkzeug-Mutanten; ihre Sichten prüfen die Beispiele einzeln.
* `bewilligung309`, Negation der Abhängigkeit im Aufruf der Wortlaut-Sicht: diese Sicht liest die Eingabe nicht (Spannung, siehe dort).

Ohne gültigen Werkzeug-Mutanten ist `rolle314`. Handmutant (Kopie unter `~/scratch/eo/tmp-B17/hm`): der Kurator in der Rolle des Gläubigers bricht `zahlung313_beispiele` und `zahlung315_feiertag`.

## Nicht modelliert

* Die Herausgabe nach §§ 346 bis 348 (§ 309 Abs 2) selbst: nur dass sie nach diesen Bestimmungen zu bewirken ist (`vollzug309`).
* Bei § 315 Abs 1 die Verteilungstagsatzung und die Ausfolgung nach §§ 285 und 287: nur die Rechnung des § 286 Abs 2 (`verteilung315`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 309, 310, 311, 311a, 312, 313, 314, 315 EO, OGH RS0001551, RS0004189, RS0004205, RS0001065 | `z1_317_gegen_309`, `verzicht311_beispiele`, `rest312_wie283`, `verteilung315_hoechstens`, `zahlung315_feiertag`

namespace AustrianLawLean.EO.Zahlung309

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Ueberweisung303 (Art303 Einzieher303)
open AustrianLawLean.EO.Papiere320 (Papier321)
open AustrianLawLean.EO.Freibetrag291a (Anspruch291b)
open AustrianLawLean.EO.Verteilung122 (Rundung125)
open AustrianLawLean.EO.Rang215 (Anspruch216)

/-! ## Gegenleistung des Verpflichteten (§ 309) -/

/-- Wovon die Leistung des Drittschuldners abhängt (§ 309 Abs 1 Satz 1). -/
inductive Gegenleistung309 where
  /-- Von der Übergabe von Sachen; ob sie sich im Vermögen des Verpflichteten vorfinden (Tatsache). -/
  | sachen (imVermoegen : Bool)
  /-- Von einer Gegenleistung in Geld. -/
  | geld
  /-- Von einer anderen Gegenleistung (etwa einer Arbeit). -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Gegenleistung im Wege der Exekution nach § 309 zu beschaffen? Nur die Übergabe von Sachen, die sich im Vermögen des Verpflichteten vorfinden (Abs 1 Satz 1). -/
def erzwingbar309 : Gegenleistung309 → Bool
  | .sachen v => v
  | _ => false

/-- Ist der Einziehende der, dem § 309 die Herausgabe zuweist? Der Verwalter, und der betreibende Gläubiger, dem die Forderung zur Einziehung überwiesen wurde (`Ueberweisung303.Art303`). -/
def berechtigt309 (e : Einzieher303) (art : Option Art303) : Bool :=
  match e with
  | .verwalter => true
  | .glaeubiger => art == some .zurEinziehung

/-- **§ 309 Abs 1 Satz 1:** Hat der Verpflichtete die Sachen der Person zum Zweck ihrer Übergabe an den Drittschuldner herauszugeben? Ist die Leistung des Drittschuldners von der Übergabe von Sachen abhängig, die sich im Vermögen des Verpflichteten vorfinden (`erzwingbar309`), dem Verwalter und dem Gläubiger, dem die Forderung zur Einziehung überwiesen wurde (`berechtigt309`): `besteht`. Sonst sagt Satz 1 nichts.
    * @key p309/abs1/satz1 -/
def herausgabe309 (g : Gegenleistung309) (e : Einzieher303) (art : Option Art303) : Ausgang :=
  if erzwingbar309 g && berechtigt309 e art then .besteht else .nichtGeregelt

/-- **§ 309 Abs 1 Satz 2 (je Sicht):** Hat das Gericht die Herausgabe (bei Geld: Zahlung) anzuordnen? Bei Sachen im Vermögen des Verpflichteten ‚auf Antrag des Verwalters oder des betreibenden Gläubigers, dem die Forderung zur Einziehung überwiesen wurde‘ (notwendige Bedingung): auf Antrag eines Berechtigten `besteht`, sonst `ausgeschlossen`. Bei einer Gegenleistung in Geld sagt der **Wortlaut** nichts; nach der **Rechtsprechung** darf das Gericht dem Gläubiger nicht die Ermächtigung zur Zahlung erteilen und dem Verpflichteten die Zahlung auftragen (OGH RS0004189: `ausgeschlossen`). Sonst sagt Satz 2 nichts.
    * @key p309/abs1/satz2 -/
def anordnungNach309 (s : Sicht5b) (g : Gegenleistung309) (antrag : Option Einzieher303) (art : Option Art303) : Ausgang :=
  match g with
  | .geld => (match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen)
  | _ =>
    if !erzwingbar309 g then .nichtGeregelt
    else match antrag with
      | some e => if berechtigt309 e art then .besteht else .ausgeschlossen
      | none => .ausgeschlossen

/-- **§ 309 Abs 1 Satz 2 (beide Sichten):** Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p309/abs1/satz2 -/
def anordnung309 (g : Gegenleistung309) (antrag : Option Einzieher303) (art : Option Art303) : Ausgang :=
  beide5b (anordnungNach309 .wortlaut g antrag art) (anordnungNach309 .rechtsprechung g antrag art)

/-- **§ 309 (Bewilligung, je Sicht):** Darf die Exekution auf eine Forderung bewilligt werden, deren Leistung von einer Gegenleistung des Verpflichteten abhängt (Tatsache)? Der **Wortlaut** sagt dazu nichts. Nach der **Rechtsprechung** darf sie, wenn die Gegenleistung nicht im Sinn des § 309 erzwingbar ist (`erzwingbar309`), in Anwendung der Grundsätze des § 39 Abs 1 Z 8 mangels jeder Aussicht auf Erfolg nicht bewilligt werden (OGH RS0001551: `ausgeschlossen`). -/
def bewilligungNach309 (s : Sicht5b) (abhaengig : Bool) (g : Gegenleistung309) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if abhaengig && !erzwingbar309 g then .ausgeschlossen else .nichtGeregelt

/-- **§ 309 (Bewilligung, beide Sichten):** Gleich, dann dieser Ausgang; sonst `offen`. -/
def bewilligung309 (abhaengig : Bool) (g : Gegenleistung309) : Ausgang :=
  beide5b (bewilligungNach309 .wortlaut abhaengig g) (bewilligungNach309 .rechtsprechung abhaengig g)

/-- Womit die Verpflichtung zur Gegenleistung dargetan ist (§ 309 Abs 2). -/
inductive Nachweis309 where
  /-- Ein gegen den Drittschuldner erlangtes Urteil. -/
  | urteilDrittschuldner
  /-- Ein gegen den Verpflichteten ergangenes Urteil. -/
  | urteilVerpflichteter
  /-- Urkunden; ob sie beweiskräftig sind und die Verpflichtung dem Gericht dartun (Wertung). -/
  | urkunden (beweiskraeftig : Wertung)
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 309 Abs 2:** Ist die angeordnete Herausgabe (Tatsache) nach den §§ 346 bis 348 zu bewirken? Ist die Verpflichtung zur Gegenleistung durch ein Urteil festgestellt oder durch beweiskräftige Urkunden darzutun: `besteht` (bei Urkunden `folgeWenn`). Sonst sagt Abs 2 nichts (kein ‚nur‘). Die §§ 346 bis 348 selbst rechnet `Herausgabe346`.
    * @key p309/abs2 -/
def vollzug309 (angeordnet : Bool) (n : Nachweis309) : Ausgang :=
  if !angeordnet then .nichtGeregelt
  else match n with
    | .urteilDrittschuldner => .besteht
    | .urteilVerpflichteter => .besteht
    | .urkunden w => folgeWenn w
    | .keiner => .nichtGeregelt

/-- **§ 309 Abs 3:** Ist der Verpflichtete vor der Entscheidung über den Antrag nach Abs 1 Satz 2 (Tatsache: ein solcher Antrag liegt vor) einzuvernehmen? `besteht`; ohne Antrag sagt Abs 3 nichts.
    * @key p309/abs3 -/
def einvernehmung309 (antrag : Option Einzieher303) : Ausgang :=
  if antrag.isSome then .besteht else .nichtGeregelt

/-! ## Drittschuldnerprozess (§ 310) -/

/-- **§ 310 Abs 1:** Hat der Kläger dem Verpflichteten gerichtlich den Streit zu verkünden? Klagt der Verwalter oder der betreibende Gläubiger die überwiesene Forderung ein (Kläger als Tatsache; beim Gläubiger: die Forderung ist ihm überwiesen, Tatsache), wenn der Wohnort des Verpflichteten bekannt ist und im Inland liegt (Tatsachen): `besteht`. Sonst sagt Abs 1 nichts.
    * @key p310/abs1 -/
def streitverkuendung310 (klaeger : Option Einzieher303) (ueberwiesen wohnortBekannt imInland : Bool) : Ausgang :=
  let klagt := match klaeger with
    | some .verwalter => true
    | some .glaeubiger => ueberwiesen
    | none => false
  if klagt && wohnortBekannt && imInland then .besteht else .nichtGeregelt

/-- Wer am Drittschuldnerprozess beteiligt sein kann (§ 310 Abs 2). -/
inductive Person310 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Ein Gläubiger; ob die eingeklagte Forderung auch für ihn gepfändet ist (Tatsache). -/
  | glaeubiger (gepfaendet : Bool)
  /-- Der Verpflichtete. -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 310 Abs 2 Satz 1:** Darf die Person dem Rechtsstreit auf ihre Kosten als Nebenintervenient beitreten? Der Verwalter und jeder Gläubiger, für den die eingeklagte Forderung gleichfalls gepfändet ist: Befugnis (`besteht`), ohne Nachweis eines Interesses (OGH RS0004204). Den Verpflichteten nennt Satz 1 nicht (ihm wird nach Abs 1 der Streit verkündet).
    * @key p310/abs2/satz1 -/
def beitritt310 : Person310 → Ausgang
  | .verwalter => .besteht
  | .glaeubiger g => if g then .besteht else .nichtGeregelt
  | .verpflichteter => .nichtGeregelt

/-- **§ 310 Abs 2 Satz 2 (je Sicht):** Wirkt die Entscheidung über die eingeklagte Forderung für und gegen die Person? Für und gegen sämtliche Gläubiger, zu deren Gunsten die Forderung gepfändet ist: `besteht`. Den Verpflichteten nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** hat das Urteil im Drittschuldnerprozess Rechtskraftwirkung auch gegen ihn (OGH RS0004205: `besteht`). Den Verwalter nennt Satz 2 nicht.
    * @key p310/abs2/satz2 -/
def wirkungNach310 (s : Sicht5b) : Person310 → Ausgang
  | .verwalter => .nichtGeregelt
  | .glaeubiger g => if g then .besteht else .nichtGeregelt
  | .verpflichteter => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht

/-- **§ 310 Abs 2 Satz 2 (beide Sichten):** Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p310/abs2/satz2 -/
def wirkung310 (p : Person310) : Ausgang :=
  beide5b (wirkungNach310 .wortlaut p) (wirkungNach310 .rechtsprechung p)

/-- Wer nach § 310 Abs 3 Ersatz verlangt. -/
inductive Geschaedigter310 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Gläubiger; ob er auf dieselbe Forderung Exekution führt (Tatsache). -/
  | glaeubiger (exekutionFuehrend : Bool)
  deriving DecidableEq, Repr

/-- **§ 310 Abs 3:** Haftet der betreibende Gläubiger, dem die Forderung zur Einziehung überwiesen wurde (`Ueberweisung303.Art303`), dem Geschädigten? Für den durch Verzögerung der Betreibung (Wertung) oder durch Unterlassung der nach Abs 1 gebotenen Streitverkündung (Tatsache) verursachten Schaden (Wertung): `besteht` gegenüber dem Verpflichteten und den übrigen auf dieselbe Forderung Exekution führenden Gläubigern (`folgeWenn`). Sonst sagt Abs 3 nichts.
    * @key p310/abs3 -/
def haftung310 (art : Option Art303) (verzoegert : Wertung) (unterlassen : Bool) (schaden : Wertung) (g : Geschaedigter310) :
    Ausgang :=
  let berechtigt := match g with
    | .verpflichteter => true
    | .glaeubiger f => f
  if art == some .zurEinziehung && berechtigt then
    folgeWenn (Wertung.und (Wertung.oder verzoegert (Wertung.ofBool unterlassen)) schaden)
  else .nichtGeregelt

/-- Wer den Antrag nach § 310 Abs 4 stellt. -/
inductive Antragsteller310 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Ein nachrangiger Gläubiger, der auf dieselbe Forderung Exekution führt. -/
  | nachrangigerGlaeubiger
  /-- Die verpflichtete Partei. -/
  | verpflichteter
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 310 Abs 4 Satz 1 (Aufhebung):** Ist die Überweisung an den säumigen Gläubiger aufzuheben und ein Kurator zur Einziehung zu bestellen? ‚Im Fall der Verzögerung der Betreibung‘ (Wertung) ‚auf Antrag‘ des Verwalters, eines nachrangigen Gläubigers oder der verpflichteten Partei (notwendige Bedingung; der Verpflichtete auch nach OGH RS0004198): mit Antrag `besteht`, ohne Antrag oder auf Antrag eines anderen `ausgeschlossen`. Ohne Verzögerung sagt Satz 1 nichts.
    * @key p310/abs4/satz1 -/
def aufhebung310 (verzoegert : Wertung) (antrag : Option Antragsteller310) : Ausgang :=
  let gueltig := match antrag with
    | some .anderer => false
    | some _ => true
    | none => false
  if gueltig then folgeWenn verzoegert
  else match verzoegert with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 310 Abs 4 Satz 1 (Kurator):** Ist der bestellte Verwalter (`true`) oder ein anderer (`false`) zum Kurator zu bestellen? Ist nach `aufhebung310` ein Kurator zu bestellen und ein Verwalter bestellt (Tatsache), ‚so ist er zum Kurator zu bestellen‘: der Verwalter `besteht`, ein anderer `ausgeschlossen` (es wird ein Kurator bestellt, und das ist der Verwalter). Ohne Verwalter oder ohne Bestellung sagt Satz 1 nichts.
    * @key p310/abs4/satz1 -/
def kurator310 (verzoegert : Wertung) (antrag : Option Antragsteller310) (verwalterBestellt istVerwalter : Bool) : Ausgang :=
  if aufhebung310 verzoegert antrag = .besteht && verwalterBestellt then
    (if istVerwalter then .besteht else .ausgeschlossen)
  else .nichtGeregelt

/-- **§ 310 Abs 4 Satz 2:** Ist der betreibende Gläubiger, dem die Forderung überwiesen wurde, vor der Entscheidung über einen Antrag nach Satz 1 einzuvernehmen? Liegt ein Antrag (`some`) vor: `besteht`; sonst sagt Satz 2 nichts.
    * @key p310/abs4/satz2 -/
def einvernehmung310 (antrag : Option Antragsteller310) : Ausgang :=
  if antrag.isSome then .besteht else .nichtGeregelt

/-! ## Verzicht (§ 311) und Aufschiebung nach § 45a (§ 311a) -/

/-- Ein Recht des verzichtenden Gläubigers (§ 311 Abs 1). -/
inductive Recht311 where
  /-- Die durch die Überweisung zur Einziehung erworbenen Rechte. -/
  | ueberweisungsrechte
  /-- Der vollstreckbare Anspruch. -/
  | anspruch
  /-- Das zu seinen Gunsten an der Forderung erworbene Pfandrecht. -/
  | pfandrecht
  deriving DecidableEq, Repr

/-- **§ 311 Abs 1:** Erfasst der Verzicht des Gläubigers, dem die Forderung zur Einziehung überwiesen wurde, das Recht? Die Rechte aus der Überweisung zur Einziehung: `besteht` (Befugnis, ‚kann … verzichten‘). Vollstreckbarer Anspruch und Pfandrecht bleiben ‚unbeschadet‘: `ausgeschlossen`. Ohne Überweisung zur Einziehung sagt Abs 1 nichts.
    * @key p311/abs1 -/
def verzicht311 (art : Option Art303) : Recht311 → Ausgang
  | r =>
    if art != some .zurEinziehung then .nichtGeregelt
    else match r with
      | .ueberweisungsrechte => .besteht
      | _ => .ausgeschlossen

/-- Wem gegenüber der Verzicht wirkt (§ 311 Abs 2 Satz 1; OGH RS0001065). -/
inductive Adressat311 where
  /-- Im Exekutionsverfahren allgemein. -/
  | verfahren
  /-- Gegenüber dem Drittschuldner. -/
  | drittschuldner
  deriving DecidableEq, Repr

/-- **§ 311 Abs 2 Satz 1 (je Sicht):** Ist der Verzicht am Tag wirksam? Die Verzichtleistung ‚erfolgt durch eine bezügliche Mitteilung an das Exekutionsgericht‘: nach dem **Wortlaut** ab dem Tag der Mitteilung `besteht`, davor sagt er nichts. Nach der **Rechtsprechung** (OGH RS0001065) wirkt der Verzicht erst mit der Bekanntgabe an das Gericht (davor `ausgeschlossen`), gegenüber dem Drittschuldner erst mit der gerichtlichen Verständigung (davor `ausgeschlossen`). Eine Verständigung vor der Mitteilung ist unmöglich (`none`).
    * @key p311/abs2/satz1 -/
def wirksamNach311 (s : Sicht5b) (a : Adressat311) (mitteilung verstaendigung : Option KalenderTag) (tag : KalenderTag) :
    Option Ausgang :=
  let bis (x : Option KalenderTag) : Bool := match x with
    | some d => d.val.toTag ≤ tag.val.toTag
    | none => false
  let unmoeglich : Bool := match mitteilung, verstaendigung with
    | none, some _ => true
    | some m, some v => v.val.toTag < m.val.toTag
    | _, _ => false
  if unmoeglich then none
  else some (match s with
    | .wortlaut => if bis mitteilung then .besteht else .nichtGeregelt
    | .rechtsprechung =>
      if !bis mitteilung then .ausgeschlossen
      else match a with
        | .verfahren => .besteht
        | .drittschuldner => if bis verstaendigung then .besteht else .ausgeschlossen)

/-- **§ 311 Abs 2 Satz 1 (beide Sichten):** Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p311/abs2/satz1 -/
def wirksam311 (a : Adressat311) (mitteilung verstaendigung : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match wirksamNach311 .wortlaut a mitteilung verstaendigung tag, wirksamNach311 .rechtsprechung a mitteilung verstaendigung tag with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- Wen das Exekutionsgericht vom Verzicht verständigt (§ 311 Abs 2 Satz 1). -/
inductive Person311 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der Drittschuldner. -/
  | drittschuldner
  /-- Ein übriger Pfandgläubiger. -/
  | pfandglaeubiger
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 311 Abs 2 Satz 1 (Verständigung):** Hat das Exekutionsgericht die Person vom Verzicht zu verständigen? Nach der Mitteilung (Tatsache) den Verpflichteten, den Drittschuldner und die übrigen Pfandgläubiger: `besteht`; einen anderen nennt Satz 1 nicht.
    * @key p311/abs2/satz1 -/
def verstaendigung311 (mitgeteilt : Bool) : Person311 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => if mitgeteilt then .besteht else .nichtGeregelt

/-- **§ 311 Abs 2 Satz 2:** Ist der Verzicht auf der Urkunde anzumerken? Auf den vom Gläubiger zurückzustellenden Urkunden (Tatsache), wenn er verzichtet hat: `besteht`.
    * @key p311/abs2/satz2 -/
def anmerkung311 (verzichtet zurueckzustellen : Bool) : Ausgang :=
  if verzichtet && zurueckzustellen then .besteht else .nichtGeregelt

/-- **§ 311 Abs 3:** Hat der verzichtende Gläubiger die Kosten zu tragen? Die gesamten durch die Überweisung entstandenen Kosten (Tatsache; ‚insbesondere‘ die der Einklagung, ein Beispiel): `besteht`. Andere Kosten nennt Abs 3 nicht.
    * @key p311/abs3 -/
def kosten311 (verzichtet durchUeberweisung : Bool) : Ausgang :=
  if verzichtet && durchUeberweisung then .besteht else .nichtGeregelt

/-- **§ 311a mit § 45a:** Werden bereits vollzogene Exekutionsakte unter Erhaltung des Pfandrangs aufgehoben? Bei Aufschiebung einer Exekution zur Hereinbringung einer Forderung auf wiederkehrende Leistungen (Tatsache) wegen einer Zahlungsvereinbarung: ob aufgeschoben wird, rechnet `Zahlungsvereinbarung45a.aufschiebungBeide45a` für eine Geldforderung. Aufgeschoben: `besteht`; offen: `offen`; sonst sagt § 311a nichts.
    * @key p311a/t1 -/
def aufhebung311a (wiederkehrend antragDesGlaeubigers : Bool) (zustimmung vereinbarung : Wertung) : Ausgang :=
  if !wiederkehrend then .nichtGeregelt
  else match Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung antragDesGlaeubigers zustimmung vereinbarung with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Zahlung des Drittschuldners (§§ 312 und 313) -/

/-- **§ 312 Abs 1:** Was (Cent) bleibt von der Forderung des betreibenden Gläubigers nach der Zahlung des Drittschuldners? Getilgt wird ‚bis zur Höhe des ihm nach Maßgabe seines Pfandrechtes gebührenden Betrages‘: der kleinere aus Zahlung und gebührendem Betrag. Unmöglich (`none`): eine Forderung von null Cent oder ein gebührender Betrag über der Forderung.
    * @key p312/abs1 -/
def rest312 (forderung gebuehrend gezahlt : Nat) : Option Nat :=
  if forderung = 0 || forderung < gebuehrend then none
  else some (forderung - min gezahlt gebuehrend)

/-- Wer die Einstellung nach § 312 Abs 2 beantragt. -/
inductive Antragsteller312 where
  /-- Die verpflichtete Partei. -/
  | verpflichteter
  /-- Der Drittschuldner. -/
  | drittschuldner
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 312 Abs 2:** Ist das Exekutionsverfahren einzustellen? Hat der Drittschuldner sämtliche Forderungen samt Nebengebühren getilgt (Tatsache), ‚auf Antrag der verpflichteten Partei oder des Drittschuldners‘ (notwendige Bedingung): mit Antrag `besteht`, sonst `ausgeschlossen`. Ohne vollständige Tilgung sagt Abs 2 nichts.
    * @key p312/abs2 -/
def einstellung312 (getilgt : Bool) (antrag : Option Antragsteller312) : Ausgang :=
  if !getilgt then .nichtGeregelt
  else match antrag with
    | some .verpflichteter => .besteht
    | some .drittschuldner => .besteht
    | _ => .ausgeschlossen

/-- An wen der Drittschuldner zahlt (§§ 313 bis 315). -/
inductive Einziehender314 where
  /-- Der Verwalter oder der betreibende Gläubiger (`Ueberweisung303.Einzieher303`). -/
  | einzieher (e : Einzieher303)
  /-- Ein Kurator (§ 310 Abs 4, § 314). -/
  | kurator
  deriving DecidableEq, Repr

/-- **§ 314 Abs 3:** Die Rolle, nach der sich die Bestimmungen richten: ‚Auf den Kurator sind die Bestimmungen über den Verwalter anzuwenden‘; sonst die eigene.
    * @key p314/abs3 -/
def rolle314 : Einziehender314 → Einzieher303
  | .einzieher e => e
  | .kurator => .verwalter

/-- **§ 313 Abs 1 mit § 314 Abs 3:** Wird der Drittschuldner durch die Zahlung an diesen Empfänger (nach Verhältnis der Zahlung) befreit? An den Verwalter (und den Kurator) und an den betreibenden Gläubiger, dem die Forderung zur Einziehung überwiesen wurde: `besteht`. An einen anderen (`none`) und an einen Gläubiger ohne Überweisung zur Einziehung sagt Abs 1 nichts.
    * @key p313/abs1 -/
def befreit313 (an : Option Einziehender314) (art : Option Art303) : Ausgang :=
  match an with
  | some e => if berechtigt309 (rolle314 e) art then .besteht else .nichtGeregelt
  | none => .nichtGeregelt

/-- **§ 313 Abs 1 (Umfang):** Was (Cent) bleibt von der Verbindlichkeit des Drittschuldners nach der befreienden Zahlung? ‚nach Verhältnis‘ der geleisteten Zahlung: die Verbindlichkeit weniger die Zahlung. Unmöglich (`none`): eine Verbindlichkeit von null Cent oder mehr gezahlt als geschuldet.
    * @key p313/abs1 -/
def rest313 (verbindlichkeit gezahlt : Nat) : Option Nat :=
  if verbindlichkeit = 0 || verbindlichkeit < gezahlt then none else some (verbindlichkeit - gezahlt)

/-- **§ 313 Abs 2:** Hat die erteilte Zahlungsbestätigung (Tatsache) dieselbe Wirkung wie eine vom Verpflichteten ausgestellte? Wenn sie vom Verwalter oder betreibenden Gläubiger stammt, dem gegenüber die Zahlung befreit (`befreit313`): `besteht`; sonst sagt Abs 2 nichts.
    * @key p313/abs2 -/
def bestaetigung313 (erteilt : Bool) (von : Option Einziehender314) (art : Option Art303) : Ausgang :=
  if erteilt && befreit313 von art = .besteht then .besteht else .nichtGeregelt

/-! ## Kurator (§ 314) und Verteilung (§ 315) -/

/-- **§ 314 Abs 1 mit § 323 Abs 2:** Ist auf Antrag ein Kurator zur Einziehung zu bestellen? Wenn die Überweisung nicht stattfinden kann, weil keiner der betreibenden Gläubiger die nach § 323 Abs 2 geforderte Sicherheit leistet (für die Überweisung im Gesamtbetrag über `Papiere320.zulaessig323`: `ausgeschlossen`, obwohl der Betrag passt), oder wenn die Überweisung wegen Verweigerung der Sicherheit des § 306 wieder aufgehoben werden muss (Tatsache): ‚auf Antrag‘ (notwendige Bedingung) `besteht`, ohne Antrag `ausgeschlossen`. Sonst sagt Abs 1 nichts. Unmögliche Beträge wie in `Papiere320.zulaessig323`: `none`.
    * @key p314/abs1 -/
def kurator314 (p : Papier321) (gepfaendet vollstreckbar : Nat) (sicherheit : Wertung) (aufgehoben306 antrag : Bool) :
    Option Ausgang :=
  match Papiere320.zulaessig323 p gepfaendet gepfaendet vollstreckbar sicherheit with
  | none => none
  | some x =>
    if x = .ausgeschlossen || aufgehoben306 then some (if antrag then .besteht else .ausgeschlossen)
    else if x = .offen then some (if antrag then .offen else .ausgeschlossen)
    else some .nichtGeregelt

/-- **§ 314 Abs 2:** Darf das Gericht (von Amts wegen oder auf Antrag, der Antrag ist darum keine Eingabe) einen Kurator zur Einziehung bestellen? Wird dieselbe Forderung nach Teilbeträgen verschiedenen Gläubigern (Anzahl) zur Einziehung überwiesen und einigen sie sich nicht über einen gemeinsamen Bevollmächtigten (Tatsache): Befugnis (`besteht`). Sonst sagt Abs 2 nichts.
    * @key p314/abs2 -/
def kurator314abs2 (glaeubiger : Nat) (geeinigt : Bool) : Ausgang :=
  if 2 ≤ glaeubiger && !geeinigt then .besteht else .nichtGeregelt

/-- Was § 315 Abs 2 unter ‚Exekution zur Hereinbringung von Unterhalt‘ versteht (Wortlautfrage). -/
inductive Lesart315 where
  /-- Nur gesetzlicher Unterhalt, auch wenn er auf Dritte übergegangen ist (§ 291b Abs 1 Z 1 und 2). -/
  | eng
  /-- Jede Forderung nach § 291b Abs 1 (wie der zweite Halbsatz). -/
  | wie291b
  deriving DecidableEq, Repr

/-- **§ 315 Abs 1 und Abs 2 erster Halbsatz (je Lesart):** Sind die gezahlten Beträge nach Abs 1 zu verteilen? Gezahlt an den Verwalter oder Kurator (`rolle314`): `besteht`; bei der Exekution zur Hereinbringung von Unterhalt ‚nicht anzuwenden‘ (`ausgeschlossen`). Was Unterhalt ist, je `Lesart315`: eng oder jede Forderung nach § 291b Abs 1 (`Freibetrag291a.gilt291b`). An einen Gläubiger gezahlt sagt Abs 1 nichts.
    * @key p315/abs1
    * @key p315/abs2 -/
def anwendbarNach315 (l : Lesart315) (an : Einziehender314) (a : Anspruch291b) : Ausgang :=
  let unterhalt : Bool := match l with
    | .eng => a == .unterhalt || a == .uebergegangen
    | .wie291b => Freibetrag291a.gilt291b a
  if rolle314 an != .verwalter then .nichtGeregelt
  else if unterhalt then .ausgeschlossen else .besteht

/-- **§ 315 Abs 1 und Abs 2 erster Halbsatz (beide Lesarten):** Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p315/abs1
    * @key p315/abs2 -/
def anwendbar315 (an : Einziehender314) (a : Anspruch291b) : Ausgang :=
  beide5b (anwendbarNach315 .eng an a) (anwendbarNach315 .wie291b an a)

/-- **§ 315 Abs 1 mit § 286 Abs 2:** Wie viel (Cent) erhält jeder Anspruch, und welcher Rest bleibt? Verteilt wird nach §§ 285 bis 287 (`Erloes282b.verteilung286`) die Masse aus den gezahlten Beträgen und den im Prozess gegen den Drittschuldner zugesprochenen Kosten (‚gehören zur Verteilungsmasse‘); die Kosten aus Bestellung und Tätigkeit des Verwalters oder Kurators sind ‚gleich den Kosten des Versteigerungsverfahrens vor allen anderen Forderungen‘ zu berichtigen: die Entlohnung auf der Stufe des § 286 Abs 2 Z 1, die übrigen Kosten auf der Stufe der Z 2; danach die Forderungen in Stufen nach dem Rang.
    * @key p315/abs1 -/
def verteilung315 (r : Rundung125) (gezahlt prozesskosten : Nat) (entlohnung kosten : List Nat) (forderungen : List (List Anspruch216)) :
    List (List Nat) × Nat :=
  Erloes282b.verteilung286 r (gezahlt + prozesskosten) entlohnung kosten forderungen

/-- **§ 315 Abs 2 zweiter Halbsatz mit § 303 Abs 2 Satz 2:** Hat der Verwalter (auch der Kurator, `rolle314`) den pfändbaren Betrag an den Gläubiger mit einer Forderung nach § 291b Abs 1 (`Freibetrag291a.gilt291b`) rechtzeitig gezahlt? ‚jeweils unverzüglich, längstens innerhalb von drei Tagen ab Einlangen des Betrags‘: gleicher Wortlaut wie § 303 Abs 2 Satz 2, gerechnet über `Ueberweisung303.zahlungRechtzeitig303` (beide Zählweisen der drei Tage, Verschiebung nach § 126 Abs 2 ZPO als offener Rahmen; ‚unverzüglich‘ als Wertung). Rechtzeitig `besteht`, verspätet `ausgeschlossen`, offen `offen`. Für einen anderen Zahlenden oder eine andere Forderung sagt Abs 2 nichts. Zahlung vor dem Einlangen: `none`.
    * @key p315/abs2 -/
def zahlung315 (k : Fristkalender) (von : Einziehender314) (a : Anspruch291b) (einlangen zahlung : KalenderTag)
    (unverzueglich : Wertung) : Option Ausgang :=
  match Ueberweisung303.zahlungRechtzeitig303 k einlangen zahlung unverzueglich with
  | none => none
  | some w =>
    if rolle314 von != .verwalter || !Freibetrag291a.gilt291b a then some .nichtGeregelt
    else some (match w with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-! ## Sätze -/

/-- **§ 309 Abs 1 (Beispiele):** Sachen im Vermögen: Herausgabe an Verwalter und Gläubiger mit Überweisung zur Einziehung, nicht an den Gläubiger mit Überweisung an Zahlungs statt; Anordnung auf Antrag eines Berechtigten, sonst ausgeschlossen; Geld: Wortlaut nichts, Rechtsprechung ausgeschlossen (offen). -/
theorem anordnung309_beispiele :
    herausgabe309 (.sachen true) .verwalter none = .besteht ∧
    herausgabe309 (.sachen true) .glaeubiger (some .zurEinziehung) = .besteht ∧
    herausgabe309 (.sachen true) .glaeubiger (some .anZahlungsStatt) = .nichtGeregelt ∧
    herausgabe309 (.sachen false) .verwalter none = .nichtGeregelt ∧ herausgabe309 .geld .verwalter none = .nichtGeregelt ∧
    anordnung309 (.sachen true) (some .glaeubiger) (some .zurEinziehung) = .besteht ∧
    anordnung309 (.sachen true) (some .glaeubiger) (some .anZahlungsStatt) = .ausgeschlossen ∧
    anordnung309 (.sachen true) none (some .zurEinziehung) = .ausgeschlossen ∧
    anordnung309 (.sachen false) (some .verwalter) none = .nichtGeregelt ∧
    anordnung309 .andere (some .verwalter) none = .nichtGeregelt ∧
    anordnungNach309 .wortlaut .geld (some .verwalter) none = .nichtGeregelt ∧
    anordnung309 .geld (some .verwalter) none = .offen := by decide

/-- **§ 309 (Bewilligung, Beispiele):** Hängt die Leistung von einer nicht erzwingbaren Gegenleistung ab (Geld, andere, Sachen nicht im Vermögen), weichen die Sichten ab (offen); bei Sachen im Vermögen und ohne Abhängigkeit sagen beide nichts. -/
theorem bewilligung309_beispiele :
    bewilligung309 true .andere = .offen ∧ bewilligung309 true .geld = .offen ∧
    bewilligung309 true (.sachen false) = .offen ∧ bewilligungNach309 .rechtsprechung true .geld = .ausgeschlossen ∧
    bewilligung309 true (.sachen true) = .nichtGeregelt ∧ bewilligung309 false .andere = .nichtGeregelt := by decide

/-- **§ 309 mit § 317 Abs 1 Z 1 (für alle Gegenleistungen):** Ist die Gegenleistung nach § 309 nicht zu beschaffen und die Einziehung darum schwierig, gibt § 317 Abs 1 Z 1 dem Verwalter die anderweitige Verwertung (`Verwertung317.z1_317`); nach OGH RS0001551 hätte die Exekution in demselben Fall gar nicht bewilligt werden dürfen. -/
theorem z1_317_gegen_309 (g : Gegenleistung309) (h : erzwingbar309 g = false) :
    Verwertung317.verwalter317 true (Verwertung317.z1_317 true (Wertung.ofBool (erzwingbar309 g)) .ja) = .besteht ∧
    bewilligungNach309 .rechtsprechung true g = .ausgeschlossen := by
  simp [Verwertung317.verwalter317, Verwertung317.z1_317, bewilligungNach309, h, Wertung.ofBool, Wertung.nicht,
    Wertung.und, folgeWenn]

/-- **§ 309 Abs 2 und 3 (Beispiele):** Herausgabe nach §§ 346 bis 348 bei Urteil oder beweiskräftigen Urkunden; ohne Nachweis oder ohne Anordnung sagt Abs 2 nichts; Einvernehmung vor der Entscheidung über einen Antrag. -/
theorem vollzug309_beispiele :
    vollzug309 true .urteilDrittschuldner = .besteht ∧ vollzug309 true .urteilVerpflichteter = .besteht ∧
    vollzug309 true (.urkunden .ja) = .besteht ∧ vollzug309 true (.urkunden .offen) = .offen ∧
    vollzug309 true .keiner = .nichtGeregelt ∧ vollzug309 false .urteilDrittschuldner = .nichtGeregelt ∧
    einvernehmung309 (some .glaeubiger) = .besteht ∧ einvernehmung309 none = .nichtGeregelt := by decide

/-- **§ 310 Abs 1 und 2 (Beispiele):** Streitverkündung bei bekanntem Wohnort im Inland; Beitritt von Verwalter und Mitpfandgläubiger; die Entscheidung wirkt für die Pfandgläubiger, für den Verpflichteten weichen die Sichten ab (offen). -/
theorem prozess310_beispiele :
    streitverkuendung310 (some .verwalter) false true true = .besteht ∧
    streitverkuendung310 (some .glaeubiger) true true true = .besteht ∧
    streitverkuendung310 (some .glaeubiger) false true true = .nichtGeregelt ∧
    streitverkuendung310 (some .verwalter) false true false = .nichtGeregelt ∧
    streitverkuendung310 (some .verwalter) false false true = .nichtGeregelt ∧
    streitverkuendung310 none true true true = .nichtGeregelt ∧
    beitritt310 .verwalter = .besteht ∧ beitritt310 (.glaeubiger true) = .besteht ∧
    beitritt310 (.glaeubiger false) = .nichtGeregelt ∧ beitritt310 .verpflichteter = .nichtGeregelt ∧
    wirkung310 (.glaeubiger true) = .besteht ∧ wirkung310 (.glaeubiger false) = .nichtGeregelt ∧
    wirkung310 .verpflichteter = .offen ∧ wirkungNach310 .rechtsprechung .verpflichteter = .besteht ∧
    wirkung310 .verwalter = .nichtGeregelt := by decide

/-- **§ 310 Abs 3 und 4 (Beispiele):** Haftung bei Verzögerung oder unterlassener Streitverkündung und Schaden, nicht ohne Schaden und nicht bei Überweisung an Zahlungs statt; Aufhebung und Kurator nur auf Antrag; der bestellte Verwalter wird Kurator. -/
theorem saeumig310_beispiele :
    haftung310 (some .zurEinziehung) .ja false .ja .verpflichteter = .besteht ∧
    haftung310 (some .zurEinziehung) .nein true .ja (.glaeubiger true) = .besteht ∧
    haftung310 (some .zurEinziehung) .nein false .ja .verpflichteter = .nichtGeregelt ∧
    haftung310 (some .zurEinziehung) .ja false .nein .verpflichteter = .nichtGeregelt ∧
    haftung310 (some .zurEinziehung) .ja false .ja (.glaeubiger false) = .nichtGeregelt ∧
    haftung310 (some .anZahlungsStatt) .ja false .ja .verpflichteter = .nichtGeregelt ∧
    aufhebung310 .ja (some .verpflichteter) = .besteht ∧ aufhebung310 .ja (some .nachrangigerGlaeubiger) = .besteht ∧
    aufhebung310 .ja none = .ausgeschlossen ∧ aufhebung310 .ja (some .anderer) = .ausgeschlossen ∧
    aufhebung310 .nein none = .nichtGeregelt ∧ aufhebung310 .offen none = .offen ∧
    aufhebung310 .offen (some .verwalter) = .offen ∧
    kurator310 .ja (some .verwalter) true true = .besteht ∧ kurator310 .ja (some .verwalter) true false = .ausgeschlossen ∧
    kurator310 .ja (some .verwalter) false false = .nichtGeregelt ∧ kurator310 .ja none true true = .nichtGeregelt ∧
    einvernehmung310 (some .anderer) = .besteht ∧ einvernehmung310 none = .nichtGeregelt := by decide

/-- **§ 310 Abs 3 (für alle Eingaben):** Ohne Schaden haftet der Gläubiger nach Abs 3 nie. -/
theorem haftung310_ohne_schaden (a : Option Art303) (v : Wertung) (u : Bool) (g : Geschaedigter310) :
    haftung310 a v u .nein g ≠ .besteht := by
  cases v <;> cases u <;> cases g <;> (try rename_i f; cases f) <;> cases a <;> (try rename_i x; cases x) <;> decide

/-- **§ 311 Abs 1 und 2 (Beispiele):** Der Verzicht erfasst die Rechte aus der Überweisung, nicht Anspruch und Pfandrecht. Mitteilung am 1. 12., Verständigung am 3. 12. 2026: Am 30. 11. sagt der Wortlaut nichts, nach der Rechtsprechung wirkt er nicht (offen); am 2. 12. wirkt er im Verfahren, gegenüber dem Drittschuldner weichen die Sichten ab; am 3. 12. wirkt er auch dort. Verständigung vor der Mitteilung: unmöglich. -/
theorem verzicht311_beispiele :
    verzicht311 (some .zurEinziehung) .ueberweisungsrechte = .besteht ∧
    verzicht311 (some .zurEinziehung) .anspruch = .ausgeschlossen ∧
    verzicht311 (some .zurEinziehung) .pfandrecht = .ausgeschlossen ∧
    verzicht311 (some .anZahlungsStatt) .ueberweisungsrechte = .nichtGeregelt ∧
    wirksam311 .verfahren (some (kt 2026 12 1)) (some (kt 2026 12 3)) (kt 2026 11 30) = some .offen ∧
    wirksam311 .verfahren (some (kt 2026 12 1)) (some (kt 2026 12 3)) (kt 2026 12 2) = some .besteht ∧
    wirksam311 .drittschuldner (some (kt 2026 12 1)) (some (kt 2026 12 3)) (kt 2026 12 2) = some .offen ∧
    wirksamNach311 .rechtsprechung .drittschuldner (some (kt 2026 12 1)) (some (kt 2026 12 3)) (kt 2026 12 2) =
      some .ausgeschlossen ∧
    wirksam311 .drittschuldner (some (kt 2026 12 1)) (some (kt 2026 12 3)) (kt 2026 12 3) = some .besteht ∧
    wirksam311 .drittschuldner (some (kt 2026 12 1)) (some (kt 2026 12 1)) (kt 2026 12 1) = some .besteht ∧
    wirksam311 .drittschuldner (some (kt 2026 12 1)) none (kt 2026 12 5) = some .offen ∧
    wirksam311 .verfahren none none (kt 2026 12 5) = some .offen ∧
    wirksam311 .verfahren (some (kt 2026 12 3)) (some (kt 2026 12 1)) (kt 2026 12 5) = none ∧
    wirksam311 .verfahren none (some (kt 2026 12 1)) (kt 2026 12 5) = none := by decide

/-- **§ 311 (Beispiele):** Verständigung von Verpflichtetem, Drittschuldner und Pfandgläubigern nach der Mitteilung; Anmerkung auf zurückzustellenden Urkunden; Kosten der Überweisung trägt der Verzichtende. Der Verzicht ist kein Grund der anderweitigen Verwertung nach § 317 Abs 1 Z 3. -/
theorem folgen311_beispiele :
    verstaendigung311 true .drittschuldner = .besteht ∧ verstaendigung311 true .pfandglaeubiger = .besteht ∧
    verstaendigung311 true .verpflichteter = .besteht ∧
    verstaendigung311 true .anderer = .nichtGeregelt ∧ verstaendigung311 false .verpflichteter = .nichtGeregelt ∧
    anmerkung311 true true = .besteht ∧ anmerkung311 true false = .nichtGeregelt ∧ anmerkung311 false true = .nichtGeregelt ∧
    kosten311 true true = .besteht ∧ kosten311 true false = .nichtGeregelt ∧ kosten311 false true = .nichtGeregelt ∧
    Verwertung317.z3_317 true (some .verzicht) = .nein := by decide

/-- **§ 311 Abs 1 mit § 320 Abs 6 (für alle Gegenstände):** Verzichtet der Gläubiger, dem eine bücherlich sichergestellte Forderung ohne Verwalter zur Einziehung überwiesen ist, auf die Rechte aus der Überweisung, ist die Anmerkung der Überweisung von Amts wegen zu löschen (`Papiere320.loeschung320`). -/
theorem verzicht311_loeschung320 (g : Option Zwangsverwaltung97.Gegenstand97) (h : Papiere320.liegenschaft320 g = .ja) :
    verzicht311 (some .zurEinziehung) .ueberweisungsrechte = .besteht ∧
    Papiere320.loeschung320 g false (some .zurEinziehung) (some .glaeubiger) = .besteht := by
  simp [verzicht311, Papiere320.loeschung320, Papiere320.nurBuecherlich320, h]

/-- **§ 311a mit § 45a (Beispiele):** Wird die Exekution wegen wiederkehrender Leistungen nach § 45a aufgeschoben, sind die Akte aufzuheben, der Rang bleibt; ohne wiederkehrende Leistungen sagt § 311a nichts. -/
theorem aufhebung311a_beispiele :
    aufhebung311a true true .nein .ja = .besteht ∧ aufhebung311a true false .ja .ja = .besteht ∧
    aufhebung311a false true .ja .ja = .nichtGeregelt ∧
    aufhebung311a true false .nein .ja = .nichtGeregelt ∧ aufhebung311a true false .offen .ja = .offen := by decide

/-- **§ 312 (Beispiele, Cent):** Forderung 100.000, gebührend 80.000: Zahlung 50.000 lässt 50.000, Zahlung 90.000 tilgt nur 80.000; gebührend über der Forderung: unmöglich. Einstellung nach voller Tilgung auf Antrag von Verpflichtetem oder Drittschuldner. -/
theorem zahlung312_beispiele :
    rest312 100000 80000 50000 = some 50000 ∧ rest312 100000 80000 90000 = some 20000 ∧
    rest312 100000 100000 100000 = some 0 ∧
    rest312 100000 120000 50000 = none ∧ rest312 0 0 0 = none ∧
    einstellung312 true (some .verpflichteter) = .besteht ∧ einstellung312 true (some .drittschuldner) = .besteht ∧
    einstellung312 true (some .anderer) = .ausgeschlossen ∧ einstellung312 true none = .ausgeschlossen ∧
    einstellung312 false (some .verpflichteter) = .nichtGeregelt := by decide

/-- **§ 312 Abs 1 (für alle Beträge):** Die Tilgung übersteigt nie den gebührenden Betrag, und der Rest nie die Forderung. -/
theorem rest312_grenzen (f g z r : Nat) (h : rest312 f g z = some r) : f - g ≤ r ∧ r ≤ f := by
  unfold rest312 at h
  split at h
  · simp at h
  · simp at h; omega

/-- **§ 312 Abs 1 mit § 283 Abs 3 (für alle Beträge):** Zahlt der Drittschuldner höchstens den gebührenden Betrag, rechnet § 312 Abs 1 wie die Ausfolgung des Erlöses als Zahlung des Verpflichteten (`Erloes282b.tilgung283`). -/
theorem rest312_wie283 (f g z : Nat) (hf : 0 < f) (hg : g ≤ f) (hz : z ≤ g) :
    rest312 f g z = Erloes282b.tilgung283 f z := by
  have h1 : ¬ f < g := by omega
  have h2 : ¬ f < z := by omega
  have h3 : f ≠ 0 := by omega
  simp [rest312, Erloes282b.tilgung283, h1, h2, h3, Nat.min_eq_left hz]

/-- **§ 313 und § 314 Abs 3 (Beispiele):** Zahlung an Verwalter, Kurator oder Gläubiger mit Überweisung zur Einziehung befreit nach Verhältnis; an einen Gläubiger ohne solche Überweisung oder einen anderen sagt § 313 nichts; Bestätigung wirkt wie die des Verpflichteten. -/
theorem zahlung313_beispiele :
    befreit313 (some .kurator) none = .besteht ∧ befreit313 (some (.einzieher .verwalter)) none = .besteht ∧
    befreit313 (some (.einzieher .glaeubiger)) (some .zurEinziehung) = .besteht ∧
    befreit313 (some (.einzieher .glaeubiger)) (some .anZahlungsStatt) = .nichtGeregelt ∧
    befreit313 none (some .zurEinziehung) = .nichtGeregelt ∧
    rest313 100000 30000 = some 70000 ∧ rest313 100000 100000 = some 0 ∧ rest313 100000 100001 = none ∧
    rest313 0 0 = none ∧
    bestaetigung313 true (some .kurator) none = .besteht ∧ bestaetigung313 false (some .kurator) none = .nichtGeregelt ∧
    bestaetigung313 true (some (.einzieher .glaeubiger)) none = .nichtGeregelt := by decide

/-- **§ 314 (Beispiele, Cent):** Gepfändet 100.000, vollstreckbar 50.000: ohne Sicherheit Kurator auf Antrag, ohne Antrag ausgeschlossen; mit Sicherheit nichts; Aufhebung nach § 306 genügt auch; bei voller Deckung durch den vollstreckbaren Betrag nichts. Teilbeträge an zwei Gläubiger ohne Einigung: Kurator möglich. -/
theorem kurator314_beispiele :
    kurator314 .indossabel 100000 50000 .nein false true = some .besteht ∧
    kurator314 .indossabel 100000 50000 .nein false false = some .ausgeschlossen ∧
    kurator314 .indossabel 100000 50000 .ja false true = some .nichtGeregelt ∧
    kurator314 .indossabel 100000 50000 .offen false true = some .offen ∧
    kurator314 .indossabel 100000 50000 .offen false false = some .ausgeschlossen ∧
    kurator314 .indossabel 100000 100000 .nein false true = some .nichtGeregelt ∧
    kurator314 .indossabel 100000 100000 .nein true true = some .besteht ∧
    kurator314 .indossabel 0 50000 .nein false true = none ∧
    kurator314abs2 2 false = .besteht ∧ kurator314abs2 2 true = .nichtGeregelt ∧ kurator314abs2 1 false = .nichtGeregelt := by
  decide

/-- **§ 315 Abs 1 und 2 (Lesarten):** Beim Kurator: Ersatz nach § 1042 ABGB weicht ab (offen); gesetzlicher Unterhalt: keine Verteilung nach Abs 1; sonstige Forderung: Verteilung; an einen Gläubiger gezahlt sagt § 315 nichts. -/
theorem anwendbar315_lesarten :
    anwendbar315 .kurator .ersatz1042 = .offen ∧ anwendbarNach315 .eng .kurator .ersatz1042 = .besteht ∧
    anwendbar315 .kurator (.kosten true) = .offen ∧
    anwendbar315 (.einzieher .verwalter) .unterhalt = .ausgeschlossen ∧
    anwendbar315 .kurator .uebergegangen = .ausgeschlossen ∧
    anwendbar315 .kurator .sonstige = .besteht ∧ anwendbar315 (.einzieher .glaeubiger) .sonstige = .nichtGeregelt := by
  decide

/-- **§ 315 Abs 1 (für alle Eingaben):** Die Zuweisungen samt Rest übersteigen nie die Summe aus gezahlten Beträgen und zugesprochenen Prozesskosten (über `Erloes282b.verteilung286_hoechstens`). -/
theorem verteilung315_hoechstens (r : Rundung125) (gezahlt prozesskosten : Nat) (e k : List Nat) (f : List (List Anspruch216)) :
    ((verteilung315 r gezahlt prozesskosten e k f).1.map List.sum).sum + (verteilung315 r gezahlt prozesskosten e k f).2 ≤
      gezahlt + prozesskosten :=
  (Erloes282b.verteilung286_hoechstens r (gezahlt + prozesskosten) e k f).1

/-- **§ 315 Abs 1 (Beispiel, Cent):** Gezahlt 90.000 und 10.000 Prozesskosten; Entlohnung 5.000, Kosten 3.000, dann zwei Forderungen gleichen Rangs zu 80.000 und 40.000: Entlohnung und Kosten ganz, die Forderungen nach dem Verhältnis (abgerundet); kein Rest. -/
theorem verteilung315_beispiel :
    verteilung315 .abwaerts 90000 10000 [5000] [3000] [[⟨0, 80000⟩, ⟨0, 40000⟩]] = ([[5000], [3000], [61333, 30666]], 0) := by
  decide

/-- **§ 315 Abs 2 mit § 303 Abs 2 Satz 2 (Feiertag):** Betrag eingelangt am Samstag, 5. 12. 2026. Drei Tage ohne den Einlangenstag enden am 8. 12. (Feiertag; Verschiebung auf den 9. 12. offen), mit ihm am Montag, 7. 12. Zahlung am 7. 12.: rechtzeitig; am 8. und 9. 12.: offen; am 10. 12.: verspätet. Für eine sonstige Forderung oder einen Gläubiger sagt Abs 2 nichts; Zahlung vor dem Einlangen: unmöglich. -/
theorem zahlung315_feiertag :
    zahlung315 argKalender .kurator .unterhalt (kt 2026 12 5) (kt 2026 12 7) .ja = some .besteht ∧
    zahlung315 argKalender .kurator .unterhalt (kt 2026 12 5) (kt 2026 12 8) .ja = some .offen ∧
    zahlung315 argKalender (.einzieher .verwalter) .unterhalt (kt 2026 12 5) (kt 2026 12 9) .ja = some .offen ∧
    zahlung315 argKalender (.einzieher .verwalter) .unterhalt (kt 2026 12 5) (kt 2026 12 10) .ja = some .ausgeschlossen ∧
    zahlung315 argKalender (.einzieher .verwalter) .unterhalt (kt 2026 12 5) (kt 2026 12 7) .nein = some .ausgeschlossen ∧
    zahlung315 argKalender (.einzieher .verwalter) .sonstige (kt 2026 12 5) (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    zahlung315 argKalender (.einzieher .glaeubiger) .unterhalt (kt 2026 12 5) (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    zahlung315 argKalender .kurator .unterhalt (kt 2026 12 5) (kt 2026 12 4) .ja = none := by decide +kernel

end AustrianLawLean.EO.Zahlung309
