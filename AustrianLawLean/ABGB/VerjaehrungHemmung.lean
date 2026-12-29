import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verjährung: Hemmung, Vergleichsgespräche, gehörige Fortsetzung, Feiertag, Judikatsschuld, Gewährleistung (§§ 903, 933, 1478, 1495, 1496, 1497 ABGB; §§ 10, 28 VGG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026 (Art 5 EuFrÜb und Rechtsprechung dazu: 13. Dezember 2026), CC BY 4.0. ABGB § 903 (`NOR12018627`), § 933
(`NOR40237220`), § 1478 (`NOR12019224`), § 1495 (`NOR40193085`), § 1496 (`NOR12019243`), § 1497
(`NOR12019245`); VGG § 10 (`NOR40279639`), § 28 (`NOR40237889`), § 29 (`NOR40279642`). Eine Abfrage von §§ 903, 933, 1495 mit `--datum 2029-01-01`
liefert dieselben Dokumentnummern; eine angekündigte Änderung gibt es im RIS nicht. Fristlauf, Anerkenntnis
und Klage stehen in `ABGB.Verjaehrung`, Schadenersatz in `ABGB.VerjaehrungSchadenersatz`.

Zitate:
* **§ 903 ABGB:** „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang dieses
  Tages erworben. Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten
  erst mit dem Ablauf des letzten Tages der Frist ein. Fällt der für die Abgabe einer Erklärung oder für
  eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“
* **§ 933 Abs 1 ABGB:** „Der Übergeber leistet Gewähr für jeden Mangel, der bei Übergabe der Sache vorliegt
  und innerhalb von zwei Jahren, bei einer unbeweglichen Sache innerhalb von drei Jahren nach diesem
  Zeitpunkt hervorkommt.“ **Abs 3:** „Die Rechte des Übernehmers aus der Gewährleistung sowie die Ansprüche
  aus einer Preisminderung oder Vertragsauflösung verjähren drei Monate nach Ablauf der Gewährleistungsfrist.
  Im Fall von Rechtsmängeln tritt die Verjährung zwei Jahre, bei einer unbeweglichen Sache drei Jahre nach dem
  Zeitpunkt ein, zu dem der Mangel dem Übernehmer bekannt wird. Wenn der Übernehmer dem Übergeber den Mangel
  innerhalb der Verjährungsfrist anzeigt, kann er den Mangel zeitlich unbeschränkt durch Einrede gegen die
  Entgeltforderung des Übergebers geltend machen.“ **Abs 4:** „Die Parteien können eine Verkürzung oder
  Verlängerung der in Abs. 1 bis 3 vorgesehenen Fristen vereinbaren.“
* **§ 10 Abs 1 VGG:** „Der Unternehmer leistet Gewähr für jeden Mangel, der bei Übergabe der Ware vorliegt und
  innerhalb von zwei Jahren nach diesem Zeitpunkt hervorkommt.“ **Abs 2a:** „Kommt es nach § 12 Abs. 2 zu einer
  Verbesserung, um den mangelfreien Zustand der Ware herzustellen, so verlängert sich die Gewährleistungsfrist
  einmal um ein Jahr.“ **§ 29 Abs 4 VGG** (BGBl I Nr 60/2026): § 10 Abs 2a „[…] treten mit 1. Oktober 2026 in
  Kraft und sind auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“ **§ 28 Abs 1
  VGG:** „Die Rechte des Verbrauchers aus der Gewährleistung sowie die Ansprüche aus einer Preisminderung oder
  Vertragsauflösung verjähren drei Monate nach Ablauf der jeweiligen Gewährleistungsfrist.“
* **§ 1478 ABGB:** „Zur eigentlichen Verjährung aber ist der bloße Nichtgebrauch eines Rechtes, das an sich
  schon hätte ausgeübt werden können, durch dreyßig Jahre hinlänglich.“
* **§ 1495 ABGB:** „Auch zwischen Ehegatten oder eingetragenen Partnern sowie zwischen gesetzlichen Vertretern
  (§ 1034) und den von ihnen Vertretenen kann, solange die Ehe, die eingetragene Partnerschaft oder das
  Vertretungsverhältnis andauert, die Ersitzung oder Verjährung weder anfangen noch fortgesetzt werden. Das
  gilt nicht für die Ansprüche eines Ehegatten oder eines eingetragenen Partners auf Abgeltung der Mitwirkung
  im Erwerb des anderen Teils, doch wird die Verjährung so lange gehemmt, als zwischen den Ehegatten oder
  eingetragenen Partnern ein gerichtliches Verfahren zur Entscheidung über einen Anspruch auf Abgeltung
  anhängig ist und gehörig fortgesetzt wird.“
* **§ 1496 ABGB:** „Durch Abwesenheit in Civil- oder Kriegsdiensten, oder durch gänzlichen Stillstand der
  Rechtspflege, z. B. in Pest- oder Kriegszeiten, wird nicht nur der Anfang, sondern so lange dieses Hinderniß
  dauert, auch die Fortsetzung der Ersitzung oder Verjährung gehemmet.“
* **§ 1497 ABGB:** „[…] oder wenn er von dem Berechtigten belangt, und die Klage gehörig fortgesetzt wird.
  Wird aber die Klage durch einen rechtskräftigen Spruch für unstatthaft erklärt; so ist die Verjährung für
  ununterbrochen zu halten.“

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu ABGB § 903, § 933, § 1478, § 1495, § 1496, § 1497 und
§ 1494; die Entscheidungstexte wurden im RIS selbst gelesen.
* **§ 903 Satz 3 für Verjährungsfristen:** Entscheidungstext **OGH 4 Ob 546/92, 10. November 1992**: »[…] nach
  nunmehr ständiger Rechtsprechung des Obersten Gerichtshofes […] § 903 Satz 3 ABGB auf alle
  materiellrechtlichen Fristen des Privatrechts, also auch die Verjährungsfristen, Anwendung findet.« In
  derselben Entscheidung (Verzicht auf die Verjährungseinrede bis Samstag, 30. Juni 1990): »[…] sind auch
  konkludente gegenteilige Parteiendispositionen möglich […]«. **RS0017550**: »Die Bestimmung des § 903 letzter
  Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 […])«.
  **RS0017546** trägt als Rechtssatztext noch die frühere Ansicht (»§ 903 Satz 3 ABGB gilt nur für
  rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.«),
  die Beisätze (T1, T3) und die Entscheidungsliste („Ausdrücklich gegenteilig“, „Gegenteilig“ ab
  7 Ob 206/66, 7. Dezember 1966) zeigen die spätere Gegenmeinung. **RS0017537**: § 903 Satz 3 bezieht sich »gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art)«. **RS0017532**: »Die vereinbarte Befristung unterliegt einer Auslegung dahin, ob mit ihr die dispositive Regel des § 903,
  letzter Satz, ABGB abbedungen wurde oder nicht.«
* **Samstag und Karfreitag, Hemmungsgesetz:** Das Bundesgesetz BGBl Nr 37/1961 („Hemmung des Fristenlaufes durch Samstage und
  den Karfreitag“, § 1 Abs 1: „Soweit auf Grund bundesgesetzlicher Vorschriften der Ablauf einer Frist durch
  einen Sonntag oder einen gesetzlichen Feiertag gehemmt wird, tritt diese Hemmung auch dann ein, wenn das
  Ende der Frist auf einen Samstag oder den Karfreitag fällt.“) wurde nach der RIS-Fassung des § 1 „aufgehoben
  durch BGBl. I Nr. 100/2011“ (Artikel 8 Abs 1 Z 2, Außerkrafttreten „mit Ablauf des 31. Dezember 2011“).
  § 903 Satz 3 ABGB lautet am 31. Dezember 2011 und heute gleich und nennt den Samstag nicht. Das ist aber
  nicht die ganze Antwort: **Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen** (BGBl. Nr. 254/1983,
  `NOR12010626`) verlängert eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist, die auf einen „Samstag, Sonntag,
  gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird“ endet, auf den nächstfolgenden Werktag,
  und Art 1 Abs 1 erfasst Fristen des „Zivil-, Handels- und Verwaltungsrechts“, auch Fristen „durch Gesetz“. Der OGH wendet das
  Übereinkommen im Zivilrecht »unmittelbar« an (5 Ob 147/98y zu Art 3 und 4 bei einer dreijährigen materiellrechtlichen Frist; RS0060996
  zu Art 5 im Grundbuchsverfahren). Auf **Verjährungsfristen des ABGB** wendet der OGH das Fristende nach § 903 Satz 3 und Art 5 an: RS0017550
  (der Rechtssatz nennt Verjährungsfristen ausdrücklich), 1 Ob 55/13i (Verjährung, Ende an einem Sonntag; Art 5 neben § 903); 7 Ob 157/07z betraf die Befristung einer einstweiligen Verfügung (§ 382b Abs 4 EO, Ende an einem Sonntag), sagt aber im Grundsatz für alle materiell-rechtlichen Fristen des Privatrechts, dass ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag verlängert wird (der Samstag steht in der Wiedergabe von Art 5; entschieden ist ein Sonntag); der Zugang
  einer Erklärung am verschobenen Tag genügt (RS0122645). Wortlaut der Entscheidungen und die gegenläufigen Rechtssätze (RS0017546) in `Grundlagen.Fristende`
  (Rechtsprechung, gelesen 18. Dezember 2026; für ein Samstag-Ende nach 2012 fand sich keine OGH-Entscheidung). Das Modell wendet den Wortlaut von Art 1 und Art 5 an (Näheres und die gelesenen Entscheidungen in
  `Grundlagen.Fristende`): Die Voreinstellung des Zivilrechts ist `Fristende.Regel.zivilrecht` = `art5`, das Ende auf einem Samstag
  rückt auf den Montag (`endeZivil`, `samstag_wortlaut_und_art5`). Die frühere Aussage dieses Moduls, ein Samstag verschiebe nichts,
  weil das Hemmungsgesetz aufgehoben sei, ist damit überholt; sie galt nur für den bloßen Wortlaut des § 903 Satz 3 (`endeMitFeiertag`).
  RS0017537 und RS0038007 stützen sich für den Samstag auf das aufgehobene BGBl Nr 37/1961. Der Karfreitag ist von Österreich
  zu Art 5 notifiziert worden, seit BGBl. I Nr. 22/2019 aber kein Feiertag nach dem ARG; ob die Notifikation noch gilt, ist offen
  (Wertung `karfreitagNotifiziert`).
* **Vergleichsverhandlungen, Ablaufhemmung:** **RS0034518** (seit 2 Ob 31/75): »Im Falle von
  Vergleichsverhandlungen über die Abwicklung von Schadenersatzansprüchen handelt es sich um einen von der
  Rechtsprechung herausgebildeten besonderen Fall einer Ablaufshemmung (§§ 7, 863, 914, 1494 ff ABGB).«
  **RS0034501**: »Werden Vergleichsverhandlungen bis zum Ablauf der Verjährungszeit weitergeführt, dann kann dies,
  wenn das Gegenteil nicht klar zum Ausdruck gebracht wird, nur bedeuten, dass der Verpflichtete von seinem
  Recht, im zukünftigen Prozess Verjährung einzuwenden, keinen Gebrauch machen wolle. […]« **RS0034472**: Wer »von Anfang an die Forderungen des Gläubigers ab[lehnt]«, führt keine die Verjährung hemmenden
  Vergleichsverhandlungen. Die Rechtsprechung ist also eine Linie: keine Fortlaufshemmung (RS0034636, nächster
  Punkt), aber eine Ablaufhemmung, wenn die Verhandlungen bis zum Fristende geführt wurden und die Klage in
  angemessener Frist nach dem Abbruch folgt (RS0034942).
* **Keine Fortlaufshemmung:** **RS0034636** (Normen § 1494, § 1497 IV B): »Die Dauer der Vergleichsverhandlungen ist nicht, wie bei der Hemmung der Verjährung, in die Verjährungsfrist eingerechnet.« Entscheidungstext **OGH 4 Ob 124/14k, 21. Oktober 2014** (`ECLI:AT:OGH0002:2014:0040OB00124.14K.1021.000`): »[…] die Dauer der
  Vergleichsverhandlungen nicht, wie bei der Hemmung der Verjährung, in die Verjährungsfrist eingerechnet wird
  (RIS-Justiz RS0034636 ).« Beisatz in **OGH 3 Ob 222/12m, 23. Jänner 2013** (`ECLI:AT:OGH0002:2013:0030OB00222.12M.0123.000`): »Vergleichsverhandlungen haben
  keineswegs die Unterbrechung der Verjährung zur Folge, ja nicht einmal eine Fortlaufshemmung der
  Verjährungsfrist während ihrer Dauer«. **RS0034942** (Entscheidung **OGH 2 Ob 375/64, 29. April 1965**, zuletzt **7 Ob 219/04p, 22. Dezember 2004**): »Werden in einem Schadensfall (Verkehrsunfall)
  Vergleichsverhandlungen zwischen dem Legalzessionar des Geschädigten und dem Haftpflichtversicherer des
  Schädigers geführt und wird die Schadenersatzklage innerhalb angemessener Frist nach Abbruch der
  Verhandlung eingebracht, dann kann bezüglich aller Ansprüche des Geschädigten der Einwand der Verjährung
  nicht wirksam erhoben werden.« Beisätze dazu: „Klagseinbringung achtzehn Monate nach Ablehnungsschreiben
  ist auch bei einem ausländischem Kläger nicht mehr fristgerecht.“ (2 Ob 27/84, 18. Dezember 1984); „Klage
  fünf Monate nach Scheitern der Vergleichsverhandlungen ist nicht mehr binnen angemessener Frist.“
  (2 Ob 664/86, 26. Mai 1987). RS0034518 und RS0034942 nennen Schadenersatzansprüche und den Verkehrsunfall; die Übertragung
  auf andere Ansprüche ist **Analogie**. Was „angemessen“ ist, ist Wertung: im Modell der Parameter `angemessen`.
* **Hemmung nach § 1495:** **RS0117534**: »§ 1495 ABGB normiert eine Fortlaufshemmung. Sie hindert also Beginn und Lauf der Verjährung. Vor der Scheidung der Ehe kann die Verjährung gar nicht beginnen.« Entscheidungstext **OGH 10 Ob 59/11s, 30. August 2011** (`ECLI:AT:OGH0002:2011:0100OB00059.11S.0830.000`): »Die Hemmung endet daher erst mit
  (rechtskräftiger) Auflösung der Ehe, also zB durch Scheidung (§ 46 EheG), nicht aber schon mit der
  Einbringung der Scheidungsklage oder, selbst wenn die Ehegatten seit Jahren getrennt leben, mit Auflösung
  der häuslichen Gemeinschaft«. **RS0127198** nennt die gegenteilige Entscheidung 8 ObA 250/95 (**RS0102959**: Begrenzung auf sechs Jahre bei Aufhebung der häuslichen Gemeinschaft) „vereinzelt geblieben“; das Modell
  folgt dem Wortlaut („solange die Ehe […] andauert“) und der herrschenden Rechtsprechung, keine Spannung.
  **RS0034679**: »Für die Dauer der Ehe gilt zwischen den Ehegatten diese Hemmungsvorschrift
  uneingeschränkt.«
* **Hemmung nach § 1496:** **RS0034405**: Wird die Fälligkeit »durch eine zwischen Gläubiger und Schuldner
  vereinbarte Stundung oder durch ein Moratorium […] hinausgeschoben, so tritt nach der herrschenden Lehre
  in analoger Anwendung der Bestimmungen des § 1496 ABGB auch eine Hemmung der Verjährung ein« (Analogie,
  Lehre); **RS0017597**: »Eine ‚reine‘ Stundung, welche die Fälligkeit unberührt lässt, aber ihre Geltendmachung
  hinausschiebt, hemmt den Lauf der Verjährungsfrist.« **RS0034671**: »Keine Hemmung der Verjährung durch
  Aufenthalt des Schuldners im Ausland.« **RS0034447**: § 1496 betrifft nicht Fälle, in denen das voll
  funktionsfähige Gericht zuständig ist, der Gesetzgeber aber eine andere Behörde bestimmt hat.
* **Gehörige Fortsetzung (§ 1497):** **RS0034849**: »Eine gehörige Fortsetzung ist nicht anzunehmen, wenn der
  Kläger eine ungewöhnliche Untätigkeit an den Tag legt und damit zum Ausdruck bringt, dass ihm an der
  Erreichung seines Prozesszieles nichts gelegen ist.« **RS0034805**: »[…] ist es Aufgabe des Klägers,
  beachtliche Gründe für die Untätigkeit und für die Nichtaufnahme und Nichtfortsetzung des Verfahrens
  vorzubringen und erforderlichenfalls zu beweisen.« **RS0034648**: »Es kommt nicht nur auf die Dauer der
  Untätigkeit, sondern auch darauf an, ob der Kläger triftige Gründe für sein Zögern in der Fortsetzung des
  Prozesses ins Treffen führen kann.« **RS0034867**: »Der Kläger kann sich zur Rechtfertigung seiner Untätigkeit nur auf solche Gründe berufen, die im Verhältnis zwischen den Prozessparteien liegen.« Entscheidungstext **OGH 4 Ob 124/14k, 21. Oktober 2014** (`ECLI:AT:OGH0002:2014:0040OB00124.14K.1021.000`): »Erst wenn der Kläger nach dem endgültigen Scheitern von Vergleichsverhandlungen nicht innerhalb angemessener Frist den Fortsetzungsantrag stellt, kann es zur Beseitigung der Unterbrechungswirkung der an sich rechtzeitig eingebrachten, aber dann nicht gehörig fortgesetzten Klage kommen«; (`ECLI:AT:OGH0002:2014:0040OB00124.14K.1021.000`) »[…] die gehörige Fortsetzung der Klage eine Voraussetzung für die
  durch die Einbringung der Klage grundsätzlich bewirkte Unterbrechung der Verjährung ist«. **RS0034525**: »Die Abweisung einer negativen Feststellungsklage des Schuldners unterbricht nicht den Lauf der
  Verjährungsfrist.« Ob die Untätigkeit „ungewöhnlich“ war und ob die Gründe „triftig“ sind, ist Wertung: im
  Modell die `Wertung`en `ungewoehnlicheUntaetigkeit` und `grundTriftig` (seit AP 209c, früher `Bool`, Voreinstellung `false`);
  ob der Kläger Gründe vorgebracht und bewiesen hat (RS0034805), ist dagegen eine Tatsache des Verfahrens
  (`grundVorgebrachtUndBewiesen`, ein Pflichtfeld).
* **Judikatsschuld:** **RS0085090**: »Durch jede rechtskräftige Exekutionsbewilligung wird die Verjährung
  unterbrochen. Sie beginnt mit dem letzten Exekutionsschritt beziehungsweise mit der Beendigung der
  Exekution neu zu laufen.« Entscheidungstext **OGH 3 Ob 107/95, 11. Oktober 1995**: „Der dreijährigen Verjährung des § 1480 ABGB unterliegen auch die im Urteil für die Zukunft zugesprochenen Zinsen […]. Die Verjährung der Judikatsschuld wird durch Exekutionsführung unterbrochen“. Dass die Judikatsschuld selbst in dreißig Jahren verjährt, steht in den gelesenen Gründen dieser Entscheidung nicht ausdrücklich; das Erstgericht hatte, so die Darstellung der Entscheidung (ihr Text liegt nicht im Zwischenspeicher, die Wendung ist daher nicht als Wortlaut geprüft), ‚die 30-jährige Verjährungsfrist‘ für die im Urteil für die Vergangenheit zugesprochenen
  Zinsen angenommen und der OGH die Revision nicht für berechtigt erklärt. Das Modell setzt für die
  Judikatsschuld die dreißig Jahre des § 1478 an (**Anwendung**). Für den Beginn ab Rechtskraft spricht
  OGH 2 Ob 116/16x (dort zum Feststellungsurteil, Randzahl 2.1: dreißig Jahre ab Rechtskraft); RS0034474 nennt
  für das Feststellungsurteil dagegen die Zustellung als Beginn (Abweichung innerhalb der Rechtsprechung, vom
  Modell nicht abgebildet).
* **Gewährleistungsfrist als Verjährungsfrist:** **RS0133946** (Entscheidungstext **OGH 4 Ob 27/22g,
  29. März 2022**): »Seit dem GewRÄG – wie auch durch die Überschrift vor § 933 ABGB klargestellt ist –
  handelt es sich bei den Gewährleistungsfristen um Verjährungsfristen. Nach der geltenden Rechtslage kann
  jedenfalls keinem Zweifel unterliegen, dass die Beweislast für das Vorliegen der Verjährung begründenden
  Umstände den Übergeber trifft.« **RS0018790**: »Die Vorschrift über die Unterbrechung der Verjährung
  (§ 1497 ABGB) ist auf die Gewährleistungsfristen analog anwendbar (Erfordernis der gehörigen Fortsetzung der
  Klage).« (Analogie, aus der Zeit vor dem GewRÄG; Wortlaut des Rechtssatzes.)

## Spannungen

### § 903 Satz 3 ABGB gilt auch für Verjährungsfristen, obwohl er nur Erklärungen und Leistungen nennt
**Art:** Analogie

**Wortlaut:** § 903 Satz 3 ABGB „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (`NOR12018627`)

**Rechtsprechung:** RS0017550: „Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 […])“; OGH 4 Ob 546/92, 10. November 1992 (dort nebenbei, tragend ist ein auf einen Samstag terminierter Verjährungsverzicht): „[…] § 903 Satz 3 ABGB auf alle materiellrechtlichen Fristen des Privatrechts, also auch die Verjährungsfristen, Anwendung findet.“ (RS0017546 trägt noch den überholten Text, siehe Rechtsprechung)

**Modell:** Das Modell folgt der Rechtsprechung (`endeMitFeiertag`: § 903 Satz 3 nach seinem Wortlaut, Sonntag und anerkannter Feiertag). Der Satz `feiertag_rettet_klage` zeigt: Endet die Frist an einem Sonntag, ist die Klage am folgenden Montag nach der Rechtsprechung rechtzeitig, nach dem Wortlaut allein (`Verjaehrung.ende`) verspätet. Für den Samstag und die Voreinstellung des Zivilrechts siehe die nächste Spannung (`endeZivil`).

### Ein Fristende am Samstag: § 903 Satz 3 ABGB nennt ihn nicht, Art 5 EuFrÜb verschiebt
**Art:** Unionsrecht

**Wortlaut:** § 903 Satz 3 ABGB nennt „einen Sonntag oder anerkannten Feiertag“ (`NOR12018627`). Art 5 EuFrÜb: „Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“ (`NOR12010626`)

**Rechtsprechung:** Das Hemmungsgesetz BGBl Nr 37/1961 ist seit 31. 12. 2011 aufgehoben. OGH 5 Ob 147/98y: Das Übereinkommen gilt im Zivilrecht »unmittelbar, unter Verdrängung entgegenstehender oder regelungsgleicher Vorschriften des innerstaatlichen Rechts« (zu Art 3 und 4); OGH 3 Ob 40/99z und 6 Ob 138/18i lassen die Verdrängung „offen“, 6 Ob 138/18i rechnet Art 5 daneben. Zur Verjährungsfrist des ABGB: 1 Ob 55/13i (Sonntag, Art 5 neben § 903); 7 Ob 157/07z betraf die Befristung einer einstweiligen Verfügung (Sonntag), nennt aber im Grundsatz auch den Samstag; RS0017550; Näheres in `Grundlagen.Fristende`. Im Grundbuchsverfahren wendet RS0060996 Art 5 an.

**Modell:** Die Voreinstellung des Zivilrechts ist Art 5 (Anwendung des Wortlauts, `Grundlagen.Fristende`): `endeZivil` verschiebt ein Ende auf einem Samstag auf den Montag; `endeMitFeiertag` bleibt die Rechnung nach dem bloßen Wortlaut des § 903 Satz 3 (`samstag_wortlaut_und_art5`). Ein Ende am Karfreitag ist wegen der offenen Notifikation `offen` (`Ende.offen`).

### Vergleichsverhandlungen: Das Gesetz kennt keine Hemmung, die Rechtsprechung nimmt eine Ablaufhemmung an
**Art:** Ergänzung

**Wortlaut:** § 1497 ABGB „Die Ersitzung sowohl, als die Verjährung wird unterbrochen, wenn derjenige, welcher sich auf dieselbe berufen will, vor dem Verlaufe der Verjährungszeit entweder ausdrücklich oder stillschweigend das Recht des Andern anerkannt hat; oder wenn er von dem Berechtigten belangt, und die Klage gehörig fortgesetzt wird.“ (`NOR12019245`); eine Hemmung durch Verhandlungen kennt das Gesetz nicht (§§ 1494 bis 1496).

**Rechtsprechung:** OGH RS0034518: „[…] ein[…] von der Rechtsprechung herausgebildeten besonderen Fall einer Ablaufshemmung“; RS0034501: Werden die Verhandlungen „bis zum Ablauf der Verjährungszeit weitergeführt“, will der Verpflichtete von der Verjährungseinrede „keinen Gebrauch machen“; RS0034942: „[…] wird die Schadenersatzklage innerhalb angemessener Frist nach Abbruch der Verhandlung eingebracht, dann kann bezüglich aller Ansprüche des Geschädigten der Einwand der Verjährung nicht wirksam erhoben werden.“ (RS0034636, die Verhandlungsdauer werde nicht in die Frist eingerechnet, ist dazu kein Gegensatz: es verneint nur die Fortlaufshemmung.)

**Modell:** Die Frist läuft während der Verhandlungen weiter (`ende` ändert sich nicht, `vergleich_aendert_ende_nicht`); nach Fristende ist eine Klage innerhalb angemessener Frist nach Abbruch von Verhandlungen, die bis zum Fristende geführt wurden (`verhandlungen`), nicht an der Verjährung zu messen (`KlageFolge.verjaehrtEinredeUnwirksam`, `vergleich_einrede_unwirksam`). Ob man das als Ablaufhemmung (nicht verjährt) oder als Unwirksamkeit der Einrede (verjährt) ausdrückt, ist für die Rechtsfolge gleich: die Klage ist nicht abzuweisen.

## Befunde

* **Hemmung kürzt nie (`hemmung_nie_verkuerzt`):** Liegen alle Hemmungszeiträume nach dem Fristbeginn, endet die
  Frist wegen der Hemmung nie früher als ohne sie. Eine Hemmung, die schon vor dem Fristbeginn läuft (Ehe),
  verschiebt den Beginn auf ihr Ende (`ehe_beispiel`).
* **Feiertag verschiebt, aber nie nach vorn (`endeMitFeiertag_nie_frueher`, `feiertag_rettet_klage`):** Fällt das
  Fristende auf einen Sonntag oder anerkannten Feiertag, endet die Frist am nächsten Werktag. Ein Samstag verschiebt nach dem
  bloßen Wortlaut des § 903 Satz 3 nichts (`endeMitFeiertag`), nach Art 5 EuFrÜb, der Voreinstellung des Zivilrechts, auf den Montag
  (`endeZivil`, `samstag_wortlaut_und_art5`). Was nach dem Wortlaut rechtzeitig ist, ist es auch nach Art 5
  (`rsp_impliziert_zivil`); der Karfreitag macht das Ende `offen` (`endeZivil_karfreitag`).
* **Vergleichsgespräche hemmen den Fristlauf nicht (`vergleich_aendert_ende_nicht`, `vergleich_einrede_unwirksam`):**
  Das Fristende ist von den Verhandlungen unabhängig; nach Fristende hilft nur die Klage in angemessener Frist
  nach dem Abbruch von Verhandlungen, die bis zum Fristende geführt wurden (Ablaufhemmung der Rechtsprechung,
  RS0034518, RS0034501).
* **Gehörige Fortsetzung (`triftiger_grund_rettet_klage`, `gehoerig_offen_beispiele`):** Eine rechtzeitige Klage unterbricht nur,
  wenn keine ungewöhnliche Untätigkeit vorliegt oder triftige Gründe vorgebracht und bewiesen sind. Das Ergebnis ist eine
  `Wertung` (`gehoerigW`): Ob die Untätigkeit ungewöhnlich war und ob die Gründe triftig sind, sind Rechtsfragen (Voreinstellung
  `offen`), ob Gründe vorgebracht und bewiesen sind, eine Tatsache. Was feststeht, schlägt das Offene: Hat der Kläger keine
  Gründe bewiesen, entscheidet allein die Untätigkeit; steht ein triftiger Grund fest oder keine ungewöhnliche Untätigkeit,
  ist die Fortsetzung gehörig, auch wenn die andere Wertung offen ist.
* **Judikatsschuld (`exekution_rechtzeitig`, `exekution_nach_ablauf`):** Ein Exekutionsschritt vor dem
  Fristende lässt die Frist neu beginnen, einer danach nicht; im Urteil zugesprochene Zinsen für die Zukunft
  bleiben bei drei Jahren.
* **Gewährleistung und Verjährung (`gewaehrleistung_beispiele`, `vgg_frist_wie_abgb`):** Beim Kauf beweglicher
  Sachen zwischen Privaten endet die Verjährung der Gewährleistungsrechte nach § 933 Abs 3 drei Monate nach
  dem Ablauf der zweijährigen Frist, die Einrede bleibt bei rechtzeitiger Anzeige unbeschränkt
  (`einrede_nur_bei_anzeige`). Die Frist des VGG (zwei Jahre ab Übergabe, einmal ein Jahr mehr nach
  Verbesserung) beginnt und endet gleich wie die Gewährleistungsfrist des § 933 Abs 1 für bewegliche Sachen.

**Annahmen:** (1) Die Hemmungszeiträume (`Hemmung`) sind nach Beginn geordnet und überschneiden sich nicht.
(2) Eine Hemmung nach dem Fristbeginn verlängert das Ende um die gehemmten Tage; ob der Rest in Tagen oder
nach Kalender gerechnet wird, regelt das Gesetz nicht und ist nicht geprüft. Eine Hemmung, die über den
Beginn hinaus andauert, verschiebt den Beginn auf ihr Ende. (3) Feiertage kommen aus
dem Kalender von `AVG.Fristen`; Karfreitag und der 24. Dezember sind dort keine Feiertage im Sinn des § 903 und
werden von `endeMitFeiertag` nicht verschoben (Parameter `keineFeiertage`); `endeZivil` verschiebt unter Art 5 den Karfreitag
nach der Wertung der Notifikation (offen, wenn nicht entschieden), den 24. Dezember nicht. (4) Daten ab dem Jahr 2000.

## Nicht modelliert

* Ob das Hindernis nach § 1496 vorliegt, Moratorium und Stundung im Einzelnen (nur als Hemmungsgrund),
  Hemmung nach § 1495 Satz 2 (Abgeltung der Mitwirkung im Erwerb) nur als Grund, nicht Anspruchsprüfung.
* Prozessfristen (§ 125 ZPO, § 89 GOG), Postlauf und Einlangen der Klage, abweichende Vereinbarung nach § 903 Satz 3
  (Parameter wäre der Kalender). Der Samstag ist über `endeZivil` modelliert, nicht in den Rechnungen nach dem bloßen Wortlaut
  (`endeMitFeiertag`, `rechtzeitigRsp`).
* Viehmängel (§ 933 Abs 2), Verkürzung und Verlängerung nach Abs 4, Verjährung der Rechte nach § 933a, Rechtsmangel
  nur als Frist, VGG: Rechtsmängel (§ 28 Abs 2) und Einrede nach Anzeige (§ 28 Abs 3) nicht modelliert; ob § 933
  Abs 3 neben dem VGG gilt, ist nicht geprüft (für den Verbrauchervertrag über Waren gilt § 28 VGG).
* Verjährung und Beweislast (RS0133946), Mehrere Schuldner, Verzicht auf die Einrede (siehe `ABGB.Verjaehrung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 903, 933, 1478, 1495, 1496, 1497 ABGB, §§ 10, 28 VGG, OGH RS0017550, RS0034518, RS0034636, RS0034942, RS0085090, RS0133946 (§ 1497: ungewöhnliche Untätigkeit und triftiger Grund als Wertung, bewiesener Grund als Tatsache) | `feiertag_rettet_klage`, `hemmung_nie_verkuerzt`, `vergleich_einrede_unwirksam`, `exekution_nach_ablauf`, `vgg_frist_wie_abgb`, `gehoerigW_wie_bisher`, `gehoerigW_monoton`, `gehoerigW_exakt`, `gehoerig_offen_beispiele`

namespace AustrianLawLean.ABGB.VerjaehrungHemmung

open AustrianLawLean.AVG.Fristen

/-! ## Hemmung (§§ 1495, 1496) -/

/-- Gründe der Hemmung, die dieses Modul kennt. -/
inductive Hemmungsgrund where
  /-- § 1495 Satz 1: Ehe oder eingetragene Partnerschaft besteht (Fortlaufshemmung, RS0117534). -/
  | ehe
  /-- § 1495 Satz 1: Vertretungsverhältnis zwischen gesetzlichem Vertreter und Vertretenem. -/
  | vertretung
  /-- § 1495 Satz 2: anhängiges, gehörig fortgesetztes Verfahren über die Abgeltung der Mitwirkung im Erwerb. -/
  | abgeltungsverfahren
  /-- § 1496: gänzlicher Stillstand der Rechtspflege oder Abwesenheit in Civil- oder Kriegsdiensten. -/
  | stillstandRechtspflege
  /-- Stundung (RS0017597) und Moratorium (RS0034405, Analogie zu § 1496). -/
  | stundung
  /-- § 18 AStG: Beschwerde bei einer zuständigen Stelle der alternativen Streitbeilegung (gerechnet in `AStG.Verjaehrungshemmung`). -/
  | alternativeStreitbeilegung
  deriving DecidableEq, Repr

/-- Ein Hemmungszeitraum: vom Tag `von` bis zum Tag `bis` (beide eingeschlossen). -/
structure Hemmung where
  /-- Grund der Hemmung. -/
  grund : Hemmungsgrund
  /-- Erster Tag der Hemmung. -/
  von : Tag
  /-- Letzter Tag der Hemmung (bei der Ehe: der Tag der Rechtskraft der Scheidung). -/
  bis : Tag
  deriving DecidableEq, Repr

/-- Tatsächlicher Fristbeginn: Dauert eine Hemmung über den Beginn hinaus an (`von ≤ Beginn < bis`), kann die
    Verjährung nicht „anfangen“ (§ 1495, § 1496 „nicht nur der Anfang“): Sie beginnt an dem Tag, an dem die
    Hemmung endet. -/
def anfang (beginn : Datum) (hs : List Hemmung) : Datum :=
  hs.foldl (fun b h => if h.von ≤ b.toTag && b.toTag < h.bis then Datum.ofTag h.bis else b) beginn

/-- Ende einer Frist von `n` Jahren mit Hemmungen: Nach dem tatsächlichen Beginn (`anfang`) wird das nach § 902
    Abs 2 gerechnete Ende um die Tage jeder Hemmung verschoben, die in die laufende Frist fällt. -/
def hemmungsEnde (n : Nat) (beginn : Datum) (hs : List Hemmung) : Tag :=
  hs.foldl (fun e h => if (anfang beginn hs).toTag < h.von && h.von ≤ e then e + (h.bis + 1 - h.von) else e)
    (Verjaehrung.endeNach n (anfang beginn hs))

/-! ## Vergleichsverhandlungen (keine Hemmung) und Klage -/

/-- Wirkung einer Klage nach Fristende, mit Vergleichsverhandlungen. -/
inductive KlageFolge where
  /-- Die Klage ist spätestens am Endtag erhoben: nicht verjährt. -/
  | rechtzeitig
  /-- Verjährt, der Verjährungseinwand greift durch. -/
  | verjaehrtEinwandGreift
  /-- Die Verjährungseinrede ist nach Vergleichsverhandlungen bis zum Fristende und Klage in angemessener Frist
      nach dem Abbruch nicht wirksam (Ablaufhemmung der Rechtsprechung, RS0034518, RS0034942; für
      Schadenersatz und den Verkehrsunfall, sonst Analogie). -/
  | verjaehrtEinredeUnwirksam
  deriving DecidableEq, Repr

/-- Wirkung der Klage am Tag `klage`: Das Fristende `ende` ist von Verhandlungen unabhängig (RS0034636, keine
    Fortlaufshemmung); nur nach Fristende wirkt die Klage in angemessener Frist nach dem Abbruch von
    Vergleichsverhandlungen, die bis zum Fristende geführt wurden (`verhandlungen`, RS0034501), als
    Ablaufhemmung (`angemessen`: Wertung). Dass die Verhandlungen bis zum Fristende liefen, ist Eingabe. -/
def klageFolge (ende klage : Tag) (verhandlungen angemessen : Bool) : KlageFolge :=
  if klage ≤ ende then .rechtzeitig
  else if verhandlungen && angemessen then .verjaehrtEinredeUnwirksam
  else .verjaehrtEinwandGreift

/-- Verlauf eines Prozesses für § 1497: ob die Klage „gehörig fortgesetzt“ wird, ist Wertung (RS0034849,
    RS0034805). Seit AP 209c trennt die Struktur die Rechtsfragen (`Wertung`) von der Tatsache, ob Gründe bewiesen sind. -/
structure Prozess where
  /-- Der Kläger hat eine ungewöhnliche Untätigkeit an den Tag gelegt (Wertung des Gerichts, RS0034849; Voreinstellung `offen`,
      nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`). -/
  ungewoehnlicheUntaetigkeit : Grundlagen.Wertung.Wertung := .offen
  /-- Der Kläger hat Gründe für das Zögern vorgebracht und bewiesen (Tatsache des Verfahrens, RS0034805: Aufgabe des Klägers;
      Pflichtfeld; früher Teil von triftigerGrundBewiesen (Bool, Voreinstellung false)). -/
  grundVorgebrachtUndBewiesen : Bool
  /-- Die vorgebrachten und bewiesenen Gründe sind triftig (Wertung, RS0034648: „triftige Gründe“, RS0034867: nur Gründe im
      Verhältnis zwischen den Prozessparteien; Voreinstellung `offen`; früher Teil von triftigerGrundBewiesen). -/
  grundTriftig : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- „Gehörig fortgesetzt“ (§ 1497), als `Wertung`: keine ungewöhnliche Untätigkeit (Kleene-Verneinung) oder ein triftiger
    Grund, der vorgebracht und bewiesen ist (Kleene-„und“ aus der Tatsache und der Wertung). Fehlt der Beweis, ist der zweite
    Zweig `nein`, auch bei offener Triftigkeit; dann entscheidet allein die Untätigkeit. Steht ein Zweig fest, ist das Ergebnis
    `ja`, auch wenn der andere offen ist. -/
def Prozess.gehoerigW (p : Prozess) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder (Grundlagen.Wertung.Wertung.nicht p.ungewoehnlicheUntaetigkeit)
    (Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool p.grundVorgebrachtUndBewiesen) p.grundTriftig)

/-! ## § 903 Satz 3: Sonntag und Feiertag -/

/-- Sonntag oder anerkannter Feiertag im Sinn des § 903 Satz 3 nach seinem Wortlaut: Tag 6 der Woche oder ein Tag der
    Feiertagsliste des Kalenders, der nicht zu den `keineFeiertage` zählt (Karfreitag, 24. Dezember). Der Samstag zählt hier
    nicht (Art 5 EuFrÜb: `endeZivil`). -/
def feiertag (k : Kalender) (t : Tag) : Bool :=
  wtNr t == 6 || (k.freieTage.contains t && !k.keineFeiertage.contains t)

/-- Nächster Tag ab `t`, der weder Sonntag noch anerkannter Feiertag ist (höchstens `n` Schritte). -/
def naechsterWerktag (k : Kalender) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if feiertag k t then naechsterWerktag k n (t + 1) else t

/-- Letzter Tag der Frist nach der Rechtsprechung zu § 903 Satz 3 (nur Sonntag und anerkannter Feiertag): das Ende nach
    § 902 Abs 2, verschoben auf den nächstfolgenden Werktag (auch für Verjährungsfristen, RS0017550). Ein Ende am Samstag bleibt
    hier, anders als unter Art 5 EuFrÜb (`endeZivil`, Voreinstellung des Zivilrechts). -/
def endeMitFeiertag (k : Kalender) (t : Tag) : Tag := naechsterWerktag k 14 t

/-- Klage rechtzeitig nach dem bloßen Wortlaut (ohne Verschiebung). -/
def rechtzeitigWortlaut (ende klage : Tag) : Bool := decide (klage ≤ ende)

/-- Klage rechtzeitig nach der Rechtsprechung zu § 903 Satz 3 (mit Verschiebung nur für Sonntag und Feiertag). -/
def rechtzeitigRsp (k : Kalender) (ende klage : Tag) : Bool := decide (klage ≤ endeMitFeiertag k ende)

/-- **Letzter Tag der Frist nach der Voreinstellung des Zivilrechts** (Art 5 EuFrÜb, `Fristende.Regel.zivilrecht`): das Ende nach
    § 902 Abs 2, verschoben auf den nächstfolgenden Werktag, wenn es auf einen Samstag, Sonntag, Feiertag oder einen notifizierten
    Tag fällt. Das Ergebnis ist `Ende.offen`, wenn es davon abhängt, ob der Karfreitag noch notifiziert ist (offene Wertung). -/
def endeZivil (k : Grundlagen.Fristende.Fristkalender) (t : Tag) : Grundlagen.Fristende.Ende := Grundlagen.Fristende.Regel.zivilrecht.ende k t

/-- Klage rechtzeitig nach der Voreinstellung des Zivilrechts: `ja`, `nein` oder `offen` (Karfreitag). -/
def rechtzeitigZivil (k : Grundlagen.Fristende.Fristkalender) (ende klage : Tag) : Grundlagen.Wertung.Wertung :=
  (endeZivil k ende).rechtzeitig klage

/-! ## Judikatsschuld (§ 1478, § 1480; RS0085090) -/

/-- Forderung aus einem rechtskräftigen Urteil. -/
inductive Titelforderung where
  /-- Die im Urteil festgestellte Forderung samt den Zinsen für die Vergangenheit: Judikatsschuld, dreißig Jahre
      (Anwendung von § 1478). -/
  | judikatsschuld
  /-- Im Urteil für die Zukunft zugesprochene Zinsen: weiter drei Jahre nach § 1480 (OGH 3 Ob 107/95). -/
  | zinsenFuerDieZukunft
  deriving DecidableEq, Repr

/-- Länge der Frist in Jahren. -/
def Titelforderung.jahre : Titelforderung → Nat
  | .judikatsschuld => Verjaehrung.Frist.dreissig.jahre
  | .zinsenFuerDieZukunft => Verjaehrung.Frist.rueckstaendig.jahre

/-- Fristende nach den Exekutionsschritten (Tage der letzten Schritte bewilligter Exekutionen, in zeitlicher
    Reihenfolge): Ein Schritt bis zum Fristende lässt die Frist neu beginnen (RS0085090), einer danach ändert
    nichts. -/
def judikatEnde (f : Titelforderung) (rechtskraft : Datum) (schritte : List Datum) : Tag :=
  schritte.foldl (fun e a => if a.toTag ≤ e then Verjaehrung.endeNach f.jahre a else e)
    (Verjaehrung.endeNach f.jahre rechtskraft)

/-! ## Gewährleistung als Verjährung (§ 933 ABGB, § 10 VGG) -/

/-- Art der Sache für § 933 Abs 1. -/
inductive Sache where
  /-- Bewegliche Sache: zwei Jahre. -/
  | beweglich
  /-- Unbewegliche Sache: drei Jahre. -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- Dauer der Gewährleistungsfrist in Jahren, § 933 Abs 1. -/
def Sache.jahre : Sache → Nat
  | .beweglich => 2
  | .unbeweglich => 3

/-- Ende der Gewährleistungsfrist nach § 933 Abs 1 (bei Sachmängeln ab Übergabe).
    * @key 10001622/p933/abs1/satz1 -/
def gewaehrleistungEnde (s : Sache) (uebergabe : Datum) : Tag := Verjaehrung.endeNach s.jahre uebergabe

/-- Ende der Verjährung der Gewährleistungsrechte nach § 933 Abs 3 Satz 1: drei Monate nach Ablauf der
    Gewährleistungsfrist (Monatsrechnung nach § 902 Abs 2).
    * @key 10001622/p933/abs3/satz1 -/
def verjaehrungEnde (s : Sache) (uebergabe : Datum) : Tag :=
  (plusMonate (plusJahre uebergabe s.jahre) 3).toTag

/-- Rechtsmangel, § 933 Abs 3 Satz 2: Verjährung zwei (unbeweglich: drei) Jahre nach Kenntnis des Mangels. -/
def rechtsmangelVerjaehrungEnde (s : Sache) (kenntnis : Datum) : Tag := Verjaehrung.endeNach s.jahre kenntnis

/-- § 933 Abs 3 Satz 3: Bei Anzeige des Mangels innerhalb der Verjährungsfrist bleibt die Einrede gegen die
    Entgeltforderung unbeschränkt möglich. -/
def einredeMoeglich (angezeigtInnerhalbVerjaehrungsfrist : Bool) : Bool := angezeigtInnerhalbVerjaehrungsfrist

/-- § 29 Abs 4 VGG: § 10 Abs 2a gilt nur für Verträge, die nach dem 30. September 2026 geschlossen werden. -/
def abs2aAnwendbar (vertragsschluss : Datum) : Bool := decide (tagNr 2026 10 1 ≤ vertragsschluss.toTag)

/-- § 10 Abs 1 und 2a VGG: Ende der Gewährleistungsfrist beim Verbrauchervertrag über eine Ware: zwei Jahre ab
    Übergabe; nach einer Verbesserung (§ 12 Abs 2) einmal ein Jahr mehr, aber nur bei Vertragsschluss ab
    1. Oktober 2026 (`abs2aAnwendbar`, § 29 Abs 4 VGG). -/
def vggEnde (vertragsschluss uebergabe : Datum) (verbessert : Bool) : Tag :=
  Verjaehrung.endeNach (if verbessert && abs2aAnwendbar vertragsschluss then 3 else 2) uebergabe

/-- § 28 Abs 1 VGG: Verjährung der Rechte des Verbrauchers aus der Gewährleistung drei Monate nach Ablauf der
    Gewährleistungsfrist (Monatsrechnung nach § 902 Abs 2). Rechtsmängel (Abs 2) und die Einrede nach Anzeige
    (Abs 3) sind nicht modelliert. -/
def vggVerjaehrungEnde (vertragsschluss uebergabe : Datum) (verbessert : Bool) : Tag :=
  (plusMonate (plusJahre uebergabe (if verbessert && abs2aAnwendbar vertragsschluss then 3 else 2)) 3).toTag

/-! ## Sätze -/

theorem verlaengere_nie_frueher (e von bis : Tag) (b : Tag) :
    e ≤ (if b < von && von ≤ e then e + (bis + 1 - von) else e) := by
  by_cases h1 : b < von <;> by_cases h2 : von ≤ e <;> simp [h1, h2] <;> try omega

theorem foldl_nie_frueher (hs : List Hemmung) (b : Tag) :
    ∀ e : Tag, e ≤ hs.foldl (fun e h => if b < h.von && h.von ≤ e then e + (h.bis + 1 - h.von) else e) e := by
  induction hs with
  | nil => intro e; exact Nat.le_refl _
  | cons h t ih =>
    intro e
    simp only [List.foldl]
    exact Nat.le_trans (verlaengere_nie_frueher e h.von h.bis b) (ih _)

theorem anfang_unveraendert (beginn : Datum) (hs : List Hemmung)
    (h : ∀ x ∈ hs, beginn.toTag < x.von) : hs.foldl
      (fun b h => if h.von ≤ b.toTag && b.toTag < h.bis then Datum.ofTag h.bis else b) beginn = beginn := by
  induction hs with
  | nil => rfl
  | cons x t ih =>
    have hx := h x (List.mem_cons_self ..)
    have : ¬ x.von ≤ beginn.toTag := Nat.not_le.mpr hx
    simp only [List.foldl, this]
    exact ih (fun y hy => h y (List.mem_cons_of_mem _ hy))

/-- Befund (§§ 1495, 1496): Liegen alle Hemmungszeiträume nach dem Fristbeginn, endet die Frist mit Hemmung nie
    früher als ohne sie. -/
theorem hemmung_nie_verkuerzt (n : Nat) (beginn : Datum) (hs : List Hemmung)
    (h : ∀ x ∈ hs, beginn.toTag < x.von) :
    Verjaehrung.endeNach n beginn ≤ hemmungsEnde n beginn hs := by
  have ha : anfang beginn hs = beginn := anfang_unveraendert beginn hs h
  unfold hemmungsEnde
  rw [ha]
  exact foldl_nie_frueher hs beginn.toTag _

/-- Befund (RS0034636): Das Ergebnis einer Klage hängt von Vergleichsverhandlungen nur ab, wenn die Frist schon
    abgelaufen ist; ob sie rechtzeitig ist, nicht. -/
theorem vergleich_aendert_ende_nicht (ende klage : Tag) (v v' a a' : Bool) :
    klageFolge ende klage v a = .rechtzeitig ↔ klageFolge ende klage v' a' = .rechtzeitig := by
  by_cases h : klage ≤ ende
  · simp [klageFolge, h]
  · cases v <;> cases a <;> cases v' <;> cases a' <;> simp [klageFolge, h]

/-- Befund (RS0034942): Die Unwirksamkeit der Einrede gibt es nur nach Fristende, mit Verhandlungen und
    angemessener Klagefrist. -/
theorem vergleich_einrede_unwirksam (ende klage : Tag) (v a : Bool)
    (h : klageFolge ende klage v a = .verjaehrtEinredeUnwirksam) :
    ende < klage ∧ v = true ∧ a = true := by
  unfold klageFolge at h
  split at h
  · simp at h
  · rename_i hn
    split at h
    · rename_i hv
      simp only [Bool.and_eq_true] at hv
      exact ⟨Nat.lt_of_not_le hn, hv.1, hv.2⟩
    · simp at h

/-- Befund (§ 1497, RS0034849): Ein bewiesener triftiger Grund macht eine Untätigkeit unschädlich: Sind die Gründe
    vorgebracht und bewiesen und triftig, ist die Fortsetzung gehörig, auch wenn die Untätigkeit offen ist. -/
theorem triftiger_grund_rettet_klage (p : Prozess) (h : p.grundVorgebrachtUndBewiesen = true)
    (ht : p.grundTriftig = .ja) : p.gehoerigW = .ja := by
  simp [Prozess.gehoerigW, h, ht, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
  cases p.ungewoehnlicheUntaetigkeit <;> rfl

/-- Befund (§ 1497): Ohne ungewöhnliche Untätigkeit ist die Fortsetzung gehörig. -/
theorem ohne_untaetigkeit_gehoerig (p : Prozess) (h : p.ungewoehnlicheUntaetigkeit = .nein) :
    p.gehoerigW = .ja := by
  simp [Prozess.gehoerigW, h, Grundlagen.Wertung.Wertung.nicht, Grundlagen.Wertung.Wertung.oder]

theorem naechsterWerktag_nie_frueher (k : Kalender) : ∀ (n t : Tag), t ≤ naechsterWerktag k n t := by
  intro n
  induction n with
  | zero => intro t; exact Nat.le_refl _
  | succ n ih =>
    intro t
    simp only [naechsterWerktag]
    split
    · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
    · exact Nat.le_refl _

/-- Befund (§ 903 Satz 3): Die Verschiebung auf den nächsten Werktag macht die Frist nie kürzer. -/
theorem endeMitFeiertag_nie_frueher (k : Kalender) (t : Tag) : t ≤ endeMitFeiertag k t :=
  naechsterWerktag_nie_frueher k 14 t

/-- Befund (§ 903 Satz 3): Ist das Ende weder Sonntag noch Feiertag, bleibt es. -/
theorem werktag_bleibt (k : Kalender) (t : Tag) (h : feiertag k t = false) :
    endeMitFeiertag k t = t := by
  simp [endeMitFeiertag, naechsterWerktag, h]

/-- Befund (Spannung zu § 903 Satz 3): Rechtzeitig nach dem Wortlaut allein heißt rechtzeitig nach der
    Rechtsprechung, aber nicht umgekehrt. -/
theorem wortlaut_impliziert_rsp (k : Kalender) (ende klage : Tag) (h : rechtzeitigWortlaut ende klage = true) :
    rechtzeitigRsp k ende klage = true := by
  simp only [rechtzeitigWortlaut, rechtzeitigRsp, decide_eq_true_eq] at *
  exact Nat.le_trans h (endeMitFeiertag_nie_frueher k ende)

/-- Befund (§ 1497, RS0085090): Ein Exekutionsschritt bis zum Fristende lässt die Frist neu beginnen. -/
theorem exekution_rechtzeitig (f : Titelforderung) (rk a : Datum) (h : a.toTag ≤ Verjaehrung.endeNach f.jahre rk) :
    judikatEnde f rk [a] = Verjaehrung.endeNach f.jahre a := by
  simp [judikatEnde, h]

/-- Befund (RS0085090): Ein Exekutionsschritt nach dem Fristende ändert nichts. -/
theorem exekution_nach_ablauf (f : Titelforderung) (rk a : Datum) (h : Verjaehrung.endeNach f.jahre rk < a.toTag) :
    judikatEnde f rk [a] = Verjaehrung.endeNach f.jahre rk := by
  have : ¬ a.toTag ≤ Verjaehrung.endeNach f.jahre rk := Nat.not_le.mpr h
  simp [judikatEnde, this]

/-- Befund (§ 933 Abs 3 Satz 3): Die zeitlich unbeschränkte Einrede gibt es nur bei Anzeige innerhalb der
    Verjährungsfrist. -/
theorem einrede_nur_bei_anzeige (b : Bool) (h : einredeMoeglich b = true) : b = true := h

/-- Befund (§ 933 Abs 1 mit § 10 Abs 1 VGG): Die zweijährige Frist des VGG beginnt und endet wie die Frist des
    § 933 Abs 1 für bewegliche Sachen; bei Vertragsschluss ab 1. Oktober 2026 verlängert eine Verbesserung sie
    auf drei Jahre, die Frist für unbewegliche Sachen im ABGB; bei früherem Vertragsschluss nicht. -/
theorem vgg_frist_wie_abgb (v d : Datum) :
    vggEnde v d false = gewaehrleistungEnde .beweglich d ∧
    (abs2aAnwendbar v = true → vggEnde v d true = gewaehrleistungEnde .unbeweglich d) ∧
    (abs2aAnwendbar v = false → vggEnde v d true = gewaehrleistungEnde .beweglich d) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [vggEnde, gewaehrleistungEnde, Sache.jahre]
  · intro h; simp [vggEnde, gewaehrleistungEnde, Sache.jahre, h]
  · intro h; simp [vggEnde, gewaehrleistungEnde, Sache.jahre, h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel zu § 1495: Die Ehefrau hat am 1. März 2020 einen Anspruch gegen den Mann (Frist drei Jahre). Die Ehe
    endet mit Rechtskraft der Scheidung am 31. März 2022. Die Verjährung beginnt erst an diesem Tag und endet am
    31. März 2025; ohne Ehe wäre sie am 1. März 2023 abgelaufen. Eine Stundung vom 1. Mai 2020 bis 31. Juli 2020
    in einer Frist ohne Ehe verlängert das Ende um 92 Tage. -/
theorem ehe_beispiel :
    hemmungsEnde 3 ⟨2020, 3, 1⟩ [⟨.ehe, tagNr 2019 6 1, tagNr 2022 3 31⟩] = tagNr 2025 3 31 ∧
    Verjaehrung.endeNach 3 ⟨2020, 3, 1⟩ = tagNr 2023 3 1 ∧
    hemmungsEnde 3 ⟨2020, 3, 1⟩ [⟨.stundung, tagNr 2020 5 1, tagNr 2020 7 31⟩] = tagNr 2023 3 1 + 92 ∧
    hemmungsEnde 3 ⟨2020, 3, 1⟩ [] = tagNr 2023 3 1 ∧
    hemmungsEnde 3 ⟨2020, 3, 1⟩ [⟨.stillstandRechtspflege, tagNr 2024 1 1, tagNr 2024 2 1⟩] = tagNr 2023 3 1 := by
  decide

/-- Beispiele zu Vergleichsverhandlungen: Frist am 6. Dezember 2026 zu Ende. Klage am Endtag: rechtzeitig. Klage am
    20. Dezember nach Verhandlungen, die erst am 5. Dezember scheiterten (angemessen): verjährt, aber Einrede nicht
    wirksam. Dieselbe Klage ohne Verhandlungen, oder mit Verhandlungen und nicht angemessener Frist (fünf Monate
    später): Einwand greift durch. -/
theorem vergleich_beispiele :
    klageFolge (tagNr 2026 12 6) (tagNr 2026 12 6) true true = .rechtzeitig ∧
    klageFolge (tagNr 2026 12 6) (tagNr 2026 12 20) true true = .verjaehrtEinredeUnwirksam ∧
    klageFolge (tagNr 2026 12 6) (tagNr 2026 12 20) false true = .verjaehrtEinwandGreift ∧
    klageFolge (tagNr 2026 12 6) (tagNr 2027 5 20) true false = .verjaehrtEinwandGreift := by
  decide

/-- Beispiele zur gehörigen Fortsetzung (alle Wertungen entschieden): Ungewöhnliche Untätigkeit ohne bewiesenen Grund ist nicht
    gehörig, mit bewiesenem triftigem Grund oder ohne Untätigkeit schon; ein bewiesener, aber nicht triftiger Grund hilft nicht. -/
theorem gehoerig_beispiele :
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := false } : Prozess).gehoerigW = .nein ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := true, grundTriftig := .ja } : Prozess).gehoerigW
      = .ja ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := true, grundTriftig := .nein } : Prozess).gehoerigW
      = .nein ∧
    ({ ungewoehnlicheUntaetigkeit := .nein, grundVorgebrachtUndBewiesen := false } : Prozess).gehoerigW = .ja := by
  decide

/-- Beispiele zu § 903 Satz 3: Das Fristende am Sonntag, 6. Dezember 2026, geht auf Montag, den 7. Dezember. Nach
    dem Wortlaut allein ist die Klage am Montag verspätet, nach der Rechtsprechung rechtzeitig. Am Samstag, dem
    5. Dezember, verschiebt sich nach dem bloßen Wortlaut des § 903 Satz 3 nichts (unter Art 5 geht es auf den Montag, siehe
    `samstag_wortlaut_und_art5`); der Feiertag 8. Dezember geht auf den 9.; Sonntag 26. Dezember 2027 (zugleich
    Feiertag) auf den Montag; der Karfreitag 2026 (3. April) verschiebt nach dem Wortlaut nichts (keine Feiertagseigenschaft; unter Art 5
    ist das Ende offen, `endeZivil_karfreitag`). -/
theorem feiertag_rettet_klage :
    rechtzeitigWortlaut (tagNr 2026 12 6) (tagNr 2026 12 7) = false ∧
    rechtzeitigRsp kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 7) = true ∧
    rechtzeitigRsp kalender2026 (tagNr 2026 12 6) (tagNr 2026 12 8) = false ∧
    endeMitFeiertag kalender2026 (tagNr 2026 12 5) = tagNr 2026 12 5 ∧
    endeMitFeiertag kalender2026 (tagNr 2026 12 8) = tagNr 2026 12 9 ∧
    endeMitFeiertag kalender2026 (tagNr 2027 12 26) = tagNr 2027 12 27 ∧
    endeMitFeiertag kalender2026 (tagNr 2026 4 3) = tagNr 2026 4 3 := by
  decide

/-- **Samstag, Wortlaut gegen Art 5 (Gegenbeispiele auf beiden Seiten):** Nach dem bloßen Wortlaut des § 903 Satz 3 (`feiertag`,
    `endeMitFeiertag`) ist der Samstag, 5. 12. 2026, ein Werktag und das Ende bleibt; der Sonntag verschiebt. Unter der Voreinstellung
    des Zivilrechts (Art 5, `endeZivil`) rückt das Ende vom Samstag und vom Sonntag auf den Montag, 7. 12.; eine Klage am Montag ist
    dann rechtzeitig (`rechtzeitigZivil`), am Dienstag nicht. Nach dem Wortlaut allein wäre die Klage am Montag verspätet. -/
theorem samstag_wortlaut_und_art5 :
    feiertag kalender2026 (tagNr 2026 12 5) = false ∧ feiertag kalender2026 (tagNr 2026 12 6) = true ∧
    endeMitFeiertag kalender2026 (tagNr 2026 12 5) = tagNr 2026 12 5 ∧
    endeZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 5) = .am (tagNr 2026 12 7) ∧
    endeZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 6) = .am (tagNr 2026 12 7) ∧
    endeZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 4) = .am (tagNr 2026 12 4) ∧
    endeZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 7) = .am (tagNr 2026 12 7) ∧
    rechtzeitigRsp kalender2026 (tagNr 2026 12 5) (tagNr 2026 12 7) = false ∧
    rechtzeitigZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 5) (tagNr 2026 12 7) = .ja ∧
    rechtzeitigZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 12 5) (tagNr 2026 12 8) = .nein := by
  decide

/-- **Karfreitag (Issue #832):** Fällt das Ende auf den Karfreitag 2026 (3. April), ist es bei offener Notifikation `offen` (3. oder
    7. April, `Ende.offen`), bei gegebener der 7., bei nicht gegebener der 3. April; nach dem bloßen Wortlaut des § 903 Satz 3 bleibt es
    am 3. April. Eine Klage am 7. April ist deshalb `offen`, am 3. April `ja`, am 8. April `nein`. -/
theorem endeZivil_karfreitag :
    endeZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 4 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    endeZivil (Grundlagen.Fristende.kalender2026Mit .ja) (tagNr 2026 4 3) = .am (tagNr 2026 4 7) ∧
    endeZivil (Grundlagen.Fristende.kalender2026Mit .nein) (tagNr 2026 4 3) = .am (tagNr 2026 4 3) ∧
    endeMitFeiertag kalender2026 (tagNr 2026 4 3) = tagNr 2026 4 3 ∧
    rechtzeitigZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 4 3) (tagNr 2026 4 3) = .ja ∧
    rechtzeitigZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 4 3) (tagNr 2026 4 7) = .offen ∧
    rechtzeitigZivil Grundlagen.Fristende.kalender2026 (tagNr 2026 4 3) (tagNr 2026 4 8) = .nein := by
  decide

/-- Die Rechnung `endeMitFeiertag` ist die zentrale Regel `abgb903` (Sonntag und anerkannter Feiertag). -/
theorem endeMitFeiertag_ist_abgb903 (k : Kalender) (kf : Bool) (t : Tag) :
    endeMitFeiertag k t = Grundlagen.Fristende.Regel.abgb903.verschiebe { toKalender := k } kf t := by
  have h : ∀ n t : Tag, naechsterWerktag k n t =
      Grundlagen.Fristende.verschiebeP (Grundlagen.Fristende.Regel.abgb903.frei { toKalender := k } kf) n t := by
    intro n
    induction n with
    | zero => intro t; rfl
    | succ n ih =>
      intro t
      simp only [naechsterWerktag, Grundlagen.Fristende.verschiebeP, ih]
      rfl
  exact h 14 t

/-- **Was nach der Rechtsprechung zu § 903 Satz 3 rechtzeitig ist, ist es auch unter Art 5:** `rechtzeitigRsp` (nach der Liste des Kalenders) heißt `rechtzeitigZivil = ja`,
    auch bei offenem Karfreitag. -/
theorem rsp_impliziert_zivil (k : Grundlagen.Fristende.Fristkalender) (ende klage : Tag)
    (h : rechtzeitigRsp k.toKalender ende klage = true) : rechtzeitigZivil k ende klage = .ja := by
  unfold rechtzeitigZivil
  apply Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
  simp only [rechtzeitigRsp, decide_eq_true_eq] at h
  rw [endeMitFeiertag_ist_abgb903 k.toKalender false ende] at h
  have h2 : Grundlagen.Fristende.Regel.abgb903.verschiebe { toKalender := k.toKalender } false ende ≤
      Grundlagen.Fristende.Regel.abgb903.verschiebe k false ende := by
    refine Grundlagen.Fristende.verschiebeP_mono_frei _ _ (fun t ht => ?_) _ ende
    simp only [Grundlagen.Fristende.Regel.frei, Grundlagen.Fristende.anerkannterFeiertag, Bool.or_eq_true,
      Bool.false_or] at ht ⊢
    rcases ht with ht | ht
    · exact Or.inl ht
    · exact Or.inr (Or.inr ht)
  exact Nat.le_trans h (Nat.le_trans h2 (Grundlagen.Fristende.ende_abgb903_le_art5_frueh k false ende))

/-- Das Fristende unter Art 5 liegt nie vor dem rechnerischen Ende. -/
theorem endeZivil_nie_frueher (k : Grundlagen.Fristende.Fristkalender) (t : Tag) : t ≤ (endeZivil k t).frueh :=
  Grundlagen.Fristende.ende_frueh_nie_frueher _ k t

/-- Beispiele zur Judikatsschuld: Rechtskraft am 1. Juni 2020. Ein Exekutionsschritt am 15. Jänner 2023 lässt die
    30 Jahre neu beginnen (Ende 15. Jänner 2053), die Zinsen für die Zukunft die drei Jahre (15. Jänner 2026);
    ein Schritt nach Fristende der Zinsen (1. Juli 2024) belebt sie nicht. -/
theorem judikat_beispiele :
    judikatEnde .judikatsschuld ⟨2020, 6, 1⟩ [⟨2023, 1, 15⟩] = tagNr 2053 1 15 ∧
    judikatEnde .judikatsschuld ⟨2020, 6, 1⟩ [] = tagNr 2050 6 1 ∧
    judikatEnde .zinsenFuerDieZukunft ⟨2020, 6, 1⟩ [⟨2023, 1, 15⟩] = tagNr 2026 1 15 ∧
    judikatEnde .zinsenFuerDieZukunft ⟨2020, 6, 1⟩ [⟨2024, 7, 1⟩] = tagNr 2023 6 1 := by
  decide

/-- Beispiele zu § 933 und VGG: Übergabe am 10. Jänner 2025. Bewegliche Sache: Gewährleistungsfrist bis 10. Jänner
    2027, Verjährung bis 10. April 2027; unbewegliche Sache ein Jahr später (10. Jänner 2028, 10. April 2028);
    Rechtsmangel, bekannt am 1. März 2025: Verjährung am 1. März 2027. VGG: Vertrag vom 5. Jänner 2025:
    Gewährleistungsfrist bis 10. Jänner 2027, Verjährung bis 10. April 2027, auch nach einer Verbesserung (Abs 2a
    gilt nicht); Vertrag vom 1. Oktober 2026 (Übergabe 10. Jänner 2027): nach Verbesserung 10. Jänner
    2030 und Verjährung bis 10. April 2030. -/
theorem gewaehrleistung_beispiele :
    gewaehrleistungEnde .beweglich ⟨2025, 1, 10⟩ = tagNr 2027 1 10 ∧
    verjaehrungEnde .beweglich ⟨2025, 1, 10⟩ = tagNr 2027 4 10 ∧
    gewaehrleistungEnde .unbeweglich ⟨2025, 1, 10⟩ = tagNr 2028 1 10 ∧
    verjaehrungEnde .unbeweglich ⟨2025, 1, 10⟩ = tagNr 2028 4 10 ∧
    rechtsmangelVerjaehrungEnde .beweglich ⟨2025, 3, 1⟩ = tagNr 2027 3 1 ∧
    vggEnde ⟨2025, 1, 5⟩ ⟨2025, 1, 10⟩ false = tagNr 2027 1 10 ∧ vggEnde ⟨2025, 1, 5⟩ ⟨2025, 1, 10⟩ true = tagNr 2027 1 10 ∧
    vggVerjaehrungEnde ⟨2025, 1, 5⟩ ⟨2025, 1, 10⟩ true = tagNr 2027 4 10 ∧
    vggEnde ⟨2026, 10, 1⟩ ⟨2027, 1, 10⟩ true = tagNr 2030 1 10 ∧
    vggVerjaehrungEnde ⟨2026, 10, 1⟩ ⟨2027, 1, 10⟩ true = tagNr 2030 4 10 ∧
    einredeMoeglich true = true ∧ einredeMoeglich false = false := by
  decide

/-! ## Offene Wertungen der gehörigen Fortsetzung: Verhaltenserhalt, Monotonie, Exaktheit (AP 209c) -/

/-- **Satz (Verhalten wie bisher):** Sind die beiden Wertungen entschieden (`ja` oder `nein`), rechnet `gehoerigW` wie die frühere
    Bool-Fassung (`!ungewoehnlicheUntaetigkeit || triftigerGrundBewiesen`, wobei triftigerGrundBewiesen jetzt aus der
    Tatsache `grundVorgebrachtUndBewiesen` und der Wertung `grundTriftig` besteht): keine ungewöhnliche Untätigkeit oder ein
    bewiesener triftiger Grund. -/
theorem gehoerigW_wie_bisher (p : Prozess) (h1 : p.ungewoehnlicheUntaetigkeit ≠ .offen) (h2 : p.grundTriftig ≠ .offen) :
    p.gehoerigW = Grundlagen.Wertung.Wertung.ofBool
      (!decide (p.ungewoehnlicheUntaetigkeit = .ja) || (p.grundVorgebrachtUndBewiesen && decide (p.grundTriftig = .ja))) := by
  unfold Prozess.gehoerigW
  cases hu : p.ungewoehnlicheUntaetigkeit <;> cases ht : p.grundTriftig <;> cases hb : p.grundVorgebrachtUndBewiesen <;>
    simp_all [Grundlagen.Wertung.Wertung.nicht, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und,
      Grundlagen.Wertung.Wertung.ofBool]

/-- Der Prozess als Eingabe: `p'` verfeinert `p`, wenn es sich nur in den beiden Wertungen unterscheidet und diese verfeinert;
    entschieden heißt: keine der beiden ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Prozess :=
  ⟨fun p p' => ∃ u t, p' = { p with ungewoehnlicheUntaetigkeit := u, grundTriftig := t } ∧
      Grundlagen.Wertung.Wertung.Verfeinert p.ungewoehnlicheUntaetigkeit u ∧
      Grundlagen.Wertung.Wertung.Verfeinert p.grundTriftig t,
   fun p => p.ungewoehnlicheUntaetigkeit ≠ .offen ∧ p.grundTriftig ≠ .offen⟩

/-- **Satz (Monotonie, `gehoerigW`, Schnittstelle):** Entscheidet man die Untätigkeit oder die Triftigkeit, verfeinert sich die
    Wertung der gehörigen Fortsetzung (`Monoton.bestimmt_bleibt`: eine entschiedene bleibt gleich). -/
theorem gehoerigW_monoton : Grundlagen.WertungSchnittstelle.Monoton Prozess.gehoerigW := by
  rintro p _ ⟨u, t, rfl, hu, ht⟩
  exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.nicht_mono hu)
    (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) ht)

/-- **Satz (Exaktheit, `gehoerigW`, Schnittstelle):** Ist `gehoerigW` offen, gibt es zwei Verfeinerungen der Wertungen mit
    entschiedenen, verschiedenen Ergebnissen: Die Untätigkeit als `nein` und die Triftigkeit als `ja` ergeben `ja`, die
    Untätigkeit als `ja` und die Triftigkeit als `nein` ergeben `nein`. Jede Wertung kommt im Ausdruck genau einmal vor
    (read-once). -/
theorem gehoerigW_exakt : Grundlagen.WertungSchnittstelle.Exakt Prozess.gehoerigW := by
  intro p ho
  have ho' : p.gehoerigW = .offen := Decidable.of_not_not ho
  let p1 : Prozess := { p with
    ungewoehnlicheUntaetigkeit := Grundlagen.WertungSchnittstelle.entscheideWertung p.ungewoehnlicheUntaetigkeit .nein,
    grundTriftig := Grundlagen.WertungSchnittstelle.entscheideWertung p.grundTriftig .ja }
  let p2 : Prozess := { p with
    ungewoehnlicheUntaetigkeit := Grundlagen.WertungSchnittstelle.entscheideWertung p.ungewoehnlicheUntaetigkeit .ja,
    grundTriftig := Grundlagen.WertungSchnittstelle.entscheideWertung p.grundTriftig .nein }
  have e1 : p1.gehoerigW = .ja := by
    unfold Prozess.gehoerigW at ho' ⊢
    cases hu : p.ungewoehnlicheUntaetigkeit <;> cases ht : p.grundTriftig <;> cases hb : p.grundVorgebrachtUndBewiesen <;>
      simp_all [p1, Grundlagen.WertungSchnittstelle.entscheideWertung, Grundlagen.Wertung.Wertung.nicht,
        Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
  have e2 : p2.gehoerigW = .nein := by
    unfold Prozess.gehoerigW at ho' ⊢
    cases hu : p.ungewoehnlicheUntaetigkeit <;> cases ht : p.grundTriftig <;> cases hb : p.grundVorgebrachtUndBewiesen <;>
      simp_all [p2, Grundlagen.WertungSchnittstelle.entscheideWertung, Grundlagen.Wertung.Wertung.nicht,
        Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
  refine ⟨p1, p2,
    ⟨_, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩,
    ⟨_, _, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _,
      Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩, ?_, ?_, ?_⟩
  · show p1.gehoerigW ≠ .offen
    rw [e1]; decide
  · show p2.gehoerigW ≠ .offen
    rw [e2]; decide
  · show ¬ Grundlagen.Wertung.Wertung.Verfeinert p1.gehoerigW p2.gehoerigW
    rw [e1, e2]; decide

/-- **Satz (Monotonie und Exaktheit, `gehoerigW`, Schnittstelle):** `gehoerigW_monoton` und `gehoerigW_exakt`; damit ist das
    Ergebnis offen genau dann, wenn zwei Verfeinerungen der Wertungen verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem gehoerigW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton Prozess.gehoerigW ∧ Grundlagen.WertungSchnittstelle.Exakt Prozess.gehoerigW :=
  ⟨gehoerigW_monoton, gehoerigW_exakt⟩

/-- **Satz (Vollständigkeit, `gehoerigW`, Schnittstelle):** Sind beide Wertungen (`ungewoehnlicheUntaetigkeit` und
    `grundTriftig`) entschieden, ist `gehoerigW` nicht `offen` (`Grundlagen.WertungSchnittstelle.Exakt.vollstaendig`);
    das bindet zugleich `Entschieden` der Instanz für `Prozess`. -/
theorem gehoerigW_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig Prozess.gehoerigW :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by
      rintro p _ ⟨he1, he2⟩ ⟨u, t, rfl, hu, ht⟩
      have e1 := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hu he1
      have e2 := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ht he2
      rw [← e1, ← e2])
    gehoerigW_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Prozess` (`gehoerigW_vollstaendig`). -/
example :
    let p : Prozess := { ungewoehnlicheUntaetigkeit := .nein, grundVorgebrachtUndBewiesen := false,
                         grundTriftig := .nein }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden p ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden p.gehoerigW := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ ungewoehnlicheUntaetigkeit := .nein, grundVorgebrachtUndBewiesen := false,
         grundTriftig := .nein } : Prozess) := ⟨by decide, by decide⟩
  exact ⟨h, gehoerigW_vollstaendig _ h⟩

/-- **Beispiel (offene Wertungen, AP 209c):** Ist die Untätigkeit oder die Triftigkeit offen (die Voreinstellung), kann die
    Fortsetzung offen sein: Ungewöhnliche Untätigkeit ohne bewiesenen Grund ist nicht gehörig, auch bei offener Triftigkeit (die
    Tatsache schlägt das Offene); mit bewiesenem Grund und offener Triftigkeit bleibt es offen, mit `ja` ist es gehörig, mit
    `nein` nicht. Ist die Untätigkeit offen, der bewiesene Grund aber triftig, ist die Fortsetzung gehörig (das Feststehende
    schlägt das Offene); ohne bewiesenen Grund bleibt sie offen. Ohne ungewöhnliche Untätigkeit ist sie gehörig, was immer
    die Triftigkeit ist. -/
theorem gehoerig_offen_beispiele :
    ({ grundVorgebrachtUndBewiesen := true } : Prozess).ungewoehnlicheUntaetigkeit = .offen ∧
    ({ grundVorgebrachtUndBewiesen := true } : Prozess).grundTriftig = .offen ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := false } : Prozess).gehoerigW = .nein ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := true } : Prozess).gehoerigW = .offen ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := true, grundTriftig := .ja } : Prozess).gehoerigW
      = .ja ∧
    ({ ungewoehnlicheUntaetigkeit := .ja, grundVorgebrachtUndBewiesen := true, grundTriftig := .nein } : Prozess).gehoerigW
      = .nein ∧
    ({ grundVorgebrachtUndBewiesen := true, grundTriftig := .ja } : Prozess).gehoerigW = .ja ∧
    ({ grundVorgebrachtUndBewiesen := false } : Prozess).gehoerigW = .offen ∧
    ({ grundVorgebrachtUndBewiesen := true, grundTriftig := .nein } : Prozess).gehoerigW = .offen ∧
    ({ ungewoehnlicheUntaetigkeit := .nein, grundVorgebrachtUndBewiesen := false } : Prozess).gehoerigW = .ja := by
  decide

end AustrianLawLean.ABGB.VerjaehrungHemmung
