import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Organe
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.IO.InsolvenzGmbH
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Haftung der Geschäftsführer, Anmeldung von Gesellschafteränderungen, Stellvertreter, Prokura und Berichte an den Aufsichtsrat (§§ 25 bis 28a GmbHG)

Das Modul erfasst die Sorgfalt und die Haftung der Geschäftsführer gegenüber der Gesellschaft (§ 25 mit dem sicheren Hafen des Abs 1a, der Ersatzpflicht bei verbotener Verteilung und bei Zahlungen nach Insolvenzreife, dem Rechtsgeschäft mit der Gesellschaft, der Weisung, der Verjährung und dem Verzicht), die Anmeldung von Änderungen bei den Gesellschaftern zum Firmenbuch mit der Haftung dafür (§ 26), die Stellvertreter (§ 27), die Zuweisung von Geschäften und die Prokura (§ 28) und die Berichte an den Aufsichtsrat (§ 28a). Das ältere Modul `GmbHG.Organe` bildet § 25 vereinfacht ab und bleibt unverändert; Konsistenz und Abweichungen zeigen `organe_abgleich_hafen25`, `organe_abgleich25`, `anmeldung26_wie_gesamtvertretung` und `prokura28_wie_gesamtvertretung`. Die Verjährung nach § 25 Abs 6 rechnet über `Grundlagen.Fristende` mit offenem Rahmen, der Verzicht nach Abs 7 über `Anmeldung9.unwirksamerTeil10`, die Zahlungen nach Abs 3 Z 2 werden mit `IO.InsolvenzGmbH` verbunden.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 25 (`NOR40173820`), § 26 (`NOR12023013`), § 27 (`NOR12023014`), § 28 (`NOR12023015`), § 28a (`NOR12160327`).

Zitate:
* **§ 25 GmbHG:**
  * § 25 Abs 1: „Die Geschäftsführer sind der Gesellschaft gegenüber verpflichtet, bei ihrer Geschäftsführung die Sorgfalt eines ordentlichen Geschäftsmannes anzuwenden.“
  * § 25 Abs 1a: „Ein Geschäftsführer handelt jedenfalls im Einklang mit der Sorgfalt eines ordentlichen Geschäftsmannes, wenn er sich bei einer unternehmerischen Entscheidung nicht von sachfremden Interessen leiten lässt und auf der Grundlage angemessener Information annehmen darf, zum Wohle der Gesellschaft zu handeln.“
  * § 25 Abs 2: „Geschäftsführer, die ihre Obliegenheiten verletzen, haften der Gesellschaft zur ungeteilten Hand für den daraus entstandenen Schaden.“
  * § 25 Abs 3 Satz 1: „Insbesondere sind sie zum Ersatze verpflichtet, wenn“
  * § 25 Abs 3 Z 1: „gegen die Vorschriften dieses Gesetzes oder des Gesellschaftsvertrages Gesellschaftsvermögen verteilt wird, namentlich Stammeinlagen oder Nachschüsse an Gesellschafter gänzlich oder teilweise zurückgegeben, Zinsen oder Gewinnanteile ausgezahlt, für die Gesellschaft eigene Geschäftsanteile erworben, zum Pfande genommen oder eingezogen werden;“
  * § 25 Abs 3 Z 2: „nach dem Zeitpunkte, in dem sie die Eröffnung des Insolvenzverfahrens zu begehren verpflichtet waren, Zahlungen geleistet werden.“
  * § 25 Abs 4: „Ein Geschäftsführer haftet der Gesellschaft auch für den ihr aus einem Rechtsgeschäfte erwachsenen Schaden, das er mit ihr im eigenen oder fremden Namen abgeschlossen hat, ohne vorher die Zustimmung des Aufsichtsrates oder, wenn kein Aufsichtsrat besteht, sämtlicher übriger Geschäftsführer erwirkt zu haben.“
  * § 25 Abs 5: „Soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist, wird die Verpflichtung der Geschäftsführer dadurch nicht aufgehoben, daß sie in Befolgung eines Beschlusses der Gesellschafter gehandelt haben.“
  * § 25 Abs 6: „Die Ersatzansprüche verjähren in fünf Jahren.“
  * § 25 Abs 7: „Auf diese Ersatzansprüche finden die Bestimmungen des § 10, Absatz 6, Anwendung.“
* **§ 26 GmbHG:**
  * § 26 Abs 1 Satz 1: „Sobald der Gesellschaft der Übergang eines Geschäftsanteils, die Änderung des Namens, der für Zustellungen maßgeblichen Anschrift, einer Stammeinlage oder der geleisteten Einzahlungen eines Gesellschafters nachgewiesen wird, haben die Geschäftsführer in der zur Vertretung notwendigen Anzahl diese Tatsachen unverzüglich zum Firmenbuch anzumelden.“
  * § 26 Abs 1 Satz 2: „Weiters haben sie jede Änderung der für Zustellungen an die Gesellschaft maßgeblichen Anschrift unverzüglich anzumelden.“
  * § 26 Abs 2 Satz 1: „Die Geschäftsführer haften für einen Schaden zur ungeteilten Hand, der durch schuldhaft falsche Angaben nach Abs. 1 oder eine schuldhaft verzögerte Einreichung dieser Angaben verursacht wurde; für die falsche oder verzögerte Angabe der für Zustellungen maßgeblichen Anschrift eines Gesellschafters jedoch nur bei grobem Verschulden.“
  * § 26 Abs 2 Satz 2: „Ersatzansprüche der Gesellschaft verjähren in fünf Jahren nach Anmeldung der Angaben nach Abs. 1 zum Firmenbuch, Ersatzansprüche Dritter nach den allgemeinen Verjährungsregeln.“
* **§ 27 GmbHG:**
  * § 27: „Die für die Geschäftsführer gegebenen Vorschriften gelten auch für die Stellvertreter der Geschäftsführer.“
* **§ 28 GmbHG:**
  * § 28 Abs 1 Satz 1: „Der Betrieb von Geschäften der Gesellschaft sowie die Vertretung der Gesellschaft in diesem Geschäftsbetriebe kann auch einzelnen Geschäftsführern und sonstigen Bevollmächtigten oder Beamten der Gesellschaft zugewiesen werden.“
  * § 28 Abs 1 Satz 2: „In diesem Falle bestimmt sich ihre Befugnis nach der ihnen erteilten Vollmacht; sie erstreckt sich im Zweifel auf alle Rechtshandlungen, welche die Ausführung derartiger Geschäfte gewöhnlich mit sich bringt.“
  * § 28 Abs 2: „Wenn der Gesellschaftsvertrag nichts anderes bestimmt, kann die Bestellung eines Prokuristen nur durch sämtliche Geschäftsführer, der Widerruf der Prokura durch jeden Geschäftsführer erfolgen.“
* **§ 28a GmbHG:**
  * § 28a Abs 1 Satz 1: „Die Geschäftsführer haben dem Aufsichtsrat mindestens einmal jährlich über grundsätzliche Fragen der künftigen Geschäftspolitik des Unternehmens zu berichten sowie die künftige Entwicklung der Vermögens-, Finanz- und Ertragslage anhand einer Vorschaurechnung darzustellen (Jahresbericht).“
  * § 28a Abs 1 Satz 2: „Die Geschäftsführer haben weiters dem Aufsichtsrat regelmäßig, mindestens vierteljährlich, über den Gang der Geschäfte und die Lage des Unternehmens im Vergleich zur Vorschaurechnung unter Berücksichtigung der künftigen Entwicklung zu berichten (Quartalsbericht).“
  * § 28a Abs 1 Satz 3: „Bei wichtigem Anlaß ist dem Vorsitzenden des Aufsichtsrats unverzüglich zu berichten; ferner ist über Umstände, die für die Rentabilität oder Liquidität der Gesellschaft von erheblicher Bedeutung sind, dem Aufsichtsrat unverzüglich zu berichten (Sonderbericht).“
  * § 28a Abs 2 Satz 1: „Der Jahresbericht und die Quartalsberichte sind schriftlich zu erstatten und auf Verlangen des Aufsichtsrats mündlich zu erläutern; sie sind jedem Aufsichtsratsmitglied auszuhändigen.“
  * § 28a Abs 2 Satz 2: „Die Sonderberichte sind schriftlich oder mündlich zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 25 (111 Treffer), § 26 (22 Treffer), § 27 (0 Treffer), § 28 (9 Treffer), § 28a (0 Treffer); dazu gezielt „GmbHG §25 Abs4“ (9 Treffer), „GmbHG §25 Abs5“ (3 Treffer), „GmbHG §25 Abs6“ (3 Treffer) und „GmbHG §25 Abs7“ (0 Treffer). Bei §§ 25 und 26 sind nur die ersten zehn Treffer gelesen, sonst alle. RS0059679 erscheint bei Abs 4 und Abs 5 und steht nur einmal. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 25, OGH **RS0023677** (`ECLI:AT:OGH0002:1969:RS0023677`, 6Ob159/69; 5Ob153/73; 2Ob220/73 (2Ob221/73); 8Ob65/76; 5Ob594/76; 8Ob46/77; 7Ob606/77; 5Ob511/78; 7Ob603/78; 8Ob117/78; 3Ob622/78; 1Ob545/80; 8Ob533/79; 2Ob169/80; 9Os43/80; 3Ob619/80; 1Ob533/81; 8Ob3/81; 8Ob517/81; 6Ob581/81; 2Ob243/80; 3Ob633/81; 1Ob606/82; 9Os68/82; 8Ob82/83; 7Ob610/85; 5Ob1301/85; 2Ob664/85; 2Ob625/86; 8Ob29/87; 7Ob726/88; 4Ob615/89; 2Ob553/90; 12Os135/91; 1Ob2269/96z; 1Ob214/99y; 10Ob26/01y; 14Os141/01; 6Ob196/05z; 7Ob219/06s; 4Ob220/08v; 1Ob51/12z; 4Ob5/13h; 4Ob151/15g; 4Ob176/15h; 8Ob62/16z; 6Ob75/18z; 4Ob222/18b; 10Ob100/18f; 6Ob168/19b; 1Ob53/25p; 9Ob39/26i; 2026-07-31): »Wer bei Ausübung der Tätigkeit als Geschäftsführer einer GmbH gegen die Gläubiger gerichtete strafbare Handlungen begeht, haftet persönlich gegenüber den Gläubigern für den Schaden.« Einordnung: Strafbare Handlungen gegen Gläubiger begründen eine persönliche Haftung gegenüber den Gläubigern; Außenhaftung, nicht § 25 (nicht modelliert).
* § 25, OGH **RS0023887** (`ECLI:AT:OGH0002:1983:RS0023887`, 6Ob688/83; 6Ob711/85; 2Ob97/89; 1Ob617/91; 3Ob531/93; 1Ob553/94; 1Ob2269/96z; 1Ob214/99y; 10Ob26/01y; 6Ob196/05z; 7Ob219/06s; 8Ob42/07w; 6Ob32/14w; 3Ob29/15h; 4Ob176/15h; 6Ob244/17a; 6Ob75/18z; 10Ob100/18f; 1Ob53/25p; 9Ob39/26i; 2026-07-31): »Die Gläubiger einer GmbH die für ihre Forderungen im Vermögen der Gesellschaft keine oder keine zureichende Deckung gefunden haben können den oder die Geschäftsführer der Gesellschaft nach allgemeinen schadenersatzrechtlichen Grundsätzen (§§ 1293 ff ABGB) auf Ersatz des Schadens in Anspruch nehmen, den ihnen die organschaftlichen Vertreter durch schuldhafte Verletzung eines gerade oder auch zum Schutz der Gesellschaftsgläubiger erlassenen Gesetzes zugefügt haben.« Einordnung: Außenhaftung gegenüber Gläubigern nach §§ 1293 ff ABGB bei Verletzung von Schutzgesetzen; nicht § 25 (nicht modelliert).
* § 25, OGH **RS0023825** (`ECLI:AT:OGH0002:1979:RS0023825`, 3Ob622/79; 8Ob517/81; 3Ob633/81; 9Os142/82; 11Os73/84; 1Ob608/87; 1Ob526/89; 2Ob574/88; 4Ob615/89; 6Ob14/00b; 6Ob77/00t; 6Ob5/00d; 6Ob124/05m; 3Ob230/12p; 10Ob58/12w; 10Ob56/12a; 3Ob231/12k; 6Ob88/13d; 6Ob112/25a; 2026-06-30): »Eine Arbeitsaufteilung zwischen mehreren Geschäftsführern bewirkt nicht, dass ein Geschäftsführer sich nur noch auf sein eigenes Arbeitsgebiet beschränken darf und sich um die Tätigkeit der anderen Geschäftsführer nicht mehr zu kümmern braucht. Auch bei einer - zulässigen - Geschäftsverteilung obliegt jedem Geschäftsführer die Pflicht zur Überwachung der anderen. Von den jedem Geschäftsführer obliegenden gesetzlichen zwingenden Pflichten kann eine Geschäftsverteilung niemals befreien. Hierher gehören die Pflicht der Geschäftsführer, für die Führung der erforderlichen Bücher der Gesellschaft Sorge zu tragen sowie die Pflichten zur Aufstellung des Geschäftsabschlusses (§ 22 Abs 1 GmbHG) und zur rechtzeitigen Anmeldung eines Insolvenzverfahrens nach § 85 Abs 1 GmbHG.« Einordnung: Eine Geschäftsverteilung befreit nicht von der Überwachung und von zwingenden Pflichten; im Modell steckt das in der Wertung, ob eine Obliegenheit verletzt ist (`ersatzpflicht25`).
* § 25, OGH **RS0049458** (`ECLI:AT:OGH0002:1973:RS0049458`, 1Ob179/73; 1Ob144/01k; 6Ob58/20b; 9ObA88/24t; 6Ob58/25k; 2026-02-24): »Auch gewagte Geschäfte, die der Vorstand vorgenommen hat, sind diesem nicht immer als Verschulden anzulasten. Eine Sorgfaltsverletzung liegt daher nicht vor, wenn im Zeitpunkt der Vornahme des Geschäfts die Möglichkeit oder die naheliegende Wahrscheinlichkeit bestand, daß sich das Geschäft für die Gesellschaft als günstig erweisen werde.« Einordnung: Gewagte Geschäfte sind keine Sorgfaltsverletzung, wenn ein günstiger Ausgang möglich oder naheliegend war; Maßstab der Wertung nach Abs 1 (`sorgfaltsgemaess25`).
* § 25, OGH **RS0049459** (`ECLI:AT:OGH0002:1973:RS0049459`, 1Ob179/73; 1Ob144/01k; 8Ob262/02s; 3Ob287/02f; 6Ob160/15w; 6Ob69/20w; 6Ob58/20b; 6Ob218/20g; 8ObA109/20t; 9ObA88/24t; 17Ob8/25p; 6Ob58/25k; 6Ob233/24v; 2026-02-24): »Das Vorstandsmitglied ist auch bei nur leichtem Verschulden zum Ersatz des von ihm herbeigeführten Schadens verpflichtet, seine Haftung ist aber keine Erfolgshaftung.« Einordnung: Haftung schon bei leichtem Verschulden, keine Erfolgshaftung; das Modell verlangt eine Obliegenheitsverletzung, nicht bloß einen Schaden (`ersatzpflicht25`).
* § 25, OGH **RS0118177** (`ECLI:AT:OGH0002:2003:RS0118177`, 1Ob20/03b; 6Ob198/15h; 6Ob84/16w; 9ObA136/19v; 8ObA109/20t; 9ObA88/24t; 6Ob58/25k; 2026-02-24): »Der Sorgfaltsmaßstab für den Geschäftsführer ist den Fähigkeiten und Kenntnissen, die von einem Geschäftsführer in dem betreffenden Geschäftszweig und nach der Größe des Unternehmens üblicherweise erwartet werden können, zu entnehmen; er darf nicht überspannt werden. Hier: Verwahrungspflicht eines Geschäftsführers hinsichtlich eines von ihm kassierten Geldbetrages.« Einordnung: Objektiver Sorgfaltsmaßstab nach Geschäftszweig und Größe; Inhalt der Wertung nach Abs 1 (`sorgfaltsgemaess25`).
* § 25, OGH **RS0059528** (`ECLI:AT:OGH0002:1990:RS0059528`, 8Ob624/88; 3Ob34/97i; 1Ob144/01k; 3Ob287/02f; 6Ob139/15g; 6Ob84/16w; 9ObA136/19v; 8ObA109/20t; 9ObA88/24t; 17Ob8/25p; 6Ob58/25k; 2026-02-24): »Die Haftung nach § 25 Abs 1 GmbHG begründet eine organisationsrechtliche Verantwortung der Geschäftsführer. Eine (reine) Erfolgshaftung trifft die Geschäftsführer im Rahmen des § 25 GmbHG freilich nicht, denn das unternehmerische Risiko trägt die Gesellschaft.« Einordnung: Organisationsrechtliche Verantwortung, keine Erfolgshaftung; wie RS0049459.
* § 25, OGH **RS0026773** (`ECLI:AT:OGH0002:1979:RS0026773`, 5Ob686/78; 8Ob505/80; 1Ob676/84 (1Ob677/84); 3Ob287/02f; 6Ob171/15p; 6Ob198/15h; 6Ob11/18p; 6Ob21/20m; 6Ob233/24v; 2026-01-28): »Der Geschäftsführer einer GmbH hat nicht bloß für die in eigenen Angelegenheiten geübte Sorgfalt einzustehen; der Maßstab der Diligenzpflicht ist vielmehr ein objektiver, wobei diejenigen Kenntnisse und Fähigkeiten vorausgesetzt werden, die für den Geschäftszweig der GmbH üblicherweise erforderlich sind. Handelt ein Geschäftsführer in Befolgung einer Gesellschafterweisung, wird er - soweit dadurch nicht Gläubigerrechte verkürzt werden (§ 25 Abs 5 GmbHG) - in der Regel von seiner Haftung gegenüber der GmbH befreit sein. Dies gilt auch bei konkludenter Zustimmung oder Genehmigung des Geschäftes durch die Gesellschafter.« Einordnung: Objektiver Maßstab; eine Weisung der Gesellschafter befreit in der Regel, soweit Gläubigerrechte nicht verkürzt werden (siehe Spannung zu Abs 5, `befreiungDurchWeisung25`).
* § 25, OGH **RS0019621** (`ECLI:AT:OGH0002:1982:RS0019621`, 3Ob647/82; 1Ob576/85; 3Ob521/84; 11Os158/88; 11Os50/90; 3Ob2106/96v; 9ObA136/99m; 4Ob71/00w; 8Ob22/05a; 5Ob153/08y; 7Ob254/09t; 5Ob179/09y; 5Ob39/10m; 2Ob52/16k; 5Ob146/17g; 5Ob37/20g; 5Ob48/21a; 6Ob55/24t; 3Ob160/25p; 2025-10-28): »Nach herrschender Terminologie werden unter dem Oberbegriff des Insichgeschäftes zwei Fälle verstanden: a) das Selbstkontrahieren (auch Selbstkontrahieren im engeren Sinn), wenn der Vertreter ein Geschäft für den Vertretenen mit sich selbst abschließt, also dieselbe Person auf der einen Seite als Vertreter, auf der anderen Seite im eigenen Namen handelt und b) die Doppelvertretung oder Mehrfachvertretung, wenn ein Vertreter für zwei (oder mehrere) Vertretene, für die er vertretungsberechtigt ist, ein Geschäft abschließt, wenn also dieselbe Person beide Seiten vertritt.« Einordnung: Begriff des Insichgeschäfts (Selbstkontrahieren, Doppelvertretung); Hintergrund zu Abs 4, im Modell das Rechtsgeschäft mit der Gesellschaft (`haftungAbs4_25`).
* § 25, OGH **RS0019350** (`ECLI:AT:OGH0002:1982:RS0019350`, 3Ob647/82; 3Ob521/84; 9ObA141/95; 4Ob2024/96t; 3Ob2106/96v; 6Ob175/98y; 6Ob73/99z; 9ObA136/99m; 5Ob99/02y; 4Ob113/04b; 6Ob298/05z; 5Ob39/10m; 2Ob52/16k; 5Ob48/21a; 6Ob55/24t; 3Ob160/25p; 2025-10-28): »Zumindest folgende Voraussetzungen müssen erfüllt sein, damit ein Insichgeschäft rechtswirksam ist: Das Insichgeschäft muss von dem gefährdeten Machtgeber entweder durch vorher erteilte Einwilligung oder durch nachträgliche Genehmigung gedeckt sein, Dabei kann diese Zustimmung oder Genehmigung nicht wiederum vom Vertreter erteilt werden.« Einordnung: Wirksamkeit eines Insichgeschäfts durch vorherige Einwilligung oder nachträgliche Genehmigung; betrifft die Wirksamkeit, nicht die Haftung nach Abs 4 (nicht modelliert).
* § 26, OGH **RS0110249** (`ECLI:AT:OGH0002:1998:RS0110249`, 8ObA132/98i; 8ObA230/98a; 9ObA57/06g; 3Ob149/08w; 8Ob139/22g; 2Ob16/26f; 2026-05-19): »Eine Verletzung der Pflicht, Änderungen der Geschäftsanschrift einer GmbH dem Firmenbuchgericht bekanntzugeben, bewirkt nicht, dass an die noch im Firmenbuch eingetragene Adresse durch Hinterlegung in analoger Anwendung des § 8 Abs 2 ZustG ein ein Verfahren einleitender Schriftsatz wirksam zugestellt werden könnte.« Einordnung: Folge einer unterlassenen Anmeldung der Geschäftsanschrift für die Zustellung; Zustellrecht, nicht modelliert.
* § 26, OGH **RS0059812** (`ECLI:AT:OGH0002:1959:RS0059812`, 5Ob381/59; 6Ob15/61; 6Ob812/77 (6Ob813/77); 6Ob36/85; 2Ob138/08w; 6Ob167/17b; 6Ob224/23v; 2024-11-06): »Der Anspruch auf Eintragung im Anteilbuch besteht nur gegenüber der Gesellschaft, nicht gegenüber dem Geschäftsführer, der nur ein Organ der Gesellschaft ist.« Einordnung: Anspruch auf Eintragung im Anteilbuch nur gegen die Gesellschaft; Anteilbuch nicht modelliert.
* § 26, OGH **RS0059827** (`ECLI:AT:OGH0002:1956:RS0059827`, 7Ob305/56; 2Ob341/58; 4Ob511/76 (4Ob512/76); 6Ob812/77 (6Ob813/77); 4Ob536/79; 6Ob36/85; 5Ob541/87; 1Ob533/90; 6Ob1013/92; 6Ob199/09x; 6Ob167/17b; 15Os58/21z; 6Ob224/23v; 2024-11-06): »Nach Lehre und Rechtsprechung wirkt die Eintragung im Anteilbuch deklarativ und bezieht sich nur auf das Verhältnis zwischen Gesellschafter und Gesellschaft. Ihr gegenüber ist nur der zur Ausübung der Gesellschafterrechte legitimiert, der im Anteilbuch eingetragen ist. Außerhalb der Gesellschaft vollzieht sich die Übertragung der Gesellschafterrechte, die mit dem Geschäftsanteil verbunden sind, bei Einhaltung der Formvorschrift des § 76 durchaus rechtswirksam unabhängig von der Eintragung im Anteilbuch (vgl auch 1 Ob 752/54).« Einordnung: Die Eintragung im Anteilbuch wirkt deklarativ; nicht modelliert.
* § 26, OGH **RS0107904** (`ECLI:AT:OGH0002:1997:RS0107904`, 6Ob2371/96m; 6Ob57/01b; 6Ob111/01v; 6Ob149/03k; 6Ob95/15m; 6Ob196/20x; 2021-02-18): »Für die Eintragung eines Überganges von Geschäftsanteilen an einer Gesellschaft mit beschränkter Haftung ist die Vorlage des diesem zugrundeliegenden Notariatsaktes nur dann erforderlich, wenn das Firmenbuchgericht anläßlich seiner amtswegigen Prüfungspflicht Bedenken gegen die Richtigkeit der dem Gesuch zugrundeliegenden Tatsachen hegt.« Einordnung: Vorlage des Notariatsakts bei der Eintragung eines Anteilsübergangs nur bei Bedenken des Gerichts; Firmenbuchverfahren, nicht modelliert.
* § 26, OGH **RS0059677** (`ECLI:AT:OGH0002:1961:RS0059677`, 6Ob15/61; 6Ob64/06i; 2Ob138/08w; 2008-08-14): »Die rechtsgültig vorgenommene Abtretung des Geschäftsanteiles erzeugt nur gegenüber der Gesellschaft, nicht aber gegenüber dem abtretenden Gesellschafter das Recht auf Eintragung des Überganges im Anteilsbuch.« Einordnung: Recht auf Eintragung des Übergangs nur gegenüber der Gesellschaft; nicht modelliert.
* § 26, OGH **RS0120857** (`ECLI:AT:OGH0002:2006:RS0120857`, 6Ob64/06i; 2006-04-06): »Gemäß § 367 EO bietet ein Exekutionstitel, in dem die Verpflichtung zur Anmeldung ausgesprochen wird, eine Grundlage für die Eintragung in das Firmenbuch; er ersetzt die Anmeldung. Für den Rückgriff auf § 354 EO besteht keine Grundlage.« Einordnung: Exekutionstitel ersetzt die Anmeldung (§ 367 EO); nicht modelliert.
* § 26, OGH **RS0114940** (`ECLI:AT:OGH0002:2001:RS0114940`, 6Ob57/01b; 6Ob111/01v; 6Ob169/01y; 6Ob163/02t; 6Ob149/03k; 6Ob7/04d; 2004-04-29): »Der Geschäftsführer einer Gesellschaft mbH hat vor der Anmeldung eines Gesellschafterwechsels die formelle und materielle Richtigkeit des Übertragungsaktes und seine Rechtswirksamkeit zu prüfen. Dem Geschäftsführer ist der Gesellschafterwechsel zumindest glaubhaft zu machen.« Einordnung: Der Geschäftsführer prüft vor der Anmeldung die Wirksamkeit des Übergangs; im Modell steckt das im Nachweis gegenüber der Gesellschaft (`anmeldepflicht26`).
* § 26, OGH **RS0118042** (`ECLI:AT:OGH0002:2003:RS0118042`, 6Ob149/03k; 2003-09-11): »1. Die Anmeldungspflicht des Gesellschafterwechsels einer Gesellschaft mbH (§ 26 Abs 1 GmbHG) ist mit Zwangsstrafen nach § 24 FBG durchzusetzen. Bei unvollständiger Anmeldung ist vor der Verhängung einer Zwangsstrafe ein Verbesserungsauftrag zu erteilen. 2. Die vereinfachte Anmeldung eines Gesellschafterwechsels (§ 11 FBG) kann auch durch einen bevollmächtigten Rechtsanwalt erfolgen. Die vorzulegende Spezialvollmacht muss die Unterschrift des Geschäftsführers der Gesellschaft aufweisen.« Einordnung: Durchsetzung der Anmeldepflicht mit Zwangsstrafen und Anmeldung durch Bevollmächtigte; Firmenbuchverfahren, nicht modelliert.
* § 26, OGH **RS0113392** (`ECLI:AT:OGH0002:2000:RS0113392`, 6Ob64/00f; 6Ob169/01y; 6Ob163/02t; 2002-08-29): »Die Anmeldung der Änderung des Namens eines Gesellschafters einer GmbH zur Eintragung in das Firmenbuch kann in der vereinfachten Form des § 11 FBG vom Geschäftsführer oder auch durch einen dazu bevollmächtigten Vertreter vorgenommen werden.« Einordnung: Anmeldung der Namensänderung in vereinfachter Form auch durch Bevollmächtigte; nicht modelliert.
* § 26, OGH **RS0113393** (`ECLI:AT:OGH0002:2000:RS0113393`, 6Ob64/00f; 2000-03-29): »Dass der Geschäftsführer für die Richtigkeit der angemeldeten Namensänderung eines Gesellschafters auch nach der Strafbestimmung des § 122 Abs 2 Z 2 GmbHG hafte, kann dem Gesetzeswortlaut nicht entnommen werden, der auf eine unrichtige Wiedergabe der Vermögenslage abstellt. Bei der Anmeldung der Änderung des Namens eines Gesellschafters genügt bei einer persönlichen Anmeldung die einfache Fertigung des Organs der Gesellschaft. Das Erfordernis der bloßen Schriftlichkeit bedeutet noch nicht den Ausschluss des Handelns durch einen Vertreter. Die Anmeldung ist nicht vertretungsfeindlich. Die Vollmacht ist schriftlich zu erteilen, sie bedarf nicht der öffentlich beglaubigten Form. Rechtsanwälte und Notare können sich ohne urkundlichen Nachweis auf eine erteilte Vollmacht berufen. Dies gilt auch für das außerstreitige Verfahren und damit auch im Firmenbuchverfahren.« Einordnung: Form der Anmeldung der Namensänderung und keine Strafhaftung nach § 122; nicht modelliert.
* § 28, OGH **RS0059852** (`ECLI:AT:OGH0002:1983:RS0059852`, 1Ob537/83; 2Ob549/90; 5Ob89/03d; 6Ob43/09f; 2Ob238/09b; 2010-09-15): »Neben der Erteilung von Prokuren und Handlungsvollmachten ist auch die Bestellung eines sogenannten Generalbevollmächtigten zulässig.« Einordnung: Neben Prokura und Handlungsvollmacht ist ein Generalbevollmächtigter zulässig; im Modell ein ‚sonstiger Bevollmächtigter‘ (`zuweisungMoeglich28`).
* § 28, OGH **RS0126309** (`ECLI:AT:OGH0002:2010:RS0126309`, 2Ob238/09b; 2010-09-15): »Wird zwischen zwei Gesellschaften vereinbart, dass wechselseitig keine Forderungen mehr zustehen sollen, so ist eine Vereinbarung dieses Inhalts im Zweifel zu den maßgeblichen „Rechtshandlungen, welche die Ausführung derartiger Geschäfte gewöhnlich mit sich bringt“, zu zählen.« Einordnung: Ein wechselseitiger Forderungsverzicht gehört im Zweifel zu den Rechtshandlungen, die solche Geschäfte gewöhnlich mit sich bringen; Inhalt der Wertung in `befugnis28`.
* § 28, OGH **RS0124999** (`ECLI:AT:OGH0002:2009:RS0124999`, 6Ob43/09f; 2009-04-16): »Die Erteilung der Einzelprokura an ein sonst nur kollektivvertretungsbefugtes Organ bei Personen- und Kapitalgesellschaften ist unzulässig.« Einordnung: Einzelprokura an ein nur gesamtvertretungsbefugtes Organ ist unzulässig; nicht modelliert (Inhalt der Prokura).
* § 28, OGH **RS0124267** (`ECLI:AT:OGH0002:2008:RS0124267`, 6Ob181/08y; 2008-10-01): »§ 28 Abs 2 zweiter Halbsatz GmbHG stellt keine Spezialnorm für das Firmenbuchverfahren nach dem FBG dar. Die Antragstellung beim Registergericht ist ein Vertretungsakt nach außen, für den eine im Gesellschaftsvertrag ausdrücklich angeordnete Gesamtvertretung auch dann einzuhalten ist, wenn die Befugnis zum Widerruf selbst jedem Gesellschafter zusteht.« Einordnung: Der Antrag auf Löschung der Prokura beim Firmenbuch folgt der Gesamtvertretung, auch wenn der Widerruf jedem Geschäftsführer zusteht; das Modell rechnet nur den Widerruf (`prokuraWiderruf28`), die Anmeldung nicht.
* § 28, OGH **RS0059882** (`ECLI:AT:OGH0002:1995:RS0059882`, 1Ob538/95; 1995-04-25): »Wenn sich die Geschäftsführer die Aufgaben nach Ressorts teilen, wird dies häufig auch als Ermächtigung oder als Erteilung einer Handlungsvollmacht (§ 28 Abs 1 GmbHG) aufzufassen sein.« Einordnung: Eine Ressortverteilung ist häufig als Ermächtigung nach Abs 1 aufzufassen; im Modell eine Zuweisung an einzelne Geschäftsführer (`zuweisungMoeglich28`).
* § 28, OGH **RS0006940** (`ECLI:AT:OGH0002:1986:RS0006940`, 6Ob36/85; 1986-10-16): »Eine vom Gericht angeordnete Eintragung der Erteilung einer (Gesamt-) Prokura kann vom Geschäftsführer und vom Gesellschafter mit Rekurs angefochten werden.« Einordnung: Rekurs gegen die Eintragung einer Prokura; Verfahren, nicht modelliert.
* § 28, OGH **RS0059945** (`ECLI:AT:OGH0002:1983:RS0059945`, 4Ob145/83; 1983-11-29): »Die im Gesellschaftsvertrag vorgesehenen Mitwirkung der Prokuristen an der Gesamtvertretung kann von den Geschäftsführern jederzeit dadurch verhindert werden, daß sie die Prokura der zu diesem Zweck bestellten Prokuristen - jedenfalls im Außenverhältnis wirksam - widerrufen, was bei der GmbH, wenn der Gesellschaftsvertrag nichts anderes bestimmt, sogar durch jeden Geschäftsführer allein geschehen kann.« Einordnung: Der Widerruf der Prokura durch jeden Geschäftsführer allein, wenn der Vertrag nichts anderes bestimmt; deckt sich mit `prokuraWiderruf28`.
* § 28, OGH **RS0059426** (`ECLI:AT:OGH0002:1983:RS0059426`, 1Ob537/83; 1983-04-13): »Eine vom Geschäftsführer der Gesellschaft für diese vor deren Eintragung ins Handelsregister gleichzeitig mit dem Gründungsvertrag erteilte Generalvollmacht wird mit der Eintragung der Gesellschaft wirksam, ohne daß es nach diesem Zeitpunkt eines Genehmigungsaktes bedürfte.« Einordnung: Vor der Eintragung erteilte Generalvollmacht wird mit der Eintragung wirksam; nicht modelliert.
* § 28, OGH **RS0059856** (`ECLI:AT:OGH0002:1952:RS0059856`, 1Ob133/52; 1952-02-20): »Bei der GmbH bedarf die Bestellung eines Prokuristen anders als bei der OHG für die Wirkung nach außen der Bestellung durch sämtliche Geschäftsführer, für das Innenverhältnis eines Gesellschafterbeschlusses.« Einordnung: Bestellung eines Prokuristen nach außen durch sämtliche Geschäftsführer, im Innenverhältnis Gesellschafterbeschluss; das Modell rechnet das Außenverhältnis (`prokuraBestellung28`), der Beschluss ist nicht modelliert.
* § 25 Abs 6, OGH **RS0121358** (`ECLI:AT:OGH0002:2006:RS0121358`, 9ObA148/05p; 2006-09-27): »Die Verjährungsfrist des § 25 Abs 6 GmbHG ist eine subjektive Frist, die entsprechend der Grundregel des § 1489 ABGB erst ab Kenntnis des Schadens und der Person des Schädigers zu laufen beginnt.« Einordnung: Die Frist beginnt mit Kenntnis von Schaden und Schädiger (§ 1489 ABGB); siehe Spannung, `klageRechtzeitig25AusFall`.
* § 25 Abs 6, OGH **RS0133277** (`ECLI:AT:OGH0002:2020:RS0133277`, 9ObA136/19v; 2020-08-26): »Bei § 25 GmbHG handelt es sich um eine gesetzlich zwingende Regelung, sodass die vertragliche Vereinbarung einer Verkürzung der in Abs 6 für die Geltendmachung von Ansprüchen vorgesehenen Frist von fünf Jahren unzulässig ist.« Einordnung: Eine vertragliche Verkürzung der fünf Jahre ist unzulässig; siehe Spannung, `fristvereinbarung25`.
* § 25 Abs 6, OGH **RS0034409** (`ECLI:AT:OGH0002:1966:RS0034409`, 8Ob276/66; 2Ob356/74; 6Ob3/15g), zum gleich gebauten § 84 Abs 6 AktG: »Bei Vorliegen der Voraussetzungen der dreißigjährigen Verjährung nach § 1489 ABGB findet die Verjährung nach § 84 Abs 6 AktG nicht statt.« Einordnung: Zum AktG; ob das auch die fünf Jahre des § 25 Abs 6 GmbHG verdrängt, hat keine gefundene Entscheidung ausgesprochen (siehe Spannungen und 8 Ob 522/84, `klageRechtzeitig25`). Am 25. Dezember 2026 ohne Treffer zur Frage für § 25 Abs 6: Rechtssätze ‚GmbHG §25‘ mit ‚dreißig‘, ‚dreißigjährige‘, ‚strafbar‘ (0), ‚1489‘ (2: RS0121358, RS0034493, beide ohne Antwort).
* § 25 Abs 6, OGH **8 Ob 522/84** (`ECLI:AT:OGH0002:1985:0080OB00522.84.0221.000`, 21. Februar 1985; Entscheidungstext), Anspruch einer GmbH gegen den früheren Geschäftsführer wegen Untreue (§ 153 StGB): »sodass hier die 30-jährige Verjährungsfrist des § 1489 ABGB gilt«. Einordnung: Lange Frist für den Anspruch gegen den Geschäftsführer bejaht; § 25 nennt die Entscheidung nur als Quelle der Sorgfaltspflicht, § 25 Abs 6 und die fünf Jahre nicht. Deshalb bleibt es bei `offen` (siehe Spannungen).
* § 25 Abs 6, OGH **RS0130665** (`ECLI:AT:OGH0002:2016:RS0130665`, 6Ob171/15p; 6Ob198/15h; 2016-08-30): »Auf Ersatzansprüche einer GmbH & Co KG gegen den Geschäftsführer der Komplementärgesellschaft kommt analog die fünfjährige Verjährungsfrist des § 25 Abs 6 GmbHG zur Anwendung.« Einordnung: Analoge Anwendung auf die GmbH & Co KG; nicht modelliert.
* § 25 Abs 5, OGH **RS0118354** (`ECLI:AT:OGH0002:2003:RS0118354`, 3Ob287/02f; 2003-10-22): »Voraussetzung für die Freistellung des Geschäftsführers von der Haftung gegenüber der Gesellschaft wegen Befolgung einer Weisung der Gesellschafter ist, dass es sich um keine rechtswidrige Weisung handelt. Im Fall eines Gesetzesverstoßes, der zur Nichtigkeit des Weisungsbeschlusses führt, ist der Geschäftsführer nicht gebunden. Nichtige Weisungsbeschlüsse lassen demnach die Haftung, weil nicht verbindlich, unberührt. Offen gelassen wurde hier, ob auch keine Folgepflicht bei Weisungen besteht, welche den Geschäftsführerpflichten widerstreiten oder gar die Existenz der Gesellschaft vernichten oder auch nur stark gefährden oder ob ein bloß anfechtbarer Weisungsbeschluss folgepflichtig macht.« Einordnung: Nichtige Weisungsbeschlüsse lassen die Haftung unberührt; siehe Spannung zu Abs 5, `befreiungDurchWeisung25`.
* § 25 Abs 5, OGH **RS0019361** (`ECLI:AT:OGH0002:1991:RS0019361`, 8Ob527/91; 1991-11-28): »Nachträgliche stillschweigende Genehmigung eines Insichgeschäfts: Die Genehmigung der übrigen Geschäftsführer genügt gemäß § 25 Abs 4 GmbHG; nicht notwendig ist es, daß alle Gesellschafter das Geschäft genehmigen.« Einordnung: Nachträgliche Genehmigung eines Insichgeschäfts durch die übrigen Geschäftsführer; betrifft die Wirksamkeit, Abs 4 verlangt für die Haftung ‚vorher‘ (Wortlautfrage, `haftungAbs4_25`).
* § 25 Abs 5, OGH **RS0059679** (`ECLI:AT:OGH0002:1959:RS0059679`, 5Ob202/59; 1959-06-17): »Die nach § 25 Abs 4 GmbHG verschärfte und nach § 25 Abs 5 GmbHG auf fünf Jahre verlängerter Haftung gilt nicht nur für die Fälle des dritten und vierten Absatzes.« Einordnung: Ältere Gliederung des § 25 (1959); die verschärfte Haftung und die fünf Jahre gelten über Abs 3 und 4 hinaus; im Modell gilt Abs 6 für alle Ersatzansprüche nach § 25 (`verjaehrungsende25`).
* § 25 Abs 4, OGH **RS0059772** (`ECLI:AT:OGH0002:1992:RS0059772`, 4Ob7/92; 6Ob298/05z; 5Ob39/10m; 8ObA87/13x; 9ObA121/15g; 6Ob11/18p; 6Ob95/23y; 2023-08-30): »Die Zustimmung oder Genehmigung zu einem Insich - Geschäft kann nicht wieder vom Vertreter erteilt werden; geht es um die Ausübung der Vertretungsmacht des Geschäftsführers einer GmbH, dann müssen vielmehr - ungeachtet der sonstigen Regelungen der Vertretung - alle übrigen Geschäftsführer zustimmen; ist nur ein einziger Geschäftsführer bestellt, dann muß entweder ein allfälliger Aufsichtsrat zustimmen, oder die Gesellschafter selbst müssen die Genehmigung erteilen, wozu allerdings die Einhaltung der für das Zustandekommen von Gesellschaftsbeschlüssen bestehenden Formvorschriften nicht erforderlich ist.« Einordnung: Zustimmung aller übrigen Geschäftsführer, beim einzigen Geschäftsführer des Aufsichtsrats oder der Gesellschafter; siehe Spannung zu Abs 4, `zustimmenderRechtsprechung25`.
* § 25 Abs 4, OGH **RS0060021** (`ECLI:AT:OGH0002:1971:RS0060021`, 1Ob243/71; 6Ob197/24z; 2025-01-17): »Die Vertretungsbefugnis des Geschäftsführers ist unbeschränkt und unbeschränkbar. Sie umfaßt demnach auch Handlungen, die ein Selbstkontrahieren des Geschäftsführers beinhalten. Einem Dritten kann die Gesellschaft ein im Innenverhältnis zum Geschäftsführer unzulässiges Selbstkontrahieren nur bei Arglist des Dritten entgegenhalten.« Einordnung: Unbeschränkte Vertretungsmacht auch beim Selbstkontrahieren; Außenwirkung, nicht modelliert.
* § 25 Abs 4, OGH **RS0028129** (`ECLI:AT:OGH0002:1950:RS0028129`, 1Ob318/50; 1Ob243/71; 5Ob18/76; 3Ob511/77; 5Ob640/78; 7Ob538/81; 5Ob4/82; 3Ob647/82; 7Ob718/83; 3Ob521/84; 5Ob83/87; 11Os50/90; 6Ob10/92; 4Ob555/94; 9ObA141/95; 4Ob2024/96t; 8Ob32/98h; 6Ob175/98y; 6Ob73/99z; 9ObA136/99m; 5Ob99/02y; 4Ob113/04b; 6Ob56/05m; 6Ob271/05d; 6Ob34/07d; 5Ob153/08y; 5Ob179/09y; 5Ob39/10m; 8ObA87/13x; 5Ob110/13g; 5Ob37/20g; 6Ob55/20m; 5Ob59/23x; 2023-04-25): »Selbstkontrahieren des Vertreters ist nur dann zulässig, wenn es der Machtgeber gestattet hat beziehungsweise nachträglich genehmigt, oder wenn jede Gefährdung des Machtgebers ausgeschlossen ist.« Einordnung: Selbstkontrahieren nur mit Gestattung, Genehmigung oder ohne Gefährdung; Wirksamkeit, nicht modelliert.
* § 25 Abs 4, OGH **RS0059793** (`ECLI:AT:OGH0002:1992:RS0059793`, 4Ob7/92; 8Ob1608/94; 5Ob179/09y; 5Ob39/10m; 5Ob110/13g; 9ObA121/15g; 5Ob146/17g; 5Ob59/23x; 2023-04-25): »Ohne Zustimmung oder Genehmigung könnte ein Insich - Geschäft nur dann zulässig sein, wenn dadurch die Gefahr einer Interessenkollision nicht einmal zu befürchten ist und der Abschlusswille des Selbstkontrahierenden (oder Doppelvertreters) seinem Auftraggeber gegenüber in einer eine unkontrollierbare Zurücknahme ausschließenden Form geäußert wird.« Einordnung: Ohne Zustimmung nur bei fehlender Interessenkollision; Wirksamkeit, nicht modelliert.
* § 25 Abs 4, OGH **RS0028072** (`ECLI:AT:OGH0002:1971:RS0028072`, 1Ob243/71; 3Ob511/77; 5Ob321/77 (5Ob322/77); 5Ob640/78; 1Ob589/79 (1Ob590/79); 7Ob538/81; 5Ob4/82; 11Os50/90; 1Ob606/91; 4Ob555/94; 4Ob2024/96t; 3Ob2325/96z; 9ObA86/98g; 5Ob213/99f; 6Ob73/99z; 9ObA136/99m; 4Ob71/00w; 9ObA273/00p; 6Ob56/05m; 6Ob271/05d; 8Ob4/08h; 5Ob179/09y; 5Ob39/10m; 8ObA87/13x; 2Ob52/16k; 2Ob112/22t; 2022-10-25): »Selbstkontrahieren ist grundsätzlich zulässig und steht insbesondere auch dem Geschäftsführer einer GmbH zu.« Einordnung: Selbstkontrahieren ist grundsätzlich zulässig; Abs 4 regelt die Haftung, nicht die Zulässigkeit.
* § 25 Abs 4, OGH **RS0031257** (`ECLI:AT:OGH0002:1995:RS0031257`, 2Ob601/94; 4Ob2024/96t; 6Ob175/98y; 6Ob73/99z; 2Ob52/16k; 6Ob35/18t; 6Ob151/20d; 2020-11-25): »Ein Insichgeschäft liegt nur dann vor, wenn ein Vertreter rechtsgeschäftliche Wirkungen für und gegen den Vertretenen durch Willenserklärung an sich selbst erzeugt.« Einordnung: Begriff des Insichgeschäfts; Hintergrund zu `haftungAbs4_25`.
* § 25 Abs 4, OGH **RS0049076** (`ECLI:AT:OGH0002:1971:RS0049076`, 1Ob243/71; 7Ob237/72; 3Ob647/82; 3Ob521/84; 11Os50/90; 1Ob606/91; 4Ob7/92; 9ObA86/98g; 6Ob56/05m; 6Ob271/05d; 8Ob4/08h; 5Ob39/10m; 2010-08-31): »Selbstkontrahieren zwischen dem Geschäftsführer einer Gesellschaft mbH und der Gesellschaft ist an sich zulässig und kann - allenfalls von der Ein - Mann - Gesellschaft abgesehen - ohne Beziehung eines Kollisionskurators stattfinden. Es ist allerdings im Innenverhältnis unzulässig, so weit es die Gesellschaft in dem mit dem Geschäftsführer abgeschlossenen Vertrag untersagt hat.« Einordnung: Selbstkontrahieren mit der Gesellschaft ist an sich zulässig; nicht modelliert.
* § 25 Abs 4, OGH **RS0049116** (`ECLI:AT:OGH0002:1985:RS0049116`, 3Ob51/85; 4Ob7/92; 8Ob1608/94; 6Ob175/98y; 10Ob216/02s; 2002-11-26): »Bestellung eines Kollisionskurators (allenfalls eines Notgeschäftsführers gemäß § 15 a GmbHG) zum Abschluß eines Rechtsgeschäftes zwischen dem alleinigen Geschäftsführer einer GmbH und dieser bei Gefahr der Verkürzung der Interessen der Gesellschaft und "Dritter".« Einordnung: Kollisionskurator oder Notgeschäftsführer beim alleinigen Geschäftsführer; nicht modelliert.

## Spannungen

### Die fünf Jahre laufen erst ab Kenntnis
**Art:** Ergänzung

**Wortlaut:** § 25 Abs 6 GmbHG: „Die Ersatzansprüche verjähren in fünf Jahren.“ (`NOR40173820`)

**Rechtsprechung:** OGH RS0121358, Entscheidung von 2006: »Die Verjährungsfrist des § 25 Abs 6 GmbHG ist eine subjektive Frist, die entsprechend der Grundregel des § 1489 ABGB erst ab Kenntnis des Schadens und der Person des Schädigers zu laufen beginnt.«

**Modell:** Der Text nennt keinen Beginn. `verjaehrungsende25` rechnet ab dem Tag der Kenntnis, `klageRechtzeitig25AusFall` nimmt die Kenntnis aus `ABGB.VerjaehrungSchadenersatz.kenntnisWortlaut` (`verjaehrung25_aus_fall`: ohne Kenntnis des Schädigers laufen die fünf Jahre nicht).

### Keine Verkürzung der fünf Jahre durch Vertrag
**Art:** Ergänzung

**Wortlaut:** § 25 Abs 6 GmbHG: „Die Ersatzansprüche verjähren in fünf Jahren.“ (`NOR40173820`)

**Rechtsprechung:** OGH RS0133277, Entscheidung von 2020: »Bei § 25 GmbHG handelt es sich um eine gesetzlich zwingende Regelung, sodass die vertragliche Vereinbarung einer Verkürzung der in Abs 6 für die Geltendmachung von Ansprüchen vorgesehenen Frist von fünf Jahren unzulässig ist.«

**Modell:** `fristvereinbarung25` gibt `ausgeschlossen` für eine vereinbarte Frist, die vor dem Tag fünf Jahre nach dem Beginn endet, und `offen`, wenn sie zwischen diesem Tag und dem spätesten verschobenen Ende (Samstag, Sonntag, Feiertag) endet; `fristvereinbarung25_grenze` zeigt die Grenzen auf den Tag.

### Die dreißig Jahre bei vorsätzlichen Straftaten
**Art:** Analogie

**Wortlaut:** § 25 Abs 6 GmbHG: „Die Ersatzansprüche verjähren in fünf Jahren.“ (`NOR40173820`). § 1489 Satz 2 ABGB lässt das Klagerecht erst nach dreißig Jahren erlöschen, wenn der Schade aus gerichtlich strafbaren Handlungen entstanden ist, die nur vorsätzlich begangen werden können und mit mehr als einjähriger Freiheitsstrafe bedroht sind.

**Rechtsprechung:** OGH RS0034409 zum gleich gebauten § 84 Abs 6 AktG (zuletzt 6Ob3/15g, 2015): »Bei Vorliegen der Voraussetzungen der dreißigjährigen Verjährung nach § 1489 ABGB findet die Verjährung nach § 84 Abs 6 AktG nicht statt.« Zu einer GmbH: OGH 8Ob522/84 (`ECLI:AT:OGH0002:1985:0080OB00522.84.0221.000`, 1985, Untreue gegen die eigene Gesellschaft): »sodass hier die 30-jährige Verjährungsfrist des § 1489 ABGB gilt«; § 25 Abs 6 und die fünf Jahre nennt die Entscheidung nicht.

**Modell:** Die Übertragung auf § 25 Abs 6 ist eine Analogie, die kein Gericht entschieden hat: `klageRechtzeitig25` gibt nach fünf Jahren `offen`, wenn die Tat nicht sicher ausscheidet, und `nein` nur, wenn sie ausscheidet. Die AG-Seite rechnet `AktG.SchaedlicherEinfluss.verjaehrungRechtzeitig101` ebenso.

### Der einzige Geschäftsführer ohne Aufsichtsrat braucht die Gesellschafter
**Art:** Ergänzung

**Wortlaut:** § 25 Abs 4 GmbHG: „Ein Geschäftsführer haftet der Gesellschaft auch für den ihr aus einem Rechtsgeschäfte erwachsenen Schaden, das er mit ihr im eigenen oder fremden Namen abgeschlossen hat, ohne vorher die Zustimmung des Aufsichtsrates oder, wenn kein Aufsichtsrat besteht, sämtlicher übriger Geschäftsführer erwirkt zu haben.“ (`NOR40173820`)

**Rechtsprechung:** OGH RS0059772, Entscheidungen von 1992 bis 2023: »ist nur ein einziger Geschäftsführer bestellt, dann muß entweder ein allfälliger Aufsichtsrat zustimmen, oder die Gesellschafter selbst müssen die Genehmigung erteilen«

**Modell:** `zustimmenderWortlaut25` nennt beim einzigen Geschäftsführer ohne Aufsichtsrat niemanden (es gibt keine übrigen), `zustimmenderRechtsprechung25` die Gesellschafter; bei mehreren Geschäftsführern mit Aufsichtsrat nennt der Wortlaut den Aufsichtsrat, der Rechtssatz (zur Wirksamkeit) die übrigen Geschäftsführer (`abs4_wortlaut_und_rechtsprechung25`). Die Haftung in `haftungAbs4_25` folgt dem Wortlaut.

### Weisung der Gesellschafter befreit in der Regel, eine nichtige nicht
**Art:** Ergänzung

**Wortlaut:** § 25 Abs 5 GmbHG: „Soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist, wird die Verpflichtung der Geschäftsführer dadurch nicht aufgehoben, daß sie in Befolgung eines Beschlusses der Gesellschafter gehandelt haben.“ (`NOR40173820`)

**Rechtsprechung:** OGH RS0026773, Entscheidungen von 1979 bis 2026: »Handelt ein Geschäftsführer in Befolgung einer Gesellschafterweisung, wird er - soweit dadurch nicht Gläubigerrechte verkürzt werden (§ 25 Abs 5 GmbHG) - in der Regel von seiner Haftung gegenüber der GmbH befreit sein.« OGH RS0118354, Entscheidung von 2003: »Nichtige Weisungsbeschlüsse lassen demnach die Haftung, weil nicht verbindlich, unberührt.«

**Modell:** Der Text sagt nur, was trotz der Weisung bleibt (`bleibtTrotzWeisung25`). Für den Rest gibt `befreiungDurchWeisung25` nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` im Regelfall (Wertung) und `ausgeschlossen` beim nichtigen Beschluss (`weisung25_wortlaut_und_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rahmen der fünf Jahre (§ 25 Abs 6, § 26 Abs 2 Satz 2):** Ob ein Ende auf einem Samstag nach § 903 Satz 3 ABGB bleibt oder nach Art 5 EuFrÜb auf den Montag rückt, sagt der Text nicht; `fuenfJahreAb25` rechnet beide Rahmen und gibt dazwischen `offen` (`verjaehrung25_samstag`), wie `Anmeldung9.verjaehrungsende10` (`verjaehrung25_wie_10`). Sonntage und Feiertage verschieben beide Rahmen (`verjaehrung25_beispiele`).
* **Zeitpunkt der Antragspflicht (§ 25 Abs 3 Z 2):** Ob er mit dem Eintritt der Insolvenz oder erst mit dem Ende der Frist des § 69 Abs 2 IO liegt, ist Eingabe; die beiden Lesarten verbinden `z2_wie_io_rechtsprechung25` und `z2_wie_io_wortlaut25` mit `IO.InsolvenzGmbH`.
* **‚vorher‘ (§ 25 Abs 4):** RS0019361 lässt die nachträgliche Genehmigung der übrigen Geschäftsführer für die Wirksamkeit des Insichgeschäfts genügen; ob sie auch die Haftung nach Abs 4 beseitigt, sagt weder der Text noch der Rechtssatz. Das Modell rechnet nur die vorherige Zustimmung.
* **Zählung der Berichte (§ 28a Abs 1 Satz 1 und 2):** ‚mindestens einmal jährlich‘ und ‚mindestens vierteljährlich‘ lassen offen, ob je Kalenderjahr bzw. Kalendervierteljahr oder mit einem Höchstabstand von einem Jahr bzw. drei Monaten gezählt wird; `rechtzeitig28a` rechnet beide Lesarten und gibt bei Abweichung `offen` (`lesarten28a`). Beim Höchstabstand ist auch der Rahmen offen (`hoechstabstand28a_feiertag`).
* **‚nichts anderes bestimmt‘ (§ 28 Abs 2):** Was der Gesellschaftsvertrag anderes bestimmen darf, sagt der Text nicht; eine abweichende Bestimmung gibt ‚nicht geregelt‘ (`prokura28_grenze`).

## Befunde

Das Modul `Haftung25` bildet §§ 25 bis 28a in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Stellvertreter (`stellvertreter_wie_geschaeftsfuehrer27`):** Für alle Eingaben haftet und meldet der Stellvertreter wie der Geschäftsführer; für andere Personen regeln § 25 Abs 2 und § 26 Abs 1 nichts.
* **Sorgfalt und sicherer Hafen (`hafen_schuetzt25`, `ohne_hafen_abs1_25`, `sorgfalt25_beispiele`):** Liegen alle drei Merkmale des Abs 1a fest vor, ist die Sorgfalt `ja`, gleich was Abs 1 sagt; fehlt eines, entscheidet Abs 1 (Abs 1a ist nur hinreichend).
* **Abgleich mit `GmbHG.Organe` (`organe_abgleich_hafen25`, `organe_abgleich25`):** Mit denselben drei Tatsachen (sachfremde Interessen, angemessene Information, Annahme, zum Wohle der Gesellschaft zu handeln) rechnen beide Module für alle Eingaben gleich. Bis zum Review von Paket 2 kannte `Organe.sorgfalt` das dritte Merkmal nicht und gab ‚jedenfalls sorgfaltsgemäß‘ zu früh; das ist dort behoben. Abweichungen: (1) entfällt damit; (2) bei der sorgfaltsgemäßen Zahlung nach Insolvenzreife (RS0131906) gibt `Organe` `nichtErsatzpflichtig`, § 25 Abs 3 Z 2 hier nach dem Wortlaut `besteht`; (3) `Organe` lässt Abs 2 und Abs 4 bis 7 aus, hier sind sie gerechnet. Übereinstimmend: Verteilung entgegen dem Gesetz und Zahlung ohne Ausnahme sind ersatzpflichtig.
* **Zahlungen nach Insolvenzreife (`z2_wie_io_wortlaut25`, `z2_wie_io_rechtsprechung25`, `ersatz25_beispiele`):** Für alle Tage stimmt Abs 3 Z 2 mit `IO.InsolvenzGmbH.zahlungErsatzpflichtigWortlaut` (Antragspflicht 60 Tage nach dem Eintritt) bzw. `IO.InsolvenzGmbH.zahlungErsatzpflichtig` (Antragspflicht ab dem Eintritt, ohne Ausnahme) überein; eine Zahlung am Tag der Antragspflicht selbst fällt nicht darunter, eine am nächsten Tag schon.
* **Rechtsgeschäft mit der Gesellschaft (`abs4_25_beispiele`, `abs4_wortlaut_und_rechtsprechung25`):** Mit Aufsichtsrat zählt nur seine Zustimmung, ohne ihn die aller übrigen Geschäftsführer; mehr Zustimmende als übrige Geschäftsführer sind unmöglich (`none`).
* **Weisung und Verzicht (`abs5_abs7_grenze25`, `abs5_wie_abs7_25`, `weisung25_wortlaut_und_rechtsprechung`):** Abs 5 und Abs 7 ziehen dieselbe Grenze (das für die Gläubiger Erforderliche, höchstens der Ersatz), auf den Cent gesichert.
* **Verjährung (`verjaehrung25_beispiele`, `verjaehrung25_samstag`, `verjaehrung25_aus_fall`, `verjaehrung25_wie_10`, `fristvereinbarung25_grenze`):** Nach den fünf Jahren ist die Klage bei möglicher Vorsatzstraftat nicht sicher verspätet (`offen`, auch für die Gesellschaft nach § 26 Abs 2, `verjaehrung26_beispiele`). Kenntnis am 8. 12. 2026: Ende am Feiertag 8. 12. 2031, verschoben auf den 9. 12.; Kenntnis an einem Tag, dessen Jahrestag 2031 ein Samstag ist: `offen` bis Montag.
* **Anmeldung und Haftung nach § 26 (`anmeldung26_beispiele`, `anmeldung26_wie_gesamtvertretung`, `haftung26_beispiele`, `nicht_grob_ausgeschlossen26`, `verjaehrung26_beispiele`):** Die zur Vertretung notwendige Anzahl stimmt bei Gesamtvertretung für alle Zahlen mit `Organe.wirksamVertreten` überein. Bei der Anschrift eines Gesellschafters schließt leichtes Verschulden die Haftung aus. Die Gesellschaft hat fünf Jahre ab Anmeldung, ein Dritter die drei Jahre des § 1489 ABGB ab Kenntnis.
* **Prokura (`befugnis28_beispiele`, `prokura28_grenze`, `prokura28_wie_gesamtvertretung`):** Bestellung nur durch sämtliche Geschäftsführer als notwendige Bedingung: fehlt einer, ausgeschlossen (für alle Zahlen genau dort, wo die Gesamtvertretung in `Organe` unwirksam ist); wirken alle mit, ‚nicht geregelt‘. Widerruf durch jeden.
* **Berichte (`bericht28a_beispiele`, `anlass_unerheblich28a`, `lesarten28a`, `hoechstabstand28a_feiertag`, `form28a_beispiele`):** Jahres- und Quartalsbericht unabhängig von einem Anlass; die beiden Zählungen gehen auseinander, wenn ein Bericht im nächsten Kalenderzeitraum, aber nach dem Höchstabstand kommt.

**Annahmen:**

* Kodierung: Pflicht, Haftung oder Befugnis gegeben = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`). Ob ein Merkmal vorliegt (Sorgfalt nach Abs 1, Obliegenheitsverletzung, Schaden, Verschulden, wichtiger Anlass, Umfang der Vollmacht), ist je Merkmal eine Wertung ohne Voreinstellung.
* Beträge stehen in Cent, Tage als Tagnummer (`AVG.Fristen.tagNr`). Die fünf Jahre rechnen mit `Datum.plusJahre` (29. Februar wird zum 28. Februar); der Rahmen ist offen zwischen `Regel.abgb903` und `Regel.art5`. Die vertragliche Frist wird mit dem rechnerischen Ende und dem spätesten verschobenen Ende verglichen (dazwischen `offen`). Eine Klage vor dem Beginn einer Frist ist in §§ 24 Abs 4, 25 Abs 6, 26 Abs 2 (Gesellschaft; Dritter: vor der schädigenden Handlung), 30f und 33 eine unmögliche Eingabe (`none`).
* Der Höchstabstand des § 28a rechnet mit `Datum.plusMonate` (drei bzw. zwölf Monate) und offenem Rahmen zwischen `Regel.keine` und `Regel.art5`; die Kalenderzählung nach Jahr bzw. Vierteljahr des Berichtstags.
* § 26 Abs 2 Satz 2 ‚nach den allgemeinen Verjährungsregeln‘ ist für Dritte § 1489 ABGB (`ABGB.VerjaehrungSchadenersatz.rechtzeitig`); andere Verjährungsregeln sind nicht gerechnet.
* § 25 Abs 7 verweist auf § 10 Abs 6; gerechnet ist, wie dort, der Teil des Verzichts, der für die Gläubiger erforderlich ist (`Anmeldung9.unwirksamerTeil10`).

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterFall25`, Verzeichnis `~/scratch/mut/gmbhg/Haftung25`): 176 Mutanten, 141 gültig, 134 getötet, 7 überlebt, 35 ungültig (Fehler in einer Definition). Ein erster Lauf ließ sechs weitere Mutanten überleben (`prokuraWiderruf28` mit einem einzigen Geschäftsführer und mit allen Mitwirkenden, `zeitraum28a` mit falscher Zählung der Vierteljahre über den Jahreswechsel, `rechtzeitigNach28a` bei zwei Berichten am selben Tag); sie werden jetzt von `prokura28_grenze` und `lesarten28a` getötet.

* **Seit dem 25. Dezember 2026:** `verjaehrungsende25AusFall` ist durch `klageRechtzeitig25AusFall` ersetzt; der Stand unten ist der vom 19. Dezember.
* **Überlebende (7), alle gleichwertig:** In `sorgfaltsgemaess25` (zweimal), `ersatzpflichtZ1_25` und `haftung26` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht; beide sind kommutativ (`Grundlagen.Wertung`). In `verjaehrungsende25AusFall`, `klageRechtzeitig25` und `klageRechtzeitig26` ist `verjaehrungsende25` durch `fuenfJahreAb25` ersetzt oder umgekehrt; `verjaehrungsende25` ist als `fuenfJahreAb25` definiert.
* **Sätze ohne brechenden Mutanten (3 von 33):** `stellvertreter_wie_geschaeftsfuehrer27` (Allsatz über `vorschriftenGelten27`, das keinen gültigen Werkzeug-Mutanten hat), `restschuld25_beispiele` und `befugnis28_beispiele` (ebenso); sie töten die Handmutanten unten.
* **Definitionen ohne gültigen Werkzeug-Mutanten oder ohne Killer:** zwölf Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-haftung25/hand`), alle getötet: `vorschriftenGelten27` (Stellvertreter ‚nicht geregelt‘; andere `besteht`), `restschuld25` (Leistungen nicht abgezogen), `verjaehrungsende25` (nur § 903 ABGB), `zuweisungMoeglich28` (Beamte ‚nicht geregelt‘; andere `besteht`), `befugnis28` (Ausschluss durch die Vollmacht ‚nicht geregelt‘; im Zweifel immer `besteht`), `verjaehrungsende25AusFall` (Beginn mit der Handlung statt der Kenntnis), `klageRechtzeitig25` (Tag der Kenntnis statt der Klage), `klageRechtzeitig26` (Dritter mit fünf Jahren; Gesellschaft mit § 1489 ABGB).
* **Definitionen ohne Killer:** keine.
* **Nachlauf nach dem Review (19. Dezember 2026, `-j 2`, `--def haftungAbs4_25 --def prokuraBestellung28 --def fristvereinbarung25 --def klageRechtzeitig25 --def klageRechtzeitig26`, Verzeichnis `~/scratch/mut/gmbhg/p2review`):** 50 Mutanten, 34 gültig, 29 getötet, 5 überlebt, 16 ungültig. Gleichwertig: dreimal `verjaehrungsende25` statt `fuenfJahreAb25` oder umgekehrt (gleicher Rumpf, `verjaehrung25_wie_10`). Nicht gleichwertig: `≤` statt `<` bei der Klage vor der Anmeldung bzw. Handlung in `klageRechtzeitig26`; getötet durch die ergänzten Zeilen von `verjaehrung26_beispiele` (Klage am selben Tag), als Handmutanten geprüft, ebenso `≤` statt `<` an beiden Grenzen von `fristvereinbarung25`.

## Nicht modelliert

Nicht abgebildet sind die Außenhaftung gegenüber Gläubigern (RS0023677, RS0023887), die Wirksamkeit von Insichgeschäften (RS0019350, RS0060021, RS0028129, RS0059793, RS0049076, RS0049116), die analoge Anwendung auf die GmbH & Co KG (RS0130665), Anteilbuch, Zustellung und Firmenbuchverfahren (RS0110249, RS0059812, RS0059827, RS0107904, RS0059677, RS0120857, RS0118042, RS0113392, RS0113393, RS0006940), der Inhalt der Prokura und der Innenbeschluss zu ihrer Bestellung (RS0124999, RS0059856), die Generalvollmacht vor der Eintragung (RS0059426) und die Anmeldung des Erlöschens der Prokura (RS0124267).

Alle Stellen der §§ 25 bis 28a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 28a GmbHG, OGH RS0121358, RS0133277, RS0059772, RS0026773, RS0118354, RS0059945 | `hafen_schuetzt25`, `organe_abgleich25`, `z2_wie_io_wortlaut25`, `abs5_wie_abs7_25`, `verjaehrung25_beispiele`, `verjaehrung25_samstag`, `prokura28_wie_gesamtvertretung`, `lesarten28a`

namespace AustrianLawLean.GmbHG.Haftung25

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel Fristfunktion argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)

/-! ## Für wen die Vorschriften gelten (§ 27) -/

/-- Wer als Organ handelt: ein Geschäftsführer, ein Stellvertreter eines Geschäftsführers oder eine andere Person. -/
inductive Person27 where
  | geschaeftsfuehrer
  | stellvertreter
  | andere
  deriving DecidableEq, Repr

/-- **§ 27:** Die für die Geschäftsführer gegebenen Vorschriften gelten auch für die Stellvertreter der Geschäftsführer: `besteht` für Geschäftsführer und Stellvertreter; für andere Personen regelt § 27 nichts (‚nicht geregelt‘). Die Haftung nach § 25 Abs 2 (`ersatzpflicht25`) und die Anmeldepflicht nach § 26 Abs 1 (`anmeldepflicht26`) lesen das Ergebnis.
    * @key p27/t1 -/
def vorschriftenGelten27 : Person27 → Ausgang
  | .geschaeftsfuehrer => .besteht
  | .stellvertreter => .besteht
  | .andere => .nichtGeregelt

/-! ## Sorgfalt (§ 25 Abs 1 und 1a) -/

/-- **§ 25 Abs 1 und 1a:** Hat der Geschäftsführer bei der Geschäftsführung die Sorgfalt eines ordentlichen Geschäftsmannes angewendet? Abs 1a ist ein sicherer Hafen (‚jedenfalls‘): Bei einer unternehmerischen Entscheidung, bei der er sich nicht von sachfremden Interessen leiten lässt, auf der Grundlage angemessener Information und wenn er annehmen darf, zum Wohle der Gesellschaft zu handeln, ist die Sorgfalt `ja`. Jedes Merkmal ist eine eigene Wertung. Greift der Hafen nicht, entscheidet die Wertung nach Abs 1 (Maßstab nach OGH RS0026773 und RS0118177 objektiv, nach Geschäftszweig und Größe); Kleene-‚oder‘, der Hafen macht also nie `nein` (kein Umkehrschluss aus Abs 1a).
    * @key p25/abs1
    * @key p25/abs1a -/
def sorgfaltsgemaess25 (unternehmerischeEntscheidung : Bool) (sachfremdeInteressen angemesseneInformation annehmenDarfZumWohl : Wertung)
    (sorgfaltNachAbs1 : Wertung) : Wertung :=
  let hafen : Wertung :=
    if unternehmerischeEntscheidung then
      Wertung.und (Wertung.nicht sachfremdeInteressen) (Wertung.und angemesseneInformation annehmenDarfZumWohl)
    else .nein
  Wertung.oder hafen sorgfaltNachAbs1

/-! ## Haftung (§ 25 Abs 2 und 3) -/

/-- **§ 25 Abs 2 mit § 27:** Geschäftsführer (und nach § 27 ihre Stellvertreter), die ihre Obliegenheiten verletzen, haften der Gesellschaft für den daraus entstandenen Schaden: `besteht`, wenn die Obliegenheit verletzt ist und der Schaden daraus entstanden ist (zwei Wertungen); ‚nicht geregelt‘, wenn eines davon feststehend fehlt; für andere Personen regelt Abs 2 nichts. Die Haftung ist keine Erfolgshaftung (OGH RS0059528, RS0049459): Ohne verletzte Obliegenheit folgt aus dem Schaden allein nichts.
    * @key p25/abs2 -/
def ersatzpflicht25 (p : Person27) (obliegenheitVerletzt schadenDarausEntstanden : Wertung) : Ausgang :=
  if vorschriftenGelten27 p = .besteht then folgeWenn (Wertung.und obliegenheitVerletzt schadenDarausEntstanden)
  else .nichtGeregelt

/-- **§ 25 Abs 2 (‚zur ungeteilten Hand‘):** Was die Gesellschaft von jedem haftenden Geschäftsführer noch verlangen kann: der Schaden abzüglich dessen, was alle zusammen schon geleistet haben; zusammen nie mehr als der Schaden. Dieselbe Rechnung wie § 10 Abs 4 (`Anmeldung9.restschuld10`, mit deren Annahme); mehr geleistet als der Schaden ist eine Rückforderung, die Abs 2 nicht regelt (`none`).
    * @key p25/abs2 -/
def restschuld25 (schaden : Nat) (geleistet : List Nat) : Option Nat :=
  Anmeldung9.restschuld10 schaden geleistet

/-- Wie Gesellschaftsvermögen verteilt wird (§ 25 Abs 3 Z 1, die ‚namentlich‘ genannten Fälle und andere). -/
inductive Verteilung25 where
  | rueckgabeVonStammeinlagen
  | rueckgabeVonNachschuessen
  | zinsenOderGewinnanteile
  | erwerbEigenerGeschaeftsanteile
  | pfandnahmeEigenerGeschaeftsanteile
  | einziehungEigenerGeschaeftsanteile
  /-- Eine andere Leistung aus dem Gesellschaftsvermögen; ob sie eine Verteilung ist, ist Wertung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 25 Abs 3 Satz 1 und Z 1:** ‚Insbesondere‘ sind die Geschäftsführer zum Ersatz verpflichtet, wenn gegen die Vorschriften des Gesetzes oder des Gesellschaftsvertrages Gesellschaftsvermögen verteilt wird. Die ‚namentlich‘ genannten Fälle sind Verteilungen; bei einer anderen Leistung ist es Wertung. `besteht`, wenn verteilt und dabei gegen Gesetz oder Vertrag verstoßen wird; sonst ‚nicht geregelt‘ (Abs 3 nennt Beispiele, Abs 2 bleibt).
    * @key p25/abs3/satz1
    * @key p25/abs3/z1 -/
def ersatzpflichtZ1_25 (art : Verteilung25) (andereIstVerteilung gegenGesetzOderVertrag : Wertung) : Ausgang :=
  let verteilt : Wertung := match art with
    | .andere => andereIstVerteilung
    | _ => .ja
  folgeWenn (Wertung.und verteilt gegenGesetzOderVertrag)

/-- **§ 25 Abs 3 Satz 1 und Z 2:** Ersatzpflicht, wenn nach dem Zeitpunkt, in dem die Geschäftsführer die Eröffnung des Insolvenzverfahrens zu begehren verpflichtet waren, Zahlungen geleistet werden: `besteht`, wenn der Tag der Zahlung nach dem Tag der Antragspflicht liegt; sonst ‚nicht geregelt‘ (Abs 2 bleibt). Wann die Antragspflicht entsteht, ist Eingabe: nach der Wortlaut-Lesart mit dem Ende der Frist des § 69 Abs 2 IO, nach OGH RS0131905 mit der materiellen Insolvenz; beide Lesarten rechnet `IO.InsolvenzGmbH`, die Sätze `z2_wie_io_wortlaut25` und `z2_wie_io_rechtsprechung25` verbinden sie. Die Ausnahme sorgfaltsgemäßer Zahlungen (RS0131906) steht nicht im Wortlaut und ist hier nicht gerechnet (Abweichung, `organe_abgleich25`).
    * @key p25/abs3/satz1
    * @key p25/abs3/z2 -/
def ersatzpflichtZ2_25 (antragspflichtTag zahlungTag : Tag) : Ausgang :=
  if antragspflichtTag < zahlungTag then .besteht else .nichtGeregelt

/-! ## Rechtsgeschäfte mit der Gesellschaft (§ 25 Abs 4) -/

/-- Wer einem Rechtsgeschäft eines Geschäftsführers mit der Gesellschaft zustimmen muss. -/
inductive Zustimmender25 where
  | aufsichtsrat
  | uebrigeGeschaeftsfuehrer
  | gesellschafter
  /-- Der Wortlaut nennt niemanden (kein Aufsichtsrat, kein anderer Geschäftsführer). -/
  | niemand
  deriving DecidableEq, Repr

/-- **§ 25 Abs 4 (Wortlaut):** Wessen vorherige Zustimmung der Text verlangt: die des Aufsichtsrates, wenn einer besteht, sonst die sämtlicher übriger Geschäftsführer. Ist der Handelnde der einzige Geschäftsführer und besteht kein Aufsichtsrat, nennt der Text niemanden. Kein Geschäftsführer ist eine unmögliche Eingabe (der Handelnde ist Geschäftsführer): `none`.
    * @key p25/abs4 -/
def zustimmenderWortlaut25 (aufsichtsratBesteht : Bool) (geschaeftsfuehrer : Nat) : Option Zustimmender25 :=
  if geschaeftsfuehrer = 0 then none
  else if aufsichtsratBesteht then some .aufsichtsrat
  else if geschaeftsfuehrer = 1 then some .niemand
  else some .uebrigeGeschaeftsfuehrer

/-- **OGH RS0059772** (zur Zustimmung bei einem Insichgeschäft, Norm § 25 Abs 4): »geht es um die Ausübung der Vertretungsmacht des Geschäftsführers einer GmbH, dann müssen vielmehr - ungeachtet der sonstigen Regelungen der Vertretung - alle übrigen Geschäftsführer zustimmen; ist nur ein einziger Geschäftsführer bestellt, dann muß entweder ein allfälliger Aufsichtsrat zustimmen, oder die Gesellschafter selbst müssen die Genehmigung erteilen«. Bei mehreren Geschäftsführern die übrigen (auch wenn ein Aufsichtsrat besteht), beim einzigen der Aufsichtsrat, wenn einer besteht, sonst die Gesellschafter. `none` wie oben.
    * @key p25/abs4 -/
def zustimmenderRechtsprechung25 (aufsichtsratBesteht : Bool) (geschaeftsfuehrer : Nat) : Option Zustimmender25 :=
  if geschaeftsfuehrer = 0 then none
  else if 2 ≤ geschaeftsfuehrer then some .uebrigeGeschaeftsfuehrer
  else if aufsichtsratBesteht then some .aufsichtsrat
  else some .gesellschafter

/-- **§ 25 Abs 4:** Haftet der Geschäftsführer der Gesellschaft für den Schaden aus einem Rechtsgeschäft, das er mit ihr im eigenen oder fremden Namen abgeschlossen hat, weil er nicht vorher die Zustimmung erwirkt hat? Die Haftung gilt ‚für den ihr aus einem Rechtsgeschäfte erwachsenen Schaden‘; ob ein Schaden entstanden ist, ist eine Wertung (`schaden`), ohne Schaden folgt aus Abs 4 nichts (`folgeWenn`). Besteht ein Aufsichtsrat: haftbar ohne seine vorherige Zustimmung. Sonst müssen sämtliche übrige Geschäftsführer vorher zugestimmt haben: haftbar, wenn weniger zugestimmt haben. Liegt die Zustimmung vor, regelt Abs 4 nichts (‚nicht geregelt‘, Abs 2 bleibt); ohne ein solches Rechtsgeschäft ebenso; nennt der Text niemanden (einziger Geschäftsführer, kein Aufsichtsrat), ‚nicht geregelt‘ (siehe Spannungen). Mehr zustimmende übrige Geschäftsführer, als es übrige gibt, oder kein Geschäftsführer: `none`.
    * @key p25/abs4 -/
def haftungAbs4_25 (geschaeftMitDerGesellschaft aufsichtsratBesteht aufsichtsratHatVorherZugestimmt : Bool)
    (geschaeftsfuehrer vorherZustimmendeUebrige : Nat) (schaden : Wertung) : Option Ausgang :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer - 1 < vorherZustimmendeUebrige then none
  else if !geschaeftMitDerGesellschaft then some .nichtGeregelt
  else match zustimmenderWortlaut25 aufsichtsratBesteht geschaeftsfuehrer with
    | some .aufsichtsrat => some (if aufsichtsratHatVorherZugestimmt then .nichtGeregelt else folgeWenn schaden)
    | some .uebrigeGeschaeftsfuehrer =>
        some (if vorherZustimmendeUebrige = geschaeftsfuehrer - 1 then .nichtGeregelt else folgeWenn schaden)
    | _ => some .nichtGeregelt

/-! ## Weisung, Verzicht und Vergleich (§ 25 Abs 5 und 7) -/

/-- **§ 25 Abs 5:** Soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist, wird die Verpflichtung nicht dadurch aufgehoben, dass der Geschäftsführer in Befolgung eines Gesellschafterbeschlusses gehandelt hat: der Teil des Ersatzes (Cent), der trotz der Weisung jedenfalls bleibt (das Kleinere von Ersatz und erforderlichem Betrag). `none`, wenn der erforderliche Betrag nicht feststeht.
    * @key p25/abs5 -/
def bleibtTrotzWeisung25 (ersatz : Nat) (zurBefriedigungDerGlaeubigerErforderlich : Option Nat) : Option Nat :=
  zurBefriedigungDerGlaeubigerErforderlich.map (fun n => min ersatz n)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht25 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 25 Abs 5, der übrige Teil:** Ist der Geschäftsführer für den Teil des Ersatzes, der für die Gläubiger nicht erforderlich ist, durch die Befolgung eines Gesellschafterbeschlusses befreit? Nach dem Wortlaut regelt Abs 5 das nicht (‚nicht geregelt‘). Nach OGH RS0026773 ist er »in der Regel von seiner Haftung gegenüber der GmbH befreit« (Befreiung `besteht`, soweit der Regelfall vorliegt: Wertung), nach OGH RS0118354 lassen »Nichtige Weisungsbeschlüsse … die Haftung, weil nicht verbindlich, unberührt« (Befreiung `ausgeschlossen`). Ohne Handeln in Befolgung eines Beschlusses ‚nicht geregelt‘.
    * @key p25/abs5 -/
def befreiungDurchWeisung25 (s : Sicht25) (inBefolgungEinesBeschlusses beschlussNichtig : Bool) (regelfall : Wertung) : Ausgang :=
  if !inBefolgungEinesBeschlusses then .nichtGeregelt
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => if beschlussNichtig then .ausgeschlossen else folgeWenn regelfall

/-- **§ 25 Abs 7 mit § 10 Abs 6:** Auf die Ersatzansprüche des § 25 finden die Bestimmungen des § 10 Abs 6 Anwendung: Vergleiche und Verzichte haben keine Wirkung, soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist. Gerechnet mit `Anmeldung9.unwirksamerTeil10` (der unwirksame Teil des erlassenen Betrags in Cent, `none` ohne feststehenden erforderlichen Betrag); für andere Ansprüche als die des § 25 regelt Abs 7 nichts (`none` auch dann).
    * @key p25/abs7 -/
def unwirksamerTeilVerzicht25 (ersatzanspruchNach25 : Bool) (erlassen : Nat) (zurBefriedigungDerGlaeubigerErforderlich : Option Nat) : Option Nat :=
  if ersatzanspruchNach25 then Anmeldung9.unwirksamerTeil10 erlassen zurBefriedigungDerGlaeubigerErforderlich else none

/-! ## Verjährung (§ 25 Abs 6, § 26 Abs 2 Satz 2) -/

/-- **Fünf Jahre ab einem Tag, ein Rahmen:** Das rechnerische Ende ist der Tag, der der Zahl nach dem Beginn entspricht, fünf Jahre später (`Datum.plusJahre`, Klemmregel: vom 29. Februar auf den 28. Februar; Annahme); fällt er auf einen freien Tag, verschiebt ihn der Rahmen `r`.
    * Keine Stelle des Gesetzes; Baustein für § 25 Abs 6 und § 26 Abs 2 Satz 2. -/
def fuenfJahreAbNach25 (r : Regel) (k : Fristkalender) (beginn : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k beginn (fun d => Datum.plusJahre d 5)

/-- **Fünf Jahre, offener Rahmen:** Ein Ende am Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 Satz 3 ABGB, nach OGH RS0017550 ausdehnend auch auf Verjährungsfristen: `Regel.abgb903`); ob auch ein Samstag (und der notifizierte Karfreitag) verschiebt (Art 5 EuFrÜb: `Regel.art5`), entscheidet weder der Text noch ein gelesener Rechtssatz zu diesen Fristen. `Ende.aus` des frühesten und des spätesten Endes beider Rahmen, `offen` dazwischen. Wie `Anmeldung9.verjaehrungsende10` (Satz `verjaehrung25_wie_10`).
    * Keine Stelle des Gesetzes; Baustein für § 25 Abs 6 und § 26 Abs 2 Satz 2. -/
def fuenfJahreAb25 (k : Fristkalender) (beginn : Datum) : Ende :=
  let a := fuenfJahreAbNach25 .abgb903 k beginn
  let z := fuenfJahreAbNach25 .art5 k beginn
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 25 Abs 6:** Die Ersatzansprüche verjähren in fünf Jahren. Den Beginn nennt der Text nicht; nach OGH RS0121358 ist die Frist »eine subjektive Frist, die entsprechend der Grundregel des § 1489 ABGB erst ab Kenntnis des Schadens und der Person des Schädigers zu laufen beginnt« (siehe Spannungen). Das Ende, bis zu dem die Klage zu erheben ist, ab dem Tag der Kenntnis (`fuenfJahreAb25`).
    * @key p25/abs6 -/
def verjaehrungsende25 (k : Fristkalender) (kenntnis : Datum) : Ende :=
  fuenfJahreAb25 k kenntnis

/-- Die fünf Jahre allein: `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen (Hemmung und Unterbrechung nicht gerechnet). Eine Klage vor dem Beginn (vor der Kenntnis) ist eine unmögliche
    Eingabe: `none` (dieselbe Linie für alle Fristen der §§ 24 bis 33 GmbHG, die ab einem Tag laufen). Auch für die fünfjährigen Fristen, die keine Ersatzansprüche der §§ 25 und 33 sind (§ 64 Abs 2, § 83 Abs 5).
    * Keine Stelle allein; Baustein für `klageRechtzeitig25`. -/
def fuenfJahreRechtzeitig25 (k : Fristkalender) (kenntnis klage : Datum) : Option Wertung :=
  if klage.toTag < kenntnis.toTag then none else some ((verjaehrungsende25 k kenntnis).rechtzeitig klage.toTag)

/-- **Baustein der kurzen Frist neben § 1489 Satz 2 ABGB:** `kurz` ist die Antwort der fünf Jahre allein. Liegt die Klage danach (`nein`) und steht nicht fest, dass der Schade nicht aus einer nur vorsätzlich
    begehbaren, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung entstanden ist (`straftat1489` `ja` oder `offen`), ist das Ergebnis `offen`: Ob die dreißigjährige Frist die fünf Jahre verdrängt, ist für
    die GmbH nach § 25 Abs 6 nicht entschieden (siehe Spannungen). Das Ende der dreißig Jahre wird nicht gerechnet.
    * Keine Stelle allein; Baustein für `klageRechtzeitig25` und `klageRechtzeitig26`. -/
def nachKurzfrist25 (kurz straftat1489 : Wertung) : Wertung :=
  if kurz = .nein && straftat1489 ≠ .nein then .offen else kurz

/-- **§ 25 Abs 6:** Ist die Klage am Tag `klage` vor Ablauf der Verjährung erhoben? Bis zum Ende der fünf Jahre wie `fuenfJahreRechtzeitig25`. Danach `nein`, wenn feststeht, dass keine Straftat nach § 1489 Satz 2 ABGB
    vorliegt (`straftat1489 = .nein`), sonst `offen` (`nachKurzfrist25`). Zur dreißigjährigen Frist bei einem Anspruch einer GmbH gegen den früheren Geschäftsführer nach Untreue hat OGH 8 Ob 522/84 (1985) entschieden,
    ohne § 25 Abs 6 und die fünf Jahre zu nennen (siehe Spannungen). Klage vor der Kenntnis: `none`.
    * @key p25/abs6 -/
def klageRechtzeitig25 (k : Fristkalender) (kenntnis klage : Datum) (straftat1489 : Wertung) : Option Wertung :=
  (fuenfJahreRechtzeitig25 k kenntnis klage).map fun r => nachKurzfrist25 r straftat1489

/-- **§ 25 Abs 6 mit § 1489 ABGB:** wie `klageRechtzeitig25`, mit dem Tag der Kenntnis ‚entsprechend der Grundregel des § 1489 ABGB‘ (OGH RS0121358) und der Straftat nach § 1489 Satz 2 aus dem Sachverhalt des Moduls
    `ABGB.VerjaehrungSchadenersatz`: Kenntnis von Schaden und Schädiger, nie vor dem Schadenseintritt (`VerjaehrungSchadenersatz.kenntnisWortlaut`; die Erweiterungen der Rechtsprechung zu § 1489 um Ursache und
    Erkundigung nennt RS0121358 nicht). `none`, solange Schaden oder Schädiger nicht bekannt sind (die fünf Jahre laufen nicht) oder die Klage vor der Kenntnis liegt.
    * @key p25/abs6 -/
def klageRechtzeitig25AusFall (k : Fristkalender) (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : Datum) : Option Wertung :=
  (ABGB.VerjaehrungSchadenersatz.kenntnisWortlaut f).bind fun t => klageRechtzeitig25 k t klage (Wertung.ofBool f.vorsatzstraftat)

/-- **OGH RS0133277:** »Bei § 25 GmbHG handelt es sich um eine gesetzlich zwingende Regelung, sodass die vertragliche Vereinbarung einer Verkürzung der in Abs 6 für die Geltendmachung von Ansprüchen vorgesehenen Frist von fünf Jahren unzulässig ist.« Endet die vereinbarte Frist vor dem rechnerischen Ende der fünf Jahre, ist die Vereinbarung `ausgeschlossen`. Endet sie am rechnerischen Ende oder danach, aber vor dem spätesten verschobenen Ende (`fuenfJahreAb25`, Ende am Samstag, Sonntag oder Feiertag), ist sie `offen`: Ob das gesetzliche Ende dann verschoben ist und ob die vereinbarte Frist ebenso verschoben würde, sagen weder Text noch Rechtssatz. Ab dem spätesten Ende regelt der Rechtssatz nichts (‚nicht geregelt‘: eine Verlängerung nennt er nicht).
    * @key p25/abs6 -/
def fristvereinbarung25 (k : Fristkalender) (beginn vereinbartesEnde : Datum) : Ausgang :=
  let v := vereinbartesEnde.toTag
  if v < (Datum.plusJahre beginn 5).toTag then .ausgeschlossen
  else if v < (fuenfJahreAb25 k beginn).spaet then .offen
  else .nichtGeregelt

/-! ## Anmeldungen zum Firmenbuch (§ 26) -/

/-- Die Tatsachen, die § 26 Abs 1 zur Anmeldung nennt. -/
inductive Tatsache26 where
  /-- Satz 1: Übergang eines Geschäftsanteils. -/
  | uebergangEinesGeschaeftsanteils
  /-- Satz 1: Änderung des Namens eines Gesellschafters. -/
  | namensaenderung
  /-- Satz 1: Änderung der für Zustellungen maßgeblichen Anschrift eines Gesellschafters. -/
  | anschriftEinesGesellschafters
  /-- Satz 1: Änderung einer Stammeinlage. -/
  | stammeinlage
  /-- Satz 1: Änderung der geleisteten Einzahlungen eines Gesellschafters. -/
  | einzahlungen
  /-- Satz 2: Änderung der für Zustellungen an die Gesellschaft maßgeblichen Anschrift. -/
  | anschriftDerGesellschaft
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1 Satz 1 und 2 mit § 27:** Besteht die Pflicht, die Tatsache unverzüglich zum Firmenbuch anzumelden? Die Tatsachen des Satzes 1 ‚sobald‘ sie der Gesellschaft nachgewiesen werden: vor dem Nachweis ‚nicht geregelt‘. Die Änderung der Anschrift der Gesellschaft (Satz 2) ‚jede‘, ohne Nachweis. Die Pflicht trifft Geschäftsführer und ihre Stellvertreter (§ 27); für andere ‚nicht geregelt‘. ‚Unverzüglich‘ ist keine Zahl und nicht gerechnet.
    * @key p26/abs1/satz1
    * @key p26/abs1/satz2 -/
def anmeldepflicht26 (p : Person27) (t : Tatsache26) (derGesellschaftNachgewiesen : Bool) : Ausgang :=
  if vorschriftenGelten27 p ≠ .besteht then .nichtGeregelt
  else match t with
    | .anschriftDerGesellschaft => .besteht
    | _ => if derGesellschaftNachgewiesen then .besteht else .nichtGeregelt

/-- **§ 26 Abs 1 Satz 1:** Melden die Geschäftsführer ‚in der zur Vertretung notwendigen Anzahl‘ an? `some true`, wenn mindestens so viele anmelden, wie zur Vertretung notwendig sind. Mehr notwendige oder anmeldende als Geschäftsführer ist eine unmögliche Eingabe: `none`.
    * @key p26/abs1/satz1 -/
def anmeldendeGenuegen26 (geschaeftsfuehrer notwendig anmeldende : Nat) : Option Bool :=
  if geschaeftsfuehrer < notwendig ∨ geschaeftsfuehrer < anmeldende then none
  else some (decide (notwendig ≤ anmeldende))

/-- **§ 26 Abs 2 Satz 1:** Haften die Geschäftsführer für einen Schaden aus schuldhaft falschen Angaben nach Abs 1 oder schuldhaft verzögerter Einreichung? `besteht`, wenn ein solcher Fehler vorliegt, er schuldhaft war und den Schaden verursacht hat (Wertungen). Für die Anschrift eines Gesellschafters ‚nur bei grobem Verschulden‘: Steht fest, dass das Verschulden nicht grob ist, ist die Haftung `ausgeschlossen` (notwendige Bedingung); ist es grob, entscheidet die Verursachung. Ohne falsche oder verzögerte Angabe ‚nicht geregelt‘.
    * @key p26/abs2/satz1 -/
def haftung26 (t : Tatsache26) (falschOderVerzoegert : Bool) (schuldhaft grobesVerschulden schadenVerursacht : Wertung) : Ausgang :=
  if !falschOderVerzoegert then .nichtGeregelt
  else match t with
    | .anschriftEinesGesellschafters =>
        match grobesVerschulden with
        | .nein => .ausgeschlossen
        | .ja => folgeWenn schadenVerursacht
        | .offen => if schadenVerursacht = .nein then .nichtGeregelt else .offen
    | _ => folgeWenn (Wertung.und schuldhaft schadenVerursacht)

/-- Wer den Ersatz verlangt (§ 26 Abs 2 Satz 2). -/
inductive Glaeubiger26 where
  /-- Die Gesellschaft; `straftat1489`: Ist der Schade aus einer Straftat nach § 1489 Satz 2 ABGB entstanden? (Für Dritte steht das im Sachverhalt.) -/
  | gesellschaft (straftat1489 : Wertung)
  | dritter
  deriving DecidableEq, Repr

/-- **§ 26 Abs 2 Satz 2:** Ist die Klage am Tag `klage` vor Ablauf der Verjährung erhoben? Ersatzansprüche der Gesellschaft verjähren in fünf Jahren nach der Anmeldung der Angaben (objektiv, ab dem Tag der Anmeldung, offener Rahmen wie `fuenfJahreAb25`; danach bei möglicher Straftat `offen` wie in `klageRechtzeitig25`, Baustein `nachKurzfrist25`); Ersatzansprüche Dritter nach den allgemeinen Verjährungsregeln, gerechnet mit `ABGB.VerjaehrungSchadenersatz.rechtzeitig` (§ 1489 ABGB: drei Jahre ab Kenntnis, dreißig Jahre). Der Tag der Anmeldung zählt nur für die Gesellschaft, der Sachverhalt nach § 1489 nur für den Dritten. Eine Klage vor der Anmeldung (Gesellschaft) oder vor der schädigenden Handlung (Dritter) ist eine unmögliche Eingabe: `none`.
    * @key p26/abs2/satz2 -/
def klageRechtzeitig26 (k : Fristkalender) (g : Glaeubiger26) (anmeldung : Datum) (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : Datum) : Option Wertung :=
  match g with
  | .gesellschaft s => if klage.toTag < anmeldung.toTag then none else some (nachKurzfrist25 ((fuenfJahreAb25 k anmeldung).rechtzeitig klage.toTag) s)
  | .dritter => if klage.toTag < f.handlung.toTag then none else some (ABGB.VerjaehrungSchadenersatz.rechtzeitig f klage.toTag)

/-! ## Zuweisung von Geschäften und Prokura (§ 28) -/

/-- Wem Betrieb und Vertretung zugewiesen werden (§ 28 Abs 1 Satz 1). -/
inductive Empfaenger28 where
  | einzelneGeschaeftsfuehrer
  | sonstigeBevollmaechtigte
  | beamteDerGesellschaft
  | andere
  deriving DecidableEq, Repr

/-- **§ 28 Abs 1 Satz 1:** Der Betrieb von Geschäften und die Vertretung in diesem Geschäftsbetrieb ‚kann‘ einzelnen Geschäftsführern und sonstigen Bevollmächtigten oder Beamten der Gesellschaft zugewiesen werden: Befugnis `besteht` für diese drei; für andere regelt der Satz nichts.
    * @key p28/abs1/satz1 -/
def zuweisungMoeglich28 : Empfaenger28 → Ausgang
  | .einzelneGeschaeftsfuehrer => .besteht
  | .sonstigeBevollmaechtigte => .besteht
  | .beamteDerGesellschaft => .besteht
  | .andere => .nichtGeregelt

/-- **§ 28 Abs 1 Satz 2:** Die Befugnis bestimmt sich nach der erteilten Vollmacht (`some true`: sie deckt die Rechtshandlung, `some false`: sie schließt sie aus); sagt sie nichts (`none`, ‚im Zweifel‘), erstreckt sie sich auf alle Rechtshandlungen, welche die Ausführung derartiger Geschäfte gewöhnlich mit sich bringt (Wertung; nicht gewöhnliche: ‚nicht geregelt‘). OGH RS0126309 zählt einen wechselseitigen Forderungsverzicht zweier Gesellschaften im Zweifel dazu (Anwendung der Wertung).
    * @key p28/abs1/satz2 -/
def befugnis28 (vollmacht : Option Bool) (gewoehnlichMitSichGebracht : Wertung) : Ausgang :=
  match vollmacht with
  | some true => .besteht
  | some false => .ausgeschlossen
  | none => folgeWenn gewoehnlichMitSichGebracht

/-- **§ 28 Abs 2 (Bestellung):** Wenn der Gesellschaftsvertrag nichts anderes bestimmt, kann die Bestellung eines Prokuristen ‚nur durch sämtliche Geschäftsführer‘ erfolgen. ‚nur‘ ist eine notwendige Bedingung (`notwendigeBedingung`): fehlt einer, `ausgeschlossen`; wirken alle mit, sagt Abs 2 nur, dass die Bedingung erfüllt ist (‚nicht geregelt‘; die Befugnis zur Erteilung der Prokura selbst regelt Abs 2 nicht); bestimmt der Vertrag anderes, ‚nicht geregelt‘. Mehr Mitwirkende als Geschäftsführer oder kein Geschäftsführer: `none`.
    * @key p28/abs2 -/
def prokuraBestellung28 (vertragBestimmtAnderes : Bool) (geschaeftsfuehrer mitwirkende : Nat) : Option Ausgang :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < mitwirkende then none
  else if vertragBestimmtAnderes then some .nichtGeregelt
  else some (notwendigeBedingung (Wertung.ofBool (mitwirkende = geschaeftsfuehrer)))

/-- **§ 28 Abs 2 (Widerruf):** Der Widerruf der Prokura kann, wenn der Gesellschaftsvertrag nichts anderes bestimmt, durch jeden Geschäftsführer erfolgen: `besteht`, sobald einer mitwirkt; ohne Mitwirkenden ‚nicht geregelt‘ (kein Widerruf). `none` wie oben.
    * @key p28/abs2 -/
def prokuraWiderruf28 (vertragBestimmtAnderes : Bool) (geschaeftsfuehrer mitwirkende : Nat) : Option Ausgang :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < mitwirkende then none
  else if vertragBestimmtAnderes then some .nichtGeregelt
  else if 1 ≤ mitwirkende then some .besteht else some .nichtGeregelt

/-! ## Bericht an den Aufsichtsrat (§ 28a) -/

/-- Die Berichte des § 28a. -/
inductive Bericht28a where
  /-- Abs 1 Satz 1: mindestens einmal jährlich. -/
  | jahresbericht
  /-- Abs 1 Satz 2: regelmäßig, mindestens vierteljährlich. -/
  | quartalsbericht
  /-- Abs 1 Satz 3 erster Fall: bei wichtigem Anlass an den Vorsitzenden. -/
  | sonderberichtAnVorsitzenden
  /-- Abs 1 Satz 3 zweiter Fall: Umstände von erheblicher Bedeutung für Rentabilität oder Liquidität, an den Aufsichtsrat. -/
  | sonderberichtAnAufsichtsrat
  deriving DecidableEq, Repr

/-- Ob ein Bericht einer der regelmäßigen ist (Jahres- oder Quartalsbericht). -/
def Bericht28a.regelmaessig : Bericht28a → Bool
  | .jahresbericht | .quartalsbericht => true
  | _ => false

/-- **§ 28a Abs 1:** Besteht die Pflicht zum Bericht? Nur gegenüber einem Aufsichtsrat: ohne ihn ‚nicht geregelt‘. Jahres- und Quartalsbericht `besteht`; die Sonderberichte, wenn der Anlass vorliegt (wichtiger Anlass bzw. Umstände von erheblicher Bedeutung für Rentabilität oder Liquidität, Wertung), ‚unverzüglich‘ (keine Zahl).
    * @key p28a/abs1/satz1
    * @key p28a/abs1/satz2
    * @key p28a/abs1/satz3 -/
def berichtspflicht28a (aufsichtsratBesteht : Bool) (b : Bericht28a) (anlass : Wertung) : Ausgang :=
  if !aufsichtsratBesteht then .nichtGeregelt
  else if b.regelmaessig then .besteht
  else folgeWenn anlass

/-- Wie die Abstände ‚mindestens einmal jährlich‘ und ‚mindestens vierteljährlich‘ gelesen werden (Lesart, keine Voreinstellung). -/
inductive Zaehlung28a where
  /-- In jedem Kalenderjahr bzw. Kalendervierteljahr mindestens ein Bericht. -/
  | kalenderzeitraum
  /-- Zwischen zwei Berichten höchstens ein Jahr bzw. drei Monate. -/
  | hoechstabstand
  deriving DecidableEq, Repr

/-- Die Nummer des Kalenderjahres oder Kalendervierteljahres eines Tages (für die Zählung nach Kalenderzeiträumen). -/
def zeitraum28a (vierteljaehrlich : Bool) (d : Datum) : Nat :=
  if vierteljaehrlich then d.jahr * 4 + (d.monat - 1) / 3 else d.jahr

/-- **§ 28a Abs 1 Satz 1 und 2 (Höchstabstand):** Das Ende, bis zu dem der nächste Bericht nach dem Bericht am Tag `vorheriger` zu erstatten ist: zwölf bzw. drei Monate später (`Datum.plusMonate`, Klemmregel am Monatsende; Annahme). Ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: Rahmen `Regel.keine` und `Regel.art5`, `offen` dazwischen.
    * @key p28a/abs1/satz1
    * @key p28a/abs1/satz2 -/
def hoechstabstandEnde28a (k : Fristkalender) (vierteljaehrlich : Bool) (vorheriger : Datum) : Ende :=
  let t := (Datum.plusMonate vorheriger (if vierteljaehrlich then 3 else 12)).toTag
  let a := Regel.keine.ende k t
  let z := Regel.art5.ende k t
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 28a Abs 1 Satz 1 und 2 (eine Lesart):** Ist der regelmäßige Bericht am Tag `naechster` nach dem am Tag `vorheriger` rechtzeitig? Nach Kalenderzeiträumen: wenn kein ganzer Zeitraum ohne Bericht dazwischen liegt (der nächste Bericht liegt im selben oder im folgenden Zeitraum). Nach dem Höchstabstand: `hoechstabstandEnde28a`. Ein Sonderbericht hat keinen Abstand (‚nicht geregelt‘: `none`), ebenso ein nächster Bericht vor dem vorherigen (unmögliche Eingabe).
    * @key p28a/abs1/satz1
    * @key p28a/abs1/satz2 -/
def rechtzeitigNach28a (z : Zaehlung28a) (k : Fristkalender) (b : Bericht28a) (vorheriger naechster : Datum) : Option Wertung :=
  if !b.regelmaessig ∨ naechster.toTag < vorheriger.toTag then none
  else
    let v := b = .quartalsbericht
    match z with
    | .kalenderzeitraum => some (Wertung.ofBool (decide (zeitraum28a v naechster ≤ zeitraum28a v vorheriger + 1)))
    | .hoechstabstand => some ((hoechstabstandEnde28a k v vorheriger).rechtzeitig naechster.toTag)

/-- **§ 28a Abs 1 Satz 1 und 2 (offene Lesart):** Rechtzeitig nach beiden Lesarten: `ja`; nach keiner: `nein`; sonst `offen`.
    * @key p28a/abs1/satz1
    * @key p28a/abs1/satz2 -/
def rechtzeitig28a (k : Fristkalender) (b : Bericht28a) (vorheriger naechster : Datum) : Option Wertung :=
  match rechtzeitigNach28a .kalenderzeitraum k b vorheriger naechster, rechtzeitigNach28a .hoechstabstand k b vorheriger naechster with
  | some x, some y => some (if x = y then x else .offen)
  | _, _ => none

/-- Die Form eines Berichts. -/
inductive Form28a where
  | schriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- **§ 28a Abs 2 Satz 1 und 2:** Entspricht die Form dem Text? Jahres- und Quartalsberichte ‚sind schriftlich zu erstatten‘ (mündlich: nein), Sonderberichte ‚schriftlich oder mündlich‘. Eine Tatfrage (ob die Form dem Text entspricht), keine Rechtsfolge: Der Text nennt keine Folge des Formfehlers.
    * @key p28a/abs2/satz1
    * @key p28a/abs2/satz2 -/
def formEntspricht28a (b : Bericht28a) (f : Form28a) : Bool :=
  !b.regelmaessig || f = .schriftlich

/-- **§ 28a Abs 2 Satz 1:** Jahres- und Quartalsberichte sind ‚auf Verlangen des Aufsichtsrats mündlich zu erläutern‘: `besteht` bei einem Verlangen; ohne Verlangen ‚nicht geregelt‘; für Sonderberichte regelt der Satz nichts.
    * @key p28a/abs2/satz1 -/
def erlaeuterungspflicht28a (b : Bericht28a) (verlangt : Bool) : Ausgang :=
  if b.regelmaessig && verlangt then .besteht else .nichtGeregelt

/-- **§ 28a Abs 2 Satz 1:** Jahres- und Quartalsberichte ‚sind jedem Aufsichtsratsmitglied auszuhändigen‘: die Zahl der auszuhändigenden Berichte (je Mitglied einer); für Sonderberichte sagt der Satz nichts (`none`, nicht 0).
    * @key p28a/abs2/satz1 -/
def auszuhaendigen28a (b : Bericht28a) (mitglieder : Nat) : Option Nat :=
  if b.regelmaessig then some mitglieder else none

/-! ## Sätze -/

/-- **Satz (§ 27, Stellvertreter wie Geschäftsführer, für alle Eingaben):** Haftung nach § 25 Abs 2 und Anmeldepflicht nach § 26 Abs 1 sind für den Stellvertreter dieselben wie für den Geschäftsführer; für andere Personen regeln beide nichts. -/
theorem stellvertreter_wie_geschaeftsfuehrer27 (o s : Wertung) (t : Tatsache26) (n : Bool) :
    ersatzpflicht25 .stellvertreter o s = ersatzpflicht25 .geschaeftsfuehrer o s ∧
    anmeldepflicht26 .stellvertreter t n = anmeldepflicht26 .geschaeftsfuehrer t n ∧
    ersatzpflicht25 .andere o s = .nichtGeregelt ∧ anmeldepflicht26 .andere t n = .nichtGeregelt := by
  cases o <;> cases s <;> cases t <;> cases n <;> decide

/-- **Satz (§ 25 Abs 1a, der sichere Hafen, für alle Eingaben):** Lässt sich der Geschäftsführer bei einer unternehmerischen Entscheidung feststehend nicht von sachfremden Interessen leiten, ist er angemessen informiert und darf er annehmen, zum Wohl der Gesellschaft zu handeln, ist die Sorgfalt `ja`, gleich was die Wertung nach Abs 1 sagt. -/
theorem hafen_schuetzt25 (w : Wertung) : sorgfaltsgemaess25 true .nein .ja .ja w = .ja := by
  cases w <;> decide

/-- **Satz (§ 25 Abs 1a nennt nur einen hinreichenden Grund, für alle Eingaben):** Ohne unternehmerische Entscheidung entscheidet allein die Wertung nach Abs 1; der Hafen macht nichts zu `nein`. -/
theorem ohne_hafen_abs1_25 (s i a w : Wertung) : sorgfaltsgemaess25 false s i a w = w := by
  cases s <;> cases i <;> cases a <;> cases w <;> decide

/-- § 25 Abs 1 und 1a: Fehlt ein Merkmal des Hafens feststehend, entscheidet Abs 1; ist ein Merkmal offen, bleibt es bei offener Wertung nach Abs 1 offen. -/
theorem sorgfalt25_beispiele :
    sorgfaltsgemaess25 true .ja .ja .ja .offen = .offen ∧ sorgfaltsgemaess25 true .ja .ja .ja .nein = .nein ∧
    sorgfaltsgemaess25 true .nein .nein .ja .nein = .nein ∧ sorgfaltsgemaess25 true .nein .ja .nein .nein = .nein ∧
    sorgfaltsgemaess25 true .offen .ja .ja .nein = .offen ∧ sorgfaltsgemaess25 true .nein .ja .offen .ja = .ja ∧
    sorgfaltsgemaess25 true .nein .ja .ja .nein = .ja := by decide

/-- **Abgleich mit `GmbHG.Organe` (§ 25 Abs 1a, für alle Eingaben):** `Organe.sorgfalt` fasst Abs 1a in drei Bool (sachfremd, angemessene Information, annehmen darf, zum Wohle der Gesellschaft zu handeln). Mit denselben Tatsachen und offener Wertung nach Abs 1 rechnen beide gleich: `jedenfallsSorgfaltsgemaess` dort ist `ja` hier, `offenNachAbs1` dort ist `offen` hier. -/
theorem organe_abgleich_hafen25 (s i w : Bool) :
    sorgfaltsgemaess25 true (Wertung.ofBool s) (Wertung.ofBool i) (Wertung.ofBool w) .offen =
      (match Organe.sorgfalt (.unternehmerischeEntscheidung s i w) with
       | .jedenfallsSorgfaltsgemaess => .ja
       | _ => .offen) := by
  cases s <;> cases i <;> cases w <;> decide

/-- **Abgleich mit `GmbHG.Organe` (Abweichungen):** (1) Fehlt die Annahme, zum Wohl der Gesellschaft zu handeln, greift der Hafen in beiden Modulen nicht (seit der Angleichung von `Organe` im Review zu Paket 2). (2) Zahlung nach dem Zeitpunkt der Antragspflicht, die nach OGH RS0131906 sorgfaltsgemäß ist: `Organe` gibt `nichtErsatzpflichtig`, § 25 Abs 3 Z 2 nach dem Wortlaut `besteht`. (3) Übereinstimmend: Verteilung entgegen Gesetz und Zahlung ohne die Ausnahme sind in beiden Modulen ersatzpflichtig. -/
theorem organe_abgleich25 :
    sorgfaltsgemaess25 true .nein .ja .nein .offen = .offen ∧
    Organe.sorgfalt (.unternehmerischeEntscheidung false true false) = .offenNachAbs1 ∧
    Organe.sorgfalt (.zahlungNachInsolvenzreife true) = .nichtErsatzpflichtig ∧ ersatzpflichtZ2_25 0 10 = .besteht ∧
    Organe.sorgfalt .ausschuettungEntgegenGesetz = .ersatzpflichtig ∧ ersatzpflichtZ1_25 .rueckgabeVonStammeinlagen .nein .ja = .besteht ∧
    Organe.sorgfalt (.zahlungNachInsolvenzreife false) = .ersatzpflichtig := by decide

/-- § 25 Abs 2 und 3: Obliegenheitsverletzung und Schaden; Verteilung (namentlich genannt oder Wertung); Zahlung nach dem Tag der Antragspflicht: am selben Tag ‚nicht geregelt‘, am nächsten `besteht`. -/
theorem ersatz25_beispiele :
    ersatzpflicht25 .geschaeftsfuehrer .ja .ja = .besteht ∧ ersatzpflicht25 .geschaeftsfuehrer .nein .ja = .nichtGeregelt ∧
    ersatzpflicht25 .geschaeftsfuehrer .ja .offen = .offen ∧ ersatzpflicht25 .geschaeftsfuehrer .ja .nein = .nichtGeregelt ∧
    ersatzpflichtZ1_25 .zinsenOderGewinnanteile .nein .ja = .besteht ∧ ersatzpflichtZ1_25 .einziehungEigenerGeschaeftsanteile .nein .nein = .nichtGeregelt ∧
    ersatzpflichtZ1_25 .andere .offen .ja = .offen ∧ ersatzpflichtZ1_25 .andere .nein .ja = .nichtGeregelt ∧
    ersatzpflichtZ1_25 .andere .ja .ja = .besteht ∧ ersatzpflichtZ1_25 .erwerbEigenerGeschaeftsanteile .nein .offen = .offen ∧
    ersatzpflichtZ2_25 10 10 = .nichtGeregelt ∧ ersatzpflichtZ2_25 10 11 = .besteht ∧ ersatzpflichtZ2_25 10 9 = .nichtGeregelt := by decide

/-- **Satz (§ 25 Abs 3 Z 2 wie `IO.InsolvenzGmbH`, Wortlaut-Lesart, für alle Eingaben):** Setzt man den Tag der Antragspflicht auf das Ende der Höchstfrist des § 69 Abs 2 IO (60 Tage ab dem Eintritt), ist die Ersatzpflicht hier genau dann gegeben, wenn `IO.InsolvenzGmbH.zahlungErsatzpflichtigWortlaut` sie gibt. -/
theorem z2_wie_io_wortlaut25 (e z : Nat) :
    ersatzpflichtZ2_25 (e + IO.Insolvenzgruende.hoechstfristTage false) z = .besteht ↔
      IO.InsolvenzGmbH.zahlungErsatzpflichtigWortlaut e z false = true := by
  unfold ersatzpflichtZ2_25 IO.InsolvenzGmbH.zahlungErsatzpflichtigWortlaut
  by_cases h : e + IO.Insolvenzgruende.hoechstfristTage false < z <;> simp [h]

/-- **Satz (§ 25 Abs 3 Z 2 wie `IO.InsolvenzGmbH`, Lesart nach RS0131905, für alle Eingaben):** Setzt man den Tag der Antragspflicht auf den Eintritt der materiellen Insolvenz, ist die Ersatzpflicht hier genau dann gegeben, wenn `IO.InsolvenzGmbH.zahlungErsatzpflichtig` sie ohne die Ausnahme des RS0131906 gibt. -/
theorem z2_wie_io_rechtsprechung25 (e z : Nat) :
    ersatzpflichtZ2_25 e z = .besteht ↔ IO.InsolvenzGmbH.zahlungErsatzpflichtig e z false = true := by
  unfold ersatzpflichtZ2_25 IO.InsolvenzGmbH.zahlungErsatzpflichtig
  by_cases h : e < z <;> simp [h]

/-- § 25 Abs 2, ungeteilte Hand (ausgewiesen: dieselbe Rechnung wie § 10 Abs 4): Schaden 1 000 Euro, geleistet 300 und 200 Euro, offen 500 Euro; genau der Schaden geleistet: 0; mehr: `none`. -/
theorem restschuld25_beispiele :
    restschuld25 100000 [30000, 20000] = some 50000 ∧ restschuld25 100000 [60000, 40000] = some 0 ∧
    restschuld25 100000 [60000, 40001] = none := by decide

/-- § 25 Abs 4: Mit Aufsichtsrat entscheidet seine vorherige Zustimmung; ohne ihn die aller übrigen Geschäftsführer (drei Geschäftsführer: zwei übrige; zwei zugestimmt ‚nicht geregelt‘, einer `besteht`, drei unmöglich); ohne Rechtsgeschäft mit der Gesellschaft ‚nicht geregelt‘; kein Geschäftsführer unmöglich. -/
theorem abs4_25_beispiele :
    haftungAbs4_25 true true false 3 0 .ja = some .besteht ∧ haftungAbs4_25 true true true 3 0 .ja = some .nichtGeregelt ∧
    haftungAbs4_25 true false false 3 2 .ja = some .nichtGeregelt ∧ haftungAbs4_25 true false false 3 1 .ja = some .besteht ∧
    haftungAbs4_25 true false false 3 3 .ja = none ∧ haftungAbs4_25 false false false 3 0 .ja = some .nichtGeregelt ∧
    haftungAbs4_25 true false false 0 0 .ja = none ∧ haftungAbs4_25 true false false 1 0 .ja = some .nichtGeregelt ∧
    haftungAbs4_25 true false false 1 1 .ja = none ∧ haftungAbs4_25 true true false 2 1 .ja = some .besteht ∧
    haftungAbs4_25 true true false 3 0 .nein = some .nichtGeregelt ∧ haftungAbs4_25 true true false 3 0 .offen = some .offen ∧
    haftungAbs4_25 true false false 3 1 .nein = some .nichtGeregelt := by decide

/-- **Wortlaut und Rechtsprechung (§ 25 Abs 4, RS0059772):** Beim einzigen Geschäftsführer ohne Aufsichtsrat nennt der Wortlaut niemanden, die Rechtsprechung die Gesellschafter. Bei mehreren Geschäftsführern und einem Aufsichtsrat nennt der Wortlaut den Aufsichtsrat, die Rechtsprechung (zur Wirksamkeit des Insichgeschäfts) die übrigen Geschäftsführer. Beim einzigen Geschäftsführer mit Aufsichtsrat und bei mehreren ohne Aufsichtsrat stimmen beide überein. -/
theorem abs4_wortlaut_und_rechtsprechung25 :
    zustimmenderWortlaut25 false 1 = some .niemand ∧ zustimmenderRechtsprechung25 false 1 = some .gesellschafter ∧
    zustimmenderWortlaut25 true 3 = some .aufsichtsrat ∧ zustimmenderRechtsprechung25 true 3 = some .uebrigeGeschaeftsfuehrer ∧
    zustimmenderWortlaut25 true 1 = zustimmenderRechtsprechung25 true 1 ∧
    zustimmenderWortlaut25 false 2 = zustimmenderRechtsprechung25 false 2 ∧
    zustimmenderWortlaut25 false 0 = none ∧ zustimmenderRechtsprechung25 true 0 = none := by decide

/-- **Grenze (§ 25 Abs 5 und 7):** Ersatz 1 000 Euro; sind 999,99 Euro für die Gläubiger erforderlich, bleiben trotz der Weisung 999,99 Euro, und ein Verzicht ist in dieser Höhe unwirksam; ab 1 000 Euro der ganze Betrag; ohne feststehenden Betrag `none`. Für andere Ansprüche regelt Abs 7 nichts. -/
theorem abs5_abs7_grenze25 :
    bleibtTrotzWeisung25 100000 (some 99999) = some 99999 ∧ bleibtTrotzWeisung25 100000 (some 100000) = some 100000 ∧
    bleibtTrotzWeisung25 100000 (some 100001) = some 100000 ∧ bleibtTrotzWeisung25 100000 none = none ∧
    unwirksamerTeilVerzicht25 true 100000 (some 99999) = some 99999 ∧ unwirksamerTeilVerzicht25 true 100000 (some 100001) = some 100000 ∧
    unwirksamerTeilVerzicht25 false 100000 (some 99999) = none := by decide

/-- **Satz (§ 25 Abs 5 und Abs 7 ziehen dieselbe Grenze, für alle Eingaben):** Was trotz einer Weisung der Gesellschafter bleibt (Abs 5), ist genau der Teil, auf den ein Verzicht oder Vergleich keine Wirkung hat (Abs 7 mit § 10 Abs 6). Ausgewiesen: Beide Definitionen haben denselben Rumpf. -/
theorem abs5_wie_abs7_25 (e : Nat) (n : Option Nat) : bleibtTrotzWeisung25 e n = unwirksamerTeilVerzicht25 true e n := by
  cases n <;> rfl

/-- **Wortlaut und Rechtsprechung (§ 25 Abs 5, RS0026773, RS0118354):** Für den Teil, den die Gläubiger nicht brauchen, regelt der Wortlaut die Befreiung durch eine Weisung nicht; nach der Rechtsprechung besteht sie im Regelfall, bei einem nichtigen Weisungsbeschluss ist sie ausgeschlossen. -/
theorem weisung25_wortlaut_und_rechtsprechung :
    befreiungDurchWeisung25 .wortlaut true false .ja = .nichtGeregelt ∧ befreiungDurchWeisung25 .rechtsprechung true false .ja = .besteht ∧
    befreiungDurchWeisung25 .rechtsprechung true true .ja = .ausgeschlossen ∧ befreiungDurchWeisung25 .rechtsprechung true false .offen = .offen ∧
    befreiungDurchWeisung25 .rechtsprechung true false .nein = .nichtGeregelt ∧ befreiungDurchWeisung25 .rechtsprechung false false .ja = .nichtGeregelt ∧
    befreiungDurchWeisung25 .wortlaut true true .ja = .nichtGeregelt := by decide

/-- **§ 25 Abs 6, Fristende auf einem Feiertag und einem Sonntag:** Kenntnis am Dienstag, 8. 12. 2026: rechnerisches Ende am Feiertag, Montag, 8. 12. 2031; beide Rahmen verschieben auf Dienstag, 9. 12. 2031; Klage am 9. 12. rechtzeitig, am 10. 12. nicht mehr. Kenntnis am Montag, 2. 3. 2026: Ende am Sonntag, 2. 3. 2031, verschoben auf Montag, 3. 3. 2031. Kenntnis am 29. 2. 2028: Ende am Montag, 28. 2. 2033 (Klemmregel). -/
theorem verjaehrung25_beispiele :
    verjaehrungsende25 (argKalender .offen) ⟨2026, 12, 8⟩ = .am (tagNr 2031 12 9) ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 12, 8⟩ ⟨2031, 12, 9⟩ .nein = some .ja ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 12, 8⟩ ⟨2031, 12, 10⟩ .nein = some .nein ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 12, 8⟩ ⟨2026, 12, 7⟩ .nein = none ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ .nein = some .ja ∧
    verjaehrungsende25 (argKalender .offen) ⟨2026, 3, 2⟩ = .am (tagNr 2031 3 3) ∧
    verjaehrungsende25 (argKalender .offen) ⟨2028, 2, 29⟩ = .am (tagNr 2033 2 28) := by decide +kernel

/-- **§ 25 Abs 6, Samstag (offener Rahmen):** Kenntnis am 14. 6. 2026: rechnerisches Ende am Samstag, 14. 6. 2031. Nach § 903 Satz 3 ABGB bleibt es der Samstag, nach Art 5 EuFrÜb ist es Montag, 16. 6. 2031; dazwischen `offen`: Klage am Samstag `ja`, am Montag `offen`, am Dienstag `nein`. -/
theorem verjaehrung25_samstag :
    fuenfJahreAbNach25 .abgb903 (argKalender .offen) ⟨2026, 6, 14⟩ = .am (tagNr 2031 6 14) ∧
    fuenfJahreAbNach25 .art5 (argKalender .offen) ⟨2026, 6, 14⟩ = .am (tagNr 2031 6 16) ∧
    verjaehrungsende25 (argKalender .offen) ⟨2026, 6, 14⟩ = .offen (tagNr 2031 6 14) (tagNr 2031 6 16) ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 14⟩ .nein = some .ja ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 16⟩ .nein = some .offen ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 17⟩ .nein = some .nein ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 17⟩ .ja = some .offen ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 17⟩ .offen = some .offen ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 14⟩ .ja = some .ja ∧
    klageRechtzeitig25 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2026, 6, 13⟩ .ja = none := by decide +kernel

/-- **Satz (§ 25 Abs 6 rechnet wie § 10 Abs 5, für alle Eingaben):** Ab demselben Tag enden beide fünfjährigen Fristen am selben Tag. Ausgewiesen: Die Definitionen haben denselben Rumpf; der Unterschied liegt im Beginn (Kenntnis hier, Eintragung dort). -/
theorem verjaehrung25_wie_10 (k : Fristkalender) (d : Datum) : verjaehrungsende25 k d = Anmeldung9.verjaehrungsende10 k d := rfl

/-- Muster eines Sachverhalts nach § 1489 ABGB: Handlung, Schaden und Kenntnis (von Schaden, Schädiger und Ursache) am 2. 3. 2026; volljährig, kein Hindernis. -/
def musterFall25 : ABGB.VerjaehrungSchadenersatz.Fall :=
  { handlung := ⟨2026, 3, 2⟩, schadenseintritt := ⟨2026, 3, 2⟩,
    schaden := { tatsaechlich := some ⟨2026, 3, 2⟩, beiErkundigung := none },
    schaediger := { tatsaechlich := some ⟨2026, 3, 2⟩, beiErkundigung := none },
    ursache := { tatsaechlich := some ⟨2026, 3, 2⟩, beiErkundigung := none },
    vorsatzstraftat := false, geburt := .volljaehrig, hindernis := .keines }

/-- § 25 Abs 6 mit § 1489 ABGB: Mit Kenntnis am 2. 3. 2026 ist die Klage am 3. 3. 2031 (Sonntag verschoben) rechtzeitig, am 4. 3. nicht; bei einer Vorsatzstraftat ist sie dann `offen`; ist der Schädiger nicht bekannt, laufen die fünf Jahre nicht (`none`). -/
theorem verjaehrung25_aus_fall :
    klageRechtzeitig25AusFall (argKalender .offen) musterFall25 ⟨2031, 3, 3⟩ = some .ja ∧
    klageRechtzeitig25AusFall (argKalender .offen) musterFall25 ⟨2031, 3, 4⟩ = some .nein ∧
    klageRechtzeitig25AusFall (argKalender .offen) { musterFall25 with vorsatzstraftat := true } ⟨2031, 3, 4⟩ = some .offen ∧
    klageRechtzeitig25AusFall (argKalender .offen) { musterFall25 with schaediger := { tatsaechlich := none, beiErkundigung := none } } ⟨2031, 3, 3⟩ = none := by
  decide +kernel

/-- **Grenze (vertragliche Verkürzung der Frist, Spannung zu Abs 6):** Kenntnis am 2. 3. 2026; das rechnerische Ende ist Sonntag, 2. 3. 2031, verschoben auf Montag, 3. 3. Eine vereinbarte Frist bis 1. 3. 2031 verkürzt die fünf Jahre und ist ausgeschlossen; eine bis Sonntag, 2. 3. ist `offen` (gegenüber dem verschobenen Ende fehlt ein Tag, ob die vereinbarte ebenso verschoben würde, ist offen); eine bis 3. 3. regelt der Rechtssatz nicht. Kenntnis am 10. 3. 2026 (Ende Montag, 10. 3. 2031, Werktag): bis 9. 3. ausgeschlossen, bis 10. 3. nicht geregelt. -/
theorem fristvereinbarung25_grenze :
    fristvereinbarung25 (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 3, 1⟩ = .ausgeschlossen ∧
    fristvereinbarung25 (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ = .offen ∧
    fristvereinbarung25 (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ = .nichtGeregelt ∧
    fristvereinbarung25 (argKalender .offen) ⟨2026, 3, 10⟩ ⟨2031, 3, 9⟩ = .ausgeschlossen ∧
    fristvereinbarung25 (argKalender .offen) ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = .nichtGeregelt := by
  decide +kernel

/-- § 26 Abs 1: Pflicht zur Anmeldung ab dem Nachweis; die Anschrift der Gesellschaft ohne Nachweis; zur Vertretung notwendige Anzahl (zwei von drei genügen, wenn zwei notwendig sind, einer nicht; unmögliche Zahlen `none`). -/
theorem anmeldung26_beispiele :
    anmeldepflicht26 .geschaeftsfuehrer .uebergangEinesGeschaeftsanteils true = .besteht ∧
    anmeldepflicht26 .geschaeftsfuehrer .uebergangEinesGeschaeftsanteils false = .nichtGeregelt ∧
    anmeldepflicht26 .geschaeftsfuehrer .anschriftDerGesellschaft false = .besteht ∧
    anmeldendeGenuegen26 3 2 2 = some true ∧ anmeldendeGenuegen26 3 2 1 = some false ∧
    anmeldendeGenuegen26 3 4 4 = none ∧ anmeldendeGenuegen26 3 2 4 = none := by decide

/-- **Abgleich mit `GmbHG.Organe` (§ 26 Abs 1 und § 18 Abs 2, für alle Eingaben):** Ist Gesamtvertretung vereinbart (alle Geschäftsführer sind zur Vertretung notwendig), genügen die Anmeldenden genau dann, wenn `Organe.wirksamVertreten .gesamt` die Erklärung für wirksam hält. -/
theorem anmeldung26_wie_gesamtvertretung (n m : Nat) (hn : 1 ≤ n) (hm : m ≤ n) :
    anmeldendeGenuegen26 n n m = some (Organe.wirksamVertreten .gesamt n m false) := by
  unfold anmeldendeGenuegen26 Organe.wirksamVertreten
  have h1 : ¬ (n < n ∨ n < m) := by omega
  have h2 : 0 < n := by omega
  split
  · omega
  · simp [h2]

/-- **§ 26 Abs 2 Satz 1, grobes Verschulden nur bei der Anschrift eines Gesellschafters:** Bei leichtem Verschulden haftet der Geschäftsführer für eine falsche Namensänderung, für eine falsche Anschrift eines Gesellschafters ist die Haftung ausgeschlossen. Ohne falsche oder verzögerte Angabe ‚nicht geregelt‘. -/
theorem haftung26_beispiele :
    haftung26 .namensaenderung true .ja .nein .ja = .besteht ∧
    haftung26 .anschriftEinesGesellschafters true .ja .nein .ja = .ausgeschlossen ∧
    haftung26 .anschriftEinesGesellschafters true .ja .ja .ja = .besteht ∧
    haftung26 .anschriftEinesGesellschafters true .ja .offen .ja = .offen ∧
    haftung26 .anschriftEinesGesellschafters true .ja .offen .nein = .nichtGeregelt ∧
    haftung26 .anschriftEinesGesellschafters true .ja .ja .offen = .offen ∧
    haftung26 .stammeinlage true .nein .nein .ja = .nichtGeregelt ∧ haftung26 .stammeinlage true .offen .nein .ja = .offen ∧
    haftung26 .anschriftDerGesellschaft false .ja .ja .ja = .nichtGeregelt := by decide

/-- **Satz (§ 26 Abs 2 Satz 1, ‚nur bei grobem Verschulden‘, für alle Eingaben):** Steht fest, dass das Verschulden bei der Anschrift eines Gesellschafters nicht grob ist, ist die Haftung ausgeschlossen, gleich wie Verschulden und Verursachung gewertet sind. -/
theorem nicht_grob_ausgeschlossen26 (s v : Wertung) :
    haftung26 .anschriftEinesGesellschafters true s .nein v = .ausgeschlossen := by
  cases s <;> cases v <;> rfl

/-- **§ 26 Abs 2 Satz 2, Gesellschaft und Dritter:** Anmeldung am 2. 3. 2026 und Kenntnis des Dritten am selben Tag. Die Gesellschaft kann bis Montag, 3. 3. 2031 klagen (Ende am Sonntag verschoben), der Dritte nach § 1489 ABGB nur drei Jahre lang (am 2. 3. 2029 noch, am 3. 3. 2029 nicht mehr). Nach den fünf Jahren ist bei möglicher Straftat auch für die Gesellschaft `offen`. Eine Klage am 4. 3. 2030 ist für die Gesellschaft rechtzeitig, für den Dritten nicht. Eine Klage vor der Anmeldung bzw. der Handlung ist unmöglich (`none`), eine am selben Tag rechtzeitig. -/
theorem verjaehrung26_beispiele :
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .nein) ⟨2026, 3, 2⟩ musterFall25 ⟨2031, 3, 3⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .nein) ⟨2026, 3, 2⟩ musterFall25 ⟨2031, 3, 4⟩ = some .nein ∧
    klageRechtzeitig26 (argKalender .offen) .dritter ⟨2026, 3, 2⟩ musterFall25 ⟨2029, 3, 2⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) .dritter ⟨2026, 3, 2⟩ musterFall25 ⟨2029, 3, 3⟩ = some .nein ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .nein) ⟨2026, 3, 2⟩ musterFall25 ⟨2030, 3, 4⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) .dritter ⟨2026, 3, 2⟩ musterFall25 ⟨2030, 3, 4⟩ = some .nein ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .nein) ⟨2026, 3, 2⟩ musterFall25 ⟨2026, 3, 1⟩ = none ∧
    klageRechtzeitig26 (argKalender .offen) .dritter ⟨2026, 3, 2⟩ musterFall25 ⟨2026, 3, 1⟩ = none ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .nein) ⟨2026, 3, 2⟩ musterFall25 ⟨2026, 3, 2⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) .dritter ⟨2026, 3, 2⟩ musterFall25 ⟨2026, 3, 2⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .ja) ⟨2026, 3, 2⟩ musterFall25 ⟨2031, 3, 4⟩ = some .offen ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .offen) ⟨2026, 3, 2⟩ musterFall25 ⟨2031, 3, 4⟩ = some .offen ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .ja) ⟨2026, 3, 2⟩ musterFall25 ⟨2031, 3, 3⟩ = some .ja ∧
    klageRechtzeitig26 (argKalender .offen) (.gesellschaft .ja) ⟨2026, 3, 2⟩ musterFall25 ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- § 28 Abs 1: Zuweisung und Umfang der Befugnis nach der Vollmacht oder im Zweifel. -/
theorem befugnis28_beispiele :
    zuweisungMoeglich28 .einzelneGeschaeftsfuehrer = .besteht ∧ zuweisungMoeglich28 .sonstigeBevollmaechtigte = .besteht ∧
    zuweisungMoeglich28 .beamteDerGesellschaft = .besteht ∧ zuweisungMoeglich28 .andere = .nichtGeregelt ∧
    befugnis28 (some true) .nein = .besteht ∧ befugnis28 (some false) .ja = .ausgeschlossen ∧
    befugnis28 none .ja = .besteht ∧ befugnis28 none .nein = .nichtGeregelt ∧ befugnis28 none .offen = .offen := by decide

/-- **Grenze (§ 28 Abs 2):** Drei Geschäftsführer: Bestellung eines Prokuristen mit dreien `besteht`, mit zweien `ausgeschlossen`; Widerruf durch einen oder alle `besteht`, auch durch den einzigen Geschäftsführer; bestimmt der Vertrag anderes, ‚nicht geregelt‘; vier Mitwirkende bei drei Geschäftsführern unmöglich. -/
theorem prokura28_grenze :
    prokuraBestellung28 false 3 3 = some .nichtGeregelt ∧ prokuraBestellung28 false 3 2 = some .ausgeschlossen ∧
    prokuraBestellung28 true 3 1 = some .nichtGeregelt ∧ prokuraBestellung28 false 3 4 = none ∧ prokuraBestellung28 false 0 0 = none ∧
    prokuraWiderruf28 false 3 1 = some .besteht ∧ prokuraWiderruf28 false 3 0 = some .nichtGeregelt ∧
    prokuraWiderruf28 true 3 1 = some .nichtGeregelt ∧ prokuraWiderruf28 false 3 4 = none ∧
    prokuraWiderruf28 false 1 1 = some .besteht ∧ prokuraWiderruf28 false 3 3 = some .besteht := by decide

/-- **Satz (§ 28 Abs 2 wie die Gesamtvertretung des § 18 Abs 2 in `GmbHG.Organe`, für alle Eingaben):** Ohne abweichenden Vertrag ist die Bestellung eines Prokuristen genau dann ausgeschlossen, wenn `Organe.wirksamVertreten .gesamt` eine Erklärung derselben Mitwirkenden für unwirksam hält. -/
theorem prokura28_wie_gesamtvertretung (n m : Nat) (hn : 1 ≤ n) (hm : m ≤ n) :
    prokuraBestellung28 false n m = some .ausgeschlossen ↔ Organe.wirksamVertreten .gesamt n m false = false := by
  unfold prokuraBestellung28 Organe.wirksamVertreten
  have h1 : ¬ (n = 0 ∨ n < m) := by omega
  by_cases h : m = n
  · subst h; simp [Wertung.ofBool, notwendigeBedingung]; omega
  · have h3 : ¬ n ≤ m := by omega
    simp [h1, h, h3, Wertung.ofBool, notwendigeBedingung]

/-- § 28a Abs 1: Berichtspflicht nur gegenüber einem Aufsichtsrat; Sonderberichte nach dem Anlass. Der Anlass ist für die regelmäßigen Berichte unerheblich. -/
theorem bericht28a_beispiele :
    berichtspflicht28a false .jahresbericht .ja = .nichtGeregelt ∧ berichtspflicht28a true .quartalsbericht .nein = .besteht ∧
    berichtspflicht28a true .sonderberichtAnVorsitzenden .ja = .besteht ∧ berichtspflicht28a true .sonderberichtAnAufsichtsrat .offen = .offen ∧
    berichtspflicht28a true .sonderberichtAnAufsichtsrat .nein = .nichtGeregelt := by decide

/-- **Satz (§ 28a Abs 1 Satz 1 und 2, der Anlass ist für Jahres- und Quartalsbericht unerheblich, für alle Eingaben).** -/
theorem anlass_unerheblich28a (a : Bool) (w : Wertung) :
    berichtspflicht28a a .jahresbericht w = berichtspflicht28a a .jahresbericht .nein ∧
    berichtspflicht28a a .quartalsbericht w = berichtspflicht28a a .quartalsbericht .nein := by
  cases a <;> cases w <;> decide

/-- **§ 28a, die beiden Lesarten:** Quartalsbericht am 15. 1. 2026, der nächste am 10. 4. 2026: nach beiden rechtzeitig. Am 30. 6. 2026: nach Kalendervierteljahren rechtzeitig (zweites Vierteljahr), nach dem Höchstabstand nicht (Ende 15. 4. 2026), also `offen`. Am 1. 7. 2026: nach beiden nicht (das zweite Vierteljahr blieb ohne Bericht). Jahresbericht am 1. 1. 2026 und am 31. 12. 2027: nach Kalenderjahren rechtzeitig, nach dem Höchstabstand nicht. Ein Sonderbericht hat keinen Abstand, ein früherer nächster Bericht ist unmöglich: `none`. Über den Jahreswechsel: Bericht am 15. 11. 2026, der nächste am 20. 3. 2027 ist nach Kalendervierteljahren rechtzeitig, am 1. 4. 2027 nicht; zwei Berichte am selben Tag sind rechtzeitig. -/
theorem lesarten28a :
    rechtzeitig28a kalender2026 .quartalsbericht ⟨2026, 1, 15⟩ ⟨2026, 4, 10⟩ = some .ja ∧
    rechtzeitigNach28a .kalenderzeitraum kalender2026 .quartalsbericht ⟨2026, 1, 15⟩ ⟨2026, 6, 30⟩ = some .ja ∧
    rechtzeitigNach28a .hoechstabstand kalender2026 .quartalsbericht ⟨2026, 1, 15⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    rechtzeitig28a kalender2026 .quartalsbericht ⟨2026, 1, 15⟩ ⟨2026, 6, 30⟩ = some .offen ∧
    rechtzeitig28a kalender2026 .quartalsbericht ⟨2026, 1, 15⟩ ⟨2026, 7, 1⟩ = some .nein ∧
    rechtzeitigNach28a .kalenderzeitraum kalender2026 .jahresbericht ⟨2026, 1, 1⟩ ⟨2027, 12, 31⟩ = some .ja ∧
    rechtzeitigNach28a .hoechstabstand kalender2026 .jahresbericht ⟨2026, 1, 1⟩ ⟨2027, 12, 31⟩ = some .nein ∧
    rechtzeitig28a kalender2026 .sonderberichtAnAufsichtsrat ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = none ∧
    rechtzeitig28a kalender2026 .quartalsbericht ⟨2026, 4, 1⟩ ⟨2026, 3, 31⟩ = none ∧
    rechtzeitigNach28a .kalenderzeitraum kalender2026 .quartalsbericht ⟨2026, 11, 15⟩ ⟨2027, 3, 20⟩ = some .ja ∧
    rechtzeitigNach28a .kalenderzeitraum kalender2026 .quartalsbericht ⟨2026, 11, 15⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    rechtzeitig28a kalender2026 .quartalsbericht ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ = some .ja := by decide

/-- **§ 28a, Ende des Höchstabstands auf einem Feiertag und einem Samstag (Rahmen offen):** Quartalsbericht am 8. 9. 2026: rechnerisches Ende Dienstag, 8. 12. 2026 (Feiertag); nach Art 5 EuFrÜb Mittwoch, 9. 12., ohne Verschiebung der 8. 12.; der Bericht am 8. 12. ist nach dem Höchstabstand rechtzeitig, am 9. 12. `offen`, am 10. 12. nicht. Quartalsbericht am 5. 9. 2026: Ende Samstag, 5. 12. 2026, `offen` bis Montag, 7. 12. -/
theorem hoechstabstand28a_feiertag :
    hoechstabstandEnde28a kalender2026 true ⟨2026, 9, 8⟩ = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    rechtzeitigNach28a .hoechstabstand kalender2026 .quartalsbericht ⟨2026, 9, 8⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    rechtzeitigNach28a .hoechstabstand kalender2026 .quartalsbericht ⟨2026, 9, 8⟩ ⟨2026, 12, 9⟩ = some .offen ∧
    rechtzeitigNach28a .hoechstabstand kalender2026 .quartalsbericht ⟨2026, 9, 8⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    hoechstabstandEnde28a kalender2026 true ⟨2026, 9, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    hoechstabstandEnde28a kalender2026 false ⟨2026, 3, 10⟩ = .am (tagNr 2027 3 10) := by decide

/-- § 28a Abs 2: Form, Erläuterung und Aushändigung. -/
theorem form28a_beispiele :
    formEntspricht28a .jahresbericht .schriftlich = true ∧ formEntspricht28a .quartalsbericht .muendlich = false ∧
    formEntspricht28a .sonderberichtAnVorsitzenden .muendlich = true ∧ formEntspricht28a .sonderberichtAnAufsichtsrat .schriftlich = true ∧
    erlaeuterungspflicht28a .jahresbericht true = .besteht ∧ erlaeuterungspflicht28a .jahresbericht false = .nichtGeregelt ∧
    erlaeuterungspflicht28a .sonderberichtAnAufsichtsrat true = .nichtGeregelt ∧
    auszuhaendigen28a .quartalsbericht 4 = some 4 ∧ auszuhaendigen28a .sonderberichtAnVorsitzenden 4 = none := by decide

/-- Frühjahr 2020: Fünf Jahre ab dem 20. März 2015 enden am 20. März 2020; ab dem 23. März 2015 zählen die 40 Tage (ohne Verschiebung: 2. Mai 2020). -/
example :
    fuenfJahreAbNach25 .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2015, 3, 20⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    fuenfJahreAbNach25 .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2015, 3, 23⟩ = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 2) := by decide +kernel

end AustrianLawLean.GmbHG.Haftung25
