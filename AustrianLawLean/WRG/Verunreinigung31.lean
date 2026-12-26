import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WRG.ErloeschenBetreten70

/-!
# Wasserrechtsgesetz 1959: Öl ausgelaufen: Wer muss was tun, wer zahlt? (§ 31)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 31 (`NOR40036028`).
§ 31 gilt in dieser Fassung seit 5. Oktober 2002; für frühere Tage liefert das Modell keine Antwort.

Zitate:
* **§ 31 WRG:**
  * § 31 Abs 1: „Jedermann, dessen Anlagen, Maßnahmen oder Unterlassungen eine Einwirkung auf Gewässer herbeiführen können, hat mit der im Sinne des § 1297, zutreffendenfalls mit der im Sinne des § 1299 des allgemeinen bürgerlichen Gesetzbuches gebotenen Sorgfalt seine Anlagen so herzustellen, instandzuhalten und zu betreiben oder sich so zu verhalten, daß eine Gewässerverunreinigung vermieden wird, die den Bestimmungen des § 30 zuwiderläuft und nicht durch eine wasserrechtliche Bewilligung gedeckt ist.“
  * § 31 Abs 2 Satz 1: „Tritt dennoch die Gefahr einer Gewässerverunreinigung ein, hat der nach Abs. 1 Verpflichtete unverzüglich die zur Vermeidung einer Verunreinigung erforderlichen Maßnahmen zu treffen und die Bezirksverwaltungsbehörde, bei Gefahr im Verzug den Bürgermeister oder die nächst Dienststelle des öffentlichen Sicherheitsdienstes zu verständigen.“
  * § 31 Abs 2 Satz 2: „Bei Tankfahrzeugunfällen hat der Lenker, sofern dieser hiezu nicht oder nicht allein in der Lage ist auch der Beifahrer, die erforderlichen Sofortmaßnahmen im Sinne der Betriebsanweisung für Tankfahrzeuge zu treffen.“
  * § 31 Abs 2 Satz 3: „Die Verständigungs- und Hilfeleistungspflicht nach anderen Verwaltungsvorschriften, wie vor allem nach der Straßenverkehrsordnung, wird dadurch nicht berührt.“
  * § 31 Abs 2 Satz 4: „Sind außer den Sofortmaßnahmen weitere Maßnahmen zur Vermeidung einer Gewässerverunreinigung erforderlich, so ist zu ihrer Durchführung der Halter des Tankfahrzeuges verpflichtet.“
  * § 31 Abs 3 Satz 1: „Wenn die zur Vermeidung einer Gewässerverunreinigung erforderlichen Maßnahmen nicht oder nicht rechtzeitig getroffen werden, so hat die Wasserrechtsbehörde, soweit nicht der unmittelbare Werksbereich eines Bergbaues betroffen wird, die entsprechenden Maßnahmen dem Verpflichteten aufzutragen oder bei Gefahr im Verzuge unmittelbar anzuordnen und gegen Ersatz der Kosten durch den Verpflichteten nötigenfalls unverzüglich durchführen zu lassen.“
  * § 31 Abs 3 Satz 2: „Wenn wegen Gefahr im Verzuge eine Anordnung der Wasserrechtsbehörde nicht abgewartet werden kann, ist der Bürgermeister befugt, die zur Vermeidung einer Gewässerverunreinigung erforderlichen Maßnahmen – soweit nicht dem Bergrecht unterliegende Anlagen betroffen werden – unmittelbar anzuordnen und gegen Ersatz der Kosten durch den Verpflichteten nötigenfalls unverzüglich durchführen zu lassen.“
  * § 31 Abs 3 Satz 3: „Gefahr im Verzug ist jedenfalls gegeben, wenn eine Wasserversorgung gefährdet ist.“
  * § 31 Abs 3a: „Soweit in außergewöhnlichen Katastrophenereignissen, insbesondere Hochwässern, Erdrutschen, Vermurungen und Lawinen, auch Anordnungen gemäß Abs. 3 getroffen werden oder wurden, gelten diese als Anordnungen nach den einschlägigen Katastrophenschutzbestimmungen.“
  * § 31 Abs 4 Satz 1: „Kann der nach Abs. 1 Verpflichtete nicht gemäß Abs. 3 beauftragt oder zum Kostenersatz herangezogen werden, dann kann an seiner Stelle dem Liegenschaftseigentümer der Auftrag erteilt oder der Kostenersatz auferlegt werden, wenn er den Anlagen oder Maßnahmen, von denen die Gefahr ausgeht, zugestimmt oder sie freiwillig geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat.“
  * § 31 Abs 4 Satz 2: „Dies gilt auch für Rechtsnachfolger des Liegenschaftseigentümers, wenn sie von den Anlagen oder Maßnahmen, von denen die Gefahr ausgeht, Kenntnis hatten oder bei gehöriger Aufmerksamkeit Kenntnis haben mußten.“
  * § 31 Abs 5 Satz 1: „Maßnahmen, die Gegenstand einer behördlichen Anordnung oder eines behördlichen Auftrages gemäß Abs. 3 oder 4 sind, bedürfen keiner wasserrechtlichen Bewilligung oder einer Bewilligung nach anderen Vorschriften.“
  * § 31 Abs 5 Satz 2: „Soweit durch solche Maßnahmen Rechte Dritter berührt werden, findet § 72 Anwendung.“
  * § 31 Abs 6 Satz 1: „Abs. 4 ist auf Anlagen Maßnahmen oder Unterlassungen, die vor dem 1. Juli 1990 entstanden sind oder gesetzt wurden, mit der Maßgabe anzuwenden, daß der Liegenschaftseigentümer nur zu Leistungen nach Abs. 3 herangezogen werden kann, wenn er die Anlagen, Maßnahmen oder Unterlassungen, welche die Gewässerverunreinigung verursachen, auf eigenem Boden ausdrücklich gestattet und daraus in Form einer Vergütung für die Inanspruchnahme seines Eigentums einen Vorteil gezogen hat.“
  * § 31 Abs 6 Satz 2: „Seine Leistungspflicht ist jedoch auf jenen Wert des Vorteils begrenzt, der die übliche Vergütung für die Inanspruchnahme seines Eigentums überstieg.“
  * § 31 Abs 6 Satz 3: „Läßt sich die übliche Vergütung nicht vergleichsweise feststellen, ist sie nach dem Wert des verursachten Nutzungsentganges und der verursachten sonstigen Nachteile – ausgenommen die Leistungspflicht nach Abs. 4 – zu bemessen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §31` (59 Treffer, zehn gelesen) und mit ‚Liegenschaftseigentümer‘ (1 Treffer, gelesen); VwGH `WRG 1959 §31` (443 Treffer, nicht alle gelesen) mit den Suchworten ‚Liegenschaftseigentümer‘
(6 Rechtssätze, alle gelesen), ‚Gefahr im Verzug‘ (23, zehn gelesen), ‚Sorgfalt‘ (6, gelesen), ‚Bürgermeister‘ (4, gelesen), ‚zumutbare Abwehrmaßnahmen‘ (1 Rechtssatz, gelesen; 16 Entscheidungstexte, nicht gelesen), ‚freiwillig geduldet Abwehrmaßnahmen‘ (0),
‚1. Juli 1990‘ (0), ‚Tankfahrzeug‘ (0), ‚Rechtsnachfolger Liegenschaftseigentümer Kenntnis‘ (0); Entscheidungstexte mit „§ 31 Abs. 6 WRG“ (6 Treffer, einer angesehen, ohne Ergebnis); VfGH `WRG 1959 §31` (2 Treffer, beide gelesen); LVwG mit ‚Tankfahrzeug‘ (0).

* **§ 31 Abs 2, VwGH 90/07/0105** (12. 3. 1993, `ECLI:AT:VWGH:1993:1990070105.X01`): »wird nach § 31 Abs 2 WRG jeder, dessen Anlagen, Maßnahmen oder Unterlassungen eine Einwirkung auf Gewässer herbeiführen können, bereits bei Eintritt einer Gefahr einer Gewässerverunreinigung zu einem bestimmten Handeln verpflichtet und zwar ohne Rücksicht darauf, ob die eingetretene Gefährdung verschuldet oder unverschuldet war« Deshalb hat die Pflicht nach Abs 2 im Modell keinen Parameter für Verschulden (`wrg_pflichtOhneVerschulden`).
* **§ 31 Abs 2, VwGH Ra 2022/07/0079** (19. 4. 2023, `ECLI:AT:VWGH:2023:RA2022070079.L02`): »Im letzteren Fall ist die Bezirksverwaltungsbehörde zu verständigen, im Fall einer Gefahr im Verzug hingegen der Bürgermeister oder die nächste Dienststelle des öffentlichen Sicherheitsdienstes« Das Modell rechnet die Verständigung nach der Dringlichkeit; ebenso VwGH 2001/07/0005.
* **§ 31 Abs 1, VwGH 93/07/0075** (29. 6. 1995, `ECLI:AT:VWGH:1995:1993070075.X01`): Zur Sorgfalt des Inhabers eines Gewerbebetriebs bei der Kontrolle seiner Angestellten (alte Fassung); Sorgfalt ist eine Wertung.
* **§ 31 Abs 2, OGH RS0082486** (`ECLI:AT:OGH0002:1987:RS0082486`): »dass derjenige zu Maßnahmen verpflichtet ist und von der Behörde dazu verhalten werden kann, der die durch ihn herbeigeführte Gefahr beherrscht« Wer die Gefahr beherrscht, ist eine Eingabe.
* **§ 31 Abs 2, OGH RS0082530** (`ECLI:AT:OGH0002:1986:RS0082530`): »Es können auch mehrere Personen, wie der Eigentümer des Unternehmens und der Werkunternehmer, der auf dem Betriebsgelände Arbeiten ausführt, unabhängig voneinander zu Maßnahmen nach § 31 Abs 2 WRG verpflichtet sein.« Das Modell prüft je eine Person.
* **§ 31 Abs 1, OGH RS0108332** (`ECLI:AT:OGH0002:1997:RS0108332`): »Als Anlagenbetreiber ist derjenige anzusehen, der die wirtschaftliche Verfügungsmacht über die Anlage hat und auf dessen Rechnung sie betrieben wird« Zum Verpflichteten.
* **§ 31, OGH RS0027568** (`ECLI:AT:OGH0002:1982:RS0027568`): »Jedermann ist normativ zur Gewässerreinhaltung verpflichtet.« Haftung bei Verschulden; Schadenersatz ist nicht gerechnet.
* **§ 31, OGH RS0115966** (`ECLI:AT:OGH0002:2001:RS0115966`): »Eine Haftung nach dem Wasserrechtsgesetz setzt der Eintritt einer verbotenen Gewässerverunreinigung nicht voraus.« Die Gefahr genügt, wie im Modell.
* **§ 31 Abs 1 und 4, VwGH Ro 2014/07/0025** (28. 5. 2015, `ECLI:AT:VWGH:2015:RO2014070025.J00`, vermietete Ölfeuerung): »Als Anlagenbetreiber ist derjenige anzusehen, der die wirtschaftliche Verfügungsgewalt über die Anlage hat und auf dessen Rechnung sie betrieben wird« und »Der Grundeigentümer kann jedoch, wenn er nicht selbst der Verpflichtete im Sinne des § 31 Abs. 1 WRG 1959 ist«. Wer die Anlage selbst betreibt oder selbst etwas unterlässt, ist Verpflichteter und nicht nur subsidiär Haftender; das ist eine Eingabe.
* **§ 31 Abs 3, VwGH 2009/07/0110** (26. 1. 2011, `ECLI:AT:VWGH:2011:2009070110.X01`): »§ 31 Abs 3 erster Satz WRG 1959 sieht zwei Instrumente zur Vermeidung einer Gewässerverunreinigung vor, nämlich einerseits die Erlassung eines Bescheids und andererseits - bei Gefahr im Verzug - die Ausübung unmittelbarer behördlicher Befehls- und Zwangsgewalt« Entspricht `eingreifen`. Welche Alternative zu wählen ist, hängt von den Umständen ab (VwGH 2002/07/0011, `ECLI:AT:VWGH:2005:2002070011.X02`).
* **§ 31 Abs 3, VwGH 2004/07/0053** (22. 4. 2004, `ECLI:AT:VWGH:2004:2004070053.X01`): »Liegt keine Gefahr im Verzug vor, hat die Behörde die erforderlichen Maßnahmen mit Bescheid aufzutragen« Entspricht `eingreifen`.
* **§ 31 Abs 3 Satz 2, VwGH 95/07/0107** (21. 9. 1995, `ECLI:AT:VWGH:1995:1995070107.X02`): »Angelegenheiten des Wasserrechtsgesetzes zählen nicht zum eigenen Wirkungsbereich einer Gemeinde« Zum Rechtsschutz gegen die Anordnung des Bürgermeisters, nicht gerechnet.
* **§ 31 Abs 3, OGH RS0110310** (`ECLI:AT:OGH0002:1998:RS0110310`): »Bei der Durchführung der erforderlichen Sofortmaßnahmen nach § 31 Abs 3 WRG handelt es sich um einen Anwendungsfall der Ausübung unmittelbarer behördlicher Befehlsgewalt und Zwangsgewalt.« Rechtsnatur, nicht gerechnet; ebenso RS0053659 (`ECLI:AT:OGH0002:1986:RS0053659`).
* **§ 31 Abs 3, OGH RS0110307** (`ECLI:AT:OGH0002:1998:RS0110307`): »wird der im § 31 Abs 3 WRG normierte öffentlich-rechtliche Anspruch auf Rückersatz der Kosten nicht zu einem zivilrechtlichen Anspruch« Verjährung des Kostenersatzes ist nicht gerechnet. Zum Ersatz durch Dritte nach § 1042 ABGB siehe auch RS0020131 (`ECLI:AT:OGH0002:1986:RS0020131`).
* **§ 31 Abs 3 und § 72, OGH RS0129070** (`ECLI:AT:OGH0002:2013:RS0129070`): »Somit trifft auch den Liegenschaftseigentümer eine Verpflichtung zur Duldung von gemäß § 31 Abs 3 WRG angeordneten Maßnahmen.« Zu § 72 siehe `duldungDritterBeiMassnahmen`.
* **§ 31 Abs 4, OGH RS0123498** (`ECLI:AT:OGH0002:2008:RS0123498`): »so tritt die subsidiäre Haftung des Liegenschaftseigentümers (bzw dessen Rechtsnachfolgers) gemäß § 31 Abs 4 WRG erst ein, wenn alle (primär) Verpflichteten nicht herangezogen werden können.« Die Eingabe `Angaben.primaerHeranziehbar` meint: irgendein primär Verpflichteter.
* **§ 31 Abs 4, VwGH Ro 2014/07/0105** (29. 1. 2015, `ECLI:AT:VWGH:2015:RO2014070105.J03`): »Die subsidiäre Haftung des ursprünglichen Liegenschaftseigentümers nach § 31 Abs 4 WRG 1959 endet, wenn das Liegenschaftseigentum an einen Rechtsnachfolger übergeht.« Deshalb ist der frühere Eigentümer ausgeschlossen (`wrg_frueherer_nie`); ebenso VwGH 2013/07/0164 (`ECLI:AT:VWGH:2014:2013070164.X04`).
* **§ 31 Abs 3 bis 6, VwGH 2002/07/0043** (27. 6. 2002, `ECLI:AT:VWGH:2002:2002070043.X01`): »kann nur auf Grund der im Zeitpunkt der Erlassung des Auftrages gegebenen Sach- und Rechtslage ergehen.« Maßgeblich ist der Stand bei der Auftragserteilung.
* **§ 31 Abs 4, VwGH 2001/07/0105** (21. 1. 2003, `ECLI:AT:VWGH:2003:2001070105.X01`): Ehemalige Gesellschafter einer nicht mehr bestehenden Gesellschaft sind nicht Verpflichtete; an ihrer Stelle kommt der Liegenschaftseigentümer in Betracht (alte Fassung).
* **§ 138 Abs 4 (gleiche Wortfolge), VwGH 2000/07/0064** (21. 3. 2002, `ECLI:AT:VWGH:2002:2000070064.X06`): »unterlässt er es zumutbare Abwehrmaßnahmen zu setzen« Zur Duldung; anderes Recht (§ 138), hier als Anhalt.
* Ohne Beitrag zu § 31: RS0128268 (Gerichte binden an die Entscheidung der Behörde über den Kostenersatz nach § 117), VwGH Ra 2014/07/0077 (Prüfumfang des Verwaltungsgerichts), VfGH B414/82 (`ECLI:AT:VFGH:1983:B414.1982`, keine Bedenken gegen § 31 Abs 3) und KI2/2015 (`ECLI:AT:VFGH:2015:KI2.2015`, Kompetenzkonflikt).

## Spannungen

### Kenntnis allein macht den Nachfolger nach dem OGH nicht stets haftbar
**Art:** Höchstgericht

**Stellen:** § 31 Abs 4 Satz 2 WRG, OGH 1 Ob 65/08b

**Wortlaut:** § 31 Abs 4 Satz 2 „Dies gilt auch für Rechtsnachfolger des Liegenschaftseigentümers, wenn sie von den Anlagen oder Maßnahmen, von denen die Gefahr ausgeht, Kenntnis hatten oder bei gehöriger Aufmerksamkeit Kenntnis haben mußten.“ (`NOR40036028`)

**Rechtsprechung:** OGH 1 Ob 65/08b, 6. 5. 2008 (`ECLI:AT:OGH0002:2008:0010OB00065.08B.0506.000`): »ist die Bestimmung des § 31 Abs 4 letzter Satz WRG, die die Haftung des Rechtsnachfolgers des Liegenschaftseigentümers regelt, höchst unklar.« Unklar sei auch, ob der Rechtsvorgänger haftbar gewesen sein müsse und auf welchen Zeitpunkt sich die Kenntnis bezieht. Aus dem Gesetzeszweck ergebe sich »gerade nicht, dass ein Rechtsnachfolger im Liegenschaftseigentum stets und schon allein deshalb für die Kosten notwendiger behördlicher Sanierungsmaßnahmen haften soll, weil er - zu welchem Zeitpunkt auch immer - von den gefährlichen Maßnahmen oder Anlagen Kenntnis gehabt hat.«

**Modell:** Bei Kenntnis gibt `WRG.Verunreinigung31.eigentuemerHaftung` nur dann ‚kann‘ aus, wenn auch beim Vorgänger die Voraussetzungen des Satzes 1 vorlagen; sonst offen. Ein Kann ist Ermessen.

### Der VwGH hält die Nachfolgerhaftung beim AWG für unbeschränkt, auch bei Altlasten
**Art:** Analogie

**Stellen:** § 31 Abs 4 Satz 2 und Abs 6 WRG, VwGH 2013/07/0164

**Wortlaut:** § 31 Abs 6 Satz 1 „Abs. 4 ist auf Anlagen Maßnahmen oder Unterlassungen, die vor dem 1. Juli 1990 entstanden sind oder gesetzt wurden, mit der Maßgabe anzuwenden, daß der Liegenschaftseigentümer nur zu Leistungen nach Abs. 3 herangezogen werden kann, wenn er die Anlagen, Maßnahmen oder Unterlassungen, welche die Gewässerverunreinigung verursachen, auf eigenem Boden ausdrücklich gestattet und daraus in Form einer Vergütung für die Inanspruchnahme seines Eigentums einen Vorteil gezogen hat.“ (`NOR40036028`)

**Rechtsprechung:** VwGH 2013/07/0164, 20. 2. 2014 (`ECLI:AT:VWGH:2014:2013070164.X00`), zu § 74 AWG 2002: »Hingegen ist es keine Voraussetzung für die Haftung des Rechtsnachfolgers, dass er einen Vorteil im Sinne des Abs. 3 erlangt hat. Seine Haftung ist auch nicht beschränkt.« Zum Wasserrecht: »Die §§ 31 Abs. 4 und 138 Abs. 4 WRG 1959 weisen in Bezug auf die subsidiäre Liegenschaftseigentümerhaftung eine dem § 74 AWG 2002 vergleichbare gesetzliche Regelung auf.«

**Modell:** Für Nachfolger in Altfällen mit Kenntnis bleibt `WRG.Verunreinigung31.eigentuemerHaftung` offen, ohne Kenntnis haftet die Person nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 31 Abs 4 Satz 1: muss auch nach einer Zustimmung die Abwehr unterlassen sein?** „zugestimmt oder sie freiwillig geduldet und ihm zumutbare Abwehrmaßnahmen unterlassen hat“ lässt sich lesen als Zustimmung oder (Duldung und Unterlassen) oder als (Zustimmung oder Duldung) und Unterlassen. Das Modell rechnet beide und gibt offen aus, wenn sie auseinandergehen (Zustimmung ohne unterlassene Abwehr).

## Annahmen

* „Gefahr im Verzug ist jedenfalls gegeben, wenn eine Wasserversorgung gefährdet ist“ (Abs 3 Satz 3) wird auch auf die Verständigung nach Abs 2 angewendet.
* Die Pflicht nach Abs 2 trifft die nach Abs 1 verpflichtete Person; wer das bei mehreren ist, entscheidet die Eingabe.
* Bei Altfällen (vor 1. Juli 1990) müssen die Voraussetzungen des Abs 4 und die zusätzlichen des Abs 6 erfüllt sein („Abs. 4 ist … mit der Maßgabe anzuwenden“); der Eigentümer haftet nur für Leistungen nach Abs 3 bis zur Grenze des Abs 6 Satz 2. Für Rechtsnachfolger in Altfällen ist offen.
* Ein fehlender Entstehungstag heißt: nicht bekannt, ob vor oder nach dem 1. Juli 1990.

## Befunde

* **Pflicht schon bei Gefahr (`wrg_pflichtOhneVerschulden`):** Wer die Gefahr einer Verunreinigung durch eigene Anlagen oder Verhalten herbeiführen kann, muss bei Eintritt der Gefahr handeln, auch ohne Verschulden.
* **Verständigung (`wrg_verstaendigung_beide_wege`):** Ohne Gefahr im Verzug an die Bezirksverwaltungsbehörde, sonst an den Bürgermeister oder die nächste Polizeidienststelle.
* **Eigentümer nur ersatzweise (`wrg_eigentuemer_nur_subsidiaer`):** Solange ein primär Verpflichteter herangezogen werden kann, haftet der Liegenschaftseigentümer nicht.
* **Altfälle begrenzt (`wrg_altfall_grenze`):** Auf die übliche Vergütung hinaus gibt es keine Haftung; bei einer Vergütung von 500 000 Cent und üblicher von 300 000 Cent liegt die Grenze bei 200 000 Cent.

## Nicht modelliert

* Die Betriebsanweisung für Tankfahrzeuge (Inhalt der Sofortmaßnahmen), die Verständigungspflichten der StVO, Schadenersatz und Verjährung.
* @nicht-modelliert p31/abs2/satz3: andere Verständigungs- und Hilfeleistungspflichten bleiben unberührt, ohne eigene Regel
* @nicht-modelliert p31/abs3a: Umwidmung von Anordnungen in Katastrophenschutzanordnungen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 31 WRG: Sorgfalt, Verständigung, Tankfahrzeugunfall, Anordnung und Bürgermeister, subsidiäre Haftung des Liegenschaftseigentümers, Altfälle vor 1. Juli 1990, VwGH 90/07/0105, OGH RS0123498 | `wrg_verstaendigung_beide_wege`, `wrg_eigentuemer_nur_subsidiaer`, `wrg_altfall_grenze`

namespace AustrianLawLean.WRG.Verunreinigung31

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gilt die gelesene Fassung. -/
def stand : Datum := ⟨2002, 10, 5⟩

/-- Ab diesem Tag gilt für neu entstandene Anlagen keine Beschränkung nach Abs 6. -/
def altfallStichtag : Datum := ⟨1990, 7, 1⟩

/-- Der Sorgfaltsmaßstab des Abs 1. -/
inductive Massstab where
  /-- § 1297 ABGB. -/
  | p1297
  /-- § 1299 ABGB, zutreffendenfalls (Sachkundige). -/
  | p1299
  deriving DecidableEq, Repr

/-- § 31 Abs 1 WRG: der Maßstab der Sorgfalt; § 1299 ABGB, wo er zutrifft. -/
def sorgfaltsmassstab (sachverstaendigePerson : Bool) : Massstab :=
  if sachverstaendigePerson then .p1299 else .p1297

/-- § 31 Abs 1 WRG: die Verunreinigung, die zu vermeiden ist: sie läuft § 30 zuwider und ist nicht durch eine Bewilligung gedeckt (beides).
    @key p31/abs1 -/
def zuVermeiden (einwirkungMoeglich laeuftParagraf30Zuwider durchBewilligungGedeckt : Wertung) : Wertung :=
  einwirkungMoeglich.und (laeuftParagraf30Zuwider.und durchBewilligungGedeckt.nicht)

/-- § 31 Abs 3 Satz 3 WRG: Gefahr im Verzug, wenn eine Wasserversorgung gefährdet ist, sonst nach der Dringlichkeit.
    @key p31/abs3/satz3 -/
def gefahrImVerzug (wasserversorgungGefaehrdet sonstDringend : Wertung) : Wertung :=
  wasserversorgungGefaehrdet.oder sonstDringend

/-- Wen die verpflichtete Person verständigen muss. -/
inductive Verstaendigung where
  /-- Keine Pflicht nach Abs 2: keine Gefahr einer Verunreinigung oder die Person ist nicht verpflichtet. -/
  | keineNachAbs2
  | bezirksverwaltungsbehoerde
  /-- Bürgermeister oder nächste Dienststelle des öffentlichen Sicherheitsdienstes. -/
  | buergermeisterOderPolizei
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 1 WRG: Muss die Person die erforderlichen Maßnahmen treffen? Wer eine Einwirkung herbeiführen kann (Abs 1), bei eingetretener Gefahr. Ein Verschulden ist nicht verlangt. -/
def massnahmenpflicht (tag : Datum) (einwirkungMoeglich gefahrEingetreten : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none else some (einwirkungMoeglich.und gefahrEingetreten)

/-- § 31 Abs 2 Satz 1 WRG: die Verständigung.
    @key p31/abs2/satz1 -/
def verstaendigung (tag : Datum) (einwirkungMoeglich gefahrEingetreten imVerzug : Wertung) : Option Verstaendigung :=
  if Datum.lt tag stand then none
  else some (match einwirkungMoeglich.und gefahrEingetreten with
    | .nein => .keineNachAbs2
    | .offen => .offen
    | .ja => match imVerzug with
      | .ja => .buergermeisterOderPolizei
      | .nein => .bezirksverwaltungsbehoerde
      | .offen => .offen)

/-- Wer beim Tankfahrzeugunfall was tun muss. -/
structure Tankunfallpflichten where
  /-- Sofortmaßnahmen: der Lenker. -/
  lenker : Wertung
  /-- Sofortmaßnahmen: auch der Beifahrer. -/
  beifahrer : Wertung
  /-- Weitere Maßnahmen: der Halter. -/
  halterWeitere : Wertung
  deriving DecidableEq, Repr

/-- § 31 Abs 2 Satz 2 und 4 WRG: Lenker immer, Beifahrer nur wenn der Lenker nicht oder nicht allein in der Lage ist; Halter für weitere erforderliche Maßnahmen.
    @key p31/abs2/satz2
    @key p31/abs2/satz4 -/
def tankunfall (tag : Datum) (lenkerAlleinFaehig beifahrerVorhanden weitereErforderlich : Wertung) : Option Tankunfallpflichten :=
  if Datum.lt tag stand then none
  else some { lenker := .ja, beifahrer := beifahrerVorhanden.und lenkerAlleinFaehig.nicht, halterWeitere := weitereErforderlich }

/-- Wie die Wasserrechtsbehörde eingreift. -/
inductive Eingriff where
  /-- Die Maßnahmen werden rechtzeitig getroffen: kein Eingreifen nach Abs 3 Satz 1. -/
  | keiner
  /-- Der unmittelbare Werksbereich eines Bergbaues ist betroffen. -/
  | ausgenommenBergbau
  /-- Auftrag an den Verpflichteten (Bescheid). -/
  | auftrag
  /-- Unmittelbare Anordnung bei Gefahr im Verzug, nötigenfalls Durchführung gegen Kostenersatz. -/
  | unmittelbareAnordnung
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 3 Satz 1 WRG: Werden die Maßnahmen nicht oder nicht rechtzeitig getroffen, trägt die Behörde auf oder ordnet bei Gefahr im Verzug unmittelbar an.
    @key p31/abs3/satz1 -/
def eingreifen (tag : Datum) (rechtzeitigGetroffen : Wertung) (werksbereichBergbau : Bool) (imVerzug : Wertung) : Option Eingriff :=
  if Datum.lt tag stand then none
  else some (match rechtzeitigGetroffen with
    | .ja => .keiner
    | .offen => .offen
    | .nein =>
        if werksbereichBergbau then .ausgenommenBergbau
        else match imVerzug with
          | .ja => .unmittelbareAnordnung
          | .nein => .auftrag
          | .offen => .offen)

/-- § 31 Abs 3 Satz 2 WRG: Der Bürgermeister darf anordnen, wenn wegen Gefahr im Verzug nicht auf die Wasserrechtsbehörde gewartet werden kann und keine dem Bergrecht unterliegende Anlage betroffen ist.
    @key p31/abs3/satz2 -/
def buergermeisterBefugt (tag : Datum) (imVerzug anordnungNichtAbwartbar : Wertung) (bergrechtsanlage : Bool) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (if bergrechtsanlage then .nein else imVerzug.und anordnungNichtAbwartbar)

/-- § 31 Abs 5 Satz 1 WRG: die Bewilligungsfrage für Maßnahmen. -/
inductive Bewilligungsfrage where
  /-- Keine Bewilligung nach Wasserrecht oder anderen Vorschriften nötig. -/
  | keineNoetig
  /-- Abs 5 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 31 Abs 5 Satz 1 WRG: Maßnahmen auf behördliche Anordnung oder Auftrag nach Abs 3 oder 4 brauchen keine Bewilligung.
    @key p31/abs5/satz1 -/
def massnahmeBewilligung (tag : Datum) (angeordnetNachAbs3oder4 : Bool) : Option Bewilligungsfrage :=
  if Datum.lt tag stand then none else some (if angeordnetNachAbs3oder4 then .keineNoetig else .nichtGeregelt)

/-- § 31 Abs 5 Satz 2 WRG: Soweit angeordnete oder aufgetragene Maßnahmen Rechte Dritter berühren, gilt § 72 (`ErloeschenBetreten70.duldung72` mit dem Zweck lit e, behördlich angeordnet).
    `none`: die Maßnahme ist nicht angeordnet (dann regelt Abs 5 nichts) oder der Tag liegt vor der gelesenen Fassung des § 72.
    @key p31/abs5/satz2 -/
def duldungDritterBeiMassnahmen (tag : Datum) (angeordnetNachAbs3oder4 : Bool) (wer : ErloeschenBetreten70.Verpflichteter) (was : ErloeschenBetreten70.Handlung72)
    (unbedingtNotwendig : Wertung) (dauerndOderSubstanz : Bool) (ueberwiegendeVorteile : Wertung) : Option Wertung :=
  if Datum.lt tag ErloeschenBetreten70.fassung72 || !angeordnetNachAbs3oder4 then none
  else some (ErloeschenBetreten70.duldung72 .verunreinigungBekaempfen wer was unbedingtNotwendig dauerndOderSubstanz true ueberwiegendeVorteile)

/-- Die Person, gegen die der Anspruch nach Abs 4 gerichtet wird. -/
inductive Person where
  /-- Die jetzige Eigentümerin oder der jetzige Eigentümer, der selbst den Anlagen zugestimmt oder sie geduldet haben kann. -/
  | eigentuemer
  /-- Rechtsnachfolger: `kenntnis`: Kenntnis oder bei gehöriger Aufmerksamkeit Kenntnis müssen; `vorgaengerErfuellte`: Voraussetzungen des Satzes 1 beim Vorgänger. -/
  | rechtsnachfolger (kenntnis vorgaengerErfuellte : Wertung)
  /-- Früherer Eigentümer (Eigentum übergegangen). -/
  | frueherer

/-- Die Angaben zur Haftung nach Abs 4 und 6. -/
structure Angaben where
  /-- Kann ein primär Verpflichteter nach Abs 3 beauftragt oder zum Kostenersatz herangezogen werden? -/
  primaerHeranziehbar : Wertung
  zugestimmt : Wertung
  freiwilligGeduldet : Wertung
  zumutbareAbwehrUnterlassen : Wertung
  /-- Altfall (Abs 6): auf eigenem Boden ausdrücklich gestattet und daraus durch eine Vergütung einen Vorteil gezogen. -/
  aufEigenemBodenAusdruecklichGestattet : Wertung
  vorteilDurchVerguetung : Wertung

/-- Die Haftung: kann herangezogen werden (Ermessen), nicht, oder offen. -/
inductive Haftung where
  /-- Kann herangezogen werden. -/
  | kann
  /-- Kann herangezogen werden, aber nur für Leistungen nach Abs 3 bis zur Grenze des Abs 6 (Altfall). -/
  | kannBegrenzt
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzung des Abs 4 Satz 1 in beiden Lesarten: Zustimmung oder (Duldung und Unterlassen) gegenüber (Zustimmung oder Duldung) und Unterlassen; nur bei Übereinstimmung entschieden.
    @key p31/abs4/satz1 -/
def voraussetzungAbs4 (a : Angaben) : Wertung :=
  let lesartA := a.zugestimmt.oder (a.freiwilligGeduldet.und a.zumutbareAbwehrUnterlassen)
  let lesartB := (a.zugestimmt.oder a.freiwilligGeduldet).und a.zumutbareAbwehrUnterlassen
  if lesartA = lesartB then lesartA else .offen

/-- Aus einer Wertung die Haftung. -/
def haftungAus (begrenzt : Bool) : Wertung → Haftung
  | .ja => if begrenzt then .kannBegrenzt else .kann
  | .nein => .nicht
  | .offen => .offen

/-- § 31 Abs 4 und 6 WRG für neu entstandene (`alt = false`) oder alte Anlagen (`alt = true`): Subsidiarität und die Voraussetzungen der Person.
    @key p31/abs4/satz2
    @key p31/abs6/satz1 -/
def haftungNach (alt : Bool) (p : Person) (a : Angaben) : Haftung :=
  if a.primaerHeranziehbar = .ja then .nicht
  else
    let subsidiaer := a.primaerHeranziehbar.nicht
    let altBedingungen : Wertung := if alt then a.aufEigenemBodenAusdruecklichGestattet.und a.vorteilDurchVerguetung else .ja
    match p with
    | .frueherer => .nicht
    | .eigentuemer => haftungAus alt (subsidiaer.und ((voraussetzungAbs4 a).und altBedingungen))
    | .rechtsnachfolger k v =>
        let ohneVorgaenger := haftungAus alt (subsidiaer.und k)
        let mitVorgaenger := haftungAus alt (subsidiaer.und (k.und v))
        if alt then (if ohneVorgaenger = .nicht then .nicht else .offen)
        else if ohneVorgaenger = mitVorgaenger then ohneVorgaenger else .offen

/-- § 31 Abs 4 und 6 WRG: Kann an Stelle des Verpflichteten die Liegenschaftseigentümerin oder der Rechtsnachfolger herangezogen werden? `entstehung`: Tag, an dem die Anlage entstand oder die Maßnahme
    gesetzt wurde (`none`: unbekannt, dann nur bei Übereinstimmung). -/
def eigentuemerHaftung (tag : Datum) (entstehung : Option Datum) (p : Person) (a : Angaben) : Option Haftung :=
  if Datum.lt tag stand then none
  else some (match entstehung with
    | some d => haftungNach (Datum.lt d altfallStichtag) p a
    | none => if haftungNach true p a = haftungNach false p a then haftungNach true p a else .offen)

/-- § 31 Abs 6 Satz 2 und 3 WRG: die Grenze der Leistungspflicht in Cent: der Wert des Vorteils, der die übliche Vergütung überstieg; ist diese nicht vergleichsweise feststellbar, tritt der
    Wert des Nutzungsentganges und der sonstigen Nachteile an ihre Stelle.
    @key p31/abs6/satz2
    @key p31/abs6/satz3 -/
def leistungsgrenzeCent (vorteilCent : Nat) (uebliche : Option Nat) (entgangUndNachteileCent : Nat) : Nat :=
  vorteilCent - uebliche.getD entgangUndNachteileCent

/-- Höchstbetrag, den die Eigentümerin im Altfall tragen muss. -/
def altfallLeistungCent (kostenCent grenzeCent : Nat) : Nat := Nat.min kostenCent grenzeCent

/-- Ohne Gefahr im Verzug an die Bezirksverwaltungsbehörde, mit ihr an den Bürgermeister oder die Polizei; eine gefährdete Wasserversorgung ist jedenfalls Gefahr im Verzug. -/
theorem wrg_verstaendigung_beide_wege :
    verstaendigung stand .ja .ja .nein = some .bezirksverwaltungsbehoerde ∧ verstaendigung stand .ja .ja .ja = some .buergermeisterOderPolizei ∧
    verstaendigung stand .ja .ja .offen = some .offen ∧ verstaendigung stand .ja .nein .ja = some .keineNachAbs2 ∧ verstaendigung stand .nein .ja .ja = some .keineNachAbs2 ∧
    verstaendigung stand .offen .ja .ja = some .offen ∧ gefahrImVerzug .ja .nein = .ja ∧ gefahrImVerzug .nein .nein = .nein ∧ gefahrImVerzug .nein .ja = .ja ∧
    verstaendigung ⟨2002, 10, 4⟩ .ja .ja .nein = none := by decide

/-- Die Pflicht zum Handeln entsteht mit der Gefahr, ohne dass ein Verschulden gefragt wird; die Sorgfalt nach Abs 1 ist eine andere Frage. -/
theorem wrg_pflichtOhneVerschulden :
    massnahmenpflicht stand .ja .ja = some .ja ∧ massnahmenpflicht stand .ja .nein = some .nein ∧ massnahmenpflicht stand .nein .ja = some .nein ∧
    massnahmenpflicht ⟨2002, 10, 4⟩ .ja .ja = none ∧ sorgfaltsmassstab false = .p1297 ∧ sorgfaltsmassstab true = .p1299 := by decide

/-- Zu vermeiden ist nur die Verunreinigung, die § 30 zuwiderläuft und nicht bewilligt ist. -/
theorem wrg_zuVermeiden_faelle :
    zuVermeiden .ja .ja .nein = .ja ∧ zuVermeiden .ja .ja .ja = .nein ∧ zuVermeiden .ja .nein .nein = .nein ∧ zuVermeiden .nein .ja .nein = .nein ∧
    zuVermeiden .ja .offen .nein = .offen := by decide

/-- § 31 Abs 2 Satz 2 und 4: Lenker immer, Beifahrer nur, wenn der Lenker nicht allein kann und ein Beifahrer da ist, der Halter nur bei weiteren Maßnahmen. -/
theorem wrg_tankunfall_beifahrer_und_halter :
    tankunfall stand .ja .ja .nein = some ⟨.ja, .nein, .nein⟩ ∧ tankunfall stand .nein .ja .ja = some ⟨.ja, .ja, .ja⟩ ∧
    tankunfall stand .nein .nein .nein = some ⟨.ja, .nein, .nein⟩ ∧ tankunfall ⟨2002, 10, 4⟩ .nein .ja .ja = none := by decide

/-- § 31 Abs 3 Satz 1: je nach rechtzeitigem Handeln, Bergbau und Dringlichkeit. -/
theorem wrg_eingreifen_faelle :
    eingreifen stand .ja false .ja = some .keiner ∧ eingreifen stand .nein false .nein = some .auftrag ∧ eingreifen stand .nein false .ja = some .unmittelbareAnordnung ∧
    eingreifen stand .nein true .ja = some .ausgenommenBergbau ∧ eingreifen stand .nein false .offen = some .offen ∧ eingreifen stand .offen false .ja = some .offen ∧
    eingreifen ⟨2002, 10, 4⟩ .nein false .ja = none := by decide

/-- § 31 Abs 3 Satz 2: nur bei Gefahr im Verzug, wenn nicht abgewartet werden kann und kein Bergrecht betroffen ist. -/
theorem wrg_buergermeister_faelle :
    buergermeisterBefugt stand .ja .ja false = some .ja ∧ buergermeisterBefugt stand .ja .nein false = some .nein ∧ buergermeisterBefugt stand .nein .ja false = some .nein ∧
    buergermeisterBefugt stand .ja .ja true = some .nein ∧ buergermeisterBefugt ⟨2002, 10, 4⟩ .ja .ja false = none := by decide

/-- Beispielangaben: nichts erfüllt, außer was genannt wird. -/
def beispiel (primaer zu geduldet unterlassen gestattet vorteil : Wertung) : Angaben :=
  { primaerHeranziehbar := primaer, zugestimmt := zu, freiwilligGeduldet := geduldet, zumutbareAbwehrUnterlassen := unterlassen,
    aufEigenemBodenAusdruecklichGestattet := gestattet, vorteilDurchVerguetung := vorteil }

/-- § 31 Abs 4: ersatzweise nach Zustimmung mit Unterlassen oder Duldung mit Unterlassen; Zustimmung ohne Unterlassen ist offen; solange ein Verpflichteter greifbar ist, nie. -/
theorem wrg_eigentuemer_nur_subsidiaer :
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .ja .nein .ja .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .nein .ja .ja .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .ja .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .nein .ja .nein .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .nein .nein .ja .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .offen .ja .ja .ja .ja .ja) = some .offen ∧
    eigentuemerHaftung ⟨2002, 10, 4⟩ (some ⟨2010, 1, 1⟩) .eigentuemer (beispiel .nein .ja .nein .ja .nein .nein) = none := by decide

/-- Rechtsnachfolger: Kenntnis genügt nicht sicher, ohne Kenntnis nie, bei beiden sicher; der frühere Eigentümer nie. -/
theorem wrg_frueherer_nie :
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) (.rechtsnachfolger .ja .ja) (beispiel .nein .nein .nein .nein .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) (.rechtsnachfolger .ja .nein) (beispiel .nein .nein .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) (.rechtsnachfolger .nein .ja) (beispiel .nein .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) (.rechtsnachfolger .ja .ja) (beispiel .ja .ja .ja .ja .ja .ja) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨2010, 1, 1⟩) .frueherer (beispiel .nein .ja .ja .ja .ja .ja) = some .nicht := by decide

/-- Altfälle vor dem 1. Juli 1990 brauchen ausdrückliche Gestattung und Vorteil; der Stichtag selbst ist kein Altfall; bei unbekanntem Entstehungstag zählt nur, worin beide übereinstimmen. -/
theorem wrg_altfall_stichtag :
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) .eigentuemer (beispiel .nein .ja .nein .ja .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨1990, 7, 1⟩) .eigentuemer (beispiel .nein .ja .nein .ja .nein .nein) = some .kann ∧
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) .eigentuemer (beispiel .nein .ja .nein .ja .ja .ja) = some .kannBegrenzt ∧
    eigentuemerHaftung stand none .eigentuemer (beispiel .nein .ja .nein .ja .ja .ja) = some .offen ∧
    eigentuemerHaftung stand none .eigentuemer (beispiel .nein .nein .nein .nein .nein .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) (.rechtsnachfolger .ja .ja) (beispiel .nein .nein .nein .nein .nein .nein) = some .offen ∧
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) (.rechtsnachfolger .nein .ja) (beispiel .nein .nein .nein .nein .nein .nein) = some .nicht := by decide

/-- § 31 Abs 6 Satz 2 und 3: Vorteil 500 000 Cent, übliche Vergütung 300 000 Cent: Grenze 200 000; höchstens die Kosten; nicht feststellbare Vergütung nach Entgang und Nachteilen; Vorteil bis
    zur üblichen Vergütung: nichts. -/
theorem wrg_altfall_grenze :
    leistungsgrenzeCent 500000 (some 300000) 999999 = 200000 ∧ leistungsgrenzeCent 500000 none 400000 = 100000 ∧ leistungsgrenzeCent 300000 (some 300000) 0 = 0 ∧
    altfallLeistungCent 900000 (leistungsgrenzeCent 500000 (some 300000) 0) = 200000 ∧ altfallLeistungCent 150000 200000 = 150000 := by decide

/-- § 31 Abs 5 Satz 2: Bei angeordneten Maßnahmen dulden Dritte nach § 72; ein dauernder Eingriff braucht überwiegende Vorteile. -/
theorem wrg_dritte_dulden_nach_72 :
    duldungDritterBeiMassnahmen ⟨2026, 1, 1⟩ true .grundeigentuemer .betretenBenutzen .ja false .nein = some .ja ∧
    duldungDritterBeiMassnahmen ⟨2026, 1, 1⟩ true .grundeigentuemer .betretenBenutzen .ja true .ja = some .ja ∧
    duldungDritterBeiMassnahmen ⟨2026, 1, 1⟩ true .grundeigentuemer .betretenBenutzen .ja true .nein = some .nein ∧
    duldungDritterBeiMassnahmen ⟨2026, 1, 1⟩ false .grundeigentuemer .betretenBenutzen .ja false .nein = none ∧
    duldungDritterBeiMassnahmen ⟨2003, 12, 21⟩ true .grundeigentuemer .betretenBenutzen .ja false .nein = none ∧
    duldungDritterBeiMassnahmen ⟨2003, 12, 22⟩ true .grundeigentuemer .betretenBenutzen .ja false .nein = some .ja := by decide

/-- § 31 Abs 5 Satz 1: nur angeordnete oder aufgetragene Maßnahmen sind ausdrücklich bewilligungsfrei. -/
theorem wrg_bewilligungsfrei_nur_angeordnet :
    massnahmeBewilligung stand true = some .keineNoetig ∧ massnahmeBewilligung stand false = some .nichtGeregelt ∧ massnahmeBewilligung ⟨2002, 10, 4⟩ true = none := by decide

/-- Die Fassung gilt ab dem 5. Oktober 2002; im Altfall braucht es Gestattung und Vorteil, eines allein genügt nicht. -/
theorem wrg_sorge_fassungstag_und_altfall :
    massnahmenpflicht ⟨2002, 10, 5⟩ .ja .ja = some .ja ∧ massnahmenpflicht ⟨2002, 10, 4⟩ .ja .ja = none ∧
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) .eigentuemer (beispiel .nein .ja .nein .ja .ja .nein) = some .nicht ∧
    eigentuemerHaftung stand (some ⟨1990, 6, 30⟩) .eigentuemer (beispiel .nein .ja .nein .ja .nein .ja) = some .nicht := by decide

end AustrianLawLean.WRG.Verunreinigung31
