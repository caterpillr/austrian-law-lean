import AustrianLawLean.EO.Verteilung209
import AustrianLawLean.EO.Edikt167
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Wirkung102
import AustrianLawLean.ABGB.Kuratel
import AustrianLawLean.ZPO.Streitgenossenschaft
import AustrianLawLean.EO.Fristart78

/-!
# Verteilungsbeschluss, Widerspruch und Rekurs (§§ 229 bis 234 EO)

Was der Meistbotsverteilungsbeschluss ausweist und wem er zuzustellen ist (§ 229), was für einen Pfandgläubiger unbekannten Aufenthalts gilt (§ 230), wann ein Widerspruch auf den Rechtsweg zu verweisen ist und was dann geschieht (§ 231), wer über die Widerspruchsklage entscheidet und für wen das Urteil wirkt (§ 232), was das Urteil enthält (§ 233) und wer den Verteilungsbeschluss mit Rekurs anfechten kann (§ 234). Die Beträge des Beschlusses rechnet `Verteilung209.verteilung214`; Verweisung, Ausweisfrist und Ausführung sind gleich lautend mit § 128 und laufen über `Einstellung128`; die Rekursbefugnis baut auf dem Widerspruchsrecht nach § 213 (`Verteilung209.widerspruch213`) und die Rekursfrist auf `Rekurs65` auf.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 229 (`NOR40237106`), § 230 (`NOR40233747`), § 231 (`NOR40237107`), § 232 (`NOR40234106`), § 233 (`NOR40237108`), § 234 (`NOR40234108`).

Zitate:
* **§ 229 EO:**
  * § 229 Abs 1 Satz 1: „Im Verteilungsbeschluss ist zunächst der gesamte Betrag der Verteilungsmasse auszuweisen.“
  * § 229 Abs 1 Satz 2: „Sodann sind die an die einzelnen Berechtigten abzuführenden oder für sie zu erlegenden Barbeträge, die vom Ersteher in Anrechnung auf das Meistbot übernommenen Lasten und Schulden samt Nebengebühren und die den übernommenen Lasten und Schulden entsprechenden Deckungsbeträge ziffernmäßig, nach der Rangordnung der hiedurch zu befriedigenden oder sicherzustellenden Rechte und Ansprüche aufzuführen.“
  * § 229 Abs 2: „Im Verteilungsbeschluss ist ferner anzugeben, wie die Zinsen fruchtbringend angelegter Beträge zu verwenden sind, wie mit frei werdenden Beträgen zu verfahren ist, welche Sicherheit bei barer Berichtigung von Forderungen unter auflösender Bedingung zu leisten ist, welche Berechtigte, mit welchem Betrag und in welcher Reihenfolge sie auf Ersatz im Sinne des § 222 Anspruch haben, und welcher Betrag der Masse zu Gunsten des Verpflichteten erübrigt.“
  * § 229 Abs 3: „Der Verteilungsbeschluss ist allen zur Tagsatzung geladenen Personen zuzustellen.“
* **§ 230 EO:**
  * § 230 Abs 1 Satz 1: „Ist der Gläubiger einer auf der Liegenschaft pfandrechtlich sichergestellten Forderung unbekannten Aufenthalts, so ist für ihn ein Abwesenheitskurator nach § 277 ABGB zu bestellen.“
  * § 230 Abs 1 Satz 2: „Der auf diese Forderung entfallende Betrag kann nicht durch Übernahme der Schuld durch den Ersteher beglichen werden, sondern nur durch Barzahlung.“
  * § 230 Abs 1 Satz 3: „Gibt der Kurator nicht binnen fünf Jahren ab Rechtskraft des Meistbotverteilungsbeschlusses den Gläubiger oder dessen Rechtsnachfolger dem Gericht bekannt, so ist der Betrag in einer Nachtragsverteilung an die Gläubiger zu verteilen.“
  * § 230 Abs 2 Satz 1: „Die Bestellung des Kurators obliegt dem Exekutionsgericht.“
  * § 230 Abs 2 Satz 2: „Das Verfahren richtet sich nach den Bestimmungen dieses Bundesgesetzes.“
  * § 230 Abs 2 Satz 3: „§ 174 Abs. 1 zweiter Satz und Abs. 2 sind anzuwenden.“
  * § 230 Abs 2 Satz 4: „Die Kosten des Kurators hat zunächst der betreibende Gläubiger zu tragen, unbeschadet seines Ersatzanspruchs nach § 74.“
  * § 230 Abs 3: „Die Daten über die Bestellung eines Kurators nach Abs. 1 sind in der Ediktsdatei zu löschen, sobald der Kurator rechtskräftig seines Amtes enthoben wurde oder der Beschluss über die Nachtragsverteilung in Rechtskraft erwachsen ist oder die Kuratel sonst erloschen ist.“
* **§ 231 EO:**
  * § 231 Abs 1 Satz 1: „Wenn die Entscheidung über einen bei der Verteilungstagsatzung erhobenen Widerspruch von der Ermittlung und Feststellung streitiger Tatumstände abhängt, so ist die Erledigung des Widerspruches im Verteilungsbeschluss auf den Rechtsweg zu verweisen; sonst ist über den Widerspruch sogleich im Verteilungsbeschluss zu entscheiden.“
  * § 231 Abs 1 Satz 2: „Ansprüche, gegen welche sich ein auf den Rechtsweg verwiesener Widerspruch richtet, sind im Verteilungsbeschluss vorläufig so zu behandeln, als ob sie hinsichtlich des geforderten Betrages und der behaupteten Rangordnung unbestritten wären.“
  * § 231 Abs 2 Satz 1: „Wer infolge Widerspruches auf den Rechtsweg verwiesen ist, muss sich binnen einem Monat nach Zustellung des Verteilungsbeschlusses darüber ausweisen, dass er das zur Erledigung des Widerspruches notwendige Streitverfahren bereits anhängig gemacht habe, widrigens der Verteilungsbeschluss auf Antrag eines jeden durch den Widerspruch betroffenen Berechtigten ohne Rücksicht auf den Widerspruch ausgeführt wird.“
  * § 231 Abs 2 Satz 2: „Dies ist im Verteilungsbeschluss bekanntzugeben.“
  * § 231 Abs 3: „Die vorstehenden Bestimmungen sind sinngemäß anzuwenden, wenn die Erledigung des Widerspruches die Einleitung des Verfahrens bei der zuständigen Verwaltungsbehörde erheischt.“
  * § 231 Abs 4: „Die Befugnis desjenigen, der Widerspruch erhoben hat, gegen Personen, die auf Grund des Verteilungsbeschlusses Befriedigung erlangt haben, sein besseres Recht im Wege der Klage geltend zu machen, wird weder durch die Versäumung der für die Erhebung der Klage bestimmten Frist, noch durch die Ausführung des Verteilungsbeschlusses verwirkt.“
* **§ 232 EO:**
  * § 232 Abs 1 Satz 1: „Zur Entscheidung über die auf den Rechtsweg verwiesenen Widersprüche ist das Exekutionsgericht zuständig.“
  * § 232 Abs 1 Satz 2: „Die in Ansehung desselben Anspruches von mehreren Personen erhobenen Widersprüche können von diesen als Streitgenossen in einer gemeinschaftlichen Klage geltend gemacht werden.“
  * § 232 Abs 2: „Das Urteil, welches in dem Prozess über einen bei der Verteilungstagsatzung erhobenen Widerspruch erfließt, ist für und gegen sämtliche beteiligte Gläubiger und Berechtigte, sowie für und gegen den Verpflichteten (§ 14 der ZPO) wirksam.“
* **§ 233 EO:**
  * § 233 Abs 1: „In dem Urteil, durch welches einem erhobenen Widerspruche stattgegeben wird, ist, auch ohne ein darauf gerichtetes Begehren, auf Grund des Verteilungsbeschlusses und der Akten des Verteilungsverfahrens zu bestimmen, welchem Gläubiger und in welchem Betrage der streitige Teil der Masse auszuzahlen sei.“
  * § 233 Abs 2 Satz 1: „Stehen solcher Bestimmung nach Ermessen des Gerichtes erhebliche Schwierigkeiten entgegen, so ist im Urteil ein neuerliches Verteilungsverfahren anzuordnen und nach Rechtskraft des Urteils von amtswegen einzuleiten.“
  * § 233 Abs 2 Satz 2: „Diese neuerliche Verteilung hat sich auf den durch den Widerspruch betroffenen Teil der Masse zu beschränken.“
  * § 233 Abs 2 Satz 3: „Die durch Barzahlung, Schuldübernahme oder Deckungserlag aus dem Versteigerungserlös bereits befriedigten Beteiligten sind diesem neuen Verfahren nicht beizuziehen.“
* **§ 234 EO:**
  * § 234 Abs 1: „Zur Anfechtung des Verteilungsbeschlusses mittels Rekurs sind der Verpflichtete und die zur Verteilungstagsatzung erschienenen Berechtigten nur im Umfange des ihnen gemäß § 213 zustehenden Widerspruchsrechtes befugt.“
  * § 234 Abs 2: „Die Bestimmungen des § 233 sind auch auf die Entscheidung über den Rekurs anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 229 (30 Treffer; nur die ersten zehn gespeichert und gelesen), § 230 (0 Treffer), § 231 (52 Treffer; nur die ersten zehn gespeichert und gelesen), § 232 (7 Treffer), § 233 (7 Treffer), § 234 (42 Treffer; nur die ersten zehn gespeichert und gelesen). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: OLG Wien (RW0001123).

Frühere Fassungen: Die Fassungen bis 30. 6. 2021 (§ 229 `NOR40009597`, § 231 `NOR40009600`, § 232 `NOR40009601`, § 233 `NOR40009602`, § 234 `NOR40009603`, je in Kraft ab 1. 10. 2000; § 230 `NOR40163866`, in Kraft ab 12. 8. 2014) lauten bis auf die Rechtschreibung wie die geltenden; § 230 Abs 1 Satz 1 verwies auf ‚§ 270 ABGB‘ statt auf § 277 ABGB. Die Paragraphenzahlen der §§ 229 bis 234 sind durch BGBl. I Nr. 86/2021 nicht geändert. Vor BGBl. I Nr. 59/2000 (Fassung `NOR12021152`, 1. 8. 1989 bis 30. 9. 2000) endete § 229 Abs 1 mit dem Halbsatz ‚mit der Bemerkung aufzuführen, inwieweit die Ansprüche der Berechtigten an Capital und Nebengebüren getilgt sind‘. Den ‚Revisionsrekurs nach § 239 Abs 3 EO‘ der Fassung `NOR12021162` (1. 8. 1989 bis 30. 9. 2000) nennt RS0003203. Den Halbsatz über die Tilgung betreffen RS0112647 und RS0003287.

Rechtssätze im Wortlaut:
* § 229, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Welche Sicherheit (§ 229 Abs 2) geeignet ist; nicht modelliert (`angabe229` fragt nur, ob die Sicherheit anzugeben ist).
* § 229 und § 231, OGH **RS0003256** (`ECLI:AT:OGH0002:1983:RS0003256`, 3Ob17/83; 3Ob163/83; 3Ob11/88; 3Ob26/88 (3Ob27/88); 3Ob41/89; 3Ob187/05d; 3Ob283/05x; 3Ob258/08z; 3Ob83/10t; 3Ob3/20t; 8Ob130/23k; 2024-05-22): »Streitige Tatsachen dürfen im Verteilungsbeschluss auch dann nicht festgestellt werden, wenn sie sich und damit die Gründe des Widerspruchs mit den Mitteln des Exekutionsverfahrens klären ließen, also die zur Entscheidung hinreichenden Beweise in der Verteilungstagsatzung aufgenommen werden könnten.« Einordnung: Deckt sich mit § 231 Abs 1 Satz 1 (streitige Tatumstände: Verweisung, auch wenn Beweise in der Tagsatzung aufgenommen werden könnten); in der Wertung von `verweisung231`.
* § 229, OGH **RS0003845** (`ECLI:AT:OGH0002:1972:RS0003845`, 6Ob131/71; 1Ob96/72; 1Ob753/76; 6Ob582/77; 3Ob131/85; 4Ob1506/89; 6Ob508/93; 4Ob2328/96y; 7Ob2368/96b; 7Ob315/98v; 7Ob2/99s; 2Ob299/99f; 6Ob26/00t; 7Ob261/00h; 6Ob280/00w; 8Ob48/00t; 1Ob112/01d; 1Ob201/01t; 17Ob4/22w; 2022-03-25): »1.) Die zwangsweise Geldabnahme iS des § 261 EO oder die aus Anlass einer Pfändung geleistete Zahlung des Verpflichteten ist nicht nach § 30 Abs 1 Z 1 KO anfechtbar. 2.) Die bloße Erwerbung eines exekutiven Pfandrechtes oder Befriedigungsrechtes zur Hereinbringung einer Geldforderung ist eine inkongruente Deckung iS des § 30 Abs 1 Z 1 KO. 3.) Die Zuweisung auf Grund eines Verteilungsbeschlusses ist der Zahlung des Verpflichteten gleichzuhalten. Sie ist dann nicht nach § 30 Abs 1 Z 1 KO anfechtbar, wenn der Verteilungsbeschluss vor Eintritt der Rechtswirkungen der Konkurseröffnung gefasst wurde und in der Folge rechtskräftig geworden ist; in diesem Fall gilt die Zahlung auf Grund des in Rechtskraft erwachsenen Verteilungsbeschlusses als mit der Fassung des Verteilungsbeschlusses geleistet.« Einordnung: Anfechtung nach der KO; nicht modelliert.
* § 229 und § 234, OGH **RS0003834** (`ECLI:AT:OGH0002:1983:RS0003834`, 3Ob151/82; 3Ob94/87; 3Ob117/88 (3Ob118/88); 3Ob58/93 (3Ob59-62/93); 3Ob278/07i; 8Ob43/19k; 2019-05-24): »Der Erfolg eines Rekurses kommt jenen Beteiligten, die den Verteilungsbeschluss nicht angefochten haben, nicht zugute.« Einordnung: Ergänzt § 234 Abs 2 mit § 233 (siehe Spannungen); gerechnet in `teilhabeNach233`.
* § 229, OGH **RS0003260** (`ECLI:AT:OGH0002:1976:RS0003260`, 3Ob126/76; 3Ob46/95; 8Ob112/07i; 3Ob63/10a; 3Ob23/18f; 2018-06-27): »Beim Verteilungsbeschluss ist grundsätzlich maßgeblich die Sachlage im Zeitpunkt des Schlusses der mündlichen Verhandlung über die Verteilung des Meistbotes in erster Instanz; falls zur Verteilungstagsatzung niemand erschienen ist, kommt es auf die Sachlage im Zeitpunkt an, zu dem die Tagsatzung hätte stattfinden sollen.« Einordnung: Maßgeblicher Zeitpunkt des Beschlusses; nicht modelliert.
* § 229 und § 234, OGH **RS0112647** (`ECLI:AT:OGH0002:1999:RS0112647`, 3Ob139/98g; 3Ob279/00a; 3Ob143/13w; 3Ob14/17f; 2017-03-29): »Die Rechtskraftwirkung des Verteilungsbeschlusses erstreckt sich nur auf die Verteilung der Masse (§ 215 EO), nicht aber auf den Ausspruch nach § 229 Abs 1 letzter Halbsatz EO über die Tilgung der Ansprüche. Ein materiell unrichtiger Ausspruch über die Höhe der unberichtigt gebliebenen Restforderungen ist also für ein späteres Verteilungsverfahren nicht präjudiziell. Ein dabei unterlaufener Fehler reicht nicht aus, ein Widerspruchs- bzw Rekursrecht nach den §§ 213, 234 EO zu begründen (RPflE 1974/76). Daraus folgt auch, dass ein beim Ausspruch allenfalls nach § 229 Abs 1 EO unterlaufener Verstoß gegen zwingende Rechtsvorschriften oder gegen die allgemeinen Verteilungsgrundsätze der §§ 216, 217 EO nicht mit Rekurs geltend gemacht werden kann. Das Interesse an der Behebung solcher Fehler des Ausspruchs nach § 229 Abs 1 EO ist deshalb zu verneinen, weil mangels Rechtskraftwirkung auch in einem späteren Zwangsversteigerungsverfahren bzw im Konkurs über das Vermögen des Verpflichteten geltend gemacht werden kann, dass die verbliebene Kapitalforderung des Hypothekargläubigers tatsächlich geringer ist, als dies im Meistbotsverteilungsbeschluss ausgesprochen wurde.« Einordnung: Frühere Fassung: betrifft den ‚Ausspruch nach § 229 Abs 1 letzter Halbsatz EO über die Tilgung‘, den nur § 229 Abs 1 in der Fassung `NOR12021152` (1. 8. 1989 bis 30. 9. 2000) verlangte (‚mit der Bemerkung aufzuführen, inwieweit die Ansprüche der Berechtigten an Capital und Nebengebüren getilgt sind‘); seit BGBl. I Nr. 59/2000 fehlt der Halbsatz. Keine Sicht des geltenden Rechts; `angabe229 .tilgung` ist ‚nicht geregelt‘.
* § 229, OGH **RS0003839** (`ECLI:AT:OGH0002:1983:RS0003839`, 3Ob57/83; 5Ob142/13p; 2014-01-21): »Der Umstand, dass eine Wiederversteigerung in Betracht kommt, stellt kein Hindernis für die Verteilungstagsatzung dar. Die Verteilung ist also davon unabhängig, ob zur Zeit der Erlassung des Verteilungsbeschlusses die vom Ersteher zu entrichtenden Beträge schon erlegt sind oder nicht. Ob die Meistbotszinsen höher oder niedriger sind, spielt gleichfalls keine Rolle.« Einordnung: Verteilung unabhängig von einer möglichen Wiederversteigerung; nicht modelliert.
* § 229, OGH **RS0003287** (`ECLI:AT:OGH0002:1973:RS0003287`, 3Ob217/73; 3Ob62/75 (3Ob69/75); 5Ob790/80; 6Ob161/06d; 2006-08-31): »Die Rechtskraftwirkung eines Verteilungsbeschlusses erstreckt sich nur auf die Verteilung der Masse (§ 215 EO), nicht aber auch auf die damit verbundenen Aussprüche über den Rechtsbestand der berücksichtigten und der unberichtigt gebliebenen Ansprüche (§ 229 Abs 1 EO; siehe hiezu Kornitzer, Studien zum Meistbotsverteilungsverfahren S 39, Heller-Berger-Stix S 1579).« Einordnung: Frühere Fassung (§ 229 Abs 1 in der Fassung `NOR12021152`, 1. 8. 1989 bis 30. 9. 2000, mit dem Halbsatz über die Tilgung), wie bei RS0112647; keine Sicht des geltenden Rechts.
* § 229, OGH **RS0002930** (`ECLI:AT:OGH0002:1984:RS0002930`, 3Ob11/84; 8Ob618/84; 3Ob4/05t; 2005-04-27): »Ansprüche, die durch Übernahme ohne Anrechnung auf das Meistbot zu berücksichtigen sind, haben im Verteilungsbeschluss nicht aufzuscheinen. Die Übernahme von Lasten ohne Anrechnung auf das Meistbot ergibt sich nicht aus dem Verteilungsbeschluss, sondern aus den Versteigerungsbedingungen.« Einordnung: Ergänzt § 229 Abs 1 (siehe Spannungen); gerechnet in `angabeNach229`.
* § 229, OGH **RS0119553** (`ECLI:AT:OGH0002:2004:RS0119553`, 1Ob298/03k; 2004-11-23): »Zur Rechtslage vor der EO-Novelle 2000: Ging aus dem Inhalt des Meistbotsverteilungsbeschlusses nicht hervor, dass eine Last in Anrechnung auf das Meistbot zu übernehmen ist, sei es wegen Barzahlung, sei es, weil darauf kein Meistbotsrest entfällt, konnte sie gelöscht werden. Auch wenn das Recht im Verteilungsbeschluss zu Unrecht nicht berücksichtigt wurde, stand dies der Löschung nicht entgegen. Der Berechtigte hätte sich dagegen durch Rekurs gegen den Verteilungsbeschluss wehren müssen.« Einordnung: Frühere Fassung: ausdrücklich ‚Zur Rechtslage vor der EO-Novelle 2000‘ (Löschung nicht übernommener Lasten); keine Sicht des geltenden Rechts, nicht modelliert.
* § 231, OGH **RS0003322** (`ECLI:AT:OGH0002:1933:RS0003322`, 3Ob480/33; 8Ob130/23k; 2024-05-22): »Es besteht keine gesetzliche Bestimmung, welche den Gegner, gegen dessen Ansprüche im Meistbotsverteilungsverfahren Widerspruch erhoben wurde, verpflichtet, alle Einwendungen gegen den Widerspruch bei sonstigem Ausschluß schon im Verteilungsverfahren vorzubringen.« Einordnung: Einwendungen des Gegners im Prozess; nicht modelliert.
* § 231, OGH **RS0003318** (`ECLI:AT:OGH0002:1990:RS0003318`, 8Ob17/89; 3Ob40/01f; 8Ob87/05k; 8Ob130/23k; 2024-05-22): »Hat das Konkursgericht eine durch außergerichtliche Veräußerung entstandene Sondermasse zu verteilen, so ist dabei die Erledigung eines Widerspruches gemäß § 231 Abs 1 EO nur dann auf den Rechtsweg zu verweisen, wenn die Entscheidung von der Ermittlung und Feststellung streitiger Tatumstände abhängt.« Einordnung: Deckt sich mit § 231 Abs 1 Satz 1 (Sondermasse im Konkurs); gerechnet in `verweisung231`.
* § 231, OGH **RS0112770** (`ECLI:AT:OGH0002:1999:RS0112770`, 3Ob266/99k; 3Ob224/01i; 3Ob121/01t; 3Ob134/02f; 3Ob52/20y; 2020-10-06): »1. Es bedarf keiner besonderen beschlussmäßigen Erledigung der gegen eine Zuschlagserteilung erhobenen Widersprüche. Vielmehr ist der Zuschlag entweder zu erteilen oder zu versagen, je nachdem, ob nach der Überzeugung des Exekutionsgerichts keiner oder zumindest einer der Widerspruchsgründe erfüllt ist. 2. Ohne eine besondere Beschlussfassung kann sich die Frage nach einer gesonderten Anfechtung der Entscheidung über erhobene Widersprüche nicht mehr stellen. Wird über Widerspruchsgründe überflüssigerweise mit besonderem Beschluss abgesprochen, so ist eine solche Entscheidung dennoch nicht gesondert anfechtbar, weil eine unlösbare Komplementärbeziehung zwischen der Bejahung beziehungsweise Verneinung geltend gemachter Widerspruchsgründe einerseits und der Versagung beziehungsweise Erteilung des Zuschlags andererseits besteht, setzt doch eine solche Entscheidung entweder die Bejahung zumindest eines Widerspruchsgrunds oder die Verneinung aller solchen Gründe voraus, was im Rechtsmittelverfahren gegen die Versagung beziehungsweise Erteilung des Zuschlags jeweils überprüfbar ist. 3. Der Beschluss über die Abweisung des Widerspruchs der erstbetreibenden Partei ist aufgrund deren erfolgreichen Rekurses gegen die Zuschlagserteilung ersatzlos aufheben und das gegen die Abweisung des Widerspruchs gesondert erhobene Rechtsmittel zurückzuweisen.« Einordnung: Anderer Inhalt: betrifft Widersprüche gegen die Zuschlagserteilung (§§ 183 ff), nicht den Widerspruch bei der Verteilung; nicht modelliert.
* § 231, OGH **RS0003359** (`ECLI:AT:OGH0002:1976:RS0003359`, 3Ob126/76; 3Ob163/83; 3Ob11/88; 3Ob54/88; 6Ob186/19z; 2019-12-19): »Die Verweisung auf den Rechtsweg darf nur erfolgen, wenn die Entscheidung über den Widerspruch von der Feststellung des in der Verteilungstagsatzung behaupteten und strittig gebliebenen Sachverhaltes abhängt, nicht aber, wenn bloße Rechtsfragen zu klären sind.« Einordnung: Deckt sich mit § 231 Abs 1 Satz 1 (bloße Rechtsfragen: keine Verweisung); in der Wertung von `verweisung231`.
* § 231, OGH **RS0003160** (`ECLI:AT:OGH0002:1980:RS0003160`, 5Ob530/80 (5Ob553/80); 5Ob790/80; 7Ob774/82; 10Ob434/97i; 6Ob54/06v; 6Ob161/06d; 6Ob186/19z; 2019-12-19): »Im Meistbotsverteilungsbeschluss wird über das auf Zuweisung eines bestimmten Betrages aus der Verteilungsmasse gerichtete Begehren entschieden, die Bereicherungsklage enthält hingegen das Begehren, den durch Zuweisung eines Betrages aus der Verteilungsmasse Bereicherten zur Herausgabe dieses Betrages an den Kläger zu verurteilen.« Einordnung: Verhältnis zur Bereicherungsklage; nicht modelliert (§ 231 Abs 4 nur als Verwirkung in `verwirkung231`).
* § 231, OGH **RS0019816** (`ECLI:AT:OGH0002:1966:RS0019816`, 8Ob114/66; 5Ob790/80; 8Ob664/88; 3Ob238/97i; 10Ob434/97i; 3Ob86/03y; 6Ob161/06d; 6Ob186/19z; 2019-12-19): »Zulässigkeit der Bereicherungsklage des bei der Meistbotverteilung Verkürzten aus einem in einer Widerspruchsentscheidung nicht entschiedenen Grund. (Wie Judikat Nummer 220).« Einordnung: Bereicherungsklage des Verkürzten; nicht modelliert wie RS0003160.
* § 231, OGH **RS0003315** (`ECLI:AT:OGH0002:1926:RS0003315`, 1Ob583/26; 1Ob144/73; 3Ob82/74; 3Ob145/99s; 3Ob14/17f; 2017-03-29): »Ausübung des Anfechtungsrechtes durch Erhebung des Widerspruches bei der Meistbotsverteilung. Frist zur Einbringung der Anfechtungsklage.« Einordnung: Anfechtungsklage; nicht modelliert.
* § 231, OGH **RS0003198** (`ECLI:AT:OGH0002:1988:RS0003198`, 3Ob122/88; 3Ob1090/90 (3Ob1091/90); 3Ob14/17f; 2017-03-29): »Die Frage der Legitimation zum Widerspruch ist vom Exekutionsrichter abschließend zu prüfen und kann im nach § 231 EO eingeleiteten Prozess nicht neuerlich aufgerollt werden.« Einordnung: Legitimation zum Widerspruch prüft abschließend der Exekutionsrichter; nicht modelliert.
* § 231, OGH **RS0131337** (`ECLI:AT:OGH0002:2017:RS0131337`, 3Ob14/17f; 2017-03-29): »Der sogenannte Anfechtungswiderspruch ist eine selbständige Form der Ausübung des Anfechtungsrechts auch nach der IO. Dessen Geltendmachung durch Erhebung eines solchen Widerspruchs iSd § 213 Abs 1 EO steht dem Insolvenzverwalter sowohl in der Meistbotsverteilungstagsatzung als auch in der Tagsatzung zur Verteilung nach der freihändigen Verwertung nach § 120 IO offen. Es handelt sich dabei um eine angriffsweise Rechtswahrung, weshalb der Widerspruch innerhalb der Präklusivfrist des § 43 Abs 2 IO erhoben werden muss. Im Fall der Verweisung auf den streitigen Rechtsweg nach § 231 Abs 1 EO hat die Fristwahrung nur dann Bestand, wenn die Widerspruchsklage innerhalb der Monatsfrist des § 231 Abs 2 EO anhängig gemacht wurde. Bei Versäumung der Monatsfrist ist der Anfechtungsanspruch nicht erloschen, solange die Frist des § 43 Abs 2 IO noch offen ist.« Einordnung: Anfechtungswiderspruch nach der IO; die Monatsfrist des § 231 Abs 2 in `ausweisfristEnde231`, das Weitere nicht modelliert.
* § 232, OGH **RS0131159** (`ECLI:AT:OGH0002:2016:RS0131159`, 3Ob167/16d; 3Ob14/17f; 2017-03-29): »Nach der ausdrücklichen Anordnung in § 232 Abs 2 EO wirkt das Urteil im Verfahren über die Widerspruchsklage für und gegen sämtliche beteiligte Gläubiger und Berechtigte. Es handelt sich um eine einheitliche Streitpartei „kraft gesetzlicher Vorschrift“.« Einordnung: Ergänzt § 232 Abs 2 (siehe Spannungen); gerechnet in `einheitlichNach232` (`einheitlich232_sichten`).
* § 232, OGH **RS0003372** (`ECLI:AT:OGH0002:1968:RS0003372`, 3Ob6/68; 3Ob69/06b; 3Ob14/17f; 2017-03-29): »Gemäß § 232 Abs 2 EO ist das Urteil, das über eine Widerspruchsklage ergeht, für und gegen sämtliche beteiligte Gläubiger und Berechtigte sowie den Verpflichteten wirksam. Der durch die Stattgebung der Klage frei gewordene Betrag aus der Verteilungsmasse ist den nachfolgenden Berechtigten nach ihrer Priorität zuzuweisen, ohne Rücksicht darauf, ob sie geklagt haben oder nicht.« Einordnung: Deckt sich mit § 232 Abs 2 und § 233 Abs 1; gerechnet in `zuweisung233` und `teilhabeNach233`.
* § 232, OGH **RS0003421** (`ECLI:AT:OGH0002:1986:RS0003421`, 3Ob108/86 (3Ob109/86); 1986-12-10): »Der an die Stelle des Vorerben tretende Masseverwalter ist zur Widerspruchsklage nach § 232 EO aktiv legitimiert, wenn ein Teil des Meistbots zugunsten des Nacherben frei werden kann, da ihm das Recht auf die Erträgnisse dieses Teiles des Meistbotes zusteht.« Einordnung: Aktivlegitimation des Masseverwalters; nicht modelliert.
* § 232, OGH **RS0003419** (`ECLI:AT:OGH0002:1986:RS0003419`, 3Ob108/86 (3Ob109/86); 1986-12-10): »Der Rechtsgrund, der Gegenstand einer Löschungsklage nach § 61 Abs 1 GBG sein kann, kann auch mit Widerspruchsklage nach § 232 EO geltend gemacht werden.« Einordnung: Löschungsgrund als Widerspruchsgrund; nicht modelliert.
* § 232, OGH **RS0003425** (`ECLI:AT:OGH0002:1985:RS0003425`, 3Ob30/85 (3Ob37/85); 1985-06-12): »Verbindung von dem Revisionsgericht getrennt vorgelegten Rechtssachen (Klage des Sachwalters und des Ausgleichsschuldners) zur Vermeidung der erweiterten Rechtskraftwirkung des § 232 Abs 2 EO.« Einordnung: Verbindung von Rechtssachen; nicht modelliert.
* § 232 und § 233, OGH **RS0003417** (`ECLI:AT:OGH0002:1981:RS0003417`, 3Ob9/81; 1981-04-22): »Keine Streitanhängigkeit zwischen Klage auf Leistung (Zahlung) und Widerspruchsklage, da das Urteil im Widerspruchsprozeß nicht über die Leistung (Vorfrage!) mit Rechtskraftwirkung abspricht, weil hier Gegenstand des Rechtsstreites nur der Teilnahmeanspruch des Beklagten an der Meistbotverteilung sein kann und der Widerspruchsprozeß auf die Prüfung der strittig gebliebenen im Widerspruch vorgetragenen Tatsachen beschränkt bleibt.« Einordnung: Gegenstand des Widerspruchsprozesses; nicht modelliert.
* § 232 und § 233, OGH **RS0003312** (`ECLI:AT:OGH0002:1956:RS0003312`, 3Ob610/56; 1956-12-19): »Es sind die den Widerspruch erhebenden Interessenten, niemals aber derjenige, gegen dessen Anmeldung der Widerspruch erhoben wird, auf den Rechtsweg zu verweisen. Von dieser Regel wird vom Gesetz auch dann keine Ausnahme statuiert, wenn eine im Rahmen einer Kautionshypothek noch nicht liquide oder aufschiebend bedingte Fordung angemeldet und durch einen Widerspruch bestritten wird.« Einordnung: Ergänzt § 231 (siehe Spannungen); gerechnet in `verwiesenNach231`.
* § 233, OLG Wien **RW0001123** (`ECLI:AT:OLG0009:2024:RW0001123`, 16R111/24x; 2024-12-06): »§ 233 Abs 1 ZPO; § 439 Z 3 EO Eine wegen einer anderen titulierten Forderung anhängige Anfechtungsklage gegen dasselbe Belastungs- und Veräußerungsverbot bewirkt keine Streitanhängigkeit.« Einordnung: Anderer Inhalt: betrifft § 233 Abs 1 ZPO und § 439 EO, nicht § 233 EO; nicht modelliert.
* § 233 und § 234, OGH **RS0123424** (`ECLI:AT:OGH0002:2008:RS0123424`, 3Ob278/07i; 2008-04-10): »Im Fall einer Stattgebung des Rekurses gegen den Verteilungsbeschluss hat das Rekursgericht im Umfang der Anfechtung - selbst ohne ein darauf gerichtetes Rekursbegehren - aufgrund der Akten des Verteilungsverfahrens zu bestimmen, welchem Gläubiger und in welchem Betrag der streitige Teil des Meistbots zuzuweisen und auszuzahlen ist.« Einordnung: Deckt sich mit § 234 Abs 2 und § 233 Abs 1 (‚auch ohne ein darauf gerichtetes Begehren‘); gerechnet in `rekursentscheidung234`.
* § 233, OGH **RS0003432** (`ECLI:AT:OGH0002:1990:RS0003432`, 3Ob1090/90 (3Ob1091/90); 1990-12-19): »Im Urteil nach § 233 Abs1 EO ist die Entscheidung über den Widerspruch selbst mit Berufung und Revision anfechtbar, die hievon zu trennende, einen eigenen Entscheidungsgegenstand bildende neuerliche Verteilung der Masse jedoch nur mit Rekurs und Revisionsrekurs.« Einordnung: Rechtsmittel gegen das Urteil nach § 233; nicht modelliert.
* § 233, OGH **RS0003428** (`ECLI:AT:OGH0002:1988:RS0003428`, 3Ob122/88; 1988-11-16): »Bei der Nachtragsverteilung ist auch auf Widersprüche gegen die Forderung des siegreichen Widerspruchsklägers Bedacht zu nehmen.« Einordnung: Widersprüche bei der Nachtragsverteilung; nicht modelliert.
* § 233, OGH **RS0003431** (`ECLI:AT:OGH0002:1976:RS0003431`, 3Ob126/76; 1976-11-09): »In einem Widerspruch gegen die Berücksichtigung einer Forderung, die richtig nicht als unbedingte, sondern als auflösend bedingte Forderung zu behandeln wäre, liegt auch der Widerspruch dagegen, daß diese Forderung nicht als bedingte behandelt wurde. Ergibt sich, daß die Forderung deren Berücksichtigugn mit Widerspruch bekämpft wird, zwar nicht erloschen aber weiterhin im Verteilungsverfahren als auflösend bedingt hätte behandelt werden müssen, so ist dem Widerspruch teilweise stattzugeben und über den bestrittenen Anspruch gem § 233 Abs 1 EO iS der Verteilungsgrundsätze des § 220 EO zu entscheiden.« Einordnung: Teilweise Stattgebung bei bedingter Forderung; nicht modelliert.
* § 234, OGH **RS0003095** (`ECLI:AT:OGH0002:1952:RS0003095`, 2Ob434/52; 3Ob298/55; 3Ob451/59; 3Ob338/60; 3Ob101/64; 3Ob10/66; 3Ob65/67; 3Ob40/69; 3Ob68/69; 3Ob122/70; 3Ob145/70; 3Ob26/71; 3Ob90/72; 3Ob42/72; 3Ob217/73; 3Ob190/73; 3Ob189/75; 3Ob60/77; 3Ob63/83; 3Ob51/84; 3Ob7/84; 3Ob129/84; 3Ob99/88; 3Ob121/88; 3Ob78/91; 3Ob11/95; 3Ob195/97s; 3Ob162/02y; 3Ob255/07g; 8Ob51/24v; 2024-08-26): »Wenn die Anfechtung des Meistbotsverteilungsbeschlusses auf eine Gesetzwidrigkeit oder einem Verstoß gegen die allgemeinen Verteilungsgrundsätze der §§ 216, 217 EO gestützt wird, dann sind entgegen dem Wortlaut des § 234 Abs 1 EO auch diejenigen Beteiligten zum Rekurse legitimiert, die in der Verteilungstagsatzung keinen Widerspruch erhoben haben oder nicht anwesend waren.« Einordnung: Gegen den Wortlaut des § 234 Abs 1 (siehe Spannungen); gerechnet in `rekursNach234`.
* § 234, OGH **RS0003096** (`ECLI:AT:OGH0002:1975:RS0003096`, 3Ob189/75; 3Ob84/77; 3Ob72/80; 3Ob19/81; 3Ob67/83; 3Ob145/83; 3Ob7/84; 3Ob13/85; 3Ob46/86; 3Ob115/86; 3Ob113/87; 3Ob119/88 (3Ob120/88); 3Ob12/89; 3Ob11/95; 3Ob15/97w; 8Ob271/00m; 3Ob254/00z; 3Ob289/01y; 3Ob79/02t; 3Ob210/03h; 3Ob52/22a; 2022-04-28): »Die zur Bescheinigung der angemeldeten Forderung gemäß § 210 EO erforderlichen Urkunden hat der Gläubiger spätestens bei der Verteilungstagsatzung vorzulegen. Die Nichtbeachtung dieser zwingenden Formvorschrift kann ein Berechtigter trotz Unterlassung des Widerspruches mit Rekurs bekämpfen.« Einordnung: Fall der Gesetzwidrigkeit wie RS0003095; gerechnet in `rekursNach234` (Tatsache ‚gesetzwidrig‘).
* § 234, OGH **RS0003444** (`ECLI:AT:OGH0002:1957:RS0003444`, 2Ob223/57; 3Ob127/67; 3Ob87/82; 3Ob58/93 (3Ob59-62/93); 8Ob43/19k; 2019-05-24): »Der Erfolg des von einem Gläubiger im Meistbotsverteilungsverfahren erhobenen Rekurses kommt nur dem anfechtenden Gläubiger zugute, nicht aber auch anderen Gläubigern, die die Anfechtung unterlassen haben.« Einordnung: Wie RS0003834 (siehe Spannungen); gerechnet in `teilhabeNach233`.
* § 234, OGH **RS0003433** (`ECLI:AT:OGH0002:1990:RS0003433`, 3Ob127/90; 3Ob2/95 (3Ob3/95, 3Ob1006/95); 3Ob25/06g; 6Ob191/07t; 8Ob104/18d; 2018-11-26): »Auch wenn das Erstgericht unter Verletzung der Vorschrift des § 236 Abs 1 EO das Meistbot schon vor Eintritt der Rechtskraft des Verteilungsbeschlusses aufgefolgt hat, kann dieser von der Rechtsmittelinstanz noch abgeändert werden.« Einordnung: Betrifft die Ausfolgung vor Rechtskraft (§ 236 Abs 1); hier nicht modelliert.
* § 234, OGH **RS0003454** (`ECLI:AT:OGH0002:1983:RS0003454`, 3Ob85/83; 3Ob17/88; 7Ob37/08d; 3Ob25/09m; 3Ob102/09k; 2009-06-23): »Wurde der Überbau nach den Versteigerungsbedingungen und dem Versteigerungsedikt mitversteigert, erwirbt auch in diesem Falle der Ersteher durch den Zuschlag das Eigentum auch am Überbau.« Einordnung: Anderer Inhalt: Eigentum am mitversteigerten Überbau; nicht modelliert.
* § 234, OGH **RS0003203** (`ECLI:AT:OGH0002:1972:RS0003203`, 3Ob90/72; 3Ob217/73; 3Ob189/75; 3Ob60/77; 3Ob41/82; 3Ob128/83; 3Ob189/83; 3Ob111/84; 3Ob94/87; 3Ob139/98g; 3Ob254/99w; 8Ob271/00m; 3Ob260/01h; 3Ob258/08z; 2008-12-17): »Ein Rechtsschutzinteresse an der Erhebung eines Rekurses gegen einen Meistbotsverteilungsbeschluß hat nach § 234 Abs 1 (§ 213 Abs 1) EO grundsätzlich nur der Benachteiligte. Eine Benachteiligung ist dann anzunehmen, wenn der Rekurswerber bei Ausfall des bestrittenen Rechtes ganz oder teilweise zum Zuge kommen könnte (§§ 213 Abs 1, 234 Abs 1 EO, Neumann-Lichtblau S 1597). Dies gilt auch für den Revisionsrekurs nach § 239 Abs 3 EO (Neumann-Lichtblau 4. Aufl S 1602).« Einordnung: Schränkt § 234 Abs 1 ein (siehe Spannungen); gerechnet in `rekursNach234`. Der Satz zum ‚Revisionsrekurs nach § 239 Abs 3 EO‘ betrifft eine frühere Fassung (§ 239 Abs 3 in der Fassung `NOR12021162`, 1. 8. 1989 bis 30. 9. 2000, aufgehoben durch BGBl. I Nr. 59/2000).
* § 234, OGH **RS0003468** (`ECLI:AT:OGH0002:1983:RS0003468`, 3Ob85/83; 8Ob651/84; 2Ob242/05k; 5Ob278/07d; 2008-02-19): »War der Grundeigentümer im Zeitpunkt der Versteigerung der Liegenschaft aus irgendeinem Grund auch schon Eigentümer des Überbaus geworden, dann ist davon auszugehen, dass das am Superädifikat begründete Pfandrecht so wie bisher (bei getrenntem Eigentum) aufrecht bleibt und das Superädifikat zumindest zugunsten dieses Pfandgläubigers seine bisherige rechtliche Selbstständigkeit beibehielt. Der verschiedentlich im Schrifttum vertretenen "gegenteiligen" Position wird nicht gefolgt.« Einordnung: Anderer Inhalt: Pfandrecht am Superädifikat bei Vereinigung mit dem Grundeigentum; nicht modelliert.

## Spannungen

### Ohne Anrechnung übernommene Lasten nicht im Verteilungsbeschluss
**Art:** Ergänzung

**Wortlaut:** § 229 Abs 1 Satz 2 EO (`NOR40237106`): „Sodann sind die an die einzelnen Berechtigten abzuführenden oder für sie zu erlegenden Barbeträge, die vom Ersteher in Anrechnung auf das Meistbot übernommenen Lasten und Schulden samt Nebengebühren und die den übernommenen Lasten und Schulden entsprechenden Deckungsbeträge ziffernmäßig, nach der Rangordnung der hiedurch zu befriedigenden oder sicherzustellenden Rechte und Ansprüche aufzuführen.“

**Rechtsprechung:** OGH RS0002930, 3Ob11/84, zuletzt 3Ob4/05t, 2005-04-27: »Ansprüche, die durch Übernahme ohne Anrechnung auf das Meistbot zu berücksichtigen sind, haben im Verteilungsbeschluss nicht aufzuscheinen. Die Übernahme von Lasten ohne Anrechnung auf das Meistbot ergibt sich nicht aus dem Verteilungsbeschluss, sondern aus den Versteigerungsbedingungen.«

**Modell:** `angabeNach229` gibt für ohne Anrechnung übernommene Lasten nach dem Wortlaut ‚nicht geregelt‘ (ohne ‚nur‘ kein Umkehrschluss), nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`angabe229_beispiele`).

### Nur der Widersprechende wird auf den Rechtsweg verwiesen
**Art:** Ergänzung

**Wortlaut:** § 231 Abs 1 Satz 1 EO (`NOR40237107`): „Wenn die Entscheidung über einen bei der Verteilungstagsatzung erhobenen Widerspruch von der Ermittlung und Feststellung streitiger Tatumstände abhängt, so ist die Erledigung des Widerspruches im Verteilungsbeschluss auf den Rechtsweg zu verweisen; sonst ist über den Widerspruch sogleich im Verteilungsbeschluss zu entscheiden.“

**Rechtsprechung:** OGH RS0003312, 3Ob610/56, 1956-12-19: »Es sind die den Widerspruch erhebenden Interessenten, niemals aber derjenige, gegen dessen Anmeldung der Widerspruch erhoben wird, auf den Rechtsweg zu verweisen.«

**Modell:** `verwiesenNach231` gibt nach dem Wortlaut für beide Seiten ‚nicht geregelt‘, nach der Rechtsprechung für den Widersprechenden `besteht`, für den Anmelder `ausgeschlossen`; zusammen je `offen` (`verweisung231_beispiele`).

### Einheitliche Streitpartei kraft gesetzlicher Vorschrift
**Art:** Ergänzung

**Wortlaut:** § 232 Abs 2 EO (`NOR40234106`): „Das Urteil, welches in dem Prozess über einen bei der Verteilungstagsatzung erhobenen Widerspruch erfließt, ist für und gegen sämtliche beteiligte Gläubiger und Berechtigte, sowie für und gegen den Verpflichteten (§ 14 der ZPO) wirksam.“

**Rechtsprechung:** OGH RS0131159, 3Ob167/16d, zuletzt 3Ob14/17f, 2017-03-29: »Nach der ausdrücklichen Anordnung in § 232 Abs 2 EO wirkt das Urteil im Verfahren über die Widerspruchsklage für und gegen sämtliche beteiligte Gläubiger und Berechtigte. Es handelt sich um eine einheitliche Streitpartei „kraft gesetzlicher Vorschrift“.«

**Modell:** `einheitlichNach232` gibt nach dem Wortlaut `offen` (der Klammerverweis auf § 14 ZPO sagt nicht, ob die Streitpartei kraft Gesetzes einheitlich ist), nach der Rechtsprechung `ja`; `wirkungAufAndererNach232` daher nach dem Wortlaut `offen`, nach der Rechtsprechung für den säumigen Streitgenossen `besteht`; zusammen `offen` (`einheitlich232_sichten`).

### Erfolg des Rekurses nur für den Anfechtenden
**Art:** Ergänzung

**Wortlaut:** § 234 Abs 2 EO (`NOR40234108`): „Die Bestimmungen des § 233 sind auch auf die Entscheidung über den Rekurs anzuwenden.“ § 233 Abs 1 EO (`NOR40237108`): „… zu bestimmen, welchem Gläubiger und in welchem Betrage der streitige Teil der Masse auszuzahlen sei.“

**Rechtsprechung:** OGH RS0003834, 3Ob151/82, zuletzt 8Ob43/19k, 2019-05-24: »Der Erfolg eines Rekurses kommt jenen Beteiligten, die den Verteilungsbeschluss nicht angefochten haben, nicht zugute.« Ebenso OGH RS0003444, zuletzt 8Ob43/19k, 2019-05-24.

**Modell:** `teilhabeNach233` gibt beim Urteil jedem nachfolgenden Berechtigten `besteht` (§ 232 Abs 2, OGH RS0003372); beim Rekurs dem nicht Anfechtenden nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`bestimmung233_beispiele`).

### Rekurs ohne Widerspruch bei Gesetzwidrigkeit
**Art:** Höchstgericht

**Wortlaut:** § 234 Abs 1 EO (`NOR40234108`): „Zur Anfechtung des Verteilungsbeschlusses mittels Rekurs sind der Verpflichtete und die zur Verteilungstagsatzung erschienenen Berechtigten nur im Umfange des ihnen gemäß § 213 zustehenden Widerspruchsrechtes befugt.“

**Rechtsprechung:** OGH RS0003095, 2Ob434/52, zuletzt 8Ob51/24v, 2024-08-26: »Wenn die Anfechtung des Meistbotsverteilungsbeschlusses auf eine Gesetzwidrigkeit oder einem Verstoß gegen die allgemeinen Verteilungsgrundsätze der §§ 216, 217 EO gestützt wird, dann sind entgegen dem Wortlaut des § 234 Abs 1 EO auch diejenigen Beteiligten zum Rekurse legitimiert, die in der Verteilungstagsatzung keinen Widerspruch erhoben haben oder nicht anwesend waren.«

**Modell:** `rekursNach234` gibt einem nicht erschienenen Berechtigten nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung bei Gesetzwidrigkeit `besteht` (wenn benachteiligt); zusammen `offen` (`rekurs234_beispiele`). Wer erschienen ist, aber nach § 213 kein Widerspruchsrecht hat, ist nach dem Wortlaut wegen ‚nur‘ ausgeschlossen, nach der Rechtsprechung bei Gesetzwidrigkeit befugt.

### Rekurs nur für den Benachteiligten
**Art:** Einschränkung

**Wortlaut:** § 234 Abs 1 EO (`NOR40234108`): „Zur Anfechtung des Verteilungsbeschlusses mittels Rekurs sind der Verpflichtete und die zur Verteilungstagsatzung erschienenen Berechtigten nur im Umfange des ihnen gemäß § 213 zustehenden Widerspruchsrechtes befugt.“

**Rechtsprechung:** OGH RS0003203, 3Ob90/72, zuletzt 3Ob258/08z, 2008-12-17: »Ein Rechtsschutzinteresse an der Erhebung eines Rekurses gegen einen Meistbotsverteilungsbeschluß hat nach § 234 Abs 1 (§ 213 Abs 1) EO grundsätzlich nur der Benachteiligte. Eine Benachteiligung ist dann anzunehmen, wenn der Rekurswerber bei Ausfall des bestrittenen Rechtes ganz oder teilweise zum Zuge kommen könnte (§§ 213 Abs 1, 234 Abs 1 EO, Neumann-Lichtblau S 1597).«

**Modell:** `rekursNach234` setzt nach der Rechtsprechung für jede Befugnis die Benachteiligung voraus (Wertung, notwendige Bedingung); ohne sie nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen`, zusammen `offen` (`rekurs234_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Abwesenheitskurator nach § 277 ABGB‘ (§ 230 Abs 1 Satz 1):** Ob nur die Art des Kurators oder auch die Voraussetzungen des § 277 Abs 1 ABGB gemeint sind, ist Lesart (`Lesart230`); die Lesarten weichen ab, wenn ein anderer Vertreter möglich ist (`kurator230_lesarten`).
* **‚binnen fünf Jahren‘ (§ 230 Abs 1 Satz 3) und ‚binnen einem Monat‘ (§ 231 Abs 2 Satz 1):** Ob ein Ende an einem freien Tag verschoben wird, sagen die Absätze nicht selbst; die Bekanntgabe und der Ausweis sind Handlungen gegenüber dem Gericht im laufenden Verfahren, § 126 Abs 2 ZPO gilt über § 78 Abs 1 EO (Verfahrensfristen, `Fristart78.ende78`, wie in `Einstellung128.ausweisfristEnde128`) (`nachtrag230_feiertag`, `ausfuehrung231_feiertag`). Die in `Saeumnis55a` angeführten Entscheidungen des LG Feldkirch (RFE0000023: prozessuale Notfrist) sind Gerichte zweiter Instanz und hier nicht als Sicht gerechnet.
* **‚im Umfange des … zustehenden Widerspruchsrechtes‘ (§ 234 Abs 1):** Ob das Recht genügt oder der Widerspruch auch erhoben sein muss, ist Lesart (`Lesart234`); RS0003095 setzt mit ‚entgegen dem Wortlaut‘ die zweite voraus. Die Lesarten weichen nur ohne erhobenen Widerspruch ab (`rekurs234_lesarten`).
* **‚nach Ermessen des Gerichtes erhebliche Schwierigkeiten‘ (§ 233 Abs 2 Satz 1):** Wertung; ohne sie ist zuzuweisen, mit ihr neu zu verteilen (`bestimmung233_beispiele`).

## Befunde

Das Modul `Verteilungsbeschluss229` bildet §§ 229 bis 234 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Beträge des Beschlusses (`beschluss229_hoechstens`):** Für alle Eingaben weist der Beschluss genau die eingegebene Masse aus; Zuweisungen und der dem Verpflichteten erübrigende Betrag übersteigen sie nie, nach Einverständnis sind sie genau die Masse (aus `Verteilung209.verteilung214_hoechstens`).
* **§ 231 Abs 1 mit § 128 Abs 2 und Abs 4 Satz 1 (`verweisung231_wie_128`):** Für alle Widersprüche und Wertungen: Wo `Einstellung128.rechtsweg128` (§ 128 Abs 2, notwendige Bedingung) ausschließt, bleibt die Verweisung in der Zwangsverwaltung ausgeschlossen; sonst rechnet `rechtswegNach128` über § 128 Abs 4 Satz 1 wie § 231 Abs 1 (`verweisung231`): mit streitigen Tatsachen `besteht`, offen `offen`.
* **Neuverteilung des streitigen Teils (`zuweisung233_hoechstens`):** Für alle Eingaben verteilt `zuweisung233` mit dem Rest nie mehr als den betroffenen Teil der Masse (§ 233 Abs 2 Satz 2), aus `Verteilung122.stufen124_erhaltung`.
* **§ 234 und § 213 (`rekurs234_wie_213`, `rekurs234_lesarten`):** Für alle Eingaben: ohne Widerspruchsrecht nach § 213 kein Rekurs nach dem Wortlaut; die Lesarten weichen nur ohne erhobenen Widerspruch ab.
* **§ 230 Abs 3 und § 174 Abs 3 (`kurator230_verfahren`):** Ist nur der Meistbotsverteilungsbeschluss rechtskräftig, löscht § 174 Abs 3 die Daten, § 230 Abs 3 erst nach der Nachtragsverteilung.
* **Fristen an Feiertagen (`nachtrag230_feiertag`, `ausfuehrung231_feiertag`, `rekursfrist234_feiertag`):** Rechtskraft am 8. 12. 2021: die fünf Jahre enden am Feiertag 8. 12. 2026, verschoben auf den 9. 12.; Zustellung am 26. 11. 2026: die Monatsfrist endet am Samstag 26. 12., verschoben auf den 28. 12.; Rekurs nach Zustellung am 11. oder 12. 12. 2026: bis 28. 12.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann nicht‘, ‚sind … nicht beizuziehen‘, ‚wird weder … verwirkt‘ = `ausgeschlossen`; ‚nur im Umfange‘ = außerhalb des Umfangs `ausgeschlossen`; ‚können‘ = Befugnis (`besteht`); Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Ladung, Anlage von Beträgen, Rechtskraft, Bekanntgabe, Ausweis, Antrag, Erscheinen, Widerspruch, Anfechtung, Befriedigung, Gesetzwidrigkeit sind Tatsachen; streitige Tatumstände, Schwierigkeiten, Benachteiligung, anderer Vertreter und Gefährdung sind Wertungen; das Widerspruchsrecht nach § 213 ist Eingabe (Ausgang).
* Tage als `KalenderTag`; Monats- und Jahresfristen über `Grundlagen.Datum.plusMonate` und `plusJahre` mit Verschiebung nach § 126 Abs 2 ZPO (`Fristart78.ende78`), die Rekursfrist über `Rekurs65.rekursfristEnde65`.
* Unmögliche Eingaben ergeben `none` nur dort, wo `Verteilung209.verteilung214` sie so nennt (`beschluss229`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verteilungsbeschluss229`. Erster Lauf: 97 Mutanten, 80 gültig, 71 getötet, 9 überlebt, 17 ungültig (Fehler in einer Definition). Danach Fälle in `kurator230_verfahren` (Enthebung bei Namhaftmachung eines anderen Vertreters) und `rekurs234_beispiele` (Lesart `Lesart234.erhoben` mit und ohne Widerspruch). Zweiter, voller Lauf: 97 Mutanten, 80 gültig, 74 getötet, 6 überlebt, 17 ungültig. Von den sechs Überlebenden sind fünf gleichwertig (der sechste, `einheitlich232` mit fester Beschaffenheit, ist nach dem Review durch die Sichten in `einheitlichNach232` ersetzt, siehe Nachlauf):

* `angabe229`, `verwiesen231` und `teilhabe233` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `nachtrag230` mit ‚<‘ statt ‚≤‘ beim Tag der Bekanntgabe: ist die Bekanntgabe am Tag selbst, rechnen beide Zweige mit demselben Tag.
* `rekurs234` mit verneinter Gesetzwidrigkeit in der Sicht des Wortlauts: diese Sicht liest die Tatsache nicht.

Nachlauf nach dem Review (neue Definition `rechtswegNach128` für § 128 Abs 4 Satz 1 mit § 231 Abs 1), nur `--def rechtswegNach128`: 3 Mutanten, 1 gültig, 1 getötet, 0 überlebt, 2 ungültig. Dazu drei Handmutanten (Kopien außerhalb des Repos): Zweig ‚ausgeschlossen‘ auf `verweisung231`, streitige Tatsachen auf ‚nicht geregelt‘, `.anderes` auf `besteht`; alle drei getötet von `verweisung231_wie_128`.

Nachlauf nach dem Review zu § 232 Abs 2 (Sichten statt fester Wertung), `--def einheitlichNach232 --def wirkungAufAndererNach232 --def wirkungAufAnderen232`: 9 Mutanten, 8 gültig, 5 getötet, 3 überlebt, 1 ungültig. Die drei Überlebenden in `wirkungAufAnderen232` (Säumnis je Sicht verneint, Sichten vertauscht) sind gleichwertig: der Wortlaut gibt für jede Säumnis `offen`, `beide5b` daher für alle Eingaben `offen` (`einheitlich232_sichten`).

## Nicht modelliert

* @nicht-modelliert p230/abs2/satz2: Der Verweis auf ‚die Bestimmungen dieses Bundesgesetzes‘ für das Verfahren der Kuratorbestellung nennt keine eigene Rechtsfolge; die einzelnen Bestimmungen sind in ihren Modulen gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 229, 230, 231, 232, 233, 234 EO, OGH RS0002930, RS0003312, RS0131159, RS0003834, RS0003095, RS0003203 | `beschluss229_hoechstens`, `einheitlich232_sichten`, `verweisung231_wie_128`, `zuweisung233_hoechstens`, `rekurs234_wie_213`, `rekurs234_lesarten`, `kurator230_lesarten`, `nachtrag230_feiertag`, `ausfuehrung231_feiertag`, `rekursfrist234_feiertag`

namespace AustrianLawLean.EO.Verteilungsbeschluss229

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)
open AustrianLawLean.EO.Einstellung128 (Person128 Widerspruch128)
open AustrianLawLean.EO.Verteilung122 (Rundung125)
open AustrianLawLean.EO.Rang215 (Ordnung216)
open AustrianLawLean.EO.Wirkung102 (Gericht105)

/-! ## Verteilungsbeschluss (§ 229) -/

/-- Was der Verteilungsbeschluss angeben könnte (§ 229 Abs 1 und 2). -/
inductive Angabe229 where
  /-- Den gesamten Betrag der Verteilungsmasse (Abs 1 Satz 1). -/
  | masse
  /-- Die an die Berechtigten abzuführenden oder für sie zu erlegenden Barbeträge (Abs 1 Satz 2). -/
  | barbetrag
  /-- Die vom Ersteher in Anrechnung auf das Meistbot übernommenen Lasten und Schulden samt Nebengebühren (Abs 1 Satz 2). -/
  | uebernommen
  /-- Die den übernommenen Lasten und Schulden entsprechenden Deckungsbeträge (Abs 1 Satz 2). -/
  | deckung
  /-- Lasten, die der Ersteher ohne Anrechnung auf das Meistbot übernimmt. -/
  | ohneAnrechnung
  /-- Wie die Zinsen fruchtbringend angelegter Beträge zu verwenden sind; das Feld sagt, ob Beträge angelegt werden (Abs 2). -/
  | zinsen (angelegt : Bool)
  /-- Wie mit frei werdenden Beträgen zu verfahren ist; das Feld sagt, ob Beträge frei werden können (Abs 2). -/
  | freiWerdend (moeglich : Bool)
  /-- Welche Sicherheit zu leisten ist; das Feld sagt, ob eine auflösend bedingte Forderung bar berichtigt wird (Abs 2). -/
  | sicherheit (bedingtBar : Bool)
  /-- Wer mit welchem Betrag und in welcher Reihenfolge Ersatz nach § 222 beansprucht; das Feld sagt, ob ein solcher Anspruch besteht (Abs 2). -/
  | ersatz222 (anspruch : Bool)
  /-- Welcher Betrag der Masse zu Gunsten des Verpflichteten erübrigt (Abs 2). -/
  | erubrigt
  /-- Ein Ausspruch, inwieweit die Ansprüche getilgt sind (nur in der Fassung bis 30. 9. 2000). -/
  | tilgung
  deriving DecidableEq, Repr

/-- **§ 229 Abs 1 und 2 (je Sicht):** Ist das im Verteilungsbeschluss anzugeben? Masse, Barbeträge, in Anrechnung übernommene Lasten und Deckungsbeträge sowie der Betrag, der dem Verpflichteten erübrigt: `besteht`. Zinsen angelegter Beträge, frei werdende Beträge, die Sicherheit bei barer Berichtigung auflösend bedingter Forderungen und der Ersatz nach § 222: `besteht`, wenn der Fall vorliegt (Tatsache), sonst ‚nicht geregelt‘. Lasten, die ohne Anrechnung übernommen werden, nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** haben sie im Verteilungsbeschluss nicht aufzuscheinen (OGH RS0002930: `ausgeschlossen`). Einen Ausspruch über die Tilgung verlangte nur die Fassung vor BGBl. I Nr. 59/2000; die geltende sagt dazu nichts.
    * @key p229/abs1/satz1
    * @key p229/abs1/satz2
    * @key p229/abs2 -/
def angabeNach229 (s : Sicht5b) : Angabe229 → Ausgang
  | .masse | .barbetrag | .uebernommen | .deckung | .erubrigt => .besteht
  | .ohneAnrechnung => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | .zinsen f | .freiWerdend f | .sicherheit f | .ersatz222 f => if f then .besteht else .nichtGeregelt
  | .tilgung => .nichtGeregelt

/-- **§ 229 Abs 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p229/abs1/satz2 -/
def angabe229 (a : Angabe229) : Ausgang :=
  beide5b (angabeNach229 .wortlaut a) (angabeNach229 .rechtsprechung a)

/-- Die Beträge des Verteilungsbeschlusses in Cent (§ 229 Abs 1 und Abs 2 letzter Fall). -/
structure Beschluss229 where
  /-- Der gesamte Betrag der Verteilungsmasse. -/
  masse : Nat
  /-- Die Zuweisungen je Rangstufe, nach der Rangordnung. -/
  zuweisungen : List (List Nat)
  /-- Der Betrag, der zu Gunsten des Verpflichteten erübrigt. -/
  erubrigt : Nat
  deriving DecidableEq, Repr

/-- **§ 229 Abs 1 und Abs 2 letzter Fall mit § 214 Abs 2:** Welche Beträge weist der Verteilungsbeschluss aus? ‚zunächst der gesamte Betrag der Verteilungsmasse‘, ‚sodann … ziffernmäßig, nach der Rangordnung‘ die Zuweisungen und zuletzt, ‚welcher Betrag der Masse zu Gunsten des Verpflichteten erübrigt‘. Die Zuweisungen rechnet `Verteilung209.verteilung214` (nach Einverständnis oder nach §§ 216 bis 218); was sie unmöglich nennt, ist auch hier `none`.
    * @key p229/abs1/satz1
    * @key p229/abs1/satz2
    * @key p229/abs2 -/
def beschluss229 (einig : Bool) (vereinbart : List (List Nat) × Nat) (r : Rundung125) (masse : Nat) (o : Ordnung216) :
    Option Beschluss229 :=
  (Verteilung209.verteilung214 einig vereinbart r masse o).map fun v => ⟨masse, v.1, v.2⟩

/-- **§ 229 Abs 3:** Ist der Verteilungsbeschluss der Person zuzustellen? ‚allen zur Tagsatzung geladenen Personen‘ (Tatsache, wer zu laden war: `Verteilung209.ladung209`): `besteht`; anderen sagt Abs 3 nichts.
    * @key p229/abs3 -/
def zustellung229 (geladen : Bool) : Ausgang :=
  if geladen then .besteht else .nichtGeregelt

/-! ## Gläubiger unbekannten Aufenthalts (§ 230) -/

/-- Wie ‚ein Abwesenheitskurator nach § 277 ABGB‘ zu lesen ist (§ 230 Abs 1 Satz 1; Lesart, keine Voreinstellung). -/
inductive Lesart230 where
  /-- § 277 ABGB nennt nur die Art des Kurators; zu bestellen ist er schon, wenn der Gläubiger unbekannten Aufenthalts ist. -/
  | art
  /-- Auch die Voraussetzungen des § 277 Abs 1 ABGB müssen vorliegen (kein anderer Vertreter, Gefährdung der Interessen). -/
  | voraussetzungen
  deriving DecidableEq, Repr

/-- **§ 230 Abs 1 Satz 1 (je Lesart):** Ist für den Gläubiger ein Abwesenheitskurator zu bestellen? Für den Gläubiger einer auf der Liegenschaft pfandrechtlich sichergestellten Forderung unbekannten Aufenthalts (Tatsachen): nach der Lesart `Lesart230.art` `besteht`; nach `Lesart230.voraussetzungen` wie § 277 Abs 1 Z 3 ABGB (`ABGB.Kuratel.kuratorAbs1` mit dem Grund ‚abwesend‘: kein anderer Vertreter möglich und Interessen gefährdet, Wertungen). Für andere Gläubiger sagt Satz 1 nichts.
    * @key p230/abs1/satz1 -/
def kurator230 (l : Lesart230) (pfandrechtlich unbekannterAufenthalt : Bool) (andererVertreter gefaehrdet : Wertung) : Ausgang :=
  if pfandrechtlich && unbekannterAufenthalt then
    match l with
    | .art => .besteht
    | .voraussetzungen => folgeWenn (ABGB.Kuratel.kuratorAbs1 (some .abwesend) andererVertreter gefaehrdet)
  else .nichtGeregelt

/-- Wie der auf die Forderung entfallende Betrag beglichen werden könnte (§ 230 Abs 1 Satz 2). -/
inductive Berichtigung230 where
  /-- Durch Übernahme der Schuld durch den Ersteher. -/
  | uebernahme
  /-- Durch Barzahlung. -/
  | barzahlung
  deriving DecidableEq, Repr

/-- **§ 230 Abs 1 Satz 2:** Ist der auf die Forderung des Gläubigers unbekannten Aufenthalts entfallende Betrag so zu begleichen? ‚kann nicht durch Übernahme der Schuld durch den Ersteher beglichen werden‘: `ausgeschlossen`; ‚sondern nur durch Barzahlung‘: `besteht`. Für andere Forderungen sagt Satz 2 nichts.
    * @key p230/abs1/satz2 -/
def berichtigung230 (unbekannterAufenthalt : Bool) : Berichtigung230 → Ausgang
  | .uebernahme => if unbekannterAufenthalt then .ausgeschlossen else .nichtGeregelt
  | .barzahlung => if unbekannterAufenthalt then .besteht else .nichtGeregelt

/-- **§ 230 Abs 1 Satz 3 (Fristende):** Bis wann muss der Kurator den Gläubiger oder dessen Rechtsnachfolger bekannt geben? ‚binnen fünf Jahren ab Rechtskraft des Meistbotverteilungsbeschlusses‘ (Jahre nach `Grundlagen.Datum.plusJahre`); ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (`Fristart78.ende78`, Verfahrensfrist).
    * @key p230/abs1/satz3 -/
def nachtragsfristEnde230 (k : Fristkalender) (rechtskraft : KalenderTag) : Ende :=
  Fristart78.ende78 .verfahren k (Datum.plusJahre rechtskraft.val 5).toTag

/-- **§ 230 Abs 1 Satz 3:** Ist der Betrag am Tag in einer Nachtragsverteilung an die Gläubiger zu verteilen? Hat der Kurator den Gläubiger oder Rechtsnachfolger nicht binnen der Frist (`nachtragsfristEnde230`) bekannt gegeben (Tag der Bekanntgabe, keine: `none`; eine Bekanntgabe nach dem Ende wahrt die Frist nicht): `besteht`; vor dem Ablauf oder nach rechtzeitiger Bekanntgabe sagt der Satz nichts.
    * @key p230/abs1/satz3 -/
def nachtrag230 (k : Fristkalender) (rechtskraft : KalenderTag) (bekanntgabe : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  let ende := nachtragsfristEnde230 k rechtskraft
  let versaeumt : Wertung := match bekanntgabe with
    | some b => if b.val.toTag ≤ tag.val.toTag then Wertung.nicht (ende.rechtzeitig b.val.toTag)
      else Wertung.nicht (ende.rechtzeitig tag.val.toTag)
    | none => Wertung.nicht (ende.rechtzeitig tag.val.toTag)
  folgeWenn versaeumt

/-- **§ 230 Abs 2 Satz 1:** Obliegt die Bestellung des Kurators diesem Gericht? ‚obliegt dem Exekutionsgericht‘: `besteht`; für das Konkursgericht sagt der Satz nichts.
    * @key p230/abs2/satz1 -/
def bestellung230 : Gericht105 → Ausgang
  | .exekutionsgericht => .besteht
  | .konkursgericht => .nichtGeregelt

/-- **§ 230 Abs 2 Satz 3 mit § 174 Abs 1 Satz 2:** Ist die Bestellung auf dem Weg bekannt zu machen? Wie `Edikt167.bekanntmachung174`.
    * @key p230/abs2/satz3 -/
def bekanntmachung230 (bestellt : Bool) (w : Weg71) : Ausgang :=
  Edikt167.bekanntmachung174 bestellt w

/-- **§ 230 Abs 2 Satz 3 mit § 174 Abs 2 Satz 1:** Kann dieselbe Person für mehrere Gläubiger unbekannten Aufenthalts Kurator werden? Wie `Edikt167.einKurator174` (soweit ein Widerstreit der Interessen nicht zu besorgen ist, Wertung).
    * @key p230/abs2/satz3 -/
def einKurator230 (widerstreit : Wertung) : Ausgang :=
  Edikt167.einKurator174 widerstreit

/-- **§ 230 Abs 2 Satz 3 mit § 174 Abs 2 Satz 2:** Ist der Kurator zu entheben? Wie `Edikt167.enthebung174`.
    * @key p230/abs2/satz3 -/
def enthebung230 (erscheint andererVertreter : Bool) (nichtMehrErforderlich : Wertung) : Ausgang :=
  Edikt167.enthebung174 erscheint andererVertreter nichtMehrErforderlich

/-- Wer die Kosten des Kurators tragen könnte (§ 230 Abs 2 Satz 4). -/
inductive Traeger230 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 230 Abs 2 Satz 4 (erster Teil):** Hat die Person die Kosten des Kurators zunächst zu tragen? Der betreibende Gläubiger: `besteht`; für andere sagt der Satz nichts (den Ersatz rechnet `ersatz230`).
    * @key p230/abs2/satz4 -/
def kosten230 : Traeger230 → Ausgang
  | .betreibenderGlaeubiger => .besteht
  | _ => .nichtGeregelt

/-- **§ 230 Abs 2 Satz 4 (zweiter Teil) mit § 74 Abs 1 Satz 1:** Hat der Verpflichtete dem betreibenden Gläubiger den Kostenposten des Kurators zu ersetzen? ‚unbeschadet seines Ersatzanspruchs nach § 74‘: `Kosten74.ersatz74` ohne Sonderregel (auf Verlangen, verursacht und notwendig).
    * @key p230/abs2/satz4 -/
def ersatz230 (verlangt : Bool) (p : Posten) : Ausgang :=
  Kosten74.ersatz74 .nichtGeregelt verlangt p

/-- **§ 230 Abs 3:** Sind die Daten über die Bestellung des Kurators in der Ediktsdatei zu löschen? Sobald der Kurator rechtskräftig enthoben wurde, der Beschluss über die Nachtragsverteilung rechtskräftig ist oder die Kuratel sonst erloschen ist (Tatsachen): `besteht`; sonst ‚nicht geregelt‘. Gerechnet wie `Edikt167.loeschung174`, doch mit der Nachtragsverteilung an Stelle des Meistbotsverteilungsbeschlusses.
    * @key p230/abs3 -/
def loeschung230 (enthoben nachtragRechtskraeftig erloschen : Bool) : Ausgang :=
  Edikt167.loeschung174 enthoben nachtragRechtskraeftig erloschen

/-! ## Entscheidung über den Widerspruch (§ 231) -/

/-- **§ 231 Abs 1 Satz 1:** Ist die Erledigung des Widerspruchs im Verteilungsbeschluss auf den Rechtsweg zu verweisen? Hängt die Entscheidung ‚von der Ermittlung und Feststellung streitiger Tatumstände‘ ab (Wertung; nach OGH RS0003359 nicht bei bloßen Rechtsfragen, nach OGH RS0003256 auch dann, wenn die Beweise in der Tagsatzung aufgenommen werden könnten): `besteht`; ‚sonst ist über den Widerspruch sogleich im Verteilungsbeschluss zu entscheiden‘: `ausgeschlossen`; offen: `offen`.
    * @key p231/abs1/satz1 -/
def verweisung231 (streitigeTatumstaende : Wertung) : Ausgang :=
  match streitigeTatumstaende with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 231 Abs 1 für die Zwangsverwaltung (§ 128 Abs 2 mit Abs 4 Satz 1):** Ist ein Widerspruch bei der Verteilung der Ertragsüberschüsse auf den Rechtsweg zu verweisen? § 128 Abs 2 allein ist notwendige Bedingung (`Einstellung128.rechtsweg128`): schließt er aus, bleibt es `ausgeschlossen`. Das weitere Verfahren richtet § 128 Abs 4 Satz 1 nach den Vorschriften über die Meistbotsverteilung; danach verweist § 231 Abs 1 bei streitigen Tatsachen (Wertung) auf den Rechtsweg (`verweisung231`: `besteht`, offen `offen`). Andere Widersprüche nennt § 128 Abs 2 nicht.
    * @key p231/abs1/satz1 -/
def rechtswegNach128 (w : Widerspruch128) (streitigeTatsachen : Wertung) : Ausgang :=
  match Einstellung128.rechtsweg128 w streitigeTatsachen with
  | .ausgeschlossen => .ausgeschlossen
  | .nichtGeregelt => if w = .anderes then .nichtGeregelt else verweisung231 streitigeTatsachen
  | r => r

/-- **§ 231 Abs 3:** Ist für die Erledigung des Widerspruchs das Verfahren bei der zuständigen Verwaltungsbehörde einzuleiten, mit Verweisung und Frist wie bei Abs 1 und 2? ‚sinngemäß anzuwenden, wenn die Erledigung des Widerspruches die Einleitung des Verfahrens bei der zuständigen Verwaltungsbehörde erheischt‘ (Wertung): dieselbe Rechnung wie `verweisung231`.
    * @key p231/abs3 -/
def verwaltungsbehoerde231 (erheischt : Wertung) : Ausgang :=
  verweisung231 erheischt

/-- Wer auf den Rechtsweg verwiesen werden könnte. -/
inductive Seite231 where
  /-- Wer den Widerspruch erhoben hat. -/
  | widersprechender
  /-- Wessen Anspruch bestritten ist. -/
  | anmelder
  deriving DecidableEq, Repr

/-- **§ 231 Abs 1 und 2 (je Sicht):** Ist diese Seite auf den Rechtsweg zu verweisen (und muss sie die Klage anhängig machen)? Wer zu verweisen ist, sagt der **Wortlaut** nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** sind es die Widersprechenden, ‚niemals aber derjenige, gegen dessen Anmeldung der Widerspruch erhoben wird‘ (OGH RS0003312: `besteht`, für den Anmelder `ausgeschlossen`).
    * @key p231/abs1/satz1
    * @key p231/abs2/satz1 -/
def verwiesenNach231 (s : Sicht5b) : Seite231 → Ausgang
  | .widersprechender => if s = .rechtsprechung then .besteht else .nichtGeregelt
  | .anmelder => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 231 Abs 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p231/abs1/satz1 -/
def verwiesen231 (seite : Seite231) : Ausgang :=
  beide5b (verwiesenNach231 .wortlaut seite) (verwiesenNach231 .rechtsprechung seite)

/-- **§ 231 Abs 1 Satz 2:** Ist der Anspruch im Verteilungsbeschluss vorläufig so zu behandeln, als ob er hinsichtlich des geforderten Betrags und der behaupteten Rangordnung unbestritten wäre? Richtet sich gegen ihn ein auf den Rechtsweg verwiesener Widerspruch (Tatsache): `besteht`; sonst sagt der Satz nichts.
    * @key p231/abs1/satz2 -/
def vorlaeufig231 (verwiesen : Bool) : Ausgang :=
  if verwiesen then .besteht else .nichtGeregelt

/-- **§ 231 Abs 2 Satz 1 (Fristende):** Bis wann muss sich der Verwiesene ausweisen, dass er das Streitverfahren anhängig gemacht hat? ‚binnen einem Monat nach Zustellung des Verteilungsbeschlusses‘: gleich lautend mit dem Verweis in § 128 Abs 4 Satz 1, gerechnet über `Einstellung128.ausweisfristEnde128` (Verschiebung nach § 126 Abs 2 ZPO).
    * @key p231/abs2/satz1 -/
def ausweisfristEnde231 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Einstellung128.ausweisfristEnde128 k zustellung

/-- **§ 231 Abs 2 Satz 1:** Ist der Verteilungsbeschluss am Tag ohne Rücksicht auf den Widerspruch auszuführen? Gleich lautend mit dem Verweis in § 128 Abs 4 Satz 1: `Einstellung128.ausfuehrung128` (ohne rechtzeitigen Ausweis auf Antrag eines betroffenen Berechtigten `besteht`).
    * @key p231/abs2/satz1 -/
def ausfuehrung231 (k : Fristkalender) (zustellung : KalenderTag) (ausweis : Option KalenderTag) (antrag : Bool) (tag : KalenderTag) :
    Ausgang :=
  Einstellung128.ausfuehrung128 k zustellung ausweis antrag tag

/-- **§ 231 Abs 2 Satz 2:** Ist im Verteilungsbeschluss bekanntzugeben, dass er ohne Ausweis auf Antrag ohne Rücksicht auf den Widerspruch ausgeführt wird? Bei Verweisung auf den Rechtsweg (Tatsache): `besteht`; sonst sagt der Satz nichts.
    * @key p231/abs2/satz2 -/
def bekanntgabe231 (verwiesen : Bool) : Ausgang :=
  if verwiesen then .besteht else .nichtGeregelt

/-- **§ 231 Abs 4:** Ist die Befugnis des Widersprechenden verwirkt, sein besseres Recht im Wege der Klage gegen die auf Grund des Verteilungsbeschlusses Befriedigten geltend zu machen? Für den, der Widerspruch erhoben hat (Tatsache): ‚weder durch die Versäumung der … Frist, noch durch die Ausführung des Verteilungsbeschlusses verwirkt‘ (Tatsachen): `ausgeschlossen`; aus anderen Gründen und für andere Personen sagt Abs 4 nichts.
    * @key p231/abs4 -/
def verwirkung231 (widersprochen fristVersaeumt ausgefuehrt : Bool) : Ausgang :=
  if widersprochen && (fristVersaeumt || ausgefuehrt) then .ausgeschlossen else .nichtGeregelt

/-! ## Widerspruchsklage (§ 232) -/

/-- **§ 232 Abs 1 Satz 1:** Ist das Gericht zur Entscheidung über die auf den Rechtsweg verwiesenen Widersprüche zuständig? ‚das Exekutionsgericht‘: `besteht`; für das Konkursgericht sagt der Satz nichts.
    * @key p232/abs1/satz1 -/
def zustaendig232 : Gericht105 → Ausgang
  | .exekutionsgericht => .besteht
  | .konkursgericht => .nichtGeregelt

/-- **§ 232 Abs 1 Satz 2:** Können die Widersprechenden ihre Widersprüche als Streitgenossen in einer gemeinschaftlichen Klage geltend machen? Haben mehrere Personen (Anzahl, mindestens zwei) in Ansehung desselben Anspruchs (Tatsache) widersprochen: Befugnis (`besteht`); sonst sagt der Satz nichts.
    * @key p232/abs1/satz2 -/
def gemeinschaftlich232 (widersprechende : Nat) (derselbeAnspruch : Bool) : Ausgang :=
  if derselbeAnspruch && 2 ≤ widersprechende then .besteht else .nichtGeregelt

/-- **§ 232 Abs 2 mit § 14 ZPO (je Sicht):** Bilden die Beteiligten des Widerspruchsprozesses eine einheitliche Streitpartei? Gerechnet über `ZPO.Streitgenossenschaft.einheitlicheStreitpartei` (die Wirkung erstreckt sich nach Abs 2 auf alle). Ob das kraft gesetzlicher Vorschrift so ist, sagt der **Wortlaut** nicht ausdrücklich (‚für und gegen sämtliche … wirksam (§ 14 der ZPO)‘: `offen`); nach der **Rechtsprechung** ist es eine einheitliche Streitpartei ‚kraft gesetzlicher Vorschrift‘ (OGH RS0131159: `ja`). Ob schon die Beschaffenheit des Rechtsverhältnisses es verlangt, ist nicht beurteilt (`offen`, Annahme).
    * @key p232/abs2 -/
def einheitlichNach232 (s : Sicht5b) : Wertung :=
  ZPO.Streitgenossenschaft.einheitlicheStreitpartei .offen (if s = .rechtsprechung then .ja else .offen) true

/-- **§ 232 Abs 2:** Wirkt das Urteil über den Widerspruch für und gegen die Person? Gläubiger, Afterpfandgläubiger (Berechtigte) und der Verpflichtete: `besteht`; für andere sagt Abs 2 nichts.
    * @key p232/abs2 -/
def wirkung232 : Person128 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 232 Abs 2 mit § 14 ZPO (je Sicht):** Wirkt die Prozesshandlung eines Streitgenossen auf den anderen? Über `ZPO.Streitgenossenschaft.wirkungAufAnderen` mit `einheitlichNach232`: nach der **Rechtsprechung** `besteht`, wenn der andere säumig ist (Tatsache), sonst ‚nicht geregelt‘; nach dem **Wortlaut** `offen`.
    * @key p232/abs2 -/
def wirkungAufAndererNach232 (s : Sicht5b) (andererSaeumig : Bool) : Ausgang :=
  ZPO.Streitgenossenschaft.wirkungAufAnderen (einheitlichNach232 s) andererSaeumig

/-- **§ 232 Abs 2 mit § 14 ZPO (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p232/abs2 -/
def wirkungAufAnderen232 (andererSaeumig : Bool) : Ausgang :=
  beide5b (wirkungAufAndererNach232 .wortlaut andererSaeumig) (wirkungAufAndererNach232 .rechtsprechung andererSaeumig)

/-! ## Inhalt des Urteils (§ 233) -/

/-- Was das stattgebende Urteil enthalten könnte (§ 233). -/
inductive Inhalt233 where
  /-- Die Bestimmung, welchem Gläubiger und in welchem Betrag der streitige Teil der Masse auszuzahlen ist (Abs 1). -/
  | zuweisung
  /-- Die Anordnung eines neuerlichen Verteilungsverfahrens (Abs 2 Satz 1). -/
  | neueVerteilung
  deriving DecidableEq, Repr

/-- **§ 233 Abs 1 und Abs 2 Satz 1:** Hat das Urteil, das dem Widerspruch stattgibt (Tatsache), diesen Inhalt? Die Zuweisung des streitigen Teils ‚auch ohne ein darauf gerichtetes Begehren‘: `besteht`, wenn ihr nach Ermessen des Gerichts keine erheblichen Schwierigkeiten entgegenstehen (Wertung); stehen sie entgegen, ist das neuerliche Verteilungsverfahren anzuordnen (`besteht`). Sonst ‚nicht geregelt‘; für ein Urteil, das den Widerspruch abweist, sagt § 233 nichts.
    * @key p233/abs1
    * @key p233/abs2/satz1 -/
def bestimmung233 (stattgegeben : Bool) (schwierigkeiten : Wertung) : Inhalt233 → Ausgang
  | .zuweisung => if stattgegeben then folgeWenn (Wertung.nicht schwierigkeiten) else .nichtGeregelt
  | .neueVerteilung => if stattgegeben then folgeWenn schwierigkeiten else .nichtGeregelt

/-- **§ 233 Abs 2 Satz 1 (zweiter Teil):** Ist das neuerliche Verteilungsverfahren von Amts wegen einzuleiten? Im Urteil angeordnet und das Urteil rechtskräftig (Tatsachen): `besteht`; vorher sagt der Satz nichts.
    * @key p233/abs2/satz1 -/
def einleitung233 (angeordnet rechtskraeftig : Bool) : Ausgang :=
  if angeordnet && rechtskraeftig then .besteht else .nichtGeregelt

/-- **§ 233 Abs 1 und Abs 2 Satz 2:** Wie wird der durch den Widerspruch betroffene Teil der Masse (Cent) zugewiesen? Nur dieser Teil wird verteilt (‚hat sich auf den durch den Widerspruch betroffenen Teil der Masse zu beschränken‘), an die nachfolgenden Ansprüche nach ihrem Rang, ob sie geklagt haben oder nicht (OGH RS0003372), mit `Verteilung122.stufen124` und `Verteilung122.rest126` je Rangstufe; der Rest bleibt für die nächsten.
    * @key p233/abs1
    * @key p233/abs2/satz2 -/
def zuweisung233 (r : Rundung125) (streitig : Nat) (nachfolgende : List (List Nat)) : List (List Nat) × Nat :=
  (Verteilung122.stufen124 r streitig nachfolgende, Verteilung122.rest126 streitig nachfolgende)

/-- **§ 233 Abs 2 Satz 3:** Ist der Beteiligte dem neuen Verfahren beizuziehen? Ist er durch Barzahlung, Schuldübernahme oder Deckungserlag aus dem Versteigerungserlös bereits befriedigt (Tatsache): `ausgeschlossen`; sonst sagt der Satz nichts.
    * @key p233/abs2/satz3 -/
def beiziehung233 (befriedigt : Bool) : Ausgang :=
  if befriedigt then .ausgeschlossen else .nichtGeregelt

/-- Welche Entscheidung dem Widerspruch Erfolg gibt. -/
inductive Entscheidung233 where
  /-- Das Urteil über die Widerspruchsklage (§ 233). -/
  | urteil
  /-- Die Entscheidung über den Rekurs gegen den Verteilungsbeschluss (§ 234 Abs 2). -/
  | rekurs
  deriving DecidableEq, Repr

/-- **§ 233 mit § 232 Abs 2 und § 234 Abs 2 (je Sicht):** Kommt der Erfolg dem nachfolgenden Berechtigten zugute, der nicht geklagt oder nicht angefochten hat (Tatsache: angefochten)? Beim Urteil wirkt es für sämtliche Berechtigte (§ 232 Abs 2; OGH RS0003372: ohne Rücksicht darauf, ob sie geklagt haben): `besteht`. Beim Rekurs: dem Rekurswerber `besteht`; anderen sagt der **Wortlaut** nichts (§ 234 Abs 2 verweist nur auf § 233), nach der **Rechtsprechung** kommt ihnen der Erfolg nicht zugute (OGH RS0003834, RS0003444: `ausgeschlossen`).
    * @key p233/abs1
    * @key p234/abs2 -/
def teilhabeNach233 (s : Sicht5b) (e : Entscheidung233) (angefochten : Bool) : Ausgang :=
  match e with
  | .urteil => .besteht
  | .rekurs => if angefochten then .besteht else if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 233 mit § 234 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p234/abs2 -/
def teilhabe233 (e : Entscheidung233) (angefochten : Bool) : Ausgang :=
  beide5b (teilhabeNach233 .wortlaut e angefochten) (teilhabeNach233 .rechtsprechung e angefochten)

/-! ## Rekurs gegen den Verteilungsbeschluss (§ 234) -/

/-- Wie ‚im Umfange des ihnen gemäß § 213 zustehenden Widerspruchsrechtes‘ zu lesen ist (§ 234 Abs 1; Lesart, keine Voreinstellung). -/
inductive Lesart234 where
  /-- Es genügt, dass das Widerspruchsrecht nach § 213 zusteht. -/
  | recht
  /-- Der Widerspruch muss bei der Tagsatzung auch erhoben worden sein. -/
  | erhoben
  deriving DecidableEq, Repr

/-- **§ 234 Abs 1 (je Sicht und Lesart):** Ist die Person zum Rekurs gegen den Verteilungsbeschluss befugt? Nach dem **Wortlaut** sind ‚der Verpflichtete und die zur Verteilungstagsatzung erschienenen Berechtigten nur im Umfange des ihnen gemäß § 213 zustehenden Widerspruchsrechtes befugt‘: Das Widerspruchsrecht ist Eingabe (etwa `Verteilung209.widerspruch213`); besteht es, `besteht`, ist es offen, `offen`, sonst wegen ‚nur‘ `ausgeschlossen`. Nach der Lesart `Lesart234.erhoben` ist ohne erhobenen Widerspruch (Tatsache) `ausgeschlossen`. Nicht erschienene Berechtigte und andere Personen nennt Abs 1 nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** ist bei einer Gesetzwidrigkeit oder einem Verstoß gegen §§ 216, 217 (Tatsache) jeder Beteiligte befugt, auch ohne Widerspruch oder Anwesenheit (OGH RS0003095: `besteht`), und jede Befugnis setzt eine Benachteiligung voraus (Wertung: bei Ausfall des bestrittenen Rechts ganz oder teilweise zum Zug kommen; OGH RS0003203, notwendige Bedingung).
    * @key p234/abs1 -/
def rekursNach234 (s : Sicht5b) (l : Lesart234) (p : Person128) (erschienen widersprochen : Bool) (recht213 : Ausgang)
    (gesetzwidrig : Bool) (benachteiligt : Wertung) : Ausgang :=
  let wortlaut : Ausgang :=
    match p with
    | .sonstiger => .nichtGeregelt
    | _ =>
      if p != .verpflichteter && !erschienen then .nichtGeregelt
      else if l = .erhoben && !widersprochen then .ausgeschlossen
      else match recht213 with
        | .besteht => .besteht
        | .offen => .offen
        | _ => .ausgeschlossen
  match s with
  | .wortlaut => wortlaut
  | .rechtsprechung =>
    let r : Ausgang := if gesetzwidrig && p != .sonstiger then .besteht else wortlaut
    if r = .besteht then
      (match benachteiligt with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)
    else r

/-- **§ 234 Abs 1 (beide Sichten, je Lesart):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p234/abs1 -/
def rekurs234 (l : Lesart234) (p : Person128) (erschienen widersprochen : Bool) (recht213 : Ausgang) (gesetzwidrig : Bool)
    (benachteiligt : Wertung) : Ausgang :=
  beide5b (rekursNach234 .wortlaut l p erschienen widersprochen recht213 gesetzwidrig benachteiligt)
    (rekursNach234 .rechtsprechung l p erschienen widersprochen recht213 gesetzwidrig benachteiligt)

/-- **§ 234 Abs 1 mit § 65 Abs 1 (Fristende):** Wann endet die Frist für den Rekurs gegen den Verteilungsbeschluss? Er ist ein anderer Beschluss im Sinn des § 521 ZPO: `Rekurs65.rekursfristEnde65` (14 Tage, § 126 Abs 2 ZPO).
    * @key p234/abs1 -/
def rekursfristEnde234 (k : Fristkalender) (zustellung : KalenderTag) : Tag :=
  Rekurs65.rekursfristEnde65 .wortlaut k .anderer zustellung

/-- **§ 234 Abs 2:** Hat die Entscheidung über den Rekurs, die ihm stattgibt (Tatsache), diesen Inhalt? ‚Die Bestimmungen des § 233 sind auch auf die Entscheidung über den Rekurs anzuwenden‘: `bestimmung233` (das Rekursgericht bestimmt auch ohne Rekursbegehren, OGH RS0123424).
    * @key p234/abs2 -/
def rekursentscheidung234 (stattgegeben : Bool) (schwierigkeiten : Wertung) (i : Inhalt233) : Ausgang :=
  bestimmung233 stattgegeben schwierigkeiten i

/-! ## Sätze -/

/-- **§ 229 (Beispiele), Spannung (OGH RS0002930):** Masse, Barbeträge, übernommene Lasten, Deckungsbeträge und der Betrag für den Verpflichteten sind anzugeben; die Verwendung der Zinsen nur, wenn Beträge angelegt sind. Ohne Anrechnung übernommene Lasten: nach dem Wortlaut nichts, nach der Rechtsprechung nicht aufzunehmen (zusammen `offen`). Ein Ausspruch über die Tilgung ist seit BGBl. I Nr. 59/2000 nicht mehr verlangt. Zuzustellen ist den Geladenen. -/
theorem angabe229_beispiele :
    angabe229 .masse = .besteht ∧ angabe229 .deckung = .besteht ∧ angabe229 .erubrigt = .besteht ∧
    angabe229 (.zinsen true) = .besteht ∧ angabe229 (.zinsen false) = .nichtGeregelt ∧
    angabe229 (.ersatz222 true) = .besteht ∧ angabe229 (.sicherheit false) = .nichtGeregelt ∧
    angabeNach229 .wortlaut .ohneAnrechnung = .nichtGeregelt ∧ angabeNach229 .rechtsprechung .ohneAnrechnung = .ausgeschlossen ∧
    angabe229 .ohneAnrechnung = .offen ∧ angabe229 .tilgung = .nichtGeregelt ∧
    zustellung229 true = .besteht ∧ zustellung229 false = .nichtGeregelt := by decide

/-- **§ 229 Abs 1 und Abs 2 letzter Fall (für alle Eingaben):** Der Verteilungsbeschluss weist genau die eingegebene Masse aus; Zuweisungen und der dem Verpflichteten erübrigende Betrag zusammen übersteigen sie nie, nach Einverständnis sind sie genau die Masse. -/
theorem beschluss229_hoechstens (einig : Bool) (v : List (List Nat) × Nat) (r : Rundung125) (masse : Nat) (o : Ordnung216)
    (b : Beschluss229) (h : beschluss229 einig v r masse o = some b) :
    b.masse = masse ∧ (b.zuweisungen.map List.sum).sum + b.erubrigt ≤ masse ∧
    (einig = true → (b.zuweisungen.map List.sum).sum + b.erubrigt = masse) := by
  unfold beschluss229 at h
  cases hv : Verteilung209.verteilung214 einig v r masse o with
  | none => simp [hv] at h
  | some w =>
    simp only [hv, Option.map_some, Option.some.injEq] at h
    subst h
    have := Verteilung209.verteilung214_hoechstens einig v r masse o w.1 w.2 hv
    exact ⟨rfl, this.1, this.2⟩

/-- **§ 229 (Beispiel):** Masse 100 000 Euro, eine Stufe mit 60 000 und 60 000 Euro: ohne Einverständnis je 50 000 Euro, dem Verpflichteten erübrigt nichts; eine Stufe mit 30 000 Euro: zugewiesen 30 000 Euro, 70 000 Euro erübrigen. -/
theorem beschluss229_beispiel :
    let o : Ordnung216 :=
      { z1 := [], z2 := [], z3 := [], z4 := [[⟨0, 6000000⟩, ⟨0, 6000000⟩]], betreibender := 0,
        z2spaet := [], abgaben217 := [], zinsen217 := [] }
    let o2 : Ordnung216 :=
      { z1 := [], z2 := [], z3 := [], z4 := [[⟨0, 3000000⟩]], betreibender := 0,
        z2spaet := [], abgaben217 := [], zinsen217 := [] }
    beschluss229 false ([], 0) .abwaerts 10000000 o = some ⟨10000000, [[], [], [], [5000000, 5000000], [], []], 0⟩ ∧
    beschluss229 false ([], 0) .abwaerts 10000000 o2 = some ⟨10000000, [[], [], [], [3000000], [], []], 7000000⟩ := by
  decide

/-- **§ 230 Abs 1 Satz 1 (beide Lesarten, für alle Wertungen):** Ist ein anderer Vertreter feststehend nicht möglich und sind die Interessen gefährdet, ist der Kurator in beiden Lesarten zu bestellen. Ist ein anderer Vertreter möglich, weichen sie ab: nach der Art `besteht`, nach den Voraussetzungen des § 277 ABGB ‚nicht geregelt‘. Für den Gläubiger bekannten Aufenthalts sagt Satz 1 in keiner Lesart etwas. -/
theorem kurator230_lesarten (l : Lesart230) (a g : Wertung) :
    kurator230 l true true .nein .ja = .besteht ∧
    kurator230 .art true true a g = .besteht ∧
    kurator230 .voraussetzungen true true .ja g = .nichtGeregelt ∧
    kurator230 l true false a g = .nichtGeregelt ∧ kurator230 l false true a g = .nichtGeregelt := by
  cases l <;> cases a <;> cases g <;> decide

/-- **§ 230 Abs 1 Satz 2 (Beispiele):** Für den Gläubiger unbekannten Aufenthalts keine Schuldübernahme, nur Barzahlung; für andere sagt der Satz nichts. -/
theorem berichtigung230_beispiele :
    berichtigung230 true .uebernahme = .ausgeschlossen ∧ berichtigung230 true .barzahlung = .besteht ∧
    berichtigung230 false .uebernahme = .nichtGeregelt ∧ berichtigung230 false .barzahlung = .nichtGeregelt := by decide

/-- **§ 230 Abs 1 Satz 3, Fristende auf einem Feiertag:** Verteilungsbeschluss rechtskräftig am 8. 12. 2021: die fünf Jahre enden am Feiertag 8. 12. 2026, verschoben auf den 9. 12. Ohne Bekanntgabe ist am 8. und 9. 12. noch nicht nachzuverteilen (‚nicht geregelt‘), am 10. 12. nachzuverteilen; eine Bekanntgabe am 7. 12. wahrt die Frist, eine am 10. 12. nicht. -/
theorem nachtrag230_feiertag :
    nachtragsfristEnde230 (argKalender .offen) (kt 2021 12 8) = .am (kt 2026 12 9).val.toTag ∧
    nachtrag230 (argKalender .offen) (kt 2021 12 8) none (kt 2026 12 8) = .nichtGeregelt ∧
    nachtrag230 (argKalender .offen) (kt 2021 12 8) none (kt 2026 12 9) = .nichtGeregelt ∧
    nachtrag230 (argKalender .offen) (kt 2021 12 8) none (kt 2026 12 10) = .besteht ∧
    nachtrag230 (argKalender .offen) (kt 2021 12 8) (some (kt 2026 12 7)) (kt 2027 1 15) = .nichtGeregelt ∧
    nachtrag230 (argKalender .offen) (kt 2021 12 8) (some (kt 2026 12 10)) (kt 2027 1 15) = .besteht := by
  decide +kernel

/-- **§ 230 Abs 1 Satz 3, Ende am Karfreitag:** Rechtskraft am 3. 4. 2021: die fünf Jahre enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem nachtragsfrist230_karfreitag :
    nachtragsfristEnde230 (argKalender .offen) (kt 2021 4 3) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- **§ 230 Abs 2 und 3 (Beispiele):** Das Exekutionsgericht bestellt; die Bestellung kommt in die Ediktsdatei; der Kurator ist zu entheben, wenn der Gläubiger erscheint oder einen anderen Vertreter namhaft macht. Die Kosten trägt zunächst der betreibende Gläubiger; ersetzt werden sie auf Verlangen, wenn verursacht und notwendig. Gelöscht wird nach rechtskräftiger Nachtragsverteilung. Ist nur der Meistbotsverteilungsbeschluss rechtskräftig, löscht § 174 Abs 3 die Kuratorbestellung, § 230 Abs 3 nicht. -/
theorem kurator230_verfahren :
    bestellung230 .exekutionsgericht = .besteht ∧ bestellung230 .konkursgericht = .nichtGeregelt ∧
    bekanntmachung230 true .ediktsdatei = .besteht ∧ einKurator230 .nein = .besteht ∧
    enthebung230 true false .nein = .besteht ∧ enthebung230 false true .nein = .besteht ∧
    enthebung230 false false .nein = .nichtGeregelt ∧
    kosten230 .betreibenderGlaeubiger = .besteht ∧ kosten230 .verpflichteter = .nichtGeregelt ∧
    ersatz230 true ⟨10000, .ja, .ja⟩ = .besteht ∧ ersatz230 false ⟨10000, .ja, .ja⟩ = .nichtGeregelt ∧
    loeschung230 false true false = .besteht ∧
    Edikt167.loeschung174 false true false = .besteht ∧ loeschung230 false false false = .nichtGeregelt := by decide

/-- **§ 231 Abs 1 und § 128 Abs 2 mit Abs 4 Satz 1 (für alle Widersprüche und Wertungen):** Wo § 128 Abs 2 die Verweisung ausschließt, bleibt sie in der Zwangsverwaltung ausgeschlossen; für jeden Widerspruch, den § 128 Abs 2 nennt, rechnet die Zwangsverwaltung wie § 231 Abs 1 (mit streitigen Tatsachen `besteht`, offen `offen`, ohne sie `ausgeschlossen`). § 128 Abs 2 allein sagt bei streitigen Tatsachen nichts. Andere Widersprüche nennt keiner der Sätze. -/
theorem verweisung231_wie_128 (w : Widerspruch128) (t : Wertung) :
    (Einstellung128.rechtsweg128 w t = .ausgeschlossen → rechtswegNach128 w t = .ausgeschlossen) ∧
    (w ≠ .anderes → rechtswegNach128 w t = verweisung231 t) ∧
    rechtswegNach128 .anderes t = .nichtGeregelt ∧
    Einstellung128.rechtsweg128 .hoehe .ja = .nichtGeregelt ∧ rechtswegNach128 .hoehe .ja = .besteht ∧
    rechtswegNach128 .hoehe .offen = .offen := by
  refine ⟨fun h => by simp [rechtswegNach128, h], fun hw => ?_, ?_, rfl, rfl, rfl⟩
  · cases w <;> cases t <;> simp_all [rechtswegNach128, Einstellung128.rechtsweg128, verweisung231,
      ZPO.Revisionszulaessigkeit502.notwendigeBedingung]
  · cases t <;> rfl

/-- **§ 231 Abs 1 bis 4 (Beispiele), Spannung (OGH RS0003312):** Streitige Tatumstände: verweisen; bloße Rechtsfragen: sogleich entscheiden; ebenso bei der Verwaltungsbehörde (Abs 3). Wer verwiesen wird, sagt der Wortlaut nicht; nach der Rechtsprechung der Widersprechende, nie der Anmelder (zusammen je `offen`). Der bestrittene Anspruch ist vorläufig wie unbestritten zu behandeln; die Folge ist bekanntzugeben. Versäumte Frist oder Ausführung verwirken die Klage auf das bessere Recht nicht. -/
theorem verweisung231_beispiele :
    verweisung231 .ja = .besteht ∧ verweisung231 .nein = .ausgeschlossen ∧ verweisung231 .offen = .offen ∧
    verwaltungsbehoerde231 .ja = .besteht ∧
    verwiesenNach231 .wortlaut .widersprechender = .nichtGeregelt ∧ verwiesenNach231 .rechtsprechung .widersprechender = .besteht ∧
    verwiesenNach231 .wortlaut .anmelder = .nichtGeregelt ∧ verwiesenNach231 .rechtsprechung .anmelder = .ausgeschlossen ∧
    verwiesen231 .widersprechender = .offen ∧ verwiesen231 .anmelder = .offen ∧
    vorlaeufig231 true = .besteht ∧ vorlaeufig231 false = .nichtGeregelt ∧
    bekanntgabe231 true = .besteht ∧ bekanntgabe231 false = .nichtGeregelt ∧
    verwirkung231 true true false = .ausgeschlossen ∧ verwirkung231 true false true = .ausgeschlossen ∧
    verwirkung231 true false false = .nichtGeregelt ∧ verwirkung231 false true true = .nichtGeregelt := by decide

/-- **§ 231 Abs 2 Satz 1, Fristende an einem Samstag und Feiertag:** Verteilungsbeschluss zugestellt am 26. 11. 2026: die Monatsfrist endet rechnerisch am Samstag 26. 12. (Stefanitag), verschoben auf Montag 28. 12. Ohne Ausweis auf Antrag: am 26. und 28. 12. noch nicht auszuführen, am 29. 12. ohne Rücksicht auf den Widerspruch auszuführen; Ausweis am 24. oder 28. 12.: nicht; ohne Antrag nichts. -/
theorem ausfuehrung231_feiertag :
    ausweisfristEnde231 (argKalender .offen) (kt 2026 11 26) = .am (kt 2026 12 28).val.toTag ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) none true (kt 2026 12 26) = .nichtGeregelt ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) none true (kt 2026 12 28) = .nichtGeregelt ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) none true (kt 2026 12 29) = .besteht ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) (some (kt 2026 12 24)) true (kt 2026 12 29) = .nichtGeregelt ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) (some (kt 2026 12 28)) true (kt 2026 12 29) = .nichtGeregelt ∧
    ausfuehrung231 (argKalender .offen) (kt 2026 11 26) none false (kt 2026 12 29) = .nichtGeregelt := by
  decide +kernel

/-- **§ 232 (Beispiele), OGH RS0131159:** Zuständig ist das Exekutionsgericht. Zwei Widersprechende gegen denselben Anspruch können gemeinsam klagen, einer allein oder zwei gegen verschiedene Ansprüche nicht nach Satz 2. Das Urteil wirkt für und gegen Gläubiger und Verpflichteten. -/
theorem klage232_beispiele :
    zustaendig232 .exekutionsgericht = .besteht ∧ zustaendig232 .konkursgericht = .nichtGeregelt ∧
    gemeinschaftlich232 2 true = .besteht ∧ gemeinschaftlich232 1 true = .nichtGeregelt ∧
    gemeinschaftlich232 2 false = .nichtGeregelt ∧
    wirkung232 .glaeubiger = .besteht ∧ wirkung232 .verpflichteter = .besteht ∧
    wirkung232 .sonstiger = .nichtGeregelt := by decide

/-- **§ 232 Abs 2 (beide Sichten, für alle Tatsachen), OGH RS0131159:** Nach der Rechtsprechung bilden die Beteiligten kraft Gesetzes eine einheitliche Streitpartei; die Handlung des tätigen Streitgenossen wirkt für den säumigen, sonst sagt § 14 nichts. Nach dem Wortlaut ist beides offen; zusammen `offen`. -/
theorem einheitlich232_sichten (b : Bool) :
    einheitlichNach232 .rechtsprechung = .ja ∧ einheitlichNach232 .wortlaut = .offen ∧
    wirkungAufAndererNach232 .rechtsprechung true = .besteht ∧ wirkungAufAndererNach232 .rechtsprechung false = .nichtGeregelt ∧
    wirkungAufAndererNach232 .wortlaut b = .offen ∧ wirkungAufAnderen232 b = .offen := by
  cases b <;> decide

/-- **§ 233 und § 234 Abs 2 (Beispiele), Spannung (OGH RS0003834, RS0003444):** Stattgebendes Urteil ohne Schwierigkeiten: Zuweisung; mit Schwierigkeiten: neue Verteilung, nach Rechtskraft von Amts wegen einzuleiten; Befriedigte sind nicht beizuziehen. Beim Rekurs ebenso. Dem nicht klagenden Berechtigten kommt das Urteil zugute; dem nicht anfechtenden der Rekurs nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nicht (zusammen `offen`). -/
theorem bestimmung233_beispiele :
    bestimmung233 true .nein .zuweisung = .besteht ∧ bestimmung233 true .nein .neueVerteilung = .nichtGeregelt ∧
    bestimmung233 true .ja .neueVerteilung = .besteht ∧ bestimmung233 true .ja .zuweisung = .nichtGeregelt ∧
    bestimmung233 true .offen .zuweisung = .offen ∧ bestimmung233 false .nein .zuweisung = .nichtGeregelt ∧
    bestimmung233 false .ja .neueVerteilung = .nichtGeregelt ∧
    einleitung233 true true = .besteht ∧ einleitung233 true false = .nichtGeregelt ∧ einleitung233 false true = .nichtGeregelt ∧
    beiziehung233 true = .ausgeschlossen ∧ beiziehung233 false = .nichtGeregelt ∧
    rekursentscheidung234 true .ja .neueVerteilung = .besteht ∧ rekursentscheidung234 false .ja .neueVerteilung = .nichtGeregelt ∧
    teilhabe233 .urteil false = .besteht ∧ teilhabe233 .rekurs true = .besteht ∧
    teilhabeNach233 .wortlaut .rekurs false = .nichtGeregelt ∧ teilhabeNach233 .rechtsprechung .rekurs false = .ausgeschlossen ∧
    teilhabe233 .rekurs false = .offen := by decide

/-- **§ 233 Abs 2 Satz 2 (für alle Eingaben):** Die Zuweisung des streitigen Teils verteilt mit dem Rest nie mehr als diesen Teil; reichen die nachfolgenden Ansprüche nicht aus, ihn zu erschöpfen, genau ihn. -/
theorem zuweisung233_hoechstens (r : Rundung125) (streitig : Nat) (ls : List (List Nat)) :
    ((zuweisung233 r streitig ls).1.map List.sum).sum + (zuweisung233 r streitig ls).2 ≤ streitig ∧
    ((ls.map List.sum).sum ≤ streitig →
      ((zuweisung233 r streitig ls).1.map List.sum).sum + (zuweisung233 r streitig ls).2 = streitig) :=
  Verteilung122.stufen124_erhaltung r streitig ls

/-- **§ 233 (Beispiel), OGH RS0003372:** Frei werden 30 000 Euro; nachfolgend 20 000 Euro und dann zwei gleichrangige mit je 20 000 Euro: der erste erhält 20 000 Euro, die beiden anderen je 5 000 Euro, ob sie geklagt haben oder nicht. -/
theorem zuweisung233_beispiel :
    zuweisung233 .abwaerts 3000000 [[2000000], [2000000, 2000000]] = ([[2000000], [500000, 500000]], 0) := by decide

/-- **§ 234 Abs 1 (Beispiele), Spannungen (OGH RS0003095, RS0003203):** Ein erschienener Gläubiger mit Widerspruchsrecht nach § 213 ist befugt, wenn er benachteiligt ist; ohne Widerspruchsrecht nicht. Ein nicht erschienener Gläubiger: nach dem Wortlaut nichts; bei Gesetzwidrigkeit nach der Rechtsprechung befugt (zusammen `offen`). Ist er nicht benachteiligt, schließt die Rechtsprechung den Rekurs aus. Verlangt die Lesart den erhobenen Widerspruch, ist der erschienene Gläubiger ohne ihn in beiden Sichten ausgeschlossen. -/
theorem rekurs234_beispiele :
    rekurs234 .recht .glaeubiger true true .besteht false .ja = .besteht ∧
    rekurs234 .recht .glaeubiger true true .ausgeschlossen false .ja = .ausgeschlossen ∧
    rekurs234 .recht .glaeubiger true true .nichtGeregelt false .ja = .ausgeschlossen ∧
    rekurs234 .recht .glaeubiger true true .offen false .ja = .offen ∧
    rekursNach234 .wortlaut .recht .glaeubiger false false .ausgeschlossen true .ja = .nichtGeregelt ∧
    rekursNach234 .rechtsprechung .recht .glaeubiger false false .ausgeschlossen true .ja = .besteht ∧
    rekurs234 .recht .glaeubiger false false .ausgeschlossen true .ja = .offen ∧
    rekursNach234 .rechtsprechung .recht .glaeubiger true true .besteht false .nein = .ausgeschlossen ∧
    rekurs234 .recht .glaeubiger true true .besteht false .nein = .offen ∧
    rekurs234 .recht .verpflichteter false false .besteht false .ja = .besteht ∧
    rekurs234 .recht .sonstiger true true .besteht true .ja = .nichtGeregelt ∧
    rekurs234 .erhoben .glaeubiger true false .besteht false .ja = .ausgeschlossen ∧
    rekurs234 .erhoben .glaeubiger true true .besteht false .ja = .besteht := by decide

/-- **§ 234 Abs 1 (beide Lesarten, für alle Eingaben):** Die Lesarten weichen nur ab, wo kein Widerspruch erhoben wurde: dann schließt `Lesart234.erhoben` den erschienenen Berechtigten nach dem Wortlaut aus, auch wenn ihm das Recht nach § 213 zusteht; nach `Lesart234.recht` ist er befugt. -/
theorem rekurs234_lesarten (s : Sicht5b) (p : Person128) (e : Bool) (a : Ausgang) (g : Bool) (b : Wertung) :
    rekursNach234 s .recht p e true a g b = rekursNach234 s .erhoben p e true a g b ∧
    rekursNach234 .wortlaut .erhoben .glaeubiger true false .besteht false .ja = .ausgeschlossen ∧
    rekursNach234 .wortlaut .recht .glaeubiger true false .besteht false .ja = .besteht := by
  refine ⟨?_, rfl, rfl⟩
  cases s <;> cases p <;> simp [rekursNach234]

/-- **§ 234 Abs 1 und § 213 (für alle Eingaben):** Steht dem erschienenen Gläubiger nach § 213 kein Widerspruchsrecht zu (`ausgeschlossen`), ist er nach dem Wortlaut in jeder Lesart nicht zum Rekurs befugt; besteht es und hat er widersprochen, ist er befugt. -/
theorem rekurs234_wie_213 (l : Lesart234) (w g : Bool) (b : Wertung) :
    rekursNach234 .wortlaut l .glaeubiger true w .ausgeschlossen g b = .ausgeschlossen ∧
    rekursNach234 .wortlaut l .glaeubiger true true .besteht g b = .besteht := by
  cases l <;> cases w <;> simp [rekursNach234]

/-- **§ 234 Abs 1 mit § 65, Fristende an einem Samstag und Feiertag:** Zustellung am 12. 12. 2026: 14 Tage enden rechnerisch am Samstag 26. 12. (Stefanitag), nach § 126 Abs 2 ZPO am Montag 28. 12.; Zustellung am 11. 12.: Freitag 25. 12. (Christtag) ebenso am 28. 12. -/
theorem rekursfrist234_feiertag :
    rekursfristEnde234 (argKalender .offen) (kt 2026 12 12) = (kt 2026 12 28).val.toTag ∧
    rekursfristEnde234 (argKalender .offen) (kt 2026 12 11) = (kt 2026 12 28).val.toTag ∧
    rekursfristEnde234 (argKalender .offen) (kt 2026 12 10) = (kt 2026 12 24).val.toTag := by
  decide +kernel

end AustrianLawLean.EO.Verteilungsbeschluss229
