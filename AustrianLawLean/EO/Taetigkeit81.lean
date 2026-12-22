import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Vollzugsort25b
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.ABGB.Sachverstaendige

/-!
# Befugnisse, Tätigkeit und Entlohnung des Verwalters (§§ 81, 81a, 82, 82a, 82b, 82c EO)

Das Modul erfasst die Befugnisse des Verwalters: die Befugnisse eines Vollstreckungsorgans ohne das Öffnen nach § 26a, Pfändung und Verwertung, Pfandrechtsmitteilungen und Zustellungen durch das Gericht, Betreten und Mitwirkung des Verpflichteten, Rechtsgeschäfte mit Dritten, Ratenzahlungsvereinbarungen, die Bekanntgabe der Verwertung, Anlage und Erlag des Erlöses, Kostenvorschüsse für Dritte, die Geltendmachung ohne Ermächtigung und die Abweichung von allgemeinen Bestimmungen und Fristen (§ 81); Dauer, Beginn der Befugnisse, Sorgfalt und Haftung (§ 81a); den Anspruch auf Entlohnung, Umsatzsteuer und Barauslagen, die Staffel mit dem Mindestbetrag, die Bemessungsgrundlage, die Tätigkeit auch als Zwangsverwalter, Auslagen für Dritte und Vorschüsse (§ 82), Erhöhung und Minderung (§§ 82a und 82b) und die Entscheidung über den Anspruch samt Rekurs (§ 82c). Die Befugnisse des Vollstreckungsorgans rechnen `Vollzugsort25b.oeffnungTuer26a` und `Vollstreckungsorgan24.rechtzeitig25`, die Sorgfalt `ABGB.Sachverstaendige.Uebernahme.vertrittMangel`, Fristen ab Zustellung `Saeumnis55a.fristEnde56`, die Zählweise der Rückwärtsfrist `Saeumnis55a.Zaehlung59a`. Den Verwalter selbst (`Verwalter79.Verwalter79`) und seine Bestellung regelt `Verwalter79`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 81 (`NOR40233615`), § 81a (`NOR40233616`), § 82 (`NOR40233617`), § 82a (`NOR40233618`), § 82b (`NOR40233619`), § 82c (`NOR40233620`).

Zitate:
* **§ 81 EO:**
  * § 81 Abs 1 Satz 1: „Der Verwalter hat die Befugnisse eines Vollstreckungsorgans, mit Ausnahme der Zwangsbefugnisse nach § 26a.“
  * § 81 Abs 1 Satz 2: „Er ist befugt, bewegliche Sachen, Forderungen und Vermögensrechte zu pfänden und diese zu verwerten.“
  * § 81 Abs 1 Satz 3: „Mitteilungen des Verwalters, mit denen ein Pfandrecht erworben wird (§ 294 Abs. 2, § 328 Abs. 2), haben nachweislich zu geschehen; sie haben die Wirkung einer Zustellung.“
  * § 81 Abs 1 Satz 4: „Auf Ersuchen des Verwalters kann das Gericht Zustellungen vornehmen, insbesondere wenn der Erwerb eines Pfandrechts durch Mitteilung nicht erreicht werden kann, und die Eintragung des Pfandrechts im öffentlichen Buch oder Register veranlassen sowie die Vornahme von einzelnen Vollzugshandlungen durch das Vollstreckungsorgan anordnen.“
  * § 81 Abs 2 Satz 1: „Der Verwalter darf die Liegenschaften, Geschäftsräume und Wohnung des Verpflichteten betreten und dort Nachforschungen anstellen.“
  * § 81 Abs 2 Satz 2: „Der Verpflichtete hat dem Verwalter Einsicht in seine Bücher und Schriften zu gestatten; er und seine Bediensteten und Beauftragten haben dem Verwalter alle erforderlichen Auskünfte zu geben.“
  * § 81 Abs 3: „Im Verhältnis zu Dritten ist der Verwalter zu allen Rechtsgeschäften und Rechtshandlungen befugt, welche die Erfüllung der mit seinen Aufgaben verbundenen Obliegenheiten mit sich bringt.“
  * § 81 Abs 4: „Der Verwalter kann mit dem Verpflichteten im Namen des betreibenden Gläubigers Ratenzahlungsvereinbarungen treffen, wenn der betreibende Gläubiger dies nicht im Exekutionsantrag ablehnte.“
  * § 81 Abs 5 Satz 1: „Der Verwalter hat die Art der Verwertung festzulegen und die beabsichtigte Art der Verwertung sowie den dabei voraussichtlich erzielbaren Erlös den Parteien zumindest 14 Tage vor deren Durchführung bekanntzugeben.“
  * § 81 Abs 5 Satz 2: „Den Erlös hat der Verwalter unverzüglich sicher und bestmöglich fruchtbringend anzulegen.“
  * § 81 Abs 6: „Der Verwalter ist zum gerichtlichen Erlag oder zur Sicherstellung nur aufgrund eines auf Antrag des betreibenden Gläubigers oder des Verpflichteten ergangenen Auftrags des Exekutionsgerichts verpflichtet.“
  * § 81 Abs 7: „Der Verwalter ist berechtigt, für Handlungen von Dritten, die für die Durchführung seiner Tätigkeiten erforderlich sind, einen Kostenvorschuss vom betreibenden Gläubiger zu verlangen, widrigenfalls die Handlung unterbleiben kann.“
  * § 81 Abs 8: „Der Verwalter bedarf zur Geltendmachung gepfändeter Forderungen und Vermögensrechte, sofern in diesem Gesetz nichts anderes bestimmt ist, keiner gesonderten Ermächtigung des Exekutionsgerichts.“
  * § 81 Abs 9 Satz 1: „Soweit in diesem Gesetz nichts anderes angeordnet ist, sind die für das Vollstreckungsorgan geltenden allgemeinen Bestimmungen auch auf den Verwalter anzuwenden.“
  * § 81 Abs 9 Satz 2: „Der Verwalter kann von den allgemeinen Bestimmungen jedoch abweichen, soweit diese nicht zur Wahrung der Interessen des Verpflichteten oder Dritter geboten sind; der Verwalter kann auch gesetzliche Fristen überschreiten, sofern solche Fristen in diesem Bundesgesetz vorgesehen sind.“
* **§ 81a EO:**
  * § 81a Abs 1 Satz 1: „Der Verwalter ist für die Dauer des Exekutionsverfahrens zu bestellen.“
  * § 81a Abs 1 Satz 2: „Die dem Verwalter nach Maßgabe dieses Gesetzes zustehenden Befugnisse und Berechtigungen treten mit Zustellung des Bestellungsbeschlusses an den Verwalter in Kraft.“
  * § 81a Abs 1 Satz 3: „Er hat die ihm zugewiesenen Tätigkeiten umgehend, selbst und mit der durch den Gegenstand seiner Tätigkeit gebotenen Sorgfalt (§ 1299 ABGB) auszuüben.“
  * § 81a Abs 2: „Der Verwalter ist allen Beteiligten für Vermögensnachteile, die er ihnen durch pflichtwidrige Führung seines Amtes verursacht, verantwortlich.“
* **§ 82 EO:**
  * § 82 Abs 1 Satz 1: „Der Verwalter hat Anspruch auf eine Entlohnung zuzüglich Umsatzsteuer sowie auf Ersatz seiner Barauslagen.“
  * § 82 Abs 1 Satz 2: „Die Entlohnung ist nach dem Umfang, der Schwierigkeit und der Sorgfalt seiner Tätigkeit zu bemessen; sie beträgt in der Regel von den ersten 22 000 Euro der Bemessungsgrundlage 15%, von dem Mehrbetrag bis zu 100 000 Euro 10%, von dem Mehrbetrag bis zu 500 000 Euro 8%, von dem Mehrbetrag bis zu 1 000 000 Euro 5% und von dem darüber hinausgehenden Betrag 1%, mindestens jedoch 500 Euro.“
  * § 82 Abs 2: „Bemessungsgrundlage nach Abs. 1 ist der bei der Verwertung erzielte Bruttoerlös, um dessen Einbringlichmachung sich der Verwalter verdienstlich gemacht hat, unter Abzug der Beträge, die davon an Dritte geleistet wurden.“
  * § 82 Abs 3: „Wird der Verwalter auch als Zwangsverwalter tätig, so steht die Mindestentlohnung von 500 Euro nur einmal zu.“
  * § 82 Abs 4 Satz 1: „Der Verwalter kann den Ersatz von Auslagen, die ihm dadurch erwachsen sind, dass er Dritte heranzieht, nur verlangen, wenn das Gericht zugestimmt hat.“
  * § 82 Abs 4 Satz 2: „Dies gilt nicht bei der Beiziehung eines Sachverständigen zur Schätzung.“
  * § 82 Abs 5: „Das Exekutionsgericht kann den Verwalter auf seinen Antrag jederzeit ermächtigen, aus den Erträgnissen angemessene Vorschüsse zu entnehmen.“
* **§ 82a EO:**
  * § 82a: „Die Regelentlohnung nach § 82 erhöht sich, soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist, und zwar insbesondere im Hinblick auf die Größe und Schwierigkeit des Verfahrens oder den für den Gläubiger erzielten besonderen Erfolg.“
* **§ 82b EO:**
  * § 82b: „Die Regelentlohnung nach § 82 vermindert sich, soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist, und zwar insbesondere im Hinblick auf die Einfachheit und Kürze des Verfahrens.“
* **§ 82c EO:**
  * § 82c Abs 1: „Der Verwalter hat zugleich mit der Rechnungslegung seinen Anspruch auf Entlohnung und Barauslagen geltend zu machen.“
  * § 82c Abs 2 Satz 1: „Über den Anspruch des Verwalters hat das Exekutionsgericht nach Einvernahme des betreibenden Gläubigers und des Verpflichteten gemeinsam mit der Entscheidung über die Rechnung zu entscheiden.“
  * § 82c Abs 2 Satz 2: „Wird gegen die Entscheidung Rekurs erhoben, so ist die Rekursschrift den anderen Rekursberechtigten zuzustellen.“
  * § 82c Abs 2 Satz 3: „Diese können binnen 14 Tagen ab Zustellung des Rekurses eine Rekursbeantwortung anbringen.“
  * § 82c Abs 2 Satz 4: „Ein Kostenersatz findet im Rekursverfahren nicht statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 81 (34 Treffer, nur die ersten zehn gelesen), § 81a (0 Treffer), § 82 (8 Treffer, alle gelesen), § 82a (0 Treffer), § 82b (0 Treffer), § 82c (0 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Alle gelesenen Rechtssätze betreffen §§ 81 und 82 in einer früheren Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel), nicht den Verwalter. Rechtssätze im Wortlaut:
* § 81, OGH **RS0002409** (`ECLI:AT:OGH0002:1983:RS0002409`, 3Ob185/82; 3Ob89/85; 3Ob79/89; 3Ob84/01a; 3Ob251/02m; 3Ob73/04p; 3Ob221/04b; 3Ob229/06g; 3Ob233/06w; 3Ob154/10h; 3Ob198/10d; 3Ob65/11x; 3Ob46/13f; 3Ob123/15g; 3Ob208/15g; 3Ob10/17t; 3Ob153/18y; 3Ob251/18k; 3Ob182/19i; 3Nc2/22g; 3Ob80/22v; 2022-09-08): »Der in § 81 Z 4 EO und Art V Abs 2 lit b des Übereinkommens über die Anerkennung und Vollstreckung ausländischer Schiedssprüche, BGBl 1961/200, aufgenommene Vorbehalt des ordre public ist nur dort anzuwenden, wo die Vollstreckung des ausländischen Titels mit der inländischen Rechtsordnung völlig unvereinbar ist und darf keinesfalls dazu führen, eine Überprüfung des ausländischen Titels in tatsächlicher oder rechtlicher Beziehung von Grund auf durchzuführen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Vorbehalt des ordre public, § 81 Z 4 aF); betrifft den geltenden § 81 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 81, OGH **RS0002402** (`ECLI:AT:OGH0002:1985:RS0002402`, 3Ob89/85; 3Ob93/87; 3Ob88/89; 3Ob126/89; 3Ob37/90; 3Ob205/93; 3Ob211/05h; 3Ob38/11a; 3Ob154/10h; 3Ob65/11x; 3Ob46/13f; 3Ob208/15g; 3Ob10/17t; 3Ob251/18k; 2019-02-20): »Nach herrschender Auffassung handelt es sich bei der Sonderregelung des § 81 Z 4 EO um eine Ausnahmeregel, von der nur sparsamster Gebrauch gemacht werden darf. Eine Vollstreckung ist nur zu versagen, wenn dem Exekutionstitel mit der inländischen Rechtsordnung vollkommen unvereinbare ausländische Rechtsgedanken zu Grunde liegen und daher die Vollstreckbarkeit des ausländischen Titels mit der inländischen Rechtsordnung völlig unvereinbar ist.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: ordre public als Ausnahmeregel, § 81 Z 4 aF); betrifft den geltenden § 81 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 81, OGH **RS0109633** (`ECLI:AT:OGH0002:1998:RS0109633`, 3Ob115/95; 2Ob22/14w; 2015-02-18): »Art 85 und Art 86 EG-V gehören zu den tragenden Grundsätzen. Ein Verstoß gegen diese Regelungen bedeutet auch eine Verletzung des österreichischen ordre public. Kombinierte Know-how-Verträge und Warenzeichenlizenzverträge (Abfüllvertrag) fallen aber nicht darunter.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Wettbewerbsrecht der Union als ordre public); betrifft den geltenden § 81 (Verwalter) nicht; nicht modelliert.
* § 81, OGH **RS0111346** (`ECLI:AT:OGH0002:1998:RS0111346`, 6Ob24/98t; 5Ob131/02d; 1Ob21/04a; 10Ob45/12h; 2013-01-29): »Die sonst erforderliche Gegenseitigkeit (§ 79 EO, der Akten und Urkunden erfasst) ist für die Anerkennung von Entscheidungen, die den Personenstand betreffen, nicht notwendig. Waren beide Prozessparteien ausschließlich Angehörige des Entscheidungsstaates, sind lediglich die positiven Anerkennungsvoraussetzungen des § 80 EO und das Fehlen von Versagungsgründen des § 81 EO zu prüfen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Anerkennung von Personenstandsentscheidungen); betrifft den geltenden § 81 (Verwalter) nicht; nicht modelliert.
* § 81, OGH **RS0128008** (`ECLI:AT:OGH0002:2012:RS0128008`, 3Ob18/12m; 2012-07-11): »Als Gründe für die Verweigerung der Vollstreckbarerklärung dürfen nur Umstände herangezogen werden, die nicht bloß derzeit ein inländisches Exekutionsverfahren ausschließen, sondern auch in die Zukunft wirken.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Gründe für die Verweigerung der Vollstreckbarerklärung); betrifft den geltenden § 81 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 81, OGH **RS0119161** (`ECLI:AT:OGH0002:2004:RS0119161`, 3Ob70/04x; 3Ob157/06v; 3Ob18/12m; 2012-07-11): »Die Eröffnung des Konkurses über das Vermögen des aufgrund eines ausländischen Titels (in casu: britischer Schiedsspruch) zu einer Leistung Verpflichteten steht der Vollstreckbarerklärung des ausländischen Titels nach § 79 EO nicht entgegen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Konkurs des Verpflichteten und Vollstreckbarerklärung); betrifft den geltenden § 81 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 81, OGH **RS0127033** (`ECLI:AT:OGH0002:2011:RS0127033`, 3Ob198/10d; 2011-06-09): »Da die Frage, ob die Teilnichtigkeit einer Konkurrenzklausel hinsichtlich eines ein Jahr übersteigenden Zeitraums eine absolute Nichtigkeit ist, die von Amts wegen wahrzunehmen wäre, im Titelverfahren zu klären ist, ist sie vom Exekutionsgericht nicht zu überprüfen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Prüfung des Titels durch das Exekutionsgericht); betrifft den geltenden § 81 (Verwalter) nicht; nicht modelliert.
* § 81, OGH **RS0125460** (`ECLI:AT:OGH0002:2009:RS0125460`, 3Ob161/09m; 2009-09-30): »Unter den Begriff Unregelmäßigkeit des Verfahrens iSd § 81 Z 1 EO fällt eine Verletzung des österreichischen verfahrensrechtlichen ordre public durch eine ausländische Verfahrensordnung.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Unregelmäßigkeit des Verfahrens, § 81 Z 1 aF); betrifft den geltenden § 81 (Verwalter) nicht; nicht modelliert.
* § 81, OGH **RS0125459** (`ECLI:AT:OGH0002:2009:RS0125459`, 3Ob161/09m; 2009-09-30): »Der im angloamerikanischen Rechtskreis vorgesehene Ausschluss einer Partei vom weiteren Verfahren wegen „contempt of court" (hier nach kanadischem Verfahrensrecht wegen Nichterlags einer aufgetragenen Sicherheitsleistung) kann dem verfahrensrechtlichen ordre public (§ 81 Z 1 EO) zuwiderlaufen, dies aber nicht, wenn der Partei eine rechtliche Möglichkeit offen stand, eine Abänderung des Verfahrensausschlusses zu erreichen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Ausschluss wegen ‚contempt of court‘, § 81 Z 1 aF); betrifft den geltenden § 81 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerung403`.
* § 81, OGH **RS0125461** (`ECLI:AT:OGH0002:2009:RS0125461`, 3Ob161/09m; 2009-09-30): »Der Antragsgegner hat den für das Vorliegen eines Versagungsgrundes iSd § 81 Z 1 EO sprechenden Sachverhalt im Rekurs (§ 84 Abs 2 Z 2 EO) vollständig darzulegen und zu beweisen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Behauptungs- und Beweislast für Versagungsgründe, § 81 Z 1 aF); betrifft den geltenden § 81 (Verwalter) nicht; nicht modelliert.
* § 82, OGH **RS0109100** (`ECLI:AT:OGH0002:1997:RS0109100`, 3Ob369/97d; 3Ob75/14x; 2015-04-21): »Richtet sich die Gerichtskompetenz für die Entscheidung über einen Antrag auf Vollstreckbarerklärung eines ausländischen Exekutionstitels nicht nach dem Wohnsitz des Gegners und ist dieses Begehren nicht mit einem Exekutionsantrag verbunden, hat der Antragsteller das beabsichtigte Exekutionsmittel anzugeben.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Angabe des Exekutionsmittels bei der Vollstreckbarerklärung); betrifft den geltenden § 82 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 82, OGH **RS0128010** (`ECLI:AT:OGH0002:2012:RS0128010`, 3Ob18/12m; 2012-07-11): »Für die Begründung der örtlichen Zuständigkeit gemäß § 18 Z 4 EO und § 82 Z 2 EO reicht es aus, dass sich Gegenstände, auf die Exekution geführt werden soll, bei Beginn des Exekutionsvollzugs im Sprengel des Gerichts befinden. Ob hingegen die konkret beantragte Exekution erfolgreich sein wird, hat auf die örtliche Zuständigkeit keinen Einfluss.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: örtliche Zuständigkeit, § 82 Z 2 aF); betrifft den geltenden § 82 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 82, OGH **RS0001932** (`ECLI:AT:OGH0002:1973:RS0001932`, 3Ob111/73; 3Ob73/82; 3Ob72/86; 3Ob98/06t; 3Ob161/09m; 2009-09-30): »Der für die Umrechnung maßgebende Kurs des Zahlungstages ist bei der Entscheidung über den Exekutionsantrag unbekannt. Der Gläubiger ist weder nach Zivilrecht noch nach der Exekutionsordnung gezwungen, seine Fremdwährungsforderung im Exekutionsantrag umzurechnen. Eine solche Umrechnung kann auch nicht von Amts wegen vorgenommen werden.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Umrechnung von Fremdwährungsforderungen); betrifft den geltenden § 82 (Verwalter) nicht; nicht modelliert.
* § 82, OGH **RS0109099** (`ECLI:AT:OGH0002:1997:RS0109099`, 3Ob357/97i; 1997-12-17): »Erteilt ein örtlich unzuständiges Gericht die Vollstreckbarerklärung und bewilligt gleichzeitig Fahrnisexekution und Forderungsexekution, so sind diese Exekutionsbewilligungen anläßlich der Aufhebung des Beschlusses des Erstgerichtes durch das Rekursgericht und Überweisung der Exekutionssache gemäß § 44 JN an das örtlich zuständige Gericht nicht aufrechtzuerhalten.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Vollstreckbarerklärung durch ein unzuständiges Gericht); betrifft den geltenden § 82 (Verwalter) nicht; gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 82, OGH **RS0002417** (`ECLI:AT:OGH0002:1975:RS0002417`, 3Ob232/74; 3Ob30/75; 3Ob38/75; 3Ob233/74; 3Ob151/75; 3Ob40/76; 3Ob73/77; 3Ob120/77; 3Ob112/78; 3Ob62/81; 3Ob72/86; 3Ob171/88; 3Ob11/91; 1991-04-10): »Im Rahmen der Exekutionsbewilligung ist nicht zu prüfen, ob bei einer Ausfolgung von Versteigerungserlösen devisenrechtliche Vorschriften einzuhalten sein werden (Vgl SZ 24/338; EvBl 1970/80, 1973/185 ua).« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: devisenrechtliche Vorschriften); betrifft den geltenden § 82 (Verwalter) nicht; nicht modelliert.
* § 82, OGH **RS0000937** (`ECLI:AT:OGH0002:1973:RS0000937`, 3Ob111/73; 1Ob761/80; 3Ob91/84; 3Ob72/86; 1987-01-28): »Ob echte, aber nicht effektive Fremdwährungsschulden in Schilling umzurechnen sind, hat mit den devisenrechtlichen Beschränkungen und Verboten nichts zu tun. Maßgebend für den Inhalt der Exekutionsbewilligung ist der Exekutionstitel. Lautet dieser auf einen Geldbetrag in Fremdwährung, so hat auch der Bewilligungsbeschluß auf diese Währung zu lauten (Heller-Berger-Stix 883 f).« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Fremdwährung im Bewilligungsbeschluss); betrifft den geltenden § 82 (Verwalter) nicht; nicht modelliert.
* § 82, OGH **RS0001031** (`ECLI:AT:OGH0002:1973:RS0001031`, 3Ob111/73; 1973-06-19): »Eine Fahrnisexekution auf Grund eines auf eine ausländische Währung lautenden Titels kann zu einer unmittelbaren Befriedigung des betreibenden Gläubigers in ausländischer Währung nicht führen, da der Erwerber der Exekutionsobjekte in Schilling zu bezahlen hat und bei der Verteilung Schillingbeträge zuzuweisen sind. Erst bei Befriedigung des Gläubigers im Verwertungsverfahren ist die Umrechnung vorzunehmen.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Befriedigung in ausländischer Währung); betrifft den geltenden § 82 (Verwalter) nicht; nicht modelliert.
* § 82, OGH **RS0002329** (`ECLI:AT:OGH0002:1954:RS0002329`, 3Ob241/54; 1954-04-07): »Zuständig zur Exekutionsbewilligung auf Grund einer vor einem Deutschen Amtsgericht 1936 errichteten Anerkenntnisurkunde ist das Bezirksgericht.« Einordnung: Rechtssatz zu früherer Fassung (Anerkennung und Vollstreckung ausländischer Exekutionstitel: Zuständigkeit für eine ausländische Anerkenntnisurkunde); betrifft den geltenden § 82 (Verwalter) nicht; nicht modelliert.

## Spannungen

Keine Spannung mit Rechtsprechung: Zu §§ 81a, 82a, 82b und 82c ist nichts verzeichnet, und alle gelesenen Rechtssätze zu §§ 81 und 82 betreffen eine frühere Fassung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚zumindest 14 Tage vor deren Durchführung‘ (§ 81 Abs 5 Satz 1):** Ob 14 Tage Abstand genügen oder 14 volle Tage dazwischen liegen müssen, sagt der Text nicht: Zählweise als Eingabe (`Saeumnis55a.Zaehlung59a`, wie in § 59a), beide zusammen in `bekanntgegeben81`. Ob ein Ende an einem Samstag, Sonntag oder Feiertag vorverlegt wird, bleibt offen (`bekanntgabe81_feiertag`, `bekanntgabe81_grenze`).
* **‚kann auch gesetzliche Fristen überschreiten‘ (§ 81 Abs 9 Satz 2):** Ob der Vorbehalt des ersten Halbsatzes (Wahrung der Interessen des Verpflichteten oder Dritter) auch für die Fristen gilt, sagt der Text nicht: Lesart als Eingabe (`LesartFrist81`, `vollzugsfrist81_feiertag`).
* **Ablehnung im Exekutionsantrag (§ 81 Abs 4):** ‚kann …, wenn … nicht … ablehnte‘ ist keine notwendige Bedingung; hat der Gläubiger abgelehnt, sagt Abs 4 nichts (`ratenvereinbarung81`).
* **Nach dem Ende des Verfahrens (§ 81a Abs 1):** Was nach dem Ende des Exekutionsverfahrens mit den Befugnissen geschieht, sagt Abs 1 nicht (`befugt81a`, `befugt81a_grenzen`).
* **Rundung (§ 82 Abs 1 Satz 2):** Eine Rundung nennt § 82 nicht. Das Modell rechnet die Staffel genau in Hundertstel Cent (`staffel82`, `staffel82_grenzen`); zugesprochen werden ganze Cent, und wie die Regel darauf zu runden ist (ab, auf, kaufmännisch), ist Lesart als Eingabe (`Rundung82`, `regelCent82`, `regelCent82_grenzen`, `zuspruch82_rundung`). Der Satz der Umsatzsteuer ist Eingabe (`Anspruch82`).
* **‚nur einmal‘ (§ 82 Abs 3):** Ob der Mindestbetrag einmal für beide Tätigkeiten zusammen gilt oder der Tätigkeit als Verwalter zugeordnet wird, sagt der Text nicht: Lesart als Eingabe (`Lesart82`, `auchZwangsverwalter82_lesarten`, `auchZwangsverwalter82_einmal`).
* **Mindestbetrag und Minderung (§ 82 Abs 1 Satz 2 mit § 82b):** Ob die Minderung auch unter 500 Euro führen kann, sagt der Text nicht: Lesart als Eingabe (`Lesart82b`, `zuspruch82_beispiele`). Das Modell liest ‚in der Regel‘ mit §§ 82a und 82b: ist keine Abweichung geboten, ist die Regelentlohnung zuzusprechen; über einen anderen Betrag sagt der Text dann nichts (‚nicht geregelt‘, kein Umkehrschluss, `zuspruch82_ohne_umstaende`). Ein höherer Betrag hängt nur an der Erhöhung nach § 82a, ein niedrigerer nur an der Verminderung nach § 82b; ist sie geboten, bleibt die Bemessung Ermessen (`offen`), wo der Betrag nicht von vornherein ausscheidet (`zuspruch82_richtung`).
* **‚zugleich mit der Rechnungslegung‘ (§ 82c Abs 1):** Wann der Anspruch geltend gemacht wurde, ist Tatsache (`Geltendmachung82c`). Abs 1 ist eine Pflicht des Verwalters (`pflicht82c`); eine Folge ihrer Versäumung nennt § 82c nicht. Die Pflicht des Gerichts zur gemeinsamen Entscheidung (Abs 2 Satz 1) hängt nicht an ihr und gilt auch für einen später, vor der Entscheidung über die Rechnung geltend gemachten Anspruch; danach oder ohne Geltendmachung sagt § 82c nichts (`gemeinsam82c`, `gemeinsam82c_ohne_zugleich`).
* **Frist der Rekursbeantwortung (§ 82c Abs 2 Satz 3):** Ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 Abs 1 EO (Verfahrensfrist, `Fristart78.ende78`; `rekurs82c_feiertag`), wie in `Verwalter79.antrag80c`.

## Befunde

Das Modul `Taetigkeit81` bildet §§ 81 bis 82c EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Befugnisse und § 26a (`befugnis81_gegen_26a`, `befugnis81_nie_26a`, `befugnisse81_beispiele`):** Für alle Kalender und Lagen ist dem Verwalter das Öffnen nach § 26a verwehrt, auch wo es das Vollstreckungsorgan darf (Versuch am Feiertag 8. 12. 2026).
* **Pfändung mit § 20 (`pfaendung81_wie_20`):** Für alle Arten darf der Verwalter genau die Arten des erweiterten Exekutionspakets ohne das Vermögensverzeichnis pfänden und verwerten (`Exekutionspaket19.imErweitertenPaket20`).
* **Bekanntgabe der Verwertung (`bekanntgabe81_feiertag`, `bekanntgabe81_grenze`):** Verwertung am 22. 12. 2026: am 7. 12. rechtzeitig, am 8. 12. (Feiertag) `offen`, am 9. 12. nicht; Verwertung am 30. 11. 2026: nach dem Abstand bis 16. 11., nach den vollen Tagen bis 14. 11., am 15. 11. `offen`.
* **Erlös (`anlage81_mit_77`, `erlag81_beispiele`):** Der Erlag setzt einen Auftrag auf Antrag des Gläubigers oder des Verpflichteten voraus (sonst ausgeschlossen, mit ihm sagt Abs 6 allein nichts). Für alle Aufträge und Wertungen legt den Erlös entweder der Verwalter an oder nach dem Erlag das Gericht nach § 77 (`Kosten74.anlage77`), nie beide.
* **Abweichung und Fristen (`abs8_9_81_beispiele`, `vollzugsfrist81_feiertag`, `vollzugsfrist81_verwalter`):** Für alle Lesarten, Kalender und Tage ist, was für das Vollstreckungsorgan nach § 25 Abs 3 fristgerecht ist, auch für den Verwalter fristgerecht; am 10. 12. 2026 (Auftrag am 10. 11.) ist das Vollstreckungsorgan säumig, der Verwalter nach der eigenständigen Lesart nicht.
* **Dauer und Haftung (`befugt81a_grenzen`, `sorgfalt81a_mit_1299`, `haftung81a_bekanntgabe`):** Die Befugnisse beginnen mit der Zustellung des Bestellungsbeschlusses. Für alle Übernahmen und Wertungen handelt pflichtwidrig, wer nach § 1299 ABGB den Mangel der Kenntnisse vertreten muss, und haftet für den verursachten Nachteil; eine versäumte Bekanntgabe nach § 81 Abs 5 ist pflichtwidrig.
* **Entlohnung (`anspruch82_beispiel`, `staffel82_grenzen`, `regel82_mindest_monoton`, `bemessung82_beispiele`):** Bei 3 333,34 Euro übersteigt die Staffel den Mindestbetrag; für alle Bemessungsgrundlagen ist die Regelentlohnung mindestens 500 Euro und monoton. Erlös 10 000 Euro, 1 000 Euro an Dritte: 1 350 Euro.
* **Zwangsverwalter (`auchZwangsverwalter82_lesarten`, `auchZwangsverwalter82_einmal`):** Für alle Beträge steht der Mindestbetrag in beiden Lesarten höchstens einmal zu; bei kleinen Beträgen weichen die Lesarten ab (500 oder 600 Euro).
* **Abweichung von der Regel (`zuspruch82_beispiele`, `zuspruch82_mindest_grenze`, `zuspruch82_ohne_umstaende`, `zuspruch82_richtung`):** Für alle Lesarten, Rundungen, Bemessungsgrundlagen und Beträge ist ohne gebotene Abweichung genau die Regelentlohnung zuzusprechen, ein anderer Betrag ab 500 Euro ist dann nicht geregelt; über einem höheren Betrag entscheidet nur die Erhöhung, über einem niedrigeren nur die Verminderung, und kein anderer Betrag als die Regel `besteht`.
* **Rundung (`regelCent82_grenzen`, `zuspruch82_rundung`):** Bemessungsgrundlage 10 000,01 Euro: Staffel 1 500,0015 Euro; 1 500,00 Euro sind abgerundet und kaufmännisch die Regel, aufgerundet eine Verminderung ohne Ausschluss.
* **Auslagen für Dritte (`auslagen82_beispiele`):** ohne Zustimmung des Gerichts ausgeschlossen; mit ihr oder beim Sachverständigen zur Schätzung sagt Abs 4 nichts (notwendige Bedingung).
* **Geltendmachung (`gemeinsam82c_ohne_zugleich`):** Für alle Zeitpunkte erfüllt nur die Geltendmachung zugleich mit der Rechnungslegung die Pflicht des Verwalters; das Gericht entscheidet gemeinsam auch über einen später, vor der Entscheidung über die Rechnung geltend gemachten Anspruch.
* **Rekurs (`rekurs82c_feiertag`, `rekurs82c_zustelltag`, `zweiseitig82c_mit_65`, `kostenersatz82c_gegen_78`):** Rekurs zugestellt am 24. 11. 2026: Beantwortung am 8. und 9. 12. rechtzeitig, am 10. 12. verspätet. § 82c ordnet die Zweiseitigkeit an, die § 65 Abs 3 Z 3 zulässt (`Rekurs65.zweiseitig65`); für alle Ausgänge der ZPO schließt § 82c Abs 2 Satz 4 den Kostenersatz aus, den § 78 (`Kosten74.sinngemaess78`) sonst weitergäbe.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Anspruch = `besteht`; ‚nur‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`; ist sie erfüllt, ‚nicht geregelt‘); ‚in der Regel‘ ist kein ‚nur‘; ‚mit Ausnahme‘, ‚keiner gesonderten Ermächtigung‘, ‚findet nicht statt‘ = `ausgeschlossen`; ‚kann … wenn‘, ‚soweit‘ ohne ‚nur‘ und das Schweigen des Textes = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Beträge in Cent, die Staffel in Hundertstel Cent; zugesprochene Beträge in ganzen Cent (Rundung als Lesart). Zustellung, Ende des Verfahrens, Durchführung der Verwertung, Bekanntgabe, Auftrag, Antrag, Erlag, Ablehnung, Zustimmung, Erlöse und der Zeitpunkt der Geltendmachung sind Tatsachen; Erforderlichkeit, Sorgfalt, Pflichtwidrigkeit, Nachteil, Verursachung, Schutz der Interessen, die Gebotenheit einer Erhöhung oder Verminderung unter Berücksichtigung außergewöhnlicher Umstände, Angemessenheit und abweichende Anordnungen sind Wertungen.
* Unmögliche Eingaben ergeben `none`: eine unmögliche Lage nach § 26a (`befugnis81`), ein Tag vor dem Erhalt des Auftrags (`vollzugsfristNach81`), Zustellung vor der Bestellung (`befugt81a`), mehr an Dritte geleistet als erlöst (`bemessung82`).

## Mutationstest

Erster Lauf (`tools/mutiere.py` mit `-j 1`): 129 Mutanten, 115 gültig, 106 getötet, 9 überlebt, 14 ungültig. Danach getötet mit `zuspruch82_mindest_grenze` (Grenze von 500 Euro nach der Lesart ‚Mindestbetrag bleibt‘, drei Mutanten in `zuspruchNach82`) und `anspruch82_beispiel` (`Anspruch82.gesamt`, zwei Mutanten).

Zweiter Lauf (voll, nach den neuen Sätzen; `-j 1`): 129 Mutanten, 115 gültig, 111 getötet, 4 überlebt, 14 ungültig. Alle Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚und‘ und ‚oder‘ (`vollzugsfristNach81`, `pflichtgemaess81a`, `haftung81a`) und vertauschte Lesarten in `Zustaendigkeit5b.beide5b` (`zuspruch82`).

Handmutanten (Kopien unter `~/scratch/eo/tmp-Taetigkeit81/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`pfaendung81`, `betreten81`, `mitwirkung81`, `rechtsgeschaeft81`, `erlag81`, `ermaechtigung81`, `einvernahme82c`): 19 Mutanten, alle getötet; eine unveränderte Kopie übersetzt fehlerfrei. Die Sätze ohne brechenden Werkzeug-Mutanten (`befugnis81_nie_26a`, `pfaendung81_wie_20`, `rekurs82c_zustelltag`, `zweiseitig82c_mit_65`, `kostenersatz82c_gegen_78`) gelten für alle Eingaben über Definitionen ohne gültigen Werkzeug-Mutanten oder über fremde Module; `pfaendung81_wie_20` bricht bei den Handmutanten von `pfaendung81`.

Nachlauf nach dem Review (`-j 1`, nur die geänderten und neuen Definitionen `erlag81`, `anlage81`, `auslagenDritte82`, `regelCent82`, `zuspruchNach82`, `zuspruch82`, `pflicht82c`, `gemeinsam82c`): erster Lauf 40 Mutanten, 36 gültig, 31 getötet, 5 überlebt, 4 ungültig; danach getötet mit `regelCent82_grenzen` (Bemessungsgrundlage 0: Staffel statt Regel beim Auf- und beim kaufmännischen Runden) und `zuspruch82_beispiele` (nur eine Lesart des Mindestbetrags in `zuspruch82`). Endstand: 40 Mutanten, 36 gültig, 34 getötet, 2 überlebt, 4 ungültig. Beide Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚oder‘ (`zuspruchNach82`) und vertauschte Lesarten in `Zustaendigkeit5b.beide5b` (`zuspruch82`). Handmutanten für `erlag81` und `gemeinsam82c` (ohne gültigen Werkzeug-Mutanten) und `pflicht82c` (Kopien unter `~/scratch/eo/tmp-fix6/hm/`): 9 Mutanten, alle getötet; eine unveränderte Kopie übersetzt fehlerfrei.

## Nicht modelliert

Alle Stellen der §§ 81 bis 82c sind mit `@key` abgebildet. Nicht abgebildet sind die Pfändung und Verwertung im Einzelnen (§§ 249 ff), die Rechnungslegung (§ 83), welcher Teil des Erlöses verdienstlich eingebracht ist (Eingabe), der Satz der Umsatzsteuer und die Entlohnung als Zwangsverwalter nach den Bestimmungen der Zwangsverwaltung (Eingabe in `auchZwangsverwalter82`), sowie die Rechtssätze zu früheren Fassungen der §§ 81 und 82.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81, 81a, 82, 82a, 82b, 82c EO | `befugnis81_nie_26a`, `pfaendung81_wie_20`, `bekanntgabe81_feiertag`, `vollzugsfrist81_verwalter`, `sorgfalt81a_mit_1299`, `staffel82_grenzen`, `regel82_mindest_monoton`, `auchZwangsverwalter82_einmal`, `zuspruch82_ohne_umstaende`, `zuspruch82_richtung`, `zuspruch82_rundung`, `gemeinsam82c_ohne_zugleich`, `kostenersatz82c_gegen_78`

namespace AustrianLawLean.EO.Taetigkeit81

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum Uhrzeit)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionspaket19 (Exekutionsart19)
open AustrianLawLean.EO.Saeumnis55a (Zaehlung59a)
open AustrianLawLean.EO.Verwalter79 (Verwalter79 Rechtsform80 Art79)

/-! ## Befugnisse (§ 81 Abs 1 bis 4) -/

/-- Eine Befugnis, die das Vollstreckungsorgan hätte (§ 81 Abs 1 Satz 1). -/
inductive Befugnis81 where
  /-- Das Öffnen einer verschlossenen Haus- oder Wohnungstür nach § 26a (Lage nach `Vollzugsort25b.Lage26a`). -/
  | oeffnen26a (l : Vollzugsort25b.Lage26a)
  /-- Eine andere Befugnis, mit dem Ausgang, den die Bestimmung dem Vollstreckungsorgan gibt (etwa `Vollzugsort25b.befugnis26`). -/
  | sonstige (organ : Ausgang)
  deriving DecidableEq

/-- **§ 81 Abs 1 Satz 1:** Hat der Verwalter die Befugnis? ‚die Befugnisse eines Vollstreckungsorgans, mit Ausnahme der Zwangsbefugnisse nach § 26a‘: das Öffnen nach § 26a ist `ausgeschlossen`, auch wo es das Vollstreckungsorgan dürfte (`Vollzugsort25b.oeffnungTuer26a`; unmögliche Lage: `none`); jede andere Befugnis wie beim Vollstreckungsorgan.
    * @key p81/abs1/satz1 -/
def befugnis81 (k : Fristkalender) : Befugnis81 → Option Ausgang
  | .oeffnen26a l => (Vollzugsort25b.oeffnungTuer26a k l).map fun _ => .ausgeschlossen
  | .sonstige organ => some organ

/-- **§ 81 Abs 1 Satz 2:** Ist der Verwalter befugt, Vermögensobjekte einer Exekutionsart zu pfänden und zu verwerten? ‚bewegliche Sachen, Forderungen und Vermögensrechte‘: Fahrnis, wiederkehrende und andere Forderungen und Rechte des beweglichen Vermögens `besteht`; das Vermögensverzeichnis und das unbewegliche Vermögen nennt Satz 2 nicht (‚nicht geregelt‘).
    * @key p81/abs1/satz2 -/
def pfaendung81 (art : Exekutionsart19) : Ausgang :=
  match art with
  | .vermoegensverzeichnis => .nichtGeregelt
  | .unbeweglich => .nichtGeregelt
  | _ => .besteht

/-- Eine Mitteilung des Verwalters (§ 81 Abs 1 Satz 3). -/
inductive Mitteilung81 where
  /-- An den Drittschuldner, mit der ein Pfandrecht an einer Forderung erworben wird (§ 294 Abs 2). -/
  | forderung294
  /-- Mit der ein Pfandrecht an einem Vermögensrecht erworben wird (§ 328 Abs 2). -/
  | vermoegensrecht328
  /-- Eine andere Mitteilung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wer zustellt (§ 81 Abs 1 Satz 3 und 4). -/
inductive Zusteller81 where
  /-- Der Verwalter mit seiner Mitteilung (Satz 3). -/
  | verwalter
  /-- Das Gericht (Satz 4). -/
  | gericht
  deriving DecidableEq, Repr

/-- **§ 81 Abs 1 Satz 3 und 4:** Hat die Zustellung der Mitteilung die Wirkung einer Zustellung im Exekutionsverfahren? Die Mitteilung des Verwalters, mit der ein Pfandrecht erworben wird (§ 294 Abs 2, § 328 Abs 2): sie hat ‚nachweislich zu geschehen‘ und ‚die Wirkung einer Zustellung‘ (`besteht`); für andere Mitteilungen sagt Satz 3 nichts. Das Gericht ‚kann‘ auf Ersuchen des Verwalters (Tatsache) Zustellungen vornehmen, die Eintragung des Pfandrechts veranlassen und Vollzugshandlungen durch das Vollstreckungsorgan anordnen (`besteht`, ‚insbesondere wenn der Erwerb … durch Mitteilung nicht erreicht werden kann‘ ist ein Beispiel); ohne Ersuchen sagt Satz 4 nichts.
    * @key p81/abs1/satz3
    * @key p81/abs1/satz4 -/
def zustellung81 (z : Zusteller81) (m : Mitteilung81) (ersucht : Bool) : Ausgang :=
  match z, m with
  | .verwalter, .sonstige => .nichtGeregelt
  | .verwalter, _ => .besteht
  | .gericht, _ => if ersucht then .besteht else .nichtGeregelt

/-- Wo der Verwalter betreten und nachforschen will (§ 81 Abs 2 Satz 1). -/
inductive Ort81 where
  /-- Eine Liegenschaft des Verpflichteten. -/
  | liegenschaft
  /-- Geschäftsräume des Verpflichteten. -/
  | geschaeftsraum
  /-- Die Wohnung des Verpflichteten. -/
  | wohnung
  /-- Räume eines Dritten. -/
  | dritter
  deriving DecidableEq, Repr

/-- **§ 81 Abs 2 Satz 1:** Darf der Verwalter den Ort betreten und dort Nachforschungen anstellen? ‚die Liegenschaften, Geschäftsräume und Wohnung des Verpflichteten‘: `besteht`; Räume eines Dritten nennt Satz 1 nicht. Das Öffnen verschlossener Türen ist davon nicht umfasst (`befugnis81`, § 26a).
    * @key p81/abs2/satz1 -/
def betreten81 (o : Ort81) : Ausgang :=
  match o with
  | .dritter => .nichtGeregelt
  | _ => .besteht

/-- Wer mitzuwirken hat (§ 81 Abs 2 Satz 2). -/
inductive Person81 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Bediensteter des Verpflichteten. -/
  | bediensteter
  /-- Ein Beauftragter des Verpflichteten. -/
  | beauftragter
  /-- Ein Dritter. -/
  | dritter
  deriving DecidableEq, Repr

/-- Die Art der Mitwirkung (§ 81 Abs 2 Satz 2). -/
inductive Mitwirkung81 where
  /-- Einsicht in die Bücher und Schriften gestatten. -/
  | einsicht
  /-- Auskünfte geben. -/
  | auskunft
  deriving DecidableEq, Repr

/-- **§ 81 Abs 2 Satz 2:** Hat die Person mitzuwirken? Einsicht in seine Bücher und Schriften gestattet der Verpflichtete (`besteht`); ‚alle erforderlichen Auskünfte‘ (Wertung) geben er, seine Bediensteten und Beauftragten. Sonst sagt Satz 2 nichts.
    * @key p81/abs2/satz2 -/
def mitwirkung81 (p : Person81) (m : Mitwirkung81) (erforderlich : Wertung) : Ausgang :=
  match m, p with
  | .einsicht, .verpflichteter => .besteht
  | .einsicht, _ => .nichtGeregelt
  | .auskunft, .dritter => .nichtGeregelt
  | .auskunft, _ => folgeWenn erforderlich

/-- Wem gegenüber der Verwalter handelt (§ 81 Abs 3). -/
inductive Gegenueber81 where
  /-- Ein Dritter. -/
  | dritter
  /-- Eine Partei (betreibender Gläubiger oder Verpflichteter). -/
  | partei
  deriving DecidableEq, Repr

/-- **§ 81 Abs 3:** Ist der Verwalter zum Rechtsgeschäft oder zur Rechtshandlung befugt? ‚Im Verhältnis zu Dritten‘ zu allen, ‚welche die Erfüllung der mit seinen Aufgaben verbundenen Obliegenheiten mit sich bringt‘ (Wertung): `besteht`; gegenüber den Parteien sagt Abs 3 nichts.
    * @key p81/abs3 -/
def rechtsgeschaeft81 (g : Gegenueber81) (mitSichBringt : Wertung) : Ausgang :=
  match g with
  | .dritter => folgeWenn mitSichBringt
  | .partei => .nichtGeregelt

/-- **§ 81 Abs 4:** Kann der Verwalter mit dem Verpflichteten im Namen des betreibenden Gläubigers Ratenzahlungsvereinbarungen treffen? ‚wenn der betreibende Gläubiger dies nicht im Exekutionsantrag ablehnte‘ (Tatsache): `besteht`; hat er abgelehnt, sagt Abs 4 nichts (‚kann … wenn‘, kein ‚nur‘).
    * @key p81/abs4 -/
def ratenvereinbarung81 (abgelehnt : Bool) : Ausgang :=
  if abgelehnt then .nichtGeregelt else .besteht

/-! ## Verwertung, Erlös, Vorschuss, Ermächtigung, allgemeine Bestimmungen (§ 81 Abs 5 bis 9) -/

/-- **§ 81 Abs 5 Satz 1 (Ende, Rückwärtsfrist, eine Zählweise):** Bis wann ist die Art der Verwertung samt voraussichtlich erzielbarem Erlös ‚zumindest 14 Tage vor‘ dem Tag der Durchführung bekanntzugeben? Nach `Saeumnis55a.Zaehlung59a.abstand` rechnerisch 14, nach `Saeumnis55a.Zaehlung59a.volleTage` 15 Tage davor; ob ein freier Tag das Ende auf den vorangehenden Werktag vorverlegt, sagt der Text nicht (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`: `offen` dazwischen). Wie `Saeumnis55a.bekanntgabeEnde59a` mit 14 statt 3 Tagen.
    * @key p81/abs5/satz1 -/
def bekanntgabeEnde81 (z : Zaehlung59a) (k : Fristkalender) (durchfuehrung : KalenderTag) : Ende :=
  let tage := match z with
    | .abstand => 14
    | .volleTage => 15
  Fristfunktion.rueckwaerts.ende k (durchfuehrung.val.toTag - tage)

/-- **§ 81 Abs 5 Satz 1 (eine Zählweise):** Hat der Verwalter die beabsichtigte Art der Verwertung rechtzeitig bekanntgegeben (Tag der Bekanntgabe, `none`: nicht)? Bis zum Ende (`bekanntgabeEnde81`) `ja`, im offenen Rahmen `offen`, danach oder gar nicht `nein`.
    * @key p81/abs5/satz1 -/
def bekanntgegebenNach81 (z : Zaehlung59a) (k : Fristkalender) (durchfuehrung : KalenderTag) (bekanntgabe : Option KalenderTag) : Wertung :=
  match bekanntgabe with
  | none => .nein
  | some b => (bekanntgabeEnde81 z k durchfuehrung).rechtzeitig b.val.toTag

/-- **§ 81 Abs 5 Satz 1 (beide Zählweisen):** gleich, dann diese Wertung; sonst `offen`.
    * @key p81/abs5/satz1 -/
def bekanntgegeben81 (k : Fristkalender) (durchfuehrung : KalenderTag) (bekanntgabe : Option KalenderTag) : Wertung :=
  let a := bekanntgegebenNach81 .abstand k durchfuehrung bekanntgabe
  let b := bekanntgegebenNach81 .volleTage k durchfuehrung bekanntgabe
  if a = b then a else .offen

/-- Ob und auf wessen Antrag das Exekutionsgericht den gerichtlichen Erlag oder die Sicherstellung aufgetragen hat (§ 81 Abs 6). -/
inductive Auftrag81 where
  /-- Kein Auftrag. -/
  | keiner
  /-- Ein Auftrag von Amts wegen. -/
  | vonAmtsWegen
  /-- Ein Auftrag auf Antrag des betreibenden Gläubigers. -/
  | antragGlaeubiger
  /-- Ein Auftrag auf Antrag des Verpflichteten. -/
  | antragVerpflichteter
  /-- Ein Auftrag auf Antrag eines anderen. -/
  | antragSonstiger
  deriving DecidableEq, Repr

/-- **§ 81 Abs 6:** Ist der Verwalter zum gerichtlichen Erlag oder zur Sicherstellung verpflichtet? ‚nur aufgrund eines auf Antrag des betreibenden Gläubigers oder des Verpflichteten ergangenen Auftrags des Exekutionsgerichts‘: notwendige Bedingung. Ohne einen solchen Auftrag `ausgeschlossen`; mit ihm sagt Abs 6 allein nichts (‚nicht geregelt‘: die Pflicht folgt aus dem Auftrag des Gerichts, nicht aus einer Stelle des Gesetzes).
    * @key p81/abs6 -/
def erlag81 (a : Auftrag81) : Ausgang :=
  match a with
  | .antragGlaeubiger => .nichtGeregelt
  | .antragVerpflichteter => .nichtGeregelt
  | _ => .ausgeschlossen

/-- **§ 81 Abs 5 Satz 2 mit Abs 6:** Hat der Verwalter den Erlös (Tatsache: es gibt einen) ‚unverzüglich sicher und bestmöglich fruchtbringend anzulegen‘? `besteht`, außer ein Auftrag zum gerichtlichen Erlag nach Abs 6 liegt vor (`erlag81` nicht `ausgeschlossen`; dann legt das Gericht nach § 77 an, `Kosten74.anlage77`). Ohne Erlös sagt Satz 2 nichts.
    * @key p81/abs5/satz2 -/
def anlage81 (a : Auftrag81) (erloes : Bool) : Ausgang :=
  if !erloes then .nichtGeregelt
  else if erlag81 a = .ausgeschlossen then .besteht
  else .nichtGeregelt

/-- **§ 81 Abs 7:** Kann die Handlung eines Dritten unterbleiben? Der Verwalter ‚ist berechtigt, für Handlungen von Dritten, die für die Durchführung seiner Tätigkeiten erforderlich sind‘ (Wertung), einen Kostenvorschuss vom betreibenden Gläubiger zu verlangen, ‚widrigenfalls die Handlung unterbleiben kann‘: verlangt und nicht erlegt (Tatsachen), dann `besteht` (soweit die Handlung erforderlich ist); sonst sagt Abs 7 nichts.
    * @key p81/abs7 -/
def unterbleiben81 (erforderlich : Wertung) (verlangt erlegt : Bool) : Ausgang :=
  if verlangt && !erlegt then folgeWenn erforderlich else .nichtGeregelt

/-- **§ 81 Abs 8:** Bedarf der Verwalter zur Geltendmachung gepfändeter Forderungen und Vermögensrechte einer gesonderten Ermächtigung des Exekutionsgerichts? ‚keiner‘ (`ausgeschlossen`), ‚sofern in diesem Gesetz nichts anderes bestimmt ist‘ (Wertung): ist anderes bestimmt, sagt Abs 8 nichts; offen bleibt offen.
    * @key p81/abs8 -/
def ermaechtigung81 (andersBestimmt : Wertung) : Ausgang :=
  match andersBestimmt with
  | .nein => .ausgeschlossen
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- **§ 81 Abs 9:** Bindet eine allgemeine Bestimmung für das Vollstreckungsorgan den Verwalter? Satz 1: ‚Soweit in diesem Gesetz nichts anderes angeordnet ist‘ (Wertung), ist sie anzuwenden (`besteht`). Satz 2: Weicht der Verwalter ab (Tatsache), darf er das, ‚soweit diese nicht zur Wahrung der Interessen des Verpflichteten oder Dritter geboten sind‘ (Wertung): nicht geboten, dann bindet sie nicht (`ausgeschlossen`); geboten, dann bindet sie.
    * @key p81/abs9/satz1
    * @key p81/abs9/satz2 -/
def allgemein81 (andersAngeordnet : Wertung) (abweichung : Bool) (schutzGeboten : Wertung) : Ausgang :=
  let grund := folgeWenn (Wertung.nicht andersAngeordnet)
  if !abweichung || grund = .nichtGeregelt then grund
  else match schutzGeboten with
    | .ja => grund
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Ob der Vorbehalt ‚soweit diese nicht zur Wahrung der Interessen … geboten sind‘ auch für das Überschreiten gesetzlicher Fristen gilt (§ 81 Abs 9 Satz 2, zweiter Halbsatz; Lesart, keine Voreinstellung). -/
inductive LesartFrist81 where
  /-- Der Halbsatz nach dem Strichpunkt steht für sich: Fristen der EO darf der Verwalter überschreiten. -/
  | eigenstaendig
  /-- Der Vorbehalt des ersten Halbsatzes gilt auch für Fristen. -/
  | mitVorbehalt
  deriving DecidableEq, Repr

/-- Wer die Vollzugshandlung vornimmt (§ 81 Abs 9). -/
inductive Handelnder81 where
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Der Verwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- **§ 81 Abs 9 Satz 2 mit § 25 Abs 3 (eine Lesart):** Ist die erste Vollzugshandlung an einem Tag fristgerecht? Für das Vollstreckungsorgan nach `Vollstreckungsorgan24.rechtzeitig25`. Der Verwalter ‚kann auch gesetzliche Fristen überschreiten, sofern solche Fristen in diesem Bundesgesetz vorgesehen sind‘ (die Frist des § 25 Abs 3 ist eine solche): nach `LesartFrist81.eigenstaendig` stets `ja`, nach `LesartFrist81.mitVorbehalt` nur, soweit der Schutz des Verpflichteten oder Dritter die Frist nicht gebietet (Wertung); sonst wie beim Vollstreckungsorgan. Handlung vor Erhalt des Vollzugsauftrags: `none`.
    * @key p81/abs9/satz2 -/
def vollzugsfristNach81 (l : LesartFrist81) (a : Handelnder81) (schutzGeboten : Wertung) (k : Fristkalender) (duennBesiedelt : Wertung)
    (erhalt tag : KalenderTag) : Option Wertung :=
  (Vollstreckungsorgan24.rechtzeitig25 k duennBesiedelt erhalt tag).map fun w =>
    match a, l with
    | .vollstreckungsorgan, _ => w
    | .verwalter, .eigenstaendig => .ja
    | .verwalter, .mitVorbehalt => Wertung.oder w (Wertung.nicht schutzGeboten)

/-! ## Dauer, Pflichten und Haftung (§ 81a) -/

/-- **§ 81a Abs 1 Satz 1 und 2:** Hat der Verwalter an einem Tag seine Befugnisse und Berechtigungen? Sie ‚treten mit Zustellung des Bestellungsbeschlusses an den Verwalter in Kraft‘ (Tag der Zustellung; vorher `ausgeschlossen`); er ist ‚für die Dauer des Exekutionsverfahrens zu bestellen‘ (Ende des Verfahrens, `none`: dauert an): bis zum Ende `besteht`, danach sagt Abs 1 nichts. Zustellung vor dem Bestellungsbeschluss: `none`.
    * @key p81a/abs1/satz1
    * @key p81a/abs1/satz2 -/
def befugt81a (v : Verwalter79) (zustellung : KalenderTag) (ende : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  if zustellung.val.toTag < v.bestellung.val.toTag then none
  else if tag.val.toTag < zustellung.val.toTag then some .ausgeschlossen
  else match ende with
    | some e => if e.val.toTag < tag.val.toTag then some .nichtGeregelt else some .besteht
    | none => some .besteht

/-- **§ 81a Abs 1 Satz 3 mit § 1299 ABGB:** Wahrt der Verwalter die ‚durch den Gegenstand seiner Tätigkeit gebotene Sorgfalt (§ 1299 ABGB)‘? Muss er nach § 1299 Satz 1 ABGB den Mangel der Kenntnisse oder des Fleißes vertreten (`ABGB.Sachverstaendige.Uebernahme.vertrittMangel`), `nein`; sonst die Wertung der Sorgfalt im Übrigen.
    * @key p81a/abs1/satz3 -/
def sorgfalt81a (u : ABGB.Sachverstaendige.Uebernahme) (sonstSorgfaeltig : Wertung) : Wertung :=
  if u.vertrittMangel then .nein else sonstSorgfaeltig

/-- **§ 81a Abs 1 Satz 3:** Übt der Verwalter die zugewiesenen Tätigkeiten pflichtgemäß aus? ‚umgehend, selbst und mit der … gebotenen Sorgfalt‘: Kleene-‚und‘ der drei Wertungen (die Sorgfalt etwa aus `sorgfalt81a`).
    * @key p81a/abs1/satz3 -/
def pflichtgemaess81a (umgehend selbst sorgfaeltig : Wertung) : Wertung :=
  Wertung.und umgehend (Wertung.und selbst sorgfaeltig)

/-- Wer einen Vermögensnachteil erleidet (§ 81a Abs 2). -/
inductive Geschaedigter81a where
  /-- Ein Beteiligter des Exekutionsverfahrens. -/
  | beteiligter
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 81a Abs 2:** Ist der Verwalter für den Vermögensnachteil verantwortlich? ‚allen Beteiligten für Vermögensnachteile, die er ihnen durch pflichtwidrige Führung seines Amtes verursacht‘: pflichtwidrig (Wertung, etwa `Wertung.nicht` von `pflichtgemaess81a` oder eine versäumte Bekanntgabe nach `bekanntgegeben81`), Nachteil und Verursachung (Wertungen): `besteht`. Anderen gegenüber sagt Abs 2 nichts.
    * @key p81a/abs2 -/
def haftung81a (g : Geschaedigter81a) (pflichtwidrig nachteil verursacht : Wertung) : Ausgang :=
  match g with
  | .beteiligter => folgeWenn (Wertung.und pflichtwidrig (Wertung.und nachteil verursacht))
  | .anderer => .nichtGeregelt

/-! ## Entlohnung (§§ 82, 82a, 82b) -/

/-- Der Anspruch des Verwalters (§ 82 Abs 1 Satz 1): Entlohnung, ‚zuzüglich Umsatzsteuer‘, und Ersatz der Barauslagen, je in Cent. Gemeinsamer Typ (Rechnungslegung, Abzüge und Einrechnung nach § 83c); Tatsachen, keine Voreinstellungen.
    * @key p82/abs1/satz1 -/
structure Anspruch82 where
  /-- Die Entlohnung in Cent (ohne Umsatzsteuer). -/
  entlohnung : Nat
  /-- Die Umsatzsteuer auf die Entlohnung in Cent (Satz nach dem UStG, Eingabe). -/
  umsatzsteuer : Nat
  /-- Die Barauslagen in Cent. -/
  barauslagen : Nat
  deriving DecidableEq, Repr

/-- **§ 82 Abs 1 Satz 1:** Der ganze Anspruch in Cent: Entlohnung zuzüglich Umsatzsteuer und Ersatz der Barauslagen.
    * @key p82/abs1/satz1 -/
def Anspruch82.gesamt (a : Anspruch82) : Nat := a.entlohnung + a.umsatzsteuer + a.barauslagen

/-- **§ 82 Abs 2:** Die Bemessungsgrundlage in Cent: ‚der bei der Verwertung erzielte Bruttoerlös, um dessen Einbringlichmachung sich der Verwalter verdienstlich gemacht hat‘ (welcher Teil das ist, wertet das Gericht), ‚unter Abzug der Beträge, die davon an Dritte geleistet wurden‘. Mehr an Dritte geleistet, als erlöst wurde: `none`.
    * @key p82/abs2 -/
def bemessung82 (bruttoerloes anDritte : Nat) : Option Nat :=
  if bruttoerloes < anDritte then none else some (bruttoerloes - anDritte)

/-- **§ 82 Abs 1 Satz 2 (Staffel):** Die Entlohnung nach den Hundertsätzen ohne Mindestbetrag, für die Bemessungsgrundlage in Cent, **in Hundertstel Cent** (so bleibt das Ergebnis ganz; eine Rundung nennt § 82 nicht, sie ist Lesart in `regelCent82`): 15 % von den ersten 22 000 Euro, 10 % vom Mehrbetrag bis 100 000 Euro, 8 % bis 500 000 Euro, 5 % bis 1 000 000 Euro, 1 % darüber.
    * @key p82/abs1/satz2 -/
def staffel82 (b : Nat) : Nat :=
  15 * min b 2200000 + 10 * min (b - 2200000) 7800000 + 8 * min (b - 10000000) 40000000 +
    5 * min (b - 50000000) 50000000 + (b - 100000000)

/-- **§ 82 Abs 1 Satz 2:** Die Regelentlohnung in Hundertstel Cent: die Staffel (`staffel82`), ‚mindestens jedoch 500 Euro‘ (5 000 000 Hundertstel Cent).
    * @key p82/abs1/satz2 -/
def regel82 (b : Nat) : Nat := max (staffel82 b) 5000000

/-- Wie ‚so steht die Mindestentlohnung von 500 Euro nur einmal zu‘ (§ 82 Abs 3) zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart82 where
  /-- Der Mindestbetrag gilt einmal für beide Tätigkeiten zusammen. -/
  | zusammen
  /-- Der Mindestbetrag gilt für die Tätigkeit als Verwalter; als Zwangsverwalter gilt nur die Staffel. -/
  | alsVerwalter
  deriving DecidableEq, Repr

/-- **§ 82 Abs 3 (eine Lesart):** Die Regelentlohnung in Hundertstel Cent, wenn der Verwalter ‚auch als Zwangsverwalter tätig‘ wird: Bemessungsgrundlage als Verwalter (Cent), Entlohnung als Zwangsverwalter ohne Mindestbetrag (Hundertstel Cent; ihre Berechnung, über § 79 Abs 4 nach § 82 oder nach den Bestimmungen der Zwangsverwaltung, ist Eingabe). Der Mindestbetrag steht ‚nur einmal zu‘.
    * @key p82/abs3 -/
def auchZwangsverwalter82 (l : Lesart82) (bVerwalter zwang : Nat) : Nat :=
  match l with
  | .zusammen => max (staffel82 bVerwalter + zwang) 5000000
  | .alsVerwalter => regel82 bVerwalter + zwang

/-- **§ 82 Abs 4:** Kann der Verwalter den Ersatz von Auslagen verlangen, die ihm durch die Heranziehung Dritter erwachsen sind? ‚nur …, wenn das Gericht zugestimmt hat‘ (Tatsache): notwendige Bedingung. Ohne Zustimmung `ausgeschlossen`; mit ihr sagt Abs 4 allein nichts (‚nicht geregelt‘; ein Anspruch folgt dann aus Abs 1 Satz 1, soweit es Barauslagen sind, `Anspruch82`). ‚Dies gilt nicht bei der Beiziehung eines Sachverständigen zur Schätzung‘ (Tatsache): dann greift die Bedingung nicht, und Abs 4 sagt auch ohne Zustimmung nichts.
    * @key p82/abs4/satz1
    * @key p82/abs4/satz2 -/
def auslagenDritte82 (sachverstaendigerSchaetzung zugestimmt : Bool) : Ausgang :=
  if sachverstaendigerSchaetzung || zugestimmt then .nichtGeregelt else .ausgeschlossen

/-- **§ 82 Abs 5:** Kann das Gericht den Verwalter ermächtigen, aus den Erträgnissen Vorschüsse zu entnehmen? ‚auf seinen Antrag jederzeit‘ (Tatsache), ‚angemessene‘ Vorschüsse (Wertung): `besteht`; ohne Antrag sagt Abs 5 nichts.
    * @key p82/abs5 -/
def vorschuss82 (antrag : Bool) (angemessen : Wertung) : Ausgang :=
  if antrag then folgeWenn angemessen else .nichtGeregelt

/-- Ob die Verminderung nach § 82b unter den Mindestbetrag von 500 Euro führen kann (Lesart, keine Voreinstellung). -/
inductive Lesart82b where
  /-- ‚mindestens jedoch 500 Euro‘ gilt auch nach der Verminderung. -/
  | mindestBleibt
  /-- § 82b vermindert die Regelentlohnung samt Mindestbetrag. -/
  | unterschreitbar
  deriving DecidableEq, Repr

/-- Wie die Regelentlohnung (in Hundertstel Cent gerechnet) auf ganze Cent zu runden ist (§ 82 Abs 1 Satz 2; eine Rundung nennt § 82 nicht, Lesart, keine Voreinstellung). -/
inductive Rundung82 where
  /-- Abrunden auf den vollen Cent. -/
  | ab
  /-- Aufrunden auf den vollen Cent. -/
  | auf
  /-- Kaufmännisch runden: ab einem halben Cent auf, sonst ab. -/
  | kaufmaennisch
  deriving DecidableEq, Repr

/-- **§ 82 Abs 1 Satz 2 (eine Rundung):** Die Regelentlohnung (`regel82`) für die Bemessungsgrundlage in Cent, gerundet auf ganze Cent nach der Lesart der Rundung.
    * @key p82/abs1/satz2 -/
def regelCent82 (r : Rundung82) (b : Nat) : Nat :=
  match r with
  | .ab => regel82 b / 100
  | .auf => (regel82 b + 99) / 100
  | .kaufmaennisch => (regel82 b + 50) / 100

/-- **§ 82 Abs 1 Satz 2, §§ 82a und 82b (eine Lesart des Mindestbetrags, eine Rundung):** Ist der Betrag (in Cent) als Entlohnung bei der Bemessungsgrundlage (in Cent) zuzusprechen? Die Regelentlohnung (`regelCent82`) ‚beträgt in der Regel‘: ist weder eine Erhöhung nach § 82a noch eine Verminderung nach § 82b geboten (je eine Wertung: ‚soweit dies unter Berücksichtigung außergewöhnlicher Umstände geboten ist‘), `besteht`; sonst `offen`. Ein höherer Betrag ist eine Erhöhung (§ 82a), ein niedrigerer eine Verminderung (§ 82b), je nur mit der Wertung dieser Richtung: ist sie geboten oder offen, bleibt die Bemessung Ermessen (`offen`); ist sie nicht geboten, sagt der Text nichts (‚nicht geregelt‘: ‚in der Regel‘ ist kein ‚nur‘, kein Umkehrschluss). Unter 500 Euro nach `Lesart82b.mindestBleibt` stets `ausgeschlossen` (‚mindestens jedoch 500 Euro‘).
    * @key p82/abs1/satz2
    * @key p82a/t1
    * @key p82b/t1 -/
def zuspruchNach82 (l : Lesart82b) (r : Rundung82) (b betrag : Nat) (erhoehung minderung : Wertung) : Ausgang :=
  let regel := regelCent82 r b
  if betrag = regel then
    match Wertung.oder erhoehung minderung with
    | .nein => .besteht
    | _ => .offen
  else if regel < betrag then
    match erhoehung with
    | .nein => .nichtGeregelt
    | _ => .offen
  else if l = .mindestBleibt && betrag < 50000 then .ausgeschlossen
  else match minderung with
    | .nein => .nichtGeregelt
    | _ => .offen

/-- **§§ 82 bis 82b (beide Lesarten des Mindestbetrags, eine Rundung):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p82b/t1 -/
def zuspruch82 (r : Rundung82) (b betrag : Nat) (erhoehung minderung : Wertung) : Ausgang :=
  beide5b (zuspruchNach82 .mindestBleibt r b betrag erhoehung minderung) (zuspruchNach82 .unterschreitbar r b betrag erhoehung minderung)

/-! ## Geltendmachung und Entscheidung (§ 82c) -/

/-- Wann der Verwalter seinen Anspruch auf Entlohnung und Barauslagen geltend macht (§ 82c; Tatsache). -/
inductive Geltendmachung82c where
  /-- Zugleich mit der Rechnungslegung (Abs 1). -/
  | zugleich
  /-- Später als die Rechnungslegung, aber vor der Entscheidung über die Rechnung. -/
  | spaeter
  /-- Erst nach der Entscheidung über die Rechnung. -/
  | nachEntscheidung
  /-- Gar nicht. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 82c Abs 1:** Erfüllt der Verwalter seine Pflicht, ‚zugleich mit der Rechnungslegung seinen Anspruch auf Entlohnung und Barauslagen geltend zu machen‘? Zugleich: `ja`; später oder gar nicht: `nein`. Eine Folge der Versäumung nennt Abs 1 nicht; die Pflicht des Gerichts nach Abs 2 Satz 1 hängt nicht daran (`gemeinsam82c`).
    * @key p82c/abs1 -/
def pflicht82c (g : Geltendmachung82c) : Wertung :=
  match g with
  | .zugleich => .ja
  | _ => .nein

/-- **§ 82c Abs 2 Satz 1:** Hat das Gericht über den Anspruch ‚gemeinsam mit der Entscheidung über die Rechnung zu entscheiden‘? Für jeden Anspruch, über den bei der Entscheidung über die Rechnung zu entscheiden ist: `besteht`, ob er zugleich mit der Rechnungslegung oder später geltend gemacht wurde (die Pflicht des Gerichts hängt nicht an Abs 1). Wird er erst nach der Entscheidung über die Rechnung oder gar nicht geltend gemacht, sagt § 82c nichts (‚nicht geregelt‘).
    * @key p82c/abs2/satz1 -/
def gemeinsam82c (g : Geltendmachung82c) : Ausgang :=
  match g with
  | .zugleich => .besteht
  | .spaeter => .besteht
  | _ => .nichtGeregelt

/-- Wer vor der Entscheidung über den Anspruch einzuvernehmen ist (§ 82c Abs 2 Satz 1). -/
inductive Person82c where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 82c Abs 2 Satz 1:** Ist die Person vor der Entscheidung über den Anspruch einzuvernehmen? ‚nach Einvernahme des betreibenden Gläubigers und des Verpflichteten‘: `besteht`; für andere sagt Satz 1 nichts.
    * @key p82c/abs2/satz1 -/
def einvernahme82c (p : Person82c) : Ausgang :=
  match p with
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- Ein Schritt im Rekursverfahren gegen die Entscheidung über den Anspruch (§ 82c Abs 2 Satz 2 bis 4). -/
inductive Schritt82c where
  /-- Die Zustellung der Rekursschrift an die anderen Rekursberechtigten (Satz 2). -/
  | zustellung
  /-- Die Rekursbeantwortung (Satz 3). -/
  | beantwortung
  /-- Ein Kostenersatz (Satz 4). -/
  | kostenersatz
  deriving DecidableEq, Repr

/-- **§ 82c Abs 2 Satz 2 bis 4:** Zustellung der Rekursschrift: `besteht`. Rekursbeantwortung ‚binnen 14 Tagen ab Zustellung des Rekurses‘ (Tag der Zustellung und der Einbringung; Ende über `Saeumnis55a.fristEnde56`, Zustelltag zählt nicht, Verschiebung nach § 126 Abs 2 ZPO): rechtzeitig `besteht`, danach `ausgeschlossen`. ‚Ein Kostenersatz findet im Rekursverfahren nicht statt‘: `ausgeschlossen`.
    * @key p82c/abs2/satz2
    * @key p82c/abs2/satz3
    * @key p82c/abs2/satz4 -/
def rekurs82c (k : Fristkalender) (zustellung einbringung : KalenderTag) : Schritt82c → Ausgang
  | .zustellung => .besteht
  | .beantwortung => befugnis ((Saeumnis55a.fristEnde56 .verfahren k zustellung 14).rechtzeitig einbringung.val.toTag)
  | .kostenersatz => .ausgeschlossen

/-! ## Sätze -/

/-- **§ 81 Abs 1 Satz 1 mit § 26a (Lage vom 8. Dezember):** Ein früherer versperrter Versuch am Feiertag erlaubt dem Vollstreckungsorgan das Öffnen der Wohnungstür (`Vollzugsort25b.oeffnungTuer26a`), dem Verwalter nicht; eine andere Befugnis hat er wie das Vollstreckungsorgan. -/
theorem befugnis81_gegen_26a :
    Vollzugsort25b.oeffnungTuer26a (argKalender .offen) (Vollzugsort25b.musterLage26a (some ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩)) = some .besteht ∧
    befugnis81 (argKalender .offen) (.oeffnen26a (Vollzugsort25b.musterLage26a (some ⟨kt 2026 12 8, Uhrzeit.um 10 0⟩))) = some .ausgeschlossen ∧
    befugnis81 (argKalender .offen) (.sonstige .besteht) = some .besteht := by decide +kernel

/-- **§ 81 Abs 1 Satz 1 (für alle Kalender und Lagen):** Das Öffnen nach § 26a ist dem Verwalter in jeder möglichen Lage verwehrt. -/
theorem befugnis81_nie_26a (k : Fristkalender) (l : Vollzugsort25b.Lage26a) (a : Ausgang) (h : befugnis81 k (.oeffnen26a l) = some a) :
    a = .ausgeschlossen := by
  simp only [befugnis81, Option.map_eq_some_iff] at h
  obtain ⟨_, _, rfl⟩ := h
  rfl

/-- **§ 81 Abs 1 Satz 2 mit § 20 Abs 1 (für alle Arten):** Der Verwalter darf genau die Arten des erweiterten Exekutionspakets pfänden und verwerten, die keine Aufnahme des Vermögensverzeichnisses sind. -/
theorem pfaendung81_wie_20 (art : Exekutionsart19) :
    pfaendung81 art = .besteht ↔ (Exekutionspaket19.imErweitertenPaket20 art = true ∧ art ≠ .vermoegensverzeichnis) := by
  cases art <;> decide

/-- **§ 81 Abs 1 Satz 3 und 4, Abs 2 bis 4:** Pfandrechtsmitteilungen wirken als Zustellung, andere Mitteilungen nicht nach Satz 3; das Gericht stellt nur auf Ersuchen zu. Betreten der Wohnung ja, Räume Dritter nicht geregelt; Einsicht gewährt der Verpflichtete, Auskunft geben auch Bedienstete, soweit erforderlich; Rechtsgeschäfte mit Dritten, soweit die Aufgabe sie mit sich bringt; Ratenvereinbarung, außer der Gläubiger lehnte ab. -/
theorem befugnisse81_beispiele :
    zustellung81 .verwalter .forderung294 false = .besteht ∧ zustellung81 .verwalter .vermoegensrecht328 false = .besteht ∧
    zustellung81 .verwalter .sonstige true = .nichtGeregelt ∧
    zustellung81 .gericht .sonstige true = .besteht ∧ zustellung81 .gericht .forderung294 false = .nichtGeregelt ∧
    betreten81 .wohnung = .besteht ∧ betreten81 .liegenschaft = .besteht ∧ betreten81 .geschaeftsraum = .besteht ∧ betreten81 .dritter = .nichtGeregelt ∧
    mitwirkung81 .verpflichteter .einsicht .nein = .besteht ∧ mitwirkung81 .bediensteter .einsicht .ja = .nichtGeregelt ∧
    mitwirkung81 .bediensteter .auskunft .ja = .besteht ∧ mitwirkung81 .beauftragter .auskunft .offen = .offen ∧
    mitwirkung81 .verpflichteter .auskunft .nein = .nichtGeregelt ∧ mitwirkung81 .dritter .auskunft .ja = .nichtGeregelt ∧
    rechtsgeschaeft81 .dritter .ja = .besteht ∧ rechtsgeschaeft81 .dritter .offen = .offen ∧ rechtsgeschaeft81 .partei .ja = .nichtGeregelt ∧
    ratenvereinbarung81 false = .besteht ∧ ratenvereinbarung81 true = .nichtGeregelt := by decide

/-- **§ 81 Abs 5 Satz 1 (Rückwärtsfrist mit Feiertag):** Verwertung am Dienstag, 22. Dezember 2026. Nach dem Abstand endet die Frist rechnerisch am Dienstag, 8. Dezember (Feiertag), vorangehender Werktag Montag, 7. Dezember: am 7. Dezember bekanntgegeben `ja`, am 8. `offen`; nach den vollen Tagen endet sie am 7. Dezember (Werktag). Beide zusammen: am 7. Dezember `ja`, am 8. `offen`, am 9. `nein`; ohne Bekanntgabe `nein`. -/
theorem bekanntgabe81_feiertag :
    bekanntgabeEnde81 .abstand (argKalender .offen) (kt 2026 12 22) = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    bekanntgabeEnde81 .volleTage (argKalender .offen) (kt 2026 12 22) = .am (tagNr 2026 12 7) ∧
    bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 7)) = .ja ∧
    bekanntgegebenNach81 .abstand (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 8)) = .offen ∧
    bekanntgegebenNach81 .volleTage (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 8)) = .nein ∧
    bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 8)) = .offen ∧
    bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 9)) = .nein ∧
    bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) none = .nein := by decide +kernel

/-- **§ 81 Abs 5 Satz 1 an einem Werktag (Grenze):** Verwertung am Montag, 30. November 2026: nach dem Abstand rechtzeitig bis Montag, 16. November, am 17. nicht mehr; nach den vollen Tagen bis Sonntag, 15. November, ohne Vorverlegung, mit ihr bis Samstag, 14. November (der Samstag ist Werktag): am 15. November `offen`. -/
theorem bekanntgabe81_grenze :
    bekanntgegebenNach81 .abstand (argKalender .offen) (kt 2026 11 30) (some (kt 2026 11 16)) = .ja ∧
    bekanntgegebenNach81 .abstand (argKalender .offen) (kt 2026 11 30) (some (kt 2026 11 17)) = .nein ∧
    bekanntgegebenNach81 .volleTage (argKalender .offen) (kt 2026 11 30) (some (kt 2026 11 14)) = .ja ∧
    bekanntgegebenNach81 .volleTage (argKalender .offen) (kt 2026 11 30) (some (kt 2026 11 15)) = .offen ∧
    bekanntgegebenNach81 .volleTage (argKalender .offen) (kt 2026 11 30) (some (kt 2026 11 16)) = .nein := by decide +kernel

/-- **§ 81 Abs 5 Satz 2 und Abs 6 mit § 77 (für alle Aufträge und Wertungen):** Ein Erlös ist anzulegen: vom Verwalter, oder nach einem Auftrag zum Erlag, den Abs 6 nicht ausschließt, vom Gericht, soweit sich die Anlage empfiehlt (`Kosten74.anlage77`); nie beides. -/
theorem anlage81_mit_77 (a : Auftrag81) (w : Wertung) :
    (anlage81 a true = .besteht ∨ Kosten74.anlage77 (erlag81 a ≠ .ausgeschlossen) w = folgeWenn w) ∧
    ¬ (anlage81 a true = .besteht ∧ erlag81 a ≠ .ausgeschlossen) := by
  cases a <;> simp [anlage81, erlag81, Kosten74.anlage77]

/-- **§ 81 Abs 6 und 7:** Erlag nur aufgrund eines Auftrags auf Antrag des Gläubigers oder Verpflichteten (dann sagt Abs 6 allein nichts); von Amts wegen, ohne Auftrag oder auf Antrag eines anderen ausgeschlossen. Die Handlung eines Dritten kann unterbleiben, wenn der verlangte Vorschuss nicht erlegt ist und sie erforderlich ist. -/
theorem erlag81_beispiele :
    erlag81 .antragGlaeubiger = .nichtGeregelt ∧ erlag81 .antragVerpflichteter = .nichtGeregelt ∧ erlag81 .vonAmtsWegen = .ausgeschlossen ∧
    erlag81 .keiner = .ausgeschlossen ∧ erlag81 .antragSonstiger = .ausgeschlossen ∧
    anlage81 .keiner true = .besteht ∧ anlage81 .antragGlaeubiger true = .nichtGeregelt ∧ anlage81 .keiner false = .nichtGeregelt ∧
    unterbleiben81 .ja true false = .besteht ∧ unterbleiben81 .ja true true = .nichtGeregelt ∧
    unterbleiben81 .ja false false = .nichtGeregelt ∧ unterbleiben81 .offen true false = .offen ∧ unterbleiben81 .nein true false = .nichtGeregelt := by
  decide

/-- **§ 81 Abs 8 und 9:** Keine gesonderte Ermächtigung, außer das Gesetz bestimmt anderes. Allgemeine Bestimmungen gelten; der Verwalter darf abweichen, wenn der Schutz des Verpflichteten oder Dritter sie nicht gebietet; ist anderes angeordnet, sagt Abs 9 nichts. -/
theorem abs8_9_81_beispiele :
    ermaechtigung81 .nein = .ausgeschlossen ∧ ermaechtigung81 .ja = .nichtGeregelt ∧ ermaechtigung81 .offen = .offen ∧
    allgemein81 .nein false .nein = .besteht ∧ allgemein81 .nein true .nein = .ausgeschlossen ∧
    allgemein81 .nein true .ja = .besteht ∧ allgemein81 .nein true .offen = .offen ∧
    allgemein81 .ja true .nein = .nichtGeregelt ∧ allgemein81 .offen false .ja = .offen ∧ allgemein81 .offen true .nein = .ausgeschlossen := by
  decide

/-- **§ 81 Abs 9 Satz 2 mit § 25 Abs 3 (Fristende am Feiertag):** Vollzugsauftrag erhalten am 10. November 2026, vier Wochen: rechnerisches Ende am 8. Dezember (Feiertag), mit § 126 Abs 2 ZPO am 9. Dezember. Am 10. Dezember ist das Vollstreckungsorgan säumig; der Verwalter darf die Frist überschreiten, nach dem Vorbehalt nur, wenn der Schutz die Frist nicht gebietet. Vor dem Erhalt: `none`. -/
theorem vollzugsfrist81_feiertag :
    vollzugsfristNach81 .eigenstaendig .vollstreckungsorgan .ja (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .nein ∧
    vollzugsfristNach81 .eigenstaendig .vollstreckungsorgan .nein (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 9) = some .offen ∧
    vollzugsfristNach81 .eigenstaendig .verwalter .ja (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .ja ∧
    vollzugsfristNach81 .mitVorbehalt .verwalter .ja (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .nein ∧
    vollzugsfristNach81 .mitVorbehalt .verwalter .nein (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .ja ∧
    vollzugsfristNach81 .mitVorbehalt .verwalter .ja (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 8) = some .ja ∧
    vollzugsfristNach81 .mitVorbehalt .verwalter .offen (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .offen ∧
    vollzugsfristNach81 .eigenstaendig .verwalter .ja (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 11 9) = none := by
  decide +kernel

/-- **§ 81 Abs 9 Satz 2 (für alle Lesarten, Kalender und Tage):** Was für das Vollstreckungsorgan fristgerecht ist, ist es für den Verwalter auch; nach der eigenständigen Lesart ist für ihn jeder Tag ab Erhalt fristgerecht. -/
theorem vollzugsfrist81_verwalter (l : LesartFrist81) (s d : Wertung) (k : Fristkalender) (e t : KalenderTag)
    (h : vollzugsfristNach81 l .vollstreckungsorgan s k d e t = some .ja) :
    vollzugsfristNach81 l .verwalter s k d e t = some .ja ∧
    vollzugsfristNach81 .eigenstaendig .verwalter s k d e t = some .ja := by
  unfold vollzugsfristNach81 at h ⊢
  generalize Vollstreckungsorgan24.rechtzeitig25 k d e t = o at h ⊢
  cases o with
  | none => simp at h
  | some w =>
    simp only [Option.map_some, Option.some.injEq] at h ⊢
    subst h
    cases l <;> cases s <;> decide

/-- Muster: eine natürliche Person, bestellt am 1. Juli 2026. -/
def musterVerwalter81 : Verwalter79 := ⟨.natuerlichePerson, kt 2026 7 1⟩

/-- **§ 81a Abs 1 (Grenzen):** Bestellt am 1. Juli, zugestellt am 3. Juli 2026, Verfahren endet am 8. Dezember: am 2. Juli noch keine Befugnisse, am 3. Juli und am 8. Dezember ja, am 9. Dezember sagt Abs 1 nichts; Zustellung vor der Bestellung: `none`. -/
theorem befugt81a_grenzen :
    befugt81a musterVerwalter81 (kt 2026 7 3) (some (kt 2026 12 8)) (kt 2026 7 2) = some .ausgeschlossen ∧
    befugt81a musterVerwalter81 (kt 2026 7 3) (some (kt 2026 12 8)) (kt 2026 7 3) = some .besteht ∧
    befugt81a musterVerwalter81 (kt 2026 7 3) (some (kt 2026 12 8)) (kt 2026 12 8) = some .besteht ∧
    befugt81a musterVerwalter81 (kt 2026 7 3) (some (kt 2026 12 8)) (kt 2026 12 9) = some .nichtGeregelt ∧
    befugt81a musterVerwalter81 (kt 2026 7 3) none (kt 2027 1 4) = some .besteht ∧
    befugt81a musterVerwalter81 (kt 2026 7 1) none (kt 2026 7 1) = some .besteht ∧
    befugt81a musterVerwalter81 (kt 2026 6 30) none (kt 2026 7 3) = none := by decide

/-- **§ 81a Abs 1 Satz 3 mit § 1299 ABGB (für alle Übernahmen und Wertungen):** Muss der Verwalter nach § 1299 ABGB den Mangel der Kenntnisse vertreten (wer ohne Not freiwillig ein Geschäft mit Kunstkenntnissen übernimmt und sie nicht hat), handelt er nicht pflichtgemäß und haftet jedem Beteiligten für den verursachten Nachteil. -/
theorem sorgfalt81a_mit_1299 (u : ABGB.Sachverstaendige.Uebernahme) (h : u.ohneNotFreiwillig = true ∧ u.erfordertKunstkenntnisse = true ∧ u.mangel = true)
    (w umg selbst : Wertung) :
    pflichtgemaess81a umg selbst (sorgfalt81a u w) = .nein ∧
    haftung81a .beteiligter (Wertung.nicht (pflichtgemaess81a umg selbst (sorgfalt81a u w))) .ja .ja = .besteht := by
  have hv : u.vertrittMangel = true := by
    simp [ABGB.Sachverstaendige.Uebernahme.vertrittMangel, ABGB.Sachverstaendige.Uebernahme.gibtZuErkennen, h.1, h.2.1, h.2.2]
  simp only [sorgfalt81a, hv, ite_true]
  cases umg <;> cases selbst <;> decide

/-- **§ 81a Abs 2 mit § 81 Abs 5 (Haftung für die versäumte Bekanntgabe):** Verwertung am 22. Dezember 2026, Bekanntgabe erst am 9. Dezember (in keiner Zählweise rechtzeitig): pflichtwidrig, bei verursachtem Nachteil haftet der Verwalter dem Beteiligten; am 8. Dezember bleibt es offen; einem anderen gegenüber sagt Abs 2 nichts. -/
theorem haftung81a_bekanntgabe :
    haftung81a .beteiligter (Wertung.nicht (bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 9)))) .ja .ja = .besteht ∧
    haftung81a .beteiligter (Wertung.nicht (bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 8)))) .ja .ja = .offen ∧
    haftung81a .beteiligter (Wertung.nicht (bekanntgegeben81 (argKalender .offen) (kt 2026 12 22) (some (kt 2026 12 7)))) .ja .ja = .nichtGeregelt ∧
    haftung81a .beteiligter .ja .nein .ja = .nichtGeregelt ∧
    haftung81a .anderer .ja .ja .ja = .nichtGeregelt := by decide +kernel

/-- **§ 82 Abs 1 Satz 2 (Grenzen der Staffel, in Hundertstel Cent):** Bei 3 333,33 Euro ergibt die Staffel 499,9995 Euro (Mindestbetrag 500 Euro), bei 3 333,34 Euro 500,001 Euro. Ein Cent über 22 000, 100 000, 500 000 und 1 000 000 Euro trägt 10, 8, 5 und 1 Hundertstel Cent. -/
theorem staffel82_grenzen :
    staffel82 333333 = 4999995 ∧ regel82 333333 = 5000000 ∧ staffel82 333334 = 5000010 ∧ regel82 333334 = 5000010 ∧
    regel82 2200000 = 33000000 ∧ regel82 2200001 = 33000010 ∧
    regel82 10000000 = 111000000 ∧ regel82 10000001 = 111000008 ∧
    regel82 50000000 = 431000000 ∧ regel82 50000001 = 431000005 ∧
    regel82 100000000 = 681000000 ∧ regel82 100000001 = 681000001 ∧ regel82 0 = 5000000 := by decide +kernel

/-- **§ 82 Abs 1 Satz 2 (für alle Bemessungsgrundlagen):** Die Regelentlohnung beträgt nie weniger als 500 Euro und wächst mit der Bemessungsgrundlage. -/
theorem regel82_mindest_monoton (b c : Nat) (h : b ≤ c) : 5000000 ≤ regel82 b ∧ regel82 b ≤ regel82 c := by
  have mm : ∀ (x y g : Nat), x ≤ y → min x g ≤ min y g := fun x y g hxy =>
    Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) hxy, Nat.min_le_right _ _⟩
  have hs : staffel82 b ≤ staffel82 c := by
    unfold staffel82
    exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add
      (Nat.mul_le_mul_left _ (mm _ _ _ h))
      (Nat.mul_le_mul_left _ (mm _ _ _ (Nat.sub_le_sub_right h _))))
      (Nat.mul_le_mul_left _ (mm _ _ _ (Nat.sub_le_sub_right h _))))
      (Nat.mul_le_mul_left _ (mm _ _ _ (Nat.sub_le_sub_right h _)))) (Nat.sub_le_sub_right h _)
  exact ⟨Nat.le_max_right _ _, Nat.max_le.mpr ⟨Nat.le_trans hs (Nat.le_max_left _ _), Nat.le_max_right _ _⟩⟩

/-- **§ 82 Abs 2:** Erlös 10 000 Euro, an Dritte 1 000 Euro: Bemessungsgrundlage 9 000 Euro, Regelentlohnung 1 350 Euro; nichts an Dritte: 1 500 Euro; mehr an Dritte als erlöst: `none`. -/
theorem bemessung82_beispiele :
    bemessung82 1000000 100000 = some 900000 ∧ (bemessung82 1000000 100000).map regel82 = some 13500000 ∧
    (bemessung82 1000000 0).map regel82 = some 15000000 ∧ bemessung82 100000 100001 = none ∧ bemessung82 0 0 = some 0 := by decide

/-- **§ 82 Abs 3 (Lesarten):** Bemessungsgrundlage als Verwalter 2 000 Euro (Staffel 300 Euro), als Zwangsverwalter 100 Euro nach der Staffel: zusammen 500 Euro (der Mindestbetrag einmal für beide), als Verwalter 600 Euro (500 und 100). Bei hohen Beträgen weichen die Lesarten nicht ab. -/
theorem auchZwangsverwalter82_lesarten :
    auchZwangsverwalter82 .zusammen 200000 1000000 = 5000000 ∧ auchZwangsverwalter82 .alsVerwalter 200000 1000000 = 6000000 ∧
    auchZwangsverwalter82 .zusammen 2200000 1000000 = 34000000 ∧ auchZwangsverwalter82 .alsVerwalter 2200000 1000000 = 34000000 := by decide

/-- **§ 82 Abs 3 (für alle Beträge):** Der Mindestbetrag steht in beiden Lesarten höchstens einmal zu: das Ergebnis liegt nie über der Summe von Staffel, Zwangsverwalterentlohnung und einmal 500 Euro, und nie unter 500 Euro. -/
theorem auchZwangsverwalter82_einmal (l : Lesart82) (b z : Nat) :
    auchZwangsverwalter82 l b z ≤ staffel82 b + z + 5000000 ∧ 5000000 ≤ auchZwangsverwalter82 l b z ∧
    auchZwangsverwalter82 .zusammen b z ≤ auchZwangsverwalter82 .alsVerwalter b z := by
  cases l <;> simp only [auchZwangsverwalter82, regel82] <;> omega

/-- **§ 82 Abs 4 und 5:** Auslagen für Dritte ohne Zustimmung ausgeschlossen, mit ihr sagt Abs 4 nichts; beim Sachverständigen zur Schätzung greift die Bedingung nicht. Vorschüsse auf Antrag, soweit angemessen. -/
theorem auslagen82_beispiele :
    auslagenDritte82 false false = .ausgeschlossen ∧ auslagenDritte82 false true = .nichtGeregelt ∧ auslagenDritte82 true false = .nichtGeregelt ∧
    vorschuss82 true .ja = .besteht ∧ vorschuss82 true .offen = .offen ∧ vorschuss82 false .ja = .nichtGeregelt := by decide

/-- **§§ 82a und 82b (Lesarten, abgerundet):** Bemessungsgrundlage 10 000 Euro (Regel 1 500 Euro): die Regel zuzusprechen, wenn keine Abweichung geboten ist, sonst offen. 2 000 Euro: bei gebotener oder offener Erhöhung offen, ohne sie nicht geregelt, auch wenn eine Minderung geboten ist; 1 000 Euro spiegelbildlich mit der Minderung. 400 Euro bei Bemessungsgrundlage 0 (Regel 500 Euro): nach ‚Mindestbetrag bleibt‘ ausgeschlossen, sonst offen (Minderung geboten) oder nicht geregelt (nicht geboten); zusammen in beiden Fällen `offen`. -/
theorem zuspruch82_beispiele :
    zuspruch82 .ab 1000000 150000 .nein .nein = .besteht ∧ zuspruch82 .ab 1000000 150000 .ja .nein = .offen ∧
    zuspruch82 .ab 1000000 150000 .nein .offen = .offen ∧
    zuspruch82 .ab 1000000 200000 .ja .nein = .offen ∧ zuspruch82 .ab 1000000 200000 .offen .nein = .offen ∧
    zuspruch82 .ab 1000000 200000 .nein .ja = .nichtGeregelt ∧
    zuspruch82 .ab 1000000 100000 .nein .ja = .offen ∧ zuspruch82 .ab 1000000 100000 .nein .offen = .offen ∧
    zuspruch82 .ab 1000000 100000 .ja .nein = .nichtGeregelt ∧
    zuspruchNach82 .mindestBleibt .ab 0 40000 .nein .ja = .ausgeschlossen ∧ zuspruchNach82 .unterschreitbar .ab 0 40000 .nein .ja = .offen ∧
    zuspruchNach82 .unterschreitbar .ab 0 40000 .nein .nein = .nichtGeregelt ∧
    zuspruch82 .ab 0 40000 .nein .ja = .offen ∧ zuspruch82 .ab 0 40000 .nein .nein = .offen ∧
    zuspruch82 .ab 0 50000 .nein .nein = .besteht := by decide

/-- **§ 82b, Lesart ‚Mindestbetrag bleibt‘ (Grenze):** Bemessungsgrundlage 10 000 Euro, Minderung geboten: genau 500 Euro bleiben offen (Bemessung), 499,99 Euro sind ausgeschlossen; nach der anderen Lesart ist auch dieser Betrag offen. -/
theorem zuspruch82_mindest_grenze :
    zuspruchNach82 .mindestBleibt .ab 1000000 50000 .nein .ja = .offen ∧
    zuspruchNach82 .mindestBleibt .ab 1000000 49999 .nein .ja = .ausgeschlossen ∧
    zuspruchNach82 .unterschreitbar .ab 1000000 49999 .nein .ja = .offen := by decide

/-- **§ 82 Abs 1 Satz 2 (Rundung, Grenzen):** Über 1 000 000 Euro trägt jeder Cent einen Hundertstel Cent: Bei 1 000 000,00 Euro ist die Regel 6 810 000 Cent in allen Rundungen; ein Cent mehr rundet nur auf; 49 Cent mehr runden kaufmännisch ab, 50 Cent mehr auf. Bei Bemessungsgrundlage 0 ist die Regel in jeder Rundung der Mindestbetrag von 500 Euro. -/
theorem regelCent82_grenzen :
    regelCent82 .auf 100000000 = 6810000 ∧ regelCent82 .auf 100000001 = 6810001 ∧ regelCent82 .ab 100000001 = 6810000 ∧
    regelCent82 .kaufmaennisch 100000049 = 6810000 ∧ regelCent82 .kaufmaennisch 100000050 = 6810001 ∧
    regelCent82 .ab 100000099 = 6810000 ∧ regelCent82 .ab 100000100 = 6810001 ∧
    regelCent82 .ab 0 = 50000 ∧ regelCent82 .auf 0 = 50000 ∧ regelCent82 .kaufmaennisch 0 = 50000 := by decide

/-- **§ 82 Abs 1 Satz 2 (Rundung, Beispiel):** Bemessungsgrundlage 10 000,01 Euro: die Staffel ergibt 1 500,0015 Euro. Abgerundet und kaufmännisch gerundet ist die Regel 1 500,00 Euro, aufgerundet 1 500,01 Euro. 1 500,00 Euro ohne gebotene Abweichung: abgerundet und kaufmännisch zuzusprechen, aufgerundet eine Verminderung, über die § 82 ohne gebotene Minderung nichts sagt (nicht ausgeschlossen). -/
theorem zuspruch82_rundung :
    regel82 1000001 = 15000015 ∧ regelCent82 .ab 1000001 = 150000 ∧ regelCent82 .kaufmaennisch 1000001 = 150000 ∧
    regelCent82 .auf 1000001 = 150001 ∧
    zuspruch82 .ab 1000001 150000 .nein .nein = .besteht ∧ zuspruch82 .kaufmaennisch 1000001 150000 .nein .nein = .besteht ∧
    zuspruch82 .auf 1000001 150000 .nein .nein = .nichtGeregelt ∧ zuspruch82 .auf 1000001 150001 .nein .nein = .besteht := by decide

/-- **§ 82 Abs 1 Satz 1:** Entlohnung 1 350 Euro, Umsatzsteuer 270 Euro, Barauslagen 50 Euro: Anspruch 1 670 Euro; ohne Umsatzsteuer und Barauslagen die Entlohnung allein. -/
theorem anspruch82_beispiel :
    Anspruch82.gesamt ⟨135000, 27000, 5000⟩ = 167000 ∧ Anspruch82.gesamt ⟨135000, 0, 0⟩ = 135000 := by decide

/-- **§§ 82 bis 82b (für alle Lesarten, Rundungen, Bemessungsgrundlagen und Beträge):** Ist weder eine Erhöhung noch eine Verminderung geboten, ist genau die Regelentlohnung zuzusprechen (`besteht`); ein anderer Betrag ab 500 Euro ist nicht ausgeschlossen, über ihn sagt der Text nichts (kein Umkehrschluss aus ‚in der Regel‘). -/
theorem zuspruch82_ohne_umstaende (l : Lesart82b) (r : Rundung82) (b betrag : Nat) :
    (zuspruchNach82 l r b betrag .nein .nein = .besteht ↔ betrag = regelCent82 r b) ∧
    (50000 ≤ betrag → betrag ≠ regelCent82 r b → zuspruchNach82 l r b betrag .nein .nein = .nichtGeregelt) := by
  unfold zuspruchNach82
  refine ⟨?_, fun h1 h2 => ?_⟩
  · by_cases h : betrag = regelCent82 r b
    · simp [h, Wertung.oder]
    · simp only [h, ite_false, iff_false]
      cases l <;> by_cases h3 : regelCent82 r b < betrag <;> by_cases h4 : betrag < 50000 <;> simp [h3, h4]
  · have h4 : ¬ betrag < 50000 := Nat.not_lt.mpr h1
    cases l <;> by_cases h3 : regelCent82 r b < betrag <;> simp [h2, h3, h4]

/-- **§§ 82a und 82b (für alle Lesarten, Rundungen, Bemessungsgrundlagen, Beträge und Wertungen):** Richtung getrennt: Über einem Betrag über der Regel entscheidet nur die Wertung der Erhöhung (§ 82a), über einem darunter nur die der Verminderung (§ 82b); ohne die gebotene Erhöhung ist ein höherer Betrag ‚nicht geregelt‘. Zuzusprechen (`besteht`) ist nie ein anderer Betrag als die Regel. -/
theorem zuspruch82_richtung (l : Lesart82b) (r : Rundung82) (b betrag : Nat) (e e' m m' : Wertung) :
    (regelCent82 r b < betrag →
      zuspruchNach82 l r b betrag e m = zuspruchNach82 l r b betrag e m' ∧ zuspruchNach82 l r b betrag .nein m = .nichtGeregelt) ∧
    (betrag < regelCent82 r b → zuspruchNach82 l r b betrag e m = zuspruchNach82 l r b betrag e' m) ∧
    (zuspruchNach82 l r b betrag e m = .besteht → betrag = regelCent82 r b) := by
  unfold zuspruchNach82
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have h1 : betrag ≠ regelCent82 r b := Nat.ne_of_gt h
    simp [h1, h]
  · have h1 : betrag ≠ regelCent82 r b := Nat.ne_of_lt h
    have h2 : ¬ regelCent82 r b < betrag := Nat.not_lt.mpr (Nat.le_of_lt h)
    simp [h1, h2]
  · by_cases h1 : betrag = regelCent82 r b
    · exact h1
    · simp only [h1, ite_false] at h
      split at h
      · split at h <;> simp_all
      · split at h
        · simp at h
        · split at h <;> simp_all

/-- **§ 82c (Fristende am Feiertag):** Rekurs zugestellt am 24. November 2026: Rekursbeantwortung am Tag der Zustellung sowie am 8. und 9. Dezember rechtzeitig (§ 126 Abs 2 ZPO), am 10. Dezember verspätet. Die Rekursschrift ist zuzustellen; Kostenersatz ausgeschlossen. Gläubiger und Verpflichteter sind einzuvernehmen. -/
theorem rekurs82c_feiertag :
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 11 24) .beantwortung = .besteht ∧
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) .beantwortung = .besteht ∧
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 12 9) .beantwortung = .besteht ∧
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) .beantwortung = .ausgeschlossen ∧
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) .zustellung = .besteht ∧
    rekurs82c (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) .kostenersatz = .ausgeschlossen ∧
    einvernahme82c .betreibenderGlaeubiger = .besteht ∧ einvernahme82c .verpflichteter = .besteht ∧
    einvernahme82c .anderer = .nichtGeregelt := by decide +kernel

/-- **§ 82c Abs 2 Satz 3, Ende an einem Werktag:** Rekurs zugestellt am Mittwoch, 25. 11. 2026: Beantwortung am 9. 12. rechtzeitig, am 10. 12. verspätet. Bindet die Länge der Frist. -/
theorem rekurs82c_werktag :
    rekurs82c (argKalender .offen) (kt 2026 11 25) (kt 2026 12 9) .beantwortung = .besteht ∧
    rekurs82c (argKalender .offen) (kt 2026 11 25) (kt 2026 12 10) .beantwortung = .ausgeschlossen := by decide +kernel

/-- **§ 82c Abs 2 Satz 3, Ende am Karfreitag:** Rekurs zugestellt am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Beantwortung am 7. 4. rechtzeitig. -/
theorem rekurs82c_karfreitag :
    rekurs82c (argKalender .offen) (kt 2026 3 20) (kt 2026 4 7) .beantwortung = .besteht := by
  decide +kernel

/-- **§ 82c Abs 1 und Abs 2 Satz 1 (für alle Zeitpunkte):** Die Pflicht des Verwalters ist nur bei Geltendmachung zugleich mit der Rechnungslegung erfüllt. Das Gericht hat dennoch über jeden Anspruch gemeinsam mit der Rechnung zu entscheiden, der vor dieser Entscheidung geltend gemacht ist, auch über einen später geltend gemachten; über einen erst nach ihr oder nie geltend gemachten sagt § 82c nichts. -/
theorem gemeinsam82c_ohne_zugleich (g : Geltendmachung82c) :
    (pflicht82c g = .ja ↔ g = .zugleich) ∧ pflicht82c g ≠ .offen ∧
    (gemeinsam82c g = .besteht ↔ (g = .zugleich ∨ g = .spaeter)) ∧
    (gemeinsam82c g = .nichtGeregelt ↔ (g = .nachEntscheidung ∨ g = .keine)) ∧
    (pflicht82c g = .ja → gemeinsam82c g = .besteht) := by
  cases g <;> decide

/-- **§ 82c Abs 2 Satz 3 (für alle Kalender und Tage):** Eine Rekursbeantwortung am Tag der Zustellung des Rekurses ist rechtzeitig (`Verwalter79.zustelltag_rechtzeitig79`). -/
theorem rekurs82c_zustelltag (k : Fristkalender) (z : KalenderTag) : rekurs82c k z z .beantwortung = .besteht := by
  simp [rekurs82c, Verwalter79.zustelltag_rechtzeitig79, befugnis]

/-- **§ 82c Abs 2 Satz 2 und 3 mit § 65 Abs 3 Z 3 (für alle Sichten, Wertungen, Kalender und Tage):** § 82c ordnet die Zweiseitigkeit an: Die Rekursschrift ist zuzustellen, und § 65 Abs 3 schließt das zweiseitige Verfahren für einen in der EO angeordneten Fall nicht aus (`Rekurs65.zweiseitig65`), anders als für eine andere Entscheidung. -/
theorem zweiseitig82c_mit_65 (s : Zustaendigkeit5b.Sicht5b) (w : Wertung) (k : Fristkalender) (z e : KalenderTag) :
    rekurs82c k z e .zustellung = .besteht ∧ Rekurs65.zweiseitig65 s .angeordnet w ≠ .ausgeschlossen ∧
    Rekurs65.zweiseitig65 s .anderer w = .ausgeschlossen := by
  cases s <;> simp [rekurs82c, Rekurs65.zweiseitig65]

/-- **§ 82c Abs 2 Satz 4 gegen § 78 (für alle Ausgänge der ZPO, Kalender und Tage):** Ohne abweichende Anordnung der EO gäbe § 78 Abs 1 (`Kosten74.sinngemaess78`) jeden Ausgang der ZPO über den Kostenersatz weiter; mit der Anordnung des § 82c Abs 2 Satz 4 sagt § 78 nichts, und der Kostenersatz im Rekursverfahren ist `ausgeschlossen`. -/
theorem kostenersatz82c_gegen_78 (r : Ausgang) (k : Fristkalender) (z e : KalenderTag) :
    Kosten74.sinngemaess78 .sonstige .nein r = r ∧ Kosten74.sinngemaess78 .sonstige .ja r = .nichtGeregelt ∧
    rekurs82c k z e .kostenersatz = .ausgeschlossen := by
  refine ⟨?_, ?_, rfl⟩ <;> cases r <;> decide

end AustrianLawLean.EO.Taetigkeit81
