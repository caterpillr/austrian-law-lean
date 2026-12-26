import AustrianLawLean.VersG.Begriff
import AustrianLawLean.VersG.Anzeige

/-!
# Verkehrsfremde Straßenbenützung: Bewilligung, Versammlung, Meinungsäußerung (§§ 82, 83, 86, 99 StVO 1960)

Fassung: RIS, 6. Dezember 2026, CC BY 4.0. StVO 1960 (BGBl. Nr. 159/1960): § 82 (`NOR12155433`), § 83
(`NOR40193330`), § 86 (`NOR12146681`), § 99 (`NOR40280099`).

Zitate:
* **§ 82 Abs 1 StVO:** „Für die Benützung von Straßen einschließlich des darüber befindlichen, für die
  Sicherheit des Straßenverkehrs in Betracht kommenden Luftraumes zu anderen Zwecken als zu solchen des
  Straßenverkehrs, z. B. zu gewerblichen Tätigkeiten und zur Werbung, ist unbeschadet sonstiger
  Rechtsvorschriften eine Bewilligung nach diesem Bundesgesetz erforderlich. Das gleiche gilt für
  Tätigkeiten, die geeignet sind, Menschenansammlungen auf der Straße herbeizuführen oder die
  Aufmerksamkeit der Lenker von Fahrzeugen zu beeinträchtigen.“
* **§ 82 Abs 3 StVO (Einleitung):** „Eine Bewilligung nach Abs. 1 ist nicht erforderlich“ für die in lit. a
  bis f genannten Fälle (gewerbliche Tätigkeiten auf Gehsteigen ohne feste Standplätze, Wegschaffen
  betriebsunfähiger Fahrzeuge, Straßenbau und Ähnliches, „für das Musizieren bei Umzügen und dergleichen
  (§ 86)“). Politische Meinungsäußerung ist dort nicht genannt.
* **§ 82 Abs 5 StVO:** „Die Bewilligung nach Abs. 1 ist zu erteilen, wenn durch diese Straßenbenützung die
  Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs nicht wesentlich beeinträchtigt wird oder eine über
  das gewöhnliche Maß hinausgehende Lärmentwicklung nicht zu erwarten ist.“
* **§ 86 StVO:** „Sofern eine Benützung der Straße hiefür in Betracht kommt, sind, unbeschadet sonstiger
  Rechtsvorschriften, Versammlungen unter freiem Himmel, öffentliche oder ortsübliche Umzüge, volkstümliche
  Feste, Prozessionen oder dergleichen von den Veranstaltern drei Tage, Leichenbegängnisse von der
  Leichenbestattung 24 Stunden vorher der Behörde anzuzeigen.“
* **§ 99 Abs 3 lit d StVO** (Geldstrafe „bis zu 726 Euro“, Freiheitsstrafe „bis zu zwei Wochen“): „wer
  Straßen ohne Bewilligung zu verkehrsfremden Zwecken (X. Abschnitt) benützt, insbesondere ohne Bewilligung
  eine nach § 82 bewilligungspflichtige Tätigkeit oder Herstellung vornimmt“.
* **§ 99 Abs 4 lit c StVO** (Geldstrafe „bis zu 72 Euro“, Freiheitsstrafe „bis zu 48 Stunden“): „wer
  Versammlungen, öffentliche oder ortsübliche Umzüge, volkstümliche Feste, Prozessionen und
  Leichenbegängnisse nicht gemäß § 86 anzeigt“.

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Wie das Modell liest.** Eine Tätigkeit auf der Straße kann nach dem Wortlaut des § 82 Abs 1 bewilligungspflichtig
sein (`bewilligungspflichtigWortlaut`). Die Rechtsprechung nimmt zwei Gruppen heraus: Versammlungen im Sinn des
VersG (nur Anzeige nach dem VersG und § 86; eine Konkurrenzregel, die schon in § 86 angelegt ist) und politische
Meinungsäußerungen zu einem aktuellen Anlass, die den Verkehr von vornherein nur ganz geringfügig beeinträchtigen
(`bewilligungspflichtigNachRsp`). Das Ergebnis ist ein `Erfordernis`,
und zwar mit drei ehrlichen Ausgängen: Bewilligung nach § 82, bloße Anzeige nach § 86, oder keines von beiden.
Nicht bewilligungspflichtig heißt nicht erlaubt: Andere Rechtsvorschriften (§ 82 Abs 6, § 83 Abs 3, VersG)
bleiben unberührt.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen.

* **Versammlung braucht keine Bewilligung nach § 82.** VwGH 14. 12. 1988, 88/02/0034 (VwSlg 12826 A/1988,
  Rechtssatz 1, `JWR_1988020034_19881214X01`): »Die Benützung einer Straße zur Durchführung einer Versammlung unterliegt nicht der Bewilligungspflicht nach § 82 StVO, sondern nur der Anzeigepflicht nach dem Versammlungsgesetz 1953 und allenfalls nach § 86 StVO«. Und: »Es erfüllt aber das Aufstellen und Benützen
  eines Informationsstandes für sich allein noch nicht die Voraussetzungen für eine Versammlung iSd
  verfassungsgesetzlich geschützten Grundrechtes.« Rechtssatz 2 (`JWR_1988020034_19881214X02`): Der Tisch im Rahmen einer politischen Veranstaltung ist bewilligungspflichtig, »sofern keine Versammlung vorliegt«. Das ist
  eine Konkurrenzregel, die im Gesetz selbst angelegt ist: § 86 verlangt für „Versammlungen unter freiem Himmel“
  nur die Anzeige, nicht die Bewilligung; daher keine Spannung nach AGENTS.md 4.8. Ebenso der VfGH 12. 3. 1988,
  B970/87 (Leitsatz, `JFT_10119688_87B00970_00`): »Versammlungen (im engeren Sinn) unterliegen nicht der
  Bewilligungspflicht sondern der Anzeigepflicht«. Verfassungsrechtlicher Hintergrund (Landesrecht, nicht
  § 82): VfGH 23. 6. 2005, B1297/04 (VfSlg 17600/2005, Rechtssatz `JFR_09949377_04B01297_01`): »Eine
  vorausgehende behördliche Genehmigung von Versammlungen wäre - seit dem Inkrafttreten des Beschlusses der
  Provisorischen Nationalversammlung vom 30.10.1918, StGBl Nr 3/1918 - mit dem Grundrecht auf
  Versammlungsfreiheit unvereinbar.«
* **§ 86 ist eine Ordnungsvorschrift.** VfGH 21. 3. 1979, B203/78 (VfSlg 8532/1979, Rechtssatz
  `JFR_19790321_78B00203_01`): „Die StVO bietet keine Möglichkeit, Versammlungen unter freiem Himmel zu
  untersagen. Die Anzeige nach § 86 StVO ist keine Voraussetzung für die Zulässigkeit der Straßenbenützung;
  diese Gesetzesbestimmung ist lediglich eine Ordnungsvorschrift.“
* **Flugzettel und Meinungsfreiheit.** VfGH 12. 3. 1988, B970/87 (VfSlg 11651/1988, Rechtssatz
  `JFR_10119688_87B00970_01`): »Keine Bedenken gegen §82 Abs1 und 5 und §99 Abs3 litd StVO 1960 hinsichtlich Meinungsäußerungsfreiheit.« Und: »Allerdings kann sie in manchen Fällen (etwa wenn die Straße zum Flugzettelverteilen benützt werden soll) das Recht auf Meinungsäußerungsfreiheit berühren«. Der Beschwerdeführer hatte »keine Versammlung iSd VersG 1953 veranstaltet«. VfGH 30. 11. 1967, B100/67
  (VfSlg 5616/1967, Rechtssatz `JFR_19671130_67B00100_01`) hatte noch gesagt, § 82 berühre das Grundrecht der freien Meinungsäußerung „überhaupt nicht“. B970/87 sagt (`JFR_10119688_87B00970_01`): »soweit aus der älteren Judikatur - VfSlg.
  5619/1967, 5663/1968, 8461/1978 - in Bezug auf die Meinungsäußerungsfreiheit ein anderes Ergebnis ableitbar
  ist, wird sie nicht aufrechterhalten«; die Nummer 5616/1967 (B100/67) nennt B970/87 nicht, ob diese
  Entscheidung gemeint ist, bleibt offen. Im
  Fall B970/87 stand ein Informationstisch (3 x 1 m) in der Schottentorpassage, um 17 Uhr, mit zwei
  anwesenden Personen (Entscheidungstext); es ging nicht um eine einzelne Person mit Flugblättern auf einem
  Gehsteig. VwGH 23. 6. 2014, 2013/02/0249 (Rechtssatz `JWR_2013020249_20140623X01`): Der VfGH hege gegen die Einschränkung »im Einzelfall nach einer Abwägung der Interessen des gesetzlich verfolgten Ziels der
  Wahrung der Sicherheit, Leichtigkeit und Flüssigkeit des Straßenverkehrs und jener der Meinungsfreiheit
  gemäß Art. 10 MRK« keine Bedenken, „was der VwGH teilt“.
* **Einzelne Person, Flugblätter, Gehsteig.** VwGH 28. 4. 1993, 92/02/0204 (VwSlg 13827 A/1993, Rechtssatz 2,
  `JWR_1992020204_19930428X02`): »In einem Fall wie dem vorliegenden, in dem das Verteilen politischer
  Flugblätter durch eine einzelne Person auf einem drei bis vier Meter breiten Gehsteig die Sicherheit und
  Leichtigkeit des Verkehrs - anders als etwa beim Verteilen auf der Fahrbahn - von vornherein nur in einem
  ganz geringfügigen Maß beeinträchtigen kann, ist daher zugunsten des Rechtes auf freie Meinungsäußerung
  bereits die Bewilligungspflicht gemäß § 82 Abs 1 erster Satz StVO zu verneinen.« Rechtssatz 3
  (`JWR_1992020204_19930428X03`): auch nach dem zweiten Satz »keine Bewilligungspflicht«, denn es komme nicht darauf an, »ob es im konkreten Fall tatsächlich zu einer Menschenansammlung gekommen ist«, sondern
  auf die „(abstrakte) Eignung“.
  Im Entscheidungstext (`JWT_1992020204_19930428X00`, Flugblätter zum Golfkrieg 1991 vor einem Schuleingang): »Eine wörtlich-grammatikalische Interpretation dieser Bestimmung [...] hätte zur Folge, daß (abgesehen von gesetzlichen Ausnahmeregelungen; vgl. § 82 Abs. 3 und 4 StVO) jedwede verkehrsfremde Tätigkeit auf der Straße bewilligungspflichtig wäre. Der Verwaltungsgerichtshof hat demgegenüber eine teleologische Reduktion für erforderlich gehalten.« Und: Bewilligungspflicht »bei jeder noch so geringfügigen abstrakten Gefährdung« würde »allein durch die Dauer des Bewilligungsverfahrens eine sofortige Reaktion auf aktuelle
  Ereignisse durch das Verteilen politischer Druckschriften« verhindern. Gesagt ist das für das Verteilen
  von Flugblättern durch eine einzelne Person ohne Tisch oder andere Hilfsmittel; für Plakate, Schilder oder
  Transparente wurde keine Entscheidung gefunden.
* **Grenzen dieser Ausnahme.** VwGH 5. 7. 1996, 95/02/0291 (`JWR_1995020291_19960705X01`): Das Vorzeigen religiöser Zeitschriften löst die Bewilligungspflicht aus, weil es sich um »einen der "Werbung" zumindest gleichzuhaltenden Zweck« handelt; im Fall der politischen Flugblätter »fehlt das Erfordernis einer sofortigen
  Reaktion auf aktuelle Ereignisse«; im Entscheidungstext (`JWT_1995020291_19960705X00`) war der Umstand, dass das Bewilligungsverfahren eine sofortige Reaktion auf aktuelle Ereignisse verhindern würde, »ein wesentliches
  Argument des Gerichtshofes« in 92/02/0204. VwGH 7. 9. 1988, 88/18/0097 (`JWR_1988180097_19880907X01`): Die Kundgebung einer internationalen Organisation »mittels Aufstellung eines Tisches« ist nach § 82 Abs 1 bewilligungspflichtig und erfüllt ohne Bewilligung »das Tatbild des § 99 Abs 3 lit d StVO«.
* **Verkauf auf der Fahrbahn und eine Untergerichts-Anwendung (Issue #106, teilweise).** VfGH 16. 6. 1988, B11/87
  (VfSlg 11733/1988, Rechtssatz `JFR_10119384_87B00011_01`): Verwaltungsstrafe nach § 82 Abs 1 iVm § 99 Abs 3 lit d StVO, »weil der Beschwerdeführer in zwei Fällen Zeitungen auf der Fahrbahn verkauft hatte, ohne im Besitz einer entsprechenden behördlichen Bewilligung zu sein; keine Verletzung des Eigentumsrechts und der Meinungsäußerungsfreiheit«; Leitsatz: »§82 Abs1 unbedenklich im Hinblick auf Art10 Abs2 MRK«. Das betrifft
  den Verkauf auf der Fahrbahn, nicht eine Meinungskundgebung ohne Hilfsmittel auf dem Gehsteig; zu Schild,
  Plakat oder Transparent sagt es nichts. Das Verwaltungsgericht Wien (VGW-031/079/10773/2022, 9. 11. 2023,
  `ECLI:AT:LVWGWI:2023:VGW.031.079.10773.2022`, `LVWGT_WI_20231109_VGW_031_079_10773_2022_00`; kein Höchstgericht,
  nicht bindend) verneinte die Ausnahme für das Verteilen von Impf-Flugblättern auf dem Gehsteig durch den
  Beschwerdeführer „zusammen mit zumindest drei gleichgesinnten Begleitpersonen“: Es sei „von vornherein zu
  befürchten“ gewesen, „dass Passanten aufgrund der Verteilaktion länger im betreffenden Gehsteigbereich an der
  Kreuzung verweilen und damit den dortigen Fußgängerverkehr behindern würden“. Es gibt 92/02/0204 so wieder,
  dass die Ausnahme das Verteilen „durch eine einzelne Person auf einem sehr breiten Gehsteig“ betrifft. Das
  zeigt nur, wie ein Gericht die Beeinträchtigung (`geringfuegig`) beurteilt, nicht, dass die Ausnahme auf
  Schilder oder Mahnwachen reicht. Gesucht ohne Treffer zu Schild, Plakat, Transparent, Mahnwache einer einzelnen
  Person (VwGH, VfGH, LVwG; auch LVwG-S-2090/001-2024, NÖ, 15. 7. 2025: Informationsstand zweier Personen, keine
  Frage der Ausnahme).
* **Informationsstand ohne Versammlung.** VfGH 7. 10. 1985, B99/84 (VfSlg 10608/1985, Rechtssatz
  `JFR_10148993_84B00099_01`): »Aufstellung eines Informationsstandes für die Dauer von zwei Tagen - keine
  Versammlung iS des VersammlungsG 1953«.

## Spannungen

### Der Wortlaut des § 82 Abs 1 kennt keine Ausnahme für politische Flugblätter
**Art:** Einschränkung

**Wortlaut:** § 82 Abs 1 StVO „Für die Benützung von Straßen [...] zu anderen Zwecken als zu solchen des
Straßenverkehrs, z. B. zu gewerblichen Tätigkeiten und zur Werbung, ist unbeschadet sonstiger
Rechtsvorschriften eine Bewilligung nach diesem Bundesgesetz erforderlich.“ (`NOR12155433`). Abs 3 nennt
politische Meinungsäußerung nicht als Ausnahme.

**Rechtsprechung:** VwGH 28. 4. 1993, 92/02/0204: „Eine wörtlich-grammatikalische Interpretation dieser
Bestimmung [...] hätte zur Folge, daß (abgesehen von gesetzlichen Ausnahmeregelungen; vgl. § 82 Abs. 3 und 4
StVO) jedwede verkehrsfremde Tätigkeit auf der Straße bewilligungspflichtig wäre. Der Verwaltungsgerichtshof
hat demgegenüber eine teleologische Reduktion für erforderlich gehalten.“ Und (Rechtssatz): „[...] ist daher
zugunsten des Rechtes auf freie Meinungsäußerung bereits die Bewilligungspflicht gemäß § 82 Abs 1 erster Satz
StVO zu verneinen.“ Der VfGH (B970/87) hat gegen die Bewilligungspflicht für das Flugzettelverteilen
(Informationstisch) keine verfassungsrechtlichen Bedenken, solange keine unverhältnismäßige Beschränkung
bewirkt wird; die beiden Entscheidungen betreffen verschiedene Sachverhalte (Tisch in einer Passage gegen
einzelne Person ohne Tisch auf einem 3 bis 4 m breiten Gehsteig).

**Modell:** Die Einschränkung ist eine teleologische Reduktion des § 82 Abs 1. `bewilligungspflichtigWortlaut` und
`bewilligungspflichtigNachRsp` stehen nebeneinander.
`rsp_enger_als_wortlaut` zeigt, dass die Rechtsprechung nur herausnimmt; `flugblattGehsteig_spannung` zeigt den
Unterschied am Fall der einzelnen Person auf dem Gehsteig: Wortlaut `true`, Rechtsprechung `false`.
Die Ausnahme hängt an drei Parametern: politisch, aktueller Anlass (95/02/0291) und Beeinträchtigung „von
vornherein nur in einem ganz geringfügigen Maß“ (`geringfuegig`); wo die Grenze verläuft, sagt keine
Entscheidung allgemein.

Rechtssätze zu § 99 Abs 1 lit b StVO (Ra 2026/02/0231, 10. November 2026, ECLI:AT:VWGH:2026:RA2026020231.L01 bis
.L07, Verweigerung der Atemluftuntersuchung nach § 5 Abs 2 Z 1) betreffen nicht die Bewilligungspflicht nach den
§§ 82 und 86, die dieses Modul abbildet; die Verweigerung der Untersuchung ist nicht modelliert (siehe
`StVO/Alkohol.lean`, „Nicht modelliert“).

## Befunde

* **Eine einzelne Person mit Flugblättern ist keine Versammlung, braucht aber unter Umständen eine
  Bewilligung nach § 82 (`einzelperson_flugblatt_erfordernis`, `einzelperson_fahrbahn_bewilligung`,
  `ohne_aktuellen_anlass_bewilligungspflichtig`):** Nach 92/02/0204 braucht eine einzelne Person, die auf einem
  drei bis vier Meter breiten Gehsteig politische Flugblätter zu einem aktuellen Anlass (dort: Golfkrieg 1991)
  verteilt, keine Bewilligung, ohne Tisch oder sonstige Hilfsmittel. Beim Verteilen auf der Fahrbahn bliebe die
  Bewilligung nötig, weil die Beeinträchtigung nicht mehr geringfügig wäre (so ausdrücklich nur als
  Gegenüberstellung: „anders als etwa beim Verteilen auf der Fahrbahn“). Fehlt der aktuelle Anlass (religiöse
  Zeitschriften, 95/02/0291), gilt die Ausnahme nicht. Für ein Schild oder Plakat ist das **Analogie**:
  Es wurde keine Entscheidung gefunden. Eine Person ohne Versammlung hat auch keine Anzeigepflicht nach § 86.
* **Versammlungen sind nie nach § 82 bewilligungspflichtig (`versammlung_nie_bewilligung82`):** Das ist eine
  Konkurrenzregel (§ 86 verlangt für Versammlungen nur die Anzeige), keine Abweichung vom Wortlaut. Fehlt bei
  einer Versammlung nur die Anzeige nach § 86, trifft den Veranstalter höchstens die Strafdrohung des § 99
  Abs 4 lit c (72 Euro, 48 Stunden), nicht die des Abs 3 lit d (726 Euro, 14 Tage)
  (`versammlung_ohne_anzeige_milder`, `strafrahmen86_milder`).
* **Die Rechtsprechung nimmt nur heraus (`rsp_enger_als_wortlaut`):** Was nach der Rechtsprechung
  bewilligungspflichtig ist, ist es auch nach dem Wortlaut. Nicht umgekehrt.
* **Informationsstand ist keine Versammlung (`infostand_braucht_bewilligung`):** Dient der Stand nur dazu, über
  ein Anliegen zu informieren und Druckwerke zu verteilen, liegt keine Versammlung vor. Dann gilt § 82
  (88/02/0034, 88/18/0097), soweit nicht die Ausnahme der geringfügigen politischen Meinungsäußerung greift.

**Annahmen:** (1) Ob die Tätigkeit verkehrsfremd ist, zur Menschenansammlung oder Ablenkung geeignet ist und
ob sie nur ganz geringfügig beeinträchtigt oder einen aktuellen Anlass hat, ist Eingabe. (2) Dass die Ausnahme
nur für politische Meinungsäußerung zu einem aktuellen Anlass gilt, folgt aus 92/02/0204 und 95/02/0291; ob
sie auch für andere Meinungsäußerung gilt, beantwortet 95/02/0291 für religiöse Zeitschriften mit nein. (3) § 82
Abs 5 verknüpft die Erteilungsvoraussetzungen mit „oder“; wie der Wortlaut dort zu lesen ist, wurde nicht
geprüft und ist nicht modelliert.

## Nicht modelliert

* Siehe `StVO.WerbungUndVerkauf`: die Erteilung der Bewilligung (§ 82 Abs 5, § 83), der Widerruf und die Untersagung durch Organe der
  Straßenaufsicht (§ 82 Abs 6). In keinem Modul: der Inhalt von Auflagen und die Mitteilung an die Sicherheitsbehörden (§ 83 Abs 3). Zuständige Behörde: `StVO.Zustaendigkeit`.
* Die übrigen Ausnahmen des § 82 Abs 3 und 4 (nur als `ausnahmeAbs3` Eingabe), § 82 Abs 2 und 7, § 85: siehe `StVO.WerbungUndVerkauf`.
* Was ein „aktueller Anlass“ ist (Eingabe `aktuellerAnlass`), wie lange das Ereignis zurückliegen darf, und ob
  Plakate, Schilder, Transparente oder Mahnwachen unter die Ausnahme fallen (keine Entscheidung gefunden).
  VwGH 15. 2. 1991, 88/18/0321 (Rechtssatz `JWR_1988180321_19910215X01`) betrifft nur die Formulierung eines
  Strafbescheids nach § 82 Abs 1 („angebracht“ bei einem über der Fahrbahn getragenen Transparent) und sagt zur
  Ausnahme für Meinungsäußerung nichts.
* Die Verhältnismäßigkeit einer Bestrafung nach Art 10 EMRK (Fall 7.13) und die Frage, ob die Anzeige nach § 86
  bei Spontanversammlungen entfällt.
* Die Grenzen der Versammlungsfreiheit gegenüber dem Straßenverkehr im Einzelfall (§ 6 VersG, Fall 7.2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 83, 86, 99 Abs 3 lit d, Abs 4 lit c StVO, VfGH B203/78, B970/87, VwGH 88/02/0034, 92/02/0204, 2013/02/0249 | `rsp_enger_als_wortlaut`, `versammlung_nie_bewilligung82`, `politisch_aktuell_geringfuegig_frei`, `versammlung_ohne_anzeige_milder`, `strafrahmen86_milder`

namespace AustrianLawLean.StVO.Verkehrsfremd

open VersG.Begriff VersG.Anzeige

/-- Politische Meinungsäußerung und ihre Beeinträchtigung des Verkehrs (Rsp zu § 82 Abs 1, insbesondere
    VwGH 92/02/0204 und 95/02/0291). -/
structure Meinung where
  /-- Es geht um politische Meinungsäußerung. Belegt ist das Verteilen politischer Flugblätter durch eine
      einzelne Person (92/02/0204); Plakate, Schilder und Transparente sind Analogie. -/
  politisch : Bool
  /-- Das Bewilligungsverfahren würde eine „sofortige Reaktion auf aktuelle Ereignisse“ verhindern
      (95/02/0291: „fehlt das Erfordernis“, in 92/02/0204 „ein wesentliches Argument“). Wertung, Eingabe. -/
  aktuellerAnlass : Bool
  /-- Die Sicherheit und Leichtigkeit des Verkehrs wird „von vornherein nur in einem ganz geringfügigen
      Maß“ beeinträchtigt (etwa Gehsteig, einzelne Person). Das ist eine Wertung und wird als Eingabe
      genommen. -/
  geringfuegig : Bool
  deriving Repr

/-- Eine Tätigkeit auf der Straße (§ 82 Abs 1). -/
structure Taetigkeit where
  /-- Es kommt eine Benützung der Straße in Betracht (§ 82 Abs 1 Satz 1, § 86 „sofern eine Benützung der
      Straße hiefür in Betracht kommt“). -/
  strasseInBetracht : Bool
  /-- Zweck, der nicht der des Straßenverkehrs ist, z. B. Werbung (§ 82 Abs 1 Satz 1). -/
  verkehrsfremd : Bool
  /-- Eignung, Menschenansammlungen auf der Straße herbeizuführen (§ 82 Abs 1 Satz 2). -/
  geeignetMenschenansammlung : Bool
  /-- Eignung, die Aufmerksamkeit der Lenker zu beeinträchtigen (§ 82 Abs 1 Satz 2). -/
  beeintraechtigtAufmerksamkeit : Bool
  /-- Eine Ausnahme nach § 82 Abs 3 liegt vor („Eine Bewilligung nach Abs. 1 ist nicht erforderlich“). -/
  ausnahmeAbs3 : Bool
  /-- Politische Meinungsäußerung und Geringfügigkeit. -/
  meinung : Meinung
  deriving Repr

/-- § 82 Abs 1 und 3 nach dem Wortlaut: bewilligungspflichtig ist die verkehrsfremde oder zur
    Ansammlung oder Ablenkung geeignete Tätigkeit auf der Straße, sofern keine Ausnahme des Abs 3 greift. -/
def bewilligungspflichtigWortlaut (t : Taetigkeit) : Bool :=
  t.strasseInBetracht && !t.ausnahmeAbs3 &&
    (t.verkehrsfremd || t.geeignetMenschenansammlung || t.beeintraechtigtAufmerksamkeit)

/-- Ob eine Zusammenkunft eine Versammlung im Sinn des VersG ist (Vorfrage, `VersG.Begriff`). -/
def _root_.AustrianLawLean.VersG.Begriff.Einordnung.istVersammlung : Einordnung → Bool
  | .keineVersammlung => false
  | .versammlungGeladeneGaeste => true
  | .allgemeinZugaenglicheVersammlung => true

/-- § 82 Abs 1 nach der Rechtsprechung: Keine Bewilligungspflicht für Versammlungen (VwGH 88/02/0034) und
    nicht für politische Meinungsäußerung zu einem aktuellen Anlass, die den Verkehr nur ganz geringfügig
    beeinträchtigt (VwGH 92/02/0204, Rechtssätze 2 und 3; 95/02/0291). -/
def bewilligungspflichtigNachRsp (e : Einordnung) (t : Taetigkeit) : Bool :=
  !e.istVersammlung && bewilligungspflichtigWortlaut t &&
    !(t.meinung.politisch && t.meinung.aktuellerAnlass && t.meinung.geringfuegig)

/-- Was für die Straßenbenützung zu tun ist. Nicht bewilligungspflichtig ist nicht erlaubt. -/
inductive Erfordernis where
  /-- Bewilligung nach § 82 Abs 1, erteilt nach Abs 5. -/
  | bewilligungParagraph82
  /-- Versammlung: Anzeige nach dem VersG und nach § 86 StVO („Ordnungsvorschrift“, B203/78). -/
  | nurAnzeigeParagraph86
  /-- Weder Bewilligung nach § 82 noch Anzeige nach § 86. -/
  | nichtBewilligungspflichtig
  deriving DecidableEq, Repr

/-- Das Erfordernis nach § 82 und § 86 StVO in der Auslegung der Rechtsprechung. -/
def erfordernis (e : Einordnung) (t : Taetigkeit) : Erfordernis :=
  if bewilligungspflichtigNachRsp e t then .bewilligungParagraph82
  else if e.istVersammlung && t.strasseInBetracht then .nurAnzeigeParagraph86
  else .nichtBewilligungspflichtig

/-- Strafdrohung nach § 99 Abs 3 lit d StVO: Geldstrafe bis 726 Euro, Freiheitsstrafe bis zwei Wochen. -/
def strafrahmen82 : Strafrahmen := ⟨72600, 14⟩

/-- Strafdrohung nach § 99 Abs 4 lit c StVO: Geldstrafe bis 72 Euro, Freiheitsstrafe bis 48 Stunden
    (zwei Tage). -/
def strafrahmen86 : Strafrahmen := ⟨7200, 2⟩

/-- Die Strafdrohung bei einem Verstoß: `none` heißt, dass diese Normen keine Strafe androhen. Nach § 99
    Abs 4 lit c trifft die fehlende Anzeige nach § 86 nur den Veranstalter („von den Veranstaltern“). -/
def strafdrohung (er : Erfordernis) (bewilligt angezeigt istVeranstalter : Bool) : Option Strafrahmen :=
  match er with
  | .bewilligungParagraph82 => if bewilligt then none else some strafrahmen82
  | .nurAnzeigeParagraph86 =>
      if angezeigt || !istVeranstalter then none else some strafrahmen86
  | .nichtBewilligungspflichtig => none

/-- Der Rechtsprechung nach bewilligungspflichtig heißt auch nach dem Wortlaut bewilligungspflichtig: Die
    Rechtsprechung nimmt nur heraus (Spannung in `## Spannungen`). -/
theorem rsp_enger_als_wortlaut (e : Einordnung) (t : Taetigkeit)
    (h : bewilligungspflichtigNachRsp e t = true) : bewilligungspflichtigWortlaut t = true := by
  simp only [bewilligungspflichtigNachRsp, Bool.and_eq_true] at h
  exact h.1.2

/-- Eine Versammlung ist nie nach § 82 bewilligungspflichtig (VwGH 88/02/0034). -/
theorem versammlung_nie_bewilligung82 (e : Einordnung) (t : Taetigkeit) (h : e.istVersammlung = true) :
    erfordernis e t ≠ .bewilligungParagraph82 := by
  have : bewilligungspflichtigNachRsp e t = false := by simp [bewilligungspflichtigNachRsp, h]
  simp [erfordernis, this, h]
  split <;> simp

/-- Ohne Straßenbenützung gibt es weder Bewilligung noch Anzeige nach diesen Normen. -/
theorem ohne_strasse_nichts (e : Einordnung) (t : Taetigkeit) (h : t.strasseInBetracht = false) :
    erfordernis e t = .nichtBewilligungspflichtig := by
  simp [erfordernis, bewilligungspflichtigNachRsp, bewilligungspflichtigWortlaut, h]

/-- Politische, nur geringfügig beeinträchtigende Meinungsäußerung zu einem aktuellen Anlass braucht keine
    Bewilligung (VwGH 92/02/0204). Fehlt eine der drei Voraussetzungen, ist die Ausnahme weg
    (`ohne_aktuellen_anlass_bewilligungspflichtig`). -/
theorem politisch_aktuell_geringfuegig_frei (e : Einordnung) (t : Taetigkeit)
    (hp : t.meinung.politisch = true) (ha : t.meinung.aktuellerAnlass = true)
    (hg : t.meinung.geringfuegig = true) :
    bewilligungspflichtigNachRsp e t = false := by
  simp [bewilligungspflichtigNachRsp, hp, ha, hg]

/-- Die Strafdrohung für die fehlende Anzeige einer Versammlung ist milder als die für die fehlende
    Bewilligung (Cent und Tage). -/
theorem strafrahmen86_milder :
    strafrahmen86.geldstrafeHoechstensCent < strafrahmen82.geldstrafeHoechstensCent ∧
    strafrahmen86.arrestHoechstensTage < strafrahmen82.arrestHoechstensTage := by
  decide

/-- Bei einer Versammlung trifft die fehlende Anzeige höchstens die mildere Drohung des § 99 Abs 4 lit c,
    nie die des Abs 3 lit d. -/
theorem versammlung_ohne_anzeige_milder (e : Einordnung) (t : Taetigkeit) (bewilligt angezeigt v : Bool)
    (h : e.istVersammlung = true) :
    strafdrohung (erfordernis e t) bewilligt angezeigt v = none ∨
      strafdrohung (erfordernis e t) bewilligt angezeigt v = some strafrahmen86 := by
  have h82 := versammlung_nie_bewilligung82 e t h
  cases hE : erfordernis e t with
  | bewilligungParagraph82 => exact absurd hE h82
  | nurAnzeigeParagraph86 =>
      unfold strafdrohung
      by_cases hv : (angezeigt || !v) = true
      · left; simp [hv]
      · right; simp [hv]
  | nichtBewilligungspflichtig => left; simp [strafdrohung]

/-- Der Wortlaut allein käme bei einer Versammlung anders heraus als die Rechtsprechung: Es gibt
    Tätigkeiten, die nach dem Wortlaut bewilligungspflichtig sind, bei einer Versammlung aber nicht. -/
theorem versammlung_wortlaut_anders :
    ∃ (e : Einordnung) (t : Taetigkeit),
      e.istVersammlung = true ∧ bewilligungspflichtigWortlaut t = true ∧
      erfordernis e t ≠ .bewilligungParagraph82 :=
  ⟨.allgemeinZugaenglicheVersammlung,
   ⟨true, false, true, false, false, ⟨false, false, false⟩⟩, rfl, rfl,
   versammlung_nie_bewilligung82 _ _ rfl⟩

/-! ### Beispiele -/

/-- Eine einzelne Person verteilt politische Flugblätter auf einem Gehsteig (92/02/0204). -/
def flugblattGehsteig : Taetigkeit :=
  { strasseInBetracht := true, verkehrsfremd := true, geeignetMenschenansammlung := true,
    beeintraechtigtAufmerksamkeit := false, ausnahmeAbs3 := false,
    meinung := { politisch := true, aktuellerAnlass := true, geringfuegig := true } }

/-- Dieselbe Tätigkeit auf der Fahrbahn: nicht geringfügig. -/
def flugblattFahrbahn : Taetigkeit :=
  { flugblattGehsteig with meinung := { politisch := true, aktuellerAnlass := true, geringfuegig := false } }

/-- Flugblätter auf dem Gehsteig ohne aktuellen Anlass (etwa Dauerwerbung für eine Weltanschauung,
    vgl. 95/02/0291): die Ausnahme greift nicht. -/
def flugblattOhneAnlass : Taetigkeit :=
  { flugblattGehsteig with meinung := { politisch := true, aktuellerAnlass := false, geringfuegig := true } }

/-- Ein Informationsstand mit Druckwerken und Tisch, nicht geringfügig (88/02/0034, 88/18/0097). -/
def infostand : Taetigkeit :=
  { strasseInBetracht := true, verkehrsfremd := true, geeignetMenschenansammlung := true,
    beeintraechtigtAufmerksamkeit := false, ausnahmeAbs3 := false,
    meinung := { politisch := true, aktuellerAnlass := true, geringfuegig := false } }

/-- Werbung auf der Straße, gewerblich. -/
def werbung : Taetigkeit :=
  { strasseInBetracht := true, verkehrsfremd := true, geeignetMenschenansammlung := false,
    beeintraechtigtAufmerksamkeit := true, ausnahmeAbs3 := false,
    meinung := { politisch := false, aktuellerAnlass := false, geringfuegig := false } }

/-- Spannung: Der Wortlaut sagt bewilligungspflichtig, die Rechtsprechung nicht (92/02/0204). -/
theorem flugblattGehsteig_spannung : bewilligungspflichtigWortlaut flugblattGehsteig = true ∧
    bewilligungspflichtigNachRsp .keineVersammlung flugblattGehsteig = false := by decide

/-- Ohne aktuellen Anlass bleibt es bei der Bewilligungspflicht, auch auf dem Gehsteig (95/02/0291). -/
theorem ohne_aktuellen_anlass_bewilligungspflichtig :
    erfordernis .keineVersammlung flugblattOhneAnlass = .bewilligungParagraph82 := by decide

/-- Eine einzelne Person mit Flugblättern auf dem Gehsteig: keine Bewilligung, keine Anzeige. -/
theorem einzelperson_flugblatt_erfordernis :
    erfordernis .keineVersammlung flugblattGehsteig = .nichtBewilligungspflichtig := by decide

/-- Dieselbe Person auf der Fahrbahn: Bewilligung nach § 82 nötig. -/
theorem einzelperson_fahrbahn_bewilligung :
    erfordernis .keineVersammlung flugblattFahrbahn = .bewilligungParagraph82 := by decide

/-- Ein Informationsstand ohne Versammlung ist bewilligungspflichtig (88/02/0034, Rechtssatz 2). -/
theorem infostand_braucht_bewilligung :
    erfordernis .keineVersammlung infostand = .bewilligungParagraph82 := by decide

/-- Alle drei Ausgänge von `erfordernis` kommen vor. -/
example : erfordernis .keineVersammlung werbung = .bewilligungParagraph82 := by decide
example : erfordernis .allgemeinZugaenglicheVersammlung infostand = .nurAnzeigeParagraph86 := by decide
example : erfordernis .keineVersammlung flugblattGehsteig = .nichtBewilligungspflichtig := by decide

/-- Eine Versammlung am Gehsteig ohne Anzeige: Der Veranstalter trifft die Drohung von 72 Euro. -/
example : strafdrohung (erfordernis .allgemeinZugaenglicheVersammlung infostand) false false true
    = some strafrahmen86 := by decide

/-- Wer nicht Veranstalter ist (bloßer Teilnehmer), trifft keine Strafe wegen fehlender Anzeige. -/
example : strafdrohung (erfordernis .allgemeinZugaenglicheVersammlung infostand) false false false
    = none := by decide

/-- Fehlende Bewilligung bei Werbung: Drohung von 726 Euro. -/
example : strafdrohung (erfordernis .keineVersammlung werbung) false false false
    = some strafrahmen82 := by decide

/-- Mit Bewilligung keine Strafdrohung. -/
example : strafdrohung (erfordernis .keineVersammlung werbung) true false false = none := by decide

/-- Ohne Straßenbenützung kein Erfordernis. -/
example : erfordernis .keineVersammlung { werbung with strasseInBetracht := false }
    = .nichtBewilligungspflichtig := by decide

/-- Ausnahme nach Abs 3: keine Bewilligungspflicht nach dem Wortlaut. -/
example : bewilligungspflichtigWortlaut { werbung with ausnahmeAbs3 := true } = false := by decide

end AustrianLawLean.StVO.Verkehrsfremd
