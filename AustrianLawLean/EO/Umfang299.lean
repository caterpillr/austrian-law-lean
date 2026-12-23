import AustrianLawLean.EO.Pfaendung294
import AustrianLawLean.EO.Verteilung122

/-!
# Umfang des Pfandrechts an Forderungen, Entgeltteil gegen einen Dritten, Rang mehrerer Pfändungen (§§ 299, 299a, 300 EO)

Worauf sich das Pfandrecht an einer Gehaltsforderung oder anderen fortlaufenden Bezügen erstreckt: auf später fällig werdende Bezüge und Zinsen, nach einer Unterbrechung von höchstens einem Jahr, bei Erhöhung, neuem Amt oder Ruhestand und wenn der Bezug später den unpfändbaren Betrag übersteigt; dass es bei Betriebsübergang und Gesamtrechtsnachfolge bleibt und bei einem Wechsel im Konzern weitergeleitet werden kann (§ 299). Wie das Zahlungsverbot an den Arbeitgeber einen Entgeltteil erfasst, den ein Dritter schuldet (§ 299a). Wie mehrere Pfandrechte an derselben Forderung im Rang stehen und wie bei gleichem Rang und Unzulänglichkeit nach Verhältnis berichtigt wird (§ 300). Den Zugang des Zahlungsverbots rechnet `Pfaendung294.bewirktAm294`, die Berichtigung nach Rangstufen `Verteilung122.stufen124` mit `Verteilung122.Rundung125`; die Abgabenexekutionsordnung regelt dasselbe in § 68 (`AbgEO.Forderungen.erstreckung`) und § 69 (`AbgEO.Forderungen.zuteilung`).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 299 (`NOR40233805`), § 299a (`NOR40187913`), § 300 (`NOR40237129`).

Zitierte Normen außerhalb der Fassung: EO § 294 Abs 3 und § 297 Abs 1 (`NOR40233800`, `NOR40233802`, in `Pfaendung294`, über `Pfaendung294.bewirktAm294`, `Pfaendung294.stand294` und `Pfaendung294.verstaendigung294`), § 124 (`NOR40233687`) und § 125 Abs 2 (`NOR40237160`, beide in `Verteilung122`, über `Verteilung122.stufen124`, `Verteilung122.tilgungNach125`); AbgEO § 68 (`NOR40072316`) und § 69 (`NOR40218091`, in `AbgEO.Forderungen`, nur in Brückensätzen); frühere Fassungen § 299 (`NOR40066152`) und § 300 (`NOR12021248`), je am 1. Juni 2021 abgefragt.

Frühere Fassungen (Geltung nach RIS, abgefragt mit Stichtag 1. 6. 2021): § 299 Abs 2 (`NOR40066152`) enthielt zusätzlich ‚Diese Bestimmung findet jedoch auf den Fall der Änderung des Dienstherrn keine Anwendung.‘; der heutige Abs 4 (Betriebsübergang, Konzern) fehlte. § 300 Abs 1 (`NOR12021248`) nannte nur das Vollstreckungsorgan, nicht den Verwalter; sonst wie heute. Frühere Fassungen des § 299a sind nicht gelesen.

Zitate:
* **§ 299 EO:**
  * § 299 Abs 1 Satz 1: „Das Pfandrecht, welches durch die Pfändung einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen bestehenden Forderung erworben wird, erstreckt sich auch auf die nach der Pfändung fällig werdenden Bezüge, das an einer verzinslichen Forderung erwirkte Pfandrecht auf die nach der Pfändung fällig werdenden Zinsen.“
  * § 299 Abs 1 Satz 2: „Wird ein Arbeitsverhältnis oder ein anderes Rechtsverhältnis, das einer in fortlaufenden Bezügen bestehenden Forderung zugrunde liegt, nicht mehr als ein Jahr unterbrochen, so erstreckt sich die Wirksamkeit des Pfandrechts auch auf die gegen denselben Drittschuldner nach der Unterbrechung entstehenden und fällig werdenden Forderungen.“
  * § 299 Abs 1 Satz 3: „Es gilt auch als Unterbrechung, wenn der Anspruch neuerlich geltend zu machen ist.“
  * § 299 Abs 1 Satz 4: „Eine Karenzierung ist jedoch keine Unterbrechung.“
  * § 299 Abs 2 Satz 1: „Durch Pfändung eines Diensteinkommens wird insbesondere auch dasjenige Einkommen getroffen, welches der Verpflichtete infolge einer Erhöhung seiner Bezüge, infolge Übertragung eines neuen Amtes, Versetzung in ein anderes Amt oder infolge Versetzung in den Ruhestand erhält.“
  * § 299 Abs 2 Satz 2: „Sinkt das Arbeitseinkommen unter den unpfändbaren Betrag, übersteigt es aber wieder diesen Betrag, so erstreckt sich die Wirksamkeit des Pfandrechts auch auf die erhöhten Bezüge.“
  * § 299 Abs 2 Satz 3: „Diese Bestimmungen gelten hinsichtlich der Erhöhung der Bezüge und des zweiten Satzes auch für andere Forderungen, die in fortlaufenden Bezügen bestehen.“
  * § 299 Abs 3: „Ein Pfandrecht wird auch dann begründet, wenn eine Gehaltsforderung oder eine andere in fortlaufenden Bezügen bestehende Forderung zwar nicht im Zeitpunkt der Zustellung des Zahlungsverbots, aber später den unpfändbaren Betrag übersteigt.“
  * § 299 Abs 4 Satz 1: „Das Pfandrecht bleibt bei einem Betriebsübergang und einer Gesamtrechtsnachfolge bestehen.“
  * § 299 Abs 4 Satz 2: „Bei einem Wechsel zu einem anderen Konzernunternehmen kann der bisherige Drittschuldner das Zahlungsverbot auf Gefahr des betreibenden Gläubigers an das andere Konzernunternehmen weiterleiten.“
  * § 299 Abs 4 Satz 3: „Er hat den betreibenden Gläubiger von der Weiterleitung zu verständigen.“
  * § 299 Abs 4 Satz 4: „Ab dem Zeitpunkt der Weiterleitung hat der neue Drittschuldner das Zahlungsverbot zu beachten.“
* **§ 299a EO:**
  * § 299a Abs 1 Satz 1: „Hat auf Grund gesetzlicher Bestimmungen oder vertraglicher Vereinbarung der Arbeitnehmer Anspruch auf einen Teil des Entgelts nicht gegen den Arbeitgeber, sondern gegen einen Dritten, dann erstrecken sich die Wirkungen des dem Arbeitgeber zugestellten Zahlungsverbots auch auf den Anspruch gegen den Dritten.“
  * § 299a Abs 1 Satz 2: „Der Arbeitgeber hat den Dritten vom Zahlungsverbot zu verständigen.“
  * § 299a Abs 1 Satz 3: „Ab diesem Zeitpunkt hat der Dritte das Zahlungsverbot zu beachten.“
  * § 299a Abs 1 Satz 4: „Er hat den Teil des Entgelts, der dem Arbeitnehmer gegen ihn zusteht, dem Arbeitgeber zu zahlen.“
  * § 299a Abs 1 Satz 5: „Diese Zahlung wirkt schuldbefreiend.“
  * § 299a Abs 1 Satz 6: „Der Arbeitgeber hat beide Teile des Entgelts zusammenzurechnen und die Zahlungen vorzunehmen.“
  * § 299a Abs 2: „Während der Dauer eines Arbeitsverhältnisses darf der dem Arbeitnehmer gegen den Dritten zustehende Anspruch auf einen Teil des Entgelts nur durch Abs. 1 Satz 1 in Exekution gezogen werden.“
  * § 299a Abs 3: „Bei einer vertraglich vereinbarten oder im Gesetz vorgesehenen Direktzahlung des Dritten an den Arbeitnehmer kann der Dritte anstelle der Zahlung des Entgeltteils an den Arbeitgeber diesem lediglich dessen Höhe mitteilen und die Zahlungen nach den Angaben und Berechnungen des Arbeitgebers schuldbefreiend selbst vornehmen.“
  * § 299a Abs 4: „Abs. 1 bis 3 gelten nicht für die Abfindung, die Abfertigung, die Urlaubsersatzleistung und das Überbrückungsgeld nach dem Bauarbeiter-Urlaubs- und Abfertigungsgesetz.“
* **§ 300 EO:**
  * § 300 Abs 1: „Wird von mehreren Gläubigern zu verschiedenen Zeiten die Pfändung derselben Forderung erwirkt, so ist für die Beurteilung der Priorität der hiedurch erworbenen Rechte bei Forderungen aus den im § 321 bezeichneten Papieren der Zeitpunkt maßgebend, in dem das Papier vom Verwalter oder vom Vollstreckungsorgan in Verwahrung genommen oder die spätere Pfändung auf dem bereits vorhandenen Pfändungsprotokoll angemerkt wurde.“
  * § 300 Abs 2: „In allen übrigen Fällen richtet sich die Rangordnung der Pfandrechte nach dem Zeitpunkt, in welchem die zu Gunsten der einzelnen Gläubiger erlassenen Zahlungsverbote an den Drittschuldner oder bei Forderungen gegen eine juristische Person des öffentlichen Rechts an die Stelle gelangt sind, welche zur Anweisung der betreffenden Zahlung berufen ist.“
  * § 300 Abs 3 Satz 1: „Erfolgt die Besitznahme der im Abs. 1 bezeichneten Papiere gleichzeitig zu Gunsten mehrerer Gläubiger oder kommen mehrere Zahlungsverbote dem Drittschuldner oder bei Forderungen gegen eine juristische Person des öffentlichen Rechts der anweisenden Stelle am nämlichen Tage zu, so stehen die hiedurch begründeten Pfandrechte im Range einander gleich.“
  * § 300 Abs 3 Satz 2: „Bei Unzulänglichkeit des gepfändeten Anspruches sind sodann die zu vollstreckenden Forderungen samt Nebengebühren nach Verhältnis ihrer Gesamtbeträge zu berichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 299 (23 Treffer, nur die ersten zehn gelesen), § 299a (0 Treffer), § 300 (6 Treffer). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: LG Klagenfurt (RKL0000119), LG Eisenstadt (RES0000128), LG für ZRS Graz (RGZ0000008). Rechtssätze im Wortlaut:
* § 299, OGH **RS0003979** (`ECLI:AT:OGH0002:1932:RS0003979`, 3Ob1052/31; 2Ob976/37; 3Ob108/17d; 2017-07-04): »Die fortlaufenden wiederkehrenden Tatiemenbezüge eines Komponisten aus einem Rechtsverhältnisse zur Gesellschaft der Autoren, Komponisten und Musikverleger unterliegen gemäß § 299 EO der Exekution.« Einordnung: Einzelfall zu `fortlaufend299` (Quelle).
* § 299, OGH **RS0003984** (`ECLI:AT:OGH0002:1987:RS0003984`, 3Ob112/86; 5Ob601/90; 2Ob142/07g; 3Ob108/17d; 2017-07-04): »Außerhalb der Exekutionsbeschränkung des § 42 Abs 1 MRG ist die Pfändung aller auch erst künftig fällig werdenden Forderungen an Mietzinsen oder Kautionen gem § 299 Abs 1 EO möglich.« Einordnung: Einzelfall zu `fortlaufend299` (Mietzinse als fortlaufende Bezüge, Quelle); § 42 MRG nicht modelliert.
* § 299, OGH **RS0003967** (`ECLI:AT:OGH0002:1961:RS0003967`, 3Ob355/61; 3Ob19/69; 3Ob112/86; 9ObA89/88; 2Ob142/07g; 3Ob108/17d; 2017-07-04): »Zu den fortlaufenden Bezügen des § 299 EO gehören Leistungen jeder Art, die aus einem fortdauernden Vertragsverhältnis oder aus einem einheitlich wirkenden Rechtsgrund den Berechtigten fortlaufend zufließen. Das Gesetz verlangt nicht, dass der Rechtsgrund, aus dem die fortlaufenden Bezüge zustehen, ein ähnliches Vertragsverhältnis wie bei Gehaltsbezügen aus einem Angestelltenverhältnis sei, sondern nur, dass es ähnliche wie bei einem Gehalt fortlaufende Bezüge aus einem wie immer gearteten Rechtsverhältnis sind.« Einordnung: Begriff der fortlaufenden Bezüge, Quelle für `fortlaufend299`.
* § 299, OGH **RS0003944** (`ECLI:AT:OGH0002:1931:RS0003944`, 3Ob565/31; 4Ob25/61; 6Ob298/67; 4Ob14/68; 3Ob108/17d; 2017-07-04): »Exekution auf die fortlaufenden Bezüge eines Handelsagenten, der in einem dauernden Geschäftsverhältnis steht, Behandlung der Vorschüsse.« Einordnung: Einzelfall zu `fortlaufend299` (Quelle); die Behandlung der Vorschüsse ist nicht modelliert.
* § 299, OGH **RS0004051** (`ECLI:AT:OGH0002:1930:RS0004051`, 3Ob875/30; 4Ob25/61; 9ObA89/88; 3Ob108/17d; 2017-07-04): »Auch wenn ein Angestelltenverhältnis nicht vorliegt, sind Provisionsbezüge, die regelmäßig und fortlaufend auf Grund eines dauernden Vertragsverhältnisses bezogen werden, pfändbar.« Einordnung: Einzelfall zu `fortlaufend299` (Quelle).
* § 299, OGH **RS0115610** (`ECLI:AT:OGH0002:2001:RS0115610`, 3Ob104/01t; 3Ob35/07d; 3Ob16/12t; 2012-06-14): »Für den Fall, dass keine fortlaufenden Bezüge gepfändet wurden, erfasst die Pfändung nur die im Zeitpunkt der Zustellung der Exekutionsbewilligung an den Drittschuldner (§ 294 Abs 3 EO) jeweils schon entstandenen (Werklohn)forderungen.« Einordnung: **Ergänzung** (siehe Spannungen): `erstreckungNach299` mit `Art299.andere`.
* § 299, LG Klagenfurt **RKL0000119** (`ECLI:AT:LG00729:2012:RKL0000119`, 3R4/12s; 2012-02-09): »Die Pfandrechtserstreckung bei Unterbrechung des Bezugsverhältnisses hindert den betreibenden Gläubiger nicht, einen neuen Exekutionsantrag – insbesondere auch nach § 294a EO – zu stellen. Stellt sich jedoch heraus, dass der Verpflichtete (wieder) beim alten Drittschuldner Ansprüche auf laufende Bezüge hat, so ist der neuerliche Antrag wegen bestehender Anhängigkeit einer Exekution zurückzuweisen („ne bis in idem“ (Ablehnung von RpflSlgE 1996/106 und 2002/39).« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur früheren Gliederung (§ 294a bis 30. 6. 2021, `NOR40214650`, heute § 295); Zurückweisung wegen Anhängigkeit nicht modelliert.
* § 299, LG Eisenstadt **RES0000128** (`ECLI:AT:LG00309:2007:RES0000128`, 13R60/07g; 2007-05-02): »Dem betreibenden Gläubiger sind die Kosten für einen weiteren Exekutionsantrag nicht schon dann nach § 75 EO abzuerkennen, wenn sich dieser im Hinblick auf eine Pfandrechtserstreckung iSd § 299 EO ex-post betrachtet als überflüssig erwiesen hat.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; Kosten (§ 75): nicht modelliert.
* § 299, OGH **RS0121035** (`ECLI:AT:OGH0002:2006:RS0121035`, 8ObA34/06t; 2006-06-19): »Auch unter Berücksichtigung der Pfandrechtserstreckung iSd § 299 EO führt eine wesentliche Änderung des Leistungsinhalts innerhalb der gesetzlichen Frist zur Verneinung der Frage nach der Identität der Forderung aus dem vorherigen und nunmehrigen Rechtsverhältnis, wenn sich die alte und die neue Obligation im Wesenskern unterscheiden. Gewährt etwa der gleiche Sozialversicherungsträger als Drittschuldner anstelle der bisherigen Leistung nach Eintritt eines weiteren Versicherungsfalls eine im Wesenskern andere Leistung kommt eine Pfandrechtserstreckung nicht in Betracht.« Einordnung: **Einschränkung** (siehe Spannungen): `unterbrechungNach299`; Abs 1 Satz 2 lautete 2006 nach `NOR40066152` wie heute (Folgerung aus dem Wortlautvergleich mit der Fassung vom 1. 6. 2021).
* § 299, LG für ZRS Graz **RGZ0000008** (`ECLI:AT:LG00638:2005:RGZ0000008`, 4R237/05k; 2005-07-18): »Ein neuerlihcer Antrag nach § 294a EO ist zurückzuweisen, sollte sich bei der Hauptverbandanfrage, allenfalls nach Einholung eines Versicherungsdatenauszuges, ergeben, dass zufolge Pfandrechtserstreckung nach § 299 EO schon eine Exekution auf dasselbe Exekutionsobjekt zur Hereinbringung derselben Forderung geführt wird ("ne bis in idem"); die Verwehrung des Anfrageergebnisses schon zur Entscheidung über den zweiten Exekutionsantrag dient in diesem Fall der "Verfahrensvereinfachung" (im Sinn der Erläut.Bemerkungen zur RV zur EO-Novelle 1995).« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur früheren Gliederung (§ 294a); wie RKL0000119, nicht modelliert.
* § 300, OGH **RS0004306** (`ECLI:AT:OGH0002:1988:RS0004306`, 3Ob129/87; 8Ob128/02k; 2002-08-08): »Die Rangordnung, in der mehrere betreibende Parteien, denen die Exekution auf einen Anspruch auf Herausgabe und Leistung einer körperlichen unbeweglichen Sache nach § 328 EO bewilligt ist, bei der Verteilung des im Zuge der Verwertung des Anspruches durch die Zwangsversteigerung der unbeweglichen Sache erzielten Meistbots zum Zug kommen, richtet sich nicht nach dem Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens im Grundbuch, sondern nach dem Zeitpunkt der Anspruchspfändung.« Einordnung: Quelle (Rang nach dem Zeitpunkt der Pfändung, Abs 2) für Ansprüche nach § 328; nicht eigens modelliert.
* § 300, OGH **RS0012261** (`ECLI:AT:OGH0002:1993:RS0012261`, 9ObA243/93; 1993-09-22): »Vereinbart der Drittschuldner mit dem Überweisungsgläubiger, daß er gegen Zahlung eines geringeren Betrages, als er ihn zu zahlen hätte, befreit sein soll, so wirkt diese Vereinbarung nur inter partes und hat, was den Differenzbetrag betrifft, gegenüber dem Verpflichteten keine schuldbefreiende Wirkung. Wird von mehreren Gläubigern die Pfändung derselben Forderung zu verschiedenen Zeiten erwirkt, sind Vorpfandrechte bei der Berechnung des für den nachrangigen Gläubiger pfändbaren Betrages daher nur in dem Umfang zu berücksichtigen, als sie der vorgehende Überweisungsgläubiger und Drittschuldner also nur im Umfang der ( gegenüber dem Exekutionsbewilligungsbeschluß ) geringeren verglichenen Forderung. Die verglichenen Kosten können den pfändbaren Betrag der nachrangigen Überweisungsgläubiger nicht schmälern ( § 48 ASGG ).« Einordnung: Quelle: der Betrag eines Vorpfandrechts ist Eingabe von `zuteilung300` (nach einem Vergleich der verglichene Betrag); nicht eigens modelliert.
* § 300, OGH **RS0003932** (`ECLI:AT:OGH0002:1992:RS0003932`, 9ObA153/92; 1992-09-02): »Auch vor der Einführung der Bestimmung des § 300 a EO durch die EO-Novelle 1991 war die Rechtslage so, daß die Verständigung des Arbeitgebers von einer Verpfändung des Arbeitseinkommens eines Arbeitnehmers, welche sich im Sinne des § 299 EO nur auf die nach der Verpfändung fällig werdenden Bezüge erstrecken konnte, lediglich den Pfandrang gesichert hat (Vgl § 258 EO). Eine nachfolgende exekutive Pfändung und Überweisung des Arbeitseinkommens wurde durch die vorrangige Verpfändung nicht unzulässig. Der vorrangige Pfandgläubiger hätte seine vorrangige Befriedigung verlangen und allenfalls erzwingen können (Vgl Burgstaller, Sanierung der natürliche Person im Konkurs, JBl 1991, 490 ff, 496 f). Dazu hätte es aber entweder einer der Verpfändung nachfolgenden (§ 12 Abs 1 KSchG) vertraglichen Vereinbarung über die außergerichtliche Verwertung (RdW 1986, 304) oder einer vom Verpfändungsgläubiger erwirkten Exekutionsbewilligung bedurft. (§ 48 ASGG)« Einordnung: Zur Rechtslage vor 1991 und zur vertraglichen Verpfändung: nicht modelliert.
* § 300, OGH **RS0003986** (`ECLI:AT:OGH0002:1989:RS0003986`, 13Os129/89; 1989-10-12): »Die Pfändung des Geschäftsanteils der Gesellschaft mbH gemäß § 331 EO ist einer Nachpfändung (Beitrittspfändung) nicht hinderlich (vgl analog § 300 EO und vor allem § 76 Abs 4 GmbHG).« Einordnung: Betrifft § 331 (Analogie zu § 300); nicht modelliert.
* § 300, OGH **RS0003989** (`ECLI:AT:OGH0002:1987:RS0003989`, 9ObA22/87; 1987-09-02): »Solange die Priorität genießende Überweisung der Forderung des Verpflichteten nicht aufgehoben wurde, hat der Drittschuldner ungeachtet eines außergerichtlichen "Pfandrangtausches" der Überweisungsgläubiger an den zuvorkommenen betreibenden Gläubiger zu leisten.« Einordnung: Quelle: der Rang folgt allein dem Zeitpunkt (`zuteilung300` kennt keinen Rangtausch).
* § 300, OGH **RS0003987** (`ECLI:AT:OGH0002:1955:RS0003987`, 3Ob217/55; 1955-05-11): »Zum Zurückbehaltungsrecht nach § 5 GEG und dem Zeitpunkt seines Entstehens.« Einordnung: Gerichtliches Einbringungsgesetz; nicht einschlägig.

## Spannungen

### Pfändung anderer Forderungen
**Art:** Ergänzung

**Wortlaut:** § 299 Abs 1 Satz 1 EO (`NOR40233805`): „Das Pfandrecht, welches durch die Pfändung einer Gehaltsforderung oder einer anderen in fortlaufenden Bezügen bestehenden Forderung erworben wird, erstreckt sich auch auf die nach der Pfändung fällig werdenden Bezüge“

**Rechtsprechung:** OGH RS0115610, 3Ob16/12t, 2012-06-14: »Für den Fall, dass keine fortlaufenden Bezüge gepfändet wurden, erfasst die Pfändung nur die im Zeitpunkt der Zustellung der Exekutionsbewilligung an den Drittschuldner (§ 294 Abs 3 EO) jeweils schon entstandenen (Werklohn)forderungen.«

**Modell:** `erstreckungNach299` gibt bei einer anderen Forderung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung für eine bei der Zustellung schon entstandene Forderung die Erfassung und für eine später entstandene den Ausschluss; `erstreckung299` gibt dort offen (`erstreckung299_beispiele`).

### Leistung mit anderem Wesenskern
**Art:** Einschränkung

**Wortlaut:** § 299 Abs 1 Satz 2 EO (`NOR40233805`): „so erstreckt sich die Wirksamkeit des Pfandrechts auch auf die gegen denselben Drittschuldner nach der Unterbrechung entstehenden und fällig werdenden Forderungen.“

**Rechtsprechung:** OGH RS0121035, 8ObA34/06t, 2006-06-19: »Gewährt etwa der gleiche Sozialversicherungsträger als Drittschuldner anstelle der bisherigen Leistung nach Eintritt eines weiteren Versicherungsfalls eine im Wesenskern andere Leistung kommt eine Pfandrechtserstreckung nicht in Betracht.«

**Modell:** `unterbrechungNach299` gibt nach dem Wortlaut die Erstreckung ohne Rücksicht auf den Wesenskern, nach der Rechtsprechung bei einem anderen Wesenskern (Wertung) den Ausschluss, in jedem Verlauf; `unterbrechung299` gibt dort offen (`unterbrechung299_grenzen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nicht mehr als ein Jahr unterbrochen‘ (§ 299 Abs 1 Satz 2):** gemessen vom letzten Tag des alten bis zum ersten Tag des neuen Rechtsverhältnisses als Abstand (Neubeginn höchstens am Jahrestag des Endes) oder als volle Tage dazwischen (Neubeginn höchstens einen Tag danach). Lesart in `hoechstensJahr299` (dieselbe wie `AbgEO.Forderungen.hoechstensEinJahr`): am Tag nach dem Jahrestag offen, an Schalttagen auch bis zum Jahrestag des ersten Tages der Unterbrechung, keine Verschiebung an freien Tagen (Gegenlesart: § 126 Abs 2 ZPO über § 78 EO bzw. § 903 Satz 3 ABGB; hier ist aber keine Handlung am letzten Tag vorzunehmen, `AbgEO.Forderungen.unterbrechung_freier_tag`).
* **‚Ab dem Zeitpunkt der Weiterleitung‘ (§ 299 Abs 4 Satz 4), ‚Ab diesem Zeitpunkt‘ (§ 299a Abs 1 Satz 3):** ab dem Tag des Zugangs, dieser eingeschlossen (`Pfaendung294.stand294`; Annahme).
* **‚nach Verhältnis ihrer Gesamtbeträge‘ (§ 300 Abs 3 Satz 2):** Rundung auf ganze Cent als Lesart `Verteilung122.Rundung125`.

## Befunde

* **§ 299 Abs 1 Satz 2 und § 68 AbgEO (`unterbrechung299_abgeo`):** Bei aufrechtem Verhältnis, Karenz, Unterbrechung und neuerlich geltend zu machendem Anspruch (Ende ab dem 1. Juli 2021, Neubeginn nicht davor) gibt `unterbrechungNach299` nach dem Wortlaut dasselbe wie `AbgEO.Forderungen.erstreckung`: Erstreckung, offen oder ‚nicht geregelt‘. Die Lesart der Jahresfrist ist eine gemeinsame. Nur § 68 Abs 1 Satz 3 AbgEO nimmt das aufrechte Rechtsverhältnis ausdrücklich aus; dafür hat die AbgEO einen eigenen Verlauf.
* **Unterschied zu `AbgEO.Forderungen.erstreckungNachRsp`:** Beim anderen Drittschuldner bleibt es hier bei ‚nicht geregelt‘; dort folgt nach OGH 9 ObA 107/01b und 9 Ob 9/18s das Erlöschen. Dafür prüft nur dieses Modul den Ausschluss bei anderem Wesenskern. Bei mehr als einem Jahr beim selben Drittschuldner geben beide ‚nicht geregelt‘.
* **§ 300 Abs 3 Satz 2 (`zuteilung300_hoechstens`):** Für alle Eingaben und jede Rundung ist die Summe der Zuteilungen höchstens der verfügbare Betrag und keine Zuteilung höher als die Forderung.
* **§ 300 und § 69 AbgEO (`zuteilung300_abgeo`):** Für zwei Pfandrechte am selben Tag und alle Beträge teilt `zuteilung300` mit Abrundung wie `AbgEO.Forderungen.zuteilung`.
* **§ 299a Abs 4 (`buag299a_ausnahme`):** Für die genannten Leistungen nach dem BUAG gilt keine Erstreckung, keine Pflicht und keine Sperre nach Abs 1 bis 3, bei jedem Wert der anderen Eingaben.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Rechtsfolge, Pflicht oder Befugnis = ‚besteht‘; ‚nur durch‘ (§ 299a Abs 2) = notwendige Bedingung; ‚gelten nicht‘ (§ 299a Abs 4) = ‚ausgeschlossen‘ (keine Erstreckung, keine Pflicht nach § 299a); ‚wenn‘ ohne ‚nur‘ und Schweigen = ‚nicht geregelt‘. Bei `weiterleitung299` und `schuldbefreiend299a` heißt ‚besteht‘ Befugnis bzw. Befreiung.
* Beträge in Cent, Tage als `KalenderTag`; der Zeitpunkt der Papiere (§ 300 Abs 1) und der Tag des Zugangs (Abs 2) sind als Zahl Eingabe des Rangs (gleiche Zahl: gleicher Rang). Art der Forderung, Verlauf, Drittschuldner, Wechsel, Entgeltteil, Verständigung und Direktzahlung sind Tatsachen; der Wesenskern und die fortlaufende Zufließung sind Wertungen.
* Unmögliche Eingaben ergeben `none`: ein Neubeginn vor dem Ende des Rechtsverhältnisses.
* Ein Ende vor dem 1. Juli 2021 (`ersterTag299`) ergibt bei der Unterbrechung `none` (§ 502 Abs 1 Satz 2; `unterbrechung299_vor_geltung`).

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 51 Mutanten, 41 gültig, 36 getötet, 5 überlebt, 10 ungültig. Gegen die Überlebenden kamen Beispiele an den Grenzen des Abs 3 dazu (`aenderung299_beispiele`: Bezug bei Zustellung genau am unpfändbaren Betrag, später genau an ihm). Zweiter voller Lauf: 51 Mutanten, 41 gültig, 38 getötet, 3 überlebt, 10 ungültig. Die drei Überlebenden sind gleichwertig: Reihenfolge in `Wertung.und` (`fortlaufend299`) und vertauschte Argumente von `Zustaendigkeit5b.beide5b` (`erstreckung299`, `unterbrechung299`), beide symmetrisch; deshalb hat `erstreckung299` keinen Killer.

Ohne gültigen Werkzeug-Mutanten sind `aenderung299`, `bestand299`, `weiterleitung299`, `beachtung299`, `rangzeit300` und `zuteilung300`; `buag299a_ausnahme` und `zuteilung300_hoechstens` bricht kein Werkzeug-Mutant. Handmutanten (Kopie unter `~/scratch/eo/tmp-B16/hm`), alle getötet: `aenderung299` ohne Erfassung beim Diensteinkommen, `bestand299` ohne Gesamtrechtsnachfolge, `weiterleitung299` ohne Konzern, `beachtung299` verneint (alle `aenderung299_beispiele`), `rangzeit300` um einen Tag verschoben (`zuteilung300_beispiele`), `zuteilung300` mit fester Rundung (`zuteilung300_hoechstens`, `zuteilung300_beispiele`), `erstreckung299a` und `schuldbefreiend299a` beim BUAG-Teil geändert (`buag299a_ausnahme`).

## Nicht modelliert

* Die Haftungsfolge ‚auf Gefahr des betreibenden Gläubigers‘ (§ 299 Abs 4 Satz 2) und die Verwahrung der Papiere nach § 321 (§ 300 Abs 1: nur ihr Zeitpunkt ist Eingabe) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 299, 299a, 300 EO, OGH RS0115610, RS0121035 | `unterbrechung299_grenzen`, `unterbrechung299_abgeo`, `zuteilung300_hoechstens`, `zuteilung300_abgeo`, `buag299a_ausnahme`

namespace AustrianLawLean.EO.Umfang299

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Pfaendung294 (Drittschuldner294 Zugang294 Lesart294 bewirktAm294 stand294)
open AustrianLawLean.EO.Verteilung122 (Rundung125 stufen124)

/-! ## Erstreckung auf spätere Bezüge (§ 299 Abs 1 Satz 1) -/

/-- **OGH RS0003967 (zu § 299 Abs 1 Satz 1):** Sind die Leistungen fortlaufende Bezüge? Sie fließen aus einem fortdauernden Vertragsverhältnis oder einem einheitlich wirkenden Rechtsgrund zu (Tatsache) und fortlaufend wie ein Gehalt (Wertung): beides nötig.
    * @key p299/abs1/satz1 -/
def fortlaufend299 (einheitlicherRechtsgrund : Bool) (fortlaufendZufliessend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einheitlicherRechtsgrund) fortlaufendZufliessend

/-- Die Art der gepfändeten Forderung (§ 299 Abs 1 Satz 1). -/
inductive Art299 where
  /-- Gehaltsforderung oder andere in fortlaufenden Bezügen bestehende Forderung (etwa nach `fortlaufend299`). -/
  | fortlaufend
  /-- Eine verzinsliche Forderung, für ihre Zinsen. -/
  | zinsen
  /-- Eine andere Forderung; ob sie erst nach der Zustellung des Zahlungsverbots entstanden ist (Tatsache). -/
  | andere (nachZustellungEntstanden : Bool)
  deriving DecidableEq, Repr

/-- **§ 299 Abs 1 Satz 1 (je Sicht):** Erstreckt sich das Pfandrecht auf den nach der Pfändung fällig werdenden Bezug, die Zinsen oder die Forderung? Bei fortlaufenden Bezügen und Zinsen `besteht`. Bei einer anderen Forderung sagt der **Wortlaut** nichts; nach der **Rechtsprechung** (OGH RS0115610) erfasst die Pfändung nur die bei Zustellung schon entstandene Forderung (`besteht`), nicht eine später entstandene (`ausgeschlossen`).
    * @key p299/abs1/satz1 -/
def erstreckungNach299 (s : Sicht5b) : Art299 → Ausgang
  | .fortlaufend => .besteht
  | .zinsen => .besteht
  | .andere n => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => if n then .ausgeschlossen else .besteht

/-- **§ 299 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p299/abs1/satz1 -/
def erstreckung299 (a : Art299) : Ausgang :=
  beide5b (erstreckungNach299 .wortlaut a) (erstreckungNach299 .rechtsprechung a)

/-! ## Unterbrechung (§ 299 Abs 1 Satz 2 bis 4) -/

/-- Wie das Rechtsverhältnis verläuft, das den fortlaufenden Bezügen zugrunde liegt (§ 299 Abs 1 Satz 2 bis 4). -/
inductive Verlauf299 where
  /-- Es bleibt aufrecht. -/
  | aufrecht
  /-- Karenzierung (Satz 4: keine Unterbrechung). -/
  | karenz
  /-- Es endet am ersten Tag (letzter Tag) und beginnt am zweiten neu (Satz 2). -/
  | unterbrochen (ende neubeginn : KalenderTag)
  /-- Der Anspruch ist neuerlich geltend zu machen; letzter Tag des alten und erster des neuen Anspruchs (Satz 3: gilt als Unterbrechung). -/
  | neuerlichGeltend (ende neubeginn : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 299 Abs 1 Satz 2 (Dauer):** Ist die Unterbrechung ‚nicht mehr als ein Jahr‘? Neubeginn spätestens am Jahrestag des Endes `ja`, danach `offen` bis zum späteren von ‚ein Tag nach dem Jahrestag‘ und ‚Jahrestag des ersten Tages der Unterbrechung‘ (Zählweise: Abstand oder volle Tage dazwischen), später `nein`. Keine Verschiebung.
    * @key p299/abs1/satz2 -/
def hoechstensJahr299 (ende neubeginn : KalenderTag) : Wertung :=
  AbgEO.Forderungen.hoechstensEinJahr ende.val neubeginn.val

/-- Der erste Tag, an dem ein Ende des Rechtsverhältnisses in den Geltungsbereich dieses Moduls fällt: § 502 Abs 1 Satz 2 EO wendet die Fassung der
    Gesamtreform auf Verfahren an, in denen der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist; die Pfändung und eine
    Unterbrechung danach liegen nicht davor. -/
def ersterTag299 : Grundlagen.Datum := ⟨2021, 7, 1⟩

/-- **§ 299 Abs 1 Satz 1 bis 4 (je Sicht):** Erstreckt sich die Wirksamkeit des Pfandrechts auf die nach dem Verlauf entstehenden und fällig werdenden Bezüge? Aufrecht und bei Karenz (Satz 4: keine Unterbrechung) wie nach Satz 1: `besteht`. Nach einer Unterbrechung oder einem neuerlich geltend zu machenden Anspruch (Satz 3) gegen denselben Drittschuldner (Tatsache) folgt die Erstreckung aus der Dauer (`hoechstensJahr299`); ein anderer Drittschuldner oder eine längere Unterbrechung: ‚nicht geregelt‘ (‚wenn‘ ohne ‚nur‘). Nach der **Rechtsprechung** (OGH RS0121035) zusätzlich: hat die neue Leistung einen anderen Wesenskern (Wertung `nein` für gleich), in jedem Verlauf `ausgeschlossen`, offen `offen`. Neubeginn vor dem Ende oder Ende vor `ersterTag299` (Übergangsrecht, § 502 Abs 1 Satz 2): `none`.
    * @key p299/abs1/satz1
    * @key p299/abs1/satz2
    * @key p299/abs1/satz3
    * @key p299/abs1/satz4 -/
def unterbrechungNach299 (s : Sicht5b) (selberDrittschuldner : Bool) (wesenskernGleich : Wertung) (v : Verlauf299) : Option Ausgang :=
  let basis : Option Ausgang := match v with
    | .aufrecht => some .besteht
    | .karenz => some .besteht
    | .unterbrochen e n | .neuerlichGeltend e n =>
      if n.val.toTag < e.val.toTag then none
      else if e.val.toTag < ersterTag299.toTag then none
      else if selberDrittschuldner then some (folgeWenn (hoechstensJahr299 e n))
      else some .nichtGeregelt
  basis.map fun b => match s with
    | .wortlaut => b
    | .rechtsprechung => match wesenskernGleich with
      | .ja => b
      | .nein => .ausgeschlossen
      | .offen => beide5b b .ausgeschlossen

/-- **§ 299 Abs 1 Satz 1 bis 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `unterbrechungNach299`.
    * @key p299/abs1/satz2 -/
def unterbrechung299 (selberDrittschuldner : Bool) (wesenskernGleich : Wertung) (v : Verlauf299) : Option Ausgang :=
  match unterbrechungNach299 .wortlaut selberDrittschuldner wesenskernGleich v,
    unterbrechungNach299 .rechtsprechung selberDrittschuldner wesenskernGleich v with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Änderungen des Bezugs (§ 299 Abs 2 und 3) -/

/-- Eine Änderung des gepfändeten Bezugs (§ 299 Abs 2). -/
inductive Aenderung299 where
  /-- Erhöhung der Bezüge. -/
  | erhoehung
  /-- Übertragung eines neuen Amtes. -/
  | neuesAmt
  /-- Versetzung in ein anderes Amt. -/
  | versetzung
  /-- Versetzung in den Ruhestand. -/
  | ruhestand
  /-- Der Bezug sank unter den unpfändbaren Betrag und übersteigt ihn wieder (Satz 2). -/
  | wiederUeber
  /-- Eine andere Änderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Art des gepfändeten Bezugs (§ 299 Abs 2). -/
inductive Bezug299 where
  /-- Diensteinkommen (Arbeitseinkommen). -/
  | dienst
  /-- Eine andere in fortlaufenden Bezügen bestehende Forderung (Satz 3). -/
  | andererFortlaufend
  /-- Eine andere Forderung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 299 Abs 2:** Erfasst die Pfändung das Einkommen nach der Änderung? Beim Diensteinkommen alle in Satz 1 und 2 genannten Änderungen (`besteht`; ‚insbesondere‘: andere Änderungen ‚nicht geregelt‘); bei anderen fortlaufenden Bezügen nur Erhöhung und Satz 2 (Satz 3), Amt und Ruhestand ‚nicht geregelt‘; bei anderen Forderungen sagt Abs 2 nichts.
    * @key p299/abs2/satz1
    * @key p299/abs2/satz2
    * @key p299/abs2/satz3 -/
def aenderung299 (b : Bezug299) (a : Aenderung299) : Ausgang :=
  match b, a with
  | .dienst, .andere => .nichtGeregelt
  | .dienst, _ => .besteht
  | .andererFortlaufend, .erhoehung => .besteht
  | .andererFortlaufend, .wiederUeber => .besteht
  | _, _ => .nichtGeregelt

/-- **§ 299 Abs 3:** Wird ein Pfandrecht begründet, obwohl der fortlaufende Bezug bei Zustellung des Zahlungsverbots den unpfändbaren Betrag nicht überstieg? Übersteigt er ihn später (Beträge in Cent): `besteht`. Überstieg er ihn schon bei Zustellung, betrifft Abs 3 den Fall nicht; bleibt er darunter oder ist die Forderung nicht fortlaufend, sagt Abs 3 nichts.
    * @key p299/abs3 -/
def begruendung299 (fortlaufend : Bool) (unpfaendbar beiZustellung spaeter : Nat) : Ausgang :=
  if fortlaufend && beiZustellung ≤ unpfaendbar && unpfaendbar < spaeter then .besteht else .nichtGeregelt

/-! ## Wechsel des Drittschuldners (§ 299 Abs 4) -/

/-- Ein Wechsel auf der Seite des Drittschuldners (§ 299 Abs 4). -/
inductive Wechsel299 where
  /-- Betriebsübergang. -/
  | betriebsuebergang
  /-- Gesamtrechtsnachfolge. -/
  | gesamtrechtsnachfolge
  /-- Wechsel des Verpflichteten zu einem anderen Konzernunternehmen. -/
  | konzern
  /-- Ein anderer Wechsel, etwa zu einem fremden Arbeitgeber. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 299 Abs 4 Satz 1:** Bleibt das Pfandrecht bestehen? Bei Betriebsübergang und Gesamtrechtsnachfolge `besteht`; sonst sagt Satz 1 nichts.
    * @key p299/abs4/satz1 -/
def bestand299 : Wechsel299 → Ausgang
  | .betriebsuebergang => .besteht
  | .gesamtrechtsnachfolge => .besteht
  | _ => .nichtGeregelt

/-- **§ 299 Abs 4 Satz 2:** Darf der bisherige Drittschuldner das Zahlungsverbot an das andere Konzernunternehmen weiterleiten (Befugnis)? Beim Wechsel im Konzern `besteht`; sonst sagt Satz 2 nichts.
    * @key p299/abs4/satz2 -/
def weiterleitung299 : Wechsel299 → Ausgang
  | .konzern => .besteht
  | _ => .nichtGeregelt

/-- **§ 299 Abs 4 Satz 3:** Hat der bisherige Drittschuldner den Gläubiger von der Weiterleitung zu verständigen? Wie § 294 Abs 3 Satz 3 (`Pfaendung294.verstaendigung294`).
    * @key p299/abs4/satz3 -/
def verstaendigung299 (weitergeleitet : Bool) : Ausgang :=
  Pfaendung294.verstaendigung294 weitergeleitet

/-- **§ 299 Abs 4 Satz 4, § 299a Abs 1 Satz 3:** Hat der neue Drittschuldner bzw. der Dritte das Zahlungsverbot am Tag zu beachten? Ab dem Tag der Weiterleitung bzw. Verständigung (Tag, dieser eingeschlossen, `Pfaendung294.stand294`): `besteht`; davor oder ohne sie ‚nicht geregelt‘.
    * @key p299/abs4/satz4
    * @key p299a/abs1/satz3 -/
def beachtung299 (zugang : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  folgeWenn (stand294 zugang tag)

/-! ## Entgeltteil gegen einen Dritten (§ 299a) -/

/-- Der Entgeltteil, den der Arbeitnehmer gegen einen Dritten hat (§ 299a). -/
inductive Teil299a where
  /-- Abfindung, Abfertigung, Urlaubsersatzleistung oder Überbrückungsgeld nach dem BUAG (Abs 4). -/
  | buag
  /-- Ein anderer Entgeltteil auf Grund Gesetzes oder Vertrags. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 299a Abs 1 Satz 1 und Abs 4:** Erstrecken sich die Wirkungen des dem Arbeitgeber zugestellten Zahlungsverbots auf den Anspruch gegen den Dritten? Ist dem Arbeitgeber ein Zahlungsverbot zugestellt (Tatsache): beim BUAG-Teil `ausgeschlossen` (Abs 4, keine Erstreckung nach § 299a), sonst `besteht`. Ohne Zustellung sagt Abs 1 nichts.
    * @key p299a/abs1/satz1
    * @key p299a/abs4 -/
def erstreckung299a (zugestellt : Bool) (t : Teil299a) : Ausgang :=
  match t with
  | .buag => .ausgeschlossen
  | .anderer => if zugestellt then .besteht else .nichtGeregelt

/-- Die Pflichten nach § 299a Abs 1 Satz 2, 4 und 6. -/
inductive Pflicht299a where
  /-- Der Arbeitgeber verständigt den Dritten (Satz 2). -/
  | verstaendigung
  /-- Der Dritte zahlt den Entgeltteil an den Arbeitgeber (Satz 4); ob er die Direktzahlung nach Abs 3 wählt (Tatsache). -/
  | zahlungAnArbeitgeber (direktzahlungGewaehlt : Bool)
  /-- Der Arbeitgeber rechnet beide Teile zusammen und nimmt die Zahlungen vor (Satz 6). -/
  | zusammenrechnung
  deriving DecidableEq, Repr

/-- **§ 299a Abs 1 Satz 2, 4 und 6, Abs 3 und Abs 4:** Trifft die Pflicht zu? Beim BUAG-Teil `ausgeschlossen` (Abs 4, keine Pflicht nach § 299a). Sonst nach Zustellung des Zahlungsverbots an den Arbeitgeber (Tatsache): die Verständigung und die Zusammenrechnung `besteht`; die Zahlung an den Arbeitgeber `besteht`, außer der Dritte wählt die vereinbarte oder gesetzliche Direktzahlung nach Abs 3 (dann ‚nicht geregelt‘). Ohne Zustellung ‚nicht geregelt‘.
    * @key p299a/abs1/satz2
    * @key p299a/abs1/satz4
    * @key p299a/abs1/satz6
    * @key p299a/abs3 -/
def pflicht299a (zugestellt : Bool) (t : Teil299a) (p : Pflicht299a) : Ausgang :=
  match t with
  | .buag => .ausgeschlossen
  | .anderer =>
    if !zugestellt then .nichtGeregelt
    else match p with
      | .zahlungAnArbeitgeber d => if d then .nichtGeregelt else .besteht
      | _ => .besteht

/-- Wie der Dritte den Entgeltteil zahlt (§ 299a Abs 1 Satz 5, Abs 3). -/
inductive Weg299a where
  /-- An den Arbeitgeber. -/
  | anArbeitgeber
  /-- Selbst nach den Angaben und Berechnungen des Arbeitgebers, nach Mitteilung der Höhe (Abs 3); ob eine Direktzahlung vereinbart oder vorgesehen ist (Tatsache). -/
  | selbst (direktzahlung : Bool)
  /-- Anders, etwa ohne die Angaben des Arbeitgebers an den Arbeitnehmer. -/
  | anders
  deriving DecidableEq, Repr

/-- **§ 299a Abs 1 Satz 5 und Abs 3:** Wirkt die Zahlung des Dritten schuldbefreiend? An den Arbeitgeber und, bei vereinbarter oder gesetzlicher Direktzahlung, selbst nach den Angaben des Arbeitgebers: `besteht`; sonst sagt § 299a nichts. Beim BUAG-Teil gilt § 299a nicht (‚nicht geregelt‘).
    * @key p299a/abs1/satz5
    * @key p299a/abs3 -/
def schuldbefreiend299a (t : Teil299a) (w : Weg299a) : Ausgang :=
  match t, w with
  | .buag, _ => .nichtGeregelt
  | .anderer, .anArbeitgeber => .besteht
  | .anderer, .selbst d => if d then .besteht else .nichtGeregelt
  | .anderer, .anders => .nichtGeregelt

/-- **§ 299a Abs 2 und Abs 4:** Darf der Anspruch gegen den Dritten auf diesem Weg in Exekution gezogen werden? Während eines Arbeitsverhältnisses (Tatsache) ‚nur durch Abs. 1 Satz 1‘ (über das Zahlungsverbot an den Arbeitgeber, Tatsache): notwendige Bedingung (anders `ausgeschlossen`, so ‚nicht geregelt‘). Nach dem Arbeitsverhältnis und beim BUAG-Teil (Abs 4) sagt Abs 2 nichts.
    * @key p299a/abs2 -/
def exekution299a (t : Teil299a) (waehrendArbeitsverhaeltnis ueberArbeitgeber : Bool) : Ausgang :=
  match t with
  | .buag => .nichtGeregelt
  | .anderer => if waehrendArbeitsverhaeltnis then notwendigeBedingung (Wertung.ofBool ueberArbeitgeber) else .nichtGeregelt

/-! ## Rang mehrerer Pfändungen (§ 300) -/

/-- **§ 300 Abs 2:** Der Zeitpunkt für den Rang eines Pfandrechts aus einem Zahlungsverbot (Tagesnummer): der Tag, an dem es an den Drittschuldner bzw. die anweisende Stelle gelangt ist (`Pfaendung294.bewirktAm294`, mit der Lesart zur Weiterleitung); kein solcher Zugang: `none`.
    * @key p300/abs2 -/
def rangzeit300 (l : Lesart294) (d : Drittschuldner294) (zs : List Zugang294) : Option Nat :=
  (bewirktAm294 l d zs).map (fun t => t.val.toTag)

/-- Fügt einen Zeitpunkt in eine aufsteigende Liste ohne Wiederholung ein. -/
def einfuegen300 (z : Nat) : List Nat → List Nat
  | [] => [z]
  | x :: xs => if z < x then z :: x :: xs else if z = x then x :: xs else x :: einfuegen300 z xs

/-- **§ 300 Abs 3 Satz 1:** Die Rangstufen: die Pfandrechte (Zeitpunkt, Forderung samt Nebengebühren in Cent) nach aufsteigendem Zeitpunkt; gleicher Zeitpunkt (gleichzeitige Besitznahme, Zahlungsverbote am nämlichen Tag) heißt gleicher Rang. Je Stufe die Beträge in der Reihenfolge der Eingabe.
    * @key p300/abs3/satz1 -/
def gruppen300 (ps : List (Nat × Nat)) : List (List Nat) :=
  (ps.foldr (fun p acc => einfuegen300 p.1 acc) []).map fun z => (ps.filter (fun p => p.1 == z)).map (·.2)

/-- **§ 300 Abs 1 bis 3 (je Rundung):** Die Zuteilung aus dem gepfändeten Anspruch (verfügbar, Cent) an die Pfandrechte, je Rangstufe (`gruppen300`): Der Zeitpunkt ist bei Papieren nach § 321 der Zeitpunkt der Verwahrung oder Anmerkung (Abs 1, Eingabe), sonst der Tag des Zugangs des Zahlungsverbots (Abs 2, etwa `rangzeit300`). Frühere Stufen gehen vor; bei Unzulänglichkeit wird eine Stufe nach Verhältnis berichtigt (Abs 3 Satz 2), gerechnet mit `Verteilung122.stufen124`.
    * @key p300/abs1
    * @key p300/abs3/satz2 -/
def zuteilung300 (r : Rundung125) (verfuegbar : Nat) (ps : List (Nat × Nat)) : List (List Nat) :=
  stufen124 r verfuegbar (gruppen300 ps)

/-! ## Sätze -/

/-- **§ 299 Abs 1 Satz 1 (Beispiele):** Fortlaufende Bezüge und Zinsen: erfasst. Andere Forderung: nach dem Wortlaut nicht geregelt; nach der Rechtsprechung die bei Zustellung entstandene erfasst, die spätere nicht; zusammen offen. Fortlaufende Bezüge nach RS0003967. -/
theorem erstreckung299_beispiele :
    erstreckung299 .fortlaufend = .besteht ∧ erstreckung299 .zinsen = .besteht ∧
    erstreckungNach299 .rechtsprechung (.andere true) = .ausgeschlossen ∧
    erstreckungNach299 .rechtsprechung (.andere false) = .besteht ∧
    erstreckungNach299 .wortlaut (.andere true) = .nichtGeregelt ∧
    erstreckung299 (.andere true) = .offen ∧ erstreckung299 (.andere false) = .offen ∧
    fortlaufend299 true .ja = .ja ∧ fortlaufend299 false .ja = .nein ∧ fortlaufend299 true .offen = .offen := by
  decide

/-- **§ 299 Abs 1 Satz 2 bis 4 (Grenzen):** Ende am 8. 12. 2025: Neubeginn am 8. 12. 2026 (Jahrestag) erstreckt; am 9. 12. 2026 offen; am 10. 12. 2026 nicht geregelt. Anderer Drittschuldner nicht geregelt; Karenz und neuerlich geltend zu machender Anspruch wie geregelt. Anderer Wesenskern: nach der Rechtsprechung ausgeschlossen, zusammen offen. Neubeginn vor dem Ende unmöglich. -/
theorem unterbrechung299_grenzen :
    unterbrechung299 true .ja (.unterbrochen (kt 2025 12 8) (kt 2026 12 8)) = some .besteht ∧
    unterbrechung299 true .ja (.unterbrochen (kt 2025 12 8) (kt 2026 12 9)) = some .offen ∧
    unterbrechung299 true .ja (.unterbrochen (kt 2025 12 8) (kt 2026 12 10)) = some .nichtGeregelt ∧
    unterbrechung299 false .ja (.unterbrochen (kt 2025 12 8) (kt 2026 1 10)) = some .nichtGeregelt ∧
    unterbrechung299 true .ja (.neuerlichGeltend (kt 2025 12 8) (kt 2026 1 10)) = some .besteht ∧
    unterbrechung299 false .ja .karenz = some .besteht ∧
    unterbrechungNach299 .rechtsprechung true .nein (.unterbrochen (kt 2025 12 8) (kt 2026 1 10)) = some .ausgeschlossen ∧
    unterbrechung299 true .nein (.unterbrochen (kt 2025 12 8) (kt 2026 1 10)) = some .offen ∧
    unterbrechung299 true .nein .aufrecht = some .offen ∧
    unterbrechung299 true .offen .aufrecht = some .offen ∧
    unterbrechung299 true .ja (.unterbrochen (kt 2025 12 8) (kt 2025 12 7)) = none := by
  decide

/-- **§ 299 Abs 1 und § 68 AbgEO (für alle Eingaben):** Aufrecht und bei Karenz erstrecken beide; nach einer Unterbrechung oder einem neuerlich
    geltend zu machenden Anspruch (ohne aufrechtes Verhältnis) mit einem Ende ab dem 1. Juli 2021 (`ersterTag299`, damit auch ab dem 1. Jänner 2006
    nach § 90a Abs 5 AbgEO) und einem Neubeginn nicht davor gibt `unterbrechungNach299` nach dem Wortlaut dasselbe wie
    `AbgEO.Forderungen.erstreckung`, samt den offenen Tagen. -/
theorem unterbrechung299_abgeo (s : Bool) (w : Wertung) (e n : KalenderTag) (h1 : e.val.toTag ≤ n.val.toTag)
    (h2 : ersterTag299.toTag ≤ e.val.toTag) :
    unterbrechungNach299 .wortlaut s w .aufrecht = some .besteht ∧
    AbgEO.Forderungen.erstreckung .aufrecht = some .besteht ∧
    unterbrechungNach299 .wortlaut s w .karenz = some .besteht ∧
    AbgEO.Forderungen.erstreckung .karenz = some .besteht ∧
    unterbrechungNach299 .wortlaut s w (.unterbrochen e n) =
      (AbgEO.Forderungen.erstreckung (.unterbrochen s e.val n.val)).map (fun
        | .besteht => Ausgang.besteht
        | .offen => Ausgang.offen
        | _ => Ausgang.nichtGeregelt) ∧
    unterbrechungNach299 .wortlaut s w (.neuerlichGeltend e n) =
      (AbgEO.Forderungen.erstreckung (.neuerlichGeltend s e.val n.val)).map (fun
        | .besteht => Ausgang.besteht
        | .offen => Ausgang.offen
        | _ => Ausgang.nichtGeregelt) := by
  have hn : ¬ n.val.toTag < e.val.toTag := by omega
  have h3 : ¬ e.val.toTag < ersterTag299.toTag := by omega
  have h4 : ¬ e.val.toTag < AbgEO.Forderungen.ersterTag161.toTag :=
    Nat.not_lt.2 (Nat.le_trans (show AbgEO.Forderungen.ersterTag161.toTag ≤ ersterTag299.toTag by decide) h2)
  have h : unterbrechungNach299 .wortlaut s w (.unterbrochen e n) =
      (AbgEO.Forderungen.erstreckung (.unterbrochen s e.val n.val)).map (fun
        | .besteht => Ausgang.besteht
        | .offen => Ausgang.offen
        | _ => Ausgang.nichtGeregelt) := by
    cases s
    · simp [unterbrechungNach299, AbgEO.Forderungen.erstreckung, AbgEO.Forderungen.nachUnterbrechung, hn, h3, h4, e.property, n.property]
    · simp only [unterbrechungNach299, hoechstensJahr299, AbgEO.Forderungen.erstreckung,
        AbgEO.Forderungen.nachUnterbrechung, hn, h3, h4, e.property, n.property, Bool.and_true, ite_false, ite_true, Bool.not_true,
        Bool.false_eq_true, Option.map]
      cases AbgEO.Forderungen.hoechstensEinJahr e.val n.val <;> rfl
  exact ⟨rfl, rfl, rfl, rfl, h, h⟩

example : unterbrechungNach299 .wortlaut true .ja (.unterbrochen (kt 2027 2 28) (kt 2028 3 1)) = some .offen := by
  decide

/-- **§ 502 Abs 1 Satz 2 EO:** Für ein Ende vor dem 1. Juli 2021 antwortet das Modul nicht, weder nach dem Wortlaut noch nach der Rechtsprechung;
    am 1. Juli 2021 schon. Auch ein Ende vor dem Jahr 2000, für das die Tageszählung nicht gilt, bekommt keine Antwort. -/
theorem unterbrechung299_vor_geltung :
    unterbrechung299 true .ja (.unterbrochen (kt 2021 6 30) (kt 2021 8 1)) = none ∧
    unterbrechung299 true .ja (.unterbrochen (kt 2021 7 1) (kt 2021 8 1)) = some .besteht ∧
    unterbrechungNach299 .wortlaut true .ja (.neuerlichGeltend (kt 1997 5 1) (kt 1999 5 1)) = none := by
  decide

/-- **§ 299 Abs 2 bis 4 (Beispiele):** Diensteinkommen: Erhöhung, Amt, Ruhestand und Wiederübersteigen erfasst; andere fortlaufende Bezüge nur Erhöhung und Wiederübersteigen. Abs 3: später über dem unpfändbaren Betrag begründet (auch wenn er bei Zustellung genau erreicht war), bei genau erreichtem späterem Betrag nicht. Abs 4: Pfandrecht bleibt bei Betriebsübergang; Weiterleitung beim Konzernwechsel; Beachtung ab dem Tag der Weiterleitung. -/
theorem aenderung299_beispiele :
    aenderung299 .dienst .ruhestand = .besteht ∧ aenderung299 .dienst .wiederUeber = .besteht ∧
    aenderung299 .dienst .andere = .nichtGeregelt ∧
    aenderung299 .andererFortlaufend .erhoehung = .besteht ∧ aenderung299 .andererFortlaufend .ruhestand = .nichtGeregelt ∧
    aenderung299 .andere .erhoehung = .nichtGeregelt ∧
    begruendung299 true 120000 100000 130000 = .besteht ∧ begruendung299 true 120000 100000 110000 = .nichtGeregelt ∧
    begruendung299 true 120000 125000 130000 = .nichtGeregelt ∧
    begruendung299 true 120000 120000 130000 = .besteht ∧ begruendung299 true 120000 100000 120000 = .nichtGeregelt ∧ begruendung299 false 120000 100000 130000 = .nichtGeregelt ∧
    bestand299 .betriebsuebergang = .besteht ∧ bestand299 .gesamtrechtsnachfolge = .besteht ∧
    bestand299 .anderer = .nichtGeregelt ∧
    weiterleitung299 .konzern = .besteht ∧ weiterleitung299 .betriebsuebergang = .nichtGeregelt ∧
    verstaendigung299 true = .besteht ∧ verstaendigung299 false = .nichtGeregelt ∧
    beachtung299 (some (kt 2026 12 8)) (kt 2026 12 7) = .nichtGeregelt ∧
    beachtung299 (some (kt 2026 12 8)) (kt 2026 12 8) = .besteht ∧
    beachtung299 none (kt 2026 12 8) = .nichtGeregelt := by
  decide

/-- **§ 299a Abs 4 (für alle Eingaben):** Für die BUAG-Leistungen gilt keine Erstreckung und keine Pflicht nach Abs 1 bis 3, und Abs 2 sperrt keinen anderen Weg der Exekution, bei jedem Wert der anderen Eingaben. -/
theorem buag299a_ausnahme (z a u : Bool) (p : Pflicht299a) (w : Weg299a) :
    erstreckung299a z .buag = .ausgeschlossen ∧ pflicht299a z .buag p = .ausgeschlossen ∧
    exekution299a .buag a u = .nichtGeregelt ∧ schuldbefreiend299a .buag w = .nichtGeregelt := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- **§ 299a (Beispiele):** Nach Zustellung an den Arbeitgeber erstreckt sich das Zahlungsverbot auf den Teil gegen den Dritten; Verständigung, Zahlung an den Arbeitgeber und Zusammenrechnung sind Pflicht, außer bei gewählter Direktzahlung; schuldbefreiend an den Arbeitgeber oder selbst bei Direktzahlung. Während des Arbeitsverhältnisses nur über den Arbeitgeber. -/
theorem pflicht299a_beispiele :
    erstreckung299a true .anderer = .besteht ∧ erstreckung299a false .anderer = .nichtGeregelt ∧
    pflicht299a true .anderer .verstaendigung = .besteht ∧
    pflicht299a true .anderer (.zahlungAnArbeitgeber false) = .besteht ∧
    pflicht299a true .anderer (.zahlungAnArbeitgeber true) = .nichtGeregelt ∧
    pflicht299a true .anderer .zusammenrechnung = .besteht ∧
    pflicht299a false .anderer .verstaendigung = .nichtGeregelt ∧
    schuldbefreiend299a .anderer .anArbeitgeber = .besteht ∧
    schuldbefreiend299a .anderer (.selbst true) = .besteht ∧
    schuldbefreiend299a .anderer (.selbst false) = .nichtGeregelt ∧
    schuldbefreiend299a .anderer .anders = .nichtGeregelt ∧
    exekution299a .anderer true true = .nichtGeregelt ∧ exekution299a .anderer true false = .ausgeschlossen ∧
    exekution299a .anderer false false = .nichtGeregelt ∧
    beachtung299 (some (kt 2026 12 1)) (kt 2026 12 2) = .besteht := by
  decide

/-- **§ 300 Abs 3 Satz 2 (für alle Eingaben und jede Rundung):** Die Summe der Zuteilungen ist höchstens der verfügbare Betrag, und keine Zuteilung übersteigt ihre Forderung. -/
theorem zuteilung300_hoechstens (r : Rundung125) (v : Nat) (ps : List (Nat × Nat)) :
    ((zuteilung300 r v ps).map List.sum).sum ≤ v ∧
    ∀ p ∈ (zuteilung300 r v ps).zip (gruppen300 ps), ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 := by
  refine ⟨?_, (Verteilung122.stufen124_je r v _).2⟩
  have := (Verteilung122.stufen124_erhaltung r v (gruppen300 ps)).1
  unfold zuteilung300
  omega

/-- **§ 300 (Beispiele):** Verfügbar 1 000 Euro. A am 10. 12. (700 Euro), B am 11. 12. (500 Euro): A 700, B 300. Am selben Tag: nach Verhältnis 7 zu 5 (583,33 und 416,66 Euro abgerundet; mit Rest an den Ersten 583,34). Reicht der Betrag, voll. Rang aus dem Zugang des Zahlungsverbots. -/
theorem zuteilung300_beispiele :
    zuteilung300 .abwaerts 100000 [(11, 50000), (10, 70000)] = [[70000], [30000]] ∧
    zuteilung300 .abwaerts 100000 [(10, 70000), (10, 50000)] = [[58333, 41666]] ∧
    zuteilung300 .restAnErsten 100000 [(10, 70000), (10, 50000)] = [[58334, 41666]] ∧
    zuteilung300 .abwaerts 200000 [(10, 70000), (10, 50000), (12, 10000)] = [[70000, 50000], [10000]] ∧
    rangzeit300 .nurZustellung .privat [⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] = some (kt 2026 12 7).val.toTag := by
  decide

/-- **§ 300 und § 69 AbgEO (für alle Beträge):** Zwei Pfandrechte am selben Tag: `zuteilung300` mit Abrundung teilt wie `AbgEO.Forderungen.zuteilung`. -/
theorem zuteilung300_abgeo (v t a b : Nat) :
    zuteilung300 .abwaerts v [(t, a), (t, b)] =
      [[AbgEO.Forderungen.zuteilung v ⟨0, t, a⟩ [⟨1, t, b⟩], AbgEO.Forderungen.zuteilung v ⟨1, t, b⟩ [⟨0, t, a⟩]]] := by
  simp [zuteilung300, gruppen300, einfuegen300, stufen124, Verteilung122.tilgungNach125,
    AbgEO.Forderungen.zuteilung, AbgEO.Forderungen.summe]
  have e : b + a = a + b := Nat.add_comm b a
  by_cases h : a + b ≤ v
  · simp [h, e]
  · simp [h, e, Nat.mul_comm]

end AustrianLawLean.EO.Umfang299
