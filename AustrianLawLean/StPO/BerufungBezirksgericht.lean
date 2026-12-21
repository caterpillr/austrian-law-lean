import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Berufung gegen Urteile des Bezirksgerichts: Berufungspunkte, Berechtigte, Nichtigkeitsgründe (§§ 464, 465, 468 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 464 (`NOR12030797`), § 465 (`NOR40110151`), § 468 (`NOR40267206`).

Das Modul rechnet, **wegen welches Punktes die Berufung gegen ein Urteil des Bezirksgerichts ergriffen werden kann** (§ 464: Nichtigkeit, Schuld, Strafe nur unter den Voraussetzungen des § 283, privatrechtliche Ansprüche samt ihrer Höhe), **wer sie ergreifen kann** (§ 465: zugunsten des Angeklagten er selbst und sein gesetzlicher Vertreter, die Staatsanwaltschaft auch gegen seinen Willen, die Erben; zum Nachteil der Ankläger und der Privatbeteiligte) und **aus welchen Nichtigkeitsgründen** (§ 468: der Katalog der Z 1 bis 4 samt Zuordnung der Gründe des § 281 und die Voraussetzungen der Geltendmachung nach Abs 2). Brücken: Die Berufung wegen der Strafe und die Anrechnung rechnen über `RechtsmittelBerechtigte.berufungWegenStrafe` und `RechtsmittelBerechtigte.anrechnungMitBerufung` (§ 283 Abs 2, `strafberufung_wie_283`); die Berufung zugunsten gegen den Willen des Angeklagten steht dem § 282 Abs 1 gegenüber (`unterschied_zu_282`); zum Nachteil des Angeklagten rechnet der Privatbeteiligte wie nach § 282 Abs 2 (`privatbeteiligter_nachteil_wie_282`, `RechtsmittelBerechtigte.zumNachteilBerechtigt`); die Geltendmachung der Nichtigkeit stützt sich auf `Nichtigkeitsgruende.z1AusnahmeGesperrt` und `Nichtigkeitsgruende.z234ZumNachteil` (`z1Geltendmachung`, `z3GeltendmachungZumNachteil`, `z3GeltendmachungZumVorteil` mit der Lesart zu RS0131615, `abs2_beispiele`).

Zitate:
* **§ 464 StPO:**
  * § 464 Satz 1: „Die Berufung kann ergriffen werden:“
  * § 464 Z 1: „wegen vorliegender Nichtigkeitsgründe;“
  * § 464 Z 2: „wegen des Ausspruches über die Schuld und die Strafe, wegen des Strafausspruches jedoch nur unter den im § 283 bezeichneten Voraussetzungen;“
  * § 464 Z 3: „wegen des Ausspruches über die privatrechtlichen Ansprüche.“
* **§ 465 StPO:**
  * § 465 Abs 1 Satz 1: „Zugunsten des Angeklagten kann die Berufung sowohl von ihm selbst als auch von seinem gesetzlichen Vertreter ergriffen werden.“
  * § 465 Abs 1 Satz 2: „Die Staatsanwaltschaft kann stets auch gegen den Willen des Angeklagten zu dessen Gunsten die Berufung ergreifen.“
  * § 465 Abs 2: „Erben des Angeklagten, die nicht in einem der erwähnten Verhältnisse zum Angeklagten standen, können die Berufung nur wegen der im Urteil allenfalls enthaltenen Entscheidung über privatrechtliche Ansprüche ergreifen oder fortsetzen.“
  * § 465 Abs 3: „Zum Nachteile des Angeklagten kann die Berufung nur vom Ankläger und vom Privatbeteiligten, von diesem aber nur wegen Nichtigkeit unter den in § 282 Abs. 2 geregelten Voraussetzungen und wegen seiner privatrechtlichen Ansprüche ergriffen werden.“
* **§ 468 StPO:**
  * § 468 Abs 1 Satz 1: „Wegen Nichtigkeit kann die Berufung gegen Urteile der Bezirksgerichte, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist, nur aus einem der folgenden Gründe ergriffen werden:“
  * § 468 Abs 1 Z 1: „wenn das Bezirksgericht örtlich unzuständig oder nicht gehörig besetzt war oder wenn ein gesetzlich ausgeschlossener Richter (§§ 43 und 46) das Urteil gefällt hat;“
  * § 468 Abs 1 Z 2: „wenn das Bezirksgericht nicht zuständig war, weil die Tat, über die es geurteilt hat, in die Zuständigkeit des Landesgerichts … fällt;“
  * § 468 Abs 1 Z 2a: „wenn ein Protokoll oder ein anderes amtliches Schriftstück über eine nichtige Erkundigung oder Beweisaufnahme im Ermittlungsverfahren in der Hauptverhandlung verlesen wurde;“
  * § 468 Abs 1 Z 3: „wenn eine Vorschrift verletzt oder vernachlässigt worden ist, deren Beobachtung das Gesetz bei sonstiger Nichtigkeit vorschreibt (§§ 115j Abs. 1, 126 Abs. 4, 140 Abs. 1, 144 Abs. 1, 155 Abs. 1, 157 Abs. 2 und 159 Abs. 3, 221 Abs. 2 (455 Abs. 1), 228, 250, 252, 260, 271, 427 sowie 439 Abs. 1 und 2), oder wenn einer der im § 281 Abs. 1 Z. 4 und 5 erwähnten Nichtigkeitsgründe vorliegt;“
  * § 468 Abs 1 Z 4: „aus den im § 281 Abs. 1 Z. 6 bis 11 angegebenen Gründen.“
  * § 468 Abs 2 Satz 1: „Die unter Abs. 1 Z. 1 und 3 erwähnten Nichtigkeitsgründe können nur unter den in den §§ 281 und 282 Abs. 2 bezeichneten Bedingungen geltend gemacht werden; doch wird auch der Ankläger der Geltendmachung eines Nichtigkeitsgrundes deshalb nicht verlustig, weil er hinsichtlich eines Formgebrechens die Entscheidung des Richters nicht begehrt und sich die Beschwerde nicht sofort nach Verweigerung oder Verkündung der Entscheidung vorbehalten hat.“
  * § 468 Abs 2 Satz 2: „(________ Anm. 1: Art. I Z 198 lit. b der Novelle BGBl. I Nr. 93/2007 lautet: … Im Abs. 1 Z 2 wird die Wendung … Gerichtshof erster Instanz oder des Geschworenengerichtes … durch das Wort … Landesgerichts … ersetzt. … .“
  * § 468 Abs 2 Satz 3: „Die zu ersetzende Wendung lautet richtig: … Gerichtshofes erster Instanz oder des Geschworenengerichtes … .)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 464: 22 (gelesen: 10), § 465: 4, § 468: 24 (gelesen: 10). **Die weiteren Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 464, OGH **RS0115811** (`ECLI:AT:OGH0002:2001:RS0115811`, 14Os121/01 (14Os122/01); 13Os77/02; 14Os159/02; 12Os13/04; 13Os18/04; 12Os143/08h; 11Os78/11x; 15Os80/11w; 12Os63/17g; 11Os71/26i; 2026-08-25): »Eine Erweiterung der Beschwerdepunkte in der Ausführung der Berufung (hier wegen Nichtigkeit, Schuld, Strafe und gegen weitere Einziehungen) gegenüber der Berufungsanmeldung (hier wegen Strafe und einer Einziehung) ist zulässig; außer der Rechtsmittelwerber hat bei der Anmeldung der Berufung auf die Geltendmachung weiterer Berufungsgründe ausdrücklich verzichtet.« Gerechnet in `erweiterungInDerAusfuehrung` (die Erweiterung der Berufung in der Ausführung auf nicht angemeldete Punkte ist zulässig, wenn nicht ausdrücklich auf sie verzichtet wurde).
* §§ 464 und 468, OGH **RS0120232** (`ECLI:AT:OGH0002:2005:RS0120232`, 14Os100/05w; 12Os134/06g; 11Os28/07t; 15Os72/07p; 13Os73/08x; 13Os1/21b (13Os2/21z); 13Os109/22m (13Os13/23w); 12Os118/23d; 11Os5/25g; 12Os22/25i; 2025-04-02): »Das Rechtsmittel der Berufung im kollegialgerichtlichen Verfahren zielt - ebenso wie die Berufung wegen des Ausspruches über die Schuld, die Strafe und die privatrechtlichen Ansprüche gegen Urteile eines Einzelrichters - auf einen eigenständigen Ausspruch des Berufungsgerichtes an Stelle des von einem Berufungspunkt betroffenen Ausspruchs ohne Einschränkung durch das sogenannte Neuerungsverbot ab. Hat das Berufungsgericht die Tatfrage des bei der Strafbemessung zugrunde zu legenden Nettoeinkommens willkürlich gelöst, liegt ein Rechtsfehler vor, der mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes beim Obersten Gerichtshof geltend gemacht werden kann. Unterhalb der Willkürgrenze kann in analoger Anwendung des § 362 StPO vorgegangen werden. Ein solches Vorgehen steht dem Obersten Gerichtshof auch anlässlich einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes offen.« Gerechnet in `neuerungsverbotGilt` (für die Berufung wegen Schuld, Strafe und privatrechtlicher Ansprüche gilt kein Neuerungsverbot, `ausgeschlossen`, für die Nichtigkeit sagt der Rechtssatz nichts; die Rechnung steht über `BerufungsverfahrenLandesgericht.beweisaufnahme_ohne_neuerungsverbot` mit § 473 in Verbindung).
* § 464, OGH **RS0122980** (`ECLI:AT:OGH0002:2007:RS0122980`, 11Os132/06f; 11Os131/06h; 13Os81/08y; 11Os165/10i; 15Os156/17f; 21Ds3/21k; 23Ds1/22g; 22Ds13/22i; 23Ds9/23k; 22Ds11/23x; 20Ds3/24g; 22Ds3/25y (22Ds4/25w); 23Ds5/25z; 23Ds6/25x; 23Ds3/26g; 2026-10-29): »Die Berufung wegen des Ausspruches über die Schuld dient ausschließlich der Bekämpfung tatsächlich getroffener Feststellungen, mit anderen Worten der tatsächlich angestellten Beweiswürdigung. Feststellungsmängel können damit nicht geltend gemacht werden.« Gerechnet in `schuldberufungRuege` (die Berufung wegen des Ausspruchs über die Schuld rügt Feststellungen oder deren Beweiswürdigung; Rügen der rechtlichen Beurteilung gehören zur Nichtigkeit, je Art der Rüge `besteht` oder `ausgeschlossen`).
* §§ 464 und 465, OGH **RS0133004** (`ECLI:AT:OGH0002:2020:RS0133004`, 13Os99/19m; 2020-01-29): »In den Verfahren vor dem Bezirksgericht und vor dem Landesgericht als Einzelrichter steht dem Privatbeteiligten die Berufung zum Nachteil des Angeklagten (§ 465 Abs 3 StPO [iVm § 489 Abs 1 StPO]) wegen des Ausspruchs über die privatrechtlichen Ansprüche (§ 464 Z 3 StPO [iVm § 489 Abs 1 StPO]) auch hinsichtlich der Höhe der ihm zugesprochenen Ersatz- oder Entschädigungsleistung zu.« Gerechnet in `Berufungspunkt` (die Höhe der zugesprochenen Ersatz- oder Entschädigungsleistung gehört zum Ausspruch über die privatrechtlichen Ansprüche, Z 3; sie ist ein eigener Punkt, `hoeheDerAnsprueche` und für den Privatbeteiligten zum Nachteil des Angeklagten anfechtbar, `berufungZumNachteil`).
* § 464, OGH **RS0135485** (`ECLI:AT:OGH0002:2025:RS0135485`, 22Ds2/25a; 2025-07-09): »Grundlage für den Strafausspruch ist der Schuldspruch, womit auch die Berufung gegen den Strafausspruch ihre Argumente auf der Basis der den Schuldspruch tragenden Feststellungen zu entwickeln hat.« Gerechnet in `strafberufungArgumente` (die Strafberufung kann sich nur auf Argumente stützen, die auf der Grundlage der Feststellungen des Schuldspruchs stehen).
* § 465, OGH **RS0099882** (`ECLI:AT:OGH0002:1963:RS0099882`, 12Os140/63; 11Os35/79; 1979-03-27): »Das Recht, den Beschluß auf Zurückweisung einer Nichtigkeitsbeschwerde mit einem Rechtsmittel zu bekämpfen, steht dem gesetzlichen Vertreter eines nicht mehr jugendlichen (§ 1 Z 2 JGG 1961) Minderjährigen nur dann zu, wenn er selbst das zurückgewiesene Rechtsmittel kraft eigenen Rechtes zugunsten des Minderjährigen erhoben hat.« Gerechnet in `beschwerdeGegenZurueckweisungVertreter` (die Beschwerde des Vertreters gegen die Zurückweisung seiner Berufung: Lesart der Wirkung als Eingabe, `besteht` nur bei Erhebung aus eigenem Recht).
* § 468, OGH **RS0098800** (`ECLI:AT:OGH0002:1990:RS0098800`, 12Os46/90; 11Os112/12y (11Os130/12w); 12Os123/13z; 12Os142/13v; 12Os121/15h; 13Os49/21m (13Os50/21h); 2021-07-14): »Die einschlägigen Bestimmungen der Strafprozessordnung über das Unzuständigkeitsurteil (§§ 261 und 488 Z 6 StPO) und seine Bekämpfung (§ 281 Abs 1 Z 6 (mit darin enthaltener Zitierung des § 261), § 489 Abs 1; § 468 Abs 1 Z 4; § 475 Abs 3 StPO) zeigen, dass ein derartiges Formalurteil allein für den Ausspruch der Kompetenz eines Gerichtes höherer Organisationsstufe vorgesehen ist und daraus auf das Anklageprinzip zurückgehende Handlungspflichten des Anklägers erwachsen. Für andere gerichtliche Unzuständigkeitsentscheidungen kann die Urteilsform und die genannte Rechtsmittelregelung auch im Wege der Analogie nicht in Anspruch genommen werden, weil es an der Gleichartigkeit des Entscheidungsgegenstandes fehlt (hiezu RZ 1958,120 und RZ 1958,121).« Gerechnet in `unzustaendigkeitsurteil` (das Unzuständigkeitsurteil ist allein für den Ausspruch der Kompetenz eines Gerichts höherer Organisationsstufe vorgesehen, sonst ausgeschlossen).
* § 468, OGH **RS0107446** (`ECLI:AT:OGH0002:1997:RS0107446`, 15Os61/97; 11Os77/07v; 2007-08-21): »Da die schriftliche Urteilsausfertigung vom mündlich verkündeten Ausspruch über die Dauer der tatsächlich verhängten Freiheitsstrafe abweicht, ist das bezirksgerichtliche Urteil mit dem Nichtigkeitsgrund des § 468 Abs 1 Z 3 StPO behaftet.« Gerechnet in `abweichungDerAusfertigungVomVerkuendetenStrafausspruch` (weicht die schriftliche Urteilsausfertigung vom verkündeten Ausspruch über die Dauer der Freiheitsstrafe ab, besteht die Nichtigkeit nach Z 3; zur Spannung mit RS0125533 siehe unten).
* § 468, OGH **RS0109969** (`ECLI:AT:OGH0002:1998:RS0109969`, 13Os37/98; 13Os123/99; 14Os142/99 (14Os144/99); 13Os137/99; 15Os25/00 (15Os27/00); 13Os9/01; 13Os72/01 (13Os73/01); 15Os167/01; 13Os39/02; 13Os137/02; 11Os14/04; 14Os42/04; 15Os163/03; 14Os71/04; 11Os100/04; 13Os119/04; 15Os84/04; 14Os8/05s; 14Os88/05f; 11Os62/05k; 13Os85/05g; 11Os115/05d; 13Os20/06z; 11Os34/06v; 13Os64/07x; 11Os61/08t; 13Os92/08s; 13Os87/08f; 13Os9/08k; 13Os187/08m (13Os155/09g); 13Os119/10i; 11Os153/11a; 11Os50/12f; 11Os72/14v; 15Os121/14d; 13Os49/15b; 12Os92/15v; 13Os22/18m; 13Os147/18v; 13Os15/19h (13Os25/19d); 14Os105/20b; 12Os15/21d; 13Os74/21p; 13Os134/21m; 15Os123/22k; 12Os29/23s; 15Os10/25x; 13Os45/25d; 2025-10-15): »Dem Berufungsgericht ist es möglich, eine Nichtigkeit nach § 281 Abs 1 Z 11 StPO bei der Entscheidung über die gegen den Strafausspruch gerichtete Berufung, also ohne Aufhebung des Strafausspruches, zu berücksichtigen.« Gerechnet in `z11BeiStrafberufungBeruecksichtigen` (das Berufungsgericht kann eine Nichtigkeit nach Z 11 bei der Entscheidung über die Strafberufung berücksichtigen, ohne den Strafausspruch aufzuheben).
* § 468, OGH **RS0127315** (`ECLI:AT:OGH0002:2011:RS0127315`, 13Os147/11h; 17Os19/12s; 11Os75/13h; 14Os90/13m; 17Os11/13s; 14Os15/14h; 15Os179/13g; 15Os12/14z; 13Os72/13g; 13Os92/13y; 14Os126/14g; 13Os74/14b; 11Os7/15m; 12Os3/15f; 12Os157/14a; 14Os144/14d; 15Os70/15f; 11Os86/15d; 15Os125/15v; 13Os67/15z; 12Os125/15x; 13Os48/15f; 12Os88/15f; 15Os97/15a; 12Os29/16f; 15Os175/15x; 12Os40/16y; 12Os1/16p; 12Os47/16b; 13Os62/16s; 12Os21/16d; 14Os82/16i; 14Os79/16y; 14Os61/16a; 14Os7/17m; 12Os4/17f; 11Os25/17m (11Os26/17h); 15Os137/16k; 13Os117/16d; 14Os31/17s; 22Ds3/17m; 25Ds2/17m; 14Os36/17a; 11Os76/17m; 14Os78/17b; 26Ds2/17v; 15Os156/17f; 12Os6/18a; 15Os18/18p; 13Os11/18v; 11Os1/18h; 14Os42/18k; 12Os67/18x; 11Os63/18a; 14Os64/18w; 12Os148/17g; 14Os121/18b; 12Os49/19a (12Os50/19y); 14Os54/19a; 13Os97/19t; 14Os19/20f; 14Os141/19w; 30Ds5/19t; 15Os30/20f; 15Os118/20x; 28Ds10/19p; 28Ds6/20a; 13Os9/21d; 13Os10/21a; 14Os90/21y; 12Os111/21x; 11Os32/22y; 14Os59/22s; 11Os82/22a; 11Os131/22g; 12Os17/23a; 13Os122/22y (13Os123/22w); 15Os67/22z (15Os68/22x); 14Os70/23k; 14Os78/23m; 15Os139/23i; 15Os145/23x; 14Os20/24h; 13Os18/24g; 14Os40/24z; 13Os76/24m; 22Ds7/24k; 13Os38/25z; 22Ds1/25d; 12Os106/25t; 14Os84/25x; 14Os121/25p; 13Os21/26a; 13Os55/26a; 15Os74/26k; 14Os61/26s; 15Os10/26y; 2026-10-19): »Gründet das Gericht den Freispruch auf die Verneinung der Täterschaft des Angeklagten im Zweifel zu dessen Gunsten, ohne eine Aussage zu sämtlichen Tatbestandselementen zu treffen, reicht es für den Erfolg der Nichtigkeitsbeschwerde nicht hin, einen Begründungsmangel bloß in Ansehung der getroffenen Urteilsannahme (der Negativfeststellung zur Täterschaft) aufzuzeigen. Vielmehr ist hinsichtlich jener Tatbestandsmerkmale, zu denen das Urteil keine Konstatierungen enthält, unter Berufung auf derartige Feststellungen indizierende und in der Hauptverhandlung vorgekommene Verfahrensergebnisse ein Feststellungsmangel (Z 9 lit a) geltend zu machen; fehlen die dafür nötigen Indizien, bedarf es der Geltendmachung darauf bezogener Anträge aus Z 4, wurden die fehlenden Tatbestandsmerkmale verneint, ist insoweit ein Begründungsmangel geltend zu machen.« Gerechnet in `freispruchImZweifelRuege` (beim Freispruch im Zweifel ohne Aussage zu sämtlichen Tatbestandselementen reicht ein Begründungsmangel in Ansehung der Negativfeststellung nicht, `ausgeschlossen`, nötig ist der Feststellungsmangel, `besteht`).
* § 468, OGH **RS0131615** (`ECLI:AT:OGH0002:2017:RS0131615`, 14Os59/17h; 2017-09-05): »Die Rechtsmittellegitimation des Anklägers und des Angeklagten zur Geltendmachung der Nichtigkeitsgründe des § 468 Abs 1 Z 3 StPO hängt im bezirksgerichtlichen Verfahren nicht von einer „Rüge“ gegen den gegen seinen Antrag oder Widerspruch gefassten Beschluss ab.« Gerechnet in `z3GeltendmachungZumVorteil` und `z3GeltendmachungZumNachteil` als Lesart (Eingabe, bei Divergenz offen, siehe Spannungen): ob die Rüge (Begehren der Entscheidung und sofortiger Vorbehalt der Beschwerde) Bedingung der Geltendmachung ist.
* § 468, OGH **RS0132515** (`ECLI:AT:OGH0002:2019:RS0132515`, 24Ds1/18h; 2Ds4/19i; 23Ds4/19v; 26Ds10/20z; 26Ds1/20a; 26Ds4/21v; 20Ds17/21m; 26Ds16/21h; 26Ds5/20i; 23Ds1/22g; 22Ds3/22v; 23Ds3/22a; 26Ds10/21a; 24Ds14/22a; 24Ds12/22g; 21Ds15/22a; 21Ds3/23p; 20Ds2/25m; 21Ds5/25k; 2025-12-10): »Eine Tatsachenrüge (Z 5a) kann in Verfahren, in denen eine Berufung wegen des Ausspruchs über die Schuld vorgesehen ist, nicht erhoben werden.« Gerechnet in `katalogstelleVon281` und `grundImKatalog` (die Tatsachenrüge der Z 5a ist in Verfahren mit Berufung wegen des Schuldausspruchs nicht zu erheben, `ausgeschlossen`, der Katalog nennt sie nicht).
* § 475, OGH **RS0101722** (`ECLI:AT:OGH0002:1987:RS0101722`, 14Os95/87 (14Os96/87); 1987-12-16): »Die sachliche Unzuständigkeit eines Bezirksgerichtes begründet seit der Neufassung der §§ 363, 468 und 475 StPO durch Art I Z 105, 135 und 136 StPAG (BGBl 1974/423) keine materielle, von Amts wegen wahrzunehmende Nichtigkeit, sondern kann vom Berufungsgericht nur im Fall der Geltendmachung des Nichtigkeitsgrundes nach § 468 Abs 1 Z 2 StPO wahrgenommen werden. Mangels einer solchen Rüge hat sich der im Instanzenzug zuständige Berufungssenat der (Sachentscheidung) Entscheidung über ein (vom Privatankläger) erhobenes Rechtsmittel zu unterziehen.« Gerechnet in `z2Wahrnehmung` (die sachliche Unzuständigkeit des Bezirksgerichts begründet keine von Amts wegen wahrzunehmende Nichtigkeit, sondern wird nur auf Geltendmachung der Z 2 wahrgenommen, Lesart als Eingabe rs0101722Gilt).

Gelesen und nicht übernommen:
* **§ 464:** RS0128656 (zum RStDG (Disziplinarrecht der Richter): andere Rechtsgrundlage, die Berufung nach der StPO ist nicht Gegenstand); RS0128657 (zum RStDG: Begründungsobliegenheit bei der Berufung gegen Disziplinarerkenntnisse, andere Rechtsgrundlage); RS0134200 (zum Disziplinarstatut (DSt): andere Rechtsgrundlage); RS0117418 (zu § 473 Abs 1 und 2: gerechnet in `BerufungsverfahrenLandesgericht.anwendungsbereichAbs1Und2`); RS0120535 (zur Strafberufung im Gerichtstag: gerechnet in `BerufungsverfahrenLandesgericht.strafberufungImGerichtstag`).
* **§ 465:** RS0096424 (zum Recht des Staatsanwalts, sich an den Verhandlungen der Bezirksgerichte zu beteiligen (§ 31 zweiter Satz in früherer Fassung, § 457 in früherer Fassung): nicht Gegenstand des § 465); RS0097184 (zu § 49 Abs 2 Z 3 (Subsidiarankläger), dessen Text nicht im Paket steht; Rechtssatz zur Anwendung der Klammerverweisung auf § 465).
* **§ 468:** RS0101706 (zum Verfahren vor dem Einzelrichter des Landesgerichts (Abtretung durch Beschluss): nicht Gegenstand); RS0125312 (zu § 37 und zur Anfechtung kollegialgerichtlicher Urteile nach § 281a: nicht Gegenstand).

## Spannungen

**RS0131615 gegen § 468 Abs 2 Satz 1:** Der Wortlaut macht die Geltendmachung der Gründe der Z 1 und 3 von den Bedingungen der §§ 281 und 282 Abs 2 abhängig (Begehren der Entscheidung des Richters, sofortiger Vorbehalt der Beschwerde); nur der Ankläger verliert sie nicht durch Untätigkeit. Ob die Rüge für den Angeklagten, der die Z 3 zu seinen Gunsten geltend macht, Bedingung ist, sagt der Wortlaut nicht ausdrücklich: Der Zusatz „doch wird auch der Ankläger … nicht verlustig“ lässt sich als Gegenschluss lesen (die anderen verlieren sie ohne Rüge). RS0131615 sagt, die Rechtsmittellegitimation des Anklägers und des Angeklagten zur Geltendmachung der Nichtigkeitsgründe der Z 3 hänge im bezirksgerichtlichen Verfahren nicht von einer „Rüge“ gegen den gegen seinen Antrag oder Widerspruch gefassten Beschluss ab. Ob der Rechtssatz die Bedingungen des Wortlauts für den Angeklagten ersetzt, ist offen; das Modell führt beide Lesarten (die Geltung des Rechtssatzes ist eine Eingabe mit der Voreinstellung offen) und gibt bei verschiedenem Ergebnis ‚offen‘ (`z3GeltendmachungZumVorteil`, `rechtssatz_entscheidet_ueber_begehren`). Zum Nachteil des Angeklagten nennt der Rechtssatz nur den Ankläger, der ohnehin befreit ist: Dort gibt es keinen Unterschied (`z3GeltendmachungZumNachteil`, `anklaeger_nicht_verlustig`); für den Privatbeteiligten sagt der Rechtssatz nichts (`anderer_braucht_begehren`).

**RS0107446 gegen RS0125533:** RS0107446 (Abweichung der Ausfertigung vom verkündeten Strafausspruch begründet die Nichtigkeit nach Z 3) und RS0125533 (das Rechtsmittelgericht entscheidet nur auf Grund der Ausfertigung und darf eine Abweichung nicht von Amts wegen berücksichtigen, `BerufungsverfahrenLandesgericht.abweichungDerAusfertigungBeruecksichtigen`) widersprechen einander nicht, solange die Nichtigkeit geltend gemacht wird: Nur die amtswegige Berücksichtigung ist ausgeschlossen. Das Modell führt beide.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur unter den im § 283 bezeichneten Voraussetzungen‘ (§ 464 Z 2):** Nur die Strafe ist an § 283 gebunden; die Voraussetzungen des § 283 Abs 1, 3 und 4 (Schöffengericht, Feststellung nach § 260 Abs 2, privatrechtliche Ansprüche) übernimmt § 464 nicht, weil sie den Strafausspruch nicht als Voraussetzung nennen. Das Modell übernimmt Abs 2 (Privatbeteiligter, Anrechnung).
* **‚kann stets auch gegen den Willen‘ (§ 465 Abs 1 Satz 2):** Anders als im kollegialgerichtlichen Verfahren nach § 282 Abs 1 Satz 1 ist die Berufung der Staatsanwaltschaft zugunsten des Angeklagten nicht an dessen Willen gebunden; ein Parameter für den Willen entfällt (`berufungZugunsten`, `unterschied_zu_282`).
* **‚nur‘ in § 465 Abs 3 und § 468 Abs 1:** Beide Enumerationen sind mit „nur“ geschlossen: Wer nicht genannt ist, ist ausgeschlossen; was nicht genannt ist, ist es ebenso. Der Privatbeteiligte ist wegen der Nichtigkeit nur unter den Voraussetzungen des § 282 Abs 2 berechtigt (Wertungen als Eingaben).
* **‚Gerichtshof erster Instanz oder Geschworenengericht‘ (§ 468 Abs 1 Z 2):** Die Anmerkung nennt die durch BGBl I 93/2007 ersetzte Wendung; der Text steht schon mit „Landesgerichts“; die Anmerkung hat keinen eigenen Rechtsinhalt.

## Befunde

* **Berufungspunkte (`berufungspunkte_beispiele`, `strafberufung_wie_283`, `rechtssaetze_464_beispiele`):** Nichtigkeit, Schuld und privatrechtliche Ansprüche stehen zu; die Strafe nach § 283 (Privatbeteiligter und fehlende Anrechnungsgründe ausgeschlossen); andere Punkte nicht geregelt; kein Neuerungsverbot bei Schuld, Strafe und Ansprüchen.
* **Berechtigte (`unterschied_zu_282`, `privatbeteiligter_nachteil_wie_282`, `berufungsberechtigte_beispiele`, `beschwerde_vertreter_beispiele`):** Zugunsten Angeklagter, gesetzlicher Vertreter und Staatsanwaltschaft; Erben nur im erwähnten Verhältnis und sonst nur wegen der privatrechtlichen Ansprüche; zum Nachteil Ankläger und Privatbeteiligter unter den Voraussetzungen des § 282 Abs 2.
* **Nichtigkeitsgründe (`katalog_beispiele`, `z1_bis_z3_beispiele`, `abs2_beispiele`, `anklaeger_nicht_verlustig`, `anderer_braucht_begehren`, `rechtssatz_entscheidet_ueber_begehren`, `rechtssaetze_468_beispiele`):** Z 4 und 5 des § 281 unter Z 3, Z 6 bis 11 unter Z 4, Z 5a ausgeschlossen; Z 1, 2, 2a und 3 mit ihren Gründen; der Ankläger verliert die Rüge nicht durch Untätigkeit, der Privatbeteiligte braucht das Begehren (Z 3); für den Angeklagten zu seinen Gunsten hängt es von der Lesart zu RS0131615 ab (bei Divergenz offen, `z3GeltendmachungZumVorteil`, `rechtssatz_entscheidet_ueber_begehren`).

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Die Erben (§ 465 Abs 2) und die Zuordnung der Gründe der Z 1, 1a, 2 und 3 des § 281 sind nicht geregelt, soweit der Text sie nicht nennt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 114 Mutanten, 104 gültig, 99 getötet, 5 überlebt, 10 ungültig. Alle fünf Überlebenden sind gleichwertig: die beiden Wertungen an `berufungZumNachteil` in `berufungErgreifbar` vertauscht (`RechtsmittelBerechtigte.zumNachteilBerechtigt` verknüpft sie mit `und`), `Wertung.oder` in `z1GrundLiegtVor` umgeklammert, die Operanden von `Wertung.und` in `z2aGrundLiegtVor` vertauscht, zwei Eingaben von `z1GrundLiegtVor` in `z1Geltendmachung` vertauscht, und Z 3 gegen Z 4 in `z3GeltendmachungZumNachteil` (`Nichtigkeitsgruende.z234ZumNachteil` rechnet Z 2, 3 und 4 gleich). Ein Satz ohne brechenden Mutanten des Werkzeugs: `unterschied_zu_282` (Brücke auf `RechtsmittelBerechtigte.zumVorteilBerechtigt`); ein Mutant von Hand (die Staatsanwaltschaft aus `berufungZugunsten` entfernt) wurde getötet. Für sechs Definitionen (`schuldberufungRuege`, `neuerungsverbotGilt`, `berufungZugunsten`, `erbenBerufung`, `z2GrundLiegtVor`, `z11BeiStrafberufungBeruecksichtigen`) hat das Werkzeug keinen gültigen Mutanten; je ein Mutant von Hand (ein Ergebnis oder die Art der Bedingung getauscht) wurde getötet. Die 17 Einträge von `nichtigkeitsvorschriften` sind einzeln durch Beispiele gebunden. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

Nach dem Fix der Review-Befunde (21. Dezember 2026, gezielter Lauf der geänderten Funktionen `z3GeltendmachungZumNachteil`, `z3GeltendmachungZumVorteil`, `nachLesart` und `ausgangLesarten`, `-j 2`): 16 Mutanten, 15 gültig, 11 getötet, 4 überlebt, 1 ungültig. Alle vier Überlebenden sind gleichwertig: Z 3 gegen Z 4 in `z3GeltendmachungZumNachteil` und in `z3GeltendmachungZumVorteil` (die Funktionen des Moduls `Nichtigkeitsgruende` rechnen Z 2, 3 und 4 gleich), die Operanden von `ausgangLesarten` in `nachLesart` vertauscht (symmetrisch) und die Operanden von `Wertung.und` in `z3GeltendmachungZumVorteil` vertauscht. Die Sätze `rechtssatz_entscheidet_ueber_begehren`, `kein_nachteil_schlaegt_lesart` und die Beispiele in `abs2_beispiele` brechen die übrigen.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten als nicht modelliert genannt. Nicht gerechnet: die Verfahren der Disziplinargesetze, das Berufungsverfahren selbst (siehe `BerufungsverfahrenLandesgericht`) und die einzelnen Nichtigkeitsvorschriften der Z 3 über die Liste hinaus (`nichtigkeitsvorschriften`).

* @nicht-modelliert p468/abs2/satz2: Anmerkung ohne Rechtsinhalt: der Text der Novelle BGBl I 93/2007 zur Wendung in Z 2, die im Wortlaut der Z 2 schon ersetzt ist (§ 468 Abs 2 Satz 2: „(________ Anm. 1: Art. I Z 198 lit. b der Novelle BGBl. I …“)
* @nicht-modelliert p468/abs2/satz3: Anmerkung ohne Rechtsinhalt: die zu ersetzende Wendung der Novelle (§ 468 Abs 2 Satz 3: „Die zu ersetzende Wendung lautet richtig: … Gerichtshofes …“)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 464 StPO, § 465 StPO, § 468 StPO, § 282 StPO, § 283 StPO, OGH RS0120232, RS0132515, RS0127315, RS0099882 | `berufungspunkte_beispiele`, `strafberufung_wie_283`, `unterschied_zu_282`, `privatbeteiligter_nachteil_wie_282`, `katalog_beispiele`, `abs2_beispiele`, `rechtssaetze_468_beispiele`

namespace AustrianLawLean.StPO.BerufungBezirksgericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund Richtung)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 464: Berufungspunkte -/

/-- Der Punkt des Urteils, den die Berufung angreift (§ 464 Z 1 bis 3). Die Höhe der privatrechtlichen Ansprüche ist ein Teil der Z 3 (RS0133004). -/
inductive Berufungspunkt where
  /-- Z 1: vorliegende Nichtigkeitsgründe. -/
  | nichtigkeit
  /-- Z 2 erster Teil: der Ausspruch über die Schuld. -/
  | schuld
  /-- Z 2 zweiter Teil: der Ausspruch über die Strafe. -/
  | strafe
  /-- Z 3: der Ausspruch über die privatrechtlichen Ansprüche dem Grunde nach. -/
  | privatrechtlicheAnsprueche
  /-- Z 3: die Höhe der zugesprochenen Ersatz- oder Entschädigungsleistung. -/
  | hoeheDerAnsprueche
  /-- Ein anderer Punkt, den § 464 nicht nennt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 464 Z 1, Z 2 und Z 3: Die Berufung kann wegen vorliegender Nichtigkeitsgründe, wegen des Ausspruchs über die Schuld und wegen des Ausspruchs über die privatrechtlichen Ansprüche ergriffen werden; ebenso wegen des Strafausspruchs „jedoch nur unter den im § 283 bezeichneten Voraussetzungen“: Wegen der Strafe nicht für den Privatbeteiligten (§ 283 Abs 2 Satz 1, `RechtsmittelBerechtigte.berufungWegenStrafe`), und eine unterbliebene oder fehlerhafte Anrechnung nur, wenn die Berufung zugleich aus anderen Gründen ergriffen wird (§ 283 Abs 2 Satz 2, `RechtsmittelBerechtigte.anrechnungMitBerufung`). Die Aufzählung enthält kein „nur“: ein anderer Punkt ist nicht geregelt. Die Voraussetzungen von § 283 Abs 1, 3 und 4 (Landesgericht als Schöffengericht, Feststellung nach § 260 Abs 2, Entscheidung über die privatrechtlichen Ansprüche) übernimmt § 464 nicht: Sie nennen den Strafausspruch nicht als Voraussetzung.
    * @key p464/t1/satz1
    * @key p464/z1
    * @key p464/z2
    * @key p464/z3 -/
def berufungWegen (b : Rechtsmittelwerber) (p : Berufungspunkt) (nurAnrechnungGeruegt berufungZugleichAusAnderenGruenden : Bool) : Ausgang :=
  match p with
  | .nichtigkeit | .schuld | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .besteht
  | .strafe =>
    if AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungWegenStrafe b = .ausgeschlossen then .ausgeschlossen
    else if nurAnrechnungGeruegt && AustrianLawLean.StPO.RechtsmittelBerechtigte.anrechnungMitBerufung berufungZugleichAusAnderenGruenden = .ausgeschlossen then .ausgeschlossen
    else AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungWegenStrafe b
  | .sonstiger => .nichtGeregelt

/-- Brücke zu § 283 Abs 2 (Allsatz über Person und Anrechnung): Die Berufung wegen der Strafe besteht nach § 464 Z 2 nur, wenn sie nach § 283 Abs 2 Satz 1 besteht; die Rüge allein der Anrechnung braucht zudem andere Gründe (`anrechnungMitBerufung`). -/
theorem strafberufung_wie_283 (b : Rechtsmittelwerber) (a z : Bool) (h : berufungWegen b .strafe a z = .besteht) :
    AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungWegenStrafe b = .besteht ∧ (a = true → z = true) := by
  cases b <;> cases a <;> cases z <;> simp_all [berufungWegen, AustrianLawLean.StPO.RechtsmittelBerechtigte.berufungWegenStrafe,
    AustrianLawLean.StPO.RechtsmittelBerechtigte.anrechnungMitBerufung, AustrianLawLean.StPO.RechtsmittelBerechtigte.personBerechtigtZumVorteil,
    AustrianLawLean.StPO.RechtsmittelBerechtigte.personBerechtigtZumNachteil]

/-- Beispiele zu § 464 (beidseitig): Nichtigkeit, Schuld und privatrechtliche Ansprüche für jeden; die Strafe nicht für den Privatbeteiligten und nicht für die bloße Rüge der Anrechnung ohne weitere Gründe; ein sonstiger Punkt ist nicht geregelt. -/
theorem berufungspunkte_beispiele :
    berufungWegen .angeklagter .nichtigkeit false false = .besteht ∧ berufungWegen .angeklagter .schuld false false = .besteht ∧
    berufungWegen .privatbeteiligter .privatrechtlicheAnsprueche false false = .besteht ∧
    berufungWegen .privatbeteiligter .hoeheDerAnsprueche false false = .besteht ∧
    berufungWegen .angeklagter .strafe false false = .besteht ∧ berufungWegen .staatsanwaltschaft .strafe false false = .besteht ∧
    berufungWegen .privatbeteiligter .strafe false false = .ausgeschlossen ∧
    berufungWegen .angeklagter .strafe true false = .ausgeschlossen ∧ berufungWegen .angeklagter .strafe true true = .besteht ∧
    berufungWegen .andere .strafe false false = .nichtGeregelt ∧ berufungWegen .angeklagter .sonstiger false false = .nichtGeregelt := by
  decide

/-- Die Rüge, die mit einer Berufung wegen des Ausspruchs über die Schuld erhoben wird. -/
inductive Schuldruege where
  /-- Die Bekämpfung tatsächlich getroffener Feststellungen, also der tatsächlich angestellten Beweiswürdigung. -/
  | getroffeneFeststellungen
  /-- Ein Feststellungsmangel. -/
  | feststellungsmangel
  /-- Eine andere Rüge. -/
  | andere
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0122980) zu § 464 Z 2: Die Berufung wegen des Ausspruchs über die Schuld dient ausschließlich der Bekämpfung tatsächlich getroffener Feststellungen (der tatsächlich angestellten Beweiswürdigung): dafür `besteht` sie; Feststellungsmängel können damit nicht geltend gemacht werden (`ausgeschlossen`); eine andere Rüge sagt der Rechtssatz nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 464. -/
def schuldberufungRuege (r : Schuldruege) : Ausgang :=
  match r with
  | .getroffeneFeststellungen => .besteht
  | .feststellungsmangel => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Rechtsprechung (RS0115811) zu § 464: Die Erweiterung der Beschwerdepunkte in der Ausführung der Berufung gegenüber der Anmeldung ist zulässig (`besteht`), außer der Rechtsmittelwerber hat bei der Anmeldung auf die Geltendmachung weiterer Berufungsgründe ausdrücklich verzichtet (`ausgeschlossen`).
    * Rechtsprechung zu § 464. -/
def erweiterungInDerAusfuehrung (verzichtBeiAnmeldungAusdruecklich : Bool) : Ausgang :=
  if verzichtBeiAnmeldungAusdruecklich then .ausgeschlossen else .besteht

/-- Rechtsprechung (RS0135485) zu § 464: Grundlage für den Strafausspruch ist der Schuldspruch; die Berufung gegen den Strafausspruch hat ihre Argumente auf der Basis der den Schuldspruch tragenden Feststellungen zu entwickeln. Stützt sie sich nicht auf diese Basis, ist die Rüge nicht tragfähig (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 464. -/
def strafberufungArgumente (aufBasisDerSchuldspruchFeststellungen : Bool) : Ausgang :=
  if aufBasisDerSchuldspruchFeststellungen then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0120232) zu § 464: Die Berufung wegen des Ausspruchs über die Schuld, die Strafe und die privatrechtlichen Ansprüche gegen Urteile eines Einzelrichters zielt auf einen eigenständigen Ausspruch des Berufungsgerichts ohne Einschränkung durch das Neuerungsverbot ab: Für diese Punkte gilt es nicht (`ausgeschlossen`); für Nichtigkeit und andere Punkte sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 464. -/
def neuerungsverbotGilt (p : Berufungspunkt) : Ausgang :=
  match p with
  | .schuld | .strafe | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .ausgeschlossen
  | .nichtigkeit | .sonstiger => .nichtGeregelt

/-- Beispiele zu den Rechtssätzen zu § 464 (beidseitig). -/
theorem rechtssaetze_464_beispiele :
    schuldberufungRuege .getroffeneFeststellungen = .besteht ∧ schuldberufungRuege .feststellungsmangel = .ausgeschlossen ∧
    schuldberufungRuege .andere = .nichtGeregelt ∧
    erweiterungInDerAusfuehrung false = .besteht ∧ erweiterungInDerAusfuehrung true = .ausgeschlossen ∧
    strafberufungArgumente true = .nichtGeregelt ∧ strafberufungArgumente false = .ausgeschlossen ∧
    neuerungsverbotGilt .schuld = .ausgeschlossen ∧ neuerungsverbotGilt .strafe = .ausgeschlossen ∧
    neuerungsverbotGilt .privatrechtlicheAnsprueche = .ausgeschlossen ∧ neuerungsverbotGilt .hoeheDerAnsprueche = .ausgeschlossen ∧
    neuerungsverbotGilt .nichtigkeit = .nichtGeregelt ∧ neuerungsverbotGilt .sonstiger = .nichtGeregelt := by
  decide

/-! ## § 465: Wer die Berufung ergreifen kann -/

/-- § 465 Abs 1: Zugunsten des Angeklagten kann die Berufung sowohl von ihm selbst als auch von seinem gesetzlichen Vertreter ergriffen werden (Satz 1) und die Staatsanwaltschaft kann sie „stets auch gegen den Willen des Angeklagten“ zu dessen Gunsten ergreifen (Satz 2): alle drei haben die Befugnis (`besteht`), unabhängig vom Willen des Angeklagten (die Funktion hat dafür keinen Parameter; Satz `unterschied_zu_282`; anders als bei der Nichtigkeitsbeschwerde im kollegialgerichtlichen Verfahren, `RechtsmittelBerechtigte.zumVorteilBerechtigt`). Andere Personen sind nicht genannt (`nichtGeregelt`: die Sätze zählen auf, ohne „nur“); die Erben regelt Abs 2.
    * @key p465/abs1/satz1
    * @key p465/abs1/satz2 -/
def berufungZugunsten (b : Rechtsmittelwerber) : Ausgang :=
  match b with
  | .angeklagter | .gesetzlicherVertreterDesAngeklagten | .staatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- Brücke zu § 282 (Allsatz): Bei der Berufung kann die Staatsanwaltschaft die Beschwerde gegen den ausdrücklichen Willen des Angeklagten zu dessen Vorteil ergreifen; bei der Nichtigkeitsbeschwerde im kollegialgerichtlichen Verfahren nicht (`RechtsmittelBerechtigte.zumVorteilBerechtigt`). -/
theorem unterschied_zu_282 :
    berufungZugunsten .staatsanwaltschaft = .besteht ∧
      AustrianLawLean.StPO.RechtsmittelBerechtigte.zumVorteilBerechtigt .staatsanwaltschaft true .ja = .ausgeschlossen := by
  decide

/-- § 465 Abs 2: Erben des Angeklagten, die nicht in einem der erwähnten Verhältnisse zum Angeklagten standen, können die Berufung „nur“ wegen der im Urteil allenfalls enthaltenen Entscheidung über privatrechtliche Ansprüche ergreifen oder fortsetzen (notwendige Bedingung). Welche Verhältnisse „erwähnt“ sind, sagt der heutige Text nicht (Spannung): Das Modell nimmt die Wertung als Eingabe. Steht fest, dass die Erben nicht in einem erwähnten Verhältnis standen und wird ein anderer Punkt gerügt, ist die Berufung ausgeschlossen; sonst folgt aus Abs 2 allein nichts (nicht geregelt); ist das Verhältnis offen und wird ein anderer Punkt gerügt, bleibt es offen.
    * @key p465/abs2 -/
def erbenBerufung (inErwaehntemVerhaeltnis : Wertung) (p : Berufungspunkt) : Ausgang :=
  match p with
  | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .nichtGeregelt
  | _ => vonWertungNotwendig inErwaehntemVerhaeltnis

/-- § 465 Abs 3: Zum Nachteil des Angeklagten kann die Berufung „nur“ vom Ankläger und vom Privatbeteiligten ergriffen werden, von diesem aber „nur“ wegen Nichtigkeit unter den in § 282 Abs 2 geregelten Voraussetzungen und wegen seiner privatrechtlichen Ansprüche (RS0133004: auch hinsichtlich der Höhe). Ankläger sind die Staatsanwaltschaft und der Privatankläger (`besteht`); der Privatbeteiligte wegen der privatrechtlichen Ansprüche und deren Höhe (`besteht`), wegen Nichtigkeit nach der Rechnung von `RechtsmittelBerechtigte.zumNachteilBerechtigt` (Brücke); für andere Punkte ausgeschlossen; alle anderen Personen sind ausgeschlossen („nur“).
    * @key p465/abs3 -/
def berufungZumNachteil (b : Rechtsmittelwerber) (p : Berufungspunkt) (u : Urteilsart) (g : Nichtigkeitsgrund)
    (aufZivilrechtswegVerwiesen einflussErkennbar : Wertung) : Ausgang :=
  match b with
  | .staatsanwaltschaft | .privatanklaeger => .besteht
  | .privatbeteiligter =>
    match p with
    | .privatrechtlicheAnsprueche | .hoeheDerAnsprueche => .besteht
    | .nichtigkeit => AustrianLawLean.StPO.RechtsmittelBerechtigte.zumNachteilBerechtigt .privatbeteiligter u g aufZivilrechtswegVerwiesen einflussErkennbar
    | _ => .ausgeschlossen
  | _ => .ausgeschlossen

/-- Brücke zu § 282 Abs 2 (Allsatz): Der Privatbeteiligte kann die Berufung zum Nachteil des Angeklagten wegen Nichtigkeit nur ergreifen, wenn ihm das nach § 282 Abs 2 möglich ist (`RechtsmittelBerechtigte.zumNachteilBerechtigt`), und wegen der Strafe oder der Schuld nie. -/
theorem privatbeteiligter_nachteil_wie_282 (p : Berufungspunkt) (u : Urteilsart) (g : Nichtigkeitsgrund) (a e : Wertung) :
    (p = .nichtigkeit → berufungZumNachteil .privatbeteiligter p u g a e = AustrianLawLean.StPO.RechtsmittelBerechtigte.zumNachteilBerechtigt .privatbeteiligter u g a e) ∧
    ((p = .strafe ∨ p = .schuld) → berufungZumNachteil .privatbeteiligter p u g a e = .ausgeschlossen) := by
  refine ⟨?_, ?_⟩
  · intro h; subst h; rfl
  · intro h; rcases h with h | h <;> subst h <;> rfl

/-- Die Berufung ist von der Person wegen des Punktes in der Richtung ergreifbar, wenn die Person nach § 465 berechtigt ist und der Punkt nach § 464 zulässig ist: Ein Ausschluss auf einer der beiden Seiten schlägt alles; `offen` auf einer Seite lässt das Ergebnis offen; `besteht` setzt `besteht` auf beiden Seiten voraus; sonst ist das nicht geregelt. Die Erben des Angeklagten rechnen nach Abs 2.
    * @key p465/abs1/satz1
    * @key p465/abs3 -/
def berufungErgreifbar (b : Rechtsmittelwerber) (r : Richtung) (p : Berufungspunkt) (u : Urteilsart) (g : Nichtigkeitsgrund)
    (aufZivilrechtswegVerwiesen einflussErkennbar erbeInErwaehntemVerhaeltnis : Wertung)
    (nurAnrechnungGeruegt berufungZugleichAusAnderenGruenden : Bool) : Ausgang :=
  let person : Ausgang :=
    if b = .erbenDesAngeklagten then erbenBerufung erbeInErwaehntemVerhaeltnis p
    else match r with
      | .zumVorteil => berufungZugunsten b
      | .zumNachteil => berufungZumNachteil b p u g aufZivilrechtswegVerwiesen einflussErkennbar
  let punkt := berufungWegen b p nurAnrechnungGeruegt berufungZugleichAusAnderenGruenden
  if person = .ausgeschlossen || punkt = .ausgeschlossen then .ausgeschlossen
  else if person = .offen || punkt = .offen then .offen
  else if person = .besteht && punkt = .besteht then .besteht
  else .nichtGeregelt

/-- Beispiele zu § 465 (beidseitig): Zugunsten Angeklagter, Vertreter und Staatsanwaltschaft; andere nicht geregelt; zum Nachteil Ankläger und Privatbeteiligter (nur wegen der Ansprüche), der Angeklagte nicht; Erben nur wegen der Ansprüche (offenes Verhältnis bleibt offen); Zusammensetzung. -/
theorem berufungsberechtigte_beispiele :
    berufungZugunsten .angeklagter = .besteht ∧ berufungZugunsten .gesetzlicherVertreterDesAngeklagten = .besteht ∧
    berufungZugunsten .staatsanwaltschaft = .besteht ∧ berufungZugunsten .privatbeteiligter = .nichtGeregelt ∧
    berufungZugunsten .andere = .nichtGeregelt ∧
    erbenBerufung .nein .strafe = .ausgeschlossen ∧ erbenBerufung .nein .privatrechtlicheAnsprueche = .nichtGeregelt ∧
    erbenBerufung .ja .strafe = .nichtGeregelt ∧ erbenBerufung .offen .strafe = .offen ∧ erbenBerufung .offen .hoeheDerAnsprueche = .nichtGeregelt ∧
    berufungZumNachteil .staatsanwaltschaft .strafe .schuldspruch .z1 .nein .nein = .besteht ∧
    berufungZumNachteil .privatanklaeger .schuld .freispruch .z1 .nein .nein = .besteht ∧
    berufungZumNachteil .privatbeteiligter .privatrechtlicheAnsprueche .schuldspruch .z1 .nein .nein = .besteht ∧
    berufungZumNachteil .privatbeteiligter .hoeheDerAnsprueche .schuldspruch .z1 .nein .nein = .besteht ∧
    berufungZumNachteil .privatbeteiligter .strafe .schuldspruch .z1 .nein .nein = .ausgeschlossen ∧
    berufungZumNachteil .privatbeteiligter .nichtigkeit .freispruch .z4 .ja .ja = .besteht ∧
    berufungZumNachteil .privatbeteiligter .nichtigkeit .freispruch .z4 .nein .ja = .ausgeschlossen ∧
    berufungZumNachteil .privatbeteiligter .nichtigkeit .freispruch .z4 .ja .offen = .offen ∧
    berufungZumNachteil .angeklagter .strafe .schuldspruch .z1 .nein .nein = .ausgeschlossen ∧
    berufungZumNachteil .erbenDesPrivatbeteiligten .privatrechtlicheAnsprueche .schuldspruch .z1 .nein .nein = .ausgeschlossen ∧
    berufungErgreifbar .angeklagter .zumVorteil .strafe .schuldspruch .z1 .nein .nein .nein false false = .besteht ∧
    berufungErgreifbar .angeklagter .zumVorteil .strafe .schuldspruch .z1 .nein .nein .nein true false = .ausgeschlossen ∧
    berufungErgreifbar .staatsanwaltschaft .zumNachteil .schuld .schuldspruch .z1 .nein .nein .nein false false = .besteht ∧
    berufungErgreifbar .privatbeteiligter .zumNachteil .strafe .schuldspruch .z1 .nein .nein .nein false false = .ausgeschlossen ∧
    berufungErgreifbar .andere .zumVorteil .strafe .schuldspruch .z1 .nein .nein .nein false false = .nichtGeregelt ∧
    berufungErgreifbar .andere .zumVorteil .schuld .schuldspruch .z1 .nein .nein .nein false false = .nichtGeregelt ∧
    berufungErgreifbar .erbenDesAngeklagten .zumVorteil .schuld .schuldspruch .z1 .nein .nein .nein false false = .ausgeschlossen ∧
    berufungErgreifbar .erbenDesAngeklagten .zumVorteil .privatrechtlicheAnsprueche .schuldspruch .z1 .nein .nein .nein false false = .nichtGeregelt ∧
    berufungErgreifbar .erbenDesAngeklagten .zumVorteil .schuld .schuldspruch .z1 .nein .nein .offen false false = .offen := by
  decide

/-- Rechtsprechung (RS0099882) zu § 465, zu den Fassungen von 1961 (Jugendgerichtsgesetz 1961): Das Recht, den Beschluss auf Zurückweisung einer Nichtigkeitsbeschwerde mit einem Rechtsmittel zu bekämpfen, steht dem gesetzlichen Vertreter eines nicht mehr jugendlichen Minderjährigen nur zu, wenn er das zurückgewiesene Rechtsmittel selbst kraft eigenen Rechts zugunsten des Minderjährigen erhoben hat (notwendige Bedingung). Die Geltung für das heutige Recht ist die Lesart (Eingabe): bei `ja` fehlt das eigene Recht: ausgeschlossen; bei `nein` sagt der Rechtssatz nichts; bei `offen` bleibt es offen.
    * Rechtsprechung zu § 465. -/
def beschwerdeGegenZurueckweisungVertreter (rs0099882Gilt : Wertung) (rechtsmittelKraftEigenenRechtsErhoben : Bool) : Ausgang :=
  if rechtsmittelKraftEigenenRechtsErhoben then .nichtGeregelt
  else match rs0099882Gilt with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Beispiele zur Lesart von RS0099882 (beidseitig). -/
theorem beschwerde_vertreter_beispiele :
    beschwerdeGegenZurueckweisungVertreter .ja false = .ausgeschlossen ∧ beschwerdeGegenZurueckweisungVertreter .ja true = .nichtGeregelt ∧
    beschwerdeGegenZurueckweisungVertreter .nein false = .nichtGeregelt ∧ beschwerdeGegenZurueckweisungVertreter .offen false = .offen := by
  decide

/-! ## § 468: Nichtigkeitsgründe der Berufung gegen Urteile der Bezirksgerichte -/

/-- Die Stellen des Katalogs in § 468 Abs 1: Z 1 (örtliche Unzuständigkeit, Besetzung, ausgeschlossener Richter), Z 2 (sachliche Unzuständigkeit), Z 2a (Verlesung nichtiger Protokolle), Z 3 (Nichtigkeitsvorschriften sowie die Gründe der Z 4 und 5 des § 281) und Z 4 (die Gründe der Z 6 bis 11 des § 281). -/
inductive Katalogstelle where
  | z1
  | z2
  | z2a
  | z3
  | z4
  deriving DecidableEq, Repr

/-- Die Stelle des Katalogs, unter der ein Grund des § 281 Abs 1 im Berufungsverfahren geltend gemacht werden kann: Z 4 und Z 5 des § 281 unter Z 3, die Z 6 bis 11 (mit Z 9 lit a bis c, Z 10 und Z 10a) unter Z 4. Für die Gründe Z 1, 1a, 2 und 3 des § 281 hat § 468 eigene Gründe (Z 1, Z 2a und Z 3 erster Teil) mit eigenem Wortlaut; die Zuordnung ist dort nicht geregelt, ebenso nicht für Z 1a. Z 5a gehört nicht dazu (RS0132515).
    * @key p468/abs1/z3
    * @key p468/abs1/z4 -/
def katalogstelleVon281 (g : Nichtigkeitsgrund) : Ausgang × Option Katalogstelle :=
  match g with
  | .z4 | .z5 => (.besteht, some .z3)
  | .z6 | .z7 | .z8 | .z9a | .z9b | .z9c | .z10 | .z10a | .z11 => (.besteht, some .z4)
  | .z5a => (.ausgeschlossen, none)
  | .z1 | .z1a | .z2 | .z3 => (.nichtGeregelt, none)

/-- § 468 Abs 1 Satz 1 mit RS0132515: Wegen Nichtigkeit kann die Berufung „nur aus einem der folgenden Gründe“ ergriffen werden, sofern sie nicht nach besonderen gesetzlichen Vorschriften auch in anderen Fällen zugelassen ist. Die Gründe der Z 4 und 5 und der Z 6 bis 11 des § 281 sind genannt (`besteht`: in dieser Rechnung steht die Zuordnung zur Stelle fest); die Tatsachenrüge der Z 5a ist ausgeschlossen (RS0132515: in Verfahren mit Berufung wegen des Schuldausspruchs nicht zu erheben; der Katalog nennt sie nicht, „nur“); für die Gründe der Z 1, 1a, 2 und 3 des § 281 hat § 468 eigene Gründe, die Zuordnung ist nicht geregelt. Eine besondere Vorschrift, die weitere Gründe zulässt, kommt als Eingabe.
    * @key p468/abs1/satz1 -/
def grundImKatalog (g : Nichtigkeitsgrund) (besondereVorschriftLaesstWeitereZu : Bool) : Ausgang :=
  match (katalogstelleVon281 g).1 with
  | .ausgeschlossen => if besondereVorschriftLaesstWeitereZu then .nichtGeregelt else .ausgeschlossen
  | a => a

/-- Beispiele zum Katalog (beidseitig): Z 4 und Z 5 unter Z 3, Z 6 bis 11 unter Z 4; Z 5a ausgeschlossen, außer eine besondere Vorschrift lässt weitere Gründe zu; Z 1, 1a, 2 und 3 des § 281 nicht geregelt. -/
theorem katalog_beispiele :
    (katalogstelleVon281 .z4).2 = some .z3 ∧ (katalogstelleVon281 .z5).2 = some .z3 ∧ (katalogstelleVon281 .z6).2 = some .z4 ∧
    (katalogstelleVon281 .z9b).2 = some .z4 ∧ (katalogstelleVon281 .z10a).2 = some .z4 ∧ (katalogstelleVon281 .z11).2 = some .z4 ∧
    (katalogstelleVon281 .z5a).2 = none ∧ (katalogstelleVon281 .z1).2 = none ∧
    grundImKatalog .z5 false = .besteht ∧ grundImKatalog .z11 false = .besteht ∧
    grundImKatalog .z5a false = .ausgeschlossen ∧ grundImKatalog .z5a true = .nichtGeregelt ∧
    grundImKatalog .z1 false = .nichtGeregelt ∧ grundImKatalog .z1a false = .nichtGeregelt ∧
    grundImKatalog .z2 false = .nichtGeregelt ∧ grundImKatalog .z3 false = .nichtGeregelt := by
  decide

/-- § 468 Abs 1 Z 1: Das Bezirksgericht war örtlich unzuständig oder nicht gehörig besetzt, oder ein gesetzlich ausgeschlossener Richter (§§ 43 und 46) hat das Urteil gefällt. Jeder der drei Fälle ist für sich hinreichend (`besteht`), ein verneinter sagt nichts (`nichtGeregelt`), ein offener bleibt `offen`; die Fälle sind Wertungen.
    * @key p468/abs1/z1 -/
def z1GrundLiegtVor (oertlichUnzustaendig nichtGehoerigBesetzt ausgeschlossenerRichter : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.oder oertlichUnzustaendig nichtGehoerigBesetzt) ausgeschlossenerRichter)

/-- § 468 Abs 1 Z 2: Das Bezirksgericht war nicht zuständig, weil die Tat in die Zuständigkeit des Landesgerichts fällt: hinreichend (`besteht`); Wertung der Zuständigkeit (RS0101722: keine von Amts wegen wahrzunehmende Nichtigkeit, nur auf Rüge, siehe `z2Wahrnehmung`).
    * @key p468/abs1/z2 -/
def z2GrundLiegtVor (tatFaelltInZustaendigkeitDesLandesgerichts : Wertung) : Ausgang :=
  vonWertungHinreichend tatFaelltInZustaendigkeitDesLandesgerichts

/-- Rechtsprechung (RS0101722) zu § 468 Abs 1 Z 2: Die sachliche Unzuständigkeit eines Bezirksgerichts begründet keine von Amts wegen wahrzunehmende Nichtigkeit; das Berufungsgericht kann sie nur im Fall der Geltendmachung des Nichtigkeitsgrundes der Z 2 wahrnehmen: ohne Geltendmachung `ausgeschlossen`, mit ihr nicht geregelt (die Voraussetzungen prüft `z2GrundLiegtVor`). Der Rechtssatz stammt von 1974 (StPAG, Neufassung der §§ 363, 468 und 475 StPO); er gilt für das geltende Recht als Lesart (Eingabe): `ja` beschränkt die Wahrnehmung auf die Rüge, `nein` sagt nichts, `offen` bleibt offen.
    * Rechtsprechung zu § 468. -/
def z2Wahrnehmung (rs0101722Gilt : Wertung) (grundGeltendGemacht : Bool) : Ausgang :=
  if grundGeltendGemacht then .nichtGeregelt
  else match rs0101722Gilt with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- § 468 Abs 1 Z 2a: Ein Protokoll oder ein anderes amtliches Schriftstück über eine nichtige Erkundigung oder Beweisaufnahme im Ermittlungsverfahren wurde in der Hauptverhandlung verlesen: Der Grund liegt vor (`besteht`), wenn beides zutrifft; die Verlesung ohne nichtige Erkundigung oder die nichtige Erkundigung ohne Verlesung begründen ihn nicht (`ausgeschlossen`, der Text nennt beides als Merkmal).
    * @key p468/abs1/z2a -/
def z2aGrundLiegtVor (nichtigeErkundigungOderBeweisaufnahme verlesenInDerHauptverhandlung : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.und nichtigeErkundigungOderBeweisaufnahme verlesenInDerHauptverhandlung)

/-- Die Vorschriften, deren Beobachtung das Gesetz nach § 468 Abs 1 Z 3 bei sonstiger Nichtigkeit vorschreibt, mit Paragraph (Nummer), Buchstabenzusatz und Absatz (0 für „ohne Absatz“): §§ 115j Abs 1, 126 Abs 4, 140 Abs 1, 144 Abs 1, 155 Abs 1, 157 Abs 2 und 159 Abs 3, 221 Abs 2 (455 Abs 1), 228, 250, 252, 260, 271, 427 sowie 439 Abs 1 und 2. -/
def nichtigkeitsvorschriften : List (Nat × String × Nat) :=
  [(115, "j", 1), (126, "", 4), (140, "", 1), (144, "", 1), (155, "", 1), (157, "", 2), (159, "", 3), (221, "", 2), (455, "", 1),
    (228, "", 0), (250, "", 0), (252, "", 0), (260, "", 0), (271, "", 0), (427, "", 0), (439, "", 1), (439, "", 2)]

/-- § 468 Abs 1 Z 3 erster Teil: Wurde eine Vorschrift verletzt oder vernachlässigt, deren Beobachtung das Gesetz bei sonstiger Nichtigkeit vorschreibt (die in der Klammer genannten), liegt der Grund vor: Ist die Vorschrift genannt und verletzt, `besteht` er; ist sie genannt und nicht verletzt, `ausgeschlossen`; offene Verletzung ist `offen`. Eine nicht genannte Vorschrift regelt der Text nicht (`nichtGeregelt`: die Klammer zählt auf, ohne „nur“).
    * @key p468/abs1/z3 -/
def z3VorschriftGeruegt (nr : Nat) (zusatz : String) (absatz : Nat) (verletztOderVernachlaessigt : Wertung) : Ausgang :=
  if nichtigkeitsvorschriften.contains (nr, zusatz, absatz) then vonWertungAusloesend verletztOderVernachlaessigt else .nichtGeregelt

/-- Beispiele zu Z 1, 2, 2a und 3 (beidseitig): jeder Fall der Z 1; die Z 2 nur auf Geltendmachung; Z 2a nur mit beidem; jede der genannten Vorschriften (alle 17 Einträge von `nichtigkeitsvorschriften`), nicht aber eine nicht genannte. -/
theorem z1_bis_z3_beispiele :
    z1GrundLiegtVor .ja .nein .nein = .besteht ∧ z1GrundLiegtVor .nein .ja .nein = .besteht ∧ z1GrundLiegtVor .nein .nein .ja = .besteht ∧
    z1GrundLiegtVor .nein .nein .nein = .nichtGeregelt ∧ z1GrundLiegtVor .nein .offen .nein = .offen ∧
    z2GrundLiegtVor .ja = .besteht ∧ z2GrundLiegtVor .nein = .nichtGeregelt ∧
    z2Wahrnehmung .ja false = .ausgeschlossen ∧ z2Wahrnehmung .ja true = .nichtGeregelt ∧ z2Wahrnehmung .nein false = .nichtGeregelt ∧
    z2Wahrnehmung .offen false = .offen ∧
    z2aGrundLiegtVor .ja .ja = .besteht ∧ z2aGrundLiegtVor .ja .nein = .ausgeschlossen ∧ z2aGrundLiegtVor .nein .ja = .ausgeschlossen ∧
    z2aGrundLiegtVor .ja .offen = .offen ∧
    z3VorschriftGeruegt 221 "" 2 .ja = .besteht ∧ z3VorschriftGeruegt 455 "" 1 .ja = .besteht ∧ z3VorschriftGeruegt 427 "" 0 .ja = .besteht ∧
    z3VorschriftGeruegt 439 "" 1 .ja = .besteht ∧ z3VorschriftGeruegt 439 "" 2 .ja = .besteht ∧ z3VorschriftGeruegt 115 "j" 1 .ja = .besteht ∧
    z3VorschriftGeruegt 221 "" 2 .nein = .ausgeschlossen ∧ z3VorschriftGeruegt 221 "" 2 .offen = .offen ∧
    z3VorschriftGeruegt 126 "" 4 .ja = .besteht ∧ z3VorschriftGeruegt 140 "" 1 .ja = .besteht ∧ z3VorschriftGeruegt 144 "" 1 .ja = .besteht ∧
    z3VorschriftGeruegt 155 "" 1 .ja = .besteht ∧ z3VorschriftGeruegt 157 "" 2 .ja = .besteht ∧ z3VorschriftGeruegt 159 "" 3 .ja = .besteht ∧
    z3VorschriftGeruegt 228 "" 0 .ja = .besteht ∧ z3VorschriftGeruegt 250 "" 0 .ja = .besteht ∧ z3VorschriftGeruegt 252 "" 0 .ja = .besteht ∧
    z3VorschriftGeruegt 260 "" 0 .ja = .besteht ∧ z3VorschriftGeruegt 271 "" 0 .ja = .besteht ∧
    z3VorschriftGeruegt 439 "" 3 .ja = .nichtGeregelt ∧ z3VorschriftGeruegt 300 "" 0 .ja = .nichtGeregelt := by
  decide

/-- § 468 Abs 2 Satz 1, Bedingungen für Z 1: Der Grund der Z 1 kann nur unter den Bedingungen des § 281 geltend gemacht werden (Brücke: die Ausnahme des Schlussteils der Z 1, `Nichtigkeitsgruende.z1AusnahmeGesperrt`): Eine Sperre schlägt den vorliegenden Grund, sonst `besteht` die Geltendmachung bei vorliegendem Grund (`Nichtigkeitsgruende.geltendmachungMoeglich`).
    * @key p468/abs2/satz1 -/
def z1Geltendmachung (oertlichUnzustaendig nichtGehoerigBesetzt ausgeschlossenerRichter bekanntVorOderWaehrendDerHauptverhandlung rechtzeitigGeltendGemacht : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Nichtigkeitsgruende.geltendmachungMoeglich
    (AustrianLawLean.StPO.Nichtigkeitsgruende.z1AusnahmeGesperrt bekanntVorOderWaehrendDerHauptverhandlung rechtzeitigGeltendGemacht)
    (z1GrundLiegtVor oertlichUnzustaendig nichtGehoerigBesetzt ausgeschlossenerRichter)

/-- § 468 Abs 2 Satz 1, Bedingungen für Z 3 zum Nachteil des Angeklagten: Der Grund der Z 3 kann nur unter den in §§ 281 und 282 Abs 2 bezeichneten Bedingungen geltend gemacht werden, „doch wird auch der Ankläger der Geltendmachung eines Nichtigkeitsgrundes deshalb nicht verlustig, weil er hinsichtlich eines Formgebrechens die Entscheidung des Richters nicht begehrt und sich die Beschwerde nicht sofort nach Verweigerung oder Verkündung der Entscheidung vorbehalten hat“. Das Modell ruft die Bedingungen des § 281 Abs 3 Satz 2 auf (`Nichtigkeitsgruende.z234ZumNachteil`); für den Ankläger fallen die beiden genannten Bedingungen (Entscheidung begehrt, Beschwerde vorbehalten) weg, die übrigen (Erkennbarkeit des Einflusses, Widersetzen) bleiben. Der Fall des § 282 Abs 2 (Privatbeteiligter) ist wie dort ausgenommen. RS0131615 nennt zum Nachteil nur den Ankläger, der ohnehin befreit ist: Die Lesart zum Rechtssatz ändert hier nichts (Satz `anklaeger_nicht_verlustig`); für den Privatbeteiligten sagt der Rechtssatz nichts.
    * @key p468/abs2/satz1 -/
def z3GeltendmachungZumNachteil (istAnklaeger fallDes282Abs2 : Bool) (einflussErkennbar widersetzt entscheidungBegehrt vorbehaltSofort : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumNachteil .z3 .zumNachteil fallDes282Abs2 einflussErkennbar widersetzt
    (if istAnklaeger then .ja else entscheidungBegehrt) (if istAnklaeger then .ja else vorbehaltSofort)

/-- Zwei Lesarten zur Rüge bei der Z 3 zugunsten des Angeklagten: Der Wortlaut des § 468 Abs 2 Satz 1 nennt nur den Ankläger als von Begehren und Vorbehalt befreit, die Rüge ist dann für den Angeklagten Bedingung (Gegenschluss aus „auch der Ankläger“); nach RS0131615 hängt die Legitimation des Angeklagten nicht von einer Rüge gegen den Beschluss ab. -/
inductive LesartRuege where
  /-- Die Rüge (Begehren der Entscheidung und sofortiger Vorbehalt der Beschwerde) ist Bedingung. -/
  | wortlaut
  /-- RS0131615: Die Legitimation hängt nicht von der Rüge ab. -/
  | rechtssatz
  deriving DecidableEq, Repr

/-- Zwei Ausgänge zu einem verbinden: Gehen sie gleich aus, steht das Ergebnis fest; sonst ist es offen (Lesarten). -/
def ausgangLesarten (a b : Ausgang) : Ausgang := if a = b then a else .offen

/-- Das Ergebnis einer Rechnung, die von der Lesart abhängt, zu einer Eingabe, ob der Rechtssatz gilt: `ja` rechnet nach dem Rechtssatz, `nein` nach dem Wortlaut, bei `offen` gehen beide Lesarten in die Rechnung ein und ein Unterschied bleibt offen. -/
def nachLesart (f : LesartRuege → Ausgang) : Wertung → Ausgang
  | .ja => f .rechtssatz
  | .nein => f .wortlaut
  | .offen => ausgangLesarten (f .wortlaut) (f .rechtssatz)

/-- § 468 Abs 2 Satz 1 mit § 281 Abs 3 Satz 1 und RS0131615, Z 3 zugunsten des Angeklagten: Die Geltendmachung ist ausgeschlossen, wenn unzweifelhaft erkennbar ist, dass die Formverletzung keinen dem Angeklagten nachteiligen Einfluss üben konnte (`Nichtigkeitsgruende.z234ZumVorteil`). Nach der Lesart des Wortlauts ist daneben die Rüge Bedingung („nur“ unter den Bedingungen des § 281): Fehlt das Begehren der Entscheidung oder der sofortige Vorbehalt, ist die Geltendmachung ausgeschlossen; nach RS0131615 hängt sie nicht von der Rüge ab. Sind die Bedingungen erfüllt, sagt die Vorschrift allein nichts (nicht geregelt). Ob der Rechtssatz gilt, ist eine Eingabe; geht das Ergebnis nach beiden Lesarten verschieden aus, ist es offen.
    * @key p468/abs2/satz1 -/
def z3GeltendmachungZumVorteil (rechtssatzGilt unzweifelhaftKeinNachteiligerEinfluss entscheidungBegehrt vorbehaltSofort : Wertung) : Ausgang :=
  nachLesart (fun l =>
    AustrianLawLean.StPO.Nichtigkeitsgruende.sperrenVerbinden
      (AustrianLawLean.StPO.Nichtigkeitsgruende.z234ZumVorteil .z3 .zumVorteil unzweifelhaftKeinNachteiligerEinfluss)
      (match l with
        | .wortlaut => vonWertungNotwendig (Wertung.und entscheidungBegehrt vorbehaltSofort)
        | .rechtssatz => .nichtGeregelt)) rechtssatzGilt

/-- Der Ankläger verliert die Geltendmachung nicht, weil er die Entscheidung nicht begehrt und die Beschwerde nicht vorbehalten hat (Allsatz über beide Wertungen); die beiden Bedingungen sind für ihn unerheblich. -/
theorem anklaeger_nicht_verlustig (f : Bool) (e w : Wertung) (b1 b2 v1 v2 : Wertung) :
    z3GeltendmachungZumNachteil true f e w b1 v1 = z3GeltendmachungZumNachteil true f e w b2 v2 := by
  rfl

/-- Für den Privatbeteiligten (nicht den Ankläger; RS0131615 nennt ihn nicht) bleiben die Bedingungen des § 281 Abs 3 Satz 2 erhalten: Fehlt ihm das Begehren der Entscheidung, ist die Geltendmachung zum Nachteil ausgeschlossen (Allsatz über die übrigen Eingaben), außer im Fall des § 282 Abs 2. -/
theorem anderer_braucht_begehren (f : Bool) (e w v : Wertung) (h : f = false) :
    z3GeltendmachungZumNachteil false f e w .nein v = .ausgeschlossen := by
  subst h
  cases e <;> cases w <;> cases v <;> rfl

/-- Die Lesart zu RS0131615 entscheidet über die Rüge des Angeklagten: Fehlt das Begehren der Entscheidung oder der sofortige Vorbehalt, ist die Geltendmachung der Z 3 zu seinen Gunsten nach dem Wortlaut ausgeschlossen, nach dem Rechtssatz nicht, und bei offener Geltung des Rechtssatzes offen (Allsatz über die übrigen Eingaben, soweit der Einfluss nicht unzweifelhaft fehlt). -/
theorem rechtssatz_entscheidet_ueber_begehren (b v : Wertung) (h : b = .nein ∨ v = .nein) :
    z3GeltendmachungZumVorteil .nein .nein b v = .ausgeschlossen ∧ z3GeltendmachungZumVorteil .ja .nein b v = .nichtGeregelt ∧
    z3GeltendmachungZumVorteil .offen .nein b v = .offen := by
  cases b <;> cases v <;> first | decide | (exfalso; revert h; decide)

/-- Der Ausschluss wegen unzweifelhaft fehlenden Nachteils gilt nach jeder Lesart (feststehend schlägt offen): Ist erkennbar, dass kein nachteiliger Einfluss möglich war, ist die Geltendmachung ausgeschlossen, auch bei offener Geltung des Rechtssatzes. -/
theorem kein_nachteil_schlaegt_lesart (r b v : Wertung) :
    z3GeltendmachungZumVorteil r .ja b v = .ausgeschlossen := by
  cases r <;> cases b <;> cases v <;> decide

/-- Beispiele zu Abs 2: Z 1 mit Sperre (bekannt, nicht rechtzeitig gerügt) und ohne; Z 3 zum Nachteil: für den Ankläger genügen Einfluss und Widersetzen, für den Privatbeteiligten sind auch Begehren und Vorbehalt nötig; der Fall des § 282 Abs 2 ist ausgenommen; Z 3 zugunsten des Angeklagten: Ohne Begehren ist die Geltendmachung nach dem Wortlaut ausgeschlossen, nach RS0131615 nicht geregelt, bei offener Geltung des Rechtssatzes offen; ein unzweifelhaft fehlender Nachteil schließt sie nach jeder Lesart aus. -/
theorem abs2_beispiele :
    z1Geltendmachung .ja .nein .nein .ja .nein = .ausgeschlossen ∧ z1Geltendmachung .ja .nein .nein .nein .nein = .besteht ∧
    z1Geltendmachung .nein .nein .nein .nein .nein = .nichtGeregelt ∧ z1Geltendmachung .nein .nein .nein .ja .nein = .ausgeschlossen ∧ z1Geltendmachung .ja .nein .nein .offen .nein = .offen ∧
    z3GeltendmachungZumNachteil true false .ja .ja .nein .nein = .nichtGeregelt ∧
    z3GeltendmachungZumNachteil false false .ja .ja .nein .ja = .ausgeschlossen ∧
    z3GeltendmachungZumNachteil false false .ja .ja .ja .ja = .nichtGeregelt ∧
    z3GeltendmachungZumNachteil true false .nein .ja .ja .ja = .ausgeschlossen ∧
    z3GeltendmachungZumNachteil true false .ja .nein .ja .ja = .ausgeschlossen ∧
    z3GeltendmachungZumNachteil true true .nein .nein .nein .nein = .nichtGeregelt ∧
    z3GeltendmachungZumVorteil .nein .nein .nein .ja = .ausgeschlossen ∧ z3GeltendmachungZumVorteil .ja .nein .nein .ja = .nichtGeregelt ∧
    z3GeltendmachungZumVorteil .offen .nein .nein .ja = .offen ∧ z3GeltendmachungZumVorteil .offen .nein .ja .ja = .nichtGeregelt ∧
    z3GeltendmachungZumVorteil .nein .ja .ja .ja = .ausgeschlossen ∧ z3GeltendmachungZumVorteil .offen .offen .ja .ja = .offen ∧
    z3GeltendmachungZumVorteil .nein .nein .offen .ja = .offen ∧ z3GeltendmachungZumVorteil .ja .nein .offen .ja = .nichtGeregelt := by
  decide

/-- Die Art der Rüge gegen einen Freispruch im Zweifel (RS0127315). -/
inductive Freispruchruege where
  /-- Ein Begründungsmangel bloß in Ansehung der Negativfeststellung zur Täterschaft. -/
  | begruendungsmangelNegativfeststellung
  /-- Ein Feststellungsmangel hinsichtlich der Tatbestandsmerkmale ohne Konstatierungen (Z 9 lit a). -/
  | feststellungsmangel
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0127315) zu § 468: Gründet das Gericht den Freispruch auf die Verneinung der Täterschaft im Zweifel, ohne eine Aussage zu sämtlichen Tatbestandselementen zu treffen, reicht es für den Erfolg der Nichtigkeitsbeschwerde nicht hin, einen Begründungsmangel bloß in Ansehung der Negativfeststellung aufzuzeigen (`ausgeschlossen`); vielmehr ist hinsichtlich der Merkmale ohne Konstatierungen ein Feststellungsmangel geltend zu machen (`besteht` als der Weg des Rechtssatzes). Ohne diese Lage (Aussage zu allen Tatbestandselementen) sagt der Rechtssatz nichts (`nichtGeregelt`). Der Rechtssatz betrifft die Nichtigkeitsbeschwerde; die Berufung wegen Nichtigkeit nach Z 3 und Z 4 greift dieselben Gründe des § 281 auf (Analogie).
    * Rechtsprechung zu § 468. -/
def freispruchImZweifelRuege (keineAussageZuSaemtlichenTatbestandselementen : Bool) (r : Freispruchruege) : Ausgang :=
  if !keineAussageZuSaemtlichenTatbestandselementen then .nichtGeregelt
  else match r with
    | .begruendungsmangelNegativfeststellung => .ausgeschlossen
    | .feststellungsmangel => .besteht

/-- Rechtsprechung (RS0098800) zu § 468: Die Urteilsform für das Unzuständigkeitsurteil (§§ 261 und 488 Z 6) und dessen Bekämpfung (§ 281 Abs 1 Z 6, § 489 Abs 1, § 468 Abs 1 Z 4, § 475 Abs 3) ist allein für den Ausspruch der Kompetenz eines Gerichts höherer Organisationsstufe vorgesehen (`besteht`); für andere Unzuständigkeitsentscheidungen kann sie auch im Weg der Analogie nicht in Anspruch genommen werden (`ausgeschlossen`).
    * Rechtsprechung zu § 468. -/
def unzustaendigkeitsurteil (gerichtHoehererOrganisationsstufe : Bool) : Ausgang :=
  if gerichtHoehererOrganisationsstufe then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0109969) zu § 468: Dem Berufungsgericht ist es möglich, eine Nichtigkeit nach § 281 Abs 1 Z 11 bei der Entscheidung über die gegen den Strafausspruch gerichtete Berufung zu berücksichtigen, also ohne Aufhebung des Strafausspruchs (`besteht`); bei einer Berufung gegen einen anderen Punkt sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 468. -/
def z11BeiStrafberufungBeruecksichtigen (p : Berufungspunkt) : Ausgang :=
  match p with
  | .strafe => .besteht
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0107446) zu § 468: Weicht die schriftliche Urteilsausfertigung vom mündlich verkündeten Ausspruch über die Dauer der tatsächlich verhängten Freiheitsstrafe ab, ist das bezirksgerichtliche Urteil mit dem Nichtigkeitsgrund des § 468 Abs 1 Z 3 behaftet (`besteht`); sonst sagt der Rechtssatz nichts. Zur Spannung mit RS0125533 (das Rechtsmittelgericht hat amtswegig nur nach der Ausfertigung zu entscheiden) siehe den Modulkopf.
    * Rechtsprechung zu § 468. -/
def abweichungDerAusfertigungVomVerkuendetenStrafausspruch (weichtInDerDauerDerFreiheitsstrafeAb : Bool) : Ausgang :=
  if weichtInDerDauerDerFreiheitsstrafeAb then .besteht else .nichtGeregelt

/-- Beispiele zu den Rechtssätzen zu § 468 (beidseitig). -/
theorem rechtssaetze_468_beispiele :
    freispruchImZweifelRuege true .begruendungsmangelNegativfeststellung = .ausgeschlossen ∧
    freispruchImZweifelRuege true .feststellungsmangel = .besteht ∧
    freispruchImZweifelRuege false .begruendungsmangelNegativfeststellung = .nichtGeregelt ∧
    freispruchImZweifelRuege false .feststellungsmangel = .nichtGeregelt ∧
    unzustaendigkeitsurteil true = .besteht ∧ unzustaendigkeitsurteil false = .ausgeschlossen ∧
    z11BeiStrafberufungBeruecksichtigen .strafe = .besteht ∧ z11BeiStrafberufungBeruecksichtigen .schuld = .nichtGeregelt ∧
    abweichungDerAusfertigungVomVerkuendetenStrafausspruch true = .besteht ∧ abweichungDerAusfertigungVomVerkuendetenStrafausspruch false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.BerufungBezirksgericht
