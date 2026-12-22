import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.Verwandtschaft
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.EO.Zustaendigkeit5b

/-!
# Anfechtung: Rechtshandlung, Wirkung, Rechtsnachfolger, nahe Angehörige (§ 438 EO)

Die gemeinsamen Bausteine der §§ 438 bis 453: was eine anfechtbare Rechtshandlung ist (auch eine Unterlassung), wann die Anfechtung befriedigungstauglich ist, die relative Wirkung, die nach § 438 Satz 2 anzuwendenden §§ 36, 38 und 42 IO (hier nur gerechnet, soweit die EO sie anwendbar macht) und die nahen Angehörigen des § 32 IO als rechnende Funktion (mit § 43 EPG für eingetragene Partner). Außerdem der Typ der Kenntnis (`Kenntnis439`), den die §§ 439 und 447 brauchen. Seit BGBl. I Nr. 86/2021 (in Kraft seit 1. 7. 2021) steht die Anfechtung in der EO; davor die AnfO.

**Übergangsrecht (§ 502 Abs 8 EO, `NOR40237142`):** Die §§ 438 ff gelten nur für Rechtshandlungen nach dem 30. Juni 2021. Für frühere Handlungen gilt weiter das alte Recht (AnfO, Folgerung aus dem Umkehrschluss; nicht modelliert), auch wenn erst heute angefochten wird. `voraussetzungen438` prüft das mit `nachStichtag502` und ergibt sonst ‚nicht geregelt‘. **Annahme für alle übrigen Funktionen dieses Moduls** (Rechtshandlung, Tauglichkeit, Wirkung, Rechtsnachfolger, Aufrechnung, nahe Angehörige): Die Rechtshandlung liegt nach dem 30. Juni 2021.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 438 (`NOR40233968`).

Verweisziele außerhalb der Fassung: IO (Gesetzesnummer `10001736`) § 32 (`NOR40236904`), § 36 (`NOR40236908`), § 38 (`NOR40236910`), § 42 (`NOR40236914`); EPG (Gesetzesnummer `20006586`) § 43 (`NOR40233249`). Übergangsrecht: § 502 Abs 8 EO (`NOR40237142`; nur dieser Absatz). Frühere Anfechtungsordnung (außer Kraft seit 30. 6. 2021): §§ 1, 4, 7, 11, 16 (`NOR12023207`, `NOR40073685`, `NOR12023213`, `NOR12023217`, `NOR12023222`).

Zitate:
* **§ 438 EO:**
  * § 438 Satz 1: „Rechtshandlungen, die das Vermögen eines Schuldners betreffen, können außerhalb des Insolvenzverfahrens nach den folgenden Bestimmungen zum Zweck der Befriedigung eines Gläubigers angefochten und diesem gegenüber als unwirksam erklärt werden.“
  * § 438 Satz 2: „§§ 36, 38 und 42 IO sind anzuwenden.“
* **Übergangsrecht:**
  * § 502 Abs 8 EO: „Die Bestimmungen des Fünften Teils (Anfechtung) sind auf Rechtshandlungen nach dem 30. Juni 2021 anzuwenden.“
* **IO (Verweisziele):**
  * § 32 Abs 1 Satz 1: „Als nahe Angehörige sind der Ehegatte und Personen anzusehen, die mit dem Schuldner oder dessen Ehegatten in gerader Linie oder bis zum vierten Grad der Seitenlinie verwandt oder verschwägert sind, ferner Wahl- und Pflegekinder sowie Personen, die mit dem Schuldner in außerehelicher Gemeinschaft leben.“
  * § 32 Abs 1 Satz 2: „Außereheliche Verwandtschaft ist der ehelichen gleichzustellen.“
  * § 32 Abs 2 Schlussteil Satz 2: „Das Gleiche gilt für solche Personen, auf die dies im letzten Jahr vor der Eröffnung des Insolvenzverfahrens zugetroffen hat, sowie für die in Abs. 1 aufgezählten nahen Angehörigen aller dieser Personen.“
  * § 36 Satz 1: „Als Rechtshandlungen sind auch Unterlassungen des Schuldners anzusehen, durch die er ein Recht verliert oder durch die gegen ihn vermögensrechtliche Ansprüche begründet, erhalten oder gesichert werden.“
  * § 36 Satz 2: „Das gleiche gilt für die Unterlassung der Antretung einer Erbschaft.“
  * § 38 Abs 1: „Die gegen den Erblasser begründete Anfechtung ist auch gegen den Erben zulässig.“
  * § 38 Abs 2 Satz 1: „Gegen einen anderen Rechtsnachfolger oder Rechtsnehmer ist die gegen seinen Rechtsvorgänger begründete Anfechtung nur zulässig:“
  * § 38 Abs 2 Z 3: „wenn er ein naher Angehöriger des Schuldners ist, es sei denn, daß ihm zur Zeit seines Erwerbes die Umstände, die das Anfechtungsrecht gegen seinen Vorgänger begründen, weder bekannt waren noch bekannt sein mußten.“
  * § 42: „Gegen den Anfechtungsanspruch kann eine Forderung an den Schuldner nicht aufgerechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage „EO §438“ (Justiz, 22. Dezember 2026): 11 Treffer, die ersten zehn gelesen. Abfragen zu den früheren Bestimmungen der AnfO (heutige Fundstellen: § 1 → § 438, §§ 4, 7, 11, 16 → § 32, § 36, § 38, § 42 IO), jeweils Justiz: § 1 (49 Treffer, die ersten zehn gelesen), § 4 (1 Treffer), § 7 (6 Treffer), § 11 (4 Treffer), § 16 (1 Treffer). Zur Beweislast außerdem zwei Sätze aus der Abfrage zu § 2 AnfO (84 Treffer, erste zehn gelesen, sonst in `Anfechtungsgruende439`). VwGH und VfGH: nicht abgefragt.

Wortlautvergleich zur Fortgeltung: § 1 AnfO stimmt mit § 438 Satz 1 überein bis auf ‚außerhalb des Konkurses‘ (heute ‚außerhalb des Insolvenzverfahrens‘); § 7 AnfO mit § 36 IO; § 11 Abs 1 und 2 AnfO mit § 38 IO (Abs 3 steht heute in § 444 Abs 3 EO); § 16 AnfO nannte eine ‚Gegenforderung‘ statt einer ‚Forderung‘; § 4 AnfO stimmt in Abs 1 mit § 32 Abs 1 IO überein, Abs 2 stellte auf das letzte Jahr vor der anfechtbaren Rechtshandlung ab (Befund). Fassungsgeschichte vor dem letzten Wortlaut der AnfO nicht gelesen. Für Rechtshandlungen bis 30. Juni 2021 sind die Rechtssätze zur AnfO unmittelbar einschlägig, für spätere nur über diesen Vergleich.

* § 438, OGH **RS0050318** (`ECLI:AT:OGH0002:1973:RS0050318`, 1Ob144/73; 3Ob558/76; 3Ob584/84; 8Ob636/85; 8Ob523/87; 2Ob507/92; 1Ob617/93; 7Ob66/97z; 5Ob65/00w; 5Ob196/00k; 1Ob295/01s; 7Ob153/04g; 1Ob186/04s; 3Ob233/15h; 3Ob204/16w; 3Ob174/17k; 17Ob7/22m; 17Ob5/23v; 17Ob19/25f; 2026-02-25): »Ein Begehren, zwischen dem Anfechtungsgegner und dem Schuldner gesetzte Rechtshandlungen dem Kläger gegenüber als unwirksam zu erklären, ist verfehlt (JBl 1954,464). § 12 AnfO lässt keinen Raum für eine bloße Feststellungsklage; eine Klage; die nur den Ausspruch der Unwirksamkeit einer Rechtshandlung des Anfechtungsgegners begehrt, ist unzulässig und nicht geeignet, die im Gesetz vorgesehene Anfechtungsfrist zu wahren. Für die Geltendmachung der Anfechtung durch Klage, deren Inhaltserfordernisse § 12 AnfO umschreibt, ist bloß die Leistungsklage zulässig (vgl Bartsch - Pollak II, 569 Anmerkung 3 und 4 sowie 570 Anmerkung 7 zu § 12 AnfO, SZ 3/114, SZ 11/262, SZ 12/69).« Einordnung: Anfechtungsklage (§ 446), nicht dieses Modul; zur Klage nach der früheren Anfechtungsordnung (AnfO), §§ 1 und 12.
* § 438, OGH **RS0109822** (`ECLI:AT:OGH0002:1998:RS0109822`, 2Ob2145/96x; 7Ob153/04g; 17Ob19/25f; 2026-02-25): »Die Behauptung der Befriedigungsuntauglichkeit ist ein Teil der Behauptung des Fehlens einer Benachteiligung; da es sich hiebei um eine rechtsvernichtende Einrede handelt, treffen Behauptungslast und Beweislast in diesem Punkt den Anfechtungsgegner.« Einordnung: Beweislast zur Befriedigungstauglichkeit (`beweislast438`, Linie zu Lasten des Gegners); zu § 2 Z 3 AnfO.
* § 438, OGH **RS0120752** (`ECLI:AT:OGH0002:2006:RS0120752`, 3Ob217/05s; 3Ob16/06h; 6Ob18/07a; 6Ob235/08i; 6Ob136/09g; 3Ob177/10s; 3Ob166/11z; 6Ob228/17y; 17Ob19/25f; 2026-02-25): »Die dem Stifter gegenüber einer Privatstiftung zustehenden Gesamtrechte unterliegen ungeachtet der Bestimmung des § 3 Abs 3 PSG der Exekution nach §§ 331 ff EO, wenn er sich das Recht auf Widerruf vorbehielt und nach der Stiftungserklärung oder nach § 36 Abs 4 PSG zumindest zum Teil Letztbegünstigter ist, und/oder sich ein Änderungsrecht vorbehielt.« Einordnung: nicht einschlägig (Exekution gegen den Stifter einer Privatstiftung, §§ 331 ff EO alter Zählung).
* § 438, OGH **RS0050483** (`ECLI:AT:OGH0002:1983:RS0050483`, 3Ob684/82; 1Ob671/87; 1Ob627/95; 1Ob2178/96t; 7Ob2336/96x; 7Ob153/04g; 3Ob99/09v; 3Ob216/10a; 3Ob18/13p; 17Ob3/21x; 17Ob7/22m; 17Ob6/24t; 17Ob19/25f; 2026-02-25): »Grundsätzlich ist davon auszugehen, dass jede Erweiterung der Zugriffsmöglichkeit des Gläubigers auf Vermögensstücke des Schuldners vorerst als befriedigungstauglich anzusehen ist, was besonders dann gilt, wenn der Gläubiger nicht die sofortige Befriedigung, sondern zunächst nur eine Sicherung durch die Ermöglichung einer zwangsweisen Pfandrechtsbegründung anstrebt.« Einordnung: `tauglich438` (Erweiterung der Zugriffsmöglichkeit); zu § 1 AnfO, Wortlaut wie § 438 Satz 1.
* § 438, OGH **RS0050367** (`ECLI:AT:OGH0002:1954:RS0050367`, 3Ob824/54; 3Ob219/53; 1Ob98/54; 3Ob725/54; 5Ob155/65; 5Ob65/00w; 5Ob196/00k; 1Ob295/01s; 7Ob153/04g; 1Ob186/04s; 17Ob19/25f; 2026-02-25): »Die Unwirksamkeit der anfechtbaren Rechtshandlung gegenüber dem anfechtenden Gläubiger hat nur soweit Bedeutung, als sie die Voraussetzung für eine Leistung an den anfechtenden Gläubiger und damit eine Rückgängigmachung der eingetretenen Befriedigungsverletzung bildet. Sie ist daher immer nur als Voraussetzung oder Vorfrage der Leistungspflicht des Anfechtungsgegners von Bedeutung und gehört als solche nicht in den Urteilsspruch, sondern in die Urteilsgründe.« Einordnung: Urteilsspruch (§§ 446, 447), nicht dieses Modul; zur Relativität: die Unwirksamkeit ist Vorfrage der Leistung.
* § 438, OGH **RS0050591** (`ECLI:AT:OGH0002:1959:RS0050591`, 5Ob182/59; 3Ob433/51; 6Ob509/79; 7Ob765/79; 3Ob563/80; 7Ob628/82 (7Ob629/82); 3Ob684/82; 1Ob555/86; 2Ob662/86; 8Ob523/87; 4Ob548/88; 1Ob567/89; 2Ob518/90; 1Ob604/91; 3Ob10/92 (3Ob1006/92); 1Ob617/93; 1Ob627/95; 10Ob1586/95; 1Ob2178/96t; 6Ob2312/96k; 5Ob2403/96k; 7Ob225/98h; 4Ob39/99k; 6Ob167/99y; 7Ob261/00h; 1Ob10/01d; 7Ob153/04g; 2Ob95/05t; 3Ob51/10m; 3Ob216/10a; 3Ob18/13p; 17Ob6/21p; 17Ob3/21x; 17Ob13/21t; 17Ob7/22m; 17Ob17/23h; 17Ob6/24t; 17Ob19/25f; 2026-02-25): »Die Anfechtung muss geeignet sein, zumindest die teilweise Befriedigung des Gläubigers herbeizuführen oder doch zu erleichtern oder zu beschleunigen. Die Veräußerung von mit Pfandrechten überlasteten Sachen ist daher unanfechtbar.« Einordnung: `tauglich438` und `voraussetzungen438`: ohne Befriedigungstauglichkeit ausgeschlossen; zu § 1 AnfO.
* § 438, OGH **RS0114517** (`ECLI:AT:OGH0002:2000:RS0114517`, 5Ob254/00i; 3Ob24/08p; 2Ob53/07v; 3Ob239/09g; 3Ob240/09d; 3Ob244/09t; 3Ob1/10h; 3Ob90/11y; 3Ob234/11z; 3Ob83/12w; 17Ob24/23p; 17Ob19/25f; 2026-02-25): »Handelt ein gesetzlicher Stellvertreter für den Anfechtungsgegner, so ist die Kenntnis des gesetzlichen Vertreters maßgebend; bei Vertretung durch einen Kollisionskurator kommt es dementsprechend auf dessen Kenntnisstand an. Die Kenntnis des Vertreters ist dann nicht entscheidend, wenn auf Betreiben des Vaters für das Kind (Anfechtungsgegner) ein Kollisionskurator bestellt wird und dann der Vater an das Kind, vertreten durch den nichtsahnenden Kurator veräußert. Bereits die Planungstätigkeit und Vorbereitungstätigkeit des Vaters des Kindes, der ihm statt seiner einen gutgläubigen, als Werkzeug missbrauchten Vertreter beschaffte, ist dem Kind zuzurechnen. In diesem Sinne erlangte der Anfechtungsgegner Kenntnis von der Benachteiligungsabsicht des Schuldners.« Einordnung: Kenntnis bei Vertretung, in `Anfechtungsgruende439`.
* § 438, OGH **RS0118046** (`ECLI:AT:OGH0002:2003:RS0118046`, 6Ob106/03m; 3Ob217/05s; 3Ob16/06h; 3Ob169/07k; 6Ob235/08i; 6Ob240/10b (6Ob241/10z); 6Ob102/12m; 6Ob198/13f; 6Ob108/15y; 6Ob71/18m; 8Ob101/20s; 6Ob100/22g; 17Ob19/25f; 2026-02-25): »1. Das dem Stifter einer Privatstiftung vorbehaltene Widerrufsrecht ist kein höchstpersönliches Recht, sondern eine vermögensrechtliche Angelegenheit im Sinne des § 273 ABGB. Der Widerruf kann vom Sachwalter des Stifters erklärt werden und wird mit der gerichtlichen Genehmigung wirksam. 2. In der Stiftungserklärung enthaltene Regelungen über den Widerruf der Privatstiftung (§ 34 PSG) sind wie die korporativen Gesetzesbestimmungen einer Gesellschaft mit beschränkter Haftung objektiv auszulegen. Auf die subjektive Parteiabsicht kommt es nicht an.« Einordnung: nicht einschlägig (Widerrufsrecht des Stifters).
* § 438, OGH **RS0050510** (`ECLI:AT:OGH0002:1980:RS0050510`, 6Ob622/80; 3Ob684/82; 2Ob662/86; 1Ob671/87; 7Ob721/89; 6Ob695/90; 1Ob627/95; 10Ob1586/95; 7Ob2336/96x; 3Ob2178/96g; 7Ob360/98m; 7Ob153/04g; 6Ob103/05y; 3Ob129/12k; 17Ob3/21x; 17Ob2/24d; 17Ob19/25f; 2026-02-25): »Es obliegt dem Anfechtungsgegner, die Befriedigungsuntauglichkeit zu behaupten und zu beweisen. Dieser Behauptungslast und Beweislast genügt der Anfechtungsgegner nicht schon durch die bloße Behauptung einer vollen Belastung der Liegenschaft bis zu ihrem Wert und dem nicht näher ausgeführten Einwand der mangelnden Deckung, sondern erst durch eine Gegenüberstellung des voraussichtlichen Erlöses gegen die konkret berechneten Belastungen.« Einordnung: `beweislast438` (Gegner); zu § 1 AnfO.
* § 438, OGH **RS0050316** (`ECLI:AT:OGH0002:1978:RS0050316`, 7Ob738/77; 7Ob602/79; 7Ob628/82 (7Ob629/82); 3Ob584/84; 8Ob523/87; 7Ob647/87; 2Ob606/87; 2Ob518/90; 6Ob551/91; 3Ob2178/96g; 6Ob169/99t; 5Ob65/00w; 5Ob196/00k; 7Ob153/04g; 2Ob95/05t; 3Ob34/11p; 3Ob92/13w; 17Ob19/25f; 2026-02-25): »Anfechtungsgegner ist nicht der Schuldner, sondern derjenige, zu dessen Gunsten die anfechtbare Rechtshandlung gesetzt wurde und der aus dieser einen Vorteil erlangt hat.« Einordnung: Anfechtungsgegner (§§ 446, 447), nicht dieses Modul.
* § 1 AnfO, OGH **RS0050578** (`ECLI:AT:OGH0002:1979:RS0050578`, 7Ob765/79; 8Ob523/87; 1Ob671/87; 7Ob721/89; 1Ob2178/96t; 7Ob153/04g; 6Ob103/05y; 17Ob19/25f; 2026-02-25): »Die Befriedigungsuntauglichkeit ist vom Anfechtungsgegner zu beweisen.« Einordnung: `beweislast438` (Gegner).
* § 1 AnfO, OGH **RS0010809** (`ECLI:AT:OGH0002:1956:RS0010809`, 3Ob288/56; 3Ob353/58; 7Ob765/79; 17Ob10/25g; 2025-10-07): »Die Vereinbarung eines Belastungs- und Veräußerungsverbotes, sowie Ausgedings- und Wohnungsrechtes bilden u.a. einen Anfechtungstatbestand.« Einordnung: Gegenstandsbeispiel (Verbote, Ausgedinge, Wohnungsrechte als Anfechtungstatbestand), Quelle.
* § 1 AnfO, OGH **RS0064188** (`ECLI:AT:OGH0002:1980:RS0064188`, 7Ob513/80; 8Ob27/94; 3Ob103/97z; 10Ob99/02k; 2Ob53/07v; 17Ob2/22a; 17Ob6/24t; 2024-12-18): »Der Anfechtung unterliegen auch die in Erfüllung vertraglicher Verpflichtungen vorgenommenen Rechtshandlungen zB Unterfertigung verbücherungsfähiger Urkunden des Gemeinschuldners.« Einordnung: Erfüllungshandlungen sind anfechtbar, Quelle; kein eigener Satz.
* § 1 AnfO, OGH **RS0050539** (`ECLI:AT:OGH0002:1981:RS0050539`, 5Ob649/81; 7Ob795/81; 1Ob515/82; 10Ob99/02k; 2Ob177/06b; 17Ob17/23h; 2023-09-25): »Rechtshandlungen sind alle Handlungen, die rechtliche Wirkungen auslösen.« Einordnung: Begriff der Rechtshandlung; das Modell verlangt nur das Tun mit Vermögensbezug (`rechtshandlung438`), Quelle.
* § 2 AnfO, OGH **RS0050751** (`ECLI:AT:OGH0002:1991:RS0050751`, 1Ob604/91; 8Ob558/91; 8Ob580/91; 3Ob10/92 (3Ob1006/92); 8Ob1587/93; 8Ob27/94; 1Ob627/95; 10Ob1586/95; 1Ob2178/96t; 7Ob45/97m; 4Ob99/97f; 1Ob2297/96t; 4Ob39/99k; 6Ob169/99t; 6Ob167/99y; 6Ob235/99y; 5Ob65/00w; 2Ob265/00k; 7Ob261/00h; 1Ob10/01d; 6Ob73/02g; 1Ob138/02d; 10Ob99/02k; 3Ob118/02b; 3Ob68/02z; 6Ob52/04x; 3Ob127/08k; 3Ob116/08t; 3Ob99/09v; 3Ob129/12k; 3Ob79/12g; 17Ob2/24d; 17Ob19/25f; 2026-02-25): »Da sowohl die Befriedigungstauglichkeit als auch die Gläubigerbenachteiligung zum objektiven Tatbestand gehören, hat beide Voraussetzungen der Kläger zu behaupten und zu beweisen.« Einordnung: `beweislast438` (Kläger); in Widerstreit mit RS0050510.
* § 2 AnfO, OGH **RS0050667** (`ECLI:AT:OGH0002:1975:RS0050667`, 5Ob90/75; 5Ob605/80; 1Ob515/82; 4Ob581/82; 8Ob580/85; 2Ob662/86; 7Ob534/89; 7Ob616/89; 2Ob518/90; 3Ob530/94; 4Ob103/99x; 1Ob322/99f; 5Ob111/03i; 3Ob216/10a; 3Ob207/12f; 3Ob18/13p; 17Ob3/21x; 17Ob7/22m; 17Ob19/25f; 2026-02-25): »Benachteiligung des Gläubigers ist immer dann gegeben, wenn ohne das geschlossene Rechtsgeschäft bzw durch dessen Rückgängigmachung für den Gläubiger eine bessere Lage geschaffen wäre (EvBl 1966/285).« Einordnung: `benachteiligt438`: hinreichender Fall.
* § 4 AnfO, OGH **RS0050271** (`ECLI:AT:OGH0002:1981:RS0050271`, 5Ob649/81; 2Ob662/86; 1987-02-24): »Ob jemand naher Angehöriger des Gemeinschuldners ist, ist nach jenem Zeitpunkt zu beurteilen, in dem die angefochtene Rechtshandlung vorgenommen wurde (hier: Scheidungsvergleich).« Einordnung: `angehoeriger32`, `angehoerigerGebilde32`: maßgeblich ist der Zeitpunkt der Rechtshandlung.
* § 7 AnfO, OGH **RS0050282** (`ECLI:AT:OGH0002:1933:RS0050282`, 3Ob958/33; 3Ob233/15h; 2016-04-27): »Der Verzicht auf einen Pflichtteilsanspruch ist anfechtbar, auch wenn der Pflichtteil noch nicht gerichtlich geltend gemacht und daher kein Gegenstand der Exekution und auch nicht Konkursvermögen ist. Gegenforderungen des Anfechtungsgegners gegen die Pflichtteilsforderung können trotz § 16 AnfO dem anfechtenden Gläubiger entgegengesetzt werden.« Einordnung: `aufrechnung42` (Pflichtteilsfall); zu §§ 7 und 16 AnfO, § 16 heute § 42 IO.
* § 7 AnfO, OGH **RS0050747** (`ECLI:AT:OGH0002:1982:RS0050747`, 1Ob756/82; 8Ob699/88; 1Ob45/01a; 2001-09-25): »Exekutionshandlungen Dritter zur Durchsetzung fällig gewordener und laufend fällig werdender Unterhaltsansprüche durch Pfändung und Überweisung von Ansprüchen aus einem Arbeitsverhältnis des Unterhaltsschuldners können wegen in Kollusion mit diesem geschaffener und aufrechterhaltener Exekutionstitel mit dem Begehren auf Duldung der Befriedigung des klagenden Gläubigers aus künftig fällig werdenden Ansprüchen aus dem Arbeitsverhältnis vor den Forderungen der Beklagten angefochten werden. Kollusion liegt aber nur insoweit vor, als sich der Schuldner zu überhöhten Unterhaltsleistungen verpflichtete, für diese Mehrbeträge im Zusammenwirken mit den Beklagten Pfandrechte an seinem Arbeitseinkommen begründen ließ und zu Unrecht die Exekution zur Hereinbringung überhöhter Unterhaltsforderungen hinnahm und hinnimmt und nicht schon dann, wenn statt des geschuldeten Naturalunterhalts der Unterhalt in Geld festgesetzt wurde.« Einordnung: Anfechtung von Exekutionshandlungen Dritter bei Kollusion: Gegenstand einer konkreten Fallgestaltung, nicht modelliert.
* § 7 AnfO, OGH **RS0112953** (`ECLI:AT:OGH0002:1999:RS0112953`, 1Ob131/99t; 1999-11-23): »§ 7 zweiter Satz AnfO enthält keine Einschränkung dahin, dass die Erbsausschlagung nur dann anfechtbar ist, wenn es keine Ersatzerben gibt.« Einordnung: `rechtshandlung438` (Erbschaft): Ersatzerben sind kein Parameter, weil sie nichts ändern.
* § 7 AnfO, OGH **RS0083044** (`ECLI:AT:OGH0002:1995:RS0083044`, 8Ob1020/95; 8Ob1023/95; 1995-11-16): »Die Unterlassung des Antrages auf Konkurseröffnung durch den Gemeinschuldner kann unter die Bestimmung des § 36 KO bzw § 7 AnfO nicht subsumiert werden. Eine Anfechtung dieser Unterlassung ist daher nicht möglich.« Einordnung: `rechtshandlung438`, Sicht der Rechtsprechung (Konkursantrag); zu § 7 AnfO und § 36 KO.
* § 7 AnfO, OGH **RS0050284** (`ECLI:AT:OGH0002:1982:RS0050284`, 1Ob756/82; 1982-11-10): »Es kann jeder einzelne Unterlassungsakt angefochten werden. Eine Unterlassung wird so lange begangen, als man die unterlassene Handlung vornehmen könnte. Die Anfechtungsfrist ist daher gewahrt, wenn wenigstens der Schluß der in Betracht kommenden Zeit in die Anfechtungsfrist fällt.« Einordnung: `Zeitpunkt438` und `massgeblicherTag438` (letzter Tag, an dem die Handlung noch möglich war).
* § 7 AnfO, OGH **RS0050287** (`ECLI:AT:OGH0002:1954:RS0050287`, 3Ob725/54; 1954-10-27): »Auch die Unterlassung der Geltendmachung eines Pflichtteilsanspruches kann nach § 7 AnfO behandelt werden.« Einordnung: Beispiel (Pflichtteilsanspruch nicht geltend gemacht), Quelle.
* § 11 AnfO, OGH **RS0112664** (`ECLI:AT:OGH0002:1999:RS0112664`, 6Ob169/99t; 2Ob95/05t; 3Ob233/15h; 2016-04-27): »Nachmann oder Rechtsnehmer des Anfechtungsgegners ist nicht nur der, der die Sache erwirbt, sondern auch der, der an der Sache Rechte wie beispielsweise ein Pfandrecht, ein Fruchtgenussrecht oder ein Mietrecht erwirbt. Dies kann durchaus auch für die Einräumung eines Belastungs- und Veräußerungsverbotes gelten.« Einordnung: `Nachfolger38`: Rechtsnehmer ist auch der Erwerber von Rechten an der Sache.
* § 11 AnfO, OGH **RS0112663** (`ECLI:AT:OGH0002:1999:RS0112663`, 6Ob169/99t; 1999-11-11): »1. In die Prüfung der Erfolgsaussichten einer Exekutionsführung auf eine Liegenschaft nach § 8 AnfO ist nicht nur die Einbringlichkeit der vollstreckbaren Forderung sondern auch die Einbringlichkeit noch nicht titulierter Forderungen einzubeziehen, die auf der Liegenschaft hypothekarisch sichergestellt sind. 2. Ein Geschenkgeber, der sich im Schenkungsvertrag ein Veräußerungsverbot und Belastungsverbot auf der verschenkten Liegenschaft einräumen ließ, ist im Anfechtungsprozeß als Rechtsnehmer des Anfechtungsgegners passiv klagslegitimiert.« Einordnung: Punkt 1 betrifft § 443 (nicht dieses Modul); Punkt 2: `Nachfolger38`.
* § 11 AnfO, OGH **RS0050317** (`ECLI:AT:OGH0002:1932:RS0050317`, 3Ob5/32; 1932-01-27): »Zum § 11 Abs 2 AnfO.« Einordnung: ohne Aussage (Wortlaut nur der Fundstellenhinweis); Quelle.

## Spannungen

### Unterlassener Antrag auf Insolvenzeröffnung ist keine anfechtbare Unterlassung
**Art:** Einschränkung

**Wortlaut:** § 36 Satz 1 IO „Als Rechtshandlungen sind auch Unterlassungen des Schuldners anzusehen, durch die er ein Recht verliert oder durch die gegen ihn vermögensrechtliche Ansprüche begründet, erhalten oder gesichert werden.“ (NOR40236908)

**Rechtsprechung:** OGH RS0083044, 1995-11-16 (zu § 36 KO und § 7 AnfO): »Die Unterlassung des Antrages auf Konkurseröffnung durch den Gemeinschuldner kann unter die Bestimmung des § 36 KO bzw § 7 AnfO nicht subsumiert werden.«

**Modell:** Beide Sichten (`rechtshandlung438`): nach dem Wortlaut zählt die Unterlassung, wenn sie Ansprüche sichert, nach der Rechtsprechung nie (`sichten438_nur_antrag`, `rechtshandlung438_beispiele`).

### Gegenforderung gegen den Pflichtteil trotz Aufrechnungsverbot
**Art:** Einschränkung

**Wortlaut:** § 42 IO „Gegen den Anfechtungsanspruch kann eine Forderung an den Schuldner nicht aufgerechnet werden.“ (NOR40236914)

**Rechtsprechung:** OGH RS0050282, 3Ob958/33 (zu § 16 AnfO): »Gegenforderungen des Anfechtungsgegners gegen die Pflichtteilsforderung können trotz § 16 AnfO dem anfechtenden Gläubiger entgegengesetzt werden.«

**Modell:** Beide Sichten (`aufrechnung42`, `aufrechnung42_beispiele`).

### Wer die Befriedigungstauglichkeit beweisen muss, sagen die Rechtssätze verschieden
**Art:** Höchstgericht

**Wortlaut:** § 438 Satz 1 EO nennt keine Beweislast: „zum Zweck der Befriedigung eines Gläubigers“ (NOR40233968)

**Rechtsprechung:** OGH RS0050751 (1991): »Da sowohl die Befriedigungstauglichkeit als auch die Gläubigerbenachteiligung zum objektiven Tatbestand gehören, hat beide Voraussetzungen der Kläger zu behaupten und zu beweisen.« Dagegen OGH RS0050510 (1980): »Es obliegt dem Anfechtungsgegner, die Befriedigungsuntauglichkeit zu behaupten und zu beweisen.«

**Modell:** Die Beweislast ist Eingabe (`Beweislast438`); im Widerstreit ist die ungeklärte Tauglichkeit offen (`tauglich438_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 32 Abs 2 IO stellt für frühere Stellungen auf das letzte Jahr vor der Eröffnung des Insolvenzverfahrens ab; außerhalb eines Insolvenzverfahrens (§ 438) gibt es diesen Tag nicht. Lesart ohne Bezugstag (frühere Stellungen nicht erfasst) oder, wie früher § 4 Abs 2 AnfO, das letzte Jahr vor der Rechtshandlung (`Lesart32`, `lesart32_nur_beendet`). Eine Lesart mit dem Tag der Anfechtung führt das Modell nicht, weil keine Textstelle sie trägt.
* Für Rechtshandlungen bis 30. Juni 2021 gilt § 4 Abs 2 AnfO selbst; die Lesarten betreffen nur spätere.
* § 32 IO nennt den eingetragenen Partner nicht; § 43 Abs 1 Z 8 EPG (NOR40233249) wendet § 32 IO sinngemäß auf eingetragene Partner an, § 439 Z 3 nennt sie selbst. Ob die Verwandten des eingetragenen Partners über § 43 EPG wie die des Ehegatten zählen, ist Folgerung aus ‚sinngemäß‘.

## Befunde

* Rechtshandlungen bis 30. Juni 2021 erfassen die §§ 438 ff nie, gleich wann angefochten wird (`altfall438_nicht_geregelt`, `stichtag502_beispiele`).
* Außerhalb eines Insolvenzverfahrens kann die Anfechtung nur bei Befriedigungstauglichkeit und bei einer Rechtshandlung im Sinn des § 36 IO durchdringen (`voraussetzungen438_gdw`, `untauglich438_ausgeschlossen`).
* Gegenüber anderen als dem anfechtenden Gläubiger bleibt die Handlung wirksam (`relativ438`).
* Gegen den Erben genügt, dass die Anfechtung gegen den Erblasser begründet ist (`erbe38_gdw`); gegen andere Nachfolger ist sie genau dann zulässig, wenn sie gegen den Vorgänger begründet ist und einer der drei Fälle vorliegt, sonst ausgeschlossen (`nachfolger38_nur`); beim nahen Angehörigen wirkt der dritte Fall, solange die Unkenntnis nicht bewiesen ist (`angehoeriger38_vermutung`).
* Gesellschafts- und Organstellungen, die vor der Rechtshandlung endeten, lassen sich außerhalb eines Insolvenzverfahrens nach dem Wortlaut des § 32 Abs 2 IO nicht zurückrechnen; § 4 Abs 2 AnfO rechnete sie mit (`lesart32_nur_beendet`, `angehoerigerGebilde32_beispiele`).

**Annahmen:**
* Ein Verwandtschaftsgrad ist eine Eingabe (die Berechnung nach § 41 ABGB ist nicht modelliert); die Linie nutzt `ABGB.Verwandtschaft.Linie`.
* Bei Verwandten und Verschwägerten ist gleichgültig, ob die Verbindung mit dem Schuldner oder dessen Ehegatten besteht (§ 32 Abs 1 Satz 1 IO); außereheliche Verwandtschaft zählt wie eheliche (Satz 2): beides ist kein Parameter.
* Das Ende einer Stellung am Tag der Rechtshandlung lässt die Reihenfolge offen.
* Der Tag der nachholbaren Unterlassung: Läuft sie noch, liegt ihr Ende nicht vor der Anfechtung.
* Eine Unterlassung liegt nach dem 30. Juni 2021 (§ 502 Abs 8), wenn die Handlung danach noch möglich war, auch wenn sie früher begann (Folgerung aus RS0050284: Sie wird so lange begangen, wie die Handlung möglich ist); ist sie bei der Anfechtung noch möglich, zählt deren Tag.
* Ist die Befriedigungstauglichkeit ungeklärt und die Zugriffsmöglichkeit erweitert, gilt sie vorerst als tauglich (RS0050483), auch gegen die Beweislast des Klägers: das ist die Lesart des Wortes ‚vorerst‘.

## Mutationstest

`tools/mutiere.py` (22. 12. 2026): 101 Mutanten, 83 gültig, 80 getötet, 3 überlebt, 18 ungültig. Die drei Überlebenden vertauschen die Operanden von `Wertung.oder` bzw. `Wertung.und` (in `rechtshandlung438`, `tauglich438`, `gegenNachfolger38`) und sind gleichwertig. `aufrechnung42` hat keinen gültigen Werkzeug-Mutanten; Handmutanten (alle gebrochen) decken `aufrechnung42_beispiele`, ebenso `lesart32_nur_beendet`, `sichten438_nur_antrag` und `erbe38_gdw`. Nach dem Review (22. 12. 2026) neu gerechnet; dazu 5 Handmutanten an den geänderten Stellen (`stichtag502`, `nachStichtag502`, `voraussetzungen438`), alle getötet.

## Nicht modelliert

* Die Anfechtungstatbestände und Verfahren der IO (§§ 27 bis 43 IO außer den §§ 36, 38, 42), § 37 IO (dazu § 452 in den Modulen zu §§ 447 bis 453), § 41 ABGB (Grade), das EKEG (Gesellschafter nach § 32 Abs 2 Z 3 IO sind Eingabe), die Beweiswürdigung, der Kollusionsfall des RS0050747.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 438 EO (mit §§ 32, 36, 38, 42 IO), OGH RS0050591, RS0083044, RS0050282 | `altfall438_nicht_geregelt`, `voraussetzungen438_gdw`, `nachfolger38_nur`, `tauglich438_regeln`

namespace AustrianLawLean.EO.Rechtshandlung438

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b)

/-! ## Kenntnis des anderen Teils -/

/-- Was der andere Teil (bzw. der Rechtsnachfolger) von der Benachteiligungsabsicht oder den Umständen wusste oder wissen musste, so wie es im Verfahren feststeht. Eine Aufzählung statt zweier Wertungen, damit ‚bekannt‘ und ‚bekannt sein musste‘ einander nicht widersprechen können: Wer es kannte, bei dem ist auch ‚bekannt sein musste‘ erfüllt.
    * Keine Stelle des Gesetzes; Baustein der §§ 439 EO und 38 IO. -/
inductive Kenntnis439 where
  /-- Es war ihm bekannt. -/
  | bekannt
  /-- Es war ihm nicht bekannt, musste ihm aber bekannt sein. -/
  | mussteBekanntSein
  /-- Es steht fest, dass es ihm weder bekannt war noch bekannt sein musste. -/
  | weder
  /-- Nicht festgestellt. -/
  | offen
  deriving DecidableEq, Repr

/-- War es dem anderen Teil bekannt?
    * Keine Stelle des Gesetzes; Baustein. -/
def Kenntnis439.bekanntW : Kenntnis439 → Wertung
  | .bekannt => .ja
  | .mussteBekanntSein => .nein
  | .weder => .nein
  | .offen => .offen

/-- War es ihm bekannt oder musste es ihm bekannt sein?
    * Keine Stelle des Gesetzes; Baustein. -/
def Kenntnis439.mussteW : Kenntnis439 → Wertung
  | .bekannt => .ja
  | .mussteBekanntSein => .ja
  | .weder => .nein
  | .offen => .offen

/-- Ob bewiesen ist, dass es ihm weder bekannt war noch bekannt sein musste; so liest eine Ausnahme ‚es sei denn …‘ das Ergebnis der Beweisaufnahme: Ist es nicht festgestellt, greift die Ausnahme nicht.
    * Keine Stelle des Gesetzes; Baustein. -/
def Kenntnis439.unkenntnisBewiesen : Kenntnis439 → Bool
  | .weder => true
  | _ => false

/-- **Befund:** Wer es kannte, bei dem ist auch ‚bekannt sein musste‘ erfüllt; die Kenntnis allein ist nicht das Kennenmüssen (RS0114517 spricht von Kenntnis); die Ausnahme greift nur bei festgestellter Unkenntnis. -/
theorem kenntnis439_stufen (k : Kenntnis439) :
    (k.bekanntW = .ja → k.mussteW = .ja) ∧ (k.unkenntnisBewiesen = true ↔ k.mussteW = .nein) ∧
    (k.bekanntW = .offen ↔ k.mussteW = .offen) := by
  cases k <;> simp [Kenntnis439.bekanntW, Kenntnis439.mussteW, Kenntnis439.unkenntnisBewiesen]

/-- Beispiele: Kennenmüssen ohne Kenntnis. -/
theorem kenntnis439_beispiel :
    Kenntnis439.mussteBekanntSein.bekanntW = .nein ∧ Kenntnis439.mussteBekanntSein.mussteW = .ja ∧
    Kenntnis439.bekannt.bekanntW = .ja ∧ Kenntnis439.weder.bekanntW = .nein ∧ Kenntnis439.offen.mussteW = .offen := by
  decide

/-! ## Nahe Angehörige (§ 32 IO, § 43 EPG) -/

/-- Wie eine Person zum Schuldner steht, zur Zeit der Rechtshandlung (RS0050271). Bei Verwandten und Verschwägerten zählt die Verbindung mit dem Schuldner oder dessen Ehegatten (eingetragenen Partner, § 43 Abs 1 Z 8 EPG).
    * Keine Stelle der EO; § 32 Abs 1 IO. -/
inductive Naehe32 where
  /-- Ehegatte des Schuldners. -/
  | ehegatte
  /-- Eingetragener Partner des Schuldners (§ 32 IO sinngemäß, § 43 Abs 1 Z 8 EPG). -/
  | eingetragenerPartner
  /-- Lebt mit dem Schuldner in außerehelicher Gemeinschaft. -/
  | lebensgemeinschaft
  /-- Wahl- oder Pflegekind. -/
  | wahlOderPflegekind
  /-- Verwandt oder verschwägert (auch außerehelich verwandt) mit dem Schuldner oder dessen Ehegatten: Linie und Grad. -/
  | verwandt (linie : ABGB.Verwandtschaft.Linie) (grad : Nat)
  /-- Keine dieser Verbindungen. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 32 Abs 1 IO:** Ist die Person ein naher Angehöriger? Gerade Linie ohne Grenze, Seitenlinie bis zum vierten Grad. Grade, die es nicht gibt (gerade Linie 0, Seitenlinie unter 2), geben `none`.
    * Keine Stelle der EO; § 32 Abs 1 IO. -/
def angehoeriger32 : Naehe32 → Option Wertung
  | .ehegatte => some .ja
  | .eingetragenerPartner => some .ja
  | .lebensgemeinschaft => some .ja
  | .wahlOderPflegekind => some .ja
  | .verwandt .seitenlinie g => if g < 2 then none else some (Wertung.ofBool (decide (g ≤ 4)))
  | .verwandt _ g => if g = 0 then none else some .ja
  | .keine => some .nein

/-- **Befund (Verwandtschaft bis zum vierten Grad):** Für jeden Grad ab 2 gilt in der Seitenlinie: naher Angehöriger genau bis Grad 4; in der geraden Linie jeder Grad ab 1. -/
theorem angehoeriger32_grade (g : Nat) :
    (2 ≤ g → (angehoeriger32 (.verwandt .seitenlinie g) = some .ja ↔ g ≤ 4)) ∧
    (1 ≤ g → angehoeriger32 (.verwandt .aufsteigend g) = some .ja ∧ angehoeriger32 (.verwandt .absteigend g) = some .ja) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have h' : ¬ g < 2 := by omega
    by_cases hg : g ≤ 4 <;> simp [angehoeriger32, h', hg, Wertung.ofBool]
  · have h' : g ≠ 0 := by omega
    simp [angehoeriger32, h']

/-- Beispiele: Geschwister und Cousins ja, der fünfte Grad nein, Grad 0 oder 1 in der Seitenlinie ist keine Eingabe. -/
theorem angehoeriger32_beispiele :
    angehoeriger32 (.verwandt .seitenlinie 2) = some .ja ∧ angehoeriger32 (.verwandt .seitenlinie 4) = some .ja ∧
    angehoeriger32 (.verwandt .seitenlinie 5) = some .nein ∧ angehoeriger32 (.verwandt .seitenlinie 1) = none ∧
    angehoeriger32 (.verwandt .absteigend 0) = none ∧ angehoeriger32 (.verwandt .aufsteigend 7) = some .ja ∧
    angehoeriger32 .ehegatte = some .ja ∧ angehoeriger32 .eingetragenerPartner = some .ja ∧
    angehoeriger32 .lebensgemeinschaft = some .ja ∧ angehoeriger32 .wahlOderPflegekind = some .ja ∧
    angehoeriger32 .keine = some .nein := by
  decide

/-- Wie der Bezugstag für frühere Amtsträger gelesen wird: § 32 Abs 2 IO nennt das letzte Jahr vor der Eröffnung des Insolvenzverfahrens, außerhalb eines Insolvenzverfahrens gibt es diesen Tag nicht. -/
inductive Lesart32 where
  /-- Wortlaut: ohne Eröffnung kein Bezugstag, frühere Stellungen sind nicht erfasst. -/
  | ohneBezugstag
  /-- Wie § 4 Abs 2 der früheren Anfechtungsordnung: das letzte Jahr vor der anfechtbaren Rechtshandlung. -/
  | vorRechtshandlung
  deriving DecidableEq, Repr

/-- Wann die Stellung bestand, die den Schuldner (juristische Person, Personengesellschaft) zum Angehörigen macht (Organmitglied, unbeschränkt haftender Gesellschafter, Gesellschafter nach dem EKEG; das EKEG ist nicht modelliert). -/
inductive Rollenstand32 where
  /-- Zur Zeit der Rechtshandlung. -/
  | zurZeit
  /-- Vorher beendet, mit dem Tag der Beendigung. -/
  | beendet (tag : KalenderTag)
  /-- Erst nach der Rechtshandlung erlangt (RS0050271). -/
  | erstDanach
  /-- Nie. -/
  | nie
  deriving DecidableEq

/-- Ob die Stellung im Sinn der Lesart zählt.
    * Keine Stelle der EO; § 32 Abs 2 IO. -/
def rolle32 (l : Lesart32) (handlung : KalenderTag) : Rollenstand32 → Option Wertung
  | .zurZeit => some .ja
  | .erstDanach => some .nein
  | .nie => some .nein
  | .beendet e =>
    if Datum.lt handlung.val e.val then none
    else if Datum.le handlung.val e.val then some .offen
    else match l with
      | .ohneBezugstag => some .nein
      | .vorRechtshandlung => some (Wertung.ofBool (Datum.le handlung.val (e.val.plusJahre 1)))

/-- **§ 32 Abs 2 IO:** Ist die Person, deren Stellung zum Schuldner (einer juristischen Person) angegeben ist, ein naher Angehöriger? Ohne zweite Angabe die Person in der Stellung selbst, mit Angabe ihr Verhältnis zum Inhaber der Stellung (§ 32 Abs 1 IO). Ein Ende nach der Rechtshandlung widerspricht ‚beendet‘ und gibt `none`; am selben Tag ist die Reihenfolge offen.
    * Keine Stelle der EO; § 32 Abs 2 IO. -/
def angehoerigerGebilde32 (l : Lesart32) (handlung : KalenderTag) (stand : Rollenstand32) (zumInhaber : Option Naehe32) : Option Wertung :=
  match rolle32 l handlung stand, zumInhaber with
  | some r, none => some r
  | some r, some n => (angehoeriger32 n).map (Wertung.und r)
  | none, _ => none

/-- **Befund (frühere Amtsträger):** Die Lesarten weichen nur bei einer beendeten Stellung voneinander ab. -/
theorem lesart32_nur_beendet (handlung : KalenderTag) (s : Rollenstand32)
    (h : rolle32 .ohneBezugstag handlung s ≠ rolle32 .vorRechtshandlung handlung s) : ∃ e, s = .beendet e := by
  cases s with
  | beendet e => exact ⟨e, rfl⟩
  | zurZeit => exact absurd rfl h
  | erstDanach => exact absurd rfl h
  | nie => exact absurd rfl h

/-- Beispiele zum früheren Amtsträger: ein Jahr vor der Rechtshandlung zählt nach der früheren Regel noch, ein Tag mehr nicht; der Wortlaut zählt nie; Ende am Tag der Rechtshandlung ist offen, danach keine Eingabe; der Ehegatte des Inhabers ist dann Angehöriger, ein Fremder nicht. -/
theorem angehoerigerGebilde32_beispiele :
    rolle32 .vorRechtshandlung (kt 2026 6 1) (.beendet (kt 2025 6 1)) = some .ja ∧
    rolle32 .vorRechtshandlung (kt 2026 6 2) (.beendet (kt 2025 6 1)) = some .nein ∧
    rolle32 .ohneBezugstag (kt 2026 6 1) (.beendet (kt 2025 6 1)) = some .nein ∧
    rolle32 .ohneBezugstag (kt 2026 6 1) (.beendet (kt 2026 6 1)) = some .offen ∧
    rolle32 .ohneBezugstag (kt 2026 6 1) (.beendet (kt 2026 6 2)) = none ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) .zurZeit none = some .ja ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) .zurZeit (some .ehegatte) = some .ja ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) .zurZeit (some .keine) = some .nein ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) .erstDanach (some .ehegatte) = some .nein ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) .nie none = some .nein ∧
    angehoerigerGebilde32 .ohneBezugstag (kt 2026 6 1) (.beendet (kt 2027 1 1)) none = none := by
  decide

/-! ## Rechtshandlungen (§ 438 Satz 1 EO, § 36 IO) -/

/-- Die Rechtshandlung (oder Unterlassung), die angefochten werden soll. -/
inductive Rechtshandlung438 where
  /-- Ein Tun; die Wertung sagt, ob es das Vermögen des Schuldners betrifft. -/
  | tun (betrifftVermoegen : Wertung)
  /-- Eine Unterlassung: ob der Schuldner dadurch ein Recht verliert und ob dadurch Ansprüche gegen ihn begründet, erhalten oder gesichert werden. -/
  | unterlassung (rechtsverlust anspruecheGegenIhn : Wertung)
  /-- Die Unterlassung der Antretung einer Erbschaft (§ 36 Satz 2 IO; RS0112953: auch wenn es Ersatzerben gibt). -/
  | erbschaftNichtAngetreten
  /-- Die Unterlassung des Antrags auf Eröffnung des Insolvenzverfahrens; die Wertung sagt, ob dadurch Ansprüche gegen den Schuldner gesichert werden. -/
  | antragAufInsolvenzUnterlassen (anspruecheGesichert : Wertung)
  deriving DecidableEq, Repr

/-- **§ 438 Satz 1, § 36 IO:** Ist das eine Rechtshandlung im Sinn des Anfechtungsrechts? Unterlassungen zählen, wenn ein Recht verloren geht oder Ansprüche gegen den Schuldner begründet, erhalten oder gesichert werden. Zum unterlassenen Konkursantrag sagt RS0083044, er sei nicht darunter zu fassen; der Wortlaut (Lesart) rechnet ihn wie jede andere Unterlassung.
    * @key 10001700/p438/t1/satz2 -/
def rechtshandlung438 (s : Sicht5b) : Rechtshandlung438 → Ausgang
  | .tun betrifft => folgeWenn betrifft
  | .unterlassung verlust ansprueche => folgeWenn (Wertung.oder verlust ansprueche)
  | .erbschaftNichtAngetreten => .besteht
  | .antragAufInsolvenzUnterlassen gesichert =>
    match s with
    | .wortlaut => folgeWenn gesichert
    | .rechtsprechung => .ausgeschlossen

/-- **Befund (§ 36 Satz 1 IO):** Für jede Unterlassung reicht der Rechtsverlust oder die Sicherung von Ansprüchen; liegt nichts davon vor, ist nichts geregelt. -/
theorem unterlassung36_gdw (s : Sicht5b) (v a : Wertung) :
    rechtshandlung438 s (.unterlassung v a) = .besteht ↔ v = .ja ∨ a = .ja := by
  cases v <;> cases a <;> simp [rechtshandlung438, Wertung.oder, folgeWenn]

/-- **Befund (Konkursantrag):** Die Sichten weichen nur beim unterlassenen Insolvenzantrag ab. -/
theorem sichten438_nur_antrag (h : Rechtshandlung438)
    (hd : rechtshandlung438 .wortlaut h ≠ rechtshandlung438 .rechtsprechung h) :
    ∃ g, h = .antragAufInsolvenzUnterlassen g := by
  cases h with
  | antragAufInsolvenzUnterlassen g => exact ⟨g, rfl⟩
  | tun b => exact absurd rfl hd
  | unterlassung v a => exact absurd rfl hd
  | erbschaftNichtAngetreten => exact absurd rfl hd

/-- Beispiele (Unterlassungen und Tun). -/
theorem rechtshandlung438_beispiele :
    rechtshandlung438 .wortlaut (.tun .ja) = .besteht ∧ rechtshandlung438 .wortlaut (.tun .nein) = .nichtGeregelt ∧
    rechtshandlung438 .wortlaut (.tun .offen) = .offen ∧ rechtshandlung438 .rechtsprechung .erbschaftNichtAngetreten = .besteht ∧
    rechtshandlung438 .wortlaut (.unterlassung .nein .ja) = .besteht ∧ rechtshandlung438 .wortlaut (.unterlassung .nein .nein) = .nichtGeregelt ∧
    rechtshandlung438 .wortlaut (.antragAufInsolvenzUnterlassen .ja) = .besteht ∧
    rechtshandlung438 .wortlaut (.antragAufInsolvenzUnterlassen .nein) = .nichtGeregelt ∧
    rechtshandlung438 .rechtsprechung (.antragAufInsolvenzUnterlassen .ja) = .ausgeschlossen := by
  decide

/-- Der Tag, auf den es für die Anfechtungsfrist ankommt. Bei einer Unterlassung ist es der letzte Tag, an dem die Handlung noch nachgeholt werden konnte (RS0050284); ist sie noch möglich, läuft die Frist noch. -/
inductive Zeitpunkt438 where
  /-- Die Rechtshandlung wurde an diesem Tag vorgenommen. -/
  | vorgenommen (tag : KalenderTag)
  /-- Unterlassung, die nicht mehr nachgeholt werden kann; letzter Tag, an dem es möglich war. -/
  | unterlassenBis (tag : KalenderTag)
  /-- Unterlassung, deren Handlung noch vorgenommen werden kann. -/
  | nochNachholbar
  deriving DecidableEq

/-- Der maßgebliche Tag der Rechtshandlung; `none`, wenn die Unterlassung noch andauert (dann liegt ihr Ende nicht vor der Anfechtung).
    * Keine Stelle des Gesetzes; Baustein der Frist (RS0050284). -/
def massgeblicherTag438 : Zeitpunkt438 → Option KalenderTag
  | .vorgenommen t => some t
  | .unterlassenBis t => some t
  | .nochNachholbar => none

/-- Beispiele: nur eine noch nachholbare Unterlassung hat keinen Tag. -/
theorem massgeblicherTag438_beispiele :
    massgeblicherTag438 (.vorgenommen (kt 2026 3 1)) = some (kt 2026 3 1) ∧
    massgeblicherTag438 (.unterlassenBis (kt 2025 2 28)) = some (kt 2025 2 28) ∧
    massgeblicherTag438 .nochNachholbar = none := by
  decide

/-! ## Übergangsrecht (§ 502 Abs 8) -/

/-- Der letzte Tag, für dessen Rechtshandlungen noch das alte Recht gilt: der 30. Juni 2021. -/
def stichtag502 : Datum := ⟨2021, 6, 30⟩

/-- **§ 502 Abs 8:** Sind die §§ 438 ff auf die Rechtshandlung anzuwenden? Nur, wenn sie nach dem 30. Juni 2021 liegt; der Tag der Anfechtung ist unerheblich. Bei einer Unterlassung zählt der letzte Tag, an dem die Handlung noch möglich war (RS0050284); ist sie noch möglich, wird sie auch am Tag der Anfechtung noch begangen, dann zählt dieser.
    * @key 10001700/p502/abs8
    * @nicht-modelliert 10001700/p502/abs1-7: betrifft nicht die Anfechtung (Exekutionsverfahren, Verwalterliste, einstweilige Verfügungen); Übergangsbestimmungen folgen in Paket 25 der EO
    * @nicht-modelliert 10001700/p502/abs9: betrifft den Sechsten Teil (Vollzugsgebühr, Vergütungen), nicht die Anfechtung -/
def nachStichtag502 (anfechtung : KalenderTag) (z : Zeitpunkt438) : Bool :=
  Datum.lt stichtag502 ((massgeblicherTag438 z).getD anfechtung).val

/-- **Grenze § 502 Abs 8:** Handlung am 30. Juni 2021 nein, am 1. Juli 2021 ja, bei Anfechtung lange danach; ebenso das Ende einer Unterlassung; bei der noch nachholbaren Unterlassung entscheidet der Tag der Anfechtung. -/
theorem stichtag502_beispiele :
    nachStichtag502 (kt 2026 3 2) (.vorgenommen (kt 2021 6 30)) = false ∧
    nachStichtag502 (kt 2026 3 2) (.vorgenommen (kt 2021 7 1)) = true ∧
    nachStichtag502 (kt 2026 3 2) (.unterlassenBis (kt 2021 6 30)) = false ∧
    nachStichtag502 (kt 2026 3 2) (.unterlassenBis (kt 2021 7 1)) = true ∧
    nachStichtag502 (kt 2021 6 30) .nochNachholbar = false ∧ nachStichtag502 (kt 2021 7 1) .nochNachholbar = true := by
  decide

/-! ## Befriedigungstauglichkeit und Benachteiligung -/

/-- Ob die Anfechtung die Befriedigung wenigstens teilweise herbeiführen, erleichtern oder beschleunigen kann (RS0050591), so wie es im Verfahren feststeht. -/
inductive Tauglichkeit438 where
  /-- Bewiesen tauglich. -/
  | tauglich
  /-- Bewiesen untauglich (etwa überlastete Sache, RS0050591). -/
  | untauglich
  /-- Ungeklärt. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Wer die Folgen trägt, wenn die Befriedigungstauglichkeit ungeklärt bleibt. Die Rechtssätze gehen auseinander. -/
inductive Beweislast438 where
  /-- Der Kläger (RS0050751). -/
  | klaeger
  /-- Der Anfechtungsgegner (RS0050510, RS0050578, RS0109822). -/
  | gegner
  /-- Beide Linien nebeneinander: offen. -/
  | streitig
  deriving DecidableEq, Repr

/-- Was die Beweislast bei Ungeklärtheit ergibt.
    * Keine Stelle des Gesetzes; Rechtsprechung. -/
def beweislast438 : Beweislast438 → Wertung
  | .klaeger => .nein
  | .gegner => .ja
  | .streitig => .offen

/-- **§ 438 Satz 1 (Zweck der Befriedigung; RS0050591, RS0050483):** Ist die Anfechtung befriedigungstauglich? Ist die Tauglichkeit ungeklärt, gilt eine Erweiterung der Zugriffsmöglichkeit vorerst als tauglich (RS0050483), sonst die Beweislast.
    * Keine Stelle des Gesetzes; Rechtsprechung. -/
def tauglich438 (erweitertZugriff : Wertung) (l : Beweislast438) : Tauglichkeit438 → Wertung
  | .tauglich => .ja
  | .untauglich => .nein
  | .ungeklaert => Wertung.oder erweitertZugriff (beweislast438 l)

/-- **Befund (RS0050591, RS0050483):** Ist die Tauglichkeit bewiesen oder widerlegt, hängt nichts an Zugriffserweiterung und Beweislast; ungeklärt entscheidet die Erweiterung zugunsten des Gläubigers. -/
theorem tauglich438_regeln (e : Wertung) (l : Beweislast438) :
    tauglich438 e l .tauglich = .ja ∧ tauglich438 e l .untauglich = .nein ∧ tauglich438 .ja l .ungeklaert = .ja := by
  cases e <;> cases l <;> decide

/-- Beispiele: ungeklärt ohne Erweiterung nach den drei Beweislasten. -/
theorem tauglich438_beispiele :
    tauglich438 .nein .klaeger .ungeklaert = .nein ∧ tauglich438 .nein .gegner .ungeklaert = .ja ∧
    tauglich438 .nein .streitig .ungeklaert = .offen ∧ tauglich438 .offen .klaeger .ungeklaert = .offen ∧
    tauglich438 .offen .gegner .ungeklaert = .ja := by
  decide

/-- **RS0050667:** Benachteiligung liegt jedenfalls vor, wenn ohne das Geschäft (durch seine Rückgängigmachung) die Lage des Gläubigers besser wäre; der Rechtssatz nennt einen hinreichenden Fall, aus dessen Fehlen folgt nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung. -/
def benachteiligt438 (bessereLageOhne : Wertung) : Wertung :=
  if bessereLageOhne = .ja then .ja else .offen

/-- Beispiele zu RS0050667. -/
theorem benachteiligt438_beispiele :
    benachteiligt438 .ja = .ja ∧ benachteiligt438 .nein = .offen ∧ benachteiligt438 .offen = .offen := by
  decide

/-! ## Voraussetzungen und Wirkung (§ 438 Satz 1 EO) -/

/-- Ob über das Vermögen des Schuldners ein Insolvenzverfahren eröffnet ist. -/
inductive Verfahrensstand438 where
  /-- Kein Insolvenzverfahren. -/
  | ausserhalbInsolvenz
  /-- Insolvenzverfahren eröffnet (dann richtet sich die Anfechtung nach der IO, § 452 EO, § 37 IO). -/
  | insolvenzEroeffnet
  deriving DecidableEq, Repr

/-- **§ 438 Satz 1:** Liegen die Voraussetzungen vor, unter denen nach den folgenden Bestimmungen angefochten werden kann? Außerhalb eines Insolvenzverfahrens, eine Rechtshandlung, die das Vermögen betrifft, befriedigungstauglich. Untauglichkeit schließt aus (RS0050591); im Insolvenzverfahren und für Rechtshandlungen bis 30. Juni 2021 (§ 502 Abs 8, `nachStichtag502`) regeln die §§ 438 ff nichts. Die Gründe stehen in den §§ 439 und 440.
    * @key 10001700/p438/t1/satz1 -/
def voraussetzungen438 (anfechtung : KalenderTag) (zeit : Zeitpunkt438) (stand : Verfahrensstand438) (s : Sicht5b) (h : Rechtshandlung438)
    (tauglich : Wertung) : Ausgang :=
  if stand = .insolvenzEroeffnet ∨ nachStichtag502 anfechtung zeit = false then .nichtGeregelt
  else if tauglich = .nein ∨ rechtshandlung438 s h = .ausgeschlossen then .ausgeschlossen
  else if rechtshandlung438 s h = .nichtGeregelt then .nichtGeregelt
  else if tauglich = .offen ∨ rechtshandlung438 s h = .offen then .offen
  else .besteht

/-- **Befund (§ 438 Satz 1):** Die Voraussetzungen bestehen genau außerhalb der Insolvenz, für Handlungen nach dem 30. Juni 2021, mit Befriedigungstauglichkeit und Rechtshandlung. -/
theorem voraussetzungen438_gdw (a : KalenderTag) (z : Zeitpunkt438) (stand : Verfahrensstand438) (s : Sicht5b) (h : Rechtshandlung438) (t : Wertung) :
    voraussetzungen438 a z stand s h t = .besteht ↔
      stand = .ausserhalbInsolvenz ∧ nachStichtag502 a z = true ∧ t = .ja ∧ rechtshandlung438 s h = .besteht := by
  cases hz : nachStichtag502 a z <;> cases stand <;> cases t <;> cases hr : rechtshandlung438 s h <;>
    simp [voraussetzungen438, hr, hz]

/-- **Befund (§ 502 Abs 8):** Liegt der maßgebliche Tag der Rechtshandlung nicht nach dem 30. Juni 2021, regeln die §§ 438 ff nichts, an welchem Tag auch angefochten wird und was sonst feststeht. -/
theorem altfall438_nicht_geregelt (a t : KalenderTag) (z : Zeitpunkt438) (stand : Verfahrensstand438) (s : Sicht5b) (h : Rechtshandlung438)
    (w : Wertung) (ht : massgeblicherTag438 z = some t) (hs : Datum.lt stichtag502 t.val = false) :
    voraussetzungen438 a z stand s h w = .nichtGeregelt := by
  simp [voraussetzungen438, nachStichtag502, ht, hs]

/-- **Befund (RS0050591):** Eine befriedigungsuntaugliche Anfechtung ist außerhalb der Insolvenz bei jeder Handlung nach dem 30. Juni 2021 ausgeschlossen. -/
theorem untauglich438_ausgeschlossen (a : KalenderTag) (z : Zeitpunkt438) (s : Sicht5b) (h : Rechtshandlung438)
    (hz : nachStichtag502 a z = true) : voraussetzungen438 a z .ausserhalbInsolvenz s h .nein = .ausgeschlossen := by
  simp [voraussetzungen438, hz]

/-- Beispiele (alle Ausgänge). -/
theorem voraussetzungen438_beispiele :
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .ausserhalbInsolvenz .wortlaut (.tun .ja) .ja = .besteht ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .insolvenzEroeffnet .wortlaut (.tun .ja) .ja = .nichtGeregelt ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .ausserhalbInsolvenz .wortlaut (.tun .nein) .offen = .nichtGeregelt ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .ausserhalbInsolvenz .wortlaut (.tun .ja) .offen = .offen ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .ausserhalbInsolvenz .wortlaut (.tun .offen) .ja = .offen ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2026 3 1)) .ausserhalbInsolvenz .rechtsprechung (.antragAufInsolvenzUnterlassen .ja) .ja = .ausgeschlossen ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2021 6 30)) .ausserhalbInsolvenz .wortlaut (.tun .ja) .ja = .nichtGeregelt ∧
    voraussetzungen438 (kt 2026 3 2) (.vorgenommen (kt 2021 7 1)) .ausserhalbInsolvenz .wortlaut (.tun .ja) .ja = .besteht := by
  decide

/-- Gegenüber wem die Unwirksamerklärung gefragt ist. -/
inductive Person438 where
  /-- Der anfechtende Gläubiger. -/
  | anfechtenderGlaeubiger
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 438 Satz 1 („diesem gegenüber als unwirksam erklärt“):** Ist die Rechtshandlung gegenüber der Person unwirksam? Die Erklärung wirkt nur gegenüber dem anfechtenden Gläubiger (relativ).
    * @key 10001700/p438/t1/satz1 -/
def unwirksamGegen438 (fuerUnwirksamErklaert : Bool) : Person438 → Ausgang
  | .anfechtenderGlaeubiger => if fuerUnwirksamErklaert then .besteht else .nichtGeregelt
  | .andere => .ausgeschlossen

/-- **Befund (Relativität):** Gegenüber anderen als dem anfechtenden Gläubiger ist die Handlung in keinem Fall unwirksam. -/
theorem relativ438 (e : Bool) :
    unwirksamGegen438 e .andere = .ausgeschlossen ∧ (unwirksamGegen438 e .anfechtenderGlaeubiger = .besteht ↔ e = true) := by
  cases e <;> decide

/-! ## Rechtsnachfolger (§ 38 IO) -/

/-- Gegen wen angefochten werden soll. -/
inductive Nachfolger38 where
  /-- Der Erbe. -/
  | erbe
  /-- Ein anderer Rechtsnachfolger oder Rechtsnehmer (auch Erwerber eines Pfandrechts, Fruchtgenusses, Miet- oder Verbotsrechts, RS0112664): Kenntnis der Umstände zur Zeit des Erwerbs, Unentgeltlichkeit der Verfügung des Vorgängers, naher Angehöriger des Schuldners. -/
  | anderer (umstaende : Kenntnis439) (unentgeltlich naherAngehoeriger : Wertung)
  deriving DecidableEq, Repr

/-- **§ 38 Abs 2 Z 1 bis 3 IO:** Liegt einer der drei Fälle vor? Z 3: naher Angehöriger, es sei denn, die Unkenntnis ist bewiesen.
    * Keine Stelle der EO; § 38 Abs 2 IO über § 438 Satz 2. -/
def grund38 (k : Kenntnis439) (unentgeltlich naher : Wertung) : Wertung :=
  Wertung.oder k.mussteW
    (Wertung.oder unentgeltlich (Wertung.und naher (Wertung.ofBool (!k.unkenntnisBewiesen))))

/-- **§ 38 IO über § 438 Satz 2:** Ist die Anfechtung gegen den Nachfolger zulässig? Vorausgesetzt, die Anfechtung ist gegen den Vorgänger begründet: gegen den Erben ja (Abs 1), gegen andere in den Fällen der Z 1 bis 3 und nur in diesen (Abs 2). Der erfüllte Fall ergibt hier ‚besteht‘, nicht bloß ‚nicht geregelt‘: Abs 2 setzt die begründete Anfechtung selbst voraus und zählt auf, wann sie auch gegen den Nachfolger zulässig ist; eine weitere Voraussetzung bleibt nicht offen.
    * @key 10001700/p438/t1/satz2 -/
def gegenNachfolger38 (vorgaengerBegruendet : Wertung) : Nachfolger38 → Ausgang
  | .erbe => folgeWenn vorgaengerBegruendet
  | .anderer k u n =>
    match Wertung.und vorgaengerBegruendet (grund38 k u n) with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **Befund (§ 38 Abs 2 IO):** Gegen einen anderen Nachfolger als den Erben ist die Anfechtung genau dann zulässig, wenn sie gegen den Vorgänger begründet ist und einer der drei Fälle vorliegt; fehlt eines davon, ist sie ausgeschlossen. -/
theorem nachfolger38_nur (v : Wertung) (k : Kenntnis439) (u n : Wertung) :
    (gegenNachfolger38 v (.anderer k u n) = .besteht ↔ v = .ja ∧ grund38 k u n = .ja) ∧
    (gegenNachfolger38 v (.anderer k u n) = .ausgeschlossen ↔ v = .nein ∨ grund38 k u n = .nein) := by
  simp only [gegenNachfolger38]
  generalize grund38 k u n = g
  cases v <;> cases g <;> decide

/-- **Befund (§ 38 Abs 1 IO):** Gegen den Erben besteht die Anfechtung genau, wenn sie gegen den Erblasser begründet ist; die drei Fälle des Abs 2 braucht es dafür nicht. -/
theorem erbe38_gdw (v : Wertung) : gegenNachfolger38 v .erbe = .besteht ↔ v = .ja := by
  cases v <;> simp [gegenNachfolger38, folgeWenn]

/-- **Befund (§ 38 Abs 2 Z 3 IO, Beweislast):** Beim nahen Angehörigen ist der Fall außer bei bewiesener Unkenntnis erfüllt, auch wenn die Kenntnis nicht festgestellt ist. -/
theorem angehoeriger38_vermutung (k : Kenntnis439) (u : Wertung) (h : k.unkenntnisBewiesen = false) :
    grund38 k u .ja = .ja := by
  cases k <;> cases u <;> simp_all [grund38, Kenntnis439.mussteW, Kenntnis439.unkenntnisBewiesen, Wertung.oder, Wertung.und, Wertung.ofBool]

/-- Beispiele zu Z 1 bis 3 und zum Erben. -/
theorem nachfolger38_beispiele :
    gegenNachfolger38 .ja .erbe = .besteht ∧ gegenNachfolger38 .nein .erbe = .nichtGeregelt ∧
    gegenNachfolger38 .ja (.anderer .weder .nein .nein) = .ausgeschlossen ∧
    gegenNachfolger38 .ja (.anderer .mussteBekanntSein .nein .nein) = .besteht ∧
    gegenNachfolger38 .ja (.anderer .weder .ja .nein) = .besteht ∧
    gegenNachfolger38 .ja (.anderer .weder .nein .ja) = .ausgeschlossen ∧
    gegenNachfolger38 .ja (.anderer .offen .nein .ja) = .besteht ∧
    gegenNachfolger38 .ja (.anderer .offen .nein .nein) = .offen ∧
    gegenNachfolger38 .nein (.anderer .bekannt .ja .ja) = .ausgeschlossen := by
  decide

/-! ## Aufrechnung (§ 42 IO) -/

/-- Welche Forderung der Anfechtungsgegner dem Anfechtungsanspruch entgegensetzen will. -/
inductive Gegenforderung42 where
  /-- Eine Forderung an den Schuldner. -/
  | anSchuldner
  /-- Eine Forderung an den Schuldner, die gegen seine Pflichtteilsforderung steht, deren Verzicht angefochten wird (RS0050282). -/
  | gegenPflichtteil
  /-- Eine andere Forderung (etwa gegen den anfechtenden Gläubiger). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 42 IO über § 438 Satz 2:** Darf der Gegner die Forderung dem Anfechtungsanspruch entgegensetzen? Gegen den Anfechtungsanspruch kann eine Forderung an den Schuldner nicht aufgerechnet werden; zu anderen Forderungen sagt die Bestimmung nichts. Für die Pflichtteilsforderung lässt RS0050282 den Einwand zu.
    * @key 10001700/p438/t1/satz2 -/
def aufrechnung42 (s : Sicht5b) : Gegenforderung42 → Ausgang
  | .anSchuldner => .ausgeschlossen
  | .gegenPflichtteil =>
    match s with
    | .wortlaut => .ausgeschlossen
    | .rechtsprechung => .besteht
  | .andere => .nichtGeregelt

/-- Beispiele zu § 42 IO und RS0050282. -/
theorem aufrechnung42_beispiele :
    aufrechnung42 .wortlaut .anSchuldner = .ausgeschlossen ∧ aufrechnung42 .rechtsprechung .anSchuldner = .ausgeschlossen ∧
    aufrechnung42 .wortlaut .gegenPflichtteil = .ausgeschlossen ∧ aufrechnung42 .rechtsprechung .gegenPflichtteil = .besteht ∧
    aufrechnung42 .wortlaut .andere = .nichtGeregelt ∧ aufrechnung42 .rechtsprechung .andere = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Rechtshandlung438
