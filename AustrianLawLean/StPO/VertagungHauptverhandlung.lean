import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.VerhandlungsleitungOrdnung
import AustrianLawLean.StPO.AbbrechungErmittlungsverfahren
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung

/-!
# Unterbrechung, Vertagung und Wiederholung der Hauptverhandlung (§§ 273, 274, 275, 276, 276a StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 273 (`NOR40093264`), § 274 (`NOR12030584`), § 275 (`NOR40181055`), § 276 (`NOR40093266`), § 276a (`NOR40059295`).

Das Modul rechnet, **wann die begonnene Hauptverhandlung unterbrochen werden darf** (§ 273: Erholung, unverzügliche Herbeischaffung von Beweismitteln; Fortsetzung an Sonn- und Feiertagen), **wann bei Ausfall des Verteidigers zu vertagen ist** (§ 274: nicht erschienen, entfernt, § 236 Abs 2; Kosten), **wann bei Erkrankung des Angeklagten zu vertagen ist** (§ 275: Einwilligung in die Fortsetzung; Verhandlungsfähigkeit nach der Rechtsprechung), **wie sich die Vertagung zu § 226 verhält** (§ 276) und **wann die vertagte Verhandlung zu wiederholen ist** (§ 276a: Änderung der Zusammensetzung des Gerichts, mehr als zwei Monate, Verzicht beider Teile; Folgen der Wiederholung für Anträge und Nichtigkeiten). Die Rechtsprechung gibt dem Modul die Rechenregeln für die Gründe, die keine Vertagung tragen, für die Verhandlungsfähigkeit und für das Verhältnis der wiederholten zur vorangegangenen Verhandlung.

Zitate:
* **§ 273 StPO:**
  * § 273: „Die Hauptverhandlung darf, wenn sie begonnen hat, nur insoweit unterbrochen werden, als es der Vorsitzende zur nötigen Erholung der dabei beteiligten Personen oder zur unverzüglichen Herbeischaffung von Beweismitteln erforderlich findet; sie kann nach dem Ermessen des Schöffengerichts in dringenden Fällen auch an einem Sonn- oder Feiertage fortgesetzt werden.“
* **§ 274 StPO:**
  * § 274 Satz 1: „Ist der Verteidiger, ungeachtet gehöriger Ladung, bei der Hauptverhandlung nicht erschienen oder hat er sich vor deren Schluß entfernt oder tritt der im § 236 Abs. 2 vorgesehene Fall ein, und kann ein anderer Verteidiger überhaupt nicht oder doch nicht ohne Beeinträchtigung der Verteidigung des Angeklagten bestellt werden, so ist die Verhandlung zu vertagen.“
  * § 274 Satz 2: „Die Kosten der Bestellung eines anderen Vertreters und der Vertagung hat der schuldige Verteidiger zu tragen.“
* **§ 275 StPO:**
  * § 275 Satz 1: „Erkrankt der Angeklagte während der Hauptverhandlung in dem Maße, daß er ihr nicht weiter beiwohnen kann, und willigt er nicht selbst ein, daß die Verhandlung in seiner Abwesenheit fortgesetzt und seine im Ermittlungsverfahren oder in einer früheren Hauptverhandlung abgelegte Aussage vorgelesen werde, so ist die Verhandlung zu vertagen.“
  * § 275 Satz 2: „§ 197 Abs. 2b gilt sinngemäß.“
* **§ 276 StPO:**
  * § 276: „Für die Vertagung der Hauptverhandlung gilt § 226.“
* **§ 276a StPO:**
  * § 276a Satz 1: „Ist die Verhandlung, nachdem sie begonnen hatte, vertagt worden (§§ 274 bis 276), so kann der Vorsitzende in der späteren Verhandlung die wesentlichen Ergebnisse der früheren nach dem Protokoll und den sonst zu berücksichtigenden Akten mündlich vortragen und die Fortsetzung der Verhandlung daran anknüpfen.“
  * § 276a Satz 2: „Die Verhandlung ist jedoch zu wiederholen, wenn sich die Zusammensetzung des Gerichtes geändert hat oder seit der Vertagung mehr als zwei Monate verstrichen sind, es sei denn, dass beide Teile auf die Wiederholung wegen Überschreitung der Frist von zwei Monaten verzichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 273: 13 Treffer, 10 gelesen; § 274: 10 Treffer, alle gelesen; § 275: 11 Treffer, 10 gelesen; § 276: 30 Treffer, 10 gelesen; § 276a: 27 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 3 Treffer zu § 273, 1 zu § 275, 20 zu § 276, 17 zu § 276a, VwGH und VfGH.

* **OGH RS0098260** (`ECLI:AT:OGH0002:1959:RS0098260`, 8Os138/59; 14Os58/91; 1991-10-01; zu § 273): »Die Einräumung einer Überlegungsfrist für den Angeklagten oder den Verteidiger nach dem Beginn der Hauptverhandlung ist im Gesetze nicht vorgesehen. Im Gegenteil, mit der Bestimmung des § 273 StPO wird die Unterbrechung der Hauptverhandlung, soferne sie der Vorsitzende nicht zur nötigen Erholung der dabei beteiligten Personen oder zur unverzüglichen Herbeischaffung von Beweismitteln für erforderlich hält, ausdrücklich untersagt.«
  Gerechnet in `unterbrechungZulaessig` (eine Überlegungsfrist für den Angeklagten oder den Verteidiger nach dem Beginn der Hauptverhandlung ist im Gesetz nicht vorgesehen; § 273 untersagt die Unterbrechung, soweit sie der Vorsitzende nicht zur Erholung oder zur Herbeischaffung von Beweismitteln für erforderlich hält).
* **OGH RS0120362** (`ECLI:AT:OGH0002:2005:RS0120362`, 14Os129/05k; 13Os132/08y; 13Os149/08y (13Os150/08w); 13Os59/10s; 2010-08-19; zu § 273): »Einen Sachverständigen bei seiner Befragung mit einer wissenschaftlich fundierten Lehrmeinung zu konfrontieren, aus der Zweifel an den von ihm gezogenen Schlüssen entstehen sollen (vgl § 134 StPO), ist keineswegs unzulässig oder unangemessen im Sinn des § 249 Abs 2 StPO. Der Fragesteller kann dazu sogar die Hilfe eines sogenannten Privatsachverständigen in Anspruch nehmen, dem es nicht verwehrt werden darf, neben dem Verteidiger Platz zu nehmen, ohne allerdings selbst das Fragerecht ausüben zu dürfen (vgl aber auch § 199 Abs 2 FinStrG). Solchen Fragen hat sich der Sachverständige demnach zu stellen. Sieht er sich hierzu nicht sofort in der Lage, ist die Hauptverhandlung, von einem solcherart manifest gewordenen Befähigungsmangel des Sachverständigen abgesehen, zu diesem Zweck zu unterbrechen oder zu vertagen (§§ 273, 276 StPO).«
  Gerechnet in `unterbrechungWegenFrageAnSachverstaendigen` (kann der Sachverständige eine Frage mit einer wissenschaftlich fundierten Lehrmeinung nicht sofort beantworten, ist die Hauptverhandlung zu unterbrechen oder zu vertagen, außer bei manifestem Befähigungsmangel).
* **OGH RS0097103** (`ECLI:AT:OGH0002:1988:RS0097103`, 13Os149/87; 14Os114/07g (14Os119/07t); 2007-10-16; zu § 273): »Die Einbringung eines Delegierungsantrages erst in der Hauptverhandlung bewirkt keinen Anspruch auf Vertagung.«
  Gerechnet in `anspruchAufVertagung` (die Einbringung eines Delegierungsantrags erst in der Hauptverhandlung bewirkt keinen Anspruch auf Vertagung).
* **OGH RS0119383** (`ECLI:AT:OGH0002:2004:RS0119383`, 15Os109/04; 2004-10-07; zu § 273): »Mangelndes Vertrauen in den nach § 41 Abs 2 oder 3 StPO bestellten Verteidiger, weil dieser nicht an die Unschuld des Angeklagten glaube, ist kein vom Gericht zu beachtender Unterbrechungs- oder Vertagungsgrund, zumal hierin auch kein (von der Rechtsanwaltskammer wahrzunehmender) Grund zur Enthebung des Verteidigers liegt (vgl § 45 Abs4 RAO), weshalb eine - zB im Fall der Darlegung einer gröblichen Vernachlässigung der Pflichten oder offenkundiger Mängel bei der Wahrnehmung der Aufgaben des Verteidigers gebotene - Unterbrechung (oder Vertagung) der Hauptverhandlung zum Abwarten der Entscheidung der Rechtsanwaltskammer nicht vorzunehmen ist.«
  Gerechnet in `anspruchAufVertagung` (mangelndes Vertrauen in den bestellten Verteidiger ist kein Unterbrechungs- oder Vertagungsgrund; gröbliche Vernachlässigung der Pflichten oder offenkundige Mängel können eine Unterbrechung gebieten).
* **OGH RS0098940** (`ECLI:AT:OGH0002:1990:RS0098940`, 12Os35/90; 14Os51/00; 2000-06-06; zu § 273): »Die Abweisung eines ohne weitere Begründung gestellten Antrags, die Hauptverhandlung " wegen der langen Dauer" zu vertagen, stellt auch bei einer außergewöhnlich langen Verfahrensdauer (zwölf Stunden) keine Hintansetzung wesentlicher Verteidigungsinteressen dar.«
  Gerechnet in `nichtigkeitWegenAbweisungDesVertagungsantrags` (die Abweisung eines ohne weitere Begründung gestellten Vertagungsantrags ‚wegen der langen Dauer‘ ist auch bei zwölf Stunden keine Hintansetzung wesentlicher Verteidigungsinteressen).
* **OGH RS0097299** (`ECLI:AT:OGH0002:1987:RS0097299`, 9Os152/86 (9Os153/86); 13Os62/87; 14Os152/02; 2003-01-28; zu § 273): »Ein Verzicht des Angeklagten auf die Schriftlichkeit der Vorladung zu einem ihm (in der vertagten Hauptverhandlung) mündlich bekannt gegebenen Termin für die fortgesetzte Verhandlung ist durchaus zulässig und wirksam.«
  Gerechnet in `schriftlichkeitDerVorladungVerzichtbar` (der Verzicht des Angeklagten auf die Schriftlichkeit der Vorladung zu einem mündlich bekannt gegebenen Termin der fortgesetzten Verhandlung ist wirksam).
* **OGH RS0098951** (`ECLI:AT:OGH0002:1972:RS0098951`, 10Os28/72 (10Os29/72 -10Os31/29); 15Os70/92; 14Os69/13y (14Os70/13w, 14Os71/13t); 2013-06-11; zu § 274): »§ 274 StPO gibt dem Angeklagten das Recht, dass sein Verteidiger der Hauptverhandlung vom Anfang bis zum Schluss beiwohnt; falls sein Verteidiger ungeachtet gehöriger Ladung bei der Hauptverhandlung aber nicht erscheint oder sich vor deren Schluss entfernt oder falls der im § 236 Abs 2 StPO vorgesehene Fall eintritt, hat der Angeklagte ferner das Recht, die allfällige Beigabe eines anderen Armenvertreters oder die allfällige Vertagung der Hauptverhandlung zu verlangen; ein etwaiger - ausdrücklicher - Verzicht des Angeklagten auf dieses Recht wäre nur dann beachtlich, wenn die Fortsetzung der Hauptverhandlung ohne Verteidiger für seine Verteidigung keine Beeinträchtigung bedeutet.«
  Gerechnet in `verzichtAufVertagungBeachtlich` (der Verzicht des Angeklagten auf die Vertagung ist nur beachtlich, wenn die Fortsetzung ohne Verteidiger seine Verteidigung nicht beeinträchtigt).
* **OGH RS0098955** (`ECLI:AT:OGH0002:1962:RS0098955`, 9Os229/62 (9Os230/62); 9Os172/69 (9Os186/69); 12Os54/00; 2000-06-13; zu § 274): »Entfernung des Verteidigers vor Urteilsberatung (mit Zustimmung des Angeklagten) bewirkt Nichtigkeit.«
  Gerechnet in `nichtigkeitWegenEntfernungDesVerteidigers` (die Entfernung des Verteidigers vor der Urteilsberatung, auch mit Zustimmung des Angeklagten, bewirkt Nichtigkeit).
* **OGH RS0098958** (`ECLI:AT:OGH0002:1959:RS0098958`, 8Os176/59; 1959-10-16; zu § 274): »Erscheint im Falle notwendiger Verteidigung der ordnungsgemäß geladene frei gewählte Verteidiger des Angeklagten unentschuldigt nicht zum Gerichtstag, sind ihm in sinngemäßer Anwendung des § 274 StPO die Kosten der Vertagung des Gerichtstag und der Bestellung eines anderen Verteidigers für den Gerichtstag aufzuerlegen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098956** (`ECLI:AT:OGH0002:1925:RS0098956`, Os267/25; 9Os229/62 (9Os230/62); 9Os172/69 (9Os186/69); 10Os28/72 (10Os29/72 -10Os31/72); 14Os69/13y (14Os70/13w, 14Os71/13t); 2013-06-11; zu § 274): »Urteilsverkündung in Abwesenheit des Verteidigers im Falle einer notwendigen Verteidigung.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098954** (`ECLI:AT:OGH0002:1953:RS0098954`, 5Os463/53; 1953-05-05; zu § 274): »Urteilsverkündung und Rechtsmittelerklärung in Abwesenheit des Verteidigers.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0097930** (`ECLI:AT:OGH0002:1962:RS0097930`, 12Os21/62; 1962-02-05; zu § 274): »Abweisung des Antrages auf Vertagung der Hauptverhandlung wegen Verhinderung des Verteidigers.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0097336** (`ECLI:AT:OGH0002:1972:RS0097336`, 12Os13/72; 1972-04-20; zu § 274): »Der § 274 StPO (Vertagung des Gerichtstages wegen Beeinträchtigung der Verteidigung des Angeklagten infolge Nichterscheinens seines Verteidigers) findet jedenfalls dann keine Anwendung, wenn die Nichtigkeitsbeschwerde im Sinne des § 285 d StPO schon bei einer nichtöffentlichen Beratung hätte zurückgewiesen werden können.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0071952** (`ECLI:AT:OGH0002:1972:RS0071952`, 12Os13/72; 1972-04-20; zu § 274): »Eine im Zeitpunkt der Zustellung der Vorladung zum Gerichtstag zur Verhandlung über eine Nichtigkeitsbeschwerde des Angeklagten an den in diesem Zeitpunkt noch zur Entgegenahme der Vorladung legitimierten und verpflichteten Verteidiger rechtswirksam erfolgte Vorladung wird durch eine erst später dem OGH mitgeteilte Auflösung des Vollmachtsverhältnisses nicht berührt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098977** (`ECLI:AT:OGH0002:1977:RS0098977`, 13Os45/77 (13Os46/77; 13Os52/77); 9Os45/86; 15Os74/02; 14Os17/03; 12Os89/03; 11Os74/03; 14Os131/04; 15Os28/08v; 14Os31/14m; 13Os72/15k; 11Os91/16s; 11Ns76/26d; 2026-10-16; zu § 275): »Verhandlungsunfähigkeit setzt voraus, dass der Angeklagte nicht in der Lage ist, dem Verlauf der Verhandlung zu folgen, sich verständlich zu äußern und seine Rechte sinnvoll wahrzunehmen.«
  Gerechnet in `verhandlungsfaehig` (Verhandlungsunfähigkeit setzt voraus, dass der Angeklagte nicht in der Lage ist, dem Verlauf zu folgen, sich verständlich zu äußern und seine Rechte sinnvoll wahrzunehmen).
* **OGH RS0098980** (`ECLI:AT:OGH0002:1977:RS0098980`, 9Os143/76; 9Os45/86; 11Ns76/26d; 2026-10-16; zu § 275): »Verhandlungsfähigkeit liegt vor, wenn der Angeklagte animo et corpore dem Verhandlungsverlauf folgen kann.«
  Gerechnet in `verhandlungsfaehig` (Verhandlungsfähigkeit liegt vor, wenn der Angeklagte animo et corpore dem Verhandlungsverlauf folgen kann; siehe Spannungen).
* **OGH RS0117395** (`ECLI:AT:OGH0002:2003:RS0117395`, 14Os17/03; 11Os91/16s; 13Os13/20s; 12Os132/23p; 15Os118/25d; 2026-03-25; zu § 275): »Der Begriff "Prozessfähigkeit", der die Fähigkeit meint, Prozesshandlungen entweder persönlich oder durch einen selbst bestellten Vertreter wirksam vorzunehmen, ist ein zivilrechtlicher. Er ist von der strafprozessualen Verhandlungsfähigkeit, also der mit Blick auf die körperliche und geistige Verfassung zu beurteilenden Fähigkeit, dem Verlauf der Verhandlung zu folgen, sich verständlich zu äußern und seine Rechte sinnvoll wahrzunehmen, zu unterscheiden. Das Fehlen der Verhandlungsfähigkeit in der Hauptverhandlung kann einen aus § 281 Abs 1 Z 4 StPO relevanten Verfahrensmangel bewirken. Gleichermaßen (nur) aus § 281 Abs 1 Z 4 StPO bedeutsam sein könnte die wiederum von Verhandlungsfähigkeit und Prozessfähigkeit zu unterscheidende Beteiligungsfähigkeit des § 430 Abs 5 StPO. Mit Strafbarkeitsvoraussetzungen (§ 281 Abs 1 Z 9 lit b StPO) haben all diese Fähigkeiten definitionsgemäß nichts zu tun.«
  Gerechnet in `verhandlungsfaehig` (die Verhandlungsfähigkeit ist die Fähigkeit, dem Verlauf zu folgen, sich verständlich zu äußern und die Rechte sinnvoll wahrzunehmen, und von der zivilrechtlichen Prozessfähigkeit und der Beteiligungsfähigkeit nach § 430 Abs 5 zu unterscheiden) und in `nichtigkeitWegenVerhandlungsunfaehigkeit` (ein Verfahrensmangel nach § 281 Abs 1 Z 4, keine Strafbarkeitsvoraussetzung).
* **OGH RS0098974** (`ECLI:AT:OGH0002:1977:RS0098974`, 13Os45/77 (13Os46/77, 13Os52/77); 14Os17/03; 15Os142/19z; 2020-03-04; zu § 275): »Die "Beteiligungsunfähigkeit" nach § 430 Abs 5 StPO ist an strengere Voraussetzungen geknüpft als die "Verhandlungsunfähigkeit", denn die bloße Unfähigkeit, dem Gang der Verhandlung sachgemäß zu folgen, fällt nicht darunter.«
  Gerechnet in `beteiligungsunfaehigkeitDurchVerhandlungsunfaehigkeit` (die Beteiligungsunfähigkeit nach § 430 Abs 5 ist an strengere Voraussetzungen geknüpft als die Verhandlungsunfähigkeit).
* **OGH RS0097914** (`ECLI:AT:OGH0002:1975:RS0097914`, 13Os154/75; 9Os30/79; 10Os182/79; 9Os45/86; 13Os67/87; 15Os74/02; 14Os17/03; 14Os137/05m; 2006-02-17; zu § 275): »Bezüglich eines Angeklagten, dessen Verhandlungsfähigkeit nicht außer Zweifel steht, darf - vor Behebung dieser Zweifel - eine Hauptverhandlung nicht angeordnet werden bzw ist die etwa trotzdem angeordnete Hauptverhandlung zu vertagen.«
  Gerechnet in `hauptverhandlungDarfStattfinden` (bei Zweifeln an der Verhandlungsfähigkeit darf die Hauptverhandlung vor Behebung der Zweifel nicht angeordnet werden und ist, wenn sie angeordnet wurde, zu vertagen).
* **OGH RS0097803** (`ECLI:AT:OGH0002:1977:RS0097803`, 11Os109/77; 9Os30/79; 10Os92/79; 11Os145/79; 14Os58/91; 14Os2/92; 11Os133/07d; 13Os72/15k; 11Os83/16i; 13Os13/20s; 12Os132/23p; 15Os118/25d; 2026-03-25; zu § 275): »Eine die Verhandlungsunfähigkeit bewirkende (geistige) Erkrankung kann Urteilsnichtigkeit nur im Falle unbegründeter Ablehnung eines entsprechenden Vertagungsantrages bewirken.«
  Gerechnet in `nichtigkeitWegenVerhandlungsunfaehigkeit` (die Verhandlungsunfähigkeit kann Urteilsnichtigkeit nur bei unbegründeter Ablehnung eines Vertagungsantrags bewirken).
* **OGH RS0098966** (`ECLI:AT:OGH0002:1984:RS0098966`, 12Os156/83; 15Os42/92-18; 1992-11-26; zu § 275): »Mit Zustimmung des Angeklagten darf die Hauptverhandlung trotz seiner (Krankheitsbedingten) Abwesenheit fortgesetzt werden.«
  Gerechnet in `fortsetzungOhneAngeklagtenZulaessig` (mit Zustimmung des Angeklagten darf die Hauptverhandlung trotz seiner krankheitsbedingten Abwesenheit fortgesetzt werden).
* **OGH RS0098964** (`ECLI:AT:OGH0002:1992:RS0098964`, 15Os42/92-18; 1992-11-26; zu § 275): »Die Bestimmung des § 427 StPO behandelt einen Fall des Ungehorsamsverfahrens gegen Abwesende und Flüchtige. Eine Fortsetzung der Hauptverhandlung mit Zustimmung des Angeklagten nach § 275 StPO ist dagegen kein Fall eines Ungehorsams und demnach auch im Verfahren über Anklagen wegen eines Verbrechens zulässig (ÖJZ-LSK 1985/51; SSt 34/42).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0097910** (`ECLI:AT:OGH0002:1986:RS0097910`, 9Os45/86; 1986-11-19; zu § 275): »Zur Frage der Verhandlungsfähigkeit im allgemeinen und im besonderen (hier: eines Angeklagten, der zufolge traumatisch bedingter Aphasie sich weder mündlich noch schriftlich ausdrücken kann und auch keine Zeichensprache beherrscht).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0087014** (`ECLI:AT:OGH0002:1981:RS0087014`, 11Os84/81; 9Os8/82; 13Os168/88; 13Os110/89; 15Os112/91; 12Os59/96; 1996-12-12; zu § 273): »Der Umstand, daß Abgabenbescheide der im § 55 FinStrG bezeichneten Art mit Beschwerden an den VfGH oder den VwGH bekämpft werden, berechtigt nicht zu einer "Unterbrechung" des gerichtlichen Finanzstrafverfahren bis zur Erledigung der außerordentlichen Rechtsmittel an die Gerichtshöfe des öffentlichen Rechtes; ein Erfolg eines außerordentlichen Rechtsmittels dieser Art wäre Grundlage für eine Wiederaufnahme des Strafverfahrens nach den §§ 222, 223 FinStrG.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0132094** (`ECLI:AT:OGH0002:2018:RS0132094`, 14Os39/18v; 2018-07-03; zu § 276): »Eine Vertagung der Hauptverhandlung zum Zweck, Beweisergebnisse abzuwarten, die in einem anderen Strafverfahren erst gewonnen werden sollen, entspricht nicht dem Gesetz.«
  Gerechnet in `VorbereitungHauptverhandlung.vertagungMoeglich` (eine Vertagung zum Abwarten von Beweisergebnissen aus einem anderen Strafverfahren entspricht nicht dem Gesetz), hier als Eingabe von `vertagungNach276Moeglich`.
* **OGH RS0124430** (`ECLI:AT:OGH0002:2009:RS0124430`, 7Bkd2/08; 2009-02-04; zu § 276): »Der - weder im Disziplinarstatut noch in der subsidiär sinngemäß anzuwendenden Strafprozessordnung (§ 77 Abs 3 DSt) vorgesehene - Unterbrechungsbeschluss stellt sich der Sache nach als Beschluss auf Vertagung der Disziplinarverhandlung auf unbestimmte Zeit (hier: bis zum Vorliegen der bezughabenden Entscheidung des Verfassungsgerichtshofs [§ 15 StPO]) im Sinne des § 276 StPO dar. Nach der dafür geltenden - hier gleichfalls sinngemäße anzuwendenden - Bestimmung des § 226 Abs 4 StPO steht jedoch gegen einen derartigen Beschluss ein Rechtsmittel nicht zu.«
  Gerechnet in `VorbereitungHauptverhandlung.selbstaendigesRechtsmittel` (gegen den Vertagungsbeschluss steht ein Rechtsmittel nicht zu), hier als Eingabe von `rechtsmittelGegenVertagungNach276`.
* **OGH RS0131476** (`ECLI:AT:OGH0002:2017:RS0131476`, 15Os137/16k; 2017-05-24; zu § 276): »Von der – vom Schöffensenat zu beschließenden – Abbrechung der Hauptverhandlung nach § 263 Abs 3 StPO ist die – der Entscheidung des Vorsitzenden obliegende – Vertagung der Hauptverhandlung nach § 276 StPO zu unterscheiden. Letztere hat nicht die in § 263 Abs 4 StPO genannte Konsequenz und führt (selbst wenn die Verhandlung gemäß § 276a StPO wiederholt wird) auch nicht zum Entfall der temporären Wirksamkeit der Anklageausdehnung.«
  Gerechnet in `anklageausdehnungEntfaelltDurch` (die Vertagung nach § 276 hat nicht die Folge des § 263 Abs 4 und führt, auch bei Wiederholung nach § 276a, nicht zum Entfall der temporären Wirksamkeit der Anklageausdehnung).
* **OGH RS0098035** (`ECLI:AT:OGH0002:1984:RS0098035`, 11Os31/84; 10Os98/85 (10Os99/85); 12Os15/93; 15Os202/96; 15Os124/04; 15Os22/07k; 13Os9/10p; 14Os107/10g; 15Os50/12k; 13Os27/15t (13Os30/15h); 13Os68/15x; 14Os46/17x; 2017-05-30; zu § 276): »Gemäß § 193 Abs 5 StPO entfällt die zeitliche Beschränkung einer dort beschriebenen Untersuchungshaft mit dem Beginn der Hauptverhandlung endgültig und zwar auch dann, wenn die Hauptverhandlung vertagt wird - selbst wenn sie sodann gemäß § 276 a StPO neu durchzuführen ist - oder wenn die Sache durch das Rechtsmittelgericht an die erste Instanz zurückverwiesen wird - und sei es auch nach den §§ 468 Abs 1 Z 1 und 2, 489 Abs 1 StPO. Lediglich wenn das Gericht nach Verhandlungsbeginn gemäß § 276 StPO verfügt, dass die gesamte Strafsache wieder in die Phase des Ermittlungsverfahrens zurücktritt (Rückleitung an den Untersuchungsrichter), darf die Untersuchungshaft nur unter der Voraussetzung aufrecht erhalten werden, dass die gesetzliche Haftfrist (§ 193 Abs 3 und 4 StPO) noch nicht abgelaufen ist.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0119507** (`ECLI:AT:OGH0002:2004:RS0119507`, 15Os124/04; 15Os22/07k; 13Os114/07z; 2007-10-03; zu § 276): »Nur im Fall einer echten Rückleitung des Verfahrens an den Untersuchungsrichter sind die Haftfristen (§§ 181 und 194 StPO) wieder zu beachten. Der Zeitraum des Hauptverhandlungsstadiums ist aber nicht in die Höchstfristen des § 194 StPO einzuberechnen. Das von Lehre und bisheriger Rechtsprechung missverständlich ebenfalls als "Rückleitung" bezeichnete Ersuchen des in der Hauptverhandlung erkennenden Gerichts beziehungsweise des Vorsitzenden nach einer Vertagung gemäß § 276 StPO an den Untersuchungsrichter um Durchführung neuer Erhebungen und Untersuchungshandlungen bewirkt hingegen keinen Weiterlauf der Fristen der §§ 181 und 194 StPO. Hier: Rückleitung infolge der Notwendigkeit einer obligatorischen Durchführung der Voruntersuchung (§ 429 Abs 2 StPO).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0121277** (`ECLI:AT:OGH0002:2006:RS0121277`, 11Os21/06g (11Os71/06k); 2006-09-19; zu § 276): »Ein Austausch der Anklageschrift außerhalb der (vertagten) Hauptverhandlung kann nicht auf die von der Rechtsprechung schon bisher behandelte Verfahrenskonstellation der Zurückweisung einer Strafsache an die erste Instanz nach Urteilsaufhebung beschränkt bleiben, sondern ist in gleicher Weise nach jeder Vertagung bei Vorliegen zwischenzeitiger, die sachliche Zuständigkeit verändernder gerichtlicher Erhebungen vor dem Beginn der nächsten Hauptverhandlung zulässig. Das (Klammer-)Zitat des § 227 StPO in § 224 Abs2 StPO steht diesem Ergebnis nicht entgegen, werden hiemit doch nur die in §227 Abs 1 und Abs 2 StPO bezeichneten Dispositionsbefugnisse des Anklägers als Ausnahme von der Regel genannt, dass die Erörterung der Ergebnisse nachträglicher gerichtlicher Erhebungen der Hauptverhandlung vorbehalten bleibt. Eine zeitliche Beschränkung dieser Befugnisse auf das Zwischenverfahren ist daraus nicht ableitbar.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0126739** (`ECLI:AT:OGH0002:2011:RS0126739`, 15Os98/10s; 15Os18/11b (15Os19/11z); 15Os81/25p; 2025-09-10; zu § 276): »Eine "Verfristung" von Entschädigungsansprüchen nach §§ 6 bis 7c MedienG zufolge "nicht gehöriger Fortsetzung des Verfahrens" ist dem Gesetz fremd. Eine andere als die Ausschlussfrist des § 8a Abs 2 kennt das MedienG nicht. Die Rücktrittsvermutung des § 71 Abs 6 StPO gilt nur bei Nichterscheinen des Privatanklägers (Antragstellers im selbständigen Entschädigungsverfahren) zur Hauptverhandlung oder Nichtstellen eines Schlussantrags in dieser, während eine prozessuale Pflicht der Beteiligten, die Anberaumung einer Hauptverhandlung zu beantragen, nicht besteht, eine solche vielmehr stets - also auch im Fall einer Vertagung - amtswegig anzuordnen ist. Unbeschadet der zivilrechtlichen Natur der Entschädigungsansprüche nach §§ 6 bis 7c MedienG kommt die Bestimmung des § 1497 ABGB, wonach eine Unterbrechung der Ersitzung oder Verjährung (ua) bei Klagsführung (nur) unter der Voraussetzung - hier freilich nach den zitierten (straf)prozessualen Bestimmungen (§ 8a Abs 1 MedienG), nicht aber nach der ZPO zu beurteilender - gehöriger Fortsetzung eintritt, somit nicht zur Anwendung.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098095** (`ECLI:AT:OGH0002:1962:RS0098095`, 12Os207/62; 12Os81/64; 11Os118/68; 9Os111/71; 13Os26/73; 9Os73/76; 13Os167/76; 13Os100/77; 11Os159/77; 10Os2/78; 10Os167/82; 12Os181/82; 10Os104/83; 9Os128/83; 9Os27/85; 14Os113/87; 13Os158/87; 12Os3/89; 13Os18/89; 12Os62/89; 12Os158/89; 14Os22/91; 15Os21/94; 12Os94/22y; 2022-09-29; zu § 276): »Ein Unzuständigkeitsurteil im Sinne des § 261 StPO setzt bezüglich des Vorliegens einer zur Zuständigkeit des Geschwornengerichtes gehörigen strafbaren Handlung keinen vollen Schuldbeweis, sondern nur einen Anschuldigungsbeweis voraus. Als Formalurteil kann es nicht aus einem materiellrechtlichen Nichtigkeitsgrund bekämpft werden.«
  Gerechnet in `UnzustaendigkeitAusdehnung.anschuldigungsbeweis` (Unzuständigkeitsurteil nach § 261 setzt nur einen Anschuldigungsbeweis voraus).
* **OGH RS0098934** (`ECLI:AT:OGH0002:1990:RS0098934`, 11Os28/90-10; 15Os181/95; 1996-11-28; zu § 273): »Eine in der Praxis "Rückleitung an den Untersuchungsrichter" genannte Vervollständigung der Voruntersuchung nach begonnener Hauptverhandlung soll der Intention des Gesetzgebers zufolge einen Ausnahmefall bilden, die nur dann zu verfügen ist, wenn die als notwendig erachteten Erhebungen oder Untersuchungshandlungen voraussichtlich so zeitraubend sein werden, daß eine Neudurchführung der Hauptverhandlung (§ 276 a StPO) unumgänglich wäre. Die Beischaffung von Protokollen aus anderen Strafverfahren, deren Verlesung in der Hauptverhandlung ohnedies möglich und erforderlich (§ 252 StPO) ist, bietet keinen Anlaß für "Rückleitung des Verfahrens an den Untersuchungsrichter".«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098396** (`ECLI:AT:OGH0002:1963:RS0098396`, 9Os94/63 (9Os99/63); 11Os51/95; 1995-05-09; zu § 273): »Die das Beweisverfahren betreffenden Beschlüsse des Schöffensenates verlieren nach Ablauf eines Monates oder bei Änderung der Senatsbesetzung für das weitere Verfahren vor dem erkennenden Gerichte ihre Wirksamkeit. Der Vorsitzende kann auch zwischen zwei Hauptverhandlungen Erhebungen zur Erforschung wesentlicher Umstände veranlassen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0117403** (`ECLI:AT:OGH0002:2003:RS0117403`, 13Os15/03; 13Os43/03; 14Os142/07z; 14Os170/07t; 11Os80/08m; 14Os80/10m; 14Os8/11z; 15Os52/14g (15Os53/14d); 13Os105/15p (13Os106/15k); 15Os74/21b (15Os75/21z); 12Os128/21x; 15Os48/22f; 14Os130/23h; 14Os21/25g; 14Os52/26t; 2026-06-30; zu § 276a): »Als Hauptverhandlung gilt nur diejenige, die der Urteilsfällung unmittelbar vorangeht, mag auch an verschiedenen Tagen verhandelt worden sein.«
  Gerechnet in `massgeblicheHauptverhandlung` (als Hauptverhandlung gilt nur die, die der Urteilsfällung unmittelbar vorangeht, auch wenn an verschiedenen Tagen verhandelt wurde).
* **OGH RS0129952** (`ECLI:AT:OGH0002:2015:RS0129952`, 15Os52/14g (15Os53/14d); 12Os128/21x; 11Os79/22k; 15Os131/23p (15Os132/23k; 15Os133/23g); 14Os130/23h; 14Os21/25g; 11Os14/25f (11Os38/25k); 14Os52/26t; 2026-06-30; zu § 276a): »Die Hauptverhandlung stellt nach dem System der StPO eine Einheit dar. Auch wenn sie an mehreren Verhandlungstagen stattfindet, gibt es ‑ sofern sie nicht gemäß § 276a zweiter Satz erster Satzteil StPO wiederholt wird ‑ (nur) eine Hauptverhandlung.«
  Gerechnet in `massgeblicheHauptverhandlung` (die Hauptverhandlung ist eine Einheit; ohne Wiederholung nach Satz 2 gibt es nur eine).
* **OGH RS0099052** (`ECLI:AT:OGH0002:1983:RS0099052`, 13Os158/83; 10Os180/84; 15Os75/87; 12Os85/89; 15Os4/94; 12Os120/10d; 14Os94/12y; 15Os1/13f; 11Os80/14w; 13Os16/18d (13Os62/18v); 12Os46/18h; 12Os53/21t (12Os54/21i; 12Os55/21m; 12Os56/21h; 12Os57/21f); 14Os123/21a (14Os124/21y; 14Os125/21w); 12Os72/22p (12Os73/22k; 12Os74/22g; 12Os75/22d; 12Os76/22a); 13Os119/22g; 15Os25/25b; 14Os52/26t; 2026-06-30; zu § 276a): »Eine formelle Beschlussfassung über die nach dieser Gesetzesstelle vorzunehmende Neudurchführung der Verhandlung - welcher ohnehin nur deklaratorische Bedeutung zukommt - ist in keinem Fall erforderlich. Allein wesentlich ist die - an Hand des Hauptverhandlungsprotokolls zu überprüfende - tatsächliche Neudurchführung.«
  Gerechnet in `neudurchfuehrungWirksam` (eine formelle Beschlussfassung über die Neudurchführung ist nie erforderlich, wesentlich ist die tatsächliche Neudurchführung nach dem Protokoll).
* **OGH RS0099022** (`ECLI:AT:OGH0002:1974:RS0099022`, 10Os89/74; 13Os158/83; 10Os180/84; 11Os161/86; 15Os75/87; 12Os85/89; 14Os146/9330; 11Os39/96; 15Os117/06d; 14Os9/09v (14Os10/09s); 14Os9/09v (14Os10/09s); 15Os100/11m (15Os105/11x); 14Os105/13t; 14Os23/14k (14Os24/14g); 12Os53/21t (12Os54/21i; 12Os55/21m; 12Os56/21h; 12Os57/21f); 13Os119/22g; 15Os25/25b; 2025-04-30; zu § 276a): »Liegt eine der Voraussetzungen des § 276a Satz 2 StPO vor, so ist die "spätere" Verhandlung - unabhängig davon, ob die Tatsache der "Wiederholung" auch im Protokoll expressis verbis zum Ausdruck kommt - keine "fortgesetzte", sondern schon ex lege eine "wiederholte" Hauptverhandlung.«
  Gerechnet in `fortgesetzteVerhandlung` (liegt eine Voraussetzung des Satzes 2 vor, ist die spätere Verhandlung von Gesetzes wegen eine wiederholte, nicht eine fortgesetzte, unabhängig vom Vermerk im Protokoll).
* **OGH RS0099049** (`ECLI:AT:OGH0002:1987:RS0099049`, 12Os35/87; 14Os114/91; 11Os117/02; 13Os15/03; 13Os43/03; 14Os121/03; 14Os163/03; 12Os14/05h; 11Os23/04; 14Os97/05d; 14Os67/05t; 14Os3/06g; 13Os31/06t; 13Os42/06k; 11Os64/06f; 15Os83/06d; 15Os117/06d; 15Os135/07b; 14Os142/07z; 14Os16/08x; 14Os170/07t; 11Os18/08v; 15Os55/08i; 14Os79/08m; 9Bkd3/08; 12Os25/09g; 12Os30/09t; 14Os10/10t (14Os11/10i); 14Os36/11t; 11Os76/11b; 15Os100/11m (15Os105/11x); 17Os4/12k; 14Os94/12y; 13Os141/12b; 14Os96/13v (14Os143/13f; 14Os144/13b); 14Os116/14m; 13Os68/14w; 13Os14/15f; 13Os103/15v (13Os104/15s); 11Os21/16x; 13Os105/15p (13Os106/15k); 14Os116/16t; 12Os100/16x (12Os101/16v); 14Os57/17i; 14Os97/17x; 14Os114/16w; 11Os55/18z; 23Ds3/18w; 13Os13/20s; 14Os81/21z; 12Os128/21x; 13Os119/22g; 15Os52/24x; 15Os25/25b; 23Ds2/24g; 2025-07-30; zu § 276a): »Durch die Wiederholung der Hauptverhandlung verliert die vorangegangene ihre rechtliche Bedeutung. Daraus folgt, dass im Fall der Vertagung einer Hauptverhandlung und deren Wiederholung gemäß § 276a StPO formale Voraussetzung zur Geltendmachung des Nichtigkeitsgrundes der Z 4 des § 281 Abs 1 StPO die Antragstellung in der wiederholten Hauptverhandlung ist. Die bloße Verlesung von früher gestellten Beweisanträgen in der wiederholten Hauptverhandlung erfüllt diese Voraussetzung nicht.«
  Gerechnet in `antragFuerZ4Erfuellt` (nach Wiederholung ist die Antragstellung in der wiederholten Hauptverhandlung formale Voraussetzung des Nichtigkeitsgrundes nach § 281 Abs 1 Z 4; die bloße Verlesung früherer Beweisanträge genügt nicht).
* **OGH RS0098869** (`ECLI:AT:OGH0002:1953:RS0098869`, 5Os764/52; 7Os90/59; 9Os191/62; 12Os288/63; 12Os80/64; 11Os226/64; 9Os167/65; 11Os210/66; 9Os114/67; 12Os54/68; 10Os102/68; 12Os115/69; 10Os100/69; 11Os128/69; 9Os205/68; 9Os132/69; 9Os115/69; 10Os111/70; 12Os235/70; 11Os224/70; 9Os10/71; 12Os254/70; 11Os54/71; 11Os125/70; 9Os117/71; 11Os259/71; 12Os3/72; 9Os196/71; 10Os63/72; 13Os58/72; 13Os79/72; 9Os2/73; 9Os22/74; 10Os9/74; 11Os118/74; 10Os133/74; 10Os8/75; 11Os159/75; 11Os179/75; 11Os12/76; 11Os22/76; 13Os124/76; 11Os7/77; 9Os164/77; 11Os140/78; 12Os53/79 (12Os54/79); 11Os143/79; 12Os31/80; 10Os116/80; 9Os156/80; 13Os8/81; 12Os25/81; 9Os191/80; 9Os1/81; 12Os63/81; 9Os142/81; 10Os117/81; 12Os46/82; 13Os67/82; 12Os122/82; 10Os159/82; 13Os52/83; 12Os196/82; 12Os45/83; 11Os105/83; 12Os116/83; 11Os114/83; 12Os155/83; 12Os33/84; 10Os10/84; 11Os70/84; 9Os101/84; 10Os139/84; 12Os83/84; 9Os192/84; 11Os126/84; 12Os86/85; 9Os24/85; 13Os64/85; 12Os27/85; 10Os25/85; 12Os120/85; 9Os107/85; 11Os109/85; 12Os143/85; 12Os153/85; 12Os175/85; 10Os135/85; 13Os73/86; 11Os161/86; 10Os159/86; 11Os33/87; 12Os35/87; 10Os43/87; 13Os34/87; 14Os72/87; 12Os57/87; 13Os124/87; 11Os138/87; 11Os140/87; 14Os150/87; 15Os75/87; 13Os22/88; 12Os23/88; 12Os40/88; 14Os73/88; 14Os67/88 (14Os83/88); 14Os101/88; 14Os82/88; 14Os138/88; 15Os137/88; 14Os167/88; 15Os11/89; 15Os10/89; 12Os27/89; 14Os164/88; 14Os74/89; 11Os54/89; 15Os120/888; 15Os135/89; 11Os55/90; 15Os144/89; 12Os111/90; 14Os111/90; 16Os4/91; 13Os76/91; 14Os94/91; 14Os114/91; 11Os114/91; 11Os136/91; 12Os151/91; 14Os28/91; 11Os98/92; 16Os62/91; 15Os29/93; 12Os23/93; 13Os82/93; 11Os144/93; 15Os44/93; 14Os37/94 (14Os38/94); 15Os67/94; 14Os146/9330; 13Os32/94; 11Os94/94; 12Os99/94; 11Os170/94; 14Os179/94; 15Os51/95; 12Os46/95; 11Os77/95; 11Os95/95; 11Os143/95 (11Os144/95); 13Os52/95; 14Os30/95; 15Os172/95; 14Os138/95; 14Os178/95; 13Os56/96; 15Os91/96; 12Os107/96; 14Os134/96; 12Os59/96; 15Os23/97; 12Os80/97; 11Os32/97; 12Os18/97; 12Os88/98; 11Os38/01; 11Os142/01; 15Os162/01; 11Os117/02; 13Os15/03; 15Os42/03; 11Os41/03; 12Os105/03; 14Os11/04; 12Os132/04; 14Os9/05p; 15Os118/04; 13Os42/06k; 11Os64/06f; 15Os83/06d; 14Os142/07z; 14Os16/08x; 14Os170/07t; 13Os122/07a; 15Os100/11m (15Os105/11x); 14Os116/14m; 13Os139/17s; 12Os82/19a; 13Os13/20s; 15Os52/24x; 15Os25/25b; 2025-04-30; zu § 276a): »Bei neu durchgeführter Hauptverhandlung müssen Beweisanträge erneuert werden (SSt XXX/29, EvBl 1948/156).«
  Gerechnet in `antragFuerZ4Erfuellt` (bei neu durchgeführter Hauptverhandlung müssen Beweisanträge erneuert werden; Entscheidungen ab 1953).
* **OGH RS0099030** (`ECLI:AT:OGH0002:1977:RS0099030`, 9Os191/76; 11Os166/82; 13Os59/83; 12Os40/85; 10Os8/85; 12Os86/85; 11Os172/87; 12Os23/88; 13Os109/9019 (13Os111/90); 15Os58/94; 15Os4/94; 15Os154/97 (15Os155/97); 15Os18/99; 13Os43/03; 15Os44/04; 13Os57/07t; 14Os92/08y (14Os93/08w); 15Os52/15h; 15Os25/25b; 2025-04-30; zu § 276a): »Nur in der gemäß § 276 a StPO wiederholten Verhandlung gesetzte Nichtigkeitsgründe sind beachtlich.«
  Gerechnet in `nichtigkeitBeachtlich` (nur in der wiederholten Verhandlung gesetzte Nichtigkeitsgründe sind beachtlich).
* **OGH RS0099033** (`ECLI:AT:OGH0002:1982:RS0099033`, 11Os166/82; 9Os24/85; 10Os163/85; 10Os172/86; 12Os23/88; 10Os37/87; 11Os103/91; 13Os167/94; 15Os154/97 (15Os155/97); 15Os44/04; 13Os82/04; 15Os57/05d; 11Os63/05g; 14Os67/05t; 11Os104/04; 11Os11/08i; 15Os52/15h; 13Os106/18i; 15Os74/21b (15Os75/21z); 15Os48/22f; 11Os110/24x; 2025-01-21; zu § 276a): »Allfällige Nichtigkeiten, die in einer Hauptverhandlung unterliefen (hier: Fehlen eines Verteidigers im schöffengerichtlichen Verfahren) werden durch eine Neudurchführung der Hauptverhandlung gemäß § 276a StPO obsolet.«
  Gerechnet in `nichtigkeitBeachtlich` (Nichtigkeiten in einer früheren Hauptverhandlung werden durch die Neudurchführung obsolet).
* **OGH RS0130725** (`ECLI:AT:OGH0002:2016:RS0130725`, 11Os14/16t; 11Os79/22k; 2022-09-27; zu § 276a): »Der ausdrücklich zu erklärende, unwiderrufliche und rechtswirksam bereits zum Zeitpunkt der Vertagung mögliche Verzicht auf Neudurchführung der Hauptverhandlung bezieht sich ausschließlich auf die im Verzichtszeitpunkt bereits durchgeführten und die nächstfolgende, nicht aber auf allfällige künftig erst anzuberaumende weitere Verhandlungen.«
  Gerechnet in `verzichtAufWiederholungWirksam` (der Verzicht ist ausdrücklich, unwiderruflich, schon bei der Vertagung möglich und bezieht sich nur auf die bereits durchgeführten und die nächstfolgende Verhandlung).
* **OGH RS0098270** (`ECLI:AT:OGH0002:1966:RS0098270`, 12Os149/66; 13Os77/82; 13Os156/85; 9Os132/85; 13Os160/86; 13Os70/87; 13Os64/87; 14Os58/91; 14Os102/94 (14Os103/94); 14Os116/96; 14Os107/97; 15Os145/02; 15Os63/03; 11Os112/04-11; 12Os111/04; 11Os37/05h; 11Os108/07b; 11Os23/06a; 14Os159/08a (14Os160/08y); 11Os20/10s; 13Os62/10g; 11Os51/11a; 15Os150/11i; 14Os79/12t; 15Os1/13f; 15Os170/13h; 13Os55/13g (13Os56/13d); 15Os52/14g (15Os53/14d); 14Os98/19x; 13Os87/20y; 12Os62/21s; 12Os51/22z; 11Os79/22k; 2022-09-27; zu § 276a): »Unterbleiben der Beeidigung der Schöffen in der gemäß § 276a StPO wiederholten Hauptverhandlung, obgleich die erste Hauptverhandlung samt Beeidigung im vorangegangenen Kalenderjahr stattfand.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0098958 (OGH, zu § 274): Der Rechtssatz sagt, dass einem unentschuldigt ausgebliebenen, frei gewählten Verteidiger bei notwendiger Verteidigung in sinngemäßer Anwendung des § 274 die Kosten der Vertagung und der Bestellung eines anderen Verteidigers aufzuerlegen sind; die Entscheidung stammt aus dem Jahr 1959 und fügt der Kostenregel des Satzes 2 keine Eingabe hinzu, die dieser nicht schon rechnet (`kostenTraegtVerteidiger`).
* RS0098956 (OGH, zu § 274): Der Rechtssatz besteht im RIS nur aus dem Schlagwort ‚Urteilsverkündung in Abwesenheit des Verteidigers im Falle einer notwendigen Verteidigung‘, ohne Text, aus dem eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.
* RS0098954 (OGH, zu § 274): Der Rechtssatz besteht im RIS nur aus dem Schlagwort ‚Urteilsverkündung und Rechtsmittelerklärung in Abwesenheit des Verteidigers‘ aus dem Jahr 1953, ohne Text, aus dem eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.
* RS0097930 (OGH, zu § 274): Der Rechtssatz besteht im RIS nur aus dem Schlagwort ‚Abweisung des Antrages auf Vertagung der Hauptverhandlung wegen Verhinderung des Verteidigers‘ aus dem Jahr 1962, ohne Text, aus dem eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.
* RS0097336 (OGH, zu § 274): Der Rechtssatz betrifft den Gerichtstag über eine Nichtigkeitsbeschwerde nach § 285d aus dem Jahr 1972; das Verfahren vor dem Obersten Gerichtshof und die damalige Fassung gehören nicht zu diesem Paket (siehe `StPO.Beendigung`).
* RS0071952 (OGH, zu § 274): Der Rechtssatz betrifft die Vorladung des Verteidigers zum Gerichtstag über eine Nichtigkeitsbeschwerde aus dem Jahr 1972; das Verfahren vor dem Obersten Gerichtshof und die damalige Fassung gehören nicht zu diesem Paket.
* RS0098964 (OGH, zu § 275): Der Rechtssatz sagt, dass die Fortsetzung der Hauptverhandlung mit Zustimmung des Angeklagten nach § 275 kein Ungehorsamsverfahren nach § 427 ist und deshalb auch bei Anklagen wegen eines Verbrechens zulässig ist; § 275 knüpft die Fortsetzung nach dem Wortlaut nicht an die Deliktsart, der Rechtssatz fügt keine Eingabe hinzu, die der Text nicht schon hat.
* RS0097910 (OGH, zu § 275): Der Rechtssatz besteht im RIS nur aus der Frage der Verhandlungsfähigkeit im Allgemeinen und im besonderen Fall einer Aphasie ohne eine Aussage, aus der eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.
* RS0087014 (OGH, zu § 273): Der Rechtssatz betrifft das gerichtliche Finanzstrafverfahren nach dem FinStrG aus dem Jahr 1981 (Unterbrechung bis zur Erledigung außerordentlicher Rechtsmittel gegen Abgabenbescheide); das FinStrG gehört zu einem anderen Gesetz.
* RS0098934 (OGH, zu § 273): Der Rechtssatz betrifft die ‚Rückleitung an den Untersuchungsrichter‘ nach begonnener Hauptverhandlung aus den Jahren 1990 und 1996; der Untersuchungsrichter und die Voruntersuchung gehören einer älteren Rechtslage an, deren Übertragung auf die heutige Fassung nicht geprüft wurde.
* RS0098396 (OGH, zu § 273): Der Rechtssatz betrifft die Wirksamkeit von Beweisbeschlüssen des Schöffensenats nach einem Monat oder bei geänderter Besetzung, aus den Jahren 1963 und 1995; § 276a Satz 2 nennt heute zwei Monate, die Übertragung wurde nicht geprüft.
* RS0098035 (OGH, zu § 276): Der Rechtssatz betrifft die zeitliche Beschränkung der Untersuchungshaft nach § 193 Abs 5 und die ‚Rückleitung an den Untersuchungsrichter‘, in einer Fassung aus dem Jahr 1984; die Haftfristen gehören zum Haftrecht (siehe `StPO.HaftHoechstdauer`) und die Übertragung auf die heutige Fassung wurde nicht geprüft.
* RS0119507 (OGH, zu § 276): Der Rechtssatz betrifft die Haftfristen nach §§ 181 und 194 bei einer Rückleitung an den Untersuchungsrichter aus dem Jahr 2004; die Rückleitung an den Untersuchungsrichter gehört einer älteren Rechtslage an.
* RS0121277 (OGH, zu § 276): Der Rechtssatz betrifft den Austausch der Anklageschrift außerhalb der vertagten Hauptverhandlung bei veränderter sachlicher Zuständigkeit aus dem Jahr 2006 mit Bezug auf § 224 Abs 2 und § 227; die Bezugsstellen wurden nicht gegen die heutige Fassung geprüft.
* RS0126739 (OGH, zu § 276): Der Rechtssatz betrifft die Entschädigungsansprüche nach §§ 6 bis 7c MedienG und die Verjährung nach § 1497 ABGB; das MedienG gehört zu einem anderen Gesetz.
* RS0098270 (OGH, zu § 276a): Der Rechtssatz besteht im RIS nur aus dem Schlagwort ‚Unterbleiben der Beeidigung der Schöffen in der gemäß § 276a wiederholten Hauptverhandlung, obgleich die erste Hauptverhandlung samt Beeidigung im vorangegangenen Kalenderjahr stattfand‘, ohne Aussage, aus der eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.

## Spannungen

**Spannung: Verhandlungsfähigkeit (RS0098977, RS0117395, RS0098980) – das Modell entscheidet nicht, die Lesart ist Eingabe:** RS0098980 stellt für die Verhandlungsfähigkeit allein darauf ab, dass der Angeklagte animo et corpore dem Verhandlungsverlauf folgen kann; RS0098977 und RS0117395 nennen daneben, sich verständlich zu äußern und die Rechte sinnvoll wahrzunehmen. Die beiden Fassungen gehen verschieden aus, wenn der Angeklagte folgen, sich aber nicht verständlich äußern oder seine Rechte nicht sinnvoll wahrnehmen kann. Alle drei Rechtssätze werden bis 2026 zitiert (RS0098977 und RS0098980 von 11Ns76/26d), keiner ist überholt. `verhandlungsfaehig` rechnet beide Sichten (Eingabe der engen Sicht); bei offener Lesart ist das Ergebnis in diesem Fall offen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mehr als zwei Monate verstrichen‘ in § 276a Satz 2:** Das ist ein Zeitablauf, keine Frist zu einer Handlung; das Modell rechnet ihn mit `Datum.plusMonate` vom Tag der Vertagung und ohne Verschiebung nach § 84 Abs 1 Z 5 (kein Handlungsfristende). Die Wiederholung ist fällig, wenn der Tag der späteren Verhandlung nach dem Ablauf der zwei Monate liegt.
* **‚Beide Teile … auf die Wiederholung wegen Überschreitung der Frist von zwei Monaten verzichten‘ in § 276a Satz 2:** Der Verzicht betrifft nach dem Wortlaut nur die Überschreitung der Zweimonatsfrist, nicht die Änderung der Zusammensetzung; das Modell wendet ihn nur auf die Fristüberschreitung an.
* **‚Erkrankt der Angeklagte … in dem Maße, dass er ihr nicht weiter beiwohnen kann‘ in § 275 Satz 1:** Das Modell nimmt die Erkrankung als Eingabe (Wertung); wann die Verhandlungsfähigkeit fehlt, rechnet `verhandlungsfaehig` (beide Sichten).
* **‚§ 197 Abs 2b gilt sinngemäß‘ in § 275 Satz 2:** Wie die Bestimmung über die Abbrechung des Ermittlungsverfahrens auf die Hauptverhandlung zu übertragen ist, sagt der Text nicht; das Modell nimmt die Übertragung als Lesart-Eingabe (`abbrechungWegenSchwererErkrankung`).
* **‚Unverzügliche Herbeischaffung von Beweismitteln‘ in § 273 Satz 1:** Eine Zahl oder Frist nennt der Text nicht; die Erforderlichkeit ‚findet‘ der Vorsitzende nach seinem Ermessen und ist Eingabe.

## Befunde

* **Unterbrechung und Vertagungsgründe (`unterbrechung_beispiele_273`):** Die Unterbrechung ist nur zur Erholung oder zur Herbeischaffung von Beweismitteln zulässig, nicht für eine Überlegungsfrist; das Fortsetzen an Sonn- und Feiertagen setzt einen dringenden Fall voraus; kein Anspruch auf Vertagung aus verspätetem Delegierungsantrag oder mangelndem Vertrauen.
* **Verteidiger und Erkrankung (`verteidiger_beispiele_274`, `erkrankung_beispiele_275`):** Die Vertagung ist zu verfügen, wenn der Verteidiger ausfällt und kein anderer ohne Beeinträchtigung bestellbar ist; bei Erkrankung des Angeklagten, wenn er nicht einwilligt; die Verhandlungsfähigkeit braucht nach der weiten Sicht alle drei Fähigkeiten, nach der engen nur das Folgen-Können (Lesart).
* **Wiederholung (`wiederholung_beispiele_276a`):** Die Wiederholung folgt aus der Änderung der Zusammensetzung oder der Zweimonatsüberschreitung, außer bei beiderseitigem Verzicht; dann gilt die frühere Verhandlung nicht mehr, Anträge sind zu erneuern und frühere Nichtigkeiten entfallen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet nicht, wer ‚Teil‘ im Sinn des § 276a ist (die Verfahrensbeteiligten, Eingabe).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 57 Mutanten, 52 gültig, 49 getötet, 3 überlebt, 5 ungültig. Alle Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ, auch mit ‚offen‘); sie sind gleichwertig. Definitionen ohne gültigen Mutanten: `unterbrechungZulaessig`, `anspruchAufVertagung`, `kostenTraegtVerteidiger`, `hauptverhandlungDarfStattfinden`, `nichtigkeitWegenVerhandlungsunfaehigkeit`, `abbrechungWegenSchwererErkrankung`, `anklageausdehnungEntfaelltDurch`, `fortgesetzteVerhandlung`, `neudurchfuehrungWirksam`.

## Nicht modelliert

* Die Kosten- und Haftungsfragen jenseits des § 274 Satz 2, die Rechtsmittel gegen das Urteil (siehe `StPO.Beendigung`) und die Beweiswürdigung im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 273, 274, 275, 276, 276a StPO, OGH RS0098260, RS0120362, RS0097103, RS0119383, RS0098940, RS0097299, RS0098951, RS0098955, RS0098977, RS0098980, RS0117395, RS0098974, RS0097914, RS0097803, RS0098966, RS0132094, RS0124430, RS0131476, RS0117403, RS0129952, RS0099052, RS0099022, RS0099049, RS0098869, RS0099030, RS0099033, RS0130725 | `unterbrechung_beispiele_273`, `verteidiger_beispiele_274`, `erkrankung_beispiele_275`, `vertagung_beispiele_276`, `wiederholung_beispiele_276a`

namespace AustrianLawLean.StPO.VertagungHauptverhandlung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 273: Unterbrechung und Fortsetzung an Sonn- und Feiertagen -/

/-- Wozu eine begonnene Hauptverhandlung unterbrochen werden soll. -/
inductive Unterbrechungsgrund where
  /-- Die nötige Erholung der beteiligten Personen. -/
  | erholung
  /-- Die unverzügliche Herbeischaffung von Beweismitteln. -/
  | herbeischaffungVonBeweismitteln
  /-- Eine Überlegungsfrist für den Angeklagten oder den Verteidiger (RS0098260). -/
  | ueberlegungsfrist
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- § 273 Satz 1 mit RS0098260: Die Hauptverhandlung darf, wenn sie begonnen hat, nur insoweit unterbrochen werden, als es der Vorsitzende zur nötigen Erholung der dabei beteiligten Personen oder zur unverzüglichen Herbeischaffung von Beweismitteln erforderlich findet. Notwendige Bedingung (‚nur‘): Für die beiden Gründe ist die Unterbrechung ausgeschlossen, wenn der Vorsitzende sie nicht für erforderlich findet (`nein`), sonst sagt der Satz allein nichts (`nichtGeregelt`; offen bleibt `offen`); für eine Überlegungsfrist und jeden anderen Grund ist sie ausgeschlossen (die Überlegungsfrist sieht das Gesetz nicht vor).
    * @key p273/t1
    * Rechtsprechung zu § 273. -/
def unterbrechungZulaessig (g : Unterbrechungsgrund) (vorsitzenderFindetErforderlich : Wertung) : Ausgang :=
  match g with
  | .erholung | .herbeischaffungVonBeweismitteln => vonWertungNotwendig vorsitzenderFindetErforderlich
  | .ueberlegungsfrist | .andererGrund => .ausgeschlossen

/-- § 273 Halbsatz 2: Die Hauptverhandlung kann nach dem Ermessen des Schöffengerichts in dringenden Fällen auch an einem Sonn- oder Feiertage fortgesetzt werden (hinreichende Bedingung: an einem Sonn- oder Feiertag und dringend ergibt `besteht`; ein anderer Tag oder kein dringender Fall ergibt `nichtGeregelt`; offen bleibt `offen`).
    * @key p273/t1 -/
def fortsetzungAnSonnOderFeiertag (anSonnOderFeiertag : Bool) (dringenderFall : Wertung) : Ausgang :=
  if anSonnOderFeiertag then vonWertungHinreichend dringenderFall else .nichtGeregelt

/-- Rechtsprechung (RS0120362) zu §§ 273, 276: Einen Sachverständigen bei seiner Befragung mit einer wissenschaftlich fundierten Lehrmeinung zu konfrontieren, ist zulässig; sieht er sich nicht sofort in der Lage zu antworten, ist die Hauptverhandlung zu diesem Zweck zu unterbrechen oder zu vertagen, von einem manifest gewordenen Befähigungsmangel abgesehen (hinreichend: nicht sofort beantwortbar und kein manifester Befähigungsmangel ergibt `besteht`; beides Eingaben).
    * Rechtsprechung zu § 273. -/
def unterbrechungWegenFrageAnSachverstaendigen (sachverstaendigerKannNichtSofortAntworten manifesterBefaehigungsmangel : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und sachverstaendigerKannNichtSofortAntworten (Wertung.nicht manifesterBefaehigungsmangel))

/-- Die Gründe, die ein Beteiligter für eine Vertagung oder Unterbrechung vorbringt. -/
inductive Vertagungsbegehren where
  /-- Ein Delegierungsantrag, der erst in der Hauptverhandlung eingebracht wird (RS0097103). -/
  | delegierungsantragErstInDerHauptverhandlung
  /-- Mangelndes Vertrauen in den bestellten Verteidiger, weil er nicht an die Unschuld glaube (RS0119383). -/
  | mangelndesVertrauenInDenVerteidiger
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097103, RS0119383) zu § 273: Die Einbringung eines Delegierungsantrags erst in der Hauptverhandlung bewirkt keinen Anspruch auf Vertagung (`ausgeschlossen`). Mangelndes Vertrauen in den nach § 41 Abs 2 oder 3 bestellten Verteidiger, weil dieser nicht an die Unschuld glaube, ist kein Unterbrechungs- oder Vertagungsgrund (`ausgeschlossen`), anders im Fall der Darlegung einer gröblichen Vernachlässigung der Pflichten oder offenkundiger Mängel (Unterbrechung oder Vertagung geboten: `besteht`, bei offener Darlegung `offen`). Für andere Gründe sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 273. -/
def anspruchAufVertagung (b : Vertagungsbegehren) (groeblicheVernachlaessigungOderOffenkundigeMaengelDargelegt : Wertung) : Ausgang :=
  match b with
  | .delegierungsantragErstInDerHauptverhandlung => .ausgeschlossen
  | .mangelndesVertrauenInDenVerteidiger => vonWertungAusloesend groeblicheVernachlaessigungOderOffenkundigeMaengelDargelegt
  | .andererGrund => .nichtGeregelt

/-- Rechtsprechung (RS0098940) zu § 273: Die Abweisung eines ohne weitere Begründung gestellten Antrags, die Hauptverhandlung ‚wegen der langen Dauer‘ zu vertagen, stellt auch bei einer außergewöhnlich langen Verfahrensdauer (zwölf Stunden) keine Hintansetzung wesentlicher Verteidigungsinteressen dar: Die Nichtigkeit wegen der Abweisung ist ausgeschlossen (`ausgeschlossen`), wenn der Antrag nur mit der Dauer begründet war; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 273. -/
def nichtigkeitWegenAbweisungDesVertagungsantrags (antragNurMitDerDauerBegruendet : Bool) : Ausgang :=
  if antragNurMitDerDauerBegruendet then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0097299) zu § 273: Ein Verzicht des Angeklagten auf die Schriftlichkeit der Vorladung zu einem ihm in der vertagten Hauptverhandlung mündlich bekannt gegebenen Termin für die fortgesetzte Verhandlung ist zulässig und wirksam (`besteht`, wenn er den Termin mündlich erfuhr und verzichtete; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 273. -/
def schriftlichkeitDerVorladungVerzichtbar (terminInVertagterVerhandlungMuendlichBekanntGegeben angeklagterHatVerzichtet : Bool) : Ausgang :=
  if terminInVertagterVerhandlungMuendlichBekanntGegeben && angeklagterHatVerzichtet then .besteht else .nichtGeregelt

/-- Beispiele zu § 273: Die Unterbrechung nur mit Erforderlichkeit und nur aus den beiden Gründen; eine Überlegungsfrist ist ausgeschlossen; Sonn- und Feiertage nur bei dringenden Fällen; die Frage an den Sachverständigen unterbricht, außer bei manifestem Befähigungsmangel; kein Anspruch auf Vertagung aus dem verspäteten Delegierungsantrag oder dem Vertrauensmangel (außer bei gröblicher Vernachlässigung); die Abweisung nur wegen Dauer ist keine Nichtigkeit; der mündlich bekannt gegebene Termin ohne Schriftlichkeit. -/
theorem unterbrechung_beispiele_273 :
    unterbrechungZulaessig .erholung .ja = .nichtGeregelt ∧ unterbrechungZulaessig .erholung .nein = .ausgeschlossen ∧
    unterbrechungZulaessig .herbeischaffungVonBeweismitteln .ja = .nichtGeregelt ∧ unterbrechungZulaessig .herbeischaffungVonBeweismitteln .nein = .ausgeschlossen ∧
    unterbrechungZulaessig .erholung .offen = .offen ∧
    unterbrechungZulaessig .ueberlegungsfrist .ja = .ausgeschlossen ∧ unterbrechungZulaessig .andererGrund .ja = .ausgeschlossen ∧
    fortsetzungAnSonnOderFeiertag true .ja = .besteht ∧ fortsetzungAnSonnOderFeiertag true .nein = .nichtGeregelt ∧
    fortsetzungAnSonnOderFeiertag true .offen = .offen ∧ fortsetzungAnSonnOderFeiertag false .ja = .nichtGeregelt ∧
    unterbrechungWegenFrageAnSachverstaendigen .ja .nein = .besteht ∧ unterbrechungWegenFrageAnSachverstaendigen .ja .ja = .nichtGeregelt ∧
    unterbrechungWegenFrageAnSachverstaendigen .nein .nein = .nichtGeregelt ∧ unterbrechungWegenFrageAnSachverstaendigen .ja .offen = .offen ∧
    anspruchAufVertagung .delegierungsantragErstInDerHauptverhandlung .ja = .ausgeschlossen ∧
    anspruchAufVertagung .mangelndesVertrauenInDenVerteidiger .nein = .ausgeschlossen ∧
    anspruchAufVertagung .mangelndesVertrauenInDenVerteidiger .ja = .besteht ∧
    anspruchAufVertagung .mangelndesVertrauenInDenVerteidiger .offen = .offen ∧
    anspruchAufVertagung .andererGrund .nein = .nichtGeregelt ∧
    nichtigkeitWegenAbweisungDesVertagungsantrags true = .ausgeschlossen ∧ nichtigkeitWegenAbweisungDesVertagungsantrags false = .nichtGeregelt ∧
    schriftlichkeitDerVorladungVerzichtbar true true = .besteht ∧ schriftlichkeitDerVorladungVerzichtbar true false = .nichtGeregelt ∧
    schriftlichkeitDerVorladungVerzichtbar false true = .nichtGeregelt := by
  decide

/-! ## § 274: Ausfall des Verteidigers -/

/-- Wie der Verteidiger ausfällt. -/
inductive Verteidigerausfall where
  /-- Der Verteidiger ist ungeachtet gehöriger Ladung nicht erschienen. -/
  | nichtErschienen
  /-- Der Verteidiger hat sich vor dem Schluss der Hauptverhandlung entfernt. -/
  | vorSchlussEntfernt
  /-- Der in § 236 Abs 2 vorgesehene Fall tritt ein (Wortentzug und Aufforderung zur Wahl eines anderen Verteidigers). -/
  | fallDesParagraph236Abs2
  deriving DecidableEq, Repr

/-- § 274 Satz 1: Ist der Verteidiger, ungeachtet gehöriger Ladung, nicht erschienen oder hat er sich vor dem Schluss entfernt oder tritt der in § 236 Abs 2 vorgesehene Fall ein, und kann ein anderer Verteidiger überhaupt nicht oder doch nicht ohne Beeinträchtigung der Verteidigung des Angeklagten bestellt werden, so ist die Verhandlung zu vertagen (hinreichende Bedingung: Ausfall und keine Bestellung ohne Beeinträchtigung ergibt `besteht`; ist die Ladung nicht gehörig, scheidet der Fall des Nichterscheinens aus). Der Fall des § 236 Abs 2 setzt voraus, dass der Beschuldigte nicht sogleich einen anderen Verteidiger betrauen kann und nicht verzichtet (Brücke zu `VerhandlungsleitungOrdnung.vertagungNachAufforderung`).
    * @key p274/t1/satz1 -/
def vertagungWegenAusfallDesVerteidigers (a : Verteidigerausfall) (gehoerigGeladen : Bool) (anderenVerteidigerOhneBeeintraechtigungBestellbar : Wertung) : Ausgang :=
  match a with
  | .nichtErschienen => if gehoerigGeladen then vonWertungHinreichend (Wertung.nicht anderenVerteidigerOhneBeeintraechtigungBestellbar) else .nichtGeregelt
  | .vorSchlussEntfernt | .fallDesParagraph236Abs2 => vonWertungHinreichend (Wertung.nicht anderenVerteidigerOhneBeeintraechtigungBestellbar)

/-- § 274 Satz 2: Die Kosten der Bestellung eines anderen Vertreters und der Vertagung hat der schuldige Verteidiger zu tragen (hinreichende Bedingung: Ist der Verteidiger schuldig, `besteht` die Kostentragung; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p274/t1/satz2 -/
def kostenTraegtVerteidiger (verteidigerIstSchuldig : Wertung) : Ausgang := vonWertungHinreichend verteidigerIstSchuldig

/-- Rechtsprechung (RS0098951) zu § 274: Ein ausdrücklicher Verzicht des Angeklagten auf das Recht, bei Ausfall des Verteidigers die Beigabe eines anderen Verteidigers oder die Vertagung zu verlangen, ist nur beachtlich, wenn die Fortsetzung der Hauptverhandlung ohne Verteidiger für seine Verteidigung keine Beeinträchtigung bedeutet (notwendige Bedingung: bei einer Beeinträchtigung `ausgeschlossen`, sonst `nichtGeregelt`; der Verzicht muss ausdrücklich sein).
    * Rechtsprechung zu § 274. -/
def verzichtAufVertagungBeachtlich (ausdruecklicherVerzicht : Bool) (fortsetzungOhneBeeintraechtigungDerVerteidigung : Wertung) : Ausgang :=
  if !ausdruecklicherVerzicht then .nichtGeregelt else vonWertungNotwendig fortsetzungOhneBeeintraechtigungDerVerteidigung

/-- Rechtsprechung (RS0098955) zu § 274: Die Entfernung des Verteidigers vor der Urteilsberatung (mit Zustimmung des Angeklagten) bewirkt Nichtigkeit (`besteht`, wenn er sich vor der Beratung entfernt hat; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 274. -/
def nichtigkeitWegenEntfernungDesVerteidigers (verteidigerVorDerUrteilsberatungEntfernt : Bool) : Ausgang :=
  if verteidigerVorDerUrteilsberatungEntfernt then .besteht else .nichtGeregelt

/-- Beispiele zu § 274: Die Vertagung ist zu verfügen, wenn der Verteidiger ausfällt und kein anderer ohne Beeinträchtigung zu bestellen ist; ohne gehörige Ladung entfällt der Fall des Nichterscheinens; die Kosten trägt der schuldige Verteidiger; der Verzicht wirkt nur ohne Beeinträchtigung; die Entfernung vor der Beratung macht nichtig. Der Fall des § 236 Abs 2 verweist auf `VerhandlungsleitungOrdnung.vertagungNachAufforderung`. -/
theorem verteidiger_beispiele_274 :
    vertagungWegenAusfallDesVerteidigers .nichtErschienen true .nein = .besteht ∧ vertagungWegenAusfallDesVerteidigers .nichtErschienen true .ja = .nichtGeregelt ∧
    vertagungWegenAusfallDesVerteidigers .nichtErschienen false .nein = .nichtGeregelt ∧ vertagungWegenAusfallDesVerteidigers .nichtErschienen true .offen = .offen ∧
    vertagungWegenAusfallDesVerteidigers .vorSchlussEntfernt false .nein = .besteht ∧ vertagungWegenAusfallDesVerteidigers .vorSchlussEntfernt false .ja = .nichtGeregelt ∧
    vertagungWegenAusfallDesVerteidigers .fallDesParagraph236Abs2 false .nein = .besteht ∧ vertagungWegenAusfallDesVerteidigers .fallDesParagraph236Abs2 false .ja = .nichtGeregelt ∧
    VerhandlungsleitungOrdnung.vertagungNachAufforderung false false = .besteht ∧
    kostenTraegtVerteidiger .ja = .besteht ∧ kostenTraegtVerteidiger .nein = .nichtGeregelt ∧ kostenTraegtVerteidiger .offen = .offen ∧
    verzichtAufVertagungBeachtlich true .ja = .nichtGeregelt ∧ verzichtAufVertagungBeachtlich true .nein = .ausgeschlossen ∧
    verzichtAufVertagungBeachtlich false .nein = .nichtGeregelt ∧ verzichtAufVertagungBeachtlich true .offen = .offen ∧
    nichtigkeitWegenEntfernungDesVerteidigers true = .besteht ∧ nichtigkeitWegenEntfernungDesVerteidigers false = .nichtGeregelt := by
  decide

/-! ## § 275: Erkrankung des Angeklagten -/

/-- Wählt je nach Lesart (`ja`: erste, `nein`: zweite Sicht) das Ergebnis; ist die Lesart offen, bleibt es offen, soweit die beiden Sichten verschieden ausgehen. -/
def nachLesart (a b : Wertung) : Wertung → Wertung
  | .ja => a
  | .nein => b
  | .offen => if a = b then a else .offen

/-- Rechtsprechung (RS0098977, RS0098980, RS0117395) zu § 275: Die Verhandlungsfähigkeit ist die mit Blick auf die körperliche und geistige Verfassung zu beurteilende Fähigkeit des Angeklagten. Es gibt zwei Sichten, siehe Spannungen. Nach RS0098980 liegt sie vor, wenn der Angeklagte animo et corpore dem Verhandlungsverlauf folgen kann (enge Sicht: allein das Folgen-Können). Nach RS0098977 und RS0117395 ist es die Fähigkeit, dem Verlauf der Verhandlung zu folgen, sich verständlich zu äußern und seine Rechte sinnvoll wahrzunehmen (weite Sicht: alle drei, `ja`, wenn alle drei vorliegen, `nein`, wenn eine fehlt). Welche Sicht gilt, ist die Eingabe der engen Sicht (`ja`: eng; `nein`: weit; `offen`: beide rechnen, offen, soweit sie verschieden ausgehen, also wenn der Angeklagte folgen, sich aber nicht verständlich äußern oder seine Rechte nicht sinnvoll wahrnehmen kann). Die Verhandlungsfähigkeit ist von der zivilrechtlichen Prozessfähigkeit und von der Beteiligungsfähigkeit des § 430 Abs 5 zu unterscheiden.
    * Rechtsprechung zu § 275. -/
def verhandlungsfaehig (engeSichtNachRS0098980Massgebend : Wertung) (folgenKoennen sichVerstaendlichAeussernKoennen rechteSinnvollWahrnehmenKoennen : Wertung) : Wertung :=
  nachLesart folgenKoennen (Wertung.und folgenKoennen (Wertung.und sichVerstaendlichAeussernKoennen rechteSinnvollWahrnehmenKoennen)) engeSichtNachRS0098980Massgebend

/-- Rechtsprechung (RS0097914) zu § 275: Bezüglich eines Angeklagten, dessen Verhandlungsfähigkeit nicht außer Zweifel steht, darf vor Behebung dieser Zweifel eine Hauptverhandlung nicht angeordnet werden, beziehungsweise ist die trotzdem angeordnete Hauptverhandlung zu vertagen (notwendige Bedingung: Steht die Verhandlungsfähigkeit nicht außer Zweifel (`nein`), ist die Hauptverhandlung `ausgeschlossen`; steht sie außer Zweifel (`ja`), sagt der Rechtssatz nichts: `nichtGeregelt`).
    * Rechtsprechung zu § 275. -/
def hauptverhandlungDarfStattfinden (verhandlungsfaehigkeitAusserZweifel : Wertung) : Ausgang := vonWertungNotwendig verhandlungsfaehigkeitAusserZweifel

/-- Rechtsprechung (RS0097803, RS0117395) zu § 275: Eine die Verhandlungsunfähigkeit bewirkende Erkrankung kann Urteilsnichtigkeit nur im Falle unbegründeter Ablehnung eines entsprechenden Vertagungsantrags bewirken (notwendige Bedingung: ohne diese Ablehnung `ausgeschlossen`, sonst `nichtGeregelt`). Das Fehlen der Verhandlungsfähigkeit kann einen aus § 281 Abs 1 Z 4 relevanten Verfahrensmangel bewirken, hat aber mit Strafbarkeitsvoraussetzungen (§ 281 Abs 1 Z 9 lit b) nichts zu tun.
    * Rechtsprechung zu § 275. -/
def nichtigkeitWegenVerhandlungsunfaehigkeit (vertagungsantragUnbegruendetAbgelehnt : Wertung) : Ausgang :=
  vonWertungNotwendig vertagungsantragUnbegruendetAbgelehnt

/-- Rechtsprechung (RS0098974) zu § 275: Die Beteiligungsunfähigkeit nach § 430 Abs 5 ist an strengere Voraussetzungen geknüpft als die Verhandlungsunfähigkeit; die bloße Unfähigkeit, dem Gang der Verhandlung sachgemäß zu folgen, fällt nicht darunter (`ausgeschlossen`, wenn nur diese Unfähigkeit vorliegt; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 275. -/
def beteiligungsunfaehigkeitDurchVerhandlungsunfaehigkeit (nurUnfaehigkeitDemGangZuFolgen : Bool) : Ausgang :=
  if nurUnfaehigkeitDemGangZuFolgen then .ausgeschlossen else .nichtGeregelt

/-- § 275 Satz 1: Erkrankt der Angeklagte während der Hauptverhandlung in dem Maße, dass er ihr nicht weiter beiwohnen kann, und willigt er nicht selbst ein, dass die Verhandlung in seiner Abwesenheit fortgesetzt und seine im Ermittlungsverfahren oder in einer früheren Hauptverhandlung abgelegte Aussage vorgelesen werde, so ist die Verhandlung zu vertagen (`besteht` bei Erkrankung ohne Einwilligung; bei Einwilligung `nichtGeregelt`; ohne Erkrankung `nichtGeregelt`; offen bleibt `offen`).
    * @key p275/t1/satz1 -/
def vertagungWegenErkrankung (erkranktSoDassErNichtBeiwohnenKann : Wertung) (angeklagterWilligtInFortsetzungEin : Bool) : Ausgang :=
  if angeklagterWilligtInFortsetzungEin then .nichtGeregelt else vonWertungHinreichend erkranktSoDassErNichtBeiwohnenKann

/-- Rechtsprechung (RS0098966) zu § 275: Mit Zustimmung des Angeklagten darf die Hauptverhandlung trotz seiner krankheitsbedingten Abwesenheit fortgesetzt werden (`besteht`, wenn er nicht beiwohnen kann und zustimmt; sonst `nichtGeregelt`; offen bleibt `offen`).
    * Rechtsprechung zu § 275. -/
def fortsetzungOhneAngeklagtenZulaessig (erkranktSoDassErNichtBeiwohnenKann : Wertung) (zustimmung : Bool) : Ausgang :=
  if zustimmung then vonWertungHinreichend erkranktSoDassErNichtBeiwohnenKann else .nichtGeregelt

/-- § 275 Satz 2: § 197 Abs 2b gilt sinngemäß: Ist eine Vernehmung des Beschuldigten wegen dessen schwerwiegender Erkrankung nicht in absehbarer Zeit möglich, ist sinngemäß nach § 197 Abs 2a erster Satz vorzugehen (Abbrechung). Wie der Verweis auf die Hauptverhandlung zu übertragen ist, ist Lesart-Eingabe (`ja`: Übertragung gilt, dann entscheidet die Bestimmung über die Abbrechung, Brücke zu `AbbrechungErmittlungsverfahren.abzubrechen`; `nein`: nicht geregelt).
    * @key p275/t1/satz2 -/
def abbrechungWegenSchwererErkrankung (uebertragungAufDieHauptverhandlung : Wertung) (abzubrechenNach197 : Ausgang) : Ausgang :=
  match uebertragungAufDieHauptverhandlung with
  | .ja => abzubrechenNach197
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zu § 275: Die Verhandlungsfähigkeit braucht nach der weiten Sicht alle drei Fähigkeiten, nach der engen nur das Folgen-Können (bei offener Lesart offen, wenn die Sichten verschieden ausgehen); bei Zweifeln darf die Hauptverhandlung nicht stattfinden; die Nichtigkeit braucht die unbegründete Ablehnung; die Vertagung bei Erkrankung ist ausgeschlossen, wenn der Angeklagte einwilligt, und die Fortsetzung ist dann zulässig; der Verweis auf § 197 Abs 2b (Brücke zu `AbbrechungErmittlungsverfahren.abzubrechen`). -/
theorem erkrankung_beispiele_275 :
    verhandlungsfaehig .nein .ja .ja .ja = .ja ∧ verhandlungsfaehig .nein .nein .ja .ja = .nein ∧ verhandlungsfaehig .nein .ja .nein .ja = .nein ∧
    verhandlungsfaehig .nein .ja .ja .nein = .nein ∧ verhandlungsfaehig .nein .ja .offen .ja = .offen ∧ verhandlungsfaehig .nein .nein .offen .offen = .nein ∧
    verhandlungsfaehig .ja .ja .nein .nein = .ja ∧ verhandlungsfaehig .ja .nein .ja .ja = .nein ∧
    verhandlungsfaehig .offen .ja .nein .ja = .offen ∧ verhandlungsfaehig .offen .ja .ja .ja = .ja ∧ verhandlungsfaehig .offen .nein .nein .nein = .nein ∧
    verhandlungsfaehig .offen .nein .ja .ja = .nein ∧ verhandlungsfaehig .offen .offen .ja .ja = .offen ∧
    hauptverhandlungDarfStattfinden .ja = .nichtGeregelt ∧ hauptverhandlungDarfStattfinden .nein = .ausgeschlossen ∧ hauptverhandlungDarfStattfinden .offen = .offen ∧
    nichtigkeitWegenVerhandlungsunfaehigkeit .ja = .nichtGeregelt ∧ nichtigkeitWegenVerhandlungsunfaehigkeit .nein = .ausgeschlossen ∧
    nichtigkeitWegenVerhandlungsunfaehigkeit .offen = .offen ∧
    beteiligungsunfaehigkeitDurchVerhandlungsunfaehigkeit true = .ausgeschlossen ∧ beteiligungsunfaehigkeitDurchVerhandlungsunfaehigkeit false = .nichtGeregelt ∧
    vertagungWegenErkrankung .ja false = .besteht ∧ vertagungWegenErkrankung .ja true = .nichtGeregelt ∧ vertagungWegenErkrankung .nein false = .nichtGeregelt ∧
    vertagungWegenErkrankung .offen false = .offen ∧
    fortsetzungOhneAngeklagtenZulaessig .ja true = .besteht ∧ fortsetzungOhneAngeklagtenZulaessig .ja false = .nichtGeregelt ∧
    fortsetzungOhneAngeklagtenZulaessig .nein true = .nichtGeregelt ∧ fortsetzungOhneAngeklagtenZulaessig .offen true = .offen ∧
    abbrechungWegenSchwererErkrankung .ja (AbbrechungErmittlungsverfahren.abzubrechen .schwereErkrankung .ja false) = .besteht ∧
    abbrechungWegenSchwererErkrankung .nein (AbbrechungErmittlungsverfahren.abzubrechen .schwereErkrankung .ja false) = .nichtGeregelt ∧
    abbrechungWegenSchwererErkrankung .offen .besteht = .offen := by
  decide

/-! ## § 276: Verhältnis zu § 226 -/

/-- Der Schluss der Verhandlung, mit dem die Anklageausdehnung berührt wird. -/
inductive Verhandlungsende where
  /-- Die Abbrechung der Hauptverhandlung durch den Schöffensenat nach § 263 Abs 3. -/
  | abbrechungNach263Abs3
  /-- Die Vertagung der Hauptverhandlung durch den Vorsitzenden nach § 276. -/
  | vertagungNach276
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0131476) zu § 276: Von der Abbrechung nach § 263 Abs 3 (Beschluss des Schöffensenats) ist die Vertagung nach § 276 (Entscheidung des Vorsitzenden) zu unterscheiden; letztere hat nicht die in § 263 Abs 4 genannte Konsequenz und führt, auch wenn die Verhandlung nach § 276a wiederholt wird, nicht zum Entfall der temporären Wirksamkeit der Anklageausdehnung (`ausgeschlossen`); für die Abbrechung regelt § 263 Abs 4 das (Brücke `UnzustaendigkeitAusdehnung.abbruchDerHauptverhandlung`, `nichtGeregelt` an dieser Stelle).
    * Rechtsprechung zu § 276. -/
def anklageausdehnungEntfaelltDurch (e : Verhandlungsende) : Ausgang :=
  match e with
  | .abbrechungNach263Abs3 => .nichtGeregelt
  | .vertagungNach276 => .ausgeschlossen

/-- § 276: Für die Vertagung der Hauptverhandlung gilt § 226. Die Vertagung der begonnenen Hauptverhandlung ist unter den Voraussetzungen des § 226 Abs 1 möglich: Eingabe ist das Ergebnis von `VorbereitungHauptverhandlung.vertagungMoeglich` (Gründe der Z 1 bis 4, mit dem Ausschluss des Abwartens auf Beweisergebnisse aus einem anderen Strafverfahren, RS0132094). Ist die Hauptverhandlung nicht begonnen, regelt § 226 die Vertagung unmittelbar und § 276 sagt nichts (`nichtGeregelt`).
    * @key p276/t1 -/
def vertagungNach276Moeglich (hauptverhandlungBegonnen : Bool) (vertagungNach226Abs1 : Ausgang) : Ausgang :=
  if hauptverhandlungBegonnen then vertagungNach226Abs1 else .nichtGeregelt

/-- § 276 mit § 226 Abs 4 und RS0124430: Gegen den Beschluss, mit dem die begonnene Hauptverhandlung vertagt wird, steht den Beteiligten ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel nicht zu (Eingabe ist das Ergebnis von `VorbereitungHauptverhandlung.selbstaendigesRechtsmittel`, `ausgeschlossen`); ohne begonnene Hauptverhandlung sagt § 276 nichts (`nichtGeregelt`).
    * @key p276/t1 -/
def rechtsmittelGegenVertagungNach276 (hauptverhandlungBegonnen : Bool) (rechtsmittelNach226Abs4 : Ausgang) : Ausgang :=
  if hauptverhandlungBegonnen then rechtsmittelNach226Abs4 else .nichtGeregelt

/-- Beispiele zu § 276: Die Gründe und der Ausschluss eines selbständigen Rechtsmittels des § 226 gelten für die Vertagung der begonnenen Hauptverhandlung (Brücke zu `VorbereitungHauptverhandlung.vertagungMoeglich`, RS0132094, und `VorbereitungHauptverhandlung.selbstaendigesRechtsmittel`, RS0124430); die Vertagung lässt die temporäre Wirksamkeit der Anklageausdehnung bestehen (RS0131476). -/
theorem vertagung_beispiele_276 :
    vertagungNach276Moeglich true (VorbereitungHauptverhandlung.vertagungMoeglich .sonstiger .ja .nein .nein .nein) = .besteht ∧
    vertagungNach276Moeglich true (VorbereitungHauptverhandlung.vertagungMoeglich .beweisergebnisAusAnderemVerfahrenAbwarten .ja .ja .ja .ja) = .ausgeschlossen ∧
    vertagungNach276Moeglich true (VorbereitungHauptverhandlung.vertagungMoeglich .sonstiger .nein .nein .nein .nein) = .nichtGeregelt ∧
    vertagungNach276Moeglich true (VorbereitungHauptverhandlung.vertagungMoeglich .sonstiger .offen .nein .nein .nein) = .offen ∧
    vertagungNach276Moeglich false (VorbereitungHauptverhandlung.vertagungMoeglich .sonstiger .ja .nein .nein .nein) = .nichtGeregelt ∧
    rechtsmittelGegenVertagungNach276 true (VorbereitungHauptverhandlung.selbstaendigesRechtsmittel .vertagungNachAbs1 true .nein) = .ausgeschlossen ∧
    rechtsmittelGegenVertagungNach276 true (VorbereitungHauptverhandlung.selbstaendigesRechtsmittel .vertagungNachAbs1 false .nein) = .nichtGeregelt ∧
    rechtsmittelGegenVertagungNach276 false (VorbereitungHauptverhandlung.selbstaendigesRechtsmittel .vertagungNachAbs1 true .nein) = .nichtGeregelt ∧
    anklageausdehnungEntfaelltDurch .vertagungNach276 = .ausgeschlossen ∧ anklageausdehnungEntfaelltDurch .abbrechungNach263Abs3 = .nichtGeregelt := by
  decide

/-! ## § 276a: Wiederholung der Hauptverhandlung -/

/-- § 276a Satz 2 (Zeitablauf): Die Verhandlung ist zu wiederholen, wenn seit der Vertagung mehr als zwei Monate verstrichen sind. Der Zeitablauf ist keine Handlungsfrist; er wird ohne Verschiebung auf einen Werktag gerechnet. Zwei Monate laufen mit `Datum.plusMonate` vom Tag der Vertagung ab (am selben Tag des zweiten Folgemonats, bei zu kurzem Monat zum Monatsletzten); mehr als zwei Monate sind verstrichen, wenn der Tag der späteren Verhandlung nach diesem Tag liegt.
    * @key p276a/t1/satz2 -/
def mehrAlsZweiMonateVerstrichen (vertagung : { d : Datum // d.gueltig = true }) (spaetereVerhandlung : Tag) : Bool :=
  decide ((vertagung.val.plusMonate 2).toTag < spaetereVerhandlung)

/-- § 276a Satz 2 und RS0130725: Die Verhandlung ist zu wiederholen, wenn sich die Zusammensetzung des Gerichts geändert hat oder seit der Vertagung mehr als zwei Monate verstrichen sind, es sei denn, dass beide Teile auf die Wiederholung wegen Überschreitung der Frist von zwei Monaten verzichten. Der Verzicht wirkt nur für die Zweimonatsfrist (nicht bei geänderter Zusammensetzung) und nach RS0130725 nur, wenn er ausdrücklich, unwiderruflich und für die bereits durchgeführten und die nächstfolgende Verhandlung erklärt wurde. Hinreichende Bedingung: Liegt eine Voraussetzung vor und fehlt ein wirksamer Verzicht, `besteht` die Pflicht; sonst `nichtGeregelt`.
    * @key p276a/t1/satz2
    * Rechtsprechung zu § 276a. -/
def wiederholungNoetig (zusammensetzungGeaendert : Wertung) (mehrAlsZweiMonate : Bool) (verzichtBeiderTeileWirksam : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder zusammensetzungGeaendert
    (Wertung.und (Wertung.ofBool mehrAlsZweiMonate) (Wertung.nicht verzichtBeiderTeileWirksam)))

/-- Rechtsprechung (RS0130725) zu § 276a: Der ausdrücklich zu erklärende, unwiderrufliche und schon zum Zeitpunkt der Vertagung rechtswirksam mögliche Verzicht auf Neudurchführung bezieht sich ausschließlich auf die im Verzichtszeitpunkt bereits durchgeführten und die nächstfolgende, nicht aber auf künftig erst anzuberaumende weitere Verhandlungen. Der Verzicht beider Teile ist wirksam (`ja`), wenn beide ihn erklärt haben, ausdrücklich und unwiderruflich, und die Verhandlung die nächstfolgende ist; sonst `nein`.
    * Rechtsprechung zu § 276a. -/
def verzichtAufWiederholungWirksam (beideTeileHabenVerzichtet ausdruecklichUndUnwiderruflich verhandlungIstDieNaechstfolgende : Bool) : Wertung :=
  Wertung.ofBool (beideTeileHabenVerzichtet && ausdruecklichUndUnwiderruflich && verhandlungIstDieNaechstfolgende)

/-- § 276a Satz 1: Ist die Verhandlung, nachdem sie begonnen hatte, vertagt worden (§§ 274 bis 276), so kann der Vorsitzende in der späteren Verhandlung die wesentlichen Ergebnisse der früheren nach dem Protokoll und den sonst zu berücksichtigenden Akten mündlich vortragen und die Fortsetzung der Verhandlung daran anknüpfen (hinreichend bei begonnener und vertagter Verhandlung; ausgeschlossen, wenn nach Satz 2 zu wiederholen ist, ‚jedoch‘; sonst `nichtGeregelt`).
    * @key p276a/t1/satz1 -/
def vortragDerFruehherenErgebnisse (verhandlungBegonnenUndVertagt : Bool) (wiederholung : Ausgang) : Ausgang :=
  match wiederholung with
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | _ => if verhandlungBegonnenUndVertagt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0099022) zu § 276a: Liegt eine der Voraussetzungen des Satzes 2 vor, so ist die spätere Verhandlung keine ‚fortgesetzte‘ (`ausgeschlossen`), sondern von Gesetzes wegen eine ‚wiederholte‘, unabhängig davon, ob die Wiederholung im Protokoll ausdrücklich zum Ausdruck kommt; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 276a. -/
def fortgesetzteVerhandlung (wiederholung : Ausgang) : Ausgang :=
  match wiederholung with
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0099052) zu § 276a: Eine formelle Beschlussfassung über die vorzunehmende Neudurchführung der Verhandlung, der nur deklaratorische Bedeutung zukommt, ist in keinem Fall erforderlich; wesentlich ist die an Hand des Hauptverhandlungsprotokolls zu überprüfende tatsächliche Neudurchführung (`besteht`, wenn sie aus dem Protokoll ersichtlich ist; `ausgeschlossen`, wenn nicht).
    * Rechtsprechung zu § 276a. -/
def neudurchfuehrungWirksam (imProtokollErsichtlich : Wertung) : Ausgang := vonWertungAusloesend imProtokollErsichtlich

/-- Rechtsprechung (RS0117403, RS0129952) zu § 276a: Als Hauptverhandlung gilt nur diejenige, die der Urteilsfällung unmittelbar vorangeht, auch wenn an verschiedenen Tagen verhandelt wurde; sie stellt eine Einheit dar, es gibt, sofern nicht nach Satz 2 wiederholt wird, nur eine. Die Verhandlung Nummer nr (die erste hat 0) ist die maßgebliche (`besteht`), wenn sie die letzte der wiederholungen ist, sonst gilt sie nicht (`ausgeschlossen`); eine Nummer über die Wiederholungen hinaus ist unmöglich (`none`).
    * Rechtsprechung zu § 276a. -/
def massgeblicheHauptverhandlung (anzahlWiederholungen nr : Nat) : Option Ausgang :=
  if nr > anzahlWiederholungen then none else some (if nr = anzahlWiederholungen then .besteht else .ausgeschlossen)

/-- Wie ein Antrag zur Geltendmachung des Nichtigkeitsgrundes nach § 281 Abs 1 Z 4 in der Verhandlung vorgebracht wurde. -/
inductive Antragsform where
  /-- Er wurde in der wiederholten Hauptverhandlung neu gestellt. -/
  | neuGestellt
  /-- Früher gestellte Beweisanträge wurden in der wiederholten Hauptverhandlung nur verlesen. -/
  | nurFruehereAntraegeVerlesen
  /-- Es wurde kein Antrag gestellt. -/
  | keinAntrag
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0099049, RS0098869) zu § 276a: Durch die Wiederholung der Hauptverhandlung verliert die vorangegangene ihre rechtliche Bedeutung; im Fall der Vertagung und der Wiederholung nach § 276a ist die Antragstellung in der wiederholten Hauptverhandlung formale Voraussetzung für die Geltendmachung des Nichtigkeitsgrundes nach § 281 Abs 1 Z 4 (notwendige Bedingung); die bloße Verlesung früher gestellter Beweisanträge genügt nicht (`ausgeschlossen`). Ohne Wiederholung sagt der Rechtssatz nichts (`nichtGeregelt`); mit neu gestelltem Antrag entscheidet er allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 276a. -/
def antragFuerZ4Erfuellt (verhandlungWurdeWiederholt : Bool) (a : Antragsform) : Ausgang :=
  if !verhandlungWurdeWiederholt then .nichtGeregelt
  else match a with
    | .neuGestellt => .nichtGeregelt
    | .nurFruehereAntraegeVerlesen | .keinAntrag => .ausgeschlossen

/-- In welcher Verhandlung ein Nichtigkeitsgrund gesetzt wurde. -/
inductive Verhandlungsabschnitt where
  /-- In der vorangegangenen, später wiederholten Hauptverhandlung. -/
  | fruehereVerhandlung
  /-- In der wiederholten Hauptverhandlung. -/
  | wiederholteVerhandlung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0099030, RS0099033) zu § 276a: Nur in der gemäß § 276a wiederholten Verhandlung gesetzte Nichtigkeitsgründe sind beachtlich; Nichtigkeiten, die in einer früheren Hauptverhandlung unterliefen (zum Beispiel das Fehlen eines Verteidigers im schöffengerichtlichen Verfahren), werden durch die Neudurchführung obsolet (`ausgeschlossen`). Ohne Wiederholung oder in der wiederholten Verhandlung sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 276a. -/
def nichtigkeitBeachtlich (verhandlungWurdeWiederholt : Bool) (wo : Verhandlungsabschnitt) : Ausgang :=
  if verhandlungWurdeWiederholt && wo = .fruehereVerhandlung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 276a: Der Zeitablauf wird ohne Verschiebung gerechnet (Vertagung am 10. Oktober 2026: zwei Monate laufen bis 10. Dezember 2026, am 11. Dezember sind mehr als zwei Monate verstrichen; bei Vertagung am 31. Oktober am letzten Tag des Monats, 31. Dezember 2026 bzw. 28. Februar 2027 bei Vertagung am 31. Dezember 2026); die Wiederholung folgt aus der Änderung der Zusammensetzung oder der Überschreitung der Frist, außer bei wirksamem Verzicht beider Teile (der nur die Frist betrifft); die Wiederholung ist von Gesetzes wegen eine wiederholte, nicht fortgesetzte; die Neudurchführung nach dem Protokoll; nur die letzte Verhandlung ist maßgeblich; die Anträge sind zu erneuern; frühere Nichtigkeiten entfallen. -/
theorem wiederholung_beispiele_276a :
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 10, 10⟩, by decide⟩ (tagNr 2026 12 10) = false ∧
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 10, 10⟩, by decide⟩ (tagNr 2026 12 11) = true ∧
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 10, 31⟩, by decide⟩ (tagNr 2026 12 31) = false ∧
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 10, 31⟩, by decide⟩ (tagNr 2027 1 1) = true ∧
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 12, 31⟩, by decide⟩ (tagNr 2027 2 28) = false ∧
    mehrAlsZweiMonateVerstrichen ⟨⟨2026, 12, 31⟩, by decide⟩ (tagNr 2027 3 1) = true ∧
    wiederholungNoetig .ja false .nein = .besteht ∧ wiederholungNoetig .ja false .ja = .besteht ∧ wiederholungNoetig .nein true .nein = .besteht ∧
    wiederholungNoetig .nein true .ja = .nichtGeregelt ∧ wiederholungNoetig .nein false .nein = .nichtGeregelt ∧
    wiederholungNoetig .nein true .offen = .offen ∧ wiederholungNoetig .offen false .nein = .offen ∧
    verzichtAufWiederholungWirksam true true true = .ja ∧ verzichtAufWiederholungWirksam false true true = .nein ∧
    verzichtAufWiederholungWirksam true false true = .nein ∧ verzichtAufWiederholungWirksam true true false = .nein ∧
    vortragDerFruehherenErgebnisse true .nichtGeregelt = .besteht ∧ vortragDerFruehherenErgebnisse true .besteht = .ausgeschlossen ∧
    vortragDerFruehherenErgebnisse false .nichtGeregelt = .nichtGeregelt ∧ vortragDerFruehherenErgebnisse true .offen = .offen ∧
    fortgesetzteVerhandlung .besteht = .ausgeschlossen ∧ fortgesetzteVerhandlung .nichtGeregelt = .nichtGeregelt ∧ fortgesetzteVerhandlung .offen = .offen ∧
    neudurchfuehrungWirksam .ja = .besteht ∧ neudurchfuehrungWirksam .nein = .ausgeschlossen ∧ neudurchfuehrungWirksam .offen = .offen ∧
    massgeblicheHauptverhandlung 0 0 = some .besteht ∧ massgeblicheHauptverhandlung 1 0 = some .ausgeschlossen ∧
    massgeblicheHauptverhandlung 1 1 = some .besteht ∧ massgeblicheHauptverhandlung 1 2 = none ∧
    antragFuerZ4Erfuellt true .nurFruehereAntraegeVerlesen = .ausgeschlossen ∧ antragFuerZ4Erfuellt true .keinAntrag = .ausgeschlossen ∧
    antragFuerZ4Erfuellt true .neuGestellt = .nichtGeregelt ∧ antragFuerZ4Erfuellt false .keinAntrag = .nichtGeregelt ∧
    nichtigkeitBeachtlich true .fruehereVerhandlung = .ausgeschlossen ∧ nichtigkeitBeachtlich true .wiederholteVerhandlung = .nichtGeregelt ∧
    nichtigkeitBeachtlich false .fruehereVerhandlung = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.StPO.VertagungHauptverhandlung
