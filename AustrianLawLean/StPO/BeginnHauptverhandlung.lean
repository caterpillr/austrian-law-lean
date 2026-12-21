import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung

/-!
# Beginn der Hauptverhandlung: Aufruf, Beeidigung der Schöffen, Zeugen, Vortrag der Anklage (§§ 239, 240, 240a, 241, 244 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 239 (`NOR40221595`), § 240 (`NOR12030546`), § 240a (`NOR40092968`), § 241 (`NOR40092969`), § 244 (`NOR40092972`).

Das Modul rechnet, **wann die Hauptverhandlung beginnt und wie der Angeklagte erscheint** (§ 239: Aufruf der Sache, ungefesselt, Begleitung einer Wache in Untersuchungshaft, Zuschaltung nach § 174 Abs 1 und § 153 Abs 4, Gegenstände im Saal), **die Befragung des Angeklagten** (§ 240), **die Beeidigung der Schöffen** (§ 240a: einmal je Kalenderjahr, Eid oder Handschlag, Nichtigkeit), **den Aufruf von Zeugen und Sachverständigen** (§ 241) und **den Vortrag der Anklage** (§ 244: alle Anklagepunkte, Bezug auf jeden Angeklagten, Berücksichtigung eines Beschlusses des Oberlandesgerichts, Gegenäußerung des Verteidigers). Die Rechtsprechung (RS0117494, RS0097593, RS0098251, RS0098258) ist an den Funktionen gerechnet.

Zitate:
* **§ 239 StPO:**
  * § 239 Satz 1: „Die Hauptverhandlung beginnt mit dem Aufruf der Sache.“
  * § 239 Satz 2: „Der Angeklagte erscheint ungefesselt, jedoch, wenn er in Untersuchungshaft ist, in Begleitung einer Wache.“
  * § 239 Satz 3: „In den in § 174 Abs. 1 geregelten Fällen kann bei Angeklagten, die in Untersuchungshaft angehalten werden, gemäß § 153 Abs. 4 vorgegangen werden.“
  * § 239 Satz 4: „Die zur Beweisführung etwa erforderlichen Gegenstände, die dem Angeklagten oder den Zeugen zur Anerkennung vorzulegen sind, müssen vor dem Beginn der Verhandlung in den Gerichtssaal gebracht werden.“
* **§ 240 StPO:**
  * § 240: „Der Vorsitzende befragt hierauf den Angeklagten um seinen Vor- und Familiennamen sowie alle früher geführten Namen, Tag und Ort seiner Geburt, seine Staatsangehörigkeit, die Vornamen seiner Eltern, seinen Beruf, seine Anschrift und erforderlichenfalls über andere persönliche Verhältnisse und ermahnt ihn zur Aufmerksamkeit auf die vorzutragende Anklage und auf den Gang der Verhandlung.“
* **§ 240a StPO:**
  * § 240a Abs 1 Satz 1: „Nach der Ermahnung des Angeklagten sind die Schöffen, die in demselben Jahre noch nicht beeidigt worden sind, bei sonstiger Nichtigkeit zu beeidigen.“
  * § 240a Abs 1 Satz 2: „Die Schöffen erheben sich von den Sitzen und der Vorsitzende richtet an sie folgende Anrede: … Sie schwören und geloben vor Gott, die Beweise, die gegen und für den Angeklagten werden vorgebracht werden, mit der gewissenhaftesten Aufmerksamkeit zu prüfen, nichts unerwogen zu lassen, was zum Vorteil oder zum Nachteil des Angeklagten gereichen kann, das Gesetz, dem Sie Geltung verschaffen sollen, treu zu beobachten, vor Ihrem Ausspruch über den Gegenstand der Verhandlung mit niemand, außer mit den Mitgliedern des Schöffengerichts, Rücksprache zu nehmen, der Stimme der Zu- oder Abneigung, der Furcht oder der Schadenfreude kein Gehör zu geben, sondern sich mit Unparteilichkeit und Festigkeit nur nach den für und wider den Angeklagten vorgeführten Beweismitteln und Ihrer darauf gegründeten Überzeugung so zu entscheiden, wie Sie es vor Gott und Ihrem Gewissen verantworten können.“
  * § 240a Abs 2 Satz 1: „Sodann wird jeder Schöffe einzeln vom Vorsitzenden aufgerufen und antwortet: … Ich schwöre, so wahr mir Gott helfe. … Das Religionsbekenntnis der Schöffen macht hiebei keinen Unterschied.“
  * § 240a Abs 2 Satz 2: „Nur solche, die keinem Religionsbekenntnis angehören oder deren Bekenntnis die Eidesleistung untersagt, werden durch Handschlag verpflichtet.“
  * § 240a Abs 3: „Die Beeidigung gilt für die Dauer des Kalenderjahres; sie ist im Verhandlungsprotokoll und fortlaufend in einem besonderen Buche zu beurkunden.“
* **§ 241 StPO:**
  * § 241 Abs 1 Satz 1: „Hierauf werden die Zeugen und Sachverständigen aufgerufen, soweit sie nicht erst für einen späteren Zeitpunkt vorgeladen worden sind; der Vorsitzende teilt ihnen mit, wo sie sich bis zu ihrer Vernehmung aufhalten können und zu welchem Zeitpunkt sie sich für die Vernehmung bereitzuhalten haben.“
  * § 241 Abs 1 Satz 2: „Der Vorsitzende hat die nach den Umständen erforderlichen Vorkehrungen zu veranlassen, um Verabredungen und Besprechungen der Zeugen zu verhindern.“
  * § 241 Abs 2: „Bei den Sachverständigen kann der Vorsitzende in allen Fällen, in denen er es für die Erforschung der Wahrheit zweckdienlich findet, verfügen, daß sie sowohl während der Vernehmung des Angeklagten als auch der Zeugen im Sitzungssaale bleiben.“
* **§ 244 StPO:**
  * § 244 Abs 1 Satz 1: „Nachdem die Zeugen abgetreten sind, erteilt der Vorsitzende dem Ankläger das Wort zum Vortrag der Anklage.“
  * § 244 Abs 1 Satz 2: „Im Vortrag sind alle Anklagepunkte anzuführen und so weit zu begründen, wie dies zum Verständnis der Anklage erforderlich erscheint.“
  * § 244 Abs 1 Satz 3: „Bei mehreren Angeklagten ist hiebei auf jeden einzelnen von ihnen Bezug zu nehmen.“
  * § 244 Abs 1 Satz 4: „Falls ein Beschluss des Oberlandesgerichts vorliegt, nach dem ein Anklagepunkt zu entfallen hat, ist auch dieser zu berücksichtigen.“
  * § 244 Abs 2: „Nach dem Vortrag der Anklage hat sich der Vorsitzende zu vergewissern, daß der Angeklagte von Gegenstand und Umfang der Anklage ausreichend in Kenntnis gesetzt ist.“
  * § 244 Abs 3: „Der Verteidiger hat das Recht, auf den Vortrag der Anklage mit einer Gegenäußerung zu erwidern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 239: 8 Treffer, alle gelesen; § 240: 1; § 240a: 7 (alle gelesen); § 241: 3 (alle gelesen); § 244: 15 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 5 Treffer zu § 244, VwGH und VfGH.

* **OGH RS0134930** (`ECLI:AT:OGH0002:2024:RS0134930`, 15Os70/24v (15Os71/24s); 21Ds5/25k; 24Ds5/26h; 2026-10-05; zu § 239): »Die Möglichkeit der Vernehmung des Angeklagten in der Hauptverhandlung durch „Zuschaltung“ mittels technischer Einrichtungen zur Wort‑ und Bildübertragung (§ 153 Abs 4 StPO; „Videokonferenz“) sieht die Strafprozessordnung gemäß § 239 dritter Satz StPO nur in den in § 174 Abs 1 StPO geregelten Fällen (der Anhaltung des Angeklagten in Untersuchungshaft während einer Pandemie oder, wenn es zur Verhütung und Bekämpfung anzeigepflichtiger Krankheiten nach dem Epidemiegesetz 1950, BGBl 1959/186, nach Maßgabe einer Verordnung der Bundesministerin für Justiz notwendig erscheint) vor.«
  Gerechnet in `videoUebertragungDesAngeklagten` (notwendige Bedingung: die Zuschaltung ‚nur in den in § 174 Abs 1 geregelten Fällen‘).
* **OGH RS0098237** (`ECLI:AT:OGH0002:1972:RS0098237`, 10Os62/72; 11Os110/24x; 2025-01-21; zu § 239): »Die Anordnung des Gerichtes, wonach einem gemeingefährlichen Angeklagten nur für die Dauer seiner Vernehmung in der Hauptverhandlung, nicht aber für die übrige Dauer der Hauptverhandlung die Fesseln abgenommen werden, ist zwar ein Verstoß gegen den § 239 StPO, macht aber das Urteil nicht nichtig.«
  Gerechnet in `erscheinenUngefesselt` (die Fesselung verstößt gegen § 239) und in `nichtigkeitWegenFesselung` (aber ohne Nichtigkeit).
* **OGH RS0117494** (`ECLI:AT:OGH0002:2003:RS0117494`, 11Os168/02 (11Os169/02); 2003-03-18; zu § 239): »§ 181 Abs 6 StPO knüpft nur an den formalen Akt des Beginns der Hauptverhandlung an, also an den in Anwesenheit des erkennenden Schöffensenates und der Parteien (einschließlich der Verteidiger) erfolgten Aufruf der Sache durch den Schriftführer (§ 239 StPO). Hier: Dass die Hauptverhandlung vordergründig nur anberaumt wurde, um über einen erwarteten Ablehnungsantrag zu entscheiden, dessen Stellung das Gericht zudem nicht erzwingen kann, ist daher ebenso unerheblich wie die Dauer derselben. Das Argument, eine Hauptverhandlung, die nicht dazu diene, den Schöffensenat mit den Aufgaben und Amtsverrichtungen der §§ 232 ff StPO zu befassen, sei keine Hauptverhandlung iSd § 181 Abs 6 StPO, ist schon deshalb verfehlt, weil die Entscheidung über in der Hauptverhandlung gestellte Ablehnungsanträge zu diesen Aufgaben zählt (§ 238 StPO).«
  Gerechnet in `hauptverhandlungBegonnen` (der Beginn knüpft nur an den formalen Akt des Aufrufs durch den Schriftführer in Anwesenheit des erkennenden Gerichts und der Parteien an; Zweck und Dauer der Verhandlung sind unerheblich).
* **OGH RS0096951** (`ECLI:AT:OGH0002:1991:RS0096951`, 12Os126/91; 1991-11-07; zu § 239): »Gemäß § 239 StPO, welche Bestimmung auch im Einzelrichterverfahren gilt (§ 488 StPO), beginnt die Hauptverhandlung schon mit dem Aufruf der Sache durch den Schriftführer, sodaß im Gegensatz zum bezirksgerichtlichen Verfahren, wo die Hauptverhandlung erst mit dem Vortrag der Anklage beginnt (§ 457 StPO), im Gerichtshofverfahren der vermutete Rücktritt des Privatanklägers von der Anklage (§ 46 Abs 3 StPO) zum Freispruch nach § 259 Z 2 StPO führt.«
  Gerechnet in `hauptverhandlungBegonnen` (Beginn mit dem Aufruf der Sache im Gerichtshofverfahren; die Aussagen zum bezirksgerichtlichen Verfahren, zum Rücktritt des Privatanklägers und zum Freispruch sind nicht übernommen, siehe ‚Gelesen und nicht übernommen‘).
* **OGH RS0097593** (`ECLI:AT:OGH0002:1982:RS0097593`, 9Os117/82; 1982-12-21; zu § 239): »Nach dem Gesetz (§§ 201, 239 StPO) hat der Angeklagte Anspruch auf Vorlage der Beweismittel selbst, bei Urkunden also deren Originale, zum Zwecke ihrer Anerkennung auch in bezug auf Echtheit. Es sind jedoch Fallgestaltungen denkbar, in denen das Gericht seiner Pflicht zur Beweismittelvorlage schon durch die Vorlegung von Abschriften oder Ablichtungen in einer die Verteidigung des Angeklagten sichernden Weise entspricht.«
  Gerechnet in `vorlageEntspricht` (der Rechtssatz stammt von 1982 und nennt § 201 in früherer Zählung; die Vorlage heute: §§ 239 Satz 4 und 253).
* **OGH RS0098238** (`ECLI:AT:OGH0002:1976:RS0098238`, 9Os36/76; 1976-04-28; zu § 239): »Urteilsverkündung und Rechtsmittelerklärungen der Parteien gehören zur Hauptverhandlung.«
  Gerechnet in `gehoertZurHauptverhandlung`.
* **OGH RS0098251** (`ECLI:AT:OGH0002:1987:RS0098251`, 9Os5/87; 14Os147/87; 14Os60/94 (14Os61/94); 11Os119/95 (11Os120/95); 14Os132/02; 12Os140/06i; 11Os104/04; 11Os51/11a; 12Os53/11b; 15Ns7/19a; 11Os79/22k; 15Os58/26g; 2026-06-11; zu § 240a): »Wegen Verletzung der Vorschrift des § 240 a StPO liegt der Nichtigkeitsgrund des § 281 Abs 1 Z 3 StPO nur vor, wenn zur Hauptverhandlung Schöffen herangezogen werden, die weder bei Beginn derselben noch sonst vorher im Lauf des Kalenderjahres beeidet worden sind. Die Unterlassung der Beurkundung (§ 240 a Abs 3 StPO) einer Beeidigung steht ebensowenig unter Nichtigkeitssanktion wie ein bloß mangelhafter Hinweis auf eine solche in einem früheren Verfahren.«
  Gerechnet in `nichtigkeitWegenSchoeffenbeeidigung` (notwendige Bedingung: ‚nur‘, wenn Schöffen herangezogen werden, die im Lauf des Kalenderjahres nicht beeidet worden sind; die Beurkundung kommt in der Funktion nicht vor, weil ihre Unterlassung keine Nichtigkeit begründet).
* **OGH RS0098258** (`ECLI:AT:OGH0002:1969:RS0098258`, 12Os97/69; 12Os171/86; 14Os110/16g; 15Os106/25i; 2025-10-15; zu § 240a): »Verletzung der Vorschrift des § 240 a StPO, wenn ein Schöffe nicht vereidigt oder dahin beeinflußt wird, daß er seine Stimme nicht auf Grund der in der Verhandlung dargebotenen Beweismittel und seiner darauf gegründeten Überzeugung abgibt; nicht aber allein schon dadurch, daß er entgegen seinem Eid mit jemandem Außenstehenden über die Sache sprach.«
  Gerechnet in `verletzungDes240a`.
* **OGH RS0098262** (`ECLI:AT:OGH0002:1993:RS0098262`, 13Os142/93; 13Os71/15p; 11Os62/26s; 2026-06-30; zu § 240a): »Die Frage der Beeidigung eines Laienrichters ist für die gehörige Besetzung des Gerichtshofes ohne Relevanz, sofern nur der Betreffende in der aktuellen Dienstliste aufscheint und damit zur Ausübung dieses Amtes befugt ist.«
  Gerechnet in `besetzungswidrigWegenFehlenderBeeidigung`.
* **OGH RS0098270** (`ECLI:AT:OGH0002:1966:RS0098270`, 12Os149/66; 13Os77/82; 13Os156/85; 9Os132/85; 13Os160/86; 13Os70/87; 13Os64/87; 14Os58/91; 14Os102/94 (14Os103/94); 14Os116/96; 14Os107/97; 15Os145/02; 15Os63/03; 11Os112/04-11; 12Os111/04; 11Os37/05h; 11Os108/07b; 11Os23/06a; 14Os159/08a (14Os160/08y); 11Os20/10s; 13Os62/10g; 11Os51/11a; 15Os150/11i; 14Os79/12t; 15Os1/13f; 15Os170/13h; 13Os55/13g (13Os56/13d); 15Os52/14g (15Os53/14d); 14Os98/19x; 13Os87/20y; 12Os62/21s; 12Os51/22z; 11Os79/22k; 2022-09-27; zu § 240a): »Unterbleiben der Beeidigung der Schöffen in der gemäß § 276a StPO wiederholten Hauptverhandlung, obgleich die erste Hauptverhandlung samt Beeidigung im vorangegangenen Kalenderjahr stattfand.«
  Gerechnet in `beeidigungErforderlich` (die Beeidigung in der wiederholten Hauptverhandlung ist im folgenden Kalenderjahr neu vorzunehmen).
* **OGH RS0121055** (`ECLI:AT:OGH0002:2006:RS0121055`, 14Os69/06p; 2006-08-29; zu § 240a): »Artikulationsprobleme von Schöffen bei Ablegung des Eides bewirken keine Nichtigkeit.«
  Gerechnet in `nichtigkeitWegenSchoeffenbeeidigung` (Artikulationsprobleme ändern nichts daran, dass der Schöffe beeidigt ist; sie sind keine Eingabe der Funktion).
* **OGH RS0102733** (`ECLI:AT:OGH0002:1996:RS0102733`, 14Os116/96; 1996-08-20; zu § 240a): »Nach § 240 a Abs 3 StPO gilt die Beeidigung auch dann nur für die Dauer eines Kalenderjahres, wenn sie ein und dasselbe Strafverfahren betrifft.«
  Gerechnet in `beeidigungGilt` (die Geltung endet mit dem Kalenderjahr, auch im selben Strafverfahren).
* **OGH RS0098261** (`ECLI:AT:OGH0002:1963:RS0098261`, 12Os235/63; 1963-10-21; zu § 240a): »Der Verstoß gegen die im § 240 a StPO aufgezählten Pflichten eines Schöffen kann, wenn die Möglichkeit einer Benachteiligung des Angeklagten besteht, zur Aufhebung des Urteils des Schöffengerichtes auf Grund einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes führen.«
  Gerechnet in `aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes`.
* **OGH RS0097980** (`ECLI:AT:OGH0002:1984:RS0097980`, 10Os163/84; 13Os164/85; 1986-03-20; zu § 241): »Ein Verstoß gegen § 241 Abs 1 StPO ist nicht mit Nichtigkeit bedroht, wofern nur die Anklage nicht vor den Zeugen vorgetragen wurde (§ 244 StPO).«
  Gerechnet in `nichtigkeitWegenAufruf241` (der Verstoß gegen § 241 Abs 1 steht nicht unter Nichtigkeitsdrohung, wenn die Anklage nicht vor den Zeugen vorgetragen wurde).
* **OGH RS0098016** (`ECLI:AT:OGH0002:1991:RS0098016`, 15Os68/91; 14Os100/04; 12Os143/04; 13Os136/18a; 13Os26/22f; 13Os38/23x; 13Os5/24w; 13Os1/25h; 14Os61/23m; 13Os77/25k; 2025-10-15; zu § 244): »Der Vortrag der Anklage und eine allfällige Gegenäußerung (§ 244 Abs 1 und 3 StPO) müssen im Hauptverhandlungsprotokoll ebensowenig wie die Schlußvorträge der Parteien (§ 255 StPO) im einzelnen festgehalten werden, weil sie keine Beweismittel darstellen (vgl § 271 Abs 3 StPO); es genügt insoweit die Beurkundung der Einhaltung der wesentlichen Förmlichkeiten (§ 271 Abs 1 StPO).«
  Gerechnet in `imEinzelnenImProtokoll`.
* **OGH RS0098050** (`ECLI:AT:OGH0002:1991:RS0098050`, 11Os66/91; 1991-06-25; zu § 244): »Mängel des (mündlichen) Vortrags der Anklageschrift durch den Ankläger können nicht mit Nichtigkeitsbeschwerde releviert werden.«
  Gerechnet in `nichtigkeitWegen` (Mängel des mündlichen Vortrags der Anklage).
* **OGH RS0097992** (`ECLI:AT:OGH0002:1989:RS0097992`, 12Os85/89; 1989-08-24; zu § 244): »Daß die Anklage verlesen und nicht vorgetragen wurde, steht nicht unter Nichtigkeitssanktion (vgl § 244 StPO und andere nF).«
  Gerechnet in `nichtigkeitWegen` (Verlesung statt Vortrag).
* **OGH RS0098053** (`ECLI:AT:OGH0002:1993:RS0098053`, 15Os52/93; 1993-05-06; zu § 244): »Das Recht der Gegenäußerung steht nicht unter Nichtigkeitssanktion.«
  Gerechnet in `nichtigkeitWegen` (das Recht der Gegenäußerung).

Gelesen und nicht übernommen:
* RS0096814 (OGH, zu § 239): Es betrifft die Einbeziehung des Verfahrens gegen einen weiteren Angeklagten nach § 56 in früherer Zählung (objektive Konnexität; heute regelt § 56 die Übersetzungshilfe, siehe `StPO.Uebersetzungshilfe`); die Rechenregel hängt an einer Bestimmung, die das Modul nicht kennt.
* RS0098240 (OGH, zu § 239): ‚Die Bestimmung des § 239 StPO gilt auch für das Geschwornengerichtsverfahren‘; das ist eine Angabe zum Anwendungsbereich ohne Voraussetzung und Rechtsfolge, das Geschworenenverfahren ist nicht modelliert.
* RS0098242 (OGH, zu § 240): Es betrifft die Feststellung der ‚Generalien‘ durch den Obersten Gerichtshof im Nichtigkeitsverfahren auf Grund der Aktenlage (Rechtsmittelverfahren, nicht Teil dieses Pakets).
* RS0097984, RS0097982 (OGH, zu § 241): RS0097984 bezieht sich auf die Nichtigkeitsdrohung des § 244 bei der Verlesung der Anklageschrift (frühere Fassung; der geltende § 244 kennt den Vortrag der Anklage und enthält keine Nichtigkeitsdrohung); RS0097982 betrifft § 307 (dispositives Recht zur Abwesenheit der Sachverständigen bei der Verlesung der Anklageschrift, Geschworenenverfahren und frühere Fassung).
* RS0098023, RS0098029, RS0098031, RS0098034 (OGH, zu § 244): Sie betreffen die Nichtigkeitsdrohung bei Unterbleiben der Verlesung der Anklageschrift (frühere Fassung des § 244; der geltende Wortlaut kennt nur den Vortrag der Anklage ohne Nichtigkeitsdrohung).
* RS0098046 (OGH, zu § 244): ‚Für die Anklageausdehnung ist keine bestimmte Form, insbesondere auch nicht jene des § 244 StPO vorgeschrieben‘; das ist eine Feststellung, dass eine Voraussetzung fehlt, ohne eigene Rechenregel (die Anklageausdehnung selbst steht nicht in diesem Paket).

## Spannungen

### Nichtigkeit bei Verletzung des § 240a (Wortlaut) gegen RS0098251
**Art:** Einschränkung

**Wortlaut:** Die Schöffen, die in demselben Jahre noch nicht beeidigt worden sind, sind ‚bei sonstiger Nichtigkeit‘ zu beeidigen (§ 240a Abs 1 Satz 1).

**Rechtsprechung:** OGH RS0098251 (`ECLI:AT:OGH0002:1987:RS0098251`), zuletzt 2026: »Wegen Verletzung der Vorschrift des § 240 a StPO liegt der Nichtigkeitsgrund des § 281 Abs 1 Z 3 StPO nur vor, wenn zur Hauptverhandlung Schöffen herangezogen werden, die weder bei Beginn derselben noch sonst vorher im Lauf des Kalenderjahres beeidet worden sind.«

**Modell:** Beide Sichten decken sich: Die Nichtigkeit besteht, wenn ein Schöffe im Kalenderjahr nicht beeidigt ist (`nichtigkeitWegenSchoeffenbeeidigung`), und ist sonst ‚ausgeschlossen‘; was darüber hinaus gegen § 240a verstößt (Beurkundung, mangelhafter Hinweis auf eine frühere Beeidigung, Artikulationsprobleme), begründet keine Nichtigkeit. Die Besetzung (Z 1) ist davon getrennt: nach RS0098262 ist die Beeidigung für die gehörige Besetzung ohne Relevanz, wenn der Schöffe in der aktuellen Dienstliste steht (`besetzungswidrigWegenFehlenderBeeidigung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die in demselben Jahre noch nicht beeidigt worden sind‘ in § 240a Abs 1 Satz 1:** Das Modell liest den Relativsatz als Umfang der Pflicht: Wer im Kalenderjahr schon beeidigt ist, muss nicht erneut beeidigt werden (‚ausgeschlossen‘, gestützt auf Abs 3 Satz 1); der Text sagt es nicht ausdrücklich. Das Kalenderjahr ist keine Frist nach § 84, es wird über die Jahreszahlen verglichen.
* **‚Nur solche, die keinem Religionsbekenntnis angehören …, werden durch Handschlag verpflichtet‘ in § 240a Abs 2 Satz 2:** ‚Nur‘ nennt eine notwendige Bedingung: Wer zu keiner der beiden Gruppen gehört, wird nicht durch Handschlag verpflichtet (‚ausgeschlossen‘). Dass jemand aus der Gruppe durch Handschlag verpflichtet werden muss, sagt der Text nicht; das Modell führt es als Lesart-Eingabe (`handschlagStattEid`), bei ‚offen‘ ist das Ergebnis ‚offen‘, bei ‚nein‘ ‚nicht geregelt‘ (Beispiele in `beeidigung_beispiele_240a`). Nachgezogen im Review zu StPO Paket 12 (§ 305 Abs 2 Satz 2 ruft dieselbe Funktion auf).
* **‚In Begleitung einer Wache‘ in § 239 Satz 2:** Der Satz sagt nicht, ob die Wache auch bei nicht inhaftierten Angeklagten zulässig ist; das Modell rechnet nur die Pflicht in Untersuchungshaft und lässt sonst ‚nicht geregelt‘.
* **‚Soweit sie nicht erst für einen späteren Zeitpunkt vorgeladen worden sind‘ in § 241 Abs 1 Satz 1:** Das Modell liest den Nebensatz als Grenze der Pflicht zum Aufruf (‚ausgeschlossen‘ für später Geladene).
* **‚Bei mehreren Angeklagten‘ in § 244 Abs 1 Satz 3:** Das Modell liest ‚mehreren‘ als mindestens zwei; bei einem Angeklagten sagt der Satz nichts.

## Befunde

* **Beginn und Erscheinen (`beginn_beispiele_239`, `erscheinen_beispiele_239`):** Die Verhandlung beginnt mit dem Aufruf in Anwesenheit; der Angeklagte erscheint ungefesselt; die Zuschaltung ist nur in den Fällen des § 174 Abs 1 möglich; eine Fesselung macht das Urteil nicht nichtig.
* **Befragung (`befragung_beispiele_240`):** Die persönlichen Verhältnisse des Angeklagten sind zu erfragen, andere erforderlichenfalls.
* **Beeidigung der Schöffen (`beeidigung_beispiele_240a`):** Je Kalenderjahr einmal, Eid oder bei fehlendem Bekenntnis oder Eidesverbot Handschlag (‚nur‘ ist notwendige Bedingung: ohne Gruppenzugehörigkeit kein Handschlag; die Zugehörigkeit allein löst ihn nach dem Text nicht aus, das ist eine Lesart-Eingabe); ohne Beeidigung im Jahr Nichtigkeit, sonst nicht.
* **Zeugen (`aufruf_beispiele_241`):** Zeugen und Sachverständige werden aufgerufen, soweit sie nicht für später geladen sind; der Vorsitzende kann Sachverständige im Saal behalten.
* **Anklagevortrag (`anklagevortrag_beispiele_244`):** Alle Anklagepunkte außer den entfallenen, mit Bezug auf jeden Angeklagten; nach dem Vortrag vergewissert sich der Vorsitzende; Mängel des Vortrags begründen keine Nichtigkeit.

**Annahmen:** Alle Wertungen sind Eingaben; die Voreinstellung ist ‚offen‘. Der Inhalt von § 174 Abs 1 (Fall der Zuschaltung) ist als Eingabe geführt und nicht gelesen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix an `handschlagStattEid`): 54 Mutanten, 53 gültig, 51 getötet, 2 überlebt, 1 ungültig. Die 2 Überlebenden vertauschen nur die Operanden von `Wertung.oder` (in `handschlagStattEid`) und `Wertung.und` (in `aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes`); sie sind gleichwertig. Der Satz `befragung_beispiele_240` hat keinen brechenden Mutanten des Werkzeugs; von Hand: ohne die Rolle des Befragten (`befragungUeber`) schlagen die Beispiele zu Zeugen und Sachverständigen fehl. Definitionen ohne gültigen Mutanten: `vorlageEntspricht`, `gehoertZurHauptverhandlung`, `befragungUeber`, `vorkehrungenGegenVerabredung`, `verbleibenImSitzungssaal`, `begruendungImVortrag`, `nichtigkeitWegen`, `imEinzelnenImProtokoll`.

## Nicht modelliert

* @nicht-modelliert p240a/abs1/satz2: Wortlaut der Eidesformel und Ablauf des Aufstehens (Anrede des Vorsitzenden) ohne Voraussetzung, Zahl, Frist oder Ausnahme.

Nicht gerechnet: der Inhalt des § 174 Abs 1 (Fälle der Zuschaltung), die Anklageausdehnung, die Beurkundung der Beeidigung über das Verhandlungsprotokoll hinaus und das Recht der Beweisaufnahme nach dem Vortrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 239, 240, 240a, 241, 244 StPO, OGH RS0134930, RS0098237, RS0117494, RS0096951, RS0097593, RS0098238, RS0098251, RS0098258, RS0098262, RS0098270, RS0121055, RS0102733, RS0098261, RS0097980, RS0098016, RS0098050, RS0097992, RS0098053 | `beginn_beispiele_239`, `erscheinen_beispiele_239`, `befragung_beispiele_240`, `beeidigung_beispiele_240a`, `aufruf_beispiele_241`, `anklagevortrag_beispiele_244`

namespace AustrianLawLean.StPO.BeginnHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 239: Beginn der Hauptverhandlung -/

/-- § 239 Satz 1 mit RS0117494 und RS0096951: Die Hauptverhandlung beginnt mit dem Aufruf der Sache. Der Beginn knüpft nur an den formalen Akt an: den Aufruf durch den Schriftführer in Anwesenheit des erkennenden Gerichts und der Parteien einschließlich der Verteidiger; Zweck und Dauer der Verhandlung sind unerheblich. Die Verhandlung hat begonnen (`besteht`), wenn die Sache so aufgerufen wurde; sonst sagt der Text nichts (`nichtGeregelt`).
    * @key p239/t1/satz1 -/
def hauptverhandlungBegonnen (sacheDurchSchriftfuehrerAufgerufen erkennendesGerichtAnwesend parteienEinschliesslichVerteidigerAnwesend : Bool) : Ausgang :=
  if sacheDurchSchriftfuehrerAufgerufen && erkennendesGerichtAnwesend && parteienEinschliesslichVerteidigerAnwesend then .besteht else .nichtGeregelt

/-- § 239 Satz 2 mit RS0098237: Der Angeklagte erscheint ungefesselt. Die Fesselung ist ein Verstoß gegen § 239 (`ausgeschlossen`), auch wenn die Fesseln nur für die Dauer der Vernehmung abgenommen werden; ungefesselt entspricht dem Satz (`besteht`).
    * @key p239/t1/satz2 -/
def erscheinenUngefesselt (gefesselt : Bool) : Ausgang :=
  if gefesselt then .ausgeschlossen else .besteht

/-- § 239 Satz 2: Der Angeklagte erscheint, wenn er in Untersuchungshaft ist, in Begleitung einer Wache: In Untersuchungshaft besteht die Begleitung (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p239/t1/satz2 -/
def begleitungDurchWache (inUntersuchungshaft : Bool) : Ausgang :=
  if inUntersuchungshaft then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098237) zu § 239: Die Anordnung, einem gemeingefährlichen Angeklagten nur für die Dauer seiner Vernehmung die Fesseln abzunehmen, ist zwar ein Verstoß gegen § 239, macht aber das Urteil nicht nichtig: Die Nichtigkeit ist `ausgeschlossen`, wenn der Angeklagte außerhalb der Vernehmung gefesselt war; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 239. -/
def nichtigkeitWegenFesselung (ausserhalbDerVernehmungGefesselt : Bool) : Ausgang :=
  if ausserhalbDerVernehmungGefesselt then .ausgeschlossen else .nichtGeregelt

/-- § 239 Satz 3 mit RS0134930: In den in § 174 Abs 1 geregelten Fällen kann bei Angeklagten, die in Untersuchungshaft angehalten werden, gemäß § 153 Abs 4 vorgegangen werden (Wort- und Bildübertragung). Die Zuschaltung des Angeklagten sieht die StPO nur in den Fällen des § 174 Abs 1 vor (notwendige Bedingung: sonst `ausgeschlossen`); in diesen Fällen besteht die Befugnis (`besteht`) bei Angeklagten in Untersuchungshaft, sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p239/t1/satz3 -/
def videoUebertragungDesAngeklagten (fallDes174Abs1 inUntersuchungshaft : Bool) : Ausgang :=
  if !fallDes174Abs1 then .ausgeschlossen
  else if inUntersuchungshaft then .besteht else .nichtGeregelt

/-- § 239 Satz 4: Die zur Beweisführung etwa erforderlichen Gegenstände, die dem Angeklagten oder den Zeugen zur Anerkennung vorzulegen sind, müssen vor dem Beginn der Verhandlung in den Gerichtssaal gebracht werden (Ordnungsvorschrift ohne Rechtsfolge: sind sie dort, ist es `besteht`, sonst `nichtGeregelt`).
    * @key p239/t1/satz4 -/
def gegenstaendeImSaal (vorBeginnInDenGerichtssaalGebracht : Bool) : Ausgang :=
  if vorBeginnInDenGerichtssaalGebracht then .besteht else .nichtGeregelt

/-- Wie die Beweismittel dem Angeklagten vorgelegt werden. -/
inductive Vorlageart where
  | beweismittelSelbst
  | abschriftOderAblichtung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097593) zu § 239 Satz 4: Der Angeklagte hat Anspruch auf Vorlage der Beweismittel selbst, bei Urkunden also der Originale, zum Zwecke der Anerkennung auch in Bezug auf die Echtheit; es sind aber Fallgestaltungen denkbar, in denen das Gericht seiner Pflicht schon durch Abschriften oder Ablichtungen in einer die Verteidigung sichernden Weise entspricht: Die Vorlage selbst entspricht (`besteht`); bei Abschrift oder Ablichtung kommt es darauf an, ob die Verteidigung gesichert ist (`besteht`, wenn ja; `ausgeschlossen`, wenn nein).
    * Rechtsprechung zu § 239. -/
def vorlageEntspricht (art : Vorlageart) (verteidigungGesichert : Wertung) : Ausgang :=
  match art with
  | .beweismittelSelbst => .besteht
  | .abschriftOderAblichtung => vonWertungAusloesend verteidigungGesichert

/-- Handlungen im Verfahren, die zur Hauptverhandlung gehören können. -/
inductive Handlung where
  | urteilsverkuendung
  | rechtsmittelerklaerungDerParteien
  | sonstigeHandlung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098238) zu § 239: Urteilsverkündung und Rechtsmittelerklärungen der Parteien gehören zur Hauptverhandlung (`besteht`); für andere Handlungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 239. -/
def gehoertZurHauptverhandlung : Handlung → Ausgang
  | .urteilsverkuendung | .rechtsmittelerklaerungDerParteien => .besteht
  | .sonstigeHandlung => .nichtGeregelt

/-- Beispiele zu § 239. -/
theorem beginn_beispiele_239 :
    hauptverhandlungBegonnen true true true = .besteht ∧ hauptverhandlungBegonnen false true true = .nichtGeregelt ∧
    hauptverhandlungBegonnen true false true = .nichtGeregelt ∧ hauptverhandlungBegonnen true true false = .nichtGeregelt ∧
    gegenstaendeImSaal true = .besteht ∧ gegenstaendeImSaal false = .nichtGeregelt ∧
    vorlageEntspricht .beweismittelSelbst .nein = .besteht ∧ vorlageEntspricht .abschriftOderAblichtung .ja = .besteht ∧
    vorlageEntspricht .abschriftOderAblichtung .nein = .ausgeschlossen ∧ vorlageEntspricht .abschriftOderAblichtung .offen = .offen ∧
    gehoertZurHauptverhandlung .urteilsverkuendung = .besteht ∧ gehoertZurHauptverhandlung .rechtsmittelerklaerungDerParteien = .besteht ∧
    gehoertZurHauptverhandlung .sonstigeHandlung = .nichtGeregelt := by
  decide

/-- Beispiele zu § 239 Satz 2 und 3. -/
theorem erscheinen_beispiele_239 :
    erscheinenUngefesselt false = .besteht ∧ erscheinenUngefesselt true = .ausgeschlossen ∧
    begleitungDurchWache true = .besteht ∧ begleitungDurchWache false = .nichtGeregelt ∧
    nichtigkeitWegenFesselung true = .ausgeschlossen ∧ nichtigkeitWegenFesselung false = .nichtGeregelt ∧
    videoUebertragungDesAngeklagten true true = .besteht ∧ videoUebertragungDesAngeklagten true false = .nichtGeregelt ∧
    videoUebertragungDesAngeklagten false true = .ausgeschlossen ∧ videoUebertragungDesAngeklagten false false = .ausgeschlossen := by
  decide

/-! ## § 240: Befragung des Angeklagten -/

/-- Worüber der Vorsitzende den Angeklagten befragt. -/
inductive Personaldatum where
  | vornameUndFamilienname
  | frueherGefuehrteNamen
  | tagDerGeburt
  | ortDerGeburt
  | staatsangehoerigkeit
  | vornamenDerEltern
  | beruf
  | anschrift
  | anderePersoenlicheVerhaeltnisse
  deriving DecidableEq, Repr

/-- § 240: Der Vorsitzende befragt den Angeklagten um seinen Vor- und Familiennamen sowie alle früher geführten Namen, Tag und Ort seiner Geburt, seine Staatsangehörigkeit, die Vornamen seiner Eltern, seinen Beruf, seine Anschrift und erforderlichenfalls über andere persönliche Verhältnisse und ermahnt ihn zur Aufmerksamkeit auf die vorzutragende Anklage und auf den Gang der Verhandlung: Die Befragung des Angeklagten über die ausdrücklich genannten Daten besteht (`besteht`); über andere persönliche Verhältnisse nur, wenn es erforderlich ist (hinreichende Bedingung, sonst `nichtGeregelt`); für andere Personen (Zeugen, Sachverständige) sagt der Satz nichts (`nichtGeregelt`).
    * @key p240/t1 -/
def befragungUeber (befragter : Rolle) (d : Personaldatum) (erforderlich : Wertung) : Ausgang :=
  if befragter = .angeklagter then
    match d with
    | .anderePersoenlicheVerhaeltnisse => vonWertungHinreichend erforderlich
    | _ => .besteht
  else .nichtGeregelt

/-- Beispiele zu § 240. -/
theorem befragung_beispiele_240 :
    befragungUeber .angeklagter .vornameUndFamilienname .nein = .besteht ∧ befragungUeber .angeklagter .frueherGefuehrteNamen .nein = .besteht ∧
    befragungUeber .angeklagter .tagDerGeburt .nein = .besteht ∧ befragungUeber .angeklagter .ortDerGeburt .nein = .besteht ∧
    befragungUeber .angeklagter .staatsangehoerigkeit .nein = .besteht ∧ befragungUeber .angeklagter .vornamenDerEltern .nein = .besteht ∧
    befragungUeber .angeklagter .beruf .nein = .besteht ∧ befragungUeber .angeklagter .anschrift .nein = .besteht ∧
    befragungUeber .angeklagter .anderePersoenlicheVerhaeltnisse .ja = .besteht ∧ befragungUeber .angeklagter .anderePersoenlicheVerhaeltnisse .nein = .nichtGeregelt ∧
    befragungUeber .angeklagter .anderePersoenlicheVerhaeltnisse .offen = .offen ∧
    befragungUeber .zeuge .vornameUndFamilienname .ja = .nichtGeregelt ∧ befragungUeber .sachverstaendiger .anderePersoenlicheVerhaeltnisse .ja = .nichtGeregelt := by
  decide

/-! ## § 240a: Beeidigung der Schöffen -/

/-- § 240a Abs 3 Satz 1 mit RS0102733: Die Beeidigung gilt für die Dauer des Kalenderjahres, auch wenn sie ein und dasselbe Strafverfahren betrifft (das Kalenderjahr ist keine Frist nach § 84, verglichen werden die Jahreszahlen): Im Jahr der Beeidigung gilt sie (`besteht`), in einem späteren Jahr nicht mehr (`ausgeschlossen`); eine Verhandlung vor dem Jahr der Beeidigung ist unmöglich (`nichtGeregelt`).
    * @key p240a/abs3 -/
def beeidigungGilt (jahrDerBeeidigung jahrDerVerhandlung : Nat) : Ausgang :=
  if jahrDerVerhandlung < jahrDerBeeidigung then .nichtGeregelt
  else if jahrDerVerhandlung = jahrDerBeeidigung then .besteht else .ausgeschlossen

/-- § 240a Abs 1 Satz 1 mit Abs 3 und RS0098270: Nach der Ermahnung des Angeklagten sind die Schöffen, die in demselben Jahre noch nicht beeidigt worden sind, bei sonstiger Nichtigkeit zu beeidigen: Die Beeidigung ist erforderlich (`besteht`), wenn der Schöffe noch nie oder in einem früheren Kalenderjahr beeidigt wurde (so auch in der wiederholten Hauptverhandlung im folgenden Jahr); in demselben Kalenderjahr ist sie nicht erforderlich (`ausgeschlossen`).
    * @key p240a/abs1/satz1 -/
def beeidigungErforderlich (jahrDerLetztenBeeidigung : Option Nat) (jahrDerVerhandlung : Nat) : Ausgang :=
  match jahrDerLetztenBeeidigung with
  | none => .besteht
  | some j =>
    match beeidigungGilt j jahrDerVerhandlung with
    | .besteht => .ausgeschlossen
    | .ausgeschlossen => .besteht
    | a => a

/-- § 240a Abs 2: Jeder Schöffe wird einzeln aufgerufen und antwortet: ‚Ich schwöre, so wahr mir Gott helfe.‘; das Religionsbekenntnis macht keinen Unterschied (Satz 1). Nur solche, die keinem Religionsbekenntnis angehören oder deren Bekenntnis die Eidesleistung untersagt, werden durch Handschlag verpflichtet (Satz 2). ‚Nur‘ nennt eine notwendige Bedingung: Gehört der Schöffe zu keiner der beiden Gruppen, ist die Verpflichtung durch Handschlag `ausgeschlossen` (es bleibt beim Eid). Gehört er zu einer Gruppe, sagt der Text nicht, dass er durch Handschlag verpflichtet werden muss (er nennt die Gruppe als Schranke, nicht als Auslöser): Ob die Zugehörigkeit hinreicht (Lesart, dritte Eingabe: `ja` die Zugehörigkeit löst den Handschlag aus, `nein` sie tut es nicht), entscheidet die Lesart-Wertung; `ja` gibt `besteht`, `nein` `nichtGeregelt`, `offen` `offen`. Bei offener Zugehörigkeit bleibt es `offen`, wenn keine der beiden Gruppen feststeht.
    * @key p240a/abs2/satz1
    * @key p240a/abs2/satz2 -/
def handschlagStattEid (keinBekenntnis bekenntnisUntersagtEid zugehoerigkeitLoestHandschlagAus : Wertung) : Ausgang :=
  match Wertung.oder keinBekenntnis bekenntnisUntersagtEid with
  | .nein => .ausgeschlossen
  | .ja => vonWertungHinreichend zugehoerigkeitLoestHandschlagAus
  | .offen => .offen

/-- § 240a Abs 3 Satz 2: Die Beeidigung ist im Verhandlungsprotokoll und fortlaufend in einem besonderen Buche zu beurkunden (Ordnungsvorschrift: ist beides geschehen, `besteht`, sonst `nichtGeregelt`; die Unterlassung begründet keine Nichtigkeit, RS0098251).
    * Rechtsprechung zu § 240a. -/
def beurkundungErfuellt (imVerhandlungsprotokoll imBesonderenBuch : Bool) : Ausgang :=
  if imVerhandlungsprotokoll && imBesonderenBuch then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098251, RS0121055) zu § 240a: Wegen Verletzung des § 240a liegt der Nichtigkeitsgrund der Z 3 nur vor, wenn zur Hauptverhandlung Schöffen herangezogen werden, die weder bei Beginn derselben noch sonst vorher im Lauf des Kalenderjahres beeidet worden sind; die Unterlassung der Beurkundung steht ebenso wenig unter Nichtigkeitssanktion wie ein mangelhafter Hinweis auf eine frühere Beeidigung, und Artikulationsprobleme bei der Eidesleistung bewirken keine Nichtigkeit: Ist ein Schöffe im Kalenderjahr nicht beeidigt (`besteht`, wegen ‚bei sonstiger Nichtigkeit‘ in Abs 1), besteht die Nichtigkeit; sonst ist sie `ausgeschlossen`.
    * Rechtsprechung zu § 240a. -/
def nichtigkeitWegenSchoeffenbeeidigung (imKalenderjahrBeeidigt : Bool) : Ausgang :=
  if imKalenderjahrBeeidigt then .ausgeschlossen else .besteht

/-- Rechtsprechung (RS0098262) zu § 240a: Die Frage der Beeidigung eines Laienrichters ist für die gehörige Besetzung des Gerichtshofes ohne Relevanz, sofern er in der aktuellen Dienstliste aufscheint: Die Besetzungswidrigkeit ist dann `ausgeschlossen`, sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 240a. -/
def besetzungswidrigWegenFehlenderBeeidigung (inAktuellerDienstliste : Bool) : Ausgang :=
  if inAktuellerDienstliste then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098258) zu § 240a: Die Vorschrift ist verletzt, wenn ein Schöffe nicht vereidigt oder dahin beeinflusst wird, dass er seine Stimme nicht auf Grund der in der Verhandlung dargebotenen Beweismittel und seiner darauf gegründeten Überzeugung abgibt; nicht aber allein dadurch, dass er entgegen seinem Eid mit jemandem Außenstehenden über die Sache sprach: Die Verletzung besteht (`besteht`) bei Nichtbeeidigung oder Beeinflussung (hinreichende Bedingung); allein das Gespräch mit Außenstehenden ist `ausgeschlossen`; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 240a. -/
def verletzungDes240a (nichtVereidigt beeinflusst : Bool) (nurGespraechMitAussenstehenden : Bool) : Ausgang :=
  if nichtVereidigt || beeinflusst then .besteht
  else if nurGespraechMitAussenstehenden then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098261) zu § 240a: Der Verstoß gegen die in § 240a aufgezählten Pflichten eines Schöffen kann, wenn die Möglichkeit einer Benachteiligung des Angeklagten besteht, zur Aufhebung des Urteils des Schöffengerichts auf Grund einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes führen: Die Aufhebung ist möglich (`besteht`), wenn ein Verstoß vorliegt und eine Benachteiligung möglich ist (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 240a. -/
def aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes (verstoss benachteiligungMoeglich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und verstoss benachteiligungMoeglich)

/-- Beispiele zu § 240a. -/
theorem beeidigung_beispiele_240a :
    beeidigungGilt 2026 2026 = .besteht ∧ beeidigungGilt 2025 2026 = .ausgeschlossen ∧ beeidigungGilt 2026 2025 = .nichtGeregelt ∧
    beeidigungErforderlich none 2026 = .besteht ∧ beeidigungErforderlich (some 2026) 2026 = .ausgeschlossen ∧
    beeidigungErforderlich (some 2025) 2026 = .besteht ∧ beeidigungErforderlich (some 2027) 2026 = .nichtGeregelt ∧
    handschlagStattEid .ja .nein .ja = .besteht ∧ handschlagStattEid .nein .ja .ja = .besteht ∧ handschlagStattEid .nein .nein .ja = .ausgeschlossen ∧
    handschlagStattEid .nein .nein .nein = .ausgeschlossen ∧ handschlagStattEid .nein .nein .offen = .ausgeschlossen ∧
    handschlagStattEid .ja .nein .nein = .nichtGeregelt ∧ handschlagStattEid .nein .ja .nein = .nichtGeregelt ∧
    handschlagStattEid .ja .nein .offen = .offen ∧ handschlagStattEid .ja .offen .nein = .nichtGeregelt ∧
    handschlagStattEid .nein .offen .ja = .offen ∧ handschlagStattEid .offen .offen .ja = .offen ∧
    beurkundungErfuellt true true = .besteht ∧ beurkundungErfuellt true false = .nichtGeregelt ∧ beurkundungErfuellt false true = .nichtGeregelt ∧
    nichtigkeitWegenSchoeffenbeeidigung false = .besteht ∧ nichtigkeitWegenSchoeffenbeeidigung true = .ausgeschlossen ∧
    besetzungswidrigWegenFehlenderBeeidigung true = .ausgeschlossen ∧ besetzungswidrigWegenFehlenderBeeidigung false = .nichtGeregelt ∧
    verletzungDes240a true false false = .besteht ∧ verletzungDes240a false true false = .besteht ∧ verletzungDes240a false false true = .ausgeschlossen ∧
    verletzungDes240a false false false = .nichtGeregelt ∧
    aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes .ja .ja = .besteht ∧ aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes .ja .nein = .nichtGeregelt ∧
    aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes .nein .ja = .nichtGeregelt ∧ aufhebungDurchNichtigkeitsbeschwerdeZurWahrungDesGesetzes .ja .offen = .offen := by
  decide

/-! ## § 241: Aufruf der Zeugen und Sachverständigen -/

/-- § 241 Abs 1 Satz 1: Hierauf werden die Zeugen und Sachverständigen aufgerufen, soweit sie nicht erst für einen späteren Zeitpunkt vorgeladen worden sind; der Vorsitzende teilt ihnen mit, wo sie sich bis zu ihrer Vernehmung aufhalten können und zu welchem Zeitpunkt sie sich für die Vernehmung bereitzuhalten haben. Aufruf und Mitteilung bestehen (`besteht`) für Zeugen und Sachverständige, die zum Verhandlungsbeginn geladen sind; für später geladene sind sie `ausgeschlossen` (Lesart, siehe Wortlautfragen); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p241/abs1/satz1 -/
def aufrufDerBeweispersonen (r : Rolle) (erstFuerSpaeterenZeitpunktVorgeladen : Bool) : Ausgang :=
  match r with
  | .zeuge | .sachverstaendiger => if erstFuerSpaeterenZeitpunktVorgeladen then .ausgeschlossen else .besteht
  | _ => .nichtGeregelt

/-- § 241 Abs 1 Satz 2: Der Vorsitzende hat die nach den Umständen erforderlichen Vorkehrungen zu veranlassen, um Verabredungen und Besprechungen der Zeugen zu verhindern: Die Pflicht besteht (`besteht`), wenn Vorkehrungen nach den Umständen erforderlich sind (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p241/abs1/satz2 -/
def vorkehrungenGegenVerabredung (erforderlichNachDenUmstaenden : Wertung) : Ausgang :=
  vonWertungHinreichend erforderlichNachDenUmstaenden

/-- § 241 Abs 2: Bei den Sachverständigen kann der Vorsitzende in allen Fällen, in denen er es für die Erforschung der Wahrheit zweckdienlich findet, verfügen, dass sie sowohl während der Vernehmung des Angeklagten als auch der Zeugen im Sitzungssaal bleiben: Die Verfügung ist möglich (`besteht`) für Sachverständige, wenn der Vorsitzende es zweckdienlich findet (hinreichende Bedingung, Ermächtigung); für andere Rollen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p241/abs2 -/
def verbleibenImSitzungssaal (r : Rolle) (fuerErforschungDerWahrheitZweckdienlich : Wertung) : Ausgang :=
  match r with
  | .sachverstaendiger => vonWertungHinreichend fuerErforschungDerWahrheitZweckdienlich
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0097980) zu § 241: Ein Verstoß gegen § 241 Abs 1 ist nicht mit Nichtigkeit bedroht, wofern nur die Anklage nicht vor den Zeugen vorgetragen wurde (§ 244): Wurde die Anklage nicht vor den Zeugen vorgetragen, ist die Nichtigkeit `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtssatz aus der Zeit der Nichtigkeitsdrohung des § 244 bei der Verlesung der Anklageschrift (frühere Fassung).
    * Rechtsprechung zu § 241. -/
def nichtigkeitWegenAufruf241 (anklageVorDenZeugenVorgetragen : Bool) : Ausgang :=
  if anklageVorDenZeugenVorgetragen then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu § 241. -/
theorem aufruf_beispiele_241 :
    aufrufDerBeweispersonen .zeuge false = .besteht ∧ aufrufDerBeweispersonen .sachverstaendiger false = .besteht ∧
    aufrufDerBeweispersonen .zeuge true = .ausgeschlossen ∧ aufrufDerBeweispersonen .sachverstaendiger true = .ausgeschlossen ∧
    aufrufDerBeweispersonen .angeklagter false = .nichtGeregelt ∧
    vorkehrungenGegenVerabredung .ja = .besteht ∧ vorkehrungenGegenVerabredung .nein = .nichtGeregelt ∧ vorkehrungenGegenVerabredung .offen = .offen ∧
    verbleibenImSitzungssaal .sachverstaendiger .ja = .besteht ∧ verbleibenImSitzungssaal .sachverstaendiger .nein = .nichtGeregelt ∧
    verbleibenImSitzungssaal .sachverstaendiger .offen = .offen ∧ verbleibenImSitzungssaal .zeuge .ja = .nichtGeregelt ∧
    nichtigkeitWegenAufruf241 false = .ausgeschlossen ∧ nichtigkeitWegenAufruf241 true = .nichtGeregelt := by
  decide

/-! ## § 244: Vortrag der Anklage -/

/-- § 244 Abs 1 Satz 1: Nachdem die Zeugen abgetreten sind, erteilt der Vorsitzende dem Ankläger das Wort zum Vortrag der Anklage: Sind die Zeugen abgetreten, besteht die Folge (`besteht`), sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p244/abs1/satz1 -/
def wortZumVortragDerAnklage (zeugenAbgetreten : Bool) : Ausgang :=
  if zeugenAbgetreten then .besteht else .nichtGeregelt

/-- § 244 Abs 1 Satz 2 und 4: Im Vortrag sind alle Anklagepunkte anzuführen; falls ein Beschluss des Oberlandesgerichts vorliegt, nach dem ein Anklagepunkt zu entfallen hat, ist auch dieser zu berücksichtigen: Ein Anklagepunkt ist anzuführen (`besteht`), außer er hat nach dem Beschluss zu entfallen (`ausgeschlossen`).
    * @key p244/abs1/satz2
    * @key p244/abs1/satz4 -/
def anklagepunktAnzufuehren (entfaelltNachBeschlussDesOberlandesgerichts : Bool) : Ausgang :=
  if entfaelltNachBeschlussDesOberlandesgerichts then .ausgeschlossen else .besteht

/-- § 244 Abs 1 Satz 2: Die Anklagepunkte sind so weit zu begründen, wie dies zum Verständnis der Anklage erforderlich erscheint (hinreichende Bedingung der Pflicht, `besteht`; sonst `nichtGeregelt`).
    * @key p244/abs1/satz2 -/
def begruendungImVortrag (zumVerstaendnisErforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend zumVerstaendnisErforderlich

/-- § 244 Abs 1 Satz 3: Bei mehreren Angeklagten ist auf jeden einzelnen von ihnen Bezug zu nehmen: Die Eingabe führt je Angeklagtem, ob im Vortrag auf ihn Bezug genommen wurde (die Länge der Liste ist die Zahl der Angeklagten, mehr Bezugnahmen als Angeklagte sind damit nicht darstellbar). Bei mindestens zwei Angeklagten besteht der Bezug auf jeden (`besteht`), wenn auf jeden Bezug genommen wurde; sonst `nichtGeregelt`.
    * @key p244/abs1/satz3 -/
def bezugAufJedenAngeklagten (bezugJeAngeklagtem : List Bool) : Ausgang :=
  if 2 ≤ bezugJeAngeklagtem.length && bezugJeAngeklagtem.all id then .besteht else .nichtGeregelt

/-- § 244 Abs 2: Nach dem Vortrag der Anklage hat sich der Vorsitzende zu vergewissern, dass der Angeklagte von Gegenstand und Umfang der Anklage ausreichend in Kenntnis gesetzt ist: Die Pflicht besteht (`besteht`), wenn die Anklage vorgetragen ist; vorher sagt der Absatz nichts (`nichtGeregelt`). Ob der Angeklagte ausreichend in Kenntnis gesetzt ist, ist der Gegenstand der Vergewisserung und die Wertung des Vorsitzenden im Einzelfall (nicht gerechnet).
    * @key p244/abs2 -/
def vergewisserungNachVortrag (anklageVorgetragen : Bool) : Ausgang :=
  if anklageVorgetragen then .besteht else .nichtGeregelt

/-- Mängel im Zusammenhang mit dem Vortrag der Anklage. -/
inductive Vortragsmangel where
  | mangelhafterMuendlicherVortrag
  | verlesenStattVorgetragen
  | gegenaeusserungVerweigert
  | sonstigerMangel
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098050, RS0097992, RS0098053) zu § 244: Mängel des mündlichen Vortrags der Anklage können nicht mit Nichtigkeitsbeschwerde releviert werden; dass die Anklage verlesen und nicht vorgetragen wurde, steht nicht unter Nichtigkeitssanktion; das Recht der Gegenäußerung steht nicht unter Nichtigkeitssanktion: Die Nichtigkeit ist `ausgeschlossen`; für sonstige Mängel sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 244. -/
def nichtigkeitWegen : Vortragsmangel → Ausgang
  | .mangelhafterMuendlicherVortrag | .verlesenStattVorgetragen | .gegenaeusserungVerweigert => .ausgeschlossen
  | .sonstigerMangel => .nichtGeregelt

/-- § 244 Abs 3: Der Verteidiger hat das Recht, auf den Vortrag der Anklage mit einer Gegenäußerung zu erwidern (`besteht` für den Verteidiger; für andere Rollen sagt der Absatz nichts, `nichtGeregelt`).
    * @key p244/abs3 -/
def gegenaeusserungMoeglich (r : Rolle) : Ausgang :=
  if r = .verteidiger then .besteht else .nichtGeregelt

/-- Was im Hauptverhandlungsprotokoll festzuhalten ist. -/
inductive Protokollgegenstand where
  | vortragDerAnklage
  | gegenaeusserung
  | schlussvortraegeDerParteien
  | beweismittel
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098016) zu § 244: Der Vortrag der Anklage und eine allfällige Gegenäußerung müssen im Hauptverhandlungsprotokoll ebenso wenig wie die Schlussvorträge der Parteien im Einzelnen festgehalten werden, weil sie keine Beweismittel darstellen; es genügt die Beurkundung der Einhaltung der wesentlichen Förmlichkeiten: Die Festhaltung im Einzelnen ist `ausgeschlossen`; für Beweismittel sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 244. -/
def imEinzelnenImProtokoll : Protokollgegenstand → Ausgang
  | .vortragDerAnklage | .gegenaeusserung | .schlussvortraegeDerParteien => .ausgeschlossen
  | .beweismittel => .nichtGeregelt

/-- Beispiele zu § 244. -/
theorem anklagevortrag_beispiele_244 :
    wortZumVortragDerAnklage true = .besteht ∧ wortZumVortragDerAnklage false = .nichtGeregelt ∧
    vergewisserungNachVortrag true = .besteht ∧ vergewisserungNachVortrag false = .nichtGeregelt ∧
    anklagepunktAnzufuehren false = .besteht ∧ anklagepunktAnzufuehren true = .ausgeschlossen ∧
    begruendungImVortrag .ja = .besteht ∧ begruendungImVortrag .nein = .nichtGeregelt ∧ begruendungImVortrag .offen = .offen ∧
    bezugAufJedenAngeklagten [true, true] = .besteht ∧ bezugAufJedenAngeklagten [true, true, true] = .besteht ∧
    bezugAufJedenAngeklagten [true, true, false] = .nichtGeregelt ∧ bezugAufJedenAngeklagten [false, true] = .nichtGeregelt ∧
    bezugAufJedenAngeklagten [true] = .nichtGeregelt ∧ bezugAufJedenAngeklagten [] = .nichtGeregelt ∧
    nichtigkeitWegen .mangelhafterMuendlicherVortrag = .ausgeschlossen ∧ nichtigkeitWegen .verlesenStattVorgetragen = .ausgeschlossen ∧
    nichtigkeitWegen .gegenaeusserungVerweigert = .ausgeschlossen ∧ nichtigkeitWegen .sonstigerMangel = .nichtGeregelt ∧
    gegenaeusserungMoeglich .verteidiger = .besteht ∧ gegenaeusserungMoeglich .angeklagter = .nichtGeregelt ∧
    imEinzelnenImProtokoll .vortragDerAnklage = .ausgeschlossen ∧ imEinzelnenImProtokoll .gegenaeusserung = .ausgeschlossen ∧
    imEinzelnenImProtokoll .schlussvortraegeDerParteien = .ausgeschlossen ∧ imEinzelnenImProtokoll .beweismittel = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.BeginnHauptverhandlung
