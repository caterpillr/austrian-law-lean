import AustrianLawLean.EO.Uebergang497
import AustrianLawLean.EO.Einwendungen35


/-!
# Einstellung und Einschränkung der Exekution (§§ 39, 40, 41, 41a EO)

Das Modul erfasst die Einstellungsgründe des § 39 Abs 1 (je Ziffer ein Konstruktor von `Grund39`, mit den Tatsachen in `Fall39`), die Einstellung nur auf Antrag in den Fällen der Z 1, 6 und 7 und von Amts wegen sonst, die Einvernehmung, die Zustellung, die Verbindung mit der Klage gegen den Titel und mit dem Antrag auf Aufhebung der Bestätigung (§ 39 Abs 2 bis 4), den Kostenersatz (Abs 5), die Einstellung auf Antrag ohne Klage nach § 40 (Befriedigung, Stundung, Verzicht; Einvernehmung, unbedenkliche Urkunden, Verweisung auf den Rechtsweg), die Einschränkung statt Einstellung und wegen Überdeckung (§ 41) und die Feststellung der Beendigung (§ 41a). Die Sichten rechnen über `Zustaendigkeit5b.Sicht5b`; die Wahlschuld über `Bewilligung7.wahlrecht12`, die Gemeinde über `Bewilligung7.Erklaerung15`, die Verbindung über `Bewilligung7.verbindung7`, der Zeitpunkt des § 40 über `Einwendungen35.nachStichtag35`, der Verzicht über `Einwendungen35.verzichtBeide35`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 39 (`NOR40237069`), § 40 (`NOR40233552`), § 41 (`NOR40233553`), § 41a (`NOR40214113`).

Frühere Fassung (Geltung bis 31. Juli 2017 nach RIS, abgefragt mit diesem Stichtag): § 40 (`NOR12020962`) hatte den Abs 1 Satz 4 nicht, sonst lautete er bis auf die Schreibung wie heute. Zum Übergang § 499 Abs 1 (`NOR40233962`, in `Uebergang497`).

Zitate:
* **§ 39 EO:**
  * § 39 Abs 1 Satz 1: „Außer den in den §§ 35, 36 und 37 angeführten Fällen ist die Exekution unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte einzustellen:“
  * § 39 Abs 1 Z 1: „wenn der ihr zugrunde liegende Exekutionstitel durch rechtskräftige Entscheidung für ungültig erkannt, aufgehoben oder sonst für unwirksam erklärt wurde;“
  * § 39 Abs 1 Z 2: „wenn die Exekution auf Sachen, Rechte oder Forderungen geführt wird, die nach den geltenden Vorschriften der Exekution überhaupt oder einer abgesonderten Exekutionsführung entzogen sind;“
  * § 39 Abs 1 Z 3: „wenn die Exekution auf Grund von Urteilen oder Vergleichen, die gemäß § 2 der ZPO ohne Mitwirkung eines gesetzlichen Vertreters zustande gekommen sind, auf solches Vermögen eines Minderjährigen geführt wird, auf das sich seine freie Verfügung nicht erstreckt;“
  * § 39 Abs 1 Z 4: „wenn die Exekution gegen eine Gemeinde oder eine als öffentlich und gemeinnützig erklärte Anstalt gemäß § 15 für unzulässig erklärt wurde;“
  * § 39 Abs 1 Z 5: „wenn die Exekution aus anderen Gründen durch rechtskräftige Entscheidung für unzulässig erklärt wurde;“
  * § 39 Abs 1 Z 6: „wenn der Gläubiger das Exekutionsbegehren zurückgezogen hat, wenn er auf den Vollzug der bewilligten Exekution überhaupt oder für eine einstweilen noch nicht abgelaufene Frist verzichtet hat, oder wenn er von der Fortsetzung des Exekutionsverfahrens abgestanden ist;“
  * § 39 Abs 1 Z 7: „wenn der Verpflichtete im Falle des § 12 nach Bewilligung der Exekution in Ausübung seines Wahlrechtes eine andere als diejenige Leistung bewirkt hat, auf welche die Exekution gerichtet ist;“
  * § 39 Abs 1 Z 8: „wenn sich nicht erwarten lässt, dass die Fortsetzung oder Durchführung der Exekution einen die Kosten dieser Exekution übersteigenden Ertrag ergeben wird;“
  * § 39 Abs 1 Z 9: „wenn die erteilte Bestätigung der Vollstreckbarkeit rechtskräftig aufgehoben wurde;“
  * § 39 Abs 1 Z 10: „wenn die Exekution nicht durch einen Exekutionstitel gedeckt ist oder diesem die Bestätigung der Vollstreckbarkeit fehlt;“
  * § 39 Abs 1 Z 11: „wenn die Vollstreckbarerklärung eines ausländischen Exekutionstitels rechtskräftig aufgehoben wurde.“
  * § 39 Abs 2 Satz 1: „In den unter Abs. 1 Z 1, 6 und 7 angegebenen Fällen erfolgt die Einstellung nur auf Antrag, sonst kann sie auch von amtswegen erfolgen; der Einstellung von amtswegen hat jedoch in den unter Abs. 1 Z 2 und 3 angegebenen Fällen, sofern nicht schon eine rechtskräftige Entscheidung über die Unzulässigkeit der Exekutionsführung vorliegt, eine Einvernehmung der Parteien vorauszugehen.“
  * § 39 Abs 2 Satz 2: „Wenn auf Geldforderungen Exekution geführt wird, gilt die dem Exekutionsgericht erstattete Anzeige des Drittschuldners über die Unzulässigkeit der Exekutionsführung (§ 294 Abs. 4) als Antrag auf Einstellung der Exekution.“
  * § 39 Abs 2 Satz 3: „Im Falle der Einstellung nach Abs. 1 Abs. 1 Z 6 kann die Zustellung des Einstellungsbeschlusses an den Antragsteller unterbleiben.“
  * § 39 Abs 3: „Wird auf Ungültig- oder Unwirksamerklärung oder auf Aufhebung des Exekutionstitels geklagt, so kann der Antrag auf Einstellung der Exekution mit der Klage verbunden werden.“
  * § 39 Abs 4 Satz 1: „Die Anträge auf Aufhebung der Bestätigung der Vollstreckbarkeit und auf Einstellung der Exekution nach Abs. 1 Z 9 können miteinander verbunden werden.“
  * § 39 Abs 4 Satz 2: „Ist das Gericht, bei dem die Anträge eingebracht wurden, nur für einen Antrag zuständig, so hat es den anderen Antrag an das dafür zuständige Gericht weiterzuleiten.“
  * § 39 Abs 5: „Wird das Exekutionsverfahren auf Antrag des Verpflichteten eingestellt, so gebührt dem betreibenden Gläubiger für seine Äußerung zu diesem Antrag kein Kostenersatz.“
* **§ 40 EO:**
  * § 40 Abs 1 Satz 1: „Wenn der betreibende Gläubiger nach Entstehung des Exekutionstitels oder bei gerichtlichen Entscheidungen nach dem im § 35 Abs. 1, angegebenen Zeitpunkte befriedigt wurde, Stundung bewilligt oder auf die Einleitung der Exekution überhaupt oder für eine einstweilen noch nicht abgelaufene Frist verzichtet hat, so kann der Verpflichtete, ohne vorläufig gemäß §§ 35 oder 36 Klage zu erheben, die Einstellung der Exekution in Antrag bringen.“
  * § 40 Abs 1 Satz 2: „Der Entscheidung über den Antrag hat eine Einvernehmung des betreibenden Gläubigers voranzugehen.“
  * § 40 Abs 1 Satz 3: „Wird die Befriedigung oder Erklärung des betreibenden Gläubigers durch unbedenkliche Urkunden dargetan, so kann von seiner Einvernehmung abgesehen werden.“
  * § 40 Abs 1 Satz 4: „Für eine Stundungsentscheidung einer Behörde gilt § 45a Abs. 2.“
  * § 40 Abs 2: „Erscheint die Entscheidung nach den Ergebnissen dieser Einvernehmung von der Ermittlung und Feststellung streitiger Tatumstände abhängig, so ist der Verpflichtete mit seinen Einwendungen auf den Rechtsweg zu verweisen.“
* **§ 41 EO:**
  * § 41 Abs 1: „Treten die in den §§ 35 bis 37, 39 und 40 bezeichneten Einstellungsgründe nur hinsichtlich einzelner der in Exekution gezogenen Gegenstände oder eines Teiles des vollstreckbaren Anspruches ein, so hat statt der Einstellung eine verhältnismäßige Einschränkung der Exekution stattzufinden.“
  * § 41 Abs 2 Satz 1: „Außerdem ist die Exekution einzuschränken, wenn sie in größerem Umfange vollzogen wurde, als zur Erzielung vollständiger Befriedigung des Gläubigers notwendig ist.“
  * § 41 Abs 2 Satz 2: „Der Entscheidung über einen darauf gerichteten Antrag hat eine Einvernehmung des betreibenden Gläubigers voranzugehen.“
* **§ 41a EO:**
  * § 41a Satz 1: „Das Gericht hat auf Antrag die Beendigung eines Exekutionsverfahrens wegen Geldforderungen mit Beschluss festzustellen, wenn sämtliche Forderungen samt Nebengebühren, zu deren Hereinbringung das Exekutionsverfahren geführt wurde, in diesem Verfahren getilgt worden sind.“
  * § 41a Satz 2: „Ein Rechtsmittel gegen diese Entscheidung ist unzulässig; sie kann jedoch jederzeit auf Antrag abgeändert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 39 (199 Treffer), § 40 (47 Treffer), § 41 (25 Treffer), § 41a (1 Treffer, gelesen). Zu §§ 39, 40 und 41 sind nur die ersten zehn Treffer gelesen, die übrigen nicht (189, 37 und 15). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 39, OGH **RS0001245** (`ECLI:AT:OGH0002:1980:RS0001245`, 3Ob74/80; 3Ob12/87; 3Ob1086/91; 3Ob72/98d; 3Ob233/00m; 3Ob78/02w; 3Ob96/13h; 3Ob206/15p; 4Ob29/16t; 3Ob87/26d; 3Ob124/26w; 2026-09-29): »Eine Beendigung der Exekution liegt dann vor, wenn die Exekution durch Vollzugsmaßnahmen zum vollen Erfolg geführt hat.« Einordnung: Wann eine Exekution beendet ist; die Beendigung ist Eingabe (Wertung, ob die Exekution beendet ist, in `Einwendungen35.anhaengig35`). Für § 39 nicht modelliert.
* § 39, OGH **RS0001098** (`ECLI:AT:OGH0002:1987:RS0001098`, 3Ob12/87; 3Ob233/00m; 3Ob96/13h; 3Ob206/15p; 3Ob87/26d; 2026-06-23): »Eine Forderungsexekution ist nicht schon beendet, wenn der Drittschuldner die gepfändete Forderung gemäß den §§ 307 EO, 1425 ABGB gerichtlich erlegt hat, sondern erst dann, wenn dieser Erlagsbetrag der betreibenden Partei ausgefolgt wurde.« Einordnung: Beendigung der Forderungsexekution erst mit Ausfolgung des Erlags; für die Feststellung nach § 41a ist die Tilgung Eingabe (`beendigung41a`). Nicht modelliert.
* § 39, OGH **RS0001493** (`ECLI:AT:OGH0002:1966:RS0001493`, 3Ob135/66; 3Ob96/26b; 2026-06-23): »Nach Beginn der Versteigerung ist auch eine Einstellung der Exektution nach § 39 Abs 1 Z 6 EO nicht mehr zulässig.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `einstellung39` mit `Fall39.z6` (Beginn der Versteigerung).
* § 39, OGH **RS0106417** (`ECLI:AT:OGH0002:1996:RS0106417`, 3Ob2155/96z; 3Ob87/26d; 2026-06-23): »Bei Forderungsabtretung geht die Exekution ins Leere. Der Zessionar der gepfändeten Geldforderung hat keine Beteiligtenstellung im Exekutionsverfahren und damit keine Legitimation zum Antrag auf Einstellung der Exekution.« Einordnung: Der Zessionar ist nicht antragsberechtigt (siehe Spannungen); gerechnet in `antrag39` mit `Anstoss39.zessionar`.
* § 39, OGH **RS0001079** (`ECLI:AT:OGH0002:1973:RS0001079`, 6Ob207/72; 3Ob25/13t; 3Ob143/14x; 3Ob116/25t; 5Ob196/25x; 2026-04-14): »Mit der Leistung des Kostenvorschusses ist der gem § 353 Abs 1 EO durchzusetzende Anspruch durch den Verpflichteten nicht erfüllt. Die vom Verpflichteten gem §§ 353 Abs 2 EO vorgeschossenen Kosten stellen vielmehr einen zur Durchführung der Exekution erforderlichen Aufwand dar, sie gehören zu den notwendigen Kosten der Zwangsvollstreckung und sind daher Exekutionskosten, welche vorauszuzahlen sind.« Einordnung: Kostenvorschuss nach § 353; § 353 steht in `Handlung353`; hier nicht modelliert.
* § 39, OGH **RS0001249** (`ECLI:AT:OGH0002:1983:RS0001249`, 3Ob99/83; 3Ob52/86; 3Ob180/88; 3Ob41/94; 3Ob14/95; 3Ob188/97m; 3Ob28/99k; 3Ob88/04v; 3Ob101/04f; 3Ob148/05v; 3Ob217/05s; 3Ob16/06h; 3Ob225/07w; 3Ob95/23a; 3Ob13/25w; 2025-05-28): »Dass das gepfändete Recht verwertbar ist, muss im Exekutionsantrag weder bewiesen noch bescheinigt werden. Nur wenn sich schon aus dem Exekutionsantrag ergibt, dass es sich um ein nicht pfändbares Recht handelt, ist der Exekutionsantrag abzuweisen. Stellt sich erst im Laufe des Verfahrens heraus, dass eine Verwertung des gepfändeten Rechtes aus rechtlichen oder tatsächlichen Gründen nicht möglich ist, so ist das Verfahren je nach der Lage nach § 39 Abs 1 Z 2 und Z 8 EO einzustellen.« Einordnung: Bestätigt die Einstellung nach Z 2 und Z 8, wenn die Verwertung im Verfahren unmöglich wird; ob das so ist, ist Wertung der Eingabe (`Fall39.z2`, `Fall39.z8`).
* § 39, OGH **RS0106938** (`ECLI:AT:OGH0002:1996:RS0106938`, 3Ob98/95; 3Ob2231/96a; 3Ob100/99y; 3Ob41/02d; 3Ob172/07a; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Das Vollstreckungsinteresse des betreibenden Gläubigers ist Exekutionsvoraussetzung. Es fehlt nicht schon dann, wenn der Drittschuldner im Ausland wohnhaft ist oder dort seinen Sitz hat.« Einordnung: Vollstreckungsinteresse als Exekutionsvoraussetzung; nicht modelliert.
* § 39, OGH **RS0000327** (`ECLI:AT:OGH0002:1972:RS0000327`, 3Ob141/71; 3Ob50/73; 3Ob4/74; 3Ob131/75; 3Ob111/76; 3Ob102/90; 3Ob292/05w; 3Ob220/07k; 3Ob135/08m; 3Ob165/12d; 3Ob61/19w; 3Ob211/23k; 2024-01-31): »Ein Verstoß bei der Bewilligung der Exekution gegen § 7 Abs 1 EO kann nur durch Rekurs oder durch einen Einstellungsantrag bekämpft werden, nicht aber durch Klage nach § 36 EO.« Einordnung: Ein Verstoß gegen § 7 Abs 1 ist mit Rekurs oder Einstellungsantrag (Z 10, `Fall39.z10`) geltend zu machen, nicht mit Klage nach § 36 (`Einwendungen35.klage36`, siehe die Spannungen dort).
* § 39, OGH **RS0001889** (`ECLI:AT:OGH0002:1963:RS0001889`, 3Ob48/63; 6Ob72/64; 3Ob61/72; 3Ob38/78 (3Ob39/78); 3Ob127/80; 3Ob305/00z; 3Ob89/09y; 3Ob130/23y; 2023-07-19): »Eine Oppositionsklage nach § 35 EO setzt einen gültigen Titel und den gänzlichen oder teilweisen Wegfall des Anspruches aus diesem Titel wegen nachträglich eingetretener Tatsachen voraus. Niemals kann das rechtsunwirksame Zustandekommen des Titels Gegenstand eines Oppositionsstreites sein. Die Prüfung dieser Frage ist auf Grund einer der im § 39 Z 1 EO erwähnten Klagen möglich, die jederzeit auch nach Exekutionsbewilligung erhoben werden können (SZ 26/105). Neben der Klage nach § 39 EO ist eine Klage nach § 36 EO dann zulässig, wenn eine Kündigung vor einem vereinbarten Zeitpunkt überreicht wird, weil damit zugleich behauptet wird, das die beklagte Partei für diesen Zeitraum auch auf die Durchführung der Exekution verzichtet hat.« Einordnung: Ein Mangel beim Zustandekommen des Titels ist kein Oppositionsgrund (`Einwendungen35.einwendung35`); für § 39 nicht modelliert.
* § 39, OGH **RS0036055** (`ECLI:AT:OGH0002:1994:RS0036055`, 3Ob35/93; 3Ob28/99k; 3Ob95/23a; 2023-06-21): »Die bloße Behauptung des Verpflichteten, ihm stünde das gepfändete Recht nicht zu, kann nicht zur Einstellung nach § 39 Abs 1 Z 8 EO führen.« Einordnung: Ob ein Ertrag zu erwarten ist, ist Eingabe (`Fall39.z8`); die bloße Behauptung des Verpflichteten ändert sie nicht.
* § 40, OGH **RS0106431** (`ECLI:AT:OGH0002:1996:RS0106431`, 3Ob88/95; 5Ob163/01h; 5Ob244/02x; 3Ob163/06a; 3Ob95/10g; 3Ob94/10k; 3Ob35/12m; 3Ob215/16p; 3Ob197/24b; 3Ob132/25w; 2025-11-26): »Eine unvertretbare Handlung, die zu erbringen dem Verpflichteten unmöglich ist, ist unerzwingbar. Die Unmöglichkeit ist ein Grund zur amtswegigen oder auf Antrag zu erfolgenden Einstellung selbst dann, wenn sie im Titelverfahren hätte eingewendet werden können.« Einordnung: Unmöglichkeit einer unvertretbaren Handlung (§ 354); § 354 steht in `Handlung353`; hier nicht modelliert.
* § 40, OGH **RS0001391** (`ECLI:AT:OGH0002:1974:RS0001391`, 3Ob77/74; 3Ob131/80; 3Ob16/84; 3Ob85/84; 3Ob71/90; 5Ob140/10i; 3Ob207/11d; 6Ob5/13y; 2Ob178/13k; 4Ob166/14m; 2Ob75/17v; 2Ob124/21f; 3Ob170/22d; 2022-11-17): »Unbedenkliche Urkunden sind nicht solche, die frei von besonderen, ihre Glaubwürdigkeit beeinträchtigenden Mängeln sind (§ 27 GBG), es muss sich vielmehr um Schriftstücke handeln, denen eine besondere Glaubwürdigkeit zukommt, wie etwa Postaufgabescheine, gerichtliche Entscheidungen usw.« Einordnung: Was eine unbedenkliche Urkunde ist; Wertung der Eingabe von `einvernehmung40`.
* § 40, OGH **RS0001395** (`ECLI:AT:OGH0002:1984:RS0001395`, 3Ob16/84; 5Ob140/10i; 2Ob124/21f; 2021-10-21): »Sollen private Urkunden als unbedenklich angesehen werden, wird in der Regel erforderlich sein, daß sie nicht nur frei von ihre Glaubwürdigkeit beeinträchtigenden Mängeln, wie etwa Radierungen, Ausbesserungen und dergleichen sind, sondern daß auch Zweifel darüber, daß die auf der Urkunde bekundeten Erklärungen von der betreibenden Partei (oder ihrem Vertreter) stammen und von ihr gefertigt sind, nicht bestehen.« Einordnung: Unbedenklichkeit privater Urkunden; Wertung der Eingabe von `einvernehmung40`.
* § 40, LG Salzburg **RSA0000056** (`ECLI:AT:LG00569:2021:RSA0000056`, 22R93/21m; 2021-04-27; Gericht zweiter Instanz, nicht bindend): »Der Einwand des Verpflichteten, dass die betriebene Forderung verjährt sei, kann nicht als Oppositionsgesuch (§ 40 EO) gewertet werden und stellt auch keinen Grund für eine amtswegige Einstellung oder Einschränkung des Exekutionsverfahrens dar.« Einordnung: Verjährung ist kein Grund nach § 40 (siehe Spannungen); gerechnet in `grund40` und `einstellung40` mit `Grund40.verjaehrung`.
* § 40, OGH **RS0133102** (`ECLI:AT:OGH0002:2020:RS0133102`, 3Ob22/20m; 2020-04-08): »Die auf § 149 IO gestützte Behauptung, das Zwangspfandrecht sei zu löschen, weil die Sachhaftung des Verpflichteten für die betriebene Forderung wegen eines vorrangigen Pfandrechts im Wert der Liegenschaft überhaupt keine Deckung finde, kann nicht mit Einstellungsantrag, sondern mit Oppositionsklage geltend gemacht werden.« Einordnung: Ein Grund nach § 149 IO ist mit Oppositionsklage geltend zu machen; im Modell ein anderer Grund (`Grund40.anderer`: § 40 sagt nichts). Nicht eigens modelliert.
* § 40, OGH **RS0001126** (`ECLI:AT:OGH0002:1958:RS0001126`, 3Ob170/58; 3Ob171/58; 3Ob167/02h; 3Ob77/11m; 3Ob63/19i; 2019-06-26): »Ein nach Entstehung des Exekutionstitels gegen einen persönlich haftenden Gesellschafter einer OHG gerichtlich bestätigter Ausgleich im Ausgleichsverfahren der OHG kann im Exekutionsverfahren gegen den Gesellschafter nicht nach § 40 EO, sondern nur im Wege der Klage nach § 35 EO geltend gemacht werden.« Einordnung: Ein Ausgleich der Gesellschaft ist kein Grund nach § 40 (siehe Spannungen); gerechnet in `einstellung40` mit `Grund40.ausgleichDerGesellschaft`.
* § 40, OGH **RS0125467** (`ECLI:AT:OGH0002:2009:RS0125467`, 3Ob178/09m; 3Ob143/14x; 3Ob12/16k; 2016-02-17): »Erst mit vollständiger und mängelfreier Vornahme der geschuldeten Handlung ist der Anspruch des betreibenden Gläubigers auf Erwirkung einer vertretbaren Handlung erfüllt. Solange eine solche vollständige und mängelfreie Vornahme nicht erfolgt ist, kann sich der Betreibende (entgegen der E 6 Ob 207/72 = SZ 46/1) weiterhin im fortzusetzenden Exekutionsverfahren nach § 353 EO auf diesen Titel stützen.« Einordnung: Erfüllung bei vertretbaren Handlungen (§ 353); nicht modelliert.
* § 40, OGH **RS0127555** (`ECLI:AT:OGH0002:2011:RS0127555`, 3Ob215/11f; 3Ob247/13i; 2014-02-19): »Das Fehlen eines Beschlusses des Konkursgerichts nach § 197 Abs 2 KO ist ein Exekutionshindernis. Wenn der Exekutionstitel aus der Zeit nach Konkurseröffnung und sogar nach Konkursaufhebung stammt, kann der Verpflichtete gemäß § 197 Abs 3 KO die Einstellung des Exekutionsverfahrens beantragen und zwar erfolgreich mit einem Einstellungsgesuch (vgl § 40 EO), wenn er die Konkursgläubigereigenschaft des betreibenden Gläubigers behauptet und urkundlich nachweisen kann oder der betreibende Gläubiger diese nicht bestreitet (siehe § 7 Abs 2 Satz 2 EO). Dann ist das Exekutionsverfahren aus dem formellen Grund des Fehlens einer vorläufigen Entscheidung des Konkursgerichts nach § 197 Abs 2 KO einzustellen. Hängt die Entscheidung von strittigen Tatumständen ab, ist über die Frage der Vollstreckbarkeit (§ 36 EO) im Rechtsweg zu entscheiden.« Einordnung: Exekutionshindernis nach § 197 KO; Insolvenzrecht; nicht modelliert.
* § 40, OGH **RS0000326** (`ECLI:AT:OGH0002:1966:RS0000326`, 3Ob50/66; 3Ob45/66; 3Ob142/69; 3Ob14/11x; 2011-03-22): »Die entgeltliche Abtretung der Forderung des betreibenden Gläubigers bildet keinen Grund zur Einstellung der Exekution nach § 40 EO; der Verpflichtete kann seine Einwendungen nur durch Klage gemäß § 35 EO geltend machen.« Einordnung: Die Abtretung ist kein Grund nach § 40 (siehe Spannungen); gerechnet in `einstellung40` mit `Grund40.abtretung`.
* § 40, OGH **RS0120996** (`ECLI:AT:OGH0002:2006:RS0120996`, 3Ob292/05w; 2006-03-29): »Der verpflichtete Unterhaltsschuldner kann den Wegfall der Vollstreckbarkeit des einer Exekution gemäß §291c Abs1 EO zur Hereinbringung laufenden Unterhalts zugrunde liegenden Titels jedenfalls dann mit Impugnationsklage (§36 EO) geltend machen, wenn er das Vorliegen der materiellen Voraussetzungen für eine Einstellung nach §291c Abs 2 EO behauptet, jedoch die dafür maßgebenden Tatsachen (Zahlung der fälligen Forderungen, Zahlung beziehungsweise Erlag für die kommenden zwei Monate) strittig sind. In einem solchen Fall ändert eine Exekutionseinstellung gemäß §36 Abs3EO nach einer aus diesem Grund erfolgreichen Impugnationsklage indes nichts daran, dass der betreibende Unterhaltsgläubiger im Fall einer neuerlichen Exekutionsführung gemäß §291c Abs1 EO einen Antrag gemäß §291c Abs3 EO stellen kann.« Einordnung: Impugnationsklage bei der Exekution wegen laufenden Unterhalts (§ 291c); nicht modelliert.
* § 41, OGH **RS0131995** (`ECLI:AT:OGH0002:2018:RS0131995`, 3Ob219/17b; 2018-01-24): »Führt der (ganz) überwiegende Erfolg einer Impugnationsklage zum Wegfall sowohl der Exekutionsbewilligung als auch zahlreicher weiterer (hier: 18) Strafbeschlüsse, ist die im (allein) verbleibenden (hier 19.) Strafbeschluss verhängte Geldstrafe jedenfalls neu zu bemessen.« Einordnung: Neubemessung einer Geldstrafe nach § 355; nicht modelliert.
* § 41, OGH **RS0116291** (`ECLI:AT:OGH0002:2002:RS0116291`, 3Ob317/01s; 3Ob219/17b; 2018-01-24): »Die Exekution ist soweit einzuschränken, als der Impugnationsklage rechtskräftig stattgegeben wurde.« Einordnung: Bestätigt § 41 Abs 1 für die teilweise Stattgebung der Impugnationsklage; gerechnet in `massnahme41` (`massnahme41_beispiele`).
* § 41, OGH **RS0122978** (`ECLI:AT:OGH0002:2007:RS0122978`, 3Ob167/07s; 2007-12-19): »Der Einstellungsgrund des § 39 Abs 1 Z 11 EO gilt für beide in § 84c Abs 1 EO genannten Fälle (Aufhebung und Abänderung). Mit „Aufhebung“ ist jeweils die gänzliche endgültige Beseitigung gemeint. Bei bloß teilweiser Aufhebung (= Abänderung) ist in Form der Einschränkung nach § 41 EO vorzugehen.« Einordnung: Z 11 bei Aufhebung, Einschränkung bei Abänderung; im Modell `Fall39.z11` und `massnahme41` mit `Umfang41.teilDesAnspruchs`.
* § 41, OGH **RS0121802** (`ECLI:AT:OGH0002:2007:RS0121802`, 3Ob228/06k; 2007-01-31): »§ 54e EO erfasst nicht den Fall, dass die Exekution von Anfang an nicht durch einen Exekutionstitel (vollständig) gedeckt war. Daher ist ein darauf gestützter Einspruch abzuweisen.« Einordnung: Einspruch nach § 54e; nicht modelliert.
* § 41, OGH **RS0001125** (`ECLI:AT:OGH0002:1974:RS0001125`, 3Ob137/74; 3Ob24/80; 8Ob529/84; 3Ob182/94; 8Ob116/00t; 4Ob7/02m; 2002-04-09): »Die Herabsetzung der Alimente durch einen Beschluss des Außerstreitrichters kommt einer teilweisen Aufhebung des der Exekution zugrunde liegenden Teils durch rechtskräftige Entscheidung iS des § 39 Abs 1 Z 1 EO gleich. Gemäß dem Einschränkungsantrag ist die Exekution in analoger Anwendung dieser Bestimmung in Verbindung mit § 41 EO einzuschränken (vgl SZ 19/43, SZ 19/316).« Einordnung: Teilweise Aufhebung durch Herabsetzung des Unterhalts: Einschränkung in analoger Anwendung; im Modell `massnahme41` mit `Umfang41.teilDesAnspruchs` (ob die Herabsetzung eine teilweise Aufhebung ist, ist Wertung der Eingabe).
* § 41, OGH **RS0000573** (`ECLI:AT:OGH0002:1991:RS0000573`, 3Ob14/91 (3Ob15/91; 3Ob16/91); 3Ob93/01z; 2001-11-20): »Im § 96 EO und im § 263 EO findet sich zwar eine Regelung für die Einschränkung einer Exekution, die durch nur ein bestimmtes Exekutionsmittel geführt wird; die EO enthält aber keine Regelung, wie vorzugehen ist, wenn vom Einstellungsantrag des Verpflichteten mehrere Exekutionsmittel betroffen sind. Es ist aber zu beachten, daß dem betreibenden Gläubiger die Wahl der Exekutionsmittel freisteht und daß er gemäß § 54 Abs 1 Z 3 EO die anzuwendende Exekutionsmittel im Exekutionsantrag zu bezeichnen hat. Daraus folgt für die Frage der Einstellung wegen Überdeckung, daß in erster Linie der betreibende Gläubiger das Recht hat zu entscheiden, welche Exekutionsmittel weiterhin angewendet werden sollen, und daß er aus Anlaß der gemäß § 41 Abs 2 EO durchzuführenden Vernehmung aufzufordern ist, dieses Exekutionsmittel zu bezeichnen.« Einordnung: Mehrere Exekutionsmittel; `Umfang41` unterscheidet sie nicht; nicht modelliert.
* § 41, OGH **RS0116017** (`ECLI:AT:OGH0002:2001:RS0116017`, 3Ob93/01z; 2001-11-20): »Die Einschränkung der Exekution nach §41 Abs 2 EO hat nicht nur dann stattzufinden, wenn innerhalb eines Exekutionsverfahrens Überdeckung erzielt wurde, sondern auch, wenn aufgrund desselben Exekutionstitels zur Hereinbringung derselben Forderung mehrere Exekutionen bewilligt und vollzogen wurden und so in summa eine Überdeckung zustandekam.« Einordnung: Überdeckung auch über mehrere Exekutionen aus demselben Titel; `ueberdeckung41` zählt die Deckungen aller vollzogenen Exekutionen zusammen (`ueberdeckung41_grenze`).
* § 41, OGH **RS0116018** (`ECLI:AT:OGH0002:2001:RS0116018`, 3Ob93/01z; 2001-11-20): »Bei der Entscheidung über den Einschränkungsantrag wegen Überdeckung gemäß §41 Abs 2 EO können nicht die erlegten Sicherheiten den bereits zur Hereinbringung der Forderung begründeten Pfandrechten hinzugerechnet werden.« Einordnung: Erlegte Sicherheiten zählen nicht zur Deckung; Eingabe von `ueberdeckung41` (nur die Deckung aus Pfandrechten).
* § 41, OGH **RS0111500** (`ECLI:AT:OGH0002:1999:RS0111500`, 3Ob293/98d; 1999-01-27): »Der Lösung der Frage, ob Überdeckung vorliegt, kommt keine erhebliche Bedeutung zu, weil sie nur für den Anlaßfall von Interesse ist.« Einordnung: Zulässigkeit des Revisionsrekurses; nicht modelliert.
* § 41, OGH **RS0111499** (`ECLI:AT:OGH0002:1999:RS0111499`, 3Ob293/98d; 1999-01-27): »Anwendbarkeit des § 41 Abs 2 EO im Zwangsversteigerungsverfahren (so schon 1 Ob 239/53; SZ 26/85).« Einordnung: § 41 Abs 2 gilt auch im Zwangsversteigerungsverfahren; `ueberdeckung41` unterscheidet nicht nach der Art der Exekution.
* § 41a, LG für ZRS Wien **RWZ0000228** (`ECLI:AT:LG00003:2022:RWZ0000228`, 47R248/22a; 2022-12-06; Gericht zweiter Instanz, nicht bindend): »Eine Forderungsexekution ist auch beendet, wenn die zur Einziehung überwiesene gepfändete Forderung geringer als die betriebene Forderung ist und die gepfändete Forderung durch Zahlung des Drittschuldner zur Gänze getilgt wird. Solange dies nicht feststeht, ist eine Ausdehnung der Exekution zulässig. Der betreibende Gläubiger hat ein Wahlrecht zwischen Ausdehnungsantrag und Exekutionsantrag.« Einordnung: Beendigung einer einzelnen Forderungsexekution, auch wenn die betriebene Forderung nicht getilgt ist; nicht die Feststellung nach § 41a, die die Tilgung sämtlicher Forderungen verlangt (`beendigung41a`). Nicht modelliert.

## Spannungen

### Keine Einstellung nach § 39 Abs 1 Z 6 nach Beginn der Versteigerung
**Art:** Einschränkung

**Wortlaut:** § 39 Abs 1 Z 6 EO: „wenn der Gläubiger das Exekutionsbegehren zurückgezogen hat, wenn er auf den Vollzug der bewilligten Exekution überhaupt oder für eine einstweilen noch nicht abgelaufene Frist verzichtet hat, oder wenn er von der Fortsetzung des Exekutionsverfahrens abgestanden ist;“ (`NOR40237069`)

**Rechtsprechung:** OGH RS0001493, zuletzt 2026: »Nach Beginn der Versteigerung ist auch eine Einstellung der Exektution nach § 39 Abs 1 Z 6 EO nicht mehr zulässig.«

**Modell:** `einstellung39` rechnet beide Sichten: Nach dem Wortlaut ist bei einer Erklärung nach Z 6 auf Antrag einzustellen (`besteht`), auch nach Beginn der Versteigerung; nach der Rechtsprechung ist das dann `ausgeschlossen`. `einstellungBeide39` gibt `offen` (`einstellung39_sichten`).

### Das Einverständnis mit dem Innehalten ist kein Abstehen
**Art:** Einschränkung

**Wortlaut:** § 39 Abs 1 Z 6 EO (wie oben, `NOR40237069`): „… oder wenn er von der Fortsetzung des Exekutionsverfahrens abgestanden ist;“

**Rechtsprechung:** OGH RS0000598, Entscheidung von 1972: »Das Exekutionsverfahren hat, sofern nicht einer der im Gesetz erschöpfend angeführten Ausnahmefälle vorliegt, ohne Unterbrechung seinen Fortgang zu nehmen. Nur durch einen dem Gesetz entsprechenden Einstellungsantrag kann ein betreibender Gläubiger die Aufhebung der Exekution herbeiführen, nicht jedoch durch weniger weitgehende Erklärungen, etwa durch die Äußerung, mit der Absetzung des Verkaufstermins oder, wie hier, mit dem Innehalten der Exekution einverstanden zu sein.«

**Modell:** `erklaerung39` gibt für `Erklaerung39.einverstandenMitInnehalten` nach dem Wortlaut `offen` (ob das ein Abstehen ist, sagt der Text nicht), nach der Rechtsprechung `nein` (`erklaerung39_sichten`). Ebenso für § 46 in `Zahlungsvereinbarung45a.grund46`.

### Der Zessionar der gepfändeten Forderung kann die Einstellung nicht beantragen
**Art:** Ergänzung

**Wortlaut:** § 39 Abs 2 Satz 1 EO: „In den unter Abs. 1 Z 1, 6 und 7 angegebenen Fällen erfolgt die Einstellung nur auf Antrag, sonst kann sie auch von amtswegen erfolgen; der Einstellung von amtswegen hat jedoch in den unter Abs. 1 Z 2 und 3 angegebenen Fällen, sofern nicht schon eine rechtskräftige Entscheidung über die Unzulässigkeit der Exekutionsführung vorliegt, eine Einvernehmung der Parteien vorauszugehen.“ (`NOR40237069`)

**Rechtsprechung:** OGH RS0106417, zuletzt 2026: »Bei Forderungsabtretung geht die Exekution ins Leere. Der Zessionar der gepfändeten Geldforderung hat keine Beteiligtenstellung im Exekutionsverfahren und damit keine Legitimation zum Antrag auf Einstellung der Exekution.«

**Modell:** `antrag39` gibt für `Anstoss39.zessionar` nach dem Wortlaut `offen` (wer antragsberechtigt ist, sagt § 39 nicht), nach der Rechtsprechung `nein`; in den Fällen der Z 1, 6 und 7 ist die Einstellung danach `offen` bzw. `ausgeschlossen` (`einstellung39_sichten`).

### Abtretung, Ausgleich der Gesellschaft und Verjährung sind keine Gründe nach § 40
**Art:** Einschränkung

**Wortlaut:** § 40 Abs 1 Satz 1 EO: „Wenn der betreibende Gläubiger nach Entstehung des Exekutionstitels oder bei gerichtlichen Entscheidungen nach dem im § 35 Abs. 1, angegebenen Zeitpunkte befriedigt wurde, Stundung bewilligt oder auf die Einleitung der Exekution überhaupt oder für eine einstweilen noch nicht abgelaufene Frist verzichtet hat, so kann der Verpflichtete, ohne vorläufig gemäß §§ 35 oder 36 Klage zu erheben, die Einstellung der Exekution in Antrag bringen.“ (`NOR40233552`)

**Rechtsprechung:** OGH RS0000326, zuletzt 2011: »Die entgeltliche Abtretung der Forderung des betreibenden Gläubigers bildet keinen Grund zur Einstellung der Exekution nach § 40 EO; der Verpflichtete kann seine Einwendungen nur durch Klage gemäß § 35 EO geltend machen.« Ebenso OGH RS0001126 (Ausgleich der Gesellschaft) und LG Salzburg RSA0000056 (Verjährung, zweite Instanz).

**Modell:** Der Wortlaut nennt diese Gründe nicht (`grund40`: `nein`, § 40 sagt nichts, ‚nicht geregelt‘); nach der Rechtsprechung ist der Antrag nach § 40 `ausgeschlossen` und nur die Klage nach § 35 offen (`einstellung40`, `einstellung40_beispiele`). Die Sichten stehen in Spannung, widersprechen sich aber nicht: Der Wortlaut zählt die Gründe auf, ohne andere auszuschließen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verzicht ‚für eine einstweilen noch nicht abgelaufene Frist‘ (§ 39 Abs 1 Z 6, § 40 Abs 1 Satz 1):** Ob eine Frist, die an einem Feiertag endet, am nächsten Werktag noch läuft, sagt der Text nicht: offener Rahmen bis § 903 ABGB (`Einwendungen35.verzichtWirkt35`, `erklaerung39_sichten`).
* **Bezugstag dieser Frist (§ 39 Abs 1 Z 6, § 40 Abs 1 Satz 1):** An welchem Tag die Frist ‚einstweilen noch nicht abgelaufen‘ sein muss, sagt der Text nicht: am Tag der Bewilligung oder am Tag der Entscheidung über die Einstellung (Lesart `Einwendungen35.Bezugstag35`, ohne Voreinstellung). Gerechnet werden beide, wo sie abweichen `offen` (`Einwendungen35.verzichtBeide35`, `einstellung39_40_bezugstag`); ebenso für § 36 Abs 1 Z 3 in `Einwendungen35.klage36`.
* **‚nach Abs. 1 Abs. 1 Z 6‘ (§ 39 Abs 2 Satz 3):** Der Text wiederholt ‚Abs. 1‘; das Modell liest Abs 1 Z 6 (`zustellungUnterbleibt39`).
* **Weiterleitung (§ 39 Abs 4 Satz 2 und § 7 Abs 5):** § 39 leitet beide Anträge, auch den auf Aufhebung der Bestätigung, an das zuständige Gericht weiter; § 7 Abs 5 regelt nur den Einstellungsantrag (`weiterleitung39_und_7`).
* **Ertrag gleich den Kosten (§ 39 Abs 1 Z 8):** ‚einen die Kosten … übersteigenden Ertrag‘: Ein Ertrag in Höhe der Kosten übersteigt sie nicht, die Exekution ist einzustellen (`tatbestand39_beispiele`).
* **Einvernehmung bei Überdeckung (§ 41 Abs 2 Satz 2):** Anders als § 40 Abs 1 Satz 3 kennt § 41 Abs 2 keine Ausnahme bei unbedenklichen Urkunden (`einvernehmung40_und_41`).

## Befunde

Das Modul `Einstellung39` bildet §§ 39, 40, 41 und 41a in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Einstellungsgründe (`tatbestand39_beispiele`, `wahlrecht39_beispiele`):** Z 4 nur nach der Erklärung ‚nicht verwendbar‘ (`Bewilligung7.Erklaerung15.nichtVerwendbar`); Z 8 an der Grenze: Ertrag gleich den Kosten (1 000 Euro) einzustellen, um einen Cent höher nicht; Z 7 mit § 12 Abs 2: andere Leistung bewirkt, solange der Gläubiger nichts empfangen hat.
* **Antrag oder von Amts wegen (`einstellung39_sichten`, `einstellung39_amtswegig`, `einstellung39_nur_auf_antrag`):** Für alle Fälle, Sichten und Tage: außer bei Z 1, 6 und 7 rechnet die Einstellung von Amts wegen wie auf Antrag; bei Z 1, 6 und 7 ist sie von Amts wegen ausgeschlossen, sobald der Tatbestand nicht feststehend fehlt. Die Anzeige des Drittschuldners gilt nur bei Exekution auf Geldforderungen als Antrag.
* **Verbindung und Weiterleitung mit `Bewilligung7` (`verbindung39_nur_z9`, `weiterleitung39_wie_7`, `weiterleitung39_und_7`):** Verbunden werden kann genau der Antrag nach Z 9 (wie `Bewilligung7.verbindung7`); werden die Anträge bei der für die Aufhebung zuständigen Stelle eingebracht, rechnen § 39 Abs 4 und § 7 Abs 5 für alle Gerichte gleich. Abweichung beim Exekutionsgericht: § 39 leitet den Aufhebungsantrag weiter, § 7 Abs 5 sagt dazu nichts.
* **Bezugstag des Verzichts (`einstellung39_40_bezugstag`):** Verzicht bis Montag, 30. 11. 2026, Bewilligung am 20. 11., Entscheidung am 15. 12.: zur Bewilligung läuft die Frist noch, zur Entscheidung nicht mehr; die Einstellung nach § 39 Abs 1 Z 6 und nach § 40 ist `offen`. Entscheidung am 30. 11.: `besteht`.
* **§ 40 mit § 35 (`einstellung40_beispiele`, `einstellung40_und_35`):** Gerichtlicher Vergleich vom 1. 6. 2026: Befriedigung am 2. 6. einzustellen, am 1. 6. `offen`, am 31. 5. ‚nicht geregelt‘; streitige Tatumstände: Verweisung auf den Rechtsweg (`ausgeschlossen`). Für alle Titel, Tage, Gründe und Sichten gilt: Wo die Einstellung nach § 40 `besteht`, ist dieselbe Tatsache als Einwendung nach § 35 nicht präkludiert. Die Stundungsentscheidung einer Behörde führt nicht zur Einstellung (§ 40 Abs 1 Satz 4, `Zahlungsvereinbarung45a`).
* **Einschränkung (`massnahme41_beispiele`, `massnahme41_nie_beide`, `ueberdeckung41_grenze`, `einvernehmung40_und_41`):** Einstellung und Einschränkung bestehen nie zugleich; Deckung aus zwei Exekutionen 5 000 und 3 000 Euro: bei einer Forderung von 8 000 Euro keine Überdeckung, um einen Cent weniger einzuschränken. Mit unbedenklichen Urkunden entfällt die Einvernehmung nach § 40, nicht aber nach § 41 Abs 2.
* **Behördliche Stundung vor August 2017 (`stundung499_uebergang`):** Bis zum 31. Juli 2017 verwies § 40 dafür nicht auf § 45a Abs 2; ob eine solche Stundung zur Einstellung führt, ist `offen`.
* **Beendigung (`beendigung41a_beispiele`):** Zwei Forderungen ganz getilgt, auf Antrag: festzustellen; ein Cent Rest oder kein Antrag: ‚nicht geregelt‘. Kein Rechtsmittel, aber Abänderung auf Antrag.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. Ausgenommen die Stundungsentscheidung einer Behörde: Dort kommt es auf ihren Tag an (§ 499 Abs 1, `stundung499`).
* Kodierung: Pflicht zur Einstellung oder Befugnis = `besteht`, ‚nur auf Antrag‘, ‚unzulässig‘ und die Verweisung auf den Rechtsweg = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Ob ein Titel für ungültig erklärt, eine Sache der Exekution entzogen oder die Exekution gedeckt ist, sind Wertungen der Eingabe.
* Der Bezugstag des Verzichts für eine Frist nach § 39 Abs 1 Z 6 und § 40 Abs 1 ist Lesart: Tag der Bewilligung oder Tag der Entscheidung über die Einstellung, beide gerechnet; dass die Entscheidung nicht vor der Bewilligung liegt, wird nicht geprüft.
* Beträge in Cent; die Deckung nach § 41 Abs 2 ist je vollzogener Exekution Eingabe (ohne erlegte Sicherheiten, RS0116018). Die Forderung nach § 41a samt Nebengebühren ist Eingabe.

## Mutationstest

Nachtrag mit EO Paket 26 (`-j 1 --def stundung499 --def grund40`): 8 Mutanten, 8 gültig, 7 getötet, 1 überlebt. Er vertauscht in `grund40` die beiden Tage von `verzichtBeide35`; die Funktion vergleicht beide Lesarten und ist darin symmetrisch, also gleichwertig. `stundung499` hat keinen gültigen Werkzeug-Mutanten; drei Handmutanten: getötet.

Nachlauf nach dem Review (voller Lauf, `tools/mutiere.py` mit `-j 2`): 101 Mutanten, 90 gültig, 84 getötet, 6 überlebt, 11 ungültig. Alle sechs Überlebenden sind gleichwertig (siehe unten); die im ersten Lauf überlebenden und danach durch neue Sätze getöteten Mutanten in `Fall39.grund` und `nurAufAntrag39` sind getötet.

Erster Lauf (vor dem Review): `tools/mutiere.py` mit `-j 1`: 102 Mutanten, 89 gültig, 74 getötet, 15 überlebt, 13 ungültig. Danach getötet mit neuen Sätzen: die neun Überlebenden in `Fall39.grund` (Ziffer vertauscht, `grund39_je_ziffer`) und `nurAufAntrag39` mit Z 7 statt Z 6 (`nurAufAntrag39_genau`). Nachprüfung als Handmutanten (Kopien unter `~/scratch/eo/tmp-Einstellung39/`): getötet.

Gleichwertig und deshalb überlebend im Nachlauf (6): vertauschte Glieder des Kleene-‚und‘ und ‚oder‘ in `wahlrecht39`, `tatbestand39` (Z 3 und Z 10) und `einstellung40` (kommutativ), vertauschte Sichten in `einstellungBeide39` (`Zustaendigkeit5b.beide5b` ist symmetrisch) und in `grund40` vertauschter Tag der Bewilligung und der Entscheidung (`Einwendungen35.verzichtBeide35` ist in den beiden Tagen symmetrisch). Im ersten Lauf waren es dieselben ohne `grund40` (5).

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (`sicht7`, `einvernehmung40`, `massnahme41`, `behelf41a`): 9 Mutanten, alle getötet: `sicht7` mit einer Sicht für beide (`sicht7_wahlrecht39`; über `wahlrecht39` wären sie gleichwertig, weil § 12 bei der Erfüllung nicht nach Sichten unterscheidet), `einvernehmung40` mit `besteht` trotz unbedenklicher Urkunden oder bei offener Wertung (`einvernehmung40_und_41`), `massnahme41` mit Einschränkung bei ganzem Umfang, mit ‚nicht geregelt‘ statt `ausgeschlossen` für die Einstellung bei Teilgrund und mit fester Einstellung bei ganzem Umfang (`massnahme41_beispiele`, `massnahme41_nie_beide`), `behelf41a` mit vertauschten Ausgängen (`beendigung41a_beispiele`).

## Nicht modelliert

Alle Stellen der §§ 39 bis 41a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Als Eingabe statt gerechnet: ob ein Titel für ungültig erklärt, eine Sache der Exekution entzogen, der Ertrag zu erwarten oder die Exekution gedeckt ist (Wertungen und Zahlen in `Fall39`), die streitigen Tatumstände nach § 40 Abs 2 und die Deckung je Exekution nach § 41 Abs 2.

Nicht abgebildet sind die Exekution nach §§ 353 bis 355 (RS0001079, RS0106431, RS0125467, RS0131995), das Insolvenzrecht (RS0127555), die Beendigung einzelner Exekutionen (RS0001245, RS0001098, RWZ0000228), die Verfahrensfragen RS0106938, RS0121802, RS0111500 und mehrere Exekutionsmittel (RS0000573).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 40, 41, 41a EO, OGH RS0001493, RS0000598, RS0106417, RS0000326, RS0116017 | `einstellung39_sichten`, `einstellung39_amtswegig`, `weiterleitung39_und_7`, `einstellung40_und_35`, `massnahme41_nie_beide`, `ueberdeckung41_grenze`

namespace AustrianLawLean.EO.Einstellung39

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1)
open AustrianLawLean.EO.Einwendungen35 (nachTag35 nachStichtag35 verzichtBeide35)

/-! ## Die Einstellungsgründe (§ 39 Abs 1) -/

/-- **§ 39 Abs 1 Z 1 bis 11:** die Einstellungsgründe des § 39 Abs 1, ein Konstruktor je Ziffer (andere Module verweisen mit `Grund39` auf sie). -/
inductive Grund39 where
  /-- Z 1: Exekutionstitel rechtskräftig für ungültig erkannt, aufgehoben oder sonst für unwirksam erklärt. -/
  | z1
  /-- Z 2: Exekution auf Sachen, Rechte oder Forderungen, die der Exekution oder einer abgesonderten Exekutionsführung entzogen sind. -/
  | z2
  /-- Z 3: Titel nach § 2 ZPO ohne gesetzlichen Vertreter, Exekution auf Vermögen eines Minderjährigen außerhalb seiner freien Verfügung. -/
  | z3
  /-- Z 4: Exekution gegen eine Gemeinde oder erklärte Anstalt nach § 15 für unzulässig erklärt. -/
  | z4
  /-- Z 5: Exekution aus anderen Gründen rechtskräftig für unzulässig erklärt. -/
  | z5
  /-- Z 6: Zurückziehung, Verzicht auf den Vollzug oder Abstehen des Gläubigers. -/
  | z6
  /-- Z 7: andere Leistung des Verpflichteten in Ausübung des Wahlrechts nach § 12. -/
  | z7
  /-- Z 8: kein die Kosten übersteigender Ertrag zu erwarten. -/
  | z8
  /-- Z 9: Bestätigung der Vollstreckbarkeit rechtskräftig aufgehoben. -/
  | z9
  /-- Z 10: Exekution nicht durch einen Exekutionstitel gedeckt oder ohne Bestätigung der Vollstreckbarkeit. -/
  | z10
  /-- Z 11: Vollstreckbarerklärung eines ausländischen Exekutionstitels rechtskräftig aufgehoben. -/
  | z11
  deriving DecidableEq, Repr

/-- Was der Gläubiger erklärt hat (§ 39 Abs 1 Z 6). -/
inductive Erklaerung39 where
  /-- Er hat das Exekutionsbegehren zurückgezogen. -/
  | zurueckgezogen
  /-- Er hat auf den Vollzug der bewilligten Exekution überhaupt verzichtet. -/
  | verzichtUeberhaupt
  /-- Er hat auf den Vollzug bis zum Tag `ende` verzichtet. -/
  | verzichtBis (ende : KalenderTag)
  /-- Er ist von der Fortsetzung des Exekutionsverfahrens abgestanden. -/
  | abgestanden
  /-- Er ist nur mit dem Innehalten oder der Absetzung eines Termins einverstanden (OGH RS0000598). -/
  | einverstandenMitInnehalten
  deriving DecidableEq

/-- Der Sachverhalt je Ziffer des § 39 Abs 1, mit den Voraussetzungen, die die Ziffer nennt (Wertungen ohne Voreinstellung). -/
inductive Fall39 where
  /-- Z 1: rechtskräftige Entscheidung über die Ungültigkeit, Aufhebung oder Unwirksamkeit des Titels. -/
  | z1 (rechtskraeftigUnwirksam : Wertung)
  /-- Z 2: das Vermögen ist der Exekution oder einer abgesonderten Exekutionsführung entzogen. -/
  | z2 (entzogen : Wertung)
  /-- Z 3: Urteil oder Vergleich nach § 2 ZPO ohne gesetzlichen Vertreter (Tatfrage); Vermögen außerhalb der freien Verfügung des Minderjährigen. -/
  | z3 (titelNach2ZPO : Bool) (ausserhalbFreierVerfuegung : Wertung)
  /-- Z 4: die Erklärung der Verwaltungsbehörde nach § 15 (`Bewilligung7.Erklaerung15`). -/
  | z4 (e : Bewilligung7.Erklaerung15)
  /-- Z 5: die Exekution aus anderen Gründen rechtskräftig für unzulässig erklärt. -/
  | z5 (rechtskraeftigUnzulaessig : Wertung)
  /-- Z 6: die Erklärung des Gläubigers; ob die Versteigerung schon begonnen hat (Tatfrage, OGH RS0001493). -/
  | z6 (e : Erklaerung39) (versteigerungBegonnen : Bool)
  /-- Z 7: Wahlschuld nach § 12 (Tatfrage); ob der Gläubiger die gewählte Leistung empfangen hat; ob der Verpflichtete nach der Bewilligung eine andere Leistung bewirkt hat. -/
  | z7 (wahlschuld : Bool) (empfangen andereLeistungBewirkt : Wertung)
  /-- Z 8: der zu erwartende Ertrag und die Kosten der Exekution, in Cent. -/
  | z8 (erwarteterErtrag kosten : Nat)
  /-- Z 9: die Bestätigung der Vollstreckbarkeit rechtskräftig aufgehoben (`Bewilligung7.aufhebung7`). -/
  | z9 (rechtskraeftigAufgehoben : Wertung)
  /-- Z 10: durch einen Exekutionstitel gedeckt; Bestätigung der Vollstreckbarkeit vorhanden. -/
  | z10 (gedeckt bestaetigung : Wertung)
  /-- Z 11: die Vollstreckbarerklärung des ausländischen Titels rechtskräftig aufgehoben. -/
  | z11 (rechtskraeftigAufgehoben : Wertung)
  deriving DecidableEq

/-- Die Ziffer eines Sachverhalts.
    * Keine Stelle des Gesetzes; Baustein zu § 39 Abs 1. -/
def Fall39.grund : Fall39 → Grund39
  | .z1 _ => .z1
  | .z2 _ => .z2
  | .z3 _ _ => .z3
  | .z4 _ => .z4
  | .z5 _ => .z5
  | .z6 _ _ => .z6
  | .z7 _ _ _ => .z7
  | .z8 _ _ => .z8
  | .z9 _ => .z9
  | .z10 _ _ => .z10
  | .z11 _ => .z11

/-- Die Sicht des Moduls `Bewilligung7` zur Sicht `Zustaendigkeit5b.Sicht5b`.
    * Keine Stelle des Gesetzes; Baustein. -/
def sicht7 : Sicht5b → Bewilligung7.Sicht7
  | .wortlaut => .wortlaut
  | .rechtsprechung => .rechtsprechung

/-- **§ 39 Abs 1 Z 6 (je Sicht):** Liegt eine Erklärung nach Z 6 vor? Zurückziehung, Verzicht überhaupt und Abstehen: `ja`; Verzicht ‚für eine einstweilen noch nicht abgelaufene Frist‘: solange die Frist am Bezugstag noch läuft (offener Rahmen wie `Einwendungen35.verzichtWirkt35`); ob das der Tag `bewilligung` der Bewilligung oder der Tag `tag` der Entscheidung über die Einstellung ist, sagt der Text nicht (`Einwendungen35.verzichtBeide35`: beide Lesarten, `offen` wo sie abweichen). Das bloße Einverständnis mit dem Innehalten oder der Absetzung eines Termins genügt nach der **Rechtsprechung** nicht (OGH RS0000598: `nein`); der **Wortlaut** lässt offen, ob es ein Abstehen ist (`offen`).
    * @key p39/abs1/z6 -/
def erklaerung39 (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) : Erklaerung39 → Wertung
  | .zurueckgezogen => .ja
  | .verzichtUeberhaupt => .ja
  | .verzichtBis e => verzichtBeide35 k (some e) bewilligung tag
  | .abgestanden => .ja
  | .einverstandenMitInnehalten => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein

/-- **§ 39 Abs 1 Z 7 mit § 12 Abs 2 (`Bewilligung7.wahlrecht12`):** Hat der Verpflichtete im Fall des § 12 nach Bewilligung in Ausübung seines Wahlrechts eine andere Leistung bewirkt? Wahlschuld (Tatfrage), die andere Leistung bewirkt (Wertung) und das Wahlrecht durch Erfüllung noch ausübbar (`Bewilligung7.wahlrecht12` mit `Bewilligung7.Ausuebung12.erfuellung`: solange der Gläubiger die gewählte Leistung nicht empfangen hat).
    * @key p39/abs1/z7 -/
def wahlrecht39 (s : Sicht5b) (wahlschuld : Bool) (empfangen andereLeistungBewirkt : Wertung) : Wertung :=
  let ausuebbar : Wertung := match Bewilligung7.wahlrecht12 (sicht7 s) empfangen .erfuellung with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  Wertung.und (Wertung.ofBool wahlschuld) (Wertung.und andereLeistungBewirkt ausuebbar)

/-- **§ 39 Abs 1 Z 1 bis 11 (je Sicht):** Liegt der Tatbestand der Ziffer vor? Z 1, 2, 5, 9 und 11: die Wertung. Z 3: Titel nach § 2 ZPO und Vermögen außerhalb der freien Verfügung. Z 4: die Verwaltungsbehörde hat die Vermögensbestandteile nach § 15 für nicht verwendbar erklärt (`Bewilligung7.Erklaerung15.nichtVerwendbar`); vor der Erklärung nicht. Z 6: `erklaerung39` (Tag `bewilligung` der Bewilligung, Tag `tag` der Entscheidung). Z 7: `wahlrecht39`. Z 8: der zu erwartende Ertrag übersteigt die Kosten nicht. Z 10: nicht gedeckt oder ohne Bestätigung (Kleene-‚oder‘).
    * @key p39/abs1/z1
    * @key p39/abs1/z2
    * @key p39/abs1/z3
    * @key p39/abs1/z4
    * @key p39/abs1/z5
    * @key p39/abs1/z8
    * @key p39/abs1/z9
    * @key p39/abs1/z10
    * @key p39/abs1/z11 -/
def tatbestand39 (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) : Fall39 → Wertung
  | .z1 w => w
  | .z2 w => w
  | .z3 t w => Wertung.und (Wertung.ofBool t) w
  | .z4 e => if e = .nichtVerwendbar then .ja else .nein
  | .z5 w => w
  | .z6 e _ => erklaerung39 s k bewilligung tag e
  | .z7 w e a => wahlrecht39 s w e a
  | .z8 ertrag kosten => Wertung.ofBool (decide (ertrag ≤ kosten))
  | .z9 w => w
  | .z10 g b => Wertung.oder (Wertung.nicht g) (Wertung.nicht b)
  | .z11 w => w

/-- Wodurch das Gericht zur Einstellung angestoßen wird (§ 39 Abs 2). -/
inductive Anstoss39 where
  /-- Antrag einer Partei. -/
  | antrag
  /-- Anzeige des Drittschuldners über die Unzulässigkeit (§ 294 Abs 4); ob auf Geldforderungen Exekution geführt wird (Tatfrage). -/
  | anzeigeDrittschuldner (geldforderungsexekution : Bool)
  /-- Antrag des Zessionars der gepfändeten Forderung (OGH RS0106417). -/
  | zessionar
  /-- Kein Antrag: das Gericht handelt von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 39 Abs 2 Satz 1 und 2 (je Sicht):** Liegt ein Antrag auf Einstellung vor? Antrag: `ja`. Die Anzeige des Drittschuldners gilt bei Exekution auf Geldforderungen als Antrag (Satz 2: `ja`), sonst nicht (`nein`). Der Zessionar der gepfändeten Forderung ist nach der **Rechtsprechung** nicht antragsberechtigt (OGH RS0106417: `nein`); der **Wortlaut** sagt nicht, wer den Antrag stellen kann (`offen`). Von Amts wegen: `nein`.
    * @key p39/abs2/satz2 -/
def antrag39 (s : Sicht5b) : Anstoss39 → Wertung
  | .antrag => .ja
  | .anzeigeDrittschuldner g => Wertung.ofBool g
  | .zessionar => (match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein)
  | .vonAmtsWegen => .nein

/-- Ist die Einstellung im Fall der Ziffer nur auf Antrag zulässig (§ 39 Abs 2 Satz 1: Z 1, 6 und 7)?
    * @key p39/abs2/satz1 -/
def nurAufAntrag39 (g : Grund39) : Bool :=
  g = .z1 || g = .z6 || g = .z7

/-- **§ 39 Abs 1 und Abs 2 Satz 1 (je Sicht):** Ist die Exekution unter gleichzeitiger Aufhebung aller bis dahin vollzogenen Exekutionsakte einzustellen? Liegt der Tatbestand der Ziffer vor (`tatbestand39`), `besteht`; liegt er nicht vor, sagt § 39 nichts (‚nicht geregelt‘; die §§ 35 bis 37 und 40 und andere Gesetze kennen weitere Gründe). In den Fällen der Z 1, 6 und 7 ‚nur auf Antrag‘ (`nurAufAntrag39`, `antrag39`): ohne Antrag `ausgeschlossen`; sonst ‚kann sie auch von amtswegen erfolgen‘. Nach der **Rechtsprechung** ist nach Beginn der Versteigerung auch eine Einstellung nach Z 6 nicht mehr zulässig (OGH RS0001493: `ausgeschlossen`); der Wortlaut sagt das nicht.
    * @key p39/abs1/satz1
    * @key p39/abs2/satz1 -/
def einstellung39 (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) (f : Fall39) (a : Anstoss39) : Ausgang :=
  let t := tatbestand39 s k bewilligung tag f
  let versteigerung : Bool := match s, f with
    | .rechtsprechung, .z6 _ true => true
    | _, _ => false
  if t = .nein then .nichtGeregelt
  else if versteigerung then .ausgeschlossen
  else if nurAufAntrag39 f.grund then
    match antrag39 s a with
    | .nein => .ausgeschlossen
    | .offen => .offen
    | .ja => folgeWenn t
  else folgeWenn t

/-- **§ 39 Abs 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p39/abs1/satz1 -/
def einstellungBeide39 (k : Fristkalender) (bewilligung tag : KalenderTag) (f : Fall39) (a : Anstoss39) : Ausgang :=
  beide5b (einstellung39 .wortlaut k bewilligung tag f a) (einstellung39 .rechtsprechung k bewilligung tag f a)

/-- **§ 39 Abs 2 Satz 1, zweiter Halbsatz:** Hat der Einstellung eine Einvernehmung der Parteien vorauszugehen? Bei der Einstellung von Amts wegen in den Fällen der Z 2 und 3, sofern nicht schon eine rechtskräftige Entscheidung über die Unzulässigkeit der Exekutionsführung vorliegt: `besteht`; sonst sagt der Halbsatz nichts.
    * @key p39/abs2/satz1 -/
def einvernehmung39 (g : Grund39) (a : Anstoss39) (rechtskraeftigeEntscheidung : Bool) : Ausgang :=
  if a = .vonAmtsWegen ∧ (g = .z2 ∨ g = .z3) ∧ !rechtskraeftigeEntscheidung then .besteht else .nichtGeregelt

/-- **§ 39 Abs 2 Satz 3:** Kann die Zustellung des Einstellungsbeschlusses an den Antragsteller unterbleiben? Bei der Einstellung nach Z 6: `besteht` (Befugnis); sonst sagt der Satz nichts.
    * @key p39/abs2/satz3 -/
def zustellungUnterbleibt39 (g : Grund39) : Ausgang :=
  if g = .z6 then .besteht else .nichtGeregelt

/-- **§ 39 Abs 3:** Kann der Antrag auf Einstellung mit der Klage verbunden werden? Wird auf Ungültig- oder Unwirksamerklärung oder auf Aufhebung des Exekutionstitels geklagt (`klageGegenTitel`): `besteht`; sonst sagt Abs 3 nichts.
    * @key p39/abs3 -/
def verbindungMitKlage39 (klageGegenTitel : Bool) : Ausgang :=
  if klageGegenTitel then .besteht else .nichtGeregelt

/-- **§ 39 Abs 4 Satz 1 mit § 7 Abs 5 (`Bewilligung7.verbindung7`):** Kann der Antrag auf Einstellung nach der Ziffer mit dem Antrag auf Aufhebung der Bestätigung der Vollstreckbarkeit verbunden werden? Nach Z 9: so wie nach § 7 Abs 5 (`besteht`); für andere Ziffern sagt Abs 4 nichts.
    * @key p39/abs4/satz1 -/
def verbindung39 (g : Grund39) : Ausgang :=
  if g = .z9 then Bewilligung7.verbindung7 .einstellung39Z9 else .nichtGeregelt

/-- **§ 39 Abs 4 Satz 2:** Hat das Gericht, bei dem die verbundenen Anträge eingebracht wurden (`eingebrachtBei`), einen Antrag weiterzuleiten? Ist es nur für einen zuständig, leitet es den anderen an das dafür zuständige Gericht weiter (`besteht`): zuständig für die Aufhebung ist die Stelle `aufhebungsstelle` (§ 7 Abs 3 und 4), für die Einstellung das Exekutionsgericht. Ist es für beide oder für keinen zuständig, sagt Satz 2 nichts.
    * @key p39/abs4/satz2 -/
def weiterleitung39 (eingebrachtBei aufhebungsstelle exekutionsgericht : Nat) : Ausgang :=
  if (eingebrachtBei == aufhebungsstelle) != (eingebrachtBei == exekutionsgericht) then .besteht else .nichtGeregelt

/-- **§ 39 Abs 5:** Gebührt dem betreibenden Gläubiger für seine Äußerung zum Antrag Kostenersatz? Wird das Verfahren auf Antrag des Verpflichteten eingestellt: ‚kein Kostenersatz‘ (`ausgeschlossen`); sonst sagt Abs 5 nichts.
    * @key p39/abs5 -/
def kosten39 (aufAntragDesVerpflichteten eingestellt : Bool) : Ausgang :=
  if aufAntragDesVerpflichteten && eingestellt then .ausgeschlossen else .nichtGeregelt

/-! ## Einstellung auf Antrag ohne Klage (§ 40) -/

/-- Worauf der Verpflichtete den Antrag nach § 40 stützt. -/
inductive Grund40 where
  /-- Der betreibende Gläubiger wurde befriedigt. -/
  | befriedigung
  /-- Er hat Stundung bewilligt; ob es die Stundungsentscheidung einer Behörde ist (Tatfrage, Abs 1 Satz 4). -/
  | stundung (behoerdlich : Bool)
  /-- Er hat auf die Einleitung der Exekution verzichtet, überhaupt (`none`) oder bis zum Tag `ende`. -/
  | verzicht (ende : Option KalenderTag)
  /-- Abtretung der betriebenen Forderung (OGH RS0000326). -/
  | abtretung
  /-- Ausgleich der Gesellschaft gegen den persönlich haftenden Gesellschafter (OGH RS0001126). -/
  | ausgleichDerGesellschaft
  /-- Verjährung der betriebenen Forderung (LG Salzburg RSA0000056). -/
  | verjaehrung
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq

/-- **§ 40 Abs 1 Satz 4 und § 45a Abs 2 mit § 499 Abs 1:** Gelten § 40 Abs 1 Satz 4 und § 45a Abs 2 für die Stundungsentscheidung einer Behörde von diesem Tag? Nur, wenn sie nach dem 31. Juli 2017 ergangen ist (`Uebergang497.anwendbar497`).
    * @key p40/abs1/satz4 -/
def stundung499 (ergangen : KalenderTag) : Wertung :=
  Uebergang497.anwendbar497 .p499abs1 [(.stundungsentscheidung, ergangen)]

/-- **§ 40 Abs 1 Satz 1 und 4 (je Sicht):** Ist der Grund einer des § 40? Befriedigung, Stundung durch den Gläubiger und der Verzicht, solange die Frist ‚einstweilen noch nicht abgelaufen‘ ist: Ob das am Tag `bewilligung` der Bewilligung oder am Tag `entscheidung` der Entscheidung über den Antrag zu messen ist, sagt der Text nicht (`Einwendungen35.verzichtBeide35`: beide Lesarten, `offen` wo sie abweichen): `ja`. Die Stundungsentscheidung einer Behörde nicht: für sie gilt § 45a Abs 2 (Satz 4, gerechnet in `Zahlungsvereinbarung45a`): `nein`. Ist sie bis zum 31. Juli 2017 ergangen (Tag `ereignis`, `stundung499`), fehlt Satz 4; ob sie dann als vom Gläubiger bewilligte Stundung zählt, sagt die frühere Fassung nicht: `offen`. Abtretung, Ausgleich der Gesellschaft und Verjährung nennt der **Wortlaut** nicht (`nein`, keine Folge); nach der **Rechtsprechung** sind sie nur mit Klage nach § 35 geltend zu machen (OGH RS0000326, RS0001126; LG Salzburg RSA0000056) und schließen die Einstellung nach § 40 aus (siehe `einstellung40`).
    * @key p40/abs1/satz1 -/
def grund40 (k : Fristkalender) (ereignis bewilligung entscheidung : KalenderTag) : Grund40 → Wertung
  | .befriedigung => .ja
  | .stundung b => if !b then .ja else if stundung499 ereignis = .ja then .nein else .offen
  | .verzicht e => verzichtBeide35 k e bewilligung entscheidung
  | _ => .nein

/-- **§ 40 Abs 1 und 2 (je Sicht):** Ist die Exekution auf Antrag des Verpflichteten ohne Klage einzustellen? Der Grund (`grund40`, mit dem Tag `bewilligung` der Bewilligung und dem Tag `entscheidung` der Entscheidung über den Antrag) muss nach der Entstehung des Titels, bei gerichtlichen Entscheidungen nach dem Zeitpunkt des § 35 Abs 1 eingetreten sein (`Einwendungen35.nachStichtag35`, Tag `ereignis`). Erscheint die Entscheidung nach der Einvernehmung von streitigen Tatumständen abhängig (Abs 2, Wertung `streitig`), ist der Verpflichtete auf den Rechtsweg zu verweisen: die Einstellung auf diesen Antrag ist dann `ausgeschlossen`. Sonst `besteht` bei vorliegendem Grund; liegt er nicht vor, sagt § 40 nichts. Nach der **Rechtsprechung** ist der Antrag bei Abtretung, Ausgleich der Gesellschaft und Verjährung `ausgeschlossen` (nur Klage nach § 35).
    * @key p40/abs1/satz1
    * @key p40/abs2 -/
def einstellung40 (s : Sicht5b) (k : Fristkalender) (a : Akt1) (entstehung gebrauchBis ereignis bewilligung entscheidung : KalenderTag)
    (g : Grund40) (streitig : Wertung) : Ausgang :=
  let rechtsprechungAus : Bool := match s, g with
    | .rechtsprechung, .abtretung => true
    | .rechtsprechung, .ausgleichDerGesellschaft => true
    | .rechtsprechung, .verjaehrung => true
    | _, _ => false
  let w := Wertung.und (grund40 k ereignis bewilligung entscheidung g) (nachStichtag35 a entstehung gebrauchBis ereignis)
  if rechtsprechungAus then .ausgeschlossen
  else if streitig = .ja then .ausgeschlossen
  else if w = .nein then .nichtGeregelt
  else if streitig = .offen ∨ w = .offen then .offen
  else .besteht

/-- **§ 40 Abs 1 Satz 2 und 3:** Hat der Entscheidung über den Antrag eine Einvernehmung des betreibenden Gläubigers voranzugehen? Ja (`besteht`); wird die Befriedigung oder Erklärung des Gläubigers durch unbedenkliche Urkunden dargetan (Wertung; was unbedenklich ist: OGH RS0001391, RS0001395), ‚kann … abgesehen werden‘: die Pflicht entfällt (‚nicht geregelt‘).
    * @key p40/abs1/satz2
    * @key p40/abs1/satz3 -/
def einvernehmung40 (unbedenklicheUrkunden : Wertung) : Ausgang :=
  match unbedenklicheUrkunden with
  | .ja => .nichtGeregelt
  | .nein => .besteht
  | .offen => .offen

/-! ## Einschränkung (§ 41) und Beendigung (§ 41a) -/

/-- Wie weit der Einstellungsgrund reicht (§ 41 Abs 1). -/
inductive Umfang41 where
  /-- Für die ganze Exekution. -/
  | ganz
  /-- Nur hinsichtlich einzelner der in Exekution gezogenen Gegenstände. -/
  | einzelneGegenstaende
  /-- Nur für einen Teil des vollstreckbaren Anspruchs. -/
  | teilDesAnspruchs
  deriving DecidableEq, Repr

/-- Was das Gericht anordnet (§ 41 Abs 1). -/
inductive Massnahme41 where
  | einstellung
  | einschraenkung
  deriving DecidableEq, Repr

/-- **§ 41 Abs 1:** Ist die Maßnahme anzuordnen? `grund` ist der Ausgang eines Einstellungsgrunds der §§ 35 bis 37, 39 und 40 (etwa `Einwendungen35.einstellungNachKlage35`, `einstellung39`, `einstellung40`). Reicht er für die ganze Exekution, gilt er für die Einstellung, über die Einschränkung sagt Abs 1 nichts. Reicht er nur für einzelne Gegenstände oder einen Teil des Anspruchs, hat ‚statt der Einstellung‘ eine verhältnismäßige Einschränkung stattzufinden: die Einschränkung wie der Grund, die Einstellung `ausgeschlossen`, wo der Grund `besteht` (`offen` bleibt `offen`).
    * @key p41/abs1 -/
def massnahme41 (grund : Ausgang) (u : Umfang41) (m : Massnahme41) : Ausgang :=
  match u, m with
  | .ganz, .einstellung => grund
  | .ganz, .einschraenkung => .nichtGeregelt
  | _, .einschraenkung => grund
  | _, .einstellung => match grund with
    | .besteht => .ausgeschlossen
    | g => g

/-- **§ 41 Abs 2 Satz 1:** Ist die Exekution einzuschränken, weil sie in größerem Umfang vollzogen wurde, als zur vollständigen Befriedigung notwendig ist? `deckungen`: die Deckung je vollzogener Exekution in Cent; zusammengezählt auch über mehrere Exekutionen auf Grund desselben Titels zur Hereinbringung derselben Forderung (OGH RS0116017), ohne erlegte Sicherheiten (OGH RS0116018). Übersteigt die Summe die Forderung samt Nebengebühren und Kosten (`forderung`), `besteht`; sonst ‚nicht geregelt‘. Keine vollzogene Exekution oder eine Forderung null: `none`.
    * @key p41/abs2/satz1 -/
def ueberdeckung41 (deckungen : List Nat) (forderung : Nat) : Option Ausgang :=
  if deckungen = [] ∨ forderung = 0 then none
  else some (if forderung < deckungen.foldr (· + ·) 0 then .besteht else .nichtGeregelt)

/-- **§ 41 Abs 2 Satz 2:** Hat der Entscheidung über einen Antrag auf Einschränkung wegen Überdeckung eine Einvernehmung des betreibenden Gläubigers voranzugehen? Bei einem darauf gerichteten Antrag `besteht` (anders als § 40 Abs 1 Satz 3 ohne Ausnahme für Urkunden); ohne Antrag sagt der Satz nichts.
    * @key p41/abs2/satz2 -/
def einvernehmung41 (antrag : Bool) : Ausgang :=
  if antrag then .besteht else .nichtGeregelt

/-- **§ 41a Satz 1:** Hat das Gericht die Beendigung des Exekutionsverfahrens wegen Geldforderungen festzustellen? Auf Antrag, wenn sämtliche Forderungen samt Nebengebühren, zu deren Hereinbringung das Verfahren geführt wurde, in diesem Verfahren getilgt sind: `besteht`. Je Forderung das Paar (Betrag samt Nebengebühren, in diesem Verfahren getilgt), in Cent. Ohne Antrag oder bei einem Rest sagt der Satz nichts. Keine Forderung, ein Betrag null oder mehr getilgt als geschuldet: `none`.
    * @key p41a/t1/satz1 -/
def beendigung41a (antrag : Bool) (forderungen : List (Nat × Nat)) : Option Ausgang :=
  if forderungen = [] ∨ forderungen.any (fun p => p.1 = 0 || p.1 < p.2) then none
  else some (if antrag && forderungen.all (fun p => p.1 = p.2) then .besteht else .nichtGeregelt)

/-- Was gegen die Feststellung nach § 41a unternommen wird. -/
inductive Behelf41a where
  /-- Ein Rechtsmittel. -/
  | rechtsmittel
  /-- Ein Antrag auf Abänderung. -/
  | abaenderungsantrag
  deriving DecidableEq, Repr

/-- **§ 41a Satz 2:** Ein Rechtsmittel gegen die Entscheidung ist unzulässig (`ausgeschlossen`); sie kann jederzeit auf Antrag abgeändert werden (`besteht`).
    * @key p41a/t1/satz2 -/
def behelf41a : Behelf41a → Ausgang
  | .rechtsmittel => .ausgeschlossen
  | .abaenderungsantrag => .besteht


/-! ## Sätze -/

/-- **§ 39 Abs 1, Ziffern (für alle Tatsachen):** Jeder Fall gehört zu seiner Ziffer. -/
theorem grund39_je_ziffer :
    (∀ w, (Fall39.z1 w).grund = .z1) ∧ (∀ w, (Fall39.z2 w).grund = .z2) ∧ (∀ t w, (Fall39.z3 t w).grund = .z3) ∧
    (∀ e, (Fall39.z4 e).grund = .z4) ∧ (∀ w, (Fall39.z5 w).grund = .z5) ∧ (∀ e v, (Fall39.z6 e v).grund = .z6) ∧
    (∀ w e a, (Fall39.z7 w e a).grund = .z7) ∧ (∀ x y, (Fall39.z8 x y).grund = .z8) ∧ (∀ w, (Fall39.z9 w).grund = .z9) ∧
    (∀ g b, (Fall39.z10 g b).grund = .z10) ∧ (∀ w, (Fall39.z11 w).grund = .z11) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> rfl

/-- **§ 39 Abs 2 Satz 1 (für alle Ziffern):** Nur auf Antrag genau in den Fällen der Z 1, 6 und 7. -/
theorem nurAufAntrag39_genau (g : Grund39) : nurAufAntrag39 g = true ↔ g = .z1 ∨ g = .z6 ∨ g = .z7 := by
  cases g <;> decide

/-- **§ 39 Abs 1, Tatbestände:** Z 4 nur nach der Erklärung ‚nicht verwendbar‘; Z 8 an der Grenze: Ertrag gleich den Kosten (1 000 Euro) `ja`, um einen Cent höher `nein`; Z 10 bei fehlender Deckung oder fehlender Bestätigung; Z 3 nur bei einem Titel nach § 2 ZPO. -/
theorem tatbestand39_beispiele :
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z4 .nichtVerwendbar) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z4 .verwendbar) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z4 .ausstehend) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z8 100000 100000) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z8 100001 100000) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z10 .ja .ja) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z10 .nein .ja) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z10 .ja .nein) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z10 .ja .offen) = .offen ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z3 true .ja) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z3 false .ja) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .offen) = .offen ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z2 .ja) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z5 .nein) = .nein ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z9 .ja) = .ja ∧
    tatbestand39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z11 .ja) = .ja := by decide

/-- **§ 39 Abs 1 Z 6 (je Sicht, Feiertag):** Verzicht auf den Vollzug bis Dienstag, 8. 12. 2026, Bewilligung am 1. 12.: Entscheidung am 8. 12. `ja`, am 9. 12. `offen`, am 10. 12. `offen` (zur Bewilligung lief die Frist noch, zur Entscheidung nicht mehr: die Lesarten des Bezugstags weichen ab). Bewilligung und Entscheidung am 10. 12.: `nein`. Einverständnis mit dem Innehalten: Wortlaut `offen`, Rechtsprechung `nein` (RS0000598). -/
theorem erklaerung39_sichten :
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 8) (.verzichtBis (kt 2026 12 8)) = .ja ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 9) (.verzichtBis (kt 2026 12 8)) = .offen ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 10) (.verzichtBis (kt 2026 12 8)) = .offen ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 10) (kt 2026 12 10) (.verzichtBis (kt 2026 12 8)) = .nein ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 10) .zurueckgezogen = .ja ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 10) .verzichtUeberhaupt = .ja ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 10) .abgestanden = .ja ∧
    erklaerung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 10) .einverstandenMitInnehalten = .offen ∧
    erklaerung39 .rechtsprechung kalender2026 (kt 2026 12 1) (kt 2026 12 10) .einverstandenMitInnehalten = .nein := by decide

/-- **Bezugstag der ‚einstweilen noch nicht abgelaufenen Frist‘ (§ 39 Abs 1 Z 6 und § 40 Abs 1, je Lesart):** Verzicht bis Montag, 30. 11. 2026 (Werktag), Bewilligung am 20. 11., Entscheidung über die Einstellung am 15. 12.: Zur Bewilligung läuft die Frist noch, zur Entscheidung ist sie abgelaufen. Die Erklärung nach Z 6 ist daher `offen`, ebenso die Einstellung nach § 39 auf Antrag und nach § 40 (Befriedigung nicht streitig, Gericht vor Erlassung eines Vergleichs vom 1. 6. 2026). Entscheidung am 30. 11.: beide Lesarten `ja`, die Einstellung `besteht`. Bewilligung am 1. 12.: beide `nein`, § 39 und § 40 sagen nichts (‚nicht geregelt‘). -/
theorem einstellung39_40_bezugstag :
    erklaerung39 .wortlaut kalender2026 (kt 2026 11 20) (kt 2026 12 15) (.verzichtBis (kt 2026 11 30)) = .offen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 11 20) (kt 2026 12 15) (.z6 (.verzichtBis (kt 2026 11 30)) false) .antrag = .offen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 11 20) (kt 2026 11 30) (.z6 (.verzichtBis (kt 2026 11 30)) false) .antrag = .besteht ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 15) (.z6 (.verzichtBis (kt 2026 11 30)) false) .antrag = .nichtGeregelt ∧
    grund40 kalender2026 (kt 2026 6 2) (kt 2026 11 20) (kt 2026 12 15) (.verzicht (some (kt 2026 11 30))) = .offen ∧
    grund40 kalender2026 (kt 2026 6 2) (kt 2026 11 20) (kt 2026 11 30) (.verzicht (some (kt 2026 11 30))) = .ja ∧
    grund40 kalender2026 (kt 2026 6 2) (kt 2026 12 1) (kt 2026 12 15) (.verzicht (some (kt 2026 11 30))) = .nein ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 11 20) (kt 2026 12 15)
      (.verzicht (some (kt 2026 11 30))) .nein = .offen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 11 20) (kt 2026 11 30)
      (.verzicht (some (kt 2026 11 30))) .nein = .besteht := by decide

/-- **Sichten zu § 39 Abs 1 Z 7 und § 12 (für alle Sichten und Wertungen):** `sicht7` übersetzt jede Sicht in dieselbe Sicht von `Bewilligung7`; für die Ausübung durch Erfüllung gehen die Sichten des § 12 nicht auseinander, `wahlrecht39` ist daher in beiden Sichten gleich. -/
theorem sicht7_wahlrecht39 (w : Bool) (e a : Wertung) :
    sicht7 .wortlaut = .wortlaut ∧ sicht7 .rechtsprechung = .rechtsprechung ∧
    wahlrecht39 .wortlaut w e a = wahlrecht39 .rechtsprechung w e a := by
  refine ⟨rfl, rfl, ?_⟩
  cases e <;> rfl

/-- **§ 39 Abs 1 Z 7 mit § 12 Abs 2:** Wahlschuld, andere Leistung bewirkt, Gläubiger hat noch nichts empfangen: `ja`; hat er die gewählte Leistung empfangen: `nein`; offen: `offen`; keine Wahlschuld: `nein`. -/
theorem wahlrecht39_beispiele :
    wahlrecht39 .wortlaut true .nein .ja = .ja ∧ wahlrecht39 .rechtsprechung true .nein .ja = .ja ∧
    wahlrecht39 .wortlaut true .ja .ja = .nein ∧ wahlrecht39 .wortlaut true .offen .ja = .offen ∧
    wahlrecht39 .wortlaut false .nein .ja = .nein ∧ wahlrecht39 .wortlaut true .nein .nein = .nein := by decide

/-- **§ 39 Abs 2 Satz 1 und 2 (je Sicht):** Z 1 auf Antrag `besteht`, von Amts wegen `ausgeschlossen`; die Anzeige des Drittschuldners bei Exekution auf Geldforderungen gilt als Antrag, sonst nicht; Antrag des Zessionars: Wortlaut `offen`, Rechtsprechung `ausgeschlossen`. Z 2 von Amts wegen `besteht`. Kein Tatbestand: ‚nicht geregelt‘. Z 6 nach Beginn der Versteigerung: Wortlaut `besteht`, Rechtsprechung `ausgeschlossen` (RS0001493), beide `offen`. -/
theorem einstellung39_sichten :
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) .antrag = .besteht ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) .vonAmtsWegen = .ausgeschlossen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) (.anzeigeDrittschuldner true) = .besteht ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) (.anzeigeDrittschuldner false) = .ausgeschlossen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) .zessionar = .offen ∧
    einstellung39 .rechtsprechung kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .ja) .zessionar = .ausgeschlossen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .offen) .antrag = .offen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z1 .nein) .vonAmtsWegen = .nichtGeregelt ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z2 .ja) .vonAmtsWegen = .besteht ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z7 true .nein .ja) .vonAmtsWegen = .ausgeschlossen ∧
    einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z6 .abgestanden true) .antrag = .besteht ∧
    einstellung39 .rechtsprechung kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z6 .abgestanden true) .antrag = .ausgeschlossen ∧
    einstellung39 .rechtsprechung kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z6 .abgestanden false) .antrag = .besteht ∧
    einstellungBeide39 kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z6 .abgestanden true) .antrag = .offen ∧
    einstellungBeide39 kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z6 .einverstandenMitInnehalten false) .antrag = .offen ∧
    einstellungBeide39 kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z8 0 100) .vonAmtsWegen = .besteht := by decide

/-- **§ 39 Abs 2 Satz 1 (für alle Fälle, Sichten und Tage):** Außer in den Fällen der Z 1, 6 und 7 rechnet die Einstellung von Amts wegen wie auf Antrag. -/
theorem einstellung39_amtswegig (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) (f : Fall39)
    (h : nurAufAntrag39 f.grund = false) :
    einstellung39 s k bewilligung tag f .vonAmtsWegen = einstellung39 s k bewilligung tag f .antrag := by
  cases f <;> simp_all [einstellung39, nurAufAntrag39, Fall39.grund]

/-- **§ 39 Abs 2 Satz 1 (für alle Fälle, Sichten und Tage):** In den Fällen der Z 1, 6 und 7 ist die Einstellung von Amts wegen ausgeschlossen, sobald der Tatbestand nicht feststehend fehlt. -/
theorem einstellung39_nur_auf_antrag (s : Sicht5b) (k : Fristkalender) (bewilligung tag : KalenderTag) (f : Fall39)
    (h : nurAufAntrag39 f.grund = true) (ht : tatbestand39 s k bewilligung tag f ≠ .nein) :
    einstellung39 s k bewilligung tag f .vonAmtsWegen = .ausgeschlossen := by
  simp [einstellung39, ht, h, antrag39]

/-- **§ 39 Abs 2 Satz 1 bis 3, Abs 3 und 5:** Einvernehmung nur von Amts wegen in Z 2 und 3 ohne rechtskräftige Entscheidung; Zustellung kann nur bei Z 6 unterbleiben; Verbindung mit der Klage gegen den Titel; kein Kostenersatz bei Einstellung auf Antrag des Verpflichteten. -/
theorem verfahren39_beispiele :
    einvernehmung39 .z2 .vonAmtsWegen false = .besteht ∧ einvernehmung39 .z3 .vonAmtsWegen false = .besteht ∧
    einvernehmung39 .z2 .vonAmtsWegen true = .nichtGeregelt ∧ einvernehmung39 .z2 .antrag false = .nichtGeregelt ∧
    einvernehmung39 .z8 .vonAmtsWegen false = .nichtGeregelt ∧
    zustellungUnterbleibt39 .z6 = .besteht ∧ zustellungUnterbleibt39 .z1 = .nichtGeregelt ∧
    verbindungMitKlage39 true = .besteht ∧ verbindungMitKlage39 false = .nichtGeregelt ∧
    kosten39 true true = .ausgeschlossen ∧ kosten39 false true = .nichtGeregelt ∧ kosten39 true false = .nichtGeregelt := by decide

/-- **§ 39 Abs 4 Satz 1 mit § 7 Abs 5 (für alle Ziffern):** Verbunden werden kann genau der Antrag nach Z 9. -/
theorem verbindung39_nur_z9 (g : Grund39) : verbindung39 g = .besteht ↔ g = .z9 := by
  cases g <;> decide

/-- **Abgleich § 39 Abs 4 Satz 2 mit § 7 Abs 5 (für alle Gerichte):** Werden die Anträge bei der für die Aufhebung zuständigen Stelle eingebracht, rechnen beide gleich: weiterzuleiten genau dann, wenn sie nicht das Exekutionsgericht ist. -/
theorem weiterleitung39_wie_7 (aufhebungsstelle exekutionsgericht : Nat) :
    weiterleitung39 aufhebungsstelle aufhebungsstelle exekutionsgericht
      = Bewilligung7.weiterleitung7 .einstellung39Z9 aufhebungsstelle exekutionsgericht := by
  by_cases h : aufhebungsstelle = exekutionsgericht <;>
    simp [weiterleitung39, Bewilligung7.weiterleitung7, Bewilligung7.verbindung7, h]

/-- **Abweichung § 39 Abs 4 Satz 2 und § 7 Abs 5:** Eingebracht beim Exekutionsgericht 2, Aufhebung beim Gericht 1: § 39 leitet den Aufhebungsantrag weiter (`besteht`), § 7 Abs 5 regelt nur den Einstellungsantrag (‚nicht geregelt‘). Beim Gericht 3, das für keinen zuständig ist: beide ‚nicht geregelt‘ bzw. § 7 `besteht`. -/
theorem weiterleitung39_und_7 :
    weiterleitung39 2 1 2 = .besteht ∧ Bewilligung7.weiterleitung7 .einstellung39Z9 2 2 = .nichtGeregelt ∧
    weiterleitung39 1 1 1 = .nichtGeregelt ∧
    weiterleitung39 3 1 2 = .nichtGeregelt ∧ Bewilligung7.weiterleitung7 .einstellung39Z9 3 2 = .besteht := by decide

/-- **§ 40 (je Sicht):** Gerichtlicher Vergleich vom 1. 6. 2026. Befriedigung am 2. 6.: `besteht`; am 1. 6. `offen`; am 31. 5. ‚nicht geregelt‘; streitige Tatumstände: `ausgeschlossen` (Verweisung auf den Rechtsweg). Stundung der Behörde: ‚nicht geregelt‘ (§ 45a Abs 2). Abtretung: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`. Urteil vom 1. 6. nach Schluss der Verhandlung am 15. 5.: Zahlung am 20. 5. `besteht`. Verzicht bis 8. 12. 2026, Bewilligung und Entscheidung am selben Tag: am 8. 12. `besteht`, am 9. 12. `offen` (Rahmen bis § 903 ABGB), am 10. 12. ‚nicht geregelt‘. -/
theorem einstellung40_beispiele :
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .nein = .besteht ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 1) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .nein = .offen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 31) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .nein = .nichtGeregelt ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .ja = .ausgeschlossen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .offen = .offen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) (.stundung false) .nein = .besteht ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) (.stundung true) .nein = .nichtGeregelt ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .abtretung .nein = .nichtGeregelt ∧
    einstellung40 .rechtsprechung kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .abtretung .nein = .ausgeschlossen ∧
    einstellung40 .rechtsprechung kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .ausgleichDerGesellschaft .nein = .ausgeschlossen ∧
    einstellung40 .rechtsprechung kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .verjaehrung .nein = .ausgeschlossen ∧
    einstellung40 .rechtsprechung kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 7 1) (kt 2026 7 1) .anderer .nein = .nichtGeregelt ∧
    einstellung40 .wortlaut kalender2026 (.urteil .ja .nein) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 5 20) (kt 2026 7 1) (kt 2026 7 1) .befriedigung .nein = .besteht ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 12 9) (kt 2026 12 9) (.verzicht (some (kt 2026 12 8))) .nein = .offen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 12 8) (kt 2026 12 8) (.verzicht (some (kt 2026 12 8))) .nein = .besteht ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2026 6 1) (kt 2026 5 15) (kt 2026 6 2) (kt 2026 12 10) (kt 2026 12 10) (.verzicht (some (kt 2026 12 8))) .nein = .nichtGeregelt := by decide

/-- **§ 40 Abs 1 Satz 4 mit § 499 Abs 1 (Grenztage):** Vergleich vom 1. 6. 2017, danach Stundung durch eine Behörde am 31. Juli 2017: `offen`; am 1. August 2017: ‚nicht geregelt‘ (es gilt § 45a Abs 2). Die Stundung durch den Gläubiger selbst führt an beiden Tagen zur Einstellung. -/
theorem stundung499_uebergang :
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2017 6 1) (kt 2017 6 1) (kt 2017 7 31) (kt 2026 7 1) (kt 2026 7 1) (.stundung true) .nein = .offen ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2017 6 1) (kt 2017 6 1) (kt 2017 8 1) (kt 2026 7 1) (kt 2026 7 1) (.stundung true) .nein = .nichtGeregelt ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2017 6 1) (kt 2017 6 1) (kt 2017 7 31) (kt 2026 7 1) (kt 2026 7 1) (.stundung false) .nein = .besteht ∧
    einstellung40 .wortlaut kalender2026 (.vergleichVorGericht .ja false) (kt 2017 6 1) (kt 2017 6 1) (kt 2017 8 1) (kt 2026 7 1) (kt 2026 7 1) (.stundung false) .nein = .besteht := by decide

/-- **Abgleich § 40 mit § 35 Abs 1 (für alle Titel, Tage, Gründe und Sichten):** Wo die Einstellung nach § 40 `besteht`, ist dieselbe Tatsache als Einwendung nach § 35 nicht präkludiert (‚nicht geregelt‘, wenn sie aufhebend oder hemmend ist): § 40 übernimmt den Zeitpunkt des § 35 Abs 1. -/
theorem einstellung40_und_35 (s : Sicht5b) (k : Fristkalender) (a : Akt1) (entstehung gebrauchBis ereignis bewilligung entscheidung : KalenderTag)
    (g : Grund40) (streitig : Wertung) (h : einstellung40 s k a entstehung gebrauchBis ereignis bewilligung entscheidung g streitig = .besteht) :
    Einwendungen35.einwendung35 a entstehung gebrauchBis ereignis .ja = .nichtGeregelt := by
  unfold einstellung40 at h
  unfold Einwendungen35.einwendung35
  cases h1 : grund40 k ereignis bewilligung entscheidung g <;> cases h2 : nachStichtag35 a entstehung gebrauchBis ereignis <;>
    cases streitig <;> simp_all [Wertung.und, notwendigeBedingung] <;> (split at h <;> simp_all)

/-- **§ 40 Abs 1 Satz 2 und 3, § 41 Abs 2 Satz 2:** Mit unbedenklichen Urkunden entfällt die Pflicht zur Einvernehmung nach § 40, nicht aber nach § 41 Abs 2. -/
theorem einvernehmung40_und_41 :
    einvernehmung40 .ja = .nichtGeregelt ∧ einvernehmung40 .nein = .besteht ∧ einvernehmung40 .offen = .offen ∧
    einvernehmung41 true = .besteht ∧ einvernehmung41 false = .nichtGeregelt := by decide

/-- **§ 41 Abs 1 mit § 36 Abs 3 (OGH RS0116291):** Wird der Impugnationsklage rechtskräftig nur zum Teil stattgegeben, sagt § 36 Abs 3 nichts; ist der Einstellungsgrund (hier die ganze Stattgebung für den einen Teil) auf einen Teil des Anspruchs beschränkt, ist einzuschränken statt einzustellen. Ein Grund für die ganze Exekution: Einstellung. -/
theorem massnahme41_beispiele :
    massnahme41 (Einwendungen35.einstellungNachKlage35 true .ganzStattgegeben) .teilDesAnspruchs .einschraenkung = .besteht ∧
    massnahme41 (Einwendungen35.einstellungNachKlage35 true .ganzStattgegeben) .teilDesAnspruchs .einstellung = .ausgeschlossen ∧
    massnahme41 (einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z2 .ja) .vonAmtsWegen) .einzelneGegenstaende .einschraenkung = .besteht ∧
    massnahme41 (einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z2 .ja) .vonAmtsWegen) .ganz .einstellung = .besteht ∧
    massnahme41 (einstellung39 .wortlaut kalender2026 (kt 2026 12 1) (kt 2026 12 1) (.z2 .ja) .vonAmtsWegen) .ganz .einschraenkung = .nichtGeregelt ∧
    massnahme41 .offen .einzelneGegenstaende .einstellung = .offen ∧
    massnahme41 .nichtGeregelt .teilDesAnspruchs .einstellung = .nichtGeregelt := by decide

/-- **§ 41 Abs 1 (für alle Gründe und Umfänge):** Einstellung und Einschränkung bestehen nie zugleich. -/
theorem massnahme41_nie_beide (g : Ausgang) (u : Umfang41) :
    ¬ (massnahme41 g u .einstellung = .besteht ∧ massnahme41 g u .einschraenkung = .besteht) := by
  cases g <;> cases u <;> decide

/-- **§ 41 Abs 2 Satz 1, Grenze:** Deckung aus zwei Exekutionen 5 000 und 3 000 Euro (zusammengezählt, RS0116017): Forderung 8 000 Euro ‚nicht geregelt‘, um einen Cent weniger `besteht`. Keine Exekution oder Forderung null: `none`. -/
theorem ueberdeckung41_grenze :
    ueberdeckung41 [500000, 300000] 800000 = some .nichtGeregelt ∧
    ueberdeckung41 [500000, 300000] 799999 = some .besteht ∧
    ueberdeckung41 [500000] 799999 = some .nichtGeregelt ∧
    ueberdeckung41 [] 800000 = none ∧ ueberdeckung41 [500000] 0 = none := by decide

/-- **§ 41a:** Zwei Forderungen ganz getilgt, auf Antrag: `besteht`; ein Cent Rest oder kein Antrag: ‚nicht geregelt‘; mehr getilgt als geschuldet, Betrag null oder keine Forderung: `none`. Rechtsmittel `ausgeschlossen`, Abänderungsantrag `besteht`. -/
theorem beendigung41a_beispiele :
    beendigung41a true [(100000, 100000), (5000, 5000)] = some .besteht ∧
    beendigung41a true [(100000, 99999), (5000, 5000)] = some .nichtGeregelt ∧
    beendigung41a false [(100000, 100000)] = some .nichtGeregelt ∧
    beendigung41a true [(100000, 100001)] = none ∧ beendigung41a true [(0, 0)] = none ∧
    beendigung41a true [] = none ∧
    behelf41a .rechtsmittel = .ausgeschlossen ∧ behelf41a .abaenderungsantrag = .besteht := by decide

end AustrianLawLean.EO.Einstellung39
