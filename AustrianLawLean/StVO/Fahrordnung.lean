import AustrianLawLean.Grundlagen.Wertung

/-!
# Allgemeine Fahrordnung, Fahrtrichtungsanzeiger und Einordnen (§§ 7, 11, 12 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. Die Abfrage zum 1. Juli 2027 liefert für alle drei Paragraphen
denselben Text; eine künftige Fassung ist nicht bekannt. StVO 1960 (Gesetzesnummer 10011336): § 7 `NOR40245666`, § 11 `NOR40245669`,
§ 12 `NOR12159061`.

**§ 7 StVO (Allgemeine Fahrordnung).**
* **Abs 1:** „Der Lenker eines Fahrzeuges hat, sofern sich aus diesem Bundesgesetz nichts anderes ergibt, so weit rechts zu
  fahren, wie ihm dies unter Bedachtnahme auf die Leichtigkeit und Flüssigkeit des Verkehrs zumutbar und dies ohne Gefährdung,
  Behinderung oder Belästigung anderer Straßenbenützer, ohne eigene Gefährdung und ohne Beschädigung von Sachen möglich ist.
  Gleise von Schienenfahrzeugen, die an beiden Rändern der Fahrbahn liegen, dürfen jedoch nicht in der Längsrichtung befahren
  werden, wenn der übrige Teil der Fahrbahn genügend Platz bietet.“
* **Abs 2:** „Wenn es die Verkehrssicherheit erfordert, insbesondere in unübersichtlichen Kurven, vor Fahrbahnkuppen, bei
  ungenügender Sicht, beim Überholtwerden und bei Gegenverkehr, hat der Lenker eines Fahrzeuges am rechten Fahrbahnrand zu
  fahren; er darf hiebei aber nicht Personen gefährden oder Sachen beschädigen.“
* **Abs 3:** „Auf Straßen mit wenigstens zwei Fahrstreifen für die betreffende Fahrtrichtung darf, wenn es die Leichtigkeit und
  Flüssigkeit des Verkehrs erfordert, der Lenker eines Kraftfahrzeuges neben einem anderen Fahrzeug fahren. Er darf hiebei,
  außer auf Einbahnstraßen, die Fahrbahnmitte nicht überfahren. Die Lenker nebeneinander fahrender Fahrzeuge dürfen beim Wechsel
  des Fahrstreifens den übrigen Verkehr weder gefährden noch behindern.“
* **Abs 3a:** „Im Ortsgebiet darf der Lenker eines Kraftfahrzeuges auf Straßen mit mindestens zwei durch Leit- oder Sperrlinien
  gekennzeichneten Fahrstreifen für die betreffende Fahrtrichtung den Fahrstreifen frei wählen.“
* **Abs 4:** „Beim Zufahren zum linken Fahrbahnrand und beim Abfahren vom linken Fahrbahnrand dürfen andere Straßenbenützer nicht
  gefährdet oder behindert werden. Bei starkem Verkehr, auf unübersichtlichen Straßenstellen, auf Vorrangstraßen im Ortsgebiet
  und auf Fahrbahnen mit Gleisen von Schienenfahrzeugen ist das Zufahren zum linken Fahrbahnrand, außer in Einbahnstraßen,
  verboten.“
* **Abs 5:** „Einbahnstraßen dürfen nur in der durch das Hinweiszeichen nach § 53 Abs. 1 Z 10 angezeigten Fahrtrichtung befahren
  werden. Dies gilt nicht für bestimmte Gruppen von Straßenbenützern, die hievon durch Verordnung ausgenommen werden, und für
  Radfahrer in solchen Einbahnstraßen, die zugleich Wohnstraßen im Sinne des § 76b sind. Außer in Wohnstraßen sind in diesen
  Fällen Leit- oder Sperrlinien zur Trennung der entgegen der Einbahnstraße fahrenden Verkehrsteilnehmer vom übrigen
  Fahrzeugverkehr anzubringen, sofern die Sicherheit oder die Flüssigkeit des Verkehrs dies erfordern.“
* **Abs 6:** „Mit Kraftfahrzeugen ist es verboten, dieselbe Straße oder dieselben Straßenzüge innerhalb eines örtlichen Bereiches
  ohne zwingenden Grund mehrmals hintereinander zu befahren oder den Motor am Stand länger als unbedingt notwendig laufen zu
  lassen.“

**§ 11 StVO (Änderung der Fahrtrichtung und Wechsel des Fahrstreifens).**
* **Abs 1:** „Der Lenker eines Fahrzeuges darf die Fahrtrichtung nur ändern oder den Fahrstreifen wechseln, nachdem er sich davon
  überzeugt hat, daß dies ohne Gefährdung oder Behinderung anderer Straßenbenützer möglich ist.“
* **Abs 2:** „Der Lenker eines Fahrzeuges hat die bevorstehende Änderung der Fahrtrichtung oder den bevorstehenden Wechsel des
  Fahrstreifens so rechtzeitig anzuzeigen, daß sich andere Straßenbenützer auf den angezeigten Vorgang einstellen können. Er hat
  die Anzeige zu beenden, wenn er sein Vorhaben ausgeführt hat oder von ihm Abstand nimmt.“
* **Abs 3:** „Die Änderung der Fahrtrichtung oder der Wechsel des Fahrstreifens ist mit den hiefür bestimmten, am Fahrzeug
  angebrachten Vorrichtungen anzuzeigen. Sind solche Vorrichtungen nicht vorhanden oder gestört, so ist die Anzeige durch
  deutlich erkennbare Handzeichen durchzuführen. Wenn diese Zeichen jedoch wegen der Beschaffenheit des Fahrzeuges oder seiner
  Ladung nicht erkennbar sind, so sind sie mit einer Signalstange zu geben.“
* **Abs 4:** „Ob und in welcher Weise die Führer von Schienenfahrzeugen die Fahrtrichtungsänderung oder den Wechsel des
  Fahrstreifens anzuzeigen haben, ergibt sich aus den eisenbahnrechtlichen Vorschriften.“
* **Abs 5 Satz 1:** „Wenn auf Straßen mit mehr als einem Fahrstreifen für die betreffende Fahrtrichtung das durchgehende Befahren
  eines Fahrstreifens nicht möglich oder nicht zulässig ist oder ein Fahrstreifen endet, ist den am Weiterfahren gehinderten
  Fahrzeugen der Wechsel auf den zunächst gelegen verbleibenden Fahrstreifen in der Weise zu ermöglichen, dass diese Fahrzeuge
  jeweils im Wechsel einem auf dem durchgehenden Fahrstreifen fahrenden Fahrzeug nachfolgen können (Reißverschlusssystem).“

**§ 12 StVO (Einordnen).**
* **Abs 1:** „Beabsichtigt der Lenker eines Fahrzeuges nach links einzubiegen, so hat er das Fahrzeug, nachdem er sich davon
  überzeugt hat, daß niemand zum Überholen angesetzt hat, auf den der Fahrbahnmitte zunächst gelegenen Fahrstreifen seiner
  Fahrtrichtung, auf Einbahnstraßen jedoch auf den linken Fahrstreifen der Fahrbahn zu lenken. Radfahrer können durch
  Hinweiszeichen von dieser Einordnungsverpflichtung befreit werden; sie haben sich entsprechend den Hinweiszeichen zu verhalten.“
* **Abs 2:** „Beabsichtigt der Lenker eines Fahrzeuges nach rechts einzubiegen, so hat er das Fahrzeug auf den rechten
  Fahrstreifen seiner Fahrtrichtung zu lenken.“
* **Abs 3:** „Beabsichtigt der Lenker eines Fahrzeuges geradeaus zu fahren, so darf er hiezu jeden Fahrstreifen seiner Fahrtrichtung
  benützen.“
* **Abs 4:** „Die Bestimmungen der Abs. 1 bis 3 gelten nur insoweit, als es die Fahrbahnbreite zuläßt, die für das Verhalten
  gegenüber Schienenfahrzeugen getroffenen Bestimmungen (§ 28 Abs. 2) nicht entgegenstehen und sich aus Bodenmarkierungen (§ 9
  Abs. 6) nichts anderes ergibt.“
* **Abs 5:** „Müssen Fahrzeuge vor Kreuzungen, Straßenengen, schienengleichen Eisenbahnübergängen und dergleichen angehalten
  werden, so dürfen die Lenker einspuriger, später ankommender Fahrzeuge nur dann neben oder zwischen den bereits angehaltenen
  Fahrzeugen vorfahren, um sich mit ihren Fahrzeugen weiter vorne aufzustellen, wenn für das Vorfahren ausreichend Platz vorhanden
  ist und die Lenker von Fahrzeugen, die ihre Absicht zum Einbiegen angezeigt haben, dadurch beim Einbiegen nicht behindert
  werden.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur` beim OGH (Justiz): „StVO §7 Abs1“ (77 Treffer, 10 gelesen) und „StVO §11 Abs2“ (46 Treffer, 10
gelesen), dazu RS0079255 aus der Abfrage zu § 16. Wortlaut der Rechtssätze:

* **Geschwindigkeit und Rechtsfahrgebot (OGH RS0073306 `ECLI:AT:OGH0002:1973:RS0073306`):** »Von einem Kraftfahrer muß die Einhaltung
  einer solchen Geschwindigkeit verlangt werden, die es ihm ermöglicht, sein Fahrzeug jederzeit unter Kontrolle zu halten und
  insbesondere das Gebot des § 7 Abs 1 StVO einzuhalten.«
* **Auch der Überholende bleibt an § 7 Abs 1 gebunden (OGH RS0073342 `ECLI:AT:OGH0002:1977:RS0073342`):** »Der Überholende darf den
  Seitenabstand nicht größer als nach § 15 Abs 4 StVO erforderlich wählen, denn auch er bleibt an die Grundregel des § 7 Abs 1 StVO
  gebunden, dann jeweils so weit rechts zu fahren ist, als dies unter Bedachtnahme auf Leichtigkeit und Flüssigkeit des Verkehrs
  zumutbar und ohne Gefährdung oder Behinderung anderer Straßenbenützer und ohne Beschädigung von Sachen möglich ist.«
* **Schutz des Folgeverkehrs (OGH RS0073321 `ECLI:AT:OGH0002:1974:RS0073321`):** »Die Bestimmungen der §§ 7 Abs 1, 12 Abs 2, 13 Abs 1 StVO
  dienen insbesondere auch dem Schutz des Folgeverkehrs (Mitverschulden an Unfall mit nachfolgendem Personenkraftwagen bei
  Blockierung einer zwei Fahrstreifen umfassenden Fahrbahnhälfte durch eine Fahrweise zwei Meter vom rechten Fahrbahnrand).« Die
  Rechtssätze zur Verschuldensteilung (etwa RS0027383, RS0026841: Abstand von 1,95 m beziehungsweise zwei Metern zum rechten Rand) sind
  Einzelfälle der Verschuldensabwägung; das Modell nennt keine Meterzahl (`rechtsfahren` ist eine Wertung).
* **Die StVO als Schutzgesetz (OGH RS0027803 `ECLI:AT:OGH0002:1976:RS0027803`):** »Die Normen der Straßenverkehrsordnung sind grundsätzlich
  Schutzvorschriften im Sinne des § 1311 ABGB.« (Schadenersatzrecht, nicht modelliert.)
* **Rückblick vor dem Einbiegen (OGH RS0073793 `ECLI:AT:OGH0002:1958:RS0073793`):** »Vor einem Einbiegen ist dann nach rückwärts zu
  blicken, wenn der Einbiegende damit rechnen muss, dass hinter ihm eine unklare Verkehrslage besteht und dass seine Zeichen von den
  hinter ihm kommenden Fahrzeugen missdeutet oder nicht wahrgenommen werden.« Dazu OGH RS0073770 (`ECLI:AT:OGH0002:1969:RS0073770`): Eine Verpflichtung, sich unmittelbar vor dem Abbiegen noch einmal zu überzeugen, ob man links überholt wird, »kann nur dann
  angenommen werden, wenn besondere Gründe eine Gefahr erkennen lassen«. Und RS0079255 (`ECLI:AT:OGH0002:1963:RS0079255`): Wer die Absicht »rechtzeitig angezeigt (§ 11 Abs 2) und sich davon überzeugt, dass niemand zum Überholen angesetzt hat (§ 12 Abs 1), dann ist er
  nicht verpflichtet, unmittelbar vor dem Abbiegen nach links noch einmal den nachfolgenden Verkehr zu beobachten. Er darf vielmehr
  darauf vertrauen (§ 3) […]«. Das sind **Präzisierungen** der Überzeugungspflicht des Abs 1 (`Wechsel`, Feld `ueberzeugt`:
  Tatsache, ob er sich überzeugt hat; was dafür genügt, ist Beweisfrage).
* **Fahrstreifenwechsel: rechtzeitig anzeigen, schon die Möglichkeit einer Gefährdung genügt (OGH RS0074341
  `ECLI:AT:OGH0002:1971:RS0074341`):** »Ein Fahrstreifenwechsel muss so rechtzeitig angezeigt werden, dass der Nachkommende die
  Möglichkeit hat, sich in Ruhe auf das Verhalten des Angeklagten einzustellen und Überlegungen über die notwendig gewordenen
  Gegenmaßnahmen anzustellen. Er muss unterbleiben, wenn die bloße Möglichkeit einer Gefährdung oder Behinderung anderer
  Verkehrsteilnehmer gegeben ist, wobei eine Behinderung insbesonders dann vorliegt, wenn ein anderer Straßenbenützer zu einem Bremsen
  oder Ausweichen genötigt wird.« Das trägt, dass im Modell das Nötigen zum Bremsen oder Ausweichen immer eine Behinderung ist
  (`wechsel_genoetigt_nie_ohne_verstoss`), und dass die „bloße Möglichkeit“ einer Gefährdung die Gefährdung ist (Wertung des Aufrufers).
* **Übersehen des Blinkers (OGH RS0073783 `ECLI:AT:OGH0002:1977:RS0073783`):** »Das Übersehen eines in Tätigkeit befindlichen Blinkers ist
  stets schwerwiegend (ZVR 1974/160).« Und OGH RS0073772: schwerwiegendes Verschulden, wenn jemand den Winker links betätigt, »dann aber
  stehen bleibt und schließlich doch links einbiegt, ohne die nachfahrenden Verkehrsteilnehmer zu beachten (Rückspiegel)« (beides
  Verschuldensabwägung, nicht modelliert).
* **Was „Fahrtrichtung“ ist (OGH RS0073764 `ECLI:AT:OGH0002:1969:RS0073764`, RS0073882 `ECLI:AT:OGH0002:1970:RS0073882`):** (`ECLI:AT:OGH0002:1969:RS0073764`) »Fahrtrichtung ist
  nicht eine Bewegungsrichtung im geographischen Sinn, sondern grundsätzlich die sich aus dem natürlichen oder besonders vorgeschriebenen
  Verlauf einer Fahrbahn ergebende Richtung.« und: Ist die Krümmung einer Straße so erheblich, dass ihre geradlinige Fortsetzung durch
  eine andere Straße als der natürliche Verlauf der bisherigen Fahrtrichtung angesehen werden muss, ist die Weiterbenützung der
  gekrümmten Straße „rechtzeitig anzuzeigen“ (Wertung des Aufrufers, ob eine Fahrtrichtungsänderung vorliegt; nicht modelliert).
* **Kreisverkehr (OGH RS0125383 `ECLI:AT:OGH0002:2009:RS0125383`):** »Weist die Fahrbahn eines Kreisverkehrs zwei Fahrstreifen auf, hat ein
  Lenker, der den Kreisverkehr verlassen möchte, sein Fahrzeug gemäß § 12 Abs 2 StVO auf den rechten Fahrstreifen zu lenken. Ist dazu ein
  Fahrstreifenwechsel erforderlich, gelten die Regeln des § 11 Abs 1 und 2 StVO.« (Das Modell trägt es: `einordnen` mit `rechtsEinbiegen`,
  `wechselErlaubt`.)

Die Rechtsprechung zum Reißverschlusssystem (Abs 5, eingefügt in jüngerer Zeit) wurde nicht abgefragt (Treffer in den abgefragten
Rechtssätzen: keine).

## Spannungen

Keine. Die Rechtssätze oben füllen unbestimmte Begriffe („so weit rechts […] wie […] möglich“, „so rechtzeitig“, „Gefährdung oder
Behinderung“) und widersprechen dem Wortlaut nicht (AGENTS.md 4.8).

## Befunde

* **Rechtsfahrgebot nur im Rahmen des Möglichen und Zumutbaren (`rechtsfahren_beispiele`):** Die Pflicht, so weit rechts zu fahren,
  besteht nur, wenn alle vier Voraussetzungen des Abs 1 vorliegen (Zumutbarkeit unter Bedachtnahme auf Leichtigkeit und Flüssigkeit,
  keine Gefährdung anderer, keine eigene Gefährdung, keine Sachbeschädigung); fehlt eine, besteht sie nicht; ist eine offen, ist die
  Pflicht offen. Das Modell nennt keinen Abstand in Metern: Das Gesetz auch nicht.
* **Nebeneinanderfahren und Fahrstreifenwahl hängen an der Zahl der Fahrstreifen (`nebeneinander_grenze`, `fahrstreifenwahl_grenze`):** Bei
  einem Fahrstreifen für die Fahrtrichtung erlaubt Abs 3 es nicht (Umkehrschluss); ab zwei Fahrstreifen nach Abs 3 bei Kraftfahrzeugen nur,
  wenn die Leichtigkeit und Flüssigkeit es erfordert; für andere Lenker sagt Abs 3 nichts (`offen`, § 68 Abs 2 StVO ungeprüft); im Ortsgebiet ab zwei durch Leit- oder Sperrlinien gekennzeichneten Fahrstreifen darf der Kraftfahrzeuglenker
  den Fahrstreifen frei wählen (Abs 3a).
* **Einbahn in Gegenrichtung nur mit Ausnahme (`einbahn_beispiele`):** Nach Abs 5 nur für die durch Verordnung ausgenommenen Gruppen und
  Radfahrer in Einbahnstraßen, die zugleich Wohnstraßen sind; Ausnahmen aus anderen Vorschriften (Wegerecht) sind nicht geprüft.
* **Wer zum Bremsen oder Ausweichen nötigt, verstößt immer gegen § 11 Abs 1 (`wechsel_genoetigt_nie_ohne_verstoss`):** Gleich wie die
  übrigen Angaben sind, auch bei Schienenfahrzeugen (OGH RS0074341; Abs 4 nimmt nur die Anzeige aus).
* **Fahrstreifenwechsel: Überzeugen, Anzeigen, rechtzeitig (`wechsel_beispiele`):** Alle Ausgänge sind erreichbar: kein Verstoß, Verstoß
  gegen Abs 1 (nicht überzeugt oder Gefährdung), Verstoß gegen Abs 2 (nicht oder nicht rechtzeitig angezeigt), offen, Schienenfahrzeug
  (nur die Anzeige eisenbahnrechtlich, Abs 1 gilt auch für sie).
* **Anzeige: Vorrichtung, dann Handzeichen, dann Signalstange (`anzeige_beispiele`):** Genau in dieser Stufung (Abs 3).
* **Reißverschluss ab zwei Fahrstreifen (`reissverschluss_grenze`):** Er gilt nur bei „mehr als einem Fahrstreifen“, also ab zwei, und
  nur, wenn ein Fahrstreifen endet oder nicht durchgehend befahrbar ist (Abs 5 Satz 1).
* **Einordnen (`einordnen_beispiele`):** Links einbiegen: auf den der Fahrbahnmitte zunächst gelegenen Fahrstreifen, auf Einbahnstraßen auf
  den linken; rechts: rechter Fahrstreifen; geradeaus: jeder. Die Regel gilt nur, soweit Fahrbahnbreite, Schienenfahrzeug-Regel und
  Bodenmarkierungen es zulassen (Abs 4); dann liefert das Modell `nichtGeboten`, nicht „erlaubt“.

**Annahmen:** (1) Alle Wertungen („zumutbar“, „Gefährdung“, „Behinderung“, „rechtzeitig“, „Fahrbahnbreite“, „ausreichend Platz“) entscheidet
der Aufrufer; Voreinstellung ist `offen`. (2) „Ortsgebiet“, „Einbahnstraße“, „Wohnstraße“, „Vorrangstraße“ und die Zahl der Fahrstreifen sind
Tatsachen des Aufrufers (§ 2 Abs 1 StVO und Verordnungen werden hier nicht abgefragt). (3) `keinVerstoss` heißt: Kein Verstoß gegen die
geprüften Absätze; andere Vorschriften (§§ 13, 15, 19 und weitere) bleiben ungeprüft. (4) § 7 Abs 3 regelt nur das Nebeneinanderfahren der Kraftfahrzeuglenker; für andere Lenker liefert das Modell `offen`, für nur einen Fahrstreifen `nein` als Umkehrschluss (Lesart).

## Nicht modelliert

* @nicht-modelliert 10011336/p7/abs3/satz3: Für den Wechsel des Fahrstreifens gilt § 11 Abs 1 (`wechselErlaubt`).
* @nicht-modelliert 10011336/p7/abs4/satz1: Ob andere gefährdet oder behindert werden, ist Wertung des Aufrufers.
* @nicht-modelliert 10011336/p7/abs5/satz3: Leit- oder Sperrlinien gegen die Einbahn anzubringen ist Sache der Behörde.
* Die Strafen (§ 99 StVO), das Verschulden und die Verschuldensteilung (Rechtssätze oben), die Reihenfolge des Einlassens beim
  Reißverschlusssystem (Abs 5, „jeweils im Wechsel“), der Reißverschluss bei Radfahrstreifen und Radwegen (Abs 5 Satz 2; siehe `StVO.Vorrangverzicht`), die Sicherung
  der Gegenfahrbahn durch Leit- und Sperrlinien (§ 7 Abs 5 Satz 3), Gleise an beiden Fahrbahnrändern über die Wertung hinaus (§ 7 Abs 1 Satz 2
  nur als Wertung), das Zufahren zum linken Fahrbahnrand bei Gefährdung (§ 7 Abs 4 Satz 1: eigene Wertung im Aufruf), das Verhalten gegenüber
  Schienenfahrzeugen (§ 28 Abs 2), Bodenmarkierungen (§ 9 Abs 6), die Anzeige der Schienenfahrzeuge (eisenbahnrechtlich, Abs 4).
* Verordnungen zu Einbahnausnahmen (§ 7 Abs 5 Satz 2: welche Gruppen ausgenommen sind, steht nicht im Gesetz), § 53 Abs 1 Z 10 und § 76b
  StVO (Hinweiszeichen, Wohnstraße).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 11, 12 StVO, OGH RS0073306, RS0073342, RS0073321, RS0027803, RS0073793, RS0079255 | `rechtsfahren_beispiele`, `nebeneinander_grenze`, `wechsel_beispiele`, `reissverschluss_grenze`, `einordnen_beispiele`

namespace AustrianLawLean.StVO.Fahrordnung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 7: Allgemeine Fahrordnung -/

/-- § 7 Abs 1 Satz 1: Die Pflicht, so weit rechts zu fahren, wie es unter Bedachtnahme auf Leichtigkeit und Flüssigkeit des Verkehrs
    zumutbar (`zumutbar`) und ohne Gefährdung, Behinderung oder Belästigung anderer (`ohneGefaehrdungAnderer`), ohne eigene Gefährdung
    (`ohneEigeneGefaehrdung`) und ohne Beschädigung von Sachen (`ohneSachschaden`) möglich ist. Kleene-„und“ der vier Wertungen:
    `ja` heißt, die Pflicht besteht im Umfang des Möglichen; `nein`, mindestens ein Merkmal fehlt; `offen`, es hängt an einer
    offenen Wertung.
    * @key 10011336/p7/abs1/satz1 -/
def rechtsfahren (zumutbar ohneGefaehrdungAnderer ohneEigeneGefaehrdung ohneSachschaden : Wertung) : Wertung :=
  und zumutbar (und ohneGefaehrdungAnderer (und ohneEigeneGefaehrdung ohneSachschaden))

/-- § 7 Abs 1 Satz 2: Gleise, die an beiden Rändern der Fahrbahn liegen, dürfen nicht in der Längsrichtung befahren werden, wenn der
    übrige Teil der Fahrbahn genügend Platz bietet (`genugPlatz`, Wertung). `ja` heißt: Das Befahren der Gleise ist verboten.
    * @key 10011336/p7/abs1/satz2 -/
def gleiseBefahrenVerboten (gleiseAnBeidenRaendern : Bool) (genugPlatz : Wertung) : Wertung :=
  und (ofBool gleiseAnBeidenRaendern) genugPlatz

/-- § 7 Abs 2: Die Pflicht, am rechten Fahrbahnrand zu fahren, wenn es die Verkehrssicherheit erfordert (`erfordert`, Wertung; die im
    Gesetz genannten Fälle sind Beispiele), „er darf hiebei aber nicht Personen gefährden oder Sachen beschädigen“ (`gefaehrdet`).
    * @key 10011336/p7/abs2 -/
def rechterRandPflicht (erfordert gefaehrdet : Wertung) : Wertung :=
  und erfordert (nicht gefaehrdet)

/-- § 7 Abs 3 Satz 1: Ein Kraftfahrzeuglenker darf neben einem anderen Fahrzeug fahren, wenn die Straße „wenigstens zwei Fahrstreifen für
    die betreffende Fahrtrichtung“ hat und es die Leichtigkeit und Flüssigkeit des Verkehrs erfordert (`erfordert`, Wertung).
    `nein` bei nur einem Fahrstreifen ist der **Umkehrschluss** aus der Beschränkung auf Straßen mit wenigstens zwei Fahrstreifen (Lesart). Für
    Lenker, die keine Kraftfahrzeuge lenken, regelt Abs 3 nichts: `offen` (nicht „verboten“; etwa Radfahrer dürfen nach § 68 Abs 2
    StVO unter bestimmten Voraussetzungen nebeneinander fahren, das prüft das Modul nicht).
    * @key 10011336/p7/abs3/satz1 -/
def nebeneinanderFahrenErlaubt (fahrstreifen : Nat) (kraftfahrzeug : Bool) (erfordert : Wertung) : Wertung :=
  if !kraftfahrzeug then offen
  else if 2 ≤ fahrstreifen then erfordert else nein

/-- § 7 Abs 3 Satz 2: Beim Nebeneinanderfahren nach Satz 1 darf, „außer auf Einbahnstraßen, die Fahrbahnmitte nicht überfahren“ werden.
    **Ausgewiesen** (Definition): Der Wert ist die Aussage des Gesetzes. `false` heißt nur, dass Satz 2 das Überfahren beim
    Nebeneinanderfahren nicht gestattet; das Überfahren der Fahrbahnmitte außerhalb des Nebeneinanderfahrens regelt Satz 2 nicht.
    * @key 10011336/p7/abs3/satz2 -/
def fahrbahnmitteUeberfahrenErlaubt (einbahn : Bool) : Bool := einbahn

/-- § 7 Abs 3a: Im Ortsgebiet darf der Lenker eines Kraftfahrzeuges auf Straßen mit mindestens zwei durch Leit- oder Sperrlinien
    gekennzeichneten Fahrstreifen für die Fahrtrichtung den Fahrstreifen frei wählen. `false` heißt nur, dass Abs 3a die freie
    Wahl nicht einräumt; ob der Lenker sonst (etwa nach § 7 Abs 1) einen Fahrstreifen wählen muss, sagt das nicht.
    * @key 10011336/p7/abs3a -/
def fahrstreifenFreiWaehlbar (ortsgebiet kraftfahrzeug : Bool) (gekennzeichneteFahrstreifen : Nat) : Bool :=
  ortsgebiet && kraftfahrzeug && 2 ≤ gekennzeichneteFahrstreifen

/-- § 7 Abs 4 Satz 2: Das Zufahren zum linken Fahrbahnrand ist, außer in Einbahnstraßen, bei starkem Verkehr (`starkerVerkehr`, Wertung), auf
    unübersichtlichen Straßenstellen (`unuebersichtlich`, Wertung), auf Vorrangstraßen im Ortsgebiet und auf Fahrbahnen mit Gleisen von
    Schienenfahrzeugen verboten (`ja` heißt verboten). Satz 1 (keine Gefährdung oder Behinderung) gilt zusätzlich und ist hier nicht abgebildet.
    * @key 10011336/p7/abs4/satz2 -/
def zufahrenLinkerRandVerboten (einbahn : Bool) (starkerVerkehr unuebersichtlich : Wertung)
    (vorrangstrasseImOrtsgebiet gleise : Bool) : Wertung :=
  if einbahn then nein
  else oder starkerVerkehr (oder unuebersichtlich (ofBool (vorrangstrasseImOrtsgebiet || gleise)))

/-- § 7 Abs 5 Satz 1 und 2: Darf eine Einbahnstraße entgegen der angezeigten Fahrtrichtung befahren werden? Nur für die durch
    Verordnung ausgenommenen Gruppen von Straßenbenützern (`durchVerordnungAusgenommen`, Tatsache des Aufrufers) und für Radfahrer in
    Einbahnstraßen, die zugleich Wohnstraßen im Sinne des § 76b sind. `false` heißt: Abs 5 erlaubt es nicht; Ausnahmen aus anderen
    Vorschriften (etwa Wegerecht nach § 26) prüft das Modul nicht.
    * @key 10011336/p7/abs5/satz1
    * @key 10011336/p7/abs5/satz2 -/
def einbahnGegenrichtungErlaubt (durchVerordnungAusgenommen radfahrer wohnstrasse : Bool) : Bool :=
  durchVerordnungAusgenommen || (radfahrer && wohnstrasse)

/-- § 7 Abs 6: Mit Kraftfahrzeugen ist es verboten, dieselbe Straße oder dieselben Straßenzüge innerhalb eines örtlichen Bereiches ohne
    zwingenden Grund (`zwingenderGrund`, Wertung) mehrmals hintereinander zu befahren (`mehrfach`) oder den Motor am Stand länger als
    unbedingt notwendig (`motorLaenger`, Wertung) laufen zu lassen. `ja` heißt: Verstoß.
    * @key 10011336/p7/abs6 -/
def abs6Verstoss (kraftfahrzeug mehrfach : Bool) (zwingenderGrund motorLaenger : Wertung) : Wertung :=
  und (ofBool kraftfahrzeug) (oder (und (ofBool mehrfach) (nicht zwingenderGrund)) motorLaenger)

/-- Befund (§ 7 Abs 1): Das Rechtsfahrgebot besteht nur, wenn alle vier Voraussetzungen bejaht sind; ein `nein` genügt, es zu verneinen;
    ist eine Wertung offen und keine verneint, ist die Pflicht offen. -/
theorem rechtsfahren_beispiele :
    rechtsfahren ja ja ja ja = ja ∧ rechtsfahren nein ja ja ja = nein ∧ rechtsfahren ja nein ja ja = nein ∧
    rechtsfahren ja ja nein ja = nein ∧ rechtsfahren ja ja ja nein = nein ∧ rechtsfahren ja offen ja ja = offen ∧
    rechtsfahren offen nein ja ja = nein := by
  decide

/-- Befund (§ 7 Abs 1 Satz 2, Abs 2, Abs 6): Alle Ausgänge der übrigen Wertungsfunktionen. Gleise: verboten nur bei Gleisen an beiden Rändern
    und genügend Platz. Rechter Rand: nur bei Erfordernis und ohne Gefährdung. Abs 6: Mehrfaches Befahren ohne zwingenden Grund ist ein Verstoß,
    mit zwingendem Grund nicht; ohne Kraftfahrzeug nie. -/
theorem wertungsfunktionen_beispiele :
    gleiseBefahrenVerboten true ja = ja ∧ gleiseBefahrenVerboten true nein = nein ∧ gleiseBefahrenVerboten false ja = nein ∧
    gleiseBefahrenVerboten true offen = offen ∧
    rechterRandPflicht ja nein = ja ∧ rechterRandPflicht ja ja = nein ∧ rechterRandPflicht nein nein = nein ∧
    rechterRandPflicht ja offen = offen ∧
    abs6Verstoss true true nein nein = ja ∧ abs6Verstoss true true ja nein = nein ∧ abs6Verstoss true false nein ja = ja ∧
    abs6Verstoss false true nein ja = nein ∧ abs6Verstoss true true offen nein = offen := by
  decide

/-- Befund (§ 7 Abs 3): Genau ab zwei Fahrstreifen für die Fahrtrichtung ist das Nebeneinanderfahren eine Frage der Leichtigkeit und
    Flüssigkeit; bei einem Fahrstreifen gibt Abs 3 die Erlaubnis nicht (`nein`, Umkehrschluss). Bei Lenkern, die kein Kraftfahrzeug lenken,
    sagt Abs 3 nichts (`offen`, nicht „verboten“; § 68 Abs 2 StVO nicht geprüft). Die Fahrbahnmitte darf nur auf Einbahnstraßen überfahren
    werden (Definition). Grenze beidseitig: 1 Fahrstreifen `nein`, 2 Fahrstreifen entscheidet die Wertung. -/
theorem nebeneinander_grenze :
    nebeneinanderFahrenErlaubt 1 true ja = nein ∧ nebeneinanderFahrenErlaubt 2 true ja = ja ∧
    nebeneinanderFahrenErlaubt 2 true nein = nein ∧ nebeneinanderFahrenErlaubt 3 true offen = offen ∧
    nebeneinanderFahrenErlaubt 2 false ja = offen ∧ nebeneinanderFahrenErlaubt 1 false ja = offen ∧
    -- Definition ausgewiesen (kein Befund):
    fahrbahnmitteUeberfahrenErlaubt true = true ∧ fahrbahnmitteUeberfahrenErlaubt false = false := by
  decide

/-- Befund (§ 7 Abs 3a): Freie Fahrstreifenwahl nur im Ortsgebiet, für Kraftfahrzeuge und ab zwei gekennzeichneten Fahrstreifen; bei
    einem Fahrstreifen nicht (letzter Wert, der nicht passt) und bei zwei (erster, der passt). -/
theorem fahrstreifenwahl_grenze :
    fahrstreifenFreiWaehlbar true true 1 = false ∧ fahrstreifenFreiWaehlbar true true 2 = true ∧
    fahrstreifenFreiWaehlbar false true 2 = false ∧ fahrstreifenFreiWaehlbar true false 2 = false := by
  decide

/-- Befund (§ 7 Abs 4): In Einbahnstraßen ist das Zufahren zum linken Rand nie nach Satz 2 verboten; sonst bei starkem Verkehr, auf
    unübersichtlichen Stellen, auf Vorrangstraßen im Ortsgebiet und bei Gleisen. -/
theorem linker_rand_beispiele :
    zufahrenLinkerRandVerboten true ja ja true true = nein ∧ zufahrenLinkerRandVerboten false ja nein false false = ja ∧
    zufahrenLinkerRandVerboten false nein ja false false = ja ∧ zufahrenLinkerRandVerboten false nein nein true false = ja ∧
    zufahrenLinkerRandVerboten false nein nein false true = ja ∧ zufahrenLinkerRandVerboten false nein nein false false = nein ∧
    zufahrenLinkerRandVerboten false offen nein false false = offen := by
  decide

/-- Befund (§ 7 Abs 5): Gegen die Einbahn nur mit Ausnahme: Durch Verordnung ausgenommen, oder Radfahrer in einer Wohnstraße, die zugleich
    Einbahnstraße ist; ein Radfahrer allein oder eine Wohnstraße allein genügt nicht. -/
theorem einbahn_beispiele :
    einbahnGegenrichtungErlaubt false false false = false ∧ einbahnGegenrichtungErlaubt true false false = true ∧
    einbahnGegenrichtungErlaubt false true true = true ∧ einbahnGegenrichtungErlaubt false true false = false ∧
    einbahnGegenrichtungErlaubt false false true = false := by
  decide

/-! ## § 11: Fahrtrichtung, Fahrstreifenwechsel, Reißverschluss -/

/-- Der Vorgang des Änderns der Fahrtrichtung oder des Wechsels des Fahrstreifens (§ 11 Abs 1 und 2). Wertungen haben die Voreinstellung
    `offen`. -/
structure Wechsel where
  /-- Es handelt sich um ein Schienenfahrzeug (Abs 4: ob und wie die Fahrtrichtungsänderung oder der Wechsel anzuzeigen ist, richtet
      sich nach den eisenbahnrechtlichen Vorschriften; Abs 1 gilt auch für sie). -/
  schienenfahrzeug : Bool
  /-- Abs 1: Der Lenker hat sich davon überzeugt, dass der Vorgang ohne Gefährdung oder Behinderung möglich ist (Tatsache; was dafür
      genügt, ist Beweisfrage, siehe OGH RS0073793, RS0073770, RS0079255). -/
  ueberzeugt : Bool
  /-- Abs 1: Eine Gefährdung anderer Straßenbenützer ist möglich (OGH RS0074341: schon die bloße Möglichkeit; Wertung). -/
  gefaehrdung : Wertung := .offen
  /-- Ein anderer Straßenbenützer wird zum Bremsen oder Ausweichen genötigt (OGH RS0074341: dann liegt eine Behinderung vor). -/
  genoetigtZuBremsenOderAusweichen : Bool
  /-- Abs 1: Sonst eine Behinderung anderer Straßenbenützer (Wertung). -/
  behinderung : Wertung := .offen
  /-- Abs 2 Satz 1: Der Vorgang wurde angezeigt. -/
  angezeigt : Bool
  /-- Abs 2 Satz 1: „so rechtzeitig […], daß sich andere Straßenbenützer auf den angezeigten Vorgang einstellen können“ (Wertung). -/
  rechtzeitig : Wertung := .offen
  deriving Repr

/-- Behinderung nach Abs 1 mit OGH RS0074341: Wer zum Bremsen oder Ausweichen nötigt, behindert; sonst entscheidet die Wertung. -/
def Wechsel.behindert (w : Wechsel) : Wertung := if w.genoetigtZuBremsenOderAusweichen then ja else w.behinderung

/-- Ergebnis der Prüfung nach § 11 Abs 1 und 2 (Abs 3 nur die Art der Anzeige, siehe `anzeigeMittel`). -/
inductive WechselErgebnis where
  /-- Weder Abs 1 noch Abs 2 verletzt (ungeprüft: andere Vorschriften). -/
  | keinVerstoss
  /-- Verstoß gegen Abs 1: nicht überzeugt oder Gefährdung oder Behinderung. -/
  | verstossAbs1
  /-- Verstoß gegen Abs 2: nicht oder nicht rechtzeitig angezeigt. -/
  | verstossAbs2
  /-- Eine Wertung ist offen, ein Verstoß steht nicht fest, ein Nichtverstoß auch nicht. -/
  | offen
  /-- Schienenfahrzeug, Abs 1 nicht verletzt: Abs 4 überlässt die Anzeige (also nur Abs 2 und 3) den eisenbahnrechtlichen Vorschriften;
      das Modell prüft sie nicht. Das ist kein „kein Verstoß“. -/
  | nachEisenbahnrecht
  deriving DecidableEq, Repr

/-- § 11 Abs 1 und 2 mit OGH RS0074341: Prüfung in der Reihenfolge Abs 1 (überzeugt, keine Gefährdung oder Behinderung; gilt auch für
    Schienenfahrzeuge), dann bei Schienenfahrzeugen Abs 4 (Anzeige eisenbahnrechtlich, bei offener Wertung zu Abs 1 `offen`), sonst
    Abs 2 (angezeigt und rechtzeitig). Ein Verstoß steht fest, sobald ein Element verneint ist; ein Nichtverstoß nur, wenn alle
    Elemente feststehen.
    * @key 10011336/p11/abs1
    * @key 10011336/p11/abs2/satz1
    * @key 10011336/p11/abs4 -/
def wechselErlaubt (w : Wechsel) : WechselErgebnis :=
  if !w.ueberzeugt || w.gefaehrdung == .ja || w.behindert == .ja then .verstossAbs1
  else if w.schienenfahrzeug then
    (if w.gefaehrdung == .nein && w.behindert == .nein then .nachEisenbahnrecht else .offen)
  else if !w.angezeigt || w.rechtzeitig == .nein then .verstossAbs2
  else if w.gefaehrdung == .nein && w.behindert == .nein && w.rechtzeitig == .ja then .keinVerstoss
  else .offen

/-- Ein gewöhnlicher Fahrstreifenwechsel (Beispiele): überzeugt, angezeigt, ohne Nötigung, Wertungen offen. -/
def beispielWechsel : Wechsel :=
  { schienenfahrzeug := false, ueberzeugt := true, genoetigtZuBremsenOderAusweichen := false, angezeigt := true }

/-- Befund (§ 11 Abs 1, 2 und 4): Alle fünf Ausgänge. Mit entschiedenen Wertungen kein Verstoß; ohne Überzeugung ein Verstoß gegen Abs 1
    (auch beim Schienenfahrzeug); ohne Anzeige gegen Abs 2; bei offenen Wertungen offen; Schienenfahrzeug mit unverletztem Abs 1:
    Anzeige eisenbahnrechtlich. -/
theorem wechsel_beispiele :
    wechselErlaubt { beispielWechsel with gefaehrdung := .nein, behinderung := .nein, rechtzeitig := .ja } = .keinVerstoss ∧
    wechselErlaubt { beispielWechsel with ueberzeugt := false, gefaehrdung := .nein, behinderung := .nein, rechtzeitig := .ja }
      = .verstossAbs1 ∧
    wechselErlaubt { beispielWechsel with angezeigt := false, gefaehrdung := .nein, behinderung := .nein } = .verstossAbs2 ∧
    wechselErlaubt { beispielWechsel with gefaehrdung := .nein, behinderung := .nein, rechtzeitig := .nein } = .verstossAbs2 ∧
    wechselErlaubt beispielWechsel = .offen ∧
    wechselErlaubt { beispielWechsel with schienenfahrzeug := true, gefaehrdung := .nein, behinderung := .nein } = .nachEisenbahnrecht ∧
    wechselErlaubt { beispielWechsel with schienenfahrzeug := true } = .offen ∧
    wechselErlaubt { beispielWechsel with schienenfahrzeug := true, ueberzeugt := false } = .verstossAbs1 := by
  decide

/-- **Satz (OGH RS0074341):** Wer einen anderen Straßenbenützer zum Bremsen oder Ausweichen nötigt, verstößt gegen Abs 1 (Behinderung),
    gleich wie die übrigen Angaben sind, auch bei Schienenfahrzeugen (Abs 4 nimmt nur die Anzeige aus). -/
theorem wechsel_genoetigt_nie_ohne_verstoss (w : Wechsel) (h : w.genoetigtZuBremsenOderAusweichen = true) :
    wechselErlaubt w = .verstossAbs1 := by
  unfold wechselErlaubt
  have hb : w.behindert = ja := by simp [Wechsel.behindert, h]
  simp [hb]

/-- Nicht-Leerheit von `wechsel_genoetigt_nie_ohne_verstoss`: Ein Lenker wechselt den Fahrstreifen und nötigt den Nachkommenden zum Bremsen. -/
example : wechselErlaubt { beispielWechsel with genoetigtZuBremsenOderAusweichen := true } = .verstossAbs1 := by decide

/-- § 11 Abs 3: Die Art der Anzeige. -/
inductive AnzeigeMittel where
  /-- Die am Fahrzeug angebrachten Vorrichtungen (Fahrtrichtungsanzeiger). -/
  | vorrichtung
  /-- Deutlich erkennbare Handzeichen. -/
  | handzeichen
  /-- Eine Signalstange. -/
  | signalstange
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Die Anzeige erfolgt mit den Vorrichtungen am Fahrzeug; sind sie nicht vorhanden oder gestört, durch Handzeichen; sind
    auch diese wegen der Beschaffenheit des Fahrzeuges oder seiner Ladung nicht erkennbar, mit einer Signalstange.
    * @key 10011336/p11/abs3 -/
def anzeigeMittel (vorrichtungVorhanden gestoert handzeichenErkennbar : Bool) : AnzeigeMittel :=
  if vorrichtungVorhanden && !gestoert then .vorrichtung
  else if handzeichenErkennbar then .handzeichen
  else .signalstange

/-- § 11 Abs 2 Satz 2: Die Anzeige ist zu beenden, wenn der Lenker sein Vorhaben ausgeführt hat oder von ihm Abstand nimmt.
    **Ausgewiesen** (Definition, kein Befund): Der Wert ist die Aussage des Gesetzes.
    * @key 10011336/p11/abs2/satz2 -/
def anzeigeBeenden (ausgefuehrt abstandGenommen : Bool) : Bool := ausgefuehrt || abstandGenommen

/-- Befund (§ 11 Abs 2 und 3): Alle drei Mittel in der Stufung des Gesetzes; die Anzeige endet mit der Ausführung oder dem Abstandnehmen,
    nicht vorher. -/
theorem anzeige_beispiele :
    anzeigeMittel true false true = .vorrichtung ∧ anzeigeMittel true true true = .handzeichen ∧
    anzeigeMittel false false true = .handzeichen ∧ anzeigeMittel true true false = .signalstange ∧
    -- Definition ausgewiesen (kein Befund):
    anzeigeBeenden true false = true ∧ anzeigeBeenden false true = true ∧ anzeigeBeenden false false = false := by
  decide

/-- § 11 Abs 5 Satz 1: Das Reißverschlusssystem gilt auf Straßen mit „mehr als einem Fahrstreifen“ für die Fahrtrichtung, wenn das
    durchgehende Befahren eines Fahrstreifens nicht möglich oder nicht zulässig ist oder ein Fahrstreifen endet.
    * @key 10011336/p11/abs5/satz1 -/
def reissverschlussGilt (fahrstreifen : Nat) (durchgehendNichtMoeglichOderZulaessig fahrstreifenEndet : Bool) : Bool :=
  1 < fahrstreifen && (durchgehendNichtMoeglichOderZulaessig || fahrstreifenEndet)

/-- Befund (§ 11 Abs 5): Grenze beidseitig: bei einem Fahrstreifen gilt das Reißverschlusssystem nicht, bei zwei Fahrstreifen und endendem
    Fahrstreifen gilt es; ohne Ende und ohne Sperre nicht. -/
theorem reissverschluss_grenze :
    reissverschlussGilt 1 false true = false ∧ reissverschlussGilt 2 false true = true ∧ reissverschlussGilt 2 true false = true ∧
    reissverschlussGilt 2 false false = false := by
  decide

/-! ## § 12: Einordnen -/

/-- Die Absicht des Lenkers an der Kreuzung (§ 12 Abs 1 bis 3). -/
inductive Absicht where
  | linksEinbiegen
  | rechtsEinbiegen
  | geradeaus
  deriving DecidableEq, Repr

/-- Auf welchen Fahrstreifen das Fahrzeug zu lenken ist. -/
inductive Streifen where
  /-- Abs 1: der der Fahrbahnmitte zunächst gelegene Fahrstreifen der Fahrtrichtung. -/
  | zurFahrbahnmitte
  /-- Abs 1: auf Einbahnstraßen der linke Fahrstreifen der Fahrbahn. -/
  | linkerBeiEinbahn
  /-- Abs 2: der rechte Fahrstreifen der Fahrtrichtung. -/
  | rechter
  /-- Abs 3: jeder Fahrstreifen der Fahrtrichtung. -/
  | jeder
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bis 3: Der Fahrstreifen für die Absicht.
    * @key 10011336/p12/abs1/satz1
    * @key 10011336/p12/abs2
    * @key 10011336/p12/abs3 -/
def einordnung (a : Absicht) (einbahn : Bool) : Streifen :=
  match a with
  | .linksEinbiegen => if einbahn then .linkerBeiEinbahn else .zurFahrbahnmitte
  | .rechtsEinbiegen => .rechter
  | .geradeaus => .jeder

/-- Ergebnis des Einordnens (§ 12 Abs 1 bis 4). -/
inductive Einordnen where
  /-- Die Pflicht besteht, auf diesen Fahrstreifen zu lenken (bei Abs 3: sie darf jeden benützen). -/
  | auf (s : Streifen)
  /-- Abs 1 Satz 1: Der Lenker hat sich nicht davon überzeugt, dass niemand zum Überholen angesetzt hat. -/
  | ueberzeugungFehlt
  /-- Abs 1 Satz 2: Ein Radfahrer ist durch Hinweiszeichen befreit und hat sich nach den Hinweiszeichen zu verhalten. -/
  | nachHinweiszeichen
  /-- Abs 4: Die Regel gilt nicht (Fahrbahnbreite, Schienenfahrzeuge, Bodenmarkierung); das heißt nicht „erlaubt“. -/
  | nichtGeboten
  /-- Abs 4: Ob die Fahrbahnbreite es zulässt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bis 4: Prüfung in der Reihenfolge Abs 4 (Schienenfahrzeug-Regel oder Bodenmarkierung entgegen: `nichtGeboten`;
    Fahrbahnbreite als Wertung), Abs 1 Satz 2 (Radfahrer mit befreiendem Hinweiszeichen), Abs 1 Satz 1 (Überzeugung, nur beim Linkseinbiegen),
    dann die Einordnung.
    * @key 10011336/p12/abs1/satz2
    * @key 10011336/p12/abs4 -/
def einordnen (a : Absicht) (einbahn radfahrerBefreit ueberzeugtNiemandUeberholt schienenregelEntgegen bodenmarkierungAnders : Bool)
    (breiteLaesstZu : Wertung) : Einordnen :=
  if schienenregelEntgegen || bodenmarkierungAnders then .nichtGeboten
  else match breiteLaesstZu with
    | nein => .nichtGeboten
    | offen => .offen
    | ja =>
      if a == .linksEinbiegen && radfahrerBefreit then .nachHinweiszeichen
      else if a == .linksEinbiegen && !ueberzeugtNiemandUeberholt then .ueberzeugungFehlt
      else .auf (einordnung a einbahn)

/-- Befund (§ 12 Abs 1 bis 4): Alle Ausgänge. Links einbiegen auf den der Fahrbahnmitte zunächst gelegenen Fahrstreifen (auf Einbahnstraßen
    auf den linken), rechts auf den rechten, geradeaus beliebig; ohne Überzeugung die Verletzung der Abs-1-Pflicht; befreite Radfahrer nach
    dem Hinweiszeichen; bei zu schmaler Fahrbahn, Bodenmarkierung oder Schienenfahrzeug-Regel nicht geboten, bei offener Breite offen. -/
theorem einordnen_beispiele :
    einordnen .linksEinbiegen false false true false false ja = .auf .zurFahrbahnmitte ∧
    einordnen .linksEinbiegen true false true false false ja = .auf .linkerBeiEinbahn ∧
    einordnen .rechtsEinbiegen false false true false false ja = .auf .rechter ∧
    einordnen .geradeaus false false true false false ja = .auf .jeder ∧
    einordnen .linksEinbiegen false false false false false ja = .ueberzeugungFehlt ∧
    einordnen .linksEinbiegen false true true false false ja = .nachHinweiszeichen ∧
    einordnen .linksEinbiegen false false true false false nein = .nichtGeboten ∧
    einordnen .linksEinbiegen false false true true false ja = .nichtGeboten ∧
    einordnen .linksEinbiegen false false true false true ja = .nichtGeboten ∧
    einordnen .linksEinbiegen false false true false false offen = .offen := by
  decide

/-- **Satz (Abs 1 und 2, OGH RS0125383 für den Kreisverkehr):** Wer rechts einbiegen will und bei dem Abs 4 nicht entgegensteht, ist auf den
    rechten Fahrstreifen zu lenken, gleich ob Einbahn, gleich was sonst gilt. -/
theorem rechts_einbiegen_rechter_streifen (e r u : Bool) :
    einordnen .rechtsEinbiegen e r u false false ja = .auf .rechter := by
  simp [einordnen, einordnung]

/-- § 12 Abs 5: Einspurige, später ankommende Fahrzeuge dürfen vor Kreuzungen und dergleichen neben oder zwischen angehaltenen Fahrzeugen
    nur vorfahren, wenn ausreichend Platz vorhanden ist (`ausreichendPlatz`, Wertung) und Lenker, die ihre Einbiegeabsicht angezeigt haben,
    nicht behindert werden (`behindertEinbiegende`, Wertung). `ja` heißt: Die beiden genannten Bedingungen sind erfüllt; das Vorfahren ist
    nur dann nach Abs 5 zulässig, wenn auch die Voraussetzungen des Satzes vorliegen (einspuriges, später ankommendes Fahrzeug, angehaltene
    Fahrzeuge vor Kreuzung oder dergleichen), die das Modell als Tatsachen des Aufrufers voraussetzt.
    * @key 10011336/p12/abs5 -/
def vorfahrenEinspurig (ausreichendPlatz behindertEinbiegende : Wertung) : Wertung :=
  und ausreichendPlatz (nicht behindertEinbiegende)

/-- Befund (§ 12 Abs 5): Das Vorfahren ist nur zulässig, wenn Platz ist und niemand beim Einbiegen behindert wird; ein `nein` bei einem der
    beiden entscheidet, sonst bleibt es offen. -/
theorem vorfahren_beispiele :
    vorfahrenEinspurig ja nein = ja ∧ vorfahrenEinspurig nein nein = nein ∧ vorfahrenEinspurig ja ja = nein ∧
    vorfahrenEinspurig ja offen = offen ∧ vorfahrenEinspurig offen ja = nein := by
  decide

end AustrianLawLean.StVO.Fahrordnung
