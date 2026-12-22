import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.EO.Zustaendigkeit3

/-!
# Zuständigkeit für Bewilligung und Vollzug, Wahl des Gerichts und Ersuchen um Vollzug (§§ 5b, 5c, 6, 6a EO)

Welches Gericht eine Exekution auf das unbewegliche Vermögen und eine Exekution nach §§ 346 bis 355 bewilligt und vollzieht (§§ 5b, 5c), wann der Gläubiger zwischen mehreren zuständigen Gerichten wählt (§ 6) und wann das Bewilligungsgericht das Vollzugsgericht um den Vollzug ersucht (§ 6a). Das Gericht nach § 4 rechnet `Zustaendigkeit3.gerichteNach4` (Modul zu §§ 3 bis 5a) aus der Gerichtsstandslage des Verpflichteten (`gerichteLage5`, `antragLage5`); `gerichte5` und `antrag5` nehmen ein einzelnes Gericht nach § 4 als Eingabe und rechnen gleich, wenn es genau eines gibt (`antragLage5_wie_antrag5`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 5b (`NOR40233499`), § 5c (`NOR40233500`), § 6 (`NOR40233493`), § 6a (`NOR40233501`).

Zitate:
* **§ 5b EO:**
  * § 5b Abs 1 Satz 1: „Wenn die Exekution auf das unbewegliche Vermögen, nicht jedoch auf ein Superädifikat, zur Hereinbringung einer Geldforderung geführt wird, ist zur Bewilligung und zum Vollzug der Exekution das Gericht zuständig, welches das öffentliche Buch führt.“
  * § 5b Abs 1 Satz 2: „Befindet sich das unbewegliche Vermögen nicht im Sprengel des Gerichts, in dem das Buch geführt wird, so obliegt der Vollzug dem Bezirksgericht, in dem sich das unbewegliche Vermögen befindet.“
  * § 5b Abs 2: „Wenn die Exekution auf ein Superädifikat geführt wird, so ist zur Bewilligung und zum Vollzug der Exekution das Gericht zuständig, in dessen Sprengel sich das Superädifikat ganz oder mit seinen Hauptbestandteilen befindet.“
* **§ 5c EO:**
  * § 5c Abs 1 Satz 1: „Zur Bewilligung und zum Vollzug einer Exekution nach § 349 ist das Gericht zuständig, in dessen Sprengel sich der zu übergebende Gegenstand befindet.“
  * § 5c Abs 1 Satz 2: „Bei einer Exekution nach §§ 350 und 352 richtet sich die Zuständigkeit nach § 5b.“
  * § 5c Abs 1 Satz 3: „Bezieht sich eine Exekution nach §§ 351 auf unbewegliches Vermögen, so richtet sich die Zuständigkeit nach § 5b, andernfalls ist das Gericht nach § 4 zuständig.“
  * § 5c Abs 2: „Bei einer Exekution nach §§ 346 und 353 bis 355 ist zur Bewilligung und zum Vollzug das Gericht nach § 4 zuständig.“
  * § 5c Abs 3: „Eine Exekution zur Erwirkung einer Unterlassung kann auch bei dem Gericht beantragt werden, in dessen Sprengel die gegen den Exekutionstitel verstoßende Handlung gesetzt worden oder ihr Erfolg eingetreten ist.“
* **§ 6 EO:**
  * § 6 Satz 1: „Der Gläubiger hat die Wahl, bei welchem der zur Bewilligung der Exekution zuständigen Gerichte er die Bewilligung der Exekution beantragt, wenn er“
  * § 6 Z 1: „gleichzeitig mehrere Exekutionsmittel beantragt oder“
  * § 6 Z 2: „auf Grund desselben Exekutionstitels Exekution gegen mehrere Verpflichtete beantragt.“
* **§ 6a EO:**
  * § 6a Abs 1 Satz 1: „Wenn der Vollzug der bewilligten Exekution nicht dem Gericht obliegt, das die Exekution bewilligt hat, hat das Bewilligungsgericht von Amts wegen das Verfahren an das für den Vollzug zuständige Gericht (Vollzugsgericht) zu überweisen und dieses um den Exekutionsvollzug zu ersuchen.“
  * § 6a Abs 1 Satz 2: „Das Ersuchen erfasst auch die Zustellung der Exekutionsbewilligung.“
  * § 6a Abs 2: „Liegen die Voraussetzungen des Abs. 1 nicht bezüglich aller Exekutionsmittel vor, so hat das Bewilligungsgericht die Exekutionsbewilligung den Parteien und Beteiligten zuzustellen und die Verfahren, für die ihm der Vollzug obliegt, von den Verfahren, die von einem anderen Gericht zu vollziehen sind, zu trennen.“
  * § 6a Abs 3: „Das Vollzugsgericht hat die Parteien und Beteiligten über die Weiterführung des Verfahrens zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 5b (0 Treffer), § 5c (2 Treffer, beide gelesen), § 6 (7 Treffer, alle gelesen), § 6a (0 Treffer). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 5c, OGH **RS0142808** (`ECLI:AT:OGH0002:2026:RS0142808`, 3Ob207/25z; 2026-01-27): »Im Rahmen einer Unterlassungsexekution aufgrund eines auf einer Persönlichkeitsrechtsverletzung beruhenden Exekutionstitels ist auch bei einem österreichweit online abrufbaren Titelverstoß (neben dem Wohnsitz bzw gewöhnlichen Aufenthalt des Urhebers) nur jener Ort Erfolgsort im Sinn des § 5c Abs 3 EO, an dem sich der Mittelpunkt der Interessen des Betreibenden befindet.« Einordnung: Engt den Erfolgsort ein (siehe Spannungen, `erfolgsort5c`, `erfolgsort5c_sichten`).
* § 5c, OGH **RS0134225** (`ECLI:AT:OGH0002:2022:RS0134225`, 3Ob207/22w; 2022-12-15): »Ist der Erfolg der gegen den Exekutionstitel verstoßenden Handlung (§ 355 EO) österreichweit eingetreten, so hat der Betreibende – ohne dass es einer Ordination bedürfte – die Wahl, welches Bezirksgericht er als örtlich zuständig in Anspruch nimmt.« Einordnung: Bestätigt den Wortlaut (`erfolgsort5c`: jeder Sprengel ist Erfolgsort); für Persönlichkeitsrechtsverletzungen im Netz durch RS0142808 eingeschränkt.
* § 6, OGH **RS0000197** (`ECLI:AT:OGH0002:1974:RS0000197`, 3Ob34/74; 3Ob19/90; 3Ob13/11z; 3Ob158/14b; 2014-10-22): »Gem § 6 EO hat der betreibende Gläubiger bei gleichzeitigem Antrag auf Bewilligung mehrerer Exekutionsarten, für welche an sich verschiedene Gerichte zuständig wären, die Wahl, bei welchem der zum Einschreiten als Exekutionsgericht zuständigen Gerichte er um die Exekutionsbewilligung ansuchen will. An dieser Zuständigkeit zur Exekutionsbewilligung vermag auch nichts zu ändern, dass zum Exekutionsvollzug ein anderes Gericht so zufolge § 18 Z 3 EO - in Verbindung mit BGBl 1954/200 das Exekutionsgericht Wien - zuständig ist (ebenso Heller-Berger-Stix, 311, SZ 6/18 ua).« Einordnung: Bestätigt den Wortlaut; die Wahl betrifft nur die Bewilligung, der Vollzug folgt § 6a (`wahl6_mit_6a`). Der Hinweis auf § 18 Z 3 betrifft eine frühere Fassung.
* § 6, OGH **RS0126599** (`ECLI:AT:OGH0002:2011:RS0126599`, 3Ob13/11z; 2011-02-23): »§ 6 Z 2 EO ist nicht auf den Fall anzuwenden, dass mit dem Antrag auf Naturalexekution (hier: Unterlassungsexekution) eine Forderungsexekution zur Hereinbringung der Kosten des Exekutionsantrags beantragt wird.« Einordnung: Zu einer früheren Fassung: In der Fassung vom 23. Februar 2011 (`NOR12038075`) betraf Z 2 das gleichzeitige Ansuchen um mehrere Exekutionsarten, heute Z 1. Engt die Wahl ein (siehe Spannungen, `wahl6`, `wahl6_kosten_sichten`).
* § 6, OGH **RS0107708** (`ECLI:AT:OGH0002:1997:RS0107708`, 3Ob2433/96g; 1997-04-23): »Die Sammelzuständigkeit bleibt auch für weitere Strafanträge nach § 355 EO aufrecht, selbst wenn ein Verpflichteter seinen Sitz in einem anderen Sprengel hat.« Einordnung: Weitere Strafanträge nach § 355 sind nicht modelliert (Fortdauer der Zuständigkeit).
* § 6, LG für ZRS Wien (zweite Instanz, Rechtssatz RWZ0000003; nicht OGH) **RWZ0000003** (`ECLI:AT:LG00003:1997:RWZ0000003`, 40R762/96x; 1997-02-04): »Verbindung des Exekutionsantrages auf Fahrnisexekution und auf Räumungsexekution in einem anderen Sprengel. Gemäß § 6 iVm § 4 EO idF der EO-Novelle 1995 hat der betreibende Gläubiger, wenn in verschiedenen Gerichtssprengeln Exekutionshandlungen vorzunehmen wären, die Wahl, bei welchem der zum Einschreiten als Exekutionsgericht zuständigen Gerichte er um Bewilligung der Exekution ansucht. Dieses wahlweise aufgerufene Exekutionsgericht entscheidet auch über die Exekutionsanträge, für die es sonst nicht zuständig wäre.« Einordnung: Zu einer früheren Fassung (EO-Novelle 1995); bestätigt die Wahl nach Z 1 (`wahl6_beispiele`, `wahl6_mit_6a`).
* § 6, OGH **RS0000199** (`ECLI:AT:OGH0002:1978:RS0000199`, 3Ob148/78; 1978-11-14): »Hat der Geschädigte nur den Schädiger auf Schadenersatz belangt und gegen ihn einen Exekutionstitel erwirkt, dann kann ihm die Exekution auf den dem Schädiger gegen den Haftpflichtversicherer gem § 149 VersVG zustehenden Befreiungsanspruch nicht mit der Begründung verweigert werden, daß ihm ein Rechtsschutzbedürfnis hiefür wegen des Direktanspruches gegen den Haftpflichtversicherer fehle.« Einordnung: Betrifft nicht die Zuständigkeit; nicht modelliert.
* § 6, OGH **RS0000079** (`ECLI:AT:OGH0002:1976:RS0000079`, 3Ob146/76 (3Ob147/76); 1976-11-09): »Die Entscheidung über den mit der Impugnationsklage verbundenen Aufschiebungsantrag stellt, auch wenn sie unrichtigerweise im Prozeßakt des Exekutionsgerichtes getroffen wurde, eine im Exekutionsverfahren ergangene Entscheidung dar. Die Parteien sind daher als betreibende Gläubigerin und Verpflichtete (§§ 3, 6 EO) zu bezeichnen.« Einordnung: Bezeichnung der Parteien; nicht modelliert.
* § 6, OGH **RS0000152** (`ECLI:AT:OGH0002:1976:RS0000152`, 3Ob117/76; 1976-09-07): »Das Wahlrecht des betreibenden Gläubigers gem § 6 EO gilt nicht nur für den Fall der ausschließlichen Zuständigkeit des Exekutionsgerichtes zur Exekutionsbewilligung (§ 4 Abs 1 Z 6 EO), sondern auch dann, wenn um Bewilligung der Exekution entweder beim Titelgericht oder beim Exekutionsgericht angesucht werden kann (§ 4 Abs 2 EO).« Einordnung: Zu einer früheren Fassung des § 4; im Modell sind alle zuständigen Gerichte Eingabe von `wahl6`, gleich aus welchem Grund sie zuständig sind.

## Spannungen

### Erfolgsort bei Persönlichkeitsrechtsverletzungen im Netz
**Art:** Einschränkung

**Wortlaut:** § 5c Abs 3 EO: „Eine Exekution zur Erwirkung einer Unterlassung kann auch bei dem Gericht beantragt werden, in dessen Sprengel die gegen den Exekutionstitel verstoßende Handlung gesetzt worden oder ihr Erfolg eingetreten ist.“ (`NOR40233500`)

**Rechtsprechung:** OGH RS0142808, Entscheidung von 2026: »nur jener Ort Erfolgsort im Sinn des § 5c Abs 3 EO, an dem sich der Mittelpunkt der Interessen des Betreibenden befindet.«

**Modell:** `erfolgsort5c` rechnet beide Sichten: Nach dem Wortlaut ist bei österreichweitem Erfolg jeder Sprengel Erfolgsort (so auch RS0134225); nach der Rechtsprechung bei einem online abrufbaren Verstoß gegen einen Titel aus einer Persönlichkeitsrechtsverletzung nur der Sprengel des Mittelpunkts der Interessen (anderswo `ausgeschlossen`). `antragBeide5` gibt dort `offen`; `erfolgsort5c_sichten` zeigt den Unterschied.

### Keine Wahl für die bloße Kostenexekution neben einer Naturalexekution
**Art:** Einschränkung

**Wortlaut:** § 6 EO: „Der Gläubiger hat die Wahl, bei welchem der zur Bewilligung der Exekution zuständigen Gerichte er die Bewilligung der Exekution beantragt, wenn er“ „gleichzeitig mehrere Exekutionsmittel beantragt oder“ (`NOR40233493`)

**Rechtsprechung:** OGH RS0126599, Entscheidung von 2011 zu Z 2 der damaligen Fassung (heute Z 1): »§ 6 Z 2 EO ist nicht auf den Fall anzuwenden, dass mit dem Antrag auf Naturalexekution (hier: Unterlassungsexekution) eine Forderungsexekution zur Hereinbringung der Kosten des Exekutionsantrags beantragt wird.«

**Modell:** `wahl6` rechnet beide Sichten: Nach dem Wortlaut sind auch dann mehrere Exekutionsmittel beantragt (Wahl unter allen zuständigen Gerichten, `besteht`), nach der Rechtsprechung gilt die Wahl nicht: Ein Gericht, das nur für die Kostenexekution zuständig wäre, ist `ausgeschlossen`; für das Gericht der Naturalexekution sagt der Rechtssatz nichts (‚nicht geregelt‘). `wahl6_kosten_sichten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vollzug bei einem Antrag nach § 5c Abs 3:** Abs 3 sagt nur, wo die Unterlassungsexekution ‚beantragt‘ werden kann, nicht, wer sie vollzieht. `antrag5` rechnet nur den Antrag; der Vollzug bleibt beim Gericht nach § 4 (`gerichte5`).
* **Wer stellt zu, wenn mehrere Vollzugsgerichte ersucht werden (§ 6a Abs 1 Satz 2):** Jedes Ersuchen erfasst die Zustellung; ob jedes Vollzugsgericht oder nur eines zustellt, sagt der Text nicht. `zustellung6a` nennt nur, dass die Vollzugsgerichte zustellen.
* **‚nicht bezüglich aller‘ (§ 6a Abs 2):** Obliegt der Vollzug aller Exekutionsmittel dem Bewilligungsgericht, liegen die Voraussetzungen des Abs 1 für keines vor; dem Wortlaut nach also ‚nicht bezüglich aller‘, und Abs 2 gilt (Zustellung durch das Bewilligungsgericht, die Trennung ist gegenstandslos). Ob Abs 2 nur den Fall ‚für einige, aber nicht für alle‘ meint, sagt der Text nicht. Beide Lesarten sind Eingabe (`Lesart6a`); sie weichen nur in diesem Fall ab (`lesarten6a_abweichung`).
* **Antrag mit einem einzigen Exekutionsmittel gegen einen Verpflichteten (§ 6):** § 6 sagt dazu nichts (‚nicht geregelt‘, `wahl6`); kein Umkehrschluss.

## Befunde

Das Modul `Zustaendigkeit5b` bildet §§ 5b, 5c, 6 und 6a in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Ersuchen bei der Lage (`ersuchen5b_gdw`):** Bei verbüchertem Vermögen bewilligt das Buchgericht, der Vollzug obliegt dem Gericht der Lage (`gerichte5b`, Abs 1 Satz 2); um den Vollzug ist nach § 6a Abs 1 für alle Gerichte genau dann zu ersuchen, wenn das Vermögen nicht im Sprengel des Buchgerichts liegt, beim Superädifikat nie.
* **Abgleich mit `JN.Zustaendigkeit` (`superaedifikat5b_wie_81JN`, `buecherlich5b_und_81JN`):** Beim Superädifikat bewilligt dasselbe Gericht, bei dem eine dingliche Klage über ein unbewegliches Gut desselben Sprengels anzubringen ist. Abweichung: Bei verbüchertem Vermögen außerhalb des Sprengels des Buchgerichts bewilligt das Buchgericht, die dingliche Klage gehört zum Gericht der Lage.
* **Wahl und Vollzug (`wahl6_mit_6a`, RS0000197, RWZ0000003):** Wählt der Gläubiger für Liegenschafts- und Fahrnisexekution das Buchgericht, bleibt es Bewilligungsgericht, beide Vollzüge sind zu ersuchen und die Vollzugsgerichte stellen zu; wählt er das Gericht nach § 4, stellt dieses zu und trennt die Verfahren.
* **Zerlegung (`teile6a_zerlegung`):** Die Trennung nach § 6a Abs 2 verteilt für alle Listen jedes Verfahren auf genau einen Teil.
* **Verweis auf § 4 (`verweis5c_auf4`, `antragLage5_wie_antrag5`, `antragLage5_beispiele`):** Für alle Gerichtsstandslagen sind bei §§ 346, 353 bis 355 und § 351 ohne unbewegliches Vermögen genau die Gerichte nach `Zustaendigkeit3.gerichteNach4` zur Bewilligung zuständig und vollziehen selbst; mit genau einem allgemeinen Gerichtsstand rechnet `antragLage5` wie `antrag5`. Ohne allgemeinen Gerichtsstand im Inland gibt § 4 ohne Vermögen kein Gericht; die Unterlassung kann dann nur am Handlungs- oder Erfolgsort beantragt werden.
* **§ 6 mit §§ 4 und 5b (`wahl6_mit_4_und_5b`):** Die Liste der zuständigen Gerichte bildet sich aus `Zustaendigkeit3.gerichteNach4` (Fahrnis) und `gerichte5b` (Liegenschaft): Wahl zwischen dem Wohnsitzgericht und dem Buchgericht, nicht dem Gericht der Lage.
* **Unterlassung (`antrag5c_gericht4_handlungsort`):** Das Gericht nach § 4 und jeder Handlungsort sind in beiden Sichten zuständig; die Sichten weichen nur beim Erfolgsort ab.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Zuständigkeit oder Pflicht = `besteht`, ‚nur jener Ort‘ (RS0142808) und ‚nicht anzuwenden‘ (RS0126599) außerhalb = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. Gerichte sind wie in `JN.Zustaendigkeit` durch die Nummer ihres Sprengels bezeichnet; das Bezirksgericht der Lage ist dasjenige des Sprengels.
* Den Wohnsitz oder gewöhnlichen Aufenthalt des Urhebers, den RS0142808 neben dem Mittelpunkt der Interessen nennt, gibt der Nutzer als Handlungsort ein.
* Unmögliche Eingaben (Fall der Z 1 oder 2 mit weniger als zwei Exekutionsmitteln oder Verpflichteten, ein einzelner Antrag mit nicht genau einem, kein Exekutionsmittel in § 6a) geben `none`.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 57 Mutanten, 34 gültig, 32 getötet, 2 überlebt, 23 ungültig. Beide Überlebende sind gleichwertig:
* `antragBeide5` mit vertauschten Sichten: `beide5b` ist symmetrisch.
* `information6a` mit vertauschten Gerichten in `ersuchen6a`: `ersuchen6a` prüft nur die Gleichheit beider Gerichte.

Handmutanten für `gerichte5b`, `gerichte5` und `teile6a`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Zustaendigkeit5b/`): 11 Mutanten, 10 getötet, 1 überlebt. Getötet: Vollzug beim Buchgericht statt bei der Lage, Bewilligung bei der Lage statt beim Buchgericht, Vollzug des Superädifikats bei 0 (`gerichte5b_beispiele`); § 349 mit Bewilligung beim Gericht nach § 4, § 351 mit Bezug und § 352 beim Gericht nach § 4, § 346 mit Vollzug bei 0, Unterlassung mit Bewilligung bei 0 (`gerichte5c_beispiele`); vertauschte Teile und ein ungefilterter zweiter Teil in `teile6a` (`ersuchen6a_beispiele`). Gleichwertig überlebt: `then lage` statt `then buchgericht` in `gerichte5b`, weil dieser Zweig nur bei gleichem Buchgericht und gleicher Lage gilt.

Nachlauf nach der Anbindung an `Zustaendigkeit3` mit `-j 1 --def gerichteLage5 --def antragLage5`: 7 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 5 ungültig. Handmutanten für `gerichteLage5` (ohne gültigen Werkzeug-Mutanten): 6, alle getötet (Vollzug bei § 349 auf 0, leere Liste bei § 351 mit Bezug, § 352 und Geldforderung auf unbewegliches Vermögen, Vollzug nach § 4 auf 0, leere Liste nach § 4; `antragLage5_beispiele`, `verweis5c_auf4`, `antragLage5_wie_antrag5`). Der Handmutant zum Vollzug bei § 349 überlebte zuerst und ist mit einem neuen Teilsatz in `antragLage5_beispiele` getötet.

Nachlauf nach dem Review (`-j 1 --def gerichte5b --def wahl6 --def zustellung6a --def trennung6a`): 29 Mutanten, 15 gültig, 15 getötet, 0 überlebt, 14 ungültig. Der früher gleichwertige Handmutant in `gerichte5b` entfällt, weil das `if` gestrichen ist. Handmutanten (Kopien unter `~/scratch/eo/fix1/hand/`), alle getötet: `gerichte5b` mit Vollzug beim Buchgericht (`gerichte5b_beispiele`), `trennung6a` mit ‚nicht geregelt‘ bei der Lesart ‚auch für keines‘ und mit `besteht`, wenn Abs 1 für alle erfüllt ist (`ersuchen6a_beispiele`), `zustellung6a` mit ‚nicht geregelt‘ bei der Lesart ‚auch für keines‘ (`ersuchen6a_beispiele`), `wahl6` mit `besteht` für das Gericht der Naturalexekution nach der Rechtsprechung (`wahl6_kosten_sichten`).

## Nicht modelliert

Nicht abgebildet sind die Fortdauer der Sammelzuständigkeit für weitere Strafanträge nach § 355 (RS0107708) und die nicht einschlägigen Rechtssätze RS0000199 und RS0000079.

Alle Stellen der §§ 5b bis 6a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5b, 5c, 6, 6a EO, OGH RS0142808, RS0126599, RS0000197 | `erfolgsort5c_sichten`, `wahl6_kosten_sichten`, `ersuchen5b_gdw`, `wahl6_mit_6a`, `wahl6_mit_4_und_5b`, `antragLage5_wie_antrag5`, `buecherlich5b_und_81JN`

namespace AustrianLawLean.EO.Zustaendigkeit5b

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht5b where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zwei Sichten zusammen: gleich, dann dieser Ausgang; sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def beide5b (a b : Ausgang) : Ausgang := if a = b then a else .offen

/-! ## Die zuständigen Gerichte (§§ 5b und 5c) -/

/-- Die zuständigen Gerichte einer Exekution: das Gericht der Bewilligung und das des Vollzugs. Gerichte sind wie in `JN.Zustaendigkeit` durch die Nummer ihres Sprengels bezeichnet. -/
structure Gerichte where
  /-- Das Gericht, das zur Bewilligung zuständig ist. -/
  bewilligung : Nat
  /-- Das Gericht, dem der Vollzug obliegt. -/
  vollzug : Nat
  deriving DecidableEq, Repr

/-- Das unbewegliche Vermögen, auf das Exekution geführt wird (§ 5b). -/
inductive Unbeweglich5b where
  /-- Unbewegliches Vermögen, das kein Superädifikat ist: das Gericht, welches das öffentliche Buch führt, und der Sprengel des Bezirksgerichts, in dem sich das Vermögen befindet. -/
  | buecherlich (buchgericht lage : Nat)
  /-- Ein Superädifikat: der Sprengel, in dem es sich ganz oder mit seinen Hauptbestandteilen befindet. -/
  | superaedifikat (lage : Nat)
  deriving DecidableEq, Repr

/-- **§ 5b Abs 1 und 2:** Die Gerichte bei einer Exekution auf das unbewegliche Vermögen. Abs 1 Satz 1: Bewilligung und Vollzug beim Gericht, welches das öffentliche Buch führt; Satz 2: befindet sich das Vermögen nicht im Sprengel dieses Gerichts, obliegt der Vollzug dem Bezirksgericht der Lage. Liegt es im Sprengel des Buchgerichts, ist das Gericht der Lage das Buchgericht selbst; der Vollzug ist daher in beiden Fällen beim Gericht der Lage (`lage`). Abs 2: beim Superädifikat Bewilligung und Vollzug beim Gericht, in dessen Sprengel es sich ganz oder mit seinen Hauptbestandteilen befindet.
    * @key p5b/abs1/satz1
    * @key p5b/abs1/satz2
    * @key p5b/abs2 -/
def gerichte5b : Unbeweglich5b → Gerichte
  | .buecherlich buchgericht lage => ⟨buchgericht, lage⟩
  | .superaedifikat lage => ⟨lage, lage⟩

/-- Die Exekutionen, deren örtliche Zuständigkeit §§ 5b und 5c regeln. -/
inductive Exekution5 where
  /-- Exekution zur Hereinbringung einer Geldforderung auf das unbewegliche Vermögen (§ 5b). -/
  | geldforderungUnbeweglich (u : Unbeweglich5b)
  /-- Exekution nach § 346 (Herausgabe beweglicher Sachen). -/
  | p346
  /-- Exekution nach § 349 (Überlassung oder Räumung einer Liegenschaft, eines Gegenstands des Bergwerkseigentums oder eines Schiffs); der Sprengel, in dem sich der zu übergebende Gegenstand befindet. -/
  | p349 (lage : Nat)
  /-- Exekution nach § 350 (bücherliche Rechte) auf das genannte unbewegliche Vermögen. -/
  | p350 (u : Unbeweglich5b)
  /-- Exekution nach § 351 (Teilung); `some` das unbewegliche Vermögen, auf das sie sich bezieht, `none` kein unbewegliches Vermögen. -/
  | p351 (bezug : Option Unbeweglich5b)
  /-- Exekution nach § 352 (Versteigerung einer gemeinschaftlichen Liegenschaft). -/
  | p352 (u : Unbeweglich5b)
  /-- Exekution nach § 353 (vertretbare Handlungen). -/
  | p353
  /-- Exekution nach § 354 (unvertretbare Handlungen). -/
  | p354
  /-- Exekution nach § 355 zur Erwirkung einer Duldung. -/
  | duldung355
  /-- Exekution nach § 355 zur Erwirkung einer Unterlassung. -/
  | unterlassung355
  deriving DecidableEq, Repr

/-- **§§ 5b und 5c Abs 1 und 2:** Die Gerichte der Bewilligung und des Vollzugs. `gericht4` ist ein Gericht nach § 4 (Eingabe; aus der Gerichtsstandslage rechnet `gerichteLage5`). § 5c Abs 1 Satz 1: § 349 beim Gericht der Lage des zu übergebenden Gegenstands; Satz 2: §§ 350 und 352 nach § 5b; Satz 3: § 351 nach § 5b, wenn sie sich auf unbewegliches Vermögen bezieht, andernfalls nach § 4; Abs 2: §§ 346 und 353 bis 355 nach § 4.
    * @key p5c/abs1/satz1
    * @key p5c/abs1/satz2
    * @key p5c/abs1/satz3
    * @key p5c/abs2 -/
def gerichte5 (gericht4 : Nat) : Exekution5 → Gerichte
  | .geldforderungUnbeweglich u => gerichte5b u
  | .p346 => ⟨gericht4, gericht4⟩
  | .p349 lage => ⟨lage, lage⟩
  | .p350 u => gerichte5b u
  | .p351 (some u) => gerichte5b u
  | .p351 none => ⟨gericht4, gericht4⟩
  | .p352 u => gerichte5b u
  | .p353 => ⟨gericht4, gericht4⟩
  | .p354 => ⟨gericht4, gericht4⟩
  | .duldung355 => ⟨gericht4, gericht4⟩
  | .unterlassung355 => ⟨gericht4, gericht4⟩

/-- Wo der Erfolg der gegen den Exekutionstitel verstoßenden Handlung eingetreten ist (§ 5c Abs 3). -/
inductive Erfolg5c where
  /-- In den genannten Sprengeln. -/
  | orte (sprengel : List Nat)
  /-- Österreichweit; ob der Titel auf einer Verletzung von Persönlichkeitsrechten beruht und der Verstoß online abrufbar ist, und der Sprengel, in dem der Betreibende den Mittelpunkt seiner Interessen hat. -/
  | oesterreichweit (persoenlichkeitsrechtOnline : Bool) (mittelpunktDerInteressen : Nat)
  deriving DecidableEq, Repr

/-- **§ 5c Abs 3 (Erfolgsort, je Sicht):** Ist der Erfolg im Sprengel `g` eingetreten? Bei genannten Orten `besteht`, wenn `g` darunter ist, sonst sagt Abs 3 nichts (‚nicht geregelt‘). Bei österreichweitem Erfolg nach dem **Wortlaut** in jedem Sprengel (`besteht`; ebenso OGH RS0134225: Wahl ohne Ordination). Nach der **Rechtsprechung** bei einem online abrufbaren Verstoß gegen einen Titel aus einer Persönlichkeitsrechtsverletzung ‚nur jener Ort‘ des Mittelpunkts der Interessen des Betreibenden (OGH RS0142808): dort `besteht`, anderswo `ausgeschlossen`; sonst wie der Wortlaut.
    * @key p5c/abs3 -/
def erfolgsort5c (s : Sicht5b) (erfolg : Erfolg5c) (g : Nat) : Ausgang :=
  match erfolg with
  | .orte l => if l.contains g then .besteht else .nichtGeregelt
  | .oesterreichweit online mittelpunkt =>
    match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if online then (if g = mittelpunkt then .besteht else .ausgeschlossen) else .besteht

/-- **§§ 5b, 5c (Antrag, je Sicht):** Kann die Bewilligung beim Gericht `g` beantragt werden? Beim Bewilligungsgericht nach `gerichte5` `besteht`. Bei einer Exekution zur Erwirkung einer Unterlassung ‚auch‘ beim Gericht, in dessen Sprengel die verstoßende Handlung gesetzt wurde (`handlungsorte`, `besteht`) oder ihr Erfolg eingetreten ist (`erfolgsort5c`). Sonst ‚nicht geregelt‘ (Abs 3 gilt nicht für die Duldung).
    * @key p5c/abs3 -/
def antrag5 (s : Sicht5b) (gericht4 : Nat) (handlungsorte : List Nat) (erfolg : Erfolg5c) (e : Exekution5) (g : Nat) : Ausgang :=
  if (gerichte5 gericht4 e).bewilligung = g then .besteht
  else match e with
    | .unterlassung355 => if handlungsorte.contains g then .besteht else erfolgsort5c s erfolg g
    | _ => .nichtGeregelt

/-- **§ 5c Abs 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p5c/abs3 -/
def antragBeide5 (gericht4 : Nat) (handlungsorte : List Nat) (erfolg : Erfolg5c) (e : Exekution5) (g : Nat) : Ausgang :=
  beide5b (antrag5 .wortlaut gericht4 handlungsorte erfolg e g) (antrag5 .rechtsprechung gericht4 handlungsorte erfolg e g)

/-- **§ 5c mit § 4:** Die Gerichte der Bewilligung und des Vollzugs, wo § 5c auf das Gericht nach § 4 verweist, gerechnet über `Zustaendigkeit3.gerichteNach4` aus der Gerichtsstandslage des Verpflichteten (ohne Vermögen, weil §§ 346 und 351 bis 355 keine Geldforderung auf bewegliches Vermögen betreffen): je eines dieser Gerichte für Bewilligung und Vollzug. Hat der Verpflichtete im Inland keinen allgemeinen Gerichtsstand, ist die Liste leer (§ 4 Abs 2 hilft ohne Vermögen nicht). Sonst wie `gerichte5`.
    * @key p5c/abs1/satz1
    * @key p5c/abs1/satz2
    * @key p5c/abs1/satz3
    * @key p5c/abs2 -/
def gerichteLage5 (lage : JN.Zustaendigkeit.Gerichtsstandslage) (e : Exekution5) : List Gerichte :=
  match e with
  | .geldforderungUnbeweglich u => [gerichte5b u]
  | .p349 l => [⟨l, l⟩]
  | .p350 u => [gerichte5b u]
  | .p351 (some u) => [gerichte5b u]
  | .p352 u => [gerichte5b u]
  | _ => (Zustaendigkeit3.gerichteNach4 lage none).map fun g => ⟨g, g⟩

/-- **§ 5c mit § 4 (Antrag, je Sicht):** wie `antrag5`, das Gericht nach § 4 aber aus der Gerichtsstandslage (`gerichteLage5`).
    * @key p5c/abs2
    * @key p5c/abs3 -/
def antragLage5 (s : Sicht5b) (lage : JN.Zustaendigkeit.Gerichtsstandslage) (handlungsorte : List Nat) (erfolg : Erfolg5c)
    (e : Exekution5) (g : Nat) : Ausgang :=
  if (gerichteLage5 lage e).any (fun z => z.bewilligung == g) then .besteht
  else match e with
    | .unterlassung355 => if handlungsorte.contains g then .besteht else erfolgsort5c s erfolg g
    | _ => .nichtGeregelt

/-! ## Wahlrecht des Gläubigers (§ 6) -/

/-- Der Fall des Antrags (§ 6). -/
inductive Fall6 where
  /-- Z 1: gleichzeitig mehrere Exekutionsmittel. -/
  | mehrereExekutionsmittel
  /-- Z 2: auf Grund desselben Exekutionstitels gegen mehrere Verpflichtete. -/
  | mehrereVerpflichtete
  /-- Ein Exekutionsmittel gegen einen Verpflichteten. -/
  | einzeln
  deriving DecidableEq, Repr

/-- Ob neben einer Naturalexekution nur eine Forderungsexekution zur Hereinbringung der Kosten des Antrags beantragt wird (OGH RS0126599); dann die Prüfung, ob ein Gericht für die Naturalexekution zuständig ist. -/
inductive Kosten6 where
  /-- Kein solcher Fall. -/
  | keine
  /-- Neben einer Naturalexekution nur eine Forderungsexekution für die Kosten; `naturalexekution` prüft, ob ein Gericht für die Naturalexekution zuständig ist. -/
  | nebenNaturalexekution (naturalexekution : Nat → Bool)

/-- **§ 6 (je Sicht):** Hat der Gläubiger die Wahl, die Bewilligung beim Gericht `g` zu beantragen? `zustaendig`: je Exekutionsmittel (Z 1) bzw. je Verpflichtetem (Z 2) die Gerichte, die zur Bewilligung zuständig sind (als Prüfung je Gericht; etwa das Bewilligungsgericht aus `gerichte5`, das Gericht nach § 4 aus dem Modul zu §§ 3 bis 5a). In den Fällen der Z 1 und 2 hat er die Wahl unter allen diesen Gerichten (`besteht`); ein anderes Gericht nennt § 6 nicht (‚nicht geregelt‘). Ohne Fall der Z 1 oder 2 sagt § 6 nichts. Nach der **Rechtsprechung** gilt die Wahl nicht, wenn neben einer Naturalexekution nur eine Forderungsexekution zur Hereinbringung der Kosten des Antrags beantragt wird (OGH RS0126599, zu Z 2 der früheren Fassung, heute Z 1): Ein Gericht, das nur für die Kostenexekution zuständig wäre, ist `ausgeschlossen`; für das Gericht der Naturalexekution sagt der Rechtssatz nichts, dessen Zuständigkeit folgt nicht aus § 6 (‚nicht geregelt‘). Unmögliche Eingaben (Z 1 oder 2 mit weniger als zwei Einträgen, ein einzelner Antrag mit mehr oder weniger als einem): `none`.
    * @key p6/t1/satz1
    * @key p6/z1
    * @key p6/z2 -/
def wahl6 (s : Sicht5b) (f : Fall6) (kosten : Kosten6) (zustaendig : List (Nat → Bool)) (g : Nat) : Option Ausgang :=
  match f with
  | .einzeln => if zustaendig.length = 1 then some .nichtGeregelt else none
  | .mehrereExekutionsmittel =>
    if zustaendig.length < 2 then none
    else match s, kosten with
      | .rechtsprechung, .nebenNaturalexekution natural =>
        some (if natural g then .nichtGeregelt else .ausgeschlossen)
      | _, _ => some (if zustaendig.any (fun z => z g) then .besteht else .nichtGeregelt)
  | .mehrereVerpflichtete =>
    if zustaendig.length < 2 then none
    else some (if zustaendig.any (fun z => z g) then .besteht else .nichtGeregelt)

/-- Das Gericht `g` ist zur Bewilligung zuständig (Prüfung für `wahl6`).
    * Keine Stelle des Gesetzes; Baustein. -/
def Gerichte.zustaendig (z : Gerichte) (g : Nat) : Bool := z.bewilligung == g

/-! ## Ersuchen um Vollzug (§ 6a) -/

/-- **§ 6a Abs 1 Satz 1:** Obliegt der Vollzug eines Exekutionsmittels nicht dem Bewilligungsgericht, hat dieses von Amts wegen das Verfahren an das Vollzugsgericht zu überweisen und es um den Vollzug zu ersuchen (`besteht`); sonst ‚nicht geregelt‘.
    * @key p6a/abs1/satz1 -/
def ersuchen6a (bewilligungsgericht vollzugsgericht : Nat) : Ausgang :=
  if vollzugsgericht = bewilligungsgericht then .nichtGeregelt else .besteht

/-- Wie die Exekutionsmittel auf die Gerichte verteilt sind (§ 6a). -/
inductive Lage6a where
  /-- Der Vollzug aller Exekutionsmittel obliegt dem Bewilligungsgericht. -/
  | alleBeimBewilligungsgericht
  /-- Der Vollzug keines Exekutionsmittels obliegt dem Bewilligungsgericht (Abs 1 für alle). -/
  | keinesBeimBewilligungsgericht
  /-- Nur zum Teil (Abs 2). -/
  | teilweise
  deriving DecidableEq, Repr

/-- **§ 6a Abs 1 und 2 (Lage):** `vollzug`: je bewilligtem Exekutionsmittel das Gericht, dem der Vollzug obliegt. Kein Exekutionsmittel: `none`.
    * @key p6a/abs2 -/
def lage6a (bewilligungsgericht : Nat) (vollzug : List Nat) : Option Lage6a :=
  if vollzug.isEmpty then none
  else if vollzug.all (· = bewilligungsgericht) then some .alleBeimBewilligungsgericht
  else if vollzug.all (· ≠ bewilligungsgericht) then some .keinesBeimBewilligungsgericht
  else some .teilweise

/-- Lesarten von ‚nicht bezüglich aller Exekutionsmittel‘ (§ 6a Abs 2) für den Fall, dass der Vollzug aller Exekutionsmittel dem Bewilligungsgericht obliegt (Abs 1 für keines erfüllt). Keine Voreinstellung. -/
inductive Lesart6a where
  /-- Nach dem Wortlaut: ‚nicht bezüglich aller‘ umfasst auch ‚für keines‘; Abs 2 gilt. -/
  | auchFuerKeines
  /-- Nur der Fall ‚für einige, aber nicht für alle‘ (Abs 2 setzt eine Trennung voraus); für keines sagt § 6a nichts. -/
  | nurTeilweise
  deriving DecidableEq, Repr

/-- Wer die Exekutionsbewilligung zustellt (§ 6a). -/
inductive Zustellung6a where
  /-- Das Vollzugsgericht: das Ersuchen erfasst die Zustellung (Abs 1 Satz 2). -/
  | vollzugsgericht
  /-- Das Bewilligungsgericht den Parteien und Beteiligten (Abs 2). -/
  | bewilligungsgericht
  /-- § 6a sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 6a Abs 1 Satz 2 und Abs 2:** Wer stellt die Exekutionsbewilligung zu? Liegen die Voraussetzungen des Abs 1 für alle Exekutionsmittel vor, erfasst das Ersuchen die Zustellung (Vollzugsgericht); liegen sie nur für einige vor, das Bewilligungsgericht (Abs 2). Obliegt der Vollzug aller dem Bewilligungsgericht (Abs 1 für keines erfüllt), nach der Lesart `Lesart6a.auchFuerKeines` ebenfalls das Bewilligungsgericht (Abs 2), nach `Lesart6a.nurTeilweise` sagt § 6a nichts. Kein Exekutionsmittel: `none`.
    * @key p6a/abs1/satz2
    * @key p6a/abs2 -/
def zustellung6a (l : Lesart6a) (bewilligungsgericht : Nat) (vollzug : List Nat) : Option Zustellung6a :=
  (lage6a bewilligungsgericht vollzug).map fun
    | .keinesBeimBewilligungsgericht => .vollzugsgericht
    | .teilweise => .bewilligungsgericht
    | .alleBeimBewilligungsgericht => match l with
      | .auchFuerKeines => .bewilligungsgericht
      | .nurTeilweise => .nichtGeregelt

/-- **§ 6a Abs 2 (Trennung):** Liegen die Voraussetzungen des Abs 1 nicht bezüglich aller Exekutionsmittel vor, hat das Bewilligungsgericht die Verfahren, für die ihm der Vollzug obliegt, von den übrigen zu trennen (`besteht`). Obliegt der Vollzug aller dem Bewilligungsgericht: nach `Lesart6a.auchFuerKeines` `besteht` (die Trennung ist dann gegenstandslos, `teile6a` lässt den zweiten Teil leer), nach `Lesart6a.nurTeilweise` ‚nicht geregelt‘. Liegen die Voraussetzungen für alle vor: ‚nicht geregelt‘. Kein Exekutionsmittel: `none`.
    * @key p6a/abs2 -/
def trennung6a (l : Lesart6a) (bewilligungsgericht : Nat) (vollzug : List Nat) : Option Ausgang :=
  (lage6a bewilligungsgericht vollzug).map fun
    | .teilweise => .besteht
    | .keinesBeimBewilligungsgericht => .nichtGeregelt
    | .alleBeimBewilligungsgericht => match l with
      | .auchFuerKeines => .besteht
      | .nurTeilweise => .nichtGeregelt

/-- **§ 6a Abs 2 (Teile):** Die Verfahren, deren Vollzug dem Bewilligungsgericht obliegt, und die, die ein anderes Gericht vollzieht (je das Vollzugsgericht).
    * @key p6a/abs2 -/
def teile6a (bewilligungsgericht : Nat) (vollzug : List Nat) : List Nat × List Nat :=
  (vollzug.filter (· = bewilligungsgericht), vollzug.filter (· ≠ bewilligungsgericht))

/-- **§ 6a Abs 3:** Das Vollzugsgericht hat die Parteien und Beteiligten über die Weiterführung des Verfahrens zu informieren: `besteht` für das Gericht, an das nach Abs 1 überwiesen wird; sonst ‚nicht geregelt‘.
    * @key p6a/abs3 -/
def information6a (bewilligungsgericht vollzugsgericht : Nat) : Ausgang :=
  if ersuchen6a bewilligungsgericht vollzugsgericht = .besteht then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 5b Abs 1 und 2:** Buchgericht 3, Liegenschaft im Sprengel 3: Bewilligung und Vollzug in 3; Liegenschaft im Sprengel 5: Bewilligung in 3, Vollzug in 5; Superädifikat im Sprengel 7: beides in 7. -/
theorem gerichte5b_beispiele :
    gerichte5b (.buecherlich 3 3) = ⟨3, 3⟩ ∧ gerichte5b (.buecherlich 3 5) = ⟨3, 5⟩ ∧
    gerichte5b (.superaedifikat 7) = ⟨7, 7⟩ := by decide

/-- **Satz (§ 5b mit § 6a Abs 1, für alle Gerichte):** Bei einer Exekution auf verbüchertes unbewegliches Vermögen ist um den Vollzug genau dann zu ersuchen, wenn das Vermögen nicht im Sprengel des Buchgerichts liegt; beim Superädifikat nie. -/
theorem ersuchen5b_gdw (b l : Nat) :
    (ersuchen6a (gerichte5b (.buecherlich b l)).bewilligung (gerichte5b (.buecherlich b l)).vollzug = .besteht ↔ l ≠ b) ∧
    ersuchen6a (gerichte5b (.superaedifikat l)).bewilligung (gerichte5b (.superaedifikat l)).vollzug = .nichtGeregelt := by
  constructor
  · by_cases h : l = b <;> simp [gerichte5b, ersuchen6a, h]
  · simp [gerichte5b, ersuchen6a]

/-- **§ 5c Abs 1 und 2:** Gericht nach § 4 im Sprengel 1, Liegenschaft im Buch des Gerichts 3, gelegen im Sprengel 5: § 349 bei der Lage des Gegenstands (9), §§ 350, 352 und 351 mit Bezug auf unbewegliches Vermögen nach § 5b, § 351 ohne diesen Bezug und §§ 346, 353 bis 355 beim Gericht nach § 4. -/
theorem gerichte5c_beispiele :
    gerichte5 1 (.p349 9) = ⟨9, 9⟩ ∧ gerichte5 1 (.p350 (.buecherlich 3 5)) = ⟨3, 5⟩ ∧
    gerichte5 1 (.p352 (.superaedifikat 7)) = ⟨7, 7⟩ ∧ gerichte5 1 (.p351 (some (.buecherlich 3 3))) = ⟨3, 3⟩ ∧
    gerichte5 1 (.p351 none) = ⟨1, 1⟩ ∧ gerichte5 1 .p346 = ⟨1, 1⟩ ∧ gerichte5 1 .p353 = ⟨1, 1⟩ ∧
    gerichte5 1 .p354 = ⟨1, 1⟩ ∧ gerichte5 1 .duldung355 = ⟨1, 1⟩ ∧ gerichte5 1 .unterlassung355 = ⟨1, 1⟩ ∧
    gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5)) = ⟨3, 5⟩ := by decide

/-- **§ 5c Abs 3:** Unterlassung, Gericht nach § 4 im Sprengel 1, Handlung im Sprengel 2, Erfolg in 4 und 6: Antrag in 1, 2, 4 und 6 möglich, in 8 ‚nicht geregelt‘; bei der Duldung nur in 1; nach § 349 nur bei der Lage. -/
theorem antrag5c_beispiele :
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .unterlassung355 1 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .unterlassung355 2 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .unterlassung355 4 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .unterlassung355 6 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .unterlassung355 8 = .nichtGeregelt ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .duldung355 1 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .duldung355 2 = .nichtGeregelt ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) .duldung355 4 = .nichtGeregelt ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) (.p349 9) 9 = .besteht ∧
    antrag5 .wortlaut 1 [2] (.orte [4, 6]) (.p349 9) 1 = .nichtGeregelt := by decide

/-- **Spannung (§ 5c Abs 3, OGH RS0134225 und RS0142808):** Österreichweit online abrufbarer Verstoß gegen einen Titel aus einer Persönlichkeitsrechtsverletzung, Mittelpunkt der Interessen des Betreibenden im Sprengel 5: nach dem Wortlaut ist jeder Sprengel Erfolgsort (Antrag in 8 `besteht`), nach der Rechtsprechung nur der Sprengel 5 (in 8 `ausgeschlossen`); beide Sichten zusammen in 8 `offen`, in 5, beim Gericht nach § 4 und am Handlungsort `besteht`. Ohne Persönlichkeitsrechtsverletzung im Netz rechnen beide Sichten gleich. -/
theorem erfolgsort5c_sichten :
    antrag5 .wortlaut 1 [2] (.oesterreichweit true 5) .unterlassung355 8 = .besteht ∧
    antrag5 .rechtsprechung 1 [2] (.oesterreichweit true 5) .unterlassung355 8 = .ausgeschlossen ∧
    antrag5 .rechtsprechung 1 [2] (.oesterreichweit true 5) .unterlassung355 5 = .besteht ∧
    antragBeide5 1 [2] (.oesterreichweit true 5) .unterlassung355 8 = .offen ∧
    antragBeide5 1 [2] (.oesterreichweit true 5) .unterlassung355 5 = .besteht ∧
    antragBeide5 1 [2] (.oesterreichweit true 5) .unterlassung355 1 = .besteht ∧
    antragBeide5 1 [2] (.oesterreichweit true 5) .unterlassung355 2 = .besteht ∧
    antragBeide5 1 [2] (.oesterreichweit false 5) .unterlassung355 8 = .besteht ∧
    antragBeide5 1 [2] (.oesterreichweit true 5) .duldung355 8 = .nichtGeregelt := by decide

/-- **Satz (§ 5c Abs 3, für alle Eingaben):** Das Gericht nach § 4 ist bei einer Unterlassung in beiden Sichten zuständig, und Handlungsorte gelten in beiden Sichten. -/
theorem antrag5c_gericht4_handlungsort (s : Sicht5b) (g4 g : Nat) (h : List Nat) (e : Erfolg5c) :
    antrag5 s g4 h e .unterlassung355 g4 = .besteht ∧ antrag5 s g4 (g :: h) e .unterlassung355 g = .besteht := by
  constructor
  · simp [antrag5, gerichte5]
  · by_cases hg : g4 = g <;> simp [antrag5, gerichte5, hg]

/-- **Abgleich mit `JN.Zustaendigkeit` (§ 5b Abs 2 und § 81 Abs 1 JN, für alle Sprengel):** Beim Superädifikat ist das Gericht der Bewilligung dasselbe wie das Gericht einer dinglichen Klage über ein unbewegliches Gut in diesem Sprengel. -/
theorem superaedifikat5b_wie_81JN (l : Nat) (v p : Bool) :
    JN.Zustaendigkeit.moeglicheGerichte { liegenschaft := some l } true v p = [(gerichte5b (.superaedifikat l)).bewilligung] := by
  simp [JN.Zustaendigkeit.moeglicheGerichte, gerichte5b]

/-- **Abweichung von § 81 Abs 1 JN:** Liegt verbüchertes Vermögen im Sprengel 5, wird das Buch aber beim Gericht 3 geführt, bewilligt das Buchgericht die Exekution (§ 5b Abs 1 Satz 1), während die dingliche Klage beim Gericht der Lage anzubringen ist. -/
theorem buecherlich5b_und_81JN :
    (gerichte5b (.buecherlich 3 5)).bewilligung = 3 ∧
    JN.Zustaendigkeit.moeglicheGerichte { liegenschaft := some 5 } true false false = [5] := by decide

/-- **Umfang des Verweises auf § 4 (§ 5c Abs 1 Satz 3 und Abs 2, für alle Gerichtsstandslagen):** Bei §§ 346, 353 bis 355 und bei § 351 ohne unbewegliches Vermögen sind genau die Gerichte nach § 4 zur Bewilligung zuständig, und jedes vollzieht selbst. -/
theorem verweis5c_auf4 (lage : JN.Zustaendigkeit.Gerichtsstandslage) :
    ∀ e ∈ [Exekution5.p346, .p353, .p354, .duldung355, .unterlassung355, .p351 none],
      (gerichteLage5 lage e).map Gerichte.bewilligung = Zustaendigkeit3.gerichteNach4 lage none ∧
      (gerichteLage5 lage e).all (fun z => z.bewilligung == z.vollzug) := by
  intro e he
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [gerichteLage5, Function.comp_def]

/-- **Abgleich mit `antrag5` (für alle Eingaben):** Hat der Verpflichtete genau einen allgemeinen Gerichtsstand, rechnen `antragLage5` und `antrag5` mit diesem Gericht gleich. -/
theorem antragLage5_wie_antrag5 (s : Sicht5b) (lage : JN.Zustaendigkeit.Gerichtsstandslage) (g4 : Nat)
    (h4 : Zustaendigkeit3.gerichteNach4 lage none = [g4]) (h : List Nat) (erfolg : Erfolg5c) (e : Exekution5) (g : Nat) :
    antragLage5 s lage h erfolg e g = antrag5 s g4 h erfolg e g := by
  cases e with
  | p351 b => cases b <;> simp [antragLage5, antrag5, gerichteLage5, gerichte5, h4] <;> (split <;> simp_all)
  | _ => simp [antragLage5, antrag5, gerichteLage5, gerichte5, h4] <;> (split <;> simp_all)

/-- **§ 5c mit § 4:** Verpflichteter mit Wohnsitzen in den Sprengeln 1 und 2: Unterlassungsexekution bei 1 und 2 (§ 4), am Handlungsort 6, sonst ‚nicht geregelt‘; ohne allgemeinen Gerichtsstand im Inland nur am Handlungsort. § 349 bewilligt und vollzieht das Gericht der Lage (9), § 353 jedes Gericht nach § 4 selbst. -/
theorem antragLage5_beispiele :
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) .unterlassung355 2 = .besteht ∧
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) .unterlassung355 6 = .besteht ∧
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) .unterlassung355 4 = .nichtGeregelt ∧
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) .p354 2 = .besteht ∧
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) (.p349 9) 9 = .besteht ∧
    antragLage5 .wortlaut { wohnsitze := [1, 2] } [6] (.orte []) (.p349 9) 1 = .nichtGeregelt ∧
    antragLage5 .wortlaut {} [6] (.orte []) .unterlassung355 1 = .nichtGeregelt ∧
    antragLage5 .wortlaut {} [6] (.orte []) .unterlassung355 6 = .besteht ∧
    gerichteLage5 { wohnsitze := [1, 2] } (.p349 9) = [⟨9, 9⟩] ∧
    gerichteLage5 { wohnsitze := [1, 2] } .p353 = [⟨1, 1⟩, ⟨2, 2⟩] := by decide

/-- **§ 6 Z 1 mit §§ 4 und 5b:** Verpflichteter mit Wohnsitz im Sprengel 1, Fahrnisexekution auf eine Sache im Sprengel 1 (Gerichte nach § 4 aus `Zustaendigkeit3.gerichteNach4`) und Exekution auf eine Liegenschaft im Buch des Gerichts 3, gelegen in 5 (`gerichte5b`): Wahl zwischen 1 und 3, nicht 5; ohne Wohnsitz im Inland richtet sich § 4 nach der Lage der Sache (7). -/
theorem wahl6_mit_4_und_5b :
    wahl6 .wortlaut .mehrereExekutionsmittel .keine
      [fun g => (Zustaendigkeit3.gerichteNach4 { wohnsitze := [1] } (some (.sache 1))).contains g,
       (gerichte5b (.buecherlich 3 5)).zustaendig] 1 = some .besteht ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine
      [fun g => (Zustaendigkeit3.gerichteNach4 { wohnsitze := [1] } (some (.sache 1))).contains g,
       (gerichte5b (.buecherlich 3 5)).zustaendig] 3 = some .besteht ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine
      [fun g => (Zustaendigkeit3.gerichteNach4 { wohnsitze := [1] } (some (.sache 1))).contains g,
       (gerichte5b (.buecherlich 3 5)).zustaendig] 5 = some .nichtGeregelt ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine
      [fun g => (Zustaendigkeit3.gerichteNach4 {} (some (.sache 7))).contains g,
       (gerichte5b (.buecherlich 3 5)).zustaendig] 7 = some .besteht := by decide

/-- **§ 6 Z 1 und 2:** Fahrnisexekution beim Gericht 1 (§ 4) und Exekution auf eine Liegenschaft beim Buchgericht 3: Wahl zwischen 1 und 3, nicht 5; ebenso gegen zwei Verpflichtete mit den Gerichten 1 und 2. Ein einzelner Antrag: § 6 sagt nichts. Nach der Rechtsprechung keine Wahl, wenn neben der Naturalexekution nur die Kosten durch Forderungsexekution hereingebracht werden sollen. Unmögliche Eingaben `none`. -/
theorem wahl6_beispiele :
    wahl6 .wortlaut .mehrereExekutionsmittel .keine [(gerichte5 1 .p346).zustaendig, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).zustaendig] 3
      = some .besteht ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine [(gerichte5 1 .p346).zustaendig, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).zustaendig] 1
      = some .besteht ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine [(gerichte5 1 .p346).zustaendig, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).zustaendig] 5
      = some .nichtGeregelt ∧
    wahl6 .wortlaut .mehrereVerpflichtete .keine [(· == 1), (· == 2)] 2 = some .besteht ∧
    wahl6 .rechtsprechung .mehrereVerpflichtete (.nebenNaturalexekution (· == 1)) [(· == 1), (· == 2)] 2 = some .besteht ∧
    wahl6 .wortlaut .mehrereVerpflichtete .keine [(· == 1), (· == 2)] 4 = some .nichtGeregelt ∧
    wahl6 .wortlaut .einzeln .keine [(· == 1)] 1 = some .nichtGeregelt ∧
    wahl6 .wortlaut .einzeln .keine [(· == 1), (· == 2)] 1 = none ∧
    wahl6 .wortlaut .einzeln .keine [] 1 = none ∧
    wahl6 .wortlaut .mehrereExekutionsmittel .keine [(· == 1)] 1 = none ∧
    wahl6 .wortlaut .mehrereVerpflichtete .keine [(· == 1)] 1 = none := by decide

/-- **Spannung (§ 6 Z 1, OGH RS0126599):** Unterlassungsexekution beim Gericht 1 und Forderungsexekution nur für die Kosten des Antrags beim Gericht 2: nach dem Wortlaut Wahl auch des Gerichts 2, nach der Rechtsprechung beim Gericht 2 `ausgeschlossen`; für das Gericht 1 der Naturalexekution sagt der Rechtssatz nichts. Ohne Kostenexekution rechnen beide Sichten gleich. -/
theorem wahl6_kosten_sichten :
    wahl6 .wortlaut .mehrereExekutionsmittel (.nebenNaturalexekution (· == 1)) [(· == 1), (· == 2)] 2 = some .besteht ∧
    wahl6 .rechtsprechung .mehrereExekutionsmittel (.nebenNaturalexekution (· == 1)) [(· == 1), (· == 2)] 2 = some .ausgeschlossen ∧
    wahl6 .wortlaut .mehrereExekutionsmittel (.nebenNaturalexekution (· == 1)) [(· == 1), (· == 2)] 1 = some .besteht ∧
    wahl6 .rechtsprechung .mehrereExekutionsmittel (.nebenNaturalexekution (· == 1)) [(· == 1), (· == 2)] 1 = some .nichtGeregelt ∧
    wahl6 .rechtsprechung .mehrereExekutionsmittel .keine [(· == 1), (· == 2)] 2 = some .besteht := by decide

/-- **§ 6a Abs 1 bis 3:** Bewilligungsgericht 3. Vollzug aller beim Gericht 3: kein Ersuchen; Zustellung und Trennung durch das Bewilligungsgericht nach der Lesart ‚auch für keines‘, nach ‚nur teilweise‘ sagt § 6a nichts; Vollzug aller bei 5: Ersuchen, das Vollzugsgericht stellt zu und informiert; Vollzug teils bei 3, teils bei 5: das Bewilligungsgericht stellt zu und trennt die Verfahren. Kein Exekutionsmittel `none`. -/
theorem ersuchen6a_beispiele :
    ersuchen6a 3 3 = .nichtGeregelt ∧ ersuchen6a 3 5 = .besteht ∧
    information6a 3 5 = .besteht ∧ information6a 3 3 = .nichtGeregelt ∧
    lage6a 3 [3, 3] = some .alleBeimBewilligungsgericht ∧ lage6a 3 [5, 6] = some .keinesBeimBewilligungsgericht ∧
    lage6a 3 [3, 5] = some .teilweise ∧ lage6a 3 [5, 3] = some .teilweise ∧ lage6a 3 [] = none ∧
    zustellung6a .nurTeilweise 3 [3] = some .nichtGeregelt ∧ zustellung6a .auchFuerKeines 3 [3] = some .bewilligungsgericht ∧
    zustellung6a .nurTeilweise 3 [5] = some .vollzugsgericht ∧
    zustellung6a .nurTeilweise 3 [3, 5] = some .bewilligungsgericht ∧ zustellung6a .nurTeilweise 3 [] = none ∧
    trennung6a .nurTeilweise 3 [3, 5] = some .besteht ∧ trennung6a .auchFuerKeines 3 [5, 5] = some .nichtGeregelt ∧
    trennung6a .nurTeilweise 3 [3] = some .nichtGeregelt ∧ trennung6a .auchFuerKeines 3 [3] = some .besteht ∧
    trennung6a .auchFuerKeines 3 [] = none ∧
    teile6a 3 [3, 5, 3, 6] = ([3, 3], [5, 6]) := by decide

/-- **Wortlautfrage (§ 6a Abs 2, für alle Eingaben):** Die beiden Lesarten von ‚nicht bezüglich aller‘ rechnen Zustellung und Trennung gleich, außer wenn der Vollzug aller Exekutionsmittel dem Bewilligungsgericht obliegt. -/
theorem lesarten6a_abweichung (b : Nat) (v : List Nat) (h : lage6a b v ≠ some .alleBeimBewilligungsgericht) :
    zustellung6a .auchFuerKeines b v = zustellung6a .nurTeilweise b v ∧
    trennung6a .auchFuerKeines b v = trennung6a .nurTeilweise b v := by
  simp only [zustellung6a, trennung6a]
  cases hl : lage6a b v with
  | none => simp
  | some l => cases l <;> simp_all

/-- **Satz (§ 6a Abs 2, für alle Listen):** Die Teile der Trennung zerlegen die Verfahren: Jedes Verfahren steht in genau einem Teil, im ersten genau die des Bewilligungsgerichts. -/
theorem teile6a_zerlegung (b : Nat) (v : List Nat) :
    (teile6a b v).1.length + (teile6a b v).2.length = v.length ∧ (teile6a b v).1.all (· = b) ∧ (teile6a b v).2.all (· ≠ b) := by
  refine ⟨?_, ?_, ?_⟩
  · induction v with
    | nil => rfl
    | cons x xs ih =>
      simp only [teile6a] at ih ⊢
      by_cases h : x = b <;> simp [h] at ih ⊢ <;> omega
  · simp [teile6a, List.all_filter]
  · simp [teile6a, List.all_filter]

/-- **§ 6 mit § 6a (OGH RS0000197):** Der Gläubiger wählt für die Exekution auf die Liegenschaft (Buchgericht 3, Lage 5) und die Fahrnisexekution (Gericht 1 nach § 4) das Buchgericht 3: Es bleibt Bewilligungsgericht, obwohl der Vollzug anderen Gerichten obliegt; um den Vollzug beider ist zu ersuchen, das Vollzugsgericht stellt zu. Wählt er das Gericht 1, vollzieht es die Fahrnisexekution selbst, die Liegenschaft vollzieht das Gericht 5: das Bewilligungsgericht stellt zu und trennt. -/
theorem wahl6_mit_6a :
    wahl6 .wortlaut .mehrereExekutionsmittel .keine [(gerichte5 1 .p346).zustaendig, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).zustaendig] 3
      = some .besteht ∧
    zustellung6a .nurTeilweise 3 [(gerichte5 1 .p346).vollzug, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).vollzug] = some .vollzugsgericht ∧
    zustellung6a .nurTeilweise 1 [(gerichte5 1 .p346).vollzug, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).vollzug] = some .bewilligungsgericht ∧
    trennung6a .nurTeilweise 1 [(gerichte5 1 .p346).vollzug, (gerichte5 1 (.geldforderungUnbeweglich (.buecherlich 3 5))).vollzug] = some .besteht := by decide

end AustrianLawLean.EO.Zustaendigkeit5b
