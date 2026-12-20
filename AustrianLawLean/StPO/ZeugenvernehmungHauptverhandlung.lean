import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.KontradiktorischeVernehmung
import AustrianLawLean.StPO.ErkundigungenVernehmungen
import AustrianLawLean.StPO.VerhandlungsleitungOrdnung
import AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung

/-!
# Vernehmung der Zeugen und Sachverständigen in der Hauptverhandlung (§§ 247, 247a, 248, 249, 250, 251 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 247 (`NOR40093206`), § 247a (`NOR40106008`), § 248 (`NOR40093207`), § 249 (`NOR40181054`), § 250 (`NOR40217883`), § 251 (`NOR40093216`).

Das Modul rechnet, **wie Zeugen und Sachverständige in der Hauptverhandlung vernommen werden** (§ 247: einzeln, in Anwesenheit der Beteiligten, Erinnerung an die Wahrheit und Belehrung), **die Vernehmung per Video** (§ 247a: wegen Alters, Krankheit, Gebrechlichkeit, im Fall des § 153 Abs 4 und bei Auslandsaufenthalt mit Rechtshilfe), **das Vorgehen des Vorsitzenden** (§ 248: Vorschriften des Ermittlungsverfahrens, Entfernung beeinflussbarer Zeugen, Anwesenheit nach der Vernehmung, Stellungnahme des Angeklagten), **das Fragerecht** (§ 249: wer fragt, Zurückweisung, Beiziehung einer Person mit Fachwissen), **das Abtreten des Angeklagten** (§ 250: Befugnis, Mitteilung der Aussagen, Nichtigkeit, schonende Vernehmung der Opfer) und **die erneute Vernehmung nach Entfernung** (§ 251). Brücken führen zu `StPO.KontradiktorischeVernehmung` (§ 165 Abs 3), `StPO.ErkundigungenVernehmungen` (§ 153 Abs 4), `StPO.VorbereitungHauptverhandlung` (Privatgutachter, Beteiligte), `StPO.VerhandlungsleitungOrdnung` (vorgreifende Beweiswürdigung) und `StPO.ZeugenAussagepflichtBefreiung` (Gegenstand der Aussage).

Zitate:
* **§ 247 StPO:**
  * § 247 Satz 1: „Zeugen und Sachverständige werden einzeln aufgerufen und in Anwesenheit der Beteiligten des Verfahrens vernommen.“
  * § 247 Satz 2: „Sie sind vor ihrer Vernehmung zur Angabe der Wahrheit zu erinnern und über die Folgen einer falschen Aussage zu belehren.“
* **§ 247a StPO:**
  * § 247a Abs 1 Satz 1: „Ein Zeuge, der wegen seines Alters, wegen Krankheit oder Gebrechlichkeit oder aus sonstigen erheblichen Gründen nicht in der Lage ist, vor Gericht zu erscheinen, kann unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung vernommen werden.“
  * § 247a Abs 1 Satz 2: „Gleiches gilt in dem in § 153 Abs. 4 geregelten Fall, soweit Ankläger und Verteidiger einverstanden sind oder dies übereinstimmend beantragen.“
  * § 247a Abs 2: „Ein Zeuge, der wegen seines Aufenthalts im Ausland nicht in der Lage oder nicht willens ist, vor Gericht zu erscheinen, kann in gleicher Weise vernommen werden, sofern die zuständige ausländische Behörde Rechtshilfe leistet.“
* **§ 248 StPO:**
  * § 248 Abs 1 Satz 1: „Der Vorsitzende hat bei der Vernehmung von Zeugen und Sachverständigen grundsätzlich nach den für Vernehmungen im Ermittlungsverfahren geltenden Bestimmungen vorzugehen.“
  * § 248 Abs 1 Satz 2: „Ist zu besorgen, dass der zu vernehmende Zeuge durch die Anwesenheit von anderen Zeugen in einer freien und vollständigen Aussage beeinflusst werden könnte, so hat der Vorsitzende anzuordnen, dass die betreffenden Zeugen den Verhandlungsort verlassen.“
  * § 248 Abs 2 Satz 1: „Zeugen und Sachverständige haben nach ihrer Vernehmung so lange in der Sitzung anwesend zu bleiben, bis sie der Vorsitzende entlässt.“
  * § 248 Abs 2 Satz 2: „Zeugen dürfen einander wegen ihrer Aussagen nicht zur Rede stellen.“
  * § 248 Abs 3: „Dem Angeklagten muss nach der Vernehmung eines jeden Zeugen, Sachverständigen oder Mitangeklagten die Möglichkeit zur Stellungnahme zu den jeweiligen Aussagen geboten werden.“
* **§ 249 StPO:**
  * § 249 Abs 1 Satz 1: „Außer dem Vorsitzenden sind auch die übrigen Mitglieder des Schöffengerichts, die Beteiligten des Verfahrens und Opfer sowie deren Vertreter befugt, an jede zu vernehmende Person, nachdem sie das Wort hiezu vom Vorsitzenden erhalten haben, Fragen zu stellen.“
  * § 249 Abs 1 Satz 2: „Bei großem Verfahrensumfang ist dies nach Tunlichkeit zu thematisch zusammenhängenden Abschnitten zu gewähren.“
  * § 249 Abs 2: „Der Vorsitzende hat unzulässige Fragen zurückzuweisen; Fragen, die sonst unangemessen erscheinen, kann er untersagen.“
  * § 249 Abs 3 Satz 1: „Der Angeklagte kann zur Befragung eines Sachverständigen eine Person mit besonderem Fachwissen beiziehen, der ein Sitz neben dem Verteidiger zu gestatten ist.“
  * § 249 Abs 3 Satz 2: „Diese darf den Verteidiger bei der Fragestellung unterstützen oder selbst Fragen zu Befund und Gutachten an den Sachverständigen richten.“
* **§ 250 StPO:**
  * § 250 Abs 1 Satz 1: „Der Vorsitzende ist befugt, ausnahmsweise den Angeklagten während der Abhörung eines Zeugen oder eines Mitangeklagten aus dem Sitzungssaal abtreten zu lassen.“
  * § 250 Abs 1 Satz 2: „Er muß ihn aber, sobald er ihn nach seiner Wiedereinführung über den in seiner Abwesenheit verhandelten Gegenstand vernommen hat, von allem in Kenntnis setzen, was in seiner Abwesenheit vorgenommen wurde, insbesondere von den Aussagen, die inzwischen gemacht worden sind.“
  * § 250 Abs 2: „Ist diese Mitteilung unterblieben, so muß sie jedenfalls bei sonstiger Nichtigkeit vor Schluß des Beweisverfahrens nachgetragen werden.“
  * § 250 Abs 3 Satz 1: „Opfer gemäß § 65 Z 1 lit. a und besonders schutzbedürftige Opfer (§ 66a) hat der Vorsitzende auf ihren Antrag auf die in § 165 Abs. 3 beschriebene Art und Weise zu vernehmen; im Übrigen hat er bei der Vernehmung von Zeugen § 165 sinngemäß anzuwenden.“
  * § 250 Abs 3 Satz 2: „Dabei hat er auch den bei der Befragung nicht anwesenden Mitgliedern des Schöffengerichts Gelegenheit zu geben, die Vernehmung des Zeugen mitzuverfolgen und den Zeugen zu befragen.“
* **§ 251 StPO:**
  * § 251 Satz 1: „Die Beteiligten des Verfahrens können verlangen, dass sich Zeugen nach ihrer Vernehmung aus dem in § 248 Abs. 1 letzter Satz genannten Grund aus dem Sitzungssaal entfernen und später wieder aufgerufen und entweder allein oder in Gegenwart anderer Zeugen erneut vernommen werden.“
  * § 251 Satz 2: „Der Vorsitzende kann dies auch von Amts wegen anordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 247: 17 Treffer, 10 gelesen; § 247a: 2; § 248: 18 Treffer, 10 gelesen; § 249: 23 Treffer, 10 gelesen; § 250: 27 Treffer, 10 gelesen; § 251: 0 Treffer. Nicht abgefragt: die übrigen Treffer zu §§ 247, 248, 249 und 250, VwGH und VfGH. Dazu kommen die Rechtssätze RS0098941 und RS0098296, die bei § 234 stehen und die Mitteilung der Aussagen betreffen.

* **OGH RS0131757** (`ECLI:AT:OGH0002:2016:RS0131757`, 14Ns24/16i; 11Ns87/17w; 14Ns74/20y; 12Ns41/21g; 14Ns72/21f; 12Ns30/22s; 12Ns41/22h; 12Ns54/22w; 14Ns2/26v; 14Ns37/26s; 2026-05-20; zu § 247a): »Der Wohnsitz eines zu vernehmenden Zeugen im Sprengel des zuständigen Gerichts steht einer Delegierung auch dann entgegen, wenn es in Betreff der angedachten Vernehmung per Videokonferenz am Einverständnis bzw. übereinstimmenden Antrag der Verfahrensparteien iSd § 247a Abs 1 zweiter Satz StPO fehlt.«
  Gerechnet in `delegierungDerVernehmung` (der Wohnsitz im Sprengel des zuständigen Gerichts steht einer Delegierung entgegen, auch wenn das Einverständnis nach § 247a Abs 1 Satz 2 fehlt).
* **OGH RS0127314** (`ECLI:AT:OGH0002:2011:RS0127314`, 13Os135/11v; 15Os97/13y; 14Os30/14i; 14Os89/17w; 15Os70/20p; 2020-09-30; zu § 247a): »Die Möglichkeit, die Vernehmung gemäß § 247a Abs 2 StPO im Wege einer Videokonferenz durchzuführen, ändert nichts an der Verlesungszulässigkeit nach § 252 Abs 1 Z 1 StPO.«
  Gerechnet in `videokonferenzBegehrtUnterstellt` (das Begehren um Vernehmung per Videokonferenz ist dem Antrag auf Befragung nicht ohne weiteres zu unterstellen); der Teil zur Verlesungszulässigkeit nach § 252 Abs 1 Z 1 ist in `StPO.VerlesungProtokolle` gerechnet.
* **OGH RS0115712** (`ECLI:AT:OGH0002:2001:RS0115712`, 14Os73/01; 13Os178/03; 13Os135/03; 11Os115/05d; 11Os52/05i; 13Os42/06k; 12Os52/06y; 13Os85/06h; 11Os104/04; 12Os7/06f; 11Os154/07t; 13Os67/09s (13Os96/09f); 13Os12/10d; 14Os63/11p; 14Os79/12t; 15Os1/13f; 14Os119/14b (14Os120/14z); 15Os52/14g (15Os53/14d); 11Os5/15t; 11Os53/15a (11Os141/15t); 15Os26/16m; 11Os26/16g; 11Os10/16d; 14Os29/17x; 13Os80/17i; 13Os67/18d; 13Os80/18s; 12Os34/18v; 13Os92/19g; 13Os19/20y; 15Os16/20x; 15Os81/20f; 13Os66/21m; 15Os74/21b (15Os75/21z); 15Os100/21a; 12Os23/22g (12Os24/22d); 14Os139/22f; 11Os34/23v; 14Os50/23v; 13Os33/24p; 14Os130/23h; 14Os65/25b; 14Os115/25f; 14Os37/26m (14Os38/26h); 13Os24/26t; 15Os96/26w; 2026-10-19; zu § 248): »Die - außer dem Fall des § 252 Abs 1 StPO - in dessen Abhörung bestehende Beiziehung eines Sachverständigen zur Hauptverhandlung kann durch das Vorbringen erheblicher Einwendungen verhindert werden, auch wenn dieser bereits ein schriftliches Gutachten abgegeben hat (EvBl 1997/82). Nach § 248 Abs 1 erster Satz StPO hat das Gericht bei der Beurteilung solcher Einwendungen auf ihre rechtliche Erheblichkeit die für den Untersuchungsrichter in der Voruntersuchung erteilten Vorschriften zu beobachten, soweit sie nicht ihrer Natur nach als in der Hauptverhandlung unausführbar erscheinen.«
  Gerechnet in `sachverstaendigerAbhoerungVerhinderbar` (erhebliche Einwendungen können die Beiziehung verhindern, ausgenommen der Fall des § 252 Abs 1).
* **OGH RS0096368** (`ECLI:AT:OGH0002:1956:RS0096368`, 5Os828/56; 8Os178/59; 5Os204/53; 9Os170/59; 7Os72/60; 7Os246/60; 12Os106/66; 12Os104/66; 12Os118/67; 12Os93/70 (12Os94/70-12Os96/70); 10Os86/71; 12Os172/71; 10Os81/72; 9Os85/74; 13Os49/75; 9Os174/75; 11Os49/76; 13Os143/77; 9Os118/78; 9Os159/79; 11Os2/83; 11Os209/83; 13Os97/84; 9Os130/84; 12Os156/83; 11Os169/85; 10Os140/85; 13Os71/86; 11Os31/88; 11Os71/88; 13Os44/90; 11Os57/90 (11Os58/90); 11Os22/92 (11Os23/92; 11Os28/92); 12Os112/93; 11Os77/99; 11Os134/05y; 12Os44/07y; 11Os55/08k; 13Os149/08y (13Os150/08w); 12Os25/09g; 6Bkd6/09; 11Os161/10a (11Os15/11g; 11Os16/11d; 11Os17/11a); 14Os24/11b; 12Os47/16b; 11Os84/17p; 12Os6/18a; 14Os121/25p; 2026-02-17; zu § 248): »Beweismittel, die der Wahrheitsermittlung in wesentlichen Punkten dienlich sein können, dürfen nicht ungenützt bleiben. Erst wenn das Beweismittel abgeführt wurde, ist das Gericht in der Lage, sorgfältig und gewissenhaft zu prüfen, ob und inwieweit ihm ein Beweiswert zukommt. Es geht daher nicht an, einem Zeugen, ohne ihn gehört zu haben, die Glaubwürdigkeit mit der Begründung abzusprechen, dass er befangen sei.«
  Gerechnet in `beweisZurueckweisung` (Zeugen ohne Anhörung die Glaubwürdigkeit absprechen, und einen Entlastungsbeweis mit der Begründung ablehnen, die Sachlage sei durch Belastungsbeweise geklärt, ist unzulässig; Brücke zu `StPO.VerhandlungsleitungOrdnung.beweisverfahrenVorzeitigEinschraenken`).
* **OGH RS0113408** (`ECLI:AT:OGH0002:2000:RS0113408`, 13Os18/00; 14Os67/05t; 14Os60/07s; 13Os93/21g; 13Os56/23v; 2023-09-20; zu § 248): »Werden seitens der Parteien in Hinsicht auf die Art der Befragung von Zeugen keine Anträge gestellt (§ 238 StPO) fällt diese in die (alleinige) Kompetenz des Vorsitzenden, nicht des Gerichtshofes, was die §§ 248 ff StPO sogar ausdrücklich anordnen. Dazu ergangene prozessleitende Verfügungen des Vorsitzenden sind nur dann Gegenstand einer Anfechtung vor dem Obersten Gerichtshof, wenn sie eine ausdrücklich mit Nichtigkeit bedrohte Gesetzesverletzung betreffen. § 250 Abs 3 StPO sieht eine solche Sanktion nicht vor.«
  Gerechnet in `entscheiderUeberBefragung` (ohne Antrag nach § 238 entscheidet der Vorsitzende über die Art der Befragung) und `verfuegungVorOghAnfechtbar` (nur bei ausdrücklicher Nichtigkeitsdrohung; § 250 Abs 3 sieht keine vor).
* **OGH RS0121344** (`ECLI:AT:OGH0002:2006:RS0121344`, 13Os131/05x; 13Os5/08x; 14Os76/13b; 14Os71/15w; 12Os43/18t; 15Os27/19p; 15Os93/19v; 13Os127/21g; 2022-02-16; zu § 248): »Erachtet das Gericht die (zulässigerweise) vor der HV abgegebene Entschlagungserklärung eines Zeugen für nicht unmissverständlich oder endgültig, oder werden im Antrag auf Vernehmung des Zeugen Anhaltspunkte vorgebracht, welche dessen nunmehrige Aussagebereitschaft plausibel erscheinen lassen, hat deren Abklärung nach § 248 Abs 1 erster Satz StPO - gegebenenfalls nach § 250 Abs 3 StPO - in der HV zu erfolgen. Geschieht dies nicht, schlägt aus Fairnessgründen jeder Zweifel am Inhalt der Erklärung zu Gunsten eines Entschlagungsverzichts aus.«
  Gerechnet in `abklaerungInDerHauptverhandlung` und `entschlagungsverzichtBeiZweifel` (die Abklärung einer vor der Hauptverhandlung abgegebenen Entschlagungserklärung; bleibt sie aus, schlägt der Zweifel zugunsten eines Verzichts aus).
* **OGH RS0098224** (`ECLI:AT:OGH0002:1981:RS0098224`, 12Os25/81; 10Os30/85; 13Os100/85; 10Os49/87; 15Os110/88; 16Os47/89; 12Os99/91; 14Os124/95 (14Os125/95); 14Os97/04; 11Os54/05h; 14Os75/09z (14Os96/09p, 14Os97/09k, 14Os98/09g, 14Os99/09d, 14Os100/09a, 14Os101/09y); 13Os109/11w; 15Os133/13t; 2014-01-22; zu § 248): »Die Verletzung der Vorschriften des § 248 Abs 1 zweiter Satz StPO ist an sich nicht mit Nichtigkeit bedroht und kann nur unter den Voraussetzungen des § 281 Abs 1 Z 4 StPO mit Nichtigkeitsbeschwerde bekämpft werden.«
  Gerechnet in `nichtigkeitWegenAnwesenheitAndererZeugen` (die Verletzung des § 248 Abs 1 Satz 2 ist nur unter den Voraussetzungen der Z 4 rügbar).
* **OGH RS0098194** (`ECLI:AT:OGH0002:1986:RS0098194`, 13Os64/86; 13Os97/86; 13Os135/03; 2004-10-06; zu § 248): »Sachverständigentätigkeit im Vorverfahren ist kein Hindernis für eine Betrauung desselben Sachverständigen mit der Erstattung eines Gutachtens in der Hauptverhandlung.«
  Gerechnet in `vorverfahrenstaetigkeitAlsHindernis` (die Tätigkeit des Sachverständigen im Vorverfahren ist kein Hindernis).
* **OGH RS0098196** (`ECLI:AT:OGH0002:1985:RS0098196`, 10Os30/85; 13Os40/87; 15Os121/99; 1999-10-21; zu § 248): »In der Aufnahme eines gesetzlich zulässigen Beweises kann keine Verletzung eines die Rechte der Verteidigung sichernden Grundsatzes erblickt werden; die Tatsache, daß ein Zeuge als Zuhörer im Verhandlungssaal anwesend und daher - zumindest zum Teil - über Ergebnisse des früheren Beweisverfahrens informiert war, sollte zwar gewiß bei der Würdigung der Beweiskraft seiner Aussage Berücksichtigung finden, macht seine Einvernahme aber keineswegs unzulässig.«
  Gerechnet in `einvernahmeUnzulaessigWegenAnwesenheit` (die Anwesenheit eines Zeugen als Zuhörer macht seine Einvernahme nicht unzulässig).
* **OGH RS0097675** (`ECLI:AT:OGH0002:1983:RS0097675`, 11Os181/83 (11Os196/83); 15Os145/07y (15Os146/07w; 15Os147/07t); 14Os123/17w; 13Os52/23f; 13Os75/25s; 2025-09-24; zu § 248): »Eine zeugenschaftliche Vernehmung einer Person in einer auch gegen sie als Angeklagten (Beschuldigten) durchgeführten Hauptverhandlung ist unzulässig, mag auch die Vernehmung zu einer Tat vorgenommen werden, deretwegen sie nicht unter Anklage steht.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.istZeuge` (§ 154: der Angeklagte der Hauptverhandlung ist nicht Zeuge); hier nicht doppelt gerechnet.
* **OGH RS0097540** (`ECLI:AT:OGH0002:1992:RS0097540`, 13Os25/92 (13Os26/92); 12Os72/92; 15Os75/93 (15Os76/93); 14Os158/95; 12Os52/95; 12Os41/99 (12Os42/99); 13Os115/99; 13Os51/00; 15Os16/00; 11Os132/00; 13Os110/02; 12Os95/02 (12Os98/02; 12Os106/03); 11Os34/04; 13Os30/04; 15Os47/04 (15Os98/04); 13Os137/04; 11Os140/04; 11Os25/05i; 11Os109/05x; 12Os116/05h; 13Os3/06z; 12Os72/05p (12Os148/05i); 15Os53/06t; 14Os68/06s; 15Os32/06d; 15Os107/06h; 11Os104/06p; 14Os33/06v; 11Os113/06m; 14Os56/07b; 11Os135/07y; 12Os17/08d; 11Os133/07d; 15Os131/08s; 11Os169/08z; 12Os108/08m; 14Os54/09m; 11Os126/09b; 14Os81/09g; 13Os114/09b; 15Os95/10z; 12Os184/10s; 13Os132/10a; 12Os4/11x; 15Os148/10v; 11Os57/11h; 15Os30/11t; 13Os60/11i; 13Os43/11i; 12Os120/11f; 14Os134/11d; 15Os109/11k; 13Os149/11b; 12Os7/12i; 15Os139/11x; 14Os169/11a; 14Os75/12d; 13Os110/12v; 14Os122/12s; 12Os134/12s; 11Os14/13p; 15Os1/13f; 14Os76/13b; 17Os4/13m (17Os5/13h); 15Os53/13b; 13Os85/13v; 13Os70/13p; 13Os22/13d; 11Os3/14x; 15Os167/13t; 14Os189/13w; 15Os103/14g; 11Os136/14f; 14Os97/14t; 14Os142/14k; 15Os150/14v; 13Os67/14y; 15Os163/14f (15Os164/15b); 14Os57/15m; 13Os42/15y; 13Os12/15m; 15Os112/15g; 15Os25/16m; 15Os38/16a; 13Os19/16t; 11Os112/17f; 17Os17/17d; 14Os19/18b; 14Os11/18a (14Os99/18t); 14Os47/18w (14Os96/18a); 14Os7/19i; 14Os112/18d; 14Os65/19v; 13Os103/20a; 13Os50/20g; 11Os11/21h; 11Os104/21k; 14Os43/23i; 15Os112/23v; 15Os127/23z; 15Os13/25p; 12Os142/25m; 14Os115/25f; 12Os54/26x; 2026-07-01; zu § 247): »Das Zeugnis ist ein Bericht über sinnliche Wahrnehmungen von Tatsachen, die der Vergangenheit angehören. Nur Tatsachenbekundungen stellen eine Aussage dar. Subjektive Meinungen, Ansichten, Wertungen, Schlussfolgerungen, rechtliche Beurteilungen und ähnliche intellektuelle Vorgänge können daher grundsätzlich nicht Gegenstand einer Zeugenaussage sein, sondern nur die ihnen zugrunde liegenden tatsächlichen Prämissen.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.gegenstandDerAussage` (nur Tatsachenbekundungen sind eine Aussage); hier nicht doppelt gerechnet.
* **OGH RS0118060** (`ECLI:AT:OGH0002:2003:RS0118060`, 14Os79/03; 14Os58/05v; 13Os99/05s; 15Os139/05p; 14Os80/08h; 12Os85/08d; 13Os104/08f; 15Os142/10m; 15Os157/10t; 11Os196/09x; 15Os172/11z; 14Os94/12y; 11Os138/13y; 15Os153/13h; 14Os142/14k; 13Os14/15f; 11Os5/15t; 13Os20/15p; 12Os4/16d; 11Os23/16s; 11Os53/15a (11Os141/15t); 15Os31/16x; 13Os105/15p (13Os106/15k); 11Os10/16d; 11Os82/18w; 13Os123/18i; 14Os42/19m; 15Os16/20x; 11Os18/20m; 14Os71/20b; 11Os132/20a; 14Os2/21g; 12Os44/21v; 15Os16/22z; 12Os50/22b; 15Os64/23k; 12Os68/23a; 14Os43/24s; 15Os115/24m; 13Os78/24f; 13Os7/25s; 14Os61/23m; 11Os41/25a; 13Os9/26m; 14Os21/26h; 15Os38/26s; 11Os88/26i; 2026-11-17; zu § 249): »Als Antrag wird nur ein deutlich und bestimmt formuliertes Begehren aufgefasst.«
  Gerechnet in `alsAntragAufzufassen` (notwendige Bedingung: ‚nur‘ ein deutlich und bestimmt formuliertes Begehren).
* **OGH RS0126900** (`ECLI:AT:OGH0002:2011:RS0126900`, 13Os134/10w; 14Os61/23m; 2025-03-25; zu § 249): »Ein Anspruch des Angeklagten, das ihm durch § 249 Abs 1 StPO eingeräumte Fragerecht in bestimmter Form wahrzunehmen, ist weder aus dieser Bestimmung, noch aus Art 6 Abs 3 lit d MRK abzuleiten.«
  Gerechnet in `anspruchAufBestimmteFormDesFragerechts` (kein Anspruch auf eine bestimmte Form).
* **OGH RS0133037** (`ECLI:AT:OGH0002:2020:RS0133037`, 14Os134/19s; 2020-02-25; zu § 249): »§ 249 Abs 1 StPO ist nicht dahin zu verstehen, dass den Beteiligten zwecks (direkter) Befragung von Zeugen nur „ausnahmsweise“ das Wort zu erteilen ist.«
  Gerechnet in `wortFuerDirekteBefragung` (das Wort ist nicht nur ‚ausnahmsweise‘ zu erteilen).
* **OGH RS0121737** (`ECLI:AT:OGH0002:2007:RS0121737`, 11Os104/04; 24Ds1/19k; 2019-06-26; zu § 249): »Eine allfällige Verletzung des § 249 Abs 1 StPO in der Form der Gewährung eines Fragerechtes auch an einen von der Privatbeteiligten mit der Prüfung des Sachverhaltes beauftragten Zeugen bewirkt keine Nichtigkeit nach § 281 Abs 1 Z 3 StPO.«
  Gerechnet in `nichtigkeitWegenFragerecht` (die Gewährung des Fragerechts an einen von der Privatbeteiligten beauftragten Zeugen begründet keine Nichtigkeit nach Z 3).
* **OGH RS0097971** (`ECLI:AT:OGH0002:1953:RS0097971`, 5Os1032/53; 5Os1095/54; 8Os152/59; 9Os156/64; 10Os209/67; 9Os127/69; 12Os285/69; 11Os81/74; 10Os51/75; 9Os6/76; 13Os13/76; 11Os122/76; 11Os81/79; 9Os157/79; 11Os88/80; 9Os136/81; 13Os17/83; 10Os150/83; 12Os144/84; 9Os162/84; 9Os34/85; 11Os129/85; 13Os107/85; 9Os153/85; 10Os36/85; 11Os184/85; 13Os197/85; 12Os84/86; 10Os139/86; 10Os167/86; 12Os26/87; 13Os47/88; 12Os64/88; 12Os152/88; 13Os85/89; 11Os100/90; 15Os75/93 (15Os76/93); 15Os44/93; 14Os163/93 (14Os164/93); 14Os175/96; 15Os210/96 (15Os211/96); 11Os9/97; 14Os88/97; 14Os159/99; 14Os109/02; 14Os114/02; 14Os41/02; 13Os110/02; 13Os68/04; 13Os77/04; 13Os84/04; 12Os37/04; 13Os28/05z; 11Os130/06m; 15Os74/09k; 13Os67/09s (13Os96/09f); 14Os128/13z; 11Os22/15t; 15Os197/15g; 14Os35/19g (14Os46/19z); 14Os37/19a; 12Os30/23p; 2023-07-27; zu § 249): »Zurückweisung von Fragen durch Vorsitzenden - durch Zwischenerkenntnis des Gerichtshofes.«
  Gerechnet in `zurueckweisungDurchZwischenerkenntnis` (Zurückweisung von Fragen durch den Vorsitzenden, auf Antrag Zwischenerkenntnis des Gerichtshofs).
* **OGH RS0133044** (`ECLI:AT:OGH0002:2020:RS0133044`, 14Os135/19p (14Os4/20z); 2020-02-25; zu § 249): »Von Privaten beigezogene Personen sind keine Sachverständigen im Sinn der StPO, weshalb ihre Schlussfolgerungen und Meinungen keinen eigenen Beweiswert haben und die Schlussfolgerungen einer privaten Person mit besonderem Fachwissen zur Begründung eines Beweisantrags lediglich im Fall der beabsichtigten Widerlegung eines die Anklage stützenden Sachverständigengutachtens (§ 222 Abs 3 StPO) zu berücksichtigen sind.«
  Gerechnet in `StPO.VorbereitungHauptverhandlung.eigenerBeweiswert` und `schlussfolgerungPrivaterBeruecksichtigen` (§ 222); hier nicht doppelt gerechnet.
* **OGH RS0098245** (`ECLI:AT:OGH0002:1992:RS0098245`, 15Os42/92; 13Os178/03; 11Os54/05h; 14Os63/22d; 2022-09-27; zu § 250): »Unter die Bestimmungen des § 250 StPO fällt nur ein im Interesse der Wahrheitsfindung zur Erzielung unbefangener Aussagen angeordnetes Abtreten des Angeklagten aus dem Sitzungssaal.«
  Gerechnet in `abtretenZulaessig` (notwendige Bedingung: nur im Interesse der Wahrheitsfindung zur Erzielung unbefangener Aussagen).
* **OGH RS0116769** (`ECLI:AT:OGH0002:2002:RS0116769`, 15Os93/02; 14Os63/22d; 2022-09-27; zu § 250): »Für die Vernehmung von Zeugen in Abwesenheit des Angeklagten gemäß §250 StPO genügt die begründete Befürchtung, die bloße Anwesenheit des Angeklagten könne dazu führen, dass es der Zeuge nicht wagt, wahrheitsgemäß auszusagen.«
  Gerechnet in `abtretenZulaessig` (hinreichende Bedingung: die begründete Befürchtung, der Zeuge wage nicht, wahrheitsgemäß auszusagen).
* **OGH RS0098271** (`ECLI:AT:OGH0002:1979:RS0098271`, 9Os102/79; 12Os11/86; 13Os178/03; 11Os54/05h; 14Os153/07t; 13Os136/09p; 12Os9/11g; 14Os39/17t; 12Os5/22k; 12Os69/22x; 15Os38/22k; 15Os89/24p; 2024-10-09; zu § 250): »Die Entfernung des Angeklagten unterliegt keiner Nichtigkeitssanktion.«
  Gerechnet in `nichtigkeitWegenAbtretens` (die Entfernung des Angeklagten unterliegt keiner Nichtigkeitssanktion).
* **OGH RS0098941** (`ECLI:AT:OGH0002:1991:RS0098941`, 15Os5/916; 12Os91/06h; 15Os4/10t; 15Os114/23p; 2023-12-14; zu § 234): »Nur bei einem vom Vorsitzenden verfügten Abtreten des Angeklagten aus dem Sitzungssaal gemäß § 250 StPO müssen ihm bei sonstiger Nichtigkeit die Aussagen der in seiner Abwesenheit vernommenen Zeugen und Sachverständigen vor Schluss des Beweisverfahrens mitgeteilt werden. Nach der Bestimmung des § 234 StPO hingegen, wonach die Entfernung des Angeklagten sogar bis zu der durch ein Mitglied des Gerichtshofes vorzunehmenden Urteilsverkündung andauern könnte, ist eine derartige Mitteilung nicht erforderlich.«
  Gerechnet in `mitteilungDerAussagen` (nur beim Abtreten nach § 250 sind dem Angeklagten bei sonstiger Nichtigkeit die Aussagen mitzuteilen; nach § 234 ist keine Mitteilung erforderlich).
* **OGH RS0098296** (`ECLI:AT:OGH0002:1947:RS0098296`, 2Os612/47; 9Os104/64; 9Os79/80; 13Os164/85; 15Os5/91; 12Os91/06h; 2006-09-21; zu § 234): »Bei Entfernung des Angeklagten wegen ungeziemenden Verhaltens ist er von den abgelegten Aussagen nicht zu benachrichtigen.«
  Gerechnet in `mitteilungDerAussagen` (bei Entfernung wegen ungeziemenden Verhaltens ist der Angeklagte von den Aussagen nicht zu benachrichtigen).
* **OGH RS0098250** (`ECLI:AT:OGH0002:1987:RS0098250`, 12Os177/86; 16Os21/89; 14Os178/93; 15Os110/94; 13Os175/94 (13Os176/94, 13Os177/94); 12Os171/95; 11Os134/97; 12Os17/03; 11Os79/03; 14Os73/05z; 15Os160/07d; 12Os156/07v; 14Os119/14b (14Os120/14z); 11Os31/18w; 12Os69/22x; 2022-08-18; zu § 250): »Dem Gebot des § 250 StPO ist entsprochen, wenn dem in den Verhandlungssaal zurückgekehrten Angeklagten die während seiner Abwesenheit abgelegten Aussagen von Mitangeklagten oder Zeugen in ihren wesentlichen Punkten kurz zusammengefasst mitgeteilt werden, ohne dass es erforderlich wäre, sie zur Gänze (im vollen Wortlaut) zu wiederholen.«
  Gerechnet in `mitteilungGenuegt` (die wesentlichen Punkte, kurz zusammengefasst).
* **OGH RS0098257** (`ECLI:AT:OGH0002:1970:RS0098257`, 9Os127/69; 9Os182/70; 12Os22/74; 9Os69/81; 10Os145/81; 13Os80/83; 11Os92/89; 13Os76/92; 13Os175/94 (13Os176/94, 13Os177/94); 14Os92/03; 14Os36/21g; 2021-06-01; zu § 250): »Die Verletzung der Mitteilungspflicht nach § 250 StPO vermag die Entscheidung dann nicht zum Nachteil des betroffenen Angeklagten zu beeinflussen, wenn dieser von dem in seiner Abwesenheit vernommenen Mitangeklagten nicht belastet worden ist (RZ 1937,358 und RZ 1937,440).«
  Gerechnet in `nachteiligerEinflussDerUnterlassenenMitteilung` (kein nachteiliger Einfluss, wenn der Mitangeklagte ihn nicht belastet hat).
* **OGH RS0098252** (`ECLI:AT:OGH0002:1977:RS0098252`, 11Os131/77; 10Os154/83; 14Os26/88; 11Os90/90; 13Os140/90; 13Os23/93; 11Os39/14s; 13Os145/15w; 11Os109/17i; 14Os7/19i; 2019-03-05; zu § 250): »Keine Behinderung der Verteidigungsrechte, wenn dem zeitweise aus der Hauptverhandlung entfernten Angeklagten die Vorgänge während dieser Zeit ohnehin (hier: durch vorweg abgelegtes Geständnis) bekannt sind.«
  Gerechnet in `nachteiligerEinflussDerUnterlassenenMitteilung` (keine Behinderung der Verteidigung, wenn die Vorgänge ohnehin bekannt sind).
* **OGH RS0110266** (`ECLI:AT:OGH0002:1998:RS0110266`, 14Os55/98; 15Os13/06k; 15Os160/07d; 14Os14/08b; 15Os32/08g; 11Os133/07d; 15Os156/10w; 14Os158/10g; 12Os206/10a; 15Os82/11i; 14Os102/13a; 14Os119/14b (14Os120/14z); 14Os32/17p; 14Os7/19i; 12Os77/19v; 12Os62/21s; 15Os139/21m; 12Os5/22k; 2022-02-24; zu § 250): »Eine auf die Vernachlässigung des § 250 Abs 2 zweiter Satz StPO gestützte Verfahrensrüge (§ 345 Abs 1 Z 4 StPO), welche die vermisste Information (inhaltlich) nicht nennt, orientiert sich nicht am Gesetz (WK-StPO § 281 Rz 249).«
  Gerechnet in `ruegeWegenUnterbliebenerMitteilung` (die Rüge muss die vermisste Information inhaltlich nennen).
* **OGH RS0098286** (`ECLI:AT:OGH0002:1967:RS0098286`, 10Os209/67; 9Os80/68; 9Os127/69; 9Os182/70; 10Os125/72; 13Os20/76; 9Os147/83; 13Os114/90 (13Os115/90); 14Os36/21g; 2021-06-01; zu § 250): »Zweck der Vorschrift des § 250 StPO ist es, eine Beeinträchtigung der Verteidigungsrechte des Angeklagten zu verhindern, dem es anderenfalls unmöglich wäre, die ihn belastenden Momente zu erfahren und zu widerlegen.«
  Gerechnet in `abtretenZulaessig` und `mitteilungGenuegt` (Zweck der Vorschrift ist es, die Verteidigungsrechte zu wahren; als Zweck ohne eigene Rechenregel nur als Auslegungshilfe).

Gelesen und nicht übernommen:
* RS0097809, RS0098137, RS0098133, RS0072682, RS0098152, RS0098184, RS0098162, RS0062984, RS0098169 (OGH, zu § 247): Sie betreffen die Beeidigung von Zeugen und Sachverständigen, die Erinnerung an einen abgelegten Eid, den Verzicht auf die Beeidigung und die Förmlichkeiten des Eides (frühere Fassung des § 247; der geltende Satz 2 verlangt die Erinnerung zur Wahrheit und die Belehrung über die Folgen einer falschen Aussage, keinen Eid), RS0098133 zusätzlich die Nichtigkeit im Geschworenenverfahren (§ 345 Abs 1 Z 4).
* RS0097663 (OGH, zu § 248): Es betrifft die Verwertung einer vor dem Untersuchungsrichter trotz Verzichts auf die Entschlagung abgelegten Aussage und die Verfolgung wegen Verbrechen nach §§ 197, 199a StG (aufgehoben); siehe `StPO.ZeugenAussagepflichtBefreiung`.
* RS0113446 (OGH, zu § 248): In `StPO.VernehmungAngeklagterHauptverhandlung` (§ 245) gerechnet.
* RS0132731 (OGH, zu § 249): Es betrifft die Geltendmachung der Nichtigkeit nach Z 3 im Disziplinarverfahren der Rechtsanwälte (§ 427 und DSt) und die Behauptung der Abwesenheit; das ist Rechtsmittelrecht außerhalb dieses Moduls.
* RS0130796 und RS0131378 (OGH, zu § 249): Sie sind in `StPO.BeweisverfahrenHauptverhandlung` gerechnet.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Grundsätzlich‘ in § 248 Abs 1 Satz 1:** Das Modell liest den Satz als Regel mit Ausnahmen: Gilt eine Ausnahme (Eingabe), sagt der Satz nichts (‚nicht geregelt‘).
* **‚Und deren Vertreter‘ in § 249 Abs 1 Satz 1:** Ob der Verteidiger ein ‚Vertreter‘ im Sinn des Satzes ist, sagt der Text nicht; das Modell nimmt die Lesart als Eingabe (`fragerecht`, Verteidiger).
* **‚Nach Tunlichkeit‘ in § 249 Abs 1 Satz 2:** Wann die Gewährung in Abschnitten tunlich ist, sagt der Text nicht; das Modell nimmt die Tunlichkeit als Wertung und Eingabe (`fragenInAbschnitten`); bei großem Verfahrensumfang allein ist die Gewährung noch nicht angeordnet.
* **‚Zeugen, Sachverständigen oder Mitangeklagten‘ in § 248 Abs 3:** Der Mitangeklagte ist eine eigene Eingabe (`moeglichkeitZurStellungnahme`), nicht die Rolle des Angeklagten, dem die Möglichkeit geboten wird.
* **Wer fragt, § 249 Abs 1 Satz 1:** Der Satz nennt die übrigen Mitglieder des Schöffengerichts, die Beteiligten, Opfer und deren Vertreter; für alle anderen (Zeugen, Sachverständige) sagt er nichts, auch ohne Wort (`nichtGeregelt`), nur für die Genannten ist das Wort notwendig (‚nachdem‘).
* **‚Opfer‘ in § 250 Abs 3 Satz 1:** Das Modell gibt die Eigenschaft ‚Opfer nach § 65 Z 1 lit a oder besonders schutzbedürftiges Opfer‘ als Eingabe; die Berechnung steht in `StPO.OpferSchutzInformation.besondersSchutzbeduerftig`.
* **‚Sinngemäß‘ in § 250 Abs 3 Satz 1 zweiter Halbsatz:** Wie weit § 165 bei der Vernehmung anderer Zeugen sinngemäß gilt, sagt der Text nicht; das Modell nimmt die Lesart als Eingabe (`vernehmungNachParagraph165`).
* **‚Während der Abhörung eines Zeugen oder eines Mitangeklagten‘ in § 250 Abs 1 Satz 1:** Das Modell liest den Wortlaut als Anlass für das Abtreten; er sagt nicht, ob das Abtreten auch bei der Vernehmung von Sachverständigen möglich ist (RS0098941 nennt Zeugen und Sachverständige für die Mitteilung).
* **‚Insbesondere von den Aussagen‘ in § 250 Abs 1 Satz 2:** Die Mitteilung umfasst alles, was in der Abwesenheit vorgenommen wurde; das Modell rechnet die Mitteilung der Aussagen (RS0098941).
* **‚Soweit … einverstanden sind oder dies übereinstimmend beantragen‘ in § 247a Abs 1 Satz 2:** Das Modell liest ‚Ankläger und Verteidiger‘ als beide (Einverständnis oder übereinstimmender Antrag beider).

## Befunde

* **Vernehmung (`vernehmung_beispiele_247`):** Zeugen und Sachverständige werden einzeln in Anwesenheit der Beteiligten vernommen, zur Wahrheit erinnert und über die Folgen belehrt.
* **Video (`video_beispiele_247a`):** Die Vernehmung per Video braucht ein Hindernis des Zeugen, im Fall des § 153 Abs 4 das Einverständnis oder den übereinstimmenden Antrag von Ankläger und Verteidiger, bei Auslandsaufenthalt die Rechtshilfe.
* **Vorgehen (`vorgehen_beispiele_248`):** Regelmäßig nach den Vorschriften des Ermittlungsverfahrens; beeinflussbare Zeugen verlassen den Saal; Anwesenheit bis zur Entlassung; der Angeklagte kann Stellung nehmen.
* **Fragerecht (`fragerecht_beispiele_249`):** Das Wort wird auf Verlangen erteilt; unzulässige Fragen sind zurückzuweisen; der Angeklagte kann eine Person mit Fachwissen beiziehen.
* **Abtreten (`abtreten_beispiele_250`):** Der Vorsitzende kann den Angeklagten im Interesse unbefangener Aussagen abtreten lassen; dann ist die Mitteilung der Aussagen bei sonstiger Nichtigkeit nachzutragen; nach § 234 nicht.
* **Erneute Vernehmung (`entfernung_beispiele_251`):** Beteiligte können verlangen, Zeugen nach der Vernehmung zu entfernen und erneut zu vernehmen.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben; die Voreinstellung ist ‚offen‘.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 82 Mutanten, 78 gültig, 74 getötet, 4 überlebt, 4 ungültig. Die 4 Überlebenden vertauschen die Operanden von `Wertung.oder` (in `abklaerungInDerHauptverhandlung` und `abtretenZulaessig`) und von `Wertung.und` (in `fragenInAbschnitten`) oder setzen die Lesart zu ‚sinngemäß‘ in `gelegenheitFuerNichtAnwesendeMitglieder` auf ‚offen‘ (nur `besteht` zählt, gleichwertig); sie sind gleichwertig. Die Mutanten des Reviews sind getötet: das Wort-Erfordernis nur für Beteiligte (`fragerecht` mit Zeugen, Sachverständigen und Verteidiger ohne Wort) und der Kreis in `vorgehenNach235`. Der Brückensatz `bruecke_165_abs3_250` verknüpft `vernehmungNachParagraph165` und `gelegenheitFuerNichtAnwesendeMitglieder` mit `KontradiktorischeVernehmung.begegnungZuVermeiden`; `beweisZurueckweisung` ruft `VerhandlungsleitungOrdnung.beweisverfahrenVorzeitigEinschraenken` selbst auf.

## Nicht modelliert

Nicht gerechnet: die Belehrung im Einzelnen (§§ 156, 157), die Art der Fragestellung (§§ 161, 164 Abs 4), die Beweiswürdigung der Aussagen und die Rechtshilfe im Ausland (§ 247a Abs 2 setzt sie als Eingabe voraus).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 247, 247a, 248, 249, 250, 251 StPO, OGH RS0131757, RS0127314, RS0115712, RS0096368, RS0113408, RS0121344, RS0098224, RS0098194, RS0098196, RS0097675, RS0097540, RS0118060, RS0126900, RS0133037, RS0121737, RS0097971, RS0133044, RS0098245, RS0116769, RS0098271, RS0098941, RS0098296, RS0098250, RS0098257, RS0098252, RS0110266, RS0098286 | `vernehmung_beispiele_247`, `video_beispiele_247a`, `vorgehen_beispiele_248`, `fragerecht_beispiele_249`, `abtreten_beispiele_250`, `bruecke_165_abs3_250`, `entfernung_beispiele_251`

namespace AustrianLawLean.StPO.ZeugenvernehmungHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle beteiligterDesHauptverfahrens)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 247: Aufruf, Anwesenheit, Belehrung -/

/-- § 247 Satz 1: Zeugen und Sachverständige werden einzeln aufgerufen und in Anwesenheit der Beteiligten des Verfahrens vernommen: Die Vernehmung entspricht dem Satz (`besteht`), wenn jeder einzeln aufgerufen und in Anwesenheit der Beteiligten vernommen wird; sonst sagt der Satz nichts (`nichtGeregelt`; die Folgen eines Verstoßes nennt er nicht).
    * @key p247/t1/satz1 -/
def vernehmungEinzelnInAnwesenheit (einzelnAufgerufen inAnwesenheitDerBeteiligten : Bool) : Ausgang :=
  if einzelnAufgerufen && inAnwesenheitDerBeteiligten then .besteht else .nichtGeregelt

/-- § 247 Satz 2: Zeugen und Sachverständige sind vor ihrer Vernehmung zur Angabe der Wahrheit zu erinnern und über die Folgen einer falschen Aussage zu belehren: Die Pflicht besteht (`besteht`) für Zeugen und Sachverständige, für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p247/t1/satz2 -/
def erinnerungUndBelehrung (r : Rolle) : Ausgang :=
  match r with
  | .zeuge | .sachverstaendiger => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zu § 247. -/
theorem vernehmung_beispiele_247 :
    vernehmungEinzelnInAnwesenheit true true = .besteht ∧ vernehmungEinzelnInAnwesenheit false true = .nichtGeregelt ∧
    vernehmungEinzelnInAnwesenheit true false = .nichtGeregelt ∧
    erinnerungUndBelehrung .zeuge = .besteht ∧ erinnerungUndBelehrung .sachverstaendiger = .besteht ∧ erinnerungUndBelehrung .angeklagter = .nichtGeregelt := by
  decide

/-! ## § 247a: Vernehmung per Video -/

/-- § 247a Abs 1 Satz 1: Ein Zeuge, der wegen seines Alters, wegen Krankheit oder Gebrechlichkeit oder aus sonstigen erheblichen Gründen nicht in der Lage ist, vor Gericht zu erscheinen, kann unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung vernommen werden: Die Ermächtigung besteht (`besteht`), wenn der Zeuge aus einem dieser Gründe nicht in der Lage ist zu erscheinen (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p247a/abs1/satz1 -/
def videovernehmungWegenVerhinderung (nichtInDerLageZuErscheinen : Wertung) : Ausgang :=
  vonWertungHinreichend nichtInDerLageZuErscheinen

/-- § 247a Abs 1 Satz 2: Gleiches gilt in dem in § 153 Abs 4 geregelten Fall (Aufenthaltsort außerhalb des Sprengels, Brücke zu `StPO.ErkundigungenVernehmungen.vernehmungPerVideo`), soweit Ankläger und Verteidiger einverstanden sind oder dies übereinstimmend beantragen: Die Ermächtigung besteht (`besteht`), wenn der Fall des § 153 Abs 4 vorliegt und beide einverstanden sind oder es übereinstimmend beantragen (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p247a/abs1/satz2 -/
def videovernehmungNach153Abs4 (fallDes153Abs4 : Bool) (anklaegerEinverstandenOderBeantragt verteidigerEinverstandenOderBeantragt : Wertung) : Ausgang :=
  if fallDes153Abs4 then vonWertungHinreichend (Wertung.und anklaegerEinverstandenOderBeantragt verteidigerEinverstandenOderBeantragt) else .nichtGeregelt

/-- § 247a Abs 2: Ein Zeuge, der wegen seines Aufenthalts im Ausland nicht in der Lage oder nicht willens ist, vor Gericht zu erscheinen, kann in gleicher Weise vernommen werden, sofern die zuständige ausländische Behörde Rechtshilfe leistet: Die Ermächtigung besteht (`besteht`), wenn der Zeuge im Ausland nicht erscheinen kann oder will und die Behörde Rechtshilfe leistet; leistet sie keine, ist die Vernehmung `ausgeschlossen` (‚sofern‘).
    * @key p247a/abs2 -/
def videovernehmungImAusland (imAuslandNichtInDerLageOderNichtWillens auslaendischeBehoerdeLeistetRechtshilfe : Wertung) : Ausgang :=
  match auslaendischeBehoerdeLeistetRechtshilfe with
  | .nein => .ausgeschlossen
  | .ja => vonWertungHinreichend imAuslandNichtInDerLageOderNichtWillens
  | .offen => if imAuslandNichtInDerLageOderNichtWillens = .nein then .nichtGeregelt else .offen

/-- Rechtsprechung (RS0131757) zu § 247a: Der Wohnsitz eines zu vernehmenden Zeugen im Sprengel des zuständigen Gerichts steht einer Delegierung auch dann entgegen, wenn es für die Vernehmung per Videokonferenz am Einverständnis oder übereinstimmenden Antrag nach § 247a Abs 1 Satz 2 fehlt: Die Delegierung ist bei Wohnsitz im Sprengel `ausgeschlossen`, sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 247a. -/
def delegierungDerVernehmung (wohnsitzImSprengelDesZustaendigenGerichts : Bool) : Ausgang :=
  if wohnsitzImSprengelDesZustaendigenGerichts then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0127314) zu § 247a: Ein Begehren um Vernehmung in Form einer Videokonferenz ist dem Antrag auf Befragung eines Zeugen nicht ohne weiteres zu unterstellen, weil eine derartige Vernehmung bloß ein Surrogat der unmittelbaren Befragung ist: Wurde die Videokonferenz nicht ausdrücklich begehrt (`nein`), ist die Unterstellung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 247a. -/
def videokonferenzBegehrtUnterstellt (ausdruecklichVideokonferenzBegehrt : Wertung) : Ausgang :=
  vonWertungNotwendig ausdruecklichVideokonferenzBegehrt

/-- Beispiele zu § 247a. -/
theorem video_beispiele_247a :
    videovernehmungWegenVerhinderung .ja = .besteht ∧ videovernehmungWegenVerhinderung .nein = .nichtGeregelt ∧ videovernehmungWegenVerhinderung .offen = .offen ∧
    videovernehmungNach153Abs4 true .ja .ja = .besteht ∧ videovernehmungNach153Abs4 true .ja .nein = .nichtGeregelt ∧
    videovernehmungNach153Abs4 true .nein .ja = .nichtGeregelt ∧ videovernehmungNach153Abs4 false .ja .ja = .nichtGeregelt ∧
    videovernehmungNach153Abs4 true .ja .offen = .offen ∧
    videovernehmungImAusland .ja .ja = .besteht ∧ videovernehmungImAusland .ja .nein = .ausgeschlossen ∧ videovernehmungImAusland .nein .ja = .nichtGeregelt ∧
    videovernehmungImAusland .ja .offen = .offen ∧ videovernehmungImAusland .nein .offen = .nichtGeregelt ∧
    delegierungDerVernehmung true = .ausgeschlossen ∧ delegierungDerVernehmung false = .nichtGeregelt ∧
    videokonferenzBegehrtUnterstellt .nein = .ausgeschlossen ∧ videokonferenzBegehrtUnterstellt .ja = .nichtGeregelt ∧ videokonferenzBegehrtUnterstellt .offen = .offen := by
  decide

/-! ## § 248: Vorgehen des Vorsitzenden -/

/-- § 248 Abs 1 Satz 1: Der Vorsitzende hat bei der Vernehmung von Zeugen und Sachverständigen grundsätzlich nach den für Vernehmungen im Ermittlungsverfahren geltenden Bestimmungen vorzugehen: Die Regel gilt (`besteht`), wenn keine Ausnahme vorliegt; im Ausnahmefall sagt der Satz nichts (`nichtGeregelt`).
    * @key p248/abs1/satz1 -/
def vorgehenNachErmittlungsverfahren (ausnahmeVonDerRegel : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht ausnahmeVonDerRegel)

/-- § 248 Abs 1 Satz 2: Ist zu besorgen, dass der zu vernehmende Zeuge durch die Anwesenheit von anderen Zeugen in einer freien und vollständigen Aussage beeinflusst werden könnte, so hat der Vorsitzende anzuordnen, dass die betreffenden Zeugen den Verhandlungsort verlassen: Die Pflicht besteht (`besteht`), wenn die Beeinflussung zu besorgen ist (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p248/abs1/satz2 -/
def entfernungAndererZeugen (beeinflussungZuBesorgen : Wertung) : Ausgang :=
  vonWertungHinreichend beeinflussungZuBesorgen

/-- Rechtsprechung (RS0098224) zu § 248 Abs 1 Satz 2: Die Verletzung der Vorschrift ist an sich nicht mit Nichtigkeit bedroht (`ausgeschlossen`, wenn sie verletzt wurde) und kann nur unter den Voraussetzungen der Z 4 bekämpft werden; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 248. -/
def nichtigkeitWegenAnwesenheitAndererZeugen (vorschriftVerletzt : Bool) : Ausgang :=
  if vorschriftVerletzt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098196) zu § 248: Die Tatsache, dass ein Zeuge als Zuhörer im Verhandlungssaal anwesend war, macht seine Einvernahme nicht unzulässig (`ausgeschlossen`, die Unzulässigkeit); sie ist bei der Würdigung der Beweiskraft zu berücksichtigen; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 248. -/
def einvernahmeUnzulaessigWegenAnwesenheit (alsZuhoererAnwesendGewesen : Bool) : Ausgang :=
  if alsZuhoererAnwesendGewesen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098194) zu § 248: Die Sachverständigentätigkeit im Vorverfahren ist kein Hindernis für die Betrauung desselben Sachverständigen mit der Erstattung eines Gutachtens in der Hauptverhandlung (`ausgeschlossen`, das Hindernis); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 248. -/
def vorverfahrenstaetigkeitAlsHindernis (imVorverfahrenTaetigGewesen : Bool) : Ausgang :=
  if imVorverfahrenTaetigGewesen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0115712) zu § 248 Abs 1 Satz 1: Die Beiziehung eines Sachverständigen zur Hauptverhandlung kann, außer im Fall des § 252 Abs 1, durch das Vorbringen erheblicher Einwendungen verhindert werden, auch wenn er bereits ein schriftliches Gutachten abgegeben hat: Die Beiziehung ist verhinderbar (`besteht`), wenn erhebliche Einwendungen vorliegen und nicht der Fall des § 252 Abs 1 gegeben ist (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 248. -/
def sachverstaendigerAbhoerungVerhinderbar (erheblicheEinwendungen : Wertung) (fallDes252Abs1 : Bool) : Ausgang :=
  if fallDes252Abs1 then .nichtGeregelt else vonWertungHinreichend erheblicheEinwendungen

/-- Warum ein Beweis zurückgewiesen wird. -/
inductive Zurueckweisungsgrund where
  | glaubwuerdigkeitOhneVernehmungAbgesprochen
  | sachlageDurchBelastungsbeweiseGeklaert
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0096368) zu § 248: Beweismittel, die der Wahrheitsermittlung in wesentlichen Punkten dienlich sein können, dürfen nicht ungenützt bleiben; es geht nicht an, einem Zeugen, ohne ihn gehört zu haben, die Glaubwürdigkeit abzusprechen, und ein Entlastungsbeweis darf nicht mit der Begründung zurückgewiesen werden, die Sachlage sei auf Grund der Belastungsbeweise ausreichend geklärt: Beide Gründe sind `ausgeschlossen`; für sonstige Gründe sagt der Rechtssatz nichts (`nichtGeregelt`). Beide Gründe sind vorzeitig gewonnene Überzeugungen und werden über `StPO.VerhandlungsleitungOrdnung.beweisverfahrenVorzeitigEinschraenken` (RS0096481) gerechnet.
    * Rechtsprechung zu § 248. -/
def beweisZurueckweisung (grund : Zurueckweisungsgrund) : Ausgang :=
  VerhandlungsleitungOrdnung.beweisverfahrenVorzeitigEinschraenken (grund != .sonstiger)

/-- Rechtsprechung (RS0113408) zu §§ 248 ff: Werden von den Parteien in Hinsicht auf die Art der Befragung von Zeugen keine Anträge (§ 238) gestellt, fällt sie in die alleinige Kompetenz des Vorsitzenden, nicht des Gerichtshofs; wird ein Antrag gestellt, entscheidet nach § 238 das Schöffengericht.
    * Rechtsprechung zu § 248. -/
def entscheiderUeberBefragung (antragNach238Gestellt : Bool) : VerhandlungsleitungOrdnung.Entscheidender :=
  if antragNach238Gestellt then .schoeffengericht else .vorsitzenderAllein

/-- Rechtsprechung (RS0113408) zu §§ 248 ff: Prozessleitende Verfügungen des Vorsitzenden zur Befragung sind nur dann Gegenstand einer Anfechtung vor dem Obersten Gerichtshof, wenn sie eine ausdrücklich mit Nichtigkeit bedrohte Gesetzesverletzung betreffen (notwendige Bedingung: sonst `ausgeschlossen`); § 250 Abs 3 sieht keine solche Nichtigkeit vor.
    * Rechtsprechung zu § 248. -/
def verfuegungVorOghAnfechtbar (ausdruecklichMitNichtigkeitBedroht : Bool) : Ausgang :=
  if ausdruecklichMitNichtigkeitBedroht then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0121344) zu § 248 Abs 1 Satz 1: Erachtet das Gericht die vor der Hauptverhandlung abgegebene Entschlagungserklärung eines Zeugen für nicht unmissverständlich oder endgültig, oder werden im Antrag auf Vernehmung Anhaltspunkte für die nunmehrige Aussagebereitschaft vorgebracht, hat deren Abklärung in der Hauptverhandlung zu erfolgen: Die Abklärung ist geboten (`besteht`), wenn die Erklärung nicht unmissverständlich ist oder Anhaltspunkte vorgebracht sind (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 248. -/
def abklaerungInDerHauptverhandlung (erklaerungUnmissverstaendlichUndEndgueltig anhaltspunkteFuerAussagebereitschaft : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.nicht erklaerungUnmissverstaendlichUndEndgueltig) anhaltspunkteFuerAussagebereitschaft)

/-- Rechtsprechung (RS0121344) zu § 248 Abs 1 Satz 1: Geschieht die Abklärung nicht, schlägt aus Fairnessgründen jeder Zweifel am Inhalt der Erklärung zu Gunsten eines Entschlagungsverzichts aus: Der Verzicht ist anzunehmen (`besteht`), wenn die Abklärung unterblieb und ein Zweifel besteht; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 248. -/
def entschlagungsverzichtBeiZweifel (abklaerungErfolgt : Bool) (zweifelAmInhaltDerErklaerung : Wertung) : Ausgang :=
  if abklaerungErfolgt then .nichtGeregelt else vonWertungHinreichend zweifelAmInhaltDerErklaerung

/-- § 248 Abs 2 Satz 1: Zeugen und Sachverständige haben nach ihrer Vernehmung so lange in der Sitzung anwesend zu bleiben, bis sie der Vorsitzende entlässt: Die Pflicht besteht (`besteht`) für Zeugen und Sachverständige bis zur Entlassung und endet mit ihr (`ausgeschlossen`); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p248/abs2/satz1 -/
def anwesenheitNachVernehmung (r : Rolle) (vomVorsitzendenEntlassen : Bool) : Ausgang :=
  match r with
  | .zeuge | .sachverstaendiger => if vomVorsitzendenEntlassen then .ausgeschlossen else .besteht
  | _ => .nichtGeregelt

/-- § 248 Abs 2 Satz 2: Zeugen dürfen einander wegen ihrer Aussagen nicht zur Rede stellen (`ausgeschlossen`, wenn beide Zeugen sind und es wegen ihrer Aussagen geschieht); sonst `nichtGeregelt`.
    * @key p248/abs2/satz2 -/
def einanderZurRedeStellen (beideZeugen wegenIhrerAussagen : Bool) : Ausgang :=
  if beideZeugen && wegenIhrerAussagen then .ausgeschlossen else .nichtGeregelt

/-- Wer vernommen wurde, wenn der Angeklagte nach § 248 Abs 3 Stellung nehmen kann: der Mitangeklagte (eine eigene Rolle neben dem Angeklagten, dem die Möglichkeit geboten wird) oder eine Person in einer der Rollen. -/
inductive Vernommener where
  | mitangeklagter
  | andere (r : Rolle)
  deriving DecidableEq, Repr

/-- § 248 Abs 3: Dem Angeklagten muss nach der Vernehmung eines jeden Zeugen, Sachverständigen oder Mitangeklagten die Möglichkeit zur Stellungnahme zu den jeweiligen Aussagen geboten werden: Die Pflicht besteht (`besteht`) nach der Vernehmung eines Zeugen, Sachverständigen oder Mitangeklagten; für andere Vernommene (auch den Angeklagten selbst, dem die Möglichkeit geboten wird) sagt der Absatz nichts (`nichtGeregelt`). Der Mitangeklagte ist eine eigene Eingabe und nicht die Rolle des Angeklagten.
    * @key p248/abs3 -/
def moeglichkeitZurStellungnahme : Vernommener → Ausgang
  | .mitangeklagter | .andere .zeuge | .andere .sachverstaendiger => .besteht
  | .andere _ => .nichtGeregelt

/-- Beispiele zu § 248. -/
theorem vorgehen_beispiele_248 :
    vorgehenNachErmittlungsverfahren .nein = .besteht ∧ vorgehenNachErmittlungsverfahren .ja = .nichtGeregelt ∧ vorgehenNachErmittlungsverfahren .offen = .offen ∧
    entfernungAndererZeugen .ja = .besteht ∧ entfernungAndererZeugen .nein = .nichtGeregelt ∧ entfernungAndererZeugen .offen = .offen ∧
    nichtigkeitWegenAnwesenheitAndererZeugen true = .ausgeschlossen ∧ nichtigkeitWegenAnwesenheitAndererZeugen false = .nichtGeregelt ∧
    einvernahmeUnzulaessigWegenAnwesenheit true = .ausgeschlossen ∧ einvernahmeUnzulaessigWegenAnwesenheit false = .nichtGeregelt ∧
    vorverfahrenstaetigkeitAlsHindernis true = .ausgeschlossen ∧ vorverfahrenstaetigkeitAlsHindernis false = .nichtGeregelt ∧
    sachverstaendigerAbhoerungVerhinderbar .ja false = .besteht ∧ sachverstaendigerAbhoerungVerhinderbar .ja true = .nichtGeregelt ∧
    sachverstaendigerAbhoerungVerhinderbar .nein false = .nichtGeregelt ∧
    beweisZurueckweisung .glaubwuerdigkeitOhneVernehmungAbgesprochen = .ausgeschlossen ∧ beweisZurueckweisung .sachlageDurchBelastungsbeweiseGeklaert = .ausgeschlossen ∧
    beweisZurueckweisung .sonstiger = .nichtGeregelt ∧
    entscheiderUeberBefragung false = .vorsitzenderAllein ∧ entscheiderUeberBefragung true = .schoeffengericht ∧
    verfuegungVorOghAnfechtbar true = .nichtGeregelt ∧ verfuegungVorOghAnfechtbar false = .ausgeschlossen ∧
    abklaerungInDerHauptverhandlung .nein .nein = .besteht ∧ abklaerungInDerHauptverhandlung .ja .ja = .besteht ∧
    abklaerungInDerHauptverhandlung .ja .nein = .nichtGeregelt ∧ abklaerungInDerHauptverhandlung .ja .offen = .offen ∧
    entschlagungsverzichtBeiZweifel false .ja = .besteht ∧ entschlagungsverzichtBeiZweifel true .ja = .nichtGeregelt ∧
    entschlagungsverzichtBeiZweifel false .nein = .nichtGeregelt ∧
    anwesenheitNachVernehmung .zeuge false = .besteht ∧ anwesenheitNachVernehmung .sachverstaendiger false = .besteht ∧
    anwesenheitNachVernehmung .zeuge true = .ausgeschlossen ∧ anwesenheitNachVernehmung .verteidiger false = .nichtGeregelt ∧
    einanderZurRedeStellen true true = .ausgeschlossen ∧ einanderZurRedeStellen true false = .nichtGeregelt ∧ einanderZurRedeStellen false true = .nichtGeregelt ∧
    moeglichkeitZurStellungnahme (.andere .zeuge) = .besteht ∧ moeglichkeitZurStellungnahme (.andere .sachverstaendiger) = .besteht ∧
    moeglichkeitZurStellungnahme .mitangeklagter = .besteht ∧ moeglichkeitZurStellungnahme (.andere .angeklagter) = .nichtGeregelt ∧
    moeglichkeitZurStellungnahme (.andere .privatbeteiligter) = .nichtGeregelt := by
  decide

/-! ## § 249: Fragerecht -/

/-- Rechtsprechung (RS0118060) zu § 249 und § 238: Als Antrag wird nur ein deutlich und bestimmt formuliertes Begehren aufgefasst: Ein Begehren ist nur dann als Antrag aufzufassen (notwendige Bedingung), wenn es deutlich und bestimmt formuliert ist (`nichtGeregelt`; sonst `ausgeschlossen`).
    * Rechtsprechung zu § 249. -/
def alsAntragAufzufassen (deutlichUndBestimmtFormuliert : Bool) : Ausgang :=
  if deutlichUndBestimmtFormuliert then .nichtGeregelt else .ausgeschlossen

/-- Wer nach § 249 Abs 1 Satz 1 fragen will: ein übriges Mitglied des Schöffengerichts, ein Vertreter des Opfers oder eine Person in einer der Rollen. -/
inductive Fragender where
  | uebrigesMitgliedDesSchoeffengerichts
  | vertreterDesOpfers
  | rolle (r : Rolle)
  deriving DecidableEq, Repr

/-- § 249 Abs 1 Satz 1: Außer dem Vorsitzenden sind auch die übrigen Mitglieder des Schöffengerichts, die Beteiligten des Verfahrens und Opfer sowie deren Vertreter befugt, an jede zu vernehmende Person, nachdem sie das Wort hiezu vom Vorsitzenden erhalten haben, Fragen zu stellen: Zuerst ist die Person einer genannten Gruppe zuzuordnen: übrige Mitglieder des Schöffengerichts, Beteiligte (Brücke zu `StPO.VorbereitungHauptverhandlung.beteiligterDesHauptverfahrens`), Opfer und Vertreter von Beteiligten oder des Opfers. Für sie besteht die Befugnis (`besteht`), wenn das Wort erteilt ist, und ist `ausgeschlossen`, wenn das Wort fehlt (notwendige Bedingung: ‚nachdem‘). Ob der Verteidiger ‚Vertreter‘ ist, ist eine Lesart (`offen` bleibt `offen`; `nein` ist `nichtGeregelt`). Für alle übrigen (Zeugen, Sachverständige, der Vorsitzende selbst) sagt der Satz nichts (`nichtGeregelt`), auch ohne Wort.
    * @key p249/abs1/satz1 -/
def fragerecht (f : Fragender) (wortVomVorsitzendenErteilt : Bool) (verteidigerIstVertreter : Wertung) : Ausgang :=
  let mitWort : Ausgang := if wortVomVorsitzendenErteilt then .besteht else .ausgeschlossen
  match f with
  | .uebrigesMitgliedDesSchoeffengerichts | .vertreterDesOpfers => mitWort
  | .rolle .verteidiger =>
    match verteidigerIstVertreter with
    | .ja => mitWort
    | .nein => .nichtGeregelt
    | .offen => .offen
  | .rolle r =>
    if beteiligterDesHauptverfahrens r = .besteht || r = .opfer || r = .vertreterEinesBeteiligten then mitWort else .nichtGeregelt

/-- Rechtsprechung (RS0133037) zu § 249 Abs 1: § 249 Abs 1 ist nicht dahin zu verstehen, dass den Beteiligten zwecks direkter Befragung von Zeugen nur ‚ausnahmsweise‘ das Wort zu erteilen ist: Die Beschränkung auf Ausnahmefälle ist `ausgeschlossen`, wenn die Beteiligten direkt befragen wollen; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 249. -/
def wortFuerDirekteBefragung (beteiligteWollenDirektBefragen nurAusnahmsweiseGewaehrt : Bool) : Ausgang :=
  if beteiligteWollenDirektBefragen && nurAusnahmsweiseGewaehrt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0126900) zu § 249 Abs 1: Ein Anspruch des Angeklagten, das Fragerecht in bestimmter Form wahrzunehmen, ist weder aus dieser Bestimmung noch aus Art 6 Abs 3 lit d MRK abzuleiten (`ausgeschlossen`, wenn er eine bestimmte Form verlangt); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 249. -/
def anspruchAufBestimmteFormDesFragerechts (verlangtBestimmteForm : Bool) : Ausgang :=
  if verlangtBestimmteForm then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0121737) zu § 249 Abs 1: Eine allfällige Verletzung in der Form der Gewährung eines Fragerechts auch an einen von der Privatbeteiligten mit der Prüfung des Sachverhalts beauftragten Zeugen bewirkt keine Nichtigkeit nach Z 3 (`ausgeschlossen`); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 249. -/
def nichtigkeitWegenFragerecht (fragerechtAnVonPrivatbeteiligterBeauftragtenZeugenGewaehrt : Bool) : Ausgang :=
  if fragerechtAnVonPrivatbeteiligterBeauftragtenZeugenGewaehrt then .ausgeschlossen else .nichtGeregelt

/-- § 249 Abs 1 Satz 2: Bei großem Verfahrensumfang ist dies nach Tunlichkeit zu thematisch zusammenhängenden Abschnitten zu gewähren: Die Gewährung in Abschnitten besteht (`besteht`), wenn der Verfahrensumfang groß ist und es tunlich ist (beides hinreichend, zusammen; ‚nach Tunlichkeit‘ ist eine Wertung und Eingabe); steht die Tunlichkeit offen, bleibt es `offen`; sonst `nichtGeregelt` (eine Sollvorschrift ohne Rechtsfolge ist kein Ausschlussgrund).
    * @key p249/abs1/satz2 -/
def fragenInAbschnitten (grosserVerfahrensumfang tunlich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und grosserVerfahrensumfang tunlich)

/-- § 249 Abs 2 Satz 1: Der Vorsitzende hat unzulässige Fragen zurückzuweisen (Pflicht `besteht`, wenn die Frage unzulässig ist; sonst `nichtGeregelt`).
    * @key p249/abs2 -/
def unzulaessigeFrageZurueckzuweisen (frageUnzulaessig : Wertung) : Ausgang :=
  vonWertungHinreichend frageUnzulaessig

/-- § 249 Abs 2 Satz 2: Fragen, die sonst unangemessen erscheinen, kann der Vorsitzende untersagen (Ermächtigung `besteht`, wenn die Frage unangemessen erscheint; sonst `nichtGeregelt`).
    * @key p249/abs2 -/
def unangemesseneFrageUntersagbar (frageErscheintUnangemessen : Wertung) : Ausgang :=
  vonWertungHinreichend frageErscheintUnangemessen

/-- Rechtsprechung (RS0097971) zu § 249 Abs 2: Die Zurückweisung von Fragen durch den Vorsitzenden erfolgt, wenn ein Antrag nach § 238 gestellt ist, durch Zwischenerkenntnis des Gerichtshofs; sonst entscheidet der Vorsitzende (Brücke zu `entscheiderUeberBefragung`).
    * Rechtsprechung zu § 249. -/
def zurueckweisungDurchZwischenerkenntnis (antragNach238Gestellt : Bool) : VerhandlungsleitungOrdnung.Entscheidender :=
  entscheiderUeberBefragung antragNach238Gestellt

/-- § 249 Abs 3 Satz 1: Der Angeklagte kann zur Befragung eines Sachverständigen eine Person mit besonderem Fachwissen beiziehen, der ein Sitz neben dem Verteidiger zu gestatten ist: Die Beiziehung besteht (`besteht`) für den Angeklagten bei der Befragung eines Sachverständigen; für andere Rollen oder Befragungen sagt der Satz nichts (`nichtGeregelt`).
    * @key p249/abs3/satz1 -/
def fachpersonBeiziehbar (r : Rolle) (befragungEinesSachverstaendigen : Bool) : Ausgang :=
  if r = .angeklagter && befragungEinesSachverstaendigen then .besteht else .nichtGeregelt

/-- Was die beigezogene Person tut. -/
inductive Fachpersonhandlung where
  | verteidigerBeiFragestellungUnterstuetzen
  | selbstFragenZuBefundUndGutachten
  | andereHandlung
  deriving DecidableEq, Repr

/-- § 249 Abs 3 Satz 2: Diese Person darf den Verteidiger bei der Fragestellung unterstützen oder selbst Fragen zu Befund und Gutachten an den Sachverständigen richten (`besteht`); für andere Handlungen sagt der Satz nichts (`nichtGeregelt`).
    * @key p249/abs3/satz2 -/
def fachpersonDarf : Fachpersonhandlung → Ausgang
  | .verteidigerBeiFragestellungUnterstuetzen | .selbstFragenZuBefundUndGutachten => .besteht
  | .andereHandlung => .nichtGeregelt

/-- Beispiele zu § 249. -/
theorem fragerecht_beispiele_249 :
    alsAntragAufzufassen true = .nichtGeregelt ∧ alsAntragAufzufassen false = .ausgeschlossen ∧
    fragerecht (.rolle .staatsanwaltschaft) true .nein = .besteht ∧ fragerecht (.rolle .angeklagter) true .nein = .besteht ∧
    fragerecht (.rolle .privatbeteiligter) true .nein = .besteht ∧
    fragerecht (.rolle .opfer) true .nein = .besteht ∧ fragerecht (.rolle .vertreterEinesBeteiligten) true .nein = .besteht ∧
    fragerecht .vertreterDesOpfers true .nein = .besteht ∧ fragerecht .uebrigesMitgliedDesSchoeffengerichts true .nein = .besteht ∧
    fragerecht (.rolle .staatsanwaltschaft) false .nein = .ausgeschlossen ∧ fragerecht (.rolle .opfer) false .nein = .ausgeschlossen ∧
    fragerecht (.rolle .vertreterEinesBeteiligten) false .nein = .ausgeschlossen ∧ fragerecht .vertreterDesOpfers false .nein = .ausgeschlossen ∧
    fragerecht .uebrigesMitgliedDesSchoeffengerichts false .nein = .ausgeschlossen ∧
    fragerecht (.rolle .verteidiger) true .ja = .besteht ∧ fragerecht (.rolle .verteidiger) false .ja = .ausgeschlossen ∧
    fragerecht (.rolle .verteidiger) true .nein = .nichtGeregelt ∧ fragerecht (.rolle .verteidiger) false .nein = .nichtGeregelt ∧
    fragerecht (.rolle .verteidiger) true .offen = .offen ∧
    fragerecht (.rolle .zeuge) true .ja = .nichtGeregelt ∧ fragerecht (.rolle .zeuge) false .ja = .nichtGeregelt ∧
    fragerecht (.rolle .sachverstaendiger) false .ja = .nichtGeregelt ∧
    wortFuerDirekteBefragung true true = .ausgeschlossen ∧ wortFuerDirekteBefragung true false = .nichtGeregelt ∧ wortFuerDirekteBefragung false true = .nichtGeregelt ∧
    anspruchAufBestimmteFormDesFragerechts true = .ausgeschlossen ∧ anspruchAufBestimmteFormDesFragerechts false = .nichtGeregelt ∧
    nichtigkeitWegenFragerecht true = .ausgeschlossen ∧ nichtigkeitWegenFragerecht false = .nichtGeregelt ∧
    fragenInAbschnitten .ja .ja = .besteht ∧ fragenInAbschnitten .ja .nein = .nichtGeregelt ∧ fragenInAbschnitten .nein .ja = .nichtGeregelt ∧
    fragenInAbschnitten .ja .offen = .offen ∧ fragenInAbschnitten .offen .ja = .offen ∧
    unzulaessigeFrageZurueckzuweisen .ja = .besteht ∧ unzulaessigeFrageZurueckzuweisen .nein = .nichtGeregelt ∧
    unangemesseneFrageUntersagbar .ja = .besteht ∧ unangemesseneFrageUntersagbar .offen = .offen ∧
    zurueckweisungDurchZwischenerkenntnis true = .schoeffengericht ∧ zurueckweisungDurchZwischenerkenntnis false = .vorsitzenderAllein ∧
    fachpersonBeiziehbar .angeklagter true = .besteht ∧ fachpersonBeiziehbar .angeklagter false = .nichtGeregelt ∧ fachpersonBeiziehbar .zeuge true = .nichtGeregelt ∧
    fachpersonDarf .verteidigerBeiFragestellungUnterstuetzen = .besteht ∧ fachpersonDarf .selbstFragenZuBefundUndGutachten = .besteht ∧
    fachpersonDarf .andereHandlung = .nichtGeregelt := by
  decide

/-! ## § 250: Abtreten des Angeklagten, Mitteilung, schonende Vernehmung -/

/-- § 250 Abs 1 Satz 1 mit RS0098245 und RS0116769: Der Vorsitzende ist befugt, ausnahmsweise den Angeklagten während der Abhörung eines Zeugen oder eines Mitangeklagten aus dem Sitzungssaal abtreten zu lassen. Unter § 250 fällt nur ein im Interesse der Wahrheitsfindung zur Erzielung unbefangener Aussagen angeordnetes Abtreten (notwendige Bedingung: sonst `ausgeschlossen`); die begründete Befürchtung, die bloße Anwesenheit des Angeklagten könne dazu führen, dass der Zeuge es nicht wagt, wahrheitsgemäß auszusagen, genügt (hinreichende Bedingung: `besteht`), ebenso ein Ausnahmefall.
    * @key p250/abs1/satz1 -/
def abtretenZulaessig (imInteresseUnbefangenerAussagen ausnahmefall begruendeteBefuerchtungDerZeugeWagtNichtWahrheit : Wertung) : Ausgang :=
  match imInteresseUnbefangenerAussagen with
  | .nein => .ausgeschlossen
  | .ja => vonWertungHinreichend (Wertung.oder ausnahmefall begruendeteBefuerchtungDerZeugeWagtNichtWahrheit)
  | .offen => .offen

/-- Rechtsprechung (RS0098271) zu § 250: Die Entfernung des Angeklagten unterliegt keiner Nichtigkeitssanktion (`ausgeschlossen`, wenn er entfernt wurde); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 250. -/
def nichtigkeitWegenAbtretens (angeklagterAbtretenLassen : Bool) : Ausgang :=
  if angeklagterAbtretenLassen then .ausgeschlossen else .nichtGeregelt

/-- Wie der Angeklagte aus dem Saal kam. -/
inductive Entfernung where
  | abtretenNach250
  | entfernungNach234
  deriving DecidableEq, Repr

/-- § 250 Abs 1 Satz 2 mit RS0098941 und RS0098296: Der Vorsitzende muss den Angeklagten, sobald er ihn nach seiner Wiedereinführung über den in seiner Abwesenheit verhandelten Gegenstand vernommen hat, von allem in Kenntnis setzen, was in seiner Abwesenheit vorgenommen wurde, insbesondere von den Aussagen: Nur bei einem vom Vorsitzenden verfügten Abtreten nach § 250 müssen ihm bei sonstiger Nichtigkeit die Aussagen mitgeteilt werden (`besteht`); bei einer Entfernung nach § 234 ist eine Mitteilung nicht erforderlich (`ausgeschlossen`).
    * @key p250/abs1/satz2 -/
def mitteilungDerAussagen : Entfernung → Ausgang
  | .abtretenNach250 => .besteht
  | .entfernungNach234 => .ausgeschlossen

/-- Rechtsprechung (RS0098250, RS0098286) zu § 250: Dem Gebot ist entsprochen, wenn die während der Abwesenheit abgelegten Aussagen in ihren wesentlichen Punkten kurz zusammengefasst mitgeteilt werden, ohne dass sie im vollen Wortlaut zu wiederholen wären (`besteht`, hinreichende Bedingung); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 250. -/
def mitteilungGenuegt (wesentlichePunkteKurzZusammengefasst : Bool) : Ausgang :=
  if wesentlichePunkteKurzZusammengefasst then .besteht else .nichtGeregelt

/-- § 250 Abs 2: Ist diese Mitteilung unterblieben, so muss sie jedenfalls bei sonstiger Nichtigkeit vor Schluss des Beweisverfahrens nachgetragen werden: Die Nichtigkeit besteht (`besteht`), wenn die Mitteilung unterblieb und nicht vor Schluss des Beweisverfahrens nachgetragen wurde; wurde sie nachgetragen, ist die Nichtigkeit `ausgeschlossen`; war sie nicht unterblieben, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p250/abs2 -/
def nichtigkeitWegenUnterbliebenerMitteilung (mitteilungUnterblieben nachgetragenVorSchlussDesBeweisverfahrens : Bool) : Ausgang :=
  if !mitteilungUnterblieben then .nichtGeregelt
  else if nachgetragenVorSchlussDesBeweisverfahrens then .ausgeschlossen else .besteht

/-- Rechtsprechung (RS0098257, RS0098252) zu § 250: Die Verletzung der Mitteilungspflicht vermag die Entscheidung dann nicht zum Nachteil des Angeklagten zu beeinflussen, wenn ihn der in seiner Abwesenheit vernommene Mitangeklagte nicht belastet hat, und es liegt keine Behinderung der Verteidigungsrechte vor, wenn ihm die Vorgänge ohnehin bekannt sind (etwa durch ein vorweg abgelegtes Geständnis): Ein nachteiliger Einfluss ist `ausgeschlossen`, wenn einer der beiden Umstände vorliegt; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 250. -/
def nachteiligerEinflussDerUnterlassenenMitteilung (vomMitangeklagtenNichtBelastet vorgaengeOhnehinBekannt : Bool) : Ausgang :=
  if vomMitangeklagtenNichtBelastet || vorgaengeOhnehinBekannt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0110266) zu § 250 Abs 2: Eine auf die Vernachlässigung der Mitteilung gestützte Verfahrensrüge, die die vermisste Information inhaltlich nicht nennt, orientiert sich nicht am Gesetz: Die Rüge ist nur zulässig (notwendige Bedingung), wenn sie die vermisste Information nennt (`nichtGeregelt`; sonst `ausgeschlossen`).
    * Rechtsprechung zu § 250. -/
def ruegeWegenUnterbliebenerMitteilung (nenntDieVermissteInformationInhaltlich : Bool) : Ausgang :=
  if nenntDieVermissteInformationInhaltlich then .nichtGeregelt else .ausgeschlossen

/-- § 250 Abs 3 Satz 1: Opfer gemäß § 65 Z 1 lit a und besonders schutzbedürftige Opfer (§ 66a) hat der Vorsitzende auf ihren Antrag auf die in § 165 Abs 3 beschriebene Art und Weise zu vernehmen (Brücke zu `StPO.KontradiktorischeVernehmung.beteiligungBeschraenken`); im Übrigen hat er bei der Vernehmung von Zeugen § 165 sinngemäß anzuwenden: Die Vernehmung nach § 165 Abs 3 besteht (`besteht`) für diese Opfer auf ihren Antrag; im Übrigen gilt die Lesart zu ‚sinngemäß‘ (`ja`: gilt, `besteht`; `nein`: `nichtGeregelt`).
    * @key p250/abs3/satz1 -/
def vernehmungNachParagraph165 (opferNachParagraph65Z1LitAOderBesondersSchutzbeduerftig antragGestellt : Bool) (sinngemaessGiltAuchFuerSonstigeZeugen : Wertung) : Ausgang :=
  if opferNachParagraph65Z1LitAOderBesondersSchutzbeduerftig && antragGestellt then .besteht
  else vonWertungHinreichend sinngemaessGiltAuchFuerSonstigeZeugen

/-- § 250 Abs 3 Satz 2: Dabei hat der Vorsitzende auch den bei der Befragung nicht anwesenden Mitgliedern des Schöffengerichts Gelegenheit zu geben, die Vernehmung des Zeugen mitzuverfolgen und den Zeugen zu befragen: ‚Dabei‘ ist die Vernehmung auf die in § 165 Abs 3 beschriebene Art (Satz 1, Opfer auf Antrag); die Gelegenheit besteht (`besteht`), wenn Satz 1 eine solche Vernehmung ergibt (`vernehmungNachParagraph165`, ohne die Lesart zu ‚sinngemäß‘), sonst `nichtGeregelt`.
    * @key p250/abs3/satz2 -/
def gelegenheitFuerNichtAnwesendeMitglieder (opferNachParagraph65Z1LitAOderBesondersSchutzbeduerftig antragGestellt : Bool) : Ausgang :=
  if vernehmungNachParagraph165 opferNachParagraph65Z1LitAOderBesondersSchutzbeduerftig antragGestellt .nein = .besteht then .besteht else .nichtGeregelt

/-- Beispiele zu § 250. -/
theorem abtreten_beispiele_250 :
    abtretenZulaessig .ja .ja .nein = .besteht ∧ abtretenZulaessig .ja .nein .ja = .besteht ∧ abtretenZulaessig .ja .nein .nein = .nichtGeregelt ∧
    abtretenZulaessig .nein .ja .ja = .ausgeschlossen ∧ abtretenZulaessig .offen .ja .ja = .offen ∧ abtretenZulaessig .ja .offen .nein = .offen ∧
    nichtigkeitWegenAbtretens true = .ausgeschlossen ∧ nichtigkeitWegenAbtretens false = .nichtGeregelt ∧
    mitteilungDerAussagen .abtretenNach250 = .besteht ∧ mitteilungDerAussagen .entfernungNach234 = .ausgeschlossen ∧
    mitteilungGenuegt true = .besteht ∧ mitteilungGenuegt false = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerMitteilung true false = .besteht ∧ nichtigkeitWegenUnterbliebenerMitteilung true true = .ausgeschlossen ∧
    nichtigkeitWegenUnterbliebenerMitteilung false false = .nichtGeregelt ∧ nichtigkeitWegenUnterbliebenerMitteilung false true = .nichtGeregelt ∧
    nachteiligerEinflussDerUnterlassenenMitteilung true false = .ausgeschlossen ∧ nachteiligerEinflussDerUnterlassenenMitteilung false true = .ausgeschlossen ∧
    nachteiligerEinflussDerUnterlassenenMitteilung false false = .nichtGeregelt ∧
    ruegeWegenUnterbliebenerMitteilung true = .nichtGeregelt ∧ ruegeWegenUnterbliebenerMitteilung false = .ausgeschlossen ∧
    vernehmungNachParagraph165 true true .nein = .besteht ∧ vernehmungNachParagraph165 true false .nein = .nichtGeregelt ∧
    vernehmungNachParagraph165 false true .ja = .besteht ∧ vernehmungNachParagraph165 false true .nein = .nichtGeregelt ∧
    vernehmungNachParagraph165 false true .offen = .offen ∧
    gelegenheitFuerNichtAnwesendeMitglieder true true = .besteht ∧ gelegenheitFuerNichtAnwesendeMitglieder true false = .nichtGeregelt ∧
    gelegenheitFuerNichtAnwesendeMitglieder false true = .nichtGeregelt := by
  decide

/-- Brücke zu `StPO.KontradiktorischeVernehmung.begegnungZuVermeiden` (§ 165 Abs 3 Satz 3): Wird ein Opfer auf Antrag nach § 250 Abs 3 Satz 1 auf die in § 165 Abs 3 beschriebene Art vernommen, so ist die Begegnung mit dem Beschuldigten möglichst zu vermeiden, und die nicht anwesenden Mitglieder des Schöffengerichts erhalten die Gelegenheit nach Satz 2; ohne eine solche Vernehmung folgt weder das eine noch das andere. -/
theorem bruecke_165_abs3_250 :
    ∀ o a : Bool,
      (KontradiktorischeVernehmung.begegnungZuVermeiden (decide (vernehmungNachParagraph165 o a .nein = .besteht)) = .besteht ↔ (o && a) = true) ∧
      (gelegenheitFuerNichtAnwesendeMitglieder o a = .besteht ↔ (o && a) = true) := by
  decide

/-! ## § 251: Erneute Vernehmung nach Entfernung -/

/-- § 251 Satz 1: Die Beteiligten des Verfahrens können verlangen, dass sich Zeugen nach ihrer Vernehmung aus dem in § 248 Abs 1 letzter Satz genannten Grund (Beeinflussung durch die Anwesenheit anderer) aus dem Sitzungssaal entfernen und später wieder aufgerufen und entweder allein oder in Gegenwart anderer Zeugen erneut vernommen werden: Die Berechtigung besteht (`besteht`) für Beteiligte, wenn der Grund vorliegt (hinreichende Bedingung); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p251/t1/satz1 -/
def verlangenErneuteVernehmung (r : Rolle) (beeinflussungZuBesorgen : Wertung) : Ausgang :=
  if beteiligterDesHauptverfahrens r = .besteht then vonWertungHinreichend beeinflussungZuBesorgen else .nichtGeregelt

/-- § 251 Satz 2: Der Vorsitzende kann dies auch von Amts wegen anordnen (Ermächtigung `besteht`, wenn die Beeinflussung zu besorgen ist; sonst `nichtGeregelt`).
    * @key p251/t1/satz2 -/
def anordnungVonAmtsWegen (beeinflussungZuBesorgen : Wertung) : Ausgang :=
  vonWertungHinreichend beeinflussungZuBesorgen

/-- Beispiele zu § 251. -/
theorem entfernung_beispiele_251 :
    verlangenErneuteVernehmung .staatsanwaltschaft .ja = .besteht ∧ verlangenErneuteVernehmung .angeklagter .ja = .besteht ∧
    verlangenErneuteVernehmung .privatbeteiligter .ja = .besteht ∧ verlangenErneuteVernehmung .angeklagter .nein = .nichtGeregelt ∧
    verlangenErneuteVernehmung .angeklagter .offen = .offen ∧ verlangenErneuteVernehmung .zeuge .ja = .nichtGeregelt ∧
    anordnungVonAmtsWegen .ja = .besteht ∧ anordnungVonAmtsWegen .nein = .nichtGeregelt ∧ anordnungVonAmtsWegen .offen = .offen := by
  decide

end AustrianLawLean.StPO.ZeugenvernehmungHauptverhandlung
