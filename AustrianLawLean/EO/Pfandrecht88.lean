import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Ediktsdatei71
import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Zwangsweise Pfandrechtsbegründung (§§ 88 bis 93 EO)

Das Modul erfasst die Erste Abteilung (Zwangsweise Pfandrechtsbegründung) des Ersten Titels über die Exekution auf das unbewegliche Vermögen: die Begründung eines Pfandrechts an einer Liegenschaft, einem Liegenschaftsanteil, einem Superädifikat oder einem Baurecht auf Antrag des betreibenden Gläubigers (§ 88); die Einverleibung im öffentlichen Buch, den Verweis auf das GBG 1955 mit der Rekursfrist von 14 Tagen, die Bezeichnung als vollstreckbar und die Wirkung gegen spätere Erwerber (§ 89); die Anmerkung der Vollstreckbarkeit bei einem schon vertraglich einverleibten Pfandrecht (§ 90); beim Superädifikat den Erwerb durch pfandweise Beschreibung für eine ziffernmäßig bestimmte Geldsumme (§ 91), den Besitz des Verpflichteten (§ 92) und die Durchführung der Beschreibung (§ 93). Die Gegenstände und Lasten kommen aus `EO.Zwangsverwaltung97`, der Anstoß aus `Antraege50.bewilligungAuf54`, die Art der Eintragung aus `GBG.Eintragung`, der Rang aus `GBG.Rangordnung`, das Ende der Rekursfrist aus `Fristart78.ende78` (Verschiebung nach § 126 Abs 2 ZPO), die Rechtzeitigkeit aus `ZPO.Rekursverfahren521.rechtzeitigNachFrist` mit `ZPO.Fristberechnung125.notfristEndeTag` und die öffentliche Bekanntmachung aus `Ediktsdatei71.bekanntmachung71`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 88 (`NOR40233595`), § 89 (`NOR40233596`), § 90 (`NOR40233597`), § 91 (`NOR40233598`), § 92 (`NOR40233599`), § 93 (`NOR40233600`).

Zitate:
* **§ 88 EO:**
  * § 88: „Zu Gunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers ein Pfandrecht an einer Liegenschaft des Verpflichteten oder an einem diesem gehörenden Liegenschaftsanteil, einem Superädifikat oder einem Baurecht begründet werden.“
* **§ 89 EO:**
  * § 89 Abs 1: „Die Pfandrechtsbegründung erfolgt durch Einverleibung des Pfandrechts im öffentlichen Buch.“
  * § 89 Abs 2: „Für die Bewilligung und den Vollzug der Einverleibung gelten die Bestimmungen des GBG 1955 mit der Maßgabe, dass die Frist zur Einbringung von Rekursen 14 Tage beträgt.“
  * § 89 Abs 3 Satz 1: „Bei der bücherlichen Einverleibung des Pfandrechtes ist die Forderung, für die das Pfandrecht eingetragen wird, als vollstreckbar zu bezeichnen.“
  * § 89 Abs 3 Satz 2: „Diese Einverleibung hat die Wirkung, dass wegen der vollstreckbaren Forderung auf die Liegenschaft oder den Liegenschaftsanteil unmittelbar gegen jeden späteren Erwerber derselben Exekution geführt werden kann.“
* **§ 90 EO:**
  * § 90: „Ist eine Forderung vollstreckbar geworden, für die schon auf Grund einer dem Eintritt der Vollstreckbarkeit vorausgehenden Bestellung ein Pfandrecht einverleibt war, so ist auf Antrag des betreibenden Gläubigers die bücherliche Anmerkung der Vollstreckbarkeit zu bewilligen.“
* **§ 91 EO:**
  * § 91 Abs 1: „Bei einem Superädifikat wird das Pfandrecht durch pfandweise Beschreibung erworben.“
  * § 91 Abs 2: „Die Pfändung kann nur für eine ziffernmäßig bestimmte Geldsumme stattfinden; die ziffernmäßige Angabe der vom Verpflichteten zu leistenden Nebengebühren ist nicht notwendig.“
* **§ 92 EO:**
  * § 92 Satz 1: „Die Pfändung ist nur dann vorzunehmen, wenn und soweit das Superädifikat im Besitz oder Mitbesitz des Verpflichteten steht.“
  * § 92 Satz 2: „Wenn dieser Besitz weder dem Exekutionsgericht bekannt ist noch durch Urkunden glaubhaft gemacht wird, hat der Anordnung der Pfändung eine Einvernehmung des Verpflichteten über die Frage des Besitzes vorauszugehen.“
* **§ 93 EO:**
  * § 93 Abs 1: „Der Verpflichtete ist vom Termin der pfandweisen Beschreibung unter Bekanntgabe von Ort und Zeit zu benachrichtigen.“
  * § 93 Abs 2 Satz 1: „Im Protokoll über die pfandweise Beschreibung sind das Superädifikat zu beschreiben und die Person des Besitzers und, falls das Superädifikat mehreren Personen gehört, der Mitbesitzer anzugeben; in das Protokoll ist die Erklärung aufzunehmen, dass das Superädifikat zu Gunsten der vollstreckbaren Forderung des zu benennenden Gläubigers gepfändet ist.“
  * § 93 Abs 2 Satz 2: „Die Forderung ist im Protokoll nach Kapital und Nebengebühren unter Bezugnahme auf den Exekutionstitel anzugeben und als vollstreckbar zu bezeichnen.“
  * § 93 Abs 3 Satz 1: „Die zur genauen Ermittlung des Pfandgegenstandes erforderlichen Erhebungen sind nötigenfalls an Ort und Stelle durchzuführen.“
  * § 93 Abs 3 Satz 2: „Wird dabei eine das Eigentumsrecht des Verpflichteten begründende oder beweisende Urkunde vorgefunden, so ist die Pfändung auf dieser Urkunde anzumerken.“
  * § 93 Abs 4: „Von der durchgeführten pfandweisen Beschreibung hat das Exekutionsgericht den betreibenden Gläubiger und den Verpflichteten zu verständigen; sie ist auch öffentlich bekanntzumachen.“
* **Verweisziel § 123 Abs 1 GBG** (Gesetzesnummer `10001941`, `NOR12025638`, zum Vergleich der Rekursfrist): „Die Rekursfrist beträgt bei Zustellungen im Inland 30 Tage, bei Zustellungen im europäischen Ausland, mit Ausnahme von Island und den Färöern, 60 Tage, bei Zustellungen im außereuropäischen Auslande sowie in Island und den Färöern 90 Tage (§ 81).“
* **Verweisziel § 81 GBG** (Gesetzesnummer `10001941`, `NOR40047036`):
  * § 81 Abs 1: „Die nicht auf einen Kalendertag festgesetzten Fristen beginnen mit dem Tag nach der Zustellung.“
  * § 81 Abs 2: „Bei ihrer Berechnung dürfen die Tage, während deren sich eine bei dem Grundbuchsgericht zu überreichende Schrift auf der Post befindet, nicht abgerechnet werden.“
* **Verweisziel § 75 Abs 2 GBG** (Gesetzesnummer `10001941`, `NOR40047035`): „Das Grundbuchsgericht entscheidet in Angelegenheiten nach diesem Bundesgesetz im Verfahren außer Streitsachen. Die Vorschriften über das Verfahren außer Streitsachen sind, soweit in diesem Gesetz nichts anderes bestimmt wird, ergänzend heranzuziehen.“
* **Verweisziel § 23 Abs 1 AußStrG** (Gesetzesnummer `20003047`, `NOR40124990`): „Die Bestimmungen der Zivilprozessordnung über die Fristen, ausgenommen § 222 ZPO, sind sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 88 (41 Treffer; nur die ersten zehn gelesen, die übrigen 31 nicht gelesen), § 89 (10 Treffer, alle gelesen), § 90 (0 Treffer), § 91 (1 Treffer), § 92 (1 Treffer), § 93 (2 Treffer), alle gelesen; 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Mehrere Rechtssätze nennen eine frühere Gliederung: Den Verweis auf das GBG führen sie als ‚§ 88 Abs 2 EO‘ (heute § 89 Abs 2), die Anmerkung der Vollstreckbarkeit als ‚§ 89 EO‘ (nach ihrem Inhalt heute § 90); das ist aus dem Inhalt gefolgert, die Fassungsgeschichte ist nicht gelesen. Rechtssätze im Wortlaut:
* § 88, OGH **RS0132903** (`ECLI:AT:OGH0002:2019:RS0132903`, 3Ob174/19p; 3Ob41/20f (3Ob42/20b); 3Ob65/20k; 3Ob137/20y; 3Ob169/20d; 3Ob120/25f; 3Ob100/25i; 3Ob126/25p; 3Ob11/26b; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob46/26z (3Ob47/26x); 3Ob167/26v; 2026-10-28): »Von § 528 Abs 2 Z 2 ZPO iVm § 78 EO macht die EO nur in den Fällen des § 402 Abs 1 letzter Satz (Entscheidung im Provisorialverfahren), § 411 Abs 4 EO (Erteilung oder Versagung der Vollstreckbarerklärung eines ausländischen Exekutionstitels) und § 418 Abs 4 EO (Entscheidungen über den Antrag auf Versagung der Vollstreckung) eine Ausnahme. Wegen des generellen Verweises in § 88 Abs 2 EO auf das GBG gilt das nach der Rechtsprechung auch für die zwangsweise Pfandrechtsbegründung (so schon 3 Ob 43/18x).« Einordnung: Rechtssatz zur früheren Gliederung (heute § 89 Abs 2); Revisionsrekurs nicht modelliert.
* § 88, OGH **RS0002105** (`ECLI:AT:OGH0002:1954:RS0002105`, 3Ob781/54; 2Ob45/57; 5Ob297/65; 8Ob122/69 (8Ob123/69); 6Ob62/72; 6Ob120/75 (6Ob121/75); 5Ob549/81; 3Ob61/81; 1Ob54/81; 1Ob541/84 (1Ob542/84; 1Ob543/84); 7Ob591/85; 4Ob103/85; 5Ob81/85; 14Ob101/86 (14Ob102/86); 4Ob336/87 (4Ob337/87); 9ObA39/88; 6Ob706/88 (6Ob707/88); 2Ob561/90 (2Ob562/90); 4Ob1063/95; 3Ob345/97z; 6Ob140/98a; 2Ob219/99s; 8Ob82/00t; 5Ob262/03w; 5Ob32/08d; 6Ob177/08k; 1Ob58/10a; 3Ob156/10b; 5Ob11/13y; 2Ob173/12y; 1Ob20/14v; 1Ob36/14x; 6Ob86/14m; 5Ob109/14m; 5Ob171/14d; 5Ob54/15z; 8ObA10/15a; 10ObS20/16p; 4Ob127/16d; 6Ob15/17z; 5Ob225/21f; 10ObS48/22i; 10ObS54/22x; 6Ob17/23b; 6Ob22/24i; 1Ob96/25m; 2025-07-31): »Enthält eine Entscheidung mehrere Beschlüsse, für die an sich verschiedene Rechtsmittelfristen gelten, dann kommt für die Anfechtung einer solchen Entscheidung, gleichviel welcher ihrer Teile angegriffen wird, immer die längere Rechtsmittelfrist in Betracht.« Einordnung: Allgemeiner Rechtssatz zu Rechtsmittelfristen (in `ZPO.Rekursverfahren521` als Lesart gerechnet); für § 89 Abs 2 nicht eigens modelliert.
* § 88, OGH **RS0002380** (`ECLI:AT:OGH0002:1984:RS0002380`, 3Ob181/83; 3Ob19/85; 3Ob110/90; 3Ob8/91; 3Ob91/91; 3Ob62/00i; 3Ob35/01w; 3Ob237/06h; 3Ob114/07x; 3Ob264/07f; 3Ob241/08z; 8Ob21/13s; 3Ob38/17k; 2017-03-29): »Durch § 88 Abs 2 EO soll nichts anderes bewirkt werden, als dass die besonderen Vorschriften des GBG über die Einverleibung von Pfandrecht auch auf diese Exekutionsart angewendet werden. Die Frage der Zulässigkeit eines Revisionsrekurses betrifft nicht die Bewilligung und den Vollzug der Einverleibung, weshalb diesbezüglich die Bestimmungen der ZPO über das Rechtsmittel des Rekurses anzuwenden sind.« Einordnung: Rechtssatz zur früheren Gliederung (heute § 89 Abs 2); bestätigt den Umfang des Verweises auf Bewilligung und Vollzug der Einverleibung (`Verfahren89`).
* § 88, OGH **RS0002615** (`ECLI:AT:OGH0002:1985:RS0002615`, 3Ob19/85; 3Ob27/85; 3Ob110/90; 3Ob289/97i; 3Ob38/17k; 2017-03-29): »Die Bestimmungen des GBG gelten aber immer nur neben und zusätzlich zu den Bestimmungen der EO, und nur soweit es der Zweck einer Exekutionsführung auf unbewegliches Vermögen erfordert.« Einordnung: Umfang des Verweises; die Bestimmungen des GBG sind im Projekt nur zum Teil modelliert (`GBG.Eintragung`, `GBG.Rangordnung`).
* § 88, LG für ZRS Wien (Gericht zweiter Instanz, nicht OGH) **RWZ0000191** (`ECLI:AT:LG00003:2014:RWZ0000191`, 46R437/13z; 2014-01-21): »Fehlt im Antrag auf zwangsweise Pfandrechtsbegründung das Geburtsdatum des betreibenden Gläubigers, ist ein Verbesserungsverfahren gem. § 82a GBG einzuleiten.« Einordnung: Verbesserung nach § 82a GBG über § 89 Abs 2; nicht modelliert.
* § 88, OGH **RS0105081** (`ECLI:AT:OGH0002:1996:RS0105081`, 3Ob2009/96d; 3Ob319/99d; 3Ob43/03z; 3Ob251/05s; 3Ob122/06x; 3Ob134/07p; 3Ob155/09d; 3Ob36/12h; 2012-03-14): »Im Exekutionsverfahren darf auch nach der EO-Novelle 1995 ein Verbesserungsauftrag dann nicht erteilt werden, wenn sich der Rang des Befriedigungsrechtes nach dem Zeitpunkt des Einlangens des Exekutionsantrages bei Gericht richtet.« Einordnung: Verbesserung bei rangwahrenden Anträgen; nicht modelliert (siehe `Antraege50.verbesserung54a`). Wie er sich zu den Rechtssätzen der zweiten Instanz über § 82a GBG verhält, ist nicht geprüft.
* § 88, LG für ZRS Graz (Gericht zweiter Instanz, nicht OGH) **RGZ0000079** (`ECLI:AT:LG00638:2009:RGZ0000079`, 4R97/09b; 2009-06-19): »§ 82a GBG über die Beseitigung von Formgebrechen ist über § 88 Abs 2 EO auch im Verfahren zur Bewilligung einer zwangsweisen Pfandrechtsbegründung in den dort für das Grundbuchsverfahren gezogenen Grenzen anwendbar.« Einordnung: Rechtssatz zur früheren Gliederung (heute § 89 Abs 2); nicht modelliert.
* § 88, OGH **RS0122955** (`ECLI:AT:OGH0002:2007:RS0122955`, 3Ob114/07x; 3Ob246/08k; 2008-11-19): »Wird bei einer zwangsweisen Pfandrechtsbegründung nur die Vollzugsanordnung des vom Bewilligungsgericht verschiedenen Grundbuchsgerichts angefochten, richtet sich das Rechtsmittelverfahren nach dem GBG, weil es nur um den Vollzug der Pfandrechtseintragung und nicht um die Exekution selbst geht. Als Rekursgründe kommen nur solche in Betracht, die sich aus dem Grundbuch ergebende Umstände betreffen.« Einordnung: Auch der Vollzug fällt unter § 89 Abs 2 (Rekursfrist von 14 Tagen, `rekursfristEnde89`); die Rekursgründe sind nicht modelliert.
* § 88, LG für ZRS Graz (Gericht zweiter Instanz, nicht OGH) **RGZ0000029** (`ECLI:AT:LG00638:2008:RGZ0000029`, 4R63/08a; 2008-05-05): »Wird als Bewilligungsgericht für die zwangsweise Pfandrechtsbegründung das seinerzeitige Titelgericht angerufen, genügt die Vorlage einer Kopie des mit der Vollstreckbarkeitsbestätigung versehenen Exekutionstitels.« Einordnung: Urkunden des Antrags (`Antraege50.urkunde54`); nicht modelliert.
* § 88, OGH **RS0002642** (`ECLI:AT:OGH0002:1963:RS0002642`, 3Ob96/63; 3Ob19/79; 3Ob47/79; 5Ob3/80; 5Ob41/83; 3Ob55/84; 3Ob120/85; 3Ob169/88; 5Ob277/98s; 5Ob202/03x; 5Ob5/08h; 2008-02-05): »Im Verfahren zur Bewilligung einer zwangsweisen Pfandrechtsbegründung kann kein Auftrag zur Verbesserung eines Rekurses durch Nachbringung der Unterschrift eines Rechtsanwaltes erteilt werden, vielmehr ist das Rechtsmittel zurückzuweisen.« Einordnung: Verbesserung des Rekurses; nicht modelliert.
* § 89, OGH **RS0050103** (`ECLI:AT:OGH0002:1995:RS0050103`, 3Ob28/95; 3Ob149/93; 1Ob135/12b; 2012-08-01): »Die Rechtfertigung eines nach § 38 lit c GBG vorgemerkten Pfandrechtes kann nach Wahl der öffentlichen Behörde entweder nach § 41 lit b GBG im Grundbuchsverfahren oder mittels Exekution durch zwangsweise Pfandrechtsbegründung durch Anmerkung der Rechtfertigung erreicht werden. Die Rechtfertigung durch zwangsweise Pfandrechtsbegründung kann selbst nach Konkurseröffnung über das Vermögen des Abgabeschuldners erfolgen.« Einordnung: Rechtfertigung einer Vormerkung; nicht modelliert.
* § 89, OGH **RS0050105** (`ECLI:AT:OGH0002:1995:RS0050105`, 3Ob28/95; 5Ob163/99b; 3Ob96/04w; 2005-01-26): »Da die Vorlage gerade jener Urkunde zur Rechtfertigung ausreicht, deren Fehlen dem unbedingten Rechtserwerb entgegenstand, reicht sowohl nach § 41 lit b GBG als auch bei der Exekutionsbewilligung der zwangsweisen Pfandrechtsbegründung nach § 89 EO die Vorlage des rechtskräftigen Erkenntnisses der zuständigen Abgabenbehörde aus, wenn dieses nicht im Widerspruch zum seinerzeitigen Antrag steht.« Einordnung: Rechtfertigung einer Vormerkung; nicht modelliert.
* § 89, OGH **RS0112060** (`ECLI:AT:OGH0002:1999:RS0112060`, 5Ob125/99i; 1999-05-11): »Eine Löschung gemäß § 49 Abs 2 GBG ist ausgeschlossen, wenn das Pfandrecht, dessen Vollstreckbarkeit angemerkt wurde, im Zeitpunkt der Vormerkung des neuen Eigentümers bereits bestand.« Einordnung: Löschung nach § 49 GBG; nicht modelliert.
* § 89, OGH **RS0105079** (`ECLI:AT:OGH0002:1996:RS0105079`, 3Ob13/96; 1996-03-27): »Der Gläubiger, dessen Forderungen durch eine Höchstbetragshypothek gesichert sind, ist für den Fall, daß ihm ein Exekutionstitel zur Verfügung steht, nicht verpflichtet, sich im Ramg der bestehenden Höchstbetragshypothek ein Festbetragspfandrecht einverleiben zu lassen. Da selbst bei Zahlung eines dem Höchstbetrag entsprechenden Betrages durch den identen Personalschuldner und Realschuldner das Pfandrecht nicht erlischt, wenn die Kreditforderung den Höchstbetrag überschreitet, ist bei Nichtbegleichung der Judikatschuld eine zwangsweise Pfandrechtsbegründung zu bewilligen.« Einordnung: Eine bestehende Höchstbetragshypothek ist kein Hindernis der Bewilligung; `bewilligung88` hat dafür keine Eingabe.
* § 89, **OGH 3 Ob 60/84** (13. 6. 1984, `JJT_19840613_OGH0002_0030OB00060_8400000_000`; zu § 88 Abs 2 der damaligen Zählung, heute § 89 Abs 2): »Nach dem gemäß § 78 EO auch im Exekutionsverfahren anzuwendenden § 126 Abs 2 ZPO ist vielmehr der nächste Werktag als letzter Tag der Frist anzusehen, wenn ihr Ende auf einen Sonntag oder Feiertag fällt.« Einordnung: Die Rekursfrist gegen Bewilligung oder Abweisung der zwangsweisen Pfandrechtsbegründung und den Vollzug ist nach der EO zu berechnen, § 81 Abs 2 GBG gilt nicht; gerechnet in `rekursfristEnde89`. Im Fall endete die Frist an einem Werktag; den freien Endtag nennt der OGH mit. Der Samstag und der Karfreitag stehen heute selbst in § 126 Abs 2 ZPO.
* § 89, OGH **RS0000441** (`ECLI:AT:OGH0002:1985:RS0000441`, 3Ob17/85; 1985-02-27): »Die Exekution iSd § 89 EO setzt neben der Vorlage des Exekutionstitels den § 7 Abs 2 EO entsprechenden Nachweis voraus, daß die vollstreckbare Forderung jenem Rechtsverhältnis entspringt, das Grundlage der Eintragung des Höchstbetragspfandrechtes nach § 14 Abs 2 GBG ist.« Einordnung: Rechtssatz zur früheren Gliederung (nach dem Inhalt heute § 90). **Folgerung:** Dass das Pfandrecht ‚für‘ die Forderung einverleibt ist, ist eine Wertung (`anmerkung90`); Nachweis und Verbesserung nicht modelliert. Der Rechtssatz geht weiter (Abweisung ohne Nachweis, keine Verbesserung); diese Sätze sind hier nicht zitiert.
* § 89, OGH **RS0002568** (`ECLI:AT:OGH0002:1985:RS0002568`, 3Ob17/85; 1985-02-27): »Weder § 87 noch § 89 Abs EO erfaßt den Fall, daß zunächst ein vertraglich eingeräumtes Höchstbetragspfandrecht einverleibt wird und sodann die Umwandlung in eine Summenhypothek mit gleichem Buchrang erfolgen soll.« Einordnung: Rechtssatz zur früheren Gliederung; nicht modelliert.
* § 89, OGH **RS0000060** (`ECLI:AT:OGH0002:1975:RS0000060`, 4Ob599/75; 1975-11-04): »a) Wurde die Anmerkung der Rechtfertigung der Vormerkung bewilligt und im Lastenblatt vollzogen, ist das bisher nur vorgemerkte, also bedingte Pfandrecht im Sinne des § 41 GBG zu einem unbedingten geworden und gleichzeitig die Exekution zur Sicherstellung nach Maßgabe des vollstreckbaren Rückstandsausweises von selbst in eine Befriedigungsexekution übergegangen.« Einordnung: Vormerkung und Sicherstellung; nicht modelliert. Der Rechtssatz hat einen weiteren Teil b) (Fortsetzung durch Antrag auf Verwertung), hier nicht zitiert.
* § 89, OGH **RS0002632** (`ECLI:AT:OGH0002:1975:RS0002632`, 4Ob599/75; 1975-11-04): »Hat sich das zunächst nur vorgemerkte Pfandrecht in ein vollstreckbares Pfandrecht iS der §§ 89, 88 EO verwandelt, auf Grund dessen die betreibende Gläubigerin unmittelbar beim Exekutionsgericht die Bewilligung der Verwertung der Pfandsachen verlangen kann, fehlt einer trotzdem gegen den Erwerber der Pfandliegenschaften erhobenen Hypothekarklage das notwendige Rechtsschutzbedürfnis.« Einordnung: Hypothekarklage gegen den Erwerber; nicht modelliert (die Wirkung gegen den späteren Erwerber rechnet `wirkung89`).
* § 89, OGH **RS0002726** (`ECLI:AT:OGH0002:1975:RS0002726`, 5Ob58/75; 1975-05-06): »Betrifft die vor Konkurseröffnung angemerkte Rangordnung eine Höchstbetragshypothek, so kann sie nach Konkurseröffnung nicht zur Einverleibung eines richterlichen Pfandrechtes auf einen bestimmten Betrag ausgenützt werden.« Einordnung: Rangordnung und Insolvenz; nicht modelliert. Der zweite Satz des Rechtssatzes ist hier nicht zitiert.
* § 89, OGH **RS0002729** (`ECLI:AT:OGH0002:1929:RS0002729`, 1Ob114/29; 1929-02-16): »Die nachträgliche Anmerkung der Vollstreckbarkeit eines die Vollstreckbarkeitsklausel enthaltenden Notariatsaktes, auf Grund dessen im Grundbuche das Pfandrecht einverleibt worden ist, kann nur mit Zustimmung des neuen Eigentümers erfolgen.« Einordnung: **Folgerung:** Rechtssatz zur früheren Rechtslage (aus dem Jahr der Entscheidung 1929 und dem Inhalt gefolgert, die Fassungsgeschichte ist nicht gelesen; nach dem Inhalt heute § 90); siehe Spannungen, `anmerkung90`.
* § 91, OGH **RS0005604** (`ECLI:AT:OGH0002:1984:RS0005604`, 4Ob313/84; 4Ob53/88; 1988-07-12): »Der Gegner der gefährdeten Partei erkennt mit dem Erlag des Befreiungsbetrages keineswegs die Zulässigkeit und die Berechtigung der EV an sich an; es bleibt ihm vielmehr auch nach einem iSd § 399 Abs 1 Z 3 EO ergangenen "Aufhebungs" -Beschluß des Gerichtes unbenommen, gegen die Bewilligung der EV - sofern die Frist dazu noch offen ist - Rekurs zu erheben.« Einordnung: Einstweilige Verfügung; nicht einschlägig.
* § 92, OGH **RS0002732** (`ECLI:AT:OGH0002:1955:RS0002732`, 1Ob986/54; 1955-01-26): »Das Verfügungsrecht des Eigentümers besteht auch bei exekutiven Pfandrechten.« Einordnung: Verfügung des Eigentümers über das Pfandobjekt; nicht modelliert.
* § 93, OGH **RS0110417** (`ECLI:AT:OGH0002:1998:RS0110417`, 3Ob178/98t; 1998-07-15): »Ist die Zustellung eines Versäumungsurteiles, gegen das Widerspruch erhoben wurde, der Aktenlage nach erfolgt, so wäre die Unwirksamkeit der Zustellung wegen mangelnder Prozeßfähigkeit des Beklagten vom Exekutionsgricht (= Titelgericht) bei der Beschlußfassung über den Exekutionsantrag nur bei Offenkundigkeit, nicht aber schon bei bloßen Bedenken gegen die mangelnde Prozeßfähigkeit zu berücksichtigen. Der Verpflichtete ist auf einen Einstellungsantrag zu verweisen.« Einordnung: Prüfung der Vollstreckbarkeit; nicht einschlägig.
* § 93, OGH **RS0005676** (`ECLI:AT:OGH0002:1981:RS0005676`, 5Ob613/81; 1981-05-12): »Weist das Rekursgericht den Rekurs gegen die Abweisung der EV zu Unrecht als verspätet zurück, sind die Kosten des Rekurses dagegen als weitere Kosten des Rekursverfahrens zweiter Instanz zu erklären.« Einordnung: Kosten im Provisorialverfahren; nicht einschlägig.
* Zur Abfrage ‚EO §94‘ gefunden, sachlich zu § 88: LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000044** (`ECLI:AT:LG00309:2004:RES0000044`, 13R207/04w; 2004-09-01): »Eine zwangsweise Pfandrechtsbegründung darf bei einem Veräußerungs- und Belastungsverbot, bei einer Gütergemeinschaft und bei einer fideikommissarischen Substitution grundsätzlich nicht bewilligt werden.« Einordnung: Siehe Spannungen, `hindernis88`. Die weiteren Sätze des Rechtssatzes (Übergabe- oder Hinterlassungspflicht) sind nicht modelliert.

## Spannungen

### Keine zwangsweise Pfandrechtsbegründung bei Veräußerungs- und Belastungsverbot, Gütergemeinschaft oder Substitution
**Art:** Einschränkung

**Wortlaut:** § 88 EO: „Zu Gunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers ein Pfandrecht an einer Liegenschaft des Verpflichteten oder an einem diesem gehörenden Liegenschaftsanteil, einem Superädifikat oder einem Baurecht begründet werden.“ (`NOR40233595`)

**Rechtsprechung:** LG Eisenstadt RES0000044, 13 R 207/04w, 1. 9. 2004 (Gericht zweiter Instanz): »Eine zwangsweise Pfandrechtsbegründung darf bei einem Veräußerungs- und Belastungsverbot, bei einer Gütergemeinschaft und bei einer fideikommissarischen Substitution grundsätzlich nicht bewilligt werden.«

**Modell:** `hindernis88` rechnet beide Sichten: Nach dem Wortlaut hindert keine der Lasten (‚nicht geregelt‘), nach dem Rechtssatz schließen alle drei die Bewilligung aus (die Ausnahmen hinter ‚grundsätzlich‘ sind nicht modelliert). `last88_und_97` zeigt den Unterschied und die Abweichung von der Zwangsverwaltung, die ein Veräußerungs- und Belastungsverbot nach OGH RS0002751 nicht hindert.

### Nachträgliche Anmerkung der Vollstreckbarkeit nach einem Eigentümerwechsel nur mit Zustimmung des neuen Eigentümers
**Art:** Einschränkung

**Wortlaut:** § 90 EO: „Ist eine Forderung vollstreckbar geworden, für die schon auf Grund einer dem Eintritt der Vollstreckbarkeit vorausgehenden Bestellung ein Pfandrecht einverleibt war, so ist auf Antrag des betreibenden Gläubigers die bücherliche Anmerkung der Vollstreckbarkeit zu bewilligen.“ (`NOR40233597`)

**Rechtsprechung:** OGH RS0002729, 1 Ob 114/29, 16. 2. 1929: »Die nachträgliche Anmerkung der Vollstreckbarkeit eines die Vollstreckbarkeitsklausel enthaltenden Notariatsaktes, auf Grund dessen im Grundbuche das Pfandrecht einverleibt worden ist, kann nur mit Zustimmung des neuen Eigentümers erfolgen.«

**Modell:** Der Rechtssatz erging 1929; dass er die damalige, nicht die heutige Rechtslage betrifft, ist eine **Folgerung** aus dem Jahr und dem Inhalt (die Fassungsgeschichte ist nicht gelesen). Er ist darum keine gleichrangige Sicht. `anmerkung90` folgt dem Wortlaut; wo der Rechtssatz greifen könnte (neuer Eigentümer ohne feststehende Zustimmung), ist eine nach dem Wortlaut bestehende Pflicht `offen`. `anmerkung90_beispiele` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Baurecht in § 89 Abs 3 Satz 2:** Die Wirkung gegen spätere Erwerber nennt Liegenschaft und Liegenschaftsanteil; für das Baurecht ergibt sie sich erst über § 96 (`EO.Weiterer94`). `wirkung89` gibt für das Baurecht ‚nicht geregelt‘.
* **‚vorausgehenden Bestellung‘ (§ 90):** Eine Bestellung am Tag des Eintritts der Vollstreckbarkeit kann vorausgehen oder nicht; die Uhrzeit ist keine Eingabe: `offen`.
* **Fristende (§ 89 Abs 2):** § 89 Abs 2 verweist für Bewilligung und Vollzug auf das GBG. Das GBG regelt Fristen selbst in § 81 (Beginn mit dem Tag nach der Zustellung, Tage auf der Post zählen nicht, keine Erstreckung) und § 82 (keine Wiedereinsetzung), zum Ende an einem Samstag, Sonntag oder Feiertag aber nichts. Für den Rekurs gegen die zwangsweise Pfandrechtsbegründung hat OGH 3 Ob 60/84 (siehe „Rechtsprechung“) entschieden, dass die Frist nach der EO zu berechnen ist: § 126 Abs 2 ZPO gilt über § 78 EO, § 81 Abs 2 GBG gilt nicht. `rekursfristEnde89` rückt das Ende darum auf den nächsten Werktag. Die Tage des Postenlaufs werden nicht eingerechnet (3 Ob 60/84, § 89 GOG): Der Tag der Einbringung ist bei Postaufgabe der Tag der Übergabe an die Post. Ob § 82 GBG auch die Frist des § 89 Abs 2 erfasst, die in der EO bestimmt ist, bleibt ungeprüft; Wiedereinsetzung ist nicht modelliert. Die Frist des GBG ohne die Maßgabe (§ 123 Abs 1 GBG, nur zum Vergleich) rückt nach Art 5 EuFrÜb (OGH RS0060996, siehe `Grundlagen.Fristende`).
* **Antrag auf Beigebung eines Rechtsanwalts (§ 89 Abs 2):** Im Exekutionsverfahren verschiebt ein rechtzeitiger Antrag den Beginn der Rekursfrist (§ 464 Abs 3 ZPO über § 521 Abs 3 ZPO und § 78 EO, `Rekurs65.rekursRechtzeitig65`). Dass die Frist nach der EO zu berechnen ist (OGH 3 Ob 60/84), spricht dafür auch beim Rekurs nach § 89 Abs 2; über einen solchen Antrag hatte der OGH dort aber nicht zu entscheiden: Wo der Antrag das Ergebnis ändert, ist es `offen`.

## Befunde

* **Befund:** Auch die Rekursfrist gegen die zwangsweise Pfandrechtsbegründung begann am 1. Mai 2020 neu (`rekursfrist89_fruehjahr2020`).
* **Bewilligung und Lasten (`bewilligung88_beispiele`, `last88_und_97`, `bewilligung88_wie_97`):** Ohne Last und ohne die Voraussetzung des § 97 Abs 4 rechnen die zwangsweise Pfandrechtsbegründung und die Zwangsverwaltung für alle Eingaben gleich; bei einem Veräußerungs- und Belastungsverbot ist nach der Rechtsprechung die Pfandrechtsbegründung ausgeschlossen (LG Eisenstadt, zweite Instanz), die Zwangsverwaltung nicht (OGH).
* **Abgleich mit `GBG.Eintragung` (`eintragung89_unbedingt`):** Die Pfandrechtsbegründung ist genau bei den Objekten im öffentlichen Buch eine Einverleibung und wirkt dann als unbedingter Erwerb (§ 8 Z 1 GBG); beim Superädifikat wird das Pfandrecht durch pfandweise Beschreibung erworben (für alle Gegenstände).
* **Abgleich mit `Rekurs65` (`rekursfrist89_wie_65`, `rekursfrist89_beispiele`, `rechtzeitig89_gegen_65`):** Die Rekursfrist nach § 89 Abs 2 endet für alle Zustelltage nach dem 30. April 2020 wie die allgemeine Rekursfrist der EO (`Rekurs65.rekursfristEnde65`, 14 Tage): Zustellung am 24. 11. 2026, rechnerisches Ende am Feiertag 8. 12.; ein Rekurs am 9. 12. ist nach beiden rechtzeitig. Eine Abweichung bleibt beim Antrag auf Beigebung eines Rechtsanwalts: Rekurs am 20. 12. nach Antrag und Beigebung ist nach § 65 rechtzeitig, nach § 89 Abs 2 `offen`. Ohne die Maßgabe gälten die 30 Tage des § 123 Abs 1 GBG.
* **Abgleich mit `EO.Zwangsverwaltung97` (`wirkung89_gegen_98`, `wirkung89_beispiele`):** Bei Liegenschaft und Superädifikat rechnet die Wirkung der Einverleibung gegen spätere Erwerber für alle Ränge wie die Wirkung der Anmerkung der Zwangsverwaltung (§ 98 Abs 2). Beim Anteil und beim Baurecht rechnet die Zwangsverwaltung über § 131 (`Zwangsverwaltung97.liegenschaft131`, ob das Gesetz anderes bestimmt, ist Eingabe); bestimmt es nichts anderes, wirkt sie beim Anteil wie das Pfandrecht, das § 89 Abs 3 Satz 2 für den Anteil ausdrücklich anordnet. Beim Baurecht sagt § 89 Abs 3 Satz 2 nichts (das Baurecht erfasst erst § 96, `Weiterer94.wirkung96_baurecht`). Die frühere Abweichung (Zwangsverwaltung fest `offen`) ist mit `Zwangsverwaltung97` nachgezogen.
* **Superädifikat (`pfaendung92_beispiele`, `bekanntmachung93_umfang`):** Ohne ziffernmäßig bestimmte Geldsumme oder ohne Besitz des Verpflichteten ist die Pfändung ausgeschlossen; die öffentliche Bekanntmachung erfolgt durch die Ediktsdatei (§ 71 Abs 1), in Zeitungen nur bei Versteigerungsedikten.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘ (§ 91 Abs 2, § 92 Satz 1) = notwendige Bedingung (verfehlt `ausgeschlossen`, erfüllt ‚nicht geregelt‘); Norm schweigt = ‚nicht geregelt‘. Ordnungsvorschriften ohne Rechtsfolge (§ 89 Abs 3 Satz 1, § 92 Satz 2, § 93) sind Pflichten oder Listen fehlender Angaben, kein Ausschlussgrund.
* Tage als `KalenderTag`; Ränge als Zeitpunkte des Einlangens (Zahl, wie `GBG.Rangordnung`); Beträge in Cent.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `rekursfristEnde89`: 3 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 1 ungültig.

Dritter Nachlauf (22. Dezember 2026, dieselben beiden Definitionen, `-j 1`): Das Fristende steht seitdem fest (`Fristart78.ende78`, OGH 3 Ob 60/84). 9 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 4 ungültig. Der folgende Absatz beschreibt den früheren Stand mit offenem Rahmen.

Zweiter Nachlauf nach dem Review (20. Dezember 2026, `tools/mutiere.py --def rekursfristEnde89 --def rekursRechtzeitig89`, `-j 1`): Das Fristende ist seitdem ein offener Rahmen nach `Bewilligung7.rahmen7` (§ 81 GBG gelesen, Verschiebung nach § 126 Abs 2 ZPO offen), die Rechtzeitigkeit vergleicht die Lesart der ZPO (`ZPO.Rekursverfahren521.rechtzeitigNachFrist` mit dem Antrag) mit dem Rahmen ohne Antrag. 8 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 3 ungültig (Argumente verschiedenen Typs). Die Wirkung gegen Erwerber ist seitdem über alle Gegenstände mit `Zwangsverwaltung97.wirkung98` abgeglichen (`wirkung89_gegen_98`, seit Paket 9 für alle Wertungen der Frage nach § 131); `wirkung89` ist unverändert.

Erster Nachlauf nach dem Nachauftrag (20. Dezember 2026, `tools/mutiere.py --def rekursfristEnde89 --def rekursRechtzeitig89`, `-j 1`): Das Fristende rechnet seitdem über `ZPO.Fristberechnung125.notfristEndeTag` im Rekursverfahren ohne Hemmung (§ 75 Abs 2 GBG, § 23 Abs 1 AußStrG), die Rechtzeitigkeit über `ZPO.Rekursverfahren521.rechtzeitigNachFrist` mit dem Antrag auf Beigebung eines Rechtsanwalts als Eingabe. 6 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 2 ungültig. Handmutanten (Kopien unter `~/scratch/eo/tmp-Pfandrecht88/fix/`): Rechtzeitigkeit stets mit Antrag, stets ohne Antrag, Fristende mit Hemmung nach § 222 ZPO: 3 Mutanten, alle getötet (Sätze `rechtzeitig89_gegen_65` und `rekursfrist89_beispiele` sowie der damalige Gleichheitssatz mit § 65).

Erster Lauf (`tools/mutiere.py` mit `-j 1`): 62 Mutanten, 50 gültig, 44 getötet, 6 überlebt, 12 ungültig. Alle sechs Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚und‘ in `bewilligung88` und zweimal in `anmerkung90` (kommutativ); vertauschte Argumente von `ZPO.Revisionszulaessigkeit502.kombiniere` in `pfaendung92` (symmetrisch); in `bekanntmachung93` je einer der beiden Schalter von `Ediktsdatei71.bekanntmachung71` auf wahr (die Zeitung verlangt beide). `hindernis88`, `bewilligungBeide88`, `erhebungen93` und `verstaendigung93` haben keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Pfandrecht88/hand/`), alle getötet: in `hindernis88` ohne Gütergemeinschaft, Verbot ‚nicht geregelt‘, nur die Substitution mit vorrangigem Fruchtgenuss, Verbot nach dem Wortlaut; in `bewilligungBeide88` zweimal die Sicht Rechtsprechung; `erhebungen93` als notwendige Bedingung; in `verstaendigung93` Gläubiger oder Verpflichteter ‚nicht geregelt‘, ein anderer `besteht`; in `bekanntmachung93` beide Schalter wahr: 10 Mutanten, alle getötet (`bewilligung88_beispiele`, `last88_und_97`, `beschreibung93_beispiele`, `bekanntmachung93_umfang`).

## Nicht modelliert

Nicht abgebildet sind die Bestimmungen des GBG über Bewilligung und Vollzug der Einverleibung außerhalb der Rekursfrist (Prüfung des Gesuchs, Verbesserung nach § 82a GBG, Rekursgründe, Revisionsrekurs: RS0132903, RS0002380, RS0122955, RWZ0000191, RGZ0000079), die Rechtfertigung vorgemerkter Pfandrechte (RS0050103, RS0050105, RS0000060), die Höchstbetragshypothek im Einzelnen (RS0105079, RS0000441, RS0002568, RS0002726), die Löschung nach § 49 GBG (RS0112060) und die Verfügung des Eigentümers (RS0002732).

Alle Stellen der §§ 88 bis 93 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 88, 89, 90, 91, 92, 93 EO, OGH RS0002729, LG Eisenstadt RES0000044 | `last88_und_97`, `bewilligung88_wie_97`, `eintragung89_unbedingt`, `rekursfrist89_wie_65`, `rechtzeitig89_gegen_65`, `wirkung89_gegen_98`, `anmerkung90_beispiele`

namespace AustrianLawLean.EO.Pfandrecht88

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (beginnNach)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Antraege50 (Anstoss54)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Last97 Einleitung97 buecherlich97 spaetererErwerber97)

/-! ## Bewilligung (§ 88) -/

/-- **§ 88 mit der Rechtsprechung (je Sicht):** Schließt die bücherliche Last die Bewilligung aus? Nach dem **Wortlaut** sagt § 88 zu keiner Last etwas (‚nicht geregelt‘). Nach der **Rechtsprechung** (LG Eisenstadt RES0000044, Gericht zweiter Instanz) darf die zwangsweise Pfandrechtsbegründung bei einem Veräußerungs- und Belastungsverbot, einer Gütergemeinschaft und einer fideikommissarischen Substitution ‚grundsätzlich nicht bewilligt werden‘: `ausgeschlossen` (die Ausnahmen sind nicht modelliert).
    * @key 10001700/p88/t1 -/
def hindernis88 (s : Sicht5b) (l : Last97) : Ausgang :=
  match s, l with
  | .rechtsprechung, .veraeusserungsBelastungsverbot => .ausgeschlossen
  | .rechtsprechung, .guetergemeinschaft => .ausgeschlossen
  | .rechtsprechung, .substitution _ => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- **§ 88 (je Sicht):** Kann ein Pfandrecht zwangsweise begründet werden? ‚kann auf Antrag des betreibenden Gläubigers‘: der Anstoß nach `Antraege50.bewilligungAuf54` (anderer Anstoß `offen` wie dort), dann die Befugnis bei vollstreckbarer Geldforderung und einem Objekt des Verpflichteten (Liegenschaft, ihm gehörender Anteil, Superädifikat oder Baurecht; je eine Wertung, Kleene-‚und‘: `besteht`). Die Last (`hindernis88`) schließt aus. Eine bestehende Höchstbetragshypothek hindert nicht (OGH RS0105079) und ist keine Eingabe.
    * @key 10001700/p88/t1 -/
def bewilligung88 (s : Sicht5b) (a : Anstoss54) (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (l : Last97) : Ausgang :=
  if hindernis88 s l = .ausgeschlossen then .ausgeschlossen
  else match Antraege50.bewilligungAuf54 a with
    | .besteht => folgeWenn (Wertung.und vollstreckbareGeldforderung objektDesVerpflichteten)
    | x => x

/-- **§ 88 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key 10001700/p88/t1 -/
def bewilligungBeide88 (a : Anstoss54) (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (l : Last97) : Ausgang :=
  beide5b (bewilligung88 .wortlaut a vollstreckbareGeldforderung objektDesVerpflichteten l)
    (bewilligung88 .rechtsprechung a vollstreckbareGeldforderung objektDesVerpflichteten l)

/-! ## Einverleibung und pfandweise Beschreibung (§ 89 Abs 1, § 91 Abs 1) -/

/-- Wie das Pfandrecht begründet wird (§ 89 Abs 1, § 91 Abs 1). -/
inductive Begruendung89 where
  /-- Durch Einverleibung im öffentlichen Buch (§ 89 Abs 1). -/
  | einverleibung
  /-- Durch pfandweise Beschreibung (§ 91 Abs 1). -/
  | pfandweiseBeschreibung
  deriving DecidableEq, Repr

/-- **§ 89 Abs 1 und § 91 Abs 1:** Die Art der Begründung. Beim Superädifikat geht § 91 Abs 1 vor: pfandweise Beschreibung; sonst (Liegenschaft, Anteil, Baurecht, alle im öffentlichen Buch, `buecherlich97`) Einverleibung.
    * @key 10001700/p89/abs1
    * @key 10001700/p91/abs1 -/
def begruendung89 (g : Gegenstand97) : Begruendung89 :=
  if buecherlich97 g then .einverleibung else .pfandweiseBeschreibung

/-- **§ 89 Abs 1 mit § 8 GBG:** Die grundbücherliche Eintragung, die das Pfandrecht begründet: bei der Einverleibung `GBG.Eintragung.Eintragungsart.einverleibung`; bei der pfandweisen Beschreibung keine (`none`).
    * @key 10001700/p89/abs1 -/
def eintragungsart89 (g : Gegenstand97) : Option GBG.Eintragung.Eintragungsart :=
  match begruendung89 g with
  | .einverleibung => some .einverleibung
  | .pfandweiseBeschreibung => none

/-! ## Rekursfrist (§ 89 Abs 2) -/

/-- Das Verfahren, dessen Rekursfrist gerechnet wird (§ 89 Abs 2). -/
inductive Verfahren89 where
  /-- Bewilligung und Vollzug der Einverleibung nach § 89 Abs 2 (Bestimmungen des GBG mit der Maßgabe der 14 Tage). -/
  | einverleibung89
  /-- Zum Vergleich: ein Rekurs im Grundbuchsverfahren ohne die Maßgabe, Zustellung im Inland (§ 123 Abs 1 GBG). -/
  | grundbuch123
  deriving DecidableEq, Repr

/-- **§ 89 Abs 2:** Die Rekursfrist in Tagen. Für Bewilligung und Vollzug der Einverleibung gelten die Bestimmungen des GBG ‚mit der Maßgabe, dass die Frist zur Einbringung von Rekursen 14 Tage beträgt‘; ohne die Maßgabe beträgt sie im GBG bei Zustellung im Inland 30 Tage (§ 123 Abs 1 GBG, Verweisziel).
    * @key 10001700/p89/abs2 -/
def rekursfristTage89 : Verfahren89 → Nat
  | .einverleibung89 => 14
  | .grundbuch123 => 30

/-- **§ 89 Abs 2 mit § 81 Abs 1 GBG (Fristende):** Die Rekursfrist beginnt mit dem Tag nach der Zustellung; ihr rechnerisches Ende liegt `rekursfristTage89` Tage nach der Zustellung. Bei der zwangsweisen Pfandrechtsbegründung rückt ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag nach § 126 Abs 2 ZPO über § 78 EO auf den nächsten Werktag (OGH 3 Ob 60/84; Verfahrensfrist, `Fristart78.ende78`), ohne Hemmung. Die Frist des GBG ohne die Maßgabe rückt nach Art 5 EuFrÜb (OGH RS0060996).
    * @key 10001700/p89/abs2
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def rekursfristEnde89 (v : Verfahren89) (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  let ende : Tag → Grundlagen.Fristende.Ende := fun a =>
    match v with
    | .einverleibung89 => Fristart78.ende78 .verfahren k (a + rekursfristTage89 v)
    | .grundbuch123 => Grundlagen.Fristende.Regel.art5.ende k (a + rekursfristTage89 v)
  ende (beginnNach zustellung.val.toTag (ende zustellung.val.toTag).spaet)

/-- **§ 89 Abs 2:** Ist der am Tag der Einbringung eingebrachte Rekurs gegen Bewilligung oder Vollzug der Einverleibung rechtzeitig? Zwei Lesarten, die sich nur beim Antrag auf Beigebung eines Rechtsanwalts unterscheiden (siehe Wortlautfragen): Mit dem Antrag rechnet `ZPO.Rekursverfahren521.rechtzeitigNachFrist` mit 14 Tagen im Rekursverfahren ohne Hemmung, mit Verschiebung nach § 126 Abs 2 ZPO und mit dem Antrag als Eingabe (§ 464 Abs 3 ZPO verschiebt den Beginn). Ohne Wirkung des Antrags zählt `rekursfristEnde89`. Stimmen beide überein, dieser Ausgang; sonst `offen`. Vor der Zustellung ‚nicht geregelt‘.
    * @key 10001700/p89/abs2 -/
def rekursRechtzeitig89 (k : Fristkalender) (zustellung einbringung : KalenderTag) (a : Antrag464) : Ausgang :=
  let mitAntrag := ZPO.Rekursverfahren521.rechtzeitigNachFrist k .rekurs ZPO.Fristberechnung125.Notfristlage.ohneHemmung
    (rekursfristTage89 .einverleibung89) zustellung.val.toTag einbringung.val.toTag a
  let ohneAntrag : Ausgang :=
    if einbringung.val.toTag < zustellung.val.toTag then .nichtGeregelt
    else match (rekursfristEnde89 .einverleibung89 k zustellung).rechtzeitig einbringung.val.toTag with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
  if mitAntrag = ohneAntrag then mitAntrag else .offen

/-! ## Bezeichnung und Wirkung (§ 89 Abs 3) -/

/-- **§ 89 Abs 3 Satz 1:** Ist die Forderung bei der Eintragung als vollstreckbar zu bezeichnen? Bei der bücherlichen Einverleibung `besteht`; beim Superädifikat regelt das § 93 Abs 2 Satz 2 (`fehlend93`), § 89 sagt nichts.
    * @key 10001700/p89/abs3/satz1 -/
def bezeichnung89 (g : Gegenstand97) : Ausgang :=
  if begruendung89 g = .einverleibung then .besteht else .nichtGeregelt

/-- **§ 89 Abs 3 Satz 2:** Kann wegen der vollstreckbaren Forderung gegen den Erwerber Exekution auf die Liegenschaft oder den Anteil geführt werden? Die Einverleibung (Rang als Zeitpunkt des Einlangens) wirkt ‚unmittelbar gegen jeden späteren Erwerber‘ (`spaetererErwerber97`, mit einer für die Veräußerung angemerkten Rangordnung): `besteht`. Zu früheren Erwerbern, zum Baurecht (dafür § 96, `EO.Weiterer94`) und zum Superädifikat sagt Satz 2 nichts.
    * @key 10001700/p89/abs3/satz2 -/
def wirkung89 (g : Gegenstand97) (rangPfandrecht : Nat) (rangordnung : Option GBG.Rangordnung.Anmerkung) (erwerbEingelangt : Nat) : Ausgang :=
  match g with
  | .liegenschaft | .anteil _ => if spaetererErwerber97 rangPfandrecht rangordnung erwerbEingelangt then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-! ## Anmerkung der Vollstreckbarkeit (§ 90) -/

/-- **§ 90:** Ist die bücherliche Anmerkung der Vollstreckbarkeit zu bewilligen? Voraussetzungen: ein Pfandrecht ist für die Forderung einverleibt (Wertung; beim Höchstbetragspfandrecht gehört dazu, dass die Forderung dem gesicherten Rechtsverhältnis entspringt, OGH RS0000441, **Folgerung**), und die Bestellung ging dem Eintritt der Vollstreckbarkeit voraus (Tage; am selben Tag `offen`, danach sagt § 90 nichts). Dann auf Antrag des betreibenden Gläubigers ‚zu bewilligen‘ (`besteht`; der Anstoß nach `Antraege50.bewilligungAuf54`). OGH RS0002729 (1929; frühere Rechtslage als Folgerung, siehe Spannungen) verlangt nach einem Eigentümerwechsel die Zustimmung des neuen Eigentümers; er ist keine gleichrangige Sicht: Wo er greifen könnte (Eigentümer gewechselt, Zustimmung nicht feststehend), wird ein `besteht` zu `offen`.
    * @key 10001700/p90/t1 -/
def anmerkung90 (a : Anstoss54) (pfandrechtFuerDieForderung : Wertung) (bestellung vollstreckbarkeit : KalenderTag) (eigentuemerGewechselt : Bool)
    (zustimmungNeuerEigentuemer : Wertung) : Ausgang :=
  let vorausgehend : Wertung :=
    if bestellung.val.toTag < vollstreckbarkeit.val.toTag then .ja
    else if bestellung.val.toTag = vollstreckbarkeit.val.toTag then .offen else .nein
  let wortlaut := match Antraege50.bewilligungAuf54 a with
    | .besteht => folgeWenn (Wertung.und pfandrechtFuerDieForderung vorausgehend)
    | x => if Wertung.und pfandrechtFuerDieForderung vorausgehend = .nein then .nichtGeregelt else x
  if wortlaut = .besteht ∧ eigentuemerGewechselt ∧ zustimmungNeuerEigentuemer ≠ .ja then .offen else wortlaut

/-! ## Pfändung eines Superädifikats (§§ 91 und 92) -/

/-- **§ 91 Abs 2:** Die Pfändung ‚kann nur für eine ziffernmäßig bestimmte Geldsumme stattfinden‘ (notwendige Bedingung): keine bestimmte Summe (`none`) `ausgeschlossen`, eine Summe in Cent ‚nicht geregelt‘; eine Summe von null Cent ist kein Betrag (`none`). Die Nebengebühren brauchen nicht ziffernmäßig angegeben zu sein (‚nicht notwendig‘); ihre Angabe ist darum keine Eingabe.
    * @key 10001700/p91/abs2 -/
def pfaendung91 (summe : Option Nat) : Option Ausgang :=
  match summe with
  | none => some .ausgeschlossen
  | some 0 => none
  | some _ => some .nichtGeregelt

/-- **§ 91 Abs 2 und § 92 Satz 1:** Darf die Pfändung des Superädifikats vorgenommen werden? Beide notwendigen Bedingungen zusammen (`kombiniere`): die ziffernmäßig bestimmte Summe (`pfaendung91`) und ‚nur dann …, wenn und soweit das Superädifikat im Besitz oder Mitbesitz des Verpflichteten steht‘ (Wertung). Feststehend verfehlt: `ausgeschlossen`; beide erfüllt: ‚nicht geregelt‘ (die Befugnis gibt § 88).
    * @key 10001700/p91/abs2
    * @key 10001700/p92/t1/satz1 -/
def pfaendung92 (summe : Option Nat) (besitzDesVerpflichteten : Wertung) : Option Ausgang :=
  (pfaendung91 summe).map fun a => kombiniere a (notwendigeBedingung besitzDesVerpflichteten)

/-- **§ 92 Satz 2:** Hat der Anordnung der Pfändung eine Einvernehmung des Verpflichteten über den Besitz vorauszugehen? Ist der Besitz dem Exekutionsgericht bekannt (Tatsache), sagt Satz 2 nichts; sonst, wenn er nicht durch Urkunden glaubhaft gemacht ist (Wertung): `besteht`. Eine Folge der unterlassenen Einvernehmung nennt Satz 2 nicht.
    * @key 10001700/p92/t1/satz2 -/
def einvernehmung92 (besitzBekannt : Bool) (urkundlichGlaubhaft : Wertung) : Ausgang :=
  if besitzBekannt then .nichtGeregelt else folgeWenn (Wertung.nicht urkundlichGlaubhaft)

/-! ## Durchführung der pfandweisen Beschreibung (§ 93) -/

/-- Eine Angabe der Benachrichtigung oder des Protokolls (§ 93 Abs 1 und 2). -/
inductive Angabe93 where
  /-- Ort und Zeit des Termins in der Benachrichtigung des Verpflichteten (Abs 1). -/
  | ortUndZeit
  /-- Die Beschreibung des Superädifikats (Abs 2 Satz 1). -/
  | beschreibung
  /-- Die Person des Besitzers (Abs 2 Satz 1). -/
  | besitzer
  /-- Die Mitbesitzer, falls das Superädifikat mehreren Personen gehört (Abs 2 Satz 1). -/
  | mitbesitzer
  /-- Die Erklärung, dass das Superädifikat zu Gunsten der Forderung des benannten Gläubigers gepfändet ist (Abs 2 Satz 1). -/
  | erklaerung
  /-- Die Forderung nach Kapital und Nebengebühren unter Bezugnahme auf den Exekutionstitel (Abs 2 Satz 2). -/
  | forderung
  /-- Die Bezeichnung der Forderung als vollstreckbar (Abs 2 Satz 2). -/
  | vollstreckbar
  deriving DecidableEq, Repr

/-- Was Benachrichtigung und Protokoll enthalten (Tatsachen). -/
structure Beschreibung93 where
  /-- Die Benachrichtigung nennt Ort und Zeit. -/
  ortUndZeit : Bool
  /-- Das Superädifikat ist beschrieben. -/
  beschreibung : Bool
  /-- Der Besitzer ist angegeben. -/
  besitzer : Bool
  /-- Die Mitbesitzer sind angegeben. -/
  mitbesitzer : Bool
  /-- Die Erklärung der Pfändung ist aufgenommen. -/
  erklaerung : Bool
  /-- Die Forderung ist nach Kapital und Nebengebühren mit Bezug auf den Titel angegeben. -/
  forderung : Bool
  /-- Die Forderung ist als vollstreckbar bezeichnet. -/
  vollstreckbar : Bool
  deriving DecidableEq, Repr

/-- **§ 93 Abs 1 und 2:** Die fehlenden Angaben; die Mitbesitzer nur, wenn das Superädifikat mehreren Personen gehört (Tatsache). Eine Rechtsfolge fehlender Angaben nennt § 93 nicht.
    * @key 10001700/p93/abs1
    * @key 10001700/p93/abs2/satz1
    * @key 10001700/p93/abs2/satz2 -/
def fehlend93 (mehrerePersonen : Bool) (b : Beschreibung93) : List Angabe93 :=
  [(b.ortUndZeit, Angabe93.ortUndZeit), (b.beschreibung, .beschreibung), (b.besitzer, .besitzer),
    (b.mitbesitzer || !mehrerePersonen, .mitbesitzer), (b.erklaerung, .erklaerung), (b.forderung, .forderung),
    (b.vollstreckbar, .vollstreckbar)].filterMap fun (ok, a) => if ok then none else some a

/-- **§ 93 Abs 3 Satz 1:** Sind die Erhebungen an Ort und Stelle durchzuführen? ‚nötigenfalls‘ (Wertung, ob sie zur genauen Ermittlung des Pfandgegenstandes nötig sind): `besteht`; sonst sagt Satz 1 nichts.
    * @key 10001700/p93/abs3/satz1 -/
def erhebungen93 (noetig : Wertung) : Ausgang := folgeWenn noetig

/-- **§ 93 Abs 3 Satz 2:** Ist die Pfändung auf einer vorgefundenen Urkunde anzumerken? Wird eine das Eigentumsrecht des Verpflichteten begründende oder beweisende Urkunde vorgefunden (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key 10001700/p93/abs3/satz2 -/
def anmerkungAufUrkunde93 (urkundeVorgefunden : Bool) : Ausgang :=
  if urkundeVorgefunden then .besteht else .nichtGeregelt

/-- Wer von der durchgeführten pfandweisen Beschreibung zu verständigen sein könnte (§ 93 Abs 4). -/
inductive Verstaendigter93 where
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 93 Abs 4 (Verständigung):** Gläubiger und Verpflichteter `besteht`; andere: ‚nicht geregelt‘.
    * @key 10001700/p93/abs4 -/
def verstaendigung93 : Verstaendigter93 → Ausgang
  | .glaeubiger => .besteht
  | .verpflichteter => .besteht
  | .anderer => .nichtGeregelt

/-- **§ 93 Abs 4 mit § 71:** Erfolgt die öffentliche Bekanntmachung auf diesem Weg? Die Beschreibung ist kein Versteigerungsedikt: `Ediktsdatei71.bekanntmachung71` ohne Versteigerungsedikt (Ediktsdatei `besteht`, sonst ‚nicht geregelt‘).
    * @key 10001700/p93/abs4 -/
def bekanntmachung93 (w : Ediktsdatei71.Weg71) : Ausgang :=
  Ediktsdatei71.bekanntmachung71 w false false

/-! ## Beispiele und Sätze -/

/-- **§ 88:** Antrag des Gläubigers, vollstreckbare Forderung, Objekt des Verpflichteten: `besteht`; Objekt nicht des Verpflichteten ‚nicht geregelt‘, offen `offen`; anderer Anstoß `offen`. -/
theorem bewilligung88_beispiele :
    bewilligung88 .wortlaut .antragDesGlaeubigers .ja .ja .keine = .besteht ∧
    bewilligung88 .wortlaut .antragDesGlaeubigers .ja .nein .keine = .nichtGeregelt ∧
    bewilligung88 .wortlaut .antragDesGlaeubigers .offen .ja .keine = .offen ∧
    bewilligung88 .wortlaut .antragEinesAnderen .ja .ja .keine = .offen ∧
    bewilligung88 .rechtsprechung .antragEinesAnderen .ja .ja .guetergemeinschaft = .ausgeschlossen := by decide

/-- **Spannung (RES0000044) und Abweichung von der Zwangsverwaltung:** Veräußerungs- und Belastungsverbot: Pfandrechtsbegründung nach dem Wortlaut bewilligt, nach dem Rechtssatz ausgeschlossen, beide zusammen `offen`; die Zwangsverwaltung bleibt in beiden Sichten bewilligt (OGH RS0002751). Substitution ohne vorrangigen Fruchtgenuss: Pfandrechtsbegründung nach dem Rechtssatz ausgeschlossen, Zwangsverwaltung nicht. -/
theorem last88_und_97 :
    bewilligung88 .wortlaut .antragDesGlaeubigers .ja .ja .veraeusserungsBelastungsverbot = .besteht ∧
    bewilligung88 .rechtsprechung .antragDesGlaeubigers .ja .ja .veraeusserungsBelastungsverbot = .ausgeschlossen ∧
    bewilligungBeide88 .antragDesGlaeubigers .ja .ja .veraeusserungsBelastungsverbot = .offen ∧
    Zwangsverwaltung97.bewilligungBeide97 .antragDesGlaeubigers .ja .ja .veraeusserungsBelastungsverbot .nichtGeregelt = .besteht ∧
    bewilligung88 .rechtsprechung .antragDesGlaeubigers .ja .ja (.substitution false) = .ausgeschlossen ∧
    Zwangsverwaltung97.bewilligung97 .rechtsprechung .antragDesGlaeubigers .ja .ja (.substitution false) .nichtGeregelt = .besteht ∧
    bewilligungBeide88 .antragDesGlaeubigers .ja .ja .keine = .besteht := by decide

/-- **Abgleich mit `EO.Zwangsverwaltung97` (§ 88 und § 97 Abs 1, für alle Eingaben):** Ohne Last und ohne die Voraussetzung des § 97 Abs 4 (‚nicht geregelt‘) rechnet die Bewilligung der zwangsweisen Pfandrechtsbegründung in beiden Sichten wie die der Zwangsverwaltung. -/
theorem bewilligung88_wie_97 (s : Sicht5b) (a : Anstoss54) (w v : Wertung) :
    bewilligung88 s a w v .keine = Zwangsverwaltung97.bewilligung97 s a w v .keine .nichtGeregelt := by
  cases s <;> cases a <;> cases w <;> cases v <;> decide

/-- **Abgleich mit `GBG.Eintragung` (§ 89 Abs 1 und § 8 GBG, für alle Gegenstände):** Die Pfandrechtsbegründung wirkt genau dann als unbedingter Erwerb durch Einverleibung, wenn das Objekt im öffentlichen Buch steht; beim Superädifikat gibt es keine grundbücherliche Eintragung (pfandweise Beschreibung). -/
theorem eintragung89_unbedingt (g : Gegenstand97) :
    (GBG.Eintragung.wirkung (eintragungsart89 g) = .unbedingterErwerb ↔ buecherlich97 g = true) ∧
    (begruendung89 g = .pfandweiseBeschreibung ↔ g = .superaedifikat) := by
  cases g <;> simp [eintragungsart89, begruendung89, buecherlich97, GBG.Eintragung.wirkung]

/-- **Abgleich mit `Rekurs65` (§ 89 Abs 2 und § 65, für alle Kalender und Zustelltage nach dem 30. April 2020):** Die Rekursfrist gegen die zwangsweise Pfandrechtsbegründung endet wie die allgemeine Rekursfrist der EO (14 Tage, § 126 Abs 2 ZPO; OGH 3 Ob 60/84). -/
theorem rekursfrist89_wie_65 (k : Fristkalender) (z : KalenderTag)
    (h30 : Grundlagen.GerichtsfristFruehjahr2020.unterbrochenBis < z.val.toTag) :
    rekursfristEnde89 .einverleibung89 k z = .am (Rekurs65.rekursfristEnde65 .wortlaut k .anderer z) := by
  have h := ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k z.val.toTag 14
  have hb : ∀ e, beginnNach z.val.toTag e = z.val.toTag := fun e =>
    Grundlagen.GerichtsfristFruehjahr2020.beginnNach_nach_dem_30_april _ e h30
  simp only [rekursfristEnde89, rekursfristTage89, Fristart78.ende78, hb, Rekurs65.rekursfristEnde65, Rekurs65.rekursfristTage65,
    ZPO.Rekursverfahren521.rekursfristTage, Grundlagen.GerichtsfristFruehjahr2020.letzterTag_nach_dem_30_april _ _ h30]
  exact h

/-- **§ 89 Abs 2, Fristende am Feiertag:** Zustellung am 24. 11. 2026: die 14 Tage enden rechnerisch am Feiertag 8. 12. und rücken auf den 9. 12. (OGH 3 Ob 60/84). Rekurs am 8. und 9. 12. rechtzeitig, am 10. 12. nicht; vor der Zustellung ‚nicht geregelt‘; am Tag der Zustellung rechtzeitig. Ohne die Maßgabe (30 Tage, § 123 Abs 1 GBG) endete die Frist am Donnerstag, 24. 12. (kein freier Tag); bei Zustellung am 8. 11. am Feiertag 8. 12., verschoben auf den 9. 12.; bei Zustellung am 4. 3. am Karfreitag, 3. 4., offen bis 7. 4. (Art 5 EuFrÜb). -/
theorem rekursfrist89_beispiele :
    rekursfristEnde89 .einverleibung89 (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 9) ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 8) .keiner = .besteht ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 9) .keiner = .besteht ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 10) .keiner = .ausgeschlossen ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 11 23) .keiner = .nichtGeregelt ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 11 24) .keiner = .besteht ∧
    rekursfristEnde89 .grundbuch123 (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 24) ∧
    rekursfristEnde89 .grundbuch123 (argKalender .offen) (kt 2026 11 8) = .am (tagNr 2026 12 9) ∧
    rekursfristEnde89 .grundbuch123 (argKalender .offen) (kt 2026 3 4) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) := by decide +kernel

/-- **§ 89 Abs 2, Ende am Karfreitag:** Zustellung am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Rekurs am 7. 4. rechtzeitig. -/
theorem rekursfrist89_karfreitag :
    rekursfristEnde89 .einverleibung89 (argKalender .offen) (kt 2026 3 20) = .am (tagNr 2026 4 7) ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 3 20) (kt 2026 4 7) .keiner = .besteht := by
  decide +kernel

/-- **Abgleich mit `Rekurs65` (§ 89 Abs 2 und § 65), Rechtzeitigkeit:** Zustellung am 24. 11. 2026. Ohne Antrag: Rekurs am 8. und 9. 12. in beiden rechtzeitig, am 10. 12. in beiden nicht. Mit Antrag am 1. 12., Bescheid und Zustellung an den Anwalt am 10. und 11. 12.: Rekurs am 20. 12. nach § 65 rechtzeitig, nach § 89 Abs 2 `offen`; Rekurs am 5. 12. in beiden rechtzeitig. -/
theorem rechtzeitig89_gegen_65 :
    Rekurs65.rekursRechtzeitig65 .wortlaut (argKalender .offen) .anderer (kt 2026 11 24) (kt 2026 12 9) .keiner = .besteht ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 9) .keiner = .besteht ∧
    Rekurs65.rekursRechtzeitig65 .wortlaut (argKalender .offen) .anderer (kt 2026 11 24) (kt 2026 12 8) .keiner = .besteht ∧
    Rekurs65.rekursRechtzeitig65 .wortlaut (argKalender .offen) .anderer (kt 2026 11 24) (kt 2026 12 10) .keiner = .ausgeschlossen ∧
    Rekurs65.rekursRechtzeitig65 .wortlaut (argKalender .offen) .anderer (kt 2026 11 24) (kt 2026 12 20)
      (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 11)) = .besteht ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 20)
      (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 11)) = .offen ∧
    rekursRechtzeitig89 (argKalender .offen) (kt 2026 11 24) (kt 2026 12 5)
      (.gestelltBeigegeben (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 11)) = .besteht := by decide +kernel

/-- **§ 89 Abs 2, Samstag:** Zustellung am 14. 11. 2026: die 14 Tage enden rechnerisch am Samstag, 28. 11., und rücken auf Montag, 30. 11. -/
theorem rekursfrist89_samstag :
    rekursfristEnde89 .einverleibung89 (argKalender .offen) (kt 2026 11 14) = .am (tagNr 2026 11 30) := by decide +kernel

/-- **§ 89 Abs 3 Satz 1:** Bei der Einverleibung als vollstreckbar zu bezeichnen; beim Superädifikat sagt § 89 nichts. -/
theorem bezeichnung89_beispiele :
    bezeichnung89 .liegenschaft = .besteht ∧ bezeichnung89 .baurecht = .besteht ∧
    bezeichnung89 .superaedifikat = .nichtGeregelt := by decide

/-- **Abgleich mit `EO.Zwangsverwaltung97` (§ 89 Abs 3 Satz 2 und § 98 Abs 2 mit § 131, für alle Wertungen, Gegenstände und Ränge):** Bei Liegenschaft und Superädifikat wirken die Einverleibung des Pfandrechts und die angemerkte Zwangsverwaltung mit demselben Rang gegen den Erwerber gleich. Beim Anteil und beim Baurecht rechnet die Zwangsverwaltung über § 131 aus der Wirkung bei der Liegenschaft (`Zwangsverwaltung97.liegenschaft131`); bestimmt das Gesetz nichts anderes, wirkt sie beim Anteil wie das Pfandrecht nach § 89 Abs 3 Satz 2. Zum Baurecht sagt § 89 Abs 3 Satz 2 nichts (dafür § 96, `Weiterer94.wirkung96_baurecht`). -/
theorem wirkung89_gegen_98 (w : Wertung) (g : Gegenstand97) (r : Nat) (ro : Option GBG.Rangordnung.Anmerkung) (x : Nat)
    (b : KalenderTag) (z : Option KalenderTag) :
    ((g = .liegenschaft ∨ g = .superaedifikat) → wirkung89 g r ro x = Zwangsverwaltung97.wirkung98 w ⟨g, b, z, some r⟩ ro x) ∧
    ((g = .baurecht ∨ ∃ u, g = .anteil u) →
      Zwangsverwaltung97.wirkung98 w ⟨g, b, z, some r⟩ ro x = Zwangsverwaltung97.liegenschaft131 w g (wirkung89 .liegenschaft r ro x)) ∧
    (∀ u, wirkung89 (.anteil u) r ro x = Zwangsverwaltung97.wirkung98 .nein ⟨.anteil u, b, z, some r⟩ ro x) ∧
    wirkung89 .baurecht r ro x = .nichtGeregelt := by
  refine ⟨?_, ?_, fun u => ?_, rfl⟩
  · intro hg
    rcases hg with h | h <;> subst h <;> cases h : spaetererErwerber97 r ro x <;>
      simp [wirkung89, Zwangsverwaltung97.wirkung98, Zwangsverwaltung97.liegenschaft131, h]
  · intro hg
    rcases hg with h | ⟨u, h⟩ <;> subst h <;> cases h : spaetererErwerber97 r ro x <;> cases w <;>
      simp [wirkung89, Zwangsverwaltung97.wirkung98, Zwangsverwaltung97.liegenschaft131, h]
  · cases h : spaetererErwerber97 r ro x <;>
      simp [wirkung89, Zwangsverwaltung97.wirkung98, Zwangsverwaltung97.liegenschaft131, h]

/-- **§ 89 Abs 3 Satz 2:** Pfandrecht mit Rang 100: Erwerber eines Anteils mit Rang 101 ist späterer Erwerber, mit 100 nicht; Rangordnung 90 bis 200 schützt die Einverleibung zum Zeitpunkt 150. Baurecht und Superädifikat: ‚nicht geregelt‘ (Baurecht über § 96). -/
theorem wirkung89_beispiele :
    wirkung89 (.anteil false) 100 none 101 = .besteht ∧ wirkung89 (.anteil false) 100 none 100 = .nichtGeregelt ∧
    wirkung89 .liegenschaft 100 (some ⟨90, 200⟩) 150 = .nichtGeregelt ∧
    wirkung89 .baurecht 100 none 101 = .nichtGeregelt ∧ wirkung89 .superaedifikat 100 none 101 = .nichtGeregelt := by decide

/-- **§ 90 und Spannung (Rechtssatz von 1929):** Pfandrecht für die Forderung, Bestellung am 1. 3. 2026, vollstreckbar am 1. 12. 2026: auf Antrag des Gläubigers `besteht`; Bestellung am selben Tag `offen`, danach ‚nicht geregelt‘; Pfandrecht nicht für die Forderung ‚nicht geregelt‘; anderer Anstoß `offen`. Nach einem Eigentümerwechsel ohne Zustimmung des neuen Eigentümers `offen` (frühere Rechtslage, siehe Spannungen), mit Zustimmung `besteht`. -/
theorem anmerkung90_beispiele :
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 3 1) (kt 2026 12 1) false .nein = .besteht ∧
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 12 1) (kt 2026 12 1) false .nein = .offen ∧
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 12 2) (kt 2026 12 1) false .nein = .nichtGeregelt ∧
    anmerkung90 .antragDesGlaeubigers .nein (kt 2026 3 1) (kt 2026 12 1) false .nein = .nichtGeregelt ∧
    anmerkung90 .antragDesGlaeubigers .offen (kt 2026 3 1) (kt 2026 12 1) false .nein = .offen ∧
    anmerkung90 .antragEinesAnderen .ja (kt 2026 3 1) (kt 2026 12 1) false .nein = .offen ∧
    anmerkung90 .antragEinesAnderen .nein (kt 2026 3 1) (kt 2026 12 1) false .nein = .nichtGeregelt ∧
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 3 1) (kt 2026 12 1) true .nein = .offen ∧
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 3 1) (kt 2026 12 1) true .offen = .offen ∧
    anmerkung90 .antragDesGlaeubigers .ja (kt 2026 3 1) (kt 2026 12 1) true .ja = .besteht := by decide +kernel

/-- **§§ 91 und 92:** Summe 5 000 Euro und Besitz: ‚nicht geregelt‘ (Bedingungen erfüllt); ohne bestimmte Summe oder ohne Besitz `ausgeschlossen`; Besitz offen `offen`; Summe null Cent `none`. -/
theorem pfaendung92_beispiele :
    pfaendung92 (some 500000) .ja = some .nichtGeregelt ∧ pfaendung92 none .ja = some .ausgeschlossen ∧
    pfaendung92 (some 500000) .nein = some .ausgeschlossen ∧ pfaendung92 (some 500000) .offen = some .offen ∧
    pfaendung92 none .offen = some .ausgeschlossen ∧ pfaendung92 (some 0) .ja = none ∧
    pfaendung91 (some 1) = some .nichtGeregelt := by decide

/-- **§ 92 Satz 2:** Besitz bekannt: nichts; unbekannt und nicht urkundlich glaubhaft: Einvernehmung `besteht`; urkundlich glaubhaft: nichts; offen: `offen`. -/
theorem einvernehmung92_beispiele :
    einvernehmung92 true .nein = .nichtGeregelt ∧ einvernehmung92 false .nein = .besteht ∧
    einvernehmung92 false .ja = .nichtGeregelt ∧ einvernehmung92 false .offen = .offen := by decide

/-- **§ 93:** Vollständig bei einem Besitzer: nichts fehlt (die Mitbesitzer nicht verlangt); bei mehreren Personen fehlen die Mitbesitzer; ohne Ort und Zeit und ohne Bezeichnung als vollstreckbar fehlen diese. Erhebungen nötigenfalls, Anmerkung auf einer vorgefundenen Urkunde, Verständigung von Gläubiger und Verpflichtetem. -/
theorem beschreibung93_beispiele :
    fehlend93 false ⟨true, true, true, false, true, true, true⟩ = [] ∧
    fehlend93 true ⟨true, true, true, false, true, true, true⟩ = [.mitbesitzer] ∧
    fehlend93 false ⟨false, true, true, false, true, true, false⟩ = [.ortUndZeit, .vollstreckbar] ∧
    fehlend93 false ⟨true, false, false, true, false, false, true⟩ = [.beschreibung, .besitzer, .erklaerung, .forderung] ∧
    erhebungen93 .ja = .besteht ∧ erhebungen93 .nein = .nichtGeregelt ∧
    anmerkungAufUrkunde93 true = .besteht ∧ anmerkungAufUrkunde93 false = .nichtGeregelt ∧
    verstaendigung93 .glaeubiger = .besteht ∧ verstaendigung93 .verpflichteter = .besteht ∧
    verstaendigung93 .anderer = .nichtGeregelt := by decide

/-- **Umfang des Verweises auf § 71 (§ 93 Abs 4):** öffentliche Bekanntmachung durch Aufnahme in die Ediktsdatei; in Zeitungen oder sonst nicht nach § 71 (kein Versteigerungsedikt), auch wenn das Gericht es verfügt hätte. -/
theorem bekanntmachung93_umfang :
    bekanntmachung93 .ediktsdatei = .besteht ∧ bekanntmachung93 .zeitung = .nichtGeregelt ∧
    bekanntmachung93 .sonst = .nichtGeregelt ∧ Ediktsdatei71.bekanntmachung71 .zeitung false true = .nichtGeregelt := by decide

/-- **Frühjahr 2020:** Zustellung am 9. 3.: Der Rekurs gegen die Einverleibung ist am 15. 5. rechtzeitig, am 16. 5. nicht. -/
theorem rekursfrist89_fruehjahr2020 :
    (rekursfristEnde89 .einverleibung89 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9)).rechtzeitig (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) = .ja ∧
    rekursRechtzeitig89 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 15) .keiner = .besteht ∧
    rekursRechtzeitig89 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 9) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 16) .keiner = .ausgeschlossen := by decide +kernel

end AustrianLawLean.EO.Pfandrecht88
