import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Verkauf264
import AustrianLawLean.EO.Pfaendung253
import AustrianLawLean.EO.Edikt167
import AustrianLawLean.ABGB.Eigentum
import AustrianLawLean.EO.Versteigerungsort274

/-!
# Verwertung gepfändeter Sachen: gutgläubiger Erwerb, Versteigerung, Sofortkauf, Termin, Edikt und Fristen (§§ 269 bis 273 EO)

Wann der Käufer aus freier Hand wie ein Ersteher Eigentum erwirbt (§ 269), welche Sachen öffentlich zu versteigern sind und welche Rechte des Erwerbers ausgeschlossen sind (§ 270), wann eine Sache vor der Versteigerung zu fünf Vierteln des Schätzwerts verkauft werden kann (§ 271), wer den Versteigerungstermin bestimmt und wer davon zu verständigen ist (§ 272), wie die Versteigerung bekannt zu machen ist (§ 272a) und welche Fristen vor der Versteigerung liegen müssen (§ 273). Der Eigentumserwerb rechnet über `ABGB.Eigentum.wirksam`, die Sachen des § 268 über `Verkauf264.freihand268`, die Umstände des § 266 über `Verkauf264.umstaende266`, die Ediktsdatei über `Ediktsdatei71.bekanntmachung71`, das Vorgehen nach § 175 über `Edikt167.berichtigung175`, die Verständigung nach § 253 über `Pfaendung253.verstaendigung253`, der Verwalter über `Fahrnis249.regel249b`, Fristen über `Saeumnis55a.fristEnde56` und `Bewilligung7.fristAbgelaufen7`. Der Ort der Versteigerung ist der gemeinsame Typ `Versteigerungsort274.Ort274` (§ 274 Abs 1): im Internet gleich auf welcher Plattform; ein anderer Ort wird wie jeder Ort außerhalb von Internet, Versteigerungshaus und Auktionshalle behandelt. Der Sofortkauf (`preis271`, `sofortkauf271`) dient auch `Durchfuehrung276` (§ 277a).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 269 (`NOR40233770`), § 270 (`NOR40233771`), § 271 (`NOR40233772`), § 272 (`NOR40096465`), § 272a (`NOR40096466`), § 273 (`NOR40234132`).

Zitierte Normen außerhalb der Fassung: EO § 7 (`NOR40233494`, in `Bewilligung7`), § 56 (`NOR40237076`, in `Saeumnis55a`), § 71 (`NOR40233589`, in `Ediktsdatei71`), § 175 (`NOR40234073`, in `Edikt167`), § 249b (`NOR40233809`, in `Fahrnis249`), § 253 (`NOR40237113`, in `Pfaendung253`), §§ 266 und 268 (`NOR40237120`, `NOR40233769`, in `Verkauf264`), § 274 Abs 1 (`NOR40233773`, in `Versteigerungsort274`), § 277a (`NOR40233778`, nur zitiert); § 367 ABGB (Gesetzesnummer 10001622, `NOR40070091`, in `ABGB.Eigentum`); § 125 ZPO (Gesetzesnummer 10001699, `NOR12020258`) und § 126 ZPO (`NOR40138482`), über `Saeumnis55a.fristEnde56`; FAGG (Gesetzesnummer 20008847, nur zitiert).

Frühere Fassungen (Geltung nach RIS): § 269 lautete von 31. 7. 1929 bis 30. 6. 1996 (`NOR12021194`) auf den ‚gemäß §. 268 durch einen Handelsmäkler, … Beamten oder durch das Vollstreckungsorgan aus freier Hand vorgenommenen Verkaufes sowie … Übertragung des Eigentums an den betreibenden Gläubiger (§ 280)‘, bis 30. 6. 2021 (`NOR12038147`) auf den ‚Verkauf aus freier Hand durch einen Handelsmakler, ein Kreditinstitut, ein Versteigerungshaus oder ein Vollstreckungsorgan‘. § 270 Abs 2 nannte bis 30. 6. 1996 (`NOR12021195`) ‚drei Wochen nach Ertheilung des gerichtlichen Verkaufsauftrages‘, bis 30. 6. 2021 (`NOR12038148`) vier Wochen, ohne Abs 3 und 4. § 271 regelte bis 30. 6. 2021 den Übernahmsantrag (`NOR12021196` bis 30. 6. 1996, `NOR12038149` bis 30. 9. 2000, `NOR40009609` bis 30. 6. 2021: Preis, der den Schätzwert ‚um mindestens ein Viertel übersteigt‘). § 272 lautete bis 30. 6. 1996 (`NOR12021197`) ‚Den Versteigerungstermin bestimmt, sofern nicht das Executionsgericht etwas anderes verfügt, das mit dem Vollzuge des Verkaufes betraute Vollstreckungsorgan.‘, bis 29. 2. 2008 (`NOR12038150`) mit Auktionshalle (Z 1) und Versteigerungshaus (Z 2) und dem Inhalt des Edikts; § 272a gilt seit 1. 3. 2008. § 273 Abs 1 kannte bis 29. 2. 2008 (`NOR12021198`, `NOR12038151`) nur die Frist von drei Wochen nach der Pfändung, von 1. 3. 2008 bis 30. 6. 2021 (`NOR40096467`) wie heute in alter Schreibung.

Zitate:
* **§ 269 EO:**
  * § 269: „Die Bestimmung des § 367 ABGB über den Eigentumserwerb an Sachen, die in einer öffentlichen Versteigerung veräußert werden, gilt auch bei einem Verkauf aus freier Hand.“
* **§ 270 EO:**
  * § 270 Abs 1: „Die nicht in § 268 Abs. 1 Z 1 und 2 genannten gepfändeten Gegenstände sind, sofern sie dem Verkauf überhaupt unterliegen, öffentlich zu versteigern.“
  * § 270 Abs 2: „Auch die in § 268 Abs. 1 Z 1 und 2 genannten Sachen sind auf Antrag des betreibenden Gläubigers öffentlich zu versteigern, wenn sie nicht innerhalb von vier Wochen aus freier Hand verkauft werden.“
  * § 270 Abs 3: „Ist ein Verwalter bestellt, so kann das Gericht auf Ersuchen des Verwalters ein Vollstreckungsorgan mit der Versteigerung der beweglichen Sachen beauftragen.“
  * § 270 Abs 4: „Gewährleistungsrechte des Erwerbers wegen eines Mangels der veräußerten Sache sowie das Rücktrittsrecht sind ausgeschlossen, das FAGG ist nicht anzuwenden.“
* **§ 271 EO:**
  * § 271 Satz 1: „Solange die Versteigerung noch nicht begonnen hat, kann eine gepfändete Sache, die keinen Liebhaberwert hat, unter Entfall der Versteigerung zu einem Preis, der den Schätzwert um ein Viertel übersteigt, verkauft werden.“
  * § 271 Satz 2: „Wird der Kaufpreis nicht vor der Versteigerung erlegt, so ist die Versteigerung durchzuführen.“
* **§ 272 EO:**
  * § 272 Abs 1 Satz 1: „Den Versteigerungstermin bestimmt“
  * § 272 Abs 1 Z 1: „der zur Durchführung einer Versteigerung bestellte Versteigerer,“
  * § 272 Abs 1 Z 2: „der Leiter der Auktionshalle bei der Versteigerung in einer Auktionshalle oder“
  * § 272 Abs 1 Z 3: „sonst das mit dem Vollzug der Versteigerung betraute Vollstreckungsorgan.“
  * § 272 Abs 2 Satz 1: „Vom Versteigerungstermin und vom Versteigerungsort sind der Verpflichtete und die betreibenden Gläubiger durch Zustellung einer Ausfertigung des Edikts zu verständigen.“
  * § 272 Abs 2 Satz 2: „Dies kann unterbleiben, soweit dem Verpflichteten und dem betreibenden Gläubiger der Versteigerungstermin und der Versteigerungsort bereits bei der Pfändung bekanntgegeben wurden; die Kenntnisnahme ist zu bestätigen.“
* **§ 272a EO:**
  * § 272a Abs 1: „Die Versteigerung ist mit Edikt bekannt zu machen.“
  * § 272a Abs 2 Satz 1: „Im Edikt sind die zu versteigernden Sachen zu beschreiben; es sind weiters anzugeben“
  * § 272a Abs 2 Z 1: „der Ort der Versteigerung oder bei einer Versteigerung im Internet die Internet-Adresse; bei einer Versteigerung am Vollzugsort auch der Name des Verpflichteten,“
  * § 272a Abs 2 Z 2: „der Zeitpunkt des Beginns der Versteigerung sowie“
  * § 272a Abs 2 Z 3: „ob, gegebenenfalls wann und wo die zu versteigernden Sachen vor der Versteigerung besichtigt werden können.“
  * § 272a Abs 3: „Bei einer Versteigerung im Internet ist der Tag anzugeben, an dem die Versteigerung beginnt, und die Frist, innerhalb der Gebote zulässig sind.“
  * § 272a Abs 4 Satz 1: „Für die Versteigerung in einem Versteigerungshaus oder einer Auktionshalle kann als Zeitpunkt des Beginns der Versteigerung auch ein solcher festgesetzt werden, von dem ab die Versteigerung von Gegenständen mehrerer Verkaufsverfahren stattfinden wird.“
  * § 272a Abs 4 Satz 2: „Der Versteigerer oder die Auktionshalle haben den Zeitpunkt des Beginns der Versteigerung dem Exekutionsgericht mitzuteilen.“
  * § 272a Abs 5 Satz 1: „Die Bekanntmachung der Versteigerung in der Ediktsdatei kann unterbleiben, wenn“
  * § 272a Abs 5 Z 1: „vom Versteigerungshaus Mitteilungsblätter aufgelegt werden, die einen größeren Käuferkreis ansprechen, oder“
  * § 272a Abs 5 Z 2: „bei einer Versteigerung im Internet aufgrund des Kundenkreises zu erwarten ist, dass ein großer Interessentenkreis angesprochen wird.“
* **§ 273 EO:**
  * § 273 Abs 1 Satz 1: „Zwischen der Pfändung und der Versteigerung muss eine Frist von mindestens drei Wochen, zwischen der Bekanntmachung des Versteigerungsedikts und der Versteigerung eine Frist von mindestens 14 Tagen liegen.“
  * § 273 Abs 1 Satz 2: „Eine Abkürzung dieser Fristen ist zulässig, wenn Umstände vorliegen, wegen welcher nach § 266 der Verkauf des Pfands vor Rechtskraft der Pfändungsbewilligung gestattet werden kann, oder wenn die längere Aufbewahrung des Pfandstücks unverhältnismäßige Kosten verursachen würde.“
  * § 273 Abs 2 Satz 1: „Das zur Vornahme der Versteigerung oder bei der Versteigerung in einem Versteigerungshaus das zur Überstellung berufene Vollstreckungsorgan hat sich rechtzeitig vor dem Termin von der Zustellung der Versteigerungsbewilligung an die Beteiligten und von der ordnungsgemäßen Bekanntmachung des Versteigerungstermins zu überzeugen und wahrgenommene Mängel dem Exekutionsgericht mitzuteilen.“
  * § 273 Abs 2 Satz 2: „Das Exekutionsgericht hat infolge einer solchen Anzeige im Sinne des § 175 vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 269 (4 Treffer), § 270 (2 Treffer), § 271 (5 Treffer), § 272 (3 Treffer), § 272a (1 Treffer), § 273 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: LG Feldkirch (RFE0000046), LG für ZRS Wien (RWZ0000211). Die Treffer zu § 271 außer RS0107697 und RS0001833 betreffen den früheren Übernahmsantrag. Rechtssätze im Wortlaut:
* § 269, LG Feldkirch **RFE0000046** (`ECLI:AT:LG00929:1997:RFE0000046`, 3R396/97a; 1997-12-09; Gericht zweiter Instanz, nicht bindend): »Wird der Verkaufserlös dem einzigen betreibenden Gläubiger ausgefolgt, hat der Bestandgeber, der sein Bestandgeberpfandrecht im Exekutionsverfahren nicht geltend gemacht hat, einen Verwendungsanspruch gegenüber dem betreibenden Gläubiger. Das gesetzliche Pfandrecht am Verkaufserlös ist trotz § 269 EO nicht untergegangen.« Einordnung: Erlös und gesetzliches Pfandrecht des Bestandgebers trotz § 269; Verteilung, nicht modelliert.
* § 269, OGH **RS0003678** (`ECLI:AT:OGH0002:1974:RS0003678`, 1Ob51/74; 3Ob535/93; 1993-09-29): »Aus dem Erwerb eines Personenkraftwagens im Zuge einer Zwangsversteigerung (exekutiver Fahrnisverkauf) kann kein privatrechtlicher Anspruch auf Ausfolgung des Typenscheines abgeleitet werden.« Einordnung: Kein Anspruch auf den Typenschein aus dem Erwerb; nicht modelliert.
* § 269, OGH **RS0003681** (`ECLI:AT:OGH0002:1974:RS0003681`, 1Ob51/74; 1974-04-24): »Nach dem Wortlaut des § 1089, erster Halbsatz, ABGB finden auch bei gerichtlichen Verkäufen die über Verträge, und den Tausch- und Kaufvertrag insbesondere aufgestellten Vorschriften in der Regel statt. Auf den gerichtlichen Zwangsverkauf läßt sich dieser Lehrsatz jedoch deshalb nicht beziehen, weil dieser die Wirkung eines Kaufvertrages zwischen dem Verpflichteten und dem Ersteher der Sache nicht hervorbringt. Es fehlt an dem Veräußerungswillen des Verkäufers und an dem Erfordernis der Willenseinigung zwischen dem Verpflichteten und dem Ersteher des exekutiv versteigerten Pfandgegenstandes (Bettelheim in Klang 1. Auflage II/2 1047). Die Zwangsversteigerung ist also - dies ist jedenfalls die herrschende Lehre - kein Kaufvertrag, sondern ein Akt öffentlichen Rechts (vgl Neumann-Lichtblau, Komm zur EO II 1767).« Einordnung: Die Zwangsversteigerung ist kein Kaufvertrag: Annahme zum Titel in `ABGB.Eigentum.Erwerb`; nicht eigens gerechnet.
* § 269, OGH **RS0003686** (`ECLI:AT:OGH0002:1927:RS0003686`, 1Ob21/27; 1927-01-26): »Zum Eigentumserwerb an beweglichen Sachen, die im Zuge einer Exekution freihändig verkauft werden, ist neben dem Verkauf die Übergabe der Sachen erforderlich.« Einordnung: Rechtssatz zur Fassung vor 31. 7. 1929 (vor `NOR12021194`); Übergabe als Modus beim Freihandverkauf, im Modell der Modus nach § 380 ABGB: `eigentum269_ohne_uebergabe`, nur für den Verkauf aus freier Hand.
* § 270, OGH **RS0111666** (`ECLI:AT:OGH0002:1999:RS0111666`, 1Ob217/98p; 7Ob105/00t; 2Ob315/99h; 10Ob87/01v; 8Ob60/02k; 8Ob11/10s; 8Ob67/14g; 1Ob133/14m; 3Ob21/16h; 8Ob28/18b; 4Ob60/19f; 8Ob55/20a; 4Ob116/20t; 2020-09-28): »Eine mangelhafte Bezeichnung des Bestandobjekts in der Aufkündigung kann auch nach Erhebung von Einwendungen durch die kündigende Partei berichtigt oder auch präzisiert, somit verbessert und damit der Mangel saniert werden, sofern nur die gekündigte Partei von Anfang an keine Zweifel über die Identität des aufgekündigten, zunächst unzureichend bezeichneten Bestandobjekts haben konnte, somit wusste oder als redlicher Erklärungsempfänger zumindest wissen musste, welches Bestandobjekt in der Aufkündigung gemeint war. Bei Vorliegen dieser Voraussetzung ist eine Verbesserung innerhalb der prozessualen Schranken des § 235 ZPO zulässig.« Einordnung: Aufkündigung eines Bestandobjekts; nicht einschlägig, nicht modelliert.
* § 270, OGH **RS0002094** (`ECLI:AT:OGH0002:1960:RS0002094`, 3Ob84/60; 1960-03-04): »Das Exekutionsgericht kann nach fruchtlosem Freihandverkauf der betreibenden Partei nicht die Stellung eines Übernahmsantrages zum Schätzwert in bestimmter Frist bei sonstiger Einstellung nach § 39 Abs 1 Z 6 EO auftragen.« Einordnung: Zum früheren Übernahmsantrag nach fruchtlosem Freihandverkauf (Fassung bis 30. 6. 2021); nicht modelliert.
* § 271, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Wie zu § 266 (`Verkauf264.sicherheit266`); der heutige § 271 kennt keine Sicherheitsleistung, nicht modelliert.
* § 271, OGH **RS0002208** (`ECLI:AT:OGH0002:1952:RS0002208`, 3Ob451/51; 3Ob109/92 (3Ob1097/92); 10Ob78/00v; 2000-07-25): »Für den exekutiven Verkauf eines Geschäftsanteiles einer GesmbH ist die Errichtung eines Notariatsaktes nicht erforderlich. Die Übernahme eines Geschäftsanteiles, der nur mit Zustimmung der Gesellschaft übertragbar ist, durch den von der Gesellschaft namhaft gemachten Käufer ist einem freihändigen Verkauf im Sinne der §§ 271, 280 EO gleichzuhalten und daher kein Rechtsgeschäft zwischen dem Verpflichteten und dem Freihandkäufer. In diesem Verfahren sind der Übernehmer und die Gesellschaft zu Rekurs legitimiert.« Einordnung: Zum früheren § 271 (Übernahme, bis 30. 6. 2021); siehe Wortlautfrage zu `Lesart269`, nicht als Sicht gerechnet.
* § 271, OGH **RS0001833** (`ECLI:AT:OGH0002:1972:RS0001833`, 3Ob44/72; 1972-04-20): »"Kann" ist nicht als Ermessensbestimmung auszulegen. Bei Vorliegen der Voraussetzungen muß zB der Antrag nach § 201 EO bewilligt werden.« Einordnung: ‚Kann‘ als gebundene Befugnis bei § 201; Kodierung ‚kann‘ = Befugnis (`sofortkauf271`), keine Analogie gerechnet.
* § 271, OGH **RS0003687** (`ECLI:AT:OGH0002:1930:RS0003687`, 1Ob619/30; 1930-07-15): »Zur Frage des Eigentumserwerbes durch Übernahme nach § 271 EO.« Einordnung: Nur Titel, zum früheren § 271 (Übernahme); nicht modelliert.
* § 271, OGH **RS0003690** (`ECLI:AT:OGH0002:1925:RS0003690`, 2Ob1043/25; 1925-12-29): »Der Übernehmer ist an sein Anbot gem § 271 EO nicht mehr gebunden, wenn vor der Übernahme der gepfändeten Sachen über den Verpflichteten das Ausgleichsverfahren eröffnet und das Verwertungsverfahren nach § 12 AO eingestellt wurde.« Einordnung: Zum früheren § 271 (Bindung an das Übernahmsanbot im Ausgleich); nicht modelliert.
* § 272, OGH **RS0003696** (`ECLI:AT:OGH0002:1985:RS0003696`, 3Ob123/84; 1Ob8/87; 3Ob22/16f; 2016-05-18): »Bei Fehlen der Kundmachung ist eine Versteigerung nur dann ungültig, wenn dadurch die Möglichkeit der Erzielung höherer Erlöse geradezu sabotiert wird und deshalb der Kundmachung zentrale Bedeutung zukommt. Bei einem Verkauf in der Auktionshalle kommt der Kundmachung des Edikts zur Erzielung möglichst vieler Anbote lange nicht die Bedeutung zu wie bei einem Verkauf an Ort und Stelle beim Verpflichteten, sodass bei Fehlen der Kundmachung die Versteigerung zwar gesetzwidrig, aber nicht ungültig ist.« Einordnung: Ergänzt die Wirksamkeit des Verkaufs (siehe Spannungen): fehlende Kundmachung nur bei zentraler Bedeutung schädlich, `verfahren269`.
* § 272, OGH **RS0125583** (`ECLI:AT:OGH0002:2009:RS0125583`, 1Ob152/09y; 2009-10-13): »Der Zweck der Individualverständigung des Verpflichteten und des betreibenden Gläubigers nach § 272 Abs 2 EO liegt nicht nur darin, diesen die Möglichkeit zu eröffnen, gegen die Festsetzung des Versteigerungstermins und Versteigerungsorts Vollzugsbeschwerde zu erheben, sondern auch darin, dass sie von sich aus Kaufinteressenten auf den Termin aufmerksam machen können, um die Erzielung eines möglichst hohen Meistbots zu erreichen.« Einordnung: Zweck der Verständigung nach § 272 Abs 2; Quelle für `verstaendigung272`, nicht eigens gerechnet.
* § 272, OGH **RS0003700** (`ECLI:AT:OGH0002:1980:RS0003700`, 9Os163/80; 1980-12-02): »Die §§ 408 Abs 2, 377 StPO (272 ff EO) normieren nicht bloß abstrakte Aufsichtsrechte, sondern ein konkretes Recht des Staates auf bestmögliche Verwertung verfallener oder eingezogener Gegenstände.« Einordnung: OGH in Strafsachen zu §§ 377, 408 StPO; nicht modelliert.
* § 272a, LG für ZRS Wien **RWZ0000211** (`ECLI:AT:LG00003:2019:RWZ0000211`, 64R13/19p; 2019-05-17; Gericht zweiter Instanz, nicht bindend): »Der Ersteher eines Mobiltelefons (hier: iPhone) erwirbt durch Zuschlag Eigentum an einer versteigerten Sache in dem Zustand oder Umfang, wie diese im Versteigerungsedikt beschrieben ist. Wird im Versteigerungsedikt auf eine Aktivierungssperre hingewiesen, hat der Ersteher gegenüber dem Hersteller keinen auf seinem Eigentumsrecht beruhenden Anspruch auf Löschung der Aktivierungssperre.« Einordnung: Eigentum im Zustand laut Edikt (§ 272a Abs 2); nicht modelliert.

## Spannungen

### Wirksamkeit des exekutiven Verkaufs als Voraussetzung des Erwerbs
**Art:** Ergänzung

**Wortlaut:** § 269 EO (`NOR40233770`): „Die Bestimmung des § 367 ABGB über den Eigentumserwerb an Sachen, die in einer öffentlichen Versteigerung veräußert werden, gilt auch bei einem Verkauf aus freier Hand.“

**Rechtsprechung:** OGH RS0003653, 1Ob415/49, zuletzt 1Ob706/77, 1977-11-09: »Die Wirksamkeit der exekutiven Versteigerung ist ein objektives Tatbestandserfordernis, dessen Mangel trotz Gutgläubigkeit der Erwerber den Eigentumserwerb hindert.« OGH RS0003696, 3Ob123/84, zuletzt 3Ob22/16f, 2016-05-18: »Bei Fehlen der Kundmachung ist eine Versteigerung nur dann ungültig, wenn dadurch die Möglichkeit der Erzielung höherer Erlöse geradezu sabotiert wird und deshalb der Kundmachung zentrale Bedeutung zukommt.«

**Modell:** `eigentumSicht269` verlangt nach der Rechtsprechung zusätzlich die Wirksamkeit des Verkaufs (`verfahren269`), wenn der Verpflichtete nicht Eigentümer ist; über § 269 gilt das auch beim Verkauf aus freier Hand. Nach dem Wortlaut genügt § 367 ABGB; zusammen `eigentumBeide269` (`eigentum269_beispiel`, `verfahren269_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚bei einem Verkauf aus freier Hand‘ (§ 269):** Ob der Sofortkauf nach § 271 einer ist: Lesart `Lesart269` (`erfasst269_beispiele`). OGH RS0002208 stellte die frühere Übernahme einem freihändigen Verkauf gleich, betrifft aber den früheren § 271.
* **‚innerhalb von vier Wochen‘ (§ 270 Abs 2):** Der Beginn ist nicht genannt (bis 1996: ‚nach Ertheilung des gerichtlichen Verkaufsauftrages‘); er ist Eingabe (Annahme), das Ende rechnet `ende270` (`versteigerungAntrag270_feiertag`).
* **‚Gewährleistungsrechte des Erwerbers … sowie das Rücktrittsrecht‘ (§ 270 Abs 4):** Nur bei der öffentlichen Versteigerung oder bei jedem Verkauf: Lesart `Lesart270` (`recht270_lesarten`).
* **‚um ein Viertel übersteigt‘ (§ 271 Satz 1, gleich § 277a Satz 1):** Genau fünf Viertel oder mindestens fünf Viertel; Bruchteile eines Cents offen: Lesart `Lesart271` (`preis271_grenzen`).
* **Z 1 und Z 2 zugleich (§ 272 Abs 1):** Ist ein Versteigerer bestellt und wird in der Auktionshalle versteigert, sagt der Text nicht, wer den Termin bestimmt: für beide offen (`bestimmt272_beispiele`).
* **‚die Kenntnisnahme ist zu bestätigen‘ (§ 272 Abs 2 Satz 2):** Voraussetzung der Ausnahme oder eigene Pflicht: Lesart `Lesart272` (`verstaendigung272_lesarten`).
* **‚den Zeitpunkt des Beginns der Versteigerung‘ (§ 272a Abs 4 Satz 2):** Nur der gemeinsame Beginn nach Satz 1 oder jeder Beginn: Lesart `Lesart272a` (`mitteilung272a_lesarten`).
* **‚Zwischen … muss eine Frist von mindestens … liegen‘ (§ 273 Abs 1 Satz 1):** Ob die Versteigerung am letzten Tag der Frist stattfinden darf: Zählung `Zaehlung273` (`termin273_feiertag`, `termin273_bekanntmachung`). Der Mindestabstand ist keine Frist für eine Handlung; ein Ende an einem freien Tag rückt nicht (`eingehaltenNach273`; Lesart, Gegenlesart § 126 Abs 2 ZPO, siehe `Fristart78`).
* **‚Versteigerung am Vollzugsort‘ (§ 272a Abs 2 Z 1):** gleich gelesen wie der Ort, an dem sich die Gegenstände befinden (§ 274 Abs 1 Z 4; Annahme, `Versteigerungsort274.Ort274.ortDerGegenstaende`).

## Befunde

Das Modul `Verwertung269` bildet §§ 269 bis 273 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 269 (`eigentum269_wie_versteigerung`):** Für alle Lesarten, Eigentumslagen und Erwerbsvorgänge erwirbt der Käufer aus freier Hand genau dann Eigentum, wenn er es in der Versteigerung erwürbe.
* **§ 269 mit OGH RS0003686 (`eigentum269_ohne_uebergabe`):** Für alle Lesarten: beim Verkauf aus freier Hand ohne Übergabe kein Eigentum (Rechtssatz zu einer früheren Fassung, im Modell der Modus nach § 380 ABGB).
* **Fristende auf einem Feiertag (`versteigerungAntrag270_feiertag`, `termin273_feiertag`):** Die vier Wochen des § 270 ab 10. 11. 2026 enden am Feiertag 8. 12. oder am 9. 12.; am 9. 12. offen, am 10. 12. abgelaufen. Die drei Wochen des § 273 ab 17. 11. 2026 enden am 8. 12. und rücken nicht; ab 9. 12. darf versteigert werden.
* **§ 271 (`preis271_grenzen`):** Schätzwert 100 Cent: 125 Cent in beiden Lesarten, 124 in keiner, 126 nur in der Lesart ‚mindestens‘.
* **§ 272 Abs 2 mit § 253 Abs 4 (`verstaendigung272_mit_253`):** Für Verpflichteten und Gläubiger: wer bei der Pfändung anwesend war und Termin und Ort bestätigt erfahren hat, ist weder vom Vollzug noch vom Termin zu verständigen.
* **§ 272a mit § 71 (`ediktsdatei272a_wie_71`):** Für alle Orte ohne Ausnahme nach Abs 5 rechnet die Bekanntmachung wie § 71 Abs 1.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚muss … liegen‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚sind ausgeschlossen‘, ‚ist nicht anzuwenden‘ = `ausgeschlossen`; ‚kann unterbleiben‘ (§ 272 Abs 2, § 272a Abs 5) = `ausgeschlossen` im Sinn von: keine Pflicht, kein Verbot; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Beginn der Versteigerung, Verkauf, Erlag, Antrag, Ersuchen, Bestellung des Versteigerers und Verwalters, Betrauung, Bekanntgabe, Bestätigung, gemeinsamer Beginn, Abkürzung, Anzeige und wahrgenommene Mängel sind Tatsachen; Liebhaberwert, Unterliegen dem Verkauf, Mitteilungsblätter, großer Interessentenkreis, unverhältnismäßige Kosten, Erforderlichkeit, Wirksamkeit des Verkaufs, Zuständigkeit, zentrale Bedeutung der Kundmachung und ordnungsgemäße Durchführung sind Wertungen.
* Der exekutive Verkauf ist im Sinn von `ABGB.Eigentum.Erwerb` der Titel (OGH RS0003681: kein Kaufvertrag, sondern ein Akt öffentlichen Rechts), die Übergabe der Modus (OGH RS0003686).
* Tage als `KalenderTag`; vier Wochen als 28 Tage, drei Wochen als 21 Tage über `Saeumnis55a.fristEnde56` (Ereignistag zählt nicht); an freien Tagen ist das Ende der vier Wochen des § 270 Abs 2 offen, der Mindestabstand des § 273 Abs 1 rückt nicht.
* Unmögliche Eingaben ergeben `none`: ein Schätzwert von null Cent (`preisNach271`, `sofortkauf271`), ein Tag vor dem Beginn der vier Wochen (`versteigerungAntrag270`), eine Versteigerung vor der Pfändung (`terminNach273`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verwertung269`, in zwei Läufen über alle Definitionen. Lauf §§ 269 bis 271 (18 Definitionen mit `--def`): 104 Mutanten, 83 gültig, 72 getötet, 11 überlebt, 21 ungültig. Lauf §§ 272 bis 273 (16 Definitionen): 105 Mutanten, 91 gültig, 76 getötet, 15 überlebt, 14 ungültig. Zusammen 209 Mutanten, 174 gültig, 148 getötet, 26 überlebt, 35 ungültig. Sieben Überlebende waren echt: `erfasstNach269` mit vertauschten Zweigen beim Sofortkauf, `versteigerungAntrag270` und `terminNach273` mit `≤` statt `<` (Beginntag, Tag der Pfändung) und `preisNach271` mit engerer oder falscher Grenze für Bruchteile eines Cents und ja statt offen (vier Mutanten); seither prüfen `erfasst269_beispiele` die Lesarten einzeln, `versteigerungAntrag270_feiertag` den Beginntag, `termin273_feiertag` den Tag der Pfändung und `preis271_grenzen` den Schätzwert von 3 Cent. Nachlauf `--def terminNach273 --def erfasstNach269 --def versteigerungAntrag270 --def preisNach271`: 58 Mutanten, 48 gültig, 46 getötet, 2 überlebt, 10 ungültig; die zwei Überlebenden vertauschen Argumente von `Wertung.oder` und `Wertung.und` (gleichwertig). Die übrigen 19 Überlebenden der ersten Läufe sind gleichwertig:

* `erfasst269`, `recht270`, `verstaendigung272`, `mitteilung272a` und `termin273` mit vertauschten Lesarten: `beide5b` ist symmetrisch.
* `eigentumSicht269`, `verfahren269`, `sofortkauf271`, `abkuerzung273` und `terminNach273` (zwei Stellen) mit vertauschten Argumenten von `Wertung.und` oder `Wertung.oder`: symmetrisch.
* `verstaendigung272` mit verneinter Bestätigung in der Lesart `Lesart272.eigenePflicht` und `mitteilung272a` mit verneintem gemeinsamem Beginn in der Lesart `Lesart272a.jederBeginn`: diese Lesarten lesen die Tatsache nicht.
* `ediktsdatei272a` mit anderen Argumenten von `Ediktsdatei71.bekanntmachung71` (zwei Mutanten): für die Ediktsdatei liest § 71 sie nicht.
* `termin273` mit der einen statt der anderen Zählung (vier Mutanten): die volle Frist ist strenger als der Abstand; wo die Zählungen auseinandergehen, ist der Abstand eingehalten und die Lesart des § 266 ohne Bedeutung, sodass das Ergebnis offen bleibt.

Nachlauf nach dem Wechsel auf den gemeinsamen Ort `Versteigerungsort274.Ort274` (`--def imInternet272a --def angabe272a --def ediktsdatei272a --def bestimmt272 --def sammelbeginn272a --def pruefung273`): 25 Mutanten, 22 gültig, 20 getötet, 2 überlebt, 3 ungültig; die zwei Überlebenden ändern Argumente von `Ediktsdatei71.bekanntmachung71`, die § 71 für die Ediktsdatei nicht liest (gleichwertig).

Nachlauf nach dem Review (`eigentum269_ohne_uebergabe` nur für den Verkauf aus freier Hand), `--def eigentumNach269 --def erwerbNach269`: 6 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 3 ungültig.

Ohne gültigen Mutanten blieb `eigentumNach269` (ein Aufruf); seine Werte prüfen `eigentum269_beispiel` und `eigentum269_wie_versteigerung`.

## Nicht modelliert

* ‚rechtzeitig vor dem Termin‘ (§ 273 Abs 2 Satz 1) ist nicht als Frist gerechnet; der Text nennt kein Maß.
* Die Lage des Erlöses und Pfandrechte daran (LG Feldkirch RFE0000046), Ansprüche des Erstehers auf Papiere oder gegen Hersteller (OGH RS0003678, LG für ZRS Wien RWZ0000211) und die Verteilung.
* Ob die Versteigerung an dem Ort erfolgen kann, rechnet `Versteigerungsort274.ort274`; hier ist der Ort Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 269, 270, 271, 272, 272a, 273 EO, OGH RS0003653, RS0003696, RS0003686 | `eigentum269_wie_versteigerung`, `eigentum269_ohne_uebergabe`, `versteigerungAntrag270_feiertag`, `preis271_grenzen`, `verstaendigung272_mit_253`, `ediktsdatei272a_wie_71`, `termin273_feiertag`

namespace AustrianLawLean.EO.Verwertung269

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Verkauf264 (Sache268 Lesart266 umstaende266)
open AustrianLawLean.EO.Pfaendung253 (Partei253)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274)

/-! ## Gutgläubiger Erwerb beim Verkauf aus freier Hand (§ 269) -/

/-- Wie die gepfändete Sache verkauft wird. -/
inductive Verkauf269 where
  /-- In einer öffentlichen Versteigerung (§ 270). -/
  | versteigerung
  /-- Aus freier Hand (§ 268). -/
  | freihand
  /-- Sofortkauf unter Entfall der Versteigerung (§ 271). -/
  | sofortkauf
  deriving DecidableEq, Repr

/-- Ob der Sofortkauf nach § 271 ein ‚Verkauf aus freier Hand‘ im Sinn des § 269 ist (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart269 where
  /-- Ja: er ist kein Verkauf in der Versteigerung, also einer aus freier Hand. -/
  | freihand
  /-- Nein: ein eigener Fall, den § 269 nicht nennt. -/
  | eigenerFall
  deriving DecidableEq, Repr

/-- **§ 269 (je Lesart):** Erstreckt § 269 die Bestimmung des § 367 ABGB über Sachen aus einer öffentlichen Versteigerung auf diesen Verkauf? Verkauf aus freier Hand: `besteht`. Die Versteigerung selbst erfasst § 367 ABGB unmittelbar (§ 269 sagt dazu nichts). Der Sofortkauf in der Lesart `Lesart269.freihand` wie der Verkauf aus freier Hand, in `Lesart269.eigenerFall` ‚nicht geregelt‘.
    * @key p269/t1 -/
def erfasstNach269 (l : Lesart269) : Verkauf269 → Ausgang
  | .versteigerung => .nichtGeregelt
  | .freihand => .besteht
  | .sofortkauf => if l = .freihand then .besteht else .nichtGeregelt

/-- **§ 269 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p269/t1 -/
def erfasst269 (v : Verkauf269) : Ausgang :=
  beide5b (erfasstNach269 .freihand v) (erfasstNach269 .eigenerFall v)

section Erwerb
variable {Person Sache : Type} [DecidableEq Person] [DecidableEq Sache]

/-- **§ 269 mit § 367 ABGB (je Lesart):** Der Erwerbsvorgang, wie ihn § 367 ABGB beurteilt: bei der Versteigerung und bei jedem von § 269 erfassten Verkauf als Erwerb ‚in einer öffentlichen Versteigerung‘ (`ABGB.Eigentum.Umstand.versteigerung`); sonst unverändert.
    * @key p269/t1 -/
def erwerbNach269 (l : Lesart269) (v : Verkauf269) (e : ABGB.Eigentum.Erwerb Person Sache) : ABGB.Eigentum.Erwerb Person Sache :=
  if v = .versteigerung || erfasstNach269 l v = .besteht then { e with umstand := .versteigerung } else e

/-- **§ 269 mit § 367 ABGB (je Lesart):** Erwirbt der Käufer Eigentum (`ABGB.Eigentum.wirksam`)? Titel und Übergabe, und der Verpflichtete ist Eigentümer oder der Erwerb ist redlich und entgeltlich (§ 367 ABGB).
    * @key p269/t1 -/
def eigentumNach269 (l : Lesart269) (z : ABGB.Eigentum.Zustand Person Sache) (v : Verkauf269) (e : ABGB.Eigentum.Erwerb Person Sache) : Bool :=
  ABGB.Eigentum.wirksam z (erwerbNach269 l v e)

/-- **§ 269 mit § 367 ABGB (beide Lesarten):** gleich, dann diese Wertung; sonst `offen`.
    * @key p269/t1 -/
def eigentum269 (z : ABGB.Eigentum.Zustand Person Sache) (v : Verkauf269) (e : ABGB.Eigentum.Erwerb Person Sache) : Wertung :=
  let a := eigentumNach269 .freihand z v e
  if a = eigentumNach269 .eigenerFall z v e then Wertung.ofBool a else .offen

/-- **§ 269 mit § 367 ABGB (je Sicht):** Erwirbt der Käufer Eigentum? Nach dem Wortlaut `eigentum269`. Nach der Rechtsprechung (OGH RS0003653, Punkt 2) ist zusätzlich die Wirksamkeit des exekutiven Verkaufs (Wertung, etwa `verfahren269`) Voraussetzung, wenn der Erwerb nur über § 367 ABGB gelingt, der Verpflichtete also nicht Eigentümer ist.
    * @key p269/t1 -/
def eigentumSicht269 (s : Sicht5b) (z : ABGB.Eigentum.Zustand Person Sache) (v : Verkauf269) (e : ABGB.Eigentum.Erwerb Person Sache)
    (verfahrenWirksam : Wertung) : Wertung :=
  if s = .rechtsprechung && z e.sache != e.von then Wertung.und (eigentum269 z v e) verfahrenWirksam
  else eigentum269 z v e

/-- **§ 269 mit § 367 ABGB (beide Sichten):** gleich, dann diese Wertung; sonst `offen`.
    * @key p269/t1 -/
def eigentumBeide269 (z : ABGB.Eigentum.Zustand Person Sache) (v : Verkauf269) (e : ABGB.Eigentum.Erwerb Person Sache)
    (verfahrenWirksam : Wertung) : Wertung :=
  let a := eigentumSicht269 .wortlaut z v e verfahrenWirksam
  if a = eigentumSicht269 .rechtsprechung z v e verfahrenWirksam then a else .offen

end Erwerb

/-- **§ 269 (Wirksamkeit des Verkaufs nach der Rechtsprechung):** Ist der exekutive Verkauf wirksam? OGH RS0003653, Punkt 3: wirkungslos, wenn die funktionelle Zuständigkeit des anordnenden Organs fehlte (Wertung), die Versteigerung nicht ordnungsgemäß angekündigt (Wertung) oder nicht ordnungsgemäß durchgeführt wurde (Wertung). Fehlt die Kundmachung (Tatsache), ist sie nach OGH RS0003696 nur dann nicht ordnungsgemäß, wenn ihr zentrale Bedeutung zukommt (Wertung, ob die Erzielung höherer Erlöse ‚geradezu sabotiert‘ wird).
    * Keine Stelle des Gesetzes; Baustein für `eigentumSicht269`. -/
def verfahren269 (zustaendig : Wertung) (kundgemacht : Bool) (zentral ordnungsgemaessDurchgefuehrt : Wertung) : Wertung :=
  Wertung.und zustaendig (Wertung.und (if kundgemacht then .ja else Wertung.nicht zentral) ordnungsgemaessDurchgefuehrt)

/-! ## Öffentliche Versteigerung (§ 270) -/

/-- **§ 270 Abs 1:** Ist die gepfändete Sache öffentlich zu versteigern? Eine Sache, die nicht in § 268 Abs 1 Z 1 und 2 genannt ist (`Verkauf264.freihand268`), ‚sofern sie dem Verkauf überhaupt unterliegen‘ (Wertung): `besteht`; unterliegt sie ihm nicht, sagt Abs 1 nichts. Für die in § 268 Abs 1 Z 1 und 2 genannten Sachen gilt Abs 2 (`versteigerungAntrag270`).
    * @key p270/abs1 -/
def versteigerung270 (s : Sache268) (unterliegtVerkauf : Wertung) : Ausgang :=
  if Verkauf264.freihand268 s = .besteht then .nichtGeregelt else folgeWenn unterliegtVerkauf

/-- **§ 270 Abs 2 (Ende der vier Wochen):** Vier Wochen ab dem Beginn (Tatsache; wann sie beginnen, sagt der Text nicht, siehe Annahmen), gerechnet über `Saeumnis55a.fristEnde56` mit 28 Tagen: der Beginntag zählt nicht, ein Ende an einem freien Tag liegt im offenen Rahmen.
    * @key p270/abs2 -/
def ende270 (k : Fristkalender) (beginn : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .ungeklaert k beginn 28

/-- **§ 270 Abs 2:** Ist die in § 268 Abs 1 Z 1 und 2 genannte Sache am Tag öffentlich zu versteigern? ‚auf Antrag des betreibenden Gläubigers‘ (Tatsache), ‚wenn sie nicht innerhalb von vier Wochen aus freier Hand verkauft werden‘: Ist sie bis zum Tag nicht verkauft (Tatsache) und sind die vier Wochen (`ende270`) abgelaufen (`Bewilligung7.fristAbgelaufen7`), `besteht`; im offenen Rahmen `offen`. Vorher, ohne Antrag oder nach dem Verkauf sagt Abs 2 nichts. Andere Sachen: Abs 1. Ein Tag vor dem Beginn ist unmöglich: `none`.
    * @key p270/abs2 -/
def versteigerungAntrag270 (s : Sache268) (antrag verkauft : Bool) (k : Fristkalender) (beginn tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < beginn.val.toTag then none
  else if Verkauf264.freihand268 s != .besteht || !antrag || verkauft then some .nichtGeregelt
  else some (folgeWenn (Bewilligung7.fristAbgelaufen7 (ende270 k beginn) tag.val.toTag))

/-- **§ 270 Abs 3:** Kann das Gericht ein Vollstreckungsorgan mit der Versteigerung der beweglichen Sachen beauftragen? Ist ein Verwalter bestellt (Tatsache) und ersucht er darum (Tatsache): Befugnis (`besteht`); sonst sagt Abs 3 nichts.
    * @key p270/abs3 -/
def beauftragung270 (verwalterBestellt ersuchen : Bool) : Ausgang :=
  if verwalterBestellt && ersuchen then .besteht else .nichtGeregelt

/-- Ein Recht oder Gesetz, das § 270 Abs 4 nennen könnte. -/
inductive Recht270 where
  /-- Gewährleistungsrechte des Erwerbers wegen eines Mangels der veräußerten Sache. -/
  | gewaehrleistung
  /-- Das Rücktrittsrecht. -/
  | ruecktritt
  /-- Das FAGG. -/
  | fagg
  /-- Ein anderes Recht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ob § 270 Abs 4 nur für die öffentliche Versteigerung gilt, unter deren Überschrift er steht, oder für jeden Verkauf ‚der veräußerten Sache‘ (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart270 where
  /-- Nur für die öffentliche Versteigerung. -/
  | nurVersteigerung
  /-- Für jeden Verkauf der gepfändeten Sache. -/
  | jederVerkauf
  deriving DecidableEq, Repr

/-- **§ 270 Abs 4 (je Lesart):** Steht dem Erwerber das Recht zu? Gewährleistungsrechte und das Rücktrittsrecht ‚sind ausgeschlossen‘, ‚das FAGG ist nicht anzuwenden‘: `ausgeschlossen`. Andere Rechte nennt Abs 4 nicht. Für den Verkauf aus freier Hand und den Sofortkauf nur in der Lesart `Lesart270.jederVerkauf`.
    * @key p270/abs4 -/
def rechtNach270 (l : Lesart270) (v : Verkauf269) (r : Recht270) : Ausgang :=
  if v != .versteigerung && l = .nurVersteigerung then .nichtGeregelt
  else if r = .anderes then .nichtGeregelt else .ausgeschlossen

/-- **§ 270 Abs 4 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p270/abs4 -/
def recht270 (v : Verkauf269) (r : Recht270) : Ausgang :=
  beide5b (rechtNach270 .nurVersteigerung v r) (rechtNach270 .jederVerkauf v r)

/-! ## Sofortkauf vor der Versteigerung (§ 271) -/

/-- Wie ‚zu einem Preis, der den Schätzwert um ein Viertel übersteigt‘ zu lesen ist (§ 271 Satz 1; gleich lautet § 277a Satz 1). Wortlautfrage, keine Voreinstellung. -/
inductive Lesart271 where
  /-- Der Preis beträgt genau fünf Viertel des Schätzwerts. -/
  | genau
  /-- Der Preis beträgt mindestens fünf Viertel des Schätzwerts (so lautete der frühere Übernahmsantrag: ‚um mindestens ein Viertel übersteigt‘). -/
  | mindestens
  deriving DecidableEq, Repr

/-- **§ 271 Satz 1 (Preis, je Lesart):** Übersteigt der Preis (Cent) den Schätzwert (Cent) um ein Viertel? Verglichen wird das Vierfache des Preises mit dem Fünffachen des Schätzwerts (ohne Rundung). In der Lesart `Lesart271.genau`: gleich `ja`; weniger als einen Cent daneben `offen` (fünf Viertel des Schätzwerts sind dann kein ganzer Cent, und wie zu runden ist, sagt der Text nicht); sonst `nein`. In der Lesart `Lesart271.mindestens`: mindestens fünf Viertel `ja`; weniger als einen Cent darunter `offen`; sonst `nein`. Ein Schätzwert von null Cent hat kein Viertel: `none`.
    * @key p271/t1/satz1 -/
def preisNach271 (l : Lesart271) (schaetzwert preis : Nat) : Option Wertung :=
  if schaetzwert = 0 then none
  else
    let ziel := 5 * schaetzwert
    let p := 4 * preis
    match l with
    | .genau => some (if p = ziel then .ja else if p + 4 > ziel ∧ ziel + 4 > p then .offen else .nein)
    | .mindestens => some (if ziel ≤ p then .ja else if ziel < p + 4 then .offen else .nein)

/-- **§ 271 Satz 1 (Preis, beide Lesarten):** gleich, dann diese Wertung; sonst `offen`. Schätzwert null: `none`.
    * @key p271/t1/satz1 -/
def preis271 (schaetzwert preis : Nat) : Option Wertung :=
  match preisNach271 .genau schaetzwert preis, preisNach271 .mindestens schaetzwert preis with
  | some a, some b => some (if a = b then a else .offen)
  | _, _ => none

/-- **§ 271 Satz 1:** Kann die gepfändete Sache unter Entfall der Versteigerung zu diesem Preis (Cent) verkauft werden? ‚Solange die Versteigerung noch nicht begonnen hat‘ (Tatsache), eine Sache, ‚die keinen Liebhaberwert hat‘ (Wertung, ob sie einen hat), zu einem Preis, der den Schätzwert (Cent) um ein Viertel übersteigt (`preis271`): Befugnis (`besteht`). Fehlt eine Voraussetzung, sagt Satz 1 nichts (kein ‚nur‘; ‚nicht geregelt‘); nach Beginn der Versteigerung ebenso. Schätzwert null: `none`.
    * @key p271/t1/satz1 -/
def sofortkauf271 (begonnen : Bool) (liebhaberwert : Wertung) (schaetzwert preis : Nat) : Option Ausgang :=
  match preis271 schaetzwert preis with
  | none => none
  | some w => if begonnen then some .nichtGeregelt else some (folgeWenn (Wertung.und (Wertung.nicht liebhaberwert) w))

/-- **§ 271 Satz 1 und 2:** Ist die Versteigerung der Sache durchzuführen? Wurde die Sache nach Satz 1 verkauft (Tatsache) und der Kaufpreis nicht vor der Versteigerung erlegt (Tatsache): ‚so ist die Versteigerung durchzuführen‘ (`besteht`). Wurde er vor der Versteigerung erlegt, entfällt sie (Satz 1: ‚unter Entfall der Versteigerung‘, `ausgeschlossen`). Ohne Verkauf nach Satz 1 sagt § 271 nichts.
    * @key p271/t1/satz1
    * @key p271/t1/satz2 -/
def versteigerung271 (verkauft erlegtVorVersteigerung : Bool) : Ausgang :=
  if !verkauft then .nichtGeregelt
  else if erlegtVorVersteigerung then .ausgeschlossen
  else .besteht

/-! ## Versteigerungstermin (§ 272) -/

/-- Wer den Versteigerungstermin bestimmen könnte (§ 272 Abs 1). -/
inductive Bestimmer272 where
  /-- Der zur Durchführung einer Versteigerung bestellte Versteigerer (Z 1). -/
  | versteigerer
  /-- Der Leiter der Auktionshalle (Z 2). -/
  | leiterAuktionshalle
  /-- Wer die Exekution vollzieht; ob er mit dem Vollzug der Versteigerung betraut ist (Tatsache, Z 3). -/
  | organ (v : Vollzieher249b) (betraut : Bool)
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 272 Abs 1:** Bestimmt er den Versteigerungstermin? Z 1: der bestellte Versteigerer, wenn einer bestellt ist (Tatsache); Z 2: der Leiter der Auktionshalle bei der Versteigerung in einer Auktionshalle; Z 3: ‚sonst‘ das mit dem Vollzug betraute Vollstreckungsorgan (für den Verwalter über `Fahrnis249.regel249b`), das neben Z 1 oder Z 2 ausgeschlossen ist. Treffen Z 1 und Z 2 zusammen, sagt der Text nicht, wer bestimmt: für beide `offen`. Andere nennt Abs 1 nicht.
    * @key p272/abs1/satz1
    * @key p272/abs1/z1
    * @key p272/abs1/z2
    * @key p272/abs1/z3 -/
def bestimmt272 (versteigererBestellt : Bool) (o : Ort274) : Bestimmer272 → Ausgang
  | .versteigerer => if !versteigererBestellt then .nichtGeregelt else if o = .auktionshalle then .offen else .besteht
  | .leiterAuktionshalle => if o != .auktionshalle then .nichtGeregelt else if versteigererBestellt then .offen else .besteht
  | .organ v betraut =>
    if versteigererBestellt || o = .auktionshalle then .ausgeschlossen
    else if betraut then regel249b v .besteht else .nichtGeregelt
  | .anderer => .nichtGeregelt

/-- Ob die Bestätigung der Kenntnisnahme Voraussetzung dafür ist, dass die Verständigung unterbleiben kann (§ 272 Abs 2 Satz 2; Wortlautfrage, keine Voreinstellung). -/
inductive Lesart272 where
  /-- Ja: ohne Bestätigung keine Ausnahme. -/
  | bedingung
  /-- Nein: eine eigene Pflicht neben der Ausnahme. -/
  | eigenePflicht
  deriving DecidableEq, Repr

/-- **§ 272 Abs 2 (je Lesart):** Ist die Partei von Versteigerungstermin und Versteigerungsort durch Zustellung einer Ausfertigung des Edikts zu verständigen? Verpflichteter und betreibender Gläubiger: `besteht`; ‚Dies kann unterbleiben, soweit‘ ihnen beides bei der Pfändung bekanntgegeben wurde (Tatsache): dann `ausgeschlossen` (keine Pflicht, kein Verbot), in der Lesart `Lesart272.bedingung` nur mit bestätigter Kenntnisnahme (Tatsache). Andere nennt Abs 2 nicht.
    * @key p272/abs2/satz1
    * @key p272/abs2/satz2 -/
def verstaendigungNach272 (l : Lesart272) (p : Partei253) (bekanntgegeben bestaetigt : Bool) : Ausgang :=
  match p with
  | .sonstiger => .nichtGeregelt
  | _ => if bekanntgegeben && (bestaetigt || l = .eigenePflicht) then .ausgeschlossen else .besteht

/-- **§ 272 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p272/abs2/satz1
    * @key p272/abs2/satz2 -/
def verstaendigung272 (p : Partei253) (bekanntgegeben bestaetigt : Bool) : Ausgang :=
  beide5b (verstaendigungNach272 .bedingung p bekanntgegeben bestaetigt) (verstaendigungNach272 .eigenePflicht p bekanntgegeben bestaetigt)

/-- **§ 272 Abs 2 Satz 2:** Hat die Partei die Kenntnisnahme zu bestätigen? Verpflichteter und betreibender Gläubiger, wenn ihnen Termin und Ort bei der Pfändung bekanntgegeben wurden (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key p272/abs2/satz2 -/
def bestaetigung272 (p : Partei253) (bekanntgegeben : Bool) : Ausgang :=
  if p != .sonstiger && bekanntgegeben then .besteht else .nichtGeregelt

/-! ## Versteigerungsedikt (§ 272a) -/

/-- **§ 272a Abs 1 und 5:** Ist die Versteigerung in der Ediktsdatei bekannt zu machen? Abs 1: mit Edikt, also durch Aufnahme in die Ediktsdatei (`Ediktsdatei71.bekanntmachung71`): `besteht`. Abs 5: ‚kann unterbleiben‘ (`ausgeschlossen` heißt hier: keine Pflicht, kein Verbot) bei einem Versteigerungshaus, das Mitteilungsblätter auflegt, die einen größeren Käuferkreis ansprechen (Wertung, Z 1), und bei einer Versteigerung im Internet, wenn ein großer Interessentenkreis zu erwarten ist (Wertung, Z 2).
    * @key p272a/abs1
    * @key p272a/abs5/satz1
    * @key p272a/abs5/z1
    * @key p272a/abs5/z2 -/
def ediktsdatei272a (o : Ort274) (mitteilungsblaetter grosserKreis : Wertung) : Ausgang :=
  let w : Wertung := match o with
    | .versteigerungshaus => mitteilungsblaetter
    | .internet _ => grosserKreis
    | _ => .nein
  match w with
  | .ja => .ausgeschlossen
  | .nein => Ediktsdatei71.bekanntmachung71 .ediktsdatei true false
  | .offen => .offen

/-- Eine Angabe, die im Versteigerungsedikt stehen könnte (§ 272a Abs 2 und 3). -/
inductive Angabe272a where
  /-- Die Beschreibung der zu versteigernden Sachen (Abs 2 Satz 1). -/
  | beschreibung
  /-- Der Ort der Versteigerung (Z 1). -/
  | ort
  /-- Die Internet-Adresse (Z 1). -/
  | internetAdresse
  /-- Der Name des Verpflichteten (Z 1). -/
  | nameVerpflichteter
  /-- Der Zeitpunkt des Beginns der Versteigerung (Z 2). -/
  | beginn
  /-- Ob, gegebenenfalls wann und wo die Sachen besichtigt werden können (Z 3). -/
  | besichtigung
  /-- Der Tag, an dem die Versteigerung im Internet beginnt (Abs 3). -/
  | beginnTag
  /-- Die Frist, innerhalb der Gebote zulässig sind (Abs 3). -/
  | gebotsfrist
  /-- Eine andere Angabe. -/
  | andere
  deriving DecidableEq, Repr

/-- Findet die Versteigerung im Internet statt, gleich auf welcher Plattform (§ 272a Abs 2 Z 1 und Abs 3)?
    * Keine Stelle des Gesetzes; Baustein für `angabe272a`. -/
def imInternet272a : Ort274 → Bool
  | .internet _ => true
  | _ => false

/-- **§ 272a Abs 2 und 3:** Ist die Angabe im Edikt zu machen? Immer: Beschreibung, Beginn und Besichtigung. Der Ort, bei einer Versteigerung im Internet statt dessen die Internet-Adresse; bei einer Versteigerung am Vollzugsort (`Versteigerungsort274.Ort274.ortDerGegenstaende`) auch der Name des Verpflichteten; im Internet auch der Tag des Beginns und die Gebotsfrist (Abs 3). Sonst sagt § 272a nichts.
    * @key p272a/abs2/satz1
    * @key p272a/abs2/z1
    * @key p272a/abs2/z2
    * @key p272a/abs2/z3
    * @key p272a/abs3 -/
def angabe272a (o : Ort274) : Angabe272a → Ausgang
  | .beschreibung => .besteht
  | .ort => if imInternet272a o then .nichtGeregelt else .besteht
  | .internetAdresse => if imInternet272a o then .besteht else .nichtGeregelt
  | .nameVerpflichteter => if o = .ortDerGegenstaende then .besteht else .nichtGeregelt
  | .beginn => .besteht
  | .besichtigung => .besteht
  | .beginnTag => if imInternet272a o then .besteht else .nichtGeregelt
  | .gebotsfrist => if imInternet272a o then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- **§ 272a Abs 4 Satz 1:** Kann als Beginn ein Zeitpunkt festgesetzt werden, ab dem Gegenstände mehrerer Verkaufsverfahren versteigert werden? Im Versteigerungshaus und in der Auktionshalle: Befugnis (`besteht`); sonst sagt Satz 1 nichts.
    * @key p272a/abs4/satz1 -/
def sammelbeginn272a (o : Ort274) : Ausgang :=
  if o = .versteigerungshaus || o = .auktionshalle then .besteht else .nichtGeregelt

/-- Ob die Mitteilung nach § 272a Abs 4 Satz 2 nur einen solchen gemeinsamen Beginn betrifft oder jeden Beginn einer Versteigerung im Versteigerungshaus oder in der Auktionshalle (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart272a where
  /-- Nur den nach Satz 1 festgesetzten gemeinsamen Beginn. -/
  | nurSammelbeginn
  /-- Jeden Beginn. -/
  | jederBeginn
  deriving DecidableEq, Repr

/-- **§ 272a Abs 4 Satz 2 (je Lesart):** Haben der Versteigerer oder die Auktionshalle den Beginn dem Exekutionsgericht mitzuteilen? Im Versteigerungshaus oder in der Auktionshalle: beim gemeinsamen Beginn nach Satz 1 (Tatsache) `besteht`; sonst nur in der Lesart `Lesart272a.jederBeginn`. An anderen Orten sagt Satz 2 nichts.
    * @key p272a/abs4/satz2 -/
def mitteilungNach272a (l : Lesart272a) (o : Ort274) (sammelbeginn : Bool) : Ausgang :=
  if sammelbeginn272a o != .besteht then .nichtGeregelt
  else if sammelbeginn || l = .jederBeginn then .besteht else .nichtGeregelt

/-- **§ 272a Abs 4 Satz 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p272a/abs4/satz2 -/
def mitteilung272a (o : Ort274) (sammelbeginn : Bool) : Ausgang :=
  beide5b (mitteilungNach272a .nurSammelbeginn o sammelbeginn) (mitteilungNach272a .jederBeginn o sammelbeginn)

/-! ## Fristen vor der Versteigerung und Prüfung durch das Vollstreckungsorgan (§ 273) -/

/-- Wie ‚Zwischen … muss eine Frist von mindestens … liegen‘ (§ 273 Abs 1 Satz 1) zu zählen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Zaehlung273 where
  /-- Der Abstand der Tage genügt: die Versteigerung darf am letzten Tag der Frist stattfinden. -/
  | abstand
  /-- Die Frist muss ganz verstrichen sein: die Versteigerung erst am Tag danach. -/
  | volleFrist
  deriving DecidableEq, Repr

/-- **§ 273 Abs 1 Satz 1 (eine Frist, je Zählung):** Liegt zwischen dem Ereignis und der Versteigerung eine Frist von mindestens so vielen Tagen? Ende der Frist über `Saeumnis55a.fristEnde56` (Ereignistag zählt nicht; ein Mindestabstand rückt an einem freien Tag nicht, `Fristart78.Art78.zeitablauf`); abgelaufen nach `Bewilligung7.fristAbgelaufen7` am Tag der Versteigerung (`Zaehlung273.volleFrist`) oder am Tag danach (`Zaehlung273.abstand`).
    * @key p273/abs1/satz1 -/
def eingehaltenNach273 (z : Zaehlung273) (k : Fristkalender) (ereignis versteigerung : KalenderTag) (tage : Nat) : Wertung :=
  let e := Saeumnis55a.fristEnde56 .zeitablauf k ereignis tage
  match z with
  | .abstand => Bewilligung7.fristAbgelaufen7 e (versteigerung.val.toTag + 1)
  | .volleFrist => Bewilligung7.fristAbgelaufen7 e versteigerung.val.toTag

/-- **§ 273 Abs 1 Satz 2 (je Lesart des § 266):** Ist eine Abkürzung der Fristen zulässig? Wenn die Umstände des § 266 vorliegen (`Verkauf264.umstaende266`) oder die längere Aufbewahrung unverhältnismäßige Kosten verursachen würde (Wertung): `besteht`; sonst sagt Satz 2 nichts.
    * @key p273/abs1/satz2 -/
def abkuerzung273 (l : Lesart266) (verderblich wertverlust sicherheit unverhaeltnismaessig : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder (umstaende266 l verderblich wertverlust sicherheit) unverhaeltnismaessig)

/-- **§ 273 Abs 1 (je Zählung und Lesart des § 266):** Darf die Versteigerung am Tag stattfinden? Drei Wochen (21 Tage) nach der Pfändung und 14 Tage nach der Bekanntmachung des Edikts (`eingehaltenNach273`) ‚muss‘ die Frist liegen: notwendige Bedingung (fehlt sie, `ausgeschlossen`; ist sie eingehalten, ‚nicht geregelt‘), außer die Fristen wurden abgekürzt (Tatsache) und die Abkürzung ist zulässig (`abkuerzung273`). Eine Versteigerung vor der Pfändung ist unmöglich: `none`.
    * @key p273/abs1/satz1
    * @key p273/abs1/satz2 -/
def terminNach273 (z : Zaehlung273) (l : Lesart266) (k : Fristkalender) (pfaendung bekanntmachung versteigerung : KalenderTag)
    (abgekuerzt : Bool) (verderblich wertverlust sicherheit unverhaeltnismaessig : Wertung) : Option Ausgang :=
  if versteigerung.val.toTag < pfaendung.val.toTag then none
  else
    let eingehalten := Wertung.und (eingehaltenNach273 z k pfaendung versteigerung 21)
      (eingehaltenNach273 z k bekanntmachung versteigerung 14)
    let zulaessig := Wertung.oder (umstaende266 l verderblich wertverlust sicherheit) unverhaeltnismaessig
    some (notwendigeBedingung (Wertung.oder eingehalten (Wertung.und (Wertung.ofBool abgekuerzt) zulaessig)))

/-- **§ 273 Abs 1 (alle Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `terminNach273`.
    * @key p273/abs1/satz1
    * @key p273/abs1/satz2 -/
def termin273 (k : Fristkalender) (pfaendung bekanntmachung versteigerung : KalenderTag)
    (abgekuerzt : Bool) (verderblich wertverlust sicherheit unverhaeltnismaessig : Wertung) : Option Ausgang :=
  match terminNach273 .abstand .nurWertverlust k pfaendung bekanntmachung versteigerung abgekuerzt verderblich wertverlust sicherheit unverhaeltnismaessig,
      terminNach273 .abstand .beideFaelle k pfaendung bekanntmachung versteigerung abgekuerzt verderblich wertverlust sicherheit unverhaeltnismaessig,
      terminNach273 .volleFrist .nurWertverlust k pfaendung bekanntmachung versteigerung abgekuerzt verderblich wertverlust sicherheit unverhaeltnismaessig,
      terminNach273 .volleFrist .beideFaelle k pfaendung bekanntmachung versteigerung abgekuerzt verderblich wertverlust sicherheit unverhaeltnismaessig with
  | some a, some b, some c, some d => some (beide5b (beide5b a b) (beide5b c d))
  | _, _, _, _ => none

/-- Was das Vollstreckungsorgan bei der Versteigerung tut (§ 273 Abs 2 Satz 1). -/
inductive Rolle273 where
  /-- Es nimmt die Versteigerung vor. -/
  | vornahme
  /-- Es überstellt die Sachen in das Versteigerungshaus. -/
  | ueberstellung
  deriving DecidableEq, Repr

/-- **§ 273 Abs 2 Satz 1 (Prüfung):** Hat sich das Vollstreckungsorgan rechtzeitig vor dem Termin von der Zustellung der Versteigerungsbewilligung an die Beteiligten und von der ordnungsgemäßen Bekanntmachung zu überzeugen? Das zur Vornahme berufene, bei der Versteigerung in einem Versteigerungshaus das zur Überstellung berufene: `besteht` (für den Verwalter über `Fahrnis249.regel249b`); sonst sagt Satz 1 nichts.
    * @key p273/abs2/satz1 -/
def pruefung273 (o : Ort274) (r : Rolle273) (v : Vollzieher249b) : Ausgang :=
  let berufen : Bool := if o = .versteigerungshaus then r = .ueberstellung else r = .vornahme
  if berufen then regel249b v .besteht else .nichtGeregelt

/-- **§ 273 Abs 2 Satz 1 (Mitteilung):** Hat das Vollstreckungsorgan Mängel dem Exekutionsgericht mitzuteilen? Wahrgenommene Mängel (Tatsache) das nach `pruefung273` berufene; ohne wahrgenommenen Mangel sagt Satz 1 nichts.
    * @key p273/abs2/satz1 -/
def anzeige273 (o : Ort274) (r : Rolle273) (v : Vollzieher249b) (wahrgenommen : Bool) : Ausgang :=
  if wahrgenommen then pruefung273 o r v else .nichtGeregelt

/-- **§ 273 Abs 2 Satz 2:** Hat das Exekutionsgericht Berichtigungen und Ergänzungen zu verfügen? ‚infolge einer solchen Anzeige‘ (Tatsache) ‚im Sinne des § 175‘: wie bei wahrgenommenen Mängeln nach `Edikt167.berichtigung175`, soweit erforderlich (Wertung); ohne Anzeige sagt Satz 2 nichts.
    * @key p273/abs2/satz2 -/
def vorgehen273 (angezeigt : Bool) (erforderlich : Wertung) : Ausgang :=
  Edikt167.berichtigung175 angezeigt erforderlich

/-! ## Sätze -/

/-- **§ 269 (Beispiele):** Der Verkauf aus freier Hand ist erfasst; die Versteigerung regelt § 367 ABGB selbst; beim Sofortkauf gehen die Lesarten auseinander (erfasst als Verkauf aus freier Hand, nicht als eigener Fall). -/
theorem erfasst269_beispiele :
    erfasst269 .freihand = .besteht ∧ erfasst269 .versteigerung = .nichtGeregelt ∧ erfasst269 .sofortkauf = .offen ∧
    erfasstNach269 .freihand .sofortkauf = .besteht ∧ erfasstNach269 .eigenerFall .sofortkauf = .nichtGeregelt := by
  decide

/-- **§ 269 mit § 367 ABGB (Beispiel):** Die Sache gehört einem Dritten (2), nicht dem Verpflichteten (1). Der redliche Käufer (0) erwirbt aus freier Hand gegen Entgelt mit Übergabe Eigentum, beim Sofortkauf ist das `offen`; ist er nicht redlich, erwirbt er nicht. Nach der Rechtsprechung hindert ein unwirksamer Verkauf den Erwerb, nach dem Wortlaut nicht (zusammen `offen`); gehört die Sache dem Verpflichteten, schadet er in keiner Sicht. -/
theorem eigentum269_beispiel :
    let z : ABGB.Eigentum.Zustand Nat Nat := fun _ => 2
    let e : ABGB.Eigentum.Erwerb Nat Nat :=
      { von := 1, an := 0, sache := 0, titel := true, modus := true, redlich := true, entgelt := true, umstand := .sonstig }
    eigentum269 z .freihand e = .ja ∧ eigentum269 z .sofortkauf e = .offen ∧
    eigentum269 z .freihand { e with redlich := false } = .nein ∧
    eigentumSicht269 .wortlaut z .freihand e .nein = .ja ∧
    eigentumSicht269 .rechtsprechung z .freihand e .nein = .nein ∧
    eigentumSicht269 .rechtsprechung z .freihand e .ja = .ja ∧
    eigentumSicht269 .rechtsprechung (fun _ => 1) .freihand e .nein = .ja ∧
    eigentumBeide269 z .freihand e .nein = .offen ∧ eigentumBeide269 z .freihand e .ja = .ja := by
  decide

/-- **§ 269 (Gleichstellung):** Beim Verkauf aus freier Hand erwirbt der Käufer genau dann Eigentum, wenn er es bei der Versteigerung erwürbe, in jeder Lesart. -/
theorem eigentum269_wie_versteigerung {P S : Type} [DecidableEq P] [DecidableEq S] (l : Lesart269)
    (z : ABGB.Eigentum.Zustand P S) (e : ABGB.Eigentum.Erwerb P S) :
    eigentumNach269 l z .freihand e = eigentumNach269 l z .versteigerung e := by
  simp [eigentumNach269, erwerbNach269, erfasstNach269]

/-- **§ 269 mit OGH RS0003686 (Rechtssatz zur Fassung vor 1929):** Beim Verkauf aus freier Hand erwirbt der Käufer ohne Übergabe kein Eigentum, in jeder Lesart; im Modell folgt das aus dem Modus (§ 380 ABGB in `ABGB.Eigentum.wirksam`). -/
theorem eigentum269_ohne_uebergabe {P S : Type} [DecidableEq P] [DecidableEq S] (l : Lesart269)
    (z : ABGB.Eigentum.Zustand P S) (e : ABGB.Eigentum.Erwerb P S) (h : e.modus = false) :
    eigentumNach269 l z .freihand e = false := by
  simp [eigentumNach269, erwerbNach269, erfasstNach269, ABGB.Eigentum.wirksam, h]

/-- **§ 269, Wirksamkeit nach OGH RS0003653 und RS0003696:** Fehlt die Kundmachung ohne zentrale Bedeutung (etwa in der Auktionshalle), bleibt der Verkauf wirksam; bei zentraler Bedeutung nicht; ohne funktionelle Zuständigkeit nie. -/
theorem verfahren269_beispiele :
    verfahren269 .ja false .nein .ja = .ja ∧ verfahren269 .ja false .ja .ja = .nein ∧
    verfahren269 .ja true .ja .ja = .ja ∧ verfahren269 .nein true .nein .ja = .nein ∧
    verfahren269 .ja false .offen .ja = .offen := by
  decide

/-- **§ 270 Abs 1 (Beispiele):** Andere Sachen sind zu versteigern, wenn sie dem Verkauf unterliegen; für Sachen mit Börsenpreis und Wertpapiere gilt Abs 1 nicht. -/
theorem versteigerung270_beispiele :
    versteigerung270 .andere .ja = .besteht ∧ versteigerung270 .andere .nein = .nichtGeregelt ∧
    versteigerung270 .boersenpreis .ja = .nichtGeregelt ∧ versteigerung270 (.wertpapier true false) .ja = .nichtGeregelt := by
  decide

/-- **§ 270 Abs 2, Fristende auf einem Feiertag:** Beginn Dienstag, 10. 11. 2026: die vier Wochen enden am Feiertag 8. 12. oder am 9. 12. Am 8. 12. sagt Abs 2 noch nichts, am 9. 12. `offen`, am 10. 12. ist zu versteigern; nicht nach einem Verkauf, nicht ohne Antrag, nicht für andere Sachen; am Beginntag sagt Abs 2 nichts, ein Tag davor ist unmöglich. -/
theorem versteigerungAntrag270_feiertag :
    versteigerungAntrag270 .boersenpreis true false (argKalender .offen) (kt 2026 11 10) (kt 2026 12 8) = some .nichtGeregelt ∧
    versteigerungAntrag270 .boersenpreis true false (argKalender .offen) (kt 2026 11 10) (kt 2026 12 9) = some .offen ∧
    versteigerungAntrag270 .boersenpreis true false (argKalender .offen) (kt 2026 11 10) (kt 2026 12 10) = some .besteht ∧
    versteigerungAntrag270 .boersenpreis true true (argKalender .offen) (kt 2026 11 10) (kt 2026 12 10) = some .nichtGeregelt ∧
    versteigerungAntrag270 .boersenpreis false false (argKalender .offen) (kt 2026 11 10) (kt 2026 12 10) = some .nichtGeregelt ∧
    versteigerungAntrag270 .andere true false (argKalender .offen) (kt 2026 11 10) (kt 2026 12 10) = some .nichtGeregelt ∧
    versteigerungAntrag270 .boersenpreis true false (argKalender .offen) (kt 2026 11 10) (kt 2026 11 10) = some .nichtGeregelt ∧
    versteigerungAntrag270 .boersenpreis true false (argKalender .offen) (kt 2026 11 10) (kt 2026 11 9) = none := by
  decide +kernel

/-- **§ 270 Abs 2 (Grenze an einem Werktag):** Beginn Montag, 2. 11. 2026: die vier Wochen enden am Montag, 30. 11.; am 30. 11. sagt Abs 2 noch nichts, am 1. 12. ist zu versteigern. -/
theorem versteigerungAntrag270_grenze :
    versteigerungAntrag270 (.wertpapier false true) true false (argKalender .offen) (kt 2026 11 2) (kt 2026 11 30) = some .nichtGeregelt ∧
    versteigerungAntrag270 (.wertpapier false true) true false (argKalender .offen) (kt 2026 11 2) (kt 2026 12 1) = some .besteht := by
  decide +kernel

/-- **§ 270 Abs 3 (Beispiele):** Nur auf Ersuchen des bestellten Verwalters. -/
theorem beauftragung270_beispiele :
    beauftragung270 true true = .besteht ∧ beauftragung270 true false = .nichtGeregelt ∧ beauftragung270 false true = .nichtGeregelt := by
  decide

/-- **§ 270 Abs 4 (Lesarten):** Bei der Versteigerung sind Gewährleistung, Rücktritt und FAGG ausgeschlossen; beim Verkauf aus freier Hand `offen`; andere Rechte berührt Abs 4 nicht. -/
theorem recht270_lesarten :
    recht270 .versteigerung .gewaehrleistung = .ausgeschlossen ∧ recht270 .versteigerung .fagg = .ausgeschlossen ∧
    recht270 .versteigerung .anderes = .nichtGeregelt ∧ recht270 .freihand .ruecktritt = .offen ∧
    rechtNach270 .jederVerkauf .sofortkauf .gewaehrleistung = .ausgeschlossen ∧
    rechtNach270 .nurVersteigerung .sofortkauf .gewaehrleistung = .nichtGeregelt ∧
    recht270 .freihand .anderes = .nichtGeregelt := by
  decide

/-- **§ 271 Satz 1 (Grenzen):** Schätzwert 100 Cent: 125 Cent erfüllen beide Lesarten, 124 keine, 126 nur ‚mindestens‘ (zusammen `offen`). Schätzwert 1 Cent: fünf Viertel sind kein ganzer Cent, `offen`. Schätzwert 3 Cent (fünf Viertel: 3,75 Cent): 3 Cent in beiden Lesarten `offen`, 4 Cent ‚mindestens‘ erfüllt, ‚genau‘ `offen`. Schätzwert null: `none`. -/
theorem preis271_grenzen :
    preis271 100 125 = some .ja ∧ preis271 100 124 = some .nein ∧ preis271 100 126 = some .offen ∧
    preisNach271 .genau 100 126 = some .nein ∧ preisNach271 .mindestens 100 126 = some .ja ∧
    preisNach271 .mindestens 100 124 = some .nein ∧ preisNach271 .genau 100 124 = some .nein ∧
    preis271 1 1 = some .offen ∧ preisNach271 .genau 1 2 = some .offen ∧ preisNach271 .mindestens 1 2 = some .ja ∧
    preisNach271 .genau 3 3 = some .offen ∧ preisNach271 .mindestens 3 3 = some .offen ∧
    preisNach271 .genau 3 4 = some .offen ∧ preisNach271 .mindestens 3 4 = some .ja ∧
    preis271 0 5 = none := by
  decide

/-- **§ 271 (Beispiele):** Vor Beginn, ohne Liebhaberwert, zu fünf Vierteln: Sofortkauf zulässig; mit Liebhaberwert oder nach Beginn sagt § 271 nichts. Satz 2: ohne Erlag ist zu versteigern, mit Erlag entfällt die Versteigerung. -/
theorem sofortkauf271_beispiele :
    sofortkauf271 false .nein 100 125 = some .besteht ∧ sofortkauf271 false .ja 100 125 = some .nichtGeregelt ∧
    sofortkauf271 true .nein 100 125 = some .nichtGeregelt ∧ sofortkauf271 false .nein 100 126 = some .offen ∧
    sofortkauf271 false .offen 100 125 = some .offen ∧ sofortkauf271 false .nein 0 0 = none ∧
    versteigerung271 true false = .besteht ∧ versteigerung271 true true = .ausgeschlossen ∧
    versteigerung271 false false = .nichtGeregelt := by
  decide

/-- **§ 272 Abs 1 (Beispiele):** Der bestellte Versteigerer bestimmt, der Leiter der Auktionshalle in der Auktionshalle, sonst das betraute Vollstreckungsorgan (auch der Verwalter, wenn das Gesetz nichts anderes bestimmt); neben Z 1 oder Z 2 nicht das Vollstreckungsorgan; beide zugleich `offen`. -/
theorem bestimmt272_beispiele :
    bestimmt272 true .versteigerungshaus .versteigerer = .besteht ∧
    bestimmt272 false .auktionshalle .leiterAuktionshalle = .besteht ∧
    bestimmt272 false .ortDerGegenstaende (.organ (.organ .gerichtsvollzieher .nein .nein) true) = .besteht ∧
    bestimmt272 false .ortDerGegenstaende (.organ (.verwalter .nein) true) = .besteht ∧
    bestimmt272 false .ortDerGegenstaende (.organ (.organ .gerichtsvollzieher .nein .nein) false) = .nichtGeregelt ∧
    bestimmt272 false .auktionshalle (.organ (.organ .gerichtsvollzieher .nein .nein) true) = .ausgeschlossen ∧
    bestimmt272 true .ortDerGegenstaende (.organ (.organ .gerichtsvollzieher .nein .nein) true) = .ausgeschlossen ∧
    bestimmt272 true .auktionshalle .versteigerer = .offen ∧ bestimmt272 true .auktionshalle .leiterAuktionshalle = .offen ∧
    bestimmt272 false (.internet .justizAuktion) .versteigerer = .nichtGeregelt ∧
    bestimmt272 false .anderer (.organ (.organ .gerichtsvollzieher .nein .nein) true) = .besteht ∧ bestimmt272 true (.internet .justizAuktion) .anderer = .nichtGeregelt := by
  decide

/-- **§ 272 Abs 2 (Lesarten):** Ohne Bekanntgabe bei der Pfändung ist zu verständigen; nach Bekanntgabe mit bestätigter Kenntnisnahme nicht; ohne Bestätigung `offen`. Die Kenntnisnahme ist nur nach einer Bekanntgabe zu bestätigen. -/
theorem verstaendigung272_lesarten :
    verstaendigung272 .verpflichteter false false = .besteht ∧ verstaendigung272 .glaeubiger true true = .ausgeschlossen ∧
    verstaendigung272 .glaeubiger true false = .offen ∧
    verstaendigungNach272 .bedingung .glaeubiger true false = .besteht ∧
    verstaendigungNach272 .eigenePflicht .glaeubiger true false = .ausgeschlossen ∧
    verstaendigung272 .sonstiger false false = .nichtGeregelt ∧
    bestaetigung272 .verpflichteter true = .besteht ∧ bestaetigung272 .verpflichteter false = .nichtGeregelt ∧
    bestaetigung272 .sonstiger true = .nichtGeregelt := by
  decide

/-- **§ 272 Abs 2 mit § 253 Abs 4:** War die Partei bei der Pfändung anwesend und wurden ihr dort Termin und Ort bekanntgegeben und hat sie das bestätigt, braucht sie weder vom Vollzug der Pfändung noch vom Termin verständigt zu werden. -/
theorem verstaendigung272_mit_253 (p : Partei253) (hp : p ≠ .sonstiger) :
    Pfaendung253.verstaendigung253 p true false = .ausgeschlossen ∧ verstaendigung272 p true true = .ausgeschlossen := by
  cases p <;> simp_all [Pfaendung253.verstaendigung253, verstaendigung272, verstaendigungNach272, beide5b]

/-- **§ 272a Abs 1 und 5 mit § 71 Abs 1:** Ohne Ausnahme nach Abs 5 ist das Edikt wie nach § 71 Abs 1 in die Ediktsdatei aufzunehmen, an jedem Ort. -/
theorem ediktsdatei272a_wie_71 (o : Ort274) :
    ediktsdatei272a o .nein .nein = Ediktsdatei71.bekanntmachung71 .ediktsdatei true false := by
  cases o <;> rfl

/-- **§ 272a Abs 5 (Beispiele):** Mitteilungsblätter des Versteigerungshauses oder ein großer Interessentenkreis im Internet befreien von der Pflicht; in der Auktionshalle nicht. -/
theorem ediktsdatei272a_beispiele :
    ediktsdatei272a .versteigerungshaus .ja .nein = .ausgeschlossen ∧ ediktsdatei272a (.internet .justizAuktion) .nein .ja = .ausgeschlossen ∧
    ediktsdatei272a .auktionshalle .ja .ja = .besteht ∧ ediktsdatei272a (.internet .justizAuktion) .ja .nein = .besteht ∧
    ediktsdatei272a .versteigerungshaus .offen .ja = .offen ∧ ediktsdatei272a (.internet .andere) .nein .ja = .ausgeschlossen ∧
    ediktsdatei272a .anderer .ja .ja = .besteht := by
  decide

/-- **§ 272a Abs 2 und 3 (Beispiele):** Im Internet die Adresse, der Tag des Beginns und die Gebotsfrist statt des Orts; am Vollzugsort auch der Name des Verpflichteten. -/
theorem angabe272a_beispiele :
    angabe272a (.internet .justizAuktion) .internetAdresse = .besteht ∧ angabe272a (.internet .justizAuktion) .ort = .nichtGeregelt ∧
    angabe272a (.internet .justizAuktion) .gebotsfrist = .besteht ∧ angabe272a (.internet .justizAuktion) .beginnTag = .besteht ∧
    angabe272a .ortDerGegenstaende .nameVerpflichteter = .besteht ∧ angabe272a .auktionshalle .nameVerpflichteter = .nichtGeregelt ∧
    angabe272a .auktionshalle .ort = .besteht ∧ angabe272a .auktionshalle .gebotsfrist = .nichtGeregelt ∧
    angabe272a .auktionshalle .internetAdresse = .nichtGeregelt ∧ angabe272a .ortDerGegenstaende .beginnTag = .nichtGeregelt ∧
    angabe272a (.internet .justizAuktion) .beschreibung = .besteht ∧ angabe272a (.internet .justizAuktion) .beginn = .besteht ∧
    angabe272a (.internet .justizAuktion) .besichtigung = .besteht ∧
    angabe272a (.internet .andere) .internetAdresse = .besteht ∧ angabe272a .anderer .ort = .besteht ∧
    angabe272a .anderer .nameVerpflichteter = .nichtGeregelt ∧ angabe272a (.internet .justizAuktion) .andere = .nichtGeregelt := by
  decide

/-- **§ 272a Abs 4 (Lesarten):** Der gemeinsame Beginn ist im Versteigerungshaus und in der Auktionshalle zulässig und mitzuteilen; ein gewöhnlicher Beginn nur in einer Lesart (`offen`); an anderen Orten nichts. -/
theorem mitteilung272a_lesarten :
    sammelbeginn272a .auktionshalle = .besteht ∧ sammelbeginn272a .versteigerungshaus = .besteht ∧
    sammelbeginn272a (.internet .justizAuktion) = .nichtGeregelt ∧
    mitteilung272a .versteigerungshaus true = .besteht ∧ mitteilung272a .auktionshalle false = .offen ∧
    mitteilungNach272a .jederBeginn .auktionshalle false = .besteht ∧
    mitteilungNach272a .nurSammelbeginn .auktionshalle false = .nichtGeregelt ∧
    mitteilung272a .ortDerGegenstaende true = .nichtGeregelt ∧ sammelbeginn272a .anderer = .nichtGeregelt := by
  decide

/-- **§ 273 Abs 1, Fristende auf einem Feiertag:** Pfändung Dienstag, 17. 11. 2026, Bekanntmachung Freitag, 20. 11.: die drei Wochen enden am Feiertag 8. 12. und rücken nicht, die 14 Tage am 4. 12. Versteigerung am 8. 12. nach der vollen Frist ausgeschlossen, nach dem Abstand eingehalten, zusammen `offen`; am 7. 12. in beiden Zählungen ausgeschlossen; am 9. und 10. 12. eingehalten. Am Tag der Pfändung ausgeschlossen, davor unmöglich. -/
theorem termin273_feiertag :
    terminNach273 .volleFrist .nurWertverlust (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 8) false .nein .nein .nein .nein = some .ausgeschlossen ∧
    terminNach273 .abstand .nurWertverlust (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 8) false .nein .nein .nein .nein = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 7) false .nein .nein .nein .nein = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 8) false .nein .nein .nein .nein = some .offen ∧
    terminNach273 .abstand .nurWertverlust (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 9) false .nein .nein .nein .nein = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 9) false .nein .nein .nein .nein = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 10) false .nein .nein .nein .nein = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 17) (kt 2026 11 17) false .nein .nein .nein .nein = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 11 16) false .nein .nein .nein .nein = none := by
  decide +kernel

/-- **§ 273 Abs 1, 14 Tage nach der Bekanntmachung (Grenze):** Pfändung 2. 11. 2026, Bekanntmachung Freitag, 20. 11.: die 14 Tage enden am Freitag, 4. 12. Versteigerung am 4. 12. nur nach dem Abstand eingehalten, sonst ausgeschlossen (zusammen `offen`); am 3. 12. in jeder Zählung ausgeschlossen; am 7. 12. eingehalten. -/
theorem termin273_bekanntmachung :
    terminNach273 .abstand .beideFaelle (argKalender .offen) (kt 2026 11 2) (kt 2026 11 20) (kt 2026 12 4) false .nein .nein .nein .nein = some .nichtGeregelt ∧
    terminNach273 .volleFrist .beideFaelle (argKalender .offen) (kt 2026 11 2) (kt 2026 11 20) (kt 2026 12 4) false .nein .nein .nein .nein = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 20) (kt 2026 12 4) false .nein .nein .nein .nein = some .offen ∧
    termin273 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 20) (kt 2026 12 3) false .nein .nein .nein .nein = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 2) (kt 2026 11 20) (kt 2026 12 7) false .nein .nein .nein .nein = some .nichtGeregelt := by
  decide +kernel

/-- **§ 273 Abs 1 Satz 2 (Abkürzung):** Versteigerung schon am 1. 12. nach Pfändung am 17. 11.: nur nach einer Abkürzung, die zulässig ist (verderbliche Sachen mit Sicherheit, Wertverlust mit Sicherheit oder unverhältnismäßige Kosten); ohne Abkürzung oder ohne Grund ausgeschlossen. Bei verderblichen Sachen ohne Sicherheit gehen die Lesarten des § 266 auseinander (`offen`). -/
theorem termin273_abkuerzung :
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) true .ja .nein .ja .nein = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) true .nein .nein .nein .ja = some .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) false .ja .nein .nein .ja = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) true .nein .nein .nein .nein = some .ausgeschlossen ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) true .ja .nein .nein .nein = some .offen ∧
    abkuerzung273 .nurWertverlust .ja .nein .nein .nein = .besteht ∧
    abkuerzung273 .beideFaelle .ja .nein .nein .nein = .nichtGeregelt ∧
    termin273 (argKalender .offen) (kt 2026 11 17) (kt 2026 11 20) (kt 2026 12 1) true .nein .ja .ja .nein = some .nichtGeregelt := by
  decide +kernel

/-- **§ 273 Abs 2 (Beispiele):** Im Versteigerungshaus prüft und meldet das überstellende Vollstreckungsorgan, sonst das vornehmende (auch der Verwalter, wenn das Gesetz nichts anderes bestimmt); ohne wahrgenommenen Mangel keine Mitteilung; nach der Anzeige verfügt das Gericht, soweit erforderlich. -/
theorem pruefung273_beispiele :
    pruefung273 .versteigerungshaus .ueberstellung (.organ .gerichtsvollzieher .nein .nein) = .besteht ∧
    pruefung273 .versteigerungshaus .vornahme (.organ .gerichtsvollzieher .nein .nein) = .nichtGeregelt ∧
    pruefung273 .ortDerGegenstaende .vornahme (.verwalter .nein) = .besteht ∧
    pruefung273 .anderer .vornahme (.organ .gerichtsvollzieher .nein .nein) = .besteht ∧
    pruefung273 .auktionshalle .ueberstellung (.organ .gerichtsvollzieher .nein .nein) = .nichtGeregelt ∧
    anzeige273 .ortDerGegenstaende .vornahme (.organ .gerichtsvollzieher .nein .nein) true = .besteht ∧
    anzeige273 .ortDerGegenstaende .vornahme (.organ .gerichtsvollzieher .nein .nein) false = .nichtGeregelt ∧
    vorgehen273 true .ja = .besteht ∧ vorgehen273 false .ja = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Verwertung269
