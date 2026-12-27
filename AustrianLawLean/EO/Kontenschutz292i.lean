import AustrianLawLean.EO.Forderungen289
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.EO.Edikt167

/-!
# Kontenschutz, Aufstellung über die offene Forderung, zwingendes Recht (§§ 292i, 292j, 293 EO)

Wann die Pfändung eines Kontoguthabens aufzuheben ist, auf das beschränkt pfändbare Bezüge überwiesen werden, wie viel dem Verpflichteten bis zum nächsten Zahlungstermin bleibt und wann aus einem überwiesenen Guthaben frühestens geleistet werden darf (§ 292i); wann der Drittschuldner das Zahlungsverbot nach Zahlung der festen Beträge nicht weiter berücksichtigen darf, welche Aufstellungen und Quittungen der betreibende Gläubiger schuldet und wann deshalb einzustellen ist (§ 292j); dass die Pfändungsbeschränkungen zwingend sind und wann gegen den unpfändbaren Teil aufgerechnet werden darf (§ 293). Den unpfändbaren Teil der Einkünfte rechnet das Modul über `Existenzminimum.freibetrag` und `Unterhaltsexekution.freibetrag291b` mit dem Typ `Forderungen289.Exekution290a`, die Fristen über `Saeumnis55a.fristEnde56`, `Saeumnis55a.fristVersaeumt56`, `Grundlagen.Fristende.Fristfunktion.rueckwaerts` mit `Edikt167.Zaehlung175`, die Einvernehmung nach § 55 Abs 1 über `Bewilligungsverfahren54b.form55`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 292i (`NOR40233796`), § 292j (`NOR40233799`), § 293 (`NOR40234159`).

Zitierte Normen außerhalb der Fassung: EO § 55 Abs 1 (`NOR40237075`, in `Bewilligungsverfahren54b`, über `Bewilligungsverfahren54b.form55`), § 290 Abs 1 (`NOR40233791`, in `Forderungen289`, nur im Rechtssatz RWZ0000219), § 290c (`NOR40234149`, in `Forderungen289`, nur im Kopf), § 291a (`NOR40233792`, in `Existenzminimum`), § 291b (`NOR40234151`, in `Unterhaltsexekution`); frühere Fassungen § 292i (`NOR12036403`), § 292j (`NOR40021420`), § 293 (`NOR12021239`), je am 1. Juni 2021 abgefragt; § 175 (`NOR40234073`, in `Edikt167`, nur über `Edikt167.Zaehlung175`); § 103 Abs 2 ASVG nur in den Rechtssätzen RS0110621 und RS0013254 (Tatsache).

Frühere Fassungen (Geltung nach RIS, abgefragt mit Stichtag 1. 6. 2021): § 292i lautete (`NOR12036403`) bis auf ‚oder der Österreichischen Postsparkasse‘ in Abs 1 und 2 wie heute. § 293 lautete (`NOR12021239`) wie heute. § 292j regelte bis 30. 6. 2021 (`NOR40021420`) die Berechnung durch den Drittschuldner, also den Inhalt des heutigen § 292f; die Aufstellung über die offene Forderung steht erst seit 1. 7. 2021 in § 292j (die Fassung bis dahin ist nicht gelesen).

Zitate:
* **§ 292i EO:**
  * § 292i Abs 1: „Werden beschränkt pfändbare Geldforderungen auf das Konto des Verpflichteten bei einem Kreditinstitut überwiesen, so ist eine Pfändung des Guthabens auf Antrag des Verpflichteten vom Exekutionsgericht insoweit aufzuheben, als das Guthaben dem der Pfändung nicht unterworfenen Teil der Einkünfte für die Zeit von der Pfändung bis zum nächsten Zahlungstermin entspricht.“
  * § 292i Abs 2: „Wird ein bei einem Kreditinstitut gepfändetes Guthaben eines Verpflichteten, der eine natürliche Person ist, dem betreibenden Gläubiger überwiesen, so darf erst 14 Tage nach der Zustellung des Überweisungsbeschlusses an den Drittschuldner aus dem Guthaben an den betreibenden Gläubiger geleistet oder der Betrag hinterlegt werden.“
  * § 292i Abs 3 Satz 1: „Das Exekutionsgericht hat die Pfändung des Guthabens für den Teil vorweg aufzuheben, dessen der Verpflichtete bis zum nächsten Zahlungstermin dringend bedarf, um seinen notwendigen Unterhalt zu bestreiten und seine laufenden gesetzlichen Unterhaltspflichten zu erfüllen.“
  * § 292i Abs 3 Satz 2: „Der vorweg freigegebene Teil des Guthabens darf den Betrag nicht übersteigen, der dem Verpflichteten voraussichtlich nach Abs. 1 zu belassen ist.“
  * § 292i Abs 3 Satz 3: „Der Verpflichtete hat glaubhaft zu machen, dass beschränkt pfändbare Geldforderungen auf das Konto überwiesen worden sind und dass die Voraussetzungen des Satzes 1 vorliegen.“
  * § 292i Abs 3 Satz 4: „Der betreibende Gläubiger ist nicht einzuvernehmen, wenn der damit verbundene Aufschub dem Verpflichteten nicht zuzumuten ist.“
* **§ 292j EO:**
  * § 292j Abs 1 Satz 1: „Der Drittschuldner ist berechtigt, bei Gehaltsforderungen oder anderen in fortlaufenden Bezügen bestehenden Forderungen nach vollständiger Zahlung der in der Exekutionsbewilligung genannten festen Beträge das Zahlungsverbot nicht weiter zu berücksichtigen, bis er vom betreibenden Gläubiger oder vom Verwalter eine Aufstellung über die offene Forderung gegen den Verpflichteten erhält; diese Aufstellung ist auch dem Verpflichteten zu übersenden.“
  * § 292j Abs 1 Satz 2: „Der Drittschuldner hat dem betreibenden Gläubiger oder dem Verwalter mindestens vier Wochen vorher schriftlich anzukündigen, dass er von diesem Recht Gebrauch machen wird.“
  * § 292j Abs 1 Satz 3: „Kommt dem Drittschuldner eine Aufstellung des betreibenden Gläubigers über die offene Forderung nicht zu, so ist auf seinen Antrag die Exekution einzustellen.“
  * § 292j Abs 1 Satz 4: „Vor der Entscheidung ist der betreibende Gläubiger einzuvernehmen (§ 55 Abs. 1).“
  * § 292j Abs 2 Satz 1: „Der betreibende Gläubiger oder der Verwalter hat dem Verpflichteten binnen vier Wochen nach dessen schriftlicher Aufforderung eine Quittung über die erhaltenen Beträge zu übersenden und die Höhe der offenen Forderung bekanntzugeben.“
  * § 292j Abs 2 Satz 2: „Die Aufstellung über die Höhe der offenen Forderung ist auch dem Drittschuldner zu übersenden.“
  * § 292j Abs 2 Satz 3: „Eine neuerliche Abrechnung darf der Verpflichtete erst nach Ablauf eines Jahres oder nach Tilgung der festen Beträge verlangen.“
  * § 292j Abs 2 Satz 4: „Kommt der betreibende Gläubiger der Aufforderung nicht nach, so hat das Exekutionsgericht auf Antrag des Verpflichteten die Exekution einzustellen.“
  * § 292j Abs 2 Satz 5: „Vor der Entscheidung ist der betreibende Gläubiger einzuvernehmen (§ 55 Abs. 1).“
  * § 292j Abs 3: „Der Drittschuldner kann in den Fällen der Abs. 1 und 2 entsprechend der Aufstellung über die Höhe der offenen Forderung schuldbefreiend zahlen.“
  * § 292j Abs 4: „Die Verpflichtung des betreibenden Gläubigers oder des Verwalters, eine Quittung und eine Aufstellung über die Höhe der offenen Forderung nach Abs. 1 und 2 zu übersenden, besteht nicht, wenn die Exekution nur zur Hereinbringung des laufenden gesetzlichen Unterhalts oder anderer wiederkehrender Leistungen geführt wird.“
* **§ 293 EO:**
  * § 293 Abs 1: „Die Anwendung der Pfändungsbeschränkungen kann durch ein zwischen dem Verpflichteten und dem Gläubiger getroffenes Übereinkommen weder ausgeschlossen noch beschränkt werden.“
  * § 293 Abs 2: „Jede diesen Vorschriften widersprechende Verfügung durch Abtretung, Anweisung, Verpfändung oder durch ein anderes Rechtsgeschäft ist ohne rechtliche Wirkung.“
  * § 293 Abs 3: „Die Aufrechnung gegen den der Exekution entzogenen Teil der Forderung ist, abgesehen von den Fällen, wo nach bereits bestehenden Vorschriften Abzüge ohne Beschränkung auf den der Exekution unterliegenden Teil gestattet sind, nur zulässig zur Einbringung eines Vorschusses, einer im rechtlichen Zusammenhange stehenden Gegenforderung oder einer Schadenersatzforderung, wenn der Schade vorsätzlich zugefügt wurde.“
  * § 293 Abs 4: „Ein Übereinkommen, wodurch eine Forderung bei ihrer Begründung oder später die Eigenschaft einer Forderung anderer Art beigelegt wird, um sie ganz oder teilweise der Exekution oder der Veranschlagung bei Berechnung des der Exekution unterliegenden Teiles von Gesamtbezügen zu entziehen, ist ohne rechtliche Wirkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 292i (2 Treffer), § 292j (2 Treffer), § 293 (38 Treffer); zu § 293 sind nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Gericht zweiter Instanz unter den Treffern: LG für ZRS Wien (RWZ0000219). Rechtssätze im Wortlaut:
* § 292i, LG für ZRS Wien **RWZ0000219** (`ECLI:AT:LG00003:2020:RWZ0000219`, 47R173/20v; 2020-09-03): »Leistungen nach dem Härtefallfondsgesetz sind unpfändbar im Sinn des § 290 Abs 1 EO und genießen Kontenschutz nach § 292i EO.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz; dehnt den Kontenschutz auf eine unpfändbare Leistung aus, der Wortlaut nennt beschränkt pfändbare Geldforderungen (siehe Spannungen): `aufhebungNach292i` mit `Einkuenfte292i.unpfaendbar`.
* § 292i, OGH **RS0132235** (`ECLI:AT:OGH0002:2018:RS0132235`, 9Ob22/18b; 2018-06-28): »Mangels spezieller Vorschriften über den Kontenschutz eines Schuldners gegenüber einem Kreditinstitut, das als Kreditgeber im Zusammenhang mit der Geltendmachung eines Pfandrechts mit ihrer offenen Kreditforderung gegenüber einem auf dem Girokonto des Kreditnehmers bestehenden Guthaben aufrechnet, ist eine analoge Anwendung des § 292i EO auf diesen Fall geboten.« Einordnung: **Analogie** des OGH: die Aufrechnung des Kreditinstituts wie eine Pfändung (siehe Spannungen): `aufhebungNach292i` mit `Eingriff292i.aufrechnungKreditgeber`. Abs 1 lautete 2018 bis auf die Postsparkasse wie heute (`NOR12036403`); dass das auch 2018 galt, ist Folgerung.
* § 292j, OGH **RS0112384** (`ECLI:AT:OGH0002:1999:RS0112384`, 9ObA105/99b; 9ObA159/07h; 8ObA86/07s; 2008-01-16): »Eine Schuldtilgung soll nur dann nicht eintreten, wenn den Drittschuldner "etwa" bei der Ermittlung der Berechnungsgrundlage und Berechnung des unpfändbaren Freibetrags ein grobes Verschulden trifft.« Einordnung: Zu § 292j in der Fassung bis 30. 6. 2021 (`NOR40021420`), deren Abs 1 wortgleich im heutigen § 292f Abs 1 steht (Wortlautvergleich); gehört zu § 292f und ist im Modul Drittschuldner292f modelliert, nicht hier.
* § 292j, OGH **RS0115869** (`ECLI:AT:OGH0002:2001:RS0115869`, 9ObA220/01w; 9ObA159/07h; 8ObA86/07s; 2008-01-16): »Diese Bestimmung hat somit das Rechtsverhältnis des Drittschuldners zum betreibenden Gläubiger, nicht jedoch sein Verhältnis zum Verpflichteten im Auge.« Einordnung: Wie RS0112384 zur früheren Gliederung (heute § 292f); im Modul Drittschuldner292f modelliert, nicht hier.
* § 293, OGH **RS0110621** (`ECLI:AT:OGH0002:1998:RS0110621`, 10ObS245/98x; 10ObS392/98i; 10ObS123/01p; 10ObS252/01h; 10ObS152/01b; 10ObS215/01t; 10ObS131/01i; 10ObS375/01x; 10ObS10/02x; 10ObS233/02s; 10ObS251/03i; 10ObS16/04g; 10ObS54/11f; 10ObS128/12i; 10ObS22/14d; 10ObS82/14b; 10ObS48/17g; 10ObS128/17x; 10ObS59/22g; 2023-01-17): »§ 103 Abs 2 ASVG ist eine dem eigentlichen Exekutionsrecht vorrangige speziellere Norm. Eine Aufrechnung in den pfändungsfreien Teil ist rechtlich zulässig« Einordnung: Quelle für den Vorbehalt der bestehenden Vorschriften in Abs 3 (`aufrechnung293` mit Sondervorschrift: ‚nicht geregelt‘); § 103 ASVG selbst nicht modelliert.
* § 293, OGH **RS0003952** (`ECLI:AT:OGH0002:1953:RS0003952`, 1Ob388/53; 1Ob146/38; 7Ob225/55; 1Ob369/55; 3Ob176/56; 3Ob461/53; 1Ob325/59; 1Ob1032/52; 1Ob141/62; 3Ob47/67; 1Ob262/70; 6Ob278/71; 6Ob667/89; 8Ob32/06y; 8Ob98/19y; 6Ob181/19i; 2019-11-27): »Die Aufrechenbarkeit gegenüber Unterhaltsforderungen nach § 293 Abs 3 EO ist seit Inkrafttreten der Lohnpfändungsverordnung im § 4 Abs 1 Z 2 dieses Gesetzes geregelt.« Einordnung: Zur Rechtslage des Lohnpfändungsgesetzes (Folgerung aus dem Wortlaut); nicht modelliert.
* § 293, OGH **RS0000760** (`ECLI:AT:OGH0002:1960:RS0000760`, 3Ob372/60; 3Ob230/59; 5Ob214/64; 1Ob262/70; 3Ob98/77; 3Ob102/78; 5Ob537/78; 6Ob693/78; 2Ob608/82 (2Ob609/82); 6Ob667/89; 3Ob101/00z; 4Ob204/02g; 3Ob80/03s; 7Ob246/18d; 2018-04-24): »Die Aufrechnung einer Gegenforderung ist unter den Voraussetzungen des § 4 Abs 2 LPfG gegen den pfändbaren Teil einer gesetzlichen Unterhaltsforderung und unter den Voraussetzungen des § 293 Abs 3 EO gegen eine gesetzliche Unterhaltsforderung ohne Einschränkung zulässig.« Einordnung: Quelle: Abs 3 gilt auch gegen gesetzliche Unterhaltsforderungen (`aufrechnung293` unterscheidet die Art der Forderung nicht); der Teil zum LPfG betrifft frühere Rechtslage, nicht modelliert.
* § 293, OGH **RS0013254** (`ECLI:AT:OGH0002:1993:RS0013254`, 10ObS146/93; 10ObS210/98z; 10ObS245/98x; 10ObS392/98i; 10ObS123/01p; 10ObS119/01z; 10ObS252/01h; 10ObS152/01b; 10ObS131/01i; 10ObS10/02x; 10ObS233/02s; 10ObS54/11f; 10ObS22/14d; 10ObS82/14b; 10ObS48/17g; 10ObS128/17x; 2017-11-14): »Die Pfändungsbeschränkungen der Exekutionsordnung stehen auch in der Fassung der die EO-Novelle 1991 einer Aufrechnung bis zur Hälfte der vom Versicherungsträger zu erbringenden Geldleistung im Sinne des § 103 Abs 2 ASVG nicht entgegen.« Einordnung: Wie RS0110621, Quelle für den Vorbehalt in Abs 3.
* § 293, OGH **RS0003908** (`ECLI:AT:OGH0002:1983:RS0003908`, 4Ob34/83; 4Ob190/82; 4Ob160/83; 4Ob146/84; 14Ob31/86 (14Ob32/86 -14Ob40/86); 9ObA186/88; 9ObA189/89; 2Ob81/89; 9ObA4/91; 9ObA8/91 (90bA9/91); 9ObA50/09g; 9ObA97/13z; 9ObA98/13x; 2013-11-26): »Das von der Rechtsprechung als Merkmal des "rechtlichen Zusammenhanges" herausgearbeitete Kriterium des "einheitlichen Vertrages" bzw des "einheitlichen Rechtsverhältnisses" wird durch den Bestand eines Dienstverhältnisses allein nicht immer verwirklicht.« Einordnung: Quelle für `zusammenhang293` (einheitliches Rechtsverhältnis allein genügt nicht).
* § 293, OGH **RS0003873** (`ECLI:AT:OGH0002:1983:RS0003873`, 4Ob34/83; 4Ob190/82; 4Ob72/84; 9ObA25/88; 9ObA145/90; 9ObA50/09g; 9ObA97/13z; 2013-09-27): »dass es der Schutzzweck des § 293 EO erfordert, den Begriff des rechtlichen Zusammenhanges im Sinne dieser Gesetzesstelle eng auszulegen, sodass nur solche Gegenforderungen des Durchführungsgesetzes unter Außerachtlassung des Pfändungsschutzes aufrechenbar sind, die einen unmittelbaren und engen Sachbezug zum Entgeltanspruch haben.« Einordnung: Quelle für die Wertung des engen Bezugs in `zusammenhang293`.
* § 293, OGH **RS0003899** (`ECLI:AT:OGH0002:1983:RS0003899`, 4Ob34/83; 4Ob190/82; 9ObA209/90; 9ObA97/13z; 2013-09-27): »dass zwischen den Entgeltansprüchen des Dienstnehmer und der eingewendeten Schadenersatzforderung des Dienstgebers aus einem Verhalten bei Erbringung seiner Dienstleistungen kein rechtlicher Zusammenhang besteht« Einordnung: Quelle: eine solche Schadenersatzforderung ist nach Abs 3 nur bei Vorsatz aufrechenbar (`Gegenforderung293.schadenersatz`, nicht `Gegenforderung293.zusammenhang`).
* § 293, OGH **RS0003888** (`ECLI:AT:OGH0002:1983:RS0003888`, 4Ob34/83; 9ObA25/88; 9ObA186/88; 9ObA209/90; 9ObA248/91; 9ObA50/09g; 9ObA97/13z; 2013-09-27): »reicht jedoch die bloße Rückführbarkeit beider Forderungen auf ein und dasselbe Dienstverhältnis nicht aus.« Einordnung: Wie RS0003908, Quelle für `zusammenhang293`.
* § 293, OGH **RS0121046** (`ECLI:AT:OGH0002:2006:RS0121046`, 8Ob32/06y; 9ObA97/13z; 2013-09-27): »Ein rechtlicher Zusammenhang gemäß § 293 Abs 3 EO liegt vor, wenn Forderungen aus einem einheitlichen Rechtsverhältnis hergeleitet werden. Außerdem muss unmittelbarer enger Bezug bestehen und bei der Beurteilung dem Schutzzweck der Norm Rechnung getragen werden.« Einordnung: Quelle für `zusammenhang293` (einheitliches Rechtsverhältnis als Tatsache und enger Bezug als Wertung, beide nötig).
* § 293, OGH **RS0003964** (`ECLI:AT:OGH0002:1988:RS0003964`, 9ObA25/88; 9ObA97/13z; 2013-09-27): »Keine Kompensation des unpfändbaren Anspruches auf Urlaubsabfindung mit einer Überzahlung an Krankengeldzuschuss.« Einordnung: Einzelfall zur Wertung des engen Bezugs (Folgerung: kein Zusammenhang); nicht eigens modelliert.

## Spannungen

### Kontenschutz für unpfändbare Leistungen
**Art:** Gerichte

**Wortlaut:** § 292i Abs 1 EO (`NOR40233796`): „Werden beschränkt pfändbare Geldforderungen auf das Konto des Verpflichteten bei einem Kreditinstitut überwiesen, so ist eine Pfändung des Guthabens auf Antrag des Verpflichteten vom Exekutionsgericht insoweit aufzuheben, als das Guthaben dem der Pfändung nicht unterworfenen Teil der Einkünfte für die Zeit von der Pfändung bis zum nächsten Zahlungstermin entspricht.“

**Rechtsprechung:** LG für ZRS Wien RWZ0000219, 47R173/20v, 2020-09-03: »Leistungen nach dem Härtefallfondsgesetz sind unpfändbar im Sinn des § 290 Abs 1 EO und genießen Kontenschutz nach § 292i EO.«

**Modell:** `aufhebungNach292i` gibt bei einer unpfändbaren Leistung nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung die Aufhebung im Umfang der ganzen Leistung für die Zeit; `aufhebung292i` gibt dort offen (`aufhebung292i_beispiele`).

### Aufrechnung des kreditgebenden Kreditinstituts
**Art:** Analogie

**Wortlaut:** § 292i Abs 1 EO (`NOR40233796`): „so ist eine Pfändung des Guthabens auf Antrag des Verpflichteten vom Exekutionsgericht insoweit aufzuheben“

**Rechtsprechung:** OGH RS0132235, 9Ob22/18b, 2018-06-28: »ist eine analoge Anwendung des § 292i EO auf diesen Fall geboten.«

**Modell:** `aufhebungNach292i` gibt bei der Aufrechnung nach dem Wortlaut ‚nicht geregelt‘ (eine Pfändung liegt nicht vor), nach der Rechtsprechung wie bei einer Pfändung; `aufhebung292i` gibt offen (`aufhebung292i_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚für die Zeit von der Pfändung bis zum nächsten Zahlungstermin‘ (§ 292i Abs 1):** anteilig nach Tagen, mit oder ohne den Pfändungstag, auf ganze Cent ab- oder aufgerundet; der Rahmen umfasst alle vier Rechnungen (`rahmen292i`, `rahmen292i_grenzen`). Der Zahlungstermin selbst zählt nicht mehr zur Zeit (an ihm fließen neue Einkünfte).
* **‚erst 14 Tage nach der Zustellung‘ (§ 292i Abs 2):** ob am 14. Tag schon geleistet werden darf (Abstand) oder erst am 15. (vierzehn volle Tage dazwischen): Zählweise als Eingabe (`Edikt167.Zaehlung175`, `freiAb292i`, `leistungNach292i`), beide gerechnet, am 14. Tag offen (`leistung292i`).
* **‚mindestens vier Wochen vorher‘ (§ 292j Abs 1 Satz 2):** 28 oder 29 Tage vor dem Gebrauch (`Edikt167.Zaehlung175`) und ob ein freier Tag das Ende vorverlegt (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`), gerechnet in `ankuendigung292j`. Eine verspätete Ankündigung nennt keine Rechtsfolge; das Recht nach Satz 1 hängt nicht an ihr (Ordnungsvorschrift).
* **‚erst nach Ablauf eines Jahres‘ (§ 292j Abs 2 Satz 3):** ab der letzten Abrechnung (Annahme), Jahrestag offen (`abgelaufen292i`), keine Verschiebung.

## Befunde

* **§ 292i Abs 1 (`rahmen292i_grenzen`):** Für alle Eingaben liegt der Rahmen des dem Verpflichteten zu belassenden Teils zwischen null und dem unpfändbaren Teil der Einkünfte des Zeitraums, unten nie über oben; ab dem vorigen Zahlungstermin gepfändet, bleibt der ganze Teil (`rahmen292i_voll`).
* **§ 292i Abs 3 Satz 2 (`vorweg292i_deckel`):** Für alle Eingaben ist eine vorweg freigegebene Summe über dem voraussichtlich nach Abs 1 zu belassenden Betrag ausgeschlossen, auch wenn der Verpflichtete sie dringend braucht und alles glaubhaft macht.
* **§ 292i Abs 1 (`aufhebung292i_ohne_antrag`):** Für alle Eingaben und beide Sichten ist ohne Antrag des Verpflichteten keine Aufhebung zu verfügen (‚ausgeschlossen‘, wo Abs 1 greift, sonst ‚nicht geregelt‘).
* **§ 292i Abs 2 (`leistung292i_grenzen`):** Bei Zustellung am 24. 11. 2026 darf aus dem Guthaben am 7. 12. nicht geleistet werden, am 8. 12. (Feiertag, 14. Tag) ist es nach der Zählweise offen (Abstand: frei, volle Tage: gesperrt), ab 9. 12. sagt Abs 2 nichts mehr dagegen; ein Samstag oder Sonntag am Ende verschiebt nichts.
* **§ 292j Abs 4 (`einstellung292j_unterhalt`):** Für alle Eingaben gibt es keine Einstellung wegen fehlender Quittung oder Aufstellung, wenn die Exekution nur wegen laufenden Unterhalts oder anderer wiederkehrender Leistungen geführt wird.
* **§ 293 Abs 3 (`aufrechnung293_beispiele`):** Gegen den unpfändbaren Teil darf ohne Sondervorschrift nur mit Vorschuss, zusammenhängender Gegenforderung oder vorsätzlichem Schadenersatz aufgerechnet werden; der Zusammenhang verlangt nach OGH RS0121046 ein einheitliches Rechtsverhältnis und einen engen Bezug.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = ‚besteht‘; ‚nur‘, ‚erst‘, ‚auf Antrag‘ (§ 292i Abs 1 und 2, § 292j Abs 2 Satz 3, § 293 Abs 3) = notwendige Bedingung; ‚insoweit … als‘ (§ 292i Abs 1) = Grenze, darüber ‚ausgeschlossen‘; ‚darf … nicht übersteigen‘, ‚ist nicht einzuvernehmen‘, ‚besteht nicht‘, ‚ohne rechtliche Wirkung‘, ‚weder … noch‘ = ‚ausgeschlossen‘; Schweigen des Textes = ‚nicht geregelt‘. Bei § 292i Abs 3 Satz 4 heißt ‚ausgeschlossen‘ ‚keine Einvernehmung‘, bei § 293 ‚keine rechtliche Wirkung‘ bzw. ‚unzulässig‘.
* Beträge in Cent, Tage als `KalenderTag`. Die Art der Einkünfte, der Eingriff, Antrag, natürliche Person, Zahlungstermine, feste Beträge, Erhalt und Zugang der Aufstellung, Aufforderung, Übersendung und Art der Exekution sind Tatsachen; dringender Bedarf (Betrag in Cent) ist Eingabe; Glaubhaftmachung, Zumutbarkeit des Aufschubs, enger Bezug, Widerspruch zu den Pfändungsbeschränkungen und der Zweck des Entziehens sind Wertungen.
* Keine Verschiebung in § 292i Abs 2: Abs 2 setzt keine Frist für eine Handlung, sondern eine Wartezeit, vor deren Ablauf nicht geleistet werden darf; die Regeln über das Ende einer Frist an einem Samstag, Sonntag oder Feiertag betreffen Fristen für Handlungen. Gerechnet als Zeitablauf (`Grundlagen.Fristende.Fristfunktion.zeitablauf`); `leistung292i_grenzen` zeigt es am 14. Tag auf dem 8. 12. (Feiertag) und am 15. Tag auf einem Sonntag.
* Rundung: Den unpfändbaren Teil der Einkünfte (`teil292i`) rechnen `Existenzminimum.freibetrag` und `Unterhaltsexekution.freibetrag291b` mit der in `Existenzminimum` fest gewählten Rundung (Abschnitt ‚Annahmen (Rundung …)‘ dort); `Freibetrag291a` führt die Rundungen als Lesarten und zeigt ihren Unterschied (`Freibetrag291a.grundbetrag291a_rundung`). An Cent-Grenzen des Rahmens nach Abs 1 kann die Lesart das Ergebnis entscheiden.
* Unmögliche Eingaben ergeben `none`: Pfändung vor dem vorigen oder ab dem nächsten Zahlungstermin, eine Aufhebung über das Guthaben, eine Exekution wegen Unterhalts mit mehr Exekution führenden als Unterhaltsberechtigten (`teil292i`), ein Gebrauch vor der Ankündigung, eine neuerliche Abrechnung vor der letzten.

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 142 Mutanten, 114 gültig, 102 getötet, 12 überlebt, 28 ungültig. Gegen die Überlebenden kamen Beispiele dazu (Aufhebung genau an der oberen Grenze in `aufhebung292i_beispiele`; Ankündigung am Tag des Gebrauchs, ein Gebrauch ohne Feiertag und der Rand der Tageszählung in `ankuendigung292j_grenzen`; Verlangen am Tag der letzten Abrechnung in `neuerlich292j_grenzen`), und die gleichwertige Abfrage von `pflicht292j` in `einstellungVerpflichteter292j` wurde durch die Bedingung selbst ersetzt. Zweiter voller Lauf: 138 Mutanten, 110 gültig, 107 getötet, 3 überlebt, 28 ungültig; keine Definition ohne Killer, jeder Satz bricht unter einem Mutanten. Die drei Überlebenden sind gleichwertig:
* `aufhebungNach292i`, `rahmen292i 0` statt `rahmen292i 1` im Zweig ohne Teil: dort zählt nur, ob die Tage möglich sind (`none`), und das hängt nicht vom Teil ab.
* `aufhebung292i`, `beide5b a b` gegen `beide5b b a`: `Zustaendigkeit5b.beide5b` ist symmetrisch.
* `zusammenhang293`, Reihenfolge in `Wertung.und`: die Verknüpfung ist symmetrisch.

`einvernehmung292i` hat keinen gültigen Werkzeug-Mutanten; zwei Handmutanten (`folgeWenn` und `notwendigeBedingung` statt `ausschlussWenn`, Kopie unter `~/scratch/eo/tmp-B16/hm`) bricht `vorweg292i_beispiele`.

Review-Fix (Befunde 3 und 4): gezielter Lauf auf `aufhebungNach292i`, `aufhebung292i`, `freiAb292i`, `leistungNach292i` und `leistung292i` (`-j 1`, Verzeichnis `~/scratch/mut/eo/fix16/Kontenschutz292i`): 42 Mutanten, 30 gültig, 28 getötet, 2 überlebt, 12 ungültig; keine dieser Definitionen ohne Killer. Die zwei Überlebenden sind die oben begründeten (`rahmen292i 0` statt `rahmen292i 1` im Zweig ohne Teil; vertauschte Argumente von `Zustaendigkeit5b.beide5b` in `aufhebung292i`).

## Nicht modelliert

* @nicht-modelliert p292i/abs3/satz3: Die Glaubhaftmachung ist als Wertung im Ergebnis von `vorweg292i` gerechnet; was glaubhaft zu machen ist (Überweisung beschränkt pfändbarer Forderungen, dringender Bedarf), sind die Eingaben derselben Funktion. Eine eigene Rechtsfolge nennt Satz 3 nicht.
* § 103 ASVG und andere ‚bereits bestehende Vorschriften‘ (§ 293 Abs 3) sind eine Eingabe; die Höhe des Abzugs eines Vorschusses rechnet `Forderungen289.rechnung290c` (§ 290c).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 292i, 292j, 293 EO, OGH RS0132235, RS0121046, LG für ZRS Wien RWZ0000219 | `rahmen292i_grenzen`, `vorweg292i_deckel`, `leistung292i_grenzen`, `einstellung292j_unterhalt`, `aufrechnung293_beispiele`

namespace AustrianLawLean.EO.Kontenschutz292i

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Existenzminimum (Zeitraum freibetrag)
open AustrianLawLean.EO.Unterhaltsexekution (freibetrag291b)
open AustrianLawLean.EO.Forderungen289 (Exekution290a)

/-! ## Zeitablauf -/

/-- Ist ein Zeitraum, dessen rechnerisches Ende der Tag mit der Nummer `ende` ist (Zeitablauf ohne Verschiebung, `Grundlagen.Fristende.Fristfunktion.zeitablauf`), am Tag abgelaufen? Nach dem Ende `ja`, davor `nein`; am Endtag selbst ist offen, ob der Tag noch zum Zeitraum gehört (Zählweise: Abstand oder volle Zeit dazwischen, wie `Edikt167.Zaehlung167`).
    * Keine Stelle des Gesetzes; Baustein für Wartefristen dieses Pakets. -/
def abgelaufen292i (ende : Nat) (tag : KalenderTag) : Wertung :=
  let e := (Fristfunktion.zeitablauf.ende argKalender ende).frueh
  if e < tag.val.toTag then .ja
  else if tag.val.toTag < e then .nein
  else .offen

/-! ## Kontenschutz (§ 292i) -/

/-- **§ 292i Abs 1 (unpfändbarer Teil der Einkünfte je Zahlungszeitraum):** Der der Pfändung nicht unterworfene Teil beschränkt pfändbarer Einkünfte (Cent) im Zahlungszeitraum: bei gewöhnlicher Exekution der Freibetrag nach § 291a (`Existenzminimum.freibetrag`), bei Exekution wegen Unterhalts nach § 291b (`Unterhaltsexekution.freibetrag291b`). Mehr Exekution führende als Unterhaltsberechtigte: `none` (wie `Forderungen289.grenze290a`). Rundung wie in `Existenzminimum` fest gewählt (je Person, Tagesteil auf Cent); die anderen Lesarten zeigt `Freibetrag291a` (Annahme im Kopf).
    * @key p292i/abs1 -/
def teil292i (e : Exekution290a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) (n bg : Nat) : Option Nat :=
  match e with
  | .gewoehnlich => some (freibetrag z r sonderzahlungen n bg)
  | .unterhalt k => if k ≤ n then some (freibetrag291b z r sonderzahlungen n k bg) else none

/-- **§ 292i Abs 1 (Rahmen):** Der Teil des unpfändbaren Betrags eines Zahlungszeitraums (Cent) ‚für die Zeit von der Pfändung bis zum nächsten Zahlungstermin‘, als Rahmen (unten, oben): anteilig nach Tagen des Zeitraums vom vorigen bis zum nächsten Zahlungstermin; unten ohne den Pfändungstag und abgerundet, oben mit dem Pfändungstag und aufgerundet (Wortlautfrage im Kopf). Eine Pfändung vor dem vorigen oder ab dem nächsten Zahlungstermin ist unmöglich: `none`.
    * @key p292i/abs1 -/
def rahmen292i (teil : Nat) (voriger pfaendung naechster : KalenderTag) : Option (Nat × Nat) :=
  let v := voriger.val.toTag
  let p := pfaendung.val.toTag
  let n := naechster.val.toTag
  if p < v || n ≤ p then none
  else
    let periode := n - v
    let mit := n - p
    let ohne := mit - 1
    some (teil * ohne / periode, (teil * mit + periode - 1) / periode)

/-- Welche Einkünfte auf das Konto überwiesen werden (§ 292i Abs 1). -/
inductive Einkuenfte292i where
  /-- Beschränkt pfändbare Geldforderungen; ihr unpfändbarer Teil im Zahlungszeitraum (Cent, etwa nach `teil292i`). -/
  | beschraenkt (teil : Nat)
  /-- Eine nach § 290 Abs 1 unpfändbare Leistung; ihr Betrag im Zahlungszeitraum (Cent; LG für ZRS Wien RWZ0000219). -/
  | unpfaendbar (betrag : Nat)
  /-- Andere Einkünfte (voll pfändbar). -/
  | andere
  deriving DecidableEq, Repr

/-- Wodurch auf das Guthaben gegriffen wird. -/
inductive Eingriff292i where
  /-- Eine Pfändung des Guthabens im Exekutionsverfahren. -/
  | pfaendung
  /-- Die Aufrechnung des Kreditinstituts als Kreditgeber mit seiner Kreditforderung (OGH RS0132235). -/
  | aufrechnungKreditgeber
  deriving DecidableEq, Repr

/-- **§ 292i Abs 1 (je Sicht):** Ist der Eingriff in das Guthaben auf Antrag des Verpflichteten im Umfang eines Betrags (Cent) aufzuheben? Nach dem **Wortlaut** nur bei beschränkt pfändbaren Einkünften und einer Pfändung; nach der **Rechtsprechung** auch bei einer unpfändbaren Leistung (LG für ZRS Wien RWZ0000219, ihr ganzer Betrag ist der nicht unterworfene Teil) und bei der Aufrechnung des kreditgebenden Kreditinstituts (OGH RS0132235, Analogie). In anderen Fällen sagt Abs 1 nichts (‚Werden … überwiesen, so‘ ohne ‚nur‘). Sonst ‚auf Antrag‘ als notwendige Bedingung (ohne Antrag `ausgeschlossen`, wie ‚auf Antrag‘ in §§ 292 bis 292c) und ‚insoweit … als‘ als Grenze: bis zum Kleineren aus Guthaben und unterer Grenze des Rahmens (`rahmen292i`) `besteht`, über dem Kleineren aus Guthaben und oberer Grenze `ausgeschlossen`, dazwischen `offen`. Unmögliche Tage wie `rahmen292i` und eine Aufhebung über das Guthaben: `none`. Der unpfändbare Teil ist Eingabe; seine Rundung legt die rechnende Funktion fest (`teil292i`, feste Lesart in `Existenzminimum`).
    * @key p292i/abs1 -/
def aufhebungNach292i (s : Sicht5b) (ek : Einkuenfte292i) (g : Eingriff292i) (antrag : Bool) (guthaben : Nat)
    (voriger pfaendung naechster : KalenderTag) (betrag : Nat) : Option Ausgang :=
  let teil : Option Nat := match ek, s with
    | .beschraenkt t, _ => some t
    | .unpfaendbar b, .rechtsprechung => some b
    | _, _ => none
  let eingriffErfasst : Bool := g == .pfaendung || s == .rechtsprechung
  if guthaben < betrag then none
  else match teil with
    | none => (rahmen292i 0 voriger pfaendung naechster).map fun _ => .nichtGeregelt
    | some t => (rahmen292i t voriger pfaendung naechster).map fun r =>
      if !eingriffErfasst then .nichtGeregelt
      else if !antrag then .ausgeschlossen
      else if betrag ≤ min guthaben r.1 then .besteht
      else if min guthaben r.2 < betrag then .ausgeschlossen
      else .offen

/-- **§ 292i Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `aufhebungNach292i`.
    * @key p292i/abs1 -/
def aufhebung292i (ek : Einkuenfte292i) (g : Eingriff292i) (antrag : Bool) (guthaben : Nat)
    (voriger pfaendung naechster : KalenderTag) (betrag : Nat) : Option Ausgang :=
  match aufhebungNach292i .wortlaut ek g antrag guthaben voriger pfaendung naechster betrag,
    aufhebungNach292i .rechtsprechung ek g antrag guthaben voriger pfaendung naechster betrag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 292i Abs 2 (erster freier Tag, eine Zählweise):** Ab welchem Tag ist die Wartezeit ‚erst 14 Tage nach der Zustellung des Überweisungsbeschlusses an den Drittschuldner‘ vorbei? Nach `Edikt167.Zaehlung175.abstand` am 14. Tag nach der Zustellung, nach `Edikt167.Zaehlung175.volleTage` (vierzehn volle Tage dazwischen) am 15. Tag. Zeitablauf ohne Verschiebung (`Grundlagen.Fristende.Fristfunktion.zeitablauf`): fällt der Tag auf einen Samstag, Sonntag oder Feiertag, rückt er nicht (Annahme im Kopf).
    * @key p292i/abs2 -/
def freiAb292i (z : Edikt167.Zaehlung175) (zustellung : KalenderTag) : Ende :=
  let tage := match z with
    | .abstand => 14
    | .volleTage => 15
  Fristfunktion.zeitablauf.ende argKalender (zustellung.val.toTag + tage)

/-- **§ 292i Abs 2 (eine Zählweise):** Darf am Tag aus einem dem betreibenden Gläubiger überwiesenen, bei einem Kreditinstitut gepfändeten Guthaben geleistet oder der Betrag hinterlegt werden? Ist der Verpflichtete eine natürliche Person (Tatsache), ‚erst‘ ab dem Tag nach `freiAb292i`: notwendige Bedingung (vorher `ausgeschlossen`, ab dann ‚nicht geregelt‘). Sonst sagt Abs 2 nichts.
    * @key p292i/abs2 -/
def leistungNach292i (z : Edikt167.Zaehlung175) (natuerlichePerson : Bool) (zustellung tag : KalenderTag) : Ausgang :=
  if natuerlichePerson then notwendigeBedingung (Wertung.ofBool (decide ((freiAb292i z zustellung).frueh ≤ tag.val.toTag)))
  else .nichtGeregelt

/-- **§ 292i Abs 2 (beide Zählweisen):** Nach beiden Zählweisen gleich, dann dieser Ausgang; sonst `offen` (am 14. Tag nach der Zustellung).
    * @key p292i/abs2 -/
def leistung292i (natuerlichePerson : Bool) (zustellung tag : KalenderTag) : Ausgang :=
  let a := leistungNach292i .abstand natuerlichePerson zustellung tag
  let b := leistungNach292i .volleTage natuerlichePerson zustellung tag
  if a = b then a else .offen

/-- **§ 292i Abs 3 Satz 1 bis 3:** Ist die Pfändung des Guthabens im Umfang eines Betrags (Cent) vorweg aufzuheben? Satz 2: über dem Betrag, der voraussichtlich nach Abs 1 zu belassen ist (obere Grenze des Rahmens nach `rahmen292i`, höchstens das Guthaben), ‚darf … nicht‘: `ausgeschlossen`, in jedem Fall. Über dem dringenden Bedarf bis zum nächsten Zahlungstermin (Betrag, Eingabe) sagt Satz 1 nichts. Sonst die Pflicht des Satzes 1, sofern glaubhaft gemacht ist (Satz 3, Wertung: dass beschränkt pfändbare Forderungen überwiesen wurden und der Bedarf besteht); über der unteren Grenze des Rahmens höchstens `offen`.
    * @key p292i/abs3/satz1
    * @key p292i/abs3/satz2 -/
def vorweg292i (glaubhaft : Wertung) (bedarf guthaben : Nat) (r : Nat × Nat) (betrag : Nat) : Ausgang :=
  if min guthaben r.2 < betrag then .ausgeschlossen
  else if bedarf < betrag then .nichtGeregelt
  else if betrag ≤ min guthaben r.1 then folgeWenn glaubhaft
  else match folgeWenn glaubhaft with
    | .besteht => .offen
    | x => x

/-- **§ 292i Abs 3 Satz 4:** Ist der betreibende Gläubiger vor der Vorweg-Aufhebung einzuvernehmen? ‚ist nicht einzuvernehmen, wenn der … Aufschub dem Verpflichteten nicht zuzumuten ist‘ (Wertung): dann `ausgeschlossen` (keine Einvernehmung); sonst sagt Satz 4 nichts.
    * @key p292i/abs3/satz4 -/
def einvernehmung292i (aufschubUnzumutbar : Wertung) : Ausgang :=
  ausschlussWenn aufschubUnzumutbar

/-! ## Aufstellung über die offene Forderung (§ 292j) -/

/-- **§ 292j Abs 1 Satz 1, erster Halbsatz:** Ist der Drittschuldner berechtigt, das Zahlungsverbot nicht weiter zu berücksichtigen? Bei einer Gehalts- oder anderen in fortlaufenden Bezügen bestehenden Forderung (Tatsache), nach vollständiger Zahlung der in der Exekutionsbewilligung genannten festen Beträge (Tatsache), ‚bis er … eine Aufstellung … erhält‘ (Tatsache): `besteht`. Sonst sagt der Satz nichts. Die Ankündigung nach Satz 2 ist Ordnungsvorschrift ohne genannte Folge und keine Voraussetzung (`ankuendigung292j`).
    * @key p292j/abs1/satz1 -/
def recht292j (fortlaufend festeBetraegeBezahlt aufstellungErhalten : Bool) : Ausgang :=
  if fortlaufend && festeBetraegeBezahlt && !aufstellungErhalten then .besteht else .nichtGeregelt

/-- **§ 292j Abs 1 Satz 2 (eine Zählweise):** Bis zu welchem Tag ist der Gebrauch des Rechts anzukündigen? ‚mindestens vier Wochen vorher‘: 28 Tage (Abstand) oder 29 Tage (volle Tage, `Edikt167.Zaehlung175`) vor dem Tag des Gebrauchs, zurückberechnet (`Grundlagen.Fristende.Fristfunktion.rueckwaerts`). Ein Gebrauch, vor dem seit dem 1. 1. 2000 keine 29 Tage liegen: `none` (die freien Tage davor sind nicht belegt).
    * @key p292j/abs1/satz2 -/
def ankuendigungEnde292j (z : Edikt167.Zaehlung175) (k : Fristkalender) (gebrauch : KalenderTag) : Option Ende :=
  let tage := match z with
    | .abstand => 28
    | .volleTage => 29
  if gebrauch.val.toTag < Datum.toTag ⟨2000, 1, 1⟩ + 29 then none
  else some (Fristfunktion.rueckwaerts.ende k (gebrauch.val.toTag - tage))

/-- **§ 292j Abs 1 Satz 2 (beide Zählweisen):** Ist die Ankündigung rechtzeitig? Nach beiden Zählweisen gleich, dann diese Wertung, sonst `offen`. Ein Gebrauch vor der Ankündigung ist als Fall des Satzes 2 unmöglich (‚vorher‘): `none`; ebenso wie `ankuendigungEnde292j`.
    * @key p292j/abs1/satz2 -/
def ankuendigung292j (k : Fristkalender) (ankuendigung gebrauch : KalenderTag) : Option Wertung :=
  if gebrauch.val.toTag < ankuendigung.val.toTag then none
  else match ankuendigungEnde292j .abstand k gebrauch, ankuendigungEnde292j .volleTage k gebrauch with
    | some a, some b =>
      let x := a.rechtzeitig ankuendigung.val.toTag
      let y := b.rechtzeitig ankuendigung.val.toTag
      some (if x = y then x else .offen)
    | _, _ => none

/-- Wer was übersenden muss oder wem eine Aufstellung zugeht (§ 292j Abs 1 Satz 1 zweiter Halbsatz, Abs 2 Satz 1 und 2). -/
inductive Uebersendung292j where
  /-- Die Aufstellung nach Abs 1 auch an den Verpflichteten. -/
  | aufstellungAnVerpflichteten
  /-- Quittung und Höhe der offenen Forderung an den Verpflichteten nach seiner Aufforderung (Abs 2 Satz 1). -/
  | quittungAnVerpflichteten
  /-- Die Aufstellung nach Abs 2 auch an den Drittschuldner (Abs 2 Satz 2). -/
  | aufstellungAnDrittschuldner
  deriving DecidableEq, Repr

/-- **§ 292j Abs 1 Satz 1 zweiter Halbsatz, Abs 2 Satz 1 und 2, Abs 4:** Trifft den betreibenden Gläubiger oder den Verwalter die Pflicht? Wird die Exekution ‚nur zur Hereinbringung des laufenden gesetzlichen Unterhalts oder anderer wiederkehrender Leistungen geführt‘ (Tatsache), ‚besteht nicht‘ (Abs 4): `ausgeschlossen`. Sonst: die Aufstellung nach Abs 1 an den Verpflichteten, wenn eine Aufstellung an den Drittschuldner ergeht (Tatsache); Quittung und Höhe der offenen Forderung nach einer schriftlichen Aufforderung des Verpflichteten (Tatsache); die Aufstellung nach Abs 2 auch an den Drittschuldner nach einer solchen Aufforderung: je `besteht`, sonst ‚nicht geregelt‘.
    * @key p292j/abs1/satz1
    * @key p292j/abs2/satz1
    * @key p292j/abs2/satz2
    * @key p292j/abs4 -/
def pflicht292j (nurLaufend aufstellungAnDrittschuldner aufgefordert : Bool) : Uebersendung292j → Ausgang
  | u =>
    if nurLaufend then .ausgeschlossen
    else match u with
      | .aufstellungAnVerpflichteten => if aufstellungAnDrittschuldner then .besteht else .nichtGeregelt
      | _ => if aufgefordert then .besteht else .nichtGeregelt

/-- **§ 292j Abs 1 Satz 3:** Ist die Exekution einzustellen, weil dem Drittschuldner keine Aufstellung des betreibenden Gläubigers zukommt? Hat der Drittschuldner das Recht nach Satz 1 (fortlaufende Bezüge, feste Beträge gezahlt; `recht292j` mit nicht erhaltener Aufstellung), auf seinen Antrag (Tatsache): `besteht`; sonst sagt Satz 3 nichts. Wird nur wegen laufenden Unterhalts oder wiederkehrender Leistungen Exekution geführt, besteht keine Pflicht zur Aufstellung (Abs 4): ‚nicht geregelt‘ (Abs 4 nennt dazu keine Folge für Satz 3; Wortlautfrage).
    * @key p292j/abs1/satz3 -/
def einstellungDrittschuldner292j (nurLaufend fortlaufend festeBetraegeBezahlt aufstellungZugekommen antrag : Bool) : Ausgang :=
  if nurLaufend || !antrag then .nichtGeregelt
  else recht292j fortlaufend festeBetraegeBezahlt aufstellungZugekommen

/-- **§ 292j Abs 2 Satz 1 und 4, Abs 4:** Hat das Exekutionsgericht auf Antrag des Verpflichteten die Exekution am Tag einzustellen, weil der betreibende Gläubiger der Aufforderung nicht nachgekommen ist? Die Pflicht nach Abs 2 Satz 1 muss bestehen (wird nur wegen laufenden Unterhalts oder wiederkehrender Leistungen Exekution geführt, besteht sie nach Abs 4 nicht, `pflicht292j`); ob die Frist von vier Wochen ab der Aufforderung versäumt ist, rechnet `Saeumnis55a.fristVersaeumt56` (28 Tage). Die Quittung geht an den Verpflichteten, nicht an das Gericht: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Versäumt und Antrag (Tatsache): `besteht`; offen `offen`; sonst ‚nicht geregelt‘. Unmögliche Tage (Übersendung vor der Aufforderung): `none`.
    * @key p292j/abs2/satz1
    * @key p292j/abs2/satz4
    * @key p292j/abs4 -/
def einstellungVerpflichteter292j (k : Fristkalender) (nurLaufend antrag : Bool) (aufforderung : KalenderTag)
    (uebersendung : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match Saeumnis55a.fristVersaeumt56 .materiell k aufforderung 28 uebersendung tag with
  | none => none
  | some v =>
    if nurLaufend || !antrag then some .nichtGeregelt
    else some (folgeWenn v)

/-- **§ 292j Abs 1 Satz 4 und Abs 2 Satz 5 mit § 55 Abs 1:** Genügt die Form der vorgeschriebenen Einvernehmung des betreibenden Gläubigers vor der Entscheidung über die Einstellung? Die Einvernehmung ist ‚vom Gesetz angeordnet‘; die Form rechnet `Bewilligungsverfahren54b.form55` (schriftlich oder mündlich mit Vermerk genügt). Umfangssatz des Verweises: `einvernehmung292j_form`.
    * @key p292j/abs1/satz4
    * @key p292j/abs2/satz5 -/
def einvernehmung292j (f : Bewilligungsverfahren54b.Form55) : Ausgang :=
  Bewilligungsverfahren54b.form55 true f

/-- **§ 292j Abs 2 Satz 3:** Darf der Verpflichtete am Tag eine neuerliche Abrechnung verlangen? ‚erst nach Ablauf eines Jahres‘ seit der letzten Abrechnung (Tag; Jahrestag `offen`, `abgelaufen292i`) ‚oder nach Tilgung der festen Beträge‘ (Tatsache): notwendige Bedingung (fehlt beides, `ausgeschlossen`; sonst ‚nicht geregelt‘). Die erste Abrechnung beschränkt Satz 3 nicht (‚nicht geregelt‘). Ein Verlangen vor der letzten Abrechnung ist unmöglich: `none`.
    * @key p292j/abs2/satz3 -/
def neuerlich292j (letzte : Option KalenderTag) (getilgt : Bool) (tag : KalenderTag) : Option Ausgang :=
  match letzte with
  | none => some .nichtGeregelt
  | some l =>
    if tag.val.toTag < l.val.toTag then none
    else some (notwendigeBedingung (Wertung.oder (abgelaufen292i (Datum.plusJahre l.val 1).toTag tag) (Wertung.ofBool getilgt)))

/-- **§ 292j Abs 3:** Zahlt der Drittschuldner schuldbefreiend? In den Fällen der Abs 1 und 2 (eine Aufstellung über die offene Forderung liegt ihm vor, Tatsache) und wenn er entsprechend der Aufstellung zahlt (Tatsache): `besteht`; sonst sagt Abs 3 nichts.
    * @key p292j/abs3 -/
def schuldbefreiend292j (aufstellungVorliegend entsprechend : Bool) : Ausgang :=
  if aufstellungVorliegend && entsprechend then .besteht else .nichtGeregelt

/-! ## Zwingendes Recht (§ 293) -/

/-- Ein Rechtsgeschäft, das § 293 Abs 1, 2 oder 4 betrifft. -/
inductive Geschaeft293 where
  /-- Abs 1: ein Übereinkommen; ob zwischen dem Verpflichteten und dem Gläubiger getroffen (Tatsache) und ob es die Anwendung der Pfändungsbeschränkungen ausschließt oder beschränkt (Wertung). -/
  | uebereinkommen (zwischenVerpflichtetemUndGlaeubiger : Bool) (beschraenkt : Wertung)
  /-- Abs 2: eine Verfügung durch Abtretung, Anweisung, Verpfändung oder ein anderes Rechtsgeschäft; ob sie den Pfändungsbeschränkungen widerspricht (Wertung). -/
  | verfuegung (widersprechend : Wertung)
  /-- Abs 4: ein Übereinkommen, das der Forderung die Eigenschaft einer Forderung anderer Art beilegt; ob es dazu dient, sie der Exekution oder der Veranschlagung zu entziehen (Wertung). -/
  | umqualifizierung (umZuEntziehen : Wertung)
  deriving DecidableEq, Repr

/-- **§ 293 Abs 1, 2 und 4:** Hat das Rechtsgeschäft rechtliche Wirkung? ‚weder ausgeschlossen noch beschränkt‘ (Abs 1), ‚ohne rechtliche Wirkung‘ (Abs 2 und 4): `ausgeschlossen`, wenn die Wertung zutrifft; sonst sagen die Absätze nichts. Ein Übereinkommen mit anderen Personen als Verpflichtetem und Gläubiger regelt Abs 1 nicht.
    * @key p293/abs1
    * @key p293/abs2
    * @key p293/abs4 -/
def wirkung293 : Geschaeft293 → Ausgang
  | .uebereinkommen zwischen w => if zwischen then ausschlussWenn w else .nichtGeregelt
  | .verfuegung w => ausschlussWenn w
  | .umqualifizierung w => ausschlussWenn w

/-- **OGH RS0121046 (zu § 293 Abs 3):** Besteht ein rechtlicher Zusammenhang? Die Forderungen werden aus einem einheitlichen Rechtsverhältnis hergeleitet (Tatsache) und es besteht ein unmittelbarer enger Bezug (Wertung, OGH RS0003873; die bloße Rückführbarkeit auf dasselbe Dienstverhältnis genügt nicht, RS0003888): beides nötig.
    * @key p293/abs3 -/
def zusammenhang293 (einheitlich : Bool) (engerBezug : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einheitlich) engerBezug

/-- Die Gegenforderung, mit der gegen den der Exekution entzogenen Teil aufgerechnet wird (§ 293 Abs 3). -/
inductive Gegenforderung293 where
  /-- Zur Einbringung eines Vorschusses. -/
  | vorschuss
  /-- Eine Gegenforderung; ob sie im rechtlichen Zusammenhang steht (Wertung, etwa `zusammenhang293`). -/
  | zusammenhang (w : Wertung)
  /-- Eine Schadenersatzforderung; ob der Schaden vorsätzlich zugefügt wurde (Tatsache). Eine Schadenersatzforderung aus einem Verhalten bei der Dienstleistung steht nicht im rechtlichen Zusammenhang mit dem Entgelt (OGH RS0003899). -/
  | schadenersatz (vorsaetzlich : Bool)
  /-- Eine andere Gegenforderung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 293 Abs 3:** Ist die Aufrechnung gegen den der Exekution entzogenen Teil der Forderung zulässig? Gestattet eine bestehende Vorschrift Abzüge ohne Beschränkung auf den pfändbaren Teil (Tatsache, etwa § 103 Abs 2 ASVG nach OGH RS0110621): Abs 3 gilt nicht (‚abgesehen von‘, ‚nicht geregelt‘). Sonst ‚nur zulässig‘ zur Einbringung eines Vorschusses, einer zusammenhängenden Gegenforderung oder eines vorsätzlich zugefügten Schadens: notwendige Bedingung (erfüllt ‚nicht geregelt‘, sonst `ausgeschlossen`, offen `offen`).
    * @key p293/abs3 -/
def aufrechnung293 (sondervorschrift : Bool) : Gegenforderung293 → Ausgang
  | g =>
    if sondervorschrift then .nichtGeregelt
    else notwendigeBedingung (match g with
      | .vorschuss => .ja
      | .zusammenhang w => w
      | .schadenersatz v => Wertung.ofBool v
      | .andere => .nein)

/-! ## Sätze -/

/-- **§ 292i Abs 1 (Grenzen, für alle Eingaben):** Der Rahmen liegt zwischen null und dem unpfändbaren Teil des Zeitraums, unten nie über oben. -/
theorem rahmen292i_grenzen (t : Nat) (v p n : KalenderTag) (r : Nat × Nat) (h : rahmen292i t v p n = some r) :
    r.1 ≤ r.2 ∧ r.2 ≤ t := by
  unfold rahmen292i at h
  simp only at h
  split at h
  · cases h
  · injection h with h
    subst h
    have hp : ¬ (p.val.toTag < v.val.toTag ∨ n.val.toTag ≤ p.val.toTag) := by
      intro hh; rename_i hc; simp_all
    have h1 : v.val.toTag ≤ p.val.toTag := by omega
    have h2 : p.val.toTag < n.val.toTag := by omega
    generalize hP : n.val.toTag - v.val.toTag = P
    generalize hM : n.val.toTag - p.val.toTag = M
    have hMP : M ≤ P := by omega
    have hM1 : 1 ≤ M := by omega
    have hP0 : 0 < P := by omega
    constructor
    · show t * (M - 1) / P ≤ (t * M + P - 1) / P
      apply Nat.div_le_div_right
      have : t * (M - 1) ≤ t * M := Nat.mul_le_mul_left t (by omega)
      omega
    · show (t * M + P - 1) / P ≤ t
      apply (Nat.div_le_iff_le_mul_add_pred hP0).2
      have : t * M ≤ t * P := Nat.mul_le_mul_left t hMP
      rw [Nat.mul_comm P t]
      omega

/-- **§ 292i Abs 1 (Beispiele):** Unpfändbarer Teil 1 240 Euro im Zeitraum vom 1. 12. 2026 bis 1. 1. 2027 (31 Tage), Pfändung am 16. 12.: Rahmen 600 bis 640 Euro; am vorigen Zahlungstermin gepfändet: der ganze Teil; Pfändung am Zahlungstermin oder davor: unmöglich. -/
theorem rahmen292i_voll :
    rahmen292i 124000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) = some (60000, 64000) ∧
    rahmen292i 124000 (kt 2026 12 1) (kt 2026 12 1) (kt 2027 1 1) = some (120000, 124000) ∧
    rahmen292i 124000 (kt 2026 12 1) (kt 2027 1 1) (kt 2027 1 1) = none ∧
    rahmen292i 124000 (kt 2026 12 1) (kt 2026 11 30) (kt 2027 1 1) = none := by
  decide

/-- **§ 292i Abs 1 (Beispiele, Sichten):** Guthaben 1 000 Euro, Rahmen 600 bis 640 Euro. Beschränkt pfändbare Einkünfte, Pfändung, Antrag: 600 Euro aufzuheben, 620 und 640 offen, 650 ausgeschlossen (‚insoweit‘); ohne Antrag ausgeschlossen; über das Guthaben unmöglich. Unpfändbare Leistung und Aufrechnung des Kreditgebers: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung aufzuheben, zusammen offen; ohne Antrag oder über dem Teil nach der Rechtsprechung ausgeschlossen, zusammen offen. -/
theorem aufhebung292i_beispiele :
    aufhebung292i (.beschraenkt 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .besteht ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 62000 = some .offen ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 64000 = some .offen ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 65000 = some .ausgeschlossen ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .ausgeschlossen ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung true 50000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = none ∧
    aufhebung292i (.beschraenkt 124000) .pfaendung true 50000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 50000 = some .besteht ∧
    aufhebungNach292i .wortlaut (.unpfaendbar 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .nichtGeregelt ∧
    aufhebungNach292i .rechtsprechung (.unpfaendbar 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .besteht ∧
    aufhebung292i (.unpfaendbar 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .offen ∧
    aufhebungNach292i .wortlaut (.beschraenkt 124000) .aufrechnungKreditgeber true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .nichtGeregelt ∧
    aufhebungNach292i .rechtsprechung (.beschraenkt 124000) .aufrechnungKreditgeber true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .besteht ∧
    aufhebungNach292i .rechtsprechung (.unpfaendbar 124000) .pfaendung false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .ausgeschlossen ∧
    aufhebung292i (.unpfaendbar 124000) .pfaendung false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .offen ∧
    aufhebungNach292i .rechtsprechung (.unpfaendbar 124000) .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 64001 = some .ausgeschlossen ∧
    aufhebungNach292i .wortlaut (.beschraenkt 124000) .aufrechnungKreditgeber false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .nichtGeregelt ∧
    aufhebungNach292i .rechtsprechung (.beschraenkt 124000) .aufrechnungKreditgeber false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .ausgeschlossen ∧
    aufhebung292i .andere .pfaendung true 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .nichtGeregelt ∧
    aufhebung292i .andere .pfaendung false 100000 (kt 2026 12 1) (kt 2026 12 16) (kt 2027 1 1) 60000 = some .nichtGeregelt ∧
    aufhebung292i .andere .pfaendung true 100000 (kt 2026 12 1) (kt 2027 1 1) (kt 2027 1 1) 60000 = none := by
  decide

/-- **§ 292i Abs 1 ‚auf Antrag‘ (für alle Eingaben):** Ohne Antrag des Verpflichteten ist die Aufhebung nach jeder Sicht ausgeschlossen oder nicht geregelt, nie zu verfügen. -/
theorem aufhebung292i_ohne_antrag (s : Sicht5b) (ek : Einkuenfte292i) (g : Eingriff292i) (gh : Nat) (v p n : KalenderTag) (b : Nat)
    (x : Ausgang) (h : aufhebungNach292i s ek g false gh v p n b = some x) :
    x = .ausgeschlossen ∨ x = .nichtGeregelt := by
  unfold aufhebungNach292i at h
  simp only at h
  split at h
  · cases h
  · split at h
    · simp only [Option.map_eq_some_iff] at h
      obtain ⟨_, _, hx⟩ := h
      exact Or.inr hx.symm
    · simp only [Option.map_eq_some_iff] at h
      obtain ⟨_, _, hx⟩ := h
      subst hx
      split <;> simp

/-- **§ 292i Abs 1 mit § 291a (Beispiel):** Berechnungsgrundlage 1 500 Euro im Monat, Richtsatz 2026, Sonderzahlungen, keine Unterhaltspflichten: der unpfändbare Teil nach `Existenzminimum.freibetrag`; mehr Exekution führende als Unterhaltsberechtigte: unmöglich. -/
theorem teil292i_beispiele :
    teil292i .gewoehnlich .monat Existenzminimum.richtsatz2026 true 0 150000 = some (freibetrag .monat Existenzminimum.richtsatz2026 true 0 150000) ∧
    teil292i (.unterhalt 2) .monat Existenzminimum.richtsatz2026 true 1 150000 = none ∧
    teil292i (.unterhalt 1) .monat Existenzminimum.richtsatz2026 true 1 150000 = some (freibetrag291b .monat Existenzminimum.richtsatz2026 true 1 1 150000) := by
  decide

/-- **§ 292i Abs 2 (Grenzen):** Zustellung am Dienstag, 24. 11. 2026; der 14. Tag ist der 8. 12. (Feiertag, keine Verschiebung auf den 9. 12.). Am 7. 12. ausgeschlossen, am 8. 12. nach der Abstandszählung nicht geregelt, nach den vollen Tagen ausgeschlossen, zusammen offen; am 9. 12. nicht geregelt. Zustellung am Samstag, 28. 11. 2026: der 14. Tag ist Samstag, 12. 12. (offen), der 15. Sonntag, 13. 12.: an ihm sagt Abs 2 nichts mehr dagegen (der Sonntag verschiebt nichts). Bei einer juristischen Person sagt Abs 2 nichts. -/
theorem leistung292i_grenzen :
    (freiAb292i .abstand (kt 2026 11 24)).frueh = (kt 2026 12 8).val.toTag ∧
    (freiAb292i .volleTage (kt 2026 11 24)).spaet = (kt 2026 12 9).val.toTag ∧
    leistung292i true (kt 2026 11 24) (kt 2026 12 7) = .ausgeschlossen ∧
    leistungNach292i .abstand true (kt 2026 11 24) (kt 2026 12 8) = .nichtGeregelt ∧
    leistungNach292i .volleTage true (kt 2026 11 24) (kt 2026 12 8) = .ausgeschlossen ∧
    leistung292i true (kt 2026 11 24) (kt 2026 12 8) = .offen ∧
    leistung292i true (kt 2026 11 24) (kt 2026 12 9) = .nichtGeregelt ∧
    leistung292i true (kt 2026 11 28) (kt 2026 12 11) = .ausgeschlossen ∧
    leistung292i true (kt 2026 11 28) (kt 2026 12 12) = .offen ∧
    leistung292i true (kt 2026 11 28) (kt 2026 12 13) = .nichtGeregelt ∧
    leistung292i false (kt 2026 11 24) (kt 2026 12 7) = .nichtGeregelt := by
  decide

/-- **§ 292i Abs 3 Satz 2 (für alle Eingaben):** Über dem voraussichtlich nach Abs 1 zu belassenden Betrag ist die Vorweg-Aufhebung ausgeschlossen, bei jedem Bedarf und jeder Glaubhaftmachung. -/
theorem vorweg292i_deckel (w : Wertung) (bedarf guthaben betrag : Nat) (r : Nat × Nat) (h : min guthaben r.2 < betrag) :
    vorweg292i w bedarf guthaben r betrag = .ausgeschlossen := by
  simp [vorweg292i, h]

/-- **§ 292i Abs 3 (Beispiele):** Rahmen 600 bis 640 Euro, Guthaben 1 000 Euro, Bedarf 630 Euro. Glaubhaft: 600 Euro aufzuheben, 630 offen, 635 über dem Bedarf nicht geregelt, 650 ausgeschlossen; nicht glaubhaft nicht geregelt, offen offen. Satz 4: unzumutbarer Aufschub, keine Einvernehmung. -/
theorem vorweg292i_beispiele :
    vorweg292i .ja 63000 100000 (60000, 64000) 60000 = .besteht ∧
    vorweg292i .ja 63000 100000 (60000, 64000) 63000 = .offen ∧
    vorweg292i .ja 63000 100000 (60000, 64000) 63500 = .nichtGeregelt ∧
    vorweg292i .ja 63000 100000 (60000, 64000) 65000 = .ausgeschlossen ∧
    vorweg292i .ja 63000 50000 (60000, 64000) 55000 = .ausgeschlossen ∧
    vorweg292i .nein 63000 100000 (60000, 64000) 60000 = .nichtGeregelt ∧
    vorweg292i .offen 63000 100000 (60000, 64000) 60000 = .offen ∧
    vorweg292i .offen 63000 100000 (60000, 64000) 63000 = .offen ∧
    einvernehmung292i .ja = .ausgeschlossen ∧ einvernehmung292i .nein = .nichtGeregelt := by
  decide

/-- **§ 292j Abs 1 Satz 1 und 3 (Beispiele):** Bei fortlaufenden Bezügen nach Zahlung der festen Beträge ohne Aufstellung darf der Drittschuldner das Zahlungsverbot unberücksichtigt lassen; mit Aufstellung oder vor vollständiger Zahlung nicht geregelt. Auf seinen Antrag ist einzustellen, ohne Antrag oder bei Exekution nur wegen laufenden Unterhalts sagt Satz 3 nichts. -/
theorem recht292j_beispiele :
    recht292j true true false = .besteht ∧ recht292j true true true = .nichtGeregelt ∧
    recht292j true false false = .nichtGeregelt ∧ recht292j false true false = .nichtGeregelt ∧
    einstellungDrittschuldner292j false true true false true = .besteht ∧
    einstellungDrittschuldner292j false true true false false = .nichtGeregelt ∧
    einstellungDrittschuldner292j true true true false true = .nichtGeregelt ∧
    einstellungDrittschuldner292j false true true true true = .nichtGeregelt := by
  decide

/-- **§ 292j Abs 1 Satz 2 (Grenzen):** Gebrauch am Dienstag, 5. 1. 2027: 28 Tage vorher ist der 8. 12. 2026 (Feiertag), 29 Tage vorher der 7. 12. Ankündigung am 7. 12.: nach beiden Zählweisen rechtzeitig; am 8. 12.: offen (nach der Abstandszählung offen, ob der Feiertag auf den 7. 12. vorverlegt, nach den vollen Tagen verspätet); am 9. 12. und am Tag des Gebrauchs: verspätet. Gebrauch am Mittwoch, 13. 1. 2027 (ohne Feiertag): am 15. 12. rechtzeitig, am 16. 12. offen (Zählweise), am 17. 12. verspätet. Gebrauch vor der Ankündigung unmöglich, ebenso ein Gebrauch vor dem 30. 1. 2000 (Tageszählung). -/
theorem ankuendigung292j_grenzen :
    ankuendigung292j argKalender (kt 2026 12 7) (kt 2027 1 5) = some .ja ∧
    ankuendigung292j argKalender (kt 2026 12 8) (kt 2027 1 5) = some .offen ∧
    ankuendigung292j argKalender (kt 2026 12 9) (kt 2027 1 5) = some .nein ∧
    ankuendigung292j argKalender (kt 2027 1 6) (kt 2027 1 5) = none ∧
    ankuendigung292j argKalender (kt 2027 1 5) (kt 2027 1 5) = some .nein ∧
    ankuendigung292j argKalender (kt 2026 12 15) (kt 2027 1 13) = some .ja ∧
    ankuendigung292j argKalender (kt 2026 12 16) (kt 2027 1 13) = some .offen ∧
    ankuendigung292j argKalender (kt 2026 12 17) (kt 2027 1 13) = some .nein ∧
    ankuendigungEnde292j .abstand argKalender (kt 2000 1 29) = none ∧
    ankuendigungEnde292j .abstand argKalender (kt 2000 1 30) ≠ none := by
  decide

/-- **§ 292j Abs 2 Satz 1 und 4 (Grenzen):** Aufforderung am Dienstag, 10. 11. 2026: die vier Wochen fallen auf den 8. 12. (Feiertag) und enden am 9. 12. Ohne Übersendung am 8. und 9. 12. nicht versäumt, am 10. 12. einzustellen (auf Antrag); ohne Antrag nicht geregelt; Übersendung vor der Aufforderung unmöglich. -/
theorem einstellungVerpflichteter292j_grenzen :
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 10) none (kt 2026 12 8) = some .nichtGeregelt ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 10) none (kt 2026 12 9) = some .nichtGeregelt ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 10) none (kt 2026 12 10) = some .besteht ∧
    einstellungVerpflichteter292j argKalender false false (kt 2026 11 10) none (kt 2026 12 10) = some .nichtGeregelt ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 10) (some (kt 2026 12 1)) (kt 2026 12 10) = some .nichtGeregelt ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 10) (some (kt 2026 11 9)) (kt 2026 12 10) = none := by
  decide

/-- **§ 292j Abs 2 Satz 1 und 4 (Werktag und Karfreitag):** Aufforderung am 17. 11. 2026: die vier Wochen enden am Dienstag, 15. 12., am 16. 12. ist einzustellen. Aufforderung am 6. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; am 7. 4. `offen`, am 8. 4. einzustellen. -/
theorem einstellungVerpflichteter292j_werktag_karfreitag :
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 17) none (kt 2026 12 15) = some .nichtGeregelt ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 11 17) none (kt 2026 12 16) = some .besteht ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 3 6) none (kt 2026 4 7) = some .offen ∧
    einstellungVerpflichteter292j argKalender false true (kt 2026 3 6) none (kt 2026 4 8) = some .besteht := by
  decide +kernel

/-- **§ 292j Abs 4 (für alle Eingaben):** Wird die Exekution nur wegen laufenden Unterhalts oder anderer wiederkehrender Leistungen geführt, gibt es keine Pflicht zur Übersendung und keine Einstellung nach Abs 2 Satz 4. -/
theorem einstellung292j_unterhalt (k : Fristkalender) (antrag a : Bool) (auff t : KalenderTag) (u : Option KalenderTag)
    (x : Uebersendung292j) (r : Ausgang) (h : einstellungVerpflichteter292j k true antrag auff u t = some r) :
    r = .nichtGeregelt ∧ pflicht292j true a antrag x = .ausgeschlossen := by
  unfold einstellungVerpflichteter292j at h
  split at h
  · cases h
  · simp at h
    exact ⟨h.symm, by simp [pflicht292j]⟩

/-- **§ 292j Abs 1, 2 und 4 (Beispiele):** Pflichten der Übersendung je nach Aufstellung und Aufforderung. -/
theorem pflicht292j_beispiele :
    pflicht292j false true false .aufstellungAnVerpflichteten = .besteht ∧
    pflicht292j false false false .aufstellungAnVerpflichteten = .nichtGeregelt ∧
    pflicht292j false false true .quittungAnVerpflichteten = .besteht ∧
    pflicht292j false false false .aufstellungAnDrittschuldner = .nichtGeregelt ∧
    pflicht292j false false true .aufstellungAnDrittschuldner = .besteht ∧
    pflicht292j true true true .aufstellungAnDrittschuldner = .ausgeschlossen := by
  decide

/-- **§ 292j Abs 2 Satz 3 (Grenzen):** Letzte Abrechnung am 8. 12. 2025: am 7. 12. 2026 ausgeschlossen, am 8. 12. 2026 offen (Jahrestag), am 9. 12. 2026 nicht geregelt; nach Tilgung jederzeit; erste Abrechnung nicht geregelt; vor der letzten unmöglich. -/
theorem neuerlich292j_grenzen :
    neuerlich292j (some (kt 2025 12 8)) false (kt 2026 12 7) = some .ausgeschlossen ∧
    neuerlich292j (some (kt 2025 12 8)) false (kt 2026 12 8) = some .offen ∧
    neuerlich292j (some (kt 2025 12 8)) false (kt 2026 12 9) = some .nichtGeregelt ∧
    neuerlich292j (some (kt 2025 12 8)) true (kt 2026 1 9) = some .nichtGeregelt ∧
    neuerlich292j none false (kt 2026 1 9) = some .nichtGeregelt ∧
    neuerlich292j (some (kt 2025 12 8)) false (kt 2025 12 8) = some .ausgeschlossen ∧
    neuerlich292j (some (kt 2025 12 8)) false (kt 2025 12 7) = none := by
  decide

/-- **§ 292j Abs 3 und § 55 Abs 1 (Beispiele):** Zahlung entsprechend der Aufstellung befreit; ohne Aufstellung sagt Abs 3 nichts. Die Einvernehmung des Gläubigers genügt schriftlich, mündlich ohne Vermerk sagt § 55 nichts (Umfangssatz des Verweises auf `Bewilligungsverfahren54b.form55`). -/
theorem einvernehmung292j_form :
    schuldbefreiend292j true true = .besteht ∧ schuldbefreiend292j false true = .nichtGeregelt ∧
    schuldbefreiend292j true false = .nichtGeregelt ∧
    einvernehmung292j .schriftlich = .besteht ∧ einvernehmung292j .muendlichOhneVermerk = .nichtGeregelt := by
  decide

/-- **§ 293 Abs 3 (Beispiele):** Ohne Sondervorschrift: Vorschuss zulässig (nicht geregelt), Gegenforderung aus einheitlichem Rechtsverhältnis mit engem Bezug ebenso, ohne einheitliches Rechtsverhältnis unzulässig, enger Bezug offen: offen; Schadenersatz nur bei Vorsatz; andere Gegenforderung unzulässig. Mit Sondervorschrift (§ 103 Abs 2 ASVG) gilt Abs 3 nicht. -/
theorem aufrechnung293_beispiele :
    aufrechnung293 false .vorschuss = .nichtGeregelt ∧
    aufrechnung293 false (.zusammenhang (zusammenhang293 true .ja)) = .nichtGeregelt ∧
    aufrechnung293 false (.zusammenhang (zusammenhang293 false .ja)) = .ausgeschlossen ∧
    aufrechnung293 false (.zusammenhang (zusammenhang293 true .offen)) = .offen ∧
    aufrechnung293 false (.schadenersatz true) = .nichtGeregelt ∧
    aufrechnung293 false (.schadenersatz false) = .ausgeschlossen ∧
    aufrechnung293 false .andere = .ausgeschlossen ∧
    aufrechnung293 true .andere = .nichtGeregelt := by
  decide

/-- **§ 293 Abs 1, 2 und 4 (Beispiele):** Ein Übereinkommen zwischen Verpflichtetem und Gläubiger, das die Beschränkungen einschränkt, wirkt nicht; zwischen anderen Personen sagt Abs 1 nichts. Eine widersprechende Abtretung und eine Umqualifizierung zum Entziehen wirken nicht; offene Wertungen bleiben offen. -/
theorem wirkung293_beispiele :
    wirkung293 (.uebereinkommen true .ja) = .ausgeschlossen ∧
    wirkung293 (.uebereinkommen false .ja) = .nichtGeregelt ∧
    wirkung293 (.uebereinkommen true .nein) = .nichtGeregelt ∧
    wirkung293 (.verfuegung .ja) = .ausgeschlossen ∧ wirkung293 (.verfuegung .offen) = .offen ∧
    wirkung293 (.umqualifizierung .ja) = .ausgeschlossen ∧ wirkung293 (.umqualifizierung .nein) = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Kontenschutz292i
