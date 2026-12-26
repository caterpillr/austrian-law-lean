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

* **§ 80 Abs 1, VwGH 2012/07/0045** (26. 6. 2012, `ECLI:AT:VWGH:2012:2012070045.X04`): »Aus § 80 Abs 1 WRG 1959 ergibt sich, dass der Übergang der Verpflichtungen aus der Mitgliedschaft zur Wassergenossenschaft automatisch mit dem Erwerb der Liegenschaft oder Anlage erfolgt.« Zu `wrg_erwerberWirdMitglied`.
* **§ 80 Abs 1, OGH RS0080118** (`ECLI:AT:OGH0002:1995:RS0080118`): »Der Übergang der genossenschaftlichen Recht und Pflichten erfolgt im Zeitpunkt des Übergangs des Eigentums, der sich nach den Bestimmungen des bürgerlichen Rechts richtet.« Zu `wrg_erwerberWirdMitglied`.
* **§ 81 Abs 1, VwGH Ra 2021/07/0073** (20. 10. 2022, `ECLI:AT:VWGH:2022:RA2021070073.L01`): seit der WRG-Novelle 1999 braucht die Einbeziehung keine Satzungsänderung, sondern einen Antrag und einen satzungsgemäßen Beschluss (Zusammenfassung). Der ältere Rechtssatz OGH RS0082199 (`ECLI:AT:OGH0002:1976:RS0082199`, Satzungsänderung nötig) ist durch die Novelle überholt.
* **§ 82 Abs 2, VwGH Ra 2019/07/0085** (23. 9. 2022, `ECLI:AT:VWGH:2022:RA2019070085.L01`): auch der spätere Wegfall des wesentlichen Vorteils zählt; ein mittelbarer Vorteil kann genügen (Zusammenfassung). Zur Wertung `wesentlicherVorteil`.
* **§ 82 Abs 5, VwGH Ra 2021/07/0073** (20. 10. 2022, `ECLI:AT:VWGH:2022:RA2021070073.L04`): es braucht Nachteile im Verhältnis der Genossenschaft als Ganzes zum Mitglied; der Vorteil anderer genügt nicht (Zusammenfassung).
* **§ 82 Abs 5, VwGH 2013/07/0040** (25. 7. 2013, `ECLI:AT:VWGH:2013:2013070040.X01`): »Bei einem Antrag der Wassergenossenschaft nach § 82 Abs 5 WRG 1959 kommt ein internes Schlichtungsverfahren nicht in Betracht.«
* **§ 83, VwGH Ro 2022/07/0004** (6. 6. 2024, `ECLI:AT:VWGH:2024:RO2022070004.J03`): Aufsicht nach § 85 von Amts wegen; die Mitglieder haben kein subjektives Recht auf Auflösung nach § 83 Abs 1 lit b (Zusammenfassung).
* **§ 84, OGH RS0000025** (`ECLI:AT:OGH0002:1960:RS0000025`): »Ein mit der Vollstreckbarkeitsbestätigung versehener Rückstandsausweis einer Wassergenossenschaft über rückständige Genossenschaftsbeiträge ist nach §3 Abs 2 VVG 1950 ein Exekutionstitel im Sinne des §1 EO. Die Wassergenossenschaft ist eine öffentlich rechtliche Körperschaft und zum unmittelbaren Einschreiten beim Exekutionsgericht nach §3 Abs 3 VVG 1950 berechtigt.«
* **§ 85 Abs 1, OGH RS0113582** (`ECLI:AT:OGH0002:2000:RS0113582`): »Unterlassungspflichten, die auf dem öffentlich-rechtlichen Statutarrecht einer Wassergenossenschaft beruhen, sind im Zivilprozess durchzusetzen. Es handelt sich dabei um keinen Streitfall aus dem Genossenschaftsverhältnis im Sinne des § 85 Abs 1 WRG.«
* **§ 85 Abs 1 und § 117, OGH RS0080116** (`ECLI:AT:OGH0002:1995:RS0080116`): »Auch bei den Streitfällen, bei denen § 85 Abs 1 WRG die ausschließliche Zuständigkeit der Wasserrechtsbehörde vorsieht, kommt, soweit es sich jedoch um Leistungspflichten aus dem Verbandsverhältnis handelt, nach der durch die WRG-Novelle 1988 BGBl 1988/693 geschaffenen Rechtsgrundlage die sukzessive Gerichtszuständigkeit zum Tragen.« Zur Rechtslage der WRG-Novelle 1988; nicht gerechnet.
* **§ 77 und § 85, OGH RS0080117** (`ECLI:AT:OGH0002:1995:RS0080117`): »"Rückstandsausweise" der Genossenschaft sind keine Bescheide, weil Wassergenossenschaften keine Behördenqualität zukommt, sondern nur eine Art "Kontoauszug". Zu deren Bekämpfung muß zuerst ein genossenschaftsinternes Schlichtungsverfahren durchgeführt werden, erst danach kann die mit Bescheid erkennende Wasserrechtsbehörde angerufen werden.« Zu `wrg_anrufung`.
* **§ 85 Abs 1, VwGH Ro 2024/07/0011** (16. 12. 2025, `ECLI:AT:VWGH:2025:RO2024070011.J02`): das Mitglied kann nach gescheiterter Schlichtung die Behörde über die Gültigkeit eines Genossenschaftsbeschlusses anrufen (Zusammenfassung).

* **§ 81 Abs 2, VfGH G11/00** (27. 6. 2000, `ECLI:AT:VFGH:2000:G11.2000`): »Die Worte "Liegenschaften und" in §81 Abs2 WRG 1959 idF BGBl. I 74/1997 werden als verfassungswidrig aufgehoben.« BGBl. I Nr. 109/2001 hat sie mit Wirkung vom 11. August 2001 wieder eingefügt und zugleich § 76 Abs 1 geändert. `wrg_anspruchAufAufnahme` rechnet die geltende Fassung, ohne Datum.

## Befunde

* **Befund in Alltagssprache (`wrg_hauskauf`):** Wer ein einbezogenes Grundstück kauft, wird Mitglied der Genossenschaft und zahlt ab dann; ob er für alte Rückstände persönlich haftet, sagt das Gesetz nicht.
* **Befund in Alltagssprache (`wrg_streit_erst_schlichtung`):** Streit aus der Mitgliedschaft geht zuerst zur Schlichtung, dann an die Wasserrechtsbehörde.
* **Befund in Alltagssprache (`wrg_austritt_bedingungen`):** Austreten gegen den Willen der Genossenschaft kann nur, wer trotz genügender Zeit keinen wesentlichen Vorteil hatte und ihr damit nicht überwiegend schadet.

## Annahmen

* Der Parameter `Koerperschaft` wählt zwischen den Bestimmungen der Genossenschaft und den gleich gebauten des Verbandes.
* Vor dem 1. Jänner 2000 (Fassung der §§ 80 und 82 bis 86; für § 81 Abs 2 erst ab 11. August 2001) wird bei Daten `offen` angegeben.
* Ob für Leistungsstreitigkeiten die sukzessive Zuständigkeit der Gerichte nach §§ 117 und 113 gilt, ist nicht gerechnet; `wrg_anrufung` betrifft Streit aus dem Verhältnis zur Körperschaft.

## Nicht modelliert

* @nicht-modelliert p80/abs2/satz1: Pflicht zum Mitgliederverzeichnis ohne Rechnung
* @nicht-modelliert p80/abs2/satz2: jährliche Mitteilung an die Behörden
* @nicht-modelliert p81/abs3: Berechtigung zu einem angemessenen Beitrag (Höhe Wertung), ohne weitere Voraussetzung
* @nicht-modelliert p82/abs6/satz2: Förderungen aus öffentlichen Mitteln; keine eigene Rechnung
* @nicht-modelliert p82/abs6/satz3: Haftung trotz Eigentümerwechsels; reine Rechtswirkung
* @nicht-modelliert p83/abs3: Auftrag an die Behörde ohne Rechnung
* @nicht-modelliert p83/abs4/satz2: Aufgaben des Liquidators
* @nicht-modelliert p83/abs4/satz3: Befugnisse des Liquidators
* @nicht-modelliert p83/abs4/satz4: Weisungsbindung
* @nicht-modelliert p85/abs1/satz2: Aufsichtsbefugnisse der Behörde
* @nicht-modelliert p85/abs1/satz3: Umfang der Aufsicht über Zweckmäßigkeit (öffentliche Interessen), ohne Rechnung
* @nicht-modelliert p85/abs1/satz4: Einsatz von Personen oder Einrichtungen
* @nicht-modelliert p85/abs2/satz1: Ermessen beim Auftrag an die säumige Genossenschaft
* @nicht-modelliert p85/abs3: Ermessen beim Beitragsauftrag
* @nicht-modelliert p86/abs1/satz2: Verweis auf den Maßstab des § 78 Abs 3 (`wrg_masszahl`)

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
def wrg_erwerberWirdMitglied (k : Koerperschaft) (einbezogen mitgliedschaftNachLiegenschaft : Bool) : Bool :=
  einbezogen && (match k with | .genossenschaft => true | .verband => mitgliedschaftNachLiegenschaft)

/-- § 80 Abs 1 Satz 2 und § 93 Satz 2: Wie viel der Rückstände hat den Vorrang vor anderen dinglichen Lasten? Höchstens der Betrag dreijähriger Rückstände.
    @key p80/abs1/satz2
    @key p93/t1/satz2 -/
def wrg_bevorrechteterBetrag (rueckstand betragDreijaehrigerRueckstaende : Nat) : Nat := min rueckstand betragDreijaehrigerRueckstaende

/-- § 80 Abs 1 Satz 3 und § 93 Satz 3: Läuft die Beitragspflicht weiter? Erst Ausscheiden oder Auflösung beendet sie.
    @key p80/abs1/satz3
    @key p93/t1/satz3 -/
def wrg_beitragspflichtLaeuft (ordnungsmaessigAusgeschieden koerperschaftAufgeloest : Bool) : Bool := !ordnungsmaessigAusgeschieden && !koerperschaftAufgeloest

/-- § 80 Abs 1 Satz 4 und § 93 Satz 4: Haftet das Ausgeschiedene für diesen Beitrag? Für vor der Ausscheidung fällig gewordene.
    @key p80/abs1/satz4
    @key p93/t1/satz4 -/
def wrg_haftetFuerAltenBeitrag (faellig ausscheidung : Datum) : Bool := Datum.lt faellig ausscheidung

/-- Schuldet der Erwerber den Beitrag persönlich? Ab dem Erwerb ja (§ 80 Abs 1 Satz 1); für davor fällige Beiträge sagt das Gesetz nur, dass die Verpflichtung eine Grundlast ist.
    @key p80/abs1/satz1 -/
def wrg_erwerberSchuldetPersoenlich (faellig erwerb : Datum) : Wertung :=
  if Datum.lt faellig wrg_fassung2000 then .offen else if Datum.lt faellig erwerb then .offen else .ja

/-! ## Aufnahme (§§ 81, 87 Abs 5) -/

/-- § 81 Abs 1 und § 87 Abs 4: Kann nachträglich einbezogen werden? Im Einvernehmen beider Seiten.
    @key p81/abs1
    @key p87/abs4 -/
def wrg_einvernehmlichEinbeziehen (koerperschaftEinverstanden betroffenerEinverstanden : Bool) : Bool := koerperschaftEinverstanden && betroffenerEinverstanden

/-- § 81 Abs 2 und § 87 Abs 5: Muss die Körperschaft aufnehmen? Bei der Genossenschaft braucht es einen Antrag; beide verlangen Nähe zum Unternehmen, unveränderten Zweck, wesentliche Vorteile für den Neuen
    und keine wesentlichen Nachteile für die bisherigen Mitglieder.
    @key p81/abs2
    @key p87/abs5 -/
def wrg_anspruchAufAufnahme (k : Koerperschaft) (antrag zweckUnveraendert benachbartOderImBereich : Bool) (wesentlicheVorteile wesentlicheNachteileBisheriger : Wertung) : Wertung :=
  (Wertung.ofBool ((match k with | .genossenschaft => antrag | .verband => true) && zweckUnveraendert && benachbartOderImBereich)).und
    (wesentlicheVorteile.und wesentlicheNachteileBisheriger.nicht)

/-! ## Ausscheiden (§§ 82, 88g) -/

/-- § 82 Abs 1 und § 88g Abs 1: Geht das einvernehmliche Ausscheiden? Bei Zwangsgenossenschaften und -verbänden braucht es vorher die Zustimmung der Behörde.
    @key p82/abs1/satz1
    @key p82/abs1/satz2
    @key p88g/abs1/satz1
    @key p88g/abs1/satz2 -/
def wrg_einvernehmlichesAusscheiden (einvernehmen zwangsweiseGebildet behoerdeZugestimmt : Bool) : Bool := einvernehmen && (!zwangsweiseGebildet || behoerdeZugestimmt)

/-- § 82 Abs 2 und § 88g Abs 2: Muss die Körperschaft auf Verlangen ausscheiden? Nach genügender Zeit kein wesentlicher Vorteil und kein überwiegender Nachteil für die Körperschaft.
    @key p82/abs2
    @key p88g/abs2 -/
def wrg_anspruchAufAusscheiden (verlangt : Bool) (genuegendeZeit wesentlicherVorteil ueberwiegenderNachteil : Wertung) : Wertung :=
  (Wertung.ofBool verlangt).und (genuegendeZeit.und (wesentlicherVorteil.nicht.und ueberwiegenderNachteil.nicht))

/-- § 82 Abs 3 und § 88g Abs 3: Muss der Ausscheidende entbehrlich und nachteilig gewordene Einrichtungen beseitigen oder sonst den Zustand wiederherstellen?
    @key p82/abs3
    @key p88g/abs3 -/
def wrg_beseitigungspflicht (verlangtVonKoerperschaft entbehrlichUndNachteilig : Bool) : Bool := verlangtVonKoerperschaft && entbehrlichUndNachteilig

/-- § 88g Abs 3 letzter Halbsatz: Sind auch die Umbaukosten zu ersetzen? Nur beim Verband.
    @key p88g/abs3 -/
def wrg_umbaukostenZuErsetzen (k : Koerperschaft) (verlangtVonKoerperschaft umbauNotwendigDurchAusscheiden : Bool) : Bool :=
  k = .verband && verlangtVonKoerperschaft && umbauNotwendigDurchAusscheiden

/-- § 82 Abs 4 und Abs 5 Satz 2 sowie § 88g Abs 4 und Abs 5 Satz 2: Kann die Rückerstattung der Beiträge verlangt werden? Wenn die Mitgliedschaft erzwungen war oder auf Antrag der Körperschaft ausgeschieden wird.
    @key p82/abs4
    @key p82/abs5/satz2
    @key p88g/abs4
    @key p88g/abs5/satz2 -/
def wrg_rueckerstattung (mitgliedschaftErzwungen ausgeschiedenAufAntragDerKoerperschaft : Bool) : Bool :=
  mitgliedschaftErzwungen || ausgeschiedenAufAntragDerKoerperschaft

/-- § 82 Abs 4 und § 88g Abs 4: Kann auch die Beseitigung der entbehrlich gewordenen Anlagen verlangt werden? Bei der Genossenschaft nur, soweit sie die gewöhnliche Nutzung beeinträchtigen.
    @key p82/abs4
    @key p88g/abs4 -/
def wrg_beseitigungFordern (k : Koerperschaft) (anspruchBesteht anlagenNachteilig : Bool) : Bool :=
  anspruchBesteht && (match k with | .genossenschaft => anlagenNachteilig | .verband => true)

/-- § 82 Abs 5 Satz 1 und § 88g Abs 5 Satz 1: Darf die Behörde auf Antrag der Körperschaft ein Mitglied ausscheiden (Ermessen)?
    @key p82/abs5/satz1
    @key p88g/abs5/satz1 -/
def wrg_ausscheidenDurchBehoerde (antragDerKoerperschaft : Bool) (wesentlicheNachteile oeffentlicheInteressenEntgegen : Wertung) : Wertung :=
  (Wertung.ofBool antragDerKoerperschaft).und (wesentlicheNachteile.und oeffentlicheInteressenEntgegen.nicht)

/-- § 82 Abs 6 Satz 1 und § 88g Abs 6 Satz 1: Wie viel haftet das Ausgeschiedene? Für nicht hereinbringbare Forderungen nach Maßgabe des zuletzt innegehabten Anteils.
    @key p82/abs6/satz1
    @key p88g/abs6/satz1 -/
def wrg_haftungNachAusscheiden (uneinbringlich : Bool) (forderung anteil gesamtanteile : Nat) : Nat :=
  if uneinbringlich then forderung * anteil / gesamtanteile else 0

/-! ## Auflösung (§§ 83, 95a) -/

/-- § 83 Abs 1 und 2 und § 95a Abs 1 und 2: Ist die Auflösung auszusprechen? Zwangsweise gebildete nur, wenn der Weiterbestand keine besonderen Vorteile mehr erwarten lässt; sonst auch auf Beschluss.
    Immer erst nach Sicherstellung der Verbindlichkeiten gegenüber Dritten (im Gesetz für die nicht zwangsweise gebildeten ausgesprochen).
    @key p83/abs1/satz1
    @key p83/abs1/lita
    @key p83/abs1/litb
    @key p83/abs2
    @key p95a/abs1
    @key p95a/abs2 -/
def wrg_aufloesungAuszusprechen (b : Bildung) (beschlussMitSatzungsmehrheit verbindlichkeitenGesichert : Bool) (keineBesonderenVorteileMehr : Wertung) : Wertung :=
  match b with
  | .zwang => keineBesonderenVorteileMehr
  | _ => (Wertung.ofBool verbindlichkeitenGesichert).und ((Wertung.ofBool beschlussMitSatzungsmehrheit).oder keineBesonderenVorteileMehr)

/-- § 83 Abs 4 Satz 1 und § 95a Abs 4 Satz 1: Muss die Behörde einen Liquidator bestellen?
    @key p83/abs4/satz1
    @key p95a/abs4/satz1 -/
def wrg_liquidatorZuBestellen (vermoegenBeiAufloesung eigeneVorsorge : Bool) : Bool := vermoegenBeiAufloesung && !eigeneVorsorge

/-- Wohin das Vermögen geht. -/
inductive Vermoegensziel where
  | zweck
  | mitglieder
  deriving DecidableEq, Repr

/-- § 83 Abs 4 Satz 5 und § 95a Abs 4 Satz 5: Zuerst dem Zweck oder verwandten Zwecken, sonst anteilsmäßig auf die Mitglieder.
    @key p83/abs4/satz5
    @key p95a/abs4/satz5 -/
def wrg_vermoegensziel (zweckverwendungMoeglichUndErlaubt : Bool) : Vermoegensziel := if zweckverwendungMoeglichUndErlaubt then .zweck else .mitglieder

/-- § 83 Abs 4 Satz 6 und § 95a Abs 4 Satz 6: Teil der Auflösungskosten, den die Mitglieder tragen (der Rest geht zu Lasten des Vermögens).
    @key p83/abs4/satz6
    @key p95a/abs4/satz6 -/
def wrg_aufloesungskostenDerMitglieder (kosten vermoegen : Nat) : Nat := kosten - vermoegen

/-! ## Beiträge und Aufsicht (§§ 84, 85, 86, 95b, 95c) -/

/-- § 84 und § 95b: Sind rückständige Beiträge auf Ansuchen nach dem VVG einzutreiben?
    @key p84/t1
    @key p95b/t1 -/
def wrg_eintreibungNachVvg (rueckstand ansuchenDerKoerperschaft : Bool) : Bool := rueckstand && ansuchenDerKoerperschaft

/-- § 85 Abs 2 Satz 2: Darf die Behörde auf Kosten der säumigen Genossenschaft handeln? Nur nach unbefolgtem Auftrag und vorheriger Androhung.
    @key p85/abs2/satz2 -/
def wrg_ersatzvornahme (auftragUnbefolgt angedroht : Bool) : Bool := auftragUnbefolgt && angedroht

/-- Stand der Schlichtung. -/
inductive Schlichtung where
  | nichtVersucht
  /-- Läuft oder ruht seit diesem Tag. -/
  | anhaengigSeit (tag : Datum)
  | gescheitert
  | beigelegt
  deriving DecidableEq, Repr

/-- Wer angerufen werden kann. -/
inductive Anrufung where
  | schlichtungsstelle
  | behoerde
  | nichtNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 85 Abs 1 Satz 1 und § 96 Abs 1 Satz 2, § 88c Abs 7: Wer entscheidet Streit aus dem Verhältnis zur Körperschaft? Erst die Schlichtung; die Behörde, wenn sie nicht beilegt. Beim Verband kann die
    Behörde angerufen werden, wenn die Schlichtung nicht binnen sechs Monaten durchgeführt wird, auch bei Untätigkeit; bei der Genossenschaft sagt das Gesetz nichts darüber.
    @key p85/abs1/satz1
    @key p88c/abs7/satz1
    @key p88c/abs7/satz2
    @key p96/abs1/satz2 -/
def wrg_anrufung (k : Koerperschaft) (s : Schlichtung) (heute : Datum) : Anrufung :=
  match s with
  | .nichtVersucht => .schlichtungsstelle
  | .gescheitert => .behoerde
  | .beigelegt => .nichtNoetig
  | .anhaengigSeit d =>
    match k with
    | .genossenschaft => .offen
    | .verband => if Datum.lt (Datum.plusMonate d 6) heute then .behoerde else .schlichtungsstelle

/-- § 85 Abs 4 und § 96 Abs 4 Satz 1: Sachwalter: bei der Genossenschaft kann ihn die Behörde bestellen, beim Verband muss sie. `reichtNicht`: die anderen Maßnahmen reichen nicht aus. -/
inductive Sachwalterfolge where
  | muss
  | darf
  | nein
  | offen
  deriving DecidableEq, Repr

/-- @key p85/abs4
    @key p96/abs4/satz1 -/
def wrg_sachwalter (k : Koerperschaft) (reichtNicht : Wertung) : Sachwalterfolge :=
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
def wrg_aufsicht (imDachverbandMitAufsicht : Bool) : Aufseher := if imDachverbandMitAufsicht then .dachverband else .behoerde

/-- § 86 Abs 1 und § 95c Satz 1: Muss ein Nichtmitglied einen Kostenbeitrag leisten? Wesentlicher Nutzen aus den Einrichtungen, auf Antrag der Körperschaft.
    @key p86/abs1/satz1
    @key p95c/t1/satz1 -/
def wrg_beitragNichtmitglied (mitglied antragDerKoerperschaft : Bool) (wesentlicherNutzen : Wertung) : Wertung :=
  (Wertung.ofBool (!mitglied && antragDerKoerperschaft)).und wesentlicherNutzen

/-- § 86 Abs 2: Wer verhalten wird, ist auf sein Verlangen in die Genossenschaft einzubeziehen.
    @key p86/abs2 -/
def wrg_einbeziehungDesBeitragenden (zuBeitragVerhalten verlangtAufnahme : Bool) : Bool := zuBeitragVerhalten && verlangtAufnahme

/-! ## Sätze -/

/-- Wer ein einbezogenes Grundstück erwirbt, wird Mitglied; beim Verband nur, wenn die Mitgliedschaft an Grundstücken hängt. Für davor fällige Beiträge bleibt die persönliche Schuld offen. -/
theorem wrg_hauskauf :
    wrg_erwerberWirdMitglied .genossenschaft true false = true ∧ wrg_erwerberWirdMitglied .genossenschaft false true = false ∧
    wrg_erwerberWirdMitglied .verband true true = true ∧ wrg_erwerberWirdMitglied .verband true false = false ∧
    wrg_erwerberSchuldetPersoenlich ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ wrg_erwerberSchuldetPersoenlich ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    wrg_erwerberSchuldetPersoenlich ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ wrg_erwerberSchuldetPersoenlich ⟨1999, 1, 1⟩ ⟨1998, 1, 1⟩ = .offen ∧
    wrg_bevorrechteterBetrag 500 300 = 300 ∧ wrg_bevorrechteterBetrag 200 300 = 200 ∧
    wrg_beitragspflichtLaeuft false false = true ∧ wrg_beitragspflichtLaeuft true false = false ∧ wrg_beitragspflichtLaeuft false true = false ∧
    wrg_haftetFuerAltenBeitrag ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ wrg_haftetFuerAltenBeitrag ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-- Aufnahme: bei der Genossenschaft nur auf Antrag, beim Verband ohne; Vorteil für den Neuen und kein wesentlicher Nachteil der anderen. -/
theorem wrg_aufnahme_faelle :
    wrg_anspruchAufAufnahme .genossenschaft true true true .ja .nein = .ja ∧ wrg_anspruchAufAufnahme .genossenschaft false true true .ja .nein = .nein ∧
    wrg_anspruchAufAufnahme .verband false true true .ja .nein = .ja ∧ wrg_anspruchAufAufnahme .genossenschaft true false true .ja .nein = .nein ∧
    wrg_anspruchAufAufnahme .genossenschaft true true false .ja .nein = .nein ∧ wrg_anspruchAufAufnahme .genossenschaft true true true .nein .nein = .nein ∧
    wrg_anspruchAufAufnahme .genossenschaft true true true .ja .ja = .nein ∧
    wrg_einvernehmlichEinbeziehen true true = true ∧ wrg_einvernehmlichEinbeziehen true false = false ∧ wrg_einvernehmlichEinbeziehen false true = false := by decide

/-- Austreten: einvernehmlich (bei Zwang mit Behörde) oder mit Anspruch nach Abs 2. -/
theorem wrg_austritt_bedingungen :
    wrg_einvernehmlichesAusscheiden true false false = true ∧ wrg_einvernehmlichesAusscheiden true true false = false ∧ wrg_einvernehmlichesAusscheiden true true true = true ∧
    wrg_einvernehmlichesAusscheiden false false true = false ∧
    wrg_anspruchAufAusscheiden true .ja .nein .nein = .ja ∧ wrg_anspruchAufAusscheiden false .ja .nein .nein = .nein ∧
    wrg_anspruchAufAusscheiden true .nein .nein .nein = .nein ∧ wrg_anspruchAufAusscheiden true .ja .ja .nein = .nein ∧
    wrg_anspruchAufAusscheiden true .ja .nein .ja = .nein ∧ wrg_anspruchAufAusscheiden true .ja .offen .nein = .offen ∧
    wrg_ausscheidenDurchBehoerde true .ja .nein = .ja ∧ wrg_ausscheidenDurchBehoerde false .ja .nein = .nein ∧ wrg_ausscheidenDurchBehoerde true .nein .nein = .nein ∧
    wrg_ausscheidenDurchBehoerde true .ja .ja = .nein := by decide

/-- Folgen des Ausscheidens: Beseitigung, Umbaukosten nur beim Verband, Rückerstattung und Haftung. -/
theorem wrg_folgen_des_ausscheidens :
    wrg_beseitigungspflicht true true = true ∧ wrg_beseitigungspflicht false true = false ∧ wrg_beseitigungspflicht true false = false ∧
    wrg_umbaukostenZuErsetzen .verband true true = true ∧ wrg_umbaukostenZuErsetzen .genossenschaft true true = false ∧ wrg_umbaukostenZuErsetzen .verband false true = false ∧
    wrg_umbaukostenZuErsetzen .verband true false = false ∧
    wrg_rueckerstattung true false = true ∧ wrg_rueckerstattung false true = true ∧ wrg_rueckerstattung false false = false ∧
    wrg_beseitigungFordern .genossenschaft true true = true ∧ wrg_beseitigungFordern .genossenschaft true false = false ∧ wrg_beseitigungFordern .verband true false = true ∧
    wrg_beseitigungFordern .verband false true = false ∧
    wrg_haftungNachAusscheiden true 1000 25 100 = 250 ∧ wrg_haftungNachAusscheiden false 1000 25 100 = 0 := by decide

/-- Auflösung und Liquidation. -/
theorem wrg_aufloesung_faelle :
    wrg_aufloesungAuszusprechen .freiwillig true true .nein = .ja ∧ wrg_aufloesungAuszusprechen .freiwillig true false .ja = .nein ∧
    wrg_aufloesungAuszusprechen .beitrittszwang false true .ja = .ja ∧ wrg_aufloesungAuszusprechen .freiwillig false true .nein = .nein ∧
    wrg_aufloesungAuszusprechen .zwang true true .nein = .nein ∧ wrg_aufloesungAuszusprechen .zwang false false .ja = .ja ∧
    wrg_liquidatorZuBestellen true false = true ∧ wrg_liquidatorZuBestellen true true = false ∧ wrg_liquidatorZuBestellen false false = false ∧
    wrg_vermoegensziel true = .zweck ∧ wrg_vermoegensziel false = .mitglieder ∧ wrg_aufloesungskostenDerMitglieder 100 30 = 70 ∧
    wrg_aufloesungskostenDerMitglieder 30 100 = 0 := by decide

/-- Erst die Schlichtung, dann die Behörde; die Sechsmonatsfrist gibt es nur beim Verband. -/
theorem wrg_streit_erst_schlichtung :
    wrg_anrufung .genossenschaft .nichtVersucht ⟨2026, 1, 1⟩ = .schlichtungsstelle ∧ wrg_anrufung .genossenschaft .gescheitert ⟨2026, 1, 1⟩ = .behoerde ∧
    wrg_anrufung .verband .beigelegt ⟨2026, 1, 1⟩ = .nichtNoetig ∧ wrg_anrufung .genossenschaft (.anhaengigSeit ⟨2025, 1, 1⟩) ⟨2026, 1, 1⟩ = .offen ∧
    wrg_anrufung .verband (.anhaengigSeit ⟨2025, 1, 1⟩) ⟨2025, 7, 1⟩ = .schlichtungsstelle ∧
    wrg_anrufung .verband (.anhaengigSeit ⟨2025, 1, 1⟩) ⟨2025, 7, 2⟩ = .behoerde := by decide

/-- Beiträge, Eintreibung, Sachwalter und Aufsicht. -/
theorem wrg_beitraege_und_aufsicht :
    wrg_eintreibungNachVvg true true = true ∧ wrg_eintreibungNachVvg true false = false ∧ wrg_eintreibungNachVvg false true = false ∧
    wrg_ersatzvornahme true true = true ∧ wrg_ersatzvornahme true false = false ∧ wrg_ersatzvornahme false true = false ∧
    wrg_sachwalter .genossenschaft .ja = .darf ∧ wrg_sachwalter .verband .ja = .muss ∧ wrg_sachwalter .verband .nein = .nein ∧ wrg_sachwalter .genossenschaft .offen = .offen ∧
    wrg_aufsicht true = .dachverband ∧ wrg_aufsicht false = .behoerde ∧
    wrg_beitragNichtmitglied false true .ja = .ja ∧ wrg_beitragNichtmitglied true true .ja = .nein ∧ wrg_beitragNichtmitglied false false .ja = .nein ∧
    wrg_beitragNichtmitglied false true .nein = .nein ∧ wrg_einbeziehungDesBeitragenden true true = true ∧ wrg_einbeziehungDesBeitragenden true false = false ∧
    wrg_einbeziehungDesBeitragenden false true = false := by decide

/-- Ein am ersten Tag der Fassung und nach dem Erwerb fälliger Beitrag trifft den Erwerber. -/
theorem wrg_erwerber_fassungstag : wrg_erwerberSchuldetPersoenlich ⟨2000, 1, 1⟩ ⟨1999, 5, 1⟩ = .ja := by decide

end AustrianLawLean.WRG.Mitgliedschaft80
