import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GmbHG.Uebergang1980
import AustrianLawLean.GmbHG.Schlussbestimmungen121
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Vertragsaenderung49

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 125/1998 (Art. 10 §§ 5 und 6 GmbHG)

Art. 10 §§ 5 und 6 des 1. Euro-Justiz-Begleitgesetzes, BGBl. I Nr. 125/1998, regeln die Umstellung des GmbHG auf den Euro für zwei Gruppen von Gesellschaften. Das Modul rechnet, welche Gesellschaft zu welcher Gruppe gehört (§ 5: vor dem 1. Jänner 1999 eingetragen oder angemeldet; § 6: danach angemeldet und spätestens zum 31. Dezember 2001 eingetragen), dass beide auf Schilling lauten dürfen (Z 1), welche Beträge für sie gelten (Z 2: für § 5 die bisherige Fassung bis zur Anpassung des Gesellschaftsvertrags, für § 6 die Euro-Beträge der neuen Fassung in Schilling umgerechnet), die Mindestbeträge des § 6 Abs 1 und des § 10 Abs 1 Satz 2 in beiden Fassungen, die Sperre der Eintragung nach dem 31. Dezember 2001 (Z 3) und die Rückrechnung auf den Euro-Betrag, von dem Z 2 ausging. Schillingbeträge stehen in Groschen (`Uebergang1980.Schilling1980`), Euro-Beträge in Cent; umgerechnet wird nur nach § 6 Z 2. Abgeglichen werden `GmbHG.Uebergang1980`, `GmbHG.Schlussbestimmungen121`, `GmbHG.Gesellschaftsvertrag4`, `GmbHG.Anmeldung9` und `GmbHG.Vertragsaenderung49`; die älteren Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 10 § 5 (`NOR40161197`), Art. 10 § 6 (`NOR40161200`).

Zitate:
* **Art. 10 § 5 GmbHG (BGBl. I Nr. 125/1998):**
  * Art 10 § 5 Satz 1: „Für vor dem 1. Jänner 1999 bereits eingetragene oder zur Eintragung in das Firmenbuch angemeldete Gesellschaften mit beschränkter Haftung gilt folgendes:“
  * Art 10 § 5 Z 1: „Das Stammkapital und die Stammeinlagen dürfen weiterhin auf einen in Schilling bestimmten Betrag lauten.“
  * Art 10 § 5 Z 2: „Die in den §§ 6, 10, 29, 39, 45, 54, 58 und 89 GmbHG sowie die in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur Anpassung des Gesellschaftsvertrags an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen weiter anzuwenden.“
  * Art 10 § 5 Z 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Stammkapitals sind nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn der Gesellschaftsvertrag an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird (Art. I § 13 dieses Bundesgesetzes).“
* **Art. 10 § 6 GmbHG (BGBl. I Nr. 125/1998):**
  * Art 10 § 6 Satz 1: „Für nach dem 31. Dezember 1998 zur Eintragung angemeldete und spätestens zum 31. Dezember 2001 in das Firmenbuch eingetragene Gesellschaften mit beschränkter Haftung gilt folgendes:“
  * Art 10 § 6 Z 1: „Stammkapital und Stammeinlagen dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 6 Z 2: „Die §§ 6, 10, 39, 45, 54, 58 und 89 GmbHG sowie die §§ 242, 244, 245, 270 und 271 HGB in der Fassung dieses Bundesgesetzes sind mit der Maßgabe anzuwenden, daß die dort angeführten Beträge mit dem vom Rat der Europäischen Union gemäß Artikel 109 l Abs. 4 Satz 1 des EGVertrages unwiderruflich festgelegten Umrechnungskurs in Schilling umzurechnen sind.“
  * Art 10 § 6 Z 3: „Eine Änderung des Gesellschaftsvertrags ist nach dem 31. Dezember 2001 nur dann in das Firmenbuch einzutragen, wenn die im Gesellschaftsvertrag enthaltenen, auf Schilling lautenden Beträge durch auf Euro lautende Beträge ersetzt wurden oder gleichzeitig ersetzt werden, wobei die Rückrechnung der Schilling-Beträge auf Euro-Beträge auf jenen Euro-Betrag, von dem nach Z 2 ausgegangen worden ist, erfolgt.“
* **Verweisziel der Z 2, frühere Fassungen des GmbHG (RIS, historische Fassungen, abgerufen am 20. Dezember 2026; Fundstelle und Geltungszeitraum aus den Metadaten der Dokumente):**
  * § 6 Abs 1 Satz 2 GmbHG, Fassung BGBl. Nr. 10/1991, in Kraft vom 1. Jänner 1991 bis 31. Dezember 1998 (`NOR12022991`): „Das Stammkapital muß mindestens 500 000 S erreichen und besteht aus den Stammeinlagen der einzelnen Gesellschafter, deren jede mindestens 1 000 S betragen muß.“
  * § 6 Abs 1 Satz 2 GmbHG, Fassung BGBl. I Nr. 125/1998, in Kraft vom 1. Jänner 1999 bis 30. Juni 2013 (`NOR12040497`): „Das Stammkapital muß mindestens 35 000 Euro erreichen und besteht aus den Stammeinlagen der einzelnen Gesellschafter, deren jede mindestens 70 Euro betragen muß.“
  * § 10 Abs 1 Satz 2 GmbHG, Fassung vom 1. Juni 1998 (`NOR12037440`): „Auf die bar zu leistenden Einlagen müssen mindestens insgesamt 250 000 S eingezahlt sein; sind sie gemäß § 6a Abs. 2 bis 4 niedriger, müssen sie bar voll eingezahlt sein.“
  * § 10 Abs 1 Satz 2 GmbHG, Fassung BGBl. I Nr. 125/1998, in Kraft ab 1. Jänner 1999 (`NOR12040498`): „Auf die bar zu leistenden Einlagen müssen mindestens insgesamt 17 500 Euro eingezahlt sein; sind sie gemäß § 6a Abs. 2 bis 4 niedriger, müssen sie bar voll eingezahlt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz: Die Normabfrage ‚EuroJuBeG‘ und die Volltextsuchen ‚BGBl I 1998/125 Stammkapital Schilling‘ und ‚Euro-Justiz-Begleitgesetz GmbH Stammkapital‘ ergaben je 0 Treffer; das heißt nur, dass unter diesen Abfragen nichts verzeichnet ist. Unter ‚GmbHG Art. 10 § 5‘ und ‚GmbHG Art. 10 § 6‘ führt das RIS die Rechtsprechung nicht (0 Treffer hieße dort nichts); andere Abfragen sind nicht gemacht. VwGH/VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rundung bei der Umrechnung (§ 6 Z 2):** Der Text sagt nicht, ob der umgerechnete Betrag gerundet wird. 70 Euro sind 963,221 S; eine Stammeinlage von 963,22 S erreicht den genauen Betrag nicht, den auf Groschen gerundeten schon. `LesartRundungA10p6`, beide rechnen (`erreichtNachA10p6`; die gerundete Lesart rundet einen halben Groschen auf); `kapitalA10_gruppen` gibt dafür `offen`, `rueckrechnungA10p6_beispiele` zeigt die Abweichung bei der Rückrechnung. Erheblich ist die Frage nur bei 70 Euro: 35 000 Euro und 17 500 Euro gehen in Groschen ohne Rest auf (`rundungA10p6_unerheblich`). Rundungsregeln des Unionsrechts sind im Projekt nicht abgebildet und nicht gelesen.
* **Der Umrechnungskurs als Zahl (§ 6 Z 2):** Der Text nennt den Kurs nicht, sondern den vom Rat nach Art 109 l Abs 4 Satz 1 EGV festgelegten. Art 1 der Verordnung (EG) Nr. 2866/98 (CELLAR, `tools/cellar.py 31998R2866 --art 1`, abgerufen am 20. Dezember 2026) liefert die Tabelle der Kurse nur als Platzhalter. Das Modell nimmt 13,7603 S je Euro (`kursA10p6`); dieselbe Zahl nennt Art. II Abs. 7 BGBl. I Nr. 170/1999, den das RIS beim Denkmalschutzgesetz führt (Gesamtfassung im Zwischenspeicher). Eine Annahme, nicht am Text des Art 10 belegt.
* **‚bis zur Anpassung des Gesellschaftsvertrags‘ (§ 5 Z 2):** Was die Anpassung verlangt, sagt der Satz nur mit dem Verweis auf die neuen Bestimmungen; das Modell nimmt den Tag ihrer Eintragung als Eingabe und zählt ab diesem Tag (§ 49 Abs 2, `anpassungA10_wie_49`). Nach der Anpassung sagt Z 2 nichts mehr (`betraegeA10_grenzen`); dass dann die neue Fassung gilt, folgt nicht aus Art 10.
* **§ 29 in § 6 Z 2 nicht genannt:** § 5 Z 2 nennt § 29, § 6 Z 2 nicht (`genanntA10_umfang`). Für die Beträge des § 29 bei einer Gesellschaft nach § 6 sagt Art 10 nichts.
* **Zwischen den Gruppen:** Eine Gesellschaft, die nach dem 31. Dezember 1998 angemeldet, aber erst nach dem 31. Dezember 2001 eingetragen wurde, erfasst weder § 5 noch § 6: Für sie sagt Art 10 nichts, auch nicht zu Schilling (`gruppeA10_grenzen`, `schillingA10_beispiele`).
* **‚bereits eingetragene oder … angemeldete‘ (§ 5 Satz 1):** Weil eingetragen nur wird, was angemeldet ist, entscheidet in jeder möglichen Eingabe schon die Anmeldung; die zweite Alternative ändert kein Ergebnis (`erfasstA10p5_eintragung`, `anmeldungA10_disjunkt`).
* **Z 3 in § 5 und § 6:** § 5 Z 3 sperrt nur Beschlüsse über die Erhöhung oder Herabsetzung des Stammkapitals und verlangt die Anpassung an die neuen Bestimmungen; § 6 Z 3 sperrt jede Änderung des Gesellschaftsvertrags und verlangt nur, dass die Schillingbeträge ersetzt sind (`eintragungA10_grenzen`).

## Befunde

Das Modul `Uebergang1998` bildet Art 10 §§ 5 und 6 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Gruppen (`anmeldungA10_lueckenlos`, `anmeldungA10_disjunkt`, `gruppeA10_grenzen`):** Jeder Tag der Anmeldung liegt vor dem 1. Jänner 1999 oder nach dem 31. Dezember 1998, und kein gültiger Tag liegt in beiden Bereichen (ohne die Gültigkeit wäre der 32. Dezember 1998 beides). Angemeldet am 31. Dezember 1998: § 5; am 1. Jänner 1999 und eingetragen am 31. Dezember 2001: § 6; eingetragen am 2. Jänner 2002: keine Gruppe.
* **Die Gruppen rechnen verschieden (`kapitalA10_gruppen`, `einzahlungA10_grenzen`):** 490 000 S Stammkapital genügen einer Gesellschaft nach § 6 (mindestens 481 610,50 S), nicht einer nach § 5 vor der Anpassung (mindestens 500 000 S). Die Mindesteinzahlung ist 250 000 S nach § 5 und 240 805,25 S nach § 6; ein Groschen weniger genügt nicht.
* **Eintragung nach 2001 (`eintragungA10_grenzen`):** Eine Kapitalerhöhung ohne Anpassung ist am 31. Dezember 2001 nicht gesperrt, am 1. Jänner 2002 schon (`ausgeschlossen`); mit Anpassung sagt Z 3 nichts (notwendige Bedingung).
* **Abgleich mit `GmbHG.Uebergang1980` (`bisherA10_wie_1980`):** Die bisherige Fassung des § 6 Abs 1 nennt dieselben Grenzen wie Art III §§ 2, 4 und 12 der Novelle 1980 (500 000 S, 1 000 S), die bisherige Mindesteinzahlung von 250 000 S ist die Aufbringungsgrenze des Art III § 2.
* **Abweichung von `GmbHG.Schlussbestimmungen121` (`stammkapitalA10_und_127`):** Der Euro-Betrag, von dem § 6 Z 2 ausgeht, ist der Betrag, den `Schlussbestimmungen121.mindestStammkapital127` der Fassung vor dem GesRÄG 2013 gibt (35 000 Euro). Für eine Gesellschaft nach § 5, die am 1. März 1995 angemeldet wurde, rechnet `Schlussbestimmungen121.mindestStammkapitalAm127` am 1. Juni 2000 35 000 Euro; nach Art 10 § 5 Z 2 gilt für sie bis zur Anpassung die bisherige Fassung mit 500 000 S, 490 000 S genügen also nicht, obwohl sie mehr als 35 000 Euro sind.
* **Abweichung von `GmbHG.Gesellschaftsvertrag4` (`schillingA10_und_6`):** `Gesellschaftsvertrag4.maengel6` meldet für einen Vertrag in Schilling den Mangel `Gesellschaftsvertrag4.Mangel6.nichtInEuro`; Art 10 Z 1 erlaubt Schilling beiden Gruppen ohne Endtag. Das geltende Mindeststammkapital ist niedriger als die 35 000 Euro, von denen § 6 Z 2 ausgeht; die 70 Euro je Stammeinlage sind gleich.
* **Abgleich mit `GmbHG.Anmeldung9` (`einzahlungA10_und_10`):** Die geltende Mindesteinzahlung (5 000 Euro) ist niedriger als die 17 500 Euro der Fassung BGBl. I Nr. 125/1998; die 70 Euro des § 10 Abs 1 Satz 1 sind gleich.
* **Abgleich mit `GmbHG.Vertragsaenderung49` (`anpassungA10_wie_49`):** Die Anpassung zählt ab dem Tag ihrer Eintragung, wie die Wirkung der Abänderung nach § 49 Abs 2.

**Annahmen:**

* Kodierung: Befugnis (‚dürfen‘) und erreichte Mindestbeträge = `besteht`; Mindestbetrag nicht erreicht (‚muß mindestens‘) und fehlende Bedingung eines ‚nur dann …, wenn‘ = `ausgeschlossen`; Art 10 schweigt = ‚nicht geregelt‘. Z 3 ist eine notwendige Bedingung: erfüllt, sagt sie nichts über die übrigen Voraussetzungen der Eintragung.
* Tage vor 2000: Das Modul vergleicht Tage deshalb nur mit `Datum.lt` (Jahr, Monat, Tag) und rechnet keine Tageszahl, kein `Grundlagen.Fristende` und keinen Rahmen; `Vertragsaenderung49.wirkung49` (das `toTag` benutzt) dient nur im Abgleich mit Tagen im Jahr 2002.
* Art 10 enthält keine Frist, nur Stichtage: ‚vor dem‘, ‚nach dem‘ und ‚spätestens zum‘ sind kalendarisch, nichts wird verschoben; ein Beispiel mit einem Fristende auf einem Feiertag gibt es deshalb nicht. Für Z 3 zählt der Tag der Eintragung durch das Gericht (‚sind nach dem … einzutragen‘), nicht der Tag des Beschlusses.
* Die Gruppe ergibt sich aus dem Tag der Anmeldung und der Eintragung der Gesellschaft (Eingaben); eine Eintragung vor der Anmeldung ist unmöglich (`none`). ‚bisher geltende Fassung‘ ist die Fassung vom 1. Juni 1998, ‚Fassung dieses Bundesgesetzes‘ die ab 1. Jänner 1999 (nach den Metadaten des RIS durch BGBl. I Nr. 125/1998). Das Stammkapital ist die Summe der Stammeinlagen; keine Einlage oder eine von 0 S ist unmöglich (`none`).
* Rückrechnung (§ 6 Z 3): Ein Schillingbetrag geht von einem Euro-Betrag aus, wenn er dessen Umrechnung nach Z 2 ist; geprüft werden die Euro-Beträge der §§ 6 Abs 1 und 10 Abs 1 Satz 2, die das Modul kennt.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 20. Dezember 2026, `-j 2`, ohne `musterEinlagenA10`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1998`): 167 Mutanten, 150 gültig, 138 getötet, 12 überlebt, 17 ungültig (Fehler in einer Definition). Vier Überlebende töten jetzt neue Teilsätze: `erfasstA10p5_eintragung` (Anmeldung am 31. Dezember 1998 erfasst § 6 nicht: `≤` statt `<`), `gruppeA10_grenzen` (Eintragung am Tag der Anmeldung) und `umrechnungA10p6_beispiele` (ein halber Groschen wird aufgerundet: zwei Mutanten der Rundungskonstante). Sechs fielen mit dem Umbau weg: drei in einem toten Zweig von `gruppeA10` und drei an den Lesarten in `einzahlungA10`, die für 17 500 Euro dasselbe ergeben (`rundungA10p6_unerheblich`); die Definition rechnet seither genau. Zweiter voller Lauf (`…/Uebergang1998b`): 155 Mutanten, 141 gültig, 138 getötet, 3 überlebt, 14 ungültig.

* **Überlebende (3), alle gleichwertig:** In `kapitalA10` § 242 HGB statt § 6 GmbHG: `betraegeA10` behandelt jede Bestimmung gleich, die beide Ziffern nennen, und die Beträge des § 6 liest `kapitalNachA10`. In `kapitalA10` die Argumente von `beideA10` vertauscht: `beideA10` ist symmetrisch. In `einzahlungA10` die gerundete statt der genauen Lesart: Für 17 500 Euro geben beide dasselbe (`rundungA10p6_unerheblich`).
* **Sätze ohne brechenden Mutanten:** `stichtageA10_gueltig` (die Mutanten der Stichtage bleiben gültige Tage; die Tage selbst prüfen die Grenzsätze) und `schillingA10_beispiele` (siehe unten).
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `schillingA10`; zwei Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Uebergang1998/hand`: § 6 ‚nicht geregelt‘; auch die dritte Gruppe `besteht`), beide getötet von `schillingA10_beispiele`.
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind die Beträge der übrigen in Z 2 genannten Bestimmungen (§§ 29, 39, 45, 54, 58 und 89 GmbHG, §§ 242, 244, 245, 270 und 271 HGB) in beiden Fassungen: Ihr früherer Wortlaut ist nicht gelesen und nicht im Projekt; für sie rechnet `betraegeA10` nur, welche Fassung gilt. Von § 10 Abs 1 fehlen Satz 1 (ein Viertel, mindestens 1 000 S bzw. 70 Euro je Bareinlage) und die Ausnahme für niedrigere Bareinlagen nach § 6a Abs 2 bis 4 in Satz 2 (die Fälle des § 6a stehen nicht hier). Der Verweis in § 5 Z 3 auf Art. I § 13 des 1. Euro-Justiz-Begleitgesetzes ist nicht im Projekt und nicht gelesen; gerechnet ist die Sperre der Eintragung mit der Anpassung als Wertung. Was eine Anpassung an die neuen Bestimmungen inhaltlich verlangt, ist Eingabe (Tag der Eintragung bzw. Wertung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 §§ 5, 6 GmbHG (BGBl. I Nr. 125/1998, Euro-Umstellung) | `kapitalA10_gruppen`, `stammkapitalA10_und_127`, `anmeldungA10_disjunkt`, `eintragungA10_grenzen`, `rueckrechnungA10p6_beispiele`, `schillingA10_und_6`

namespace AustrianLawLean.GmbHG.Uebergang1998

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Uebergang1980 (Schilling1980)

/-! ## Stichtage und Gruppen (Art 10 § 5 Satz 1, § 6 Satz 1) -/

/-- **Art 10 § 5 Satz 1:** der 1. Jänner 1999 (‚vor dem 1. Jänner 1999‘). -/
def stichtag1999A10 : Datum := ⟨1999, 1, 1⟩

/-- **Art 10 § 6 Satz 1:** der 31. Dezember 1998 (‚nach dem 31. Dezember 1998‘). -/
def stichtag1998A10 : Datum := ⟨1998, 12, 31⟩

/-- **Art 10 § 5 Z 3, § 6 Satz 1 und Z 3:** der 31. Dezember 2001 (‚nach dem …‘, ‚spätestens zum …‘). -/
def stichtag2001A10 : Datum := ⟨2001, 12, 31⟩

/-- **Art 10 § 5 Satz 1:** Ist die Gesellschaft vor dem 1. Jänner 1999 eingetragen (`eintragung`, `none`: nicht eingetragen) oder zur Eintragung angemeldet (`anmeldung`)? Kalendarisch mit `Datum.lt` (ohne Tageszahlen).
    * @key art10p5/t1/satz1 -/
def erfasstA10p5 (anmeldung : KalenderTag) (eintragung : Option KalenderTag) : Bool :=
  Datum.lt anmeldung.val stichtag1999A10 ||
    (match eintragung with
     | some e => Datum.lt e.val stichtag1999A10
     | none => false)

/-- **Art 10 § 6 Satz 1:** Ist die Gesellschaft nach dem 31. Dezember 1998 zur Eintragung angemeldet und spätestens zum 31. Dezember 2001 eingetragen? Ohne Eintragung (`none`) nicht.
    * @key art10p6/t1/satz1 -/
def erfasstA10p6 (anmeldung : KalenderTag) (eintragung : Option KalenderTag) : Bool :=
  Datum.lt stichtag1998A10 anmeldung.val &&
    (match eintragung with
     | some e => !Datum.lt stichtag2001A10 e.val
     | none => false)

/-- Welche Bestimmung des Art 10 eine Gesellschaft erfasst. -/
inductive GruppeA10 where
  /-- § 5: vor dem 1. Jänner 1999 eingetragen oder angemeldet. -/
  | p5
  /-- § 6: nach dem 31. Dezember 1998 angemeldet und spätestens zum 31. Dezember 2001 eingetragen. -/
  | p6
  /-- Weder § 5 noch § 6. -/
  | keine
  deriving DecidableEq, Repr

/-- **Art 10 § 5 Satz 1 und § 6 Satz 1:** Die Gruppe der Gesellschaft. Eine Eintragung vor der Anmeldung ist unmöglich (eingetragen wird auf Anmeldung): `none`.
    * @key art10p5/t1/satz1
    * @key art10p6/t1/satz1 -/
def gruppeA10 (anmeldung : KalenderTag) (eintragung : Option KalenderTag) : Option GruppeA10 :=
  let vorAnmeldung : Bool := match eintragung with
    | some e => Datum.lt e.val anmeldung.val
    | none => false
  if vorAnmeldung then none
  else if erfasstA10p5 anmeldung eintragung then some .p5
  else if erfasstA10p6 anmeldung eintragung then some .p6
  else some .keine

/-! ## Schilling (Z 1) -/

/-- **Art 10 § 5 Z 1 und § 6 Z 1:** Dürfen Stammkapital und Stammeinlagen weiterhin auf einen in Schilling bestimmten Betrag (Nennbetrag) lauten? Für beide Gruppen `besteht` die Befugnis (‚dürfen weiterhin‘, ohne Endtag); für andere Gesellschaften sagt Art 10 nichts.
    * @key art10p5/z1
    * @key art10p6/z1 -/
def schillingA10 : GruppeA10 → Ausgang
  | .p5 | .p6 => .besteht
  | .keine => .nichtGeregelt

/-! ## Beträge (Z 2) -/

/-- Eine Bestimmung, deren Beträge Art 10 § 5 Z 2 oder § 6 Z 2 nennt. -/
inductive BestimmungA10 where
  | gmbhg6 | gmbhg10 | gmbhg29 | gmbhg39 | gmbhg45 | gmbhg54 | gmbhg58 | gmbhg89
  | hgb242 | hgb244 | hgb245 | hgb270 | hgb271
  /-- Eine Bestimmung, die keine der beiden Ziffern nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- **Art 10 § 5 Z 2:** Nennt die Ziffer die Bestimmung? §§ 6, 10, 29, 39, 45, 54, 58 und 89 GmbHG, §§ 242, 244, 245, 270 und 271 HGB.
    * @key art10p5/z2 -/
def genanntA10p5 : BestimmungA10 → Bool
  | .andere => false
  | _ => true

/-- **Art 10 § 6 Z 2:** Nennt die Ziffer die Bestimmung? §§ 6, 10, 39, 45, 54, 58 und 89 GmbHG, §§ 242, 244, 245, 270 und 271 HGB; § 29 nennt sie nicht.
    * @key art10p6/z2 -/
def genanntA10p6 : BestimmungA10 → Bool
  | .andere | .gmbhg29 => false
  | _ => true

/-- Welche Beträge nach Art 10 anzuwenden sind. -/
inductive BetraegeA10 where
  /-- § 5 Z 2: die Beträge in der bisher geltenden Fassung. -/
  | bisherigeFassung
  /-- § 6 Z 2: die Beträge in der Fassung BGBl. I Nr. 125/1998, in Schilling umgerechnet. -/
  | umgerechnet
  /-- Art 10 §§ 5 und 6 sagen nichts. -/
  | ohneRegelA10
  deriving DecidableEq, Repr

/-- Ist der Gesellschaftsvertrag am Tag `tag` angepasst? Die Anpassung wirkt ab dem Tag ihrer Eintragung (`anpassung`, `none`: nicht angepasst; § 49 Abs 2, Annahme).
    * @key art10p5/z2 -/
def angepasstA10p5 (anpassung : Option KalenderTag) (tag : KalenderTag) : Bool :=
  match anpassung with
  | some a => !Datum.lt tag.val a.val
  | none => false

/-- **Art 10 § 5 Z 2 und § 6 Z 2:** Welche Beträge der Bestimmung `b` gelten am Tag `tag` für eine Gesellschaft der Gruppe `g`?
    * § 5: die bisher geltende Fassung ‚bis zur Anpassung des Gesellschaftsvertrags‘ (`angepasstA10p5`); danach sagt Z 2 nichts.
    * § 6: die Fassung BGBl. I Nr. 125/1998 mit den in Schilling umgerechneten Beträgen, ohne Endtag; die Anpassung ist unerheblich (§ 6 Z 2 nennt sie nicht).
    * Nicht genannte Bestimmungen und andere Gesellschaften: Art 10 sagt nichts.
    * @key art10p5/z2
    * @key art10p6/z2 -/
def betraegeA10 (g : GruppeA10) (b : BestimmungA10) (anpassung : Option KalenderTag) (tag : KalenderTag) : BetraegeA10 :=
  match g with
  | .p5 => if genanntA10p5 b && !angepasstA10p5 anpassung tag then .bisherigeFassung else .ohneRegelA10
  | .p6 => if genanntA10p6 b then .umgerechnet else .ohneRegelA10
  | .keine => .ohneRegelA10

/-! ## Umrechnung (§ 6 Z 2) -/

/-- **Art 10 § 6 Z 2:** Der vom Rat unwiderruflich festgelegte Umrechnungskurs, in Zehntausendstel Schilling je Euro: 13,7603 S. Die Zahl steht nicht im Text (er verweist auf den Rat); sie ist eine Annahme mit Beleg im Kopf.
    * @key art10p6/z2 -/
def kursA10p6 : Nat := 137603

/-- **Art 10 § 6 Z 2 (eine Lesart):** Der Eurobetrag `cent` in Schilling, auf ganze Groschen kaufmännisch gerundet. Der Text nennt keine Rundung.
    * @key art10p6/z2 -/
def aufGroschenA10p6 (cent : Nat) : Schilling1980 := ⟨(cent * kursA10p6 + 5000) / 10000⟩

/-- Wie der umgerechnete Betrag zu runden ist (Lesart, keine Voreinstellung). -/
inductive LesartRundungA10p6 where
  /-- Ohne Rundung: der genaue Betrag (Groschen mit Bruchteil). -/
  | genau
  /-- Auf ganze Groschen kaufmännisch gerundet. -/
  | aufGroschen
  deriving DecidableEq, Repr

/-- **Art 10 § 6 Z 2 (eine Lesart):** Erreicht der Schillingbetrag `s` den in Schilling umgerechneten Eurobetrag `cent`? Genau: `cent · 13,7603 ≤ Groschen` (in Zehntausendstel, ohne Rundung); gerundet: gegen `aufGroschenA10p6`.
    * @key art10p6/z2 -/
def erreichtNachA10p6 (l : LesartRundungA10p6) (s : Schilling1980) (cent : Nat) : Bool :=
  match l with
  | .genau => decide (cent * kursA10p6 ≤ s.groschen * 10000)
  | .aufGroschen => decide ((aufGroschenA10p6 cent).groschen ≤ s.groschen)

/-! ## § 6 Abs 1 und § 10 Abs 1 GmbHG in den beiden Fassungen -/

/-- **§ 6 Abs 1 Satz 2 GmbHG in der bisher geltenden Fassung (BGBl. Nr. 10/1991):** 500 000 S Stammkapital (in Groschen).
    * @key art10p5/z2 -/
def stammkapitalBisherA10 : Schilling1980 := ⟨50000000⟩

/-- **§ 6 Abs 1 Satz 2 GmbHG in der bisher geltenden Fassung:** 1 000 S je Stammeinlage (in Groschen).
    * @key art10p5/z2 -/
def stammeinlageBisherA10 : Schilling1980 := ⟨100000⟩

/-- **§ 10 Abs 1 Satz 2 GmbHG in der bisher geltenden Fassung:** insgesamt 250 000 S (in Groschen).
    * @key art10p5/z2 -/
def einzahlungBisherA10 : Schilling1980 := ⟨25000000⟩

/-- **§ 6 Abs 1 Satz 2 GmbHG in der Fassung BGBl. I Nr. 125/1998:** 35 000 Euro Stammkapital (in Cent).
    * @key art10p6/z2 -/
def stammkapitalEuroA10 : Nat := 3500000

/-- **§ 6 Abs 1 Satz 2 GmbHG in der Fassung BGBl. I Nr. 125/1998:** 70 Euro je Stammeinlage (in Cent).
    * @key art10p6/z2 -/
def stammeinlageEuroA10 : Nat := 7000

/-- **§ 10 Abs 1 Satz 2 GmbHG in der Fassung BGBl. I Nr. 125/1998:** insgesamt 17 500 Euro (in Cent).
    * @key art10p6/z2 -/
def einzahlungEuroA10 : Nat := 1750000

/-- Summe von Schillingbeträgen in Groschen.
    * Keine Stelle des Gesetzes; Baustein. -/
def summeA10 : List Schilling1980 → Nat
  | [] => 0
  | s :: ss => s.groschen + summeA10 ss

/-- **Art 10 § 5 Z 2 und § 6 Z 2 mit § 6 Abs 1 Satz 2 GmbHG (eine Lesart der Rundung):** Erreichen die Stammeinlagen `einlagen` (in Schilling; das Stammkapital ist ihre Summe) die Mindestbeträge der anzuwendenden Fassung (`b`)?
    * Bisherige Fassung: mindestens 500 000 S, jede Einlage mindestens 1 000 S.
    * Umgerechnet: mindestens 35 000 Euro und jede Einlage mindestens 70 Euro, in Schilling (`erreichtNachA10p6`).
    * Erreicht: `besteht`; darunter `ausgeschlossen` (‚muß mindestens … erreichen‘, ‚mindestens … betragen‘). Ohne Regel des Art 10 ‚nicht geregelt‘.
    * Keine Stammeinlage oder eine von 0 S: unmöglich, `none`.
    * @key art10p5/z2
    * @key art10p6/z2 -/
def kapitalNachA10 (l : LesartRundungA10p6) (b : BetraegeA10) (einlagen : List Schilling1980) : Option Ausgang :=
  if einlagen.isEmpty || einlagen.any (fun e => e.groschen == 0) then none
  else
    let k : Schilling1980 := ⟨summeA10 einlagen⟩
    match b with
    | .bisherigeFassung =>
        some (if decide (stammkapitalBisherA10.groschen ≤ k.groschen) &&
              einlagen.all (fun e => decide (stammeinlageBisherA10.groschen ≤ e.groschen))
          then .besteht else .ausgeschlossen)
    | .umgerechnet =>
        some (if erreichtNachA10p6 l k stammkapitalEuroA10 && einlagen.all (fun e => erreichtNachA10p6 l e stammeinlageEuroA10)
          then .besteht else .ausgeschlossen)
    | .ohneRegelA10 => some .nichtGeregelt

/-- Zwei Ausgänge der Lesarten: gleich, dann dieser; sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def beideA10 (a b : Ausgang) : Ausgang := if a = b then a else .offen

/-- **Art 10 § 5 Z 2 und § 6 Z 2 mit § 6 Abs 1 Satz 2 GmbHG (beide Lesarten der Rundung):** Erreichen die Stammeinlagen einer Gesellschaft der Gruppe `g` am Tag `tag` die Mindestbeträge des § 6 Abs 1? Weichen die Lesarten ab, `offen`.
    * @key art10p5/z2
    * @key art10p6/z2 -/
def kapitalA10 (g : GruppeA10) (anpassung : Option KalenderTag) (tag : KalenderTag) (einlagen : List Schilling1980) : Option Ausgang :=
  let b := betraegeA10 g .gmbhg6 anpassung tag
  match kapitalNachA10 .genau b einlagen, kapitalNachA10 .aufGroschen b einlagen with
  | some x, some y => some (beideA10 x y)
  | _, _ => none

/-- **Art 10 § 5 Z 2 und § 6 Z 2 mit § 10 Abs 1 Satz 2 GmbHG:** Ist auf die bar zu leistenden Einlagen insgesamt genug eingezahlt (`eingezahlt`)? Bisherige Fassung: 250 000 S; umgerechnet: 17 500 Euro in Schilling (genau 240 805,25 S; die Lesarten der Rundung ergeben hier dasselbe, `rundungA10p6_unerheblich`, deshalb rechnet die Definition genau). Erreicht: `besteht`, darunter `ausgeschlossen`; ohne Regel des Art 10 ‚nicht geregelt‘. Die Ausnahme für niedrigere Bareinlagen nach § 6a Abs 2 bis 4 rechnet das Modul nicht (siehe Nicht modelliert).
    * @key art10p5/z2
    * @key art10p6/z2 -/
def einzahlungA10 (g : GruppeA10) (anpassung : Option KalenderTag) (tag : KalenderTag) (eingezahlt : Schilling1980) : Ausgang :=
  match betraegeA10 g .gmbhg10 anpassung tag with
  | .bisherigeFassung => if einzahlungBisherA10.groschen ≤ eingezahlt.groschen then .besteht else .ausgeschlossen
  | .umgerechnet => if erreichtNachA10p6 .genau eingezahlt einzahlungEuroA10 then .besteht else .ausgeschlossen
  | .ohneRegelA10 => .nichtGeregelt

/-! ## Eintragung nach dem 31. Dezember 2001 (Z 3) -/

/-- Was eingetragen werden soll. -/
inductive BeschlussA10 where
  /-- Erhöhung des Stammkapitals. -/
  | erhoehung
  /-- Herabsetzung des Stammkapitals. -/
  | herabsetzung
  /-- Eine andere Änderung des Gesellschaftsvertrags. -/
  | andereAenderung
  deriving DecidableEq, Repr

/-- **Art 10 § 5 Z 3:** Ist ein Beschluss über die Erhöhung oder Herabsetzung des Stammkapitals am Tag `eintragung` einzutragen? Nach dem 31. Dezember 2001 ‚nur dann …, wenn der Gesellschaftsvertrag … angepaßt ist oder gleichzeitig angepaßt wird‘ (`angepasst`, Wertung): notwendige Bedingung (fehlt sie, `ausgeschlossen`; sonst ‚nicht geregelt‘). Bis zum 31. Dezember 2001, für andere Beschlüsse und für andere Gesellschaften ‚nicht geregelt‘.
    * @key art10p5/z3 -/
def eintragungA10p5 (g : GruppeA10) (b : BeschlussA10) (eintragung : KalenderTag) (angepasst : Wertung) : Ausgang :=
  if g = .p5 && b != .andereAenderung && Datum.lt stichtag2001A10 eintragung.val then notwendigeBedingung angepasst
  else .nichtGeregelt

/-- **Art 10 § 6 Z 3, erster Halbsatz:** Ist eine Änderung des Gesellschaftsvertrags (jede, auch über das Stammkapital) am Tag `eintragung` einzutragen? Nach dem 31. Dezember 2001 ‚nur dann …, wenn die … auf Schilling lautenden Beträge durch auf Euro lautende Beträge ersetzt wurden oder gleichzeitig ersetzt werden‘ (`ersetzt`, Wertung; ohne Schillingbeträge im Vertrag `ja`): notwendige Bedingung. Sonst ‚nicht geregelt‘.
    * @key art10p6/z3 -/
def eintragungA10p6 (g : GruppeA10) (eintragung : KalenderTag) (ersetzt : Wertung) : Ausgang :=
  if g = .p6 && Datum.lt stichtag2001A10 eintragung.val then notwendigeBedingung ersetzt
  else .nichtGeregelt

/-- Auf welchen Euro-Betrag ein Schillingbetrag zurückzurechnen ist (Art 10 § 6 Z 3). -/
inductive RueckrechnungA10p6 where
  /-- Auf den Euro-Betrag (in Cent), von dem nach Z 2 ausgegangen wurde. -/
  | aufEuro (cent : Nat)
  /-- Der Betrag ist keiner, der nach Z 2 aus einem Euro-Betrag errechnet wurde; Z 3 nennt keinen Euro-Betrag. -/
  | ohneAusgangsbetrag
  /-- Die Lesarten der Rundung ergeben Verschiedenes. -/
  | lesartAbhaengig
  deriving DecidableEq, Repr

/-- **Art 10 § 6 Z 3, zweiter Halbsatz (eine Lesart):** Auf welchen Euro-Betrag ist der Schillingbetrag `s` zurückzurechnen? Ist `s` der nach Z 2 umgerechnete Mindestbetrag des § 6 Abs 1 (35 000 Euro oder 70 Euro) oder des § 10 Abs 1 Satz 2 (17 500 Euro), auf diesen Euro-Betrag; sonst nennt Z 3 keinen. Genau: nur wenn die Umrechnung ohne Rest aufgeht; gerundet: gleich `aufGroschenA10p6`.
    * @key art10p6/z3 -/
def rueckrechnungNachA10p6 (l : LesartRundungA10p6) (s : Schilling1980) : RueckrechnungA10p6 :=
  let passt := fun (cent : Nat) =>
    match l with
    | .genau => decide (cent * kursA10p6 = s.groschen * 10000)
    | .aufGroschen => decide (aufGroschenA10p6 cent = s)
  if passt stammkapitalEuroA10 then .aufEuro stammkapitalEuroA10
  else if passt einzahlungEuroA10 then .aufEuro einzahlungEuroA10
  else if passt stammeinlageEuroA10 then .aufEuro stammeinlageEuroA10
  else .ohneAusgangsbetrag

/-- **Art 10 § 6 Z 3, zweiter Halbsatz (beide Lesarten):** gleich, dann dieses Ergebnis; sonst `lesartAbhaengig`.
    * @key art10p6/z3 -/
def rueckrechnungA10p6 (s : Schilling1980) : RueckrechnungA10p6 :=
  let a := rueckrechnungNachA10p6 .genau s
  let b := rueckrechnungNachA10p6 .aufGroschen s
  if a = b then a else .lesartAbhaengig

/-! ## Sätze -/

/-- **Stichtage:** Alle Stichtage sind gültige Tage. -/
theorem stichtageA10_gueltig :
    stichtag1999A10.gueltig = true ∧ stichtag1998A10.gueltig = true ∧ stichtag2001A10.gueltig = true := by decide

/-- **§ 5 und § 6 lückenlos bei der Anmeldung:** Jeder Tag liegt vor dem 1. Jänner 1999 oder nach dem 31. Dezember 1998 (auch ohne Gültigkeit). -/
theorem anmeldungA10_lueckenlos (a : Datum) :
    (Datum.lt a stichtag1999A10 || Datum.lt stichtag1998A10 a) = true := by
  simp only [Datum.lt, stichtag1999A10, stichtag1998A10]
  rcases a with ⟨j, m, t⟩
  simp only
  by_cases h : j < 1999
  · simp [h]
  · have : 1998 < j := by omega
    simp [this]

/-- **§ 5 und § 6 schließen einander aus:** Kein gültiger Tag liegt zugleich vor dem 1. Jänner 1999 und nach dem 31. Dezember 1998; mit der Eintragung nicht vor der Anmeldung erfasst nie beide. Ohne Gültigkeit wäre der 32. Dezember 1998 beides. -/
theorem anmeldungA10_disjunkt (a : KalenderTag) :
    (Datum.lt a.val stichtag1999A10 && Datum.lt stichtag1998A10 a.val) = false := by
  rcases a with ⟨⟨j, m, t⟩, h⟩
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, _⟩, _⟩, h4⟩ := h
  show (Datum.lt ⟨j, m, t⟩ ⟨1999, 1, 1⟩ && Datum.lt ⟨1998, 12, 31⟩ ⟨j, m, t⟩) = false
  simp only [Datum.lt, Bool.and_eq_false_iff, Bool.or_eq_false_iff, beq_eq_false_iff_ne, ne_eq,
    decide_eq_false_iff_not]
  by_cases hj : j = 1998
  · subst hj
    by_cases hm : m = 12
    · subst hm
      have h31 : Datum.tageImMonat 1998 12 = 31 := by decide
      rw [h31] at h4
      omega
    · omega
  · omega

/-- **Gruppen (§ 5 Satz 1, § 6 Satz 1):** angemeldet am 31. 12. 1998: § 5; am 1. 1. 1999 und eingetragen am 31. 12. 2001: § 6; eingetragen am 2. 1. 2002 oder nicht eingetragen: keine von beiden; Eintragung vor der Anmeldung: `none`. -/
theorem gruppeA10_grenzen :
    gruppeA10 (kt 1998 12 31) (some (kt 1999 3 1)) = some .p5 ∧
    gruppeA10 (kt 1998 12 31) none = some .p5 ∧
    gruppeA10 (kt 1999 1 1) (some (kt 2001 12 31)) = some .p6 ∧
    gruppeA10 (kt 1999 1 1) (some (kt 2002 1 1)) = some .keine ∧
    gruppeA10 (kt 1999 1 1) none = some .keine ∧
    gruppeA10 (kt 1999 1 1) (some (kt 1999 1 1)) = some .p6 ∧
    gruppeA10 (kt 1998 11 2) (some (kt 1998 11 1)) = none := by decide

/-- **§ 5 Satz 1, zweite Alternative:** Eine vor 1999 eingetragene Gesellschaft ist erfasst; `erfasstA10p5` liest die Eintragung. Weil die Eintragung nie vor der Anmeldung liegt (`gruppeA10`), entscheidet in jeder gültigen Eingabe schon die Anmeldung. -/
theorem erfasstA10p5_eintragung :
    erfasstA10p5 (kt 1999 2 1) (some (kt 1998 12 31)) = true ∧
    erfasstA10p5 (kt 1999 2 1) (some (kt 1999 1 1)) = false ∧
    erfasstA10p6 (kt 1999 2 1) (some (kt 1998 12 31)) = true ∧
    erfasstA10p6 (kt 1998 12 31) (some (kt 1999 3 1)) = false := by decide

/-- **Z 1:** Schilling ist für beide Gruppen erlaubt; für eine Gesellschaft, die erst am 2. 1. 2002 eingetragen wurde, sagt Art 10 nichts. -/
theorem schillingA10_beispiele :
    schillingA10 .p5 = .besteht ∧ schillingA10 .p6 = .besteht ∧ schillingA10 .keine = .nichtGeregelt := by decide

/-- **Z 2, Umfang:** § 5 Z 2 nennt § 29, § 6 Z 2 nicht; andere Bestimmungen nennt keine Ziffer. -/
theorem genanntA10_umfang :
    genanntA10p5 .gmbhg29 = true ∧ genanntA10p6 .gmbhg29 = false ∧
    genanntA10p5 .gmbhg6 = true ∧ genanntA10p6 .gmbhg6 = true ∧
    genanntA10p6 .hgb271 = true ∧ genanntA10p5 .hgb242 = true ∧
    genanntA10p5 .andere = false ∧ genanntA10p6 .andere = false := by decide

/-- **Z 2 (§ 5):** Bis zur Anpassung (eingetragen am 15. 3. 2002) die bisherige Fassung, am Tag der Eintragung nicht mehr; § 29 nach § 6 ohne Regel; § 6 Z 2 ohne Endtag. -/
theorem betraegeA10_grenzen :
    betraegeA10 .p5 .gmbhg6 (some (kt 2002 3 15)) (kt 2002 3 14) = .bisherigeFassung ∧
    betraegeA10 .p5 .gmbhg6 (some (kt 2002 3 15)) (kt 2002 3 15) = .ohneRegelA10 ∧
    betraegeA10 .p5 .gmbhg29 none (kt 2026 12 20) = .bisherigeFassung ∧
    betraegeA10 .p6 .gmbhg29 none (kt 2026 12 20) = .ohneRegelA10 ∧
    betraegeA10 .p6 .gmbhg54 (some (kt 2002 3 15)) (kt 2026 12 20) = .umgerechnet ∧
    betraegeA10 .p5 .andere none (kt 2000 1 1) = .ohneRegelA10 ∧
    betraegeA10 .keine .gmbhg6 none (kt 2000 1 1) = .ohneRegelA10 := by decide

/-- **Umrechnung:** 35 000 Euro sind genau 481 610,50 S, 17 500 Euro genau 240 805,25 S; 70 Euro sind 963,221 S, gerundet 963,22 S. Ein halber Groschen wird aufgerundet (50 Euro: 688,015 S, gerundet 688,02 S), darunter abgerundet (47,33 Euro: 651,274999 S, gerundet 651,27 S). -/
theorem umrechnungA10p6_beispiele :
    aufGroschenA10p6 stammkapitalEuroA10 = ⟨48161050⟩ ∧ stammkapitalEuroA10 * kursA10p6 = 48161050 * 10000 ∧
    aufGroschenA10p6 einzahlungEuroA10 = ⟨24080525⟩ ∧ einzahlungEuroA10 * kursA10p6 = 24080525 * 10000 ∧
    aufGroschenA10p6 stammeinlageEuroA10 = ⟨96322⟩ ∧ stammeinlageEuroA10 * kursA10p6 = 963221000 ∧
    aufGroschenA10p6 5000 = ⟨68802⟩ ∧ aufGroschenA10p6 4733 = ⟨65127⟩ := by decide

/-- **Rundung nur bei 70 Euro erheblich:** 35 000 Euro und 17 500 Euro gehen in Groschen ohne Rest auf; für jeden Schillingbetrag geben beide Lesarten dasselbe. -/
theorem rundungA10p6_unerheblich (s : Schilling1980) :
    erreichtNachA10p6 .genau s stammkapitalEuroA10 = erreichtNachA10p6 .aufGroschen s stammkapitalEuroA10 ∧
    erreichtNachA10p6 .genau s einzahlungEuroA10 = erreichtNachA10p6 .aufGroschen s einzahlungEuroA10 := by
  rcases s with ⟨g⟩
  simp only [erreichtNachA10p6, aufGroschenA10p6, kursA10p6, stammkapitalEuroA10, einzahlungEuroA10]
  constructor <;> (apply decide_eq_decide.mpr; omega)

/-- **Grenzen der Umrechnung:** 481 610,50 S erreichen 35 000 Euro, 481 610,49 S nicht (beide Lesarten); 963,23 S erreichen 70 Euro, 963,22 S nur gerundet. -/
theorem erreichtA10p6_grenzen :
    erreichtNachA10p6 .genau ⟨48161050⟩ stammkapitalEuroA10 = true ∧
    erreichtNachA10p6 .genau ⟨48161049⟩ stammkapitalEuroA10 = false ∧
    erreichtNachA10p6 .aufGroschen ⟨48161050⟩ stammkapitalEuroA10 = true ∧
    erreichtNachA10p6 .aufGroschen ⟨48161049⟩ stammkapitalEuroA10 = false ∧
    erreichtNachA10p6 .genau ⟨96323⟩ stammeinlageEuroA10 = true ∧
    erreichtNachA10p6 .genau ⟨96322⟩ stammeinlageEuroA10 = false ∧
    erreichtNachA10p6 .aufGroschen ⟨96322⟩ stammeinlageEuroA10 = true ∧
    erreichtNachA10p6 .aufGroschen ⟨96321⟩ stammeinlageEuroA10 = false := by decide

/-- Muster: zwei Stammeinlagen, zusammen 490 000 S. -/
def musterEinlagenA10 : List Schilling1980 := [⟨24500000⟩, ⟨24500000⟩]

/-- **Die Gruppen weichen ab (Z 2):** 490 000 S Stammkapital genügen einer Gesellschaft nach § 6 (481 610,50 S), nicht einer nach § 5 vor der Anpassung (500 000 S). 500 000 S genügen beiden. Eine Einlage von 963,22 S ist nach § 6 `offen` (Rundung), nach § 5 zu klein. -/
theorem kapitalA10_gruppen :
    kapitalA10 .p6 none (kt 2000 6 1) musterEinlagenA10 = some .besteht ∧
    kapitalA10 .p5 none (kt 2000 6 1) musterEinlagenA10 = some .ausgeschlossen ∧
    kapitalA10 .p5 none (kt 2000 6 1) [⟨49900000⟩, ⟨100000⟩] = some .besteht ∧
    kapitalA10 .p5 none (kt 2000 6 1) [⟨49899999⟩, ⟨100000⟩] = some .ausgeschlossen ∧
    kapitalA10 .p5 none (kt 2000 6 1) [⟨49900001⟩, ⟨99999⟩] = some .ausgeschlossen ∧
    kapitalA10 .p5 none (kt 2000 6 1) [⟨49999999⟩, ⟨1⟩] = some .ausgeschlossen ∧
    kapitalA10 .p6 none (kt 2000 6 1) [⟨48064728⟩, ⟨96322⟩] = some .offen ∧
    kapitalA10 .p6 none (kt 2000 6 1) [⟨48064727⟩, ⟨96323⟩] = some .besteht ∧
    kapitalA10 .p6 none (kt 2000 6 1) [⟨48064726⟩, ⟨96323⟩] = some .ausgeschlossen ∧
    kapitalA10 .keine none (kt 2002 6 1) musterEinlagenA10 = some .nichtGeregelt ∧
    kapitalA10 .p5 (some (kt 2001 6 1)) (kt 2002 6 1) musterEinlagenA10 = some .nichtGeregelt := by decide

/-- **Unmögliche Eingaben:** keine Stammeinlage oder eine von 0 S: `none`. -/
theorem kapitalA10_unmoeglich :
    kapitalA10 .p5 none (kt 2000 6 1) [] = none ∧
    kapitalA10 .p6 none (kt 2000 6 1) [⟨50000000⟩, ⟨0⟩] = none := by decide

/-- **§ 10 Abs 1 Satz 2 (Z 2):** 250 000 S nach § 5, 240 805,25 S nach § 6 (genau, beide Lesarten gleich); ein Groschen weniger genügt nicht. Nach der Anpassung sagt § 5 nichts. -/
theorem einzahlungA10_grenzen :
    einzahlungA10 .p5 none (kt 2000 6 1) ⟨25000000⟩ = .besteht ∧
    einzahlungA10 .p5 none (kt 2000 6 1) ⟨24999999⟩ = .ausgeschlossen ∧
    einzahlungA10 .p6 none (kt 2000 6 1) ⟨24080525⟩ = .besteht ∧
    einzahlungA10 .p6 none (kt 2000 6 1) ⟨24080524⟩ = .ausgeschlossen ∧
    einzahlungA10 .p5 (some (kt 2000 6 1)) (kt 2000 6 1) ⟨24999999⟩ = .nichtGeregelt := by decide

/-- **Z 3:** Kapitalerhöhung einer Gesellschaft nach § 5 am 31. 12. 2001 eingetragen: Z 3 greift nicht; am 1. 1. 2002 nur mit Anpassung. Eine andere Vertragsänderung erfasst § 5 Z 3 nicht, § 6 Z 3 schon. -/
theorem eintragungA10_grenzen :
    eintragungA10p5 .p5 .erhoehung (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragungA10p5 .p5 .erhoehung (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragungA10p5 .p5 .herabsetzung (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragungA10p5 .p5 .herabsetzung (kt 2002 1 1) .ja = .nichtGeregelt ∧
    eintragungA10p5 .p5 .herabsetzung (kt 2002 1 1) .offen = .offen ∧
    eintragungA10p5 .p5 .andereAenderung (kt 2002 1 1) .nein = .nichtGeregelt ∧
    eintragungA10p5 .p6 .erhoehung (kt 2002 1 1) .nein = .nichtGeregelt ∧
    eintragungA10p6 .p6 (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragungA10p6 .p6 (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragungA10p6 .p6 (kt 2002 1 1) .ja = .nichtGeregelt ∧
    eintragungA10p6 .p5 (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- **Z 3, Rückrechnung:** 481 610,50 S auf 35 000 Euro, 240 805,25 S auf 17 500 Euro (beide Lesarten); 963,22 S nur gerundet auf 70 Euro (`lesartAbhaengig`); 500 000 S ging aus keinem Euro-Betrag hervor. -/
theorem rueckrechnungA10p6_beispiele :
    rueckrechnungA10p6 ⟨48161050⟩ = .aufEuro 3500000 ∧
    rueckrechnungA10p6 ⟨24080525⟩ = .aufEuro 1750000 ∧
    rueckrechnungNachA10p6 .aufGroschen ⟨96322⟩ = .aufEuro 7000 ∧
    rueckrechnungNachA10p6 .genau ⟨96322⟩ = .ohneAusgangsbetrag ∧
    rueckrechnungA10p6 ⟨96322⟩ = .lesartAbhaengig ∧
    rueckrechnungA10p6 ⟨48161051⟩ = .ohneAusgangsbetrag ∧
    rueckrechnungA10p6 ⟨50000000⟩ = .ohneAusgangsbetrag := by decide

/-! ## Abgleich mit älteren Modulen -/

/-- **Abgleich mit `GmbHG.Uebergang1980`:** Die bisher geltende Fassung des § 6 Abs 1 nennt dieselben Beträge wie Art III §§ 2, 4 und 12 der Novelle 1980 (500 000 S, 1 000 S); die bisherige Mindesteinzahlung (250 000 S) ist die Grenze der Aufbringung des Art III § 2. -/
theorem bisherA10_wie_1980 :
    stammkapitalBisherA10 = Uebergang1980.stammkapitalGrenzeA3 ∧
    stammeinlageBisherA10 = Uebergang1980.einlageGrenzeA3p12 ∧
    einzahlungBisherA10 = Uebergang1980.aufbringungGrenzeA3p2 := by decide

/-- **Abgleich mit `GmbHG.Schlussbestimmungen121`:** Der Euro-Betrag, von dem § 6 Z 2 ausgeht (35 000 Euro), ist der Betrag, den § 127 für die Fassung vor dem GesRÄG 2013 rechnet, und `Schlussbestimmungen121.fassung6_127` ordnet einen Tag im Jahr 2000 dieser Fassung zu. Für eine Gesellschaft nach § 5 ohne Anpassung gilt nach Z 2 an diesem Tag aber die bisherige Fassung (500 000 S): 490 000 S genügen ihr nicht, obwohl sie mehr sind als 35 000 Euro in Schilling. -/
theorem stammkapitalA10_und_127 (l : Schlussbestimmungen121.LesartAltfall127) :
    stammkapitalEuroA10 = Schlussbestimmungen121.mindestStammkapital127 .vorGesRAEG2013 ∧
    Schlussbestimmungen121.fassung6_127 l ⟨1995, 3, 1⟩ ⟨2000, 6, 1⟩ = .vorGesRAEG2013 ∧
    Schlussbestimmungen121.mindestStammkapitalAm127 ⟨1995, 3, 1⟩ ⟨2000, 6, 1⟩ = some 3500000 ∧
    betraegeA10 .p5 .gmbhg6 none (kt 2000 6 1) = .bisherigeFassung ∧
    erreichtNachA10p6 .genau ⟨49000000⟩ stammkapitalEuroA10 = true ∧
    kapitalA10 .p5 none (kt 2000 6 1) musterEinlagenA10 = some .ausgeschlossen := by
  cases l <;> decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4`:** `Gesellschaftsvertrag4.maengel6` (geltende Fassung) meldet für einen Vertrag in einer anderen Währung den Mangel `Gesellschaftsvertrag4.Mangel6.nichtInEuro`; Art 10 Z 1 erlaubt Schilling für beide Gruppen. Die Beträge der geltenden Fassung (10 000 Euro, 70 Euro) liegen unter bzw. auf denen, von denen § 6 Z 2 ausgeht (35 000 Euro, 70 Euro). -/
theorem schillingA10_und_6 :
    schillingA10 .p5 = .besteht ∧
    (Gesellschaftsvertrag4.maengel6 false ⟨.andereWaehrung, 50000000, [[25000000], [25000000]]⟩).contains .nichtInEuro = true ∧
    Gesellschaftsvertrag4.mindestStammkapital6 < stammkapitalEuroA10 ∧
    Gesellschaftsvertrag4.mindestStammeinlage6 = stammeinlageEuroA10 := by decide

/-- **Abgleich mit `GmbHG.Anmeldung9`:** Die geltende Mindesteinzahlung (`Anmeldung9.mindestensInsgesamt10`, 5 000 Euro) liegt unter der Fassung, von der § 6 Z 2 ausgeht (17 500 Euro); der Betrag je Stammeinlage (`Anmeldung9.siebzigEuro10`) ist gleich geblieben. -/
theorem einzahlungA10_und_10 :
    Anmeldung9.mindestensInsgesamt10 < einzahlungEuroA10 ∧
    Anmeldung9.siebzigEuro10 = stammeinlageEuroA10 ∧
    einzahlungA10 .p6 none (kt 2000 6 1) ⟨500000⟩ = .ausgeschlossen := by decide

/-- **Abgleich mit `GmbHG.Vertragsaenderung49`:** Die Anpassung zählt ab dem Tag ihrer Eintragung, wie die Wirkung der Abänderung nach § 49 Abs 2 (`Vertragsaenderung49.wirkung49`): am Tag davor noch die bisherige Fassung (keine Wirkung), ab dem Tag der Eintragung nicht mehr. -/
theorem anpassungA10_wie_49 :
    angepasstA10p5 (some (kt 2002 3 15)) (kt 2002 3 14) = false ∧
    Vertragsaenderung49.wirkung49 .formelleAenderung true (some ⟨2002, 3, 15⟩) ⟨2002, 3, 14⟩ = .ausgeschlossen ∧
    angepasstA10p5 (some (kt 2002 3 15)) (kt 2002 3 15) = true ∧
    Vertragsaenderung49.wirkung49 .formelleAenderung true (some ⟨2002, 3, 15⟩) ⟨2002, 3, 15⟩ = .nichtGeregelt ∧
    angepasstA10p5 none (kt 2002 3 15) = false ∧
    Vertragsaenderung49.wirkung49 .formelleAenderung true none ⟨2002, 3, 15⟩ = .ausgeschlossen := by decide

end AustrianLawLean.GmbHG.Uebergang1998
