import AustrianLawLean.EO.Ertraege113
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Versteigerung133

/-!
# Aufschiebung der Zwangsversteigerung: andere Exekutionsarten, wertmindernde Rechtshandlungen, Zwangsverwaltung, Zahlungsvereinbarung und Naturkatastrophe (§§ 153, 154, 155, 156, 157, 158 EO)

Das Modul erfasst die Aufschiebung des Versteigerungsverfahrens, wenn wegen derselben Forderung auf wiederkehrende Geldforderungen, auf andere Sachen oder Vermögensrechte Exekution geführt wird (§ 153, der erste Fall gleich lautend mit § 99b und über `Bestellung99.aufschiebung99b` gerechnet, mit den Vorbehalten aus `Bestellung99.Vorbehalt99b`); die Aufschiebung, wenn ein Gläubiger die Unwirksamkeit einer bei der Schätzung wertmindernd berücksichtigten Rechtshandlung geltend macht (§ 154; die ‚Liegenschaft‘ der §§ 154 und 155 beim Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238`); die Zwangsverwaltung statt der Versteigerung auf Antrag des Verpflichteten, wenn der Ertragsüberschuss (`Ertraege113.ueberschuss121`) die vereinbarten Annuitäten oder die Forderung im Lauf eines Jahres deckt (§ 155); die Frist von vierzehn Tagen für diesen Antrag (über `Saeumnis55a.fristEnde56` und `Bewilligung7.rahmen7`) und das Unterbleiben der Schätzung bis zur Entscheidung (§ 156); die Aufschiebung wegen einer Zahlungsvereinbarung bis zum Beginn der Versteigerung (§ 157, über `Zahlungsvereinbarung45a.aufschiebungBeide45a`); und die Aufschiebung bei einer Naturkatastrophe ohne Sicherheitsleistung (`Zahlungsvereinbarung45a.sicherheitsleistung45a`), die Vernehmung des Gläubigers (neben `Aufschiebung42.einvernehmung45`), die Fortsetzung nach einem Jahr und den Ausschluss des Kostenersatzes (über `Kosten74.ersatz74`) (§ 158).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 153 (`NOR40233736`), § 154 (`NOR40233733`), § 155 (`NOR40233734`), § 156 (`NOR40233735`), § 157 (`NOR40233731`), § 158 (`NOR40233732`).

Frühere Gliederung (gelesen, nur zum Einordnen der Rechtsprechung, gleiche Gesetzesnummer): Die §§ 155, 156 und 157 standen bis 30. Juni 2021 als §§ 201, 202 und 200a in der EO (RIS-Anmerkung ‚früher § …‘ bei den geltenden Paragraphen; Fassung vom 30. Juni 2021: § 201 `NOR40009571`, § 202 `NOR40009572`, § 200a `NOR40041569`, jeweils bis auf die Schreibweise gleich lautend); § 158 stand als § 200b in der EO (RIS-Anmerkung), die frühere Fassung ist nicht gelesen. Die Neugliederung erfolgte durch BGBl. I Nr. 86/2021 (Inkrafttreten der geltenden Paragraphen am 1. Juli 2021).

Zitate:
* **§ 153 EO:**
  * § 153 Satz 1: „Das Versteigerungsverfahren ist vorbehaltlich der Anwendung des §§ 14, 27 Abs. 1 und § 41 Abs. 2 aufzuschieben, wenn zur Hereinbringung derselben Forderung Exekution auf wiederkehrende Geldforderungen geführt wird und der pfändbare Betrag voraussichtlich ausreichen wird, die hereinzubringende Forderung samt Nebengebühren im Laufe eines Jahres zu tilgen oder Exekution auf bewegliche oder unbewegliche Sachen oder Vermögensrechte geführt wird und die gepfändeten Vermögensobjekte die hereinzubringende Forderung voraussichtlich decken werden.“
  * § 153 Satz 2: „Bei einer anderen unbeweglichen Sache ist das Verfahren nur auf Antrag aufzuschieben.“
* **§ 154 EO:**
  * § 154: „Macht ein Gläubiger die Unwirksamkeit einer Rechtshandlung geltend, die bei der Schätzung der Liegenschaft wertmindernd berücksichtigt wurde, so hat das Gericht das Verfahren auf Antrag des Gläubigers bis zur rechtskräftigen Klärung dieser Frage aufzuschieben.“
* **§ 155 EO:**
  * § 155 Abs 1: „Auf Antrag des Verpflichteten kann statt des Versteigerungsverfahrens die Zwangsverwaltung der Liegenschaft zu Gunsten der vollstreckbaren Forderung des betreibenden Gläubigers durch Beschluss angeordnet und das Versteigerungsverfahren aufgeschoben werden, wenn der durchschnittliche jährliche Ertragsüberschuss aus der Bewirtschaftung der zu versteigernden Liegenschaft hinreicht, um die bei Begründung des Schuldverhältnisses oder nachträglich zwischen dem Gläubiger und Schuldner vereinbarten Annuitäten oder sonstigen Kapitalsabschlagszahlungen samt den laufenden Zinsen zu decken.“
  * § 155 Abs 2: „Dasselbe kann auf Antrag des Verpflichteten geschehen, wenn zwar eine terminweise Tilgung der vollstreckbaren Forderung nicht vereinbart war, diese Forderung aber samt Nebengebühren aus den voraussichtlichen Ertragsüberschüssen im Laufe eines Jahres getilgt werden kann.“
* **§ 156 EO:**
  * § 156 Abs 1: „Anträge auf Aufschiebung des Versteigerungsverfahrens, die sich auf § 155 gründen, müssen bei sonstigem Ausschluss innerhalb vierzehn Tagen nach Verständigung des Verpflichteten von der Bewilligung der Versteigerung angebracht werden.“
  * § 156 Abs 2: „Wenn zur Zeit, da der Aufschiebungsantrag angebracht wird, die Schätzung noch nicht stattgefunden hat, kann das Exekutionsgericht zur Hintanhaltung einer voraussichtlich vergeblichen Aufwendung von Kosten auf Antrag oder von Amts wegen verfügen, dass die Schätzung bis zur Entscheidung über den Antrag zu unterbleiben hat.“
* **§ 157 EO:**
  * § 157: „Die Aufschiebung der Exekution wegen einer Zahlungsvereinbarung nach § 45a ist bis zum Beginn der Versteigerung möglich.“
* **§ 158 EO:**
  * § 158 Abs 1 Satz 1: „Die Exekution ist auf Antrag des Verpflichteten ohne Auferlegung einer Sicherheitsleistung aufzuschieben, wenn dieser von einer Naturkatastrophe (Hochwasser, Lawine, Schneedruck, Erdrutsch, Bergsturz, Orkan, Erdbeben Epidemie, Pandemie oder ähnliche Katastrophe vergleichbarer Tragweite) betroffen worden ist, er dadurch in wirtschaftliche Schwierigkeiten geraten ist, die zur Einleitung der Exekution geführt haben, und diese Exekution seine wirtschaftliche Existenz vernichten würde sowie nicht die Gefahr besteht, dass durch sie der betreibende Gläubiger schwer geschädigt, insbesondere seine Forderung ganz oder teilweise uneinbringlich werden könnte.“
  * § 158 Abs 1 Satz 2: „Vor der Entscheidung über die Aufschiebung ist der betreibende Gläubiger zu vernehmen.“
  * § 158 Abs 2: „Das Verfahren ist auf Antrag des betreibenden Gläubigers nach Ablauf eines Jahres ab Einlangen des Aufschiebungsantrags oder dann, wenn die Voraussetzungen des Abs. 1 nicht mehr gegeben sind, fortzusetzen.“
  * § 158 Abs 3: „Es gibt keinen Kostenersatz zwischen den Parteien.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, unter der geltenden Nummer: § 153 (0 Treffer), § 154 (24 Treffer), § 155 (13 Treffer), § 156 (82 Treffer), § 157 (2 Treffer), § 158 (18 Treffer); bei mehr als zehn Treffern sind nur die ersten zehn gelesen, die übrigen nicht gelesen. Alle gelesenen Rechtssätze unter den geltenden Nummern betreffen die Paragraphen gleicher Nummer vor der Neugliederung durch BGBl. I Nr. 86/2021 (Wiederversteigerung, Ersteher, einstweilige Verwaltung) und sind für den geltenden Text nicht einschlägig. Zusätzlich abgefragt unter der früheren Nummer: § 201 (4 Treffer, alle gelesen), § 202 (3 Treffer, alle gelesen), § 200a (1 Treffer, gelesen), § 200b (0 Treffer). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Rechtssätze (Wortlaut bei nicht einschlägigen Rechtssätzen nur der erste Satz):
* § 154, OGH **RS0105088** (`ECLI:AT:OGH0002:1996:RS0105088`, 3Ob105/94; 1996-06-19): »Ob der Ersteher aus entschuldbarem Irrtum nicht die gesamten Meistbotszinsen innerhalb offener Frist erlegt hat, ist irrelevant.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0105087** (`ECLI:AT:OGH0002:1996:RS0105087`, 3Ob105/94; 1996-06-19): »Nach § 154 Abs 1 EO kann der Antrag auf Wiederversteigerung auch vom Verpflichteten ohne Rücksicht darauf gestellt werden, ob auf ihn ein Rest im Sinn des § 217 Abs 2 EO entfallen wird.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0002843** (`ECLI:AT:OGH0002:1988:RS0002843`, 3Ob100/86; 1988-02-10): »Sehen die Versteigerungsbedingungen eine Wiederversteigerung nur für bestimmte Fälle vor, so kann auch der Rücktritt nur aus diesen Gründen erfolgen; neben den Vereinbarungen über die Wiederversteigerung gibt es kein von den Versteigerungsbedingungen unabhängiges Rücktrittsrecht.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0003178** (`ECLI:AT:OGH0002:1986:RS0003178`, 3Ob47/85; 3Ob77/86; 1986-07-30): »Auch dann, wenn man sich der von einem Teil der Lehre vertretenen Ansicht anschließt, daß der Wiederversteigerung ausnahmsweise ein anderer Schätzwert der Liegenschaft und ihres Zubehörs zugrundegelegt werden dürfe als der ersten Versteigerung, enthält § 154 Abs 3 EO doch ausdrücklich die Regel, daß der Wiederversteigerung die für die erste Versteigerung festgestellten Versteigerungsbedingungen mit der einzigen (allfälligen) Abweichung zugrundezulegen sind, daß das geringste Gebot bei der Wiederversteigerung stets die Hälfte des Schätzungswertes der Liegenschaft und ihres Zubehörs beträgt.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0003175** (`ECLI:AT:OGH0002:1986:RS0003175`, 3Ob77/86; 1986-07-30): »§ 154 Abs 3 EO dient erkennbar nicht allein dem Schutz des säumigen Erstehers, dessen Einwendung, die Wiederversteigerung sei unter anderen Bedingungen vorgenommen worden, damit abgeschnitten sein soll, sondern vor allem der zügigen Abwicklung der Wiederversteigerung und der Verhinderung der mit der Feststellung der abweichenden Versteigerungsbedingungen (§ 162 Abs 1 EO) verbundenen Verzögerung.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0003173** (`ECLI:AT:OGH0002:1986:RS0003173`, 3Ob56/86; 1986-06-18): »Vor der grundverkehrsbehördlichen Genehmigung des Meistbotes kann die im § 154 Abs 1 EO genannte Voraussetzung der Wiederversteigerung, "daß das Meistbot vom Ersteher nicht rechtzeitig und ordnungsgemäß berichtigt wurde", der Ersteher also diesbezüglich säumig wurde, nicht eintreten.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0002758** (`ECLI:AT:OGH0002:1984:RS0002758`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Ein Beitritt ist auch nach Bewilligung der Wiederversteigerung zulässig, und zwar auch dann, wenn man in der Wiederversteigerung ein Versteigerungsverfahren besonderer Art erblickt, das sich nicht allein gegen den Verpflichteten richtet, sondern auch Elemente einer Exekution gegen den säumigen Ersteher enthält.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0003143** (`ECLI:AT:OGH0002:1983:RS0003143`, 3Ob144/82; 1983-06-15): »Hat das Rekursgericht den dem säumigen Ersteher im Wiederversteigerungsverfahren zu Unrecht erteilten Zuschlag aufgehoben, darf es nicht sofort den Zuschlag an den Bieter erteilen, der im Versteigerungstermin des Wiederversteigerungsverfahren das nach dem säumigen Ersteher soweit höchste Anbot gestellt hat.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0003140** (`ECLI:AT:OGH0002:1983:RS0003140`, 3Ob144/82; 1983-06-15): »Der säumige Ersteher ist bei einer Wiederversteigerung grundsätzlich vom Bieten in sinngemäßer Anwendung des § 180 Abs 1 EO ausgeschlossen.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 154, OGH **RS0001693** (`ECLI:AT:OGH0002:1983:RS0001693`, 3Ob57/83; 1983-05-11): »Die Möglichkeit einer Wiederversteigerung bildet keinen Grund die Verteilung des Meistbotes aufzuschieben.« Einordnung: Betrifft die Wiederversteigerung nach dem früheren § 154 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 154; nicht einschlägig.
* § 155, OGH **RS0003209** (`ECLI:AT:OGH0002:1967:RS0003209`, 3Ob21/67; 3Ob18/16t; 2016-03-16): »Der Revisionsrekurs gegen einen Beschluß des Rekursgerichtes, mit dem die Feststellung einer Kostenforderung als Kosten der Wiederversteigerung iSd § 155 Abs 2 EO verneint wird, ist unzulässig.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0003182** (`ECLI:AT:OGH0002:1932:RS0003182`, 2Ob741/32; 3Ob107/64; 3Ob21/67; 3Ob47/85; 3Ob161/10p; 2010-11-11): »Im Falle der Wiederversteigerung der Liegenschaft sind nur der Ausfall am Meistbot und die Kosten der Wiederversteigerung vom Exekutionsgerichte festzustellen, während die Geltendmachung der sonstigen den Gläubigern durch die Saumsal des Erstehers verursachten Schäden dem ordentlichen Rechtswege vorbehalten bleibt.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0126409** (`ECLI:AT:OGH0002:2010:RS0126409`, 3Ob161/10p; 2010-11-11): »War das Meistbot des zweiten säumigen Erstehers höher als das des ersten, haftet dieser nur für die Differenz des eigenen Meistbots zum letztlich erzielten Betrag, und zwar solidarisch mit dem zweiten säumigen Ersteher.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0003193** (`ECLI:AT:OGH0002:1967:RS0003193`, 3Ob21/67; 3Ob161/10p; 2010-11-11): »Mehrere säumige Ersteher haften nur für jenen Ausfall solidarisch, den ihre Säumigkeit gemeinsam verursacht hat.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0003190** (`ECLI:AT:OGH0002:1926:RS0003190`, 3Ob747/26; 3Ob161/10p; 2010-11-11): »Der Schaden, der durch Vergrößerung der Steuer- und Zinsenrückstände in der Zeit von der Versteigerung bis zur Wiederversteigerung verursacht wird, ist gegen den säumigen Ersteher im ordentlichen Rechtswege geltend zu machen.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0117427** (`ECLI:AT:OGH0002:2003:RS0117427`, 3Ob112/02w; 2003-01-29): »Zufolge der Regelung des § 155 Abs 1 EO besteht im Falle der Wiederversteigerung ein gesetzliches Pfandrecht am erlegten Vadium.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0002881** (`ECLI:AT:OGH0002:1970:RS0002881`, 3Ob12/70; 3Ob13/70; 3Ob573/81 (3Ob574/81); 4Ob5/97g; 1997-01-28): »Eine Mehrheit von Personen ist nur dann als Bieter und Ersteher zuzulassen, falls sie sich dem Gericht gegenüber solidarisch zur Erfüllung der Versteigerungsbedingungen verpflichten.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0105088** (`ECLI:AT:OGH0002:1996:RS0105088`, 3Ob105/94; 1996-06-19): »Ob der Ersteher aus entschuldbarem Irrtum nicht die gesamten Meistbotszinsen innerhalb offener Frist erlegt hat, ist irrelevant.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0003202** (`ECLI:AT:OGH0002:1967:RS0003202`, 3Ob71/67; 3Ob47/85; 3Ob77/86; 1986-07-30): »Die Haftung trifft den säumigen Ersteher nur im Falle einer Wiederversteigerung im technischen Sinn, nicht aber bei einer späteren neuerlichen Versteigerung nach Einstellung des erfolglosen Versteigerungsverfahrens.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 155, OGH **RS0003197** (`ECLI:AT:OGH0002:1937:RS0003197`, 1Ob510/37; 3Ob47/85; 1986-04-02): »Die Brandschadenvergütung des säumigen Erstehers gehört in die Verteilungsmasse und ist auf den Ausfall am Meistbot anzurechnen.« Einordnung: Betrifft die Haftung des säumigen Erstehers und die Wiederversteigerung nach dem früheren § 155 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0002772** (`ECLI:AT:OGH0002:1976:RS0002772`, 3Ob156/76; 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Zum Anspruch des Erstehers aus einer zwischen Schätzung und Zuschlagserteilung eingetretenen Verschlechterung wegen Fehlens von Zubehörgegenständen (Vergütungsanspruch allenfalls aus § 156 Abs 1 EO, keinesfalls aber ableitbar aus den Bestimmungen der §§ 209 ff EO).« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0002805** (`ECLI:AT:OGH0002:1988:RS0002805`, 3Ob158/88 (3Ob159/88-3Ob162/88); 3Ob77/26h; 2026-06-23): »Auch bei erheblichen Verschlechterungen des Wertes der Liegenschaft vor dem Übergang der Gefahr hat der Ersteher nur die Möglichkeit, eine Aufhebung des Zuschlags zu begehren; er kann hingegen keine Minderung seines Meistbots verlangen.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0115386** (`ECLI:AT:OGH0002:2001:RS0115386`, 5Ob207/00b; 5Ob252/03z; 5Ob242/07k; 5Ob91/13p; 5Ob150/15t; 5Ob103/23t; 5Ob161/25z; 2026-06-16): »Ohne eine Durchbrechung des § 21 GBG, der das bücherliche Eigentum oder doch die gleichzeitige Einverleibung oder Vormerkung des Eigentums für Eintragungen voraussetzt, könnte der durch § 13c Abs 3 WEG beabsichtigte Gesetzeszweck nicht erfüllt werden.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0012242** (`ECLI:AT:OGH0002:1993:RS0012242`, 3Ob152/93; 3Ob159/93; 9Ob1554/94; 1Ob90/13m; 4Ob180/15x; 6Ob1/24a; 2024-04-26): »Zur Geltendmachung des Räumungsanspruchs ist der Ersteher einer Liegenschaft auch dann noch legitimiert, wenn er die Liegenschaft bereits an einen Dritten verkauft und übergeben hat.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0002863** (`ECLI:AT:OGH0002:1979:RS0002863`, 1Ob757/78; 1Ob771/82; 5Ob683/83; 1Ob679/86; 3Ob131/87 (3Ob132/87, 3Ob133/87); 8Ob2114/96g; 3Ob30/00h; 2Ob72/00b; 8Ob271/00m; 8Ob248/01f; 5Ob303/02y; 3Ob178/03b; 8ObS6/05y; 5Ob230/06v; 3Ob183/07v; 3Ob14/08t; 2Ob142/07g; 3Ob25/09m; 5Ob95/09w; 3Ob50/09p; 3Ob177/11t; 1Ob253/11d; 3Ob188/12m; 1Ob244/14k; 1Ob261/15m; 3Ob89/20i; 4Ob69/21g; 2021-07-27): »Durch den rechtsbegründenden gerichtlichen Akt des Zuschlages wird im Zwangsversteigerungsverfahren das Eigentum der in Exekution gezogenen Liegenschaft an den Ersteher übertragen.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0105725** (`ECLI:AT:OGH0002:1996:RS0105725`, 2Ob2344/96m; 3Ob2432/96k; 1Ob243/97k; 1Ob344/99s; 7Ob53/01x; 3Ob300/01s; 1Ob248/03g; 2Ob142/07g; 3Ob208/10z; 9Ob31/11s; 8Ob76/20i; 9Ob28/21i; 2021-05-27): »Der Erwerber der Bestandsache tritt mit deren Übergabe in das an ihr bestehende, durch Rechtsbesitz geschützte Bestandverhältnis ex lege ein. § 1121 ABGB dehnt die Vorschrift des § 1120 auf den Ersteher im Zwangsversteigerungsverfahren aus; für unverbücherte Bestandverträge besteht keinerlei Unterschied, der Ersteher tritt also gleich dem Erwerber in den Bestandvertrag einschließlich aller Sonderregelungen - außer hinsichtlich Kündigung - ein; die §§ 1120 f ABGB durchbrechen insofern den originären Charakter des Eigentumserwerbs durch Zuschlag.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0002739** (`ECLI:AT:OGH0002:1987:RS0002739`, 1Ob679/86; 3Ob89/87; 2Ob72/00b; 3Ob183/07v; 3Ob25/09m; 3Ob114/10a; 3Ob177/11t; 9Ob7/12p; 3Ob89/20i; 2020-09-23): »Für den Umfang des Eigentumserwerbes durch Zuschlag ist in erster Linie der Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes maßgebend.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0123680** (`ECLI:AT:OGH0002:2008:RS0123680`, 7Ob37/08d; 5Ob95/09w; 5Ob81/10p; 1Ob253/11d; 3Ob188/12m; 5Ob142/13p; 1Ob244/14k; 5Ob115/18z; 2018-07-18): »Der Ersteher erwirbt die vollen Eigentumsbefugnisse mit Rechtskraft der Erteilung des Zuschlags und Erfüllung der Versteigerungsbedingungen.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0130887** (`ECLI:AT:OGH0002:2016:RS0130887`, 1Ob261/15m; 2016-06-21): »Maßgeblicher Zeitpunkt für den guten Glauben beim Eigentumserwerb an einer nicht dem Verpflichteten gehörenden Liegenschaft in der Zwangsversteigerung ist für den Überbieter jener der Abgabe des Überbots.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 156, OGH **RS0008292** (`ECLI:AT:OGH0002:1993:RS0008292`, 5Ob7/93; 5Ob63/94; 5Ob74/94; 5Ob2407/96y; 5Ob95/09w; 5Ob97/11t; 5Ob142/13p; 5Ob62/15a; 2015-03-24): »Neben der Erfüllung aller Versteigerungsbedingungen ist vom Ersteher auch zu verlangen, dass er die Rechtskraft der Zuschlagserteilung urkundlich belegt, wenn er vor der bücherlichen Einverleibung seines Eigentums um eine Ranganmerkung für die beabsichtigte Veräußerung ansucht.« Einordnung: Betrifft Zuschlag, Eigentum oder Gefahr beim Ersteher nach dem früheren § 156 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 157, OGH **RS0002878** (`ECLI:AT:OGH0002:1984:RS0002878`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Aus den Bestimmungen der §§ 157 Abs 2, 159 Z 4 EO kann nicht abgeleitet werden, daß die Liegenschaft selbst nicht mehr dem Vermögen des Verpflichteten zugerechnet werden kann, sondern sozusagen in das Eigentum der dann als selbständiges Rechtssubjekt zu denkenden Verteilungsmasse übergegangen wäre.« Einordnung: Betrifft den Ersteher nach dem früheren § 157 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 157, OGH **RS0002882** (`ECLI:AT:OGH0002:1929:RS0002882`, 1Ob299/28; 1929-03-28): »§ 157 EO gestattet den Auftrag gegen jeden Ersteher, der die Liegenschaft in Besitz genommen hat.« Einordnung: Betrifft den Ersteher nach dem früheren § 157 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt); nicht einschlägig.
* § 158, OGH **RS0123597** (`ECLI:AT:OGH0002:2008:RS0123597`, 3Ob14/08t; 2008-05-08): »Der Erwerber einer Liegenschaft im Zwangsversteigerungsverfahren tritt mit dem Zuschlag in den Bestandvertrag ein und hat ab diesem Zeitpunkt auch alle Gestaltungsrechte.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0123599** (`ECLI:AT:OGH0002:2008:RS0123599`, 3Ob14/08t; 2008-05-08): »Ein Interesse der Gläubiger an einer einstweiligen Verwaltung durch eine andere Person als den Ersteher kann nur dann bestehen, wenn sie dem Ersteher misstrauen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0123598** (`ECLI:AT:OGH0002:2008:RS0123598`, 3Ob14/08t; 2008-05-08): »Der Ersteher kann auch vor vollständiger Erfüllung der Versteigerungsbedingungen den Antrag stellen, ihn zum einstweiligen Verwalter zu bestellen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0002837** (`ECLI:AT:OGH0002:1987:RS0002837`, 3Ob71/87 (3Ob72/87); 5Ob303/98i; 3Ob14/08t; 2008-05-08): »Nach Wirksamwerden der einstweiligen Verwaltung iSd §§ 158 ff EO (spätestens ab der Zustellung des Verfügungsverbotes nach § 99 Abs 1 EO) kann der Verpflichtete keine auch für den Ersteher verbindlichen Bestandverträge mehr abschließen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0120626** (`ECLI:AT:OGH0002:2006:RS0120626`, 1Ob151/05w; 2006-03-07): »Die Exekution auf einen Anspruch des Verpflichteten auf Herausgabe oder Leistung einer unbeweglichen Sache vollzieht sich in mehreren Etappen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0002887** (`ECLI:AT:OGH0002:1988:RS0002887`, 3Ob158/88 (3Ob159/88 - 3Ob162/88); 3Ob265/00t; 2001-02-26): »Bei Rechtsmitteln gegen die Einführung des einstweiligen Verwalters ist der Betrag des Meistbotes als Wert des Beschwerdegegenstandes anzusehen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0112554** (`ECLI:AT:OGH0002:1999:RS0112554`, 3Ob94/99s; 1999-08-25): »Die bewilligte Zwangsverwaltung ist gemäß § 161 Abs 1 EO bereits mit dem Tag, an dem der Zuschlag im Versteigerungstermin verkündet wurde, in eine (einstweilige) Verwaltung zugunsten des Erstehers übergegangen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0002895** (`ECLI:AT:OGH0002:1978:RS0002895`, 3Ob115/77; 5Ob117/98m; 1998-12-22): »Die einstweilige Verwaltung geht im Falle der Bestellung des Erstehers zum Verwalter mit dem Zeitpunkt der Erfüllung der Versteigerungsbedingungen - ohne Übergabeakt des Verpflichteten oder des Exekutionsgerichtes - von selbst in die Verwaltung kraft Eigentumsrechtes über und ist damit beendet (Ablehnung von ÖRZ 1956,92).« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0105477** (`ECLI:AT:OGH0002:1996:RS0105477`, 3Ob2196/96d; 1996-10-09): »Die grundverkehrsbehördliche Genehmigung des Zuschlages ist aufschiebende Bedingung für den resolutiv bedingten Eigentumserwerb des Erstehers.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* § 158, OGH **RS0002899** (`ECLI:AT:OGH0002:1992:RS0002899`, 3Ob112/92 (3Ob113/92); 1992-11-25): »Wurde dem Ersteher keine einstweilige Verwaltung eingeräumt, konnte er einem Dritten, mit dem er einen Kaufvertrag abschloß, keinen Besitz übertragen.« Einordnung: Betrifft die einstweilige Verwaltung nach dem früheren § 158 (Gliederung vor BGBl. I Nr. 86/2021; der frühere § 205 nannte in der Fassung vom 30. 6. 2021 den ‚nach § 158 oder 199 bestellten Verwalter‘, der geltende § 149 den ‚nach § 190 oder § 199‘; Folgerung); nicht einschlägig.
* früher § 201 (heute § 155), OGH **RS0001833** (`ECLI:AT:OGH0002:1972:RS0001833`, 3Ob44/72; 1972-04-20): »"Kann" ist nicht als Ermessensbestimmung auszulegen. Bei Vorliegen der Voraussetzungen muß zB der Antrag nach § 201 EO bewilligt werden.« Einordnung: Rechtssatz zu früherer Gliederung, gleicher Wortlaut (früher § 201, Fassung vom 30. 6. 2021 gelesen, `NOR40009571`). Über den Wortlaut hinaus (‚kann‘ ist Pflicht; siehe Spannungen), gerechnet in `anordnungNach155`.
* früher § 201 (heute § 155), OGH **RS0002913** (`ECLI:AT:OGH0002:1937:RS0002913`, 3Ob1070/36; 1937-01-19): »Die Begünstigung des § 201 EO geht weder durch Zahlungsverzug und Terminverlust noch dadruch verloren, daß sich der Gläubiger neben der bedungenen fortlaufenden Abstattung das Recht auf Einforderung des ganzen Kapitals vorbehielt. Der voraussichtliche jährliche Ertragsüberschuß muß nicht nur zur Deckung der für den betreibenden Gläubiger erforderlichen Abstattungen, sondern auch zur Berichtigung der aneren nach den Verteilungsvorschriften der §§ 120 ff EO zu berücksichtigenden Ansprüche ausreichen.« Einordnung: Rechtssatz zu früherer Gliederung, gleicher Wortlaut. Der erste Satz bestätigt den Wortlaut (‚vereinbarten‘ Annuitäten, auch nach Terminverlust; Quelle). Der zweite Satz geht über den Wortlaut hinaus (Deckung auch der Ansprüche nach §§ 120 ff; siehe Spannungen), gerechnet in `deckung155`; für Abs 2 als **Folgerung**.
* früher § 201 (heute § 155), OGH **RS0002958** (`ECLI:AT:OGH0002:1972:RS0002958`, 3Ob44/72; 1972-04-20): »Verzicht des Schuldners im voraus auf die ihm gemäß § 201 Abs 1 EO als Verpflichteten zustehenden Antragsrechte ist unzulässig.« Einordnung: Rechtssatz zu früherer Gliederung, gleicher Wortlaut. Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `anordnungNach155`.
* früher § 201 (heute § 155), OGH **RS0000007** (`ECLI:AT:OGH0002:1972:RS0000007`, 3Ob44/72; 1972-04-20): »Bei der Anwendung der exekutionsrechtlichen Schutzbestimmungen kommt es im allgemeinen nur darauf an, ob die gesetzlichen Voraussetzungen objektiv gegeben sind, nicht aber auch darauf, ob der Verpflichtete diese Maßnahme aus wirtschaftlichen oder sonstigen Erwägungen auch wirklich verdient. Die Billigkeit oder Unbilligkeit der Exekutionsführung ist nur bei § 4 LPfG erheblich.« Einordnung: Rechtssatz zu früherer Gliederung. Bestätigt, dass § 155 nur die objektiven Voraussetzungen kennt (Quelle): `anordnungNach155` hat keine Wertung über die Würdigkeit des Verpflichteten. § 4 LPfG ist nicht modelliert.
* früher § 202 (heute § 156), OGH **RS0002965** (`ECLI:AT:OGH0002:1967:RS0002965`, 3Ob5/67; 1Ob16/91; 3Ob32/02f; 2003-03-26): »Nach Abberaumung des Versteigerungstermins sind auch solche Übernahmsanträge zu berücksichtigen, die später als acht Tage nach dem für die Versteigerung in Aussicht genommenen Termin eingebracht worden sind.« Einordnung: Betrifft Übernahmsanträge nach dem früheren § 200 Z 1 (durch BGBl. I Nr. 59/2000 aufgehoben, Fassung vom 30. 6. 2021 gelesen); nicht einschlägig.
* früher § 202 (heute § 156), OGH **RS0002961** (`ECLI:AT:OGH0002:1991:RS0002961`, 1Ob16/91; 1991-06-05): »Weist das Erstgericht einen Übernahmsantrag gesetzwidrigerweise zurück und wird die rechtliche Position des Übernahmswerber dadurch vereitelt, daß der Verpflichtete das Exekutionsobjekt verkaufte und die Einstellung der Exekution gemäß § 40 EO erwirkte, ehe noch das Exekutionsgericht über den Übernahmsantrag der Klägerin nach Aufhebung seines Zurückweisungsbeschlusses durch das Rekursgericht neuerlich entschied ist der dem Übernahmswerber hiedurch entstandene Schaden nicht als entgangener Gewinn, sondern als positiver Schaden zu beurteilen.« Einordnung: Rechtssatz zu einer früheren Fassung (nennt § 202 Abs 1 zweiter Satz; schon die Fassung vom 30. 6. 2021, `NOR40009572`, hat in Abs 1 nur einen Satz); Amtshaftung; nicht einschlägig.
* früher § 202 (heute § 156), OGH **RS0002963** (`ECLI:AT:OGH0002:1991:RS0002963`, 1Ob16/91; 1991-06-05): »Die im § 202 Abs 1 zweiter Satz EO vorgesehene Befristung knüpft die Unzulässigkeit der dort zeitlich näher eingeordneten Einstellungsanträge nicht an anberaumt gewesene, sondern an anberaumte Termine.« Einordnung: Rechtssatz zu einer früheren Fassung (§ 202 Abs 1 zweiter Satz, den es seit Langem nicht mehr gibt); nicht einschlägig.
* früher § 200a (heute § 157), LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000067** (`ECLI:AT:LG00309:2004:RES0000067`, 13R328/04i; 2004-12-22): »Aus § 405 Abs. 6 EO ist nicht abzuleiten, dass die Wirkungen eines im Jahr 2003 gefassten Aufschiebungsbeschlusses nach § 200a EO aF durch die EO-Novelle 2003 verändert werden.« Einordnung: Rechtssatz zu einer früheren Fassung (Wirkung des § 200a vor der EO-Novelle 2003: Einstellung nach einem Jahr); der geltende § 157 und § 45a regeln das anders; nicht einschlägig.

## Spannungen

### ‚Kann‘ in § 155 ist keine Ermessensbestimmung
**Art:** Ergänzung

**Wortlaut:** § 155 Abs 1 EO: „Auf Antrag des Verpflichteten kann statt des Versteigerungsverfahrens die Zwangsverwaltung der Liegenschaft zu Gunsten der vollstreckbaren Forderung des betreibenden Gläubigers durch Beschluss angeordnet und das Versteigerungsverfahren aufgeschoben werden, wenn der durchschnittliche jährliche Ertragsüberschuss aus der Bewirtschaftung der zu versteigernden Liegenschaft hinreicht, um die bei Begründung des Schuldverhältnisses oder nachträglich zwischen dem Gläubiger und Schuldner vereinbarten Annuitäten oder sonstigen Kapitalsabschlagszahlungen samt den laufenden Zinsen zu decken.“ (`NOR40233734`)

**Rechtsprechung:** OGH RS0001833, 3Ob44/72, 1972-04-20 (zum gleich lautenden früheren § 201): »"Kann" ist nicht als Ermessensbestimmung auszulegen. Bei Vorliegen der Voraussetzungen muß zB der Antrag nach § 201 EO bewilligt werden.« Ebenso OGH RS0002958, 3Ob44/72, 1972-04-20: »Verzicht des Schuldners im voraus auf die ihm gemäß § 201 Abs 1 EO als Verpflichteten zustehenden Antragsrechte ist unzulässig.« Beide Rechtssätze stammen aus einer Entscheidung von 1972 und sind im RIS ohne spätere Folgeentscheidung verzeichnet; widersprechende spätere Rechtsprechung ist nicht verzeichnet.

**Modell:** `anordnungNach155` gibt nach dem Wortlaut eine Befugnis (`besteht`), eine Pflicht ‚nicht geregelt‘ und beim Verzicht im Voraus `offen`; nach der Rechtsprechung sind Befugnis und Pflicht gleich (`anordnung155_pflicht`, für alle Eingaben) und der Verzicht hindert nicht. `anordnung155_wortlaut_und_rechtsprechung` zeigt den Unterschied (beide Sichten `offen`).

### Der Ertragsüberschuss muss auch die Ansprüche nach §§ 120 ff decken
**Art:** Einschränkung

**Wortlaut:** § 155 Abs 1 EO: „… wenn der durchschnittliche jährliche Ertragsüberschuss aus der Bewirtschaftung der zu versteigernden Liegenschaft hinreicht, um die bei Begründung des Schuldverhältnisses oder nachträglich zwischen dem Gläubiger und Schuldner vereinbarten Annuitäten oder sonstigen Kapitalsabschlagszahlungen samt den laufenden Zinsen zu decken.“ (`NOR40233734`)

**Rechtsprechung:** OGH RS0002913, 3Ob1070/36, 1937-01-19 (zum gleich lautenden früheren § 201): »Der voraussichtliche jährliche Ertragsüberschuß muß nicht nur zur Deckung der für den betreibenden Gläubiger erforderlichen Abstattungen, sondern auch zur Berichtigung der aneren nach den Verteilungsvorschriften der §§ 120 ff EO zu berücksichtigenden Ansprüche ausreichen.« Einzige verzeichnete Entscheidung von 1937, ohne Folgeentscheidung; widersprechende spätere Rechtsprechung ist nicht verzeichnet. Für Abs 2 nennt der Rechtssatz nichts (dort **Folgerung**). Fortgeltung nach der Neugliederung durch BGBl. I Nr. 86/2021: Der frühere § 201 (Fassung vom 1. 10. 2000 bis 30. 6. 2021, `NOR40009571`, gelesen) lautet in Abs 1 und 2 wörtlich wie der geltende § 155, bis auf die Schreibweise (‚Capitalsabschlagszahlungen sammt‘, ‚sammt Nebengebüren‘); die Neugliederung hat nur die Nummer geändert. Die alte Schreibweise zeigt, dass der Text seit der Stammfassung unverändert ist (**Folgerung**; die Fassung von 1937 ist nicht eigens gelesen). Die ‚Verteilungsvorschriften der §§ 120 ff EO‘ sind weiter die der Zwangsverwaltung (`Ertraege113`, `Verteilung122`). Der Vergleich trägt die Fortgeltung; eine Lesart-Eingabe ist daher nicht nötig.

**Modell:** `deckung155` vergleicht nach dem Wortlaut den Überschuss (`Ertraege113.ueberschuss121`) mit der Jahresleistung bzw. der Forderung, nach der Rechtsprechung mit dieser samt den vorgehenden Ansprüchen (Eingabe). `deckung155_rechtsprechung_enger` zeigt für alle Eingaben, dass die Rechtsprechung enger ist; `anordnung155_wortlaut_und_rechtsprechung` die Grenze bei 2 000 und 2 000,01 Euro.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bezugspunkt ‚bis zum Beginn der Versteigerung‘ (§ 157):** Ob der Antrag oder die Aufschiebung selbst vor dem Beginn liegen muss, sagt der Text nicht: Lesart als Eingabe (`Lesart157`, `aufschiebung157_lesarten`).
* **Antrag vor der Verständigung (§ 156 Abs 1):** Die Frist läuft ‚nach Verständigung‘; ein früherer Antrag ist nach dem Text nicht ausgeschlossen (`frist156` gibt ‚nicht geregelt‘).
* **Wer beantragt (§ 153 Satz 2):** ‚nur auf Antrag‘ nennt den Antragsteller nicht; `aufschiebung153` liest nur, ob ein Antrag vorliegt.
* **Nach der Klärung (§ 154):** ‚bis zur rechtskräftigen Klärung dieser Frage‘; was danach gilt, sagt § 154 nicht (`aufschiebung154` gibt ‚nicht geregelt‘).
* **Ende des Jahres (§ 158 Abs 2):** Ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`jahresEnde158`, `fortsetzung158_feiertag`).
* **‚Liegenschaft‘ (§§ 154, 155):** Ob die Bestimmungen bei einem Liegenschaftsanteil, Superädifikat oder Baurecht gelten, sagen sie nicht selbst; § 238 erstreckt sie, ‚soweit das Gesetz nichts anderes bestimmt‘: wie im Modul `Versteigerung133` über `Versteigerung133.liegenschaft238` mit offener Wertung (`liegenschaft154_155_beispiele`).
* **Vorbehalt im zweiten Fall (§ 153 Satz 1):** ‚vorbehaltlich der Anwendung des §§ 14, 27 Abs. 1 und § 41 Abs. 2‘ steht vor beiden Fällen; das Modul wendet den Vorbehalt auf beide an (wie § 99b für den ersten).

## Befunde

Das Modul `Aufschiebung153` bildet §§ 153 bis 158 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 153 und § 99b (`aufschiebung153_grenze`):** Der erste Fall rechnet über `Bestellung99.aufschiebung99b`: Forderung 1 000 Euro samt 200 Euro Nebengebühren, pfändbar im Jahr 1 200 Euro: aufzuschieben; 1 199,99 Euro: ‚nicht geregelt‘.
* **‚nur auf Antrag‘ (`aufschiebung153_nur_auf_antrag`, `aufschiebung153_antrag_unerheblich`):** Bei einer anderen unbeweglichen Sache ist die Aufschiebung ohne Antrag für alle Wertungen und Vorbehalte ausgeschlossen; in allen anderen Fällen ist der Antrag für das Ergebnis gleichgültig.
* **‚Liegenschaft‘ (`liegenschaft154_155_beispiele`):** Beim Anteil, Superädifikat und Baurecht geben §§ 154 und 155 über § 238 `offen`, wo sie bei der Liegenschaft eine Folge hätten, wie die §§ 133 bis 139 im Modul `Versteigerung133`.
* **§ 155, Grenze (`anordnung155_grenze`):** Überschuss 10 000 Euro: Annuität samt Zinsen 10 000 Euro reicht, 10 000,01 Euro nicht.
* **§ 156 Abs 1, Feiertag (`frist156_feiertag`, `aufschiebung156_verspaetet`):** Verständigung am 24. 11. 2026, vierzehn Tage bis zum Feiertag 8. 12., verschoben auf den 9. 12.; ein Antrag am 10. 12. ist ausgeschlossen. Für alle Eingaben: ist die Frist feststehend abgelaufen, schließt sie die Aufschiebung aus, gleich wie § 155 ausgeht.
* **§ 157 und § 45a (`aufschiebung157_wie_45a`):** Liegen Antrag und Entscheidung vor dem Beginn, rechnet § 157 für alle Eingaben wie `Zahlungsvereinbarung45a.aufschiebungBeide45a` bei einer Geldforderung.
* **§ 158 neben § 45 Abs 3 (`vernehmung158_und_45`):** Der betreibende Gläubiger ist nach § 158 stets zu vernehmen, auch wenn der Antrag offenkundig unberechtigt ist; nach § 45 Abs 3 wäre dann nichts geregelt.
* **§ 158 Abs 1 und 3 (`sicherheitsleistung158_nie`, `kosten158_nie`):** Für alle Eingaben: wird nach § 158 aufgeschoben, ist keine Sicherheitsleistung aufzuerlegen; Kostenersatz ist in beide Richtungen ausgeschlossen, als Sonderregel in `Kosten74.ersatz74`.
* **§ 158 Abs 2, Feiertag (`fortsetzung158_feiertag`):** Einlangen am 8. 12. 2025; das Jahr endet am Feiertag 8. 12. 2026, offen bis 9. 12.; fortzusetzen am 10. 12.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht` bei der Frage nach der Befugnis); ‚nur auf Antrag‘ und ‚bei sonstigem Ausschluss‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚möglich bis‘ = danach `ausgeschlossen`; ‚keinen Kostenersatz‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Pfändbarer Betrag im Jahr, Erträgnisse, Auslagen, Jahresleistung, Forderung samt Nebengebühren und die vorgehenden Ansprüche sind Eingaben (Prognosen); die Deckung durch gepfändete Objekte, die Vergeblichkeit der Kosten, die Merkmale des § 158 und der Wegfall seiner Voraussetzungen sind Wertungen. `Ertraege113.ueberschuss121` zieht die Auslagen mit natürlicher Subtraktion ab: übersteigen sie die Erträgnisse, ist der Überschuss null.
* Tage als `KalenderTag`. Verständigung, Antrag, Schätzung, Einlangen, Beginn der Versteigerung und Rechtskraft der Klärung sind Tatsachen. Fristberechnung: Der Tag der Verständigung zählt nicht; die Antragsfrist des § 156 rückt nach § 126 Abs 2 ZPO über § 78 EO (Verfahrensfrist, `Fristart78`); beim Jahr des § 158 Abs 2 ist die Verschiebung offen.
* Unmögliche Eingaben ergeben `none`: Forderung null bei der Exekution auf wiederkehrende Geldforderungen (`aufschiebung153` über `Bestellung99.aufschiebung99b`), Jahresleistung oder Forderung null (`deckung155`), eine Entscheidung vor dem Beginn auf einen Antrag danach (`aufschiebungNach157`), ein Tag vor dem Einlangen (`fortsetzung158`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Aufschiebung153`: 119 Mutanten, 90 gültig, 85 getötet, 5 überlebt, 29 ungültig (Typfehler im Mutanten, etwa `Option`-Ersetzungen; kein paralleler Build). Alle fünf Überlebenden sind gleichwertig:

* `anordnung155` mit verneintem Verzicht in der Rechtsprechungs-Sicht: diese Sicht liest den Verzicht nicht (OGH RS0002958).
* `aufschiebung157` mit vertauschten Lesarten: `beide5b` ist symmetrisch.
* `aufschiebung158` mit vertauschten Argumenten von `Wertung.oder` und `Wertung.und`: beide sind symmetrisch.
* `kosten158` mit verneintem Verlangen: die Sonderregel `ausgeschlossen` geht in `Kosten74.ersatz74` dem Verlangen vor.

Für `vernehmung158` erzeugt das Werkzeug keinen gültigen Mutanten, `kosten158` hat nur den gleichwertigen; die Sätze `vernehmung158_und_45` und `kosten158_nie` bricht kein Werkzeug-Mutant. Handmutanten (Kopien unter `~/scratch/eo/tmp-Aufschiebung153/`): `kosten158` mit ‚nicht geregelt‘ statt `ausgeschlossen` in jeder Richtung (zwei Mutanten) bricht `kosten158_nie`; `vernehmung158` mit ‚nicht geregelt‘ für den Gläubiger oder `besteht` für andere (zwei Mutanten) bricht `vernehmung158_und_45`.

Nachlauf nach dem Review (Forderung null nur noch im Fall der wiederkehrenden Forderungen über `Bestellung99.aufschiebung99b`), `--def aufschiebung153`, `-j 1`: 10 Mutanten, 9 gültig, 9 getötet, 0 überlebt, 1 ungültig.

## Nicht modelliert

Alle Stellen der §§ 153 bis 158 sind mit `@key` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 154, 155, 156, 157, 158 EO, OGH RS0001833, RS0002913, RS0002958 | `aufschiebung153_grenze`, `aufschiebung153_nur_auf_antrag`, `anordnung155_wortlaut_und_rechtsprechung`, `deckung155_rechtsprechung_enger`, `frist156_feiertag`, `aufschiebung157_wie_45a`, `vernehmung158_und_45`, `fortsetzung158_feiertag`, `liegenschaft154_155_beispiele`

namespace AustrianLawLean.EO.Aufschiebung153

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Bestellung99 (Vorbehalt99b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)

/-! ## Vorrang anderer Exekutionsarten (§ 153) -/

/-- Worauf die andere Exekution zur Hereinbringung derselben Forderung geführt wird (§ 153 Satz 1 zweiter Fall und Satz 2). -/
inductive Objekt153 where
  /-- Eine bewegliche Sache. -/
  | beweglich
  /-- Eine andere unbewegliche Sache (Satz 2). -/
  | unbeweglich
  /-- Ein Vermögensrecht. -/
  | vermoegensrecht
  deriving DecidableEq, Repr

/-- Die andere Exekution (§ 153 Satz 1). -/
inductive Andere153 where
  /-- Exekution auf wiederkehrende Geldforderungen; der voraussichtlich im Lauf eines Jahres pfändbare Betrag in Cent (Prognose, etwa aus `Existenzminimum.pfaendbar`). -/
  | wiederkehrend (pfaendbarImJahr : Nat)
  /-- Exekution auf eine Sache oder ein Vermögensrecht; ob die gepfändeten Vermögensobjekte die hereinzubringende Forderung voraussichtlich decken werden (Prognose, Wertung). -/
  | objekt (o : Objekt153) (deckung : Wertung)
  deriving DecidableEq, Repr

/-- **§ 153:** Ist das Versteigerungsverfahren aufzuschieben? Nur wenn die andere Exekution ‚zur Hereinbringung derselben Forderung‘ geführt wird (Tatsache); sonst sagt § 153 nichts.
    * Erster Fall (wiederkehrende Geldforderungen): gleich lautend mit § 99b, gerechnet über `Bestellung99.aufschiebung99b` (pfändbarer Betrag im Jahr mindestens Forderung samt Nebengebühren: Pflicht; mit dem Vorbehalt der §§ 14, 27 Abs 1 und 41 Abs 2 ‚nicht geregelt‘).
    * Zweiter Fall (Sache oder Vermögensrecht): decken die gepfändeten Objekte die Forderung voraussichtlich (Wertung), Pflicht (`besteht`); wendet das Gericht einen der Vorbehalte an, ‚nicht geregelt‘ wie bei § 99b.
    * Satz 2: ‚Bei einer anderen unbeweglichen Sache ist das Verfahren nur auf Antrag aufzuschieben‘: ohne Antrag `ausgeschlossen`, mit ihm wie Satz 1. Wer den Antrag stellt, sagt der Text nicht (Tatsache: ob einer vorliegt). In den übrigen Fällen liest die Rechnung den Antrag nicht (von Amts wegen, `aufschiebung153_antrag_unerheblich`).
    * Forderung null (kein Betrag): im ersten Fall `none` wie bei `Bestellung99.aufschiebung99b`; im zweiten Fall liest die Rechnung den Betrag nicht.
    * @key p153/t1/satz1
    * @key p153/t1/satz2 -/
def aufschiebung153 (dieselbeForderung : Bool) (a : Andere153) (forderung nebengebuehren : Nat) (antrag : Bool)
    (vorbehalt : Option Vorbehalt99b) : Option Ausgang :=
  match a with
    | .wiederkehrend p => Bestellung99.aufschiebung99b dieselbeForderung p forderung nebengebuehren vorbehalt
    | .objekt o d =>
      if !dieselbeForderung then some .nichtGeregelt
      else if o = .unbeweglich && !antrag then some .ausgeschlossen
      else match vorbehalt with
        | some _ => some .nichtGeregelt
        | none => some (folgeWenn d)

/-! ## Unwirksamkeit wertmindernder Rechtshandlungen (§ 154) -/

/-- **§ 154:** Hat das Gericht das Versteigerungsverfahren aufzuschieben? Macht ein Gläubiger die Unwirksamkeit einer Rechtshandlung geltend (Tatsache), die bei der Schätzung der Liegenschaft wertmindernd berücksichtigt wurde (Tatsache aus dem Schätzungsgutachten), und beantragt er die Aufschiebung: Pflicht (`besteht`) ‚bis zur rechtskräftigen Klärung dieser Frage‘; ist sie rechtskräftig geklärt (Tatsache), trägt § 154 keine Aufschiebung mehr (‚nicht geregelt‘). Fehlt eine Voraussetzung, sagt § 154 nichts (kein ‚nur‘). § 154 nennt die ‚Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`, `offen`).
    * @key p154/t1 -/
def aufschiebung154 (g : Gegenstand97) (geltendGemacht wertminderndBeruecksichtigt antragDesGlaeubigers rechtskraeftigGeklaert : Bool) :
    Ausgang :=
  liegenschaft238 g
    (if geltendGemacht && wertminderndBeruecksichtigt && antragDesGlaeubigers && !rechtskraeftigGeklaert then .besteht
    else .nichtGeregelt)

/-! ## Vorrang der Zwangsverwaltung (§ 155) -/

/-- Wie die vollstreckbare Forderung zu tilgen ist (§ 155 Abs 1 und 2). -/
inductive Tilgung155 where
  /-- Abs 1: bei Begründung des Schuldverhältnisses oder nachträglich vereinbarte Annuitäten oder sonstige Kapitalsabschlagszahlungen; die Leistung je Jahr samt den laufenden Zinsen in Cent. -/
  | vereinbart (jahresleistung : Nat)
  /-- Abs 2: eine terminweise Tilgung war nicht vereinbart; die Forderung samt Nebengebühren in Cent. -/
  | nichtVereinbart (forderungSamtNebengebuehren : Nat)
  deriving DecidableEq, Repr

/-- **§ 155 Abs 1 und 2 (je Sicht):** Reicht der Ertragsüberschuss? Der Überschuss eines Jahres ist `Ertraege113.ueberschuss121` (Erträgnisse aus der Bewirtschaftung nach Abzug der Auslagen; Abs 1: der jährliche Durchschnitt, Abs 2: die voraussichtlichen Erträgnisse im Lauf eines Jahres; Beträge in Cent). Nach dem **Wortlaut** muss er die vereinbarte Jahresleistung samt laufenden Zinsen (Abs 1) bzw. die Forderung samt Nebengebühren (Abs 2) decken. Nach der **Rechtsprechung** muss er auch ‚zur Berichtigung der anderen nach den Verteilungsvorschriften der §§ 120 ff EO zu berücksichtigenden Ansprüche ausreichen‘ (OGH RS0002913, zum früheren § 201; für Abs 2 **Folgerung**): Summe der vor dem betreibenden Gläubiger zu berichtigenden Ansprüche je Jahr als Eingabe. Jahresleistung oder Forderung null: `none`.
    * @key p155/abs1
    * @key p155/abs2 -/
def deckung155 (s : Sicht5b) (t : Tilgung155) (ertraegnisse : Nat) (auslagen : List Nat) (vorgehend : Nat) : Option Bool :=
  let u := Ertraege113.ueberschuss121 ertraegnisse auslagen
  let bedarf := match t with
    | .vereinbart j => j
    | .nichtVereinbart f => f
  if bedarf = 0 then none
  else match s with
    | .wortlaut => some (decide (bedarf ≤ u))
    | .rechtsprechung => some (decide (bedarf + vorgehend ≤ u))

/-- Was gefragt ist: ob das Gericht die Zwangsverwaltung anordnen und die Versteigerung aufschieben **kann** oder ob es das **muss** (§ 155, OGH RS0001833). -/
inductive Wirkung155 where
  /-- Befugnis (‚kann‘). -/
  | befugnis
  /-- Pflicht. -/
  | pflicht
  deriving DecidableEq, Repr

/-- **§ 155 (je Sicht):** Ist statt des Versteigerungsverfahrens die Zwangsverwaltung zu Gunsten der Forderung des betreibenden Gläubigers anzuordnen und die Versteigerung aufzuschieben? ‚Auf Antrag des Verpflichteten‘ (Tatsache) und bei Deckung nach `deckung155`: nach dem **Wortlaut** eine Befugnis (‚kann‘: `besteht`), eine Pflicht nennt er nicht (‚nicht geregelt‘); hat der Verpflichtete im Voraus auf den Antrag verzichtet, sagt der Wortlaut nicht, ob der Verzicht wirkt (`offen`). Nach der **Rechtsprechung** ist ‚Kann‘ keine Ermessensbestimmung, der Antrag ‚muß‘ bei Vorliegen der Voraussetzungen bewilligt werden (OGH RS0001833: Befugnis und Pflicht `besteht`), und der Verzicht im Voraus ist unzulässig (OGH RS0002958: er hindert nicht). Ohne Antrag oder ohne Deckung sagt § 155 nichts. Die Würdigkeit des Verpflichteten ist keine Eingabe (OGH RS0000007). `none` wie `deckung155`.
    * @key p155/abs1
    * @key p155/abs2 -/
def anordnungNach155 (s : Sicht5b) (w : Wirkung155) (antragDesVerpflichteten verzichtImVoraus : Bool) (t : Tilgung155)
    (ertraegnisse : Nat) (auslagen : List Nat) (vorgehend : Nat) : Option Ausgang :=
  match deckung155 s t ertraegnisse auslagen vorgehend with
  | none => none
  | some d =>
    let befugnis : Ausgang :=
      if !(antragDesVerpflichteten && d) then .nichtGeregelt
      else match s with
        | .wortlaut => if verzichtImVoraus then .offen else .besteht
        | .rechtsprechung => .besteht
    match w, s with
    | .befugnis, _ => some befugnis
    | .pflicht, .wortlaut => some .nichtGeregelt
    | .pflicht, .rechtsprechung => some befugnis

/-- **§ 155 (beide Sichten, Gegenstand):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort. § 155 nennt die ‚Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`, `offen`, außer § 155 sagt ohnehin nichts).
    * @key p155/abs1
    * @key p155/abs2 -/
def anordnung155 (g : Gegenstand97) (w : Wirkung155) (antragDesVerpflichteten verzichtImVoraus : Bool) (t : Tilgung155)
    (ertraegnisse : Nat) (auslagen : List Nat) (vorgehend : Nat) : Option Ausgang :=
  match anordnungNach155 .wortlaut w antragDesVerpflichteten verzichtImVoraus t ertraegnisse auslagen vorgehend,
    anordnungNach155 .rechtsprechung w antragDesVerpflichteten verzichtImVoraus t ertraegnisse auslagen vorgehend with
  | some a, some b => some (liegenschaft238 g (beide5b a b))
  | _, _ => none

/-! ## Frist für den Antrag nach § 155, Unterbleiben der Schätzung (§ 156) -/

/-- **§ 156 Abs 1 (Fristende):** Vierzehn Tage nach der Verständigung des Verpflichteten von der Bewilligung der Versteigerung; der Tag der Verständigung zählt nicht (§ 125 ZPO über § 78 EO), ein Ende an einem Samstag, Sonntag, Feiertag oder Karfreitag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist, über `Saeumnis55a.fristEnde56`).
    * @key p156/abs1 -/
def fristEnde156 (k : Fristkalender) (verstaendigung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .verfahren k verstaendigung 14

/-- **§ 156 Abs 1:** Ist der am Tag des Antrags angebrachte Antrag auf Aufschiebung nach § 155 rechtzeitig? ‚müssen bei sonstigem Ausschluss innerhalb vierzehn Tagen … angebracht werden‘: notwendige Bedingung; nach dem Fristende `ausgeschlossen`, bis dahin ‚nicht geregelt‘ (ob aufzuschieben ist, sagt § 155). Zu einem Antrag vor der Verständigung sagt Abs 1 nichts (‚nicht geregelt‘).
    * @key p156/abs1 -/
def frist156 (k : Fristkalender) (verstaendigung antrag : KalenderTag) : Ausgang :=
  if antrag.val.toTag < verstaendigung.val.toTag then .nichtGeregelt
  else notwendigeBedingung ((fristEnde156 k verstaendigung).rechtzeitig antrag.val.toTag)

/-- **§ 155 mit § 156 Abs 1 (beide Sichten):** die Anordnung nach `anordnung155`, eingeschränkt durch die Frist (`frist156`): verspätet `ausgeschlossen`; ist die Rechtzeitigkeit offen, `offen`, außer § 155 sagt ohnehin nichts; sonst wie § 155.
    * @key p155/abs1
    * @key p156/abs1 -/
def aufschiebung156 (k : Fristkalender) (verstaendigung antrag : KalenderTag) (g : Gegenstand97) (w : Wirkung155) (verzichtImVoraus : Bool)
    (t : Tilgung155) (ertraegnisse : Nat) (auslagen : List Nat) (vorgehend : Nat) : Option Ausgang :=
  match anordnung155 g w true verzichtImVoraus t ertraegnisse auslagen vorgehend with
  | none => none
  | some x => some (match frist156 k verstaendigung antrag with
    | .ausgeschlossen => .ausgeschlossen
    | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen
    | _ => x)

/-- **§ 156 Abs 2:** Kann das Exekutionsgericht verfügen, dass die Schätzung bis zur Entscheidung über den Aufschiebungsantrag zu unterbleiben hat? ‚Wenn zur Zeit, da der Aufschiebungsantrag angebracht wird, die Schätzung noch nicht stattgefunden hat‘: Tag der Schätzung (`none`: keine) gegen den Tag des Antrags; vorher stattgefunden: ‚nicht geregelt‘; am selben Tag ist die Reihenfolge nicht bekannt (`offen`). ‚zur Hintanhaltung einer voraussichtlich vergeblichen Aufwendung von Kosten‘ (Wertung): dann Befugnis (`besteht`), ‚auf Antrag oder von Amts wegen‘ (kein Antrag nötig). Nach der Entscheidung über den Antrag (Tatsache) trägt Abs 2 kein Unterbleiben mehr (‚nicht geregelt‘).
    * @key p156/abs2 -/
def unterbleiben156 (schaetzung : Option KalenderTag) (antrag : KalenderTag) (entschieden : Bool) (vergeblicheKosten : Wertung) :
    Ausgang :=
  let nochNicht : Wertung := match schaetzung with
    | none => .ja
    | some s =>
      if s.val.toTag < antrag.val.toTag then .nein
      else if s.val.toTag = antrag.val.toTag then .offen else .ja
  if entschieden then .nichtGeregelt else folgeWenn (Wertung.und nochNicht vergeblicheKosten)

/-! ## Zahlungsvereinbarung (§ 157) -/

/-- Woran ‚bis zum Beginn der Versteigerung‘ anknüpft (§ 157; Lesart, keine Voreinstellung): Der Text sagt nicht, ob der Antrag oder die Entscheidung über die Aufschiebung vor dem Beginn liegen muss. -/
inductive Lesart157 where
  /-- Der Antrag (oder die Zustimmung des Gläubigers) muss vor dem Beginn der Versteigerung vorliegen. -/
  | antrag
  /-- Die Aufschiebung selbst (die Entscheidung) muss vor dem Beginn der Versteigerung liegen. -/
  | entscheidung
  deriving DecidableEq, Repr

/-- **§ 157 mit § 45a (je Lesart):** Ist das Versteigerungsverfahren wegen einer Zahlungsvereinbarung aufzuschieben? Liegt der nach `Lesart157` maßgebende Schritt vor dem Beginn der Versteigerung (Tatsachen), rechnet § 45a Abs 1 Satz 1 (`Zahlungsvereinbarung45a.aufschiebungBeide45a`, Exekution zur Hereinbringung einer Geldforderung); danach ist die Aufschiebung nicht mehr ‚möglich‘ (`ausgeschlossen`). Eine Entscheidung vor dem Beginn auf einen Antrag nach dem Beginn ist unmöglich: `none`.
    * @key p157/t1 -/
def aufschiebungNach157 (l : Lesart157) (antragVorBeginn entscheidungVorBeginn antragDesGlaeubigers : Bool)
    (zustimmungDesGlaeubigers vereinbarung : Wertung) : Option Ausgang :=
  if entscheidungVorBeginn && !antragVorBeginn then none
  else
    let vor := match l with
      | .antrag => antragVorBeginn
      | .entscheidung => entscheidungVorBeginn
    if vor then some (Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung antragDesGlaeubigers zustimmungDesGlaeubigers vereinbarung)
    else some .ausgeschlossen

/-- **§ 157 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p157/t1 -/
def aufschiebung157 (antragVorBeginn entscheidungVorBeginn antragDesGlaeubigers : Bool) (zustimmungDesGlaeubigers vereinbarung : Wertung) :
    Option Ausgang :=
  match aufschiebungNach157 .antrag antragVorBeginn entscheidungVorBeginn antragDesGlaeubigers zustimmungDesGlaeubigers vereinbarung,
    aufschiebungNach157 .entscheidung antragVorBeginn entscheidungVorBeginn antragDesGlaeubigers zustimmungDesGlaeubigers vereinbarung with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Naturkatastrophe (§ 158) -/

/-- Das Ereignis (§ 158 Abs 1 Satz 1: die Klammer zählt die Naturkatastrophen auf). -/
inductive Katastrophe158 where
  | hochwasser
  | lawine
  | schneedruck
  | erdrutsch
  | bergsturz
  | orkan
  | erdbeben
  | epidemie
  | pandemie
  /-- Eine ‚ähnliche Katastrophe‘; ob sie ‚vergleichbarer Tragweite‘ ist (Wertung). -/
  | aehnlich (vergleichbareTragweite : Wertung)
  /-- Ein anderes Ereignis. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 158 Abs 1 Satz 1 (Klammer):** Ist das Ereignis eine Naturkatastrophe? Die genannten: `ja`; eine ähnliche: nach ihrer vergleichbaren Tragweite; ein anderes Ereignis: `nein`.
    * @key p158/abs1/satz1 -/
def katastrophe158 : Katastrophe158 → Wertung
  | .aehnlich w => w
  | .anderes => .nein
  | _ => .ja

/-- **§ 158 Abs 1 Satz 1:** Ist die Exekution aufzuschieben? ‚auf Antrag des Verpflichteten‘ (Tatsache), wenn er von einer Naturkatastrophe (`katastrophe158`) betroffen worden ist, dadurch in wirtschaftliche Schwierigkeiten geraten ist, die zur Einleitung der Exekution geführt haben, die Exekution seine wirtschaftliche Existenz vernichten würde, ‚sowie nicht die Gefahr besteht, dass durch sie der betreibende Gläubiger schwer geschädigt, insbesondere seine Forderung ganz oder teilweise uneinbringlich werden könnte‘ (je Merkmal eine Wertung; die Uneinbringlichkeit ist ein Fall der schweren Schädigung, Kleene-‚oder‘): Pflicht (`besteht`). Fehlt eine Voraussetzung, sagt § 158 nichts (kein ‚nur‘; andere Aufschiebungsgründe bleiben).
    * @key p158/abs1/satz1 -/
def aufschiebung158 (antragDesVerpflichteten : Bool) (k : Katastrophe158)
    (betroffen schwierigkeiten zurEinleitung existenzVernichtet schwereSchaedigung uneinbringlich : Wertung) : Ausgang :=
  if !antragDesVerpflichteten then .nichtGeregelt
  else
    let gefahr := Wertung.oder schwereSchaedigung uneinbringlich
    folgeWenn (Wertung.und (katastrophe158 k) (Wertung.und betroffen (Wertung.und schwierigkeiten
      (Wertung.und zurEinleitung (Wertung.und existenzVernichtet (Wertung.nicht gefahr))))))

/-- **§ 158 Abs 1 Satz 1 (Sicherheitsleistung):** ‚ohne Auferlegung einer Sicherheitsleistung‘: wie bei § 45a (`Zahlungsvereinbarung45a.sicherheitsleistung45a`, gleicher Wortlaut): wird nach § 158 aufgeschoben, `ausgeschlossen`; offen `offen`; sonst sagt § 158 nichts.
    * @key p158/abs1/satz1 -/
def sicherheitsleistung158 (antragDesVerpflichteten : Bool) (k : Katastrophe158)
    (betroffen schwierigkeiten zurEinleitung existenzVernichtet schwereSchaedigung uneinbringlich : Wertung) : Ausgang :=
  Zahlungsvereinbarung45a.sicherheitsleistung45a
    (aufschiebung158 antragDesVerpflichteten k betroffen schwierigkeiten zurEinleitung existenzVernichtet schwereSchaedigung uneinbringlich)

/-- Wer vor der Entscheidung über die Aufschiebung nach § 158 zu vernehmen sein könnte. -/
inductive Person158 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Der Verpflichtete (er ist der Antragsteller). -/
  | verpflichteter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 158 Abs 1 Satz 2:** Ist die Person vor der Entscheidung über die Aufschiebung zu vernehmen? Der betreibende Gläubiger: Pflicht (`besteht`), ohne die Ausnahmen des § 45 Abs 3 (offenkundig unberechtigter Antrag, `vernehmung158_und_45`); zu anderen sagt Satz 2 nichts.
    * @key p158/abs1/satz2 -/
def vernehmung158 : Person158 → Ausgang
  | .betreibenderGlaeubiger => .besteht
  | _ => .nichtGeregelt

/-- **§ 158 Abs 2 (Ende des Jahres, offener Rahmen):** Ein Jahr ab dem Einlangen des Aufschiebungsantrags (`Datum.plusJahre`, gleicher Tag des Folgejahres, beim 29. Februar das Monatsende); ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO wie bei § 45a Abs 1 Satz 2 (`Bewilligung7.rahmen7`).
    * @key p158/abs2 -/
def jahresEnde158 (k : Fristkalender) (einlangen : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusJahre einlangen.val 1).toTag

/-- **§ 158 Abs 2:** Ist das Verfahren am Tag fortzusetzen? ‚auf Antrag des betreibenden Gläubigers‘ (Tatsache) ‚nach Ablauf eines Jahres ab Einlangen des Aufschiebungsantrags‘ (`jahresEnde158`) ‚oder dann, wenn die Voraussetzungen des Abs. 1 nicht mehr gegeben sind‘ (Wertung): Pflicht (`besteht`); ohne Antrag oder vor dem Ablauf bei fortbestehenden Voraussetzungen sagt Abs 2 nichts; im offenen Rahmen `offen`. Ein Tag vor dem Einlangen des Aufschiebungsantrags ist unmöglich: `none`.
    * @key p158/abs2 -/
def fortsetzung158 (k : Fristkalender) (einlangen tag : KalenderTag) (antragDesGlaeubigers : Bool) (voraussetzungenWeggefallen : Wertung) :
    Option Ausgang :=
  if tag.val.toTag < einlangen.val.toTag then none
  else if !antragDesGlaeubigers then some .nichtGeregelt
  else some (folgeWenn (Wertung.oder (Wertung.nicht ((jahresEnde158 k einlangen).rechtzeitig tag.val.toTag)) voraussetzungenWeggefallen))

/-- Wer wem Kosten ersetzen soll (§ 158 Abs 3). -/
inductive Richtung158 where
  /-- Der Verpflichtete dem betreibenden Gläubiger (sonst § 74 Abs 1). -/
  | anGlaeubiger
  /-- Der betreibende Gläubiger dem Verpflichteten. -/
  | anVerpflichteten
  deriving DecidableEq, Repr

/-- **§ 158 Abs 3:** Gebührt im Verfahren nach § 158 Kostenersatz? ‚Es gibt keinen Kostenersatz zwischen den Parteien‘: in beide Richtungen `ausgeschlossen`; für den Ersatz an den Gläubiger als Sonderregel in `Kosten74.ersatz74` (§ 74 Abs 1 Satz 1: ‚Sofern nicht … etwas anderes angeordnet ist‘), die dem Verlangen und dem Posten vorgeht.
    * @key p158/abs3 -/
def kosten158 (verlangt : Bool) (p : Posten) : Richtung158 → Ausgang
  | .anGlaeubiger => Kosten74.ersatz74 .ausgeschlossen verlangt p
  | .anVerpflichteten => .ausgeschlossen

/-! ## Sätze zu § 153 -/

/-- **§ 153 Satz 1 erster Fall, Grenze:** Forderung 1 000 Euro samt 200 Euro Nebengebühren; pfändbar im Jahr 1 200 Euro: aufzuschieben; 1 199,99 Euro: § 153 sagt nichts; mit Vorbehalt (§ 41 Abs 2 angewendet) ‚nicht geregelt‘; Exekution nicht wegen derselben Forderung ‚nicht geregelt‘; Forderung null `none`. -/
theorem aufschiebung153_grenze :
    aufschiebung153 true (.wiederkehrend 120000) 100000 20000 false none = some .besteht ∧
    aufschiebung153 true (.wiederkehrend 119999) 100000 20000 false none = some .nichtGeregelt ∧
    aufschiebung153 true (.wiederkehrend 120000) 100000 20000 false (some .p41) = some .nichtGeregelt ∧
    aufschiebung153 false (.wiederkehrend 120000) 100000 20000 false none = some .nichtGeregelt ∧
    aufschiebung153 true (.wiederkehrend 120000) 0 20000 false none = none := by decide

/-- **§ 153 Satz 1 zweiter Fall und Satz 2:** Exekution auf bewegliche Sachen, Deckung zu erwarten: aufzuschieben, auch ohne Antrag; Deckung offen: `offen`; keine Deckung: ‚nicht geregelt‘. Auf eine andere unbewegliche Sache: ohne Antrag `ausgeschlossen`, mit Antrag aufzuschieben; Vermögensrecht mit Vorbehalt (§ 14) ‚nicht geregelt‘; andere Forderung ‚nicht geregelt‘; ohne Angabe eines Betrags (null) wie mit Betrag, denn der zweite Fall liest ihn nicht. -/
theorem aufschiebung153_beispiele :
    aufschiebung153 true (.objekt .beweglich .ja) 100000 0 false none = some .besteht ∧
    aufschiebung153 true (.objekt .beweglich .offen) 100000 0 false none = some .offen ∧
    aufschiebung153 true (.objekt .beweglich .nein) 100000 0 false none = some .nichtGeregelt ∧
    aufschiebung153 true (.objekt .unbeweglich .ja) 100000 0 false none = some .ausgeschlossen ∧
    aufschiebung153 true (.objekt .unbeweglich .ja) 100000 0 true none = some .besteht ∧
    aufschiebung153 true (.objekt .vermoegensrecht .ja) 100000 0 false (some .p14) = some .nichtGeregelt ∧
    aufschiebung153 false (.objekt .unbeweglich .ja) 100000 0 false none = some .nichtGeregelt ∧
    aufschiebung153 true (.objekt .beweglich .ja) 0 0 false none = some .besteht := by decide

/-- **§ 153 Satz 2 (‚nur auf Antrag‘, für alle Eingaben):** Bei derselben Forderung und einer Exekution auf eine andere unbewegliche Sache ist ohne Antrag die Aufschiebung ausgeschlossen, gleich ob Deckung zu erwarten ist und ob ein Vorbehalt angewendet wird. -/
theorem aufschiebung153_nur_auf_antrag (d : Wertung) (f n : Nat) (v : Option Vorbehalt99b) :
    aufschiebung153 true (.objekt .unbeweglich d) f n false v = some .ausgeschlossen := by
  simp [aufschiebung153]

/-- **§ 153 Satz 1 (von Amts wegen, für alle Eingaben):** Außer bei einer anderen unbeweglichen Sache hängt das Ergebnis nicht davon ab, ob ein Antrag vorliegt. -/
theorem aufschiebung153_antrag_unerheblich (b : Bool) (a : Andere153) (f n : Nat) (v : Option Vorbehalt99b)
    (ha : ∀ d, a ≠ .objekt .unbeweglich d) :
    aufschiebung153 b a f n true v = aufschiebung153 b a f n false v := by
  cases a with
  | wiederkehrend p => rfl
  | objekt o d =>
    cases o with
    | beweglich => simp [aufschiebung153]
    | vermoegensrecht => simp [aufschiebung153]
    | unbeweglich => exact absurd rfl (ha d)

/-! ## Sätze zu § 154 -/

/-- **§ 154:** Alle Voraussetzungen und noch nicht geklärt: aufzuschieben; rechtskräftig geklärt, ohne Antrag, nicht wertmindernd berücksichtigt oder nicht geltend gemacht: ‚nicht geregelt‘. -/
theorem aufschiebung154_beispiele :
    aufschiebung154 .liegenschaft true true true false = .besteht ∧
    aufschiebung154 .liegenschaft true true true true = .nichtGeregelt ∧
    aufschiebung154 .liegenschaft true true false false = .nichtGeregelt ∧
    aufschiebung154 .liegenschaft true false true false = .nichtGeregelt ∧
    aufschiebung154 .liegenschaft false true true false = .nichtGeregelt := by decide

/-- **‚Liegenschaft‘ in §§ 154 und 155 (§ 238, wie `Versteigerung133.liegenschaft238`):** Beim Anteil, beim Superädifikat und beim Baurecht ist die Aufschiebung nach § 154 und die Anordnung nach § 155 `offen`, wo sie bei der Liegenschaft bestünde; sagt die Bestimmung auch bei der Liegenschaft nichts, bleibt es dabei. -/
theorem liegenschaft154_155_beispiele :
    aufschiebung154 (.anteil false) true true true false = .offen ∧
    aufschiebung154 .superaedifikat true true true false = .offen ∧
    aufschiebung154 .baurecht true true true true = .nichtGeregelt ∧
    anordnung155 (.anteil true) .befugnis true false (.vereinbart 800000) 1200000 [200000] 0 = some .offen ∧
    anordnung155 .baurecht .befugnis false false (.vereinbart 800000) 1200000 [200000] 0 = some .nichtGeregelt := by decide

/-! ## Sätze zu §§ 155 und 156 -/

/-- **§ 155 Abs 1, Grenze (Wortlaut):** Erträgnisse 12 000 Euro, Auslagen 2 000 Euro, Überschuss 10 000 Euro; Annuität samt Zinsen 10 000 Euro: Befugnis; 10 000,01 Euro: ‚nicht geregelt‘. Abs 2: Forderung samt Nebengebühren 10 000 Euro wie Abs 1; ohne Antrag ‚nicht geregelt‘; Annuität null `none`. -/
theorem anordnung155_grenze :
    anordnungNach155 .wortlaut .befugnis true false (.vereinbart 1000000) 1200000 [200000] 0 = some .besteht ∧
    anordnungNach155 .wortlaut .befugnis true false (.vereinbart 1000001) 1200000 [200000] 0 = some .nichtGeregelt ∧
    anordnungNach155 .wortlaut .befugnis true false (.nichtVereinbart 1000000) 1200000 [200000] 0 = some .besteht ∧
    anordnungNach155 .wortlaut .befugnis true false (.nichtVereinbart 1000001) 1200000 [200000] 0 = some .nichtGeregelt ∧
    anordnungNach155 .wortlaut .befugnis false false (.vereinbart 1000000) 1200000 [200000] 0 = some .nichtGeregelt ∧
    anordnungNach155 .wortlaut .befugnis true false (.vereinbart 0) 1200000 [200000] 0 = none := by decide

/-- **Spannung (OGH RS0001833, RS0002913, RS0002958):** Überschuss 10 000 Euro, Annuität 8 000 Euro. Ohne vorgehende Ansprüche: Befugnis nach beiden Sichten, Pflicht nur nach der Rechtsprechung (beide zusammen `offen`). Mit 2 000 Euro vorgehenden Ansprüchen nach beiden Sichten befugt, mit 2 000,01 Euro nur nach dem Wortlaut (`offen`). Mit Verzicht im Voraus: nach dem Wortlaut `offen`, nach der Rechtsprechung befugt. -/
theorem anordnung155_wortlaut_und_rechtsprechung :
    anordnung155 .liegenschaft .befugnis true false (.vereinbart 800000) 1200000 [200000] 0 = some .besteht ∧
    anordnungNach155 .wortlaut .pflicht true false (.vereinbart 800000) 1200000 [200000] 0 = some .nichtGeregelt ∧
    anordnungNach155 .rechtsprechung .pflicht true false (.vereinbart 800000) 1200000 [200000] 0 = some .besteht ∧
    anordnung155 .liegenschaft .pflicht true false (.vereinbart 800000) 1200000 [200000] 0 = some .offen ∧
    anordnung155 .liegenschaft .befugnis true false (.vereinbart 800000) 1200000 [200000] 200000 = some .besteht ∧
    anordnungNach155 .rechtsprechung .befugnis true false (.vereinbart 800000) 1200000 [200000] 200001 = some .nichtGeregelt ∧
    anordnung155 .liegenschaft .befugnis true false (.vereinbart 800000) 1200000 [200000] 200001 = some .offen ∧
    anordnungNach155 .wortlaut .befugnis true true (.vereinbart 800000) 1200000 [200000] 0 = some .offen ∧
    anordnungNach155 .rechtsprechung .befugnis true true (.vereinbart 800000) 1200000 [200000] 0 = some .besteht := by decide

/-- **§ 155 (für alle Eingaben):** Nach der Rechtsprechung sind Befugnis und Pflicht gleich (RS0001833); nach dem Wortlaut ist eine Pflicht nie geregelt. -/
theorem anordnung155_pflicht (a v : Bool) (t : Tilgung155) (e : Nat) (l : List Nat) (x : Nat) :
    anordnungNach155 .rechtsprechung .pflicht a v t e l x = anordnungNach155 .rechtsprechung .befugnis a v t e l x ∧
    (anordnungNach155 .wortlaut .pflicht a v t e l x = none ∨ anordnungNach155 .wortlaut .pflicht a v t e l x = some .nichtGeregelt) := by
  unfold anordnungNach155
  cases deckung155 .rechtsprechung t e l x <;> cases deckung155 .wortlaut t e l x <;> simp

/-- **Rechtsprechung enger als der Wortlaut (für alle Eingaben):** Reicht der Überschuss nach der Rechtsprechung (mit den vorgehenden Ansprüchen), reicht er auch nach dem Wortlaut. -/
theorem deckung155_rechtsprechung_enger (t : Tilgung155) (e : Nat) (l : List Nat) (x : Nat)
    (h : deckung155 .rechtsprechung t e l x = some true) : deckung155 .wortlaut t e l x = some true := by
  unfold deckung155 at *
  split at h <;> simp_all <;> omega

/-- **§ 156 Abs 1, Fristende auf einem Feiertag:** Verständigung am Dienstag, 24. 11. 2026; vierzehn Tage enden am Feiertag 8. 12., verschoben auf den 9. 12. Antrag am Tag der Verständigung, am 8. und am 9. 12.: wie § 155 (Befugnis nach beiden Sichten); am 10. 12. `ausgeschlossen`; vor der Verständigung sagt Abs 1 nichts. -/
theorem frist156_feiertag :
    fristEnde156 kalender2026 (kt 2026 11 24) = .am (kt 2026 12 9).val.toTag ∧
    frist156 kalender2026 (kt 2026 11 24) (kt 2026 11 24) = .nichtGeregelt ∧
    frist156 kalender2026 (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt ∧
    frist156 kalender2026 (kt 2026 11 24) (kt 2026 12 9) = .nichtGeregelt ∧
    frist156 kalender2026 (kt 2026 11 24) (kt 2026 12 10) = .ausgeschlossen ∧
    frist156 kalender2026 (kt 2026 11 24) (kt 2026 11 23) = .nichtGeregelt ∧
    aufschiebung156 kalender2026 (kt 2026 11 24) (kt 2026 12 8) .liegenschaft .befugnis false (.vereinbart 800000) 1200000 [200000] 0 = some .besteht ∧
    aufschiebung156 kalender2026 (kt 2026 11 24) (kt 2026 12 9) .liegenschaft .befugnis false (.vereinbart 800000) 1200000 [200000] 0 = some .besteht ∧
    aufschiebung156 kalender2026 (kt 2026 11 24) (kt 2026 12 9) .liegenschaft .befugnis false (.vereinbart 1000001) 1200000 [200000] 0 = some .nichtGeregelt ∧
    aufschiebung156 kalender2026 (kt 2026 11 24) (kt 2026 12 10) .liegenschaft .befugnis false (.vereinbart 800000) 1200000 [200000] 0 = some .ausgeschlossen := by
  decide +kernel

/-- **§ 156 Abs 1, Ende an einem Werktag:** Verständigung am Mittwoch, 25. 11. 2026: vierzehn Tage enden am Mittwoch, 9. 12. Bindet die Länge der Frist. -/
theorem frist156_werktag :
    fristEnde156 kalender2026 (kt 2026 11 25) = .am (kt 2026 12 9).val.toTag := by
  decide

/-- **§ 156 Abs 1, Ende am Karfreitag:** Verständigung am 20. 3. 2026: vierzehn Tage enden rechnerisch am Karfreitag, 3. 4. 2026, als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. -/
theorem frist156_karfreitag :
    fristEnde156 kalender2026 (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag := by
  decide +kernel

/-- **§ 156 Abs 1 (für alle Eingaben):** Ist die Frist am Tag des Antrags (nach der Verständigung) feststehend abgelaufen, ist die Aufschiebung ausgeschlossen, gleich wie § 155 ausgeht (außer bei einer unmöglichen Eingabe). -/
theorem aufschiebung156_verspaetet (k : Fristkalender) (v a : KalenderTag) (g : Gegenstand97) (w : Wirkung155) (z : Bool) (t : Tilgung155)
    (e : Nat) (l : List Nat) (x : Nat) (h : (fristEnde156 k v).rechtzeitig a.val.toTag = .nein) (hv : v.val.toTag ≤ a.val.toTag)
    (hn : anordnung155 g w true z t e l x ≠ none) :
    aufschiebung156 k v a g w z t e l x = some .ausgeschlossen := by
  have hf : frist156 k v a = .ausgeschlossen := by
    have : ¬ a.val.toTag < v.val.toTag := by omega
    simp [frist156, this, h, notwendigeBedingung]
  unfold aufschiebung156
  cases hA : anordnung155 g w true z t e l x with
  | none => exact absurd hA hn
  | some y => simp [hf]

/-- **§ 156 Abs 2:** Keine Schätzung oder Schätzung nach dem Antrag, Kosten voraussichtlich vergeblich: Befugnis; Schätzung am Tag des Antrags `offen`, davor ‚nicht geregelt‘; nach der Entscheidung ‚nicht geregelt‘; Vergeblichkeit offen: `offen`. -/
theorem unterbleiben156_beispiele :
    unterbleiben156 none (kt 2026 12 9) false .ja = .besteht ∧
    unterbleiben156 (some (kt 2026 12 10)) (kt 2026 12 9) false .ja = .besteht ∧
    unterbleiben156 (some (kt 2026 12 9)) (kt 2026 12 9) false .ja = .offen ∧
    unterbleiben156 (some (kt 2026 12 8)) (kt 2026 12 9) false .ja = .nichtGeregelt ∧
    unterbleiben156 none (kt 2026 12 9) true .ja = .nichtGeregelt ∧
    unterbleiben156 none (kt 2026 12 9) false .offen = .offen ∧
    unterbleiben156 none (kt 2026 12 9) false .nein = .nichtGeregelt := by decide

/-! ## Sätze zu § 157 -/

/-- **§ 157 mit § 45a (für alle Eingaben):** Liegen Antrag und Entscheidung vor dem Beginn der Versteigerung, rechnet § 157 nach beiden Lesarten wie § 45a Abs 1 Satz 1 bei einer Geldforderung (Umfangssatz des Verweises); liegen beide danach, ist die Aufschiebung ausgeschlossen. -/
theorem aufschiebung157_wie_45a (a : Bool) (z v : Wertung) :
    aufschiebung157 true true a z v = some (Zahlungsvereinbarung45a.aufschiebungBeide45a .geldforderung a z v) ∧
    aufschiebung157 false false a z v = some .ausgeschlossen := by
  simp [aufschiebung157, aufschiebungNach157, beide5b]

/-- **§ 157 (Lesarten):** Antrag des Gläubigers vor dem Beginn, Entscheidung danach: nach der Antrags-Lesart aufzuschieben, nach der Entscheidungs-Lesart ausgeschlossen (beide zusammen `offen`); Entscheidung vor einem Antrag nach dem Beginn `none`. -/
theorem aufschiebung157_lesarten :
    aufschiebungNach157 .antrag true false true .nein .ja = some .besteht ∧
    aufschiebungNach157 .entscheidung true false true .nein .ja = some .ausgeschlossen ∧
    aufschiebung157 true false true .nein .ja = some .offen ∧
    aufschiebung157 true true false .ja .ja = some .besteht ∧
    aufschiebung157 true true false .nein .ja = some .nichtGeregelt ∧
    aufschiebung157 false true true .ja .ja = none := by decide

/-! ## Sätze zu § 158 -/

/-- **§ 158 Abs 1 Satz 1:** Hochwasser, alle Voraussetzungen, keine Gefahr: aufzuschieben, ohne Sicherheitsleistung; Gefahr der Uneinbringlichkeit: ‚nicht geregelt‘ (Sicherheitsleistung nach § 158 nicht geregelt); ähnliche Katastrophe mit offener Tragweite: `offen`; anderes Ereignis oder ohne Antrag: ‚nicht geregelt‘. -/
theorem aufschiebung158_beispiele :
    aufschiebung158 true .hochwasser .ja .ja .ja .ja .nein .nein = .besteht ∧
    sicherheitsleistung158 true .hochwasser .ja .ja .ja .ja .nein .nein = .ausgeschlossen ∧
    aufschiebung158 true .hochwasser .ja .ja .ja .ja .nein .ja = .nichtGeregelt ∧
    sicherheitsleistung158 true .hochwasser .ja .ja .ja .ja .nein .ja = .nichtGeregelt ∧
    aufschiebung158 true .pandemie .ja .ja .ja .ja .ja .nein = .nichtGeregelt ∧
    aufschiebung158 true (.aehnlich .offen) .ja .ja .ja .ja .nein .nein = .offen ∧
    sicherheitsleistung158 true (.aehnlich .offen) .ja .ja .ja .ja .nein .nein = .offen ∧
    aufschiebung158 true (.aehnlich .ja) .ja .ja .ja .ja .nein .nein = .besteht ∧
    aufschiebung158 true .anderes .ja .ja .ja .ja .nein .nein = .nichtGeregelt ∧
    aufschiebung158 false .erdbeben .ja .ja .ja .ja .nein .nein = .nichtGeregelt ∧
    aufschiebung158 true .erdbeben .ja .ja .nein .ja .nein .nein = .nichtGeregelt ∧
    aufschiebung158 true .erdbeben .ja .ja .ja .nein .nein .nein = .nichtGeregelt ∧
    aufschiebung158 true .erdbeben .nein .ja .ja .ja .nein .nein = .nichtGeregelt ∧
    aufschiebung158 true .erdbeben .ja .nein .ja .ja .nein .nein = .nichtGeregelt := by decide

/-- **§ 158 Abs 1 Satz 1 (für alle Eingaben):** Wird nach § 158 aufgeschoben, ist keine Sicherheitsleistung aufzuerlegen. -/
theorem sicherheitsleistung158_nie (a : Bool) (k : Katastrophe158) (b s z e g u : Wertung)
    (h : aufschiebung158 a k b s z e g u = .besteht) : sicherheitsleistung158 a k b s z e g u = .ausgeschlossen := by
  simp [sicherheitsleistung158, h, Zahlungsvereinbarung45a.sicherheitsleistung45a]

/-- **§ 158 Abs 1 Satz 2 neben § 45 Abs 3:** Der betreibende Gläubiger ist vor der Entscheidung nach § 158 stets zu vernehmen; nach § 45 Abs 3 wäre bei einem offenkundig unberechtigten Antrag des Verpflichteten nichts geregelt. Der Verpflichtete selbst ist nach Satz 2 nicht zu vernehmen. -/
theorem vernehmung158_und_45 :
    vernehmung158 .betreibenderGlaeubiger = .besteht ∧
    Aufschiebung42.einvernehmung45 false false false .ja = .nichtGeregelt ∧
    Aufschiebung42.einvernehmung45 false false false .nein = .besteht ∧
    vernehmung158 .verpflichteter = .nichtGeregelt ∧ vernehmung158 .sonstiger = .nichtGeregelt := by decide

/-- **§ 158 Abs 2, Jahresende auf einem Feiertag:** Aufschiebungsantrag eingelangt am Montag, 8. 12. 2025; das Jahr endet am Feiertag 8. 12. 2026, offen bis 9. 12. Auf Antrag des Gläubigers bei fortbestehenden Voraussetzungen: am 8. 12. 2026 ‚nicht geregelt‘, am 9. 12. `offen`, am 10. 12. fortzusetzen; ohne Antrag ‚nicht geregelt‘; fallen die Voraussetzungen weg, schon am Tag des Einlangens fortzusetzen; ein Tag davor `none`. -/
theorem fortsetzung158_feiertag :
    jahresEnde158 kalender2026 (kt 2025 12 8) = .offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2026 12 8) true .nein = some .nichtGeregelt ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2026 12 9) true .nein = some .offen ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2026 12 10) true .nein = some .besteht ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2026 12 10) false .nein = some .nichtGeregelt ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2025 12 8) true .ja = some .besteht ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2025 12 8) true .offen = some .offen ∧
    fortsetzung158 kalender2026 (kt 2025 12 8) (kt 2025 12 7) true .ja = none := by
  decide +kernel

/-- **§ 158 Abs 3 (für alle Eingaben):** Kein Kostenersatz zwischen den Parteien, in beide Richtungen, gleich ob verlangt und welcher Posten. -/
theorem kosten158_nie (v : Bool) (p : Posten) (r : Richtung158) : kosten158 v p r = .ausgeschlossen := by
  cases r <;> rfl

end AustrianLawLean.EO.Aufschiebung153
