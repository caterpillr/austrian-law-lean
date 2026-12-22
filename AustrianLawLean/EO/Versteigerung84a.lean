import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Ediktsdatei71
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.StGB.Exekutionsdelikte
import AustrianLawLean.ABGB.UnerlaubterZweck
import AustrianLawLean.EO.Verwalter79

/-!
# Verwertung, Versteigerung und Verteilung (§§ 84a, 85, 86, 87, 87a, 87b EO)

Das Modul erfasst den Siebenten Titel der EO: den Verweis auf die Bestimmungen über die Zwangsverwaltung von Liegenschaften, die Verwertung beweglicher Sachen und die Exekution auf Geldforderungen (§ 84a), die Versteigerung mit Edikt, Schätzung, geringstem Gebot, Versteigerungsstufen, Ausschluss vom Bieten, Vertretung, Zulassung und Bindung der Anbote, Fortsetzung und Zuschlag (§ 85), die unzulässigen Bieterabsprachen mit Ungültigkeit, Rückforderung, Ordnungsstrafe und Ausschluss vom Bieten (§ 86), die Verteilungstagsatzung mit Edikt, Ladung und Verweis (§ 87), die Pflichten des Verwalters bei der Verteilung (§ 87a; der Verwalter als `Verwalter79.Art79`) und den Eintritt des Erstehers in Verträge mit Dritten (§ 87b). Das Edikt rechnet über `EO.Ediktsdatei71` (das Versteigerungsedikt nach § 71 Abs 2), die Ordnungsstrafe wird mit `ZPO.Strafen220` und der sinngemäßen Anwendung nach § 78 (`EO.Kosten74`) verglichen, die Bieterabsprache mit § 292c StGB (`StGB.Exekutionsdelikte`) und die Rückforderung mit § 1174 ABGB (`ABGB.UnerlaubterZweck`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 84a (`NOR40233626`), § 85 (`NOR40233627`), § 86 (`NOR40233628`), § 87 (`NOR40233594`), § 87a (`NOR40233629`), § 87b (`NOR40233630`).

Zitate:
* **§ 84a EO:**
  * § 84a Satz 1: „Soweit dieses Gesetz nichts anderes bestimmt, sind“
  * § 84a Z 1: „auf die Zwangsverwaltung von beweglichem Vermögen die Bestimmungen über die Zwangsverwaltung von Liegenschaften,“
  * § 84a Z 2: „auf die Verwertung von beweglichem Vermögen die Bestimmungen über die Verwertung von beweglichen Sachen und“
  * § 84a Z 3: „auf die Überweisung zur Einziehung die Bestimmungen über die Exekution auf Geldforderungen“
  * § 84a Schlussteil: „anzuwenden.“
* **§ 85 EO:**
  * § 85 Abs 1: „Der Versteigerungstermin ist öffentlich; er ist mit Edikt bekanntzumachen.“
  * § 85 Abs 2 Satz 1: „Die zu versteigernden Sachen sind zu schätzen.“
  * § 85 Abs 2 Satz 2: „Das geringste Gebot ist der halbe Schätzwert, bei Gold- und Silbersachen zumindest der Metallwert.“
  * § 85 Abs 2 Satz 3: „Gebote unter dem geringsten Gebot dürfen bei der Versteigerung nicht berücksichtigt werden.“
  * § 85 Abs 2 Satz 4: „Wird das geringste Gebot nicht erreicht, so darf der Zuschlag nicht erteilt werden.“
  * § 85 Abs 3 Satz 1: „Das Gericht kann bei der Versteigerung, außer bei der Versteigerung im Internet, Versteigerungsstufen vorgeben.“
  * § 85 Abs 3 Satz 2: „Die Versteigerungsstufen dürfen höchstens fünf, bei einem geringsten Gebot bis zu 100 000 Euro höchstens zehn Prozent des Schätzwerts betragen.“
  * § 85 Abs 4 Satz 1: „Die den Termin leitende Person, der Schriftführer, die Person, die die Schätzung vorgenommen hat, die Bediensteten der Auktionshalle und des Versteigerungshauses sowie der Verpflichtete sind vom Bieten im eigenen und im fremden Namen ausgeschlossen.“
  * § 85 Abs 4 Satz 2: „Vertreter des Verpflichteten sind zum Bieten nicht zuzulassen.“
  * § 85 Abs 5 Satz 1: „Anbote eines Vertreters dürfen nur zugelassen werden, wenn dessen Vertretungsbefugnis durch öffentliche Urkunden oder durch öffentlich beglaubigte Vollmacht nachgewiesen ist.“
  * § 85 Abs 5 Satz 2: „Diese Urkunden sind zum Gerichtsakt zu nehmen.“
  * § 85 Abs 5 Satz 3: „Bei Vorliegen erheblicher Gründe ist auf Antrag der Name des Vollmachtgebers erst nach Schluss der Versteigerung öffentlich bekannt zu geben.“
  * § 85 Abs 5 Satz 4: „Schreitet als Bevollmächtigter ein Rechtsanwalt oder Notar ein, so ersetzt die Berufung auf die ihm erteilte Bevollmächtigung deren urkundlichen Nachweis.“
  * § 85 Abs 6: „Anbote, die den gesetzlichen Anforderungen nicht entsprechen, sind nicht zuzulassen.“
  * § 85 Abs 7 Satz 1: „Jeder Bieter, dessen Anbot von der den Termin leitenden Person zugelassen wurde, bleibt an dasselbe gebunden, bis ein höheres Anbot abgegeben wird.“
  * § 85 Abs 7 Satz 2: „Durch Einstellung des Verfahrens wird der Bieter von seiner Verpflichtung frei.“
  * § 85 Abs 8 Satz 1: „Die Versteigerung ist fortzusetzen, solange höhere Anbote abgegeben werden.“
  * § 85 Abs 8 Satz 2: „Auf Verlangen eines oder mehrerer Bieter kann eine kurze Überlegungsfrist bewilligt werden.“
  * § 85 Abs 9 Satz 1: „Der Zuschlag an den Meistbietenden hat zu erfolgen und die Versteigerung ist zu schließen, wenn ungeachtet einer zweimaligen Aufforderung kein höheres Anbot abgegeben wird und der Meistbietende bei der Versteigerung unbeweglicher Sachen das Vadium erlegt hat.“
  * § 85 Abs 9 Satz 2: „Vor dem Schluss der Versteigerung hat die den Termin leitende Person das letzte Anbot noch einmal bekannt zu geben.“
  * § 85 Abs 9 Satz 3: „Der Schluss der Versteigerung ist zu verkünden.“
* **§ 86 EO:**
  * § 86 Abs 1 Satz 1: „Vereinbarungen, wonach jemand verspricht, bei einer Versteigerung als Mitbieter nicht zu erscheinen oder nur bis zu einem bestimmten Preis oder sonst nur nach einem gegebenen Maßstab oder gar nicht mitzubieten, sind ungültig.“
  * § 86 Abs 1 Satz 2: „Die für die Erfüllung dieses Versprechens zugesicherten Beträge, Geschenke oder andere Vorteile können nicht eingeklagt werden.“
  * § 86 Abs 1 Satz 3: „Was dafür wirklich gezahlt oder übergeben worden ist, kann zurückgefordert werden.“
  * § 86 Abs 2: „Das Gericht kann über eine Person, die während des Versteigerungsverfahrens Vereinbarungen im Sinn des Abs. 1 schließt oder zu schließen versucht, eine Ordnungsstrafe bis zu 10 000 Euro verhängen.“
  * § 86 Abs 3: „Eine Person, die vor oder während des Versteigerungstermins Vereinbarungen im Sinn des Abs. 1 schließt oder zu schließen versucht, kann vom Bieten ausgeschlossen werden.“
* **§ 87 EO:**
  * § 87 Abs 1 Satz 1: „Zur Verteilung des Erlöses ist vom Exekutionsgericht von Amts wegen eine Verteilungstagsatzung anzuberaumen, sofern nichts anderes bestimmt ist.“
  * § 87 Abs 1 Satz 2: „Der Termin ist mit Edikt bekannt zu machen.“
  * § 87 Abs 1 Satz 3: „Zur Tagsatzung sind der Verpflichtete und alle aus den Akten ersichtlichen, noch nicht vollständig befriedigten Gläubiger zu laden.“
  * § 87 Abs 2: „Das Exekutionsgericht hat, soweit dieses Gesetz nichts anderes bestimmt, bei der Verteilung der bei einer Zwangsverwaltung erzielten Erträgnisse nach den Bestimmungen über die Zwangsverwaltung von Liegenschaften, bei der Verteilung des Erlöses aus der Verwertung nach den Bestimmungen über die Exekution auf bewegliche Sachen vorzugehen.“
* **§ 87a EO:**
  * § 87a Satz 1: „Der Verwalter hat einen Verteilungsentwurf zu erstellen und den Verteilungsbeschluss des Exekutionsgerichts auszuführen.“
  * § 87a Satz 2: „Er hat den Vollzug der Verteilung dem Gericht nachzuweisen.“
* **§ 87b EO:**
  * § 87b Satz 1: „Mit Erteilung des Zuschlags tritt der Ersteher in solche Verträge mit Dritten ein, von deren Bestand die Funktion und der Wert des Vermögensobjekts maßgeblich abhängt.“
  * § 87b Satz 2: „Das Exekutionsgericht hat auf Antrag den Eintritt des Erstehers nach Einvernehmung des Dritten festzustellen.“
  * § 87b Satz 3: „Der Vertragsübergang berechtigt den Dritten nicht zur Kündigung, sofern ihm die Fortsetzung des Vertrags mit dem Ersteher zumutbar ist; unberührt bleiben sonstige vereinbarte oder gesetzliche Gründe für eine Vertragsbeendigung.“

Verglichene Bestimmungen anderer Gesetze (nur zitiert, Wortlaut in ihren Modulen): § 71 EO (`EO.Ediktsdatei71`), § 78 EO (`EO.Kosten74`), § 220 Abs 1 ZPO (`ZPO.Strafen220`), § 292c StGB (`StGB.Exekutionsdelikte`), § 1174 ABGB (`ABGB.UnerlaubterZweck`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 84a (6 Treffer, alle gelesen), § 85 (0 Treffer), § 86 (4 Treffer, alle gelesen), § 87 (54 Treffer; nur die ersten zehn gelesen, die übrigen 44 nicht gelesen), § 87a (0 Treffer), § 87b (0 Treffer). Nicht abgefragt: VwGH und VfGH. Die §§ 84a bis 87b gelten in dieser Fassung seit dem 1. 7. 2021 (BGBl. I Nr. 86/2021, laut RIS); alle gelesenen Rechtssätze ergingen zu der früheren Gliederung, in der dieselben Nummern die Vollstreckbarerklärung ausländischer Exekutionstitel (§§ 84a, 86) und die zwangsweise Pfandrechtsbegründung (§§ 87 ff, so RS0002034 selbst) regelten. Keiner betrifft den geltenden Text; keiner ist modelliert, keiner begründet eine Spannung. Rechtssätze im Wortlaut:
* § 84a, OGH **RS0114023** (`ECLI:AT:OGH0002:2000:RS0114023`, 3Ob78/00t; 3Ob287/99y; 3Ob189/04x; 3Ob205/04z; 3Ob76/05f; 3Ob49/06m; 3Ob233/06w; 3Ob157/07w; 3Ob35/08f; 3Ob40/09t; 3Ob101/09p; 3Ob251/09x; 3Ob119/10m; 3Ob38/12b; 3Ob46/13f; 3Ob149/13b; 3Ob157/15g; 3Ob208/15g; 3Ob11/16p; 3Ob119/16w; 3Ob32/17b; 3Ob148/18p; 3Ob137/20y; 3Ob66/26s; 2026-09-29): »Hat das Erstgericht sowohl den Antrag auf Vollstreckbarerklärung als auch den damit gemäß § 84a Abs 1 EO verbundenen Exekutionsantrag abgewiesen und hat das Rekursgericht diese Entscheidung zur Gänze bestätigt, ist der Revisionsrekurs dagegen in analoger Anwendung des § 84 Abs 6 EO auch zulässig, wenn und soweit er sich gegen die Abweisung des Exekutionsantrags richtet.« Einordnung: Rechtssatz zu früherer Fassung (§ 84a Abs 1 und § 84 Abs 6 der früheren Gliederung: Vollstreckbarerklärung); der geltende § 84a hat keine Absätze und regelt den Verweis bei der Verwertung. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84a, OGH **RS0122979** (`ECLI:AT:OGH0002:2007:RS0122979`, 3Ob167/07s; 2007-12-19): »Die Exekutionsbewilligung setzt die Rechtskraft der Vollstreckbarerklärung nicht voraus, wohl aber deren zumindest gleichzeitige Erteilung. Für den Fall der gemeinsamen Anfechtung von Vollstreckbarerklärung und Exekutionsbewilligung folgt daraus, dass das Fehlen einer Voraussetzung für die Vollstreckbarerklärung zur Aufhebung auch der mitbekämpften Exekutionsbewilligung führen muss.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung mit Exekutionsbewilligung); betrifft den geltenden § 84a nicht. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 84a, OGH **RS0119821** (`ECLI:AT:OGH0002:2005:RS0119821`, 1Ob1/05m; 1Ob4/04b; 2005-03-15): »Ein Unterhaltsschuldner, gegen den der Präsident des Oberlandesgerichts geleistete Unterhaltsvorschüsse mangels schuldbefreiender Zahlungen gemäß § 31 Abs 1 UVG zwangsweise hereinbringt, kann im Rekurs gegen die Exekutionsbewilligung in analoger Anwendung des § 84 EO einwenden, der ausländische Exekutionstitel, der der Gewährung von Unterhaltsvorschüssen zugrunde liege, sei in Österreich nicht vollstreckbar; in diesem Fall ist auch § 84a Abs 2 EO analog anzuwenden.« Einordnung: Rechtssatz zu früherer Fassung (§ 84 und § 84a Abs 2 der früheren Gliederung, ausländische Titel); betrifft den geltenden § 84a nicht. Nicht modelliert.
* § 84a, OGH **RS0113114** (`ECLI:AT:OGH0002:2000:RS0113114`, 3Ob1/00v; 2000-01-12): »Eine Verwertung der Fahrnisse vor Rechtskraft der Entscheidung über den Antrag auf Vollstreckbarerklärung kommt nicht in Betracht, weil das Exekutionsgericht nach § 84a Abs 2 EO bis dahin von Amts wegen mit dem Vollzug von Verwertungshandlungen innezuhalten hat.« Einordnung: Rechtssatz zu früherer Fassung (§ 84a Abs 2 der früheren Gliederung: Innehalten mit der Verwertung bis zur Rechtskraft der Vollstreckbarerklärung); der geltende § 84a hat keinen Abs 2. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 84a, OGH **RS0105495** (`ECLI:AT:OGH0002:1996:RS0105495`, 3Ob2097/96w; 3Ob2098/96t; 3Ob345/97z; 3Ob312/98y; 1998-12-16): »Werden gemäß § 84 a Abs 1 EO idF EO-Nov 1995 die Vollstreckbarerklärung und die Exekutionsbewilligung in einer Entscheidung getroffen und ausgefertigt, so gilt für beide die vierwöchige Rekursfrist.« Einordnung: Rechtssatz zu früherer Fassung (ausdrücklich zur Fassung der EO-Novelle 1995); betrifft den geltenden § 84a nicht. Gerechnet in `Vollstreckbarerklaerungsrekurs411`.
* § 84a, OGH **RS0109099** (`ECLI:AT:OGH0002:1997:RS0109099`, 3Ob357/97i; 1997-12-17): »Erteilt ein örtlich unzuständiges Gericht die Vollstreckbarerklärung und bewilligt gleichzeitig Fahrnisexekution und Forderungsexekution, so sind diese Exekutionsbewilligungen anläßlich der Aufhebung des Beschlusses des Erstgerichtes durch das Rekursgericht und Überweisung der Exekutionssache gemäß § 44 JN an das örtlich zuständige Gericht nicht aufrechtzuerhalten.« Einordnung: Rechtssatz zu früherer Fassung (Vollstreckbarerklärung und örtliche Zuständigkeit); betrifft den geltenden § 84a nicht. Gerechnet in `Vollstreckbarerklaerungsverfahren409`.
* § 86, OGH **RS0121017** (`ECLI:AT:OGH0002:2006:RS0121017`, 3Ob211/05h; 3Ob214/06a; 3Ob154/10h; 3Ob69/11k; 3Ob232/14k; 3Ob91/19g; 3Ob198/20v; 2021-01-20): »Das in den §§ 79 ff EO geregelte Verfahren zur Vollstreckbarerklärung und Anerkennung von Akten und Urkunden, die im Ausland errichtet wurden, ist durch zwischenstaatliche Vereinbarungen, die aufgrund der Subsidiaritätsklausel des § 86 EO Vorrang genießen, überlagert. Maßgebend sind somit die in diesen zwischenstaatlichen Vereinbarungen festgelegten Anerkennungs- und Versagungsgründe.« Einordnung: Rechtssatz zu früherer Fassung (§ 86 als Subsidiaritätsklausel der Vollstreckbarerklärung); der geltende § 86 regelt die unzulässigen Bieterabsprachen. Gerechnet in `Vollstreckbarerklaerung403`.
* § 86, OGH **RS0119480** (`ECLI:AT:OGH0002:2004:RS0119480`, 3Ob189/04x; 3Ob23/05m; 3Ob209/05i; 3Ob233/06w; 3Ob248/11h; 3Ob91/19g; 2019-08-29): »Der im § 86 EO idFd EO-Novelle 2000 angeordnete Vorrang der Rechtsakte der Europäischen Union vor den Bestimmungen der §§ 79 ff EO gilt auch für das Verfahrensrecht.« Einordnung: Rechtssatz zu früherer Fassung (ausdrücklich zur Fassung der EO-Novelle 2000); betrifft den geltenden § 86 nicht. Gerechnet in `Vollstreckbarerklaerung403`.
* § 86, OGH **RS0118556** (`ECLI:AT:OGH0002:2003:RS0118556`, 3Ob93/03b; 3Ob91/19g; 2019-08-29): »Der in § 86 EO genannte Vorrang bezieht sich nicht nur auf die Voraussetzungen der Vollstreckbarerklärung und die Versagungsgründe, sondern auch auf die Verfahrensvorschriften. Das LGVÜ (ebenso das EuGVÜ), das im zweiten Abschnitt die Vollstreckung von Entscheidungen aus anderen Vertragsstaaten regelt, geht somit den entsprechenden innerstaatlichen Vorschriften der §§ 79 ff EO vor.« Einordnung: Rechtssatz zu früherer Fassung (Vorrang des LGVÜ und EuGVÜ vor den §§ 79 ff der früheren Gliederung); betrifft den geltenden § 86 nicht. Nicht modelliert.
* § 86, LG für ZRS Graz (Gericht zweiter Instanz) **RGZ0000028** (`ECLI:AT:LG00638:2008:RGZ0000028`, 4R268/08y; 2008-11-12): »Der Verlustschein infolge Pfändung (Art 149 SchKG) ist keine vollstreckbare öffentliche Urkunde, die im Sinn des Art 50 LGVÜ in Österreich für vollstreckbar erklärt werden könnte; er ist auch keine Entscheidung im Sinn des Art 25 LGVÜ« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zu früherer Fassung (Vollstreckbarerklärung nach dem LGVÜ); betrifft den geltenden § 86 nicht. Nicht modelliert.
* § 87, OGH **RS0002034** (`ECLI:AT:OGH0002:1971:RS0002034`, 3Ob52/71; 5Ob4/91; 5Ob122/92; 3Ob64/93; 5Ob281/00k; 3Ob191/10z; 3Ob239/11k; 5Ob165/25p; 2026-06-16): »Wird erst nach Ablauf der 14-tägigen Frist (§ 207 EO) eine Pfandrechtseinverleibung nach § 208 EO beantragt, so stellt die Bewilligung der Pfandrechtseinverleibung gemäß den §§ 87 ff EO im laufenden Rang ein zulässiges Minus dar.« Einordnung: Rechtssatz zur früheren Gliederung (§§ 87 ff als zwangsweise Pfandrechtsbegründung); der geltende § 87 regelt die Verteilung des Erlöses. Nicht modelliert.
* § 87, OGH **RS0002537** (`ECLI:AT:OGH0002:1974:RS0002537`, 3Ob181/74; 3Ob30/76; 3Ob166/76; 3Ob94/81; 2Ob2051/96y; 4Ob170/22m; 2022-11-22): »Das rechtsgeschäftliche Veräußerungsverbot hindert auch die Zwangsversteigerung (SZ 19/265, SZ 28/50).« Einordnung: Liegenschaftsexekution, unter § 87 der früheren Gliederung verzeichnet; betrifft die Verteilung nach dem geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002534** (`ECLI:AT:OGH0002:1974:RS0002534`, 3Ob181/74; 3Ob114/75; 3Ob112/84; 5Ob246/98g; 3Ob112/12k; 5Ob45/18f; 5Ob19/19h; 5Ob149/21d; 2021-09-28): »Der Umfang eines Veräußerungsverbotes muss, wenn es sich um ein gesetzliches handelt, dem entsprechenden Gesetz entnommen werden. Das Gesetz kann entweder die Veräußerung einer Sache schlechtweg oder eine bestimmte Art der Veräußerung verbieten, oder die Veräußerung nur unter bestimmten Voraussetzungen gestatten, oder von der Genehmigung einer Behörde abhängig machen.« Einordnung: Veräußerungsverbote bei der Liegenschaftsexekution, unter § 87 der früheren Gliederung verzeichnet; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002519** (`ECLI:AT:OGH0002:1986:RS0002519`, 3Ob2/86; 3Ob1179/93; 5Ob201/05b; 5Ob240/05p; 5Ob209/05d; 5Ob157/09p; 3Ob5/14b; 5Ob119/14g; 5Ob104/14a; 5Ob104/15b; 5Ob75/16i; 5Ob101/16p; 5Ob171/16g; 5Ob67/17i; 5Ob77/19p; 5Ob93/21v; 2021-07-20): »Ist das Bewilligungsgericht nicht auch Grundbuchsgericht, so hat es die Frage der Zulässigkeit der Pfandrechtseinverleibung im Hinblick auf den Buchstand nicht weiter zu untersuchen. Ob die Eintragung mit Rücksicht auf den Buchstand zulässig ist, hat vielmehr das Buchgericht zu entscheiden, und allenfalls den Vollzug abzulehnen, wenn ihm etwa ein bücherliches Hindernis entgegensteht.« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0001043** (`ECLI:AT:OGH0002:1951:RS0001043`, 2Ob191/51; 1Ob597/51; 3Ob459/56; 3Ob111/89; 3Ob82/89; 3Ob164/93; 5Ob103/06t; 3Ob206/15p; 3Ob167/18g; 3Ob22/20m; 2020-04-08): »Auch bei der zwangsweisen Pfandrechtsbegründung ist das Exekutionsverfahren erst mit der Einstellung beendet.« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002516** (`ECLI:AT:OGH0002:1979:RS0002516`, 3Ob82/79; 3Ob2320/96i; 3Ob223/19v; 2020-02-26): »Im Falle eines Antrages nach § 208 EO sind die Voraussetzungen für diese Pfandrechtseinverleibung ohne Rücksicht darauf, ob die Anmerkung der Einleitung des Versteigerungsverfahrens zulässig war, selbständig zu prüfen, weil die nachträgliche Pfandrechtseinverleibung nach § 208 EO ihrem Wesen nach nichts anderes als eine neue zwangsweise Pfandrechtsbegründung besonderer Art ist.« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002521** (`ECLI:AT:OGH0002:1976:RS0002521`, 3Ob84/76; 3Ob517/82; 3Ob108/86 (3Ob109/86); 3Ob98/02m; 8Ob139/07k; 5Ob82/09h; 10Ob25/15x; 3Ob54/17p; 5Ob131/19d; 2019-11-27): »Ohne Zustimmung der Nacherben kann auf das Substitutionsgut nur zugunsten von Nachlassschulden Exekution geführt werden, weil dadurch das reine Erbschaftsvermögen, der alleinige Gegenstand des Rechtes des Nacherben, nicht vermindert wird. Der Exekutionstitel muss aber noch gegen den Erblasser oder die Verlassenschaft erwirkt worden sein.« Einordnung: Exekution auf Substitutionsgut, unter § 87 der früheren Gliederung verzeichnet; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002595** (`ECLI:AT:OGH0002:1973:RS0002595`, 3Ob5/73; 3Ob206/73; 3Ob174/75; 3Ob90/77; 3Ob64/84; 3Ob88/84; 3Ob115/85; 3Ob2/86; 3Ob28/87; 5Ob303/87; 3Ob202/88; 3Ob208/88; 5Ob68/94; 3Ob185/98x; 1Ob227/98h; 3Ob268/98b; 5Ob308/00f; 3Ob271/05g; 3Ob175/10x; 5Ob196/11a; 3Ob5/14b; 5Ob119/14g; 5Ob104/14a; 5Ob193/14i; 5Ob214/14b; 5Ob171/16g; 5Ob203/18s; 5Ob160/19v; 2019-10-22): »Ein durch Eintragung in das öffentliche Buch gegen Dritte wirksames Belastungsverbot und Veräußerungsverbot hindert nicht nur die vertragsmäßige, sondern auch die zwangsweise Einverleibung eines Pfandrechtes (SZ 28/196; SZ 23/255; SZ 12/50 uva), außer die betreibende Partei weist eine Zustimmung der durch das Belastungsverbot und Veräußerungsverbot begünstigten Person zur Exekutionsführung oder das Bestehen eines gesetzlichen Pfandrechtes für die vollstreckbare Forderung der betreibenden Partei nach (SZ 23/255).« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002491** (`ECLI:AT:OGH0002:1979:RS0002491`, 3Ob83/79; 3Ob115/85; 3Ob13/88; 5Ob68/94; 7Ob136/98w; 2Ob185/04a; 5Ob214/14b; 5Ob160/19v; 2019-10-22): »Im Falle des Bestehens eines Belastungsverbotes (§ 364c ABGB) ist die zwangsweise Pfandrechtsbegründung nur zulässig, wenn der Verbotsberechtigt zustimmt. Diese Zustimmung kann durch ein rechtskräftiges Urteil, wonach der Verbotsberechtigte der Exekutionsführung des betreibenden Gläubigers wegen bestimmter Forderungen zuzustimmen oder diese zu dulden hat, ersetzt werden.« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.
* § 87, OGH **RS0002605** (`ECLI:AT:OGH0002:1968:RS0002605`, 3Ob51/68; 5Ob34/73; 3Ob84/76; 3Ob108/86 (3Ob109/86); 5Ob97/94; 3Ob135/02b; 3Ob160/03f; 5Ob71/07p; 8Ob139/07k; 3Ob54/17p; 5Ob209/17x; 5Ob36/18g; 2Ob210/18y; 5Ob68/19i; 2019-06-13): »Die im Grundbuch eingetragene Beschränkung durch eine fideikommisarische Substitution steht der Einverleibung eines Pfandrechtes ohne Zustimmung des Nacherben entgegen, gleichgültig, ob es sich um ein vertragliches Pfandrecht oder um eine zwangsweise Pfandrechtsbegründung handelt.« Einordnung: zwangsweise Pfandrechtsbegründung der früheren Gliederung; betrifft den geltenden § 87 nicht. Nicht modelliert.

## Spannungen

Zum geltenden Text der §§ 84a bis 87b gibt es unter den gelesenen Treffern keinen Rechtssatz; es wird keine Spannung geführt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ende der Bindung (§ 85 Abs 7 Satz 1):** Der Bieter bleibt gebunden, ‚bis ein höheres Anbot abgegeben wird‘. Ob schon ein abgegebenes, aber nicht zugelassenes höheres Anbot (Abs 6) die Bindung beendet, sagt der Text nicht: `Lesart85` rechnet beide Lesarten, `bindung85` gibt dann `offen` (`bindung85_lesarten`). Mit einem zugelassenen höheren Anbot endet die Bindung nach beiden.
* **Anbot im Namen einer ausgeschlossenen Person (§ 85 Abs 4):** Die Personen des Satzes 1 sind ‚im eigenen und im fremden Namen‘ ausgeschlossen. Das Modell liest ein Anbot, das ein Vertreter im Namen einer solchen Person abgibt, als deren Bieten im eigenen Namen (`ausgeschlossen`); für den Verpflichteten folgt das schon aus Satz 2.
* **Nicht geschätzte Sache (§ 85 Abs 2):** Ohne Schätzwert gibt es kein geringstes Gebot; ob es erreicht ist, bleibt offen (`erreicht85`). Eine Folge der unterlassenen Schätzung nennt Satz 1 nicht.
* **Rückforderung nach § 86 Abs 1 Satz 3 und § 1174 ABGB:** Ist die Leistung für die Zusage wissentlich zur Bewirkung einer unerlaubten Handlung gegeben, schlösse der Wortlaut des § 1174 Abs 1 Satz 1 ABGB die Rückforderung aus; § 86 Abs 1 Satz 3 lässt sie zu. Das Modell liest § 86 als besondere Regel; mit den Rechtssätzen zu § 1174 (RS0025591: Leistung in Erfüllung eines nichtigen Vertrags) stimmen beide überein (`rueckforderung86_und_1174`).
* **‚Verwertung von beweglichen Sachen‘ und ‚Exekution auf bewegliche Sachen‘ (§ 84a Z 2, § 87 Abs 2):** Für die Verwertung verweist § 84a auf die Bestimmungen über die Verwertung beweglicher Sachen, für die Verteilung des Erlöses § 87 Abs 2 auf die über die Exekution auf bewegliche Sachen. Das Modell führt die beiden Ziele getrennt (`Ziel84a`); bei der Zwangsverwaltung stimmen die Ziele überein (`verteilung87_wie_84a`).

## Befunde

Alle Sätze sind vollständig bewiesen.

* **Umfang der Verweise (`anwendung84a_umfang`, `verteilung87_wie_84a`):** Für jeden Gegenstand des § 84a ist genau eine Gruppe von Bestimmungen anzuwenden, und nur, wenn die EO nichts anderes bestimmt; die drei Ziele sind verschieden. Für die Erträgnisse der Zwangsverwaltung verweist § 87 Abs 2 für alle Eingaben wie § 84a Z 1; für den Erlös der Verwertung auf ein anderes Ziel als § 84a Z 2.
* **Edikt nach § 71 (`edikt85_87`):** Versteigerungstermin und Verteilungstagsatzung werden durch Aufnahme in die Ediktsdatei bekannt gemacht. Eine verfügte Veröffentlichung in Zeitungen trägt § 71 Abs 2 nur beim Versteigerungstermin (Versteigerungsedikt), bei der Verteilungstagsatzung nicht (für jede Verfügung).
* **Geringstes Gebot (`geringstesGebot85_grenzen`, `zuschlag85_nie_unter_geringstem`):** Schätzwert 1 000,01 Euro: 500,01 Euro erreicht das geringste Gebot, 500 Euro nicht. Goldsache mit Metallwert 600 Euro und Schätzwert 1 000 Euro: 600 Euro erreicht, 599,99 Euro nicht. Unter dem geringsten Gebot ist der Zuschlag für alle Eingaben ausgeschlossen.
* **Versteigerungsstufen (`stufe85_grenzen`):** Schätzwert 100 000 Euro (geringstes Gebot 50 000 Euro): Stufe bis 10 000 Euro zulässig, 10 000,01 Euro nicht. Schätzwert 200 000 Euro: geringstes Gebot genau 100 000 Euro, noch 10 Prozent; Schätzwert 200 000,02 Euro: 5 Prozent. Im Internet keine Stufen.
* **Zulassung (`zulassung85_beispiele`, `zulassung85_ausschluss86`):** Die Personen des Abs 4 und der nach § 86 Abs 3 Ausgeschlossene sind für alle übrigen Eingaben nicht zuzulassen; ein Vertreter nur mit Nachweis, ein Rechtsanwalt oder Notar mit der Berufung auf die Vollmacht.
* **Zuschlag (`zuschlag85_beispiele`, `fortsetzung85_vor_zuschlag`):** Nach zwei Aufforderungen ohne höheres Anbot hat der Zuschlag zu erfolgen, nach einer nicht (‚nicht geregelt‘); bei unbeweglichen Sachen nur mit Vadium. Solange ein höheres Anbot abgegeben wird, ist fortzusetzen und kein Zuschlag zu erteilen (für alle Eingaben).
* **Bieterabsprachen und § 292c StGB (`strafbar292c_dann_ungueltig86`, `ungueltig86_ohne_vorteil`):** Erfüllt eine Bieterabsprache den Tatbestand des § 292c StGB, ist die Vereinbarung nach § 86 Abs 1 ungültig und der Vorteil nicht einklagbar (für alle Eingaben); ungültig ist sie auch ohne Vorteil, wo § 292c nicht erfüllt ist.
* **Zeiträume des § 86 (`zeitraum86`):** Vor dem Versteigerungsverfahren trägt nur Abs 3 (Ausschluss vom Bieten), nach dem Termin nur Abs 2 (Ordnungsstrafe); dazwischen beide (für jede Zusage und jedes Verhalten).
* **Ordnungsstrafe und § 220 ZPO (`ordnungsstrafe86_grenzen`, `ordnungsstrafe86_und_220`):** § 86 Abs 2 erlaubt bis 10 000 Euro, § 220 Abs 1 ZPO bis 2 000 Euro; bis 2 000 Euro stimmen beide überein (für alle Beträge), darüber ordnet die EO anderes an (§ 78: ‚nicht geregelt‘ für die ZPO).
* **Verteilung (`tagsatzung87_beispiele`, `ladung87_beispiele`, `pflicht87a_beispiele`):** Tagsatzung von Amts wegen bei einem Erlös, wenn nichts anderes bestimmt ist; zu laden sind der Verpflichtete und die aus den Akten ersichtlichen, nicht vollständig befriedigten Gläubiger. Den Beschluss auszuführen hat der Verwalter erst, wenn es ihn gibt; der Vollzug vor dem Beschluss ist unmöglich (`none`). Den Zwangsverwalter nennt § 87a nicht (§ 79 Abs 4 erstreckt nur die §§ 79 bis 84, `Verwalter79.fuerArt79`).
* **Verträge mit Dritten (`eintritt87b_beispiele`, `kuendigung87b_unberuehrt`):** Eintritt mit dem Zuschlag, wenn Funktion und Wert maßgeblich abhängen; Kündigung wegen des Übergangs bei Zumutbarkeit ausgeschlossen, aus sonstigen Gründen für alle Eingaben ‚nicht geregelt‘.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚dürfen nicht‘, ‚nicht zuzulassen‘, ‚ausgeschlossen‘, ‚ungültig‘, ‚können nicht eingeklagt werden‘, ‚berechtigt nicht‘, ‚wird frei‘ = `ausgeschlossen`; ‚nur … wenn‘ = notwendige Bedingung; ‚sofern‘, ‚wenn‘ ohne ‚nur‘ und ‚unberührt‘ = außerhalb ‚nicht geregelt‘; der Text schweigt = ‚nicht geregelt‘. Ordnungsvorschriften ohne Folge (Abs 5 Satz 2, Abs 9 Satz 2 und 3) sind keine Bedingung.
* ‚Soweit dieses Gesetz nichts anderes bestimmt‘ und ‚sofern nichts anderes bestimmt ist‘ sind eine Wertung (`vorbehalt84a`), gerechnet wie der Vorbehalt des § 78 (`Kosten74.anwendung78`): bestimmt die EO anderes, gilt ihre Regel (‚nicht geregelt‘).
* Beträge in Cent. Das geringste Gebot wird ohne Rundung verglichen (das Doppelte des Gebots mit dem Schätzwert). ‚bis zu 100 000 Euro‘ und ‚bis zu 10 000 Euro‘ schließen den Betrag ein. Ein Gebot oder eine Stufe von null Cent und eine Ordnungsstrafe von null Cent sind keine Eingaben (`none`).
* Aufforderungen werden gezählt; zwei genügen (‚zweimalige‘). Ob ein höheres Anbot abgegeben wurde, ob das Verfahren eingestellt, der Zuschlag erteilt und der Bieter nach § 86 Abs 3 tatsächlich ausgeschlossen ist, sind Tatsachen; die Befugnis ist nicht ihre Ausübung (`ausschluss86`).
* ‚Bei einer Versteigerung‘ (§ 86 Abs 1) ist eine Versteigerung nach diesem Titel; andere Versteigerungen sind nicht Gegenstand des Moduls.

## Mutationstest

`tools/mutiere.py` (ein Lauf mit `-j 1`): 139 Mutanten, 121 gültig, 118 getötet, 3 überlebt, 18 ungültig (Fehler in einer Definition). Jeder der 26 Sätze bricht unter mindestens einem Mutanten, jede Definition mit gültigem Mutanten hat einen Killer. Die drei Überlebenden vertauschen Argumente und sind gleichwertig, nicht tötbar:

* `edikt85`: Vertauschen der beiden Wahrheitswerte in `Ediktsdatei71.bekanntmachung71`, die dort nur mit ‚und‘ verknüpft werden.
* `zulassung85`: Vertauschen der Argumente von `kombiniere`, das symmetrisch ist.
* `bindung85`: Vertauschen der beiden Lesarten in `beide5b`, das symmetrisch ist.

Ohne gültigen Mutanten (zu klein für die Mutationen des Werkzeugs) sind `vorbehalt84a`, `oeffentlich85`, `beruecksichtigung85`, `vertretung85` und `urkundenZumAkt85`; sie sind über die Sätze geprüft, die sie verwenden.

Nachlauf nach dem Review: geändert sind nur Doc-Kommentare (Parameter in Worten statt in Code-Schrift); keine Definition ist geändert, daher kein neuer Lauf.

## Nicht modelliert

* Die Ziele der Verweise in § 84a und § 87 Abs 2 (Zwangsverwaltung von Liegenschaften, Verwertung beweglicher Sachen, Exekution auf Geldforderungen und auf bewegliche Sachen) sind im Projekt nicht modelliert; das Modul rechnet, welche Gruppe anzuwenden ist (`anwendung84a`, `anwendung87`), nicht ihren Inhalt.
* Die Höhe und Bemessung der Ordnungsstrafe innerhalb des Rahmens (Ermessen), die Wirkung einer Verletzung der Ordnungsvorschriften des § 85 Abs 1, Abs 5 Satz 2 und Abs 9 Satz 2 und 3, der Inhalt des Verteilungsentwurfs und des Verteilungsbeschlusses.

Alle Stellen der §§ 84a bis 87b sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84a, 85, 86, 87, 87a, 87b EO | `anwendung84a_umfang`, `edikt85_87`, `zuschlag85_nie_unter_geringstem`, `strafbar292c_dann_ungueltig86`, `rueckforderung86_und_1174`, `ordnungsstrafe86_und_220`, `zeitraum86`

namespace AustrianLawLean.EO.Versteigerung84a

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung kombiniere)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Ediktsdatei71 (Weg71)

/-! ## Verweis (§ 84a) -/

/-- Der Gegenstand, für den § 84a andere Bestimmungen anwendbar macht. -/
inductive Gegenstand84a where
  /-- Die Zwangsverwaltung von beweglichem Vermögen (Z 1). -/
  | zwangsverwaltungBeweglich
  /-- Die Verwertung von beweglichem Vermögen (Z 2). -/
  | verwertungBeweglich
  /-- Die Überweisung zur Einziehung (Z 3). -/
  | ueberweisungZurEinziehung
  deriving DecidableEq, Repr

/-- Die Gruppen von Bestimmungen der EO, auf die § 84a und § 87 Abs 2 verweisen. -/
inductive Ziel84a where
  /-- Die Bestimmungen über die Zwangsverwaltung von Liegenschaften (§ 84a Z 1, § 87 Abs 2). -/
  | zwangsverwaltungLiegenschaften
  /-- Die Bestimmungen über die Verwertung von beweglichen Sachen (§ 84a Z 2). -/
  | verwertungBeweglicheSachen
  /-- Die Bestimmungen über die Exekution auf Geldforderungen (§ 84a Z 3). -/
  | exekutionGeldforderungen
  /-- Die Bestimmungen über die Exekution auf bewegliche Sachen (§ 87 Abs 2). -/
  | exekutionBeweglicheSachen
  deriving DecidableEq, Repr

/-- **§ 84a Z 1 bis 3:** Auf welche Bestimmungen der Gegenstand verweist.
    * @key p84a/z1
    * @key p84a/z2
    * @key p84a/z3 -/
def ziel84a : Gegenstand84a → Ziel84a
  | .zwangsverwaltungBeweglich => .zwangsverwaltungLiegenschaften
  | .verwertungBeweglich => .verwertungBeweglicheSachen
  | .ueberweisungZurEinziehung => .exekutionGeldforderungen

/-- **Vorbehalt (§ 84a Satz 1, § 87 Abs 1 Satz 1 und Abs 2):** ‚Soweit dieses Gesetz nichts anderes bestimmt‘ bzw. ‚sofern nichts anderes bestimmt ist‘ (Wertung, ob das Gesetz anderes bestimmt): bestimmt die EO nichts anderes, `besteht` die Rechtsfolge; bestimmt sie anderes, gilt deren Regel (‚nicht geregelt‘); offen bleibt offen.
    * @key p84a/t1/satz1 -/
def vorbehalt84a (andersBestimmt : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht andersBestimmt)

/-- **§ 84a:** Sind die Bestimmungen der Gruppe auf den Gegenstand anzuwenden? Für die Gruppe, auf die Z 1 bis 3 verweisen (`ziel84a`), mit dem Vorbehalt (`vorbehalt84a`); für eine andere Gruppe sagt § 84a nichts.
    * @key p84a/t1/satz1
    * @key p84a/z1
    * @key p84a/z2
    * @key p84a/z3
    * @key p84a/s1 -/
def anwendung84a (g : Gegenstand84a) (z : Ziel84a) (andersBestimmt : Wertung) : Ausgang :=
  if ziel84a g = z then vorbehalt84a andersBestimmt else .nichtGeregelt

/-! ## Versteigerungstermin und Verteilungstagsatzung: Öffentlichkeit und Edikt (§ 85 Abs 1, § 87 Abs 1 Satz 2) -/

/-- Der Termin, der mit Edikt bekannt zu machen ist. -/
inductive Termin85 where
  /-- Der Versteigerungstermin (§ 85 Abs 1). -/
  | versteigerungstermin
  /-- Die Verteilungstagsatzung (§ 87 Abs 1 Satz 2). -/
  | verteilungstagsatzung
  deriving DecidableEq, Repr

/-- **§ 85 Abs 1 und § 87 Abs 1 Satz 2 mit § 71:** Ist der Termin auf dem gewählten Weg mit Edikt bekannt gemacht? Gerechnet über `Ediktsdatei71.bekanntmachung71`: durch Aufnahme in die Ediktsdatei immer; in Zeitungen oder sonst nur beim Versteigerungstermin, der ein Versteigerungsedikt ist, und wenn das Gericht es verfügt hat (Tatsache). Das Edikt über die Verteilungstagsatzung ist kein Versteigerungsedikt.
    * @key p85/abs1
    * @key p87/abs1/satz2 -/
def edikt85 (t : Termin85) (w : Weg71) (verfuegt : Bool) : Ausgang :=
  Ediktsdatei71.bekanntmachung71 w (t = .versteigerungstermin) verfuegt

/-- **§ 85 Abs 1:** Ist der Termin öffentlich? Der Versteigerungstermin ‚ist öffentlich‘ (`besteht`); über die Öffentlichkeit der Verteilungstagsatzung sagen §§ 85 und 87 nichts.
    * @key p85/abs1 -/
def oeffentlich85 : Termin85 → Ausgang
  | .versteigerungstermin => .besteht
  | .verteilungstagsatzung => .nichtGeregelt

/-! ## Schätzung und geringstes Gebot (§ 85 Abs 2) -/

/-- Die zu versteigernde Sache, soweit § 85 Abs 2 Satz 2 sie unterscheidet. -/
inductive Sache85 where
  /-- Eine Gold- oder Silbersache mit ihrem Metallwert in Cent. -/
  | goldSilber (metallwert : Nat)
  /-- Jede andere Sache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 85 Abs 2 Satz 2:** Ist das geringste Gebot höchstens der gegebene Betrag? Das geringste Gebot ist der halbe Schätzwert (ohne Rundung verglichen: Schätzwert höchstens das Doppelte des Betrags), bei Gold- und Silbersachen ‚zumindest der Metallwert‘ (auch der Metallwert höchstens der Betrag).
    * @key p85/abs2/satz1
    * @key p85/abs2/satz2 -/
def geringstesHoechstens85 (s : Sache85) (schaetzwert betrag : Nat) : Bool :=
  decide (schaetzwert ≤ 2 * betrag) &&
    match s with
    | .goldSilber metallwert => decide (metallwert ≤ betrag)
    | .sonstige => true

/-- **§ 85 Abs 2 Satz 1 und 2:** Erreicht das Gebot das geringste Gebot? Mit Schätzwert (`some`) aus `geringstesHoechstens85`; ist die Sache nicht geschätzt (`none`, Satz 1 nicht befolgt), gibt es kein geringstes Gebot: `offen`.
    * @key p85/abs2/satz1
    * @key p85/abs2/satz2 -/
def erreicht85 (s : Sache85) (schaetzwert : Option Nat) (gebot : Nat) : Wertung :=
  match schaetzwert with
  | some w => Wertung.ofBool (geringstesHoechstens85 s w gebot)
  | none => .offen

/-- **§ 85 Abs 2 Satz 3:** Darf das Gebot berücksichtigt werden? ‚Gebote unter dem geringsten Gebot dürfen … nicht berücksichtigt werden‘: notwendige Bedingung (`erreicht85`); erreicht ‚nicht geregelt‘.
    * @key p85/abs2/satz3 -/
def beruecksichtigung85 (s : Sache85) (schaetzwert : Option Nat) (gebot : Nat) : Ausgang :=
  notwendigeBedingung (erreicht85 s schaetzwert gebot)

/-! ## Versteigerungsstufen (§ 85 Abs 3) -/

/-- **§ 85 Abs 3:** Darf das Gericht die Versteigerungsstufe (in Cent) vorgeben? Bei der Versteigerung im Internet nicht (‚außer‘, `ausgeschlossen`). Sonst Befugnis (`besteht`) bis höchstens 5 Prozent des Schätzwerts, bei einem geringsten Gebot bis zu 100 000 Euro (`geringstesHoechstens85` mit 10 000 000 Cent) bis höchstens 10 Prozent; darüber `ausgeschlossen`. Eine Stufe von null Cent: `none`.
    * @key p85/abs3/satz1
    * @key p85/abs3/satz2 -/
def stufe85 (imInternet : Bool) (s : Sache85) (schaetzwert stufe : Nat) : Option Ausgang :=
  if stufe = 0 then none
  else if imInternet then some .ausgeschlossen
  else
    let prozent := if geringstesHoechstens85 s schaetzwert 10000000 then 10 else 5
    some (if stufe * 100 ≤ prozent * schaetzwert then .besteht else .ausgeschlossen)

/-! ## Bieter, Vertretung und Zulassung (§ 85 Abs 4 bis 6) -/

/-- Die Person, um deren Bieten es geht (§ 85 Abs 4). -/
inductive Person85 where
  /-- Die den Termin leitende Person. -/
  | leitendePerson
  /-- Der Schriftführer. -/
  | schriftfuehrer
  /-- Die Person, die die Schätzung vorgenommen hat. -/
  | schaetzer
  /-- Bedienstete der Auktionshalle. -/
  | bediensteterAuktionshalle
  /-- Bedienstete des Versteigerungshauses. -/
  | bediensteterVersteigerungshaus
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Vertreter des Verpflichteten (Satz 2). -/
  | vertreterDesVerpflichteten
  /-- Jede andere Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 85 Abs 4:** Ist die Person vom Bieten ausgeschlossen? Die in Satz 1 Genannten ‚im eigenen und im fremden Namen‘, die Vertreter des Verpflichteten nach Satz 2 (‚nicht zuzulassen‘); andere nicht.
    * @key p85/abs4/satz1
    * @key p85/abs4/satz2 -/
def vomBietenAusgeschlossen85 : Person85 → Bool
  | .sonstige => false
  | _ => true

/-- Wie die Vertretungsbefugnis eines Vertreters nachgewiesen ist (§ 85 Abs 5). -/
inductive Nachweis85 where
  /-- Durch öffentliche Urkunden (Satz 1). -/
  | oeffentlicheUrkunde
  /-- Durch öffentlich beglaubigte Vollmacht (Satz 1). -/
  | beglaubigteVollmacht
  /-- Ein Rechtsanwalt oder Notar beruft sich auf die ihm erteilte Bevollmächtigung (Satz 4). -/
  | berufungAnwaltNotar
  /-- Ein anderer Vertreter beruft sich nur auf die Bevollmächtigung. -/
  | berufungSonst
  /-- Kein Nachweis. -/
  | keiner
  deriving DecidableEq, Repr

/-- In wessen Namen das Anbot abgegeben wird. -/
inductive Handeln85 where
  /-- Im eigenen Namen. -/
  | eigenerName
  /-- Als Vertreter im Namen des Vollmachtgebers, mit dem Nachweis der Vertretungsbefugnis. -/
  | fremderName (vollmachtgeber : Person85) (nachweis : Nachweis85)
  deriving DecidableEq, Repr

/-- **§ 85 Abs 5 Satz 1 und 4:** Ist die Vertretungsbefugnis nachgewiesen? Durch öffentliche Urkunden oder öffentlich beglaubigte Vollmacht; bei einem Rechtsanwalt oder Notar ersetzt die Berufung auf die Bevollmächtigung den urkundlichen Nachweis.
    * @key p85/abs5/satz1
    * @key p85/abs5/satz4 -/
def nachgewiesen85 : Nachweis85 → Bool
  | .oeffentlicheUrkunde | .beglaubigteVollmacht | .berufungAnwaltNotar => true
  | .berufungSonst | .keiner => false

/-- **§ 85 Abs 5 Satz 1:** Anbote eines Vertreters ‚dürfen nur zugelassen werden, wenn‘ die Vertretungsbefugnis nachgewiesen ist (notwendige Bedingung); im eigenen Namen sagt Abs 5 nichts.
    * @key p85/abs5/satz1
    * @key p85/abs5/satz4 -/
def vertretung85 : Handeln85 → Ausgang
  | .eigenerName => .nichtGeregelt
  | .fremderName _ n => notwendigeBedingung (Wertung.ofBool (nachgewiesen85 n))

/-- **§ 85 Abs 2 Satz 3, Abs 4 bis 6 und § 86 Abs 3:** Darf das Anbot zugelassen werden? Ausgeschlossen, wenn der Bieter oder der Vollmachtgeber vom Bieten ausgeschlossen ist (Abs 4; ein Anbot im Namen einer ausgeschlossenen Person ist deren Bieten) oder der Bieter nach § 86 Abs 3 tatsächlich ausgeschlossen wurde (Tatsache). Sonst die notwendigen Bedingungen: Nachweis der Vertretung (`vertretung85`), geringstes Gebot (`beruecksichtigung85`) und die übrigen gesetzlichen Anforderungen (Abs 6, Wertung, ob sie erfüllt sind), zusammengeführt mit `kombiniere`. Sind alle erfüllt, ‚nicht geregelt‘ (§ 85 sagt nicht, dass zuzulassen ist). Ein Gebot von null Cent: `none`.
    * @key p85/abs4/satz1
    * @key p85/abs4/satz2
    * @key p85/abs6 -/
def zulassung85 (bieter : Person85) (h : Handeln85) (ausgeschlossenNach86 : Bool) (s : Sache85) (schaetzwert : Option Nat)
    (gebot : Nat) (anforderungenErfuellt : Wertung) : Option Ausgang :=
  let vollmachtgeberAusgeschlossen := match h with
    | .eigenerName => false
    | .fremderName v _ => vomBietenAusgeschlossen85 v
  if gebot = 0 then none
  else if vomBietenAusgeschlossen85 bieter || vollmachtgeberAusgeschlossen || ausgeschlossenNach86 then some .ausgeschlossen
  else some (kombiniere (kombiniere (vertretung85 h) (beruecksichtigung85 s schaetzwert gebot)) (notwendigeBedingung anforderungenErfuellt))

/-- **§ 85 Abs 5 Satz 2:** Sind die Urkunden zum Gerichtsakt zu nehmen? Bei einem Nachweis durch öffentliche Urkunden oder beglaubigte Vollmacht `besteht`; bei der Berufung eines Rechtsanwalts oder Notars gibt es keine Urkunde, sonst sagt Satz 2 nichts. Eine Folge der Unterlassung nennt Satz 2 nicht.
    * @key p85/abs5/satz2 -/
def urkundenZumAkt85 : Handeln85 → Ausgang
  | .fremderName _ .oeffentlicheUrkunde | .fremderName _ .beglaubigteVollmacht => .besteht
  | _ => .nichtGeregelt

/-- **§ 85 Abs 5 Satz 3:** Ist der Name des Vollmachtgebers erst nach Schluss der Versteigerung öffentlich bekannt zu geben? Bei einem Anbot im fremden Namen auf Antrag (Tatsache), wenn erhebliche Gründe vorliegen (Wertung): `besteht`; sonst sagt Satz 3 nichts.
    * @key p85/abs5/satz3 -/
def nameErstNachSchluss85 (h : Handeln85) (antrag : Bool) (erheblicheGruende : Wertung) : Ausgang :=
  match h with
  | .fremderName _ _ => if antrag then folgeWenn erheblicheGruende else .nichtGeregelt
  | .eigenerName => .nichtGeregelt

/-! ## Bindung, Fortsetzung und Zuschlag (§ 85 Abs 7 bis 9) -/

/-- Ob nach dem Anbot ein höheres abgegeben wurde (§ 85 Abs 7). -/
inductive Hoeher85 where
  /-- Kein höheres Anbot. -/
  | keines
  /-- Ein höheres Anbot ist abgegeben, aber nicht zugelassen (Abs 6). -/
  | abgegebenNichtZugelassen
  /-- Ein höheres Anbot ist abgegeben und zugelassen. -/
  | zugelassen
  deriving DecidableEq, Repr

/-- Was die Bindung nach § 85 Abs 7 Satz 1 beendet (Lesart, keine Voreinstellung). -/
inductive Lesart85 where
  /-- Jedes abgegebene höhere Anbot (‚abgegeben wird‘). -/
  | abgegeben
  /-- Nur ein zugelassenes höheres Anbot. -/
  | zugelassen
  deriving DecidableEq, Repr

/-- **§ 85 Abs 7 (eine Lesart):** Ist der Bieter an sein Anbot gebunden? Nur ein zugelassenes Anbot bindet (Tatsache); sonst sagt Abs 7 nichts. Durch Einstellung des Verfahrens wird der Bieter frei (`ausgeschlossen`). ‚bis ein höheres Anbot abgegeben wird‘: mit einem höheren Anbot endet die Bindung (`ausgeschlossen`); ob ein nicht zugelassenes genügt, entscheidet die Lesart.
    * @key p85/abs7/satz1
    * @key p85/abs7/satz2 -/
def bindungNach85 (l : Lesart85) (zugelassen eingestellt : Bool) (h : Hoeher85) : Ausgang :=
  if !zugelassen then .nichtGeregelt
  else if eingestellt then .ausgeschlossen
  else match h with
    | .keines => .besteht
    | .zugelassen => .ausgeschlossen
    | .abgegebenNichtZugelassen => if l = .abgegeben then .ausgeschlossen else .besteht

/-- **§ 85 Abs 7 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p85/abs7/satz1 -/
def bindung85 (zugelassen eingestellt : Bool) (h : Hoeher85) : Ausgang :=
  beide5b (bindungNach85 .abgegeben zugelassen eingestellt h) (bindungNach85 .zugelassen zugelassen eingestellt h)

/-- **§ 85 Abs 8 Satz 1:** Ist die Versteigerung fortzusetzen? ‚solange höhere Anbote abgegeben werden‘: `besteht`; sonst sagt Satz 1 nichts (das Ende regelt Abs 9).
    * @key p85/abs8/satz1 -/
def fortsetzung85 (hoeheresAnbot : Bool) : Ausgang :=
  if hoeheresAnbot then .besteht else .nichtGeregelt

/-- **§ 85 Abs 8 Satz 2:** Kann eine Überlegungsfrist bewilligt werden? Auf Verlangen eines oder mehrerer Bieter (Tatsache) eine ‚kurze‘ (Wertung): Befugnis (`besteht`); ohne Verlangen sagt Satz 2 nichts.
    * @key p85/abs8/satz2 -/
def ueberlegungsfrist85 (verlangt : Bool) (kurz : Wertung) : Ausgang :=
  if verlangt then folgeWenn kurz else .nichtGeregelt

/-- **§ 85 Abs 2 Satz 4, Abs 8 Satz 1 und Abs 9 Satz 1:** Hat der Zuschlag an den Meistbietenden zu erfolgen? Erreicht das Meistbot das geringste Gebot nicht, ‚darf der Zuschlag nicht erteilt werden‘ (`ausgeschlossen`, vorrangig); ist das offen (nicht geschätzt), `offen`. Sonst `besteht`, wenn nach mindestens zwei Aufforderungen kein höheres Anbot abgegeben wird und bei unbeweglichen Sachen das Vadium erlegt ist; sonst ‚nicht geregelt‘ (‚wenn‘ ohne ‚nur‘; bei einem höheren Anbot ist fortzusetzen, `fortsetzung85`). Ein Meistbot von null Cent: `none`.
    * @key p85/abs2/satz4
    * @key p85/abs9/satz1 -/
def zuschlag85 (s : Sache85) (schaetzwert : Option Nat) (meistbot aufforderungen : Nat) (hoeheresAnbot unbeweglich vadiumErlegt : Bool) :
    Option Ausgang :=
  if meistbot = 0 then none
  else
    let abs9 := decide (2 ≤ aufforderungen) && !hoeheresAnbot && (!unbeweglich || vadiumErlegt)
    match erreicht85 s schaetzwert meistbot with
    | .nein => some .ausgeschlossen
    | .offen => some .offen
    | .ja => some (if abs9 then .besteht else .nichtGeregelt)

/-- **§ 85 Abs 9 Satz 2 und 3:** Sind die Vorgaben vor und bei dem Schluss eingehalten (letztes Anbot noch einmal bekannt gegeben, Schluss verkündet)? Tatfrage; eine Folge der Verletzung nennt Abs 9 nicht.
    * @key p85/abs9/satz2
    * @key p85/abs9/satz3 -/
def vorgabenSchluss85 (letztesAnbotBekanntgegeben schlussVerkuendet : Bool) : Bool :=
  letztesAnbotBekanntgegeben && schlussVerkuendet

/-! ## Unzulässige Bieterabsprachen (§ 86) -/

/-- Was jemand in der Vereinbarung verspricht (§ 86 Abs 1 Satz 1). -/
inductive Zusage86 where
  /-- Als Mitbieter nicht zu erscheinen. -/
  | nichtErscheinen
  /-- Nur bis zu einem bestimmten Preis mitzubieten. -/
  | nurBisPreis
  /-- Sonst nur nach einem gegebenen Maßstab mitzubieten. -/
  | nurNachMassstab
  /-- Gar nicht mitzubieten. -/
  | garNichtMitbieten
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 86 Abs 1 Satz 1:** Ist die Zusage eine der genannten (Vereinbarung ‚im Sinn des Abs. 1‘)?
    * @key p86/abs1/satz1 -/
def erfasst86 : Zusage86 → Bool
  | .andere => false
  | _ => true

/-- **§ 86 Abs 1 Satz 1:** Ist die Vereinbarung gültig? Eine erfasste ‚ungültig‘ (`ausgeschlossen`); über andere sagt § 86 nichts.
    * @key p86/abs1/satz1 -/
def vereinbarung86 (z : Zusage86) : Ausgang :=
  if erfasst86 z then .ausgeschlossen else .nichtGeregelt

/-- **§ 86 Abs 1 Satz 2:** Können die für die Erfüllung des Versprechens zugesicherten Vorteile eingeklagt werden? Bei einer erfassten Zusage nicht (`ausgeschlossen`); sonst sagt Satz 2 nichts.
    * @key p86/abs1/satz2 -/
def einklagbar86 (z : Zusage86) : Ausgang :=
  if erfasst86 z then .ausgeschlossen else .nichtGeregelt

/-- **§ 86 Abs 1 Satz 3:** Kann zurückgefordert werden, was für die Zusage wirklich gezahlt oder übergeben worden ist (Tatsache)? Bei einer erfassten Zusage `besteht`; sonst sagt Satz 3 nichts.
    * @key p86/abs1/satz3 -/
def rueckforderung86 (z : Zusage86) (geleistet : Bool) : Ausgang :=
  if erfasst86 z && geleistet then .besteht else .nichtGeregelt

/-- Wann die Vereinbarung geschlossen oder zu schließen versucht wird (§ 86 Abs 2 und 3). -/
inductive Zeitpunkt86 where
  /-- Vor dem Versteigerungsverfahren. -/
  | vorDemVerfahren
  /-- Im Versteigerungsverfahren, vor dem Versteigerungstermin. -/
  | imVerfahrenVorDemTermin
  /-- Während des Versteigerungstermins. -/
  | imTermin
  /-- Im Versteigerungsverfahren, nach dem Versteigerungstermin. -/
  | imVerfahrenNachDemTermin
  deriving DecidableEq, Repr

/-- Was die Person tut (§ 86 Abs 2 und 3). -/
inductive Verhalten86 where
  /-- Sie schließt die Vereinbarung. -/
  | schliesst
  /-- Sie versucht, sie zu schließen. -/
  | versucht
  /-- Weder noch. -/
  | keines
  deriving DecidableEq, Repr

/-- **§ 86 Abs 2:** Kann das Gericht über die Person eine Ordnungsstrafe in der gegebenen Höhe (in Cent) verhängen? Über 10 000 Euro nicht (‚bis zu‘, `ausgeschlossen`, vorrangig). Sonst Befugnis (`besteht`), wenn sie ‚während des Versteigerungsverfahrens‘ eine Vereinbarung im Sinn des Abs 1 schließt oder zu schließen versucht; sonst sagt Abs 2 nichts. Die Bemessung bleibt Ermessen. Ein Betrag von null Cent: `none`.
    * @key p86/abs2 -/
def ordnungsstrafe86 (z : Zusage86) (t : Zeitpunkt86) (v : Verhalten86) (betrag : Nat) : Option Ausgang :=
  if betrag = 0 then none
  else if 1000000 < betrag then some .ausgeschlossen
  else some (if erfasst86 z && v != .keines && t != .vorDemVerfahren then .besteht else .nichtGeregelt)

/-- **§ 86 Abs 3:** Kann die Person vom Bieten ausgeschlossen werden? Befugnis (`besteht`), wenn sie ‚vor oder während des Versteigerungstermins‘ eine Vereinbarung im Sinn des Abs 1 schließt oder zu schließen versucht; sonst sagt Abs 3 nichts. Ob sie ausgeschlossen wurde, ist eine Tatsache (`zulassung85`).
    * @key p86/abs3 -/
def ausschluss86 (z : Zusage86) (t : Zeitpunkt86) (v : Verhalten86) : Ausgang :=
  if erfasst86 z && v != .keines && t != .imVerfahrenNachDemTermin then .besteht else .nichtGeregelt

/-! ## Verteilung (§§ 87, 87a) -/

/-- **§ 87 Abs 1 Satz 1:** Ist von Amts wegen eine Verteilungstagsatzung anzuberaumen? ‚Zur Verteilung des Erlöses‘: bei einem Erlös über null Cent mit dem Vorbehalt (`vorbehalt84a`); ohne Erlös sagt Satz 1 nichts.
    * @key p87/abs1/satz1 -/
def tagsatzung87 (erloes : Nat) (andersBestimmt : Wertung) : Ausgang :=
  if erloes = 0 then .nichtGeregelt else vorbehalt84a andersBestimmt

/-- Eine Person, die zur Verteilungstagsatzung geladen werden könnte (§ 87 Abs 1 Satz 3). -/
inductive Beteiligter87 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein Gläubiger: ob er aus den Akten ersichtlich und ob er vollständig befriedigt ist. -/
  | glaeubiger (ausDenAktenErsichtlich vollstaendigBefriedigt : Bool)
  /-- Jede andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Satz 3:** Ist die Person zu laden? Der Verpflichtete und jeder aus den Akten ersichtliche, noch nicht vollständig befriedigte Gläubiger: `besteht`; über andere sagt Satz 3 nichts.
    * @key p87/abs1/satz3 -/
def ladung87 : Beteiligter87 → Ausgang
  | .verpflichteter => .besteht
  | .glaeubiger ersichtlich befriedigt => if ersichtlich && !befriedigt then .besteht else .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-- Was nach § 87 Abs 2 verteilt wird. -/
inductive Gegenstand87 where
  /-- Die bei einer Zwangsverwaltung erzielten Erträgnisse. -/
  | ertraegnisseZwangsverwaltung
  /-- Der Erlös aus der Verwertung. -/
  | erloesVerwertung
  deriving DecidableEq, Repr

/-- **§ 87 Abs 2:** Nach welchen Bestimmungen bei der Verteilung vorzugehen ist.
    * @key p87/abs2 -/
def ziel87 : Gegenstand87 → Ziel84a
  | .ertraegnisseZwangsverwaltung => .zwangsverwaltungLiegenschaften
  | .erloesVerwertung => .exekutionBeweglicheSachen

/-- **§ 87 Abs 2:** Hat das Exekutionsgericht bei der Verteilung des Gegenstands nach den Bestimmungen der Gruppe vorzugehen? Für die Gruppe nach `ziel87` mit dem Vorbehalt (`vorbehalt84a`); für eine andere sagt Abs 2 nichts.
    * @key p87/abs2 -/
def anwendung87 (g : Gegenstand87) (z : Ziel84a) (andersBestimmt : Wertung) : Ausgang :=
  if ziel87 g = z then vorbehalt84a andersBestimmt else .nichtGeregelt

/-- Eine Aufgabe des Verwalters bei der Verteilung (§ 87a). -/
inductive Aufgabe87a where
  /-- Den Verteilungsentwurf erstellen (Satz 1). -/
  | verteilungsentwurf
  /-- Den Verteilungsbeschluss des Exekutionsgerichts ausführen (Satz 1). -/
  | beschlussAusfuehren
  /-- Den Vollzug der Verteilung dem Gericht nachweisen (Satz 2). -/
  | vollzugNachweisen
  deriving DecidableEq, Repr

/-- **§ 87a:** Trifft den Verwalter (`Verwalter79.Art79`) die Aufgabe? ‚Der Verwalter‘: Den Verteilungsentwurf hat er zu erstellen (`besteht`); den Verteilungsbeschluss auszuführen, sobald er gefasst ist (Tatsache); den Vollzug nachzuweisen, sobald die Verteilung vollzogen ist (Tatsache). Vorher sagt § 87a nichts. Den Zwangsverwalter nennt § 87a nicht, und § 79 Abs 4 erstreckt nur die §§ 79 bis 84 auf ihn: ‚nicht geregelt‘ (die Verteilung der Erträgnisse folgt § 87 Abs 2). Vollzogen ohne Beschluss ist unmöglich: `none`.
    * @key p87a/t1/satz1
    * @key p87a/t1/satz2 -/
def pflicht87a (art : Verwalter79.Art79) (a : Aufgabe87a) (beschlussGefasst vollzogen : Bool) : Option Ausgang :=
  if vollzogen && !beschlussGefasst then none
  else if art = .zwangsverwalter then some .nichtGeregelt
  else some (match a with
    | .verteilungsentwurf => .besteht
    | .beschlussAusfuehren => if beschlussGefasst then .besteht else .nichtGeregelt
    | .vollzugNachweisen => if vollzogen then .besteht else .nichtGeregelt)

/-! ## Verträge mit Dritten (§ 87b) -/

/-- **§ 87b Satz 1:** Tritt der Ersteher in den Vertrag mit dem Dritten ein? ‚Mit Erteilung des Zuschlags‘ (Tatsache), wenn vom Bestand des Vertrags die Funktion und der Wert des Vermögensobjekts maßgeblich abhängen (je eine Wertung, Kleene-‚und‘): `besteht`; sonst sagt Satz 1 nichts.
    * @key p87b/t1/satz1 -/
def eintritt87b (zuschlagErteilt : Bool) (funktionHaengtAb wertHaengtAb : Wertung) : Ausgang :=
  if zuschlagErteilt then folgeWenn (Wertung.und funktionHaengtAb wertHaengtAb) else .nichtGeregelt

/-- Ein Schritt des Gerichts nach § 87b Satz 2. -/
inductive Schritt87b where
  /-- Die Einvernehmung des Dritten. -/
  | einvernehmung
  /-- Die Feststellung des Eintritts. -/
  | feststellung
  deriving DecidableEq, Repr

/-- **§ 87b Satz 2:** Hat das Exekutionsgericht den Schritt zu setzen? Nur ‚auf Antrag‘ (Tatsache; ohne Antrag sagt Satz 2 nichts): den Dritten einzuvernehmen (`besteht`) und den Eintritt festzustellen, so wie er nach `eintritt87b` ausgeht (Eingabe).
    * @key p87b/t1/satz2 -/
def schritt87b (s : Schritt87b) (antrag : Bool) (eintritt : Ausgang) : Ausgang :=
  if !antrag then .nichtGeregelt
  else match s with
    | .einvernehmung => .besteht
    | .feststellung => eintritt

/-- Worauf der Dritte die Kündigung stützt (§ 87b Satz 3). -/
inductive Grund87b where
  /-- Auf den Vertragsübergang. -/
  | vertragsuebergang
  /-- Auf einen sonstigen vereinbarten oder gesetzlichen Grund. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 87b Satz 3:** Ist der Dritte zur Kündigung berechtigt? Aus dem Vertragsübergang (nur wenn der Ersteher eingetreten ist, Ausgang nach `eintritt87b`) nicht, ‚sofern ihm die Fortsetzung des Vertrags mit dem Ersteher zumutbar ist‘ (Wertung): `ausgeschlossen`; ist sie nicht zumutbar, sagt Satz 3 nichts. Sonstige Gründe bleiben ‚unberührt‘ (‚nicht geregelt‘).
    * @key p87b/t1/satz3 -/
def kuendigung87b (eintritt : Ausgang) (g : Grund87b) (zumutbar : Wertung) : Ausgang :=
  match g, eintritt with
  | .sonstiger, _ => .nichtGeregelt
  | .vertragsuebergang, .besteht => ausschlussWenn zumutbar
  | .vertragsuebergang, .offen => if zumutbar = .nein then .nichtGeregelt else .offen
  | .vertragsuebergang, _ => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 84a, Umfang des Verweises (für alle Eingaben):** Die Bestimmungen einer Gruppe sind genau dann anzuwenden, wenn § 84a für den Gegenstand auf sie verweist und die EO nichts anderes bestimmt; für eine andere Gruppe ‚nicht geregelt‘. Die drei Ziele sind verschieden. Umfangssatz der Verweisfunktion. -/
theorem anwendung84a_umfang (g : Gegenstand84a) (z : Ziel84a) (w : Wertung) :
    (anwendung84a g z w = .besteht ↔ z = ziel84a g ∧ w = .nein) ∧
    (z ≠ ziel84a g → anwendung84a g z w = .nichtGeregelt) ∧
    (∀ g' : Gegenstand84a, ziel84a g = ziel84a g' → g = g') := by
  refine ⟨?_, ?_, ?_⟩
  · cases g <;> cases z <;> cases w <;> decide
  · intro hz
    have h : ¬ ziel84a g = z := fun h => hz h.symm
    simp [anwendung84a, h]
  · intro g'; cases g <;> cases g' <;> decide

/-- **§ 84a:** Verwertung beweglichen Vermögens: Verwertung beweglicher Sachen anzuwenden; bestimmt die EO anderes, ‚nicht geregelt‘; offen bleibt offen; Exekution auf Geldforderungen nicht. -/
theorem anwendung84a_beispiele :
    anwendung84a .verwertungBeweglich .verwertungBeweglicheSachen .nein = .besteht ∧
    anwendung84a .verwertungBeweglich .verwertungBeweglicheSachen .ja = .nichtGeregelt ∧
    anwendung84a .verwertungBeweglich .verwertungBeweglicheSachen .offen = .offen ∧
    anwendung84a .verwertungBeweglich .exekutionGeldforderungen .nein = .nichtGeregelt ∧
    anwendung84a .ueberweisungZurEinziehung .exekutionGeldforderungen .nein = .besteht ∧
    anwendung84a .zwangsverwaltungBeweglich .zwangsverwaltungLiegenschaften .nein = .besteht := by decide

/-- **Abgleich § 87 Abs 2 mit § 84a (für alle Eingaben):** Für die Erträgnisse der Zwangsverwaltung verweist § 87 Abs 2 genau wie § 84a Z 1. Für den Erlös der Verwertung verweist § 87 Abs 2 auf die Exekution auf bewegliche Sachen, § 84a Z 2 auf die Verwertung beweglicher Sachen: die Ziele sind verschieden. -/
theorem verteilung87_wie_84a (z : Ziel84a) (w : Wertung) :
    anwendung87 .ertraegnisseZwangsverwaltung z w = anwendung84a .zwangsverwaltungBeweglich z w ∧
    ziel87 .erloesVerwertung ≠ ziel84a .verwertungBeweglich ∧
    anwendung87 .erloesVerwertung .exekutionBeweglicheSachen .nein = .besteht ∧
    anwendung84a .verwertungBeweglich .exekutionBeweglicheSachen .nein = .nichtGeregelt := by
  refine ⟨?_, by decide, by decide, by decide⟩
  cases z <;> cases w <;> decide

/-- **§ 85 Abs 1 und § 87 Abs 1 Satz 2 mit § 71 (für jede Verfügung):** Beide Termine werden durch Aufnahme in die Ediktsdatei bekannt gemacht. In Zeitungen trägt § 71 Abs 2 die Bekanntmachung nur beim Versteigerungstermin, und nur wenn verfügt; bei der Verteilungstagsatzung nie. Öffentlich ist der Versteigerungstermin. -/
theorem edikt85_87 (v : Bool) :
    edikt85 .versteigerungstermin .ediktsdatei v = .besteht ∧ edikt85 .verteilungstagsatzung .ediktsdatei v = .besteht ∧
    edikt85 .verteilungstagsatzung .zeitung v = .nichtGeregelt ∧
    edikt85 .versteigerungstermin .zeitung true = .besteht ∧ edikt85 .versteigerungstermin .zeitung false = .nichtGeregelt ∧
    edikt85 .versteigerungstermin .sonst true = .besteht ∧
    oeffentlich85 .versteigerungstermin = .besteht ∧ oeffentlich85 .verteilungstagsatzung = .nichtGeregelt := by
  cases v <;> decide

/-- **§ 85 Abs 2, Grenzen:** Schätzwert 1 000,01 Euro: 500,01 Euro erreicht, 500 Euro nicht (berücksichtigt bzw. ausgeschlossen). Goldsache, Schätzwert 1 000 Euro, Metallwert 600 Euro: 600 Euro erreicht, 599,99 Euro nicht. Metallwert unter dem halben Schätzwert: der halbe Schätzwert gilt. Nicht geschätzt: `offen`. -/
theorem geringstesGebot85_grenzen :
    erreicht85 .sonstige (some 100001) 50001 = .ja ∧ erreicht85 .sonstige (some 100001) 50000 = .nein ∧
    beruecksichtigung85 .sonstige (some 100001) 50001 = .nichtGeregelt ∧
    beruecksichtigung85 .sonstige (some 100001) 50000 = .ausgeschlossen ∧
    erreicht85 (.goldSilber 60000) (some 100000) 60000 = .ja ∧ erreicht85 (.goldSilber 60000) (some 100000) 59999 = .nein ∧
    erreicht85 (.goldSilber 40000) (some 100000) 50000 = .ja ∧ erreicht85 (.goldSilber 40000) (some 100000) 49999 = .nein ∧
    erreicht85 .sonstige none 50000 = .offen ∧ beruecksichtigung85 .sonstige none 50000 = .offen := by decide

/-- **§ 85 Abs 3, Grenzen:** Schätzwert 100 000 Euro: Stufe 10 000 Euro zulässig, 10 000,01 Euro nicht. Schätzwert 200 000 Euro (geringstes Gebot genau 100 000 Euro): 10 Prozent, 20 000 Euro zulässig. Schätzwert 200 000,02 Euro (geringstes Gebot 100 000,01 Euro): 5 Prozent, 10 000 Euro zulässig, 10 000,01 Euro nicht. Goldsache mit Metallwert 100 000,01 Euro: 5 Prozent. Im Internet keine Stufe; Stufe null `none`. -/
theorem stufe85_grenzen :
    stufe85 false .sonstige 10000000 1000000 = some .besteht ∧ stufe85 false .sonstige 10000000 1000001 = some .ausgeschlossen ∧
    stufe85 false .sonstige 20000000 2000000 = some .besteht ∧
    stufe85 false .sonstige 20000002 1000000 = some .besteht ∧ stufe85 false .sonstige 20000002 1000001 = some .ausgeschlossen ∧
    stufe85 false .sonstige 20000000 1000001 = some .besteht ∧
    stufe85 false (.goldSilber 10000001) 20000000 1000001 = some .ausgeschlossen ∧
    stufe85 false (.goldSilber 10000000) 20000000 1000001 = some .besteht ∧
    stufe85 true .sonstige 10000000 100000 = some .ausgeschlossen ∧ stufe85 false .sonstige 10000000 0 = none := by decide

/-- **§ 85 Abs 4 bis 6:** Jede Person des Abs 4 ist ausgeschlossen, auch als Vertreter; ein Anbot im Namen des Verpflichteten ebenso. Ein Vertreter mit beglaubigter Vollmacht oder als Rechtsanwalt mit Berufung: ‚nicht geregelt‘; ohne Nachweis oder mit bloßer Berufung eines anderen: ausgeschlossen. Unter dem geringsten Gebot oder bei fehlenden Anforderungen ausgeschlossen, bei offenen Anforderungen `offen`; Gebot null `none`. -/
theorem zulassung85_beispiele :
    zulassung85 .leitendePerson .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .schriftfuehrer .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .schaetzer (.fremderName .sonstige .oeffentlicheUrkunde) false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .bediensteterAuktionshalle .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .bediensteterVersteigerungshaus .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .verpflichteter .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .vertreterDesVerpflichteten .eigenerName false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .sonstige (.fremderName .verpflichteter .beglaubigteVollmacht) false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .sonstige .eigenerName false .sonstige (some 100000) 60000 .ja = some .nichtGeregelt ∧
    zulassung85 .sonstige (.fremderName .sonstige .beglaubigteVollmacht) false .sonstige (some 100000) 60000 .ja = some .nichtGeregelt ∧
    zulassung85 .sonstige (.fremderName .sonstige .berufungAnwaltNotar) false .sonstige (some 100000) 60000 .ja = some .nichtGeregelt ∧
    zulassung85 .sonstige (.fremderName .sonstige .berufungSonst) false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .sonstige (.fremderName .sonstige .keiner) false .sonstige (some 100000) 60000 .ja = some .ausgeschlossen ∧
    zulassung85 .sonstige .eigenerName false .sonstige (some 100000) 49999 .ja = some .ausgeschlossen ∧
    zulassung85 .sonstige .eigenerName false .sonstige (some 100000) 60000 .nein = some .ausgeschlossen ∧
    zulassung85 .sonstige .eigenerName false .sonstige (some 100000) 60000 .offen = some .offen ∧
    zulassung85 .sonstige .eigenerName false .sonstige none 60000 .ja = some .offen ∧
    zulassung85 .sonstige .eigenerName false .sonstige (some 100000) 0 .ja = none := by decide

/-- **§ 85 Abs 4 mit § 86 Abs 3 (für alle übrigen Eingaben):** Wer nach § 86 Abs 3 vom Bieten ausgeschlossen wurde, ist mit jedem Gebot über null Cent nicht zuzulassen. -/
theorem zulassung85_ausschluss86 (p : Person85) (h : Handeln85) (s : Sache85) (w : Option Nat) (g : Nat) (a : Wertung) (hg : 0 < g) :
    zulassung85 p h true s w g a = some .ausgeschlossen := by
  have : ¬ g = 0 := by omega
  simp [zulassung85, this]

/-- **§ 85 Abs 5 Satz 2 und 3:** Urkunden zum Akt bei Nachweis durch Urkunde oder beglaubigte Vollmacht, nicht bei Berufung eines Rechtsanwalts. Name erst nach Schluss: auf Antrag bei erheblichen Gründen; ohne Antrag oder im eigenen Namen ‚nicht geregelt‘. -/
theorem vertretung85_beispiele :
    urkundenZumAkt85 (.fremderName .sonstige .oeffentlicheUrkunde) = .besteht ∧
    urkundenZumAkt85 (.fremderName .sonstige .beglaubigteVollmacht) = .besteht ∧
    urkundenZumAkt85 (.fremderName .sonstige .berufungAnwaltNotar) = .nichtGeregelt ∧ urkundenZumAkt85 .eigenerName = .nichtGeregelt ∧
    nameErstNachSchluss85 (.fremderName .sonstige .beglaubigteVollmacht) true .ja = .besteht ∧
    nameErstNachSchluss85 (.fremderName .sonstige .beglaubigteVollmacht) true .offen = .offen ∧
    nameErstNachSchluss85 (.fremderName .sonstige .beglaubigteVollmacht) false .ja = .nichtGeregelt ∧
    nameErstNachSchluss85 .eigenerName true .ja = .nichtGeregelt := by decide

/-- **§ 85 Abs 7, Lesarten:** Ohne höheres Anbot gebunden, mit zugelassenem höheren frei; mit abgegebenem, nicht zugelassenem höheren nach der einen Lesart frei, nach der anderen gebunden (beide `offen`). Durch Einstellung frei; ein nicht zugelassenes Anbot bindet nach Abs 7 nicht (‚nicht geregelt‘). -/
theorem bindung85_lesarten :
    bindung85 true false .keines = .besteht ∧ bindung85 true false .zugelassen = .ausgeschlossen ∧
    bindungNach85 .abgegeben true false .abgegebenNichtZugelassen = .ausgeschlossen ∧
    bindungNach85 .zugelassen true false .abgegebenNichtZugelassen = .besteht ∧
    bindung85 true false .abgegebenNichtZugelassen = .offen ∧
    bindung85 true true .keines = .ausgeschlossen ∧ bindung85 false false .keines = .nichtGeregelt ∧
    bindung85 false true .keines = .nichtGeregelt := by decide

/-- **§ 85 Abs 2 Satz 4 und Abs 9, Grenzen:** Schätzwert 1 000 Euro, Meistbot 500 Euro: nach zwei Aufforderungen Zuschlag, nach einer ‚nicht geregelt‘; Meistbot 499,99 Euro: ausgeschlossen. Unbewegliche Sache ohne Vadium ‚nicht geregelt‘, mit Vadium Zuschlag. Nicht geschätzt: `offen`. Meistbot null: `none`. Überlegungsfrist auf Verlangen, wenn kurz. -/
theorem zuschlag85_beispiele :
    zuschlag85 .sonstige (some 100000) 50000 2 false false false = some .besteht ∧
    zuschlag85 .sonstige (some 100000) 50000 1 false false false = some .nichtGeregelt ∧
    zuschlag85 .sonstige (some 100000) 49999 2 false false false = some .ausgeschlossen ∧
    zuschlag85 .sonstige (some 100000) 50000 2 false true false = some .nichtGeregelt ∧
    zuschlag85 .sonstige (some 100000) 50000 2 false true true = some .besteht ∧
    zuschlag85 .sonstige (some 100000) 50000 2 true false false = some .nichtGeregelt ∧
    zuschlag85 .sonstige none 50000 2 false false false = some .offen ∧
    zuschlag85 .sonstige (some 100000) 0 2 false false false = none ∧
    ueberlegungsfrist85 true .ja = .besteht ∧ ueberlegungsfrist85 true .nein = .nichtGeregelt ∧
    ueberlegungsfrist85 false .ja = .nichtGeregelt := by decide

/-- **§ 85 Abs 9 Satz 2 und 3 (Tatfrage):** Eingehalten nur, wenn das letzte Anbot noch einmal bekannt gegeben und der Schluss verkündet ist. -/
theorem vorgabenSchluss85_beispiele :
    vorgabenSchluss85 true true = true ∧ vorgabenSchluss85 true false = false ∧ vorgabenSchluss85 false true = false := by decide

/-- **§ 85 Abs 2 Satz 4 (für alle Eingaben):** Erreicht das Meistbot das geringste Gebot nicht, ist der Zuschlag ausgeschlossen, gleich wie oft aufgefordert wurde und ob das Vadium erlegt ist. -/
theorem zuschlag85_nie_unter_geringstem (s : Sache85) (w m a : Nat) (h u v : Bool) (hm : 0 < m)
    (hg : geringstesHoechstens85 s w m = false) : zuschlag85 s (some w) m a h u v = some .ausgeschlossen := by
  have : ¬ m = 0 := by omega
  simp [zuschlag85, erreicht85, hg, this, Wertung.ofBool]

/-- **§ 85 Abs 8 und 9 (für alle Eingaben):** Wird ein höheres Anbot abgegeben, ist die Versteigerung fortzusetzen und der Zuschlag hat nicht zu erfolgen. -/
theorem fortsetzung85_vor_zuschlag (s : Sache85) (w : Option Nat) (m a : Nat) (u v : Bool) :
    fortsetzung85 true = .besteht ∧ zuschlag85 s w m a true u v ≠ some .besteht := by
  refine ⟨rfl, ?_⟩
  unfold zuschlag85
  by_cases hm : m = 0
  · simp [hm]
  · simp only [hm, ite_false]
    cases erreicht85 s w m <;> simp

/-- **§ 86 Abs 1:** Jede genannte Zusage ist ungültig, der Vorteil nicht einklagbar, das Geleistete rückforderbar; eine andere Zusage ‚nicht geregelt‘; ohne Leistung keine Rückforderung nach Satz 3. -/
theorem vereinbarung86_beispiele :
    vereinbarung86 .nichtErscheinen = .ausgeschlossen ∧ vereinbarung86 .nurBisPreis = .ausgeschlossen ∧
    vereinbarung86 .nurNachMassstab = .ausgeschlossen ∧ vereinbarung86 .garNichtMitbieten = .ausgeschlossen ∧
    vereinbarung86 .andere = .nichtGeregelt ∧
    einklagbar86 .garNichtMitbieten = .ausgeschlossen ∧ einklagbar86 .andere = .nichtGeregelt ∧
    rueckforderung86 .nurBisPreis true = .besteht ∧ rueckforderung86 .nurBisPreis false = .nichtGeregelt ∧
    rueckforderung86 .andere true = .nichtGeregelt := by decide

/-- **Abgleich mit § 292c StGB (für alle Bieterabsprachen):** Erfüllt eine Bieterabsprache, deren Zusage nach `erfasst86` eingeordnet ist, den Tatbestand des § 292c StGB, ist die Vereinbarung nach § 86 Abs 1 ungültig und der Vorteil nicht einklagbar. -/
theorem strafbar292c_dann_ungueltig86 (z : Zusage86) (b : StGB.Exekutionsdelikte.Bieterabsprache) (r : StGB.Ehre.Strafrahmen)
    (hz : b.zusageMitbieten = Wertung.ofBool (erfasst86 z))
    (h : b.beurteile = .tatbestandErfuellt r) : vereinbarung86 z = .ausgeschlossen ∧ einklagbar86 z = .ausgeschlossen := by
  cases hz' : erfasst86 z
  · exfalso
    rw [hz', Wertung.ofBool] at hz
    obtain ⟨s, v, zm, vt, oa⟩ := b
    simp only at hz
    subst hz
    cases s <;> cases v <;> cases vt <;> cases oa <;>
      simp [StGB.Exekutionsdelikte.Bieterabsprache.beurteile, StGB.Exekutionsdelikte.auswerten, Wertung.und] at h
  · simp [vereinbarung86, einklagbar86, hz']

/-- **§ 86 reicht weiter als § 292c StGB:** Eine Zusage, gar nicht mitzubieten, ohne Vorteil: nach § 292c kein Tatbestand, nach § 86 Abs 1 trotzdem ungültig. -/
theorem ungueltig86_ohne_vorteil :
    ({ StGB.Exekutionsdelikte.musterBieter .nehmend with vorteil := .nein } : StGB.Exekutionsdelikte.Bieterabsprache).beurteile
      = .keinTatbestand ∧
    vereinbarung86 .garNichtMitbieten = .ausgeschlossen := by decide

/-- **Abgleich mit § 1174 ABGB (für alle Wertungen):** Für das, was für eine erfasste Zusage geleistet wurde, gibt § 86 Abs 1 Satz 3 die Rückforderung. Der Wortlaut des § 1174 Abs 1 Satz 1 ABGB schlösse sie aus, wenn die Leistung wissentlich zur Bewirkung einer unerlaubten Handlung gegeben wurde; mit den Rechtssätzen zu § 1174 (Leistung in Erfüllung eines nach § 86 ungültigen Vertrags) schließt er sie nie aus. -/
theorem rueckforderung86_und_1174 (z : Zusage86) (e : Wertung) (hz : erfasst86 z = true) :
    rueckforderung86 z true = .besteht ∧
    ABGB.UnerlaubterZweck.rueckforderungsverbot .wortlaut .bewirkung true .ja e (vereinbarung86 z = .ausgeschlossen) = .ja ∧
    ∀ h : Wertung, ABGB.UnerlaubterZweck.rueckforderungsverbot .mitRechtsprechung .bewirkung true h e
      (vereinbarung86 z = .ausgeschlossen) = .nein := by
  refine ⟨by simp [rueckforderung86, hz], rfl, ?_⟩
  intro h
  have hv : vereinbarung86 z = .ausgeschlossen := by simp [vereinbarung86, hz]
  simp only [hv, decide_true]
  cases h <;> cases e <;> rfl

/-- **§ 86 Abs 2 und 3, Zeiträume (für jede erfasste Zusage und jedes Verhalten):** Vor dem Versteigerungsverfahren trägt nur Abs 3 (Ausschluss vom Bieten), nach dem Termin nur Abs 2 (Ordnungsstrafe), vor und während des Termins im Verfahren beide. Ohne Verhalten keines von beiden. -/
theorem zeitraum86 (z : Zusage86) (v : Verhalten86) (hz : erfasst86 z = true) (hv : v ≠ .keines) :
    ausschluss86 z .vorDemVerfahren v = .besteht ∧ ordnungsstrafe86 z .vorDemVerfahren v 100000 = some .nichtGeregelt ∧
    ausschluss86 z .imVerfahrenNachDemTermin v = .nichtGeregelt ∧
    ordnungsstrafe86 z .imVerfahrenNachDemTermin v 100000 = some .besteht ∧
    ausschluss86 z .imTermin v = .besteht ∧ ordnungsstrafe86 z .imTermin v 100000 = some .besteht ∧
    ausschluss86 z .imVerfahrenVorDemTermin v = .besteht ∧ ordnungsstrafe86 z .imVerfahrenVorDemTermin v 100000 = some .besteht ∧
    ausschluss86 z .imTermin .keines = .nichtGeregelt ∧ ordnungsstrafe86 z .imTermin .keines 100000 = some .nichtGeregelt := by
  cases v
  · simp [ausschluss86, ordnungsstrafe86, hz]
  · simp [ausschluss86, ordnungsstrafe86, hz]
  · exact absurd rfl hv

/-- **§ 86 Abs 2, Grenzen:** 10 000 Euro zulässig, 10 000,01 Euro ausgeschlossen (auch ohne Tatbestand); der Versuch genügt; eine andere Zusage ‚nicht geregelt‘; null Cent `none`. -/
theorem ordnungsstrafe86_grenzen :
    ordnungsstrafe86 .nurBisPreis .imTermin .schliesst 1000000 = some .besteht ∧
    ordnungsstrafe86 .nurBisPreis .imTermin .schliesst 1000001 = some .ausgeschlossen ∧
    ordnungsstrafe86 .andere .imTermin .schliesst 1000001 = some .ausgeschlossen ∧
    ordnungsstrafe86 .nurBisPreis .imTermin .versucht 1 = some .besteht ∧
    ordnungsstrafe86 .andere .imTermin .schliesst 1000000 = some .nichtGeregelt ∧
    ordnungsstrafe86 .nurBisPreis .imTermin .schliesst 0 = none ∧
    ausschluss86 .andere .imTermin .schliesst = .nichtGeregelt := by decide

/-- **Abgleich mit § 220 Abs 1 ZPO (für alle Beträge bis 2 000 Euro):** Bis 2 000 Euro ist die Ordnungsstrafe nach § 220 ZPO zulässig, und § 86 Abs 2 gibt die Befugnis für jede erfasste Zusage im Verfahren. Bei 5 000 Euro weichen die Rahmen ab: § 86 Abs 2 erlaubt sie, § 220 Abs 1 nicht; weil die EO hier anderes anordnet, sagt die ZPO über § 78 dazu nichts (`Kosten74.sinngemaess78`). -/
theorem ordnungsstrafe86_und_220 (z : Zusage86) (n : Nat) (hz : erfasst86 z = true) (h0 : 0 < n) (hn : n ≤ 200000) :
    ZPO.Strafen220.ordnungsstrafeZulaessig n = .besteht ∧ ordnungsstrafe86 z .imTermin .schliesst n = some .besteht ∧
    ordnungsstrafe86 z .imTermin .schliesst 500000 = some .besteht ∧
    ZPO.Strafen220.ordnungsstrafeZulaessig 500000 = .ausgeschlossen ∧
    Kosten74.sinngemaess78 .sonstige .ja (ZPO.Strafen220.ordnungsstrafeZulaessig 500000) = .nichtGeregelt := by
  have h1 : ¬ n = 0 := by omega
  have h2 : ¬ 1000000 < n := by omega
  refine ⟨?_, ?_, ?_, by decide, by decide⟩
  · simp [ZPO.Strafen220.ordnungsstrafeZulaessig, ZPO.Strafen220.ordnungsstrafeHoechstbetragCent, hn]
  · simp [ordnungsstrafe86, hz, h1, h2]
  · simp [ordnungsstrafe86, hz]

/-- **§ 87 Abs 1 Satz 1:** Erlös 1 Cent, nichts anderes bestimmt: Tagsatzung anzuberaumen; anderes bestimmt: ‚nicht geregelt‘; offen bleibt offen; kein Erlös: ‚nicht geregelt‘. -/
theorem tagsatzung87_beispiele :
    tagsatzung87 1 .nein = .besteht ∧ tagsatzung87 1 .ja = .nichtGeregelt ∧ tagsatzung87 1 .offen = .offen ∧
    tagsatzung87 0 .nein = .nichtGeregelt := by decide

/-- **§ 87 Abs 1 Satz 3:** Zu laden sind der Verpflichtete und der aus den Akten ersichtliche, nicht vollständig befriedigte Gläubiger; der vollständig befriedigte, der nicht ersichtliche Gläubiger und andere: ‚nicht geregelt‘. -/
theorem ladung87_beispiele :
    ladung87 .verpflichteter = .besteht ∧ ladung87 (.glaeubiger true false) = .besteht ∧
    ladung87 (.glaeubiger true true) = .nichtGeregelt ∧ ladung87 (.glaeubiger false false) = .nichtGeregelt ∧
    ladung87 .sonstiger = .nichtGeregelt := by decide

/-- **§ 87a:** Den Entwurf hat der Verwalter immer zu erstellen; den Beschluss auszuführen erst, wenn er gefasst ist; den Vollzug nachzuweisen erst nach dem Vollzug; den Zwangsverwalter nennt § 87a nicht; vollzogen ohne Beschluss: `none`. -/
theorem pflicht87a_beispiele :
    pflicht87a .verwalter .verteilungsentwurf false false = some .besteht ∧
    pflicht87a .verwalter .beschlussAusfuehren false false = some .nichtGeregelt ∧
    pflicht87a .verwalter .beschlussAusfuehren true false = some .besteht ∧
    pflicht87a .verwalter .vollzugNachweisen true false = some .nichtGeregelt ∧
    pflicht87a .verwalter .vollzugNachweisen true true = some .besteht ∧
    pflicht87a .zwangsverwalter .verteilungsentwurf false false = some .nichtGeregelt ∧
    pflicht87a .zwangsverwalter .vollzugNachweisen true true = some .nichtGeregelt ∧
    pflicht87a .verwalter .vollzugNachweisen false true = none ∧ pflicht87a .verwalter .verteilungsentwurf false true = none ∧
    pflicht87a .zwangsverwalter .verteilungsentwurf false true = none := by decide

/-- **§ 87b Satz 1 und 2:** Mit Zuschlag und beiden Abhängigkeiten tritt der Ersteher ein; hängt der Wert nicht ab, ‚nicht geregelt‘; offen bleibt offen; ohne Zuschlag ‚nicht geregelt‘. Auf Antrag: einvernehmen und feststellen; ohne Antrag ‚nicht geregelt‘. -/
theorem eintritt87b_beispiele :
    eintritt87b true .ja .ja = .besteht ∧ eintritt87b true .ja .nein = .nichtGeregelt ∧ eintritt87b true .nein .ja = .nichtGeregelt ∧
    eintritt87b true .ja .offen = .offen ∧ eintritt87b false .ja .ja = .nichtGeregelt ∧
    schritt87b .einvernehmung true .nichtGeregelt = .besteht ∧ schritt87b .feststellung true (eintritt87b true .ja .ja) = .besteht ∧
    schritt87b .feststellung true (eintritt87b true .ja .nein) = .nichtGeregelt ∧
    schritt87b .einvernehmung false .besteht = .nichtGeregelt ∧ schritt87b .feststellung false .besteht = .nichtGeregelt := by decide

/-- **§ 87b Satz 3 (für alle Eingaben):** Sonstige Gründe für eine Vertragsbeendigung bleiben unberührt; aus dem Übergang ist die Kündigung bei Zumutbarkeit ausgeschlossen, bei Unzumutbarkeit ‚nicht geregelt‘, ohne Eintritt ‚nicht geregelt‘. -/
theorem kuendigung87b_unberuehrt (e : Ausgang) (w : Wertung) :
    kuendigung87b e .sonstiger w = .nichtGeregelt ∧
    kuendigung87b .besteht .vertragsuebergang .ja = .ausgeschlossen ∧
    kuendigung87b .besteht .vertragsuebergang .nein = .nichtGeregelt ∧
    kuendigung87b .besteht .vertragsuebergang .offen = .offen ∧
    kuendigung87b .offen .vertragsuebergang .ja = .offen ∧ kuendigung87b .offen .vertragsuebergang .nein = .nichtGeregelt ∧
    kuendigung87b .nichtGeregelt .vertragsuebergang .ja = .nichtGeregelt := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide⟩
  cases e <;> rfl

end AustrianLawLean.EO.Versteigerung84a
