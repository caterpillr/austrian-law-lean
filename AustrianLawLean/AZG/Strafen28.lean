import AustrianLawLean.ARG.StrafenUndUebergang27
import AustrianLawLean.AZG.Geltungsbereich1
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafen nach § 28 AZG

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 28 (`NOR40269387`); gelesen auch die
Fassung vom 1. Juni 2022 (`NOR40243249`). `strafrahmen` antwortet ab dem 1. Juni 2022 (§ 34 Abs 38); davor `none`. § 28 Abs 6 Z 1 lit a
nennt die Z 9 des Abs 5 erst in der Fassung seit 31. Mai 2025 (im Vergleich der RIS-Fassungen vom 30. und 31. Mai 2025; die Vorfassung
nennt ‚Z 1 bis 7‘); für davor liegende leichte Übertretungen nach Z 9 antwortet `strafrahmen` `none`. Die Anzeige bei Organen einer Gebietskörperschaft rechnet
`ARG.StrafenUndUebergang27.anzeigeAn` (§ 28 Abs 12 AZG ist gleich gebaut wie § 27 Abs 3 ARG).

Zitate:
* **§ 28 AZG:**
  * § 28 Abs 1 Satz 1: „Arbeitgeber, die“
  * § 28 Abs 1 Z 1: „zusätzliche Ruhezeiten nach § 12a Abs. 4 bis 6 nicht gewähren;“
  * § 28 Abs 1 Z 2: „Arbeitnehmer entgegen § 19a Abs. 7 zur Ruferreichbarkeit oder § 20a Abs. 1 zur Rufbereitschaft heranziehen oder entgegen § 19a Abs. 9 beschäftigen;“
  * § 28 Abs 1 Z 3: „die Meldepflichten an das Arbeitsinspektorat gemäß § 20 Abs. 2, die Auskunfts- und Einsichtspflichten gemäß § 26 Abs. 6, die Aufbewahrungspflichten gemäß § 18k, Pflichten gemäß § 18b Abs. 8 oder 9 erster Satz verletzen, oder die Aufzeichnungen gemäß § 18b Abs. 7, § 18c Abs. 2 sowie § 26 Abs. 1 bis 5 mangelhaft führen;“
  * § 28 Abs 1 Z 4: „die Verpflichtungen betreffend besondere Untersuchungen gemäß § 12b Abs. 1 verletzen;“
  * § 28 Abs 1 Z 5: „Bescheide gemäß § 4 Abs. 2, § 5 Abs. 3 oder § 12 Abs. 4 nicht einhalten;“
  * § 28 Abs 1 Z 6: „die Informationspflicht gemäß § 19d Abs. 2a nicht einhalten,“
  * § 28 Abs 1 Schlussteil: „sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 20 Euro bis 436 Euro zu bestrafen.“
  * § 28 Abs 2 Satz 1: „Arbeitgeber, die“
  * § 28 Abs 2 Z 1: „Arbeitnehmerinnen oder Arbeitnehmer über die Höchstgrenzen der täglichen oder wöchentlichen Arbeitszeit gemäß § 2 Abs. 2, § 7, § 8 Abs. 1, 2 oder 4, § 9, § 12a Abs. 5, § 18 Abs. 2 oder 3, § 18b Abs. 5 oder 6, § 19a Abs. 2 oder 6 oder § 20a Abs. 2 Z 1 hinaus einsetzen;“
  * § 28 Abs 2 Z 2: „Ruhepausen oder Kurzpausen gemäß § 11 Abs. 1, 3, 4 oder 5, § 18 Abs. 4, § 18d, § 18h oder § 19a Abs. 4 nicht gewähren;“
  * § 28 Abs 2 Z 3 Satz 1: „Arbeitnehmerinnen und Arbeitnehmern“
  * § 28 Abs 2 Z 3 lit a: „die tägliche Ruhezeit, den Ausgleich für Ruhezeitverkürzungen sowie sonstige vorgeschriebene Ausgleichsmaßnahmen gemäß § 12 Abs. 1 bis 2d, § 18a, § 18b Abs. 1 und 3, § 18c Abs. 1, § 18d, § 18g, § 19a Abs. 8, § 20a Abs. 2 Z 2 oder § 20b Abs. 4,“
  * § 28 Abs 2 Z 3 lit b: „Ruhezeitverlängerungen gemäß § 19a Abs. 4, 5 oder 8 oder § 20a Abs. 2 Z 2, oder“
  * § 28 Abs 2 Z 3 lit c: „die Gesamtruhezeit gemäß § 18b Abs. 4,“
  * § 28 Abs 2 Z 3 Schlussteil: „nicht gewähren;“
  * § 28 Abs 2 Z 4: „Arbeitnehmer über die Höchstgrenzen der Fahrzeit gemäß § 18i hinaus einsetzen;“
  * § 28 Abs 2 Z 5: „Verordnungen gemäß § 12 Abs. 4, § 21 oder § 23 übertreten;“
  * § 28 Abs 2 Z 6: „Bescheide gemäß § 11 Abs. 1 und 5 nicht einhalten, oder“
  * § 28 Abs 2 Z 7: „keine Aufzeichnungen gemäß § 18b Abs. 7, § 18c Abs. 2 sowie § 26 Abs. 1 bis 5 führen,“
  * § 28 Abs 2 Schlussteil: „sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro zu bestrafen.“
  * § 28 Abs 3 Satz 1: „Arbeitgeber, die“
  * § 28 Abs 3 Z 1: „Lenker über die Höchstgrenzen der Arbeitszeit gemäß § 2 Abs. 2, § 13b Abs. 2 und 3 oder § 14 Abs. 2 hinaus einsetzen oder die Aufforderung nach § 13b Abs. 4 unterlassen;“
  * § 28 Abs 3 Z 2: „Ruhepausen gemäß § 13c oder Ruhezeitverlängerungen gemäß § 14 Abs. 3 nicht gewähren;“
  * § 28 Abs 3 Z 3: „Lenker über die gemäß § 14a Abs. 1 und 2 zulässige Lenkzeit hinaus einsetzen;“
  * § 28 Abs 3 Z 4: „Lenkpausen gemäß § 15 oder § 15a Abs. 4 nicht gewähren;“
  * § 28 Abs 3 Z 5: „die tägliche Ruhezeit gemäß § 15a Abs. 1 bis 3 oder § 15b Abs. 2 nicht gewähren;“
  * § 28 Abs 3 Z 6: „die Aufzeichnungspflichten gemäß § 15d verletzen;“
  * § 28 Abs 3 Z 7: „Verordnungen gemäß § 15e Abs. 1 oder § 17 Abs. 6 oder Regierungsübereinkommen gemäß § 15e Abs. 2 übertreten;“
  * § 28 Abs 3 Z 8: „Lenker über die gemäß § 16 Abs. 2 bis 4 zulässige Einsatzzeit hinaus einsetzen;“
  * § 28 Abs 3 Z 9: „nicht dafür sorgen, dass Lenkerinnen und Lenker das Lenkprotokoll gemäß § 17 Abs. 3 und 4 führen oder die ihre Pflichten gemäß § 17 Abs. 5 oder einer Verordnung nach § 17 Abs. 6 verletzen,“
  * § 28 Abs 3 Schlussteil: „sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro zu bestrafen.“
  * § 28 Abs 3a Satz 1: „Arbeitgeberinnen und Arbeitgeber, die“
  * § 28 Abs 3a Z 1: „die Pflichten betreffend das digitale Kontrollgerät gemäß § 17a verletzen;“
  * § 28 Abs 3a Z 2: „die Aufzeichnungs- und Aufbewahrungspflichten gemäß § 17b verletzen,“
  * § 28 Abs 3a Schlussteil: „sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 145 Euro bis 2 180 Euro, im Wiederholungsfall von 200 Euro bis 3 600 Euro zu bestrafen.“
  * § 28 Abs 4 Satz 1: „Abweichend von Abs. 2 und 3 sind Arbeitgeberinnen und Arbeitgeber, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde im Wiederholungsfall mit einer Geldstrafe von 218 Euro bis 3 600 Euro zu bestrafen, wenn“
  * § 28 Abs 4 Z 1: „die Höchstgrenze der täglichen oder wöchentlichen Arbeitszeit (Abs. 2 Z 1 oder Abs. 3 Z 1) um mehr als 20% überschritten wurde, oder“
  * § 28 Abs 4 Z 2: „die tägliche Ruhezeit (Abs. 2 Z 3 oder Abs. 3 Z 5) weniger als acht Stunden betragen hat, soweit nicht eine kürzere Ruhezeit zulässig ist.“
  * § 28 Abs 5 Satz 1: „Arbeitgeberinnen und Arbeitgeber, die“
  * § 28 Abs 5 Z 1: „Lenker über die gemäß Art. 6 Abs. 1 bis 3 der Verordnung (EG) Nr. 561/2006 zulässige Lenkzeit hinaus einsetzen;“
  * § 28 Abs 5 Z 2: „Lenkpausen gemäß Art. 7 der Verordnung (EG) Nr. 561/2006 nicht gewähren;“
  * § 28 Abs 5 Z 3: „die tägliche Ruhezeit gemäß Art. 8 Abs. 2, 4 oder 5 oder Art. 9 der Verordnung (EG) Nr. 561/2006 nicht gewähren;“
  * § 28 Abs 5 Z 4: „die Pflichten gemäß Art. 6 Abs. 5 oder die Aufzeichnungspflichten gemäß Art. 12 der Verordnung (EG) Nr. 561/2006 verletzen;“
  * § 28 Abs 5 Z 5: „die Pflichten gemäß Art. 10 Abs. 1 der Verordnung (EG) Nr. 561/2006 verletzen;“
  * § 28 Abs 5 Z 6: „nicht gemäß Art. 10 Abs. 2 der Verordnung (EG) Nr. 561/2006 dafür gesorgt haben, dass die Lenkerinnen und Lenker ihre Verpflichtungen gemäß Kapitel II der Verordnung (EG) Nr. 561/2006 einhalten;“
  * § 28 Abs 5 Z 7: „die Pflichten betreffend den Linienfahrplan und den Arbeitszeitplan gemäß Art. 16 Abs. 2 und 3 der Verordnung (EG) Nr. 561/2006 verletzen;“
  * § 28 Abs 5 Z 8: „die Pflichten betreffend das Kontrollgerät, das Schaublatt, den Ausdruck oder die Fahrerkarte gemäß Art. 3 Abs. 1, Art. 26 ausgenommen Abs. 4, 7a und 9, Art. 27, Art. 28, Art. 29 Abs. 2 bis 5, Art. 32 Abs. 1 bis 4, Art. 33 Abs. 1 und 2 sowie Art. 34 bis 37 der Verordnung (EU) Nr. 165/2014 verletzen;“
  * § 28 Abs 5 Z 9: „nicht gemäß Art. 33 Abs. 3 der Verordnung (EU) Nr. 165/2014 dafür gesorgt haben, dass die Lenkerinnen und Lenker ihre Verpflichtungen gemäß dieser Verordnung einhalten,“
  * § 28 Abs 5 Schlussteil: „sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe gemäß Abs. 6 zu bestrafen.“
  * § 28 Abs 6 Satz 1: „Sind Übertretungen gemäß Abs. 5 nach Anhang III der Richtlinie 2006/22/EG als“
  * § 28 Abs 6 Z 1 Satz 1: „leichte Übertretungen eingestuft oder in diesem Anhang nicht erwähnt, sind die Arbeitgeberinnen und Arbeitgeber“
  * § 28 Abs 6 Z 1 lit a: „in den Fällen der Z 1 bis 7 und 9 mit einer Geldstrafe von 72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro,“
  * § 28 Abs 6 Z 1 lit b: „im Fall der Z 8 mit einer Geldstrafe von 145 Euro bis 2 180 Euro, im Wiederholungsfall von 200 Euro bis 3 600 Euro;“
  * § 28 Abs 6 Z 2: „schwerwiegende Übertretungen eingestuft, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 200 Euro bis 2 180 Euro, im Wiederholungsfall von 250 Euro bis 3 600 Euro;“
  * § 28 Abs 6 Z 3: „sehr schwerwiegende Übertretungen eingestuft, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 300 Euro bis 2 180 Euro, im Wiederholungsfall von 350 Euro bis 3 600 Euro,“
  * § 28 Abs 6 Z 4: „schwerste Übertretungen eingestuft, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 400 Euro bis 2 180 Euro, im Wiederholungsfall von 450 Euro bis 3 600 Euro,“
  * § 28 Abs 6 Schlussteil: „zu bestrafen.“
  * § 28 Abs 7 Satz 1: „Arbeitgeber, die den Bestimmungen“
  * § 28 Abs 7 Z 1: „des § 18e Abs. 2,“
  * § 28 Abs 7 Z 2: „der EU-Teilabschnitte FTL oder Q einschließlich österreichischer Durchführungsvorschriften, oder“
  * § 28 Abs 7 Z 3: „der AOCV 2008 samt ihrer Anhänge einschließlich österreichischer Durchführungsvorschriften“
  * § 28 Abs 7 Schlussteil: „zuwiderhandeln, sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 218 Euro bis 2 180 Euro, im Wiederholungsfall von 360 Euro bis 3 600 Euro, zu bestrafen.“
  * § 28 Abs 8: „Auch Verstöße gegen die Aufzeichnungspflichten gemäß § 18b Abs. 7, § 18c Abs. 2 sowie § 26 Abs. 1 bis 5 sind hinsichtlich jedes einzelnen Arbeitnehmers gesondert zu bestrafen, wenn durch das Fehlen der Aufzeichnungen die Feststellung der tatsächlich geleisteten Arbeitszeit unmöglich oder unzumutbar wird.“
  * § 28 Abs 9 Satz 1: „Im Falle des § 13a Abs. 2 genügt abweichend von § 44a Z 2 des Verwaltungsstrafgesetzes 1991 (VStG), BGBl. Nr. 52, als Angabe der verletzten Verwaltungsvorschrift die Angabe des entsprechenden Gebotes oder Verbotes der Verordnung (EG) Nr. 561/2006.“
  * § 28 Abs 11: „Wurden Verwaltungsübertretungen nach den Abs. 1 bis 7 nicht im Inland begangen, gelten sie als an jenem Ort begangen, an dem sie festgestellt wurden.“
  * § 28 Abs 12 Satz 1: „Abs. 1 bis 7 sind nicht anzuwenden, wenn die Zuwiderhandlung von Organen einer Gebietskörperschaft begangen wurde.“
  * § 28 Abs 12 Satz 2: „Besteht bei einer Bezirksverwaltungsbehörde der Verdacht einer Zuwiderhandlung durch ein solches Organ, so hat sie, wenn es sich um ein Organ des Bundes oder eines Landes handelt, eine Anzeige an das oberste Organ, dem das der Zuwiderhandlung verdächtigte Organ untersteht (Art. 20 Abs. 1 erster Satz B-VG), in allen anderen Fällen aber eine Anzeige an die Aufsichtsbehörde zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: Justiz unter ‚AZG §28‘ (1 Treffer); VwGH in den Rechtssätzen zu ‚AZG §28‘ (282 Treffer, erste 50
angesehen, nicht alle gelesen), ‚Wiederholungsfall AZG‘, ‚Maksimovic AZG‘ und ‚Wiederholungsfall rechtskräftige Vorstrafe Arbeitszeit‘
(je 0 Treffer). Gelesen und eingeordnet:

* **VwGH Ra 2017/11/0066** (`ECLI:AT:VWGH:2018:RA2017110066.L04`): Verstöße je Arbeitnehmer sind »mehrere Übertretungen«; liegen
  gleichartige Handlungen gegen denselben Arbeitnehmer nicht mehr als zwei Wochen auseinander, »so kann jedenfalls von einem
  fortgesetzten Delikt ausgegangen werden«.
* **VwGH Ra 2018/11/0010** (`ECLI:AT:VWGH:2018:RA2018110010.L01`): Aufzeichnungsverstöße und Überschreitungen sind getrennte Delikte.
* **VwGH Ra 2019/11/0073** (`ECLI:AT:VWGH:2020:RA2019110073.L04`): Strafbar ist der Arbeitgeber, bei juristischen Personen das Organ
  nach § 9 VStG.
* **RS0051939** (`ECLI:AT:OGH0002:1983:RS0051939`): Eine Abgeltung der Verkürzung der Nachtruhe ist »im AZG nicht vorgesehen.«

VfGH, Rechtssätze mit dem Suchwort ‚Arbeitszeitgesetz‘ (27. Dezember 2026): 5 Treffer, alle gelesen.

* **VfGH B300/80** (`ECLI:AT:VFGH:1984:B300.1980`, 27. Juni 1984): »keine Bedenken gegen §28 in bezug auf die dadurch bewirkte
  strafrechtliche Haftung des Arbeitgebers und nicht des Dienstnehmers«.
* **VfGH B505/79** (`ECLI:AT:VFGH:1984:B505.1979`, 10. März 1984, zu § 28 Abs 1 und § 9 VStG): Strafen über den gewerberechtlichen
  Geschäftsführer einer Gesellschaft mit beschränkter Haftung waren nicht denkunmöglich (sinngemäß).
* B122/78 (`ECLI:AT:VFGH:1980:B122.1978`) betrifft § 17 und das Verfahren; B486/76 (`ECLI:AT:VFGH:1979:B486.1979`) und B204/71
  (`ECLI:AT:VFGH:1971:B204.1971`) betreffen den Ladenschluss. Zu § 28 sagen diese drei Rechtssätze nichts.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 28 Abs 2 Z 1 nennt ‚§ 20a Abs. 2 Z 1‘, Abs 2 Z 3 lit a und b ‚§ 20a Abs. 2 Z 2‘. § 20a Abs 2 hat seit BGBl. I Nr. 53/2018
  (1. September 2018) keine Ziffern mehr. Straffrei ist eine zu kurze Ruhezeit dadurch nicht unbedingt: Abs 2 Z 3 lit a nennt auch die
  tägliche Ruhezeit nach § 12 Abs 1 bis 2d, und wer ohne die Bedingungen des § 20a Abs 2 unterbricht, verletzt nahe liegend diese. Belegt
  ist das durch keine Entscheidung. `AZG.Strafen28.strafrahmen` gibt nur den Rahmen der Ziffer. Siehe die Fehlerseite der Website.

**Befunde:**

* Rufbereitschaft über das Erlaubte hinaus oder mangelhafte Aufzeichnungen: 20 bis 436 Euro, auch beim zweiten Mal
  (`azg_strafe_abs1`).
* Keine Aufzeichnungen: 72 bis 1 815 Euro, im Wiederholungsfall 145 bis 1 815 Euro (`azg_strafe_abs2`).
* Die Grenze um mehr als 20 % überschritten, im Wiederholungsfall: 218 bis 3 600 Euro (`azg_strafe_abs4`).

**Annahmen:**

* Beträge in Cent. `wiederholung`, `mehrAls20Prozent` und `ruheUnter8` sind Eingaben. Wann ein
  Wiederholungsfall vorliegt (etwa nach Tilgung, § 55 VStG), ist offen.
* `strengereStrafe`: Die Tat unterliegt nach anderen Vorschriften einer strengeren Strafe; dann gibt § 28 keinen Rahmen.
* `strafrahmenFuer` gibt keinen Rahmen, solange nicht feststeht, dass das AZG für die Person gilt (§ 1), oder wenn ein Organ einer
  Gebietskörperschaft gehandelt hat (Abs 12).
* `einstufung` nach Anhang III der Richtlinie 2006/22/EG ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert p28/abs9/satz1: Form der Angabe der verletzten Vorschrift im Straferkenntnis.
* @nicht-modelliert p28/abs9/satz2: Anmerkung zur Aufhebung des Abs 10.
* Die verletzten Pflichten selbst (andere Module) und die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 AZG, VwGH Ra 2017/11/0066 | `azg_strafe_abs2`, `azg_strafe_abs4`, `azg_strafe_vo561`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Strafen28

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open ARG.StrafenUndUebergang27 (Organ Anzeigestelle anzeigeAn)
open AZG.Geltungsbereich1 (Ausnahme azgGilt)

/-- Ab diesem Tag rechnet `strafrahmen` (§ 34 Abs 38). -/
def gelesenAb : Datum := ⟨2022, 6, 1⟩

/-- Seit diesem Tag nennt Abs 6 Z 1 lit a auch die Z 9. -/
def z9Ab : Datum := ⟨2025, 5, 31⟩

/-- Einstufung eines Verstoßes nach Anhang III der Richtlinie 2006/22/EG. -/
inductive Einstufung where
  | leicht
  | nichtErwaehnt
  | schwerwiegend
  | sehrSchwerwiegend
  | schwerste
  deriving DecidableEq, Repr

/-- Angelasteter Tatbestand mit der Ziffer des Absatzes. -/
inductive Tatbestand where
  | abs1 (z : Nat)
  | abs2 (z : Nat)
  | abs3 (z : Nat)
  | abs3a (z : Nat)
  | abs5 (z : Nat) (einstufung : Einstufung)
  | abs7 (z : Nat)
  deriving DecidableEq, Repr

/-- Rahmen in Cent. -/
structure Rahmen where
  von : Nat
  bis : Nat
  deriving DecidableEq, Repr

/-- § 28 Abs 4: Im Wiederholungsfall 218 bis 3 600 Euro, wenn die Grenze der Arbeitszeit (Abs 2 Z 1 oder Abs 3 Z 1) um mehr als 20 % überschritten
    wurde (Z 1) oder die tägliche Ruhezeit (Abs 2 Z 3 oder Abs 3 Z 5) weniger als acht Stunden betrug und keine kürzere zulässig war (Z 2).
    @key p28/abs4/satz1
    @key p28/abs4/z1
    @key p28/abs4/z2 -/
def abs4Greift (t : Tatbestand) (wiederholung mehrAls20Prozent ruheUnter8 kuerzerZulaessig : Bool) : Bool :=
  wiederholung &&
    ((mehrAls20Prozent && (t = .abs2 1 || t = .abs3 1)) || (ruheUnter8 && !kuerzerZulaessig && (t = .abs2 3 || t = .abs3 5)))

/-- § 28 Abs 6: Rahmen für Verstöße nach Abs 5 je Einstufung; die leichten teilen sich nach Ziffer: Z 8 (Kontrollgerät) eigener Rahmen.
    `none`: Ziffer nicht genannt.
    @key p28/abs6/satz1
    @key p28/abs6/z1/satz1
    @key p28/abs6/z1/lita
    @key p28/abs6/z1/litb
    @key p28/abs6/z2
    @key p28/abs6/z3
    @key p28/abs6/z4
    @key p28/abs6/s1 -/
def rahmenAbs6 (z9Genannt : Bool) (z : Nat) (e : Einstufung) (wiederholung : Bool) : Option Rahmen :=
  if z < 1 || 9 < z then none
  else match e with
  | .leicht | .nichtErwaehnt =>
    if z = 8 then some (if wiederholung then ⟨20000, 360000⟩ else ⟨14500, 218000⟩)
    else if z = 9 && !z9Genannt then none
    else some (if wiederholung then ⟨14500, 181500⟩ else ⟨7200, 181500⟩)
  | .schwerwiegend => some (if wiederholung then ⟨25000, 360000⟩ else ⟨20000, 218000⟩)
  | .sehrSchwerwiegend => some (if wiederholung then ⟨35000, 360000⟩ else ⟨30000, 218000⟩)
  | .schwerste => some (if wiederholung then ⟨45000, 360000⟩ else ⟨40000, 218000⟩)

/-- § 28 Abs 1 bis 7: Strafrahmen. `none`: andere Vorschrift strenger, Ziffer gibt es nicht oder Tag vor dem 1. Juni 2022.
    @key p28/abs1/satz1
    @key p28/abs1/z1
    @key p28/abs1/z2
    @key p28/abs1/z3
    @key p28/abs1/z4
    @key p28/abs1/z5
    @key p28/abs1/z6
    @key p28/abs1/s1
    @key p28/abs2/satz1
    @key p28/abs2/z1
    @key p28/abs2/z2
    @key p28/abs2/z3/satz1
    @key p28/abs2/z3/lita
    @key p28/abs2/z3/litb
    @key p28/abs2/z3/litc
    @key p28/abs2/z3/s1
    @key p28/abs2/z4
    @key p28/abs2/z5
    @key p28/abs2/z6
    @key p28/abs2/z7
    @key p28/abs2/s1
    @key p28/abs3/satz1
    @key p28/abs3/z1
    @key p28/abs3/z2
    @key p28/abs3/z3
    @key p28/abs3/z4
    @key p28/abs3/z5
    @key p28/abs3/z6
    @key p28/abs3/z7
    @key p28/abs3/z8
    @key p28/abs3/z9
    @key p28/abs3/s1
    @key p28/abs3a/satz1
    @key p28/abs3a/z1
    @key p28/abs3a/z2
    @key p28/abs3a/s1
    @key p28/abs5/satz1
    @key p28/abs5/z1
    @key p28/abs5/z2
    @key p28/abs5/z3
    @key p28/abs5/z4
    @key p28/abs5/z5
    @key p28/abs5/z6
    @key p28/abs5/z7
    @key p28/abs5/z8
    @key p28/abs5/z9
    @key p28/abs5/s1
    @key p28/abs7/satz1
    @key p28/abs7/z1
    @key p28/abs7/z2
    @key p28/abs7/z3
    @key p28/abs7/s1 -/
def strafrahmen (tag : Datum) (t : Tatbestand) (wiederholung mehrAls20Prozent ruheUnter8 kuerzerZulaessig strengereStrafe : Bool) :
    Option Rahmen :=
  if strengereStrafe || Datum.lt tag gelesenAb then none
  else
    let w12 : Rahmen := if wiederholung then ⟨14500, 181500⟩ else ⟨7200, 181500⟩
    let angehoben : Rahmen := ⟨21800, 360000⟩
    let greift := abs4Greift t wiederholung mehrAls20Prozent ruheUnter8 kuerzerZulaessig
    match t with
    | .abs1 z => if 1 ≤ z && z ≤ 6 then some ⟨2000, 43600⟩ else none
    | .abs2 z => if 1 ≤ z && z ≤ 7 then some (if greift then angehoben else w12) else none
    | .abs3 z => if 1 ≤ z && z ≤ 9 then some (if greift then angehoben else w12) else none
    | .abs3a z => if 1 ≤ z && z ≤ 2 then some (if wiederholung then ⟨20000, 360000⟩ else ⟨14500, 218000⟩) else none
    | .abs5 z e => rahmenAbs6 (!Datum.lt tag z9Ab) z e wiederholung
    | .abs7 z => if 1 ≤ z && z ≤ 3 then some (if wiederholung then ⟨36000, 360000⟩ else ⟨21800, 218000⟩) else none

/-- § 28 Abs 8: Aufzeichnungsverstöße sind für jede Person gesondert zu bestrafen, wenn durch das Fehlen die Feststellung der Arbeitszeit
    unmöglich oder unzumutbar wird. Sonst sagt Abs 8 nichts (`offen`).
    @key p28/abs8 -/
def gesondertJePerson (aufzeichnungenFehlen : Bool) (feststellungUnmoeglichOderUnzumutbar : Wertung) : Wertung :=
  if aufzeichnungenFehlen && feststellungUnmoeglichOderUnzumutbar = .ja then .ja else .offen

/-- § 28 Abs 11: Nicht im Inland begangene Übertretungen nach Abs 1 bis 7 gelten dort begangen, wo sie festgestellt wurden.
    @key p28/abs11 -/
def tatortIstFeststellungsort (imInland : Bool) : Option Bool := if imInland then none else some true

/-- § 28 Abs 12: Gegen ein Organ einer Gebietskörperschaft gibt es keine Strafe, sondern eine Anzeige.
    @key p28/abs12/satz1
    @key p28/abs12/satz2 -/
def organFolge (o : Organ) : Option Anzeigestelle := anzeigeAn o

/-- § 28 samt Geltungsbereich (§ 1) und Abs 12: Strafrahmen für die Zuwiderhandlung bei einer Person im Alter `alter` mit den genannten
    Ausnahmen des § 1 Abs 2, begangen durch `organ`. `none`: Das AZG gilt nicht oder das steht nicht fest, ein Organ einer
    Gebietskörperschaft hat gehandelt (dann Anzeige, `organFolge`) oder `strafrahmen` hat keinen Rahmen. -/
def strafrahmenFuer (tag : Datum) (alter : Nat) (ausnahmen : List Ausnahme) (organ : Organ) (t : Tatbestand)
    (wiederholung mehrAls20Prozent ruheUnter8 kuerzerZulaessig strengereStrafe : Bool) : Option Rahmen :=
  if azgGilt tag alter ausnahmen = .ja && (organFolge organ).isNone then
    strafrahmen tag t wiederholung mehrAls20Prozent ruheUnter8 kuerzerZulaessig strengereStrafe
  else none

/-! ## Sätze -/

/-- Kein Rahmen, wo das Gesetz nicht gilt oder nicht feststeht oder ein Organ einer Gebietskörperschaft gehandelt hat. -/
theorem azg_strafe_ausnahmen :
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .keinOrgan (.abs2 1) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .keinOrgan (.abs2 1) true true false false false = some ⟨21800, 360000⟩ ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .keinOrgan (.abs2 3) true false true false false = some ⟨21800, 360000⟩ ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .keinOrgan (.abs2 3) true false true true false = some ⟨14500, 181500⟩ ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [.z3Baeckerei] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [.z8 .ja .ja .ja .nein] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [.z6 .offen .offen] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 17 [] .keinOrgan (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .bundOderLand (.abs2 1) false false false false false = none ∧
    strafrahmenFuer ⟨2026, 3, 2⟩ 40 [] .sonstigeGebietskoerperschaft (.abs2 1) false false false false false = none := by
  decide +kernel

/-- Abs 1: 20 bis 436 Euro, ohne Zuschlag im Wiederholungsfall. -/
theorem azg_strafe_abs1 :
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 2) false false false false false = some ⟨2000, 43600⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 3) true true true false false = some ⟨2000, 43600⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 6) false false false false false = some ⟨2000, 43600⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 7) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 0) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs1 1) false false false false true = none ∧
    strafrahmen ⟨2022, 6, 1⟩ (.abs1 1) false false false false false = some ⟨2000, 43600⟩ ∧
    strafrahmen ⟨2022, 5, 31⟩ (.abs1 1) false false false false false = none := by decide +kernel

/-- Abs 2 und 3. -/
theorem azg_strafe_abs2 :
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 7) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 7) true true true false false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 8) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 0) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3 9) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3 10) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3 0) false false false false false = none := by decide +kernel

/-- Abs 4 nur im Wiederholungsfall, bei mehr als 20 % oder Ruhe unter acht Stunden. -/
theorem azg_strafe_abs4 :
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 1) true true false false false = some ⟨21800, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 1) false true false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 1) true false true false false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 3) true false true false false = some ⟨21800, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 3) true false true true false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 3) true true false false false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3 1) true true false false false = some ⟨21800, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3 5) true false true false false = some ⟨21800, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs2 2) true true true false false = some ⟨14500, 181500⟩ := by decide +kernel

/-- Abs 3a und 7. -/
theorem azg_strafe_abs3a :
    strafrahmen ⟨2026, 3, 2⟩ (.abs3a 1) false false false false false = some ⟨14500, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3a 2) true false false false false = some ⟨20000, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3a 3) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs3a 0) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs7 1) false false false false false = some ⟨21800, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs7 3) true false false false false = some ⟨36000, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs7 4) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs7 0) false false false false false = none := by decide +kernel

/-- Verstöße gegen die Verordnung (EG) Nr. 561/2006 nach Schwere; Z 9 erst seit 31. Mai 2025 genannt. -/
theorem azg_strafe_vo561 :
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 1 .leicht) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 1 .nichtErwaehnt) true false false false false = some ⟨14500, 181500⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 8 .leicht) false false false false false = some ⟨14500, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 8 .leicht) true false false false false = some ⟨20000, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .schwerwiegend) false false false false false = some ⟨20000, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .schwerwiegend) true false false false false = some ⟨25000, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .sehrSchwerwiegend) false false false false false = some ⟨30000, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .sehrSchwerwiegend) true false false false false = some ⟨35000, 360000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .schwerste) false false false false false = some ⟨40000, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 2 .schwerste) true false false false false = some ⟨45000, 360000⟩ ∧
    strafrahmen ⟨2025, 5, 31⟩ (.abs5 9 .leicht) false false false false false = some ⟨7200, 181500⟩ ∧
    strafrahmen ⟨2025, 5, 30⟩ (.abs5 9 .leicht) false false false false false = none ∧
    strafrahmen ⟨2025, 5, 30⟩ (.abs5 9 .schwerwiegend) false false false false false = some ⟨20000, 218000⟩ ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 10 .leicht) false false false false false = none ∧
    strafrahmen ⟨2026, 3, 2⟩ (.abs5 0 .schwerste) false false false false false = none := by decide +kernel

/-- Gesondert je Person, Tatort, Organe. -/
theorem azg_strafe_verfahren :
    gesondertJePerson true .ja = .ja ∧ gesondertJePerson true .nein = .offen ∧ gesondertJePerson false .ja = .offen ∧
    tatortIstFeststellungsort false = some true ∧ tatortIstFeststellungsort true = none ∧
    organFolge .bundOderLand = some .oberstesOrgan ∧ organFolge .sonstigeGebietskoerperschaft = some .aufsichtsbehoerde ∧
    organFolge .keinOrgan = none := by decide

end AustrianLawLean.AZG.Strafen28
