import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen

/-!
# Verhandlungsleitung und Ordnung in der Hauptverhandlung (§§ 232 bis 237 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 232 (`NOR40164031`), § 233 (`NOR40059285`), § 234 (`NOR40092962`), § 235 (`NOR40092963`), § 236 (`NOR40181053`), § 236a (`NOR40092965`), § 237 (`NOR40092966`).

Das Modul rechnet, **was der Vorsitzende in der Hauptverhandlung leitet und wozu er verpflichtet ist** (§ 232: Wahrheitsermittlung, Verzögerungen, abgesonderte Verhandlung mehrerer Anklagepunkte, Kontinuität), **die Ordnung im Saal** (§ 233: Sitz, Zeichen des Beifalls oder der Missbilligung, Ermahnung, Entfernung von Zuhörern, Ordnungsstrafen bis 1 000 Euro oder acht Tage), **die Entfernung des Angeklagten** (§ 234 mit der Fortsetzung in seiner Abwesenheit und ihrer Nichtigkeitsfolge), **unzulässige Äußerungen** (§ 235), **das Verhalten von Verteidigern und Vertretern** (§§ 236, 236a: Verweis, Geldstrafe, Wortentziehung, Aufforderung zur Wahl eines anderen Vertreters, Entziehung der Vertretungsbefugnis durch das Oberlandesgericht) und **die sofortige Vollstreckung** der Ordnungsbeschlüsse (§ 237). Brücken führen zu `StPO.VorbereitungHauptverhandlung` (Vertagung nach § 226; die Rollen) und `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen` (die Lesart `nachLesart`; im Ermittlungsverfahren gelten nach § 94 Satz 3 und 4 dieselben Ordnungsvorschriften, dort gerechnet). Die amtswegige Beweisaufnahme (RS0125728) ist in `StPO.Beweisantraege` gerechnet.

Zitate:
* **§ 232 StPO:**
  * § 232 Abs 1: „Der Vorsitzende leitet die Verhandlung.“
  * § 232 Abs 2: „Er ist verpflichtet, die Ermittlung der Wahrheit zu fördern, und hat dafür zu sorgen, daß Erörterungen unterbleiben, die die Hauptverhandlung ohne Nutzen für die Aufklärung der Sache verzögern würden.“
  * § 232 Abs 3: „Er vernimmt den Angeklagten und die Zeugen und bestimmt die Reihenfolge, in der die Personen zu sprechen haben, die das Wort verlangen.“
  * § 232 Abs 4: „Wenn mehrere Anklagepunkte vorliegen, kann er verfügen, daß über jeden oder über einzelne davon abgesondert zu verhandeln sei.“
* **§ 233 StPO:**
  * § 233 Abs 1: „Dem Vorsitzenden liegt die Erhaltung der Ruhe und Ordnung und des der Würde des Gerichtes entsprechenden Anstandes im Gerichtssaal ob.“
  * § 233 Abs 2: „Vor Gericht ist jedermann ein Sitz zu gestatten.“
  * § 233 Abs 3 Satz 1: „Zeichen des Beifalles oder der Mißbilligung sind untersagt.“
  * § 233 Abs 3 Satz 2: „Der Vorsitzende ist berechtigt, Personen, die die Sitzung durch solche Zeichen oder auf eine andere Weise stören, zur Ordnung zu ermahnen und nötigenfalls einzelne oder alle Zuhörer aus dem Sitzungssaal entfernen zu lassen.“
  * § 233 Abs 3 Satz 3: „Widersetzt sich jemand oder werden die Störungen wiederholt, so kann der Vorsitzende über die Widersetzlichen eine Ordnungsstrafe bis zu 1 000 Euro, wenn es aber zur Aufrechterhaltung der Ordnung unerläßlich ist, eine Freiheitsstrafe bis zu acht Tagen verhängen.“
* **§ 234 StPO:**
  * § 234: „Wenn der Angeklagte die Ordnung der Verhandlung durch ungeziemendes Benehmen stört und ungeachtet der Ermahnung des Vorsitzenden und der Androhung, daß er aus der Sitzung werde entfernt werden, nicht davon absteht, so kann er durch Beschluß des Schöffengerichts auf einige Zeit oder für die ganze Dauer der Verhandlung aus dieser entfernt, die Sitzung in seiner Abwesenheit fortgesetzt und ihm das Urteil durch ein Mitglied des Schöffengerichts in Gegenwart des Schriftführers verkündet werden.“
* **§ 235 StPO:**
  * § 235 Satz 1: „Der Vorsitzende hat darüber zu wachen, daß gegen niemand Beschimpfungen oder offenbar ungegründete oder zur Sache nicht gehörige Beschuldigungen vorgebracht werden.“
  * § 235 Satz 2: „Haben sich Angeklagte, Privatankläger, Privatbeteiligte, Opfer, Haftungsbeteiligte, Zeugen oder Sachverständige solche Äußerungen erlaubt, so kann das Schöffengericht gegen sie auf Antrag des Betroffenen oder der Staatsanwaltschaft oder von Amts wegen gemäß §§ 233 Abs. 3 und 234 vorgehen.“
  * § 235 Satz 3: „Gegebenenfalls ist der Betroffene über seine Rechte zu belehren.“
* **§ 236 StPO:**
  * § 236 Abs 1: „Macht sich ein Verteidiger (§ 48 Abs. 1 Z 5) oder ein Vertreter (§ 73), der nicht der Disziplinargewalt einer Standesbehörde unterliegt, eines solchen Verhaltens schuldig oder verletzt er die dem Gerichte gebührende Achtung, so kann er vom Schöffengericht mit einem Verweis oder einer Geldstrafe bis zum Betrage von 1 000 Euro belegt werden.“
  * § 236 Abs 2 Satz 1: „Setzt ein solcher Vertreter sein ungebührliches Benehmen fort, so kann ihm der Vorsitzende das Wort entziehen und den Beteiligten zur Wahl eines anderen Vertreters auffordern.“
  * § 236 Abs 2 Satz 2: „Kommt der Angeklagte einer solchen Aufforderung nicht nach, so kann ihm auch von Amts wegen ein Verteidiger beigegeben werden.“
  * § 236 Abs 3: „Bei erschwerenden Umständen kann das Oberlandesgericht auf Antrag der Staatsanwaltschaft dem schuldigen Vertreter auch die Befugnis, als Vertreter in Strafsachen vor Gericht zu erscheinen, für die Dauer von einem bis zu sechs Monaten entziehen.“
* **§ 236a StPO:**
  * § 236a: „Macht sich ein Vertreter eines Beteiligten des Verfahrens, der der Disziplinargewalt einer Standesbehörde unterliegt, des im § 235 umschriebenen Verhaltens schuldig oder verletzt er die dem Gerichte gebührende Achtung, so kann der Vorsitzende nach Abmahnung die im § 236 Abs. 2 vorgesehenen Maßnahmen treffen.“
* **§ 237 StPO:**
  * § 237 Abs 1: „Die auf Grund der §§ 233 bis 235 und 236 Abs. 1 und 2 ergehenden Beschlüsse sind sofort zu vollstrecken.“
  * § 237 Abs 2 Satz 1: „Eine in den vorstehenden Bestimmungen vorgesehene Ordnungsstrafe ist nicht zu verhängen, soweit das Verhalten den Tatbestand einer gerichtlich strafbaren Handlung erfüllt (§§ 278 und 279), es sei denn, dass einer der in § 71 Abs. 2 zweiter Satz oder § 92 Abs. 1 zweiter Satz erwähnten Umstände eintritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 232: 13 Treffer, 10 gelesen; § 233: 7; § 234: 10; § 235: 8; § 236: 6; § 236a: 3; § 237: 2 (alle gelesen). Nicht abgefragt: die übrigen 3 Treffer zu § 232 sowie VwGH und VfGH.

* **OGH RS0124397** (`ECLI:AT:OGH0002:2008:RS0124397`, 14Os123/08g (14Os124/08d, 14Os125/08a, 14Os126/08y); 14Os127/09x; 15Os85/21w (15Os86/21t, 15Os87/21i, 15Os88/21m); 2021-10-20; zu § 232): »Der aus den Prinzipien der Unmittelbarkeit und Mündlichkeit sowie dem - nunmehr ausdrücklich gesetzlich normierten - Beschleunigungsgebot (§§ 9, 232 Abs 2 StPO; § 34 Abs 2 StGB; Art 6 Abs 1 MRK) ableitbare Grundsatz der Kontinuität der Hauptverhandlung (Verfahrenskonzentration) beinhaltet auch, dass die einmal begonnene Hauptverhandlung möglichst in einem Zug durchgeführt und (in der Regel) mit Urteil beendet werden soll. Nur aus den in §§ 273 bis 276 StPO (in Verbindung mit § 226 StPO) genannten Gründen darf es somit zu einer Vertagung kommen.«
  Gerechnet in `vertagungDarfStattfinden` (notwendige Bedingung: „Nur aus den … genannten Gründen darf es somit zu einer Vertagung kommen“; die Gründe des § 226 kommen aus `StPO.VorbereitungHauptverhandlung.vertagungMoeglich`).
* **OGH RS0125728** (`ECLI:AT:OGH0002:2010:RS0125728`, 11Os22/10k; 14Os48/12h; 12Os111/14m; 2014-12-18; zu § 232): »Aufgrund der amtswegigen Aufklärungspflicht nach § 2 Abs 2 StPO ist das Gericht durch die ihm gemäß §§ 232 Abs 2, 254 StPO eingeräumte diskretionäre Gewalt ermächtigt, (gerade) auch ohne Antrag der Beteiligten des Verfahrens nicht nur Zeugen und Sachverständige zu laden, sondern ganz allgemein (und auch schon vor der Hauptverhandlung) die Aufnahme von Beweisen anzuordnen, auch wenn dies mit Grundrechtseingriffen verbunden ist. Dabei ist es nicht an die für die Antragstellung der Beteiligten geltenden Regeln des § 55 Abs 1 StPO gebunden. Vielmehr ist maßgebend, dass die Beweisaufnahme Aufklärung über erhebliche Tatsachen erwarten lässt, wobei das Gericht nicht willkürlich von einer solchen Erwartung ausgehen darf.«
  Gerechnet in `StPO.Beweisantraege.gerichtNimmtVonAmtsWegenAuf` (dort; in diesem Modul keine eigene Rechenregel, die amtswegige Beweisaufnahme nach § 254 steht in `StPO.BeweisverfahrenHauptverhandlung.ladungVonAmtsWegen`).
* **OGH RS0098890** (`ECLI:AT:OGH0002:1990:RS0098890`, 11Os100/90; 15Os65/11i; 2011-09-21; zu § 232): »Die Nichtzulassung einer Frage, wiewohl hierüber ein Senatsbeschluss beantragt worden war, verstößt zwar gegen § 238 StPO, doch steht dann, wenn der Vorsitzende (berechtigterweise) in Ausübung seiner Prozessleistungsbefugnis, überflüssige und nur der Verfahrensverzögerung dienende Fragen hintanzuhalten (§ 232 Abs 2 StPO) handelte, jedenfalls fest, dass diese Formverletzung keinen nachteiligen Einfluss auf die Entscheidung in der Sache selbst üben konnte (§ 281 Abs 3 StPO).«
  Gerechnet in `keinNachteiligerEinflussFeststeht` (hinreichende Bedingung für das Feststehen des fehlenden nachteiligen Einflusses).
* **OGH RS0098319** (`ECLI:AT:OGH0002:1959:RS0098319`, 9Os132/59; 7Os53/60; 15Os135/89; 9Ob190/99b; 13Os12/06y; 15Os65/11i; 2011-09-21; zu § 232): »Unerhebliche und offenbar nur auf eine Verzögerung des Verfahrens abzielende Beweisaufnahmen braucht das Gericht nicht durchzuführen.«
  Gerechnet in `beweisaufnahmeEntbehrlich` (die Verknüpfung „und“ ist eine Lesart, siehe Spannungen).
* **OGH RS0074897** (`ECLI:AT:OGH0002:1987:RS0074897`, 11Os24/87 (11Os25/87); 13Os85/10i; 2010-08-19; zu § 232): »Beweisaufnahmen auf breitester Grundlage (und damit die Nutzung angebotener Erkenntnisquellen, aus denen sich zur Frage des Beweiswertes eines für den Angeklagten nachteiligen Verfahrensergebnisses Sachdienliches gewinnen lässt) sind angesichts des Prinzips der Erforschung der materiellen Wahrheit bei einer die Erfordernisse eines fairen Verfahrens beachtenden Auslegung der Prozessgesetze zur Gewährleistung einer umfassenden und effektiven Verteidigung namentlich stets dann notwendig und unverzichtbar, wenn es dem Angeklagten aus zwingenden Gründen verwehrt bleibt, einen Beweis vor dem erkennenden Gericht unmittelbar zu führen.«
  Gerechnet in `breiteBeweisaufnahmeNotwendig` (hinreichende Bedingung: „stets dann notwendig und unverzichtbar, wenn“).
* **OGH RS0096481** (`ECLI:AT:OGH0002:1986:RS0096481`, 13Os71/86; 13Os153/86; 1986-11-13; zu § 232): »Das Gericht ist im Rahmen der ihm gemäß §§ 3, 232 Abs 2, 254, 258 StPO obliegenden Pflichten nicht berechtigt, schon auf Grund einer vorzeitig gewonnen Überzeugung das Beweisverfahren einzuschränken und angebotene, aber nicht durchgeführte Beweise vorgreifend auf ihren Beweiswert zu würdigen.«
  Gerechnet in `beweisverfahrenVorzeitigEinschraenken`.
* **OGH RS0098272** (`ECLI:AT:OGH0002:1971:RS0098272`, 9Os44/70; 9Os143/76; 9Os135/78; 9Os34/79; 13Os177/80; 10Os11/86; 15Os75/87; 15Os135/89; 15Os5/91; 13Os147/93; 1993-11-24; zu § 232): »Die Beweispräklusion wegen Verzögerungsabsicht gilt auch in der Hauptverhandlung (so schon KH 1319, ZVR 1959/77, 9 Os 105/69; vgl auch § 232 Abs 2 StPO).«
  Gerechnet in `beweisaufnahmeEntbehrlich` (Verzögerungsabsicht; die Präklusion gilt auch in der Hauptverhandlung).
* **OLG Innsbruck RI0000122** (`ECLI:AT:OLG0819:2004:RI0000122`, 6Bs45/04; 2004-02-17; zu § 233): »Vorführende Beamte der Polizei, Gendarmerie oder Justizwache sowie Beamte des polizeilichen Saalschutzes unterliegen zwar den Anordnungen und Ermahnungen des Vorsitzenden (bzw. des Einzelrichters), dürfen jedoch nicht gemäß § 233 Abs. 3 STPO mit Ordnungsstrafen belegt werden.«
  Gerechnet in `ordnungsstrafeBeiWiderstand` (vorführende Beamte und Saalschutz: keine Ordnungsstrafe nach § 233 Abs 3).
* **OGH RS0059585** (`ECLI:AT:OGH0002:1992:RS0059585`, 14Os142/91; 14Os70/92 (14Os71/92); 1992-08-04; zu § 233): »Die räumlich und zeitlich auf die gerichtliche Amtshandlung beschränkte Disziplinargewalt (Sitzungspolizei) des Vorsitzenden umfaßt nicht die Ahndung von ungebührlichen, beleidigenden oder respektwidrigen Ausdrucksweisen in Schriftsätzen (die in der Hauptverhandlung weder vorgetragen noch verlesen wurden). Bei Verletzung der dem Gerichte schuldigen Achtung durch beleidigende Ausfälle in schriftlichen Eingaben im Strafverfahren ist gemäß § 97 GOG vielmehr die Bestimmung des § 85 Abs 1 GOG sinngemäß anwendbar (EvBl 1958/83 ua).«
  Gerechnet in `sitzungspolizeiErstreckt` (Schriftsätze, die nicht vorgetragen oder verlesen wurden).
* **OGH RS0098910** (`ECLI:AT:OGH0002:1968:RS0098910`, 9Os23/68 (9Os24/68); 14Os142/91; 14Os70/92 (14Os71/92); 1992-08-04; zu § 233): »In zeitlicher Hinsicht erstreckt sich die Disziplinargewalt auf die Dauer der Amtshandlung, in räumlicher Hinsicht auf den Ort ihrer Vornahme, mag diese entweder im Gerichtssaal oder "an Ort und Stelle" erfolgen (Lohsing-Serini S 330 vgl KH 4060). Hieraus ergibt sich, daß die Worte "Gerichtssaal" und Sitzungssaal" in den Bestimmungen der §§ 233, 278 StPO einer ausdehnenden Auslegung zu unterziehen sind, daher die Bestimmungen des § 278 Abs 1 StPO auch für Hauptverhandlungen außerhalb des eigentlichen Gerichtssaales oder Sitzungssaales, sohin auch an Ort und Stelle während der ganzen gerichtlichen Amtshandlung volle Rechtswirkung haben.«
  Gerechnet in `sitzungspolizeiErstreckt` (Ort und Dauer der Amtshandlung).
* **OGH RS0098917** (`ECLI:AT:OGH0002:1950:RS0098917`, 3Os74/50; 1950-03-20; zu § 233): »Die Disziplinargewalt des Richters ist auf die Dauer der Hauptverhandlung beschränkt.«
  Gerechnet in `sitzungspolizeiErstreckt` (die Disziplinargewalt ist auf die Dauer der Hauptverhandlung beschränkt).
* **OGH RS0098928** (`ECLI:AT:OGH0002:1979:RS0098928`, 13Os89/79; 9Os79/80; 12Os91/06h; 14Os9/09v (14Os10/09s); 15Os54/17f; 14Fss7/17s (14Fss8/17p; 14Fss10/17g; 14Fss11/17d; 14Fss14/17w; 14Ns95/17g); 2018-01-08; zu § 234): »Eine Maßnahme nach § 234 StPO begründet keine Nichtigkeit nach Ziffer 3 des § 281 StPO, kann aber eine solche nach Ziffer 4 des § 281 StPO erfüllen, wenn der Verteidiger die Wiederzulassung beantragt hat.«
  Gerechnet in `nichtigkeitNachEntfernung` (Ziffer 3 ausgeschlossen; Ziffer 4 bei beantragter Wiedereinführung, Lesart).
* **OGH RS0131478** (`ECLI:AT:OGH0002:2017:RS0131478`, 15Os54/17f; 2017-06-28; zu § 234): »Die Entfernung des Angeklagten (hier: Betroffenen) aus dem Gerichtssaal gemäß § 234 StPO setzt schuldhaftes Handeln nicht voraus.«
  Gerechnet in `entfernungDesAngeklagten` (das Verschulden ist unerheblich; Satz `entfernung_beispiele_234`, `entfernung_ohne_verschulden_234`).
* **OGH RS0098944** (`ECLI:AT:OGH0002:1969:RS0098944`, 11Os59/69; 13Os177/79; 15Os5/916; 14Os9/09v (14Os10/09s); 2009-05-12; zu § 234): »Bei einer Entfernung des Angeklagten aus dem Sitzungssaal nach § 234 StPO kann die Verhandlung in seiner Abwesenheit bis zum Schluss durchgeführt werden, ohne dass dies von Nichtigkeit bedroht wäre (so schon RZ 1936,204, EvBl 1947/708).«
  Gerechnet in `nichtigkeitNachEntfernung` (Verhandlung in Abwesenheit bis zum Schluss).
* **OGH RS0098931** (`ECLI:AT:OGH0002:1955:RS0098931`, 5Os963/55; 12Os45/64; 9Os106/64 (9Os107/64); 13Os18/73; 15Os88/94; 1994-06-30; zu § 234): »Gegen einen Angeklagten dürfen Geldstrafen oder Arreststrafen als Ordnungsstrafen nur dann verhängt werden, wenn er in der Hauptverhandlung gegen jemanden Beschimpfung oder offenbar unbegründete oder zur Sache nicht gehörige Beschuldigungen vorgebracht hat. Hat er derartige Äußerungen nicht gemacht, die Ordnung der Verhandlung jedoch auf andere Weise durch ungeziemendes Benehmen gestört, dann kann er - falls er trotz Ermahnung des Richters und Androhung der Entfernung aus der Sitzung sein ungeziemendes Verhalten fortsetzt - für einige Zeit oder für die ganze Dauer der Verhandlung von dieser entfernt werden.«
  Gerechnet in `ordnungsstrafeBeiWiderstand` (Ordnungsstrafen gegen den Angeklagten; Lesart, siehe Spannungen) und in `entfernungDesAngeklagten` (Entfernung als Folge ungeziemenden Benehmens neben den Äußerungen des § 235).
* **OGH RS0098937** (`ECLI:AT:OGH0002:1987:RS0098937`, 15Os99/87 (15Os114/87); 1987-08-05; zu § 234): »Kein Ausschluß des Angeklagten von der Hauptverhandlung ohne vorherige Ermahnung, Androhung der Entfernung und Fortsetzung des ordnungsstörenden ungeziemenden Benehmens des Angeklagten (hier: sofortiger Ausschluß auf Grund einer vereinzelten ungehörigen Äußerung ist gesetzwidrig).«
  Gerechnet in `entfernungDesAngeklagten` (ohne Ermahnung, Androhung und Fortsetzung kein Ausschluss).
* **OGH RS0098949** (`ECLI:AT:OGH0002:1969:RS0098949`, 11Os59/69; 1969-09-12; zu § 234): »Nichtigkeit nach § 281 Z 4 StPO kann nicht geltend gemacht werden, wenn das Gericht den Antrag des Verteidigers abgewiesen hat, den nach § 234 StPO aus der Sitzung entfernten Angeklagten wieder zuzulassen (so schon RZ 1936,204).«
  Gerechnet in `nichtigkeitNachEntfernung` (Ziffer 4 bei abgewiesener Wiederzulassung, Lesart).
* **OGH RS0098941** (`ECLI:AT:OGH0002:1991:RS0098941`, 15Os5/916; 12Os91/06h; 15Os4/10t; 15Os114/23p; 2023-12-14; zu § 234): »Nur bei einem vom Vorsitzenden verfügten Abtreten des Angeklagten aus dem Sitzungssaal gemäß § 250 StPO müssen ihm bei sonstiger Nichtigkeit die Aussagen der in seiner Abwesenheit vernommenen Zeugen und Sachverständigen vor Schluss des Beweisverfahrens mitgeteilt werden. Nach der Bestimmung des § 234 StPO hingegen, wonach die Entfernung des Angeklagten sogar bis zu der durch ein Mitglied des Gerichtshofes vorzunehmenden Urteilsverkündung andauern könnte, ist eine derartige Mitteilung nicht erforderlich.«
  Gerechnet in `StPO.ZeugenvernehmungHauptverhandlung.mitteilungDerAussagen` (die Entfernung nach § 234 verlangt keine Mitteilung der Aussagen, anders als das Abtreten nach § 250).
* **OGH RS0098296** (`ECLI:AT:OGH0002:1947:RS0098296`, 2Os612/47; 9Os104/64; 9Os79/80; 13Os164/85; 15Os5/91; 12Os91/06h; 2006-09-21; zu § 234): »Bei Entfernung des Angeklagten wegen ungeziemenden Verhaltens ist er von den abgelegten Aussagen nicht zu benachrichtigen.«
  Gerechnet in `StPO.ZeugenvernehmungHauptverhandlung.mitteilungDerAussagen` (Entfernung wegen ungeziemenden Verhaltens: keine Benachrichtigung von den Aussagen).
* **OGH RS0096559** (`ECLI:AT:OGH0002:1991:RS0096559`, 15Os125/91 (15Os126/91; 15Os127/91); 1991-12-05; zu § 235): »Gemäß § 235 StPO kommt während der Hauptverhandlung die Verhängung von Ordnungsstrafen dem Gerichtshof, somit dem Schöffensenat zu, woran der Umstand, daß die Schöffen - am Beginn der Hauptverhandlung nach Aufruf der Sache (§ 239 erster Satz StPO) - noch nicht beeidet waren, nichts ändert. Auf einen (gesetzwidrig) allein vom Vorsitzenden gefaßten Ordnungsstrafbeschluß findet auch der Rechtsmittelausschluß des § 237 Abs 1 StPO keine Anwendung, er unterliegt vielmehr der Kassation im Wege des Aufsichtsrechtes nach § 15 StPO.«
  Gerechnet in `entscheidungUeberOrdnungsstrafe235` (die Zuständigkeit des Schöffensenats; der Rechtsmittelausschluss, den der Rechtssatz nennt, steht im geltenden § 237 Abs 1 nicht, siehe ‚Gelesen und nicht übernommen‘).
* **OGH RS0098960** (`ECLI:AT:OGH0002:1956:RS0098960`, 5Os213/56; 16Os12/89; 1989-04-21; zu § 235): »Diese Bestimmung ist gegenüber einem Zeugen, der beleidigende Äußerungen macht, nicht anwendbar, wenn er im Zeitpunkt, als er die Äußerung machte, als Zeuge bereits entlassen war.«
  Gerechnet in `zeugeNachEntlassung`.
* **OGH RS0059615** (`ECLI:AT:OGH0002:1973:RS0059615`, 13Os18/73; 1973-03-07; zu § 235): »Ein Ordnungsdelikt, das nach den Bestimmungen der StPO und des GOG der gerichtlichen Ahndung unterliegt, muß schuldhaft begangen werden.«
  Gerechnet in `ordnungsdeliktSchuldhaft` (notwendige Bedingung).
* **OGH RS0098957** (`ECLI:AT:OGH0002:1971:RS0098957`, 11Os182/71 (11Os183/71, 11Os184/71); 1971-09-16; zu § 235): »Durch eine Entscheidung nach § 235 wegen einer vom Angeklagten erhobenen offenbar unbegründeten Beschuldigung darf der Entscheidung in der Hauptsache nicht vorgegriffen werden. Dies wäre aber der Fall, wenn im Zusammenhang mit einer belastenden Zeugenaussage vom leugnenden Angeklagten gegen den Zeugen erhobene - sei es auch in die Form von Beschuldigungen gekleidete - Einwände die Grundlage für die Verhängung einer Ordnungsstrafe abgeben könnten.«
  Gerechnet in `beschuldigungAlsGrundlage` (der Entscheidung in der Hauptsache darf nicht vorgegriffen werden).
* **OGH RS0097949** (`ECLI:AT:OGH0002:1992:RS0097949`, 15Os70/92; 15Os98/03; 2003-08-21; zu § 236): »Entzieht der Einzelrichter dem Verteidiger wegen dessen fortgesetzten ungebührlichen Benehmens nach Abmahnung das Wort, so hat er unter einem (arg "und" in § 236 Abs 2 erster Satz StPO) den Beschuldigten zur Wahl eines anderen Verteidigers aufzufordern; kann der Beschuldigte nicht sogleich einen (anderen) Verteidiger mit seiner Verteidigung betrauen und verzichtet er im Fall nicht notwendiger Verteidigung nicht auf einen Verteidiger, hat der Einzelrichter die Hauptverhandlung gemäß seiner Aufforderung an den Beschuldigten zu vertagen.«
  Gerechnet in `aufforderungBeiWortentzug` und `vertagungNachAufforderung` (der Rechtssatz spricht vom Einzelrichter; für das Schöffengericht ist das eine Analogie, im Modell dieselbe Rechnung).
* **OGH RS0097961** (`ECLI:AT:OGH0002:1992:RS0097961`, 15Os70/92; 1992-07-02; zu § 236): »Mit der Aufforderung zur Wahl eines anderen Verteidigers ist der bisherige Verteidiger von der weiteren Ausübung der Verteidigung in diesem Verfahren ausgeschlossen; eines gesonderten Beschlusses auf "Enthebung" bedarf es hiebei nicht.«
  Gerechnet in `enthebungsbeschlussErforderlich`.
* **OGH RS0097955** (`ECLI:AT:OGH0002:1992:RS0097955`, 15Os70/92; 1992-07-02; zu § 236): »Eine fortgesetzte Hinderung des Einzelrichters an der Vernehmung eines Beschuldigten durch wiederholtes Dazwischenreden des Verteidigers stellt eine Verletzung der dem Gericht gebührenden Achtung dar, zumal dieses Verhalten über eine bloß unbefugte, weil ohne Bewilligung des Richters vorgenommene Fragestellung eines Verteidigers an den Beschuldigten oder an einen Zeugen (worin noch keine derartige Achtungsverletzung zu erblicken wäre) doch erheblich hinausgeht.«
  Gerechnet in `achtungsverletzungDurch`.
* **OGH RS0097943** (`ECLI:AT:OGH0002:1966:RS0097943`, 12Os88/66 (12Os89/66 - 12Os91/66); 1966-11-07; zu § 236): »Beschränkung der Redezeit des Verteidigers im Schlußvortrag ohne die Voraussetzungen des § 236 Abs 1 StPO ist gesetzwidrig.«
  Gerechnet in `redezeitBeschraenkungZulaessig`.
* **OGH RS0132096** (`ECLI:AT:OGH0002:2018:RS0132096`, 13Os46/18s; 2018-06-27; zu § 236a): »Die Befugnis, einem Beteiligtenvertreter im Sinn des § 236a StPO eine Abmahnung zu erteilen, kommt ausschließlich dem Vorsitzenden zu. Ein Antrag auf Entscheidung durch das Schöffengericht, eine solche Abmahnung zurückzunehmen, ist daher nicht zulässig.«
  Gerechnet in `abmahnungsbefugnis`.

Gelesen und nicht übernommen:
* RS0120685 (OGH, zu § 232): Es sagt, dass das Gericht erkennen können muss, ob eine Beweisaufnahme der Aufklärung dient, und beschreibt die Antragserfordernisse als Anforderungen an die Zulässigkeit der Verfahrensrüge; das ist eine Aussage über Rechtsmittelvoraussetzungen ohne Rechenregel zu § 232.
* RS0096422 (OGH, zu § 232): Es nennt den Grundsatz der materiellen Wahrheit und verneint eine Beweislast im formellen Sinn und eine Pflicht des Anklägers, Beweis anzutreten; das ist ein Grundsatz ohne Voraussetzung und Rechtsfolge, der nur verneint (keine Rechenregel).
* RS0098901 (OGH, zu § 232): Es betrifft die analoge Anwendung der §§ 232 Abs 4 und 256 Abs 2 auf das Rechtsmittelverfahren (Nichtigkeitsbeschwerde bei nicht zustellbarer Ladung, Berufung nach § 280); das ist eine Analogie im Rechtsmittelverfahren ohne eigenen Rechtssatz zu § 232 Abs 4 selbst, und ihr Verfahren steht außerhalb dieses Pakets.
* RS0098923 (OGH, zu §§ 233 und 235): Es betrifft die sinngemäße Anwendung des § 292 letzter Satz auf gesetzwidrig verhängte Ordnungsstrafen; § 292 ist nicht Teil dieses Pakets, und der Rechtssatz sagt nur ‚sinngemäß‘.
* RS0098926 (OGH, zu § 233): Er besteht nur aus dem Satz ‚Zur Anwendung dieser Gesetzesstelle‘ ohne Inhalt.
* RS0098921 und RS0098952 (OGH, zu §§ 233 und 235): Sie betreffen die Anwendung der Ordnungsstrafen im Verfahren in Übertretungsfällen und vor den Bezirksgerichten über § 447 Abs 1 (Rechtssätze von 1965 und 1971, frühere Gliederung); § 447 ist nicht Teil dieses Pakets.
* RS0124163 (OGH, zu § 234): Es behandelt im Einzelfall die Verschleierung des Gesichts einer Angeklagten, die Verhältnismäßigkeit der sitzungspolizeilichen Maßnahme und Art 9 MRK; das ist eine Einzelfallbeurteilung ohne Rechenregel (der Rechtssatz sieht § 234 als Eingriffsermächtigung im Sinn des Art 9 Abs 2 MRK).
* RS0123008 (OGH, zu § 234): Es betrifft § 284 Abs 1 zweiter Satz (Rechtsmittelanmeldung bei Abwesenheit des Angeklagten bei der Urteilsverkündung infolge sitzungspolizeilicher Entfernung), also das Rechtsmittelverfahren.
* RS0059603 (OGH, zu § 235): Es nennt § 2 lit b StG (Strafgesetz, außer Kraft) und stammt aus dem Jahr 1973; ersetzt durch RS0059615, das gerechnet ist.
* RS0055226 (OGH, zu § 236): Es betrifft die disziplinäre Verantwortlichkeit des Rechtsanwalts, die unabhängig von der Ordnungsstrafgewalt des Vorsitzenden besteht (Disziplinarrecht der Rechtsanwälte, nicht Teil dieses Moduls).
* RS0098917 (OGH, zu §§ 236 und 237): als Teil der Sitzungspolizei in `sitzungspolizeiErstreckt` gerechnet.

## Spannungen

### Rechtssätze zur Nichtigkeit bei Abweisung der Wiedereinführung (§ 234): RS0098928 und RS0098949
**Art:** Einschränkung

**Wortlaut:** § 234 sagt nichts zur Nichtigkeit.

**Rechtsprechung:** OGH RS0098928 (`ECLI:AT:OGH0002:1979:RS0098928`), zuletzt 2018: »Eine Maßnahme nach § 234 StPO begründet keine Nichtigkeit nach Ziffer 3 des § 281 StPO, kann aber eine solche nach Ziffer 4 des § 281 StPO erfüllen, wenn der Verteidiger die Wiederzulassung beantragt hat.« und OGH RS0098949 (`ECLI:AT:OGH0002:1969:RS0098949`), 1969: »Nichtigkeit nach § 281 Z 4 StPO kann nicht geltend gemacht werden, wenn das Gericht den Antrag des Verteidigers abgewiesen hat, den nach § 234 StPO aus der Sitzung entfernten Angeklagten wieder zuzulassen (so schon RZ 1936,204).«

**Modell:** Beide Sichten stehen nebeneinander: Nach dem jüngeren Rechtssatz kann die Abweisung der Wiederzulassung die Nichtigkeit nach Z 4 begründen (das Modell rechnet ‚offen‘, denn ob die Voraussetzungen der Z 4 vorliegen, sagt der Rechtssatz nicht); nach dem älteren ist sie ausgeschlossen. Die Lesart ist Eingabe von `nichtigkeitNachEntfernung` (Voreinstellung ‚offen‘); ohne beantragte Wiederzulassung sagen beide Rechtssätze nichts.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mehrere Anklagepunkte‘ in § 232 Abs 4:** Das Modell liest ‚mehrere‘ als mindestens zwei (`abgesondertVerhandelnVerfuegbar`); bei einem oder keinem Anklagepunkt sagt der Text nichts.
* **‚Unerhebliche und offenbar nur auf eine Verzögerung des Verfahrens abzielende Beweisaufnahmen‘ in RS0098319:** Ob die Beweisaufnahme unerheblich **und** nur auf Verzögerung abzielend sein muss oder jede der beiden Arten genügt, sagt der Rechtssatz nicht; das Modell führt die Lesart als Eingabe (`beweisaufnahmeEntbehrlich`; bei offener Lesart ‚offen‘, soweit die Sichten verschieden ausgehen).
* **‚Bis zu 1 000 Euro‘, ‚bis zu acht Tagen‘ in § 233 Abs 3 Satz 3 und ‚bis zum Betrage von 1 000 Euro‘ in § 236 Abs 1:** Das sind Höchstmaße der Befugnis; ein höherer Betrag oder mehr als acht Tage sind von der Ermächtigung nicht gedeckt (‚ausgeschlossen‘), wie bei den Beugemitteln in `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen`. Satz 3 verlangt für die Ordnungsstrafe ‚Widersetzt sich jemand oder werden die Störungen wiederholt‘; die Freiheitsstrafe wird ‚wenn es aber zur Aufrechterhaltung der Ordnung unerläßlich ist‘ genannt: Ob die Unerlässlichkeit notwendig ist (so liest es das Wort ‚aber‘ nahe), sagt der Text nicht ausdrücklich; das Modell rechnet sie als hinreichende Bedingung (ohne Unerlässlichkeit: nicht geregelt).
* **RS0098931 (Ordnungsstrafen gegen den Angeklagten nur bei Beschimpfungen):** Der Rechtssatz spricht von Geld- und Arreststrafen und von der Rechtslage vor der Reform (die letzte Entscheidung stammt von 1994); § 233 Abs 3 Satz 3 nennt heute ‚die Widersetzlichen‘ allgemein und § 235 Satz 2 verweist für den Angeklagten auf §§ 233 Abs 3 und 234. Ob der Rechtssatz auf die geltende Fassung übertragbar ist, sagt er nicht; das Modell führt das als Lesart (`ordnungsstrafeBeiWiderstand`, Voreinstellung offen).
* **‚Ein solcher Vertreter‘ und der Bezug des Relativsatzes in § 236 Abs 1:** Es ist offen, ob ‚der nicht der Disziplinargewalt einer Standesbehörde unterliegt‘ nur den Vertreter (§ 73) oder auch den Verteidiger meint; das Modell führt die Lesart als Eingabe (`anwendungsbereichDes236`), weil Verteidiger, die Rechtsanwälte sind, der Disziplinargewalt einer Standesbehörde unterliegen und § 236a nur Vertreter nennt.
* **‚Nach Abmahnung‘ in § 236a:** Ob die Abmahnung notwendig ist oder nur der Regelfall, sagt der Text nicht; das Modell rechnet sie als Voraussetzung der Rechtsfolge, ohne Abmahnung sagt der Text nichts (`massnahmeBeiStandesvertreter`: nicht geregelt).
* **‚Soweit‘ in § 237 Abs 2 Satz 1:** Das Modell rechnet das Verbot der Ordnungsstrafe für das ganze Verhalten, wenn es den Tatbestand einer gerichtlich strafbaren Handlung erfüllt; die teilweise Erfüllung führt es nicht eigens.
* **RS0096559 und ‚Rechtsmittelausschluss des § 237 Abs 1‘:** Der Rechtssatz spricht von einem Rechtsmittelausschluss in § 237 Abs 1, den der geltende Wortlaut nicht enthält (er sagt nur ‚sofort zu vollstrecken‘); das Modell übernimmt aus dem Rechtssatz nur die Zuständigkeit des Schöffensenats (RS0096559 betrifft eine frühere Fassung hinsichtlich des Rechtsmittelausschlusses).

## Befunde

* **Leitung und Aufklärung (`leitung_beweis_beispiele_232`, `bruecke_vertagung_232`):** Erörterungen, die die Verhandlung ohne Nutzen verzögern, sind zu unterbinden; Beweisaufnahmen dürfen nur bei Unerheblichkeit oder Verzögerungsabsicht unterbleiben; die Vertagung braucht einen gesetzlichen Grund.
* **Ordnung (`ordnung_beispiele_233`, `ordnungsstrafe_nie_ueber_hoechstmass_233`):** Ermahnung und Entfernung von Zuhörern bei Störung, Ordnungsstrafen nur bis 1 000 Euro und acht Tage, nie gegen vorführende Beamte.
* **Entfernung des Angeklagten (`entfernung_beispiele_234`, `entfernung_ohne_verschulden_234`, `entfernung_ohne_ermahnung_ausgeschlossen_234`, `nichtigkeit_beispiele_234`):** Nur nach Ermahnung, Androhung und Fortsetzung des Benehmens, ohne Rücksicht auf Verschulden; Fortsetzung in Abwesenheit ohne Nichtigkeit.
* **Äußerungen und Vertreter (`aeusserung_beispiele_235`, `vertreter_beispiele_236`, `sanktion_hoechstmass_236`):** Das Schöffengericht entscheidet; der Vorsitzende allein kann nicht; Verweis oder Geldstrafe bis 1 000 Euro; Entziehung der Vertretungsbefugnis ein bis sechs Monate durch das Oberlandesgericht.
* **Vollstreckung (`vollstreckung_beispiele_237`):** Die Ordnungsbeschlüsse sind sofort zu vollstrecken; eine Ordnungsstrafe für ein strafbares Verhalten ist nicht zu verhängen, außer bei den genannten Umständen.

**Annahmen:** Alle Wertungen und Lesarten sind Eingaben; die Voreinstellung ist `offen`. Die Umstände des § 71 Abs 2 zweiter Satz und des § 92 Abs 1 zweiter Satz (§ 237 Abs 2 Satz 1) sind nicht gelesen und als Eingabe geführt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 109 Mutanten, 101 gültig, 95 getötet, 6 überlebt, 8 ungültig. Die 6 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` (in `eroerterungZuUnterbinden`, `beweisaufnahmeEntbehrlich`, `vertagungDarfStattfinden`, `sitzungsmassnahmeBerechtigt`, `unzulaessigeAeusserung`); sie sind gleichwertig. Nach dem ersten Lauf waren fünf echte Überlebende (`ordnungsstrafeBeiWiderstand` mit Freiheitsstrafe gegen den Angeklagten, `vorgehenNach235` für Privatankläger und Privatbeteiligte, drei vertauschte Argumente von `beideVoraussetzungen`, die nicht kommutativ ist) durch weitere Beispiele getötet. Die Sätze `entfernung_ohne_verschulden_234` und `vollstreckung_beispiele_237` sind Allsätze über Aufzählungen oder prüfen Definitionen, für die das Werkzeug keinen gültigen Mutanten bildet; sie sind nicht von Hand gegengeprüft. Nach dem Review sind drei Sätze gestrichen (`amtswegigeBeweisaufnahmeWieParagraph55`, `ordnung_bruecke_94`; dazu der Brückensatz im Modul `ZeugenvernehmungHauptverhandlung`), und `vorgehenNach235` (Haftungsbeteiligter, Sachverständiger) und `massnahmeBeiStandesvertreter` (Stelle der Abmahnung) haben Beispiele und brechende Mutanten.

## Nicht modelliert

* @nicht-modelliert p232/abs1: Die Leitung der Verhandlung ist dem Vorsitzenden zugewiesen (Zuständigkeitszuweisung ohne Voraussetzung, Zahl, Frist oder Ausnahme); die Folgen der Leitung stehen in den Absätzen 2 bis 4 und in den §§ 233 bis 238.
* @nicht-modelliert p232/abs3: Zuständigkeitszuweisung an den Vorsitzenden (er vernimmt und bestimmt die Reihenfolge der Wortmeldungen) ohne Voraussetzung, Zahl, Frist oder Ausnahme; die Befugnis anderer Mitglieder des Schöffengerichts und der Beteiligten, Fragen zu stellen, steht in § 249 Abs 1.
* @nicht-modelliert p233/abs1: Die Erhaltung von Ruhe, Ordnung und Anstand ist dem Vorsitzenden zugewiesen (Zuständigkeitszuweisung ohne Voraussetzung, Zahl, Frist oder Ausnahme); die Befugnisse stehen in Abs 3.
* @nicht-modelliert p237/abs2/satz2: Aufhebungsanmerkung (Abs 3 aufgehoben durch BGBl. I Nr. 93/2007) ohne Norminhalt.

Nicht gerechnet: die Strafbarkeit der Handlungen, auf die § 237 Abs 2 verweist (§§ 278 und 279), der Inhalt des § 71 Abs 2 zweiter Satz und des § 92 Abs 1 zweiter Satz, die Rechtsanwaltsdisziplin (RS0055226) und das Rechtsmittelverfahren gegen Ordnungsbeschlüsse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232, 233, 234, 235, 236, 236a, 237 StPO, OGH RS0124397, RS0125728, RS0098890, RS0098319, RS0074897, RS0096481, RS0098272, RS0059585, RS0098910, RS0098917, RS0098928, RS0131478, RS0098944, RS0098931, RS0098937, RS0098949, RS0096559, RS0098960, RS0059615, RS0098957, RS0097949, RS0097961, RS0097955, RS0097943, RS0132096, OLG Innsbruck RI0000122 | `leitung_beweis_beispiele_232`, `bruecke_vertagung_232`, `ordnung_beispiele_233`, `ordnungsstrafe_beispiele_233`, `ordnungsstrafe_nie_ueber_hoechstmass_233`, `entfernung_beispiele_234`, `entfernung_ohne_verschulden_234`, `entfernung_ohne_ermahnung_ausgeschlossen_234`, `nichtigkeit_beispiele_234`, `aeusserung_beispiele_235`, `vertreter_beispiele_236`, `sanktion_hoechstmass_236`, `vollstreckung_beispiele_237`

namespace AustrianLawLean.StPO.VerhandlungsleitungOrdnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle vertagungMoeglich Vertagungszweck)
open AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen (nachLesart)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 232: Leitung und Pflichten des Vorsitzenden -/

/-- Aus einem Ausgang die Wertung „der Grund liegt vor“: `besteht` ist `ja`, `offen` bleibt `offen`, sonst `nein`. -/
def grundVorliegt : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nein

/-- § 232 Abs 2 (zweiter Halbsatz): Der Vorsitzende hat dafür zu sorgen, dass Erörterungen unterbleiben, die die Hauptverhandlung ohne Nutzen für die Aufklärung der Sache verzögern würden. Die Pflicht besteht (`besteht`), wenn die Erörterung die Hauptverhandlung verzögern würde und ohne Nutzen für die Aufklärung ist (beides `ja`); fehlt eine der beiden Voraussetzungen, sagt der Text nichts (`nichtGeregelt`); ist eine offen und keine `nein`, bleibt es `offen`.
    * @key p232/abs2 -/
def eroerterungZuUnterbinden (verzoegertDieHauptverhandlung ohneNutzenFuerAufklaerung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und verzoegertDieHauptverhandlung ohneNutzenFuerAufklaerung)

/-- Rechtsprechung (RS0098319, RS0098272) zu § 232 Abs 2: Unerhebliche und offenbar nur auf eine Verzögerung des Verfahrens abzielende Beweisaufnahmen braucht das Gericht nicht durchzuführen (die Beweispräklusion wegen Verzögerungsabsicht gilt auch in der Hauptverhandlung): Die Beweisaufnahme darf unterbleiben (`besteht`), wenn nach der Lesart jede der beiden Arten genügt (Lesart `ja`: unerheblich oder nur auf Verzögerung abzielend) oder nach der anderen Lesart beides zusammentrifft (Lesart `nein`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`); bei offener Lesart `offen`, soweit die Sichten verschieden ausgehen.
    * Rechtsprechung zu § 232. -/
def beweisaufnahmeEntbehrlich (unerheblich nurAufVerzoegerungAbzielend jedeArtGenuegt : Wertung) : Ausgang :=
  nachLesart (vonWertungHinreichend (Wertung.oder unerheblich nurAufVerzoegerungAbzielend))
    (vonWertungHinreichend (Wertung.und unerheblich nurAufVerzoegerungAbzielend)) jedeArtGenuegt

/-- Rechtsprechung (RS0096481) zu § 232 Abs 2: Das Gericht ist nicht berechtigt, schon auf Grund einer vorzeitig gewonnenen Überzeugung das Beweisverfahren einzuschränken und angebotene, aber nicht durchgeführte Beweise vorgreifend auf ihren Beweiswert zu würdigen (`ausgeschlossen`); ohne vorzeitig gewonnene Überzeugung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 232. -/
def beweisverfahrenVorzeitigEinschraenken (aufGrundVorzeitigGewonnenerUeberzeugung : Bool) : Ausgang :=
  if aufGrundVorzeitigGewonnenerUeberzeugung then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0074897) zu § 232 Abs 2: Beweisaufnahmen auf breitester Grundlage sind stets dann notwendig und unverzichtbar, wenn es dem Angeklagten aus zwingenden Gründen verwehrt bleibt, einen Beweis vor dem erkennenden Gericht unmittelbar zu führen (hinreichende Bedingung: `ja` ist `besteht`, sonst sagt der Rechtssatz nichts).
    * Rechtsprechung zu § 232. -/
def breiteBeweisaufnahmeNotwendig (angeklagtemVerwehrtUnmittelbareBeweisfuehrung : Wertung) : Ausgang :=
  vonWertungHinreichend angeklagtemVerwehrtUnmittelbareBeweisfuehrung

/-- Rechtsprechung (RS0098890) zu § 232 Abs 2 (Brücke zu § 238): Wurde eine Frage trotz beantragten Senatsbeschlusses nicht zugelassen, so steht fest, dass die Formverletzung keinen nachteiligen Einfluss auf die Entscheidung haben konnte (§ 281 Abs 3), wenn der Vorsitzende berechtigterweise überflüssige und nur der Verfahrensverzögerung dienende Fragen hintangehalten hat (`besteht` heißt: es steht fest, dass kein nachteiliger Einfluss besteht); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 232. -/
def keinNachteiligerEinflussFeststeht (vorsitzenderHandelteBerechtigtGegenUeberfluessigeFragen : Wertung) : Ausgang :=
  vonWertungHinreichend vorsitzenderHandelteBerechtigtGegenUeberfluessigeFragen

/-- Rechtsprechung (RS0124397) zu § 232 Abs 2 mit § 226: Der Grundsatz der Kontinuität der Hauptverhandlung heißt, dass sie möglichst in einem Zug durchgeführt wird; nur aus den in §§ 273 bis 276 (in Verbindung mit § 226) genannten Gründen darf es zu einer Vertagung kommen. Notwendige Bedingung: Liegt keiner der Gründe vor (weder nach § 226 noch nach §§ 273 bis 276), ist die Vertagung `ausgeschlossen`; liegt einer vor, sagt der Rechtssatz allein nichts (`nichtGeregelt`); ist einer offen, bleibt es `offen`. Die Gründe des § 226 kommen aus `StPO.VorbereitungHauptverhandlung.vertagungMoeglich`.
    * Rechtsprechung zu § 232. -/
def vertagungDarfStattfinden (nach226 : Ausgang) (nach273Bis276 : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.oder (grundVorliegt nach226) nach273Bis276)

/-- § 232 Abs 4: Wenn mehrere Anklagepunkte vorliegen, kann der Vorsitzende verfügen, dass über jeden oder über einzelne davon abgesondert zu verhandeln sei (Ermächtigung: bei mindestens zwei Anklagepunkten `besteht` sie; bei weniger sagt der Text nichts: `nichtGeregelt`).
    * @key p232/abs4 -/
def abgesondertVerhandelnVerfuegbar (anzahlAnklagepunkte : Nat) : Ausgang :=
  if 2 ≤ anzahlAnklagepunkte then .besteht else .nichtGeregelt

/-! ## § 233: Ordnung im Gerichtssaal -/

/-- § 233 Abs 2: Vor Gericht ist jedermann ein Sitz zu gestatten (Pflicht, `besteht`, wenn die Person vor Gericht ist; sonst sagt der Text nichts).
    * @key p233/abs2 -/
def sitzZuGestatten (personVorGericht : Bool) : Ausgang :=
  if personVorGericht then .besteht else .nichtGeregelt

/-- Eine Äußerung der Zuhörer oder anderer Personen im Saal. -/
inductive Kundgebung where
  | beifall
  | missbilligung
  /-- Eine andere Störung der Sitzung. -/
  | andereStoerung
  deriving DecidableEq, Repr

/-- § 233 Abs 3 Satz 1: Zeichen des Beifalles oder der Missbilligung sind untersagt (`besteht`); für andere Störungen sagt Satz 1 nichts (`nichtGeregelt`; Satz 2 nennt sie für die Ermahnung).
    * @key p233/abs3/satz1 -/
def zeichenUntersagt : Kundgebung → Ausgang
  | .beifall | .missbilligung => .besteht
  | .andereStoerung => .nichtGeregelt

/-- Eine Maßnahme des Vorsitzenden nach § 233 Abs 3 Satz 2. -/
inductive Sitzungsmassnahme where
  | ermahnenZurOrdnung
  /-- Einzelne oder alle Zuhörer aus dem Sitzungssaal entfernen lassen. -/
  | zuhoererEntfernen
  deriving DecidableEq, Repr

/-- § 233 Abs 3 Satz 2: Der Vorsitzende ist berechtigt, Personen, die die Sitzung durch solche Zeichen oder auf eine andere Weise stören, zur Ordnung zu ermahnen und nötigenfalls einzelne oder alle Zuhörer aus dem Sitzungssaal entfernen zu lassen (Befugnis: Die Ermahnung ist bei einer Störung `besteht`; die Entfernung bei einer Störung, wenn sie nötig ist; sonst sagt der Text nichts).
    * @key p233/abs3/satz2 -/
def sitzungsmassnahmeBerechtigt (m : Sitzungsmassnahme) (stoertDieSitzung entfernungNoetig : Wertung) : Ausgang :=
  match m with
  | .ermahnenZurOrdnung => vonWertungHinreichend stoertDieSitzung
  | .zuhoererEntfernen => vonWertungHinreichend (Wertung.und stoertDieSitzung entfernungNoetig)

/-- Wo die Disziplinargewalt (Sitzungspolizei) wirkt. -/
inductive Ort where
  /-- Der Gerichtssaal oder Sitzungssaal. -/
  | gerichtssaalOderSitzungssaal
  /-- Der Ort der Amtshandlung außerhalb des Saals („an Ort und Stelle“). -/
  | ortUndStelleDerAmtshandlung
  /-- Ein Schriftsatz, der in der Hauptverhandlung weder vorgetragen noch verlesen wurde. -/
  | schriftsatzNichtVorgetragen
  /-- Ein Ort außerhalb der Amtshandlung. -/
  | andererOrt
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098910, RS0098917, RS0059585) zu § 233: Die Disziplinargewalt (Sitzungspolizei) des Vorsitzenden ist räumlich und zeitlich auf die gerichtliche Amtshandlung beschränkt: Sie erstreckt sich auf die Dauer der Hauptverhandlung und auf den Ort ihrer Vornahme (Gerichtssaal oder ‚an Ort und Stelle‘) (`besteht`); sie umfasst nicht die Ahndung ungebührlicher Ausdrucksweisen in Schriftsätzen, die in der Hauptverhandlung weder vorgetragen noch verlesen wurden (`ausgeschlossen`), und nicht Orte oder Zeiten außerhalb der Amtshandlung (`ausgeschlossen`).
    * Rechtsprechung zu § 233. -/
def sitzungspolizeiErstreckt (ort : Ort) (waehrendDerAmtshandlung : Bool) : Ausgang :=
  if !waehrendDerAmtshandlung then .ausgeschlossen
  else
    match ort with
    | .gerichtssaalOderSitzungssaal | .ortUndStelleDerAmtshandlung => .besteht
    | .schriftsatzNichtVorgetragen | .andererOrt => .ausgeschlossen

/-- Die Person, gegen die eine Ordnungsstrafe in Betracht kommt. -/
inductive Adressat where
  /-- Eine vorführende Person (Beamte der Polizei, Gendarmerie oder Justizwache) oder ein Beamter des polizeilichen Saalschutzes (RI0000122). -/
  | vorfuehrenderBeamterOderSaalschutz
  | angeklagter
  | sonstigePerson
  deriving DecidableEq, Repr

/-- Eine Ordnungsstrafe mit ihrem Ausmaß: Geldstrafe in Cent oder Freiheitsstrafe in Tagen. -/
inductive Ordnungsstrafe where
  | geldstrafeCent (cent : Nat)
  | freiheitsstrafeTage (tage : Nat)
  deriving DecidableEq, Repr

/-- § 233 Abs 3 Satz 3 mit RI0000122 und RS0098931: Widersetzt sich jemand oder werden die Störungen wiederholt, so kann der Vorsitzende über die Widersetzlichen eine Ordnungsstrafe bis zu 1 000 Euro, wenn es aber zur Aufrechterhaltung der Ordnung unerlässlich ist, eine Freiheitsstrafe bis zu acht Tagen verhängen.
    Eine Geldstrafe über 100 000 Cent und eine Freiheitsstrafe über acht Tage sind von der Ermächtigung nicht gedeckt (`ausgeschlossen`, ‚bis zu‘ ist eine Grenze). Vorführende Beamte und Saalschutz dürfen nicht mit Ordnungsstrafen belegt werden (RI0000122, `ausgeschlossen`). Sonst besteht die Befugnis (`besteht`) bei Widersetzen oder wiederholter Störung (die Geldstrafe) und, für die Freiheitsstrafe, wenn sie unerlässlich ist; ohne Widersetzen und ohne Wiederholung sagt der Text nichts (`nichtGeregelt`; hinreichende Bedingung), ebenso bei fehlender Unerlässlichkeit.
    Gegen den Angeklagten schränkt RS0098931 die Ordnungsstrafen auf den Fall ein, dass er Beschimpfungen oder offenbar unbegründete oder zur Sache nicht gehörige Beschuldigungen vorgebracht hat (‚nur dann‘, notwendige Bedingung); der Rechtssatz stammt aus der Zeit vor der Reform, ob er heute gilt, ist eine Lesart (Voreinstellung offen: bei verschiedenem Ausgang `offen`).
    * @key p233/abs3/satz3 -/
def ordnungsstrafeBeiWiderstand (s : Ordnungsstrafe) (a : Adressat) (widersetztOderStoerungWiederholt : Bool)
    (unerlaesslichZurAufrechterhaltungDerOrdnung aeusserungenNachParagraph235 rechtssatzGiltFuerGeltendeFassung : Wertung) : Ausgang :=
  let nachWortlaut : Ausgang :=
    match s with
    | .geldstrafeCent c =>
      if 100000 < c || a = .vorfuehrenderBeamterOderSaalschutz then .ausgeschlossen
      else if widersetztOderStoerungWiederholt then .besteht else .nichtGeregelt
    | .freiheitsstrafeTage t =>
      if 8 < t || a = .vorfuehrenderBeamterOderSaalschutz then .ausgeschlossen
      else if widersetztOderStoerungWiederholt then vonWertungHinreichend unerlaesslichZurAufrechterhaltungDerOrdnung else .nichtGeregelt
  match a with
  | .angeklagter =>
    let nachRechtssatz : Ausgang :=
      match vonWertungNotwendig aeusserungenNachParagraph235 with
      | .ausgeschlossen => .ausgeschlossen
      | .offen => if nachWortlaut = .ausgeschlossen then .ausgeschlossen else .offen
      | _ => nachWortlaut
    nachLesart nachRechtssatz nachWortlaut rechtssatzGiltFuerGeltendeFassung
  | _ => nachWortlaut

/-! ## § 234: Entfernung des Angeklagten -/

/-- Wer über eine Ordnungsmaßnahme entscheidet. -/
inductive Entscheidender where
  | vorsitzenderAllein
  | schoeffengericht
  deriving DecidableEq, Repr

/-- Die Umstände, unter denen der Angeklagte die Ordnung der Verhandlung stört. -/
structure Stoerung where
  /-- Ob der Angeklagte die Ordnung der Verhandlung durch ungeziemendes Benehmen stört (Wertung). -/
  ungeziemendesBenehmenStoertDieOrdnung : Wertung := .offen
  /-- Der Vorsitzende hat ihn ermahnt. -/
  ermahnt : Bool
  /-- Dem Angeklagten wurde angedroht, dass er aus der Sitzung entfernt werde. -/
  entfernungAngedroht : Bool
  /-- Der Angeklagte steht ungeachtet davon nicht von dem Benehmen ab. -/
  setztBenehmenFort : Bool
  /-- Das Benehmen war schuldhaft; unerheblich (RS0131478). -/
  schuldhaft : Bool
  deriving DecidableEq, Repr

/-- § 234 mit RS0098937, RS0131478 und RS0098931: Wenn der Angeklagte die Ordnung der Verhandlung durch ungeziemendes Benehmen stört und ungeachtet der Ermahnung des Vorsitzenden und der Androhung der Entfernung nicht davon absteht, so kann er durch Beschluss des Schöffengerichts auf einige Zeit oder für die ganze Dauer der Verhandlung entfernt werden.
    Ohne vorherige Ermahnung, Androhung der Entfernung und Fortsetzung des Benehmens ist die Entfernung ausgeschlossen (RS0098937: etwa nach einer vereinzelten Äußerung; `ausgeschlossen`); sonst besteht die Befugnis, wenn die Störung vorliegt (`besteht`; bei `nein` sagt der Text nichts: `nichtGeregelt`; `offen` bleibt `offen`). Schuldhaftes Handeln setzt die Entfernung nicht voraus (RS0131478): das Feld hat auf das Ergebnis keinen Einfluss (Satz `entfernung_ohne_verschulden_234`).
    * @key p234/t1 -/
def entfernungDesAngeklagten (s : Stoerung) : Ausgang :=
  if !(s.ermahnt && s.entfernungAngedroht && s.setztBenehmenFort) then .ausgeschlossen
  else vonWertungHinreichend s.ungeziemendesBenehmenStoertDieOrdnung

/-- § 234 (Zuständigkeit): Die Entfernung geschieht durch Beschluss des Schöffengerichts (`besteht`); ob der Vorsitzende allein entfernen könnte, sagt der Text nicht (`nichtGeregelt`).
    * @key p234/t1 -/
def entscheidungUeberEntfernung (e : Entscheidender) : Ausgang :=
  match e with
  | .schoeffengericht => .besteht
  | .vorsitzenderAllein => .nichtGeregelt

/-- § 234 (Rechtsfolgen): Nach dem Beschluss wird die Sitzung in Abwesenheit des Angeklagten fortgesetzt (`besteht`) und ihm das Urteil durch ein Mitglied des Schöffengerichts in Gegenwart des Schriftführers verkündet (`besteht`, wenn ein Mitglied in Gegenwart des Schriftführers verkündet); ohne beschlossene Entfernung oder bei anderer Verkündung sagt der Text nichts (`nichtGeregelt`).
    * @key p234/t1 -/
def urteilsverkuendungBeiEntfernung (entfernungBeschlossen verkuendetDurchMitglied schriftfuehrerGegenwaertig : Bool) : Ausgang :=
  if entfernungBeschlossen && verkuendetDurchMitglied && schriftfuehrerGegenwaertig then .besteht else .nichtGeregelt

/-- Ein Vorwurf einer Nichtigkeit im Zusammenhang mit der Entfernung des Angeklagten. -/
inductive Nichtigkeitsvorwurf where
  /-- Die Maßnahme nach § 234 als solche (Z 3 des § 281). -/
  | massnahmeAlsSolche
  /-- Die Fortsetzung der Verhandlung in Abwesenheit bis zum Schluss. -/
  | fortsetzungBisZumSchluss
  /-- Die Abweisung des Antrags des Verteidigers, den Angeklagten wieder zuzulassen (Z 4 des § 281). -/
  | abweisungDerWiederzulassung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098928, RS0098944, RS0098949) zu § 234: Die Maßnahme als solche begründet keine Nichtigkeit nach Z 3 (`ausgeschlossen`); die Verhandlung kann in Abwesenheit bis zum Schluss durchgeführt werden, ohne dass dies von Nichtigkeit bedroht wäre (`ausgeschlossen`). Die Abweisung der beantragten Wiederzulassung kann nach dem jüngeren Rechtssatz Nichtigkeit nach Z 4 begründen (`offen`, die Voraussetzungen der Z 4 sagt der Rechtssatz nicht), nach dem älteren nicht (`ausgeschlossen`); die Lesart ist Eingabe (`ja`: jüngerer Rechtssatz, `nein`: älterer; Voreinstellung `offen`). Ohne beantragte Wiederzulassung sagen beide nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 234. -/
def nichtigkeitNachEntfernung (v : Nichtigkeitsvorwurf) (verteidigerBeantragteWiederzulassung : Bool) (jungerRechtssatzMassgeblich : Wertung) : Ausgang :=
  match v with
  | .massnahmeAlsSolche | .fortsetzungBisZumSchluss => .ausgeschlossen
  | .abweisungDerWiederzulassung =>
    if verteidigerBeantragteWiederzulassung then nachLesart .offen .ausgeschlossen jungerRechtssatzMassgeblich else .nichtGeregelt

/-! ## § 235: Unzulässige Äußerungen -/

/-- § 235 Satz 1: Der Vorsitzende hat darüber zu wachen, dass gegen niemand Beschimpfungen oder offenbar ungegründete oder zur Sache nicht gehörige Beschuldigungen vorgebracht werden. Die Äußerungen, die Satz 2 meint, sind diese drei Arten: Die Wertung ist `ja`, wenn eine der drei vorliegt, `nein`, wenn keine vorliegt. Die Pflicht zu wachen hat keine eigene Rechtsfolge (Ordnungsvorschrift), sie ist daher nicht als Ergebnis gerechnet.
    * @key p235/t1/satz1 -/
def unzulaessigeAeusserung (beschimpfung offenbarUngegruendeteBeschuldigung beschuldigungOhneBezugZurSache : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder beschimpfung offenbarUngegruendeteBeschuldigung) beschuldigungOhneBezugZurSache

/-- Die Maßnahme, nach der das Schöffengericht bei unzulässigen Äußerungen vorgehen kann (§ 235 Satz 2: ‚gemäß §§ 233 Abs. 3 und 234‘). -/
inductive Vorgehen where
  | ordnungsstrafeNach233Abs3
  | entfernungNach234
  deriving DecidableEq, Repr

/-- Verknüpft eine Befugnis mit den Voraussetzungen einer verwiesenen Vorschrift: Gilt die erste (`besteht`), entscheidet die zweite; sonst bleibt die erste (`ausgeschlossen`, `nichtGeregelt`); ist die erste `offen`, bleibt es `offen`, außer die zweite ist `ausgeschlossen`. -/
def beideVoraussetzungen : Ausgang → Ausgang → Ausgang
  | .besteht, b => b
  | .ausgeschlossen, _ => .ausgeschlossen
  | .nichtGeregelt, _ => .nichtGeregelt
  | .offen, b => if b = .ausgeschlossen then .ausgeschlossen else .offen

/-- § 235 Satz 2: Haben sich Angeklagte, Privatankläger, Privatbeteiligte, Opfer, Haftungsbeteiligte, Zeugen oder Sachverständige solche Äußerungen erlaubt, so kann das Schöffengericht gegen sie gemäß §§ 233 Abs 3 und 234 vorgehen (Verweisnorm: die Voraussetzungen der verwiesenen Vorschrift gelten daneben, sie kommen als Eingabe hinzu). Die Befugnis besteht für diese Personen bei solchen Äußerungen (`ja`: `besteht`; `nein` und andere Personen, etwa Staatsanwaltschaft, Verteidiger und Vertreter: `nichtGeregelt`); die Entfernung nach § 234 betrifft nur den Angeklagten (für die anderen Personen sagt § 234 nichts: `nichtGeregelt`).
    * @key p235/t1/satz2 -/
def vorgehenNach235 (r : Rolle) (m : Vorgehen) (aeusserungErlaubt : Wertung) (voraussetzungenDerVerwiesenenVorschrift : Ausgang) : Ausgang :=
  let kreis : Bool :=
    r = .angeklagter || r = .privatanklaeger || r = .privatbeteiligter || r = .opfer || r = .haftungsbeteiligter || r = .zeuge || r = .sachverstaendiger
  let befugnis : Ausgang :=
    if !kreis then .nichtGeregelt
    else
      match m with
      | .ordnungsstrafeNach233Abs3 => vonWertungHinreichend aeusserungErlaubt
      | .entfernungNach234 => if r = .angeklagter then vonWertungHinreichend aeusserungErlaubt else .nichtGeregelt
  beideVoraussetzungen befugnis voraussetzungenDerVerwiesenenVorschrift

/-- Wer das Vorgehen beantragen kann (§ 235 Satz 2). -/
inductive Antragsteller where
  | betroffener
  | staatsanwaltschaft
  | vonAmtsWegen
  | andere
  deriving DecidableEq, Repr

/-- § 235 Satz 2: Das Vorgehen ist auf Antrag des Betroffenen oder der Staatsanwaltschaft oder von Amts wegen möglich (`besteht`); für Anträge anderer Personen sagt der Text nichts (`nichtGeregelt`).
    * @key p235/t1/satz2 -/
def antragBerechtigt : Antragsteller → Ausgang
  | .betroffener | .staatsanwaltschaft | .vonAmtsWegen => .besteht
  | .andere => .nichtGeregelt

/-- Rechtsprechung (RS0059615) zu § 235: Ein Ordnungsdelikt, das nach den Bestimmungen der StPO und des GOG der gerichtlichen Ahndung unterliegt, muss schuldhaft begangen werden (notwendige Bedingung: ohne Verschulden `ausgeschlossen`; mit Verschulden sagt der Rechtssatz allein nichts, `nichtGeregelt`). Für die Entfernung nach § 234 ist das Verschulden dagegen unerheblich (RS0131478, `entfernungDesAngeklagten`).
    * Rechtsprechung zu § 235. -/
def ordnungsdeliktSchuldhaft (schuldhaft : Bool) : Ausgang :=
  if schuldhaft then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0098960) zu § 235: Die Bestimmung ist gegenüber einem Zeugen, der beleidigende Äußerungen macht, nicht anwendbar, wenn er im Zeitpunkt der Äußerung als Zeuge bereits entlassen war (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 235. -/
def zeugeNachEntlassung (alsZeugeBereitsEntlassen : Bool) : Ausgang :=
  if alsZeugeBereitsEntlassen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098957) zu § 235: Durch eine Entscheidung wegen einer vom Angeklagten erhobenen offenbar unbegründeten Beschuldigung darf der Entscheidung in der Hauptsache nicht vorgegriffen werden; Einwände des leugnenden Angeklagten gegen einen belastenden Zeugen können daher keine Grundlage einer Ordnungsstrafe sein, wenn die Entscheidung der Hauptsache vorgriffe (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`; notwendige Bedingung).
    * Rechtsprechung zu § 235. -/
def beschuldigungAlsGrundlage (greiftDerEntscheidungInDerHauptsacheVor : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht greiftDerEntscheidungInDerHauptsacheVor)

/-- Rechtsprechung (RS0096559) zu § 235: Während der Hauptverhandlung kommt die Verhängung von Ordnungsstrafen dem Schöffensenat zu (`besteht`), nicht dem Vorsitzenden allein (`ausgeschlossen`); daran ändert nichts, dass die Schöffen am Beginn noch nicht beeidet waren. § 235 Satz 2 nennt ausdrücklich das Schöffengericht.
    * Rechtsprechung zu § 235. -/
def entscheidungUeberOrdnungsstrafe235 (e : Entscheidender) : Ausgang :=
  match e with
  | .schoeffengericht => .besteht
  | .vorsitzenderAllein => .ausgeschlossen

/-- § 235 Satz 3: Gegebenenfalls ist der Betroffene über seine Rechte zu belehren (Pflicht, `besteht`, wenn die Belehrung geboten ist; sonst sagt der Text nichts: `nichtGeregelt`).
    * @key p235/t1/satz3 -/
def belehrungUeberRechte (belehrungGeboten : Wertung) : Ausgang :=
  vonWertungHinreichend belehrungGeboten

/-! ## §§ 236 und 236a: Verteidiger und Vertreter -/

/-- Wer sich in der Hauptverhandlung ungebührlich verhält. -/
inductive Vertreterart where
  /-- Der Verteidiger (§ 48 Abs 1 Z 5). -/
  | verteidiger
  /-- Der Vertreter nach § 73. -/
  | vertreterNach73
  deriving DecidableEq, Repr

/-- § 236 Abs 1 (Anwendungsbereich): Verteidiger oder Vertreter, der nicht der Disziplinargewalt einer Standesbehörde unterliegt. Wer nicht der Disziplinargewalt unterliegt, fällt in beiden Fällen unter § 236 (`besteht`). Unterliegt ein Vertreter nach § 73 ihr, fällt er nicht unter § 236 (`ausgeschlossen`; § 236a regelt ihn). Unterliegt ein Verteidiger ihr, hängt es von der Lesart ab, ob der Relativsatz auch den Verteidiger meint (`ja`: ausgeschlossen; `nein`: `besteht`; offen: `offen`).
    * @key p236/abs1 -/
def anwendungsbereichDes236 (r : Vertreterart) (unterliegtDisziplinargewaltEinerStandesbehoerde : Bool) (relativsatzMeintAuchDenVerteidiger : Wertung) : Ausgang :=
  if !unterliegtDisziplinargewaltEinerStandesbehoerde then .besteht
  else
    match r with
    | .vertreterNach73 => .ausgeschlossen
    | .verteidiger => nachLesart .ausgeschlossen .besteht relativsatzMeintAuchDenVerteidiger

/-- Ein Verhalten eines Verteidigers in der Verhandlung (RS0097955). -/
inductive Verhalten where
  | fortgesetztesDazwischenreden
  | blossUnbefugteFragestellung
  | sonstigesVerhalten
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097955) zu § 236 Abs 1: Eine fortgesetzte Hinderung an der Vernehmung durch wiederholtes Dazwischenreden stellt eine Verletzung der dem Gericht gebührenden Achtung dar (`besteht`); eine bloß unbefugte, weil ohne Bewilligung vorgenommene Fragestellung ist noch keine solche Verletzung (`ausgeschlossen`); anderes sagt der Rechtssatz nicht (`nichtGeregelt`).
    * Rechtsprechung zu § 236. -/
def achtungsverletzungDurch : Verhalten → Ausgang
  | .fortgesetztesDazwischenreden => .besteht
  | .blossUnbefugteFragestellung => .ausgeschlossen
  | .sonstigesVerhalten => .nichtGeregelt

/-- Die Sanktion nach § 236 Abs 1. -/
inductive Sanktion where
  | verweis
  | geldstrafeCent (cent : Nat)
  deriving DecidableEq, Repr

/-- § 236 Abs 1: Macht sich ein Verteidiger oder Vertreter, der nicht der Disziplinargewalt einer Standesbehörde unterliegt, eines Verhaltens nach § 235 schuldig oder verletzt er die dem Gerichte gebührende Achtung, so kann er vom Schöffengericht mit einem Verweis oder einer Geldstrafe bis zum Betrage von 1 000 Euro belegt werden. Eine Geldstrafe über 100 000 Cent ist ausgeschlossen (Höchstmaß); sonst besteht die Befugnis bei einem Verhalten oder einer Achtungsverletzung (hinreichend) und im Anwendungsbereich des Abs 1 (Verweisnorm mit Eingabe); der Vorsitzende allein ist nicht genannt (`nichtGeregelt`).
    * @key p236/abs1 -/
def sanktionNach236Abs1 (s : Sanktion) (e : Entscheidender) (anwendungsbereich : Ausgang) (verhaltenNach235OderAchtungsverletzung : Wertung) : Ausgang :=
  let befugnis := beideVoraussetzungen (if e = .schoeffengericht then vonWertungHinreichend verhaltenNach235OderAchtungsverletzung else .nichtGeregelt) anwendungsbereich
  match s with
  | .geldstrafeCent c => if 100000 < c then .ausgeschlossen else befugnis
  | .verweis => befugnis

/-- Rechtsprechung (RS0097943) zu § 236 Abs 1: Die Beschränkung der Redezeit des Verteidigers im Schlussvortrag ohne die Voraussetzungen des § 236 Abs 1 ist gesetzwidrig (`ausgeschlossen`); liegen die Voraussetzungen vor, sagt der Rechtssatz nichts (`nichtGeregelt`); sind sie offen, bleibt es `offen`.
    * Rechtsprechung zu § 236. -/
def redezeitBeschraenkungZulaessig (voraussetzungenDes236Abs1 : Ausgang) : Ausgang :=
  match voraussetzungenDes236Abs1 with
  | .besteht => .nichtGeregelt
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .ausgeschlossen

/-- § 236 Abs 2 Satz 1: Setzt ein solcher Vertreter sein ungebührliches Benehmen fort, so kann ihm der Vorsitzende das Wort entziehen und den Beteiligten zur Wahl eines anderen Vertreters auffordern (Befugnis, `besteht`, bei fortgesetztem ungebührlichem Benehmen im Anwendungsbereich des § 236; sonst `nichtGeregelt`).
    * @key p236/abs2/satz1 -/
def wortentzugMoeglich (setztUngebuehrlichesBenehmenFort : Bool) (anwendungsbereich : Ausgang) : Ausgang :=
  beideVoraussetzungen (if setztUngebuehrlichesBenehmenFort then .besteht else .nichtGeregelt) anwendungsbereich

/-- Rechtsprechung (RS0097949) zu § 236 Abs 2 Satz 1 (zum Einzelrichter; für das Schöffengericht Analogie): Entzieht der Vorsitzende dem Verteidiger das Wort, so hat er unter einem (‚und‘ in Abs 2 erster Satz) den Beschuldigten zur Wahl eines anderen Verteidigers aufzufordern (`besteht`, wenn dem Verteidiger das Wort entzogen wurde; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 236. -/
def aufforderungBeiWortentzug (wortEntzogen : Bool) : Ausgang :=
  if wortEntzogen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0097949) zu § 236 Abs 2 Satz 1: Kann der Beschuldigte nicht sogleich einen anderen Verteidiger betrauen und verzichtet er im Fall nicht notwendiger Verteidigung nicht auf einen Verteidiger, ist die Hauptverhandlung zu vertagen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 236. -/
def vertagungNachAufforderung (kannSogleichAnderenVerteidigerBetrauen verzichtetBeiNichtNotwendigerVerteidigung : Bool) : Ausgang :=
  if !kannSogleichAnderenVerteidigerBetrauen && !verzichtetBeiNichtNotwendigerVerteidigung then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0097961) zu § 236 Abs 2: Mit der Aufforderung zur Wahl eines anderen Verteidigers ist der bisherige Verteidiger von der weiteren Ausübung der Verteidigung in diesem Verfahren ausgeschlossen; eines gesonderten Beschlusses auf Enthebung bedarf es nicht (nach der Aufforderung `ausgeschlossen`; ohne Aufforderung sagt der Rechtssatz nichts: `nichtGeregelt`).
    * Rechtsprechung zu § 236. -/
def enthebungsbeschlussErforderlich (aufforderungErgangen : Bool) : Ausgang :=
  if aufforderungErgangen then .ausgeschlossen else .nichtGeregelt

/-- § 236 Abs 2 Satz 2: Kommt der Angeklagte einer solchen Aufforderung nicht nach, so kann ihm auch von Amts wegen ein Verteidiger beigegeben werden: Die Befugnis besteht (`besteht`), wenn die Aufforderung nach Satz 1 ergangen ist (`aufforderungBeiWortentzug`) und der Angeklagte ihr nicht nachkommt (beides Eingaben); ist keine Aufforderung ergangen oder kommt er ihr nach, sagt der Satz nichts (`nichtGeregelt`).
    * @key p236/abs2/satz2 -/
def verteidigerVonAmtsWegenBeigeben (aufforderungErgangen angeklagterKommtAufforderungNach : Bool) : Ausgang :=
  if aufforderungErgangen && !angeklagterKommtAufforderungNach then .besteht else .nichtGeregelt

/-- § 236 Abs 3: Bei erschwerenden Umständen kann das Oberlandesgericht auf Antrag der Staatsanwaltschaft dem schuldigen Vertreter auch die Befugnis, als Vertreter in Strafsachen vor Gericht zu erscheinen, für die Dauer von einem bis zu sechs Monaten entziehen. Die Befugnis besteht (`besteht`) beim Oberlandesgericht auf Antrag der Staatsanwaltschaft bei erschwerenden Umständen für eine Dauer von einem bis zu sechs Monaten; eine kürzere oder längere Dauer ist ausgeschlossen (Grenzen); fehlt der Antrag oder entscheidet ein anderes Gericht, sagt der Text nichts (`nichtGeregelt`).
    * @key p236/abs3 -/
def entziehungDerVertretungsbefugnis (entscheidendeStufe : Gerichtsstufe) (antragDerStaatsanwaltschaft : Bool) (erschwerendeUmstaende : Wertung) (monate : Nat) : Ausgang :=
  if monate < 1 || 6 < monate then .ausgeschlossen
  else if entscheidendeStufe = .oberlandesgericht && antragDerStaatsanwaltschaft then vonWertungHinreichend erschwerendeUmstaende
  else .nichtGeregelt

/-- Die Befugnis zur Abmahnung (§ 236a) und wer sie hat (RS0132096): Sie kommt ausschließlich dem Vorsitzenden zu (`besteht`), nicht dem Schöffengericht (`ausgeschlossen`). -/
def abmahnungsbefugnis (e : Entscheidender) : Ausgang :=
  match e with
  | .vorsitzenderAllein => .besteht
  | .schoeffengericht => .ausgeschlossen

/-- § 236a: Macht sich ein Vertreter eines Beteiligten des Verfahrens, der der Disziplinargewalt einer Standesbehörde unterliegt, des im § 235 umschriebenen Verhaltens schuldig oder verletzt er die dem Gerichte gebührende Achtung, so kann der Vorsitzende nach Abmahnung die im § 236 Abs 2 vorgesehenen Maßnahmen treffen (Befugnis, `besteht`, bei einem solchen Verhalten, nach Abmahnung und für einen Vertreter, der der Disziplinargewalt unterliegt; sonst `nichtGeregelt`). Die Abmahnung selbst ist dem Vorsitzenden vorbehalten (RS0132096: ein Antrag auf Entscheidung durch das Schöffengericht, sie zurückzunehmen, ist nicht zulässig, `abmahnungsbefugnis`); das Modell zählt als Abmahnung nur eine solche, die die Stelle mit der Befugnis erteilt hat (die Abmahnung einer anderen Stelle erfüllt die Voraussetzung nicht: `nichtGeregelt`; der Rechtssatz sagt dazu nichts weiter, die Folgerung aus ‚ausschließlich‘ ist eine Lesart).
    * @key p236a/t1 -/
def massnahmeBeiStandesvertreter (unterliegtDisziplinargewaltEinerStandesbehoerde : Bool) (verhaltenNach235OderAchtungsverletzung : Wertung) (abgemahnt : Bool) (abmahnendeStelle : Entscheidender) : Ausgang :=
  if unterliegtDisziplinargewaltEinerStandesbehoerde && abgemahnt && abmahnungsbefugnis abmahnendeStelle = .besteht then vonWertungHinreichend verhaltenNach235OderAchtungsverletzung else .nichtGeregelt

/-! ## § 237: Vollstreckung und Ordnungsstrafen bei strafbarem Verhalten -/

/-- Die Grundlage eines Ordnungsbeschlusses. -/
inductive Ordnungsgrundlage where
  | paragraph233
  | paragraph234
  | paragraph235
  | paragraph236Abs1
  | paragraph236Abs2
  | paragraph236Abs3
  | paragraph236a
  deriving DecidableEq, Repr

/-- § 237 Abs 1: Die auf Grund der §§ 233 bis 235 und 236 Abs 1 und 2 ergehenden Beschlüsse sind sofort zu vollstrecken (`besteht`); für die Entziehung der Vertretungsbefugnis nach § 236 Abs 3 und für Maßnahmen nach § 236a sagt Abs 1 nichts (`nichtGeregelt`).
    * @key p237/abs1 -/
def sofortZuVollstrecken : Ordnungsgrundlage → Ausgang
  | .paragraph233 | .paragraph234 | .paragraph235 | .paragraph236Abs1 | .paragraph236Abs2 => .besteht
  | .paragraph236Abs3 | .paragraph236a => .nichtGeregelt

/-- § 237 Abs 2 Satz 1: Eine in den vorstehenden Bestimmungen vorgesehene Ordnungsstrafe ist nicht zu verhängen, soweit das Verhalten den Tatbestand einer gerichtlich strafbaren Handlung erfüllt, es sei denn, dass einer der in § 71 Abs 2 zweiter Satz oder § 92 Abs 1 zweiter Satz erwähnten Umstände eintritt. Erfüllt das Verhalten den Tatbestand (`ja`) und liegt kein solcher Umstand vor, ist die Ordnungsstrafe `ausgeschlossen`; liegt der Umstand vor, sagt der Satz nichts (`nichtGeregelt`); erfüllt das Verhalten den Tatbestand nicht, sagt er ebenfalls nichts (`nichtGeregelt`); offene Wertungen lassen es offen, soweit nicht eine feststehende Ausnahme es entscheidet.
    * @key p237/abs2/satz1 -/
def ordnungsstrafeNichtZuVerhaengen (verhaltenErfuelltStrafbareHandlung ausnahmeUmstandEingetreten : Wertung) : Ausgang :=
  match ausnahmeUmstandEingetreten, verhaltenErfuelltStrafbareHandlung with
  | .ja, _ => .nichtGeregelt
  | .nein, .ja => .ausgeschlossen
  | .nein, .nein => .nichtGeregelt
  | .offen, .nein => .nichtGeregelt
  | _, _ => .offen

/-! ## Beispiele -/

/-- Beispiele zu § 232: Pflicht zur Unterbindung nutzloser Erörterungen; Entbehrlichkeit der Beweisaufnahme nach beiden Lesarten; vorzeitige Würdigung; breite Beweisaufnahme; kein nachteiliger Einfluss; Vertagung nur aus gesetzlichen Gründen; abgesonderte Verhandlung ab zwei Anklagepunkten. -/
theorem leitung_beweis_beispiele_232 :
    eroerterungZuUnterbinden .ja .ja = .besteht ∧ eroerterungZuUnterbinden .ja .nein = .nichtGeregelt ∧ eroerterungZuUnterbinden .nein .ja = .nichtGeregelt ∧
    eroerterungZuUnterbinden .ja .offen = .offen ∧
    beweisaufnahmeEntbehrlich .ja .nein .ja = .besteht ∧ beweisaufnahmeEntbehrlich .ja .nein .nein = .nichtGeregelt ∧
    beweisaufnahmeEntbehrlich .ja .ja .nein = .besteht ∧ beweisaufnahmeEntbehrlich .ja .nein .offen = .offen ∧ beweisaufnahmeEntbehrlich .ja .ja .offen = .besteht ∧
    beweisaufnahmeEntbehrlich .nein .nein .ja = .nichtGeregelt ∧
    beweisverfahrenVorzeitigEinschraenken true = .ausgeschlossen ∧ beweisverfahrenVorzeitigEinschraenken false = .nichtGeregelt ∧
    breiteBeweisaufnahmeNotwendig .ja = .besteht ∧ breiteBeweisaufnahmeNotwendig .nein = .nichtGeregelt ∧ breiteBeweisaufnahmeNotwendig .offen = .offen ∧
    keinNachteiligerEinflussFeststeht .ja = .besteht ∧ keinNachteiligerEinflussFeststeht .nein = .nichtGeregelt ∧
    abgesondertVerhandelnVerfuegbar 2 = .besteht ∧ abgesondertVerhandelnVerfuegbar 1 = .nichtGeregelt ∧ abgesondertVerhandelnVerfuegbar 0 = .nichtGeregelt := by
  decide

/-- Brückensatz zu `StPO.VorbereitungHauptverhandlung.vertagungMoeglich` (§ 226) und RS0124397: Ohne Grund nach § 226 und ohne Grund nach §§ 273 bis 276 ist die Vertagung ausgeschlossen; mit einem Grund aus § 226 sagt der Rechtssatz allein nichts; die Vertagung zum Abwarten von Beweisergebnissen aus einem anderen Verfahren bleibt nach § 226 ausgeschlossen. -/
theorem bruecke_vertagung_232 :
    vertagungDarfStattfinden (vertagungMoeglich .sonstiger .nein .nein .nein .nein) .nein = .ausgeschlossen ∧
    vertagungDarfStattfinden (vertagungMoeglich .sonstiger .ja .nein .nein .nein) .nein = .nichtGeregelt ∧
    vertagungDarfStattfinden (vertagungMoeglich .sonstiger .nein .nein .nein .nein) .ja = .nichtGeregelt ∧
    vertagungDarfStattfinden (vertagungMoeglich .beweisergebnisAusAnderemVerfahrenAbwarten .ja .ja .ja .ja) .nein = .ausgeschlossen ∧
    vertagungDarfStattfinden (vertagungMoeglich .sonstiger .offen .nein .nein .nein) .nein = .offen := by
  decide

/-- Beispiele zu § 233: Sitz, Zeichen, Ermahnung und Entfernung, Reichweite der Sitzungspolizei. -/
theorem ordnung_beispiele_233 :
    sitzZuGestatten true = .besteht ∧ sitzZuGestatten false = .nichtGeregelt ∧
    zeichenUntersagt .beifall = .besteht ∧ zeichenUntersagt .missbilligung = .besteht ∧ zeichenUntersagt .andereStoerung = .nichtGeregelt ∧
    sitzungsmassnahmeBerechtigt .ermahnenZurOrdnung .ja .nein = .besteht ∧ sitzungsmassnahmeBerechtigt .zuhoererEntfernen .ja .nein = .nichtGeregelt ∧
    sitzungsmassnahmeBerechtigt .zuhoererEntfernen .ja .ja = .besteht ∧ sitzungsmassnahmeBerechtigt .zuhoererEntfernen .nein .ja = .nichtGeregelt ∧
    sitzungsmassnahmeBerechtigt .zuhoererEntfernen .ja .offen = .offen ∧
    sitzungspolizeiErstreckt .gerichtssaalOderSitzungssaal true = .besteht ∧ sitzungspolizeiErstreckt .ortUndStelleDerAmtshandlung true = .besteht ∧
    sitzungspolizeiErstreckt .schriftsatzNichtVorgetragen true = .ausgeschlossen ∧ sitzungspolizeiErstreckt .gerichtssaalOderSitzungssaal false = .ausgeschlossen := by
  decide

/-- Beispiele zu den Ordnungsstrafen (§ 233 Abs 3 Satz 3): genau 100 000 Cent und acht Tage sind möglich, ein Cent oder ein Tag mehr nicht; die Freiheitsstrafe braucht die Unerlässlichkeit; vorführende Beamte nie; gegen den Angeklagten bei Äußerungen nach § 235 (Lesart des Rechtssatzes RS0098931 offen). -/
theorem ordnungsstrafe_beispiele_233 :
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 100000) .sonstigePerson true .nein .nein .nein = .besteht ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 100001) .sonstigePerson true .ja .ja .ja = .ausgeschlossen ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 100000) .sonstigePerson false .nein .nein .nein = .nichtGeregelt ∧
    ordnungsstrafeBeiWiderstand (.freiheitsstrafeTage 8) .sonstigePerson true .ja .nein .nein = .besteht ∧
    ordnungsstrafeBeiWiderstand (.freiheitsstrafeTage 9) .sonstigePerson true .ja .nein .nein = .ausgeschlossen ∧
    ordnungsstrafeBeiWiderstand (.freiheitsstrafeTage 8) .sonstigePerson true .nein .nein .nein = .nichtGeregelt ∧
    ordnungsstrafeBeiWiderstand (.freiheitsstrafeTage 8) .angeklagter true .ja .ja .ja = .besteht ∧
    ordnungsstrafeBeiWiderstand (.freiheitsstrafeTage 8) .sonstigePerson true .offen .nein .nein = .offen ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1) .vorfuehrenderBeamterOderSaalschutz true .ja .ja .ja = .ausgeschlossen ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1000) .angeklagter true .nein .ja .ja = .besteht ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1000) .angeklagter true .nein .nein .ja = .ausgeschlossen ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1000) .angeklagter true .nein .nein .nein = .besteht ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1000) .angeklagter true .nein .nein .offen = .offen ∧
    ordnungsstrafeBeiWiderstand (.geldstrafeCent 1000) .angeklagter true .nein .offen .ja = .offen := by
  decide

/-- Allsatz zu § 233 Abs 3 Satz 3: Eine Geldstrafe über 1 000 Euro (100 000 Cent) ist für jede Person und unter allen Umständen ausgeschlossen. -/
theorem ordnungsstrafe_nie_ueber_hoechstmass_233 (c : Nat) (a : Adressat) (w : Bool) (u n r : Wertung) (h : 100000 < c) :
    ordnungsstrafeBeiWiderstand (.geldstrafeCent c) a w u n r = .ausgeschlossen := by
  cases a <;> cases r <;> cases n <;> simp [ordnungsstrafeBeiWiderstand, h, nachLesart, vonWertungNotwendig]

/-- Beispiele zu § 234: Entfernung nur nach Ermahnung, Androhung und Fortsetzung; Zuständigkeit; Urteilsverkündung. -/
theorem entfernung_beispiele_234 :
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .ja, ermahnt := true, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := true } = .besteht ∧
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .nein, ermahnt := true, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := true } = .nichtGeregelt ∧
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .offen, ermahnt := true, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := false } = .offen ∧
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .ja, ermahnt := false, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := true } = .ausgeschlossen ∧
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .ja, ermahnt := true, entfernungAngedroht := false, setztBenehmenFort := true, schuldhaft := true } = .ausgeschlossen ∧
    entfernungDesAngeklagten { ungeziemendesBenehmenStoertDieOrdnung := .ja, ermahnt := true, entfernungAngedroht := true, setztBenehmenFort := false, schuldhaft := true } = .ausgeschlossen ∧
    entscheidungUeberEntfernung .schoeffengericht = .besteht ∧ entscheidungUeberEntfernung .vorsitzenderAllein = .nichtGeregelt ∧
    urteilsverkuendungBeiEntfernung true true true = .besteht ∧ urteilsverkuendungBeiEntfernung true false true = .nichtGeregelt ∧
    urteilsverkuendungBeiEntfernung true true false = .nichtGeregelt ∧ urteilsverkuendungBeiEntfernung false true true = .nichtGeregelt := by
  decide

/-- Allsatz zu RS0131478: Das Verschulden ist für die Entfernung des Angeklagten unerheblich. -/
theorem entfernung_ohne_verschulden_234 (s : Stoerung) :
    entfernungDesAngeklagten { s with schuldhaft := true } = entfernungDesAngeklagten { s with schuldhaft := false } := by
  simp [entfernungDesAngeklagten]

/-- Allsatz zu RS0098937: Ohne Ermahnung, ohne Androhung oder ohne Fortsetzung des Benehmens ist die Entfernung ausgeschlossen, welche Wertung auch gilt. -/
theorem entfernung_ohne_ermahnung_ausgeschlossen_234 (s : Stoerung) (h : (s.ermahnt && s.entfernungAngedroht && s.setztBenehmenFort) = false) :
    entfernungDesAngeklagten s = .ausgeschlossen := by
  simp [entfernungDesAngeklagten, h]

/-- Beispiele zur Nichtigkeit nach der Entfernung (RS0098928, RS0098944, RS0098949) und die Lesarten bei abgewiesener Wiederzulassung. -/
theorem nichtigkeit_beispiele_234 :
    nichtigkeitNachEntfernung .massnahmeAlsSolche true .ja = .ausgeschlossen ∧ nichtigkeitNachEntfernung .fortsetzungBisZumSchluss false .offen = .ausgeschlossen ∧
    nichtigkeitNachEntfernung .abweisungDerWiederzulassung true .ja = .offen ∧ nichtigkeitNachEntfernung .abweisungDerWiederzulassung true .nein = .ausgeschlossen ∧
    nichtigkeitNachEntfernung .abweisungDerWiederzulassung true .offen = .offen ∧ nichtigkeitNachEntfernung .abweisungDerWiederzulassung false .ja = .nichtGeregelt := by
  decide

/-- Beispiele zu § 235: Äußerungen, Kreis der Personen, Maßnahmen, Antragsteller, Rechtssätze. -/
theorem aeusserung_beispiele_235 :
    unzulaessigeAeusserung .nein .nein .nein = .nein ∧ unzulaessigeAeusserung .nein .ja .nein = .ja ∧ unzulaessigeAeusserung .nein .nein .offen = .offen ∧
    vorgehenNach235 .verteidiger .ordnungsstrafeNach233Abs3 .ja .ausgeschlossen = .nichtGeregelt ∧ vorgehenNach235 .opfer .ordnungsstrafeNach233Abs3 .nein .offen = .nichtGeregelt ∧
    vorgehenNach235 .privatanklaeger .ordnungsstrafeNach233Abs3 .ja .besteht = .besteht ∧ vorgehenNach235 .privatbeteiligter .ordnungsstrafeNach233Abs3 .ja .besteht = .besteht ∧
    vorgehenNach235 .zeuge .ordnungsstrafeNach233Abs3 .ja .besteht = .besteht ∧ vorgehenNach235 .zeuge .entfernungNach234 .ja .besteht = .nichtGeregelt ∧
    vorgehenNach235 .angeklagter .entfernungNach234 .ja .besteht = .besteht ∧ vorgehenNach235 .verteidiger .ordnungsstrafeNach233Abs3 .ja .besteht = .nichtGeregelt ∧
    vorgehenNach235 .staatsanwaltschaft .ordnungsstrafeNach233Abs3 .ja .besteht = .nichtGeregelt ∧ vorgehenNach235 .opfer .ordnungsstrafeNach233Abs3 .nein .besteht = .nichtGeregelt ∧
    vorgehenNach235 .opfer .ordnungsstrafeNach233Abs3 .ja .ausgeschlossen = .ausgeschlossen ∧ vorgehenNach235 .opfer .ordnungsstrafeNach233Abs3 .offen .besteht = .offen ∧
    vorgehenNach235 .opfer .ordnungsstrafeNach233Abs3 .offen .ausgeschlossen = .ausgeschlossen ∧
    vorgehenNach235 .haftungsbeteiligter .ordnungsstrafeNach233Abs3 .ja .besteht = .besteht ∧ vorgehenNach235 .haftungsbeteiligter .ordnungsstrafeNach233Abs3 .nein .besteht = .nichtGeregelt ∧
    vorgehenNach235 .haftungsbeteiligter .entfernungNach234 .ja .besteht = .nichtGeregelt ∧
    vorgehenNach235 .sachverstaendiger .ordnungsstrafeNach233Abs3 .ja .besteht = .besteht ∧ vorgehenNach235 .sachverstaendiger .ordnungsstrafeNach233Abs3 .nein .besteht = .nichtGeregelt ∧
    vorgehenNach235 .sachverstaendiger .entfernungNach234 .ja .besteht = .nichtGeregelt ∧
    vorgehenNach235 .vertreterEinesBeteiligten .ordnungsstrafeNach233Abs3 .ja .besteht = .nichtGeregelt ∧
    antragBerechtigt .betroffener = .besteht ∧ antragBerechtigt .staatsanwaltschaft = .besteht ∧ antragBerechtigt .vonAmtsWegen = .besteht ∧ antragBerechtigt .andere = .nichtGeregelt ∧
    ordnungsdeliktSchuldhaft true = .nichtGeregelt ∧ ordnungsdeliktSchuldhaft false = .ausgeschlossen ∧
    zeugeNachEntlassung true = .ausgeschlossen ∧ zeugeNachEntlassung false = .nichtGeregelt ∧
    beschuldigungAlsGrundlage .ja = .ausgeschlossen ∧ beschuldigungAlsGrundlage .nein = .nichtGeregelt ∧ beschuldigungAlsGrundlage .offen = .offen ∧
    entscheidungUeberOrdnungsstrafe235 .schoeffengericht = .besteht ∧ entscheidungUeberOrdnungsstrafe235 .vorsitzenderAllein = .ausgeschlossen ∧
    belehrungUeberRechte .ja = .besteht ∧ belehrungUeberRechte .nein = .nichtGeregelt ∧ belehrungUeberRechte .offen = .offen := by
  decide

/-- Beispiele zu §§ 236 und 236a: Anwendungsbereich mit den Lesarten, Rechtssätze zum Verteidiger, Sanktionen, Wortentzug, Entziehung der Vertretungsbefugnis (ein und sechs Monate ja, null und sieben nein), Abmahnung. -/
theorem vertreter_beispiele_236 :
    anwendungsbereichDes236 .verteidiger false .offen = .besteht ∧ anwendungsbereichDes236 .vertreterNach73 false .offen = .besteht ∧
    anwendungsbereichDes236 .vertreterNach73 true .nein = .ausgeschlossen ∧ anwendungsbereichDes236 .verteidiger true .ja = .ausgeschlossen ∧
    anwendungsbereichDes236 .verteidiger true .nein = .besteht ∧ anwendungsbereichDes236 .verteidiger true .offen = .offen ∧
    achtungsverletzungDurch .fortgesetztesDazwischenreden = .besteht ∧ achtungsverletzungDurch .blossUnbefugteFragestellung = .ausgeschlossen ∧
    achtungsverletzungDurch .sonstigesVerhalten = .nichtGeregelt ∧
    sanktionNach236Abs1 .verweis .schoeffengericht .besteht .ja = .besteht ∧ sanktionNach236Abs1 .verweis .vorsitzenderAllein .besteht .ja = .nichtGeregelt ∧
    sanktionNach236Abs1 .verweis .schoeffengericht .ausgeschlossen .ja = .ausgeschlossen ∧ sanktionNach236Abs1 .verweis .vorsitzenderAllein .ausgeschlossen .ja = .nichtGeregelt ∧ sanktionNach236Abs1 (.geldstrafeCent 100000) .schoeffengericht .besteht .ja = .besteht ∧
    sanktionNach236Abs1 (.geldstrafeCent 100000) .schoeffengericht .besteht .nein = .nichtGeregelt ∧ sanktionNach236Abs1 (.geldstrafeCent 100000) .schoeffengericht .besteht .offen = .offen ∧
    redezeitBeschraenkungZulaessig .ausgeschlossen = .ausgeschlossen ∧ redezeitBeschraenkungZulaessig .besteht = .nichtGeregelt ∧ redezeitBeschraenkungZulaessig .offen = .offen ∧
    wortentzugMoeglich false .ausgeschlossen = .nichtGeregelt ∧ wortentzugMoeglich true .besteht = .besteht ∧ wortentzugMoeglich false .besteht = .nichtGeregelt ∧ wortentzugMoeglich true .ausgeschlossen = .ausgeschlossen ∧
    aufforderungBeiWortentzug true = .besteht ∧ aufforderungBeiWortentzug false = .nichtGeregelt ∧
    vertagungNachAufforderung false false = .besteht ∧ vertagungNachAufforderung false true = .nichtGeregelt ∧ vertagungNachAufforderung true false = .nichtGeregelt ∧
    enthebungsbeschlussErforderlich true = .ausgeschlossen ∧ enthebungsbeschlussErforderlich false = .nichtGeregelt ∧
    verteidigerVonAmtsWegenBeigeben true false = .besteht ∧ verteidigerVonAmtsWegenBeigeben true true = .nichtGeregelt ∧
    verteidigerVonAmtsWegenBeigeben false false = .nichtGeregelt ∧ verteidigerVonAmtsWegenBeigeben false true = .nichtGeregelt ∧
    entziehungDerVertretungsbefugnis .oberlandesgericht true .ja 1 = .besteht ∧ entziehungDerVertretungsbefugnis .oberlandesgericht true .ja 6 = .besteht ∧
    entziehungDerVertretungsbefugnis .oberlandesgericht true .ja 0 = .ausgeschlossen ∧ entziehungDerVertretungsbefugnis .oberlandesgericht true .ja 7 = .ausgeschlossen ∧
    entziehungDerVertretungsbefugnis .oberlandesgericht false .ja 3 = .nichtGeregelt ∧ entziehungDerVertretungsbefugnis .landesgericht true .ja 3 = .nichtGeregelt ∧
    entziehungDerVertretungsbefugnis .oberlandesgericht true .nein 3 = .nichtGeregelt ∧ entziehungDerVertretungsbefugnis .oberlandesgericht true .offen 3 = .offen ∧
    abmahnungsbefugnis .vorsitzenderAllein = .besteht ∧ abmahnungsbefugnis .schoeffengericht = .ausgeschlossen ∧
    massnahmeBeiStandesvertreter true .ja true .vorsitzenderAllein = .besteht ∧ massnahmeBeiStandesvertreter true .ja false .vorsitzenderAllein = .nichtGeregelt ∧
    massnahmeBeiStandesvertreter true .ja true .schoeffengericht = .nichtGeregelt ∧
    massnahmeBeiStandesvertreter false .ja true .vorsitzenderAllein = .nichtGeregelt ∧ massnahmeBeiStandesvertreter true .nein true .vorsitzenderAllein = .nichtGeregelt ∧
    massnahmeBeiStandesvertreter true .offen true .vorsitzenderAllein = .offen := by
  decide

/-- Allsatz zu § 236 Abs 1: Eine Geldstrafe über 1 000 Euro (100 000 Cent) ist unter allen Umständen ausgeschlossen. -/
theorem sanktion_hoechstmass_236 (c : Nat) (e : Entscheidender) (a : Ausgang) (w : Wertung) (h : 100000 < c) :
    sanktionNach236Abs1 (.geldstrafeCent c) e a w = .ausgeschlossen := by
  simp [sanktionNach236Abs1, h]

/-- Beispiele zu § 237: sofortige Vollstreckung und das Verbot der Ordnungsstrafe bei einem strafbaren Verhalten. -/
theorem vollstreckung_beispiele_237 :
    sofortZuVollstrecken .paragraph233 = .besteht ∧ sofortZuVollstrecken .paragraph234 = .besteht ∧ sofortZuVollstrecken .paragraph235 = .besteht ∧
    sofortZuVollstrecken .paragraph236Abs1 = .besteht ∧ sofortZuVollstrecken .paragraph236Abs2 = .besteht ∧
    sofortZuVollstrecken .paragraph236Abs3 = .nichtGeregelt ∧ sofortZuVollstrecken .paragraph236a = .nichtGeregelt ∧
    ordnungsstrafeNichtZuVerhaengen .ja .nein = .ausgeschlossen ∧ ordnungsstrafeNichtZuVerhaengen .ja .ja = .nichtGeregelt ∧
    ordnungsstrafeNichtZuVerhaengen .nein .nein = .nichtGeregelt ∧ ordnungsstrafeNichtZuVerhaengen .nein .ja = .nichtGeregelt ∧
    ordnungsstrafeNichtZuVerhaengen .offen .nein = .offen ∧ ordnungsstrafeNichtZuVerhaengen .ja .offen = .offen ∧
    ordnungsstrafeNichtZuVerhaengen .offen .ja = .nichtGeregelt ∧ ordnungsstrafeNichtZuVerhaengen .nein .offen = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerhandlungsleitungOrdnung
