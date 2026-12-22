import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Antraege50

/-!
# Zwangsverwaltung: Anwendbarkeit, Einleitung, Anmerkung und Zustellung (§§ 97, 98, 98a EO)

Das Modul erfasst den Beginn der Zweiten Abteilung (Zwangsverwaltung) des Ersten Titels über die Exekution auf das unbewegliche Vermögen: die Bewilligung der Zwangsverwaltung einer Liegenschaft, eines Superädifikats oder eines Baurechts auf Antrag des betreibenden Gläubigers (§ 97 Abs 1), den Zugriff auf Nutzungen und Einkünfte (Abs 2), den Entfall der Ausfertigung des Exekutionstitels bei rechtskräftig begründetem Pfandrecht (Abs 3) und die Bescheinigung nach einer Einstellung mangels Erträgnissen im letzten Jahr (Abs 4); die Anmerkung der Zwangsverwaltung im Grundbuch, ihre Wirkung gegen spätere Erwerber, das Ersuchen um den Vollzug und den nicht eingetragenen Verpflichteten (§ 98); die Zustellung der Bewilligung und die Unwirksamkeit nicht ordentlicher Verwaltungshandlungen ab der Zustellung an den Verpflichteten (§ 98a). Das Modul legt die gemeinsamen Grundtypen der §§ 88 bis 105 an (`Gegenstand97`, `buecherlich97`, `Last97`, `Einleitung97`, `spaetererErwerber97`). Der Antrag rechnet über `Antraege50.bewilligungAuf54`, die Urkunden über `Antraege50.urkunde54`, das Ersuchen um den Vollzug über `Zustaendigkeit5b.ersuchen6a` und `Zustaendigkeit5b.gerichte5b`, der Rang über `GBG.Rangordnung.rang` und `GBG.Rangordnung.geht_vor`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 97 (`NOR40234048`), § 98 (`NOR40233604`), § 98a (`NOR40233605`).

Zitate:
* **§ 97 EO:**
  * § 97 Abs 1: „Zugunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers die Zwangsverwaltung einer Liegenschaft, eines Superädifikats oder eines Baurechts des Verpflichteten bewilligt werden.“
  * § 97 Abs 2 Satz 1: „Durch Zwangsverwaltung wird auf die Nutzungen und Einkünfte des Exekutionsobjekts gegriffen.“
  * § 97 Abs 2 Satz 2: „Wird auf der Liegenschaft eine Forst- oder Landwirtschaft betrieben, so werden auch die Einkünfte aus diesem Unternehmen erfasst.“
  * § 97 Abs 3: „Ist für die hereinzubringende vollstreckbare Forderung schon ein Pfandrecht an der Liegenschaft des Verpflichteten rechtskräftig begründet, so bedarf es der Vorlage einer Ausfertigung des Exekutionstitels nicht.“
  * § 97 Abs 4: „Wurde die Zwangsverwaltung innerhalb des letzten Jahres eingestellt, weil die Erzielung von Erträgnissen, die zur Befriedigung der betreibenden Gläubiger verwendet werden könnten, überhaupt nicht oder doch innerhalb eines Jahres nicht zu erwarten ist, so setzt die Bewilligung der Zwangsverwaltung voraus, dass der betreibende Gläubiger bescheinigt, dass die Erzielung von Erträgnissen, die zur Befriedigung der betreibenden Gläubiger verwendet werden könnten, zu erwarten ist.“
* **§ 98 EO:**
  * § 98 Abs 1 Satz 1: „Das Bewilligungsgericht hat von Amts wegen anzuordnen, dass die Bewilligung der Zwangsverwaltung bei der betreffenden Liegenschaft unter Angabe des betreibenden Gläubigers und der betriebenen Forderung bücherlich angemerkt wird (Anmerkung der Zwangsverwaltung).“
  * § 98 Abs 1 Satz 2: „Ist das Bewilligungsgericht nicht auch Grundbuchsgericht, so hat es dieses unter Anschluss der erforderlichen Anzahl von Ausfertigungen um die Anmerkung zu ersuchen.“
  * § 98 Abs 1 Satz 3: „Wurde die Zwangsverwaltung nur für Teile einer Liegenschaft bewilligt, so ist dies in der Anmerkung anzugeben.“
  * § 98 Abs 2: „Diese Anmerkung hat die Folge, dass die bewilligte Zwangsverwaltung gegen jeden späteren Erwerber der Liegenschaft durchgeführt werden kann.“
  * § 98 Abs 3: „Zugleich mit der Veranlassung der bücherlichen Anmerkung ist das Exekutionsgericht um den Vollzug der Zwangsverwaltung zu ersuchen.“
  * § 98 Abs 4 Satz 1: „Der Zwangsverwaltung steht nicht entgegen, dass der Verpflichtete nicht im öffentlichen Buch als Eigentümer der Liegenschaft eingetragen ist, wenn die Exekutionsbewilligung nach § 335 Abs. 1 im öffentlichen Buch angemerkt wurde.“
  * § 98 Abs 4 Satz 2: „Der betreibende Gläubiger sowie der Zwangsverwalter können um die bücherliche Eintragung des Eigentumsrechts des Verpflichteten ansuchen.“
* **§ 98a EO:**
  * § 98a Satz 1: „Die Bewilligung der Exekution ist dem betreibenden Gläubiger und dem Verpflichteten zuzustellen.“
  * § 98a Satz 2: „Ab Zustellung dieses Beschlusses an den Verpflichteten sind Rechtshandlungen des Verpflichteten, die die in Exekution gezogene Liegenschaft sowie deren Zubehör betreffen und die nicht zur ordentlichen Verwaltung gehören, den Gläubigern gegenüber unwirksam.“
  * § 98a Satz 3: „Auf diese Rechtsfolge ist hinzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 97 (31 Treffer; nur die ersten zehn gelesen, die übrigen 21 nicht gelesen), § 98 (7 Treffer, alle gelesen), § 98a (0 Treffer; das heißt nur, dass unter dieser Abfrage nichts verzeichnet ist). VwGH und VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 97, OGH **RS0002751** (`ECLI:AT:OGH0002:1974:RS0002751`, 5Ob132/74 (5Ob133/74); 3Ob15/79; 6Ob572/86; 3Ob208/88; 3Ob175/10x; 11Os71/13w; 6Ob126/22f; 2022-08-29): »Das Veräußerungs- und Belastungsverbot hindert die Verwertung einer Liegenschaft durch Zwangsverwaltung nicht.« Einordnung: Über den Wortlaut hinaus, der zu bücherlichen Lasten schweigt; im Ergebnis wie ohne Last (`wegenLast97`, `verbot97_unerheblich`).
* § 97, OGH **RS0105702** (`ECLI:AT:OGH0002:1996:RS0105702`, 5Ob2241/96m; 5Ob120/98b; 5Ob74/07d; 5Ob11/09t; 5Ob151/21y; 2021-09-28): »Immer dann, wenn das MRG eine besondere Art der Durchsetzung eines Titels vorsieht, ist ungeachtet der missverständlichen Aussage des § 37 Abs 3 Z 21 MRG, womit in Wahrheit nur eine Exekution nach § 19 AußStrG ausgeschaltet werden sollte, nicht die EO, sondern das Verfahren nach § 37 MRG - mit allen sich daraus ergebenden Besonderheiten - anzuwenden. Das gilt insbesondere für die Bestellung eines (Zwangs-)Verwalters nach § 6 Abs 2 MRG, soweit nicht schon ein Zwangsverwalter nach §§ 97 ff EO bestellt ist. Die Entscheidung hierüber ergeht mit Sachbeschluss. Dementsprechend steht für die Anfechtung der Abweisung eines Sachantrages gemäß § 37 Abs 3 Z 17 lit c MRG eine Rekursfrist von vier Wochen zur Verfügung.« Einordnung: Verwalter nach § 6 Abs 2 MRG, nicht modelliert.
* §§ 97 und 98, OGH **RS0114866** (`ECLI:AT:OGH0002:2001:RS0114866`, 1Ob23/01s; 1Ob182/01y; 3Ob180/01v; 3Ob14/08t; 1Ob21/08g; 2008-05-08): »Der Verpflichtete wird weder durch die Bewilligung der Zwangsverwaltung noch durch die Einführung des Zwangsverwalters geschäftsunfähig oder prozessunfähig. Von anhängigen Zivilverfahren ist der Zwangsverwalter zu verständigen. Es steht ihm frei, in diese an Stelle des Verpflichteten einzutreten.« Einordnung: Passt zu § 98a Satz 2, der nur Rechtshandlungen außerhalb der ordentlichen Verwaltung und nur den Gläubigern gegenüber unwirksam macht (`unwirksam98a`); Verständigung und Eintritt in Verfahren nicht modelliert.
* § 97, OGH **RS0123186** (`ECLI:AT:OGH0002:2008:RS0123186`, 3Ob240/07a; 2008-02-27): »Als Nutzungen einer Liegenschaft iSd § 119 Abs 2 EO werden jene Vorteile angesehen, die (nach Bearbeitung) aus der Sache nach ihrer wirtschaftlichen Bedeutung ohne Verringerung der Substanz gewonnen werden. Einkünfte iSd § 119 Abs 2 EO sind jene Vorteile, die man für den einem Anderen gestatteten Gebrauch einer Sache erhält, wie etwa Miet- und Pachtzinse, die nach Übergabe der Liegenschaft an den Zwangsverwalter erzielt werden.« Einordnung: Die Begriffe sind zu § 119 Abs 2 bestimmt; für § 97 Abs 2 als **Analogie** übernommen (`Ertrag97.nutzung`, `Ertrag97.einkuenfte`). Dass ein Vorteil, der die Substanz verringert, keine Nutzung ist, macht ihn nicht ‚ausgeschlossen‘; das Modell führt ihn nicht.
* § 97, OGH **RS0123187** (`ECLI:AT:OGH0002:2008:RS0123187`, 3Ob240/07a; 2008-02-27): »Erträgnisse aus einer Dienstbarkeit sind grundsätzlich als […] im Sinn der Bestimmungen über die Zwangsverwaltung anzusehen. Ob diese Erträgnisse ausreichend sind, um eine Zwangsverwaltung einzuleiten oder fortzuführen, ist von den tatsächlichen Gegebenheiten des Einzelfalls abhängig.« (ausgelassen: die Wendung ‚Erträgnisse der Liegenschaft‘ in inneren Anführungszeichen) Einordnung: Über den Wortlaut hinaus (siehe Spannungen, `erfasst97`).
* § 97, OGH **RS0002774** (`ECLI:AT:OGH0002:1959:RS0002774`, 3Ob476/59; 3Ob240/07a; 2008-02-27): »Keine Liegenschaftszwangsverwaltung gegen den mit einer fideikommissarischen Substitution belasteten Vorerben, wenn dem Pfandrecht der betreibenden Partei (aus einer Ersatzvornahme) ein Fruchtgenussrecht im bücherlichen Rang vorgeht.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen, `wegenLast97`).
* § 97, OGH **RS0121992** (`ECLI:AT:OGH0002:2007:RS0121992`, 3Ob18/07d; 2007-03-29): »Bedarf der Berechtigte aus einem Wohnungsgebrauchsrecht der Wohnung nicht oder nur teilweise, ist die Verwertung der dem Eigentümer dann erlaubten Nutzungen und Einkünfte iSd § 97 Abs 1 EO durch Zwangsverwaltung möglich.« Einordnung: Umfang der Nutzungen bei einem Wohnungsgebrauchsrecht; nicht modelliert (der Rechtssatz sagt nichts für den Fall, dass der Berechtigte die Wohnung ganz braucht).
* § 97, OGH **RS0121993** (`ECLI:AT:OGH0002:2007:RS0121993`, 3Ob18/07d; 2007-03-29): »Anlässlich der Bewilligung der Exekution durch Zwangsverwaltung ist deren Aussicht auf Erfolg idR nicht zu prüfen.« Einordnung: Die Aussicht auf Erfolg ist deshalb keine Eingabe von `bewilligung97`; Abs 4 (`abs4_97`) ist der Fall, in dem der Gläubiger sie bescheinigen muss.
* § 97, LG Eisenstadt (Gericht zweiter Instanz, nicht OGH) **RES0000108** (`ECLI:AT:LG00309:2006:RES0000108`, 13R288/05h; 2006-10-30): »1. Eine Zwangsverwaltung ist auch von Anteilen an Liegenschaften möglich. Die Bewilligung einer Zwangsverwaltung eines Anteils bildet gegenüber der Bewilligung der Zwangsverwaltung der gesamten Liegenschaft ein Minus. Ein Hälfteeigentümer kann die Zwangsverwaltung der gesamten Liegenschaft nur hinsichtlich seines Anteils bekämpfen. 2. Weder ein Veräußerungs- und Belastungsverbot noch ein Nachlegat hindert die Bewilligung der Zwangsverwaltung. Das trifft auch auf die fideikommissarische Substitution zu.« Einordnung: Bestätigt `Gegenstand97.anteil` (siehe Wortlautfragen) und `wegenLast97` für Verbot und Substitution ohne vorrangigen Fruchtgenuss; Anfechtung nicht modelliert.
* §§ 97 und 98, OGH **RS0120626** (`ECLI:AT:OGH0002:2006:RS0120626`, 1Ob151/05w; 2006-03-07): »Die Exekution auf einen Anspruch des Verpflichteten auf Herausgabe oder Leistung einer unbeweglichen Sache vollzieht sich in mehreren Etappen. Zunächst erfolgt gem den §§ 325 Abs 1, 294 ff EO die Pfändung des Herausgabeanspruchs, sodann wird gem §§ 325 Abs 2, 326, 303 ff EO der gepfändete Anspruch zur Einziehung überwiesen, und schließlich kommt es gem § 328 Abs 1 EO nach Eintritt der Fälligkeit des überwiesenen Anspruchs zur Übergabe der vom Drittschuldner zu leistenden unbeweglichen Sache an einen vom Gericht aus der Verwalterliste zu bestellenden Verwalter. Bei dieser […] handelt es sich jedoch nicht um eine Zwangsverwaltung im Sinn der §§ 97 ff EO. Das Gesetz regelt diese Verwaltung nicht, sodass auf die Tätigkeit dieses Verwalters die Vorschriften der §§ 158 ff EO über die vorläufige Verwaltung sinngemäß anzuwenden sind. Sodann beantragt der betreibende Gläubiger entweder eine Zwangsverwaltung, bei der er oder der Verwalter, dem die Liegenschaft iSd § 328 Abs 1 EO übergeben wurde, die bücherliche Eintragung des Eigentumsrechts des Verpflichteten erwirkt, oder er beantragt die Zwangsversteigerung der dem Verwalter übergebenen Liegenschaft, wobei es einer bücherlichen Eintragung des Verpflichteten nicht bedarf.« (ausgelassen: das Wort ‚Verwaltung‘ in inneren Anführungszeichen) Einordnung: Die Verwaltung nach § 328 ist keine Zwangsverwaltung (kein `Gegenstand97`); der Verwalter nach § 328 als Ansuchender über den Wortlaut des § 98 Abs 4 Satz 2 hinaus (siehe Spannungen, `ansuchen98`).
* § 98, OGH **RS0011254** (`ECLI:AT:OGH0002:1967:RS0011254`, 6Ob217/66; 7Ob100/70; 5Ob32/73; 6Ob548/77; 6Ob613/78; 3Ob45/01s; 3Ob69/26g; 2026-06-23): »Bei Beurteilung, ob die streitgegenständliche Liegenschaft vor oder nach Eintritt der Streitanhängigkeit veräußert wurde, ist nicht das Datum des Kaufvertrages noch jenes der Anmerkung der Rangordnung für die beabsichtigte Veräußerung, sondern nur das Datum der Einverleibung des Eigentums des Käufers maßgebend (vgl SZ 26/288).« Einordnung: Betrifft die Veräußerung während des Rechtsstreits (§ 234 ZPO), nicht § 98 Abs 2; für den späteren Erwerber nach § 98 Abs 2 rechnet das Modell nach dem Rang (RS0116628), ohne den Rechtssatz zu übertragen.
* § 98, OGH **RS0116628** (`ECLI:AT:OGH0002:2002:RS0116628`, 3Ob45/01s; 2002-07-18): »Erfolgt die Einverleibung des Eigentumsrechts des Käufers im Rang nach der Anmerkung der Zwangsverwaltung der Liegenschaft, tritt er als späterer Erwerber ex lege in die Rechtsstellung der vormals verpflichteten Partei als (neuer) Verpflichteter in das anhängige Verfahren ein. Dies erfordert die Richtigstellung der Parteienbezeichnung der verpflichteten Partei.« Einordnung: Der spätere Erwerber ist der im Rang nach der Anmerkung (`spaetererErwerber97`, `wirkung98`); Parteiwechsel nicht modelliert.
* § 98, OGH **RS0002238** (`ECLI:AT:OGH0002:1980:RS0002238`, 3Ob13/80; 1980-04-09): »Der Erwerber einer unter Zwangsverwaltung stehenden Liegenschaft, der nach Anmerkung der Zwangsverwaltung Eigentümer wurde, ist nicht legitimiert, die Verfahrenseinstellung zu beantragen.« Einordnung: Einstellungsantrag des Erwerbers, nicht modelliert.
* § 98, OGH **RS0002811** (`ECLI:AT:OGH0002:1957:RS0002811`, 7Ob566/56; 1957-01-23): »Die Verbücherung des Eigentums im Range der Anmerkung des Rückstellungsverfahrens führt nicht zur Löschung der mittlerweile erfolgten Anmerkung der Hypothekarklage, soferne sich die Klage auf eine der Anmerkung des Rückstellungsverfahrens vorangehende Hypothek bezieht.« Einordnung: Nicht einschlägig (Rückstellungsverfahren, Hypothekarklage).
* § 98, OGH **RS0000414** (`ECLI:AT:OGH0002:1957:RS0000414`, 7Ob562/56; 1957-01-16): »Zwangsverwaltung einer Liegenschaft zweier Verpflichteter wegen einer Forderung, die unter den über das Vermögen des einen Verpflichteten eröffneten Ausgleich fällt; Einantwortung des Nachlasses des einen Verpflichteten an den anderen vor Eröffnung des Ausgleichsverfahrens, jedoch Verbücherung der Einantwortungsurkunde erst nach Eröffnung des Ausgleichs - und Zwangsverwaltungsverfahrens.« Einordnung: Fallbeschreibung ohne Rechtssatz zum Text; nicht modelliert.

## Spannungen

### Keine Zwangsverwaltung gegen den Vorerben bei vorrangigem Fruchtgenussrecht
**Art:** Einschränkung

**Wortlaut:** § 97 Abs 1 EO: „Zugunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers die Zwangsverwaltung einer Liegenschaft, eines Superädifikats oder eines Baurechts des Verpflichteten bewilligt werden.“ (`NOR40234048`)

**Rechtsprechung:** OGH RS0002774, 3 Ob 476/59 (zuletzt 3 Ob 240/07a, 27. 2. 2008): »Keine Liegenschaftszwangsverwaltung gegen den mit einer fideikommissarischen Substitution belasteten Vorerben, wenn dem Pfandrecht der betreibenden Partei (aus einer Ersatzvornahme) ein Fruchtgenussrecht im bücherlichen Rang vorgeht.«

**Modell:** `wegenLast97` rechnet beide Sichten: Nach dem Wortlaut hindert keine bücherliche Last die Bewilligung (‚nicht geregelt‘), nach der Rechtsprechung schließt die Substitution mit vorrangigem Fruchtgenussrecht sie aus. `bewilligung97_last` zeigt den Unterschied (`bewilligungBeide97`: `offen`); Verbot und Substitution ohne vorrangigen Fruchtgenuss hindern nach beiden Sichten nicht (`verbot97_unerheblich`).

### Erträgnisse aus einer Dienstbarkeit sind Erträgnisse der Liegenschaft
**Art:** Ergänzung

**Wortlaut:** § 97 Abs 2 Satz 1 EO: „Durch Zwangsverwaltung wird auf die Nutzungen und Einkünfte des Exekutionsobjekts gegriffen.“ (`NOR40234048`)

**Rechtsprechung:** OGH RS0123187, 3 Ob 240/07a, 27. 2. 2008: »Ob diese Erträgnisse ausreichend sind, um eine Zwangsverwaltung einzuleiten oder fortzuführen, ist von den tatsächlichen Gegebenheiten des Einzelfalls abhängig.« Der erste Satz des Rechtssatzes ordnet die Erträgnisse aus einer Dienstbarkeit ‚grundsätzlich‘ den Erträgnissen der Liegenschaft zu (Wortlaut oben unter Rechtsprechung).

**Modell:** `erfasst97` rechnet beide Sichten: Ob Erträgnisse aus einer Dienstbarkeit Nutzungen oder Einkünfte des Exekutionsobjekts sind, sagt der Wortlaut nicht (`offen`); nach der Rechtsprechung sind sie erfasst. `erfasst97_beispiele` zeigt den Unterschied.

### Auch der Verwalter nach § 328 erwirkt die Eintragung des Eigentums des Verpflichteten
**Art:** Ergänzung

**Wortlaut:** § 98 Abs 4 Satz 2 EO: „Der betreibende Gläubiger sowie der Zwangsverwalter können um die bücherliche Eintragung des Eigentumsrechts des Verpflichteten ansuchen.“ (`NOR40233604`)

**Rechtsprechung:** OGH RS0120626, 1 Ob 151/05w, 7. 3. 2006: »Sodann beantragt der betreibende Gläubiger entweder eine Zwangsverwaltung, bei der er oder der Verwalter, dem die Liegenschaft iSd § 328 Abs 1 EO übergeben wurde, die bücherliche Eintragung des Eigentumsrechts des Verpflichteten erwirkt, oder er beantragt die Zwangsversteigerung der dem Verwalter übergebenen Liegenschaft, wobei es einer bücherlichen Eintragung des Verpflichteten nicht bedarf.«

**Modell:** `ansuchen98` rechnet beide Sichten: Den Verwalter nach § 328 nennt Satz 2 nicht (‚nicht geregelt‘), nach der Rechtsprechung erwirkt er die Eintragung (`besteht`). `ansuchen98_beispiele` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Liegenschaftsanteil (§ 97 Abs 1):** Abs 1 nennt Liegenschaft, Superädifikat und Baurecht, nicht den Anteil; § 99 Abs 2 Satz 3 setzt die Zwangsverwaltung eines Liegenschaftsanteils voraus (LG Eisenstadt RES0000108 ebenso). `Gegenstand97.anteil` ist darum ein Gegenstand der Zwangsverwaltung; die Bewilligung unterscheidet die Gegenstände nicht.
* **Nur die Ausfertigung (§ 97 Abs 3):** Der Text erlässt die Vorlage einer Ausfertigung des Exekutionstitels, nicht die Bestätigung der Vollstreckbarkeit nach § 54 Abs 3; das Modell bleibt beim Wortlaut (`urkunde97`). Ein Pfandrecht ‚an der Liegenschaft‘: Ob die Regel auch für ein Pfandrecht an einem Anteil, Baurecht oder Superädifikat gilt, sagt der Text nicht (`offen`, wo es das Ergebnis ändert).
* **Bezugstag und Ende des ‚letzten Jahres‘ (§ 97 Abs 4):** Ob das Jahr vom Antrag oder von der Bewilligung zurück zählt, sagt der Text nicht: `abs4_97` rechnet beide, wo sie abweichen `offen`. Ob eine Einstellung genau ein Jahr vor dem Bezugstag (am Jahrestag, `Datum.plusJahre`) noch ‚innerhalb des letzten Jahres‘ liegt, ist eine Frage der Zählweise: `offen`. Das Jahr ist keine Frist für eine Prozesshandlung; ein Jahrestag an einem Samstag, Sonntag oder Feiertag wird darum nicht verschoben (`abs4_97_feiertag`).
* **‚Ab Zustellung‘ (§ 98a Satz 2):** Eine Rechtshandlung am Tag der Zustellung kann vor oder nach der Zustellung liegen; die Uhrzeit ist keine Eingabe: `offen` (`unwirksam98a_beispiele`).
* **‚Liegenschaft‘ in §§ 98 und 98a mit § 131 (Anteil, Superädifikat, Baurecht):** Abs 2 nennt nur den ‚späteren Erwerber der Liegenschaft‘. § 97 Abs 1 nennt das Baurecht neben der Liegenschaft, den Anteil gar nicht; für die Zwangsverwaltung ordnet § 131 (wie § 96 für die Pfandrechtsbegründung) die Anwendung auf Anteile, Superädifikate und Baurechte an, ‚soweit das Gesetz nichts anderes bestimmt‘. Ob § 98 mit seinem Wort ‚Liegenschaft‘ (Abs 2, und § 98a) etwas anderes bestimmt, sagt der Text nicht. Das Modell rechnet die Frage nicht hier, sondern einheitlich über `liegenschaft131`: die Wertung, ob das Gesetz anderes bestimmt, ist Eingabe ohne Voreinstellung von `anmerkung98`, `wirkung98`, `unwirksam98a` und `Wirkung102.vorrang104`; `nein` gibt den Ausgang für die Liegenschaft, `ja` ‚nicht geregelt‘, `offen` dort `offen`, wo bei der Liegenschaft etwas gilt. Das rechnet für alle Eingaben wie `Einstellung128.verweis131` (`Einstellung128.liegenschaft131_wie_verweis131`, `Einstellung128.wirkung98_wie_131`) und wie `Versteigerung133.liegenschaft238`. Das Superädifikat bleibt bei seinen eigenen Regeln: die Anmerkung und ihre Wirkung gegen Erwerber nach § 102 (‚nicht geregelt‘ in `anmerkung98` und `wirkung98`), der Vorrang nach § 104 Abs 2; die Unwirksamkeit nach § 98a rechnet für das Superädifikat über § 131, weil § 102 sie nicht eigens regelt. Bei der Pfandrechtsbegründung nennt § 89 Abs 3 Satz 2 den Anteil ausdrücklich, das Baurecht erfasst § 96 (`Pfandrecht88.wirkung89_gegen_98`).
* **Hinweis (§ 98a Satz 3):** Der Text nennt keine Folge eines fehlenden Hinweises; die Unwirksamkeit nach Satz 2 hängt nicht an ihm (`unwirksam98a` liest ihn nicht), der fehlende Hinweis ist ein Mangel des Beschlusses (`mangel98a`).

## Befunde

* **Gemeinsame Grundtypen (`Gegenstand97`, `buecherlich97`, `Last97`, `Einleitung97`, `spaetererErwerber97`):** für die zwangsweise Pfandrechtsbegründung (`EO.Pfandrecht88`, `EO.Weiterer94`) und die übrigen Bestimmungen der Zwangsverwaltung.
* **Bewilligung (`bewilligung97_beispiele`, `bewilligung97_last`, `verbot97_unerheblich`):** Auf Antrag des betreibenden Gläubigers und bei vollstreckbarer Geldforderung `besteht` die Befugnis; ein anderer Anstoß bleibt `offen` wie in `Antraege50.bewilligungAuf54`. Ein Veräußerungs- und Belastungsverbot ändert für alle Eingaben nichts; die Substitution mit vorrangigem Fruchtgenuss schließt nach der Rechtsprechung aus.
* **Einstellung im letzten Jahr (`abs4_97_grenzen`, `abs4_97_feiertag`):** Einstellung am 1. 3. 2025 mangels Erträgnissen, ohne Bescheinigung: Bewilligung am 28. 2. 2026 ausgeschlossen, am 1. 3. 2026 `offen`, am 2. 3. 2026 ‚nicht geregelt‘. Antrag am 28. 2., Bewilligung am 2. 3.: `offen` (Bezugstag).
* **Abgleich mit `Antraege50.urkunde54` (`urkunde97_wie_54`, `urkunde97_beispiele`):** Ohne rechtskräftiges Pfandrecht rechnet § 97 Abs 3 für alle Eingaben wie § 54 Abs 3; mit Pfandrecht an der Liegenschaft entfällt die Ausfertigung, nicht die Bestätigung der Vollstreckbarkeit.
* **Abgleich mit `Zustaendigkeit5b.gerichte5b` (`ersuchenAnmerkung98_nach_5b`, `vollzugsersuchen98_nach_5b`):** Ist das Bewilligungsgericht nach § 5b Abs 1 das Buchgericht, braucht es nie um die Anmerkung zu ersuchen (für alle Gerichte); um den Vollzug ersucht es genau dann, wenn die Liegenschaft nicht im Sprengel des Buchgerichts liegt (wie § 6a).
* **Späterer Erwerber nach dem Rang (`wirkung98_ohne_rangordnung`, `wirkung98_beispiele`):** Ohne Rangordnung wirkt die Zwangsverwaltung gegen den Erwerber genau dann, wenn seine Eingabe später eingelangt ist als das Ersuchen um die Anmerkung (für alle Zeitpunkte); eine vorher angemerkte Rangordnung für die Veräußerung schützt ihn, wenn er innerhalb ihrer Frist einverleibt wird. Beim Baurecht und beim Anteil rechnet die Wirkung über § 131 mit der Wertung als Eingabe (`liegenschaft131_beispiele`, `wirkung98_beispiele`): ohne andere Bestimmung wie bei der Liegenschaft, sonst ‚nicht geregelt‘, bei offener Frage `offen`.
* **Unwirksamkeit ab Zustellung (`unwirksam98a_ab_zustellung`, `unwirksam98a_beispiele`):** Nach dem Tag der Zustellung ist jede nicht ordentliche Rechtshandlung über die Liegenschaft den Gläubigern gegenüber unwirksam (für alle Tage); am Tag der Zustellung `offen`, davor ‚nicht geregelt‘. Bei Anteil, Superädifikat und Baurecht gilt das, wenn das Gesetz nichts anderes bestimmt (Wertung `nein`), für alle Tage ebenso.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚bedarf es … nicht‘, ‚steht nicht entgegen‘) oder notwendige Bedingung verfehlt (‚setzt … voraus‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`; der Rang im Grundbuch als Zeitpunkt des Einlangens (Zahl, wie `GBG.Rangordnung`). Das ‚letzte Jahr‘ rechnet mit `Datum.plusJahre` (Klemmregel am Monatsende).

## Mutationstest

Nachlauf nach dem Review (20. Dezember 2026, `tools/mutiere.py --def wirkung98`, `-j 1`): `wirkung98` gibt seitdem beim Baurecht und beim Anteil `offen` statt `besteht` (§ 98 Abs 2 nennt nur die Liegenschaft). 2 Mutanten, 0 gültig, 2 ungültig (vertauschte Argumente verschiedenen Typs, ein Wert außerhalb von `Ausgang`; nachgeprüft, kein Abbruch). Handmutanten (Kopien unter `~/scratch/eo/tmp-Zwangsverwaltung97/fix2/`): Liegenschaft `offen`, Superädifikat `besteht`, Baurecht und Anteil `besteht` (die frühere Fassung) oder ‚nicht geregelt‘, ohne Prüfung des Rangs: 5 Mutanten, alle getötet (`wirkung98_ohne_rangordnung`, `wirkung98_beispiele`).

Zweiter Lauf (voll, nach der neuen Eingabe für das Objekt des Verpflichteten in `bewilligung97`; `tools/mutiere.py` mit `-j 1`): 74 Mutanten, 59 gültig, 57 getötet, 2 überlebt, 15 ungültig. Beide Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚und‘ in `bewilligung97` (kommutativ) und vertauschte Sichten in `erfasstBeide97` (`Zustaendigkeit5b.beide5b` ist symmetrisch). `wegenLast97`, `erfasst97`, `ansuchen98` und `bewilligungBeide97` haben keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Zwangsverwaltung97/hand/`), alle getötet: in `wegenLast97` die Substitution ohne vorrangigen Fruchtgenuss, ‚nicht geregelt‘ statt `ausgeschlossen`, die Sicht Wortlaut statt Rechtsprechung, ein zusätzliches Hindernis durch das Veräußerungs- und Belastungsverbot (getötet von `verbot97_unerheblich`); in `erfasst97` die Dienstbarkeit nach dem Wortlaut `besteht` und nach der Rechtsprechung `offen`, das Unternehmen ohne Forst- oder Landwirtschaft `besteht`, die Nutzung ‚nicht geregelt‘; in `ansuchen98` der Verwalter nach § 328 nach der Rechtsprechung ‚nicht geregelt‘, ein anderer `besteht`, der Zwangsverwalter ‚nicht geregelt‘; in `bewilligungBeide97` und `erfasstBeide97` zweimal die Sicht Rechtsprechung: 13 Mutanten, alle getötet (`bewilligung97_last`, `erfasst97_beispiele`, `ansuchen98_beispiele`, `verbot97_unerheblich`).

Erster Lauf (`-j 1`, vor der neuen Eingabe): 71 Mutanten, 58 gültig, 56 getötet, 2 überlebt, 13 ungültig; die Überlebenden waren die vertauschten Sichten in `bewilligungBeide97` und `erfasstBeide97` (gleichwertig).

Nachlauf in Paket 9 (‚Liegenschaft‘ über § 131: neue gemeinsame Rechnung `liegenschaft131`, die Wertung, ob das Gesetz anderes bestimmt, als Eingabe von `anmerkung98`, `wirkung98` und `unwirksam98a`), `--def` für diese vier Definitionen, `-j 1`: 18 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 6 ungültig (Fehler in einer Definition).

## Nicht modelliert

Nicht abgebildet sind die Anmerkung der Exekutionsbewilligung nach § 335 Abs 1 (hier Eingabe), die Rechtsfolgen der Zwangsverwaltung im Einzelnen (§§ 99 bis 105: `EO.Bestellung99`, `EO.Wirkung102`), der Parteiwechsel auf den späteren Erwerber (RS0116628), die Verwaltung nach § 6 Abs 2 MRG (RS0105702) und nach § 328 (RS0120626), der Umfang der Nutzungen bei einem Wohnungsgebrauchsrecht (RS0121992) und die Stellung des Verpflichteten in anderen Verfahren (RS0114866).

Alle Stellen der §§ 97, 98 und 98a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97, 98, 98a EO, OGH RS0002751, RS0002774, RS0123187, RS0116628, RS0120626 | `bewilligung97_last`, `verbot97_unerheblich`, `urkunde97_wie_54`, `vollzugsersuchen98_nach_5b`, `wirkung98_ohne_rangordnung`, `unwirksam98a_ab_zustellung`

namespace AustrianLawLean.EO.Zwangsverwaltung97

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Antraege50 (Anstoss54 Titel54 Urkunde54)
open AustrianLawLean.EO.Exekutionstitel1 (Ort2)

/-! ## Gemeinsame Grundtypen (§§ 88 bis 105) -/

/-- Das Exekutionsobjekt der zwangsweisen Pfandrechtsbegründung und der Zwangsverwaltung (§ 88, § 97 Abs 1). Gemeinsamer Typ für §§ 88 bis 105. -/
inductive Gegenstand97 where
  /-- Eine Liegenschaft. -/
  | liegenschaft
  /-- Ein Liegenschaftsanteil; das Feld sagt, ob mit ihm Wohnungseigentum verbunden ist (§ 99 Abs 2 Satz 3). -/
  | anteil (wohnungseigentum : Bool)
  /-- Ein Superädifikat. -/
  | superaedifikat
  /-- Ein Baurecht. -/
  | baurecht
  deriving DecidableEq, Repr

/-- Steht das Exekutionsobjekt im öffentlichen Buch? Liegenschaft und Anteil im Grundbuch, das Baurecht in seiner Baurechtseinlage; das Superädifikat nicht (an die Stelle der bücherlichen Eintragung tritt das Protokoll über die pfandweise Beschreibung, §§ 91 ff, § 102 Abs 2).
    * Keine Stelle des Gesetzes; Baustein für § 89 Abs 1, § 91 Abs 1 und § 98 Abs 1. -/
def buecherlich97 : Gegenstand97 → Bool
  | .superaedifikat => false
  | _ => true

/-- Eine bücherliche Last oder Beschränkung, nach der die Rechtsprechung fragt, ob sie die Exekution auf das Objekt hindert (OGH RS0002751, RS0002774; LG Eisenstadt RES0000044, RES0000108). Gemeinsamer Typ für §§ 88 und 97. -/
inductive Last97 where
  /-- Keine solche Last. -/
  | keine
  /-- Ein Veräußerungs- und Belastungsverbot. -/
  | veraeusserungsBelastungsverbot
  /-- Eine Gütergemeinschaft. -/
  | guetergemeinschaft
  /-- Eine fideikommissarische Substitution (der Verpflichtete ist Vorerbe); das Feld sagt, ob dem Pfandrecht des betreibenden Gläubigers ein Fruchtgenussrecht im bücherlichen Rang vorgeht. -/
  | substitution (fruchtgenussVorrangig : Bool)
  deriving DecidableEq, Repr

/-- Die bewilligte Zwangsverwaltung, soweit §§ 97 bis 105 an sie anknüpfen: das Exekutionsobjekt, der Tag der Bewilligung, der Tag der Zustellung der Bewilligung an den Verpflichteten (noch nicht zugestellt: `none`) und der Rang der Anmerkung der Zwangsverwaltung als Zeitpunkt des Einlangens des Ersuchens beim Buchgericht (§ 29 GBG, wie `GBG.Rangordnung`; noch nicht angemerkt oder ein Superädifikat: `none`). Gemeinsamer Typ für §§ 97 bis 105; Tatsachen, keine Voreinstellungen. -/
structure Einleitung97 where
  /-- Das Exekutionsobjekt. -/
  gegenstand : Gegenstand97
  /-- Der Tag der Bewilligung. -/
  bewilligung : KalenderTag
  /-- Der Tag der Zustellung der Bewilligung an den Verpflichteten. -/
  zustellungVerpflichteter : Option KalenderTag
  /-- Der Rang der Anmerkung (Zeitpunkt des Einlangens). -/
  anmerkung : Option Nat
  deriving DecidableEq, Repr

/-- Sind die Tage der Einleitung möglich? Eine Zustellung der Bewilligung vor dem Tag der Bewilligung ist unmöglich.
    * Keine Stelle des Gesetzes; Baustein für unmögliche Eingaben. -/
def Einleitung97.moeglich (e : Einleitung97) : Bool :=
  match e.zustellungVerpflichteter with
  | some z => decide (e.bewilligung.val.toTag ≤ z.val.toTag)
  | none => true

/-- Ist der Erwerber ein späterer Erwerber? Seine Eintragung hat einen späteren Rang als die eigene Eintragung (Anmerkung oder Pfandrecht): der Rang des Erwerbers nach `GBG.Rangordnung.rang` (mit einer für die Veräußerung angemerkten Rangordnung der Rang des Ansuchens um sie, wenn die Eingabe innerhalb ihrer Frist einlangt), verglichen mit `GBG.Rangordnung.geht_vor`. Gleicher Rang ist nicht später. Der Rang entscheidet, nicht der Tag des Kaufvertrags (OGH RS0116628: ‚im Rang nach der Anmerkung‘).
    * Keine Stelle des Gesetzes; Baustein für § 89 Abs 3 Satz 2 und § 98 Abs 2. -/
def spaetererErwerber97 (rangEigen : Nat) (rangordnung : Option GBG.Rangordnung.Anmerkung) (erwerbEingelangt : Nat) : Bool :=
  GBG.Rangordnung.geht_vor rangEigen (GBG.Rangordnung.rang rangordnung erwerbEingelangt)

/-! ## Bewilligung (§ 97 Abs 1 und 4) -/

/-- **§ 97 Abs 1 mit der Rechtsprechung (je Sicht):** Schließt die bücherliche Last die Bewilligung aus? Nach dem **Wortlaut** sagt § 97 zu keiner Last etwas (‚nicht geregelt‘). Nach der **Rechtsprechung** hindern das Veräußerungs- und Belastungsverbot (OGH RS0002751) und die fideikommissarische Substitution (LG Eisenstadt RES0000108) nicht (‚nicht geregelt‘, wie ohne Last); gegen den Vorerben, dessen Liegenschaft mit einer Substitution belastet ist, gibt es keine Zwangsverwaltung, wenn dem Pfandrecht des Gläubigers ein Fruchtgenussrecht im Rang vorgeht (OGH RS0002774): `ausgeschlossen`. Zur Gütergemeinschaft sagt kein gelesener Rechtssatz etwas.
    * @key p97/abs1 -/
def wegenLast97 (s : Sicht5b) (l : Last97) : Ausgang :=
  match s, l with
  | .rechtsprechung, .substitution true => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Warum die frühere Zwangsverwaltung eingestellt wurde (§ 97 Abs 4). -/
inductive Einstellung97 where
  /-- Weil Erträgnisse zur Befriedigung der betreibenden Gläubiger überhaupt nicht oder doch innerhalb eines Jahres nicht zu erwarten sind. -/
  | keineErtraegnisse
  /-- Aus einem anderen Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **§ 97 Abs 4 (letztes Jahr, ein Bezugstag):** Liegt die Einstellung ‚innerhalb des letzten Jahres‘ vor dem Bezugstag? Einstellung nach dem Bezugstag: `nein`; vor dem Tag ein Jahr nach der Einstellung (`Datum.plusJahre`): `ja`; genau an diesem Jahrestag: `offen` (Zählweise); danach `nein`. Keine Verschiebung an freien Tagen (das Jahr ist keine Frist für eine Prozesshandlung).
    * @key p97/abs4 -/
def innerhalbJahr97 (einstellung bezug : KalenderTag) : Wertung :=
  let j := (Datum.plusJahre einstellung.val 1).toTag
  if bezug.val.toTag < einstellung.val.toTag then .nein
  else if bezug.val.toTag < j then .ja
  else if bezug.val.toTag = j then .offen
  else .nein

/-- **§ 97 Abs 4:** Steht die frühere Einstellung der Bewilligung entgegen? Die Einstellung (keine: `none`) mit Tag und Grund, der Tag des Antrags und der Bewilligung und die Bescheinigung des Gläubigers, dass Erträgnisse zu erwarten sind (Wertung). Liegt die Einstellung mangels Erträgnissen innerhalb des letzten Jahres, ‚setzt die Bewilligung … voraus‘, dass der Gläubiger bescheinigt (notwendige Bedingung: ohne Bescheinigung `ausgeschlossen`, mit ihr ‚nicht geregelt‘). Ob das Jahr vom Antrag oder von der Bewilligung zurück zählt, sagt der Text nicht: beide gerechnet, wo sie abweichen `offen` (außer die Bescheinigung liegt vor). Ohne Einstellung, aus anderem Grund oder früher: ‚nicht geregelt‘. Bewilligung vor dem Antrag: `none`.
    * @key p97/abs4 -/
def abs4_97 (einstellung : Option (KalenderTag × Einstellung97)) (antrag bewilligung : KalenderTag) (bescheinigt : Wertung) :
    Option Ausgang :=
  if bewilligung.val.toTag < antrag.val.toTag then none
  else match einstellung with
    | some (t, .keineErtraegnisse) =>
      let wa := innerhalbJahr97 t antrag
      let wb := innerhalbJahr97 t bewilligung
      let innerhalb := if wa = wb then wa else Wertung.offen
      some (match innerhalb with
        | .nein => .nichtGeregelt
        | .ja => notwendigeBedingung bescheinigt
        | .offen => if bescheinigt = .ja then .nichtGeregelt else .offen)
    | _ => some .nichtGeregelt

/-- **§ 97 Abs 1 und 4 (je Sicht):** Kann die Zwangsverwaltung bewilligt werden? ‚kann auf Antrag des betreibenden Gläubigers … bewilligt werden‘: der Anstoß nach `Antraege50.bewilligungAuf54` (anderer Anstoß `offen` wie dort), dann die Befugnis bei vollstreckbarer Geldforderung und einem Objekt ‚des Verpflichteten‘ (je eine Wertung, Kleene-‚und‘: `besteht`; ist der Verpflichtete nicht als Eigentümer eingetragen, siehe `eigentum98`). Die Last (`wegenLast97`) und die Voraussetzung des Abs 4 (`abs4_97`) schließen aus; ein offener Abs 4 macht eine bestehende Befugnis `offen`. Das Exekutionsobjekt (Liegenschaft, Anteil, Superädifikat, Baurecht) unterscheidet die Bewilligung nicht. Die Aussicht auf Erfolg ist außer nach Abs 4 nicht zu prüfen (OGH RS0121993) und keine Eingabe.
    * @key p97/abs1
    * @key p97/abs4 -/
def bewilligung97 (s : Sicht5b) (a : Anstoss54) (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (l : Last97)
    (abs4 : Ausgang) : Ausgang :=
  if abs4 = .ausgeschlossen ∨ wegenLast97 s l = .ausgeschlossen then .ausgeschlossen
  else match Antraege50.bewilligungAuf54 a with
    | .besteht =>
      let b := folgeWenn (Wertung.und vollstreckbareGeldforderung objektDesVerpflichteten)
      if b = .besteht ∧ abs4 = .offen then .offen else b
    | x => x

/-- **§ 97 Abs 1 und 4 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p97/abs1 -/
def bewilligungBeide97 (a : Anstoss54) (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (l : Last97) (abs4 : Ausgang) :
    Ausgang :=
  beide5b (bewilligung97 .wortlaut a vollstreckbareGeldforderung objektDesVerpflichteten l abs4)
    (bewilligung97 .rechtsprechung a vollstreckbareGeldforderung objektDesVerpflichteten l abs4)

/-! ## Erfasste Erträgnisse (§ 97 Abs 2) -/

/-- Ein Ertrag des Exekutionsobjekts (§ 97 Abs 2). -/
inductive Ertrag97 where
  /-- Nutzungen: Vorteile aus der Sache ohne Verringerung der Substanz (OGH RS0123186, zu § 119 Abs 2). -/
  | nutzung
  /-- Einkünfte: Entgelt für den einem anderen gestatteten Gebrauch, etwa Miet- und Pachtzinse (OGH RS0123186, zu § 119 Abs 2). -/
  | einkuenfte
  /-- Einkünfte aus einem auf der Liegenschaft betriebenen Unternehmen; das Feld sagt, ob es eine Forst- oder Landwirtschaft ist. -/
  | unternehmen (forstOderLandwirtschaft : Bool)
  /-- Erträgnisse aus einer Dienstbarkeit. -/
  | dienstbarkeit
  deriving DecidableEq, Repr

/-- **§ 97 Abs 2 (je Sicht):** Wird der Ertrag durch die Zwangsverwaltung erfasst? Satz 1: Nutzungen und Einkünfte `besteht`. Satz 2: Einkünfte aus einer auf der Liegenschaft betriebenen Forst- oder Landwirtschaft ‚auch‘ (`besteht`); zu Einkünften aus einem anderen Unternehmen sagt der Text nichts. Erträgnisse aus einer Dienstbarkeit: Wortlautfrage (`offen`) nach dem **Wortlaut**; nach der **Rechtsprechung** grundsätzlich erfasst (OGH RS0123187).
    * @key p97/abs2/satz1
    * @key p97/abs2/satz2 -/
def erfasst97 (s : Sicht5b) : Ertrag97 → Ausgang
  | .nutzung => .besteht
  | .einkuenfte => .besteht
  | .unternehmen true => .besteht
  | .unternehmen false => .nichtGeregelt
  | .dienstbarkeit => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .besteht

/-- **§ 97 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p97/abs2/satz1 -/
def erfasstBeide97 (e : Ertrag97) : Ausgang :=
  beide5b (erfasst97 .wortlaut e) (erfasst97 .rechtsprechung e)

/-! ## Urkunden (§ 97 Abs 3) -/

/-- **§ 97 Abs 3 mit § 54 Abs 3:** Ist die Urkunde dem Antrag auf Zwangsverwaltung anzuschließen? Grundregel `Antraege50.urkunde54`. Ist für die Forderung schon ein Pfandrecht an der Liegenschaft rechtskräftig begründet (Tatsache), ‚bedarf es der Vorlage einer Ausfertigung des Exekutionstitels nicht‘ (`ausgeschlossen`); die Bestätigung der Vollstreckbarkeit nennt Abs 3 nicht (Grundregel). Bei einem anderen Exekutionsobjekt als der Liegenschaft ist offen, ob Abs 3 gilt: `offen`, wo die Grundregel die Ausfertigung verlangt.
    * @key p97/abs3 -/
def urkunde97 (g : Gegenstand97) (pfandrechtRechtskraeftig : Bool) (o : Ort2) (t : Titel54) (selbstAusgestellt inhaltAufgenommen : Bool)
    (u : Urkunde54) : Ausgang :=
  let regel := Antraege50.urkunde54 o t selbstAusgestellt inhaltAufgenommen u
  if pfandrechtRechtskraeftig ∧ u = .ausfertigung then
    match g with
    | .liegenschaft => .ausgeschlossen
    | _ => if regel = .ausgeschlossen then .ausgeschlossen else .offen
  else regel

/-! ## ‚Liegenschaft‘ und § 131 -/

/-- **§ 131 (gemeinsame Rechnung):** Der Ausgang einer Bestimmung, die nur die Liegenschaft nennt, für den Gegenstand. Bei der Liegenschaft der Ausgang selbst. Beim Anteil, beim Superädifikat und beim Baurecht gilt die Bestimmung nach § 131, ‚soweit das Gesetz nichts anderes bestimmt‘ (Wertung, Eingabe ohne Voreinstellung): bestimmt es nichts anderes, der Ausgang für die Liegenschaft; bestimmt es anderes, nicht geregelt; offen: `offen`, außer die Bestimmung sagt auch bei der Liegenschaft nichts. Rechnet für alle Eingaben wie `Einstellung128.verweis131` (`Einstellung128.liegenschaft131_wie_verweis131`); die Versteigerung rechnet ebenso über § 238 (`Versteigerung133.liegenschaft238`). Wo eine Bestimmung das Superädifikat eigens regelt (§ 102, § 104 Abs 2), ruft das Modell die Rechnung für das Superädifikat nicht auf.
    * Keine Stelle der §§ 97 bis 98a; gemeinsame Rechnung für § 131 (Stelle in `EO.Einstellung128`). -/
def liegenschaft131 (andersBestimmt : Wertung) (g : Gegenstand97) (fuerLiegenschaft : Ausgang) : Ausgang :=
  match g with
  | .liegenschaft => fuerLiegenschaft
  | _ =>
    match andersBestimmt with
    | .nein => fuerLiegenschaft
    | .ja => .nichtGeregelt
    | .offen => if fuerLiegenschaft = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Anmerkung der Zwangsverwaltung (§ 98 Abs 1 bis 3) -/

/-- **§ 98 Abs 1 Satz 1:** Hat das Bewilligungsgericht von Amts wegen die bücherliche Anmerkung der Zwangsverwaltung anzuordnen? Bei der Liegenschaft `besteht`. Beim Anteil und beim Baurecht (im öffentlichen Buch, `buecherlich97`) über § 131 (`liegenschaft131`, ob das Gesetz anderes bestimmt, ist Eingabe). Beim Superädifikat sagt § 98 nichts (die Anmerkung im Protokoll regelt § 102 Abs 2).
    * @key p98/abs1/satz1 -/
def anmerkung98 (andersBestimmt : Wertung) (g : Gegenstand97) : Ausgang :=
  if buecherlich97 g then liegenschaft131 andersBestimmt g .besteht else .nichtGeregelt

/-- Was die Anmerkung angeben soll (§ 98 Abs 1 Satz 1 und 3). -/
inductive Angabe98 where
  /-- Den betreibenden Gläubiger. -/
  | glaeubiger
  /-- Die betriebene Forderung. -/
  | forderung
  /-- Dass die Zwangsverwaltung nur für Teile der Liegenschaft bewilligt wurde. -/
  | teile
  deriving DecidableEq, Repr

/-- Die Angaben der angeordneten Anmerkung (Tatsachen). -/
structure Inhalt98 where
  /-- Der betreibende Gläubiger ist angegeben. -/
  glaeubiger : Bool
  /-- Die betriebene Forderung ist angegeben. -/
  forderung : Bool
  /-- Die Bewilligung nur für Teile ist angegeben. -/
  teile : Bool
  deriving DecidableEq, Repr

/-- **§ 98 Abs 1 Satz 1 und 3:** Die fehlenden Angaben der Anmerkung: Gläubiger und Forderung immer, die Teile, wenn die Zwangsverwaltung nur für Teile der Liegenschaft bewilligt wurde (Tatsache). Eine Rechtsfolge fehlender Angaben nennt § 98 nicht.
    * @key p98/abs1/satz1
    * @key p98/abs1/satz3 -/
def fehlend98 (nurTeile : Bool) (i : Inhalt98) : List Angabe98 :=
  (if i.glaeubiger then [] else [.glaeubiger]) ++ (if i.forderung then [] else [.forderung]) ++
    (if nurTeile && !i.teile then [.teile] else [])

/-- **§ 98 Abs 1 Satz 2:** Hat das Bewilligungsgericht das Grundbuchsgericht (Gerichte als Nummern ihrer Sprengel wie in `Zustaendigkeit5b`) um die Anmerkung zu ersuchen? Bei einem Objekt im öffentlichen Buch, wenn es ‚nicht auch Grundbuchsgericht‘ ist: `besteht`; sonst sagt Satz 2 nichts.
    * @key p98/abs1/satz2 -/
def ersuchenAnmerkung98 (g : Gegenstand97) (bewilligungsgericht grundbuchsgericht : Nat) : Ausgang :=
  if buecherlich97 g ∧ bewilligungsgericht ≠ grundbuchsgericht then .besteht else .nichtGeregelt

/-- **§ 98 Abs 3 mit § 6a Abs 1:** Ist das Exekutionsgericht zugleich mit der Veranlassung der Anmerkung um den Vollzug zu ersuchen? Bei einem Objekt im öffentlichen Buch wie `Zustaendigkeit5b.ersuchen6a` (ein Ersuchen, wenn das Exekutionsgericht ein anderes ist als das Bewilligungsgericht); ohne bücherliche Anmerkung (Superädifikat) sagt Abs 3 nichts.
    * @key p98/abs3 -/
def vollzugsersuchen98 (g : Gegenstand97) (bewilligungsgericht exekutionsgericht : Nat) : Ausgang :=
  if buecherlich97 g then Zustaendigkeit5b.ersuchen6a bewilligungsgericht exekutionsgericht else .nichtGeregelt

/-! ## Wirkung gegen spätere Erwerber und nicht eingetragener Verpflichteter (§ 98 Abs 2 und 4) -/

/-- **§ 98 Abs 2:** Kann die Zwangsverwaltung gegen den Erwerber durchgeführt werden? Die Anmerkung hat die Folge, dass die Zwangsverwaltung ‚gegen jeden späteren Erwerber der Liegenschaft durchgeführt werden kann‘: bei einer Liegenschaft, angemerkt und der Erwerber später im Rang (`spaetererErwerber97`; mit einer für die Veräußerung angemerkten Rangordnung, keine: `none`), `besteht`. Abs 2 nennt nur die Liegenschaft, § 97 Abs 1 daneben das Baurecht, und § 131 überträgt die Bestimmungen über die Zwangsverwaltung auf Baurecht und Anteil nur, ‚soweit das Gesetz nichts anderes bestimmt‘: Ob Abs 2 mit dem Wort ‚Liegenschaft‘ beim Baurecht und beim Liegenschaftsanteil anderes bestimmt, ist Eingabe (Wertung): gerechnet über `liegenschaft131`. Zu früheren Erwerbern, ohne Anmerkung und beim Superädifikat (§ 102 Abs 3) sagt Abs 2 nichts.
    * @key p98/abs2 -/
def wirkung98 (andersBestimmt : Wertung) (e : Einleitung97) (rangordnung : Option GBG.Rangordnung.Anmerkung) (erwerbEingelangt : Nat) :
    Ausgang :=
  match e.anmerkung with
  | some r =>
    if spaetererErwerber97 r rangordnung erwerbEingelangt then
      if e.gegenstand = .superaedifikat then .nichtGeregelt else liegenschaft131 andersBestimmt e.gegenstand .besteht
    else .nichtGeregelt
  | none => .nichtGeregelt

/-- **§ 98 Abs 4 Satz 1:** Steht der Zwangsverwaltung entgegen, dass der Verpflichtete nicht als Eigentümer eingetragen ist? Nicht eingetragen und die Exekutionsbewilligung nach § 335 Abs 1 angemerkt (Tatsachen): ‚steht nicht entgegen‘ (`ausgeschlossen`). Eingetragen oder nicht angemerkt: Satz 1 sagt nichts.
    * @key p98/abs4/satz1 -/
def eigentum98 (eingetragen angemerkt335 : Bool) : Ausgang :=
  if !eingetragen && angemerkt335 then .ausgeschlossen else .nichtGeregelt

/-- Wer um die bücherliche Eintragung des Eigentums des Verpflichteten ansucht (§ 98 Abs 4 Satz 2). -/
inductive Ansuchender98 where
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Zwangsverwalter. -/
  | zwangsverwalter
  /-- Der Verwalter, dem die Liegenschaft nach § 328 Abs 1 in der Fassung vor 2021 übergeben wurde (OGH RS0120626, 2006); heute der Verwalter nach § 335 (Modul EO.Freihandverkauf335), der die Liegenschaft nach § 335 Abs 3 Satz 2 übergibt. -/
  | verwalter328
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 98 Abs 4 Satz 2 (je Sicht):** Kann er um die bücherliche Eintragung des Eigentumsrechts des Verpflichteten ansuchen? Der betreibende Gläubiger und der Zwangsverwalter ‚können‘ (`besteht`). Den Verwalter nach § 328 nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** erwirkt er die Eintragung (OGH RS0120626, `besteht`). Andere: ‚nicht geregelt‘.
    * @key p98/abs4/satz2 -/
def ansuchen98 (s : Sicht5b) : Ansuchender98 → Ausgang
  | .glaeubiger => .besteht
  | .zwangsverwalter => .besteht
  | .verwalter328 => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .besteht
  | .anderer => .nichtGeregelt

/-! ## Zustellung und Unwirksamkeit (§ 98a) -/

/-- Ein Mangel der Zustellung der Bewilligung (§ 98a Satz 1 und 3). -/
inductive Mangel98a where
  /-- Nicht dem betreibenden Gläubiger zugestellt. -/
  | keineZustellungGlaeubiger
  /-- Nicht dem Verpflichteten zugestellt. -/
  | keineZustellungVerpflichteter
  /-- Kein Hinweis auf die Rechtsfolge des Satzes 2. -/
  | keinHinweis
  deriving DecidableEq, Repr

/-- **§ 98a Satz 1 und 3:** Die Mängel: Die Bewilligung ‚ist dem betreibenden Gläubiger und dem Verpflichteten zuzustellen‘ (Tatsachen je Empfänger) und auf die Rechtsfolge des Satzes 2 ‚ist hinzuweisen‘ (Tatsache). Eine Folge der Mängel nennt § 98a nicht; die Unwirksamkeit nach Satz 2 hängt am Tag der Zustellung an den Verpflichteten, nicht am Hinweis (`unwirksam98a`).
    * @key p98a/t1/satz1
    * @key p98a/t1/satz3 -/
def mangel98a (anGlaeubiger anVerpflichteten hinweis : Bool) : List Mangel98a :=
  (if anGlaeubiger then [] else [.keineZustellungGlaeubiger]) ++
    (if anVerpflichteten then [] else [.keineZustellungVerpflichteter]) ++ (if hinweis then [] else [.keinHinweis])

/-- **§ 98a Satz 2:** Ist die Rechtshandlung des Verpflichteten am Tag der Handlung den Gläubigern gegenüber unwirksam? ‚Ab Zustellung dieses Beschlusses an den Verpflichteten‘: vor dem Tag der Zustellung und ohne Zustellung sagt Satz 2 nichts; danach `besteht`, wenn die Handlung die Liegenschaft oder ihr Zubehör betrifft (Tatsache) und nicht zur ordentlichen Verwaltung gehört (Wertung; gehört sie dazu, sagt Satz 2 nichts). Am Tag der Zustellung selbst ist die Reihenfolge nicht bekannt: `offen`, außer Satz 2 greift ohnehin nicht. Zustellung vor der Bewilligung: `none`. Ob der Hinweis nach Satz 3 erteilt wurde, ist unerheblich. ‚die Liegenschaft‘: beim Anteil, beim Superädifikat (keine eigene Regel in § 102) und beim Baurecht über § 131 (`liegenschaft131`, ob das Gesetz anderes bestimmt, ist Eingabe).
    * @key p98a/t1/satz2 -/
def unwirksam98a (andersBestimmt : Wertung) (e : Einleitung97) (handlung : KalenderTag) (betrifftLiegenschaftOderZubehoer : Bool) (ordentlicheVerwaltung : Wertung) :
    Option Ausgang :=
  if !e.moeglich then none
  else match e.zustellungVerpflichteter with
    | none => some .nichtGeregelt
    | some z =>
      if handlung.val.toTag < z.val.toTag then some .nichtGeregelt
      else
        let w := if betrifftLiegenschaftOderZubehoer then folgeWenn (Wertung.nicht ordentlicheVerwaltung) else .nichtGeregelt
        let x := if handlung.val.toTag = z.val.toTag ∧ w ≠ .nichtGeregelt then .offen else w
        some (liegenschaft131 andersBestimmt e.gegenstand x)

/-! ## Beispiele und Sätze -/

/-- Musterfall: Zwangsverwaltung einer Liegenschaft, bewilligt am 1. 12. 2026, dem Verpflichteten zugestellt am 9. 12. 2026, Ersuchen um die Anmerkung eingelangt zum Zeitpunkt 100. -/
def musterEinleitung97 : Einleitung97 :=
  { gegenstand := .liegenschaft, bewilligung := kt 2026 12 1, zustellungVerpflichteter := some (kt 2026 12 9), anmerkung := some 100 }

/-- **Gegenstände:** Liegenschaft, Anteil (mit und ohne Wohnungseigentum) und Baurecht stehen im öffentlichen Buch, das Superädifikat nicht; darum ist nur bei ihnen eine bücherliche Anmerkung möglich. Bei der Liegenschaft ist sie anzuordnen; beim Baurecht und beim Anteil, wenn das Gesetz nichts anderes bestimmt (§ 131), bestimmt es anderes, nicht geregelt, offen `offen`; beim Superädifikat nicht geregelt. -/
theorem gegenstand97_beispiele :
    buecherlich97 .liegenschaft = true ∧ buecherlich97 (.anteil true) = true ∧ buecherlich97 (.anteil false) = true ∧
    buecherlich97 .baurecht = true ∧ buecherlich97 .superaedifikat = false ∧
    anmerkung98 .ja .liegenschaft = .besteht ∧ anmerkung98 .nein .baurecht = .besteht ∧ anmerkung98 .offen .baurecht = .offen ∧
    anmerkung98 .ja (.anteil false) = .nichtGeregelt ∧ anmerkung98 .nein .superaedifikat = .nichtGeregelt := by decide

/-- **§ 131 (gemeinsame Rechnung):** Liegenschaft: der Ausgang selbst, für jede Wertung; sonst nichts anderes bestimmt: der Ausgang, anderes bestimmt: nicht geregelt, offen: `offen`, außer der Ausgang ist ‚nicht geregelt‘. -/
theorem liegenschaft131_beispiele :
    liegenschaft131 .ja .liegenschaft .besteht = .besteht ∧ liegenschaft131 .nein .baurecht .ausgeschlossen = .ausgeschlossen ∧
    liegenschaft131 .ja (.anteil true) .besteht = .nichtGeregelt ∧ liegenschaft131 .offen .superaedifikat .besteht = .offen ∧
    liegenschaft131 .offen .baurecht .nichtGeregelt = .nichtGeregelt := by decide

/-- **§ 97 Abs 1:** Antrag des Gläubigers, vollstreckbare Geldforderung und Objekt des Verpflichteten: `besteht`; Objekt nicht des Verpflichteten ‚nicht geregelt‘, offen `offen`; Vollstreckbarkeit verneint ‚nicht geregelt‘, offen `offen`; ein Antrag eines anderen oder kein Antrag `offen` (Lesarten des § 54); Abs 4 ausgeschlossen schlägt alles, Abs 4 offen macht die Befugnis `offen`. -/
theorem bewilligung97_beispiele :
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine .nichtGeregelt = .besteht ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .nein .ja .keine .nichtGeregelt = .nichtGeregelt ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .offen .ja .keine .nichtGeregelt = .offen ∧
    bewilligung97 .wortlaut .antragEinesAnderen .ja .ja .keine .nichtGeregelt = .offen ∧
    bewilligung97 .wortlaut .vonAmtsWegen .ja .ja .keine .nichtGeregelt = .offen ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine .ausgeschlossen = .ausgeschlossen ∧
    bewilligung97 .wortlaut .antragEinesAnderen .ja .ja .keine .ausgeschlossen = .ausgeschlossen ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine .offen = .offen ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .nein .ja .keine .offen = .nichtGeregelt ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .nein .keine .nichtGeregelt = .nichtGeregelt ∧
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .offen .keine .nichtGeregelt = .offen := by decide

/-- **Spannung (RS0002774):** Substitution mit vorrangigem Fruchtgenussrecht: nach dem Wortlaut bewilligt, nach der Rechtsprechung ausgeschlossen, beide zusammen `offen`; ohne vorrangigen Fruchtgenuss und bei Gütergemeinschaft in beiden Sichten bewilligt. -/
theorem bewilligung97_last :
    bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja (.substitution true) .nichtGeregelt = .besteht ∧
    bewilligung97 .rechtsprechung .antragDesGlaeubigers .ja .ja (.substitution true) .nichtGeregelt = .ausgeschlossen ∧
    bewilligungBeide97 .antragDesGlaeubigers .ja .ja (.substitution true) .nichtGeregelt = .offen ∧
    bewilligungBeide97 .antragDesGlaeubigers .ja .ja (.substitution false) .nichtGeregelt = .besteht ∧
    bewilligungBeide97 .antragDesGlaeubigers .ja .ja .guetergemeinschaft .nichtGeregelt = .besteht ∧
    bewilligung97 .rechtsprechung .antragEinesAnderen .ja .ja (.substitution true) .nichtGeregelt = .ausgeschlossen := by decide

/-- **Satz (RS0002751, für alle Eingaben):** Ein Veräußerungs- und Belastungsverbot ändert an der Bewilligung nichts, in beiden Sichten. -/
theorem verbot97_unerheblich (s : Sicht5b) (a : Anstoss54) (w v : Wertung) (abs4 : Ausgang) :
    bewilligung97 s a w v .veraeusserungsBelastungsverbot abs4 = bewilligung97 s a w v .keine abs4 := by
  cases s <;> rfl

/-- **§ 97 Abs 4, Grenzen:** Einstellung mangels Erträgnissen am 1. 3. 2025, ohne Bescheinigung: Antrag und Bewilligung am 28. 2. 2026 `ausgeschlossen`; am Jahrestag 1. 3. 2026 `offen`; am 2. 3. 2026 ‚nicht geregelt‘; mit Bescheinigung ‚nicht geregelt‘, Bescheinigung offen `offen`. Antrag am 28. 2., Bewilligung am 2. 3. 2026: die Bezugstage weichen ab, `offen`. Einstellung aus anderem Grund, keine Einstellung oder eine nach der Bewilligung: ‚nicht geregelt‘; Einstellung am Tag der Bewilligung: innerhalb. Bewilligung vor dem Antrag: `none`. -/
theorem abs4_97_grenzen :
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .nein = some .ausgeschlossen ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 3 1) (kt 2026 3 1) .nein = some .offen ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 3 2) (kt 2026 3 2) .nein = some .nichtGeregelt ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .ja = some .nichtGeregelt ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .offen = some .offen ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 3 2) .nein = some .offen ∧
    abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 3 2) .ja = some .nichtGeregelt ∧
    abs4_97 (some (kt 2025 3 1, .andererGrund)) (kt 2026 2 28) (kt 2026 2 28) .nein = some .nichtGeregelt ∧
    abs4_97 none (kt 2026 2 28) (kt 2026 2 28) .nein = some .nichtGeregelt ∧
    abs4_97 (some (kt 2026 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .nein = some .nichtGeregelt ∧
    abs4_97 (some (kt 2026 2 28, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .nein = some .ausgeschlossen ∧
    abs4_97 none (kt 2026 3 2) (kt 2026 2 28) .nein = none := by decide +kernel

/-- **§ 97 Abs 4, Jahrestag am Feiertag:** Einstellung am 8. 12. 2025; der Jahrestag 8. 12. 2026 ist ein Feiertag und wird nicht verschoben: am 7. 12. 2026 `ausgeschlossen`, am 8. 12. `offen`, am 9. 12. ‚nicht geregelt‘. -/
theorem abs4_97_feiertag :
    abs4_97 (some (kt 2025 12 8, .keineErtraegnisse)) (kt 2026 12 7) (kt 2026 12 7) .nein = some .ausgeschlossen ∧
    abs4_97 (some (kt 2025 12 8, .keineErtraegnisse)) (kt 2026 12 8) (kt 2026 12 8) .nein = some .offen ∧
    abs4_97 (some (kt 2025 12 8, .keineErtraegnisse)) (kt 2026 12 9) (kt 2026 12 9) .nein = some .nichtGeregelt := by
  decide +kernel

/-- **Bewilligung mit Abs 4:** Einstellung mangels Erträgnissen am 1. 3. 2025, Antrag des Gläubigers mit vollstreckbarer Forderung am 28. 2. 2026: ohne Bescheinigung ausgeschlossen, mit ihr bewilligt; am Jahrestag `offen`. -/
theorem bewilligung97_abs4 :
    (abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .nein).map
      (bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine) = some .ausgeschlossen ∧
    (abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 2 28) (kt 2026 2 28) .ja).map
      (bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine) = some .besteht ∧
    (abs4_97 (some (kt 2025 3 1, .keineErtraegnisse)) (kt 2026 3 1) (kt 2026 3 1) .nein).map
      (bewilligung97 .wortlaut .antragDesGlaeubigers .ja .ja .keine) = some .offen := by decide +kernel

/-- **§ 97 Abs 2:** Nutzungen, Einkünfte und die Einkünfte aus einer Forst- oder Landwirtschaft sind erfasst; zu einem anderen Unternehmen sagt der Text nichts. Spannung (RS0123187): Dienstbarkeit nach dem Wortlaut `offen`, nach der Rechtsprechung erfasst, beide zusammen `offen`. -/
theorem erfasst97_beispiele :
    erfasst97 .wortlaut .nutzung = .besteht ∧ erfasst97 .wortlaut .einkuenfte = .besteht ∧
    erfasst97 .wortlaut (.unternehmen true) = .besteht ∧ erfasst97 .wortlaut (.unternehmen false) = .nichtGeregelt ∧
    erfasst97 .wortlaut .dienstbarkeit = .offen ∧ erfasst97 .rechtsprechung .dienstbarkeit = .besteht ∧
    erfasstBeide97 .dienstbarkeit = .offen ∧ erfasstBeide97 .einkuenfte = .besteht ∧
    erfasstBeide97 (.unternehmen false) = .nichtGeregelt := by decide

/-- **Abgleich mit `Antraege50.urkunde54` (§ 97 Abs 3 und § 54 Abs 3, für alle Eingaben):** Ohne rechtskräftig begründetes Pfandrecht rechnet § 97 Abs 3 wie § 54 Abs 3, für jedes Exekutionsobjekt. -/
theorem urkunde97_wie_54 (g : Gegenstand97) (o : Ort2) (t : Titel54) (s i : Bool) (u : Urkunde54) :
    urkunde97 g false o t s i u = Antraege50.urkunde54 o t s i u := by
  simp [urkunde97]

/-- **§ 97 Abs 3:** Inländisches Urteil, Pfandrecht an der Liegenschaft rechtskräftig begründet: die Ausfertigung ist nicht vorzulegen, die Bestätigung der Vollstreckbarkeit nach § 54 Abs 3 schon; ohne Pfandrecht beide. Pfandrecht an einem Anteil: Ausfertigung `offen`. -/
theorem urkunde97_beispiele :
    urkunde97 .liegenschaft true .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .ausgeschlossen ∧
    urkunde97 .liegenschaft true .inland (.akt (.urteil .ja .nein)) false false .bestaetigungVollstreckbarkeit = .besteht ∧
    urkunde97 .liegenschaft false .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .besteht ∧
    urkunde97 (.anteil false) true .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .offen ∧
    urkunde97 (.anteil false) true .inland (.akt (.urteil .ja .nein)) true true .ausfertigung = .ausgeschlossen := by decide

/-- **§ 98 Abs 1 Satz 1 und 3:** Vollständige Anmerkung ohne Teile: nichts fehlt; Zwangsverwaltung nur für Teile ohne Angabe: die Teile fehlen; ohne Gläubiger und Forderung: beide fehlen. -/
theorem fehlend98_beispiele :
    fehlend98 false ⟨true, true, false⟩ = [] ∧ fehlend98 true ⟨true, true, false⟩ = [.teile] ∧
    fehlend98 true ⟨true, true, true⟩ = [] ∧ fehlend98 false ⟨false, false, false⟩ = [.glaeubiger, .forderung] := by decide

/-- **Abgleich mit `Zustaendigkeit5b.gerichte5b` (§ 98 Abs 1 Satz 2 und § 5b Abs 1, für alle Gerichte):** Ist das Bewilligungsgericht das nach § 5b Abs 1 zuständige Buchgericht, ist es Grundbuchsgericht und braucht nicht um die Anmerkung zu ersuchen. -/
theorem ersuchenAnmerkung98_nach_5b (g : Gegenstand97) (b l : Nat) :
    ersuchenAnmerkung98 g (Zustaendigkeit5b.gerichte5b (.buecherlich b l)).bewilligung b = .nichtGeregelt := by
  simp [ersuchenAnmerkung98, Zustaendigkeit5b.gerichte5b]

/-- **§ 98 Abs 1 Satz 2:** Anderes Bewilligungsgericht (etwa 7) als Grundbuchsgericht (3): Ersuchen `besteht`; beim Superädifikat sagt § 98 nichts. -/
theorem ersuchenAnmerkung98_beispiele :
    ersuchenAnmerkung98 .liegenschaft 7 3 = .besteht ∧ ersuchenAnmerkung98 .liegenschaft 3 3 = .nichtGeregelt ∧
    ersuchenAnmerkung98 .superaedifikat 7 3 = .nichtGeregelt := by decide

/-- **Abgleich mit `Zustaendigkeit5b.gerichte5b` und `Zustaendigkeit5b.ersuchen6a` (§ 98 Abs 3, für alle Gerichte):** Bei Bewilligung und Vollzug nach § 5b Abs 1 ersucht das Buchgericht genau dann um den Vollzug, wenn das Objekt nicht in seinem Sprengel liegt. -/
theorem vollzugsersuchen98_nach_5b (g : Gegenstand97) (h : buecherlich97 g = true) (b l : Nat) :
    vollzugsersuchen98 g (Zustaendigkeit5b.gerichte5b (.buecherlich b l)).bewilligung (Zustaendigkeit5b.gerichte5b (.buecherlich b l)).vollzug
      = if l = b then .nichtGeregelt else .besteht := by
  by_cases hl : l = b <;> simp [vollzugsersuchen98, h, Zustaendigkeit5b.gerichte5b, Zustaendigkeit5b.ersuchen6a, hl]

/-- **§ 98 Abs 3:** Liegenschaft, Bewilligungsgericht 3, Exekutionsgericht 5: Ersuchen `besteht`; gleiches Gericht und Superädifikat: ‚nicht geregelt‘. -/
theorem vollzugsersuchen98_beispiele :
    vollzugsersuchen98 .liegenschaft 3 5 = .besteht ∧ vollzugsersuchen98 .liegenschaft 3 3 = .nichtGeregelt ∧
    vollzugsersuchen98 .superaedifikat 3 5 = .nichtGeregelt := by decide

/-- **Satz (§ 98 Abs 2, für alle Zeitpunkte):** Ohne Rangordnung wirkt die angemerkte Zwangsverwaltung einer Liegenschaft gegen den Erwerber genau dann, wenn seine Eingabe später eingelangt ist als das Ersuchen um die Anmerkung. -/
theorem wirkung98_ohne_rangordnung (w : Wertung) (b : KalenderTag) (z : Option KalenderTag) (r x : Nat) :
    wirkung98 w ⟨.liegenschaft, b, z, some r⟩ none x = .besteht ↔ r < x := by
  by_cases h : r < x <;> simp [wirkung98, liegenschaft131, spaetererErwerber97, GBG.Rangordnung.geht_vor, GBG.Rangordnung.rang, h]

/-- **§ 98 Abs 2:** Anmerkung zum Zeitpunkt 100: Erwerber mit Eingabe zum Zeitpunkt 101 ist späterer Erwerber, mit 100 (gleicher Rang) oder 99 nicht. Rangordnung für die Veräußerung angesucht zum Zeitpunkt 90, Frist bis 200: Einverleibung zum Zeitpunkt 150 hat den Rang 90 (nicht später), zum Zeitpunkt 201 nach der Frist schon. Ohne Anmerkung und beim Superädifikat ‚nicht geregelt‘; beim Baurecht und beim Anteil nach § 131: bestimmt das Gesetz nichts anderes, wie bei der Liegenschaft, bestimmt es anderes, nicht geregelt, offen `offen`; bei gleichem Rang auch dort ‚nicht geregelt‘. -/
theorem wirkung98_beispiele :
    wirkung98 .offen musterEinleitung97 none 101 = .besteht ∧ wirkung98 .offen musterEinleitung97 none 100 = .nichtGeregelt ∧
    wirkung98 .offen musterEinleitung97 none 99 = .nichtGeregelt ∧
    wirkung98 .offen musterEinleitung97 (some ⟨90, 200⟩) 150 = .nichtGeregelt ∧
    wirkung98 .offen musterEinleitung97 (some ⟨90, 200⟩) 201 = .besteht ∧
    wirkung98 .offen { musterEinleitung97 with anmerkung := none } none 101 = .nichtGeregelt ∧
    wirkung98 .offen { musterEinleitung97 with gegenstand := .superaedifikat } none 101 = .nichtGeregelt ∧
    wirkung98 .offen { musterEinleitung97 with gegenstand := .baurecht } none 101 = .offen ∧
    wirkung98 .offen { musterEinleitung97 with gegenstand := .anteil true } none 101 = .offen ∧
    wirkung98 .nein { musterEinleitung97 with gegenstand := .baurecht } none 101 = .besteht ∧
    wirkung98 .ja { musterEinleitung97 with gegenstand := .anteil false } none 101 = .nichtGeregelt ∧
    wirkung98 .nein { musterEinleitung97 with gegenstand := .superaedifikat } none 101 = .nichtGeregelt ∧
    wirkung98 .offen { musterEinleitung97 with gegenstand := .baurecht } none 100 = .nichtGeregelt := by decide +kernel

/-- **§ 98 Abs 4:** Nicht eingetragen, Bewilligung nach § 335 angemerkt: kein Hindernis (`ausgeschlossen`); nicht angemerkt oder eingetragen: ‚nicht geregelt‘. -/
theorem eigentum98_beispiele :
    eigentum98 false true = .ausgeschlossen ∧ eigentum98 false false = .nichtGeregelt ∧
    eigentum98 true true = .nichtGeregelt ∧ eigentum98 true false = .nichtGeregelt := by decide

/-- **Spannung (RS0120626):** Gläubiger und Zwangsverwalter können ansuchen; der Verwalter nach § 328 nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht`; ein anderer ‚nicht geregelt‘. -/
theorem ansuchen98_beispiele :
    ansuchen98 .wortlaut .glaeubiger = .besteht ∧ ansuchen98 .wortlaut .zwangsverwalter = .besteht ∧
    ansuchen98 .wortlaut .verwalter328 = .nichtGeregelt ∧ ansuchen98 .rechtsprechung .verwalter328 = .besteht ∧
    ansuchen98 .rechtsprechung .anderer = .nichtGeregelt ∧
    beide5b (ansuchen98 .wortlaut .verwalter328) (ansuchen98 .rechtsprechung .verwalter328) = .offen := by decide

/-- **§ 98a Satz 1 und 3:** Zugestellt an beide, mit Hinweis: kein Mangel; ohne Zustellung an den Verpflichteten und ohne Hinweis: zwei Mängel. -/
theorem mangel98a_beispiele :
    mangel98a true true true = [] ∧ mangel98a true false false = [.keineZustellungVerpflichteter, .keinHinweis] ∧
    mangel98a false true true = [.keineZustellungGlaeubiger] := by decide

/-- **§ 98a Satz 2:** Zustellung an den Verpflichteten am 9. 12. 2026: eine nicht ordentliche Rechtshandlung über die Liegenschaft am 8. 12. ‚nicht geregelt‘, am 9. 12. `offen`, am 10. 12. unwirksam; eine ordentliche ‚nicht geregelt‘, offen `offen`; eine, die die Liegenschaft nicht betrifft, ‚nicht geregelt‘ (auch am Zustelltag). Ohne Zustellung ‚nicht geregelt‘; Zustellung vor der Bewilligung: `none`. Baurecht nach § 131: offen `offen`, nichts anderes bestimmt wie die Liegenschaft; Superädifikat und Anteil mit anderer Bestimmung nicht geregelt. -/
theorem unwirksam98a_beispiele :
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 8) true .nein = some .nichtGeregelt ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 9) true .nein = some .offen ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 10) true .nein = some .besteht ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 10) true .ja = some .nichtGeregelt ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 10) true .offen = some .offen ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 10) false .nein = some .nichtGeregelt ∧
    unwirksam98a .offen musterEinleitung97 (kt 2026 12 9) false .nein = some .nichtGeregelt ∧
    unwirksam98a .offen { musterEinleitung97 with zustellungVerpflichteter := none } (kt 2026 12 10) true .nein = some .nichtGeregelt ∧
    unwirksam98a .offen { musterEinleitung97 with zustellungVerpflichteter := some (kt 2026 11 30) } (kt 2026 12 10) true .nein = none ∧
    unwirksam98a .offen { musterEinleitung97 with gegenstand := .baurecht } (kt 2026 12 10) true .nein = some .offen ∧
    unwirksam98a .nein { musterEinleitung97 with gegenstand := .baurecht } (kt 2026 12 10) true .nein = some .besteht ∧
    unwirksam98a .ja { musterEinleitung97 with gegenstand := .superaedifikat } (kt 2026 12 10) true .nein = some .nichtGeregelt ∧
    unwirksam98a .ja { musterEinleitung97 with gegenstand := .anteil true } (kt 2026 12 9) true .nein = some .nichtGeregelt := by
  decide +kernel

/-- **Satz (§ 98a Satz 2 mit § 131, für alle Tage und Gegenstände):** Ist die Bewilligung dem Verpflichteten an einem Tag nach der Bewilligung zugestellt, ist jede Rechtshandlung nach diesem Tag, die das Objekt betrifft und feststehend nicht zur ordentlichen Verwaltung gehört, den Gläubigern gegenüber unwirksam: bei der Liegenschaft stets, bei den übrigen Gegenständen, wenn das Gesetz nichts anderes bestimmt. -/
theorem unwirksam98a_ab_zustellung (w : Wertung) (g : Gegenstand97) (hg : g = .liegenschaft ∨ w = .nein) (b z t : KalenderTag)
    (a : Option Nat) (hb : b.val.toTag ≤ z.val.toTag) (ht : z.val.toTag < t.val.toTag) :
    unwirksam98a w ⟨g, b, some z, a⟩ t true .nein = some .besteht := by
  have h1 : ¬ t.val.toTag < z.val.toTag := by omega
  have h2 : ¬ t.val.toTag = z.val.toTag := by omega
  rcases hg with rfl | rfl
  · simp [unwirksam98a, Einleitung97.moeglich, hb, h1, h2, folgeWenn, Wertung.nicht, liegenschaft131]
  · cases g <;> simp [unwirksam98a, Einleitung97.moeglich, hb, h1, h2, folgeWenn, Wertung.nicht, liegenschaft131]

end AustrianLawLean.EO.Zwangsverwaltung97
