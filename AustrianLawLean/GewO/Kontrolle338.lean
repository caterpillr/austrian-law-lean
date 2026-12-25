import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Was die Behörde im Betrieb kontrollieren darf (§§ 337 und 338 GewO 1994)

Die Gewerbebehörde darf unter Bedingungen in Betriebe kommen, sich Unterlagen ansehen und Proben mitnehmen; der Betriebsinhaber muss dabei mitwirken. § 337 sagt vorweg, welche Aufgaben Gemeinden und Wirtschaftskammern
für sich selbst und welche sie im Auftrag des Staates erledigen (‚eigener‘ und ‚übertragener Wirkungsbereich‘). Eine ‚Probe‘ ist ein mitgenommenes Stück Ware; die ‚Gegenprobe‘ ist ein Vergleichsstück, das beim Betrieb bleibt.
Der ‚Einstandspreis‘ ist, was die Ware den Betrieb gekostet hat.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 337 (`NOR40212632`) seit 28. Jänner 2019, § 338 (`NOR40248267`) seit 28. April 2023.
Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 337 GewO 1994:**
  * § 337 Abs 1: „Die in diesem Bundesgesetz (in den §§ 53, 76a Abs. 9, 113 Abs. 3 bis 5, 123 Abs. 4, 125 Abs. 2, 286, 289 bis 293 und 355) festgelegten Aufgaben der Gemeinde sind mit Ausnahme der Durchführung des Verwaltungsstrafverfahrens solche des eigenen Wirkungsbereiches.“
  * § 337 Abs 2 Satz 1: „Die in diesem Bundesgesetz in den §§ 24 Abs. 1, 119 Abs. 5, 136a Abs. 6a, 136c, 137b Abs. 3a, 350, 351, 352, 352a Abs. 2 und 352b festgelegten Aufgaben von Wirtschaftskammern und Fachorganisationen sowie bei diesen eingerichteten Stellen sind solche des übertragenen Wirkungsbereiches der Organisationen der gewerblichen Wirtschaft.“
  * § 337 Abs 2 Satz 2: „Die jeweils genannten Selbstverwaltungskörper und Stellen sind bei der Besorgung dieser Aufgaben an die Weisungen des Bundesministers für Wissenschaft, Forschung und Wirtschaft gebunden.“
* **§ 338 GewO 1994:**
  * § 338 Abs 1 Satz 1: „Soweit dies zur Vollziehung der gewerberechtlichen Vorschriften erforderlich ist, sind die Organe der zur Vollziehung dieser Vorschriften zuständigen Behörden sowie die von diesen Behörden herangezogenen Sachverständigen berechtigt, Betriebe sowie deren Lagerräume während der Betriebszeiten zu betreten und zu besichtigen und Kontrollen des Lagerbestandes vorzunehmen und in alle Geschäftsunterlagen Einsicht zu nehmen und Beweismittel zu sichern.“
  * § 338 Abs 1 Satz 2: „Der Betriebsinhaber oder dessen Stellvertreter ist spätestens beim Betreten des Betriebes oder der Lagerräume zu verständigen.“
  * § 338 Abs 1 Satz 3: „Insoweit die Organe des öffentlichen Sicherheitsdienstes gemäß § 336 bei der Vollziehung dieses Bundesgesetzes mitzuwirken haben, haben ihnen die Gewerbetreibenden auf Verlangen alle für die Gewerbeausübung maßgebenden behördlichen Urkunden vorzuweisen und zur Einsichtnahme auszuhändigen.“
  * § 338 Abs 1 Satz 4: „Liegt gegen eine Person der Verdacht einer Verwaltungsübertretung gemäß § 366 Abs. 1 Z 1, 2, 3, 10 und § 367 Z 8 vor, so hat sich diese Person gegenüber den Organen des öffentlichen Sicherheitsdienstes auszuweisen.“
  * § 338 Abs 2: „Soweit dies zur Vollziehung der gewerberechtlichen Vorschriften erforderlich ist, hat der Betriebsinhaber oder dessen Stellvertreter den Organen der im Abs. 1 genannten Behörden sowie den von diesen Behörden herangezogenen Sachverständigen das Betreten und die Besichtigung des Betriebes und der Lagerräume zu ermöglichen sowie den Anordnungen dieser Organe zur Inbetriebnahme oder Außerbetriebsetzung und über die Betriebsweise von Maschinen und Einrichtungen und zur Vornahme betrieblicher Verrichtungen zu entsprechen; weiters hat er den im Abs. 1 genannten Behörden die notwendigen Auskünfte zu geben, notwendige Unterlagen vorzulegen und erforderlichenfalls Einblick in die Aufzeichnungen über den Lagerbestand sowie über die Warenein- und -ausgänge zu gewähren.“
  * § 338 Abs 3 Satz 1: „Soweit dies zur Vollziehung der gewerberechtlichen Vorschriften erforderlich ist, sind die Organe der zur Vollziehung dieser Vorschriften zuständigen Behörden sowie die von diesen Behörden herangezogenen Sachverständigen auch berechtigt, Proben im unbedingt erforderlichen Ausmaß zu entnehmen.“
  * § 338 Abs 3 Satz 2: „Dem Betriebsinhaber oder seinem Stellvertreter ist eine schriftliche Bestätigung über die Probenentnahme sowie auf Verlangen eine Gegenprobe auszufolgen.“
  * § 338 Abs 3 Satz 3: „Auf Verlangen des Betriebsinhabers hat der Bund für die entnommene Probe eine von der zuständigen Behörde zu bestimmende Entschädigung in der Höhe des Einstandspreises zu leisten, falls dieser mehr als 36 € beträgt.“
  * § 338 Abs 3 Satz 4: „Die Entschädigung entfällt, wenn auf Grund dieser Probe eine Maßnahme gemäß § 69 Abs. 4 oder § 360 getroffen worden ist oder eine bestimmte Person bestraft oder auf den Verfall der Probe erkannt worden ist.“
  * § 338 Abs 4: „Die Organe der im Abs. 1 genannten Behörden haben bei den Amtshandlungen gemäß Abs. 1 und 2 darauf Bedacht zu nehmen, daß jede nicht unbedingt erforderliche Störung oder Behinderung des Betriebes vermieden wird.“
  * § 338 Abs 5: „Die gemäß Abs. 2 letzter Halbsatz erhaltenen Angaben dürfen nur für die Vollziehung der gewerberechtlichen Vorschriften verwendet werden.“
  * § 338 Abs 7: „Die Organe der zur Vollziehung der gewerberechtlichen Vorschriften zuständigen Behörden sind berechtigt, die zuständigen Behörden zu verständigen, wenn sie im Rahmen ihrer Tätigkeit zu dem begründeten Verdacht gelangen, daß eine Übertretung arbeitsrechtlicher oder sozialversicherungsrechtlicher oder steuerrechtlicher Vorschriften vorliegt.“
  * § 338 Abs 8 Satz 2: „Die Behörde hat mit den anderen in Art. 22 B-VG genannten Organen bei der Vollziehung der gewerberechtlichen Bestimmungen zusammenzuarbeiten.“
  * § 338 Abs 9 Satz 1: „Betreffend die Maschinen-Sicherheitsverordnung 2010 – MSV 2010, BGBl. II Nr. 282/2008 in der jeweils geltenden Fassung, sowie die Verordnung des Bundesministers für Wirtschaft und Arbeit über Geräuschemissionen von zur Verwendung im Freien vorgesehenen Geräten und Maschinen, BGBl. II Nr. 249/2001 in der jeweils geltenden Fassung, ist das Bundesamt für Eich- und Vermessungswesen die gemäß Art. 10 Abs. 2 der Verordnung (EU) 2019/1020 zuständige Behörde und im Rahmen dessen auch für die Abwicklung von Schutzklauselverfahren zuständig.“
  * § 338 Abs 9 Satz 3: „Das Bundesamt für Eich- und Vermessungswesen hat zur Ausübung seiner Befugnis nach Art. 14 Abs. 4 lit. i der Verordnung (EU) 2019/1020 die zuständige Bezirksverwaltungsbehörde als andere Behörde im Sinne des Art. 14 Abs. 3 lit. b der Verordnung (EU) 2019/1020 zu verständigen, wenn es im Rahmen seiner Tätigkeit zu dem begründeten Verdacht gelangt, dass eine Verwaltungsübertretung begangen wurde.“
  * § 338 Abs 9 Satz 4: „§ 371c und § 33a VStG sind vom Bundesamt für Eich- und Vermessungswesen sinngemäß mit der Maßgabe anzuwenden, dass bei Erfüllung der schriftlichen Aufforderung innerhalb der gesetzten Frist von der Verständigung der Bezirksverwaltungsbehörde Abstand genommen werden kann und sofern eine Verständigung erfolgt diese einen Hinweis auf den Umstand der Erfüllung zu enthalten hat.“
  * § 338 Abs 9 Satz 5: „§ 371c Abs. 1 und § 33a VStG sind von der Bezirksverwaltungsbehörde nicht anzuwenden, wenn die Verständigung durch das Bundesamt für Eich- und Vermessungswesen erfolgt ist.“
  * § 338 Abs 9 Satz 6: „Das Bundesamt für Eich- und Vermessungswesen kann zur Anordnung von Maßnahmen nach Art. 14 Abs. 4 lit. k sublit. ii der Verordnung (EU) 2019/1020 die Telekom-Control-Kommission als andere Behörde im Sinne des Art. 14 Abs. 3 lit. b der Verordnung (EU) 2019/1020 beauftragen, soweit der Wirtschaftsakteur oder falls die Identität des Wirtschaftsakteurs oder sein Aufenthalt unbekannt ist und nicht mit vertretbaren Mitteln festgestellt werden kann, der Anbieter des Dienstes der Informationsgesellschaft einer Anordnung der Marktüberwachungsbehörde gemäß Art. 14 Abs. 4 lit. k sublit. i der Verordnung (EU) 2019/1020 nicht binnen einer angemessenen Frist Folge geleistet hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Nur für das Gewerberecht, auch zur Kontrolle, ob ohne Gewerbeberechtigung gearbeitet wird.** VwGH Ro 2017/04/0019 (ECLI:AT:VWGH:2017:RO2017040019.J01): § 338 trägt das Betreten nur, soweit es der Vollziehung der Gewerbevorschriften dient;
  dazu gehört bei Verdacht auch die Kontrolle, ob ein Gewerbe ohne die nötige Berechtigung ausgeübt wird.
* **Mitwirken ohne Vorankündigung.** VwGH Ra 2019/04/0124 (ECLI:AT:VWGH:2022:RA2019040124.L04) und 98/04/0101 (ECLI:AT:VWGH:1998:1998040101.X02, ältere Fassung): Die Pflichten des Abs 2 hängen nicht von einer vorherigen
  Verständigung oder Ladung ab.
* **Keine Fernsehteams.** VwGH 2008/04/0216 (ECLI:AT:VWGH:2013:2008040216.X03, ältere Fassung): Das Mitnehmen eines Filmteams eines privaten Senders deckt § 338 nicht.
* **Urkunden nur im Rahmen der Mitwirkung.** VwGH Ra 2024/04/0330 (ECLI:AT:VWGH:2025:RA2024040330.L03): Organe des Sicherheitsdienstes dürfen Urkunden nach Abs 1 nur verlangen, wenn sie nach § 336 mitwirken.

## Spannungen

Keine belegte.

## Befunde

* **Außerhalb der Betriebszeiten gibt dieses Recht der Behörde kein Betreten.** Ob sie aus einem anderen Grund kommen darf, sagt § 338 nicht (`betreten_und_mitwirken_nur_zur_betriebszeit`).
* **Droht unmittelbar Gefahr für Leben oder Gesundheit, handelt das Bundesamt bei Maschinen sofort und muss den Bescheid binnen zwei Wochen nachreichen** (`maschine_sofortmassnahme_bescheid_binnen_zwei_wochen`).

## Annahmen

* § 338 Abs 1 Satz 1 ist eine Eingriffsbefugnis und nennt nur die Betriebszeiten; außerhalb dieser Zeit trägt er kein Betreten. Ob eine andere Bestimmung es trägt, ist nicht geregelt.
* § 338 Abs 9 Satz 2 und 7: Die verwiesenen §§ 7 und 10 MING (Maschinen-Inverkehrbringungs- und Notifizierungsgesetz, RIS-Gesetzesnummer `20009219`, `NOR40248257` und `NOR40248258`) wurden gelesen. Gerechnet sind § 7 Abs 4 und 8; die Zusammenarbeit
  mit dem Zollamt und die Datenverarbeitung (§ 6 Abs 2 und 3), die Befugnisse aus Art 14 der Verordnung (EU) 2019/1020 (§ 7 Abs 2 und 3) und die Meldungen über RAPEX (§ 10) sind nicht gerechnet. § 13a MING regelt die Evaluierung, daraus ist nichts zu berechnen.
* Die Verfahrenskosten vor der Telekom-Control-Kommission sind nur mit dem gesetzlichen Grundbetrag angegeben; die jährliche Anpassung an den Verbraucherpreisindex ab 2023 ist nicht gerechnet.
* Ein Betreten anderer Räume als Betrieb und Lagerraum (etwa einer Wohnung) regelt Abs 1 nicht; ob ein Raum zum Betrieb gehört, entscheidet der Aufrufer.
* In Abs 1 Satz 4 ist die Aufzählung der Übertretungen als Liste gelesen (eine genügt), obwohl der Wortlaut mit „und“ verbindet.
* Ob Abs 5 die Weitergabe eines Verdachts nach Abs 7 begrenzt, entscheidet das Modul nicht.
* Die Aufgaben nach § 355 gehören zum eigenen Wirkungsbereich; das Verwaltungsstrafverfahren ist von Abs 1 ausdrücklich ausgenommen.

## Nicht modelliert

@nicht-modelliert 10007517/p338/abs6: Unberührtheitsklausel zum Arbeitsinspektionsgesetz, nichts zu berechnen.
@nicht-modelliert 10007517/p338/abs8/satz1: Zusammenarbeit von Ministerium und FMA, Organisationsprogramm ohne Tatbestand.
@nicht-modelliert 10007517/p338/abs8/satz3: Auftrag, Mechanismen gegen Geldwäsche vorzusehen, Organisationsprogramm ohne Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 337, 338 GewO 1994 | `betretenBefugt`, `mitwirkungspflicht`, `entschaedigung`, `bevSofortmassnahme`

namespace AustrianLawLean.GewO.Kontrolle338

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 337. -/
def fassung337 : Datum := ⟨2019, 1, 28⟩
/-- Beginn der gelesenen Fassung des § 338. -/
def fassung338 : Datum := ⟨2023, 4, 28⟩

/-! ## § 337: Wessen Aufgabe ist es? -/

/-- Die in § 337 Abs 1 genannten Aufgaben der Gemeinde, das Verwaltungsstrafverfahren und sonstige. -/
inductive Gemeindeaufgabe where
  | p53 | p76aAbs9 | p113Abs3bis5 | p123Abs4 | p125Abs2 | p286 | p289bis293 | p355
  /-- Die Durchführung des Verwaltungsstrafverfahrens. -/
  | verwaltungsstrafverfahren
  /-- Eine hier nicht genannte Aufgabe. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Aufgabe eine des eigenen Wirkungsbereiches der Gemeinde?
    @key 10007517/p337/abs1 -/
def eigenerWirkungsbereichGemeinde (tag : Datum) (a : Gemeindeaufgabe) : Option (Aussage Bool) :=
  seit fassung337 tag <|
    match a with
    | .andere => .nichtGeregelt
    | .verwaltungsstrafverfahren => .gilt false
    | _ => .gilt true

/-- Die in § 337 Abs 2 genannten Aufgaben der Wirtschaftskammern und ihrer Stellen. -/
inductive Kammeraufgabe where
  | p24Abs1 | p119Abs5 | p136aAbs6a | p136c | p137bAbs3a | p350 | p351 | p352 | p352aAbs2 | p352b
  /-- Eine hier nicht genannte Aufgabe. -/
  | andere
  deriving DecidableEq, Repr

/-- Was für eine genannte Kammeraufgabe gilt. -/
inductive Uebertragung where
  | uebertragenerWirkungsbereich | anWeisungenDesBundesministersGebunden
  deriving DecidableEq, Repr

/-- Gehört die Aufgabe zum übertragenen Wirkungsbereich der Organisationen der gewerblichen Wirtschaft, und ist die Stelle dabei an Weisungen gebunden? Satz 2 knüpft an die „jeweils genannten“ Aufgaben an.
    @key 10007517/p337/abs2/satz1
    @key 10007517/p337/abs2/satz2 -/
def uebertragenerWirkungsbereich (tag : Datum) (a : Kammeraufgabe) : Option (Aussage (List Uebertragung)) :=
  seit fassung337 tag <|
    match a with
    | .andere => .nichtGeregelt
    | _ => .gilt [.uebertragenerWirkungsbereich, .anWeisungenDesBundesministersGebunden]

/-! ## § 338 Abs 1: Betreten, Ansehen, Verständigen -/

/-- Wer etwas tun will. -/
inductive Amtstraeger where
  /-- Organ einer zur Vollziehung der Gewerbevorschriften zuständigen Behörde. -/
  | behoerdenorgan
  /-- Von der Behörde herangezogener Sachverständiger. -/
  | sachverstaendiger
  /-- Jemand anderer, etwa ein Fernsehteam. -/
  | anderer
  deriving DecidableEq, Repr

/-- Welcher Raum. -/
inductive Ort where
  | betrieb | lagerraum
  /-- Ein Raum, der weder Betrieb noch Lagerraum ist, etwa eine reine Wohnung. -/
  | anderer
  deriving DecidableEq, Repr

/-- Darf der Raum betreten und besichtigt, der Lagerbestand kontrolliert, in Unterlagen gesehen und Beweis gesichert werden?
    Voraussetzung: erforderlich für die Vollziehung der Gewerbevorschriften. Außerhalb der Betriebszeiten trägt der Satz kein Betreten; ob eine andere Bestimmung es trägt, ist nicht geregelt.
    @key 10007517/p338/abs1/satz1 -/
def betretenBefugt (tag : Datum) (wer : Amtstraeger) (ort : Ort) (erforderlich : Wertung) (waehrendBetriebszeiten : Bool) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match wer, ort with
    | .anderer, _ => .gilt .nein
    | _, .anderer => .nichtGeregelt
    | _, _ => if waehrendBetriebszeiten then .gilt erforderlich else .nichtGeregelt

/-- Zeitpunkt der Verständigung im Verhältnis zum Betreten. -/
inductive Verstaendigungszeit where
  | vorDemBetreten | beimBetreten | danach | unterblieben
  deriving DecidableEq, Repr

/-- Wurde der Betriebsinhaber oder sein Stellvertreter rechtzeitig verständigt (spätestens beim Betreten)? Die Pflichten des Abs 2 hängen davon nicht ab.
    @key 10007517/p338/abs1/satz2 -/
def verstaendigungGewahrt (tag : Datum) (anInhaberOderStellvertreter : Bool) (zeit : Verstaendigungszeit) : Option Bool :=
  seit fassung338 tag <| anInhaberOderStellvertreter && (zeit == .vorDemBetreten || zeit == .beimBetreten)

/-- Muss der Gewerbetreibende einem Polizeiorgan eine Urkunde vorweisen und aushändigen?
    @key 10007517/p338/abs1/satz3 -/
def urkundeVorzuweisen (tag : Datum) (mitwirkungNach336 verlangt massgebendeBehoerdlicheUrkunde : Bool) : Option (Aussage Bool) :=
  seit fassung338 tag <|
    if mitwirkungNach336 && verlangt then .gilt massgebendeBehoerdlicheUrkunde else .nichtGeregelt

/-- Der Verdacht gegen eine Person. -/
inductive Verdacht where
  | p366Abs1Z1 | p366Abs1Z2 | p366Abs1Z3 | p366Abs1Z10 | p367Z8 | andereUebertretung
  deriving DecidableEq, Repr

/-- Muss sich die Person gegenüber einem Organ des öffentlichen Sicherheitsdienstes ausweisen?
    @key 10007517/p338/abs1/satz4 -/
def ausweispflicht (tag : Datum) (v : Verdacht) (gegenueberSicherheitsorgan : Bool) : Option (Aussage Bool) :=
  seit fassung338 tag <|
    if v != .andereUebertretung && gegenueberSicherheitsorgan then .gilt true else .nichtGeregelt

/-! ## § 338 Abs 2: Mitwirken -/

/-- Die einzelnen Pflichten des Betriebsinhabers oder seines Stellvertreters. -/
inductive Pflicht where
  | betretenErmoeglichen
  /-- Anordnungen zu Inbetriebnahme, Außerbetriebsetzung, Betriebsweise und betrieblichen Verrichtungen befolgen. -/
  | anordnungenBefolgen
  | auskunftGeben
  | unterlagenVorlegen
  /-- Einblick in Lagerbestand und Warenein- und -ausgänge gewähren. -/
  | lageraufzeichnungen
  deriving DecidableEq, Repr

/-- Besteht die Pflicht gegenüber dieser Person? `erforderlich`: die Vollziehung der Gewerbevorschriften braucht es; `notwendig`: diese Auskunft, Unterlage oder dieser Einblick ist nötig (nur für die drei letzten
    Pflichten). Auskunft, Unterlagen und Lagereinblick schuldet man nur den Behörden. Das Betreten ermöglichen muss man in den Betriebszeiten, wie das Recht dazu (Abs 1) reicht; außerhalb ist es nicht geregelt.
    @key 10007517/p338/abs2 -/
def mitwirkungspflicht (tag : Datum) (p : Pflicht) (gegenueber : Amtstraeger) (erforderlich notwendig : Wertung) (waehrendBetriebszeiten : Bool) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match p, gegenueber with
    | _, .anderer => .nichtGeregelt
    | .betretenErmoeglichen, _ => if waehrendBetriebszeiten then .gilt erforderlich else .nichtGeregelt
    | .anordnungenBefolgen, _ => .gilt erforderlich
    | _, .behoerdenorgan => .gilt (erforderlich.und notwendig)
    | _, .sachverstaendiger => .nichtGeregelt

/-! ## § 338 Abs 3: Proben -/

/-- Darf eine Probe genommen werden? Sie muss erforderlich sein und darf nur im unbedingt erforderlichen Ausmaß genommen werden.
    @key 10007517/p338/abs3/satz1 -/
def probeZulaessig (tag : Datum) (wer : Amtstraeger) (erforderlich nurImUnbedingtenAusmass : Wertung) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match wer with
    | .anderer => .gilt .nein
    | _ => .gilt (erforderlich.und nurImUnbedingtenAusmass)

/-- Was nach einer Probenentnahme auszuhändigen ist. -/
inductive Ausfolgung where
  | schriftlicheBestaetigung | gegenprobe
  deriving DecidableEq, Repr

/-- Die schriftliche Bestätigung immer, die Gegenprobe nur auf Verlangen.
    @key 10007517/p338/abs3/satz2 -/
def auszufolgen (tag : Datum) (gegenprobeVerlangt : Bool) : Option (List Ausfolgung) :=
  seit fassung338 tag <| if gegenprobeVerlangt then [.schriftlicheBestaetigung, .gegenprobe] else [.schriftlicheBestaetigung]

/-- Was aus der Probe wurde. -/
inductive Probenausgang where
  | nichts | massnahmeNach69Abs4 | massnahmeNach360 | bestimmtePersonBestraft | verfallErkannt
  deriving DecidableEq, Repr

/-- Die Entschädigung in Cent, die der Bund leisten muss: der Einstandspreis, wenn er mehr als 36 € beträgt und der Inhaber sie verlangt, sonst nichts. Sie entfällt, wenn die Probe zu einer Maßnahme, Strafe oder zum
    Verfall geführt hat. Die Höhe bestimmt die Behörde.
    @key 10007517/p338/abs3/satz3
    @key 10007517/p338/abs3/satz4 -/
def entschaedigung (tag : Datum) (verlangt : Bool) (einstandspreisCent : Nat) (ausgang : Probenausgang) : Option Nat :=
  seit fassung338 tag <|
    if ausgang == .nichts && verlangt && decide (3600 < einstandspreisCent) then einstandspreisCent else 0

/-! ## § 338 Abs 4, 5, 7, 8 -/

/-- Muss die Behörde bei Amtshandlungen nach Abs 1 oder 2 diese Störung des Betriebes vermeiden? Ja, außer sie ist unbedingt erforderlich.
    @key 10007517/p338/abs4 -/
def stoerungZuVermeiden (tag : Datum) (amtshandlungNachAbs1oder2 : Bool) (unbedingtErforderlich : Wertung) : Option (Aussage Wertung) :=
  seit fassung338 tag <| if amtshandlungNachAbs1oder2 then .gilt unbedingtErforderlich.nicht else .nichtGeregelt

/-- Wofür Angaben verwendet werden. -/
inductive Verwendungszweck where
  | gewerberecht | anderer
  deriving DecidableEq, Repr

/-- Dürfen die nach Abs 2 erhaltenen Auskünfte, Unterlagen und Lagerangaben dafür verwendet werden? Nur für die Vollziehung der Gewerbevorschriften.
    @key 10007517/p338/abs5 -/
def verwendungZulaessig (tag : Datum) (herkunft : Pflicht) (zweck : Verwendungszweck) : Option (Aussage Bool) :=
  seit fassung338 tag <|
    match herkunft with
    | .auskunftGeben | .unterlagenVorlegen | .lageraufzeichnungen => .gilt (zweck == .gewerberecht)
    | _ => .nichtGeregelt

/-- Das Rechtsgebiet eines Verdachts. -/
inductive Rechtsgebiet where
  | arbeitsrecht | sozialversicherungsrecht | steuerrecht | anderes
  deriving DecidableEq, Repr

/-- Darf ein Behördenorgan die zuständige Stelle verständigen?
    @key 10007517/p338/abs7 -/
def verstaendigungAndererBehoerdenErlaubt (tag : Datum) (wer : Amtstraeger) (gebiet : Rechtsgebiet) (imRahmenDerTaetigkeit : Bool) (begruendeterVerdacht : Wertung) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match wer, gebiet with
    | .behoerdenorgan, .arbeitsrecht | .behoerdenorgan, .sozialversicherungsrecht | .behoerdenorgan, .steuerrecht =>
      .gilt ((Wertung.ofBool imRahmenDerTaetigkeit).und begruendeterVerdacht)
    | _, _ => .nichtGeregelt

/-- Muss die Behörde mit dem Gegenüber zusammenarbeiten?
    @key 10007517/p338/abs8/satz2 -/
def zusammenarbeitspflicht (tag : Datum) (organNachArt22BVG bezugZurGewerbevollziehung : Bool) : Option (Aussage Bool) :=
  seit fassung338 tag <| if organNachArt22BVG && bezugZurGewerbevollziehung then .gilt true else .nichtGeregelt

/-! ## § 338 Abs 9: Marktüberwachung bei Maschinen -/

/-- Die Verordnung, um die es geht. -/
inductive Marktverordnung where
  | maschinenSicherheit2010 | geraeuschemissionen2001 | andere
  deriving DecidableEq, Repr

/-- Ist das Bundesamt für Eich- und Vermessungswesen (BEV) zuständig, auch für Schutzklauselverfahren?
    @key 10007517/p338/abs9/satz1 -/
def bevZustaendig (tag : Datum) (v : Marktverordnung) : Option (Aussage Bool) :=
  seit fassung338 tag <|
    match v with
    | .andere => .nichtGeregelt
    | _ => .gilt true

/-- Was das BEV gegenüber der Bezirksverwaltungsbehörde tut. -/
inductive Verstaendigung where
  | pflicht
  /-- Die schriftliche Aufforderung wurde rechtzeitig erfüllt: Das BEV kann absehen; verständigt es, muss es auf die Erfüllung hinweisen. -/
  | kannUnterbleibenSonstMitHinweis
  | offen
  deriving DecidableEq, Repr

/-- Ohne Tätigkeit des BEV oder ohne Verdacht sagen die Sätze 3 und 4 nichts.
    @key 10007517/p338/abs9/satz3
    @key 10007517/p338/abs9/satz4 -/
def bevVerstaendigung (tag : Datum) (imRahmenDerTaetigkeit : Bool) (begruendeterVerdacht : Wertung) (aufforderungRechtzeitigErfuellt : Bool) : Option (Aussage Verstaendigung) :=
  seit fassung338 tag <|
    if !imRahmenDerTaetigkeit then .nichtGeregelt else
    match begruendeterVerdacht with
    | .nein => .nichtGeregelt
    | .offen => .gilt .offen
    | .ja => .gilt (if aufforderungRechtzeitigErfuellt then .kannUnterbleibenSonstMitHinweis else .pflicht)

/-- Wendet die Bezirksverwaltungsbehörde § 371c Abs 1 GewO und § 33a VStG (Beraten statt Strafen) an? Nach einer Verständigung durch das BEV nicht.
    @key 10007517/p338/abs9/satz5 -/
def bvbBeratungStattStrafe (tag : Datum) (verstaendigtDurchBev : Bool) : Option (Aussage Bool) :=
  seit fassung338 tag <| if verstaendigtDurchBev then .gilt false else .nichtGeregelt

/-- Wer die Anordnung der Marktüberwachung nicht befolgt hat. -/
inductive Adressat where
  | wirtschaftsakteur | diensteanbieter
  deriving DecidableEq, Repr

/-- Darf das BEV die Telekom-Control-Kommission beauftragen? Maßgeblich ist der Wirtschaftsakteur; ist er oder sein Aufenthalt unbekannt und nicht mit vertretbaren Mitteln feststellbar, der Diensteanbieter.
    @key 10007517/p338/abs9/satz6 -/
def tkkBeauftragbar (tag : Datum) (nichtBefolgtVon : Adressat) (akteurUnbekanntUndNichtFeststellbar : Bool) (befolgtInAngemessenerFrist : Wertung) : Option Wertung :=
  seit fassung338 tag <|
    let massgeblich : Adressat := if akteurUnbekanntUndNichtFeststellbar then .diensteanbieter else .wirtschaftsakteur
    (Wertung.ofBool (nichtBefolgtVon == massgeblich)).und befolgtInAngemessenerFrist.nicht

/-! ## § 338 Abs 9 Satz 2 und 7: sinngemäß nach dem MING -/

/-- Muss das Bundesamt die Maßnahmen ohne vorausgegangenes Verfahren an Ort und Stelle treffen (§ 7 Abs 4 MING)? Wenn es zur Abwendung einer drohenden unmittelbaren Gefahr für Leben oder Gesundheit geboten ist, nach vorheriger
    Verständigung des Wirtschaftsakteurs, der das Produkt in Gewahrsam hat. Sonst regelt der Absatz nichts.
    @key 10007517/p338/abs9/satz2 -/
def bevSofortmassnahme (tag : Datum) (unmittelbareGefahrAbzuwenden : Wertung) (wirtschaftsakteurVorherVerstaendigt : Bool) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match unmittelbareGefahrAbzuwenden with
    | .nein => .nichtGeregelt
    | w => .gilt (w.und (Wertung.ofBool wirtschaftsakteurVorherVerstaendigt))

/-- Gilt die Sofortmaßnahme als aufgehoben? Wenn nicht binnen zwei Wochen ein Bescheid erlassen wird (§ 7 Abs 4 MING). Fällt das Ende auf einen arbeitsfreien Tag, ist die Verschiebung offen (`Grundlagen.Fristende`).
    @key 10007517/p338/abs9/satz2 -/
def sofortmassnahmeGiltAlsAufgehoben (tag massnahmeAm : Datum) (bescheidAm : Option Datum) (heute : Datum) : Option Wertung :=
  seit fassung338 tag (rechtzeitigMitOderOhneVerschiebung (massnahmeAm.plusTage 14) (bescheidAm.getD heute)).nicht

/-- Muss dem Wirtschaftsakteur mit Bescheid der Ersatz der Überprüfungskosten vorgeschrieben werden (§ 7 Abs 8 MING)? Wenn sich bei der Überprüfung die Nichtkonformität herausstellt.
    @key 10007517/p338/abs9/satz7 -/
def ueberpruefungskostenVorzuschreiben (tag : Datum) (nichtkonformitaetHerausgestellt : Wertung) : Option (Aussage Wertung) :=
  seit fassung338 tag <|
    match nichtkonformitaetHerausgestellt with
    | .nein => .nichtGeregelt
    | w => .gilt w

/-- Wer die Verfahrenskosten vor der Telekom-Control-Kommission trägt. -/
inductive Kostentraeger where
  /-- Mit dem Grundbetrag in Cent, ab 2023 an den Verbraucherpreisindex angepasst. -/
  | wirtschaftsakteur (grundbetragCent : Nat)
  | bundeshaushalt
  deriving DecidableEq, Repr

/-- Die Kosten des Verfahrens vor der Kommission, wenn sie im Auftrag tätig wird (§ 7 Abs 8 MING): 2 000 Euro vom Wirtschaftsakteur; ist er oder sein Aufenthalt unbekannt und das Geld daher nicht einbringlich, zahlt der Bund.
    @key 10007517/p338/abs9/satz7 -/
def tkkVerfahrenskosten (tag : Datum) (kommissionImAuftragTaetig akteurUnbekannt : Bool) : Option (Aussage Kostentraeger) :=
  seit fassung338 tag <|
    if !kommissionImAuftragTaetig then .nichtGeregelt
    else .gilt (if akteurUnbekannt then .bundeshaushalt else .wirtschaftsakteur 200000)

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vor dem Beginn der gelesenen Fassung gibt das Modul keine Antwort. -/
theorem vor_fassungsbeginn :
    eigenerWirkungsbereichGemeinde ⟨2019, 1, 27⟩ .p53 = none ∧ uebertragenerWirkungsbereich ⟨2019, 1, 27⟩ .p350 = none ∧
    betretenBefugt ⟨2023, 4, 27⟩ .behoerdenorgan .betrieb .ja true = none ∧
    entschaedigung ⟨2023, 4, 27⟩ true 4000 .nichts = none := by decide

/-- **Satz (§ 337):** Genannte Gemeindeaufgaben sind eigene, das Strafverfahren ist ausgenommen, Ungenanntes bleibt ungeregelt; Kammeraufgaben der Liste sind übertragen und weisungsgebunden. -/
theorem wirkungsbereiche :
    eigenerWirkungsbereichGemeinde heute .p286 = some (.gilt true) ∧
    eigenerWirkungsbereichGemeinde heute .verwaltungsstrafverfahren = some (.gilt false) ∧
    eigenerWirkungsbereichGemeinde heute .andere = some .nichtGeregelt ∧
    uebertragenerWirkungsbereich heute .p351 = some (.gilt [.uebertragenerWirkungsbereich, .anWeisungenDesBundesministersGebunden]) ∧
    uebertragenerWirkungsbereich heute .andere = some .nichtGeregelt := by decide

/-- **Satz (Betreten):** Behördenorgan im Betrieb zur Betriebszeit, außerhalb der Zeit, ein Fernsehteam, eine Wohnung, eine offene Erforderlichkeit. -/
theorem betreten_faelle :
    betretenBefugt heute .behoerdenorgan .betrieb .ja true = some (.gilt .ja) ∧
    betretenBefugt heute .sachverstaendiger .lagerraum .ja true = some (.gilt .ja) ∧
    betretenBefugt heute .behoerdenorgan .betrieb .ja false = some .nichtGeregelt ∧
    betretenBefugt heute .anderer .betrieb .ja true = some (.gilt .nein) ∧
    betretenBefugt heute .behoerdenorgan .anderer .ja true = some .nichtGeregelt ∧
    betretenBefugt heute .behoerdenorgan .betrieb .offen true = some (.gilt .offen) := by decide

/-- **Satz (Verständigung, Urkunde, Ausweis):** Spätestens beim Betreten; Urkunden nur bei Mitwirkung nach § 336; Ausweis nur bei den genannten Übertretungen. -/
theorem verstaendigung_urkunde_ausweis :
    verstaendigungGewahrt heute true .beimBetreten = some true ∧ verstaendigungGewahrt heute true .danach = some false ∧
    verstaendigungGewahrt heute false .vorDemBetreten = some false ∧
    urkundeVorzuweisen heute true true true = some (.gilt true) ∧ urkundeVorzuweisen heute false true true = some .nichtGeregelt ∧
    ausweispflicht heute .p367Z8 true = some (.gilt true) ∧ ausweispflicht heute .andereUebertretung true = some .nichtGeregelt ∧
    ausweispflicht heute .p366Abs1Z1 false = some .nichtGeregelt := by decide

/-- **Satz (Mitwirkung):** Betreten ermöglicht man auch dem Sachverständigen, Auskunft schuldet man nur der Behörde. -/
theorem betriebsinhaber_mitwirkung_faelle :
    mitwirkungspflicht heute .betretenErmoeglichen .sachverstaendiger .ja .offen true = some (.gilt .ja) ∧
    mitwirkungspflicht heute .auskunftGeben .behoerdenorgan .ja .nein true = some (.gilt .nein) ∧
    mitwirkungspflicht heute .unterlagenVorlegen .sachverstaendiger .ja .ja true = some .nichtGeregelt ∧
    mitwirkungspflicht heute .anordnungenBefolgen .anderer .ja .ja true = some .nichtGeregelt := by decide

/-- **Satz (Betriebszeiten):** Außerhalb der Betriebszeiten sagt weder das Recht zu betreten noch die Pflicht, das Betreten zu ermöglichen, etwas. -/
theorem betreten_und_mitwirken_nur_zur_betriebszeit :
    betretenBefugt heute .behoerdenorgan .betrieb .ja false = some .nichtGeregelt ∧
    mitwirkungspflicht heute .betretenErmoeglichen .behoerdenorgan .ja .ja false = some .nichtGeregelt ∧
    mitwirkungspflicht heute .auskunftGeben .behoerdenorgan .ja .ja false = some (.gilt .ja) := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Maschinen, MING):** Sofortmaßnahme nur bei drohender Gefahr und nach Verständigung; ohne Bescheid binnen zwei Wochen aufgehoben; Kosten bei Nichtkonformität, bei der Telekom-Control-Kommission 2 000 Euro oder der Bund. -/
theorem maschine_sofortmassnahme_bescheid_binnen_zwei_wochen :
    bevSofortmassnahme heute .ja true = some (.gilt .ja) ∧ bevSofortmassnahme heute .ja false = some (.gilt .nein) ∧
    bevSofortmassnahme heute .offen true = some (.gilt .offen) ∧ bevSofortmassnahme heute .nein true = some .nichtGeregelt ∧
    sofortmassnahmeGiltAlsAufgehoben heute ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) heute = some .nein ∧
    sofortmassnahmeGiltAlsAufgehoben heute ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) heute = some .ja ∧
    sofortmassnahmeGiltAlsAufgehoben heute ⟨2026, 3, 2⟩ none ⟨2026, 3, 10⟩ = some .nein ∧
    sofortmassnahmeGiltAlsAufgehoben heute ⟨2026, 3, 2⟩ none ⟨2026, 3, 20⟩ = some .ja ∧
    ueberpruefungskostenVorzuschreiben heute .ja = some (.gilt .ja) ∧ ueberpruefungskostenVorzuschreiben heute .offen = some (.gilt .offen) ∧
    ueberpruefungskostenVorzuschreiben heute .nein = some .nichtGeregelt ∧
    tkkVerfahrenskosten heute true false = some (.gilt (.wirtschaftsakteur 200000)) ∧ tkkVerfahrenskosten heute true true = some (.gilt .bundeshaushalt) ∧
    tkkVerfahrenskosten heute false false = some .nichtGeregelt := by decide

/-- **Satz (Proben und Entschädigung):** 36 € genau geben nichts, ein Cent mehr den Einstandspreis; Strafe oder ein Verzicht auf das Verlangen lassen ihn entfallen. -/
theorem proben_und_entschaedigung :
    probeZulaessig heute .sachverstaendiger .ja .ja = some (.gilt .ja) ∧ probeZulaessig heute .anderer .ja .ja = some (.gilt .nein) ∧
    auszufolgen heute true = some [.schriftlicheBestaetigung, .gegenprobe] ∧ auszufolgen heute false = some [.schriftlicheBestaetigung] ∧
    entschaedigung heute true 3600 .nichts = some 0 ∧ entschaedigung heute true 3601 .nichts = some 3601 ∧
    entschaedigung heute false 9000 .nichts = some 0 ∧ entschaedigung heute true 9000 .bestimmtePersonBestraft = some 0 := by decide

/-- **Satz (Schonung, Verwendung, Verständigung, Zusammenarbeit):** Je ein Fall. -/
theorem abs4_bis_abs8 :
    stoerungZuVermeiden heute true .nein = some (.gilt .ja) ∧ stoerungZuVermeiden heute false .nein = some .nichtGeregelt ∧
    verwendungZulaessig heute .auskunftGeben .anderer = some (.gilt false) ∧ verwendungZulaessig heute .unterlagenVorlegen .gewerberecht = some (.gilt true) ∧
    verwendungZulaessig heute .betretenErmoeglichen .anderer = some .nichtGeregelt ∧
    verstaendigungAndererBehoerdenErlaubt heute .behoerdenorgan .steuerrecht true .ja = some (.gilt .ja) ∧
    verstaendigungAndererBehoerdenErlaubt heute .sachverstaendiger .steuerrecht true .ja = some .nichtGeregelt ∧
    zusammenarbeitspflicht heute true true = some (.gilt true) ∧ zusammenarbeitspflicht heute false true = some .nichtGeregelt := by decide

/-- **Satz (Marktüberwachung):** Zuständigkeit, Verständigung mit und ohne Erfüllung, keine Beratung nach Verständigung, Auftrag an die Telekom-Control-Kommission. -/
theorem marktueberwachung :
    bevZustaendig heute .maschinenSicherheit2010 = some (.gilt true) ∧ bevZustaendig heute .andere = some .nichtGeregelt ∧
    bevVerstaendigung heute true .ja false = some (.gilt .pflicht) ∧ bevVerstaendigung heute true .ja true = some (.gilt .kannUnterbleibenSonstMitHinweis) ∧
    bevVerstaendigung heute true .offen false = some (.gilt .offen) ∧ bevVerstaendigung heute false .ja false = some .nichtGeregelt ∧
    bvbBeratungStattStrafe heute true = some (.gilt false) ∧ bvbBeratungStattStrafe heute false = some .nichtGeregelt ∧
    tkkBeauftragbar heute .wirtschaftsakteur false .nein = some .ja ∧ tkkBeauftragbar heute .diensteanbieter false .nein = some .nein ∧
    tkkBeauftragbar heute .diensteanbieter true .nein = some .ja ∧ tkkBeauftragbar heute .wirtschaftsakteur false .ja = some .nein := by decide

/-- **Satz (kumulativ):** Probe und Verständigung verlangen beide Voraussetzungen. -/
theorem kontrolle_braucht_beide_voraussetzungen :
    (∀ w, w ≠ Amtstraeger.anderer → probeZulaessig ⟨2026, 12, 25⟩ w .ja .nein = some (.gilt .nein)) ∧
    verstaendigungAndererBehoerdenErlaubt ⟨2026, 12, 25⟩ .behoerdenorgan .steuerrecht true .nein = some (.gilt .nein) := by
  refine ⟨?_, by decide⟩
  intro w hw
  cases w <;> first | rfl | exact absurd rfl hw

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem betriebskontrolle_beginn_je_funktion :
    (∀ (a : Gemeindeaufgabe), (eigenerWirkungsbereichGemeinde ⟨2019, 1, 28⟩ a).isSome = true ∧ eigenerWirkungsbereichGemeinde ⟨2019, 1, 27⟩ a = none) ∧
    (∀ (a : Kammeraufgabe), (uebertragenerWirkungsbereich ⟨2019, 1, 28⟩ a).isSome = true ∧ uebertragenerWirkungsbereich ⟨2019, 1, 27⟩ a = none) ∧
    (∀ (wer : Amtstraeger) (ort : Ort) (erforderlich : Wertung) (waehrendBetriebszeiten : Bool), (betretenBefugt ⟨2023, 4, 28⟩ wer ort erforderlich waehrendBetriebszeiten).isSome = true ∧ betretenBefugt ⟨2023, 4, 27⟩ wer ort erforderlich waehrendBetriebszeiten = none) ∧
    (∀ (anInhaberOderStellvertreter : Bool) (zeit : Verstaendigungszeit), (verstaendigungGewahrt ⟨2023, 4, 28⟩ anInhaberOderStellvertreter zeit).isSome = true ∧ verstaendigungGewahrt ⟨2023, 4, 27⟩ anInhaberOderStellvertreter zeit = none) ∧
    (∀ (mitwirkungNach336 verlangt massgebendeBehoerdlicheUrkunde : Bool), (urkundeVorzuweisen ⟨2023, 4, 28⟩ mitwirkungNach336 verlangt massgebendeBehoerdlicheUrkunde).isSome = true ∧ urkundeVorzuweisen ⟨2023, 4, 27⟩ mitwirkungNach336 verlangt massgebendeBehoerdlicheUrkunde = none) ∧
    (∀ (v : Verdacht) (gegenueberSicherheitsorgan : Bool), (ausweispflicht ⟨2023, 4, 28⟩ v gegenueberSicherheitsorgan).isSome = true ∧ ausweispflicht ⟨2023, 4, 27⟩ v gegenueberSicherheitsorgan = none) ∧
    (∀ (p : Pflicht) (gegenueber : Amtstraeger) (erforderlich notwendig : Wertung) (z : Bool), (mitwirkungspflicht ⟨2023, 4, 28⟩ p gegenueber erforderlich notwendig z).isSome = true ∧ mitwirkungspflicht ⟨2023, 4, 27⟩ p gegenueber erforderlich notwendig z = none) ∧
    (∀ (wer : Amtstraeger) (erforderlich nurImUnbedingtenAusmass : Wertung), (probeZulaessig ⟨2023, 4, 28⟩ wer erforderlich nurImUnbedingtenAusmass).isSome = true ∧ probeZulaessig ⟨2023, 4, 27⟩ wer erforderlich nurImUnbedingtenAusmass = none) ∧
    (∀ (gegenprobeVerlangt : Bool), (auszufolgen ⟨2023, 4, 28⟩ gegenprobeVerlangt).isSome = true ∧ auszufolgen ⟨2023, 4, 27⟩ gegenprobeVerlangt = none) ∧
    (∀ (verlangt : Bool) (einstandspreisCent : Nat) (ausgang : Probenausgang), (entschaedigung ⟨2023, 4, 28⟩ verlangt einstandspreisCent ausgang).isSome = true ∧ entschaedigung ⟨2023, 4, 27⟩ verlangt einstandspreisCent ausgang = none) ∧
    (∀ (amtshandlungNachAbs1oder2 : Bool) (unbedingtErforderlich : Wertung), (stoerungZuVermeiden ⟨2023, 4, 28⟩ amtshandlungNachAbs1oder2 unbedingtErforderlich).isSome = true ∧ stoerungZuVermeiden ⟨2023, 4, 27⟩ amtshandlungNachAbs1oder2 unbedingtErforderlich = none) ∧
    (∀ (herkunft : Pflicht) (zweck : Verwendungszweck), (verwendungZulaessig ⟨2023, 4, 28⟩ herkunft zweck).isSome = true ∧ verwendungZulaessig ⟨2023, 4, 27⟩ herkunft zweck = none) ∧
    (∀ (wer : Amtstraeger) (gebiet : Rechtsgebiet) (imRahmenDerTaetigkeit : Bool) (begruendeterVerdacht : Wertung), (verstaendigungAndererBehoerdenErlaubt ⟨2023, 4, 28⟩ wer gebiet imRahmenDerTaetigkeit begruendeterVerdacht).isSome = true ∧ verstaendigungAndererBehoerdenErlaubt ⟨2023, 4, 27⟩ wer gebiet imRahmenDerTaetigkeit begruendeterVerdacht = none) ∧
    (∀ (organNachArt22BVG bezugZurGewerbevollziehung : Bool), (zusammenarbeitspflicht ⟨2023, 4, 28⟩ organNachArt22BVG bezugZurGewerbevollziehung).isSome = true ∧ zusammenarbeitspflicht ⟨2023, 4, 27⟩ organNachArt22BVG bezugZurGewerbevollziehung = none) ∧
    (∀ (v : Marktverordnung), (bevZustaendig ⟨2023, 4, 28⟩ v).isSome = true ∧ bevZustaendig ⟨2023, 4, 27⟩ v = none) ∧
    (∀ (imRahmenDerTaetigkeit : Bool) (begruendeterVerdacht : Wertung) (aufforderungRechtzeitigErfuellt : Bool), (bevVerstaendigung ⟨2023, 4, 28⟩ imRahmenDerTaetigkeit begruendeterVerdacht aufforderungRechtzeitigErfuellt).isSome = true ∧ bevVerstaendigung ⟨2023, 4, 27⟩ imRahmenDerTaetigkeit begruendeterVerdacht aufforderungRechtzeitigErfuellt = none) ∧
    (∀ (verstaendigtDurchBev : Bool), (bvbBeratungStattStrafe ⟨2023, 4, 28⟩ verstaendigtDurchBev).isSome = true ∧ bvbBeratungStattStrafe ⟨2023, 4, 27⟩ verstaendigtDurchBev = none) ∧
    (∀ (nichtBefolgtVon : Adressat) (akteurUnbekanntUndNichtFeststellbar : Bool) (befolgtInAngemessenerFrist : Wertung), (tkkBeauftragbar ⟨2023, 4, 28⟩ nichtBefolgtVon akteurUnbekanntUndNichtFeststellbar befolgtInAngemessenerFrist).isSome = true ∧ tkkBeauftragbar ⟨2023, 4, 27⟩ nichtBefolgtVon akteurUnbekanntUndNichtFeststellbar befolgtInAngemessenerFrist = none) ∧
    (∀ (g : Wertung) (v : Bool), (bevSofortmassnahme ⟨2023, 4, 28⟩ g v).isSome = true ∧ bevSofortmassnahme ⟨2023, 4, 27⟩ g v = none) ∧
    (∀ (m : Datum) (b : Option Datum) (h : Datum), (sofortmassnahmeGiltAlsAufgehoben ⟨2023, 4, 28⟩ m b h).isSome = true ∧ sofortmassnahmeGiltAlsAufgehoben ⟨2023, 4, 27⟩ m b h = none) ∧
    (∀ (n : Wertung), (ueberpruefungskostenVorzuschreiben ⟨2023, 4, 28⟩ n).isSome = true ∧ ueberpruefungskostenVorzuschreiben ⟨2023, 4, 27⟩ n = none) ∧
    (∀ (k u : Bool), (tkkVerfahrenskosten ⟨2023, 4, 28⟩ k u).isSome = true ∧ tkkVerfahrenskosten ⟨2023, 4, 27⟩ k u = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Kontrolle338
