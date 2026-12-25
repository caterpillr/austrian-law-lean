import AustrianLawLean.EO.Bewilligung63
import AustrianLawLean.EO.Beschluesse60
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.ZPO.Rekursverfahren521

/-!
# Rekurs, Rekursbeschränkungen, Ausführung der Beschlüsse, Vollzugsbeschwerde und Widerspruch (§§ 65 bis 70 EO)

Das Modul erfasst den Rekurs gegen Beschlüsse im Exekutionsverfahren samt den Ausnahmen von § 517 ZPO, der Zweiseitigkeit nach § 521a ZPO und der Vertretung durch den Kinder- und Jugendhilfeträger (§ 65), die Beschlüsse ohne abgesondertes Rechtsmittel, die Anfechtung der Höhe einer Sicherheitsleistung und der amtswegigen Überweisung (§ 66), die Ausführung der Beschlüsse vor Ablauf der Rekursfrist, die fehlende hemmende Wirkung des Rekurses und die Mitteilungen an das Vollzugsgericht (§ 67), die Vollzugsbeschwerde (§ 68), die Ersuchen an andere Gerichte und Behörden (§ 69) und den Widerspruch (§ 70). Gerechnet wird über die ZPO-Module zum Rekurs (`ZPO.Rekurs514`, `ZPO.Rekursverfahren521`) und über `Saeumnis55a` (§ 58), `Bewilligungsverfahren54b` (§ 54c), `Vollstreckungsorgan24`, `Beschluesse60`, `Zustaendigkeit5b` und `Bewilligung63` (§ 63a).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 65 (`NOR40234042`), § 66 (`NOR40233584`), § 67 (`NOR40237082`), § 68 (`NOR40233586`), § 69 (`NOR40237083`), § 70 (`NOR40233588`).

Zitate:
* **§ 65 EO:**
  * § 65 Abs 1: „Wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse ist das Rechtsmittel des Rekurses zulässig, soweit das gegenwärtige Gesetz dieselben weder für unanfechtbar erklärt, noch ein abgesondertes Rechtsmittel wider sie versagt.“
  * § 65 Abs 2: „§ 517 ZPO gilt nicht für die Exekution auf das unbewegliche Vermögen, für Beschlüsse, mit denen über die Bewilligung, Einstellung, Aufschiebung oder Fortsetzung der Exekution, eine Geldstrafe oder eine Haft entschieden wird, sowie für die im § 402 aufgezählten Beschlüsse.“
  * § 65 Abs 3 Satz 1: „§ 521a ZPO ist nur anzuwenden, wenn“
  * § 65 Abs 3 Z 1: „es sich um Entscheidungen über die Kosten des Exekutionsverfahrens handelt oder“
  * § 65 Abs 3 Z 2: „es sich um Entscheidungen über den Antrag auf Einstellung, Einschränkung oder Aufschiebung der Exekution handelt oder“
  * § 65 Abs 3 Z 3: „dies sonst in diesem Gesetz angeordnet ist.“
  * § 65 Abs 4 Satz 1: „Schreitet der Kinder- und Jugendhilfeträger als Partei oder Parteienvertreter ein, so besteht für ihn keine Vertretungspflicht.“
  * § 65 Abs 4 Satz 2: „Er ist anwaltlich vertretenen Parteien gleichzuhalten.“
* **§ 66 EO:**
  * § 66 Abs 1 Satz 1: „Gegen Beschlüsse, durch die“
  * § 66 Abs 1 Z 1: „Tagsatzungen anberaumt oder erstreckt werden oder“
  * § 66 Abs 1 Z 2: „eine Einvernehmung der Parteien oder der sonst am Exekutionsverfahren beteiligten Personen angeordnet wird oder“
  * § 66 Abs 1 Z 3: „der Auftrag zur Vorlage des Exekutionstitels nach § 54b Abs. 2 oder § 54d Abs. 1 erteilt wird, sowie“
  * § 66 Abs 1 Z 4: „gegen die zur Durchführung einzelner Exekutionsakte an die Vollstreckungsorgane erlassenen Aufträge“
  * § 66 Abs 1 Schlussteil: „ist ein abgesondertes Rechtsmittel nicht gestattet.“
  * § 66 Abs 2: „Die Höhe einer aufgetragenen Sicherheitsleistung kann nur dann angefochten werden, wenn sie 2 700 Euro übersteigt.“
  * § 66 Abs 3: „Gegen eine von Amts wegen angeordnete Überweisung des Exekutionsverfahrens ist kein Rekurs zulässig.“
* **§ 67 EO:**
  * § 67 Abs 1: „Die gerichtlichen Beschlüsse im Exekutionsverfahren können, sofern das gegenwärtige Gesetz nichts anderes bestimmt, schon vor Ablauf der Rekursfrist in Vollzug gesetzt werden.“
  * § 67 Abs 2: „Dem Rekurs kommt eine die Ausführung des angefochtenen Beschlusses hemmende Wirkung nur in den im Gesetz besonders bezeichneten Fällen zu.“
  * § 67 Abs 3 Satz 1: „Von der Erhebung des Rekurses gegen die Exekutionsbewilligung ist das Vollzugsgericht durch das ersuchende Gericht nur dann zu benachrichtigen, wenn letzteres infolge des Rekurses die Vollziehung des angefochtenen Beschlusses aufgeschoben hat.“
  * § 67 Abs 3 Satz 2: „Die rechtskräftige Erledigung des Rekurses ist dem Vollzugsgericht nicht nur in diesem Fall, sondern jedes Mal zur Kenntnis zu bringen, wenn der die Exekution bewilligende Beschluss infolge des Rekurses aufgehoben oder abgeändert worden ist.“
  * § 67 Abs 4: „Das Vollzugsgericht hat sodann je nach dem Inhalt der ihm zukommenden Mitteilungen alle zur Fortsetzung oder zur Einstellung, Einschränkung oder Aufschiebung des Exekutionsvollzugs erforderlichen Anordnungen zu erlassen.“
* **§ 68 EO:**
  * § 68 Satz 1: „Wer sich durch einen Vorgang des Exekutionsvollzugs, insbesondere durch eine Amtshandlung des Vollstreckungsorgans oder des Verwalters oder durch die Verweigerung einer Exekutionshandlung, für beschwert erachtet, kann vom Exekutionsgericht Abhilfe verlangen.“
  * § 68 Satz 2: „Die Vollzugsbeschwerde ist innerhalb von 14 Tagen nach Kenntnis vom Exekutionsvollzug oder von der Verweigerung der Exekutionshandlung einzubringen.“
* **§ 69 EO:**
  * § 69 Satz 1: „Ersuchen an eine Behörde.“
  * § 69 Satz 2: „Das Exekutionsgericht hat mit der Erlassung der erforderlichen Ersuchschreiben von amtswegen vorzugehen, wenn sich im Laufe eines Exekutionsverfahrens die Notwendigkeit ergibt, behufs Vornahme einzelner, außerhalb des Sprengels des Exekutionsgerichts zu bewirkender Exekutionsmaßregeln oder überhaupt zur Erledigung eines anhängigen Exekutionsverfahrens die Mitwirkung eines anderen Gerichtes in Anspruch zu nehmen, oder wenn während eines Exekutionsverfahrens die Mitwirkung anderer Behörden notwendig wird.“
* **§ 70 EO:**
  * § 70 Abs 1 Satz 1: „Ein Widerspruch kann gegen eine Entscheidung erhoben werden, wenn dies in diesem Gesetz vorgesehen ist.“
  * § 70 Abs 1 Satz 2: „Der Widerspruch muss innerhalb von vierzehn Tagen nach Zustellung des Beschlusses bei dem Gericht erhoben werden, das die Entscheidung getroffen hat.“
  * § 70 Abs 2: „Durch die Erhebung des Widerspruches wird die Vollziehung der getroffenen Entscheidung nicht gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 65 (270 Treffer, nur die ersten zehn gelesen), § 66 (16 Treffer, nur die ersten zehn gelesen), § 67 (9 Treffer), § 68 (25 Treffer, nur die ersten zehn gelesen), § 69 (7 Treffer), § 70 (10 Treffer). VwGH/VfGH: nicht abgefragt. Bis 2021 regelte § 70 Abs 1 und 2 EO (‚Executionsgericht‘), was heute § 67 Abs 3 und 4 regeln (RIS, § 70 in der Fassung vom 30. Juni 2021, `NOR12038096`); die Rechtssätze zu § 70 betreffen daher die frühere Gliederung, nicht den heutigen Widerspruch. Ebenso betreffen die Rechtssätze zu § 69 Abs 1 und 2 die frühere Gliederung. Rechtssätze im Wortlaut:
* § 65, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 3Ob167/26v; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren.« Einordnung: Betrifft den Revisionsrekurs (§ 528 ZPO über § 78 EO); § 65 Abs 1 schließt die Regeln der ZPO über die Zulässigkeit nicht aus. Hier nicht eigens modelliert (die Anwendung der ZPO regelt § 78).
* § 65, OGH **RS0002396** (`ECLI:AT:OGH0002:1964:RS0002396`, 3Ob65/64; 3Ob69/64; 1Ob171/64; 2Ob102/26b; 2026-10-01): »Das bezüglich der Hauptsache fehlende Anfechtungsinteresse kann nicht durch das Interesse an der Beseitigung der Kostenentscheidung der zweiten Instanz ersetzt werden.« Einordnung: Rechtsschutzinteresse als Voraussetzung des Rekurses; gerechnet als Eingabe Rechtsschutzinteresse in `rekurs65` (Sicht Rechtsprechung, über `ZPO.Rekurs514.rekursZulaessig514`).
* § 65, OGH **RS0002495** (`ECLI:AT:OGH0002:1973:RS0002495`, 3Ob137/73; 8Ob272/73; 3Ob31/74; 9ObA60/26b; 2026-09-30): »Das für die Zulässigkeit des Rechtsmittels im Zeitpunkt der Rechtsmittelentscheidung erforderliche Rechtsschutzinteresse fehlt, wenn der Entscheidung nur mehr theoretisch-abstrakte Bedeutung zukäme« Einordnung: Wie RS0002396; in `rekurs65` (Sicht Rechtsprechung) gerechnet.
* § 65, OGH **RS0123123** (`ECLI:AT:OGH0002:2007:RS0123123`, 3Ob205/07d; 3Ob172/09d; 3Ob206/09d; 3Ob95/26f; 2026-09-29): »Bestreitet der Verpflichtete, dass der behauptete Sachverhalt rechtlich ein Zuwiderhandeln gegen das titelmäßige Duldungs- oder Unterlassungsgebot darstellt, steht ihm dafür nur der Rekurs, nicht auch die Impugnationsklage zur Verfügung.« Einordnung: Abgrenzung von Rekurs und Impugnationsklage bei der Unterlassungsexekution (§§ 36, 355); nicht modelliert.
* § 65, OGH **RS0002445** (`ECLI:AT:OGH0002:1966:RS0002445`, 8Ob81/66; 5Ob226/68; 6Ob71/67; 9Ob52/26a; 2026-07-31): »Das Neuerungsverbot gilt auch im Rechtsmittelverfahren gegen eine einstweilige Verfügung.« Einordnung: Betrifft das Rekursverfahren über einstweilige Verfügungen (§ 402, in `Verfuegungsrekurs402`); das Neuerungsverbot selbst ist dort nicht modelliert, siehe `ZPO.Revisionsrekurs526.neuerungImRevisionsrekurs526`.
* § 65, OGH **RS0118686** (`ECLI:AT:OGH0002:2004:RS0118686`, 3Ob162/03z (3Ob163/03x); 3Ob52/04z; 3Ob39/04p; 8Ob65/26f; 2026-06-24): »bleibt das Exekutionsbewilligungsverfahren - so auch bei der Exekution nach § 355 EO - in erster Instanz jedenfalls einseitig. In zweiter Instanz bleibt es gleichfalls weiterhin einseitig, soweit die Herstellung der Waffengleichheit im Rekursverfahren durch Anhörung des Rekursgegners nicht aus besonderen - nur von der zweiten Instanz im Einzelfall im Rahmen ihres pflichtgemäßen rechtlichen Ermessens beurteilbaren - Gründen geboten erscheint« Einordnung: Über den Wortlaut hinaus (Analogie); gerechnet in `zweiseitig65` (Sicht Rechtsprechung, siehe Spannungen).
* § 65, OGH **RS0106417** (`ECLI:AT:OGH0002:1996:RS0106417`, 3Ob2155/96z; 3Ob87/26d; 2026-06-23): »Der Zessionar der gepfändeten Geldforderung hat keine Beteiligtenstellung im Exekutionsverfahren und damit keine Legitimation zum Antrag auf Einstellung der Exekution.« Einordnung: Betrifft die Antragslegitimation zur Einstellung (§ 39); nicht modelliert.
* § 65, OGH **RS0116198** (`ECLI:AT:OGH0002:2002:RS0116198`, 3Ob216/01p; 3Ob149/02m; 3Ob20/03t; 3Ob70/26d; 2026-06-23): »Der Rekurs (und auch der Revisionsrekurs) ist im Verfahren nach der EO - sieht man von den Ausnahmen nach § 84 Abs 1 und § 402 Abs 1 EO ab - stets einseitig.« Einordnung: Rechtssatz zu einer früheren Fassung (vor Abs 3 Z 1 und 2); für Entscheidungen außerhalb des Abs 3 deckt er sich mit `zweiseitig65` (`ausgeschlossen`).
* § 65, OGH **RS0043815** (`ECLI:AT:OGH0002:1958:RS0043815`, 2Ob672/57; 3Ob354/59; 4Ob146/61; 4Ob38/26f; 2026-06-02): »Das Rechtsschutzbedürfnis ist eine Voraussetzung der Rechtsmittelzulässigkeit.« Einordnung: Wie RS0002396; in `rekurs65` (Sicht Rechtsprechung) gerechnet.
* § 65, OGH **RS0106418** (`ECLI:AT:OGH0002:1996:RS0106418`, 3Ob2286/96i; 3Ob207/25z; 3Ob196/25g; 2026-03-25): »der Verpflichtete ist damit antragslegitimiert und rechtsmittellegitimiert.« Einordnung: Beschwer des Verpflichteten schon ab dem Exekutionsantrag; Eingabe Beschwer in `rekurs65`, nicht eigens modelliert.
* § 66, OGH **RS0109013** (`ECLI:AT:OGH0002:1997:RS0109013`, 3Ob275/97f; 1997-11-26): »ist nicht abgesondert anfechtbar.« Einordnung: Über die Z 1 bis 4 hinaus; gerechnet in `abgesondert66` (Fall `Beschluss66.wertnachweis`, siehe Spannungen).
* § 66, OGH **RS0028000** (`ECLI:AT:OGH0002:1994:RS0028000`, 3Ob56/94; 1994-09-07): »handelt es sich bei der gemäß § 131 Z 3 Geo notwendigen Weisung der Übergabe an den Grundbuchsführer zum Vollzug um keinen mit Rekurs anfechtbaren Beschluß.« Einordnung: Über die Z 1 bis 4 hinaus; gerechnet in `abgesondert66` (Fall `Beschluss66.uebergabeGrundbuch`, siehe Spannungen).
* § 66, OGH **RS0002054** (`ECLI:AT:OGH0002:1985:RS0002054`, 3Ob57/85 (3Ob58/85 - 3Ob60/85); 1985-06-12): »ist von der Rechtmittelbeschränkung des § 66 EO nicht betroffen und daher durch ein abgesondertes Rechtmittel anfechtbar.« Einordnung: Bestätigt, dass Z 1 nur Anberaumung und Erstreckung erfasst; `abgesondert66` (Fall `Beschluss66.verlegungVerworfen`: ‚nicht geregelt‘).
* § 66, OGH **RS0002058** (`ECLI:AT:OGH0002:1985:RS0002058`, 3Ob57/85 (3Ob58/85 - 3Ob60/85); 1985-06-12): »hat die Partei (hier: Verpflichtete) die zu denKosten des Verfahrens über ihren Tagsatzungsverlegungsantrag zählenden Kosten ihres Rekurses an den OGH ohne Rücksicht auf die endgültige Entscheidung über diesen selbst zu tragen.« Einordnung: Betrifft die Kosten (§ 74); nicht modelliert.
* § 66, OGH **RS0000671** (`ECLI:AT:OGH0002:1985:RS0000671`, 3Ob168/84; 1985-02-13): »Gegen einen solchen Beschluss ist aber gemäß § 66 EO ein abgesondertes Rechtsmittel nicht gestattet.« Einordnung: Gerechnet in `abgesondert66` (Fall `Beschluss66.weisungVorlaeufig`, Sicht Rechtsprechung) und in `Vollstreckungsorgan24.rechtsmittelGegenWeisung25` (Satz `weisung66_wie_25`).
* § 66, OGH **RS0002051** (`ECLI:AT:OGH0002:1985:RS0002051`, 3Ob168/84; 1985-02-13): »Der zum Vollzug einer Exekution erteilte Auftrag einer Eintragung im Grundbuch ist kein "an das Vollstreckungsorgan" erlassener Auftra iS des § 66 EO« Einordnung: Gerechnet in `abgesondert66` (Fall `Beschluss66.grundbuchseintragung`: ‚nicht geregelt‘).
* § 66, OGH **RS0002048** (`ECLI:AT:OGH0002:1985:RS0002048`, 3Ob168/84; 1985-02-13): »daß weder der Wortlaut dieser Bestimmung noch der Zweck dieser Regelung gegen die Rechtsprechung ins Treffen geführt werden können, wonach § 66 EO auch auf vorläufige Unterlassung von Vollzugsmaßnahmen anzuwenden ist.« Einordnung: Gerechnet in `abgesondert66` (Fall `Beschluss66.weisungVorlaeufig`); der Rechtssatz nennt die Gegenansicht, daher nach dem Wortlaut `offen` (siehe Spannungen).
* § 66, OGH **RS0002060** (`ECLI:AT:OGH0002:1985:RS0002060`, 3Ob168/84; 1985-02-13): »Daß der betreibenden Partei gegen eine kurzfristige Verschiebung einer schon angeordneten Vollzugshandlung kein abgesondertes Rechtsmittel zustehen soll, ist sachlich sehr wohl gerechtfertigt« Einordnung: Begründung zu RS0000671; in `abgesondert66` gerechnet.
* § 66, OGH **RS0002050** (`ECLI:AT:OGH0002:1985:RS0002050`, 3Ob168/84; 1985-02-13): »Zu einer analogen Ausdehnung der Rechtmittelbeschränkung des § 66 EO auch auf den Fall« Einordnung: Gerechnet in `abgesondert66` (Fall `Beschluss66.grundbuchseintragung`: keine Analogie, ‚nicht geregelt‘).
* § 66, OGH **RS0002309** (`ECLI:AT:OGH0002:1967:RS0002309`, 5Ob169/67 (5Ob170/67, 5Ob228/67, 5Ob229/67); 1967-10-25): »Der Aufhebungsbeschluß des Rekursgerichtes über einen Verteilungsbeschluß des Erstgerichtes ist bei Rechtskraftvorbehalt anfechtbar« Einordnung: Betrifft den Revisionsrekurs gegen Aufhebungsbeschlüsse (§ 527 ZPO über § 78); nicht modelliert.
* § 67, OGH **RS0118832** (`ECLI:AT:OGH0002:2004:RS0118832`, 3Ob6/04k; 2004-03-25): »Die einmonatige Frist des § 231 Abs 2 erster Satz EO zur Erhebung der Widerspruchsklage beginnt mit der Zustellung des Verteilungsbeschlusses, unabhängig von dessen Rechtskraft, zu laufen.« Einordnung: Betrifft § 231; nicht modelliert.
* § 67, OGH **RS0030813** (`ECLI:AT:OGH0002:1994:RS0030813`, 3Ob56/94; 1994-09-07): »muß mit dem Vollzug durch grundbücherliche Eintragung nicht bis zur Zustellung des Sicherstellungsauftrages zugewartet werden.« Einordnung: Entspricht Abs 1 (Vollzug schon vor Ablauf der Rekursfrist); `vollzug67` gibt vor der Zustellung `besteht`.
* § 67, OGH **RS0002065** (`ECLI:AT:OGH0002:1953:RS0002065`, 2Ob567/53; 1Ob652/55; 3Ob94/91 (3Ob95/91); 1991-11-13): »Bewilligung einer am Zustelltag der einstweiligen Verfügung (Leistung "sofort") beantragten Exekution.« Einordnung: Entspricht Abs 1; `vollzug67`.
* § 67, OGH **RS0002071** (`ECLI:AT:OGH0002:1987:RS0002071`, 3Ob1008/87; 1987-06-17): »Ein im Exekutionsverfahren ergangener Kostenbestimmungsbeschluß ist vor Rechtskraft vollstreckbar (§ 67 Abs 1 EO).« Einordnung: Entspricht Abs 1; `vollzug67_beispiele`.
* § 67, OGH **RS0002069** (`ECLI:AT:OGH0002:1976:RS0002069`, 3Ob7/76; 1976-02-17): »Das Beugemittel der Strafverfügung gem § 354 Abs 2 EO ist gem § 67 EO sofort vollstreckbar.« Einordnung: Gerechnet in `hemmung67_gegen_524` (Abweichung von § 524 Abs 1 Satz 2 ZPO).
* § 67, OGH **RS0001711** (`ECLI:AT:OGH0002:1961:RS0001711`, 3Ob421/61; 1961-11-22): »Ein Antrag auf Forstsetzung einer aufgeschobenen Räumungsexekution ist nicht verfrüht« Einordnung: Folge von Abs 2 (der Rekurs hemmt nicht); nicht eigens modelliert.
* § 67, OGH **RS0001854** (`ECLI:AT:OGH0002:1952:RS0001854`, 1Ob847/52; 1952-10-15): »§ 524 Abs 2 ZPO kommt bei Rekursen gegen Exekutionsbewilligungsbeschlüsse nicht zur Anwendung.« Einordnung: Gerechnet in `hemmung524_67` (Sicht Rechtsprechung, siehe Spannungen).
* § 67, OGH **RS0002066** (`ECLI:AT:OGH0002:1950:RS0002066`, 2Ob254/50; 1950-04-22): »bedeutet nicht, daß die Exekution bewilligt werden darf, wenn die einstweilige Verfügung im Rechtsmittelweg beseitigt worden ist« Einordnung: Betrifft die Exekution aus einstweiligen Verfügungen (§§ 378 ff); nicht modelliert.
* § 67, OGH **RS0002073** (`ECLI:AT:OGH0002:1926:RS0002073`, 1Ob340/26; 1926-04-27): »Exekutionsfähigkeit einstweiliger Verfügungen.« Einordnung: Wie RS0002066; nicht modelliert.
* § 68, OGH **RS0002097** (`ECLI:AT:OGH0002:1957:RS0002097`, 3Ob117/57; 3Ob127/82; 3Ob56/84; 3Ob175/19k; 2019-09-11): »Zu einer Beschwerde nach § 68 EO sind nicht nur die Parteien des Exekutionsverfahrens, sondern auch dritte Personen berechtigt« Einordnung: Entspricht ‚Wer‘; `vollzugsbeschwerde68` kennt keine Beschränkung auf Parteien.
* § 68, OGH **RS0002125** (`ECLI:AT:OGH0002:1968:RS0002125`, 3Ob70/68 (3Ob71/68); 3Ob38/79; 3Ob123/84; 3Ob22/16f; 2016-05-18): »Auch eine Beschwerde nach § 68 EO kommt nur bei ganz krassen Verfahrensverstößen in Betracht.« Einordnung: Gerechnet in `vollzugsbeschwerde68` (Fall `Vorgang68.zuschlagMobiliar`, Sicht Rechtsprechung, siehe Spannungen).
* § 68, OGH **RS0002120** (`ECLI:AT:OGH0002:1955:RS0002120`, 3Ob120/55 (3Ob121/55); 3Ob1068/94; 3Ob2046/96w; 3Ob16/13v; 2013-02-20): »Es steht vielmehr in einem solchen Falle dem Verpflichteten frei, entweder gegen die Art der Durchführung des Vollzuges eine Beschwerde gemäß § 68 EO zu erheben« Einordnung: Entspricht Satz 1 (`Vorgang68.sonstiger`); das fehlende Recht auf Fortsetzung des beendeten Vollzugs ist nicht modelliert.
* § 68, OLG Wien **RW0000507** (`ECLI:AT:OLG0009:2011:RW0000507`, 1R127/11w; 2011-06-14; Gericht zweiter Instanz): »Die Exekution zur Sicherstellung kann auch aufgrund eines mangels rechtzeitiger Erstattung einer Klagebeantwortung nach § 396 Abs 1 ZPO gefällten Versäumungsurteils bewilligt werden.« Einordnung: Betrifft die Exekution zur Sicherstellung (§ 370); nicht einschlägig für § 68, nicht modelliert.
* § 68, OGH **RS0002099** (`ECLI:AT:OGH0002:1984:RS0002099`, 3Ob56/84; 3Ob30/00h; 3Ob101/08m; 2008-09-03): »Die Einvernehmung der Parteien oder sonstigen Beteiligten vor der Beschlussfassung über die Beschwerde ist in der EO nicht angeordnet« Einordnung: Gerechnet in `Bewilligungsverfahren54b.pflicht55`; hier nicht eigens modelliert.
* § 68, OGH **RS0112270** (`ECLI:AT:OGH0002:1999:RS0112270`, 3Ob28/99k; 3Ob73/03m; 2003-03-26): »Es steht ihr nur die Vollzugsbeschwerde nach § 68 EO offen.« Einordnung: Gerechnet in `Beschluesse60.antrag61`; Brücke `vollzugsbeschwerde68_statt_61`.
* § 68, OGH **RS0113436** (`ECLI:AT:OGH0002:2000:RS0113436`, 3Ob30/00h; 2000-02-28): »Gegenstand einer Vollzugsbeschwerde nach § 68 EO kann nur eine fehlerhafte Vollzugshandlung insbesondere die Amtshandlung eines Vollstreckers, jedoch nicht eine anfechtbare richterliche Entscheidung sein.« Einordnung: Gerechnet in `vollzugsbeschwerde68` (Fall `Vorgang68.entscheidung`, Sicht Rechtsprechung, siehe Spannungen).
* § 68, LG Krems/Donau **RKR0000154** (`ECLI:AT:LG00129:1998:RKR0000154`, 1R191/97m; 1998-09-02; Gericht zweiter Instanz): »Die Parteien können auf diesen Vorgang nur durch Vollzugsbeschwerde Einfluß nehmen.« Einordnung: Wie RS0112270; `vollzugsbeschwerde68_statt_61`.
* § 68, LG für ZRS Graz **RGZ0000002** (`ECLI:AT:LG00638:1996:RGZ0000002`, 4R687/96w; 1996-12-12; Gericht zweiter Instanz): »Für die Entscheidung über eine Beschwerde nach § 68 EO ist auch nach dem 30.6.1996 der Richter und nicht der Rechtspfleger zuständig.« Einordnung: Betrifft die Zuständigkeit nach dem Rechtspflegergesetz; nicht modelliert.
* § 68, OGH **RS0000703** (`ECLI:AT:OGH0002:1982:RS0000703`, 3Ob120/82; 5Ob73/93; 1993-07-13): »kann der Eigentümer auch mit Beschwerde nach § 68 EO Abhilfe suchen« Einordnung: Entspricht ‚Wer‘ (auch Dritte); Abgrenzung zur Klage nach § 37 nicht modelliert.
* § 69, OGH **RS0002137** (`ECLI:AT:OGH0002:1990:RS0002137`, 3Nd2/90; 1990-04-25): »iSd § 69 Abs 1 EO funktionell zuständig ist, obliegt es dem ersuchten Gericht, auch über die dabei entstehenden Kosten« Einordnung: Rechtssatz zur früheren Gliederung (§ 69 Abs 1 aF); betrifft die Kostenbestimmung, nicht modelliert.
* § 69, OGH **RS0002139** (`ECLI:AT:OGH0002:1990:RS0002139`, 3Nd2/90; 1990-04-25): »Zur Kostenbestimmung ist das Gericht berufen, bei dem die Handlung vorgenommen wurde, für die Kosten angesprochen werden.« Einordnung: Betrifft die Kostenbestimmung (§ 74); nicht modelliert.
* § 69, OGH **RS0000016** (`ECLI:AT:OGH0002:1984:RS0000016`, 3Ob2/84; 1984-02-22): »Das Exekutionsgericht darf den Vollzug ablehnen« Einordnung: Gerechnet in `Vollzug16.vollzugVerweigern17`; hier nicht eigens modelliert.
* § 69, OGH **RS0002278** (`ECLI:AT:OGH0002:1984:RS0002278`, 3Ob2/84; 1984-02-22): »Der EO kann nicht entnommen werden, daß der Vollzugsbeschluß des Exekutionsgerichtes nicht oder doch nicht abgesondert bekämpfbar wäre.« Einordnung: Entspricht § 65 Abs 1 (kein Ausschluss): `rekurs65` mit den Wertungen ‚unanfechtbar‘ und ‚abgesondertes Rechtsmittel versagt‘ jeweils `nein`.
* § 69, OGH **RS0000169** (`ECLI:AT:OGH0002:1950:RS0000169`, 3Nd349/50; 2Nd394/53; 7Nd35/57; 3Nd3/65; 1965-08-18): »eine neuerliche Exekutionsbewilligung ist nicht notwendig.« Einordnung: Betrifft den neuerlichen Vollzug nach § 18 Abs 4; nicht modelliert.
* § 69, OGH **RS0000603** (`ECLI:AT:OGH0002:1959:RS0000603`, 3Nd55/59; 1959-07-14): »In diesen Fällen hat das Exekutionsgericht das Gericht des neuen Wohnsitzes der verpflichteten Partei um den weiteren Vollzug zu ersuchen (§ 69 Abs 2 EO« Einordnung: Rechtssatz zur früheren Gliederung (§ 69 Abs 2 aF, heute § 69 Satz 2); entspricht `ersuchen69`.
* § 69, OGH **RS0001800** (`ECLI:AT:OGH0002:1952:RS0001800`, 3Nd331/52; 1952-11-05): »sondern es ist mit Rechtshilfeersuchen vorzugehen.« Einordnung: Entspricht `ersuchen69` (Mitwirkung eines anderen Gerichts); die Abgrenzung zu § 44 JN ist nicht modelliert.
* § 70, OGH **RS0002140** (`ECLI:AT:OGH0002:1987:RS0002140`, 3Ob104/87; 3Ob48/90; 3Ob103/90; 3Ob50/19b; 2019-05-23): »Das durch die Zustellung des Zahlungsverbotes an den Drittschuldner begründete Pfandrecht besteht weiter, auch wenn der Exekutionsantrag später infolge eines Rekurses abgewiesen wird.« Einordnung: Rechtssatz zur früheren Gliederung (§ 70 aF, heute § 67 Abs 3 und 4); Folge der ‚rechtskräftigen Erledigung‘ in § 67 Abs 3 Satz 2, nicht eigens modelliert.
* § 70, OGH **RS0001121** (`ECLI:AT:OGH0002:1991:RS0001121`, 3Ob22/91 (3Ob1032/91); 3Ob50/19b; 2019-05-23): »Es handelt sich bei der Bestimmung des § 70 Abs 2 EO nicht um eine Einstellung bzw um einen Einstellungsgrund iSd § 39 EO« Einordnung: Rechtssatz zur früheren Gliederung (§ 70 Abs 2 aF, heute § 67 Abs 4); was ‚erforderlich‘ ist, bleibt Wertung in `anordnungen67`.
* § 70, OGH **RS0132686** (`ECLI:AT:OGH0002:2019:RS0132686`, 3Ob50/19b; 2019-05-23): »In analoger Anwendung des § 70 Abs 2 EO ist das Erlöschen eines exekutiven Pfandrechts als Folge eines Einstellungsbeschlusses« Einordnung: Rechtssatz zur früheren Gliederung (heute § 67 Abs 4), betrifft das Erlöschen des Pfandrechts nach § 39; nicht modelliert.
* § 70, OGH **RS0132685** (`ECLI:AT:OGH0002:2019:RS0132685`, 3Ob50/19b; 2019-05-23): »Die Regelung des § 70 Abs 2 EO wurde zwar ausdrücklich nur für den Fall getroffen, dass Bewilligungs- und Exekutionsgericht verschieden sind, sie gilt jedoch sinngemäß auch dann, wenn dies Gerichte zusammenfallen.« Einordnung: Rechtssatz zur früheren Gliederung (§ 70 Abs 2 aF, heute § 67 Abs 4, gleicher Inhalt); gerechnet in `anordnungen67` (Sicht Rechtsprechung, siehe Spannungen).
* § 70, OGH **RS0105496** (`ECLI:AT:OGH0002:1996:RS0105496`, 3Ob119/95; 1996-06-26): »der Antrag ist aber nicht in Stattgebung des Rekurses abzuweisen, weil sich der Rang des Befriedigungsrechtes in diesem Fall nicht verschieben kann (siehe § 70 Abs 2 EO).« Einordnung: Rechtssatz zur früheren Gliederung (heute § 67 Abs 4); betrifft das Verbesserungsverfahren, nicht modelliert.
* § 70, OGH **RS0001633** (`ECLI:AT:OGH0002:1926:RS0001633`, 1Ob399/26; 1Ob307/47; 7Ob185/55; 3Ob80/90; 1990-07-11): »Über den mit einem Rekurs verbundenen Antrag auf Aufschiebung der Exekution hat auch nach Beginn des Exekutionsvollzuges das bewilligende Gericht zu entscheiden.« Einordnung: Entspricht § 67 Abs 3 Satz 1 (das ersuchende Gericht schiebt auf); `benachrichtigung67`.
* § 70, OGH **RS0002145** (`ECLI:AT:OGH0002:1990:RS0002145`, 3Ob48/90; 1990-06-13): »Die Abs 2 und 3 des § 70 EO gelten sinngemäß auch dann, wenn Bewilligungs- und Exekutionsgericht zusammenfallen.« Einordnung: Rechtssatz zur früheren Gliederung (§ 70 Abs 2 aF heute § 67 Abs 4; Abs 3 aF aufgehoben); wie RS0132685 in `anordnungen67`.
* § 70, OGH **RS0001725** (`ECLI:AT:OGH0002:1947:RS0001725`, 1Ob307/47; 7Ob185/55; 3Ob91/58; 3Ob79/86; 1986-09-17): »Über den Antrag auf Aufschiebung der Exekution, der mit einem Rekurs verbunden ist, hat auch nach Beginn der Exekutionsvollzuges das bewilligende Gericht zu entscheiden.« Einordnung: Wie RS0001633.
* § 70, OGH **RS0002147** (`ECLI:AT:OGH0002:1970:RS0002147`, 3Ob104/70; 1970-08-12): »Mangels Benachrichtigung von der Rekurserhebung gegen die Exekutionsbewilligung durch das Titelgericht iS des § 70 Abs 1 EO hat das Vollzugsgericht im Zeitpunkt seiner Entscheidung von der Wirksamkeit des Bewilligungsbeschlusses auszugehen.« Einordnung: Rechtssatz zur früheren Gliederung (§ 70 Abs 1 aF, heute § 67 Abs 3); Folge von § 67 Abs 2 und 3, nicht eigens modelliert.
* § 70, OGH **RS0002149** (`ECLI:AT:OGH0002:1928:RS0002149`, 3Ob1083/28; 1928-12-28): »Ist die Exekution vollzogen und beendet, so kann, wenn später die Exekutionsbewilligung im Rechtsmittelwege beseitigt wird, die Wiederherstellung des früheren Zustandes im Exekutionsverfahren nicht begehrt werden.« Einordnung: Grenze der Anordnungen nach § 67 Abs 4 (nur für einen laufenden Vollzug); nicht eigens modelliert.

## Spannungen

### Zweiseitiges Rekursverfahren über die Bewilligung
**Art:** Analogie

**Wortlaut:** § 65 Abs 3 Satz 1 EO: „§ 521a ZPO ist nur anzuwenden, wenn“ (`NOR40234042`)

**Rechtsprechung:** OGH RS0118686, zuletzt 2026: »In zweiter Instanz bleibt es gleichfalls weiterhin einseitig, soweit die Herstellung der Waffengleichheit im Rekursverfahren durch Anhörung des Rekursgegners nicht aus besonderen - nur von der zweiten Instanz im Einzelfall im Rahmen ihres pflichtgemäßen rechtlichen Ermessens beurteilbaren - Gründen geboten erscheint«

**Modell:** `zweiseitig65` schließt nach dem Wortlaut die Zweiseitigkeit für die Bewilligung aus (‚nur‘); nach der Rechtsprechung ist sie geboten, wenn die Waffengleichheit es im Einzelfall verlangt (Wertung). Beide Sichten zusammen `offen`, wenn die Waffengleichheit es verlangt (`zweiseitig65_sichten`).

### Abgesonderte Anfechtung über die Z 1 bis 4 hinaus
**Art:** Ergänzung

**Wortlaut:** § 66 Abs 1 Z 4 EO: „gegen die zur Durchführung einzelner Exekutionsakte an die Vollstreckungsorgane erlassenen Aufträge“ (`NOR40233584`)

**Rechtsprechung:** OGH RS0000671, 1985: »Gegen einen solchen Beschluss ist aber gemäß § 66 EO ein abgesondertes Rechtsmittel nicht gestattet.« OGH RS0109013, 1997: »ist nicht abgesondert anfechtbar.« OGH RS0028000, 1994: »handelt es sich bei der gemäß § 131 Z 3 Geo notwendigen Weisung der Übergabe an den Grundbuchsführer zum Vollzug um keinen mit Rekurs anfechtbaren Beschluß.«

**Modell:** `abgesondert66` gibt für die vorläufige Weisung, eine Vollzugshandlung nicht vorzunehmen, nach dem Wortlaut `offen` (die Gegenansicht in RS0002048 liest Z 4 nur für angeordnete Vollzugshandlungen), für den Auftrag zum Wertnachweis und die Übergabe an den Grundbuchsführer ‚nicht geregelt‘; nach der Rechtsprechung in allen drei Fällen `ausgeschlossen` (`abgesondert66_sichten`). Den Auftrag zur Eintragung im Grundbuch erfasst § 66 auch nach der Rechtsprechung nicht (RS0002051, RS0002050).

### Rekursfrist gegen Aufhebungsbeschlüsse
**Art:** Einschränkung

**Wortlaut:** § 65 Abs 1 EO: „Wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse ist das Rechtsmittel des Rekurses zulässig, soweit das gegenwärtige Gesetz dieselben weder für unanfechtbar erklärt, noch ein abgesondertes Rechtsmittel wider sie versagt.“ (`NOR40234042`)

**Rechtsprechung:** OGH RS0117667 (zu § 64, siehe `Bewilligung63`), zuletzt 2007: »Im Exekutionsverfahren beträgt die Frist für den Rekurs gegen einen Aufhebungsbeschluss zweiter Instanz vierzehn Tage, auch wenn das Rekursverfahren zweiseitig ist«

**Modell:** Die EO nennt keine Rekursfrist; `rekursfristTage65` rechnet nach dem Wortlaut wie § 521 Abs 1 ZPO (`ZPO.Rekursverfahren521.rekursfristTage`, über § 78 EO sinngemäß): gegen einen Aufhebungsbeschluss vier Wochen; nach der Rechtsprechung 14 Tage (`rekursfrist65_feiertag`).

### Einstweilige Hemmung nach § 524 Abs 2 ZPO
**Art:** Einschränkung

**Wortlaut:** § 67 Abs 2 EO: „Dem Rekurs kommt eine die Ausführung des angefochtenen Beschlusses hemmende Wirkung nur in den im Gesetz besonders bezeichneten Fällen zu.“ (`NOR40237082`)

**Rechtsprechung:** OGH RS0001854, 1952: »§ 524 Abs 2 ZPO kommt bei Rekursen gegen Exekutionsbewilligungsbeschlüsse nicht zur Anwendung.«

**Modell:** Ob § 524 Abs 2 ZPO über § 78 EO ein ‚im Gesetz besonders bezeichneter Fall‘ ist, sagt der Wortlaut nicht: `hemmung524_67` gibt dort `offen`, wo § 524 Abs 2 ZPO die Hemmung verlangt. Nach der Rechtsprechung ist sie beim Rekurs gegen die Bewilligung `ausgeschlossen` (`hemmung524_67_sichten`).

### Anordnungen, wenn Bewilligungs- und Vollzugsgericht zusammenfallen
**Art:** Analogie

**Wortlaut:** § 67 Abs 4 EO: „Das Vollzugsgericht hat sodann je nach dem Inhalt der ihm zukommenden Mitteilungen alle zur Fortsetzung oder zur Einstellung, Einschränkung oder Aufschiebung des Exekutionsvollzugs erforderlichen Anordnungen zu erlassen.“ (`NOR40237082`)

**Rechtsprechung:** OGH RS0132685 (zu § 70 Abs 2 in der früheren Gliederung, heute § 67 Abs 4), 2019: »Die Regelung des § 70 Abs 2 EO wurde zwar ausdrücklich nur für den Fall getroffen, dass Bewilligungs- und Exekutionsgericht verschieden sind, sie gilt jedoch sinngemäß auch dann, wenn dies Gerichte zusammenfallen.«

**Modell:** `anordnungen67` rechnet Abs 4 nach dem Wortlaut nur, wenn das Vollzugsgericht vom Bewilligungsgericht verschieden ist (Mitteilungen nach Abs 3 ‚durch das ersuchende Gericht‘); nach der Rechtsprechung auch, wenn sie zusammenfallen (`anordnungen67_sichten`). Der Inhalt der früheren Bestimmung ist derselbe.

### Gegenstand der Vollzugsbeschwerde
**Art:** Einschränkung

**Wortlaut:** § 68 Satz 1 EO: „Wer sich durch einen Vorgang des Exekutionsvollzugs, insbesondere durch eine Amtshandlung des Vollstreckungsorgans oder des Verwalters oder durch die Verweigerung einer Exekutionshandlung, für beschwert erachtet, kann vom Exekutionsgericht Abhilfe verlangen.“ (`NOR40233586`)

**Rechtsprechung:** OGH RS0002125, zuletzt 2016: »Auch eine Beschwerde nach § 68 EO kommt nur bei ganz krassen Verfahrensverstößen in Betracht.« OGH RS0113436, 2000: »Gegenstand einer Vollzugsbeschwerde nach § 68 EO kann nur eine fehlerhafte Vollzugshandlung insbesondere die Amtshandlung eines Vollstreckers, jedoch nicht eine anfechtbare richterliche Entscheidung sein.«

**Modell:** `vollzugsbeschwerde68` gibt nach dem Wortlaut für jeden Vorgang des Vollzugs `besteht`, für eine richterliche Entscheidung `offen` (ob sie ein ‚Vorgang des Exekutionsvollzugs‘ ist, sagt der Text nicht). Nach der Rechtsprechung ist die Beschwerde gegen eine Entscheidung `ausgeschlossen` und gegen den Zuschlag bei der Mobiliarversteigerung nur bei einem krassen Verstoß gegeben (`vollzugsbeschwerde68_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur anzuwenden, wenn‘ (§ 65 Abs 3):** ‚nur‘ nennt eine notwendige Bedingung. Dass § 521a ZPO in den Fällen der Z 1 bis 3 anzuwenden ist, folgt erst aus § 78 Abs 1 EO; `zweiseitig65` gibt dort ‚nicht geregelt‘.
* **Vollzug vor der Zustellung (§ 67 Abs 1):** ‚schon vor Ablauf der Rekursfrist‘ umfasst auch die Zeit vor ihrem Beginn; `vollzug67` gibt vor der Zustellung `besteht` (RS0030813). Nach Ablauf der Frist sagt Abs 1 nichts.
* **Rekursfrist und Vollzugsbeschwerde am freien Tag:** Die Rekursfrist ist die des § 521 ZPO; ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag verschiebt § 126 Abs 2 ZPO (`rekursfristEnde65`). Auch die Fristen der §§ 68 und 70, die die EO selbst bestimmt, rücken nach § 126 Abs 2 ZPO über § 78 EO (Verfahrensfristen, Belege in `Fristart78`), gerechnet mit der Einspruchsfrist des § 54c (`Bewilligungsverfahren54b.einspruchsfristEnde54c` in `rechtzeitig68`, `Bewilligungsverfahren54b.rechtzeitig54c` in `widerspruch70`).
* **Widerspruch vor der Zustellung (§ 70 Abs 1 Satz 2):** Ob ein Widerspruch vor der Zustellung des Beschlusses schon rechtzeitig ist, sagt der Text nicht: `offen` (`widerspruch70`), wie beim Einspruch nach § 54c.
* **Gericht, das die Entscheidung getroffen hat (§ 70 Abs 1 Satz 2):** ‚muss … bei dem Gericht erhoben werden‘: Ein bei einem anderen Gericht erhobener Widerspruch ist `ausgeschlossen` (`widerspruch70`).

## Befunde

Das Modul `Rekurs65` bildet §§ 65 bis 70 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Rekurs wie § 514 ZPO (`rekurs65_mit_66`, `rekurs65_beispiele`):** Für alle Sichten, Beschlüsse und Wertungen: Versagt § 66 das abgesonderte Rechtsmittel feststehend, ist der Rekurs `ausgeschlossen`, und die Beschwerde kann mit dem Rechtsmittel gegen die nächste anfechtbare Entscheidung geltend gemacht werden (`ZPO.Rekurs514.beschwerdeMitNaechstemRechtsmittel515`).
* **§ 517 ZPO (`beschraenkung517_65_grenze`):** Ein Beschluss außerhalb der Liste des § 517 ZPO bei einem Streitgegenstand von 2 700 Euro ist nicht anfechtbar, bei der Bewilligung schon (‚gilt nicht‘); bei 2 700,01 Euro gilt die Beschränkung nicht.
* **Weisung und § 25 (`weisung66_wie_25`):** Für alle Sichten: Der Auftrag an das Vollstreckungsorgan ist ohne abgesondertes Rechtsmittel wie die Weisung nach `Vollstreckungsorgan24.rechtsmittelGegenWeisung25`.
* **Sicherheitsleistung (`sicherheit66_grenze`):** 2 700 Euro nicht anfechtbar, 2 700,01 Euro schon; die Grenze war bis 2026 gleich der Grenze des § 517 ZPO (`ZPO.Verfahrensgang.grenzeBagatelle`), ab 2027 nicht mehr.
* **Rekursfrist (`rekursfrist65_feiertag`, `rekursfrist65_verfahrenshilfe`, `rekursfrist65_wie_521`, `rekursfristEnde65_ohne_antrag`):** Zustellung am 24. 11. 2026: Ende nach § 126 ZPO am 9. 12. (der 8. 12. ist Feiertag); am 10. 12. verspätet, mit einem noch unentschiedenen Antrag auf Beigebung eines Rechtsanwalts `offen`. Für alle Kalender, Beschlussarten, Tage und Anträge rechnet der Wortlaut wie `ZPO.Rekursverfahren521.rekursRechtzeitig521` ohne Hemmung; ohne Antrag endet die Frist für alle Sichten an `rekursfristEnde65`.
* **Hemmung (`hemmung67_gegen_524`, `hemmung70_gegen_54c`):** Eine Strafverfügung hemmt der Rekurs nach § 524 Abs 1 ZPO, nach § 67 Abs 2 nicht (RS0002069). Der Widerspruch hemmt die Vollziehung nie; der Einspruch nach § 54c Abs 3 verlangt dagegen das Innehalten vor der Verwertung.
* **Vollzugsbeschwerde (`vollzugsbeschwerde68_statt_61`, `beschwerde68_feiertag`, `fristen68_70_mit_58`):** Eine Partei kann keine Weisung beantragen, aber gegen die Amtshandlung des Vollstreckungsorgans Beschwerde erheben (für alle Sichten). Kenntnis am 24. 11. 2026: rechtzeitig am 8. und 9. 12., verspätet am 10. 12.; vor der Kenntnis unmöglich. Die Fristen der §§ 68 und 70 sind nach § 58 unerstreckbar, Wiedereinsetzung gibt es nicht.
* **Widerspruch (`widerspruch70_feiertag`, `hemmung70_gegen_54c`):** Zustellung am 24. 11. 2026: rechtzeitig am 8. und 9. 12., verspätet am 10. 12., vor der Zustellung `offen`; die Frist rechnet mit `Bewilligungsverfahren54b.rechtzeitig54c`, eine eigene Fristfunktion gibt es nicht.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘, ‚nicht gestattet‘, ‚kein Rekurs zulässig‘, ‚keine Vertretungspflicht‘, ‚gilt nicht‘ und ‚nicht gehemmt‘ = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘.
* Tage als `KalenderTag`; die Fristen beginnen mit der Zustellung oder Kenntnis (der Tag zählt nicht mit). Eine Hemmung nach § 222 ZPO gibt es im Exekutionsverfahren nicht (§ 78 Abs 2 Z 3 EO); ein Antrag auf Beigebung eines Rechtsanwalts (§ 464 Abs 3 ZPO über § 521 Abs 3 ZPO und § 78 EO) ist Eingabe der Rekursfrist (`ZPO.Berufungsbeantwortung468.Antrag464`). Eine Vollzugsbeschwerde vor der Kenntnis ist unmöglich (`none`).
* Beträge in Cent; eine Sicherheitsleistung von null ist unmöglich (`none`).

## Mutationstest

Nachlauf nach dem Review (20. Dezember 2026, `tools/mutiere.py --def rekursRechtzeitig65 --def rechtzeitig68 --def widerspruch70`, `-j 1`): Die Rekursfrist rechnet seitdem mit dem Antrag auf Beigebung eines Rechtsanwalts als Eingabe (über `ZPO.Rekursverfahren521.rechtzeitigNachFrist`), die Fristen der §§ 68 und 70 mit `Bewilligungsverfahren54b.einspruchsfristEnde54c` und `Bewilligungsverfahren54b.rechtzeitig54c`; die eigenen Fristfunktionen und die Sätze, die nur ihre Gleichheit mit § 54c zeigten, sind entfernt. 8 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 5 ungültig (vertauschte Argumente verschiedenen Typs). `rekursRechtzeitig65` hat keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Rekurs65/fix5/`), alle getötet: vertauschte Zustellung und Einbringung, Fristlage mit Hemmung nach § 222 ZPO (getötet von `rekursfristEnde65_ohne_antrag` und `rekursfrist65_verfahrenshilfe`, wegen der Hemmung vom 24. 12. an), Antrag stets ‚keiner‘, Frist ohne Sicht (`ZPO.Rekursverfahren521.rekursfristTage`); dazu in `rechtzeitig68` die Frist ab der Einbringung statt ab der Kenntnis, in `widerspruch70` vertauschte Zustellung und Erhebung sowie `ZPO.Revisionszulaessigkeit502.folgeWenn` statt `ZPO.FristenFestsetzung.befugnis`.

Zweiter Lauf (voll, nach den neuen Gliedern in `rekursfrist65_feiertag`; `tools/mutiere.py` mit `-j 1`): 85 Mutanten, 68 gültig, 62 getötet, 6 überlebt, 17 ungültig. Alle sechs Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚oder‘ in `rekurs65` und `ersuchen69` (kommutativ); vertauschte Beschwer und Rechtsschutzinteresse in `rekursBeide65` (`ZPO.Rekurs514.rekursZulaessig514` verknüpft sie mit dem kommutativen Kleene-‚und‘); vertauschte Sichten in `abgesondertBeide66` (`Zustaendigkeit5b.beide5b` ist symmetrisch); in der damaligen eigenen Rechtzeitigkeit des Widerspruchs die Frist des § 68 statt der des § 70 (beide Fristen waren gleich definiert; die eigenen Fristfunktionen der §§ 68 und 70 sind seit dem Nachlauf entfernt).

Erster Lauf (`-j 1`): 85 Mutanten, 68 gültig, 60 getötet, 8 überlebt, 17 ungültig. Danach getötet mit zwei neuen Gliedern von `rekursfrist65_feiertag` (Fristende des Aufhebungsbeschlusses nach der Rechtsprechung bei Zustellung am 24. und 25. 11.): `rekursfristTage65` mit 13 und mit 15 Tagen.

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (`lesart65`, `zweiseitig65`, `abgesondert66`, `hemmung67`) und für die Sätze ohne brechenden Werkzeug-Mutanten (`zweiseitig65_sichten`, `abgesondert66_sichten`, `weisung66_wie_25`, `hemmung67_gegen_524`, `fristen68_70_mit_58`; Kopien unter `~/scratch/eo/tmp-Rekurs65/`): 9 Mutanten, alle getötet: vertauschte Sicht in `lesart65`; in `zweiseitig65` Bewilligung nach der Rechtsprechung stets `ausgeschlossen` und Kosten `ausgeschlossen`; in `abgesondert66` vorläufige Weisung nach dem Wortlaut `ausgeschlossen`, Wertnachweis und Übergabe an den Grundbuchsführer nach der Rechtsprechung ‚nicht geregelt‘, Auftrag an das Vollstreckungsorgan ‚nicht geregelt‘; `hemmung67` mit verneinter Wertung; `rechtzeitig68` stets `ja`.

## Nicht modelliert

* @nicht-modelliert p69/t1/satz1: Überschrift im Text („Ersuchen an eine Behörde.“) ohne eigene Rechtsfolge.

Nicht abgebildet sind die Rechtsschutzvoraussetzungen außer Beschwer und Rechtsschutzinteresse, der Revisionsrekurs (RS0002321, RS0002309), das Neuerungsverbot (RS0002445), die Exekution aus einstweiligen Verfügungen (RS0002066, RS0002073), die Kostenbestimmung (RS0002058, RS0002137, RS0002139), das Erlöschen des Pfandrechts (RS0002140, RS0132686), die Zuständigkeit des Richters nach dem Rechtspflegergesetz (RGZ0000002) und der Inhalt der nach § 67 Abs 4 ‚erforderlichen‘ Anordnungen (Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65, 66, 67, 68, 69, 70 EO, OGH RS0118686, RS0000671, RS0001854, RS0132685, RS0002125, RS0113436 | `rekurs65_mit_66`, `weisung66_wie_25`, `rekursfrist65_wie_521`, `hemmung67_gegen_524`, `vollzugsbeschwerde68_statt_61`, `rekursfrist65_verfahrenshilfe`

namespace AustrianLawLean.EO.Rekurs65

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.ZPO.Rekursverfahren521 (Beschlussart521)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)

/-! ## Rekurs (§ 65) -/

/-- Die Sicht als Lesart der ZPO-Module (`ZPO.Revisionsverfahren508.Lesart`).
    * Keine Stelle des Gesetzes; Baustein. -/
def lesart65 : Sicht5b → ZPO.Revisionsverfahren508.Lesart
  | .wortlaut => .wortlaut
  | .rechtsprechung => .rechtsprechung

/-- **§ 65 Abs 1 (je Sicht):** Ist der Rekurs gegen den Beschluss zulässig? ‚soweit das gegenwärtige Gesetz dieselben weder für unanfechtbar erklärt, noch ein abgesondertes Rechtsmittel wider sie versagt‘ (Wertungen, Kleene-‚oder‘): gerechnet wie § 514 Abs 1 ZPO (`ZPO.Rekurs514.rekursZulaessig514`). Nach dem **Wortlaut** zählt nur der Ausschluss; nach der **Rechtsprechung** kommen Beschwer und Rechtsschutzinteresse als notwendige Bedingungen hinzu (OGH RS0043815, RS0002495, RS0002396).
    * @key p65/abs1 -/
def rekurs65 (s : Sicht5b) (unanfechtbar abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  ZPO.Rekurs514.rekursZulaessig514 (lesart65 s) (Wertung.oder unanfechtbar abgesondertVersagt) beschwer rechtsschutzinteresse

/-- **§ 65 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p65/abs1 -/
def rekursBeide65 (unanfechtbar abgesondertVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  beide5b (rekurs65 .wortlaut unanfechtbar abgesondertVersagt beschwer rechtsschutzinteresse)
    (rekurs65 .rechtsprechung unanfechtbar abgesondertVersagt beschwer rechtsschutzinteresse)

/-- Worüber der angefochtene Beschluss entscheidet (§ 65 Abs 2). -/
inductive Gegenstand65 where
  /-- Ein Beschluss in der Exekution auf das unbewegliche Vermögen. -/
  | unbeweglich
  /-- Über die Bewilligung der Exekution. -/
  | bewilligung
  /-- Über die Einstellung der Exekution. -/
  | einstellung
  /-- Über die Aufschiebung der Exekution. -/
  | aufschiebung
  /-- Über die Fortsetzung der Exekution. -/
  | fortsetzung
  /-- Über eine Geldstrafe. -/
  | geldstrafe
  /-- Über eine Haft. -/
  | haft
  /-- Ein im § 402 aufgezählter Beschluss. -/
  | beschluss402
  /-- Ein anderer Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 65 Abs 2 (Hilfe):** Ist der Beschluss einer, für den § 517 ZPO nicht gilt? Alle aufgezählten: `true`; ein anderer: `false`.
    * @key p65/abs2 -/
def ausnahme65 : Gegenstand65 → Bool
  | .anderer => false
  | _ => true

/-- **§ 65 Abs 2:** Schließt § 517 ZPO den Rekurs aus? Für die aufgezählten Beschlüsse ‚gilt‘ § 517 ZPO ‚nicht‘: ‚nicht geregelt‘ (der Rekurs richtet sich nach Abs 1). Für einen anderen Beschluss gilt § 517 ZPO über § 78 EO sinngemäß (Folgerung, `ZPO.Rekurs514.rekursNachAbs1Von517`; Streitgegenstand in Cent).
    * @key p65/abs2 -/
def beschraenkung517_65 (g : Gegenstand65) (vermoegensrechtlich : Bool) (streitgegenstand : Nat) (entscheidung : ZPO.Verfahrensgang.Datum)
    (s : ZPO.Revisionszulaessigkeit502.Streitigkeit502) (b : ZPO.Rekurs514.Beschluss517) : Ausgang :=
  if ausnahme65 g then .nichtGeregelt else ZPO.Rekurs514.rekursNachAbs1Von517 vermoegensrechtlich streitgegenstand entscheidung s b

/-- Worüber die Entscheidung ergeht (§ 65 Abs 3). -/
inductive Entscheidung65 where
  /-- Z 1: über die Kosten des Exekutionsverfahrens. -/
  | kosten
  /-- Z 2: über den Antrag auf Einstellung, Einschränkung oder Aufschiebung der Exekution. -/
  | einstellungAntrag
  /-- Z 3: Die Zweiseitigkeit ist sonst in der EO angeordnet. -/
  | angeordnet
  /-- Über die Bewilligung der Exekution (OGH RS0118686). -/
  | bewilligung
  /-- Eine andere Entscheidung. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 65 Abs 3 (je Sicht):** Ist § 521a ZPO (zweiseitiges Rekursverfahren) anzuwenden? ‚nur …, wenn‘ eine der Z 1 bis 3 vorliegt: sonst `ausgeschlossen`; in den Fällen der Z 1 bis 3 folgt aus Abs 3 allein nichts (‚nicht geregelt‘, die Anwendung folgt aus § 78 Abs 1). Nach der **Rechtsprechung** ist das Rekursverfahren über die Bewilligung zweiseitig, wenn die Waffengleichheit es im Einzelfall gebietet (OGH RS0118686, Wertung: `ZPO.FristenFestsetzung.befugnis`).
    * @key p65/abs3/satz1
    * @key p65/abs3/z1
    * @key p65/abs3/z2
    * @key p65/abs3/z3 -/
def zweiseitig65 (s : Sicht5b) (e : Entscheidung65) (waffengleichheitGeboten : Wertung) : Ausgang :=
  match e, s with
  | .kosten, _ => .nichtGeregelt
  | .einstellungAntrag, _ => .nichtGeregelt
  | .angeordnet, _ => .nichtGeregelt
  | .bewilligung, .rechtsprechung => befugnis waffengleichheitGeboten
  | _, _ => .ausgeschlossen

/-- **§ 65 Abs 4 Satz 1:** Ist die Vertretung durch Rechtsanwälte geboten? Für den Kinder- und Jugendhilfeträger, der als Partei oder Parteienvertreter einschreitet (`jugendhilfetraeger`), ‚besteht … keine Vertretungspflicht‘ (`ausgeschlossen`); sonst nach § 52 (`Antraege50.anwaltspflichtBeide52`).
    * @key p65/abs4/satz1 -/
def vertretung65 (jugendhilfetraeger : Bool) (g : Antraege50.Instanz52) (rechtsmittel : Bool) (h : ZPO.Verfahrensgang.Handlung) : Ausgang :=
  if jugendhilfetraeger then .ausgeschlossen else Antraege50.anwaltspflichtBeide52 g rechtsmittel h

/-- **§ 65 Abs 4 Satz 2:** Wird die Partei wie eine anwaltlich vertretene behandelt? Ja, wenn sie anwaltlich vertreten ist oder der Kinder- und Jugendhilfeträger einschreitet (‚gleichzuhalten‘).
    * @key p65/abs4/satz2 -/
def anwaltlich65 (jugendhilfetraeger anwaltlichVertreten : Bool) : Bool :=
  jugendhilfetraeger || anwaltlichVertreten

/-- **§ 65 Abs 1 mit § 521 ZPO (je Sicht):** Die Rekursfrist in Tagen. Die EO nennt keine; nach dem **Wortlaut** gilt § 521 Abs 1 ZPO über § 78 EO sinngemäß (`ZPO.Rekursverfahren521.rekursfristTage`). Nach der **Rechtsprechung** beträgt die Frist gegen einen Aufhebungsbeschluss zweiter Instanz 14 Tage (OGH RS0117667).
    * @key p65/abs1 -/
def rekursfristTage65 (s : Sicht5b) (art : Beschlussart521) : Nat :=
  match s, art with
  | .rechtsprechung, .aufhebungsbeschlussNach519Abs1Z2 => 14
  | _, _ => ZPO.Rekursverfahren521.rekursfristTage art

/-- **§ 65 Abs 1 mit § 521 ZPO (Fristende):** Die Rekursfrist endet `rekursfristTage65` Tage nach der Zustellung (der Tag der Zustellung zählt nicht mit); ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag rückt nach § 126 Abs 2 ZPO auf den nächsten Werktag (`ZPO.Bevollmaechtigte34.tagesfristEnde`). Keine Hemmung nach § 222 ZPO (§ 78 Abs 2 Z 3 EO). Das ist das Ende ohne Antrag auf Beigebung eines Rechtsanwalts; einen solchen Antrag (§ 464 Abs 3 ZPO über § 521 Abs 3 ZPO) rechnet `rekursRechtzeitig65` (Satz `rekursfristEnde65_ohne_antrag`).
    * @key p65/abs1
    * @key 20011087/p1/abs1 -/
def rekursfristEnde65 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (zustellung : KalenderTag) : Tag :=
  letzterTag (fun a => ZPO.Bevollmaechtigte34.tagesfristEnde k a (rekursfristTage65 s art)) zustellung.val.toTag

/-- **§ 65 Abs 1 mit § 521 ZPO:** Ist der am Tag `einbringung` eingebrachte Rekurs rechtzeitig? Gerechnet über `ZPO.Rekursverfahren521.rechtzeitigNachFrist` mit der Frist `rekursfristTage65`, ohne Hemmung nach § 222 ZPO (§ 78 Abs 2 Z 3 EO) und mit dem Antrag auf Beigebung eines Rechtsanwalts `a` (§ 464 Abs 3 ZPO, nach § 521 Abs 3 ZPO sinngemäß): Vom Tag der Zustellung bis zum Fristende `besteht`, danach `ausgeschlossen`; ein rechtzeitiger Antrag verschiebt den Beginn (Beigebung: Zustellung an den Anwalt; Abweisung: Rechtskraft); ist über ihn nicht entschieden, ist ein Rekurs nach dem Fristende `offen`. Vor der Zustellung ‚nicht geregelt‘.
    * @key p65/abs1 -/
def rekursRechtzeitig65 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (zustellung einbringung : KalenderTag)
    (a : Antrag464) : Ausgang :=
  ZPO.Rekursverfahren521.rechtzeitigNachFrist k .rekurs ZPO.Fristberechnung125.Notfristlage.ohneHemmung (rekursfristTage65 s art)
    zustellung.val.toTag einbringung.val.toTag a

/-! ## Rekursbeschränkungen (§ 66) -/

/-- Welcher Beschluss angefochten wird (§ 66 Abs 1). -/
inductive Beschluss66 where
  /-- Z 1: Eine Tagsatzung wird anberaumt oder erstreckt. -/
  | tagsatzung
  /-- Z 2: Eine Einvernehmung der Parteien oder sonst Beteiligten wird angeordnet. -/
  | einvernehmung
  /-- Z 3: Der Auftrag zur Vorlage des Exekutionstitels nach § 54b Abs 2 oder § 54d Abs 1. -/
  | vorlageauftrag
  /-- Z 4: Ein Auftrag an das Vollstreckungsorgan zur Durchführung einzelner Exekutionsakte. -/
  | auftragVollstreckungsorgan
  /-- Eine Weisung, eine Vollzugshandlung vorläufig nicht vorzunehmen (OGH RS0000671, RS0002048). -/
  | weisungVorlaeufig
  /-- Die Weisung der Übergabe an den Grundbuchsführer zum Vollzug (OGH RS0028000). -/
  | uebergabeGrundbuch
  /-- Der Auftrag zu einer Eintragung im Grundbuch (OGH RS0002051, RS0002050). -/
  | grundbuchseintragung
  /-- Der Auftrag an den Verpflichteten, den Wert von Pfandgegenständen nachzuweisen (OGH RS0109013). -/
  | wertnachweis
  /-- Die Verwerfung eines Antrags auf Verlegung einer Tagsatzung (OGH RS0002054). -/
  | verlegungVerworfen
  /-- Ein anderer Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 66 Abs 1 (je Sicht):** Ist gegen den Beschluss ein abgesondertes Rechtsmittel gestattet? Für die Beschlüsse der Z 1 bis 4 ‚nicht gestattet‘ (`ausgeschlossen`). Die vorläufige Weisung: nach dem **Wortlaut** `offen` (ob sie ein ‚Auftrag‘ der Z 4 ist), nach der **Rechtsprechung** `ausgeschlossen` (OGH RS0000671, RS0002048, RS0002060). Wertnachweis und Übergabe an den Grundbuchsführer: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen` (RS0109013, RS0028000). Grundbuchseintragung und verworfene Verlegung: ‚nicht geregelt‘ (RS0002051, RS0002050, RS0002054).
    * @key p66/abs1/satz1
    * @key p66/abs1/z1
    * @key p66/abs1/z2
    * @key p66/abs1/z3
    * @key p66/abs1/z4
    * @key p66/abs1/s1 -/
def abgesondert66 (s : Sicht5b) : Beschluss66 → Ausgang
  | .tagsatzung => .ausgeschlossen
  | .einvernehmung => .ausgeschlossen
  | .vorlageauftrag => .ausgeschlossen
  | .auftragVollstreckungsorgan => .ausgeschlossen
  | .weisungVorlaeufig => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .ausgeschlossen
  | .uebergabeGrundbuch => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | .wertnachweis => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | .grundbuchseintragung => .nichtGeregelt
  | .verlegungVerworfen => .nichtGeregelt
  | .anderer => .nichtGeregelt

/-- **§ 66 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p66/abs1/s1 -/
def abgesondertBeide66 (b : Beschluss66) : Ausgang :=
  beide5b (abgesondert66 .wortlaut b) (abgesondert66 .rechtsprechung b)

/-- **§ 66 Abs 1 als Eingabe des § 65 Abs 1:** Ist das abgesonderte Rechtsmittel versagt? `ausgeschlossen` ergibt `ja`, `offen` ergibt `offen`; erfasst § 66 den Beschluss nicht, versagt er nichts (`nein`; ob ein anderes Gesetz versagt, ist Eingabe von `rekurs65`).
    * @key p66/abs1/s1 -/
def versagt66 (s : Sicht5b) (b : Beschluss66) : Wertung :=
  match abgesondert66 s b with
  | .ausgeschlossen => .ja
  | .offen => .offen
  | _ => .nein

/-- **§ 66 Abs 2:** Kann die Höhe einer aufgetragenen Sicherheitsleistung (in Cent) angefochten werden? ‚nur dann …, wenn sie 2 700 Euro übersteigt‘: bis 270 000 Cent `ausgeschlossen`; darüber ‚nicht geregelt‘ (es gilt § 65). Null: `none`.
    * @key p66/abs2 -/
def sicherheit66 (hoeheCent : Nat) : Option Ausgang :=
  if hoeheCent = 0 then none
  else if hoeheCent ≤ 270000 then some .ausgeschlossen
  else some .nichtGeregelt

/-- **§ 66 Abs 3:** Ist gegen die Überweisung des Exekutionsverfahrens der Rekurs zulässig? Ist sie von Amts wegen angeordnet, ‚kein Rekurs zulässig‘ (`ausgeschlossen`); sonst sagt Abs 3 nichts.
    * @key p66/abs3 -/
def ueberweisung66 (vonAmtsWegen : Bool) : Ausgang :=
  if vonAmtsWegen then .ausgeschlossen else .nichtGeregelt

/-! ## Ausführung von Beschlüssen (§ 67) -/

/-- **§ 67 Abs 1:** Kann der Beschluss am Tag `tag` in Vollzug gesetzt werden? ‚sofern das gegenwärtige Gesetz nichts anderes bestimmt‘ (`andersBestimmt`: dann ‚nicht geregelt‘), ‚schon vor Ablauf der Rekursfrist‘ (`rekursfristEnde65`): bis zum Fristende `besteht`, auch vor der Zustellung (RS0030813); danach sagt Abs 1 nichts.
    * @key p67/abs1 -/
def vollzug67 (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (andersBestimmt : Bool) (zustellung tag : KalenderTag) : Ausgang :=
  if andersBestimmt then .nichtGeregelt
  else if tag.val.toTag ≤ rekursfristEnde65 s k art zustellung then .besteht
  else .nichtGeregelt

/-- **§ 67 Abs 2:** Hemmt der Rekurs die Ausführung des angefochtenen Beschlusses? ‚nur in den im Gesetz besonders bezeichneten Fällen‘ (Wertung): kein solcher Fall `ausgeschlossen`; ist es einer, folgt aus Abs 2 allein nichts (‚nicht geregelt‘); `offen` bleibt offen.
    * @key p67/abs2 -/
def hemmung67 (besondersBezeichnet : Wertung) : Ausgang :=
  notwendigeBedingung besondersBezeichnet

/-- **§ 67 Abs 2 mit § 524 Abs 2 ZPO (je Sicht):** Ist die einstweilige Hemmung zu verfügen? Ohne Antrag oder wenn § 524 Abs 2 ZPO sie nicht verlangt, wie dort (`ZPO.Rekursverfahren521.einstweiligeHemmung524`). Verlangt § 524 Abs 2 ZPO sie, sagt der **Wortlaut** nicht, ob das ein ‚im Gesetz besonders bezeichneter Fall‘ ist (`offen`). Nach der **Rechtsprechung** ist sie beim Rekurs gegen die Bewilligung (`bewilligung`) `ausgeschlossen` (OGH RS0001854).
    * @key p67/abs2 -/
def hemmung524_67 (s : Sicht5b) (bewilligung antrag : Bool) (nachteil zweckVereitelt : Wertung) : Ausgang :=
  let zpo := ZPO.Rekursverfahren521.einstweiligeHemmung524 antrag nachteil zweckVereitelt
  let wortlaut := if zpo = .besteht then .offen else zpo
  match s with
  | .wortlaut => wortlaut
  | .rechtsprechung => if bewilligung && antrag then .ausgeschlossen else wortlaut

/-- **§ 67 Abs 3 Satz 1:** Hat das ersuchende Gericht (Bewilligungsgericht) das Vollzugsgericht von der Erhebung des Rekurses gegen die Bewilligung zu benachrichtigen? Nur bei verschiedenen Gerichten (`Zustaendigkeit5b.ersuchen6a`); ‚nur dann …, wenn‘ es die Vollziehung infolge des Rekurses aufgeschoben hat: dann `besteht`, sonst `ausgeschlossen`. Fallen die Gerichte zusammen, ‚nicht geregelt‘.
    * @key p67/abs3/satz1 -/
def benachrichtigung67 (bewilligungsgericht vollzugsgericht : Nat) (aufgeschoben : Bool) : Ausgang :=
  if bewilligungsgericht = vollzugsgericht then .nichtGeregelt
  else if aufgeschoben then .besteht else .ausgeschlossen

/-- **§ 67 Abs 3 Satz 2:** Ist dem Vollzugsgericht die rechtskräftige Erledigung des Rekurses zur Kenntnis zu bringen? Bei verschiedenen Gerichten und rechtskräftiger Erledigung, wenn die Vollziehung aufgeschoben war oder die Bewilligung infolge des Rekurses aufgehoben oder abgeändert wurde: `besteht`; sonst sagt Satz 2 nichts.
    * @key p67/abs3/satz2 -/
def kenntnis67 (bewilligungsgericht vollzugsgericht : Nat) (aufgeschoben rechtskraeftigErledigt aufgehobenOderAbgeaendert : Bool) : Ausgang :=
  if bewilligungsgericht = vollzugsgericht || !rechtskraeftigErledigt then .nichtGeregelt
  else if aufgeschoben || aufgehobenOderAbgeaendert then .besteht
  else .nichtGeregelt

/-- **§ 67 Abs 4 (je Sicht):** Hat das Vollzugsgericht die zur Fortsetzung oder zur Einstellung, Einschränkung oder Aufschiebung des Vollzugs erforderlichen Anordnungen zu erlassen? Nach einer Mitteilung (`mitteilung`) die erforderlichen (`erforderlich`, Wertung): `besteht`. Nach dem **Wortlaut** nur bei verschiedenen Gerichten (die Mitteilungen kommen ‚durch das ersuchende Gericht‘); nach der **Rechtsprechung** auch, wenn sie zusammenfallen (OGH RS0132685, RS0002145, zu § 70 Abs 2 in der früheren Gliederung).
    * @key p67/abs4 -/
def anordnungen67 (s : Sicht5b) (bewilligungsgericht vollzugsgericht : Nat) (mitteilung : Bool) (erforderlich : Wertung) : Ausgang :=
  if !mitteilung then .nichtGeregelt
  else if bewilligungsgericht ≠ vollzugsgericht then folgeWenn erforderlich
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => folgeWenn erforderlich

/-! ## Vollzugsbeschwerde (§ 68) -/

/-- Wogegen sich die Beschwerde richtet (§ 68). -/
inductive Vorgang68 where
  /-- Eine Amtshandlung des Vollstreckungsorgans. -/
  | amtshandlungOrgan
  /-- Eine Amtshandlung des Verwalters. -/
  | amtshandlungVerwalter
  /-- Die Verweigerung einer Exekutionshandlung. -/
  | verweigerung
  /-- Ein sonstiger Vorgang des Exekutionsvollzugs. -/
  | sonstiger
  /-- Die Erteilung des Zuschlags bei einer Mobiliarversteigerung (OGH RS0002125). -/
  | zuschlagMobiliar
  /-- Eine anfechtbare richterliche Entscheidung (OGH RS0113436). -/
  | entscheidung
  deriving DecidableEq, Repr

/-- **§ 68 Satz 1 (je Sicht):** Kann der Beschwerdeführer vom Exekutionsgericht Abhilfe verlangen? ‚Wer sich … für beschwert erachtet‘ (`beschwertErachtet`, Tatsache; auch Dritte, OGH RS0002097): gegen jeden Vorgang des Vollzugs `besteht`. Gegen eine richterliche Entscheidung nach dem **Wortlaut** `offen`, nach der **Rechtsprechung** `ausgeschlossen` (RS0113436). Gegen den Zuschlag bei der Mobiliarversteigerung nach der Rechtsprechung nur bei einem ganz krassen Verfahrensverstoß (`krass`, Wertung, RS0002125). Ohne Beschwer ‚nicht geregelt‘.
    * @key p68/t1/satz1 -/
def vollzugsbeschwerde68 (s : Sicht5b) (v : Vorgang68) (beschwertErachtet : Bool) (krass : Wertung) : Ausgang :=
  if !beschwertErachtet then .nichtGeregelt
  else match v, s with
    | .zuschlagMobiliar, .rechtsprechung => befugnis krass
    | .entscheidung, .wortlaut => .offen
    | .entscheidung, .rechtsprechung => .ausgeschlossen
    | _, _ => .besteht

/-- **§ 68 Satz 2:** Ist die am Tag `einbringung` eingebrachte Vollzugsbeschwerde rechtzeitig? Die Frist von 14 Tagen nach Kenntnis vom Vollzug oder von der Verweigerung (der Tag der Kenntnis zählt nicht mit) rechnet wie die Einspruchsfrist nach § 54c Abs 2 (`Bewilligungsverfahren54b.einspruchsfristEnde54c`, ab der Kenntnis): Ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist); keine Hemmung nach § 222 ZPO. Bis zum Ende `ja`, danach `nein`. Vor der Kenntnis unmöglich (`none`).
    * @key p68/t1/satz2 -/
def rechtzeitig68 (k : Fristkalender) (kenntnis einbringung : KalenderTag) : Option Wertung :=
  if einbringung.val.toTag < kenntnis.val.toTag then none
  else some ((Bewilligungsverfahren54b.einspruchsfristEnde54c k kenntnis).rechtzeitig einbringung.val.toTag)

/-- **§ 68 (je Sicht):** Satz 1 und Satz 2 zusammen: Steht die Beschwerde nach Satz 1 zu, entscheidet die Frist (rechtzeitig `besteht`, verspätet `ausgeschlossen`, `offen`); ist sie offen, ergibt eine verspätete Beschwerde `ausgeschlossen`, sonst `offen`; sonst gilt Satz 1. Vor der Kenntnis `none`.
    * @key p68/t1/satz1
    * @key p68/t1/satz2 -/
def beschwerde68 (s : Sicht5b) (v : Vorgang68) (beschwertErachtet : Bool) (krass : Wertung) (k : Fristkalender)
    (kenntnis einbringung : KalenderTag) : Option Ausgang :=
  (rechtzeitig68 k kenntnis einbringung).map fun r =>
    match vollzugsbeschwerde68 s v beschwertErachtet krass with
    | .besteht => befugnis r
    | .offen => if r = .nein then .ausgeschlossen else .offen
    | a => a

/-! ## Ersuchen (§ 69) -/

/-- **§ 69 Satz 2:** Hat das Exekutionsgericht von Amts wegen Ersuchschreiben zu erlassen? Wenn die Mitwirkung eines anderen Gerichts (für Maßregeln außerhalb des Sprengels oder zur Erledigung des Verfahrens) oder einer anderen Behörde notwendig wird (Wertungen, Kleene-‚oder‘): `besteht`; sonst sagt Satz 2 nichts.
    * @key p69/t1/satz2 -/
def ersuchen69 (gerichtNotwendig behoerdeNotwendig : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder gerichtNotwendig behoerdeNotwendig)

/-! ## Widerspruch (§ 70) -/

/-- **§ 70 Abs 1:** Kann der Widerspruch erhoben werden? ‚wenn dies in diesem Gesetz vorgesehen ist‘ (`vorgesehen`; sonst ‚nicht geregelt‘); er ‚muss‘ bei dem Gericht erhoben werden, das entschieden hat (sonst `ausgeschlossen`), und ‚innerhalb von vierzehn Tagen nach Zustellung des Beschlusses‘: Diese Frist und ihre Rechtzeitigkeit rechnen wie der Einspruch nach § 54c Abs 2 (`Bewilligungsverfahren54b.rechtzeitig54c`: ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO, keine Hemmung nach § 222 ZPO; vor der Zustellung `offen`, Wortlautfrage); rechtzeitig `besteht`, verspätet `ausgeschlossen`, sonst `offen`.
    * @key p70/abs1/satz1
    * @key p70/abs1/satz2 -/
def widerspruch70 (vorgesehen beimEntscheidendenGericht : Bool) (k : Fristkalender) (zustellung erhebung : KalenderTag) : Ausgang :=
  if !vorgesehen then .nichtGeregelt
  else if !beimEntscheidendenGericht then .ausgeschlossen
  else befugnis (Bewilligungsverfahren54b.rechtzeitig54c k zustellung erhebung)

/-- **§ 70 Abs 2:** Hemmt die Erhebung des Widerspruchs die Vollziehung? ‚nicht gehemmt‘: `ausgeschlossen`; ohne Widerspruch sagt Abs 2 nichts.
    * @key p70/abs2 -/
def hemmung70 (erhoben : Bool) : Ausgang :=
  if erhoben then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 65 Abs 1:** Nicht ausgeschlossen, mit Beschwer und Rechtsschutzinteresse: beide `besteht`. Abgesondertes Rechtsmittel versagt oder unanfechtbar: `ausgeschlossen`; offen: `offen`. Ohne Rechtsschutzinteresse: Wortlaut `besteht`, Rechtsprechung `ausgeschlossen`, beide `offen`; ohne Beschwer ebenso. -/
theorem rekurs65_beispiele :
    rekursBeide65 .nein .nein .ja .ja = .besteht ∧
    rekursBeide65 .ja .nein .ja .ja = .ausgeschlossen ∧
    rekursBeide65 .nein .ja .ja .ja = .ausgeschlossen ∧
    rekursBeide65 .nein .offen .ja .ja = .offen ∧
    rekurs65 .wortlaut .nein .nein .ja .nein = .besteht ∧
    rekurs65 .rechtsprechung .nein .nein .ja .nein = .ausgeschlossen ∧
    rekursBeide65 .nein .nein .ja .nein = .offen ∧
    rekurs65 .rechtsprechung .nein .nein .nein .ja = .ausgeschlossen := by decide

/-- **§ 66 Abs 1 mit § 65 Abs 1 und § 515 ZPO (für alle Sichten, Beschlüsse und Wertungen):** Versagt § 66 das abgesonderte Rechtsmittel feststehend, ist der Rekurs `ausgeschlossen`, und die Beschwerde kann mit dem Rechtsmittel gegen die nächste anfechtbare Entscheidung geltend gemacht werden. -/
theorem rekurs65_mit_66 (s : Sicht5b) (b : Beschluss66) (u be r : Wertung) (h : versagt66 s b = .ja) :
    rekurs65 s u (versagt66 s b) be r = .ausgeschlossen ∧
    ZPO.Rekurs514.beschwerdeMitNaechstemRechtsmittel515 true .nein = .besteht := by
  rw [h]
  refine ⟨?_, by decide⟩
  cases s <;> cases u <;> cases be <;> cases r <;> decide

/-- **§ 65 Abs 2:** Streitgegenstand 2 700 Euro, Beschluss außerhalb der Liste des § 517 ZPO, Entscheidung 2026: für einen anderen Beschluss `ausgeschlossen`, für die Bewilligung, die Haft oder einen Beschluss nach § 402 ‚nicht geregelt‘; 2 700,01 Euro: ‚nicht geregelt‘; Listenfall (Prozesskosten): ‚nicht geregelt‘. -/
theorem beschraenkung517_65_grenze :
    beschraenkung517_65 .anderer true 270000 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .anderer = .ausgeschlossen ∧
    beschraenkung517_65 .bewilligung true 270000 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .anderer = .nichtGeregelt ∧
    beschraenkung517_65 .haft true 270000 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .anderer = .nichtGeregelt ∧
    beschraenkung517_65 .beschluss402 true 270000 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .anderer = .nichtGeregelt ∧
    beschraenkung517_65 .anderer true 270001 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .anderer = .nichtGeregelt ∧
    beschraenkung517_65 .anderer true 270000 ⟨2026, 12, 1⟩ ZPO.Revisionszulaessigkeit502.keineAusnahme .prozesskosten = .nichtGeregelt ∧
    (∀ g : Gegenstand65, g ≠ .anderer → ausnahme65 g = true) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro g h; cases g <;> simp_all [ausnahme65]

/-- **§ 65 Abs 3:** Kosten, Einstellungsantrag, angeordnet: ‚nicht geregelt‘ (beide Sichten). Andere Entscheidung: `ausgeschlossen`. Bewilligung: Wortlaut `ausgeschlossen`; Rechtsprechung mit gebotener Waffengleichheit `besteht`, ohne `ausgeschlossen`, offen `offen`; die Frist der Rekursbeantwortung wäre 14 Tage (`ZPO.Rekursverfahren521.beantwortungsfristTage521a`). -/
theorem zweiseitig65_sichten :
    zweiseitig65 .wortlaut .kosten .nein = .nichtGeregelt ∧ zweiseitig65 .rechtsprechung .kosten .nein = .nichtGeregelt ∧
    zweiseitig65 .wortlaut .einstellungAntrag .nein = .nichtGeregelt ∧ zweiseitig65 .wortlaut .angeordnet .nein = .nichtGeregelt ∧
    zweiseitig65 .wortlaut .anderer .ja = .ausgeschlossen ∧ zweiseitig65 .rechtsprechung .anderer .ja = .ausgeschlossen ∧
    zweiseitig65 .wortlaut .bewilligung .ja = .ausgeschlossen ∧ zweiseitig65 .rechtsprechung .bewilligung .ja = .besteht ∧
    beide5b (zweiseitig65 .wortlaut .bewilligung .ja) (zweiseitig65 .rechtsprechung .bewilligung .ja) = .offen ∧
    zweiseitig65 .rechtsprechung .bewilligung .nein = .ausgeschlossen ∧ zweiseitig65 .rechtsprechung .bewilligung .offen = .offen ∧
    ZPO.Rekursverfahren521.beantwortungsfristTage521a .anderer = 14 := by decide

/-- **§ 65 Abs 4 mit § 52 und § 520 ZPO:** Der Kinder- und Jugendhilfeträger braucht vor dem Rechtsmittelgericht keinen Anwalt (`ausgeschlossen`), eine andere Partei schon (`besteht`); vor dem Bezirksgericht ist es für beide nicht geboten. Sein Rekurs ohne Anwaltsunterschrift erfüllt § 520 Abs 1 ZPO (`besteht`), der einer anderen unvertretenen Partei nicht (`ausgeschlossen`). -/
theorem vertretung65_beispiele :
    vertretung65 true .rechtsmittelgericht true Antraege50.musterHandlung52 = .ausgeschlossen ∧
    vertretung65 false .rechtsmittelgericht true Antraege50.musterHandlung52 = .besteht ∧
    vertretung65 false .bezirksgericht false Antraege50.musterHandlung52 = .ausgeschlossen ∧
    ZPO.Rekurs514.rekursschriftErfuellt520 (anwaltlich65 true false) false .ja .ja = .besteht ∧
    ZPO.Rekurs514.rekursschriftErfuellt520 (anwaltlich65 false false) false .ja .ja = .ausgeschlossen ∧
    anwaltlich65 false true = true := by decide

/-- **§ 66 Abs 1, Sichten:** Z 1 bis 4: beide `ausgeschlossen`. Vorläufige Weisung: Wortlaut `offen`, Rechtsprechung `ausgeschlossen`. Wertnachweis und Übergabe an den Grundbuchsführer: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`, beide `offen`. Grundbuchseintragung, verworfene Verlegung, anderer: ‚nicht geregelt‘. -/
theorem abgesondert66_sichten :
    abgesondertBeide66 .tagsatzung = .ausgeschlossen ∧ abgesondertBeide66 .einvernehmung = .ausgeschlossen ∧
    abgesondertBeide66 .vorlageauftrag = .ausgeschlossen ∧ abgesondertBeide66 .auftragVollstreckungsorgan = .ausgeschlossen ∧
    abgesondert66 .wortlaut .weisungVorlaeufig = .offen ∧ abgesondert66 .rechtsprechung .weisungVorlaeufig = .ausgeschlossen ∧
    abgesondert66 .wortlaut .wertnachweis = .nichtGeregelt ∧ abgesondert66 .rechtsprechung .wertnachweis = .ausgeschlossen ∧
    abgesondertBeide66 .wertnachweis = .offen ∧
    abgesondert66 .wortlaut .uebergabeGrundbuch = .nichtGeregelt ∧ abgesondert66 .rechtsprechung .uebergabeGrundbuch = .ausgeschlossen ∧
    abgesondertBeide66 .grundbuchseintragung = .nichtGeregelt ∧ abgesondertBeide66 .verlegungVerworfen = .nichtGeregelt ∧
    abgesondertBeide66 .anderer = .nichtGeregelt := by decide

/-- **§ 66 Abs 1 als Eingabe des § 65 Abs 1:** Z 1 versagt (`ja`), die vorläufige Weisung nach dem Wortlaut `offen`, nach der Rechtsprechung `ja`; einen anderen Beschluss erfasst § 66 nicht (`nein`). -/
theorem versagt66_beispiele :
    versagt66 .wortlaut .tagsatzung = .ja ∧ versagt66 .wortlaut .weisungVorlaeufig = .offen ∧
    versagt66 .rechtsprechung .weisungVorlaeufig = .ja ∧ versagt66 .wortlaut .anderer = .nein := by decide

/-- **§ 66 Abs 1 Z 4 und § 25 (für alle Sichten):** Der Auftrag an das Vollstreckungsorgan hat kein abgesondertes Rechtsmittel wie die Weisung nach `Vollstreckungsorgan24.rechtsmittelGegenWeisung25`; nach der Rechtsprechung ebenso die vorläufige Weisung (RS0000671). -/
theorem weisung66_wie_25 (s : Sicht5b) :
    abgesondert66 s .auftragVollstreckungsorgan = Vollstreckungsorgan24.rechtsmittelGegenWeisung25 .weisung ∧
    abgesondert66 .rechtsprechung .weisungVorlaeufig = Vollstreckungsorgan24.rechtsmittelGegenWeisung25 .weisung := by
  cases s <;> decide

/-- **§ 66 Abs 2, Grenze:** 2 700 Euro `ausgeschlossen`, 2 700,01 Euro ‚nicht geregelt‘, null `none`. Die Grenze des § 517 ZPO war bis 31. 12. 2026 dieselbe, ab 2027 ist sie höher (3 500 Euro); eine Sicherheitsleistung von 3 000 Euro ist anfechtbar. -/
theorem sicherheit66_grenze :
    sicherheit66 270000 = some .ausgeschlossen ∧ sicherheit66 270001 = some .nichtGeregelt ∧ sicherheit66 1 = some .ausgeschlossen ∧
    sicherheit66 0 = none ∧
    ZPO.Verfahrensgang.grenzeBagatelle ⟨2026, 12, 31⟩ = 270000 ∧ ZPO.Verfahrensgang.grenzeBagatelle ⟨2027, 1, 1⟩ = 350000 ∧
    sicherheit66 300000 = some .nichtGeregelt := by decide

/-- **§ 66 Abs 3 mit § 6a (für alle Gerichte):** Sind Bewilligungs- und Vollzugsgericht verschieden, ist das Verfahren von Amts wegen zu überweisen (`Zustaendigkeit5b.ersuchen6a`), und gegen diese Überweisung ist kein Rekurs zulässig. -/
theorem ueberweisung66_und_6a (b v : Nat) (h : b ≠ v) :
    Zustaendigkeit5b.ersuchen6a b v = .besteht ∧ ueberweisung66 true = .ausgeschlossen ∧ ueberweisung66 false = .nichtGeregelt := by
  refine ⟨?_, rfl, rfl⟩
  unfold Zustaendigkeit5b.ersuchen6a
  have : v ≠ b := fun e => h e.symm
  simp [this]

/-- **Rekursfrist, Feiertag:** Zustellung am 24. 11. 2026, kein Antrag auf Beigebung eines Rechtsanwalts: Fristende am 9. 12. (der 8. 12. ist Feiertag, § 126 ZPO); Rekurs am 9. 12. `besteht`, am 10. 12. `ausgeschlossen`, am 23. 11. ‚nicht geregelt‘. Aufhebungsbeschluss: nach dem Wortlaut (§ 521 ZPO) 28 Tage, Rekurs am 10. 12. `besteht`; nach der Rechtsprechung 14 Tage, `ausgeschlossen` (RS0117667), Ende am 9. 12. bei Zustellung am 24. 11. (verschoben) wie am 25. 11. (rechnerisch). -/
theorem rekursfrist65_feiertag :
    rekursfristEnde65 .wortlaut kalender2026 .anderer (kt 2026 11 24) = (kt 2026 12 9).val.toTag ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 9) .keiner = .besteht ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 10) .keiner = .ausgeschlossen ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 11 24) .keiner = .besteht ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 11 23) .keiner = .nichtGeregelt ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .aufhebungsbeschlussNach519Abs1Z2 (kt 2026 11 24) (kt 2026 12 10) .keiner = .besteht ∧
    rekursRechtzeitig65 .rechtsprechung kalender2026 .aufhebungsbeschlussNach519Abs1Z2 (kt 2026 11 24) (kt 2026 12 10) .keiner = .ausgeschlossen ∧
    rekursRechtzeitig65 .rechtsprechung kalender2026 .endbeschluss (kt 2026 11 24) (kt 2026 12 10) .keiner = .besteht ∧
    rekursfristEnde65 .rechtsprechung kalender2026 .aufhebungsbeschlussNach519Abs1Z2 (kt 2026 11 24) = (kt 2026 12 9).val.toTag ∧
    rekursfristEnde65 .rechtsprechung kalender2026 .aufhebungsbeschlussNach519Abs1Z2 (kt 2026 11 25) = (kt 2026 12 9).val.toTag := by decide

/-- **Rekursfrist mit Antrag auf Beigebung eines Rechtsanwalts (§ 464 Abs 3 ZPO über § 521 Abs 3 ZPO):** Zustellung am 24. 11. 2026, Antrag am 1. 12. (innerhalb der Frist). Unentschieden: Rekurs am 10. 12. `offen` (ohne Antrag `ausgeschlossen`), am 9. 12. `besteht`. Beigegeben, Bescheid am 15. 12., Ausfertigung an den Anwalt am 16. 12.: Rekurs am 30. 12. `besteht`, am 31. 12. `ausgeschlossen`. Abgewiesen, rechtskräftig am 14. 12.: am 28. 12. `besteht`, am 29. 12. `ausgeschlossen`. Ein Antrag erst am 10. 12. (nach dem Fristende) ändert nichts: `ausgeschlossen`. -/
theorem rekursfrist65_verfahrenshilfe :
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 10)
      (.gestelltUnentschieden (kt 2026 12 1).val.toTag) = .offen ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 9)
      (.gestelltUnentschieden (kt 2026 12 1).val.toTag) = .besteht ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 30)
      (.gestelltBeigegeben (kt 2026 12 1).val.toTag (kt 2026 12 15).val.toTag (kt 2026 12 16).val.toTag) = .besteht ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 31)
      (.gestelltBeigegeben (kt 2026 12 1).val.toTag (kt 2026 12 15).val.toTag (kt 2026 12 16).val.toTag) = .ausgeschlossen ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 28)
      (.gestelltAbgewiesen (kt 2026 12 1).val.toTag (kt 2026 12 14).val.toTag) = .besteht ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 29)
      (.gestelltAbgewiesen (kt 2026 12 1).val.toTag (kt 2026 12 14).val.toTag) = .ausgeschlossen ∧
    rekursRechtzeitig65 .wortlaut kalender2026 .anderer (kt 2026 11 24) (kt 2026 12 10)
      (.gestelltUnentschieden (kt 2026 12 10).val.toTag) = .ausgeschlossen := by decide

/-- **§ 65 Abs 1 mit § 521 ZPO (Umfangssatz des Verweises, für alle Kalender, Beschlussarten, Tage und Anträge):** Nach dem Wortlaut ist der Rekurs genau dann rechtzeitig, wenn er es nach `ZPO.Rekursverfahren521.rekursRechtzeitig521` ohne Hemmung (`ZPO.Fristberechnung125.Notfristlage.ohneHemmung`, § 78 Abs 2 Z 3 EO) mit demselben Antrag auf Beigebung eines Rechtsanwalts ist. -/
theorem rekursfrist65_wie_521 (k : Fristkalender) (art : Beschlussart521) (z e : KalenderTag) (a : Antrag464) (v : Bool) :
    rekursRechtzeitig65 .wortlaut k art z e a =
      ZPO.Rekursverfahren521.rekursRechtzeitig521 k .ohneHemmung art z.val.toTag e.val.toTag a v := by
  cases art <;> rfl

/-- **§ 65 Abs 1 mit § 126 ZPO (für alle Sichten, Kalender, Beschlussarten und Tage):** Ohne Antrag auf Beigebung eines Rechtsanwalts ist der Rekurs vom Tag der Zustellung bis einschließlich `rekursfristEnde65` rechtzeitig (§ 126 Abs 2 ZPO, `ZPO.Bevollmaechtigte34.tagesfristEnde`), danach verspätet: Das Ende nach § 521 ZPO ohne Hemmung (`ZPO.Fristberechnung125.notfristEndeTag`) ist dasselbe. -/
theorem rekursfristEnde65_ohne_antrag (s : Sicht5b) (k : Fristkalender) (art : Beschlussart521) (z e : KalenderTag) :
    rekursRechtzeitig65 s k art z e .keiner =
      if e.val.toTag < z.val.toTag then .nichtGeregelt
      else if e.val.toTag ≤ rekursfristEnde65 s k art z then .besteht else .ausgeschlossen := by
  simp only [rekursRechtzeitig65, rekursfristEnde65, ZPO.Rekursverfahren521.rechtzeitigNachFrist,
    ZPO.Rekursverfahren521.fristBeginnNachAntrag]
  rw [ZPO.Fristberechnung125.notfristEndeTag_ohne_hemmung k .rekurs .ohneHemmung _ _ (by decide)]
  rfl

/-- **§ 67 Abs 1:** Zustellung am 24. 11. 2026: Vollzug vor der Zustellung (20. 11.) und bis zum Fristende (9. 12.) `besteht`, am 10. 12. ‚nicht geregelt‘; bestimmt das Gesetz anderes (etwa § 63a Abs 2 Satz 3 in der Lesart ‚erst nach Rechtskraft‘: `Bewilligung63.exekution63a`), ‚nicht geregelt‘. -/
theorem vollzug67_beispiele :
    vollzug67 .wortlaut kalender2026 .anderer false (kt 2026 11 24) (kt 2026 11 20) = .besteht ∧
    vollzug67 .wortlaut kalender2026 .anderer false (kt 2026 11 24) (kt 2026 12 9) = .besteht ∧
    vollzug67 .wortlaut kalender2026 .anderer false (kt 2026 11 24) (kt 2026 12 10) = .nichtGeregelt ∧
    Bewilligung63.exekution63a .erstNachRechtskraft false = .ausgeschlossen ∧
    vollzug67 .wortlaut kalender2026 .anderer true (kt 2026 11 24) (kt 2026 11 25) = .nichtGeregelt ∧
    vollzug67 .rechtsprechung kalender2026 .aufhebungsbeschlussNach519Abs1Z2 false (kt 2026 11 24) (kt 2026 12 10) = .nichtGeregelt ∧
    vollzug67 .wortlaut kalender2026 .aufhebungsbeschlussNach519Abs1Z2 false (kt 2026 11 24) (kt 2026 12 10) = .besteht := by decide

/-- **§ 67 Abs 2 gegen § 524 Abs 1 ZPO:** Gegen eine im Instanzenzug anfechtbare Strafverfügung hat der Rekurs nach § 524 Abs 1 Satz 2 ZPO aufschiebende Wirkung (`besteht`); nach § 67 Abs 2 nicht, wenn kein besonders bezeichneter Fall vorliegt (`ausgeschlossen`, RS0002069). Sonst gleich (`ausgeschlossen`). Besonders bezeichnet: ‚nicht geregelt‘; offen: `offen`. -/
theorem hemmung67_gegen_524 :
    ZPO.Rekursverfahren521.aufschiebendeWirkung524 true false = .besteht ∧ hemmung67 .nein = .ausgeschlossen ∧
    ZPO.Rekursverfahren521.aufschiebendeWirkung524 false false = hemmung67 .nein ∧
    hemmung67 .ja = .nichtGeregelt ∧ hemmung67 .offen = .offen := by decide

/-- **§ 67 Abs 2 mit § 524 Abs 2 ZPO, Sichten:** Antrag, kein unverhältnismäßiger Nachteil, Zweck vereitelt: Wortlaut `offen`; Rechtsprechung beim Rekurs gegen die Bewilligung `ausgeschlossen`, sonst `offen`. Ohne Antrag ‚nicht geregelt‘; Voraussetzung fehlt: ‚nicht geregelt‘. -/
theorem hemmung524_67_sichten :
    hemmung524_67 .wortlaut true true .nein .ja = .offen ∧
    hemmung524_67 .rechtsprechung true true .nein .ja = .ausgeschlossen ∧
    hemmung524_67 .rechtsprechung false true .nein .ja = .offen ∧
    hemmung524_67 .rechtsprechung true false .nein .ja = .nichtGeregelt ∧
    hemmung524_67 .wortlaut true true .ja .ja = .nichtGeregelt ∧
    hemmung524_67 .wortlaut true true .nein .offen = .offen := by decide

/-- **§ 67 Abs 3:** Verschiedene Gerichte: Benachrichtigung bei Aufschiebung `besteht`, sonst `ausgeschlossen`; gleiche Gerichte ‚nicht geregelt‘. Rechtskräftige Erledigung: bei Aufhebung oder Aufschiebung `besteht`, sonst ‚nicht geregelt‘; nicht rechtskräftig ‚nicht geregelt‘. -/
theorem benachrichtigung67_beispiele :
    benachrichtigung67 1 2 true = .besteht ∧ benachrichtigung67 1 2 false = .ausgeschlossen ∧ benachrichtigung67 1 1 true = .nichtGeregelt ∧
    kenntnis67 1 2 false true true = .besteht ∧ kenntnis67 1 2 true true false = .besteht ∧
    kenntnis67 1 2 false true false = .nichtGeregelt ∧ kenntnis67 1 2 true false true = .nichtGeregelt ∧
    kenntnis67 1 1 true true true = .nichtGeregelt := by decide

/-- **§ 67 Abs 4, Sichten:** Verschiedene Gerichte: erforderliche Anordnung `besteht` (beide Sichten), offen `offen`, nicht erforderlich ‚nicht geregelt‘. Gleiche Gerichte: Wortlaut ‚nicht geregelt‘, Rechtsprechung `besteht` (RS0132685). Ohne Mitteilung ‚nicht geregelt‘. -/
theorem anordnungen67_sichten :
    anordnungen67 .wortlaut 1 2 true .ja = .besteht ∧ anordnungen67 .rechtsprechung 1 2 true .ja = .besteht ∧
    anordnungen67 .wortlaut 1 2 true .offen = .offen ∧ anordnungen67 .wortlaut 1 2 true .nein = .nichtGeregelt ∧
    anordnungen67 .wortlaut 1 1 true .ja = .nichtGeregelt ∧ anordnungen67 .rechtsprechung 1 1 true .ja = .besteht ∧
    anordnungen67 .rechtsprechung 1 2 false .ja = .nichtGeregelt := by decide

/-- **§ 67 Abs 4 mit § 6a (für alle Gerichte und Sichten):** Ist das Verfahren nach § 6a an ein anderes Vollzugsgericht überwiesen (`Zustaendigkeit5b.ersuchen6a` `besteht`), hat dieses nach einer Mitteilung die erforderlichen Anordnungen zu erlassen. -/
theorem anordnungen67_und_6a (s : Sicht5b) (b v : Nat) (h : Zustaendigkeit5b.ersuchen6a b v = .besteht) :
    anordnungen67 s b v true .ja = .besteht := by
  unfold Zustaendigkeit5b.ersuchen6a at h
  have hv : b ≠ v := by
    intro e; subst e; simp at h
  simp [anordnungen67, hv, folgeWenn]

/-- **§ 68 Satz 1, Sichten:** Amtshandlung des Organs oder Verwalters, Verweigerung, sonstiger Vorgang: beide `besteht`. Entscheidung: Wortlaut `offen`, Rechtsprechung `ausgeschlossen`. Zuschlag: Wortlaut `besteht`; Rechtsprechung bei krassem Verstoß `besteht`, sonst `ausgeschlossen`, offen `offen`. Ohne Beschwer ‚nicht geregelt‘. -/
theorem vollzugsbeschwerde68_sichten :
    vollzugsbeschwerde68 .wortlaut .amtshandlungOrgan true .nein = .besteht ∧
    vollzugsbeschwerde68 .rechtsprechung .amtshandlungVerwalter true .nein = .besteht ∧
    vollzugsbeschwerde68 .rechtsprechung .verweigerung true .nein = .besteht ∧
    vollzugsbeschwerde68 .rechtsprechung .sonstiger true .nein = .besteht ∧
    vollzugsbeschwerde68 .wortlaut .entscheidung true .ja = .offen ∧
    vollzugsbeschwerde68 .rechtsprechung .entscheidung true .ja = .ausgeschlossen ∧
    vollzugsbeschwerde68 .wortlaut .zuschlagMobiliar true .nein = .besteht ∧
    vollzugsbeschwerde68 .rechtsprechung .zuschlagMobiliar true .ja = .besteht ∧
    vollzugsbeschwerde68 .rechtsprechung .zuschlagMobiliar true .nein = .ausgeschlossen ∧
    vollzugsbeschwerde68 .rechtsprechung .zuschlagMobiliar true .offen = .offen ∧
    vollzugsbeschwerde68 .wortlaut .amtshandlungOrgan false .ja = .nichtGeregelt := by decide

/-- **§ 68 und § 61 (für alle Sichten):** Eine Partei kann keine bestimmte Weisung beantragen (`Beschluesse60.antrag61`, Rechtsprechung: `ausgeschlossen`, RS0112270), aber gegen die Amtshandlung des Vollstreckungsorgans Abhilfe verlangen. -/
theorem vollzugsbeschwerde68_statt_61 (s : Sicht5b) (w : Wertung) :
    Beschluesse60.antrag61 .rechtsprechung = .ausgeschlossen ∧ vollzugsbeschwerde68 s .amtshandlungOrgan true w = .besteht := by
  cases s <;> exact ⟨rfl, rfl⟩

/-- **§ 68 Satz 2, Feiertag:** Kenntnis am 24. 11. 2026: Beschwerde am 8. (Feiertag) und 9. 12. `besteht`, am 10. 12. `ausgeschlossen`, am 23. 11. unmöglich. Gegen eine Entscheidung nach dem Wortlaut: am 8. 12. `offen`, am 10. 12. `ausgeschlossen`. Ohne Beschwer ‚nicht geregelt‘. -/
theorem beschwerde68_feiertag :
    beschwerde68 .wortlaut .amtshandlungOrgan true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .besteht ∧
    beschwerde68 .wortlaut .amtshandlungOrgan true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 9) = some .besteht ∧
    beschwerde68 .wortlaut .amtshandlungOrgan true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 10) = some .ausgeschlossen ∧
    beschwerde68 .wortlaut .amtshandlungOrgan true .nein kalender2026 (kt 2026 11 24) (kt 2026 11 23) = none ∧
    beschwerde68 .wortlaut .amtshandlungOrgan true .nein kalender2026 (kt 2026 11 24) (kt 2026 11 24) = some .besteht ∧
    beschwerde68 .wortlaut .entscheidung true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .offen ∧
    beschwerde68 .wortlaut .entscheidung true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 10) = some .ausgeschlossen ∧
    beschwerde68 .rechtsprechung .entscheidung true .nein kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .ausgeschlossen ∧
    beschwerde68 .wortlaut .amtshandlungOrgan false .nein kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .nichtGeregelt := by decide

/-- **§ 70 Abs 1:** Zustellung am 24. 11. 2026, vorgesehen, beim entscheidenden Gericht: am 8. und 9. 12. `besteht`, am 10. 12. `ausgeschlossen`, am 23. 11. `offen`. Beim falschen Gericht `ausgeschlossen`; nicht vorgesehen ‚nicht geregelt‘. -/
theorem widerspruch70_feiertag :
    widerspruch70 true true kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .besteht ∧
    widerspruch70 true true kalender2026 (kt 2026 11 24) (kt 2026 12 9) = .besteht ∧
    widerspruch70 true true kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen ∧
    widerspruch70 true true kalender2026 (kt 2026 11 24) (kt 2026 11 23) = .offen ∧
    widerspruch70 true false kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .ausgeschlossen ∧
    widerspruch70 false true kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt := by decide

/-- **§§ 68 und 70 mit § 58:** Die Fristen sind im Gesetz bestimmt und unerstreckbar (`Saeumnis55a.erstreckung58`); gegen ihre Versäumung findet im Exekutionsverfahren keine Wiedereinsetzung statt (`Saeumnis55a.wiedereinsetzungBeide58`). Eine am 10. 12. verspätete Beschwerde oder ein verspäteter Widerspruch bleibt `ausgeschlossen`. -/
theorem fristen68_70_mit_58 (a : ZPO.VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag) :
    Saeumnis55a.erstreckung58 true false = .ausgeschlossen ∧
    Saeumnis55a.wiedereinsetzungBeide58 (.allgemein .exekutionsverfahren) a = .ausgeschlossen ∧
    rechtzeitig68 kalender2026 (kt 2026 11 24) (kt 2026 12 10) = some .nein ∧
    widerspruch70 true true kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen := by
  refine ⟨rfl, ?_, by decide, by decide⟩
  simp [Saeumnis55a.wiedereinsetzungBeide58, Saeumnis55a.wiedereinsetzung58, beide5b]

/-- **§ 70 Abs 2 gegen § 54c Abs 3:** Der Widerspruch hemmt die Vollziehung nicht (`ausgeschlossen`), auch wenn die Verwertung ansteht; der Einspruch nach § 54c verlangt dann das Innehalten (`Bewilligungsverfahren54b.innehalten54c`: `besteht`). Vor der Verwertung sind beide gleich; ohne Widerspruch ‚nicht geregelt‘. -/
theorem hemmung70_gegen_54c :
    hemmung70 true = .ausgeschlossen ∧ Bewilligungsverfahren54b.innehalten54c true true false = .besteht ∧
    Bewilligungsverfahren54b.innehalten54c true false false = hemmung70 true ∧ hemmung70 false = .nichtGeregelt := by decide

/-- **§ 69 Satz 2:** Mitwirkung eines Gerichts oder einer Behörde notwendig: `besteht`; offen `offen`; keine: ‚nicht geregelt‘. -/
theorem ersuchen69_beispiele :
    ersuchen69 .ja .nein = .besteht ∧ ersuchen69 .nein .ja = .besteht ∧ ersuchen69 .offen .nein = .offen ∧
    ersuchen69 .nein .nein = .nichtGeregelt := by decide

/-- **Frühjahr 2020:** Zustellung am 9. 3., vierzehn Tage: Ende 15. 5.; am 16. 5. ist der Rekurs verspätet. -/
theorem rekursfrist65_fruehjahr2020 :
    rekursfristEnde65 .wortlaut (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .anderer (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) ∧
    rekursRechtzeitig65 .wortlaut (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .anderer (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 15) .keiner = .besteht ∧
    rekursRechtzeitig65 .wortlaut (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .anderer (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 16) .keiner = .ausgeschlossen := by decide +kernel

end AustrianLawLean.EO.Rekurs65
