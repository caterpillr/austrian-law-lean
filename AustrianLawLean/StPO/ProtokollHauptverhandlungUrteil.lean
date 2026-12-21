import AustrianLawLean.StPO.UrteilVerkuendungAusfertigung
import AustrianLawLean.StPO.Protokollierung

/-!
# Protokoll der Hauptverhandlung und Beratungsprotokoll (§§ 271, 271a, 272 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 271 (`NOR40106012`), § 271a (`NOR40093263`), § 272 (`NOR12030582`).

Das Modul rechnet, **was das Protokoll der Hauptverhandlung enthält und wie es geführt wird** (§ 271 Abs 1 bis 6: Angaben Z 1 bis 7, Wiedergabe von Aussagen, Feststellung einzelner Punkte, Zustellung), **wann ein Protokollvermerk an seine Stelle tritt** (§ 271 Abs 1a, § 271a Abs 3), **wie das Protokoll ergänzt oder berichtigt wird** (§ 271 Abs 7: Beschluss, Antragsfrist, neuerliche Zustellung), **wann technische Aufnahmen die Protokollführung stützen** (§ 271a Abs 1 und 2) und **dass über die Beratung ein abgesondertes Protokoll zu führen ist** (§ 272). Die Rechtsprechung gibt dem Modul die Rechenregeln für die Berichtigung (Relevanz, Zeitpunkt, Antragserfordernis), für den Protokollvermerk (rechtskräftige Erledigung der gesamten Anklage, Beschlussspruch) und für die Rechtsmittelerklärung nach der Verkündung.

Zitate:
* **§ 271 StPO:**
  * § 271 Abs 1 Satz 1: „Über die Hauptverhandlung ist bei sonstiger Nichtigkeit ein Protokoll aufzunehmen, für das – soweit im Folgenden nicht anderes bestimmt wird – § 96 Abs. 2 und 3 anzuwenden ist; es hat insbesondere zu enthalten:“
  * § 271 Abs 1 Z 1: „die Bezeichnung des Gerichts sowie Ort, Beginn und Ende der Hauptverhandlung,“
  * § 271 Abs 1 Z 2: „die Namen der Mitglieder des Schöffengerichts, der Beteiligten des Verfahrens und ihrer Vertreter und, wenn ein Schriftführer beigezogen wurde, dessen Namen,“
  * § 271 Abs 1 Z 3: „die Namen der beigezogenen Dolmetscher, der vernommenen Zeugen und Sachverständigen,“
  * § 271 Abs 1 Z 4: „alle wesentlichen Förmlichkeiten des Verfahrens,“
  * § 271 Abs 1 Z 5: „die Bezeichnung der verlesenen und vorgetragenen Schriftstücke (§ 252 Abs. 2a und 3),“
  * § 271 Abs 1 Z 6: „alle Anträge der Beteiligten des Verfahrens und die darüber getroffenen Entscheidungen,“
  * § 271 Abs 1 Z 7: „den Spruch des Urteils mit den in § 260 Abs. 1 Z 1 bis 3 bezeichneten Angaben.“
  * § 271 Abs 1 Schlussteil: „Den Beteiligten des Verfahrens steht es frei, die Feststellung einzelner Punkte im Protokoll zur Wahrung ihrer Rechte zu verlangen.“
  * § 271 Abs 1a: „Unter den Voraussetzungen des § 270 Abs. 4 kann das Verhandlungsprotokoll durch einen vom Vorsitzenden zu unterschreibenden Vermerk ersetzt werden, der lediglich die in Abs. 1 Z 1 bis 3 angeführten Angaben enthält.“
  * § 271 Abs 2 Satz 1: „Dem Schriftführer kann bei entsprechender Eignung die selbstständige Abfassung der Verhandlungsmitschrift und deren Übertragung überlassen werden, ansonsten nach Abs. 4 zweiter Satz vorzugehen ist.“
  * § 271 Abs 2 Satz 2: „Der Schriftführer darf sich zur Unterstützung eines technischen Hilfsmittels bedienen.“
  * § 271 Abs 3 Satz 1: „Die Antworten des Angeklagten (§ 245) und die Aussagen von Zeugen und Sachverständigen sind ihrem wesentlichen Inhalt nach zusammengefasst in das Protokoll aufzunehmen, soweit nicht deren wörtliche Wiedergabe für die Urteilsfällung erforderlich erscheint.“
  * § 271 Abs 3 Satz 2: „Werden Zeugen oder Sachverständige in der Hauptverhandlung nicht das erste Mal vernommen, so sind nur Abweichungen, Veränderungen oder Zusätze der bereits in den Akten enthaltenen Angaben in das Protokoll aufzunehmen.“
  * § 271 Abs 4 Satz 1: „Hat der Vorsitzende von der Beiziehung eines Schriftführers abgesehen, so sind die Angaben nach Abs. 1 Z 1 bis 3 in Vollschrift festzuhalten.“
  * § 271 Abs 4 Satz 2: „Im Übrigen sind die Angaben über Verlauf und Inhalt der Hauptverhandlung nach Abs. 1 Z 4 bis 7 und Abs. 3 vom Vorsitzenden oder einem von ihm beauftragten richterlichen Mitglied des Schöffengerichts für die Anwesenden hörbar zu diktieren.“
  * § 271 Abs 4 Satz 3: „Das Diktat ist unter Verwendung eines technischen Hilfsmittels aufzunehmen oder sofort zu übertragen.“
  * § 271 Abs 5: „Sachverständige haben auf Anordnung des Vorsitzenden Befund und Gutachten sowie deren Ergänzungen selbst auf die im Abs. 4 beschriebene Art zu diktieren.“
  * § 271 Abs 6 Satz 1: „Der Inhalt der Aufnahme oder der Mitschrift ist auf Verlangen eines Beteiligten des Verfahrens wiederzugeben.“
  * § 271 Abs 6 Satz 2: „Tonaufnahme und Verhandlungsmitschrift sind unverzüglich in Vollschrift zu übertragen.“
  * § 271 Abs 6 Satz 3: „Diese Übertragung sowie die bereits in Vollschrift aufgenommenen Angaben bilden das Verhandlungsprotokoll, das vom Vorsitzenden sowie, soweit ein solcher beigezogen wurde, vom Schriftführer zu unterschreiben ist.“
  * § 271 Abs 6 Satz 4: „Eine Ausfertigung des Protokolls ist den Beteiligten, soweit sie nicht darauf verzichtet haben, ehestmöglich, spätestens aber zugleich mit der Urteilsausfertigung zuzustellen.“
  * § 271 Abs 7 Satz 1: „Für die Berichtigung von Schreib- und Rechenfehlern im Verhandlungsprotokoll gilt § 270 Abs. 3 erster Satz sinngemäß.“
  * § 271 Abs 7 Satz 2: „Im Übrigen hat der Vorsitzende das Protokoll von Amts wegen oder auf Antrag einer zur Ergreifung von Berufung oder Nichtigkeitsbeschwerde berechtigten Partei nach Vornahme der erforderlichen Erhebungen durch Beschluss zu ergänzen oder zu berichtigen, soweit erhebliche Umstände oder Vorgänge im Protokoll der Hauptverhandlung zu Unrecht nicht erwähnt oder unrichtig wiedergegeben wurden.“
  * § 271 Abs 7 Satz 3: „Der Antrag ist spätestens mit Ablauf der für die Ausführung einer gegen das Urteil angemeldeten Nichtigkeitsbeschwerde oder Berufung offen stehenden Frist einzubringen, ansonsten als unzulässig zurückzuweisen.“
  * § 271 Abs 7 Satz 4: „Den Parteien ist Gelegenheit zur Stellungnahme zur in Aussicht genommenen oder begehrten Berichtigung oder Ergänzung und zu den Ergebnissen der gepflogenen Erhebungen binnen festzusetzender angemessener Frist einzuräumen.“
  * § 271 Abs 7 Satz 5: „§ 270 Abs. 3 zweiter bis vierter Satz gilt sinngemäß.“
  * § 271 Abs 7 Satz 6: „Wird eine Ergänzung oder Berichtigung des Verhandlungsprotokolls nach Zustellung der Abschrift des Urteils an den Beschwerdeführer vorgenommen, so löst erst die neuerliche Zustellung die Fristen zur Ausführung angemeldeter Rechtsmittel (§§ 285 und 294) aus.“
* **§ 271a StPO:**
  * § 271a Abs 1 Satz 1: „Wenn der Vorsitzende es für zweckmäßig erachtet, kann die Protokollführung nach Maßgabe der den Gerichten zur Verfügung stehenden Ausstattung durch die Verwendung technischer Einrichtungen zur Wort- oder Bildaufnahme unterstützt werden.“
  * § 271a Abs 1 Satz 2: „In diesem Fall ist der gesamte Verlauf der Hauptverhandlung unmittelbar aufzunehmen und dies allen Beteiligten zuvor bekannt zu machen.“
  * § 271a Abs 1 Satz 3: „Abgesehen von den in § 271 Abs. 1 Z 1 bis 3 erwähnten Angaben kann der Vorsitzende Verhandlungsmitschrift oder Diktat auf die Anordnung beschränken, welche Teile der Aufnahme in Schriftform zu übertragen sind.“
  * § 271a Abs 2 Satz 1: „Den Beteiligten des Verfahrens steht das Recht zu, die Wiedergabe der Aufnahme oder ihre Übersendung auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat zu verlangen.“
  * § 271a Abs 2 Satz 2: „Zu übertragen ist eine solche Aufnahme nur, wenn es der Vorsitzende für zweckmäßig erachtet oder ein Beteiligter ein besonderes rechtliches Interesse daran glaubhaft macht und die vom Vorsitzenden zu bestimmenden Kosten der Übertragung übernimmt; § 77 Abs. 1 und 3 ist anzuwenden.“
  * § 271a Abs 2 Satz 3: „Die Aufnahme ist als Beilage zum Akt zu nehmen.“
  * § 271a Abs 3 Satz 1: „Wurde der gesamte Verlauf der Hauptverhandlung nach Abs. 1 aufgenommen und verzichten die Beteiligten des Verfahrens auf ein Rechtsmittel oder melden sie innerhalb der hiefür offen stehenden Frist kein Rechtsmittel an, so kann das Verhandlungsprotokoll durch einen vom Vorsitzenden zu unterschreibenden Vermerk ersetzt werden, der lediglich die in § 271 Abs. 1 Z 1 bis 3 angeführten Angaben enthält.“
  * § 271a Abs 3 Satz 2: „Sofern sie ein rechtliches Interesse glaubhaft machen, können die Beteiligten des Verfahrens binnen vierzehn Tagen nach Verkündung des Urteils die Herstellung des Protokolls und die Zustellung einer Ausfertigung verlangen.“
* **§ 272 StPO:**
  * § 272: „Über die Beratungen und Abstimmungen während und am Schlusse der Hauptverhandlung ist in den Fällen, wo sich das Gericht zur Beschlußfassung in das Beratungszimmer zurückgezogen hat, ein abgesondertes Protokoll zu führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 271: 94 Treffer, 10 gelesen; § 271a: 2 Treffer, beide gelesen; § 272: 4 Treffer, alle gelesen; ferner RS0132085 (zu § 263 gefunden) und RS0125616 (zu § 268 gefunden). Nicht abgefragt: die übrigen 84 Treffer zu § 271, VwGH und VfGH.

* **OGH RS0121892** (`ECLI:AT:OGH0002:2007:RS0121892`, 11Os8/07x (11Os9/07v); 14Os159/08a (14Os160/08y); 15Os14/18z (15Os15/18x; 15Os16/18v); 11Os112/26v (11Os114/26p); 2026-11-17; zu § 271): »Eine amtswegige Protokollberichtigung ist gesetzlich zwar nicht befristet, muss aber sinnvollerweise noch vor Vorlage des Rechtsmittels an das Rechtsmittelgericht vorgenommen werden. Aber auch eine spätere - amtswegige - Protokollberichtigung ist bis zur Entscheidung des Rechtsmittelgerichts zulässig, somit jedenfalls dann, wenn das erkennende Gericht vom Gericht zweiter Instanz zur Klarstellung aufklärungsbedürftiger Umstände aufgefordert wurde. Die in § 270 Abs 3 StPO normierte Einschränkung (§ 260 Abs 1 Z 1 bis 3, Abs 2) gilt nicht für Protokollberichtigungen.«
  Gerechnet in `protokollberichtigungVonAmtsWegen` (amtswegige Berichtigung nicht befristet, sinnvollerweise vor Vorlage des Rechtsmittels, aber zulässig bis zur Entscheidung des Rechtsmittelgerichts; die Einschränkung des § 270 Abs 3 gilt nicht für Protokollberichtigungen).
* **OGH RS0120683** (`ECLI:AT:OGH0002:2005:RS0120683`, 14Os96/05g; 11Os54/07m (11Os55/07h); 12Os138/07x; 14Os26/08t (14Os27/08i); 13Os64/08y (13Os99/08w); 14Os159/08a (14Os160/08y); 14Os9/09v (14Os10/09s); 13Os67/09s (13Os96/09f); 12Os102/09f (12Os103/09b; 12Os108/09p); 14Os10/10t (14Os11/10i); 11Os75/10d (11Os109/10d); 14Os177/08y; 15Os76/10f (15Os77/10b); 12Os116/11t (12Os117/11i); 15Os100/11m (15Os105/11x); 15Os69/11b (15Os70/11z; 15Os78/11a); 15Bkd6/12 (15Bkd8/12); 14Os119/14b (14Os120/14z); 12Os141/14y (12Os142/14w); 11Os142/14p (11Os143/14k); 28Os15/14m; 11Os36/15a (11Os70/15a); 14Os63/15v (14Os64/15s); 13Os134/15b (13Os135/15z; 13Os136/15x); 14Os20/16x (14Os21/16v; 14Os22/16s); 13Os34/16y (13Os35/16w); 11Os25/17m (11Os26/17h); 15Os116/17y (15Os123/17b); 15Os131/17d (15Os132/17a); 14Os88/17y (14Os115/17v); 14Os5/18v (14Os8/18k); 13Os87/18w (13Os88/18); 12Os65/19d (12Os66/19a); 13Os7/20h (13Os8/20f); 12Os119/20x (12Os120/20v); 15Os112/20i (15Os113/20m); 24Ds1/22i; 12Os32/23g (12Os33/23d); 12Os65/23k; 14Os36/24m (14Os82/24a; 14Os83/24y); 14Os56/25d (14Os57/25a); 21Ds6/25g; 12Os56/26s (12Os57/26p); 2026-09-15; zu § 271): »Eine Protokollberichtigung ist nur insoweit erforderlich, als entscheidungswesentliche Tatsachen betroffen sind und insoweit fehlerhafte Protokollierung erweislich ist. Bei der Relevanzprüfung wird im Allgemeinen ein großzügiger Maßstab anzulegen und allen Umständen oder Vorgängen Erheblichkeit zuzubilligen sein, die in irgendeiner Form für die Lösung der angesprochenen Schuldfrage, insbesondere für das Vorliegen oder Nichtvorliegen einer entscheidenden Tatsache, von Bedeutung sein könnten. Wird hingegen der Protokollberichtigungsantrag mit einem Rechtsmittel gegen das bereits gefällte Urteil verbunden, so ist diese Relevanzprüfung auf der Grundlage der angefochtenen Entscheidung vorzunehmen, sodass im Hinblick auf die im Fall einer Berichtigung gebotene neuerliche Zustellung des Hauptverhandlungsprotokolls und der dann eingeräumten Möglichkeit, auf dieser veränderten Basis gemäß § 271 Abs 7 letzter Satz StPO ein neues Rechtsmittel auszuführen, nur jenen begehrten Protokolländerungen Bedeutung zukommt, welche für die prozessordnungsgemäße Ausführung des Rechtsmittels herangezogen werden können.«
  Gerechnet in `berichtigungVorzunehmen` (Protokollberichtigung nur insoweit erforderlich, als entscheidungswesentliche Tatsachen betroffen und die fehlerhafte Protokollierung erweislich ist; bei einem mit einem Rechtsmittel verbundenen Antrag nur die Änderungen, die für die Ausführung des Rechtsmittels herangezogen werden können).
* **OGH RS0130728** (`ECLI:AT:OGH0002:2016:RS0130728`, 15Os20/16d; 11Os40/18v; 13Os121/21z; 14Os47/23b; 15Os102/23y; 15Os123/23m; 11Os22/24f; 11Os19/24i; 15Os80/24i; 14Os37/25k; 12Os52/26b; 2026-09-15; zu § 271): »Der Inhalt einer Ton‑ und Bildaufnahme (hier: über die kontradiktorische Vernehmung der Zeugin) ist dem Obersten Gerichtshof nur insoweit zugänglich, als er im Hauptverhandlungsprotokoll, in einer schriftlichen Zusammenfassung nach § 97 Abs 2 StPO oder in einem Protokoll nach § 96 StPO Niederschlag findet. Es ist Sache der Beteiligten, hinsichtlich zuvor nicht protokollierter Details der technischen Aufnahme von ihrem Recht nach § 271 Abs 1 letzter Satz StPO Gebrauch zu machen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0129953** (`ECLI:AT:OGH0002:2015:RS0129953`, 15Os52/14g (15Os53/14d); 11Os106/15w (11Os107/15t; 11Os110/15h; 11Os121/15a); 15Os131/17d (15Os132/17a); 13Os37/26d; 2026-06-24; zu § 271): »Ein getrennt nach Verhandlungstagen in mehreren gesonderten ‑ vom Vorsitzenden (und Schriftführer) jeweils unterfertigten ‑ Schriftstücken verfasstes Hauptverhandlungsprotokoll ist als Einheit anzusehen. Fertig gestellt ist dieses erst mit der Unterschriftsleistung des Vorsitzenden unter dem letzten Teil. Erst danach kann ein Protokollberichtigungsverfahren iSd § 271 Abs 7 StPO Platz greifen; zuvor steht es den Beteiligten aber gemäß § 271 Abs 1 letzter Satz StPO frei, in der Hauptverhandlung die Feststellung einzelner Punkte im Protokoll zur Wahrung ihrer Rechte zu verlangen.«
  Gerechnet in `berichtigungsverfahrenMoeglich` (ein auf mehrere Verhandlungstage verteiltes Protokoll ist eine Einheit, fertig gestellt erst mit der Unterschrift unter dem letzten Teil; vorher nur Feststellungsverlangen nach Abs 1 letzter Satz).
* **OGH RS0110681** (`ECLI:AT:OGH0002:1998:RS0110681`, 14Os101/98; 15Os90/04; 11Os141/05b; 13Os93/06k; 15Os125/06f; 12Os129/06x; 12Os167/07m; 15Os187/08a; 12Os23/09p; 15Os4/11v; 15Os104/12a (15Os105/12y; 15Os106/12w); 15Os123/14y; 11Os103/15d; 11Os13/17x; 14Os27/16a (14Os124/16s); 11Os9/18k (11Os11/18d); 15Os4/18d; 15Os107/18a; 15Os136/23y; 15Os78/25x; 23Ds6/25x; 2026-04-29; zu § 271): »Die Formulierung im Hauptverhandlungsprotokoll: "Verlesen wird der wesentliche Akteninhalt" ist undeutlich und wird der Vorschrift zur Beurkundung aller wesentlichen Förmlichkeiten des Verfahrens (§ 271 Abs 1 StPO) nicht gerecht, weil daraus nicht zu ersehen ist, welche Aktenstücke verlesen worden sind und daher nicht beurteilt werden kann, inwieweit die Verlesungen zulässig (§ 252 Abs 1 Z 1 bis 4 StPO) oder geboten (§ 252 Abs 2 StPO) waren.«
  Gerechnet in `protokollinhaltUnvollstaendig` (die Formulierung ‚Verlesen wird der wesentliche Akteninhalt‘ genügt der Beurkundung der verlesenen Aktenstücke nicht).
* **OGH RS0126057** (`ECLI:AT:OGH0002:2010:RS0126057`, 14Os10/10t (14Os11/10i); 11Os75/10d (11Os109/10d); 15Os76/10f (15Os77/10b); 15Os100/11m (15Os105/11x); 12Os106/11x (12Os108/11s); 15Os69/11b (15Os70/11z; 15Os78/11a); 15Os170/11f (15Os171/11b); 13Os141/11a (13Os160/11w); 13Os107/12b (13Os108/12z); 15Bkd6/12 (15Bkd8/12); 15Os22/13v (15Os23/13s); 17Os4/13m (17Os5/13h); 11Os83/13k (11Os84/13g; 11Os99/13p); 15Os145/13g (15Os147/113d); 17Os40/14g (17Os41/14d); 14Os119/14b (14Os120/14z); 12Os141/14y (12Os142/14w); 11Os142/14p (11Os143/14k); 17Os53/14v (17Os54/14s); 15Os163/14f (15Os164/15b); 28Os15/14m; 11Os36/15a (11Os70/15a); 14Os63/15v (14Os64/15s); 12Os127/15s (12Os137/15m); 11Os6/16s; 13Os134/15b (13Os135/15z; 13Os136/15x); 11Os106/15w (11Os107/15t; 11Os110/15h; 11Os121/15a); 14Os20/16x (14Os21/16v; 14Os22/16s); 14Os29/16w (14Os42/16g); 13Os34/16y (13Os35/16w); 15Os83/16v (15Os84/16s); 14Os88/17y (14Os115/17v); 14Os5/18v (14Os8/18k); 14Os35/19g (14Os46/19z); 15Os118/19w (15Os119/19t); 30Ds6/19i (30Ds7/19m); 14Os103/20h (14Os107/20x); 13Os11/21y (13Os26/21d); 13Os121/20y (13Os122/20w); 12Os76/21z (12Os104/21t); 14Os22/22z (14Os23/22x); 11Os87/22m (11Os88/22h); 14Os111/22p (14Os113/22g); 24Ds1/22i; 15Os13/22h (15Os14/22f); 11Os78/23i (11Os79/23m; 11Os123/23g); 13Os115/23w (13Os116/23t); 15Os96/24t (15Os97/24i); 12Os50/25g (12Os75/25h); 15Os52/25y (15Os53/25w; 15Os54/25t); 14Os56/25d (14Os57/25a); 15Os9/26a (15Os12/26t); 2026-03-25; zu § 271): »Sinngemäße Geltung des zweiten und dritten Satzes von § 270 Abs 3 StPO bedeutet nichts anderes, als dass jede von der StPO für zulässig erklärte Anfechtung eines nach § 271 Abs 7 zweiter Satz StPO gefassten Beschlusses diesen inhaltlich außer Kraft setzt und über das in der Hauptverhandlung tatsächlich Vorgefallene das jeweils zur Entscheidung über die Urteilsanfechtung berufene Rechtsmittelgericht entscheidet.«
  Gerechnet in `beschlussWirkungslosDurchAnfechtung` (jede zulässige Anfechtung des Beschlusses nach Abs 7 zweiter Satz setzt ihn inhaltlich außer Kraft; das Rechtsmittelgericht entscheidet über das tatsächlich Vorgefallene).
* **OGH RS0123941** (`ECLI:AT:OGH0002:2008:RS0123941`, 13Os64/08y (13Os99/08w); 15Os142/13s (15Os143/13p); 14Os119/14b (14Os120/14z); 14Os63/15v (14Os64/15s); 13Os121/25f (13Os122/25b); 2026-01-07; zu § 271): »Umstände, die nicht von der amtswegigen Protokollierungspflicht nach § 271 Abs 1 Z 1 bis 7 und Abs 3 StPO umfasst sind, können nur dann Gegenstand eines Berichtigungsantrags sein, wenn diesbezüglich in der Hauptverhandlung ein entsprechender Protokollierungsantrag gestellt worden ist (WK-StPO § 271 Rz 44).«
  Gerechnet in `berichtigungsantragFuerUmstandZulaessig` (nicht von der amtswegigen Protokollierungspflicht umfasste Umstände nur bei Protokollierungsantrag in der Hauptverhandlung Gegenstand eines Berichtigungsantrags).
* **OGH RS0098016** (`ECLI:AT:OGH0002:1991:RS0098016`, 15Os68/91; 14Os100/04; 12Os143/04; 13Os136/18a; 13Os26/22f; 13Os38/23x; 13Os5/24w; 13Os1/25h; 14Os61/23m; 13Os77/25k; 2025-10-15; zu § 271): »Der Vortrag der Anklage und eine allfällige Gegenäußerung (§ 244 Abs 1 und 3 StPO) müssen im Hauptverhandlungsprotokoll ebensowenig wie die Schlußvorträge der Parteien (§ 255 StPO) im einzelnen festgehalten werden, weil sie keine Beweismittel darstellen (vgl § 271 Abs 3 StPO); es genügt insoweit die Beurkundung der Einhaltung der wesentlichen Förmlichkeiten (§ 271 Abs 1 StPO).«
  Gerechnet in `inhaltImProtokoll` (Vortrag der Anklage, Gegenäußerung und Schlussvorträge müssen nicht im Einzelnen festgehalten werden).
* **OGH RS0117026** (`ECLI:AT:OGH0002:2002:RS0117026`, 11Os58/02; 11Os73/08g; 13Os62/25d (13Os63/25a); 2025-09-24; zu § 271): »Eine Urteilszustellung vor Fertigstellung des Protokolls kann keine Urteilsnichtigkeit, sondern nur eine Änderung des Beginns der Rechtsmittelausführungsfrist bewirken.«
  Gerechnet in `nichtigkeitWegenZustellungVorFertigstellung` (Urteilszustellung vor Fertigstellung des Protokolls ist keine Urteilsnichtigkeit, ändert nur den Beginn der Ausführungsfrist).
* **OGH RS0098552** (`ECLI:AT:OGH0002:1995:RS0098552`, 14Os3/95 (14Os4/95); 13Os100/03; 11Os124/03; 15Os164/07t; 12Os90/08i (12Os110/08f); 12Os156/10y (12Os168/10g; 12Os169/10k; 12Os170/10g; 12Os171/10d; 12Os172/10a); 15Os39/11s (15Os40/11p); 11Os128/11z (11Os129/11x; 11Os130/11v; 11Os131/11s); 11Os105/14x (11Os106/14v; 11Os107/14s; 11Os108/14p; 11Os109/14k; 11Os110/14g; 11Os111/14d; 11Os112/14a; 11Os113/14y); 12Os9/15p; 11Os106/15w (11Os107/15t; 11Os110/15h; 11Os121/15a); 14Os86/18f (14Os87/18b; 14Os88/18z; 14Os89/18x); 11Os139/20f; 15Os85/21w (15Os86/21t; 15Os87/21i; 15Os88/21m); 15Os145/21v; 12Os108/22g (12Os109/22d; 12Os110/22a; 12Os111/22y); 14Os129/22k (14Os130/22g; 14Os131/22d; 14Os132/22a); 12Os108/23h; 12Os150/24m (12Os151/24h; 12Os152/24f; 12Os153/24b; 12Os154/24z; 12Os155/24x); 12Os71/25w; 14Os78/25i (14Os79/25m; 14Os80/25h); 2025-08-05; zu § 271): »Die im § 260 Abs 1 Z 1 bis 3 StPO angeführten Punkte eines Strafurteils sind zwar bei sonstiger Nichtigkeit zu verkünden, aber nicht unbedingt zu protokollieren. Die schriftliche Dokumentation des Urteilsinhalts ist vielmehr der Ausfertigung des Urteils vorbehalten (§ 270 StPO). Im Protokoll über die Hauptverhandlung genügt zur Beurkundung der Urteilsverkündung als einer "wesentlichen Förmlichkeit des Verfahrens" (§ 271 Abs 1 StPO) im allgemeinen die auch hier verwendete Formulierung, dass "der Vorsitzende das Urteil samt den wesentlichen Entscheidungsgründen verkündet" hat.«
  Gerechnet in `protokollinhaltUnvollstaendig` (zur Beurkundung der Urteilsverkündung genügt die Angabe, dass der Vorsitzende das Urteil samt den wesentlichen Entscheidungsgründen verkündet hat, siehe Spannungen).
* **OGH RS0125616** (`ECLI:AT:OGH0002:2010:RS0125616`, 13Os187/08m (13Os155/09g); 11Os75/10d (11Os109/10d); 12Os10/11d (12Os11/11a, 12Os12/11y); 15Os20/11x; 11Os139/12v (11Os140/12s, 11Os141/12p, 11Os142/12k); 14Os46/14t; 13Os34/16y (13Os35/16w); 14Os59/18k; 14Os117/20t; 15Os74/21b (15Os75/21z); 2021-09-15; zu § 268): »Die Anmeldung von Nichtigkeitsbeschwerde oder Berufung ist, selbst wenn sie unmittelbar nach der (noch zur Hauptverhandlung im weiteren Sinn zählenden - § 268 zweiter Satz StPO) Rechtsmittelbelehrung erfolgt, nicht mehr Gegenstand der mit dieser jedenfalls endenden Hauptverhandlung. Wird „im Zuge“ der Urteilsverkündung ein Rechtsmittel angemeldet, ist dieser Vorgang zwar zu protokollieren (§ 84 Abs 2 erster Satz StPO); dieser Protokollsinhalt gehört aber nicht zu dem „über die Hauptverhandlung“ aufzunehmenden Protokoll des § 271 StPO, hinsichtlich dessen die - solcherart als Ausnahme angelegte (mit BGBl I 2004/164 eingefügte) - Vorschrift des § 271 Abs 7 StPO beschlussförmige (§ 35 Abs 2 erster Fall StPO) und mit Beschwerde bekämpfbare Berichtigung kennt. Demnach sind innerhalb derselben Gerichtssitzung unmittelbar nach der Urteilsverkündung abgegebene Rechtsmittelerklärungen (auch der Staatsanwaltschaft nach §32 Abs 1 StAG) zwar - der Übersichtlichkeit halber im Anschluss an Urteilsspruch (§ 271 Abs 1 Z 7 StPO) und der „zugleich“ (§ 268 zweiter Satz StPO) erteilten Rechtsmittelbelehrung - zu protokollieren, jedoch nicht Gegenstand einer Beschlussfassung nach § 271 Abs 7 StPO. Ein gleichwohl unter Berufung auf diese Vorschrift ergangener Beschluss ist wirkungslos. Eine dagegen eingebrachte Beschwerde ist mangels des vom Gesetz geforderten Bezugspunkts dieses Rechtsmittels (nämlich eines Beschlusses nach § 35 Abs 2 erster Fall StPO) zurückzuweisen.«
  Gerechnet in `rechtsmittelerklaerungImProtokoll` (unmittelbar nach der Urteilsverkündung abgegebene Rechtsmittelerklärungen sind zu protokollieren, gehören aber nicht zum Protokoll nach § 271 und sind nicht Gegenstand eines Beschlusses nach Abs 7).
* **OGH RS0132085** (`ECLI:AT:OGH0002:2018:RS0132085`, 15Os50/18v (15Os51/18s, 15Os52/18p, 15Os53/18k, 15Os54/18g, 15Os55/18d, 15Os56/18a); 13Os72/21v; 2021-09-29; zu § 263): »Die Abfassung eines Protokollvermerks setzt die rechtskräftige Erledigung der gesamten Anklage mit Urteil voraus.«
  Gerechnet in `protokollvermerkMoeglich` (die Abfassung eines Protokollvermerks setzt die rechtskräftige Erledigung der gesamten Anklage mit Urteil voraus).
* **OGH RS0130529** (`ECLI:AT:OGH0002:2016:RS0130529`, 15Os136/15m (15Os137/15h, 15Os138/15f, 15Os139/15b); 2016-01-13; zu § 271a): »Soweit das Hauptverhandlungsprotokoll durch einen Protokollsvermerk ersetzt wird, hat dieser (neben den in § 271 Abs 1 Z 1 - 3 StPO angeführten Angaben) auch den Spruch (nicht aber die Begründung) eines nach § 494 Abs 1 StPO in der Hauptverhandlung (im weiteren Sinn) verkündeten rechtskräftigen Beschlusses zu enthalten.«
  Gerechnet in `vermerkEnthaelt` (der Vermerk enthält neben den Angaben nach § 271 Abs 1 Z 1 bis 3 den Spruch, nicht die Begründung, eines nach § 494 Abs 1 verkündeten rechtskräftigen Beschlusses, siehe Spannungen).
* **OLG Linz RL0000130** (`ECLI:AT:OLG0459:2013:RL0000130`, 9Bs380/12i; 2013-02-20; zu § 271a): »Wird das Verhandlungsprotokoll durch einen vom Vorsitzenden unterschriebenen Vermerk ersetzt, so können die Beteiligten des Verfahrens nur unter den Voraussetzungen des § 271a Abs 3 StPO die Herstellung des Protokolls und die Zustellung einer Ausfertigung verlangen. Wird jedoch der Protokollsvermerk nach § 271 Abs 1a StPO erstellt, haben die Beteiligten des Verfahrens mangels einer entsprechenden rechtlichen Grundlage in § 271 StPO keinen Anspruch auf die Herstellung des Protokolls und die Zustellung einer Ausfertigung . Mit Blick auf die ausdrückliche Änderung des § 271 Abs 6 StPO und die gleichzeitige Einführung der §§ 271a, 458 Abs 2 StPO durch die Strafprozessnovelle 2005, BGBl I 164/2004, sowie unter Berücksichtigung des Entfalls des § 458 Abs 2 StPO durch das Budgetbegleitgesetz 2009, BGBl I 152/2009, liegt auch keine planwidrige Lücke vor.«
  Gerechnet in `herstellungDesProtokollsVerlangbar` (bei einem Vermerk nach § 271 Abs 1a besteht kein Anspruch auf Herstellung des Protokolls; bei einem Vermerk nach § 271a Abs 3 nur unter dessen Voraussetzungen).
* **OGH RS0099071** (`ECLI:AT:OGH0002:1993:RS0099071`, 13Os110/93; 1993-07-14; zu § 272): »Die Beratung betreffende Vorgänge sind nicht Gegenstand der Protokollierung im Hauptverhandlungsprotokoll (vgl §§ 302 Abs 1, 271 Abs 1 StPO). Vielmehr ist über die Beratung und Abstimmungen während und am Schlusse der Hauptverhandlung in den Fällen, wo sich das Gericht zur Beschlußfassung in das Beratungszimmer zurückgezogen hat, ein abgesondertes Protokoll zu führen (§§ 302 Abs 1, 272 StPO).«
  Gerechnet in `beratungsvorgangProtokollieren` (die Beratung betreffende Vorgänge sind nicht Gegenstand des Hauptverhandlungsprotokolls, sondern eines abgesonderten Protokolls).
* **OGH RS0096773** (`ECLI:AT:OGH0002:1993:RS0096773`, 13Os110/93; 1Nd30/94; 1Ob151/01i; 13Os76/21g; 2021-09-29; zu § 272): »Das Beratungsprotokoll ist der Akteneinsicht durch die Prozeßparteien entzogen.«
  Gerechnet in `akteneinsichtInBeratungsprotokoll` (das Beratungsprotokoll ist der Akteneinsicht durch die Prozessparteien entzogen).
* **OGH RS0130724** (`ECLI:AT:OGH0002:2016:RS0130724`, 15Os182/15a (15Os15/16v); 2016-03-14; zu § 272): »Der Oberste Gerichtshof ist bei seiner Entscheidung über eine von der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes behauptete Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts an den Inhalt des Beratungsprotokolls nicht gebunden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0059425** (`ECLI:AT:OGH0002:1965:RS0059425`, 11Os250/65; 1965-12-16; zu § 272): »Ein Beratungsprotokoll über die vom Schwurgerichtshof gemeinsam mit den acht Geschworenen durchgeführte Beratung widerspricht dem Gesetz, wenn darin unter namentlicher Anführung von nur sechs Geschworenen festgehalten wird, der Ausspruch über die Strafe ergehe mehrstimmig.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0130728 (OGH, zu § 271): Der Rechtssatz sagt, dass der Inhalt einer Ton- und Bildaufnahme dem Obersten Gerichtshof nur zugänglich ist, soweit er im Protokoll, in einer Zusammenfassung nach § 97 Abs 2 oder einem Protokoll nach § 96 Niederschlag findet, und dass es Sache der Beteiligten ist, vom Recht nach Abs 1 letzter Satz Gebrauch zu machen; das ist ein Prüfungsmaßstab des Obersten Gerichtshofs ohne Eingabe, Zahl, Frist oder Ausnahme (siehe `StPO.Protokollierung`).
* RS0130724 (OGH, zu § 272): Der Rechtssatz sagt, dass der Oberste Gerichtshof bei der Prüfung einer behaupteten Abweichung des verkündeten Urteils von der Beschlussfassung an den Inhalt des Beratungsprotokolls nicht gebunden ist; das ist ein Prüfungsmaßstab des Obersten Gerichtshofs ohne Eingabe, Zahl, Frist oder Ausnahme.
* RS0059425 (OGH, zu § 272): Der Rechtssatz betrifft ein Beratungsprotokoll über eine Beratung des Schwurgerichtshofs mit acht Geschworenen aus dem Jahr 1965; das Schwurgericht gehört einer älteren Rechtslage an und wird in diesem Projekt nicht abgebildet.

## Spannungen

**Spannung: Protokollvermerk nach § 271 Abs 1a und § 271a Abs 3 (Gesetz, Rechtsprechung) – das Modell entscheidet nicht, die Lesart ist Eingabe:** Das Gesetz lässt den Vermerk „lediglich“ die in § 271 Abs 1 Z 1 bis 3 angeführten Angaben enthalten; das schließt den Spruch eines Beschlusses nach § 494 Abs 1 aus. RS0130529 (OGH) verlangt neben diesen Angaben auch den Spruch (nicht die Begründung) eines in der Hauptverhandlung verkündeten rechtskräftigen Beschlusses. Das ist ein Widerspruch zum Wortlaut, keine bloße Ergänzung. `vermerkEnthaelt` rechnet beide Sichten (Eingabe der Rechtsprechungslesart); bei offener Lesart ist das Ergebnis für den Beschlussspruch offen, soweit ein solcher Beschluss vorliegt.

**Spannung: Spruch des Urteils im Protokoll (§ 271 Abs 1 Z 7, RS0098552) – das Modell entscheidet nicht, die Lesart ist Eingabe:** Nach Z 7 hat das Protokoll den Spruch mit den Angaben nach § 260 Abs 1 Z 1 bis 3 zu enthalten; RS0098552 lässt im Allgemeinen die Beurkundung der Verkündung genügen. `protokollinhaltUnvollstaendig` rechnet beide Sichten (Eingabe der Rechtsprechungslesart); ist nur die Verkündung beurkundet und die Lesart offen, bleibt das Ergebnis offen. Die Entscheidung stammt aus 1995, wird aber bis 2025 wiederholt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Insbesondere zu enthalten‘ in § 271 Abs 1 Satz 1:** Die Aufzählung der Z 1 bis 7 ist nicht abschließend; sind alle sieben Angaben vorhanden, sagt der Satz nichts über die Vollständigkeit (`protokollinhaltUnvollstaendig`: `nichtGeregelt`), fehlt eine, ist das Protokoll unvollständig.
* **‚Soweit … erhebliche Umstände … zu Unrecht nicht erwähnt oder unrichtig wiedergegeben wurden‘ in § 271 Abs 7 Satz 2:** Das Modell nimmt die Erheblichkeit und die Unrichtigkeit als Wertungen (Eingabe) und rechnet nach RS0120683 die Entscheidungswesentlichkeit als Erheblichkeit.
* **‚Den Beteiligten des Verfahrens steht es frei, die Feststellung einzelner Punkte im Protokoll … zu verlangen‘ in § 271 Abs 1 Schlussteil:** Das Gesetz nennt keine Frist oder Rechtsfolge; das Modell rechnet nur, wer das Recht hat (`feststellungVerlangbar`).
* **‚Binnen vierzehn Tagen nach Verkündung‘ in § 271a Abs 3 Satz 2:** Das Modell rechnet die Frist als Tagesfrist (14 Tage) nach `Fristberechnung84`; der Tag der Verkündung zählt nicht mit.
* **‚Spätestens mit Ablauf der für die Ausführung … offen stehenden Frist‘ in § 271 Abs 7 Satz 3:** Das Ende der Ausführungsfrist (§§ 285, 294) ist Eingabe; die Berufungsfrist rechnet `Beendigung.ausfuehrungsfristEnde`.

## Befunde

* **Protokollinhalt (`inhalt_beispiele_271`):** Fehlt eine Angabe, ist das Protokoll unvollständig; sind alle vorhanden, bleibt die Vollständigkeit nicht geregelt (‚insbesondere‘); die Verkündung genügt statt des Spruchs nur nach der Rechtsprechung (Lesart); Aussagen werden zusammengefasst, bei Wiederholung nur Abweichungen, Schlussvorträge gar nicht im Einzelnen.
* **Vermerk (`vermerk_beispiele_271`):** Der Beschlussspruch gehört nach der Rechtsprechung zum Vermerk, nach dem Wortlaut nicht (Lesart, bei offener Lesart offen). Der Vermerk braucht Verzicht oder Nichtanmeldung, kein verhängtes Strafübel nach § 270 Abs 4 und die rechtskräftige Erledigung der gesamten Anklage; die Herstellung des Protokolls kann nur beim Vermerk nach § 271a Abs 3 binnen vierzehn Tagen verlangt werden.
* **Berichtigung (`berichtigung_beispiele_271`):** Der Antrag ist nur bis zum Ende der Ausführungsfrist zulässig; die amtswegige Berichtigung bleibt bis zur Entscheidung des Rechtsmittelgerichts zulässig, auch bei den Punkten, bei denen das Urteil nach der Verkündung nicht mehr geändert werden darf.
* **Aufnahme und Beratung (`fuehrung_beispiele_271`, `aufnahme_beispiele_271a`, `beratung_beispiele_272`):** Die Übertragung der Aufnahme setzt Zweckmäßigkeit oder Interesse und Kostenübernahme voraus; die Beratung hat ein eigenes Protokoll, das den Parteien nicht offensteht.
* **Hilfsmittel und Stellungnahme (`fuehrung_beispiele_271`):** Der Schriftführer darf technische Hilfsmittel nur verwenden, wenn ein Schriftführer beigezogen ist und das Hilfsmittel der Unterstützung dient; zur Berichtigung ist den Beteiligten Gelegenheit zur Stellungnahme innerhalb angemessener Frist einzuräumen, wenn eine Berichtigung in Aussicht genommen oder begehrt wird.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet nicht, wie ein Schriftführer geeignet ist; das ist Eingabe.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 86 Mutanten, 81 gültig, 79 getötet, 2 überlebt, 5 ungültig. Alle Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ, auch mit ‚offen‘); sie sind gleichwertig. Definitionen ohne gültigen Mutanten: `mitschriftDurchSchriftfuehrerMoeglich`, `berichtigungsverfahrenMoeglich`, `protokollberichtigungVonAmtsWegen`, `aufnahmeUnterstuetztProtokollfuehrung`.

## Nicht modelliert

Nichts: Alle Sätze des § 271, § 271a und § 272 sind gerechnet (die Stellen § 271 Abs 2 Satz 2 und Abs 7 Satz 4 seit dem Review).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 271, 271a, 272 StPO, OGH RS0121892, RS0120683, RS0129953, RS0110681, RS0126057, RS0123941, RS0098016, RS0117026, RS0098552, RS0125616, RS0132085, RS0130529, RS0099071, RS0096773, RL0000130 | `inhalt_beispiele_271`, `vermerk_beispiele_271`, `berichtigung_beispiele_271`, `fuehrung_beispiele_271`, `aufnahme_beispiele_271a`, `beratung_beispiele_272`

namespace AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Fristberechnung84 (tagesfristRechtzeitig)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 271 Abs 1: Pflicht, Angaben und Feststellungsverlangen -/

/-- § 271 Abs 1 Satz 1: Über die Hauptverhandlung ist bei sonstiger Nichtigkeit ein Protokoll aufzunehmen: Wurde kein Protokoll aufgenommen, besteht die Nichtigkeit (`besteht`); wurde eines aufgenommen, sagt der Satz zur Nichtigkeit nichts (`nichtGeregelt`).
    * @key p271/abs1/satz1 -/
def nichtigkeitWegenFehlendemProtokoll (protokollAufgenommen : Bool) : Ausgang :=
  if protokollAufgenommen then .nichtGeregelt else .besteht

/-- Rechtsprechung (RS0117026) zu § 271: Eine Urteilszustellung vor Fertigstellung des Protokolls kann keine Urteilsnichtigkeit bewirken (`ausgeschlossen`), sondern nur eine Änderung des Beginns der Rechtsmittelausführungsfrist; ohne diese Zustellung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 271. -/
def nichtigkeitWegenZustellungVorFertigstellung (urteilVorFertigstellungDesProtokollsZugestellt : Bool) : Ausgang :=
  if urteilVorFertigstellungDesProtokollsZugestellt then .ausgeschlossen else .nichtGeregelt

/-- Die Angaben des Protokolls nach Abs 1 Z 1 bis 7 sowie die Beurkundung der Verlesungen und der Verkündung. -/
structure Protokollangaben where
  /-- Z 1: Gericht, Ort, Beginn und Ende der Hauptverhandlung. -/
  gerichtOrtBeginnEnde : Bool
  /-- Z 2: Namen der Mitglieder, Beteiligten und Vertreter, gegebenenfalls des Schriftführers. -/
  namenDerBeteiligten : Bool
  /-- Z 3: Namen der Dolmetscher, Zeugen und Sachverständigen. -/
  namenVonDolmetschernZeugenSachverstaendigen : Bool
  /-- Z 4: alle wesentlichen Förmlichkeiten des Verfahrens. -/
  wesentlicheFoermlichkeiten : Bool
  /-- Z 5: die Bezeichnung der verlesenen und vorgetragenen Schriftstücke (RS0110681: im Einzelnen). -/
  verleseneSchriftstueckeEinzelnBezeichnet : Bool
  /-- Z 6: alle Anträge der Beteiligten und die darüber getroffenen Entscheidungen. -/
  antraegeUndEntscheidungen : Bool
  /-- Z 7: der Spruch des Urteils mit den Angaben nach § 260 Abs 1 Z 1 bis 3. -/
  urteilsspruchMitAngaben : Bool
  /-- RS0098552: Die Verkündung des Urteils samt den wesentlichen Entscheidungsgründen ist beurkundet. -/
  urteilsverkuendungBeurkundet : Bool
  deriving DecidableEq, Repr

/-- Wählt je nach Lesart (`ja`: erste, `nein`: zweite Sicht) das Ergebnis; ist die Lesart offen, bleibt es offen, soweit die beiden Sichten verschieden ausgehen. -/
def nachLesart (a b : Ausgang) : Wertung → Ausgang
  | .ja => a
  | .nein => b
  | .offen => if a = b then a else .offen

/-- § 271 Abs 1 Satz 1 und Z 1 bis 7 mit RS0110681 und RS0098552: Das Protokoll hat ‚insbesondere‘ die Angaben der Z 1 bis 7 zu enthalten. Fehlt eine der Angaben Z 1 bis 6, ist das Protokoll unvollständig (`besteht`; zu Z 5 genügt nicht die Formulierung ‚Verlesen wird der wesentliche Akteninhalt‘, die einzelnen Schriftstücke sind zu bezeichnen). Zu Z 7 gibt es zwei Sichten: Nach dem Wortlaut muss das Protokoll den Spruch des Urteils mit den Angaben nach § 260 Abs 1 Z 1 bis 3 enthalten; nach RS0098552 genügt im Allgemeinen die Beurkundung, dass der Vorsitzende das Urteil samt den wesentlichen Entscheidungsgründen verkündet hat. Welche Sicht gilt, ist die Eingabe der Rechtsprechungslesart (`ja`: Rechtsprechung; `offen`: beide rechnen, offen, soweit sie verschieden ausgehen, also wenn nur die Verkündung beurkundet ist). Sind alle Angaben vorhanden, bleibt die Vollständigkeit nicht geregelt (`nichtGeregelt`): ‚insbesondere‘ nennt eine nicht abschließende Liste, weitere Angaben können nötig sein. Keine Rechtsfolge im Text außer der Nichtigkeit nach Satz 1, siehe `nichtigkeitWegenFehlendemProtokoll`.
    * @key p271/abs1/z1
    * @key p271/abs1/z2
    * @key p271/abs1/z3
    * @key p271/abs1/z4
    * @key p271/abs1/z5
    * @key p271/abs1/z6
    * @key p271/abs1/z7 -/
def protokollinhaltUnvollstaendig (a : Protokollangaben) (rechtsprechungZuZ7Massgebend : Wertung) : Ausgang :=
  if !(a.gerichtOrtBeginnEnde && a.namenDerBeteiligten && a.namenVonDolmetschernZeugenSachverstaendigen && a.wesentlicheFoermlichkeiten
      && a.verleseneSchriftstueckeEinzelnBezeichnet && a.antraegeUndEntscheidungen) then .besteht
  else
    nachLesart (if a.urteilsspruchMitAngaben || a.urteilsverkuendungBeurkundet then .nichtGeregelt else .besteht)
      (if a.urteilsspruchMitAngaben then .nichtGeregelt else .besteht) rechtsprechungZuZ7Massgebend

/-- § 271 Abs 1 Schlussteil: Den Beteiligten des Verfahrens steht es frei, die Feststellung einzelner Punkte im Protokoll zur Wahrung ihrer Rechte zu verlangen (`besteht` für einen Beteiligten; sonst `nichtGeregelt`).
    * @key p271/abs1/s1 -/
def feststellungVerlangbar (beteiligterDesVerfahrens : Bool) : Ausgang :=
  if beteiligterDesVerfahrens then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0123941) zu § 271 Abs 1 und 7: Umstände, die nicht von der amtswegigen Protokollierungspflicht nach Abs 1 Z 1 bis 7 und Abs 3 umfasst sind, können nur dann Gegenstand eines Berichtigungsantrags sein, wenn in der Hauptverhandlung ein Protokollierungsantrag gestellt worden ist (notwendige Bedingung: ohne beides `ausgeschlossen`, sonst entscheidet der Satz allein nichts, `nichtGeregelt`).
    * Rechtsprechung zu § 271. -/
def berichtigungsantragFuerUmstandZulaessig (vonAmtswegigerPflichtUmfasst protokollierungsantragInDerHauptverhandlung : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.oder vonAmtswegigerPflichtUmfasst protokollierungsantragInDerHauptverhandlung)

/-- Die Gegenstände, deren Wiedergabe im Protokoll in Frage steht. -/
inductive Inhaltsart where
  /-- Die Antworten des Angeklagten (§ 245). -/
  | antwortDesAngeklagten
  /-- Die Aussage eines Zeugen. -/
  | aussageEinesZeugen
  /-- Die Aussage eines Sachverständigen. -/
  | aussageEinesSachverstaendigen
  /-- Der Vortrag der Anklage und eine Gegenäußerung (§ 244 Abs 1 und 3). -/
  | anklagevortragUndGegenaeusserung
  /-- Die Schlussvorträge der Parteien (§ 255). -/
  | schlussvortraege
  deriving DecidableEq, Repr

/-- Wie ein Inhalt im Protokoll festzuhalten ist. -/
inductive Wiedergabe where
  /-- Wörtlich wiederzugeben. -/
  | woertlich
  /-- Dem wesentlichen Inhalt nach zusammengefasst. -/
  | zusammengefasst
  /-- Nur die Abweichungen, Veränderungen oder Zusätze zu den Angaben im Akt. -/
  | nurAbweichungen
  /-- Nicht im Einzelnen festzuhalten, es genügt die Beurkundung der wesentlichen Förmlichkeiten. -/
  | nichtImEinzelnen
  /-- Noch offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 271 Abs 3 mit RS0098016: Die Antworten des Angeklagten und die Aussagen von Zeugen und Sachverständigen sind ihrem wesentlichen Inhalt nach zusammengefasst aufzunehmen, soweit nicht deren wörtliche Wiedergabe für die Urteilsfällung erforderlich erscheint (Satz 1; wörtlich bei `ja`, offen bei `offen`); werden Zeugen oder Sachverständige nicht das erste Mal vernommen, so sind nur Abweichungen, Veränderungen oder Zusätze der bereits in den Akten enthaltenen Angaben aufzunehmen (Satz 2; für Zeugen und Sachverständige, nicht für den Angeklagten). Der Vortrag der Anklage, die Gegenäußerung und die Schlussvorträge müssen nicht im Einzelnen festgehalten werden (RS0098016).
    * @key p271/abs3/satz1
    * @key p271/abs3/satz2
    * Rechtsprechung zu § 271. -/
def inhaltImProtokoll (a : Inhaltsart) (erstmalsVernommen : Bool) (woertlichFuerUrteilsfaellungErforderlich : Wertung) : Wiedergabe :=
  match a with
  | .anklagevortragUndGegenaeusserung | .schlussvortraege => .nichtImEinzelnen
  | .antwortDesAngeklagten => wiedergabeNachErforderlichkeit woertlichFuerUrteilsfaellungErforderlich
  | .aussageEinesZeugen | .aussageEinesSachverstaendigen =>
    if erstmalsVernommen then wiedergabeNachErforderlichkeit woertlichFuerUrteilsfaellungErforderlich else .nurAbweichungen
where
  wiedergabeNachErforderlichkeit : Wertung → Wiedergabe
    | .ja => .woertlich
    | .nein => .zusammengefasst
    | .offen => .offen

/-- Beispiele zu § 271 Abs 1 und 3: Fehlt eine Angabe, ist das Protokoll unvollständig, sind alle vorhanden, bleibt die Vollständigkeit nicht geregelt (die Verkündung ersetzt den Spruch nach der Rechtsprechung, nicht nach dem Wortlaut; die Aktenstücke sind einzeln zu bezeichnen); die Nichtigkeit droht nur ohne Protokoll; die Zustellung vor der Fertigstellung macht nicht nichtig; Aussagen werden zusammengefasst, bei Wiederholung nur Abweichungen. -/
theorem inhalt_beispiele_271 :
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, true, false⟩ .ja = .nichtGeregelt ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, true, false⟩ .nein = .nichtGeregelt ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, true⟩ .ja = .nichtGeregelt ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, true⟩ .nein = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, true⟩ .offen = .offen ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, true, true⟩ .offen = .nichtGeregelt ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, false⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, false⟩ .nein = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, true, false, false⟩ .offen = .besteht ∧
    protokollinhaltUnvollstaendig ⟨false, true, true, true, true, true, true, true⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, false, true, true, true, true, true, true⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, false, true, true, true, true, true⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, false, true, true, true, true⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, false, true, true, true⟩ .ja = .besteht ∧
    protokollinhaltUnvollstaendig ⟨true, true, true, true, true, false, true, true⟩ .ja = .besteht ∧
    nichtigkeitWegenFehlendemProtokoll false = .besteht ∧ nichtigkeitWegenFehlendemProtokoll true = .nichtGeregelt ∧
    nichtigkeitWegenZustellungVorFertigstellung true = .ausgeschlossen ∧ nichtigkeitWegenZustellungVorFertigstellung false = .nichtGeregelt ∧
    feststellungVerlangbar true = .besteht ∧ feststellungVerlangbar false = .nichtGeregelt ∧
    berichtigungsantragFuerUmstandZulaessig .nein .nein = .ausgeschlossen ∧ berichtigungsantragFuerUmstandZulaessig .ja .nein = .nichtGeregelt ∧
    berichtigungsantragFuerUmstandZulaessig .nein .ja = .nichtGeregelt ∧ berichtigungsantragFuerUmstandZulaessig .nein .offen = .offen ∧
    inhaltImProtokoll .antwortDesAngeklagten true .nein = .zusammengefasst ∧ inhaltImProtokoll .antwortDesAngeklagten false .nein = .zusammengefasst ∧
    inhaltImProtokoll .antwortDesAngeklagten true .ja = .woertlich ∧ inhaltImProtokoll .antwortDesAngeklagten true .offen = .offen ∧
    inhaltImProtokoll .aussageEinesZeugen true .nein = .zusammengefasst ∧ inhaltImProtokoll .aussageEinesZeugen true .ja = .woertlich ∧
    inhaltImProtokoll .aussageEinesZeugen false .ja = .nurAbweichungen ∧
    inhaltImProtokoll .aussageEinesSachverstaendigen false .nein = .nurAbweichungen ∧
    inhaltImProtokoll .aussageEinesSachverstaendigen true .nein = .zusammengefasst ∧
    inhaltImProtokoll .anklagevortragUndGegenaeusserung true .ja = .nichtImEinzelnen ∧ inhaltImProtokoll .schlussvortraege true .ja = .nichtImEinzelnen := by
  decide

/-! ## § 271 Abs 1a, § 271a Abs 3: Protokollvermerk -/

/-- Die beiden Vermerke, die das Verhandlungsprotokoll ersetzen können. -/
inductive Vermerkart where
  /-- Der Vermerk nach § 271 Abs 1a unter den Voraussetzungen des § 270 Abs 4. -/
  | nachParagraph271Abs1a
  /-- Der Vermerk nach § 271a Abs 3 bei aufgenommenem gesamtem Verlauf. -/
  | nachParagraph271aAbs3
  deriving DecidableEq, Repr

/-- § 271 Abs 1a und § 271a Abs 3 Satz 1 mit RS0132085: Das Verhandlungsprotokoll kann durch einen vom Vorsitzenden zu unterschreibenden Vermerk ersetzt werden, unter den Voraussetzungen des § 270 Abs 4 (die Eingabe gekuerzteAusfertigung rechnet `UrteilVerkuendungAusfertigung.gekuerzteAusfertigungMoeglich`) beziehungsweise, wenn der gesamte Verlauf aufgenommen wurde und alle Beteiligten auf ein Rechtsmittel verzichten oder keines anmelden. Die Abfassung setzt nach RS0132085 die rechtskräftige Erledigung der gesamten Anklage mit Urteil voraus (notwendige Bedingung: `nein` ergibt `ausgeschlossen`). ‚Kann ersetzt werden‘ ist eine hinreichende Bedingung: Sind die Voraussetzungen erfüllt, besteht die Möglichkeit (`besteht`); fehlt eine, ist sie nicht geregelt (`nichtGeregelt`) oder ausgeschlossen.
    * @key p271/abs1a
    * @key p271a/abs3/satz1
    * Rechtsprechung zu § 271. -/
def protokollvermerkMoeglich (art : Vermerkart) (gekuerzteAusfertigung : Ausgang) (gesamterVerlaufAufgenommen : Bool) (alleVerzichtenOderMeldenNichtAn gesamteAnklageRechtskraeftigErledigt : Wertung) : Ausgang :=
  match vonWertungNotwendig gesamteAnklageRechtskraeftigErledigt with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => match art with
    | .nachParagraph271Abs1a => gekuerzteAusfertigung
    | .nachParagraph271aAbs3 => if gesamterVerlaufAufgenommen then vonWertungHinreichend alleVerzichtenOderMeldenNichtAn else .nichtGeregelt

/-- Die Bestandteile eines Protokollvermerks. -/
inductive Vermerkbestandteil where
  /-- Die Angaben nach § 271 Abs 1 Z 1 bis 3. -/
  | angabenNachZ1bis3
  /-- Der Spruch eines nach § 494 Abs 1 in der Hauptverhandlung verkündeten rechtskräftigen Beschlusses. -/
  | spruchDesBeschlussesNachParagraph494Abs1
  /-- Die Begründung eines solchen Beschlusses. -/
  | begruendungDesBeschlusses
  deriving DecidableEq, Repr

/-- § 271 Abs 1a und § 271a Abs 3 mit RS0130529: Der Vermerk enthält die in § 271 Abs 1 Z 1 bis 3 angeführten Angaben (`besteht`); die Begründung eines Beschlusses nach § 494 Abs 1 gehört in beiden Sichten nicht dazu (`ausgeschlossen`). Für den Spruch eines in der Hauptverhandlung verkündeten rechtskräftigen Beschlusses nach § 494 Abs 1 gibt es zwei Sichten. Nach dem Wortlaut enthält der Vermerk ‚lediglich‘ die Angaben nach Z 1 bis 3, der Spruch gehört also nicht dazu (`ausgeschlossen`). Nach RS0130529 (OGH) hat der Vermerk neben den Angaben nach Z 1 bis 3 auch den Spruch zu enthalten (`besteht`). Welche Sicht gilt, ist die Eingabe der Rechtsprechungslesart (`ja`: Rechtsprechung; `offen`: beide rechnen, offen, soweit sie verschieden ausgehen); gibt es keinen solchen Beschluss, sagt keine Sicht etwas über den Spruch (`nichtGeregelt`). Siehe Spannungen.
    * @key p271/abs1a
    * Rechtsprechung zu § 271a. -/
def vermerkEnthaelt (b : Vermerkbestandteil) (beschlussNachParagraph494Abs1VerkuendetUndRechtskraeftig : Bool) (rechtsprechungMassgebend : Wertung) : Ausgang :=
  match b with
  | .angabenNachZ1bis3 => .besteht
  | .spruchDesBeschlussesNachParagraph494Abs1 =>
    if beschlussNachParagraph494Abs1VerkuendetUndRechtskraeftig then nachLesart .besteht .ausgeschlossen rechtsprechungMassgebend else .nichtGeregelt
  | .begruendungDesBeschlusses => .ausgeschlossen

/-- § 271a Abs 3 Satz 2 mit RL0000130 (OLG Linz): Sofern sie ein rechtliches Interesse glaubhaft machen, können die Beteiligten binnen vierzehn Tagen nach Verkündung des Urteils die Herstellung des Protokolls und die Zustellung einer Ausfertigung verlangen (hinreichende Bedingung für den Vermerk nach § 271a Abs 3: Interesse glaubhaft und Verlangen rechtzeitig, dann `besteht`, sonst `nichtGeregelt`). Beim Vermerk nach § 271 Abs 1a besteht mangels Rechtsgrundlage kein Anspruch (`ausgeschlossen`). Die Frist rechnet `Fristberechnung84.tagesfristRechtzeitig` (14 Tage ab der Verkündung).
    * @key p271a/abs3/satz2
    * Rechtsprechung zu § 271a. -/
def herstellungDesProtokollsVerlangbar (art : Vermerkart) (k : Fristkalender) (verkuendung verlangtAm : Tag) (rechtlichesInteresseGlaubhaft : Wertung) : Ausgang :=
  match art with
  | .nachParagraph271Abs1a => .ausgeschlossen
  | .nachParagraph271aAbs3 =>
    vonWertungHinreichend (Wertung.und rechtlichesInteresseGlaubhaft (Wertung.ofBool (tagesfristRechtzeitig k verkuendung 14 verlangtAm)))

/-- Beispiele zum Protokollvermerk: Ohne rechtskräftige Erledigung der gesamten Anklage ist der Vermerk ausgeschlossen; sonst entscheidet bei § 271 Abs 1a die gekürzte Ausfertigung (Brücke zu `UrteilVerkuendungAusfertigung.gekuerzteAusfertigungMoeglich`), bei § 271a Abs 3 die Aufnahme und der Verzicht; der Beschlussspruch gehört nach der Rechtsprechung dazu, nach dem Wortlaut nicht, die Begründung in keiner Sicht; die Herstellung ist nur beim Vermerk nach § 271a Abs 3 binnen vierzehn Tagen zu verlangen (Verkündung am 4. Dezember 2026: bis 18. Dezember). -/
theorem vermerk_beispiele_271 :
    protokollvermerkMoeglich .nachParagraph271Abs1a (UrteilVerkuendungAusfertigung.gekuerzteAusfertigungMoeglich .ja false false false) true .ja .ja = .besteht ∧
    protokollvermerkMoeglich .nachParagraph271Abs1a (UrteilVerkuendungAusfertigung.gekuerzteAusfertigungMoeglich .ja true false false) true .ja .ja = .ausgeschlossen ∧
    protokollvermerkMoeglich .nachParagraph271Abs1a (UrteilVerkuendungAusfertigung.gekuerzteAusfertigungMoeglich .ja false false false) true .ja .nein = .ausgeschlossen ∧
    protokollvermerkMoeglich .nachParagraph271Abs1a .besteht true .ja .offen = .offen ∧
    protokollvermerkMoeglich .nachParagraph271aAbs3 .nichtGeregelt true .ja .ja = .besteht ∧
    protokollvermerkMoeglich .nachParagraph271aAbs3 .nichtGeregelt true .nein .ja = .nichtGeregelt ∧
    protokollvermerkMoeglich .nachParagraph271aAbs3 .nichtGeregelt false .ja .ja = .nichtGeregelt ∧
    protokollvermerkMoeglich .nachParagraph271aAbs3 .besteht true .ja .nein = .ausgeschlossen ∧
    protokollvermerkMoeglich .nachParagraph271aAbs3 .besteht true .offen .ja = .offen ∧
    vermerkEnthaelt .angabenNachZ1bis3 false .nein = .besteht ∧ vermerkEnthaelt .spruchDesBeschlussesNachParagraph494Abs1 true .ja = .besteht ∧
    vermerkEnthaelt .spruchDesBeschlussesNachParagraph494Abs1 true .nein = .ausgeschlossen ∧ vermerkEnthaelt .spruchDesBeschlussesNachParagraph494Abs1 true .offen = .offen ∧
    vermerkEnthaelt .spruchDesBeschlussesNachParagraph494Abs1 false .offen = .nichtGeregelt ∧ vermerkEnthaelt .spruchDesBeschlussesNachParagraph494Abs1 false .ja = .nichtGeregelt ∧
    vermerkEnthaelt .begruendungDesBeschlusses true .ja = .ausgeschlossen ∧ vermerkEnthaelt .begruendungDesBeschlusses true .nein = .ausgeschlossen ∧
    herstellungDesProtokollsVerlangbar .nachParagraph271Abs1a (argKalender .offen) (tagNr 2026 12 4) (tagNr 2026 12 10) .ja = .ausgeschlossen ∧
    herstellungDesProtokollsVerlangbar .nachParagraph271aAbs3 (argKalender .offen) (tagNr 2026 12 4) (tagNr 2026 12 18) .ja = .besteht ∧
    herstellungDesProtokollsVerlangbar .nachParagraph271aAbs3 (argKalender .offen) (tagNr 2026 12 4) (tagNr 2026 12 21) .ja = .nichtGeregelt ∧
    herstellungDesProtokollsVerlangbar .nachParagraph271aAbs3 (argKalender .offen) (tagNr 2026 12 4) (tagNr 2026 12 10) .nein = .nichtGeregelt ∧
    herstellungDesProtokollsVerlangbar .nachParagraph271aAbs3 (argKalender .offen) (tagNr 2026 12 4) (tagNr 2026 12 10) .offen = .offen := by
  decide +kernel

/-! ## § 271 Abs 2 und 4 bis 6: Führung und Zustellung des Protokolls -/

/-- § 271 Abs 2 Satz 1: Dem Schriftführer kann bei entsprechender Eignung die selbstständige Abfassung der Verhandlungsmitschrift und deren Übertragung überlassen werden (hinreichende Bedingung: bei Eignung `besteht`, sonst `nichtGeregelt`, dann ist nach Abs 4 zweiter Satz zu verfahren; `offen` bleibt `offen`).
    * @key p271/abs2/satz1 -/
def mitschriftDurchSchriftfuehrerMoeglich (eignung : Wertung) : Ausgang := vonWertungHinreichend eignung

/-- § 271 Abs 2 Satz 2: Der Schriftführer darf sich zur Unterstützung eines technischen Hilfsmittels bedienen. Die Befugnis besteht (`besteht`), wenn ein Schriftführer beigezogen ist und das Hilfsmittel seiner Unterstützung dient (hinreichende Bedingung, ‚darf‘: eine Befugnis, keine Pflicht); ohne Schriftführer sagt der Satz nichts (`nichtGeregelt`); ob das Hilfsmittel unterstützt, ist eine Wertung (`offen` bleibt `offen`).
    * @key p271/abs2/satz2 -/
def hilfsmittelFuerSchriftfuehrerErlaubt (schriftfuehrerBeigezogen : Bool) (hilfsmittelDientDerUnterstuetzung : Wertung) : Ausgang :=
  if schriftfuehrerBeigezogen then vonWertungHinreichend hilfsmittelDientDerUnterstuetzung else .nichtGeregelt

/-- § 271 Abs 4 Satz 1: Hat der Vorsitzende von der Beiziehung eines Schriftführers abgesehen, so sind die Angaben nach Abs 1 Z 1 bis 3 in Vollschrift festzuhalten (`besteht`; mit Schriftführer `nichtGeregelt`).
    * @key p271/abs4/satz1 -/
def angabenInVollschriftFestzuhalten (schriftfuehrerBeigezogen : Bool) : Ausgang :=
  if schriftfuehrerBeigezogen then .nichtGeregelt else .besteht

/-- Wer die Angaben diktiert. -/
inductive Diktierender where
  | vorsitzender
  | beauftragtesRichterlichesMitglied
  | sachverstaendiger
  | andere
  deriving DecidableEq, Repr

/-- § 271 Abs 4 Satz 2 und Abs 5: Die Angaben über Verlauf und Inhalt der Hauptverhandlung nach Abs 1 Z 4 bis 7 und Abs 3 sind vom Vorsitzenden oder einem von ihm beauftragten richterlichen Mitglied für die Anwesenden hörbar zu diktieren; Sachverständige haben auf Anordnung des Vorsitzenden Befund und Gutachten selbst auf diese Art zu diktieren. Wer diktiert, ist zulässig (`besteht`), wenn es der Vorsitzende, das beauftragte richterliche Mitglied oder auf Anordnung der Sachverständige ist; andere sind nicht geregelt (`nichtGeregelt`).
    * @key p271/abs4/satz2
    * @key p271/abs5 -/
def diktatZulaessig (d : Diktierender) (sachverstaendigerAufAnordnungDesVorsitzenden : Bool) : Ausgang :=
  match d with
  | .vorsitzender | .beauftragtesRichterlichesMitglied => .besteht
  | .sachverstaendiger => if sachverstaendigerAufAnordnungDesVorsitzenden then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- § 271 Abs 6 Satz 4: Eine Ausfertigung des Protokolls ist den Beteiligten, soweit sie nicht darauf verzichtet haben, ehestmöglich, spätestens aber zugleich mit der Urteilsausfertigung zuzustellen (`besteht`; nach Verzicht `nichtGeregelt`).
    * @key p271/abs6/satz4 -/
def protokollausfertigungZuzustellen (beteiligterHatVerzichtet : Bool) : Ausgang :=
  if beteiligterHatVerzichtet then .nichtGeregelt else .besteht

/-- § 271 Abs 6 Satz 1: Der Inhalt der Aufnahme oder der Mitschrift ist auf Verlangen eines Beteiligten des Verfahrens wiederzugeben (`besteht`, wenn ein Beteiligter es verlangt; sonst `nichtGeregelt`).
    * @key p271/abs6/satz1 -/
def wiedergabeAufVerlangen (beteiligterVerlangtWiedergabe : Bool) : Ausgang :=
  if beteiligterVerlangtWiedergabe then .besteht else .nichtGeregelt

/-- Was an der Führung des Verhandlungsprotokolls nach Abs 4 und 6 fehlen kann. -/
inductive Fuehrungsmangel where
  /-- Das Diktat wurde weder mit technischem Hilfsmittel aufgenommen noch sofort übertragen (Abs 4 Satz 3). -/
  | diktatWederAufgenommenNochSofortUebertragen
  /-- Tonaufnahme und Verhandlungsmitschrift wurden nicht unverzüglich in Vollschrift übertragen (Abs 6 Satz 2). -/
  | nichtUnverzueglichInVollschriftUebertragen
  /-- Das Protokoll wurde nicht vom Vorsitzenden unterschrieben (Abs 6 Satz 3). -/
  | vorsitzenderHatNichtUnterschrieben
  /-- Das Protokoll wurde nicht vom beigezogenen Schriftführer unterschrieben (Abs 6 Satz 3). -/
  | schriftfuehrerHatNichtUnterschrieben
  deriving DecidableEq, Repr

/-- Die Angaben zur Führung des Protokolls. -/
structure Protokollfuehrung where
  /-- Das Diktat wurde unter Verwendung eines technischen Hilfsmittels aufgenommen. -/
  diktatMitHilfsmittelAufgenommen : Bool
  /-- Das Diktat wurde sofort übertragen. -/
  diktatSofortUebertragen : Bool
  /-- Tonaufnahme und Mitschrift wurden unverzüglich in Vollschrift übertragen. -/
  unverzueglichInVollschriftUebertragen : Bool
  /-- Der Vorsitzende hat das Protokoll unterschrieben. -/
  vorsitzenderHatUnterschrieben : Bool
  /-- Ein Schriftführer wurde beigezogen. -/
  schriftfuehrerBeigezogen : Bool
  /-- Der Schriftführer hat das Protokoll unterschrieben. -/
  schriftfuehrerHatUnterschrieben : Bool
  deriving DecidableEq, Repr

/-- § 271 Abs 4 Satz 3 und Abs 6 Satz 2 und 3: Die Mängel der Führung des Protokolls: Das Diktat ist unter Verwendung eines technischen Hilfsmittels aufzunehmen oder sofort zu übertragen; Tonaufnahme und Mitschrift sind unverzüglich in Vollschrift zu übertragen; das Verhandlungsprotokoll ist vom Vorsitzenden sowie, soweit ein solcher beigezogen wurde, vom Schriftführer zu unterschreiben. Eine Rechtsfolge nennt der Text nicht außer der Nichtigkeit nach Abs 1 Satz 1, siehe `nichtigkeitWegenFehlendemProtokoll`.
    * @key p271/abs4/satz3
    * @key p271/abs6/satz2
    * @key p271/abs6/satz3 -/
def fuehrungsMaengel (p : Protokollfuehrung) : List Fuehrungsmangel :=
  (if p.diktatMitHilfsmittelAufgenommen || p.diktatSofortUebertragen then [] else [.diktatWederAufgenommenNochSofortUebertragen])
  ++ (if p.unverzueglichInVollschriftUebertragen then [] else [.nichtUnverzueglichInVollschriftUebertragen])
  ++ (if p.vorsitzenderHatUnterschrieben then [] else [.vorsitzenderHatNichtUnterschrieben])
  ++ (if !p.schriftfuehrerBeigezogen || p.schriftfuehrerHatUnterschrieben then [] else [.schriftfuehrerHatNichtUnterschrieben])

/-- Beispiele zu § 271 Abs 2 bis 6: Mit Eignung darf der Schriftführer selbst abfassen, mit einem technischen Hilfsmittel unterstützt er sich; ohne Schriftführer sind die Angaben nach Z 1 bis 3 in Vollschrift festzuhalten; der Vorsitzende und das beauftragte Mitglied diktieren, der Sachverständige nur auf Anordnung; die Zustellung entfällt nach Verzicht. Für Kurzschrift und Tonaufnahme verweist § 96 Abs 5 Satz 3 auf Abs 6 (Brücke zu `Protokollierung.paragraph271Abs6AufProtokollAnzuwenden`). -/
theorem fuehrung_beispiele_271 :
    mitschriftDurchSchriftfuehrerMoeglich .ja = .besteht ∧ mitschriftDurchSchriftfuehrerMoeglich .nein = .nichtGeregelt ∧ mitschriftDurchSchriftfuehrerMoeglich .offen = .offen ∧
    hilfsmittelFuerSchriftfuehrerErlaubt true .ja = .besteht ∧ hilfsmittelFuerSchriftfuehrerErlaubt true .nein = .nichtGeregelt ∧
    hilfsmittelFuerSchriftfuehrerErlaubt true .offen = .offen ∧ hilfsmittelFuerSchriftfuehrerErlaubt false .ja = .nichtGeregelt ∧
    angabenInVollschriftFestzuhalten false = .besteht ∧ angabenInVollschriftFestzuhalten true = .nichtGeregelt ∧
    diktatZulaessig .vorsitzender false = .besteht ∧ diktatZulaessig .beauftragtesRichterlichesMitglied false = .besteht ∧
    diktatZulaessig .sachverstaendiger true = .besteht ∧ diktatZulaessig .sachverstaendiger false = .nichtGeregelt ∧ diktatZulaessig .andere true = .nichtGeregelt ∧
    protokollausfertigungZuzustellen false = .besteht ∧ protokollausfertigungZuzustellen true = .nichtGeregelt ∧
    Protokollierung.paragraph271Abs6AufProtokollAnzuwenden .tonaufnahme = .besteht ∧ Protokollierung.paragraph271Abs6AufProtokollAnzuwenden .vollschrift = .nichtGeregelt ∧
    wiedergabeAufVerlangen true = .besteht ∧ wiedergabeAufVerlangen false = .nichtGeregelt ∧
    fuehrungsMaengel ⟨true, false, true, true, false, false⟩ = [] ∧ fuehrungsMaengel ⟨false, true, true, true, true, true⟩ = [] ∧
    fuehrungsMaengel ⟨false, false, true, true, false, false⟩ = [.diktatWederAufgenommenNochSofortUebertragen] ∧
    fuehrungsMaengel ⟨true, false, false, true, false, false⟩ = [.nichtUnverzueglichInVollschriftUebertragen] ∧
    fuehrungsMaengel ⟨true, false, true, false, false, false⟩ = [.vorsitzenderHatNichtUnterschrieben] ∧
    fuehrungsMaengel ⟨true, false, true, true, true, false⟩ = [.schriftfuehrerHatNichtUnterschrieben] ∧
    fuehrungsMaengel ⟨false, false, false, false, true, false⟩ =
      [.diktatWederAufgenommenNochSofortUebertragen, .nichtUnverzueglichInVollschriftUebertragen, .vorsitzenderHatNichtUnterschrieben, .schriftfuehrerHatNichtUnterschrieben] := by
  decide

/-! ## § 271 Abs 7: Ergänzung und Berichtigung des Protokolls -/

/-- Rechtsprechung (RS0129953) zu § 271 Abs 7: Ein auf mehrere Verhandlungstage verteiltes Protokoll ist eine Einheit und erst mit der Unterschrift des Vorsitzenden unter dem letzten Teil fertig gestellt; erst danach kann ein Berichtigungsverfahren nach Abs 7 Platz greifen (notwendige Bedingung: vorher `ausgeschlossen`, nachher entscheidet der Satz allein nichts, `nichtGeregelt`); vorher steht den Beteiligten das Feststellungsverlangen nach Abs 1 letzter Satz frei (`feststellungVerlangbar`).
    * Rechtsprechung zu § 271. -/
def berichtigungsverfahrenMoeglich (protokollFertiggestelltMitUnterschriftUnterLetztemTeil : Wertung) : Ausgang :=
  vonWertungNotwendig protokollFertiggestelltMitUnterschriftUnterLetztemTeil

/-- § 271 Abs 7 Satz 1 mit § 270 Abs 3 Satz 1: Für die Berichtigung von Schreib- und Rechenfehlern im Verhandlungsprotokoll gilt § 270 Abs 3 erster Satz sinngemäß: Es gilt die Regel des § 270 Abs 3 Satz 1 (Brücke zu `UrteilVerkuendungAusfertigung.berichtigungDurchDenVorsitzenden`, mit der Lesart als Eingabe) für Schreib- und Rechenfehler.
    * @key p271/abs7/satz1 -/
def schreibUndRechenfehlerBerichtigen (art : UrteilVerkuendungAusfertigung.Fehlerart) (l : UrteilVerkuendungAusfertigung.Lesart) : Ausgang :=
  match art with
  | .schreibfehler | .rechenfehler => UrteilVerkuendungAusfertigung.berichtigungDurchDenVorsitzenden art false l
  | _ => .nichtGeregelt

/-- § 271 Abs 7 Satz 2 mit RS0120683: Im Übrigen hat der Vorsitzende das Protokoll von Amts wegen oder auf Antrag einer zur Ergreifung von Berufung oder Nichtigkeitsbeschwerde berechtigten Partei nach Vornahme der erforderlichen Erhebungen durch Beschluss zu ergänzen oder zu berichtigen, soweit erhebliche Umstände oder Vorgänge im Protokoll zu Unrecht nicht erwähnt oder unrichtig wiedergegeben wurden. Hinreichend sind die Erheblichkeit (nach der Rechtsprechung: entscheidungswesentliche Tatsachen, großzügig) und die erweisliche Unrichtigkeit (`besteht`); fehlt eine, ist es nicht geregelt (`nichtGeregelt`), fehlt die Erheblichkeit nach der Rechtsprechung, ist die Berichtigung nicht erforderlich (`ausgeschlossen`, ‚nur insoweit‘). Bei einem mit einem Rechtsmittel verbundenen Antrag zählen nur Änderungen, die für die Ausführung des Rechtsmittels herangezogen werden können (notwendige Bedingung fuerRechtsmittelausfuehrungBedeutsam; ohne Verbindung mit einem Rechtsmittel `ja`).
    * @key p271/abs7/satz2
    * Rechtsprechung zu § 271. -/
def berichtigungVorzunehmen (entscheidungswesentlich erweislichUnrichtigOderUnvollstaendig fuerRechtsmittelausfuehrungBedeutsam : Wertung) : Ausgang :=
  match vonWertungNotwendig (Wertung.und entscheidungswesentlich fuerRechtsmittelausfuehrungBedeutsam) with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => vonWertungHinreichend erweislichUnrichtigOderUnvollstaendig

/-- Wann die amtswegige Berichtigung vorgenommen wird. -/
inductive Berichtigungszeitpunkt where
  /-- Vor der Vorlage des Rechtsmittels an das Rechtsmittelgericht. -/
  | vorVorlage
  /-- Nach der Vorlage, aber vor der Entscheidung des Rechtsmittelgerichts. -/
  | nachVorlageVorEntscheidung
  /-- Nach der Entscheidung des Rechtsmittelgerichts. -/
  | nachEntscheidungDesRechtsmittelgerichts
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0121892) zu § 271 Abs 7: Eine amtswegige Protokollberichtigung ist gesetzlich nicht befristet, muss aber sinnvollerweise noch vor Vorlage des Rechtsmittels vorgenommen werden; auch eine spätere amtswegige Berichtigung ist bis zur Entscheidung des Rechtsmittelgerichts zulässig. Die Einschränkung des § 270 Abs 3 (Punkte nach § 260 Abs 1 Z 1 bis 3 und Abs 2) gilt nicht für Protokollberichtigungen; sie steht der Berichtigung nicht entgegen. Zulässig ist die Berichtigung (`besteht`), wenn Umstände zu Unrecht nicht erwähnt oder unrichtig wiedergegeben sind und die Entscheidung des Rechtsmittelgerichts noch aussteht; nach der Entscheidung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 271. -/
def protokollberichtigungVonAmtsWegen (z : Berichtigungszeitpunkt) (zuUnrechtNichtErwaehntOderUnrichtig : Wertung) : Ausgang :=
  match z with
  | .nachEntscheidungDesRechtsmittelgerichts => .nichtGeregelt
  | _ => vonWertungHinreichend zuUnrechtNichtErwaehntOderUnrichtig

/-- Die Maßnahmen, die zu einer Rechtsmittelerklärung nach der Urteilsverkündung in Frage kommen. -/
inductive Protokollmassnahme where
  /-- Sie ist zu protokollieren (§ 84 Abs 2 erster Satz). -/
  | zuProtokollieren
  /-- Sie ist Teil des Protokolls nach § 271. -/
  | teilDesProtokollsNachParagraph271
  /-- Sie ist Gegenstand eines Berichtigungsbeschlusses nach § 271 Abs 7. -/
  | berichtigungsbeschlussNachAbs7
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125616) zu § 271: Innerhalb derselben Gerichtssitzung unmittelbar nach der Urteilsverkündung abgegebene Rechtsmittelerklärungen sind zu protokollieren (`besteht`), gehören aber nicht zum Protokoll der Hauptverhandlung nach § 271 (`ausgeschlossen`) und sind nicht Gegenstand einer Beschlussfassung nach § 271 Abs 7 (`ausgeschlossen`); ein gleichwohl ergangener Beschluss ist wirkungslos. Für andere Erklärungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 271. -/
def rechtsmittelerklaerungImProtokoll (unmittelbarNachVerkuendungInDerselbenSitzung : Bool) (m : Protokollmassnahme) : Ausgang :=
  if !unmittelbarNachVerkuendungInDerselbenSitzung then .nichtGeregelt
  else match m with
    | .zuProtokollieren => .besteht
    | .teilDesProtokollsNachParagraph271 | .berichtigungsbeschlussNachAbs7 => .ausgeschlossen

/-- § 271 Abs 7 Satz 3: Der Antrag ist spätestens mit Ablauf der für die Ausführung einer gegen das Urteil angemeldeten Nichtigkeitsbeschwerde oder Berufung offen stehenden Frist einzubringen, ansonsten als unzulässig zurückzuweisen: Der Antrag am Tag des Fristendes ist noch zulässig (`nichtGeregelt`, denn Zulässigkeit hängt auch von der Antragsberechtigung ab), später ist er unzulässig (`ausgeschlossen`). Das Ende der Ausführungsfrist ist Eingabe (Berufung: `Beendigung.ausfuehrungsfristEnde`).
    * @key p271/abs7/satz3 -/
def antragZulaessigNachFrist (eingebrachtAm ausfuehrungsfristEnde : Tag) : Ausgang :=
  if eingebrachtAm ≤ ausfuehrungsfristEnde then .nichtGeregelt else .ausgeschlossen

/-- § 271 Abs 7 Satz 4: Den Parteien ist Gelegenheit zur Stellungnahme zur in Aussicht genommenen oder begehrten Berichtigung oder Ergänzung und zu den Ergebnissen der gepflogenen Erhebungen binnen festzusetzender angemessener Frist einzuräumen. Die Pflicht besteht (`besteht`), wenn die Berichtigung oder Ergänzung in Aussicht genommen oder begehrt ist (hinreichend; die Erhebungen sind dann ebenfalls Gegenstand der Stellungnahme); sonst sagt der Satz nichts (`nichtGeregelt`). Die Frist setzt das Gericht; ob sie angemessen ist, ist eine Wertung (Eingabe), keine Zahl.
    * @key p271/abs7/satz4 -/
def stellungnahmeEinzuraeumen (berichtigungInAussichtGenommen berichtigungBegehrt : Bool) : Ausgang :=
  if berichtigungInAussichtGenommen || berichtigungBegehrt then .besteht else .nichtGeregelt

/-- § 271 Abs 7 Satz 4: Die Gelegenheit zur Stellungnahme ist binnen festzusetzender angemessener Frist einzuräumen. Die Pflicht ist erfüllt (`ja`), wenn die Gelegenheit eingeräumt und die Frist angemessen war; wurde keine Gelegenheit eingeräumt, ist sie nicht erfüllt (`nein`, die Frist spielt dann keine Rolle); ist die Angemessenheit offen, bleibt die Erfüllung offen. Die Angemessenheit ist eine Wertung ohne Zahl im Text.
    * @key p271/abs7/satz4 -/
def stellungnahmepflichtErfuellt (gelegenheitEingeraeumt : Bool) (fristAngemessen : Wertung) : Wertung :=
  if gelegenheitEingeraeumt then fristAngemessen else .nein

/-- § 271 Abs 7 Satz 5 und RS0126057: § 270 Abs 3 zweiter bis vierter Satz gilt sinngemäß: Die Anfechtung des Beschlusses ist mit der Beschwerde möglich (Brücke zu `UrteilVerkuendungAusfertigung.beschwerdeGegenBerichtigung`); jede zulässige Anfechtung setzt den Beschluss inhaltlich außer Kraft (`besteht`), und das Rechtsmittelgericht entscheidet über das in der Hauptverhandlung tatsächlich Vorgefallene; ohne Anfechtung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p271/abs7/satz5
    * Rechtsprechung zu § 271. -/
def beschlussWirkungslosDurchAnfechtung (zulaessigeAnfechtungErhoben : Bool) : Ausgang :=
  if zulaessigeAnfechtungErhoben then .besteht else .nichtGeregelt

/-- § 271 Abs 7 Satz 6: Wird eine Ergänzung oder Berichtigung des Verhandlungsprotokolls nach Zustellung der Abschrift des Urteils an den Beschwerdeführer vorgenommen, so löst erst die neuerliche Zustellung die Fristen zur Ausführung angemeldeter Rechtsmittel aus: Solange sie nicht erfolgt ist, beginnt die Frist nicht (`ausgeschlossen`); nach der neuerlichen Zustellung löst sie sie aus (`besteht`); ohne Berichtigung nach der Zustellung der Urteilsabschrift sagt der Satz nichts (`nichtGeregelt`).
    * @key p271/abs7/satz6 -/
def fristenAusgeloestDurchNeuerlicheZustellung (berichtigungNachZustellungDerUrteilsabschrift neuerlicheZustellungErfolgt : Bool) : Ausgang :=
  if !berichtigungNachZustellungDerUrteilsabschrift then .nichtGeregelt
  else if neuerlicheZustellungErfolgt then .besteht else .ausgeschlossen

/-- Beispiele zu § 271 Abs 7: Das Berichtigungsverfahren erst nach der Fertigstellung; Schreib- und Rechenfehler nach der engeren Lesart immer; die Berichtigung nur bei Erheblichkeit, Unrichtigkeit und, bei Verbindung mit einem Rechtsmittel, Bedeutung für die Ausführung; die amtswegige Berichtigung bis zur Entscheidung des Rechtsmittelgerichts, anders als die Änderung des verkündeten Urteils (Brücke zu `UrteilVerkuendungAusfertigung.aenderungNachVerkuendung`); der Antrag nach der Frist ist unzulässig (Berufung: Anmeldung am 10. Dezember 2026, vier Wochen später, am 7. Jänner 2027, Brücke zu `Beendigung.ausfuehrungsfristEnde`); die Parteien erhalten Gelegenheit zur Stellungnahme in angemessener Frist; die Anfechtung setzt den Beschluss außer Kraft; die Rechtsmittelerklärung gehört nicht zum Protokoll; erst die neuerliche Zustellung löst die Fristen aus. -/
theorem berichtigung_beispiele_271 :
    berichtigungsverfahrenMoeglich .ja = .nichtGeregelt ∧ berichtigungsverfahrenMoeglich .nein = .ausgeschlossen ∧ berichtigungsverfahrenMoeglich .offen = .offen ∧
    schreibUndRechenfehlerBerichtigen .schreibfehler .nurFormgebrechenUndAuslassungen = .besteht ∧
    schreibUndRechenfehlerBerichtigen .rechenfehler .alleFehler = .besteht ∧
    schreibUndRechenfehlerBerichtigen .formgebrechen .nurFormgebrechenUndAuslassungen = .nichtGeregelt ∧
    berichtigungVorzunehmen .ja .ja .ja = .besteht ∧ berichtigungVorzunehmen .ja .nein .ja = .nichtGeregelt ∧
    berichtigungVorzunehmen .nein .ja .ja = .ausgeschlossen ∧ berichtigungVorzunehmen .ja .ja .nein = .ausgeschlossen ∧
    berichtigungVorzunehmen .offen .ja .ja = .offen ∧ berichtigungVorzunehmen .ja .offen .ja = .offen ∧
    berichtigungVorzunehmen .ja .offen .offen = .offen ∧
    protokollberichtigungVonAmtsWegen .vorVorlage .ja = .besteht ∧ protokollberichtigungVonAmtsWegen .nachVorlageVorEntscheidung .ja = .besteht ∧
    protokollberichtigungVonAmtsWegen .nachEntscheidungDesRechtsmittelgerichts .ja = .nichtGeregelt ∧
    protokollberichtigungVonAmtsWegen .nachVorlageVorEntscheidung .nein = .nichtGeregelt ∧ protokollberichtigungVonAmtsWegen .vorVorlage .offen = .offen ∧
    UrteilVerkuendungAusfertigung.aenderungNachVerkuendung false true .ja = .ausgeschlossen ∧
    rechtsmittelerklaerungImProtokoll true .zuProtokollieren = .besteht ∧ rechtsmittelerklaerungImProtokoll true .teilDesProtokollsNachParagraph271 = .ausgeschlossen ∧
    rechtsmittelerklaerungImProtokoll true .berichtigungsbeschlussNachAbs7 = .ausgeschlossen ∧
    rechtsmittelerklaerungImProtokoll false .zuProtokollieren = .nichtGeregelt ∧
    Beendigung.ausfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 10) none = tagNr 2027 1 7 ∧
    antragZulaessigNachFrist (tagNr 2027 1 7) (tagNr 2027 1 7) = .nichtGeregelt ∧ antragZulaessigNachFrist (tagNr 2027 1 8) (tagNr 2027 1 7) = .ausgeschlossen ∧
    UrteilVerkuendungAusfertigung.beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) true false = .besteht ∧
    stellungnahmeEinzuraeumen true false = .besteht ∧ stellungnahmeEinzuraeumen false true = .besteht ∧ stellungnahmeEinzuraeumen false false = .nichtGeregelt ∧
    stellungnahmepflichtErfuellt true .ja = .ja ∧ stellungnahmepflichtErfuellt true .nein = .nein ∧ stellungnahmepflichtErfuellt true .offen = .offen ∧
    stellungnahmepflichtErfuellt false .ja = .nein ∧
    beschlussWirkungslosDurchAnfechtung true = .besteht ∧ beschlussWirkungslosDurchAnfechtung false = .nichtGeregelt ∧
    fristenAusgeloestDurchNeuerlicheZustellung true false = .ausgeschlossen ∧ fristenAusgeloestDurchNeuerlicheZustellung true true = .besteht ∧
    fristenAusgeloestDurchNeuerlicheZustellung false true = .nichtGeregelt := by
  decide +kernel

/-! ## § 271a Abs 1 und 2: Technische Aufnahme -/

/-- § 271a Abs 1 Satz 1 und 2: Wenn der Vorsitzende es für zweckmäßig erachtet, kann die Protokollführung durch technische Einrichtungen zur Wort- oder Bildaufnahme unterstützt werden; in diesem Fall ist der gesamte Verlauf der Hauptverhandlung unmittelbar aufzunehmen und dies allen Beteiligten zuvor bekannt zu machen. Die Unterstützung ist möglich (`besteht`), wenn der Vorsitzende sie für zweckmäßig hält (hinreichend, ‚kann‘) und die Ausstattung des Gerichts sie erlaubt (notwendig, ‚nach Maßgabe‘); ohne Ausstattung `ausgeschlossen`.
    * @key p271a/abs1/satz1 -/
def aufnahmeUnterstuetztProtokollfuehrung (ausstattungVorhanden : Wertung) (vorsitzenderErachtetZweckmaessig : Wertung) : Ausgang :=
  match vonWertungNotwendig ausstattungVorhanden with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => vonWertungHinreichend vorsitzenderErachtetZweckmaessig

/-- § 271a Abs 1 Satz 2: Wird die Protokollführung durch technische Einrichtungen unterstützt, so ist der gesamte Verlauf der Hauptverhandlung unmittelbar aufzunehmen und dies allen Beteiligten zuvor bekannt zu machen: Die Aufnahme erfüllt das (`ja`), wenn der gesamte Verlauf unmittelbar aufgenommen und allen Beteiligten zuvor bekannt gemacht wurde; sonst `nein`.
    * @key p271a/abs1/satz2 -/
def aufnahmeVollstaendig (gesamterVerlaufUnmittelbarAufgenommen allenBeteiligtenZuvorBekanntGemacht : Bool) : Wertung :=
  Wertung.ofBool (gesamterVerlaufUnmittelbarAufgenommen && allenBeteiligtenZuvorBekanntGemacht)

/-- § 271a Abs 2 Satz 1: Den Beteiligten des Verfahrens steht das Recht zu, die Wiedergabe der Aufnahme oder ihre Übersendung auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat zu verlangen (`besteht` für einen Beteiligten bei vorhandener Aufnahme; sonst `nichtGeregelt`).
    * @key p271a/abs2/satz1 -/
def wiedergabeDerAufnahmeVerlangbar (beteiligterDesVerfahrens aufnahmeVorhanden : Bool) : Ausgang :=
  if beteiligterDesVerfahrens && aufnahmeVorhanden then .besteht else .nichtGeregelt

/-- § 271a Abs 2 Satz 3: Die Aufnahme ist als Beilage zum Akt zu nehmen (`besteht`, wenn eine Aufnahme vorhanden ist; sonst `nichtGeregelt`).
    * @key p271a/abs2/satz3 -/
def aufnahmeAlsBeilageZumAkt (aufnahmeVorhanden : Bool) : Ausgang :=
  if aufnahmeVorhanden then .besteht else .nichtGeregelt

/-- Was bei einer vollständigen Aufnahme übertragen wird. -/
inductive Uebertragungsgegenstand where
  /-- Die Angaben nach § 271 Abs 1 Z 1 bis 3. -/
  | angabenNachZ1bis3
  /-- Alle übrigen Teile des Verlaufs. -/
  | uebrigeTeile
  deriving DecidableEq, Repr

/-- § 271a Abs 1 Satz 3: Abgesehen von den in § 271 Abs 1 Z 1 bis 3 erwähnten Angaben kann der Vorsitzende Verhandlungsmitschrift oder Diktat auf die Anordnung beschränken, welche Teile der Aufnahme in Schriftform zu übertragen sind: Die Beschränkung ist für die übrigen Teile möglich (`besteht`, wenn der gesamte Verlauf aufgenommen wurde), für die Angaben nach Z 1 bis 3 ausgeschlossen (`ausgeschlossen`).
    * @key p271a/abs1/satz3 -/
def beschraenkungAufAusgewaehlteTeile (g : Uebertragungsgegenstand) (gesamterVerlaufAufgenommen : Bool) : Ausgang :=
  match g with
  | .angabenNachZ1bis3 => .ausgeschlossen
  | .uebrigeTeile => if gesamterVerlaufAufgenommen then .besteht else .nichtGeregelt

/-- § 271a Abs 2 Satz 2: Zu übertragen ist eine solche Aufnahme nur, wenn es der Vorsitzende für zweckmäßig erachtet oder ein Beteiligter ein besonderes rechtliches Interesse glaubhaft macht und die vom Vorsitzenden zu bestimmenden Kosten der Übertragung übernimmt (notwendige Bedingung: ohne beides `ausgeschlossen`; sonst entscheidet der Satz allein nichts, `nichtGeregelt`).
    * @key p271a/abs2/satz2 -/
def uebertragungDerAufnahme (vorsitzenderErachtetZweckmaessig besonderesRechtlichesInteresseGlaubhaft kostenUebernommen : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.oder vorsitzenderErachtetZweckmaessig (Wertung.und besonderesRechtlichesInteresseGlaubhaft kostenUebernommen))

/-- Beispiele zu § 271a Abs 1 und 2: Die Unterstützung setzt die Ausstattung voraus; die Angaben nach Z 1 bis 3 sind stets zu übertragen, die übrigen Teile nur bei Aufnahme beschränkbar; die Übertragung braucht Zweckmäßigkeit oder Interesse samt Kostenübernahme. -/
theorem aufnahme_beispiele_271a :
    aufnahmeUnterstuetztProtokollfuehrung .ja .ja = .besteht ∧ aufnahmeUnterstuetztProtokollfuehrung .ja .nein = .nichtGeregelt ∧
    aufnahmeUnterstuetztProtokollfuehrung .nein .ja = .ausgeschlossen ∧ aufnahmeUnterstuetztProtokollfuehrung .offen .ja = .offen ∧
    aufnahmeUnterstuetztProtokollfuehrung .ja .offen = .offen ∧
    beschraenkungAufAusgewaehlteTeile .angabenNachZ1bis3 true = .ausgeschlossen ∧ beschraenkungAufAusgewaehlteTeile .uebrigeTeile true = .besteht ∧
    beschraenkungAufAusgewaehlteTeile .uebrigeTeile false = .nichtGeregelt ∧
    uebertragungDerAufnahme .ja .nein .nein = .nichtGeregelt ∧ uebertragungDerAufnahme .nein .ja .ja = .nichtGeregelt ∧
    uebertragungDerAufnahme .nein .ja .nein = .ausgeschlossen ∧ uebertragungDerAufnahme .nein .nein .ja = .ausgeschlossen ∧
    uebertragungDerAufnahme .nein .offen .ja = .offen ∧
    aufnahmeVollstaendig true true = .ja ∧ aufnahmeVollstaendig false true = .nein ∧ aufnahmeVollstaendig true false = .nein ∧
    wiedergabeDerAufnahmeVerlangbar true true = .besteht ∧ wiedergabeDerAufnahmeVerlangbar false true = .nichtGeregelt ∧
    wiedergabeDerAufnahmeVerlangbar true false = .nichtGeregelt ∧
    aufnahmeAlsBeilageZumAkt true = .besteht ∧ aufnahmeAlsBeilageZumAkt false = .nichtGeregelt := by
  decide

/-! ## § 272: Beratungsprotokoll -/

/-- Die Protokolle, in denen ein Vorgang festgehalten werden kann. -/
inductive Protokollart where
  /-- Das Protokoll der Hauptverhandlung (§ 271). -/
  | hauptverhandlungsprotokoll
  /-- Das abgesonderte Beratungsprotokoll (§ 272). -/
  | beratungsprotokoll
  deriving DecidableEq, Repr

/-- § 272 mit RS0099071: Über die Beratungen und Abstimmungen während und am Schlusse der Hauptverhandlung ist in den Fällen, wo sich das Gericht zur Beschlussfassung in das Beratungszimmer zurückgezogen hat, ein abgesondertes Protokoll zu führen (`besteht` für das Beratungsprotokoll); die Beratung betreffende Vorgänge sind nicht Gegenstand des Hauptverhandlungsprotokolls (`ausgeschlossen`). Hat das Gericht sich nicht zurückgezogen, sagt der Paragraph nichts (`nichtGeregelt`).
    * @key p272/t1
    * Rechtsprechung zu § 272. -/
def beratungsvorgangProtokollieren (gerichtHatSichInsBeratungszimmerZurueckgezogen : Bool) (p : Protokollart) : Ausgang :=
  if !gerichtHatSichInsBeratungszimmerZurueckgezogen then .nichtGeregelt
  else match p with
    | .beratungsprotokoll => .besteht
    | .hauptverhandlungsprotokoll => .ausgeschlossen

/-- Rechtsprechung (RS0096773) zu § 272: Das Beratungsprotokoll ist der Akteneinsicht durch die Prozessparteien entzogen (`ausgeschlossen`); für andere sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 272. -/
def akteneinsichtInBeratungsprotokoll (prozesspartei : Bool) : Ausgang :=
  if prozesspartei then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 272: Nach dem Rückzug ins Beratungszimmer führt das Gericht ein abgesondertes Protokoll, nicht das Hauptverhandlungsprotokoll; die Parteien dürfen es nicht einsehen. -/
theorem beratung_beispiele_272 :
    beratungsvorgangProtokollieren true .beratungsprotokoll = .besteht ∧ beratungsvorgangProtokollieren true .hauptverhandlungsprotokoll = .ausgeschlossen ∧
    beratungsvorgangProtokollieren false .beratungsprotokoll = .nichtGeregelt ∧ beratungsvorgangProtokollieren false .hauptverhandlungsprotokoll = .nichtGeregelt ∧
    akteneinsichtInBeratungsprotokoll true = .ausgeschlossen ∧ akteneinsichtInBeratungsprotokoll false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil
