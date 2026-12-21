import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StGB.Amtsverlust
import AustrianLawLean.StGB.Begriffsbestimmungen

/-!
# Vollstreckung der Strafurteile: Freilassung nach Freispruch, Vollzug, Rechtswirkung, Anrechnung der Zwischenhaft und Mitteilungen (§§ 396 bis 407 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 396 (`NOR40093498`), § 397 (`NOR12030724`), § 398 (`NOR12030725`), § 399 (`NOR40093499`), § 400 (`NOR40093500`), § 401 (`NOR12030728`), § 401a (`NOR12030729`), § 402 (`NOR12030730`), § 403 (`NOR12030731`), § 404 (`NOR12030732`), § 405 (`NOR12030733`), § 406 (`NOR12030734`), § 407 (`NOR12030735`).

Das Modul rechnet, **was nach Freispruch zu geschehen hat** (§ 396: sofortige Freilassung des Verhafteten, Verständigung des Angeklagten auf freiem Fuß und der Kriminalpolizei), **wann ein Strafurteil
in Vollzug zu setzen ist** (§ 397: ungesäumt, sobald kein gesetzliches Hindernis und kein Rechtsmittel mit aufschiebender Wirkung entgegensteht; Belehrung des Verhafteten; der Vorsitzende des erkennenden Gerichts ordnet an),
**wann die Rechtswirkungen eines Strafurteils beginnen** (§ 398: mit der Rechtskraft, auch der Amtsverlust), **wem das Urteil gegen einen Beamten bekanntzumachen ist** (§ 399), **wie die Zwischenhaft angerechnet wird**
(§ 400: Beschluss des Vorsitzenden, Berichtigung, Beschwerde), **wem der Verlust von Rechten bekanntzumachen ist** (§ 402) und **wann die Fremdenpolizeibehörde zu verständigen ist** (§ 407). Die §§ 401, 401a, 403, 404 und 406
sind aufgehoben; § 405 verweist für den Vollzug von Freiheitsstrafen auf besondere Gesetze (siehe `StVG`). Die Brücken führen zu `StGB.Amtsverlust` (der Amtsverlust mit der Rechtskraft), `StGB.Begriffsbestimmungen`
(der Beamtenbegriff des § 74 Abs 1 Z 4 StGB) und `StPO.RechtsmittelBerechtigte` (die Berufung gegen die Anrechnung nach § 283 Abs 2: `rechtsbehelfBeiFehler` ruft `anrechnungMitBerufung` auf).

Zitate:
* **§ 396 StPO:**
  * § 396 Abs 1: „Jeder durch ein Urteil freigesprochene Angeklagte ist, wenn er verhaftet ist, sogleich nach der Verkündung des Urteiles in Freiheit zu setzen; es sei denn, daß die Ergreifung eines Rechtsmittels mit aufschiebender Wirkung oder andere gesetzliche Gründe seine fernere Verwahrung nötig machten.“
  * § 396 Abs 2: „Der auf freiem Fuß befindliche Angeklagte ist von der Rechtskraft zu verständigen, sobald der Ankläger ein angemeldetes Rechtsmittel zurückgezogen hat.“
  * § 396 Abs 3: „Die Kriminalpolizei ist durch das Gericht, das in erster Instanz entschieden hat, von der Einstellung des Verfahrens sowie von einem Freispruch zu verständigen.“
* **§ 397 StPO:**
  * § 397 Satz 1: „Jedes Strafurteil ist ungesäumt in Vollzug zu setzen, sobald feststeht, daß der Vollstreckung kein gesetzliches Hindernis und insbesondere kein rechtzeitig und von einem hiezu Berechtigten ergriffenes Rechtsmittel entgegensteht, dem das Gesetz aufschiebende Wirkung beimißt (§ 284 Abs. 3, § 294 Abs. 1 und § 344).“
  * § 397 Satz 2: „Ist ein Rechtsmittel zugunsten des verhafteten Angeklagten von solchen Personen ergriffen worden, die hiezu gegen seinen Willen nicht berechtigt sind, so ist der Angeklagte hievon in Kenntnis zu setzen und über den dadurch herbeigeführten Aufschub der Strafvollstreckung zu belehren.“
  * § 397 Satz 3: „Dasselbe hat zu geschehen, wenn es zweifelhaft ist, ob der verhaftete Angeklagte der Einlegung des Rechtsmittels durch seinen Verteidiger zugestimmt habe.“
  * § 397 Satz 4: „Die Anordnung des Vollzuges des Strafurteiles steht dem Vorsitzenden des erkennenden Gerichtes zu.“
  * § 397 Satz 5: „(BGBl. Nr. 145/1969, Art. II Z. 5)“
* **§ 398 StPO:**
  * § 398 Satz 1: „Jede Rechtswirkung eines Strafurteils beginnt, wenn nichts anderes bestimmt ist, mit seiner Rechtskraft.“
  * § 398 Satz 2: „(BGBl. Nr. 423/1974, Art. I Z. 112)“
* **§ 399 StPO:**
  * § 399: „Jedes Urteil gegen einen Beamten (§ 74 Abs. 1 Z 4 StGB) ist, sobald es rechtskräftig wurde, dem Leiter der Dienststelle bekannt zu machen.“
* **§ 400 StPO:**
  * § 400 Abs 1: „Über die Anrechnung einer vom Verurteilten nach der Fällung des Urteiles erster Instanz in Vorhaft zugebrachten Zeit (§ 38 StGB) hat der Vorsitzende des Gerichtes, das in erster Instanz erkannt hat, mit Beschluß zu entscheiden.“
  * § 400 Abs 2 Satz 1: „Einen Beschluß nach Abs. 1 hat der Vorsitzende auf Antrag oder von Amts wegen auch dann zu fassen, wenn im Urteil die Anrechnung einer Vorhaft oder einer im Ausland verbüßten Strafe (§ 66 StGB) unterblieben ist.“
  * § 400 Abs 2 Satz 2: „Ist eine solche Anrechnung fehlerhaft erfolgt, so hat sie der Vorsitzende jederzeit zu berichtigen (§ 270 Abs. 3), zum Nachteil des Angeklagten jedoch nur, solange das Urteil nicht rechtskräftig ist.“
  * § 400 Abs 2 Satz 3: „Die Abweisung eines darauf gerichteten Antrages sowie die vorgenommene Berichtigung können nach Maßgabe des § 270 Abs. 3 mit Beschwerde angefochten werden.“
* **§ 401 StPO:**
  * § 401: „(Aufgehoben; BGBl. Nr. 145/1969, Art. II Z. 6)“
* **§ 401a StPO:**
  * § 401a: „(Aufgehoben; BGBl. Nr. 145/1969, Art. II Z. 6)“
* **§ 402 StPO:**
  * § 402 Satz 1: „Ist in einem Strafurteil auf den Verlust eines Rechtes erkannt worden oder ist in einem Gesetz vorgesehen, daß die Verurteilung einen solchen Verlust nach sich zieht oder nach sich ziehen kann, so hat das Strafgericht die rechtskräftige Verurteilung der in Betracht kommenden Stelle bekanntzumachen.“
  * § 402 Satz 2: „Sofern dieser Stelle nicht schon nach anderen gesetzlichen Bestimmungen eine Urteilsausfertigung zugestellt werden muß, ist ihr eine solche Ausfertigung auf ihr Ersuchen zu übersenden.“
  * § 402 Satz 3: „(BGBl. Nr. 145/1969, Art. II Z. 7)“
* **§ 403 StPO:**
  * § 403: „(Aufgehoben; BGBl. Nr. 75/1968, Art. IV Z. 2)“
* **§ 404 StPO:**
  * § 404: „(Aufgehoben; BGBl. Nr. 75/1968, Art. IV Z. 2)“
* **§ 405 StPO:**
  * § 405 Satz 1: „Wie auf Freiheitsstrafen lautende Strafurteile zu vollziehen sind, bestimmen besondere Gesetze.“
  * § 405 Satz 2: „(BGBl. Nr. 145/1969, Art. II Z. 8)“
* **§ 406 StPO:**
  * § 406: „(Aufgehoben; BGBl. Nr. 145/1969, Art. II Z. 9)“
* **§ 407 StPO:**
  * § 407 Satz 1: „Von der Verurteilung einer Person, die nicht die österreichische Staatsbürgerschaft besitzt, ist die für die Ausübung der Fremdenpolizei zuständige Behörde unverzüglich zu verständigen.“
  * § 407 Satz 2: „(BGBl. Nr. 423/1974, Art. I Z. 114)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 396: 1; § 397: 13 (gelesen: 10); § 398: 6; § 399: 1; § 400: 18 (gelesen: 10); § 401: 6; § 401a: 5; §§ 402 bis 407: 0 (§ 402, § 403, § 404, § 405, § 406 und § 407 haben im RIS unter diesen Normen keinen Treffer; das heißt nicht, dass es keine Rechtsprechung gibt, die sie anders zitiert, nicht geprüft). **Bei § 397 und § 400 sind die weiteren 3 und 8 Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0099952** (`ECLI:AT:OGH0002:1962:RS0099952`, 10Os331/62 (10Os332/62); 9Os99/65; 9Os138/70; 11Os80/77; 9Os70/77; 15Os75/90; 12Os25/12m; 2012-04-12; zu § 397): »Die Nichtigkeitsbeschwerde steht der Strafvollstreckung immer entgegen.« Gerechnet in `nichtigkeitsbeschwerdeHemmtVollzug`, das in `vollzugAnzuordnen` wirkt (die Nichtigkeitsbeschwerde steht der Strafvollstreckung immer entgegen).
* **OGH RS0099978** (`ECLI:AT:OGH0002:1975:RS0099978`, 11Os66/75 (11Os122/75); 11Os80/77; 1977-06-28; zu § 397): »Der Anmeldung der Nichtigkeitsbeschwerde kommt schlechthin aufschiebende Wirkung zu, ohne zu unterscheiden, in welchem Umfang das Strafurteil mit diesem Rechtsmittel bekämpft wird, daher auch dann, wenn die Rechtsmittelanmeldung auf die Anmeldung der Nichtigkeitsbeschwerde gegen die Anordnung der Anstaltsunterbringung gemäß § 23 StGB beschränkt bleibt.« Gerechnet in `nichtigkeitsbeschwerdeHemmtVollzug`, das in `vollzugAnzuordnen` wirkt (die Anmeldung hat schlechthin aufschiebende Wirkung, auch bei Beschränkung auf die Anstaltsunterbringung).
* **OGH RS0053388** (`ECLI:AT:OGH0002:1953:RS0053388`, 5Os96/53; 12Os171/78 (12Os172/78); 12Os102/93; 1993-08-12; zu § 397): »Strafvollstreckung und Gnadenverfahren sind Justizverwaltungssachen. Der Richter ist an die in einer Gnadensache ergangene Weisung die Strafe vorläufig nicht zu vollziehen, gebunden.« Gerechnet in `vollzugAnzuordnen` (Weisung in einer Gnadensache, die Strafe vorläufig nicht zu vollziehen).
* **OGH RS0101517** (`ECLI:AT:OGH0002:1994:RS0101517`, 13Os88/94 (13Os89/94); 14Os130/07k (14Os131/07g; 14Os132/07d; 14Os133/07a); 13Os144/17a; 11Os98/19z; 14Os4/23d (14Os5/23a; 14Os6/23y); 11Os75/25a (11Os76/25y; 11Os77/25w); 2025-07-29; zu § 397): »Das über den Widerruf der bedingten Strafnachsicht gemäß § 494 a Abs 1 Z 4 StPO erkennende Gericht hat auch den Vollzug der Strafe - ungesäumt - anzuordnen.« Gerechnet in `vollzugsanordnungDurchVorsitzenden` (das Widerrufsgericht ordnet den Vollzug ungesäumt an).
* **OLG Wien RW0000944** (`ECLI:AT:OLG0009:2017:RW0000944`, 132Bs129/17s; 2017-05-19; Norm StPO § 397): »Die Anordnung des Vollzugs des Strafurteils (dh der Erlass der Strafvollzugsanordnung iSd § 3 Abs 1 StVG) steht gem § 7 Abs 1 StVG und § 397 letzter Satz StPO dem Vorsitzenden des erkennenden Gerichtes zu. Wenn gleichzeitig mit dem Urteil ein Widerrufsbeschluss gem § 494a Abs 4 StPO gefasst wurde, ist das den Widerruf der bedingten Nachsicht oder bedingten Entlassung aussprechende Gericht auch erkennendes Gericht iSd § 397 StPO, sodass diesem auch die Anordnung des Vollzugs der Widerrufsentscheidung obliegt. Übersteigt die (insgesamt) zu vollziehende, den Gegenstand der Strafvollzugsanordnung bildende Strafe ein Ausmaß von drei Jahren, steht dies der Anwendung des § 39 Abs 1 SMG entgegen.« Gerechnet in `vollzugsanordnungDurchVorsitzenden` (erkennendes Gericht auch bei gleichzeitigem Widerrufsbeschluss; zur Fassung des § 494a, der teils verschoben wurde: die Aussage zu § 397 bleibt).
* **OGH RS0107396** (`ECLI:AT:OGH0002:1997:RS0107396`, 13Os69/97 (13Os73/97); 14Os136/08v; 14Os104/09i; 15Os40/10m; 15Os54/10w; 15Os1/11b; 15Os64/11t; 15Os73/11s; 15Os115/11t; 11Os102/14f; 14Os143/14g; 11Os119/23v (11Os120/23s; 11Os121/23p); 12Os2/26z (12Os3/26x); 2026-03-24; zu § 397): »Den Gesetzen sind Rechtsmittel gegen Entscheidungen von Rechtsmittelgerichten - mit hier nicht zutreffenden Ausnahmen - sowie gegen eine Strafvollzugsanordnung (siehe § 7 Abs 2 StVG) fremd.« Gerechnet in `VollstreckungStrafurteil.rechtsmittelGegen` (kein Rechtsmittel gegen die Strafvollzugsanordnung und gegen Entscheidungen von Rechtsmittelgerichten).
* **OGH RS0096981** (`ECLI:AT:OGH0002:1975:RS0096981`, 13Os173/75; 11Os156/78 (11Os157/78); 9Os169/78 (9Os170/78); 9Os3/84; 1984-01-17; zu § 397): »Gesetzesverletzung, die im Wege einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes wahrgenommen wird, wenn Strafurteil nach Rechtskraft nicht ungesäumt in Vollzug gesetzt und dadurch der Verurteilte über die Dauer der verhängten Strafe hinaus in Untersuchungshaft behalten wurde.« Gerechnet in `nichtigkeitsbeschwerdeZurWahrungBeiVerzoegertemVollzug`.
* **OGH RS0098798** (`ECLI:AT:OGH0002:1950:RS0098798`, 3Os124/50 (3Os125/50); 15Os65/91; 1991-06-27; zu § 397): »Die Rechtsmittelbelehrung ist Voraussetzung für den Eintritt der Rechtskraft; die Rechtskraft des Urteils wiederum ist Voraussetzung für den Strafaufschub.« Gerechnet in `rechtskraftNoetigeVoraussetzungen` (die Rechtsmittelbelehrung ist Voraussetzung der Rechtskraft).
* **OGH RS0101524** (`ECLI:AT:OGH0002:1978:RS0101524`, 12Os70/78; 1978-04-27; zu § 398): »Keine Rechtskraft bei einem Zustellmangel.« Gerechnet in `rechtskraftNoetigeVoraussetzungen` (kein Eintritt der Rechtskraft bei Zustellmangel).
* **OGH RS0090527** (`ECLI:AT:OGH0002:1983:RS0090527`, 11Os18/83; 8ObA2160/96x; 9ObA205/02s; 12Os73/02; 2003-06-05; zu § 398): »Die Rechtsfolge des Amtsverlusts tritt mit Rechtskraft der entsprechenden Verurteilung ex lege ein, ohne daß es einer Feststellungsentscheidung des Gerichts bedarf.« Gerechnet in `amtsverlustMitRechtskraft` (Amtsverlust ex lege mit der Rechtskraft).
* **OGH RS0090525** (`ECLI:AT:OGH0002:1983:RS0090525`, 11Os18/83; 1983-02-23; zu § 398): »Wird in einem die Voraussetzungen des § 27 Abs 1 StGB erfüllenden Urteil eine bedingte Nachsicht des Amtsverlusts nicht ausgesprochen, dann ist mit Urteilsrechtskraft das Dienstverhältnis des verurteilten Beamten aufgelöst. Eine nachträgliche beschlußmäßig bedingte Nachsicht dieser Rechtsfolge ist unzulässig und zudem wirkungslos.« Gerechnet in `amtsverlustMitRechtskraft` und `nachtraeglicheNachsichtDesAmtsverlusts`.
* **OGH RS0091624** (`ECLI:AT:OGH0002:1978:RS0091624`, 10Os91/77; 13Os114/14k; 13Os4/15k; 11Os53/18f; 14Os131/20a; 14Os1/21k; 12Os141/20g; 12Os132/21k; 12Os105/22s; 13Os121/22a; 14Os16/23v; 13Os56/23v; 12Os81/23p; 13Os79/23a; 12Os122/23t; 14Os124/23a (14Os5/24b); 12Os132/24i; 12Os22/25i; 12Os144/25f; 14Os18/26t; 2026-04-21; zu § 400): »Die Vorhaft ist, auch wenn der OGH die Strafe neu bemisst, nur bis zum Urteil I. Instanz anzurechnen; die folgende Haft ist nach § 400 StPO anzurechnen.« Gerechnet in `anrechnungsweg` (Vorhaft nur bis zum Urteil erster Instanz im Urteil, die folgende Haft nach § 400).
* **OGH RS0091596** (`ECLI:AT:OGH0002:1987:RS0091596`, 11Os88/86; 11Os143/87; 1987-12-22; zu § 400): »Über die Anrechnung einer vom Verurteilten nach der Fällung des Urteils erster Instanz in Vorhaft zugebrachten Zeit (sogenannte Zwischenhaft) ist nicht im Urteil, sondern mit (gesondertem) Beschluß zu entscheiden (§ 400 StPO).« Gerechnet in `anrechnungsweg` (Zwischenhaft nicht im Urteil, sondern mit gesondertem Beschluss).
* **OGH RS0097168** (`ECLI:AT:OGH0002:1987:RS0097168`, 11O143/87; 1987-12-22; zu § 400): »Der Zeitraum zwischen der Urteilsverkündung und dem Ende der Hauptverhandlung ist im Rahmen der Beschlußfassung nach dem § 400 StPO zu berücksichtigen.« Gerechnet in `anrechnungsweg` (der Zeitraum zwischen Urteilsverkündung und Ende der Hauptverhandlung zählt für den Beschluss nach § 400).
* **OGH RS0091607** (`ECLI:AT:OGH0002:1979:RS0091607`, 12Os49/79; 1979-06-21; zu § 400): »Die "Zwischenhaft" gemäß § 400 StPO ist "Vorhaft" gemäß § 38 StGB, weshalb diese Gesetzbestimmung auch auf die "Zwischenhaft" uneingeschränkt Anwendung findet.« Gerechnet in `vorhaftNach38` (Zwischenhaft ist Vorhaft nach § 38 StGB).
* **OGH RS0101533** (`ECLI:AT:OGH0002:1977:RS0101533`, 12Os178/77; 1977-12-01; zu § 400): »Es besteht keine Möglichkeit gemäß § 400 StPO, eine aus Anlaß der Strafverfolgung verhängte verwaltungsbehördlichen Haft (hier: Schubhaft) nachträglich anzurechnen.« Gerechnet in `anrechnungsweg` und `vorhaftNach38` (Schubhaft nicht nachträglich anrechenbar).
* **OGH RS0091555** (`ECLI:AT:OGH0002:1993:RS0091555`, 14Os10/93; 12Os52/93; 14Os131/93; 11Os123/93; 15Os140/94; 11Os85/95; 11Os32/97; 11Os124/97; 14Os45/98; 13Os30/07x; 14Os81/16t; 2016-10-20; zu § 400): »Die unterbliebene Anrechnung einer Vorhaft kann - ausgenommen die Möglichkeiten des § 400 StPO - nur mit Berufung geltend gemacht werden (§ 283 Abs 2 StPO). Eine Urteilsnichtigkeit stellt ein solcher Fehler nicht (mehr) dar.« Gerechnet in `rechtsbehelfBeiFehler` (unterbliebene Anrechnung der Vorhaft: Berufung, nicht Urteilsnichtigkeit).
* **OGH RS0091280** (`ECLI:AT:OGH0002:1995:RS0091280`, 14Os57/95; 1995-06-13; zu § 400): »Eine Vorhaftanrechnung gemäß § 38 StGB (oder die Anrechnung einer im Ausland verbüßten Strafe gemäß § 66 StGB) hat auf die Strafe(n) unabhängig davon zu erfolgen, ob und in welchem Umfang deren bedingte Nachsicht gemäß §§ 43, 43 a StGB gewährt wird. Wird die Vorhaft darnach rechtsirrtümlich nur auf den unbedingten Teil einer Freiheitsstrafe angerechnet, so kann auch dieser Fehler gemäß § 400 Abs 2 StPO korrigiert werden. Der Nichtigkeitsgrund des § 281 Abs 1 Z 11 (§ 345 Abs 1 Z 13) StPO wird auch durch einen solchen rechtsirrtümlichen Strafausspruch nicht bewirkt, weil die als Verfahrensvereinfachung gedachten Vorschriften der §§ 283 Abs 2 zweiter Satz, 400 Abs 2 StPO nicht danach unterscheiden, ob die unterbliebene oder fehlerhafte Anrechnung einer Vorhaft (oder einer im Ausland verbüßten Strafe) auf einem rechtlichen oder tatsächlichen Versehen beruht.« Gerechnet in `rechtsbehelfBeiFehler` (rechtsirrtümliche Anrechnung nur auf den unbedingten Teil: Beschluss nach Abs 2, keine Nichtigkeit).
* **OGH RS0096668** (`ECLI:AT:OGH0002:1991:RS0096668`, 13Os66/91; 12Os91/91; 13Os91/91 (13Os92/91); 1991-11-20; zu § 400): »Nichtigkeitsbeschwerde zur Wahrung des Gesetzes (auch) gegen eine unrichtige Vorhaftanrechnung.« Gerechnet in `rechtsbehelfBeiFehler` (Nichtigkeitsbeschwerde zur Wahrung des Gesetzes).
* **OGH RS0091149** (`ECLI:AT:OGH0002:1983:RS0091149`, 13Os204/83; 1983-12-29; zu § 400): »Die Rüge der Nichtanrechnung einer nach dem angefochtenen Urteil erlittenen Untersuchungshaft ist (als Neuerung) unzulässig.« Gerechnet in `rechtsbehelfBeiFehler` (Rüge der nach dem Urteil erlittenen und nicht angerechneten Haft als Neuerung unzulässig; Altersvermerk: von 1983, zur damaligen Fassung; der Rechtssatz nennt kein Rechtsmittel und sagt zur Berufung nichts, daher dort nicht geregelt).

Gelesen und nicht übernommen:
* **§ 396:** RS0101513 (OGH, 1989; Ratengesuch nach Widerruf der bedingten Strafnachsicht: gerechnet in `StPO.ZahlungsaufschubGeldstrafe` bei § 409a, dem Ort der Zuständigkeit für den Zahlungsaufschub).
* **§ 397:** RS0087375 (OGH, 1971; Beginn des einmonatigen oder einjährigen Strafaufschubs nach § 6 Abs 1 StVG: Strafvollzugsgesetz, in den Modulen zum Strafvollzug), RS0086145 (OGH, 1981; Anrechnung von Vorhaft und Zwischenhaft bei Finanzvergehen: Finanzstrafgesetz, anderes Gesetz).
* **§ 398:** RS0096491 (OGH, 1957; Beschwerde gegen Entscheidungen des Gerichtshofpräsidenten über die Haftfähigkeit: früherer Text der Bestimmung und frühere Gerichtsorganisation, Altersvermerk), RS0059645 (OGH, 1959; Strafvollzugshemmung und Strafunterbrechung nach den aufgehobenen §§ 398 und 401a: Altersvermerk), RS0096359 (OGH, 1954; Vorsteher des Gerichts als unabhängiger Richter, Beschwerde nach § 398: früherer Text, Altersvermerk).
* **§ 399:** RS0132921 (OGH, 2019; ein Polizeiamtsarzt ist auch ohne Dienstverhältnis zur Behörde Beamter nach § 74 Abs 1 Z 4 StGB: der Beamtenbegriff ist Gegenstand von `StGB.Begriffsbestimmungen`; die dortige Begriffsbestimmung fragt nicht nach einem Dienstverhältnis).
* **§ 401 und § 401a (aufgehoben):** RS0101534, RS0101538, RS0097886, RS0101545, RS0101544, RS0101554, RS0101551 und RS0101547 (OGH, 1921 bis 1965; Strafaufschub und Strafunterbrechung nach den durch BGBl. Nr. 145/1969 aufgehobenen §§ 401 und 401a: Altersvermerk, der Strafaufschub und die Unterbrechung des Vollzugs regelt heute das Strafvollzugsgesetz).

## Spannungen

### § 397 Satz 4: Anordnung des Vollzugs durch den Vorsitzenden des erkennenden Gerichts (Wortlaut) und das Widerrufsgericht (Rechtssatz)
**Art:** Ergänzung

**Wortlaut:** § 397 Satz 4: „Die Anordnung des Vollzuges des Strafurteiles steht dem Vorsitzenden des erkennenden Gerichtes zu.“

**Rechtsprechung:** OLG Wien RW0000944 (`ECLI:AT:OLG0009:2017:RW0000944`): Wird gleichzeitig mit dem Urteil ein Widerrufsbeschluss gefasst, ist das den Widerruf aussprechende Gericht auch erkennendes Gericht im Sinn des § 397, sodass diesem auch die Anordnung des Vollzugs der Widerrufsentscheidung obliegt. OGH RS0101517: Das über den Widerruf der bedingten Strafnachsicht erkennende Gericht hat auch den Vollzug der Strafe ungesäumt anzuordnen.

**Modell:** Der Text nennt nur das erkennende Gericht; die Rechtssätze ordnen auch den Vollzug der Widerrufsentscheidung dem Vorsitzenden des widerrufenden Gerichts zu. Das Modell führt beide als hinreichende Anlässe (`vollzugsanordnungDurchVorsitzenden`). Der zweite Teil von RW0000944 (§ 39 Abs 1 SMG bei Strafe über drei Jahren) betrifft das Suchtmittelgesetz und ist nicht übernommen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Rechtzeitig und von einem hiezu Berechtigten ergriffenes Rechtsmittel‘ (§ 397 Satz 1):** Wer zum Rechtsmittel berechtigt ist, regeln die §§ 282 und 283 (`StPO.RechtsmittelBerechtigte`); das Modell trägt das Ergebnis als Eingabe.
* **‚Gesetzliches Hindernis‘ (§ 397 Satz 1):** Welche Hindernisse das sind, nennt der Satz nur beispielhaft; das Modell führt das Hindernis als Wertung (Eingabe).
* **‚Nur mit Berufung‘ und § 283 Abs 2 Satz 2 (RS0091555):** Die Berufung wegen unterbliebener Vorhaft ist nach § 283 Abs 2 nur zugleich aus anderen Gründen möglich (Eingabe, ob die Berufung zugleich aus anderen Gründen erhoben wird); sonst ist sie ausgeschlossen. Der Beschluss nach § 400 Abs 2 besteht daneben immer.
* **‚Wenn nichts anderes bestimmt ist‘ (§ 398 Satz 1):** Welche Rechtswirkungen anders bestimmt sind, sagt der Satz nicht; das Modell führt es als Wertung (Eingabe).
* **‚Sobald es rechtskräftig wurde‘ (§ 399):** Der Zeitpunkt der Bekanntmachung ist nicht näher bestimmt; das Modell rechnet nur, dass sie nach der Rechtskraft zu erfolgen hat.
* **‚Nach Maßgabe des § 270 Abs 3‘ (§ 400 Abs 2 Satz 3):** Die Beschwerde richtet sich nach dem dort bestimmten Rechtsmittelweg; das Modell trägt nur, dass sie zulässig ist.

## Befunde

* **Freispruch (`freispruch_beispiele`):** Der verhaftete Freigesprochene ist sogleich freizulassen, außer ein Rechtsmittel mit aufschiebender Wirkung oder ein anderer gesetzlicher Grund steht entgegen (Wertung).
* **Vollzug (`vollzug_beispiele`):** Die Nichtigkeitsbeschwerde steht dem Vollzug immer entgegen (Eingabe der Anmeldung in `vollzugAnzuordnen`, Satz `nichtigkeitsbeschwerde_hemmt_vollzug_immer`); ohne Hindernis und ohne Rechtsmittel mit aufschiebender Wirkung ist ungesäumt zu vollziehen; die Strafvollzugsanordnung ist nicht anfechtbar.
* **Rechtswirkung (`rechtswirkung_beispiele`):** Der Amtsverlust tritt erst mit der Rechtskraft ein und nicht, wenn die bedingte Nachsicht ausgesprochen ist; die Rechtskraft setzt ordnungsgemäße Zustellung und Rechtsmittelbelehrung voraus.
* **Anrechnung (`anrechnung_beispiele`):** Zwischenhaft ist Vorhaft und mit Beschluss anzurechnen; Schubhaft nicht; eine Berichtigung zum Nachteil des Angeklagten nur vor der Rechtskraft; die Rechtsbehelfe je Fehlerart (die Berufung nur zugleich aus anderen Gründen, Satz `bruecke_berufung_oder_beschluss`).
* **Mitteilungen (`mitteilungen_beispiele`):** Dienststellenleiter, zuständige Stelle und Fremdenpolizeibehörde sind nach Rechtskraft oder Verurteilung zu verständigen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Tage sind Zahlen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 73 Mutanten, 66 gültig, 63 getötet, 3 überlebt, 7 ungültig. Die 3 Überlebenden sind gleichwertig: In `freilassungNachFreispruch`, `vollzugAnzuordnen` und `bekanntmachungAnDenLeiterDerDienststelle` sind Operanden von `Wertung.oder` bzw. `Wertung.und` vertauscht (kommutativ). Sätze ohne brechenden Mutanten: keine (`bruecke_berufung_oder_beschluss` ist jetzt ein Allsatz über `rechtsbehelfBeiFehler` und `anrechnungMitBerufung` und wird von Mutanten gebrochen). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `VollstreckungStrafurteil.rechtsmittelGegen`, `vorhaftNach38`.

## Nicht modelliert

* @nicht-modelliert p397/t1/satz5: Fundstellenvermerk „(BGBl. Nr. 145/1969, Art. II Z. 5)“ ohne Rechtsinhalt.
* @nicht-modelliert p398/t1/satz2: Fundstellenvermerk „(BGBl. Nr. 423/1974, Art. I Z. 112)“ ohne Rechtsinhalt.
* @nicht-modelliert p401/t1: § 401 ist aufgehoben (BGBl. Nr. 145/1969, Art. II Z. 6), ohne Rechtsinhalt.
* @nicht-modelliert p401a/t1: § 401a ist aufgehoben (BGBl. Nr. 145/1969, Art. II Z. 6), ohne Rechtsinhalt.
* @nicht-modelliert p402/t1/satz3: Fundstellenvermerk „(BGBl. Nr. 145/1969, Art. II Z. 7)“ ohne Rechtsinhalt.
* @nicht-modelliert p403/t1: § 403 ist aufgehoben (BGBl. Nr. 75/1968, Art. IV Z. 2), ohne Rechtsinhalt.
* @nicht-modelliert p404/t1: § 404 ist aufgehoben (BGBl. Nr. 75/1968, Art. IV Z. 2), ohne Rechtsinhalt.
* @nicht-modelliert p405/t1/satz1: Verweisung auf besondere Gesetze (das Strafvollzugsgesetz) für den Vollzug der Freiheitsstrafen; der Satz nennt weder Voraussetzung noch Höhe noch Frist, die Regeln stehen in den `StVG`-Modulen, ohne eigene Rechenregel.
* @nicht-modelliert p405/t1/satz2: Fundstellenvermerk „(BGBl. Nr. 145/1969, Art. II Z. 8)“ ohne Rechtsinhalt.
* @nicht-modelliert p406/t1: § 406 ist aufgehoben (BGBl. Nr. 145/1969, Art. II Z. 9), ohne Rechtsinhalt.
* @nicht-modelliert p407/t1/satz2: Fundstellenvermerk „(BGBl. Nr. 423/1974, Art. I Z. 114)“ ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 396 bis 407 StPO, OGH RS0099952, RS0099978, RS0053388, RS0101517, RS0107396, RS0096981, RS0098798, RS0101524, RS0090527, RS0090525, RS0091624, RS0091596, RS0097168, RS0091607, RS0101533, RS0091555, RS0091280, RS0096668, RS0091149, OLG RW0000944 | `freispruch_beispiele`, `vollzug_beispiele`, `rechtswirkung_beispiele`, `anrechnung_beispiele`, `mitteilungen_beispiele`, `amtsverlust_nur_mit_rechtskraft`, `nichtigkeitsbeschwerde_hemmt_vollzug_immer`, `bruecke_berufung_oder_beschluss`, `bruecke_amtsverlust`

namespace AustrianLawLean.StPO.VollstreckungStrafurteil

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.StGB.Amtsverlust (Verurteilung amtsverlustTritt)
open AustrianLawLean.StGB.Begriffsbestimmungen (Traeger beamter)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 396: Freilassung und Verständigungen nach Freispruch -/

/-- § 396 Abs 1: Jeder durch ein Urteil freigesprochene Angeklagte ist, wenn er verhaftet ist, sogleich nach der Verkündung des Urteils in Freiheit zu setzen; es sei denn, dass die Ergreifung eines Rechtsmittels mit aufschiebender Wirkung oder andere gesetzliche Gründe seine fernere Verwahrung nötig machten. Pflicht (`besteht`), wenn weder ein Rechtsmittel mit aufschiebender Wirkung noch ein anderer Grund steht (beide `nein`); ist einer `ja`, `ausgeschlossen`; offen bleibt offen, aber ein feststehender Hinderungsgrund schlägt offen. Ist der Angeklagte nicht freigesprochen oder nicht verhaftet, sagt die Bestimmung nichts.
    * @key p396/abs1 -/
def freilassungNachFreispruch (freigesprochen verhaftet : Bool) (rechtsmittelMitAufschiebenderWirkung andereGesetzlicheGruende : Wertung) : Ausgang :=
  if freigesprochen && verhaftet then
    match Wertung.oder rechtsmittelMitAufschiebenderWirkung andereGesetzlicheGruende with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  else .nichtGeregelt

/-- § 396 Abs 2: Der auf freiem Fuß befindliche Angeklagte ist von der Rechtskraft zu verständigen, sobald der Ankläger ein angemeldetes Rechtsmittel zurückgezogen hat (Pflicht, sobald beides zutrifft).
    * @key p396/abs2 -/
def verstaendigungVonDerRechtskraft (aufFreiemFuss anklaegerHatAngemeldetesRechtsmittelZurueckgezogen : Bool) : Ausgang :=
  hinreichend (aufFreiemFuss && anklaegerHatAngemeldetesRechtsmittelZurueckgezogen)

/-- § 396 Abs 3: Die Kriminalpolizei ist durch das Gericht, das in erster Instanz entschieden hat, von der Einstellung des Verfahrens sowie von einem Freispruch zu verständigen (Pflicht bei Einstellung oder Freispruch).
    * @key p396/abs3 -/
def verstaendigungDerKriminalpolizei (verfahrenEingestellt freigesprochen : Bool) : Ausgang :=
  hinreichend (verfahrenEingestellt || freigesprochen)

/-! ## § 397: Vollzug des Strafurteils -/

/-- Rechtsprechung (RS0099952, RS0099978) zu § 397 Satz 1: Die Nichtigkeitsbeschwerde steht der Strafvollstreckung immer entgegen; schon der Anmeldung kommt schlechthin aufschiebende Wirkung zu, ohne zu unterscheiden, in welchem Umfang das Strafurteil bekämpft wird, auch wenn sich die Anmeldung auf die Anordnung der Anstaltsunterbringung beschränkt (Vollzug `ausgeschlossen`). Ist keine Nichtigkeitsbeschwerde angemeldet, folgt daraus nichts (`nichtGeregelt`). Wirkt in `vollzugAnzuordnen`.
    * Rechtsprechung zu § 397. -/
def nichtigkeitsbeschwerdeHemmtVollzug (nichtigkeitsbeschwerdeAngemeldet : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeAngemeldet then .ausgeschlossen else .nichtGeregelt

/-- § 397 Satz 1 mit RS0053388, RS0099952 und RS0099978: Jedes Strafurteil ist ungesäumt in Vollzug zu setzen, sobald feststeht, dass der Vollstreckung kein gesetzliches Hindernis und insbesondere kein rechtzeitig und von einem hiezu Berechtigten ergriffenes Rechtsmittel entgegensteht, dem das Gesetz aufschiebende Wirkung beimisst. Pflicht (`besteht`), wenn weder Hindernis noch ein solches Rechtsmittel besteht (beide `nein`); sonst `ausgeschlossen`, offen bleibt offen. Eine angemeldete Nichtigkeitsbeschwerde hemmt den Vollzug immer (`nichtigkeitsbeschwerdeHemmtVollzug`, `ausgeschlossen`), unabhängig von der Wertung zum Rechtsmittel mit aufschiebender Wirkung. Eine Weisung in einer Gnadensache, die Strafe vorläufig nicht zu vollziehen, bindet den Richter (Strafvollstreckung und Gnadenverfahren sind Justizverwaltungssachen): dann ist der Vollzug `ausgeschlossen`.
    * @key p397/t1/satz1 -/
def vollzugAnzuordnen (gesetzlichesHindernis rechtsmittelMitAufschiebenderWirkung : Wertung) (gnadenweisungNichtZuVollziehen nichtigkeitsbeschwerdeAngemeldet : Bool) : Ausgang :=
  if gnadenweisungNichtZuVollziehen || nichtigkeitsbeschwerdeHemmtVollzug nichtigkeitsbeschwerdeAngemeldet == .ausgeschlossen then .ausgeschlossen
  else match Wertung.oder gesetzlichesHindernis rechtsmittelMitAufschiebenderWirkung with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Rechtsprechung (RS0096981) zu § 397 Satz 1: Eine Gesetzesverletzung, die darin liegt, dass ein Strafurteil nach Rechtskraft nicht ungesäumt in Vollzug gesetzt und der Verurteilte dadurch über die Dauer der verhängten Strafe hinaus in Untersuchungshaft behalten wurde, wird im Weg einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes wahrgenommen (Befugnis, `besteht`, wenn alle drei Umstände zutreffen).
    * Rechtsprechung zu § 397. -/
def nichtigkeitsbeschwerdeZurWahrungBeiVerzoegertemVollzug (rechtskraeftig vollzugNichtUngesaeumtAngeordnet ueberDieStrafdauerInHaftBehalten : Bool) : Ausgang :=
  hinreichend (rechtskraeftig && vollzugNichtUngesaeumtAngeordnet && ueberDieStrafdauerInHaftBehalten)

/-- § 397 Satz 2 und 3: Ist ein Rechtsmittel zugunsten des verhafteten Angeklagten von Personen ergriffen worden, die dazu gegen seinen Willen nicht berechtigt sind, ist der Angeklagte davon in Kenntnis zu setzen und über den dadurch herbeigeführten Aufschub der Strafvollstreckung zu belehren; dasselbe hat zu geschehen, wenn zweifelhaft ist, ob der verhaftete Angeklagte der Einlegung des Rechtsmittels durch seinen Verteidiger zugestimmt hat (Pflicht, `besteht`, bei einer der beiden Lagen und Verhaftung).
    * @key p397/t1/satz2
    * @key p397/t1/satz3 -/
def belehrungUeberAufschub (verhaftet rechtsmittelVonNichtBerechtigtenGegenDenWillen zustimmungZweifelhaft : Bool) : Ausgang :=
  hinreichend (verhaftet && (rechtsmittelVonNichtBerechtigtenGegenDenWillen || zustimmungZweifelhaft))

/-- Wer den Vollzug anordnet. -/
inductive Gericht where
  /-- Das erkennende Gericht, das das Urteil gefällt hat (§ 397 Satz 4). -/
  | erkennendesGericht
  /-- Das Gericht, das den Widerruf der bedingten Nachsicht oder der bedingten Entlassung ausgesprochen hat (RS0101517, RW0000944). -/
  | widerrufsgericht
  deriving DecidableEq, Repr

/-- § 397 Satz 4 mit RS0101517 und RW0000944: Die Anordnung des Vollzugs steht dem Vorsitzenden des erkennenden Gerichts zu; das über den Widerruf erkennende Gericht ordnet den Vollzug der Strafe ebenfalls ungesäumt an, auch wenn der Widerrufsbeschluss gleichzeitig mit dem Urteil gefasst wurde (dann ist es zugleich das erkennende Gericht). Hinreichend: Zuständig ist der Vorsitzende dieses Gerichts (`besteht`); für das andere Gericht sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p397/t1/satz4 -/
def vollzugsanordnungDurchVorsitzenden (g : Gericht) (gerichtHatDasUrteilGefaellt gerichtHatDenWiderrufAusgesprochen : Bool) : Ausgang :=
  match g with
  | .erkennendesGericht => hinreichend gerichtHatDasUrteilGefaellt
  | .widerrufsgericht => hinreichend gerichtHatDenWiderrufAusgesprochen

/-- Die Entscheidungen, gegen die sich die Frage eines Rechtsmittels stellt (RS0107396). -/
inductive Entscheidung where
  /-- Eine Strafvollzugsanordnung (§ 7 Abs 2 StVG). -/
  | strafvollzugsanordnung
  /-- Die Entscheidung eines Rechtsmittelgerichts. -/
  | entscheidungEinesRechtsmittelgerichts
  /-- Eine andere Entscheidung. -/
  | andere
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0107396) zu § 397: Den Gesetzen sind Rechtsmittel gegen Entscheidungen von Rechtsmittelgerichten (mit hier nicht zutreffenden Ausnahmen) sowie gegen eine Strafvollzugsanordnung fremd (`ausgeschlossen`). Für die Entscheidung eines Rechtsmittelgerichts gilt das, wenn keine Ausnahme vorliegt (Wertung `nein`); liegt eine Ausnahme vor, `nichtGeregelt`.
    * Rechtsprechung zu § 397. -/
def rechtsmittelGegen (e : Entscheidung) (ausnahme : Wertung) : Ausgang :=
  match e with
  | .strafvollzugsanordnung => .ausgeschlossen
  | .entscheidungEinesRechtsmittelgerichts =>
    match ausnahme with
    | .nein => .ausgeschlossen
    | .ja => .nichtGeregelt
    | .offen => .offen
  | .andere => .nichtGeregelt

/-! ## § 398: Rechtswirkungen und Rechtskraft -/

/-- § 398 Satz 1: Jede Rechtswirkung eines Strafurteils beginnt, wenn nichts anderes bestimmt ist, mit seiner Rechtskraft: Vor der Rechtskraft tritt keine Rechtswirkung ein (`ausgeschlossen`), wenn nichts anderes bestimmt ist (Wertung `nein`); ist anderes bestimmt, sagt der Satz nichts (`nichtGeregelt`); nach der Rechtskraft sagt er nichts (`nichtGeregelt`).
    * @key p398/t1/satz1 -/
def rechtswirkungVorRechtskraft (rechtskraeftig : Bool) (anderesBestimmt : Wertung) : Ausgang :=
  if rechtskraeftig then .nichtGeregelt
  else match anderesBestimmt with
    | .nein => .ausgeschlossen
    | .ja => .nichtGeregelt
    | .offen => .offen

/-- Rechtsprechung (RS0098798, RS0101524) zu § 398 Satz 1: Die Rechtsmittelbelehrung ist Voraussetzung für den Eintritt der Rechtskraft; bei einem Zustellmangel tritt keine Rechtskraft ein (notwendige Bedingungen: fehlt eine, `ausgeschlossen`; sind sie erfüllt, folgt die Rechtskraft daraus allein nicht, `nichtGeregelt`).
    * Rechtsprechung zu § 398. -/
def rechtskraftNoetigeVoraussetzungen (zustellmangel rechtsmittelbelehrungUnterblieben : Bool) : Ausgang :=
  if zustellmangel || rechtsmittelbelehrungUnterblieben then .ausgeschlossen else .nichtGeregelt

/-- § 398 Satz 1 mit RS0090527 und RS0090525: Die Rechtsfolge des Amtsverlusts tritt mit Rechtskraft der Verurteilung ex lege ein, ohne dass es einer Feststellung des Gerichts bedarf; wird in einem die Voraussetzungen des § 27 Abs 1 StGB erfüllenden Urteil eine bedingte Nachsicht des Amtsverlusts nicht ausgesprochen, ist mit der Rechtskraft das Dienstverhältnis des Beamten aufgelöst. Vor der Rechtskraft ist der Eintritt `ausgeschlossen`; nach ihr gilt `StGB.Amtsverlust.amtsverlustTritt` (hinreichend).
    * @key p398/t1/satz1 -/
def amtsverlustMitRechtskraft (rechtskraeftig : Bool) (v : Verurteilung) (bedingtNachgesehen : Wertung) : Ausgang :=
  if !rechtskraeftig then .ausgeschlossen else vonWertungHinreichend (amtsverlustTritt v bedingtNachgesehen)

/-- Rechtsprechung (RS0090525) zu § 398 Satz 1: Eine nachträgliche bedingte Nachsicht des Amtsverlusts durch Beschluss ist unzulässig und wirkungslos, wenn sie im Urteil nicht ausgesprochen wurde (`ausgeschlossen`).
    * Rechtsprechung zu § 398. -/
def nachtraeglicheNachsichtDesAmtsverlusts (imUrteilNichtAusgesprochen : Bool) : Ausgang :=
  if imUrteilNichtAusgesprochen then .ausgeschlossen else .nichtGeregelt

/-! ## § 399: Urteile gegen Beamte -/

/-- § 399: Jedes Urteil gegen einen Beamten (§ 74 Abs 1 Z 4 StGB) ist, sobald es rechtskräftig wurde, dem Leiter der Dienststelle bekanntzumachen (Pflicht, `besteht`, bei rechtskräftigem Urteil gegen einen Beamten; die Beamteneigenschaft folgt `StGB.Begriffsbestimmungen.beamter`, offen bleibt offen).
    * @key p399/t1 -/
def bekanntmachungAnDenLeiterDerDienststelle (rechtskraeftig : Bool) (istBeamter : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool rechtskraeftig) istBeamter)

/-! ## § 400: Anrechnung der Zwischenhaft -/

/-- Die Haftzeiten, über deren Anrechnung zu entscheiden ist. -/
inductive Haftzeit where
  /-- Die Vorhaft bis zum Urteil erster Instanz (RS0091624). -/
  | haftBisZumUrteilErsterInstanz
  /-- Die Zeit nach der Fällung des Urteils erster Instanz in Vorhaft (Zwischenhaft, Abs 1). -/
  | zwischenhaft
  /-- Der Zeitraum zwischen der Urteilsverkündung und dem Ende der Hauptverhandlung (RS0097168). -/
  | zeitBisZumEndeDerHauptverhandlung
  /-- Eine aus Anlass der Strafverfolgung verhängte verwaltungsbehördliche Haft, etwa Schubhaft (RS0101533). -/
  | schubhaft
  deriving DecidableEq, Repr

/-- Wie eine Haftzeit angerechnet wird. -/
inductive Anrechnungsweg where
  /-- Im Urteil. -/
  | imUrteil
  /-- Mit gesondertem Beschluss nach § 400. -/
  | beschlussNach400
  deriving DecidableEq, Repr

/-- § 400 Abs 1 mit RS0091624, RS0091596, RS0097168, RS0101533: Die Vorhaft bis zum Urteil erster Instanz ist im Urteil anzurechnen, auch wenn der Oberste Gerichtshof die Strafe neu bemisst; über die Anrechnung der nach der Fällung des Urteils erster Instanz in Vorhaft zugebrachten Zeit (Zwischenhaft) und des Zeitraums zwischen Urteilsverkündung und Ende der Hauptverhandlung entscheidet der Vorsitzende des Gerichts erster Instanz mit gesondertem Beschluss, nicht im Urteil. Eine verwaltungsbehördliche Haft (Schubhaft) kann nachträglich nicht angerechnet werden (`none`).
    * @key p400/abs1 -/
def anrechnungsweg : Haftzeit → Option Anrechnungsweg
  | .haftBisZumUrteilErsterInstanz => some .imUrteil
  | .zwischenhaft | .zeitBisZumEndeDerHauptverhandlung => some .beschlussNach400
  | .schubhaft => none

/-- Rechtsprechung (RS0091607, RS0101533) zu § 400: Die Zwischenhaft nach § 400 ist Vorhaft nach § 38 StGB, weshalb die Bestimmung des § 38 StGB uneingeschränkt auf sie anzuwenden ist (`besteht`); die Schubhaft ist nicht anrechenbar (`ausgeschlossen`).
    * Rechtsprechung zu § 400. -/
def vorhaftNach38 : Haftzeit → Ausgang
  | .haftBisZumUrteilErsterInstanz | .zwischenhaft | .zeitBisZumEndeDerHauptverhandlung => .besteht
  | .schubhaft => .ausgeschlossen

/-- § 400 Abs 2 Satz 1: Einen Beschluss nach Abs 1 hat der Vorsitzende auf Antrag oder von Amts wegen auch dann zu fassen, wenn im Urteil die Anrechnung einer Vorhaft oder einer im Ausland verbüßten Strafe (§ 66 StGB) unterblieben ist (Pflicht, `besteht`, wenn die Anrechnung im Urteil unterblieben ist).
    * @key p400/abs2/satz1 -/
def beschlussBeiUnterbliebenerAnrechnung (anrechnungImUrteilUnterblieben : Bool) : Ausgang := hinreichend anrechnungImUrteilUnterblieben

/-- § 400 Abs 2 Satz 2: Ist eine Anrechnung fehlerhaft erfolgt, hat sie der Vorsitzende jederzeit zu berichtigen (§ 270 Abs 3), zum Nachteil des Angeklagten jedoch nur, solange das Urteil nicht rechtskräftig ist (Pflicht, `besteht`; zum Nachteil nach der Rechtskraft `ausgeschlossen`; ohne Fehler `nichtGeregelt`).
    * @key p400/abs2/satz2 -/
def berichtigung (anrechnungFehlerhaft zumNachteilDesAngeklagten rechtskraeftig : Bool) : Ausgang :=
  if !anrechnungFehlerhaft then .nichtGeregelt
  else if zumNachteilDesAngeklagten && rechtskraeftig then .ausgeschlossen else .besteht

/-- § 400 Abs 2 Satz 3: Die Abweisung eines darauf gerichteten Antrags sowie die vorgenommene Berichtigung können nach Maßgabe des § 270 Abs 3 mit Beschwerde angefochten werden (Befugnis, `besteht`, bei Abweisung oder Berichtigung).
    * @key p400/abs2/satz3 -/
def beschwerdeMoeglich (antragAbgewiesen berichtigungVorgenommen : Bool) : Ausgang :=
  hinreichend (antragAbgewiesen || berichtigungVorgenommen)

/-- Die Fehler bei der Anrechnung. -/
inductive Anrechnungsfehler where
  /-- Die Anrechnung der Vorhaft ist unterblieben (RS0091555). -/
  | vorhaftUnterblieben
  /-- Die Vorhaft wurde rechtsirrtümlich nur auf den unbedingten Teil einer Freiheitsstrafe angerechnet (RS0091280). -/
  | nurAufDenUnbedingtenTeilAngerechnet
  /-- Eine nach dem angefochtenen Urteil erlittene Haft wurde nicht angerechnet (RS0091149). -/
  | nachDemUrteilErlittenNichtAngerechnet
  deriving DecidableEq, Repr

/-- Die Rechtsbehelfe gegen eine unterbliebene oder fehlerhafte Anrechnung. -/
inductive Rechtsbehelf where
  /-- Die Berufung (§ 283 Abs 2). -/
  | berufung
  /-- Der Beschluss nach § 400 Abs 2. -/
  | beschlussNach400Abs2
  /-- Die Nichtigkeitsbeschwerde wegen Urteilsnichtigkeit. -/
  | nichtigkeitsbeschwerde
  /-- Die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes. -/
  | nichtigkeitsbeschwerdeZurWahrungDesGesetzes
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0091555, RS0091280, RS0096668, RS0091149) zu § 400: Eine unterbliebene Anrechnung der Vorhaft kann, ausgenommen die Möglichkeiten des § 400, nur mit Berufung geltend gemacht werden; Urteilsnichtigkeit ist sie nicht (mehr) (`ausgeschlossen`). Wird die Vorhaft rechtsirrtümlich nur auf den unbedingten Teil angerechnet, kann auch dieser Fehler nach § 400 Abs 2 korrigiert werden, der Nichtigkeitsgrund wird dadurch nicht bewirkt. Die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ist auch gegen eine unrichtige Vorhaftanrechnung zulässig. Die Berufung wegen unterbliebener Vorhaft ist nach § 283 Abs 2 Satz 2 nur zusammen mit anderen Berufungsgründen möglich (Eingabe, ob die Berufung zugleich aus anderen Gründen erhoben wird; sonst `ausgeschlossen`). Die Rüge der Nichtanrechnung einer nach dem angefochtenen Urteil erlittenen Haft ist nach RS0091149 (1983, zur damaligen Fassung) als Neuerung unzulässig; der Rechtssatz nennt kein Rechtsmittel und sagt zur Berufung nichts (`nichtGeregelt`), die Korrektur erfolgt mit Beschluss.
    * Rechtsprechung zu § 400. -/
def rechtsbehelfBeiFehler (f : Anrechnungsfehler) (b : Rechtsbehelf) (berufungZugleichAusAnderenGruenden : Bool) : Ausgang :=
  match f, b with
  | _, .nichtigkeitsbeschwerde => .ausgeschlossen
  | _, .beschlussNach400Abs2 => .besteht
  | _, .nichtigkeitsbeschwerdeZurWahrungDesGesetzes => .besteht
  | .vorhaftUnterblieben, .berufung =>
    match AustrianLawLean.StPO.RechtsmittelBerechtigte.anrechnungMitBerufung berufungZugleichAusAnderenGruenden with
    | .ausgeschlossen => .ausgeschlossen
    | _ => .besteht
  | .nachDemUrteilErlittenNichtAngerechnet, .berufung => .nichtGeregelt
  | .nurAufDenUnbedingtenTeilAngerechnet, .berufung => .nichtGeregelt

/-! ## § 402 und § 407: Mitteilungen -/

/-- § 402 Satz 1: Ist in einem Strafurteil auf den Verlust eines Rechts erkannt worden oder ist in einem Gesetz vorgesehen, dass die Verurteilung einen solchen Verlust nach sich zieht oder nach sich ziehen kann, hat das Strafgericht die rechtskräftige Verurteilung der in Betracht kommenden Stelle bekanntzumachen (Pflicht, `besteht`, bei Verlust und Rechtskraft).
    * @key p402/t1/satz1 -/
def bekanntmachungDesRechtsverlusts (verlustErkanntOderGesetzlichVorgesehen rechtskraeftig : Bool) : Ausgang :=
  hinreichend (verlustErkanntOderGesetzlichVorgesehen && rechtskraeftig)

/-- § 402 Satz 2: Eine Urteilsausfertigung ist der Stelle auf ihr Ersuchen zu übersenden, sofern ihr nicht schon nach anderen Bestimmungen eine zugestellt werden muss (Pflicht, `besteht`, bei Ersuchen ohne anderweitige Zustellpflicht).
    * @key p402/t1/satz2 -/
def urteilsausfertigungAufErsuchen (ersuchtDieStelle anderweitigeZustellpflicht : Bool) : Ausgang :=
  hinreichend (ersuchtDieStelle && !anderweitigeZustellpflicht)

/-- § 407 Satz 1: Von der Verurteilung einer Person, die nicht die österreichische Staatsbürgerschaft besitzt, ist die für die Ausübung der Fremdenpolizei zuständige Behörde unverzüglich zu verständigen (Pflicht, `besteht`, bei Verurteilung einer Person ohne österreichische Staatsbürgerschaft).
    * @key p407/t1/satz1 -/
def verstaendigungDerFremdenpolizei (verurteilt keineOesterreichischeStaatsbuergerschaft : Bool) : Ausgang :=
  hinreichend (verurteilt && keineOesterreichischeStaatsbuergerschaft)

/-! ## Sätze -/

/-- Der Amtsverlust tritt vor der Rechtskraft nie ein (§ 398 Satz 1), für jede Verurteilung und jede Eingabe. -/
theorem amtsverlust_nur_mit_rechtskraft (v : Verurteilung) (b : Wertung) : amtsverlustMitRechtskraft false v b = .ausgeschlossen := rfl

/-- Brücke zu `StGB.Amtsverlust`: Nach der Rechtskraft tritt der Amtsverlust im Modell genau dann ein (`besteht`), wenn ihn `StGB.Amtsverlust.amtsverlustTritt` bejaht (für jede Verurteilung und jede Eingabe). -/
theorem bruecke_amtsverlust (v : Verurteilung) (b : Wertung) :
    amtsverlustMitRechtskraft true v b = .besteht ↔ amtsverlustTritt v b = .ja := by
  unfold amtsverlustMitRechtskraft
  cases h : amtsverlustTritt v b <;> simp [vonWertungHinreichend]

/-- Ein rechtzeitig angemeldetes Rechtsmittel mit aufschiebender Wirkung schließt den Vollzug aus, für jede Eingabe des Hindernisses und der Gnadenweisung (§ 397 Satz 1). -/
theorem rechtsmittel_hemmt_vollzug (h : Wertung) (g n : Bool) : vollzugAnzuordnen h .ja g n = .ausgeschlossen := by
  cases h <;> cases g <;> cases n <;> rfl

/-- Der Vollzug ist nur dann anzuordnen, wenn weder ein Hindernis noch ein Rechtsmittel mit aufschiebender Wirkung vorliegt und keine Gnadenweisung besteht und keine Nichtigkeitsbeschwerde angemeldet ist (für alle Eingaben). -/
theorem vollzug_nur_ohne_hindernis (h r : Wertung) (g n : Bool) (hb : vollzugAnzuordnen h r g n = .besteht) : h = .nein ∧ r = .nein ∧ g = false ∧ n = false := by
  revert hb; cases h <;> cases r <;> cases g <;> cases n <;> decide

/-- Der Freigesprochene wird nie freigelassen, wenn ein Rechtsmittel mit aufschiebender Wirkung ergriffen ist (§ 396 Abs 1), für jede andere Eingabe. -/
theorem freilassung_nie_bei_rechtsmittel (a : Wertung) : freilassungNachFreispruch true true .ja a = .ausgeschlossen := by
  cases a <;> rfl

/-- Die Berichtigung zum Nachteil des Angeklagten ist nach der Rechtskraft immer ausgeschlossen (§ 400 Abs 2 Satz 2). -/
theorem berichtigung_nach_rechtskraft_nie_zum_nachteil : berichtigung true true true = .ausgeschlossen := rfl

/-- Brücke zu `RechtsmittelBerechtigte.anrechnungMitBerufung` (§ 283 Abs 2 Satz 2), für jeden Fehler und jede Eingabe: Die Berufung gegen die unterbliebene oder fehlerhafte Anrechnung `besteht` nur, wenn die Berufung zugleich aus anderen Gründen ergriffen wird (`anrechnungMitBerufung` nicht `ausgeschlossen`); der Beschluss nach § 400 Abs 2 `besteht` für jeden Fehler unabhängig davon. -/
theorem bruecke_berufung_oder_beschluss (f : Anrechnungsfehler) (z : Bool) :
    (rechtsbehelfBeiFehler f .berufung z = .besteht → AustrianLawLean.StPO.RechtsmittelBerechtigte.anrechnungMitBerufung z ≠ .ausgeschlossen) ∧
    rechtsbehelfBeiFehler f .beschlussNach400Abs2 z = .besteht := by
  cases f <;> cases z <;> decide

/-- § 397 mit RS0099952, RS0099978: Ist eine Nichtigkeitsbeschwerde angemeldet, ist der Vollzug nie anzuordnen (nie `besteht`), für jede Wertung zu Hindernis und Rechtsmittel und jede Gnadenweisung. -/
theorem nichtigkeitsbeschwerde_hemmt_vollzug_immer (h r : Wertung) (g : Bool) : vollzugAnzuordnen h r g true = .ausgeschlossen := by
  cases h <;> cases r <;> cases g <;> decide

/-! ## Beispiele -/

/-- Beispiele zum Freispruch (§ 396): Der verhaftete Freigesprochene ist ohne Hindernis sogleich freizulassen (`besteht`); mit Rechtsmittel mit aufschiebender Wirkung oder anderem Grund nicht (`ausgeschlossen`); ein offener Grund neben `nein` bleibt offen, aber ein feststehender schlägt offen; nicht verhaftet oder nicht freigesprochen `nichtGeregelt`; die Verständigungen. -/
theorem freispruch_beispiele :
    freilassungNachFreispruch true true .nein .nein = .besteht ∧ freilassungNachFreispruch true true .ja .nein = .ausgeschlossen ∧ freilassungNachFreispruch true true .nein .ja = .ausgeschlossen ∧
    freilassungNachFreispruch true true .offen .nein = .offen ∧ freilassungNachFreispruch true true .offen .ja = .ausgeschlossen ∧
    freilassungNachFreispruch true false .nein .nein = .nichtGeregelt ∧ freilassungNachFreispruch false true .nein .nein = .nichtGeregelt ∧
    verstaendigungVonDerRechtskraft true true = .besteht ∧ verstaendigungVonDerRechtskraft true false = .nichtGeregelt ∧ verstaendigungVonDerRechtskraft false true = .nichtGeregelt ∧
    verstaendigungDerKriminalpolizei true false = .besteht ∧ verstaendigungDerKriminalpolizei false true = .besteht ∧ verstaendigungDerKriminalpolizei false false = .nichtGeregelt := by
  decide

/-- Beispiele zum Vollzug (§ 397): Ohne Hindernis und ohne Rechtsmittel `besteht` die Pflicht; mit Hindernis oder Rechtsmittel nicht; offen bleibt offen; eine Gnadenweisung schließt aus; die Nichtigkeitsbeschwerde hemmt immer; die Belehrung; die Anordnung durch den Vorsitzenden des erkennenden und des Widerrufsgerichts; kein Rechtsmittel gegen die Strafvollzugsanordnung. -/
theorem vollzug_beispiele :
    vollzugAnzuordnen .nein .nein false false = .besteht ∧ vollzugAnzuordnen .ja .nein false false = .ausgeschlossen ∧ vollzugAnzuordnen .nein .ja false false = .ausgeschlossen ∧
    vollzugAnzuordnen .offen .nein false false = .offen ∧ vollzugAnzuordnen .nein .nein true false = .ausgeschlossen ∧ vollzugAnzuordnen .nein .nein false true = .ausgeschlossen ∧
    nichtigkeitsbeschwerdeHemmtVollzug true = .ausgeschlossen ∧ nichtigkeitsbeschwerdeHemmtVollzug false = .nichtGeregelt ∧
    nichtigkeitsbeschwerdeZurWahrungBeiVerzoegertemVollzug true true true = .besteht ∧ nichtigkeitsbeschwerdeZurWahrungBeiVerzoegertemVollzug true true false = .nichtGeregelt ∧
    belehrungUeberAufschub true true false = .besteht ∧ belehrungUeberAufschub true false true = .besteht ∧ belehrungUeberAufschub false true false = .nichtGeregelt ∧ belehrungUeberAufschub true false false = .nichtGeregelt ∧
    vollzugsanordnungDurchVorsitzenden .erkennendesGericht true false = .besteht ∧ vollzugsanordnungDurchVorsitzenden .widerrufsgericht false true = .besteht ∧
    vollzugsanordnungDurchVorsitzenden .widerrufsgericht false false = .nichtGeregelt ∧
    rechtsmittelGegen .strafvollzugsanordnung .ja = .ausgeschlossen ∧ rechtsmittelGegen .entscheidungEinesRechtsmittelgerichts .nein = .ausgeschlossen ∧
    rechtsmittelGegen .entscheidungEinesRechtsmittelgerichts .ja = .nichtGeregelt ∧ rechtsmittelGegen .entscheidungEinesRechtsmittelgerichts .offen = .offen ∧
    rechtsmittelGegen .andere .nein = .nichtGeregelt := by
  decide

/-- Beispiele zur Rechtswirkung (§ 398): Vor der Rechtskraft keine Rechtswirkung, wenn nichts anderes bestimmt ist; mit anderer Bestimmung oder nach der Rechtskraft nichts geregelt; die Rechtskraft verlangt Zustellung und Belehrung; der Amtsverlust erst mit der Rechtskraft, wenn er nach § 27 Abs 1 StGB eintritt; die nachträgliche Nachsicht ist unzulässig. -/
theorem rechtswirkung_beispiele :
    rechtswirkungVorRechtskraft false .nein = .ausgeschlossen ∧ rechtswirkungVorRechtskraft false .ja = .nichtGeregelt ∧ rechtswirkungVorRechtskraft false .offen = .offen ∧
    rechtswirkungVorRechtskraft true .nein = .nichtGeregelt ∧
    rechtskraftNoetigeVoraussetzungen true false = .ausgeschlossen ∧ rechtskraftNoetigeVoraussetzungen false true = .ausgeschlossen ∧ rechtskraftNoetigeVoraussetzungen false false = .nichtGeregelt ∧
    amtsverlustMitRechtskraft true (AustrianLawLean.StGB.Amtsverlust.muster 13 0) .nein = .besteht ∧ amtsverlustMitRechtskraft true (AustrianLawLean.StGB.Amtsverlust.muster 13 0) .ja = .nichtGeregelt ∧
    amtsverlustMitRechtskraft false (AustrianLawLean.StGB.Amtsverlust.muster 13 0) .nein = .ausgeschlossen ∧
    nachtraeglicheNachsichtDesAmtsverlusts true = .ausgeschlossen ∧ nachtraeglicheNachsichtDesAmtsverlusts false = .nichtGeregelt := by
  decide

/-- Beispiele zur Anrechnung (§ 400): Die Vorhaft bis zum Urteil im Urteil, die Zwischenhaft und der Zeitraum bis zum Ende der Hauptverhandlung mit Beschluss, die Schubhaft nie; Zwischenhaft ist Vorhaft nach § 38 StGB; die Berichtigung nur vor der Rechtskraft zum Nachteil; die Beschwerde; die Rechtsbehelfe je Fehler. -/
theorem anrechnung_beispiele :
    anrechnungsweg .haftBisZumUrteilErsterInstanz = some .imUrteil ∧ anrechnungsweg .zwischenhaft = some .beschlussNach400 ∧
    anrechnungsweg .zeitBisZumEndeDerHauptverhandlung = some .beschlussNach400 ∧ anrechnungsweg .schubhaft = none ∧
    vorhaftNach38 .zwischenhaft = .besteht ∧ vorhaftNach38 .schubhaft = .ausgeschlossen ∧
    beschlussBeiUnterbliebenerAnrechnung true = .besteht ∧ beschlussBeiUnterbliebenerAnrechnung false = .nichtGeregelt ∧
    berichtigung true false false = .besteht ∧ berichtigung true true false = .besteht ∧ berichtigung true false true = .besteht ∧ berichtigung true true true = .ausgeschlossen ∧
    berichtigung false true false = .nichtGeregelt ∧
    beschwerdeMoeglich true false = .besteht ∧ beschwerdeMoeglich false true = .besteht ∧ beschwerdeMoeglich false false = .nichtGeregelt ∧
    rechtsbehelfBeiFehler .vorhaftUnterblieben .berufung true = .besteht ∧ rechtsbehelfBeiFehler .vorhaftUnterblieben .berufung false = .ausgeschlossen ∧ rechtsbehelfBeiFehler .vorhaftUnterblieben .nichtigkeitsbeschwerde false = .ausgeschlossen ∧
    rechtsbehelfBeiFehler .nurAufDenUnbedingtenTeilAngerechnet .beschlussNach400Abs2 false = .besteht ∧ rechtsbehelfBeiFehler .nurAufDenUnbedingtenTeilAngerechnet .nichtigkeitsbeschwerde false = .ausgeschlossen ∧
    rechtsbehelfBeiFehler .nurAufDenUnbedingtenTeilAngerechnet .berufung true = .nichtGeregelt ∧
    rechtsbehelfBeiFehler .nachDemUrteilErlittenNichtAngerechnet .berufung true = .nichtGeregelt ∧ rechtsbehelfBeiFehler .nachDemUrteilErlittenNichtAngerechnet .beschlussNach400Abs2 false = .besteht ∧
    rechtsbehelfBeiFehler .vorhaftUnterblieben .nichtigkeitsbeschwerdeZurWahrungDesGesetzes false = .besteht := by
  decide

/-- Beispiele zu den Mitteilungen (§§ 399, 402, 407): Das rechtskräftige Urteil gegen einen Beamten (nach § 74 Abs 1 Z 4 StGB, Brücke zu `StGB.Begriffsbestimmungen.beamter`) ist dem Leiter der Dienststelle bekanntzumachen; das Organ einer Kirche ist kein Beamter (`nichtGeregelt`); der Rechtsverlust der Stelle, die Ausfertigung auf Ersuchen, die Fremdenpolizeibehörde. -/
theorem mitteilungen_beispiele :
    bekanntmachungAnDenLeiterDerDienststelle true .ja = .besteht ∧ bekanntmachungAnDenLeiterDerDienststelle false .ja = .nichtGeregelt ∧ bekanntmachungAnDenLeiterDerDienststelle true .nein = .nichtGeregelt ∧
    bekanntmachungAnDenLeiterDerDienststelle true .offen = .offen ∧
    bekanntmachungAnDenLeiterDerDienststelle true (beamter .gebietskoerperschaft true .nein false) = .besteht ∧
    bekanntmachungAnDenLeiterDerDienststelle true (beamter .kircheOderReligionsgesellschaft true .nein false) = .nichtGeregelt ∧
    bekanntmachungDesRechtsverlusts true true = .besteht ∧ bekanntmachungDesRechtsverlusts true false = .nichtGeregelt ∧ bekanntmachungDesRechtsverlusts false true = .nichtGeregelt ∧
    urteilsausfertigungAufErsuchen true false = .besteht ∧ urteilsausfertigungAufErsuchen true true = .nichtGeregelt ∧ urteilsausfertigungAufErsuchen false false = .nichtGeregelt ∧
    verstaendigungDerFremdenpolizei true true = .besteht ∧ verstaendigungDerFremdenpolizei true false = .nichtGeregelt ∧ verstaendigungDerFremdenpolizei false true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VollstreckungStrafurteil
