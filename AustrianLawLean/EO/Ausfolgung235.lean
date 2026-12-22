import AustrianLawLean.EO.Verteilungsbeschluss229
import AustrianLawLean.EO.Wiederversteigerung205
import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.KSchG.Ruecktrittsfolgen

/-!
# Meistbotsrest, Ausfolgung, bücherliche Eintragungen und Rekurs (§§ 235 bis 239 EO)

Wie der Meistbotsrest nach einem erfolgreichen Widerspruch gegen die Anrechnung hereingebracht und verteilt wird (§ 235), wann die Beträge auszufolgen sind und was bis zum Ende eines Rechtsstreits geschieht (§ 236), wann der Ersteher die Einverleibung seines Eigentums und die Löschung der Lasten erreicht (§ 237), für welche Gegenstände das alles gilt (§ 238) und gegen welche Beschlüsse kein Rekurs stattfindet (§ 239). Die Zinsen rechnet `Lasten200.zinsen201`, die Erlagfrist `Saeumnis55a.fristEnde56`, die Verteilung des Rests `Verteilungsbeschluss229.zuweisung233`; die Eintragung baut auf `Wiederversteigerung205.vollzugNach207` und `Versteigerung133.liegenschaft238` auf, der Rekurs auf `Rekurs65.rekurs65`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 235 (`NOR40237109`), § 236 (`NOR40234109`), § 237 (`NOR40237110`), § 238 (`NOR40233749`), § 239 (`NOR40233750`).

Zitate:
* **§ 235 EO:**
  * § 235 Abs 1: „Wenn dem Widerspruch gegen die Anrechnung einer pfandrechtlich sichergestellten Forderung auf das Meistbot in dem Verteilungsbeschluss, in der Entscheidung über einen dagegen erhobenen Rekurs oder in dem über den Widerspruch ergangenen Urteil Folge gegeben wird, hat das Exekutionsgericht sofort nach Eintritt der Rechtskraft dem Ersteher den Auftrag zu erteilen, den Meistbotsrest, welcher dem nicht anrechenbaren Betrag der pfandrechtlich sichergestellten Forderung samt Nebengebühren gleichkommt, sowie dessen gesetzliche Zinsen vom Tag der Erteilung des Zuschlags an binnen der nächsten vierzehn Tage bei Gericht zu erlegen.“
  * § 235 Abs 2 Satz 1: „Auf Grund dieses Auftrages findet nach Ablauf der Frist auf Antrag zur Hereinbringung des restlichen Meistbotes samt Zinsen Exekution auf das Vermögen des Erstehers statt.“
  * § 235 Abs 2 Satz 2: „Zur Antragstellung ist jede der zur Verteilungstagsatzung geladenen Personen berechtigt; der Antrag ist beim Exekutionsgericht zu stellen.“
  * § 235 Abs 3: „Mit dem eingezahlten Meistbotrest ist nach § 233 Abs. 2, zu verfahren.“
* **§ 236 EO:**
  * § 236 Abs 1 Satz 1: „Im Verteilungsbeschluss sind die für den Erlös bezugsberechtigten Personen und die diesen auszufolgenden Beträge anzugeben.“
  * § 236 Abs 1 Satz 2: „Diese Beträge sind nach Eintritt der Rechtskraft den bezugsberechtigten Personen auszufolgen.“
  * § 236 Abs 1 Satz 3: „Diese Verfügungen können auch gesondert getroffen werden.“
  * § 236 Abs 2: „Wegen Bewirkung der angeordneten zinstragenden Anlegung ist in Ermanglung einer anderweitigen Einigung unter den Personen, welchen diese Beträge oder deren Zinsen bestimmt sind, vom Exekutionsgericht das Geeignete zu veranlassen (§ 77).“
  * § 236 Abs 3: „Soweit der Verteilungsbeschluss wegen eines anhängigen Rechtsstreites nicht ausgeführt werden kann, bleiben die entsprechenden Beträge bis zur rechtskräftigen Entscheidung in gerichtlicher Verwahrung.“
* **§ 237 EO:**
  * § 237 Abs 1: „Die bücherliche Einverleibung seines mit dem Zuschlag erworbenen Eigentumsrechts an der versteigerten Liegenschaft, die Übertragung der mit dem Eigentum an der Liegenschaft verbundenen bücherlichen Rechte, die Löschung der Anmerkung der Versteigerung, der Zuschlagserteilung und aller übrigen auf das Versteigerungsverfahren bezüglichen bücherlichen Anmerkungen kann vom Ersteher unter Nachweis der rechtzeitigen und ordnungsmäßigen Erfüllung aller Versteigerungsbedingungen schon vor Erledigung der Meistbotsverteilung beim Exekutionsgericht angesucht werden.“
  * § 237 Abs 2 Satz 1: „Das Gericht kann, falls es ihm zur Klarstellung und insbesondere zur Ergänzung der vorgelegten Beweise notwendig erscheint, vor Bewilligung des Ansuchens den betreibenden Gläubiger und die an der Liegenschaft dinglich Berechtigten oder einzelne dieser Personen einvernehmen; diese Einvernehmung geschieht auf Kosten des Erstehers.“
  * § 237 Abs 2 Satz 2: „Wenn dies zur Wahrung der Rechte der genannten Personen zweckmäßiger ist, kann das Gericht statt deren Einvernehmung anordnen, dass sie von der Bewilligung des Ansuchens verständigt werden.“
  * § 237 Abs 2 Satz 3: „Bei Bewilligung des Ansuchens hat das Gericht zugleich das Erforderliche wegen Vollzuges der bücherlichen Eintragungen zu verfügen.“
  * § 237 Abs 3: „Die Löschung der auf der versteigerten Liegenschaft eingetragenen, vom Ersteher nicht übernommenen Lasten und Rechte kann erst nach Rechtskraft des Verteilungsbeschlusses vom Exekutionsgericht auf Antrag des Erstehers bewilligt werden; mit diesem Antrag kann das im ersten Absatze bezeichnete Begehren verbunden werden.“
* **§ 238 EO:**
  * § 238: „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsversteigerung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden.“
* **§ 239 EO:**
  * § 239 Abs 1 Satz 1: „Ein Rekurs findet nicht statt gegen Beschlüsse, durch welche:“
  * § 239 Abs 1 Z 1: „Wiederkaufsberechtigte und Pfandgläubiger von der Bewilligung der Versteigerung verständigt werden oder die bücherliche Anmerkung der Einleitung des Versteigerungsverfahrens angeordnet wird;“
  * § 239 Abs 1 Z 2: „gemäß §§ 134 und 140 die Beschreibung und Schätzung der zu versteigernden Liegenschaft und des Liegenschaftszubehörs angeordnet wird; die Zahl der zur Schätzung beizuziehenden Sachverständigen bestimmt und die Sachverständigen ernannt werden;“
  * § 239 Abs 1 Z 3: „zufolge § 142 bestimmt wird, dass eine neuerliche Beschreibung oder Schätzung nicht stattzufinden habe;“
  * § 239 Abs 1 Z 4: „der Versteigerungstermin bestimmt wird;“
  * § 239 Abs 1 Z 5: „nach § 190 die Verwaltung der versteigerten Liegenschaft angeordnet wird;“
  * § 239 Abs 1 Z 6: „die Aufschiebung der Schätzungsvornahme im Sinne des § 156 verfügt wird;“
  * § 239 Abs 1 Z 7: „zu den Bewertungen im Meistbotsverteilungsverfahren Sachverständige beigezogen werden;“
  * § 239 Abs 1 Z 8: „wegen rechtskräftiger Einstellung oder wegen Durchführung des Versteigerungsverfahrens die Löschung der dieses Verfahren betreffenden bücherlichen Anmerkungen verfügt wird.“
  * § 239 Abs 2 Satz 1: „Gegen die während des Versteigerungstermins und während der Verteilungstagsatzung gefassten und verkündeten Beschlüsse ist ein abgesonderter Rekurs nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 235 (0 Treffer), § 236 (9 Treffer), § 237 (46 Treffer; nur die ersten zehn gespeichert und gelesen), § 238 (7 Treffer), § 239 (44 Treffer; nur die ersten zehn gespeichert und gelesen). Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den gespeicherten Treffern: keine.

Frühere Fassungen: Bis 30. 6. 2021 lauteten § 235 (`NOR40009604`), § 236 (`NOR40009605`), je in Kraft ab 1. 10. 2000, und § 237 (`NOR12021160`, in Kraft ab 1. 8. 1989) wie heute. § 238 (`NOR40009606`, 1. 10. 2000 bis 30. 6. 2021) hatte zwei Absätze: ‚(1) Soweit das Gesetz nicht unterscheidet, sind dessen Bestimmungen über die Versteigerung von Liegenschaften auch auf die Versteigerung von einzelnen Liegenschaftsantheilen zu beziehen, auf welche Execution geführt wird. (2) Wird auf eine Liegenschaft Exekution geführt, die in ein öffentliches Buch nicht eingetragen ist, so gelten hiefür die Bestimmungen über Superädifikate sinngemäß.‘ Davor (`NOR12021161`, 1. 1. 1898 bis 30. 9. 2000) nur der heutige Abs 1. § 239 (`NOR40009607`, 1. 10. 2000 bis 30. 6. 2021) nannte in Z 5 ‚§. 158‘ (heute § 190) und in Z 6 ‚§. 202‘ (heute § 156); bis 30. 9. 2000 (`NOR12021162`, ab 1. 8. 1989) regelte Abs 3 den weiteren Rekurs gegen Entscheidungen über Rekurse wider den Verteilungsbeschluss. Die Paragraphenzahlen der §§ 235 bis 239 sind durch BGBl. I Nr. 86/2021 nicht geändert.

Rechtssätze im Wortlaut:
* § 236, OGH **RS0003433** (`ECLI:AT:OGH0002:1990:RS0003433`, 3Ob127/90; 3Ob2/95 (3Ob3/95, 3Ob1006/95); 3Ob25/06g; 6Ob191/07t; 8Ob104/18d; 2018-11-26): »Auch wenn das Erstgericht unter Verletzung der Vorschrift des § 236 Abs 1 EO das Meistbot schon vor Eintritt der Rechtskraft des Verteilungsbeschlusses aufgefolgt hat, kann dieser von der Rechtsmittelinstanz noch abgeändert werden.« Einordnung: Ergänzt § 236 Abs 1 Satz 2 (siehe Spannungen); gerechnet in `ausfolgungNach236`.
* § 236, OGH **RS0003005** (`ECLI:AT:OGH0002:1988:RS0003005`, 3Ob24/88; 3Ob109/90; 3Ob33/01a; 3Ob23/18f; 2018-06-27): »Vor der Verfügung über den angelegten Barbetrag (§ 224 Abs2 EO) ist eine Nachtragsverteilung nach den Vorschriften der §§ 209 ff EO durchzuführen. Es ist daher eine Tagsatzung anzuberaumen, zu der allerdings neben dem Verpflichteten nicht alle Buchberechtigten, sondern nur jene zu laden sind, die Anspruch auf diese Verteilungsmasse erheben könnten. Die Auszahlung an den Berechtigten darf erst nach Rechtskraft eines zu erlassenden ergänzenden Verteilungsbeschlusses angeordnet werden. Der zinstragend angelegte Betrag darf dem Gläubiger der durch das Höchstbetragspfandrecht gesicherten Forderung nur dann zur Berichtigung durch Barzahlung zugewiesen werden, wenn er spätestens bei der anzuberaumenden Verteilungstagsatzung den Bestand der gesicherten Forderung in der entsprechenden Höhe nachweist.« Einordnung: Auszahlung erst nach Rechtskraft (Nachtragsverteilung) wie RS0003433; gerechnet in `ausfolgungNach236`. Die Nachtragsverteilung nach § 224 ist hier nicht modelliert.
* § 236, OGH **RS0003344** (`ECLI:AT:OGH0002:1980:RS0003344`, 3Ob75/80; 1Ob222/13y; 2014-02-27): »Das Rechtsverhältnis kraft dessen das Gericht (bzw. der Staat durch das Gericht) das Meistbot verwahrt, ist kein privatrechtliches, sondern ein öffentlich-rechtliches. Denn die Verwahrung erfolgt kraft des Gesetzes und nicht kraft eines Privatrechtsgeschäftes und nicht um ihrer selbst, also eines privaten Zweckes willen, sondern nur zum Zwecke der Verteilung an die Anspruchsberechtigten, also behufs Erfüllung einer öffentlich-rechtlichen Pflicht.« Einordnung: Öffentlich-rechtliche Verwahrung; nicht modelliert.
* § 236, OGH **RS0002186** (`ECLI:AT:OGH0002:1983:RS0002186`, 3Ob36/83; 3Ob85/83; 3Ob62/85; 3Ob71/88; 3Ob26/88 (3Ob27/88); 3Ob127/89 (3Ob128/89 - 3Ob133/89); 3Ob53/93 (3Ob54/93); 3Ob162/94; 3Ob11/95; 3Ob55/97b; 3Ob2019/96z; 3Ob228/98w; 3Ob228/07m; 3Ob7/09i; 2009-03-25): »Ein Zuspruch der mit dem Einschreiten im Meistbotsverteilungsverfahren verbundenen Kosten, also auch der Kosten eines Rechtsmittels, findet nicht statt (JB 201).« Einordnung: Kosten im Verteilungsverfahren; nicht modelliert.
* § 236, OGH **RS0003038** (`ECLI:AT:OGH0002:1975:RS0003038`, 3Ob62/75 (3Ob69/75); 3Ob2/95 (3Ob3/95, 3Ob1006/95); 1995-06-14): »Das Verteilungsverfahren ist beendet, wenn der Erlös nach dem Ergebnis der mündlichen Verhandlung mit Verteilungsbeschluß (§ 229 EO) verteilt wurde, der Verteilungsbeschluß gegenüber den am Verteilungsverfahren beteiligten Personen in Rechtskraft erwachsen und hierauf im Sinne § 236 Abs 1 EO ausgeführt worden ist, der Erlös daher dem Exekutionsgericht nicht mehr zur Verfügung steht. Ein Verteilungsverfahren ist auch dann als beendet anzusehen, wenn ein nach § 209 Abs 2 EO Teilnahmeberechtigter zur Verteilungstagsatzung nicht geladen und ihm daher auch der Verteilungsbeschluß nicht zugestellt worden war.« Einordnung: Ende des Verteilungsverfahrens; nicht modelliert.
* § 236, OGH **RS0013499** (`ECLI:AT:OGH0002:1993:RS0013499`, 3Ob128/93 (3Ob129/93); 1993-10-20): »Nur ein Rechtsstreit, der auf Grund einer wegen eines Widerspruches erhobenen Klage anhängig ist, führt zur gerichtlichen Verwahrung des zugewiesenen Betrages.« Einordnung: Schränkt § 236 Abs 3 ein (siehe Spannungen); gerechnet in `verwahrungNach236`.
* § 236, OGH **RS0003341** (`ECLI:AT:OGH0002:1986:RS0003341`, 3Ob97/86; 1986-12-17): »Gegen eine Auszahlungsanordnung nach § 236 EO ist der Rekurs zulässig, wenn etwa angeführt wird, daß die Auszahlungsanordnung nicht mit dem Verteilungsbeschluß oder den Ergebnissen eines Rechtsstreites über einen Widerspruch übereinstimme, oder von einer von allen Beteiligten ausdrücklich und übereinstimmend anerkannten Neuregelung abweiche.« Einordnung: Rekurs gegen die Auszahlungsanordnung; § 239 schließt ihn nicht aus (`rekurs239 .sonstiger`: ‚nicht geregelt‘), die Gründe sind nicht modelliert.
* § 236, OGH **RS0003342** (`ECLI:AT:OGH0002:1986:RS0003342`, 3Ob97/86; 1986-12-17): »Auf Änderungen der Sachlage nach Fassung des Verteilungsbeschlusses könnte ausnahmsweise nur dann eingegangen werden, wenn alle Beteiligten einer geänderten Ausführung des Verteilungsbeschlusses ausdrücklich zustimmen (vgl RZ 1937,424).« Einordnung: Abweichende Ausführung nur mit Zustimmung aller; nicht modelliert.
* § 236, OGH **RS0003827** (`ECLI:AT:OGH0002:1979:RS0003827`, 3Ob14/79; 1979-02-14): »Für den Ausfolgungsbeschluß ist nur der Inhalt des rechtskräftigen Verteilungsbeschlusses massgebend. Er bindet das Gericht und die Parteien.« Einordnung: Bindung an den rechtskräftigen Verteilungsbeschluss; nicht modelliert.
* § 237, OGH **RS0002942** (`ECLI:AT:OGH0002:1979:RS0002942`, 1Ob757/78; 1Ob771/82; 9Ob288/99i; 6Ob158/99z; 7Ob37/08d; 10Ob8/23h; 5Ob52/24v; 2025-04-02): »Der unredliche Ersteher hat nach anerkannten Rechtsgrundsätzen, auch wenn er sich auf den Grundbuchsstand zu berufen vermag, keinen Anspruch auf Schutz. Da aber im Zweifel die Vermutung für die Redlichkeit des Besitzes streitet, enthebt dies den Erwerber des Nachweises seines guten Glaubens und bürdet die Beweislast diesbezüglich demjenigen auf, der aus der Unredlichkeit Rechte für sich ableiten will.« Einordnung: Redlichkeit des Erstehers; nicht modelliert.
* § 237, OGH **RS0112395** (`ECLI:AT:OGH0002:1999:RS0112395`, 3Ob96/99k; 3Ob204/07g; 5Ob180/22i; 2022-12-05): »Der Eigentümer hat grundsätzlich das Recht, sich gegen unzulässige Eintragungen auf der ihm zugeschriebenen Grundbuchseinlage zur Wehr zu setzen (hier gegen die Löschung von Lasten gemäß § 237 EO).« Einordnung: Recht des Eigentümers gegen unzulässige Löschungen nach § 237; nicht modelliert.
* § 237, OGH **RS0120967** (`ECLI:AT:OGH0002:2006:RS0120967`, 5Ob71/06m; 8Ob40/21x; 2022-05-25): »Die freihändige Veräußerung im Konkurs durch den Masseverwalter bewirkt keinen Vorkaufsfall. Das Vorkaufsrecht erlischt jedenfalls mit der Rechtskraft des Beschlusses über die Genehmigung des Kaufvertrages mit dem Dritten durch das Konkursgericht.« Einordnung: Anderer Inhalt: freihändige Veräußerung im Konkurs und Vorkaufsrecht; nicht modelliert.
* § 237, OGH **RS0002739** (`ECLI:AT:OGH0002:1987:RS0002739`, 1Ob679/86; 3Ob89/87; 2Ob72/00b; 3Ob183/07v; 3Ob25/09m; 3Ob114/10a; 3Ob177/11t; 9Ob7/12p; 3Ob89/20i; 2020-09-23): »Für den Umfang des Eigentumserwerbes durch Zuschlag ist in erster Linie der Inhalt der Versteigerungsbedingungen und des Versteigerungsediktes maßgebend. Sind die Grenzen nicht beschrieben und weichen außerhalb des Geltungsbereiches des Vermessungsgesetz die natürlichen Grenzen von den Mappengrenzen ab, erwirbt der Ersteher Eigentum in dem Umfang, in dem der Verpflichtete das Grundstück besaß oder zu besitzen berechtigt war.« Einordnung: Umfang des Eigentumserwerbs durch Zuschlag; nicht modelliert.
* § 237, OGH **RS0003375** (`ECLI:AT:OGH0002:1924:RS0003375`, 3Ob751/24; 3Ob532/83 (3Ob533/83 -3Ob538/83); 5Ob683/83; 3Ob504/90; 5Ob18/91; 5Ob56/91; 3Ob112/92 (3Ob113/92); 3Ob172/94; 2Ob142/07g; 5Ob95/09w; 3Ob50/09p; 3Ob208/10z; 1Ob253/11d; 1Ob90/13m; 2Ob108/13s; 3Ob89/20i; 2020-09-23): »Durch den Zuschlag erwirbt der Ersteher sofort Eigentum.« Einordnung: Eigentumserwerb mit dem Zuschlag; nicht modelliert.
* § 237, OGH **RS0123680** (`ECLI:AT:OGH0002:2008:RS0123680`, 7Ob37/08d; 5Ob95/09w; 5Ob81/10p; 1Ob253/11d; 3Ob188/12m; 5Ob142/13p; 1Ob244/14k; 5Ob115/18z; 2018-07-18): »Der Ersteher erwirbt die vollen Eigentumsbefugnisse mit Rechtskraft der Erteilung des Zuschlags und Erfüllung der Versteigerungsbedingungen. Er ist dann auch zur Räumungsklage gegen einen vom Verpflichteten verschiedenen Dritten legitimiert.« Einordnung: Volle Eigentumsbefugnisse mit Rechtskraft des Zuschlags und Erfüllung der Bedingungen; nicht eigens gerechnet (vgl. RS0008292 in `einverleibungNach237`).
* § 237, OGH **RS0108053** (`ECLI:AT:OGH0002:1997:RS0108053`, 3Ob2418/96a; 3Ob289/97i; 3Ob96/99k; 3Ob226/07t; 3Ob43/18x; 2018-06-27): »Für den Rekurs gegen einen Beschluß nach § 237 EO gelten nicht die Bestimmungen des GBG, sondern diejenigen der EO (so schon SZ 66/87).« Einordnung: Rekurs gegen einen Beschluss nach § 237 nach der EO; gerechnet über `rekursMit239` mit `Rekurs65.rekurs65`.
* § 237, OGH **RS0122434** (`ECLI:AT:OGH0002:2007:RS0122434`, 3Ob95/07b; 5Ob138/08t; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Der Zuschlag an den Ersteher lässt die im Grundbuch einverleibten Dienstbarkeiten unberührt, wenn sie vom Ersteher nach § 150 EO ohne Anrechnung auf das Meistbot zu übernehmen sind oder sonst (mit Anrechnung) im Meistbot volle Deckung finden.« Einordnung: Wirkung des Zuschlags auf übernommene Dienstbarkeiten (§ 150); für übernommene Lasten sagt § 237 Abs 3 nichts (`loeschung237`); nicht eigens gerechnet.
* § 237, OGH **RS0008292** (`ECLI:AT:OGH0002:1993:RS0008292`, 5Ob7/93; 5Ob63/94; 5Ob74/94; 5Ob2407/96y; 5Ob95/09w; 5Ob97/11t; 5Ob142/13p; 5Ob62/15a; 2015-03-24): »Neben der Erfüllung aller Versteigerungsbedingungen ist vom Ersteher auch zu verlangen, dass er die Rechtskraft der Zuschlagserteilung urkundlich belegt, wenn er vor der bücherlichen Einverleibung seines Eigentums um eine Ranganmerkung für die beabsichtigte Veräußerung ansucht. Erst die Erfüllung dieser Eintragungsvoraussetzungen würde dem Ersteher gemäß §§ 156 Abs 2, 237 Abs 1 EO die Verbücherung seines unbedingten Eigentumsrechtes ermöglichen.« Einordnung: Ergänzt § 237 Abs 1 (siehe Spannungen); gerechnet in `einverleibungNach237` über `Wiederversteigerung205.vollzugNach207`.
* § 237, OGH **RS0003454** (`ECLI:AT:OGH0002:1983:RS0003454`, 3Ob85/83; 3Ob17/88; 7Ob37/08d; 3Ob25/09m; 3Ob102/09k; 2009-06-23): »Wurde der Überbau nach den Versteigerungsbedingungen und dem Versteigerungsedikt mitversteigert, erwirbt auch in diesem Falle der Ersteher durch den Zuschlag das Eigentum auch am Überbau.« Einordnung: Anderer Inhalt: Eigentum am mitversteigerten Überbau; nicht modelliert.
* § 238, OGH **RS0117432** (`ECLI:AT:OGH0002:2003:RS0117432`, 3Ob113/02t; 3Ob98/04i; 2004-10-20): »Die Exekution auf Miteigentumsanteile an Superädifikaten ist seit der EO-Novelle 2000, wie aus § 238 Abs 1 EO abzuleiten ist, durch Zwangsversteigerung zu führen.« Einordnung: Frühere Fassung: nennt ‚§ 238 Abs 1 EO‘ der Fassung `NOR40009606` (1. 10. 2000 bis 30. 6. 2021; Abs 1 Liegenschaftsanteile, Abs 2 nicht verbücherte Liegenschaften wie Superädifikate). Der Inhalt (Zwangsversteigerung von Anteilen an Superädifikaten) deckt sich mit dem geltenden § 238, der Anteile und Superädifikate in einem Satz nennt; nicht eigens gerechnet (`Versteigerung133.liegenschaft238`).
* § 238, OGH **RS0004197** (`ECLI:AT:OGH0002:1985:RS0004197`, 5Ob548/85; 3Ob6/96; 3Ob2305/96h; 3Ob113/02t; 2003-01-29): »Die Exekution wegen Geldforderungen auf Miteigentumsanteile des Verpflichteten an Superädifikaten ist nach den Vorschriften der §§ 331 ff EO zu führen.« Einordnung: Frühere Rechtslage, anderer Inhalt: Exekution auf Anteile an Superädifikaten nach §§ 331 ff (vor BGBl. I Nr. 59/2000, § 238 in der Fassung `NOR12021161`); keine Sicht des geltenden Rechts.
* § 238, OGH **RS0002867** (`ECLI:AT:OGH0002:1991:RS0002867`, 3Ob115/91 (3Ob116/91, 3Ob117/91); 1991-11-27): »Dem betreibenden Gläubiger steht es frei, auch nur die Versteigerung eines (ganzen) Anteiles eines Miteigentümers zu verlangen, selbst wenn der Titel auch gegen weitere oder alle Miteigentümer vorliegt und er daher die Versteigerung aller idellen Anteile und damit der ganzen Liegenschaft betreiben könnte.« Einordnung: Versteigerung einzelner Anteile; zu § 238 in der Fassung `NOR12021161` (bis 30. 9. 2000; nur Liegenschaftsanteile), inhaltlich vom geltenden § 238 erfasst; nicht modelliert.
* § 238, OGH **RS0002462** (`ECLI:AT:OGH0002:1991:RS0002462`, 3Ob115/91 (3Ob116/91, 3Ob117/91); 1991-11-27): »Dem Eigentümer eines Anteils, mag er auch als Verpflichteter Partei des gemeinsam geführten Exekutionsverfahrens sein, fehlt eine Beschwer, wenn ein fremder Anteil mit einem zu geringen oder zu hohen Wert geschätzt und entsprechend ausgeboten wird.« Einordnung: Beschwer des Anteilseigentümers; wie RS0002867 zur Fassung `NOR12021161`; nicht modelliert.
* § 238, OGH **RS0001449** (`ECLI:AT:OGH0002:1991:RS0001449`, 3Ob115/91 (3Ob116/91, 3Ob117/91); 1991-11-27): »Steht die in Exekution gezogene Liegenschaft im Miteigentum von Ehegatten, so hindert die Aufschiebung der Exekution bloß auf den Hälfteanteil des Mannes die Verwertung des Hälfteanteils der Frau nicht, sondern es ist mit dieser nicht aufgeschobenen Exekution fortzufahren, und der Mann kann auf das Vorgehen bei der Verwertung des anderen Anteils nicht Einfluß nehmen, soweit die Wirkungen dieser Zwangsvollstreckung ihn nicht unmittelbar in seinen Rechten betreffen (hier: Einwendungen des Ehemannes gegen die Bestimmung des Schätzwertes der anderen Liegenschaftshälfte zurückgewiesen).« Einordnung: Aufschiebung bei einem Anteil; wie RS0002867 zur Fassung `NOR12021161`; nicht modelliert.
* § 238, OGH **RS0001059** (`ECLI:AT:OGH0002:1991:RS0001059`, 3Ob115/91 (3Ob116/913Ob117/91); 1991-11-27): »Wird in einem Exekutionsverfahren gegen mehrere oder alle Miteigentümer die Exekution durch Zwangsversteigerung ihrer Anteile betrieben, so bleibt doch die Versteigerung jedes einzelnen Anteils insoweit selbständig, daß die Einstellung oder Aufschiebung der Exekution nicht der Fortgang des Verfahrens gegen die Verpflichteten hindert, bei denen Gründe für die Einstellung oder Aufschiebung der Exekution fehlen oder nicht geltend gemacht werden.« Einordnung: Selbständigkeit der Versteigerung jedes Anteils; wie RS0002867 zur Fassung `NOR12021161`; nicht modelliert.
* § 238, OGH **RS0003255** (`ECLI:AT:OGH0002:1975:RS0003255`, 3Ob231/75; 3Ob71/88; 1988-05-18): »Mangels abweichender Anträge ist im Verteilungsverfahren die Vorschrift des § 222 Abs 2 EO (§ 238 EO) bei Berechnung der Zuweisungsbeträge analog anzuwenden.« Einordnung: § 222 Abs 2 analog bei Anteilen; zur Fassung `NOR12021161`; nicht modelliert.
* § 239, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 3Ob127/84; 2Ob672/84; 3Ob134/84; 6Ob504/85; 3Ob16/85; 3Ob28/85; 3Ob1020/85; 3Ob1024/85; 3Ob1022/85; 3Ob84/85; 3Ob101/85; 3Ob94/85; 3Ob95/85; 3Ob126/85; 3Ob130/85; 3Ob18/86; 3Ob8/86; 3Ob49/86; 3Ob54/86 (3Ob55/86); 8Ob600/86; 8Ob596/86; 3Ob80/86; 3Ob69/86; 3Ob99/86; 3Ob127/86; 3Ob26/87; 3Ob121/86; 3Ob9/87; 3Ob25/87; 2Ob590/87; 3Ob18/87; 7Ob562/87; 3Ob64/87; 3Ob40/87; 3Ob79/87; 3Ob101/87; 3Ob121/87; 3Ob109/87; 1Ob701/87; 3Ob138/87; 3Ob157/87; 3Ob67/88; 3Ob8/88; 3Ob86/88; 3Ob124/88; 5Ob613/88; 7Ob651/88; 3Ob117/88 (3Ob118/88); 3Ob25/89; 3Ob31/89; 8Ob515/89; 3Ob20/90; 8Ob513/90; 1Ob541/90; 3Ob61/90; 3Ob140/90; 3Ob85/91 (3Ob86/91); 3Ob76/91; 3Ob38/92; 3Ob30/92; 3Ob47/92; 3Ob55/92; 3Ob58/92; 3Ob67/92; 3Ob4/93 (3Ob5/93); 3Ob16/93; 3Ob44/93; 3Ob202/93; 3Ob181/93 (3Ob185/93); 3Ob9/94; 3Ob53/94; 3Ob179/94; 3Ob5/95; 1Ob2082/96z; 3Ob2272/96f; 3Ob141/98a; 3Ob216/98f; 3Ob340/99t; 3Ob125/01f; 3Ob127/01z; 3Ob45/03v; 3Ob191/03i; 3Ob77/04a; 3Ob189/04x; 3Ob205/04z; 3Ob195/04d; 3Ob38/05t; 3Ob284/04t; 3Ob126/06k; 3Ob140/06v (3Ob141/06s); 3Ob189/06z; 3Ob199/06w; 3Ob277/08v; 3Ob43/09h; 3Ob116/09v; 3Ob225/09y; 3Ob22/10x; 3Ob123/10z; 3Ob222/10h; 4Ob189/10p; 3Ob24/11t; 3Ob52/11k (3Ob53/11g); 1Ob79/11s; 3Ob64/11z; 3Ob85/11p; 3Ob73/11y; 3Ob61/11h; 3Ob133/11x; 3Ob16/12t; 3Ob89/12b; 3Ob120/12m; 3Ob121/12h; 3Ob17/13s; 3Ob8/13t; 3Ob100/14y; 3Ob146/14p; 3Ob199/15h; 3Ob18/16t; 3Ob196/16v; 3Ob253/16a; 3Ob254/16y; 3Ob111/17w; 3Ob74/18f; 3Ob23/18f; 3Ob169/20d; 4Ob126/21i (4Ob127/21m; 4Ob128/21h); 10Ob4/24x; 3Ob118/25m; 3Ob120/25f; 3Ob126/25p; 3Ob11/26b; 3Ob35/26g; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob24/26i; 3Ob167/26v; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren. Auch wenn man aus § 65 EO ableiten könnte, dass die Frage, ob wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse das Rechtsmittel des Rekurses zulässig ist oder nicht, nur in der EO selbst und nicht gemäß § 78 EO, § 514 f ZPO auch in der ZPO geregelt sein kann, kommt man zum Ergebnis der Geltung des § 528 ZPO; denn durch die Bestimmungen der §§ 83 Abs 3, 239 Abs 3 EO ist klargestellt, dass die EO selbst von der Geltung des § 528 ZPO auch ohne Heranziehung des § 78 EO ausgeht.« Einordnung: Geltung des § 528 ZPO im Exekutionsverfahren; nicht modelliert. Der Hinweis auf ‚§ 239 Abs 3 EO‘ betrifft die Fassung `NOR12021162` (1. 8. 1989 bis 30. 9. 2000); Abs 3 ist seit BGBl. I Nr. 59/2000 aufgehoben.
* § 239, OGH **RS0116626** (`ECLI:AT:OGH0002:2002:RS0116626`, 3Ob178/02a; 3Ob45/26b; 3Ob180/25d; 2026-03-25): »Die Anordnung der Anmerkung der Einleitung des Versteigerungsverfahrens, aber auch der Hinweis, dass die Zwangsversteigerung zur Hereinbringung einer pfandrechtlich bereits sichergestellten Forderung geführt wird, und auch dessen Unterbleiben sind gemäß §239 Abs 1 Z1 zweiter Halbsatz EO unanfechtbar. Ein Rechtsmittel gegen einen solchen Beschluss ist in jedem Fall und daher auch dann unzulässig, wenn es darum geht, in welchem Rang die Anmerkung einzutragen ist.« Einordnung: Ergänzt § 239 Abs 1 Z 1 (siehe Spannungen); gerechnet in `rekursNach239`.
* § 239, OGH **RS0003381** (`ECLI:AT:OGH0002:1967:RS0003381`, 5Ob169/67 (5Ob170/67; 5Ob228/67; 5Ob229/67); 5Ob240/67 (5Ob241/67); 5Ob159/73; 8Ob39/90; 8Ob9/92; 8Ob2114/96g; 9Ob2048/96h; 8Ob215/00a; 8Ob270/00i; 8Ob128/02k; 8Ob20/03d; 8Ob145/03m; 8Ob87/05k; 5Ob71/06m; 8Ob45/07m; 8Ob68/07v; 8Ob108/07a; 9Ob17/15p; 3Ob167/16d; 3Ob14/17f; 8Ob86/18g; 8Ob43/19k; 8Ob26/21p; 8Ob130/23k; 8Ob51/24v; 2024-08-26): »Bei außergerichtlicher Verwertung von Gegenständen einer besonderen Masse (Absonderungsrechte!) bleibt der Konkurskommissär für die Verteilung des Erlöses zuständig. Auf die Verteilung des Erlöses sind die Verteilungsvorschriften der EO anzuwenden. Die Rekursfrist beträgt acht Tage.« Einordnung: Verteilung durch den Konkurskommissär, Rekursfrist; nicht modelliert.
* § 239, OGH **RS0003380** (`ECLI:AT:OGH0002:1973:RS0003380`, 3Ob30/73; 3Ob108/78; 3Ob2026/96d; 3Ob184/01g; 3Ob99/02h; 3Ob90/02k; 3Ob28/04w; 3Ob318/05v; 3Ob278/07i; 8Ob86/18g; 8Ob130/23k; 2024-05-22): »Für die Berechnung der einzelnen in Beschwerde gezogenen Zuweisungen durch den Meistbotsverteilungsbeschluss sind mehrere Zuweisungen nur zusammenzurechnen, wenn sie in einem tatsächlichen oder rechtlichen Zusammenhang stehen. Ansprüche verschiedener Gläubiger können ebensowenig zusammengerechnet werden wie Ansprüche eines einzelnen Gläubigers, wenn dessen Forderungen auf verschiedenen Rechtstiteln beruhen.« Einordnung: Zusammenrechnung für den Beschwerdegegenstand; nicht modelliert.
* § 239, OGH **RS0003389** (`ECLI:AT:OGH0002:1984:RS0003389`, 3Ob189/83; 3Ob111/84; 3Ob122/84; 3Ob133/84; 3Ob53/85; 3Ob28/85; 3Ob56/85; 3Ob130/85; 3Ob122/85; 3Ob134/87; 3Ob97/89 (3Ob98/89 -3Ob100/89); 3Ob127/89 (3Ob128/89 -3Ob133/89); 3Ob120/89 (3Ob121/89); 3Ob90/90; 3Ob1032/90; 3Ob1090/90 (3Ob1091/90); 5Ob84/91; 3Ob43/92; 3Ob20/94; 3Ob22/95; 3Ob1013/95; 3Ob73/95; 3Ob23/97x; 3Ob47/95; 4Ob5/98h; 3Ob134/98x; 2Ob169/00t; 3Ob213/01x; 3Ob144/03b; 3Ob138/05y; 3Ob113/08a; 3Ob236/08i; 3Ob123/19p; 5Ob34/21t; 2021-04-08): »Es besteht auch bei den Nebengebühren kein Anlass, von der bisher herrschenden Auffassung abzugehen, dass auch bei der Beurteilung, ob der Beschwerdegegenstand die in § 528 Abs 1 Z5 ZPO genannte Wertgrenze übersteigt, die Nebengebühren nicht zu berücksichtigen sind (Ablehnung der Kritik Hoyers).« Einordnung: Nebengebühren beim Beschwerdegegenstand; nicht modelliert.
* § 239, OGH **RS0053201** (`ECLI:AT:OGH0002:1995:RS0053201`, 3Ob1013/95; 3Ob49/95; 3Ob2/95 (3Ob3/95, 3Ob1006/95); 3Ob2222/96b; 3Ob134/98x; 3Ob252/02h; 3Ob90/02k; 3Ob28/04w; 3Ob254/04f; 3Ob318/05v; 3Ob278/07i; 3Ob193/12x; 8Ob86/18g; 2018-06-25): »Im Meistbotsverteilungsverfahren nach Zwangsversteigerung einer Liegenschaft ist Entscheidungsgegenstand des Rekursgerichtes der mit einem bestimmten Geldbetrag behauptete Teilnahmeanspruch des auf das Meistbot Verwiesenen. Geht es um den Rang von Zinsen, ist § 54 Abs 2 JN nicht anzuwenden, Zinsenbeträge sind vielmehr Teil des Entscheidungsgegenstandes.« Einordnung: Entscheidungsgegenstand im Verteilungsverfahren; nicht modelliert.
* § 239, OGH **RS0118674** (`ECLI:AT:OGH0002:2004:RS0118674`, 3Ob208/03i; 3Ob102/09k; 3Ob162/10k; 3Ob91/11w; 3Ob61/12k; 3Ob228/16z; 3Ob95/18v; 2018-05-23): »Wenn auch die Höhe des Schätzwerts mit einem Rekurs gegen das Versteigerungsedikt grundsätzlich nicht bekämpft werden kann, so kann doch mit einen solchen Rekurs insb die Verletzung des rechtlichen Gehörs durch Unterlassung der Aufforderung zur Geltendmachung von Einwendungen gegen den Schätzwert gemäß § 144 EO geltend gemacht werden.« Einordnung: Rekurs gegen das Versteigerungsedikt; nicht modelliert.
* § 239, OGH **RS0002344** (`ECLI:AT:OGH0002:1950:RS0002344`, 3Ob618/50; 1Ob529/53; 3Ob702/53; 3Ob797/53; 7Ob142/55; 3Ob88/58 (3Ob89/58); 3Ob443/59; 4Ob332/61; 3Ob94/65; 3Ob100/65; 3Ob125/65; 3Ob160/65; 4Ob317/69; 3Ob65/70; 3Ob223/73; 3Ob82/74; 3Ob159/75; 3Ob157/75; 3Ob9/76; 3Ob22/77; 3Ob122/77; 4Ob501/78; 3Ob79/81; 4Ob391/82; 3Ob24/83; 4Ob318/83; 3Ob155/82; 3Ob145/83; 3Ob26/84; 3Ob19/85; 3Ob50/85; 3Ob86/85; 3Ob24/86; 3Ob8/91; 3Ob10/95; 7Ob2145/96h; 3Ob176/98y; 3Ob42/08k; 3Ob156/11d; 3Ob199/12d; 2012-12-19): »Im Exekutionsverfahren sind Aufhebungsbeschlüsse ohne Rechtskraftvorbehalt auch dann unanfechtbar, wenn sie keinen Auftrag zur Verfahrensergänzung enthalten (auch wenn es sich um einen Meistbotsverteilungsbeschluss handelt).« Einordnung: Unanfechtbarkeit von Aufhebungsbeschlüssen ohne Rechtskraftvorbehalt; nicht modelliert.
* § 239, OGH **RS0002693** (`ECLI:AT:OGH0002:1976:RS0002693`, 3Ob56/76; 3Ob180/82; 3Ob110/06g; 3Ob91/11w; 2011-08-24): »Die Rechtsmittelbeschränkung des § 239 Abs 1 Z 3 EO gilt nicht für Fälle, in welchen die Zugrundelegung einer anderen Schätzung gegen § 142 EO verstößt.« Einordnung: Schränkt § 239 Abs 1 Z 3 ein (siehe Spannungen); gerechnet in `rekursNach239`.
* § 239, OGH **RS0125446** (`ECLI:AT:OGH0002:2009:RS0125446`, 3Ob197/09f; 2009-10-22): »Der im Verfahren zur Versteigerung einer gemeinschaftlichen Liegenschaft in der Tagsatzung zur Öffnung der schriftlichen Anbote (§ 352b Z 4 EO) erteilte Auftrag zum Erlag des Vadiums ist in sinngemäßer Anwendung des § 239 Abs 2 EO nicht abgesondert anfechtbar.« Einordnung: Analogie: § 239 Abs 2 sinngemäß bei § 352b; außerhalb des Moduls, nicht modelliert.

## Spannungen

### Keine Ausfolgung vor Rechtskraft
**Art:** Ergänzung

**Wortlaut:** § 236 Abs 1 Satz 2 EO (`NOR40234109`): „Diese Beträge sind nach Eintritt der Rechtskraft den bezugsberechtigten Personen auszufolgen.“

**Rechtsprechung:** OGH RS0003433, 3Ob127/90, zuletzt 8Ob104/18d, 2018-11-26: »Auch wenn das Erstgericht unter Verletzung der Vorschrift des § 236 Abs 1 EO das Meistbot schon vor Eintritt der Rechtskraft des Verteilungsbeschlusses aufgefolgt hat, kann dieser von der Rechtsmittelinstanz noch abgeändert werden.«

**Modell:** `ausfolgungNach236` gibt vor der Rechtskraft nach dem Wortlaut ‚nicht geregelt‘ (‚nach‘ ohne ‚erst‘), nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`ausfolgung236_beispiele`).

### Verwahrung nur bei einer Widerspruchsklage
**Art:** Einschränkung

**Wortlaut:** § 236 Abs 3 EO (`NOR40234109`): „Soweit der Verteilungsbeschluss wegen eines anhängigen Rechtsstreites nicht ausgeführt werden kann, bleiben die entsprechenden Beträge bis zur rechtskräftigen Entscheidung in gerichtlicher Verwahrung.“

**Rechtsprechung:** OGH RS0013499, 3Ob128/93, 1993-10-20: »Nur ein Rechtsstreit, der auf Grund einer wegen eines Widerspruches erhobenen Klage anhängig ist, führt zur gerichtlichen Verwahrung des zugewiesenen Betrages.«

**Modell:** `verwahrungNach236` gibt bei einem anderen Rechtsstreit nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`ausfolgung236_beispiele`).

### Einverleibung erst nach Rechtskraft des Zuschlags
**Art:** Ergänzung

**Wortlaut:** § 237 Abs 1 EO (`NOR40237110`): „Die bücherliche Einverleibung seines mit dem Zuschlag erworbenen Eigentumsrechts … kann vom Ersteher unter Nachweis der rechtzeitigen und ordnungsmäßigen Erfüllung aller Versteigerungsbedingungen schon vor Erledigung der Meistbotsverteilung beim Exekutionsgericht angesucht werden.“

**Rechtsprechung:** OGH RS0008292, 5Ob7/93, zuletzt 5Ob62/15a, 2015-03-24: »Neben der Erfüllung aller Versteigerungsbedingungen ist vom Ersteher auch zu verlangen, dass er die Rechtskraft der Zuschlagserteilung urkundlich belegt, wenn er vor der bücherlichen Einverleibung seines Eigentums um eine Ranganmerkung für die beabsichtigte Veräußerung ansucht. Erst die Erfüllung dieser Eintragungsvoraussetzungen würde dem Ersteher gemäß §§ 156 Abs 2, 237 Abs 1 EO die Verbücherung seines unbedingten Eigentumsrechtes ermöglichen.«

**Modell:** `einverleibungNach237` übernimmt die Sichten von `Wiederversteigerung205.vollzugNach207`: erfüllt, Zuschlag nicht rechtskräftig, nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`buecherlich237_beispiele`).

### Hinweis auf die pfandrechtlich sichergestellte Forderung unanfechtbar
**Art:** Ergänzung

**Wortlaut:** § 239 Abs 1 Z 1 EO (`NOR40233750`): „Wiederkaufsberechtigte und Pfandgläubiger von der Bewilligung der Versteigerung verständigt werden oder die bücherliche Anmerkung der Einleitung des Versteigerungsverfahrens angeordnet wird;“

**Rechtsprechung:** OGH RS0116626, 3Ob178/02a, zuletzt 3Ob180/25d, 2026-03-25: »Die Anordnung der Anmerkung der Einleitung des Versteigerungsverfahrens, aber auch der Hinweis, dass die Zwangsversteigerung zur Hereinbringung einer pfandrechtlich bereits sichergestellten Forderung geführt wird, und auch dessen Unterbleiben sind gemäß §239 Abs 1 Z1 zweiter Halbsatz EO unanfechtbar.«

**Modell:** `rekursNach239` gibt für den Hinweis und sein Unterbleiben nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; zusammen `offen` (`rekurs239_beispiele`).

### Keine Rechtsmittelbeschränkung bei Verstoß gegen § 142
**Art:** Einschränkung

**Wortlaut:** § 239 Abs 1 Z 3 EO (`NOR40233750`): „zufolge § 142 bestimmt wird, dass eine neuerliche Beschreibung oder Schätzung nicht stattzufinden habe;“

**Rechtsprechung:** OGH RS0002693, 3Ob56/76, zuletzt 3Ob91/11w, 2011-08-24: »Die Rechtsmittelbeschränkung des § 239 Abs 1 Z 3 EO gilt nicht für Fälle, in welchen die Zugrundelegung einer anderen Schätzung gegen § 142 EO verstößt.«

**Modell:** `rekursNach239` gibt bei einem Verstoß gegen § 142 nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung ‚nicht geregelt‘ (der Rekurs richtet sich dann nach § 65); zusammen `offen` (`rekurs239_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚binnen der nächsten vierzehn Tage‘ (§ 235 Abs 1):** Ab wann gezählt wird, sagt der Satz nicht; das Modell zählt ab der Zustellung des Auftrags (Annahme). Der Meistbotsrest ist eine Zahlung wie das Meistbot (§ 201), die Frist deshalb materiell gerechnet (`Fristart78`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt, am Karfreitag bleibt das offen (`exekution235_feiertag`, `exekution235_werktag_karfreitag`).
* **‚gesetzlichen Zinsen‘ (§ 235 Abs 1):** 4 % nach § 1000 Abs 1 ABGB wie die Meistbotszinsen des § 201 (`zinsen235_wie_1000`); Zinsen nach § 456 UGB sind nicht erwogen.
* **‚Diese Verfügungen können auch gesondert getroffen werden‘ (§ 236 Abs 1 Satz 3):** Trifft das Gericht sie gesondert, sagt Satz 1 für den Verteilungsbeschluss nichts (`angabe236`).
* **‚Soweit das Gesetz nichts anderes bestimmt‘ (§ 238):** Ob ‚Liegenschaft‘ in § 237 anderes bestimmt, bleibt wie in `Versteigerung133.liegenschaft238` offen (`einverleibung237_wie_207`).
* **‚nach § 233 Abs. 2, zu verfahren‘ (§ 235 Abs 3):** Das Komma vor ‚zu verfahren‘ hat keine Bedeutung für die Rechnung; die Anordnung trifft Abs 3 selbst, die Einzahlung tritt an die Stelle der Rechtskraft des Urteils (`einleitung235_wie_233`).

## Befunde

Das Modul `Ausfolgung235` bildet §§ 235 bis 239 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Gesetzliche Zinsen (`zinsen235_wie_1000`):** Für alle Beträge und Tage rechnen die Zinsen auf den Meistbotsrest abgerundet wie `KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent`.
* **§ 237 Abs 1 mit § 207 Abs 2 und § 238 (`einverleibung237_wie_207`):** Für alle Sichten: ohne Erfüllung der Bedingungen ist das Ansuchen bei der Liegenschaft ausgeschlossen wie die Eintragung nach § 207; bei Anteil, Superädifikat und Baurecht `offen`.
* **§ 239 mit § 65 (`rekursMit239_ausgeschlossen`):** Für alle Sichten und Wertungen ist der Rekurs gegen Beschlüsse der Z 1, 2 und 4 bis 8 und gegen im Termin verkündete Beschlüsse ausgeschlossen.
* **§ 239 Z 1 und § 132 Z 1 (`rekurs239_wie_132`):** Für alle Sichten und Wertungen rechnet der Rekurs gegen die Anordnung der Anmerkung wie in der Zwangsverwaltung.
* **§ 235 Abs 3 mit § 233 Abs 2 (`einleitung235_wie_233`):** Für alle Tatsachen rechnet die Einleitung nach Einzahlung wie nach einem Urteil, das die neue Verteilung angeordnet hat, mit der Einzahlung an Stelle der Rechtskraft.
* **Fristende auf einem Feiertag (`exekution235_feiertag`):** Auftrag zugestellt am 24. 11. 2026: rechnerisches Ende am Feiertag 8. 12., Erlag bis 9. 12.; Exekution am 10. 12.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚erst nach‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚findet nicht statt‘, ‚nicht zulässig‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent; Zinsen zu 4 % im Jahr mit 365 Tagen, Rundung als Lesart. Stattgabe, Rechtskraft, Erlag, Antrag, Ladung, gesonderte Verfügung, Einigung, Rechtsstreit, Erfüllung, Übernahme, Bewilligung und Verkündung im Termin sind Tatsachen; Empfehlung der Anlage, Notwendigkeit, Zweckmäßigkeit, Beschwer und Rechtsschutzinteresse sind Wertungen.
* Tage als `KalenderTag`; die Erlagfrist über `Saeumnis55a.fristEnde56` ab der Zustellung des Auftrags.
* Unmögliche Eingaben ergeben `none`: kein nicht anrechenbarer Betrag (`meistbotsrest235`) und ein Erlag vor dem Zuschlag (`zinsen235`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Ausfolgung235`. Erster Lauf: 71 Mutanten, 63 gültig, 58 getötet, 5 überlebt, 8 ungültig (Fehler in einer Definition). Danach zwei Fälle in `buecherlich237_beispiele` (erfüllt und rechtskräftig; nichts davon). Zweiter, voller Lauf: 71 Mutanten, 63 gültig, 59 getötet, 4 überlebt, 8 ungültig. Die vier Überlebenden sind gleichwertig:

* `ausfolgung236` und `rekurs239` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `einverleibung237` mit verneinter Rechtskraft des Zuschlags in der Sicht des Wortlauts: diese Sicht liest die Tatsache nicht (`Wiederversteigerung205.vollzugNach207`).
* `einverleibung237` mit vertauschter Erfüllung und Rechtskraft in der Sicht der Rechtsprechung: dort schließt das Fehlen jeder der beiden Tatsachen aus, beide wirken gleich.

Nachlauf nach dem Review (`einleitung235` ohne Scheinparameter, `verweis238` als eigene Verweisfunktion, `loeschung237` mit Antrag als notwendiger Bedingung), `--def einleitung235 --def verweis238 --def loeschung237 --def einverleibungNach237`: 9 Mutanten, 8 gültig, 8 getötet, 0 überlebt, 1 ungültig. Drei Handmutanten (Kopien außerhalb des Repos): `verweis238` ohne Gegenstand (gibt stets den Ausgang der Liegenschaft), `loeschung237` mit ‚oder‘ statt ‚und‘ und ohne den Antrag; alle getötet (`einverleibung237_wie_207`, `buecherlich237_beispiele`).

## Nicht modelliert

* @nicht-modelliert p239/abs2/satz2: Die Anmerkung ‚Abs. 3 aufgehoben durch BGBl. I Nr. 59/2000‘ hat keinen Regelungsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 235, 236, 237, 238, 239 EO, OGH RS0003433, RS0013499, RS0008292, RS0116626, RS0002693 | `zinsen235_wie_1000`, `einleitung235_wie_233`, `einverleibung237_wie_207`, `rekursMit239_ausgeschlossen`, `rekurs239_wie_132`, `exekution235_feiertag`, `ausfolgung236_beispiele`, `rekurs239_beispiele`

namespace AustrianLawLean.EO.Ausfolgung235

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Verteilung122 (Rundung125)
open AustrianLawLean.EO.Lasten200 (Rundung201)
open AustrianLawLean.EO.Wirkung102 (Gericht105)

/-! ## Meistbotsrest (§ 235) -/

/-- **§ 235 Abs 1 (Auftrag):** Hat das Exekutionsgericht dem Ersteher den Auftrag zum Erlag des Meistbotsrests zu erteilen? Wird dem Widerspruch gegen die Anrechnung einer pfandrechtlich sichergestellten Forderung auf das Meistbot im Verteilungsbeschluss, in der Rekursentscheidung oder im Urteil Folge gegeben (Tatsache), ‚sofort nach Eintritt der Rechtskraft‘ (Tatsache): `besteht`; vorher sagt Abs 1 nichts.
    * @key p235/abs1 -/
def auftrag235 (stattgegeben rechtskraeftig : Bool) : Ausgang :=
  if stattgegeben && rechtskraeftig then .besteht else .nichtGeregelt

/-- **§ 235 Abs 1 (Betrag):** Wie hoch ist der zu erlegende Meistbotsrest (Cent)? Er ‚gleichkommt‘ dem nicht anrechenbaren Betrag der Forderung samt Nebengebühren: Forderung samt Nebengebühren weniger dem anrechenbaren Betrag. Ist nichts nicht anrechenbar, kann dem Widerspruch gegen die Anrechnung nicht Folge gegeben sein: `none`.
    * @key p235/abs1 -/
def meistbotsrest235 (forderung anrechenbar : Nat) : Option Nat :=
  if anrechenbar < forderung then some (forderung - anrechenbar) else none

/-- **§ 235 Abs 1 (Zinsen):** Wie hoch sind die ‚gesetzlichen Zinsen vom Tag der Erteilung des Zuschlags an‘ bis zum Erlag (Cent)? 4 % im Jahr (§ 1000 Abs 1 ABGB) wie die Meistbotszinsen des § 201 (`Lasten200.zinsen201`, 365 Tage, Rundung als Lesart). Ein Erlag vor dem Zuschlag ist unmöglich: `none`.
    * @key p235/abs1 -/
def zinsen235 (r : Rundung201) (rest : Nat) (zuschlag erlag : KalenderTag) : Option Nat :=
  if erlag.val.toTag < zuschlag.val.toTag then none
  else some (Lasten200.zinsen201 r rest (erlag.val.toTag - zuschlag.val.toTag))

/-- **§ 235 Abs 1 (Fristende):** Bis wann hat der Ersteher den Meistbotsrest samt Zinsen zu erlegen? ‚binnen der nächsten vierzehn Tage‘ ab der Zustellung des Auftrags (Annahme): der Zustelltag zählt nicht, materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p235/abs1 -/
def erlagfristEnde235 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k zustellung 14

/-- **§ 235 Abs 2:** Findet am Tag auf Antrag Exekution auf das Vermögen des Erstehers zur Hereinbringung des restlichen Meistbots samt Zinsen statt? ‚nach Ablauf der Frist‘ (`erlagfristEnde235`), wenn nicht erlegt ist (Tatsache), auf Antrag einer der zur Verteilungstagsatzung geladenen Personen (Tatsache): `besteht`; am offenen Ende `offen`; vor dem Ablauf, nach dem Erlag oder auf Antrag anderer sagt Abs 2 nichts.
    * @key p235/abs2/satz1
    * @key p235/abs2/satz2 -/
def exekution235 (k : Fristkalender) (zustellung : KalenderTag) (erlegt antragGeladener : Bool) (tag : KalenderTag) : Ausgang :=
  if antragGeladener && !erlegt then folgeWenn (Wertung.nicht ((erlagfristEnde235 k zustellung).rechtzeitig tag.val.toTag))
  else .nichtGeregelt

/-- **§ 235 Abs 2 Satz 2 (zweiter Halbsatz):** Ist der Antrag bei diesem Gericht zu stellen? ‚beim Exekutionsgericht‘: `besteht`; eine Folge eines Antrags beim Konkursgericht nennt der Satz nicht.
    * @key p235/abs2/satz2 -/
def antragsgericht235 : Gericht105 → Ausgang
  | .exekutionsgericht => .besteht
  | .konkursgericht => .nichtGeregelt

/-- **§ 235 Abs 3 mit § 233 Abs 2 Satz 1:** Ist mit dem eingezahlten Meistbotsrest ein neuerliches Verteilungsverfahren von Amts wegen einzuleiten? ‚Mit dem eingezahlten Meistbotrest ist nach § 233 Abs. 2, zu verfahren‘: Die Anordnung trifft § 235 Abs 3 selbst, an die Stelle der Rechtskraft des Urteils tritt die Einzahlung (Tatsache): `besteht`; vorher sagt Abs 3 nichts.
    * @key p235/abs3 -/
def einleitung235 (eingezahlt : Bool) : Ausgang :=
  if eingezahlt then .besteht else .nichtGeregelt

/-- **§ 235 Abs 3 mit § 233 Abs 2 Satz 2:** Wie wird der eingezahlte Meistbotsrest (Cent) verteilt? Nur er, an die nachfolgenden Ansprüche nach ihrem Rang (`Verteilungsbeschluss229.zuweisung233`); bereits Befriedigte sind nicht beizuziehen (`Verteilungsbeschluss229.beiziehung233`).
    * @key p235/abs3 -/
def verteilung235 (r : Rundung125) (rest : Nat) (nachfolgende : List (List Nat)) : List (List Nat) × Nat :=
  Verteilungsbeschluss229.zuweisung233 r rest nachfolgende

/-! ## Ausfolgung (§ 236) -/

/-- **§ 236 Abs 1 Satz 1 und 3:** Sind die bezugsberechtigten Personen und die auszufolgenden Beträge im Verteilungsbeschluss anzugeben? `besteht`; trifft das Gericht die Verfügungen gesondert (Tatsache; ‚können auch gesondert getroffen werden‘, Befugnis), sagt Satz 1 für den Verteilungsbeschluss nichts.
    * @key p236/abs1/satz1
    * @key p236/abs1/satz3 -/
def angabe236 (gesondert : Bool) : Ausgang :=
  if gesondert then .nichtGeregelt else .besteht

/-- **§ 236 Abs 1 Satz 2 (je Sicht):** Sind die Beträge den bezugsberechtigten Personen auszufolgen? ‚nach Eintritt der Rechtskraft‘ (Tatsache): `besteht`. Vor der Rechtskraft sagt der **Wortlaut** nichts (‚nach‘ ohne ‚erst‘); nach der **Rechtsprechung** verletzt eine Ausfolgung vor der Rechtskraft § 236 Abs 1 (OGH RS0003433; ebenso OGH RS0003005 für die Nachtragsverteilung: `ausgeschlossen`).
    * @key p236/abs1/satz2 -/
def ausfolgungNach236 (s : Sicht5b) (rechtskraeftig : Bool) : Ausgang :=
  if rechtskraeftig then .besteht else if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 236 Abs 1 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p236/abs1/satz2 -/
def ausfolgung236 (rechtskraeftig : Bool) : Ausgang :=
  beide5b (ausfolgungNach236 .wortlaut rechtskraeftig) (ausfolgungNach236 .rechtsprechung rechtskraeftig)

/-- **§ 236 Abs 2 mit § 77:** Hat das Exekutionsgericht wegen der angeordneten zinstragenden Anlegung das Geeignete zu veranlassen? ‚in Ermanglung einer anderweitigen Einigung‘ unter den Personen, denen die Beträge oder Zinsen bestimmt sind (Tatsache): wie `Kosten74.anlage77` für zu Gericht erlegte Beträge (wenn sich die Anlage empfiehlt, Wertung); bei Einigung sagt Abs 2 nichts.
    * @key p236/abs2 -/
def anlage236 (einigung : Bool) (empfiehltSich : Wertung) : Ausgang :=
  if einigung then .nichtGeregelt else Kosten74.anlage77 true empfiehltSich

/-- Welcher Rechtsstreit die Ausführung hindern könnte (§ 236 Abs 3). -/
inductive Streit236 where
  /-- Die Klage über einen auf den Rechtsweg verwiesenen Widerspruch (§ 231). -/
  | widerspruchsklage
  /-- Ein anderer Rechtsstreit. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 236 Abs 3 (je Sicht):** Bleibt der Betrag in gerichtlicher Verwahrung? ‚Soweit der Verteilungsbeschluss wegen eines anhängigen Rechtsstreites nicht ausgeführt werden kann‘ (Tatsache), ‚bis zur rechtskräftigen Entscheidung‘ (Tatsache): `besteht`; nach ihr sagt Abs 3 nichts. Nach dem **Wortlaut** jeder Rechtsstreit; nach der **Rechtsprechung** ‚Nur ein Rechtsstreit, der auf Grund einer wegen eines Widerspruches erhobenen Klage anhängig ist‘ (OGH RS0013499: für andere `ausgeschlossen`).
    * @key p236/abs3 -/
def verwahrungNach236 (s : Sicht5b) (st : Streit236) (hindert rechtskraeftigEntschieden : Bool) : Ausgang :=
  if !hindert || rechtskraeftigEntschieden then .nichtGeregelt
  else match s, st with
    | .rechtsprechung, .anderer => .ausgeschlossen
    | _, _ => .besteht

/-- **§ 236 Abs 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p236/abs3 -/
def verwahrung236 (st : Streit236) (hindert rechtskraeftigEntschieden : Bool) : Ausgang :=
  beide5b (verwahrungNach236 .wortlaut st hindert rechtskraeftigEntschieden)
    (verwahrungNach236 .rechtsprechung st hindert rechtskraeftigEntschieden)

/-! ## Bücherliche Eintragungen (§§ 237, 238) -/

/-- **§ 238 (Verweis):** Gilt eine Bestimmung über die Zwangsversteigerung von Liegenschaften für den Gegenstand? ‚Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsversteigerung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden‘: gerechnet über `Versteigerung133.liegenschaft238` (bei der Liegenschaft der Ausgang selbst, sonst `offen`, außer die Bestimmung sagt nichts).
    * @key p238/t1 -/
def verweis238 (g : Gegenstand97) (fuerLiegenschaft : Ausgang) : Ausgang :=
  Versteigerung133.liegenschaft238 g fuerLiegenschaft

/-- **§ 237 Abs 1 mit § 207 Abs 2 und § 238 (je Sicht):** Kann der Ersteher die Einverleibung seines Eigentumsrechts, die Übertragung der mit dem Eigentum verbundenen bücherlichen Rechte und die Löschung der Anmerkungen des Versteigerungsverfahrens schon vor Erledigung der Meistbotsverteilung beim Exekutionsgericht ansuchen? ‚unter Nachweis der rechtzeitigen und ordnungsmäßigen Erfüllung aller Versteigerungsbedingungen‘ (Tatsache): Befugnis (`besteht`); ohne Erfüllung schließt § 207 Abs 2 die Eintragung aus (`Wiederversteigerung205.vollzugNach207`, je Sicht: nach der **Rechtsprechung** auch ohne Rechtskraft des Zuschlags, OGH RS0008292). Für Liegenschaftsanteile, Superädifikate und Baurechte gilt das ‚Soweit das Gesetz nichts anderes bestimmt‘ des § 238 (`Versteigerung133.liegenschaft238`).
    * @key p237/abs1 -/
def einverleibungNach237 (s : Sicht5b) (g : Gegenstand97) (erfuellt rechtskraftZuschlag : Bool) : Ausgang :=
  verweis238 g
    (if Wiederversteigerung205.vollzugNach207 s .eintragung erfuellt rechtskraftZuschlag = .ausgeschlossen then .ausgeschlossen
     else .besteht)

/-- **§ 237 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p237/abs1 -/
def einverleibung237 (g : Gegenstand97) (erfuellt rechtskraftZuschlag : Bool) : Ausgang :=
  beide5b (einverleibungNach237 .wortlaut g erfuellt rechtskraftZuschlag)
    (einverleibungNach237 .rechtsprechung g erfuellt rechtskraftZuschlag)

/-- Was das Gericht vor und bei der Bewilligung des Ansuchens tun könnte (§ 237 Abs 2). -/
inductive Schritt237 where
  /-- Den betreibenden Gläubiger und die dinglich Berechtigten einvernehmen (Satz 1). -/
  | einvernahme
  /-- Statt der Einvernahme anordnen, dass sie von der Bewilligung verständigt werden (Satz 2). -/
  | verstaendigung
  /-- Das Erforderliche wegen Vollzugs der bücherlichen Eintragungen verfügen (Satz 3). -/
  | vollzug
  deriving DecidableEq, Repr

/-- **§ 237 Abs 2:** Kann oder muss das Gericht den Schritt setzen? Einvernahme: Befugnis, ‚falls es ihm zur Klarstellung und insbesondere zur Ergänzung der vorgelegten Beweise notwendig erscheint‘ (Wertung). Verständigung statt Einvernahme: Befugnis, ‚wenn dies zur Wahrung der Rechte der genannten Personen zweckmäßiger ist‘ (Wertung). Vollzug: ‚Bei Bewilligung des Ansuchens‘ (Tatsache) Pflicht. Sonst sagen die Sätze nichts.
    * @key p237/abs2/satz1
    * @key p237/abs2/satz2
    * @key p237/abs2/satz3 -/
def schritt237 (bewilligt : Bool) (notwendig zweckmaessiger : Wertung) : Schritt237 → Ausgang
  | .einvernahme => folgeWenn notwendig
  | .verstaendigung => folgeWenn zweckmaessiger
  | .vollzug => if bewilligt then .besteht else .nichtGeregelt

/-- **§ 237 Abs 2 Satz 1 (Kosten):** Trägt die Person die Kosten der Einvernahme? ‚auf Kosten des Erstehers‘: dem Ersteher (Tatsache) `besteht`; anderen sagt der Satz nichts.
    * @key p237/abs2/satz1 -/
def kostenEinvernahme237 (ersteher : Bool) : Ausgang :=
  if ersteher then .besteht else .nichtGeregelt

/-- **§ 237 Abs 3 mit § 238:** Kann das Exekutionsgericht die Löschung der eingetragenen, vom Ersteher nicht übernommenen Lasten und Rechte bewilligen? ‚kann erst nach Rechtskraft des Verteilungsbeschlusses … auf Antrag des Erstehers bewilligt werden‘: Rechtskraft und Antrag (Tatsachen) sind notwendige Bedingungen derselben Befugnis; fehlt eine, `ausgeschlossen`; liegen beide vor, `besteht`. Für übernommene Lasten sagt Abs 3 nichts. Anteile, Superädifikate und Baurechte über `verweis238`.
    * @key p237/abs3 -/
def loeschung237 (g : Gegenstand97) (uebernommen rechtskraftVerteilung antragErsteher : Bool) : Ausgang :=
  verweis238 g
    (if uebernommen then .nichtGeregelt
     else if rechtskraftVerteilung && antragErsteher then .besteht else .ausgeschlossen)

/-- **§ 237 Abs 3 (zweiter Halbsatz):** Kann mit dem Löschungsantrag das Ansuchen nach Abs 1 verbunden werden? Bei einem Antrag nach Abs 3 (Tatsache): Befugnis (`besteht`); sonst sagt der Halbsatz nichts.
    * @key p237/abs3 -/
def verbindung237 (loeschungsantrag : Bool) : Ausgang :=
  if loeschungsantrag then .besteht else .nichtGeregelt

/-! ## Rekurs (§ 239) -/

/-- Ein Beschluss im Versteigerungsverfahren, gegen den § 239 Abs 1 den Rekurs ausschließen könnte. -/
inductive Beschluss239 where
  /-- Z 1: Verständigung der Wiederkaufsberechtigten und Pfandgläubiger von der Bewilligung oder Anordnung der bücherlichen Anmerkung der Einleitung. -/
  | z1
  /-- Der Hinweis in der Anordnung der Anmerkung, dass die Versteigerung zur Hereinbringung einer pfandrechtlich sichergestellten Forderung geführt wird, oder sein Unterbleiben (OGH RS0116626). -/
  | z1Hinweis
  /-- Z 2: Anordnung der Beschreibung und Schätzung; Zahl und Ernennung der Sachverständigen. -/
  | z2
  /-- Z 3: Bestimmung, dass eine neuerliche Beschreibung oder Schätzung nicht stattzufinden habe; das Feld sagt, ob die Zugrundelegung einer anderen Schätzung gegen § 142 verstößt (OGH RS0002693). -/
  | z3 (verstoesst142 : Bool)
  /-- Z 4: Bestimmung des Versteigerungstermins. -/
  | z4
  /-- Z 5: Anordnung der Verwaltung der versteigerten Liegenschaft nach § 190. -/
  | z5
  /-- Z 6: Aufschiebung der Schätzungsvornahme im Sinne des § 156. -/
  | z6
  /-- Z 7: Beiziehung von Sachverständigen zu den Bewertungen im Meistbotsverteilungsverfahren. -/
  | z7
  /-- Z 8: Löschung der Anmerkungen wegen rechtskräftiger Einstellung oder Durchführung des Verfahrens. -/
  | z8
  /-- Ein anderer Beschluss. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 239 Abs 1 (je Sicht):** Ist der Rekurs gegen den Beschluss nach § 239 ausgeschlossen? Gegen die Beschlüsse der Z 1 bis 8 ‚findet nicht statt‘: `ausgeschlossen`. Der Hinweis auf die pfandrechtlich sichergestellte Forderung oder sein Unterbleiben: nach dem **Wortlaut** ‚nicht geregelt‘, nach der **Rechtsprechung** nach Z 1 zweiter Halbsatz unanfechtbar (OGH RS0116626: `ausgeschlossen`). Z 3 bei einem Verstoß gegen § 142: nach dem **Wortlaut** `ausgeschlossen`, nach der **Rechtsprechung** gilt die Beschränkung nicht (OGH RS0002693: ‚nicht geregelt‘). Andere Beschlüsse nennt Abs 1 nicht.
    * @key p239/abs1/satz1
    * @key p239/abs1/z1
    * @key p239/abs1/z2
    * @key p239/abs1/z3
    * @key p239/abs1/z4
    * @key p239/abs1/z5
    * @key p239/abs1/z6
    * @key p239/abs1/z7
    * @key p239/abs1/z8 -/
def rekursNach239 (s : Sicht5b) : Beschluss239 → Ausgang
  | .z1Hinweis => if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt
  | .z3 v => if s = .rechtsprechung && v then .nichtGeregelt else .ausgeschlossen
  | .sonstiger => .nichtGeregelt
  | _ => .ausgeschlossen

/-- **§ 239 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p239/abs1/satz1 -/
def rekurs239 (b : Beschluss239) : Ausgang :=
  beide5b (rekursNach239 .wortlaut b) (rekursNach239 .rechtsprechung b)

/-- **§ 239 Abs 2 Satz 1:** Ist ein abgesonderter Rekurs gegen den Beschluss zulässig? Gegen die während des Versteigerungstermins und während der Verteilungstagsatzung gefassten und verkündeten Beschlüsse (Tatsache): `ausgeschlossen`; sonst sagt der Satz nichts.
    * @key p239/abs2/satz1 -/
def abgesondert239 (imTerminVerkuendet : Bool) : Ausgang :=
  if imTerminVerkuendet then .ausgeschlossen else .nichtGeregelt

/-- **§ 239 mit § 65 Abs 1 (`Rekurs65.rekurs65`, je Sicht):** Ist der Rekurs zulässig? § 239 Abs 1 erklärt die Beschlüsse für unanfechtbar, Abs 2 versagt den abgesonderten Rekurs; je Kleene-‚oder‘ mit einer Unanfechtbarkeit oder Versagung nach anderen Bestimmungen (Wertungen, etwa `Rekurs65.versagt66`). Beschwer und Rechtsschutzinteresse wie in `Rekurs65.rekurs65`. Für den Rekurs gegen Beschlüsse nach § 237 gilt die EO, nicht das GBG (OGH RS0108053).
    * @key p239/abs1/satz1
    * @key p239/abs2/satz1 -/
def rekursMit239 (s : Sicht5b) (b : Beschluss239) (imTerminVerkuendet : Bool)
    (sonstUnanfechtbar sonstVersagt beschwer rechtsschutzinteresse : Wertung) : Ausgang :=
  Rekurs65.rekurs65 s (Wertung.oder (Wertung.ofBool (rekursNach239 s b = .ausgeschlossen)) sonstUnanfechtbar)
    (Wertung.oder (Wertung.ofBool (abgesondert239 imTerminVerkuendet = .ausgeschlossen)) sonstVersagt) beschwer
    rechtsschutzinteresse

/-! ## Sätze -/

/-- **§ 235 Abs 1 (Beispiele):** Forderung samt Nebengebühren 50 000 Euro, anrechenbar 30 000 Euro: Meistbotsrest 20 000 Euro; ist alles anrechenbar, unmöglich. Zuschlag am 1. 6. 2026, Erlag am 1. 6. 2027 (365 Tage): 800 Euro Zinsen; Erlag vor dem Zuschlag unmöglich. Auftrag erst nach Rechtskraft der stattgebenden Entscheidung. -/
theorem meistbotsrest235_beispiele :
    meistbotsrest235 5000000 3000000 = some 2000000 ∧ meistbotsrest235 5000000 5000000 = none ∧
    zinsen235 .ab 2000000 (kt 2026 6 1) (kt 2027 6 1) = some 80000 ∧
    zinsen235 .ab 2000000 (kt 2026 6 1) (kt 2026 5 31) = none ∧
    auftrag235 true true = .besteht ∧ auftrag235 true false = .nichtGeregelt ∧ auftrag235 false true = .nichtGeregelt := by
  decide +kernel

/-- **§ 235 Abs 1 und § 1000 ABGB (für alle Beträge und Tage):** Die gesetzlichen Zinsen auf den Meistbotsrest rechnen abgerundet wie die gesetzlichen Zinsen in `KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent`. -/
theorem zinsen235_wie_1000 (rest : Nat) (zuschlag erlag : KalenderTag) (h : zuschlag.val.toTag ≤ erlag.val.toTag) :
    zinsen235 .ab rest zuschlag erlag =
      some (KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent rest (erlag.val.toTag - zuschlag.val.toTag)) := by
  simp [zinsen235, Lasten200.zinsen201, KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent, Nat.not_lt.mpr h]

/-- **§ 235 Abs 2, Fristende auf einem Feiertag:** Auftrag zugestellt am 24. 11. 2026: die 14 Tage fallen auf den Feiertag 8. 12. und enden am 9. 12. Nicht erlegt, Antrag einer geladenen Person: am 8. und 9. 12. noch keine Exekution, am 10. 12. Exekution; nach dem Erlag oder auf Antrag eines nicht Geladenen sagt Abs 2 nichts. Den Antrag nimmt das Exekutionsgericht entgegen. -/
theorem exekution235_feiertag :
    erlagfristEnde235 (argKalender .offen) (kt 2026 11 24) = .am (kt 2026 12 9).val.toTag ∧
    exekution235 (argKalender .offen) (kt 2026 11 24) false true (kt 2026 12 8) = .nichtGeregelt ∧
    exekution235 (argKalender .offen) (kt 2026 11 24) false true (kt 2026 12 9) = .nichtGeregelt ∧
    exekution235 (argKalender .offen) (kt 2026 11 24) false true (kt 2026 12 10) = .besteht ∧
    exekution235 (argKalender .offen) (kt 2026 11 24) true true (kt 2026 12 10) = .nichtGeregelt ∧
    exekution235 (argKalender .offen) (kt 2026 11 24) false false (kt 2026 12 10) = .nichtGeregelt ∧
    antragsgericht235 .exekutionsgericht = .besteht ∧ antragsgericht235 .konkursgericht = .nichtGeregelt := by
  decide +kernel

/-- **§ 235, Fristende am Werktag und am Karfreitag:** Auftrag zugestellt am 1. 12. 2026: Ende am Dienstag, 15. 12.; Exekution am 16. 12. Auftrag zugestellt am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; am 7. 4. `offen`, am 8. 4. Exekution. -/
theorem exekution235_werktag_karfreitag :
    exekution235 (argKalender .offen) (kt 2026 12 1) false true (kt 2026 12 15) = .nichtGeregelt ∧
    exekution235 (argKalender .offen) (kt 2026 12 1) false true (kt 2026 12 16) = .besteht ∧
    exekution235 (argKalender .offen) (kt 2026 3 20) false true (kt 2026 4 3) = .nichtGeregelt ∧
    exekution235 (argKalender .offen) (kt 2026 3 20) false true (kt 2026 4 7) = .offen ∧
    exekution235 (argKalender .offen) (kt 2026 3 20) false true (kt 2026 4 8) = .besteht := by
  decide +kernel

/-- **§ 235 Abs 3 (Beispiel):** Eingezahlt 20 000 Euro; nachfolgend 15 000 Euro und dann 10 000 Euro: 15 000 und 5 000 Euro. Nach der Einzahlung ist das Verfahren einzuleiten. -/
theorem verteilung235_beispiel :
    verteilung235 .abwaerts 2000000 [[1500000], [1000000]] = ([[1500000], [500000]], 0) ∧
    einleitung235 true = .besteht ∧ einleitung235 false = .nichtGeregelt := by decide

/-- **§ 235 Abs 3 und § 233 Abs 2 Satz 1 (für alle Tatsachen):** Die Einleitung nach Einzahlung rechnet wie die Einleitung nach einem Urteil, das die neue Verteilung angeordnet hat, mit der Einzahlung an Stelle der Rechtskraft; ohne Anordnung leitet § 233 Abs 2 nichts ein, § 235 Abs 3 schon. -/
theorem einleitung235_wie_233 (e : Bool) :
    einleitung235 e = Verteilungsbeschluss229.einleitung233 true e ∧
    Verteilungsbeschluss229.einleitung233 false true = .nichtGeregelt ∧ einleitung235 true = .besteht := by
  cases e <;> decide

/-- **§ 236 (Beispiele), Spannungen (OGH RS0003433, RS0013499):** Ausfolgung nach Rechtskraft; vorher nach dem Wortlaut nichts, nach der Rechtsprechung nicht (zusammen `offen`). Angaben im Verteilungsbeschluss, außer bei gesonderter Verfügung. Anlage ohne Einigung, wenn sie sich empfiehlt. Verwahrung während einer Widerspruchsklage; bei einem anderen Rechtsstreit nach dem Wortlaut ja, nach der Rechtsprechung nicht (zusammen `offen`); nach der rechtskräftigen Entscheidung nichts. -/
theorem ausfolgung236_beispiele :
    ausfolgung236 true = .besteht ∧ ausfolgungNach236 .wortlaut false = .nichtGeregelt ∧
    ausfolgungNach236 .rechtsprechung false = .ausgeschlossen ∧ ausfolgung236 false = .offen ∧
    angabe236 false = .besteht ∧ angabe236 true = .nichtGeregelt ∧
    anlage236 false .ja = .besteht ∧ anlage236 false .nein = .nichtGeregelt ∧ anlage236 true .ja = .nichtGeregelt ∧
    verwahrung236 .widerspruchsklage true false = .besteht ∧
    verwahrungNach236 .wortlaut .anderer true false = .besteht ∧
    verwahrungNach236 .rechtsprechung .anderer true false = .ausgeschlossen ∧
    verwahrung236 .anderer true false = .offen ∧
    verwahrung236 .widerspruchsklage true true = .nichtGeregelt ∧ verwahrung236 .widerspruchsklage false false = .nichtGeregelt := by
  decide

/-- **§ 237 Abs 1 und § 207 Abs 2 (für alle Gegenstände und Tatsachen):** Ohne Erfüllung der Versteigerungsbedingungen ist das Ansuchen bei der Liegenschaft in beiden Sichten ausgeschlossen, wie die Eintragung nach § 207 Abs 2; mit Erfüllung und rechtskräftigem Zuschlag ist es zulässig. Bei Anteil, Superädifikat und Baurecht ist beides `offen` (§ 238: ‚Soweit das Gesetz nichts anderes bestimmt‘). -/
theorem einverleibung237_wie_207 (s : Sicht5b) (g : Gegenstand97) (rk : Bool) :
    einverleibungNach237 s .liegenschaft false rk = .ausgeschlossen ∧
    Wiederversteigerung205.vollzugNach207 s .eintragung false rk = .ausgeschlossen ∧
    einverleibungNach237 s .liegenschaft true true = .besteht ∧
    (g ≠ .liegenschaft → einverleibungNach237 s g true true = .offen ∧ einverleibungNach237 s g false rk = .offen) := by
  refine ⟨by cases s <;> cases rk <;> rfl, by cases s <;> cases rk <;> rfl, by cases s <;> rfl, fun h => ?_⟩
  cases g <;> cases s <;> cases rk <;> simp_all [einverleibungNach237, verweis238, Versteigerung133.liegenschaft238,
    Zwangsverwaltung97.liegenschaft131, Wiederversteigerung205.vollzugNach207]

/-- **§ 237 (Beispiele), Spannung (OGH RS0008292):** Bedingungen erfüllt, Zuschlag nicht rechtskräftig: nach dem Wortlaut ansuchen, nach der Rechtsprechung nicht (zusammen `offen`). Erfüllt und rechtskräftig: ansuchen; nichts davon: ausgeschlossen. Einvernahme, wenn notwendig; Verständigung, wenn zweckmäßiger; Vollzug bei Bewilligung; Kosten der Einvernahme trägt der Ersteher. Löschung nicht übernommener Lasten erst nach Rechtskraft des Verteilungsbeschlusses und nur auf Antrag; mit ihm kann das Ansuchen nach Abs 1 verbunden werden. -/
theorem buecherlich237_beispiele :
    einverleibungNach237 .wortlaut .liegenschaft true false = .besteht ∧
    einverleibungNach237 .rechtsprechung .liegenschaft true false = .ausgeschlossen ∧
    einverleibung237 .liegenschaft true false = .offen ∧
    einverleibung237 .liegenschaft true true = .besteht ∧ einverleibung237 .liegenschaft false false = .ausgeschlossen ∧
    schritt237 false .ja .nein .einvernahme = .besteht ∧ schritt237 false .nein .ja .verstaendigung = .besteht ∧
    schritt237 false .nein .nein .einvernahme = .nichtGeregelt ∧
    schritt237 true .nein .nein .vollzug = .besteht ∧ schritt237 false .ja .ja .vollzug = .nichtGeregelt ∧
    kostenEinvernahme237 true = .besteht ∧ kostenEinvernahme237 false = .nichtGeregelt ∧
    loeschung237 .liegenschaft false false true = .ausgeschlossen ∧
    loeschung237 .liegenschaft false true true = .besteht ∧
    loeschung237 .liegenschaft false true false = .ausgeschlossen ∧ loeschung237 .liegenschaft false false false = .ausgeschlossen ∧
    loeschung237 .liegenschaft true true true = .nichtGeregelt ∧
    loeschung237 .baurecht false false true = .offen ∧
    verbindung237 true = .besteht ∧ verbindung237 false = .nichtGeregelt := by decide

/-- **§ 239 Abs 1 (Beispiele), Spannungen (OGH RS0116626, RS0002693):** Gegen die Beschlüsse der Z 1 bis 8 kein Rekurs. Hinweis auf die pfandrechtlich sichergestellte Forderung: nach dem Wortlaut nichts, nach der Rechtsprechung unanfechtbar (zusammen `offen`). Z 3 bei Verstoß gegen § 142: nach dem Wortlaut ausgeschlossen, nach der Rechtsprechung nicht (zusammen `offen`). Andere Beschlüsse und im Termin verkündete Beschlüsse für sich. -/
theorem rekurs239_beispiele :
    rekurs239 .z1 = .ausgeschlossen ∧ rekurs239 .z2 = .ausgeschlossen ∧ rekurs239 (.z3 false) = .ausgeschlossen ∧
    rekurs239 .z4 = .ausgeschlossen ∧ rekurs239 .z5 = .ausgeschlossen ∧ rekurs239 .z6 = .ausgeschlossen ∧
    rekurs239 .z7 = .ausgeschlossen ∧ rekurs239 .z8 = .ausgeschlossen ∧
    rekursNach239 .wortlaut .z1Hinweis = .nichtGeregelt ∧ rekursNach239 .rechtsprechung .z1Hinweis = .ausgeschlossen ∧
    rekurs239 .z1Hinweis = .offen ∧
    rekursNach239 .wortlaut (.z3 true) = .ausgeschlossen ∧ rekursNach239 .rechtsprechung (.z3 true) = .nichtGeregelt ∧
    rekurs239 (.z3 true) = .offen ∧ rekurs239 .sonstiger = .nichtGeregelt ∧
    abgesondert239 true = .ausgeschlossen ∧ abgesondert239 false = .nichtGeregelt := by decide

/-- **§ 239 mit § 65 (für alle Sichten und Wertungen):** Gegen einen Beschluss der Z 1, 2 und 4 bis 8 ist der Rekurs in jeder Sicht ausgeschlossen, gleich was andere Bestimmungen, Beschwer und Rechtsschutzinteresse sagen; ebenso gegen einen im Versteigerungstermin oder in der Verteilungstagsatzung verkündeten Beschluss. -/
theorem rekursMit239_ausgeschlossen (s : Sicht5b) (b : Beschluss239) (v : Bool) (u a be r : Wertung)
    (hb : b ≠ .z1Hinweis ∧ b ≠ .sonstiger ∧ ∀ x, b ≠ .z3 x) :
    rekursMit239 s b v u a be r = .ausgeschlossen ∧ rekursMit239 s .sonstiger true u a be r = .ausgeschlossen := by
  obtain ⟨h1, h2, h3⟩ := hb
  cases b with
  | z1Hinweis => exact absurd rfl h1
  | sonstiger => exact absurd rfl h2
  | z3 x => exact absurd rfl (h3 x)
  | _ => cases s <;> cases v <;> cases u <;> cases a <;> cases be <;> cases r <;> decide

/-- **§ 239 Abs 1 Z 1 und § 132 Z 1 (für alle Sichten und Wertungen):** Die Anordnung der Anmerkung der Einleitung ist im Versteigerungsverfahren wie in der Zwangsverwaltung (`Einstellung128.rekursMit65` für die Anmerkung nach § 98) unanfechtbar; außerhalb des Termins rechnen beide gleich. -/
theorem rekurs239_wie_132 (s : Sicht5b) (u a be r : Wertung) :
    rekursMit239 s .z1 false u a be r = Einstellung128.rekursMit65 s .anmerkung98 u a be r := by
  cases s <;> cases u <;> cases a <;> cases be <;> cases r <;> decide

end AustrianLawLean.EO.Ausfolgung235
