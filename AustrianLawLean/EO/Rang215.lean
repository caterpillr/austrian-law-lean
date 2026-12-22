import AustrianLawLean.EO.Wiederversteigerung205
import AustrianLawLean.EO.Verteilung122
import AustrianLawLean.EO.Ueberbot195
import AustrianLawLean.GBG.Nebenrang

/-!
# Verteilungsmasse und Rangordnung bei der Meistbotsverteilung (§§ 215 bis 218 EO)

Woraus die Verteilungsmasse besteht (§ 215), in welcher Rangordnung die Ansprüche aus ihr zu berichtigen sind (§§ 216, 216a, 217) und wie gleichrangige Ansprüche bei Unzulänglichkeit geteilt werden (§ 218). Die Rechnung der Reihenfolge, die verhältnismäßige Teilung und der Rest für den Verpflichteten sind gleich lautend mit §§ 124 bis 126 (Zwangsverwaltung) und laufen über `Verteilung122.stufen124`, `Verteilung122.tilgungNach125` und `Verteilung122.rest126`. Die Bestandteile der Masse kommen aus `Lasten200.masse201`, `Verwaltung188.verwendung191` und `Wiederversteigerung205.deckung206`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 215 (`NOR40233745`), § 216 (`NOR40237098`), § 216a (`NOR40233702`), § 217 (`NOR40237099`), § 218 (`NOR40237163`).

Zitate:
* **§ 215 EO:**
  * § 215 Satz 1: „Die Verteilungsmasse bilden:“
  * § 215 Z 1: „das Meistbot oder Überbot, die zur Erhöhung des Meistbots gegebenen Beträge (§ 197) und die Zinsen hievon, soweit letztere nicht nach den Vorschriften dieses Gesetzes dem Ersteher zufallen;“
  * § 215 Z 2: „die Erträgnisse einer während des Versteigerungsverfahrens angeordneten einstweiligen Verwaltung (§ 191 Z 4);“
  * § 215 Z 3: „das Vadium des säumigen Erstehers und die von diesem erlegten Meistbotsraten, soweit sie nach den Vorschriften dieses Gesetzes in die Verteilungsmasse fallen, sowie die vom Ersteher geleisteten sonstigen Ersätze samt Zinsen (§ 206);“
  * § 215 Z 4: „die vom Ersteher gemäß § 208 geleisteten Rückerstattungen und alle übrigen nach den Vorschriften dieses Gesetzes in die Verteilungsmasse fließenden Beträge.“
* **§ 216 EO:**
  * § 216 Abs 1 Satz 1: „Aus der Verteilungsmasse sind in nachfolgender Rangordnung zu berichtigen:“
  * § 216 Abs 1 Z 1: „falls während des Versteigerungsverfahrens zu Gunsten der auf das Meistbot gewiesenen Personen eine Verwaltung stattgefunden hat, die im § 120 Abs. 2 Z 4 bezeichneten Auslagen und Vorschüsse;“
  * § 216 Abs 1 Z 2 Satz 1: „die aus den letzten drei Jahren vor dem Tag der Erteilung des Zuschlages rückständigen, von der Liegenschaft zu entrichtenden Steuern samt Zuschlägen, Vermögensübertragungsgebühren und sonstige von der Liegenschaft zu entrichtende öffentliche Abgaben, die nach den bestehenden Vorschriften ein gesetzliches Pfand- oder Vorzugsrecht genießen, sowie die nicht länger als drei Jahre rückständigen Verzugszinsen dieser Steuern und Abgaben, und zwar die Zuschläge in gleicher Rangordnung mit den Steuern und Abgaben, welche die Grundlage ihrer Bemessung bilden.“
  * § 216 Abs 1 Z 2 Satz 2: „Diese Ansprüche sind jedoch ohne Rücksicht auf das ihnen sonst zustehende Vorrecht erst nach voller Befriedigung des betreibenden Gläubigers aus der Verteilungsmasse zu berichtigen, wenn sie nicht spätestens im Versteigerungstermin vor Beginn der Versteigerung angemeldet wurden;“
  * § 216 Abs 1 Z 3: „die aus den letzten fünf Jahren vor dem Tag der Erteilung des Zuschlages rückständigen Forderungen gemäß § 27 des Wohnungseigentumsgesetzes 2002, wobei Ansprüche mehrerer Miteigentümer untereinander den gleichen Rang haben;“
  * § 216 Abs 1 Z 4: „die auf der Liegenschaft pfandrechtlich sichergestellten Forderungen, einschließlich der pfandrechtlich sichergestellten Steuer- und Gebührenforderungen, die nicht pfandrechtlich sichergestellte Forderung des betreibenden Gläubigers, die Deckung für die vom Ersteher in Anrechnung auf das Meistbot zu übernehmenden Dienstbarkeiten, Ausgedinge und andere Reallasten und die Entschädigungsansprüche für einverleibte Bestandrechte sowie für andere vom Ersteher nach den Versteigerungsbedingungen und dem Ergebnis der Versteigerung nicht zu übernehmende Rechte und Lasten, sämtliche nach der Rangordnung der bezüglichen bücherlichen Eintragungen oder nach der Zeitfolge der pfandweisen Beschreibungen und der sonst nachgewiesenen Rechtsbegründungsakt.“
  * § 216 Abs 2 Satz 1: „Die gerichtlich bestimmten Prozess- und Exekutionskosten, die durch die Geltendmachung eines der in Abs. 1 Z 2 bis 4 angeführten Ansprüche entstanden sind, und die nicht länger als drei Jahre vor dem Tag der Erteilung des Zuschlages rückständigen, aus einem Vertrag oder aus dem Gesetz gebührenden Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen genießen gleiche Priorität mit dem Kapital oder Bezugsrecht.“
  * § 216 Abs 2 Satz 2: „Eine gleiche Priorität wie dem Kapital kommt auch den Ansprüchen aus einem für den Fall der vorzeitigen Rückzahlung einer bücherlich sichergestellten Forderung geschlossenen Vertrage zu.“
  * § 216 Abs 2 Satz 3: „Bei Unzulänglichkeit der Verteilungsmasse sind diese Nebengebühren vor dem Kapital zu berichtigen.“
* **§ 216a EO:**
  * § 216a: „Im Fall einer nur relativ wirksamen Vorrangseinräumung im Sinne des § 30 Abs. 3 GBG ist bei der Meistbotsverteilung das vortretende Recht an seiner ursprünglichen Stelle zu berücksichtigen, wenn das Recht, das nach seinem ursprünglichen Rang vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen ist, zurücktritt und ein seiner Natur nach verschiedenes Recht vortritt.“
* **§ 217 EO:**
  * § 217 Abs 1 Satz 1: „Sofern die Verteilungsmasse durch die bisher angeführten Leistungen nicht erschöpft ist, sind aus ihr zu berichtigen:“
  * § 217 Abs 1 Z 1: „die länger als drei Jahre rückständigen, von der Liegenschaft zu entrichtenden Steuern samt Zuschlägen, Vermögensübertragungsgebühren, und sonstige von der Liegenschaft zu entrichtende öffentliche Abgaben, die nach den bestehenden Vorschriften ein gesetzliches Pfandrecht genießen;“
  * § 217 Abs 1 Z 2: „nach diesen die länger als drei Jahre rückständigen, aus einem Vertrag oder aus dem Gesetz gebührenden Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen, insoweit denselben ein Pfandrecht zukommt, nach der Priorität der Kapitalbeträge oder Bezugsrechte.“
  * § 217 Abs 2: „Ein nach Berichtigung aller dieser Ansprüche erübrigender Rest der Verteilungsmasse ist dem Verpflichteten zuzuweisen.“
* **§ 218 EO:**
  * § 218 Abs 1: „Bei Unzulänglichkeit der Verteilungsmasse sind die eine gleiche Rangordnung genießenden Ansprüche samt Nebengebühren nach Verhältnis ihrer Gesamtbeträge zu berichtigen.“
  * § 218 Abs 2: „Forderungen, zu deren Hereinbringung vor Einleitung des Versteigerungsverfahrens die Zwangsverwaltung der Liegenschaft angeordnet wurde, gelangen in der gemäß § 104 dem Befriedigungsrecht des Gläubigers zukommenden Rangordnung aus der Verteilungsmasse zum Zug, wenngleich dieser Gläubiger auf der Liegenschaft weder pfandrechtlich sichergestellt, noch dem Versteigerungsverfahren beigetreten ist.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 215 (16 Treffer), § 216 (157 Treffer; nur die ersten zehn gespeichert und gelesen), § 216a (0 Treffer), § 217 (18 Treffer), § 218 (6 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 215, OGH **RS0102901** (`ECLI:AT:OGH0002:1996:RS0102901`, 4Ob518/96; 17Ob4/22w; 2022-03-25): »Wird eine Liegenschaft ganz oder teilweise versteigert, dann ist der Ertrag aus dem Exekutionsverfahren die "Verteilungsmasse", die sich aus den einzelnen in § 215 EO aufgezählten Positionen zusammensetzt.« Einordnung: Deckt sich mit § 215 (Quelle); gerechnet in `masse215`.
* § 215 und § 217, OGH **RS0112647** (`ECLI:AT:OGH0002:1999:RS0112647`, 3Ob139/98g; 3Ob279/00a; 3Ob143/13w; 3Ob14/17f; 2017-03-29): »Die Rechtskraftwirkung des Verteilungsbeschlusses erstreckt sich nur auf die Verteilung der Masse (§ 215 EO), nicht aber auf den Ausspruch nach § 229 Abs 1 letzter Halbsatz EO über die Tilgung der Ansprüche.« Einordnung: Betrifft die Rechtskraft (§ 229); nicht modelliert.
* § 215, OGH **RS0003294** (`ECLI:AT:OGH0002:1980:RS0003294`, 3Ob68/80 (3Ob69/80, 3Ob70/80); 3Ob11/95; 3Ob63/16k; 2016-06-14): »Eine Massenbildung ist immer dann erforderlich, wenn sich das Versteigerungsverfahren auf mehrere Liegenschaften (Liegenschaftsanteile) oder auf eine im Eigentum mehrerer stehende Liegenschaft bezogen hat und die Liegenschaften bzw Liegenschaftsanteile verschieden belastet sind.« Einordnung: Massenbildung (§ 222); nicht modelliert, das Modul rechnet eine Masse.
* § 215, OGH **RS0003278** (`ECLI:AT:OGH0002:1980:RS0003278`, 3Ob68/80 (3Ob69/80, 3Ob70/80); 2Ob662/86; 1Ob671/87; 3Ob172/88; 3Ob53/93 (3Ob54/93); 3Ob162/94; 3Ob138/95; 6Ob167/99y; 3Ob309/05w (3Ob310/05t, 3Ob311/05i); 3Ob278/07i; 2008-04-10): »Die Bestimmung des § 222 EO ist auch bei der Verteilung des Erlöses unterschiedlich belasteter Miteigentumsanteile analog anzuwenden.« Einordnung: Massenbildung; nicht modelliert.
* § 215, OGH **RS0003304** (`ECLI:AT:OGH0002:1980:RS0003304`, 3Ob68/80 (3Ob69/80, 3Ob70/80); 3Ob278/07i; 2008-04-10): »Durch die Massenbildung soll verhindert werden, dass bei verschiedener Pfandbelastung des Gesamterlöses ein Gläubiger aus einem Teil des Erlöses, an dem er kein oder ein späteres Pfandrecht hat, zum Nachteil eines Vorgläubigers zum Zug kommt.« Einordnung: Massenbildung; nicht modelliert.
* § 215, OGH **RS0003287** (`ECLI:AT:OGH0002:1973:RS0003287`, 3Ob217/73; 3Ob62/75 (3Ob69/75); 5Ob790/80; 6Ob161/06d; 2006-08-31): »Die Rechtskraftwirkung eines Verteilungsbeschlusses erstreckt sich nur auf die Verteilung der Masse (§ 215 EO), nicht aber auch auf die damit verbundenen Aussprüche über den Rechtsbestand der berücksichtigten und der unberichtigt gebliebenen Ansprüche« Einordnung: Wie RS0112647; nicht modelliert.
* § 215, OGH **RS0003279** (`ECLI:AT:OGH0002:1988:RS0003279`, 3Ob11/88; 4Ob518/96; 1996-02-26): »Die Meistbotszinsen fallen nicht in die Verteilungsmasse, sondern als Erträgnis der aus dem Meistbot gebührenden Beträge verhältnismäßig den Berechtigten zu.« Einordnung: Gegen den Wortlaut der Z 1 (siehe Spannungen), gerechnet in `bestandteilNach215`.
* § 215, OGH **RS0102902** (`ECLI:AT:OGH0002:1996:RS0102902`, 4Ob518/96; 1996-02-26): »Die Meistbotszinsen fallen - ebenso wie die Fruktifikatszinsen - nicht in die allgemeine Verteilungsmasse, sondern bilden einen allen Berechtigten, deren Forderungen auf das Meistbot gewiesen und nicht vom Ersteher übernommen werden, gemeinsamen Befriedigungsfonds, der ohne Rücksicht auf die Rangordnung der auf das Meistbot gewiesenen Ansprüche unter sie nach dem Verhältnis der ihnen aus dem Meistbot zugewiesenen Kapitalien zu verteilen ist (GlUNF 484).« Einordnung: Wie RS0003279 (siehe Spannungen); die Verteilung des Fonds selbst ist nicht modelliert.
* § 215, OGH **RS0102903** (`ECLI:AT:OGH0002:1996:RS0102903`, 4Ob518/96; 1996-02-26): »Die Sonderstellung der Meistbotszinsen ist für die Frage, ob und wie weit eine Zuweisung aus Meistbotszinsen an einen Gläubiger, zu dessen Sicherheit der Verpflichtete gebürgt hatte, als Zahlung des Bürgen im Sinn des § 1358 ABGB zu werten ist, von Bedeutung.« Einordnung: Betrifft die Bürgschaft; nicht modelliert.
* § 215, OGH **RS0013501** (`ECLI:AT:OGH0002:1993:RS0013501`, 3Ob128/93 (3Ob129/93); 1993-10-20): »Zinsen der fruchtbringenden Anlegung des Meistbotes können in Prozentsätzen der aus der sonstigen Verteilungsmasse zuerkannten Beträge zugewiesen werden.« Einordnung: Stützt die Sicht der Rechtsprechung (eigener Fonds); nicht eigens gerechnet.
* § 216, OGH **RS0003367** (`ECLI:AT:OGH0002:1991:RS0003367`, 3Ob92/90; 3Ob83/10t; 8Ob133/22z; 6Ob138/25z; 2026-10-20): »Für das Verteilungsverfahren ist es daher ausreichend, dass die Übertragung des Pfandrechtes auf eine neue Forderung desselben Gläubigers (hier Wiederaufstockung) trotz Fehlens einer Wiederausnützungsklausel im ursprünglichen Kreditvertrag bis zum Zuschlag inter partes erfolgt ist.« Einordnung: Betrifft, welche Forderung das Pfandrecht sichert; nicht modelliert (Eingabe).
* § 216, OGH **RS0003415** (`ECLI:AT:OGH0002:1991:RS0003415`, 3Ob92/90; 6Ob138/25z; 2026-10-20): »Wenn das Pfandrecht nur auf eine andere (neue) Forderung des bisherigen Gläubigers übertragen werden soll, ist nach der überwiegenden Lehre eine Eintragung im Grundbuch nicht erforderlich« Einordnung: Wie RS0003367; nicht modelliert.
* § 216, OGH **RS0003228** (`ECLI:AT:OGH0002:1974:RS0003228`, 3Ob100/74 (3Ob101/74); 8Ob49/89; 8Ob15/91; 3Ob113/02t; 8Ob108/07a; 17Ob2/26g; 2026-07-06): »Bei Unzulänglichkeit des für eine angemeldete Forderung zur Verfügung stehenden Betrages sind zuerst die Zinsen zu berücksichtigen.« Einordnung: Deckt sich mit Abs 2 Satz 3 (Quelle); gerechnet in `aufteilung216`.
* § 216, OGH **RS0121589** (`ECLI:AT:OGH0002:2006:RS0121589`, 3Ob234/06t; 3Ob150/08t; 3Ob179/19y; 17Ob2/26g; 2026-07-06): »Dies kann nicht analog für Zahlungen (des Hauptschuldners) gelten, die im Wege der Einlösung aus einer Sachhaftung erfolgen.« Einordnung: Betrifft § 1416 ABGB; nicht modelliert.
* § 216, OGH **RS0115420** (`ECLI:AT:OGH0002:2001:RS0115420`, 8Ob271/00m; 8Ob132/02y; 5Ob71/06m; 8Ob146/06p; 17Ob2/26g; 2026-07-06): »Als Tag der Erteilung des Zuschlags ist bei der freihändigen Veräußerung im Konkurs der Tag der konkursgerichtlichen Genehmigung des Kaufvertrags anzusehen.« Einordnung: Betrifft die Insolvenz; der Tag des Zuschlags ist Eingabe.
* § 216, OGH **RS0003088** (`ECLI:AT:OGH0002:1974:RS0003088`, 3Ob103/74 (3Ob104/74; 3Ob105/74); 3Ob84/77; 6Ob141/22m; 2023-03-24): »Soll der Schuldner entgegen der abdingbaren Bestimmung des § 1333 ABGB über die vereinbarten Vertragszinsen hinaus noch Verzugszinsen zu bezahlen haben, muß sich das aus der Vereinbarung klar ergeben« Einordnung: Betrifft den Bestand der Zinsen; nicht modelliert.
* § 216, OGH **RS0116756** (`ECLI:AT:OGH0002:2002:RS0116756`, 3Ob164/01s; 3Ob294/02k; 3Ob162/02y; 8Ob219/02t; 3Ob278/07i; 3Ob2/20w; 2020-05-27): »Ein Vorzugspfandrecht entsteht jeweils nur für die Forderungen der Wohnungseigentümergemeinschaft betreffend ein konkretes Wohnungseigentumsobjekt gegenüber dessen Eigentümer.« Einordnung: Betrifft die Anmeldung nach Objekten; nicht modelliert.
* § 216, OGH **RS0111111** (`ECLI:AT:OGH0002:1998:RS0111111`, 3Ob81/98b; 3Ob217/99d; 8Ob271/00m; 3Ob113/02t; 3Ob162/02y; 8Ob219/02t; 3Ob2/20w; 2020-05-27): »Der Richter hat bei der Meistbotsverteilungstagsatzung auf Mängel der Anmeldung hinzuweisen« Einordnung: Betrifft das Verfahren (§§ 209 ff); nicht modelliert.
* § 216, OGH **RS0003485** (`ECLI:AT:OGH0002:1962:RS0003485`, 3Ob130/62; 3Ob112/84; 3Ob23/88; 3Ob21/88; 3Ob67/93; 3Ob2290/96b; 7Ob176/01k; 1Ob58/01p; 5Ob131/19d; 2019-11-27): »Die Einverleibung eines Belastungsverbotes und Veräußerungsverbotes hindert nicht die Zwangsversteigerung der Liegenschaft zur Hereinbringung einer Forderung, für die ein Pfandrecht mit besserem Rang haftet.« Einordnung: Betrifft die Zulässigkeit der Versteigerung; nicht modelliert.
* § 216, OGH **RS0107393** (`ECLI:AT:OGH0002:1976:RS0107393`, 3Ob140/76; 3Ob123/85; 3Ob1077/92; 7Ob284/00s; 3Ob143/13w; 3Ob49/19f; 2019-09-11): »Bei einer exekutiven Zuweisung steht es nicht im Belieben des Gläubigers, eine Schuld abweichend von den Regeln des § 216 EO auf eine im Übrigen weniger gesicherte Forderung zu verrechnen (SZ 19/317).« Einordnung: Deckt sich mit der Rangordnung (Quelle); keine eigene Rechnung.
* § 217, OGH **RS0003297** (`ECLI:AT:OGH0002:1966:RS0003297`, 3Ob22/66; 4Ob542/79; 5Ob1592/94; 3Ob1013/95; 3Ob107/95; 3Ob126/95; 3Ob2280/96g; 3Ob6/98y; 6Ob52/03w; 1Ob142/16p; 2016-11-23): »Die Bestimmung des § 217 Abs 1 Z 2 EO bezieht sich nicht auf verjährte Zinsen.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `zinsenNach217`.
* § 217, OGH **RS0003308** (`ECLI:AT:OGH0002:1974:RS0003308`, 3Ob145/74; 3Ob92/80 (3Ob93/80); 1Ob222/13y; 2014-02-27): »Die Hyperocha kann (als bedingte Forderung) bereits nach dem Zuschlag rechtswirksam gepfändet werden.« Einordnung: Betrifft die Pfändung des Rests; nicht modelliert.
* § 217, OGH **RS0003314** (`ECLI:AT:OGH0002:1980:RS0003314`, 3Ob92/80 (3Ob93/80); 3Ob85/87; 3Ob103/89; 3Ob101/06h; 1Ob222/13y; 2014-02-27): »Der Anspruch des Verpflichteten auf die ihm bei Erfüllung der Versteigerungsbedingungen nach Berichtigung der Ansprüche aller Vorberechtigten zufallende Hyperocha entsteht erst mit der Erteilung des Zuschlages, ist also vor diesem Zeitpunkt nicht existent.« Einordnung: Deckt sich mit Abs 2 (Rest nach allen Ansprüchen, `Verteilung122.rest126`); der Zeitpunkt ist nicht modelliert.
* § 217, OGH **RS0003317** (`ECLI:AT:OGH0002:1974:RS0003317`, 3Ob145/74; 3Ob34/84; 4Ob502/85; 3Ob143/07m; 3Ob156/13g; 2014-02-19): »Bei Pfändung der dem Verpflichteten zustehender Hyperocha kommt dem Exekutionsgericht als zur Durchführung des Verteilungsverfahrens und als für die Verwahrung des Meistbots zuständigem Verwahrschaftsgericht nach § 310 Geo die Stellung eines Drittschuldners zu.« Einordnung: Nicht modelliert.
* § 216, OGH **RS0060602** und **RS0003420** (zu §§ 14, 17 GBG, Wortlaut in `GBG.Nebenrang`): Vertragliche Zinsen ohne Pfandrecht nach § 14 GBG haben den Kapitalrang nicht; bei der Höchstbetragshypothek gibt es kein eigenes Zinsenpfandrecht. Gerechnet in `prioritaetNach216` über `GBG.Nebenrang.zinsPfandrechtBegruendet`.
* § 217, OGH **RS0003456** (`ECLI:AT:OGH0002:1974:RS0003456`, 3Ob100/74 (3Ob101/74); 8Ob49/89; 4Ob163/98v; 3Ob316/02w; 5Ob10/09w; 2009-03-24): »Bei einer Höchstbetragshypothek genießen die nicht länger als 3 Jahre rückständigen Zinsen und die länger als 3 Jahre rückständigen Zinsen den gleichen Rang.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `prioritaetNach216` und `zinsenNach217`.
* § 217, OGH **RS0115423** (`ECLI:AT:OGH0002:2001:RS0115423`, 8Ob271/00m; 2001-06-11): »Dient das bücherliche Pfandrecht der Besicherung eines eigenkapitalersetzenden Darlehens kommen vorrangige Pfandgläubiger nicht gemäß § 217 Abs 1 Z 2 EO zum Zug, weil kein Fall des § 470 ABGB vorliegt.« Einordnung: Sonderfall des Eigenkapitalersatzes; nicht modelliert.
* § 217, OGH **RS0003584** (`ECLI:AT:OGH0002:1982:RS0003584`, 3Ob79/82; 3Ob63/82; 3Ob54/99h; 1999-10-20): »Exekutionsrechtlich ist die Nebengebührensicherstellung einer zulässige Erweiterung der gesetzlichen Pfandhaftung der Liegenschaft nach § 216 Abs 2 EO« Einordnung: Nebengebührensicherstellung; nicht modelliert (die Nebengebühren sind Eingabe).
* § 217, OGH **RS0112358** (`ECLI:AT:OGH0002:1999:RS0112358`, 3Ob258/97f; 1999-08-25): »Der Anspruch des Verpflichteten auf Zuweisung eines allfälligen Meistbotsrest stellt eine Forderung dar, die Ausfluß aus dessen vormaligem Eigentumsrecht an der versteigerten Liegenschaft ist.« Einordnung: Betrifft § 220 Abs 4; nicht modelliert.
* § 217, OGH **RS0081745** (`ECLI:AT:OGH0002:1995:RS0081745`, 5Ob140/95; 5Ob449/97h; 5Ob292/98x; 1998-12-15): »Eine grundbücherliche Nebengebührensicherstellung ist ausreichend tituliert und präzisiert, wenn in der betreffenden Vereinbarung das Gesamtausmaß der gesicherten Nebengebühren genannt und dazu noch eine Spezifikation dieser Ansprüche durch die Bezugnahme auf das Grundverhältnis und die Art der jeweils vorausschauend in die Sicherung einbezogenen Nebengebühren vorgenommen wurde.« Einordnung: Grundbuchsrecht; nicht modelliert.
* § 218, OGH **RS0003270** (`ECLI:AT:OGH0002:1973:RS0003270`, 3Ob30/73; 3Ob140/76; 3Ob18/81; 3Ob78/91; 3Ob49/19f; 2019-09-11): »Gleichrangige Ansprüche sind nach dem Verteilungsgrundsatz des § 218 Abs 1 EO mangels eines ausdrücklichen, eine andere Verteilung beinhaltenden Einverständnisses (§ 214 Abs 2 EO) verhältnismäßig zu befriedigen. Dies gilt auch für verschiedene Ansprüche desselben Gläubigers (SZ 19/195).« Einordnung: Deckt sich mit Abs 1 (Quelle, `verteilung216`); zur Aufteilung desselben Gläubigers siehe Spannungen.
* § 218, OGH **RS0132812** (`ECLI:AT:OGH0002:2019:RS0132812`, 3Ob49/19f; 2019-09-11): »Ein Berechtigter mehrerer Forderungen, denen der gleiche Rang zukommt, kann die Berücksichtigung der einzelnen Forderungen in einem anderen als dem anteiligen Verhältnis, aber auch die Berichtigung nur einer Forderung begehren.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `aufteilungNach218`.
* § 218, OGH **RS0003336** (`ECLI:AT:OGH0002:1937:RS0003336`, 3Ob466/37; 3Ob19/65; 3Ob145/80; 3Ob4/05t; 3Ob144/07h; 2007-08-16): »Ein Gläubiger, dem mehrere Ansprüche im gleichen Range zustehen, hat das Recht, volle Befriedigung des einen Anspruches vor den anderen zu begehren. § 218 Abs 1 EO findet darauf keine Anwendung.« Einordnung: Wie RS0132812; der Teil zum Deckungskapital (§ 225) ist nicht modelliert.
* § 218, OGH **RS0003326** (`ECLI:AT:OGH0002:1983:RS0003326`, 3Ob173/83; 1983-12-21): »Es handelt sich um eine Fortwirkung der Meistbotsverteilung.« Einordnung: Betrifft das Deckungskapital für ein Ausgedinge; nicht modelliert.
* § 218, OGH **RS0003334** (`ECLI:AT:OGH0002:1970:RS0003334`, 3Ob132/70; 1970-10-28): »§ 218 Abs 1 EO stellt gegenüber § 29 GBFG keine abweichende Regelung dar, sondern besagt nur, wie bei Gleichrangigkeit von Ansprüchen das Meistbot zu verteilen ist.« Einordnung: Deckt sich mit Abs 1 (Quelle): der Rang selbst ist Eingabe (Stufen der `Ordnung216`).
* § 218, OGH **RS0003332** (`ECLI:AT:OGH0002:1938:RS0003332`, 1Ob1011/37; 1938-01-18): »Ist mit einem Ausgedinge im gleichen Rang eine Kaufschillingsrestforderung einverleibt, so ist bei der Anwendung des § 218 Abs 1 EO das Deckungskapital (§ 226 EO) mit dem Forderungsbetrag zu vergleichen.« Einordnung: Deckt sich mit `verteilung216` (der Gesamtbetrag eines Ausgedinges ist sein Deckungskapital, Eingabe); § 226 ist nicht modelliert.

## Spannungen

### Meistbotszinsen außerhalb der allgemeinen Verteilungsmasse
**Art:** Einschränkung

**Wortlaut:** § 215 Z 1 EO (`NOR40233745`): „das Meistbot oder Überbot, die zur Erhöhung des Meistbots gegebenen Beträge (§ 197) und die Zinsen hievon, soweit letztere nicht nach den Vorschriften dieses Gesetzes dem Ersteher zufallen;“

**Rechtsprechung:** OGH RS0102902, 4Ob518/96, 1996-02-26: »Die Meistbotszinsen fallen - ebenso wie die Fruktifikatszinsen - nicht in die allgemeine Verteilungsmasse, sondern bilden einen allen Berechtigten, deren Forderungen auf das Meistbot gewiesen und nicht vom Ersteher übernommen werden, gemeinsamen Befriedigungsfonds« Ebenso OGH RS0003279.

**Modell:** `bestandteilNach215` gibt für die Zinsen nach dem Wortlaut `besteht` (fallen sie dem Ersteher zu: ‚nicht geregelt‘), nach der Rechtsprechung `ausgeschlossen`; beide zusammen `offen`, `masse215` rechnet sie daher nur in die Obergrenze (`masse215_beispiel`). Zinsen, die dem Ersteher zufallen, gehören in keiner Sicht dazu (‚nicht geregelt‘, `ausgeschlossen`); `moeglich215` lässt sie auch aus der Obergrenze (`masse215_obergrenze`). Ob die Rechtsprechung auch die Zinsen nach § 201 Abs 3 erfasst, sagen die Rechtssätze nicht; sie folgen `Lasten200.masse201`.

### Höchstbetragshypothek: ältere Zinsen im Rang des Kapitals
**Art:** Ergänzung

**Wortlaut:** § 216 Abs 2 Satz 1 EO (`NOR40237098`): „… und die nicht länger als drei Jahre vor dem Tag der Erteilung des Zuschlages rückständigen, aus einem Vertrag oder aus dem Gesetz gebührenden Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen genießen gleiche Priorität mit dem Kapital oder Bezugsrecht.“ § 217 Abs 1 Z 2 EO (`NOR40237099`): „nach diesen die länger als drei Jahre rückständigen … Zinsen …, insoweit denselben ein Pfandrecht zukommt, nach der Priorität der Kapitalbeträge oder Bezugsrechte.“

**Rechtsprechung:** OGH RS0003456, 3Ob100/74, zuletzt 5Ob10/09w, 2009-03-24: »Bei einer Höchstbetragshypothek genießen die nicht länger als 3 Jahre rückständigen Zinsen und die länger als 3 Jahre rückständigen Zinsen den gleichen Rang.«

**Modell:** `prioritaetNach216` gibt älteren Zinsen einer Höchstbetragshypothek nach der Rechtsprechung die Priorität des Kapitals (`besteht`), `zinsenNach217` schließt § 217 Abs 1 Z 2 für sie aus; nach dem Wortlaut gilt die Dreijahresgrenze (`prioritaet216_wortlaut_und_rechtsprechung`).

### Keine Berichtigung verjährter Zinsen nach § 217
**Art:** Einschränkung

**Wortlaut:** § 217 Abs 1 Z 2 EO (`NOR40237099`): „nach diesen die länger als drei Jahre rückständigen, aus einem Vertrag oder aus dem Gesetz gebührenden Zinsen, Renten, Unterhaltsgelder und sonstigen wiederkehrenden Leistungen, insoweit denselben ein Pfandrecht zukommt, nach der Priorität der Kapitalbeträge oder Bezugsrechte.“

**Rechtsprechung:** OGH RS0003297, 3Ob22/66, zuletzt 1Ob142/16p, 2016-11-23: »Die Bestimmung des § 217 Abs 1 Z 2 EO bezieht sich nicht auf verjährte Zinsen.«

**Modell:** `zinsenNach217` gibt für verjährte Zinsen (Wertung) nach der Rechtsprechung `ausgeschlossen`, nach dem Wortlaut die Rechnung des Satzes (`prioritaet216_wortlaut_und_rechtsprechung`).

### Andere Aufteilung gleichrangiger Forderungen desselben Berechtigten
**Art:** Ergänzung

**Wortlaut:** § 218 Abs 1 EO (`NOR40237163`): „Bei Unzulänglichkeit der Verteilungsmasse sind die eine gleiche Rangordnung genießenden Ansprüche samt Nebengebühren nach Verhältnis ihrer Gesamtbeträge zu berichtigen.“

**Rechtsprechung:** OGH RS0132812, 3Ob49/19f, 2019-09-11: »Ein Berechtigter mehrerer Forderungen, denen der gleiche Rang zukommt, kann die Berücksichtigung der einzelnen Forderungen in einem anderen als dem anteiligen Verhältnis, aber auch die Berichtigung nur einer Forderung begehren.« Ebenso OGH RS0003336; anders noch OGH RS0003270 (»Dies gilt auch für verschiedene Ansprüche desselben Gläubigers«), dort mit dem Vorbehalt eines Einverständnisses nach § 214 Abs 2.

**Modell:** `aufteilungNach218` gibt dem Berechtigten nach der Rechtsprechung die Befugnis (`besteht`), nach dem Wortlaut ‚nicht geregelt‘; die Rechnung `verteilung216` bleibt die verhältnismäßige (`aufteilung218_wortlaut_und_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gleicher Rang innerhalb der Z 2 und des § 217 Abs 1 Z 1:** Der Text ordnet die Abgaben untereinander nicht; das Modell setzt sie je in eine Stufe (wie `Verteilung122.rangstufen126` für § 124 Z 2), die nach § 218 Abs 1 verhältnismäßig geteilt wird.
* **‚vor dem Tag der Erteilung des Zuschlages‘ (§ 216 Abs 1 Z 2 und 3, Abs 2):** Was am Tag des Zuschlags oder danach fällig wird, ist kein Rückstand (`rueckstand216`; ab diesem Tag trägt der Ersteher die Abgaben, § 207 Abs 1 Satz 4). Die Jahre gezählt mit `Verwalter79.innerhalb80b`, genau am Jahrestag `offen`; keine Verschiebung an freien Tagen (keine Frist für eine Handlung).
* **Vorrecht in Z 2 und Pfandrecht in § 217 Abs 1 Z 1:** Z 2 verlangt ‚ein gesetzliches Pfand- oder Vorzugsrecht‘, § 217 Abs 1 Z 1 nur ‚ein gesetzliches Pfandrecht‘; eine ältere Abgabe mit bloßem Vorzugsrecht gelangt nach keinem der beiden Sätze zum Zug (`abgabe216_grenze`).
* **Rundung bei der verhältnismäßigen Teilung (§ 218 Abs 1):** Lesart `Verteilung122.Rundung125` wie bei § 125; den Rahmen beweist `Verteilung122.rundung125_grenze`.
* **Stelle der verspäteten Abgaben (§ 216 Abs 1 Z 2 Satz 2):** ‚erst nach voller Befriedigung des betreibenden Gläubigers‘: unmittelbar nach seiner Stufe in Z 4, vor den späteren Pfandrechten (`stufen216`). Bei mehreren betreibenden Gläubigern ist die Stelle Eingabe.
* **§ 216a ohne Rechnung des Rangs:** Das Modul entscheidet nur, ob das vortretende Recht an seiner ursprünglichen Stelle zu berücksichtigen ist (`stelle216a`); die Stufe selbst ist Eingabe der `Ordnung216`.

## Befunde

Das Modul `Rang215` bildet §§ 215 bis 218 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Zuweisung höchstens Anspruch, Summe höchstens Masse (`verteilung216_hoechstens`):** Für alle Rundungen, Massen und Ordnungen übersteigen Zuweisungen und Rest zusammen nie die Verteilungsmasse, und kein Anspruch erhält mehr als seinen Gesamtbetrag samt Nebengebühren. Reicht die Masse für alle, wird sie genau aufgeteilt (`verteilung216_genau`).
* **Nebengebühren vor dem Kapital (`aufteilung216_grenzen`):** Für alle Ansprüche und Zuweisungen; deckt sich mit OGH RS0003228.
* **§ 218 Abs 1 gleich lautend mit § 125 Abs 2 Satz 1, § 217 Abs 2 mit § 126 Satz 2:** Die Rechnung läuft über `Verteilung122.stufen124`, `Verteilung122.tilgungNach125` und `Verteilung122.rest126`; die Grenze je Anspruch liefert `Verteilung122.stufen124_je` (mit EO Paket 11 dorthin verschoben).
* **§ 215 Z 1 mit §§ 197 und 198 (`erhoehung215_wie_197`, `erhoehung215_feiertag`):** Für alle Eingaben gehört ein Erhöhungsbetrag genau mit dem Ausgang von `Ueberbot195.entkraeftung197` zur Masse, unter dem höchsten Überbot nicht nach Z 1; gehört er dazu, weist `Ueberbot195.zulassung198` sämtliche Überbote zurück. Mitteilung am 5. 12. 2026, Erhöhung am Feiertag 8. 12. oder am 9. 12.: Teil der Masse, am 10. 12. nicht.
* **Kein gemeinsamer Betrag mit `Protokoll193`:** § 193 Abs 2 verteilt die Erträgnisse der Zwangsverwaltung vor dem Zuschlag nach §§ 122 bis 128, nicht aus der Verteilungsmasse; § 215 Z 2 nennt nur die einstweilige Verwaltung (§ 191 Z 4, `Verwaltung188.verwendung191`).
* **Obergrenze nur aus möglichen Beträgen (`masse215_obergrenze`, `masse215_rahmen`):** Für alle Eingaben ändert ein Betrag, der in keiner Sicht zur Masse gehört oder dort `offen` ist, weder Unter- noch Obergrenze; die Untergrenze ist nie größer als die Obergrenze.
* **§ 215 Z 3 mit § 206 (`vadium215_grenzen`):** Für alle Beträge fällt nie mehr als die Haftung in die Masse; der Rest ist nach § 206 Abs 2 Satz 3 hereinzubringen.
* **§ 216 Abs 1 Z 1 mit § 120 (`auslage216_wie_120`):** Für alle Auslagen und Tage berichtigt der Zwangsverwalter, was in die erste Stufe gehört, nach § 120 unmittelbar.
* **§ 216 Abs 1 Z 2, § 217 Abs 1 Z 1 (`abgabe216_grenze`, `abgabe216_getrennt`):** Zuschlag am Feiertag 8. 12. 2026, Jahrestag 8. 12. 2023 `offen`; für alle Eingaben gehört keine Abgabe sicher an zwei Stellen. Ebenso für Zinsen (`prioritaet216_nie_217`).
* **§ 218 Abs 2 mit § 125 (`rang218_wie_125`):** Für alle Eingaben derselbe Zeitpunkt nach § 104 wie bei einem betreibenden Gläubiger ohne früheres Pfandrecht.
* **Mit § 200 (`verteilung216_beispiel`):** Die Deckung einer Dienstbarkeit aus der Verteilung bestimmt den Betrag der Übernahme in Anrechnung (`Lasten200.inAnrechnung200`).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Rechtsfolge = `besteht`; ‚kann … begehren‘ = Befugnis (`besteht`); Schweigen des Textes = ‚nicht geregelt‘. ‚soweit letztere nicht … dem Ersteher zufallen‘ ohne ‚nur‘: ‚nicht geregelt‘.
* Beträge in Cent. Verwaltung zugunsten der Gewiesenen, Anmeldung, Höchstbetragshypothek, relative Vorrangseinräumung, Anordnung der Zwangsverwaltung vor der Einleitung und derselbe Berechtigte sind Tatsachen; Pfandrecht, Vorzugsrecht, Erhaltung, Verjährung und verschiedene Natur sind Wertungen.
* Die Rangordnung der bücherlichen Eintragungen (Stufen der Z 4 und des § 217 Abs 1 Z 2) ist Eingabe; die Stelle des betreibenden Gläubigers ist eine Stelle in Z 4.
* Tage als `KalenderTag`; Zählung der Jahre ab dem Tag des Zuschlags mit `Verwalter79.innerhalb80b`.
* Unmögliche Eingaben ergeben `none`: die Stelle des betreibenden Gläubigers außerhalb der Z 4 (`stufen216_unmoeglich`), kein Zeitpunkt nach § 104 (`rang218`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Rang215`. Erster Lauf: 94 Mutanten, 85 gültig, 73 getötet, 12 überlebt, 9 ungültig (Typfehler im Mutanten). Danach neue Fälle in `masse215_beispiel` (Zinsen nach dem Wortlaut je Fall) und `prioritaet216_wortlaut_und_rechtsprechung` (Fälligkeit am Tag des Zuschlags, Verjährung offen ohne Grund). Zweiter, voller Lauf: 94 Mutanten, 85 gültig, 76 getötet, 9 überlebt, 9 ungültig. Die neun Überlebenden sind gleichwertig:

* `bestandteil215`, `prioritaet216` und `aufteilung218` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `abgabe216` (dreimal) und `zinsenNach217` mit vertauschten Argumenten von `Wertung.und`: symmetrisch.
* `zinsen217` mit verneinter Höchstbetragshypothek und `aufteilung218` mit verneintem Berechtigten, je in der Wortlaut-Sicht: der Wortlaut liest sie nicht.

Nachlauf nach dem Review (Obergrenze über `moeglich215`), nur `--def moeglich215 --def masse215`: 5 Mutanten, 3 gültig, 1 getötet, 2 überlebt, 2 ungültig. Die zwei Überlebenden (`&&` statt `||` in `moeglich215`) sind gleichwertig: die Sichten weichen nur bei den Zinsen ab, wo die Rechtsprechung nie `besteht` oder `offen` gibt. Für `masse215` ohne gültigen Werkzeug-Mutanten drei Handmutanten (alte Obergrenze über `bestandteil215`, Untergrenze über `moeglich215`, Obergrenze nur nach dem Wortlaut): alle getötet.

Nachlauf mit den Zinsen ohne Pfandrecht (`GBG.Nebenrang`), nur `--def prioritaetNach216`: 11 Mutanten, alle gültig und getötet.

Nachlauf mit EO Paket 11 (Anbindung an § 197), nur `--def bestandteilNach215`: 1 Mutant, 1 gültig, 1 getötet; drei Handmutanten des neuen Zweigs (Erhöhung immer Teil der Masse, `offen` als `besteht`, ‚nicht geregelt‘ als `ausgeschlossen`) getötet.

Ohne gültigen Werkzeug-Mutanten war `verteilung216`; Handmutanten (je eigene Datei unter `~/scratch/eo/tmp-B/`): Masse minus ein Cent, Rest null, Rest aus Masse plus ein Cent, Kapital statt Gesamtbetrag: alle vier getötet. Die Hilfssätze `Verteilung122.null124_je`, `Verteilung122.stufen124_je` und die Sätze `verteilung216_hoechstens`, `verteilung216_genau` gelten für alle Eingaben und brechen bei keinem Mutanten der Definitionen dieses Moduls.

## Nicht modelliert

Alle Stellen der §§ 215 bis 218 sind mit `@key` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 215, 216, 216a, 217, 218 EO, OGH RS0102902, RS0003456, RS0003297, RS0132812, RS0003228 | `verteilung216_hoechstens`, `verteilung216_genau`, `aufteilung216_grenzen`, `masse215_beispiel`, `abgabe216_grenze`, `abgabe216_getrennt`, `prioritaet216_wortlaut_und_rechtsprechung`, `verteilung216_beispiel`, `rang218_wie_125`, `erhoehung215_wie_197`

namespace AustrianLawLean.EO.Rang215

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97)
open AustrianLawLean.EO.Ertraege113 (Auslage120 Posten120)
open AustrianLawLean.EO.Verteilung122 (Rundung125 stufen124 rest126 tilgungNach125)
open AustrianLawLean.EO.Verwaltung188 (Wegfall192)

/-! ## Verteilungsmasse (§ 215) -/

/-- Ein Betrag, der in die Verteilungsmasse fallen kann (§ 215 Z 1 bis 4). -/
inductive Quelle215 where
  /-- Z 1: das Meistbot oder Überbot. -/
  | meistbot
  /-- Z 1: die zur Erhöhung des Meistbots gegebenen Beträge (§ 197); das Feld ist der Ausgang des § 197 Satz 2, ob der Ersteher mit der Erhöhung die Überbote entkräftet (`Ueberbot195.entkraeftung197`). -/
  | erhoehung (entkraeftet : Ausgang)
  /-- Z 1: die Zinsen des Meistbots, des Überbots und der Erhöhungsbeträge; das Feld sagt, ob sie nach einer Vorschrift der EO dem Ersteher zufallen. -/
  | zinsen (demErsteher : Bool)
  /-- Z 1 und Z 4: ein Betrag nach § 201 Abs 3 Satz 2 oder § 202 Abs 1 Satz 2 (`Lasten200.Betrag201`). -/
  | nach201 (b : Lasten200.Betrag201)
  /-- Z 2: die gerichtlich erlegten Erträgnisse einer einstweiligen Verwaltung (§ 191 Z 4); die Felder sind der Tag des Erlags des ganzen Meistbots und der Wegfall des Zuschlags mit Tag, wie in `Verwaltung188.verwendung191`. -/
  | ertraegnisse (vollErlegt : Option KalenderTag) (wegfall : Option (Wegfall192 × KalenderTag))
  /-- Z 3: das Vadium und die erlegten Meistbotsraten des säumigen Erstehers (der Teil, der nach § 206 Abs 1 haftet, `vadium215`). -/
  | saeumig
  /-- Z 3: die vom Ersteher geleisteten sonstigen Ersätze samt Zinsen (§ 206). -/
  | ersatz206
  /-- Z 4: die vom Ersteher nach § 208 geleisteten Rückerstattungen. -/
  | rueckerstattung208
  /-- Z 4: ein übriger Betrag; das Feld ist der Ausgang der Vorschrift, nach der er in die Verteilungsmasse fließen kann. -/
  | uebrige (nachVorschrift : Ausgang)
  deriving DecidableEq, Repr

/-- **§ 215 (je Sicht):** Gehört der Betrag zur Verteilungsmasse? Z 1 bis 4 zählen auf, was die Verteilungsmasse ‚bilden‘ (`besteht`). Die Zinsen nach dem **Wortlaut** (Z 1), ‚soweit letztere nicht … dem Ersteher zufallen‘ (dann sagt Z 1 nichts); nach der **Rechtsprechung** fallen die Meistbotszinsen nicht in die allgemeine Verteilungsmasse, sondern bilden einen eigenen Befriedigungsfonds (OGH RS0102902, RS0003279: `ausgeschlossen`). Die Beträge des § 201 Abs 3 Satz 2 und des § 202 Abs 1 Satz 2 über `Lasten200.masse201`, die Erträgnisse der einstweiligen Verwaltung über `Verwaltung188.verwendung191` (‚(§ 191 Z 4)‘), die Erhöhungsbeträge nach dem Ausgang des § 197 Satz 2 (‚(§ 197)‘: nur eine Erhöhung, die die Überbote entkräftet, ist eine Erhöhung nach § 197; `Ueberbot195.entkraeftung197`), übrige Beträge nach dem Ausgang ihrer Vorschrift.
    * @key p215/t1/satz1
    * @key p215/z1
    * @key p215/z2
    * @key p215/z3
    * @key p215/z4 -/
def bestandteilNach215 (s : Sicht5b) : Quelle215 → Ausgang
  | .zinsen d =>
    match s with
    | .wortlaut => if d then .nichtGeregelt else .besteht
    | .rechtsprechung => .ausgeschlossen
  | .nach201 b => Lasten200.masse201 b
  | .ertraegnisse e w => Verwaltung188.verwendung191 e w .verteilungsmasse
  | .erhoehung a => a
  | .uebrige a => a
  | _ => .besteht

/-- **§ 215 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p215/t1/satz1 -/
def bestandteil215 (q : Quelle215) : Ausgang :=
  beide5b (bestandteilNach215 .wortlaut q) (bestandteilNach215 .rechtsprechung q)

/-- **§ 215 (Rahmen):** Kann der Betrag zur Verteilungsmasse gehören? Ja, wenn er nach mindestens einer Sicht (`bestandteilNach215`) dazugehört oder es dort `offen` ist. Gehört er in keiner Sicht dazu (etwa Zinsen, die dem Ersteher zufallen: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`), nein, auch wenn die Sichten verschieden lauten.
    * @key p215/t1/satz1 -/
def moeglich215 (q : Quelle215) : Bool :=
  bestandteilNach215 .wortlaut q = .besteht || bestandteilNach215 .wortlaut q = .offen ||
    bestandteilNach215 .rechtsprechung q = .besteht || bestandteilNach215 .rechtsprechung q = .offen

/-- **§ 215 (Rahmen):** Wie groß ist die Verteilungsmasse (Cent) aus den Beträgen? Untergrenze: die Summe der Beträge, die nach `bestandteil215` (beide Sichten) zur Masse gehören; Obergrenze: die Summe der Beträge, die nach `moeglich215` dazugehören können.
    * @key p215/t1/satz1 -/
def masse215 (posten : List (Quelle215 × Nat)) : Nat × Nat :=
  ((posten.filter fun p => bestandteil215 p.1 = .besteht).map Prod.snd |>.sum,
   (posten.filter fun p => moeglich215 p.1).map Prod.snd |>.sum)

/-- **§ 215 Z 3 mit § 206 Abs 1:** Welcher Teil (Cent) des Vadiums und der erlegten Meistbotsraten des säumigen Erstehers fällt in die Verteilungsmasse? ‚soweit sie nach den Vorschriften dieses Gesetzes in die Verteilungsmasse fallen‘: soweit sie nach § 206 Abs 1 für Ausfall, Kosten und entgangene Zinsen haften (`Wiederversteigerung205.deckung206`, erster Teil).
    * @key p215/z3 -/
def vadium215 (haftung vadium erlegt : Nat) : Nat :=
  (Wiederversteigerung205.deckung206 haftung vadium erlegt).1

/-! ## Rangordnung (§§ 216 bis 218) -/

/-- **§ 216 Abs 1 Z 2 und 3 (Zeitraum):** Ist der Anspruch ‚aus den letzten‘ Jahren (Zahl der Jahre ist Eingabe) ‚vor dem Tag der Erteilung des Zuschlages rückständig‘? Fällig am Tag des Zuschlags oder später: `nein` (kein Rückstand vor dem Tag). Sonst gezählt mit `Verwalter79.innerhalb80b` (Jahrestag; genau am Jahrestag `offen`).
    * Keine eigene Stelle; Baustein für `abgabe216`, `weg216` und `prioritaetNach216`. -/
def rueckstand216 (jahre : Nat) (faellig zuschlag : KalenderTag) : Wertung :=
  if zuschlag.val.toTag ≤ faellig.val.toTag then .nein else Verwalter79.innerhalb80b jahre faellig zuschlag

/-- **§ 217 Abs 1 Z 1 und 2 (Zeitraum):** Ist der Anspruch ‚länger als‘ die Zahl der Jahre ‚rückständig‘ (gemessen am Tag der Erteilung des Zuschlags wie § 216)? Verneinung von `Verwalter79.innerhalb80b` (genau am Jahrestag `offen`; fällig ab dem Zuschlag: `nein`).
    * Keine eigene Stelle; Baustein für `abgabe216` und `zinsenNach217`. -/
def aelter217 (jahre : Nat) (faellig zuschlag : KalenderTag) : Wertung :=
  Wertung.nicht (Verwalter79.innerhalb80b jahre faellig zuschlag)

/-- **§ 216 Abs 1 Z 1:** Gehört die Auslage in die erste Rangstufe? ‚falls während des Versteigerungsverfahrens zu Gunsten der auf das Meistbot gewiesenen Personen eine Verwaltung stattgefunden hat‘ (Tatsache), ‚die im § 120 Abs. 2 Z 4 bezeichneten Auslagen und Vorschüsse‘: die Kosten der Verwaltung (`ja`) und die Erhaltung oder notwendige Verbesserung nach ihrer Wertung (`Ertraege113.Auslage120`); andere Auslagen oder ohne Verwaltung `nein`.
    * @key p216/abs1/satz1
    * @key p216/abs1/z1 -/
def auslage216 (verwaltung : Bool) (a : Auslage120) : Wertung :=
  if !verwaltung then .nein
  else match a with
    | .kosten => .ja
    | .erhaltung w => w
    | _ => .nein

/-- Wohin eine von der Liegenschaft zu entrichtende Steuer oder öffentliche Abgabe gelangen kann (§ 216 Abs 1 Z 2, § 217 Abs 1 Z 1). -/
inductive Stelle216 where
  /-- § 216 Abs 1 Z 2 Satz 1, zweite Rangstufe. -/
  | z2
  /-- § 216 Abs 1 Z 2 Satz 2: erst nach voller Befriedigung des betreibenden Gläubigers. -/
  | z2spaet
  /-- § 217 Abs 1 Z 1: nach allen Ansprüchen des § 216. -/
  | z217
  deriving DecidableEq, Repr

/-- Wann die Abgabe angemeldet wurde (§ 216 Abs 1 Z 2 Satz 2). -/
inductive Anmeldung216 where
  /-- Vor dem Versteigerungstermin. -/
  | vorTermin
  /-- Im Versteigerungstermin vor Beginn der Versteigerung. -/
  | imTerminVorBeginn
  /-- Im Versteigerungstermin nach Beginn der Versteigerung oder später. -/
  | spaeter
  /-- Nicht angemeldet. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 216 Abs 1 Z 2, § 217 Abs 1 Z 1:** Gehört die Steuer oder Abgabe (fällig am Tag, Zuschlag am Tag) an die Stelle? Z 2 Satz 1: ‚aus den letzten drei Jahren vor dem Tag der Erteilung des Zuschlages rückständig‘ (`rueckstand216`) und mit ‚gesetzlichem Pfand- oder Vorzugsrecht‘ (je eine Wertung); Satz 2: ‚wenn sie nicht spätestens im Versteigerungstermin vor Beginn der Versteigerung angemeldet wurden‘, ‚erst nach voller Befriedigung des betreibenden Gläubigers‘ (`Stelle216.z2spaet`). § 217 Abs 1 Z 1: ‚länger als drei Jahre rückständig‘ (`aelter217`) mit ‚gesetzlichem Pfandrecht‘ (ein Vorzugsrecht allein genügt dort nicht). Die Zuschläge stehen in gleicher Rangordnung mit ihrer Grundlage (Eingabe des Fälligkeitstags der Grundlage).
    * @key p216/abs1/z2/satz1
    * @key p216/abs1/z2/satz2
    * @key p217/abs1/satz1
    * @key p217/abs1/z1 -/
def abgabe216 (st : Stelle216) (faellig zuschlag : KalenderTag) (pfandrecht vorzugsrecht : Wertung) (a : Anmeldung216) : Wertung :=
  let rechtzeitig : Bool := a = .vorTermin || a = .imTerminVorBeginn
  match st with
  | .z2 => Wertung.und (rueckstand216 3 faellig zuschlag) (Wertung.und (Wertung.oder pfandrecht vorzugsrecht) (Wertung.ofBool rechtzeitig))
  | .z2spaet => Wertung.und (rueckstand216 3 faellig zuschlag) (Wertung.und (Wertung.oder pfandrecht vorzugsrecht) (Wertung.ofBool !rechtzeitig))
  | .z217 => Wertung.und (aelter217 3 faellig zuschlag) pfandrecht

/-- **§ 216 Abs 1 Z 3:** Gehört die Forderung nach § 27 WEG 2002 (fällig am Tag) in die dritte Rangstufe? ‚aus den letzten fünf Jahren vor dem Tag der Erteilung des Zuschlages rückständig‘ (`rueckstand216` mit fünf Jahren). Die Ansprüche mehrerer Miteigentümer stehen in einer Stufe (‚den gleichen Rang‘).
    * @key p216/abs1/z3 -/
def weg216 (faellig zuschlag : KalenderTag) : Wertung :=
  rueckstand216 5 faellig zuschlag

/-- Welche wiederkehrende Leistung (§ 216 Abs 2 Satz 1). -/
inductive Leistungsart216 where
  /-- Zinsen: aus Gesetz oder Vertrag (`GBG.Nebenrang.Zinsgrund`), mit der Angabe, ob der Zinsfuß eingetragen ist. -/
  | zinsen (grund : GBG.Nebenrang.Zinsgrund) (zinsfussEingetragen : Bool)
  /-- Renten, Unterhaltsgelder und andere wiederkehrende Zahlungen. -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Nebengebühr nach § 216 Abs 2. -/
inductive Neben216 where
  /-- Prozess- und Exekutionskosten; die Felder sagen, ob sie gerichtlich bestimmt und durch die Geltendmachung eines Anspruchs der Z 2 bis 4 entstanden sind. -/
  | kosten (bestimmt geltendmachung : Bool)
  /-- Zinsen, Renten, Unterhaltsgelder oder sonstige wiederkehrende Leistung aus Vertrag oder Gesetz, fällig am Tag; das zweite Feld sagt, ob das Kapital durch eine Höchstbetragshypothek gesichert ist, das dritte, ob es Zinsen sind (mit Grund und Eintragung des Zinsfußes). -/
  | leistung (faellig : KalenderTag) (hoechstbetrag : Bool) (art : Leistungsart216)
  /-- Ein Anspruch aus einem Vertrag für den Fall der vorzeitigen Rückzahlung einer bücherlich sichergestellten Forderung. -/
  | vorzeitig
  deriving DecidableEq, Repr

/-- **§ 216 Abs 2 Satz 1 und 2 (je Sicht):** Genießt die Nebengebühr gleiche Priorität mit dem Kapital oder Bezugsrecht (Zuschlag am Tag)? Gerichtlich bestimmte Kosten der Geltendmachung eines Anspruchs der Z 2 bis 4 und Ansprüche wegen vorzeitiger Rückzahlung: `besteht`. Wiederkehrende Leistungen nach dem **Wortlaut**, wenn sie ‚nicht länger als drei Jahre vor dem Tag der Erteilung des Zuschlages rückständig‘ sind (`rueckstand216`). Nach der **Rechtsprechung** haben bei einer Höchstbetragshypothek auch die älteren Zinsen den gleichen Rang (OGH RS0003456: `besteht` für jede vor dem Zuschlag fällige Leistung). Vertragliche Zinsen ohne eingetragenen Zinsfuß und ohne Höchstbetragshypothek haben kein Pfandrecht (§ 14 Abs 1 GBG, OGH RS0060602) und darum nicht diesen Rang (`GBG.Nebenrang.zinsPfandrechtBegruendet`): `ausgeschlossen`. Sonst sagt Abs 2 nichts.
    * @key p216/abs2/satz1
    * @key p216/abs2/satz2 -/
def prioritaetNach216 (s : Sicht5b) (zuschlag : KalenderTag) : Neben216 → Ausgang
  | .kosten b g => if b && g then .besteht else .nichtGeregelt
  | .vorzeitig => .besteht
  | .leistung f h art =>
    let pfand := match art with
      | .zinsen g e => GBG.Nebenrang.zinsPfandrechtBegruendet g e h
      | .andere => true
    if !pfand then .ausgeschlossen
    else if s = .rechtsprechung && h && f.val.toTag < zuschlag.val.toTag then .besteht
    else folgeWenn (rueckstand216 3 f zuschlag)

/-- **§ 216 Abs 2 Satz 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p216/abs2/satz1 -/
def prioritaet216 (zuschlag : KalenderTag) (n : Neben216) : Ausgang :=
  beide5b (prioritaetNach216 .wortlaut zuschlag n) (prioritaetNach216 .rechtsprechung zuschlag n)

/-- **§ 217 Abs 1 Z 2 (je Sicht):** Ist die wiederkehrende Leistung (fällig am Tag, Zuschlag am Tag) nach § 217 Abs 1 Z 2 zu berichtigen? Nach dem **Wortlaut**, wenn sie ‚länger als drei Jahre rückständig‘ ist (`aelter217`) und ihr ‚ein Pfandrecht zukommt‘ (Wertung). Nach der **Rechtsprechung** nicht für verjährte Zinsen (OGH RS0003297, Wertung) und nicht bei einer Höchstbetragshypothek, deren ältere Zinsen den Rang des Kapitals haben (OGH RS0003456): dann `ausgeschlossen`.
    * @key p217/abs1/z2 -/
def zinsenNach217 (s : Sicht5b) (faellig zuschlag : KalenderTag) (hoechstbetrag : Bool) (pfandrecht verjaehrt : Wertung) : Ausgang :=
  let grund := folgeWenn (Wertung.und (aelter217 3 faellig zuschlag) pfandrecht)
  match s with
  | .wortlaut => grund
  | .rechtsprechung =>
    if hoechstbetrag then .ausgeschlossen
    else match verjaehrt with
      | .ja => .ausgeschlossen
      | .offen => if grund = .nichtGeregelt then .nichtGeregelt else .offen
      | .nein => grund

/-- **§ 217 Abs 1 Z 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p217/abs1/z2 -/
def zinsen217 (faellig zuschlag : KalenderTag) (hoechstbetrag : Bool) (pfandrecht verjaehrt : Wertung) : Ausgang :=
  beide5b (zinsenNach217 .wortlaut faellig zuschlag hoechstbetrag pfandrecht verjaehrt)
    (zinsenNach217 .rechtsprechung faellig zuschlag hoechstbetrag pfandrecht verjaehrt)

/-- **§ 216a:** Ist das vortretende Recht bei der Meistbotsverteilung an seiner ursprünglichen Stelle zu berücksichtigen? Bei einer ‚nur relativ wirksamen Vorrangseinräumung im Sinne des § 30 Abs. 3 GBG‘ (Tatsache), wenn das zurücktretende Recht ‚nach seinem ursprünglichen Rang vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen ist‘ (der Ausgang von `Lasten200.ohneAnrechnung200`: `besteht` als `ja`, `offen` als `offen`, sonst `nein`) und ‚ein seiner Natur nach verschiedenes Recht vortritt‘ (Wertung): `besteht`; sonst sagt § 216a nichts.
    * @key p216a/t1 -/
def stelle216a (relativ : Bool) (zuruecktretendOhneAnrechnung : Ausgang) (verschieden : Wertung) : Ausgang :=
  let ohne : Wertung := match zuruecktretendOhneAnrechnung with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  if relativ then folgeWenn (Wertung.und ohne verschieden) else .nichtGeregelt

/-- **§ 218 Abs 2:** Mit welchem Rang gelangt die Forderung zum Zug, zu deren Hereinbringung ‚vor Einleitung des Versteigerungsverfahrens die Zwangsverwaltung der Liegenschaft angeordnet wurde‘ (Tatsache)? ‚in der gemäß § 104 dem Befriedigungsrecht des Gläubigers zukommenden Rangordnung‘: der Zeitpunkt nach `Wirkung102.zeitpunkt104` (Einleitung der Zwangsverwaltung, Protokoll, Bewilligung durch das Buchgericht, Antrag), ‚wenngleich dieser Gläubiger … weder pfandrechtlich sichergestellt, noch dem Versteigerungsverfahren beigetreten ist‘. Ohne Anordnung vor der Einleitung sagt Abs 2 nichts, ohne Zeitpunkt gibt es keinen Rang: `none`.
    * @key p218/abs2 -/
def rang218 (vorEinleitung : Bool) (e : Einleitung97) (protokoll : Option Nat) (buchgericht : Bool) (antrag : Nat) : Option Nat :=
  if vorEinleitung then Wirkung102.zeitpunkt104 e protokoll buchgericht antrag else none

/-- Ein Anspruch bei der Verteilung (§§ 216 bis 218), Beträge in Cent. -/
structure Anspruch216 where
  /-- Die Nebengebühren gleicher Priorität (§ 216 Abs 2 Satz 1 und 2, `prioritaet216`). -/
  neben : Nat
  /-- Das Kapital oder Bezugsrecht. -/
  kapital : Nat
  deriving DecidableEq, Repr

/-- Der Gesamtbetrag ‚samt Nebengebühren‘ (§ 218 Abs 1).
    * Keine eigene Stelle; Baustein für `verteilung216`. -/
def gesamt216 (a : Anspruch216) : Nat := a.neben + a.kapital

/-- Die Ansprüche nach ihrer Rangordnung (§§ 216, 217); jede Stufe ist eine Liste von Ansprüchen gleicher Rangordnung. -/
structure Ordnung216 where
  /-- § 216 Abs 1 Z 1 (`auslage216`). -/
  z1 : List Anspruch216
  /-- § 216 Abs 1 Z 2 Satz 1 (`abgabe216` mit `Stelle216.z2`). -/
  z2 : List Anspruch216
  /-- § 216 Abs 1 Z 3 (`weg216`). -/
  z3 : List Anspruch216
  /-- § 216 Abs 1 Z 4, Stufen nach der Rangordnung der bücherlichen Eintragungen (§ 218 Abs 2: `rang218`). -/
  z4 : List (List Anspruch216)
  /-- Die Stelle der Stufe des betreibenden Gläubigers in Z 4 (gezählt ab null). -/
  betreibender : Nat
  /-- § 216 Abs 1 Z 2 Satz 2 (`abgabe216` mit `Stelle216.z2spaet`). -/
  z2spaet : List Anspruch216
  /-- § 217 Abs 1 Z 1 (`abgabe216` mit `Stelle216.z217`). -/
  abgaben217 : List Anspruch216
  /-- § 217 Abs 1 Z 2, Stufen ‚nach der Priorität der Kapitalbeträge oder Bezugsrechte‘ (`zinsen217`). -/
  zinsen217 : List (List Anspruch216)
  deriving Repr

/-- **§ 216 Abs 1 Satz 1, Z 2 Satz 2, § 217 Abs 1 Satz 1 und Z 2:** In welcher Reihenfolge sind die Stufen zu berichtigen? Z 1, Z 2, Z 3, Z 4 bis einschließlich der Stufe des betreibenden Gläubigers, dann die verspätet angemeldeten Abgaben (‚erst nach voller Befriedigung des betreibenden Gläubigers‘), die übrigen Stufen der Z 4, dann § 217 Abs 1 Z 1 und ‚nach diesen‘ Z 2. Z 4 umfasst die pfandrechtlich sichergestellten Forderungen, die nicht pfandrechtlich sichergestellte Forderung des betreibenden Gläubigers, die Deckung der in Anrechnung zu übernehmenden Lasten und die Entschädigungsansprüche, ‚sämtliche nach der Rangordnung der bezüglichen bücherlichen Eintragungen‘ (die Stufen sind Eingabe). Liegt die Stelle des betreibenden Gläubigers außerhalb der Z 4: `none`.
    * @key p216/abs1/satz1
    * @key p216/abs1/z2/satz2
    * @key p216/abs1/z4
    * @key p217/abs1/satz1
    * @key p217/abs1/z2 -/
def stufen216 (o : Ordnung216) : Option (List (List Anspruch216)) :=
  if o.betreibender < o.z4.length then
    some ([o.z1, o.z2, o.z3] ++ o.z4.take (o.betreibender + 1) ++ [o.z2spaet] ++ o.z4.drop (o.betreibender + 1) ++
      [o.abgaben217] ++ o.zinsen217)
  else none

/-- **§§ 216 bis 218 (je Rundung):** Wie viel (Cent) erhält jeder Anspruch aus der Verteilungsmasse, und welcher Rest bleibt für den Verpflichteten? Die Stufen der Reihe nach (`stufen216`) mit ihren Gesamtbeträgen samt Nebengebühren über `Verteilung122.stufen124`: reicht der Rest für eine Stufe, wird sie ganz berichtigt; sonst sind die Ansprüche gleicher Rangordnung ‚nach Verhältnis ihrer Gesamtbeträge zu berichtigen‘ (§ 218 Abs 1, gleich lautend mit § 125 Abs 2 Satz 1: `Verteilung122.tilgungNach125`, Rundung als Lesart `Verteilung122.Rundung125`), und die späteren Stufen erhalten nichts (‚Sofern die Verteilungsmasse … nicht erschöpft ist‘). Der Rest: ‚Ein nach Berichtigung aller dieser Ansprüche erübrigender Rest der Verteilungsmasse ist dem Verpflichteten zuzuweisen‘, gleich lautend mit § 126 Satz 2 (`Verteilung122.rest126`). `none` wie `stufen216`.
    * @key p216/abs1/satz1
    * @key p217/abs1/satz1
    * @key p217/abs2
    * @key p218/abs1 -/
def verteilung216 (r : Rundung125) (masse : Nat) (o : Ordnung216) : Option (List (List Nat) × Nat) :=
  (stufen216 o).map fun st =>
    let g := st.map (·.map gesamt216)
    (stufen124 r masse g, rest126 masse g)

/-- **§ 216 Abs 2 Satz 3:** Wie teilt sich die Zuweisung (Cent) an einen Anspruch auf Nebengebühren und Kapital auf? ‚Bei Unzulänglichkeit der Verteilungsmasse sind diese Nebengebühren vor dem Kapital zu berichtigen‘: zuerst die Nebengebühren, höchstens bis zu ihrem Betrag, der Rest auf das Kapital, höchstens bis zu dessen Betrag.
    * @key p216/abs2/satz3 -/
def aufteilung216 (a : Anspruch216) (zuweisung : Nat) : Nat × Nat :=
  (min zuweisung a.neben, min (zuweisung - a.neben) a.kapital)

/-- **§ 218 Abs 1 (je Sicht):** Kann ein Berechtigter mehrerer Forderungen gleicher Rangordnung (Tatsache) eine andere als die verhältnismäßige Berichtigung seiner Forderungen verlangen? Der **Wortlaut** sagt dazu nichts (‚nach Verhältnis ihrer Gesamtbeträge‘ ohne Ausnahme; ein Einverständnis nach § 214 Abs 2 bleibt außerhalb). Nach der **Rechtsprechung** kann er die Berücksichtigung in einem anderen Verhältnis oder die Berichtigung nur einer Forderung begehren (OGH RS0132812, RS0003336: `besteht`). Mehrere Berechtigte: ‚nicht geregelt‘.
    * @key p218/abs1 -/
def aufteilungNach218 (s : Sicht5b) (desselbenBerechtigten : Bool) : Ausgang :=
  if desselbenBerechtigten && s = .rechtsprechung then .besteht else .nichtGeregelt

/-- **§ 218 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p218/abs1 -/
def aufteilung218 (desselbenBerechtigten : Bool) : Ausgang :=
  beide5b (aufteilungNach218 .wortlaut desselbenBerechtigten) (aufteilungNach218 .rechtsprechung desselbenBerechtigten)

/-! ## Sätze -/

/-- **§ 215 (für alle Beträge):** Die Untergrenze der Verteilungsmasse ist höchstens die Obergrenze. -/
theorem masse215_rahmen (l : List (Quelle215 × Nat)) : (masse215 l).1 ≤ (masse215 l).2 := by
  have hm : ∀ q, bestandteil215 q = .besteht → moeglich215 q = true := by
    intro q h
    unfold bestandteil215 beide5b at h
    split at h
    · simp [moeglich215, h]
    · cases h
  induction l with
  | nil => simp [masse215]
  | cons p l ih =>
    simp only [masse215, List.filter_cons] at ih ⊢
    by_cases h1 : bestandteil215 p.1 = .besteht
    · simp [h1, hm _ h1]; omega
    · by_cases h2 : moeglich215 p.1 = true
      · simp [h1, h2]; omega
      · simp [h1, h2]; exact ih

/-- **§ 215 (Rahmen, für alle Eingaben):** Ein Betrag, der in keiner Sicht zur Masse gehört oder dort `offen` ist, ändert weder die Untergrenze noch die Obergrenze. -/
theorem masse215_obergrenze (l : List (Quelle215 × Nat)) (q : Quelle215) (n : Nat)
    (h : ∀ s, bestandteilNach215 s q ≠ .besteht ∧ bestandteilNach215 s q ≠ .offen) :
    masse215 ((q, n) :: l) = masse215 l := by
  have hw := h .wortlaut
  have hr := h .rechtsprechung
  have h1 : bestandteil215 q ≠ .besteht := by
    unfold bestandteil215 beide5b
    split
    · exact hw.1
    · intro h'; cases h'
  have h2 : moeglich215 q = false := by simp [moeglich215, hw.1, hw.2, hr.1, hr.2]
  simp [masse215, h1, h2]

/-- **§ 215, Beispiel:** Meistbot 300 000 Euro, Meistbotszinsen 1 500 Euro, Erträgnisse der einstweiligen Verwaltung 4 000 Euro (Zuschlag nach Wiederversteigerung am 1. 2. 2027 weggefallen, Meistbot nie ganz erlegt), Zinsen nach § 201 Abs 3 von 600 Euro, Vadium des säumigen Erstehers 30 000 Euro bei einem Ausfall von 20 000 Euro (`vadium215`: 20 000 Euro), Rückerstattung nach § 208 von 3 300 Euro. Die Meistbotszinsen gehören nach dem Wortlaut zur Masse, nach der Rechtsprechung nicht (`offen`): Masse zwischen 327 900 und 329 400 Euro. Fallen sie dem Ersteher zu, gehören sie in keiner Sicht dazu (Wortlaut ‚nicht geregelt‘, Rechtsprechung ausgeschlossen) und zählen auch nicht in die Obergrenze. -/
theorem masse215_beispiel :
    vadium215 2000000 3000000 0 = 2000000 ∧
    bestandteil215 (.zinsen false) = .offen ∧
    bestandteilNach215 .wortlaut (.zinsen false) = .besteht ∧
    bestandteilNach215 .wortlaut (.zinsen true) = .nichtGeregelt ∧
    bestandteil215 (.zinsen true) = .offen ∧ moeglich215 (.zinsen true) = false ∧
    masse215 [(.meistbot, 30000000), (.zinsen true, 150000)] = (30000000, 30000000) ∧
    bestandteil215 (.ertraegnisse none (some (.wiederversteigerung, kt 2027 2 1))) = .besteht ∧
    bestandteil215 (.ertraegnisse none none) = .nichtGeregelt ∧
    bestandteil215 (.nach201 .anderer) = .nichtGeregelt ∧
    masse215 [(.meistbot, 30000000), (.zinsen false, 150000),
      (.ertraegnisse none (some (.wiederversteigerung, kt 2027 2 1)), 400000), (.nach201 .zinsenAbs3, 60000),
      (.saeumig, vadium215 2000000 3000000 0), (.rueckerstattung208, 330000), (.uebrige .nichtGeregelt, 100)] =
      (32790000, 32940000) := by
  decide +kernel

/-- **§ 215 Z 1 mit § 197 und § 198 Abs 1 (für alle Eingaben):** Ein Erhöhungsbetrag gehört genau mit dem Ausgang des § 197 Satz 2 zur Verteilungsmasse (`Ueberbot195.entkraeftung197`); eine Erhöhung unter dem höchsten Überbot gehört nicht nach Z 1 dazu (‚nicht geregelt‘). Gehört er dazu, sind sämtliche Überbote zurückzuweisen (`Ueberbot195.zulassung198`). -/
theorem erhoehung215_wie_197 (k : Fristkalender) (m : Option Ueberbot195.Mitteilung197) (t : KalenderTag) (b h : Nat)
    (u : Ueberbot195.Ueberbot198) (andere : List Ueberbot195.Ueberbot198) :
    bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 k m t b h)) = Ueberbot195.entkraeftung197 k m t b h ∧
    (b < h → bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 k m t b h)) = .nichtGeregelt) ∧
    (bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 k m t b h)) = .besteht →
      Ueberbot195.zulassung198 (decide (bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 k m t b h)) = .besteht)) u andere
        = .ausgeschlossen) := by
  have e : ∀ a : Ausgang, bestandteil215 (.erhoehung a) = a := by intro a; cases a <;> rfl
  refine ⟨e _, fun hb => ?_, fun hz => ?_⟩
  · rw [e]
    simp [Ueberbot195.entkraeftung197, Ueberbot195.entkraeftungNach197, hb, beide5b]
  · simp [hz, Ueberbot195.zulassung198]

/-- **§ 215 Z 1 mit § 197 (Beispiel, Feiertag):** Mitteilung des letzten Überbots am 5. 12. 2026, Erhöhung auf das höchste Überbot von 125 000 Euro: am 8. 12. (Feiertag) und am 9. 12. Teil der Masse, am 10. 12. nicht nach Z 1. In `masse215` zählt eine offene Erhöhung nur in die Obergrenze. -/
theorem erhoehung215_feiertag :
    bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 kalender2026 (some (Ueberbot195.mitteilungBsp197 true)) (kt 2026 12 8) 12500000 12500000)) = .besteht ∧
    bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 kalender2026 (some (Ueberbot195.mitteilungBsp197 true)) (kt 2026 12 9) 12500000 12500000)) = .besteht ∧
    bestandteil215 (.erhoehung (Ueberbot195.entkraeftung197 kalender2026 (some (Ueberbot195.mitteilungBsp197 true)) (kt 2026 12 10) 12500000 12500000)) = .nichtGeregelt ∧
    masse215 [(.meistbot, 10000000), (.erhoehung .offen, 2500000)] = (10000000, 12500000) := by
  decide +kernel

/-- **§ 215 Z 3 mit § 206 (für alle Beträge):** In die Masse fällt nie mehr als die Haftung des säumigen Erstehers oder als Vadium und erlegte Raten zusammen; der Rest der Haftung ist nach § 206 Abs 2 Satz 3 im Weg der Exekution hereinzubringen. -/
theorem vadium215_grenzen (h v e : Nat) :
    vadium215 h v e ≤ h ∧ vadium215 h v e ≤ v + e ∧
    vadium215 h v e + (Wiederversteigerung205.deckung206 h v e).2 = h := by
  have := Wiederversteigerung205.deckung206_summe h v e
  simp only [vadium215]
  omega

/-- **§ 216 Abs 1 Z 1 mit § 120 Abs 2 Z 4 (für alle Auslagen, Tage und Beträge):** Was in die erste Rangstufe gehört, berichtigt der Zwangsverwalter nach § 120 unmittelbar (`Ertraege113.unmittelbar120`), soweit die Eingaben möglich sind. -/
theorem auslage216_wie_120 (ein : Einleitung97) (ende : Option KalenderTag) (a : Auslage120) (f : KalenderTag) (b : Nat)
    (h : auslage216 true a = .ja) (hu : Ertraege113.unmittelbar120 ein ende ⟨a, f, b⟩ ≠ none) :
    Ertraege113.unmittelbar120 ein ende ⟨a, f, b⟩ = some .besteht := by
  cases a with
  | kosten =>
    revert hu
    simp only [Ertraege113.unmittelbar120, Ertraege113.unmittelbarNach120]
    split <;> simp_all [beide5b]
  | erhaltung w =>
    simp only [auslage216, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
    subst h
    revert hu
    simp only [Ertraege113.unmittelbar120, Ertraege113.unmittelbarNach120]
    split <;> simp_all [beide5b, folgeWenn]
  | _ => simp [auslage216] at h

/-- **§ 216 Abs 1 Z 1 (Beispiele):** Mit Verwaltung: Kosten der Verwaltung `ja`, Erhaltung nach der Wertung, Versicherung `nein`; ohne Verwaltung nichts. -/
theorem auslage216_beispiele :
    auslage216 true .kosten = .ja ∧ auslage216 true (.erhaltung .offen) = .offen ∧
    auslage216 true (.versicherung .ja) = .nein ∧ auslage216 false .kosten = .nein := by decide

/-- **§ 216 Abs 1 Z 2, § 217 Abs 1 Z 1, Grenze und Feiertag:** Zuschlag am Dienstag, 8. 12. 2026 (Feiertag; der Tag der Erteilung zählt, keine Verschiebung). Grundsteuer mit gesetzlichem Pfandrecht, fällig am 9. 12. 2023: drei Jahre, Z 2; fällig am 8. 12. 2023, genau am Jahrestag: `offen` für Z 2 und § 217; am 7. 12. 2023: § 217 Abs 1 Z 1. Erst nach Beginn der Versteigerung angemeldet: nach dem betreibenden Gläubiger. Nur ein Vorzugsrecht und älter: weder Z 2 noch § 217. Fällig am Tag des Zuschlags: kein Rückstand. -/
theorem abgabe216_grenze :
    abgabe216 .z2 (kt 2023 12 9) (kt 2026 12 8) .ja .nein .vorTermin = .ja ∧
    abgabe216 .z2 (kt 2023 12 8) (kt 2026 12 8) .ja .nein .vorTermin = .offen ∧
    abgabe216 .z217 (kt 2023 12 8) (kt 2026 12 8) .ja .nein .vorTermin = .offen ∧
    abgabe216 .z2 (kt 2023 12 7) (kt 2026 12 8) .ja .nein .vorTermin = .nein ∧
    abgabe216 .z217 (kt 2023 12 7) (kt 2026 12 8) .ja .nein .vorTermin = .ja ∧
    abgabe216 .z2 (kt 2025 6 1) (kt 2026 12 8) .ja .nein .spaeter = .nein ∧
    abgabe216 .z2spaet (kt 2025 6 1) (kt 2026 12 8) .ja .nein .spaeter = .ja ∧
    abgabe216 .z2 (kt 2025 6 1) (kt 2026 12 8) .nein .ja .imTerminVorBeginn = .ja ∧
    abgabe216 .z217 (kt 2020 6 1) (kt 2026 12 8) .nein .ja .vorTermin = .nein ∧
    abgabe216 .z2 (kt 2026 12 8) (kt 2026 12 8) .ja .nein .vorTermin = .nein := by
  decide +kernel

/-- **§ 216 Abs 1 Z 2 und § 217 Abs 1 Z 1 (für alle Tage, Wertungen und Anmeldungen):** Keine Abgabe gehört sicher an zwei Stellen. -/
theorem abgabe216_getrennt (f z : KalenderTag) (p v : Wertung) (a : Anmeldung216) :
    ¬ (abgabe216 .z2 f z p v a = .ja ∧ abgabe216 .z2spaet f z p v a = .ja) ∧
    ¬ (abgabe216 .z2 f z p v a = .ja ∧ abgabe216 .z217 f z p v a = .ja) ∧
    ¬ (abgabe216 .z2spaet f z p v a = .ja ∧ abgabe216 .z217 f z p v a = .ja) := by
  simp only [abgabe216, rueckstand216, aelter217]
  cases a <;> cases p <;> cases v <;> cases hi : Verwalter79.innerhalb80b 3 f z <;>
    by_cases hz : z.val.toTag ≤ f.val.toTag <;> simp [hz, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

/-- **§ 216 Abs 1 Z 3, Grenze:** Zuschlag am 8. 12. 2026. Hausgeld nach § 27 WEG 2002, fällig am 9. 12. 2021: Z 3; am 8. 12. 2021 `offen`; am 7. 12. 2021 nicht. -/
theorem weg216_grenze :
    weg216 (kt 2021 12 9) (kt 2026 12 8) = .ja ∧ weg216 (kt 2021 12 8) (kt 2026 12 8) = .offen ∧
    weg216 (kt 2021 12 7) (kt 2026 12 8) = .nein := by
  decide +kernel

/-- **§ 216 Abs 2 und § 217 Abs 1 Z 2 (Beispiele):** Zuschlag am 8. 12. 2026. Zinsen fällig am 1. 6. 2022: nach § 216 Abs 2 gleiche Priorität mit dem Kapital. Fällig am 1. 6. 2023 bei Höchstbetragshypothek: nach dem Wortlaut älter als drei Jahre (§ 217 Abs 1 Z 2), nach der Rechtsprechung im Rang des Kapitals (beide zusammen `offen`). Ohne Höchstbetragshypothek, mit Pfandrecht, nicht verjährt: § 217 Abs 1 Z 2; verjährt: nach der Rechtsprechung nicht. Nicht älter und Verjährung offen: § 217 sagt nichts. Fällig am Tag des Zuschlags: auch bei Höchstbetragshypothek keine Nebengebühr des § 216 Abs 2. Kosten der Geltendmachung, gerichtlich bestimmt: gleiche Priorität. Spannungen nach OGH RS0003456 und RS0003297. -/
theorem prioritaet216_wortlaut_und_rechtsprechung :
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2024 6 1) false .andere) = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2023 6 1) false .andere) = .nichtGeregelt ∧
    prioritaetNach216 .wortlaut (kt 2026 12 8) (.leistung (kt 2023 6 1) true .andere) = .nichtGeregelt ∧
    prioritaetNach216 .rechtsprechung (kt 2026 12 8) (.leistung (kt 2023 6 1) true .andere) = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2023 6 1) true .andere) = .offen ∧
    zinsen217 (kt 2023 6 1) (kt 2026 12 8) false .ja .nein = .besteht ∧
    zinsen217 (kt 2023 6 1) (kt 2026 12 8) true .ja .nein = .offen ∧
    zinsenNach217 .rechtsprechung (kt 2023 6 1) (kt 2026 12 8) false .ja .ja = .ausgeschlossen ∧
    zinsen217 (kt 2023 6 1) (kt 2026 12 8) false .ja .ja = .offen ∧
    zinsen217 (kt 2023 6 1) (kt 2026 12 8) false .ja .offen = .offen ∧
    zinsen217 (kt 2024 6 1) (kt 2026 12 8) false .ja .nein = .nichtGeregelt ∧
    zinsen217 (kt 2024 6 1) (kt 2026 12 8) false .ja .offen = .nichtGeregelt ∧
    prioritaetNach216 .rechtsprechung (kt 2026 12 8) (.leistung (kt 2026 12 8) true .andere) = .nichtGeregelt ∧
    prioritaet216 (kt 2026 12 8) (.kosten true true) = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.kosten false true) = .nichtGeregelt ∧
    prioritaet216 (kt 2026 12 8) .vorzeitig = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2024 6 1) false (.zinsen .vertrag false)) = .ausgeschlossen ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2024 6 1) false (.zinsen .vertrag true)) = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2024 6 1) false (.zinsen .gesetz false)) = .besteht ∧
    prioritaet216 (kt 2026 12 8) (.leistung (kt 2024 6 1) true (.zinsen .vertrag false)) = .besteht := by
  decide +kernel

/-- **§ 216 Abs 2 und § 217 Abs 1 Z 2 (für alle Tage und Wertungen, Wortlaut):** Eine wiederkehrende Leistung hat nie sicher zugleich die Priorität des Kapitals und die Stelle des § 217 Abs 1 Z 2. -/
theorem prioritaet216_nie_217 (f z : KalenderTag) (p v : Wertung) (a : Leistungsart216) :
    ¬ (prioritaetNach216 .wortlaut z (.leistung f false a) = .besteht ∧ zinsenNach217 .wortlaut f z false p v = .besteht) := by
  intro ⟨h216, h217⟩
  have h : folgeWenn (rueckstand216 3 f z) = .besteht := by
    cases a with
    | andere => simpa [prioritaetNach216] using h216
    | zinsen g e =>
      cases hp : GBG.Nebenrang.zinsPfandrechtBegruendet g e false <;> simp [prioritaetNach216, hp] at h216
      exact h216
  revert h h217
  simp only [zinsenNach217, rueckstand216, aelter217]
  cases p <;> cases hi : Verwalter79.innerhalb80b 3 f z <;>
    by_cases hz : z.val.toTag ≤ f.val.toTag <;> simp [hz, Wertung.und, Wertung.nicht, folgeWenn]

/-- **§ 216a (Beispiele):** Relative Vorrangseinräumung, das zurücktretende Recht ohne Anrechnung zu übernehmen, ein Pfandrecht tritt vor eine Dienstbarkeit: an der ursprünglichen Stelle. Ist offen, ob ohne Anrechnung: `offen`. Absolut wirksam: § 216a sagt nichts. -/
theorem stelle216a_beispiele :
    stelle216a true .besteht .ja = .besteht ∧ stelle216a true .offen .ja = .offen ∧
    stelle216a true .nichtGeregelt .ja = .nichtGeregelt ∧ stelle216a true .besteht .nein = .nichtGeregelt ∧
    stelle216a false .besteht .ja = .nichtGeregelt := by decide

/-- **§ 218 Abs 2 mit § 125 Abs 1 Satz 2 (für alle Eingaben):** Der Rang der Forderung aus der Zwangsverwaltung ist derselbe Zeitpunkt nach § 104, den § 125 einem betreibenden Gläubiger ohne früheres Pfandrecht gibt (`Verteilung122.rang125`). -/
theorem rang218_wie_125 (e : Einleitung97) (p : Option Nat) (bg : Bool) (a x b : Nat)
    (h : rang218 true e p bg a = some x) : Verteilung122.rang125 ⟨x, none, b⟩ = x ∧ Wirkung102.zeitpunkt104 e p bg a = some x := by
  simp only [rang218, ↓reduceIte] at h
  exact ⟨rfl, h⟩

/-- **§§ 216 bis 218 (für alle Rundungen, Massen und Ordnungen):** Die Zuweisungen und der Rest für den Verpflichteten zusammen übersteigen nie die Verteilungsmasse; jede Stufe behält ihre Länge, und kein Anspruch erhält mehr als seinen Gesamtbetrag samt Nebengebühren. -/
theorem verteilung216_hoechstens (r : Rundung125) (masse : Nat) (o : Ordnung216) (zs : List (List Nat)) (rest : Nat)
    (h : verteilung216 r masse o = some (zs, rest)) :
    (zs.map List.sum).sum + rest ≤ masse ∧
    ∃ st, stufen216 o = some st ∧ zs.map List.length = st.map List.length ∧
      ∀ p ∈ zs.zip (st.map (·.map gesamt216)), ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 := by
  unfold verteilung216 at h
  cases hs : stufen216 o with
  | none => simp [hs] at h
  | some st =>
    simp only [hs, Option.map_some, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    have e := Verteilung122.stufen124_erhaltung r masse (st.map (·.map gesamt216))
    have j := Verteilung122.stufen124_je r masse (st.map (·.map gesamt216))
    refine ⟨e.1, st, rfl, ?_, j.2⟩
    rw [j.1]
    simp [List.map_map, Function.comp_def]

/-- **§ 217 Abs 2 (für alle Rundungen, Massen und Ordnungen):** Reicht die Masse für alle Ansprüche, wird sie genau aufgeteilt: Zuweisungen und Rest ergeben die Masse. -/
theorem verteilung216_genau (r : Rundung125) (masse : Nat) (o : Ordnung216) (st : List (List Anspruch216))
    (hs : stufen216 o = some st) (hg : ((st.map (·.map gesamt216)).map List.sum).sum ≤ masse) :
    ∃ zs rest, verteilung216 r masse o = some (zs, rest) ∧ (zs.map List.sum).sum + rest = masse := by
  refine ⟨stufen124 r masse (st.map (·.map gesamt216)), rest126 masse (st.map (·.map gesamt216)),
    by simp [verteilung216, hs], ?_⟩
  exact (Verteilung122.stufen124_erhaltung r masse _).2 hg

/-- **§ 216 Abs 2 Satz 3 (für alle Ansprüche und Zuweisungen):** Nebengebühren und Kapital erhalten nie mehr als ihren Betrag; zusammen erhalten sie die Zuweisung, höchstens den Gesamtbetrag; solange die Zuweisung die Nebengebühren nicht deckt, erhält das Kapital nichts. -/
theorem aufteilung216_grenzen (a : Anspruch216) (z : Nat) :
    (aufteilung216 a z).1 ≤ a.neben ∧ (aufteilung216 a z).2 ≤ a.kapital ∧
    (aufteilung216 a z).1 + (aufteilung216 a z).2 = min z (gesamt216 a) ∧
    (z ≤ a.neben → (aufteilung216 a z).2 = 0) := by
  simp only [aufteilung216, gesamt216]
  omega

/-- **§§ 216 bis 218 (Beispiel):** Masse 250 000 Euro. Z 1: Verwaltungskosten 5 000 Euro; Z 2: Grundsteuer 3 000 Euro; Z 3: Hausgeld 2 000 Euro; Z 4: erste Hypothek 150 000 Euro (davon 10 000 Euro Zinsen), dann die betreibende Gläubigerin mit 60 000 Euro und gleichrangig eine Dienstbarkeitsdeckung von 20 000 Euro, dann eine spätere Hypothek mit 30 000 Euro; verspätet angemeldete Abgabe 1 000 Euro; § 217 nichts. Nach Z 1 bis 3 und der ersten Hypothek bleiben 90 000 Euro für 80 000 Euro gleichen Rangs: ganz; dann die verspätete Abgabe ganz, die spätere Hypothek erhält die übrigen 9 000 Euro, der Verpflichtete nichts. Bei einer Masse von 200 000 Euro bleiben 40 000 Euro für die gleichrangige Stufe: 30 000 und 10 000 Euro nach dem Verhältnis (§ 218 Abs 1); der Rest der Stufe und die späteren erhalten nichts. Die Dienstbarkeit ist dann mit 10 000 Euro in Anrechnung zu übernehmen (`Lasten200.inAnrechnung200`). -/
theorem verteilung216_beispiel :
    let o : Ordnung216 :=
      { z1 := [⟨0, 500000⟩], z2 := [⟨0, 300000⟩], z3 := [⟨0, 200000⟩],
        z4 := [[⟨1000000, 14000000⟩], [⟨0, 6000000⟩, ⟨0, 2000000⟩], [⟨0, 3000000⟩]], betreibender := 1,
        z2spaet := [⟨0, 100000⟩], abgaben217 := [], zinsen217 := [] }
    verteilung216 .abwaerts 25000000 o =
      some ([[500000], [300000], [200000], [15000000], [6000000, 2000000], [100000], [900000], []], 0) ∧
    verteilung216 .abwaerts 20000000 o =
      some ([[500000], [300000], [200000], [15000000], [3000000, 1000000], [0], [0], []], 0) ∧
    Lasten200.inAnrechnung200 2000000 1000000 = 1000000 ∧
    aufteilung216 ⟨1000000, 14000000⟩ 15000000 = (1000000, 14000000) ∧
    aufteilung216 ⟨1000000, 14000000⟩ 800000 = (800000, 0) := by
  decide

/-- **§ 216 Abs 1 Z 2 Satz 2 (Beispiel):** Liegt die Stelle des betreibenden Gläubigers außerhalb der Z 4, ist die Ordnung unmöglich (`none`). -/
theorem stufen216_unmoeglich :
    stufen216 { z1 := [], z2 := [], z3 := [], z4 := [[⟨0, 1⟩]], betreibender := 1, z2spaet := [], abgaben217 := [], zinsen217 := [] } = none := by
  decide

/-- **Spannung (OGH RS0132812, RS0003336):** Ein Berechtigter mit mehreren gleichrangigen Forderungen kann nach der Rechtsprechung eine andere Aufteilung verlangen, nach dem Wortlaut nicht ausdrücklich (zusammen `offen`); mehrere Berechtigte: nichts. -/
theorem aufteilung218_wortlaut_und_rechtsprechung :
    aufteilungNach218 .wortlaut true = .nichtGeregelt ∧ aufteilungNach218 .rechtsprechung true = .besteht ∧
    aufteilung218 true = .offen ∧ aufteilung218 false = .nichtGeregelt := by decide

end AustrianLawLean.EO.Rang215
