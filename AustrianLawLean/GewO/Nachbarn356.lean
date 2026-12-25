import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.MuendlicheVerhandlung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Feststellung346

/-!
# Gewerbeordnung: Die Nachbarn im Anlagenverfahren (§§ 356, 356c, 357 und 358 GewO 1994)

Plant jemand nebenan eine Werkstatt oder ein Lokal, erfahren die Nachbarn davon durch Anschläge und im Internet. Wer nicht rechtzeitig Einwendungen erhebt, verliert seine Rechte als Partei (‚Präklusion‘). Rein
private Ansprüche (etwa aus einem Vertrag) gehören vor das Zivilgericht, auch der Anspruch aus § 364a ABGB (`ABGB/Nachbarrecht`). Bestreitet der Betreiber, überhaupt eine Genehmigung zu brauchen, kann er das feststellen lassen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 356 (`NOR40150291`) seit 29. Mai 2013, § 356c (`NOR12089037`) seit 1. Juli 1997,
§ 357 (`NOR12082623`) seit 19. März 1994, § 358 (`NOR40172646`) seit 10. Juli 2015. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 356 GewO 1994:**
  * § 356 Abs 1 Satz 1: „Wird eine mündliche Verhandlung anberaumt, so hat die Behörde Gegenstand, Zeit und Ort der Verhandlung sowie die Voraussetzungen zur Aufrechterhaltung der Parteistellung (§ 42 AVG) in folgender Weise bekannt zu geben:“
  * § 356 Abs 1 Z 1: „Kundmachung an der Amtstafel der Gemeinde (§ 41 AVG),“
  * § 356 Abs 1 Z 2: „Verlautbarung auf der Internetseite der Behörde,“
  * § 356 Abs 1 Z 3: „Anschlag auf dem Betriebsgrundstück und“
  * § 356 Abs 1 Z 4: „Anschlag in den der Betriebsanlage unmittelbar benachbarten Häusern.“
  * § 356 Abs 1 Schlussteil Satz 1: „Die Eigentümer der betroffenen Häuser haben derartige Anschläge in ihren Häusern zu dulden.“
  * § 356 Abs 1 Schlussteil Satz 2: „Statt durch Anschlag im Sinne der Z 3 und 4 kann die Bekanntgabe aus Gründen der Zweckmäßigkeit, Raschheit und Einfachheit durch persönliche Verständigung erfolgen.“
  * § 356 Abs 2: „Ist die Gefahr der Verletzung eines Kunst-, Betriebs- oder Geschäftsgeheimnisses im Sinne des § 40 AVG gegeben, so ist den Nachbarn die Teilnahme an der Besichtigung der Anlage nur mit Zustimmung des Genehmigungswerbers gestattet, doch ist ihr allfälliges Recht auf Parteiengehör zu wahren.“
  * § 356 Abs 3: „Im Verfahren betreffend die Vorschreibung anderer oder zusätzlicher Auflagen (§ 79 Abs. 1), im Verfahren betreffend die Genehmigung der Sanierung (§ 79 Abs. 3), im Verfahren betreffend die Aufhebung oder Abänderung von Auflagen (§ 79c Abs. 1), im Verfahren betreffend Abweichungen vom Genehmigungsbescheid einschließlich seiner Bestandteile (§ 79c Abs. 2), im Verfahren betreffend eine Betriebsübernahme (§ 79d), im Verfahren betreffend die Anpassung einer bereits genehmigten Betriebsanlage an eine Verordnung gemäß § 82 Abs. 1 (§ 82 Abs. 2), im Verfahren betreffend die Festlegung der von den Bestimmungen einer Verordnung gemäß § 82 Abs. 1 abweichenden Maßnahmen (§ 82 Abs. 3) und im Verfahren betreffend die Vorschreibung der über die Bestimmungen einer Verordnung gemäß § 82 Abs. 1 hinausgehenden Auflagen (§ 82 Abs. 4) haben jene Nachbarn Parteistellung, deren Parteistellung im Verfahren gemäß Abs. 1 aufrecht geblieben ist.“
  * § 356 Abs 4: „Nachbarn haben in den Verfahren betreffend die Aufhebung oder Abänderung von Auflagen (§ 79c Abs. 1), Abweichungen vom Genehmigungsbescheid einschließlich seiner Bestandteile (§ 79c Abs. 2) und Betriebsübernahme (§ 79d) auch insoweit Parteistellung, als damit neue oder größere nachteilige Wirkungen im Sinne des § 74 Abs. 2 verbunden sein können.“
* **§ 356c GewO 1994:**
  * § 356c Satz 1: „Liegen von mehr als 20 Personen im wesentlichen gleichgerichtete Einwendungen vor, so kann ihnen die Behörde den Auftrag erteilen, innerhalb einer gleichzeitig zu bestimmenden, angemessenen, mindestens aber zweiwöchigen Frist, einen gemeinsamen Zustellbevollmächtigten namhaft zu machen.“
  * § 356c Satz 2: „Kommen die Nachbarn diesem Auftrag nicht fristgerecht nach, so hat die Behörde von Amts wegen einen gemeinsamen Zustellbevollmächtigten zu bestellen.“
* **§ 357 GewO 1994:**
  * § 357 Satz 1: „Werden von Nachbarn privatrechtliche Einwendungen gegen die Anlage vorgebracht, so hat der Verhandlungsleiter auf eine Einigung hinzuwirken; die etwa herbeigeführte Einigung ist in der Niederschrift über die Verhandlung zu beurkunden.“
  * § 357 Satz 2: „Im übrigen ist der Nachbar mit solchen Vorbringen auf den Zivilrechtsweg zu verweisen.“
* **§ 358 GewO 1994:**
  * § 358 Abs 1 Satz 1: „Werden Umstände bekannt, die die Genehmigungspflicht einer Anlage im Sinne des § 74 begründen könnten, zieht aber der Inhaber der Anlage in Zweifel, daß die Voraussetzungen für die Genehmigungspflicht gegeben seien, so hat die Behörde auf Antrag des Inhabers der Anlage die Anlage oder das Vorhaben zu prüfen und durch Bescheid festzustellen, ob die Errichtung und der Betrieb der Anlage der Genehmigung bedürfen.“
  * § 358 Abs 1 Satz 2: „Ein Feststellungsbescheid ist jedoch nicht zu erlassen, wenn die Genehmigungspflicht der Anlage offenkundig ist.“
  * § 358 Abs 1 Satz 3: „Ergeben sich im Feststellungsverfahren Zweifel, ob dieses Bundesgesetz auf jene Tätigkeit anzuwenden ist, der die Anlage regelmäßig zu dienen bestimmt ist, so ist dieses Verfahren zu unterbrechen und ein Feststellungsverfahren gemäß § 348 durchzuführen.“
  * § 358 Abs 2: „Durch ein solches Verfahren zur Feststellung der Genehmigungspflicht wird späteren Feststellungen über Art und Umfang der möglichen Gefährdungen, Belästigungen, Beeinträchtigungen und nachteiligen Einwirkungen nicht vorgegriffen.“
  * § 358 Abs 3: „Abs. 1 ist sinngemäß anzuwenden, wenn der Inhaber einer gewerblichen Betriebsanlage die Feststellung beantragt, ob eine gemäß § 82 Abs. 1 erlassene Verordnung oder der Abschnitt 8a betreffend die Beherrschung der Gefahren schwerer Unfälle mit gefährlichen Stoffen auf seine Betriebsanlage anzuwenden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Die Parteistellung endet erst bei ordnungsgemäßer Kundmachung in der besonderen Form.** VwGH Ro 2019/04/0015 (ECLI:AT:VWGH:2023:RO2019040015.J01) und Ra 2024/04/0389 (ECLI:AT:VWGH:2025:RA2024040389.L01): grundsätzlich auf jede der in
  § 356 Abs 1 Z 2 bis 4 vorgesehenen Weisen, neben der Amtstafel (»doppelte« Kundmachung: Ra 2018/04/0198, ECLI:AT:VWGH:2020:RA2018040198.L01).
* **Ein Mangel schadet nur den davon Betroffenen.** VwGH Ra 2024/04/0389 (ECLI:AT:VWGH:2025:RA2024040389.L03): Wen er nicht trifft, der ist trotzdem präkludiert.
* **Die Anschläge dienen nicht dazu, Nachbarn weiter entfernter Häuser zu verständigen.** VwGH Ra 2024/04/0389 (ECLI:AT:VWGH:2025:RA2024040389.L02).
* **In den Folgeverfahren des § 356 Abs 3 sind nur Nachbarn Partei, deren Parteistellung aufrecht geblieben ist.** VwGH Ra 2025/04/0236 (ECLI:AT:VWGH:2026:RA2025040236.L02).
* **Das Verfahren nach § 358 gibt es nur auf Antrag des Inhabers.** VwGH Ro 2014/04/0044 (ECLI:AT:VWGH:2014:RO2014040044.J04) und 2010/04/0108 (ECLI:AT:VWGH:2012:2010040108.X04, ältere Fassung): weder von Amts wegen noch auf Antrag eines Nachbarn.
* **Bei offenkundiger Genehmigungspflicht wird der Antrag zurückgewiesen.** VwGH Ra 2015/04/0100 (ECLI:AT:VWGH:2015:RA2015040100.L01), auch für Änderungen nach § 81 (L02).

## Spannungen

Keine belegte.

## Befunde

* **Wer seine Parteistellung als Nachbar verloren hat, redet bei geänderten Auflagen, Abweichungen und Betriebsübernahme nur insoweit wieder mit, als neue oder größere nachteilige Wirkungen möglich sind** (`nachbar_besichtigung_und_folgeverfahren`).

## Annahmen

* Die persönliche Verständigung ersetzt nur die Anschläge (Z 3 und 4); ob sie einen Nachbarn erreicht hat, gibt der Aufrufer an.
* Ob ein Mangel der besonderen Form den Nachbarn überhaupt betroffen hat, entscheidet der Aufrufer (`mangelWirktSichAus`).
* Die Folge der Präklusion rechnet `AVG.MuendlicheVerhandlung.parteistellungBleibt`; ohne Anschlag an der Amtstafel ist die Kundmachung unwirksam.
* Die Namhaftmachung des Zustellbevollmächtigten ist eine Verfahrenshandlung der Partei; das Fristende rückt nach § 33 Abs 2 AVG.
* Im vereinfachten Verfahren nach § 359b gibt Abs 3 keine Antwort.

## Nicht modelliert

@nicht-modelliert 10007517/p358/abs2: Spätere Feststellungen zu Art und Umfang der Gefährdungen werden nicht vorweggenommen; gilt ohne Voraussetzung, nichts zu berechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 356, 356c, 357, 358 GewO 1994 | `parteistellung356`, `parteiImFolgeverfahren`, `feststellung358`

namespace AustrianLawLean.GewO.Nachbarn356

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.AVG.MuendlicheVerhandlung (Beteiligter Kundmachung parteistellungBleibt)

/-- Beginn der gelesenen Fassung des § 356. -/
def fassung356 : Datum := ⟨2013, 5, 29⟩
/-- Beginn der gelesenen Fassung des § 356c. -/
def fassung356c : Datum := ⟨1997, 7, 1⟩
/-- Beginn der gelesenen Fassung des § 357. -/
def fassung357 : Datum := ⟨1994, 3, 19⟩
/-- Beginn der gelesenen Fassung des § 358. -/
def fassung358 : Datum := ⟨2015, 7, 10⟩

/-! ## § 356 Abs 1: Die Bekanntgabe -/

/-- Wie die Verhandlung bekannt gemacht wurde. `persoenlichVerstaendigt`: der betroffene Nachbar wurde statt durch Anschlag persönlich verständigt. -/
structure Aushang where
  amtstafel : Bool
  internet : Bool
  anschlagBetriebsgrundstueck : Bool
  anschlagNachbarhaeuser : Bool
  persoenlichVerstaendigt : Bool

/-- Die vier Wege der Bekanntgabe. -/
inductive Weg where
  | amtstafel | internetseite | anschlagBetriebsgrundstueck | anschlagNachbarhaeuser
  deriving DecidableEq, Repr

/-- Die Wege, die fehlen. Alle vier kumulativ; die persönliche Verständigung ersetzt nur die beiden Anschläge.
    @key 10007517/p356/abs1/satz1
    @key 10007517/p356/abs1/z1
    @key 10007517/p356/abs1/z2
    @key 10007517/p356/abs1/z3
    @key 10007517/p356/abs1/z4
    @key 10007517/p356/abs1/s1/satz2 -/
def fehlendeWege (tag : Datum) (a : Aushang) : Option (List Weg) :=
  seit fassung356 tag <|
    (if a.amtstafel then [] else [.amtstafel]) ++
    (if a.internet then [] else [.internetseite]) ++
    (if a.anschlagBetriebsgrundstueck || a.persoenlichVerstaendigt then [] else [.anschlagBetriebsgrundstueck]) ++
    (if a.anschlagNachbarhaeuser || a.persoenlichVerstaendigt then [] else [.anschlagNachbarhaeuser])

/-- Was die Bekanntgabe enthalten muss. -/
inductive Inhalt where
  | gegenstand | zeit | ort | voraussetzungenDerParteistellung
  deriving DecidableEq, Repr

/-- @key 10007517/p356/abs1/satz1 -/
def fehlenderInhalt (tag : Datum) (vorhanden : List Inhalt) : Option (List Inhalt) :=
  seit fassung356 tag ([Inhalt.gegenstand, .zeit, .ort, .voraussetzungenDerParteistellung].filter fun i => !vorhanden.contains i)

/-- Müssen Hauseigentümer die Anschläge dulden?
    @key 10007517/p356/abs1/s1/satz1 -/
def anschlagZuDulden (tag : Datum) (eigentuemerEinesBetroffenenHauses : Bool) : Option (Aussage Bool) :=
  seit fassung356 tag <| if eigentuemerEinesBetroffenenHauses then .gilt true else .nichtGeregelt

/-- Ist die Kundmachung in der besonderen Form nach § 356 eingehalten (Internet und beide Anschläge oder persönliche Verständigung)? -/
def besondereFormEingehalten (a : Aushang) : Bool :=
  a.internet && (a.anschlagBetriebsgrundstueck || a.persoenlichVerstaendigt) && (a.anschlagNachbarhaeuser || a.persoenlichVerstaendigt)

/-- Die Kundmachung im Sinn des § 42 AVG: Amtstafel und besondere Form. -/
def kundmachung (amtstafel formEingehalten : Bool) : Kundmachung :=
  { nachArt41 := amtstafel, besondereFormVorgeschrieben := true, besondereFormEingehalten := formEingehalten }

/-- Behält der Nachbar die Parteistellung (§ 42 AVG)? Ein Mangel der besonderen Form nützt nur, wenn er den Nachbarn betroffen hat; bei offener Frage zählen beide Ergebnisse. -/
def parteistellung356 (tag : Datum) (a : Aushang) (mangelWirktSichAus : Wertung) (b : Beteiligter) (beginn : AustrianLawLean.AVG.Fristen.Tag) : Option Wertung :=
  seit fassung356 tag <|
    let streng := parteistellungBleibt (kundmachung a.amtstafel (besondereFormEingehalten a)) b beginn
    let nachsichtig := parteistellungBleibt (kundmachung a.amtstafel true) b beginn
    match mangelWirktSichAus with
    | .ja => streng
    | .nein => nachsichtig
    | .offen => if streng == nachsichtig then streng else .offen

/-! ## § 356 Abs 2 bis 4 -/

/-- Darf der Nachbar an der Besichtigung teilnehmen? Bei Gefahr für Kunst-, Betriebs- oder Geschäftsgeheimnisse nur mit Zustimmung des Werbers; das Parteiengehör bleibt gewahrt. Ohne Gefahr sagt der Absatz nichts.
    @key 10007517/p356/abs2 -/
def besichtigungGestattet (tag : Datum) (geheimnisgefahr : Wertung) (zustimmungDesWerbers : Bool) : Option (Aussage Wertung) :=
  seit fassung356 tag <|
    match geheimnisgefahr with
    | .nein => .nichtGeregelt
    | .ja => .gilt (Wertung.ofBool zustimmungDesWerbers)
    | .offen => .gilt (if zustimmungDesWerbers then .ja else .offen)

/-- Das Folgeverfahren. -/
inductive Folgeverfahren where
  | p79abs1 | p79abs3 | p79cabs1 | p79cabs2 | p79d | p82abs2 | p82abs3 | p82abs4
  | vereinfachtesVerfahren359b
  | anderes
  deriving DecidableEq, Repr

/-- Wie weit der Nachbar im Folgeverfahren Partei ist. -/
inductive Umfang where
  | keine
  /-- Im ganzen Folgeverfahren. -/
  | voll
  /-- Nur soweit neue oder größere nachteilige Wirkungen möglich sind. -/
  | insoweit
  | offen
  deriving DecidableEq, Repr

/-- Hat der Nachbar im Folgeverfahren Parteistellung? Wenn sie im Genehmigungsverfahren aufrecht geblieben ist; bei Änderung von Auflagen, Abweichungen und Betriebsübernahme auch, aber nur insoweit, als neue oder größere
    nachteilige Wirkungen möglich sind.
    @key 10007517/p356/abs3
    @key 10007517/p356/abs4 -/
def parteiImFolgeverfahren (tag : Datum) (v : Folgeverfahren) (imErstverfahrenAufrecht neueOderGroessereWirkungenMoeglich : Wertung) : Option (Aussage Umfang) :=
  seit fassung356 tag <|
    let nachErstverfahren : Umfang := match imErstverfahrenAufrecht with | .ja => .voll | .nein => .keine | .offen => .offen
    match v with
    | .p79abs1 | .p79abs3 | .p82abs2 | .p82abs3 | .p82abs4 => .gilt nachErstverfahren
    | .p79cabs1 | .p79cabs2 | .p79d =>
      .gilt (match imErstverfahrenAufrecht, neueOderGroessereWirkungenMoeglich with
        | .ja, _ => .voll
        | .nein, .ja => .insoweit
        | .nein, .nein => .keine
        | _, _ => .offen)
    | .vereinfachtesVerfahren359b | .anderes => .nichtGeregelt

/-! ## § 356c: Ein gemeinsamer Zustellbevollmächtigter -/

/-- Kann die Behörde den Auftrag erteilen? Bei im Wesentlichen gleichgerichteten Einwendungen von mehr als 20 Personen.
    @key 10007517/p356c/t1/satz1 -/
def zustellbevollmaechtigterAuftragbar (tag : Datum) (personen : Nat) (gleichgerichtet : Wertung) : Option Wertung :=
  seit fassung356c tag ((Wertung.ofBool (decide (20 < personen))).und gleichgerichtet)

/-- Ist die Frist zulässig? Angemessen und mindestens zwei Wochen.
    @key 10007517/p356c/t1/satz1 -/
def fristZulaessig (tag : Datum) (tage : Nat) (angemessen : Wertung) : Option Wertung :=
  seit fassung356c tag ((Wertung.ofBool (decide (14 ≤ tage))).und angemessen)

/-- Der Stand nach dem Auftrag. -/
inductive Bevollmaechtigtenstand where
  | namhaftGemacht | fristLaeuft | vonAmtsWegenBestellen
  deriving DecidableEq, Repr

/-- @key 10007517/p356c/t1/satz2 -/
def bevollmaechtigtenstand (tag fristEnde : Datum) (namhaftGemachtAm : Option Datum) : Option Bevollmaechtigtenstand :=
  seit fassung356c tag <|
    let ende := fristendeAvg33 fristEnde
    match namhaftGemachtAm with
    | some a => if Datum.le a ende then .namhaftGemacht else .vonAmtsWegenBestellen
    | none => if Datum.le tag ende then .fristLaeuft else .vonAmtsWegenBestellen

/-! ## § 357: Privatrechtliche Einwendungen -/

/-- Wie ein Vorbringen zu behandeln ist. -/
inductive Behandlung where
  /-- Einigung in der Niederschrift beurkunden. -/
  | einigungBeurkunden
  /-- Auf eine Einigung hinwirken; sonst auf den Zivilrechtsweg verweisen. -/
  | aufZivilrechtswegVerweisen
  | offen
  deriving DecidableEq, Repr

/-- @key 10007517/p357/t1/satz1
    @key 10007517/p357/t1/satz2 -/
def privatrechtlicheEinwendung (tag : Datum) (privatrechtlich : Wertung) (einigungErzielt : Bool) : Option (Aussage Behandlung) :=
  seit fassung357 tag <|
    match privatrechtlich with
    | .nein => .nichtGeregelt
    | .offen => .gilt .offen
    | .ja => .gilt (if einigungErzielt then .einigungBeurkunden else .aufZivilrechtswegVerweisen)

/-! ## § 358: Feststellung der Genehmigungspflicht -/

/-- Das Ergebnis eines Antrags nach § 358 Abs 1. -/
inductive Ergebnis358 where
  | feststellungsbescheid
  /-- Bei offenkundiger Genehmigungspflicht (Rechtsprechung: Antrag zurückweisen). -/
  | keinFeststellungsbescheid
  /-- Unterbrechen und Verfahren nach § 348. -/
  | unterbrechenUndVerfahren348
  | offen
  deriving DecidableEq, Repr

/-- Ohne Antrag des Inhabers oder ohne Zweifel und Umstände sagt der Absatz nichts. Zweifel an der Anwendbarkeit der Gewerbeordnung führen zur Unterbrechung.
    @key 10007517/p358/abs1/satz1
    @key 10007517/p358/abs1/satz2
    @key 10007517/p358/abs1/satz3 -/
def feststellung358 (tag : Datum) (antragDesInhabers : Bool) (umstaendeBekannt : Wertung) (inhaberBezweifelt : Bool) (genehmigungspflichtOffenkundig zweifelAnAnwendbarkeit : Wertung) :
    Option (Aussage Ergebnis358) :=
  seit fassung358 tag <|
    if !antragDesInhabers || !inhaberBezweifelt || umstaendeBekannt == .nein then .nichtGeregelt else
    .gilt (match genehmigungspflichtOffenkundig, zweifelAnAnwendbarkeit, umstaendeBekannt with
      | .ja, _, _ => .keinFeststellungsbescheid
      | .nein, .ja, .ja => .unterbrechenUndVerfahren348
      | .nein, .nein, .ja => .feststellungsbescheid
      | _, _, _ => .offen)

/-- Der Gegenstand einer Feststellung nach Abs 3. -/
inductive Gegenstand358 where
  | verordnungNach82 | abschnitt8aSchwereUnfaelle | anderer
  deriving DecidableEq, Repr

/-- Gilt Abs 1 sinngemäß, wenn der Inhaber feststellen lassen will, ob eine Verordnung nach § 82 Abs 1 oder der Abschnitt 8a gilt?
    @key 10007517/p358/abs3 -/
def abs1Sinngemaess (tag : Datum) (antragDesInhabers : Bool) (g : Gegenstand358) : Option (Aussage Bool) :=
  seit fassung358 tag <| if antragDesInhabers && g != .anderer then .gilt true else .nichtGeregelt

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩
private def voll : Aushang := ⟨true, true, true, true, false⟩
private def beginn : AustrianLawLean.AVG.Fristen.Tag := AustrianLawLean.AVG.Fristen.tagNr 2026 6 15
private def stumm : Beteiligter :=
  { bekannt := false, verstaendigtRechtzeitig := false, einwendung := .keine, projektErheblichGeaendert := false, nachtrag := .nein }

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem nachbarverfahren_vor_fassung_ohne_antwort :
    fehlendeWege ⟨2013, 5, 28⟩ voll = none ∧ abs1Sinngemaess ⟨2015, 7, 9⟩ true .verordnungNach82 = none ∧
    zustellbevollmaechtigterAuftragbar ⟨1997, 6, 30⟩ 25 .ja = none := by decide

/-- **Satz (Wege der Bekanntgabe):** Persönliche Verständigung ersetzt die Anschläge, nicht Internet oder Amtstafel. -/
theorem wege_faelle :
    fehlendeWege heute voll = some [] ∧ fehlendeWege heute ⟨true, true, false, false, true⟩ = some [] ∧
    fehlendeWege heute ⟨false, false, true, true, true⟩ = some [.amtstafel, .internetseite] ∧
    fehlendeWege heute ⟨true, true, false, true, false⟩ = some [.anschlagBetriebsgrundstueck] ∧
    fehlenderInhalt heute [.gegenstand, .zeit] = some [.ort, .voraussetzungenDerParteistellung] ∧
    anschlagZuDulden heute true = some (.gilt true) ∧ anschlagZuDulden heute false = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Präklusion):** Ordnungsgemäß kundgemacht verliert man die Parteistellung ohne Einwendungen, bei Mängeln nicht, die einen treffen; ohne Amtstafel immer nicht. -/
theorem praeklusion_faelle :
    parteistellung356 heute voll .ja stumm beginn = some .nein ∧
    parteistellung356 heute ⟨true, false, true, true, false⟩ .ja stumm beginn = some .ja ∧
    parteistellung356 heute ⟨true, false, true, true, false⟩ .nein stumm beginn = some .nein ∧
    parteistellung356 heute ⟨true, false, true, true, false⟩ .offen stumm beginn = some .offen ∧
    parteistellung356 heute ⟨false, true, true, true, false⟩ .nein stumm beginn = some .ja ∧
    parteistellung356 heute voll .ja { stumm with einwendung := .inVerhandlung } beginn = some .ja := by decide

/-- **Satz (Besichtigung und Folgeverfahren):** Aufrechte Parteistellung; bei § 79c und § 79d auch neue Wirkungen. -/
theorem nachbar_besichtigung_und_folgeverfahren :
    besichtigungGestattet heute .ja false = some (.gilt .nein) ∧ besichtigungGestattet heute .ja true = some (.gilt .ja) ∧
    besichtigungGestattet heute .offen false = some (.gilt .offen) ∧ besichtigungGestattet heute .nein false = some .nichtGeregelt ∧
    parteiImFolgeverfahren heute .p79abs1 .nein .ja = some (.gilt .keine) ∧ parteiImFolgeverfahren heute .p79abs3 .ja .nein = some (.gilt .voll) ∧
    parteiImFolgeverfahren heute .p82abs2 .ja .nein = some (.gilt .voll) ∧ parteiImFolgeverfahren heute .p82abs3 .offen .nein = some (.gilt .offen) ∧
    parteiImFolgeverfahren heute .p82abs4 .ja .nein = some (.gilt .voll) ∧
    parteiImFolgeverfahren heute .p79cabs1 .nein .ja = some (.gilt .insoweit) ∧ parteiImFolgeverfahren heute .p79cabs2 .nein .ja = some (.gilt .insoweit) ∧
    parteiImFolgeverfahren heute .p79cabs1 .ja .ja = some (.gilt .voll) ∧ parteiImFolgeverfahren heute .p79d .offen .ja = some (.gilt .offen) ∧
    parteiImFolgeverfahren heute .p79d .nein .nein = some (.gilt .keine) ∧
    parteiImFolgeverfahren heute .vereinfachtesVerfahren359b .ja .ja = some .nichtGeregelt ∧
    parteiImFolgeverfahren heute .anderes .ja .ja = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Zustellbevollmächtigter):** Mehr als 20, mindestens zwei Wochen, sonst von Amts wegen. -/
theorem zustell_faelle :
    zustellbevollmaechtigterAuftragbar heute 20 .ja = some .nein ∧ zustellbevollmaechtigterAuftragbar heute 21 .ja = some .ja ∧
    fristZulaessig heute 13 .ja = some .nein ∧ fristZulaessig heute 14 .ja = some .ja ∧
    bevollmaechtigtenstand ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ none = some .fristLaeuft ∧
    bevollmaechtigtenstand heute ⟨2026, 3, 16⟩ none = some .vonAmtsWegenBestellen ∧
    bevollmaechtigtenstand heute ⟨2026, 3, 16⟩ (some ⟨2026, 3, 16⟩) = some .namhaftGemacht ∧
    bevollmaechtigtenstand heute ⟨2026, 3, 16⟩ (some ⟨2026, 3, 17⟩) = some .vonAmtsWegenBestellen := by decide

/-- **Satz (private Einwendungen):** Einigung beurkunden oder auf den Zivilrechtsweg verweisen. -/
theorem privat_faelle :
    privatrechtlicheEinwendung heute .ja true = some (.gilt .einigungBeurkunden) ∧
    privatrechtlicheEinwendung heute .ja false = some (.gilt .aufZivilrechtswegVerweisen) ∧
    privatrechtlicheEinwendung heute .offen false = some (.gilt .offen) ∧ privatrechtlicheEinwendung heute .nein false = some .nichtGeregelt := by decide

/-- **Satz (§ 358):** Offenkundig kein Bescheid, Zweifel an der Anwendbarkeit Unterbrechung; ohne Antrag nichts. -/
theorem feststellung_faelle :
    feststellung358 heute true .ja true .nein .nein = some (.gilt .feststellungsbescheid) ∧
    feststellung358 heute true .ja true .ja .ja = some (.gilt .keinFeststellungsbescheid) ∧
    feststellung358 heute true .ja true .nein .ja = some (.gilt .unterbrechenUndVerfahren348) ∧
    feststellung358 heute true .ja true .offen .nein = some (.gilt .offen) ∧ feststellung358 heute true .ja true .offen .ja = some (.gilt .offen) ∧
    feststellung358 heute false .ja true .nein .nein = some .nichtGeregelt ∧ feststellung358 heute true .ja false .nein .nein = some .nichtGeregelt ∧
    feststellung358 heute true .nein true .nein .nein = some .nichtGeregelt ∧
    abs1Sinngemaess heute true .verordnungNach82 = some (.gilt true) ∧ abs1Sinngemaess heute true .abschnitt8aSchwereUnfaelle = some (.gilt true) ∧
    abs1Sinngemaess heute false .verordnungNach82 = some .nichtGeregelt := by decide

/-- **Satz (§ 358 und § 348):** Der Feststellungsantrag nach § 358 ist ein Anlass des § 348 (`Feststellung346`). -/
theorem anschluss_348 :
    Feststellung346.zuEntscheiden348 heute .feststellungsantragNach74 .ja = some (.gilt .ja) := by decide

set_option maxRecDepth 20000 in
/-- **Satz (letzter Tag, Anschlag, Zustimmung):** Am letzten Tag läuft die Frist noch; mit Zustimmung ist die offene Besichtigung erlaubt. -/
theorem bevollmaechtigter_frist_letzter_tag :
    bevollmaechtigtenstand ⟨2026, 3, 16⟩ ⟨2026, 3, 16⟩ none = some .fristLaeuft := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Inhalt und Besichtigung):** Ohne Angaben fehlen alle vier; mit Zustimmung ist auch bei offener Gefahr die Besichtigung erlaubt; ohne Anschlag an der Amtstafel bleibt die Parteistellung. -/
theorem inhalt_faelle :
    fehlenderInhalt ⟨2026, 12, 25⟩ [] = some [.gegenstand, .zeit, .ort, .voraussetzungenDerParteistellung] ∧
    besichtigungGestattet ⟨2026, 12, 25⟩ .offen true = some (.gilt .ja) ∧
    parteistellung356 ⟨2026, 12, 25⟩ ⟨false, true, true, true, false⟩ .ja stumm beginn = some .ja := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem nachbarverfahren_beginn_je_funktion :
    (∀ (a : Aushang), (fehlendeWege ⟨2013, 5, 29⟩ a).isSome = true ∧ fehlendeWege ⟨2013, 5, 28⟩ a = none) ∧
    (∀ (vorhanden : List Inhalt), (fehlenderInhalt ⟨2013, 5, 29⟩ vorhanden).isSome = true ∧ fehlenderInhalt ⟨2013, 5, 28⟩ vorhanden = none) ∧
    (∀ (eigentuemerEinesBetroffenenHauses : Bool), (anschlagZuDulden ⟨2013, 5, 29⟩ eigentuemerEinesBetroffenenHauses).isSome = true ∧ anschlagZuDulden ⟨2013, 5, 28⟩ eigentuemerEinesBetroffenenHauses = none) ∧
    (∀ (a : Aushang) (mangelWirktSichAus : Wertung) (b : Beteiligter) (beginn : AustrianLawLean.AVG.Fristen.Tag), (parteistellung356 ⟨2013, 5, 29⟩ a mangelWirktSichAus b beginn).isSome = true ∧ parteistellung356 ⟨2013, 5, 28⟩ a mangelWirktSichAus b beginn = none) ∧
    (∀ (geheimnisgefahr : Wertung) (zustimmungDesWerbers : Bool), (besichtigungGestattet ⟨2013, 5, 29⟩ geheimnisgefahr zustimmungDesWerbers).isSome = true ∧ besichtigungGestattet ⟨2013, 5, 28⟩ geheimnisgefahr zustimmungDesWerbers = none) ∧
    (∀ (v : Folgeverfahren) (imErstverfahrenAufrecht neueOderGroessereWirkungenMoeglich : Wertung), (parteiImFolgeverfahren ⟨2013, 5, 29⟩ v imErstverfahrenAufrecht neueOderGroessereWirkungenMoeglich).isSome = true ∧ parteiImFolgeverfahren ⟨2013, 5, 28⟩ v imErstverfahrenAufrecht neueOderGroessereWirkungenMoeglich = none) ∧
    (∀ (personen : Nat) (gleichgerichtet : Wertung), (zustellbevollmaechtigterAuftragbar ⟨1997, 7, 1⟩ personen gleichgerichtet).isSome = true ∧ zustellbevollmaechtigterAuftragbar ⟨1997, 6, 30⟩ personen gleichgerichtet = none) ∧
    (∀ (tage : Nat) (angemessen : Wertung), (fristZulaessig ⟨1997, 7, 1⟩ tage angemessen).isSome = true ∧ fristZulaessig ⟨1997, 6, 30⟩ tage angemessen = none) ∧
    (∀ (fristEnde : Datum) (namhaftGemachtAm : Option Datum), (bevollmaechtigtenstand ⟨1997, 7, 1⟩ fristEnde namhaftGemachtAm).isSome = true ∧ bevollmaechtigtenstand ⟨1997, 6, 30⟩ fristEnde namhaftGemachtAm = none) ∧
    (∀ (privatrechtlich : Wertung) (einigungErzielt : Bool), (privatrechtlicheEinwendung ⟨1994, 3, 19⟩ privatrechtlich einigungErzielt).isSome = true ∧ privatrechtlicheEinwendung ⟨1994, 3, 18⟩ privatrechtlich einigungErzielt = none) ∧
    (∀ (antragDesInhabers : Bool) (umstaendeBekannt : Wertung) (inhaberBezweifelt : Bool) (genehmigungspflichtOffenkundig zweifelAnAnwendbarkeit : Wertung), (feststellung358 ⟨2015, 7, 10⟩ antragDesInhabers umstaendeBekannt inhaberBezweifelt genehmigungspflichtOffenkundig zweifelAnAnwendbarkeit).isSome = true ∧ feststellung358 ⟨2015, 7, 9⟩ antragDesInhabers umstaendeBekannt inhaberBezweifelt genehmigungspflichtOffenkundig zweifelAnAnwendbarkeit = none) ∧
    (∀ (antragDesInhabers : Bool) (g : Gegenstand358), (abs1Sinngemaess ⟨2015, 7, 10⟩ antragDesInhabers g).isSome = true ∧ abs1Sinngemaess ⟨2015, 7, 9⟩ antragDesInhabers g = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Nachbarn356
