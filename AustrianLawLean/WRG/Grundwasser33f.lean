import AustrianLawLean.WRG.Abwasser33b

/-!
# Grundwasserprogramme und alte Kleinkläranlagen (§§ 33f, 33g WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 33f (`NOR40127549`), § 33g (`NOR40151487`); § 145 Abs 7 ist nur zitiert (nicht Teil dieses Pakets). § 33f gilt in dieser Fassung seit 31. März 2011, § 33g seit 19. Juni 2013.

Zitate:
* **§ 33f WRG:**
  * § 33f Abs 1: „Mit dem Ziel, eine Verschlechterung des Grundwasserzustandes in Grundwasserkörpern zu verhindern sowie Grundwasserkörper zu verbessern, hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit Verordnung den allgemeinen Rahmen für jene jedenfalls freiwillig zu setzenden Maßnahmen festzulegen, aus denen der Landeshauptmann erforderlichenfalls bei Erlassung der konkreten Programme (Abs. 4) zu wählen hat.“
  * § 33f Abs 2 Satz 1: „Der Landeshauptmann hat unter Heranziehung aller ihm zur Verfügung stehenden Daten entsprechend den Vorgaben des § 30c Abs. 2 Z 1 und 2 jene Grundwasserkörper, in denen ein nach § 30c Abs. 2 Z 1 und 2 festgelegter Schwellenwert nicht nur vorübergehend überschritten wird, abzugrenzen und in einem Verzeichnis als Beobachtungs- und voraussichtliche Maßnahmengebiete evident zu halten.“
  * § 33f Abs 2 Satz 2: „Er hat, sofern dies auf Grund der vorhandenen Informationen möglich ist, Grundwasserkörper auf Teile von Grundwasserkörpern einzugrenzen.“
  * § 33f Abs 3: „Entsprechend der stufenweisen Ausweisung hat der Landeshauptmann für Beobachtungs- und voraussichtliche Maßnahmengebiete durch Verordnung anzuordnen, dass jedermann, durch dessen Handlungen oder Unterlassungen die festgestellten Schadstoffe in das Grundwasser gelangen können, verpflichtet ist, in zumutbarem und erforderlichem Umfang seine Anlagen zu überprüfen sowie bestimmte Aufzeichnungen über den Anfall und die Verwendung von Stoffen, in denen diese enthalten sind, zu führen, wenn die Ursache der Schwellenwertüberschreitung anders nicht oder nur mit unverhältnismäßigem Aufwand feststellbar ist.“
  * § 33f Abs 4: „Für voraussichtliche Maßnahmengebiete hat der Landeshauptmann mit Verordnung entsprechend den Vorgaben des Abs. 1 jene konkreten Maßnahmen bekannt zu geben, welche voraussichtlich zur Verbesserung der Qualität des Grundwassers erforderlich sein werden, sofern auf Grund der Erhebungen nach Abs. 3 eine Behebung der Schwellenwertüberschreitungen nicht nach anderen Bestimmungen dieses Bundesgesetzes durch Anordnung von Maßnahmen gegenüber dem festgestellten Verursacher erfolgt.“
  * § 33f Abs 5 Satz 1: „Innerhalb von drei Jahren ab Kundmachung der Verordnung nach Abs. 4 können im voraussichtlichen Maßnahmengebiet liegende Grundstücke dem Landeshauptmann primär vom Betroffenen gemeldet werden.“
  * § 33f Abs 5 Satz 2: „Dabei ist zu belegen, dass bereits seit dem der Meldung vorangegangenen Jahr auf den betroffenen Grundstücken entweder Maßnahmen im Einklang mit den vom Landeshauptmann vorgeschlagenen freiwilligen Maßnahmen gesetzt werden oder dass von Maßnahmen und Anlagen auf den betroffenen Grundstücken die in Betracht kommenden Auswirkungen auf das Grundwasser nicht ausgehen.“
  * § 33f Abs 5 Satz 3: „Der Landeshauptmann hat in der Verordnung auf diese Möglichkeit sowie den Ort und die Zeiträume, während denen diese Meldung vorgenommen werden kann, hinzuweisen.“
  * § 33f Abs 5 Satz 4: „Die derart ordnungsgemäß gemeldeten Grundstücke sind im jeweiligen Umfang der erfassten Maßnahmen von einer Verordnung nach Abs. 6 nicht zu erfassen.“
  * § 33f Abs 5 Satz 5: „Dies gilt auch für Grundstücke, für die dem Landeshauptmann dieser Beleg auf andere geeignete Weise zur Kenntnis gebracht wurde.“
  * § 33f Abs 6 Satz 1: „Nach Maßgabe des Abs. 5 hat der Landeshauptmann mit Verordnung aus den angekündigten Nutzungsbeschränkungen oder Reinhaltemaßnahmen jene zu verfügen, die sich als erforderlich erweisen, um die Belastung des Grundwassers unter den Schwellenwert zu senken.“
  * § 33f Abs 6 Satz 2: „Vor Erlassung einer derartigen Verordnung sind die Landes-Landwirtschaftskammer und die Landes-Wirtschaftskammer zu hören.“
  * § 33f Abs 6 Satz 3: „Wenn der Landeshauptmann davon Kenntnis erlangt, dass Maßnahmen nicht mehr entsprechend Abs. 5 gesetzt werden, so sind die davon betroffenen Grundstücke im jeweiligen Umfang von der Verordnung auch nachträglich zu erfassen.“
  * § 33f Abs 6 Satz 4: „Eine solche Verordnung ist außer Kraft zu setzen, wenn der für ihre Erlassung maßgebliche Schwellenwert ein Jahr lang unterschritten wird.“
  * § 33f Abs 7: „Allfällig notwendige Anpassungen der in einer Verordnung gemäß Abs. 4 bekannt gegebenen Maßnahmen haben entsprechend den Vorgaben der Absätze 4 bis 6 zu erfolgen.“
  * § 33f Abs 8 Satz 1: „Weitergehende Anordnungen nach anderen Bestimmungen dieses Bundesgesetzes oder der darauf gestützten Verordnungen bleiben unberührt.“
  * § 33f Abs 8 Satz 2: „Desgleichen werden bestehende Regelungen im Sinne der §§ 34 und 35 durch weitergehende Anordnungen gemäß Abs. 6 nicht berührt.“
* **§ 33g WRG:**
  * § 33g Abs 1 Satz 1: „Eine Einleitung von kommunalem (häuslichem) Abwasser aus Abwasserreinigungsanlagen in ein Oberflächengewässer oder in den Untergrund (Versickerung) ist nach Maßgabe einer allenfalls bestehenden sonstigen Bewilligung von der Bewilligungspflicht nach § 32 ausgenommen, wenn die Abwasserreinigungsanlage am 1. Juli 1990 bestanden hat sowie ordnungsgemäß betrieben und instand gehalten wird und“
  * § 33g Abs 1 Z 1: „mit einer maximalen täglichen Schmutzfracht von nicht größer als 10 EW 60 belastet wird oder“
  * § 33g Abs 1 Z 2: „mit einer maximalen täglichen Schmutzfracht von größer als 10 EW 60 bis nicht größer als 50 EW 60 belastet wird und nach verlässlichen konkreten Planungen und Rechtsvorschriften der Gemeinde eines Verbandes oder des Landes der Anschluss an eine öffentliche Kanalisation zu erwarten ist.“
  * § 33g Abs 1 Schlussteil Satz 1: „Diese Ausnahme endet, sofern die Frist nicht durch Verordnung nach Abs. 2 verlängert wird, am 31. Dezember 2005, längstens aber mit In-Kraft-Treten einer Maßnahmenverordnung gemäß § 33f für das betroffene Grundwassergebiet.“
  * § 33g Abs 1 Schlussteil Satz 2: „Auf eine solche Einleitung findet § 33c keine Anwendung.“
  * § 33g Abs 1 Schlussteil Satz 3: „Bei der Auflassung einer solchen Einleitung sind die zur Vermeidung von Gewässerverunreinigungen erforderlichen Maßnahmen zu treffen.“
  * § 33g Abs 1 Schlussteil Satz 4: „Eine derartige Anlage ist der Behörde zu melden.“
  * § 33g Abs 1 Schlussteil Satz 5: „§ 12b Abs. 2 gilt sinngemäß.“
  * § 33g Abs 2 Satz 1: „Der Landeshauptmann kann mit Verordnung die Ausnahme von der Bewilligungspflicht für Einleitungen gemäß Abs. 1“
  * § 33g Abs 2 Z 1: „in einem geschlossenen Siedlungsgebiet, in dem häusliche Abwässer mit einer maximalen täglichen Schmutzfracht von insgesamt weniger als 2 000 EW 60 anfallen und nach verlässlichen konkreten Planungen und Rechtsvorschriften der Gemeinde eines Verbandes oder des Landes der Anschluss an eine öffentliche Kanalisation zu erwarten ist oder“
  * § 33g Abs 2 Z 2: „außerhalb von geschlossenen Siedlungsgebieten“
  * § 33g Abs 2 Schlussteil Satz 1: „bis längstens 22. Dezember 2021 verlängern, wenn auf Grund der Ergebnisse der Bestandsaufnahme (§ 55d) die Verwirklichung der Umweltziele gemäß § 30a, c und d nicht gefährdet wird.“
  * § 33g Abs 2 Schlussteil Satz 2: „Ist der Anschluss an eine öffentliche Kanalisation vor Ablauf der in Abs. 1 und in diesem Absatz genannten Fristen möglich, endet die Ausnahme von der Bewilligungspflicht, sobald diese Anschlussmöglichkeit besteht.“
  * § 33g Abs 2 Schlussteil Satz 3: „Ein derartiger Verordnungsentwurf sowie die dafür maßgeblichen rechtlichen und fachlichen Grundlagen sind dem Bundesministerium für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft sechs Monate vor Erlassung zur Kenntnis zu bringen.“
  * § 33g Abs 3 Satz 1: „Indirekteinleiter (§ 32b), für die mit 1. Juli 1990 eine Bewilligungspflicht neu eingeführt wurde, gelten als bewilligt, wenn sie den für sie sonst geltenden Vorschriften gemäß betrieben werden.“
  * § 33g Abs 3 Satz 2: „§ 33c findet mit der Maßgabe Anwendung, daß die in § 33c Abs. 2 sowie die nach § 33c Abs. 1 bestimmten Fristen nicht vor dem 1. Juli 1993 zu laufen beginnen.“
  * § 33g Abs 3 Satz 3: „Die Bewilligung endet am 31. Dezember 2002.“
* **§ 145 WRG** (`NOR40208955`):
  * § 145 Abs 7 Satz 1: „Für bei In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 109/2001 bereits bestehende Abwasserreinigungsanlagen mit Ableitung oder Versickerung kommunaler Abwässer mit einem maximalen täglichen Schmutzwasseranfall von kleiner oder gleich 10 EW60, die am 1. Juli 1990 bestanden haben und nachweislich ordnungsgemäß betrieben und instand gehalten werden, gilt die Regelung des § 33g Abs. 1 idF BGBl. I Nr. 109/2001, auch wenn sie außerhalb eines Gebietes liegen, für das nach verlässlichen konkreten Rechtsvorschriften der Gemeinde, eines Verbandes oder des Landes der Anschluss an eine öffentliche Kanalisation zu erwarten ist.“
  * § 145 Abs 7 Satz 2: „Auf alle Anlagen kleiner oder gleich 10 EW60 findet auch die Bestimmung über die Meldepflicht keine Anwendung.“
  * § 145 Abs 7 Satz 3: „Bestehende wasserrechtliche Bewilligungen gemäß § 32 leben nach Ablauf der in § 33g Abs. 1 genannten Frist wieder auf, sofern sie zu diesem Zeitpunkt noch nicht abgelaufen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH Norm „WRG 1959 §33f“ (0 Treffer), „WRG 1959 §33g“ (21, die ersten zehn gelesen), nur Rechtssätze; OGH/Justiz Norm „WRG §33f“ und „§33g“ je 0 Treffer; LVwG Norm „WRG 1959 §33g“ (4 Treffer, nur die Kopfdaten gesehen). VfGH nicht abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 2004/07/0183 (6. 7. 2006), § 33g Abs 1 (AT:VWGH:2006:2004070183.X02):** »Das Bestehen einer "sonstigen Bewilligung" ist keine notwendige Voraussetzung, dass gemäß § 33g Abs 1 WRG 1959 eine Abwasserreinigungsanlage bzw. Einleitung von der Bewilligungspflicht nach § 32 legcit ausgenommen ist.« Passt zur Eingabe `voraussetzungen`, die eine sonstige Bewilligung nicht verlangt (ältere Fassung des § 33g Abs 1, BGBl. I Nr. 109/2001).
* **VwGH 2004/07/0052 (7. 7. 2005), § 33g Abs 1 lit c (AT:VWGH:2005:2004070052.X01):** »Entscheidend dafür ist aber, ob die Abwasserreinigungsanlagen "ordnungsgemäß betrieben und in Stand gehalten" wurden. Dieses Tatbestandsmerkmal setzt jedenfalls voraus, dass die Anlage (nach einer allfälligen Betriebsvorschrift) in technisch einwandfreier Weise entsprechend einer allenfalls bestehenden behördlichen Bewilligung betrieben wird.« Begriff „ordnungsgemäß“; im Modell Teil der Wertung `ordnungsgemaess` (ältere Fassung).
* **VwGH 2004/07/0178 (7. 7. 2005), § 33g Abs 1 lit c (AT:VWGH:2005:2004070178.X03):** »Das in § 33g Abs. 1 lit. c WRG 1959 normierte Tatbestandsmerkmal, "wenn die Abwasserreinigungsanlage ordnungsgemäß betrieben (....) wird", setzt nicht nur voraus, dass die Anlage (nach einer allfälligen Betriebsvorschrift) in technisch einwandfreier Weise und entsprechend der bestehenden behördlichen Bewilligung betrieben wird, sondern auch, dass dem Betrieb kein sonstiges rechtliches Hindernis - wie etwa die rechtswirksame Weigerung eines Grundstückseigentümers, dessen Grundstück von der Anlage in Anspruch genommen wird, die Inanspruchnahme seines Grundstückes weiter zu erlauben - entgegensteht.« Auch rechtliche Hindernisse (etwa ein verweigerter Grund) zählen; Teil derselben Wertung.
* **VwGH 2002/07/0151 (31. 3. 2005), § 145 Abs 7 (AT:VWGH:2005:2002070151.X01):** »Die fehlende Zustimmung des Eigentümers eines von der Anlage betroffenen Grundstückes für eine Ableitung der Abwässer nach dem Ende der ursprünglichen Bewilligungsdauer, stellt - ebenso wie für eine Wiederverleihung eines Wasserbenutzungsrechtes, für die die Vorschriften der §§ 11 ff WRG 1959 über die bei der Erteilung von wasserrechtlichen Bewilligungen zu beobachtende Berücksichtigung fremder Rechte uneingeschränkt Anwendung zu finden haben - ein Hindernis für die Inanspruchnahme des Ausnahmetatbestandes nach § 33g Abs. 1 iVm § 145 Abs. 7 WRG 1959 und somit für eine Verlängerung der Gültigkeitsdauer der erteilten wasserrechtlichen Bewilligung dar.« Zur Verlängerung alter Bewilligungen nach § 145 Abs 7; im Modell nicht berechnet.

## Annahmen

* Ob ein Schwellenwert nach § 30c Abs 2 überschritten ist (§ 33f Abs 2), ist Eingabe; die Ziele für das Grundwasser behandelt `WRG.Gewaesserziele30`.
* Die Dreijahresfrist des § 33f Abs 5 ist eine Frist ab der Kundmachung; ob § 33 AVG oder Art 5 EuFrÜb gilt, ist offen (`WRG.Abwasser33b.fristHandlungCovidOffen`).
* Die Ausnahme des § 33g Abs 1 endet spätestens am 22. Dezember 2021: Die Verlängerung nach Abs 2 reicht nicht weiter. Für Stichtage danach rechnet das Modell daher ohne Rücksicht auf die Fassung mit ‚beendet‘; für Stichtage vor dem 19. Juni 2013 rechnet es nicht.

## Befunde

* **Befund in Alltagssprache (`wrg_kleinklaeranlage_heute`):** Die frühere Ausnahme von der Bewilligung für alte häusliche Kleinkläranlagen gibt es nicht mehr: Sie ist spätestens seit 23. Dezember 2021 ausgelaufen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 33f Abs 5 Satz 2 verlangt den Beleg, dass seit dem der Meldung vorangegangenen Jahr entweder Maßnahmen gesetzt werden oder von den Anlagen keine Auswirkungen ausgehen. Ob ‚seit‘ auch die zweite Möglichkeit erfasst und ob ein volles Jahr oder das vorangegangene Kalenderjahr gemeint ist, sagt der Text nicht. Das Modell rechnet ein volles Jahr als ausreichend, ein Beginn erst im Jahr der Meldung als zu spät, dazwischen offen.

## Nicht modelliert

* @nicht-modelliert p33f/abs1: Verordnungsauftrag an den Bundesminister (Rahmen freiwilliger Maßnahmen)
* @nicht-modelliert p33f/abs2/satz2: Eingrenzung auf Teile von Grundwasserkörpern, abhängig von den vorhandenen Daten
* @nicht-modelliert p33f/abs4: Verordnungsauftrag zu den voraussichtlich nötigen Maßnahmen
* @nicht-modelliert p33f/abs5/satz3: Hinweispflicht in der Verordnung
* @nicht-modelliert p33f/abs6/satz1: Auftrag, die erforderlichen Maßnahmen zu verfügen (Verordnungsinhalt)
* @nicht-modelliert p33f/abs7: Anpassung der Verordnung nach denselben Regeln
* @nicht-modelliert p33f/abs8/satz1: weitergehende Anordnungen bleiben unberührt, ohne eigene Voraussetzung
* @nicht-modelliert p33f/abs8/satz2: Regelungen nach §§ 34, 35 bleiben unberührt, ohne eigene Voraussetzung
* @nicht-modelliert p33f/abs8/satz3: Vermerk über den aufgehobenen Abs 9
* @nicht-modelliert p33g/abs1/s1/satz3: Maßnahmen bei der Auflassung, allein nach Erforderlichkeit
* @nicht-modelliert p33g/abs1/s1/satz5: sinngemäße Geltung des § 12b Abs 2
* @nicht-modelliert p33g/abs2/s1/satz3: Kenntnisbringen des Verordnungsentwurfs, Verfahren der Verordnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33f, 33g WRG: Grundwasserprogramme mit Meldung der Grundstücke, alte Kleinkläranlagen und Indirekteinleiter | `wrg_kleinklaeranlage_heute`, `wrg_meldefrist33f_grenzen`

namespace AustrianLawLean.WRG.Grundwasser33f

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Abwasser33b (fristHandlungCovidOffen)

/-! ## § 33f -/

/-- § 33f Abs 2 Satz 1: Ein Grundwasserkörper ist als Beobachtungs- oder voraussichtliches Maßnahmengebiet abzugrenzen, wenn ein Schwellenwert nicht nur vorübergehend überschritten wird.
    @key p33f/abs2/satz1 -/
def abgrenzungGeboten (ueberschritten nurVoruebergehend : Wertung) : Wertung := ueberschritten.und nurVoruebergehend.nicht

/-- § 33f Abs 3: Durch Verordnung sind Prüf- und Aufzeichnungspflichten für alle anzuordnen, durch deren Handeln die Schadstoffe ins Grundwasser gelangen können, wenn die Ursache anders nicht oder nur mit unverhältnismäßigem Aufwand feststellbar ist.
    @key p33f/abs3 -/
def pruefpflichtAnzuordnen (schadstoffeKoennenGelangen andersNichtFeststellbar : Wertung) : Wertung :=
  schadstoffeKoennenGelangen.und andersNichtFeststellbar

/-- § 33f Abs 5 Satz 1: Meldung des Grundstücks binnen drei Jahren ab Kundmachung der Verordnung. Vor dem 31. März 2011 rechnet das Modell nicht.
    @key p33f/abs5/satz1 -/
def meldungRechtzeitig (kundmachung meldung : Datum) : Wertung :=
  if Datum.lt kundmachung ⟨2011, 3, 31⟩ then .offen
  else fristHandlungCovidOffen kundmachung (kundmachung.plusJahre 3) meldung

/-- § 33f Abs 5 Satz 2: Beleg, dass seit dem der Meldung vorangegangenen Jahr Maßnahmen nach den Vorschlägen gesetzt werden oder von den Anlagen keine Auswirkungen ausgehen. `seit` ist der Beginn der Maßnahmen, `none`: keine.
    @key p33f/abs5/satz2 -/
def belegTraegt (seit : Option Datum) (meldung : Datum) (keineAuswirkungen : Wertung) : Wertung :=
  keineAuswirkungen.oder (match seit with
    | none => .nein
    | some s =>
        if Datum.le (s.plusJahre 1) meldung then .ja
        else if Datum.lt ⟨meldung.jahr - 1, 12, 31⟩ s then .nein
        else .offen)

/-- Ob das Grundstück von der Verordnung nach Abs 6 erfasst wird. -/
inductive Erfassung where
  | nichtZuErfassen
  | zuErfassen
  | offen
  deriving DecidableEq, Repr

/-- Womit der Beleg nach § 33f Abs 5 Satz 2 geführt wurde. -/
inductive Belegart where
  /-- Maßnahmen nach den Vorschlägen. -/
  | massnahmen
  /-- Von den Anlagen gehen keine Auswirkungen aus. -/
  | keineAuswirkungen
  | unbekannt
  deriving DecidableEq, Repr

/-- § 33f Abs 5 Satz 4 und 5 und Abs 6 Satz 3: Ordnungsgemäß gemeldete oder auf andere geeignete Weise belegte Grundstücke sind im Umfang der Maßnahmen nicht zu erfassen; werden die Maßnahmen nicht mehr gesetzt, sind sie nachträglich zu erfassen.
    `massnahmenWeiterGesetzt` zählt nur beim Maßnahmen-Beleg: Wer belegt hat, dass keine Auswirkungen ausgehen, hat keine Maßnahmen zu setzen.
    @key p33f/abs5/satz4
    @key p33f/abs5/satz5
    @key p33f/abs6/satz3 -/
def erfassung (ordnungsgemaessGemeldet andersBelegt : Wertung) (art : Belegart) (massnahmenWeiterGesetzt : Wertung) : Erfassung :=
  let ohneMassnahmen : Erfassung := match ordnungsgemaessGemeldet.oder andersBelegt with
    | .ja => .nichtZuErfassen
    | .nein => .zuErfassen
    | .offen => .offen
  let mitMassnahmen : Erfassung := match ordnungsgemaessGemeldet.oder andersBelegt, massnahmenWeiterGesetzt with
    | _, .nein => .zuErfassen
    | .nein, _ => .zuErfassen
    | .ja, .ja => .nichtZuErfassen
    | _, _ => .offen
  match art with
  | .keineAuswirkungen => ohneMassnahmen
  | .massnahmen => mitMassnahmen
  | .unbekannt => if ohneMassnahmen = mitMassnahmen then ohneMassnahmen else .offen

/-- § 33f Abs 6 Satz 2: Vor der Verordnung sind die Landes-Landwirtschaftskammer und die Landes-Wirtschaftskammer zu hören.
    @key p33f/abs6/satz2 -/
def anhoerungErfuellt (landwirtschaftskammer wirtschaftskammer : Bool) : Bool := landwirtschaftskammer && wirtschaftskammer

/-- § 33f Abs 6 Satz 4: Die Verordnung ist außer Kraft zu setzen, wenn der Schwellenwert ein Jahr lang unterschritten wird. `seit` ist der erste Tag des ununterbrochenen Unterschreitens; am Tag davor, an dem das Jahr endet, offen.
    @key p33f/abs6/satz4 -/
def ausserKraftZuSetzen (seit stichtag : Datum) : Wertung :=
  if Datum.le (seit.plusJahre 1) stichtag then .ja
  else if stichtag = (seit.plusJahre 1).vortag then .offen
  else .nein

/-! ## § 33g -/

/-- Die Verlängerung nach § 33g Abs 2 durch den Landeshauptmann. -/
inductive Verlaengerung where
  | keineVerordnung
  | bis (ende : Datum)
  | unbekannt
  deriving DecidableEq, Repr

/-- Ergebnis zur Bewilligungsfreiheit nach § 33g. -/
inductive Ausnahme where
  | besteht
  | beendet
  /-- Die Voraussetzungen der Ausnahme fehlen. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- Die spätestmögliche Verlängerung nach § 33g Abs 2. -/
def laengstens : Datum := ⟨2021, 12, 22⟩

/-- Die Voraussetzungen der Ausnahme für kommunales Abwasser (§ 33g Abs 1): Anlage am 1. Juli 1990, ordnungsgemäß betrieben, bis 10 EW60, oder über 10 bis 50 EW60 mit erwartetem Kanalanschluss. Schmutzfracht in Zehntel EW60.
    @key p33g/abs1/satz1
    @key p33g/abs1/z1
    @key p33g/abs1/z2 -/
def voraussetzungenKleinanlage (amErstenJuli1990 : Bool) (ordnungsgemaess : Wertung) (zehntelEw : Nat) (anschlussErwartet : Wertung) : Wertung :=
  (Wertung.ofBool amErstenJuli1990).und (ordnungsgemaess.und (if zehntelEw ≤ 100 then .ja else if zehntelEw ≤ 500 then anschlussErwartet else .nein))

/-- Die Voraussetzungen der Verlängerung durch Verordnung (Abs 2): in einem geschlossenen Siedlungsgebiet mit weniger als 2 000 EW60 und erwartetem Anschluss oder außerhalb geschlossener Siedlungsgebiete, und die Umweltziele sind nicht gefährdet.
    @key p33g/abs2/satz1
    @key p33g/abs2/z1
    @key p33g/abs2/z2
    @key p33g/abs2/s1/satz1 -/
def verlaengerbar (geschlossenesSiedlungsgebiet : Bool) (ewGebiet : Nat) (anschlussErwartet zieleNichtGefaehrdet : Wertung) : Wertung :=
  (if geschlossenesSiedlungsgebiet then (Wertung.ofBool (decide (ewGebiet < 2000))).und anschlussErwartet else .ja).und zieleNichtGefaehrdet

/-- Wann die Ausnahme endet. Ohne Verordnung am 31. Dezember 2005, mit Verordnung bis zum verlängerten Tag, höchstens 22. Dezember 2021; früher mit dem Inkrafttreten einer Maßnahmenverordnung nach § 33f oder wenn ein Anschluss möglich ist.
    `none`: nicht bestimmbar.
    @key p33g/abs1/s1/satz1
    @key p33g/abs2/s1/satz2 -/
def ausnahmeEnde (v : Verlaengerung) (massnahmenverordnungAb anschlussMoeglichAb : Option Datum) : Option Datum :=
  let fristende : Option Datum := match v with
    | .keineVerordnung => some ⟨2005, 12, 31⟩
    | .bis d => some (if Datum.lt laengstens d then laengstens else d)
    | .unbekannt => none
  let frueher (a : Option Datum) (b : Option Datum) : Option Datum := match a, b with
    | some x, some y => some (if Datum.le y.vortag x then y.vortag else x)
    | some x, none => some x
    | none, _ => none
  frueher (frueher fristende massnahmenverordnungAb) anschlussMoeglichAb

/-- § 33g Abs 1 und 2: Besteht die Ausnahme am Stichtag? Nach dem 22. Dezember 2021 nie mehr; vor dem 19. Juni 2013 rechnet das Modell nicht. -/
def ausnahmeAm (stichtag : Datum) (voraussetzungen : Wertung) (v : Verlaengerung) (massnahmenverordnungAb anschlussMoeglichAb : Option Datum) : Ausnahme :=
  if Datum.lt laengstens stichtag then .beendet
  else match voraussetzungen with
    | .nein => .nichtErfasst
    | w =>
        if Datum.lt stichtag ⟨2013, 6, 19⟩ then .offen
        else match ausnahmeEnde v massnahmenverordnungAb anschlussMoeglichAb with
          | none => .offen
          | some e => if Datum.lt e stichtag then .beendet else if w = .ja then .besteht else .offen

/-- § 33g Abs 1 Schlussteil Satz 4 mit § 145 Abs 7 Satz 2, nur für Anlagen der Ausnahme (bis 50 EW60): über 10 EW60 ist zu melden, bis 10 EW60 nicht.
    Über 50 EW60 (`none`) regelt der Satz nichts, weil die Anlage nicht unter die Ausnahme fällt.
    @key p33g/abs1/s1/satz4 -/
def meldepflichtAusgenommen (zehntelEw : Nat) : Option Bool :=
  if zehntelEw ≤ 100 then some false else if zehntelEw ≤ 500 then some true else none

/-- § 33g Abs 1 Schlussteil Satz 2: § 33c ist auf eine solche Einleitung nicht anzuwenden.
    @key p33g/abs1/s1/satz2 -/
def sanierung33cAnzuwenden (ausnahmeBesteht : Wertung) : Wertung := ausnahmeBesteht.nicht

/-- § 33g Abs 3 Satz 1 und 3: Indirekteinleiter mit am 1. Juli 1990 neu eingeführter Bewilligungspflicht gelten als bewilligt, wenn sie den Vorschriften gemäß betrieben werden; Ende 31. Dezember 2002.
    @key p33g/abs3/satz1
    @key p33g/abs3/satz3 -/
def indirekteinleiterBewilligt (neuePflicht1990 : Bool) (vorschriftsgemaess : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt ⟨2002, 12, 31⟩ stichtag then .nein
  else if Datum.lt stichtag ⟨1990, 7, 1⟩ then .offen
  else (Wertung.ofBool neuePflicht1990).und vorschriftsgemaess

/-- § 33g Abs 3 Satz 2: Für sie beginnen die Fristen nach § 33c nicht vor dem 1. Juli 1993 zu laufen.
    @key p33g/abs3/satz2 -/
def fristBeginnIndirekt (beginn : Datum) : Datum := if Datum.lt beginn ⟨1993, 7, 1⟩ then ⟨1993, 7, 1⟩ else beginn

/-! ## Sätze -/

/-- Heute gibt es die Ausnahme nicht mehr, welche Angaben auch immer. -/
theorem wrg_kleinklaeranlage_heute (stichtag : Datum) (h : Datum.lt laengstens stichtag = true) (w : Wertung) (v : Verlaengerung) (m a : Option Datum) :
    ausnahmeAm stichtag w v m a = .beendet := by
  simp [ausnahmeAm, h]

/-- Grenzen der Ausnahme: am letzten Tag besteht sie, am nächsten nicht; die Verlängerung geht nie über den 22. Dezember 2021; Anschluss und Maßnahmenverordnung beenden früher. -/
theorem wrg_ausnahme33g_grenzen :
    ausnahmeAm ⟨2021, 12, 22⟩ .ja (.bis ⟨2025, 1, 1⟩) none none = .besteht ∧ ausnahmeAm ⟨2021, 12, 23⟩ .ja (.bis ⟨2025, 1, 1⟩) none none = .beendet ∧
    ausnahmeAm ⟨2015, 1, 1⟩ .ja .keineVerordnung none none = .beendet ∧ ausnahmeAm ⟨2015, 1, 1⟩ .ja .unbekannt none none = .offen ∧
    ausnahmeAm ⟨2015, 1, 1⟩ .offen (.bis ⟨2021, 12, 22⟩) none none = .offen ∧ ausnahmeAm ⟨2015, 1, 1⟩ .nein (.bis ⟨2021, 12, 22⟩) none none = .nichtErfasst ∧
    ausnahmeAm ⟨2015, 1, 1⟩ .ja (.bis ⟨2021, 12, 22⟩) (some ⟨2015, 1, 1⟩) none = .beendet ∧
    ausnahmeAm ⟨2014, 12, 31⟩ .ja (.bis ⟨2021, 12, 22⟩) (some ⟨2015, 1, 1⟩) none = .besteht ∧
    ausnahmeAm ⟨2016, 5, 1⟩ .ja (.bis ⟨2021, 12, 22⟩) none (some ⟨2016, 5, 1⟩) = .beendet ∧
    ausnahmeAm ⟨2016, 4, 30⟩ .ja (.bis ⟨2021, 12, 22⟩) none (some ⟨2016, 5, 1⟩) = .besteht ∧
    ausnahmeAm ⟨2012, 1, 1⟩ .ja (.bis ⟨2021, 12, 22⟩) none none = .offen := by decide +kernel

/-- Größe der Anlage: 10 EW60 ohne Kanalerwartung, darüber bis 50 nur mit ihr, über 50 nie. -/
theorem wrg_groesse_grenzen :
    voraussetzungenKleinanlage true .ja 100 .nein = .ja ∧ voraussetzungenKleinanlage true .ja 101 .nein = .nein ∧
    voraussetzungenKleinanlage true .ja 101 .ja = .ja ∧ voraussetzungenKleinanlage true .ja 500 .ja = .ja ∧ voraussetzungenKleinanlage true .ja 501 .ja = .nein ∧
    voraussetzungenKleinanlage false .ja 80 .ja = .nein ∧ voraussetzungenKleinanlage true .nein 80 .ja = .nein ∧ voraussetzungenKleinanlage true .offen 80 .ja = .offen ∧
    meldepflichtAusgenommen 100 = some false ∧ meldepflichtAusgenommen 101 = some true ∧
    meldepflichtAusgenommen 500 = some true ∧ meldepflichtAusgenommen 501 = none := by decide

/-- Verlängerbar im Siedlungsgebiet nur unter 2 000 EW60 mit Kanalerwartung, außerhalb ohne; immer nur ohne Gefährdung der Ziele. -/
theorem wrg_verlaengerbar_faelle :
    verlaengerbar true 1999 .ja .ja = .ja ∧ verlaengerbar true 2000 .ja .ja = .nein ∧ verlaengerbar true 1999 .nein .ja = .nein ∧
    verlaengerbar false 9999 .nein .ja = .ja ∧ verlaengerbar false 0 .ja .nein = .nein := by decide

/-- Indirekteinleiter: Ende 31. Dezember 2002, Fristen nach § 33c frühestens ab 1. Juli 1993. -/
theorem wrg_indirekteinleiter_grenzen :
    indirekteinleiterBewilligt true .ja ⟨2002, 12, 31⟩ = .ja ∧ indirekteinleiterBewilligt true .ja ⟨2003, 1, 1⟩ = .nein ∧
    indirekteinleiterBewilligt false .ja ⟨2000, 1, 1⟩ = .nein ∧ indirekteinleiterBewilligt true .ja ⟨1989, 1, 1⟩ = .offen ∧
    fristBeginnIndirekt ⟨1991, 1, 1⟩ = ⟨1993, 7, 1⟩ ∧ fristBeginnIndirekt ⟨1995, 1, 1⟩ = ⟨1995, 1, 1⟩ ∧
    sanierung33cAnzuwenden .ja = .nein := by decide

/-- Meldefrist drei Jahre: am letzten Tag rechtzeitig, am Tag danach nicht, über das Frühjahr 2020 offen. -/
theorem wrg_meldefrist33f_grenzen :
    meldungRechtzeitig ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = .ja ∧ meldungRechtzeitig ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = .nein ∧
    meldungRechtzeitig ⟨2018, 1, 10⟩ ⟨2021, 1, 11⟩ = .offen ∧ meldungRechtzeitig ⟨2009, 1, 10⟩ ⟨2012, 1, 10⟩ = .offen := by decide +kernel

/-- Beleg der Meldung: ein volles Jahr reicht, ein Beginn im Jahr der Meldung nicht. -/
theorem wrg_beleg_faelle :
    belegTraegt (some ⟨2024, 3, 6⟩) ⟨2025, 3, 6⟩ .nein = .ja ∧ belegTraegt (some ⟨2024, 3, 7⟩) ⟨2025, 3, 6⟩ .nein = .offen ∧
    belegTraegt (some ⟨2024, 12, 31⟩) ⟨2025, 3, 6⟩ .nein = .offen ∧ belegTraegt (some ⟨2025, 1, 1⟩) ⟨2025, 3, 6⟩ .nein = .nein ∧
    belegTraegt none ⟨2025, 3, 6⟩ .nein = .nein ∧ belegTraegt none ⟨2025, 3, 6⟩ .ja = .ja := by decide +kernel

/-- Erfassung in der Verordnung. Wer belegt hat, dass keine Auswirkungen ausgehen, wird nicht deshalb erfasst, weil er keine Maßnahmen setzt. -/
theorem wrg_erfassung_faelle :
    erfassung .ja .nein .massnahmen .ja = .nichtZuErfassen ∧ erfassung .nein .ja .massnahmen .ja = .nichtZuErfassen ∧ erfassung .ja .nein .massnahmen .nein = .zuErfassen ∧
    erfassung .nein .nein .massnahmen .ja = .zuErfassen ∧ erfassung .offen .nein .massnahmen .ja = .offen ∧ erfassung .ja .nein .massnahmen .offen = .offen ∧
    erfassung .ja .nein .keineAuswirkungen .nein = .nichtZuErfassen ∧ erfassung .nein .nein .keineAuswirkungen .ja = .zuErfassen ∧
    erfassung .offen .nein .keineAuswirkungen .nein = .offen ∧ erfassung .ja .nein .unbekannt .nein = .offen ∧ erfassung .ja .nein .unbekannt .ja = .nichtZuErfassen ∧
    erfassung .nein .nein .unbekannt .nein = .zuErfassen ∧
    abgrenzungGeboten .ja .nein = .ja ∧ abgrenzungGeboten .ja .ja = .nein ∧ pruefpflichtAnzuordnen .ja .nein = .nein ∧
    anhoerungErfuellt true true = true ∧ anhoerungErfuellt true false = false := by decide

/-- Ein Jahr Unterschreiten: genau am Jahrestag ist die Verordnung außer Kraft zu setzen. -/
theorem wrg_ausserkraft_grenzen :
    ausserKraftZuSetzen ⟨2024, 3, 6⟩ ⟨2025, 3, 6⟩ = .ja ∧ ausserKraftZuSetzen ⟨2024, 3, 6⟩ ⟨2025, 3, 5⟩ = .offen ∧
    ausserKraftZuSetzen ⟨2024, 3, 6⟩ ⟨2025, 3, 4⟩ = .nein := by decide +kernel

/-- Die Meldefrist nach § 33f Abs 3 wird ab dem 31. März 2011 gerechnet. -/
theorem wrg_meldung33f_stichtag :
    meldungRechtzeitig ⟨2011, 3, 31⟩ ⟨2012, 1, 1⟩ = .ja ∧ meldungRechtzeitig ⟨2011, 3, 30⟩ ⟨2012, 1, 1⟩ = .offen := by decide +kernel

/-- Ende der Ausnahme: ohne Verordnung 31. Dezember 2005, mit Verordnung der verlängerte Tag, höchstens 22. Dezember 2021. -/
theorem wrg_ausnahmeende33g_grenzen :
    ausnahmeEnde .keineVerordnung none none = some ⟨2005, 12, 31⟩ ∧ ausnahmeEnde (.bis ⟨2025, 1, 1⟩) none none = some ⟨2021, 12, 22⟩ ∧
    ausnahmeEnde (.bis ⟨2010, 1, 1⟩) none none = some ⟨2010, 1, 1⟩ ∧
    ausnahmeAm ⟨2013, 6, 19⟩ .ja (.bis ⟨2021, 12, 22⟩) none none = .besteht ∧ ausnahmeAm ⟨2013, 6, 18⟩ .ja (.bis ⟨2021, 12, 22⟩) none none = .offen := by
  decide +kernel

/-- Indirekteinleiter: ab 1. Juli 1990; Fristbeginn frühestens 1. Juli 1993. -/
theorem wrg_indirekteinleiter_stichtage :
    indirekteinleiterBewilligt true .ja ⟨1990, 7, 1⟩ = .ja ∧ indirekteinleiterBewilligt true .ja ⟨1990, 6, 30⟩ = .offen ∧
    fristBeginnIndirekt ⟨1993, 6, 30⟩ = ⟨1993, 7, 1⟩ ∧ fristBeginnIndirekt ⟨1993, 7, 2⟩ = ⟨1993, 7, 2⟩ := by decide +kernel

end AustrianLawLean.WRG.Grundwasser33f
