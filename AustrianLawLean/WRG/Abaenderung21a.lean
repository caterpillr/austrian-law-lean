import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Nachträgliche Auflagen, Zuordnung des Rechtes, Staumaße, Talsperren, Wassermangel (§§ 21a bis 25 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 21a (`NOR40044089`), § 21b (`NOR40127581`), § 22 (`NOR12141091`), § 23 (`NOR12141161`), § 23a (`NOR40191814`), § 24 (`NOR12143762`), § 25 (`NOR12141163`). § 21a gilt in dieser Fassung seit 23. Dezember 2004, § 23a seit 26. April 2017.

Zitate:
* **§ 21a WRG:**
  * § 21a Abs 1 Satz 1: „Ergibt sich nach Erteilung der Bewilligung insbesondere unter Beachtung der Ergebnisse der Bestandsaufnahme (§ 55d), dass öffentliche Interessen (§ 105) trotz Einhaltung der im Bewilligungsbescheid oder in sonstigen Bestimmungen enthaltenen Auflagen und Vorschriften nicht hinreichend geschützt sind, hat die Behörde vorbehaltlich § 52 Abs. 2 zweiter Satz die nach dem nunmehrigen Stand der Technik (§ 12a) zur Erreichung dieses Schutzes erforderlichen anderen oder zusätzliche Auflagen vorzuschreiben, Anpassungsziele festzulegen und die Vorlage entsprechender Projektsunterlagen über die Anpassung aufzutragen.“
  * § 21a Abs 1 Satz 2: „Art und Ausmaß der Wasserbenutzung vorübergehend oder auf Dauer einzuschränken oder die Wasserbenutzung vorübergehend oder auf Dauer zu untersagen.“
  * § 21a Abs 2 Satz 1: „Für die Erfüllung von Anordnungen nach Abs. 1 sowie für die Planung der erforderlichen Anpassungsmaßnahmen und die Vorlage von diesbezüglichen Projektsunterlagen sind von der Behörde jeweils angemessene Fristen einzuräumen; hinsichtlich des notwendigen Inhalts der Projektsunterlagen gilt § 103.“
  * § 21a Abs 2 Satz 2: „Diese Fristen sind zu verlängern, wenn der Verpflichtete nachweist, daß ihm die Einhaltung der Frist ohne sein Verschulden unmöglich ist.“
  * § 21a Abs 2 Satz 3: „Ein rechtzeitig eingebrachter Verlängerungsantrag hemmt den Ablauf der Frist.“
  * § 21a Abs 2 Satz 4: „Bei fruchtlosem Ablauf der Frist findet § 27 Abs. 4 sinngemäß Anwendung.“
  * § 21a Abs 3 Satz 1: „Die Behörde darf Maßnahmen nach Abs. 1 nicht vorschreiben, wenn diese Maßnahmen unverhältnismäßig sind.“
  * § 21a Abs 3 Satz 2: „Dabei gelten folgende Grundsätze:“
  * § 21a Abs 3 lit a: „der mit der Erfüllung dieser Maßnahmen verbundene Aufwand darf nicht außer Verhältnis zu dem damit angestrebten Erfolg stehen, wobei insbesondere Art, Menge und Gefährlichkeit der von der Wasserbenutzung ausgehenden Auswirkungen und Beeinträchtigungen sowie die Nutzungsdauer, die Wirtschaftlichkeit und die technische Besonderheit der Wasserbenutzung zu berücksichtigen sind;“
  * § 21a Abs 3 lit b: „bei Eingriffen in bestehende Rechte ist nur das jeweils gelindeste noch zum Ziele führende Mittel zu wählen;“
  * § 21a Abs 3 lit c Satz 1: „verschiedene Eingriffe können nacheinander vorgeschrieben werden.“
  * § 21a Abs 3 lit c Satz 2: „(Anm.: lit. d aufgehoben durch BGBl. I Nr. 82/2003)“
  * § 21a Abs 4: „Liegt ein genehmigter Sanierungsplan (§ 92) oder ein Sanierungsprogramm (§ 33d) vor, so dürfen Maßnahmen nach Abs. 1 darüber nicht hinausgehen.“
  * § 21a Abs 5: „Die Abs. 1 bis 4 finden auf sonstige Anlagen und Bewilligungen nach den Bestimmungen dieses Bundesgesetzes sinngemäß Anwendung.“
* **§ 21b WRG:**
  * § 21b: „Die nach diesem Bundesgesetz vorgeschriebenen Auflagen sind auf Antrag mit Bescheid aufzuheben oder abzuändern, wenn und soweit die Voraussetzungen für ihre Vorschreibung nicht mehr vorliegen.“
* **§ 22 WRG:**
  * § 22 Abs 1 Satz 1: „Bei nicht ortsfesten Wasserbenutzungsanlagen ist die Bewilligung auf die Person des Wasserberechtigten beschränkt; bei allen anderen Wasserbenutzungsrechten ist Wasserberechtigter der jeweilige Eigentümer der Betriebsanlage oder Liegenschaft, mit der diese Rechte verbunden sind.“
  * § 22 Abs 1 Satz 2: „Wasserbenutzungsrechte sind kein Gegenstand grundbücherlicher Eintragung.“
  * § 22 Abs 2 Satz 1: „Die Übertragung von Betriebsanlagen oder Liegenschaften, mit denen Wasserbenutzungsrechte verbunden sind, ist vom neuen Wasserberechtigten der Wasserbuchbehörde zur Ersichtlichmachung im Wasserbuch (§ 124) anzuzeigen.“
  * § 22 Abs 2 Satz 2: „(Anm.: Abs. 3 aufgehoben durch Art. I Z 9, BGBl. Nr. 252/1990)“
* **§ 23 WRG:**
  * § 23 Abs 1 Satz 1: „Bei allen Triebwerken und Stauanlagen ist der erlaubte höchste und, wenn es die Rücksicht auf den geregelten Ablauf des Wassers verlangt, auch der niederste zulässige Wasserstand durch Staumaße auf Kosten desjenigen zu bezeichnen, dem die Benutzung dieser Werke und Anlagen zusteht.“
  * § 23 Abs 1 Satz 2: „Diese Bezeichnung ist bei neuen Triebwerken und Stauanlagen gleich bei ihrer Errichtung, bei bereits bestehenden solchen Werken aber, bei denen sie fehlt, nachträglich zu bewerkstelligen.“
  * § 23 Abs 1 Satz 3: „Das Staumaß muß von dem Wasserberechtigten an einer Stelle, an der es leicht beobachtet werden kann und für die Beteiligten zugänglich ist, in solcher Weise hergestellt und erhalten werden, daß es gegen absichtliche Einwirkungen sowie gegen Zerstörung durch Zeit und Zufall möglichst gesichert ist.“
  * § 23 Abs 1 Satz 4: „Die Höhenlage des Staumaßes ist gegenüber mindestens einem nahegelegenen unverrückbaren Festpunkt, der zugleich zur Überprüfung der Höhenlage aller wesentlichen Teile der Stau- und Werksanlage herangezogen werden kann, festzulegen.“
  * § 23 Abs 2: „Die Form der Staumaße und Festpunkte und der Vorgang bei ihrer Anbringung werden durch Verordnung bestimmt.“
* **§ 23a WRG:**
  * § 23a Abs 1 Satz 1: „Für Talsperren und Speicher, Flußkraftwerke ausgenommen, deren Höhe über Gründungssohle 15 m übersteigt oder durch die eine zusätzliche Wassermenge von mehr als 500 000“ m³ (Einheit im RIS hochgestellt) „zurückgehalten wird, ist vom Wasserberechtigten ein fachlich qualifizierter, verläßlicher und mit der Anlage vertrauter Talsperrenverantwortlicher sowie eine entsprechende Stellvertretung schriftlich zu bestellen und der Bezirksverwaltungsbehörde, der Gewässeraufsicht sowie dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft bekanntzugeben.“
  * § 23a Abs 1 Satz 2: „Der Talsperrenverantwortliche und seine Vertretung müssen dem technischen Führungsstab des Unternehmens angehören, die Befugnis haben, alle im Interesse der Talsperrensicherheit erforderlichen Maßnahmen zu veranlassen, und in angemessener Frist leicht erreichbar sein.“
  * § 23a Abs 2 Satz 1: „Auf Antrag des Wasserberechtigten kann die Wasserrechtsbehörde ausnahmsweise mit Bescheid gestatten, daß die Funktion des Talsperrenverantwortlichen und seiner Vertretung von Personen ausgeübt wird, die nicht dem Unternehmen angehören.“
  * § 23a Abs 2 Satz 2: „In diesem Fall hat der Wasserberechtigte mit der Funktion des Talsperrenverantwortlichen oder dessen Vertretung einen fachlich qualifizierten, verläßlichen und mit der Anlage vertrauten Befugten (§ 134 GewO 1994, § 1 ZTG) der Fachbereiche Bauwesen oder Kulturtechnik und Wasserwirtschaft zu bestellen und mit allen Befugnissen auszustatten.“
  * § 23a Abs 3 Satz 1: „Der Talsperrenverantwortliche hat die Einhaltung der auf die Sicherheit der Talsperre bezughabenden Vorschriften und Verwaltungsakte zu überwachen.“
  * § 23a Abs 3 Satz 2: „Er hat festgestellte Mängel abzustellen, den Wasserberechtigten hierüber unverzüglich zu informieren und besondere Vorkommnisse der Wasserrechtsbehörde, der Gewässeraufsicht und dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft unverzüglich mitzuteilen.“
  * § 23a Abs 3 Satz 3: „Umfassende Berichte über die Stand- und Betriebssicherheit der Gesamtanlage sind der Gewässeraufsicht und dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft jährlich vorzulegen.“
  * § 23a Abs 3 Satz 4: „Durch Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft können Aufgaben und Tätigkeit des Talsperrenverantwortlichen näher geregelt werden.“
* **§ 24 WRG:**
  * § 24 Abs 1 Satz 1: „Sobald das Wasser über die durch das Staumaß festgesetzte Höhe wächst, muß der Wasserberechtigte durch Öffnen der Schleusen, durch Betätigung aller sonst bestehenden Vorrichtungen, durch deren Indienststellung eine Absenkung des Wasserspiegels erreicht werden kann, sowie überhaupt durch Wegräumung der Hindernisse den Wasserabfluß so lange fördern, bis das Wasser wieder auf die normale Stauhöhe herabgesunken ist.“
  * § 24 Abs 1 Satz 2: „Sobald aber das Wasser unter den niedersten zulässigen Wasserstand sinkt, muß der Wasserberechtigte durch Betätigung der Reguliervorrichtungen diesen Wasserstand in einer die anderen Wasserberechtigten möglichst wenig schädigenden Weise wiederherstellen.“
  * § 24 Abs 2: „Kommt der Wasserberechtigte dieser Verpflichtung nicht nach, so kann die Bezirksverwaltungsbehörde – in dringenden Fällen die Ortspolizeibehörde – die entsprechende Abflußregelung auf Kosten und Gefahr der Säumigen bewerkstelligen.“
* **§ 25 WRG:**
  * § 25: „Wenn wegen eingetretenen Wassermangels bereits bestehende Wasserbenutzungsrechte nicht vollständig befriedigt werden können, hat in Ermangelung von Übereinkommen die Wasserrechtsbehörde das vorhandene Wasser unter Wahrung des nach § 13 den Gemeinden, Ortschaften und einzelnen Ansiedlungen zustehenden Anspruches nach Rücksichten der Billigkeit, namentlich durch Festsetzung gewisser Gebrauchszeiten oder durch andere, den Gebrauch entsprechend regelnde Bedingungen, durch Bescheid in der Art zu verteilen, daß jeder Anspruch aus einem bestehenden Wasserbenutzungsrechte bei wirtschaftlicher Wasserbenutzung und allfälliger Verwendung einfacher, behelfsmäßiger Einrichtungen soweit als möglich befriedigt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz, `WRG §21a` (3 Treffer), `WRG §22` (13, zehn gelesen), `WRG §24` (1), `WRG §21b`, `§23`, `§23a`, `§25` (je 0). VwGH: `WRG 1959 §21a` und `§22`, je die ersten zehn Treffer geholt; `§23a` (6 Treffer).

* **§ 22 Abs 1, OGH RS0013528** (`ECLI:AT:OGH0002:1993:RS0013528`): »Die dingliche Gebundenheit des Wasserbenutzungsrechtes (§ 22 Abs 1 zweiter Halbsatz) tritt nur ein, wenn im Bewilligungsbescheid die Betriebsanlage oder die Liegenschaft, mit der das verliehene Wasserbenutzungsrecht verbunden sein soll, genau bezeichnet wird. Weder § 298 ABGB, noch § 22 WRG gebieten zwingend die Verbindung von Wasserbenutzungsrecht und Liegenschaft bei ortsfesten Wasserbenutzungsanlagen. Wird diese Verbindung im Bescheid über die Verleihung des Wasserbenutzungsrechtes nicht hergestellt, zB deshalb, weil der Bewilligungswerber als bloßer Servitutsberechtigter mit dem Grundeigentümer nicht ident, eine solche Verbindung daher gar nicht zulässig ist, so stellt die Wasserbenutzungsberechtigung ein persönliches Recht und demnach - weil nicht mit dem Besitz der Liegenschaft iSd § 298 ABGB verbunden - eine bewegliche Sache dar (Bedeutung für Dauer der Gewährleistungsfrist).« Die ortsfeste Anlage allein macht das Recht nicht dinglich: Die Verbindung muss im Bescheid stehen (`wasserberechtigt`).
* **§ 21a Abs 1, VwGH Ra 2022/07/0164** (22. 4. 2024, `ECLI:AT:VWGH:2024:RA2022070164.L01`): »Schon aus dem Wortlaut des § 21a Abs. 1 WRG 1959 ergibt sich, dass keine Abwägung verschiedener öffentlicher Interessen zu erfolgen hat, sondern dass der nicht hinreichende Schutz bereits eines öffentlichen Interesses im Sinne des § 105 WRG 1959 ein Vorgehen nach § 21a Abs. 1 WRG 1959 bewirken kann.« Deshalb genügt ein Interesse (Eingabe `nichtHinreichendGeschuetzt`).
* **§ 21a Abs 3, VwGH Ra 2024/07/0203** (12. 11. 2024, `ECLI:AT:VWGH:2024:RA2024070203.L05`): »Bei der Prüfung der Verhältnismäßigkeit nach § 21a Abs. 3 WRG 1959 kommt es nicht auf die subjektive wirtschaftliche Leistungsfähigkeit des zu Verpflichtenden, sondern auf eine objektive Wirtschaftlichkeit, also auf ein angemessenes Verhältnis zwischen einzusetzenden Mitteln und zu erreichendem Erfolg an« Zum Maßstab der Eingabe `aufwandAusserVerhaeltnis`.
* **§ 22 Abs 1, VwGH Ro 2025/07/0002** (22. 4. 2026, `ECLI:AT:VWGH:2026:RO2025070002.J11`): »Ein persönliches Wasserbenutzungsrecht nach § 22 Abs. 1 erster Halbsatz WRG 1959 ist nicht mit einer Liegenschaft bzw. (sonderrechtsfähigen) Anlage, sondern mit der Person verbunden, der es verliehen wurde. Eine rechtsgeschäftliche Übertragung eines solchen Rechts kommt nicht in Betracht« Das Modell gibt dafür ‚Person‘ aus (`wasserberechtigt`).

## Annahmen

* Verlängerungsantrag (§ 21a Abs 2): Die Frist, die die Behörde setzt, ist ein Tag. Ob der Antrag „rechtzeitig“ ist und ob eine Verschiebung des Fristendes (§ 33 AVG) gilt, entscheidet `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung` (am verschobenen Tag `offen`).
* § 23a: Ob eine Anlage ein Flusskraftwerk ist, ist Eingabe. Höhe in Zentimetern über der Gründungssohle, Wassermenge in Kubikmetern; „übersteigt“ und „mehr als“ sind streng.

## Befunde

* **Befund in Alltagssprache (`unverhaeltnismaessige_nicht_vorzuschreiben`):** Die Behörde kann nach der Bewilligung strengere Auflagen verlangen, aber keine unverhältnismäßigen und keine, die über einen genehmigten Sanierungsplan hinausgehen.
* **Befund in Alltagssprache (`wrg_verantwortlicher_beispiele`):** Auch eine betriebsfremde Person darf die Talsperre nur betreuen, wenn sie in angemessener Zeit erreichbar ist.
* **Verhältnismäßigkeit geht vor (`unverhaeltnismaessige_nicht_vorzuschreiben`):** Auch bei nicht hinreichend geschützten öffentlichen Interessen darf die Behörde keine unverhältnismäßigen Maßnahmen vorschreiben und nicht über einen genehmigten Sanierungsplan hinausgehen. Vor einem Verfahren nach § 21a hat sie auf die Möglichkeit eines Antrags nach § 52 Abs 1 hinzuweisen (§ 52 Abs 2 Satz 2); das ist eine Hinweispflicht, kein Ausschlussgrund.
* **Grenzen der Talsperre (`talsperre_grenzen`):** 15 m allein oder genau 500 000 m³ verlangen noch keinen Talsperrenverantwortlichen, darüber schon; Flusskraftwerke sind ausgenommen.
* **Ortsfeste Anlage (`ortsfest_ohne_verbindung_persoenlich`):** Ohne Verbindung mit Anlage oder Liegenschaft im Bescheid bleibt das Recht auch bei einer ortsfesten Anlage bei der Person.

## Nicht modelliert

* Der Inhalt der Projektsunterlagen (§ 103), die Verordnung über die Form der Staumaße, die Berichte des Talsperrenverantwortlichen und die Verordnung über seine Aufgaben.
* § 52 Abs 2 Satz 2, den § 21a Abs 1 vorbehält: eine Hinweispflicht vor Einleitung des Verfahrens (auf die Möglichkeit eines Antrags nach § 52 Abs 1); § 52 wird in einem späteren Paket gerechnet, für die Antwort nach § 21a hat der Hinweis keine Folge.
* @nicht-modelliert p21a/abs1/satz2: Befugnis zum Einschränken oder Untersagen; welches Mittel, ist Ermessen der Behörde im Rahmen des Abs 3 (Eingaben `nichtGelindestesMittel`)
* @nicht-modelliert p21a/abs2/satz1: Ermessen bei der Bestimmung der angemessenen Frist
* @nicht-modelliert p21a/abs3/litc/satz1: Befugnis, Eingriffe nacheinander vorzuschreiben; ohne prüfbare Voraussetzung
* @nicht-modelliert p21a/abs3/satz2: Einleitungssatz zu den Grundsätzen lit a bis c
* @nicht-modelliert p21a/abs3/litc/satz2: Vermerk über die aufgehobene lit d
* @nicht-modelliert p22/abs1/satz2: Grundbuchsfrage ohne Rechtsfolge im Modell
* @nicht-modelliert p22/abs2/satz2: Vermerk über den aufgehobenen Abs 3
* @nicht-modelliert p23/abs1/satz3: Ausführungsanforderung an das Staumaß
* @nicht-modelliert p23/abs1/satz4: Vermessungsanforderung
* @nicht-modelliert p23/abs2: Verordnungsermächtigung
* @nicht-modelliert p23a/abs3/satz1: Überwachungsaufgabe ohne Rechtsfolge im Modell
* @nicht-modelliert p23a/abs3/satz3: Berichtspflicht
* @nicht-modelliert p23a/abs3/satz4: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21a, 21b, 22, 23, 23a, 24, 25 WRG: nachträgliche Auflagen und Verhältnismäßigkeit, Wasserberechtigte, Staumaße, Talsperrenverantwortliche, Wassermangel; OGH RS0013528 | `unverhaeltnismaessige_nicht_vorzuschreiben`, `talsperre_grenzen`, `ortsfest_ohne_verbindung_persoenlich`

namespace AustrianLawLean.WRG.Abaenderung21a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Antwort zu nachträglichen Maßnahmen nach § 21a. -/
inductive Massnahme where
  /-- Die Behörde hat die erforderlichen Auflagen vorzuschreiben. -/
  | vorzuschreiben
  /-- Die Behörde darf sie nicht vorschreiben (Abs 3 oder Abs 4). -/
  | unzulaessig
  /-- § 21a Abs 1 verlangt nichts: Die Interessen sind hinreichend geschützt. -/
  | keinAnlassNachAbs1
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21a Abs 1, 3 und 4 WRG: Sind nach Erteilung der Bewilligung die öffentlichen Interessen trotz Einhaltung der Auflagen nicht hinreichend geschützt, sind Maßnahmen vorzuschreiben; unverhältnismäßige
    (Aufwand außer Verhältnis oder nicht das gelindeste Mittel bei Eingriffen in Rechte) und über einen genehmigten Sanierungsplan oder ein Sanierungsprogramm hinausgehende nicht.
    `aufwandAusserVerhaeltnis`, `nichtGelindestesMittel`, `ueberSanierungsplanHinaus` beziehen sich auf die erwogene Maßnahme.
    @key p21a/abs1/satz1
    @key p21a/abs3/satz1
    @key p21a/abs3/lita
    @key p21a/abs3/litb
    Der Vorbehalt des § 52 Abs 2 Satz 2 ist eine Hinweispflicht und ändert die Antwort nicht.
    @key p21a/abs4 -/
def nachtraeglicheMassnahme (nichtHinreichendGeschuetzt aufwandAusserVerhaeltnis nichtGelindestesMittel ueberSanierungsplanHinaus : Wertung) :
    Massnahme :=
  match nichtHinreichendGeschuetzt with
  | .nein => .keinAnlassNachAbs1
  | .offen => .offen
  | .ja =>
      match (aufwandAusserVerhaeltnis.oder nichtGelindestesMittel).oder ueberSanierungsplanHinaus with
      | .ja => .unzulaessig
      | .nein => .vorzuschreiben
      | .offen => .offen

/-- Was für den Verlängerungsantrag gilt. -/
structure Verlaengerung where
  /-- Ist die Frist zu verlängern (Abs 2 Satz 2)? -/
  zuVerlaengern : Wertung
  /-- Hemmt der Antrag den Ablauf der Frist (Satz 3)? -/
  hemmtAblauf : Wertung
  deriving DecidableEq, Repr

/-- § 21a Abs 2 Satz 2 und 3 WRG: Verlängern ist zu tun, wenn nachgewiesen ist, dass die Einhaltung ohne Verschulden unmöglich ist (Satz 2 fragt nicht nach der Rechtzeitigkeit). Hemmen kann nur der rechtzeitige Antrag.
    `fristende` ist der von der Behörde bestimmte letzte Tag, `eingang` der Tag des Antrags.
    @key p21a/abs2/satz2
    @key p21a/abs2/satz3 -/
def verlaengerungsantrag (unmoeglichOhneVerschuldenNachgewiesen : Wertung) (fristende eingang : Datum) : Verlaengerung :=
  ⟨unmoeglichOhneVerschuldenNachgewiesen, Fristende.rechtzeitigMitOderOhneVerschiebung fristende eingang⟩

/-- § 21a Abs 2 Satz 4 WRG: Bei fruchtlosem Ablauf gilt § 27 Abs 4 sinngemäß. `true`: Die Folge des § 27 Abs 4 ist zu prüfen (Entziehung nach wiederholter Mahnung).
    @key p21a/abs2/satz4 -/
def fruchtlosFuehrtZuParagraph27 (fristAbgelaufen massnahmenDurchgefuehrt : Bool) : Bool := fristAbgelaufen && !massnahmenDurchgefuehrt

/-- § 21a Abs 5 WRG: Die Abs 1 bis 4 gelten sinngemäß für sonstige Anlagen und Bewilligungen nach dem WRG; sie gelten also nicht für Anlagen außerhalb des Gesetzes.
    @key p21a/abs5 -/
def abs1Bis4Anwendbar (wasserbenutzung sonstigeBewilligungNachWrg : Bool) : Bool := wasserbenutzung || sonstigeBewilligungNachWrg

/-- § 21b WRG: Auflagen sind auf Antrag aufzuheben oder abzuändern, wenn und soweit die Voraussetzungen nicht mehr vorliegen. -/
inductive Auflagenaenderung where
  | aufzuhebenOderAbzuaendern
  | bleibt
  | offen
  deriving DecidableEq, Repr

/-- § 21b WRG.
    @key p21b/t1 -/
def auflage (antrag : Bool) (voraussetzungenNichtMehr : Wertung) : Auflagenaenderung :=
  if !antrag then .bleibt
  else match voraussetzungenNichtMehr with
  | .ja => .aufzuhebenOderAbzuaendern
  | .nein => .bleibt
  | .offen => .offen

/-- Wer wasserberechtigt ist (§ 22 Abs 1). -/
inductive Berechtigt where
  /-- Die Bewilligung ist auf die Person beschränkt. -/
  | person
  /-- Der jeweilige Eigentümer der Anlage oder Liegenschaft, mit der das Recht verbunden ist. -/
  | jeweiligerEigentuemer
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 1 WRG: Bei nicht ortsfesten Anlagen auf die Person beschränkt; sonst der jeweilige Eigentümer, wenn das Recht mit Anlage oder Liegenschaft verbunden ist (OGH RS0013528: Ohne Verbindung im Bescheid persönlich).
    @key p22/abs1/satz1 -/
def wasserberechtigt (ortsfest imBescheidVerbunden : Bool) : Berechtigt :=
  if ortsfest && imBescheidVerbunden then .jeweiligerEigentuemer else .person

/-- § 22 Abs 2 Satz 1 WRG: Muss der neue Wasserberechtigte die Übertragung anzeigen? Bei Übertragung einer Anlage oder Liegenschaft, mit der Rechte verbunden sind.
    @key p22/abs2/satz1 -/
def uebertragungAnzuzeigen (uebertragen rechtVerbunden : Bool) : Bool := uebertragen && rechtVerbunden

/-- Die Staumaße, die zu bezeichnen sind (§ 23 Abs 1 Satz 1). -/
structure Staumass where
  hoechsterZulaessig : Bool
  niedersterZulaessig : Bool
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Satz 1 WRG: Bei Triebwerken und Stauanlagen der höchste, wenn der geregelte Abfluss es verlangt auch der niederste Stand. `none`: keine solche Anlage.
    @key p23/abs1/satz1 -/
def staumass (triebwerkOderStauanlage abflussVerlangtNiederstes : Bool) : Option Staumass :=
  if triebwerkOderStauanlage then some ⟨true, abflussVerlangtNiederstes⟩ else none

/-- Wann die Bezeichnung mit Staumaßen zu bewerkstelligen ist (§ 23 Abs 1 Satz 2). -/
inductive Bezeichnung where
  /-- Bei einem neuen Triebwerk oder einer neuen Stauanlage gleich bei der Errichtung. -/
  | beiErrichtung
  /-- Bei einem bestehenden Werk, bei dem sie fehlt, nachträglich. -/
  | nachtraeglich
  /-- Bei einem bestehenden Werk, das bezeichnet ist: nichts mehr zu bewerkstelligen. -/
  | schonBezeichnet
  /-- Keine Anlage nach Satz 1. -/
  | keineAnlage
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Satz 2 WRG: `neu`: die Anlage wird neu errichtet; `massFehlt`: beim bestehenden Werk fehlt die Bezeichnung.
    @key p23/abs1/satz2 -/
def bezeichnungZeitpunkt (triebwerkOderStauanlage neu massFehlt : Bool) : Bezeichnung :=
  if !triebwerkOderStauanlage then .keineAnlage
  else if neu then .beiErrichtung else if massFehlt then .nachtraeglich else .schonBezeichnet

/-- § 23a Abs 1 Satz 1 WRG: Ist ein Talsperrenverantwortlicher zu bestellen? Talsperren und Speicher (Flusskraftwerke ausgenommen), deren Höhe über Gründungssohle 15 m übersteigt oder durch die
    mehr als 500 000 m³ zusätzlich zurückgehalten werden. `hoeheCm` in Zentimetern, `zusatzM3` in Kubikmetern.
    @key p23a/abs1/satz1 -/
def talsperrenverantwortlicherNoetig (talsperreOderSpeicher flusskraftwerk : Bool) (hoeheCm zusatzM3 : Nat) : Bool :=
  talsperreOderSpeicher && !flusskraftwerk && (decide (1500 < hoeheCm) || decide (500000 < zusatzM3))

/-- § 23a Abs 1 Satz 2 und Abs 2 WRG: Darf die Person die Funktion ausüben? Befugnis und Erreichbarkeit in angemessener Frist braucht jede. Aus dem Unternehmen kommt der Führungsstab dazu. Außerhalb
    nur mit Bescheid und als fachlich qualifizierter, verlässlicher und mit der Anlage vertrauter Befugter der Bereiche Bauwesen oder Kulturtechnik und Wasserwirtschaft mit allen Befugnissen; Abs 2
    befreit nur von der Zugehörigkeit zum Unternehmen.
    @key p23a/abs1/satz2
    @key p23a/abs2/satz1
    @key p23a/abs2/satz2 -/
def verantwortlicherZulaessig (imUnternehmen fuehrungsstab befugnis erreichbar bescheidGestattet befugterFachbereich qualifiziertVerlaesslichVertraut : Bool) : Bool :=
  if imUnternehmen then fuehrungsstab && befugnis && erreichbar && qualifiziertVerlaesslichVertraut
  else bescheidGestattet && befugterFachbereich && qualifiziertVerlaesslichVertraut && befugnis && erreichbar

/-- § 23a Abs 3 Satz 2 WRG: Was der Talsperrenverantwortliche bei festgestellten Mängeln und besonderen Vorkommnissen zu tun hat. -/
inductive Pflicht where
  | mangelAbstellen
  | berechtigtenInformieren
  | behoerdenMitteilen
  deriving DecidableEq, Repr

/-- § 23a Abs 3 Satz 2 WRG.
    @key p23a/abs3/satz2 -/
def pflichten (mangel besonderesVorkommnis : Bool) : List Pflicht :=
  (if mangel then [.mangelAbstellen, .berechtigtenInformieren] else []) ++ (if besonderesVorkommnis then [.behoerdenMitteilen] else [])

/-- Was der Wasserberechtigte beim Stauen zu tun hat (§ 24 Abs 1). -/
inductive Stauhandlung where
  /-- Abfluss fördern, bis die normale Stauhöhe erreicht ist. -/
  | abfluss
  /-- Den niedersten Wasserstand möglichst schonend wiederherstellen. -/
  | wiederherstellen
  | nichts
  deriving DecidableEq, Repr

/-- § 24 Abs 1 WRG: `wasserstand`, `hoechstes`, `niederstes` in derselben Einheit. Über dem Höchstmaß: Abfluss fördern; unter dem Niedrigstmaß: wiederherstellen; dazwischen nichts.
    @key p24/abs1/satz1
    @key p24/abs1/satz2 -/
def stauhandlung (wasserstand hoechstes niederstes : Nat) : Stauhandlung :=
  if hoechstes < wasserstand then .abfluss else if wasserstand < niederstes then .wiederherstellen else .nichts

/-- Wer bei Säumnis die Abflussregelung besorgen darf (§ 24 Abs 2). -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | ortspolizeibehoerde
  deriving DecidableEq, Repr

/-- § 24 Abs 2 WRG: Bei Säumnis die Bezirksverwaltungsbehörde, in dringenden Fällen auch die Ortspolizeibehörde, auf Kosten und Gefahr der Säumigen. Leer: keine Säumnis.
    @key p24/abs2 -/
def saeumnisZustaendig (saeumig dringend : Bool) : List Behoerde :=
  if !saeumig then [] else if dringend then [.bezirksverwaltungsbehoerde, .ortspolizeibehoerde] else [.bezirksverwaltungsbehoerde]

/-- § 25 WRG: Hat die Behörde das Wasser zu verteilen? Nur bei Wassermangel, wenn bestehende Rechte nicht vollständig befriedigt werden können und kein Übereinkommen vorliegt; der Anspruch der Gemeinden nach § 13
    bleibt gewahrt.
    @key p25/t1 -/
def verteilungNoetig (wassermangel nichtVollstaendigBefriedigbar uebereinkommen : Bool) : Bool := wassermangel && nichtVollstaendigBefriedigbar && !uebereinkommen

/-- Unverhältnismäßige oder über den Sanierungsplan hinausgehende Maßnahmen sind nicht vorzuschreiben. -/
theorem unverhaeltnismaessige_nicht_vorzuschreiben :
    nachtraeglicheMassnahme .ja .nein .nein .nein = .vorzuschreiben ∧ nachtraeglicheMassnahme .ja .ja .nein .nein = .unzulaessig ∧
    nachtraeglicheMassnahme .ja .nein .ja .nein = .unzulaessig ∧ nachtraeglicheMassnahme .ja .nein .nein .ja = .unzulaessig ∧
    nachtraeglicheMassnahme .nein .nein .nein .nein = .keinAnlassNachAbs1 ∧ nachtraeglicheMassnahme .nein .ja .ja .ja = .keinAnlassNachAbs1 ∧
    nachtraeglicheMassnahme .offen .nein .nein .nein = .offen ∧ nachtraeglicheMassnahme .ja .offen .nein .nein = .offen ∧
    nachtraeglicheMassnahme .ja .nein .offen .ja = .unzulaessig ∧ nachtraeglicheMassnahme .ja .nein .nein .offen = .offen := by
  decide

/-- Verlängerung braucht den Nachweis; hemmen kann nur der rechtzeitige Antrag. Beispiel: Fristende Freitag 10. Jänner 2025: Antrag am selben Tag hemmt, am 14. Jänner nicht; bei Fristende Samstag 11. Jänner
    ist ein Antrag am Montag 13. Jänner `offen` (Wochenende). -/
theorem wrg_verlaengerung_beispiele :
    verlaengerungsantrag .ja ⟨2025, 1, 10⟩ ⟨2025, 1, 10⟩ = ⟨.ja, .ja⟩ ∧ verlaengerungsantrag .nein ⟨2025, 1, 10⟩ ⟨2025, 1, 14⟩ = ⟨.nein, .nein⟩ ∧
    verlaengerungsantrag .offen ⟨2025, 1, 11⟩ ⟨2025, 1, 13⟩ = ⟨.offen, .offen⟩ := by
  decide +kernel

/-- § 27 Abs 4 wird erst nach fruchtlosem Ablauf geprüft; die Abs 1 bis 4 gelten auch für sonstige Bewilligungen nach dem WRG. -/
theorem fruchtlos_und_anwendbarkeit :
    fruchtlosFuehrtZuParagraph27 true false = true ∧ fruchtlosFuehrtZuParagraph27 true true = false ∧ fruchtlosFuehrtZuParagraph27 false false = false ∧
    abs1Bis4Anwendbar false true = true ∧ abs1Bis4Anwendbar false false = false := by
  decide

/-- Aufhebung nur auf Antrag und nur soweit die Voraussetzungen weggefallen sind. -/
theorem auflagen_beispiele :
    auflage true .ja = .aufzuhebenOderAbzuaendern ∧ auflage false .ja = .bleibt ∧ auflage true .nein = .bleibt ∧ auflage true .offen = .offen := by
  decide

/-- Ortsfest allein genügt nicht; nicht ortsfest ist immer persönlich. -/
theorem ortsfest_ohne_verbindung_persoenlich :
    wasserberechtigt true false = .person ∧ wasserberechtigt false true = .person ∧ wasserberechtigt true true = .jeweiligerEigentuemer ∧
    uebertragungAnzuzeigen true true = true ∧ uebertragungAnzuzeigen true false = false ∧ uebertragungAnzuzeigen false true = false := by
  decide

/-- Höchstes Maß immer, niederstes nur wenn nötig. -/
theorem staumass_beispiele :
    staumass true false = some ⟨true, false⟩ ∧ staumass true true = some ⟨true, true⟩ ∧ staumass false true = none := by
  decide

/-- Neu: gleich bei der Errichtung; bestehend ohne Maß: nachträglich; bestehend mit Maß: nichts; ohne Anlage nichts zu bezeichnen. -/
theorem staumass_zeitpunkt :
    bezeichnungZeitpunkt true true false = .beiErrichtung ∧ bezeichnungZeitpunkt true true true = .beiErrichtung ∧
    bezeichnungZeitpunkt true false true = .nachtraeglich ∧ bezeichnungZeitpunkt true false false = .schonBezeichnet ∧
    bezeichnungZeitpunkt false true true = .keineAnlage := by
  decide

/-- Genau 15 m und genau 500 000 m³ verlangen nichts, je ein Zentimeter oder Kubikmeter mehr schon; Flusskraftwerke sind ausgenommen. -/
theorem talsperre_grenzen :
    talsperrenverantwortlicherNoetig true false 1500 500000 = false ∧ talsperrenverantwortlicherNoetig true false 1501 0 = true ∧
    talsperrenverantwortlicherNoetig true false 0 500001 = true ∧ talsperrenverantwortlicherNoetig true true 2000 600000 = false ∧
    talsperrenverantwortlicherNoetig false false 2000 600000 = false := by
  decide

/-- Aus dem Unternehmen nur mit Führungsstab; außerhalb nur mit Bescheid; ohne Erreichbarkeit nie. -/
theorem wrg_verantwortlicher_beispiele :
    verantwortlicherZulaessig true true true true false false true = true ∧ verantwortlicherZulaessig true false true true false false true = false ∧
    verantwortlicherZulaessig false false true true true true true = true ∧ verantwortlicherZulaessig false false true true false true true = false ∧
    verantwortlicherZulaessig false false true false true true true = false ∧ verantwortlicherZulaessig true true true false false false true = false ∧
    pflichten true false = [.mangelAbstellen, .berechtigtenInformieren] ∧ pflichten false true = [.behoerdenMitteilen] := by
  decide

/-- Über dem Höchstmaß abfließen lassen, unter dem Niedrigstmaß auffüllen, an den Grenzen nichts; die Säumnisbehörde. -/
theorem stauen_beispiele :
    stauhandlung 101 100 50 = .abfluss ∧ stauhandlung 100 100 50 = .nichts ∧ stauhandlung 50 100 50 = .nichts ∧ stauhandlung 49 100 50 = .wiederherstellen ∧
    saeumnisZustaendig false true = [] ∧ saeumnisZustaendig true true = [.bezirksverwaltungsbehoerde, .ortspolizeibehoerde] ∧
    saeumnisZustaendig true false = [.bezirksverwaltungsbehoerde] := by
  decide

/-- Verteilung nur bei Mangel, Unterdeckung und ohne Übereinkommen. -/
theorem wrg_verteilung_beispiele :
    verteilungNoetig true true false = true ∧ verteilungNoetig true true true = false ∧ verteilungNoetig false true false = false ∧
    verteilungNoetig true false false = false := by
  decide

end AustrianLawLean.WRG.Abaenderung21a
