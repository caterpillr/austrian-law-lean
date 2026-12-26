import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WRG.Wassergenossenschaft73

/-!
# Mitgliedschaft, Ausscheiden, Auflösung, Streit und Beiträge (§§ 80 bis 86 WRG)

Die Regeln gelten mit dem Parameter `Koerperschaft` auch für die gleich gebauten Bestimmungen des Wasserverbandes (§§ 87 Abs 5, 88c Abs 7, 88g, 93, 95a bis 95c, 96), die in `WRG.Wasserverband87` zitiert sind.

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 80 (`NOR12143786`), § 81 (`NOR40023259`), § 82 (`NOR12143787`), § 83 (`NOR12143788`), § 84 (`NOR12141127`), § 85 (`NOR12143789`), § 86 (`NOR12143790`).

Zitate:
* **§ 80 WRG:**
  * § 80 Abs 1 Satz 1: „Wer in die Genossenschaft einbezogene Liegenschaften oder Anlagen erwirbt, wird Mitglied der Genossenschaft und ist zu den aus diesem Verhältnis entspringenden Leistungen verpflichtet.“
  * § 80 Abs 1 Satz 2: „Die Verpflichtung ist eine Grundlast und hat bis zum Betrage dreijähriger Rückstände den Vorrang vor anderen dinglichen Lasten unmittelbar nach den von der Liegenschaft oder Anlage zu entrichtenden Steuern und sonstigen öffentlichen Abgaben.“
  * § 80 Abs 1 Satz 3: „Der Verpflichtung zur weiteren Beitragsleistung erlischt erst mit der ordnungsmäßigen Ausscheidung der belasteten Liegenschaft oder Anlage aus der Genossenschaft oder mit deren Auflösung.“
  * § 80 Abs 1 Satz 4: „Die ausgeschiedenen Liegenschaften und Anlagen haften für die vor ihrer Ausscheidung fällig gewordenen Beiträge.“
  * § 80 Abs 2 Satz 1: „Die Genossenschaft hat ein Verzeichnis ihrer Mitglieder zu führen und stets auf dem aktuellen Stand zu halten.“
  * § 80 Abs 2 Satz 2: „Sie hat der Wasserrechtsbehörde und der Wasserbuchbehörde jährlich den Mitgliederstand unter Angabe der Mitglieder sowie Veränderungen mitzuteilen.“
* **§ 81 WRG:**
  * § 81 Abs 1: „Im Einvernehmen zwischen der Genossenschaft und den betreffenden Eigentümern (Berechtigten) können Liegenschaften oder Anlagen auch nachträglich einbezogen werden.“
  * § 81 Abs 2: „Die Genossenschaft ist verpflichtet, soweit der Zweck der Genossenschaft nicht geändert wird, benachbarte oder im Bereich des genossenschaftlichen Unternehmens befindliche Liegenschaften und Anlagen auf Antrag ihres Eigentümers oder Berechtigten nachträglich einzubeziehen, wenn ihnen hiedurch wesentliche Vorteile und den bisherigen Mitgliedern keine wesentlichen Nachteile erwachsen können.“
  * § 81 Abs 3: „Die Genossenschaft ist berechtigt, von den neu hinzukommenden Mitgliedern einen angemessenen Beitrag zu den bisherigen Aufwendungen sowie die vorherige Entrichtung der ihr durch den Anschluß etwa verursachten besonderen Kosten zu verlangen.“
* **§ 82 WRG:**
  * § 82 Abs 1 Satz 1: „Einzelne Liegenschaften oder Anlagen können im Einvernehmen zwischen ihren Eigentümern (Berechtigten) und der Genossenschaft wieder ausgeschieden werden.“
  * § 82 Abs 1 Satz 2: „Bei Zwangsgenossenschaften ist die vorherige Zustimmung der Behörde erforderlich.“
  * § 82 Abs 2: „Die Genossenschaft ist verpflichtet, einzelne Liegenschaften oder Anlagen auf Verlangen ihres Eigentümers (Berechtigten) auszuscheiden, wenn ihm nach Ablauf einer zur Erreichung des erhofften Erfolges genügenden Zeit aus der Teilnahme am genossenschaftlichen Unternehmen kein wesentlicher Vorteil erwachsen ist und der Genossenschaft durch das Ausscheiden kein überwiegender Nachteil entsteht.“
  * § 82 Abs 3: „Das betreffende Mitglied ist auf Verlangen der Genossenschaft verbunden, die etwa durch sein Ausscheiden entbehrlich werdenden und der Genossenschaft nunmehr nachteiligen besonderen Einrichtungen zu beseitigen oder sonst durch geeignete Maßnahmen den früheren Zustand nach Möglichkeit wiederherzustellen.“
  * § 82 Abs 4: „War die Mitgliedschaft des ausscheidenden Eigentümers erzwungen, so kann er von der Genossenschaft die Rückerstattung der geleisteten Beiträge und die Beseitigung der durch sein Ausscheiden entbehrlich gewordenen, auf seinem Grund errichteten Anlagen fordern, soweit sie der gewöhnlichen Nutzung seiner Liegenschaft oder Anlage nachteilig sind.“
  * § 82 Abs 5 Satz 1: „Auf Antrag der Genossenschaft kann die Wasserrechtsbehörde, soweit öffentliche Interessen nicht entgegenstehen, einzelne Liegenschaften oder Anlagen, aus deren weiterer Teilnahme der Genossenschaft wesentliche Nachteile erwachsen, ausscheiden.“
  * § 82 Abs 5 Satz 2: „Den ausscheidenden Mitgliedern stehen die im vorhergehenden Absatz bezeichneten Ansprüche gegen die Genossenschaft zu.“
  * § 82 Abs 6 Satz 1: „Ausgeschiedene Liegenschaften und Anlagen haften den Genossenschaftsgläubigern gegenüber für Forderungen, die von der Genossenschaft nicht hereingebracht werden können, nach Maßgabe des zuletzt innegehabten Anteils.“
  * § 82 Abs 6 Satz 2: „Dies gilt auch bei Förderungen des genossenschaftlichen Unternehmens aus öffentlichen Mitteln.“
  * § 82 Abs 6 Satz 3: „Die Haftung wird durch einen Eigentümerwechsel nicht berührt.“
* **§ 83 WRG:**
  * § 83 Abs 1 Satz 1: „Die Auflösung einer freiwilligen Genossenschaft oder einer Genossenschaft mit Beitrittszwang ist von der Wasserrechtsbehörde nach Sicherstellung der Verbindlichkeiten gegenüber Dritten auszusprechen, wenn“
  * § 83 Abs 1 lit a: „die Genossenschaftsversammlung mit der für Satzungsänderungen erforderlichen Mehrheit (§ 77 Abs. 5) die Auflösung beschließt oder“
  * § 83 Abs 1 lit b: „der Weiterbestand der Genossenschaft im Hinblick auf die gegebenen Verhältnisse keine besonderen Vorteile mehr erwarten läßt.“
  * § 83 Abs 2: „Die Auflösung einer Zwangsgenossenschaft ist von der Wasserrechtsbehörde unter der Voraussetzung des Abs. 1 lit. b zu verfügen.“
  * § 83 Abs 3: „Die Wasserrechtsbehörde hat die Interessen der Genossenschaftsgläubiger und die der Genossenschaft obliegenden wasserrechtlichen Verpflichtungen entsprechend wahrzunehmen und die erforderlichen Maßnahmen vorzuschreiben.“
  * § 83 Abs 4 Satz 1: „Für eine aufgelöste Genossenschaft, die im Zeitpunkt der Auflösung Vermögen besaß, hat die Wasserrechtsbehörde einen Liquidator zu bestellen, soweit nicht die Genossenschaft selbst für den Fall ihrer Auflösung entsprechende Vorsorge getroffen hat.“
  * § 83 Abs 4 Satz 2: „Der Liquidator hat das Genossenschaftsvermögen zu verwalten und zu verwerten.“
  * § 83 Abs 4 Satz 3: „Hiebei stehen ihm alle nach den Satzungen den Genossenschaftsorganen zukommenden Rechte zu.“
  * § 83 Abs 4 Satz 4: „Er ist an die Weisungen der Wasserrechtsbehörde gebunden.“
  * § 83 Abs 4 Satz 5: „Das Genossenschaftsvermögen ist, soweit dies möglich und erlaubt ist, dem satzungsgemäßen Genossenschaftszweck oder verwandten Zwecken zuzuführen, andernfalls anteilsmäßig auf die Genossenschaftsmitglieder aufzuteilen.“
  * § 83 Abs 4 Satz 6: „Die Kosten der Auflösung gehen zu Lasten des Genossenschaftsvermögens, reicht dieses nicht aus, anteilsmäßig zu Lasten der Genossenschaftsmitglieder.“
* **§ 84 WRG:**
  * § 84: „Rückständige Genossenschaftsbeiträge (§ 78) sind auf Ansuchen der Genossenschaft nach den Bestimmungen des Verwaltungsvollstreckungsgesetzes einzutreiben.“
* **§ 85 WRG:**
  * § 85 Abs 1 Satz 1: „Die Aufsicht über die Wassergenossenschaften obliegt der zuständigen Wasserrechtsbehörde, die auch über alle aus dem Genossenschaftsverhältnis und den wasserrechtlichen Verpflichtungen der Genossenschaft entspringenden Streitfälle zu entscheiden hat, die nicht im Sinne des § 77 Abs. 3 lit. i beigelegt werden.“
  * § 85 Abs 1 Satz 2: „Die Wasserrechtsbehörde ist in Wahrnehmung der Aufsicht berechtigt, die Tätigkeit der Genossenschaft zu überwachen, Einsicht in deren Unterlagen sowie entsprechende Auskünfte zu verlangen und an Versammlungen der Genossenschaftsmitglieder teilzunehmen.“
  * § 85 Abs 1 Satz 3: „Sie hat dabei die Einhaltung dieses Bundesgesetzes durch die Genossenschaft zu überwachen, die Zweckmäßigkeit der Tätigkeit der Genossenschaft sowie deren finanzielle Gebarung nur insoweit, als hiedurch öffentliche Interessen (§§ 50 Abs. 7 sowie 105) berührt werden.“
  * § 85 Abs 1 Satz 4: „Sie kann sich zur Aufsicht über die Genossenschaften geeigneter Personen oder Einrichtungen bedienen; § 120 findet sinngemäß Anwendung.“
  * § 85 Abs 2 Satz 1: „Eine Genossenschaft, die ihre Aufgaben, insbesondere die ordnungsgemäße Instandhaltung ihrer Anlagen vernachlässigt, kann verhalten werden, innerhalb angemessener Frist das Erforderliche zu veranlassen.“
  * § 85 Abs 2 Satz 2: „Kommt die Genossenschaft diesem Auftrage nicht nach, so kann die Wasserrechtsbehörde nach vorheriger Androhung das Erforderliche auf Gefahr und Kosten der säumigen Genossenschaft bewerkstelligen.“
  * § 85 Abs 3: „Unterläßt es die Genossenschaft, für die Aufbringung der zur Erfüllung ihrer Verbindlichkeiten gegen Dritte oder der zur Erfüllung ihres satzungsgemäßen Zweckes notwendigen Mittel rechtzeitig vorzusorgen, so kann die Leistung der erforderlichen Beiträge den Genossenschaftsmitgliedern unter sinngemäßer Anwendung des § 78 durch Bescheid aufgetragen werden.“
  * § 85 Abs 4: „Wenn und solange Maßnahmen nach den Abs. 2 und 3 nicht ausreichen, um die satzungsgemäße Tätigkeit der Genossenschaft zu gewährleisten, kann die Wasserrechtsbehörde durch Bescheid einen geeigneten Sachwalter bestellen und ihn mit einzelnen oder allen Befugnissen des Ausschusses und Obmannes oder des Geschäftsführers, in besonderen Fällen auch der Mitgliederversammlung, auf Kosten der Genossenschaft betrauen.“
  * § 85 Abs 5: „Wenn die Genossenschaft einem Dachverband angehört, zu dessen Aufgaben die Aufsicht über seine Mitglieder gehört, sind die behördlichen Aufgaben nach Abs. 1 bis 4 vom Dachverband wahrzunehmen.“
* **§ 86 WRG:**
  * § 86 Abs 1 Satz 1: „Eigentümer von Liegenschaften oder von Wasseranlagen, die einer Wassergenossenschaft nicht angehören, jedoch aus deren Einrichtungen einen wesentlichen Nutzen ziehen, sind auf Antrag der Genossenschaft durch Bescheid zu verhalten, einen angemessenen Kostenbeitrag zu leisten.“
  * § 86 Abs 1 Satz 2: „§ 78 Abs. 3 findet sinngemäß Anwendung.“
  * § 86 Abs 2: „Die zur Beitragsleistung verhaltenen Grundeigentümer und Wasserberechtigten sind auf ihr Verlangen in die Genossenschaft einzubeziehen (§ 81).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026.

* **§ 80 Abs 1, VwGH 2012/07/0045** (26. 6. 2012, `ECLI:AT:VWGH:2012:2012070045.X04`): »Aus § 80 Abs 1 WRG 1959 ergibt sich, dass der Übergang der Verpflichtungen aus der Mitgliedschaft zur Wassergenossenschaft automatisch mit dem Erwerb der Liegenschaft oder Anlage erfolgt.« Zu `erwerberWirdMitglied`.
* **§ 80 Abs 1, OGH RS0080118** (`ECLI:AT:OGH0002:1995:RS0080118`): »Der Übergang der genossenschaftlichen Recht und Pflichten erfolgt im Zeitpunkt des Übergangs des Eigentums, der sich nach den Bestimmungen des bürgerlichen Rechts richtet.« Zu `erwerberWirdMitglied`.
* **§ 81 Abs 1, VwGH Ra 2021/07/0073** (20. 10. 2022, `ECLI:AT:VWGH:2022:RA2021070073.L01`): seit der WRG-Novelle 1999 braucht die Einbeziehung keine Satzungsänderung, sondern einen Antrag und einen satzungsgemäßen Beschluss (Zusammenfassung). Der ältere Rechtssatz OGH RS0082199 (`ECLI:AT:OGH0002:1976:RS0082199`, Satzungsänderung nötig) ist durch die Novelle überholt.
* **§ 82 Abs 2, VwGH Ra 2019/07/0085** (23. 9. 2022, `ECLI:AT:VWGH:2022:RA2019070085.L01`): auch der spätere Wegfall des wesentlichen Vorteils zählt; ein mittelbarer Vorteil kann genügen (Zusammenfassung). Zur Wertung `wesentlicherVorteil`.
* **§ 82 Abs 5, VwGH Ra 2021/07/0073** (20. 10. 2022, `ECLI:AT:VWGH:2022:RA2021070073.L04`): es braucht Nachteile im Verhältnis der Genossenschaft als Ganzes zum Mitglied; der Vorteil anderer genügt nicht (Zusammenfassung).
* **§ 82 Abs 5, VwGH 2013/07/0040** (25. 7. 2013, `ECLI:AT:VWGH:2013:2013070040.X01`): »Bei einem Antrag der Wassergenossenschaft nach § 82 Abs 5 WRG 1959 kommt ein internes Schlichtungsverfahren nicht in Betracht.«
* **§ 83, VwGH Ro 2022/07/0004** (6. 6. 2024, `ECLI:AT:VWGH:2024:RO2022070004.J03`): Aufsicht nach § 85 von Amts wegen; die Mitglieder haben kein subjektives Recht auf Auflösung nach § 83 Abs 1 lit b (Zusammenfassung).
* **§ 84, OGH RS0000025** (`ECLI:AT:OGH0002:1960:RS0000025`): »Ein mit der Vollstreckbarkeitsbestätigung versehener Rückstandsausweis einer Wassergenossenschaft über rückständige Genossenschaftsbeiträge ist nach §3 Abs 2 VVG 1950 ein Exekutionstitel im Sinne des §1 EO. Die Wassergenossenschaft ist eine öffentlich rechtliche Körperschaft und zum unmittelbaren Einschreiten beim Exekutionsgericht nach §3 Abs 3 VVG 1950 berechtigt.«
* **§ 85 Abs 1, OGH RS0113582** (`ECLI:AT:OGH0002:2000:RS0113582`): »Unterlassungspflichten, die auf dem öffentlich-rechtlichen Statutarrecht einer Wassergenossenschaft beruhen, sind im Zivilprozess durchzusetzen. Es handelt sich dabei um keinen Streitfall aus dem Genossenschaftsverhältnis im Sinne des § 85 Abs 1 WRG.«
* **§ 85 Abs 1 und § 117, OGH RS0080116** (`ECLI:AT:OGH0002:1995:RS0080116`): »Auch bei den Streitfällen, bei denen § 85 Abs 1 WRG die ausschließliche Zuständigkeit der Wasserrechtsbehörde vorsieht, kommt, soweit es sich jedoch um Leistungspflichten aus dem Verbandsverhältnis handelt, nach der durch die WRG-Novelle 1988 BGBl 1988/693 geschaffenen Rechtsgrundlage die sukzessive Gerichtszuständigkeit zum Tragen.« Zur Rechtslage der WRG-Novelle 1988; nicht gerechnet.
* **§ 77 und § 85, OGH RS0080117** (`ECLI:AT:OGH0002:1995:RS0080117`): »"Rückstandsausweise" der Genossenschaft sind keine Bescheide, weil Wassergenossenschaften keine Behördenqualität zukommt, sondern nur eine Art "Kontoauszug". Zu deren Bekämpfung muß zuerst ein genossenschaftsinternes Schlichtungsverfahren durchgeführt werden, erst danach kann die mit Bescheid erkennende Wasserrechtsbehörde angerufen werden.« Zu `anrufung`.
* **§ 85 Abs 1, VwGH 2002/07/0098** (7. 7. 2005, `ECLI:AT:VWGH:2005:2002070098.X02`): »Als negatives Zuständigkeitsmerkmal statuiert § 85 Abs. 1 WRG 1959, dass der Streitfall nicht gütlich beigelegt werden konnte, wobei unerheblich ist, aus welchen Gründen eine gütliche Einigung nicht erzielt werden konnte. Auch wenn die Schlichtung nicht binnen einer zumutbaren Frist erreicht werden konnte, kann die Wasserrechtsbehörde angerufen werden.« Ebenso VwGH 2013/07/0253 (20. 2. 2014, `ECLI:AT:VWGH:2014:2013070253.X02`): »Auch wenn die Schlichtung nicht binnen einer zumutbaren Frist erreicht werden konnte, kann die Wasserrechtsbehörde angerufen werden«. Zu `anrufungGenossenschaft`.
* **§ 85 Abs 1, VwGH Ro 2024/07/0011** (16. 12. 2025, `ECLI:AT:VWGH:2025:RO2024070011.J02`): das Mitglied kann nach gescheiterter Schlichtung die Behörde über die Gültigkeit eines Genossenschaftsbeschlusses anrufen (Zusammenfassung).

* **§ 81 Abs 2, VfGH G11/00** (27. 6. 2000, `ECLI:AT:VFGH:2000:G11.2000`): »Die Worte "Liegenschaften und" in §81 Abs2 WRG 1959 idF BGBl. I 74/1997 werden als verfassungswidrig aufgehoben.« BGBl. I Nr. 109/2001 hat sie mit Wirkung vom 11. August 2001 wieder eingefügt und zugleich § 76 Abs 1 geändert. `anspruchAufAufnahme` rechnet die geltende Fassung, ohne Datum.

## Befunde

* **Befund in Alltagssprache (`wrg_hauskauf`):** Wer ein einbezogenes Grundstück kauft, wird Mitglied der Genossenschaft und zahlt ab dann; ob er für alte Rückstände persönlich haftet, sagt das Gesetz nicht.
* **Befund in Alltagssprache (`wrg_streit_erst_schlichtung`):** Sonstiger Streit aus der Mitgliedschaft geht zuerst zur Schlichtung, dann an die Wasserrechtsbehörde. Wahlbeschwerden und Ausscheidungsanträge der Körperschaft gehen gleich an die Behörde.
* **Befund in Alltagssprache (`wrg_austritt_bedingungen`):** Austreten gegen den Willen der Genossenschaft kann nur, wer trotz genügender Zeit keinen wesentlichen Vorteil hatte und ihr damit nicht überwiegend schadet.

## Annahmen

* Der Parameter `Koerperschaft` wählt zwischen den Bestimmungen der Genossenschaft und den gleich gebauten des Verbandes.
* Vor dem 1. Jänner 2000 (Fassung der §§ 80 und 82 bis 86; für § 81 Abs 2 erst ab 11. August 2001) wird bei Daten `offen` angegeben.
* Ob für Leistungsstreitigkeiten die sukzessive Zuständigkeit der Gerichte nach §§ 117 und 113 gilt, ist nicht gerechnet; `anrufungGenossenschaft` und `anrufungVerband` betreffen Streit aus dem Verhältnis zur Körperschaft.
* Die Fassung des § 81 Abs 2 gilt seit dem 11. August 2001, die des § 87 Abs 5 (wie der übrigen Bestimmungen) wird ab dem 1. Jänner 2000 gerechnet; davor `offen`.
* Unmögliche Eingaben (Anteil über den Gesamtanteilen) liefern keine Zahl (`none`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 83 Abs 2 und § 95a Abs 2 verweisen für Zwangsgenossenschaften nur auf die Voraussetzung des Wegfalls der Vorteile. Ob auch die Verbindlichkeiten vorher gesichert sein müssen, ist offen (`aufloesungAuszusprechen` antwortet dann `offen`).
* § 88g Abs 5 lässt die Behörde auf Antrag des Verbandes entscheiden; die Entscheidung VwGH 2013/07/0040 betrifft die Genossenschaft (§ 82 Abs 5).

## Nicht modelliert

* @nicht-modelliert p80/abs2/satz1: Pflicht zum Mitgliederverzeichnis ohne Rechnung
* @nicht-modelliert p80/abs2/satz2: jährliche Mitteilung an die Behörden
* @nicht-modelliert p81/abs3: Berechtigung zu einem angemessenen Beitrag (Höhe Wertung), ohne weitere Voraussetzung
* @nicht-modelliert p82/abs6/satz2: Förderungen aus öffentlichen Mitteln; keine eigene Rechnung
* @nicht-modelliert p83/abs3: Auftrag an die Behörde ohne Rechnung
* @nicht-modelliert p83/abs4/satz2: Aufgaben des Liquidators
* @nicht-modelliert p83/abs4/satz3: Befugnisse des Liquidators
* @nicht-modelliert p83/abs4/satz4: Weisungsbindung
* @nicht-modelliert p85/abs1/satz2: Aufsichtsbefugnisse der Behörde
* @nicht-modelliert p85/abs1/satz3: Umfang der Aufsicht über Zweckmäßigkeit (öffentliche Interessen), ohne Rechnung
* @nicht-modelliert p85/abs1/satz4: Einsatz von Personen oder Einrichtungen
* @nicht-modelliert p85/abs2/satz1: Ermessen beim Auftrag an die säumige Genossenschaft
* @nicht-modelliert p85/abs3: Ermessen beim Beitragsauftrag
* @nicht-modelliert p86/abs1/satz2: Verweis auf den Maßstab des § 78 Abs 3 (`masszahl`)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80 bis 86 WRG (und gleich gebaute Verbandsregeln): Erwerb bedeutet Mitgliedschaft, Grundlast, Aufnahme und Ausscheiden, Auflösung, Schlichtung vor Behörde | `wrg_hauskauf`, `wrg_streit_erst_schlichtung`, `wrg_austritt_bedingungen`

namespace AustrianLawLean.WRG.Mitgliedschaft80

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Wassergenossenschaft73

/-! ## Grundstück und Mitgliedschaft -/

/-- § 80 Abs 1 Satz 1 und § 93 Satz 1: Wird Mitglied, wer erwirbt? Bei der Genossenschaft genügt die Einbeziehung, beim Verband nur, wenn für die Mitgliedschaft Liegenschaften oder Anlagen maßgebend sind.
    @key p80/abs1/satz1
    @key p93/t1/satz1 -/
def erwerberWirdMitglied (k : Koerperschaft) (einbezogen mitgliedschaftNachLiegenschaft : Bool) : Bool :=
  einbezogen && (match k with | .genossenschaft => true | .verband => mitgliedschaftNachLiegenschaft)

/-- § 80 Abs 1 Satz 2 und § 93 Satz 2: Wie viel der Rückstände hat den Vorrang vor anderen dinglichen Lasten? Höchstens der Betrag dreijähriger Rückstände.
    @key p80/abs1/satz2
    @key p93/t1/satz2 -/
def bevorrechteterBetrag (rueckstand betragDreijaehrigerRueckstaende : Nat) : Nat := min rueckstand betragDreijaehrigerRueckstaende

/-- § 80 Abs 1 Satz 3 und § 93 Satz 3: Läuft die Beitragspflicht weiter? Erst Ausscheiden oder Auflösung beendet sie.
    @key p80/abs1/satz3
    @key p93/t1/satz3 -/
def beitragspflichtLaeuft (ordnungsmaessigAusgeschieden koerperschaftAufgeloest : Bool) : Bool := !ordnungsmaessigAusgeschieden && !koerperschaftAufgeloest

/-- § 80 Abs 1 Satz 4 und § 93 Satz 4: Haftet das Ausgeschiedene für diesen Beitrag? Für vor der Ausscheidung fällig gewordene.
    @key p80/abs1/satz4
    @key p93/t1/satz4 -/
def haftetFuerAltenBeitrag (faellig ausscheidung : Datum) : Bool := Datum.lt faellig ausscheidung

/-- Schuldet der Erwerber diesen Beitrag persönlich? Nur, wenn er Mitglied wird (§§ 80, 93 Satz 1) und die Beitragspflicht bei Fälligkeit lief (Satz 3); ab dem Erwerb ja. Für davor fällige Beiträge sagt das Gesetz nur,
    dass die Verpflichtung eine Grundlast ist (`offen`).
    @key p80/abs1/satz1 -/
def erwerberSchuldetPersoenlich (k : Koerperschaft) (einbezogen mitgliedschaftNachLiegenschaft ausgeschiedenVorFaelligkeit aufgeloestVorFaelligkeit : Bool) (faellig erwerb : Datum) : Wertung :=
  if erwerberWirdMitglied k einbezogen mitgliedschaftNachLiegenschaft && beitragspflichtLaeuft ausgeschiedenVorFaelligkeit aufgeloestVorFaelligkeit then
    if Datum.lt faellig fassung2000 then .offen else if Datum.lt faellig erwerb then .offen else .ja
  else .nein

/-! ## Aufnahme (§§ 81, 87 Abs 5) -/

/-- § 81 Abs 1: Kann eine Genossenschaft nachträglich einbeziehen? Im Einvernehmen beider Seiten.
    @key p81/abs1 -/
def einvernehmlichEinbeziehen (genossenschaftEinverstanden betroffenerEinverstanden : Bool) : Bool := genossenschaftEinverstanden && betroffenerEinverstanden

/-- § 87 Abs 4: Kann ein Verband nachträglich einbeziehen? Nur nach Maßgabe der Satzung, im Einvernehmen und bei einem Rechtsträger nach Abs 2 und 3.
    @key p87/abs4 -/
def einbeziehungVerband (verbandEinverstanden betroffenerEinverstanden : Bool) (rechtstraegerNachAbs2oder3 satzungLaesstZu : Wertung) : Wertung :=
  (Wertung.ofBool (verbandEinverstanden && betroffenerEinverstanden)).und (rechtstraegerNachAbs2oder3.und satzungLaesstZu)

/-- § 81 Abs 2 gilt in dieser Fassung seit dem 11. August 2001 (BGBl. I Nr. 109/2001). -/
def fassung81 : Datum := ⟨2001, 8, 11⟩

/-- § 81 Abs 2 und § 87 Abs 5: Muss die Körperschaft aufnehmen? Bei der Genossenschaft braucht es einen Antrag; beide verlangen Nähe zum Unternehmen, unveränderten Zweck, wesentliche Vorteile für den Neuen
    und keine wesentlichen Nachteile für die bisherigen Mitglieder. Vor der gelesenen Fassung (Genossenschaft: 11. August 2001, Verband: 1. Jänner 2000) `offen`.
    @key p81/abs2
    @key p87/abs5 -/
def anspruchAufAufnahme (datum : Datum) (k : Koerperschaft) (antrag zweckUnveraendert benachbartOderImBereich : Bool) (wesentlicheVorteile wesentlicheNachteileBisheriger : Wertung) : Wertung :=
  if Datum.lt datum (match k with | .genossenschaft => fassung81 | .verband => fassung2000) then .offen
  else (Wertung.ofBool ((match k with | .genossenschaft => antrag | .verband => true) && zweckUnveraendert && benachbartOderImBereich)).und
    (wesentlicheVorteile.und wesentlicheNachteileBisheriger.nicht)

/-! ## Ausscheiden (§§ 82, 88g) -/

/-- § 82 Abs 1 und § 88g Abs 1: Geht das einvernehmliche Ausscheiden? Bei Zwangsgenossenschaften und -verbänden braucht es vorher die Zustimmung der Behörde.
    @key p82/abs1/satz1
    @key p82/abs1/satz2
    @key p88g/abs1/satz1
    @key p88g/abs1/satz2 -/
def einvernehmlichesAusscheiden (einvernehmen zwangsweiseGebildet behoerdeZugestimmt : Bool) : Bool := einvernehmen && (!zwangsweiseGebildet || behoerdeZugestimmt)

/-- § 82 Abs 2 und § 88g Abs 2: Muss die Körperschaft auf Verlangen ausscheiden? Nach genügender Zeit kein wesentlicher Vorteil und kein überwiegender Nachteil für die Körperschaft.
    @key p82/abs2
    @key p88g/abs2 -/
def anspruchAufAusscheiden (verlangt : Bool) (genuegendeZeit wesentlicherVorteil ueberwiegenderNachteil : Wertung) : Wertung :=
  (Wertung.ofBool verlangt).und (genuegendeZeit.und (wesentlicherVorteil.nicht.und ueberwiegenderNachteil.nicht))

/-- § 82 Abs 3 und § 88g Abs 3: Muss der Ausscheidende entbehrlich und nachteilig gewordene Einrichtungen beseitigen oder sonst den Zustand wiederherstellen?
    @key p82/abs3
    @key p88g/abs3 -/
def beseitigungspflicht (verlangtVonKoerperschaft entbehrlichUndNachteilig : Bool) : Bool := verlangtVonKoerperschaft && entbehrlichUndNachteilig

/-- § 88g Abs 3 letzter Halbsatz: Sind nach dieser Bestimmung (nur für den Verband) auch die Kosten des notwendigen Umbaus zu ersetzen? § 82 (Genossenschaft) sagt dazu nichts.
    @key p88g/abs3 -/
def umbaukostenNach88g (verlangtVomVerband umbauNotwendigDurchAusscheiden : Bool) : Bool := verlangtVomVerband && umbauNotwendigDurchAusscheiden

/-- § 82 Abs 4 und Abs 5 Satz 2 sowie § 88g Abs 4 und Abs 5 Satz 2: Kann die Rückerstattung der Beiträge verlangt werden? Wenn die Mitgliedschaft erzwungen war oder auf Antrag der Körperschaft ausgeschieden wird.
    @key p82/abs4
    @key p82/abs5/satz2
    @key p88g/abs4
    @key p88g/abs5/satz2 -/
def rueckerstattung (mitgliedschaftErzwungen ausgeschiedenAufAntragDerKoerperschaft : Bool) : Bool :=
  mitgliedschaftErzwungen || ausgeschiedenAufAntragDerKoerperschaft

/-- § 82 Abs 4 und § 88g Abs 4: Kann auch die Beseitigung der Anlagen verlangt werden? Nur der durch das Ausscheiden entbehrlich gewordenen, auf seinem Grund (Verband: in seinem Bereich) errichteten; bei der Genossenschaft
    außerdem nur, soweit sie die gewöhnliche Nutzung beeinträchtigen.
    @key p82/abs4
    @key p88g/abs4 -/
def beseitigungFordern (k : Koerperschaft) (anspruchBesteht entbehrlichGeworden imBereichDesAusscheidenden anlagenNachteilig : Bool) : Bool :=
  anspruchBesteht && entbehrlichGeworden && imBereichDesAusscheidenden && (match k with | .genossenschaft => anlagenNachteilig | .verband => true)

/-- § 82 Abs 5 Satz 1 und § 88g Abs 5 Satz 1: Darf die Behörde auf Antrag der Körperschaft ein Mitglied ausscheiden (Ermessen)?
    @key p82/abs5/satz1
    @key p88g/abs5/satz1 -/
def ausscheidenDurchBehoerde (antragDerKoerperschaft : Bool) (wesentlicheNachteile oeffentlicheInteressenEntgegen : Wertung) : Wertung :=
  (Wertung.ofBool antragDerKoerperschaft).und (wesentlicheNachteile.und oeffentlicheInteressenEntgegen.nicht)

/-- § 82 Abs 6 Satz 1 und § 88g Abs 6 Satz 1: Wie viel haftet das Ausgeschiedene? Für nicht hereinbringbare Forderungen nach Maßgabe des zuletzt innegehabten Anteils. `none`, wenn der Anteil über den
    Gesamtanteilen liegt oder diese 0 sind.
    @key p82/abs6/satz1
    @key p88g/abs6/satz1 -/
def haftungNachAusscheiden (uneinbringlich : Bool) (forderung anteil gesamtanteile : Nat) : Option Nat :=
  if decide (gesamtanteile < anteil) || gesamtanteile == 0 then none
  else some (if uneinbringlich then forderung * anteil / gesamtanteile else 0)

/-- § 82 Abs 6 Satz 3 (nur Genossenschaft): Wechselt danach der Eigentümer, haftet die Liegenschaft gleich weiter.
    @key p82/abs6/satz3 -/
def haftungNachEigentuemerwechsel (uneinbringlich : Bool) (forderung anteil gesamtanteile : Nat) : Option Nat := haftungNachAusscheiden uneinbringlich forderung anteil gesamtanteile

/-! ## Auflösung (§§ 83, 95a) -/

/-- § 83 Abs 1 und 2 und § 95a Abs 1 und 2: Ist die Auflösung auszusprechen? Zwangsweise gebildete nur, wenn der Weiterbestand keine besonderen Vorteile mehr erwarten lässt; sonst auch auf Beschluss. Die
    Sicherstellung der Verbindlichkeiten gegenüber Dritten verlangt das Gesetz ausdrücklich nur für die nicht zwangsweise gebildeten; bei Zwang ohne sie ist die Antwort `offen`.
    @key p83/abs1/satz1
    @key p83/abs1/lita
    @key p83/abs1/litb
    @key p83/abs2
    @key p95a/abs1
    @key p95a/abs2 -/
def aufloesungAuszusprechen (b : Bildung) (beschlussMitSatzungsmehrheit verbindlichkeitenGesichert : Bool) (keineBesonderenVorteileMehr : Wertung) : Wertung :=
  match b with
  | .zwang => if verbindlichkeitenGesichert then keineBesonderenVorteileMehr else keineBesonderenVorteileMehr.und .offen
  | _ => (Wertung.ofBool verbindlichkeitenGesichert).und ((Wertung.ofBool beschlussMitSatzungsmehrheit).oder keineBesonderenVorteileMehr)

/-- § 83 Abs 4 Satz 1 und § 95a Abs 4 Satz 1: Muss die Behörde einen Liquidator bestellen?
    @key p83/abs4/satz1
    @key p95a/abs4/satz1 -/
def liquidatorZuBestellen (vermoegenBeiAufloesung eigeneVorsorge : Bool) : Bool := vermoegenBeiAufloesung && !eigeneVorsorge

/-- Wohin das Vermögen geht. -/
inductive Vermoegensziel where
  | zweck
  | mitglieder
  deriving DecidableEq, Repr

/-- § 83 Abs 4 Satz 5 und § 95a Abs 4 Satz 5: Zuerst dem Zweck oder verwandten Zwecken, sonst anteilsmäßig auf die Mitglieder.
    @key p83/abs4/satz5
    @key p95a/abs4/satz5 -/
def vermoegensziel (zweckverwendungMoeglichUndErlaubt : Bool) : Vermoegensziel := if zweckverwendungMoeglichUndErlaubt then .zweck else .mitglieder

/-- § 83 Abs 4 Satz 6 und § 95a Abs 4 Satz 6: Teil der Auflösungskosten, den die Mitglieder tragen (der Rest geht zu Lasten des Vermögens).
    @key p83/abs4/satz6
    @key p95a/abs4/satz6 -/
def aufloesungskostenDerMitglieder (kosten vermoegen : Nat) : Nat := kosten - vermoegen

/-! ## Beiträge und Aufsicht (§§ 84, 85, 86, 95b, 95c) -/

/-- § 84 und § 95b: Sind rückständige Beiträge auf Ansuchen nach dem VVG einzutreiben?
    @key p84/t1
    @key p95b/t1 -/
def eintreibungNachVvg (rueckstand ansuchenDerKoerperschaft : Bool) : Bool := rueckstand && ansuchenDerKoerperschaft

/-- § 85 Abs 2 Satz 2: Darf die Behörde auf Kosten der säumigen Genossenschaft handeln? Nur nach unbefolgtem Auftrag und vorheriger Androhung.
    @key p85/abs2/satz2 -/
def ersatzvornahme (auftragUnbefolgt angedroht : Bool) : Bool := auftragUnbefolgt && angedroht

/-- Stand der Schlichtung. -/
inductive Schlichtung where
  | nichtVersucht
  /-- Läuft oder ruht. -/
  | anhaengig
  | gescheitert
  | beigelegt
  deriving DecidableEq, Repr

/-- Worum gestritten wird. -/
inductive Streitgegenstand where
  /-- Beschwerde gegen Wahlvorgang oder Wahlrecht (§§ 79 Abs 6, 88f Abs 4): bei der Behörde einzubringen. -/
  | wahlbeschwerde
  /-- Antrag der Körperschaft, ein Mitglied auszuscheiden (§§ 82 Abs 5, 88g Abs 5): Sache der Behörde. -/
  | ausscheidungsantragDerKoerperschaft
  /-- Jeder andere Streit aus dem Verhältnis zur Körperschaft. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wer angerufen werden kann. -/
inductive Anrufung where
  | schlichtungsstelle
  | behoerde
  | nichtNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 85 Abs 1 Satz 1 mit §§ 79 Abs 6, 82 Abs 5: Wer entscheidet Streit in der Genossenschaft? Wahlbeschwerden und Ausscheidungsanträge die Behörde; sonst erst die Schlichtung, die Behörde, wenn sie nicht beilegt oder nicht in
    zumutbarer Frist erreicht werden kann (VwGH 2002/07/0098). Vor dem 1. Jänner 2000 `offen`.
    @key p85/abs1/satz1 -/
def anrufungGenossenschaft (heute : Datum) (g : Streitgegenstand) (s : Schlichtung) (zumutbareFristVerstrichen : Wertung) : Anrufung :=
  if Datum.lt heute fassung2000 then .offen
  else match g with
    | .wahlbeschwerde => .behoerde
    | .ausscheidungsantragDerKoerperschaft => .behoerde
    | .sonstiger => match s with
      | .nichtVersucht => .schlichtungsstelle
      | .gescheitert => .behoerde
      | .beigelegt => .nichtNoetig
      | .anhaengig => match zumutbareFristVerstrichen with
        | .ja => .behoerde
        | .nein => .schlichtungsstelle
        | .offen => .offen

/-- § 96 Abs 1 Satz 2 und § 88c Abs 7 mit §§ 88f Abs 4, 88g Abs 5: Wer entscheidet Streit im Verband? Wie bei der Genossenschaft, aber bei hängender Schlichtung zählt die Frist von sechs Monaten ab `anhaengigSeit`, auch bei
    Untätigkeit. Vor dem 1. Jänner 2000 `offen`, ebenso wenn `anhaengigSeit` nach `heute` liegt.
    @key p88c/abs7/satz1
    @key p88c/abs7/satz2
    @key p96/abs1/satz2 -/
def anrufungVerband (heute : Datum) (g : Streitgegenstand) (s : Schlichtung) (anhaengigSeit : Datum) : Anrufung :=
  if Datum.lt heute fassung2000 then .offen
  else match g with
    | .wahlbeschwerde => .behoerde
    | .ausscheidungsantragDerKoerperschaft => .behoerde
    | .sonstiger => match s with
      | .nichtVersucht => .schlichtungsstelle
      | .gescheitert => .behoerde
      | .beigelegt => .nichtNoetig
      | .anhaengig => if Datum.lt heute anhaengigSeit then .offen
          else if Datum.lt (Datum.plusMonate anhaengigSeit 6) heute then .behoerde else .schlichtungsstelle

/-- § 85 Abs 4 und § 96 Abs 4 Satz 1: Sachwalter: bei der Genossenschaft kann ihn die Behörde bestellen, beim Verband muss sie. `reichtNicht`: die anderen Maßnahmen reichen nicht aus. -/
inductive Sachwalterfolge where
  | muss
  | darf
  | nein
  | offen
  deriving DecidableEq, Repr

/-- @key p85/abs4
    @key p96/abs4/satz1 -/
def sachwalter (k : Koerperschaft) (reichtNicht : Wertung) : Sachwalterfolge :=
  match reichtNicht with
  | .ja => (match k with | .genossenschaft => .darf | .verband => .muss)
  | .nein => .nein
  | .offen => .offen

/-- Wer die Aufsicht führt. -/
inductive Aufseher where
  | behoerde
  | dachverband
  deriving DecidableEq, Repr

/-- § 85 Abs 5 und § 90 Abs 3 Satz 1: Gehört die Genossenschaft einem Dachverband mit Aufsichtsaufgabe an, übt dieser die Aufgaben nach § 85 Abs 1 bis 4 aus.
    @key p85/abs5
    @key p90/abs3/satz1 -/
def aufsicht (imDachverbandMitAufsicht : Bool) : Aufseher := if imDachverbandMitAufsicht then .dachverband else .behoerde

/-- § 86 Abs 1 und § 95c Satz 1: Muss ein Nichtmitglied einen Kostenbeitrag leisten? Nur Eigentümer von Liegenschaften oder Wasseranlagen, die aus den Einrichtungen wesentlichen Nutzen ziehen, auf Antrag der Körperschaft.
    @key p86/abs1/satz1
    @key p95c/t1/satz1 -/
def beitragNichtmitglied (eigentuemerVonLiegenschaftOderWasseranlage mitglied antragDerKoerperschaft : Bool) (wesentlicherNutzen : Wertung) : Wertung :=
  (Wertung.ofBool (eigentuemerVonLiegenschaftOderWasseranlage && !mitglied && antragDerKoerperschaft)).und wesentlicherNutzen

/-- § 86 Abs 2: Wer verhalten wird, ist auf sein Verlangen in die Genossenschaft einzubeziehen.
    @key p86/abs2 -/
def einbeziehungDesBeitragenden (zuBeitragVerhalten verlangtAufnahme : Bool) : Bool := zuBeitragVerhalten && verlangtAufnahme

/-! ## Sätze -/

/-- Wer ein einbezogenes Grundstück erwirbt, wird Mitglied; beim Verband nur, wenn die Mitgliedschaft an Grundstücken hängt. Für davor fällige Beiträge bleibt die persönliche Schuld offen. -/
theorem wrg_hauskauf :
    erwerberWirdMitglied .genossenschaft true false = true ∧ erwerberWirdMitglied .genossenschaft false true = false ∧
    erwerberWirdMitglied .verband true true = true ∧ erwerberWirdMitglied .verband true false = false ∧
    erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨1999, 1, 1⟩ ⟨1998, 1, 1⟩ = .offen ∧
    erwerberSchuldetPersoenlich .genossenschaft false false false false ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧ erwerberSchuldetPersoenlich .verband true false false false ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    erwerberSchuldetPersoenlich .verband true true false false ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ erwerberSchuldetPersoenlich .genossenschaft true false true false ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    erwerberSchuldetPersoenlich .genossenschaft true false false true ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    bevorrechteterBetrag 500 300 = 300 ∧ bevorrechteterBetrag 200 300 = 200 ∧
    beitragspflichtLaeuft false false = true ∧ beitragspflichtLaeuft true false = false ∧ beitragspflichtLaeuft false true = false ∧
    haftetFuerAltenBeitrag ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ haftetFuerAltenBeitrag ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-- Aufnahme: bei der Genossenschaft nur auf Antrag, beim Verband ohne; Vorteil für den Neuen und kein wesentlicher Nachteil der anderen. -/
theorem wrg_aufnahme_faelle :
    let t : Datum := ⟨2026, 1, 1⟩
    anspruchAufAufnahme t .genossenschaft true true true .ja .nein = .ja ∧ anspruchAufAufnahme t .genossenschaft false true true .ja .nein = .nein ∧
    anspruchAufAufnahme t .verband false true true .ja .nein = .ja ∧ anspruchAufAufnahme t .genossenschaft true false true .ja .nein = .nein ∧
    anspruchAufAufnahme t .genossenschaft true true false .ja .nein = .nein ∧ anspruchAufAufnahme t .genossenschaft true true true .nein .nein = .nein ∧
    anspruchAufAufnahme t .genossenschaft true true true .ja .ja = .nein ∧
    anspruchAufAufnahme ⟨2001, 8, 10⟩ .genossenschaft true true true .ja .nein = .offen ∧ anspruchAufAufnahme ⟨2001, 8, 11⟩ .genossenschaft true true true .ja .nein = .ja ∧
    anspruchAufAufnahme ⟨1999, 12, 31⟩ .verband true true true .ja .nein = .offen ∧ anspruchAufAufnahme ⟨2000, 1, 1⟩ .verband true true true .ja .nein = .ja ∧
    einvernehmlichEinbeziehen true true = true ∧ einvernehmlichEinbeziehen true false = false ∧ einvernehmlichEinbeziehen false true = false ∧
    einbeziehungVerband true true .ja .ja = .ja ∧ einbeziehungVerband true false .ja .ja = .nein ∧ einbeziehungVerband false true .ja .ja = .nein ∧ einbeziehungVerband true true .nein .ja = .nein ∧
    einbeziehungVerband true true .ja .nein = .nein := by decide

/-- Austreten: einvernehmlich (bei Zwang mit Behörde) oder mit Anspruch nach Abs 2. -/
theorem wrg_austritt_bedingungen :
    einvernehmlichesAusscheiden true false false = true ∧ einvernehmlichesAusscheiden true true false = false ∧ einvernehmlichesAusscheiden true true true = true ∧
    einvernehmlichesAusscheiden false false true = false ∧
    anspruchAufAusscheiden true .ja .nein .nein = .ja ∧ anspruchAufAusscheiden false .ja .nein .nein = .nein ∧
    anspruchAufAusscheiden true .nein .nein .nein = .nein ∧ anspruchAufAusscheiden true .ja .ja .nein = .nein ∧
    anspruchAufAusscheiden true .ja .nein .ja = .nein ∧ anspruchAufAusscheiden true .ja .offen .nein = .offen ∧
    ausscheidenDurchBehoerde true .ja .nein = .ja ∧ ausscheidenDurchBehoerde false .ja .nein = .nein ∧ ausscheidenDurchBehoerde true .nein .nein = .nein ∧
    ausscheidenDurchBehoerde true .ja .ja = .nein := by decide

/-- Folgen des Ausscheidens: Beseitigung, Umbaukosten nur beim Verband, Rückerstattung und Haftung. -/
theorem wrg_folgen_des_ausscheidens :
    beseitigungspflicht true true = true ∧ beseitigungspflicht false true = false ∧ beseitigungspflicht true false = false ∧
    umbaukostenNach88g true true = true ∧ umbaukostenNach88g false true = false ∧ umbaukostenNach88g true false = false ∧
    rueckerstattung true false = true ∧ rueckerstattung false true = true ∧ rueckerstattung false false = false ∧
    beseitigungFordern .genossenschaft true true true true = true ∧ beseitigungFordern .genossenschaft true true true false = false ∧ beseitigungFordern .verband true true true false = true ∧
    beseitigungFordern .verband false true true true = false ∧ beseitigungFordern .verband true false true true = false ∧ beseitigungFordern .verband true true false true = false ∧
    haftungNachAusscheiden true 1000 25 100 = some 250 ∧ haftungNachAusscheiden false 1000 25 100 = some 0 ∧ haftungNachAusscheiden true 1000 100 100 = some 1000 ∧
    haftungNachAusscheiden true 1000 101 100 = none ∧ haftungNachAusscheiden true 1000 0 0 = none ∧ haftungNachEigentuemerwechsel true 1000 25 100 = some 250 := by decide

/-- Auflösung und Liquidation. -/
theorem wrg_aufloesung_faelle :
    aufloesungAuszusprechen .freiwillig true true .nein = .ja ∧ aufloesungAuszusprechen .freiwillig true false .ja = .nein ∧
    aufloesungAuszusprechen .beitrittszwang false true .ja = .ja ∧ aufloesungAuszusprechen .freiwillig false true .nein = .nein ∧
    aufloesungAuszusprechen .zwang true true .nein = .nein ∧ aufloesungAuszusprechen .zwang false true .ja = .ja ∧ aufloesungAuszusprechen .zwang false false .ja = .offen ∧
    aufloesungAuszusprechen .zwang false false .nein = .nein ∧
    liquidatorZuBestellen true false = true ∧ liquidatorZuBestellen true true = false ∧ liquidatorZuBestellen false false = false ∧
    vermoegensziel true = .zweck ∧ vermoegensziel false = .mitglieder ∧ aufloesungskostenDerMitglieder 100 30 = 70 ∧
    aufloesungskostenDerMitglieder 30 100 = 0 := by decide

/-- Sonstiger Streit: erst die Schlichtung, dann die Behörde; bei der Genossenschaft nach zumutbarer Frist, beim Verband nach sechs Monaten. Wahlbeschwerde und Ausscheidungsantrag gehen an die Behörde. -/
theorem wrg_streit_erst_schlichtung :
    let t : Datum := ⟨2026, 1, 1⟩
    let s : Datum := ⟨2025, 1, 1⟩
    anrufungGenossenschaft t .sonstiger .nichtVersucht .ja = .schlichtungsstelle ∧ anrufungGenossenschaft t .sonstiger .gescheitert .nein = .behoerde ∧
    anrufungGenossenschaft t .sonstiger .beigelegt .nein = .nichtNoetig ∧ anrufungGenossenschaft t .sonstiger .anhaengig .ja = .behoerde ∧
    anrufungGenossenschaft t .sonstiger .anhaengig .nein = .schlichtungsstelle ∧ anrufungGenossenschaft t .sonstiger .anhaengig .offen = .offen ∧
    anrufungGenossenschaft t .wahlbeschwerde .nichtVersucht .nein = .behoerde ∧ anrufungGenossenschaft t .ausscheidungsantragDerKoerperschaft .nichtVersucht .nein = .behoerde ∧
    anrufungGenossenschaft ⟨1999, 12, 31⟩ .wahlbeschwerde .nichtVersucht .nein = .offen ∧ anrufungGenossenschaft ⟨2000, 1, 1⟩ .wahlbeschwerde .nichtVersucht .nein = .behoerde ∧
    anrufungVerband t .sonstiger .nichtVersucht s = .schlichtungsstelle ∧ anrufungVerband t .sonstiger .gescheitert s = .behoerde ∧ anrufungVerband t .sonstiger .beigelegt s = .nichtNoetig ∧
    anrufungVerband ⟨2025, 7, 1⟩ .sonstiger .anhaengig s = .schlichtungsstelle ∧ anrufungVerband ⟨2025, 7, 2⟩ .sonstiger .anhaengig s = .behoerde ∧
    anrufungVerband ⟨2025, 1, 1⟩ .sonstiger .anhaengig s = .schlichtungsstelle ∧ anrufungVerband ⟨2024, 12, 31⟩ .sonstiger .anhaengig s = .offen ∧
    anrufungVerband t .wahlbeschwerde .nichtVersucht s = .behoerde ∧ anrufungVerband t .ausscheidungsantragDerKoerperschaft .nichtVersucht s = .behoerde ∧
    anrufungVerband ⟨1999, 12, 31⟩ .wahlbeschwerde .nichtVersucht s = .offen ∧ anrufungVerband ⟨2000, 1, 1⟩ .wahlbeschwerde .nichtVersucht s = .behoerde := by decide

/-- Beiträge, Eintreibung, Sachwalter und Aufsicht. -/
theorem wrg_beitraege_und_aufsicht :
    eintreibungNachVvg true true = true ∧ eintreibungNachVvg true false = false ∧ eintreibungNachVvg false true = false ∧
    ersatzvornahme true true = true ∧ ersatzvornahme true false = false ∧ ersatzvornahme false true = false ∧
    sachwalter .genossenschaft .ja = .darf ∧ sachwalter .verband .ja = .muss ∧ sachwalter .verband .nein = .nein ∧ sachwalter .genossenschaft .offen = .offen ∧
    aufsicht true = .dachverband ∧ aufsicht false = .behoerde ∧
    beitragNichtmitglied true false true .ja = .ja ∧ beitragNichtmitglied false false true .ja = .nein ∧ beitragNichtmitglied true true true .ja = .nein ∧
    beitragNichtmitglied true false false .ja = .nein ∧ beitragNichtmitglied true false true .nein = .nein ∧ einbeziehungDesBeitragenden true true = true ∧ einbeziehungDesBeitragenden true false = false ∧
    einbeziehungDesBeitragenden false true = false := by decide

/-- Ein am ersten Tag der Fassung und nach dem Erwerb fälliger Beitrag trifft den Erwerber. -/
theorem wrg_erwerber_fassungstag : erwerberSchuldetPersoenlich .genossenschaft true false false false ⟨2000, 1, 1⟩ ⟨1999, 5, 1⟩ = .ja := by decide

end AustrianLawLean.WRG.Mitgliedschaft80
