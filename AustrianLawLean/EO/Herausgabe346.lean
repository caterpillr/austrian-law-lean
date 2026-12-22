import AustrianLawLean.EO.Zahlung309
import AustrianLawLean.EO.Verwalter308
import AustrianLawLean.EO.Abbruch277b
import AustrianLawLean.EO.Verwahrung258
import AustrianLawLean.ABGB.UebergabeArten

/-!
# Herausgabe oder Leistung beweglicher Sachen (§§ 346 bis 348 EO)

Wann bewegliche Sachen dem Verpflichteten wegzunehmen und dem betreibenden Gläubiger einzuhändigen sind und welche Exekutionsart dafür gilt (§ 346); welche Angaben der Verpflichtete zu machen hat, wenn die Sachen nicht vorgefunden werden, wann er sie wiederholen muss und wie sie erzwungen werden (§ 346a); was gilt, wenn ein Dritter die Sachen hat (§ 347); wie Sachen übergeben werden, die keine körperliche Übergabe zulassen (§ 348). Die Angabepflicht rechnet über `Vermoegensverzeichnis47` und `Abbruch277b`, die Überweisung des Herausgabeanspruchs über `Verwalter308.befugnis308`, die Gewahrsame über `Verwahrung258.Gewahrsame262`, die Übergabe durch Zeichen über `ABGB.UebergabeArten.uebergabeDurchZeichen`, das Vollstreckungsorgan über `Mitwirkung27a.alsOrgan27a`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 346 (`NOR40237131`), § 346a (`NOR40066155`), § 347 (`NOR40233867`), § 348 (`NOR40237132`).

Zitierte Normen außerhalb der Fassung: EO § 24 (`NOR12038076`, in `Vollstreckungsorgan24`, über `Mitwirkung27a.alsOrgan27a`), § 27a (`NOR40233564`, in `Mitwirkung27a`, über `Mitwirkung27a.erzwingung27a`), § 47 Abs 2 und § 48 (`NOR40233559`, `NOR40233560`, in `Vermoegensverzeichnis47`, über `Vermoegensverzeichnis47.aufnahmePflicht47`, `Vermoegensverzeichnis47.abgegeben47`, `Vermoegensverzeichnis47.vorfuehrung48`, `Vermoegensverzeichnis47.haftWegenVerweigerung48`, `Vermoegensverzeichnis47.haftAm48` und `Vermoegensverzeichnis47.aufnahmeDurchOrgan48`), § 262 (in `Verwahrung258`, nur die Einteilung `Verwahrung258.Gewahrsame262`), § 279a (in `Abbruch277b`, über `Abbruch277b.nochmals279a`), § 308 Abs 1 (`NOR40233830`, in `Verwalter308`, über `Verwalter308.befugnis308`), § 309 Abs 2 (in `Zahlung309`, über `Zahlung309.vollzug309`); ABGB § 427 (`NOR12018154`, in `ABGB.UebergabeArten`).


Zitate:
* **§ 346 EO:**
  * § 346 Abs 1 Satz 1: „Hat der Verpflichtete bestimmte bewegliche Sachen oder bewegliche Sachen bestimmter Gattung zu übergeben und befinden sich diese in seiner Gewahrsame, so sind sie infolge Auftrages des Exekutionsgerichts vom Vollstreckungsorgan dem Verpflichteten wegzunehmen und dem betreibenden Gläubiger gegen Empfangsbestätigung einzuhändigen.“
  * § 346 Abs 1 Satz 2: „Der Vollzugsauftrag erfasst auch die Aufnahme eines Vermögensverzeichnisses nach § 346a.“
  * § 346 Abs 2: „Diese Vorschrift findet auch Anwendung, wenn der Verpflichtete Wertpapiere oder eine bestimmte Quantität von vertretbaren Sachen zu leisten hat.“
* **§ 346a EO:**
  * § 346a Abs 1: „Wenn die Sachen, wegen deren Herausgabe oder Leistung Exekution geführt wird, beim Verpflichteten nicht vorgefunden werden, hat er vor Gericht oder vor dem Vollstreckungsorgan anzugeben, wo sich diese Sachen befinden, oder dass er sie nicht besitze und auch nicht wisse, wo sie sich befinden.“
  * § 346a Abs 2: „Der Verpflichtete kann nach einer Vermögensangabe nach Abs. 1 auf Antrag desselben betreibenden Gläubigers und wegen desselben Anspruchs zur nochmaligen Vermögensangabe vor Gericht nur dann verhalten werden, wenn der betreibende Gläubiger glaubhaft macht, dass sich seither die Sachlage in Bezug auf die Innehabung der Sachen oder das Wissen des Verpflichteten geändert hat.“
  * § 346a Abs 3: „Auf die Vermögensangabe sind § 47 Abs. 2 über die Belehrung, die Protokolleinsicht und die Bestätigung durch den Verpflichteten sowie § 48 anzuwenden.“
* **§ 347 EO:**
  * § 347 Abs 1: „In derselben Weise kann die Exekution zu Gunsten eines auf Übergabe beweglicher Sachen gerichteten Anspruches geführt werden, wenn sich die herauszugebenden Sachen in der Gewahrsame eines zu ihrer Ausfolgung bereiten Dritten befinden.“
  * § 347 Abs 2 Satz 1: „Wird von dem Dritten die Herausgabe der Sachen verweigert, so kann der betreibende Gläubiger beim Exekutionsgericht beantragen, dass ihm der wider den Inhaber der Sachen bestehende Anspruch des Verpflichteten auf Herausgabe der Sachen überwiesen werde.“
  * § 347 Abs 2 Satz 2: „Auf diese Überweisung haben die für die Überweisung von Geldforderungen zur Einziehung erlassenen Vorschriften entsprechend Anwendung zu finden.“
* **§ 348 EO:**
  * § 348 Abs 1 Satz 1: „Betreffs solcher Sachen, welche ihrer Beschaffenheit nach eine körperliche Übergabe nicht zulassen, hat das Vollstreckungsorgan nach Maßgabe der Bestimmungen des § 427 a. b. G. B. vorzugehen.“
  * § 348 Abs 1 Satz 2: „Die hiernach dem betreibenden Gläubiger einzuhändigenden Urkunden und Werkzeuge hat das Vollstreckungsorgan dem Verpflichteten wegzunehmen.“
  * § 348 Abs 2 Satz 1: „Auf den im Sinne des § 427 a. b. G. B. dem betreibenden Gläubiger vom Vollstreckungsorgan zu übergebenden Urkunden hat letzteres anzumerken, dass die Übergabe behufs Vollstreckung des bestimmt zu bezeichnenden Anspruches erfolgt sei.“
  * § 348 Abs 2 Satz 2: „Die nach Vorschrift des bürgerlichen Rechtes zum Zwecke der Übertragung sonst noch erforderlichen urkundlichen Erklärungen sind vom Exekutionsgericht oder auf Grund der Ermächtigung des Exekutionsgerichts vom Vollstreckungsorgan abzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 346 (33 Treffer), § 346a (0 Treffer), § 347 (7 Treffer), § 348 (2 Treffer). Zu § 346 sind nur die ersten zehn gelesen, zu §§ 347 und 348 alle; zu § 346a ist unter dieser Norm nichts verzeichnet. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 346, OGH **RS0004333** (`ECLI:AT:OGH0002:1955:RS0004333`, 1Ob451/55; 7Ob182/56; 7Ob350/57; 3Ob58/64; 3Ob215/16p; 3Ob180/21y; 3Ob208/25x; 2026-01-27): »Das Gericht kann nicht anstatt der gemäß § 353 EO beantragten Exekution die Exekution nach § 346 EO bewilligen, weil ein solcher Antrag nicht gestellt worden war; beide Exekutionsarten sind voneinander verschieden und haben verschiedene Voraussetzungen; die Handlungen, bzw die geschuldete Leistung nach § 353 EO sind andere Handlungen als die nach § 346 EO erzwingbaren. Letztere beinhalten nur die Übergabe (Leistung, Lieferung). die nach § 353 EO erzwingbaren Handlungen setzen dagegen eine darüber hinausgehende Handlung voraus.« Einordnung: § 346 erfasst nur die Übergabe, § 353 darüber hinausgehende Handlungen; das Gericht kann nicht eine nicht beantragte Exekutionsart bewilligen: `wegNach346` (Leistungen über die Übergabe hinaus). **Ergänzung** (siehe Spannungen).
* § 346, OGH **RS0004351** (`ECLI:AT:OGH0002:1923:RS0004351`, Präs519/23; 3Ob58/64; 3Ob105/77; 3Ob21/25x; 2025-02-26): »Die Exekution zur Erwirkung der Herausgabe oder Leistung bestimmter beweglicher Sachen oder beweglicher Sachen bestimmter Gattung ist nicht nach §§ 353 und 354 EO, sondern nur nach §§ 346 bis 348 EO zu bewilligen und zu vollziehen, und zwar nach § 346 EO auch dann, wenn im Exekutionsantrage nicht angegeben ist, in wessen Gewahrsame sich diese Sachen befinden. Lautet der Exekutionstitel zugleich auf weitere Erfüllungshandlungen, zB Verpackung, Versendung, Versicherung dieser Sachen usw, so kann mit der Exekution nach §§ 346 bis 348 EO betreffs der Hauptsache auch die Exekution nach §§ 353 oder 354 EO hinsichtlich dieser weiteren Verbindlichkeiten erwirkt, jedoch erst vollzogen werden, wenn die Exekution nach §§ 346 bis 348 EO zum Ziele geführt hat. Die Exekution zur Erwirkung der Herausgabe oder Leistung von beweglichen Sachen, die nach der Natur des Anspruches vorerst vom Verpflichteten oder auf seine Veranlassung hergestellt werden müssen, ist nicht nach § 346 EO, sondern nach §§ 353 oder 354 EO zu erwirken.« Einordnung: **Ergänzung** (siehe Spannungen): `wegNach346`. Dass die Exekution auch ohne Angabe der Gewahrsame zu bewilligen ist, betrifft die Bewilligung; die Reihenfolge des Vollzugs (Hauptsache vor weiteren Verbindlichkeiten) ist nicht modelliert.
* § 346, OGH **RS0004381** (`ECLI:AT:OGH0002:1954:RS0004381`, 3Ob25/54; 2Ob568/54; 1Ob451/55; 7Ob182/56; 7Ob350/57; 3Ob498/58; 3Ob58/64; 3Ob215/16p; 2017-02-22): »Die Exekution zur Erwirkung der Leistung beweglicher Sachen bestimmter Gattung ist nicht nach § 353 EO, sondern nur nach §§ 346 - 348 EO zu bewilligen, auch wenn im Exekutionsantrage nicht angegeben ist, in wessen Gewahrsame diese Sachen sich befinden. Der Exekutionsantrag ist abzuweisen, wenn der Gläubiger behauptet, daß der Verpflichtete die Sachen nicht besitze und er deshalb Exekution nach § 353 EO beantragt.« Einordnung: Wie RS0004351 für Gattungssachen: `wegNach346`. Die Abweisung des Antrags bei der Behauptung, der Verpflichtete besitze die Sachen nicht, ist nicht modelliert.
* § 346, OGH **RS0004357** (`ECLI:AT:OGH0002:1958:RS0004357`, 3Ob498/58; 3Ob320/59; 3Ob189/01t; 3Ob176/08s; 3Ob153/12i; 3Ob207/14h; 3Ob219/15z; 3Ob215/16p; 2017-02-22): »Die im § 354 EO angeführten Exekutionsmittel sind weder primär noch subsidiär zur Erwirkung der in den §§ 346 ff EO angeführten Exekution anwendbar (siehe hiezu JBl 1954,620).« Einordnung: Die Mittel des § 354 sind auch nicht subsidiär anwendbar: `wegNach346` (der Weg nach §§ 353 oder 354 ist bei den genannten Leistungen ausgeschlossen).
* § 346, OGH **RS0004328** (`ECLI:AT:OGH0002:1964:RS0004328`, 3Ob83/64; 2Ob179/12f; 2013-10-23): »Bei der Exekution auf Herausgabe von Fahrnissen trifft den Verpflichteten keine Lieferverpflichtung, vielmehr wird ein aktives Tun des betreibenden Gläubigers (Abholung der Gegenstände) vorausgesetzt.« Einordnung: **Ergänzung** (siehe Spannungen): keine Lieferpflicht des Verpflichteten, Abholung durch den Gläubiger: `beitragNach346`.
* § 346, OGH **RS0074250** (`ECLI:AT:OGH0002:1995:RS0074250`, 3Ob77/95; 3Ob48/11x; 2011-05-11): »Die Verpflichtung zur Gewährung von Einsicht in Urkunden am Sitz des Verpflichteten ist weder nach § 346 EO noch nach § 355 EO sondern, weil auch nicht die Erzwingung einer vertretbaren Handlung nach § 355 EO vorliegt, ausschließlich nach § 354 EO zu vollstrecken.« Einordnung: Die Einsicht in Urkunden am Sitz des Verpflichteten ist nach § 354 zu vollstrecken: `wegNach346` (`Leistung346.weitereHandlung`). Zwischen § 353 und § 354 unterscheidet dieses Modul nicht.
* § 346, OGH **RS0002816** (`ECLI:AT:OGH0002:1960:RS0002816`, 3Ob467/60; 6Ob79/70; 8Ob8/93; 3Ob33/08m; 2008-04-10): »Festhalten an der Rechtsprechung, dass nach der Beschreibung und Schätzung des Zubehörs im Zwangsversteigerungsverfahren eine Veräußerung von Zubehörstücken grundsätzlich unzulässig ist; ebenso auch Exekution nach § 346 EO.« Einordnung: Exekution nach § 346 auf Zubehörstücke nach Beschreibung und Schätzung im Zwangsversteigerungsverfahren ‚grundsätzlich‘ unzulässig: Schranke aus einem anderen Verfahren (Zubehör in der Exekution: `Unpfaendbar250.zubehoer252`); hier nicht modelliert.
* § 346, OGH **RS0112774** (`ECLI:AT:OGH0002:1999:RS0112774`, 3Ob322/98v; 1999-11-24): »Im Exekutionsantrag ist anzugeben, wo die Exekution zu vollziehen ist; die Exekution wird dann in der Weise vollzogen, dass die bewegliche Sache dem Verpflichteten abgenommen und dort der betreibenden Partei übergeben wird.« Einordnung: **Ergänzung** (siehe Spannungen): Angabe des Vollzugsorts im Antrag: `beitragNach346`. Dass die Sache am Ort der Abnahme übergeben wird, bestätigt die Abholung.
* § 346, OGH **RS0004187** (`ECLI:AT:OGH0002:1968:RS0004187`, 3Ob38/68; 3Ob45/81; 1981-05-20): »Befinden sich Papiere der in § 296 EO genannten Art in der Gewahrsame eines zu ihere Herausgabe nicht bereiten Dritten, so muß der Anspruch auf Herausgabe gemäß § 325 EO in der Form des § 294 EO gepfändet und überwiesen, bei weiterer Verweigerung auf Herausgabe geklagt und auf Grund dieses Titels gemäß § 346 EO das Papier abgenommen werden.« Einordnung: Rechtssatz zu einer früheren Fassung (Pfändung des Herausgabeanspruchs nach § 325 alt): im Ergebnis die Abfolge des § 347 Abs 2, Überweisung und Klage gegen den nicht bereiten Dritten (`ueberweisungsantrag347`, `befugnis347`), dann Abnahme auf Grund des neuen Titels nach § 346.
* § 346, OGH **RS0004053** (`ECLI:AT:OGH0002:1980:RS0004053`, 1Ob654/80; 1980-09-17): »Nach § 306 Abs 1 EO hat der Verpflichtete dem betreibenden Gläubiger, dem die Forderung überwiesen wurde, unter anderem die über die Forderung vorhandenen Urkunden herauszugeben. Gibt er solche Urkunden nicht heraus, kann gegen ihn auf Antrag des betreibenden Gläubigers im Wege der Exekution (§§ 346, 347 EO) die Ausfolgung erwirkt werden; der Antrag ist beim Exekutionsgericht zu stellen (§ 306 Abs 2 EO) und wird im Akt über die Forderungsexekution erledigt (Heller-Berger-Stix 2196).« Einordnung: Ausfolgung der Urkunden über eine überwiesene Forderung (§ 306 Abs 2) nach §§ 346, 347: ein weiterer Verweis auf diese Bestimmungen; § 306 steht in `Ueberweisung303`, hier nicht eigens modelliert.
* § 347, OGH **RS0003638** (`ECLI:AT:OGH0002:1950:RS0003638`, 2Ob787/50; 3Ob344/51; 3Ob528/56 (3Ob529/56); 4Ob505/93; 1993-01-26): »Auch der Anwalt einer Partei ist Dritter iS der §§ 262, 347 EO insoferne er eine der Partei gehörige bewegliche Sache in deren Namen verwahrt.« Einordnung: Auch der Anwalt einer Partei ist Dritter: Einordnung der Person ist eine Tatsache (`Verwahrung258.Gewahrsame262`).
* § 347, OGH **RS0004385** (`ECLI:AT:OGH0002:1951:RS0004385`, 3Ob706/50; 2Ob257/53 (2Ob258/53); 1Ob693/81; 1981-08-26): »Kann eine zwangsweise Räumung nicht nach § 349 EO vollzogen werden, weil sich ein Dritter in der Wohnung befindet, so sind die Grundsätze des § 347 EO anzuwenden. Eine Exekutionsführung nach § 354 EO kommt nicht in Betracht.« Einordnung: Befindet sich bei der Räumung ein Dritter in der Wohnung, gelten die Grundsätze des § 347: im Modul zu § 349 modelliert, nicht hier.
* § 347, OGH **RS0004053** (`ECLI:AT:OGH0002:1980:RS0004053`, 1Ob654/80; 1980-09-17): »Nach § 306 Abs 1 EO hat der Verpflichtete dem betreibenden Gläubiger, dem die Forderung überwiesen wurde, unter anderem die über die Forderung vorhandenen Urkunden herauszugeben. Gibt er solche Urkunden nicht heraus, kann gegen ihn auf Antrag des betreibenden Gläubigers im Wege der Exekution (§§ 346, 347 EO) die Ausfolgung erwirkt werden; der Antrag ist beim Exekutionsgericht zu stellen (§ 306 Abs 2 EO) und wird im Akt über die Forderungsexekution erledigt (Heller-Berger-Stix 2196).« Einordnung: Wie zu § 346.
* § 347, OGH **RS0003430** (`ECLI:AT:OGH0002:1932:RS0003430`, 3Ob297/32; 3Ob97/64; 1964-09-08): »§ 251 EO ist bei Vollstreckung von Ansprüchen, die nicht Geldforderungen sind, nicht anzuwenden.« Einordnung: § 251 gilt nicht bei Ansprüchen, die keine Geldforderungen sind: § 251 ist hier keine Eingabe; nicht modelliert.
* § 347, OGH **RS0004189** (`ECLI:AT:OGH0002:1963:RS0004189`, 3Ob136/63; 1963-10-09): »Das Exekutionsgericht darf dann, wenn die Gegenleistung in Geld besteht, nicht der betreibenden Partei die Ermächtigung zur Zahlung erteilen und dem Verpflichteten die Zahlung auftragen.« Einordnung: Gegenleistung in Geld: keine Ermächtigung zur Zahlung durch das Exekutionsgericht; betrifft Zug-um-Zug-Titel (§ 8), nicht modelliert.
* § 347, OGH **RS0001984** (`ECLI:AT:OGH0002:1958:RS0001984`, 3Ob149/58; 1958-03-27): »Die Zulässigkeit von Eventualexekutionsanträgen ist im allgemeinen zu verneinen. Wohl aber kann mit dem Exekutionsantrag nach § 347 Abs 1 EO ein Eventualantrag nach § 347 Abs 2 EO verbunden werden.« Einordnung: **Ergänzung** (siehe Spannungen): `eventualantragNach347`.
* § 347, OGH **RS0004272** (`ECLI:AT:OGH0002:1957:RS0004272`, 1Ob294/57; 1957-05-29): »Die Exekution zur Hereinbringung einer Geldforderung durch Pfändung und Überweisung des dem Verpflichteten als Käufer einer Liegenschaft gegen den Verwahrer der Kaufvertragsurkunde zustehenden Anspruches auf deren Herausgabe ist unzulässig. Eine Kaufvertragsurkunde, die in der Regel nur ein Beweisdokument ist und keinen Verkehrswert hat, läßt eine Umsetzung in Geld nicht zu.« Einordnung: Betrifft die Hereinbringung einer Geldforderung durch Pfändung eines Herausgabeanspruchs, nicht § 347; nicht modelliert.
* § 348, OGH **RS0004392** (`ECLI:AT:OGH0002:1974:RS0004392`, 6Ob264/73; 1974-01-24): »Das im Wege einer einstweiligen Verfügung angestrebte Verbot der Veräußerung oder Belastung muß gem § 384 Abs 2 EO im Grundbuch angemerkt werden; ein eingeschränktes Veräußerungsverbot, nämlich das Verbot einer Veräußerung im Zusammenhang mit einer beabsichtigen Errichtung einer Wasserversorgungsanlage, wäre nicht eintragungsfähig.« Einordnung: Betrifft § 384 Abs 2 (einstweilige Verfügung, `Verfuegungsvollzug383`), nicht § 348.
* § 348, OGH **RS0004390** (`ECLI:AT:OGH0002:1953:RS0004390`, 3Ob294/53; 1953-05-20): »Unzulässigkeit der Exekution dadurch, daß der Vollstrecker dem Betreibenden in den Besitz der rückzustellenden ideellen Hälfte der Liegenschaft setzt und alles rechtliche und sachliche Zubehör an der ideellen Hälfte durch Zeichen übergibt, indem er die auf den Liegenschaften vorhandenen Maschinen und Einrichtungsgegenstände genau verzeichnet und mit einem Merkmal versieht.« Einordnung: Übergabe des Zubehörs einer ideellen Liegenschaftshälfte durch Zeichen ist unzulässig: betrifft die Übergabe nach § 349 (ideeller Anteil); nicht hier modelliert.

## Spannungen

### Die Exekutionsarten schließen einander aus
**Art:** Ergänzung

**Wortlaut:** § 346 Abs 1 Satz 1 EO (`NOR40237131`): „Hat der Verpflichtete bestimmte bewegliche Sachen oder bewegliche Sachen bestimmter Gattung zu übergeben und befinden sich diese in seiner Gewahrsame, so sind sie infolge Auftrages des Exekutionsgerichts vom Vollstreckungsorgan dem Verpflichteten wegzunehmen und dem betreibenden Gläubiger gegen Empfangsbestätigung einzuhändigen.“

**Rechtsprechung:** OGH RS0004351, 3Ob21/25x, 2025-02-26: »Die Exekution zur Erwirkung der Herausgabe oder Leistung bestimmter beweglicher Sachen oder beweglicher Sachen bestimmter Gattung ist nicht nach §§ 353 und 354 EO, sondern nur nach §§ 346 bis 348 EO zu bewilligen und zu vollziehen, und zwar nach § 346 EO auch dann, wenn im Exekutionsantrage nicht angegeben ist, in wessen Gewahrsame sich diese Sachen befinden. Lautet der Exekutionstitel zugleich auf weitere Erfüllungshandlungen, zB Verpackung, Versendung, Versicherung dieser Sachen usw, so kann mit der Exekution nach §§ 346 bis 348 EO betreffs der Hauptsache auch die Exekution nach §§ 353 oder 354 EO hinsichtlich dieser weiteren Verbindlichkeiten erwirkt, jedoch erst vollzogen werden, wenn die Exekution nach §§ 346 bis 348 EO zum Ziele geführt hat. Die Exekution zur Erwirkung der Herausgabe oder Leistung von beweglichen Sachen, die nach der Natur des Anspruches vorerst vom Verpflichteten oder auf seine Veranlassung hergestellt werden müssen, ist nicht nach § 346 EO, sondern nach §§ 353 oder 354 EO zu erwirken.« Ebenso OGH RS0004357, 3Ob215/16p, 2017-02-22: »Die im § 354 EO angeführten Exekutionsmittel sind weder primär noch subsidiär zur Erwirkung der in den §§ 346 ff EO angeführten Exekution anwendbar (siehe hiezu JBl 1954,620).«

**Modell:** `wegNach346` gibt nach dem Wortlaut nur für die in § 346 genannten Leistungen ‚besteht‘ und sagt sonst nichts; nach der Rechtsprechung ist für jede Leistung genau ein Weg der richtige (`weg346_genau_einer`). `weg346` gibt offen, wo die Sichten abweichen (`weg346_nach346`).

### Abholung statt Lieferung
**Art:** Ergänzung

**Wortlaut:** § 346 Abs 1 Satz 1 EO (`NOR40237131`): „Hat der Verpflichtete bestimmte bewegliche Sachen oder bewegliche Sachen bestimmter Gattung zu übergeben und befinden sich diese in seiner Gewahrsame, so sind sie infolge Auftrages des Exekutionsgerichts vom Vollstreckungsorgan dem Verpflichteten wegzunehmen und dem betreibenden Gläubiger gegen Empfangsbestätigung einzuhändigen.“

**Rechtsprechung:** OGH RS0004328, 2Ob179/12f, 2013-10-23: »Bei der Exekution auf Herausgabe von Fahrnissen trifft den Verpflichteten keine Lieferverpflichtung, vielmehr wird ein aktives Tun des betreibenden Gläubigers (Abholung der Gegenstände) vorausgesetzt.« OGH RS0112774, 3Ob322/98v, 1999-11-24: »Im Exekutionsantrag ist anzugeben, wo die Exekution zu vollziehen ist; die Exekution wird dann in der Weise vollzogen, dass die bewegliche Sache dem Verpflichteten abgenommen und dort der betreibenden Partei übergeben wird.«

**Modell:** `beitragNach346` sagt nach dem Wortlaut nichts über Lieferung, Abholung und Ortsangabe; nach der Rechtsprechung ist die Lieferung nicht geschuldet, Abholung und Ortsangabe sind Sache des Gläubigers (`weg346_beispiele`).

### Eventualantrag auf Überweisung
**Art:** Ergänzung

**Wortlaut:** § 347 Abs 2 Satz 1 EO (`NOR40233867`): „Wird von dem Dritten die Herausgabe der Sachen verweigert, so kann der betreibende Gläubiger beim Exekutionsgericht beantragen, dass ihm der wider den Inhaber der Sachen bestehende Anspruch des Verpflichteten auf Herausgabe der Sachen überwiesen werde.“

**Rechtsprechung:** OGH RS0001984, 3Ob149/58, 1958-03-27: »Die Zulässigkeit von Eventualexekutionsanträgen ist im allgemeinen zu verneinen. Wohl aber kann mit dem Exekutionsantrag nach § 347 Abs 1 EO ein Eventualantrag nach § 347 Abs 2 EO verbunden werden.«

**Modell:** `eventualantragNach347` sagt nach dem Wortlaut nichts, nach der Rechtsprechung ist die Verbindung der Anträge nach Abs 1 und 2 zulässig; für andere Eventualanträge bleibt es wegen ‚im allgemeinen‘ offen (`befugnis347_beispiele`).

## Befunde

* **§§ 346, 353, 354 (`weg346_genau_einer`, `weg346_nach346`):** Nach der Rechtsprechung ist für jede Leistung genau einer der beiden Wege richtig; der Wortlaut allein trägt nur den Weg des § 346 für die dort genannten Leistungen.
* **§ 347 Abs 1 und 2 (`wegnahme347_wie_verpflichteter`, `wege347_nie_beide`):** Beim bereiten Dritten wird für alle Eingaben wie beim Verpflichteten weggenommen; wo der Überweisungsantrag offensteht, gibt es nichts wegzunehmen.
* **§ 346a und § 279a (`angabe346a_wie279a`):** Angabepflicht, Belehrung und Einsicht, Vorführung und Haft rechnen für alle Eingaben wie bei nicht vorgefundenen Pfandsachen; die nochmalige Angabe ruft dieselbe Funktion auf (`nochmals346a`).
* **§ 309 Abs 2 und § 27a Abs 2 (`verweis346_309`, `verweis346_27a`):** Die Verweise auf §§ 346 ff führen zur Wegnahme wie nach § 346, soweit die verweisende Bestimmung greift.
* **§ 348 (`vermerk348_nur_bei_wegnahme`):** Der Vermerk nach Abs 2 Satz 1 setzt für alle Eingaben eine wegzunehmende Urkunde voraus; Werkzeuge werden weggenommen, tragen aber keinen Vermerk (`zeichen348_beispiele`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Zuständigkeit = ‚besteht‘; ‚nur dann …, wenn‘ und ‚auf Grund der Ermächtigung‘ als notwendige Bedingung (fehlt sie, ‚ausgeschlossen‘); ‚wenn‘ ohne ‚nur‘ und Schweigen = ‚nicht geregelt‘. In `beitragNach346` heißt ‚ausgeschlossen‘ bei der Lieferung: keine Pflicht, nicht: verboten.
* Leistung, Auftrag, Gewahrsame, Auffinden, Angaben, Unterschrift, Überweisung und Ermächtigung sind Tatsachen; besonderer Fall und Eignung (§ 24), Glaubhaftmachung, Möglichkeit körperlicher Übergabe, Erkennbarkeit des Merkmals und Erforderlichkeit der Erklärung sind Wertungen ohne Voreinstellung.
* Haft (§ 346a Abs 3 mit § 48): Grenzen und Zählweise am Ende der sechs Monate wie `Vermoegensverzeichnis47.haftAm48`; dort steht auch die Lesart zu § 361. An die Stelle des Vermögensverzeichnisses tritt die Vermögensangabe nach Abs 1.
* § 308 Abs 1 entsprechend (§ 347 Abs 2 Satz 2): Statt der Zahlung geht es um die Herausgabe der Sachen; Regeln über Beträge, Fälligkeit und Pfandrecht sind nicht übertragen (`Einziehung347`).

## Mutationstest

`tools/mutiere.py` mit `-j 1`, voller Lauf: 81 Mutanten, 67 gültig, 56 getötet, 11 überlebt, 14 ungültig. Gleichwertige Überlebende:
* Tausch der Argumente: `weg346`, `haftAm346a` (`Zustaendigkeit5b.beide5b` ist symmetrisch), `aufnahme346` (die beiden Tatsachen des § 24 sind gleichrangig).
* `schritt346a`: ‚offen‘ statt ‚nein‘ in einer Wertung, die nur für Protokoll und Formular gelesen wird.
* `alsEinziehung308`: ein anderer Erlass; beide sind ausgeschlossen.
* `befugnis347` (dreimal): Zahl und Verwalterbestellung im Aufruf der Regel; für den Gläubiger und diese Handlungen ohne Einfluss.
* `uebergeben348` (zweimal): Wertung des Merkmals; ohne Merkmal nicht gelesen. `vermerk348`: Urkunde statt Werkzeug; beide führen zum selben Ergebnis.

Ohne gültigen Mutanten des Werkzeugs: `beitragNach346`, `verweis347`, `eventualantragNach347`, `durchZeichen348`, `wegnahme348`, `erklaerung348`; zehn Handmutanten, alle getötet.

Nachlauf ohne den Kalender (`-j 2 --def haftAm346a`): 9 Mutanten, 3 gültig, 2 getötet, 1 überlebt (symmetrisch, wie oben), 6 ungültig.

Sätze, die kein Werkzeug-Mutant bricht, brechen Handmutanten (Kopien unter `~/scratch/eo/tmp-fix19/`): `weg346_genau_einer` (`wegNach346` mit ‚nicht geregelt‘ statt ‚ausgeschlossen‘), `wegnahme347_wie_verpflichteter` (`wegnahme346` ohne den herausgabebereiten Dritten), `vermerk348_nur_bei_wegnahme` (`vermerk348` mit ‚besteht‘ beim Werkzeug).

## Nicht modelliert

* Alle Stellen der §§ 346 bis 348 sind zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.
* Die Bewilligung der Exekution und ihr Inhalt (§ 7), die Zuständigkeit (`Zustaendigkeit5b.gerichte5`), der Zug-um-Zug-Titel (§ 8) und die Reihenfolge mehrerer Exekutionen.
* Von den Vorschriften über die Überweisung (§ 347 Abs 2 Satz 2) nur § 308 Abs 1; § 304 (Sperre der Leistung), § 307 (gerichtlicher Erlag) und § 310 (Verzögerung der Eintreibung) sind auf Herausgabeansprüche nicht übertragen.
* Von § 48 die weiteren Versuche der Vorführung, die Haft zur Vorführung und Abs 3 und 4 (sie gelten über § 346a Abs 3 ebenso; die Funktionen stehen in `Vermoegensverzeichnis47`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 346, 346a, 347, 348 EO, OGH RS0004351, RS0004357, RS0004328, RS0112774, RS0001984 | `weg346_genau_einer`, `angabe346a_wie279a`, `wegnahme347_wie_verpflichteter`, `wege347_nie_beide`, `verweis346_309`, `haftAm346a_beispiele`

namespace AustrianLawLean.EO.Herausgabe346

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)
open AustrianLawLean.EO.Mitwirkung27a (alsOrgan27a)
open AustrianLawLean.EO.Vermoegensverzeichnis47 (Aufnehmender47 Aufnahmeschritt47)
open AustrianLawLean.EO.Verwahrung258 (Gewahrsame262)
open AustrianLawLean.EO.Ueberweisung303 (Art303)

/-! ## Welche Leistung und welche Exekutionsart (§ 346) -/

/-- Was der Verpflichtete nach dem Titel zu leisten hat (§ 346 Abs 1 und 2; OGH RS0004351, RS0004333, RS0074250). -/
inductive Leistung346 where
  /-- Bestimmte bewegliche Sachen (Abs 1). -/
  | bestimmteSachen
  /-- Bewegliche Sachen bestimmter Gattung (Abs 1). -/
  | gattung
  /-- Wertpapiere (Abs 2). -/
  | wertpapiere
  /-- Eine bestimmte Quantität von vertretbaren Sachen (Abs 2). -/
  | vertretbareQuantitaet
  /-- Bewegliche Sachen, die vom Verpflichteten oder auf seine Veranlassung erst hergestellt werden müssen (OGH RS0004351). -/
  | herzustellende
  /-- Eine über die Übergabe hinausgehende Handlung (etwa Verpackung, Versendung, Versicherung; Einsicht in Urkunden). -/
  | weitereHandlung
  deriving DecidableEq, Repr

/-- **§ 346 Abs 1 Satz 1 und Abs 2:** Nennt § 346 die Leistung? Abs 1: bestimmte bewegliche Sachen und solche bestimmter Gattung; Abs 2: Wertpapiere und eine bestimmte Quantität von vertretbaren Sachen. Herzustellende Sachen und weitere Handlungen nennt er nicht.
    * @key p346/abs1/satz1
    * @key p346/abs2 -/
def genannt346 : Leistung346 → Bool
  | .herzustellende => false
  | .weitereHandlung => false
  | _ => true

/-- Der Weg der Exekution, den der Gläubiger beantragt. -/
inductive Weg346 where
  /-- Nach §§ 346 bis 348 (Wegnahme und Einhändigung). -/
  | nach346
  /-- Nach § 353 oder § 354 (Handlungen). -/
  | nach353oder354
  deriving DecidableEq, Repr

/-- **§ 346 Abs 1 und 2 (je Sicht):** Ist die Exekution auf diesem Weg zu führen? Nach dem **Wortlaut** bei den in § 346 genannten Leistungen (`genannt346`) auf dem Weg des § 346: besteht; zu allem anderen sagt § 346 nichts. Nach der **Rechtsprechung** schließen die Wege einander aus: genannte Leistungen ‚nur‘ nach §§ 346 bis 348, nicht nach §§ 353 oder 354 (OGH RS0004351, RS0004381, RS0004357); herzustellende Sachen und Handlungen über die Übergabe hinaus nicht nach § 346, sondern nach §§ 353 oder 354 (OGH RS0004351, RS0004333, RS0074250). Ob § 353 oder § 354, entscheidet die Vertretbarkeit (nicht hier).
    * @key p346/abs1/satz1
    * @key p346/abs2 -/
def wegNach346 (s : Sicht5b) (l : Leistung346) (w : Weg346) : Ausgang :=
  match s with
  | .wortlaut => if genannt346 l && w = .nach346 then .besteht else .nichtGeregelt
  | .rechtsprechung => if genannt346 l = decide (w = .nach346) then .besteht else .ausgeschlossen

/-- **§ 346 (beide Sichten):** gleich, dann dieser Ausgang; sonst offen.
    * @key p346/abs1/satz1 -/
def weg346 (l : Leistung346) (w : Weg346) : Ausgang :=
  beide5b (wegNach346 .wortlaut l w) (wegNach346 .rechtsprechung l w)

/-! ## Wegnahme und Einhändigung (§§ 346, 347 Abs 1) -/

/-- **§ 346 Abs 1 Satz 1 und Abs 2, § 347 Abs 1:** Sind die Sachen vom Vollstreckungsorgan wegzunehmen? Die Leistung ist in § 346 genannt (`genannt346`), das Exekutionsgericht hat den Auftrag erteilt (Tatsache) und die Sachen sind in der Gewahrsame des Verpflichteten (§ 346 Abs 1) oder eines zur Ausfolgung bereiten Dritten (‚In derselben Weise‘, § 347 Abs 1): besteht, für eine Person, die als Vollstreckungsorgan einschreitet (`Mitwirkung27a.alsOrgan27a`). Hat der betreibende Gläubiger die Sachen schon selbst oder ist der Dritte nicht bereit, sagen § 346 und § 347 Abs 1 nichts (kein ‚nur‘; beim nicht bereiten Dritten hilft § 347 Abs 2, `ueberweisungsantrag347`). Einteilung der Gewahrsame wie § 262 (`Verwahrung258.Gewahrsame262`).
    * @key p346/abs1/satz1
    * @key p346/abs2
    * @key p347/abs1 -/
def wegnahme346 (l : Leistung346) (auftrag : Bool) (g : Gewahrsame262) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  if genannt346 l && auftrag && (g = .verpflichteter || g = .dritterBereit) then alsOrgan27a b besondererFall geeignet .besteht
  else .nichtGeregelt

/-- **§ 346 Abs 1 Satz 1:** Sind die weggenommenen Sachen dem betreibenden Gläubiger einzuhändigen? ‚gegen Empfangsbestätigung‘: weggenommen und Empfang bestätigt (Tatsachen): besteht. Wird die Bestätigung verweigert, sagt der Satz nicht, was zu geschehen hat.
    * @key p346/abs1/satz1 -/
def einhaendigung346 (weggenommen empfangBestaetigt : Bool) : Ausgang :=
  if weggenommen && empfangBestaetigt then .besteht else .nichtGeregelt

/-- Wer für den Übergang der Sachen etwas beizutragen hat (OGH RS0004328, RS0112774). -/
inductive Beitrag346 where
  /-- Der Verpflichtete liefert die Sachen dem Gläubiger. -/
  | lieferung
  /-- Der betreibende Gläubiger holt die Sachen ab. -/
  | abholung
  /-- Der betreibende Gläubiger gibt im Exekutionsantrag an, wo die Exekution zu vollziehen ist. -/
  | ortImAntrag
  deriving DecidableEq, Repr

/-- **§ 346 Abs 1 Satz 1 (je Sicht):** Ist der Beitrag geschuldet? Der **Wortlaut** nennt keinen. Nach der **Rechtsprechung** trifft den Verpflichteten keine Lieferverpflichtung (ausgeschlossen), vorausgesetzt wird die Abholung durch den Gläubiger (OGH RS0004328), und dieser hat im Antrag den Ort des Vollzugs anzugeben (OGH RS0112774): besteht.
    * @key p346/abs1/satz1 -/
def beitragNach346 (s : Sicht5b) (b : Beitrag346) : Ausgang :=
  match s, b with
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .lieferung => .ausgeschlossen
  | .rechtsprechung, _ => .besteht

/-- **§ 346 Abs 1 Satz 2:** Erfasst der Vollzugsauftrag für diese Person die Aufnahme eines Vermögensverzeichnisses nach § 346a? Dieselben Worte wie beim Auftrag zur Vorführung nach § 48 Abs 1 Satz 2 (‚erfasst auch die Aufnahme‘): über `Vermoegensverzeichnis47.aufnahmeDurchOrgan48`, sobald der Vollzugsauftrag erteilt ist (Tatsache).
    * @key p346/abs1/satz2 -/
def aufnahme346 (auftrag : Bool) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  Vermoegensverzeichnis47.aufnahmeDurchOrgan48 (if auftrag then .besteht else .nichtGeregelt) b besondererFall geeignet

/-- **Verweise auf §§ 346 bis 348** (§ 309 Abs 2, § 27a Abs 2 Satz 1, § 349 Abs 1 Satz 2): Was die §§ 346 bis 348 sagen, gilt, soweit der Verweis greift (Ausgang der verweisenden Bestimmung): besteht er, dieser Ausgang; ist er offen, offen, außer die §§ 346 bis 348 sagen nichts; sonst nicht geregelt.
    * Keine Stelle des Gesetzes; Baustein für Verweise. -/
def ueberVerweis346 (verweis x : Ausgang) : Ausgang :=
  match verweis with
  | .besteht => x
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-! ## Angaben über die herauszugebenden Sachen (§ 346a) -/

/-- **§ 346a Abs 1 (Voraussetzung) und Abs 3:** Eine Regel über die Angabe gilt nur, wenn wegen der Herausgabe oder Leistung der Sachen Exekution geführt wird und sie beim Verpflichteten nicht vorgefunden werden (Tatsachen); sonst sagt § 346a nichts.
    * @key p346a/abs1 -/
def wennNichtVorgefunden346a (exekutionGefuehrt vorgefunden : Bool) (x : Ausgang) : Ausgang :=
  if exekutionGefuehrt && !vorgefunden then x else .nichtGeregelt

/-- **§ 346a Abs 1:** Hat der Verpflichtete vor dem Aufnehmenden Angaben zu machen? Unter der Voraussetzung (`wennNichtVorgefunden346a`) vor Gericht: besteht; vor einer Person, soweit sie als Vollstreckungsorgan einschreitet.
    * @key p346a/abs1 -/
def angabe346a (exekutionGefuehrt vorgefunden : Bool) (a : Aufnehmender47) : Ausgang :=
  wennNichtVorgefunden346a exekutionGefuehrt vorgefunden (match a with
    | .gericht => .besteht
    | .organ b f g => alsOrgan27a b f g .besteht)

/-- Was der Verpflichtete erklärt (§ 346a Abs 1). -/
inductive Erklaerung346a where
  /-- Wo sich die Sachen befinden. -/
  | ort
  /-- Dass er sie nicht besitze und auch nicht wisse, wo sie sich befinden. -/
  | wederBesitzNochWissen
  /-- Nur, dass er sie nicht besitze. -/
  | nurNichtBesitz
  /-- Nichts davon. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 346a Abs 1:** Ist eine der beiden verlangten Angaben gemacht? Entweder der Ort oder die Erklärung, er besitze die Sachen nicht ‚und auch nicht‘ wisse, wo sie sich befinden (beides); wer nur den Besitz verneint, hat noch keine der beiden Angaben gemacht. Ob die Angabe wahr ist, ist hier nicht die Frage.
    * @key p346a/abs1 -/
def gemacht346a (e : Erklaerung346a) : Wertung :=
  Wertung.ofBool (e = .ort || e = .wederBesitzNochWissen)

/-- **§ 346a Abs 2:** Kann der Verpflichtete zur nochmaligen Vermögensangabe vor Gericht verhalten werden? Hat er schon eine Angabe gemacht (Tatsache) und verlangen es derselbe betreibende Gläubiger und derselbe Anspruch (Tatsachen), ‚nur dann …, wenn‘ eine Änderung der Sachlage glaubhaft gemacht ist (Wertung), wie `Abbruch277b.nochmals279a`: ohne sie ausgeschlossen, mit ihr nicht geregelt. Ohne frühere Angabe, bei einem anderen Gläubiger oder Anspruch sagt Abs 2 nichts.
    * @key p346a/abs2 -/
def nochmals346a (schonAngegeben derselbeGlaeubiger derselbeAnspruch : Bool) (geaendertGlaubhaft : Wertung) : Ausgang :=
  if schonAngegeben then Abbruch277b.nochmals279a (derselbeGlaeubiger && derselbeAnspruch) geaendertGlaubhaft else .nichtGeregelt

/-- **§ 346a Abs 3 mit § 47 Abs 2:** Trifft den Aufnehmenden der Schritt? Verwiesen ist auf § 47 Abs 2 ‚über die Belehrung, die Protokolleinsicht und die Bestätigung durch den Verpflichteten‘: Belehrung und Einsicht über `Vermoegensverzeichnis47.aufnahmePflicht47` (deren Wertung zu unpfändbaren oder wertlosen Sachen wirkt dort nur bei Protokoll und Formular); Protokoll und Formular nennt der Verweis nicht.
    * @key p346a/abs3 -/
def schritt346a (exekutionGefuehrt vorgefunden : Bool) (a : Aufnehmender47) (s : Aufnahmeschritt47) : Ausgang :=
  wennNichtVorgefunden346a exekutionGefuehrt vorgefunden (match s with
    | .belehrung | .einsicht => Vermoegensverzeichnis47.aufnahmePflicht47 a .nein s
    | .protokoll | .formular => .nichtGeregelt)

/-- **§ 346a Abs 3 mit § 47 Abs 2 (Bestätigung):** Ist die Vermögensangabe abgegeben? Eine der Angaben des Abs 1 ist gemacht (`gemacht346a`) und mit Unterschrift bestätigt (Tatsache): ja; gemacht, aber nicht unterschrieben: offen, wie `Vermoegensverzeichnis47.abgegeben47`.
    * @key p346a/abs1
    * @key p346a/abs3 -/
def abgegeben346a (e : Erklaerung346a) (unterschrieben : Bool) : Wertung :=
  Vermoegensverzeichnis47.abgegeben47 (gemacht346a e = .ja) unterschrieben

/-- **§ 346a Abs 3 mit § 48 Abs 1 Satz 1:** Hat das Gericht die zwangsweise Vorführung anzuordnen, damit der Verpflichtete die Angabe macht? Wie `Vermoegensverzeichnis47.vorfuehrung48`, unter der Voraussetzung des Abs 1.
    * @key p346a/abs3 -/
def vorfuehrung346a (exekutionGefuehrt vorgefunden ordnungsgemaessGeladen erschienen : Bool) (genuegendEntschuldigt : Wertung) : Ausgang :=
  wennNichtVorgefunden346a exekutionGefuehrt vorgefunden
    (Vermoegensverzeichnis47.vorfuehrung48 ordnungsgemaessGeladen erschienen genuegendEntschuldigt)

/-- **§ 346a Abs 3 mit § 48 Abs 2 Satz 1:** Hat das Exekutionsgericht die Haft zu verhängen? Wie `Vermoegensverzeichnis47.haftWegenVerweigerung48`, unter der Voraussetzung des Abs 1.
    * @key p346a/abs3 -/
def haft346a (exekutionGefuehrt vorgefunden vorGericht verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  wennNichtVorgefunden346a exekutionGefuehrt vorgefunden
    (Vermoegensverzeichnis47.haftWegenVerweigerung48 vorGericht verweigert ungerechtfertigt)

/-- **§ 346a Abs 3 mit § 48 Abs 2 Satz 3:** Darf die Haft am Tag andauern? Sie endet mit der Abgabe der Angabe und dauert insgesamt höchstens sechs Monate: `Vermoegensverzeichnis47.haftAm48` mit dem Tag der Abgabe (none: noch keine). Die Abgabe ist eine unterschriebene Angabe nach Abs 1 (`abgegeben346a`); ist sie nicht unterschrieben, ist offen, ob die Haft endet. Unmögliche Eingaben wie dort none.
    * @key p346a/abs3 -/
def haftAm346a (beginn tag : KalenderTag) (fruehereTage : Nat) (angabe : Option (KalenderTag × Erklaerung346a × Bool)) : Option Ausgang :=
  let ohne := Vermoegensverzeichnis47.haftAm48 beginn tag fruehereTage none
  match angabe with
  | none => ohne
  | some (t, e, u) =>
    let mit := Vermoegensverzeichnis47.haftAm48 beginn tag fruehereTage (some t)
    match abgegeben346a e u, ohne, mit with
    | .ja, _, m => m
    | .nein, o, _ => o
    | .offen, some o, some m => some (beide5b o m)
    | .offen, _, _ => none

/-! ## Herausgabe durch Dritte (§ 347) -/

/-- **§ 347 Abs 2 Satz 1:** Kann der betreibende Gläubiger beantragen, dass ihm der Anspruch des Verpflichteten auf Herausgabe überwiesen wird (Antragsbefugnis)? Verweigert ein Dritter die Herausgabe (Gewahrsame eines nicht bereiten Dritten, Tatsache): besteht. Ob der Anspruch des Verpflichteten gegen den Dritten wirklich besteht, ist keine Voraussetzung des Antrags in diesem Modell; darüber entscheidet die Klage gegen den Dritten. Sonst sagt Satz 1 nichts.
    * @key p347/abs2/satz1 -/
def ueberweisungsantrag347 (g : Gewahrsame262) : Ausgang :=
  if g = .dritterNichtBereit then .besteht else .nichtGeregelt

/-- **§ 347 Abs 2 Satz 2:** Welche Vorschriften gelten für die Überweisung entsprechend? Die ‚für die Überweisung von Geldforderungen zur Einziehung erlassenen‘: was sie sagen (Ausgang), gilt für eine Überweisung zur Einziehung; eine Überweisung an Zahlungs statt nennt Satz 2 nicht.
    * @key p347/abs2/satz2 -/
def verweis347 (a : Art303) (x : Ausgang) : Ausgang :=
  match a with
  | .zurEinziehung => x
  | .anZahlungsStatt => .nichtGeregelt

/-- Was der betreibende Gläubiger mit dem überwiesenen Herausgabeanspruch tun will (§ 308 Abs 1, entsprechend auf die Herausgabe von Sachen übertragen; was nur Geldbeträge betrifft, fehlt). -/
inductive Einziehung347 where
  /-- Die Sachen in Empfang nehmen (‚Zahlung in Empfang nehmen‘). -/
  | empfang
  /-- Den Anspruch gegen den Dritten einklagen; ob der Dritte schon herausgegeben hat (Wertung). -/
  | klage (herausgegeben : Wertung)
  /-- Dem Dritten die Herausgabe erlassen. -/
  | erlass
  /-- Die Entscheidung Schiedsrichtern übertragen. -/
  | schiedsrichter
  /-- Einen Vergleich schließen; ob das Exekutionsgericht zugestimmt hat (Tatsache). -/
  | vergleich (zustimmung : Bool)
  deriving DecidableEq, Repr

/-- Die Handlung als Handlung des § 308 Abs 1 (entsprechende Anwendung, § 347 Abs 2 Satz 2). -/
def Einziehung347.alsEinziehung308 : Einziehung347 → Verwalter308.Einziehung308
  | .empfang => .empfang
  | .klage h => .klage h
  | .erlass => .erlass
  | .schiedsrichter => .schiedsrichter
  | .vergleich z => .vergleich z

/-- **§ 347 Abs 2 Satz 1 und 2 mit § 308 Abs 1:** Ist der betreibende Gläubiger, dem der Herausgabeanspruch überwiesen wurde (Tatsache), zur Handlung befugt? Über `Verwalter308.befugnis308` für den Überweisungsgläubiger: Empfang und Klage bestehen, Erlass und Schiedsrichter sind ausgeschlossen, ein Vergleich bedarf der Zustimmung. Ohne Überweisung sagt § 347 Abs 2 nichts. Einen Verwalter nennt § 347 nicht; die Eingaben des § 308 über Beträge betreffen diese Handlungen nicht.
    * @key p347/abs2/satz2 -/
def befugnis347 (ueberwiesen : Bool) (a : Art303) (h : Einziehung347) : Ausgang :=
  verweis347 a (Verwalter308.befugnis308 false ueberwiesen .glaeubiger 0 0 h.alsEinziehung308)

/-- Ein Eventualantrag im Exekutionsantrag (OGH RS0001984). -/
inductive Eventualantrag347 where
  /-- Zum Antrag nach § 347 Abs 1 für den Fall der Weigerung der Antrag nach § 347 Abs 2. -/
  | abs2NebenAbs1
  /-- Ein anderer Eventualantrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 347 Abs 1 und 2 (je Sicht):** Ist der Eventualantrag zulässig? Der **Wortlaut** sagt dazu nichts. Nach der **Rechtsprechung** (OGH RS0001984) kann der Antrag nach Abs 1 mit einem Eventualantrag nach Abs 2 verbunden werden (besteht); sonst sind Eventualexekutionsanträge ‚im allgemeinen‘ unzulässig: das lässt Ausnahmen zu, daher offen.
    * @key p347/abs2/satz1 -/
def eventualantragNach347 (s : Sicht5b) (a : Eventualantrag347) : Ausgang :=
  match s, a with
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .abs2NebenAbs1 => .besteht
  | .rechtsprechung, .anderer => .offen

/-! ## Herausgabe durch Zeichen (§ 348) -/

/-- **§ 348 Abs 1 Satz 1:** Hat das Vollstreckungsorgan nach § 427 ABGB vorzugehen (Pflicht)? Bei Sachen, die ihrer Beschaffenheit nach eine körperliche Übergabe nicht zulassen (Wertung, ob sie möglich ist): besteht; sonst bleibt es bei § 346.
    * @key p348/abs1/satz1 -/
def durchZeichen348 (koerperlichMoeglich : Wertung) (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  alsOrgan27a b besondererFall geeignet (folgeWenn (Wertung.nicht koerperlichMoeglich))

/-- Was bei der Übergabe durch Zeichen verwendet wird (§ 427 ABGB). -/
inductive Zeichen348 where
  /-- Urkunden, durch die das Eigentum dargetan wird. -/
  | urkunde
  /-- Werkzeuge, durch die der Übernehmer in den Stand gesetzt wird, ausschließend den Besitz zu ergreifen. -/
  | werkzeug
  /-- Ein mit der Sache verbundenes Merkmal; ob jedermann daraus deutlich erkennen kann, dass sie einem Anderen überlassen ist (Wertung). -/
  | merkmal (erkennbar : Wertung)
  deriving DecidableEq, Repr

/-- **§ 348 Abs 1 Satz 1 mit § 427 ABGB:** Ist die Sache durch das Zeichen übergeben? Über `ABGB.UebergabeArten.uebergabeDurchZeichen`: nur bei Sachen, die keine körperliche Übergabe zulassen, durch Urkunden, Werkzeuge oder ein für jedermann erkennbares Merkmal.
    * @key p348/abs1/satz1 -/
def uebergeben348 (koerperlichMoeglich : Wertung) (z : Zeichen348) : Wertung :=
  match z with
  | .merkmal e => ABGB.UebergabeArten.uebergabeDurchZeichen koerperlichMoeglich false true e
  | _ => ABGB.UebergabeArten.uebergabeDurchZeichen koerperlichMoeglich true false .nein

/-- **§ 348 Abs 1 Satz 2:** Hat das Vollstreckungsorgan das Zeichen dem Verpflichteten wegzunehmen? Urkunden und Werkzeuge, die ‚hiernach‘ dem Gläubiger einzuhändigen sind (`uebergeben348`): besteht. Ein Merkmal wird mit der Sache verbunden; dazu sagt Satz 2 nichts.
    * @key p348/abs1/satz2 -/
def wegnahme348 (koerperlichMoeglich : Wertung) : Zeichen348 → Ausgang
  | .merkmal _ => .nichtGeregelt
  | z => folgeWenn (uebergeben348 koerperlichMoeglich z)

/-- **§ 348 Abs 2 Satz 1:** Hat das Vollstreckungsorgan auf dem Zeichen anzumerken, dass die Übergabe zur Vollstreckung des bestimmt bezeichneten Anspruchs erfolgt ist? Nur Urkunden nennt Satz 1; bei ihnen, soweit sie nach § 427 ABGB zu übergeben sind: besteht.
    * @key p348/abs2/satz1 -/
def vermerk348 (koerperlichMoeglich : Wertung) : Zeichen348 → Ausgang
  | .urkunde => folgeWenn (uebergeben348 koerperlichMoeglich .urkunde)
  | _ => .nichtGeregelt

/-- Wer die urkundliche Erklärung abgibt (§ 348 Abs 2 Satz 2). -/
inductive Erklaerender348 where
  /-- Das Exekutionsgericht. -/
  | gericht
  /-- Das Vollstreckungsorgan; ob das Exekutionsgericht es ermächtigt hat (Tatsache). -/
  | organ (ermaechtigt : Bool)
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 348 Abs 2 Satz 2:** Darf diese Stelle die urkundliche Erklärung abgeben (Zuständigkeit)? Ist die Erklärung nach bürgerlichem Recht zur Übertragung ‚sonst noch erforderlich‘ (Wertung): das Exekutionsgericht besteht; das Vollstreckungsorgan ‚auf Grund der Ermächtigung‘ besteht, ohne Ermächtigung ausgeschlossen (die Ermächtigung ist Grundlage seiner Zuständigkeit); andere nennt Satz 2 nicht. Ist sie nicht erforderlich, sagt Satz 2 nichts.
    * @key p348/abs2/satz2 -/
def erklaerung348 (erforderlich : Wertung) : Erklaerender348 → Ausgang
  | .gericht => folgeWenn erforderlich
  | .organ true => folgeWenn erforderlich
  | .organ false => match erforderlich with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen
  | .anderer => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 346 (für alle Leistungen), Spannung (OGH RS0004351, RS0004357):** Nach der Rechtsprechung ist für jede Leistung genau einer der beiden Wege der richtige. -/
theorem weg346_genau_einer (l : Leistung346) :
    (wegNach346 .rechtsprechung l .nach346 = .besteht ∧ wegNach346 .rechtsprechung l .nach353oder354 = .ausgeschlossen) ∨
    (wegNach346 .rechtsprechung l .nach346 = .ausgeschlossen ∧ wegNach346 .rechtsprechung l .nach353oder354 = .besteht) := by
  cases l <;> decide

/-- **§ 346 (für alle Leistungen):** Für die in § 346 genannten Leistungen steht der Weg nach §§ 346 bis 348 in beiden Sichten fest, für andere in keiner. -/
theorem weg346_nach346 (l : Leistung346) :
    (weg346 l .nach346 = .besteht ↔ genannt346 l = true) ∧ weg346 l .nach353oder354 = .offen := by
  cases l <;> decide

/-- **§ 346 (Beispiele):** Wertpapiere, Gattungssachen und vertretbare Sachen auf dem Weg des § 346; herzustellende Sachen und weitere Handlungen: nach dem Wortlaut nichts, nach der Rechtsprechung nicht nach § 346. -/
theorem weg346_beispiele :
    weg346 .bestimmteSachen .nach346 = .besteht ∧ weg346 .gattung .nach346 = .besteht ∧
    weg346 .wertpapiere .nach346 = .besteht ∧ weg346 .vertretbareQuantitaet .nach346 = .besteht ∧
    wegNach346 .wortlaut .herzustellende .nach346 = .nichtGeregelt ∧
    wegNach346 .rechtsprechung .herzustellende .nach346 = .ausgeschlossen ∧
    weg346 .weitereHandlung .nach346 = .offen ∧
    wegNach346 .wortlaut .gattung .nach353oder354 = .nichtGeregelt ∧
    wegNach346 .rechtsprechung .gattung .nach353oder354 = .ausgeschlossen ∧
    beitragNach346 .wortlaut .lieferung = .nichtGeregelt ∧ beitragNach346 .rechtsprechung .lieferung = .ausgeschlossen ∧
    beitragNach346 .rechtsprechung .abholung = .besteht ∧ beitragNach346 .rechtsprechung .ortImAntrag = .besteht := by decide

/-- **§ 346 Abs 1 und § 347 Abs 1 (Beispiele):** Gerichtsvollzieher mit Auftrag: beim Verpflichteten und beim bereiten Dritten wegzunehmen, beim nicht bereiten Dritten und beim Gläubiger sagt der Text nichts; ohne Auftrag, durch eine andere Person oder bei herzustellenden Sachen ebenso. Einhändigung gegen Empfangsbestätigung. -/
theorem wegnahme346_beispiele :
    wegnahme346 .bestimmteSachen true .verpflichteter .gerichtsvollzieher .nein .nein = .besteht ∧
    wegnahme346 .wertpapiere true .dritterBereit .gerichtsvollzieher .nein .nein = .besteht ∧
    wegnahme346 .gattung true .dritterNichtBereit .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    wegnahme346 .gattung true .glaeubiger .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    wegnahme346 .gattung false .verpflichteter .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    wegnahme346 .herzustellende true .verpflichteter .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    wegnahme346 .gattung true .verpflichteter .keinGerichtsbediensteter .ja .ja = .nichtGeregelt ∧
    wegnahme346 .gattung true .verpflichteter .andererGerichtsbediensteter .ja .offen = .offen ∧
    einhaendigung346 true true = .besteht ∧ einhaendigung346 true false = .nichtGeregelt ∧
    einhaendigung346 false true = .nichtGeregelt ∧
    aufnahme346 true .gerichtsvollzieher .nein .nein = .besteht ∧ aufnahme346 false .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    aufnahme346 true .keinGerichtsbediensteter .ja .ja = .nichtGeregelt ∧
    aufnahme346 true .andererGerichtsbediensteter .ja .nein = .nichtGeregelt ∧
    aufnahme346 true .andererGerichtsbediensteter .ja .ja = .besteht := by decide

/-- **§ 347 Abs 1 mit § 262 (für alle Personen und Leistungen):** Beim bereiten Dritten ist ‚in derselben Weise‘ vorzugehen wie beim Verpflichteten. -/
theorem wegnahme347_wie_verpflichteter (l : Leistung346) (a : Bool) (b : Bediensteter24) (f g : Wertung) :
    wegnahme346 l a .dritterBereit b f g = wegnahme346 l a .verpflichteter b f g := by
  cases l <;> cases a <;> simp [wegnahme346, genannt346]

/-- **§ 347 Abs 1 und 2 (für alle Lagen der Gewahrsame):** Wegnahme und Überweisungsantrag kommen nie zugleich in Betracht: Der Antrag nach Abs 2 besteht nur beim nicht bereiten Dritten, und dort ist nichts wegzunehmen. -/
theorem wege347_nie_beide (l : Leistung346) (a : Bool) (gw : Gewahrsame262) (b : Bediensteter24) (f g : Wertung)
    (h : ueberweisungsantrag347 gw = .besteht) : wegnahme346 l a gw b f g = .nichtGeregelt := by
  cases gw <;> simp_all [ueberweisungsantrag347, wegnahme346]

/-- **§ 309 Abs 2 mit §§ 346 bis 348:** Ist der Drittschuldner auf Grund eines Urteils zur Herausgabe verhalten (`Zahlung309.vollzug309`), wird die Sache wie nach § 346 weggenommen; ohne Nachweis greift der Verweis nicht, bei offener Urkunde offen. -/
theorem verweis346_309 (b : Bediensteter24) (f g : Wertung) (l : Leistung346) :
    ueberVerweis346 (Zahlung309.vollzug309 true .urteilDrittschuldner) (wegnahme346 l true .verpflichteter b f g) =
      wegnahme346 l true .verpflichteter b f g ∧
    ueberVerweis346 (Zahlung309.vollzug309 true .keiner) (wegnahme346 l true .verpflichteter b f g) = .nichtGeregelt ∧
    ueberVerweis346 (Zahlung309.vollzug309 true (.urkunden .offen))
      (wegnahme346 .wertpapiere true .verpflichteter .gerichtsvollzieher f g) = .offen ∧
    ueberVerweis346 (Zahlung309.vollzug309 true (.urkunden .offen))
      (wegnahme346 .wertpapiere false .verpflichteter .gerichtsvollzieher f g) = .nichtGeregelt := by
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> cases f <;> cases g <;> decide

/-- **§ 27a Abs 2 Satz 1 mit § 346:** Das Exekutionsgericht kann die Ausfolgung der Unterlagen ‚auch nach §§ 346 ff erzwingen‘ (`Mitwirkung27a.erzwingung27a`): besteht die Pflicht, werden die Unterlagen nach dem Wortlaut wie nach § 346 weggenommen, nach der Rechtsprechung erst auf Antrag des Gläubigers. -/
theorem verweis346_27a :
    ueberVerweis346 (Mitwirkung27a.erzwingung27a .wortlaut .erzwingung .besteht false .nein)
      (wegnahme346 .bestimmteSachen true .verpflichteter .gerichtsvollzieher .nein .nein) = .besteht ∧
    ueberVerweis346 (Mitwirkung27a.erzwingung27a .rechtsprechung .erzwingung .besteht false .ja)
      (wegnahme346 .bestimmteSachen true .verpflichteter .gerichtsvollzieher .nein .nein) = .nichtGeregelt ∧
    ueberVerweis346 (Mitwirkung27a.erzwingung27a .rechtsprechung .erzwingung .besteht true .ja)
      (wegnahme346 .bestimmteSachen true .verpflichteter .gerichtsvollzieher .nein .nein) = .besteht := by decide

/-- **§ 346a und § 279a (für alle Eingaben):** Die Angabepflicht, der Schritt der Aufnahme, die Vorführung und die Haft rechnen bei der Herausgabeexekution genau wie bei nicht vorgefundenen Pfandsachen bei der Versteigerung (`Abbruch277b.angabe279a`, `Abbruch277b.schritt279a`, `Abbruch277b.vorfuehrung279a`, `Abbruch277b.haft279a`). -/
theorem angabe346a_wie279a (vorgefunden x y : Bool) (a : Aufnehmender47) (s : Aufnahmeschritt47) (w : Wertung) :
    angabe346a true vorgefunden a = Abbruch277b.angabe279a a .versteigerung vorgefunden ∧
    schritt346a true vorgefunden a s = Abbruch277b.schritt279a a .versteigerung vorgefunden s ∧
    vorfuehrung346a true vorgefunden x y w = Abbruch277b.vorfuehrung279a .versteigerung vorgefunden x y w ∧
    haft346a true vorgefunden x y w = Abbruch277b.haft279a .versteigerung vorgefunden x y w := by
  cases vorgefunden <;> cases a <;> cases s <;> refine ⟨rfl, rfl, rfl, rfl⟩

/-- **§ 346a Abs 1 und 2 (Beispiele):** Nicht vorgefunden: Angabe vor Gericht und vor dem Gerichtsvollzieher; vorgefunden oder ohne Herausgabeexekution nichts. Der Ort allein genügt, die Verneinung des Besitzes allein nicht. Nochmalige Angabe für denselben Gläubiger und Anspruch nur bei glaubhafter Änderung. -/
theorem angabe346a_beispiele :
    angabe346a true false .gericht = .besteht ∧ angabe346a true true .gericht = .nichtGeregelt ∧
    angabe346a false false .gericht = .nichtGeregelt ∧
    angabe346a true false (.organ .gerichtsvollzieher .nein .nein) = .besteht ∧
    angabe346a true false (.organ .keinGerichtsbediensteter .ja .ja) = .nichtGeregelt ∧
    abgegeben346a .ort true = .ja ∧ abgegeben346a .wederBesitzNochWissen true = .ja ∧
    abgegeben346a .nurNichtBesitz true = .nein ∧ abgegeben346a .keine true = .nein ∧
    abgegeben346a .ort false = .offen ∧
    nochmals346a true true true .nein = .ausgeschlossen ∧ nochmals346a true true true .ja = .nichtGeregelt ∧
    nochmals346a true true true .offen = .offen ∧ nochmals346a true false true .nein = .nichtGeregelt ∧
    nochmals346a true true false .nein = .nichtGeregelt ∧ nochmals346a false true true .nein = .nichtGeregelt := by decide

/-- **§ 346a Abs 3 mit §§ 47 und 48 (Beispiele):** Belehrung und Einsicht, kein Formular; Vorführung des nicht erschienenen Verpflichteten; Haft bei ungerechtfertigter Weigerung; jeweils nur, wenn die Sachen nicht vorgefunden wurden. -/
theorem verweis346a_beispiele :
    schritt346a true false .gericht .belehrung = .besteht ∧ schritt346a true false .gericht .einsicht = .besteht ∧
    schritt346a true false .gericht .formular = .nichtGeregelt ∧ schritt346a true false .gericht .protokoll = .nichtGeregelt ∧
    schritt346a true true .gericht .belehrung = .nichtGeregelt ∧
    vorfuehrung346a true false true false .nein = .besteht ∧ vorfuehrung346a true false true true .nein = .nichtGeregelt ∧
    vorfuehrung346a true true true false .nein = .nichtGeregelt ∧
    haft346a true false true true .ja = .besteht ∧ haft346a true false true false .ja = .nichtGeregelt ∧
    haft346a true false false true .ja = .nichtGeregelt ∧
    haft346a false false true true .ja = .nichtGeregelt := by decide

/-- **§ 346a Abs 3 mit § 48 Abs 2 Satz 3 (Haft ab 8. 6. 2026):** Am 20. 6. ohne Angabe innerhalb der Grenze (nicht geregelt); nach unterschriebener Angabe des Orts am 15. 6. ausgeschlossen, am 14. 6. noch nicht; ohne Unterschrift offen; wer nur den Besitz verneint, beendet die Haft nicht. Die sechs Monate enden am 8. 12. 2026: an diesem Tag offen (Zählweise), ab dem 9. 12. ausgeschlossen, auch wenn der 8. 12. ein Feiertag ist. Tag vor dem Beginn: none. -/
theorem haftAm346a_beispiele :
    haftAm346a (kt 2026 6 8) (kt 2026 6 20) 0 none = some .nichtGeregelt ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 20) 0 (some (kt 2026 6 15, .ort, true)) = some .ausgeschlossen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 14) 0 (some (kt 2026 6 15, .ort, true)) = some .nichtGeregelt ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 20) 0 (some (kt 2026 6 15, .ort, false)) = some .offen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 14) 0 (some (kt 2026 6 15, .ort, false)) = some .nichtGeregelt ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 20) 0 (some (kt 2026 6 15, .nurNichtBesitz, true)) = some .nichtGeregelt ∧
    haftAm346a (kt 2026 6 8) (kt 2026 12 8) 0 none = some .offen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 12 9) 0 none = some .ausgeschlossen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 20) 100 none = Vermoegensverzeichnis47.haftAm48 (kt 2026 6 8) (kt 2026 6 20) 100 none ∧
    haftAm346a (kt 2026 6 8) (kt 2026 9 20) 100 none = some .ausgeschlossen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 9 20) 100 (some (kt 2026 12 1, .ort, true)) = some .ausgeschlossen ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 7) 0 (some (kt 2026 6 15, .ort, false)) = none ∧
    haftAm346a (kt 2026 6 8) (kt 2026 6 7) 0 none = none := by decide +kernel

/-- **§ 347 Abs 2 mit § 308 Abs 1 (Beispiele):** Verweigert der Dritte, kann die Überweisung beantragt werden. Nach der Überweisung zur Einziehung darf der Gläubiger empfangen und klagen, nicht erlassen oder Schiedsrichtern übertragen; ein Vergleich ohne Zustimmung ist ausgeschlossen. Ohne Überweisung oder an Zahlungs statt sagt Abs 2 nichts. -/
theorem befugnis347_beispiele :
    ueberweisungsantrag347 .dritterNichtBereit = .besteht ∧ ueberweisungsantrag347 .dritterBereit = .nichtGeregelt ∧
    ueberweisungsantrag347 .verpflichteter = .nichtGeregelt ∧
    befugnis347 true .zurEinziehung .empfang = .besteht ∧ befugnis347 true .zurEinziehung (.klage .nein) = .besteht ∧
    befugnis347 true .zurEinziehung (.klage .ja) = .nichtGeregelt ∧
    befugnis347 true .zurEinziehung .erlass = .ausgeschlossen ∧ befugnis347 true .zurEinziehung .schiedsrichter = .ausgeschlossen ∧
    befugnis347 true .zurEinziehung (.vergleich false) = .ausgeschlossen ∧
    befugnis347 true .zurEinziehung (.vergleich true) = .nichtGeregelt ∧
    befugnis347 false .zurEinziehung .empfang = .nichtGeregelt ∧ befugnis347 true .anZahlungsStatt .empfang = .nichtGeregelt ∧
    eventualantragNach347 .rechtsprechung .abs2NebenAbs1 = .besteht ∧ eventualantragNach347 .rechtsprechung .anderer = .offen ∧
    eventualantragNach347 .wortlaut .abs2NebenAbs1 = .nichtGeregelt := by decide

/-- **§ 348 (Beispiele):** Eine Sache ohne Möglichkeit körperlicher Übergabe: Urkunden und Werkzeuge sind wegzunehmen, nur die Urkunde trägt den Vermerk; ein erkennbares Merkmal genügt zur Übergabe, wegzunehmen ist nichts. Ist körperliche Übergabe möglich, gilt § 348 nicht. Erklärungen gibt das Gericht oder das ermächtigte Vollstreckungsorgan ab. -/
theorem zeichen348_beispiele :
    durchZeichen348 .nein .gerichtsvollzieher .nein .nein = .besteht ∧ durchZeichen348 .ja .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    durchZeichen348 .nein .keinGerichtsbediensteter .ja .ja = .nichtGeregelt ∧
    durchZeichen348 .nein .andererGerichtsbediensteter .ja .nein = .nichtGeregelt ∧
    durchZeichen348 .nein .andererGerichtsbediensteter .ja .ja = .besteht ∧
    uebergeben348 .nein (.merkmal .ja) = .ja ∧ uebergeben348 .nein (.merkmal .nein) = .nein ∧
    uebergeben348 .nein .werkzeug = .ja ∧ uebergeben348 .ja .urkunde = .nein ∧
    wegnahme348 .nein .urkunde = .besteht ∧ wegnahme348 .nein .werkzeug = .besteht ∧
    wegnahme348 .nein (.merkmal .ja) = .nichtGeregelt ∧ wegnahme348 .ja .urkunde = .nichtGeregelt ∧ wegnahme348 .offen .urkunde = .offen ∧
    vermerk348 .nein .urkunde = .besteht ∧ vermerk348 .nein .werkzeug = .nichtGeregelt ∧ vermerk348 .ja .urkunde = .nichtGeregelt ∧
    vermerk348 .nein (.merkmal .ja) = .nichtGeregelt ∧
    erklaerung348 .ja .gericht = .besteht ∧ erklaerung348 .ja (.organ true) = .besteht ∧ erklaerung348 .ja (.organ false) = .ausgeschlossen ∧
    erklaerung348 .offen (.organ false) = .offen ∧ erklaerung348 .nein (.organ false) = .nichtGeregelt ∧
    erklaerung348 .ja .anderer = .nichtGeregelt ∧ erklaerung348 .nein .gericht = .nichtGeregelt := by decide

/-- **§§ 346 und 348 (für alle Wertungen):** Eine Vermerkpflicht setzt immer eine Wegnahmepflicht für dieselbe Urkunde voraus. -/
theorem vermerk348_nur_bei_wegnahme (w : Wertung) (z : Zeichen348) (h : vermerk348 w z = .besteht) : wegnahme348 w z = .besteht := by
  cases z with
  | urkunde => exact h
  | werkzeug => simp [vermerk348] at h
  | merkmal e => simp [vermerk348] at h

end AustrianLawLean.EO.Herausgabe346
