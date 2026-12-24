import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Nicht rechtzeitige Erfüllung, Nachfrist und Rücktritt (§ 918 Abs 1 ABGB) als Pflichten-Ablauf

Fassung: RIS, geltende Fassung vom 11. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (Gesetzesnummer `10001622`):
§ 918 (`NOR12018643`, in Kraft seit 1. Jänner 1917, RGBl. Nr. 69/1916; das RIS zeigt am 24. Dezember 2026 nur diese Fassung). Künftige Fassungen
(Abfrage mit `--datum 2028-01-01`): nicht abgefragt.

## Geltungsbeginn

§ 918 in der modellierten Fassung gilt seit 1. Jänner 1917. Die Rechtssätze sind Rechtsprechung zu dieser Fassung. Was für Verträge gilt, die vor
1917 geschlossen wurden, regeln Übergangsbestimmungen der III. Teilnovelle (RGBl. Nr. 69/1916); sie sind nicht gelesen.

Zitat (ganzer Paragraph):
* **§ 918 Abs 1 ABGB:** „Wenn ein entgeltlicher Vertrag von einem Teil entweder nicht zur gehörigen Zeit, am gehörigen Ort oder auf die
  bedungene Weise erfüllt wird, kann der andere entweder Erfüllung und Schadenersatz wegen der Verspätung begehren oder unter Festsetzung
  einer angemessenen Frist zur Nachholung den Rücktritt vom Vertrag erklären.“
* **§ 918 Abs 2 ABGB:** „Ist die Erfüllung für beide Seiten teilbar, so kann wegen Verzögerung einer Teilleistung der Rücktritt nur
  hinsichtlich der einzelnen oder auch aller noch ausstehenden Teilleistungen erklärt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §918" --gericht Justiz` (409 Treffer) und mit dem Suchwort „Nachfrist“ (41 Treffer, 20 gesichtet, Rechtssätze
mit Text gelesen). Die folgenden Rechtssätze betreffen den Weg mit Nachfrist und bestimmen, wie der Ereignis „Nachfrist gesetzt“ zu lesen ist:
* **OGH RS0018362** (`ECLI:AT:OGH0002:1955:RS0018362`): »Die Nachfrist kann immer nur eine von der Rücktrittserklärung an laufende
  angemessene Frist zur Nachholung der Leistung sein. Der Gläubiger muß in voraus erklären, daß er im Fall der Versäumung zurücktrete. Die
  Erklärung, daß er sich den Rücktritt vorbehalte, genügt nicht. Der Gläubiger, der daraufhin zurücktreten wollte, müßte zugleich eine
  zweite Nachfrist gewähren.« Im Modell gehört zur Nachfristsetzung die Androhung des Rücktritts (`Lage.androhung`, Wertung).
* **OGH RS0018375** (`ECLI:AT:OGH0002:1985:RS0018375`): »Rücktrittserklärung und Nachfristsetzung müssen insofern eine Einheit bilden, als
  der Gläubiger dem säumigen Schuldner bei der Einräumung einer letzten Chance zur Vertragserfüllung auch die anderenfalls drohende
  Vertragsauflösung anzeigen muss.« Dieselbe Wertung `androhung`.
* **OGH RS0018340** (`ECLI:AT:OGH0002:1949:RS0018340`): »Der Ausdruck "festsetzen" ist nicht wörtlich zu nehmen. Dem Gesetze ist Genüge getan,
  wenn der nichtsäumige dem säumigen Vertragspartner eine angemessene Frist zur Nachholung seiner Leistung tatsächlich gewährt hat.« Das Modell
  kennt die Nachfrist deshalb als Ereignis mit Anfang und Ende (`Ereignisart.nachfristGesetzt`), nicht als Förmlichkeit.
* **Zur Frage, ob eine vor dem Ende der Leistungszeit gesetzte Nachfrist zählt (#740): kein Rechtssatz gefunden.** Abgefragt (Justiz, Norm `ABGB §918`)
  mit den Suchworten »Nachfrist vor Fälligkeit«, »Nachfristsetzung Fälligkeit«, »Nachfrist Verzug Eintritt«, »Nachfristsetzung vorzeitig«,
  »Nachfrist verfrüht«, »Nachfrist noch nicht fällig«: kein Rechtssatz sagt, ob eine Nachfrist genügt, die vor dem Ende der Leistungszeit endet oder gesetzt wird.
  Gelesen (Rechtssatz im Volltext) und nur als Hinweise auf die Lesart verwendet, nicht als Entscheidung der Frage: **RS0018385** (»Bei der Beurteilung der
  Angemessenheit der Nachfrist kommt auch deren Verhältnis zur ursprünglichen Lieferzeit in Betracht. Die Nachfrist dient nur zur Beschleunigung und Vollendung der
  bereits vorbereiteten Erfüllung, nicht aber zur Bewirkung einer noch gar nicht in Angriff genommenen Erfüllung.«) und **RS0018336** (sinngemäß: Befand sich der
  Beklagte zur Zeit der Klagszustellung im Verzug, steht ihm eine von diesem Zeitpunkt an zu berechnende angemessene Nachfrist offen; sie knüpft an den Verzug an,
  sagt aber nichts über eine Nachfrist vor dem Verzug). **RS0024465** betrifft nur den Rücktritt ohne Nachfrist, wenn der Schuldner schon vor der Fälligkeit zu
  erkennen gibt, dass er nicht erfüllen will oder kann; das ist der Weg ohne Nachfrist (siehe unten), nicht die vorzeitige Nachfrist.

**Weg ohne Nachfrist und Vertragstreue (Ergänzung zum Wortlaut; Issue #952).** Website des RIS, gelesen am 24. Dezember 2026. Suche Justiz, Norm
`ABGB §918`: Suchwort ‚vor Fälligkeit‘ 6 Treffer (darunter RS0018416, RS0024465, RS0016326); ‚Erfüllungsverweigerung‘ und ‚Verweigerung
zurückgezogen‘ je kein Treffer.
* **OGH RS0018371** (`ECLI:AT:OGH0002:1983:RS0018371`): »Wenn der Vertragspartner die Erfüllung seiner vertraglichen Pflicht ausdrücklich
  verweigert oder durch sein besonderes Verhalten vereitelt hat, kann die Setzung einer Nachfrist unterbleiben, da sie sinnlos wäre.« Beisatz T2:
  »Wenn der Schuldner die Erfüllung ernsthaft und endgültig verweigert, bedarf es keiner Nachfrist.« (`Lage.erfuellungVerweigert`).
* **OGH RS0018416** (`ECLI:AT:OGH0002:1955:RS0018416`),
  Beisatz T3: »Der Gläubiger kann bei ernsthafter Leistungsverweigerung des Schuldners
  auch schon vor Fälligkeit gemäß § 918 ABGB vom Vertrag zurücktreten.«
* **OGH RS0024465** (`ECLI:AT:OGH0002:1959:RS0024465`): »Gibt der Schuldner, wenn auch vor Fälligkeit der Leistung oder Beginn des
  Dauerschuldverhältnisses, zu erkennen, daß er nicht gewillt oder in der Lage sei, den Vertrag auf die bedungene Weise zu erfüllen, so kann der
  andere Teil ohne Gewährung einer Nachfrist vom Geschäft zurücktreten.«
* **OGH RS0018428** (`ECLI:AT:OGH0002:1961:RS0018428`): keine Nachfristsetzung, wenn der Schuldner zur Erfüllung auf die bedungene Weise nicht
  bereit ist (im Modell Teil von `erfuellungVerweigert`).
* **OGH RS0018400** (`ECLI:AT:OGH0002:1973:RS0018400`): »Einer Setzung einer Nachfrist bedarf es auch dann nicht, wenn der Beklagte offensichtlich
  nicht in der Lage war, die Erfüllung der bedungenen Eigenschaften nachzuholen.« Ein mangelhafter, aber verbesserungsfähiger Plan berechtigt
  nach RS0018428 Beisatz T8 (4 Ob 9/22k, Architektenvertrag) nicht zur sofortigen Auflösung. RS0018400 Beisatz T2 nennt auch Unzuverlässigkeit, generelles Unvermögen
  und Vertrauensverlust (`Lage.nachholungAussichtslos`).
* **OGH 2 Ob 166/25p** vom 26. März 2026 (`ECLI:AT:OGH0002:2026:0020OB00166.25P.0326.000`) wendet RS0018371, RS0018400 und RS0018428 auf einen
  Werkvertrag an.
* **OGH RS0016326** (`ECLI:AT:OGH0002:1952:RS0016326`): »Das Recht des Rücktrittes nach § 918 ABGB steht nur dem vertragstreuen Teil zu.«
  Ausnahmen in den Beisätzen T4 (eigene Störung als Antwort auf die Nichtleistung) und T6 (die Nichtleistung des anderen macht die Aufrechterhaltung
  unzumutbar). Beisatz T8 (6 Ob 6/10s): »Eine Rücktrittserklärung ist bereits vor Fälligkeit der Leistung dann zulässig, wenn der Schuldner die
  Erfüllung verweigert, also erkennen lässt, dass er die Vertragsverbindlichkeit nicht einhalten will.« (`Lage.glaeubigerVertragstreu`).

**Zu kurze Nachfrist und Rücktritt ohne Nachfrist (gelesen am 24. Dezember 2026).**
* **OGH RS0018439** (`ECLI:AT:OGH0002:1951:RS0018439`): »Eine zu kurz bemessene Nachfrist ist nicht wirkungslos, sondern äußert soweit eine
  Wirkung, als die Leistung innerhalb einer angemessenen Frist zu vollziehen ist.« Beisatz T3 (6 Ob 528/82): »Die Regel, daß die Setzung einer
  zu kurzen Nachfrist eine angemessene Nachfrist in Lauf setzt, gilt auch dann nicht, wenn der die Frist setzende Gläubiger klar zum Ausdruck
  bringt, daß er nach Ablauf der gesetzten Frist die Leistung auch dann keinesfalls annehmen werde, wenn sie innerhalb einer angemessenen Frist
  erfolgen würde. Die Setzung einer zu kurzen Frist führt auch dann nicht zu einer Verlängerung und ist daher wirkungslos, wenn der Gläubiger sie
  absichtlich zu kurz bemißt, um aus dem Vertrag auszusteigen.« (`Lage.nachfristWirkungslos`, `Lage.nachfristTraegt`). Die Entscheidung
  3 Ob 13/07v wendet RS0018439 und RS0018395 an.
* **OGH RS0018395** (`ECLI:AT:OGH0002:1955:RS0018395`): »Rücktritt ohne Nachfrist erlangt erst nach Ablauf einer angemessenen Frist
  Wirksamkeit.« (`Lage.erklaertOhneNachfrist`).

## Was modelliert ist

Der Ablauf ist die Pflichten-Schablone (`Grundlagen/Pflichtschablone.lean`), zweimal und verkettet:
1. **Erfüllung zur gehörigen Zeit** (`Lage.leistung`, eine `Pflicht`: Schuldner, Erfüllung, Frist bis zum Tag der Leistungszeit). Der Fall der nicht zur
   gehörigen Zeit erfolgten Erfüllung (Abs 1) ist im Modell der Zustand `verletzt` dieser Pflicht (`nein`); das ist der Zeitfall des Abs 1 (Ort und Weise der
   Erfüllung sind nicht modelliert).
2. **Nachholung innerhalb der Nachfrist** (`Lage.nachholung`, eine `Pflicht`, die aus dem Ereignis `nachfristGesetzt` entsteht: Beginn ist der Tag der
   Setzung, Ende das Ende der Nachfrist).
3. **Voraussetzungen des Rücktritts** (`Lage.ruecktrittsvoraussetzungen`, eine `Wertung`): entgeltlicher Vertrag (`entgeltlich`), vertragstreuer
   Gläubiger (`glaeubigerVertragstreu`, RS0016326) und einer von drei Wegen. **Ohne Nachfrist** (`Lage.ohneNachfrist`): ernsthafte und endgültige
   Verweigerung oder aussichtslose Nachholung, auch vor Fälligkeit; läuft eine gesetzte Nachfrist (gleich ob vor oder nach der Weigerung gesetzt,
   und auch bei bloßer Aussichtslosigkeit) oder wurde doch etwas erbracht, höchstens `offen` (Anwendung: die gelesenen
   Rechtssätze entscheiden den Fall nicht; RS0018371 T1 erlaubt nach der Weigerung eine Nachfrist). **Mit Nachfrist** (`Lage.mitNachfrist`, Wortlaut): die Leistung nicht
   zur gehörigen Zeit erfüllt (Zustand `nein`), die Rücktrittsandrohung (`androhung`), und eine **angemessene** Nachfrist (`nachfristAngemessen`),
   die **fruchtlos** abgelaufen ist (Zustand der Nachholung `nein`) und **nach der Leistungszeit gesetzt** wurde (Lesart, `Lage.nachfristNachLeistungszeit`). Eine zu
   kurze Nachfrist zählt nach RS0018439 nicht als wirkungslos: Ist sie abgelaufen, ohne dass geleistet wurde, ist der Weg `offen`, weil das Modell die
   Länge der angemessenen Frist nicht rechnet; `nein` nur, wenn die Ausnahmen aus Beisatz T3 bejaht sind (`Lage.nachfristWirkungslos`). Eine
   Nachfrist, deren Ende vor dem Tag der Setzung liegt, ist keine Nachfrist (`nachfristen`). Die Verknüpfung ist das Kleene-Und: Eine offene Wertung
   macht das Ergebnis offen, ein feststehendes `nein` macht es `nein`. **Ohne Nachfrist erklärt** (`Lage.erklaertOhneNachfrist`, RS0018395): Liegt
   eine Rücktrittserklärung (`Ereignisart.zurueckgetreten`) vor, zu der keine Nachfrist gehört, und ist die Leistungszeit vorbei, ohne dass
   rechtzeitig geleistet wurde, `offen`, nie `ja`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

`entgeltlich`, `androhung`, `nachfristAngemessen`, `nachfristWirkungslos`, `erfuellungVerweigert`, `nachholungAussichtslos`, `glaeubigerVertragstreu` und die beiden
Hinderungsgründe (`Lage.hinderungNachfrist`, `Pflicht.hinderung`) sind `Wertung`
mit der **Voreinstellung `offen`**. Ein Ergebnis `offen` heißt: Das Modell entscheidet nicht. Es ist nie „Rücktritt möglich“ und nie „kein Rücktritt“.
Wer die Wertungen auf `ja` und `nein` setzt, nennt die Annahme dort, wo der Leser das Ergebnis liest (siehe `beispiel`). Ob eine Frist
**angemessen** ist, bleibt eine Wertung; eine Zahl für die Angemessenheit nennt der Wortlaut nicht, und das Modell erfindet keine.

## Befunde

* **Wer rechtzeitig leistet, gibt keinen Rücktrittsgrund (`kein_ruecktritt_bei_rechtzeitiger_leistung`):** Ist die Leistung zur gehörigen Zeit erfolgt, ist
  das Ergebnis `nein`, gleich wie die übrigen Wertungen entschieden oder offen sind (ein feststehender Mangel schlägt Offen).
* **Wer in der Nachfrist leistet, beendet den Rücktritt (`nachholung_in_nachfrist_vermeidet_ruecktritt`):** Liegt die Leistung zwischen der Setzung und dem
  Ende der einzigen Nachfrist, sind die Voraussetzungen nie erfüllt. Eine Leistung nach dem Ende der Nachfrist heilt nichts (`beispiel_ablauf`).
* **Zu kurz ist nicht wirkungslos (`beispiel_zu_kurze_nachfrist`, `wirkungslose_nachfrist_nein`):** Nach Ablauf einer zu kurzen Nachfrist ohne
  Leistung ist das Ergebnis `offen`, auch ein Jahr später; bei den Ausnahmen aus RS0018439 Beisatz T3 gibt der Weg mit Nachfrist `nein`.
* **Erklärt ohne Nachfrist (`beispiel_ruecktritt_erklaert`):** Nach Ablauf der Leistungszeit ohne Erfüllung ist das Ergebnis mit einer
  Rücktrittserklärung ohne Nachfrist `offen`, ohne Erklärung `nein`.
* **Genau die Merkmale entscheiden (`ruecktritt_ja_iff`):** `ja` genau dann, wenn Entgeltlichkeit und Vertragstreue `ja` sind und entweder nichts
  erbracht ist, keine Nachfrist läuft und Verweigerung oder Aussichtslosigkeit feststehen, oder Androhung und Angemessenheit `ja` sind, die Leistung verletzt ist und eine
  nach der Leistungszeit gesetzte Nachfrist fruchtlos abgelaufen ist.
* **Bei Verweigerung braucht es keine Nachfrist (`ruecktritt_bei_verweigerung`):** an jedem Stichtag, auch vor dem Ende der Leistungszeit, ohne Nachfrist und
  Androhung, solange nichts erbracht ist und keine gesetzte Nachfrist läuft (bei entgeltlichem Vertrag und vertragstreuem Gläubiger).
* **Grenzen der Nachfrist (`ruecktritt_nach_fruchtloser_nachfrist`, `ruecktritt_am_letzten_tag_nicht`):** Am letzten Tag der Nachfrist sind die Voraussetzungen
  nie `ja`, gleich wie die Wertungen ausfallen (je nach Wertungen `nein` oder `offen`); am Tag danach ohne Leistung (und mit allen Wertungen entschieden) sind sie erfüllt.
* **Eine Nachfrist vor dem Ende der Leistungszeit gibt nie `ja` (`vorzeitige_nachfrist_nie_ja`, `ruecktritt_nach_fruchtloser_nachfrist`):** Wurde die Nachfrist
  am oder vor dem letzten Tag der Leistungszeit gesetzt, sind die Voraussetzungen nie `ja` (Lesart, siehe unten); gesetzt nach dem Ende der Leistungszeit gilt `ruecktritt_ja_iff` wie bisher.
* **Monotonie (`ruecktritt_mono`, `ruecktritt_bestimmt_bleibt`):** Entscheidet man offene Wertungen, verfeinert sich das Ergebnis; ein entschiedenes Ergebnis
  bleibt gleich (Anschluss an `Wertung.bestimmt_bleibt`).
* **Das Diagramm zeigt den Zustand (`ablauf_diagramm_aufbau`):** sechs Knoten, genau einer markiert; Beispiel in `ablaufBeispiel`.

## Nicht modelliert

* Der **Ort** und die **Weise** der Erfüllung (Abs 1), die **Teilbarkeit** und die Teilleistungen (Abs 2), das Begehren von Erfüllung und
  Schadenersatz wegen der Verspätung, das Verschulden, die Rückabwicklung nach dem Rücktritt, und `§ 919 ABGB` (Erfüllung zu einer festbestimmten Zeit
  bei sonstigem Rücktritt).
* Die **Länge der angemessenen Frist**: Nach einer zu kurzen Nachfrist (RS0018439) oder einem ohne Nachfrist erklärten Rücktritt (RS0018395) rechnet
  das Modell den Tag der Wirksamkeit nicht; das Ergebnis bleibt `offen`. Ebenfalls nicht modelliert ist RS0018439 Beisatz T1: Der Schuldner kann die
  Unangemessenheit nicht einwenden, wenn er in der gesetzten Frist keine Erfüllungsbereitschaft bekundet. Wie das mit den Ausnahmen aus Beisatz T3
  zusammentrifft, ist nicht geprüft; wer `nachfristWirkungslos` auf `ja` setzt, hat das bedacht.
* Eine Rücktrittserklärung **ohne** Nachfrist, die während einer Nachfrist oder an ihrem Setzungstag abgegeben wird, zählt als Teil dieser Nachfrist. Eine
  eigene, spätere Erklärung zählt nur, wenn die Nachfrist wirkungslos war.
* **§ 7c KSchG**: Für Verbraucherverträge gibt es eigene Regeln (Modul `KSchG/Verzug`): Abs 1 verlangt keine Rücktrittsandrohung, Abs 2 gibt bei Fixgeschäft
  und Erfüllungsverweigerung sofort den Rücktritt; ob schon vor Fälligkeit, lässt jenes Modul als zwei Lesarten offen. Das Ergebnis hier gilt nur für
  § 918 ABGB.
* Die **Gewährleistung** nach angenommener mangelhafter Leistung (§§ 922 ff. ABGB).
* **§ 920 ABGB** (Vereitelung der Erfüllung: Rücktritt oder Schadenersatz), die **Unsicherheitseinrede** (§ 1052 Satz 2 ABGB) und
  **mangelhafte oder gescheiterte Erfüllungsversuche** als Ereignisse (sie gehören in die Wertung `nachholungAussichtslos`).
* Der **Tag der Verweigerung**, ihre Zurücknahme, und was eine trotz Weigerung gesetzte Nachfrist
  (RS0018371 T1) bewirkt (während sie läuft, `offen`; nach ihrem Ablauf wertet das Modell die Weigerung wieder, eine Anwendung);
  das Fehlschlagen von Verbesserungsversuchen als Tatsache.
* Dass die Rücktrittserklärung die Nachfristsetzung begleitet, ist die Wertung `androhung`; wann genau (am selben Tag, im selben Schreiben) erklärt wird, rechnet
  das Modell nicht. Mehrere Nachfristen: Das Modell nimmt jede als Möglichkeit und wertet sie mit Kleene-Oder (`nachfristFruchtlos`).
* **Lesart zur vorzeitigen Nachfrist (#740, ersetzt die frühere Annahme »zählt wie jede andere«):** Abs 1 verlangt eine angemessene „Frist zur Nachholung“, und
  »Nachholung« setzt eine Leistung voraus, die zur gehörigen Zeit nicht erbracht wurde (die erste Voraussetzung des Abs 1). Eine Nachfrist, die am oder vor dem letzten Tag der
  Leistungszeit (`Lage.leistung`, Ende) gesetzt wird, holt nach dem Wortlaut noch nichts nach: Die Leistungszeit läuft noch. Das Modell zählt sie deshalb **nicht** als
  Nachfrist des Rücktritts, sondern nennt das Ergebnis `offen` (`Lage.nachfristNachLeistungszeit`), nicht `nein`: Die Rechtsprechung entscheidet die Frage nicht (siehe oben), und
  ein `nein` wäre eine Entscheidung ohne Beleg. Die frühere Probe (Leistungszeit bis 31. 3. 2027, Nachfrist 10. bis 20. 3. 2027, Stichtag 1. 4. 2027) ergab `ja`; sie ergibt jetzt `offen`
  (`beispiel_vorzeitige_nachfrist`). Eine Nachfrist, die erst **am Tag nach** dem Ende der Leistungszeit gesetzt wird, zählt (`beispiel_grenze_leistungszeit`). Verwandt ist #741
  (Gemini: ständige Rechtsprechung zur purgatio morae, ohne Fundstelle; im RIS nicht gefunden, bleibt offen); es ist nicht Gegenstand dieser Lesart.
* Eine Leistung nach dem Ende der Leistungszeit, aber **vor** der Setzung der Nachfrist: Sie zählt für die Nachholung nicht (`vorzeitig` bleibt `offen`), das Ergebnis ist `offen`, nicht `nein`.
* Eine Mahnung (kein Merkmal des Abs 1, deshalb keine Voraussetzung), Verzug im Sinn des Schuldnerverzugs und das Fristende bei Samstag, Sonntag oder Feiertag.

## Spannungen

### Der Wortlaut verlangt eine Nachfrist, die Rechtsprechung sieht bei Verweigerung davon ab
**Art:** Ergänzung

**Wortlaut:** § 918 Abs 1 ABGB: „unter Festsetzung einer angemessenen Frist zur Nachholung den Rücktritt vom Vertrag erklären“ (`NOR12018643`)

**Rechtsprechung:** OGH RS0024465: »Gibt der Schuldner, wenn auch vor Fälligkeit der Leistung oder Beginn des Dauerschuldverhältnisses, zu erkennen, daß er nicht gewillt oder in der Lage sei, den Vertrag auf die bedungene Weise zu erfüllen, so kann der andere Teil ohne Gewährung einer Nachfrist vom Geschäft zurücktreten.«

**Modell:** folgt der Rechtsprechung (`Lage.ohneNachfrist`); der Weg des Wortlauts bleibt getrennt (`Lage.mitNachfrist`). Den Unterschied zeigt `beispiel_wortlaut_und_rechtsprechung`.

### Rücktritt ohne Nachfrist auch ohne Verweigerung
**Art:** Ergänzung

**Wortlaut:** § 918 Abs 1 ABGB: „unter Festsetzung einer angemessenen Frist zur Nachholung den Rücktritt vom Vertrag erklären“ (`NOR12018643`)

**Rechtsprechung:** OGH RS0018395: »Rücktritt ohne Nachfrist erlangt erst nach Ablauf einer angemessenen Frist Wirksamkeit.«

**Modell:** folgt der Rechtsprechung, soweit sie sich rechnen lässt: Ist der Rücktritt ohne Nachfrist erklärt und die Leistungszeit ohne Erfüllung vorbei, ist
das Ergebnis `offen` (`Lage.erklaertOhneNachfrist`, `beispiel_ruecktritt_erklaert`), weil der Tag der Wirksamkeit nicht gerechnet wird.

### Eine zu kurze Nachfrist wirkt trotzdem
**Art:** Ergänzung

**Wortlaut:** § 918 Abs 1 ABGB: „unter Festsetzung einer angemessenen Frist zur Nachholung den Rücktritt vom Vertrag erklären“ (`NOR12018643`)

**Rechtsprechung:** OGH RS0018439: »Eine zu kurz bemessene Nachfrist ist nicht wirkungslos, sondern äußert soweit eine Wirkung, als die Leistung innerhalb einer angemessenen Frist zu vollziehen ist.«

**Modell:** nach Ablauf der zu kurzen Frist ohne Leistung `offen`, nur bei den Ausnahmen aus Beisatz T3 `nein` (`Lage.nachfristTraegt`, `beispiel_zu_kurze_nachfrist`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 918 Abs 1 ABGB (Zeitfall): nicht zur gehörigen Zeit erfüllt, Nachfrist, Rücktrittsvoraussetzungen als Wertung; Verweigerung der Erfüllung, Vertragstreue, zu kurze Frist, Rücktritt ohne Frist (OGH RS0024465, RS0018371, RS0016326, RS0018439, RS0018395); OGH RS0018362, RS0018375, RS0018340; Diagramm des Ablaufs | `ruecktritt_ja_iff`, `ruecktritt_bei_verweigerung`, `beispiel_zu_kurze_nachfrist`, `beispiel_ruecktritt_erklaert`, `kein_ruecktritt_bei_rechtzeitiger_leistung`, `nachholung_in_nachfrist_vermeidet_ruecktritt`, `ruecktritt_bestimmt_bleibt`, `ruecktritt_nach_fruchtloser_nachfrist`, `vorzeitige_nachfrist_nie_ja`, `beispiel_grenze_leistungszeit`, `ablauf_diagramm_aufbau`

namespace AustrianLawLean.ABGB.Verzug

open Grundlagen Grundlagen.Wertung Grundlagen.Pflichtschablone Grundlagen.Diagramm

/-- Die Parteien des Ablaufs nach § 918 Abs 1 ABGB. -/
inductive Partei where
  /-- Der Teil, der zu erfüllen hat. -/
  | schuldner
  /-- „Der andere“ Teil. -/
  | glaeubiger
  deriving DecidableEq, Repr

instance : ToString Partei where
  toString
    | .schuldner => "Schuldner"
    | .glaeubiger => "Gläubiger"

/-- Die Handlung des Schuldners: die Erfüllung des Vertrags (die Leistung, auch als Nachholung in der Nachfrist). -/
inductive Handlung where
  /-- Erfüllung. -/
  | erfuellung
  deriving DecidableEq, Repr

instance : ToString Handlung where
  toString
    | .erfuellung => "Erfüllung"

/-- Die Lage des Vertrags: die Pflicht zur Erfüllung zur gehörigen Zeit und die Wertungen des Abs 1.

    **Wertungen und Voreinstellung (AGENTS.md 3.2):** Alle Wertungen sind `Wertung` mit der Voreinstellung `Wertung.offen`; die Hinderungsgründe
    stecken in `leistung.hinderung` und `hinderungNachfrist`. -/
structure Lage where
  /-- Die Pflicht zur Erfüllung zur gehörigen Zeit (Frist bis zum Tag der Leistungszeit). -/
  leistung : Pflicht Partei Handlung
  /-- § 918 Abs 1: Ist der Vertrag entgeltlich? Wertung, Voreinstellung offen. -/
  entgeltlich : Wertung := .offen
  /-- OGH RS0018362 und RS0018375: Hat der Gläubiger bei der Nachfristsetzung den Rücktritt für den Fall der Versäumung erklärt (die drohende
      Vertragsauflösung angezeigt)? Wertung, Voreinstellung offen. -/
  androhung : Wertung := .offen
  /-- § 918 Abs 1: Ist die gesetzte Frist angemessen? Wertung, Voreinstellung offen; der Wortlaut nennt keine Zahl. -/
  nachfristAngemessen : Wertung := .offen
  /-- OGH RS0018439 Beisatz T3: Ist die zu kurze Nachfrist wirkungslos, weil der Gläubiger klar ausgedrückt hat, die Leistung nach ihrem Ablauf auch
      innerhalb angemessener Frist nicht anzunehmen, oder weil er sie absichtlich zu kurz bemessen hat, um aus dem Vertrag auszusteigen? Ohne Wirkung,
      wenn die Frist angemessen ist. Wertung, Voreinstellung offen. -/
  nachfristWirkungslos : Wertung := .offen
  /-- Liegt ein Hinderungsgrund vor, der das Ende der Nachfrist folgenlos macht? Wertung, Voreinstellung offen. -/
  hinderungNachfrist : Wertung := .offen
  /-- OGH RS0018371 und RS0018416 (Ergänzung zum Wortlaut): Hat der Schuldner bis zum Stichtag die Erfüllung ernsthaft und endgültig
      verweigert oder durch sein besonderes Verhalten vereitelt? Gemeint ist eine unberechtigte Weigerung: Wer seine Leistung zu Recht zurückhält
      (etwa nach § 1052 ABGB), verweigert nicht. Gefragt ist der Stand am Stichtag: Ist die Weigerung bis dahin zurückgenommen, gehört hier `offen`
      hinein (die Folge der Zurücknahme ist nicht modelliert). Wertung, Voreinstellung offen. -/
  erfuellungVerweigert : Wertung := .offen
  /-- OGH RS0018400 und RS0024465: Ist die Nachholung zum Stichtag aussichtslos, weil der Schuldner offensichtlich nicht in der Lage ist zu erfüllen?
      RS0018400 Beisatz T2 nennt für den Fall, dass
      »das vorläufige Scheitern der Erfüllung auf einen Fehler des Vertragspartners zurückgeht«, auch
      offensichtliche Unfähigkeit, nicht zu tolerierende Unzuverlässigkeit, generelles Unvermögen und sonstigen Vertrauensverlust. Diese Gründe hier
      auch vor der Fälligkeit anzuwenden, ist eine Übertragung. Wertung, Voreinstellung offen. -/
  nachholungAussichtslos : Wertung := .offen
  /-- OGH RS0016326: Ist der Gläubiger selbst vertragstreu (er steht zum Vertrag und ist selbst zu erfüllen bereit)? Gilt für beide Wege.
      Eine eigene Leistungsstörung schadet nicht immer: nicht, wenn sie die Antwort auf die Nichtleistung des anderen ist (Beisatz T4), und
      nicht, wenn die Nichterfüllung des anderen seine Interessen so beeinträchtigt, dass ihm die Aufrechterhaltung des Vertrags nicht mehr
      zugemutet werden kann (Beisatz T6). Wer hier `nein` einsetzt, hat das geprüft.
      Wertung, Voreinstellung offen. -/
  glaeubigerVertragstreu : Wertung := .offen

/-- Die Nachfrist als Pflicht: der Schuldner holt die Erfüllung nach, vom Tag der Setzung (`gesetzt`) bis zum Ende der Nachfrist (`bis`, der
    letzte Tag, an dem noch nachgeholt werden kann). Eine Erfüllung vor der Setzung zählt hier nicht (`vorzeitig` bleibt `offen`). -/
def Lage.nachholung (l : Lage) (gesetzt bis : Datum) : Pflicht Partei Handlung :=
  { partei := .schuldner, handlung := .erfuellung, beginn := gesetzt, ende := bis,
    folgeErfuellt := "Nachholung rechtzeitig", folgeVerletzt := "Nachfrist fruchtlos", hinderung := l.hinderungNachfrist }

/-- Die Nachfristsetzungen der Ereignisliste bis zum Stichtag: Tag der Setzung und Ende der Nachfrist (Abs 1: „unter Festsetzung einer angemessenen
    Frist zur Nachholung“). Liegt das Ende vor dem Tag der Setzung, ist es keine Frist zur Nachholung und wird nicht gezählt. -/
def nachfristen (evs : List (Ereignis Handlung)) (s : Datum) : List (Datum × Datum) :=
  evs.filterMap fun e =>
    match e.art with
    | .nachfristGesetzt bis => if Datum.le e.tag s && Datum.le e.tag bis then some (e.tag, bis) else none
    | _ => none

/-- **Lesart (#740):** Zählt eine am Tag `g` gesetzte Nachfrist als „Frist zur Nachholung“ im Sinn des Abs 1? `ja`, wenn sie **nach** dem letzten Tag der Leistungszeit
    (`leistung.ende`) gesetzt wurde; sonst `offen`: Eine Nachfrist, die am oder vor dem letzten Tag der Leistungszeit gesetzt wird, holt nach dem Wortlaut noch nichts nach, und
    ob sie trotzdem genügt, entscheidet die Rechtsprechung nicht (siehe Kopf). Nie `nein`: Dafür gibt es keinen Beleg. Das ist ein Tag-Vergleich (Tatsache), dessen Folge die
    offene Rechtsfrage ist. -/
def Lage.nachfristNachLeistungszeit (l : Lage) (g : Datum) : Wertung :=
  if Datum.lt l.leistung.ende g then .ja else .offen

/-- **Zählt die gesetzte Frist (RS0018439)?** `ja`, wenn sie angemessen ist; `nein`, wenn sie zu kurz und wirkungslos ist (Beisatz T3); sonst `offen`:
    Eine zu kurze Frist wirkt als angemessene, deren Länge das Modell nicht rechnet. -/
def Lage.nachfristTraegt (l : Lage) : Wertung :=
  Wertung.oder l.nachfristAngemessen (Wertung.und .offen (Wertung.nicht l.nachfristWirkungslos))

/-- Die Frist zählt genau dann sicher, wenn sie angemessen ist. -/
theorem nachfristTraegt_ja_iff (l : Lage) : l.nachfristTraegt = .ja ↔ l.nachfristAngemessen = .ja := by
  unfold Lage.nachfristTraegt
  cases l.nachfristAngemessen <;> cases l.nachfristWirkungslos <;> simp [Wertung.oder, Wertung.und, Wertung.nicht]

/-- Ist eine Nachfrist fruchtlos abgelaufen? Kleene-Oder über alle Nachfristen: nach der Leistungszeit gesetzt (`nachfristNachLeistungszeit`),
    zählend (`nachfristTraegt`) und die Nachholung nicht erfüllt (`nicht` des Zustands). Ohne Nachfrist `nein`. -/
def Lage.nachfristFruchtlos (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  oderListe ((nachfristen evs s).map fun n =>
    Wertung.und (l.nachfristNachLeistungszeit n.1)
      (Wertung.und l.nachfristTraegt (Wertung.nicht ((l.nachholung n.1 n.2).zustand evs s))))

/-- Liegt bis zum Stichtag eine Erfüllung vor, gleich ob rechtzeitig? Tatsache aus der Ereignisliste. Das Ereignis „Erfüllung“ meint die
    vollständige, ordnungsgemäße Leistung; ein mangelhafter oder gescheiterter Versuch gehört nicht hinein. -/
def erbracht (evs : List (Ereignis Handlung)) (s : Datum) : Bool :=
  evs.any fun e =>
    match e.art with
    | .handlung _ => Datum.le e.tag s
    | _ => false

/-- Läuft am Stichtag eine bis dahin gesetzte Nachfrist (letzter Tag eingeschlossen)? Tatsache aus der Ereignisliste. -/
def laeuftNachfrist (evs : List (Ereignis Handlung)) (s : Datum) : Bool :=
  (nachfristen evs s).any fun n => Datum.le s n.2

/-- **Der Weg ohne Nachfrist (Rechtsprechung, nicht der Wortlaut):** OGH RS0018371, RS0018400, RS0018416, RS0024465. Ist zur gehörigen Zeit
    erfüllt, `nein`. Sonst Kleene-Oder aus Verweigerung und offensichtlicher Unfähigkeit. **Anwendung:** Wurde bis zum Stichtag doch etwas
    erfüllt (verspätet oder vorzeitig), wird aus `ja` ein `offen`, weil die gelesenen Rechtssätze nicht entscheiden, was eine nachgeholte
    ordnungsgemäße Leistung an der Verweigerung ändert.
    Ebenso `offen` statt `ja`, solange eine gesetzte Nachfrist läuft: Der Gläubiger darf auch nach einer Weigerung eine Nachfrist setzen
    (RS0018371 T1); ob er vor ihrem Ablauf trotzdem sofort zurücktreten kann, entscheiden die gelesenen Rechtssätze nicht. -/
def Lage.ohneNachfrist (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  if l.leistung.zustand evs s = .ja then .nein
  else if erbracht evs s || laeuftNachfrist evs s then Wertung.und .offen (Wertung.oder l.erfuellungVerweigert l.nachholungAussichtslos)
  else Wertung.oder l.erfuellungVerweigert l.nachholungAussichtslos

/-- **Der Weg des Wortlauts:** Leistung nicht zur gehörigen Zeit (Zustand `nein`), Androhung und fruchtlos abgelaufene angemessene Nachfrist, die
    nach der Leistungszeit gesetzt wurde (Lesart #740). -/
def Lage.mitNachfrist (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  Wertung.und (Wertung.nicht (l.leistung.zustand evs s))
    (Wertung.und l.androhung (l.nachfristFruchtlos evs s))

/-- Ist bis zum Stichtag der Rücktritt ohne Nachfrist erklärt worden? Tatsache: ein Ereignis `zurueckgetreten`, vor dem und an dessen Tag keine
    Nachfrist gesetzt wurde. -/
def ohneNachfristErklaert (evs : List (Ereignis Handlung)) (s : Datum) : Bool :=
  evs.any fun e =>
    match e.art with
    | .zurueckgetreten => Datum.le e.tag s && (nachfristen evs s).all (fun n => Datum.lt e.tag n.1)
    | _ => false

/-- Wurde bis zum Stichtag eine eigene Rücktrittserklärung nach dem Ende aller gesetzten Nachfristen abgegeben? Tatsache. -/
def spaeterErklaert (evs : List (Ereignis Handlung)) (s : Datum) : Bool :=
  evs.any fun e =>
    match e.art with
    | .zurueckgetreten => Datum.le e.tag s && !(nachfristen evs s).isEmpty && (nachfristen evs s).all (fun n => Datum.lt n.2 e.tag)
    | _ => false

/-- **Rücktritt ohne Nachfrist erklärt (OGH RS0018395):** »Rücktritt ohne Nachfrist erlangt erst nach Ablauf einer angemessenen Frist Wirksamkeit.«
    Ist die Leistungszeit vorbei, die Leistung nicht rechtzeitig erbracht und der Rücktritt ohne Nachfrist erklärt (oder nach einer wirkungslosen zu
    kurzen Nachfrist gesondert erklärt), `offen`, weil das Modell die angemessene Frist nicht rechnet. Sonst `nein`: **Ohne Erklärung ist in diesem Weg
    nichts entstanden, weil noch kein Rücktritt erklärt ist.** Nie `ja`. -/
def Lage.erklaertOhneNachfrist (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool (Datum.lt l.leistung.ende s))
      (Wertung.und .offen (Wertung.nicht (l.leistung.zustand evs s))))
    (Wertung.oder (Wertung.ofBool (ohneNachfristErklaert evs s))
      (Wertung.und (Wertung.ofBool (spaeterErklaert evs s))
        (Wertung.und l.nachfristWirkungslos (Wertung.nicht l.nachfristAngemessen))))

/-- Der Weg ohne Nachfrist durch bloße Erklärung ist nie `ja`. -/
theorem erklaertOhneNachfrist_ne_ja (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : l.erklaertOhneNachfrist evs s ≠ .ja := by
  intro h
  unfold Lage.erklaertOhneNachfrist at h
  rw [Pflicht.und_eq_ja, Pflicht.und_eq_ja, Pflicht.und_eq_ja] at h
  exact absurd h.1.2.1 (by decide)

/-- **Die Voraussetzungen des Rücktritts nach § 918 Abs 1 ABGB (im Modell):** Entgeltlichkeit, Vertragstreue des Gläubigers (RS0016326) und (Weg ohne Nachfrist nach der Rechtsprechung,
    `Lage.ohneNachfrist`, oder Weg des Wortlauts mit Nachfrist, `Lage.mitNachfrist`, oder ohne Nachfrist erklärt, `Lage.erklaertOhneNachfrist`), dreiwertig.
    `ja` heißt: alle Merkmale eines Wegs sind erfüllt; `nein`: die Entgeltlichkeit, die Vertragstreue oder alle drei Wege scheiden fest aus; `offen`: das
    Modell entscheidet nicht (nie als „Rücktritt möglich“ zu lesen). Ohne Rücktrittserklärung sagt ein `nein` auch: noch kein Rücktritt ohne Nachfrist erklärt.
    Verweigerung und Aussichtslosigkeit beschreiben den Stand **zum Stichtag**; einen Tag der Verweigerung kennt das Modell nicht. Im Weg ohne Nachfrist ist der Stichtag
    der Tag, an dem der Rücktritt erklärt werden soll: Was danach geschieht (etwa eine Lieferung nach erklärtem Rücktritt), gehört nicht in
    die Prüfung. -/
def Lage.ruecktrittsvoraussetzungen (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  Wertung.und l.entgeltlich
    (Wertung.und l.glaeubigerVertragstreu (Wertung.oder (l.ohneNachfrist evs s)
      (Wertung.oder (l.mitNachfrist evs s) (l.erklaertOhneNachfrist evs s))))

/-- Die Lesart ist `ja` genau dann, wenn die Nachfrist nach dem letzten Tag der Leistungszeit gesetzt wurde; sonst `offen`, nie `nein`. -/
theorem nachfristNachLeistungszeit_eq (l : Lage) (g : Datum) :
    (l.nachfristNachLeistungszeit g = .ja ↔ Datum.lt l.leistung.ende g = true) ∧
    (Datum.lt l.leistung.ende g = false → l.nachfristNachLeistungszeit g = .offen) := by
  unfold Lage.nachfristNachLeistungszeit
  constructor
  · by_cases h : Datum.lt l.leistung.ende g = true <;> simp [h]
  · intro h; simp [h]

theorem mem_nachfristen {evs : List (Ereignis Handlung)} {s g bis : Datum} (h : (g, bis) ∈ nachfristen evs s) :
    (⟨g, .nachfristGesetzt bis⟩ : Ereignis Handlung) ∈ evs ∧ Datum.le g s = true ∧ Datum.le g bis = true := by
  unfold nachfristen at h
  rw [List.mem_filterMap] at h
  obtain ⟨⟨t, art⟩, he, h2⟩ := h
  cases art with
  | handlung x => simp at h2
  | gemahnt => simp at h2
  | zurueckgetreten => simp at h2
  | nachfristGesetzt b =>
    simp only at h2
    by_cases hl : (Datum.le t s && Datum.le t b) = true
    · rw [ite_eq_left hl] at h2
      simp only [Option.some.injEq, Prod.mk.injEq] at h2
      obtain ⟨rfl, rfl⟩ := h2
      rw [Bool.and_eq_true] at hl
      exact ⟨he, hl.1, hl.2⟩
    · rw [ite_eq_right hl] at h2
      simp at h2

private theorem verzug_oder_eq_ja {a b : Wertung} : Wertung.oder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [Wertung.oder]

/-- Wer zur gehörigen Zeit erfüllt hat, hat etwas erbracht. -/
theorem erbracht_of_zustand_ja (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) (h : l.leistung.zustand evs s = .ja) :
    erbracht evs s = true := by
  obtain ⟨e, he, ha, hs, _⟩ := (Pflicht.zustand_ja_iff _ _ _).1 h
  unfold erbracht
  rw [List.any_eq_true]
  exact ⟨e, he, by rw [ha]; exact hs⟩

/-- **Satz (Merkmale des Wegs ohne Nachfrist):** `ja` genau dann, wenn bis zum Stichtag nichts erbracht ist, keine Nachfrist läuft und die
    Erfüllung verweigert wird oder der Schuldner offensichtlich nicht leisten kann. -/
theorem ohneNachfrist_ja_iff (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) :
    l.ohneNachfrist evs s = .ja ↔
      erbracht evs s = false ∧ laeuftNachfrist evs s = false ∧
        (l.erfuellungVerweigert = .ja ∨ l.nachholungAussichtslos = .ja) := by
  unfold Lage.ohneNachfrist
  by_cases hz : l.leistung.zustand evs s = .ja
  · simp [hz, erbracht_of_zustand_ja l evs s hz]
  · by_cases he : (erbracht evs s || laeuftNachfrist evs s) = true
    · have hn : ¬ (erbracht evs s = false ∧ laeuftNachfrist evs s = false) := by
        rintro ⟨h1, h2⟩
        simp [h1, h2] at he
      rw [ite_eq_right hz, ite_eq_left he, ← and_assoc, iff_false_intro hn, false_and, iff_false]
      cases l.erfuellungVerweigert <;> cases l.nachholungAussichtslos <;> simp [Wertung.und, Wertung.oder]
    · have hn : erbracht evs s = false ∧ laeuftNachfrist evs s = false := by
        simpa using he
      rw [ite_eq_right hz, ite_eq_right he, ← and_assoc, iff_true_intro hn, true_and]
      cases l.erfuellungVerweigert <;> cases l.nachholungAussichtslos <;> simp [Wertung.oder]

/-- **Satz (Merkmale):** Die Voraussetzungen sind `ja` genau dann, wenn der Vertrag entgeltlich, der Gläubiger vertragstreu ist und entweder der Weg ohne Nachfrist
    offensteht (nichts erbracht; Verweigerung oder offensichtliche Unfähigkeit) oder die Leistung nicht zur gehörigen Zeit erfüllt wurde
    (Zustand `nein`), die Androhung vorliegt und eine nach dem letzten Tag der Leistungszeit gesetzte (Lesart #740), angemessene Nachfrist
    fruchtlos abgelaufen ist. -/
theorem ruecktritt_ja_iff (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum) :
    l.ruecktrittsvoraussetzungen evs s = .ja ↔
      l.entgeltlich = .ja ∧ l.glaeubigerVertragstreu = .ja ∧
      ((erbracht evs s = false ∧ laeuftNachfrist evs s = false ∧ (l.erfuellungVerweigert = .ja ∨ l.nachholungAussichtslos = .ja)) ∨
       (l.leistung.zustand evs s = .nein ∧ l.androhung = .ja ∧
        ∃ n ∈ nachfristen evs s, Datum.lt l.leistung.ende n.1 = true ∧ l.nachfristAngemessen = .ja ∧
          (l.nachholung n.1 n.2).zustand evs s = .nein)) := by
  unfold Lage.ruecktrittsvoraussetzungen
  rw [Pflicht.und_eq_ja, Pflicht.und_eq_ja, verzug_oder_eq_ja, verzug_oder_eq_ja, ohneNachfrist_ja_iff,
    or_iff_left (erklaertOhneNachfrist_ne_ja l evs s)]
  unfold Lage.mitNachfrist Lage.nachfristFruchtlos
  simp only [Pflicht.und_eq_ja, Pflicht.nicht_eq_ja, oderListe_eq_ja, List.mem_map, (nachfristNachLeistungszeit_eq l _).1,
    nachfristTraegt_ja_iff]

/-- **Satz (Wer rechtzeitig leistet, gibt keinen Rücktrittsgrund):** Ist die Pflicht zur Erfüllung zum Stichtag erfüllt (`ja`), ist das Ergebnis `nein`,
    gleich wie die übrigen Wertungen ausfallen, auch wenn sie alle offen sind: ein feststehender Mangel schlägt Offen. -/
theorem kein_ruecktritt_bei_rechtzeitiger_leistung (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (h : l.leistung.zustand evs s = .ja) : l.ruecktrittsvoraussetzungen evs s = .nein := by
  have h3 : l.erklaertOhneNachfrist evs s = .nein := by
    unfold Lage.erklaertOhneNachfrist
    rw [h]
    cases Datum.lt l.leistung.ende s <;> rfl
  unfold Lage.ruecktrittsvoraussetzungen Lage.ohneNachfrist Lage.mitNachfrist
  rw [h, h3]
  cases l.entgeltlich <;> cases l.glaeubigerVertragstreu <;> cases l.androhung <;> cases l.nachfristFruchtlos evs s <;> simp [Wertung.und, Wertung.oder, Wertung.nicht]

/-- **Satz (Wer in der Nachfrist leistet, beendet den Rücktritt):** Gibt es genau eine Nachfrist (Setzung `g`, Ende `bis`) und liegt eine Erfüllung
    zwischen `g` und `bis` (beide Grenztage eingeschlossen) bis zum Stichtag, sind die Voraussetzungen nie `ja`. -/
theorem nachholung_in_nachfrist_vermeidet_ruecktritt (l : Lage) (evs : List (Ereignis Handlung)) (s g bis t : Datum)
    (hn : nachfristen evs s = [(g, bis)]) (he : (⟨t, .handlung .erfuellung⟩ : Ereignis Handlung) ∈ evs)
    (h1 : Datum.le g t = true) (h2 : Datum.le t bis = true) (h3 : Datum.le t s = true) :
    l.ruecktrittsvoraussetzungen evs s ≠ .ja := by
  intro h
  have herb : erbracht evs s = true := by
    unfold erbracht
    rw [List.any_eq_true]
    exact ⟨_, he, h3⟩
  obtain ⟨_, _, hw⟩ := (ruecktritt_ja_iff l evs s).1 h
  rcases hw with ⟨hf, _, _⟩ | ⟨_, _, n, hn', _, _, h5⟩
  · rw [herb] at hf
    exact absurd hf (by decide)
  rw [hn] at hn'
  simp only [List.mem_singleton] at hn'
  subst hn'
  have hja : (l.nachholung g bis).zustand evs s = .ja :=
    (Pflicht.zustand_ja_iff _ _ _).2 ⟨_, he, rfl, h3, Pflicht.rechtzeitig_im_zeitraum _ _ h1 h2⟩
  rw [hja] at h5
  exact absurd h5 (by decide)

/-! ### Monotonie -/

/-- `l'` entsteht aus `l`, indem man die offenen Wertungen entscheidet (`⊑`); die Leistungspflicht verfeinert sich wie in `Pflicht.Verfeinert`. -/
structure Lage.Verfeinert (l l' : Lage) : Prop where
  /-- Die Leistungspflicht verfeinert sich. -/
  leistung : Pflicht.Verfeinert l.leistung l'.leistung
  /-- `entgeltlich`. -/
  entgeltlich : Wertung.Verfeinert l.entgeltlich l'.entgeltlich
  /-- `androhung`. -/
  androhung : Wertung.Verfeinert l.androhung l'.androhung
  /-- `nachfristAngemessen`. -/
  nachfristAngemessen : Wertung.Verfeinert l.nachfristAngemessen l'.nachfristAngemessen
  /-- `nachfristWirkungslos`. -/
  nachfristWirkungslos : Wertung.Verfeinert l.nachfristWirkungslos l'.nachfristWirkungslos
  /-- `hinderungNachfrist`. -/
  hinderungNachfrist : Wertung.Verfeinert l.hinderungNachfrist l'.hinderungNachfrist
  /-- `erfuellungVerweigert`. -/
  erfuellungVerweigert : Wertung.Verfeinert l.erfuellungVerweigert l'.erfuellungVerweigert
  /-- `nachholungAussichtslos`. -/
  nachholungAussichtslos : Wertung.Verfeinert l.nachholungAussichtslos l'.nachholungAussichtslos
  /-- `glaeubigerVertragstreu`. -/
  glaeubigerVertragstreu : Wertung.Verfeinert l.glaeubigerVertragstreu l'.glaeubigerVertragstreu

/-- Der Weg ohne Nachfrist ist monoton. -/
theorem ohneNachfrist_mono {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum) :
    Wertung.Verfeinert (l.ohneNachfrist evs s) (l'.ohneNachfrist evs s) := by
  have ho := Wertung.oder_mono h.erfuellungVerweigert h.nachholungAussichtslos
  have hz := Pflicht.zustand_mono h.leistung evs s
  unfold Lage.ohneNachfrist
  by_cases h1 : l.leistung.zustand evs s = .ja
  · have h2 : l'.leistung.zustand evs s = .ja := (Wertung.gleich_wenn_bestimmt hz (by rw [h1]; decide)).symm.trans h1
    rw [ite_eq_left h1, ite_eq_left h2]
    exact Wertung.verfeinert_refl _
  · rw [ite_eq_right h1]
    by_cases h2 : l'.leistung.zustand evs s = .ja
    · rw [ite_eq_left h2, ite_eq_left (show (erbracht evs s || laeuftNachfrist evs s) = true by
        rw [erbracht_of_zustand_ja l' evs s h2]; rfl)]
      revert ho
      cases l.erfuellungVerweigert <;> cases l.nachholungAussichtslos <;> cases l'.erfuellungVerweigert <;>
        cases l'.nachholungAussichtslos <;> decide
    · rw [ite_eq_right h2]
      split
      · exact Wertung.und_mono (Wertung.verfeinert_refl _) ho
      · exact ho

/-- Ob die gesetzte Frist zählt, ist monoton. -/
theorem nachfristTraegt_mono {l l' : Lage} (h : Lage.Verfeinert l l') : Wertung.Verfeinert l.nachfristTraegt l'.nachfristTraegt :=
  Wertung.oder_mono h.nachfristAngemessen (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono h.nachfristWirkungslos))

/-- Der Weg durch Erklärung ohne Nachfrist ist monoton. -/
theorem erklaertOhneNachfrist_mono {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum) :
    Wertung.Verfeinert (l.erklaertOhneNachfrist evs s) (l'.erklaertOhneNachfrist evs s) := by
  unfold Lage.erklaertOhneNachfrist
  rw [h.leistung.ende]
  exact Wertung.und_mono
    (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono (Pflicht.zustand_mono h.leistung evs s))))
    (Wertung.oder_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.verfeinert_refl _)
        (Wertung.und_mono h.nachfristWirkungslos (Wertung.nicht_mono h.nachfristAngemessen))))

/-- **Satz (Monotonie):** Entscheidet man offene Wertungen, verfeinert sich das Ergebnis. -/
theorem ruecktritt_mono {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum) :
    Wertung.Verfeinert (l.ruecktrittsvoraussetzungen evs s) (l'.ruecktrittsvoraussetzungen evs s) := by
  unfold Lage.ruecktrittsvoraussetzungen Lage.mitNachfrist Lage.nachfristFruchtlos
  refine Wertung.und_mono h.entgeltlich (Wertung.und_mono h.glaeubigerVertragstreu
    (Wertung.oder_mono (ohneNachfrist_mono h evs s)
      (Wertung.oder_mono (Wertung.und_mono (Wertung.nicht_mono (Pflicht.zustand_mono h.leistung evs s))
        (Wertung.und_mono h.androhung (oderListe_map_mono _ _ _ ?_))) (erklaertOhneNachfrist_mono h evs s))))
  intro n _
  have hz : l'.nachfristNachLeistungszeit n.1 = l.nachfristNachLeistungszeit n.1 := by
    unfold Lage.nachfristNachLeistungszeit
    rw [h.leistung.ende]
  refine Wertung.und_mono (hz ▸ Wertung.verfeinert_refl _) (Wertung.und_mono (nachfristTraegt_mono h)
    (Wertung.nicht_mono (Pflicht.zustand_mono ?_ evs s)))
  exact ⟨rfl, rfl, rfl, Wertung.verfeinert_refl _, h.hinderungNachfrist⟩

/-- **Satz (bestimmt bleibt bestimmt):** Ist das Ergebnis bei offenen Wertungen schon `ja` oder `nein`, bleibt es bei jeder Entscheidung der
    offenen Wertungen gleich (Anschluss an `Wertung.gleich_wenn_bestimmt`, die Grundlage von `Wertung.bestimmt_bleibt`). -/
theorem ruecktritt_bestimmt_bleibt {l l' : Lage} (h : Lage.Verfeinert l l') (evs : List (Ereignis Handlung)) (s : Datum)
    (hb : l.ruecktrittsvoraussetzungen evs s ≠ .offen) :
    l'.ruecktrittsvoraussetzungen evs s = l.ruecktrittsvoraussetzungen evs s :=
  (Wertung.gleich_wenn_bestimmt (ruecktritt_mono h evs s) hb).symm

/-! ### Grenzen der Nachfrist, für jede Lage mit entschiedenen Wertungen -/

/-- Hilfssatz: Die Nachfristen einer Liste mit genau einem Ereignis `nachfristGesetzt` sind, ab dem Tag der Setzung, genau dieses eine. -/
theorem nachfristen_einzeln (g bis s : Datum) (h : Datum.le g s = true) (hb : Datum.le g bis = true) :
    nachfristen [⟨g, .nachfristGesetzt bis⟩] s = [(g, bis)] := by
  simp [nachfristen, h, hb]

/-- Die Annahmen der Grenzsätze: alle Wertungen entschieden (`ja`, bei den Hinderungsgründen `nein`). -/
structure Entschieden (l : Lage) : Prop where
  /-- Der Vertrag ist entgeltlich. -/
  entgeltlich : l.entgeltlich = .ja
  /-- Der Gläubiger ist vertragstreu. -/
  glaeubigerVertragstreu : l.glaeubigerVertragstreu = .ja
  /-- Der Gläubiger hat den Rücktritt für den Fall der Versäumung erklärt. -/
  androhung : l.androhung = .ja
  /-- Die Nachfrist ist angemessen. -/
  nachfristAngemessen : l.nachfristAngemessen = .ja
  /-- Kein Hinderungsgrund bei der Leistung. -/
  hinderungLeistung : l.leistung.hinderung = .nein
  /-- Kein Hinderungsgrund bei der Nachfrist. -/
  hinderungNachfrist : l.hinderungNachfrist = .nein

/-- **Grenze (Tag nach dem Ende der Nachfrist):** Wurde die Nachfrist am Tag `g` **nach dem letzten Tag der Leistungszeit** gesetzt (`g` nicht nach `bis`; Lesart #740)
    und nie geleistet, sind bei entschiedenen Wertungen die Voraussetzungen des Rücktritts am Tag nach dem Ende der Nachfrist erfüllt (`ja`). -/
theorem ruecktritt_nach_fruchtloser_nachfrist (l : Lage) (hl : Entschieden l) (g bis : Datum) (hg : Datum.le g bis = true)
    (hv : Datum.lt l.leistung.ende g = true) :
    l.ruecktrittsvoraussetzungen [⟨g, .nachfristGesetzt bis⟩] (Datum.folgetag bis) = .ja := by
  have hs : Datum.le g (Datum.folgetag bis) = true := le_trans hg (le_of_lt (lt_folgetag bis))
  have hz : Datum.lt l.leistung.ende (Datum.folgetag bis) = true := lt_of_lt_of_le hv hs
  refine (ruecktritt_ja_iff l _ _).2 ⟨hl.entgeltlich, hl.glaeubigerVertragstreu, Or.inr ⟨?_, hl.androhung, (g, bis), ?_, hv, hl.nachfristAngemessen, ?_⟩⟩
  · exact (Pflicht.zustand_nein_iff _ _ _).2 ⟨hz, hl.hinderungLeistung, by simp⟩
  · rw [nachfristen_einzeln g bis _ hs hg]; simp
  · exact (Pflicht.zustand_nein_iff _ _ _).2 ⟨lt_folgetag bis, hl.hinderungNachfrist, by simp⟩

/-- **Grenze (letzter Tag der Nachfrist):** Am letzten Tag der Nachfrist (und ab ihrer Setzung) ist das Ergebnis nie `ja`, gleich wie alle Wertungen
    ausfallen: Die Nachfrist läuft noch, je nach Wertungen ist es `nein` oder `offen`. -/
theorem ruecktritt_am_letzten_tag_nicht (l : Lage) (g bis : Datum) (hg : Datum.le g bis = true) :
    l.ruecktrittsvoraussetzungen [⟨g, .nachfristGesetzt bis⟩] bis ≠ .ja := by
  intro h
  obtain ⟨_, _, hw⟩ := (ruecktritt_ja_iff l _ _).1 h
  have hbb : Datum.le bis bis = true := by
    unfold Datum.le
    simp
  rcases hw with ⟨_, hf, _⟩ | ⟨_, _, n, hn, _, _, h5⟩
  · simp [laeuftNachfrist, nachfristen_einzeln g bis bis hg hg, hbb] at hf
  rw [nachfristen_einzeln g bis bis hg hg] at hn
  simp only [List.mem_singleton] at hn
  subst hn
  have := ((Pflicht.zustand_nein_iff _ _ _).1 h5).1
  simp [Lage.nachholung, lt_irrefl] at this

/-- **Satz (Lesart zur vorzeitigen Nachfrist, #740):** Wurde keine der Nachfristen nach dem letzten Tag der Leistungszeit gesetzt (jede am oder vor
    `leistung.ende`) und steht weder eine Verweigerung noch eine offensichtliche Unfähigkeit fest, sind die Voraussetzungen des Rücktritts nie `ja`,
    gleich wie die übrigen Wertungen ausfallen und wann der Stichtag liegt. Das ist die Lesart des Modells (siehe Kopf), keine Entscheidung der
    Rechtsfrage: Das Ergebnis ist dann `nein` oder `offen`. -/
theorem vorzeitige_nachfrist_nie_ja (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (hv : ∀ n ∈ nachfristen evs s, Datum.lt l.leistung.ende n.1 = false)
    (hw : l.erfuellungVerweigert ≠ .ja) (hu : l.nachholungAussichtslos ≠ .ja) :
    l.ruecktrittsvoraussetzungen evs s ≠ .ja := by
  intro h
  obtain ⟨_, _, ⟨_, _, h1 | h1⟩ | ⟨_, _, n, hn, hlt, _⟩⟩ := (ruecktritt_ja_iff l evs s).1 h
  · exact hw h1
  · exact hu h1
  rw [hv n hn] at hlt
  exact Bool.false_ne_true hlt

/-! ### Der Weg ohne Nachfrist -/

/-- **Satz (Verweigerung, auch vor Fälligkeit; OGH RS0018416, RS0024465):** Ist der Vertrag entgeltlich und der Gläubiger vertragstreu, wird die Erfüllung ernsthaft und endgültig
    verweigert, ist bis zum Stichtag nichts erbracht und läuft keine Nachfrist, sind die Voraussetzungen erfüllt: an jedem solchen Stichtag, auch vor dem Ende der Leistungszeit,
    ohne Nachfrist und ohne Androhung. -/
theorem ruecktritt_bei_verweigerung (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (he : l.entgeltlich = .ja) (ht : l.glaeubigerVertragstreu = .ja) (hv : l.erfuellungVerweigert = .ja) (hn : erbracht evs s = false)
    (hf : laeuftNachfrist evs s = false) :
    l.ruecktrittsvoraussetzungen evs s = .ja :=
  (ruecktritt_ja_iff l evs s).2 ⟨he, ht, Or.inl ⟨hn, hf, Or.inl hv⟩⟩

/-- **Satz (aussichtslose Nachholung; OGH RS0018400, RS0024465):** Dasselbe, wenn die Nachholung aussichtslos ist. -/
theorem ruecktritt_bei_aussichtsloser_nachholung (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (he : l.entgeltlich = .ja) (ht : l.glaeubigerVertragstreu = .ja) (hu : l.nachholungAussichtslos = .ja) (hn : erbracht evs s = false)
    (hf : laeuftNachfrist evs s = false) :
    l.ruecktrittsvoraussetzungen evs s = .ja :=
  (ruecktritt_ja_iff l evs s).2 ⟨he, ht, Or.inl ⟨hn, hf, Or.inr hu⟩⟩

/-- **Satz (ohne Verweigerung, Unfähigkeit und Erklärung zählt nur die Nachfrist):** Stehen die ersten beiden fest nicht und ist kein Rücktritt erklärt,
    ist das Ergebnis das des Wortlaut-Wegs. -/
theorem ohne_verweigerung_nur_nachfrist (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (hv : l.erfuellungVerweigert = .nein) (hu : l.nachholungAussichtslos = .nein) (hz : ∀ e ∈ evs, e.art ≠ .zurueckgetreten) :
    l.ruecktrittsvoraussetzungen evs s =
      Wertung.und l.entgeltlich (Wertung.und l.glaeubigerVertragstreu (l.mitNachfrist evs s)) := by
  have h : l.ohneNachfrist evs s = .nein := by
    unfold Lage.ohneNachfrist
    rw [hv, hu]
    split
    · rfl
    · split <;> rfl
  have h1 : ohneNachfristErklaert evs s = false := by
    unfold ohneNachfristErklaert
    rw [List.any_eq_false]
    intro e he
    have := hz e he
    cases ha : e.art <;> simp_all
  have h2 : spaeterErklaert evs s = false := by
    unfold spaeterErklaert
    rw [List.any_eq_false]
    intro e he
    have := hz e he
    cases ha : e.art <;> simp_all
  have h3 : l.erklaertOhneNachfrist evs s = .nein := by
    unfold Lage.erklaertOhneNachfrist
    rw [h1, h2]
    cases Wertung.und (Wertung.ofBool (Datum.lt l.leistung.ende s))
      (Wertung.und .offen (Wertung.nicht (l.leistung.zustand evs s))) <;> rfl
  unfold Lage.ruecktrittsvoraussetzungen
  rw [h, h3]
  cases l.mitNachfrist evs s <;> rfl

/-! ### Beispiel (Nicht-Leerheit und Grenzen an Daten) -/

/-- Beispiel einer Lage: Leistungszeit 30 Tage ab dem Vertragsabschluss am 1. März 2027 (Ende 31. März 2027, Tagesfrist der Grundlagen).
    **Annahmen dieses Beispiels:** entgeltlicher Vertrag, Rücktritt für den Fall der Versäumung erklärt, Nachfrist angemessen und nicht wirkungslos, kein Hinderungsgrund,
    keine Verweigerung, Nachholung nicht aussichtslos, Gläubiger vertragstreu. -/
def beispiel : Lage :=
  { leistung := { Pflicht.tagesfrist Partei.schuldner Handlung.erfuellung ⟨2027, 3, 1⟩ 30 with
      folgeErfuellt := "Erfüllung zur gehörigen Zeit", folgeVerletzt := "nicht zur gehörigen Zeit erfüllt (Abs 1)",
      hinderung := .nein },
    entgeltlich := .ja, androhung := .ja, nachfristAngemessen := .ja, nachfristWirkungslos := .nein, hinderungNachfrist := .nein,
    erfuellungVerweigert := .nein, nachholungAussichtslos := .nein,
    glaeubigerVertragstreu := .ja }

/-- Die Ereignisse des Beispiels: Am 6. April 2027 setzt der Gläubiger eine Nachfrist bis zum 20. April 2027. -/
def nachfristEreignis : Ereignis Handlung := ⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩

/-- Grenzen beidseitig der Leistungszeit im Beispiel: Das Ende der Leistungszeit ist der 31. März 2027. -/
theorem beispiel_leistungszeit : beispiel.leistung.ende = ⟨2027, 3, 31⟩ := by decide +kernel

/-- **Ablauf im Beispiel, Stichtag für Stichtag:** Am 31. März (letzter Tag der Leistungszeit) ist die Leistung noch offen, am 1. April verletzt
    (die Voraussetzungen sind `nein`, weil noch keine Nachfrist gesetzt ist); am 6. und am 20. April (letzter Tag der Nachfrist) stehen sie nicht
    fest (`offen`); am 21. April, dem Tag nach dem Ende der Nachfrist, sind sie erfüllt (`ja`). -/
theorem beispiel_ablauf :
    beispiel.leistung.zustand [nachfristEreignis] ⟨2027, 3, 31⟩ = .offen ∧
    beispiel.leistung.zustand [nachfristEreignis] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 6⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 20⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .ja := by decide +kernel

/-- **Nachholung in der Nachfrist, am letzten Tag und danach:** Leistet der Schuldner am 20. April (letzter Tag der Nachfrist), sind die Voraussetzungen
    am 21. April `nein` (Anwendung von `nachholung_in_nachfrist_vermeidet_ruecktritt`); leistet er erst am 21. April, ist die Nachfrist fruchtlos
    abgelaufen und die Voraussetzungen sind `ja`: Eine verspätete Leistung heilt nicht. -/
theorem beispiel_nachholung :
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .ja := by decide +kernel

/-- **Vorzeitige Nachfrist (#740):** Die Nachfrist wurde am 10. März 2027 gesetzt (bis 20. März), also vor dem Ende der Leistungszeit (31. März); am 1. April ist sie
    abgelaufen, die Leistung nicht erbracht. Früher ergab das `ja`, jetzt `offen` (die Rechtsfrage ist offen, siehe Kopf), nie `ja` (`vorzeitige_nachfrist_nie_ja`). Eine
    Nachfrist nach der Leistungszeit gibt `ja` (`beispiel_ablauf`). -/
theorem beispiel_vorzeitige_nachfrist :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩] ⟨2027, 4, 1⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen
      [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩] ⟨2027, 4, 1⟩ = .offen := by
  decide +kernel

/-- **Grenze der Leistungszeit (#740), beidseitig:** Eine Nachfrist, die am letzten Tag der Leistungszeit (31. März 2027) gesetzt wird (bis 10. April), gibt am 11. April
    `offen`; am Tag danach, dem 1. April, gesetzt (bis 10. April), gibt sie am 11. April `ja`. -/
theorem beispiel_grenze_leistungszeit :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .nachfristGesetzt ⟨2027, 4, 10⟩⟩] ⟨2027, 4, 11⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 1⟩, .nachfristGesetzt ⟨2027, 4, 10⟩⟩] ⟨2027, 4, 11⟩ = .ja := by
  decide +kernel

/-- **Mehrere Nachfristen (#740):** Gibt es neben einer vorzeitigen auch eine nach der Leistungszeit gesetzte, fruchtlos abgelaufene Nachfrist, zählt diese (Kleene-Oder):
    das Ergebnis ist `ja`. -/
theorem beispiel_zwei_nachfristen :
    beispiel.ruecktrittsvoraussetzungen
      [⟨⟨2027, 3, 10⟩, .nachfristGesetzt ⟨2027, 3, 20⟩⟩, nachfristEreignis] ⟨2027, 4, 21⟩ = .ja := by
  decide +kernel

/-- **Nicht-Leerheit von `kein_ruecktritt_bei_rechtzeitiger_leistung`:** Die Leistung am 31. März ist rechtzeitig; das Ergebnis ist `nein`, auch wenn alle Wertungen offen
    sind (Lage mit nur der Leistungspflicht, Voreinstellung offen). -/
theorem beispiel_rechtzeitig :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    ({ leistung := beispiel.leistung } : Lage).ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein := by
  decide +kernel

/-- **Voreinstellung offen:** Ohne Angabe der Wertungen ist das Ergebnis nach Fristablauf `offen`, nie `ja` oder `nein`. -/
theorem beispiel_offen :
    ({ leistung := beispiel.leistung } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen := by
  decide +kernel

/-- Nicht-Leerheit von `ruecktritt_nach_fruchtloser_nachfrist` und `ruecktritt_am_letzten_tag_nicht`: Das Beispiel erfüllt die Annahmen. -/
example : beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩] (Datum.folgetag ⟨2027, 4, 20⟩) = .ja :=
  ruecktritt_nach_fruchtloser_nachfrist beispiel ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ _ _ (by decide +kernel) (by decide +kernel)

example : beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 20⟩⟩] ⟨2027, 4, 20⟩ ≠ .ja :=
  ruecktritt_am_letzten_tag_nicht beispiel _ _ (by decide +kernel)

/-- **Verweigerung vor Fälligkeit:** Am 10. März 2027 (Leistungszeit bis 31. März) verweigert der Schuldner ernsthaft und endgültig; ohne jede
    Nachfrist sind die Voraussetzungen `ja`. Ohne Verweigerung sind sie an diesem Tag `nein`. -/
theorem beispiel_verweigerung_vor_faelligkeit :
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 3, 10⟩ = .ja ∧
    beispiel.ruecktrittsvoraussetzungen [] ⟨2027, 3, 10⟩ = .nein := by
  decide +kernel

example : ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 3, 10⟩ = .ja :=
  ruecktritt_bei_verweigerung _ _ _ rfl rfl rfl rfl rfl

example : ({ beispiel with nachholungAussichtslos := .ja } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 4, 1⟩ = .ja :=
  ruecktritt_bei_aussichtsloser_nachholung _ _ _ rfl rfl rfl rfl rfl

example : beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ =
    Wertung.und beispiel.entgeltlich (Wertung.und beispiel.glaeubigerVertragstreu
      (beispiel.mitNachfrist [nachfristEreignis] ⟨2027, 4, 21⟩)) :=
  ohne_verweigerung_nur_nachfrist _ _ _ rfl rfl (by simp [nachfristEreignis])

/-- **Wortlaut und Rechtsprechung an einem Beispiel:** Verweigert der Schuldner und setzt niemand eine Nachfrist, ist der Weg des Wortlauts `nein`,
    die Voraussetzungen nach der Rechtsprechung sind `ja`. -/
theorem beispiel_wortlaut_und_rechtsprechung :
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).mitNachfrist [] ⟨2027, 4, 1⟩ = .nein ∧
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 4, 1⟩ = .ja := by
  decide +kernel

/-- **Trotz Verweigerung geleistet (offen):** Wird nach der Leistungszeit doch geleistet (am 1. April) und steht die Verweigerung fest, entscheidet
    das Modell nicht; zur gehörigen Zeit geleistet (am 31. März), ist das Ergebnis `nein`. -/
theorem beispiel_leistung_trotz_verweigerung :
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen
      [⟨⟨2027, 4, 1⟩, .handlung .erfuellung⟩] ⟨2027, 4, 2⟩ = .offen ∧
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen
      [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 2⟩ = .nein := by
  decide +kernel

/-- **Verfeinerung an einem Beispiel:** Aus `entgeltlich := offen` entsteht mit `ja` die `ja`-Lage; das offene Ergebnis wird `ja`. -/
theorem beispiel_verfeinerung :
    ({ beispiel with entgeltlich := .offen } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .ja ∧
    ({ beispiel with entgeltlich := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .nein := by
  decide +kernel

/-- **Nachfrist trotz Verweigerung (RS0018371 T1):** Wird nach der Weigerung eine Nachfrist bis zum 20. April gesetzt, entscheidet das Modell
    am 20. April nicht (`offen`); am Tag danach ohne Leistung sind die Voraussetzungen `ja`. -/
theorem beispiel_nachfrist_trotz_verweigerung :
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 20⟩ = .offen ∧
    ({ beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .ja := by
  decide +kernel

/-- **Vertragstreue des Gläubigers (RS0016326):** Steht fest, dass der Gläubiger selbst nicht zum Vertrag steht, sind die Voraussetzungen auch
    bei Verweigerung und nach fruchtloser Nachfrist `nein`; ist es offen, `offen`. -/
theorem beispiel_vertragstreue :
    ({ beispiel with erfuellungVerweigert := .ja, glaeubigerVertragstreu := .nein } : Lage).ruecktrittsvoraussetzungen
      [] ⟨2027, 3, 10⟩ = .nein ∧
    ({ beispiel with glaeubigerVertragstreu := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .nein ∧
    ({ beispiel with glaeubigerVertragstreu := .offen } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen := by
  decide +kernel

/-! ### Zu kurze Frist, Erklärung ohne Frist, Grenzen -/

/-- **Satz (RS0018439 Beisatz T3):** Ist die gesetzte Frist zu kurz und wirkungslos, gibt der Weg mit Nachfrist `nein`. -/
theorem wirkungslose_nachfrist_nein (l : Lage) (evs : List (Ereignis Handlung)) (s : Datum)
    (ha : l.nachfristAngemessen = .nein) (hw : l.nachfristWirkungslos = .ja) : l.mitNachfrist evs s = .nein := by
  have ht : l.nachfristTraegt = .nein := by
    unfold Lage.nachfristTraegt
    rw [ha, hw]
    rfl
  have h : l.nachfristFruchtlos evs s = .nein := by
    unfold Lage.nachfristFruchtlos
    rw [ht]
    induction nachfristen evs s with
    | nil => rfl
    | cons n ns ih =>
      rw [List.map_cons]
      show Wertung.oder _ (oderListe (ns.map _)) = .nein
      rw [ih]
      cases l.nachfristNachLeistungszeit n.1 <;> cases Wertung.nicht ((l.nachholung n.1 n.2).zustand evs s) <;> rfl
  unfold Lage.mitNachfrist
  rw [h]
  cases Wertung.nicht (l.leistung.zustand evs s) <;> cases l.androhung <;> rfl

/-- **Zu kurze Nachfrist (RS0018439), beidseitig:** Die Frist vom 6. bis 20. April wird als zu kurz bewertet. Während sie läuft und nach ihrem Ablauf,
    auch ein Jahr später, ist das Ergebnis `offen`; wer in der Frist leistet, gibt `nein`; verspätet geleistet bleibt `offen`. Ist sie nach Beisatz T3
    wirkungslos, `nein`; ist auch das offen, `offen`. -/
theorem beispiel_zu_kurze_nachfrist :
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 20⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2028, 4, 21⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    ({ beispiel with nachfristAngemessen := .nein } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis] ⟨2027, 4, 21⟩ = .nein ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .offen } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis] ⟨2027, 4, 21⟩ = .offen := by
  decide +kernel

/-- **Rücktritt ohne Nachfrist erklärt (RS0018395):** Erklärt am 6. April: am 1. Oktober `offen`; ohne Erklärung `nein`; bei Leistung am 31. März
    `nein`. Erklärt am 10. März (vor Ende der Leistungszeit): am 31. März (letzter Tag) `nein`, am 1. April `offen`. Gehört die Erklärung zu einer
    wirkungslosen Nachfrist (selber Tag), bleibt es `nein`; eine eigene Erklärung nach ihrem Ende gibt `offen`, nach einer angemessenen, in der
    geleistet wurde, `nein`. Grenztage: Die Erklärung zählt schon am Tag, an dem sie abgegeben wird; eine Erklärung am letzten Tag der Nachfrist gehört
    noch zu dieser. -/
theorem beispiel_ruecktritt_erklaert :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen [] ⟨2027, 10, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩, ⟨⟨2027, 4, 6⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 10⟩, .zurueckgetreten⟩] ⟨2027, 3, 31⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 3, 10⟩, .zurueckgetreten⟩] ⟨2027, 4, 1⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 6⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .nein ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .offen ∧
    beispiel.ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩, ⟨⟨2027, 4, 21⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .zurueckgetreten⟩] ⟨2027, 4, 6⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .zurueckgetreten⟩] ⟨2027, 4, 21⟩ = .offen ∧
    ({ beispiel with nachfristAngemessen := .nein, nachfristWirkungslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .zurueckgetreten⟩] ⟨2027, 10, 1⟩ = .nein := by
  decide +kernel

/-- **Ende vor der Setzung ist keine Nachfrist:** Eine am 6. April gesetzte Frist mit Ende am 5. April gibt `nein` wie ohne Nachfrist; endet sie am Tag
    der Setzung, ist sie eine (am Tag danach `ja`, mit den Annahmen des Beispiels). -/
theorem beispiel_nachfrist_ende_vor_setzung :
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 5⟩⟩] ⟨2027, 4, 21⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 6⟩⟩] ⟨2027, 4, 7⟩ = .ja := by
  decide +kernel

/-- **Aussichtslose Nachholung, Grenzen:** Ist schon etwas erbracht oder läuft eine Nachfrist, ist das Ergebnis `offen`, nicht `ja`. -/
theorem beispiel_aussichtslos_offen :
    ({ beispiel with nachholungAussichtslos := .ja } : Lage).ruecktrittsvoraussetzungen
      [⟨⟨2027, 4, 1⟩, .handlung .erfuellung⟩] ⟨2027, 4, 2⟩ = .offen ∧
    ({ beispiel with nachholungAussichtslos := .ja } : Lage).ruecktrittsvoraussetzungen [nachfristEreignis] ⟨2027, 4, 20⟩ = .offen := by
  decide +kernel

/-! ### Das Diagramm des Ablaufs -/

/-- Die Phase des Ablaufs zum Stichtag, für das Diagramm: Leistung offen, rechtzeitig erfüllt, Nachfrist noch nicht gesetzt, Nachfrist läuft,
    in der Nachfrist nachgeholt, Nachfrist fruchtlos abgelaufen. -/
inductive Phase where
  /-- Die Leistung ist noch nicht verletzt und nicht erfüllt. -/
  | leistungOffen
  /-- Zur gehörigen Zeit erfüllt. -/
  | rechtzeitigErfuellt
  /-- Nicht zur gehörigen Zeit erfüllt, keine Nachfrist gesetzt. -/
  | nachfristFehlt
  /-- Nachfrist gesetzt, Nachholung weder erfüllt noch verletzt: die Nachfrist läuft noch, oder sie ist abgelaufen und der Hinderungsgrund ist `offen`. -/
  | nachfristLaeuft
  /-- In der Nachfrist nachgeholt. -/
  | nachgeholt
  /-- Nachfrist fruchtlos abgelaufen. -/
  | nachfristFruchtlos
  deriving DecidableEq, Repr

/-- Die Phase zum Stichtag für die Nachfrist, die am Tag `g` bis `bis` gesetzt wurde. -/
def phase (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Phase :=
  match l.leistung.zustand evs s with
  | .ja => .rechtzeitigErfuellt
  | .offen => .leistungOffen
  | .nein =>
    if Datum.le g s && Datum.le g bis then
      match (l.nachholung g bis).zustand evs s with
      | .ja => .nachgeholt
      | .offen => .nachfristLaeuft
      | .nein => .nachfristFruchtlos
    else .nachfristFehlt

/-- Die Kennung des Knotens zu einer Phase. -/
def Phase.knotenId : Phase → String
  | .leistungOffen => "leistungOffen"
  | .rechtzeitigErfuellt => "rechtzeitig"
  | .nachfristFehlt => "nachfristFehlt"
  | .nachfristLaeuft => "nachfristLaeuft"
  | .nachgeholt => "nachgeholt"
  | .nachfristFruchtlos => "fruchtlos"

/-- Die Adresse einer Deklaration dieses Moduls in der API-Dokumentation (Link der Knoten des Diagramms, `Grundlagen/DiagrammLinks.lean`). -/
def ziel (decl : Lean.Name) : String :=
  Grundlagen.DiagrammLinks.docs `AustrianLawLean.ABGB.Verzug decl

/-- Das Diagramm des Ablaufs nach § 918 Abs 1 ABGB mit der Nachfrist `g` bis `bis` und dem Zustand zum Stichtag als markiertem Knoten.
    Knoten: Leistung offen; rechtzeitig erfüllt (Ende: erfüllt); nicht zur gehörigen Zeit erfüllt, keine Nachfrist; Nachfrist läuft; in der Nachfrist
    nachgeholt (Ende: erfüllt); Nachfrist fruchtlos (Ende: verletzt, der Zeitpunkt, ab dem die Rücktrittsvoraussetzungen des Modells gelten, wenn die Wertungen `ja` sind).
    Kanten: Handlungen, Fristabläufe (gestrichelt) und das Ereignis der Nachfristsetzung.
    Das Diagramm zeigt nur den Weg des Wortlauts mit Nachfrist: nicht die Wege ohne Nachfrist (`Lage.ohneNachfrist`, `Lage.erklaertOhneNachfrist`); es
    rechnet die Vertragstreue und die übrigen Wertungen nicht, der letzte Knoten nennt sie nur. -/
def ablaufDiagramm (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Diagramm :=
  let p := phase l g bis evs s
  { titel := "§ 918 Abs 1 ABGB: Erfüllung, Nachfrist, Rücktritt"
    knoten :=
      [ { id := "leistungOffen", art := .anfang, aktuell := p == .leistungOffen,
          beschriftung := s!"Leistung offen\nFrist bis {Pflicht.datumText l.leistung.ende}",
          url := ziel ``Lage, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "rechtzeitig", art := .erfuellt, aktuell := p == .rechtzeitigErfuellt,
          beschriftung := "zur gehörigen Zeit erfüllt\n(Abs 1 nicht anwendbar)",
          url := ziel ``kein_ruecktritt_bei_rechtzeitiger_leistung, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachfristFehlt", art := .zwischen, aktuell := p == .nachfristFehlt,
          beschriftung := "nicht zur gehörigen Zeit erfüllt\n(Abs 1), keine Nachfrist\n(Rücktritt ohne Frist erklärt: offen)",
          url := ziel ``phase, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachfristLaeuft", art := .zwischen, aktuell := p == .nachfristLaeuft,
          beschriftung := s!"Nachfrist läuft\nvom {Pflicht.datumText g} bis {Pflicht.datumText bis}",
          url := ziel ``Lage.nachholung, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "nachgeholt", art := .erfuellt, aktuell := p == .nachgeholt,
          beschriftung := "in der Nachfrist nachgeholt\n(kein Rücktritt)",
          url := ziel ``nachholung_in_nachfrist_vermeidet_ruecktritt, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" },
        { id := "fruchtlos", art := .verletzt, aktuell := p == .nachfristFruchtlos,
          beschriftung := "Nachfrist fruchtlos abgelaufen\nRücktritt, wenn entgeltlich,\nvertragstreu, angemessen, angedroht\nund nach der Leistungszeit gesetzt",
          url := ziel ``ruecktritt_nach_fruchtloser_nachfrist, ris := Grundlagen.DiagrammLinks.risUrl "NOR12018643" } ]
    kanten :=
      [ { von := "leistungOffen", nach := "rechtzeitig", beschriftung := s!"Erfüllung bis {Pflicht.datumText l.leistung.ende}" },
        { von := "leistungOffen", nach := "nachfristFehlt", frist := true,
          beschriftung := s!"Fristablauf {Pflicht.datumText l.leistung.ende}\nohne Erfüllung, kein Hinderungsgrund" },
        { von := "nachfristFehlt", nach := "nachfristLaeuft",
          beschriftung := s!"Nachfrist gesetzt und Rücktritt\nangedroht ({Pflicht.datumText g})" },
        { von := "nachfristLaeuft", nach := "nachgeholt", beschriftung := s!"Erfüllung bis {Pflicht.datumText bis}" },
        { von := "nachfristLaeuft", nach := "fruchtlos", frist := true,
          beschriftung := s!"Fristablauf {Pflicht.datumText bis}\nohne Erfüllung, kein Hinderungsgrund" } ] }

/-- **Satz (Aufbau und Markierung):** Das Diagramm hat sechs Knoten, fünf Kanten, ist wohlgeformt, und genau ein Knoten ist markiert: der zur Phase gehörende. -/
theorem ablauf_diagramm_aufbau (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung)) (s : Datum) :
    (ablaufDiagramm l g bis evs s).knoten.length = 6 ∧ (ablaufDiagramm l g bis evs s).kanten.length = 5 ∧
    (ablaufDiagramm l g bis evs s).Wohlgeformt ∧
    ((ablaufDiagramm l g bis evs s).knoten.filter (·.aktuell)).map (·.id) = [(phase l g bis evs s).knotenId] := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · unfold ablaufDiagramm Diagramm.Wohlgeformt
    simp
  · unfold ablaufDiagramm
    cases phase l g bis evs s <;> simp [Phase.knotenId]

/-- Das Ergebnis des Beispiels am 21. April 2027: Die Nachfrist ist fruchtlos abgelaufen, der letzte Knoten ist markiert. -/
def ablaufBeispiel : Diagramm :=
  ablaufDiagramm beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 21⟩

/-- **Das Diagramm zeigt den Zustand an Daten:** Am 21. April 2027 ist der Knoten `fruchtlos` markiert, am 10. April und schon am Tag der
    Nachfristsetzung (6. April) `nachfristLaeuft`, am 5. April noch `nachfristFehlt`, am 20. April mit Erfüllung `nachgeholt`; die
    Voraussetzungen sind im ersten Fall `ja`, im zweiten `offen`, im dritten `nein`. -/
theorem beispiel_phasen :
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 21⟩ = .nachfristFruchtlos ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 10⟩ = .nachfristLaeuft ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 6⟩ = .nachfristLaeuft ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 5⟩ = .nachfristFehlt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nachgeholt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 4, 1⟩ = .nachfristFehlt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [nachfristEreignis] ⟨2027, 3, 31⟩ = .leistungOffen ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 20⟩ [⟨⟨2027, 3, 31⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .rechtzeitigErfuellt ∧
    phase beispiel ⟨2027, 4, 6⟩ ⟨2027, 4, 5⟩ [⟨⟨2027, 4, 6⟩, .nachfristGesetzt ⟨2027, 4, 5⟩⟩] ⟨2027, 4, 21⟩ = .nachfristFehlt := by
  decide +kernel

/-- **Am Tag der Nachfristsetzung gilt die Nachfrist bereits:** Ist die Leistung am Tag der Nachfristsetzung nicht zur gehörigen Zeit
    erfüllt (`nein`), liefert `phase` an genau diesem Tag nicht mehr `Phase.nachfristFehlt`, sondern wertet bereits die Nachholung aus
    (Grenze `Datum.le`; das Ende `bis` liegt nicht vor dem Tag der Setzung). -/
theorem phase_am_tag_der_nachfristsetzung (l : Lage) (g bis : Datum) (evs : List (Ereignis Handlung))
    (hl : l.leistung.zustand evs g = .nein) (hb : Datum.le g bis = true) :
    phase l g bis evs g ≠ .nachfristFehlt := by
  have hle : Datum.le g g = true := by
    unfold Datum.le
    simp
  simp only [phase, hl, hle, hb, Bool.and_self, ↓reduceIte]
  cases (l.nachholung g bis).zustand evs g <;> simp

end AustrianLawLean.ABGB.Verzug
