import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GmbHG.Uebergang1994
import AustrianLawLean.GmbHG.Uebergang1998
import AustrianLawLean.GmbHG.Uebergang2001

/-!
# Ab wann gelten die Änderungen? (Art. 6 § 1, Art. 8, Art. 10 § 2, Art. 17, Art. 96 UGB)

Mehrere Novellen des UGB (früher HGB) sagen nur, ab wann ihre Änderungen gelten: ab einem Tag, für Geschäftsjahre, die nach einem Stichtag beginnen oder enden, für Handlungen oder für Verfahren nach einem Stichtag. Das Modul sammelt diese Anordnungen in einer Datentabelle mit einer Funktion, dazu die Schilling-Regeln für Jahresabschlüsse beim Euro-Übergang und die Sonderregel für Kreditinstitute. Die übrigen Regeln von Art. 17 aus BGBl. Nr. 304/1996 stehen in `UGB.UebergangRechnungslegung1996`.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): Art. 5 (`NOR40216776`), Art. 8 (`NOR40248511`), Art. 15 (`NOR40181542`), Art. 6 § 1 (`NOR12160376`), Art. 8 (`NOR12160297`), Art. 10 § 2 (`NOR40161187`), Art. 17 (`NOR12160289`), Art. 17 (`NOR12160318`), Art. 96 (`NOR40021748`).

Zitate:
* **Art. 6 § 1 UGB (BGBl. I Nr. 49/1999):**
  * Art 6 § 1: „Die Bestimmungen dieses Bundesgesetzes können erstmalig auf Geschäftsjahre angewendet werden, die nach dem 31. Dezember 1997 beginnen.“
* **Art. 8 UGB (BGBl. Nr. 153/1994):**
  * Art 8 Abs 1: „Art. I Z 1, 2, 3 lit. a, Z 4 und 5, Art. II sowie Art. IV bis VII dieses Bundesgesetzes treten mit 1. März 1994 in Kraft.“
  * Art 8 Abs 2: „Art. I Z 3 lit. b und Z 6 dieses Bundesgesetzes treten mit 1. Jänner 1995 in Kraft.“
  * Art 8 Abs 3 Satz 1: „Art. I Z 1, 2, 3 lit. a, Z 4 und 5 und Art. II sind auf Verfahren anzuwenden, die nach dem 28. Februar 1994 eingeleitet werden.“
  * Art 8 Abs 3 Satz 2: „Wird der Konkurs wieder aufgenommen (§ 158 Abs. 2 KO), so ist der Tag des Wiederaufnahmebeschlusses maßgebend.“
  * Art 8 Abs 4: „Stellt der Gemeinschuldner in einem am 1. März 1994 anhängigen Konkursverfahren den Antrag auf Abschluß eines Zwangsausgleichs, so ist § 147 KO in der Fassung des Art. I Z 4 anzuwenden.“
  * Art 8 Abs 5: „§ 277 HGB in der Fassung des Art. IV Z 2 dieses Bundesgesetzes, §§ 104, 125, 126, 127, 188, 195, 211 und 258 AktG in der Fassung des Art. V dieses Bundesgesetzes sowie die §§ 22 und 35 GmbHG in der Fassung des Art. VI Z 3 und 4 dieses Bundesgesetzes sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1993 beginnen.“
  * Art 8 Abs 6: „§ 31a GGG (einschließlich der in dieser Gesetzesstelle genannten Ausgangsgrundlage für die Neufestsetzung fester Gebühren) ist auch für die in Art. VII zahlenmäßig angeführten Beträge anzuwenden.“
  * Art 8 Abs 7: „Art. VII ist auf Verfahren anzuwenden, die nach dem 28. Februar 1994 eingeleitet werden.“
* **Art. 10 § 2 UGB (BGBl. I Nr. 125/1998):**
  * Art 10 § 2 Abs 1 Satz 1: „Die §§ 193, 223, 237, 265 und 277 HGB in der Fassung dieses Bundesgesetzes sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1998 enden.“
  * Art 10 § 2 Abs 1 Satz 2: „Die Jahres- und Konzernabschlüsse von Geschäftsjahren, die vor dem 1. Jänner 2002 enden, dürfen auch noch in Schilling aufgestellt werden.“
  * Art 10 § 2 Abs 1 Satz 3: „In diesem Fall sind vorgeschriebene Angaben weiterhin in Schilling zu machen und die §§ 223 Abs. 2 sowie 277 Abs. 3 HGB in der bisher geltenden Fassung anzuwenden.“
  * Art 10 § 2 Abs 2 Satz 1: „Bei Aufstellung des Jahresabschlusses und des Konzernabschlusses in Euro ist § 223 Abs. 2 HGB mit der Maßgabe anzuwenden, daß zu jedem Posten der entsprechende Betrag des vorhergehenden Geschäftsjahrs in Euro zu dem vom Rat der Europäischen Union gemäß Artikel 109l Abs. 4 erster Satz des EG-Vertrages unwiderruflich festgelegten Umrechnungskurs anzugeben ist.“
  * Art 10 § 2 Abs 2 Satz 2: „Gleiches gilt für die Angaben nach § 226 Abs. 1 HGB.“
  * Art 10 § 2 Abs 4: „Art. I § 7 ist erstmals auf nach dem 31. Dezember 1997 endende Geschäftsjahre anzuwenden.“
* **Art. 17 UGB (BGBl. Nr. 532/1993):**
  * Art 17: „Das Rechnungslegungsgesetz, BGBl. Nr. 475/1990, wird wie folgt geändert: Art. XI Abs. 2 wird folgender Satz angefügt: … Abweichend davon treten die §§ 244 bis 267 mit 1. Jänner 1995 in Kraft, sofern das Mutterunternehmen ein Kreditinstitut ist.“
* **Art. 96 UGB (BGBl. I Nr. 98/2001):**
  * Art 96 Z 1: „Die Bestimmungen dieses Abschnitts treten - soweit im Folgenden nichts anderes bestimmt ist - mit 1. Jänner 2002 in Kraft.“
  * Art 96 Z 2 Satz 1: „und 3.“
  * Art 96 Z 4: „Die Art. 36 Z 2 (§ 258 Abs. 1 AktG), 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 61 Z 4 und 5 (§§ 137 Abs. 1, 142 Kartellgesetz), 69 Z 7 (§ 186 Notariatsordnung), 74 Z 3 und 4 (§§ 20, 21 Produktsicherheitsgesetz 1994), 75 Z 9 (§ 57 Rechtsanwaltsordnung), 80 Z 2 (§ 41 Rohrleitungsgesetz), 81 (Scheckgesetz), 83 Z 2 (§ 11 Abs. 2 Tiroler Grundbuchsanlegungsreichsgesetz), 83 Z 2 (§ 11 Abs. 2 Vorarlberger Grundbuchsanlegungsreichsgesetz) sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind.“
  * Art 96 Z 5: „– 30.“
* **Art. 5 UGB (BGBl. I Nr. 63/2019):**
  * Art 5: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2017/828 zur Änderung der Richtlinie 2007/36/EG im Hinblick auf die Förderung der langfristigen Mitwirkung der Aktionäre, ABl. Nr. L 132 vom 20.5.2017 S. 1, umgesetzt.“
* **Art. 8 UGB (BGBl. I Nr. 186/2022):**
  * Art 8: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2019/1151 zur Änderung der Richtlinie (EU) 2017/1132 im Hinblick auf den Einsatz digitaler Werkzeuge und Verfahren im Gesellschaftsrecht, ABl. Nr. L 186 vom 11.07.2019 S. 80.“
* **Art. 15 UGB (BGBl. I Nr. 43/2016):**
  * Art 15: „Mit diesem Bundesgesetz wird die Richtlinie 2014/56/EU Richtlinie 2014/56/EU zur Änderung der Richtlinie 2006/43/EG über Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen, ABl. Nr. L 158 vom 27.05.2014 S. 196 umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: je ‚UGB Art5‘, ‚Art6‘, ‚Art8‘, ‚Art10‘, ‚Art15‘, ‚Art17‘, ‚Art96‘ und dasselbe mit ‚HGB‘ (Rechtssätze). Ein Treffer unter ‚HGB Art8‘ (RS0018333) betrifft Art. 8 Nr. 21 der Vierten Einführungsverordnung zum HGB (Eigentumsvorbehalt), nicht diese Artikel; alle übrigen 0. Das heißt nur, dass unter diesen Abfragen nichts verzeichnet ist. VwGH und VfGH zu diesen Artikeln: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚erstmals‘ und das Schweigen über Früheres:** Wo der Text ‚erstmals‘ oder ein Inkrafttreten nennt, schließt das Modell Früheres aus. Bei Verfahren (Art. 8 Abs 3 und 7) und Handlungen (Art. 96 Z 4) sagt der Text das nicht; dort ‚nicht geregelt‘.
* **Art. 96 Z 2:** Vom Satz steht im RIS nur ‚und 3.‘ und eine Anmerkung zu anderen Rechtsvorschriften; er ist nicht ausgewertet.
* **Art. 10 § 2 Abs 2:** Eine Rundung nennt der Text nicht.

## Befunde

* **Grenztage (`tabelle_grenzen`, `greift_grenzen`):** Jede Zeile greift ab dem Tag nach dem Stichtag.
* **Erlaubnis statt Pflicht (`zeilen_merkmale`):** Art. 6 § 1 gibt nur die Möglichkeit zur erstmaligen Anwendung.
* **Kreditinstitute (`konzernKreditinstitut_grenzen`):** Die §§ 244 bis 267 gelten für sie erst ab 1. Jänner 1995.
* **Schilling (`schillingAbschluss_grenzen`, `vorjahrInEuroCent_beispiele`):** Abschlüsse von Geschäftsjahren, die vor 2002 enden, durften noch in Schilling aufgestellt werden; in Euro sind die Vorjahresbeträge umgerechnet anzugeben.
* **Verhältnis zum GmbHG (`wie_gmbhg`):** Die Zeilen zu Art. 8 Abs 5 und Art. 96 Z 4 stimmen mit den Modulen zum GmbHG überein.

**Annahmen:**

* Der Kurs 13,7603 S je Euro ist die Annahme von `GmbHG.Uebergang1998.kursA10p6`; der Text verweist auf den Rat der Europäischen Union.
* Tage als gültige Kalendertage (`GmbHG`-Bauart), verglichen nur kalendarisch.

## Nicht modelliert

Der Inhalt der geänderten Bestimmungen selbst (AktG, KO, GGG, ZPO u. a.) ist nicht modelliert.

* @nicht-modelliert art5/t1: EU-Umsetzungshinweis; er nennt weder Voraussetzung noch Rechtsfolge, Frist oder Tag.
* @nicht-modelliert art8@NOR40248511/t1: EU-Umsetzungshinweis; er nennt weder Voraussetzung noch Rechtsfolge, Frist oder Tag.
* @nicht-modelliert art15/t1: EU-Umsetzungshinweis; er nennt weder Voraussetzung noch Rechtsfolge, Frist oder Tag. Der Richtlinienname ist im RIS doppelt geschrieben.
* @nicht-modelliert art8@NOR12160297/abs3/satz2: Konkursordnung: Tag des Wiederaufnahmebeschlusses; gerechnet in `GmbHG.Uebergang1994.massgeblicherTag8_94` (wortgleich), Verfahren von 1994.
* @nicht-modelliert art8@NOR12160297/abs4: Zwangsausgleich im Konkurs, anhängig am 1. März 1994; gerechnet in `GmbHG.Uebergang1994.zwangsausgleich8_94` (wortgleich).
* @nicht-modelliert art8@NOR12160297/abs6: Verweis auf § 31a GGG für Gebührenbeträge; gerechnet in `GmbHG.Uebergang1994.ggg31a8_94` (wortgleich).
* @nicht-modelliert art10p2/abs3: Nur Anmerkung des RIS (aufgehoben durch BGBl. I Nr. 41/2001).
* @nicht-modelliert art96/z2/satz1: Im RIS steht nur ‚und 3.‘; der zugehörige Text betrifft andere Rechtsvorschriften.
* @nicht-modelliert art96/z2/satz2: Anmerkung des RIS ohne Normtext.
* @nicht-modelliert art96/z5: Nur Anmerkung des RIS (betrifft andere Rechtsvorschriften), kein Normtext.

## Mutationstest

131 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 6 § 1, Art. 8, Art. 10 § 2, Art. 17, Art. 96 UGB (Anwendungsbeginn) | `tabelle_grenzen`, `greift_grenzen`, `schillingAbschluss_grenzen`, `wie_gmbhg`

namespace AustrianLawLean.UGB.UebergangAnwendungsbeginn

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Die Datentabelle -/

/-- Woran eine Zeile anknüpft. -/
inductive Anknuepfung where
  /-- Ein Teil tritt an einem Tag in Kraft (maßgeblich der Tag selbst). -/
  | inkrafttreten
  /-- Geschäftsjahre, die nach dem Stichtag beginnen (maßgeblich der Beginn). -/
  | beginn
  /-- Geschäftsjahre, die nach dem Stichtag enden (maßgeblich das Ende). -/
  | ende
  /-- Handlungen, die nach dem Stichtag gesetzt werden. -/
  | handlung
  /-- Verfahren, die nach dem Stichtag eingeleitet werden (bei Wiederaufnahme des Konkurses der Tag des Beschlusses, `GmbHG.Uebergang1994.massgeblicherTag8_94`). -/
  | verfahrenseinleitung
  deriving DecidableEq, Repr

/-- Wie der Text es anordnet: Pflicht (‚ist/sind anzuwenden‘, ‚tritt in Kraft‘) oder Erlaubnis (‚können … angewendet werden‘). -/
inductive Art where
  | pflicht
  | erlaubnis
  deriving DecidableEq, Repr

/-- Was der Text zu einem früheren Zeitpunkt sagt. -/
inductive Davor where
  /-- ‚erstmals‘, ‚erstmalig‘ oder Inkrafttreten: früher nicht anzuwenden. -/
  | nichtVorher
  /-- ‚anzuwenden, die nach …‘ ohne ‚erstmals‘: über Früheres sagt der Text nichts. -/
  | schweigt
  deriving DecidableEq, Repr

/-- Eine Zeile der Übergangsbestimmungen: welche Vorschriften ab wann gelten. Die Angaben stammen aus dem Wortlaut; `stichtag` ist der Tag, nach dem (‚nach dem‘) bzw. bis zu dessen Ende (Inkrafttreten am Folgetag) die Zeile noch nicht greift. -/
structure Zeile where
  /-- Der Artikel und Absatz. -/
  fundstelle : String
  /-- Die betroffenen Bestimmungen, in Worten. -/
  bestimmungen : String
  anknuepfung : Anknuepfung
  art : Art
  davor : Davor
  stichtag : Datum
  deriving DecidableEq, Repr

/-- **Art 8 Abs 1 (BGBl. Nr. 153/1994):** Art. I Z 1 bis 3 lit. a, Z 4 und 5, Art. II, Art. IV bis VII in Kraft mit 1. März 1994.
    * @key art8@NOR12160297/abs1 -/
def art8abs1 : Zeile := ⟨"Art 8 Abs 1 (1994)", "Art. I Z 1, 2, 3 lit. a, Z 4 und 5, Art. II, Art. IV bis VII", .inkrafttreten, .pflicht, .nichtVorher, ⟨1994, 2, 28⟩⟩

/-- **Art 8 Abs 2:** Art. I Z 3 lit. b und Z 6 in Kraft mit 1. Jänner 1995.
    * @key art8@NOR12160297/abs2 -/
def art8abs2 : Zeile := ⟨"Art 8 Abs 2 (1994)", "Art. I Z 3 lit. b und Z 6", .inkrafttreten, .pflicht, .nichtVorher, ⟨1994, 12, 31⟩⟩

/-- **Art 8 Abs 3 Satz 1:** Art. I Z 1, 2, 3 lit. a, Z 4 und 5 und Art. II auf Verfahren, die nach dem 28. Februar 1994 eingeleitet werden.
    * @key art8@NOR12160297/abs3/satz1 -/
def art8abs3 : Zeile := ⟨"Art 8 Abs 3 (1994)", "Art. I Z 1, 2, 3 lit. a, Z 4 und 5, Art. II (Konkursordnung)", .verfahrenseinleitung, .pflicht, .schweigt, ⟨1994, 2, 28⟩⟩

/-- **Art 8 Abs 5:** § 277 HGB, §§ 104, 125, 126, 127, 188, 195, 211, 258 AktG, §§ 22 und 35 GmbHG erstmals auf Geschäftsjahre, die nach dem 31. Dezember 1993 beginnen.
    * @key art8@NOR12160297/abs5 -/
def art8abs5 : Zeile := ⟨"Art 8 Abs 5 (1994)", "§ 277 HGB, §§ 104, 125, 126, 127, 188, 195, 211, 258 AktG, §§ 22, 35 GmbHG", .beginn, .pflicht, .nichtVorher, ⟨1993, 12, 31⟩⟩

/-- **Art 8 Abs 7:** Art. VII auf Verfahren, die nach dem 28. Februar 1994 eingeleitet werden.
    * @key art8@NOR12160297/abs7 -/
def art8abs7 : Zeile := ⟨"Art 8 Abs 7 (1994)", "Art. VII", .verfahrenseinleitung, .pflicht, .schweigt, ⟨1994, 2, 28⟩⟩

/-- **Art 6 § 1 (BGBl. I Nr. 49/1999):** Das Gesetz kann erstmalig auf Geschäftsjahre angewendet werden, die nach dem 31. Dezember 1997 beginnen (Erlaubnis).
    * @key art6p1/t1 -/
def art6p1 : Zeile := ⟨"Art 6 § 1 (1999)", "die Bestimmungen des Bundesgesetzes BGBl. I Nr. 49/1999", .beginn, .erlaubnis, .nichtVorher, ⟨1997, 12, 31⟩⟩

/-- **Art 10 § 2 Abs 1 Satz 1 (1. Euro-JuBeG):** §§ 193, 223, 237, 265 und 277 HGB erstmals auf Geschäftsjahre, die nach dem 31. Dezember 1998 enden.
    * @key art10p2/abs1/satz1 -/
def art10p2abs1 : Zeile := ⟨"Art 10 § 2 Abs 1 (1998)", "§§ 193, 223, 237, 265, 277 HGB", .ende, .pflicht, .nichtVorher, ⟨1998, 12, 31⟩⟩

/-- **Art 10 § 2 Abs 4:** Art. I § 7 erstmals auf Geschäftsjahre, die nach dem 31. Dezember 1997 enden. Was Art. I § 7 regelt, ist nicht gelesen.
    * @key art10p2/abs4 -/
def art10p2abs4 : Zeile := ⟨"Art 10 § 2 Abs 4 (1998)", "Art. I § 7 des 1. Euro-Justiz-Begleitgesetzes", .ende, .pflicht, .nichtVorher, ⟨1997, 12, 31⟩⟩

/-- **Art 17 Abs 2 Satz 1 (BGBl. Nr. 304/1996):** Art. I erstmalig auf das nach dem 30. Juni 1996 beginnende Geschäftsjahr, soweit nichts anderes angeordnet ist (Abs 3 ff, `UGB.UebergangRechnungslegung1996`).
    * @key art17@NOR12160318/abs2/satz1 -/
def art17abs2 : Zeile := ⟨"Art 17 Abs 2 (1996)", "Art. I (HGB), soweit nichts anderes angeordnet ist", .beginn, .pflicht, .nichtVorher, ⟨1996, 6, 30⟩⟩

/-- **Art 17 Abs 6 Satz 1:** § 198 Abs 7 HGB erstmalig mit 1. Jänner 1998.
    * @key art17@NOR12160318/abs6/satz1 -/
def art17abs6 : Zeile := ⟨"Art 17 Abs 6 (1996)", "§ 198 Abs. 7 HGB", .inkrafttreten, .pflicht, .nichtVorher, ⟨1997, 12, 31⟩⟩

/-- **Art 17 (BGBl. Nr. 532/1993):** ändert Art XI Abs 2 RLG: §§ 244 bis 267 treten mit 1. Jänner 1995 in Kraft, sofern das Mutterunternehmen ein Kreditinstitut ist (`konzernKreditinstitut`).
    * @key art17@NOR12160289/t1 -/
def art17abs93 : Zeile := ⟨"Art 17 (1993)", "§§ 244 bis 267 (Konzernabschluss), Mutterunternehmen ist Kreditinstitut", .inkrafttreten, .pflicht, .nichtVorher, ⟨1994, 12, 31⟩⟩

/-- **Art 96 Z 1 (BGBl. I Nr. 98/2001):** Die Bestimmungen des Abschnitts treten, soweit nichts anderes bestimmt ist, mit 1. Jänner 2002 in Kraft.
    * @key art96/z1 -/
def art96z1 : Zeile := ⟨"Art 96 Z 1 (2001)", "die Bestimmungen des Abschnitts", .inkrafttreten, .pflicht, .nichtVorher, ⟨2001, 12, 31⟩⟩

/-- **Art 96 Z 4:** u. a. Art. 58 (HGB) auf Handlungen, die nach dem 31. Dezember 2001 gesetzt worden sind. Die weiteren Artikel der Ziffer rechnet `GmbHG.Uebergang2001.genanntA96`.
    * @key art96/z4 -/
def art96z4 : Zeile := ⟨"Art 96 Z 4 (2001)", "Art. 58 (HGB) und die übrigen in Z 4 genannten Stellen", .handlung, .pflicht, .schweigt, ⟨2001, 12, 31⟩⟩

/-- Die Zeilen der Tabelle. -/
def tabelle : List Zeile :=
  [art8abs1, art8abs2, art8abs3, art8abs5, art8abs7, art6p1, art10p2abs1, art10p2abs4, art17abs2, art17abs6,
   art17abs93, art96z1, art96z4]

/-! ## Die Funktion -/

/-- **Art 6 § 1, Art 8 (1994), Art 10 § 2, Art 17 (1993 und 1996), Art 96:** Greift die Zeile für den maßgeblichen Tag `tag` (Tag, Beginn oder Ende des Geschäftsjahrs, Tag der Handlung oder der Verfahrenseinleitung, je nach Anknüpfung)? Nach dem Stichtag `besteht` die Pflicht bzw. Erlaubnis; davor `ausgeschlossen`, wenn der Text ‚erstmals‘ sagt oder ein Inkrafttreten nennt, sonst ‚nicht geregelt‘.
    * @key art6p1/t1
    * @key art8@NOR12160297/abs3/satz1
    * @key art8@NOR12160297/abs5
    * @key art8@NOR12160297/abs7
    * @key art10p2/abs1/satz1
    * @key art10p2/abs4
    * @key art17@NOR12160318/abs2/satz1
    * @key art96/z4 -/
def greift (z : Zeile) (tag : KalenderTag) : Ausgang :=
  if Datum.lt z.stichtag tag.val then .besteht
  else match z.davor with
    | .nichtVorher => .ausgeschlossen
    | .schweigt => .nichtGeregelt

/-- **Art 17 (BGBl. Nr. 532/1993):** Treten die §§ 244 bis 267 für dieses Mutterunternehmen am Tag `tag` nach dieser Bestimmung in Kraft? Für ein Kreditinstitut nach `art17abs93` (ab 1. Jänner 1995, davor nicht); für andere Mutterunternehmen sagt Art 17 nichts.
    * @key art17@NOR12160289/t1 -/
def konzernKreditinstitut (kreditinstitut : Bool) (tag : KalenderTag) : Ausgang :=
  if kreditinstitut then greift art17abs93 tag else .nichtGeregelt

/-! ## Schilling und Euro im Jahresabschluss (Art 10 § 2) -/

/-- **Art 10 § 2 Abs 1 Satz 2:** Darf der Jahres- oder Konzernabschluss eines Geschäftsjahrs, das am Tag `ende` endet, noch in Schilling aufgestellt werden? ‚vor dem 1. Jänner 2002 enden‘: `besteht`; für spätere sagt der Satz nichts.
    * @key art10p2/abs1/satz2 -/
def schillingAbschluss (ende : KalenderTag) : Ausgang :=
  if Datum.lt ende.val ⟨2002, 1, 1⟩ then .besteht else .nichtGeregelt

/-- Welche Angaben und Fassungen gelten, wenn der Abschluss in Schilling aufgestellt wird (Abs 1 Satz 3). -/
inductive Angaben where
  /-- Angaben in Schilling, §§ 223 Abs 2 und 277 Abs 3 HGB in der bisher geltenden Fassung. -/
  | schillingBisher
  /-- Satz 3 sagt nichts. -/
  | ohneRegel
  deriving DecidableEq, Repr

/-- **Art 10 § 2 Abs 1 Satz 3:** ‚In diesem Fall‘ (Aufstellung in Schilling nach Satz 2, also auch nur bei Geschäftsjahren, die vor 2002 enden) Angaben weiter in Schilling und §§ 223 Abs 2, 277 Abs 3 HGB in der bisherigen Fassung.
    * @key art10p2/abs1/satz3 -/
def angabenBei (inSchilling : Bool) (ende : KalenderTag) : Angaben :=
  if inSchilling && schillingAbschluss ende == .besteht then .schillingBisher else .ohneRegel

/-- **Art 10 § 2 Abs 2:** Bei Abschluss in Euro ist zu jedem Posten (und zu den Angaben nach § 226 Abs 1 HGB) der Vorjahresbetrag in Euro zum festgelegten Kurs anzugeben. Für einen Vorjahresbetrag in Groschen die Grenzen in Cent: abgerundet und aufgerundet. Der Text nennt keine Rundung; der Kurs 13,7603 S je Euro ist die Annahme `GmbHG.Uebergang1998.kursA10p6`.
    * @key art10p2/abs2/satz1
    * @key art10p2/abs2/satz2 -/
def vorjahrInEuroCent (groschen : Nat) : Nat × Nat :=
  let z := groschen * 10000
  let k := GmbHG.Uebergang1998.kursA10p6
  (z / k, (z + k - 1) / k)

/-! ## Sätze -/

/-- **Grenztage aller Zeilen:** Am Stichtag greift keine, am Folgetag jede. -/
theorem tabelle_grenzen :
    tabelle.all (fun z => decide (Datum.lt z.stichtag z.stichtag = false) &&
      decide (Datum.lt z.stichtag z.stichtag.folgetag = true)) = true := by decide

/-- **Grenztage, Zeile für Zeile:** Stichtag und Folgetag. Zeilen mit ‚erstmals‘ oder Inkrafttreten schließen früher aus, die Verfahrens- und Handlungszeilen sagen nichts. -/
theorem greift_grenzen :
    greift art8abs1 (kt 1994 2 28) = .ausgeschlossen ∧ greift art8abs1 (kt 1994 3 1) = .besteht ∧
    greift art8abs2 (kt 1994 12 31) = .ausgeschlossen ∧ greift art8abs2 (kt 1995 1 1) = .besteht ∧
    greift art8abs3 (kt 1994 2 28) = .nichtGeregelt ∧ greift art8abs3 (kt 1994 3 1) = .besteht ∧
    greift art8abs5 (kt 1993 12 31) = .ausgeschlossen ∧ greift art8abs5 (kt 1994 1 1) = .besteht ∧
    greift art8abs7 (kt 1994 2 28) = .nichtGeregelt ∧ greift art8abs7 (kt 1994 3 1) = .besteht ∧
    greift art6p1 (kt 1997 12 31) = .ausgeschlossen ∧ greift art6p1 (kt 1998 1 1) = .besteht ∧
    greift art10p2abs1 (kt 1998 12 31) = .ausgeschlossen ∧ greift art10p2abs1 (kt 1999 1 1) = .besteht ∧
    greift art10p2abs4 (kt 1997 12 31) = .ausgeschlossen ∧ greift art10p2abs4 (kt 1998 1 1) = .besteht ∧
    greift art17abs2 (kt 1996 6 30) = .ausgeschlossen ∧ greift art17abs2 (kt 1996 7 1) = .besteht ∧
    greift art17abs6 (kt 1997 12 31) = .ausgeschlossen ∧ greift art17abs6 (kt 1998 1 1) = .besteht ∧
    greift art96z1 (kt 2001 12 31) = .ausgeschlossen ∧ greift art96z1 (kt 2002 1 1) = .besteht ∧
    greift art96z4 (kt 2001 12 31) = .nichtGeregelt ∧ greift art96z4 (kt 2002 1 1) = .besteht := by decide

/-- **Verwendungszweck der Zeilen:** Art 6 § 1 ist eine Erlaubnis, die übrigen Zeilen sind Pflichten oder Inkrafttreten; die Anknüpfungen sind die des Textes. -/
theorem zeilen_merkmale :
    art6p1.art = .erlaubnis ∧ tabelle.all (fun z => z.fundstelle == art6p1.fundstelle || decide (z.art = .pflicht)) = true ∧
    art10p2abs1.anknuepfung = .ende ∧ art8abs5.anknuepfung = .beginn ∧ art8abs3.anknuepfung = .verfahrenseinleitung ∧
    art96z4.anknuepfung = .handlung ∧ art96z1.anknuepfung = .inkrafttreten := by decide

/-- **Die Tabelle, Zeile für Zeile:** Fundstelle, Anknüpfung, Pflicht oder Erlaubnis und was der Text zu Früherem sagt. -/
theorem tabelle_zeilen :
    tabelle.map (fun z => (z.fundstelle, z.anknuepfung, z.art, z.davor)) =
      [("Art 8 Abs 1 (1994)", .inkrafttreten, .pflicht, .nichtVorher),
       ("Art 8 Abs 2 (1994)", .inkrafttreten, .pflicht, .nichtVorher),
       ("Art 8 Abs 3 (1994)", .verfahrenseinleitung, .pflicht, .schweigt),
       ("Art 8 Abs 5 (1994)", .beginn, .pflicht, .nichtVorher),
       ("Art 8 Abs 7 (1994)", .verfahrenseinleitung, .pflicht, .schweigt),
       ("Art 6 § 1 (1999)", .beginn, .erlaubnis, .nichtVorher),
       ("Art 10 § 2 Abs 1 (1998)", .ende, .pflicht, .nichtVorher),
       ("Art 10 § 2 Abs 4 (1998)", .ende, .pflicht, .nichtVorher),
       ("Art 17 Abs 2 (1996)", .beginn, .pflicht, .nichtVorher),
       ("Art 17 Abs 6 (1996)", .inkrafttreten, .pflicht, .nichtVorher),
       ("Art 17 (1993)", .inkrafttreten, .pflicht, .nichtVorher),
       ("Art 96 Z 1 (2001)", .inkrafttreten, .pflicht, .nichtVorher),
       ("Art 96 Z 4 (2001)", .handlung, .pflicht, .schweigt)] := by decide

/-- **Konzernabschluss bei Kreditinstituten:** Ab 1. Jänner 1995, davor nicht; andere Mutterunternehmen nennt die Bestimmung nicht. -/
theorem konzernKreditinstitut_grenzen :
    konzernKreditinstitut true (kt 1994 12 31) = .ausgeschlossen ∧ konzernKreditinstitut true (kt 1995 1 1) = .besteht ∧
    konzernKreditinstitut false (kt 1995 1 1) = .nichtGeregelt := by decide

/-- **Schilling im Abschluss:** Ende am 31. Dezember 2001 noch in Schilling, Ende am 1. Jänner 2002 nicht geregelt; die Angaben folgen nur, wenn wirklich in Schilling aufgestellt wird. -/
theorem schillingAbschluss_grenzen :
    schillingAbschluss (kt 2001 12 31) = .besteht ∧ schillingAbschluss (kt 2002 1 1) = .nichtGeregelt ∧
    angabenBei true (kt 2001 12 31) = .schillingBisher ∧ angabenBei false (kt 2001 12 31) = .ohneRegel ∧
    angabenBei true (kt 2002 1 1) = .ohneRegel := by decide

/-- **Vorjahresbeträge in Euro:** 13 760,30 S sind genau 1 000,00 Euro; 100,00 S sind zwischen 7,26 und 7,27 Euro. -/
theorem vorjahrInEuroCent_beispiele :
    vorjahrInEuroCent 1376030 = (100000, 100000) ∧ vorjahrInEuroCent 10000 = (726, 727) ∧
    vorjahrInEuroCent 0 = (0, 0) ∧ vorjahrInEuroCent 133929 = (9733, 9734) := by decide

/-- **Verhältnis zu `GmbHG.Uebergang1994`, `GmbHG.Uebergang2001`:** Die Zeile zu Art 8 Abs 5 sagt für das Geschäftsjahr ab 1. Jänner 1994 und ab 31. Dezember 1993 dasselbe wie `GmbHG.Uebergang1994.geschaeftsjahr8_94` für § 277 HGB; die Zeile zu Art 96 Z 4 dasselbe wie die wörtliche Lesart in `GmbHG.Uebergang2001.anzuwendenNachA96` für Art. 58. -/
theorem wie_gmbhg :
    greift art8abs5 (kt 1994 1 1) = GmbHG.Uebergang1994.geschaeftsjahr8_94 .hgb277 (kt 1994 1 1) ∧
    greift art8abs5 (kt 1993 12 31) = GmbHG.Uebergang1994.geschaeftsjahr8_94 .hgb277 (kt 1993 12 31) ∧
    greift art96z4 (kt 2002 1 1) = GmbHG.Uebergang2001.anzuwendenNachA96 .wortlaut ⟨58, none⟩ (kt 2002 1 1) ∧
    greift art96z4 (kt 2001 12 31) = GmbHG.Uebergang2001.anzuwendenNachA96 .wortlaut ⟨58, none⟩ (kt 2001 12 31) := by
  decide

end AustrianLawLean.UGB.UebergangAnwendungsbeginn
