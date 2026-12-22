import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.EO.Ediktsdatei71
import AustrianLawLean.EO.Zwangsverwalter106
import AustrianLawLean.EO.Ertraege113
import AustrianLawLean.EO.Drittschuldnererklaerung300a
import AustrianLawLean.EO.Verwahrung258
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Pfaendung294

/-!
# Exekution auf Unternehmen und Rekursausschlüsse (§§ 341–345 EO)

Wie ein Unternehmen verwertet wird, was das Verfügungsverbot erfasst und wem gegenüber verbotswidrige Verfügungen unwirksam sind (§ 341); wie die Bestellung des Zwangsverwalters bekanntgemacht und im Firmenbuch eingetragen wird und wann danach eine Exekution auf einzelne Vermögensobjekte gesperrt ist (§ 342); welche Befugnisse der Zwangsverwalter kraft Bestellung hat (§ 343); welche Löhne er unmittelbar zu berichtigen hat und welche früheren Forderungen er begleichen kann (§ 344); gegen welche Beschlüsse der dritten Abteilung kein Rekurs zulässig ist (§ 345).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 341 (`NOR40233861`), § 342 (`NOR40233862`), § 343 (`NOR40233863`), § 344 (`NOR40233864`), § 345 (`NOR40233865`).

Zitierte Normen außerhalb der Fassung: EO § 65 Abs 1 (`NOR40234042`, in `Rekurs65`, über `Rekurs65.rekurs65`), § 71 Abs 1 und § 71a Abs 2a (`NOR40233589`, `NOR40233590`, in `Ediktsdatei71`, über `Ediktsdatei71.bekanntmachung71` und `Ediktsdatei71.zwangsverwaltung71a`), § 80b (`NOR40233612`, in `Verwalter79`, über `Verwalter79.innerhalb80b` als Fristbaustein), § 109 Abs 2 Satz 2 und § 112 Abs 1 (`NOR40233677`, `NOR40237086`, in `Zwangsverwalter106`, über `Zwangsverwalter106.vornahme109`), § 120 Abs 2 Z 3 (`NOR40233685`, in `Ertraege113`, über `Ertraege113.zeitraum120`), § 138 Abs 2 (`NOR40233693`, in `Versteigerung133`, über `Versteigerung133.unwirksam138`), § 259 Abs 2 Satz 2 und 3 (`NOR40237117`, in `Verwahrung258`, über `Verwahrung258.rekurs259`), § 294 Abs 1 und 4 (`NOR40233800`, in `Pfaendung294`, über `Pfaendung294.Anordnung294` und `Pfaendung294.behelf294`), § 301 Abs 1 (`NOR40233823`, in `Drittschuldnererklaerung300a`, über `Drittschuldnererklaerung300a.inhalt301`), § 328 Abs 1 (`NOR40233848`), § 329 Abs 3 (`NOR40233849`) und § 331 Abs 1 und 2 (`NOR40233851`, alle in `Vermoegensrecht326`, über `Vermoegensrecht326.gepfaendet328`, `Vermoegensrecht326.unwirksam329`, `Vermoegensrecht326.art331` und `Vermoegensrecht326.genehmigung331`); nur zitiert, ohne eigene Rechnung: EO § 306, § 310, § 314, § 322, § 323 Abs 2, § 327 Abs 2, § 328 Abs 5 und § 332 Abs 2 Satz 1 (`NOR40233852`, Grundlage der `Lesart343`); die Gewerbeordnung 1994 (§ 343 Abs 3); § 31 Abs 2 UGB (verweist für die Zwangsverwaltung auf § 342).

Zitate:
* **§ 341 EO:**
  * § 341 Abs 1: „Unternehmen können nur durch Zwangsverwaltung oder Verpachtung verwertet werden.“
  * § 341 Abs 2 Satz 1: „Das Verfügungsverbot erfasst insbesondere das Verbot,“
  * § 341 Abs 2 Z 1: „das Unternehmen zu veräußern oder zu verpachten,“
  * § 341 Abs 2 Z 2: „den Unternehmensgegenstand zu ändern,“
  * § 341 Abs 2 Z 3: „den Betrieb des Unternehmens einzustellen,“
  * § 341 Abs 2 Z 4: „über Sachen und Rechte des Unternehmens zu verfügen, insbesondere sie zu veräußern,“
  * § 341 Abs 2 Z 5: „Pfandrechte oder sonstige Rechte an den Sachen und Rechten des Unternehmens zu begründen.“
  * § 341 Abs 3: „Gegen das Verfügungsverbot verstoßende Verfügungen sind dem betreibenden Gläubiger gegenüber unwirksam.“
* **§ 342 EO:**
  * § 342 Abs 1: „Der Zwangsverwalter hat zugleich mit der Benachrichtigung des Verpflichteten vom Verfügungsverbot seine Bestellung unter Angabe des Unternehmens und des Exekutionsmittels öffentlich bekanntzumachen.“
  * § 342 Abs 2: „Ist der Verpflichtete im Firmenbuch eingetragen, so hat das Exekutionsgericht von Amts wegen zu veranlassen, dass die Zwangsverwaltung und der Zwangsverwalter unter Angabe des Unternehmens und des Exekutionsmittels im Firmenbuch eingetragen werden.“
  * § 342 Abs 3: „Nach Bekanntmachung der Bestellung des Zwangsverwalters in der Ediktsdatei ist, solange eine Exekution auf ein Unternehmen anhängig ist, eine Exekution auf einzelne Vermögensobjekte des Unternehmens nicht zulässig.“
* **§ 343 EO:**
  * § 343 Abs 1: „Der Zwangsverwalter ist kraft seiner Bestellung zu allen Geschäften und Rechtshandlungen befugt, welche der Betrieb eines Unternehmens von der Art des zu verwaltenden gewöhnlich mit sich bringt.“
  * § 343 Abs 2 Satz 1: „Der Zwangsverwalter ist insbesondere berechtigt:“
  * § 343 Abs 2 Z 1: „zum Widerruf einer vom Verpflichteten für den Betrieb des in Verwaltung gezogenen Unternehmens erteilten Prokura oder Handlungsvollmacht und“
  * § 343 Abs 2 Z 2: „zur Empfangnahme der als Wertsendungen bezeichneten Postsendungen, welche an das verwaltete Unternehmen gerichtet sind.“
  * § 343 Abs 3: „Inwieweit die dem Inhaber des Unternehmens in gewerberechtlicher Beziehung zukommenden Befugnisse und Obliegenheiten auf den Zwangsverwalter übergehen, bestimmt sich nach der Gewerbeordnung.“
* **§ 344 EO:**
  * § 344 Abs 1: „Bei der Zwangsverwaltung von Unternehmen hat der Zwangsverwalter die während der Verwaltung fällig werdenden und die aus dem letzten Jahr vor deren Bekanntmachung in der Ediktsdatei rückständigen Beträge an Lohn und anderen Arbeitseinkommen der beim Betrieb des verwalteten Unternehmens verwendeten Personen aus den Erträgnissen ohne weiteres Verfahren zu berichtigen.“
  * § 344 Abs 2: „Vor der Bekanntmachung in der Ediktsdatei fällig gewordene Forderungen kann der Zwangsverwalter begleichen, wenn das der Forderung zugrundeliegende Rechtsgeschäft wiederkehrende Leistungen umfasst und diese für den Betrieb des Unternehmens geboten sind.“
* **§ 345 EO:**
  * § 345 Abs 1 Satz 1: „Ein Rekurs ist unstatthaft gegen Beschlüsse, welche:“
  * § 345 Abs 1 Z 1: „dem Verpflichteten nach bewilligter Pfändung die Verfügung über das gepfändete Recht und das für die gepfändete Forderung bestellte Pfand untersagen (§§ 294, 327 Abs. 2);“
  * § 345 Abs 1 Z 2: „dem Drittschuldner die Abgabe einer Erklärung nach §§ 301, 328 Abs. 5 auftragen;“
  * § 345 Abs 1 Z 3: „dem betreibenden Gläubiger gemäß §§ 306 und 323 Abs. 2 die Leistung einer Sicherheit auftragen;“
  * § 345 Abs 1 Z 4: „behufs Einziehung einer überwiesenen Forderung gemäß §§ 310, 314 und 322 einen Kurator bestellen;“
  * § 345 Abs 1 Z 5: „die Anmerkung und Verlautbarung einer bewilligten Zwangsverwaltung verfügen.“
  * § 345 Abs 2: „In Betreff der Beschlüsse, durch welche die Verwahrung von Gegenständen angeordnet oder ein Verwahrer ernannt wird, gilt § 259 Abs. 2 letzter Satz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 341 (76 Treffer; nur die ersten zehn gelesen, die übrigen 66 nicht gelesen), § 342 (0 Treffer), § 343 (2 Treffer, gelesen), § 344 (1 Treffer, gelesen), § 345 (4 Treffer, gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: LG Eisenstadt (RES0000124) und LG für ZRS Graz (RGZ0000001), beide zu § 341 Abs 1 Satz 2 der früheren Fassung. Rechtssätze im Wortlaut:
* § 341, OGH **RS0004046** (`ECLI:AT:OGH0002:1980:RS0004046`, 3Ob55/80; 3Ob218/99a; 3Ob217/05s; 3Ob16/06h; 3Ob126/17a; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Die Verwertung von Vermögensrechten im Sinne der §§ 331 ff EO kann aus rechtlichen Gründen unmöglich sein, zum Beispiel weil sie höchstpersönlich sind und daher auf einen anderen nicht übertragen werden können. Aber auch wenn das Recht als solches nicht übertragen werden kann, ist die Pfändung zulässig, wenn es wenigstens seiner Ausübung nach übertragen werden kann (Zwangsverwaltung durch hiezu fachlich befähigten Zwangsverwalter).« Einordnung: Allgemein zu §§ 331 ff (Verwertbarkeit, Übertragbarkeit der Ausübung); mit § 341 Abs 1 vereinbar: die Zwangsverwaltung bleibt der Weg, wenn nur die Ausübung übertragbar ist. Die Pfändbarkeit rechnet `Vermoegensrecht326` (Teil A).
* § 341, OGH **RS0109062** (`ECLI:AT:OGH0002:1997:RS0109062`, 3Ob325/97h; 3Ob114/98f; 3Ob301/00m; 3Ob126/17a; 2017-10-25): »Gastgewerbe und Schankgewerbe fallen nicht unter § 341 Abs 1 EO.« Einordnung: Zur früheren Fassung des § 341 (`NOR12021291`: Exekution auf gewerbliche Unternehmungen), Abs 1 Satz 2 (Ausnahme für Handwerke und bestimmte Gewerbe); diese Ausnahme enthält der geltende Text nicht mehr, nicht einschlägig.
* § 341, OGH **RS0004230** (`ECLI:AT:OGH0002:1962:RS0004230`, 3Ob168/62; 3Ob103/64; 6Ob120/65; 3Ob23/73; 3Ob151/83; 3Ob256/98p; 3Ob127/12s; 2012-09-19): »Zulässigkeit der Pfändung eines Unternehmens und der Konzession ohne gleichzeitigen Verwertungsantrag.« Einordnung: Pfändung eines Unternehmens ohne gleichzeitigen Verwertungsantrag; die Pfändung regelt Teil A (§§ 327, 328), § 341 Abs 1 betrifft erst die Verwertung. Mit dem Modell vereinbar.
* § 341, OGH **RS0004289** (`ECLI:AT:OGH0002:1982:RS0004289`, 3Ob22/82; 7Ob86/11i; 2011-07-06): »Grundsätzlich ist eine Verwertung eines Mitmietrechtes nicht im vorhinein völlig auszuschließen; die Verwertung muß nur ohne rechtswidrigen Eingriff in die Rechte des oder der übrigen Mitmieter bzw des Vermieters möglich sein.« Einordnung: Verwertbarkeit eines Mitmietrechts; betrifft nicht § 341, nicht einschlägig.
* § 341, OGH **RS0004217** (`ECLI:AT:OGH0002:1973:RS0004217`, 3Ob24/73; 3Ob17/76; 3Ob97/77; 3Ob94/77; 3Ob157/78; 3Ob191/78; 3Ob18/79; 3Ob56/82; 3Ob120/87; 3Ob41/94; 3Ob114/98f; 3Ob214/98m; 3Ob175/10x; 2011-04-13): »Die Sicherungsexekution durch Zwangsverwaltung ist nicht auf Liegenschaften beschränkt, sie kann sich auch gegen gewerbliche Unternehmungen richten, ist aber (vom Vollzugsgericht) nur dann zu bewilligen, wenn der betreibende Gläubiger behauptet und bescheinigt, dass durch die Pfändung allein der Sicherungszweck nicht erreicht wird.« Einordnung: Sicherungsexekution durch Zwangsverwaltung eines Unternehmens; bestätigt, dass Unternehmen durch Zwangsverwaltung verwertet werden (§ 341 Abs 1). Die Voraussetzung der Bewilligung im Sicherungsverfahren ist nicht modelliert.
* § 341, OGH **RS0123425** (`ECLI:AT:OGH0002:2008:RS0123425`, 3Ob260/07t; 2008-04-10): »Die Pfändung eines Unternehmens samt damit verbundener Bestand- und Nutzungsrechte wird durch das an den Verpflichteten gerichtete Verfügungsverbot bewirkt. Einem Bestandgeber des Verpflichteten ist kein Leistungsverbot zu erteilen, weil er nicht Dritter iSd §331 Abs1 zweiter Satz EO ist und ein solches Verbot der exekutiven Verwertung des Unternehmens durch Zwangsverwaltung oder Zwangsverpachtung im Wege stünde.« Einordnung: Bestätigt das Verfügungsverbot als Mittel der Pfändung eines Unternehmens (§ 341 Abs 2) und Zwangsverwaltung oder Verpachtung als Verwertung (§ 341 Abs 1); das Leistungsverbot an Dritte regelt Teil A.
* § 341, LG Eisenstadt (zweite Instanz) **RES0000124** (`ECLI:AT:LG00309:2007:RES0000124`, 37R52/07g; 2007-05-03): »1. Das Gewerbe "Gärtner,Blumenbinder (Floristen)" gilt als verbundenes Handwerk und fällt daher unter § 341 Abs 1 Satz 2 EO. 2. Mit der Wahrscheinlichkeit eines im Wege der Exekution nach § 341 EO erzielbaren Ertrages wird jedenfalls immer dann nicht gerechnet werden können, wenn die Möglichkeit, aus dem Unternehmen einen Ertrag zu erzielen, allein auf der persönlichen Betätigung des Verpflichteten als Inhaber des Unternehmens beruht, die - sei es aus tatsächlichen, sei es aus rechtlichen Gründen - nicht durch den Zwangsverwalter oder den Zwangspächter ersetzt werden kann. 3. Eine von vornherein aussichtlose Exekution darf nicht bewilligt werden. 4. Kosten einer Betreibung, Urgenz oder Anfrage werden nur dann als zur Rechtsverwirklichung notwendig angesehen, wenn für den Gläubiger ausreichende Veranlassung hiefür bestand. Bei einer Anberaumung einer Verwertungstagsatzung im Zuge einer Exekution auf gewerbliche Unternehmungen nach Ablauf von vier Monaten liegen unter Berücksichtigung der Umstände im Einzelfall die Voraussetzungen für die Honorierung einer Betreibungsmaßnahme noch nicht vor.« Einordnung: Zur früheren Fassung des § 341 (`NOR12021291`: Exekution auf gewerbliche Unternehmungen), Abs 1 Satz 2; Punkt 2 und 3 (aussichtslose Exekution, persönliche Betätigung des Verpflichteten) betreffen die Bewilligung, Punkt 4 die Kosten; nicht modelliert.
* § 341, OGH **RS0001539** (`ECLI:AT:OGH0002:1963:RS0001539`, 3Ob129/63; 3Ob117/66; 3Ob191/94; 3Ob305/98v; 3Ob100/03g; 3Ob269/06i; 2007-03-29): »Unterlässt es der betreibende Gläubiger durch eine unangemessen lange Zeit, die erforderlichen Schritte zur Verwertung des gepfändeten Gewerbebetriebes zu stellen, so ist die Exekution gemäß § 39 Abs 1 Z 8 EO einzustellen.« Einordnung: Einstellung nach § 39 Abs 1 Z 8 bei Untätigkeit des Gläubigers; nicht Gegenstand des § 341, nicht modelliert.
* § 341, LG für ZRS Graz (zweite Instanz) **RGZ0000001** (`ECLI:AT:LG00638:2004:RGZ0000001`, 4R208/04v; 2004-10-27): »Da das "Gastgewerbe" in § 94 Z26 GewO 1994 idF der Gewerberechtsnovelle 2002 zwar als 'reglementiertes Gewerbe' genannt wird, in der Aufzählung des § 95 GewO 1994 idnF jedoch nicht aufscheint, ist die Exekutionsbeschränkung des § 341 Abs1 Satz2 EO hierauf nicht anzuwenden."« Einordnung: Zur früheren Fassung des § 341 (`NOR12021291`: Exekution auf gewerbliche Unternehmungen), Abs 1 Satz 2; nicht einschlägig.
* § 341, OGH **RS0004305** (`ECLI:AT:OGH0002:1973:RS0004305`, 3Ob172/73; 3Ob1031/87; 3Ob218/99a; 3Ob280/01z; 8Ob55/03a; 2003-06-12): »Der Bestimmung des § 341 Abs 1 Satz 2 EO liegt der Gedanke zugrunde, daß jene Gewerbe der Exekution entzogen sein sollen, bei denen die Person des Unternehmers von solcher Wichtigkeit ist, daß ihr Ersatz durch eine Zwangsverwalter das Unternehmen zerstört.« Einordnung: Zur früheren Fassung des § 341 (`NOR12021291`: Exekution auf gewerbliche Unternehmungen), Abs 1 Satz 2; nicht einschlägig.
* § 343, OGH **RS0004324** (`ECLI:AT:OGH0002:1962:RS0004324`, 1Ob183/62; 1962-09-05): »Bestellung eines Zwangsverwalters für das Unternehmen des Geschäftspartners (Generalvertreters) ist dem vertraglich vereinbarten Auflösungsgrund des "Wechsels der Personen der Geschäftsleitung" zu unterstellen (Auflösung eines Generalvertretungsvertrages).« Einordnung: Auslegung eines Vertrags (Auflösungsgrund), keine Aussage zu den Befugnissen des § 343; nicht einschlägig.
* § 343, OGH **RS0004327** (`ECLI:AT:OGH0002:1928:RS0004327`, 1Ob1062/28; 1928-12-19): »(Zum AHGB) Der Zwangsverwalter darf die vom Verpflichteten erteilte Prokura widerrufen und löschen lassen.« Einordnung: Zur früheren Fassung des § 343 (`NOR12021293`), deren Abs 2 Z 1 denselben Widerruf der Prokura nennt; bestätigt `befugnis343` für `Handlung343.widerrufProkura`.
* § 344, OGH **RS0000295** (`ECLI:AT:OGH0002:1977:RS0000295`, 3Ob112/77; 1977-11-22): »Wurde der Schriftsatz über den Parteiwechsel im Exekutionsverfahren nur vom Rechtsnachfolger eingebracht, so muß der bisher betreibende Gläubiger dazu einvernommen werden, ob die behauptete Rechtsnachfolge eingetreten ist und er daher dem Eintritt des Rechtsnachfolgers in das anhängige Exekutionsverfahren zustimmt. Verweigert der bisherige betreibende Gläubiger seine Zustimmung und liegt auch kein seine Zustimmung ersetzendes rechtskräftiges Urteil vor, so ist der Antrag, die behauptete Rechtsnachfolge und den Eintritt des angeblichen Rechtsnachfolgers des betreibenden Gläubigers in das Exekutionsverfahren zur Kenntnis zu nehmen, abzuweisen.« Einordnung: Parteiwechsel im Exekutionsverfahren; betrifft nicht § 344, nicht einschlägig.
* § 345, OGH **RS0004221** (`ECLI:AT:OGH0002:1958:RS0004221`, 3Ob448/58; 3Ob66/63; 3Ob123/73; 3Ob24/85; 3Ob138/87; 3Ob57/90; 1990-04-18): »Wird unter Verletzung der Vorschrift des § 302 EO einer der dort genannten juristischen Personen ein Auftrag zur Erklärung im Sinne des § 301 EO erteilt, so ist dagegen trotz § 345 Z 2 EO Rekurs zulässig. (Von der gegenteiligen E.v. 3.11.1954, 2 Ob 811/54 wird abgegangen).« Einordnung: Zur früheren Fassung des § 345 (`NOR12021295`, Z 2 gleichlautend: Erklärung nach § 301) und einer früheren Fassung des § 302, die im RIS nicht abrufbar ist; der geltende § 302 (`NOR40187914`) regelt die Kosten des Drittschuldners. Der Gedanke, dass Z 2 nur einen gesetzmäßigen Auftrag deckt, steckt in `unanfechtbarNach345` (nur Punkte, die `Drittschuldnererklaerung300a.inhalt301` erlaubt).
* § 345, OGH **RS0002268** (`ECLI:AT:OGH0002:1980:RS0002268`, 3Ob63/80; 1980-06-25): »Wird dem Drittschuldner zu Unrecht ein in § 301 Abs 1 EO nicht angeführter Auftrag erteilt, so hat der Drittschuldner ein Rechtsschutzinteresse an der Aufhebung des gesetzwidrig erteilten Auftrages.« Einordnung: Ein in § 301 Abs 1 nicht genannter Auftrag ist anfechtbar; im Modell ist ein solcher Auftrag nicht unanfechtbar (`erklaerung345_wie301`, Punkt der Z 6 ohne Verwalter in `rekurs345_beispiele`).
* § 345, OGH **RS0003997** (`ECLI:AT:OGH0002:1973:RS0003997`, 3Ob123/73; 1973-10-09): »Maßgebend dafür, ob ein Auftrag zur Erklärung nach § 301 EO vorliegt, ist ausschließlich dessen Inhalt maßgebend. Die Zulässigkeit des Rekurses wird daher nicht dadurch ausgeschlossen, daß sich das Gericht bei Erteilung des Auftrages zu Unrecht auf § 301 EO beruft.« Einordnung: Maßgebend ist der Inhalt des Auftrags; das Modell liest die gestellten Fragen (`Frage345`), nicht die zitierte Bestimmung. Bestätigt.
* § 345, OGH **RS0004001** (`ECLI:AT:OGH0002:1973:RS0004001`, 3Ob123/73; 1973-10-09): »Der Rechtsmittelausschluß des § 345 Abs 1 Z 2 EO bezieht sich nur auf Beschlüsse, die dem Drittschuldner die Abgabe einer Erklärung nach § 301 EO auftragen, nicht aber auf solche, mit denen der Drittschuldner zur Beantwortung von Fragen aufgefordert wird, die im § 301 Abs 1 EO nicht angeführt sind (ÖRZ 1936, 150; Vgl auch SZ 31/130).« Einordnung: Z 2 deckt nur Fragen des § 301 Abs 1; bestätigt `erklaerung345_wie301`.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung: Die gelesenen Rechtssätze bestätigen das Modell (RS0123425, RS0004217, RS0004327, RS0002268, RS0003997, RS0004001), betreffen die frühere Fassung (Ausnahme des früheren § 341 Abs 1 Satz 2) oder andere Fragen (siehe Einordnung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur durch Zwangsverwaltung oder Verpachtung‘ (§ 341 Abs 1) und § 331 Abs 1:** § 331 Abs 1 nennt allgemein auch Verkauf und Versteigerung; für ein Unternehmen geht § 341 Abs 1 vor (`art341`, `art341_verfeinert`). Zwangsverwaltung und Verpachtung bedürfen nach § 331 Abs 2 Z 1 und 3 der Genehmigung (`zulaessig341_nur`).
* **‚dem betreibenden Gläubiger gegenüber unwirksam‘ (§ 341 Abs 3):** Anders als § 138 Abs 2 schützt Abs 3 weder andere Gläubiger noch einen Erwerber und nimmt die ordentliche Verwaltung nicht aus; ob das Verbot eine Verfügung erfasst, entscheidet `erfasst341` (`unwirksam341_gegen138`).
* **‚eine Exekution auf einzelne Vermögensobjekte … nicht zulässig‘ (§ 342 Abs 3):** Ob es auf den Tag des Antrags oder der Bewilligung ankommt, sagt der Text nicht: `Lesart342`; am Tag der Bekanntmachung offen (`sperre342_beispiele`). ‚solange … anhängig‘: bis alle Verfahren rechtskräftig eingestellt sind (`anhaengig342`, `sperre342_endet71a`).
* **§ 343 neben § 112 (über § 332 Abs 2 Satz 1):** Ob der Zwangsverwalter eines Unternehmens für Verfügungen über die ordentliche Verwaltung hinaus die Zustimmung nach § 112 braucht, sagt § 343 nicht: `Lesart343`; ohne Bedürftigkeit oder mit Zustimmung gleich (`befugnis343_wie109`).
* **‚aus dem letzten Jahr vor deren Bekanntmachung in der Ediktsdatei‘ (§ 344 Abs 1):** gezählt wie § 120 Abs 2 Z 3, aber ab der Bekanntmachung statt der Bewilligung (`zeitraum344_wie120`, `zeitraum344_gegen120`); am Jahrestag offen.
* **‚§ 259 Abs. 2 letzter Satz‘ (§ 345 Abs 2):** Der letzte der drei Sätze des § 259 Abs 2 betrifft den Transport und stand schon vor 2021 dort. Den Rekursausschluss fügte BGBl. I Nr. 86/2021 als Satz 2 davor ein; bis dahin verwies § 345 Abs 2 auf § 289. Wörtlich trifft der Verweis also den Transportsatz, dem Gegenstand des § 345 nach den Rekursausschluss. `Lesart345` rechnet beide Verweise (`rekurs345_beispiele`, `rekurs345_wie259`).

## Befunde

* **§ 341 Abs 1 (`zulaessig341_nur`):** Für alle Arten ist jede Verwertung eines Unternehmens außer Zwangsverwaltung und Verpachtung ausgeschlossen, auch mit Genehmigung.
* **§ 341 Abs 1 und § 331 Abs 1 (`art341_verfeinert`, `art341_wie331`):** `Vermoegensrecht326.art331` schweigt (‚nicht geregelt‘) genau dort, wo § 341 Abs 1 entscheidet (Unternehmen, weder Zwangsverwaltung noch Verpachtung); dort gibt `art341` ‚ausgeschlossen‘, sonst antworten beide gleich. Dasselbe gilt für § 333 Abs 1 und § 334 (`Zwangsverwaltung332.vorbehalt341_333_334`).
* **§ 341 Abs 3 und § 329 Abs 3 (`unwirksam341_wie329`):** Für alle gepfändeten Rechte, Tage und vom Verbot erfassten Verfügungen rechnet § 341 Abs 3 gegenüber dem betreibenden Gläubiger genau wie § 329 Abs 3.
* **§ 342 Abs 3 und § 71a Abs 2a (`sperre342_endet71a`):** Sind die Daten der Zwangsverwaltung zu löschen, sperrt § 342 Abs 3 nichts mehr.
* **§ 344 Abs 1 und § 120 Abs 2 Z 3 (`zeitraum344_wie120`):** Für alle Tage derselbe Zeitraum, mit der Bekanntmachung an Stelle der Bewilligung.
* **§ 345 Abs 1 Z 1 und § 294 Abs 4 (`rekurs345_wie294`):** Das Zahlungsverbot ist nach § 345 nie unanfechtbar, der Rekurs des Drittschuldners nach § 294 Abs 4 bleibt.
* **§ 345 Abs 1 Z 2 und § 301 Abs 1 (`erklaerung345_wie301`):** Unanfechtbar ist nur ein Auftrag mit Punkten, die § 301 Abs 1 erlaubt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = ‚besteht‘; ‚nur‘ = notwendige Bedingung; ‚nicht zulässig‘ und ‚unstatthaft‘ = ausgeschlossen. Bei `befugnisNach343` und `begleichung344` heißt ‚besteht‘ Befugnis, bei `bekanntmachung342`, `angabe342`, `firmenbuch342` und `berichtigung344` Pflicht, bei `unwirksam341` Unwirksamkeit, bei `rekursNach345` Zulässigkeit des Rekurses; bei `sperreNach342` heißt ‚ausgeschlossen‘ unzulässig.
* Art der Verwertung, Genehmigung, Pfändung, Tage, Gegenüber, Firmenbucheintragung, Einstellung der Verfahren, Einzelobjekt, Bestellung, Zustimmung, Verwendung beim Betrieb, Art des Betrags, wiederkehrende Leistungen, Art des Beschlusses, Fragen, Verwalter, Transport sind Tatsachen; Erfassung durch das Verbot (außer Z 1 bis 5), Gewöhnlichkeit eines Geschäfts (außer Abs 2 Z 1 und 2), Bedürftigkeit nach § 112, Gebotenheit, Beschwer und Rechtsschutzinteresse sind Wertungen.
* Der Beginn der Verwaltung ist der Tag der Bekanntmachung (§ 342 Abs 1 ‚zugleich‘).
* Unmögliche Eingaben ergeben none: eine Bewilligung vor dem Antrag (`sperreNach342`).

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review: 101 Mutanten, 88 gültig, 76 getötet, 12 überlebt, 13 ungültig. Alle Definitionen mit gültigen Mutanten haben einen Killer. Die zwölf Überlebenden geben für alle Eingaben dasselbe wie das Original:
* Vertauschte Argumente symmetrischer Bausteine: `kombiniere` (`zulaessig341`), `Wertung.und` (`unwirksam341`, `begleichung344`), `Zustaendigkeit5b.beide5b` (`sperre342`, `befugnis343`, `rekurs345`, `vollzug345`).
* `bekanntmachung342`, Versteigerungsedikt oder Verfügung auf wahr (zwei Mutanten): `Ediktsdatei71.bekanntmachung71` braucht für andere Wege beides, für die Ediktsdatei keines von beiden.
* `befugnis343`, Zustimmung verneint im Aufruf der Lesart `Lesart343.nur343`, und `vollzug345`, Eingaben verneint im Aufruf der Lesart `Lesart345.rekursausschluss` (zwei Mutanten): diese Lesarten lesen die Eingabe nicht.

`angabe342` hat keinen gültigen Werkzeug-Mutanten, `rekurs345_wie294` keinen brechenden. Zwei Handmutanten (Kopien unter `~/scratch/eo/tmp-B18/`): das Exekutionsmittel in `angabe342` auf ‚nicht geregelt‘ bricht `bekanntmachung342_beispiele`; Z 1 in `unanfechtbarNach345` auf das Zahlungsverbot bricht `rekurs345_wie294` und `rekurs345_beispiele`.

## Nicht modelliert

* @nicht-modelliert p343/abs3: Verweis auf die Gewerbeordnung; welche gewerberechtlichen Befugnisse und Obliegenheiten übergehen, bestimmt die GewO, die im Projekt nicht modelliert ist.
* Die Bewilligung der Sicherungsexekution durch Zwangsverwaltung (OGH RS0004217) und die Einstellung nach § 39 Abs 1 Z 8 (OGH RS0001539) sind hier nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 341, 342, 343, 344, 345 EO, OGH RS0123425, RS0004327, RS0004001 | `zulaessig341_nur`, `unwirksam341_wie329`, `sperre342_beispiele`, `zeitraum344_wie120`, `rekurs345_wie294`, `erklaerung345_wie301`, `art341_wie331`

namespace AustrianLawLean.EO.Unternehmen341

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b Sicht5b)
open AustrianLawLean.EO.Vermoegensrecht326 (Verwertungsart331 Gegenstand331 Recht328 genehmigung331 art331
  gepfaendet328 unwirksam329)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)
open AustrianLawLean.EO.Pfaendung294 (Anordnung294 Behelf294)
open AustrianLawLean.EO.Drittschuldnererklaerung300a (Punkt301 inhalt301)

/-! ## Verwertung und Verfügungsverbot (§ 341) -/

/-- **§ 341 Abs 1:** Darf ein Unternehmen auf diese Art verwertet werden (`Vermoegensrecht326.Verwertungsart331`)? ‚nur durch Zwangsverwaltung oder Verpachtung‘: notwendige Bedingung; jede andere Art `ausgeschlossen`, Zwangsverwaltung und Verpachtung ‚nicht geregelt‘ (die Befugnis gibt § 331 Abs 1).
    * @key p341/abs1 -/
def verwertung341 (a : Verwertungsart331) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool (a = .zwangsverwaltung || a = .verpachtung))

/-- **§ 341 Abs 1 mit § 331 Abs 2 Z 1 und 3:** Ist die Verwertung des Unternehmens ohne Genehmigung des Gerichts zulässig? `kombiniere` aus `verwertung341` und `Vermoegensrecht326.genehmigung331` für ein Unternehmen: Verpachtung (Z 1) und Zwangsverwaltung (Z 3) ohne Genehmigung `ausgeschlossen`.
    * @key p341/abs1 -/
def zulaessig341 (a : Verwertungsart331) (genehmigt : Bool) : Ausgang :=
  kombiniere (verwertung341 a) (genehmigung331 a .unternehmen genehmigt)

/-- **§ 341 Abs 1 und § 331 Abs 1:** Geschieht die Verwertung auf diese Art, wenn der Gegenstand feststeht? Für ein Unternehmen geht § 341 Abs 1 vor: was er ausschließt, ist `ausgeschlossen`, sonst `Vermoegensrecht326.art331`; für andere Gegenstände `Vermoegensrecht326.art331`.
    * @key p341/abs1 -/
def art341 (a : Verwertungsart331) (g : Gegenstand331) : Ausgang :=
  if g = .unternehmen && verwertung341 a = .ausgeschlossen then .ausgeschlossen else art331 a g

/-- Eine Verfügung des Verpflichteten (§ 341 Abs 2). -/
inductive Verfuegung341 where
  /-- Z 1: Veräußerung des Unternehmens. -/
  | veraeusserung
  /-- Z 1: Verpachtung des Unternehmens. -/
  | verpachtung
  /-- Z 2: Änderung des Unternehmensgegenstands. -/
  | gegenstandAendern
  /-- Z 3: Einstellung des Betriebs. -/
  | einstellen
  /-- Z 4: Verfügung über Sachen und Rechte des Unternehmens, insbesondere Veräußerung. -/
  | verfuegungSachen
  /-- Z 5: Begründung von Pfandrechten oder sonstigen Rechten an Sachen und Rechten des Unternehmens. -/
  | belastung
  /-- Eine andere Verfügung; das Feld wertet, ob das Verfügungsverbot sie erfasst (‚insbesondere‘). -/
  | andere (erfasst : Wertung)
  deriving DecidableEq, Repr

/-- **§ 341 Abs 2 Satz 1 und Z 1 bis 5:** Erfasst das Verfügungsverbot die Verfügung? Die Ziffern sind Beispiele (‚insbesondere‘): `ja`; eine andere Verfügung nach ihrer Wertung.
    * @key p341/abs2/satz1
    * @key p341/abs2/z1
    * @key p341/abs2/z2
    * @key p341/abs2/z3
    * @key p341/abs2/z4
    * @key p341/abs2/z5 -/
def erfasst341 : Verfuegung341 → Wertung
  | .andere w => w
  | _ => .ja

/-- Wem gegenüber eine Verfügung unwirksam sein könnte (§ 341 Abs 3). -/
inductive Gegenueber341 where
  /-- Dem betreibenden Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Einem anderen Gläubiger. -/
  | andererGlaeubiger
  /-- Einem Erwerber oder sonst jemandem. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 341 Abs 3:** Ist die Verfügung des Verpflichteten der Person gegenüber unwirksam? Ist das Unternehmen am Tag der Verfügung gepfändet (`Vermoegensrecht326.gepfaendet328`, das Verfügungsverbot wirkt) und erfasst das Verbot die Verfügung (`erfasst341`): dem betreibenden Gläubiger gegenüber `besteht` (`folgeWenn`). Anderen gegenüber sagt Abs 3 nichts.
    * @key p341/abs3 -/
def unwirksam341 (r : Recht328) (tag : KalenderTag) (v : Verfuegung341) : Gegenueber341 → Ausgang
  | .betreibenderGlaeubiger => folgeWenn (Wertung.und (gepfaendet328 r tag) (erfasst341 v))
  | _ => .nichtGeregelt

/-! ## Bekanntmachung, Firmenbuch und Sperre (§ 342) -/

/-- Was bei der Bekanntmachung oder Eintragung anzugeben ist (§ 342 Abs 1 und 2). -/
inductive Angabe342 where
  /-- Die Bestellung des Zwangsverwalters (Abs 1) oder der Zwangsverwalter (Abs 2). -/
  | zwangsverwalter
  /-- Die Zwangsverwaltung (Abs 2). -/
  | zwangsverwaltung
  /-- Das Unternehmen. -/
  | unternehmen
  /-- Das Exekutionsmittel. -/
  | exekutionsmittel
  /-- Etwas anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 342 Abs 1 mit § 71 Abs 1:** Hat der Zwangsverwalter eines Unternehmens (Tatsache) seine Bestellung auf diesem Weg öffentlich bekanntzumachen (Pflicht)? ‚öffentlich bekanntzumachen‘ geschieht nach § 71 Abs 1 durch die Ediktsdatei (`Ediktsdatei71.bekanntmachung71`, kein Versteigerungsedikt): dort `besteht`, auf anderen Wegen sagt Abs 1 nichts. ‚zugleich mit der Benachrichtigung des Verpflichteten vom Verfügungsverbot‘ ist der Tag der Bekanntmachung (Annahme: derselbe Tag).
    * @key p342/abs1 -/
def bekanntmachung342 (zwangsverwaltungUnternehmen : Bool) (w : Weg71) : Ausgang :=
  if zwangsverwaltungUnternehmen then Ediktsdatei71.bekanntmachung71 w false false else .nichtGeregelt

/-- **§ 342 Abs 1:** Ist die Angabe in die Bekanntmachung aufzunehmen? Bestellung, Unternehmen und Exekutionsmittel: `besteht`; sonst sagt Abs 1 nichts.
    * @key p342/abs1 -/
def angabe342 : Angabe342 → Ausgang
  | .zwangsverwalter => .besteht
  | .unternehmen => .besteht
  | .exekutionsmittel => .besteht
  | _ => .nichtGeregelt

/-- **§ 342 Abs 2:** Hat das Exekutionsgericht die Eintragung der Angabe im Firmenbuch zu veranlassen (Pflicht)? Ist der Verpflichtete im Firmenbuch eingetragen (Tatsache): Zwangsverwaltung, Zwangsverwalter, Unternehmen und Exekutionsmittel, ‚von Amts wegen‘ (kein Antrag als Eingabe); sonst sagt Abs 2 nichts.
    * @key p342/abs2 -/
def firmenbuch342 (eingetragen : Bool) (a : Angabe342) : Ausgang :=
  if eingetragen && a ≠ .sonstiges then .besteht else .nichtGeregelt

/-- **§ 342 Abs 3 (‚solange eine Exekution auf ein Unternehmen anhängig ist‘):** Die Exekution auf das Unternehmen ist anhängig, solange nicht dieses Verfahren und alle beigetretenen rechtskräftig eingestellt sind (dieselbe Grenze wie die Löschung der Daten nach § 71a Abs 2a, `Ediktsdatei71.zwangsverwaltung71a`).
    * @key p342/abs3 -/
def anhaengig342 (hauptEingestellt : Bool) (beigetreteneEingestellt : List Bool) : Bool :=
  Ediktsdatei71.zwangsverwaltung71a hauptEingestellt beigetreteneEingestellt ≠ .besteht

/-- Auf welchen Tag der Einzelexekution es für die Sperre ankommt (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart342 where
  /-- Den Tag des Exekutionsantrags. -/
  | antrag
  /-- Den Tag der Bewilligung. -/
  | bewilligung
  deriving DecidableEq, Repr

/-- **§ 342 Abs 3 (Stichtag):** Liegt der Tag ‚nach Bekanntmachung der Bestellung des Zwangsverwalters in der Ediktsdatei‘? Später: `ja`; am Tag der Bekanntmachung `offen`; früher `nein`.
    * @key p342/abs3 -/
def nach342 (bekanntmachung tag : KalenderTag) : Wertung :=
  if bekanntmachung.val.toTag < tag.val.toTag then .ja
  else if bekanntmachung.val.toTag = tag.val.toTag then .offen
  else .nein

/-- **§ 342 Abs 3 (eine Lesart):** Ist die Exekution auf ein einzelnes Vermögensobjekt des Unternehmens (Tatsache) zulässig? Nach der Bekanntmachung in der Ediktsdatei (Tag; `none`: nicht bekanntgemacht) und solange die Exekution auf das Unternehmen anhängig ist (`anhaengig342`): ‚nicht zulässig‘, `ausschlussWenn` aus `nach342` für den Tag des Antrags oder der Bewilligung. Sonst sagt Abs 3 nichts. Eine Bewilligung vor dem Antrag ist unmöglich (`none`).
    * @key p342/abs3 -/
def sperreNach342 (l : Lesart342) (bekanntmachung : Option KalenderTag) (antrag bewilligung : KalenderTag)
    (hauptEingestellt : Bool) (beigetreteneEingestellt : List Bool) (einzelobjekt : Bool) : Option Ausgang :=
  if bewilligung.val.toTag < antrag.val.toTag then none
  else match bekanntmachung with
    | none => some .nichtGeregelt
    | some b =>
      if einzelobjekt && anhaengig342 hauptEingestellt beigetreteneEingestellt then
        some (ausschlussWenn (nach342 b (match l with
          | .antrag => antrag
          | .bewilligung => bewilligung)))
      else some .nichtGeregelt

/-- **§ 342 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; unmögliche Eingaben `none`.
    * @key p342/abs3 -/
def sperre342 (bekanntmachung : Option KalenderTag) (antrag bewilligung : KalenderTag)
    (hauptEingestellt : Bool) (beigetreteneEingestellt : List Bool) (einzelobjekt : Bool) : Option Ausgang :=
  match sperreNach342 .antrag bekanntmachung antrag bewilligung hauptEingestellt beigetreteneEingestellt einzelobjekt,
    sperreNach342 .bewilligung bekanntmachung antrag bewilligung hauptEingestellt beigetreteneEingestellt einzelobjekt with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Befugnisse des Zwangsverwalters (§ 343) -/

/-- Eine Handlung des Zwangsverwalters (§ 343 Abs 1 und 2). -/
inductive Handlung343 where
  /-- Z 1: Widerruf einer vom Verpflichteten für den Betrieb erteilten Prokura. -/
  | widerrufProkura
  /-- Z 1: Widerruf einer Handlungsvollmacht. -/
  | widerrufHandlungsvollmacht
  /-- Z 2: Empfangnahme der als Wertsendungen bezeichneten Postsendungen an das Unternehmen. -/
  | wertsendungen
  /-- Ein anderes Geschäft oder eine andere Rechtshandlung; das Feld wertet, ob der Betrieb eines Unternehmens dieser Art sie gewöhnlich mit sich bringt (Abs 1). -/
  | geschaeft (gewoehnlich : Wertung)
  deriving DecidableEq, Repr

/-- **§ 343 Abs 1 und 2 (gewöhnlich):** Bringt der Betrieb die Handlung gewöhnlich mit sich? Die Beispiele des Abs 2 (‚insbesondere‘): `ja`; andere nach ihrer Wertung.
    * @key p343/abs1
    * @key p343/abs2/satz1
    * @key p343/abs2/z1
    * @key p343/abs2/z2 -/
def gewoehnlich343 : Handlung343 → Wertung
  | .geschaeft w => w
  | _ => .ja

/-- Ob § 112 über § 332 Abs 2 Satz 1 neben § 343 gilt (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart343 where
  /-- § 343 regelt die Befugnisse des Zwangsverwalters eines Unternehmens abschließend: keine Zustimmung nach § 112. -/
  | nur343
  /-- Über § 332 Abs 2 Satz 1 gilt auch § 112: was über die ordentliche Verwaltung hinausgeht, bedarf der Zustimmung. -/
  | mit112
  deriving DecidableEq, Repr

/-- **§ 343 Abs 1 und 2 (eine Lesart):** Ist der Zwangsverwalter zur Handlung befugt? ‚kraft seiner Bestellung‘ (Tatsache): `folgeWenn` aus `gewoehnlich343`. In der Lesart mit § 112 rechnet `Zwangsverwalter106.vornahme109` mit derselben Wertung, der Bedürftigkeit der Zustimmung (Wertung, etwa `Zwangsverwalter106.beduerftig112`) und der Zustimmung (Tatsache). Ohne Bestellung sagt § 343 nichts.
    * @key p343/abs1
    * @key p343/abs2/satz1
    * @key p343/abs2/z1
    * @key p343/abs2/z2 -/
def befugnisNach343 (l : Lesart343) (bestellt : Bool) (h : Handlung343) (beduerftig : Wertung) (zugestimmt : Bool) : Ausgang :=
  if !bestellt then .nichtGeregelt
  else match l with
    | .nur343 => folgeWenn (gewoehnlich343 h)
    | .mit112 => Zwangsverwalter106.vornahme109 (gewoehnlich343 h) false beduerftig zugestimmt

/-- **§ 343 Abs 1 und 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p343/abs1 -/
def befugnis343 (bestellt : Bool) (h : Handlung343) (beduerftig : Wertung) (zugestimmt : Bool) : Ausgang :=
  beide5b (befugnisNach343 .nur343 bestellt h beduerftig zugestimmt) (befugnisNach343 .mit112 bestellt h beduerftig zugestimmt)

/-! ## Löhne und frühere Forderungen (§ 344) -/

/-- **§ 344 Abs 1 (Zeitraum):** Ist der Betrag ‚während der Verwaltung fällig‘ oder ‚aus dem letzten Jahr vor deren Bekanntmachung in der Ediktsdatei rückständig‘? Gezählt wie § 120 Abs 2 Z 3 mit `Verwalter79.innerhalb80b` (Jahrestag `offen`), aber ab der Bekanntmachung statt ab der Bewilligung; fällig nach dem Ende der Verwaltung (`none`: nicht beendet) `nein`. Der Beginn der Verwaltung ist der Tag der Bekanntmachung (Annahme, § 342 Abs 1 ‚zugleich‘).
    * @key p344/abs1 -/
def zeitraum344 (bekanntmachung : KalenderTag) (ende : Option KalenderTag) (faellig : KalenderTag) : Wertung :=
  match ende with
  | some x => if x.val.toTag < faellig.val.toTag then .nein else Verwalter79.innerhalb80b 1 faellig bekanntmachung
  | none => Verwalter79.innerhalb80b 1 faellig bekanntmachung

/-- Ein Betrag nach § 344 Abs 1. -/
inductive Bezug344 where
  /-- Lohn. -/
  | lohn
  /-- Anderes Arbeitseinkommen. -/
  | arbeitseinkommen
  /-- Etwas anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 344 Abs 1:** Hat der Zwangsverwalter den Betrag ohne weiteres Verfahren aus den Erträgnissen zu berichtigen (Pflicht)? Bei der Zwangsverwaltung eines Unternehmens (Tatsache), für eine beim Betrieb verwendete Person (Tatsache) und Lohn oder anderes Arbeitseinkommen: `folgeWenn` aus `zeitraum344`. Sonst sagt Abs 1 nichts.
    * @key p344/abs1 -/
def berichtigung344 (zwangsverwaltungUnternehmen verwendet : Bool) (b : Bezug344) (bekanntmachung : KalenderTag)
    (ende : Option KalenderTag) (faellig : KalenderTag) : Ausgang :=
  if zwangsverwaltungUnternehmen && verwendet && b ≠ .sonstiges then folgeWenn (zeitraum344 bekanntmachung ende faellig)
  else .nichtGeregelt

/-- **§ 344 Abs 2:** Kann der Zwangsverwalter die Forderung begleichen (Befugnis)? ‚Vor der Bekanntmachung in der Ediktsdatei fällig geworden‘ (am Tag selbst `offen`), das Rechtsgeschäft umfasst wiederkehrende Leistungen (Tatsache) und sie sind für den Betrieb geboten (Wertung): `folgeWenn`. Sonst sagt Abs 2 nichts.
    * @key p344/abs2 -/
def begleichung344 (bekanntmachung faellig : KalenderTag) (wiederkehrend : Bool) (geboten : Wertung) : Ausgang :=
  let vorher : Wertung :=
    if faellig.val.toTag < bekanntmachung.val.toTag then .ja
    else if faellig.val.toTag = bekanntmachung.val.toTag then .offen
    else .nein
  folgeWenn (Wertung.und vorher (Wertung.und (Wertung.ofBool wiederkehrend) geboten))

/-! ## Rekurs (§ 345) -/

/-- Eine Frage im Auftrag an den Drittschuldner (§ 345 Abs 1 Z 2). -/
inductive Frage345 where
  /-- Ein Punkt des § 301 Abs 1. -/
  | punkt (p : Punkt301)
  /-- Eine Frage, die § 301 Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Beschluss im Sinn des § 345. -/
inductive Beschluss345 where
  /-- Eine Anordnung bei der Pfändung (§ 294 Abs 1); Z 1 nennt das Verfügungsverbot. -/
  | pfaendung (a : Anordnung294)
  /-- Z 2: Auftrag an den Drittschuldner zur Erklärung (§§ 301, 328 Abs 5); die gestellten Fragen und ob ein Verwalter bestellt ist (§ 301 Abs 1 Z 6). -/
  | erklaerung (fragen : List Frage345) (verwalter : Bool)
  /-- Z 3: Auftrag an den Gläubiger zur Sicherheitsleistung (§§ 306, 323 Abs 2). -/
  | sicherheit
  /-- Z 4: Bestellung eines Kurators zur Einziehung (§§ 310, 314, 322). -/
  | kurator
  /-- Z 5: Anmerkung und Verlautbarung einer bewilligten Zwangsverwaltung. -/
  | anmerkungZwangsverwaltung
  /-- Abs 2: Anordnung der Verwahrung oder Ernennung eines Verwahrers. -/
  | verwahrung
  /-- Ein anderer Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- Worauf ‚§ 259 Abs. 2 letzter Satz‘ in § 345 Abs 2 verweist (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart345 where
  /-- Auf den letzten Satz der geltenden Fassung: Abs 2 Satz 3 (Vollzug nur bei bereitgestellten Transportmitteln); einen Rekursausschluss enthält er nicht. -/
  | woertlich
  /-- Auf den Rekursausschluss (§ 259 Abs 2 Satz 2): Er kam mit BGBl. I Nr. 86/2021 als Satz 2 in § 259 Abs 2, zugleich mit dem Verweis des § 345 Abs 2, der davor § 289 nannte; § 345 handelt vom Rekurs. -/
  | rekursausschluss
  deriving DecidableEq, Repr

/-- **§ 345 Abs 1 Satz 1, Z 1 bis 5 und Abs 2 (eine Lesart):** Ist der Beschluss unanfechtbar (‚Ein Rekurs ist unstatthaft‘)? Z 1: das Verfügungsverbot an den Verpflichteten, nicht das Zahlungsverbot an den Drittschuldner; Z 2: der Auftrag zur Erklärung, wenn er nur Punkte des § 301 Abs 1 enthält, die dem Drittschuldner aufgetragen werden dürfen (`Drittschuldnererklaerung300a.inhalt301`; maßgebend ist der Inhalt); Z 3 bis 5: `ja`; Abs 2 nach der Lesart; andere Beschlüsse `nein`.
    * @key p345/abs1/satz1
    * @key p345/abs1/z1
    * @key p345/abs1/z2
    * @key p345/abs1/z3
    * @key p345/abs1/z4
    * @key p345/abs1/z5
    * @key p345/abs2 -/
def unanfechtbarNach345 (l : Lesart345) : Beschluss345 → Wertung
  | .pfaendung a => Wertung.ofBool (a = .verfuegungsverbot)
  | .erklaerung fs v => Wertung.ofBool (fs.all fun f => match f with
      | .punkt p => inhalt301 v p == .besteht
      | .andere => false)
  | .sicherheit => .ja
  | .kurator => .ja
  | .anmerkungZwangsverwaltung => .ja
  | .verwahrung => Wertung.ofBool (l = .rekursausschluss)
  | .anderer => .nein

/-- **§ 345 mit § 65 Abs 1 (eine Lesart, je Sicht):** Ist der Rekurs zulässig? `Rekurs65.rekurs65` mit der Unanfechtbarkeit nach `unanfechtbarNach345`, ohne versagtes abgesondertes Rechtsmittel, mit Beschwer und Rechtsschutzinteresse (Wertungen).
    * @key p345/abs1/satz1
    * @key p345/abs2 -/
def rekursNach345 (l : Lesart345) (s : Sicht5b) (b : Beschluss345) (beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  Rekurs65.rekurs65 s (unanfechtbarNach345 l b) .nein beschwer rechtsschutzinteresse

/-- **§ 345 mit § 65 Abs 1 (beide Lesarten, je Sicht):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p345/abs1/satz1
    * @key p345/abs2 -/
def rekurs345 (s : Sicht5b) (b : Beschluss345) (beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  beide5b (rekursNach345 .woertlich s b beschwer rechtsschutzinteresse) (rekursNach345 .rekursausschluss s b beschwer rechtsschutzinteresse)

/-- **§ 345 Abs 2 mit § 259 Abs 2 Satz 3 (eine Lesart):** Wird die angeordnete Verwahrung vollzogen? In der wörtlichen Lesart: Müssen die Gegenstände durch Transportmittel zum Verwahrer gebracht werden (Tatsache), ‚nur‘, wenn der betreibende Gläubiger sie bereitstellt (notwendige Bedingung); sonst sagt der Verweis nichts. In der Lesart des Rekursausschlusses sagt er über den Vollzug nichts.
    * @key p345/abs2 -/
def vollzugNach345 (l : Lesart345) (transportNoetig transportBereit : Bool) : Ausgang :=
  if l = .woertlich && transportNoetig then notwendigeBedingung (Wertung.ofBool transportBereit) else .nichtGeregelt

/-- **§ 345 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p345/abs2 -/
def vollzug345 (transportNoetig transportBereit : Bool) : Ausgang :=
  beide5b (vollzugNach345 .woertlich transportNoetig transportBereit) (vollzugNach345 .rekursausschluss transportNoetig transportBereit)

/-! ## Sätze -/

/-- **§ 341 Abs 1 (für alle Arten):** Jede Verwertung eines Unternehmens außer Zwangsverwaltung und Verpachtung ist ausgeschlossen, auch mit Genehmigung; Zwangsverwaltung und Verpachtung sind ohne Genehmigung ausgeschlossen (§ 331 Abs 2 Z 1 und 3), mit ihr nicht geregelt. -/
theorem zulaessig341_nur (a : Verwertungsart331) (g : Bool) :
    (a ≠ .zwangsverwaltung → a ≠ .verpachtung → zulaessig341 a g = .ausgeschlossen) ∧
    zulaessig341 .zwangsverwaltung false = .ausgeschlossen ∧ zulaessig341 .verpachtung false = .ausgeschlossen ∧
    zulaessig341 .zwangsverwaltung true = .nichtGeregelt ∧ zulaessig341 .verpachtung true = .nichtGeregelt := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro h1 h2; cases a <;> cases g <;> simp_all <;> decide

/-- **§ 341 Abs 1 und § 331 Abs 1 (für alle Arten und Gegenstände):** `art341` weicht von `Vermoegensrecht326.art331` nur beim Unternehmen ab, und dort nur durch einen Ausschluss; Zwangsverwaltung und Verpachtung bleiben wie in § 331 Abs 1. -/
theorem art341_verfeinert (a : Verwertungsart331) (g : Gegenstand331) :
    (g ≠ .unternehmen → art341 a g = art331 a g) ∧
    (art341 a g = art331 a g ∨ art341 a g = .ausgeschlossen) ∧
    art341 .zwangsverwaltung .unternehmen = art331 .zwangsverwaltung .unternehmen ∧
    art341 .verpachtung .unternehmen = art331 .verpachtung .unternehmen ∧
    art331 .verkauf .sonstiges = .besteht ∧ art341 .verkauf .unternehmen = .ausgeschlossen := by
  cases a <;> cases g <;> decide

/-- **§ 341 Abs 1 und § 331 Abs 1 (Übereinstimmung, für alle Eingaben):** Wo `Vermoegensrecht326.art331` antwortet (nicht ‚nicht geregelt‘), antwortet `art341` gleich. `art331` schweigt genau dort, wo § 341 Abs 1 entscheidet (`Vermoegensrecht326.vorbehalt341`: Unternehmen, weder Zwangsverwaltung noch Verpachtung), und dort gibt `art341` `ausgeschlossen`. -/
theorem art341_wie331 (a : Verwertungsart331) (g : Gegenstand331) :
    (art331 a g ≠ .nichtGeregelt → art341 a g = art331 a g) ∧
    (Vermoegensrecht326.vorbehalt341 a g = true ↔ (g = .unternehmen ∧ verwertung341 a = .ausgeschlossen)) ∧
    (Vermoegensrecht326.vorbehalt341 a g = true → art341 a g = .ausgeschlossen) := by
  cases a <;> cases g <;> decide

/-- **§ 341 Abs 2 und 3 (Beispiele, Rollen):** Verfügungsverbot zugestellt am 2. 11. 2026. Eine Veräußerung von Sachen des Unternehmens am 3. 11. ist dem betreibenden Gläubiger gegenüber unwirksam, einem anderen Gläubiger oder dem Erwerber gegenüber sagt Abs 3 nichts; am 1. 11. (vor der Pfändung) nichts. Eine andere Verfügung nach der Wertung, ob das Verbot sie erfasst. -/
theorem unwirksam341_beispiele :
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) .verfuegungSachen .betreibenderGlaeubiger = .besteht ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 2) .einstellen .betreibenderGlaeubiger = .besteht ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) .verfuegungSachen .andererGlaeubiger = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) .verfuegungSachen .anderer = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 1) .verfuegungSachen .betreibenderGlaeubiger = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten none) (kt 2026 11 3) .veraeusserung .betreibenderGlaeubiger = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) (.andere .nein) .betreibenderGlaeubiger = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) (.andere .offen) .betreibenderGlaeubiger = .offen ∧
    erfasst341 .veraeusserung = .ja ∧ erfasst341 .verpachtung = .ja ∧ erfasst341 .gegenstandAendern = .ja ∧
    erfasst341 .belastung = .ja := by decide +kernel

/-- **§ 341 Abs 3 und § 329 Abs 3 (für alle Eingaben):** Gegenüber dem betreibenden Gläubiger rechnet § 341 Abs 3 für jede vom Verbot erfasste Verfügung genau wie `Vermoegensrecht326.unwirksam329` für eine Rechtshandlung, die das gepfändete Recht betrifft. -/
theorem unwirksam341_wie329 (r : Recht328) (t : KalenderTag) (v : Verfuegung341) (h : erfasst341 v = .ja) :
    unwirksam341 r t v .betreibenderGlaeubiger = unwirksam329 true (gepfaendet328 r t) := by
  simp only [unwirksam341, h, unwirksam329]
  cases gepfaendet328 r t <;> rfl

/-- **§ 341 Abs 3 gegen § 138 Abs 2 (Beispiel):** Eine Verfügung, die zur ordentlichen Verwaltung gehört, ist bei der Zwangsversteigerung einer Liegenschaft nicht unwirksam (`Versteigerung133.unwirksam138`, nicht geregelt); beim Unternehmen ist sie dem betreibenden Gläubiger gegenüber unwirksam, wenn das Verbot sie erfasst. Gegenüber dem Ersteher macht § 138 Abs 2 eine außerordentliche Verfügung unwirksam, § 341 Abs 3 schützt nur den betreibenden Gläubiger. -/
theorem unwirksam341_gegen138 :
    Versteigerung133.unwirksam138 ⟨.liegenschaft, kt 2026 11 2, some (kt 2026 11 3), some 10⟩ 20 .glaeubiger true .ja false = .nichtGeregelt ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) .verfuegungSachen .betreibenderGlaeubiger = .besteht ∧
    Versteigerung133.unwirksam138 ⟨.liegenschaft, kt 2026 11 2, some (kt 2026 11 3), some 10⟩ 20 .ersteher true .nein false = .besteht ∧
    unwirksam341 (.ohneDritten (some (kt 2026 11 2))) (kt 2026 11 3) .verfuegungSachen .anderer = .nichtGeregelt := by decide +kernel

/-- **§ 342 Abs 1 und 2 (Beispiele):** Bekanntmachung in der Ediktsdatei, nicht in Zeitungen; Angaben nach Abs 1; Eintragung von Zwangsverwaltung, Zwangsverwalter, Unternehmen und Exekutionsmittel im Firmenbuch, nur bei eingetragenem Verpflichteten. -/
theorem bekanntmachung342_beispiele :
    bekanntmachung342 true .ediktsdatei = .besteht ∧ bekanntmachung342 true .zeitung = .nichtGeregelt ∧
    bekanntmachung342 false .ediktsdatei = .nichtGeregelt ∧
    angabe342 .zwangsverwalter = .besteht ∧ angabe342 .unternehmen = .besteht ∧ angabe342 .exekutionsmittel = .besteht ∧
    angabe342 .zwangsverwaltung = .nichtGeregelt ∧ angabe342 .sonstiges = .nichtGeregelt ∧
    firmenbuch342 true .zwangsverwaltung = .besteht ∧ firmenbuch342 true .zwangsverwalter = .besteht ∧
    firmenbuch342 true .unternehmen = .besteht ∧ firmenbuch342 true .exekutionsmittel = .besteht ∧
    firmenbuch342 true .sonstiges = .nichtGeregelt ∧ firmenbuch342 false .zwangsverwaltung = .nichtGeregelt := by decide

/-- **§ 342 Abs 3 (Randtag, Lesarten, Rolle eines anderen Gläubigers):** Bekanntmachung am 9. 12. 2026. Antrag eines anderen Gläubigers auf Exekution in eine Maschine des Unternehmens am 8. 12., bewilligt am 10. 12.: nach der Lesart des Antrags zulässig, nach der der Bewilligung nicht (offen). Antrag am 10. 12.: ausgeschlossen; am 9. 12. bewilligt am 9. 12.: offen; beide vor dem 9. 12.: nichts. Sind die Verfahren eingestellt, das Objekt kein einzelnes Vermögensobjekt oder keine Bekanntmachung: nichts. Bewilligung vor dem Antrag: unmöglich. -/
theorem sperre342_beispiele :
    sperreNach342 .antrag (some (kt 2026 12 9)) (kt 2026 12 8) (kt 2026 12 10) false [] true = some .nichtGeregelt ∧
    sperreNach342 .bewilligung (some (kt 2026 12 9)) (kt 2026 12 8) (kt 2026 12 10) false [] true = some .ausgeschlossen ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 8) (kt 2026 12 10) false [] true = some .offen ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 10) (kt 2026 12 11) false [] true = some .ausgeschlossen ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 9) (kt 2026 12 9) false [] true = some .offen ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 7) (kt 2026 12 8) false [] true = some .nichtGeregelt ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 10) (kt 2026 12 11) true [true] true = some .nichtGeregelt ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 10) (kt 2026 12 11) true [false] true = some .ausgeschlossen ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 10) (kt 2026 12 11) false [] false = some .nichtGeregelt ∧
    sperre342 none (kt 2026 12 10) (kt 2026 12 11) false [] true = some .nichtGeregelt ∧
    sperre342 (some (kt 2026 12 9)) (kt 2026 12 11) (kt 2026 12 10) false [] true = none := by decide +kernel

/-- **§ 342 Abs 3 und § 71a Abs 2a (für alle Eingaben):** Sind die Daten der Zwangsverwaltung nach § 71a Abs 2a zu löschen, sperrt § 342 Abs 3 keine Einzelexekution mehr. -/
theorem sperre342_endet71a (l : Lesart342) (b : Option KalenderTag) (a w : KalenderTag) (h : Bool) (bs : List Bool) (e : Bool)
    (hl : Ediktsdatei71.zwangsverwaltung71a h bs = .besteht) (hw : a.val.toTag ≤ w.val.toTag) :
    sperreNach342 l b a w h bs e = some .nichtGeregelt := by
  have hw' : ¬ w.val.toTag < a.val.toTag := by omega
  cases b <;> simp [sperreNach342, anhaengig342, hl, hw']

/-- **§ 343 Abs 1 und 2 (Beispiele, Lesarten):** Widerruf der Prokura und Empfang von Wertsendungen kraft Bestellung; ein ungewöhnliches Geschäft regelt § 343 nicht. Bedarf ein gewöhnliches Geschäft der Zustimmung nach § 112 und fehlt sie, weichen die Lesarten ab (offen). -/
theorem befugnis343_beispiele :
    befugnis343 true .widerrufProkura .nein false = .besteht ∧ befugnis343 true .widerrufHandlungsvollmacht .nein false = .besteht ∧
    befugnis343 true .wertsendungen .nein false = .besteht ∧
    befugnis343 true (.geschaeft .ja) .nein false = .besteht ∧ befugnis343 true (.geschaeft .nein) .nein false = .nichtGeregelt ∧
    befugnisNach343 .mit112 true (.geschaeft .ja) .ja false = .ausgeschlossen ∧
    befugnis343 true (.geschaeft .ja) .ja false = .offen ∧ befugnis343 true (.geschaeft .ja) .ja true = .besteht ∧
    befugnis343 false .widerrufProkura .nein false = .nichtGeregelt := by decide

/-- **§ 343 und § 109 Abs 2 Satz 2 mit § 112 (für alle Eingaben):** Bedarf die Handlung keiner Zustimmung nach § 112 oder ist sie erteilt, rechnen beide Lesarten gleich. -/
theorem befugnis343_wie109 (b : Bool) (h : Handlung343) (z : Bool) (w : Wertung) (hw : w = .nein ∨ z = true) :
    befugnisNach343 .mit112 b h w z = befugnisNach343 .nur343 b h w z := by
  rcases hw with hw | hw
  · subst hw; cases b <;> cases z <;> cases h <;> simp [befugnisNach343, Zwangsverwalter106.vornahme109, gewoehnlich343]
  · subst hw; cases b <;> cases w <;> cases h <;> simp [befugnisNach343, Zwangsverwalter106.vornahme109, gewoehnlich343]

/-- **§ 344 Abs 1 und § 120 Abs 2 Z 3 (für alle Tage):** Der Zeitraum des § 344 Abs 1 ist derselbe wie der des § 120 Abs 2 Z 3 mit einem Jahr, wenn man die Bewilligung durch die Bekanntmachung ersetzt. -/
theorem zeitraum344_wie120 (ein : Zwangsverwaltung97.Einleitung97) (e : Option KalenderTag) (f : KalenderTag) :
    zeitraum344 ein.bewilligung e f = Ertraege113.zeitraum120 ein e 1 f := by
  cases e <;> rfl

/-- **§ 344 Abs 1 gegen § 120 Abs 2 Z 3 (Beispiel):** Bewilligung am 1. 12. 2026, Bekanntmachung am 10. 12. 2026. Ein Lohn, fällig am 5. 12. 2025, liegt im letzten Jahr vor der Bewilligung (§ 120), aber nicht im letzten Jahr vor der Bekanntmachung (§ 344). -/
theorem zeitraum344_gegen120 :
    Ertraege113.zeitraum120 ⟨.liegenschaft, kt 2026 12 1, none, none⟩ none 1 (kt 2025 12 5) = .ja ∧
    zeitraum344 (kt 2026 12 10) none (kt 2025 12 5) = .nein := by decide +kernel

/-- **§ 344 (Randtag, Rollen):** Bekanntmachung am 10. 12. 2026. Lohn eines beim Betrieb Verwendeten, fällig am 11. 12. 2025: zu berichtigen; am 10. 12. 2025: offen; am 9. 12. 2025: nicht nach Abs 1, aber begleichbar nach Abs 2, wenn das Arbeitsverhältnis wiederkehrende, für den Betrieb gebotene Leistungen umfasst. Nach dem Ende der Verwaltung fällig: nichts. Eine Person, die nicht beim Betrieb verwendet wird, oder ein anderer Betrag: nichts. -/
theorem berichtigung344_beispiele :
    berichtigung344 true true .lohn (kt 2026 12 10) none (kt 2025 12 11) = .besteht ∧
    berichtigung344 true true .lohn (kt 2026 12 10) none (kt 2025 12 10) = .offen ∧
    berichtigung344 true true .arbeitseinkommen (kt 2026 12 10) none (kt 2025 12 9) = .nichtGeregelt ∧
    begleichung344 (kt 2026 12 10) (kt 2025 12 9) true .ja = .besteht ∧
    begleichung344 (kt 2026 12 10) (kt 2025 12 9) false .ja = .nichtGeregelt ∧
    begleichung344 (kt 2026 12 10) (kt 2025 12 9) true .nein = .nichtGeregelt ∧
    begleichung344 (kt 2026 12 10) (kt 2026 12 10) true .ja = .offen ∧
    begleichung344 (kt 2026 12 10) (kt 2026 12 11) true .ja = .nichtGeregelt ∧
    berichtigung344 true true .lohn (kt 2026 12 10) none (kt 2027 1 31) = .besteht ∧
    berichtigung344 true true .lohn (kt 2026 12 10) (some (kt 2027 1 30)) (kt 2027 1 31) = .nichtGeregelt ∧
    berichtigung344 true false .lohn (kt 2026 12 10) none (kt 2027 1 31) = .nichtGeregelt ∧
    berichtigung344 true true .sonstiges (kt 2026 12 10) none (kt 2027 1 31) = .nichtGeregelt ∧
    berichtigung344 false true .lohn (kt 2026 12 10) none (kt 2027 1 31) = .nichtGeregelt := by decide +kernel

/-- **§ 345 Abs 1 Z 1 und § 294 Abs 4 (für alle Lesarten):** Das Zahlungsverbot an den Drittschuldner ist nach § 345 nie unanfechtbar; der Rekurs des Drittschuldners nach § 294 Abs 4 (`Pfaendung294.behelf294`) bleibt. Unanfechtbar ist nur das Verfügungsverbot an den Verpflichteten. -/
theorem rekurs345_wie294 (l : Lesart345) :
    unanfechtbarNach345 l (.pfaendung .zahlungsverbot) = .nein ∧ Pfaendung294.behelf294 true .rekurs = .besteht ∧
    unanfechtbarNach345 l (.pfaendung .verfuegungsverbot) = .ja := by
  cases l <;> decide

/-- **§ 345 Abs 1 Z 2 und § 301 Abs 1 (für alle Punkte):** Ein Auftrag mit einem Punkt, den § 301 Abs 1 dem Drittschuldner aufzutragen erlaubt, ist unanfechtbar; enthält er eine andere Frage, nicht (OGH RS0004001, RS0003997). -/
theorem erklaerung345_wie301 (l : Lesart345) (p : Punkt301) (v : Bool) (h : inhalt301 v p = .besteht) :
    unanfechtbarNach345 l (.erklaerung [.punkt p] v) = .ja ∧ unanfechtbarNach345 l (.erklaerung [.punkt p, .andere] v) = .nein := by
  simp [unanfechtbarNach345, h]
  exact ⟨rfl, rfl⟩

/-- **§ 345 Abs 2 und § 259 Abs 2 Satz 2 (für alle Sichten und Wertungen):** In der Lesart des Rekursausschlusses rechnet der Rekurs gegen die Anordnung der Verwahrung genau wie `Verwahrung258.rekurs259` gegen die Bewilligung der Verwahrung. -/
theorem rekurs345_wie259 (s : Sicht5b) (b r : Wertung) :
    rekursNach345 .rekursausschluss s .verwahrung b r = Verwahrung258.rekurs259 s true b r := by
  rfl

/-- **§ 345 (Beispiele, Lesarten, Rollen):** Gegen Sicherheitsleistung, Kurator und Anmerkung kein Rekurs; der Drittschuldner kann den Auftrag mit dem Punkt der Z 6 ohne Verwalter und einen Auftrag mit einer fremden Frage bekämpfen; gegen die Anordnung der Verwahrung weichen die Lesarten ab, ebenso beim Vollzug mit Transport. -/
theorem rekurs345_beispiele :
    rekurs345 .wortlaut .sicherheit .ja .ja = .ausgeschlossen ∧ rekurs345 .wortlaut .kurator .ja .ja = .ausgeschlossen ∧
    rekurs345 .wortlaut .anmerkungZwangsverwaltung .ja .ja = .ausgeschlossen ∧
    rekurs345 .wortlaut (.erklaerung [.punkt .z1, .punkt .z4] false) .ja .ja = .ausgeschlossen ∧
    rekurs345 .wortlaut (.erklaerung [.punkt .z6] false) .ja .ja = .besteht ∧
    rekurs345 .wortlaut (.erklaerung [.punkt .z6] true) .ja .ja = .ausgeschlossen ∧
    rekurs345 .wortlaut (.erklaerung [.punkt .z1, .andere] false) .ja .ja = .besteht ∧
    rekurs345 .wortlaut (.pfaendung .zahlungsverbot) .ja .ja = .besteht ∧
    rekurs345 .wortlaut (.pfaendung .verfuegungsverbot) .ja .ja = .ausgeschlossen ∧
    rekurs345 .wortlaut .anderer .ja .ja = .besteht ∧
    rekurs345 .wortlaut .verwahrung .ja .ja = .offen ∧
    rekursNach345 .woertlich .wortlaut .verwahrung .ja .ja = .besteht ∧
    vollzug345 true false = .offen ∧ vollzugNach345 .woertlich true false = .ausgeschlossen ∧
    vollzug345 true true = .nichtGeregelt ∧ vollzug345 false false = .nichtGeregelt := by decide

end AustrianLawLean.EO.Unternehmen341
