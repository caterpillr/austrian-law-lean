import AustrianLawLean.GebAG.Frist
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Geltendmachung, Bestimmung und Anfechtung der Sachverständigengebühr (§§ 38 bis 42, 52 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 29. Dezember 2026. § 38 (`NOR40238968`), § 39
(`NOR40238969`), § 40 (`NOR40154445`), § 41 (`NOR40106047`), § 42 (`NOR40105077`), § 52 (`NOR40154446`), § 67 (`NOR12030153`), § 69a
(`NOR40238972`). Frühere Fassung des § 38: `NOR40095141` (1. 1. 2008 bis 30. 6. 2022), des § 40: `NOR40105076` (1. 4. 2009 bis 31. 8. 2013).

Zitate:
* **§ 38 Abs 1 Satz 1 GebAG:** „Der Sachverständige hat den Anspruch auf seine Gebühr binnen vier Wochen nach Abschluß seiner Tätigkeit bei
  sonstigem Verlust schriftlich oder mündlich, unter Aufgliederung der einzelnen Gebührenbestandteile, bei dem Gericht, vor dem die Beweisaufnahme
  stattgefunden hat oder stattfinden sollte, geltend zu machen.“
* **§ 39 Abs 1a GebAG:** „Den Parteien (§ 40 Abs. 1) ist Gelegenheit zur Äußerung zum Gebührenantrag zu geben. Wird die Äußerungsmöglichkeit
  schriftlich eingeräumt, so ist eine angemessene Frist von mindestens sieben, im Regelfall jedoch 14 Tagen festzusetzen.“
* **§ 39 Abs 2 GebAG:** „Die Gebührenbeträge sind kaufmännisch auf volle Euro zu runden.“
* **§ 40 Abs 1 Z 3 GebAG:** „in Zivil- und Strafsachen die Revisorinnen und Revisoren, es sei denn, a. die Gebühr kann zur Gänze aus einem bereits
  erlegten Vorschuss bezahlt werden, oder b. die Sachverständigen haben nach § 34 Abs. 1 oder § 37 Abs. 2 wirksam auf Auszahlung aus
  Amtsgeldern verzichtet oder c. der nach Abschluss der Tätigkeit verzeichnete Gebührenbetrag übersteigt nicht 300 Euro;“
* **§ 41 Abs 1 GebAG:** „Gegen jeden Beschluß, mit dem eine Sachverständigengebühr bestimmt wird, können die im § 40 genannten Personen, die
  Revisorinnen und Revisoren aber nur dann, wenn der Betrag, dessen Aberkennung beantragt wird, 50 Euro übersteigt, binnen 14 Tagen nach der
  Zustellung dieses Beschlusses an sie in Zivilsachen den Rekurs, in Strafsachen die Beschwerde an den übergeordneten Gerichtshof erheben.
  Übersteigt die Gebühr, deren Zuspruch oder Aberkennung beantragt wird, 300 Euro, so ist die Rechtsmittelschrift oder eine Abschrift des sie
  ersetzenden Protokolls den in § 40 Abs. 1 genannten Personen zuzustellen.“
* **§ 42 Abs 3 Satz 1 und 2 GebAG:** „Wird die Gebühr vor ihrer rechtskräftigen Bestimmung gezahlt und durch einen nachträglichen Beschluss oder
  eine Rechtsmittelentscheidung herabgesetzt oder übersteigt der dem Sachverständigen gezahlte Vorschuß die rechtskräftig bestimmte Gebühr, so
  hat der Sachverständige den zuviel gezahlten Betrag zurückzuzahlen. Hierzu ist er vom Gericht (vom Vorsitzenden) unter Setzung einer Frist von
  14 Tagen aufzufordern.“
* **§ 52 Abs 2 Satz 1 GebAG:** „Die Staatsanwaltschaft hat der Revisorin oder dem Revisor, wenn der nach Abschluss der Tätigkeit verzeichnete
  Gebührenbetrag 300 Euro überschreitet, sowie jenen Personen, gegen die sich das Verfahren richtet, Gelegenheit zur Äußerung zum
  Gebührenantrag zu geben; § 39 Abs. 1a gilt sinngemäß.“
* **§ 69a Abs 4 GebAG:** „§ 32 Abs. 1 und 3, § 33 samt Überschrift, § 38 Abs. 1, § 39 Abs. 2, § 53 Abs. 1 und § 54 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 202/2021 treten mit 1. Juli 2022 in Kraft und sind auf die Gebühren für alle Tätigkeiten anzuwenden, die nach dem
  30. Juni 2022 vorgenommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen: §§ 69 und 69a, Art XIV BGBl. I Nr. 30/2009, Art 17 § 19 BGBl. I Nr. 111/2007, Art 16 Abs 7 BGBl. I Nr. 52/2009. § 38 Abs 1 (14 Tage) ab
dem 1. 1. 2008, vier Wochen für Tätigkeiten ab dem 1. 7. 2022 (ab dann auch die kaufmännische Rundung nach § 39 Abs 2, davor seit 2011 Abrunden); § 39 Abs 1a für Anträge ab dem 1. 4. 2009; §§ 40 und 52 (300 Euro) ab dem 1. 9. 2013,
§ 40 (200 Euro) ab dem 1. 4. 2009, jeweils nach dem Tag der Geltendmachung; § 41 für Entscheidungen ab dem 1. 7. 2009; davor `none`.

## Rechtsprechung

Abgefragt am 29. 12. 2026 (`ris.py judikatur "GebAG §38"`: beim VwGH 32 Treffer, beim OGH und den Gerichten zweiter Instanz 11 Treffer, je die
ersten zehn gelesen).

* RS0122914 (OGH 14Os128/07s, 18. 12. 2007): »Nachträgliche Aufklärungen zu bereits bezeichneten Gebühren fallen nicht unter die Präklusivfrist
  des § 38 Abs 1 GebAG.« Die Funktion `rechtzeitig` betrifft die erste Geltendmachung.
* RES0000092 (LG Eisenstadt, 13R40/06i, 16. 3. 2006): »Ist die mündliche Erörterung des schriftlichen erstatteten Gutachtens vorgesehen, ist die
  Tätigkeit des Sachverständigen noch nicht abgeschlossen und eine Gebührenbestimmung verfrüht.« Die Eingabe `abschluss` ist dann der Tag der
  Erörterung.
* VwGH 2009/17/0228 (10. 8. 2010, `ECLI:AT:VWGH:2010:2009170228.X01`): Bei Versäumung der Frist ist »sein Anspruch erloschen«.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verschiebung des Endes der Antragsfrist:** Wie beim Zeugen (`AustrianLawLean.GebAG.Frist`) sind die Verschiebung nach Art 5 EuFrÜb und nach
  § 33 Abs 2 AVG offen; dazwischen `offen`.
* **Frühjahr 2020:** § 2 1. COVID-19-JuBG rechnet die Zeit vom 22. März bis 30. April 2020 nicht in die Zeit ein, in der bei Gericht ein Antrag zu
  erheben ist. Ob der Gebührenantrag darunter fällt, ist nicht entschieden; nach Ablauf der einfachen Frist und bis zum verlängerten Ende `offen`.
* **Verschiebung der Rechtsmittelfrist in Strafsachen:** Das Modell rechnet die Verschiebung des § 126 Abs 2 ZPO auch für die Beschwerde (**Lesart**).
* **Hemmung im Gebührenrekurs:** Das Modell behandelt die Rekursfrist im Zivilprozess als Notfrist im Rekursverfahren nach § 222 Abs 1 ZPO (**Lesart**).

## Befunde

* **Die Antragsfrist ist seit dem 1. Juli 2022 doppelt so lang (`frist_verdoppelt`):** Vier Wochen statt 14 Tage, maßgeblich ist der Tag, an dem die
  Tätigkeit vorgenommen wurde.
* **Die Rundung hat sich gedreht (`gebuehrenRundung`):** Bis 30. Juni 2022 wurde auf volle Euro abgerundet, seither wird kaufmännisch gerundet.
* **Der Revisor braucht zwei Schwellen (`revisor_beide_schwellen`):** Zustellung an ihn bei verzeichneten Beträgen über 300 Euro, sein
  Rechtsmittel nur, wenn er die Aberkennung von mehr als 50 Euro beantragt.

## Nicht modelliert

* Vorschuss (§ 39 Abs 1 Satz 2, § 41 Abs 2), Ergänzung und Bescheinigung (§ 38 Abs 2 und 3), die Ausfertigungen, die Auszahlung ohne Beschluss
  (§ 39 Abs 3), die Verfahrenshilfe (§ 39 Abs 4), die Zahlungspflicht der Parteien (§ 42 Abs 1) und die Nachzahlung (§ 42 Abs 2).
* Fassungen vor dem 1. 1. 2008 (§ 38), 1. 9. 2013 (§§ 40, 52) und 1. 7. 2009 (§ 41); für sie `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 42, 52 GebAG (Frist, Äußerung, Zustellung, Rekurs der Sachverständigengebühr) | `frist_verdoppelt`, `revisor_beide_schwellen`

namespace AustrianLawLean.GebAG.SachverstaendigeAntrag

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender)

/-! ## Geltungsbeginn -/

/-- § 38 Abs 1 in dieser Gestalt (14 Tage) seit 1. 1. 2008, vier Wochen für Tätigkeiten ab dem 1. 7. 2022 (§ 69a Abs 4). -/
def inkraftAntrag : Tag := tagNr 2008 1 1
def inkraftVierWochen : Tag := tagNr 2022 7 1

/-! ## § 38 Abs 1: die Frist für den Gebührenantrag -/

/-- **§ 38 Abs 1 mit § 67:** Ist der Antrag rechtzeitig? `abschluss` ist der Tag des Abschlusses der Tätigkeit. Vier Wochen ab dem 1. 7. 2022,
    davor 14 Tage; Verschiebung des Endes wie in `GebAG.Frist`. Im Frühjahr 2020 bis zum späteren der Enden nach § 1 (Neubeginn) und § 2 (Hemmung) 1. COVID-19-JuBG `offen`. `none`: vor 2008 oder
    unmögliche Eingabe.

@key 10002337/p38/abs1/satz1
@key 10002337/p67/t1
@nicht-modelliert 10002337/p38/abs1/satz2: Zahl der Ausfertigungen: Formvorschrift ohne eigene Rechtsfolge in diesem Paragraphen
@nicht-modelliert 10002337/p38/abs1/satz3: Belehrungspflicht des Gerichts, kein Anspruch und keine Frist
@nicht-modelliert 10002337/p38/abs1/satz4: nur die Klarstellung, dass es keine Anwaltsunterschrift braucht
@nicht-modelliert 10002337/p38/abs2: Bescheinigungspflicht, eine Beweisfrage im Einzelfall
@nicht-modelliert 10002337/p38/abs3: Belehrungspflicht des Gerichts in der Ladung
@nicht-modelliert 10002337/p39/abs1: Zuständigkeit für die Bestimmung, Vorschuss und Aufforderung zur Äußerung: Befugnisse des Gerichts ohne Rechengröße -/
def rechtzeitig (k : Fristkalender) (abschluss : Tag) (einbringung : Frist.Einbringung) : Option Wertung :=
  if abschluss < inkraftAntrag then none
  else
    let vier := decide (inkraftVierWochen ≤ abschluss)
    let hemmung := (Grundlagen.HemmungFruehjahr2020.ende Regel.avg33 k abschluss (Frist.rechnerischesEnde abschluss vier)).spaet
    let neubeginn := Grundlagen.GerichtsfristFruehjahr2020.letzterTag
      (fun a => Regel.zpo126.verschiebe k false (Frist.rechnerischesEnde a vier)) abschluss
    let verlaengert := Nat.max hemmung neubeginn
    match Frist.rechtzeitig k abschluss vier einbringung, Frist.massgeblicherTag einbringung with
    | some .nein, some t => if t ≤ verlaengert ∧ abschluss ≤ Grundlagen.HemmungFruehjahr2020.bis then some .offen else some .nein
    | r, _ => r

/-- Abschluss am 1. 6. 2022 (14 Tage) gegenüber 1. 7. 2022 (vier Wochen): Die Frist verdoppelt sich. -/
theorem frist_verdoppelt :
    rechtzeitig Frist.kal (tagNr 2022 6 1) (.ueberreicht (tagNr 2022 6 15)) = some .ja ∧
    rechtzeitig Frist.kal (tagNr 2022 6 1) (.ueberreicht (tagNr 2022 6 29)) = some .nein ∧
    rechtzeitig Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 7 29)) = some .ja ∧
    rechtzeitig Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 8 2)) = some .nein := by decide

example : rechtzeitig Frist.kal (tagNr 2007 12 31) (.ueberreicht (tagNr 2008 1 1)) = none ∧
    rechtzeitig Frist.kal (tagNr 2026 6 1) (.post (tagNr 2026 6 29) (tagNr 2026 7 3)) = some .ja ∧
    rechtzeitig Frist.kal (tagNr 2026 6 1) (.ueberreicht (tagNr 2026 6 30)) = some .nein ∧
    rechtzeitig Frist.kal (tagNr 2020 3 16) (.ueberreicht (tagNr 2020 4 20)) = some .offen := by decide

/-! ## § 39 Abs 1a und 2 -/

/-- § 39 Abs 1a seit dem 1. 4. 2009, § 41 in dieser Fassung für Entscheidungen ab dem 1. 7. 2009. -/
def inkraftAeusserung : Tag := tagNr 2009 4 1
def inkraftRechtsmittel : Tag := tagNr 2009 7 1

/-- **§ 39 Abs 1a Satz 2:** Eine schriftlich eingeräumte Äußerungsfrist unter sieben Tagen ist zu kurz. Ab sieben Tagen ist sie nicht schon deshalb
    angemessen (im Regelfall 14): `offen` bis 13 Tage, ab 14 `ja`. `none` vor dem 1. 4. 2009.

@key 10002337/p39/abs1a/satz2
@nicht-modelliert 10002337/p39/abs1a/satz1: Anhörungsrecht der Parteien; die Frist regelt Satz 2
@nicht-modelliert 10002337/p39/abs3: das Gericht „kann“ ohne Beschluss auszahlen oder auf den Antrag verweisen; Ermessen und Nachholung des Beschlusses
@nicht-modelliert 10002337/p39/abs4: Folgen nachträglicher Verfahrenshilfe (Aufhebung, neue Geltendmachung binnen 14 Tagen ab Aufforderung); das Fristende ist hier nicht berechnet -/
def aeusserungsfristAusreichend (stichtag : Tag) (tage : Nat) : Option Wertung :=
  if stichtag < inkraftAeusserung then none
  else some (if tage < 7 then .nein else if tage < 14 then .offen else .ja)

example : aeusserungsfristAusreichend (tagNr 2026 1 1) 6 = some .nein ∧ aeusserungsfristAusreichend (tagNr 2026 1 1) 7 = some .offen ∧
    aeusserungsfristAusreichend (tagNr 2026 1 1) 13 = some .offen ∧ aeusserungsfristAusreichend (tagNr 2026 1 1) 14 = some .ja ∧
    aeusserungsfristAusreichend (tagNr 2009 3 31) 14 = none := by decide

/-- § 39 Abs 2 in der Fassung mit Abrundung: Gebührenansprüche nach dem 31. 12. 2010 (Art 39 BGBl. I Nr. 111/2010). -/
def inkraftAbrunden : Tag := tagNr 2011 1 1

/-- **§ 39 Abs 2:** kaufmännisch auf volle Euro (halbe nach oben), angewandt auf einen Gebührenbetrag in Cent. -/
def aufEuro (cent : Nat) : Nat := (cent + 50) / 100 * 100

/-- **§ 39 Abs 2 je nach Zeit:** kaufmännisch auf volle Euro für Tätigkeiten ab dem 1. 7. 2022 (§ 69a Abs 4); für ältere Tätigkeiten auf volle
    Euro abgerundet, wenn der Anspruch ab dem 1. 1. 2011 geltend gemacht wird (Art 39 BGBl. I Nr. 111/2010, `NOR40124522`); davor `none` (nicht
    modelliert: die Fassung ab April 2009 rundete auf volle 10 Cent auf).

@key 10002337/p39/abs2 -/
def gebuehrenRundung (taetigkeit geltendmachung : Tag) (cent : Nat) : Option Nat :=
  if inkraftVierWochen ≤ taetigkeit then some (aufEuro cent)
  else if inkraftAbrunden ≤ geltendmachung then some (cent / 100 * 100)
  else none

example : gebuehrenRundung (tagNr 2022 6 30) (tagNr 2022 7 5) 1099 = some 1000 ∧ gebuehrenRundung (tagNr 2022 7 1) (tagNr 2022 7 5) 1099 = some 1100 ∧
    gebuehrenRundung (tagNr 2010 12 1) (tagNr 2011 1 1) 1050 = some 1000 ∧ gebuehrenRundung (tagNr 2010 12 1) (tagNr 2010 12 31) 1050 = none := by
  decide

/-- Der gerundete Betrag weicht höchstens 50 Cent ab und ist ganzzahlig in Euro. -/
theorem aufEuro_grenzen (c : Nat) : aufEuro c % 100 = 0 ∧ aufEuro c ≤ c + 50 ∧ c < aufEuro c + 50 := by
  unfold aufEuro; omega

example : aufEuro 1049 = 1000 ∧ aufEuro 1050 = 1100 := by decide

/-! ## §§ 40 und 52: Wem wird zugestellt? -/

/-- **§ 40 Abs 1 Z 3:** Ist der Revisor Partei der Gebührenbestimmung (in Zivil- und Strafsachen)? Nein, wenn die Gebühr ganz aus einem erlegten
    Vorschuss bezahlt werden kann, wirksam auf Auszahlung aus Amtsgeldern verzichtet ist oder der verzeichnete Betrag die Grenze nicht übersteigt
    (300 Euro seit 1. 9. 2013, davor 200 Euro). `antrag` ist der Tag, an dem der Anspruch geltend gemacht wird (Art XIV Abs 3 BGBl. I Nr. 30/2009; für den Wechsel
    2013 **Lesart**); `none` vor dem 1. 4. 2009.

@key 10002337/p40/abs1/z3
@nicht-modelliert 10002337/p40/abs1/satz1: Zustellpflicht des Gerichts
@nicht-modelliert 10002337/p40/abs1/satz2: Einleitung der Aufzählung; die Stellung als Partei ist beim Rechtsmittel Eingabe
@nicht-modelliert 10002337/p40/abs1/z1: in Zivilsachen die Verfahrensparteien: die Stellung ist Eingabe
@nicht-modelliert 10002337/p40/abs1/z2: in Strafsachen Anklagevertretung und Beschuldigte: die Stellung ist Eingabe
@nicht-modelliert 10002337/p40/abs1/z4: die Sachverständigen selbst: die Stellung ist Eingabe
@nicht-modelliert 10002337/p40/abs2: Zustellung des Vorschussbeschlusses nur an die Sachverständigen -/
def revisorPartei (antrag : Tag) (ausVorschussGedeckt verzichtet : Bool) (verzeichnetCent : Nat) : Option Bool :=
  if antrag < tagNr 2009 4 1 then none
  else
    let grenze := if antrag < tagNr 2013 9 1 then 20000 else 30000
    some (!ausVorschussGedeckt && !verzichtet && decide (grenze < verzeichnetCent))

/-- **§ 52 Abs 2:** Im Ermittlungsverfahren hat der Revisor Gelegenheit zur Äußerung, wenn mehr als 300 Euro verzeichnet sind. `none` vor dem
    1. 9. 2013.

@key 10002337/p52/abs2/satz1
@nicht-modelliert 10002337/p52/abs1: Verweis: die Staatsanwaltschaft tritt an die Stelle des Gerichts
@nicht-modelliert 10002337/p52/abs2/satz2: Befugnis zur Aufforderung, ohne gesetzliche Frist
@nicht-modelliert 10002337/p52/abs3: Verfahrensgang nach der Äußerung: Anordnung der Auszahlung oder Antrag an das Gericht
@nicht-modelliert 10002337/p52/abs4: Vorschuss auf Antrag nach Ermessen („kann“) -/
def revisorAeusserungStA (antrag : Tag) (verzeichnetCent : Nat) : Option Bool :=
  if antrag < tagNr 2013 9 1 then none else some (decide (30000 < verzeichnetCent))

example : revisorPartei (tagNr 2026 1 1) false false 30000 = some false ∧ revisorPartei (tagNr 2026 1 1) false false 30001 = some true ∧
    revisorPartei (tagNr 2013 8 31) false false 20001 = some true ∧ revisorPartei (tagNr 2013 9 1) false false 20001 = some false ∧
    revisorPartei (tagNr 2026 1 1) true false 90000 = some false ∧ revisorPartei (tagNr 2026 1 1) false true 90000 = some false ∧
    revisorPartei (tagNr 2009 3 31) false false 90000 = none ∧
    revisorAeusserungStA (tagNr 2026 1 1) 30000 = some false ∧ revisorAeusserungStA (tagNr 2026 1 1) 30001 = some true ∧
    revisorAeusserungStA (tagNr 2013 8 31) 90000 = none := by decide

/-! ## § 41: Rekurs und Beschwerde -/

/-- Wer den Beschluss bekämpft (§ 41 Abs 1). -/
inductive Rechtsmittelwerber where
  /-- Eine der im § 40 genannten Personen außer dem Revisor. -/
  | partei
  /-- Revisorin oder Revisor: ob sie nach § 40 Abs 1 Z 3 Partei sind (`revisorPartei`) und der Betrag, dessen Aberkennung beantragt wird (Cent). -/
  | revisor (parteiNach40 : Bool) (aberkennungCent : Nat)
  deriving DecidableEq, Repr

/-- **§ 41 Abs 1 Satz 1:** Steht das Rechtsmittel zu? Der Revisor nur, wenn sie im § 40 genannt sind und der Betrag, dessen Aberkennung beantragt wird, 50 Euro übersteigt.
    `beschluss`: Tag der Entscheidung; `none` vor dem 1. 7. 2009.

@key 10002337/p41/abs1/satz1
@nicht-modelliert 10002337/p41/abs2: Rechtsmittel gegen den Vorschussbeschluss: nur gegen die Abweisung und nur durch die Sachverständigen; Vorschüsse sind nicht modelliert
@nicht-modelliert 10002337/p41/abs3: Protokollarform ohne Anwalt und kein Kostenersatz -/
def rechtsmittelZusteht (beschluss : Tag) (w : Rechtsmittelwerber) : Option Bool :=
  if beschluss < inkraftRechtsmittel then none
  else some (match w with
    | .partei => true
    | .revisor partei b => partei && decide (5000 < b))

/-- Das Verfahren, in dem die Gebühr bestimmt wurde, soweit es die Frist berührt. -/
inductive Gebuehrenverfahren where
  /-- Zivilprozess: Rekurs mit Fristenhemmung nach § 222 ZPO je nach Lage. -/
  | zivil (lage : AustrianLawLean.ZPO.Fristberechnung125.Notfristlage)
  /-- Außer Streitsachen (§ 23 Abs 1 AußStrG) und Arbeits- und Sozialrechtssachen (§ 39 Abs 4 ASGG): keine Hemmung. -/
  | ohneFristenhemmung
  /-- Strafsache: Beschwerde. -/
  | strafsache
  deriving DecidableEq, Repr

/-- **§ 41 Abs 1 Satz 1:** Letzter Tag der 14 Tage ab der Zustellung an den Werber. Im Zivilprozess mit der Hemmung nach § 222 ZPO (15. 7. bis
    17. 8. und 24. 12. bis 6. 1.) samt Ausnahmen; Unterbrechung im Frühjahr 2020 nach § 1 1. COVID-19-JuBG. Für Strafsachen ohne Hemmung mit der
    Verschiebung des § 126 Abs 2 ZPO (**Lesart**); für das Frühjahr 2020 dort `none` (eigene Verordnung). `none` für Zustellungen vor dem
    1. 7. 2009.

@key 10002337/p41/abs1/satz3 -/
def rechtsmittelEnde (k : Fristkalender) (v : Gebuehrenverfahren) (zustellung : Tag) : Option Tag :=
  if zustellung < inkraftRechtsmittel then none
  else
    let ende := fun a => AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k a 14
    match v with
    | .zivil l => some (AustrianLawLean.ZPO.Fristberechnung125.notfristEndeTag k .rekurs l zustellung 14)
    | .ohneFristenhemmung => some (Grundlagen.GerichtsfristFruehjahr2020.letzterTag ende zustellung)
    | .strafsache =>
        if Grundlagen.GerichtsfristFruehjahr2020.unterbrochen zustellung (ende zustellung) then none else some (ende zustellung)

/-- **§ 41 Abs 1 Satz 2:** Ist die Rechtsmittelschrift den Personen des § 40 Abs 1 zuzustellen (dann Beantwortung binnen 14 Tagen)?

@key 10002337/p41/abs1/satz2 -/
def schriftZustellen (beschluss : Tag) (beantragterBetragCent : Nat) : Option Bool :=
  if beschluss < inkraftRechtsmittel then none else some (decide (30000 < beantragterBetragCent))

/-- **Zwei Schwellen:** Ein Beschluss über 301 Euro geht an den Revisor, er kann die Aberkennung von 50 Euro aber nicht bekämpfen. -/
theorem revisor_beide_schwellen :
    revisorPartei (tagNr 2026 1 1) false false 30100 = some true ∧ rechtsmittelZusteht (tagNr 2026 1 1) (.revisor true 5000) = some false ∧
    rechtsmittelZusteht (tagNr 2026 1 1) (.revisor true 5001) = some true ∧ rechtsmittelZusteht (tagNr 2026 1 1) (.revisor false 10000) = some false ∧
    rechtsmittelZusteht (tagNr 2026 1 1) .partei = some true ∧
    schriftZustellen (tagNr 2026 1 1) 30000 = some false ∧ schriftZustellen (tagNr 2026 1 1) 30001 = some true ∧
    rechtsmittelZusteht (tagNr 2009 6 30) .partei = none ∧ schriftZustellen (tagNr 2009 6 30) 90000 = none := by decide

/-- Zustellung am 12. 12. 2026: Im Zivilprozess hemmt die Zeit vom 24. 12. bis 6. 1. die Frist (Ende 11. 1. 2027), sonst endet sie am 28. 12.
    (der 26. ist Samstag). Zustellung am 10. 7. 2026: Zivilprozess 27. 8. -/
example : rechtsmittelEnde Frist.kal (.zivil .gewoehnlich) (tagNr 2026 12 7) = some (tagNr 2026 12 21) ∧
    rechtsmittelEnde Frist.kal (.zivil .gewoehnlich) (tagNr 2026 12 12) = some (tagNr 2027 1 11) ∧
    rechtsmittelEnde Frist.kal (.zivil .ohneHemmung) (tagNr 2026 12 12) = some (tagNr 2026 12 28) ∧
    rechtsmittelEnde Frist.kal .ohneFristenhemmung (tagNr 2026 12 12) = some (tagNr 2026 12 28) ∧
    rechtsmittelEnde Frist.kal (.zivil .gewoehnlich) (tagNr 2026 7 10) = some (tagNr 2026 8 27) ∧
    rechtsmittelEnde Frist.kal .strafsache (tagNr 2026 7 10) = some (tagNr 2026 7 24) ∧
    rechtsmittelEnde Frist.kal .ohneFristenhemmung (tagNr 2020 3 20) = some (tagNr 2020 5 15) ∧
    rechtsmittelEnde Frist.kal .strafsache (tagNr 2020 3 20) = none ∧
    rechtsmittelEnde Frist.kal .ohneFristenhemmung (tagNr 2009 6 30) = none := by decide

/-! ## § 42 Abs 3 -/

/-- **§ 42 Abs 3:** Was der Sachverständige zurückzuzahlen hat: das über der rechtskräftig bestimmten Gebühr Gezahlte (vorzeitige Zahlung oder
    Vorschuss). Die Frist in der Aufforderung beträgt 14 Tage.

@key 10002337/p42/abs3/satz1
@nicht-modelliert 10002337/p42/abs1: wer die Gebühr zahlt und wann: Ausspruch des Gerichts mit Verweis auf § 2 GEG, Rekurs ohne eigene Frist, Auszahlung nach Rechtskraft
@nicht-modelliert 10002337/p42/abs2: Nachzahlung des Mehrbetrags: Differenz ohne weitere Bedingung
@nicht-modelliert 10002337/p42/abs3/satz3: Einbringung nach den Vorschriften über Gerichtsgebühren -/
def zurueckzuzahlen (gezahltCent bestimmtCent : Nat) : Nat := gezahltCent - bestimmtCent

/-- Stellen.

@key 10002337/p42/abs3/satz2 -/
def rueckzahlungsfristTage : Nat := 14

/-- Zurückzahlen und bestimmte Gebühr ergeben bei Überzahlung das Gezahlte. -/
theorem zurueckzahlen_ergaenzt (g b : Nat) (h : b ≤ g) : zurueckzuzahlen g b + b = g := by
  unfold zurueckzuzahlen; omega

example : zurueckzuzahlen 50000 30000 = 20000 ∧ zurueckzuzahlen 30000 50000 = 0 := by decide

end AustrianLawLean.GebAG.SachverstaendigeAntrag
