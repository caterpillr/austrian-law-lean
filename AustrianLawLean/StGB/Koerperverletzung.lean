import AustrianLawLean.StGB.Delikte

/-!
# Strafgesetzbuch: Körperverletzungsdelikte im Zusammenhang (§§ 83 bis 88 StGB)

Fassung: RIS, geltende Fassung vom 6. Dezember 2026, CC BY 4.0. Zitiert werden:
* § 83 (`NOR40217848`), § 84 (`NOR40177255`), § 85 (`NOR40217849`), § 86 (`NOR40173617`),
  § 87 (`NOR40217850`), § 88 (`NOR40177257`)
* § 5 (`NOR12029546`), § 6 (`NOR40173602`), § 7 (`NOR12029548`), § 61 (`NOR12029604`),
  § 72 (`NOR40146774`)
* zum Vergleich ältere Fassungen (bis 31. Dezember 2019): § 83 (`NOR40194042`), § 87 (`NOR40173618`)

Das Modul vertieft `StGB.Delikte` (dort §§ 83, 84 und 88 vereinfacht, § 84 Abs 3 und §§ 85 bis 87
fehlen) und verwendet dessen `Strafdrohung`, `Koerperverletzung` und `strafrahmenKv` weiter
(`Tat.toKv`, `stimmt_mit_delikte_vorsatz`, `stimmt_mit_delikte_fahrlaessig`).

**§ 83.** „(1) Wer einen anderen am Körper verletzt oder an der Gesundheit schädigt, ist mit
Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen. (2) Ebenso
ist zu bestrafen, wer einen anderen am Körper mißhandelt und dadurch fahrlässig verletzt oder an der
Gesundheit schädigt. (3) Wer eine Körperverletzung nach Abs. 1 oder 2 an einer Person, die 1. mit der
Kontrolle der Einhaltung der Beförderungsbedingungen oder der Lenkung eines Beförderungsmittels einer
dem öffentlichen Verkehr dienenden Anstalt betraut ist, 2. in einem gesetzlich geregelten
Gesundheitsberuf, in einer anerkannten Rettungsorganisation oder in der Verwaltung im Bereich eines
solchen Berufes, insbesondere einer Krankenanstalt, oder als Organ der Feuerwehr tätig ist, während
oder wegen der Ausübung ihrer Tätigkeit begeht, ist mit Freiheitsstrafe bis zu zwei Jahren zu
bestrafen.“

**§ 84.** „(1) Wer einen anderen am Körper misshandelt und dadurch fahrlässig eine länger als
vierundzwanzig Tage dauernde Gesundheitsschädigung oder Berufsunfähigkeit oder eine an sich schwere
Verletzung oder Gesundheitsschädigung zufügt, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.
(2) Ebenso ist zu bestrafen, wer eine Körperverletzung (§ 83 Abs. 1 oder Abs. 2) an einem Beamten,
Zeugen oder Sachverständigen während oder wegen der Vollziehung seiner Aufgaben oder der Erfüllung
seiner Pflichten begeht. (3) Ebenso ist der Täter zu bestrafen, wenn er mindestens drei selbstständige
Taten (§ 83 Abs. 1 oder Abs. 2) ohne begreiflichen Anlass und unter Anwendung erheblicher Gewalt
begangen hat. (4) Mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren ist zu bestrafen, wer einen
anderen am Körper verletzt oder an der Gesundheit schädigt und dadurch, wenn auch nur fahrlässig, eine
schwere Körperverletzung oder Gesundheitsschädigung (Abs. 1) des anderen herbeiführt. (5) Ebenso ist
zu bestrafen, wer eine Körperverletzung (§ 83 Abs. 1 oder Abs. 2) begeht 1. auf eine Weise, mit der
Lebensgefahr verbunden ist, 2. mit mindestens zwei Personen in verabredeter Verbindung oder 3. unter
Zufügung besonderer Qualen.“

**§ 85.** „(1) Wer einen anderen am Körper misshandelt und dadurch fahrlässig für immer oder für lange
Zeit 1. den Verlust oder eine schwere Schädigung der Sprache, des Sehvermögens, des Gehörs oder der
Fortpflanzungsfähigkeit, 2. eine erhebliche Verstümmelung oder eine auffallende Verunstaltung, 2a.
eine Verstümmelung oder sonstige Verletzung der Genitalien, die geeignet ist, eine nachhaltige
Beeinträchtigung des sexuellen Empfindens herbeizuführen, oder 3. ein schweres Leiden, Siechtum oder
Berufsunfähigkeit des Geschädigten, herbeiführt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf
Jahren zu bestrafen. (2) Mit Freiheitsstrafe von einem bis zu zehn Jahren ist zu bestrafen, wer einen
anderen am Körper verletzt oder an der Gesundheit schädigt und dadurch, wenn auch nur fahrlässig, eine
schwere Dauerfolge (Abs. 1) beim Verletzten herbeiführt.“

**§ 86.** „(1) Wer einen anderen am Körper misshandelt und dadurch fahrlässig dessen Tod herbeiführt,
ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. (2) Wer einen anderen am Körper
verletzt oder an der Gesundheit schädigt und dadurch fahrlässig dessen Tod herbeiführt, ist mit
Freiheitsstrafe von einem bis zu fünfzehn Jahren zu bestrafen.“

**§ 87.** „(1) Wer einem anderen eine schwere Körperverletzung (§ 84 Abs. 1) absichtlich zufügt, ist
mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. (1a) Wer die Tat an einem Beamten,
Zeugen oder Sachverständigen während oder wegen der Vollziehung seiner Aufgaben oder der Erfüllung
seiner Pflichten begeht, ist mit Freiheitsstrafe von zwei bis zu zehn Jahren zu bestrafen. (2) Zieht
die Tat nach Abs. 1 eine schwere Dauerfolge (§ 85) nach sich, so ist der Täter mit Freiheitsstrafe von
einem bis zu fünfzehn Jahren, im Falle des Abs. 1a mit Freiheitsstrafe von zwei bis zu fünfzehn Jahren,
hat die Tat den Tod des Geschädigten zur Folge, mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu
bestrafen.“

**§ 88.** „(1) Wer fahrlässig einen anderen am Körper verletzt oder an der Gesundheit schädigt, ist mit
Freiheitsstrafe bis zu drei Monaten oder mit Geldstrafe bis zu 180 Tagessätzen zu bestrafen. (2) Handelt
der Täter nicht grob fahrlässig (§ 6 Abs. 3) und ist 1. die verletzte Person mit dem Täter in auf- oder
absteigender Linie verwandt oder verschwägert oder sein Ehegatte, sein eingetragener Partner, sein
Bruder oder seine Schwester oder nach § 72 Abs. 2 wie ein Angehöriger des Täters zu behandeln, 2. aus
der Tat keine Gesundheitsschädigung oder Berufsunfähigkeit einer anderen Person von mehr als
vierzehntägiger Dauer erfolgt oder 3. der Täter ein Angehöriger eines gesetzlich geregelten
Gesundheitsberufes und die Körperverletzung in Ausübung seines Berufes zugefügt worden, so ist der
Täter nach Abs. 1 nicht zu bestrafen. (3) Wer grob fahrlässig (§ 6 Abs. 3) oder in dem in § 81 Abs. 2
bezeichneten Fall einen anderen am Körper verletzt oder an der Gesundheit schädigt, ist mit
Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. (4) Hat
die Tat nach Abs. 1 eine schwere Körperverletzung (§ 84 Abs. 1) zur Folge, so ist der Täter mit
Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen. Hat die
Tat nach Abs. 3 eine schwere Körperverletzung (§ 84 Abs. 1) zur Folge, ist der Täter mit
Freiheitsstrafe bis zu zwei Jahren, hat sie jedoch eine schwere Körperverletzung (§ 84 Abs. 1) einer
größeren Zahl von Menschen zur Folge, mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“

**Allgemeiner Teil.** § 5 Abs 2: „Der Täter handelt absichtlich, wenn es ihm darauf ankommt, den
Umstand oder Erfolg zu verwirklichen, für den das Gesetz absichtliches Handeln voraussetzt.“ § 6 Abs 3:
„Grob fahrlässig handelt, wer ungewöhnlich und auffallend sorgfaltswidrig handelt, sodass der Eintritt
eines dem gesetzlichen Tatbild entsprechenden Sachverhaltes als geradezu wahrscheinlich vorhersehbar
war.“ § 7 Abs 2: „Eine schwerere Strafe, die an eine besondere Folge der Tat geknüpft ist, trifft den
Täter nur, wenn er diese Folge wenigstens fahrlässig herbeigeführt hat.“ § 61: „Die Strafgesetze sind
auf Taten anzuwenden, die nach dem Inkrafttreten begangen worden sind. Auf früher begangene Taten sind
sie dann anzuwenden, wenn die Gesetze, die zur Zeit der Tat gegolten haben, für den Täter in ihrer
Gesamtauswirkung nicht günstiger waren.“ § 72 Abs 2: „Personen, die miteinander in Lebensgemeinschaft
leben, werden wie Angehörige behandelt, Kinder und Enkel einer von ihnen werden wie Angehörige auch
der anderen behandelt.“

**Fassungen und Übergangsrecht.** Die Bestimmungen §§ 83 bis 88 sind in der heutigen Fassung seit
1. Jänner 2020 unverändert (RIS-Abfragen zu den Stichtagen 1. 1. 2020, 1. 1. 2021, 1. 1. 2022,
1. 1. 2023, 6. 12. 2026 und 1. 7. 2027: gleicher Text; für § 84, 86 und 88 auch gleich mit dem Stand
1. 1. 2019). Davor, bis 31. Dezember 2019, galt: § 83 Abs 3 ohne die heutige Z 2 (nur Beförderungsbetrieb),
§ 87 ohne Abs 1a und ohne den Zusatz „im Falle des Abs. 1a“ in Abs 2, § 85 ohne Z 2a. Das Gewaltschutzgesetz
2019, BGBl. I Nr. 105/2019, hat das geändert (Art 4, Novellierungsanordnungen 7a bis 10; im
Bundesgesetzblatt selbst gelesen: https://ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2019_I_105/BGBLA_2019_I_105.html);
Art 26: Art 4 „tritt mit 01. 01. 2020 in Kraft“. Eine Fassung nach dem Stichtag 6. 12. 2026 (RIS-Abfrage
zum 1. 7. 2027) ist nicht bekannt. Für Taten bis 31. Dezember 2019 gilt nach § 61 Satz 2 die alte
Fassung, wenn sie für den Täter in der Gesamtauswirkung günstiger war (`Fassung`, `beurteile`,
`fassungNach61`).

## Rechtsprechung

Abgefragt mit `ris.py judikatur` beim OGH (Justiz): „StGB §83“ (126 Treffer), „StGB §84“ (188),
„StGB §85“ (58), „StGB §86“ (33), „StGB §87“ (33), „StGB §88 Abs2“ (35), „StGB §88 Abs4“ (11); Rechtssätze
im Wortlaut gelesen, Entscheidungstext von 10Os113/78 im RIS nachgelesen.

* **OGH RS0092681** (`ECLI:AT:OGH0002:1978:RS0092681`): Die Fälle des § 88 Abs 2 sind „(teils persönliche,
  teils sachliche) Strafausschließungsgründe (im engeren Sinn)“ (Gesetzessatz, bestätigt:
  `n88Abs2Straflos`).
* **Dauer der Gesundheitsschädigung, nicht der Heilung (OGH RS0092408,
  `ECLI:AT:OGH0002:1987:RS0092408`):** „Als Gesundheitsschädigung ist jede nicht ganz unerhebliche
  Beeinträchtigung des körperlichen oder seelischen Wohlbefindens einer Person anzusehen, wobei das
  Andauern diese Zustandes nicht mit der Heilungsdauer identisch sein muß. Sie liegt ua auch vor, so
  lange ein Körperteil einen Gipsverband benötigt.“ Das legt „länger als vierundzwanzig Tage dauernde
  Gesundheitsschädigung“ (§ 84 Abs 1) aus und widerspricht dem Wortlaut nicht, der keine Methode nennt
  (Präzisierung, keine Spannung). Das Feld `gesundheitsschaedigungTage` (in `StGB.Delikte` bis 6. 12. 2026
  `heilungsdauerTage`, umbenannt) zählt die Dauer des Zustands, bei Gips bis zur Abnahme
  (`gips_laenger_als_heilung`: 24 Tage sind keine, 25 Tage eine schwere Körperverletzung). Ebenso VwGH
  Ro 2014/11/0017 zum VOG (siehe `VOG/Leistungen`).
* **„An sich schwere“ Verletzung (OGH RS0092473, `ECLI:AT:OGH0002:1961:RS0092473`, und RS0092554,
  `ECLI:AT:OGH0002:1954:RS0092554`):** „Ob eine an sich schwere Verletzung vorliegt, ist unter
  Berücksichtigung der Wichtigkeit des verletzten Organs, der Schwere des gesundheitlichen Nachteils, der
  Gefährlichkeit der Verletzung und der Möglichkeit weiterer Folgen für den Verletzten, zu entscheiden.“
  „Ob eine Verletzung schwer ist oder nicht, ist eine Rechtsfrage, die vom Richter und nicht vom
  medizinischen Sachverständigen zu lösen ist.“ Das nennt Kriterien für den unbestimmten Begriff
  (Präzisierung, keine Spannung); `anSichSchwer` ist deshalb ein Parameter, unabhängig von der Dauer
  (`an_sich_schwer_ohne_dauer`).
* **„Für lange Zeit“ (§ 85; OGH RS0092616, `ECLI:AT:OGH0002:1978:RS0092616`):** „Der Begriff der langen
  Zeit (§ 85 StGB) bedeutet einen langen Zeitraum, der sich deutlich von einer vierundzwanzig tägigen
  Dauer einer Gesundheitsschädigung oder Berufsunfähigkeit (§ 84 Abs 1 StGB) abhebt und im Hinblick auf
  die durchschnittliche Lebensdauer einen wesentlichen Teil des Lebens darstellt“; im entschiedenen Fall
  kann „bei einer rund dreijährigen Berufsunfähigkeit eines zur Tatzeit vierzigjährigen Mannes“ davon „noch
  nicht gesprochen werden“. Auch das legt einen unbestimmten Begriff aus (Präzisierung, keine Spannung).
  `dauerfolge` ist ein Parameter (Rechtsfrage, RS0092584: „Ob Tatfolgen schwere Dauerfolgen im Sinne § 85
  Z 1 StGB sind, ist eine Rechtsfrage.“); `drei_jahre_berufsunfaehigkeit_keine_dauerfolge`: Wird die
  dreijährige Berufsunfähigkeit nicht als Dauerfolge gewertet, bleibt es bei § 84 Abs 1
  (Misshandlungsvorsatz, bis drei Jahre); mit `dauerfolge := true` wären es 6 Monate bis 5 Jahre (§ 85
  Abs 1).
* **Konkurrenz der Beamtenqualifikation des § 84 Abs 2 (OGH RS0132358, `ECLI:AT:OGH0002:2018:RS0132358`,
  RS0090623, `ECLI:AT:OGH0002:1982:RS0090623`, RS0092697, `ECLI:AT:OGH0002:1975:RS0092697`):**
  RS0132358: „Die (selbständige) Qualifikation des § 84 Abs 4 StGB und die (unselbständige)
  Qualifikation des § 84 Abs 2 StGB konkurrieren echt. Es wird (wie hier bei Tat‑ und Opferidentität) ein
  Verbrechen nach § 84 Abs 4 StGB und ein Vergehen nach §§ 83 Abs 1, 84 Abs 2 StGB begründet.“
  RS0090623: „Die Qualifikation des § 84 Abs 2 StGB wird - anders als jene des § 84 Abs 1 StGB - durch die
  Unterstellung der Tat unter die Bestimmung des § 86 StGB nicht verdrängt.“ RS0092697: Verletzt der Täter
  „zunächst vorsätzlich schwer, woraus sodann dessen Tod erfolgt, so haftet er nach den §§ 83, 86 StGB und
  nicht (auch) nach § 84 Abs 1 StGB“. Der Wortlaut sagt zum Verhältnis von Abs 2 zu den
  Erfolgsqualifikationen nichts; die drei Rechtssätze ergänzen das Konkurrenzrecht und widersprechen sich
  nicht (Abs 1 wird verdrängt, Abs 2 nicht), und der Wortlaut geht nicht anders aus (keine Spannung).
  Im Modell liefert `beurteile` die Norm mit dem Strafrahmen nach dem Enderfolg; `echteKonkurrenzAbs2`
  zeigt das daneben stehende Vergehen, der Strafrahmen ändert sich nicht, weil Abs 2 (bis drei Jahre) unter
  der Hauptnorm liegt (`beamter_konkurriert_echt`).
* **OGH RS0135350** (`ECLI:AT:OGH0002:2025:RS0135350`): „Die in § 84 Abs 1 StGB definierten Erfolge sind
  untereinander gleichwertig.“ (Bestätigung: Dauer über 24 Tage und an sich schwere Verletzung führen im
  Modell zur selben Folge, `folge`.)
* **OGH RS0116244** (`ECLI:AT:OGH0002:2002:RS0116244`), **RS0112583**
  (`ECLI:AT:OGH0002:1999:RS0112583`), **RS0092585** (`ECLI:AT:OGH0002:1978:RS0092585`): Zu § 87 Abs 1
  genügt die Absicht, (auch nur) einen der Erfolge des § 84 Abs 1 herbeizuführen; die absichtliche
  schwere Körperverletzung kann nur durch eine schwere Verletzung nach § 84 Abs 1 begangen werden, nicht
  nach Abs 2 oder 3; der Täter muss den schweren Erfolg bezweckt haben (Bestätigung des Wortlauts
  „(§ 84 Abs. 1) absichtlich“; `absicht_ohne_schwere_nur_versuch`).
* **OGH RS0089559** (`ECLI:AT:OGH0002:1978:RS0089559`): Die schwere Dauerfolge muss beim Delikt nach § 87
  „zumindest fahrlässig im Sinne des § 7 Abs 2 StGB verschuldet werden“ (Bestätigung von § 7 Abs 2; im
  Modell steckt das in den Parametern `dauerfolge` und `tod`: sie bedeuten „herbeigeführt und
  zurechenbar“).
* **Verbrechen und erfolgsqualifizierte Delikte (Issue #96, teilweise: für § 85 beiläufig belegt, nicht
  ausdrücklich entschieden):** Ob §§ 85, 86 (Grunddelikt vorsätzlich, Folge nach § 7
  Abs 2 wenigstens fahrlässig) „vorsätzliche Handlungen“ im Sinn des § 17 Abs 1 und damit Verbrechen
  sind, entscheidet kein abgefragter Rechtssatz ausdrücklich. Für § 85 gibt es aber Entscheidungstexte, in
  denen der OGH selbst von einem „Verbrechen“ spricht: OGH 12 Os 81/19g vom 12. 8. 2019
  (`ECLI:AT:OGH0002:2019:0120OS00081.19G.0812.000`, `JJT_20190812_OGH0002_0120OS00081_19G0000_000`) in der
  Antwort auf eine Subsumtionsrüge: Angesichts dessen, dass der Angeklagte „lediglich eines auf einer
  Verletzungshandlung (US 2 f) beruhenden Verbrechens der Körperverletzung mit schweren Dauerfolgen schuldig
  erkannt wurde“, mache die Rüge nicht deutlich, „weshalb diesem – neben § 85 Abs 2 StGB – zusätzlich ein weiteres Verbrechen nach
  § 85 Abs 1 Z 2 StGB angelastet worden sein soll“ (so auch der Rubrum-Satz mit „Verbrechens der
  Körperverletzung mit schweren Dauerfolgen nach § 85 Abs 2 (iVm Abs 1 Z 3) StGB“ in OGH 12 Os 118/25g vom 12. 11. 2025,
  `ECLI:AT:OGH0002:2025:0120OS00118.25G.1112.000`). OGH 14 Os 137/20h vom 23. 3. 2021
  (`ECLI:AT:OGH0002:2021:0140OS00137.20H.0323.000`) betrifft den Fall dieses Modells (Misshandlungsvorsatz,
  Dauerfolge nur fahrlässig, Schädigung des Gehörs nach einem Stoß): Der Schuldspruch lautete auf
  „Verbrechens der Körperverletzung mit schweren Dauerfolgen nach § 85 Abs 1 Z 1 (erneut zu ergänzen:
  dritter Fall) StGB“; der OGH verwarf die Nichtigkeitsbeschwerde, ohne die Einteilung zu beanstanden (die
  Wiedergabe des Schuldspruchs ist keine eigene Aussage des OGH). Die Einordnung ist damit nicht Gegenstand
  der Entscheidung, sondern die stillschweigende Grundlage. Ein Rechtssatz, der § 17 Abs 1 auf
  erfolgsqualifizierte Delikte anwendet, wurde nicht gefunden (RS0089253 sagt nur: „Bei den
  erfolgsqualifizierten Delikten enthält die vorsätzliche Grundtat als selbständig strafbares Vorsatzdelikt
  stets einen Verstoß gegen die gebotene Vorsicht im Hinblick auf die Vermeidung des Erfolges.“; der Schluss
  auf § 17 ist Analogie). Beiläufig belegt ist auch § 84 Abs 4 und § 87 Abs 2, siehe
  Befunde, und für § 86: OGH RS0092154: „Handelt der Täter mit (zumindest bedingtem) Tötungsvorsatz, so kommt
  ausschließlich ein vorsätzliches Tötungsdelikt, nicht aber das Verbrechen nach §§ 83, 86 StGB oder jenes
  nach § 87 Abs 2 StGB in Betracht.“);
  Erläuterungen (RV 30 BlgNR XIII. GP; Bericht des Justizausschusses 959 BlgNR XIII. GP) wurden gesucht, der
  Bericht behandelt das Verbrechensmaß, nicht die Erfolgsqualifikation. Annahme des Modells
  (`vorsaetzlicheGrundtat`).
* **Abs 2 und Abs 4 Satz 1 (Issue #95, teilweise: Z 1 und Z 3 nach Wortlaut und Materialien beantwortet, Z 2 offen):** Ob das Angehörigen- und
  Berufsprivileg des § 88 Abs 2 Z 1 und 3 auch die schwere Körperverletzung des § 88 Abs 4 Satz 1 erfasst,
  beantwortet kein abgefragter Rechtssatz (§ 88 Abs 2: 35, § 88 Abs 4: 11 Treffer) und keine gefundene
  Entscheidung; die Materialien beantworten sie. Der Wortlaut von Abs 2 („so ist der Täter nach Abs. 1 nicht
  zu bestrafen“) nennt nur Abs 1; Abs 4 Satz 1 beginnt „Hat die Tat nach Abs. 1 eine schwere Körperverletzung
  […] zur Folge“. Das Strafrechtsänderungsgesetz 2015, BGBl. I Nr. 112/2015, fasste Abs 2 bis 4 neu und
  hatte in Z 3 noch ausdrücklich „die Körperverletzung nicht schwer (§ 84 Abs. 1)“ verlangt (Gesetzestext
  der Regierungsvorlage 689 BlgNR XXV. GP, 5, und des BGBl., im Bundesgesetzblatt selbst gelesen:
  https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2015_I_112/BGBLA_2015_I_112.pdfsig). Das JGG-ÄndG 2015,
  BGBl. I Nr. 154/2015, Art 2 Z 12 (in Kraft 1. 1. 2016, Art 3), strich diese Worte; der Bericht des
  Justizausschusses 929 BlgNR XXV. GP begründet das („Zu Z 12 (§ 88 Abs. 2 Z 3 StGB)“): „Es erscheint
  unsystematisch, in dieser Bestimmung besonders darauf hinzuweisen, dass die Verletzung nicht schwer sein
  darf, nicht aber in § 88 Abs. 2 Z 1 StGB. Der Umstand, dass es sich nicht um eine schwere Verletzung
  handeln darf, ergibt sich ohnehin aus der Systematik und Abs. 4.“ (gelesen auf parlament.gv.at:
  https://www.parlament.gv.at/dokument/XXV/I/929/fname_491557.pdf). Damit sind nach den Materialien Z 1 und
  Z 3 bei einer schweren Körperverletzung nicht anzuwenden; es gilt Abs 4 Satz 1 (bis 6 Monate). Das
  Modell folgt dem (`abs2_schuetzt_nicht_vor_abs4`). Das sind Materialien, keine Entscheidung eines
  Höchstgerichts; eine OGH-Entscheidung dazu wurde nicht gefunden. **Offen bleibt** die Ecke der Z 2: eine
  „an sich schwere“ Verletzung (§ 84 Abs 1) mit nicht mehr als vierzehntägiger Dauer. Die Erläuterungen
  zur Regierungsvorlage (689 BlgNR XXV. GP, 7 f) nehmen an, dass bei einer „an sich schweren aber mit einer
  Gesundheitsschädigung oder Berufsunfähigkeit von nicht mehr als 14 Tagen verbundenen Verletzung“ Ärzten
  „der allgemeine Straflosigkeitsgrund des Abs. 2 Z 2 zugutekommen“ würde, der Ausschussbericht spricht nur
  von Z 1 und Z 3. Dafür liefert das Modell weiter `Ergebnis.offenAbs2Abs4` (`offen_bei_z2_ecke`).

## Spannungen

### Materialien zu § 88 Abs 2 Z 2 bei „an sich schwerer“ Verletzung bis 14 Tage gehen nicht eindeutig zusammen
**Art:** Materialien

**Wortlaut:** § 88 Abs 2 Z 2: „aus der Tat keine Gesundheitsschädigung oder Berufsunfähigkeit einer anderen Person von mehr als vierzehntägiger Dauer erfolgt“; Abs 4 Satz 1: „Hat die Tat nach Abs. 1 eine schwere Körperverletzung (§ 84 Abs. 1) zur Folge“ (`NOR40177257`)

**Materialien:** Erläuterungen zur Regierungsvorlage 689 BlgNR XXV. GP: „bei einer zwar an sich schweren aber mit einer Gesundheitsschädigung oder Berufsunfähigkeit von nicht mehr als 14 Tagen verbundenen Verletzung würde Ärzten und Ärztinnen hingegen der allgemeine Straflosigkeitsgrund des Abs. 2 Z 2 zugutekommen“; Bericht des Justizausschusses 929 BlgNR XXV. GP, Zu Z 12: „Der Umstand, dass es sich nicht um eine schwere Verletzung handeln darf, ergibt sich ohnehin aus der Systematik und Abs. 4.“ (dort zu Z 1 und Z 3)

**Modell:** Z 1 und Z 3 schließen Abs 4 Satz 1 nicht aus (`abs2_schuetzt_nicht_vor_abs4`); für die Ecke der Z 2 liefert das Modell `Ergebnis.offenAbs2Abs4` statt einer Strafdrohung (`offen_bei_z2_ecke`).

## Befunde

* **Stufenleiter der Strafrahmen (`alle_normen_erreichbar`, `todesfolge_nie_milder`):** Von § 83
  Abs 1 (bis 1 Jahr) bis § 87 Abs 2 letzter Fall (5 bis 15 Jahre) führt jede Norm zu einem eigenen
  Ausgang; die Todesfolge ist bei vorsätzlicher Grundtat nie milder als dieselbe Tat ohne Todesfolge.
* **Verbrechen beginnt bei § 84 Abs 4 (`art_ueberblick`, `fahrlaessig_nie_verbrechen`):** § 83 und
  § 84 Abs 1 bis 3 sind Vergehen, § 84 Abs 4 und 5, §§ 85, 86, 87 Verbrechen, § 88 nie. Das gilt
  unter der Modellannahme, dass erfolgsqualifizierte Delikte (Grunddelikt vorsätzlich, Folge nach § 7
  Abs 2 fahrlässig) vorsätzliche Handlungen im Sinn des § 17 Abs 1 sind. Belegt ist das nur beiläufig für
  § 84 Abs 4 („ein Verbrechen nach § 84 Abs 4 StGB“, OGH RS0132358) und § 87 Abs 2 („nach § 87 Abs 2
  erster Qualifikationsfall StGB qualifizierten Verbrechen“, OGH RS0092634) und § 86 („das Verbrechen nach
  §§ 83, 86 StGB“, OGH RS0092154); für § 85 spricht der OGH in Entscheidungstexten beiläufig vom „Verbrechen
  der Körperverletzung mit schweren Dauerfolgen“ (12 Os 81/19g, 14 Os 137/20h; Issue #96), ein Rechtssatz
  oder eine Erläuterung dazu wurde nicht gefunden (Annahme bleibt).
* **Absicht hebt das Mindestmaß (`absicht_hebt_mindestmass`):** Dieselbe schwere Verletzung (30 Tage)
  ist bei Verletzungsvorsatz 6 Monate bis 5 Jahre (§ 84 Abs 4), bei Absicht 1 bis 10 Jahre (§ 87 Abs 1).
* **Seit 2020 mehr Schutz für Beamte und Gesundheitsberufe (`alte_fassung_milder`):** Die absichtliche
  schwere Körperverletzung an einem Beamten hat seit 1. 1. 2020 ein Mindestmaß von 2 statt 1 Jahr,
  die Körperverletzung an einer Person im Gesundheitsberuf bis 2 statt 1 Jahr. Für frühere Taten
  gilt nach § 61 Satz 2 die alte Fassung, sofern sie für den Täter in der Gesamtauswirkung günstiger
  war (`fassungNach61`; nur für diese Teile des Modells gezeigt, das Gesamtgünstigkeitsurteil bleibt
  Parameter `altGuenstiger`).
* **Der Angehörigenkreis des § 88 Abs 2 Z 1 ist enger als § 72 (`z1_enger_als_72`):** Vetter, Onkel
  oder Schwager sind Angehörige nach § 72 Abs 1, aber nicht privilegiert.
  `vetter_nicht_privilegiert`: Eine leicht fahrlässige Verletzung des Vetters mit 20 Tagen Dauer ist
  nach Abs 1 strafbar (bis 3 Monate), die des Bruders straflos.
* **Abs 2 Z 1 und Z 3 schützen nicht vor Abs 4 (`abs2_schuetzt_nicht_vor_abs4`):** Eine leicht fahrlässige
  Verletzung des Bruders mit 24 Tagen ist straflos, mit 25 Tagen (schwere Körperverletzung) strafbar bis
  6 Monate; ebenso beim Täter im Gesundheitsberuf. Das gilt nach den Materialien (Bericht des
  Justizausschusses 929 BlgNR XXV. GP, keine Entscheidung eines Höchstgerichts).
* **Offene Stelle nur noch in der Ecke der Z 2 (`offen_bei_z2_ecke`, `unterschied_zu_delikte`):** Bei einer
  „an sich schweren“ Verletzung von höchstens 14 Tagen liefert das Modell `offenAbs2Abs4`, während
  `StGB.Delikte.strafrahmenKv` dort stets bis 6 Monate gibt.
* **Das Modell stimmt mit `StGB.Delikte` überein, wo beide dasselbe regeln
  (`stimmt_mit_delikte`):** für die Fälle ohne Dauerfolge, Todesfolge, Absicht, § 84 Abs 3 und ohne die
  offene Stelle der Z 2.

## Nicht modelliert

* Kausalität und objektive Zurechnung der Folgen (Adäquanz, Risikozusammenhang; z. B. OGH RS0089176,
  RS0089147); die Parameter `dauerfolge` und `tod` setzen „herbeigeführt und zurechenbar“ voraus.
* Fahrlässige Tötung (§ 80) bei Todesfolge einer fahrlässigen Körperverletzung (`fahrlaessigeToetung80`:
  das Modell weiß nur, dass nicht § 88 gilt; §§ 80, 81 StGB siehe `StGB/FahrlaessigeToetung.lean`,
  `kv_tod_in_80_oder_81`), Versuch im Einzelnen (nur `versuchAbs87` als Strafdrohung,
  ohne Konkurrenz zu § 83), echte Konkurrenz von § 85 Abs 2 mit § 87 Abs 1 bei nicht eingetretener
  Dauerfolge (OGH RS0134127), Konkurrenz der Abs 2, 3, 5 des § 84 untereinander, mehrere Geschädigte.
* Der Fall des § 81 Abs 2 in § 88 Abs 3 (Berauschung), Geldstrafen (nur das Höchstmaß der
  Freiheitsstrafe), Strafzumessung (§ 32 ff), bedingte Nachsicht, Tagessatzhöhe.
* Wer „Beamter“ im Sinn des § 74 StGB ist und wann die Tat „während oder wegen“ der Aufgaben
  begangen wird; wer in einem „gesetzlich geregelten Gesundheitsberuf“ tätig ist (Parameter).
* Ermächtigungs- und Privatanklagedelikte, Verjährung im Einzelnen (siehe `StGB.AllgemeinerTeil`),
  Diversion (`StPO.Diversion`; im Fall 6.16 verbunden), Notwehr (`StGB.AllgemeinerTeil`; im Fall verbunden).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Koerperverletzung

open AllgemeinerTeil Delikte

/-! ## Sachverhalt -/

/-- Schuldform des Täters (Wertung, Parameter): Absicht auf den schweren Erfolg (§ 87 mit § 5 Abs 2),
    Verletzungs- oder Misshandlungsvorsatz (§ 83 Abs 1 bzw. Abs 2, mit fahrlässiger Folge nach § 7
    Abs 2) sowie leichte oder grobe Fahrlässigkeit (§ 88 mit § 6 Abs 3). -/
inductive Schuldform where
  | absichtSchwereKv
  | verletzungsvorsatz
  | misshandlungsvorsatz
  | leichteFahrlaessigkeit
  | grobeFahrlaessigkeit
  deriving DecidableEq, Repr

/-- Beziehung des Opfers zum Täter für § 88 Abs 2 Z 1 StGB. Der Kreis der Z 1 ist enger als der des
    § 72 Abs 1: `sonstigerAngehoeriger` (etwa Vetter, Onkel, Schwager) ist Angehöriger nach § 72,
    aber nicht von Z 1 erfasst. `lebensgefaehrte` steht für Personen, die nach § 72 Abs 2 wie
    Angehörige behandelt werden. -/
inductive Beziehung where
  | fremd
  | geradeLinie
  | ehegatte
  | eingetragenerPartner
  | geschwister
  | lebensgefaehrte
  | sonstigerAngehoeriger
  deriving DecidableEq, Repr

/-- Ist die Person nach § 72 StGB (Abs 1 oder Abs 2) Angehöriger oder wird sie so behandelt? -/
def istAngehoeriger72 : Beziehung → Bool
  | .fremd => false
  | _ => true

/-- § 88 Abs 2 Z 1 StGB: Das Opfer ist in auf- oder absteigender Linie verwandt oder verschwägert,
    Ehegatte, eingetragener Partner, Bruder oder Schwester oder nach § 72 Abs 2 wie ein Angehöriger zu
    behandeln. Sonstige Angehörige nach § 72 Abs 1 gehören nicht dazu. -/
def privilegiertZ1 : Beziehung → Bool
  | .fremd => false
  | .sonstigerAngehoeriger => false
  | _ => true

/-- Fassung der §§ 83 bis 87: bis 31. Dezember 2019 oder seit 1. Jänner 2020 (BGBl. I Nr. 105/2019,
    Art 4 und Art 26). -/
inductive Fassung where
  | bis2019
  | ab2020
  deriving DecidableEq, Repr

/-- Sachverhalt einer Körperverletzung aus Sicht der §§ 83 bis 88 StGB. Schuldform, „an sich schwer“,
    Dauerfolge, Todesfolge, Berufsgruppen und „begreiflicher Anlass“ sind Wertungen und Parameter. -/
structure Tat where
  schuld : Schuldform
  /-- Dauer der Gesundheitsschädigung oder Berufsunfähigkeit in Tagen (nicht die Heilungsdauer, siehe
      `## Rechtsprechung`; § 84 Abs 1, § 88 Abs 2 Z 2). -/
  gesundheitsschaedigungTage : Nat
  /-- „An sich schwere Verletzung oder Gesundheitsschädigung“ (§ 84 Abs 1; Rechtsfrage). -/
  anSichSchwer : Bool := false
  /-- Schwere Dauerfolge im Sinn des § 85 Abs 1 Z 1 bis 3 (Rechtsfrage), herbeigeführt und zurechenbar. -/
  dauerfolge : Bool := false
  /-- Tod des Opfers, herbeigeführt und zurechenbar (§ 86, § 87 Abs 2). -/
  tod : Bool := false
  /-- Beziehung des Opfers zum Täter (§ 88 Abs 2 Z 1). -/
  beziehung : Beziehung := .fremd
  /-- § 83 Abs 3 Z 1: Opfer mit Kontrolle oder Lenkung im öffentlichen Verkehr betraut. -/
  verkehrsbetrieb : Bool := false
  /-- § 83 Abs 3 Z 2 (seit 2020): Opfer im Gesundheitsberuf, in einer Rettungsorganisation oder als
      Organ der Feuerwehr tätig. -/
  gesundheitRettungFeuerwehr : Bool := false
  /-- Opfer ist Beamter, Zeuge oder Sachverständiger „während oder wegen“ der Aufgaben (§ 84 Abs 2,
      § 87 Abs 1a). -/
  amtsperson : Bool := false
  /-- § 84 Abs 3: mindestens drei selbstständige Taten ohne begreiflichen Anlass mit erheblicher Gewalt. -/
  dreiTaten84Abs3 : Bool := false
  /-- § 84 Abs 5: Lebensgefahr, verabredete Verbindung mit mindestens zwei Personen oder besondere Qualen. -/
  qualifikation84Abs5 : Bool := false
  /-- § 88 Abs 2 Z 3: Täter im Gesundheitsberuf, Körperverletzung in Ausübung des Berufes. -/
  taeterGesundheitsberuf : Bool := false
  /-- § 88 Abs 4 Satz 2 letzter Fall: schwere Körperverletzung einer größeren Zahl von Menschen. -/
  groessereZahlMenschen : Bool := false
  deriving DecidableEq, Repr

/-- Schwerste Folge der Tat. -/
inductive Folge where
  | keineSchwere
  /-- Schwere Körperverletzung im Sinn des § 84 Abs 1. -/
  | schwereKv
  /-- Schwere Dauerfolge im Sinn des § 85 Abs 1. -/
  | schwereDauerfolge
  | tod
  deriving DecidableEq, Repr

/-- Die schwerste Folge: Tod, sonst Dauerfolge (§ 85), sonst schwere Körperverletzung, das heißt eine
    länger als vierundzwanzig Tage dauernde Gesundheitsschädigung oder Berufsunfähigkeit oder eine an
    sich schwere Verletzung (§ 84 Abs 1; die Erfolge sind gleichwertig, OGH RS0135350). -/
def folge (t : Tat) : Folge :=
  if t.tod then .tod
  else if t.dauerfolge then .schwereDauerfolge
  else if 24 < t.gesundheitsschaedigungTage || t.anSichSchwer then .schwereKv
  else .keineSchwere

/-! ## Normen und Strafrahmen -/

/-- Die Bestimmung (Absatz und gegebenenfalls Fall), die den Strafrahmen einer Tat bestimmt. -/
inductive Norm where
  | n83Abs1 | n83Abs2 | n83Abs3
  | n84Abs1 | n84Abs2 | n84Abs3 | n84Abs4 | n84Abs5
  | n85Abs1 | n85Abs2
  | n86Abs1 | n86Abs2
  | n87Abs1 | n87Abs1a | n87Abs2Dauerfolge | n87Abs2DauerfolgeAmtsperson | n87Abs2Tod
  | n88Abs1 | n88Abs2Straflos | n88Abs3 | n88Abs4Satz1 | n88Abs4Satz2 | n88Abs4GroessereZahl
  deriving DecidableEq, Repr

/-- Strafdrohung (Höchst- und Mindestmaß der Freiheitsstrafe in Monaten; Geldstrafe als Alternative
    in § 83 Abs 1, 2 und § 88 Abs 1, 3, 4 Satz 1 nicht abgebildet) je Norm: §§ 83 Abs 1, 2 (bis 1 Jahr),
    83 Abs 3 (bis 2 Jahre), 84 Abs 1 bis 3 (bis 3 Jahre), 84 Abs 4, 5 und 85 Abs 1 (6 Monate bis
    5 Jahre), 85 Abs 2 und 86 Abs 1 und 87 Abs 1 (1 bis 10 Jahre), 86 Abs 2 und 87 Abs 2 (1 bis
    15 Jahre, bei Amtsperson 2 bis 15, bei Tod 5 bis 15), 87 Abs 1a (2 bis 10 Jahre), 88 Abs 1 (bis 3
    Monate), 88 Abs 3 und Abs 4 Satz 1 (bis 6 Monate), Abs 4 Satz 2 (bis 2 Jahre), letzter Fall
    (bis 3 Jahre); § 88 Abs 2: nicht zu bestrafen. -/
def rahmen : Norm → Strafdrohung
  | .n83Abs1 | .n83Abs2 => .freiheitsstrafeMonate 0 12
  | .n83Abs3 => .freiheitsstrafeMonate 0 24
  | .n84Abs1 | .n84Abs2 | .n84Abs3 => .freiheitsstrafeMonate 0 36
  | .n84Abs4 | .n84Abs5 | .n85Abs1 => .freiheitsstrafeMonate 6 60
  | .n85Abs2 | .n86Abs1 | .n87Abs1 => .freiheitsstrafeMonate 12 120
  | .n86Abs2 | .n87Abs2Dauerfolge => .freiheitsstrafeMonate 12 180
  | .n87Abs1a => .freiheitsstrafeMonate 24 120
  | .n87Abs2DauerfolgeAmtsperson => .freiheitsstrafeMonate 24 180
  | .n87Abs2Tod => .freiheitsstrafeMonate 60 180
  | .n88Abs1 => .freiheitsstrafeMonate 0 3
  | .n88Abs2Straflos => .straflos
  | .n88Abs3 | .n88Abs4Satz1 => .freiheitsstrafeMonate 0 6
  | .n88Abs4Satz2 => .freiheitsstrafeMonate 0 24
  | .n88Abs4GroessereZahl => .freiheitsstrafeMonate 0 36

/-- Ausgang der Prüfung. `offenAbs2Abs4` und `fahrlaessigeToetung80` heißen ausdrücklich „das Modell
    weiß es nicht“ und nicht „straflos“. -/
inductive Ergebnis where
  /-- Die Norm bestimmt den Strafrahmen der vollendeten Tat. -/
  | norm (n : Norm)
  /-- Absichtliche schwere Körperverletzung ohne eingetretene schwere Folge: nur Versuch (§ 15 Abs 1
      mit § 87 Abs 1; OGH RS0092582: bei keiner oder nur leichter Verletzung „kommt nur Versuch in
      Frage“). -/
  | versuchAbs87 (n : Norm)
  /-- Leichte Fahrlässigkeit und eine „an sich schwere“ Verletzung (§ 84 Abs 1) von höchstens 14 Tagen
      Dauer: ob § 88 Abs 2 Z 2 auch § 88 Abs 4 Satz 1 ausschließt, ist offen (die Materialien sind nur zu
      Z 1 und Z 3 eindeutig, siehe Kopf). Z 1 und Z 3 schließen Abs 4 Satz 1 nicht aus. -/
  | offenAbs2Abs4
  /-- Todesfolge bei fahrlässiger Körperverletzung: nicht mehr § 88, sondern § 80 oder § 81 (hier nicht
      modelliert, siehe `StGB.FahrlaessigeToetung.kv_tod_in_80_oder_81`). -/
  | fahrlaessigeToetung80
  deriving DecidableEq, Repr

/-- Strafdrohung eines Ergebnisses (`none`: das Modell kennt sie nicht). -/
def Ergebnis.strafdrohung : Ergebnis → Option Strafdrohung
  | .norm n => some (rahmen n)
  | .versuchAbs87 n => some (rahmen n)
  | .offenAbs2Abs4 => none
  | .fahrlaessigeToetung80 => none

/-- Prüfung einer Körperverletzung nach §§ 83 bis 88 StGB in der Fassung `f`: Der Strafrahmen folgt
    dem Enderfolg (Tod vor Dauerfolge vor schwerer Körperverletzung, OGH RS0092697). Bei Vorsatz auf
    die Verletzung gelten die Absätze „verletzt“ (§ 84 Abs 4, § 85 Abs 2, § 86 Abs 2), bei bloßem
    Misshandlungsvorsatz mit fahrlässiger Folge die Absätze „misshandelt“ (§ 84 Abs 1, § 85 Abs 1,
    § 86 Abs 1). Ohne schwere Folge gilt der strengste von § 84 Abs 5, Abs 2, Abs 3, § 83 Abs 3 und
    sonst § 83 Abs 1 oder 2. Fahrlässig: § 88 Abs 1 bis 4. In der Fassung `bis2019` fehlen § 83 Abs 3
    Z 2 und § 87 Abs 1a samt Abs 2 Zusatz. -/
def beurteile (f : Fassung) (t : Tat) : Ergebnis :=
  let berufsgruppe := t.verkehrsbetrieb || (f == .ab2020 && t.gesundheitRettungFeuerwehr)
  let amts87 := f == .ab2020 && t.amtsperson
  let ohneSchwere : Norm → Norm := fun grund =>
    if t.qualifikation84Abs5 then .n84Abs5
    else if t.amtsperson then .n84Abs2
    else if t.dreiTaten84Abs3 then .n84Abs3
    else if berufsgruppe then .n83Abs3
    else grund
  match t.schuld with
  | .absichtSchwereKv =>
    match folge t with
    | .tod => .norm .n87Abs2Tod
    | .schwereDauerfolge =>
      .norm (if amts87 then .n87Abs2DauerfolgeAmtsperson else .n87Abs2Dauerfolge)
    | .schwereKv => .norm (if amts87 then .n87Abs1a else .n87Abs1)
    | .keineSchwere => .versuchAbs87 (if amts87 then .n87Abs1a else .n87Abs1)
  | .verletzungsvorsatz =>
    match folge t with
    | .tod => .norm .n86Abs2
    | .schwereDauerfolge => .norm .n85Abs2
    | .schwereKv => .norm .n84Abs4
    | .keineSchwere => .norm (ohneSchwere .n83Abs1)
  | .misshandlungsvorsatz =>
    match folge t with
    | .tod => .norm .n86Abs1
    | .schwereDauerfolge => .norm .n85Abs1
    | .schwereKv => .norm (if t.qualifikation84Abs5 then .n84Abs5 else .n84Abs1)
    | .keineSchwere => .norm (ohneSchwere .n83Abs2)
  | .grobeFahrlaessigkeit =>
    match folge t with
    | .tod => .fahrlaessigeToetung80
    | .keineSchwere => .norm .n88Abs3
    | _ => .norm (if t.groessereZahlMenschen then .n88Abs4GroessereZahl else .n88Abs4Satz2)
  | .leichteFahrlaessigkeit =>
    match folge t with
    | .tod => .fahrlaessigeToetung80
    | .keineSchwere =>
      if privilegiertZ1 t.beziehung || t.gesundheitsschaedigungTage ≤ 14 || t.taeterGesundheitsberuf then
        .norm .n88Abs2Straflos
      else .norm .n88Abs1
    | _ =>
      -- Z 1 und Z 3 schützen nicht vor Abs 4 (Bericht des Justizausschusses 929 BlgNR XXV. GP, Zu Z 12);
      -- offen bleibt nur die Ecke der Z 2 (höchstens 14 Tage bei „an sich schwerer“ Verletzung).
      if t.gesundheitsschaedigungTage ≤ 14 then .offenAbs2Abs4
      else .norm .n88Abs4Satz1

/-- Ist die Grundtat vorsätzlich (für die Einteilung nach § 17 Abs 1)? Bei den erfolgsqualifizierten
    §§ 84 Abs 4, 85, 86, 87 ist das Grunddelikt vorsätzlich; das ist eine Modellannahme (§ 7 Abs 2:
    die schwere Folge genügt fahrlässig). Nur § 88 ist durchwegs fahrlässig. Für § 85 spricht der OGH
    beiläufig vom „Verbrechen“ (12 Os 81/19g, 14 Os 137/20h; Issue #96, teilweise), ein Rechtssatz fehlt. -/
def vorsaetzlicheGrundtat : Norm → Bool
  | .n88Abs1 | .n88Abs2Straflos | .n88Abs3 | .n88Abs4Satz1 | .n88Abs4Satz2
  | .n88Abs4GroessereZahl => false
  | _ => true

/-- Verbrechen oder Vergehen nach § 17 StGB (mit der Modellannahme von `vorsaetzlicheGrundtat`). -/
def Norm.art (n : Norm) : Deliktsart := deliktsart (vorsaetzlicheGrundtat n) (rahmen n)

/-- Daneben tritt bei Beamten ein echt konkurrierendes Vergehen nach §§ 83, 84 Abs 2 (OGH RS0132358:
    neben § 84 Abs 4; RS0090623: neben § 86). Nur diese belegten Fälle: Verletzungsvorsatz mit
    schwerer Körperverletzung (Abs 4) und vorsätzliche Grundtat mit Tod (§ 86). -/
def echteKonkurrenzAbs2 (t : Tat) : Bool :=
  t.amtsperson &&
    ((t.schuld == .verletzungsvorsatz && folge t == .schwereKv) ||
     ((t.schuld == .verletzungsvorsatz || t.schuld == .misshandlungsvorsatz) && folge t == .tod))

/-- § 61 Satz 2 StGB: Für eine Tat vor dem 1. Jänner 2020 gilt die alte Fassung, wenn sie für den
    Täter in der Gesamtauswirkung günstiger war (Wertung, Parameter `altGuenstiger`); sonst die
    neue. Taten ab 1. Jänner 2020: immer die neue. -/
def fassungNach61 (tatVor2020 altGuenstiger : Bool) : Fassung :=
  if tatVor2020 && altGuenstiger then .bis2019 else .ab2020

/-- Übersetzung in den Sachverhalt von `StGB.Delikte` (für Vergleich und für das VOG-Modul); die
    Absicht wird dort zum Verletzungsvorsatz, die Berufsgruppen werden zusammengefasst. -/
def Tat.toKv (t : Tat) : Koerperverletzung :=
  { schuld := match t.schuld with
      | .absichtSchwereKv | .verletzungsvorsatz => .verletzungsvorsatz
      | .misshandlungsvorsatz => .misshandlungsvorsatz
      | .leichteFahrlaessigkeit => .leichteFahrlaessigkeit
      | .grobeFahrlaessigkeit => .grobeFahrlaessigkeit
    gesundheitsschaedigungTage := t.gesundheitsschaedigungTage
    anSichSchwer := t.anSichSchwer
    geschuetzteBerufsgruppe := t.verkehrsbetrieb || t.gesundheitRettungFeuerwehr
    beamterZeugeSachverstaendiger := t.amtsperson
    qualifikation84Abs5 := t.qualifikation84Abs5
    opferAngehoeriger := privilegiertZ1 t.beziehung
    taeterGesundheitsberuf := t.taeterGesundheitsberuf
    groessereZahlMenschen := t.groessereZahlMenschen }

/-- Höchstmaß der Freiheitsstrafe in Monaten (lebenslang als 1200, keine Freiheitsstrafe als 0). -/
def hoechstmonate : Strafdrohung → Nat
  | .freiheitsstrafeMonate _ m => m
  | .lebenslang => 1200
  | _ => 0

/-- Höchstmaß eines Ergebnisses (0, wenn das Modell die Strafdrohung nicht kennt). -/
def Ergebnis.hoechst (e : Ergebnis) : Nat :=
  match e.strafdrohung with
  | some s => hoechstmonate s
  | none => 0

/-! ## Sätze -/

/-- Ein Sachverhalt mit Schuldform und Dauer, sonst ohne besondere Merkmale. -/
def einfach (s : Schuldform) (tage : Nat) : Tat :=
  { schuld := s, gesundheitsschaedigungTage := tage }

/-- Stimmt mit `StGB.Delikte` überein (Vorsatz): Ohne Dauerfolge, Todesfolge und § 84 Abs 3 liefern
    `beurteile` (Fassung ab 2020) und `strafrahmenKv` dieselbe Strafdrohung für Verletzungs- und
    Misshandlungsvorsatz. -/
theorem stimmt_mit_delikte_vorsatz (t : Tat) (h1 : t.tod = false) (h2 : t.dauerfolge = false)
    (h3 : t.dreiTaten84Abs3 = false)
    (hs : t.schuld = .verletzungsvorsatz ∨ t.schuld = .misshandlungsvorsatz) :
    (beurteile .ab2020 t).strafdrohung = some (strafrahmenKv t.toKv) := by
  by_cases ha : 24 < t.gesundheitsschaedigungTage <;> by_cases hb : t.anSichSchwer = true <;>
    by_cases hq : t.qualifikation84Abs5 = true <;> by_cases hm : t.amtsperson = true <;>
    by_cases hv : t.verkehrsbetrieb = true <;> by_cases hg : t.gesundheitRettungFeuerwehr = true <;>
    rcases hs with hs | hs <;>
    simp [beurteile, folge, Tat.toKv, strafrahmenKv, istSchwereKv, Ergebnis.strafdrohung, rahmen,
      h1, h2, h3, ha, hb, hq, hm, hv, hg, hs]

/-- Stimmt mit `StGB.Delikte` überein (Fahrlässigkeit), außer an der offenen Stelle: leichte
    Fahrlässigkeit und schwere Körperverletzung bei höchstens 14 Tagen Dauer (Z 2, „an sich schwere“
    Verletzung). Dort gibt `strafrahmenKv` bis 6 Monate (§ 88 Abs 4 Satz 1), `beurteile` lässt es offen. -/
theorem stimmt_mit_delikte_fahrlaessig (t : Tat) (h1 : t.tod = false) (h2 : t.dauerfolge = false)
    (hs : t.schuld = .leichteFahrlaessigkeit ∨ t.schuld = .grobeFahrlaessigkeit)
    (hoffen : ¬ (t.schuld = .leichteFahrlaessigkeit ∧ istSchwereKv t.toKv = true ∧
      t.gesundheitsschaedigungTage ≤ 14)) :
    (beurteile .ab2020 t).strafdrohung = some (strafrahmenKv t.toKv) := by
  by_cases ha : 24 < t.gesundheitsschaedigungTage <;> by_cases hb : t.anSichSchwer = true <;>
    by_cases hz : privilegiertZ1 t.beziehung = true <;> by_cases hg : t.taeterGesundheitsberuf = true <;>
    by_cases hk : t.groessereZahlMenschen = true <;> by_cases h14 : t.gesundheitsschaedigungTage ≤ 14 <;>
    rcases hs with hs | hs <;>
    simp_all [beurteile, folge, Tat.toKv, strafrahmenKv, istSchwereKv, Ergebnis.strafdrohung, rahmen,
      ← Nat.not_le]

/-- Befund: Wo `StGB.Delikte` und dieses Modul dasselbe regeln, geben sie dieselbe Strafdrohung
    (ohne Absicht, Dauerfolge, Todesfolge, § 84 Abs 3 und ohne die offene Stelle von § 88 Abs 2 mit
    Abs 4 in der Ecke der Z 2; dort gibt `strafrahmenKv` bis 6 Monate, dieses Modul nichts). -/
theorem stimmt_mit_delikte (t : Tat) (h1 : t.tod = false) (h2 : t.dauerfolge = false)
    (h3 : t.dreiTaten84Abs3 = false) (hs : t.schuld ≠ .absichtSchwereKv)
    (hoffen : ¬ (t.schuld = .leichteFahrlaessigkeit ∧ istSchwereKv t.toKv = true ∧
      t.gesundheitsschaedigungTage ≤ 14)) :
    (beurteile .ab2020 t).strafdrohung = some (strafrahmenKv t.toKv) := by
  cases hsch : t.schuld
  · exact absurd hsch hs
  · exact stimmt_mit_delikte_vorsatz t h1 h2 h3 (Or.inl hsch)
  · exact stimmt_mit_delikte_vorsatz t h1 h2 h3 (Or.inr hsch)
  · exact stimmt_mit_delikte_fahrlaessig t h1 h2 (Or.inl hsch) hoffen
  · exact stimmt_mit_delikte_fahrlaessig t h1 h2 (Or.inr hsch) hoffen

/-- Jede Norm kommt als Ausgang vor (Nicht-Leerheit der Entscheidungsfunktion). Gezeigt für die
    Fassung ab 2020: von § 83 Abs 1 bis § 87 Abs 2 Tod, dazu Versuch, die offene Stelle und die
    fahrlässige Tötung als Ausgänge. -/
theorem alle_normen_erreichbar :
    beurteile .ab2020 (einfach .verletzungsvorsatz 3) = .norm .n83Abs1 ∧
    beurteile .ab2020 (einfach .misshandlungsvorsatz 3) = .norm .n83Abs2 ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 3 with verkehrsbetrieb := true } = .norm .n83Abs3 ∧
    beurteile .ab2020 (einfach .misshandlungsvorsatz 30) = .norm .n84Abs1 ∧
    beurteile .ab2020 { einfach .misshandlungsvorsatz 3 with amtsperson := true } = .norm .n84Abs2 ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 3 with dreiTaten84Abs3 := true } = .norm .n84Abs3 ∧
    beurteile .ab2020 (einfach .verletzungsvorsatz 30) = .norm .n84Abs4 ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 3 with qualifikation84Abs5 := true } = .norm .n84Abs5 ∧
    beurteile .ab2020 { einfach .misshandlungsvorsatz 30 with dauerfolge := true } = .norm .n85Abs1 ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 30 with dauerfolge := true } = .norm .n85Abs2 ∧
    beurteile .ab2020 { einfach .misshandlungsvorsatz 30 with tod := true } = .norm .n86Abs1 ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 30 with tod := true } = .norm .n86Abs2 ∧
    beurteile .ab2020 (einfach .absichtSchwereKv 30) = .norm .n87Abs1 ∧
    beurteile .ab2020 { einfach .absichtSchwereKv 30 with amtsperson := true } = .norm .n87Abs1a ∧
    beurteile .ab2020 { einfach .absichtSchwereKv 30 with dauerfolge := true } = .norm .n87Abs2Dauerfolge ∧
    beurteile .ab2020 { einfach .absichtSchwereKv 30 with dauerfolge := true, amtsperson := true }
      = .norm .n87Abs2DauerfolgeAmtsperson ∧
    beurteile .ab2020 { einfach .absichtSchwereKv 30 with tod := true } = .norm .n87Abs2Tod ∧
    beurteile .ab2020 (einfach .leichteFahrlaessigkeit 20) = .norm .n88Abs1 ∧
    beurteile .ab2020 (einfach .leichteFahrlaessigkeit 10) = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 (einfach .grobeFahrlaessigkeit 10) = .norm .n88Abs3 ∧
    beurteile .ab2020 (einfach .leichteFahrlaessigkeit 30) = .norm .n88Abs4Satz1 ∧
    beurteile .ab2020 (einfach .grobeFahrlaessigkeit 30) = .norm .n88Abs4Satz2 ∧
    beurteile .ab2020 { einfach .grobeFahrlaessigkeit 30 with groessereZahlMenschen := true }
      = .norm .n88Abs4GroessereZahl ∧
    beurteile .ab2020 (einfach .absichtSchwereKv 3) = .versuchAbs87 .n87Abs1 ∧
    beurteile .ab2020 { einfach .leichteFahrlaessigkeit 3 with anSichSchwer := true } = .offenAbs2Abs4 ∧
    beurteile .ab2020 { einfach .leichteFahrlaessigkeit 3 with tod := true } = .fahrlaessigeToetung80 := by
  decide

/-- Befund (Zahlenbeispiel zu § 84 Abs 1, RS0092408): 24 Tage sind keine, 25 Tage eine schwere
    Körperverletzung. Ein Gipsverband zählt bis zur Abnahme (OGH RS0092408), auch wenn die Wunde
    früher verheilt wäre. -/
theorem gips_laenger_als_heilung :
    folge (einfach .misshandlungsvorsatz 24) = .keineSchwere ∧
    folge (einfach .misshandlungsvorsatz 25) = .schwereKv ∧
    beurteile .ab2020 (einfach .misshandlungsvorsatz 24) = .norm .n83Abs2 ∧
    beurteile .ab2020 (einfach .misshandlungsvorsatz 25) = .norm .n84Abs1 := by
  decide

/-- Befund (RS0092473, „an sich schwer“): Eine dreitägige, aber an sich schwere Verletzung ist eine
    schwere Körperverletzung; die Dauer spielt dann keine Rolle (OGH RS0135350: die Erfolge sind
    gleichwertig). -/
theorem an_sich_schwer_ohne_dauer :
    folge { einfach .verletzungsvorsatz 3 with anSichSchwer := true } = .schwereKv ∧
    beurteile .ab2020 { einfach .verletzungsvorsatz 3 with anSichSchwer := true } = .norm .n84Abs4 ∧
    beurteile .ab2020 (einfach .verletzungsvorsatz 3) = .norm .n83Abs1 := by
  decide

/-- Befund (RS0092616, „lange Zeit“): Eine dreijährige Berufsunfähigkeit (1095 Tage), die nicht als
    schwere Dauerfolge gewertet wird (OGH RS0092616), bleibt bei Misshandlungsvorsatz eine Tat nach
    § 84 Abs 1 (bis 3 Jahre, Vergehen); gewertet als Dauerfolge wären es 6 Monate bis 5 Jahre. -/
theorem drei_jahre_berufsunfaehigkeit_keine_dauerfolge :
    beurteile .ab2020 (einfach .misshandlungsvorsatz 1095) = .norm .n84Abs1 ∧
    (beurteile .ab2020 (einfach .misshandlungsvorsatz 1095)).strafdrohung
      = some (.freiheitsstrafeMonate 0 36) ∧
    beurteile .ab2020 { einfach .misshandlungsvorsatz 1095 with dauerfolge := true } = .norm .n85Abs1 ∧
    (beurteile .ab2020 { einfach .misshandlungsvorsatz 1095 with dauerfolge := true }).strafdrohung
      = some (.freiheitsstrafeMonate 6 60) := by
  decide

/-- Befund (RS0132358, Beamtenqualifikation): Verletzungsvorsatz, 30 Tage, an einem Beamten: Hauptnorm
    § 84 Abs 4 (Verbrechen), daneben echte Konkurrenz mit §§ 83 Abs 1, 84 Abs 2 (OGH RS0132358);
    bei Todesfolge die Hauptnorm § 86 Abs 1 statt § 84 Abs 1 (RS0092697), daneben Abs 2 (RS0090623).
    Ohne Beamteneigenschaft keine zusätzliche Konkurrenz. -/
theorem beamter_konkurriert_echt :
    let b : Tat := { einfach .verletzungsvorsatz 30 with amtsperson := true }
    beurteile .ab2020 b = .norm .n84Abs4 ∧ (Norm.n84Abs4).art = .verbrechen ∧
    echteKonkurrenzAbs2 b = true ∧
    echteKonkurrenzAbs2 (einfach .verletzungsvorsatz 30) = false ∧
    beurteile .ab2020 { einfach .misshandlungsvorsatz 30 with tod := true, amtsperson := true }
      = .norm .n86Abs1 ∧
    echteKonkurrenzAbs2 { einfach .misshandlungsvorsatz 30 with tod := true, amtsperson := true }
      = true := by
  decide

/-- Befund: Die Todesfolge ist bei vorsätzlicher Grundtat nie milder als dieselbe Tat ohne
    Todesfolge (Höchstmaß der Freiheitsstrafe), in beiden Fassungen. -/
theorem todesfolge_nie_milder (f : Fassung) (t : Tat) (hs : t.schuld ≠ .leichteFahrlaessigkeit)
    (hs2 : t.schuld ≠ .grobeFahrlaessigkeit) :
    (beurteile f { t with tod := false }).hoechst ≤ (beurteile f { t with tod := true }).hoechst := by
  obtain ⟨schuld, tage, ans, df, tod, bez, vk, ghr, am, d3, q5, tgb, gz⟩ := t
  cases schuld
  all_goals first | exact absurd rfl hs | exact absurd rfl hs2 | skip
  all_goals
    simp only [beurteile, folge]
    repeat' split
    all_goals simp_all [Ergebnis.hoechst, Ergebnis.strafdrohung, rahmen, hoechstmonate]

/-- Befund (§ 87 Abs 1, Zusatz der Absicht): Dieselbe schwere Verletzung (30 Tage) ist bei
    Verletzungsvorsatz 6 Monate bis 5 Jahre (§ 84 Abs 4), bei Absicht 1 bis 10 Jahre (§ 87 Abs 1). -/
theorem absicht_hebt_mindestmass :
    (beurteile .ab2020 (einfach .verletzungsvorsatz 30)).strafdrohung
      = some (.freiheitsstrafeMonate 6 60) ∧
    (beurteile .ab2020 (einfach .absichtSchwereKv 30)).strafdrohung
      = some (.freiheitsstrafeMonate 12 120) := by
  decide

/-- Rechtsprechung (OGH RS0092582, RS0092585, Bestätigung des Wortlauts „(§ 84 Abs. 1) absichtlich“):
    Ohne eingetretene schwere Folge bleibt die Absicht, schwer zu verletzen, ein Versuch. -/
theorem absicht_ohne_schwere_nur_versuch :
    beurteile .ab2020 (einfach .absichtSchwereKv 3) = .versuchAbs87 .n87Abs1 ∧
    beurteile .ab2020 (einfach .absichtSchwereKv 24) = .versuchAbs87 .n87Abs1 ∧
    beurteile .ab2020 (einfach .absichtSchwereKv 25) = .norm .n87Abs1 := by
  decide

/-- Befund (§ 17 Abs 1): Vergehen sind §§ 83, 84 Abs 1 bis 3 und § 88; Verbrechen sind § 84 Abs 4 und 5,
    §§ 85, 86, 87 (unter der Modellannahme von `vorsaetzlicheGrundtat`). -/
theorem art_ueberblick :
    (Norm.n83Abs1).art = .vergehen ∧ (Norm.n83Abs3).art = .vergehen ∧
    (Norm.n84Abs1).art = .vergehen ∧ (Norm.n84Abs2).art = .vergehen ∧
    (Norm.n84Abs3).art = .vergehen ∧ (Norm.n84Abs4).art = .verbrechen ∧
    (Norm.n84Abs5).art = .verbrechen ∧ (Norm.n85Abs1).art = .verbrechen ∧
    (Norm.n85Abs2).art = .verbrechen ∧ (Norm.n86Abs1).art = .verbrechen ∧
    (Norm.n86Abs2).art = .verbrechen ∧ (Norm.n87Abs1).art = .verbrechen ∧
    (Norm.n87Abs1a).art = .verbrechen ∧ (Norm.n87Abs2Tod).art = .verbrechen ∧
    (Norm.n88Abs4GroessereZahl).art = .vergehen := by
  decide

/-- Fall des Issues #96: Faustschlag mit Misshandlungsvorsatz, fahrlässig schwere Dauerfolge (Verlust des
    Sehvermögens): § 85 Abs 1 (6 Monate bis 5 Jahre), nach der Modellannahme ein Verbrechen; mit bloß
    fahrlässiger Grundtat (§ 88) wäre es ein Vergehen. -/
example : (Norm.n85Abs1).art = .verbrechen ∧ rahmen .n85Abs1 = .freiheitsstrafeMonate 6 60 ∧
    (Norm.n88Abs1).art = .vergehen := by
  decide

/-- Befund: Die fahrlässige Körperverletzung (§ 88) ist nie ein Verbrechen, auch nicht bei Strafdrohung
    bis 3 Jahre (§ 17 Abs 1: nur vorsätzliche Handlungen). -/
theorem fahrlaessig_nie_verbrechen (n : Norm) (h : vorsaetzlicheGrundtat n = false) :
    n.art = .vergehen := by
  simp [Norm.art, deliktsart, h]

/-- Befund (Fassungen und § 61): Die alte Fassung war für den Täter nie strenger. Die absichtliche
    schwere Körperverletzung an einem Beamten hatte bis 2019 ein Mindestmaß von 1 Jahr, seit 2020 von
    2 Jahren; die Körperverletzung an einer Person im Gesundheitsberuf war bis 2019 mit bis 1 Jahr,
    seit 2020 mit bis 2 Jahren bedroht. Für frühere Taten entscheidet § 61 Satz 2 (Parameter). -/
theorem alte_fassung_milder :
    let beamter : Tat := { einfach .absichtSchwereKv 30 with amtsperson := true }
    let pflege : Tat := { einfach .verletzungsvorsatz 3 with gesundheitRettungFeuerwehr := true }
    (beurteile .bis2019 beamter).strafdrohung = some (.freiheitsstrafeMonate 12 120) ∧
    (beurteile .ab2020 beamter).strafdrohung = some (.freiheitsstrafeMonate 24 120) ∧
    (beurteile .bis2019 pflege).strafdrohung = some (.freiheitsstrafeMonate 0 12) ∧
    (beurteile .ab2020 pflege).strafdrohung = some (.freiheitsstrafeMonate 0 24) ∧
    fassungNach61 true true = .bis2019 ∧ fassungNach61 true false = .ab2020 ∧
    fassungNach61 false true = .ab2020 := by
  decide

/-- Ohne die neuen Merkmale (Opfer im Gesundheitsberuf, Amtsperson) sind beide Fassungen gleich:
    Die Novelle 2019 ändert nur diese Fälle. -/
theorem fassungen_gleich_ohne_neue_merkmale (t : Tat) (h1 : t.gesundheitRettungFeuerwehr = false)
    (h2 : t.amtsperson = false) : beurteile .bis2019 t = beurteile .ab2020 t := by
  simp [beurteile, h1, h2]

/-- Befund (§ 88 Abs 2 Z 1): Der Kreis der Z 1 ist enger als der des § 72: Jeder Privilegierte ist
    Angehöriger, aber nicht jeder Angehörige ist privilegiert. -/
theorem z1_enger_als_72 :
    (∀ b : Beziehung, privilegiertZ1 b = true → istAngehoeriger72 b = true) ∧
    istAngehoeriger72 .sonstigerAngehoeriger = true ∧ privilegiertZ1 .sonstigerAngehoeriger = false := by
  refine ⟨?_, rfl, rfl⟩
  intro b
  cases b <;> simp [privilegiertZ1, istAngehoeriger72]

/-- Beispiel zu § 88 Abs 2 Z 1: Eine leicht fahrlässige Verletzung mit 20 Tagen Dauer ist beim Bruder
    straflos (Z 1), beim Vetter nach Abs 1 strafbar (bis 3 Monate), beim Fremden ebenso. -/
theorem vetter_nicht_privilegiert :
    let basis : Tat := einfach .leichteFahrlaessigkeit 20
    beurteile .ab2020 { basis with beziehung := .geschwister } = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 { basis with beziehung := .sonstigerAngehoeriger } = .norm .n88Abs1 ∧
    beurteile .ab2020 basis = .norm .n88Abs1 ∧
    (beurteile .ab2020 basis).strafdrohung = some (.freiheitsstrafeMonate 0 3) := by
  decide

/-- Befund (§ 88 Abs 2 Z 2): 14 Tage sind straflos, 15 strafbar; bei grober Fahrlässigkeit gilt Abs 2
    nie (Abs 3: bis 6 Monate). -/
theorem vierzehn_tage_grenze :
    beurteile .ab2020 (einfach .leichteFahrlaessigkeit 14) = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 (einfach .leichteFahrlaessigkeit 15) = .norm .n88Abs1 ∧
    beurteile .ab2020 (einfach .grobeFahrlaessigkeit 14) = .norm .n88Abs3 := by
  decide

/-- Materialien (Bericht des Justizausschusses 929 BlgNR XXV. GP, Zu Z 12: „Der Umstand, dass es sich nicht
    um eine schwere Verletzung handeln darf, ergibt sich ohnehin aus der Systematik und Abs. 4.“): Z 1
    (Angehöriger) und Z 3 (Gesundheitsberuf) schützen nicht vor § 88 Abs 4 Satz 1. Beidseitig an der
    Grenze von 24 und 25 Tagen: Beim Bruder und beim Täter im Gesundheitsberuf ist die 24 Tage dauernde
    Verletzung straflos, die 25 Tage dauernde strafbar bis 6 Monate (Vergehen); mit grober Fahrlässigkeit
    gilt Abs 4 Satz 2 (bis 2 Jahre). -/
theorem abs2_schuetzt_nicht_vor_abs4 :
    let bruder : Nat → Tat := fun tage => { einfach .leichteFahrlaessigkeit tage with beziehung := .geschwister }
    let arzt : Nat → Tat := fun tage =>
      { einfach .leichteFahrlaessigkeit tage with taeterGesundheitsberuf := true }
    beurteile .ab2020 (bruder 24) = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 (bruder 25) = .norm .n88Abs4Satz1 ∧
    (beurteile .ab2020 (bruder 25)).strafdrohung = some (.freiheitsstrafeMonate 0 6) ∧
    beurteile .ab2020 (arzt 24) = .norm .n88Abs2Straflos ∧
    beurteile .ab2020 (arzt 25) = .norm .n88Abs4Satz1 ∧
    beurteile .ab2020 { bruder 25 with schuld := .grobeFahrlaessigkeit } = .norm .n88Abs4Satz2 := by
  decide

/-- Offene Stelle (Z 2): Leichte Fahrlässigkeit, „an sich schwere“ Verletzung von 3 Tagen Dauer: das
    Modell lässt offen, ob § 88 Abs 2 Z 2 auch § 88 Abs 4 Satz 1 ausschließt; die Erläuterungen zur
    Regierungsvorlage (689 BlgNR XXV. GP) sprechen für Straflosigkeit, der Ausschussbericht nur von Z 1 und
    Z 3. `StGB.Delikte.strafrahmenKv` gibt dort bis 6 Monate. Mit grober Fahrlässigkeit gilt Abs 2 nie
    (Abs 4 Satz 2). Gegenprobe: dieselbe Verletzung mit 15 Tagen ist keine Ecke der Z 2 mehr. -/
theorem offen_bei_z2_ecke :
    let t : Tat := { einfach .leichteFahrlaessigkeit 3 with anSichSchwer := true }
    beurteile .ab2020 t = .offenAbs2Abs4 ∧ (beurteile .ab2020 t).strafdrohung = none ∧
    beurteile .ab2020 { t with schuld := .grobeFahrlaessigkeit } = .norm .n88Abs4Satz2 ∧
    beurteile .ab2020 { t with gesundheitsschaedigungTage := 15 } = .norm .n88Abs4Satz1 := by
  decide

/-- Unterschied zu `StGB.Delikte`: nur in der Ecke der Z 2 (höchstens 14 Tage bei einer „an sich
    schweren“ Verletzung) ist der Fall dort mit Höchstmaß 6 Monate beantwortet, hier offen. Bei Z 1 und
    Z 3 stimmen beide überein (bis 6 Monate). -/
theorem unterschied_zu_delikte :
    let z2 : Tat := { einfach .leichteFahrlaessigkeit 3 with anSichSchwer := true }
    let z1 : Tat := { einfach .leichteFahrlaessigkeit 30 with beziehung := .geschwister }
    let z3 : Tat := { einfach .leichteFahrlaessigkeit 30 with taeterGesundheitsberuf := true }
    strafrahmenKv z2.toKv = .freiheitsstrafeMonate 0 6 ∧ (beurteile .ab2020 z2).strafdrohung = none ∧
    strafrahmenKv z1.toKv = .freiheitsstrafeMonate 0 6 ∧
    (beurteile .ab2020 z1).strafdrohung = some (strafrahmenKv z1.toKv) ∧
    strafrahmenKv z3.toKv = .freiheitsstrafeMonate 0 6 ∧
    (beurteile .ab2020 z3).strafdrohung = some (strafrahmenKv z3.toKv) ∧
    (beurteile .ab2020 (einfach .leichteFahrlaessigkeit 30)).strafdrohung
      = some (.freiheitsstrafeMonate 0 6) := by
  decide

end AustrianLawLean.StGB.Koerperverletzung
