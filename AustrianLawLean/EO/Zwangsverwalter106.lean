import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Taetigkeit81
import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Wirkung102
import AustrianLawLean.MRG.Kuendigung
import AustrianLawLean.ABGB.BestandAufhebung

/-!
# Person und Geschäftskreis des Zwangsverwalters (§§ 106, 107, 109 bis 112 EO)

Das Modul erfasst die Anforderungen an die Person des Zwangsverwalters (§ 106) und ihre Auswahl nach besonderen Kenntnissen (§ 107), seinen Geschäftskreis mit dem Beginn der Befugnisse, der Einziehung der Erträge und Betriebskosten und den Rechtsgeschäften und Klagen (§ 109), die Aufforderung an Dritte und die Befreiung durch Zahlung an den Verpflichteten (§ 110), die Wirkung der Bewilligung auf Miet- und Pachtverträge mit Kündigung, Räumungsklage und neuen Mietverträgen (§ 111) und die Zustimmung des Exekutionsgerichts zu Verfügungen außerhalb der ordentlichen Verwaltung samt Einvernehmung (§ 112). Die Anforderungen an den Verwalter (`Verwalter79.bestellbar80`), die Auswahl (`Verwalter79.besserGeeignet80a`) und der Vorbehalt des § 79 Abs 4 (`Verwalter79.fuerArt79`) kommen aus dem Modul der §§ 79 und 80, der Beginn der Befugnisse nach § 81a (`Taetigkeit81.befugt81a`) aus dem Modul der §§ 81 bis 82b, die erfassten Erträge (`Zwangsverwaltung97.erfasst97`) und die Einleitung (`Zwangsverwaltung97.Einleitung97`) aus dem Modul der §§ 97 und 98, der Zeitpunkt der Anmerkung aus `Wirkung102.anmerkungZeitpunkt102`. Für die ‚sonst hiefür maßgebenden Bedingungen‘ (§ 111 Satz 2) nutzt das Modul die Kündigung nach §§ 30 und 33 MRG (`MRG.Kuendigung.ausgang`, `MRG.Kuendigung.formWirksam`) und die vorzeitige Aufhebung nach § 1118 ABGB (`ABGB.BestandAufhebung.aufhebung1118`); deren Wortlaut zitieren jene Module.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 106 (`NOR40233675`), § 107 (`NOR40233676`), § 109 (`NOR40233677`), § 110 (`NOR40096272`), § 111 (`NOR40233678`), § 112 (`NOR40237086`).

Zitate:
* **§ 106 EO:**
  * § 106 Abs 1: „Zum Zwangsverwalter ist eine Person zu bestellen, die auch Kenntnisse in der Verwaltung von Liegenschaften hat.“
  * § 106 Abs 2 Satz 1: „Die in Aussicht genommene Person muss in Zwangsverwaltungen, die Unternehmen erfassen, ausreichende Fachkenntnisse des Wirtschaftsrechts oder der Betriebswirtschaft haben oder eine erfahrene Persönlichkeit des Wirtschaftslebens sein.“
  * § 106 Abs 2 Satz 2: „Wenn die Zwangsverwaltung ein Unternehmen erfasst, das im Hinblick auf seine Größe, seinen Standort, seine wirtschaftlichen Verflechtungen oder aus anderen gleich wichtigen Gründen von wirtschaftlicher Bedeutung ist, ist eine besonders erfahrene Person heranzuziehen.“
  * § 106 Abs 2 Satz 3: „Erforderliche Anfragen des Gerichts über diese Eigenschaften sind von den Behörden und den zuständigen gesetzlichen Interessenvertretungen umgehend zu beantworten.“
* **§ 107 EO:**
  * § 107: „Bei der Auswahl des Zwangsverwalters hat das Gericht weiters allfällige besondere Kenntnisse, insbesondere der Betriebswirtschaft sowie des Steuer- und Arbeitsrechts, zu berücksichtigen.“
* **§ 109 EO:**
  * § 109 Abs 1: „Der Zwangsverwalter hat alle zur ordnungsgemäßen und vorteilhaften wirtschaftlichen Nutzung der Liegenschaft dienenden Maßnahmen zu treffen.“
  * § 109 Abs 2 Satz 1: „Der Zwangsverwalter ist kraft seiner Bestellung befugt, alle Nutzungen und Einkünfte sowie die Betriebskosten aus der verwalteten Liegenschaft einzuziehen und darüber zu quittieren.“
  * § 109 Abs 2 Satz 2: „Er kann alle Rechtsgeschäfte und Rechtshandlungen vornehmen und alle Klagen anstrengen, die zur Durchführung der Zwangsverwaltung erforderlich sind, insbesondere auch eine Klage auf Unterlassung schuldhaft schädigender Einwirkungen.“
* **§ 110 EO:**
  * § 110 Satz 1: „Der Verwalter hat dritte Personen, denen Leistungen an den Verpflichteten obliegen, die sich als Einkünfte der verwalteten Liegenschaft darstellen, unter Anschluss einer Ausfertigung der Bestellungsurkunde aufzufordern, diese an den Verwalter zu entrichten.“
  * § 110 Satz 2: „Nach der Aufforderung des Verwalters, Zahlungen nur an ihn zu leisten, können diese nicht mehr gültig an den Verpflichteten leisten.“
  * § 110 Satz 3: „Hierauf ist in der Aufforderung hinzuweisen.“
  * § 110 Satz 4: „Bei früheren Zahlungen einer Schuld an den Verpflichteten wird der Dritte befreit, außer der Zwangsverwalter beweist, dass dem Dritten zur Zeit der Zahlung die Zwangsverwaltung bekannt war.“
* **§ 111 EO:**
  * § 111 Satz 1: „Die Bewilligung der Zwangsverwaltung ist auf die bei Anmerkung der Zwangsverwaltung im Grundbuch bestehenden Miet- und Pachtverträge ohne Einfluss.“
  * § 111 Satz 2: „Der Verwalter kann jedoch solche Verträge unter den sonst hiefür maßgebenden Bedingungen kündigen, Klage wegen Räumung erheben und neue Mietverträge für die ortsübliche Dauer abschließen.“
* **§ 112 EO:**
  * § 112 Abs 1 Satz 1: „Der Verwalter bedarf der Zustimmung des Exekutionsgerichts bei Verfügungen, die nicht zur ordentlichen Verwaltung gehören, insbesondere“
  * § 112 Abs 1 Z 1: „zum Abschluss von Mietverträgen, die auf längere Zeit als die voraussichtliche Dauer der Zwangsverwaltung abgeschlossen werden,“
  * § 112 Abs 1 Z 2: „zur Verpachtung der Liegenschaft oder einzelner Teile derselben und“
  * § 112 Abs 1 Z 3: „zur Verpachtung einzelner oder der gesamten Erträgnisse der Liegenschaft durch öffentliche Versteigerung; die Versteigerung obliegt dem Vollstreckungsorgan nach §§ 277 ff.“
  * § 112 Abs 2: „Soweit dies rechtzeitig möglich ist, hat der Erteilung dieser Zustimmung die Einvernehmung des betreibenden Gläubigers und des Verpflichteten vorauszugehen.“
  * § 112 Abs 3: „Wenn dem für einen Liegenschaftsanteil bestellten Verwalter auch von den übrigen Miteigentümern die Verwaltung übertragen ist, so müssen vor der gerichtlichen Genehmigung von Verfügungen, die nicht innerhalb der ordentlichen Verwaltung gelegen sind, oder anderer Maßregeln von besonderer Wichtigkeit immer auch die von der Zwangsverwaltung nicht betroffenen Miteigentümer über den Antrag des Verwalters einvernommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 106 (0 Treffer), § 107 (1 Treffer), § 109 (44 Treffer), § 110 (5 Treffer), § 111 (14 Treffer), § 112 (11 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 107, OGH **RS0000613** (`ECLI:AT:OGH0002:1963:RS0000613`, 3Ob163/63; 1963-12-04): »Das Gericht hat von Amts wegen einen geeigneten Zwangsverwalter zu ermitteln.« Einordnung: Das Gericht ermittelt den Zwangsverwalter von Amts wegen; deckt sich mit der Auswahl durch das Gericht (`bestellbar106`, `besserGeeignet107`, die das Ergebnis der Ermittlung als Wertungen nehmen). Das Verfahren der Ermittlung ist nicht modelliert.
* § 109, OGH **RS0002559** (`ECLI:AT:OGH0002:1973:RS0002559`, 3Ob66/73; 3Ob152/89 (3Ob153/89); 5Ob209/99t; 5Ob211/99m; 3Ob258/08z; 3Ob91/12x; 2012-06-14): »Die dem Verwalter nach §§ 109 bis 112 EO eingeräumten Befugnisse und Berechtigungen treten mit der Übergabe des den Gegenstand der Zwangsverwaltung bildenden Vermögens an den Verwalter in Kraft (Pollak, System 2. Aufl 947; SZ 10/296; 28/140) und enden mit der rechtskräftigen Einstellung der Zwangsverwaltung (Heller-Berger-Stix, Komm z EO 4. Aufl, 1069). Denn damit erlangt der Verpflichtete nach § 130 Abs 2 EO wieder die Befugnis zur Bewirtschaftung und Benützung seines Vermögens sowie zur Einziehung und Verfügung über die Erträgnisse desselben. Die vorgenannte Gesetzesbestimmung ist allerdings in der Weise ausdehnend auszulegen, daß dem Zwangsverwalter wirtschaftlicher Unternehmungen noch eine angemessene Frist zu deren Übergabe einzuräumen ist. Ab Beendigung der Tätigkeit des Zwangsverwalters gehen nicht nur die Rechte auf die an die Zwangsverwaltungsmasse zu erbringenden Leistungen, sondern auch alle Verpflichtungen, die aus der Masse zu erfüllen sind, auf den Verpflichteten über. Dieser tritt somit von selbst in sämtliche Verbindlichkeiten ein, die während der Zwangsverwaltung vom Verwalter begründet worden sind (Heller-Berger-Stix, Komm z EO 4. Aufl; 1069; ÖRZ 1937,152). Wenn der Zwangsverwalter nach Beendigung der Zwangsverwaltung weiterhin Zahlungen aus Mitteln der Zwangsverwaltungsmasse leistet, so erfüllt er damit Schuldverbindlichkeiten, zu deren Berichtigung er nicht mehr berechtigt ist, er ist daher zum Ersatz des hiedurch bewirkten Abganges verpflichtet (Heller-Berger-Stix, Komm z EO 4. Aufl, 1018). Für die dem Verwalter aufgetragenen Ersätze sieht aber die EO eine Verzinsung nicht vor.« Einordnung: Beginn mit der Übergabe und Ende mit der rechtskräftigen Einstellung, zum früheren § 109 Abs 1 (siehe Spannungen; `befugtNach109`). Die angemessene Frist für die Übergabe von Unternehmen, der Übergang der Verbindlichkeiten auf den Verpflichteten und die Ersatzpflicht des Verwalters sind nicht modelliert.
* § 109, OGH **RS0002573** (`ECLI:AT:OGH0002:1973:RS0002573`, 3Ob66/73; 3Ob91/12x; 2012-06-14): »Ab Übergabe des Gegenstandes der Zwangsverwaltung nach Beendigung der Zwangsverwaltung an den Verpflichteten ist der Zwangsverwalter nicht mehr berechtigt, irgendwelche Verwaltungshandlungen vorzunehmen, insbesondere Zahlungen zu leisten oder soche entgegenzunehmen.« Einordnung: Nach der Beendigung keine Verwaltungshandlungen mehr; in `befugtNach109` nach der Rechtsprechung `ausgeschlossen` nach dem Ende (Eingabe; der Rechtssatz knüpft an die Übergabe an den Verpflichteten an, das Modell an das Ende der Zwangsverwaltung, Folgerung).
* § 109, OGH **RS0116015** (`ECLI:AT:OGH0002:2001:RS0116015`, 3Ob240/01t; 3Ob243/11y; 2012-02-22): »Der Zwangsverwalter hat alle Verfügungen, die der Wirtschaftsbetrieb gewöhnlich mit sich bringt, selbständig zu treffen. Demgemäß ist er auch zur klageweisen Geltendmachung fälliger Mietzinse ohne Genehmigung des Exekutionsgerichts berechtigt. Nichts anderes gilt für Anträge auf Erlassung einstweiliger Verfügungen zur Sicherung von Ansprüchen auf Zahlungen des Bestandzinses, wie etwa auf pfandweise Beschreibung nach § 1101 ABGB.« Einordnung: Verfügungen des gewöhnlichen Wirtschaftsbetriebs trifft der Verwalter ohne Genehmigung; deckt sich mit § 109 Abs 2 Satz 2 und § 112 (`vornahme109` mit `beduerftig112` bei ordentlicher Verwaltung, `vornahme109_beispiele`).
* § 109, OGH **RS0036051** (`ECLI:AT:OGH0002:1994:RS0036051`, 3Ob35/93; 4Ob214/98v; 5Ob303/98i; 1Ob23/01s; 7Ob8/02f; 5Ob12/02d; 8ObS6/05y; 9Ob38/06p; 5Ob239/07v; 5Ob248/09w; 6Ob68/11k; 2011-04-14): »Der Zwangsverwalter ist innerhalb der ihm übertragenen Verwaltung berechtigt und verpflichtet, die Verwaltungsrechte des Verpflichteten auszuüben, er ist der amtliche (gesetzliche) Stellvertreter des Verpflichteten (so schon SZ 64/183). Der Zwangsverwalter ist daher sowohl zu Klagen als auch zur Antragstellung im Verfahren außer Streitsachen berechtigt, um Hindernisse in der Ausübung von Dienstbarkeiten und sonstigen Rechten zu beseitigen.« Einordnung: Der Zwangsverwalter als gesetzlicher Stellvertreter, zu Klagen und Anträgen im Außerstreitverfahren berechtigt; deckt sich mit § 109 Abs 2 Satz 2 (`vornahme109`, ‚erforderlich‘ als Wertung).
* § 109, OGH **RS0123165** (`ECLI:AT:OGH0002:2008:RS0123165`, 5Ob239/07v; 5Ob248/09w; 2009-12-15): »a) Ein Auftrag zur Durchführung von Erhaltungsarbeiten an den Vermieter in einem Verfahren nach §§ 18 ff MRG bildet einen nach § 6 Abs 2 MRG vollstreckbaren Exekutionstitel. An ihn sind bei nachträglicher Begründung von Wohnungseigentum sämtliche Mit- und Wohnungseigentümer der Liegenschaft gebunden. Sie sind Verpflichtete im Exekutionsverfahren. b) Die Vollstreckung eines Auftrags nach § 6 Abs 2 MRG erfolgt ausschließlich durch die Bestellung eines Zwangsverwalters, die sich von der Zwangsverwaltung nach den §§ 97 bis 132 EO nicht nur durch ein anderes Verfahren, sondern auch durch ein anderes Ziel, nämlich die Durchführung der aufgetragenen Arbeiten, unterscheidet. Dem Zwangsverwalter obliegt mit dieser Zweckbestimmung grundsätzlich die ordentliche Verwaltung der Liegenschaft; zu Rechtshandlungen darüber hinaus bedarf er iSd § 112 Abs 1 EO der Zustimmung des Gerichtes. c) Der nach § 6 Abs 2 MRG bestellte Zwangsverwalter ist ab Übergabe der Liegenschaft befugt, alle Rechtshandlungen vorzunehmen, die zur Durchführung der Zwangsverwaltung erforderlich sind. Dazu zählen auch notwendige Klagsführungen. Er hat alle Nutzungen und Einkünfte aus der verwalteten Liegenschaft anstelle des Verpflichteten einzuziehen, wozu nicht nur die Hauptmietzinse zählen, sondern auch sämtliche Einkünfte aus allgemeinen Teilen der Liegenschaft, wie Abstellflächen, Werbeflächen etc. Der Verpflichtete - und damit auch der von ihm bestellte Verwalter - hat sich insoweit nicht nur jeder Verfügung über die Erträgnisse zu enthalten, sondern darf sich auch gegen den Willen des Zwangsverwalters nicht an dessen Geschäftsführung beteiligen. d) Im Rahmen der ihm nach § 6 Abs 2 MRG obliegenden ordentlichen Verwaltung eines im Wohnungseigentum stehenden Hauses hat der Zwangsverwalter auch die Rücklage heranzuziehen. Er kann nicht nur auf die bestehende Rücklage greifen, sondern, sollte diese nicht ausreichen, auch Rücklagenbeiträge in angemessener Höhe festsetzen, vorschreiben und notfalls im Klagsweg eintreiben. e) Nimmt der Zwangsverwalter in einem Verfahren nach § 6 Abs 2 iVm § 19 Abs 2 MRG zur Finanzierung der durchzusetzenden Erhaltungsarbeiten ein Hypothekardarlehen auf, kann er damit die ganze Liegenschaft belasten, also auch alle Miteigentumsanteile von Mit- und Wohnungseigentümern. f) Die Regelung des § 6 Abs 2 vierter Satz MRG, wonach der Zwangsverwalter verlangen kann, ihm die Verwaltung der Mietzinsreserven der zehn vorausgegangenen Kalenderjahre zu übertragen, dient nur dazu, Aufträge zur Durchführung von Erhaltungsarbeiten gemäß § 6 Abs 1 MRG durch die Heranziehung der bezeichneten Mietzinsreserven so wie in einem Verfahren nach §§ 18 ff MRG zu finanzieren; diese Möglichkeit ist obsolet, wenn ein im Mietzinserhöhungsverfahren nach §§ 18, 19 Abs 2 MRG erteilter Auftrag zur Durchführung von Erhaltungsarbeiten zu vollstrecken ist.« Einordnung: Betrifft den Zwangsverwalter nach § 6 Abs 2 MRG, ein anderes Verfahren; für die Zwangsverwaltung nach §§ 97 ff nur als Analogie. Lit b deckt sich mit `vornahme109` (über die ordentliche Verwaltung hinaus Zustimmung nach § 112), lit c mit `befugtNach109` (ab Übergabe, siehe Spannungen) und `einziehung109`. Die übrigen Punkte (Rücklage, Hypothekardarlehen, Mietzinsreserven) sind nicht modelliert.
* § 109, OGH **RS0125673** (`ECLI:AT:OGH0002:2009:RS0125673`, 5Ob248/09w; 2009-12-15): »Im Fall der Zwangsverwaltung der gesamten Liegenschaft liegt die Zuständigkeit jedenfalls hinsichtlich der Betriebskosten und der Beiträge zur Rücklage ausschließlich beim Zwangsverwalter. Ausschließlich dem Zwangsverwalter obliegt die Vorschreibung von Bewirtschaftungskosten und, steht das Haus im Wohnungseigentum, auch die Vorschreibung von Beiträgen zur Rücklage. Dementsprechend kommt ihm in diesen Angelegenheiten auch die alleinige Klagebefugnis zu.« Einordnung: Deckt sich mit `einziehung109` (Betriebskosten `besteht`); dass die Zuständigkeit ausschließlich beim Zwangsverwalter liegt, rechnet für den Verpflichteten `Bestellung99.enthaltungNach99`. Die Beiträge zur Rücklage (WEG) sind nicht modelliert.
* § 109, OGH **RS0002608** (`ECLI:AT:OGH0002:1957:RS0002608`, Bkd45/56; 5Ob270/66; 5Ob58/70; 7Ob669/82; 1Ob606/91; 5Ob303/98i; 1Ob23/01s; 1Ob229/00h; 5Ob12/02d; 9Ob148/03k; 1Ob46/05d; 2Ob45/05i; 3Ob261/05m; 5Ob239/07v; 5Ob248/09w; 2009-12-15): »Zur Frage der rechtlichen Stellung des Zwangsverwalters (mit Literatur und Judikaturzitaten).« Einordnung: Ein Hinweis ohne eigenen Rechtssatz; nicht modelliert.
* § 109, OGH **RS0120508** (`ECLI:AT:OGH0002:2006:RS0120508`, 3Ob278/05m; 3Ob258/08z; 2008-12-17): »Die in § 99 Abs 1 EO vorgesehene Verständigung des Verpflichteten, dass er sich jeder Verfügung über die von der Exekution betroffenen Gegenstände zu enthalten habe und sich an der Geschäftsführung des Verwalters gegen dessen Willen nicht beteiligen dürfe, hat für die Zwangsverwaltung keine eigene Wirkung, sondern nur die Bedeutung einer Belehrung. Die Befugnis des Verwalters zur Verwaltung beginnt gemäß § 109 Abs 1 EO erst mit der Übergabe der Liegenschaft an den Verwalter, dies aber unabhängig davon, ob dem Verpflichteten die Exekutionsbewilligung und die erwähnte Verständigung zugestellt wurden.« Einordnung: Siehe Spannungen (Beginn der Befugnisse mit der Übergabe, `befugtNach109`); die Wirkung der Verständigung rechnet `Bestellung99.enthaltungNach99`.
* § 109, OGH **RS0114866** (`ECLI:AT:OGH0002:2001:RS0114866`, 1Ob23/01s; 1Ob182/01y; 3Ob180/01v; 3Ob14/08t; 1Ob21/08g; 2008-05-08): »Der Verpflichtete wird weder durch die Bewilligung der Zwangsverwaltung noch durch die Einführung des Zwangsverwalters geschäftsunfähig oder prozessunfähig. Von anhängigen Zivilverfahren ist der Zwangsverwalter zu verständigen. Es steht ihm frei, in diese an Stelle des Verpflichteten einzutreten.« Einordnung: Geschäfts- und Prozessfähigkeit des Verpflichteten und der Eintritt des Verwalters in anhängige Verfahren; Prozessrecht, nicht modelliert.
* § 109, OGH **RS0002837** (`ECLI:AT:OGH0002:1987:RS0002837`, 3Ob71/87 (3Ob72/87); 5Ob303/98i; 3Ob14/08t; 2008-05-08): »Nach Wirksamwerden der einstweiligen Verwaltung iSd §§ 158 ff EO (spätestens ab der Zustellung des Verfügungsverbotes nach § 99 Abs 1 EO) kann der Verpflichtete keine auch für den Ersteher verbindlichen Bestandverträge mehr abschließen. Der Abschluss neuer Bestandverträge obliegt gem § 109 Abs 2 und 3 EO ausschließlich dem einstweiligen Verwalter.« Einordnung: Zur einstweiligen Verwaltung nach §§ 158 ff und zum früheren § 109 Abs 2 und 3; als Analogie deckt sie sich mit `unberuehrtNach111` nach der Rechtsprechung (später geschlossene Bestandverträge des Verpflichteten binden nicht).
* § 110, OGH **RS0002823** (`ECLI:AT:OGH0002:1955:RS0002823`, 1Ob343/55; 7Ob27/56; 9ObA85/91; 1Ob23/01s; 1Ob229/00h; 8ObS6/05y; 9Ob10/10a; 6Ob101/15v; 7Ob50/18f; 2018-05-24): »Eine vor Einführung des Zwangsverwalters (nach Bewilligung der Zwangsverwaltung) durch den Verpflichteten eingebrachte Klage, die Ansprüche der zwangsverwalteten Masse betrifft, ist nicht nichtig, sondern fortzusetzen, wobei das Klagebegehren dahingehend zu modifizieren ist, dass der Klagsbetrag zu Handen des Zwangsverwalters zu bezahlen sei.« Einordnung: Eine Klage des Verpflichteten vor der Einführung des Verwalters ist fortzusetzen, Zahlung zu Handen des Verwalters; Prozessrecht, nicht modelliert.
* § 110, OGH **RS0116015** (`ECLI:AT:OGH0002:2001:RS0116015`, 3Ob240/01t; 3Ob243/11y; 2012-02-22): »Der Zwangsverwalter hat alle Verfügungen, die der Wirtschaftsbetrieb gewöhnlich mit sich bringt, selbständig zu treffen. Demgemäß ist er auch zur klageweisen Geltendmachung fälliger Mietzinse ohne Genehmigung des Exekutionsgerichts berechtigt. Nichts anderes gilt für Anträge auf Erlassung einstweiliger Verfügungen zur Sicherung von Ansprüchen auf Zahlungen des Bestandzinses, wie etwa auf pfandweise Beschreibung nach § 1101 ABGB.« Einordnung: Wie zu § 109 (Mietzinsklage ohne Genehmigung, `vornahme109_beispiele`).
* § 110, OGH **RS0119979** (`ECLI:AT:OGH0002:2005:RS0119979`, 1Ob46/05d; 2Ob45/05i; 3Ob261/05m; 2005-11-24): »Nach der Übergabe des Exekutionsobjekts an den Zwangsverwalter kann der Mieter eines Bestandobjekts auf der verwalteten Liegenschaft gegen Mietzinsforderungen des Verpflichteten als Vermieter jedenfalls mit Forderungen aufrechnen, die gegen den Verpflichteten bereits bestanden. Diese Aufrechnungsbefugnis betrifft auch Mietzinsforderungen, die erst nach der Übergabe des Exekutionsobjekts an den Zwangsverwalter entstanden.« Einordnung: Aufrechnung des Mieters mit Forderungen gegen den Verpflichteten; die Aufrechnung ist nicht modelliert (`befreitNach110` rechnet nur Zahlungen).
* § 110, OGH **RS0010765** (`ECLI:AT:OGH0002:1993:RS0010765`, 5Ob1071/93; 1993-10-12): »Gemäß § 109 Abs 1 EO treten die dem Verwalter zustehenden geschäftlichen Befugnisse und Berechtigungen mit der Übergabe der Liegenschaft an ihn in Kraft. Sowohl deswegen als auch nach der Bestimmung des § 132 Z 1 EO, die ein Rekursrecht gegen Beschlüsse nach § 110 EO ( Aufforderung an Dritte, denen Leistungen an den Verpflichteten obliegen, die rückständigen sowie die bis zur Einstellung der Zwangsverwaltung fällig werdenden Leistungen an den Verwalter zu entrichten ) ausschließt, steht dem bestellten Verwalter, dem die Liegenschaft noch nicht übergeben wurde, kein Rekursrecht gegen einen - gar nicht an ihn gerichteten und seine Rechtsstellung nicht beeinträchtigenden - Beschluß gem § 110 EO zu.« Einordnung: Zum früheren § 109 Abs 1 (Befugnisse ab Übergabe, siehe Spannungen, `befugtNach109`); das Rekursrecht nach § 132 Z 1 ist nicht modelliert.
* § 110, OGH **RS0002580** (`ECLI:AT:OGH0002:1938:RS0002580`, 3Ob915/37; 1938-06-08): »Die einem Liegenschaftsmiteigentümer vom anderen erteilte Verwaltungsvollmacht ruht, wenn beide Liegenschaftshälften in Zwangsverwaltung gezogen sind.« Einordnung: Die Verwaltungsvollmacht unter Miteigentümern ruht; nicht modelliert (§ 112 Abs 3 rechnet nur die Einvernehmung, `einvernehmung112`).
* § 111, OGH **RS0116015** (`ECLI:AT:OGH0002:2001:RS0116015`, 3Ob240/01t; 3Ob243/11y; 2012-02-22): »Der Zwangsverwalter hat alle Verfügungen, die der Wirtschaftsbetrieb gewöhnlich mit sich bringt, selbständig zu treffen. Demgemäß ist er auch zur klageweisen Geltendmachung fälliger Mietzinse ohne Genehmigung des Exekutionsgerichts berechtigt. Nichts anderes gilt für Anträge auf Erlassung einstweiliger Verfügungen zur Sicherung von Ansprüchen auf Zahlungen des Bestandzinses, wie etwa auf pfandweise Beschreibung nach § 1101 ABGB.« Einordnung: Wie zu § 109 (Mietzinsklage und einstweilige Verfügung ohne Genehmigung, `vornahme109_beispiele`).
* § 111, OGH **RS0002660** (`ECLI:AT:OGH0002:1966:RS0002660`, 5Ob270/66; 7Ob669/82; 3Ob556/89; 5Ob303/98i; 1Ob23/01s; 1Ob229/00h; 3Ob52/01w; 6Ob68/11k; 2011-04-14): »Zur Aufkündigung einer Wohnung in einem unter Zwangsverwaltung stehenden Haus ist an Stelle des Vermieters nur der Zwangsverwalter berechtigt. Dies gilt auch, wenn über das Vermögen des Hauseigentümers der Konkurs eröffnet wurde und das Haus zur Masse gehört. Dem Masseverwalter fehlt nicht die Aktivlegitimation zur Kündigung, sondern die Verfügungsbefugnis. Dieser Mangel ist von amtswegen wahrzunehmen. Die mangelnde Verfügungsberechtigung des Masseverwalter (zur Aufkündigung) kann nicht nach §§ 6 7 ZPO saniert werden.« Einordnung: Siehe Spannungen (nur der Zwangsverwalter kündigt, `beendigungNach111`). Konkurs des Hauseigentümers und die Sanierung nach §§ 6 und 7 ZPO sind nicht modelliert.
* § 111, OGH **RS0002837** (`ECLI:AT:OGH0002:1987:RS0002837`, 3Ob71/87 (3Ob72/87); 5Ob303/98i; 3Ob14/08t; 2008-05-08): »Nach Wirksamwerden der einstweiligen Verwaltung iSd §§ 158 ff EO (spätestens ab der Zustellung des Verfügungsverbotes nach § 99 Abs 1 EO) kann der Verpflichtete keine auch für den Ersteher verbindlichen Bestandverträge mehr abschließen. Der Abschluss neuer Bestandverträge obliegt gem § 109 Abs 2 und 3 EO ausschließlich dem einstweiligen Verwalter.« Einordnung: Wie zu § 109 (Analogie zu `unberuehrtNach111`).
* § 111, OGH **RS0002657** (`ECLI:AT:OGH0002:1990:RS0002657`, 5Ob601/90; 6Ob116/05k; 2006-11-30): »Bei der Abtretung künftiger Bestandzinsforderungen ist zu berücksichtigen, daß der Gesetzgeber in die allgemeinen Regeln hinsichtlich der Rechtswirkungen von Vereinbarungen und Rechtshandlungen in Ansehung künftig fälliger Bestandzinse eingegriffen hat. So schränkt § 1102 ABGB ausdrücklich die Wirkung von Bestandzinsvorauszahlungen späteren Hypothekargläubigern sowie dem Erwerber der Liegenschaft gegenüber insofern ein, als - mangels grundbücherlicher Ersichtlichmachung - Vorauszahlungen über eine Zahlungsperiode hinaus diesen gegenüber unwirksam sind und analoge Anwendbarkeit auf alle Fälle in welchen Gläubiger des Bestandgebers aus den künftigen Bestandzinsen nicht Befriedigung erlangen könnten, weil der Bestandgeber auf Grund einer (nach allgemeinen Regeln sonst gültigen) Vereinbarung in Ansehung der Zahlung der künftigen Bestandzinse nicht mehr in der Lage wäre, von Bestandnehmer Zahlung zu verlangen.« Einordnung: Abtretung künftiger Bestandzinse und § 1102 ABGB; deckt sich in der Richtung mit RS0002665 (`befreitNach110` nach der Rechtsprechung). Die Abtretung selbst rechnet für die Erträgnisse `Ertraege113.nurRest119`; § 1102 ABGB ist nicht modelliert.
* § 111, OGH **RS0119979** (`ECLI:AT:OGH0002:2005:RS0119979`, 1Ob46/05d; 2Ob45/05i; 3Ob261/05m; 2005-11-24): »Nach der Übergabe des Exekutionsobjekts an den Zwangsverwalter kann der Mieter eines Bestandobjekts auf der verwalteten Liegenschaft gegen Mietzinsforderungen des Verpflichteten als Vermieter jedenfalls mit Forderungen aufrechnen, die gegen den Verpflichteten bereits bestanden. Diese Aufrechnungsbefugnis betrifft auch Mietzinsforderungen, die erst nach der Übergabe des Exekutionsobjekts an den Zwangsverwalter entstanden.« Einordnung: Wie zu § 110 (Aufrechnung, nicht modelliert).
* § 111, OGH **RS0002665** (`ECLI:AT:OGH0002:1933:RS0002665`, 2Ob1113/33; 3Ob261/05m; 2005-11-24): »Bei der Zwangsverwaltung einer Liegenschaft wird durch eine für mehr als einen Zinstermin geleistete Vorauszahlung der Mieter nur im Falle der bücherlichen Anmerkung der Vorauszahlung bei dem eingetragenen Bestandrecht befreit. Der Zwangsverwalter ist berechtigt, die Unwirksamkeit der Vorauszahlung geltend zu machen.« Einordnung: Siehe Spannungen (Vorauszahlung nur bei bücherlicher Anmerkung, `befreitNach110`).
* § 111, OGH **RS0002596** (`ECLI:AT:OGH0002:1952:RS0002596`, 2Ob228/52; 1Ob46/05d; 3Ob261/05m; 2005-11-24): »Dem Zwangsverwalter kann eine Zinsvorauszahlung nur entgegengehalten werden, wenn sie im Grundbuch angemerkt ist. Wenn ein Mieter selbst einen Teil der Wiederinstandsetzung eines zerstörten Hauses unter Anrechnung seiner Leistung als Zinsvorauszahlung übernimmt, dann kann der Zwangsverwalter den Kündigungsgrund nach § 19 Abs 2 Z 1 MG nicht geltend machen, da ihm die Aufwendungen (Instandsetzungskosten) als Gegenforderung entgegengehalten werden können.« Einordnung: Erster Satz wie RS0002665 (siehe Spannungen, `befreitNach110`); die Gegenforderung aus der Wiederinstandsetzung und § 19 MG sind nicht modelliert.
* § 111, OGH **RS0115476** (`ECLI:AT:OGH0002:2001:RS0115476`, 1Ob229/00h; 2001-05-29): »Ein vom Verpflichteten während aufrechter Zwangsverwaltung geschlossener Bestandvertrag ist nur relativ unwirksam. Der Bestandnehmer des Verpflichteten muss einem Bestandnehmer weichen, der sein Recht aus einem während der Dauer der Zwangsverwaltung mit dem Zwangsverwalter geschlossenen Bestandvertrag ableiten kann.« Einordnung: Siehe Spannungen (relative Unwirksamkeit, `unberuehrtNach111`).
* § 111, OGH **RS0115223** (`ECLI:AT:OGH0002:2001:RS0115223`, 3Ob52/01w; 2001-04-25): »Dem Masseverwalter steht selbst vor Einleitung eines die verwaltete Liegenschaft erfassenden Verwertungsverfahrens im Konkurs ein Rechtsmittel gegen die gerichtliche Genehmigung einer Zwangsverwaltungsmaßnahme zu (hier: Mietvertrag).« Einordnung: Rechtsmittel des Masseverwalters gegen die Genehmigung; Verfahren, nicht modelliert.
* § 111, OGH **RS0002532** (`ECLI:AT:OGH0002:1952:RS0002532`, 2Ob409/52; 4Ob214/98v; 1998-09-28): »Die Räumung einer zwangsverwalteten Liegenschaft von der Lebensgefährtin des Verpflichteten kann durch den Zwangsverwalter nur dadruch bewirkt werden, daß er einen Räumungsauftrag nch § 105 Abs 1 EO gegen den Verpflichteten erwirkt. Die Räumungsklage gegen die Lebensgefährtin allein könnte nur vom Verpflichteten erhoben werden.« Einordnung: Gegen eine Person ohne Bestandvertrag räumt der Zwangsverwalter nur über einen Räumungsauftrag nach § 105 Abs 1; `beendigungNach111` erfasst nur Vertragsparteien, nicht modelliert.
* § 112, OGH **RS0002852** (`ECLI:AT:OGH0002:1982:RS0002852`, 3Ob54/81; 5Ob303/98i; 5Ob12/02d; 3Ob131/18p; 2018-08-14): »Nach Bewilligung der Zwangsverwaltung einer Liegenschaft (Zustellung des Vollzugsbeschlusses des Exekutionsgerichtes) kann der Verpflichtete eine Abtretung (Verpfändung) von Hauptmietzinsen der Liegenschaft nicht mehr rechtsgültig vornehmen; dies kann nach § 112 Abs 1 EO während der Zwangsverwaltung nur der Zwangsverwalter mit Genehmigung des Exekutionsgerichtes. Nach der Bewilligung der Zwangsverwaltung, aber vor der Einführung des Zwangsverwalters, kann zwar noch der Verpflichtete eine Abtretung der Hauptmietzinse, rechtsgültig vornehmen, jedoch ist dazu Genehmigung des Exekutionsgerichtes notwendig.« Einordnung: Die Abtretung von Hauptmietzinsen nach der Bewilligung nur durch den Verwalter mit Genehmigung; deckt sich mit `beduerftig112` (eine Verfügung außerhalb der ordentlichen Verwaltung, `ja`). Die Abtretung durch den Verpflichteten vor der Einführung rechnet `Bestellung99.enthaltungNach99`.
* § 112, OGH **RS0116015** (`ECLI:AT:OGH0002:2001:RS0116015`, 3Ob240/01t; 3Ob243/11y; 2012-02-22): »Der Zwangsverwalter hat alle Verfügungen, die der Wirtschaftsbetrieb gewöhnlich mit sich bringt, selbständig zu treffen. Demgemäß ist er auch zur klageweisen Geltendmachung fälliger Mietzinse ohne Genehmigung des Exekutionsgerichts berechtigt. Nichts anderes gilt für Anträge auf Erlassung einstweiliger Verfügungen zur Sicherung von Ansprüchen auf Zahlungen des Bestandzinses, wie etwa auf pfandweise Beschreibung nach § 1101 ABGB.« Einordnung: Wie zu § 109 (ordentliche Verwaltung ohne Genehmigung).
* § 112, OGH **RS0123165** (`ECLI:AT:OGH0002:2008:RS0123165`, 5Ob239/07v; 5Ob248/09w; 2009-12-15): »a) Ein Auftrag zur Durchführung von Erhaltungsarbeiten an den Vermieter in einem Verfahren nach §§ 18 ff MRG bildet einen nach § 6 Abs 2 MRG vollstreckbaren Exekutionstitel. An ihn sind bei nachträglicher Begründung von Wohnungseigentum sämtliche Mit- und Wohnungseigentümer der Liegenschaft gebunden. Sie sind Verpflichtete im Exekutionsverfahren. b) Die Vollstreckung eines Auftrags nach § 6 Abs 2 MRG erfolgt ausschließlich durch die Bestellung eines Zwangsverwalters, die sich von der Zwangsverwaltung nach den §§ 97 bis 132 EO nicht nur durch ein anderes Verfahren, sondern auch durch ein anderes Ziel, nämlich die Durchführung der aufgetragenen Arbeiten, unterscheidet. Dem Zwangsverwalter obliegt mit dieser Zweckbestimmung grundsätzlich die ordentliche Verwaltung der Liegenschaft; zu Rechtshandlungen darüber hinaus bedarf er iSd § 112 Abs 1 EO der Zustimmung des Gerichtes. c) Der nach § 6 Abs 2 MRG bestellte Zwangsverwalter ist ab Übergabe der Liegenschaft befugt, alle Rechtshandlungen vorzunehmen, die zur Durchführung der Zwangsverwaltung erforderlich sind. Dazu zählen auch notwendige Klagsführungen. Er hat alle Nutzungen und Einkünfte aus der verwalteten Liegenschaft anstelle des Verpflichteten einzuziehen, wozu nicht nur die Hauptmietzinse zählen, sondern auch sämtliche Einkünfte aus allgemeinen Teilen der Liegenschaft, wie Abstellflächen, Werbeflächen etc. Der Verpflichtete - und damit auch der von ihm bestellte Verwalter - hat sich insoweit nicht nur jeder Verfügung über die Erträgnisse zu enthalten, sondern darf sich auch gegen den Willen des Zwangsverwalters nicht an dessen Geschäftsführung beteiligen. d) Im Rahmen der ihm nach § 6 Abs 2 MRG obliegenden ordentlichen Verwaltung eines im Wohnungseigentum stehenden Hauses hat der Zwangsverwalter auch die Rücklage heranzuziehen. Er kann nicht nur auf die bestehende Rücklage greifen, sondern, sollte diese nicht ausreichen, auch Rücklagenbeiträge in angemessener Höhe festsetzen, vorschreiben und notfalls im Klagsweg eintreiben. e) Nimmt der Zwangsverwalter in einem Verfahren nach § 6 Abs 2 iVm § 19 Abs 2 MRG zur Finanzierung der durchzusetzenden Erhaltungsarbeiten ein Hypothekardarlehen auf, kann er damit die ganze Liegenschaft belasten, also auch alle Miteigentumsanteile von Mit- und Wohnungseigentümern. f) Die Regelung des § 6 Abs 2 vierter Satz MRG, wonach der Zwangsverwalter verlangen kann, ihm die Verwaltung der Mietzinsreserven der zehn vorausgegangenen Kalenderjahre zu übertragen, dient nur dazu, Aufträge zur Durchführung von Erhaltungsarbeiten gemäß § 6 Abs 1 MRG durch die Heranziehung der bezeichneten Mietzinsreserven so wie in einem Verfahren nach §§ 18 ff MRG zu finanzieren; diese Möglichkeit ist obsolet, wenn ein im Mietzinserhöhungsverfahren nach §§ 18, 19 Abs 2 MRG erteilter Auftrag zur Durchführung von Erhaltungsarbeiten zu vollstrecken ist.« Einordnung: Wie zu § 109 (Analogie; lit b deckt sich mit `vornahme109`).
* § 112, OGH **RS0115224** (`ECLI:AT:OGH0002:2001:RS0115224`, 3Ob52/01w; 2001-04-25): »Das Exekutionsgericht hat im Verfahren nach § 112 EO nicht allfällige Anfechtungssachverhalte nach den Tatbeständen der §§ 29 ff KO zu prüfen.« Einordnung: Das Exekutionsgericht prüft keine Anfechtung nach der Konkursordnung; Verfahren, nicht modelliert.
* § 112, OGH **RS0115223** (`ECLI:AT:OGH0002:2001:RS0115223`, 3Ob52/01w; 2001-04-25): »Dem Masseverwalter steht selbst vor Einleitung eines die verwaltete Liegenschaft erfassenden Verwertungsverfahrens im Konkurs ein Rechtsmittel gegen die gerichtliche Genehmigung einer Zwangsverwaltungsmaßnahme zu (hier: Mietvertrag).« Einordnung: Wie zu § 111 (nicht modelliert).
* § 112, OGH **RS0002670** (`ECLI:AT:OGH0002:1963:RS0002670`, 5Ob303/63; 4Ob586/71; 3Ob52/01w; 2001-04-25): »Der Zwangsverwalter kann ohne gerichtliche Genehmigung nur Mietverträge zu den üblichen Bedingungen und auf die übliche Dauer abschließen.« Einordnung: Siehe Spannungen (ohne Genehmigung nur übliche Bedingungen und Dauer, `mietvertragNach111`).
* § 112, OGH **RS0002544** (`ECLI:AT:OGH0002:1973:RS0002544`, 3Ob205/73; 1Ob23/01s; 2001-03-27): »Die Zwangsverwaltung der Mietrechte des Verpflichteten an Räumen, die ihm zum Betriebe eines Unternehmens dienen, schließt nicht aus, daß ihm diese Räume zu diesem Zwecke erhalten bleiben. Der Verpflichtete kann diese Räume von Zwangsverwalter in Bestand nehmen. Der Abschluß eines solchen Bestandvertrages zwischen dem Zwangsverwalter und dem Verpflichteten ist nur mit Zustimmung des Exekutionsgerichtes zulässig. Dies gilt auch für die bloße Überlassung von Räumen an den Verpflichteten gegen ein Benützungsentgelt (Heller-Berger-Stix 1004 f; vgl auch JBl 1934,214).« Einordnung: Ein Bestandvertrag mit dem Verpflichteten nur mit Zustimmung; deckt sich mit `beduerftig112` (außerhalb der ordentlichen Verwaltung). Die Zwangsverwaltung von Mietrechten ist nicht modelliert.
* § 112, OGH **RS0002673** (`ECLI:AT:OGH0002:1973:RS0002673`, 3Ob205/73; 1973-12-18): »Bei einer Zwangsverwaltung eines Miet- und Fruchtgenußrechtes auf Räume, die der Verpflichtete zum Betrieb eines Unternehmens im Sinne § 331 EO benützt, bedarf die Entscheidung des Zwangsverwalters, ob die Geschäftsräume dem Verpflichteten gegen Entgelt zu belassen oder ihm zu entziehen sind, der Zustimmung gemäß § 112 EO des Exekutionsgerichtes. Es darf dem Entzug der Räume nur genehmigen, wenn diese Maßnahme zum Zweck einer wesentlich günstigeren Ertragserzielung unumgänglich sein sollte, oder wenn der Verpflichtete nicht zur Bezahlung eines angemessenen Mietzinses oder Benützungsentgeltes bereit sein sollte. Der Entzug der Betriebsräume darf nur als unumgängliche Maßnahme der Verwertung und nicht in schikanöser Absicht oder zur Ausübung eines wirtschaftlichen Druckes, z. B. durch Behinderung der Fortführung eines nach § 341 EO unpfändbaren Unternehmens, vorgenommen werden.« Einordnung: Der Entzug der Geschäftsräume bedarf der Zustimmung; deckt sich mit `beduerftig112`. Die Maßstäbe der Genehmigung (günstigere Ertragserzielung, kein Schikanezweck) sind nicht modelliert.
* § 112, OGH **RS0002668** (`ECLI:AT:OGH0002:1972:RS0002668`, 7Ob12/72; 1972-01-26): »Der Abschluß eines Mietvertrages mit unüblichen Bedingungen (hier Vereinbarung eines Mietzinses, der einen Bruchteil des zulässigen Mietzinses beträgt, sowie eines Rechtes des Mieters auf Umgestaltung der Wohnung) bedarf als Maßregel von besonderer Wichtigkeit der Zustimmung des Exekutionsgerichts und ist mangels einer derartigen Zustimmung nichtig.« Einordnung: Siehe Spannungen (Nichtigkeit ohne Zustimmung, `gueltigNach112`).
* § 112, OGH **RS0002677** (`ECLI:AT:OGH0002:1955:RS0002677`, 4Ob168/54 (4Ob169/54); 1955-01-25): »Geltendmachung des Lohnanspruches des Zwangsverwalters für über seine Verwaltertätigkeit hinausgehenden Leistungen nach Aufhebung der Zwangsverwaltung im ordentlichen Rechtsweg gegen alle Miteigentümer, auch wenn Zwangsverwaltung nur über die Anteile eines Miteigentümers verhängt wurde. (Verwaltung der nicht zwangsverwalteten Liegenschaftsanteile der anderen Miteigentümer).« Einordnung: Der Lohn für die Verwaltung der Anteile der anderen Miteigentümer (vgl. § 112 Abs 3) im ordentlichen Rechtsweg; nicht modelliert.

## Spannungen

### Die Befugnisse beginnen erst mit der Übergabe der Liegenschaft
**Art:** Novelle

**Wortlaut:** § 109 Abs 2 Satz 1 EO: „Der Zwangsverwalter ist kraft seiner Bestellung befugt, alle Nutzungen und Einkünfte sowie die Betriebskosten aus der verwalteten Liegenschaft einzuziehen und darüber zu quittieren.“ (`NOR40233677`, in Kraft seit 1. Juli 2021)

**Rechtsprechung:** OGH RS0120508, 3Ob278/05m, 2008-12-17: »Die Befugnis des Verwalters zur Verwaltung beginnt gemäß § 109 Abs 1 EO erst mit der Übergabe der Liegenschaft an den Verwalter, dies aber unabhängig davon, ob dem Verpflichteten die Exekutionsbewilligung und die erwähnte Verständigung zugestellt wurden.« Ebenso OGH RS0002559 (zuletzt 3Ob91/12x, 2012-06-14) und RS0010765 zum früheren § 109 Abs 1.

**Modell:** Der geltende Text knüpft an die Bestellung an; über § 79 Abs 4 gilt § 81a Abs 1 (Zustellung des Bestellungsbeschlusses, `Taetigkeit81.befugt81a`). Die Rechtssätze sind zur Fassung vor dem 1. Juli 2021 ergangen. `befugtNach109` rechnet beide Sichten, `befugt109_beispiele` zeigt den Unterschied (zugestellt, nicht übergeben: `offen`), `befugt109_rechtsprechung_spaeter` den Zusammenhang für alle Tage.

### Eine Vorauszahlung für mehrere Zinstermine befreit nur bei bücherlicher Anmerkung
**Art:** Einschränkung

**Wortlaut:** § 110 Satz 4 EO: „Bei früheren Zahlungen einer Schuld an den Verpflichteten wird der Dritte befreit, außer der Zwangsverwalter beweist, dass dem Dritten zur Zeit der Zahlung die Zwangsverwaltung bekannt war.“ (`NOR40096272`)

**Rechtsprechung:** OGH RS0002665, 2Ob1113/33, 2005-11-24: »Bei der Zwangsverwaltung einer Liegenschaft wird durch eine für mehr als einen Zinstermin geleistete Vorauszahlung der Mieter nur im Falle der bücherlichen Anmerkung der Vorauszahlung bei dem eingetragenen Bestandrecht befreit.«

**Modell:** `befreitNach110` befreit nach dem Wortlaut jede frühere Zahlung ohne bewiesene Kenntnis, nach der Rechtsprechung eine nicht angemerkte Vorauszahlung für mehrere Termine nie; `befreit110_spannung` zeigt den Unterschied.

### Ein später geschlossener Bestandvertrag des Verpflichteten ist relativ unwirksam
**Art:** Ergänzung

**Wortlaut:** § 111 Satz 1 EO: „Die Bewilligung der Zwangsverwaltung ist auf die bei Anmerkung der Zwangsverwaltung im Grundbuch bestehenden Miet- und Pachtverträge ohne Einfluss.“ (`NOR40233678`)

**Rechtsprechung:** OGH RS0115476, 1Ob229/00h, 2001-05-29: »Ein vom Verpflichteten während aufrechter Zwangsverwaltung geschlossener Bestandvertrag ist nur relativ unwirksam.«

**Modell:** Zu Verträgen nach der Anmerkung sagt Satz 1 nichts; `unberuehrtNach111` folgt nach der Rechtsprechung der relativen Unwirksamkeit (`ausgeschlossen`), `unberuehrt111_beispiele` zeigt den Unterschied. Dass der Rechtssatz an die ‚aufrechte Zwangsverwaltung‘ anknüpft, das Modell an die Anmerkung, ist Folgerung.

### Zur Kündigung ist nur der Zwangsverwalter berechtigt
**Art:** Ergänzung

**Wortlaut:** § 111 Satz 2 EO: „Der Verwalter kann jedoch solche Verträge unter den sonst hiefür maßgebenden Bedingungen kündigen, Klage wegen Räumung erheben und neue Mietverträge für die ortsübliche Dauer abschließen.“ (`NOR40233678`)

**Rechtsprechung:** OGH RS0002660, 5Ob270/66, 2011-04-14: »Zur Aufkündigung einer Wohnung in einem unter Zwangsverwaltung stehenden Haus ist an Stelle des Vermieters nur der Zwangsverwalter berechtigt.«

**Modell:** Satz 2 gibt dem Verwalter die Befugnis, ohne sie dem Verpflichteten zu nehmen (kein ‚nur‘); `beendigungNach111` schließt nach der Rechtsprechung die Kündigung durch den Verpflichteten aus, `beendigung111_beispiele` zeigt den Unterschied.

### Ohne Genehmigung nur Mietverträge auf die übliche Dauer
**Art:** Einschränkung

**Wortlaut:** § 112 Abs 1 Z 1 EO: „zum Abschluss von Mietverträgen, die auf längere Zeit als die voraussichtliche Dauer der Zwangsverwaltung abgeschlossen werden,“ (`NOR40237086`)

**Rechtsprechung:** OGH RS0002670, 5Ob303/63, 2001-04-25: »Der Zwangsverwalter kann ohne gerichtliche Genehmigung nur Mietverträge zu den üblichen Bedingungen und auf die übliche Dauer abschließen.«

**Modell:** Ein Mietvertrag über der ortsüblichen, aber nicht über der voraussichtlichen Dauer ist nach dem Wortlaut weder von § 111 Satz 2 noch von § 112 Abs 1 Z 1 erfasst (‚nicht geregelt‘), nach der Rechtsprechung ohne Genehmigung ausgeschlossen (`mietvertragNach111`, `mietvertrag111_beispiele`). Die üblichen Bedingungen gehen als ordentliche Verwaltung in `beduerftig112` ein.

### Ein Mietvertrag mit unüblichen Bedingungen ist ohne Zustimmung nichtig
**Art:** Ergänzung

**Wortlaut:** § 112 Abs 1 Satz 1 EO: „Der Verwalter bedarf der Zustimmung des Exekutionsgerichts bei Verfügungen, die nicht zur ordentlichen Verwaltung gehören, insbesondere“ (`NOR40237086`)

**Rechtsprechung:** OGH RS0002668, 7Ob12/72, 1972-01-26: »Der Abschluß eines Mietvertrages mit unüblichen Bedingungen (hier Vereinbarung eines Mietzinses, der einen Bruchteil des zulässigen Mietzinses beträgt, sowie eines Rechtes des Mieters auf Umgestaltung der Wohnung) bedarf als Maßregel von besonderer Wichtigkeit der Zustimmung des Exekutionsgerichts und ist mangels einer derartigen Zustimmung nichtig.«

**Modell:** Über die Folge der fehlenden Zustimmung sagt § 112 nichts; `gueltigNach112` folgt für Mietverträge nach der Rechtsprechung der Nichtigkeit, `gueltig112_spannung` zeigt den Unterschied. Für andere Verfügungen sagt der Rechtssatz nichts.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚auch‘ (§ 106 Abs 1) und § 79 Abs 4:** Ob § 106 die Anforderungen der §§ 80 bis 80b ergänzt oder ‚anderes anordnet‘, ist Wertung (`bestellbar106`); ergänzt er sie, schließt jeder Mangel nach § 80 auch hier aus (`bestellbar106_mit_80`).
* **‚kraft seiner Bestellung‘ (§ 109 Abs 2 Satz 1):** Der Text nennt keinen Tag; das Modell nimmt über § 79 Abs 4 den Tag der Zustellung des Bestellungsbeschlusses (§ 81a Abs 1).
* **Aufforderung ohne Urkunde oder Hinweis (§ 110 Satz 1 und 3):** Ob die Wirkung des Satzes 2 auch eine Aufforderung ohne Ausfertigung der Bestellungsurkunde oder ohne Hinweis trifft, sagt der Text nicht (`befreitNach110`: `offen`). Am Tag der Aufforderung ist die Reihenfolge unbekannt (`offen`).
* **Ortsübliche und voraussichtliche Dauer (§ 111 Satz 2, § 112 Abs 1 Z 1):** Liegt ein Vertrag bis zur ortsüblichen, aber über der voraussichtlichen Dauer, gibt § 111 die Befugnis und § 112 verlangt die Zustimmung; welche Bestimmung vorgeht, ist Lesart (`Lesart111`, `mietvertrag111_beispiele`). Ob ein unbefristeter Mietvertrag ‚auf längere Zeit‘ geschlossen ist, ist Wertung (`beduerftig112`: `offen`).
* **‚obliegt dem Vollstreckungsorgan‘ (§ 112 Abs 1 Z 3):** kein ‚nur‘; zum Verwalter sagt der Halbsatz nichts (`versteigerung112`).
* **‚immer‘ (§ 112 Abs 3):** Die Miteigentümer sind auch dann einzuvernehmen, wenn es nicht rechtzeitig möglich ist (`einvernehmung112_immer`); Abs 3 reicht mit den ‚anderen Maßregeln von besonderer Wichtigkeit‘ weiter als Abs 2.

## Befunde

Das Modul `Zwangsverwalter106` bildet §§ 106, 107 und 109 bis 112 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Person (`bestellbar106_mit_80`, `bestellbar106_ohne_kenntnisse`, `bestellbar106_beispiele`):** Für alle Personen schließt ein Mangel nach §§ 80 bis 80b die Bestellung aus, wenn § 106 nichts anderes anordnet; ohne Kenntnisse der Liegenschaftsverwaltung ist sie stets ausgeschlossen. Bei einem Unternehmen von wirtschaftlicher Bedeutung genügt eine erfahrene, nicht besonders erfahrene Person nicht.
* **Auswahl (`besserGeeignet107_ausschlag`, `kenntnisse107_beispiele`):** Sind alle übrigen Kriterien gleich, gibt § 107 für alle Kenntnisse genau dann den Ausschlag, wenn die Person bei den besonderen Kenntnissen insgesamt besser ist.
* **Beginn der Befugnisse (`befugt109_beispiele`, `befugt109_rechtsprechung_spaeter`):** Zwischen Zustellung und Übergabe gehen Wortlaut und Rechtsprechung auseinander; für alle Tage ist der Verwalter nach dem Wortlaut befugt, wenn er es nach der Rechtsprechung ist und die Übergabe nicht vor der Zustellung lag.
* **Rechtsgeschäfte (`vornahme109_ohne_zustimmung`, `vornahme109_beispiele`, `beduerftig112_grenzen`):** Für alle Wertungen ist eine zustimmungsbedürftige Verfügung ohne Zustimmung ausgeschlossen, auch eine erforderliche; ein Mietvertrag auf genau die voraussichtliche Dauer fällt nicht unter Z 1, einen Monat länger schon.
* **Zahlungen Dritter (`befreit110_beispiele`, `befreit110_nach_aufforderung`, `befreit110_spannung`):** Für alle Zahlungen und Sichten befreit nach einer vollständigen Aufforderung keine spätere Zahlung an den Verpflichteten.
* **Miet- und Pachtverträge (`unberuehrt111_beispiele`, `beendigung111_beispiele`, `sonstMRG111_wirksam`, `mietvertrag111_eindeutig`):** Für alle Ausgänge des Kündigungsverfahrens nach dem MRG ist die gerichtliche Kündigung des Verwalters genau dann wirksam, wenn sie es dort ist. Für alle Dauern ist ein Mietvertrag bis zur ortsüblichen und voraussichtlichen Dauer in allen Lesarten zulässig, einer über beiden in keiner. Die Zustimmung des Gerichts hebt nur den Ausschluss auf (notwendige Bedingung): über der ortsüblichen Dauer bleibt der Vertrag auch mit ihr ‚nicht geregelt‘ (`mietvertrag111_beispiele`).
* **Einvernehmung (`einvernehmung112_immer`, `einvernehmung112_beispiele`):** Für alle Wertungen hängt die Einvernehmung der Miteigentümer nicht davon ab, ob sie rechtzeitig möglich ist.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ‚muss‘, ‚ist zu bestellen‘ und ‚bedarf der Zustimmung‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚insbesondere‘ und das Schweigen des Textes = ‚nicht geregelt‘ oder `offen`; ‚kann‘ ohne ‚nur‘ schließt andere nicht aus.
* Tage als `KalenderTag`; der Zeitpunkt eines Vertrags im Maß der Anmerkung (wie `Wirkung102`); Dauern von Mietverträgen, die ortsübliche und die voraussichtliche Dauer in Monaten (Eingaben).
* Tatsachen: Unternehmen, Rechtsform, Zustellung, Übergabe, Ende, Aufforderung, Urkunde, Hinweis, Zahlungstag, Vorauszahlung, Anmerkung, Zustimmung, Unterlassungsklage, übertragene Verwaltung. Wertungen: die Eigenschaften der §§ 80 und 106, wirtschaftliche Bedeutung, ‚anderes angeordnet‘, dient der Nutzung, erforderlich, ordentliche Verwaltung, besondere Wichtigkeit, rechtzeitig möglich, Einkünfte, bewiesene Kenntnis.
* Unmögliche Eingaben ergeben `none`: Zustellung oder Übergabe vor der Bestellung (`befugtNach109`), Aufforderung vor der Bewilligung (`befreitNach110`).

## Mutationstest

`python3 tools/mutiere.py … -j 1`. **Lauf 1:** 123 Mutanten, 89 gültig, 69 getötet, 20 überlebt, 34 ungültig. Die echten Überlebenden (das Fach ‚sonstige‘ in `kenntnisse107`, der Tag der Bewilligung in `befreitNach110` für beide Sichten) töten die ergänzten `kenntnisse107_beispiele` und `befreit110_beispiele`. **Lauf 2:** 123 Mutanten, 89 gültig, 72 getötet, 17 überlebt, 34 ungültig. Die 17 Überlebenden sind gleichwertig:

* vertauschte Argumente von `beide5b` (`befugt109`, `einziehung109`, `gueltig112`, `befreit110`, `unberuehrt111`, `beendigung111`), von Kleene-‚und‘ und ‚oder‘ (`anforderungen106`, `einvernehmung112`) und von `GBG.Rangordnung.gleicherRang` (`unberuehrtNach111`): alle symmetrisch;
* Negation der Zustimmung in der Wortlaut-Sicht von `gueltig112`: Diese Sicht ergibt immer ‚nicht geregelt‘;
* vier Mutanten der Lesart in `mietvertrag111`: Wo die Lesart zählt, gehen beide Sichten gleich aus, und das andere Paar ergibt weiter `offen`.

**Lauf 3 nach dem Review (Zustimmung in `mietvertragNach111` nur notwendige Bedingung; `--def` auf `mietvertragNach111` und `mietvertrag111`):** 19 Mutanten, 15 gültig, 11 getötet, 4 überlebt, 4 ungültig. Der Grenzmutant (`<` statt `≤` bei der ortsüblichen Dauer mit Zustimmung) ist getötet (`mietvertrag111_beispiele`, 36 Monate). Die 4 Überlebenden sind die oben begründeten Mutanten der Lesart in `mietvertrag111`.

Handmutanten für Definitionen ohne gültigen Mutanten (12: `bestellbar106` zweimal, `anfrage106` zweimal, `besserGeeignet107`, `massnahme109`, `einziehungNach109` zweimal, `versteigerung112`, `aufforderung110`, `beendigungNach111` zweimal): alle getötet. Die Muster `eignung106`, `gleich107` und `einleitung106` sind ohne eigenen Inhalt.

## Nicht modelliert

* @nicht-modelliert p106/abs2/satz4: Nur der Hinweis „(Anm.: Abs. 3 und 4 aufgehoben durch Art. 1 Z 110, BGBl. I Nr. 86/2021)“, keine Regel.

Nicht abgebildet sind außerdem das Verfahren der Ermittlung und Anfrage (‚umgehend‘), die Frist zur Übergabe von Unternehmen und der Übergang der Verbindlichkeiten nach dem Ende (RS0002559), die Aufrechnung des Mieters (RS0119979), die Zwangsverwaltung von Mietrechten (RS0002544, RS0002673), § 1102 ABGB (RS0002657), die Kündigung außerhalb des MRG und die Rechtsmittel (RS0115223, RS0010765).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106, 107, 109, 110, 111, 112 EO, OGH RS0120508, RS0002665, RS0115476, RS0002660, RS0002670, RS0002668 | `bestellbar106_mit_80`, `besserGeeignet107_ausschlag`, `befugt109_rechtsprechung_spaeter`, `vornahme109_ohne_zustimmung`, `befreit110_nach_aufforderung`, `sonstMRG111_wirksam`, `mietvertrag111_eindeutig`, `einvernehmung112_immer`


open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97 Ertrag97)
open AustrianLawLean.EO.Verwalter79 (Person80 Vergleich80a Abwaegung80a)

namespace AustrianLawLean.EO.Zwangsverwalter106

/-! ## Person des Zwangsverwalters (§ 106) -/

/-- Die Eigenschaften der in Aussicht genommenen Person nach § 106, je eine Wertung (keine Voreinstellung). -/
structure Eignung106 where
  /-- ‚Kenntnisse in der Verwaltung von Liegenschaften‘ (Abs 1). -/
  liegenschaftsverwaltung : Wertung
  /-- ‚ausreichende Fachkenntnisse des Wirtschaftsrechts oder der Betriebswirtschaft‘ (Abs 2 Satz 1). -/
  fachkenntnisse : Wertung
  /-- ‚eine erfahrene Persönlichkeit des Wirtschaftslebens‘ (Abs 2 Satz 1). -/
  erfahrenePersoenlichkeit : Wertung
  /-- ‚eine besonders erfahrene Person‘ (Abs 2 Satz 2). -/
  besondersErfahren : Wertung
  deriving DecidableEq, Repr

/-- Was die Zwangsverwaltung erfasst (§ 106 Abs 2). -/
inductive Unternehmen106 where
  /-- Kein Unternehmen. -/
  | keines
  /-- Ein Unternehmen; das Feld wertet, ob es ‚im Hinblick auf seine Größe, seinen Standort, seine wirtschaftlichen Verflechtungen oder aus anderen gleich wichtigen Gründen von wirtschaftlicher Bedeutung ist‘ (Abs 2 Satz 2). -/
  | unternehmen (bedeutung : Wertung)
  deriving DecidableEq, Repr

/-- **§ 106 Abs 1 und Abs 2 Satz 1 und 2:** Erfüllt die Person die Anforderungen des § 106? Abs 1: Kenntnisse in der Verwaltung von Liegenschaften. Erfasst die Zwangsverwaltung ein Unternehmen, zudem Fachkenntnisse oder Erfahrung im Wirtschaftsleben (Satz 1, Kleene-‚oder‘) und, ist es von wirtschaftlicher Bedeutung, besondere Erfahrung (Satz 2, ‚wenn …, ist … heranzuziehen‘: Kleene-Implikation). Kleene-‚und‘ über alles.
    * @key p106/abs1
    * @key p106/abs2/satz1
    * @key p106/abs2/satz2 -/
def anforderungen106 (u : Unternehmen106) (e : Eignung106) : Wertung :=
  match u with
  | .keines => e.liegenschaftsverwaltung
  | .unternehmen bedeutung =>
    Wertung.und e.liegenschaftsverwaltung
      (Wertung.und (Wertung.oder e.fachkenntnisse e.erfahrenePersoenlichkeit)
        (Wertung.oder (Wertung.nicht bedeutung) e.besondersErfahren))

/-- **§ 106 mit § 79 Abs 4 und § 80 Abs 1, § 80a Abs 1 Satz 1, § 80b Abs 1:** Darf die Person zum Zwangsverwalter bestellt werden? Die Anforderungen an den Verwalter (`Verwalter79.bestellbar80`) gelten über § 79 Abs 4, soweit für den Zwangsverwalter nicht ‚anderes angeordnet‘ ist (Wertung, `Verwalter79.fuerArt79`; § 106 Abs 1 sagt ‚auch‘). Die Anforderungen des § 106 (`anforderungen106`) sind notwendige Bedingung (‚ist … zu bestellen‘, ‚muss‘). Fehlt eine, `ausgeschlossen`; ist eine offen, `offen`; sonst wählt das Gericht (‚nicht geregelt‘).
    * @key p106/abs1
    * @key p106/abs2/satz1
    * @key p106/abs2/satz2 -/
def bestellbar106 (andersAngeordnet : Wertung) (p : Person80) (u : Unternehmen106) (e : Eignung106) : Ausgang :=
  let a := Verwalter79.fuerArt79 .zwangsverwalter andersAngeordnet (Verwalter79.bestellbar80 p)
  let b := notwendigeBedingung (anforderungen106 u e)
  if a = .ausgeschlossen ∨ b = .ausgeschlossen then .ausgeschlossen
  else if a = .offen ∨ b = .offen then .offen
  else .nichtGeregelt

/-- Wer eine Anfrage des Gerichts über die Eigenschaften erhält (§ 106 Abs 2 Satz 3). -/
inductive Adressat106 where
  /-- Eine Behörde. -/
  | behoerde
  /-- Die zuständige gesetzliche Interessenvertretung. -/
  | interessenvertretung
  /-- Ein anderer, etwa ein früherer Auftraggeber der Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 106 Abs 2 Satz 3:** Hat der Adressat die Anfrage des Gerichts zu beantworten? Behörden und zuständige gesetzliche Interessenvertretungen bei einer ‚erforderlichen‘ Anfrage (Wertung): `besteht` (‚umgehend‘ ist nicht gerechnet); andere nennt Satz 3 nicht.
    * @key p106/abs2/satz3 -/
def anfrage106 (a : Adressat106) (erforderlich : Wertung) : Ausgang :=
  match a with
  | .sonstiger => .nichtGeregelt
  | _ => folgeWenn erforderlich

/-! ## Auswahl (§ 107) -/

/-- Wie die Person bei den besonderen Kenntnissen des § 107 gegenüber der anderen abschneidet, je Fach. -/
structure Kenntnisse107 where
  /-- Betriebswirtschaft. -/
  betriebswirtschaft : Vergleich80a
  /-- Steuerrecht. -/
  steuerrecht : Vergleich80a
  /-- Arbeitsrecht. -/
  arbeitsrecht : Vergleich80a
  /-- Andere besondere Kenntnisse (‚insbesondere‘). -/
  sonstige : Vergleich80a
  deriving DecidableEq, Repr

/-- **§ 107 (Zusammenfassung der Fächer):** Wie schneidet die Person bei den ‚allfälligen besonderen Kenntnissen‘ insgesamt ab? In keinem Fach schlechter und in einem besser: `besser`; in keinem besser und in einem schlechter: `schlechter`; überall gleich: `gleich`; sonst wägt das Gericht ab (`offen`).
    * @key p107/t1 -/
def kenntnisse107 (k : Kenntnisse107) : Vergleich80a :=
  let l := [k.betriebswirtschaft, k.steuerrecht, k.arbeitsrecht, k.sonstige]
  if l.all (· = .gleich) then .gleich
  else if l.all (fun v => v = .besser || v = .gleich) then .besser
  else if l.all (fun v => v = .schlechter || v = .gleich) then .schlechter
  else .offen

/-- **§ 107 mit § 80a Abs 1 Satz 2, Abs 2 und 3 über § 79 Abs 4:** Ist die Person ‚besser geeignet‘? Das Gericht hat die besonderen Kenntnisse ‚weiters‘ zu berücksichtigen: Sie treten als Kriterium der ‚besonderen Kenntnisse‘ des § 80a Abs 2 Z 1 in die Abwägung (`Verwalter79.besserGeeignet80a`).
    * @key p107/t1 -/
def besserGeeignet107 (a : Abwaegung80a) (k : Kenntnisse107) : Wertung :=
  Verwalter79.besserGeeignet80a { a with besondereKenntnisse := kenntnisse107 k }

/-! ## Geschäftskreis (§ 109) -/

/-- **§ 109 Abs 1:** Hat der Zwangsverwalter die Maßnahme zu treffen? ‚alle zur ordnungsgemäßen und vorteilhaften wirtschaftlichen Nutzung der Liegenschaft dienenden Maßnahmen‘ (Wertung): Pflicht (`besteht`); sonst sagt Abs 1 nichts.
    * @key p109/abs1 -/
def massnahme109 (dient : Wertung) : Ausgang :=
  folgeWenn dient

/-- **§ 109 Abs 2 Satz 1 mit § 81a Abs 1 über § 79 Abs 4 (je Sicht):** Hat der Zwangsverwalter an dem Tag seine Befugnisse? Nach dem **Wortlaut** ist er ‚kraft seiner Bestellung befugt‘; sie treten mit der Zustellung des Bestellungsbeschlusses in Kraft und dauern bis zum Ende des Verfahrens (`Taetigkeit81.befugt81a`). Nach der **Rechtsprechung** (OGH RS0002559, RS0120508, zum früheren § 109 Abs 1) treten sie erst mit der Übergabe der Liegenschaft an den Verwalter in Kraft (noch keine: `ausgeschlossen`) und enden mit der rechtskräftigen Einstellung (danach `ausgeschlossen`, RS0002573). Unmögliche Eingaben (Zustellung oder Übergabe vor der Bestellung): `none`.
    * @key p109/abs2/satz1 -/
def befugtNach109 (s : Sicht5b) (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (uebergabe ende : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  match uebergabe with
  | some u => if u.val.toTag < v.bestellung.val.toTag then none else
    match s with
    | .wortlaut => Taetigkeit81.befugt81a v zustellung ende tag
    | .rechtsprechung =>
      (Taetigkeit81.befugt81a v zustellung ende tag).map fun _ =>
        if tag.val.toTag < u.val.toTag then .ausgeschlossen
        else match ende with
          | some e => if e.val.toTag < tag.val.toTag then .ausgeschlossen else .besteht
          | none => .besteht
  | none =>
    match s with
    | .wortlaut => Taetigkeit81.befugt81a v zustellung ende tag
    | .rechtsprechung => (Taetigkeit81.befugt81a v zustellung ende tag).map fun _ => .ausgeschlossen

/-- **§ 109 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p109/abs2/satz1 -/
def befugt109 (v : Verwalter79.Verwalter79) (zustellung : KalenderTag) (uebergabe ende : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  match befugtNach109 .wortlaut v zustellung uebergabe ende tag, befugtNach109 .rechtsprechung v zustellung uebergabe ende tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- Was der Zwangsverwalter einziehen will (§ 109 Abs 2 Satz 1). -/
inductive Posten109 where
  /-- Ein Ertrag des Exekutionsobjekts (Nutzungen, Einkünfte, § 97 Abs 2). -/
  | ertrag (e : Ertrag97)
  /-- Die Betriebskosten. -/
  | betriebskosten
  /-- Etwas anderes, etwa eine Forderung des Verpflichteten ohne Bezug zur Liegenschaft. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 109 Abs 2 Satz 1 mit § 97 Abs 2 (je Sicht):** Ist der Zwangsverwalter befugt, den Posten einzuziehen und darüber zu quittieren? ‚alle Nutzungen und Einkünfte‘: soweit die Zwangsverwaltung den Ertrag erfasst (`Zwangsverwaltung97.erfasst97`, dieselbe Sicht); ‚sowie die Betriebskosten‘: `besteht`; anderes nennt Satz 1 nicht.
    * @key p109/abs2/satz1 -/
def einziehungNach109 (s : Sicht5b) : Posten109 → Ausgang
  | .ertrag e => Zwangsverwaltung97.erfasst97 s e
  | .betriebskosten => .besteht
  | .sonstiges => .nichtGeregelt

/-- **§ 109 Abs 2 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p109/abs2/satz1 -/
def einziehung109 (p : Posten109) : Ausgang :=
  beide5b (einziehungNach109 .wortlaut p) (einziehungNach109 .rechtsprechung p)

/-! ## Genehmigungspflichtige Rechtsgeschäfte (§ 112) -/

/-- Eine Verfügung des Verwalters (§ 112 Abs 1). -/
inductive Verfuegung112 where
  /-- Abschluss eines Mietvertrags; das Feld ist die vereinbarte Dauer in Monaten (`none`: unbefristet). -/
  | mietvertrag (dauer : Option Nat)
  /-- Verpachtung der Liegenschaft oder einzelner Teile (Z 2). -/
  | verpachtungLiegenschaft
  /-- Verpachtung einzelner oder der gesamten Erträgnisse durch öffentliche Versteigerung (Z 3). -/
  | verpachtungErtraegnisse
  /-- Eine andere Verfügung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 112 Abs 1:** Bedarf der Verwalter für die Verfügung der Zustimmung des Exekutionsgerichts? Verfügungen, ‚die nicht zur ordentlichen Verwaltung gehören‘ (Wertung, ob sie dazu gehört), ‚insbesondere‘: Mietverträge auf längere Zeit als die voraussichtliche Dauer der Zwangsverwaltung (Monate, Eingabe; Z 1; ein unbefristeter Vertrag: Wertung, `offen`), die Verpachtung der Liegenschaft (Z 2) und der Erträgnisse (Z 3): `ja`. Sonst entscheidet die ordentliche Verwaltung (Kleene-‚nicht‘).
    * @key p112/abs1/satz1
    * @key p112/abs1/z1
    * @key p112/abs1/z2
    * @key p112/abs1/z3 -/
def beduerftig112 (voraussichtlich : Nat) (ordentlich : Wertung) : Verfuegung112 → Wertung
  | .mietvertrag (some d) => if voraussichtlich < d then .ja else Wertung.nicht ordentlich
  | .mietvertrag none => Wertung.oder .offen (Wertung.nicht ordentlich)
  | .verpachtungLiegenschaft => .ja
  | .verpachtungErtraegnisse => .ja
  | .sonstige => Wertung.nicht ordentlich

/-- **§ 109 Abs 2 Satz 2 mit § 112 Abs 1:** Kann der Verwalter das Rechtsgeschäft oder die Rechtshandlung vornehmen oder die Klage anstrengen? § 109 Abs 2 Satz 2: was ‚zur Durchführung der Zwangsverwaltung erforderlich‘ ist (Wertung), ‚insbesondere auch eine Klage auf Unterlassung schuldhaft schädigender Einwirkungen‘ (Tatsache: dann `besteht`). Bedarf es der Zustimmung (Wertung, `beduerftig112`) und fehlt sie, ist die Vornahme `ausgeschlossen` (‚bedarf‘: notwendige Bedingung), offen dann `offen`.
    * @key p109/abs2/satz2
    * @key p112/abs1/satz1 -/
def vornahme109 (erforderlich : Wertung) (unterlassungsklage : Bool) (beduerftig : Wertung) (zugestimmt : Bool) : Ausgang :=
  let befugt := if unterlassungsklage then .besteht else folgeWenn erforderlich
  if zugestimmt then befugt
  else match beduerftig with
    | .ja => .ausgeschlossen
    | .nein => befugt
    | .offen => if befugt = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 112 Abs 1 (je Sicht):** Ist der vom Verwalter ohne Zustimmung geschlossene Vertrag ungültig (`ausgeschlossen`)? Nach dem **Wortlaut** sagt § 112 nichts über die Folge einer fehlenden Zustimmung (‚nicht geregelt‘). Nach der **Rechtsprechung** ist ein zustimmungsbedürftiger Mietvertrag ohne die Zustimmung nichtig (OGH RS0002668: `ausgeschlossen`, offen bei offener Bedürftigkeit); für andere Verfügungen sagt der Rechtssatz nichts. Mit Zustimmung: ‚nicht geregelt‘.
    * @key p112/abs1/satz1 -/
def gueltigNach112 (s : Sicht5b) (v : Verfuegung112) (beduerftig : Wertung) (zugestimmt : Bool) : Ausgang :=
  if zugestimmt then .nichtGeregelt
  else match s, v with
    | .rechtsprechung, .mietvertrag _ => notwendigeBedingung (Wertung.nicht beduerftig)
    | _, _ => .nichtGeregelt

/-- **§ 112 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p112/abs1/satz1 -/
def gueltig112 (v : Verfuegung112) (beduerftig : Wertung) (zugestimmt : Bool) : Ausgang :=
  beide5b (gueltigNach112 .wortlaut v beduerftig zugestimmt) (gueltigNach112 .rechtsprechung v beduerftig zugestimmt)

/-- Wer die öffentliche Versteigerung nach § 112 Abs 1 Z 3 durchführt. -/
inductive Versteigerer112 where
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Der Verwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- **§ 112 Abs 1 Z 3 zweiter Halbsatz:** Obliegt die Versteigerung dem Durchführenden? ‚die Versteigerung obliegt dem Vollstreckungsorgan nach §§ 277 ff.‘: `besteht`; zum Verwalter sagt der Halbsatz nichts (kein ‚nur‘).
    * @key p112/abs1/z3 -/
def versteigerung112 : Versteigerer112 → Ausgang
  | .vollstreckungsorgan => .besteht
  | .verwalter => .nichtGeregelt

/-- Wer vor der Zustimmung einvernommen werden könnte (§ 112 Abs 2 und 3). -/
inductive Beteiligter112 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein von der Zwangsverwaltung nicht betroffener Miteigentümer; das Feld sagt, ob er dem für einen Liegenschaftsanteil bestellten Verwalter auch die Verwaltung übertragen hat. -/
  | miteigentuemer (verwaltungUebertragen : Bool)
  /-- Ein anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 112 Abs 2 und 3:** Ist der Beteiligte vor der Zustimmung einzuvernehmen? Abs 2: betreibender Gläubiger und Verpflichteter vor ‚dieser Zustimmung‘ (die Verfügung bedarf ihrer, Wertung), ‚soweit dies rechtzeitig möglich ist‘ (Wertung): Kleene-‚und‘, `besteht`. Abs 3: der Miteigentümer, der die Verwaltung übertragen hat, vor der Genehmigung von Verfügungen außerhalb der ordentlichen Verwaltung oder ‚anderer Maßregeln von besonderer Wichtigkeit‘ (Wertung, Kleene-‚oder‘) ‚immer‘, also auch wenn es nicht rechtzeitig möglich ist. Sonst sagen die Absätze nichts.
    * @key p112/abs2
    * @key p112/abs3 -/
def einvernehmung112 (b : Beteiligter112) (beduerftig wichtig rechtzeitig : Wertung) : Ausgang :=
  match b with
  | .betreibenderGlaeubiger => folgeWenn (Wertung.und beduerftig rechtzeitig)
  | .verpflichteter => folgeWenn (Wertung.und beduerftig rechtzeitig)
  | .miteigentuemer true => folgeWenn (Wertung.oder beduerftig wichtig)
  | .miteigentuemer false => .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-! ## Aufforderung an dritte Personen (§ 110) -/

/-- Eine Zahlung des Dritten an den Verpflichteten (§ 110). -/
structure Zahlung110 where
  /-- Tag der Zahlung. -/
  tag : KalenderTag
  /-- Eine Vorauszahlung von Bestandzins für mehr als einen Zinstermin (Tatsache, OGH RS0002665). -/
  mehrereTermine : Bool
  /-- Die Vorauszahlung ist bücherlich beim eingetragenen Bestandrecht angemerkt (Tatsache). -/
  angemerkt : Bool
  deriving DecidableEq, Repr

/-- **§ 110 Satz 1:** Hat der Verwalter den Dritten aufzufordern, die Leistungen an ihn zu entrichten? Dritte, denen Leistungen an den Verpflichteten obliegen, ‚die sich als Einkünfte der verwalteten Liegenschaft darstellen‘ (Wertung): `besteht`; sonst sagt Satz 1 nichts.
    * @key p110/t1/satz1 -/
def aufforderung110 (einkunft : Wertung) : Ausgang :=
  folgeWenn einkunft

/-- **§ 110 Satz 1 und 3:** Ist die Aufforderung vollständig? ‚unter Anschluss einer Ausfertigung der Bestellungsurkunde‘ und mit dem Hinweis, dass nicht mehr gültig an den Verpflichteten geleistet werden kann (‚Hierauf ist in der Aufforderung hinzuweisen‘), je Tatsache.
    * @key p110/t1/satz1
    * @key p110/t1/satz3 -/
def vollstaendig110 (urkunde hinweis : Bool) : Bool :=
  urkunde && hinweis

/-- **§ 110 Satz 2 und 4 (je Sicht):** Wird der Dritte durch die Zahlung an den Verpflichteten befreit? Nach einer Aufforderung (Tag, `none`: keine), die vor dem Tag der Zahlung liegt, ‚können diese nicht mehr gültig an den Verpflichteten leisten‘ (`ausgeschlossen`); fehlt der Aufforderung Urkunde oder Hinweis (`vollstaendig110`), sagt der Text nicht, ob Satz 2 greift (`offen`); am selben Tag `offen`. Bei ‚früheren Zahlungen‘ ab der Bewilligung wird der Dritte befreit (`besteht`), ‚außer der Zwangsverwalter beweist, dass dem Dritten zur Zeit der Zahlung die Zwangsverwaltung bekannt war‘ (Wertung, bewiesen: `ausgeschlossen`). Zahlungen vor der Bewilligung regelt § 110 nicht. Nach der **Rechtsprechung** befreit eine Vorauszahlung für mehr als einen Zinstermin vor der Aufforderung nur, wenn sie bücherlich angemerkt ist (OGH RS0002665, RS0002596; sonst `ausgeschlossen`). Aufforderung vor der Bewilligung: `none`.
    * @key p110/t1/satz2
    * @key p110/t1/satz4 -/
def befreitNach110 (s : Sicht5b) (ein : Einleitung97) (aufforderung : Option KalenderTag) (vollstaendig : Bool)
    (bewiesen : Wertung) (z : Zahlung110) : Option Ausgang :=
  let frueher : Ausgang :=
    match s with
    | .rechtsprechung =>
      if z.mehrereTermine && !z.angemerkt then .ausgeschlossen
      else if z.tag.val.toTag < ein.bewilligung.val.toTag then .nichtGeregelt
      else match bewiesen with
        | .ja => .ausgeschlossen
        | .nein => .besteht
        | .offen => .offen
    | .wortlaut =>
      if z.tag.val.toTag < ein.bewilligung.val.toTag then .nichtGeregelt
      else match bewiesen with
        | .ja => .ausgeschlossen
        | .nein => .besteht
        | .offen => .offen
  match aufforderung with
  | none => some frueher
  | some a =>
    if a.val.toTag < ein.bewilligung.val.toTag then none
    else if a.val.toTag < z.tag.val.toTag then some (if vollstaendig then .ausgeschlossen else .offen)
    else if a.val.toTag = z.tag.val.toTag then some .offen
    else some frueher

/-- **§ 110 Satz 2 und 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p110/t1/satz2
    * @key p110/t1/satz4 -/
def befreit110 (ein : Einleitung97) (aufforderung : Option KalenderTag) (vollstaendig : Bool) (bewiesen : Wertung)
    (z : Zahlung110) : Option Ausgang :=
  match befreitNach110 .wortlaut ein aufforderung vollstaendig bewiesen z,
      befreitNach110 .rechtsprechung ein aufforderung vollstaendig bewiesen z with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Miet- und Pachtverträge (§ 111) -/

/-- **§ 111 Satz 1 (je Sicht):** Bleibt der Miet- oder Pachtvertrag des Verpflichteten von der Bewilligung unberührt (`besteht`)? Zeitpunkt des Vertrags im Maß der Anmerkung (`Wirkung102.anmerkungZeitpunkt102`; noch nicht angemerkt: ‚nicht geregelt‘). Bei der Anmerkung bestehend (früher, `GBG.Rangordnung.geht_vor`): ‚ohne Einfluss‘ (`besteht`); gleicher Zeitpunkt: `offen`. Später geschlossen: nach dem **Wortlaut** sagt Satz 1 nichts; nach der **Rechtsprechung** ist er ‚nur relativ unwirksam‘ und muss dem Vertrag des Zwangsverwalters weichen (OGH RS0115476: `ausgeschlossen`).
    * @key p111/t1/satz1 -/
def unberuehrtNach111 (s : Sicht5b) (ein : Einleitung97) (protokoll : Option Nat) (vertrag : Nat) : Ausgang :=
  match Wirkung102.anmerkungZeitpunkt102 ein protokoll with
  | none => .nichtGeregelt
  | some a =>
    if GBG.Rangordnung.geht_vor vertrag a then .besteht
    else if GBG.Rangordnung.gleicherRang vertrag a then .offen
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen

/-- **§ 111 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p111/t1/satz1 -/
def unberuehrt111 (ein : Einleitung97) (protokoll : Option Nat) (vertrag : Nat) : Ausgang :=
  beide5b (unberuehrtNach111 .wortlaut ein protokoll vertrag) (unberuehrtNach111 .rechtsprechung ein protokoll vertrag)

/-- Wer den bestehenden Vertrag beenden will (§ 111 Satz 2). -/
inductive Handelnder111 where
  /-- Der Zwangsverwalter. -/
  | verwalter
  /-- Der Verpflichtete (Vermieter oder Verpächter). -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- Wie der bestehende Vertrag beendet werden soll (§ 111 Satz 2). -/
inductive Beendigung111 where
  /-- Kündigung. -/
  | kuendigung
  /-- Klage wegen Räumung. -/
  | raeumung
  deriving DecidableEq, Repr

/-- **§ 111 Satz 2 (je Sicht):** Kann der Handelnde den bestehenden Vertrag kündigen oder auf Räumung klagen? Der Verwalter ‚unter den sonst hiefür maßgebenden Bedingungen‘: der Ausgang nach diesen (Eingabe, etwa `sonstMRG111` oder `sonst1118`). Zum Verpflichteten sagt der **Wortlaut** nichts; nach der **Rechtsprechung** ist zur Aufkündigung ‚an Stelle des Vermieters nur der Zwangsverwalter berechtigt‘ (OGH RS0002660: `ausgeschlossen`); zur Räumungsklage des Verpflichteten sagt sie nichts.
    * @key p111/t1/satz2 -/
def beendigungNach111 (s : Sicht5b) (b : Beendigung111) (h : Handelnder111) (sonst : Ausgang) : Ausgang :=
  match h with
  | .verwalter => sonst
  | .verpflichteter =>
    match s, b with
    | .rechtsprechung, .kuendigung => .ausgeschlossen
    | _, _ => .nichtGeregelt

/-- **§ 111 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p111/t1/satz2 -/
def beendigung111 (b : Beendigung111) (h : Handelnder111) (sonst : Ausgang) : Ausgang :=
  beide5b (beendigungNach111 .wortlaut b h sonst) (beendigungNach111 .rechtsprechung b h sonst)

/-- **§ 111 Satz 2 mit §§ 30 und 33 MRG:** Die ‚sonst hiefür maßgebenden Bedingungen‘ der Kündigung im Vollanwendungsbereich des MRG (MRG Gesetzesnummer 10002531): Ist die Kündigung wirksam? Eine Form, die für den Vermieter nicht wirkt (`MRG.Kuendigung.formWirksam`): `ausgeschlossen`; sonst nach dem Ausgang des Kündigungsverfahrens (`MRG.Kuendigung.ausgang`): wirksam `besteht`, aufgehoben oder nicht begründet `ausgeschlossen`, offene Gründe oder offenes Verschulden `offen`.
    * @key p111/t1/satz2 -/
def sonstMRG111 (f : MRG.Kuendigung.Form) (a : MRG.Kuendigung.Ausgang) : Ausgang :=
  if !MRG.Kuendigung.formWirksam .vermieter f then .ausgeschlossen
  else match a with
    | .kuendigungWirksam => .besteht
    | .aufgehobenWegenZahlung => .ausgeschlossen
    | .nichtBegruendet => .ausgeschlossen
    | .kuendigungsgrundOffen => .offen
    | .grobesVerschuldenOffen => .offen
    | .kuendigungsgrundUndVerschuldenOffen => .offen

/-- **§ 111 Satz 2 mit § 1118 ABGB:** Die ‚sonst hiefür maßgebenden Bedingungen‘ der Räumungsklage wegen vorzeitiger Aufhebung (ABGB Gesetzesnummer 10001622): Kann der Bestandgeber die Aufhebung fordern (`ABGB.BestandAufhebung.aufhebung1118`: erheblich nachteiliger Gebrauch, Zinsrückstand in Cent nach Einmahnung, notwendiger Neubau)? `besteht`; sonst sagt § 1118 nichts.
    * @key p111/t1/satz2 -/
def sonst1118 (nachteiligerGebrauch : Wertung) (eingemahnt : Bool) (rueckstand : Nat) (neubau : Bool) : Ausgang :=
  folgeWenn (ABGB.BestandAufhebung.aufhebung1118 nachteiligerGebrauch eingemahnt rueckstand neubau)

/-- Wie § 111 Satz 2 (‚neue Mietverträge für die ortsübliche Dauer‘) und § 112 Abs 1 Z 1 (Zustimmung bei längerer Zeit als der voraussichtlichen Dauer) zusammenwirken, wenn der Vertrag die ortsübliche, aber nicht die voraussichtliche Dauer überschreitet oder umgekehrt (Lesart, keine Voreinstellung). -/
inductive Lesart111 where
  /-- § 112 Abs 1 Z 1 geht vor: über der voraussichtlichen Dauer stets nur mit Zustimmung. -/
  | vorrang112
  /-- § 111 Satz 2 geht vor: bis zur ortsüblichen Dauer ohne Zustimmung. -/
  | vorrang111
  deriving DecidableEq, Repr

/-- **§ 111 Satz 2 mit § 112 Abs 1 Z 1 (eine Lesart, je Sicht):** Kann der Verwalter einen neuen Mietvertrag der Dauer (Monate) abschließen? Ortsübliche und voraussichtliche Dauer sind Eingaben (Monate). Die Zustimmung ist nach § 112 Abs 1 (‚bedarf‘) nur notwendige Bedingung, wie in `gueltigNach112`: Mit ihr entfällt nur der Ausschluss; dann gibt § 111 Satz 2 bis zur ortsüblichen Dauer die Befugnis (`besteht`), darüber sagt er nichts (‚nicht geregelt‘). Ohne sie: bis zur ortsüblichen Dauer und nicht über der voraussichtlichen (`beduerftig112`) `besteht`; über beiden `ausgeschlossen`; bis zur ortsüblichen, aber über der voraussichtlichen nach der Lesart. Über der ortsüblichen, nicht über der voraussichtlichen Dauer: nach dem **Wortlaut** nicht geregelt, nach der **Rechtsprechung** nur mit Genehmigung (OGH RS0002670: ‚nur Mietverträge zu den üblichen Bedingungen und auf die übliche Dauer‘, `ausgeschlossen`). Die übrigen Bedingungen bleiben außer Betracht (ordentliche Verwaltung als `ja`).
    * @key p111/t1/satz2
    * @key p112/abs1/z1 -/
def mietvertragNach111 (s : Sicht5b) (l : Lesart111) (ortsueblich voraussichtlich dauer : Nat) (zugestimmt : Bool) : Ausgang :=
  if zugestimmt then (if dauer ≤ ortsueblich then .besteht else .nichtGeregelt)
  else
    let ueber := beduerftig112 voraussichtlich .ja (.mietvertrag (some dauer)) = .ja
    if dauer ≤ ortsueblich then
      if !ueber then .besteht
      else match l with
        | .vorrang112 => .ausgeschlossen
        | .vorrang111 => .besteht
    else if ueber then .ausgeschlossen
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen

/-- **§ 111 Satz 2 mit § 112 Abs 1 Z 1 (beide Lesarten und Sichten):** alle gleich, dann dieser Ausgang; sonst `offen`.
    * @key p111/t1/satz2
    * @key p112/abs1/z1 -/
def mietvertrag111 (ortsueblich voraussichtlich dauer : Nat) (zugestimmt : Bool) : Ausgang :=
  beide5b
    (beide5b (mietvertragNach111 .wortlaut .vorrang112 ortsueblich voraussichtlich dauer zugestimmt)
      (mietvertragNach111 .wortlaut .vorrang111 ortsueblich voraussichtlich dauer zugestimmt))
    (beide5b (mietvertragNach111 .rechtsprechung .vorrang112 ortsueblich voraussichtlich dauer zugestimmt)
      (mietvertragNach111 .rechtsprechung .vorrang111 ortsueblich voraussichtlich dauer zugestimmt))

/-! ## Muster -/

/-- Eine Person, die alle Anforderungen des § 80 erfüllt (Beispiel). -/
def person106 : Person80 :=
  ⟨.natuerlichePerson, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja, .nein, .nein⟩

/-- Eignung nach § 106 im Beispiel: Kenntnisse in der Liegenschaftsverwaltung, Fachkenntnisse, Erfahrung (je Wertung). -/
def eignung106 (liegenschaft fach erfahren besonders : Wertung) : Eignung106 :=
  ⟨liegenschaft, fach, erfahren, besonders⟩

/-- Ein Vergleich, bei dem alle Kriterien des § 80a gleich sind (Beispiel). -/
def gleich107 : Abwaegung80a :=
  ⟨.gleich, .gleich, .gleich, .gleich, .gleich, .gleich, .gleich⟩

/-- Die Einleitung im Beispiel: Liegenschaft, Bewilligung am 1. Dezember 2026, angemerkt im Zeitpunkt 100 (`Zwangsverwaltung97.musterEinleitung97`). -/
def einleitung106 : Einleitung97 := Zwangsverwaltung97.musterEinleitung97

/-- Eine Zahlung im Beispiel. -/
def zahlung106 (t : KalenderTag) (mehrere angemerkt : Bool) : Zahlung110 := ⟨t, mehrere, angemerkt⟩

/-! ## Sätze -/

/-- **§ 106 mit § 80 über § 79 Abs 4 (für alle Personen, Brücke):** Ist für den Zwangsverwalter nichts anderes angeordnet, schließt jeder Mangel nach §§ 80 bis 80b die Bestellung auch nach § 106 aus. -/
theorem bestellbar106_mit_80 (p : Person80) (u : Unternehmen106) (e : Eignung106)
    (h : Verwalter79.bestellbar80 p = .ausgeschlossen) : bestellbar106 .nein p u e = .ausgeschlossen := by
  simp [bestellbar106, Verwalter79.fuerArt79, h]

/-- **§ 106 Abs 1 (für alle Eingaben):** Ohne Kenntnisse in der Verwaltung von Liegenschaften ist die Bestellung ausgeschlossen, auch wenn § 106 als ‚anderes angeordnet‘ gilt. -/
theorem bestellbar106_ohne_kenntnisse (a : Wertung) (p : Person80) (u : Unternehmen106) (e : Eignung106)
    (h : e.liegenschaftsverwaltung = .nein) : bestellbar106 a p u e = .ausgeschlossen := by
  cases u <;> simp [bestellbar106, anforderungen106, h, Wertung.und, notwendigeBedingung]

/-- **§ 106 Abs 2 (Beispiele):** Kein Unternehmen: Fachkenntnisse sind gleichgültig (‚nicht geregelt‘). Ein Unternehmen ohne Fachkenntnisse und ohne Erfahrung: `ausgeschlossen`; mit Erfahrung allein ‚nicht geregelt‘. Ein Unternehmen von wirtschaftlicher Bedeutung und eine erfahrene, aber nicht besonders erfahrene Person: `ausgeschlossen`; offen, ob von Bedeutung: `offen`. -/
theorem bestellbar106_beispiele :
    bestellbar106 .nein person106 .keines (eignung106 .ja .nein .nein .nein) = .nichtGeregelt ∧
    bestellbar106 .nein person106 (.unternehmen .nein) (eignung106 .ja .nein .nein .nein) = .ausgeschlossen ∧
    bestellbar106 .nein person106 (.unternehmen .nein) (eignung106 .ja .nein .ja .nein) = .nichtGeregelt ∧
    bestellbar106 .nein person106 (.unternehmen .ja) (eignung106 .ja .nein .ja .nein) = .ausgeschlossen ∧
    bestellbar106 .nein person106 (.unternehmen .ja) (eignung106 .ja .nein .ja .ja) = .nichtGeregelt ∧
    bestellbar106 .nein person106 (.unternehmen .offen) (eignung106 .ja .ja .nein .nein) = .offen ∧
    bestellbar106 .nein { person106 with konkurrent := .ja } .keines (eignung106 .ja .ja .ja .ja) = .ausgeschlossen ∧
    bestellbar106 .ja { person106 with konkurrent := .ja } .keines (eignung106 .ja .ja .ja .ja) = .nichtGeregelt ∧
    bestellbar106 .offen { person106 with konkurrent := .ja } .keines (eignung106 .ja .ja .ja .ja) = .offen := by
  decide

/-- **§ 106 Abs 2 Satz 3 (Beispiele):** Behörde und Interessenvertretung bei erforderlicher Anfrage: `besteht`; nicht erforderlich: ‚nicht geregelt‘; andere: ‚nicht geregelt‘. -/
theorem anfrage106_beispiele :
    anfrage106 .behoerde .ja = .besteht ∧ anfrage106 .interessenvertretung .offen = .offen ∧
    anfrage106 .behoerde .nein = .nichtGeregelt ∧ anfrage106 .sonstiger .ja = .nichtGeregelt := by
  decide

/-- **§ 107 (für alle Kenntnisse, Ausschlag):** Sind alle Kriterien des § 80a gleich, ist die Person genau dann besser geeignet, wenn sie bei den besonderen Kenntnissen des § 107 insgesamt besser abschneidet. -/
theorem besserGeeignet107_ausschlag (k : Kenntnisse107) :
    besserGeeignet107 gleich107 k = .ja ↔ kenntnisse107 k = .besser := by
  rcases k with ⟨a, b, c, d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **§ 107 (Beispiele):** Besser in Betriebswirtschaft oder in einem anderen Fach, sonst gleich: insgesamt `besser`; besser im Steuerrecht, schlechter im Arbeitsrecht: `offen`; überall gleich: `gleich`, und bei sonst gleichen Kriterien nicht besser geeignet. -/
theorem kenntnisse107_beispiele :
    kenntnisse107 ⟨.besser, .gleich, .gleich, .gleich⟩ = .besser ∧
    kenntnisse107 ⟨.gleich, .besser, .schlechter, .gleich⟩ = .offen ∧
    kenntnisse107 ⟨.gleich, .gleich, .schlechter, .gleich⟩ = .schlechter ∧
    kenntnisse107 ⟨.gleich, .gleich, .gleich, .gleich⟩ = .gleich ∧
    kenntnisse107 ⟨.gleich, .offen, .gleich, .gleich⟩ = .offen ∧
    kenntnisse107 ⟨.gleich, .gleich, .gleich, .besser⟩ = .besser ∧
    besserGeeignet107 gleich107 ⟨.gleich, .gleich, .gleich, .gleich⟩ = .nein ∧
    besserGeeignet107 { gleich107 with kanzlei := .schlechter } ⟨.besser, .gleich, .gleich, .gleich⟩ = .offen := by
  decide

/-- **§ 109 Abs 1 (Beispiele):** Dient die Maßnahme der Nutzung: Pflicht; nicht: ‚nicht geregelt‘; offen: `offen`. -/
theorem massnahme109_beispiele :
    massnahme109 .ja = .besteht ∧ massnahme109 .nein = .nichtGeregelt ∧ massnahme109 .offen = .offen := by
  decide

/-- **§ 109 Abs 2 Satz 1 (Beispiele, Spannung):** Bestellung am 1. Juli 2026, Zustellung am 3. Juli, Übergabe am 10. Juli, Einstellung am 30. September. Am 2. Juli in beiden Sichten keine Befugnis; am 5. Juli nach dem Wortlaut befugt, nach der Rechtsprechung nicht (zusammen `offen`); am 10. Juli in beiden befugt; am 1. Oktober nach dem Wortlaut nicht geregelt, nach der Rechtsprechung ausgeschlossen. Noch keine Übergabe: nach der Rechtsprechung nie befugt. Zustellung vor der Bestellung: `none`. -/
theorem befugt109_beispiele :
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 7 2) = some .ausgeschlossen ∧
    befugtNach109 .wortlaut (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 7 5) = some .besteht ∧
    befugtNach109 .rechtsprechung (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 7 5) = some .ausgeschlossen ∧
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 7 5) = some .offen ∧
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 7 10) = some .besteht ∧
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 9 30) = some .besteht ∧
    befugtNach109 .wortlaut (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 10 1) = some .nichtGeregelt ∧
    befugtNach109 .rechtsprechung (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 7 10)) (some (kt 2026 9 30)) (kt 2026 10 1) = some .ausgeschlossen ∧
    befugtNach109 .rechtsprechung (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) none none (kt 2027 1 1) = some .ausgeschlossen ∧
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 6 30) (some (kt 2026 7 10)) none (kt 2026 7 10) = none ∧
    befugt109 (Verwalter79.musterVerwalter79 .natuerlichePerson) (kt 2026 7 3) (some (kt 2026 6 30)) none (kt 2026 7 10) = none := by
  decide

/-- **§ 109 Abs 2 Satz 1 (für alle Tage, Abweichung):** Ist der Verwalter nach der Rechtsprechung befugt und die Liegenschaft nicht vor der Zustellung übergeben, so ist er es auch nach dem Wortlaut: Die Rechtsprechung setzt den Beginn nie früher als die Zustellung, wenn die Übergabe ihr folgt. -/
theorem befugt109_rechtsprechung_spaeter (v : Verwalter79.Verwalter79) (zustellung u tag : KalenderTag) (ende : Option KalenderTag)
    (hz : zustellung.val.toTag ≤ u.val.toTag)
    (h : befugtNach109 .rechtsprechung v zustellung (some u) ende tag = some .besteht) :
    befugtNach109 .wortlaut v zustellung (some u) ende tag = some .besteht := by
  unfold befugtNach109 at *
  unfold Taetigkeit81.befugt81a at *
  by_cases h1 : u.val.toTag < v.bestellung.val.toTag
  · simp [h1] at h
  · simp only [h1, ite_false] at *
    by_cases h2 : zustellung.val.toTag < v.bestellung.val.toTag
    · simp [h2] at h
    · by_cases h3 : tag.val.toTag < zustellung.val.toTag
      · have : tag.val.toTag < u.val.toTag := by omega
        simp [h2, h3, this] at h
      · cases ende with
        | none => simp [h2, h3]
        | some e =>
          by_cases h4 : e.val.toTag < tag.val.toTag
          · simp [h2, h3, h4] at h
          · simp [h2, h3, h4]

/-- **§ 109 Abs 2 Satz 1 mit § 97 Abs 2 (Beispiele):** Einkünfte und Betriebskosten: `besteht`; Einkünfte aus einem Unternehmen, das keine Forst- oder Landwirtschaft ist: ‚nicht geregelt‘; Erträgnisse einer Dienstbarkeit: nach dem Wortlaut offen, nach der Rechtsprechung erfasst (zusammen `offen`); anderes: ‚nicht geregelt‘. -/
theorem einziehung109_beispiele :
    einziehung109 (.ertrag .einkuenfte) = .besteht ∧ einziehung109 .betriebskosten = .besteht ∧
    einziehung109 (.ertrag (.unternehmen false)) = .nichtGeregelt ∧
    einziehungNach109 .rechtsprechung (.ertrag .dienstbarkeit) = .besteht ∧ einziehung109 (.ertrag .dienstbarkeit) = .offen ∧
    einziehung109 .sonstiges = .nichtGeregelt := by
  decide

/-- **§ 109 Abs 2 Satz 2 mit § 112 (für alle Wertungen):** Bedarf die Verfügung der Zustimmung und fehlt sie, kann der Verwalter sie nicht vornehmen, auch wenn sie erforderlich ist und auch bei einer Unterlassungsklage. -/
theorem vornahme109_ohne_zustimmung (erforderlich : Wertung) (unterlassungsklage : Bool) :
    vornahme109 erforderlich unterlassungsklage .ja false = .ausgeschlossen := by
  simp [vornahme109]

/-- **§ 109 Abs 2 Satz 2 (Beispiele):** Erforderlich und nicht zustimmungsbedürftig: `besteht`; mit Zustimmung ebenso; nicht erforderlich: ‚nicht geregelt‘; die Unterlassungsklage: `besteht`; offen, ob zustimmungsbedürftig: `offen`. Mietzinsklage ohne Zustimmung (OGH RS0116015, ordentliche Verwaltung): `besteht`. -/
theorem vornahme109_beispiele :
    vornahme109 .ja false .nein false = .besteht ∧ vornahme109 .ja false .ja true = .besteht ∧
    vornahme109 .nein false .nein false = .nichtGeregelt ∧ vornahme109 .nein true .nein false = .besteht ∧
    vornahme109 .ja false .offen false = .offen ∧ vornahme109 .nein false .offen false = .nichtGeregelt ∧
    vornahme109 .ja false (beduerftig112 12 .ja .sonstige) false = .besteht := by
  decide

/-- **§ 112 Abs 1 (Beispiele, Grenze):** Voraussichtliche Dauer 24 Monate: ein Mietvertrag auf 24 Monate fällt nicht unter Z 1 (nach der ordentlichen Verwaltung: `nein`), auf 25 Monate `ja`; unbefristet `offen`, außerhalb der ordentlichen Verwaltung `ja`; die Verpachtung der Liegenschaft und der Erträgnisse stets `ja`; eine andere Verfügung nach der ordentlichen Verwaltung. -/
theorem beduerftig112_grenzen :
    beduerftig112 24 .ja (.mietvertrag (some 24)) = .nein ∧
    beduerftig112 24 .ja (.mietvertrag (some 25)) = .ja ∧
    beduerftig112 24 .nein (.mietvertrag (some 12)) = .ja ∧
    beduerftig112 24 .ja (.mietvertrag none) = .offen ∧
    beduerftig112 24 .nein (.mietvertrag none) = .ja ∧
    beduerftig112 24 .ja .verpachtungLiegenschaft = .ja ∧
    beduerftig112 24 .ja .verpachtungErtraegnisse = .ja ∧
    beduerftig112 24 .offen .sonstige = .offen ∧ beduerftig112 24 .ja .sonstige = .nein := by
  decide

/-- **§ 112 Abs 1 (Spannung):** Ein zustimmungsbedürftiger Mietvertrag ohne Zustimmung: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nichtig (RS0002668), zusammen `offen`; mit Zustimmung in beiden nicht geregelt; eine Verpachtung ohne Zustimmung: der Rechtssatz sagt nichts. -/
theorem gueltig112_spannung :
    gueltigNach112 .wortlaut (.mietvertrag (some 60)) .ja false = .nichtGeregelt ∧
    gueltigNach112 .rechtsprechung (.mietvertrag (some 60)) .ja false = .ausgeschlossen ∧
    gueltig112 (.mietvertrag (some 60)) .ja false = .offen ∧
    gueltig112 (.mietvertrag (some 60)) .ja true = .nichtGeregelt ∧
    gueltig112 (.mietvertrag (some 12)) .nein false = .nichtGeregelt ∧
    gueltigNach112 .rechtsprechung (.mietvertrag none) .offen false = .offen ∧
    gueltig112 .verpachtungLiegenschaft .ja false = .nichtGeregelt := by
  decide

/-- **§ 112 Abs 1 Z 3 (Beispiele):** Die Versteigerung obliegt dem Vollstreckungsorgan; zum Verwalter sagt Z 3 nichts. -/
theorem versteigerung112_beispiele :
    versteigerung112 .vollstreckungsorgan = .besteht ∧ versteigerung112 .verwalter = .nichtGeregelt := by
  decide

/-- **§ 112 Abs 3 (für alle Wertungen, ‚immer‘):** Der Miteigentümer, der die Verwaltung übertragen hat, ist unabhängig davon einzuvernehmen, ob es rechtzeitig möglich ist; der betreibende Gläubiger nicht, wenn es nicht rechtzeitig möglich ist. -/
theorem einvernehmung112_immer (beduerftig wichtig r1 r2 : Wertung) :
    einvernehmung112 (.miteigentuemer true) beduerftig wichtig r1 = einvernehmung112 (.miteigentuemer true) beduerftig wichtig r2 ∧
    einvernehmung112 .betreibenderGlaeubiger beduerftig wichtig .nein = .nichtGeregelt := by
  cases beduerftig <;> simp [einvernehmung112, Wertung.und, folgeWenn]

/-- **§ 112 Abs 2 und 3 (Beispiele):** Zustimmungsbedürftig und rechtzeitig möglich: Gläubiger und Verpflichteter einzuvernehmen; Gefahr im Verzug: nicht geregelt. Eine Maßregel von besonderer Wichtigkeit innerhalb der ordentlichen Verwaltung: der Miteigentümer ja, der Gläubiger nicht. Ohne übertragene Verwaltung und für andere sagen die Absätze nichts. -/
theorem einvernehmung112_beispiele :
    einvernehmung112 .betreibenderGlaeubiger .ja .nein .ja = .besteht ∧
    einvernehmung112 .verpflichteter .ja .nein .nein = .nichtGeregelt ∧
    einvernehmung112 .verpflichteter .ja .nein .offen = .offen ∧
    einvernehmung112 (.miteigentuemer true) .nein .ja .nein = .besteht ∧
    einvernehmung112 .betreibenderGlaeubiger .nein .ja .ja = .nichtGeregelt ∧
    einvernehmung112 (.miteigentuemer false) .ja .ja .ja = .nichtGeregelt ∧
    einvernehmung112 .sonstiger .ja .ja .ja = .nichtGeregelt := by
  decide

/-- **§ 110 Satz 1 und 3 (Beispiele):** Leistungen, die Einkünfte sind: aufzufordern; vollständig nur mit Urkunde und Hinweis. -/
theorem aufforderung110_beispiele :
    aufforderung110 .ja = .besteht ∧ aufforderung110 .nein = .nichtGeregelt ∧
    vollstaendig110 true true = true ∧ vollstaendig110 true false = false ∧ vollstaendig110 false true = false := by
  decide

/-- **§ 110 Satz 2 und 4 (Beispiele):** Bewilligung am 1. Dezember 2026, Aufforderung am 10. Dezember. Zahlung am 11. Dezember: nicht befreit (ohne Hinweis `offen`); am 10. Dezember `offen`. Zahlung am 5. Dezember: befreit, außer die Kenntnis ist bewiesen; offen: `offen`. Zahlung am Tag der Bewilligung: befreit; davor: § 110 sagt nichts. Aufforderung vor der Bewilligung: `none`. -/
theorem befreit110_beispiele :
    befreit110 einleitung106 (some (kt 2026 12 10)) true .nein (zahlung106 (kt 2026 12 11) false false) = some .ausgeschlossen ∧
    befreit110 einleitung106 (some (kt 2026 12 10)) false .nein (zahlung106 (kt 2026 12 11) false false) = some .offen ∧
    befreit110 einleitung106 (some (kt 2026 12 10)) true .nein (zahlung106 (kt 2026 12 10) false false) = some .offen ∧
    befreit110 einleitung106 (some (kt 2026 12 10)) true .nein (zahlung106 (kt 2026 12 5) false false) = some .besteht ∧
    befreit110 einleitung106 (some (kt 2026 12 10)) true .ja (zahlung106 (kt 2026 12 5) false false) = some .ausgeschlossen ∧
    befreit110 einleitung106 none true .offen (zahlung106 (kt 2026 12 5) false false) = some .offen ∧
    befreit110 einleitung106 none true .nein (zahlung106 (kt 2026 11 30) false false) = some .nichtGeregelt ∧
    befreitNach110 .wortlaut einleitung106 none true .nein (zahlung106 (kt 2026 12 1) false false) = some .besteht ∧
    befreitNach110 .rechtsprechung einleitung106 none true .nein (zahlung106 (kt 2026 12 1) false false) = some .besteht ∧
    befreit110 einleitung106 (some (kt 2026 11 30)) true .nein (zahlung106 (kt 2026 12 5) false false) = none := by
  decide

/-- **§ 110 Satz 4 (Spannung):** Eine nicht angemerkte Vorauszahlung für mehrere Zinstermine am 5. Dezember, ohne bewiesene Kenntnis: nach dem Wortlaut befreit, nach der Rechtsprechung nicht (RS0002665), zusammen `offen`; angemerkt in beiden Sichten befreit. Vor der Bewilligung geleistet: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nicht befreit. -/
theorem befreit110_spannung :
    befreitNach110 .wortlaut einleitung106 none true .nein (zahlung106 (kt 2026 12 5) true false) = some .besteht ∧
    befreitNach110 .rechtsprechung einleitung106 none true .nein (zahlung106 (kt 2026 12 5) true false) = some .ausgeschlossen ∧
    befreit110 einleitung106 none true .nein (zahlung106 (kt 2026 12 5) true false) = some .offen ∧
    befreit110 einleitung106 none true .nein (zahlung106 (kt 2026 12 5) true true) = some .besteht ∧
    befreitNach110 .wortlaut einleitung106 none true .nein (zahlung106 (kt 2026 6 1) true false) = some .nichtGeregelt ∧
    befreitNach110 .rechtsprechung einleitung106 none true .nein (zahlung106 (kt 2026 6 1) true false) = some .ausgeschlossen := by
  decide

/-- **§ 110 Satz 2 (für alle Zahlungen und Sichten):** Nach einer vollständigen Aufforderung, die vor dem Tag der Zahlung liegt und nicht vor der Bewilligung, befreit die Zahlung an den Verpflichteten nie. -/
theorem befreit110_nach_aufforderung (s : Sicht5b) (ein : Einleitung97) (a : KalenderTag) (bewiesen : Wertung) (z : Zahlung110)
    (hb : ein.bewilligung.val.toTag ≤ a.val.toTag) (ha : a.val.toTag < z.tag.val.toTag) :
    befreitNach110 s ein (some a) true bewiesen z = some .ausgeschlossen := by
  have h1 : ¬ a.val.toTag < ein.bewilligung.val.toTag := by omega
  simp [befreitNach110, h1, ha]

/-- **§ 111 Satz 1 (Beispiele, Spannung):** Anmerkung im Zeitpunkt 100. Vertrag im Zeitpunkt 90: unberührt; 100: `offen`; 110: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung relativ unwirksam (RS0115476), zusammen `offen`. Noch nicht angemerkt: nicht geregelt. -/
theorem unberuehrt111_beispiele :
    unberuehrt111 einleitung106 none 90 = .besteht ∧
    unberuehrt111 einleitung106 none 100 = .offen ∧
    unberuehrtNach111 .wortlaut einleitung106 none 110 = .nichtGeregelt ∧
    unberuehrtNach111 .rechtsprechung einleitung106 none 110 = .ausgeschlossen ∧
    unberuehrt111 einleitung106 none 110 = .offen ∧
    unberuehrt111 { einleitung106 with anmerkung := none } none 90 = .nichtGeregelt := by
  decide

/-- **§ 111 Satz 2 mit §§ 30 und 33 MRG und § 1118 ABGB (Beispiele):** Der Verwalter kündigt gerichtlich wegen Zinsrückstands (§ 30 Abs 2 Z 1 MRG: gemahnt, 30 Tage Rückstand bei acht Tagen üblicher Frist), der Mieter zahlt nicht: wirksam; dieselbe Kündigung schriftlich: unwirksam; der Mieter zahlt vor Schluss ohne grobes Verschulden: aufgehoben. Räumungsklage wegen eines eingemahnten Rückstands von 1 Cent (§ 1118): `besteht`. Der Verpflichtete kündigt: nach der Rechtsprechung (RS0002660) ausgeschlossen, zusammen `offen`; seine Räumungsklage: nicht geregelt. -/
theorem beendigung111_beispiele :
    let l : MRG.Kuendigung.Lage :=
      { mahnungNachFaelligkeit := true, rueckstandTage := 30, ueblicheFristTage := 8,
        erheblichNachteiligerGebrauch := .nein, ganzWeitergegeben := false, benoetigtInNaherZeit := .nein,
        unverhaeltnismaessigHoheGegenleistung := .nein, mieterVerstorben := false, dientEintrittsberechtigten := .nein,
        regelmaessigVerwendet := .ja, abwesendKurUnterrichtBeruf := false, weitere := [] }
    beendigung111 .kuendigung .verwalter
        (sonstMRG111 .gerichtlich (MRG.Kuendigung.ausgang l [.z1] .nein false)) = .besteht ∧
    beendigung111 .kuendigung .verwalter
        (sonstMRG111 .schriftlich (MRG.Kuendigung.ausgang l [.z1] .nein false)) = .ausgeschlossen ∧
    beendigung111 .kuendigung .verwalter
        (sonstMRG111 .gerichtlich (MRG.Kuendigung.ausgang l [.z1] .nein true)) = .ausgeschlossen ∧
    beendigung111 .raeumung .verwalter (sonst1118 .nein true 1 false) = .besteht ∧
    beendigung111 .raeumung .verwalter (sonst1118 .nein false 1 false) = .nichtGeregelt ∧
    beendigungNach111 .wortlaut .kuendigung .verpflichteter .besteht = .nichtGeregelt ∧
    beendigungNach111 .rechtsprechung .kuendigung .verpflichteter .besteht = .ausgeschlossen ∧
    beendigung111 .kuendigung .verpflichteter .besteht = .offen ∧
    beendigung111 .raeumung .verpflichteter .besteht = .nichtGeregelt := by
  decide

/-- **§ 111 Satz 2 mit MRG (Zuordnung, für alle Ausgänge):** Eine gerichtliche Kündigung des Verwalters ist genau dann wirksam, wenn sie es im Kündigungsverfahren nach dem MRG ist. -/
theorem sonstMRG111_wirksam (a : MRG.Kuendigung.Ausgang) :
    beendigung111 .kuendigung .verwalter (sonstMRG111 .gerichtlich a) = .besteht ↔ a = .kuendigungWirksam := by
  cases a <;> decide

/-- **§ 111 Satz 2 mit § 112 Abs 1 Z 1 (Beispiele, Lesarten und Spannung):** Ortsüblich 36 Monate, voraussichtlich 24 Monate: 24 Monate `besteht`; 30 Monate nach der Lesart (Vorrang § 112: ausgeschlossen, Vorrang § 111: besteht), zusammen `offen`; 48 Monate `ausgeschlossen`. Mit Zustimmung: 30 und genau 36 Monate `besteht` (§ 111 Satz 2), 48 Monate ‚nicht geregelt‘ (die Zustimmung ist nur notwendige Bedingung). Ortsüblich 12, voraussichtlich 24 Monate, Vertrag auf 18 Monate: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nur mit Genehmigung (RS0002670), zusammen `offen`. -/
theorem mietvertrag111_beispiele :
    mietvertrag111 36 24 24 false = .besteht ∧
    mietvertragNach111 .wortlaut .vorrang112 36 24 30 false = .ausgeschlossen ∧
    mietvertragNach111 .wortlaut .vorrang111 36 24 30 false = .besteht ∧
    mietvertrag111 36 24 30 false = .offen ∧
    mietvertrag111 36 24 48 false = .ausgeschlossen ∧
    mietvertrag111 36 24 30 true = .besteht ∧
    mietvertrag111 36 24 36 true = .besteht ∧
    mietvertrag111 36 24 48 true = .nichtGeregelt ∧
    mietvertrag111 12 24 18 true = .nichtGeregelt ∧
    mietvertragNach111 .wortlaut .vorrang112 12 24 18 false = .nichtGeregelt ∧
    mietvertragNach111 .rechtsprechung .vorrang112 12 24 18 false = .ausgeschlossen ∧
    mietvertrag111 12 24 18 false = .offen := by
  decide

/-- **§ 111 Satz 2 mit § 112 Abs 1 Z 1 (für alle Dauern):** Ein Mietvertrag bis zur ortsüblichen und bis zur voraussichtlichen Dauer ist in allen Lesarten und Sichten ohne Zustimmung zulässig; einer über beiden in keiner. -/
theorem mietvertrag111_eindeutig (o v d : Nat) :
    (d ≤ o → d ≤ v → mietvertrag111 o v d false = .besteht) ∧
    (o < d → v < d → mietvertrag111 o v d false = .ausgeschlossen) := by
  constructor
  · intro h1 h2
    have h3 : ¬ v < d := by omega
    simp [mietvertrag111, mietvertragNach111, beduerftig112, h1, h3, beide5b, Wertung.nicht]
  · intro h1 h2
    have h3 : ¬ d ≤ o := by omega
    simp [mietvertrag111, mietvertragNach111, beduerftig112, h3, h2, beide5b]

end AustrianLawLean.EO.Zwangsverwalter106
