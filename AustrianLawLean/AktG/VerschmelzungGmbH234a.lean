import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Verschmelzung einer Aktiengesellschaft mit einer GmbH und Barabfindung (§§ 234a, 234b AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 234a (`NOR40091666`), § 234b (`NOR40091667`), § 262 (`NOR40279674`), davon nur das Übergangsrecht. Die §§ 234a und 234b gelten ab 15. Dezember 2007; nach § 262 Abs 13 AktG sind sie auf Verschmelzungen anzuwenden, bei denen der Verschmelzungsbeschluss in der übertragenden Gesellschaft **nach** dem 15. Dezember 2007 gefasst wurde. Frühere Fassungen der Paragraphen gibt es nicht. Zu § 262 Abs 13 im Wortlaut: „§§ 234a und 234b in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 sind auf Verschmelzungen anzuwenden, bei denen der Verschmelzungsbeschluss in der übertragenden Gesellschaft nach dem 15. Dezember 2007 gefasst wurde. Für Änderungen des Gesellschaftsvertrags, mit denen das Recht auf angemessene Barabfindung ausgeschlossen oder eingeschränkt wird (§ 234b Abs. 4, § 253), gelten bis 31. Dezember 2008 die Beschlusserfordernisse für die Verschmelzung beziehungsweise die Umwandlung.“

Zitate:
* **§ 234a AktG:**
  * § 234a Abs 1: „Eine Aktiengesellschaft kann mit einer Gesellschaft mit beschränkter Haftung durch Übertragung des Vermögens der Aktiengesellschaft im Weg der Gesamtrechtsnachfolge auf die Gesellschaft mit beschränkter Haftung gegen Gewährung von Geschäftsanteilen verschmolzen werden.“
  * § 234a Abs 2 Satz 1: „Soweit sich aus den nachfolgenden Bestimmungen nichts anderes ergibt, gelten die §§ 220 bis 233 nach Maßgabe des § 96 Abs. 2 GmbHG und § 240 sinngemäß.“
  * § 234a Abs 2 Satz 2: „An die Stelle der Geschäftsführer und der Generalversammlung der übertragenden Gesellschaft mit beschränkter Haftung treten der Vorstand und die Hauptversammlung der Aktiengesellschaft.“
  * § 234a Abs 3: „Die §§ 220 ff sind auf die übertragende Aktiengesellschaft anzuwenden.“
* **§ 234b AktG:**
  * § 234b Abs 1 Satz 1: „Wenn eine übertragende Gesellschaft eine andere Rechtsform als die übernehmende oder neue Gesellschaft hat, hat der Verschmelzungsvertrag oder dessen Entwurf auch die Bedingungen der Barabfindung zu enthalten, die einem Anteilsinhaber dieser übertragenden Gesellschaft von der übernehmenden bzw. neuen Gesellschaft oder einem Dritten angeboten wird.“
  * § 234b Abs 1 Satz 2: „Diese Angaben sind nicht erforderlich, wenn alle Gesellschafter der übertragenden Gesellschaft schriftlich in einer gesonderten Erklärung darauf verzichten.“
  * § 234b Abs 1 Satz 3: „Die Erklärung eines Dritten, eine Barabfindung anzubieten, muss gerichtlich oder notariell beglaubigt unterfertigt sein.“
  * § 234b Abs 2 Satz 1: „Im Rahmen der Prüfung der Verschmelzung ist auch die Angemessenheit der Bedingungen der Barabfindung zu prüfen.“
  * § 234b Abs 2 Satz 2: „Der Prüfungsbericht hat auch dazu eine Erklärung abzugeben, ob die Bedingungen des Barabfindungsangebots angemessen sind, und dabei insbesondere anzugeben,“
  * § 234b Abs 2 Z 1: „nach welchen Methoden das vorgeschlagene Barabfindungsangebot ermittelt worden ist;“
  * § 234b Abs 2 Z 2: „aus welchen Gründen die Anwendung dieser Methoden angemessen ist;“
  * § 234b Abs 2 Z 3: „welches Ergebnis sich bei der Anwendung verschiedener Methoden, sofern mehrere angewendet worden sind, jeweils ergeben würde;“
  * § 234b Abs 2 Z 4: „zugleich ist dazu Stellung zu nehmen, welche Gewichtung diesen Methoden beigemessen wurde, und darauf hinzuweisen, ob und welche besonderen Schwierigkeiten bei der Bewertung aufgetreten sind.“
  * § 234b Abs 2 Schlussteil: „Die Prüfung der Angemessenheit der Barabfindung ist nicht erforderlich, wenn sich alle Anteile der Gesellschaft in der Hand eines Gesellschafters befinden oder sämtliche Gesellschafter schriftlich oder in der Niederschrift zur Gesellschafterversammlung auf ihr Recht auf Barabfindung verzichten.“
  * § 234b Abs 3 Satz 1: „Jedem Anteilsinhaber einer übertragenden Gesellschaft, der gegen den Verschmelzungsbeschluss Widerspruch zur Niederschrift erklärt hat, steht gegenüber der übernehmenden oder neuen Gesellschaft oder dem Dritten, der die Barabfindung angeboten hat, das Recht auf angemessene Barabfindung gegen Hingabe seiner Anteile zu, wenn er vom Zeitpunkt der Beschlussfassung der Gesellschafterversammlung bis zur Geltendmachung des Rechts Gesellschafter war.“
  * § 234b Abs 3 Satz 2: „Das Angebot kann nur binnen zwei Monaten nach dem Tag angenommen werden, an dem die Eintragung der Verschmelzung gemäß § 10 UGB als bekanntgemacht gilt.“
  * § 234b Abs 3 Satz 3: „Die Zahlung ist binnen zwei Monaten ab Zugang der Annahmeerklärung fällig und verjährt in drei Jahren.“
  * § 234b Abs 3 Satz 4: „Der Erwerber hat die Kosten der Übertragung zu tragen.“
  * § 234b Abs 3 Satz 5: „Für die Erfüllung der angebotenen Barabfindung einschließlich der Übertragungskosten ist den Abfindungsberechtigten Sicherheit zu leisten.“
  * § 234b Abs 4 Satz 1: „Im Gesellschaftsvertrag einer Gesellschaft mit beschränkter Haftung kann das Recht auf angemessene Barabfindung ausgeschlossen oder eingeschränkt werden.“
  * § 234b Abs 4 Satz 2: „Durch eine Änderung des Gesellschaftsvertrags kann das Recht ausgeschlossen oder eingeschränkt werden, wenn alle Gesellschafter der Änderung zustimmen.“
  * § 234b Abs 5 Satz 1: „Eine Klage auf Anfechtung des Verschmelzungsbeschlusses der übertragenden Gesellschaft kann nicht darauf gestützt werden, dass die angebotene Barabfindung nicht angemessen festgelegt ist oder dass die in den Verschmelzungsberichten, den Prüfungsberichten oder in den Berichten der Aufsichtsräte enthaltenen Erläuterungen des Barabfindungsangebots den gesetzlichen Bestimmungen nicht entsprechen.“
  * § 234b Abs 5 Satz 2: „Anteilsinhaber, die das Barabfindungsangebot angenommen haben, können bei Gericht den Antrag stellen, dass die angebotene Barabfindung überprüft und eine höhere Barabfindung festgelegt wird; sie haben glaubhaft zu machen, dass sie vom Zeitpunkt der Beschlussfassung der Gesellschafterversammlung der übertragenden Gesellschaft bis zur Antragstellung Anteilsinhaber waren.“
  * § 234b Abs 5 Satz 3: „Für das Verfahren auf gerichtliche Überprüfung gelten die §§ 225d bis 225m, ausgenommen § 225e Abs. 3 zweiter Satz und § 225j Abs. 2, sinngemäß.“
  * § 234b Abs 5 Satz 4: „Wird die gerichtliche Überprüfung der angebotenen Barabfindung begehrt, so endet die Frist für die Annahme des Barabfindungsangebots einen Monat nach dem Tag der letzten Bekanntmachung gemäß § 225k Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu § 234a (0 Treffer) und § 234b (2, beide gelesen), Suchworte ‚Barabfindung Umwandlung‘, ‚Angemessenheit der Barabfindung‘, ‚Widerspruch zur Niederschrift Barabfindung‘ in Rechtssätzen und Entscheidungstexten. VwGH und VfGH zu § 234b (Review, 25. Dezember 2026): keine Treffer.

* § 234b Abs 3, OGH **RS0129030** (`ECLI:AT:OGH0002:2013:RS0129030`, 6Ob83/13v): »Bei der Frist gemäß § 234b Abs 3 Satz 2 AktG iVm § 244 Abs 4 AktG handelt es sich um eine materiell-rechtliche Frist« und der Zugang der Annahme innerhalb der Frist ist nötig; ein vor der Annahme gestellter Überprüfungsantrag wird durch die fristgerechte Annahme »saniert«. Gerechnet (`annahmeRechtzeitig234b`, `antrag234b`). Die Entscheidung betrifft eine Umwandlung (§ 244).
* § 234b Abs 5, OGH **RS0129031** (`ECLI:AT:OGH0002:2013:RS0129031`, 6Ob83/13v): »Es ist dem Aktionär nicht gestattet, das Barabfindungsangebot nur für einen Teil seiner Anteile anzunehmen.« Gerechnet (`Annahme234b.teilweise`).
* OGH 6 Ob 83/13v (30. September 2013, gelesen): »Die Antragslegitimation nach § 234b Abs 5 Satz 2 AktG knüpft aber nicht an die Gesellschafterstellung im Zeitpunkt der Antragstellung, sondern an die Annahme des Barabfindungsangebots«. Siehe Spannungen.
* **RS0113262** (`ECLI:AT:OGH0002:2000:RS0113262`, 6Ob31/00b) betrifft § 9 SpaltG und § 2 UmwG, nicht § 234b: die Überprüfung nach dem SpaltG setzt den Widerspruch zur Niederschrift voraus, bei der verschmelzenden Umwandlung nicht. Nicht auf § 234b übertragen.
* Die Rechtssätze **RS0124449** und **RS0135535** betreffen das GesAusG, nicht § 234b.

## Spannungen

### Bis wann muss man die Anteile halten, um die Barabfindung überprüfen zu lassen?
**Art:** Einschränkung

**Wortlaut:** § 234b Abs 5 Satz 2 AktG „Anteilsinhaber, die das Barabfindungsangebot angenommen haben, können bei Gericht den Antrag stellen, dass die angebotene Barabfindung überprüft und eine höhere Barabfindung festgelegt wird; sie haben glaubhaft zu machen, dass sie vom Zeitpunkt der Beschlussfassung der Gesellschafterversammlung der übertragenden Gesellschaft bis zur Antragstellung Anteilsinhaber waren.“ (`NOR40091667`)

**Rechtsprechung:** OGH 6 Ob 83/13v: »Die Antragslegitimation nach § 234b Abs 5 Satz 2 AktG knüpft aber nicht an die Gesellschafterstellung im Zeitpunkt der Antragstellung, sondern an die Annahme des Barabfindungsangebots«

**Modell:** `antrag234b` führt beide Sichten als Eingabe (`Sicht234b`): nach dem Wortlaut müssen die Anteile bis zum Antrag gehalten sein, nach der Rechtsprechung genügt die Annahme (`antrag234b_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verjährung (Abs 3 Satz 3):** ‚Die Zahlung ist binnen zwei Monaten ab Zugang der Annahmeerklärung fällig und verjährt in drei Jahren.‘ Ob die drei Jahre ab Fälligkeit oder ab Zugang laufen, sagt der Satz nicht: zwischen beiden `offen` (`verjaehrungEnde234b`).
* **Ausschluss des Rechts (Abs 4):** Der Satz spricht vom Gesellschaftsvertrag einer GmbH. Ein ‚nur‘ steht nicht da: Für die Satzung einer Aktiengesellschaft antwortet `ausschlussImVertrag234b` ‚nicht geregelt‘.
* **Änderung des Vertrags (Abs 4 Satz 2):** ‚wenn alle Gesellschafter der Änderung zustimmen‘: Ohne Zustimmung aller tritt nach der Lesart dieses Moduls kein Ausschluss durch Änderung ein (sonst wäre der Satz leer); bis 31. Dezember 2008 gelten nach § 262 Abs 13 die Mehrheiten der Verschmelzung.
* **Verweis (Abs 2):** Welche Seite der Verschmelzung die Abweichungen der §§ 97 bis 101 GmbHG treffen, ordnet der Satz nicht ausdrücklich an; gerechnet ist: für die übertragende Aktiengesellschaft gelten die §§ 220 ff (Abs 3), für die übernehmende GmbH die §§ 220 bis 233 ‚nach Maßgabe des § 96 Abs. 2 GmbHG‘ (`GmbHG.Verschmelzung96.verweisung96`). § 240 gilt nach Abs 2 sinngemäß; gerechnet ist davon die Angebotsunterlage des Abs 3 (`UmwandlungGmbH239.angebotsunterlage234a`), Abs 1 und 2 nicht gesondert.

## Befunde

* **Wer kann verschmelzen (`verschmelzbar234a`):** Eine Aktiengesellschaft kann ihr ganzes Vermögen auf eine GmbH übertragen und die Aktionäre bekommen Geschäftsanteile. Die Übertragung geschieht als Gesamtrechtsnachfolge: Alles geht auf einmal über, ohne Einzelübertragung.
* **Barabfindung:** Wer nicht in der GmbH bleiben will, kann seine Anteile gegen Geld hergeben. Dafür muss er in der Versammlung Widerspruch zur Niederschrift erklärt haben (den Einspruch ins Protokoll) und bis zur Geltendmachung Gesellschafter geblieben sein (`anspruch234b`).
* **Zwei Monate (`annahmefrist234b`):** Das Angebot muss binnen zwei Monaten nach der Bekanntmachung der Eintragung angenommen sein. Seit 1. Dezember 2022 gilt die Eintragung am Tag des Vollzugs als bekannt gemacht; davor zählt der Tag der Bekanntmachung in der Ediktsdatei, den man angeben muss (`annahme234b_vor2022`). Wird die Höhe gerichtlich überprüft, endet die Frist erst einen Monat nach der letzten Bekanntmachung nach § 225k.
* **Verzicht:** Die Angaben im Vertrag fallen nur weg, wenn alle schriftlich und gesondert verzichten; die Prüfung auch dann, wenn alle Anteile in einer Hand sind (`angaben234b_beispiele`, `pruefung234b_beispiele`).

**Annahmen:** (1) Die Tage der Fristen sind die des Rahmens Art 5 EuFrÜb (`Grundlagen.Fristende.Regel.zivilrecht`), mit offenem Karfreitag im Kalender. (2) ‚Eintragung ... gemäß § 10 UGB bekanntgemacht gilt‘ ist ab dem 1. Dezember 2022 der Vollzugstag, davor der Tag der Bekanntmachung in der Ediktsdatei (`UGB.FirmenbuchFuehrung.bekanntmachungstag10`). (3) Die Angemessenheit selbst ist eine Wertung des Prüfers und des Gerichts und wird nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p234a/abs2/satz2: Vorstand und Hauptversammlung treten an die Stelle der Geschäftsführer und der Generalversammlung; reine Textanpassung.
* @nicht-modelliert p234b/abs3/satz4: Kostentragung durch den Erwerber; reine Zuweisung ohne Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 234a, 234b AktG, OGH RS0129030, RS0129031 | `anspruch234b_beispiele`, `annahmefrist234b_beispiele`, `antrag234b_sichten`, `verweisung234a_beide_seiten`

namespace AustrianLawLean.AktG.VerschmelzungGmbH234a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.GmbHG.Verschmelzung96 (ZielAktG96 verweisung96)

/-! ## Zeitliches Regime (§ 262 Abs 13) -/

/-- **§ 262 Abs 13:** §§ 234a, 234b sind nur anzuwenden, wenn der Verschmelzungsbeschluss der übertragenden Gesellschaft **nach** dem 15. Dezember 2007
    gefasst wurde; sonst keine Antwort (`none`). -/
def nachStichtag234 {α : Type} (beschluss : Datum) (x : α) : Option α :=
  if Datum.lt ⟨2007, 12, 15⟩ beschluss then some x else none

/-! ## Verschmelzung mit einer GmbH (§ 234a) -/

/-- **§ 234a Abs 1:** Kann die Aktiengesellschaft mit der GmbH verschmolzen werden? Sie kann, wenn die übertragende Gesellschaft eine AG ist, die
    übernehmende (oder neue) eine GmbH und als Gegenleistung Geschäftsanteile gewährt werden; sonst sagt Abs 1 nichts.
    * @key p234a/abs1 -/
def verschmelzbar234a (beschluss : Datum) (uebertragendeAG uebernehmendeGmbH gegenGeschaeftsanteile : Bool) : Option Ausgang :=
  nachStichtag234 beschluss (if uebertragendeAG && uebernehmendeGmbH && gegenGeschaeftsanteile then .besteht else .nichtGeregelt)

/-- Welche Seite der Verschmelzung die Vorschrift trifft. -/
inductive Seite234a where
  | uebertragendeAG
  | uebernehmendeGmbH
  deriving DecidableEq, Repr

/-- **§ 234a Abs 2 Satz 1 und Abs 3:** Gelten die §§ 220 bis 233 AktG? Für die übertragende AG gelten die §§ 220 ff (`besteht`, Abs 3); für die
    übernehmende GmbH nach § 96 Abs 2 GmbHG mit dessen Abweichungen (`GmbHG.Verschmelzung96.verweisung96`).
    * @key p234a/abs2/satz1
    * @key p234a/abs3 -/
def verweisung234a (beschluss : Datum) (seite : Seite234a) (z : ZielAktG96) : Option Ausgang :=
  nachStichtag234 beschluss (match seite with
    | .uebertragendeAG => .besteht
    | .uebernehmendeGmbH => verweisung96 z)

/-! ## Angaben im Vertrag und Prüfung (§ 234b Abs 1 und 2) -/

/-- Der Verzicht auf die Angaben nach § 234b Abs 1 Satz 2. -/
structure Verzicht234b where
  /-- Verzichten **alle** Gesellschafter der übertragenden Gesellschaft? -/
  alleGesellschafter : Bool
  /-- Schriftlich? -/
  schriftlich : Bool
  /-- In einer gesonderten Erklärung? -/
  gesonderteErklaerung : Bool
  deriving DecidableEq, Repr

/-- **§ 234b Abs 1 Satz 1 und 2:** Muss der Verschmelzungsvertrag (oder Entwurf) die Bedingungen der Barabfindung enthalten? Nur bei anderer
    Rechtsform (sonst ‚nicht geregelt‘); nicht (`ausgeschlossen`), wenn alle Gesellschafter schriftlich in einer gesonderten Erklärung verzichten.
    * @key p234b/abs1/satz1
    * @key p234b/abs1/satz2 -/
def angabenErforderlich234b (beschluss : Datum) (andereRechtsform : Bool) (v : Verzicht234b) : Option Ausgang :=
  nachStichtag234 beschluss (if !andereRechtsform then .nichtGeregelt
    else if v.alleGesellschafter && v.schriftlich && v.gesonderteErklaerung then .ausgeschlossen else .besteht)

/-- **§ 234b Abs 1 Satz 3:** Ist die Erklärung eines Dritten, eine Barabfindung anzubieten, formgerecht? Sie ‚muss gerichtlich oder notariell
    beglaubigt unterfertigt sein‘: ohne eine der beiden Beglaubigungen `ausgeschlossen` (nicht formgerecht), sonst ‚nicht geregelt‘.
    * @key p234b/abs1/satz3 -/
def drittangebotForm234b (beschluss : Datum) (gerichtlichBeglaubigt notariellBeglaubigt : Bool) : Option Ausgang :=
  nachStichtag234 beschluss (notwendigeBedingung (Wertung.ofBool (gerichtlichBeglaubigt || notariellBeglaubigt)))

/-- Was der Prüfungsbericht zur Barabfindung enthalten muss. -/
inductive Pruefangabe234b where
  | erklaerungAngemessenheit
  | methoden
  | angemessenheitDerMethoden
  | ergebnisJeMethode
  | gewichtung
  | bewertungsschwierigkeiten
  deriving DecidableEq, Repr

/-- **§ 234b Abs 2 Satz 1 bis Z 4:** Die Angaben des Prüfungsberichts; das Ergebnis je Methode nur, ‚sofern mehrere angewendet worden sind‘. Z 4
    verlangt Stellung zur Gewichtung und zu besonderen Schwierigkeiten.
    * @key p234b/abs2/satz1
    * @key p234b/abs2/satz2
    * @key p234b/abs2/z1
    * @key p234b/abs2/z2
    * @key p234b/abs2/z3
    * @key p234b/abs2/z4 -/
def pruefangaben234b (beschluss : Datum) (mehrereMethoden : Bool) : Option (List Pruefangabe234b) :=
  nachStichtag234 beschluss ([.erklaerungAngemessenheit, .methoden, .angemessenheitDerMethoden]
    ++ (if mehrereMethoden then [.ergebnisJeMethode] else []) ++ [.gewichtung, .bewertungsschwierigkeiten])

/-- **§ 234b Abs 2 Schlussteil:** Ist die Angemessenheit zu prüfen? Nicht (`ausgeschlossen`), wenn alle Anteile in der Hand eines Gesellschafters sind
    **oder** alle Gesellschafter schriftlich **oder** in der Niederschrift zur Gesellschafterversammlung auf ihr Recht auf Barabfindung verzichten; sonst
    `besteht`.
    * @key p234b/abs2/s1 -/
def pruefungNoetig234b (beschluss : Datum) (alleAnteileInEinerHand alleVerzichten schriftlich inNiederschrift : Bool) : Option Ausgang :=
  nachStichtag234 beschluss
    (if alleAnteileInEinerHand || (alleVerzichten && (schriftlich || inNiederschrift)) then .ausgeschlossen else .besteht)

/-! ## Der Anspruch (§ 234b Abs 3 und 4) -/

/-- Ausschluss oder Einschränkung des Rechts im Gesellschaftsvertrag. -/
inductive Ausschluss234b where
  | keiner
  | ausgeschlossen
  | eingeschraenkt
  deriving DecidableEq, Repr

/-- **§ 234b Abs 3 Satz 1:** Steht dem Anteilsinhaber eine angemessene Barabfindung zu? Nur bei anderer Rechtsform (sonst ‚nicht geregelt‘), nach
    Widerspruch zur Niederschrift **und** wenn er vom Beschluss bis zur Geltendmachung Gesellschafter war; sonst `ausgeschlossen`. Ein vertraglicher
    Ausschluss (Abs 4) nimmt das Recht, eine Einschränkung lässt ihren Umfang `offen`.
    * @key p234b/abs3/satz1 -/
def anspruch234b (beschluss : Datum) (andereRechtsform widerspruchZurNiederschrift durchgehendGesellschafter : Bool) (a : Ausschluss234b) :
    Option Ausgang :=
  nachStichtag234 beschluss (if !andereRechtsform then .nichtGeregelt
    else if !(widerspruchZurNiederschrift && durchgehendGesellschafter) then .ausgeschlossen
    else match a with
      | .keiner => .besteht
      | .ausgeschlossen => .ausgeschlossen
      | .eingeschraenkt => .offen)

/-- **§ 234b Abs 4 Satz 1:** Kann das Recht im Gesellschaftsvertrag ausgeschlossen oder eingeschränkt werden? Im Vertrag einer GmbH ja; für eine andere
    Gesellschaft sagt der Satz nichts (‚nicht geregelt‘, kein ‚nur‘ im Text).
    * @key p234b/abs4/satz1 -/
def ausschlussImVertrag234b (beschluss : Datum) (gmbhVertrag : Bool) : Option Ausgang :=
  nachStichtag234 beschluss (if gmbhVertrag then .besteht else .nichtGeregelt)

/-- **§ 234b Abs 4 Satz 2 mit § 262 Abs 13:** Kommt der nachträgliche Ausschluss durch Vertragsänderung zustande? Bis 31. Dezember 2008 genügen die
    Mehrheiten der Verschmelzung (`verschmelzungsMehrheit`), danach müssen alle Gesellschafter zustimmen (Lesart: sonst `ausgeschlossen`). Keine
    Gesellschafter oder mehr Zustimmende als Gesellschafter: `none`.
    * @key p234b/abs4/satz2 -/
def ausschlussDurchAenderung234b (aenderung : Datum) (gesellschafter zustimmende : Nat) (verschmelzungsMehrheit : Wertung) : Option Ausgang :=
  if !Datum.lt ⟨2007, 12, 14⟩ aenderung || gesellschafter = 0 || gesellschafter < zustimmende then none
  else some (if Datum.le aenderung ⟨2008, 12, 31⟩ then
      (match verschmelzungsMehrheit with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
    else if zustimmende = gesellschafter then .besteht else .ausgeschlossen)

/-! ## Annahme, Zahlung, Verjährung (§ 234b Abs 3 und Abs 5 Satz 4) -/

/-- Die Annahmefrist: ein Ende, oder sie läuft noch (Überprüfung begehrt, letzte Bekanntmachung steht aus). -/
inductive Annahmefrist234b where
  | endet (e : Ende)
  | laeuftNoch
  deriving DecidableEq, Repr

/-- **§ 234b Abs 3 Satz 2 und Abs 5 Satz 4:** Ende der Annahmefrist: zwei Monate nach dem Tag, an dem die Eintragung als bekanntgemacht gilt. Für
    Eintragungen ab dem 1. Dezember 2022 ist das der Vollzugstag, davor der Tag der Bekanntmachung in der Ediktsdatei (`bekanntmachung`, § 10 Abs 1 UGB
    `NOR40069782`; ohne ihn keine Antwort, `UGB.FirmenbuchFuehrung.bekanntmachungstag10`). Ist die gerichtliche Überprüfung begehrt, endet die Frist einen
    Monat nach der letzten Bekanntmachung nach § 225k Abs 1. Ein freier letzter Tag rückt nach Art 5 EuFrÜb (materiellrechtliche Frist, RS0129030).
    Für Verschmelzungsbeschlüsse bis 15. Dezember 2007 keine Antwort.
    * @key p234b/abs3/satz2
    * @key p234b/abs5/satz4 -/
def annahmefrist234b (k : Fristkalender) (beschluss vollzug : Datum) (bekanntmachung : Option Datum) (pruefungBegehrt : Bool)
    (letzteBekanntmachung : Option Datum) : Option Annahmefrist234b :=
  if pruefungBegehrt then
    nachStichtag234 beschluss (match letzteBekanntmachung with
      | none => .laeuftNoch
      | some b => .endet (Regel.zivilrecht.ende k (Datum.plusMonate b 1).toTag))
  else (UGB.FirmenbuchFuehrung.bekanntmachungstag10 vollzug bekanntmachung).bind (fun t =>
    nachStichtag234 beschluss (.endet (Regel.zivilrecht.ende k (Datum.plusMonate t 2).toTag)))

/-- **§ 234b Abs 3 Satz 2:** Ist die Annahme rechtzeitig? Maßgeblich ist der Zugang (RS0129030). Ein Zugang vor dem Vollzug oder, wenn die Frist erst mit
    der Bekanntmachung beginnt, vor dieser liegt nicht ‚nach dem Tag‘: `offen`.
    * @key p234b/abs3/satz2 -/
def annahmeRechtzeitig234b (k : Fristkalender) (beschluss vollzug : Datum) (bekanntmachung : Option Datum) (zugang : Datum) (pruefungBegehrt : Bool)
    (letzteBekanntmachung : Option Datum) : Option Wertung :=
  (annahmefrist234b k beschluss vollzug bekanntmachung pruefungBegehrt letzteBekanntmachung).map (fun f =>
    if Datum.lt zugang vollzug
        || (!pruefungBegehrt && Datum.lt zugang ((UGB.FirmenbuchFuehrung.bekanntmachungstag10 vollzug bekanntmachung).getD vollzug)) then .offen
    else match f with
      | .laeuftNoch => .ja
      | .endet e => e.rechtzeitig zugang.toTag)

/-- **§ 234b Abs 3 Satz 3 erster Halbsatz:** Letzter Zahlungstag: zwei Monate ab Zugang der Annahme (Art 5 EuFrÜb). Für Verschmelzungsbeschlüsse bis
    15. Dezember 2007 keine Antwort.
    * @key p234b/abs3/satz3 -/
def zahlungFaellig234b (k : Fristkalender) (beschluss zugang : Datum) : Option Ende :=
  nachStichtag234 beschluss (Regel.zivilrecht.ende k (Datum.plusMonate zugang 2).toTag)

/-- **§ 234b Abs 3 Satz 3 zweiter Halbsatz:** Verjährung in drei Jahren. Ab wann, sagt der Satz nicht: frühestens drei Jahre ab Zugang, spätestens drei
    Jahre ab dem spätesten Fälligkeitstag; dazwischen offen. Für Verschmelzungsbeschlüsse bis 15. Dezember 2007 keine Antwort. Die Tage vom 22. März bis
    30. April 2020 zählen nach § 2 1. COVID-19-JuBG nicht mit.
    * @key p234b/abs3/satz3
    * @key 20011087/p2/t1 -/
def verjaehrungEnde234b (k : Fristkalender) (beschluss zugang : Datum) : Option Ende :=
  (zahlungFaellig234b k beschluss zugang).map (fun z =>
    Ende.aus (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k zugang (fun d => Datum.plusJahre d 3)).frueh
      (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k (Datum.ofTag z.spaet) (fun d => Datum.plusJahre d 3)).spaet)

/-- **§ 234b Abs 3 Satz 5:** Sicherheit ist für die angebotene Barabfindung **einschließlich** der Übertragungskosten zu leisten (in Cent).
    * @key p234b/abs3/satz5 -/
def sicherheitsbetrag234b (beschluss : Datum) (angeboteneBarabfindung uebertragungskosten : Nat) : Option Nat :=
  nachStichtag234 beschluss (angeboteneBarabfindung + uebertragungskosten)

/-! ## Anfechtung und gerichtliche Überprüfung (§ 234b Abs 5) -/

/-- Worauf eine Klage gegen den Verschmelzungsbeschluss gestützt wird. -/
inductive Klagegrund234b where
  | barabfindungNichtAngemessen
  | erlaeuterungenDerBerichteMangelhaft
  | anderer
  deriving DecidableEq, Repr

/-- **§ 234b Abs 5 Satz 1:** Kann die Klage auf diesen Grund gestützt werden? Nicht auf die Unangemessenheit und nicht auf mangelhafte Erläuterungen
    (`ausgeschlossen`); für andere Gründe sagt der Satz nichts.
    * @key p234b/abs5/satz1 -/
def klagegrund234b (beschluss : Datum) (g : Klagegrund234b) : Option Ausgang :=
  nachStichtag234 beschluss (match g with
    | .anderer => .nichtGeregelt
    | _ => .ausgeschlossen)

/-- Wie das Angebot angenommen wurde. -/
inductive Annahme234b where
  /-- Für alle Anteile und fristgerecht zugegangen. -/
  | vollstaendigFristgerecht
  /-- Nur für einen Teil der Anteile (RS0129031: nicht gestattet). -/
  | teilweise
  /-- Nicht oder nicht fristgerecht angenommen. -/
  | keine
  deriving DecidableEq, Repr

/-- Wortlaut oder Rechtsprechung. -/
inductive Sicht234b where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 234b Abs 5 Satz 2:** Kann der Antrag auf Überprüfung und Erhöhung gestellt werden? Nur wer angenommen hat (RS0129031). Nach dem Wortlaut muss
    außerdem glaubhaft sein, dass die Anteile vom Beschluss bis zur Antragstellung gehalten wurden; nach 6 Ob 83/13v genügt die Annahme.
    * @key p234b/abs5/satz2 -/
def antrag234b (beschluss : Datum) (s : Sicht234b) (a : Annahme234b) (inhaberBisAntrag : Wertung) : Option Ausgang :=
  nachStichtag234 beschluss (match a with
    | .vollstaendigFristgerecht =>
      (match s with
        | .rechtsprechung => .besteht
        | .wortlaut => (match inhaberBisAntrag with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen))
    | _ => .ausgeschlossen)

/-- Die Vorschriften, auf die § 234b Abs 5 Satz 3 für die Überprüfung verweist. -/
inductive Verfahrensnorm234b where
  | p225c
  /-- §§ 225d bis 225m außer den beiden ausgenommenen Sätzen. -/
  | p225dBis225m
  | p225eAbs3Satz2
  | p225jAbs2
  | andere
  deriving DecidableEq, Repr

/-- **§ 234b Abs 5 Satz 3:** Gelten die §§ 225d bis 225m, ausgenommen § 225e Abs 3 zweiter Satz und § 225j Abs 2? § 225c ist nicht genannt.
    * @key p234b/abs5/satz3 -/
def verfahrensverweis234b (beschluss : Datum) (n : Verfahrensnorm234b) : Option Ausgang :=
  nachStichtag234 beschluss (match n with
    | .p225dBis225m => .besteht
    | .p225eAbs3Satz2 | .p225jAbs2 => .ausgeschlossen
    | .p225c | .andere => .nichtGeregelt)

/-! ## Sätze -/

private def k26 : Fristkalender := argKalender .offen

/-- Verschmelzbar nur mit allen drei Merkmalen und erst nach dem Stichtag (15. Dezember 2007 noch nicht). -/
theorem verschmelzbar234a_grenzen :
    verschmelzbar234a ⟨2007, 12, 15⟩ true true true = none ∧ verschmelzbar234a ⟨2007, 12, 16⟩ true true true = some .besteht ∧
      verschmelzbar234a ⟨2026, 6, 1⟩ false true true = some .nichtGeregelt ∧ verschmelzbar234a ⟨2026, 6, 1⟩ true false true = some .nichtGeregelt ∧
      verschmelzbar234a ⟨2026, 6, 1⟩ true true false = some .nichtGeregelt := by decide

/-- Die beiden Seiten: für die übertragende AG gilt auch die Mehrheit des § 221 Abs 2, für die übernehmende GmbH ersetzt sie § 98 GmbHG. -/
theorem verweisung234a_beide_seiten :
    verweisung234a ⟨2026, 6, 1⟩ .uebertragendeAG .p221abs2 = some .besteht ∧
      verweisung234a ⟨2026, 6, 1⟩ .uebernehmendeGmbH .p221abs2 = some .ausgeschlossen ∧
      verweisung234a ⟨2026, 6, 1⟩ .uebernehmendeGmbH .p220 = some .besteht := by decide

/-- Verzicht auf die Angaben: alle, schriftlich und gesondert; fehlt eines, bleiben sie nötig; gleiche Rechtsform ‚nicht geregelt‘. -/
theorem angaben234b_beispiele :
    angabenErforderlich234b ⟨2026, 6, 1⟩ true ⟨true, true, true⟩ = some .ausgeschlossen ∧
      angabenErforderlich234b ⟨2026, 6, 1⟩ true ⟨false, true, true⟩ = some .besteht ∧
      angabenErforderlich234b ⟨2026, 6, 1⟩ true ⟨true, false, true⟩ = some .besteht ∧
      angabenErforderlich234b ⟨2026, 6, 1⟩ true ⟨true, true, false⟩ = some .besteht ∧
      angabenErforderlich234b ⟨2026, 6, 1⟩ false ⟨true, true, true⟩ = some .nichtGeregelt ∧
      drittangebotForm234b ⟨2026, 6, 1⟩ false false = some .ausgeschlossen ∧ drittangebotForm234b ⟨2026, 6, 1⟩ true false = some .nichtGeregelt ∧
      drittangebotForm234b ⟨2026, 6, 1⟩ false true = some .nichtGeregelt := by decide

/-- Die Prüfung entfällt bei Alleingesellschaft **oder** bei Verzicht aller, schriftlich **oder** in der Niederschrift; nicht bei einem Verzicht ohne
    Form oder von nicht allen. -/
theorem pruefung234b_beispiele :
    pruefungNoetig234b ⟨2026, 6, 1⟩ true false false false = some .ausgeschlossen ∧
      pruefungNoetig234b ⟨2026, 6, 1⟩ false true true false = some .ausgeschlossen ∧
      pruefungNoetig234b ⟨2026, 6, 1⟩ false true false true = some .ausgeschlossen ∧
      pruefungNoetig234b ⟨2026, 6, 1⟩ false true false false = some .besteht ∧
      pruefungNoetig234b ⟨2026, 6, 1⟩ false false true true = some .besteht ∧
      (pruefangaben234b ⟨2026, 6, 1⟩ false).map List.length = some 5 ∧ (pruefangaben234b ⟨2026, 6, 1⟩ true).map List.length = some 6 := by decide

/-- Der Anspruch verlangt andere Rechtsform, Widerspruch und durchgehende Gesellschafterstellung; der Ausschluss im Vertrag nimmt ihn. -/
theorem anspruch234b_beispiele :
    anspruch234b ⟨2026, 6, 1⟩ true true true .keiner = some .besteht ∧ anspruch234b ⟨2026, 6, 1⟩ true false true .keiner = some .ausgeschlossen ∧
      anspruch234b ⟨2026, 6, 1⟩ true true false .keiner = some .ausgeschlossen ∧
      anspruch234b ⟨2026, 6, 1⟩ false true true .keiner = some .nichtGeregelt ∧
      anspruch234b ⟨2026, 6, 1⟩ true true true .ausgeschlossen = some .ausgeschlossen ∧
      anspruch234b ⟨2026, 6, 1⟩ true true true .eingeschraenkt = some .offen ∧ anspruch234b ⟨2007, 12, 15⟩ true true true .keiner = none ∧
      ausschlussImVertrag234b ⟨2026, 6, 1⟩ true = some .besteht ∧ ausschlussImVertrag234b ⟨2026, 6, 1⟩ false = some .nichtGeregelt := by decide

/-- Übergang: 2008 genügt die Mehrheit der Verschmelzung, 2009 braucht es alle. -/
theorem ausschlussAenderung234b_uebergang :
    ausschlussDurchAenderung234b ⟨2008, 12, 31⟩ 3 2 .ja = some .besteht ∧ ausschlussDurchAenderung234b ⟨2009, 1, 1⟩ 3 2 .ja = some .ausgeschlossen ∧
      ausschlussDurchAenderung234b ⟨2009, 1, 1⟩ 3 3 .nein = some .besteht ∧ ausschlussDurchAenderung234b ⟨2008, 6, 1⟩ 3 3 .nein = some .ausgeschlossen ∧
      ausschlussDurchAenderung234b ⟨2007, 12, 14⟩ 3 3 .ja = none ∧ ausschlussDurchAenderung234b ⟨2026, 1, 1⟩ 0 0 .ja = none := by decide

/-- Vollzug am 10. August 2026: Die zwei Monate enden rechnerisch am Samstag, 10. Oktober, also am Montag, 12. Oktober. Ist die Überprüfung begehrt, läuft
    die Frist bis einen Monat nach der letzten Bekanntmachung weiter. -/
theorem annahmefrist234b_beispiele :
    annahmefrist234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none false none = some (.endet (.am (tagNr 2026 10 12))) ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2026, 10, 12⟩ false none = some .ja ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2026, 10, 13⟩ false none = some .nein ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2026, 8, 9⟩ false none = some .offen ∧
      annahmefrist234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none true none = some .laeuftNoch ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2027, 2, 1⟩ true none = some .ja ∧
      annahmefrist234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none true (some ⟨2027, 1, 4⟩) = some (.endet (.am (tagNr 2027 2 4))) ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2027, 2, 5⟩ true (some ⟨2027, 1, 4⟩) = some .nein := by decide +kernel

/-- Der Fall OGH 6 Ob 83/13v: Eintragung am 5. Juli 2012, bekannt gemacht am 20. Juli, Annahme zugegangen am 7. September: rechtzeitig (Ende 20. September).
    Ohne den Tag der Bekanntmachung keine Antwort; vor ihr zugegangen: `offen`. -/
theorem annahme234b_vor2022 :
    annahmeRechtzeitig234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ (some ⟨2012, 7, 20⟩) ⟨2012, 9, 7⟩ false none = some .ja ∧
      annahmeRechtzeitig234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ (some ⟨2012, 7, 20⟩) ⟨2012, 9, 21⟩ false none = some .nein ∧
      annahmeRechtzeitig234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ (some ⟨2012, 7, 20⟩) ⟨2012, 7, 19⟩ false none = some .offen ∧
      annahmeRechtzeitig234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ (some ⟨2012, 7, 20⟩) ⟨2012, 7, 20⟩ false none = some .ja ∧
      annahmeRechtzeitig234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ none ⟨2012, 9, 7⟩ false none = none ∧
      annahmefrist234b k26 ⟨2012, 6, 1⟩ ⟨2012, 7, 5⟩ none true none = some .laeuftNoch ∧
      annahmefrist234b k26 ⟨2007, 12, 15⟩ ⟨2026, 8, 10⟩ none false none = none ∧
      annahmefrist234b k26 ⟨2007, 12, 15⟩ ⟨2026, 8, 10⟩ none true none = none := by decide +kernel

/-- Zugang am 10. August 2026: zahlbar bis 12. Oktober 2026 (Samstag verschoben); verjährt zwischen dem 10. August 2029 und dem 12. Oktober 2029.
    Sicherheit umfasst auch die Übertragungskosten. -/
theorem zahlung234b_beispiele :
    zahlungFaellig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ = some (.am (tagNr 2026 10 12)) ∧
      verjaehrungEnde234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ = some (.offen (tagNr 2029 8 10) (tagNr 2029 10 12)) ∧
      zahlungFaellig234b k26 ⟨2007, 12, 15⟩ ⟨2026, 8, 10⟩ = none ∧ verjaehrungEnde234b k26 ⟨2007, 12, 15⟩ ⟨2026, 8, 10⟩ = none ∧
      sicherheitsbetrag234b ⟨2026, 6, 1⟩ 100000 2500 = some 102500 := by decide +kernel

/-- Nur die Angemessenheit und die Erläuterungen sind als Klagegrund ausgeschlossen. -/
theorem klagegrund234b_beispiele :
    klagegrund234b ⟨2026, 6, 1⟩ .barabfindungNichtAngemessen = some .ausgeschlossen ∧
      klagegrund234b ⟨2026, 6, 1⟩ .erlaeuterungenDerBerichteMangelhaft = some .ausgeschlossen ∧
      klagegrund234b ⟨2026, 6, 1⟩ .anderer = some .nichtGeregelt := by decide

/-- Wer angenommen, aber die Anteile danach nicht bis zum Antrag gehalten hat, ist nach dem Wortlaut nicht, nach der Rechtsprechung doch antragsberechtigt;
    ohne vollständige Annahme nie. -/
theorem antrag234b_sichten :
    antrag234b ⟨2026, 6, 1⟩ .wortlaut .vollstaendigFristgerecht .nein = some .ausgeschlossen ∧
      antrag234b ⟨2026, 6, 1⟩ .rechtsprechung .vollstaendigFristgerecht .nein = some .besteht ∧
      antrag234b ⟨2026, 6, 1⟩ .wortlaut .vollstaendigFristgerecht .ja = some .besteht ∧
      antrag234b ⟨2026, 6, 1⟩ .wortlaut .vollstaendigFristgerecht .offen = some .offen ∧
      antrag234b ⟨2026, 6, 1⟩ .rechtsprechung .teilweise .ja = some .ausgeschlossen ∧
      antrag234b ⟨2026, 6, 1⟩ .rechtsprechung .keine .ja = some .ausgeschlossen := by decide

/-- Verfahrensverweis: die §§ 225d bis 225m gelten, die beiden genannten Sätze nicht, § 225c ist nicht genannt. -/
theorem verfahrensverweis234b_beispiele :
    verfahrensverweis234b ⟨2026, 6, 1⟩ .p225dBis225m = some .besteht ∧ verfahrensverweis234b ⟨2026, 6, 1⟩ .p225jAbs2 = some .ausgeschlossen ∧
      verfahrensverweis234b ⟨2026, 6, 1⟩ .p225eAbs3Satz2 = some .ausgeschlossen ∧
      verfahrensverweis234b ⟨2026, 6, 1⟩ .p225c = some .nichtGeregelt := by decide

/-- Die Angaben des Prüfungsberichts in der Reihenfolge des Gesetzes, mit und ohne Ergebnis je Methode; Änderung am ersten Geltungstag und
    Annahme, die am Tag des Vollzugs zugeht. -/
theorem stichtage234b_grenzen :
    pruefangaben234b ⟨2026, 1, 1⟩ true =
        some [.erklaerungAngemessenheit, .methoden, .angemessenheitDerMethoden, .ergebnisJeMethode, .gewichtung, .bewertungsschwierigkeiten] ∧
      pruefangaben234b ⟨2026, 1, 1⟩ false = some [.erklaerungAngemessenheit, .methoden, .angemessenheitDerMethoden, .gewichtung, .bewertungsschwierigkeiten] ∧
      ausschlussDurchAenderung234b ⟨2007, 12, 15⟩ 3 3 .ja = some .besteht ∧ ausschlussDurchAenderung234b ⟨2007, 12, 14⟩ 3 3 .ja = none ∧
      annahmeRechtzeitig234b k26 ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none ⟨2026, 8, 10⟩ false none = some .ja := by decide +kernel

/-- Frühjahr 2020: Zugang am 1. März 2017, fällig am 2. Mai 2017: frühestens 1. März 2020 (Montag, 2. März), spätestens drei Jahre ab der Fälligkeit, 2. Mai 2020, mit den 40 Tagen am 12. Juni. -/
theorem verjaehrung234b_fruehjahr2020 :
    verjaehrungEnde234b (argKalender .offen) ⟨2017, 1, 1⟩ ⟨2017, 3, 1⟩ = some (.offen (tagNr 2020 3 2) (tagNr 2020 6 12)) := by decide +kernel

end AustrianLawLean.AktG.VerschmelzungGmbH234a
