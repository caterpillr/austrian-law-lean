import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Rückstellung sichergestellter Gegenstände an das Opfer (§§ 367 und 368 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 367 (`NOR40267197`), § 368 (`NOR40267198`).

Das Modul rechnet, **wann ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert des Opfers an dieses zurückzustellen ist und wann stattdessen hinterlegt und auf den Zivilrechtsweg verwiesen wird**: § 367 Abs 1 (nach Rechtskraft zurückstellen), Abs 2 (vor Rechtskraft: Befugnis, außer der Gegenstand ist als Beweismittel erforderlich oder es liegen Umstände nach § 368 vor; wer entscheidet) und § 368 (Hinterlegung nach § 1425 ABGB, Verweisung des Opfers auf den Zivilrechtsweg, wenn das Recht nicht nachweisbar, dingliche Rechte Dritter wahrscheinlich oder das Recht unter mehreren Opfern strittig ist). Dazu die Rechtsprechung zum Verfahren bei Freispruch und zur Fürsorgepflicht. Das Verfahren der Bedenklichkeit (§§ 375 ff) steht in `StPO.Bedenklichkeitsverfahren`, die Entscheidung über den Zuspruch von Ansprüchen in `StPO.ZuspruchPrivatrechtlicheAnsprueche`. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 367 StPO:**
  * § 367 Abs 1: „Ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert des Opfers ist nach Rechtskraft des Urteils an das Opfer zurückzustellen.“
  * § 367 Abs 2 Satz 1: „Vor Rechtskraft des Urteils kann ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert an das Opfer von Amts wegen oder auf Antrag des Opfers, soweit möglich, nach Anhörung des Beschuldigten und der übrigen Beteiligten zurückgestellt werden, es sei denn,“
  * § 367 Abs 2 Z 1: „der Gegenstand oder Vermögenswert ist im weiteren Verfahren als Beweismittel erforderlich, oder“
  * § 367 Abs 2 Z 2: „es liegen sonstige Umstände (§ 368) vor, die der Ausfolgung an das Opfer entgegenstehen.“
  * § 367 Abs 2 Schlussteil: „Die Entscheidung steht im Ermittlungsverfahren der Staatsanwaltschaft, in der Hauptverhandlung dem erkennenden Gericht und sonst dem Vorsitzenden zu.“
* **§ 368 StPO:**
  * § 368 Satz 1: „Kann das Opfer sein Recht an dem Gegenstand oder Vermögenswert nicht nachweisen, liegen bestimmte Anhaltspunkte für dingliche Rechte Dritter daran vor oder ist das Recht daran zwischen mehreren Opfern strittig (§ 367 Abs. 2 Z 2), so ist der Antrag nach § 367 Abs. 2 abzuweisen, die Sicherstellung oder Beschlagnahme aufzuheben und der Gegenstand oder Vermögenswert nach § 1425 ABGB bei dem für den Sitz des Gerichts zuständigen Bezirksgericht zu hinterlegen.“
  * § 368 Satz 2: „Das Gericht hat in diesen Fällen das Opfer mit seinem Begehren auf den Zivilrechtsweg zu verweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 367: 13 Treffer (10 gelesen, 3 nicht gelesen); § 368: 1 Treffer (gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0134321** (`ECLI:AT:OGH0002:2023:RS0134321`, 14Os137/22m (14Os138/22h); 2023-03-28; zu § 367): »Die Möglichkeit einer Übertragung von (anderen) Vermögenswerten (als in behördlicher Verwahrung befindlichen körperlichen Gegenständen) an Opfer oder Privatbeteiligte schon im Ermittlungsverfahren oder vor einer die Anklage erledigenden Gerichtsentscheidung ist weder aus § 114 Abs 2 StPO noch aus § 69 Abs 3 oder § 367 Abs 2 StPO abzuleiten. Eine planwidrige, durch analoge Anwendung von § 114 Abs 2 StPO zu schließende Lücke besteht nicht.« Gerechnet in `befugnisVorEntscheidung`.
* **OGH RS0101201** (`ECLI:AT:OGH0002:1996:RS0101201`, 12Os127/95 (12Os128/95); 1Ob178/01k; 11Os109/11f (11Os110/11b); 2011-10-06; zu § 367): »§ 367 StPO stellt ausschließlich auf die Wahrung privatrechtlicher Ansprüche der durch eine strafbare Handlung Geschädigten ab. Die in § 367 Abs 2 Z 2, Abs 3 StPO verankerte strafgerichtliche Fürsorgepflicht im Fall der Bedenklichkeit der Rechte eines die Ausfolgung anstrebenden Antragstellers (§ 1425 ABGB) ist auf solche Konstellationen beschränkt, bei denen Grund zu der Annahme besteht, daß die Beschlagnahmeobjekte einen deliktsspezifischen Schädigungsbezug aufweisen.« Gerechnet in `befugnisVorEntscheidung`.
* **OGH RS0116051** (`ECLI:AT:OGH0002:2002:RS0116051`, 1Ob178/01k; 6Ob105/08x; 1Ob105/17y; 1Ob130/17z; 2017-08-30; zu § 367): »Wird ein Strafverfahren eingestellt oder der Beschuldigte freigesprochen, so ist der beschlagnahmte Gegenstand jener Person zurückzugeben, gegen die sich die Beschlagnahme richtet, sofern kein Bedenklichkeitsverfahren eingeleitet ist.« Gerechnet in `rueckgabeBeiFreispruchOderEinstellung`.
* **OGH RS0118018** (`ECLI:AT:OGH0002:2003:RS0118018`, 15Os97/03; 14Os186/10z; 2011-01-25; zu § 367): »Wurden in einem Strafverfahren Gegenstände beschlagnahmt und in gerichtliche Verwahrung genommen (§§ 98 Abs 2, 143 Abs 1 StPO), so ist über diese spätestens nach Rechtskraft des Urteiles zu verfügen. Wurde der Angeklagte freigesprochen, sind bei ihm sichergestellte Sachen, wenn sie nicht als verfallen erklärt oder eingezogen wurden und wenn er schlüssig behauptete Ansprüche erhebt, an ihn auszufolgen, auch wenn andere Personen ebenso schlüssig Ansprüche stellen. Denn mit dem Freispruch entfällt die Rechtfertigung für den Grundrechtseingriff der Beschlagnahme. Auch eine Hinterlegung (§ 1425 ABGB) würde einen solchen Eingriff bedeuten. Ein auf Zurückstellung der Sachen gerichtetes Begehren eines Privatbeteiligten ist in diesem Fall auf den Zivilrechtsweg zu verweisen.« Gerechnet in `behandlungNachFreispruch` (Auszug).
* **OGH RS0118019** (`ECLI:AT:OGH0002:2003:RS0118019`, 15Os97/03; 2003-08-21; zu § 367): »Sind bei einem Freigesprochenen sichergestellte Gegenstände wegen eines Bedenklichkeitsbeschlusses oder weil dieser keinen (schlüssigen) Anspruch darauf erhebt, nicht an den Freigesprochenen auszufolgen, so ist nach folgenden Kriterien vorzugehen: 1. Erheben zwei oder mehr Privatbeteiligte in schlüssiger Weise miteinander konkurrierende Ansprüche auf die Sachen oder wird der Anspruch eines Privatbeteiligten von einem Dritten schlüssig bestritten oder erhebt nur ein einziger Privatbeteiligter einen Anspruch, der aber zweifelhaft ist, dann sind die Ausfolgungsbegehren der Privatbeteiligten auf den Zivilrechtsweg zu verweisen und die Sachen gemäß § 1425 ABGB beim Bezirksgericht zu hinterlegen, in dessen Sprengel das Strafgericht seinen Sitz hat. 2. Stellt nur ein Privatbeteiligter schlüssig Ansprüche auf die Sachen und überzeugt sich das Gericht, dass sie ihm gehören, hat es - auch im Fall eines Freispruches und gleich ob mit oder ohne Zustimmung des Freigesprochenen - ihm die Sachen auszufolgen, wenn Rechte Dritter (vgl etwa § 368 StPO) nicht entgegenstehen. 3.« Gerechnet in `behandlungNachFreispruch` (Auszug; Kriterien 1 und 2).
* **OGH RS0125735** (`ECLI:AT:OGH0002:2010:RS0125735`, 12Os82/09i (12Os83/09m); 2010-03-11; zu § 367): »Durch Zuständigkeitsverschiebung mit Inkrafttreten von BGBl I 2007/93 wurde dem bislang nicht an die neue Rechtslage angepassten § 2 Abs 2 des Bundesgesetzes vom 26.« Gerechnet in `hinterlegungDurch` (Auszug).

Gelesen und nicht übernommen:
* **§ 367:** RS0101205 (OGH, 1990; Ausfolgung von Gegenständen, die dem Privatbeteiligten gehören, von Amts wegen nach § 367 Abs 1, sofern die Aufbewahrung nicht zur Überführung des Beschuldigten dient; Altersvermerk: Wortlaut der damaligen Fassung nicht verglichen, die heutige Fassung regelt den Beweismittelfall in Abs 2 Z 1), RS0096290 (OGH, 1979; Beschlüsse nach § 367 Abs 1 und § 375 von einem Senat von drei Richtern, ohne Rechtsmittel; Altersvermerk: Der Inhalt des damaligen § 367 Abs 1 ist nicht verglichen, die Besetzung rechnen andere Module), RS0118464 (OGH, 2003; Drittverbot nach § 144a und gerichtlicher Erlag nach der früheren Fassung des § 367 Abs 3, die es heute nicht mehr gibt; Altersvermerk), RS0030201 (OGH, 1990; Haftung des Hehlers gegenüber dem Versicherer als Privatbeteiligtem, Zivilrecht und frühere Fassung, anderer Gegenstand).
* **§ 368:** RS0118019 (OGH, 2003; gerechnet in `behandlungNachFreispruch`, soweit die Kriterien 1 und 2 reichen; die Kriterien 3 und 4 zählen die damalige Fassung, nämlich die Mitteilung nach § 365 Abs 1 zweiter Satz und die Veräußerung nach der früheren Zählung des § 379, und sind nicht übernommen, Altersvermerk).

## Spannungen

### § 367 Abs 2: ‚Gegenstand oder Vermögenswert‘ gegen RS0134321
**Art:** Einschränkung

**Wortlaut:** § 367 Abs 2 Satz 1: „kann ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert an das Opfer […] zurückgestellt werden“ (NOR40267197)

**Rechtsprechung:** OGH RS0134321 (`ECLI:AT:OGH0002:2023:RS0134321`): »Die Möglichkeit einer Übertragung von (anderen) Vermögenswerten (als in behördlicher Verwahrung befindlichen körperlichen Gegenständen) an Opfer oder Privatbeteiligte schon im Ermittlungsverfahren oder vor einer die Anklage erledigenden Gerichtsentscheidung ist weder aus § 114 Abs 2 StPO noch aus § 69 Abs 3 oder § 367 Abs 2 StPO abzuleiten.«

**Modell:** Der Wortlaut nennt Gegenstand und Vermögenswert; der Rechtssatz verneint die Befugnis für andere Vermögenswerte als in behördlicher Verwahrung befindliche körperliche Gegenstände vor einer die Anklage erledigenden Entscheidung. Das Modell folgt dem Rechtssatz (Eingaben, ob es sich um einen körperlichen Gegenstand in Verwahrung handelt und ob noch keine die Anklage erledigende Entscheidung ergangen ist): Für andere Vermögenswerte ist die Befugnis nur vor dieser Entscheidung ausgeschlossen; danach sagt der Rechtssatz nichts.

### § 367 Abs 2 Z 2: Fürsorgepflicht nur bei deliktsspezifischem Schädigungsbezug
**Art:** Einschränkung

**Wortlaut:** § 367 Abs 2 Z 2: „es liegen sonstige Umstände (§ 368) vor, die der Ausfolgung an das Opfer entgegenstehen“ (NOR40267197)

**Rechtsprechung:** OGH RS0101201 (`ECLI:AT:OGH0002:1996:RS0101201`): »Die in § 367 Abs 2 Z 2, Abs 3 StPO verankerte strafgerichtliche Fürsorgepflicht im Fall der Bedenklichkeit der Rechte eines die Ausfolgung anstrebenden Antragstellers (§ 1425 ABGB) ist auf solche Konstellationen beschränkt, bei denen Grund zu der Annahme besteht, daß die Beschlagnahmeobjekte einen deliktsspezifischen Schädigungsbezug aufweisen.«

**Modell:** Der Rechtssatz bezieht sich auch auf einen Abs 3, den es heute nicht mehr gibt (Altersvermerk, Wortlaut der damaligen Fassung nicht verglichen). Das Modell rechnet die Einschränkung auf die Fürsorge nach Abs 2 Z 2 (Eingabe deliktsspezifischerSchaedigungsbezug).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit möglich‘ (§ 367 Abs 2 Satz 1):** Wer vor der Rückstellung zu hören ist, richtet sich nach der Möglichkeit; das Modell rechnet nur die Befugnis, nicht die Anhörung.
* **‚Mit Zuverlässigkeit‘ und ‚Anhaltspunkte‘ (§ 368):** Wertungen des Gerichts (Eingaben).

## Befunde

* **Rückstellung (`rueckstellung_367_beispiele`):** Nach Rechtskraft ist an das Opfer zurückzustellen; vor Rechtskraft besteht die Befugnis, außer bei Beweismittel oder Umständen nach § 368; für andere Vermögenswerte als körperliche Gegenstände besteht sie vor einer die Anklage erledigenden Entscheidung nicht; die Entscheidung trifft die Staatsanwaltschaft im Ermittlungsverfahren, das erkennende Gericht in der Hauptverhandlung, sonst der Vorsitzende.
* **Hinterlegung und Verweisung (`bedenklichkeit_beispiele`):** Jeder der drei Anlässe löst die Pflichten des § 368 aus; die Hinterlegung beim Bezirksgericht am Sitz des Gerichts.
* **Nach Freispruch (`freispruch_beispiele`):** Der Freigesprochene mit schlüssigem Anspruch erhält die Sache, bei Bedenklichkeitsverfahren nicht; sonst Verweisung und Hinterlegung bei konkurrierenden oder bestrittenen Ansprüchen, Ausfolgung an den einen überzeugenden Privatbeteiligten; ist eine entscheidende Wertung offen, ist das Ergebnis ‚offen‘.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 33 Mutanten, 30 gültig, 27 getötet, 3 überlebt, 3 ungültig. Die 3 Überlebenden sind gleichwertig: In `befugnisVorEntscheidung` sind die Argumente von `Nichtigkeitsgruende.sperrenVerbinden`, in `pflichtenNachBedenklichkeit` die von `Nichtigkeitsgruende.anlaesseVerbinden` und in `behandlungNachFreispruch` Operanden von `Wertung.und` vertauscht (alle symmetrisch, für alle Belegungen geprüft). Sätze ohne brechenden Mutanten: `beweismittel_sperrt_rueckstellung` (∀-Satz; die Sperre durch die Wertung des Beweismittels hat keinen Mutanten, der Überlebende ist gleichwertig) und `bedenklichkeit_beispiele` (bindet `pflichtenNachBedenklichkeit`, deren einziger gültiger Mutant gleichwertig ist, und `RueckstellungOpfer.hinterlegungsstelle`, die keinen gültigen Mutanten hat). Definitionen ohne Killer: `pflichtenNachBedenklichkeit` (der einzige gültige Mutant ist gleichwertig). Definitionen ohne gültigen Mutanten: `RueckstellungOpfer.entscheidendeStelle`, `hinterlegungDurch`, `RueckstellungOpfer.hinterlegungsstelle`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 367, 368 StPO, OGH RS0134321, RS0101201, RS0116051, RS0118018, RS0118019, RS0125735 | `rueckstellung_367_beispiele`, `bedenklichkeit_beispiele`, `freispruch_beispiele`

namespace AustrianLawLean.StPO.RueckstellungOpfer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Nichtigkeitsgruende (sperrenVerbinden geltendmachungMoeglich anlaesseVerbinden)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 367: Rückstellung -/

/-- § 367 Abs 1: Ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert des Opfers ist nach Rechtskraft des Urteils an das Opfer zurückzustellen: Gehört er dem Opfer und ist das Urteil rechtskräftig, `besteht` die Pflicht; sonst sagt der Absatz nichts (`nichtGeregelt`).
    * @key p367/abs1 -/
def rueckstellungNachRechtskraft (gegenstandDesOpfersSichergestelltOderBeschlagnahmt urteilRechtskraeftig : Bool) : Ausgang :=
  hinreichend (gegenstandDesOpfersSichergestelltOderBeschlagnahmt && urteilRechtskraeftig)

/-- § 367 Abs 2 Satz 1, Z 1 und Z 2 (mit RS0134321, RS0101201): Vor Rechtskraft des Urteils kann ein sichergestellter oder beschlagnahmter Gegenstand oder Vermögenswert an das Opfer von Amts wegen oder auf Antrag, soweit möglich nach Anhörung, zurückgestellt werden, es sei denn, der Gegenstand ist im weiteren Verfahren als
    Beweismittel erforderlich (Z 1), oder es liegen sonstige Umstände (§ 368) vor, die der Ausfolgung entgegenstehen (Z 2). Sperren schlagen die Befugnis: Ist der Gegenstand als Beweismittel erforderlich (Wertung `ja`) oder liegen Umstände nach § 368 vor (Wertung `ja`; nach RS0101201 nur bei deliktsspezifischem Schädigungsbezug), ist die Rückstellung `ausgeschlossen`. Nach RS0134321 ist die Rückstellung anderer
    Vermögenswerte als in behördlicher Verwahrung befindlicher körperlicher Gegenstände im Ermittlungsverfahren oder vor einer die Anklage erledigenden Gerichtsentscheidung `ausgeschlossen` (nur dann: ist eine solche Entscheidung ergangen, sagt der Rechtssatz nichts, `nichtGeregelt`). Sonst `besteht` die Befugnis für einen sichergestellten oder beschlagnahmten Gegenstand oder Vermögenswert; `offen` bleibt `offen`.
    * @key p367/abs2/satz1
    * @key p367/abs2/z1
    * @key p367/abs2/z2 -/
def befugnisVorEntscheidung (sichergestelltOderBeschlagnahmt koerperlicherGegenstandInVerwahrung vorEinerDieAnklageErledigendenEntscheidung : Bool) (alsBeweismittelErforderlich umstaendeNach368 deliktsspezifischerSchaedigungsbezug : Wertung) : Ausgang :=
  geltendmachungMoeglich
    (sperrenVerbinden (if !koerperlicherGegenstandInVerwahrung && vorEinerDieAnklageErledigendenEntscheidung then .ausgeschlossen else .nichtGeregelt)
      (sperrenVerbinden (vonWertungVerbot alsBeweismittelErforderlich) (vonWertungVerbot (Wertung.und umstaendeNach368 deliktsspezifischerSchaedigungsbezug))))
    (hinreichend sichergestelltOderBeschlagnahmt)

/-- Wer über die Rückstellung entscheidet (§ 367 Abs 2 Satz 2, Schlüssel `s1`). -/
inductive Abschnitt367 where
  | ermittlungsverfahren
  | hauptverhandlung
  | sonst
  deriving DecidableEq, Repr

/-- Die entscheidende Stelle (§ 367 Abs 2). -/
inductive Stelle367 where
  | staatsanwaltschaft
  | erkennendesGericht
  | vorsitzender
  deriving DecidableEq, Repr

/-- § 367 Abs 2 (Schlüssel `s1`): Die Entscheidung steht im Ermittlungsverfahren der Staatsanwaltschaft, in der Hauptverhandlung dem erkennenden Gericht und sonst dem Vorsitzenden zu: Die genannte Stelle ist zuständig (`besteht`); jede andere Stelle nennt der Satz nicht (`nichtGeregelt`).
    * @key p367/abs2/s1 -/
def entscheidendeStelle (a : Abschnitt367) (s : Stelle367) : Ausgang :=
  match a, s with
  | .ermittlungsverfahren, .staatsanwaltschaft => .besteht
  | .hauptverhandlung, .erkennendesGericht => .besteht
  | .sonst, .vorsitzender => .besteht
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0125735) zu § 367: Für strafgerichtliche Verwahrnisse, die nach Wegfall des Rechtsgrundes der gerichtlichen Verwahrung nicht ausgefolgt werden können, ist im Bereich des Ermittlungsverfahrens (nach der Zuständigkeitsverschiebung durch BGBl. I Nr. 93/2007) die Staatsanwaltschaft statt des Gerichts für die Hinterlegung nach § 1425 ABGB zuständig:
    Im Ermittlungsverfahren `besteht` die Zuständigkeit der Staatsanwaltschaft und ist die des Gerichts `ausgeschlossen`; in anderen Abschnitten sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 367. -/
def hinterlegungDurch (a : Abschnitt367) (s : Stelle367) : Ausgang :=
  match a, s with
  | .ermittlungsverfahren, .staatsanwaltschaft => .besteht
  | .ermittlungsverfahren, .erkennendesGericht => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0116051) zu § 367: Wird ein Strafverfahren eingestellt oder der Beschuldigte freigesprochen, ist der beschlagnahmte Gegenstand jener Person zurückzugeben, gegen die sich die Beschlagnahme richtet, sofern kein Bedenklichkeitsverfahren eingeleitet ist: Bei Einstellung oder Freispruch ohne Bedenklichkeitsverfahren `besteht` die Pflicht;
    sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 367. -/
def rueckgabeBeiFreispruchOderEinstellung (eingestelltOderFreigesprochen bedenklichkeitsverfahrenEingeleitet : Bool) : Ausgang :=
  hinreichend (eingestelltOderFreigesprochen && !bedenklichkeitsverfahrenEingeleitet)

/-- Was mit sichergestellten Sachen nach einem Freispruch geschieht (RS0118018, RS0118019). -/
inductive Behandlung367 where
  | ausfolgenAnFreigesprochenen
  | aufZivilrechtswegVerweisenUndHinterlegen
  | ausfolgenAnPrivatbeteiligten
  | keineRegelAnwendbar
  /-- Eine offene Wertung entscheidet, welcher Fall gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0118018, RS0118019) zu §§ 367 und 368: Ist der Angeklagte freigesprochen, sind bei ihm sichergestellte Sachen, wenn sie nicht als verfallen erklärt oder eingezogen wurden und wenn er schlüssig behauptete Ansprüche erhebt, an ihn auszufolgen (auch wenn andere Personen ebenso schlüssig Ansprüche stellen); das Begehren eines Privatbeteiligten ist in diesem Fall auf den Zivilrechtsweg zu verweisen. Ist die
    Ausfolgung an den Freigesprochenen wegen eines Bedenklichkeitsbeschlusses oder mangels eines schlüssigen Anspruchs nicht möglich, gilt: (1) Erheben zwei oder mehr Privatbeteiligte schlüssig konkurrierende Ansprüche, wird der Anspruch eines Privatbeteiligten von einem Dritten schlüssig bestritten oder ist der Anspruch eines einzigen Privatbeteiligten zweifelhaft, sind die Begehren auf den Zivilrechtsweg zu verweisen und die Sachen nach § 1425 ABGB zu hinterlegen; (2)
    stellt nur ein Privatbeteiligter schlüssig Ansprüche und überzeugt sich das Gericht, dass sie ihm gehören, sind ihm die Sachen auszufolgen, wenn Rechte Dritter nicht entgegenstehen. Die Kriterien 3 und 4 zählen die damalige Fassung und sind nicht übernommen (siehe Gelesen und nicht übernommen). Sonst sagt keiner der Rechtssätze etwas (`keineRegelAnwendbar`).
    Ob der Freigesprochene schlüssig Ansprüche erhebt, ob ein Anspruch bestritten oder zweifelhaft ist, ob sich das Gericht überzeugt und ob Rechte Dritter entgegenstehen, sind Wertungen des Gerichts (Eingaben); ist eine davon offen und entscheidet sie, welcher Fall gilt, ist das Ergebnis `offen`.
    * Rechtsprechung zu §§ 367 und 368. -/
def behandlungNachFreispruch (freigesprochenerAusfolgungsberechtigt : Wertung) (anzahlPrivatbeteiligteMitSchluessigemAnspruch : Nat) (anspruchBestrittenOderZweifelhaft gerichtUeberzeugtDassSachenGehoeren rechteDritterStehenEntgegen : Wertung) : Behandlung367 :=
  let verweisen : Wertung :=
    if 2 ≤ anzahlPrivatbeteiligteMitSchluessigemAnspruch then .ja
    else if anzahlPrivatbeteiligteMitSchluessigemAnspruch = 1 then anspruchBestrittenOderZweifelhaft
    else .nein
  let ausfolgen : Wertung :=
    Wertung.und (Wertung.ofBool (anzahlPrivatbeteiligteMitSchluessigemAnspruch == 1)) (Wertung.und gerichtUeberzeugtDassSachenGehoeren (Wertung.nicht rechteDritterStehenEntgegen))
  match freigesprochenerAusfolgungsberechtigt with
  | .ja => .ausfolgenAnFreigesprochenen
  | .offen => .offen
  | .nein =>
    match verweisen with
    | .ja => .aufZivilrechtswegVerweisenUndHinterlegen
    | .offen => .offen
    | .nein =>
      match ausfolgen with
      | .ja => .ausfolgenAnPrivatbeteiligten
      | .offen => .offen
      | .nein => .keineRegelAnwendbar

/-! ## § 368: Bedenklichkeit -/

/-- § 368 Satz 1 und 2: Kann das Opfer sein Recht an dem Gegenstand oder Vermögenswert nicht nachweisen, liegen bestimmte Anhaltspunkte für dingliche Rechte Dritter daran vor oder ist das Recht daran zwischen mehreren Opfern strittig (§ 367 Abs 2 Z 2), so ist der Antrag nach § 367 Abs 2 abzuweisen, die Sicherstellung oder
    Beschlagnahme aufzuheben und der Gegenstand nach § 1425 ABGB bei dem für den Sitz des Gerichts zuständigen Bezirksgericht zu hinterlegen (Satz 1); das Gericht hat in diesen Fällen das Opfer mit seinem Begehren auf den Zivilrechtsweg zu verweisen (Satz 2). Jeder der drei Anlässe genügt (Wertungen); liegt einer vor, `besteht` jede der vier Pflichten (Abweisung, Aufhebung der Sicherstellung, Hinterlegung, Verweisung);
    sonst sagt der Text nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p368/t1/satz1
    * @key p368/t1/satz2 -/
def pflichtenNachBedenklichkeit (rechtNichtNachweisbar anhaltspunkteFuerDinglicheeRechteDritter rechtUnterMehrerenOpfernStrittig : Wertung) : Ausgang :=
  anlaesseVerbinden (vonWertungHinreichend rechtNichtNachweisbar) (anlaesseVerbinden (vonWertungHinreichend anhaltspunkteFuerDinglicheeRechteDritter) (vonWertungHinreichend rechtUnterMehrerenOpfernStrittig))

/-- Das Bezirksgericht der Hinterlegung (§ 368 Satz 1). -/
inductive Bezirksgericht368 where
  | amSitzDesGerichts
  | anderes
  deriving DecidableEq, Repr

/-- § 368 Satz 1, zweiter Teil: Die Hinterlegung erfolgt bei dem für den Sitz des Gerichts zuständigen Bezirksgericht (`besteht` für dieses; für jedes andere sagt der Satz nichts: `nichtGeregelt`).
    * @key p368/t1/satz1 -/
def hinterlegungsstelle (b : Bezirksgericht368) : Ausgang :=
  match b with
  | .amSitzDesGerichts => .besteht
  | .anderes => .nichtGeregelt

/-! ## Sätze -/

/-- Ohne Rechtskraft besteht die Pflicht zur Rückstellung nach Abs 1 nie, für jeden Gegenstand. -/
theorem keine_rueckstellungspflicht_vor_rechtskraft (g : Bool) : rueckstellungNachRechtskraft g false ≠ .besteht := by
  cases g <;> decide

/-- Ist der Gegenstand als Beweismittel erforderlich, besteht die Befugnis zur Rückstellung vor Rechtskraft nie, für jede Eingabe (Sperre der Z 1). -/
theorem beweismittel_sperrt_rueckstellung (a b c : Bool) (u d : Wertung) : befugnisVorEntscheidung a b c .ja u d = .ausgeschlossen := by
  cases a <;> cases b <;> cases c <;> cases u <;> cases d <;> decide

/-- Der Rechtssatz RS0134321 sperrt nur vor einer die Anklage erledigenden Entscheidung: Danach gibt es für einen anderen Vermögenswert keine Sperre aus dem Rechtssatz (für jede Eingabe: ohne Sperre der Z 1 und Z 2 `besteht` die Befugnis). -/
theorem anderer_vermoegenswert_nach_entscheidung_nicht_gesperrt (b : Bool) :
    befugnisVorEntscheidung true b false .nein .nein .ja = .besteht := by
  cases b <;> decide

/-- Die zwei Fälle der Hinterlegung und der Ausfolgung an den Privatbeteiligten schließen einander aus: Bei zwei oder mehr schlüssigen Privatbeteiligten wird nie an einen von ihnen ausgefolgt, wenn der Freigesprochene nicht berechtigt ist. -/
theorem mehrere_privatbeteiligte_nie_ausfolgung (n : Nat) (h : 2 ≤ n) (b g d : Wertung) :
    behandlungNachFreispruch .nein n b g d = .aufZivilrechtswegVerweisenUndHinterlegen := by
  simp [behandlungNachFreispruch, h]

/-- Beispiele zu § 367: Rückstellung nach Rechtskraft; die Befugnis vor Rechtskraft mit den Sperren der Z 1 und Z 2 (nur bei deliktsspezifischem Schädigungsbezug), für andere Vermögenswerte nicht; offen bleibt offen; die entscheidende Stelle je Abschnitt; die Hinterlegung im Ermittlungsverfahren;
    die Rückgabe bei Freispruch oder Einstellung. -/
theorem rueckstellung_367_beispiele :
    rueckstellungNachRechtskraft true true = .besteht ∧ rueckstellungNachRechtskraft true false = .nichtGeregelt ∧ rueckstellungNachRechtskraft false true = .nichtGeregelt ∧
    befugnisVorEntscheidung true true true .nein .nein .ja = .besteht ∧ befugnisVorEntscheidung true true true .ja .nein .ja = .ausgeschlossen ∧
    befugnisVorEntscheidung true true true .nein .ja .ja = .ausgeschlossen ∧ befugnisVorEntscheidung true true true .nein .ja .nein = .besteht ∧
    befugnisVorEntscheidung true false true .nein .nein .ja = .ausgeschlossen ∧ befugnisVorEntscheidung true false false .nein .nein .ja = .besteht ∧
    befugnisVorEntscheidung false true true .nein .nein .ja = .nichtGeregelt ∧
    befugnisVorEntscheidung true true true .offen .nein .ja = .offen ∧ befugnisVorEntscheidung true true true .nein .offen .ja = .offen ∧
    entscheidendeStelle .ermittlungsverfahren .staatsanwaltschaft = .besteht ∧ entscheidendeStelle .hauptverhandlung .erkennendesGericht = .besteht ∧
    entscheidendeStelle .sonst .vorsitzender = .besteht ∧ entscheidendeStelle .ermittlungsverfahren .vorsitzender = .nichtGeregelt ∧
    hinterlegungDurch .ermittlungsverfahren .staatsanwaltschaft = .besteht ∧ hinterlegungDurch .ermittlungsverfahren .erkennendesGericht = .ausgeschlossen ∧
    hinterlegungDurch .hauptverhandlung .erkennendesGericht = .nichtGeregelt ∧
    rueckgabeBeiFreispruchOderEinstellung true false = .besteht ∧ rueckgabeBeiFreispruchOderEinstellung true true = .nichtGeregelt ∧ rueckgabeBeiFreispruchOderEinstellung false false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 368: Jeder der drei Anlässe für sich löst die Pflichten aus; keiner: nichts; offen bleibt offen; die Hinterlegung nur beim Bezirksgericht am Sitz des Gerichts. -/
theorem bedenklichkeit_beispiele :
    pflichtenNachBedenklichkeit .ja .nein .nein = .besteht ∧ pflichtenNachBedenklichkeit .nein .ja .nein = .besteht ∧ pflichtenNachBedenklichkeit .nein .nein .ja = .besteht ∧
    pflichtenNachBedenklichkeit .nein .nein .nein = .nichtGeregelt ∧ pflichtenNachBedenklichkeit .offen .nein .nein = .offen ∧ pflichtenNachBedenklichkeit .offen .ja .nein = .besteht ∧
    hinterlegungsstelle .amSitzDesGerichts = .besteht ∧ hinterlegungsstelle .anderes = .nichtGeregelt := by
  decide

/-- Beispiele nach Freispruch: Der Freigesprochene mit schlüssigem Anspruch erhält die Sache; sonst zwei Privatbeteiligte, ein bestrittener oder zweifelhafter Anspruch: Verweisung und Hinterlegung; ein einziger überzeugender Privatbeteiligter ohne Rechte Dritter: Ausfolgung an ihn; mit Rechten Dritter oder ohne Überzeugung oder ohne Privatbeteiligten: keine Regel. -/
theorem freispruch_beispiele :
    behandlungNachFreispruch .ja 2 .nein .nein .nein = .ausfolgenAnFreigesprochenen ∧
    behandlungNachFreispruch .nein 2 .nein .nein .nein = .aufZivilrechtswegVerweisenUndHinterlegen ∧
    behandlungNachFreispruch .nein 1 .ja .nein .nein = .aufZivilrechtswegVerweisenUndHinterlegen ∧
    behandlungNachFreispruch .nein 1 .nein .ja .nein = .ausfolgenAnPrivatbeteiligten ∧
    behandlungNachFreispruch .nein 1 .nein .ja .ja = .keineRegelAnwendbar ∧
    behandlungNachFreispruch .nein 1 .nein .nein .nein = .keineRegelAnwendbar ∧
    behandlungNachFreispruch .nein 0 .nein .nein .nein = .keineRegelAnwendbar ∧
    behandlungNachFreispruch .nein 0 .ja .nein .nein = .keineRegelAnwendbar ∧
    behandlungNachFreispruch .offen 1 .nein .ja .nein = .offen ∧ behandlungNachFreispruch .nein 1 .offen .ja .nein = .offen ∧
    behandlungNachFreispruch .nein 1 .nein .offen .nein = .offen ∧ behandlungNachFreispruch .nein 1 .nein .ja .offen = .offen ∧
    behandlungNachFreispruch .nein 2 .offen .offen .offen = .aufZivilrechtswegVerweisenUndHinterlegen ∧ behandlungNachFreispruch .nein 1 .nein .nein .offen = .keineRegelAnwendbar := by
  decide

end AustrianLawLean.StPO.RueckstellungOpfer
